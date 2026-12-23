#!/usr/bin/env bash
# Lock check for Pod 5 (Cor 3). Usage (repo root): bash Theory_work/Dept/p1b/cor3/tools/lockcheck.sh [base]
# Default base = merge-base with origin/main (rebases onto main do not count).
# PASS iff
#  (1) nothing outside A5_cor3.tex and the pod folder changed (sections/ incl. the cor:coef statement M 354-423 and the
#      Thresholds paragraph, B_assumptions, B2_result_remarks, the other appendices and Lean/ are byte-identical);
#  (2) stepstable.py passes (commit A only; STEPSTABLE=0 turns it off for commit B): labels, theorem-like environments,
#      labelled displays, step/paragraph/item skeleton, and the locked spans of tools/lockspans.txt.
set -uo pipefail
base=${1:-$(git merge-base HEAD origin/main)}; a5=Manuscript/jrssb_draft/appendix/A5_cor3.tex; pod=Theory_work/Dept/p1b/cor3; fail=0
other=$(git diff --name-only "$base" -- . ':!'"$a5" ':!'"$pod")
other="$other$(git status --porcelain -- . ':!'"$a5" ':!'"$pod" | sed 's/^/\n/')"
if [ -n "$(echo "$other" | tr -d '[:space:]')" ]; then echo "FAIL: files outside scope changed:"; echo "$other"; fail=1; fi
[ "${STEPSTABLE:-1}" = 1 ] && { python "$pod/tools/stepstable.py" "$base" || fail=1; }
[ $fail = 0 ] && echo "LOCKCHECK PASS (base $base)" || { echo "LOCKCHECK FAIL"; exit 1; }
