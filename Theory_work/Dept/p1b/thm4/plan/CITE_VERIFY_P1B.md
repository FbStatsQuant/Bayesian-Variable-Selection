# Phase 1B, Pod 4 (Theorem 4): citation verification for `A6_thm4.tex`

Verifier: Sonnet 5.5 (citation verifier, not a prover). Date 2026-12-09. Scope: the two proofs in `Manuscript/jrssb_draft/appendix/A6_thm4.tex` that the paper will replace by citations. Method and format follow `Theory_work/Dept/t4/phase2/round1/CITE_VERIFY.md` and `round2/CITE_VERIFY.md`. Nothing in `Lean/` or A6 was edited.

---

## C1. Lévy's continuity theorem in R^d (for Lemma `A6:lemGauss`, A6 l. 815–860)

**Source.** R. Durrett, *Probability: Theory and Examples*, 5th ed., Cambridge University Press, 2019, DOI 10.1017/9781108591034 (bib key `Durrett2019`, `refs.bib` l. 863). **Version read:** the author's open copy https://services.math.duke.edu/~rtd/PTE/PTE5_011119.pdf, "Version 5 January 11, 2019" (the same file as in the two earlier verifications). I downloaded it, extracted the text with `pdftotext`, and read the passages myself. Page numbers are the printed page numbers of this file (the running heads "132 CHAPTER 3…" and "200 CHAPTER 3…" are on the pages in question). The Cambridge print was not checked. The text extraction drops the Greek/relation symbols (⇒, φ, μ, ∞); I restore them from context in the quotes below.

**Our use (read from A6).** Lemma `A6:lemGauss`: Γ symmetric positive semidefinite d×d (possibly singular), Y ~ N_d(0,Γ); Y_N finitely-valued random vectors in R^d with sup_N E|Y_N|^2 ≤ C_2 and χ_N(t) = E e^{i t·Y_N} → χ(t) = e^{-t'Γt/2} for every t ∈ R^d. Conclusion: Y_N ⇒ Y. A6 l. 759 and 763 use it with Γ = Σ/R.

### The exact theorem: Theorem 3.10.5 (Convergence theorem), p. 200, Section 3.10 "Limit Theorems in R^d"

Setting (p. 196, start of Section 3.10): "In this setting we say X_n ⇒ X if and only if E f(X_n) → E f(X) for all bounded continuous f." This is the general metric-space definition, and Theorem 3.10.2 (p. 198) says that on R^d it agrees with convergence of distribution functions at continuity points. The characteristic function of a vector is defined on p. 200: "The characteristic function of (X_1, …, X_d) is φ(t) = E exp(i t · X) where t · X = t_1 X_1 + ⋯ + t_d X_d is the usual dot product of two vectors."

**Quote (p. 200).** "Theorem 3.10.5. Convergence theorem. Let X_n, 1 ≤ n ≤ ∞ be random vectors with ch.f. φ_n. A necessary and sufficient condition for X_n ⇒ X_∞ is that φ_n(t) → φ_∞(t)."

**Remark right after the proof (p. 200).** "Remark. As before, if φ_n(t) → φ(t) with φ(t) continuous at 0, then φ(t) is the ch.f. of some X and X_n ⇒ X."

**Proof in the book (p. 200).** "exp(it · x) is bounded and continuous, so if X_n ⇒ X then φ_n(t) → φ(t). To prove the other direction it suffices, as in the proof of Theorem 3.3.17, to prove that the sequence is tight. To do this, we observe that if we fix θ ∈ R^d, then for all s ∈ R, φ_n(sθ) → φ(sθ), so it follows from Theorem 3.3.17, that the distributions of θ · X_n are tight. Applying the last observation to the d unit vectors e_1, …, e_d shows that the distributions of X_n are tight and completes the proof." (Tightness is defined on p. 199: "tight if for any ε > 0, there is an M so that lim inf_n μ_n([−M, M]^d) ≥ 1 − ε"; Theorem 3.10.3 gives a weakly convergent subsequence of a tight sequence, and the identification of the limit uses the ch.f. determining the law, Theorem 3.10.4, the inversion formula.)

### One-dimensional version: Theorem 3.3.17 (Continuity theorem), p. 132, Section 3.3.2 "Weak Convergence"

**Quote (p. 132).** "Theorem 3.3.17. Continuity theorem. Let μ_n, 1 ≤ n ≤ ∞ be probability measures with ch.f. φ_n. (i) If μ_n ⇒ μ_∞ then φ_n(t) → φ_∞(t) for all t. (ii) If φ_n(t) converges pointwise to a limit φ(t) that is continuous at 0, then the associated sequence of distributions μ_n is tight and converges weakly to the measure μ with characteristic function φ."

**Remark (p. 132).** The continuity at 0 is needed in (ii): with μ_n = N(0,n), φ_n(t) = exp(−nt²/2) → 0 for t ≠ 0 and φ_n(0) = 1, so the pointwise limit is not continuous at 0 and the laws are not tight.

### Hypotheses against our use

1. **Random vectors in R^d, probability laws.** Y_N are random vectors in R^d (finitely valued is a special case); Y ~ N_d(0,Γ) is a random vector in R^d. Match. Theorem 3.10.5 is stated for R^d with the full vector ch.f.; it is not a one-dimensional result.
2. **The limit is the ch.f. of a law (the form "1 ≤ n ≤ ∞").** Theorem 3.10.5 as stated (main statement) has the limit X_∞ **given**, as a random vector with ch.f. φ_∞. Here X_∞ = Y ~ N_d(0,Γ), which exists, and its ch.f. is χ(t) = e^{−t'Γt/2} by the construction in Theorem 3.10.7's proof (p. 201–202: χ = YA with Y a vector of independent N(0,1) coordinates and A'A = Γ, so E exp(iθ·χ) = exp(−θΓθ'/2)). That was verified in `round2/CITE_VERIFY.md`, V3b, and covers singular Γ, since the argument uses only A'A = Γ. Match.
3. **Continuity at 0.** The main statement does not need it (the limit is already a known ch.f.). The Remark form would need it; χ is continuous everywhere, so it also holds. No gap either way.
4. **Pointwise convergence for every t ∈ R^d.** Hypothesis of our lemma, and exactly the hypothesis of the theorem ("φ_n(t) → φ(t)" for all t). Match.
5. **Conclusion.** X_n ⇒ X_∞ in the sense of p. 196 (E f(X_n) → E f(X) for bounded continuous f). This is exactly "Y_N ⇒ Y".
6. **Hypotheses of our lemma that the theorem does not need.** "Each Y_N has finitely many values" and "sup_N E|Y_N|² ≤ C_2" are not used by Durrett's theorem (tightness comes from the ch.f. convergence in his proof). They are harmless extra assumptions. The citation therefore proves a stronger statement; our lemma follows from it.

**Gap check.** I find no gap. The one point to keep in mind is that Durrett's proof of 3.10.5 is brief: it reduces to tightness through the coordinate projections of Theorem 3.3.17 and then relies on 3.10.3 and uniqueness of the ch.f. (3.10.4). That is standard and not a mismatch with our use. A6's current Lemma `A6:lemGauss` can be reduced to this citation together with `\citep[Theorem~3.10.7 and its proof]{Durrett2019}` for the existence and the ch.f. of N_d(0,Γ) if Γ is singular (a one-line remark).

**Verdict C1: VERIFIED** (Theorem 3.10.5, p. 200; its Remark on p. 200 if one prefers the "limit continuous at 0" form; one-dimensional ancestor Theorem 3.3.17, p. 132; limit law N(0,Γ), including singular Γ, from the construction of Theorem 3.10.7, pp. 201–202, already verified).

**LaTeX citation strings.**
- Main: `\citep[Theorem~3.10.5, p.~200]{Durrett2019}`
- With the existence and ch.f. of N_d(0,Γ): `\citep[Theorems~3.10.5 and~3.10.7, pp.~200--202]{Durrett2019}`
- One-dimensional version, if ever needed: `\citep[Theorem~3.3.17, p.~132]{Durrett2019}`

(Page numbers belong to the January 2019 open copy; if the paper wants no page numbers, `\citep[Theorem~3.10.5]{Durrett2019}` is enough. The theorem numbers should agree with the Cambridge print, since the open copy is the author's version of the same edition, but I did not check the print.)

---

## C2. Hoeffding's lemma (for Lemma `A6:lemHoeff`, A6 l. 460–468)

**Source.** W. Hoeffding, "Probability inequalities for sums of bounded random variables", *Journal of the American Statistical Association* 58 (301), March 1963, pp. 13–30, DOI 10.1080/01621459.1963.10500830 (bib key `Hoeffding1963`, `refs.bib` l. 880; the DOI in the bib entry matches). **Version read:** a scanned copy of the full paper (18 pages, JASA pp. 13–30) at https://www.csee.umbc.edu/~lomonaco/f08/643/hwk643/Hoeffding.pdf. It is an image scan with no text layer; I rendered the pages and read pp. 18–23 myself (the running heads "AMERICAN STATISTICAL ASSOCIATION JOURNAL, MARCH 1963" and page numbers 18–23 are visible). I did not use the publisher's copy.

**Our use (read from A6).** Lemma `A6:lemHoeff`: Y takes finitely many values, all in [l,u]; then E e^{λ(Y − EY)} ≤ e^{λ²(u−l)²/8} for all real λ. It is applied in Lemma `A6:lem8` to centred terms (Y with a nonzero mean, centred by Y − EY) with λ replaced by λ z_t/N, and λ may be of either sign.

### Where it is in the paper

It is **not** a displayed numbered lemma or theorem under its usual name. Hoeffding obtains it as an intermediate step in Section 4 "Proofs of the theorems of Section 2", in the proof of Theorem 2 (JASA p. 22, final line, to p. 23): equation **(4.16)**. It rests on Lemma 1 (p. 21, equation (4.2)).

**Quote, Lemma 1 (p. 21).** "Lemma 1. If X is a random variable such that a ≤ X ≤ b, then for any real number h
E e^{hX} ≤ ((b − EX)/(b − a)) e^{ha} + ((EX − a)/(b − a)) e^{hb}.   (4.2)"
(The convexity step: (4.1), p. 20, e^{hX} ≤ ((b−X)/(b−a)) e^{ha} + ((X−a)/(b−a)) e^{hb} for a ≤ X ≤ b.)

**Quote, the proof of Theorem 2 (p. 22).** "In Theorem 2 we assume a_i ≤ X_i ≤ b_i. Let again μ_i = EX_i. By (1.7) and (1.8), Pr{X̄ − μ ≥ t} ≤ e^{−hnt} ∏ E e^{h(X_i − μ_i)}.   (4.11)
By Lemma 1, E e^{h(X_i − μ_i)} ≤ e^{−hμ_i}( ((b_i − μ_i)/(b_i − a_i)) e^{ha_i} + ((μ_i − a_i)/(b_i − a_i)) e^{hb_i} ) = e^{L(h_i)},   (4.12)
where L(h_i) = −h_i p_i + ln(1 − p_i + p_i e^{h_i}),   (4.13)  h_i = h(b_i − a_i), p_i = (μ_i − a_i)/(b_i − a_i).   (4.14)
The first two derivatives of L(h_i) are L'(h_i) = −p_i + p_i/((1 − p_i)e^{−h_i} + p_i), L''(h_i) = p_i(1 − p_i)e^{−h_i}/[(1 − p_i)e^{−h_i} + p_i]². The last ratio is of the form u(1 − u) where 0 < u < 1. Hence L''(h_i) ≤ 1/4. Therefore by Taylor's formula
L(h_i) ≤ L(0) + L'(0)h_i + (1/8)h_i² = (1/8)h_i² = (1/8)h²(b_i − a_i)².   (4.15)
Hence by (4.12)
**E e^{h(X_i − μ_i)} ≤ e^{(1/8) h²(b_i − a_i)²}.   (4.16)**" 
(then, p. 23, "(4.17)": Pr{X̄ − μ ≥ t} ≤ e^{−hnt + (1/8)h² Σ(b_i − a_i)²}, minimised at h = 4nt/Σ(b_i − a_i)².)

### Hypotheses against our use

1. **Bounded variable, interval [a,b].** (4.16) needs a_i ≤ X_i ≤ b_i with real endpoints. A6: Y ∈ [l,u]. Match, with the renaming X_i → Y, a_i → l, b_i → u, h → λ.
2. **Nonzero mean / centring.** (4.16) is stated with the centring: μ_i = EX_i is arbitrary (any value in [a_i,b_i]), and the left side is E e^{h(X_i − μ_i)}. No mean-zero assumption is made. A6 has E e^{λ(Y − EY)}. **Exact match.** (The mean μ_i enters only through p_i = (μ_i − a_i)/(b_i − a_i), and 0 < p_i < 1 in the proof.)
3. **Constant on the right-hand side.** (1/8)h²(b_i − a_i)² versus A6 λ²(u−l)²/8. **Identical.**
4. **Sign of h.** Hoeffding's (4.11) is written for h > 0, because it is a Chernoff step for the upper tail. But Lemma 1 (4.2) is stated "for any real number h", and the derivation (4.12)–(4.16) uses nothing about the sign of h: L'' is of the form u(1−u) for every real h_i. So (4.16) holds for every real h as written, though the paper does not say so in so many words at (4.16). **To be safe, A6 can avoid the question:** for λ < 0 apply the case λ > 0 to −Y, which has values in [−u,−l], the same interval length, and E e^{λ(Y − EY)} = E e^{|λ|((−Y) − E(−Y))}. So a citation for h > 0 only still gives all real λ. This is a note, not a gap.
5. **Finite values, degenerate cases.** Hoeffding allows any random variable with a ≤ X ≤ b; finitely many values is a special case. If a_i = b_i then X_i is constant and the bound is trivial (the formula for p_i is not defined, but the claim is). If p_i ∈ {0,1} the proof gives L ≡ 0, so no issue. These are the only places a reader might hesitate.
6. **A6's use in `A6:lem8`.** There the variable is a sum of N independent centred terms, each equal to (λ z_t/N) times a variable with values in an interval of length at most one. The citation is applied to each term with (u−l) ≤ 1, as A6 already does; nothing else from Hoeffding is needed.

**Where the equation is stated and the statement is not.** The statement is also the content of the well-known "Hoeffding's lemma", usually attributed to this paper; textbook proofs agree with (4.16). I did not check any textbook version against a copy (for example Boucheron–Lugosi–Massart, *Concentration Inequalities*, 2013, Lemma 2.2, was not read here), so I do not offer a textbook number as verified.

**Verdict C2: VERIFIED-WITH-NOTE.** The bound is exactly (4.16) on p. 22, with the same constant and the same centring and hypotheses; the notes are (i) it is a step in the proof of Theorem 2 (not a named lemma or theorem), derived from Lemma 1 (4.2) on p. 21, and (ii) Hoeffding's surrounding display (4.11) is for h > 0, while (4.2)–(4.16) hold for all real h as written; use the symmetric argument in point 4 if the paper wants to say "all real λ" without relying on that reading.

**LaTeX citation strings.**
- Main: `\citep[eq.~(4.16), p.~22]{Hoeffding1963}`
- With the lemma it rests on: `\citep[Lemma~1 and eq.~(4.16), pp.~21--22]{Hoeffding1963}`
- Suggested wording for the paper: "This is Hoeffding's lemma, \citep[eq.~(4.16), p.~22]{Hoeffding1963}: if $l\le Y\le u$ then $\E e^{\lambda(Y-\E Y)}\le e^{\lambda^2(u-l)^2/8}$ for every real $\lambda$ (for $\lambda<0$ apply the case $\lambda>0$ to $-Y$)."

---

## Result

| Item | Location | Hypotheses vs our use | Verdict |
|---|---|---|---|
| C1, Lévy continuity in R^d | Durrett 5e (open copy, v. 11 Jan 2019): Theorem 3.10.5, p. 200 (Remark p. 200); 1-d ancestor Theorem 3.3.17, p. 132; N(0,Γ) ch.f. incl. singular Γ: Theorem 3.10.7 construction, pp. 201–202 | random vectors in R^d; limit given as the ch.f. of N_d(0,Γ), which exists; pointwise convergence for every t; no continuity-at-0 condition needed in this form; finite-valuedness and the second-moment bound in our lemma are extra | VERIFIED |
| C2, Hoeffding's lemma | Hoeffding 1963, JASA 58(301), DOI 10.1080/01621459.1963.10500830: eq. (4.16), p. 22 (from Lemma 1, eq. (4.2), p. 21) | a ≤ X ≤ b, arbitrary mean, centred, constant 1/8 h²(b−a)²; h > 0 in (4.11), all real h in Lemma 1 | VERIFIED-WITH-NOTE |
