#!/usr/bin/env bash
# x1_throttle.sh -- run on NOTS login (read squeue, then scontrol update of OUR arrays only). Keeps the SMC-PERF tasks
# (job names x1*, asifresh*, x4*) at <= CAP running in total: free = CAP - running; each array may start new tasks up to its
# share of free slots, in priority order (x1a, x1b, asifresh, x1c, x1d, x4*). ArrayTaskThrottle_i = running_i + min(pending_i, free_i).
#   x1_throttle.sh [--apply] [--cap N]      (default: print the plan only)
set -euo pipefail
CAP=100; apply=0
while (($#)); do case "$1" in --apply) apply=1; shift;; --cap) CAP="$2"; shift 2;; *) echo "unknown arg $1" >&2; exit 64;; esac; done
squeue -u fb31 -h -r -o '%F|%j|%T' | awk -F'|' -v cap="$CAP" -v apply="$apply" '
  $2 ~ /^(x1|asifresh|x4)/ { id = $1; nm[id] = $2; if ($3 == "RUNNING") run[id]++; else if ($3 == "PENDING") pend[id]++; seen[id] = 1; R++ ; if ($3=="RUNNING") tot++ }
  END {
    free = cap - tot; if (free < 0) free = 0
    n = 0; for (id in seen) { ids[++n] = id }
    for (i = 1; i <= n; i++) for (j = i + 1; j <= n; j++) if (prio(nm[ids[j]]) < prio(nm[ids[i]]) || (prio(nm[ids[j]]) == prio(nm[ids[i]]) && nm[ids[j]] < nm[ids[i]])) { t = ids[i]; ids[i] = ids[j]; ids[j] = t }
    printf "running %d / cap %d, free %d\n", tot, cap, free
    for (i = 1; i <= n; i++) { id = ids[i]; give = pend[id] < free ? pend[id] : free; if (nm[id] ~ /_s1$/ && run[id] + give > 20) give = (run[id] >= 20) ? 0 : 20 - run[id]; free -= give; th = run[id] + give; if (th < 1) th = 1
      printf "%s %s running=%d pending=%d -> throttle %d\n", id, nm[id], run[id], pend[id], th
      if (apply && pend[id] > 0) { cmd = "scontrol update JobId=" id " ArrayTaskThrottle=" th " >/dev/null"; system(cmd) } }
  }
  function prio(s) { if (s ~ /^x1a/) return 1; if (s ~ /^x1b/) return 2; if (s ~ /^asifresh/) return 3; if (s ~ /^x1c/) return 4; if (s ~ /^x1d/) return 5; return 6 }'
