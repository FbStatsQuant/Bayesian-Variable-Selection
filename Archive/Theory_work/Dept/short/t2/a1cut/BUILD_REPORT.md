# Compile report: §A.1 selection-branch cut

T2 seat W2-A, 2026-12-08. MiKTeX pdflatex; sequence `pdflatex → bibtex → pdflatex → pdflatex`, nonstopmode,
stdin closed. Both builds ran on copies **outside the repository** (scratchpad of this session); the tracked
`main.pdf` was not touched and no build product was written into the checkout.
- pre-cut: `git archive pre-cut-t2-selection-branch Manuscript/jrssb_draft`, jobname `main_pre`;
- cut: copy of the patched `Manuscript/jrssb_draft` (checked identical to the working tree by `diff -r`), jobname `main_cut`.

| | pre-cut (tag 94290d2c) | after the cut |
|---|---|---|
| pages | **243** | **229** (−14) |
| LaTeX errors (`^!`) | 0 | 0 |
| "multiply defined" | 0 | 0 |
| undefined references | 0 | **9**, all `thm:th-select`, all in T1's text (`DANGLING_UNTIL_T1.md`) |
| undefined citations | 0 | 0 |
| §A.1 (`app:prelim` → start of A.2) | pp 47–102 (A.2 starts p103): 56 pp | pp 47–88 (A.2 starts p89): **42 pp** |
| §A.2 (Thm 1) | pp 103–114 | pp 89–100 |
| §A.3 (Thm 2, `app:thm2`) | pp 115–130 (A.4 starts p130) | **pp 101–116** (A.4 starts p116) |

Page positions from the `.aux` labels `app:prelim`, `app:thm1`, `app:thm2`, `app:thm3`. The measured saving (14 pp) matches
the line count (846 net tex lines ÷ 61 ≈ 13.9 pp). §A.3 is unchanged in length (15–16 pp), as expected: the cut does not
touch `A2_thm2.tex`.

The nine undefined references disappear with T1's commit (misspecification branch removed, `rem:th-thresholds`
reworded). After that commit the expected count is 0; the two anchors (`def:B-msharp`, `lem:B-floor`) keep A1 and A4
resolving until T1 and C2G repoint them.
