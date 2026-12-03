SCORE: 8.4/10

## Findings

1. R1-SOL-1 [BLOCKING] `wave1_plan/LOCKED_STATEMENTS.md:196` — The new G-b sufficiency claim says A9′ holds under A1 whenever the omitted signal has the stated linear-plus-normal form, whatever the candidate law. A9′ also requires nonsingular candidate covariance. For example, two identical centred candidates and an independent Gaussian omitted signal meet that structural description and violate A9′. Scope the claim to nonsingular candidate covariance and describe the conditional noise requirement as the Gaussian part of A9′. In the Writing handoff, identify baseline `03_theory.tex:486` (the Grünwald–van Ommen “therefore” paragraph) along with the A9′ prose, so the citation is carried over as related work.
2. R1-SOL-2 [MINOR] `wave1_plan/LOCKED_STATEMENTS.md:208` — G-a can be read as asserting that the intercept is always nonunique for singular candidates. With $x_{\mathcal C}=(Z,Z)$ and $EZ=0$, the intercept is unique even though the slopes can be shifted by $(a,-a)$. Say that the intercept-and-slope vector is nonunique and the support needs a convention. Flag the corresponding “equivalence fails” sentence at baseline `03_theory.tex:518` for the Writing prose update.
3. R1-SOL-3 [MINOR] `tex/fragments/LOCK_03_A6_fair.tex:8` — “Diverges, and no others” is imprecise for the permitted $n$-dependent laws. A ratio equal to $1$ for even $n$ and $n$ for odd $n$ also violates A6. Say that A6 requires a uniformly bounded signal-to-noise ratio along the sequence.
4. R1-SOL-4 [MINOR] `tex/fragments/LOCK_03_A6_use.tex:7` — The floor $1/(1+\bar\kappa)$ can be attained, and $n$ is a scale for the conditional slab variance. In a Gram eigendirection of eigenvalue $\lambda$, that variance is $nv/(1+\lambda)$. Use “at least” for the floor and “the order of the conditional slab variance in a near-collinear direction” for the comparison.
5. R1-SOL-5 [MINOR] `gauss/COUNTEREXAMPLE_CHECK.md:16` and `:59` — The extreme-value expression is for the best one-null addition, as the maximum in §6 shows. Qualify “best spurious superset” in the verdict and simulation description. In §3, scope the RSS-gain quotient to $x_j^\top Mx_j>0$, or set the gain to zero when $Mx_j=0$. The general proof domain alone permits a collinear addition. The probability argument already works on the event of positive pair Gram floors.

## Per-item verdicts

- BRIDGE Lemma BR — OK.
- BRIDGE Lemma BS — OK.
- L-DES — OK.
- D — OK.
- L-FLOOR and S — OK.
- M (candidate A6) — OK.
- Lock A6 — OK.
- Lock G-a — R1-SOL-2.
- Lock G-b — R1-SOL-1.
- Paper package — R1-SOL-3 and R1-SOL-4. The G-a and G-b prose sites are for the Writing handoff under R1-SOL-1 and R1-SOL-2.
- Counterexample note — R1-SOL-5. The claimed posterior failure under the strict threshold follows.

## Checks performed

- Recomputed BR’s upper-tail Chernoff exponent at $\lambda=1/(96L^4)$, including $v_*=0$ and the endpoint $n=3$. Checked $s_0\le\min(p,\lceil C_qM\log n\rceil)$, the union bound using $4p+2\le5p$, the Rayleigh quotient at $g_0=c_\psi/8$, and affine scale invariance. Recomputed BS’s effect cap from A7′(a) at $J=\emptyset$.
- Read the Wave 1 and Wave 2 diffs from `8639d450` and traced the constants and events through the accepted proof chains. D charges the enlarged design event once. L-FLOOR and S retain the original design event and derive the energy budget through BS. Cor M1(e) inherits A6 by comparing the two conditional mean squared errors and using the two variance identities. Remaining old-effect caps in the reviewed chains are historical or derived under A7′(a).
- Checked lock A6, the Cor M1 parenthetical, F16, F17 and G2 against the proof text and the paper baseline. Thm M’s limit is the expected Gaussian log-score maximizer. The citation supports the lock’s related-work framing. [Grünwald and van Ommen (2017)](https://ir.cwi.nl/pub/27108)
- Applied the package with `--with-lock` to a copy of writing/main at `0fd2cb7c`. Verified the Section 3 edits are the LOCK entries and fragments, checked both supplied diffs in reverse against the patched copy with zero fuzz, and traced the distinct $M_E$ and $M_E^{\rm sel}$ through Appendix B. `latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex` converged to a 102-page PDF. Final LaTeX log shows zero errors, undefined references or citations, multiply defined labels, or overfull or underfull boxes. [Final build log](/home/fb31/.t3/worktrees/Bayesian-Variable-Selection/t3-ab93cc84-b2776f4d6c98677c/.rc_tmp/sol/paper/main.log)
- Read both counterexample notes. Checked the conditional Gaussian scores, uniform projection denominators and ridge remainder, the one-addition prior and determinant costs, and the Gaussian maximum expansion that yields the strict threshold.
