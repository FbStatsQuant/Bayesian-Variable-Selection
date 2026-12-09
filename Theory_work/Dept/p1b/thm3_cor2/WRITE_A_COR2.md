# Corollary 2 staging handoff

Splice either `tex/cor2_A.tex` or `tex/cor2_B.tex` at the Lemma R heading in `appendix/A3_thm3.tex`, stopping immediately before the Three complements heading. Each file includes the Corollary 2 notes and the trailing blank line. The files have identical text before Step 4 and from the notes heading onward. The Lemma R statement, including (o) and (a)–(e), matches the original text line for line.

## Changes and counts

Counts are physical TeX lines, including headings, delimiters and blank lines. The original range is inclusive.

| Original A3 lines | Change | Original | A | B |
|---|---|---:|---:|---:|
| 569–597 | A setting sentence scopes R(d)'s Borel mode events to candidate-data rules. Step 4 covers arbitrary full-outcome choices. | 29 | 30 | 30 |
| 598–615 | Cut 4. Profile out the intercept and solve the strictly convex quadratic row by row. A9′, the definitions and the model construction give R(a)–(d). | 18 | 10 | 10 |
| 616–658 | Cut 3. Zero-extension proves A4 and principal blocks give A5. Projection gives A6 with the same SNR constant. The two-candidate cancellation example defeats beta-min. The equicorrelation calculation in Appendix B gives a diverging target size. Both examples include the full-model and candidate Gaussian-residual checks. | 43 | 26 | 26 |
| 659–668 | Cut 4. Refer directly to the existing proof of (i) at `A1:sec:cor`, retaining the actual centre, window and exceptional-data convention. | 10 | 5 | 5 |
| 669–710 | Cut 1. Apply the statement of Theorem 2 to the candidate law, including its uniform bounds, candidate A4/A5 onset, two strong-set conclusions, and empty-set case. | 42 | 15 | 15 |
| 711–751 | A retains the direct HPM/MPM transfer for each Borel candidate-data rule and the existing half-loss cross-check via the candidate law for every choice. B implements cut 2, transferring the mean loss once and applying Markov directly on the full space. | 41 | 40 | 14 |
| 752–775 | In the notes, the one-paragraph proof now cites Lemma R and the two theorems. The Step 3/4 pointers and projection argument for stand-ins and cancellations remain. | 24 | 22 | 22 |
| **Total** | | **207** | **148** | **122** |

A saves 59 lines. B saves another 26, or 85 in all. In both versions, failure includes exceptional data and equality at one half is on the failure-bound side of the threshold. The mean and HPM/MPM statements share the same constant and the same maximum of the candidate window onset, beta-min onset and expectation onset. The exact-support probability tail uses its own uniform onset from Theorem 2. Both versions retain all six labels and the two Step markers.

## Scratch builds

I copied the rebased manuscript into three scratch directories and used the 904-line A3 at `611a1545` as the common starting point. Each staged build changed exactly lines 569–775. All three ran pdfLaTeX, BibTeX, pdfLaTeX and pdfLaTeX successfully. A further pdfLaTeX pass on each cleared the cross-reference rerun notice and left the page counts stable.

| Version | Full A3 source lines | Whole-paper PDF pages | Lemma R / notes / next heading, PDF pages | LaTeX errors | Undefined references | Undefined citations | Multiply-defined labels |
|---|---:|---:|---|---:|---:|---:|---:|
| Rebased control | 904 | 188 | 91 / 95 / 95 | 0 | 0 | 0 | 0 |
| A alone | 845 | 187 | 91 / 94 / 94 | 0 | 0 | 0 | 0 |
| B including A | 819 | 186 | 91 / 93 / 93 | 0 | 0 | 0 | 0 |

The final auxiliary files each contained all six Corollary 2 labels, the density-proof anchor and the Appendix B anchor, each defined once. All three BibTeX logs were clean. The page comparison uses the local rebased control and isolates the Corollary 2 edits.

## Lean handoff for cut 2

A has zero Lean delta. B changes the route inside `CandGaussianResidual.hpm_mpm_of_outerExpLE` at the frozen tag `lean-cor2-original` (`d9f6abcb`). Preserve the header at `Lean/SmcBvs/Cor2/LemmaR.lean:426–434`, including its unrestricted full-space mode selector. The current body at 435–473 has 39 lines.

1. `CandGaussianResidual.outerExpLE_comp` at `Cor2/LemmaR.lean:376–386` transports the candidate-law outer bound for `lossExact` to the composed loss on `Pstar n`.
2. Apply `TS.PD.markov_real` at `ThmS/Proof.lean:29–35` with real threshold one half and the full failure set from line 433. Its set hypothesis is pointwise and permits an arbitrary selector.
3. Exceptional outcomes have loss one. On defined data, a loss below half gives target mass above half. Use `TS.one_le_of_not_exceptional` and `TS.hpm_mpm_of_half` at `ThmS/Summaries.lean:129–130` to contradict either type of model failure. The conclusion is the original bound after simplifying division by one half.

The frozen data-space use of Markov and the half-mass lemma at `ThmS/Proof.lean:162–180` supports an estimated 17–25 replacement lines, saving 14–22. This estimate awaits Lean implementation and compilation. Keep the integrability, ordinary integral, outer bound and common nonnegative witness in `Cor2/Proof.lean:164–184`.

## Review fixes

1. Removed the misattributed rate gloss from the plain-English note. The note now points to R(a),(b) and the proofs of (i) and (ii).
2. Cited Theorem 2 for the strict selection threshold and Appendix `app:rem-thm2`, item 1, for its interpretation as a sufficient proof constant.
3. Replaced the profiled quadratic in R(o) with the excess squared-error risk over the named candidate pair. Independence and centring eliminate the cross term. Nonsingular covariance identifies the slope, then the intercept, as in `CandGaussianResidual.blp_unique`.
4. Made the common uniform constants for parts (a) and (b) explicit. Exceptional candidate data count as failures at every loss threshold and contribute loss one to the expectation.

After review, A has **147 lines** (previously 148) and B has **121 lines** (previously 122), saving 60 and 86 lines against the original 207. The two staging files still differ only in Step 4.

Fresh scratch splices into the same 904-line control built to **187 pages (A)** and **186 pages (B)**. Both completed BibTeX and four pdfLaTeX passes with stable references, zero LaTeX errors, zero undefined references, zero undefined citations and zero multiply-defined labels. The new appendix reference resolved in both builds.
