#!/bin/bash
#SBATCH --job-name=smclean-short
#SBATCH --partition=commons
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=16
#SBATCH --mem=48G
#SBATCH --time=08:00:00
#SBATCH --output=/scratch/fb31/smc_lean/logs/short-%j.slurm.out
# SMC Lean dept, proof-shortening campaign (2026-12-08): statement guard + check.sh final mode for one short-branch
# checkout, offline. Mirrors thm2_check_job.sh. Never writes the shared Mathlib packages (no cache get/unpack, no
# lake update); aborts if Mathlib is incomplete or would need rebuilding. Never fetches: the checkout must already
# be at <sha> (git fetch + checkout on the login node before sbatch).
# Usage (from /scratch/fb31/smc_lean):  sbatch short_check_job.sh <checkout: t1short|t2short> <sha>
# Log: /scratch/fb31/smc_lean/logs/<checkout>-<jobid>.out. Copy of record: Lean/scripts/nots/short_check_job.sh.
CO="${1:?usage: sbatch short_check_job.sh <checkout> <sha>}"; WANT="${2:?usage: sbatch short_check_job.sh <checkout> <sha>}"
source /scratch/fb31/smc_lean/env.sh
LOG="$SMC_LEAN/logs/${CO}-${SLURM_JOB_ID:-nojob}.out"
exec > "$LOG" 2>&1
echo "short_check_job: checkout $CO  want $WANT  job ${SLURM_JOB_ID:-none}  host $(hostname)  cpus $(nproc)  start $(date -Is)"
[[ "$CO" =~ ^[A-Za-z0-9_-]+$ && -d "$SMC_LEAN/$CO/Lean" ]] || { echo "ABORT: no checkout $SMC_LEAN/$CO/Lean"; exit 2; }
cd "$SMC_LEAN/$CO/Lean"
HEAD=$(git rev-parse HEAD)
[[ "$HEAD" == "$WANT"* ]] || { echo "ABORT: $CO is at $HEAD, not $WANT (fetch/checkout on the login node first)"; exit 2; }
git log --oneline -1
DIRTY=$(git status --porcelain --untracked-files=no | wc -l); echo "tracked files modified: $DIRTY"
(( DIRTY == 0 )) || { echo "ABORT: tracked files modified in $CO"; git status --short --untracked-files=no | head; exit 2; }
lean --version
[[ "$(readlink -f .lake/packages)" == "$(readlink -f $SMC_LEAN/packages)" ]] || { echo "ABORT: .lake/packages is not the shared $SMC_LEAN/packages"; exit 2; }
N=$(find $SMC_LEAN/packages/mathlib/.lake/build/lib -name "*.olean" | wc -l)
M=$(find $SMC_LEAN/packages/mathlib/Mathlib -name "*.lean" | wc -l)
echo "mathlib oleans: $N  (Mathlib .lean files: $M)"
if [ "$N" -lt "$M" ]; then echo "ABORT: Mathlib cache incomplete; not building Mathlib from source"; exit 3; fi
NB="$SMC_LEAN/logs/${CO}-${SLURM_JOB_ID:-nojob}-mathlib-nobuild.log"
if ! lake build Mathlib --no-build > "$NB" 2>&1; then
  echo "ABORT: lake reports Mathlib not up to date (would rebuild shared packages); see $NB"; tail -5 "$NB"; exit 4
fi
echo "Mathlib up to date (no rebuild)"
echo "################ statement_guard.sh"
time bash scripts/statement_guard.sh; G=$?
echo "statement_guard.sh exit $G"
echo "################ check.sh (final mode)"
time bash scripts/check.sh; C=$?
echo "check.sh exit $C"
echo "SUMMARY $CO $HEAD guard=$([[ $G == 0 ]] && echo PASS || echo FAIL) check=$([[ $C == 0 ]] && echo PASS || echo FAIL)"
echo "end $(date -Is)"
(( G == 0 && C == 0 ))
