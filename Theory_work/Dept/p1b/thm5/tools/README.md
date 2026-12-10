# Pod 6 lock tools (A7_thm5.tex), base = 8701b940 (= main); lock list v0 = Lean/tasks/THM5/THEORY_LOCKS.md
- Run from anywhere in the repo: `bash Theory_work/Dept/p1b/thm5/tools/lockcheck.sh [REV]` (REV = git rev; default the working tree).
  PASS needs: only A7 + the pod folder changed (sections/, B_assumptions, B2, A6, other appendices, Lean/ identical to base) and `stepstable.py` PASS.
- `python tools/stepstable.py [REV] [--base B]`: labels + order, theorem-like envs (kind/label/title; statements of the locked ones),
  labelled displays, locked anchors in base order, fixed-string constants, A6 labels still cited and defined (source and build aux).
- `bash tools/build.sh [outdir]`: full pdflatex/bibtex/pdflatex x2 in a scratch copy; FAILS unless 0 errors, 0 undefined refs/cites,
  0 multiply-defined labels; prints pages and the A7 page span. Run it before lockcheck so that (f) also checks the build aux.
- Lock list v1: edit ONLY `tools/lockspans.txt` (`@env <label>`, `@anchor <text>`, plain line = fixed string; entries must exist at base).
- Approved deviations: one key per line in `tools/stepstable_exceptions.txt` (key = the `[...]` shown in the FAIL line). Empty at v0.
