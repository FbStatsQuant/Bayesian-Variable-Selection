# B1, phase 1, round 1 — CITE_VERIFY (citation verifier, Sonnet 5.5, effort high)

**Scope.** The 17 items of §6.5 of `MERGED.md`. Rule: `Docs/HQ/THEORY_PROTOCOL.md`, credibility rule 1 (Literature).
**How I worked.** I downloaded open versions to a scratch folder outside the repo (nothing saved in the repo), converted them
to text and read the cited statements myself. No Haiku helper and no summarising agent read or judged anything. I ran one
fetch agent only to test whether the Project Euclid PDF was reachable; it returned an empty page.
**Quotes** are ≤ 3 sentences, copied from the text of the version named. Greek letters and some symbols were lost in text
extraction; where a displayed formula is restated I say so. **Page** numbers are the PDF page of the version read unless
stated. **DOI check** = Crossref record (title, authors, venue, volume, pages, year) compared with the §6.5 reference.
**Verdict words:** match / weaker / stronger / different refer to the cited result *against our condition*, in form and in
strength. "Our condition" is the one named in the "Supports" column of §6.5.
**Scope of the verdicts.** A verdict line says whether the cited result exists as cited and supports the use listed in
§6.5. Where the use is only partly supported I split the verdict; the flags say what the provers must not claim.

## Summary table

| # | Item | Supports | Verdict |
|---|---|---|---|
| 1 | van der Vaart (1998), Lemma 6.4 (Le Cam's first lemma) | (C) | UNREACHABLE (book; no open copy). Secondary lecture note agrees with the statement; not a verification |
| 2 | Vershynin (2018), HDP: Lemma 2.7.7, Thm 2.8.1, Thm 4.6.1, Thm 6.2.1 | SC(a), $\mathcal E_3$, §5.2 step 4 | VERIFIED for 2.7.7, 2.8.1, 6.2.1 as theorems. NOT VERIFIED as support for (a) the sharp variance constant $\varkappa$ in SC(a) (Thm 2.8.1 has an absolute $c$ and $\psi_1$-norms) and (b) the sparse, non-isotropic uniform bound in $\mathcal E_3$ (Thm 4.6.1 is isotropic) |
| 3 | Hsu–Kakade–Zhang (2012), Thm 2.1, (2.1) | SC(b) | VERIFIED as a statement and a form template. Flag: its constant is $K^2$, not $\varkappa$, and it needs a sub-Gaussian vector, which $W_T$ is not |
| 4 | Laurent–Massart (2000), Lemma 1 | comparison with SC(b) | VERIFIED on the author's Orsay preprint (Dec 1998 / Jan 1999). Published pagination not checked (Project Euclid blocks automated access) |
| 5 | Buja et al. (2019), RAV | (R2) | VERIFIED. (R2) is stronger than RAV: RAV covers one adjusted coordinate, (R2) every sparse direction |
| 6 | White (1980), HCCM | (R2) | UNREACHABLE |
| 7 | White (1982), misspecified ML | (R2); target | UNREACHABLE |
| 8 | Lv–Liu (2014), GBIC | (R2) | VERIFIED. Flag: it shows dependence on $A_n^{-1}B_n$ through $O(1)$ terms in a fixed-model expansion; no threshold like $2A(\varkappa-1)<1$ |
| 9 | Bühlmann–van de Geer (2015) | (R0), (R1) | VERIFIED for (R0). NOT VERIFIED for (R1): their tail condition (A7) is a moment condition, not sub-Gaussian |
| 10 | Wainwright (2019), Thm 7.13 | (R1) | UNREACHABLE (book; no open copy) |
| 11 | Rossell (2022), Props 6–7 | (R1), (R2) | VERIFIED for the (R2) analogue (Prop 7: rate raised to the power $1/\bar\lambda$). NOT VERIFIED for (R1): the main text is Gaussian; sub-Gaussian is in a different paper |
| 12 | Gao–van der Vaart–Zhou (2020), Thm 4.1 | (R1); §2.6 pt 1 | VERIFIED. Flag: needs a prior constant $D$ above a threshold that depends on the sub-Gaussianity number |
| 13 | Rudelson–Vershynin (2015), Thm 1.1 | §2.6 pt 3 | VERIFIED |
| 14 | Odlyzko (1988), main theorem | §2.4 | VERIFIED (letters $n,p$ are swapped relative to §6.5; the use is consistent) |
| 15 | Narisetty–He (2014) | (SZ) analogy, Option 4 | NOT VERIFIED: the model space is not capped at $m_n$; a design condition over models up to $m_n$ is used instead |
| 16 | Yang–Wainwright–Jordan (2016) | (SZ) analogy, Option 4 | VERIFIED that the prior has a cap $s_0$ and a penalty exponent. Flag: the cap is not needed for the consistency theorem (Thm 1), only for mixing |
| 17 | Castillo–Schmidt-Hieber–van der Vaart (2015), Thm 1 | (SZ) context, Option 4 | VERIFIED |

**DOI check, all 17: every DOI resolves to the right work** (Crossref). Two notes: item 7, Crossref gives only the start page
(1); the end page is not confirmed (library records give 1–25 or 1–26). Item 8: Crossref dates the online version 2013;
the print volume is 76(1), January 2014.

**Three findings that affect the proofs, not only the citations.**
1. **Sharp constant.** SC(a) claims $\log E e^{\theta^\top W_T}\le\frac{\varkappa}{2}\|\theta\|^2\{1+\cdots\}$ with leading constant the
   *variance* $\varkappa$. Neither Vershynin's Bernstein (Thm 2.8.1; absolute $c$, $\psi_1$-norms) nor Hsu–Kakade–Zhang (constant $K^2$)
   gives that. The exponent $2A(\varkappa-1)<1$ depends on this constant being sharp. A Bernstein moment-generating-function
   bound with the variance as the leading term is the right tool; it is not in the list (e.g. Boucheron–Lugosi–Massart 2013,
   which I did not open). Items 2 and 3 are at best the structure, not the constant.
2. **Hanson–Wright needs independence.** Thm 6.2.1 is for a vector with independent coordinates and a fixed matrix. After
   conditioning on $X$ the residuals are not independent of the matrix when $\varepsilon\not\perp x$. So it cannot be the
   replacement for U6 in §1.2 outside the independent case.
3. **(R1) has no clean literature support in the list.** Items 9 and 11 use weaker or different tails (a moment condition;
   Gaussian). Item 12 uses sub-Gaussian noise but with a fixed design and a large prior constant. Item 10 is unreachable.
   Credibility of (R1) rests on "fundamental" (it contains A9′) unless item 10 is read by the owner.

---

## Item 1 — van der Vaart (1998), *Asymptotic Statistics*, Lemma 6.4

**Source version read:** none. The book has no open copy (Unpaywall: closed; no author-hosted copy found). The owner's library
folder does not hold it.
**Secondary note only, not a verification.** Stanford STATS 300B lecture notes ("contiguity and asymptotics", p. 4, Lemma 1.1)
say: "The next result should be somewhat intuitive, and is known as Le Cam's first lemma. See van der Vaart [3, Lemma 6.4] for a
full proof, which relies on the Portmanteau and Prohorov theorems." Their Lemma 1.1 lists (i) $Q_n\lhd P_n$; (ii) $dP_n/dQ_n\to U$ along
a subsequence under $Q_n$ implies $P(U>0)=1$; (iii) $dQ_n/dP_n\to V$ along a subsequence under $P_n$ implies $E[V]=1$.
With the standard definition ($Q_n\lhd P_n$: $P_n(A_n)\to0\Rightarrow Q_n(A_n)\to0$), taking $Q_n=$ actual law and $P_n=$ reference
gives the direction of (C). The "convergence-in-probability characterisation" in §6.5 is not among the notes' items and is not confirmed.
**DOI check:** 10.1017/CBO9780511802256 → *Asymptotic Statistics*, van der Vaart, 1998. OK.
**Full reference for the owner:** A. W. van der Vaart (1998), *Asymptotic Statistics*, Cambridge Series in Statistical and
Probabilistic Mathematics, Cambridge University Press, Ch. 6 §6.2, pp. 87–88 (Lemma 6.4). DOI 10.1017/CBO9780511802256.
**UNREACHABLE**

## Item 2 — Vershynin (2018), *High-Dimensional Probability*

**Source version read:** author's first-edition PDF, "HDP-1.pdf", dated May 20, 2024 (corrected online first edition), from
`math.uci.edu/~rvershyn/papers/HDP-book/`. The second edition (Oct 2026 draft) was not used. Printed page = PDF page − 8.

- **Lemma 2.7.7** (p. 33; "Product of sub-gaussians is sub-exponential"): "Let X and Y be sub-gaussian random variables. Then
  XY is sub-exponential. Moreover, $\|XY\|_{\psi_1}\le\|X\|_{\psi_2}\|Y\|_{\psi_2}$." (second formula restated.) Verdict: **match** for the
  step $\|\xi\|_{\psi_1}\le C_0LK$ in SC(a), with $\xi=$ (sub-Gaussian covariate combination) × (sub-Gaussian residual).
- **Theorem 2.8.1** (p. 36, Bernstein): "Let $X_1,\dots,X_N$ be independent, mean zero, sub-exponential random variables."
  The tail is $2\exp\{-c\min(t^2/\sum\|X_i\|_{\psi_1}^2,\ t/\max_i\|X_i\|_{\psi_1})\}$, $c$ an absolute constant (restated).
  Verdict: **match** for $\mathcal E_3$ (squared sub-Gaussian forms; Lemma 2.7.6 on p. 33 gives $\psi_1$ for squares), with $\delta_n\log n\to0$ needing only
  the order of the tail. **Weaker** for SC(a): the variance proxy is $\sum\|X_i\|_{\psi_1}^2$ and $c$ is unspecified, so there is no leading constant
  equal to the true variance $\varkappa$. See finding 1.
- **Theorem 4.6.1** (p. 97, "Two-sided bound on sub-gaussian matrices"): "Let A be an m×n matrix whose rows $A_i$ are independent,
  mean zero, sub-gaussian isotropic random vectors in $\mathbb R^n$." Verdict: **different**. It is for isotropic rows and a full
  matrix. $\mathcal E_3$ needs a bound uniform over $q$-sparse $w$ for non-isotropic rows normalised by $\mathrm{Var}(w^\top\zeta)$. The
  nearby Theorem 4.7.1 (covariance estimation, p. 99) is a closer template but also not sparse-uniform; the net argument is the provers' own.
- **Theorem 6.2.1** (p. 139, Hanson–Wright): "Let $X=(X_1,\dots,X_n)\in\mathbb R^n$ be a random vector with independent, mean zero,
  sub-gaussian coordinates. Let A be an n×n matrix." Verdict: **match** as a theorem; applicable only with independent coordinates and
  a fixed matrix (finding 2).

**DOI check:** 10.1017/9781108231596 → *High-Dimensional Probability*, Vershynin, Cambridge UP, 2018. OK.
The numbering above is that of the online first edition; I did not see the 2018 print.
**VERIFIED** for Lemma 2.7.7, Theorem 2.8.1, Theorem 6.2.1 (as cited theorems). **NOT VERIFIED:** Theorem 2.8.1 as support for the
sharp constant $\varkappa$ in SC(a); Theorem 4.6.1 as support for the sparse non-isotropic $\mathcal E_3$.

## Item 3 — Hsu, Kakade, Zhang (2012), ECP 17(52), 1–6

**Source version read:** arXiv:1110.2842v1 (compile date Nov 27, 2024 on the PDF). The journal paper's numbering (Thm 2.1, (2.1))
is not visible in this version; there it is **Theorem 1**, condition **(3)**, p. 3. I could not check the ECP numbering.
**Quote** (p. 1, definition): "By this, we mean that there exists a $\sigma\ge0$, such that for all $\alpha\in\mathbb R^n$,
$E\exp(\alpha^\top x)\le\exp(\|\alpha\|^2\sigma^2/2)$." **Theorem 1** (p. 3): "Let $A\in\mathbb R^{m\times n}$ be a matrix, and let
$\Sigma:=A^\top A$. Suppose that $x=(x_1,\dots,x_n)$ is a random vector such that, for some $\mu\in\mathbb R^n$ and $\sigma\ge0$,
$E\exp(\alpha^\top(x-\mu))\le\exp(\|\alpha\|^2\sigma^2/2)$ for all $\alpha\in\mathbb R^n$." (symbols restated.) Remark 1 (p. 3): with $\mu=0$,
$\sigma=1$ the bound is $\Pr(\|Ax\|^2>\mathrm{tr}(\Sigma)+2\sqrt{\mathrm{tr}(\Sigma^2)t}+2\|\Sigma\|t)\le e^{-t}$, "the same as Proposition 1" (Gaussian).
**Form:** match for "stated for all $\theta$" (the MGF bound holds for every direction, no range limit). **Strength:** *different* from our use.
(i) The hypothesis is on a sub-Gaussian vector; $W_T=n^{-1/2}\Sigma_T^{-1/2}\sum_i\zeta_i\varepsilon_i$ is a sum of products, sub-exponential, with the
MGF bound only on a range ($\|\theta\|\le c\sqrt n/(LK)$). (ii) The leading constant is $\sigma^2=K^2$ times the Gaussian one; SC(b) needs
$\varkappa_n=\varkappa(1+o(1/\log n))$. Applied conditionally on $X$ to $x=\varepsilon$ with a matrix built from $X$, it would give $K^2$, and it
needs independence of $\varepsilon$ and $X$ to condition. The theorem supports the *shape* $d+2\sqrt{dx}+2x$ and the Chernoff route;
it does not by itself give SC(b).
**DOI check:** 10.1214/ECP.v17-2079 → "A tail inequality for quadratic forms of subgaussian random vectors", Hsu, Kakade, Zhang, ECP 17, 1–6, 2012. OK.
**VERIFIED** (statement and condition form; flag as above)

## Item 4 — Laurent, Massart (2000), Ann. Statist. 28(5), 1302–1338

**Source version read:** Prépublication d'Orsay no. 81 (15/12/1998; text dated January 11, 1999), PostScript from
`math.u-psud.fr/~biblio/`, converted to PDF. This is the authors' preprint, **not** the published version. The Project Euclid
PDF (open access) returned a bot-protection page to every automated request, so the published version was not read.
**Lemma 1** (preprint p. 24, §4.1): "Let $(Y_1,\dots,Y_D)$ be i.i.d. Gaussian variables, with mean 0 and variance 1. Let $a_1,\dots,a_D$ be non negative.
… Then, the following inequalities hold for any positive x" — (4.1) $P(Z\ge2|a|_2\sqrt x+2|a|_\infty x)\le e^{-x}$, (4.2) $P(Z\le-2|a|_2\sqrt x)\le e^{-x}$
(restated; $Z=\sum a_i(Y_i^2-1)$). Corollary text: for $U\sim\chi^2_D$, (4.3) $P(U-D\ge2\sqrt{Dx}+2x)\le e^{-x}$ and (4.4) $P(D-U\ge2\sqrt{Dx})\le e^{-x}$.
**Match** with how X (F1) quotes it (`Theory_work/Wave3/W3-DIST/lemmas/X.md` l. 27: "Laurent–Massart (2000, Ann. Statist. 28, Lemma 1): $P(\chi^2_N-N\ge2\sqrt{Nx}+2x)\le e^{-x}$, $P(N-\chi^2_N\ge2\sqrt{Nx})\le e^{-x}$").
It is the Gaussian tail that SC(b) is compared with.
**DOI check:** 10.1214/aos/1015957395 → "Adaptive estimation of a quadratic functional by model selection", Laurent, Massart, Ann. Statist. 28(5), 1302–1338, 2000. OK. (Some web catalogues give issue 3; Crossref says 5.)
**VERIFIED** (preprint version; the lemma number and content match; published pagination unchecked)

## Item 5 — Buja, Brown, Berk, George, Pitkin, Traskin, Zhang, Zhao (2019), Statist. Sci. 34(4), 523–544

**Source version read:** arXiv:1404.1578v4 (6 Jul 2019, "Submitted to Statistical Science", 43 pages incl. appendices). Section numbers are
those of this version; the published article is shorter (22 pages), so its numbering may differ.
**Definition 11.4** (p. 22): "Ratio of Asymptotic Variances (RAV), Proper/Improper. $\mathrm{RAV}[j,m^2]=AV_{\rm lean}[j,m^2]/AV_{\rm lin}[j,m^2]
=E[m^2(X)X_{j\bullet}^2]\,/\,\{E[m^2(X)]\,E[X_{j\bullet}^2]\}$." (formula restated; $m^2(X)=\sigma^2(X)+\eta^2(X)$ is the conditional MSE of $Y$, conditional
variance plus squared nonlinearity; $X_{j\bullet}$ is the regressor adjusted for all the others.) **Proposition 11.5** (p. 23): "If $E[X_{j\bullet}^2]<\infty$ and
$X_{j\bullet}^2$ has unbounded support, then $\sup_{m_j^2}\mathrm{RAV}[j,m_j^2]=\infty$. If … has 0 in its support, then $\inf\mathrm{RAV}=0$."
**Form:** match. $m^2(X)=E[\varepsilon^2\mid X]$ for the best-linear-predictor residual, so $E[m^2X_{j\bullet}^2]=E[\varepsilon_{\mathcal C}^2X_{j\bullet}^2]$ is
the numerator of (R2) with $w^\top\zeta=X_{j\bullet}$. Lemma 11.4 (p. 22): RAV $=1$ if $m^2$ is constant or $\varepsilon^2$ and $X_{j\bullet}^2$ are independent,
which is our "$\varkappa=1$ if independent or $E[\varepsilon^2\mid x]=\sigma^2$". **Strength:** (R2) is **stronger**: it bounds the ratio for every $w$ supported on
$c\log n$ candidates; RAV is one adjusted coordinate for a given regressor set. "Ranges over $(0,\infty)$" is right only under the support conditions of Prop 11.5.
RAV $>1$ means the model-trusting standard error is too small (p. 22).
**DOI check:** 10.1214/18-STS693 → "Models as Approximations I", Buja et al., Statist. Sci. 34(4), 523–544, 2019. OK.
**VERIFIED**

## Item 6 — White (1980), Econometrica 48(4), 817–838

**Source version read:** none. JSTOR/Econometric Society only; no open copy found.
**Secondary note only:** Bühlmann–van de Geer (item 9, arXiv p. 6) write that their formula (7) corresponds "to the 'sandwich formula' in the case with p < n
(Eicker, 1967; Huber, 1967; White, 1980; Freedman et al., 1981)". That attributes the idea to White; it does not confirm theorem numbers or the statement that
the score covariance is $E[xx^\top\varepsilon^2]$.
**DOI check:** 10.2307/1912934 → "A Heteroskedasticity-Consistent Covariance Matrix Estimator and a Direct Test for Heteroskedasticity", H. White, Econometrica 48(4), 817 (end page 838 as in item 9's reference list). OK.
**Full reference for the owner:** Halbert White (1980), "A Heteroskedasticity-Consistent Covariance Matrix Estimator and a Direct Test for Heteroskedasticity",
*Econometrica* 48(4), 817–838. DOI 10.2307/1912934. Needed: the theorem on the covariance matrix estimator (number to be located), and the line that the
asymptotic covariance is $M^{-1}E[x x^\top\varepsilon^2]M^{-1}$ with $M=E[xx^\top]$.
**UNREACHABLE**

## Item 7 — White (1982), Econometrica 50(1), 1–25

**Source version read:** none. JSTOR/Econometric Society only. A text copy on a third-party site was not used (status unclear).
**DOI check:** 10.2307/1912526 → "Maximum Likelihood Estimation of Misspecified Models", H. White, Econometrica 50(1), start page 1. OK. End page not confirmed
(a library record says 1–25, another source 1–26). A corrigendum exists: Econometrica 51(2), 513 (1983).
**Full reference for the owner:** Halbert White (1982), "Maximum Likelihood Estimation of Misspecified Models", *Econometrica* 50(1), 1–25.
DOI 10.2307/1912526. Needed: the theorem on the failure of the information matrix equality and the sandwich covariance $A^{-1}BA^{-1}$ at the pseudo-true parameter
(theorem numbers to be located; §6.5 has none).
**UNREACHABLE**

## Item 8 — Lv, Liu (2014), JRSS B 76(1), 141–167

**Source version read:** arXiv:1005.5483v2 (11 May 2016). Page numbers are this version's.
**Theorem 1** (p. 6): under Conditions 1, 2, 5, "with probability tending to one, $S(y,M;F_n)=\ell_n(y,\hat\theta_n)-\frac{\log n}{2}|M|+\frac12\log|H_n|+\log\mu_M+\frac{\log(2\pi)}{2}|M|+\log c_n+o(1)$,
where $H_n=A_n^{-1}B_n$ and $c_n\in[c_1,c_2]$" (restated). **Theorem 2** (p. 7), with prior $\mu_M\propto e^{-D_M}$, replaces $\log\mu_M$ by $-\frac12\mathrm{tr}(H_n)$.
Their summary (p. 17): "the covariance contrast matrix, $H_n=A_n^{-1}B_n$, between the covariance structures in the misspecified model and in the true model plays a pivotal role in our model selection framework."
Here $A_n$ is the quasi-likelihood information and $B_n=\mathrm{cov}(X^\top Y)$ (Prop 2 and discussion, p. 7); for the Gaussian working model this is the contrast between
$\sigma^2X^\top X$ and the actual score covariance, i.e. the (R2) ratio in matrix form.
**Form:** match in content (selection under misspecification depends on $A_n^{-1}B_n$). **Strength:** *different/weaker*. The expansion is for a fixed model with
$|M|$ covariates, with $O(1)$ remainder terms $\tfrac12\log|H_n|$ and $-\tfrac12\mathrm{tr}H_n$, not uniform over $p\le n^A$ models; it gives no threshold such as
$2A(\varkappa-1)<1$. Their conclusion is "the term is dominated by $(\log n)|M|$ when $H_n\to I$" (p. 7). The estimation of $H_n$ in high dimension is left open (p. 17).
**DOI check:** 10.1111/rssb.12023 → "Model Selection Principles in Misspecified Models", Lv, Liu, JRSS B 76(1), 141–167 (Crossref online date 2013; print January 2014). OK.
**VERIFIED**

## Item 9 — Bühlmann, van de Geer (2015), EJS 9(1), 1449–1473

**Source version read:** arXiv:1503.06426v1 (22 Mar 2015). Page numbers are this version's. The EJS version may have changed numbering.
**Setting** (pp. 3–4, §3, eqs (5)–(6)): true model $Y=f^0(X)+\varepsilon$ with $\varepsilon$ independent of $X$; the linear projection $Y=X^\top\beta^0+\varepsilon^{(0)}$,
"where, due to the projection property, $E[\varepsilon^{(0)}X]=\mathrm{Cov}(\varepsilon^{(0)},X)=0$ … we typically have that $E[\varepsilon^{(0)}\mid X]\ne0$." (symbols restated.)
Next page (p. 4): "the inference with random design should always be unconditional on $X$." **(A7)** (p. 5): "The error satisfies one of the following conditions: (a) $|\varepsilon^{(0)}|\le V$, where V is a fixed
random variable (not depending on p) with $E|V|^2<\infty$; or (b) $E|\varepsilon^{(0)}|^{2+\delta}\le C_5<\infty$ for some $\delta>0$." (A2) (p. 4): covariates bounded, $\max_j\|X_j\|_\infty\le C_2$.
**(R0):** match. The projection error is uncorrelated with, not independent of, $x$; rows i.i.d.; second moments exist; $\beta^0$ is the least-squares projection; the target is $S_0=\{j:\beta^0_j\ne0\}$
(the same reading as §4.3 of MERGED). **(R1):** *weaker in the cited paper*. (A7) is boundedness by a fixed variable or a $2+\delta$ moment; there is no sub-Gaussian condition, and covariates
are assumed bounded (A2). It therefore does not show that (R1) is used in the literature. Their proper variance is $\sigma^2_{p,jj}=E|\varepsilon^{(0)}Z_j^0|^2$ (p. 6), not $\sigma^2E[Z_j^2]$ ((R2) analogue; p. 6 formula (7) compares with the model-trusting
formula (8)). The problem is inference by the de-sparsified Lasso, not Bayes selection.
**DOI check:** 10.1214/15-EJS1041 → "High-dimensional inference in misspecified linear models", Bühlmann, van de Geer, EJS 9(1), 1449–1473, 2015. OK.
**VERIFIED** for (R0). **NOT VERIFIED:** (R1) (their tail condition is (A7), a moment/boundedness condition).

## Item 10 — Wainwright (2019), *High-Dimensional Statistics*, Ch. 7, Thm 7.13

**Source version read:** none. Cambridge UP book; Unpaywall: closed, no repository copy. His Berkeley page lists no draft. A third-party-hosted copy exists
(HKU server); I did not use it (copyright status unclear, not an author page).
**Full reference for the owner:** Martin J. Wainwright (2019), *High-Dimensional Statistics: A Non-Asymptotic Viewpoint*, Cambridge Series in Statistical and Probabilistic
Mathematics, Cambridge University Press, Chapter 7 (Theorem 7.13 and its noise condition, number marked (m) in §6.5, to be located). DOI 10.1017/9781108627771.
Needed: the noise condition as a moment-generating-function bound (sub-Gaussian with parameter $\sigma$). Note: Rossell (item 11, p. 18) cites Wainwright (2019), Ch. 6, for bounded eigenvalue ratios of sample covariance matrices; that is a different chapter.
**DOI check:** 10.1017/9781108627771 → *High-Dimensional Statistics*, Wainwright, 2019. OK.
**UNREACHABLE**

## Item 11 — Rossell (2022), Bayesian Analysis 17(2), 565–591

**Source version read:** arXiv:1806.04071v7 (2 Mar 2021), 87 pages with supplement. Page numbers are this version's; the journal version may differ.
**Setting.** Posterior model probabilities under Zellner's prior; conditions B1–B2 on sizes: "(B1) The maximum model size satisfies $\bar p\le\min\{n,p,n^{\cdot}\}$" (p. 10; text
extraction lost the third term; "B1 simplifies to $\bar p\le\min\{n,p\}$" for non-vanishing prior dispersion). **Proposition 7** (p. 18): "Assume that $f^*(y)=N(y;X_t\beta_t,\Sigma)$ where $\Sigma$ is positive-definite, $\mathrm{tr}(\Sigma)=n$
and $\Sigma$ is known. Let $p(\beta_k\mid\ldots)$ be Zellner's prior. (i) Let $m$ be a spurious model. Assume Conditions B1 and C1. Then
$E_{f^*}\{p(M_m\mid y)\}\lesssim[p(M_m)/p(M_t)]^{\min\{1,1/\bar\lambda_{tm}\}}(1+g n)^{-\cdots}$" (restated, partly illegible). Text (p. 17): "Proposition 7 says that spurious models are discarded at the same rate as in the well-specified case, raised to a power
$1/\bar\lambda_{tm}$… $\bar\lambda_{tm}$ measures the discrepancy between the model-based least-squares covariance $(\tilde X'\tilde X)^{-1}$ and its actual sampling covariance $(\tilde X'\tilde X)^{-1}\tilde X'\Sigma\tilde X(\tilde X'\tilde X)^{-1}$."
$\bar\lambda_{tm}$ is the largest eigenvalue of $(\tilde X'\Sigma\tilde X)(\tilde X'\tilde X)^{-1}$ (p. 17).
**(R2):** match in structure and effect. The variance-inflation ratio multiplies the exponent of the prior-odds factor, so the sparsity prior is only partly able to pay for fitting noise; this is the mechanism of the threshold
$\lambda<1/\varkappa$ in §5.3. Differences in strength: Gaussian $f^*$ with known $\Sigma$, fixed design, bounds in expectation, sizes up to $\bar p\le\min\{n,p\}$ (not $c\log n$), prior dispersion $g$ enters
separately. The dispersion-to-variance ratio does not enter the rates; the eigenvalue ratio $\bar\lambda_{tm}$ does. **(R1):** not supported in the main text: the error is Gaussian in Props 6–7 (p. 16: "In Propositions 6-7 it is possible to bound said tails, using that $f^*$ has Gaussian errors and eigenvalues of $\Sigma$");
sub-Gaussian errors are in a *different* paper ("Propositions S1–S2 in Rossell et al. [2020] deploy Lemma 1 to the case where $f^*$ has sub-Gaussian errors", p. 16), which I did not read.
**DOI check:** 10.1214/21-BA1262 → "Concentration of Posterior Model Probabilities and Normalized L0 Criteria", Rossell, Bayesian Analysis 17(2), 565–591, 2022. OK.
**VERIFIED** for the (R2) analogue (Prop 7). **NOT VERIFIED:** (R1) (main text Gaussian; sub-Gaussian case is in a different paper).

## Item 12 — Gao, van der Vaart, Zhou (2020), Ann. Statist. 48(5), 2848–2878

**Source version read:** arXiv:1506.02174v2 (19 Aug 2018). Page numbers are this version's; the Annals numbering was not checked.
**Noise condition** (p. 7, eq. (6)): "we allow data to be generated by an arbitrary signal with sub-Gaussian noise. That is, $Y=\theta+W$, where $W=Y-\theta$ is a noise vector with a sub-Gaussian tail satisfying $P(|\langle W,K\rangle|>t)\le e^{-t^2/(2\delta^2)}$ (constants restated) for all $\|K\|=1$." "The sub-Gaussianity number
$\delta>0$ is assumed to be a constant throughout the paper." **Likelihood** (p. 6): "we propose to use the Gaussian likelihood $Y\mid(Z,Q)\sim N(X_Z(Q),I_N)$ throughout the paper." **Theorem 4.1** (p. 7): holds "for any constant $D>D_{\cdots}$" (prior constant in $\pi(\gamma)\propto e^{-D\,\cdot}$), with $D_{\cdots}$
depending on the sub-Gaussianity number and the other constants (symbols lost). Remark 4.4 (p. 8): "we do not impose any assumption on the operator $X_Z(\cdot)$ besides its linearity … the results are assumption-free for the design matrix."
**Form:** match for (R1): a sub-Gaussian MGF/tail condition on the noise about its mean under a Gaussian working likelihood. **Strength:** *different*. (i) Fixed design; noise is $W=Y-\theta$ about a fixed signal, not i.i.d. rows with $\varepsilon\not\perp x$. (ii) The noise level is known (identity covariance). (iii) The theorem needs a prior constant $D$ above a threshold depending on the sub-Gaussianity number: a large prior constant
absorbs the mismatch between the sub-Gaussian noise and the Gaussian likelihood. Our prior has fixed constants (A5), so this route is not available to us; it is the point of §2.6 pt 1 ("no slack in the prior"). (iv) Oracle inequalities for complexity and loss, not selection consistency of the best linear predictor.
**DOI check:** 10.1214/19-AOS1909 → "A general framework for Bayes structured linear models", Gao, van der Vaart, Zhou, Ann. Statist. 48(5), 2848–2878, 2020. OK.
**VERIFIED**

## Item 13 — Rudelson, Vershynin (2015), IMRN 2015(19), 9594–9617

**Source version read:** arXiv:1402.4492v2 (15 Oct 2014). Page numbers are this version's.
**Theorem 1.1** (p. 2, "Densities of projections"): "Let $X=(X_1,\dots,X_n)$ where $X_i$ are real-valued independent random variables. Assume that the densities of $X_i$ are bounded by K almost everywhere. Let P be the orthogonal projection in $\mathbb R^n$ onto a d-dimensional subspace. Then the density of the random vector PX is bounded by $(CK)^d$ almost everywhere."
$C$ is an absolute constant. Theorem 1.2 (p. 2): for $d=1$ the bound is $\sqrt2K$ and "this estimate is optimal" (the radical is lost in the text extraction; the example $(X_1+X_2)/\sqrt2$ with uniform $X_i$ gives density $\sqrt2K$ at 0). Corollary 1.4 (p. 3) is the concentration-function form.
**Match** with §6.5: the density of a rank-$d$ projection of a product measure is bounded by $(CK)^d$ with an absolute $C$, and $C>1$ is forced already at $d=1$. I add (my own computation, not from the paper): projecting on $d$ disjoint coordinate-pair diagonals attains $(\sqrt2K)^d$, so a loss of a constant per dimension cannot be removed in general.
Caveats for §2.6 pt 3: it needs independent coordinates with bounded densities (Rademacher/lattice residuals are excluded), and the statement "a bound that loses $c>1$ per dimension fails" is the repo's own argument, not the paper's.
**DOI check:** 10.1093/imrn/rnu243 → "Small Ball Probabilities for Linear Images of High-Dimensional Distributions", Rudelson, Vershynin, IMRN 2015(19), 9594–9617 (Crossref online 2014). OK.
**VERIFIED**

## Item 14 — Odlyzko (1988), JCTA 47(1), 124–133

**Source version read:** author's archive PDF, `www-users.cse.umn.edu/~odlyzko/doc/arch/random.vectors.pdf`, 16 pages, AT&T Bell Labs typescript (PDF created 1998). It is the author's text of the article; I cannot tell whether it is the final journal text.
The server certificate chain was not trusted by this machine; I fetched it read-only with verification off. It is a public PDF read as data.
**Abstract and Theorem** (pp. 1–2): "Suppose that vectors $v_1,\dots,v_p$ are chosen at random from the ±1 vectors of length n. The probability that there is at least one ±1 vector in the subspace … spanned by $v_1,\dots,v_p$ that is different from the $\pm v_j$ is shown to be
$4\binom p3(3/4)^n+O((7/10)^n)$ as $n\to\infty$, uniformly for $p\le n-10n/(\log n)$." (formula restated from the garbled text; the exact form is in the paper's (1.1).) "Moreover, the main term … is the probability that some three of the $v_j$ contain another ±1 vector in their linear span."
**Match** for §2.4: in the paper's letters $n$ is the ambient dimension and $p$ the number of vectors; §6.5 writes the dimension as $p$ and the number as $n$ (condition $n\le p-10p/\log p$). With $p\ge2n$ (§2.4) the condition needs $\log p\ge20$ asymptotically, which holds as $n\to\infty$. With $p\ge2n$ (number of vectors $n$, dimension $p$) the main term is $O(n^3 (3/4)^p)\to0$, so with probability tending to one the only ±1 vectors in the row space are $\pm$ the rows. The vectors are drawn uniformly (i.i.d. sign vectors), as in a sign design. The rest of the §2.4 sketch ($Q$ a signed permutation, fixed by $Q\mathbf1=\mathbf1$) is the provers', not Odlyzko's.
**DOI check:** 10.1016/0097-3165(88)90046-5 → "On subspaces spanned by random selections of ±1 vectors", Odlyzko, JCTA Series A 47(1), 124–133, 1988. OK.
**VERIFIED**

## Item 15 — Narisetty, He (2014), Ann. Statist. 42(2), 789–817

**Source version read:** arXiv:1405.6545v1 (26 May 2014, IMS-format preprint of the Annals paper). Page numbers are this version's.
**Definitions** (p. 6): "$m_n(\lambda)=p_n\wedge\frac{n}{(2+\lambda)\log p_n}$ and $\tilde m_n(\lambda):=\inf_{|k|\le m_n(\lambda)}\lambda^\#_{\min}(X_k'X_k/n)$" (restated; $\lambda^\#_{\min}$ = minimum nonzero eigenvalue).
**Theorem 4.1** (p. 12): "Assume Conditions 4.1–4.5. Under model (1), we have $P(Z=t\mid Y,\sigma^2)\to_P1$ as $n\to\infty$." Condition 4.3 (p. 11): "$Y\mid X\sim N(X_t\beta_t+X_{t^c}\beta_{t^c},\sigma^2I)$ where the size of the true model $|t|$ is fixed." Condition 4.1: $\log p_n=o(n)$. Condition 4.2 (p. 10): prior variances depend on $n$ and $p_n$ ($n\tau_{1,n}^2\gtrsim n\vee p_n^{2+\delta}$); $q_n\sim p_n^{-1}$.
The proof splits models into "Unrealistically large models: $M_1=\{k:r_k>m_n\}$" and others (p. 12).
**MERGED's claim "that the model space is capped at a size $m_n$": not supported.** The posterior is over all $2^{p_n}$ models. The size level $m_n(\lambda)$ enters (a) the design condition (minimum nonzero eigenvalue over models of size $\le m_n$, Condition 4.5) and (b) the proof's treatment of models above $m_n$, which is done through the prior (shrinking and diffusing variances) and a determinant bound, not a cap.
The relevant analogy for (SZ) is: size above $m_n\approx n/\log p_n$ is controlled by a prior that depends on $n$ and $p_n$ plus a design eigenvalue condition. It is Gaussian noise, a fixed true model size, and prior constants that grow with $n$. It does not support (SZ) as an assumption on the posterior.
**DOI check:** 10.1214/14-AOS1207 → "Bayesian variable selection with shrinking and diffusing priors", Narisetty, He, Ann. Statist. 42(2), 789–817, 2014. OK.
**NOT VERIFIED:** the model space is not capped at $m_n$; $m_n(\lambda)\approx n/\{(2+\lambda)\log p_n\}$ enters only a design condition and the proof split. (Relevant under Option 4 only.)

## Item 16 — Yang, Wainwright, Jordan (2016), Ann. Statist. 44(6), 2497–2532

**Source version read:** arXiv:1505.07925v1 (29 May 2015). Page numbers are this version's.
**Prior** (p. 6, eq. (5)): "(5a) Linear model: $Y=X\beta+w$, $w\sim N(0,\tau^{-1}I_n)$ … (5d) Sparsity prior $\pi(\gamma)\propto\frac1{p^{\kappa|\gamma|}}\mathbb I[|\gamma|\le s_0]$" (restated). "the integer $s_0<n$ is a prespecified upper bound on the maximum number of important covariates, … the hyperparameter $\kappa>0$ penalizes models with large size."
**Theorem 1** (p. 9, posterior concentration; Assumption D(s)): "Bayesian variable-selection consistency does not require that the sparsity prior (5d) be truncated at some sparsity level much less than p, so that we analyze the hierarchical model with $s_0=p$, and use the milder Assumption D($s$)" (p. 9). D($s$) (p. 8): $s_0=p$ and the true sparsity $s\le\frac1{8C_0K}\frac n{\log p}-\ldots$. The truncation D($s_0$) is used for the mixing-time result (Theorem 2, p. 10).
Assumption C (p. 8): $g\asymp p^{2+\alpha}$ and $\kappa$ above a threshold that depends on the design constants $L,\tilde L$ (symbols lost). Assumption B: lower restricted eigenvalue RE($s$) and sparse projection SI($s$).
**Form:** match that the prior has a size cap $s_0$ (called $s_{\max}$ in §6.5) and a penalty exponent $\kappa$. **Strength:** *different from the claimed use.* The cap is not what gives consistency in Theorem 1; consistency there comes from the penalty $\kappa$ and the design conditions with Gaussian noise and $s\lesssim n/\log p$. So this paper does not give a precedent for imposing a size restriction on the posterior as an assumption.
**DOI check:** 10.1214/15-AOS1417 → "On the computational complexity of high-dimensional Bayesian variable selection", Yang, Wainwright, Jordan, Ann. Statist. 44(6), 2497–2532, 2016. OK.
**VERIFIED** (the cap $s_0$ and the penalty exponent exist as cited; flag: the cap is not needed for the consistency theorem)

## Item 17 — Castillo, Schmidt-Hieber, van der Vaart (2015), Ann. Statist. 43(5), 1986–2018

**Source version read:** arXiv:1403.0735v3 (14 Oct 2015, in the Annals' page format; identical to the PDF in the owner's library, `Papers/Priors_and_decision_rules/Castillo_SchmidtHieber_vanderVaart2015_Sparse_priors_regression.pdf`, which I also opened read-only and did not copy).
Page numbers are those of this PDF (its page 10 carries the header "10 I. CASTILLO, J. SCHMIDT-HIEBER AND A. VAN DER VAART").
**Theorem 1 (Dimension)** (p. 10): "If $\lambda$ satisfies (2.1) and $\pi_p$ satisfies (2.2) then, with $s_0=|S_0|$ and for any $M>2$, $\sup_{\theta_0}E_0\,\Pi\{\theta:|S_\theta|>s_0+M(1+\tfrac{16}{A_4}\tfrac{\|X\|}{\phi(S_0)^2})s_0\mid Y\}\to0$" (restated). **Noise** (p. 10, §2.3): "The results are obtained under the assumption of Gaussian noise in model (1.1). In fact, as indicated in Remark 1 in the supplementary material, many of the assertions are robust under misspecification of the error distribution." (error variance set to one, p. 5.)
**Assumption 1** (p. 6, (2.2)): "There are constants $A_1,A_2,A_3,A_4>0$ with $A_1p^{-A_3}\pi_p(s-1)\le\pi_p(s)\le A_2p^{-A_4}\pi_p(s-1)$, $s=1,\dots,p$"; $A_4$ drives the dimension bound ($1+M/A_4$ for compatible truth).
**Match** with §6.5: Gaussian noise assumed, prior constants required ($A_4$), compatibility conditions on the design (Definition 2.1, p. 7). Context for (SZ): this theorem is the Gaussian-noise bound on model dimension that (SZ) is the non-Gaussian analogue of; it uses a design compatibility number and a complexity prior, and the conclusion is an expectation bound.
**DOI check:** 10.1214/15-AOS1334 → "Bayesian linear regression with sparse priors", Castillo, Schmidt-Hieber, van der Vaart, Ann. Statist. 43(5), 1986–2018, 2015. OK.
**VERIFIED**

---

## UNREACHABLE list (for the owner to fetch)

| Item | Full reference | DOI |
|---|---|---|
| 1 | A. W. van der Vaart (1998), *Asymptotic Statistics*, Cambridge UP, Ch. 6 §6.2, pp. 87–88, Lemma 6.4 (Le Cam's first lemma). Needed: the statement, the direction "$Q_n\lhd P_n$ iff $P_n(A_n)\to0\Rightarrow Q_n(A_n)\to0$", and the characterisation by convergence in probability | 10.1017/CBO9780511802256 |
| 6 | H. White (1980), "A Heteroskedasticity-Consistent Covariance Matrix Estimator and a Direct Test for Heteroskedasticity", *Econometrica* 48(4), 817–838. Needed: the theorem on the covariance estimator and the form $M^{-1}E[xx^\top\varepsilon^2]M^{-1}$ | 10.2307/1912934 |
| 7 | H. White (1982), "Maximum Likelihood Estimation of Misspecified Models", *Econometrica* 50(1), 1–25 (end page to confirm; corrigendum Econometrica 51(2), 513, 1983). Needed: the theorem on the failure of the information matrix equality and the sandwich covariance at the pseudo-true parameter | 10.2307/1912526 |
| 10 | M. J. Wainwright (2019), *High-Dimensional Statistics: A Non-Asymptotic Viewpoint*, Cambridge UP, Ch. 7, Theorem 7.13 and its noise condition. Needed: the noise condition in the MGF form (sub-Gaussian, parameter $\sigma$) | 10.1017/9781108627771 |

**Not unreachable but read only in a non-final version:** item 4 (author's Orsay preprint, not the Annals text, because Project Euclid blocks automated access: if the owner wants the published lemma number checked, the open-access PDF is at DOI 10.1214/aos/1015957395 ); item 14 (author's archive PDF, version of the journal text unknown); item 3 (arXiv v1: the ECP numbering Thm 2.1/(2.1) is not visible there).
