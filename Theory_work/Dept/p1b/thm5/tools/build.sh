#!/usr/bin/env bash
# Full paper build of Manuscript/jrssb_draft in a scratch copy (does not touch the checked-in main.pdf).
# Usage (anywhere in the repo): bash Theory_work/Dept/p1b/thm5/tools/build.sh [outdir]
#   outdir default: ${BUILD_DIR:-${TMPDIR:-${TEMP:-/tmp}}/pod6_build}  (the dir lockcheck/stepstable read the aux from)
# Runs pdflatex -> bibtex -> pdflatex x2. FAILS (exit 1) unless there are 0 LaTeX errors, 0 undefined refs, 0 undefined
# cites and 0 multiply-defined labels. Prints the page count and the page span of A7 (app:thm5 .. end of A7).
set -uo pipefail
cd "$(git rev-parse --show-toplevel)" || exit 2
out=${1:-${BUILD_DIR:-${TMPDIR:-${TEMP:-/tmp}}/pod6_build}}
command -v pdflatex >/dev/null || { echo "FAIL: pdflatex not on PATH"; exit 2; }
rm -rf "$out"; mkdir -p "$out"; cp -r Manuscript/jrssb_draft/. "$out/"
cd "$out" || exit 2
# Scratch copy only: a marker label right after the \input of A7 (a whatsit, no layout effect) to read off where A7 ends.
sed -i 's|^\\input{appendix/A7_thm5}.*$|&\n\\label{pod6:A7end}|' appendix/A_proofs.tex
main=main; [ -f main.tex ] || main=$(grep -l '\\documentclass' ./*.tex | head -1 | sed 's|^\./||; s/\.tex$//')
pdflatex -interaction=nonstopmode "$main" >/dev/null 2>&1; bibtex "$main" >/dev/null 2>&1
pdflatex -interaction=nonstopmode "$main" >/dev/null 2>&1; pdflatex -interaction=nonstopmode "$main" >/dev/null 2>&1
log=$main.log; aux=$main.aux
[ -f "$log" ] || { echo "FAIL: no log"; exit 1; }
pages=$(grep -o 'Output written.*([0-9]* pages' "$log" | grep -o '[0-9]* pages' | grep -o '[0-9]*')
errors=$(grep -c '^! ' "$log"); ur=$(grep -c "Reference .* undefined" "$log"); uc=$(grep -c "Citation .* undefined" "$log")
md=$(grep -c "multiply defined" "$log")
echo "build dir: $out"
echo "pages: ${pages:-?}"
echo "errors: $errors"
echo "undefined refs: $ur"
echo "undefined cites: $uc"
echo "multiply-defined: $md"
grep -E "^! |undefined|multiply defined" "$log" | sort | uniq | head -20
# page of a label, from the aux:  \newlabel{x}{{num}{page}...}
pg() { grep -h -F "\\newlabel{$1}" "$aux" | head -1 | sed -E 's/^\\newlabel\{[^}]*\}\{\{[^}]*\}\{([0-9]+)\}.*/\1/'; }
first=$(pg app:thm5); last=$(pg pod6:A7end)
if [ -n "$first" ] && [ -n "$last" ]; then echo "A7 page span: ${first}-${last} ($((last-first+1)) pages)"
else echo "A7 page span: unknown (app:thm5=${first:-?}, end=${last:-?})"; fi
for l in app:thm5 A7:s-conv A7:s-T A7:s-C1 A7:s-C2 A7:s-search A7:s-visit A7:s-const pod6:A7end; do echo "  $l p.$(pg "$l")"; done
if [ "${errors:-1}" != 0 ] || [ "${ur:-1}" != 0 ] || [ "${uc:-1}" != 0 ] || [ "${md:-1}" != 0 ] || [ -z "${pages:-}" ]; then echo "BUILD FAIL"; exit 1; fi
echo "BUILD PASS"
