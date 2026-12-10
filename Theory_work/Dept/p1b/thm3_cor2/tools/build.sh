#!/usr/bin/env bash
# Full paper build in a scratch copy (does not touch the checked-in main.pdf).
# Usage (repo root): bash Theory_work/Dept/p1b/thm3_cor2/tools/build.sh [outdir]
# Reports: pages, LaTeX errors, undefined refs/cites, multiply-defined labels, and the page span of §A.4.
set -uo pipefail
out=${1:-${TMPDIR:-/tmp}/pod3_build}
rm -rf "$out"; mkdir -p "$out"; cp -r Manuscript/jrssb_draft/. "$out/"
cd "$out"
pdflatex -interaction=nonstopmode main >/dev/null 2>&1; bibtex main >/dev/null 2>&1
pdflatex -interaction=nonstopmode main >/dev/null 2>&1; pdflatex -interaction=nonstopmode main >/dev/null 2>&1
echo "pages: $(grep -o 'Output written.*(\([0-9]*\) pages' main.log | grep -o '[0-9]* pages')"
echo "errors: $(grep -c '^! ' main.log)"
echo "undefined refs: $(grep -c "Reference .* undefined" main.log)"
echo "undefined cites: $(grep -c "Citation .* undefined" main.log)"
echo "multiply-defined: $(grep -c "multiply defined" main.log)"
grep -E "^! |undefined|multiply defined" main.log | sort | uniq | head -20
# page span of §A.4 sections (from .aux): app:thm3 start .. app:cor2g start
grep -h -E 'newlabel\{(app:thm3|A3:sec-ii|A3:sec-setting|A3:sec-R|A3:sec-notes|A3:sec-comm|app:cor2g)\}' main.aux | sed -E 's/\newlabel\{([^}]*)\}\{\{[^}]*\}\{([0-9]+)\}.*/\1 p.\2/'
