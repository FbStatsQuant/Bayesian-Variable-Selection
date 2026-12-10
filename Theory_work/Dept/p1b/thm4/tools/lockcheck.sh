#!/usr/bin/env bash
# Lock check for Pod 4. Usage (repo root): bash Theory_work/Dept/p1b/thm4/tools/lockcheck.sh [base=merge-base]
# Default base = merge-base with origin/main (so rebases onto main do not count). PASS iff (1) nothing outside A6_thm4.tex and the pod folder changed (so statements in sections/, assumptions,
# Lean/ and the other appendices are byte-identical), and (2) every locked A6 span listed in lockspans.txt
# (one fixed string per line, LaTeX source, '#' comments) is still present verbatim in A6_thm4.tex.
set -uo pipefail
base=${1:-$(git merge-base HEAD origin/main)}; a6=Manuscript/jrssb_draft/appendix/A6_thm4.tex; fail=0
ex=(':!'"$a6" ':!Theory_work/Dept/p1b/thm4'); [ -n "${ALLOW:-}" ] && ex+=(':!'"$ALLOW")   # ALLOW = one approved out-of-scope file (e.g. refs.bib, B-prime)
other=$(git diff --name-only "$base" -- . "${ex[@]}")
other="$other$(git status --porcelain -- . "${ex[@]}" | sed 's/^/\n/')"
if [ -n "$(echo "$other" | tr -d '[:space:]')" ]; then echo "FAIL: files outside scope changed:"; echo "$other"; fail=1; fi
spans=Theory_work/Dept/p1b/thm4/tools/lockspans.txt
if [ -f "$spans" ]; then
  n=0; while IFS= read -r s; do case "$s" in ''|\#*) continue;; esac; n=$((n+1))
    grep -qF -- "$s" "$a6" || { echo "FAIL: locked span missing: $s"; fail=1; }; done < "$spans"
  echo "locked A6 spans checked: $n"
fi
[ "${STEPSTABLE:-1}" = 1 ] && { python Theory_work/Dept/p1b/thm4/tools/stepstable.py "$base" || fail=1; }   # commit A only (zero-Lean); skip with STEPSTABLE=0 for commit B
[ $fail = 0 ] && echo "LOCKCHECK PASS (base $base)" || { echo "LOCKCHECK FAIL"; exit 1; }
