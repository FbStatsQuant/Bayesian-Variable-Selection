#!/usr/bin/env bash
# Assemble the manuscript files of the short proof of Theorem 2 from the units in this directory.
# Usage: assemble.sh <path to Manuscript/jrssb_draft/appendix>
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"; out="$1"
cat "$here/A0t_0_head.tex" "$here/A2s_0_partA.tex" "$here/A2s_2_chisq.tex" "$here/A2s_1_conc.tex" > "$out/A0t_tools.tex"
cat "$here/A2s_0_head.tex" "$here/A2s_1_design.tex" "$here/A2s_2_partC1.tex" "$here/A2s_3_partC2.tex" "$here/A2s_4_partD.tex" > "$out/A2_thm2.tex"
wc -l "$out/A0t_tools.tex" "$out/A2_thm2.tex"
