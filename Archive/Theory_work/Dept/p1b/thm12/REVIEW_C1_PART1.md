# Commit 1 review, Theorem 1 and the shared tools

**PASS-WITH-FIXES** for the diff from `a504edfa` to `f84be884`. The merged proof establishes Theorem 1 and the candidate-data application in Corollary 2(i). The two required edits reconcile the failure convention and the citations. Both are local prose changes.

## Findings and exact replacements

1. **Fix — `Manuscript/jrssb_draft/appendix/A1_thm1.tex:18`.** Reading *every* posterior probability as one on exceptional data conflicts with the good-set convention in `A0a_setting.tex:70`. Step 5 already deals with undefined posteriors correctly by including them in the failure event. Replace lines 16–19 with

   ~~~latex
   Throughout, $n\ge3$, and $\pret$ counts the non-constant predictor columns. We use the proof domain and failure
   convention of Section~\ref{sec:theory-setting}. For a level $M$ and the constants $c_H$, $C_1$ of
   Section~\ref{A1:sec:const}, define
   ~~~

2. **Fix — `Manuscript/jrssb_draft/appendix/A2_thm2.tex:22`.** This is a downstream consequence of O-1. The paragraph says Laurent–Massart supplies the only cited result. Part B now uses a design event whose probability bound invokes Oliveira through `A2:isometry`. Replace the first two sentences of lines 22–24, ending at “elementary and standard.” Keep the following sentence about item lettering.

   ~~~latex
   Lemma~\ref{A2:chisq}(a) uses the chi-square tails of \citet{LaurentMassart2000}, and the sparse design bound in
   Lemma~\ref{A2:isometry} uses \citet[Theorem~4.1]{Oliveira2016}.
   ~~~

3. **Nit — `Manuscript/jrssb_draft/appendix/A0a_setting.tex:62`.** The consolidated paragraph retains the earlier categorical wording “No threshold depends on the constants alone.” Read literally, that includes the auxiliary $n_X$ and $n_B$, both defined from constants alone. Replace the passage from “Accordingly” through the end of line 65 with

   ~~~latex
   The threshold for a conclusion that uses A4 and A5 must include $n_c$ at its chosen window, since a sequence of
   laws may violate either assumption up to an arbitrarily large index.
   ~~~

4. **Nit — `Manuscript/jrssb_draft/appendix/A0t_tools.tex:180`.** The source comment still directs maintainers to the deleted crosswalk. Replace that line with

   ~~~latex
   % D5: density identity formerly labelled lem:B-aux-mix.
   ~~~

## Pass 1 — correctness

- **Design and noise.** After the response transformation, $\mathcal E^+$ is Borel and lies inside the open set on which all sample standard deviations are positive. On this event the population and coded supports agree, including for the null model. Design lemma (iv) gives the energy and coefficient bounds, and (v)(W) gives the cutoff and determinant condition. On the additional open set of non-constant responses, the finite model weights and the Gaussian and inverse-gamma draw representation give a Borel posterior mass for $\mathcal U_t$ by Tonelli. For each fixed design, constant responses require an affine-line event of Gaussian probability zero. Integrating the fixed-design bound gives $P(\mathcal E^+\setminus\mathcal H_t)\le2e^{-t/2}$. This argument never divides by $P(\mathcal E^+)$. The labelled null-response display remains available to Corollary 3.
- **Pointwise inclusion and probability.** Outside $\mathcal U_t$, the ceiling gives $|S|\le s_0+33t/\log n$. The prior cap and $32/\log n\le3/\log2$ give $|S|\le m_n(t)$, hence the coefficient difference lies inside the design window. Applying the simultaneous affine isometry to $a'=a+u^\top E x$ and $w_j=u_j\operatorname{sd}(x_j)$ is valid with the data and draw fixed. The Hellinger bound and the in-sample identity then give $d_H^2\le(v-1)^2+\bar\varepsilon^2/2+\|X_S\theta_S-\mu\|^2/(2n)\le\epsilon_n^2$. The size and distance bounds imply the required inclusion under the posterior in the original units. Step 5 counts design failures once, includes constant responses on good designs, and absorbs the design and noise terms into the two halves of $n^{-c_HM}$. The measurable union also suffices for outer probability and the Borel–Cantelli complement.
- **Constants and thresholds.** The fixed-design section, boxed constants, threshold display with its definitions, and labelled null-response display are byte-identical to base. The formulas give $C_\star\ge1$, $M_{0\star}=M_X\ge16$, $c_H=1/(4C_\star^2)$ and $C_1=33/C_\star^2=132c_H$. Tracing $C_X$ and $C_T$ confirms that $C_1$ is independent of $L$. The only sequence-dependent term is $n_{C_qM+1}$. Besides this onset and $n_M$ for $M\log n\le\sqrt n$, the threshold uses constants alone. This preserves frozen Theorem 1 remark 2 and the constants quoted in Appendix B. Corollary 2(i) retains the candidate onset, sparsity bound, actual support centre and outer-probability pullback.
- **Lean comparison.** Lines 79–95 of `Lean/SmcBvs/Dist/Dist1.lean` quantify over $G$ and all raw affine directions with support size at most $2s+j_t$. The paper uses $G=\mathcal E^+$ and only needs the directions of admissible posterior draws. The full Lean window also fits: $t\le M\log n$, $\log n\ge8$, $M\ge1$ and $C_q=2\{s(A+2)+4\}/\log2$ give $2s+j_t\le2s+32M+1\le C_qM\log n$; every support also has size at most $p$. This is the window check formalised by `supSize_le_qwin_O1`. The remaining design hypotheses are (D1)–(D3), and A4 gives the finite second moments. The bound agrees at the level of the existential theorem. The paper retains its original numerical witnesses; Lean chooses different slack and threshold witnesses at lines 97–102.
- **Oliveira and measurability.** The published Theorem 4.1 has multiplier $9$, dimension term $d+2\log(2/\delta)$, and the stated directional second-moment hypothesis for i.i.d. positive semidefinite matrices. Its proof covers singular means by restriction to their range. Here $d=q'+1$. The independent sign and scalar moment bound give $E(a+u^\top\zeta_T)^4\le16L^4m^2$, so $h=4L^2>1$ works even with null directions. Cauchy–Schwarz gives square-integrable entries. With $z=c_2n/L^4$ and $\delta=e^{-z}/\binom p{q'}$, the maximal correction is $36\sqrt{(6+2\log2)10^{-5}}=0.309397$ to six decimals. The support union gives exactly the claimed upper bound $e^{-z}$, including at the sample-size boundary and for $q\ge p$. The event itself is the finite intersection of preimages of the closed positive semidefinite cone under continuous sample-matrix maps, independently of the sample-size condition. The journal reference and the citation audit agree. [Oliveira, Theorem 4.1 and §4.1, pp. 1183–1184](https://link.springer.com/content/pdf/10.1007/s00440-016-0738-9.pdf#page=9)

## Pass 2 — clarity and shared definitions

The proof defines both noise events before bounding them and keeps the affine centring adjacent to its use. The reduced tables retain the shared notation used in these arguments. The removed crosswalk has no live manuscript reference. Both row-lemma statements are byte-identical to base. The added generic upper tail in the sample-variance proof follows from the same scalar bound for each i.i.d. variable with the displayed MGF and unit second moment. The commit-specific lock check passed all 26 protected labels and all removed-reference checks. Verification consisted of source and proof comparison and the lock check.

## Applied (S-FX1)

1. A1_thm1.tex lines 16-19 (failure convention): applied verbatim. The sentence defining "has a defined posterior" is replaced by the pointer to Section~ef{sec:theory-setting}, as the review specified.
2. A2_thm2.tex opening attribution: adapted (merged with PART2 #1). One sentence: "Lemma~ef{A2:chisq}(a) uses the two chi-square tail bounds of \citet{LaurentMassart2000}, and Lemma~ef{A2:isometry} uses the lower bound for sample covariance matrices of \citet[Theorem~4.1]{Oliveira2016}." It keeps the item-lettering sentence that follows.
3. A0a_setting.tex "Accordingly ... arbitrary.": applied verbatim; the replacement text is on its own two lines after the window sentence.
4. A0t_tools.tex D5 comment: applied verbatim.

Gates: lock_check PASS; build_check 0 errors, 0 undefined, 0 multiply defined; LF endings.
