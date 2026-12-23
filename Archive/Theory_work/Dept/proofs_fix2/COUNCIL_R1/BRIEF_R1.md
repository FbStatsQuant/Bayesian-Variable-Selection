# Council R1 brief: Appendix B round-2 fix package (flags G1–G10)

You are one of three independent council seats (Fable 5.2, Astra 6.2, Neon). You did not draft this package. Judge it on its merits.

ROOT = /home/fb31/.t3/worktrees/Bayesian-Variable-Selection/t3-59550eff-03424bbb85da95b8 (branch dept/theory-proofsfix2)

## Rules (hard)
- POLICIES §14: scratch, clones and worktrees go only under <your worktree>/.rc_tmp/ (here ROOT/.rc_tmp/<your-seat>/). Never /tmp. Codex agents (Sol, Astra) never delete files and never write outside their own worktree.
- Do NOT run `git checkout`, `git switch`, `git commit`, `git push`, `git stash`, or any other git command that changes state. Read-only git (log, show, diff) is fine.
- The only file you may write outside ROOT/.rc_tmp/<your-seat>/ is your review file (below). Never edit the package, the drafts or ROOT/.rc_tmp/writing/.
- Never create a PDF outside ROOT/.rc_tmp/<your-seat>/. No Lean.

## What to review
- Scope: ROOT/.rc_tmp/writing/Docs/Writing/reviews/PROOFS_FLAGS_R2.md (flags G1–G10). These were raised on the paper at
  writing/main 05290403. A read-only copy is at ROOT/.rc_tmp/writing/Docs/Writing/paper_smcbvs/.
  - Section 3 = sections/03_theory.tex is LOCK text.
  - Appendix B = sections/05_proofs.tex and 05a–05h.
- The package: ROOT/Theory_work/Dept/proofs_fix2/.
  - PROOFS_FIXES_R2.md gives the outcome and reason per flag. Start here.
  - tex/fragments/*.tex holds the edits.
  - tex/apply_package.py applies them to a COPY of sections/ (add --with-lock for the Section 3 LOCK CHANGE proposals G1, G2).
  - tex/paper_core.diff and tex/lock_03.diff are the resulting patches.
  - The raw drafts with line evidence are in drafts/*/NOTES.md. Read them if you want the evidence.
- To compile:
  1. Copy ROOT/.rc_tmp/writing/Docs/Writing/paper_smcbvs to ROOT/.rc_tmp/<seat>/paper.
  2. Run `python3 ROOT/Theory_work/Dept/proofs_fix2/tex/apply_package.py ROOT/.rc_tmp/<seat>/paper/sections --with-lock`.
  3. Run pdflatex, bibtex, then pdflatex ×2 there, with TMPDIR set inside your .rc_tmp folder.

## What to judge
1. Is each flag resolved adequately, with the outcome justified? In particular:
   - G1, G2 (LOCK wording): true, and consistent with F17 and with Lemma B.32 / Remark B.17?
   - G3, G4: correct against the formulas of C_E and n_fd and the statement of Prop. B.11?
   - G5: is each of the 19 rulings sound? Reject renames that clash with Section 1/3 or LOCK symbols, or that add churn without fixing a real clash. Are the approved edits correct, complete, and free of new clashes?
   - G6, G7, G8, G10.
2. Mathematical correctness of every new or changed sentence.
3. Integration: the edits apply cleanly, labels and macros are consistent, and LOCK edits are marked and separated.
4. Keep it practical. Short wording fixes are the goal. Do not ask for extras beyond G1–G10, and do not raise style nitpicks.

## Output
Write ROOT/Theory_work/Dept/proofs_fix2/COUNCIL_R1/<SEAT>.md (SEAT = FABLE, ASTRA or NEON) with:
- `SCORE: x.x/10` on the first line. The PASS bar is ≥ 8.5. Score the package as it would go to the Writing team.
- A numbered findings list: `R1-<SEAT>-<k> [BLOCKING|MAJOR|MINOR] <file:line or fragment> — issue — concrete fix`.
  - BLOCKING: a wrong statement, or an edit that breaks a proof.
  - MAJOR: a real gap or a wrong ruling, fixable locally.
  - MINOR: wording or clarity.
- A one-line verdict per flag G1–G10 (OK / issue number).
- A short list of what you checked in detail, with your compile result.

Be concrete and verifiable. Finish by replying with your SCORE line and the count of findings by severity.

---
Seats (launched 2026-11-28, fresh, with no drafting history; the same threads are reused for R2/R3):
- FABLE  claude-fable-5-2 effort high — task …7a629a78-6c03-4d21-b78b-f167fe256b22
- ASTRA  gpt-6.2-astra reasoningEffort high — task …aeef322d-c956-4422-8cf8-3b2f94f95125
- NEON   gemini-4-neon thought_level high — task …db47e931-9123-45a1-bcd6-a200622a59f4
