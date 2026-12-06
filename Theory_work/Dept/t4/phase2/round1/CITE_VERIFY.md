# Theorem 4, phase 2, round 1: citation verification (V1, Fubini's theorem)

Verifier: Sonnet (not a prover), under `Docs/HQ/THEORY_PROTOCOL.md`, credibility rule 1. Date 2026-12-05. Claim checked: V1 of `MERGED.md` §6, used in Lemma 1(b) and, through it, in §3.12 (random calibration). No helper was used; I read the book myself. No PDF is stored in the repo.

## What our use needs

Lemma 1(b) (`MERGED.md` §3.1, text at "(b) This is Fubini's theorem"): $X$ and $Y$ independent random elements of measurable spaces, $g$ jointly measurable, nonnegative or bounded. Then $\bar g(x)=\mathbb E\,g(x,Y)$ is measurable and, for measurable $C$,
$$\mathbb E[g(X,Y)\mathbf 1_C(X)]=\int_C\int g(x,y)\,P_Y(dy)\,P_X(dx)=\mathbb E[\bar g(X)\mathbf 1_C(X)],$$
so $\mathbb E[g(X,Y)\mid X]=\bar g(X)$ a.s. The measures are probability laws (finite, so $\sigma$-finite). The proof therefore needs (i) the law of the independent pair is $P_X\otimes P_Y$, and (ii) Fubini's theorem for $f=g\,\mathbf 1_C(X\text{-coordinate})$, which is nonnegative or bounded (hence integrable for the finite product measure).

## V1. Durrett, *Probability: Theory and Examples*

R. Durrett, *Probability: Theory and Examples*, 5th edition, Cambridge University Press, 2019, DOI 10.1017/9781108591034.

**Version read.** The author's open copy, https://services.math.duke.edu/~rtd/PTE/PTE5_011119.pdf, headed "Version 5, January 11, 2019", 490 PDF pages. This is the author's posted version of the 5th edition, not the Cambridge print; the printed page numbers of the Cambridge book were not checked. Page numbers below are the printed page numbers of this PDF (PDF page = printed page + 8). A different edition (4th) was not read.

### V1a. Fubini's theorem: Section 1.7, Theorem 1.7.2

- **Statement (p. 38, Section 1.7 "Product Measures, Fubini's Theorem" starts on p. 37).** "Let $(X,\mathcal A,\mu_1)$ and $(Y,\mathcal B,\mu_2)$ be two $\sigma$-finite measure spaces." Then, with $\mu=\mu_1\times\mu_2$ on $\mathcal F=\mathcal A\times\mathcal B$ (Theorem 1.7.1, p. 38, the unique measure with $\mu(A\times B)=\mu_1(A)\mu_2(B)$): "Theorem 1.7.2. Fubini's theorem. If $f\ge0$ or $\int|f|\,d\mu<\infty$ then $\int_X\int_Yf(x,y)\,\mu_2(dy)\,\mu_1(dx)=\int_{X\times Y}f\,d\mu=\int_Y\int_Xf(x,y)\,\mu_1(dx)\,\mu_2(dy)$."
- **Measurability, in the proof (p. 39).** "Two technical things that need to be proved before we can assert that the first integral makes sense are: When $x$ is fixed, $y\mapsto f(x,y)$ is $\mathcal B$ measurable. $x\mapsto\int_Yf(x,y)\mu_2(dy)$ is $\mathcal A$ measurable." These are proved for indicators of sets in $\mathcal F$ by Lemmas 1.7.3 and 1.7.4 (p. 39, with a $\pi$–$\lambda$ argument), then extended by linearity (Case 2), monotone convergence (Case 3, $f\ge0$) and $f=f^+-f^-$ (Case 4); the proof ends on p. 40.
- **Correction to the brief.** The theorem is Theorem 1.7.2 and the number is right. The pages are 38 (statement) and 39–40 (proof), not 36–38; the section opens on p. 37.
- **Hypotheses against our use: match.** $\sigma$-finite measures: ours are probability measures. Product $\sigma$-field $\mathcal A\times\mathcal B$ and $f$ measurable for it: our $g$ is jointly measurable. $f\ge0$ or $\int|f|\,d\mu<\infty$: our $g\mathbf 1_C$ is nonnegative or bounded, and bounded functions are integrable for a probability product measure. The measurability of $\bar g$ is asserted in the proof and in the displayed meaning of the iterated integral, not in the theorem's one-line statement; I read it as part of what the cited proof establishes. The book states the iterated-integral identity only; the conversion to a conditional expectation is the definition of conditional expectation, which is in our proof.
- **Limits to note.** (1) For nonnegative $g$ with $\mathbb E\,g=\infty$ the book's conditional expectation is not defined (Durrett defines it for integrable variables, Section 4.1); Theorem 1.7.2 still gives the identity displayed in Lemma 1(b), which is the only content our uses need (they use bounded $g$, an indicator, in (3.10) and the countable split). (2) The theorem is for general $\sigma$-finite measure spaces, so it needs no change for general measurable spaces.

### V1b. Independence gives the product law: Theorem 2.1.11 (p. 48, Section 2.1.2)

- **Quote (Section 2.1.2).** "Theorem 2.1.11. Suppose $X_1,\dots,X_n$ are independent random variables and $X_i$ has distribution $\mu_i$, then $(X_1,\dots,X_n)$ has distribution $\mu_1\times\cdots\times\mu_n$."
- **Used for step (i) of our proof.** Match in content; the book states it for real-valued random variables, while Lemma 1(b) has general measurable spaces. The proof the book gives (rectangles, independence, the defining property of $\mu_1\times\mu_2$ in Theorem 1.7.1) uses nothing about $\mathbb R$, but it is stated there for real variables. Our spaces are Euclidean (calibration points in countably many Borel subsets of $\mathbb R^k$, streams in $[0,1)^k$), so the book's statement covers them after identifying them with Borel subsets of $\mathbb R^k$ (finite products of real variables).

### V1c. The same statement as Lemma 1(b) appears in the book: Example 4.1.7 (pp. 209–210)

- **Quote.** "Example 4.1.7. Suppose $X$ and $Y$ are independent. Let $\varphi$ be a function with $E|\varphi(X,Y)|<\infty$ and let $g(x)=E\varphi(x,Y)$. We will now show that $E(\varphi(X,Y)\mid X)=g(X)$". Its proof uses "the fact that the distribution of $(X,Y)$ is product measure (Theorem 2.1.11)", the definition of $g$ and Fubini's theorem in the form of iterated integrals.
- **Match: match for integrable (hence for bounded) $g$; for nonnegative non-integrable $g$ see limit (1).** This is a book statement of our Lemma 1(b) with $E|\varphi|<\infty$; it can be cited next to Theorem 1.7.2.

## Alternative: Billingsley (1995), *Probability and Measure*, 3rd edition, Theorem 18.3

Not read: I did not find an open full text and did not use any other source for its statement. **Not checked.** Full reference: P. Billingsley, *Probability and Measure*, 3rd ed., Wiley, 1995. It is not needed, because V1 is verified.

## Result

| Item | Location in the book read | Match | Verdict |
|---|---|---|---|
| Fubini, V1 | Theorem 1.7.2, statement p. 38, proof pp. 39–40 (Section 1.7 starts p. 37); author's PDF, Version 5, Jan. 11, 2019 | match: $\sigma$-finite measures, product $\sigma$-field, $f\ge0$ or integrable | VERIFIED (number correct; pages are 38–40, not 36–38) |
| Product law of an independent pair | Theorem 2.1.11, Section 2.1.2 | match for real-valued variables | VERIFIED (real-valued; Euclidean spaces as in our use) |
| Statement of Lemma 1(b) | Example 4.1.7, pp. 209–210 | match for integrable $g$ | VERIFIED |
| Billingsley (1995), Theorem 18.3 | not read | not checked | not used |

**V1: VERIFIED** (Theorem 1.7.2, p. 38; proof pp. 39–40; edition: author's Version 5 of 11 Jan 2019, Cambridge pagination not checked).
