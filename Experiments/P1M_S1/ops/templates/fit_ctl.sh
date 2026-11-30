#!/usr/bin/env bash
# fit_ctl.sh <release|hold|status|cancel> <run_id> -- manual control of one fit's jobs on NOTS (exact job ids from submissions.jsonl; our jobs only).
#   release : scontrol release the HELD island array (after the T gate; the watcher does this on its own when the predicted fit total <= 600)
#   hold    : scontrol hold the island array (pending tasks only)
#   cancel  : scancel EVERY unfinished job id of the fit (K3 by hand)
set -euo pipefail
SCRATCH=@SCRATCH@; BATCH=@BATCH@
CMD=${1:?cmd}; RID=${2:?run_id}; LOG=$SCRATCH/runs/$BATCH/submissions.jsonl
ids() { python3 -I - "$LOG" "$RID" "$1" <<'PY'
import json, sys
log, rid, st = sys.argv[1:]
for l in open(log):
    try: r = json.loads(l)
    except ValueError: continue
    if r.get("fit") == rid and (st == "all" or r.get("stage") == st): print(r["job"])
PY
}
case $CMD in
  status) squeue -u fb31 -h -o '%i|%j|%T|%r|%M|%C' | grep "_${RID}" || echo "(no queued jobs of $RID)";;
  release) j=$(ids islands | tail -1); [[ -n $j ]] || { echo "no island job for $RID" >&2; exit 66; }; squeue -h -j "$j" -o '%i %T %r' || true; scontrol release "$j" && echo "released $j";;
  hold) j=$(ids islands | tail -1); [[ -n $j ]] || { echo "no island job for $RID" >&2; exit 66; }; scontrol hold "$j" && echo "held $j";;
  cancel) for j in $(ids all); do squeue -h -j "$j" >/dev/null 2>&1 && [[ -n $(squeue -h -j "$j" 2>/dev/null) ]] && { scancel "$j" && echo "scancel $j"; } || true; done;;
  *) echo "usage: fit_ctl.sh release|hold|status|cancel RUN_ID" >&2; exit 64;;
esac
