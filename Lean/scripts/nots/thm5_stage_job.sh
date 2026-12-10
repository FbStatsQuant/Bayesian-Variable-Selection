#!/bin/bash
#SBATCH --job-name=smclean-thm5-chk
#SBATCH --partition=commons
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=16
#SBATCH --mem=64G
#SBATCH --time=04:00:00
#SBATCH --output=/scratch/fb31/smc_lean/logs/thm5-%j.slurm.out
# SMC Lean THM5 staged build/check on node-local /tmp (modeled on short_stage_job.sh).
# Usage (after `git -C $SMC_LEAN/thm5 fetch origin lean/thm5` on login node):
#   nots_submit.sh thm5_stage_job.sh <sha> <label> [final|checkpoint]
set -uo pipefail
WANT="${1:?usage: $0 <sha> <label> [final|checkpoint]}"
LABEL="${2:?usage: $0 <sha> <label> [final|checkpoint]}"
RUN_MODE="${3:-final}"
case "$RUN_MODE" in
  final) CHECK_FLAGS=() ;;
  checkpoint) CHECK_FLAGS=(--allow-sorry) ;;
  *) echo "ABORT: invalid mode '$RUN_MODE' (expected final or checkpoint)"; exit 2 ;;
esac

source /scratch/fb31/smc_lean/env.sh
J=${SLURM_JOB_ID:-nojob}
LOG="$SMC_LEAN/logs/thm5-$LABEL-$J.out"
exec > "$LOG" 2>&1
echo "thm5_stage_job: want $WANT label $LABEL mode $RUN_MODE job $J host $(hostname) cpus $(nproc) start $(date -Is)"
echo "ELAN_HOME=$ELAN_HOME"
[[ -d "$SMC_LEAN/thm5/.git" ]] || { echo "ABORT: missing $SMC_LEAN/thm5"; exit 2; }

STAGE=/tmp/smclean-thm5-$J
trap 'exit 143' TERM INT
trap 'cd /; rm -rf "$STAGE"; echo "staging dir removed: $([[ -e $STAGE ]] && echo NO || echo yes)"' EXIT
mkdir -p "$STAGE"
git clone -q --no-hardlinks "$SMC_LEAN/thm5" "$STAGE/clone" || { echo "ABORT: clone failed"; exit 2; }
git -C "$STAGE/clone" fetch -q "$SMC_LEAN/thm5" "+refs/remotes/origin/*:refs/remotes/origin/*" "+refs/tags/*:refs/tags/*" 2>/dev/null || true
git -C "$STAGE/clone" checkout -q "$WANT" || { echo "ABORT: $WANT not in $SMC_LEAN/thm5 (fetch on login node first)"; exit 2; }
HEAD=$(git -C "$STAGE/clone" rev-parse HEAD); echo "HEAD $HEAD"; git -C "$STAGE/clone" log --oneline -1

TCSRC=$ELAN_HOME/toolchains/leanprover--lean4---v4.35.0-rc2
[[ -x "$TCSRC/bin/lean" && -x "$TCSRC/bin/lake" ]] || { echo "ABORT: shared toolchain missing at $TCSRC"; exit 2; }
N=$(find $SMC_LEAN/packages/mathlib/.lake/build/lib -name "*.olean" | wc -l)
M=$(find $SMC_LEAN/packages/mathlib/Mathlib -name "*.lean" | wc -l)
echo "mathlib oleans: $N  (Mathlib .lean files: $M)"
(( N >= M )) || { echo "ABORT: Mathlib cache incomplete; not building Mathlib"; exit 3; }

ORIGPATH="$PATH"; t0=$SECONDS
pcopy() {
  mkdir -p "$2" && ( cd "$1" && find . -type d -print0 | ( cd "$2" && xargs -0 mkdir -p ) ) || return 1
  ( cd "$1" && find . \( -type f -o -type l \) -print0 | xargs -0 -P 16 -n 1000 cp -a --parents -t "$2" ) || return 1
  local a b; a=$(cd "$1" && find . \( -type f -o -type l \) | wc -l); b=$(cd "$2" && find . \( -type f -o -type l \) | wc -l)
  echo "pcopy $1 -> $2: $a source entries, $b copied"; [[ "$a" == "$b" ]]
}
STAGED=1
pcopy "$TCSRC" "$STAGE/toolchain" || STAGED=0
pcopy "$SMC_LEAN/packages" "$STAGE/packages" || STAGED=0
echo "staging ok=$STAGED in $((SECONDS - t0)) s"; df -Th /tmp | tail -1

cd "$STAGE/clone/Lean"; mkdir -p .lake
NB="$SMC_LEAN/logs/thm5-$LABEL-$J-mathlib-nobuild.log"
use_staged() { export PATH="$STAGE/toolchain/bin:$ORIGPATH"; rm -f .lake/packages; ln -s "$STAGE/packages" .lake/packages; MODE=staged; }
use_shared() { export PATH="$ORIGPATH"; rm -f .lake/packages; ln -s "$SMC_LEAN/packages" .lake/packages; MODE=shared; }
OKNB=0
if (( STAGED )); then use_staged; lake build Mathlib --no-build > "$NB" 2>&1 && OKNB=1; fi
if (( ! OKNB )); then use_shared; lake build Mathlib --no-build > "$NB" 2>&1 && OKNB=1; fi
(( OKNB )) || { echo "ABORT: Mathlib not up to date (would rebuild); see $NB"; tail -5 "$NB"; exit 4; }
echo "Mathlib up to date (no rebuild); mode=$MODE"
lean --version
lean --version | grep -q "version 4.35.0-rc2.*commit 11acb17ec6b07a8f9e9173e6845197929540936b" || { echo "ABORT: wrong toolchain"; exit 2; }

echo "################ check.sh ($RUN_MODE mode)"
time bash scripts/check.sh "${CHECK_FLAGS[@]}"; C=$?
echo "check.sh exit $C"
cp .lake/check_build.log "$SMC_LEAN/logs/thm5-$LABEL-$J-check_build.log" 2>/dev/null || true
echo "--- errors in the build log:"; grep -E "^error" .lake/check_build.log | head -40 || true
echo "SUMMARY $LABEL $HEAD mode=$RUN_MODE check=$([[ $C == 0 ]] && echo PASS || echo FAIL)"
echo "end $(date -Is)"
exit "$C"
