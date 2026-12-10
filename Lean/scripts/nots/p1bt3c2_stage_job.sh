#!/bin/bash
#SBATCH --job-name=smclean-p1bt3c2-final
#SBATCH --partition=commons
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=16
#SBATCH --mem=64G
#SBATCH --time=04:00:00
#SBATCH --output=/scratch/fb31/smc_lean/logs/p1bt3c2-%j.slurm.out
# SMC Lean P1B Thm 3 + Cor 2 pod (lean/p1b-thm3-cor2; scope B3 = Cor2/LemmaR only): locks + check.sh FINAL for one
# commit, COLD build, staged to node-local /tmp (fresh clone of the commit, copy of the $ELAN_HOME toolchain and
# of the shared packages), as scripts/nots/thm3_stage_job.sh. The staging dir is deleted on exit. Read-only use of
# the shared toolchain/packages; aborts if Mathlib would rebuild.
# Usage (login node: `git -C $SMC_LEAN/<src> fetch origin` and `git -C $SMC_LEAN/<src> checkout <sha>` first):
#   /scratch/fb31/smc_lean/nots_submit.sh /scratch/fb31/smc_lean/p1bt3c2_stage_job.sh <src> <sha> <label> <main-sha>
# <main-sha> = the main the branch was merged with: the only Lean/ library diff allowed against it is
# Lean/SmcBvs/Cor2/LemmaR.lean.
SRC_CO="${1:?usage}"; WANT="${2:?usage}"; LABEL="${3:?usage}"; MAINSHA="${4:?usage}"
source /scratch/fb31/smc_lean/env.sh
J=${SLURM_JOB_ID:-nojob}
LOG="$SMC_LEAN/logs/p1bt3c2-$LABEL-$J.out"
exec > "$LOG" 2>&1
echo "p1bt3c2_stage_job: src $SRC_CO want $WANT label $LABEL main $MAINSHA job $J host $(hostname) cpus $(nproc) start $(date -Is)"
echo "ELAN_HOME=$ELAN_HOME"
[[ "$SRC_CO" =~ ^[A-Za-z0-9_-]+$ && -d "$SMC_LEAN/$SRC_CO/.git" ]] || { echo "ABORT: no checkout $SRC_CO"; exit 2; }
STAGE=/tmp/smclean-p1bt3c2-$J
trap 'exit 143' TERM INT   # manager 12-09: make scancel run the EXIT cleanup
trap 'cd /; rm -rf "$STAGE"; echo "staging dir removed: $([[ -e $STAGE ]] && echo NO || echo yes)"' EXIT
mkdir -p "$STAGE"
git clone -q --no-hardlinks "$SMC_LEAN/$SRC_CO" "$STAGE/clone" || { echo "ABORT: clone failed"; exit 2; }
git -C "$STAGE/clone" fetch -q "$SMC_LEAN/$SRC_CO" "+refs/remotes/origin/*:refs/remotes/origin/*" "+refs/tags/*:refs/tags/*" 2>/dev/null
git -C "$STAGE/clone" checkout -q "$WANT" || { echo "ABORT: $WANT not in $SRC_CO (fetch on login node first)"; exit 2; }
HEAD=$(git -C "$STAGE/clone" rev-parse HEAD); echo "HEAD $HEAD"; git -C "$STAGE/clone" log --oneline -1
git -C "$STAGE/clone" rev-parse -q --verify lean-thm2-original > /dev/null || echo "WARN: tag lean-thm2-original missing in clone"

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
NB="$SMC_LEAN/logs/p1bt3c2-$LABEL-$J-mathlib-nobuild.log"
use_staged() { export PATH="$STAGE/toolchain/bin:$ORIGPATH"; rm -f .lake/packages; ln -s "$STAGE/packages" .lake/packages; MODE=staged; }
use_shared() { export PATH="$ORIGPATH"; rm -f .lake/packages; ln -s "$SMC_LEAN/packages" .lake/packages; MODE=shared; }
OKNB=0
if (( STAGED )); then use_staged; lake build Mathlib --no-build > "$NB" 2>&1 && OKNB=1; fi
if (( ! OKNB )); then use_shared; lake build Mathlib --no-build > "$NB" 2>&1 && OKNB=1; fi
(( OKNB )) || { echo "ABORT: Mathlib not up to date (would rebuild); see $NB"; tail -5 "$NB"; exit 4; }
echo "Mathlib up to date (no rebuild); mode=$MODE"
lean --version
lean --version | grep -q "version 4.35.0-rc2.*commit 11acb17ec6b07a8f9e9173e6845197929540936b" || { echo "ABORT: wrong toolchain"; exit 2; }

echo "################ locks"
CL="$STAGE/clone"; L=0
git -C "$CL" merge-base --is-ancestor "$MAINSHA" HEAD && echo "LOCK main $MAINSHA is an ancestor of HEAD: PASS" || { echo "LOCK main ancestor: FAIL"; L=1; }
CH=$(git -C "$CL" diff --name-only --no-renames "$MAINSHA" HEAD -- Lean/SmcBvs Lean/SmcBvs.lean Lean/lean-toolchain Lean/lakefile.toml Lean/lake-manifest.json Lean/scripts/check.sh Lean/scripts/statement_guard.sh)
echo "library/pin/gate files changed vs main: [$(echo $CH)]"
[[ "$CH" == "Lean/SmcBvs/Cor2/LemmaR.lean" ]] && echo "LOCK only Cor2/LemmaR.lean changed: PASS" || { echo "LOCK changed-file set: FAIL"; L=1; }
D3=$(git -C "$CL" diff --name-only --no-renames lean-thm3-original HEAD -- Lean/SmcBvs/ThmM)
[[ -z "$D3" ]] && echo "LOCK ThmM/ identical to lean-thm3-original: PASS" || { echo "LOCK ThmM: FAIL [$D3]"; L=1; }
D2=$(git -C "$CL" diff --name-only --no-renames lean-cor2-original HEAD -- Lean/SmcBvs/Cor2/Statement.lean Lean/SmcBvs/Cor2/Proof.lean)
[[ -z "$D2" ]] && echo "LOCK Cor2/Statement.lean, Cor2/Proof.lean identical to lean-cor2-original: PASS" || { echo "LOCK Cor2: FAIL [$D2]"; L=1; }
HS=$(sed -n '34,59p' SmcBvs/ThmM/Proof.lean | sha256sum | cut -d' ' -f1)
[[ "$HS" == "f327c3b7948092c49ad7a0592cf7accceb54da6a27c53f871ea1b80cc9b11bca" ]] && echo "LOCK thm_mis header sha256 $HS: PASS" || { echo "LOCK thm_mis header sha256 $HS: FAIL"; L=1; }
sig() { awk '/^theorem CandGaussianResidual.hpm_mpm_of_outerExpLE /{f=1} f{print} f&&/:= by$/{exit}' | sha256sum | cut -d' ' -f1; }
S1=$(sig < SmcBvs/Cor2/LemmaR.lean); S0=$(git -C "$CL" show "$MAINSHA:Lean/SmcBvs/Cor2/LemmaR.lean" | sig)
[[ "$S1" == "$S0" ]] && echo "LOCK hpm_mpm_of_outerExpLE signature text identical to main ($S1): PASS" || { echo "LOCK hpm_mpm_of_outerExpLE signature: FAIL ($S1 vs $S0)"; L=1; }

echo "################ check.sh (final mode)"
time bash scripts/check.sh; C=$?
echo "check.sh exit $C"
cp .lake/check_build.log "$SMC_LEAN/logs/p1bt3c2-$LABEL-$J-check_build.log" 2>/dev/null
echo "--- errors in the build log:"; grep -E "^error" .lake/check_build.log | head -40
echo "--- warnings in Cor2/LemmaR:"; grep -E "^warning.*Cor2/LemmaR" .lake/check_build.log | head -20

E=1
if (( C == 0 )); then
  echo "################ extra #check & #print axioms (B3 lemma, the Cor 2 and Thm 3 mains)"
  cat > "$STAGE/p1bt3c2_extra.lean" << 'EOFLEAN'
import SmcBvs
#check @SmcBvs.CandGaussianResidual.hpm_mpm_of_outerExpLE
#print axioms SmcBvs.CandGaussianResidual.hpm_mpm_of_outerExpLE
#print axioms SmcBvs.cor_many_select
#print axioms SmcBvs.cor_many_dist
#print axioms SmcBvs.cor_many_dist_window
#print axioms SmcBvs.thm_mis
EOFLEAN
  lake env lean "$STAGE/p1bt3c2_extra.lean" 2>&1 | tee "$STAGE/extra.out"; E=${PIPESTATUS[0]}
  grep -q "sorryAx" "$STAGE/extra.out" && E=1
  echo "extra exit $E"
fi
echo "################ line ledger (lean_length.py)"
python3 scripts/lean_length.py 2>/dev/null | grep -i "whole library" || echo "(lean_length.py not run on this node)"
echo "SUMMARY $LABEL $HEAD locks=$([[ $L == 0 ]] && echo PASS || echo FAIL) check=$([[ $C == 0 ]] && echo PASS || echo FAIL) extra=$([[ $E == 0 ]] && echo PASS || echo FAIL)"
echo "end $(date -Is)"
(( L == 0 && C == 0 && E == 0 ))
