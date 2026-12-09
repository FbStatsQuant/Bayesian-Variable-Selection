#!/bin/bash
# usage: build.sh <paper_src_dir> <build_dir>
set -u
SRC="$1"; B="$2"
rm -rf "$B"; mkdir -p "$B"; cp -r "$SRC"/. "$B"/; rm -f "$B"/main.pdf
cd "$B"
pdflatex -interaction=nonstopmode -halt-on-error main.tex > log1.txt 2>&1
bibtex main > logb.txt 2>&1
for i in 2 3 4; do pdflatex -interaction=nonstopmode main.tex > log$i.txt 2>&1; done
echo "pages: $(grep -o 'Output written on main.pdf ([0-9]* pages' main.log)"
echo "undef: $(grep -c 'undefined' main.log)"; grep -E 'Reference .* undefined|Citation .* undefined' main.log | sort -u | head -30
echo "multiply: $(grep -c 'multiply' main.log)"; grep -E 'multiply' main.log | sort -u | head
echo "errors: $(grep -c '^!' main.log)"; grep -A3 '^!' main.log | head -30
