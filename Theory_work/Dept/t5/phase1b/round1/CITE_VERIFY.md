# Theorem 5, phase 1b, round 1: citation verification (CITE_VERIFY)

Verifier: Sonnet 5.5, 2026-12-06. Protocol: `Docs/HQ/THEORY_PROTOCOL.md`, credibility rule 1 (Literature).
Input: `MERGED.md` §7, "Literature list for the Sonnet verifier" (W-1 to W-3, V-1 to V-3); the use of each item read in
`MERGED.md` §3.3 (rows A7′$^u$(a), A7⁺(a)) and §4.4 (Lemma D). Our conditions A4, A7′(a) read in
`Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` (lines 94–99, 125–135).

Not a prover. I opened and read every passage myself: PDF text, plus the rendered page image for every formula quoted.
No Haiku helper was used. The owner's library (`Papers/`) holds none of the four sources (it has only Song–Liang 2015,
a different paper), so nothing was read from it. All PDFs were downloaded to a scratch folder outside the repo; no PDF
and no file other than this one is in the repo. Nothing was committed.

**Earlier records used as a starting point, and what was redone.** T2 `CITE_VERIFY.md` items 4, 9, 11; T5U items 2, 4;
B1 item 2. For each, the passage was re-read here for the present use. Where my reading differs from the earlier record
or adds a qualification, it is marked **New**.

**Conventions** (as in the T2 record). *Strength*, from the point of view of our condition: **match** = same form and
strength; **weaker** = cited condition is implied by ours; **stronger** = cited condition implies ours (the paper assumes
more); **different** = not nested or a different object. Quotes are as printed, at most three sentences. "(derived)" =
a short argument by the verifier, shown so the council can check it; it is not a claim of the paper.

## Summary table

| # | Source, version read | Passage (page of the PDF read) | Form | Strength | DOI | Verdict |
|---|---|---|---|---|---|---|
| W-1 | Zhang–Huang 2008, arXiv:0808.0967v1 (journal-format reprint) | (4.5) and Prop. 2, p. 14 (journal p. 1580) | match (population eigenvalue floor on every finite set of predictors) | **stronger** (two-sided, all sets, not anchored); the floor $\rho_*/\rho^*$ on the correlation matrix is derived, needs centred predictors | ok | VERIFIED |
| W-2 | Yang–Wainwright–Jordan 2016, arXiv:1505.07925v1 (only arXiv version) | Assumption B, RE$(s)$, p. 8; Thm 1 with $s=Ks^*$, p. 9 | match in type (fixed floor, all supports up to a fixed multiple of $s^*$) | **stronger** (all supports, sample Gram matrix, plus a second condition SI$(s)$) | ok | VERIFIED |
| W-3 | Song–Liang 2023, arXiv:1712.08964v2 (8 Oct 2022) | A1(3), p. 4; remark p. 6 | same type (fixed floor on all subsets up to a larger size) | **stronger** on coverage; **different** on normalisation and centring (unstandardised, uncentred Gram of bounded columns) | ok | VERIFIED (as backing of the type, not as an equivalence) |
| V-1 | Vershynin, HDP, first edition, author draft 20 May 2024 | Prop. 2.5.2 (v)⇒(iv) with footnote 4, p. 24; (2.16), p. 27 | match | match (absolute constant) | ok | VERIFIED |
| V-2 | same | Lemma 2.7.7, p. 33; Exercise 2.7.10, p. 35 | match (Lemma); match in statement only (Exercise) | match, constant 1 in the Lemma; the centring statement is an **exercise** in this edition, no proof in the book | ok | VERIFIED (Lemma 2.7.7); VERIFIED with remark (Exercise 2.7.10) |
| V-3 | same | Thm 2.8.1, p. 36; Cor. 2.8.3, p. 37 | match | match (absolute $c$, $K=\max_i\|X_i\|_{\psi_1}$); the book itself uses the same chain in the proof of Thm 3.1.1, pp. 42–43 | ok | VERIFIED |

**Points that go beyond the earlier records (New).**
1. W-1: (4.5) is stated with $E|\sum b_j\xi_j|^2$, a second moment. The passage to $\lambda_{\min}\{\operatorname{Corr}\}$ needs
   zero-mean $\xi_j$; the paper assumes zero mean in Proposition 2 and in nothing printed with (4.5) itself. Our predictors
   enter centred, so the use is fine; say so in the row (item W-1).
2. W-2 and W-3: neither paper centres the columns (YWJ's model has no intercept; Song–Liang's $X$ is a bounded raw design).
   A floor on a Gram matrix does not transfer to the centred Gram matrix in general. The correct wording for both is
   "same type, fixed floor, stronger on coverage", not "same form as our correlation floor". For W-3 this adds centring to
   the normalisation caveat already in `MERGED.md`.
3. W-2: Theorem 1 uses RE$(s)$ at $s=Ks^*$ with $K$ a constant tied to Assumption D$(s^*)$. Our window sizes
   ($s_0+\max\{j_0,u\}$, $s_0+k'_1$) are fixed numbers. They are covered only if $K s^*$ is at least the window size. For
   fixed $s^*$, $p\le n^A$ and large $n$ any fixed $K$ is allowed by D$(s^*)$ (derived), so the claim "backs the type, a fixed
   multiple of the true size" stands; "covers the window" does not follow from the paper's own constant.
4. V-2: Exercise 2.7.10 is an exercise, not a proved statement in this edition. A two-line argument is given under V-2 so
   that the Lemma D proof need not rest on an exercise.
5. V-1 to V-3: the first-edition numbering was read (author draft, 20 May 2024); a Second Edition draft exists and the
   2018 print was not seen. Numbers agree with T2 item 11 and B1 item 2, which read the same file.
6. Means step of Lemma D (step 3, "$\max_j|\bar\zeta_j|\le L\sqrt{2\log(pn)/n}$") cites nothing in the list and needs
   none: it is the plain Chernoff bound from the MGF bound of A4 (details under V-3).

**DOI check (Crossref API, 2026-12-06).** 10.1214/07-AOS520: Zhang & Huang, *Ann. Statist.* 36(4), 1567–1594, 2008, title as
cited. 10.1214/15-AOS1417: Yang, Wainwright & Jordan, 44(6), 2497–2532, 2016, title as cited. 10.1007/s11425-020-1912-6:
Song & Liang, *Sci. China Math.* 66(2), 409–442, 2023 (online 2022), title as cited. 10.1017/9781108231596: Vershynin,
*High-Dimensional Probability*, Cambridge UP, 2018. All four agree with `MERGED.md` §7. arXiv metadata: 0808.0967 carries
the journal reference of W-1 verbatim; 1505.07925 has a single version (29 May 2015); 1712.08964 has v2 of 8 Oct 2022.
No DOI error.

---

## Item W-1. Zhang and Huang (2008), condition (4.5)

**Reference.** Zhang, C.-H. and Huang, J. (2008). The sparsity and bias of the Lasso selection in high-dimensional linear
regression. *Ann. Statist.* 36(4), 1567–1594. doi:10.1214/07-AOS520.
**Source read.** arXiv:0808.0967v1 (journal-format reprint; its page 14 is journal page 1580, its numbering (4.5) is the
journal's). Open version; the journal text was not read.

**Passage, p. 14.** Quote: "The infinite population sequence $\{\xi_j,\,j=1,2,\dots\}$ satisfies the Riesz condition if there
exist fixed $0<\rho_*<\rho^*<\infty$ such that $\rho_*\sum_{j}b_j^2\le E\big|\sum_{j}b_j\xi_j\big|^2\le\rho^*\sum_jb_j^2$ (4.5)
for all constants $b_j$." Directly below: "Since $\mathbf x^i$, $i=1,\dots,n$, are i.i.d. copies of $(\xi_{k_1},\dots,\xi_{k_p})$,
(4.5) implies that $\rho_*\|\mathbf b\|^2\le E|\sum_{j}b_j\xi_{k_j}|^2=E\|\mathbf X\mathbf b\|^2/n\le\rho^*\|\mathbf b\|^2$." Proposition 2
(same page) takes the rows of $\mathbf X$ as "i.i.d. copies of a subvector $(\xi_{k_1},\dots,\xi_{k_p})$ of a zero-mean random
sequence $\{\xi_j\}$ satisfying (4.5)".

**Match to our use (rows A7′$^u$(a) and A7⁺(a)).** Our claim: (4.5) bounds the population variance of every finite
combination, so the correlation matrix of every set $T$ has $\lambda_{\min}\ge\rho_*/\rho^*$, hence the floor of A7′(a) on every
fixed window with $\varphi^2=\rho_*/\rho^*$.
(derived) Take zero-mean $\xi_j$ (as in Proposition 2). Taking $b=e_j$ in (4.5): $\operatorname{Var}(\xi_j)\le\rho^*$. For a unit vector
$u$ on $T$ put $b_j=u_j/\operatorname{sd}(\xi_j)$. Then $u^\top\operatorname{Corr}(\xi_T)u=\operatorname{Var}(\sum_jb_j\xi_j)\ge\rho_*\sum_jb_j^2
=\rho_*\sum_ju_j^2/\operatorname{Var}(\xi_j)\ge\rho_*/\rho^*$. This is a step of ours, not a claim of the paper, and it is the
same argument as in T2 item 9(c); I re-derived it here and it holds. The condition is on the whole sequence, so it holds for
every subvector, every $T$, and in particular on every window $S_0\cup J$ of any fixed size, anchored or not.
- **Form:** match (population eigenvalue floor, fixed constant, for combinations of the predictors).
- **Strength: stronger.** Two-sided (an upper bound $\rho^*$ as well), for all finite sets at once, not anchored at $S_0$; no
  size restriction at all. So it implies our floor on both windows for any fixed size.
- **New (qualification).** (4.5) as printed is a bound on the second moment $E|\sum b_j\xi_j|^2$. It gives the correlation
  floor only for centred $\xi_j$ (zero mean is assumed in Proposition 2, not in (4.5)). For us the predictors are the centred
  standardised columns, so the use is correct; the row should say "for centred predictors".
- Not checked here: that the passed row L-31 uses W-1 as stated in `MERGED.md` §7 (a Theorem 4 matter).

VERIFIED

## Item W-2. Yang, Wainwright and Jordan (2016), Assumption B

**Reference.** Yang, Y., Wainwright, M. J. and Jordan, M. I. (2016). On the computational complexity of high-dimensional
Bayesian variable selection. *Ann. Statist.* 44(6), 2497–2532. doi:10.1214/15-AOS1417.
**Source read.** arXiv:1505.07925v1, 29 May 2015, the only arXiv version (preprint). The journal text was not read; the
page numbers below are the preprint's and the numbering ((7b), (8)) may differ in the journal.

**Assumption B, p. 8.** Quote: "The design matrix has been normalized so that $\|X_j\|_2^2=n$ for all $j=1,\dots,p$;
moreover, letting $Z\sim N(0,I_n)$, there exist constants $\nu>0$ and $L<\infty$ such that Lower restricted eigenvalue
(RE$(s)$): $\min_{|\gamma|\le s}\lambda_{\min}\big(\tfrac1nX_\gamma^TX_\gamma\big)\ge\nu$, and Sparse projection condition (SI$(s)$): …
(7b)". The text then calls RE$(s)$ "a mild requirement, and one that plays a role in the information-theoretic limitations of
variable selection".
**Theorem 1, p. 9.** Quote: "Suppose that Assumption A, Assumption B with $s=Ks^*$, Assumption C, and Assumption D$(s^*)$ hold.
If the threshold $C_\beta$ satisfies $C_\beta^2\ge c_0(L+\tilde L+\alpha+\kappa)\sigma_0^2\frac{\log p}{n}$ (8), then we have
$\pi_n(\gamma^*\mid Y)\ge1-c_1p^{-1}$ with probability at least $1-c_2p^{-c_3}$."

**Match to our use.** Our claim: a fixed floor on the normalised sample Gram matrix over all supports up to a fixed multiple
of the true size; same form, stronger, backs the type of window.
- **Form:** match in type: a fixed constant $\nu$ on $\frac1nX_\gamma^\top X_\gamma$, with columns normalised to $\|X_j\|^2=n$
  (the same scale as our standardised columns, up to the factor $(n-1)/n$), over a window that is a fixed multiple $K$ of
  $s^*$.
- **Strength: stronger.** The minimum is over **all** $\gamma$ with $|\gamma|\le s=Ks^*$, not only over sets containing $S_0$.
  Assumption B also contains SI$(s)$, a second condition with no counterpart in our floor. Fixed (sample) design, so no
  random-design step is needed there; ours is a population floor and passes to the sample through Lemma D.
- **New (centring).** The paper does not centre the columns (the model $Y=X\beta^*+w$ has no intercept; a search of the text
  for intercept/centre finds none). RE$(s)$ is therefore a floor on a raw Gram matrix. It equals our correlation floor only
  when the columns have mean zero. Same-type evidence, not a literal match.
- **New (window size).** (derived) Assumption D$(s^*)$ asks $s^*\le\frac1{8C_0K}\{\frac n{\log p}-16\tilde L\sigma_0^2\}$ "for some
  constant $K\ge4+\alpha+\tilde L$". For fixed $s^*$ and $p\le n^A$ the right side diverges, so any fixed $K$ is admissible for
  large $n$. A fixed window of our size $s_0+\max\{j_0,u\}$ or $s_0+k'_1$ is thus covered by taking $K$ large. The paper's own
  $K$ is not claimed to be that large. This is why the row says "backs the type", and it should keep saying so.
- Same earlier record as T5U item 2 and T2 item 4(b); both are confirmed on these points.

VERIFIED

## Item W-3. Song and Liang (2023), condition A1(3)

**Reference.** Song, Q. and Liang, F. (2023). Nearly optimal Bayesian shrinkage for high-dimensional regression. *Sci. China
Math.* 66(2), 409–442. doi:10.1007/s11425-020-1912-6.
**Source read.** arXiv:1712.08964v2, 8 Oct 2022 (journal template; the arXiv copy still prints the placeholder DOI
10.1007/s11425-000-0000-0). Pages below are the arXiv PDF's; the journal pagination was not read.

**A1(3), p. 4.** Quote: "A1(3) There exist some integer $\bar p$ (depending on $n$ and $p_n$) and a fixed constant $\lambda_0$ such
that $\bar p\succ s$ and $\lambda_{\min}(X_\xi^TX_\xi)\ge n\lambda_0$ for any subset model $|\xi|\le\bar p$." Companion A1(1) on the same page:
"All the covariates are uniformly bounded. For simplicity, we assume that $x_j\in[-1,1]^n$." Remark: "A1(3) has often been used in the
literature to overcome the non-identifiability issue of $\beta$ … In general, $\bar p$ should be much smaller than $n$."
**Order symbol, notation paragraph (p. 3).** "For two positive sequences $a_n$ and $b_n$, $a_n\prec b_n$ means $\lim a_n/b_n=0$":
so $\bar p\succ s$ means $s/\bar p\to0$.
**Where it is used (pp. 5–7, and the remark on p. 6).** Theorem 2.1 (posterior consistency) assumes "conditions A1 and A2";
Theorem 2.3 (variable-selection consistency) assumes "the conditions of Theorem 2.1". The remark on p. 6 says Theorem 2.2
(prediction error) "actually holds without Condition A1(3)", while for Theorem 2.1 "an eigen-structure assumption such as
Condition A1(3) is necessary" (its proof bounds $(X_\xi^TX_\xi)^{-1}X_\xi^T\varepsilon$). So A1(3) is genuinely used for the
estimation and selection results.

**Match to our use.** Our claim: a fixed floor on the unstandardised Gram matrix of bounded columns over all supports up to a
diverging size; covers every fixed window; same type, not an equivalence.
- **Form:** same type (a fixed constant $\lambda_0$ for $\lambda_{\min}$ of the Gram matrix, divided by $n$).
- **Strength: stronger on coverage.** All subsets up to $\bar p$, with $\bar p/s\to\infty$, not anchored at $S_0$. For a fixed
  window size (our $s_0+\max\{j_0,u\}$ and $s_0+k'_1$) and fixed $s$, $\bar p\to\infty$ makes the window $\le\bar p$ for large $n$,
  so every fixed window is covered eventually (consistent with the asymptotic scope).
- **Different** on scale and centring. The condition is on $X^\top X/n$ of raw columns in $[-1,1]$, so the column mean squares
  are at most 1 but not bounded below, and the columns are not centred. **New:** the centred Gram matrix is smaller than the
  raw one ($X^\top PX=X^\top X-n\bar x\bar x^\top\preceq X^\top X$), so the floor does not transfer to our centred correlation matrix. No
  value of $\varphi$ can be imported, as `MERGED.md` says.
- Earlier record (T5U item 4): the cited quote, page and match grade agree with my reading. One correction to that record:
  the "redundant" remark it quotes from the appendix (after Theorem A.6; arXiv p. 28) concerns the prediction-error result
  A.6 only; it is the same fact as the p. 6 remark and does not weaken A1(3) for selection.

VERIFIED (as backing of the type, a stronger fixed-floor condition used for selection consistency; not as an equivalence)

## Item V-1. Vershynin (2018), Proposition 2.5.2

**Reference.** Vershynin, R. (2018). *High-Dimensional Probability: An Introduction with Applications in Data Science.* Cambridge
Univ. Press. doi:10.1017/9781108231596.
**Source read.** Author's First Edition PDF dated May 20, 2024, https://www.math.uci.edu/~rvershyn/papers/HDP-book/HDP-1.pdf
(printed page = PDF page − 8). The Second Edition draft and the 2018 print were not read; numbering may differ there.

**Proposition 2.5.2, p. 24.** Quote: "(iv) There exists $K_4>0$ such that the MGF of $X^2$ is bounded at some point, namely
$E\exp(X^2/K_4^2)\le2$. Moreover, if $EX=0$ then properties i–iv are also equivalent to the following one. (v) There exists
$K_5>0$ such that the MGF of $X$ satisfies $E\exp(\lambda X)\le\exp(K_5^2\lambda^2)$ for all $\lambda\in\mathbb R$." Footnote 4:
"There exists an absolute constant $C$ such that property i implies property j with parameter $K_j\le CK_i$ for any two properties
$i,j=1,\dots,5$." Restated with the norm of Definition 2.5.6 (p. 27, (2.16)): "if $EX=0$ then $E\exp(\lambda X)\le\exp(C\lambda^2\|X\|_{\psi_2}^2)$
for all $\lambda\in\mathbb R$"; $\|X\|_{\psi_2}$ is the smallest $K_4$ in (iv).

**Match to our use (Lemma D, step 1).** Our claim: a centred $\zeta_j$ with $Ee^{t\zeta_j}\le e^{L^2t^2/2}$ has sub-Gaussian norm at
most an absolute constant times $L$.
- A4 with $w=e_j$ and $\operatorname{Var}(\zeta_j)=1$ gives exactly $E\exp(t\zeta_j)\le\exp(L^2t^2/2)$ for all real $t$, which is (v) with
  $K_5^2=L^2/2$. $\zeta_j$ is centred (it is a centred standardised column; (derived) a two-sided MGF bound of this kind also
  forces $E\zeta_j=0$). So the hypothesis "$EX=0$" holds and (v)⇒(iv) gives $\|\zeta_j\|_{\psi_2}\le C_0L$ with $C_0$ absolute.
- **Form and strength:** match. The constant is absolute, which is what step 1 needs (the final $C_D$ depends on $L$ only).
- Same as T2 item 11, which read the same file; re-read here for this use. The condition "$c\log n\ge1$ so that $e_j$ is an
  admissible $w$" is a statement about A4, not about the book.

VERIFIED

## Item V-2. Vershynin (2018), Lemma 2.7.7 and Exercise 2.7.10

**Source read.** As V-1.

**Lemma 2.7.7, p. 33.** Quote: "Lemma 2.7.7 (Product of sub-gaussians is sub-exponential). Let $X$ and $Y$ be sub-gaussian random
variables. Then $XY$ is sub-exponential. Moreover, $\|XY\|_{\psi_1}\le\|X\|_{\psi_2}\|Y\|_{\psi_2}$." Definition 2.7.5 (same page):
$\|X\|_{\psi_1}=\inf\{t>0:E\exp(|X|/t)\le2\}$.
**Exercise 2.7.10 (Centering), p. 35.** Quote: "Prove an analog of the Centering Lemma 2.6.8 for sub-exponential random variables $X$:
$\|X-EX\|_{\psi_1}\le C\|X\|_{\psi_1}$."

**Match to our use (Lemma D, step 2).** Our claim: $\zeta_j\zeta_k$ is sub-exponential with norm at most the product of the norms;
centring keeps this up to a constant.
- **Lemma 2.7.7:** match, with constant exactly 1. With V-1, $\|\zeta_j\zeta_k\|_{\psi_1}\le C_0^2L^2$. Needs no independence across
  coordinates (none is assumed in the Lemma), which is what we need: $\zeta_j,\zeta_k$ are dependent.
- **Exercise 2.7.10:** the statement matches ($E(\zeta_j\zeta_k)=\operatorname{Corr}(x_j,x_k)$ is subtracted). **But it is an exercise**
  here, stated without proof; in this edition the Centering Lemma 2.6.8 (p. 30) is for sub-Gaussian variables. The book itself
  uses the sub-exponential version in the proof of Theorem 3.1.1 (p. 42: "by centering, see Exercise 2.7.10"), so it is relied on
  there, but it is not a numbered result with a proof.
- (derived) Two lines that avoid the exercise. From $E\exp(|X|/t)\le2$ and $1+x\le e^x$: $E|X|\le t$ for each admissible $t$, so
  $|EX|\le\|X\|_{\psi_1}$. A constant $c$ has $\|c\|_{\psi_1}=|c|/\ln2$. As $\|\cdot\|_{\psi_1}$ is a norm (Orlicz norm, p. 35),
  $\|X-EX\|_{\psi_1}\le(1+1/\ln2)\|X\|_{\psi_1}$. Suggest the proof of Lemma D cite Lemma 2.7.7 and this two-line step, or cite
  the exercise and say so.

VERIFIED for Lemma 2.7.7. VERIFIED for the centring statement, as an exercise of the book (cite it as "Exercise 2.7.10", not as a lemma).

## Item V-3. Vershynin (2018), Theorem 2.8.1 and Corollary 2.8.3

**Source read.** As V-1.

**Theorem 2.8.1, p. 36.** Quote: "Let $X_1,\dots,X_N$ be independent, mean zero, sub-exponential random variables. Then, for every
$t\ge0$, we have $P\{|\sum_{i=1}^NX_i|\ge t\}\le2\exp\big[-c\min\big(\frac{t^2}{\sum_i\|X_i\|_{\psi_1}^2},\frac t{\max_i\|X_i\|_{\psi_1}}\big)\big]$,
where $c>0$ is an absolute constant."
**Corollary 2.8.3, p. 37.** Quote: "Let $X_1,\dots,X_N$ be independent, mean zero, sub-exponential random variables. Then, for every
$t\ge0$, we have $P\{|\frac1N\sum_{i=1}^NX_i|\ge t\}\le2\exp\big[-c\min\big(\frac{t^2}{K^2},\frac tK\big)N\big]$ where $K=\max_i\|X_i\|_{\psi_1}$."

**Match to our use (Lemma D, step 3).** Our claim: Bernstein for the mean of $n$ independent centred sub-exponential variables at
$t=CL^2\sqrt{\log(pn)/n}$, then a union bound over $p^2$ pairs.
- **Form:** match. The summands $\zeta_{ij}\zeta_{ik}-\operatorname{Corr}(x_j,x_k)$, $i\le n$, are independent (A1, i.i.d. rows), mean zero,
  and sub-exponential with $K\le C_1L^2$ by V-1, V-2.
- **Strength: match**, absolute $c$. (derived) Write $a=C/C_1$, so $t/K\ge a\sqrt{\log(pn)/n}$. Then
  $N\,t^2/K^2\ge a^2\log(pn)$ and $N\,t/K\ge a\sqrt{n\log(pn)}$. Since $\log p\le A\log n$ (A3), the second is at least the first
  once $n$ is large, so the minimum is the first and each pair has probability at most $2(pn)^{-ca^2}$. The union over $p^2$
  pairs is at most $2(pn)^{2-ca^2}\to0$ as soon as $ca^2>2$, i.e. for a fixed $C>C_1\sqrt{2/c}$. So the level $t=CL^2\sqrt{\log(pn)/n}$
  with a fixed $C$ is attainable from Corollary 2.8.3, with $C$ depending only on the absolute constants and $L$ through $K$.
- The sample-size condition is not a problem: Corollary 2.8.3 holds for every $t\ge0$ and every $N$.
- The same chain (centring, Lemma 2.7.6, Corollary 2.8.3) is carried out by the book itself in the proof of Theorem 3.1.1 (pp. 42–43),
  giving (3.1) with $\min(u^2,u)$; it is the template of step 3.
- **Means step (no citation needed).** $\max_j|\bar\zeta_j|\le L\sqrt{2\log(pn)/n}$: from $Ee^{t\zeta_j}\le e^{L^2t^2/2}$ and independence,
  $P(|\bar\zeta_j|\ge u)\le2\exp(-nu^2/(2L^2))$ (Chernoff), and with $u=L\sqrt{2\log(pn)/n}$ this is $2/(pn)$, so the union over $p$ coordinates is
  at most $2/n\to0$. This is not from Vershynin and is not claimed to be.
- B1 item 2 verified Theorem 2.8.1 as a theorem but not as support for a sharp leading constant; Lemma D uses no leading
  constant ($C_D$ is unspecified), so that caveat does not apply here.

VERIFIED
