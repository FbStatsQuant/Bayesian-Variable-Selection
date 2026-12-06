# Theorem 4 (protocol run), PHASE 2: round 1 → round 2 package (to Prover-F4 and Prover-A4)

Judge4 (phase2/round1/JUDGE_RULINGS.md): IMPORTANT 4, NITPICK 6. No pause condition. O1 ruled: (M4) is a READING of
I1–I2 (conditional on J2P-2); stays in phase 2, no ledger row. §1.1 pointer replacements accepted as editorial.

**Base text:** `phase2/round1/MERGED.md`. Each prover revises it independently; then Prover-A4's draft goes to Prover-F4
for the merge. You may read everything in `phase2/round1/`. Do not read the other prover's round-2 draft.
Statement and the twelve ledger texts stay verbatim.

**Required fixes (exact wording in `phase2/round1/JUDGE_RULINGS.md`):**
- J2P-1: state (3.9) for every $j\ge0$ and $0\le u<2/j$ (the existing induction proves it); Lemma 9(c) then covers all $\delta$.
- J2P-2: (M2) says how a draw is made (comparison with cumulative sums; entry count depends only on the draw's kind and
  input); (M4) becomes a derived statement; reword "It adds nothing to the rows".
- J2P-3: §6 and O4 record V1 verified (Durrett, author's Version 5, Thm 1.7.2, p. 38, proof pp. 39–40); Lemma 1(b) for
  bounded $g$ only; product law of the independent pair on a sequence space in one sentence, either via Durrett Thm 1.7.1
  (uniqueness) — usable only once recorded in `phase2/round2/CITE_VERIFY.md` — or by reduction to finitely many
  coordinates with the already verified Thm 2.1.11.
- J2P-4: the Gaussian Fourier identity in (g1) and the facts in (g2): either cite the standard normal characteristic
  function (usable only once recorded in `phase2/round2/CITE_VERIFY.md`) and derive the rest in the file, or prove it in
  the file with each limit exchange justified. Elementary facts (Markov, Cauchy–Schwarz, Taylor, convexity,
  $\int\phi_d=1$) need no citation.

The verifier is recording now (in `phase2/round2/CITE_VERIFY.md`): Durrett 5e Theorem 1.7.1, and the location of the
normal characteristic function in Durrett 5e. Cite only what that file marks VERIFIED; otherwise prove.
Nitpicks optional (one line each). Change nothing else of substance.
