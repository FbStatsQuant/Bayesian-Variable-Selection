#!/bin/bash
#SBATCH --job-name=smclean-thm4-w3diag
#SBATCH --partition=commons
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=16
#SBATCH --mem=64G
#SBATCH --time=01:00:00
#SBATCH --output=/scratch/fb31/smc_lean/logs/thm4-diag-%j.slurm.out
set -uo pipefail
WANT="${1:?usage: $0 <sha> <label>}"
LABEL="${2:?usage: $0 <sha> <label>}"

source /scratch/fb31/smc_lean/env.sh
J=${SLURM_JOB_ID:-nojob}
LOG="$SMC_LEAN/logs/thm4-diag-$LABEL-$J.out"
exec > "$LOG" 2>&1
echo "thm4_diag_job: want $WANT label $LABEL job $J host $(hostname) cpus $(nproc) start $(date -Is)"
echo "ELAN_HOME=$ELAN_HOME"
[[ -d "$SMC_LEAN/thm4/.git" ]] || { echo "ABORT: missing $SMC_LEAN/thm4"; exit 2; }
[[ -d "$SMC_LEAN/thm4_wip/$LABEL" ]] || { echo "ABORT: missing $SMC_LEAN/thm4_wip/$LABEL"; exit 2; }

STAGE=/tmp/smclean-thm4-diag-$J
trap 'exit 143' TERM INT   # manager 12-09: make scancel run the EXIT cleanup
trap 'cd /; rm -rf "$STAGE"; echo "staging dir removed: $([[ -e $STAGE ]] && echo NO || echo yes)"' EXIT
mkdir -p "$STAGE"
git clone -q --no-hardlinks "$SMC_LEAN/thm4" "$STAGE/clone" || { echo "ABORT: clone failed"; exit 2; }
git -C "$STAGE/clone" fetch -q "$SMC_LEAN/thm4" "+refs/remotes/origin/*:refs/remotes/origin/*" "+refs/tags/*:refs/tags/*" 2>/dev/null || true
git -C "$STAGE/clone" checkout -q "$WANT" || { echo "ABORT: $WANT not in $SMC_LEAN/thm4"; exit 2; }
HEAD=$(git -C "$STAGE/clone" rev-parse HEAD); echo "HEAD $HEAD"; git -C "$STAGE/clone" log --oneline -1

TCSRC=$ELAN_HOME/toolchains/leanprover--lean4---v4.35.0-rc2
[[ -x "$TCSRC/bin/lean" && -x "$TCSRC/bin/lake" ]] || { echo "ABORT: shared toolchain missing at $TCSRC"; exit 2; }
N=$(find $SMC_LEAN/packages/mathlib/.lake/build/lib -name "*.olean" | wc -l)
M=$(find $SMC_LEAN/packages/mathlib/Mathlib -name "*.lean" | wc -l)
echo "mathlib oleans: $N  (Mathlib .lean files: $M)"
(( N >= M )) || { echo "ABORT: Mathlib cache incomplete"; exit 3; }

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
NB="$SMC_LEAN/logs/thm4-diag-$LABEL-$J-mathlib-nobuild.log"
use_staged() { export PATH="$STAGE/toolchain/bin:$ORIGPATH"; rm -f .lake/packages; ln -s "$STAGE/packages" .lake/packages; MODE=staged; }
use_shared() { export PATH="$ORIGPATH"; rm -f .lake/packages; ln -s "$SMC_LEAN/packages" .lake/packages; MODE=shared; }
OKNB=0
if (( STAGED )); then use_staged; lake build Mathlib --no-build > "$NB" 2>&1 && OKNB=1; fi
if (( ! OKNB )); then use_shared; lake build Mathlib --no-build > "$NB" 2>&1 && OKNB=1; fi
(( OKNB )) || { echo "ABORT: Mathlib not up to date (would rebuild); see $NB"; tail -5 "$NB"; exit 4; }
echo "Mathlib up to date (no rebuild); mode=$MODE"
lean --version
lean --version | grep -q "version 4.35.0-rc2.*commit 11acb17ec6b07a8f9e9173e6845197929540936b" || { echo "ABORT: wrong toolchain"; exit 2; }

echo "################ Step A: build full merged SmcBvs base tree"
time lake build SmcBvs
A_RC=$?
echo "Step A exit=$A_RC"
(( A_RC == 0 )) || { echo "ABORT: Step A failed"; exit $A_RC; }

echo "################ Step B: overlay $LABEL and test all *.lean modules"
cp -f "$SMC_LEAN/thm4_wip/$LABEL/"*.lean SmcBvs/Thm4/
sha256sum "$SMC_LEAN/thm4_wip/$LABEL/"*.lean

ALL_RC=0
for f in $(ls "$SMC_LEAN/thm4_wip/$LABEL/"*.lean | sort); do
  m=$(basename "$f" .lean)
  MLOG="$SMC_LEAN/logs/thm4-diag-$LABEL-$J-$m.log"
  echo "=== Building SmcBvs.Thm4.$m ==="
  time lake build "SmcBvs.Thm4.$m" > "$MLOG" 2>&1
  RC=$?
  SCNT=$(grep -cE '\b(sorry|admit|native_decide|axiom)\b' "SmcBvs/Thm4/$m.lean" || true)
  echo "MODULE $m exit=$RC sorry_tokens=$SCNT log=$MLOG"
  if (( RC != 0 )); then
    ALL_RC=1
    echo "--- $m errors (first 40 matches + context) ---"
    grep -nE -A 4 'error:' "$MLOG" | head -120 || tail -40 "$MLOG"
  else
    WCNT=$(grep -c 'warning:' "$MLOG" || true)
    echo "--- $m warnings=$WCNT ---"
  fi
done
echo "SUMMARY_DIAG $LABEL $HEAD all_rc=$ALL_RC"
echo "end $(date -Is)"
exit $ALL_RC
