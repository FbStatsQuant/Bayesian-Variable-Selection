# B1, phase 1, round 2 — CITE_VERIFY (citation verifier, Sonnet 5.5, effort high)

**Scope.** Three items requested by the manager for the round-2 revisions of E6, E7 and the L-10 test
(`round1/JUDGE_RULINGS.md`, J1-2 and J1-6). Same rules as `round1/CITE_VERIFY.md`: I read each source myself from an open
version kept outside the repo; quotes ≤ 3 sentences; page numbers are PDF pages of the version named. Symbols that text
extraction lost were checked against a page image (Bühlmann–van de Geer pp. 5, 7) or are marked "restated".
No Haiku helper. Nothing is saved in the repo except this file.

## Summary table

| Item | Source | Supports | Verdict |
|---|---|---|---|
| V-E6 | Lee & Hastie (2015), JCGS 24(1), 230–253, §2, eqs. (3)–(5), pp. 4–5 | E6: Gaussian innovations; hidden-factor response | VERIFIED for claim 1 (finite-cell common covariance + additive mean ⇒ continuous variables are cell location + Gaussian). NOT VERIFIED: claim 2 as stated (not in the paper; the hidden-factor response has noise independent of the candidates' innovation only when the factor does not shift the candidates) |
| V-E7 | Yi & Neykov (2024), Bernoulli 30(1), 534–553, p. 1 and Example 2.10 p. 9 | E7: independent uniform errors on a Gaussian design | VERIFIED as a literature instance of the family. It supports the model, not (C) or (R) |
| V-L10 | Bühlmann & van de Geer (2015), EJS 9(1), 1449–1473, (A5), Prop 2(2) p. 7, Cor 1 and Prop 3 p. 8, §3.2 p. 6 | L-10 test (sparse projection) | VERIFIED for the form (a sparse projection coefficient is an assumption; growing sparsity allowed) and for the two sufficient routes (block dependence; Gaussian candidates). NOT VERIFIED: any claim that the projection is sparse under a general law; the paper says the opposite |

**DOI check (Crossref).** 10.1080/10618600.2014.900500 → "Learning the Structure of Mixed Graphical Models", Lee, Hastie, *J. Comput.
Graph. Statist.* 24(1), 230–253, 2015 (online 2 Jan 2015). OK. 10.3150/23-BEJ1607 → "Non-asymptotic bounds for the ℓ∞ estimator in linear
regression with uniform noise", Yi, Neykov, *Bernoulli* 30(1), 534–553, 2024. OK. 10.1214/15-EJS1041: checked in round 1. OK.

---

## V-E6 — Lee & Hastie (2015)

**Source version read:** arXiv:1205.5012v3 (3 Jul 2013; PDF dated July 22, 2013), the pre-journal version. The author manuscript of the
JCGS paper was not seen. In this version the section and equation numbers requested ((4), (5), pp. 4–5) agree: eqs. (4)–(5) are on p. 4, the
related-work paragraph on p. 5. Equation (3) (p. 4) is also used below.

**Quotes.**
- p. 4, eq. (3): "The conditional distribution of $x_s$ given the rest is Gaussian, with a mean function defined by a linear regression with predictors
  $x_{\setminus s}$ and $y_r$", $E(x_s\mid x_{\setminus s},y_r;\theta)=\theta^\top z$, variance $\sigma_s^2$ (restated).
- p. 4, eqs. (4)–(5): "$p(x\mid y)=N(B^{-1}\gamma(y),B^{-1})$", "$\{\gamma(y)\}_s=\alpha_s+\sum_j\rho_{sj}(y_j)$" (restated). "Thus we see that the continuous variables conditioned
  on the discrete are multivariate Gaussian with common covariance, but with means that depend on the value of the discrete variables. The means depend additively on the values of
  the discrete variables since $\{\gamma(y)\}_s=\sum_{j=1}^q\rho_{sj}(y_j)$."
- p. 5: "Lauritzen (1996) proposed a type of mixed graphical model, with the property that conditioned on discrete variables, $p(x\mid y)=N(\mu(y),\Sigma(y))$. The homogeneous mixed graphical model
  enforces common covariance, $\Sigma(y)\equiv\Sigma$." (restated). Each discrete $y_r$ takes $L_r$ states (finite cells; p. 3).

**Claim 1 — "finite-cell common covariance and additive mean give Gaussian innovations": match.** Equations (4)–(5) say that, given the discrete variables, the
continuous vector is $N(\text{location}(y),B^{-1})$ with the same $B$ in every cell and a location that is a sum of per-variable terms. Since $B^{-1}$ does not depend on $y$, this is
$x=\text{location}(y)+B^{-1/2}g$ with $g\sim N(0,I)$ independent of $y$. That last sentence is my one-line consequence, not a quoted statement. In the dummy coding of p. 3
($z_j=\mathbf 1[y_j=k]$) the location is linear in the dummies: this is the form $X=[\mathbf 1,W]B_n+ZL_n$ of E6 with $W$ the dummies (bounded, a fixed number of columns when $q$ and the $L_j$ are fixed).
Strength: the paper is about structure learning, not regression theory. It supports that these laws are a standard model class (they are a special case of Lauritzen's mixed model; p. 5), not any statement about posteriors.

**Flags for the provers (E6 as revised by J1-2).**
1. *Fixed law of $W$.* The marginal of the discrete variables is $p(y)\propto\exp\{\sum\rho_{rj}(y_r,y_j)+\tfrac12\gamma(y)^\top B^{-1}\gamma(y)\}$ (eq. (6), p. 4; restated). It depends on $B$ and $\gamma$. If $p\to\infty$ with $n$,
   the law of $W$ changes with $n$ unless the parameters are chosen to keep it fixed. J1-2 needs a fixed law of $(W,V)$ or uniform bounds ($\lambda_{\min}E[ww^\top]\ge c_0$, $|W|,|V|\le C_0$). The paper gives neither.
2. *Hidden-factor response (claim 2).* Not stated in the paper. What the paper does give is eq. (3): the response, as one continuous node, is Gaussian given the other continuous nodes and the discrete ones, with constant variance.
   With the factor $h$ hidden, $y=a^\top x_{\mathcal C}+c(h)+\sigma e$ with $e\perp(x_{\mathcal C},h)$ (a standard Gaussian-regression step, mine). The residual of the best linear predictor on $x_{\mathcal C}$ alone is then
   $U=[c(h)-\text{its projection}]+(a-\beta)^\top Z+\sigma e$, where $a$ is the within-cell regression coefficient and $\beta$ the marginal projection coefficient. If $h$ shifts the candidates' locations *and* the response, $a\ne\beta$ and the term $(a-\beta)^\top Z$
   is Gaussian, correlated with the candidates' innovation $Z$. E6 asks for $e\perp(W,V,Z)$, so this case is **not** E6 as printed. If $h$ shifts only the response (or the within-cell response–candidate coupling is zero so $a=\beta$), $U=V(h)+\sigma e$ and E6 holds with a bounded random location.
   "Independent Gaussian noise" is true of independence from $h$ in general, from $Z$ only in the unconfounded case.
3. *Bounded location.* A finite number of cells gives a bounded $V$ for fixed parameters; uniform boundedness over the array is a condition on the parameters, not a result.

**DOI check:** 10.1080/10618600.2014.900500. OK (above).
**VERIFIED** for claim 1 (common covariance, additive mean ⇒ cell location plus Gaussian innovation).
**NOT VERIFIED:** claim 2 as stated (hidden-factor response with noise independent of the candidates): not in the paper; derivable only when the factor does not confound the candidates and the response.

---

## V-E7 — Yi & Neykov (2024)

**Source version read:** arXiv:2108.07630v3 (14 Mar 2023, "Submitted to Bernoulli"), 41 pages. The Bernoulli numbering may differ.
**Numbering note.** In this version equation (1.1) is the Chebyshev estimator, $\hat\beta=\arg\min_\beta\max_i|y_i-x_i^\top\beta|$ (p. 1). The regression model is the unnumbered display just above it.

**Quotes.**
- p. 1: "suppose we have n independent and identically distributed (i.i.d.) observations of the following model $y=x^\top\beta^*+\varepsilon$ where $x\in\mathbb R^d$ are covariates, and $\varepsilon\sim U([-a,a])$ for some $a>0$ which may be either known or unknown.
  Throughout the paper we will additionally assume that $\varepsilon$ is independent of $x$." (symbols restated from the garbled text.)
- p. 9, Example 2.10: "The first application of the above result … is for Gaussian design. Suppose $x\sim N(0,\Sigma)$, where $\Sigma$ has smallest eigenvalue $\lambda_{\min}>0$." The conclusion is a high-probability bound on $\|\hat\beta-\beta^*\|$ for the Chebyshev estimator; the bound is nearly optimal when $\Sigma=I$ (their Theorem B.9).
- p. 2: "all of our proofs can readily be extended to continuous, symmetric, bounded noise with almost no efforts (see Remark 2.4)."

**Match for E7.** The family "Gaussian design, independent uniform error" is exactly the model of the paper (Gaussian is Example 2.10, with a non-singular covariance and no intercept). The uniform law on $[-\sqrt3,\sqrt3]$ has density $1/(2\sqrt3)$, bounded support, mean 0 and variance 1;
$\mathrm{Cov}(U,U^2)=\mathrm{diag}(1,\tfrac45)$ is nondegenerate. These checks are mine; the paper does not state E7's conditions. Motivation in the paper (p. 2): bounded measurement errors, e.g. weighing on a scale; so "bounded residual" is a credible modelling case.
**Strength: different.** The paper is about a non-Bayesian estimator ($\ell_\infty$ fit) and says nothing about posteriors, contiguity of moment matrices, (C) or (R). Its only use here is that this model class (independent uniform noise on a Gaussian design, $d$ allowed to grow, $n$ finite) is studied in a peer-reviewed paper. Their extension remark requires symmetric noise; E7 does not. It does not need $a$ unknown or known.
Whether (C) and (R) hold for E7 rests on the provers' Fourier-bound sketch, not on this paper.
**DOI check:** 10.3150/23-BEJ1607. OK (above).
**VERIFIED** (as a literature instance of the family; not support for (C), (R))

---

## V-L10 — Bühlmann, van de Geer (2015)

**Source version read:** arXiv:1503.06426v1 (22 Mar 2015). Page numbers are this version's and agree with those requested. The EJS numbering may differ. I read pp. 3–9 and the proofs of Prop 2, Cor 1, Prop 3 (pp. 20–21) and checked pp. 5 and 7 on page images.

**Quotes.**
- p. 5, (A5)(b): "$s_0=|S_0|=\|\beta^0\|_0^0=\sum_{j=1}^pI(\beta^0_j\ne0)=o(\sqrt n/\log(p))$". (A5)(a) is the $\ell_r$ version with $\|\beta^0\|_1=o(\sqrt{n/\log p})$. "a sparsity assumption as in (A5) is typical for the de-sparsified Lasso." So the sparsity of the projected parameter is an *assumption*, and it may **grow** with $n$ ($o(\sqrt n/\log p)$); a fixed bound is a special case.
- p. 7, Prop 2: "Assume that $\Sigma$ is positive definite (but not requiring bounds on its eigenvalues). … 2. $\ell_0$-sparsity: $\|\beta^0\|_0^0\le\sum_{\ell\in S_\Gamma}(s_\ell+1)$ …, which implies $\|\beta^0\|_0^0\le(\max_\ell s_\ell+1)\|\Gamma\|_0^0$",
  where $\beta^0=\Sigma^{-1}\Gamma$, $\Gamma=(\mathrm{Cov}(f^0(X),X_\ell))_\ell$, $s_\ell$ = number of off-diagonal nonzeros in column $\ell$ of $\Sigma^{-1}$.
- p. 8, Cor 1: "Assume the conditions of Proposition 2. In addition, assume block dependence with maximal block-size equal to $b_{\max}$. We have that $\|\Gamma\|_0^0\le b_{\max}|S_{f^0}|$ and … $\|\beta^0\|_0^0\le b^2_{\max}|S_{f^0}|$."
  Block dependence means variables in different blocks are jointly independent (block-diagonal $\Sigma$). $S_{f^0}$ is the set of variables $f^0$ depends on.
- p. 8, Prop 3 (§3.3): "Assume that $X^{(0)}$ has a joint Gaussian distribution with positive definite covariance matrix $\Sigma$ (but not requiring bounds on its eigenvalues). Then, $S_0\subseteq S_{f^0}$."
  Comment on the same page: "if we infer a variable as an active variable … in the misspecified linear model, it must be an active variable in the nonlinear true model."
- p. 6, §3.2: "even if the underlying true nonlinear regression function depends only on a few covariables, the projected parameter $\beta^0$ in (6) is not necessarily sparse."

**Form: match.** L-10's content (a bound on the number of nonzero coefficients of the projection $S_0^{\mathcal C}$ of the response on the candidates) is the same object as $S_0=\{j:\beta^0_j\ne0\}$ in (A5)(b), with growing sparsity allowed. Their projection is the population least-squares one of (6), p. 3.
**Strength.** (i) For L-10 as a hypothesis, the paper is *at least as permissive*: (A5) allows $o(\sqrt n/\log p)$ nonzeros. (ii) The paper also proves when the assumption holds, but only in special structures: $\Sigma^{-1}$ sparse and $\Gamma$ sparse (Prop 2, Cor 1, block dependence, with bounded covariates (A2)), or jointly Gaussian covariates with a conditional mean on few variables (Prop 3).
(iii) Prop 3 gives only $S_0\subseteq S_{f^0}$: no false actives, not that a candidate acting nonlinearly is detected; their own example (eq. (10), p. 9) has $\beta^0_{1,2}=0$ for $5\sin(x_1x_2)$.
**Flags for the provers (J1-6, points 1(c) and 4).**
1. The p. 6 quote is the literature support for J1-6 1(c): outside the structured cases, the projection need not be sparse; A10 and A7′(b) are restrictions.
2. Prop 3 is stated for model (5), $\varepsilon\perp X$. Its proof (§7.5, p. 21) uses only $\beta^0_j=E[Z^0_jf^0(X)]$ and that $Z^0_j$ is independent of the other Gaussian covariates; independence of $\varepsilon$ is not used. Applying it to $f^0=E[y\mid x_{\mathcal C}]$ for a general law is therefore a one-line extension, mine, not in the paper.
3. The Gaussian case is stated without a full theorem for their inference results: "This is in conflict with assumption (A2). However, for the case with Gaussian design, thereby dropping (A2) and (A3), it would be easier to derive the statements from Theorem 1 and Proposition 1" (p. 8). Prop 3 itself is proved.
4. Cor 1 needs bounded covariates (A2) and block independence; the paper itself notes that (A2) conflicts with Gaussian designs (p. 8).
5. The paper's problem is inference for $\beta^0_j$ with the de-sparsified Lasso, not Bayes selection; it does not state the form "$|S_0^{\mathcal C}|\le s_{\mathcal C}$ fixed" as an assumption of a posterior theorem. The form of L-02 (fixed bound on the number of nonzeros) is matched; the use is different.
**DOI check:** 10.1214/15-EJS1041 → "High-dimensional inference in misspecified linear models", Bühlmann, van de Geer, EJS 9(1), 1449–1473, 2015. OK (round 1).
**VERIFIED** for the form of the assumption (A5, growing sparsity allowed) and for the two sufficient routes (Cor 1: block dependence; Prop 3: Gaussian candidates, $S_0\subseteq S_{f^0}$).
**NOT VERIFIED:** any claim that the projection is sparse under a general law or for non-Gaussian dependent candidates (the paper says it need not be, p. 6).
