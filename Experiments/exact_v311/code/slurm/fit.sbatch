#!/bin/bash
# fit.sbatch -- fits of the sampler, one R process each. One line of the list = one fit. Finished fits are skipped.
#SBATCH --account=commons
#SBATCH --partition=commons
#SBATCH --ntasks=1
#SBATCH --no-requeue
set -euo pipefail
source "$BUNDLE/code/slurm/env.sh"
trap 'echo "stopped by a signal (time limit?): the running fit is a technical failure"; exit 143' TERM

# Kernel counter of processes killed for memory in this task's control group (cgroup v2, then v1); empty if unreadable.
oom_count() {
  local v2 v1
  v2=/sys/fs/cgroup$(awk -F: '$1 == 0 {print $3}' /proc/self/cgroup)/memory.events
  v1=/sys/fs/cgroup/memory$(awk -F: '$2 == "memory" {print $3}' /proc/self/cgroup)/memory.oom_control
  awk '$1 == "oom_kill" {print $2}' "$v2" 2>/dev/null || awk '$1 == "oom_kill" {print $2}' "$v1" 2>/dev/null || true
}
cgroup_peak_mb() {
  awk '{printf "%.0f", $1 / 1048576}' "/sys/fs/cgroup$(awk -F: '$1 == 0 {print $3}' /proc/self/cgroup)/memory.peak" 2>/dev/null || echo NA
}

echo "oom counter: $(oom_count | grep . || echo unreadable), peak memory of the group: $(cgroup_peak_mb) MB"
failures=0
while IFS=$'\t' read -r _ arm id s seed; do
  fit=(Rscript "$CODE/fit_one.R" --root "$ROOT" --bundle "$BUNDLE" --arm "$arm" --id "$id" --s "$s" --seed "$seed")
  before=$(oom_count); t0=$SECONDS; code=0
  "${fit[@]}" < /dev/null || code=$?
  if [ "$code" = 137 ]; then
    after=$(oom_count)
    if [ -n "$after" ] && [ "$after" = "$before" ]; then
      echo "fit $arm $id s$s: killed, but not for memory: technical failure"; failures=$((failures + 1))
    else                                          # killed for memory under a task limit above 2 GB: an outcome (section 4)
      "${fit[@]}" --killed 1 --elapsed $((SECONDS - t0)) --peak_mb "$(cgroup_peak_mb)" \
        --message "killed for memory; task limit ${SLURM_MEM_PER_NODE:-unknown} MB; oom counter ${before:-unreadable} -> ${after:-unreadable}" < /dev/null
    fi
  elif [[ " 132 134 136 139 " == *" $code "* ]]; then    # illegal instruction, abort, arithmetic, segmentation fault
    # A crash inside the sampler is an outcome (DEVIATIONS.md, no. 1). Before the sampler started: technical, exit code 1.
    "${fit[@]}" --killed 1 --status crashed --elapsed $((SECONDS - t0)) --peak_mb "$(cgroup_peak_mb)" \
      --message "the R process crashed inside the sampler, exit code $code" < /dev/null || {
      echo "fit $arm $id s$s: crash before the sampler started, exit code $code: technical failure"; failures=$((failures + 1)); }
  elif [ "$code" = 6 ]; then
    echo "fit $arm $id s$s: no data set yet; no attempt used"; failures=$((failures + 1))
  elif [ "$code" = 3 ]; then
    echo "INVALID TEST in $arm $id s$s: this task stops"; exit 3
  elif [ "$code" != 0 ]; then
    echo "fit $arm $id s$s: technical failure, exit code $code"; failures=$((failures + 1))
  fi
done < <(rows)
echo "end $(date -u +%FT%TZ), technical failures: $failures"
[ "$failures" = 0 ]
