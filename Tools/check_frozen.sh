#!/bin/sh
# check_frozen.sh -- the frozen October 2026 campaign and METHODOLOGY_v3 still match their checksums.
# The campaign's own checker has one known failure: its "v2.1-baseline block" lists the v2.1 sampler, while the live
# sampler is v3.1.1. Anything other than exactly that one failure is an error here.
set -u
top=$(git rev-parse --show-toplevel) || exit 2
out=$(cd "$top/Archive" && sh Scripts/Campaigns/2026-10-28_New_Campaign/verify_manifests.sh 2>&1)
echo "$out" | grep '^SUMMARY'
bad=$(echo "$out" | grep '^FAIL' | grep -v 'CODE_LEDGER v2.1-baseline block')
[ -z "$bad" ] || { echo "$bad"; exit 1; }
echo "$out" | grep -q '^SUMMARY: 22 PASS, 1 FAIL' || { echo "unexpected summary"; exit 1; }
cd "$top/Docs/Methodology" && sha256sum -c METHODOLOGY_v3.sha256
