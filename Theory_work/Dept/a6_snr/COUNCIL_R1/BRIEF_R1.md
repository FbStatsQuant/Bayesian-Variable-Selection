# Council R1 brief: Assumption A6 becomes a bounded signal-to-noise ratio (LOCK v1.1)

You are one of three independent council seats (Opus 5.5, Sol 6.2, Neon). You did not draft this package. Judge it on
its merits.

ROOT = /home/fb31/.t3/worktrees/Bayesian-Variable-Selection/t3-ab93cc84-b2776f4d6c98677c
(branch `dept/theory-a6snr`, head `514bc08d` plus this brief; baseline `dept/theory` @ `8639d450`)

## Rules (hard)
- POLICIES §14: scratch, clones and worktrees only under `<your worktree>/.rc_tmp/` (here `ROOT/.rc_tmp/<your-seat>/`); never /tmp. Codex agents (Sol, Astra) never delete files and never write outside their own worktree.
- Do NOT run `git checkout`, `git switch`, `git commit`, `git push`, `git stash`, or any other git command that changes
  state. Read-only git (`log`, `show`, `diff`) is fine.
- The only file you may write outside `ROOT/.rc_tmp/<your-seat>/` is your review file (below). Never edit the package,
  the proofs, the lock, or `ROOT/.rc_tmp/writing/`.
- Never create a PDF outside `ROOT/.rc_tmp/<your-seat>/`. No Lean. If you run R: `export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1`.

## The change (owner decision, 2026-12-01)
- OLD A6: a fixed $\bar b>0$ with $b_j=|\beta^*_j|\operatorname{sd}(x_j)/\sigma_*\le\bar b$ for every $j$.
- NEW A6: a fixed $\bar\kappa>0$ with $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\,\sigma_*^2$.
- A2, A7′(b), $b_{\min}$, $C_{\rm sel}$ and every theorem conclusion are meant to stay as they are.
- In the same lock revision (second owner order): two wording corrections around the Gaussian assumptions, **G-a** and
  **G-b**. A1 and A9′ are kept exactly; no theorem or proof changes for them.

The decision itself is not under review. Under review: is the new A6 carried through **correctly and completely**, with
**minimal** edits?

## What to review (start with `Theory_work/Dept/a6_snr/CHANGES.md`)
1. `Theory_work/Dept/a6_snr/BRIDGE.md` — the two bridge lemmas. Lemma BR (density route): signal event $\mathcal E_0$,
   $P(\mathcal E_0^c)\le e^{-c_1n/L^4}$, (E; $M_E=2\bar\kappa$), (C; $M_C=16\bar\kappa/c_\psi$). Lemma BS (selection route):
   A6 and A7′(a) give $b_j\le\sqrt{\bar\kappa}/\varphi$.
2. Every changed proof: `git diff 8639d450 -- Theory_work/Dept/wave2 Theory_work/Dept/wave1_plan`
   (`wave2/shared/L-DES.md`, `L-FLOOR.md`, `L-SCALE.md`; `wave2/D/PROOF.md`, `S/PROOF.md`, `M/PROOF.md`; plan notes).
3. The lock diff: `git diff 8639d450 -- Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` (A6; the Cor M1 parenthetical,
   where the candidate A6 is now **inherited**; G-a; G-b; the record of v1.0.2 and v1.0.3).
4. The paper package `Theory_work/Dept/a6_snr/tex/` (fragments, `apply_package.py`, `paper_core.diff`, `lock_03.diff`),
   against the paper at `writing/main` @ `0fd2cb7c`, read-only at `ROOT/.rc_tmp/writing/Docs/Writing/paper_smcbvs/`.
   Section 3 (`03_theory.tex`) is LOCK text; every edit of it must be a `LOCK_03_*` fragment or a LOCK entry of the script.
   To compile: copy that folder to `ROOT/.rc_tmp/<seat>/paper`, run
   `python3 ROOT/Theory_work/Dept/a6_snr/tex/apply_package.py ROOT/.rc_tmp/<seat>/paper/sections --with-lock`, then
   `latexmk -pdf` (or pdflatex, bibtex, pdflatex ×2) there, with TMPDIR inside your `.rc_tmp` folder.
5. `Theory_work/Dept/a6_snr/gauss/COUNTEREXAMPLE_CHECK.md` (with `COUNTEREXAMPLE_CHECK_ASTRA.md`): **read it as a checked
   note only.** It is not lock text and not paper text, and whether it becomes a proposition is a later owner decision.
   Report an error in it if you find one; do not ask for it to be extended or moved.

Supporting records, if you want the evidence: `AUDIT.md`, `AUDIT_ASTRA.md`, `LINECHECK_ASTRA.md` (the adviser's line
check; its findings F1–F9 are already applied), `A6_REVIEW_2026-12-01.md`, `gauss/GAUSS_*.md`.

## What to judge
1. **Mathematics.** Is every new or changed statement and proof step correct? In particular: the tail bound for
   $\mathcal E_0$ (one upper tail, constant $c_1=1/576$, $n\ge3$); the hypothesis $s_0\le q'$; the probability
   bookkeeping $(4p+1)e^{-c_1n/L^4}+e^{-c_2n/L^4}\le5p\,e^{-c_2n/L^4}$; (C) through the weak floor $g_0=c_\psi/8$; scale
   invariance of the ratio and of $\mathcal E_0$; Lemma BS; the inheritance of the candidate A6.
2. **Completeness.** Is there any remaining use of the old A6 ($b_j\le\bar b$ for every $j$) that the bridge does not
   cover, in the accepted proofs or in the paper's Section 3 and Appendix B? Is any constant list or event left stale?
3. **Lock v1.1.** Is each changed lock sentence true and consistent with the proofs? Are G-a and G-b worded correctly
   (G-a: without nonsingularity the best linear predictor and its residual are still unique, only the coefficients and
   the support need a convention; G-b: A9′ is about what the candidates leave, not about Gaussian predictors;
   Grünwald–van Ommen is related work; Thm M's limit is the best Gaussian linear approximation)?
4. **Paper package.** Do the fragments say the same as the proofs? Do they apply cleanly and compile? Are labels, macros
   and symbols consistent (note the new $M^{\rm sel}_E$)? Are the LOCK edits marked and separated?
5. **Keep it practical.** The brief to the Lead was: minimal edits, scope A6 only (plus G-a, G-b). Do not ask for
   extras, generalisations or style changes. A finding should name a wrong or missing statement and a concrete fix.

## Output
Write `ROOT/Theory_work/Dept/a6_snr/COUNCIL_R1/<SEAT>.md` (SEAT = OPUS, SOL or NEON) with:
- `SCORE: x.x/10` on the first line. The PASS bar is ≥ 8.5. Score the package as it would be merged and sent to Writing.
- A numbered findings list: `R1-<SEAT>-<k> [BLOCKING|MAJOR|MINOR] <file:line or fragment> — issue — concrete fix`.
  - BLOCKING: a wrong statement, or an edit that breaks a proof.
  - MAJOR: a real gap or a missed use of the old A6, fixable locally.
  - MINOR: wording or clarity.
- One-line verdicts for: BRIDGE Lemma BR; BRIDGE Lemma BS; L-DES; D; L-FLOOR and S; M (candidate A6); lock A6; lock G-a;
  lock G-b; paper package; the counterexample note (OK / issue number).
- A short list of what you checked in detail, with your compile result (errors, undefined references, overfull boxes).

Be concrete and verifiable. Finish by replying with your SCORE line and the count of findings by severity.

Later rounds (R2, R3) on this same thread are fix-only: you will be asked to mark each of your R1 findings RESOLVED /
PARTIAL / NOT RESOLVED and to raise new issues only for regressions or fatal errors.
