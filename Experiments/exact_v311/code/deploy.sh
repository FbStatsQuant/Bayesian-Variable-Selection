#!/bin/bash
# deploy.sh -- build the bundle for NOTS: this folder at a given commit, the sampler's core at its tag, and the two exact
# programs, with a manifest of SHA-256 hashes that every job checks. It copies nothing to NOTS.
#   deploy.sh COMMIT OUTDIR        OUTDIR must not exist
#   deploy.sh WORKTREE OUTDIR      for tests only: the code of the working folder, committed or not
set -euo pipefail
COMMIT=${1:?commit}; OUT=${2:?output folder}
TAG=method-v3.1.1-listpip
CORE=Scripts/SMC_BVS/core
CORE_TREE=61b0a5822019b2737fe415ff15625e410f3227b2
CODE=Experiments/exact_v311/code
ENUM=Archive/Scripts/Campaigns/2026-10-28_New_Campaign/code/lowp/enum
ORACLE=Archive/Scripts/Exact/oracle_p20/oracle_score.py
cd "$(git -C "$(dirname "${BASH_SOURCE[0]}")" rev-parse --show-toplevel)"
[ "$(git rev-parse "$TAG:$CORE")" = "$CORE_TREE" ] || { echo "the tag does not hold the core of the protocol"; exit 1; }
FROM=$COMMIT; [ "$COMMIT" != WORKTREE ] || COMMIT=HEAD
COMMIT=$(git rev-parse --verify "$COMMIT^{commit}")
[ ! -e "$OUT" ] || { echo "$OUT exists"; exit 1; }
mkdir -p "$OUT"; OUT=$(cd "$OUT" && pwd)
part() { mkdir -p "$OUT/$3"; git archive "$1:$2" | tar -x -C "$OUT/$3"; }      # a folder of a commit, without its path
part "$TAG" "$CORE" core
if [ "$FROM" = WORKTREE ]; then cp -r "$CODE" "$OUT/code"; else part "$COMMIT" "$CODE" code; fi
part "$COMMIT" "$ENUM" enum
rm -rf "$OUT/enum/tests"
git show "$COMMIT:$ORACLE" > "$OUT/oracle_score.py"
(cd "$OUT" && find . -type f ! -name SHA256SUMS -printf '%P\n' | LC_ALL=C sort | xargs sha256sum > SHA256SUMS)
if [ "$FROM" = WORKTREE ]; then COMMIT="WORKTREE on $COMMIT (test)"; fi
echo "$COMMIT" > "$OUT/COMMIT"
echo "bundle of commit $COMMIT in $OUT: $(wc -l < "$OUT/SHA256SUMS") files, manifest $(sha256sum < "$OUT/SHA256SUMS" | cut -d' ' -f1)"
