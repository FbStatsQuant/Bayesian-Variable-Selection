#!/usr/bin/env bash
# Lock check for Pod 3. Usage (repo root): bash Theory_work/Dept/p1b/thm3_cor2/tools/lockcheck.sh [base=051224fe]
# PASS iff (1) nothing outside A3_thm3.tex and the pod folder changed (so statements in sections/, assumptions,
# Lean/ and the other appendices are byte-identical), and (2) every locked A3 span listed in lockspans.txt
# (one fixed string per line, LaTeX source, '#' comments) is still present verbatim in A3_thm3.tex.
set -uo pipefail
base=${1:-051224fe}; a3=Manuscript/jrssb_draft/appendix/A3_thm3.tex; fail=0
other=$(git diff --name-only "$base" -- . ':!'"$a3" ':!Theory_work/Dept/p1b/thm3_cor2')
other="$other$(git status --porcelain -- . ':!'"$a3" ':!Theory_work/Dept/p1b/thm3_cor2' | sed 's/^/\n/')"
if [ -n "$(echo "$other" | tr -d '[:space:]')" ]; then echo "FAIL: files outside scope changed:"; echo "$other"; fail=1; fi
spans=Theory_work/Dept/p1b/thm3_cor2/tools/lockspans.txt
if [ -f "$spans" ]; then
  n=0; while IFS= read -r s; do case "$s" in ''|\#*) continue;; esac; n=$((n+1))
    grep -qF -- "$s" "$a3" || { echo "FAIL: locked span missing: $s"; fail=1; }; done < "$spans"
  echo "locked A3 spans checked: $n"
fi
[ $fail = 0 ] && echo "LOCKCHECK PASS (base $base)" || { echo "LOCKCHECK FAIL"; exit 1; }
