# Corollary 3, phase 1, round 1: citation verification (CITE_VERIFY)

Verifier: Sonnet 5.5, effort high, 2026-12-06. Protocol: `Docs/HQ/THEORY_PROTOCOL.md`, credibility rule 1 (Literature).
Input: `round1/MERGED.md` §2.3 and §5 (11 items), assumptions L-08 and L-09 (same file §2.2).
Not a prover. Every source marked VERIFIED below was opened and read by the verifier itself, for THIS use; formulas were
checked against a page image where the text extraction lost symbols (Buja p. 15, Bühlmann–van de Geer p. 3, Cramér pp. 406, 412–413).
No Haiku helper was used. No PDF or scan is stored in the repo (working copies in the session scratchpad only; the owner's
library copy of Song–Liang was read, not copied). Nothing was committed.

**Conventions.**
- *Page* = page of the version named under "Source read" (for arXiv versions, the arXiv page; for the journal
  versions, the journal page).
- *Strength*, from the point of view of our condition: **match** = same form and strength; **weaker** = the cited
  condition is implied by ours (ours is stronger); **stronger** = the cited condition implies ours (the paper assumes
  more); **different** = not nested or a different object.
- Quotes are as printed, at most three sentences; "(restated)" = formula transcribed from a page image, not copied text.
- "(derived)" = a one-line argument by the verifier, for the council to check; not a claim of the paper.
- Each item ends with exactly one of VERIFIED / NOT VERIFIED: reason / UNREACHABLE. Where an item serves two rows
  with different outcomes, both are said in that one closing line.
- DOI check = Crossref record fetched 2026-12-06: title, journal, volume, issue, pages, authors compared. All 11 DOIs
  of `MERGED.md` §5 resolve to the intended paper (details per item).

## Summary table

| # | Item | Row it supports | Source read | Verdict |
|---|---|---|---|---|
| 1 | White (1980), IER 21(1) | L-08(a), L-08(b) (core) | none (JSTOR only) | UNREACHABLE |
| 2 | White (1980), Econometrica 48(4) | L-08(b) (supp.) | none (JSTOR only) | UNREACHABLE |
| 3 | Buja et al. (2019), Statist. Sci. | L-08(a), L-08(b) (core) | arXiv:1404.1578v4 | VERIFIED for L-08(a). NOT VERIFIED for L-08(b) as a stated moment condition (the CLT is stated, the moment condition is left implicit) |
| 4 | Bühlmann–van de Geer (2015), EJS | L-08(a) (core); L-09 (core, "where it holds") | arXiv:1503.06426v1 | VERIFIED for L-08(a) and for L-08(b)'s object. NOT VERIFIED as support that A9′ holds for Gaussian designs (it supports the opposite direction: limits of A9′) |
| 5 | White (1982), Econometrica 50(1) | L-08 (supp.) | none (JSTOR only) | UNREACHABLE |
| 6 | Song–Liang (2015), JRSS B | L-08 (stronger condition); L-09 (same model) | owner's journal copy | VERIFIED (cited condition is stronger in the response law; weaker in the design; see item) |
| 7 | Wainwright (2009), Lasso, IEEE TIT 55(5) | L-09 (core, "where it holds") | arXiv:math/0605740v1 | VERIFIED (model only; "every subset satisfies A9′" is derived, not quoted) |
| 8 | Zhang–Huang (2008), Ann. Statist. | L-09 (optional) | arXiv:0808.0967v1 | VERIFIED (Gaussian covariate sequence; supports the covariate part only) |
| 9 | Cramér (1936), Math. Z. 41 | L-09 (the [LS] remark) (core) | journal scan, GDZ (Göttingen), open | VERIFIED |
| 10 | Grünwald–van Ommen (2017), Bayesian Anal. | L-09 (analogy only) | arXiv:1412.3730v3 (not the BA text) | VERIFIED as related work (empirical inconsistency; no theorem) |
| 11 | Kleijn–van der Vaart (2012), EJS 6 | note 5 only | journal final version (UvA DARE) | VERIFIED |

**Core items by row.** L-08(a): 1 (UNREACHABLE), 3 (verified), 4 (verified); L-08(a) is covered by two readable sources.
L-08(b): 1 (UNREACHABLE), 3 (partly), 4 (the object; extra to `MERGED.md`'s list); the explicit moment condition
$E(x_j^2\varepsilon^2_{\mathcal C})<\infty$ is **not stated** in any source that could be read. L-09: 4 (does not support A9′),
7 (verified), 9 (verified). The Fundamental route of `MERGED.md` for L-09 is unaffected; the Literature leg for "where it
holds" rests on item 7 (and 8) only.

**UNREACHABLE (owner to fetch):** items 1, 2, 5 (full references and DOIs at the end of this file).

**Findings the council should see.**
1. *L-09, item 4 (Bühlmann–van de Geer) is not a support for A9′.* Their Proposition 3 (Gaussian design) concerns the
   support of the projection ($S_0\subseteq S_{f^0}$), for a general nonlinear $f^0$, and on p. 3 they state that the
   projection error is uncorrelated with, but in general not mean-independent of, the design. For a Gaussian design and
   nonlinear $f^0$, A9′ fails. `MERGED.md` §2.3 lists item 4 under "where it holds" (Gaussian case of the projection); the
   verified content supports only the limit sentence ("A9′ is strong"). Suggested wording: move item 4 to the "known
   limits" line for L-09.
2. *L-08(b), moment condition.* Buja et al. state the CLT with sandwich variance $E[XX^\top]^{-1}E[\delta^2XX^\top]E[XX^\top]^{-1}$
   but say that results are "stated without regularity conditions" (p. 4); Bühlmann–van de Geer (A6)–(A7) state a moment
   condition on $\varepsilon^{(0)}Z_j^0$, not on $x_j\varepsilon$. So A8(b) is the natural condition for the sandwich CLT, and the
   sources agree on the object, but none states $E(x_j^2\varepsilon^2)<\infty$ in these words. White (1980, items 1–2) is the
   expected place and is unreachable.
3. *L-08(a), Song–Liang* assume model (1) (Gaussian linear full model) and a second-moment condition on the candidates;
   their Theorem 4 needs no nonsingular covariance (only Corollary 2 needs no exact multicollinearity). Their cited
   condition is therefore **weaker in the design, stronger in the response law**, not simply "stronger".
4. Item 10: the arXiv text read is the first (2014) version, which the authors say differs from the BA 2017 article; the
   claim used (empirical inconsistency under heteroskedastic misspecification) is in the version read, not checked in the
   BA text.

---

## Item 1. White (1980), International Economic Review 21(1), 149–170

**Reference.** White, H. (1980). Using least squares to approximate unknown regression functions. *International Economic
Review* 21(1), 149–170. doi:10.2307/2526245.
**DOI check.** Crossref: "Using Least Squares to Approximate Unknown Regression Functions", *International Economic Review* 21(1),
first page 149, author White, issued 1980-02. OK (bibliographic match; end page 170 from `MERGED.md` and Buja et al.'s
reference list, not confirmed by Crossref).
**Source read.** None. JSTOR only; no open copy found (web search of 2026-12-06 returns only publisher, JSTOR, EconBiz
and aggregator records; the EconBiz record has no file link; no author repository copy found).
**Secondary attribution only** (not a verification): Buja et al. list it as "White (1980a)" in their references (arXiv v4 list,
entry [56]), and attribute "the sandwich estimator ... in its original form" to White (1980a) (p. 16, §8.1; the reference list
gives the other 1980 White paper, the Econometrica article, as 1980b). That attributes the idea; it does not confirm
assumption or theorem numbers. `MERGED.md`'s statement of "Assumptions 1–3" etc. is therefore **not checked**.
**Full reference for the owner.** Halbert White (1980), "Using Least Squares to Approximate Unknown Regression Functions",
*International Economic Review* 21(1), 149–170. DOI 10.2307/2526245. Needed: the assumptions on the sampling (i.i.d.
pairs) and moments (second moments; nonsingular second-moment matrix of the regressors) under which least squares is
consistent for the best linear approximation (L-08(a)), and the moment condition for asymptotic normality
(finite second moments of regressor-times-residual products) (L-08(b)); theorem and assumption numbers to be located.
**UNREACHABLE**

## Item 2. White (1980), Econometrica 48(4), 817–838

**Reference.** White, H. (1980). A heteroskedasticity-consistent covariance matrix estimator and a direct test for
heteroskedasticity. *Econometrica* 48(4), 817–838. doi:10.2307/1912934.
**DOI check.** Crossref: same title, *Econometrica* 48(4), first page 817, author White, issued 1980-05. OK.
**Source read.** None. JSTOR / Econometric Society only (paywalled); no open copy found. The earlier B1 record
(`dept/theory-b1`, `phase1/round1/CITE_VERIFY.md`, item 6) was also UNREACHABLE; nothing has changed.
**Secondary attribution only.** Buja et al. list it as White (1980b) (reference [57], p. 32 of arXiv v4); Bühlmann–van de Geer (B1 record) attribute the sandwich formula to it. Neither confirms the assumptions.
**Full reference for the owner.** Halbert White (1980), "A Heteroskedasticity-Consistent Covariance Matrix Estimator and a
Direct Test for Heteroskedasticity", *Econometrica* 48(4), 817–838. DOI 10.2307/1912934. Needed: Assumptions 2 and 3(a)
(moment conditions) and the asymptotic-normality lemma, to compare with A8(b); note that the paper assumes a linear
mean, so it is "same type, not nested" with A8(b) in any case (`MERGED.md`).
**UNREACHABLE**

## Item 3. Buja, Brown, Berk, George, Pitkin, Traskin, Zhang, Zhao (2019), Statistical Science 34(4), 523–544

**Reference.** Buja, A., Brown, L., Berk, R., George, E., Pitkin, E., Traskin, M., Zhang, K., Zhao, L. (2019). Models as
approximations I: consequences illustrated with linear regression. *Statist. Sci.* 34(4), 523–544. doi:10.1214/18-STS693.
**DOI check.** Crossref: "Models as Approximations I: Consequences Illustrated with Linear Regression", *Statistical Science*
34(4), 523–544, eight authors as above, issued 2019-11. OK.
**Source read.** arXiv:1404.1578v4 (6 Jul 2019, "Submitted to Statistical Science", 43 pages including appendices),
https://arxiv.org/pdf/1404.1578v4. Pages and section numbers are of this version; the published article is shorter, so
its numbering may differ. (Same version as in the B1 record, item 5; the passages below were re-read for L-08.)

**(a) L-08(a): the population target and its conditions.**
- p. 6, §3.1. Quote: "All variables will be assumed to be square integrable. Required is also that $E[\vec X\vec X']$ is
  full-rank, but permitted are nonlinear degeneracies among regressors as when they are functions of underlying independent
  variables such as in polynomial or B-spline regression or product interactions." Here $\vec X=(1,X_1,\dots,X_p)'$ includes the
  intercept, and "No working model for $P$ will be assumed" (same page).
- p. 6, §3.2, eq. (4) (restated): $\beta(P)=\operatorname{argmin}_{\tilde\beta}E[(Y-\tilde\beta'\vec X)^2]=E[\vec X\vec X']^{-1}E[\vec XY]$,
  with the "true response surface" $\mu(\vec X)=E[Y\mid\vec X]$ "not assumed to be linear in $\vec X$".
- p. 11 (§5, start): "We turn to estimation from iid data"; $(Y_i,\vec X_i')$, $i=1,\dots,N$ are i.i.d. from $P_{Y,\vec X}$, and
  footnote 8 notes that i.i.d. is "too limiting" in econometrics (time series) but is what they assume.
**Form: match.** Target = least-squares projection of $y$ on $(1,x_{\mathcal C})$, not assumed linear, i.i.d. pairs, finite second
moments, full-rank second-moment matrix. **(derived)** $E[\vec X\vec X']$ full rank is equivalent to $\operatorname{Var}(x)$ nonsingular
(Schur complement with the intercept), which is A8(a)'s "$\operatorname{Var}(x_{\mathcal C})$ nonsingular".
**Strength: match** for the conditions of L-08(a) (finite second moments, nonsingular regressor covariance; the paper does
not discuss $\sigma^2_{\mathcal C}>0$, which is part of A8(a) as "not exactly linear" and is not needed for the target). The paper
is stated "without regularity conditions" (p. 4) and is expository: it motivates the target, it does not prove a
consistency theorem under these conditions.

**(b) L-08(b): the score variance.**
- p. 15, §7, Proposition 7 with (16)–(18) (restated from the page image): $\sqrt N(\hat\beta-\beta)\xrightarrow{D}N\big(0,E[\vec X\vec X']^{-1}E[m^2(\vec X)\vec X\vec X']E[\vec X\vec X']^{-1}\big)$, and, by (17), $E[m^2\vec X\vec X']=E[\delta^2\vec X\vec X']$ with $\delta=Y-\beta'\vec X$ the population residual;
  "$AV[P;\beta]\triangleq E[\vec X\vec X']^{-1}E[\delta^2\vec X\vec X']E[\vec X\vec X']^{-1}$" (18). The text before: "Random-X CLTs for OLS are standard".
- p. 20 (§11.1, Corollary 11.1) and p. 21 (Definition 11.2): coefficient-wise, $AV_{\rm lean}[j;m^2]=E[m^2(\vec X)X_{j\bullet}^2]/E[X_{j\bullet}^2]^2$, where $X_{j\bullet}$ is the regressor adjusted for the others.
- p. 3: "it may rely on no more than the assumption that the rows $(y_i,x_i)$ of the data matrix $(y,X)$ are iid samples from a joint multivariate distribution subject to some technical conditions." p. 4: "Many results are elementary, not new, and stated without regularity conditions."
**Form: match for the object** (the variance of the least-squares score, $E[\delta^2\vec X\vec X']$, enters the CLT at the $\sqrt N$ scale; this is exactly why A8(b) is used in (I-b)). **Strength: weaker as a citation**: the paper does not state the moment condition $E(x_j^2\varepsilon^2_{\mathcal C})<\infty$; it takes the CLT as standard and leaves the "technical conditions" unstated. Finite $E[\delta^2\vec X\vec X']$ is implicit in the formula. Note $X_{j\bullet}$ (adjusted) is not $x_j$; finiteness of $E[\delta^2X_{j\bullet}^2]$ follows from finiteness of $E[\delta^2\|x\|^2]$, which is the vector form of A8(b) (derived).
**Not used for L-08:** RAV (Definition 11.4, Lemma 11.4, pp. 22) was used by B1 for another row.

**VERIFIED** for L-08(a). **NOT VERIFIED** for L-08(b) as a *stated* moment condition (only the CLT with the sandwich covariance is stated; the regularity conditions are explicitly left out).

## Item 4. Bühlmann and van de Geer (2015), Electronic Journal of Statistics 9(1), 1449–1473

**Reference.** Bühlmann, P. and van de Geer, S. (2015). High-dimensional inference in misspecified linear models. *Electron. J.
Stat.* 9(1), 1449–1473. doi:10.1214/15-EJS1041.
**DOI check.** Crossref: "High-dimensional inference in misspecified linear models", *Electronic Journal of Statistics* 9(1), 1449–1473,
Bühlmann, van de Geer, issued 2015. OK.
**Source read.** arXiv:1503.06426v1 (22 Mar 2015), https://arxiv.org/pdf/1503.06426v1; page numbers are this version's, and pp. 3, 5 were checked on page images. The EJS numbering may differ. (Same version as the B1 records; the passages below were re-read for L-08 and L-09.)

**(a) L-08(a), §3, (5)–(6), p. 3.** Quote: "$Y^{(0)}=f^0(X^{(0)})+\xi^{(0)}$, where $\xi^{(0)}$ is independent of $X^{(0)}$ with $E[\xi^{(0)}]=0$. For simplicity, we assume that $E[f^0(X^{(0)})]=0$ as well as $E[X^{(0)}]=0$, and that furthermore the second moments of $X^{(0)}$ and $Y^{(0)}$ exist. We assume that the data are realizations of ... i.i.d. copies of $(Y^{(0)},X^{(0)})$ from model (5)." Then the linear projection (6) (restated): $Y^{(0)}=(X^{(0)})^T\beta^0+\varepsilon^{(0)}$, $\beta^0=\operatorname{argmin}_\beta E|f^0(X^{(0)})-(X^{(0)})^T\beta|^2$, "where, due to the projection property, $E[\varepsilon^{(0)}X^{(0)}]=\operatorname{Cov}(\varepsilon^{(0)},X^{(0)})=0$".
**Form: match** (target = population least-squares projection under second moments, i.i.d. rows, model not assumed linear). **Strength: stronger** than A8(a) in the response law: the true model is additive with noise $\xi^{(0)}$ independent of $X^{(0)}$ (A8 needs only $Ey^2<\infty$); also a mean-zero normalisation. For the covariance, (A1) (p. 4) asks the smallest eigenvalue of $\operatorname{Cov}(X^{(0)})$ to be bounded below by $C_1>0$ — stronger than nonsingular (their Proposition 3 needs only "positive definite ... not requiring bounds on its eigenvalues", p. 8). The sparsity of $\beta^0$ is an assumption there ((A5), p. 5), not used for L-08.

**(b) L-08(b), the score variance, p. 5.** Quote: "(A6) For the second moment $\omega_{p;jj}^2:=E|\varepsilon^{(0)}Z_j^0|^2$: $\omega_{p;jj}^2\le C_4$ ... (The existence of $\omega_{p;jj}<\infty$ is implied by (A3) and (A7).) (A7) The error satisfies one of the following conditions: (a) $|\varepsilon^{(0)}|\le V$, where $V$ is a fixed random variable ... with $E|V|^2<\infty$; or (b) $E|\varepsilon^{(0)}|^{2+\delta}\le C_5<\infty$ for some $\delta>0$." ($Z_j^0$ is the residual of regressing $X_j$ on the other covariates.)
**Form: match for the object** — the variance of the score $\varepsilon^{(0)}Z_j^0$ of the least-squares projection is assumed finite (indeed bounded). **Strength: different**: stated for the adjusted regressor $Z_j^0$ (not $x_j$), with bounded covariates (A2, A3) and a $2+\delta$ or bounded condition on $\varepsilon^{(0)}$; ours is one condition, $E(x_j^2\varepsilon^2)<\infty$. This item is not in `MERGED.md`'s list for L-08(b); it is added because it is the only readable statement of a finite-score-variance assumption.

**(c) L-09, "Gaussian case" (Proposition 3, §3.3, p. 8).** Quote: "Proposition 3. Consider the random design model (5) with the projected parameter $\beta^0$ in (6). Assume that $X^{(0)}$ has a joint Gaussian distribution with positive definite covariance matrix $\Sigma$ (but not requiring bounds on its eigenvalues). Then, $S_0\subseteq S_{f^0}$." The proof (§7.5, p. 21) uses $\beta^0_j=E[Z_j^0f^0(X)]$ and that $Z_j^0$ is independent of the other Gaussian covariates.
**Form: different.** The proposition is about the *support* of the projection, for a general $f^0$. It says nothing about the *law of the projection residual*. On p. 3: "$E[\varepsilon^{(0)}]=0$ we typically have that $E[\varepsilon^{(0)}|X^{(0)}]\neq0$, because $E[\varepsilon^{(0)}|X^{(0)}]=f^0(X^{(0)})-X^{(0)}\beta^0$." So for a nonlinear $f^0$ the projection residual is not independent of the design, and A9′ ("$\varepsilon_{\mathcal C}$ is $N(0,\sigma^2_{\mathcal C})$ and independent of $x_{\mathcal C}$") **fails even when the design is jointly Gaussian**. The paper therefore does not support "jointly Gaussian designs satisfy A9′"; it supports that A9′ is a restriction (A9′ holds when the left-out part of $f^0$ is affine in the candidates plus Gaussian noise, [LS] remark after A9′, a derived statement; see item 7).

**DOI check:** above.
**VERIFIED** for L-08(a) (form; stronger in the response law) and for the object of L-08(b) (different in form). **NOT VERIFIED** as support for L-09 "where it holds" (Proposition 3 gives $S_0\subseteq S_{f^0}$ only and p. 3 says the projection error is not mean-independent of $X$); usable as the limit sentence for L-09.

## Item 5. White (1982), Econometrica 50(1), 1–25

**Reference.** White, H. (1982). Maximum likelihood estimation of misspecified models. *Econometrica* 50(1), 1–25 (one record gives 1–26). doi:10.2307/1912526.
**DOI check.** Crossref: "Maximum Likelihood Estimation of Misspecified Models", *Econometrica* 50(1), first page 1, author White, issued 1982-01. OK (end page not confirmed by Crossref; a corrigendum exists, Econometrica 51(2), 513, 1983, from the B1 record).
**Source read.** None. JSTOR / Econometric Society only; no open copy found (same result as B1 round 1, item 7). The publisher page lists the paper but no full text.
**Full reference for the owner.** Halbert White (1982), "Maximum Likelihood Estimation of Misspecified Models", *Econometrica* 50(1), 1–25. DOI 10.2307/1912526. Needed (L-08, supporting): the theorem on convergence of the quasi-maximum-likelihood estimator to the Kullback–Leibler minimiser (as recalled in `MERGED.md`, Theorem 2.2) and the asymptotic-normality theorem with covariance $A^{-1}BA^{-1}$ (Theorem 3.2); numbers unconfirmed.
**UNREACHABLE**

## Item 6. Song and Liang (2015), JRSS B 77(5), 947–972

**Reference.** Song, Q. and Liang, F. (2015). A split-and-merge Bayesian variable selection approach for ultrahigh dimensional regression. *J. R. Stat. Soc. Ser. B* 77(5), 947–972. doi:10.1111/rssb.12095.
**DOI check.** Crossref: "A Split-and-Merge Bayesian Variable Selection Approach for Ultrahigh Dimensional Regression", JRSS B 77(5), 947–972, Song, Liang, online 2014-12-13. OK.
**Source read.** Journal version, owner's copy (OUP download, 26 pages; `Papers/Core_bibliography/32_2015_Song_Liang_...pdf`, read only, not copied). Page = journal page. The online supplement (Lemma 1.2) was not re-read for this task; the earlier record is `dept/theory-t2`, `phase1/round1/CITE_VERIFY.md`, item 1–2.

**(a) The misspecified-subset result, §2.3, pp. 956–957.**
- p. 956, (17). Quote: "Let $D_{ns}=\{y,X_s\}$ denote a fixed subset of observations, where $s\subset\{1,2,\dots,P_n\}$ and $X_s$ contains only $s=|s|<P_n$ predictors ... Assume that $X_s$ does not include all of the true predictors of model (1). Therefore, the model $y=X_s\beta_s+\epsilon$ is misspecified." And (17) (restated): $f_0=\arg\min_{f\in\mathcal P_s}\int\ln(f^*/f)f^*$ (Kullback–Leibler minimiser).
- p. 957. Quote: "Condition 4. There is a constant $\delta>0$ such that for any $a=(a_1,\dots,a_s)^T\in\mathbb R^s$, with $|a_i|\le\delta$ for $i=1,\dots,s$, we have $E\{(a^Tx_s)^2\}<\infty$." "Theorem 4. (posterior consistency for misspecified models). Assume that condition 4 holds for a given subset $s$. Under the prior setting as described above, for any $\epsilon>0$, $\pi[\{f\in\mathcal P_s:d(f_0,f)>\epsilon\}\mid D_{ns}]\to0$, almost surely (18)."
- p. 957, Corollary 2: "If $x_s$ does not have exact multicollinearity between variables, i.e. there does not exist a non-zero vector $a\in\mathbb R^s$ such that $P(a^Tx_s=0)=1$, then for the posterior probability of model $\tilde s$ ... $\pi(\tilde s\mid D_{ns})\to_p1$." And (19): $\beta_0=\Sigma_s^{-1}\Sigma_{s,t}\beta_t^*=\Sigma_s^{-1}\operatorname{cov}(x_s,y)$ (the projection coefficient).
**Form and strength against L-08(a): different.** (i) Setting: the full model (1) is Gaussian linear with Gaussian error (p. 947: "$\epsilon\sim N_n(0,\sigma^{*2})$ is Gaussian random error", with the density (2) on p. 950 of the T2 record); the subset is chosen from its predictors. So the response law is **stronger** than A8 (A8 needs only $Ey^2<\infty$). (ii) Condition 4 with $a=\delta e_j$ gives $E x_j^2<\infty$ for every $j\in s$ (derived), i.e. $E\|x_s\|^2<\infty$, matching A8(a)'s second-moment condition on $x_{\mathcal C}$; it is **weaker** than A8(a) in the design, since Theorem 4 does not ask $\operatorname{Var}(x_s)$ nonsingular (Corollary 2 asks only no exact multicollinearity of $x_s$ itself, $P(a^Tx_s=0)=1$, which is slightly weaker than nonsingular $\operatorname{Var}(x_s)$ if an intercept is included). (iii) $Ey^2<\infty$ is not stated separately; under model (1) it is the second moment of the full signal. (iv) Their consistency is in Hellinger distance, almost surely ((18)), the same type as Thm M(i) in [LS]. Not stated: a rate; A8(b); exact-support statements for the candidate set beyond Corollary 2.
This confirms `MERGED.md` §2.3 "Literature, implied by a stronger condition": Song–Liang's misspecified-subset theorem assumes a Gaussian linear full model, and [LS] Thm M note (1) says A8 drops it. The numbers Theorem 4, Corollary 2, displays (17), (19) quoted in `MERGED.md` §5 are right (pp. 956–957).
**L-09, same model.** Model (1), p. 947 (quote above: "$\epsilon=(\epsilon_1,\dots,\epsilon_n)^T\sim N_n(0,\sigma^{*2})$ is Gaussian random error"). Density $f^*(y,x)$ with the product form $\phi(y;x^T\beta^*,\sigma^*)\nu_x(dx)$ ((2), p. 950; T2 record). Strength: **match** for A1-type (Gaussian linear model, noise independent of the design); A9′ itself is a statement about the projection residual of a *subset*, not in the paper.
**VERIFIED** (the cited condition is stronger in the response law, weaker in the design, and gives the same object; no use as a source for A9′ beyond model (1)).

## Item 7. Wainwright (2009), IEEE Trans. Inform. Theory 55(5), 2183–2202

**Reference.** Wainwright, M. J. (2009). Sharp thresholds for high-dimensional and noisy sparsity recovery using $\ell_1$-constrained quadratic programming (Lasso). *IEEE Trans. Inform. Theory* 55(5), 2183–2202. doi:10.1109/TIT.2009.2016018.
**DOI check.** Crossref: same title, *IEEE Transactions on Information Theory* 55(5), 2183–2202, Wainwright, issued 2009-05. OK (`MERGED.md` had this DOI "from memory"; now matched).
**Source read.** arXiv:math/0605740v1 (30 May 2006; title "Sharp thresholds for high-dimensional and noisy recovery of sparsity"), https://arxiv.org/pdf/math/0605740v1, 29 pages. Pages are this version's; the TIT numbering differs. (Same version as the T2 record, item 8, where the L-07 condition (17) was read.)
**L-09, "where it holds": the random Gaussian ensemble, §3 and §3.1, p. 8.** Quote: "We now turn to the analysis of random design matrices $X$, in which each row $x_k$ is chosen as an i.i.d. Gaussian random vector with covariance matrix $\Sigma$." and, in §3.1: "Under the observation model (19) ... $Y_k=x_k^T\beta^*+W_k$, $k=1,\dots,n$, where $x_k\sim N(0,\Sigma)$ and $W_k\sim N(0,\sigma^2)$ are independent Gaussian variables for $k=1,\dots,n$." Condition (17) on the same page: "$\Lambda_{\min}(\Sigma_{SS})\ge C_{\min}$ and $\Lambda_{\max}(\Sigma)\le C_{\max}$" for a unit-diagonal $\Sigma$.
**Form: match** for "jointly Gaussian random design with an independent Gaussian noise and a linear response" as a standard random-design model (the Gaussian linear full model of A1 with a jointly Gaussian design). **Strength: match** for that model; it states no result about the residual of a *subset* of the predictors. **(derived, not in the paper)** In this model, for any candidate subset $\mathcal C$ with nonsingular $\operatorname{Var}(x_{\mathcal C})$, write $x_O=a+\Gamma x_{\mathcal C}+\eta$ with $\eta$ Gaussian independent of $x_{\mathcal C}$; then $y-\alpha_{\mathcal C}-x_{\mathcal C}^\top\beta^{\mathcal C}=\eta^\top\beta^*_O+W$ (centred) is $N(0,\beta_O^{*\top}\operatorname{Var}(\eta)\beta_O^*+\sigma^2)$ and independent of $x_{\mathcal C}$, so A9′ holds. That derivation is the "derived from the conditional law of a Gaussian vector" step of `MERGED.md`; it is not a theorem of the paper.
**VERIFIED** (as a literature instance of the model; the claim that every subset satisfies A9′ is derived, not quoted).

## Item 8. Zhang and Huang (2008), Annals of Statistics 36(4), 1567–1594

**Reference.** Zhang, C.-H. and Huang, J. (2008). The sparsity and bias of the Lasso selection in high-dimensional linear regression. *Ann. Statist.* 36(4), 1567–1594. doi:10.1214/07-AOS520.
**DOI check.** Crossref: same title, *The Annals of Statistics* 36(4), 1567–1594, Zhang, Huang, issued 2008-08. OK (`MERGED.md` had "from memory; not matched").
**Source read.** arXiv:0808.0967v1 (journal-format reprint, article pages 1–28); the article page $k$ is journal page $k+1566$.
**L-09, "where it holds", optional: §4.2, p. 14 (journal p. 1580).** Quote: "The infinite population sequence $\{\xi_j,j=1,2,\dots\}$ satisfies the Riesz condition if there exist fixed $0<c_*<c^*<\infty$ such that $c_*\sum b_j^2\le E(\sum b_j\xi_j)^2\le c^*\sum b_j^2$ (4.5) for all constants $b_j$." "Proposition 2. Suppose that the $n$ rows of a random matrix $X_{n\times p}$ are i.i.d. copies of a subvector $(\xi_{k_1},\dots,\xi_{k_p})$ of a zero-mean random sequence $\{\xi_j\}$ satisfying (4.5). ... (i) Suppose $\{\xi_k,k\ge1\}$ is a Gaussian sequence ..." (the conclusion is a sparse-eigenvalue bound with probability $\ge1-2e^{-n\epsilon_4}$; the constants are printed on p. 14 and not needed). §4.2 begins (p. 13): "n independent copies $(y_i^{(n)},x_{ij}^{(n)})$ of the random vector $(Y,\xi_{k_j})$" with the linear model (4.4).
**Form: different.** The Gaussian assumption is on the covariate sequence $\{\xi_k\}$ only; no law is stated for the response noise in Proposition 2, and the object concerned is a sparse-eigenvalue bound (L-05 type), not the law of a projection residual. It supports only "jointly Gaussian covariates with a population Riesz condition" as a standard random-design setting. Optional: drop if the council wants a shorter list (no loss for L-09).
**VERIFIED** (limited: Gaussian covariate sequence; does not speak to A9′).

## Item 9. Cramér (1936), Mathematische Zeitschrift 41, 405–414

**Reference.** Cramér, H. (1936). Über eine Eigenschaft der normalen Verteilungsfunktion. *Math. Z.* 41, 405–414. doi:10.1007/BF01180430.
**DOI check.** Crossref: same title, *Mathematische Zeitschrift* 41(1), 405–414, Cramér, issued 1936-12. OK. EuDML (https://eudml.org/doc/168674) lists the paper (author spelled "Gramer"), pp. 405–414, and links the scan.
**Source read.** Open digitisation of the journal text, Göttinger Digitalisierungszentrum (GDZ): volume PPN266833020_0041, IIIF images of pp. 405–414 (read pp. 405, 406, 412, 413 as images); reached from the EuDML record. The page numbers below are the journal's.
**Statement used by [LS].** p. 406, "Satz 1". Quote: "Wenn die Faltung von zwei Verteilungsfunktionen normal ist, so sind auch beide Komponenten normal." Probabilistic form (same page): "Wenn die Summe von zwei unabhängigen nicht-konstanten stochastischen Variablen normal verteilt ist, so ist auch jede Komponente für sich normal verteilt." (If the sum of two independent non-constant random variables is normally distributed, each component is itself normally distributed.) The accompanying statement of the means and variances adds: $m=m_1+m_2$, $\sigma^2=\sigma_1^2+\sigma_2^2$ (p. 406). The degenerate case ($\sigma_i=0$) is "trivial" and excluded (p. 406).
**p. 412, "Satz 2"** (the $n$-dimensional version, proved by reduction to the one-dimensional case): "Wenn die Faltung $F(M)$ von zwei Verteilungsfunktionen eine normale Verteilungsfunktion in $R_n$ ist, so haben auch die Komponenten $F_1(M)$ und $F_2(M)$ dieselbe Eigenschaft." (p. 413 completes the proof, using Satz 1 on the one-dimensional marginals.)
**Form and strength: match** for the use "residual normal = (normal) + (independent summand) $\Rightarrow$ the summand is normal", with the variance relation $\sigma^2_{\mathcal C}=\sigma_*^2+\tau^2$ that [LS] writes. The theorem needs independence of the two summands (in the one-dimensional case also non-constancy; the constant case is handled by $\tau^2=0$ in [LS], "possibly identically zero"). Whether the two summands in the structural decomposition of [LS] are independent is the prover's step, not checked here; the citation matches the statement of the theorem.
**VERIFIED**

## Item 10. Grünwald and van Ommen (2017), Bayesian Analysis 12(4), 1069–1103

**Reference.** Grünwald, P. and van Ommen, T. (2017). Inconsistency of Bayesian inference for misspecified linear models, and a proposal for repairing it. *Bayesian Anal.* 12(4), 1069–1103. doi:10.1214/17-BA1085.
**DOI check.** Crossref: same title, *Bayesian Analysis* 12(4), 1069–1103, Grünwald, van Ommen, issued 2017-12. OK (`MERGED.md` had "from memory; not matched").
**Source read.** arXiv:1412.3730v3 (29 Oct 2018), https://arxiv.org/pdf/1412.3730. This is the original 2014 text, with a new first page; the first page says the BA 2017 version is "quite different" (shorter, fewer experiments, no mix loss, a "much updated discussion"). The BA text was not read; page numbers are the arXiv ones.
**L-09, analogy only.** p. 1 (abstract). Quote: "We empirically show that Bayesian inference can be inconsistent under misspecification in simple linear regression problems, both in a model averaging/selection and in a Bayesian ridge regression setting. We use the standard linear model, which assumes homoskedasticity, whereas the data are heteroskedastic, and observe that the posterior puts its mass on ever more high-dimensional models as the sample size increases." p. 5: "The setting being more natural, it is also harder to analyze, and we only demonstrate the inconsistency empirically." Setting of their simplest experiment (p. 4): a fair coin decides whether $X_i$ is uniform on $[-1,1]$ with $Y_i=0+\epsilon_i$, or $(X_i,Y_i)=(0,0)$.
**Form: different; strength as related work: match** with the use in [LS] Cor M1 note (3) ("they show inconsistency empirically ... an analogy ... not a result about this posterior"). The paper's evidence is empirical (no theorem for this regression setting), the misspecification is heteroskedasticity, the priors differ.
**VERIFIED** (as related work only; the wording "empirically, for their models and priors" is right; the BA version of 2017 was not read)

## Item 11. Kleijn and van der Vaart (2012), Electronic Journal of Statistics 6, 354–381

**Reference.** Kleijn, B. J. K. and van der Vaart, A. W. (2012). The Bernstein–von Mises theorem under misspecification. *Electron. J. Stat.* 6, 354–381. doi:10.1214/12-EJS675.
**DOI check.** Crossref: "The Bernstein-Von-Mises theorem under misspecification", *Electronic Journal of Statistics* 6, 354–381, Kleijn, van der Vaart, issued 2012. OK.
**Source read.** Final published version (journal text), open copy from UvA DARE, https://dare.uva.nl/id/e2802606-5e86-434a-a3ab-bb4c2bbaf774 (file on pure.uva.nl), 29 pages incl. a cover page. Pages below are the journal's.
**Note 5 only: the main theorem and the coverage remark.**
- p. 358, Theorem 2.1 (restated): in misspecified LAN models, the posterior converges in total variation, in $P_0$-probability, to a normal distribution $N(\Delta_n,V_{\theta^*}^{-1})$ (the posterior covariance is $V^{-1}$, the inverse Hessian of the KL criterion), under (2.1) and the condition (2.3) on the posterior rate.
- p. 356 (§1). Quote: "Because the covariance matrix $V$ appearing in the misspecified Bernstein–von Mises theorem is not the sandwich covariance matrix, central posterior sets of probability $1-\alpha$ do not correspond to these misspecified Wald sets. Although they are correctly centered, they may have the wrong width, and are in general not $1-\alpha$-confidence sets. We show below by example that the credible sets may over- or under-cover ..." (the formulas in the first sentence are described, not copied).
- p. 362, Example 2.1: "Let $P_\theta$ be the normal distribution with mean $\theta$ and variance 1, and let the true distribution possess mean zero and variance $\sigma^2>0$." The credible set has the wrong radius and the coverage "can be arbitrarily close to 0 or 1" (as $\sigma^2$ moves away from 1).
**Form and strength: match** with note 5 of `MERGED.md` (calibration of credible sets is not claimed): the paper proves that, under misspecification, credible sets need not be confidence sets. It is not a row test.
**VERIFIED**

---

## UNREACHABLE list (for the owner to fetch)

| # | Full reference | DOI | What is needed |
|---|---|---|---|
| 1 | Halbert White (1980), "Using Least Squares to Approximate Unknown Regression Functions", *International Economic Review* 21(1), 149–170 | 10.2307/2526245 | The sampling and moment assumptions under which least squares is consistent for, and asymptotically normal around, the best linear approximation (for L-08(a) and L-08(b)); the number of each assumption and theorem |
| 2 | Halbert White (1980), "A Heteroskedasticity-Consistent Covariance Matrix Estimator and a Direct Test for Heteroskedasticity", *Econometrica* 48(4), 817–838 | 10.2307/1912934 | Assumptions 2 and 3(a) (moment conditions) and the asymptotic-normality lemma (L-08(b), supporting) |
| 5 | Halbert White (1982), "Maximum Likelihood Estimation of Misspecified Models", *Econometrica* 50(1), 1–25 | 10.2307/1912526 | The theorems on the convergence of the quasi-maximum-likelihood estimator to the KL minimiser and on its asymptotic normality with the sandwich covariance (L-08, supporting) |

All three are JSTOR / Econometric Society only. If the owner cannot fetch item 1, the readable sources for L-08(a) are items 3 and 4 (both verified); for L-08(b) no readable source states the moment condition (finding 2 above).

---

## Erratum (round 2, 2026-12-06)

Applies to item 4(b) (L-08(b), the score variance), Bühlmann and van de Geer (2015), arXiv:1503.06426v1, p. 5. Nothing else in this file is changed.

**Round-1 sentence (wrong).** Item 4(b) quotes "(A6) For the second moment $\omega_{p;jj}^2:=E|\varepsilon^{(0)}Z_j^0|^2$: $\omega_{p;jj}^2\le C_4$ ..." and the "Form" line says the variance of the score is "assumed finite (indeed bounded)"; the same reading is in the round-1 finding 2 and in the "Core items by row" paragraph insofar as they rely on (A6) for finiteness.

**Correct reading (page image, p. 5).** (A6) is a **lower** bound: $\omega_{p;jj}^2:=E|\varepsilon^{(0)}Z_j^0|^2\ \ge\ C_4$ for some constant $C_4>0$. It is not an upper bound, and it is not what gives finiteness. The paper adds in a parenthesis that finiteness is a consequence of two other conditions.

**Correct source of the finite score variance.** Quote (p. 5, directly after (A6)): "(The existence of $\omega_{p;jj}<\infty$ is implied by (A3) and (A7).)" Here (A3) is $\|Z_j^{(0)}\|_\infty\le C_3<\infty$ (p. 4; $Z_j^{(0)}$ is the residual of regressing $X_j^{(0)}$ on the other covariates) and (A7) (p. 5) is "(a) $|\varepsilon^{(0)}|\le V$, where $V$ is a fixed random variable (not depending on $p$) with $E|V|^2<\infty$; or (b) $E|\varepsilon^{(0)}|^{2+\delta}\le C_5<\infty$ for some $\delta>0$." (derived: with $|Z_j^0|\le C_3$ and $E|\varepsilon^{(0)}|^2<\infty$, $E|\varepsilon^{(0)}Z_j^0|^2\le C_3^2E|\varepsilon^{(0)}|^2<\infty$.)

**Effect on the verdict.** None on the closing line of item 4 (form match for the object; different in strength). The sentence in item 4(b) should be read as: the variance of the least-squares score $\varepsilon^{(0)}Z_j^0$ is finite, by (A3) and (A7) (the paper states this in a remark after (A6)); (A6) itself is a lower bound on it, assumed for the normalisation of the central limit theorem. The statement "bounded" is withdrawn. The finiteness is for the adjusted regressor $Z_j^0$ under a sup-norm bound (A3), as `MERGED.md` and the finding 2 already say ("stated for the adjusted regressor, not $x_j$").
