#!/bin/sh
# check_frozen.sh -- the frozen October 2026 campaign and METHODOLOGY_v3 still match their checksums.
# The campaign's own checker expects the old folder names, so it runs in a temporary view (links only) where
# Scripts/SMC_BVS/core points at Sampler/core. It has one known failure: its "v2.1-baseline block" lists the v2.1
# sampler, while the live one is v3.1.1. That failure must be exactly the one known before the 2026-12 move: the same
# 10 files, with the same checksums. Anything else is an error here.
set -u
known=3f1b57764f75598e293ed50cd89803f2be782cf6a3d5aa2559e0c13fa6258ac4
top=$(git rev-parse --show-toplevel) || exit 2
view=$(mktemp -d) || exit 2
trap 'rm -rf "$view"' EXIT
mkdir -p "$view/Scripts/SMC_BVS" || exit 2
for f in "$top"/Archive/*; do [ "${f##*/}" = Scripts ] || ln -s "$f" "$view/"; done
for f in "$top"/Archive/Scripts/*; do [ "${f##*/}" = SMC_BVS ] || ln -s "$f" "$view/Scripts/"; done
for f in "$top"/Archive/Scripts/SMC_BVS/*; do ln -s "$f" "$view/Scripts/SMC_BVS/"; done
ln -s "$top/Sampler/core" "$view/Scripts/SMC_BVS/core"
out=$(cd "$view" && sh Scripts/Campaigns/2026-10-28_New_Campaign/verify_manifests.sh 2>&1)
echo "$out" | grep '^SUMMARY'
bad=$(echo "$out" | grep '^FAIL' | grep -v 'CODE_LEDGER v2.1-baseline block')
[ -z "$bad" ] || { echo "$bad"; exit 1; }
echo "$out" | grep -q '^SUMMARY: 22 PASS, 1 FAIL' || { echo "unexpected summary"; exit 1; }
diffs=$(echo "$out" | grep '^ *UNEXPECTED')
got=$(echo "$diffs" | sha256sum | cut -d' ' -f1)
[ "$got" = "$known" ] || { echo "the known v2.1-baseline failure has changed ($got):"; echo "$diffs"; exit 1; }
echo "known failure unchanged: $(echo "$diffs" | wc -l) files differ from v2.1, as before the move"
cd "$top/Docs/Methodology" && sha256sum -c METHODOLOGY_v3.sha256
