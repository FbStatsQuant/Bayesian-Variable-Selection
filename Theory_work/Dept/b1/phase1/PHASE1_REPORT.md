# Corollary 2G (B1: Corollary 2 without Gaussian residuals): phase 1 report — SIGNED

**Signed by HQ under owner delegation 12-06, advisers Fable AGREE / Astra AGREE.** Carry-forwards (not blocking): phase-2 line checks of §6.4 item 7; Theorem 5's bridge does not chain to Part I (non-Gaussian residuals reach the sampler's outputs only through the Part II families); paper wording: never "general Corollary 2" without both qualifiers (size-capped posterior; three families), to be told to Writing at hand-off; L-07 users cell to be aligned with §6.2 by a judge ruling; (R2)/L-30 is the weakest row: keep its justification visible.

**Final proposal:** `Theory_work/Dept/b1/phase1/PROPOSAL_FINAL.md` (dept/theory-b1). **Rounds used:** 3 of 5.
Owner's choice: Option A (Parts I + II), $\varkappa$ fixed.

- **Part I:** under (R1) sub-Gaussian residual and (R2) bounded score variance, for any response law whose best linear
  predictor from the candidates is sparse (A10) with bounded SNR (A6) (and strong coefficients for exact selection),
  the size-capped posterior (cap $\bar m_n\le c_w\log n$) behaves as in Corollary 2 at rate
  $r_{n,\varkappa}=p^{\varkappa-1}\sqrt{(\log n)^\varkappa/n}$. Not the method's own inclusion probabilities, HPM or MPM.
- **Part II:** Corollary 2 holds for the method's own posterior (rate $r_n$) for three families: (FG-0) one
  three-level candidate, nonlinear mean allowed; (FG-H) an omitted factor shifting the response mean (new this round);
  (FJ) jointly Gaussian candidates with an independent bounded residual.
- **Open:** the method's posterior for a general sub-Gaussian residual on a general design (missing: a model-size
  bound without the Gaussian identity).
- **Ledger (main 1ead10d3):** new L-28…L-33 and L-43, all passed; uses L-01…L-10 (passed). Literature verified
  (round1/round2 CITE_VERIFY); round 3 added no citation.
- **Safe-stop conditions:** judge round 3: 0 IMPORTANT, J2-1…J2-3 closed, no round 4; judge diff ruling D-1…D-5
  applied; sketch uses every assumption; every assumption passed; Haiku ledger check CLEAN (50/50).

**Points for sign-off:** (1) Part I is about the size-capped posterior, not the shipped method's outputs; (2) Part II
covers only the three families, which are examples, not a design condition; (3) $\varkappa$ fixed (L-30, L-31; the
$\varkappa=1$ form is not used). Observation, not a gate: §6.2's "uses" line for L-07 mentions "(a) in Part I when
$\varkappa=1$" (judge's D-5 text) while the ledger's users cell says "(b) in Part I"; wording only.
