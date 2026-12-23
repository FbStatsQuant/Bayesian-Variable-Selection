# Council R1 brief — proofs-appendix fix package (flags F1–F18)

You are one of three independent council seats (Fable 5.2, Astra 6.2, Neon). You did not draft this package. Judge it on its merits.

ROOT = /home/fb31/.t3/worktrees/Bayesian-Variable-Selection/t3-854b1c39-49907dc7c255e4bf (branch dept/theory-proofsfix @ 94068ff0)

## Rules (hard)
- POLICIES §14: scratch, clones and worktrees only under <your worktree>/.rc_tmp/ (here: ROOT/.rc_tmp/<your-seat>/). Never /tmp. Codex agents (Sol, Astra) must never delete files or write outside their own worktree.
- Do NOT run `git checkout`, `git switch`, `git commit`, `git push`, `git stash` or any git command that changes state. Read-only git (log, show, diff) is fine.
- The only file you may write outside ROOT/.rc_tmp/<your-seat>/ is your review file (below). Never edit the package, the drafts or ROOT/.rc_tmp/writing/.
- Never commit or create a PDF outside ROOT/.rc_tmp/<your-seat>/. No Lean. If you run R, export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 first.

## What to review
The scope is PROOFS_FLAGS.md (flags F1–F18) at ROOT/.rc_tmp/writing/Docs/Writing/reviews/PROOFS_FLAGS.md, raised on Appendix B of the paper at writing/main c4255bef (read-only copy: ROOT/.rc_tmp/writing/Docs/Writing/paper_smcbvs/; Section 3 = sections/03_theory.tex is LOCK text; Appendix B = sections/05_proofs.tex, 05a–05g).

The package is ROOT/Theory_work/Dept/proofs_fix/:
- PROOFS_FIXES.md — per-flag outcome, rationale, targets (start here);
- tex/05h_cited_proofs.tex — NEW Section B.8 with the proofs of Props B.7, B.9, B.10, B.11, B.12, B.13 and auxiliary lemmas;
- tex/fragments/*.tex — replacement/insert fragments with targets at c4255bef; tex/apply_package.py applies them to a COPY of sections/; tex/paper_core.diff is the resulting diff; tex/refs_additions.bib.
- LOCK CHANGE proposals: tex/fragments/LOCK_03_F16_*.tex, LOCK_03_F17_*.tex.
(drafts/ holds the raw drafts; you need not read them.) Internal sources named in headers are under ROOT/Theory_work/ if you want them, but the appendix must stand on its own: published citations only.

To compile: copy ROOT/.rc_tmp/writing/Docs/Writing/paper_smcbvs to ROOT/.rc_tmp/<your-seat>/paper, run `python3 ROOT/Theory_work/Dept/proofs_fix/tex/apply_package.py ROOT/.rc_tmp/<your-seat>/paper/sections --with-lock --with-f5`, append tex/refs_additions.bib to its refs.bib, then pdflatex/bibtex/pdflatex×2 there (set TMPDIR inside your .rc_tmp folder).

## What to judge
1. Mathematical correctness and completeness of every proof (priority: B.10, B.11 and their auxiliary lemmas; then B.9, B.13, B.7, B.12, Lemma B.2(c)(d)(f), B.3(a), B.4, the F3 lemma lem:B-aux-below, the F2 remark and numbers). Check constants and inequalities, hypotheses used vs stated, measurability where it matters, correct use of cited published results.
2. Does each proof prove the statement exactly as stated in Appendix B (05c etc.)? Any statement edit must be flagged in PROOFS_FIXES.md; any Section-3 change must be marked LOCK CHANGE.
3. Is each flag F1–F18 resolved adequately (outcome justified; recommendations sensible)?
4. Integration: fragments apply cleanly, labels/macros consistent, no circular dependence, readable appendix style. Practical: short rigorous proofs, no scope beyond F1–F18 — do not ask for extras.

## Output
Write ROOT/Theory_work/Dept/proofs_fix/COUNCIL_R1/<SEAT>.md (SEAT = FABLE, ASTRA or NEON) with:
- `SCORE: x.x/10` on the first line (bar for PASS is ≥ 8.5; score the package as it would go to the Writing team);
- a numbered findings list: `R1-<SEAT>-<k> [BLOCKING|MAJOR|MINOR] <file:line or label> — issue — concrete fix`. BLOCKING = a wrong or missing step that breaks a proof or statement; MAJOR = a real gap that is fixable locally; MINOR = wording/clarity;
- a one-line verdict per flag F1–F18 (OK / issue number);
- a short list of what you checked in detail (and any compile result).
Be concrete and verifiable; no nitpicks of style beyond readability. Finish by replying with your SCORE line and the count of findings by severity.

---
Seats (launched 2026-11-28, fresh, no drafting history; reuse these threads for R2/R3):
- FABLE  claude-fable-5-2 effort high — task …bc70b390-b4f2-4368-a7a6-1d93ed894af3
- ASTRA  gpt-6.2-astra reasoningEffort high — task …97e8ae24-74b8-4ed7-84ff-5ba0bf75b882
- NEON   gemini-4-neon thought_level high — task …577e0e6f-32c8-4e4f-9e7c-2c7400aaae05
