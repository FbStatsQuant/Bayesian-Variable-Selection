#!/usr/bin/env bash
# x1_throttle_loop.sh -- OWLS background loop: every 4 min one ssh to NOTS running x1_throttle.sh --apply (campaign precedent:
# s2_throttle_ctl.sh). Stops when perf_engine/slurm/THROTTLE_STOP exists or after 3 idle cycles with no live x1/asifresh/x4 jobs.
E=/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_engine/slurm; LOG=$E/throttle.log; idle=0
echo "$$" > $E/throttle_loop.pid
while [[ ! -f $E/THROTTLE_STOP ]]; do
  out=$(nice -n 19 ssh -o ConnectTimeout=30 nots 'nice -n 19 /home/fb31/SMC-BVS/_local/engineering/perf_engine/slurm/x1_throttle.sh --apply' 2>&1) || out="ssh/script error: $out"
  { echo "== $(date -u +%FT%TZ)"; echo "$out"; } >> $LOG
  if grep -q ' running=' <<<"$out"; then idle=0; else idle=$((idle+1)); fi
  (( idle >= 3 )) && { echo "idle, loop ends" >> $LOG; break; }
  sleep 240
done
rm -f $E/throttle_loop.pid
