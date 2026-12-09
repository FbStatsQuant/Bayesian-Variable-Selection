#!/bin/bash
#SBATCH --job-name=smclean-p1bt12-b
#SBATCH --partition=commons
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=16
#SBATCH --mem=64G
#SBATCH --time=02:00:00
#SBATCH --output=/scratch/fb31/smc_lean/logs/p1bt12-%j.slurm.out
# SMC Lean P1B-THM12 (Thm 1/2 pod): staged offline build of explicit targets on node-local /tmp.
# Copy of record: Lean/scripts/nots/p1bt12_stage_job.sh (adapted from the Cor 2G pod stage job).
# Usage (login node: git checkout <sha> in $SMC_LEAN/<src-co> first):
#   nots_submit.sh p1bt12_stage_job.sh <src-co> <sha> <label> <target> [<target> ...]
# Log: $SMC_LEAN/logs/p1bt12-<label>-<jobid>.out
SRC_CO="${1:?usage: p1bt12_stage_job.sh <src-co> <sha> <label> <targets...>}"; shift
WANT="${1:?usage}"; shift
LABEL="${1:?usage}"; shift
(( $# >= 1 )) || { echo "ABORT: no build targets"; exit 2; }
TARGETS=("$@")

source /scratch/fb31/smc_lean/env.sh
J=${SLURM_JOB_ID:-nojob}
LOG="$SMC_LEAN/logs/p1bt12-$LABEL-$J.out"
exec > "$LOG" 2>&1
echo "p1bt12_stage_job: src $SRC_CO want $WANT label $LABEL targets ${TARGETS[*]} job $J host $(hostname) cpus $(nproc) start $(date -Is)"
echo "ELAN_HOME=$ELAN_HOME"
[[ "$SRC_CO" =~ ^[A-Za-z0-9_-]+$ && -d "$SMC_LEAN/$SRC_CO/.git" ]] || { echo "ABORT: no checkout $SRC_CO"; exit 2; }
for t in "${TARGETS[@]}"; do
  [[ "$t" =~ ^SmcBvs(\.[A-Za-z0-9_]+)*$ ]] || { echo "ABORT: bad target $t"; exit 2; }
done

STAGE=/tmp/smclean-p1bt12-$J
trap 'exit 143' TERM INT
trap 'cd /; rm -rf "$STAGE"; echo "staging dir removed: $([[ -e $STAGE ]] && echo NO || echo yes)"' EXIT
mkdir -p "$STAGE"
git clone -q --no-hardlinks "$SMC_LEAN/$SRC_CO" "$STAGE/clone" || { echo "ABORT: clone failed"; exit 2; }
git -C "$STAGE/clone" fetch -q "$SMC_LEAN/$SRC_CO" "+refs/remotes/origin/*:refs/remotes/origin/*" "+refs/tags/*:refs/tags/*" 2>/dev/null || true
git -C "$STAGE/clone" checkout -q "$WANT" || { echo "ABORT: $WANT not in $SRC_CO (fetch/checkout on login node first)"; exit 2; }
HEAD=$(git -C "$STAGE/clone" rev-parse HEAD)
echo "HEAD $HEAD"
git -C "$STAGE/clone" log --oneline -1
# Statement files: informational only (main already differs from lean-thm2-short by one docstring label; the gate is
# statement_guard.sh guards 2 and 3, run by short_stage_job.sh).
if git -C "$STAGE/clone" rev-parse -q --verify origin/main > /dev/null; then
  git -C "$STAGE/clone" diff --quiet origin/main -- Lean/SmcBvs/ThmS/Statement.lean Lean/SmcBvs/ThmD/Statement.lean     && echo "STATEMENT files = origin/main" || echo "WARN: ThmS/ThmD Statement.lean differ from origin/main"
fi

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
NB="$SMC_LEAN/logs/p1bt12-$LABEL-$J-mathlib-nobuild.log"
use_staged() { export PATH="$STAGE/toolchain/bin:$ORIGPATH"; rm -f .lake/packages; ln -s "$STAGE/packages" .lake/packages; MODE=staged; }
use_shared() { export PATH="$ORIGPATH"; rm -f .lake/packages; ln -s "$SMC_LEAN/packages" .lake/packages; MODE=shared; }
OKNB=0
if (( STAGED )); then use_staged; lake build Mathlib --no-build > "$NB" 2>&1 && OKNB=1; fi
if (( ! OKNB )); then use_shared; lake build Mathlib --no-build > "$NB" 2>&1 && OKNB=1; fi
(( OKNB )) || { echo "ABORT: Mathlib not up to date (would rebuild); see $NB"; tail -20 "$NB"; exit 4; }
echo "Mathlib up to date (no rebuild); mode=$MODE"
lean --version
lean --version | grep -q "version 4.35.0-rc2.*commit 11acb17ec6b07a8f9e9173e6845197929540936b" || { echo "ABORT: wrong toolchain"; exit 2; }

BL="$SMC_LEAN/logs/p1bt12-$LABEL-$J-build.log"
echo "################ lake build ${TARGETS[*]}"
time lake build "${TARGETS[@]}" > "$BL" 2>&1; B=$?
echo "lake build exit $B  full log $BL"
echo "--- errors / failures:"
grep -E "^error|: error|^✖|^✗|failed" "$BL" | head -200
echo "--- sorry / axiom / native_decide warnings:"
grep -E "declaration uses 'sorry'|native_decide|axiom" "$BL" | head -30
echo "SUMMARY $LABEL $HEAD build=$([[ $B == 0 ]] && echo PASS || echo FAIL)"
echo "end $(date -Is)"
exit $B

