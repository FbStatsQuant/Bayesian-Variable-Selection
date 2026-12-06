# Theorem 2 + Corollary 1, phase 1, round 1: citation verification (CITE_VERIFY)

Verifier: Sonnet 5.5, 2026-12-05. Protocol: `Docs/HQ/THEORY_PROTOCOL.md`, credibility rule 1 (Literature).
Input: `MERGED.md` §6 (18 items), assumptions L-01 … L-07 (same file §2.2).
Not a prover. Every source below was opened and read by the verifier itself (PDF text plus the page image for every
formula quoted). No Haiku helper was used. No PDF is stored in the repo. Nothing here was committed.

**Conventions.**
- *Page* = page of the PDF named under "Source read" (for the arXiv reprints of journal articles it is the article's own
  page; journal page = article page + 788 for NH14, +1985 for CSV15, +1566 for ZH08, +1486 for J07, +245 for MY09).
- *Strength*, always from the point of view of our condition: **match** = same form and strength; **weaker** = the cited
  condition is implied by ours (ours is the stronger one); **stronger** = the cited condition implies ours (the paper
  assumes more); **different** = not nested, or a different object.
- Quotes are as printed, at most three sentences, formulas transcribed from the page image.
- "(derived)" = a one-line argument by the verifier, shown so the council can check it; it is not a claim of the paper.
- Each item ends with exactly one of VERIFIED / NOT VERIFIED: reason / UNREACHABLE. Corrections to `MERGED.md` that
  do not change the verdict are listed under "Correction".

## Summary table

| # | Item | Route it supports | Verdict |
|---|---|---|---|
| 1 | Song & Liang (2015), main paper (journal version, owner's copy) | L-02 (core); L-01, L-04, L-06 (supp.) | VERIFIED |
| 2 | Song & Liang (2015), online supplement (owner's copy) | Cor 1 comparator (core); L-03, L-05, L-07(a) (supp.) | VERIFIED |
| 3 | Narisetty & He (2014) | L-02, L-07(b) (core); L-04, L-05 (supp.) | VERIFIED (one correction: Remark 5 is an $\ell_2$ form) |
| 4 | Yang, Wainwright & Jordan (2016) | L-07(a), L-07(b) (core); L-06 (supp.) | VERIFIED |
| 5 | Castillo, Schmidt-Hieber & van der Vaart (2015) | L-07(a), L-07(b) (core) | VERIFIED |
| 6 | Rossell (2022) | L-07(b) (supp.) | VERIFIED (one correction: the necessity sentence) |
| 7 | Wainwright (2009), information-theoretic limits | L-07(b) necessity of the rate (core) | VERIFIED |
| 8 | Wainwright (2009), Lasso | L-07(a), population form (supp.) | VERIFIED |
| 9 | Zhang & Huang (2008) | L-05, L-07(a) (core) | VERIFIED |
| 10 | Rudelson & Zhou (2013) | L-04 (core) | VERIFIED (centring is not stated in their definition) |
| 11 | Vershynin (2018), HDP | L-04, the implication (core) | VERIFIED |
| 12 | Shin, Bhattacharya & Johnson (2018) | L-05, L-03 (supp.) | VERIFIED (journal is Statist. Sinica, confirmed) |
| 13 | Bickel, Ritov & Tsybakov (2009) | L-05 (core, same type) | VERIFIED |
| 14 | Meinshausen & Yu (2009) | L-05, L-07(b) (supp.) | VERIFIED (section number corrected; extra conditions noted) |
| 15 | Fan & Lv (2008) | L-06 and Cor 1 comparator (core) | VERIFIED |
| 16 | Johnson & Rossell (2012) | L-02 (core) | VERIFIED (read from a journal-version copy on a course page; provenance below) |
| 17 | Jiang (2007) | L-01 (supp.) | VERIFIED |
| 18 | Fletcher, Rangan & Goyal (2009) | L-07(b) necessity, order only (supp.) | VERIFIED (correction: Theorem 1 does state a constant; $k\to\infty$) |

**Core items by row, status.** L-02: items 1, 3, 16 (all verified). L-04: 10, 11 (both verified). L-05: 9, 13 (both verified). L-06: 15 (verified). L-07(a): 4, 5, 9 (all verified).
L-07(b): 3, 4, 5, 7 (all verified). Cor 1 comparators: 2, 15 (both verified). No item is UNREACHABLE.

**Corrections to `MERGED.md` found (none changes a route; the council should see them).**
1. Item 3: Remark 5 is stated in $\ell_2$ form, $\|\beta_t/\sigma\|_2^2\ge c'\log(n\vee p_n)/n$, not per coefficient
   (§6 table, "Confirm" column, and §4.2 wording). See the observation under item 3 on why it cannot be quoted as a
   per-coefficient beta-min.
2. Item 6: Rossell's sentence on necessity is a one-line attribution to Wainwright (2009) with no constant; the cited
   theorem has an unspecified $C'$ and an average over a random support. Cite Wainwright (item 7) for necessity, not
   Rossell.
3. Item 14: the "converge slowly to zero" sentence is in §2.2.3 (p. 9), not §2.2.2. Corollary 2 also needs
   $s_n=o(t_n^2e_n^{-4})$ and the incoherent-design condition (6) with the constant 18, and $t_n\to\infty$.
4. Item 18: Theorem 1 does state an explicit constant, $(2-\delta)/(\mathsf{MAR}\cdot\mathsf{SNR})$, in its own
   normalisation; it needs $k\to\infty$ (so it does not cover fixed $s_0$). `MERGED.md`'s remark that the constant is
   only a derivation of PN B6 is not right for this theorem.
5. Item 12: the journal is *Statistica Sinica* 28(2), 1053–1078 (PN A3 says JASA; wrong). DOI confirmed.
6. Item 16: an open copy of the journal version exists (UNC course page, below). It is therefore not UNREACHABLE.
7. Items 1–2 (read in the owner's copies, added later the same day): all claims of `MERGED.md` hold. Extras: Condition 3 (p. 955) gives a same-type population floor for L-05; Condition 1 is not nested with A4 (shown in item 1); the supplement's proofs treat $\min_i|eta^*_i|$ as a constant while the statements are silent (item 2).
8. DOIs: all of the DOIs of §6 were checked against arXiv metadata or Crossref and are correct (items 1–18).

## Item 1. Song & Liang (2015), main paper

**Reference.** Song, Q. and Liang, F. (2015). A split-and-merge Bayesian variable selection approach for ultrahigh
dimensional regression. *J. R. Stat. Soc. Ser. B* 77(5), 947–972. doi:10.1111/rssb.12095 (Crossref confirms).
**Source read.** Journal version, owner's copy (OUP download, 26 pages, git-ignored, read only, not copied). Page = journal
page (947–972).

**Setting.** Model (1), p. 947. Quote: "$y=X\beta^*+\varepsilon$ ... $\varepsilon=(\varepsilon_1,\dots,\varepsilon_n)^T\sim N_n(0,\sigma^{*2})$ is Gaussian random error." Density of $(y,x)$, (2), p. 950:
"$f^*(y,x)\,dy\,dx=\frac1{\sqrt{2\pi}\sigma^*}\exp\{-\frac{(y-x^T\beta^*)^2}{2\sigma^{*2}}\}\nu_x(dx)\,dy=\phi(y;x^T\beta^*,\sigma^*)\nu_x(dx)\,dy$", with $P_n\succ n^\theta$ for some $\theta>0$ ("$b_n\succ a_n$ means
$\lim a_n/b_n=0$", p. 950).

**(a) L-01.** Gaussian linear model, Gaussian noise with a scalar $\sigma^*$ (no $n$-subscript in the paper), design with its own law $\nu_x$ (random design; the product form (2) makes the noise independent of the design).
The text read does not use the words "i.i.d." for the observations; the product density (2) and the Hellinger-distance set-up imply it, but it is not stated in so many words.
Strength: **match** (Gaussian linear model with random design); ours also lets $\alpha^*,\sigma_*,P_x$ depend on $n$.

**(b) L-02, (3)–(4), p. 950.** Quote: "One states that most components of $\beta^*$ are very small such that $\lim_{n\to\infty}\sum_{j=1}^{P_n}|\beta^*_j|<\infty$ (3)... The other is stronger but more usual, which requires that
most components of $\beta^*$ are 0 such that $\lim_{n\to\infty}\sum_{j=1}^{P_n}\mathbf 1\{\beta^*_j\ne0\}<\infty$ (4)." And: "Thus, the strict sparsity condition (4) implies that the true model $\mathbf t=\{i:\beta^*_i\ne0,1\le i\le P_n\}$ has a finite model size."
Form and strength: **match**: (4) is a bound on the number of nonzero coefficients that does not grow with $n$ (the limit being finite means the size is bounded from some $n$ on); ours is $s_0\le s$ for all $n$, with $s_0$ free inside $\{1,\dots,s\}$.
Their Theorem 2 (p. 953) and Corollary 1 (p. 954) use (4); Theorem 1 (p. 952) uses (3).

**(c) L-06, (3) with Theorem 1, p. 952.** Theorem 1: "Assume that the data set $D_n$ is drawn from model (1) and all predictors $|x_i|\le1$." The paper says it considers "the simple situation that all predictors have been standardized and uniformly bounded, and the sparsity condition (3) holds."
**(derived)** $|x^T\beta^*|\le\sum_j|\beta^*_j|$, which is bounded by (3), so $\operatorname{Var}(x^T\beta^*)\le(\sup_n\sum_j|\beta^*_j|)^2$, and with the fixed $\sigma^*$ this gives A6 with $\bar\kappa=(\sup_n\sum_j|\beta^*_j|)^2/\sigma^{*2}$.
Strength: **stronger** than A6 (an $\ell_1$ bound, bounded predictors, fixed $\sigma^*$). Theorem 2 relaxes the boundedness to Condition 1 but keeps (4) and the fixed $\sigma^*$.

**(d) L-04, Condition 1, p. 953, and its remark, p. 954.** Quote: "There are some constants $M>0$ and $\delta>0$ such that for any subvector of $x$, $(x_{j_1},\dots,x_{j_r})^T$ with $1\le j_1<\dots<j_r\le P_n$, $r\le\bar r_n$, and $|a_i|\le\delta$ for $i=1,\dots,r$, we have
$E[\exp\{(\sum_{i=1}^ra_ix_{j_i}/r)^2\}]\le\exp(M)$." Remark (p. 954): "Condition 1 imposes a stringent requirement for the distribution of predictors ... If the distribution of a predictor is heavy tailed, then condition 1 fails."
Form: a sub-Gaussian-type bound on linear forms on sets of at most $\bar r_n$ predictors, but at an **absolute** scale (coefficients $a/r$ with $|a_i|\le\delta$) and not relative to the variance of the form; the predictors are not assumed standardised in the condition. Ours is relative: $E\exp(tw^T\zeta)\le\exp\{L^2t^2\operatorname{Var}(w^T\zeta)/2\}$ for all $t$ and all $w$ on at most $c\log n$ predictors.
**(derived)** For standardised $\zeta$ and $w=a/r$, $\operatorname{Var}(w^T\zeta)\le(\sum_i|w_i|)^2\le\delta^2$, and averaging A4 over $t=\sqrt2g$, $g\sim N(0,1)$, gives $E\exp\{(w^T\zeta)^2\}\le(1-2L^2\delta^2)^{-1/2}$ for $2L^2\delta^2<1$. So A4 implies Condition 1 on sets up to $c\log n$ (with $\delta$ small and $M=-\tfrac12\log(1-2L^2\delta^2)$); Condition 1 is stated up to $\bar r_n$ (their $\bar r_n\prec\log^k n$ or $n^q$, p. 954), which is larger than $O(\log n)$ in general. Strength: **different** (not nested): same type (sub-Gaussian-type, bounded-coefficient sparse directions), as `MERGED.md` asks to be stated. The paper also notes Gaussian predictors with unit variance satisfy it, $(1-2\delta^2)^{-1/2}$ (p. 953).

**(e) Extra for L-05 (not in `MERGED.md`): Condition 3 (identifiability), p. 955.** Quote: "A predictor $x_k$ is said to be identifiable among all other predictors, if, for any $1\le j_1,\dots,j_{\bar r_n}\le P_n$ ($j_i\ne k$ for all $i$) and $b_i\in\mathbb R$,
$E[\exp\{-(x_k+\sum_{i=1}^{\bar r_n}b_ix_{j_i})^2\}]\le1-\delta_n$, $\delta_n\succ\epsilon_n^2$." Sufficient form (same page): "if $ch'_1\{\operatorname{var}(\tilde x)\}\succ\bar r_n\epsilon_n^2$ for any choice of $\tilde x$, $x_t$ is identifiable", where $ch'_1$ is the smallest eigenvalue of the covariance matrix of $\tilde x=(x_k,x_{j_1},\dots,x_{j_{\bar r_n}})^T$ (predictors bounded by 1 and centred).
So their selection theorems need a **population** smallest-eigenvalue floor on sets of $\bar r_n+1$ predictors that may tend to 0 but stays above $\bar r_n\epsilon_n^2$ with $n\epsilon_n^2\to\infty$, i.e. above $\bar r_n/n$ up to a factor $\to\infty$ ($\epsilon_n\to0$ is also required, Theorem 2). A5's floor $c_\psi/n$ on correlation matrices of sets of size $c\log n$ is lower than this, so the cited condition is **stronger** than A5 in the floor and larger in the set size; same type (population, vanishing). Theorem 3 (sure screening, p. 956): "If a true predictor $x_t$ ($t\in\mathbf t$) is identifiable, then $P^*\{\pi\{t\in\xi\mid D_n\}<1-\exp(-c_1n\epsilon_n^2)\}<\exp(-c_1n\epsilon_n^2)$."

VERIFIED

## Item 2. Song & Liang (2015), online supplement

**Reference.** Same paper, online supplementary material (20 pages). doi:10.1111/rssb.12095.
**Source read.** Supplement, owner's copy (git-ignored, read only, not copied); page = supplement page (printed page equals PDF page).

**(a) Theorem S, p. 13 (§3.1), with (22)–(23).** Quote: "Theorem S. (Consistency of the MAP model) Let $D_n$ be a dataset generated from model (1) of the main text with a sparse true model $\mathbf t$. Assume condition (12) of the main text and the following eigen-structure conditions hold: For any model $\zeta$ with size
$|\zeta|=\min\{|\mathbf t|+\bar r_n,n\}$, there exist a non-increasing sequence $\{l_n\}$ and a non-decreasing sequence $\{l'_n\}$ such that $nl_n<ch'_1(X_\zeta^TX_\zeta)\le ch_1(X_\zeta^TX_\zeta)<nl'_n$ (22), $\bar r_n\log P_n\prec nl_n$ (23)."
Then, under $nl_n\succ\log l'_n$, $\log\frac{\sqrt{nl_n}}{r_n}\succ\sqrt{\log P_n}$ with $V_\xi^{-1}=I$, or $nl_n\succ l'_n$, $\log\frac{\sqrt n}{r_n}\succ\sqrt{\log P_n}$ with $V_\xi^{-1}=X_\xi^TX_\xi/n$: "$\max_{\mathbf k\ne\mathbf t}\pi(\mathbf k|D_n)/\pi(\mathbf t|D_n)\xrightarrow{p}0$ (24)."
The hypotheses listed contain **no lower bound on the sizes of the nonzero coefficients**. The eigenvalues in (22) are of the **sample** matrix $X_\zeta^TX_\zeta$ on sets of size $|\mathbf t|+\bar r_n$ (up to $n$); $l_n$ is non-increasing and may tend to 0 (Corollary S1 takes $l_n=\log^{k_2}n/\sqrt n$).
**Proof, p. 15.** Quote: "the noncentrality parameter $C=\beta_{\mathbf t}^{*T}X_{\mathbf t}^T(P_{X_u}-P_{X_k})X_{\mathbf t}\beta^*_{\mathbf t}=\beta_{\mathbf t}^{*T}X_{\mathbf t}^T(I-P_{X_k})X_{\mathbf t}\beta^*_{\mathbf t}\ge nl_nc^2$ ... $nl_n$ is the lower bound of the eigenvalues of $X_u^TX_u$, and $c=\min_{i\in\mathbf t}|\beta^*_i|$." Then "$\max_{k\not\supseteq\mathbf t}(R^*_k-R^*_u)/\sigma^2>nl_nc^2(1+o(1))$" using $nl_n\succ\log\bar r_n+\bar r_n\log P_n$.
The factor $c^2$ is carried through as a constant multiplying $nl_n$; the printed $(1+o(1))$ form is valid for a fixed $c>0$. So the proof treats $c=\min_i|\beta^*_i|$ as a **positive constant**, not as a sequence that may vanish; the statement is silent.

**(b) Proof of Theorem 2.3 (= main-text Theorem 3), pp. 5–6.** Quote: "$d^2(f^*,f)\ge\min\{\delta_n,\beta_t^{*2}\delta_n/20\sigma^{*2},1-\sqrt{0.8}\}$. Combining with the facts that $\delta_n\succ\epsilon_n^2$ and $\epsilon_n\to0$, we conclude $d(f^*,f)>\epsilon_n$." Here $\beta_t^{*2}$ multiplies $\delta_n$, and the conclusion that this term exceeds $\epsilon_n^2$ holds for a fixed $\beta^*_t$, not for one that tends to 0; the statement of Theorem 3 (main text, p. 956) has no lower bound on $\beta^*_t$ either.

**(c) (26), p. 15.** Quote: "A feasible condition can be as follows: There exist two sequences $\{l_n\}$ and $\{l'_n\}$ and a constant $C$ such that for any model $|\zeta|=\bar r_n+|\mathbf t|$, $\Pr\{nl_n>ch'_1(X_\zeta^TX_\zeta)\text{ or }ch_1(X_\zeta^TX_\zeta)>nl'_n\}<e^{-nC}$ (26)... Hence, if (22) is replaced by (26), Theorem S still holds." Same page: "It is worth noting that the eigenvalue condition (22) is hardly satisfied, although similar conditions have been used in the literature, see e.g., Johnson and Rossel (2012)."

**(d) Corollary S1, p. 16 (L-03).** Quote: "Consider a linear regression with a sparse true model $\mathbf t$. Assume that $P_n<n^{\kappa\log n}$ for some $\kappa\in(0,1/4)$, and the prior in Section 2.1.1 of the main text is used with $V_\xi^{-1}=X_\xi^TX_\xi/n$ or $X_\xi^TX_\xi/n+\tau I/n$. Let $\bar r_n\prec\log^{k_1}(n)$ or $\bar r_n\prec n^q$, for some $k_1>0$ or $q\le1/2-\sqrt\kappa$, and $l'_n=l_n^{-1}=\sqrt n/\log^{k_2}(n)$ for some $k_2>0$. Then the consistency of the MAP model holds."
So $p$ may exceed any polynomial in $n$ ($n^{\kappa\log n}$); A3 ($p\le n^A$) is a deliberately narrower regime.

**Match for the Cor 1 comparator, as `MERGED.md` claims.** (i) Theorem S states no lower bound on the effects; (ii) its proof and the proof of Theorem 2.3 treat $c=\min_i|\beta^*_i|$ as a constant; (iii) $l_n$ may vanish. So against Song & Liang, A7′(b) (a bound that may tend to 0 like $\sqrt{\log p/n}$) is weaker than what their proofs use, and Cor 1 ($b_{\min}\ge\underline b$ fixed) is the one-to-one statement. One precision: their statements are silent on the size of the effects; "treats it as a constant" is a statement about the proofs.
Eigenvalue conditions (22)–(23) are on the sample matrix on larger sets with a vanishing floor; ours is a fixed population floor on bounded sets ($S_0\cup J$, $|J|\le j_0$): **different** (not nested), as `MERGED.md` says for L-07(a). For L-05, (22) is a sample floor $nl_n$ on sets of $|\mathbf t|+\bar r_n$ that may vanish: same type, set size larger than $O(\log n)$ if $\bar r_n\succ\log n$.

VERIFIED

## Item 3. Narisetty & He (2014)

**Reference.** Narisetty, N. N. and He, X. (2014). Bayesian variable selection with shrinking and diffusing priors.
*Ann. Statist.* 42(2), 789–817. doi:10.1214/14-AOS1207 (arXiv metadata confirms DOI and journal reference).
**Source read.** arXiv:1405.6545v1, https://arxiv.org/pdf/1405.6545v1 (journal-format reprint; article pages 1–29).

**Model of the paper (p. 5).** Fixed design $X$ ($n\times p_n$, columns not scaled by $\sqrt n$), $Y\mid X\sim N(X\beta,\sigma^2I)$,
spike-and-slab with Gaussian slabs $\tau_{0n}^2,\tau_{1n}^2$ and prior inclusion probability $q_n$; $p_n\to\infty$ is assumed
(p. 10), $\log p_n=o(n)$ (Condition 4.1).

**(a) L-02, Condition 4.3, p. 11.** Quote: "$Y|X\sim N(X_t\beta_t+X_{t^c}\beta_{t^c},\sigma^2I)$ where the size of the true model
$|t|$ is fixed. The coefficients corresponding to the inactive covariates can be nonzero but satisfy
$b_0:=\|X_{t^c}\beta_{t^c}\|_2=O(1)$."
Form: same (a fixed bound on the number of active predictors). Strength: **weaker** than ours in one respect (ours lets
$s_0$ move inside $\{1,\dots,s\}$; theirs fixes $|t|$), more general in another (inactive coefficients may be nonzero).
Match for L-02.

**(b) L-07(b) form, Condition 4.4 ("Identifiability"), p. 11.** Quote: "There is $K>1+8/\delta$ such that
$\Delta_n(K)>\gamma_n:=5\sigma^2|t|(1+\delta)\log(\sqrt n\vee p_n)$", with
$\Delta_n(K):=\inf_{\{k:|k|<K|t|,\,k\not\supseteq t\}}\|(I-P_k)X_t\beta_t\|_2^2$.
Form: a lower bound on the signal that a model missing part of $t$ must lose, of size $\sigma^2|t|\log(\sqrt n\vee p_n)$
on the *unnormalised* scale, i.e. $\log(\sqrt n\vee p_n)/n$ per observation: the same two terms as our
$\log p+\tfrac12\log n$ (for $p\ge\sqrt n$ the max is $p_n$; for $p<\sqrt n$ it is $\sqrt n$). Strength: it carries the factor $|t|$
and an explicit constant 5 with $(1+\delta)$, and is a condition on the whole vector through a projection, not a bound on each coefficient. It is
**different** from a per-coefficient bound; it is implied by one under a sparse-eigenvalue floor (Remark 4 as the
paper states it).
**Remark 5, p. 16.** Quote: "If the infimum of $\phi_{\min}(X_t'(I-P_k)X_t/n)$ is uniformly bounded away from zero, then
$\Delta_n(K)\ge w'n\|\beta_t\|_2^2$. Then Condition 4.4 is satisfied if $\|\beta_t/\sigma\|_2^2\ge c'\log(n\vee p_n)/n$."
So Remark 5 is an $\ell_2$ form, not a per-coefficient form.
*Observation (derived; not a claim of the paper; for the council).* Taken literally, the hypothesis of Remark 5 (and the
first inequality of Remark 4) is an infimum over *all* $k\not\supseteq t$ of the smallest eigenvalue of
$X_t'(I-P_k)X_t/n$. If $|t|\ge2$ and $k$ contains some but not all of $t$, this matrix has rank $|t\setminus k|<|t|$, so
its smallest eigenvalue is 0. The sound version uses $X_{t\setminus k}$ and gives $\Delta_n\ge w'n\min_{j\in t}\beta_j^2$,
which is the per-coefficient beta-min. The paper does not state this, so do not cite Remark 5 for it. The citation for
L-07(b) is Condition 4.4 (form and rate), and, if the council wants a per-coefficient reading, a derivation in the
supplement.
**Necessity of a $\log$-scale threshold, p. 10 (extra, not in `MERGED.md`).** With $\tau_{1n}^2$ and $q_n$ fixed, selection
is inconsistent if $p_n$ is much larger than $\sqrt n$; "By using the diffusing prior parameters ... the threshold will be
$(2+\delta)\sigma^2\log p_n/n$ in place of $\sigma^2\log n/n$." This is a heuristic orthogonal-design argument for the
prior, not a theorem on all methods.
Match for the form and the rate of L-07(b) (Condition 4.4); not for the constant (theirs is $5(1+\delta)$ times $|t|$, a different object).

**(c) L-05, Condition 4.5, p. 11.** Quote: "For some $\nu<\delta$, $\kappa<(K-1)\delta/2$, $\lambda_M^n\prec((n\tau_{0n}^2)^{-1}\wedge n\tau_{1n}^2)$ and
$\lambda_m^n(\nu)\succeq\big(\frac{n\vee p_n^{2+2\delta}}{n\tau_{1n}^2}\vee p_n^{-\kappa}\big)$."
Both bounds are on the sample Gram matrix of $X$; $\lambda^n_M$ bounds the largest, $\lambda^n_m(\nu)$ the smallest eigenvalue over
models of size up to $m_n(\nu)$. The paper's own text on p. 16: "The condition is weaker than the assumption that the
maximum and minimum nonzero eigenvalues of the Gram matrix are bounded away from infinity and zero, respectively." And
p. 14: "assume that the maximum and minimum nonzero eigenvalues of models of size $2|t|$ are bounded away from $\infty$ and 0".
So the floor is on the smallest *nonzero* eigenvalue (exact duplicates allowed) and also has an upper bound on the
largest; the floor $p_n^{-\kappa}$ may be below $c_\psi/n$ if $p_n^\kappa>n$ (the sign range of $\kappa$ is not stated
beyond $\kappa<(K-1)\delta/2$; not re-derived). Ours is on the population correlation matrix, of order $1/n$, and
excludes exact duplicates. Strength: **different** (not nested). Consistent with the `MERGED.md` wording and P17 B6.
The definitions of $\lambda^n_m(\nu)$ and $m_n(\nu)$ (notation before p. 11) were not re-read.

**(d) L-04, Lemma 6.1, p. 16.** Quote: "Suppose that the rows of $X_{n\times p_n}$ are independent isotropic sub-Gaussian
random vectors in $\mathbb R^{p_n}$. Then there exists $\nu>0$ such that, with probability greater than $1-\exp(-w'n)$,
$\inf_{|k|\le m_n(\nu)}\phi_{\min}(X_k'X_k/n)>0$."
This is a *conclusion* (a sparse eigenvalue floor on a random design), under the assumption that rows are isotropic
sub-Gaussian vectors, which is **stronger** than A4 (all directions, isotropic). Supports the type of A4 only.

VERIFIED

## Item 4. Yang, Wainwright & Jordan (2016)

**Reference.** Yang, Y., Wainwright, M. J. and Jordan, M. I. (2016). On the computational complexity of high-dimensional
Bayesian variable selection. *Ann. Statist.* 44(6), 2497–2532. doi:10.1214/15-AOS1417 (Crossref confirms).
**Source read.** arXiv:1505.07925v1, https://arxiv.org/pdf/1505.07925v1 (not the journal text; numbering may differ).

**Setting (p. 7).** $Y=X\beta^*+w$, $w\sim N(0,\sigma_0^2I_n)$, columns normalised $\|X_j\|_2^2=n$ (Assumption B), $p\ge n$
assumed, Zellner $g$-prior with $g\asymp p^{2\alpha}$ and a sparsity prior with $p^{-\kappa}$ decay, truncated at $|\gamma|\le s_0$.

**(a) L-06, Assumption A, (7a), p. 7.** Quote: "Full $\beta^*$ condition: $\|\frac1{\sqrt n}X\beta^*\|_2^2\le g\,\sigma_0^2\frac{\log p}{n}$; off-support $S^c$
condition: $\|\frac1{\sqrt n}X_{S^c}\beta^*_{S^c}\|_2^2\le\tilde L\sigma_0^2\frac{\log p}{n}$." And: "it is known [28] that some form of
upper bound on the norm $\|\beta^*\|_2$ in terms of the $g$-hyperparameter is required in order to prove Bayesian model selection
consistency [28]."
Form: an upper bound on the signal energy in noise units, as A6. Strength: the bound **grows** with the hyperparameter
$g\asymp p^{2\alpha}$ (so it is weaker than A6's fixed $\bar\kappa$ as an assumption on $\beta^*$, but the same type); fixed design.
Same-type match for L-06.

**(b) L-07(a), Assumption B, RE($s$), p. 8.** Quote: "Lower restricted eigenvalue (RE($s$)): $\min_{|\gamma|\le s}\lambda_{\min}(\frac1nX_\gamma^TX_\gamma)\ge\nu$", with columns
normalised to $\|X_j\|_2^2=n$. Used in Theorem 1 "with $s=Ks^*$" (p. 9).
Form: a fixed lower bound on the smallest eigenvalue of every set of a fixed multiple of $s^*$ predictors, on the **sample** Gram matrix of
a fixed design, with an all-subsets minimum. Ours is on the population correlation matrix, anchored at $S_0\cup J$ with
$|J|\le j_0$. Strength: **stronger** than the anchored A7′(a) (all subsets of the stated size, no anchoring), which is
what `MERGED.md` says. They also need the sparse projection condition SI($s$) (p. 8) and the prior conditions C, D.

**(c) L-07(b), Theorem 1 with (8), Corollary 1 with (9a), p. 9.** Quote (Theorem 1): "Suppose that Assumption A, Assumption B with $s=Ks^*$,
Assumption C, and Assumption D($s^*$) hold. If the threshold $C_\beta$ satisfies $C_\beta^2\ge c_0(L+\tilde L+\alpha+\kappa)\sigma_0^2\frac{\log p}{n}$ (8),
then we have $\pi_n(\gamma^*\mid Y)\ge1-c_1p^{-1}$ with probability at least $1-c_2p^{-c_3}$." Text after: "We refer to it as the
$\beta_{\min}$-condition in the rest of the paper." Corollary 1(a), high SNR (9a): "$S=\{j\in[p]:\beta^*_j\ne0\}$ and
$\min_{j\in S}|\beta^*_j|^2\ge c_0(\alpha+\kappa+L)\sigma_0^2\frac{\log p}{n}$", then $\pi_n(\gamma^*\mid Y)\ge1-c_1p^{-1}$.
Form and rate: same ($\sqrt{\log p/n}$ times a constant in noise units, per coefficient in (9a)). Strength: their constant $c_0(L+\tilde L+\alpha+\kappa)$
is an unspecified universal constant times parameters of the prior; **no** $\tfrac12\log n$ term (they take $p\ge n$, so
it is absorbed); the threshold is in (6) a parameter $C_\beta$ that defines which coordinates count as influential, with
small coefficients allowed under (7a). Match for form and rate; **different** for the constant, as the `MERGED.md`
statement says.

VERIFIED

## Item 5. Castillo, Schmidt-Hieber & van der Vaart (2015)

**Reference.** Castillo, I., Schmidt-Hieber, J. and van der Vaart, A. (2015). Bayesian linear regression with sparse
priors. *Ann. Statist.* 43(5), 1986–2018. doi:10.1214/15-AOS1334 (arXiv metadata confirms).
**Source read.** arXiv:1403.0735v3, https://arxiv.org/pdf/1403.0735v3 (journal-format reprint).

**Setting (pp. 4, 6).** Fixed design, $Y=X\beta+\varepsilon$ with **known unit** noise variance in the main results (unknown
variance is only commented on, p. 6); $\|X\|:=\max_i\|X_{\cdot,i}\|_2$ (maximal column length, (1.3), p. 4); prior: a Beta
hyperprior on the inclusion probability and a Laplace slab with parameter $\lambda$.

**(a) L-07(a), Definition 2.3, p. 7.** Quote: "The smallest scaled singular value of dimension $s$ is defined as
$\tilde\psi(s):=\inf\{\|X\beta\|_2/(\|X\|\|\beta\|_2):0\ne|S_\beta|\le s\}$ (2.4)." Next sentence: "For recovery we shall impose that these numbers for $s$
equal to (a multiple of) the dimension of the true parameter vector are bounded away from zero." (Definition 2.2 is the $\ell_1$ analogue.)
Form: a floor on the sparse singular values of the fixed design, on sets up to a multiple of the true dimension. Ours:
population, anchored. Strength: **stronger** than the anchored A7′(a) (all sparse vectors up to the size); their floor is allowed to depend on $n$ through
$\tilde\psi(S_0)\ge c_0$ in the statements.

**(b) L-07(b), Theorem 5 and Corollary 1, pp. 13–14.** Quote (Theorem 5): "If $\lambda$ satisfies (2.1), and $\pi_p$ satisfies (2.2), then, for sufficiently large $M$,
$\inf_{\beta^0}E_{\beta^0}\Pi\big(\beta:S_\beta\supset\{i:|\beta^0_i|\ge\frac{M}{\tilde\psi(S_0)^2}\frac{\sqrt{|S_0|\log p}}{\|X\|\phi(S_0)}\}\mid Y\big)\to1$" (and a second display with
$|S_0|\sqrt{\log p}/(\overline\psi(S_0)^2\|X\|\phi(S_0)^2)$). Corollary 1: "...then, for every $c_0>0$,
$\inf_{\beta^0\in\tilde B:\phi(S_0)\ge c_0,\ |S_0|\le s_n,\ \tilde\psi(S_0)\ge c_0}E_{\beta^0}\Pi(\beta:S_\beta=S_{\beta^0}\mid Y)\to1$."
Form: a detection threshold of order $\sqrt{\log p}/\|X\|$ on each coordinate, with **no** lower bound on the other coordinates for the inclusion part
of Theorem 5 (the same structure as our part (a)). With standardised columns, $\|X\|=\sqrt n$ and fixed $s_0$, bounded
compatibility numbers, it is of order $\sqrt{\log p/n}$, as `MERGED.md` says (for column norms of order $\sqrt n$ the
threshold also needs the compatibility number $\phi(S_0)$, defined with a restricted-cone condition, Definition 2.1, p. 7).
Strength: **different** in the constant ($M$ unspecified "sufficiently large"); extra conditions: compatibility $\phi(S_0)\ge c_0$, sparsity $s_n\lambda\sqrt{\log p}/\|X\|\to0$, $s_n\le p^a$, $a<A_4-1$ with $A_4>1$ (Theorem 4 and Corollary 1).
*Remark (prior).* Their hyperprior in the paper's example is Beta$(1,p^u)$ with $u>1$ (p. 6); our prior is Beta$(1,p_{\rm ret})$,
$u=1$. This concerns the method, not the assumptions of the ledger, and is recorded for the Writing department.

VERIFIED

## Item 6. Rossell (2022)

**Reference.** Rossell, D. (2022). Concentration of posterior model probabilities and normalized $L_0$ criteria.
*Bayesian Anal.* 17(2), 565–591. doi:10.1214/21-BA1262 (arXiv metadata confirms DOI).
**Source read.** arXiv:1806.04071v7, https://arxiv.org/pdf/1806.04071v7 (2 Mar 2021).

**L-07(b), (9), p. 11.** Quote: "Under such eigenvalue conditions, if $p(M_k)$ is the Complexity prior then for our C2 to hold it suffices that
$\min_j|\theta^*_j|^2/\phi^*\gg[\log(\tau n)+(1+c)\log p]/n$, (9)". The paragraph before compares: Castillo et al. "essentially required that
$\min_j|\theta^*_j|^2/\phi^*>p_t(\log p)/n$", Yang et al. "$>(c+p_t)(\log p)/n$", Narisetty–He and Yang–Pati "$>(\log p)/n$".
Form: the same two terms as ours, $\log(\tau n)$ (with $\tau=$ the prior dispersion, $\tau n$ for the unit-information prior) and $\log p$, in noise units, per coefficient.
Strength: **different** in the constant: "$\gg$" is a diverging multiple, ours is a fixed $C_\beta$; their $\tau$ is a prior
parameter; the statement is about the C2 condition for their priors.
**Correction (necessity sentence, p. 12).** Quote: "These conditions are mild, e.g. Wainwright [2009] showed that
$\min_j|\theta^*_j|^2/\phi^*>[\log(p/p_t)]/n$ is a necessary condition for any method to consistently select $M_t$." Reference list
(arXiv text): Wainwright, "Information-theoretic limits on sparsity recovery in the high-dimensional and noisy setting",
IEEE TIT 55(12): 5728–5741, 2009 (our item 7). Item 7's theorem is for i.i.d. Gaussian designs, averaged over the support,
with an unspecified constant $C'$ (below). Rossell's sentence drops these three qualifiers; cite item 7 directly, not
Rossell, for necessity.

VERIFIED

## Item 7. Wainwright (2009), information-theoretic limits

**Reference.** Wainwright, M. J. (2009). Information-theoretic limits on sparsity recovery in the high-dimensional and noisy
setting. *IEEE Trans. Inf. Theory* 55(12), 5728–5741. doi:10.1109/TIT.2009.2032816 (Crossref confirms).
**Source read.** arXiv:math/0702301v2, https://arxiv.org/pdf/math/0702301v2.

**L-07(b), necessity of the rate, Theorem 2, p. 4.** Setting (pp. 2–4): $Y_i=x_i^T\beta^*+W_i$, $W_i\sim N(0,\sigma^2)$, $\sigma^2>0$,
$x_i\sim N(0,I_p)$ i.i.d.; the support $S$ is "randomly chosen, uniformly over all $\binom ps$ subspaces of size $s$"; the error
probability $p_{\rm err}$ averages over noise, design and the entries on the support; $\mathcal M(\beta^*):=\min_{i\in S}|\beta^*_i|$.
Quote: "Asymptotically reliable recovery is impossible under the following condition: for some fixed constant $C'>0$:
$n<\big[\frac{C'}{s\,\mathcal M^2(\beta^*)}\big]s\log\frac ps$." (Theorem 1, sufficient: "If $(n-s)\mathcal M^2(\beta^*)\to+\infty$, then ... for some fixed constant
$C>0$, $n>C\max\{s\log(p/s),\frac1{\mathcal M^2}\log(p-s)\}$".)
So the necessary side is $\mathcal M^2\lesssim C'\log(p/s)/n$ with $C'$ unspecified. Form: the order $\sqrt{\log p/n}$ in noise
units, as ours. Strength: **different** from a universal claim (Gaussian ensemble, average over a random support,
unspecified constant); it supports the order only, as `MERGED.md` says.

VERIFIED

## Item 8. Wainwright (2009), Lasso

**Reference.** Wainwright, M. J. (2009). Sharp thresholds for high-dimensional and noisy sparsity recovery using
$\ell_1$-constrained quadratic programming (Lasso). *IEEE Trans. Inf. Theory* 55(5), 2183–2202. doi:10.1109/TIT.2009.2016018
(Crossref confirms).
**Source read.** arXiv:math/0605740v1, https://arxiv.org/pdf/math/0605740v1.

**L-07(a), population form, condition (17), p. 8 (§3.1).** Quote: "Consider a covariance matrix $\Sigma$ with unit diagonal, and with its minimum and
maximum eigenvalues (denoted $\Lambda_{\min}$ and $\Lambda_{\max}$ respectively) bounded as $\Lambda_{\min}(\Sigma_{SS})\ge C_{\min}$ and $\Lambda_{\max}(\Sigma)\le C_{\max}$ (17)
for constants $C_{\min}>0$ and $C_{\max}<+\infty$." Random Gaussian rows $x_k\sim N(0,\Sigma)$, noise $N(0,\sigma^2)$, observation model (19).
Form: a population floor on the support block (this is A7′(a) at $J=\emptyset$, on the correlation matrix because of the unit diagonal).
Strength: **different**: it also assumes the global upper bound $\Lambda_{\max}(\Sigma)\le C_{\max}$ and the incoherence (18),
$\|\Sigma_{S^cS}(\Sigma_{SS})^{-1}\|_\infty\le1-\epsilon$, and $\|(\Sigma_{SS})^{-1}\|_\infty\le D_{\max}$; ours has no upper bound and no incoherence,
but covers $S_0\cup J$ with $|J|\le j_0$.

VERIFIED

## Item 9. Zhang & Huang (2008)

**Reference.** Zhang, C.-H. and Huang, J. (2008). The sparsity and bias of the Lasso selection in high-dimensional
linear regression. *Ann. Statist.* 36(4), 1567–1594. doi:10.1214/07-AOS520 (arXiv metadata confirms).
**Source read.** arXiv:0808.0967v1, https://arxiv.org/pdf/0808.0967v1 (journal-format reprint).

**(a) SRC, (2.13), p. 6.** Quote: "The design matrix $X$ satisfies the sparse Riesz condition (SRC) with rank $q^*$ and spectrum bounds
$0<c_*<c^*<\infty$ if $c_*\le\|X_Av\|^2/(n\|v\|^2)\le c^*$ for all $A$ with $|A|=q^*$ and $v\in\mathbb R^{q^*}$ (2.13)." Sample matrix; two-sided; sets of exactly
$q^*$ columns (so all of size $\le q^*$).
**(b) Remark 5, p. 13.** Quote: "If $\delta=1/3$, then $C\equiv c^*/c_*=2$ and Theorem 1 is applicable for (1.1) if $10q+1\le q^*$ and $\eta_1=0$ in (2.4)."
(This is after Proposition 1, (4.3): $\max_{j<k}|\rho_{jk}|\le\delta/(q^*-1)$ gives $c_*=1-\delta$, $c^*=1+\delta$.)
**(c) Population condition (4.5) and Proposition 2(i), p. 14.** Quote: "The infinite population sequence $\{\xi_j\}$ satisfies the Riesz condition if there exist fixed
$0<\rho_*<\rho^*<\infty$ such that $\rho_*\sum_jb_j^2\le E|\sum_jb_j\xi_j|^2\le\rho^*\sum_jb_j^2$ (4.5) for all constants $b_j$." Proposition 2: "Suppose that the $n$ rows of a random matrix $X_{n\times p}$ are
i.i.d. copies of a subvector $(\xi_{k_1},\dots,\xi_{k_p})$ of a zero-mean random sequence $\{\xi_j\}$ satisfying (4.5). (i) Suppose $\{\xi_k\}$ is a Gaussian
sequence ...", then $P\{\tau_*\rho_*\le c_*(m)\le c^*(m)\le\tau^*\rho^*\}\ge1-2e^{-n\epsilon_4}$.
Form: (4.5) is a two-sided population eigenvalue condition on **all** finite directions; the SRC is the sample analogue on sets of fixed size.
**(derived)** Implication for A5 and A7′(a): with $D=\operatorname{diag}(\operatorname{sd}(\xi_j))$ and $b=e_j$ in (4.5),
$\operatorname{Var}(\xi_j)\le\rho^*$; for a unit vector $u$, $u^T\operatorname{Corr}u=(D^{-1}u)^T\Sigma(D^{-1}u)\ge\rho_*\|D^{-1}u\|^2\ge\rho_*\|u\|^2/\max_j\operatorname{sd}(\xi_j)^2\ge\rho_*/\rho^*$, for
every subset. So $\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge\rho_*/\rho^*$ for every $T$: A5 holds on every window with $c_\psi=\rho_*/\rho^*$ and A7′(a) with $\varphi^2=\rho_*/\rho^*$.
Strength: **stronger** than both (a fixed floor on every set, plus an upper bound), as `MERGED.md` says: evidence from a strictly stronger condition.

VERIFIED

## Item 10. Rudelson & Zhou (2013)

**Reference.** Rudelson, M. and Zhou, S. (2013). Reconstruction from anisotropic random measurements. *IEEE Trans. Inf.
Theory* 59(6), 3434–3447. doi:10.1109/TIT.2013.2243201 (Crossref confirms).
**Source read.** arXiv:1106.1151v1, https://arxiv.org/pdf/1106.1151v1.

**L-04, Definition 1.5 and Theorem 1.6, pp. 5–6.** Quote (Definition 1.5): "Let $Y$ be a random vector in $\mathbb R^p$. 1. $Y$ is called isotropic if for every
$y\in\mathbb R^p$, $E|\langle Y,y\rangle|^2=\|y\|_2^2$. 2. $Y$ is $\psi_2$ with a constant $\alpha$ if for every $y\in\mathbb R^p$,
$\|\langle Y,y\rangle\|_{\psi_2}:=\inf\{t:E\exp(\langle Y,y\rangle^2/t^2)\le2\}\le\alpha\|y\|_2$ (1.13)." Theorem 1.6 (p. 6): "Let $\Psi$ be an $n\times q$ matrix whose rows are independent isotropic $\psi_2$
random vectors in $\mathbb R^q$ with constant $\alpha$", then with $n\ge2000m\alpha^4\delta^{-2}\log(60ep/(m\delta))$ the RE condition passes from $A$ to $(1/\sqrt n)\Psi A$ with probability at least
$1-2\exp(\delta^2n/2000\alpha^4)$; design $X=\Psi A$ (1.10).
Form: sub-Gaussian marginals at the scale of the vector's own norm (here the isotropic standard deviation), in every direction. Strength:
**stronger** than A4, which asks the moment generating inequality only along directions with $O(\log n)$ nonzero entries.
*Centring.* Isotropy here is a second-moment identity and the definition does **not** state that the vector is centred; the
examples listed on p. 6 all are centred. The implication "their condition ⇒ A4" (`MERGED.md` §2.3, with item 11) therefore
needs the rows to be centred, which holds for ours since $\zeta$ is standardised; state it as an extra in the supplement.

VERIFIED

## Item 11. Vershynin (2018), High-Dimensional Probability

**Reference.** Vershynin, R. (2018). *High-Dimensional Probability: An Introduction with Applications in Data Science.*
Cambridge Univ. Press. doi:10.1017/9781108231596 (Crossref confirms the title).
**Source read.** Author's posted First Edition draft dated 20 May 2024, https://www.math.uci.edu/~rvershyn/papers/HDP-book/HDP-1.pdf
(numbering may differ from the 2018 print edition, not checked). Page of the PDF 32 = book page 24.

**Proposition 2.5.2 (Sub-gaussian properties).** Quote: "(iv) There exists $K_4>0$ such that the MGF of $X^2$ is bounded at some point, namely
$E\exp(X^2/K_4^2)\le2$. Moreover, if $EX=0$ then properties i–iv are also equivalent to the following one. (v) There exists $K_5>0$ such that the MGF of $X$ satisfies
$E\exp(\lambda X)\le\exp(K_5^2\lambda^2)$ for all $\lambda\in\mathbb R$." The parameters $K_i$ "differ from each other by at most an absolute constant factor". Restated in terms of the
$\psi_2$ norm (PDF p. 35, book p. 27): "if $EX=0$ then $E\exp(\lambda X)\le\exp(C^2\lambda^2\|X\|_{\psi_2}^2)$ for all $\lambda\in\mathbb R$."
Strength: the constant is absolute. **(derived)** For centred isotropic $u$ with $\|\langle u,y\rangle\|_{\psi_2}\le\alpha\|y\|_2$ and
$X=w^\top Bu$: $\operatorname{Var}(X)=\|B^\top w\|^2$ and $\|X\|_{\psi_2}\le\alpha\|B^\top w\|=\alpha\sqrt{\operatorname{Var}X}$, so
$Ee^{tX}\le\exp(C^2\alpha^2t^2\operatorname{Var}X)=\exp\{L^2t^2\operatorname{Var}X/2\}$ with $L^2=2C^2\alpha^2$ (take $L=\max\{1,\sqrt2C\alpha\}$). This matches the
claim of `MERGED.md` (constant $L=\max\{1,C\alpha\}$ with a different absolute $C$).

VERIFIED

## Item 12. Shin, Bhattacharya & Johnson (2018)

**Reference.** Shin, M., Bhattacharya, A. and Johnson, V. E. (2018). Scalable Bayesian variable selection using nonlocal prior
densities in ultrahigh-dimensional settings. *Statist. Sinica* 28(2), 1053–1078. doi:10.5705/ss.202016.0167 (Crossref
confirms the title, DOI and journal; web search shows an open PMC author manuscript PMC5891168).
**Source read.** arXiv:1507.07106v4 (18 Jan 2017), https://arxiv.org/pdf/1507.07106v4. **Correction:** the journal is *Statistica Sinica*, not JASA
(PN A3 is wrong).

**L-05, Assumptions 2–5 and the comment after them, p. 14.** Quote: "Assumption 4. $\min_{k:|k|\le q_n}\nu_{k*}\succ\tau_{n,p}/n$", with (8)
$\nu_{k*}=\min_{1\le j\le\min(n,|k|)}\nu_j(X_k^TX_k/n)$ (smallest **nonzero** eigenvalue), Assumption 2 "$\log p\prec\tau_{n,p}\prec n$", Assumption 3
"$|k|\le q_n$, where $q_n\prec\tau_{n,p}/\log p$"; "$a_n\succ b_n$ indicates $b_n=o(a_n)$". Comment: "we replace that by Assumption 4, where the minimum of the minimum eigenvalue of
$(X_k^TX_k)/n$ over all submodels $k$ with $|k|\le q_n$ is allowed to decrease with increasing $n$ and $p$." And: "Our theoretical results continue to hold when
$p$ grows polynomially in $n$, i.e., at the rate $O(n^\gamma)$ for some $\gamma>1$."
Form: a sample sparse-eigenvalue floor that may decrease, on all sets of size at most $q_n\prec\tau_{n,p}/\log p$ (larger than $O(\log n)$ in general). Strength:
their floor is $\succ\tau_{n,p}/n\succ\log p/n$, above our $c_\psi/n$; the sample smallest *nonzero* eigenvalue allows exact duplicates (A5 does not);
no beta-min is assumed (Theorem 1 is on strong consistency of the posterior of the true model under Assumptions 1–5; a known-$\sigma^2$ result, then unknown $\sigma^2$).
Strength overall: **different** (not nested); the same type as A5, as `MERGED.md` says. L-03 (supp.): the polynomial-$p$ remark is verified as quoted.

VERIFIED

## Item 13. Bickel, Ritov & Tsybakov (2009)

**Reference.** Bickel, P. J., Ritov, Y. and Tsybakov, A. B. (2009). Simultaneous analysis of Lasso and Dantzig selector.
*Ann. Statist.* 37(4), 1705–1732. doi:10.1214/08-AOS620 (arXiv metadata confirms).
**Source read.** arXiv:0801.1095v3, https://arxiv.org/pdf/0801.1095v3.

**L-05, Assumption 2 and the next paragraph, pp. 8–9.** Quote: "Assumption 2: Assume $m\phi_{\min}(s+m)>c_0^2s\phi_{\max}(m)$ for some integers $s,m$ such that $1\le s\le M/2$, $m\ge s$, and $s+m\le M$, and a constant $c_0>0$."
Next page: "Assumption 2 can be viewed as a weakening of the condition on $\phi_{\min}$ in [18]. Indeed, taking $s+m=s\log n$ ... and assuming that $\phi_{\max}(\cdot)$ is uniformly bounded by a
constant we get that Assumption 2 is equivalent to $\phi_{\min}(s\log n)>c/\log n$ where $c>0$ is a constant."
The restricted eigenvalues are sample quantities, $\phi_{\min}(u)=\min_{1\le\mathcal M(x)\le u}x^T\Psi_nx/|x|_2^2$ with $\Psi_n$ the empirical Gram matrix (p. 8).
Form: a floor on the smallest eigenvalue of sets of size $s\log n$ that may decrease like $1/\log n$. Strength: needs $\phi_{\max}$ bounded; the floor $c/\log n$ is above our $c_\psi/n$ (so ours is
**weaker** as a floor), on sets of size $s\log n$ (ours: $c\log n$ for every fixed $c$, comparable). Match in type.

VERIFIED

## Item 14. Meinshausen & Yu (2009)

**Reference.** Meinshausen, N. and Yu, B. (2009). Lasso-type recovery of sparse representations for high-dimensional data.
*Ann. Statist.* 37(1), 246–270. doi:10.1214/07-AOS582 (arXiv metadata confirms).
**Source read.** arXiv:0806.0145v2, https://arxiv.org/pdf/0806.0145v2 (journal-format reprint).

**L-05, "converge slowly to zero", §2.2.3, p. 9.** Quote: "The condition of incoherent design is weaker than the [UUP], as the eigenvalue can be bounded below by an arbitrarily small constant ... Sparse eigenvalues can
even converge slowly to zero in our setting." Definition 4 (incoherent designs), (6), p. 8: "there exists a positive sequence $e_n$, the so-called sparsity multiplier sequence, such that
$\liminf_n\frac{e_n\phi_{\min}(e_n^2s_n)}{\phi_{\max}(s_n+\min\{p_n,n\})}\ge18$." Examples on p. 9: $\phi_{\min}\{s_n(\log n)^2\}\gg\frac1{\log n}\phi_{\max}(s_n+\min\{p_n,n\})$, or $\phi_{\min}(n^\alpha s_n)\gg n^{-\alpha/2}\phi_{\max}$.
**Correction.** `MERGED.md` locates the sentence in §2.2.2; it is in §2.2.3 (p. 9).
**L-07(b), Corollary 2, p. 12.** Quote: "Assume the incoherent design assumption (6) holds and the sparsity of $\beta$ fulfills $s_n=o(t_n^2e_n^{-4})$ for $n\to\infty$. Assume furthermore
$\min_{k:\beta_k\ne0}|\beta_k|\gg\sigma t_n\sqrt{\log p_n/n}$, $n\to\infty$. Under a choice $\lambda\propto\sigma e_n\sqrt{n\log p_n}$, the hard-thresholded Lasso estimator ... is then sign-consistent." (Definition 5: threshold $\sigma t_n\sqrt{\log p_n/n}$, "$t_n$ can be chosen freely".)
Form: per-coefficient, noise units, order $\sqrt{\log p_n/n}$. Strength: the multiplier $t_n$ must diverge with $s_n=o(t_n^2e_n^{-4})$ (so, for fixed $s$, any slowly diverging $t_n$ works) and the design must be incoherent (a sample sparse-eigenvalue
condition with the constant 18): **stronger** in the rate by a diverging factor than a fixed $C_\beta$; match in the order.

VERIFIED

## Item 15. Fan & Lv (2008)

**Reference.** Fan, J. and Lv, J. (2008). Sure independence screening for ultrahigh dimensional feature space. *J. R. Stat.
Soc. Ser. B* 70(5), 849–911. doi:10.1111/j.1467-9868.2008.00674.x (Crossref confirms).
**Source read.** arXiv:math/0612857v2, https://arxiv.org/pdf/math/0612857v2.

**Predictor convention, p. 24.** Quote: "For simplicity, all the predictors $X_1,\dots,X_p$ are assumed to be standardized to have mean 0 and standard deviation 1."
**Conditions 2 and 3, p. 25.** Quote: "Condition 2. $z$ has a spherically symmetric distribution and Property C. Also, $\varepsilon\sim N(0,\sigma^2)$ for some $\sigma>0$. Condition 3. $\operatorname{var}(Y)=O(1)$ and for some
$\kappa\ge0$ and $c_2,c_3>0$, $\min_{i\in\mathcal M_*}|\beta_i|\ge c_2/n^\kappa$ and $\min_{i\in\mathcal M_*}|\operatorname{cov}(\beta_i^{-1}Y,X_i)|\ge c_3$." (Condition 1: $p>n$ and $\log p=O(n^\xi)$, $\xi\in(0,1-2\kappa)$; Condition 4: $\lambda_{\max}(\Sigma)\le c_4n^\tau$.)
**Use of the energy bound, p. 30.** "By Condition 3, $\|\Sigma^{1/2}\beta\|^2=\beta^T\Sigma\beta\le\operatorname{var}(Y)=O(1)$" ((22)).
(a) L-06. Here $\sigma$ is a fixed positive constant ("for some $\sigma>0$", no $n$-dependence), predictors have unit variance, so
$\operatorname{var}(Y)=\operatorname{Var}(x^\top\beta)+\sigma^2=O(1)$ gives $\operatorname{Var}(x^\top\beta)\le C\le(C/\sigma^2)\sigma^2$: A6 with $\bar\kappa=C/\sigma^2$ (derived, as
`MERGED.md` says). Strength: **match** after rescaling; A6 is the scale-free form and is *weaker* only in letting $\sigma_*$ vary with $n$. Their Condition 3 also restricts marginal correlations
($|\operatorname{cov}(\beta_i^{-1}Y,X_i)|\ge c_3$) and Property C, spherical symmetry, $p>n$, $\lambda_{\max}$: not ours, not used.
(b) Cor 1 comparator. $\kappa=0$ gives $\min_{i\in\mathcal M_*}|\beta_i|\ge c_2$, with unit-variance predictors and fixed $\sigma$, i.e. a fixed standardised lower bound as in Cor 1 ($b_{\min}\ge\underline b$ with $\sigma_*$ fixed).
Strength: same form; their Condition 3 allows the decay $c_2n^{-\kappa}$ for $\kappa>0$ (weaker than Cor 1) and needs the extra marginal-correlation clause.

VERIFIED

## Item 16. Johnson & Rossell (2012)

**Reference.** Johnson, V. E. and Rossell, D. (2012). Bayesian model selection in high-dimensional settings. *J. Amer.
Statist. Assoc.* 107(498), 649–660. doi:10.1080/01621459.2012.682536 (Crossref confirms; the cover page of the copy gives the same DOI).
**Source read.** The publisher's journal version (Taylor & Francis PDF, 10 pages), as posted at
https://hannig.cloudapps.unc.edu/STOR757Bayes/handouts/JohnsonRussell2012.pdf (a course handout; its header says it was downloaded through a university library;
the journal page numbers 649–660 are used). Open author manuscript also exists (PMC3867525, NIHMS; could not be fetched from this machine, not used). **Provenance caveat for the owner:** the copy is a
third-party posting of the publisher PDF, not a publisher open-access version. The reading is of the printed journal text; the supplement (proofs) was not read.

**L-02, §2 (p. 651).** Quote: "We let $t$ denote the true model with $t=|t|$. The dimension of the true model is regarded as fixed." Setting (p. 651): $Y_n\sim N(X_n\beta,\sigma^2I_n)$ and $p<n$.
**Theorem 1 (p. 651).** Quote: "Suppose there exists $\epsilon>0$ such that $p(t)/p(k)>\epsilon$ for all $k\in\mathcal J$. Assume further that $p\le n$ and that there exist $M$, $c$ and $N$ such that $\lambda_1(X_n'X_n)<nM$
and $\lambda_p(X_n'X_n)>nc$ for all $n>N$, and that $\lambda_1(A_k)<a_1$ and $\lambda_k(A_k)>a_2$ for all $k\in\mathcal J$. If the prior density on the regression vector $\beta_k$ under each model is specified by Equation (2) and $r\ge2$, then $p(t\mid y_n)\to1$ in probability."
Form: a fixed size of the true model, as A2. Strength: ours is **weaker** in letting $s_0$ move inside $\{1,\dots,s\}$ (theirs fixes $t$) and in the regime ($p\le n^A$ against $p\le n$); the paper's fixedness of $\beta^0$ is implicit
("Ignoring dependence on $n$, ..."; $\Delta=2\max_i|\beta^0_{t_i}|$, $\delta=0.5\min_i|\beta^0_{t_i}|$ are defined without $n$), not stated as an assumption in the theorem. Their eigenvalue condition on all of $X_n'X_n$ is a different object (stronger than A5/A7′(a)).

VERIFIED

## Item 17. Jiang (2007)

**Reference.** Jiang, W. (2007). Bayesian variable selection for high dimensional generalized linear models: convergence
rates of the fitted densities. *Ann. Statist.* 35(4), 1487–1511. doi:10.1214/009053607000000019 (arXiv metadata confirms).
**Source read.** arXiv:0710.3458v1, https://arxiv.org/pdf/0710.3458v1 (journal-format reprint).

**L-01, set-up, p. 6.** Quote: "The data for $n$ subjects are assumed to be independent and identically distributed (i.i.d.) based on $p^*\nu_x(dx)\nu_y(dy)$. Therefore, showing the subject index $i$, the data set is of the form
$D^n=(x_1^{(i)},\dots,x_{K_n}^{(i)},y^{(i)})_{i=1}^n$." The model is generalised linear (density $f(y,x_\gamma^T\beta_\gamma)$), with i.i.d. random design pairs.
Form: i.i.d. pairs with a random design: the same data structure as A1. Strength: **different** model class (GLM, rates of fitted densities, no Gaussian-noise statement); supports "i.i.d. pairs, random design" only, as `MERGED.md` says.

VERIFIED

## Item 18. Fletcher, Rangan & Goyal (2009)

**Reference.** Fletcher, A. K., Rangan, S. and Goyal, V. K. (2009). Necessary and sufficient conditions for sparsity pattern
recovery. *IEEE Trans. Inf. Theory* 55(12), 5758–5772. doi:10.1109/TIT.2009.2032726 (arXiv metadata confirms).
**Source read.** arXiv:0804.1839v1, https://arxiv.org/pdf/0804.1839v1.

**L-07(b), necessity, order only, Theorem 1, p. 4.** Setting (p. 3): $y=Ax+d$, $A\in\mathbb R^{m\times n}$ with i.i.d. $N(0,1/m)$ entries, $d$ i.i.d. unit-variance Gaussian noise,
$k$-sparse $x$; $\mathsf{MAR}\cdot\mathsf{SNR}=\frac km\min_{j\in I_{\rm true}}|x_j|^2$ (p. 4). Quote: "Theorem 1: Let $k=k(n)$ and $m=m(n)$ vary with $n$ such that $\lim_{n\to\infty}k(n)=\infty$ and
$m(n)<\frac{2-\delta}{\mathsf{MAR}\cdot\mathsf{SNR}}k\log(n-k)+k-1$ (6) for some $\delta>0$. Then even the ML estimator asymptotically cannot detect the sparsity pattern, i.e., $\lim_{n\to\infty}\Pr(\hat I_{\rm ML}=I_{\rm true})=0$."
**Correction.** `MERGED.md` says the explicit-constant reading is a derivation of PN B6, not a statement of the paper: Theorem 1 does state the constant $(2-\delta)$, in this normalisation.
**(derived)** In our units ($\beta=x/\sqrt m$, noise $\sigma=1$): $\mathsf{MAR}\cdot\mathsf{SNR}=k\min_j\beta_j^2$, so (6) says $\min_j\beta_j^2<(2-\delta)\log(n-k)/(m-k+1)$ makes ML recovery fail, i.e. a necessary
multiplier $\sqrt{2-\delta}$ on $\sqrt{\log p/n}$ (consistent with the $\sqrt2$ of §1.4, note 4). Strength: **different**: Gaussian ensemble, ML decoder, **$k\to\infty$** (does not cover a fixed $s_0$), unit noise; it supports the order and a $\sqrt2$ side, not a universal claim.

VERIFIED
