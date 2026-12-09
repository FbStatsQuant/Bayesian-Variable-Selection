#!/bin/bash
#SBATCH --job-name=smclean-elab
#SBATCH --partition=commons
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=16
#SBATCH --mem=48G
#SBATCH --time=06:00:00
#SBATCH --output=/scratch/fb31/smc_lean/logs/elab-%j.slurm.out
# SMC Lean SHORT (2026-12-08, HQ order: desktop builds suspended; all compilation on NOTS). Batch module check:
# for each "<checkout>:<sha>" given, verify the checkout is at <sha> (never fetches: fetch + checkout on the login
# node first), then `lake build <targets>` there (offline; aborts if Mathlib would rebuild). Targets are module names
# (SmcBvs.X.Y) or SmcBvs for the whole library. Lake keeps building independent targets after an error, so one run
# reports every failing file. Per-checkout log + a summary of the failing files (error lines).
# Usage (from /scratch/fb31/smc_lean, via nots_submit.sh):
#   nots_submit.sh elab_batch_job.sh "<checkout>:<sha>[,<checkout>:<sha>...]" <target> [<target> ...]
# Each checkout is built in turn with the same targets. Copy of record: Lean/scripts/nots/elab_batch_job.sh.
SPEC="${1:?usage: elab_batch_job.sh <co:sha[,co:sha]> <targets...>}"; shift
(( $# >= 1 )) || { echo "no targets"; exit 2; }
source /scratch/fb31/smc_lean/env.sh
LOG="$SMC_LEAN/logs/elab-${SLURM_JOB_ID:-nojob}.out"
exec > "$LOG" 2>&1
echo "elab_batch_job: spec $SPEC  targets $*  job ${SLURM_JOB_ID:-none}  host $(hostname)  cpus $(nproc)  start $(date -Is)"
for t in "$@"; do [[ "$t" =~ ^SmcBvs(\.[A-Za-z0-9_]+)*$ ]] || { echo "ABORT: bad target $t"; exit 2; }; done
RC=0
IFS=',' read -ra PAIRS <<< "$SPEC"
for pair in "${PAIRS[@]}"; do
  CO="${pair%%:*}"; WANT="${pair#*:}"
  echo "################ $CO want $WANT"
  [[ "$CO" =~ ^[A-Za-z0-9_-]+$ && -d "$SMC_LEAN/$CO/Lean" ]] || { echo "SKIP: no checkout $CO"; RC=2; continue; }
  cd "$SMC_LEAN/$CO/Lean"
  HEAD=$(git rev-parse HEAD)
  [[ "$HEAD" == "$WANT"* ]] || { echo "SKIP: $CO is at $HEAD, not $WANT"; RC=2; continue; }
  [[ "$(readlink -f .lake/packages)" == "$(readlink -f $SMC_LEAN/packages)" ]] || { echo "SKIP: .lake/packages not shared"; RC=2; continue; }
  if ! lake build Mathlib --no-build > /dev/null 2>&1; then echo "ABORT: Mathlib not up to date (would rebuild)"; exit 4; fi
  BL="$SMC_LEAN/logs/elab-${SLURM_JOB_ID:-nojob}-$CO.build.log"
  start=$(date +%s)
  lake build "$@" > "$BL" 2>&1; B=$?
  echo "lake build exit $B  ($(( $(date +%s) - start )) s)  full log $BL"
  echo "--- failing files / errors:"
  grep -E "^error|: error|✖|^✗|failed" "$BL" | head -80
  echo "--- sorry/axiom warnings:"
  grep -E "declaration uses 'sorry'|native_decide" "$BL" | head -20
  echo "RESULT $CO $HEAD $([[ $B == 0 ]] && echo PASS || echo FAIL)"
  (( B == 0 )) || RC=1
done
echo "end $(date -Is)"
exit $RC
