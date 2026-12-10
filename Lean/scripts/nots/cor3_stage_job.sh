#!/bin/bash
#SBATCH --job-name=smclean-cor3-chk
#SBATCH --partition=commons
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=16
#SBATCH --mem=64G
#SBATCH --time=04:00:00
#SBATCH --output=/scratch/fb31/smc_lean/logs/cor3-%j.slurm.out
# SMC Lean COR3: protected-diff guard + check.sh (FINAL or --allow-sorry for CP1) for one commit, COLD build,
# staged to node-local /tmp (fresh clone of commit, copy of $ELAN_HOME toolchain and shared packages).
# Staging dir is deleted on exit. Read-only use of shared toolchain/packages; aborts if Mathlib would rebuild.
# Usage (login node: `git -C $SMC_LEAN/cor3 fetch origin lean/cor3` first so cor3 has <sha>):
#   /scratch/fb31/smc_lean/nots_submit.sh /scratch/fb31/smc_lean/cor3_stage_job.sh cor3 <sha> <label> [--allow-sorry]
SRC_CO="${1:?usage}"; WANT="${2:?usage}"; LABEL="${3:?usage}"; MODE_ARG="${4:-}"
ALLOW_FLAG=""
[[ "$MODE_ARG" == "--allow-sorry" ]] && ALLOW_FLAG="--allow-sorry"
source /scratch/fb31/smc_lean/env.sh
J=${SLURM_JOB_ID:-nojob}
LOG="$SMC_LEAN/logs/cor3-$LABEL-$J.out"
exec > "$LOG" 2>&1
echo "cor3_stage_job: src $SRC_CO want $WANT label $LABEL allow='$ALLOW_FLAG' job $J host $(hostname) cpus $(nproc) start $(date -Is)"
echo "ELAN_HOME=$ELAN_HOME"
[[ "$SRC_CO" =~ ^[A-Za-z0-9_-]+$ && -d "$SMC_LEAN/$SRC_CO/.git" ]] || { echo "ABORT: no checkout $SRC_CO"; exit 2; }
STAGE=/tmp/smclean-cor3-$J
trap 'exit 143' TERM INT   # manager 12-09: make scancel run the EXIT cleanup
trap 'cd /; rm -rf "$STAGE"; echo "staging dir removed: $([[ -e $STAGE ]] && echo NO || echo yes)"' EXIT
mkdir -p "$STAGE"
git clone -q --no-hardlinks "$SMC_LEAN/$SRC_CO" "$STAGE/clone" || { echo "ABORT: clone failed"; exit 2; }
git -C "$STAGE/clone" fetch -q "$SMC_LEAN/$SRC_CO" "+refs/remotes/origin/*:refs/remotes/origin/*" "+refs/tags/*:refs/tags/*" 2>/dev/null
git -C "$STAGE/clone" checkout -q "$WANT" || { echo "ABORT: $WANT not in $SRC_CO (fetch on login node first)"; exit 2; }
HEAD=$(git -C "$STAGE/clone" rev-parse HEAD); echo "HEAD $HEAD"; git -C "$STAGE/clone" log --oneline -1

TCSRC=$ELAN_HOME/toolchains/leanprover--lean4---v4.35.0-rc2
[[ -x "$TCSRC/bin/lean" && -x "$TCSRC/bin/lake" ]] || { echo "ABORT: shared toolchain missing at $TCSRC"; exit 2; }
N=$(find "$SMC_LEAN/packages/mathlib/.lake/build/lib" -name "*.olean" | wc -l)
M=$(find "$SMC_LEAN/packages/mathlib/Mathlib" -name "*.lean" | wc -l)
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
NB="$SMC_LEAN/logs/cor3-$LABEL-$J-mathlib-nobuild.log"
use_staged() { export PATH="$STAGE/toolchain/bin:$ORIGPATH"; rm -f .lake/packages; ln -s "$STAGE/packages" .lake/packages; MODE=staged; }
use_shared() { export PATH="$ORIGPATH"; rm -f .lake/packages; ln -s "$SMC_LEAN/packages" .lake/packages; MODE=shared; }
OKNB=0
if (( STAGED )); then use_staged; lake build Mathlib --no-build > "$NB" 2>&1 && OKNB=1; fi
if (( ! OKNB )); then use_shared; lake build Mathlib --no-build > "$NB" 2>&1 && OKNB=1; fi
(( OKNB )) || { echo "ABORT: Mathlib not up to date (would rebuild); see $NB"; tail -5 "$NB"; exit 4; }
echo "Mathlib up to date (no rebuild); mode=$MODE"
lean --version
lean --version | grep -q "version 4.35.0-rc2.*commit 11acb17ec6b07a8f9e9173e6845197929540936b" || { echo "ABORT: wrong toolchain"; exit 2; }

echo "################ protected files diff vs origin/main"
BASE_REF="origin/main"
git -C "$STAGE/clone" rev-parse -q --verify "$BASE_REF" > /dev/null || BASE_REF="1e29223c"
echo "Checking protected files against $BASE_REF"
BASE_DIFF=$(git -C "$STAGE/clone" diff "$BASE_REF" HEAD -- \
  Lean/lean-toolchain Lean/lakefile.toml Lean/lake-manifest.json \
  Lean/SmcBvs/Model Lean/SmcBvs/Prior Lean/SmcBvs/Posterior Lean/SmcBvs/Hellinger \
  Lean/SmcBvs/LinAlg Lean/SmcBvs/Assumptions Lean/SmcBvs/Design Lean/SmcBvs/Dist \
  Lean/SmcBvs/Probability Lean/SmcBvs/Scale Lean/SmcBvs/Size \
  Lean/SmcBvs/ThmD Lean/SmcBvs/ThmS Lean/SmcBvs/Cor2G Lean/SmcBvs/Cor2 Lean/SmcBvs/ThmM)
if [[ -z "$BASE_DIFF" ]]; then
  echo "BASE PASS: zero diffs on all 18 verified mains & dependencies vs $BASE_REF"
  B=0
else
  echo "BASE FAIL: unexpected diffs vs $BASE_REF"
  echo "$BASE_DIFF" | head -40
  B=1
fi

echo "################ check.sh $ALLOW_FLAG"
time bash scripts/check.sh $ALLOW_FLAG; C=$?
echo "check.sh exit $C"
cp .lake/check_build.log "$SMC_LEAN/logs/cor3-$LABEL-$J-check_build.log" 2>/dev/null
echo "--- errors in the build log:"; grep -E "^error" .lake/check_build.log | head -40
echo "--- error counts per Cor3 file:"; grep -oE "^error: SmcBvs/Cor3/[A-Za-z0-9_]+\.lean" .lake/check_build.log | sort | uniq -c

echo "################ extra #check & NonVacuity axiom audit"
cat > "$STAGE/check_extra.lean" << 'EOF'
import SmcBvs.Cor3.Proof
import SmcBvs.Cor3.NonVacuity
#check @SmcBvs.cor_coef_Ia
#check @SmcBvs.cor_coef_Ib
#check @SmcBvs.cor_coef_IIa_transfer
#check @SmcBvs.cor_coef_IIa
#check @SmcBvs.cor_coef_IIa_window
#check @SmcBvs.cor_coef_IIb
#print axioms SmcBvs.cor3_w_p1_nonnull
#print axioms SmcBvs.cor3_w_p1_null
#print axioms SmcBvs.cor3_window_of_global
#print axioms SmcBvs.cor3_ov_witness
#print axioms SmcBvs.cor3_null_witness
#print axioms SmcBvs.cor3_transfer_witness
EOF
lake env lean "$STAGE/check_extra.lean"; E=$?
echo "check_extra exit $E"

echo "SUMMARY $LABEL $HEAD base=$([[ $B == 0 ]] && echo PASS || echo FAIL) check=$([[ $C == 0 ]] && echo PASS || echo FAIL) extra=$([[ $E == 0 ]] && echo PASS || echo FAIL)"
echo "end $(date -Is)"
(( C == 0 && B == 0 && E == 0 ))
