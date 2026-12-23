#!/usr/bin/env bash
# (copied from Pod 1) Clean full build of Manuscript/jrssb_draft in a private copy. Usage: build_check.sh <outdir> [git-rev]  (no rev = working tree)
set -u
OUT=$1; REV=${2:-}
cd "$(git rev-parse --show-toplevel)"
rm -rf "$OUT"; mkdir -p "$OUT"
if [ -n "$REV" ]; then git archive "$REV" Manuscript/jrssb_draft | tar -x -C "$OUT"; else cp -r Manuscript "$OUT"/; fi
cd "$OUT/Manuscript/jrssb_draft"
rm -f main.aux main.bbl main.blg main.log main.out main.toc
pdflatex -interaction=nonstopmode main.tex >/dev/null 2>&1; bibtex main > bibtex.out 2>&1
pdflatex -interaction=nonstopmode main.tex >/dev/null 2>&1; pdflatex -interaction=nonstopmode main.tex >/dev/null 2>&1
echo "errors: $(grep -c '^!' main.log)"
echo "undefined refs/cites: $(grep -cE 'Reference .* undefined|Citation .* undefined' main.log)"
echo "multiply defined: $(grep -c 'multiply defined' main.log)"
echo "bibtex warnings: $(grep -c -i 'warning' bibtex.out)"
echo "pages: $(grep -o 'Output written on main.pdf ([0-9]* pages' main.log | grep -o '[0-9]* pages')"
grep -i 'destination' main.log | sort | uniq -c | head -5
