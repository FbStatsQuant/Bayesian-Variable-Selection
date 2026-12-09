# a1map_tools: regenerate `../A1_USAGE_MAP.md` and `../A1_USAGE_MAP.csv`

Bookkeeping scripts (Python 3, no third-party packages). They read the repo; they write only `../A1_USAGE_MAP.*`
and scratch files in `$A1MAP_WORK`.

1. Pick a scratch folder outside the repo and set `A1MAP_WORK` to it.
2. Build a copy of the paper there with SyncTeX (build products never go in the repo):

   ```sh
   mkdir -p "$A1MAP_WORK/build" && cp -r Manuscript/jrssb_draft/. "$A1MAP_WORK/build/"
   cd "$A1MAP_WORK/build" && pdflatex -synctex=1 -interaction=nonstopmode main && bibtex main \
     && pdflatex -synctex=1 -interaction=nonstopmode main && pdflatex -synctex=1 -interaction=nonstopmode main
   ```

3. From the repo root:

   ```sh
   python Theory_work/Dept/short/a1map_tools/synct2.py     # line -> page positions from main.synctex.gz
   python Theory_work/Dept/short/a1map_tools/write_md.py   # runs build_map.py and report.py, writes the map
   python Theory_work/Dept/short/a1map_tools/handtyped.py  # hand-typed mentions (no ef) -> $A1MAP_WORK/handtyped.json
   git fetch origin dept/theory-t1-short dept/theory-c2g-short && python Theory_work/Dept/short/a1map_tools/xcheck_t1.py   # §12: T1 U ledger, T1 F3 items, C2G E-ledger, hand-typed
   ```

Files: `build_map.py` (units of A0*.tex, citation graph, roots, FILTERED/RAW closures), `report.py` (rows, users,
working-proof and Lean name matches, hinges, CSV), `write_md.py` (the Markdown), `overlap.md` (the hand-checked
overlap lists of §10; static, not regenerated). The closure rules are in §2 of the map. The unit parser assumes
the A0 conventions of `c65882c3` (theorem environments with `\label` on the `\begin` line, `\begin{proof}[Proof of
Proposition~\ref{…}]` blocks, `\paragraph{Setting of the next lemma.}`); check its assertions if the files change shape.
