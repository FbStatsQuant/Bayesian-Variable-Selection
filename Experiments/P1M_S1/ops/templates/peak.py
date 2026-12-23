#!/usr/bin/env python3
"""peak.py LOG NAME -- CMD... : run CMD (stdout/stderr inherited), append {"name","rc","wall_s","maxrss_kb","start","end"} to LOG (jsonl), exit with CMD's code. stdlib."""
import json, os, resource, subprocess, sys, time, datetime
log, name = sys.argv[1], sys.argv[2]; cmd = sys.argv[sys.argv.index("--") + 1:]
t0 = time.time(); s = datetime.datetime.utcnow().strftime("%Y-%m-%dT%H:%M:%SZ")
rc = subprocess.call(cmd)
rec = {"name": name, "rc": rc, "wall_s": round(time.time() - t0, 1), "maxrss_kb": resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss, "start": s,
       "end": datetime.datetime.utcnow().strftime("%Y-%m-%dT%H:%M:%SZ")}
with open(log, "a") as fh:
    fh.write(json.dumps(rec) + "\n")
print("PEAK " + json.dumps(rec), flush=True)
sys.exit(rc)
