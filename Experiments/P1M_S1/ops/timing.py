#!/usr/bin/env python3
"""timing.py PROBE.json [RUN_ID] -- TIMING.md rows (UTC; owner-mandated milestones) and the stage breakdown of one fit, from ONE probe.py output (watch.py's probe, or
`ssh nots 'python3 - RUNS' < probe.py > probe.json`). Nothing is invented: every row names its source.
  first Slurm start (min Start over the fit's allocations) and the queue wait per stage (Start - Eligible: after the afterok dependency is met and the hold released)
  data generated   = end of the datagen job                 engine start = Start of the setup job (the first engine command is prep inside it)
  engine end       = End of the merge job                    selection written = mtime of eval.bin.json (eval's own output)
  breakdown per stage: Slurm elapsed, the engine's own seconds (sidecar `seconds`, `seconds.total` for islands), I/O + pre-engine = elapsed - engine seconds, billed core-h
Run it again after the fit: the rows are idempotent (print only; append to TIMING.md by hand / the lead; past rows are never edited)."""
import json, sys, datetime

OFF = [-21600]                                   # sacct prints the CLUSTER'S LOCAL time (CST = UTC-6); the probe records its UTC offset (tz_offset_s)

def P(s):
    try:
        return datetime.datetime.strptime(s, "%Y-%m-%dT%H:%M:%S") - datetime.timedelta(seconds=OFF[0])
    except (ValueError, TypeError):
        return None

def secs(v):
    if isinstance(v, dict):
        v = v.get("total")
    return v if isinstance(v, (int, float)) else None

d = json.load(open(sys.argv[1])); OFF[0] = d.get("tz_offset_s", -21600); rid = sys.argv[2] if len(sys.argv) > 2 else sorted(d["fits"])[0]
fit = d["fits"][rid]; stage_of = {j["job"]: j["stage"] for j in fit["jobs"]}
rows = [r for r in d["sacct"] if r["base"] in stage_of]
by = {}
for r in rows:
    by.setdefault(stage_of[r["base"]], []).append(r)
f = fit["files"]; fmt = lambda t: t.strftime("%Y-%m-%dT%H:%M:%SZ") if t else "n/a"
starts = [P(r["start"]) for r in rows if P(r["start"])]
out = []
first = min(starts) if starts else None
subs = [datetime.datetime.strptime(j["submitted_utc"], "%Y-%m-%dT%H:%M:%SZ") for j in fit["jobs"] if j.get("submitted_utc")]
out.append(("first job submitted (sbatch of the first stage)", fmt(min(subs) if subs else None), "submissions.jsonl submitted_utc (min)"))
if len(sys.argv) > 3:                                                   # watcher state.json: the T-gate release of the held island array
    try:
        rel = json.load(open(sys.argv[3]))["fits"][rid]
        isub = [datetime.datetime.strptime(j["submitted_utc"], "%Y-%m-%dT%H:%M:%SZ") for j in fit["jobs"] if j["stage"] == "islands" and j.get("submitted_utc")]
        if rel.get("released") and isub:
            r = datetime.datetime.strptime(rel["released"], "%Y-%m-%dT%H:%M:%SZ")
            out.append(("island array held: submitted -> released by the T gate", "%.0f s held (submitted %s, released %s; T %s, predicted %s core-h)" % ((r - min(isub)).total_seconds(), fmt(min(isub)), fmt(r), (rel.get("gate") or {}).get("T"), (rel.get("gate") or {}).get("predicted_total")), "submissions.jsonl, watcher state.json (the held interval is NOT Slurm queue wait)"))
    except Exception as e:
        out.append(("island array held interval", "n/a (%s)" % e, "watcher state.json"))
out.append(("first Slurm start (%s)" % rid, fmt(first), "sacct Start, min over the fit's jobs (probe %s)" % d["utc"]))
for st in ("datagen", "setup", "calibrate", "islands", "merge", "eval"):
    rs = by.get(st, [])
    ref = lambda r: P(r.get("eligible")) or P(r["submit"])      # Eligible = after the dependency is met and the hold released (Submit for a job whose Eligible is unknown)
    w = [(P(r["start"]) - ref(r)).total_seconds() for r in rs if P(r["start"]) and ref(r)]
    if w:
        out.append(("queue wait %s" % st, "%.0f s (mean %.0f s over %d task%s); partition(s) started in: %s" % (max(w), sum(w) / len(w), len(w), "" if len(w) == 1 else "s", ",".join(sorted({r.get("partition", "?") for r in rs}))), "sacct Start - Eligible (dependency met, hold released); Partition"))
dg = [P(r["end"]) for r in by.get("datagen", []) if P(r["end"])]
out.append(("data generated (datagen end)", fmt(max(dg) if dg else None), "sacct End of the datagen job"))
su = [P(r["start"]) for r in by.get("setup", []) if P(r["start"])]
out.append(("engine start (setup start)", fmt(min(su) if su else None), "sacct Start of the setup job"))
me = [P(r["end"]) for r in by.get("merge", []) if P(r["end"])]
out.append(("engine end (merge end)", fmt(max(me) if me else None), "sacct End of the merge job"))
out.append(("selection written", f.get("eval_json_mtime") or "n/a", "mtime of eval.bin.json"))
print("| event | UTC | source |\n|---|---|---|")
for e, u, s in out:
    print("| %s | %s | %s |" % (e, u, s))
print("\nstage breakdown (%s):\n| stage | tasks | elapsed s (max) | engine s | I/O + pre-engine s | billed core-h |\n|---|---|---|---|---|---|" % rid)
eng = {"setup": secs((f.get("setup.bin.json") or {}).get("seconds")), "calibrate": secs((f.get("calib.bin.json") or {}).get("seconds")), "merge": secs((f.get("fit.bin.json") or {}).get("seconds")),
       "eval": secs((f.get("eval.bin.json") or {}).get("seconds"))}
isl = [v["seconds_total"] for v in (f.get("islands") or {}).values() if isinstance(v.get("seconds_total"), (int, float))]
for st in ("datagen", "setup", "calibrate", "islands", "merge", "eval"):
    rs = by.get(st, [])
    if not rs:
        continue
    el = max(r["elapsed_s"] for r in rs); bill = sum(r["cputime_s"] for r in rs) / 3600.0
    e = (max(isl) if isl else None) if st == "islands" else eng.get(st)
    print("| %s | %d | %d | %s | %s | %.2f |" % (st, len(rs), el, "n/a" if e is None else "%.0f%s" % (e, " (max of %d)" % len(isl) if st == "islands" else ""), "n/a" if e is None else "%.0f" % (el - e), bill))
if isl and by.get("islands"):
    mean_el = sum(r["elapsed_s"] for r in by["islands"]) / len(by["islands"])
    print("\nislands: mean elapsed %.0f s, mean engine %.0f s -> mean pre-engine wait %.0f s (m6: the %%8 throttle's effect)" % (mean_el, sum(isl) / len(isl), mean_el - sum(isl) / len(isl)))
print("peak RSS / wall of the datagen steps (peak.py): " + "; ".join("%s %.0f s %.1f GB" % (p["name"], p["wall_s"], p["maxrss_kb"] / 1048576.0) for p in f.get("peaks", [])))
