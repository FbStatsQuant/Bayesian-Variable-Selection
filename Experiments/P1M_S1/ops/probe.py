#!/usr/bin/env python3
"""probe.py RUNS_DIR [USER] -- runs ON NOTS (python3 stdlib, READ-ONLY), shipped over ssh stdin by the watcher: `ssh nots 'nice -n 19 ionice -c3 python3 - RUNS_DIR' < probe.py`.
ONE squeue and ONE sacct (-X -D: every attempt of a requeued / preempted job is its own row, so scavenge restarts are billed in full) plus a few small file reads; prints ONE json object on stdout:
  {"utc", "host", "squeue": [{id, name, state, reason, elapsed, cpus}], "sacct": [{job_raw, job, base, task, name, state, elapsed_s, cpus, cputime_s, limit_min, submit, start, end, node, exit}],
   "fits": {run_id: {"jobs": [{stage, job, held, submitted_utc}], "files": {...small facts...}}}, "errors": [...]}
It never writes, never cancels, never opens a data file beyond a section table (calib.bin: header + table, a few KB, to read T = len(grid) - 1) and the small sidecars.
Fits are those named in RUNS_DIR/submissions.jsonl (written by submit_fit.sh)."""
import json, os, struct, subprocess, sys, time, datetime

RUNS = sys.argv[1]
USER = sys.argv[2] if len(sys.argv) > 2 else "fb31"
errors = []


def sh(cmd, timeout=90):
    try:
        r = subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE, universal_newlines=True, timeout=timeout)
        if r.returncode != 0:
            errors.append("%s rc=%d %s" % (cmd[0], r.returncode, r.stderr.strip()[:200]))
        return r.stdout
    except Exception as e:                                   # noqa
        errors.append("%s: %s" % (cmd[0], e))
        return ""


def J(p):
    try:
        with open(p) as fh:
            return json.load(fh)
    except Exception:
        return None


def jl(p):
    out = []
    try:
        with open(p) as fh:
            for l in fh:
                try:
                    out.append(json.loads(l))
                except ValueError:
                    pass
    except OSError:
        pass
    return out


def container_sections(path):
    """name -> dims, from the header and the section table only (no section is read, nothing is hashed)."""
    try:
        with open(path, "rb") as fh:
            h = fh.read(128)
            if h[:8] != b"SMCBVS4\x00":
                return None
            ns = struct.unpack_from("<I", h, 20)[0]
            tbl = fh.read(128 * ns)
        out = {}
        for i in range(ns):
            o = 128 * i
            nm = tbl[o:o + 48].split(b"\0")[0].decode()
            d0, d1 = struct.unpack_from("<2Q", tbl, o + 56)
            out[nm] = [d0, d1]
        return out
    except Exception:
        return None


def f64_section(path, name):
    """one f64 section by seek (no hash check): used for st_ess of a finished island (34 doubles)."""
    try:
        with open(path, "rb") as fh:
            h = fh.read(128)
            ns = struct.unpack_from("<I", h, 20)[0]; tbl = fh.read(128 * ns)
            for i in range(ns):
                o = 128 * i
                if tbl[o:o + 48].split(b"\0")[0].decode() == name:
                    d0, d1, off, ln = struct.unpack_from("<4Q", tbl, o + 56)
                    fh.seek(off); return list(struct.unpack("<%dd" % (ln // 8), fh.read(ln)))
    except Exception:
        return None
    return None


subs = jl(os.path.join(RUNS, "submissions.jsonl"))
fits = {}
for r in subs:
    if "fit" in r and "job" in r:
        fits.setdefault(r["fit"], []).append(r)
ids = sorted({str(r["job"]) for r in subs if "job" in r})

sq = []
for l in sh(["squeue", "-u", USER, "-h", "-o", "%i|%j|%T|%r|%M|%C"]).splitlines():
    f = l.split("|")
    if len(f) == 6:
        sq.append({"id": f[0], "name": f[1], "state": f[2], "reason": f[3], "elapsed": f[4], "cpus": f[5]})

sa = []
if ids:
    fmt = "JobIDRaw,JobID,JobName,State,ElapsedRaw,AllocCPUS,CPUTimeRAW,TimelimitRaw,Submit,Eligible,Start,End,NodeList,ExitCode,Partition"
    # -S bounds the search: job ids are re-used (a 2025 record has id 3011164)
    for l in sh(["sacct", "-X", "-D", "-P", "-n", "-S", (datetime.datetime.utcnow() - datetime.timedelta(days=30)).strftime("%Y-%m-%d"), "-j", ",".join(ids), "--format=" + fmt]).splitlines():
        f = l.split("|")
        if len(f) != len(fmt.split(",")):
            continue
        jid = f[1]
        base = jid.split("_")[0]
        task = jid.split("_")[1] if "_" in jid else None
        def num(x):
            try:
                return int(x)
            except ValueError:
                return None
        sa.append({"job_raw": f[0], "job": jid, "base": base, "task": task, "name": f[2], "state": f[3].split(" ")[0], "elapsed_s": num(f[4]) or 0, "cpus": num(f[5]) or 0,
                   "cputime_s": num(f[6]) or 0, "limit_min": num(f[7]), "submit": f[8], "eligible": f[9], "start": f[10], "end": f[11], "node": f[12], "exit": f[13], "partition": f[14]})

out_fits = {}
for rid, rows in fits.items():
    d = os.path.join(RUNS, rid)
    files = {}
    for fn in ("DATA_OK", "DATA_FAIL", "OUTCOME"):
        files[fn] = os.path.exists(os.path.join(d, fn))
    for fn in ("raw.bin.json", "data.bin.json", "setup.bin.json", "calib.bin.json", "island_1.bin.json", "fit.bin.json", "eval.bin.json", "law.bin.json"):
        j = J(os.path.join(d, fn))
        files[fn] = None if j is None else {"status": j.get("status"), "seconds": j.get("seconds")}
    cj = J(os.path.join(d, "calib.bin.json")) or {}
    files["calib_cal_status"] = cj.get("cal_status"); files["calib_tier_final"] = cj.get("tier_final")
    secs = container_sections(os.path.join(d, "calib.bin"))
    files["calib_T"] = (secs["grid"][0] - 1) if secs and "grid" in secs else None          # T = len(grid) - 1 (island sidecar: T = grid.size() - 1)
    files["calib_grid_unrefined_len"] = secs["grid_unrefined"][0] if secs and "grid_unrefined" in secs else None
    isl = {}
    for k in range(1, 65):
        j = J(os.path.join(d, "island_%d.bin.json" % k))
        if j is None:
            continue
        s = j.get("seconds")
        e = f64_section(os.path.join(d, "island_%d.bin" % k), "st_ess")
        isl[str(k)] = {"status": j.get("status"), "seconds_total": s.get("total") if isinstance(s, dict) else s, "T": j.get("T"), "logZ": j.get("logZ"),
                       "min_ess_over_N": (min(e) / float(j.get("N") or 2500)) if e else None, "min_ess_stage": (1 + e.index(min(e))) if e else None}
    files["islands"] = isl
    card = J(os.path.join(d, "card.json")) or {}
    files["card_pass"] = card.get("pass")
    ev = J(os.path.join(d, "eval.bin.json")) or {}
    files["eval_S0_dropped"] = (ev.get("selection") or {}).get("S0_dropped_columns")
    fl = ((ev.get("fit") or {}).get("meta") or {}).get("flags") or {}
    files["eval_flags"] = {k: fl.get(k) for k in ("E1", "E2", "E3", "low_empirical_ESS", "checks_passed_final", "E_any", "local_limit", "final_local_limit")} if fl else None
    files["exits"] = [x for x in jl(os.path.join(RUNS, "exits.jsonl")) if x.get("run_id") == rid][-12:]
    files["peaks"] = jl(os.path.join(d, "log", "datagen_peaks.jsonl"))[-6:]
    try:
        files["eval_json_mtime"] = datetime.datetime.utcfromtimestamp(os.path.getmtime(os.path.join(d, "eval.bin.json"))).strftime("%Y-%m-%dT%H:%M:%SZ")
    except OSError:
        files["eval_json_mtime"] = None
    out_fits[rid] = {"jobs": [{"stage": r.get("stage"), "job": str(r["job"]), "held": bool(r.get("held")), "submitted_utc": r.get("submitted_utc")} for r in rows], "files": files}

print(json.dumps({"tz_offset_s": time.localtime().tm_gmtoff, "utc": datetime.datetime.utcnow().strftime("%Y-%m-%dT%H:%M:%SZ"), "host": os.uname()[1], "squeue": sq, "sacct": sa, "fits": out_fits, "errors": errors}, sort_keys=True))
