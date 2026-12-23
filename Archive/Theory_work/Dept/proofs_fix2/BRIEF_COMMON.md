# Appendix B round-2 flags G1–G10 — common brief for all drafters (Lead-Q)

ROOT = /home/fb31/.t3/worktrees/Bayesian-Variable-Selection/t3-59550eff-03424bbb85da95b8  (branch dept/theory-proofsfix2, base dept/theory 3ed8116e)

## Task in one paragraph
Writing integrated Lead-P's F1–F18 fix package into the paper (writing/main **05290403**, 100 pp; Section 3 = LOCK
v1.0.2 with F16, F17 applied). A fresh review raised ten round-2 flags G1–G10. We produce a short fix package that
Writing transcribes into the paper. You draft your share (listed in your task message). The Lead integrates and checks
every item; then a separate council reviews the package.

## Inputs (READ-ONLY)
- Paper at writing/main 05290403, checked out read-only at `ROOT/.rc_tmp/writing/` (do NOT edit it):
  - `Docs/Writing/reviews/PROOFS_FLAGS_R2.md` — flags G1–G10 (THE scope). `PROOFS_R2.md` — review log behind them.
  - `Docs/Writing/paper_smcbvs/sections/` — `03_theory.tex` (Section 3 = LOCK text), Appendix B = `05_proofs.tex`,
    `05a_notation.tex` … `05g_proof_M.tex`, `05h_cited_proofs.tex` (B.8); `01_model.tex`; `macros.tex`.
  - Line numbers in the flags refer to these files at 05290403. Lemma numbers (B.32, B.40, …) are those of the current
    build; match them to labels by reading the text (`grep -n 'begin{lemma}\|label{' 05*.tex`).
- Lead-P's package (format to imitate): `ROOT/Theory_work/Dept/proofs_fix/` (PROOFS_FIXES.md, tex/fragments/, tex/apply_package.py).

## What a fix looks like
- **Each `.tex` fragment** (only when the outcome needs new text) starts with a comment header:
  `% TARGET: <file> l.<a>–<b> at 05290403; ACTION: replace | insert after | replace substring` and, for substring edits,
  `% OLD: <exact old text>`; then a line `%%`; then the body exactly as it should appear. Name fragments
  `G<k>_<file-stem>_<what>.tex`, e.g. `G3_05h_B11_close.tex`. A Section 3 edit is named `LOCK_03_G<k>_<what>.tex`.
- Use the paper's macros and symbols. Do not introduce letters that clash with Tables B1–B4 (05a), Section 1 or the
  LOCK symbols; check by grep before choosing a letter.
- **Short wording fixes beat rewrites.** Change only what the flag needs. No provenance (file names, commits, scores)
  inside .tex.
- **LOCK rule:** `03_theory.tex` is LOCK text. Any change there is a **LOCK CHANGE**: give old and new text verbatim with
  line numbers at 05290403, in its own fragment. Never edit any LOCK file.
- Mathematical claims must be checked against the proof text actually in 05290403 (quote the lines you rely on).

## Deliverables (in your own drafts folder `ROOT/Theory_work/Dept/proofs_fix2/drafts/<you>/`)
- fragments as above;
- `NOTES.md`: per flag item — proposed outcome (CORRECTED / CONFIRMED / APPROVED / AMENDED / REJECTED / KEEP /
  LOCK CHANGE), a 3–8 line rationale with the 05290403 lines it rests on, the fragment(s), and anything the Lead must
  decide. List interactions with another drafter's items (e.g. a G5 rename touching text that G3/G4/G7 also edits).

## Hard rules (POLICIES §14 and owner orders)
- POLICIES §14: scratch, clones and worktrees go only under `ROOT/.rc_tmp/` (yours: `ROOT/.rc_tmp/<you>/`); never /tmp. Codex agents (Sol, Astra) never delete files and never write outside their own worktree.
- Write ONLY inside your drafts folder (and scratch under `ROOT/.rc_tmp/<you>/`). Never `git checkout`, `git switch`,
  `git commit`, `git push`, `git stash`, or delete files. Never edit `ROOT/.rc_tmp/writing/` or any source.
- No PDFs in the repo; no Lean. If you run R: `export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1` first.
- A LaTeX compile check is welcome: copy `ROOT/.rc_tmp/writing/Docs/Writing/paper_smcbvs` to `ROOT/.rc_tmp/<you>/build/`,
  set TMPDIR inside `ROOT/.rc_tmp/<you>/`, build there.
- Stay strictly within G1–G10.
- When done, end with a short summary: files written, per-item outcome, open questions for the Lead.
