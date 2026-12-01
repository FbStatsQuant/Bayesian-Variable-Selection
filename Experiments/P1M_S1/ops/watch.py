#!/usr/bin/env python3
"""watch.py -- the p1m_s1 kill-rule / T-gate watcher. Runs ON OWLS (never cron): under `systemd-run --user` or nohup with a pid file (see watch.sh).

  python3 -I watch.py [--interval 300] [--wdir DIR] [--once] [--dry] [--fake-probe FILE] [--status]

EVERY CYCLE = ONE ssh call to NOTS (`ssh nots 'nice -n 19 ionice -c3 python3 - RUNS' < probe.py`: one squeue + one sacct + small reads), then rules.evaluate()
(K1, T gate, K2, K3; see rules.py). An action (scontrol release / scontrol hold / scancel by EXACT job ids of our own fits) is a second short ssh call and only
when a rule fires. Our jobs only: ids come from the batch's submissions.jsonl, validated as digits.
OUTPUT (all on Owls, WDIR): watch.log (every cycle one line, every alert / action), state.json (the rules' state, atomic), alerts.jsonl (every alert, append-only),
  ALERT (the STOP / WARN alerts, one line each, for the lead to read), watch.pid (flock'ed: a second copy refuses to start).
SAFE TO RESTART: state.json is re-read; the rules' preconditions come from the live probe (an array is released only if it is held NOW, a scancel only for unfinished ids),
  so a restart, a lost state file or a repeated cycle repeats nothing harmful. SIGTERM / SIGINT: finish the cycle's write and exit 0.
TESTING: --fake-probe FILE reads a probe json instead of ssh and implies --dry (actions are printed and recorded in the state, never executed); --once = one cycle."""
import argparse, datetime, fcntl, json, os, re, signal, subprocess, sys, time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import rules  # noqa: E402

WDIR_DEFAULT = "/home/fb31/Bayesian-Variable-Selection/_local/tmp/20261130-p1m-s1-ops/watch"
RUNS = "/scratch/fb31/SMC-BVS/runs/p1m_s1"
SSH = ["ssh", "-o", "BatchMode=yes", "-o", "ConnectTimeout=30", "nots"]
STOP = {"flag": False}


def utc():
    return datetime.datetime.utcnow().strftime("%Y-%m-%dT%H:%M:%SZ")


def log(wdir, msg):
    line = "%s %s" % (utc(), msg)
    with open(os.path.join(wdir, "watch.log"), "a") as fh:
        fh.write(line + "\n")
    print(line, flush=True)


def write_json(path, obj):
    tmp = "%s.tmp.%d" % (path, os.getpid())
    with open(tmp, "w") as fh:
        json.dump(obj, fh, indent=1, sort_keys=True); fh.write("\n"); fh.flush(); os.fsync(fh.fileno())
    os.replace(tmp, path)


def fetch_probe(timeout=150):
    with open(os.path.join(HERE, "probe.py"), "rb") as fh:
        script = fh.read()
    r = subprocess.run(SSH + ["nice -n 19 ionice -c3 python3 - %s" % RUNS], input=script, stdout=subprocess.PIPE, stderr=subprocess.PIPE, timeout=timeout)
    if r.returncode != 0:
        raise RuntimeError("ssh/probe rc=%d: %s" % (r.returncode, r.stderr.decode(errors="replace").strip()[:300]))
    return json.loads(r.stdout.decode())


def remote_action(a, wdir):
    ids = [str(j) for j in a["jobs"]]
    if not ids or not all(re.fullmatch(r"[0-9]+", j) for j in ids):
        raise RuntimeError("refusing: job ids must be digits: %r" % ids)
    if a["type"] == "release" and a["fit"].startswith("L_"):
        # 1M island array (lead, Phase 3): commons (8 wide) unless long's test-only estimate is >= 2 h earlier at release time; then Partition=long QOS=nots_long before the release
        J = ids[0]
        cmd = (r"""J=%s; read C M T < <(scontrol show job $J -o | tr ' ' '\n' | awk -F= '/^NumCPUs=/{c=$2} /^MinMemoryNode=/{m=$2} /^TimeLimit=/{t=$2} END{print c, m, t}')
est() { sbatch --test-only -p $1 --account=commons --constraint=sapphirerapids --nodes=1 --ntasks=1 --cpus-per-task=$C --mem=$M --time=$T --array=1-16%%8 --wrap hostname 2>&1 | sed -n 's/.*to start at \([0-9T:-]*\).*/\1/p' | head -1; }
EC=$(est commons); EL=$(est long); echo "test-only (cpus $C mem $M time $T): commons=$EC long=$EL"
if [ -n "$EC" ] && [ -n "$EL" ] && [ $(( $(date -d "$EC" +%%s) - $(date -d "$EL" +%%s) )) -ge 7200 ]; then scontrol update JobId=$J Partition=long QOS=nots_long && echo "moved $J to long (>= 2 h earlier)"; else echo "stay on commons"; fi
scontrol release $J && squeue -h -j $J -o '%%i %%T %%r %%P'""" % J)
    elif a["type"] == "release":
        cmd = "scontrol release %s && squeue -h -j %s -o '%%i %%T %%r'" % (ids[0], ids[0])
    elif a["type"] == "hold":
        cmd = "scontrol hold %s && squeue -h -j %s -o '%%i %%T %%r'" % (ids[0], ids[0])
    elif a["type"] == "scancel":
        cmd = "scancel %s; sleep 2; squeue -h -j %s -o '%%i %%T %%r' || true" % (" ".join(ids), ",".join(ids))
    else:
        raise RuntimeError("unknown action %r" % a["type"])
    r = subprocess.run(SSH + [cmd], stdout=subprocess.PIPE, stderr=subprocess.PIPE, timeout=120)
    out = (r.stdout + r.stderr).decode(errors="replace").strip()
    if r.returncode != 0:
        raise RuntimeError("rc=%d %s" % (r.returncode, out[:300]))
    return out


def undo_flag(state, a):
    s = state["fits"].get(a["fit"])
    if not s:
        return
    key = {"release": "released", "scancel": "cancelled", "hold": "k2_hold"}[a["type"]]
    s[key] = None


def cycle(args, state, probe_fn):
    t0 = utc()
    probe = probe_fn()
    if probe.get("errors"):
        log(args.wdir, "probe notes: %s" % "; ".join(probe["errors"])[:300])
    ov = {fn[len("OVERRIDE_"):] for fn in os.listdir(args.wdir) if fn.startswith("OVERRIDE_")}          # lead override files: watch/OVERRIDE_<run_id>
    actions, alerts, new = rules.evaluate(probe, state, t0, rules.LIMITS, ov)
    for al in alerts:
        log(args.wdir, "ALERT[%s] %s %s: %s" % (al["level"], al["fit"], al["rule"], al["msg"]))
        with open(os.path.join(args.wdir, "alerts.jsonl"), "a") as fh:
            fh.write(json.dumps(al, sort_keys=True) + "\n")
        if al["level"] in ("STOP", "WARN"):
            with open(os.path.join(args.wdir, "ALERT"), "a") as fh:
                fh.write("%s [%s] %s %s: %s\n" % (al["utc"], al["level"], al["fit"], al["rule"], al["msg"]))
    for a in actions:
        if args.dry:
            log(args.wdir, "DRY ACTION %s %s jobs=%s (%s)" % (a["type"], a["fit"], ",".join(a["jobs"]), a["reason"]))
            continue
        try:
            out = remote_action(a, args.wdir)
            log(args.wdir, "ACTION %s %s jobs=%s (%s) -> %s" % (a["type"], a["fit"], ",".join(a["jobs"]), a["reason"], out.replace("\n", " | ")))
        except Exception as e:                                   # noqa: the next cycle retries (the flag is cleared)
            log(args.wdir, "ACTION FAILED %s %s jobs=%s: %s (will retry next cycle)" % (a["type"], a["fit"], ",".join(a["jobs"]), e))
            undo_flag(new, a)
    nact = {k: sum(1 for a in actions if a["type"] == k) for k in ("release", "hold", "scancel")}
    summ = " ".join("%s:%s/%.0f" % (rid.split("_")[0] if rid[0] in "RL" else rid, "+".join("%s" % (v or "-")[:4] for v in (f.get("stage_state") or {}).values()), f.get("billed_core_h") or 0)
                    for rid, f in sorted(new["fits"].items()) if not f.get("done"))
    log(args.wdir, "cycle ok: fits=%d active=[%s] cumulative=%.1f headroom_next_rung=%.1f actions=%s" % (len(new["fits"]), summ, new.get("cumulative_billed_core_h", 0), new.get("headroom_next_rung", 0), nact))
    return new


def next_interval(state, base, fast=60):
    """Phase 3 (lead): poll every `fast` s from the calibrate start until the island array is released (or the fit is blocked / done); `base` otherwise. One ssh per poll either way."""
    for f in (state.get("fits") or {}).values():
        if f.get("done") or f.get("cancelled"):
            continue
        ss = f.get("stage_state") or {}
        cal_started = ss.get("calibrate") == "RUNNING" or (ss.get("setup") == "COMPLETED" and ss.get("calibrate") in ("PENDING", "RUNNING"))
        gate_open = ss.get("calibrate") == "COMPLETED" and f.get("held_now") and not f.get("released") and not f.get("blocked")
        if cal_started or gate_open:
            return fast
    return base


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--interval", type=int, default=300)
    ap.add_argument("--wdir", default=WDIR_DEFAULT)
    ap.add_argument("--once", action="store_true")
    ap.add_argument("--dry", action="store_true")
    ap.add_argument("--fake-probe", default=None)
    ap.add_argument("--status", action="store_true")
    args = ap.parse_args(argv)
    if args.fake_probe:
        args.dry = True
    os.makedirs(args.wdir, exist_ok=True)
    sp = os.path.join(args.wdir, "state.json")
    if args.status:
        st = json.load(open(sp)) if os.path.exists(sp) else {}
        print(json.dumps(st, indent=1, sort_keys=True)); return 0
    pidf = open(os.path.join(args.wdir, "watch.pid" if not args.fake_probe else "watch_test.pid"), "a+")
    try:
        fcntl.flock(pidf, fcntl.LOCK_EX | fcntl.LOCK_NB)
    except OSError:
        print("watch.py: another copy holds %s/watch.pid: not starting" % args.wdir, file=sys.stderr); return 0
    pidf.seek(0); pidf.truncate(); pidf.write("%d\n" % os.getpid()); pidf.flush()
    signal.signal(signal.SIGTERM, lambda *_: STOP.__setitem__("flag", True)); signal.signal(signal.SIGINT, lambda *_: STOP.__setitem__("flag", True))
    state = json.load(open(sp)) if os.path.exists(sp) else {}
    if args.fake_probe:
        probe_fn = lambda: json.load(open(args.fake_probe))   # noqa
    else:
        probe_fn = fetch_probe
    log(args.wdir, "watcher start pid %d interval %ds dry=%s fake=%s state=%s" % (os.getpid(), args.interval, args.dry, bool(args.fake_probe), "loaded" if state else "new"))
    fails = 0
    while not STOP["flag"]:
        try:
            state = cycle(args, state, probe_fn)
            write_json(sp, state); fails = 0
        except Exception as e:                                    # noqa: ssh down, bad json: log, keep going
            fails += 1
            log(args.wdir, "cycle FAILED (%d in a row): %s" % (fails, str(e)[:300]))
            if fails == 3:
                log(args.wdir, "ALERT[WARN] * SSH: three failed cycles in a row")
                with open(os.path.join(args.wdir, "ALERT"), "a") as fh:
                    fh.write("%s [WARN] * SSH: three failed cycles in a row (%s)\n" % (utc(), str(e)[:200]))
        if args.once:
            break
        iv = next_interval(state, args.interval)
        for _ in range(iv):
            if STOP["flag"]:
                break
            time.sleep(1)
    log(args.wdir, "watcher exit")
    return 0


if __name__ == "__main__":
    sys.exit(main())
