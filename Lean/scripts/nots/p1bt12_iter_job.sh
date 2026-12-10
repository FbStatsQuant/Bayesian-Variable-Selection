#!/bin/bash
#SBATCH --job-name=smclean-p1bt12-iter
#SBATCH --partition=commons
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=16
#SBATCH --mem=64G
#SBATCH --time=04:00:00
#SBATCH --output=/scratch/fb31/smc_lean/logs/p1bt12-%j.slurm.out
# SMC Lean P1B-THM12 (Thm 1/2 pod): WARM iteration job (development only; the gate uses the cold short_stage_job.sh).
# Adapted from Cor 3's cor3_iter_job.sh. Copy of record: Lean/scripts/nots/p1bt12_iter_job.sh.
# Stages one clone + toolchain + packages to node-local /tmp, builds the warm targets once, then serves compile requests from
# the queue $SMC_LEAN/p1bt12_iter/req so that a fix round costs an incremental build (minutes) instead of a cold job.
# Only the P1B-THM12 lead writes requests (one ssh at a time). Read-only use of the shared toolchain/packages; aborts if
# Mathlib would rebuild. The staging dir is deleted on exit.
#
# Submit (login node):
#   /scratch/fb31/smc_lean/nots_submit.sh /scratch/fb31/smc_lean/p1bt12_iter_job.sh p1b_thm12 <sha> [idle_seconds] [warm targets...]
# Request <name> (login node), files in $SMC_LEAN/p1bt12_iter/req/:
#   <name>.tar   optional overlay, paths relative to Lean/: only SmcBvs/**/<File>.lean and SmcBvs.lean
#   <name>.req   written LAST; lines  SHA=<sha|empty>  and  TARGETS=<lake targets | CHECK [--allow-sorry]>
#                SHA given: `git checkout -f <sha>` first (drops earlier overlays; the sha must be checked out in
#                $SMC_LEAN/<src> on the login node first). TARGETS empty = SmcBvs.
# Result: $SMC_LEAN/p1bt12_iter/out/<name>.log, then $SMC_LEAN/p1bt12_iter/done/<name>.rc (exit code).
# Stop: create $SMC_LEAN/p1bt12_iter/STOP, or let it idle out (default 2400 s without a request), or scancel.
SRC_CO="${1:?usage}"; WANT="${2:?usage}"; IDLE_MAX="${3:-2400}"; shift; shift; shift 2>/dev/null
WARM_TARGETS="$(echo "$*" | tr -cd 'A-Za-z0-9_. -')"; [[ -n "$WARM_TARGETS" ]] || WARM_TARGETS=SmcBvs
source /scratch/fb31/smc_lean/env.sh
J=${SLURM_JOB_ID:-nojob}
Q="$SMC_LEAN/p1bt12_iter"; mkdir -p "$Q/req" "$Q/out" "$Q/done"
LOG="$SMC_LEAN/logs/p1bt12-iter-$J.out"
exec > "$LOG" 2>&1
echo "p1bt12_iter_job: warm targets [$WARM_TARGETS] src $SRC_CO want $WANT idle_max $IDLE_MAX job $J host $(hostname) cpus $(nproc) start $(date -Is)"
[[ "$SRC_CO" =~ ^[A-Za-z0-9_-]+$ && -d "$SMC_LEAN/$SRC_CO/.git" ]] || { echo "ABORT: no checkout $SRC_CO"; exit 2; }
STAGE=/tmp/smclean-p1bt12-$J
trap 'exit 143' TERM INT
trap 'cd /; rm -rf "$STAGE"; rm -f "$Q/READY"; echo "staging dir removed: $([[ -e $STAGE ]] && echo NO || echo yes); end $(date -Is)"' EXIT
rm -f "$Q/STOP" "$Q/READY"
mkdir -p "$STAGE"
git clone -q --no-hardlinks "$SMC_LEAN/$SRC_CO" "$STAGE/clone" || { echo "ABORT: clone failed"; exit 2; }
git -C "$STAGE/clone" fetch -q "$SMC_LEAN/$SRC_CO" "+refs/remotes/origin/*:refs/remotes/origin/*" 2>/dev/null
git -C "$STAGE/clone" checkout -q "$WANT" || { echo "ABORT: $WANT not in $SRC_CO (fetch on login node first)"; exit 2; }
echo "HEAD $(git -C "$STAGE/clone" rev-parse HEAD)"; git -C "$STAGE/clone" log --oneline -1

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
pcopy "$TCSRC" "$STAGE/toolchain" || { echo "ABORT: toolchain staging failed"; exit 2; }
pcopy "$SMC_LEAN/packages" "$STAGE/packages" || { echo "ABORT: packages staging failed"; exit 2; }
echo "staging ok in $((SECONDS - t0)) s"; df -Th /tmp | tail -1

cd "$STAGE/clone/Lean" || exit 2
mkdir -p .lake
export PATH="$STAGE/toolchain/bin:$ORIGPATH"; rm -f .lake/packages; ln -s "$STAGE/packages" .lake/packages
NB="$SMC_LEAN/logs/p1bt12-iter-$J-mathlib-nobuild.log"
lake build Mathlib --no-build > "$NB" 2>&1 || { echo "ABORT: Mathlib not up to date (would rebuild); see $NB"; tail -5 "$NB"; exit 4; }
echo "Mathlib up to date (no rebuild)"
lean --version
lean --version | grep -q "version 4.35.0-rc2.*commit 11acb17ec6b07a8f9e9173e6845197929540936b" || { echo "ABORT: wrong toolchain"; exit 2; }

t1=$SECONDS
lake build $WARM_TARGETS > "$Q/out/warm-$J.log" 2>&1; W=$?
{ echo "--- error counts per file:"; grep -oE "^error: [^:]+\.lean" "$Q/out/warm-$J.log" | sort | uniq -c; echo "end $(date -Is)"; } >> "$Q/out/warm-$J.log"
echo "warm build exit $W in $((SECONDS - t1)) s; errors: $(grep -c '^error' "$Q/out/warm-$J.log")"
echo "$W" > "$Q/done/warm-$J.rc"
echo "$J $(hostname) $(date -Is)" > "$Q/READY"

last=$SECONDS
while :; do
  [[ -e "$Q/STOP" ]] && { echo "STOP file found"; break; }
  (( SECONDS - last > IDLE_MAX )) && { echo "idle limit $IDLE_MAX s reached"; break; }
  (( SECONDS > 13500 )) && { echo "job time budget reached"; break; }
  R=$(ls "$Q/req"/*.req 2>/dev/null | sort | head -1)
  if [[ -z "$R" ]]; then sleep 5; continue; fi
  NAME=$(basename "$R" .req)
  SHA=$(sed -n 's/^SHA=//p' "$R" | head -1 | tr -cd 'a-f0-9')
  TARGETS=$(sed -n 's/^TARGETS=//p' "$R" | head -1 | tr -cd 'A-Za-z0-9_. -')
  [[ -n "$TARGETS" ]] || TARGETS=SmcBvs
  OUT="$Q/out/$NAME.log"; RC=0
  {
    echo "request $NAME sha='$SHA' targets='$TARGETS' start $(date -Is)"
    if [[ -n "$SHA" ]]; then
      git -C "$STAGE/clone" fetch -q "$SMC_LEAN/$SRC_CO" "+refs/remotes/origin/*:refs/remotes/origin/*"
      if git -C "$STAGE/clone" checkout -q -f "$SHA"; then git -C "$STAGE/clone" clean -fdq -- Lean/SmcBvs
      else echo "CHECKOUT FAILED for $SHA"; RC=90; fi
    fi
    if [[ $RC == 0 && -f "$Q/req/$NAME.tar" ]]; then
      if tar tf "$Q/req/$NAME.tar" | grep -qvE '^(\./)?SmcBvs(/[A-Za-z0-9_]+)+\.lean$|^(\./)?SmcBvs\.lean$'; then
        echo "OVERLAY REFUSED: paths outside SmcBvs/**/*.lean and SmcBvs.lean"; RC=91
      else
        tar xf "$Q/req/$NAME.tar" -C "$STAGE/clone/Lean" && echo "overlay: $(tar tf "$Q/req/$NAME.tar" | tr '\n' ' ')"
      fi
    fi
    echo "HEAD $(git -C "$STAGE/clone" rev-parse HEAD); changed vs HEAD: $(git -C "$STAGE/clone" status --short -- Lean/SmcBvs Lean/SmcBvs.lean | tr '\n' ' ')"
    if [[ $RC == 0 ]]; then
      t2=$SECONDS
      if [[ "$TARGETS" == CHECK* ]]; then bash scripts/check.sh ${TARGETS#CHECK}; RC=$?
      else lake build $TARGETS; RC=$?; fi
      echo "build exit $RC in $((SECONDS - t2)) s"
    fi
  } > "$OUT" 2>&1
  CNT=$(grep -oE "^error: [^:]+\.lean" "$OUT" | sort | uniq -c)
  { echo "--- error counts per file:"; echo "$CNT"; echo "end $(date -Is)"; } >> "$OUT"
  echo "$RC" > "$Q/done/$NAME.rc"
  mv "$R" "$Q/done/"; [[ -f "$Q/req/$NAME.tar" ]] && mv "$Q/req/$NAME.tar" "$Q/done/"
  echo "served $NAME rc=$RC at $(date -Is)"
  last=$SECONDS
done
exit 0
