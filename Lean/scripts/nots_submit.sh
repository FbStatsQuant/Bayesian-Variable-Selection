#!/bin/bash
# SMC Lean dept: the ONLY way any Lean agent submits to NOTS (owner/HQ + BQTF condition, 2026-12-08).
# Installed as /scratch/fb31/smc_lean/nots_submit.sh; copy of record Lean/scripts/nots_submit.sh.
#
# Usage (on a NOTS login node):  /scratch/fb31/smc_lean/nots_submit.sh <job-script> [script args...]
#   e.g.  nots_submit.sh short_check_job.sh t2short 45fd601a
# The job script's #SBATCH header must set --job-name=smclean-* and --cpus-per-task (and --array if any).
# Before sbatch it counts (one squeue call each, no loop):
#   (a) every pending/running task of user fb31, BQTF included (squeue -u fb31 -h -r): count + ours <= FB31_TASKS_MAX;
#   (b) our Lean jobs (name prefix smclean-): jobs + ours <= LEAN_JOBS_MAX and cores + ours <= LEAN_CORES_MAX.
# If any test fails it refuses, logs the refusal, and exits 1: NO retry loop; the caller waits >= 5 min.
# Log: /scratch/fb31/smc_lean/logs/submit.log (one line per decision).
set -u

# ---- the ONE place the caps live. Drop-back if a BQTF submission is ever blocked by us: LEAN_JOBS_MAX=2,
# LEAN_CORES_MAX=32 (then tell the manager, who tells HQ).
LEAN_JOBS_MAX=4
LEAN_CORES_MAX=64
FB31_TASKS_MAX=500          # NOTS 600-task limit minus a >= 100 margin for BQTF's next submission
NAME_PREFIX=smclean-

SMC_LEAN=/scratch/fb31/smc_lean
LOG=$SMC_LEAN/logs/submit.log
mkdir -p $SMC_LEAN/logs
note() { echo "$(date -Is) $*" | tee -a "$LOG"; }

SCRIPT="${1:?usage: nots_submit.sh <job-script> [args...]}"; shift
[[ -f "$SCRIPT" ]] || { echo "nots_submit: no such job script: $SCRIPT"; exit 2; }
hdr() { sed -n "s/^#SBATCH[[:space:]]\+--$1=\([^[:space:]]*\).*/\1/p" "$SCRIPT" | tail -1; }
NAME=$(hdr job-name); CPUS=$(hdr cpus-per-task); ARR=$(hdr array)
[[ "$NAME" == ${NAME_PREFIX}* ]] || { note "REFUSED $SCRIPT: job-name '$NAME' does not start with $NAME_PREFIX"; exit 1; }
# Cor 2G mechanical guard (Manager order 2026-12-09): refuse ad-hoc worker names & enforce <=2 Cor 2G jobs
if [[ "$NAME" == smclean-w* ]] || { [[ "$NAME" == smclean-cor2g* ]] && [[ "$NAME" != "smclean-cor2g-q" && "$NAME" != "smclean-cor2g-final" ]]; }; then
  note "REFUSED $SCRIPT: Cor 2G direct worker submits blocked (only smclean-cor2g-q / smclean-cor2g-final allowed)"
  exit 1
fi
[[ "$CPUS" =~ ^[0-9]+$ ]] || { note "REFUSED $SCRIPT: no #SBATCH --cpus-per-task"; exit 1; }
NT=1
if [[ -n "$ARR" ]]; then   # count array tasks: a-b, a-b:s, lists, %throttle ignored for the count
  NT=0; A="${ARR%%\%*}"
  for p in ${A//,/ }; do
    if [[ "$p" =~ ^([0-9]+)-([0-9]+)(:([0-9]+))?$ ]]; then s=${BASH_REMATCH[4]:-1}; NT=$(( NT + (BASH_REMATCH[2] - BASH_REMATCH[1]) / s + 1 ));
    else NT=$((NT + 1)); fi
  done
fi

ALL=$(squeue -u fb31 -h -r | wc -l) || { note "REFUSED $SCRIPT: squeue failed"; exit 1; }
read -r LJ LC < <(squeue -u fb31 -h -r -o "%j %C" | awk -v p="$NAME_PREFIX" 'index($1,p)==1{j++; c+=$2} END{print j+0, c+0}')
WANT_C=$(( NT * CPUS ))
STATE="fb31 tasks $ALL+$NT (max $FB31_TASKS_MAX); lean jobs $LJ+$NT (max $LEAN_JOBS_MAX); lean cores $LC+$WANT_C (max $LEAN_CORES_MAX)"
if (( ALL + NT > FB31_TASKS_MAX )); then note "REFUSED $SCRIPT $*: $STATE: fb31 task count"; exit 1; fi
if (( LJ + NT > LEAN_JOBS_MAX )); then note "REFUSED $SCRIPT $*: $STATE: Lean job cap"; exit 1; fi
if (( LC + WANT_C > LEAN_CORES_MAX )); then note "REFUSED $SCRIPT $*: $STATE: Lean core cap"; exit 1; fi
if [[ "$NAME" == smclean-cor2g* ]]; then
  C2G_J=$(squeue -u fb31 -h -r -o "%j" | awk '/^smclean-(cor2g|w[0-9])/{c++} END{print c+0}')
  if (( C2G_J + NT > 2 )); then note "REFUSED $SCRIPT $*: cor2g jobs $C2G_J+$NT (max 2); $STATE"; exit 1; fi
fi

OUT=$(sbatch "$SCRIPT" "$@" 2>&1); RC=$?
note "$([[ $RC == 0 ]] && echo SUBMITTED || echo SBATCH-ERROR) $SCRIPT $*: $STATE: $OUT"
echo "$OUT"
exit $RC
