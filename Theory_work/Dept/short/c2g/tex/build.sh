#!/usr/bin/env bash
# Local page count for Cor 2G units (light: one pdflatex pass, about 30 pages; no bibliography).
# Usage (from the repo root):  bash Theory_work/Dept/short/c2g/tex/build.sh old|new
#   old = the frozen A4_cor2g_part1/2.tex;  new = the units listed in units_new.txt (one path per line, no .tex)
# Output: scratch dir given by $C2G_OUT (default: Theory_work/Dept/short/c2g/tex/_out, git-ignored).
set -euo pipefail
which=${1:-new}
root=$(pwd)
jr="$root/Manuscript/jrssb_draft"
here="$root/Theory_work/Dept/short/c2g/tex"
out=${C2G_OUT:-$here/_out}
mkdir -p "$out"
job="c2g_$which"
# preamble of the paper, verbatim, up to \begin{document}
sed '/^\\begin{document}/,$d' "$jr/main.tex" > "$out/$job.tex"
{
  echo '\begin{document}'
  echo '\appendix\setcounter{section}{0}\section{Proofs}\setcounter{subsection}{4}'
  if [ "$which" = old ]; then
    echo '\input{appendix/A4_cor2g_part1}'
    echo '\input{appendix/A4_cor2g_part2}'
  else
    while read -r u; do [ -n "$u" ] && echo "\input{$u}"; done < "$here/units_new.txt"
  fi
  echo '\end{document}'
} >> "$out/$job.tex"
cd "$jr"
TEXINPUTS=".;$jr;$here;" pdflatex -interaction=nonstopmode -halt-on-error -output-directory "$out" "$out/$job.tex" > "$out/$job.stdout" 2>&1 || { tail -30 "$out/$job.stdout"; exit 1; }
grep -E 'Output written|LaTeX Warning: There were undefined' "$out/$job.log" | head -3
