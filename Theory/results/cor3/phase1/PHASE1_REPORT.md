# Corollary 3: phase 1 report — SIGNED

**Signed by HQ under owner delegation 12-06, advisers Fable AGREE / Astra AGREE-after-note-5.** Lemma D⁺ accepted as a pinned checked lemma. Text-only fixes at sign-off: §1.5 note 5 (exact sandwich condition; constant conditional variance sufficient, not necessary; finite sandwich covariance needs A8(b)); this report's (I-b)/(II-b) label; O-8 stays open (the A10 sentence does not cover the $p=10^6$ runs). Standing condition: Theorem 1's phase-1 brief puts the size clause in the statements of Theorem 1 and Corollary 2(i).

**Final proposal:** `Theory_work/Dept/cor3/phase1/PROPOSAL_FINAL.md` (dept/theory-cor3). **Rounds used:** 2 of 5.

- **Headline (II-a):** under A9′, A10 and A4–A6 for the candidates, with no beta-min and no fixed eigenvalue floor,
  $\Pi\{\operatorname{sd}(x_{\mathcal C}^\top(\beta-\beta^{\mathcal C}))>C\sigma_{\mathcal C}\sqrt{\log n/n}\mid D\}\to0$ in probability:
  the fitted linear predictor is within $C\sigma_{\mathcal C}\sqrt{\log n/n}$ of the best linear predictor from the
  candidates. Part I (general response law; its part (I-b) gives the fixed-candidate $n^{-1/2}$ rate under A8(b)) and (II-b) (coefficients under exact selection) as in the file.
- **Inputs:** Theorem 3 and Corollary 2 as locked (A9′); Lemma D⁺ = a pinned, checked display from the proof of
  Theorem 1 (`wave2/D/PROOF.md` v1.1 @ 97b9b890). Does not use B1.
- **Ledger (main 1ead10d3):** uses L-01…L-10, all passed. L-08: wording-only change (Theorem 3 REVISIT, wording only);
  L-08(b) passed on the verified (A2) record (Test corrected: centred-covariate bound; finiteness from (A3)+(A7)).
  L-10: display-only delimiter fix. No new rows.
- **Safe-stop conditions:** judge round 2: all issues resolved, nothing theorem-breaking ✓; sketch uses every
  assumption ✓; every assumption passed ✓; Haiku ledger check CLEAN ✓ (after a markup-only fix).

**For the owner's signature (the four lines of §0):**
1. The headline consumes Lemma D⁺, from the proof of Theorem 1, not yet through the 12-05 protocol; accepted as a pinned
   checked lemma. If declined, (II-a) is withdrawn and the headline is (II-b).
2. A9′ is strong; removing it is B1, which Corollary 3 does not use.
3. L-08 changed in wording only; Theorem 3 REVISIT for that wording only.
4. The three White papers are unreachable and carry no row; nothing waits for them.

Not gates: Theorem 1's brief must ask for the model-size clause (logged in STATE.md); O-5, O-6 belong to phase 2.
