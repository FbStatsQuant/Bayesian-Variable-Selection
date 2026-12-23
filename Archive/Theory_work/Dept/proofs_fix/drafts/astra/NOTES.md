# Proof fragments and dispositions

All line numbers refer to the Writing checkout at c4255bef unless a Theory source is named. Headers specify exact replacement ranges. For F11 preserve the sentence ending on line 189 before replacing the final sentence. For F15 the claim is on line 28 and its proof belongs on lines 55–56.

## F1 — PROVED

- **B.7.** Use F1_cutoff.tex as the first paragraph of the new subsection. For sizes starting at a nonempty truth the ratio of successive prior-size masses is at most one half. The geometric tail gives the precise ceiling without the source's auxiliary exponential correction. The proof admits both the proposed ceiling and the cap itself. Source: L-SIZE.md:37–78 and W1-T03R/PROOF.md:19–40,49–60.
- **B.3(a).** F1_scale.tex couples the two posteriors by a common standardised draw in B.2(g). Restoring units gives the two draws related by the claimed map in the stated direction. It works for nonconstant responses, deterministic translations and positive scales as assumed. Source: L-SCALE.md:28, R_reduction.md:29–37 and B0.md:62–65.
- **B.2(c,d,f).** Use F1_score_c.tex, F1_score_d.tex and F1_score_f.tex at their three indicated anchors. For (c), the completed-square objective includes both the ordinary ridge penalty and the design-dependent part, so extending the minimiser by zeros preserves the objective. For (d), the dimension argument proves the required half of Cauchy interlacing directly, including ties. For (f), the singular-vector calculation handles deficient rank and the empty model in the unconditional bound. No new bibliography entries. Source: L-SCORE.md:44–51, P1/PROOF_v3.tex:90–113 and P3/PROOF_v2.tex:94–110,122–130.
- **Integration.** Once all drafters' fragments are present, update the introductory descriptions in 05_proofs.tex:14, 05b_tools.tex:5–7 and the 05c heading/introduction to point to the proofs. The proof in F1_cutoff.tex supplies the paragraph only. Lead supplies the common subsection heading and input.

## F4 — RECOMMEND

Keep B.21 as an appendix-only proposition. Proposition B.12 supplies an additional expectation estimate under the hypotheses of part (b). A probability-order bound on its own does not imply this expectation rate. Keep its explicit onset and the exceptional-design term. Suggested paragraph title in 05f_proof_S.tex:147: \paragraph{Expected posterior loss under Theorem~\ref{thm:th-select}(b).} No LOCK change. Source: S/PROOF.md:41–43,181–207 → 05f:147–163.

## F5 — RECOMMEND

In 01_model.tex:53 replace both occurrences of x_j by X_j, including the norm. On line 141 replace the single occurrence in the orthogonality condition. These are the three column uses in Section 1. This agrees with 03_theory.tex:49–54 (population coordinate) and Table B.1 (sample column). No LOCK change.

## F6 — CONFIRMED

B2.md:45–50 explicitly defines the centered matrix with divisor n. Its design block is the centered standardised-row matrix multiplied on the right by the diagonal of population-to-sample standard deviation ratios. Its Gram matrix therefore has the factor n in 05c_cited.tex:85–89 and L-FLOOR.md:109–113. Retain the existing definition. F15 supplies the corresponding quadratic inequality.

## F7 — RECOMMEND

Retain the local tolerance and tail-constant notation in B.6 to match the quantifiers in the Section 3 threshold remark. B.7 has a different tolerance tied to its own theorem. Neither use identifies a tolerance with a noise draw or a tail multiplier with the model-size cap. The symbols are scoped already. See rem:th-thresholds, 05f Step 4, 05g proof of (i), and PROOFS_R1.md:65. A global rename in the remark would require a LOCK CHANGE. No rename recommended.

## F8 — RECOMMEND

Retain the two declared scopes. In 05a_notation.tex:14–16 and 05g_proof_M.tex:71–79 the candidate posterior is explicitly conditioned on candidate data. The sums in B.7 use that posterior throughout, including their normalisation over candidate subsets on the all-retained event. See M/PROOF.md:91–108. No LOCK edit or new macro needed.

## F9 — CONFIRMED

No action. Preserve the existing renames in subsequent proof insertions. L-SIZE's tolerance parameter appears as \varrho in F1_cutoff.tex, and the other F1 fragments introduce no new sampler letters. Source: PROOFS_FLAGS.md F9 and PROOFS_R1.md definition audit → 05a notation and 05c cutoff.

## F10 — CORRECTED

Adopt the **class-uniform** reading for fixed beta-min constant, for each tolerance and at each admissible design. The threshold at which a particular sequence first satisfies its hypotheses can still depend on that sequence.
W1-T03R/PROOF.md:78–97 bounds the large-size remainder uniformly in the cutoff using only energy, variance and eigenvalue bounds. Lines 170–203 give a common exceptional probability at most 5/n, common truncated first-moment bounds for small supersets and the large-extra-variable remainder, and a deterministic signal threshold c/(c−c₀). P3/PROOF_v2.tex:45–49 dominates the deterministic error sequences by their values at the common logarithmic window. Markov's inequality gives the multipliers at each tolerance. The exceptional sequence-dependent onset for diverging beta-min in P3 is outside B.11.
Use F10_fd.tex to replace 05c:168–169 and F10_unif.tex for the body of the B.17 proof (05d:226–254). Keep B.17's statement as the named interface to B.6. The diagonal proof of L-RAND.md:37–77 works from the weaker sequence formulation but is unnecessary here. Coordinate B.11's quantitative proof and constant names with Fable-2.

## F11 — CORRECTED

L-SCALE.md:106 and 05b:189–190 misclassify the coded truth. The sample scales depend only on the design. Multiplying the population slope by the reciprocal of the response scale multiplies both the coded slope and centered signal by the same factor. F11_scale_remark.tex replaces just the offending sentence, consistent with B.3(e) and the opening reduction in 05f.

## F12 — CORRECTED

F12_tail.tex starts the sum at max(0,m+1), so for a negative cutoff every admissible model is counted, including the empty model. For m at least the truth size the original lower limit is identical. B.7 and B.15 use only that latter range. Source: L-SIZE.md:37–39 and its §1.4 summation-limits note → 05c:28–39.

## F13 — CORRECTED

F13_window.tex restricts (W) to nonnegative t and makes the existing M≥1 convention explicit. Definition 05c:72 then gives a nonnegative integer m_n(t), the domain of (ND). B.9(g) can retain monotonicity for every real t. The use in 05e:151–152,169 is at t=M log(n)/C-star²>0, with t≤M log(n). Source: L-DES.md:84, B2.md:26–32 → 05d:42.

## F14 — CORRECTED

Proposition B.10 lists the true variance among the parameters of its constants, including its onset. Each fixed tuple admits a bound simultaneous over laws. There is no common bound over unrestricted variances in this argument. F14_uniformity.tex says where unit-noise reduction enters and retains triangular arrays in the original problem. Source: D/PROOF.md:63–80 → 05c:120–127 and 05e:13–15.

## F15 — CORRECTED

The augmented event holds simultaneously for all intercepts, allowing a sample-dependent intercept to be substituted pathwise for each w. The intercept square on the right is nonnegative. F15_centering.tex inserts the deduction in B.14(ii)'s proof; the zero-extension explanation at 05d:145–146 is already correct. Source: L-FLOOR.md:109–113, B2core.md:13–17 → 05d:28,55–56.

## F16 — LOCK CHANGE (recommended)

Old (03_theory.tex:54):
~~~tex
  b_j:=\frac{\abs{\beta^*_j}\,\sd(x_j)}{\sigs},\qquad \bbmin:=\min_{j\in\Sz}b_j .
~~~
New (F16_empty_truth.tex):
~~~tex
  b_j:=\frac{\abs{\beta^*_j}\,\sd(x_j)}{\sigs},\qquad \bbmin:=\min_{j\in\Sz}b_j
  \quad(\min\emptyset:=+\infty).
~~~
This extended-real convention makes the definition total under sparsity with s=0 (03:122–126). Contraction permits a null truth and uses no smallest signal. Selection explicitly assumes nonempty truth, including the floor lemma in 05d and the corollary at 03:384. No theorem conclusion changes.

## F17 — LOCK CHANGE (recommended)

Old (03_theory.tex:429):
~~~tex
The results concern $n\ge2\abs{\mathcal C}$, where the cap is $K=\abs{\mathcal C}$.
~~~
New (F17_cap.tex):
~~~tex
The results concern $n\ge2\abs{\mathcal C}$. In this range $K=\abs{\mathcal C}$ whenever all candidate columns are retained.
~~~
A fair Bernoulli coordinate is constant in n independent rows with probability 2^(1−n), even with independent nondegenerate candidate coordinates and independent Gaussian response. The cap equals the retained count in the indicated range. B.24(a) gives eventual retention almost surely by convergence of the sample variances to positive limits on the fixed finite candidate set. Hence the existing appendix proves the asymptotic results. Source: M/PROOF.md:98–108 → 05g:71–96,186–212.

## F18 — RECOMMEND

Leave Section 3 and its summary table unchanged. The table and setting anticipate P*, r_n, A and assumptions that the text defines below, and Theorem 3.1 points to the remark for C_q. The notation tables in 05a index these definitions, the raw predictor count and the observed data. The two row/coordinate conventions and the local coefficient and candidate-design substitutions are declared at use.
Retain the locally scoped response, density, factor-example, extended-BIC, omitted-slope, candidate-set and cited-constant symbols. No ambiguity changes a displayed assertion. F5 resolves the one column/coordinate clash in Section 1. Editing the Section 3 convention or any of its symbols requires a LOCK CHANGE; none is needed for this item. Source: PROOFS_R1.md:96–106 and PROOFS_FLAGS.md F18 → 03_theory.tex and 05a_notation.tex.

## Verification and cross-notes

Applied all fourteen fragments to a scratch copy of the supplied paper, including the two proposed LOCK changes solely for compilation. A draft-mode pdfLaTeX build with BibTeX and two repeat passes succeeded with no undefined references or citations. No new packages are required. Neither Fable draft folder contained a NOTES.md at handback. Lead should compare Fable-1's F6/F13/F14/F15 notes and Fable-2's F10 wording when available, especially the class-uniform statement in B.11. The two decisions requiring LOCK approval are F16 and F17.
