#!/bin/bash
#SBATCH --job-name=smclean-thm4nv-chk
#SBATCH --partition=commons
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=16
#SBATCH --mem=64G
#SBATCH --time=04:00:00
#SBATCH --output=/scratch/fb31/smc_lean/logs/thm4nv-%j.slurm.out
# SMC Lean THM4 NON-VACUITY staged build/check on node-local /tmp (thm4_stage_job.sh + an extra step:
# `#check` of the 9 mains and `#print axioms` of the 7 witnesses of SmcBvs/Thm4/NonVacuity.lean, as cor3_stage_job.sh).
# Usage (after `git -C $SMC_LEAN/thm4 fetch origin lean/thm4` on login node):
#   nots_submit.sh thm4nv_stage_job.sh <sha> <label> [final|checkpoint]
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
LOG="$SMC_LEAN/logs/thm4nv-$LABEL-$J.out"
exec > "$LOG" 2>&1
echo "thm4nv_stage_job: want $WANT label $LABEL mode $RUN_MODE job $J host $(hostname) cpus $(nproc) start $(date -Is)"
echo "ELAN_HOME=$ELAN_HOME"
[[ -d "$SMC_LEAN/thm4/.git" ]] || { echo "ABORT: missing $SMC_LEAN/thm4"; exit 2; }

STAGE=/tmp/smclean-thm4nv-$J
trap 'exit 143' TERM INT
trap 'cd /; rm -rf "$STAGE"; echo "staging dir removed: $([[ -e $STAGE ]] && echo NO || echo yes)"' EXIT
mkdir -p "$STAGE"
git clone -q --no-hardlinks "$SMC_LEAN/thm4" "$STAGE/clone" || { echo "ABORT: clone failed"; exit 2; }
git -C "$STAGE/clone" fetch -q "$SMC_LEAN/thm4" "+refs/remotes/origin/*:refs/remotes/origin/*" "+refs/tags/*:refs/tags/*" 2>/dev/null || true
git -C "$STAGE/clone" checkout -q "$WANT" || { echo "ABORT: $WANT not in $SMC_LEAN/thm4 (fetch on login node first)"; exit 2; }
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
NB="$SMC_LEAN/logs/thm4nv-$LABEL-$J-mathlib-nobuild.log"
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
cp .lake/check_build.log "$SMC_LEAN/logs/thm4nv-$LABEL-$J-check_build.log" 2>/dev/null || true
echo "--- errors in the build log:"; grep -E "^error" .lake/check_build.log | head -40 || true
echo "################ extra: #check of the 9 mains & NonVacuity axiom audit"
WIT=(thm4_nv_fixed thm4_nv_scored thm4_nv_part5 thm4_nv_random_fixedN thm4_nv_random_asymp thm4_nv_guarded thm4_nv_worst_case)
{ echo "import SmcBvs.Thm4.Proof"; echo "import SmcBvs.Thm4.NonVacuity"
  for m in thm_smc_part1 thm_smc_part2 thm_smc_part3 thm_smc_part4 thm_smc_part5 thm_smc_random_calib_fixedN thm_smc_random_calib_asymp thm_smc_guarded thm_smc_worst_case; do echo "#check @SmcBvs.$m"; done
  for w in "${WIT[@]}"; do echo "#print axioms SmcBvs.$w"; done; } > "$STAGE/check_extra.lean"
lake env lean "$STAGE/check_extra.lean" > "$STAGE/check_extra.out" 2>&1; E=$?
grep -E "depends on axioms|does not depend on any axioms|^.*error" "$STAGE/check_extra.out"
echo "check_extra lean exit $E"
NW=$(grep -cE "^'SmcBvs\.thm4_nv_[A-Za-z0-9_]+' (depends on axioms|does not depend on any axioms)" "$STAGE/check_extra.out")
(( NW == ${#WIT[@]} )) || { echo "FAIL: axiom report for $NW of ${#WIT[@]} witnesses"; E=1; }
BAD=$(grep -E "^'SmcBvs\.thm4_nv_" "$STAGE/check_extra.out" | grep -oE "\[[^]]*\]" | tr -d '[]' | tr ',' '\n' \
      | sed 's/^ *//; s/ *$//' | grep -vxE "propext|Classical\.choice|Quot\.sound" | sort -u | tr '\n' ' ')
[[ -z "$BAD" ]] || { echo "FAIL: witness axioms outside {propext, Classical.choice, Quot.sound}: $BAD"; E=1; }
echo "check_extra exit $E"

echo "SUMMARY $LABEL $HEAD mode=$RUN_MODE check=$([[ $C == 0 ]] && echo PASS || echo FAIL) extra=$([[ $E == 0 ]] && echo PASS || echo FAIL)"
echo "end $(date -Is)"
(( C == 0 && E == 0 ))
