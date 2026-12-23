#!/usr/bin/env bash
# Full paper build in a scratch copy (does not touch the checked-in main.pdf).
# Usage (repo root): bash Theory_work/Dept/p1b/cor3/tools/build.sh [outdir]
# Reports: pages, LaTeX errors, undefined refs/cites, multiply-defined labels, and the page span of §A.5 (app:cor3).
set -uo pipefail
out=${1:-${TMPDIR:-/tmp}/pod5_build}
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
# page span of §A.5: app:cor3 start .. next appendix (app:thm4) start
grep -h -E 'newlabel\{(app:cor3|A5:conv|A5:norms|A5:hell|A5:post|A5:Ia|A5:Ib|A5:IIa|A5:IIb|A5:rem|A5:N2|A5:SH|A5:N4|A5:N5|app:thm4)\}' main.aux \
  | sed -E 's/\\newlabel\{([^}]*)\}\{\{[^}]*\}\{([0-9]+)\}.*/\1 p.\2/'
