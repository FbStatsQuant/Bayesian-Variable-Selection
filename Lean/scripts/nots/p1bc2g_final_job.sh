#!/bin/bash
#SBATCH --job-name=smclean-p1bc2g-final
#SBATCH --partition=commons
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=16
#SBATCH --mem=64G
#SBATCH --exclude=bc12u33n[1-4]
#SBATCH --time=04:00:00
#SBATCH --output=/scratch/fb31/smc_lean/logs/p1bc2g-final-%j.slurm.out
# SMC Lean P1B-Cor2G FINAL (2026-12-09; from short_stage_job.sh): Cor2G statement lock + statement_guard.sh + check.sh FINAL for one commit, COLD build, staged to node-local
# /tmp (fresh clone of the commit, copy of the shared toolchain at $ELAN_HOME and of the shared packages), as in
# verify_fable/vfable_job.sh (Cor 2G verifier; ~18 min cold). The staging dir is deleted on exit. Read-only use of
# the shared toolchain and packages; never rebuilds Mathlib (aborts instead).
# Usage (login node: `git -C $SMC_LEAN/<src> fetch origin <branch>` first so <src> has the commit):
#   nots_submit.sh p1bc2g_final_job.sh <src-checkout> <sha> <label>
# Log: $SMC_LEAN/logs/p1bc2g-final-<label>-<jobid>.out, last lines SUMMARY. Copy of record: Lean/scripts/nots/p1bc2g_final_job.sh.
SRC_CO="${1:?usage}"; WANT="${2:?usage}"; LABEL="${3:?usage}"
source /scratch/fb31/smc_lean/env.sh
J=${SLURM_JOB_ID:-nojob}
LOG="$SMC_LEAN/logs/p1bc2g-final-$LABEL-$J.out"
exec > "$LOG" 2>&1
echo "p1bc2g_final_job: src $SRC_CO want $WANT label $LABEL job $J host $(hostname) cpus $(nproc) start $(date -Is)"
echo "ELAN_HOME=$ELAN_HOME"
[[ "$SRC_CO" =~ ^[A-Za-z0-9_-]+$ && -d "$SMC_LEAN/$SRC_CO/.git" ]] || { echo "ABORT: no checkout $SRC_CO"; exit 2; }
STAGE=/tmp/smclean-p1bc2g-final-$J
trap 'exit 143' TERM INT   # manager 12-09: make scancel run the EXIT cleanup
trap 'cd /; rm -rf "$STAGE"; echo "staging dir removed: $([[ -e $STAGE ]] && echo NO || echo yes)"' EXIT
mkdir -p "$STAGE"
git clone -q --no-hardlinks "$SMC_LEAN/$SRC_CO" "$STAGE/clone" || { echo "ABORT: clone failed"; exit 2; }
git -C "$STAGE/clone" fetch -q "$SMC_LEAN/$SRC_CO" "+refs/remotes/origin/*:refs/remotes/origin/*" "+refs/tags/*:refs/tags/*" 2>/dev/null
git -C "$STAGE/clone" checkout -q "$WANT" || { echo "ABORT: $WANT not in $SRC_CO (fetch on the login node first)"; exit 2; }
HEAD=$(git -C "$STAGE/clone" rev-parse HEAD); echo "HEAD $HEAD"; git -C "$STAGE/clone" log --oneline -1
git -C "$STAGE/clone" rev-parse -q --verify lean-thm2-original > /dev/null || echo "WARN: tag lean-thm2-original missing in the clone"
git -C "$STAGE/clone" rev-parse -q --verify lean-cor2g-original > /dev/null || { echo "ABORT: tag lean-cor2g-original missing"; exit 2; }
git -C "$STAGE/clone" diff --exit-code lean-cor2g-original -- Lean/SmcBvs/Cor2G/Statement.lean Lean/SmcBvs/Cor2G/Proof.lean   && echo "STATEMENT_LOCK PASS (Cor2G/Statement.lean, Cor2G/Proof.lean byte-identical to lean-cor2g-original)"   || { echo "ABORT: Cor2G Statement/Proof lock violated"; exit 2; }
git -C "$STAGE/clone" diff --quiet lean-cor2g-original -- Lean/SmcBvs/Cor2G/Part2   && echo "PART2 UNCHANGED vs lean-cor2g-original" || echo "NOTE: Cor2G/Part2 differs from lean-cor2g-original"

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
NB="$SMC_LEAN/logs/p1bc2g-final-$LABEL-$J-mathlib-nobuild.log"
use_staged() { export PATH="$STAGE/toolchain/bin:$ORIGPATH"; rm -f .lake/packages; ln -s "$STAGE/packages" .lake/packages; MODE=staged; }
use_shared() { export PATH="$ORIGPATH"; rm -f .lake/packages; ln -s "$SMC_LEAN/packages" .lake/packages; MODE=shared; }
OKNB=0
if (( STAGED )); then use_staged; lake build Mathlib --no-build > "$NB" 2>&1 && OKNB=1; fi
if (( ! OKNB )); then use_shared; lake build Mathlib --no-build > "$NB" 2>&1 && OKNB=1; fi
(( OKNB )) || { echo "ABORT: Mathlib not up to date (would rebuild); see $NB"; tail -5 "$NB"; exit 4; }
echo "Mathlib up to date (no rebuild); mode=$MODE"
lean --version
lean --version | grep -q "version 4.35.0-rc2.*commit 11acb17ec6b07a8f9e9173e6845197929540936b" || { echo "ABORT: wrong toolchain"; exit 2; }

echo "################ statement_guard.sh"
time bash scripts/statement_guard.sh; G=$?
echo "statement_guard.sh exit $G"
echo "################ check.sh (final mode)"
time bash scripts/check.sh; C=$?
echo "check.sh exit $C"
echo "################ cor2g_closure_guard.sh (statement closure of the 8 Cor 2G mains)"
bash scripts/cor2g_closure_guard.sh; K=$?
echo "cor2g_closure_guard.sh exit $K"
cp .lake/check/cor2g_closure.txt "$SMC_LEAN/logs/p1bc2g-final-$LABEL-$J-cor2g_closure.txt" 2>/dev/null
cp .lake/check_build.log "$SMC_LEAN/logs/p1bc2g-final-$LABEL-$J-check_build.log" 2>/dev/null
echo "--- errors in the build log:"; grep -E "^error" .lake/check_build.log | head -40
echo "SUMMARY $LABEL $HEAD guard=$([[ $G == 0 ]] && echo PASS || echo FAIL) check=$([[ $C == 0 ]] && echo PASS || echo FAIL) closure=$([[ $K == 0 ]] && echo PASS || echo FAIL)"
echo "end $(date -Is)"
(( G == 0 && C == 0 ))
