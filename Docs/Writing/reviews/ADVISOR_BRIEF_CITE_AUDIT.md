# Advisor brief: citation audit

**Owner order via HQ: check that nothing the brief says about any paper is made up.** The audit itself was read-only. HQ then adopted the proposed fixes, and they are applied in brief v6 (not yet committed).

- **Audited**
  - v5 as sent: `writing/main @ aa568f5d`, `Docs/Writing/advisor_brief/`. This covers the sections, the generated `sections/backing/A*.tex`, `refs.bib` and `refs_extra.bib`.
  - The 1M draft `sections/scaling.tex` at `aa5bd26b`, the HEAD when the order came in. It was re-checked at `014fe473`, the HEAD when this report was written, with the same result: no `\cite` in the text, and one source comment (S10) that names a paper.
- **Page numbers.** Brief pages are those of the 12-page PDF built from `aa568f5d`, which is not tracked.
- **Source pages** are given as "printed p. X / PDF p. Y". The version is named whenever the copy is not the journal version.
- **Source files.** The cited papers are in the local papers folder, in its `advisor_brief_audit/` subfolder, named by bibkey.

## Summary

| Verdict | Prose attributions (C01–C44) | Source comments (S01–S10) |
|---|---|---|
| SUPPORTED | 37 | 4 (S01–S04) |
| PARTLY | 7 (C14, C26, C27, C31, C33, C36, C44) | 1 (S10) |
| NOT SUPPORTED | 0 | 0 |
| CANNOT CHECK | 0 | — |
| Comment-only findings | — | S05–S09: process or bib notes (see below) |

- **Nothing in the brief is made up.** Every attribution was checked against the paper, and each one points to a real passage that says what the brief uses it for.
- **No section, condition, theorem, corollary or table number is wrong in the version checked.** This covers Griffin et al. Sec. 4.1 and Table 1; Song & Liang condition (4), Conditions 1, 3 and 4, Theorems 2, 3 and 4, and Corollaries 1 and 2; Meinshausen & Bühlmann Sec. 2.2; and Narisetty & He Condition 4.4.
- **The seven PARTLY verdicts are wording problems.** Each one overstates a scope or uses a wrong label, and each takes a one-clause fix that keeps the brief's reasoning:
  1. C14: the ASI run lengths come from Liang et al.'s code, not Griffin et al.
  2. C26: "neither is weaker".
  3. C27: Bickel et al.'s 1/log n floor is from a remark.
  4. C31: Wainwright's result holds for standard Gaussian designs only.
  5. C33: Narisetty & He's condition 4.4 is named "Identifiability", not a signal condition.
  6. C36: Grünwald & van Ommen's misspecification is heteroskedasticity.
  7. C44: Song & Liang's "converse" is an unproved remark, not their discussion.
- **C11 and C12 (added later).** The open sources had no copy of Raftery, Madigan & Hoeting (1997) or Zellner & Siow (1980), so the owner supplied both PDFs. A sixth verifier (V6) then checked C11 and C12 against them. Both are SUPPORTED, and neither needs a wording change.
- **Reference entries:** see the last section.

## Proposed fixes (PARTLY verdicts only)

| ID | Where (v5) | Proposed fix | Kind |
|---|---|---|---|
| C14 | `simulation.tex:28-30`, p. 1 | Replace "with their code and their settings for this design (…)" with: "with their code and their prior for this design ($\Normal(0,9\sigma^2)$ priors on the active coefficients, prior expected model size $10$), run as in the code of \citet{LiangLivingstoneGriffin2022} for this design: $25$ chains of $6{,}000$ iterations, the first $2{,}000$ discarded". | correct the citation |
| C26 | `backing/A4.tex:9`, p. 6 | Replace "The two conditions differ, and neither is weaker." with: "The two conditions differ and are not nested in general: Condition 1 is an absolute bound at one scale, for up to $\bar r_n$ predictors; ours is scaled by the variance, for every $t$, for up to $c\log n$ predictors." (Alternative: "For standardised predictors, at most $c\log n$ of them, ours implies Condition 1.") | re-justify |
| C27 | `backing/A5.tex:7-8`, p. 6 | Replace "\citet{BickelRitovTsybakov2009} and \citet{NarisettyHe2014} use sample floors of order $1/\log n$ and $p^{-\kappa}$" with: "\citet[Sec.~4]{BickelRitovTsybakov2009} allow a sample floor of order $1/\log n$ on groups of size $s\log n$ (with bounded largest eigenvalues), and \citet{NarisettyHe2014} one of order $p^{-\kappa}$". | correct the citation |
| C31 | `backing/A7p.tex:15-16`, p. 7 | Replace "…uniformly over the unknown support locations, for Gaussian designs, when $p$ grows polynomially \citep{WainwrightIT2009}" with: "…for i.i.d.\ standard Gaussian designs and a support drawn at random \citep[Thm.~2]{WainwrightIT2009}; with $p$ polynomial in $n$, $\log(p/\sz)$ is of the order of $\log p$". | correct the scope |
| C33 | `backing/A7p.tex:19`, p. 7 | Change "the signal condition~4.4 of \citet{NarisettyHe2014}" to "condition~4.4 of \citet{NarisettyHe2014}, which they call identifiability and which also bounds the signal from below". | correct the label |
| C36 | `backing/A9p.tex:13-15`, p. 8 | Change "misspecification of the error law can make Bayesian linear regression overfit, as \citet{GrunwaldVanOmmen2017} show empirically" to "misspecified noise, such as noise whose variance depends on the predictors, can make Bayesian linear regression overfit, as \citet{GrunwaldVanOmmen2017} show empirically". | correct the scope |
| C44 | `misspec_discussion.tex:33-35`, p. 10 | Replace "their discussion states the converse for true predictors among the candidates" with: "a remark after their Corollary~2 asserts, without proof, the same for the true predictors among the candidates: such a predictor is selected if and only if its coefficient in the projection is nonzero". | correct the citation |
| S10 | `scaling.tex` comment (line 131 @ `aa5bd26b`, line 162 @ `014fe473`) | In the comment, write "generator of Griffin et al. Sec. 4.1, unchanged; their grid stops at p = 5000, so p = 10^6 extends it". The printed text needs no change, because it says "the design of Section 1 … with $p=10^6$". | comment only |

Optional precision edits on SUPPORTED rows, none of them needed:
- **C02:** the brief cites YWJ "Sec. 3.4.1", which is checked only in arXiv v1, and the journal version could not be fetched openly. Write "(Sec. 3.4.1 of the arXiv version)" or drop the section number.
- **C10:** add "run with its MCMC option" so that no reader takes BAS's sampling-without-replacement algorithm to be MC3.
- **C21:** add "($p<bn$, $b<1$, with unknown variance)".
- **C25:** "variance" → "standard deviation".
- **S01:** the page reference should read "pp. 5–6 of the IMS reprint".

## Audit table: prose attributions

Brief locations give the file under `Docs/Writing/advisor_brief/sections/` at `aa568f5d`, then the page of the brief. Quotes are verbatim; mathematical notation is written in plain characters where the PDF text layer loses it.

| ID | Brief location | What the brief says | Source and page | Verbatim quote | Verdict | Fix |
|---|---|---|---|---|---|---|
| C01 | simulation.tex:8, p. 1 | The design follows Griffin et al. (2021), Sec. 4.1 and Table 1 | Griffin et al., Biometrika advance-access copy, printed p. 11 (Sec. 4.1) and p. 12 (Table 1); same numbers in arXiv v3 | "4.1. Simulated data. We consider the simulated data example of Yang et al. (2016)." | SUPPORTED | — |
| C02 | simulation.tex:8-9, p. 1 | Griffin's design is adapted from YWJ Sec. 3.4.1 | Griffin p. 11; YWJ arXiv v1, printed p. 11, Sec. 3.4.1 "Comparison of mixing times" | Griffin: "We consider the simulated data example of Yang et al. (2016)." YWJ: "Correlated design: … Σjk = e^{−\|j−k\|}"; "β∗ = SNR sqrt(σ² log p / n) (2, −3, 2, 2, −3, 3, −2, 3, −2, 3, 0, ···, 0)" | SUPPORTED. Griffin change ρ and the (n,p) grid, so "adapted" is right. The section number is verified in arXiv v1 only. | optional: "(Sec. 3.4.1 of the arXiv version)" |
| C03 | simulation.tex:9-10, p. 1 | Liang et al. (2022) use the same design up to p = 50,000 | Liang et al., journal (Stat. Comput. 32:84), "Page 14 of 52", Sec. 5.1 | "We consider the data generation model introduced by Yang et al. (2016), and replicated in simulation studies conducted by Griffin et al. (2021) … Σij = 0.6^\|i−j\| … three choices of p, namely 500, 5000 and 50,000." | SUPPORTED | — |
| C04 | simulation.tex:10-14, p. 1 | Rows N_p(0,Σ), Σjk = 0.6^\|j−k\|, σ² = 1, β∗ = SNR·sqrt(log p/n)·(2,−3,2,2,−3,3,−2,3,−2,3,0,…) | Griffin printed p. 11 | "e ∼ N(0, σ²I) for σ² = 1. The first 10 regression coefficients are nonzero"; "β⋆ = SNR × (σ² log p / n)^{1/2} (2, −3, 2, 2, −3, 3, −2, 3, −2, 3, 0, . . . , 0)"; "Σjk = ρ^\|j−k\|. In our examples we use the value ρ = 0.6" | SUPPORTED | — |
| C05 | simulation.tex:15-17, p. 1 | The grid of Griffin Table 1: SNR ∈ {0.5,1,2,3}; (n,p) ∈ {(500,500),(500,5000),(1000,500),(1000,5000)} | Griffin printed p. 12, Table 1 | Table 1 header: "SNR 0.5 1 2 3"; rows "(500, 500) … (500, 5000) … (1000, 500) … (1000, 5000)" | SUPPORTED | — |
| C06 | simulation.tex:23, p. 1 | lasso (Tibshirani 1996) | JRSSB 58, printed p. 267 (scan) | "We propose a new technique, called the lasso, for 'least absolute shrinkage and selection operator'." | SUPPORTED | — |
| C07 | simulation.tex:23, p. 1 | glmnet (Friedman et al. 2010) | JSS 33(1), printed p. 2 | "We provide a publicly available package glmnet (Friedman et al. 2009) implemented in the R programming system" | SUPPORTED | — |
| C08 | simulation.tex:24-25, p. 1 | SCAD (Fan & Li 2001), a = 3.7 | JASA 96, printed pp. 1350–1351, 1356 | "We call this penalty function the smoothly clipped absolute deviation (SCAD) penalty."; "the choice of a = 3.7 is very reasonable" | SUPPORTED | — |
| C09 | simulation.tex:24, p. 1 | ncvreg (Breheny & Huang 2011) | AoAS 5(1), arXiv copy, p. 2 | "We provide implementations of these algorithms through the publicly available R package, ncvreg" | SUPPORTED | — |
| C10 | simulation.tex:25, p. 1 | BAS (Clyde et al. 2011) | preprint, p. 1 (abstract) and p. 22 | "we introduce a Bayesian adaptive sampling algorithm (BAS) … The algorithm is implemented in the R package BAS available at CRAN." | SUPPORTED | optional: "run with its MCMC option" |
| C11 | simulation.tex:25-26, p. 1 | MC3 sampler (Raftery et al. 1997) | Raftery, Madigan & Hoeting 1997 (JASA journal version), Sec. 4.2, printed p. 182 / PDF p. 5; abstract, printed p. 179 / PDF p. 2 | "we adopt the MCMC model composition (MC3) methodology of Madigan and York (1995) … we define a neighborhood nbd(M) for each M ∈ M that consists of the model M itself and the set of models with either one variable more or one variable fewer than M. … accepted with probability min{1, Pr(M'\|D)/Pr(M\|D)}." The abstract says they apply MC3 "to linear regression models". | SUPPORTED. The paper describes MC3 for linear regression and credits Madigan & York (1995) with it. The brief does not say they invented it. | None. Optional: also cite Madigan & York (1995). |
| C12 | simulation.tex:26, p. 1 | Zellner–Siow prior (Zellner & Siow 1980) | Zellner & Siow 1980 (scan of the journal pages), eq. (3.7b), printed p. 591 / PDF p. 7 | "the prior pdf for β given σ is in the form of a k-dimensional multivariate Cauchy probability density function with zero location vector and matrix X'X/n" | SUPPORTED. This is the Zellner–Siow Cauchy prior. The paper builds it for testing β = 0 against β ≠ 0. Using it as the prior on the coefficients of each model in variable selection is the later standard use, which BAS implements. | None. |
| C13 | simulation.tex:27, p. 1 | SuSiE (Wang et al. 2020) with L single effects | JRSSB 82, early-view copy, pp. 7, 25 | "introduce multiple single-effect vectors b1, …, bL and construct the overall effect vector b as the sum of these single effects"; "SuSiE is implemented in the R package susieR" | SUPPORTED | — |
| C14 | simulation.tex:28-30, p. 1 | ASI with Griffin's "code and their settings for this design": N(0,9σ²), prior size 10, 25 chains of 6,000 iterations, first 2,000 discarded | Griffin printed p. 11 (prior) and p. 12 (Table 1: 5 and 25 chains). The 6,000 and 2,000 are in the authors' PARNI repository (Liang et al.), in its simulation example for this design. | Griffin: "We use the prior in (1) with Vγ = 9I and h = 10/p, implying a prior mean model size of 10."; Table 1: "5 chains … 25 chains". PARNI `R/simulation/simulation_example.R`, ASI block: "N = 6000, Nb = 2000, … n_chain = 25" | PARTLY. The prior is Griffin's. 25 chains is one of Griffin's two settings. The iteration counts are not in Griffin's paper, supplement or code; they are in Liang et al.'s code. | See fix table. |
| C15 | simulation.tex:48-49, p. 3 | Wilson 95% intervals (Wilson 1927) | JASA 22, printed pp. 209, 211 (scan) | "the criterion … (p0−p)² = λ²pq/n … is quadratic in p and may be solved to find p" | SUPPORTED. "95%" is the brief's choice of λ. | — |
| C16 | simulation.tex:100-102, p. 3 | The penalty best for prediction lets many null predictors in (MB 2006, Sec. 2.2) | IMS reprint (arXiv math/0608017), Sec. 2.2, reprint pp. 5–6 (journal pp. probably 1440–1441, not printed) | "It follows from the proof of Proposition 1 that many noise variables are included in the neighborhood estimate with the prediction-oracle solution." | SUPPORTED. Their setting is neighbourhood selection with the oracle penalty. | optional: "tends to let" |
| C17 | simulation.tex:101-102, p. 3 | That penalty is in general not consistent for selection (LLW 2006) | Stat. Sinica 16, printed p. 1273 (abstract) | "We show that, when the prediction accuracy is used as the criterion to choose the tuning parameter, in general these procedures are not consistent in terms of variable selection." | SUPPORTED | — |
| C18 | backing/A1.tex:6-7, p. 5 | A1 is the model of Song & Liang, Gaussian errors and random design, with an intercept added | JRSSB 77, printed pp. 947, 950 | "ε … ∼ Nn(0, σ*²) is Gaussian random error"; "the true probability density of (y, x) is … φ(y; xᵀβ*, σ*) νx(dx) dy" | SUPPORTED | — |
| C19 | backing/A2.tex:5-6, p. 5 | Strict sparsity = condition (4) of Song & Liang, used by Theorems 2 and 3 | printed pp. 950, 953, 956 | "the strict sparsity condition (4) implies that the true model … has a finite model size"; Thm 2: "the model is strictly sparse, i.e. condition (4) holds"; Thm 3: "Assume that all the conditions of theorem 2 hold." | SUPPORTED | — |
| C20 | backing/A2.tex:6, p. 5 | Narisetty & He fix the true model size however large p is | AoS 42, arXiv copy p. 11, Condition 4.3 | "Condition 4.3 (On true model). … the size of the true model \|t\| is fixed." | SUPPORTED | — |
| C21 | backing/A3.tex:8, p. 5 | Johnson & Rossell prove selection consistency for p ≤ n | JASA 107, printed p. 651, Theorem 1 | "Assume further that p ≤ n and that there exist M > c > 0 …"; Cor. 1 (unknown σ²): "p < bn for some b < 1" | SUPPORTED | optional precision |
| C22 | backing/A3.tex:8-9, p. 5 | Song & Liang and Shin et al. allow log p of order n^α, α < 1 | SL printed p. 954 (Cor. 1); SBJ journal printed p. 1064 (Assumption 1) | SL: "Suppose that Pn < exp(Cn^α) for some α ∈ (0, 1)"; SBJ: "Assumption 1. There exists α ∈ (0, 1) such that log p = O(n^α)." | SUPPORTED | — |
| C23 | backing/A3.tex:9-10, p. 5 | In Song & Liang this comes with slower rates | printed p. 954, Cor. 1 | "the convergence rate in theorem 2 can be taken as εn = O{n^{−(1−α)/2} log^{k/2}(n)}" | SUPPORTED | — |
| C24 | backing/A4.tex:7-8, p. 6 | Song & Liang Condition 1 bounds exponential moments of combinations of a few predictors on an absolute scale | printed p. 953 | "Condition 1. There are some constants M > 0 and δ > 0 such that for any subvector of x, … r ≤ r̄n, and \|ai\| ≤ δ …, E exp{(Σ ai xji / r)²} ≤ exp(M)" | SUPPORTED. "A few" is loose, since r̄n may grow. | — |
| C25 | backing/A4.tex:8-9, p. 6 | Rudelson & Zhou scale the bound by the variance of each combination | arXiv v1, p. 5, Def. 1.5 | "Y is ψ2 with a constant α if for every y ∈ R^p, ‖⟨Y, y⟩‖ψ2 … ≤ α‖y‖2" (isotropic Y, so ‖y‖2 is the s.d. of ⟨Y, y⟩) | SUPPORTED | optional: "standard deviation" |
| C26 | backing/A4.tex:9, p. 6 | "The two conditions differ, and neither is weaker" | SL printed p. 953 (Condition 1) vs. brief A4 | (Condition 1, as in C24) | PARTLY. They differ and are not nested in general. But for standardised predictors and at most c log n of them, A4 implies Condition 1 through a short moment-generating-function bound, and the converse fails. A careful reader could object. | See fix table. |
| C27 | backing/A5.tex:7-8, p. 6 | Bickel et al. use a sample floor of order 1/log n | AoS 37, journal printed p. 1712 (after Assumption 2); main condition RE(s,c0) on p. 1710 | "taking s + m = s log n … and assuming that φmax(·) is uniformly bounded by a constant, we get that Assumption 2 is equivalent to φmin(s log n) > c/ log n" | PARTLY. The floor appears only in this remark on a sufficient condition. Their main RE condition uses a fixed κ(s,c0) > 0. | See fix table. |
| C28 | backing/A5.tex:8, p. 6 | Narisetty & He use a sample floor of order p^{−κ} | arXiv copy pp. 11, 17, Condition 4.5 | "Condition 4.5, which only requires the minimum nonzero eigenvalues to be uniformly greater than p_n^{−κ}" | SUPPORTED | — |
| C29 | backing/A6.tex:9-10, p. 6 | YWJ: some upper bound on the signal, in terms of g, is needed; their bound may grow with n | arXiv v1, p. 7, Assumption A, eq. (7a) | "some form of upper bound on the norm ‖β∗‖2 in terms of the g-hyperparameter is required in order to prove Bayesian model selection consistency"; (7a) "‖(1/√n)Xβ∗‖²2 ≤ g σ0² (log p)/n" with g ≍ p^{2α} | SUPPORTED | — |
| C30 | backing/A7p.tex:10-11, p. 7 | A7'(a) is of the same kind as Song & Liang's identifiability Condition 3 | printed p. 955 | "we introduce the following identifiability condition … Condition 3. A predictor xk is said to be identifiable among all other predictors …"; "there does not exist a linear combination of other predictors in X which can mimic it." | SUPPORTED | — |
| C31 | backing/A7p.tex:15-16, p. 7 | sqrt(log p/n) is the order below which no method recovers the support uniformly over locations, for Gaussian designs, when p grows polynomially (Wainwright 2009) | arXiv v2 (journal version not fetched), p. 4, Theorem 2 | "measurement vectors xi drawn in an i.i.d. manner from the standard Gaussian N(0, I_{p×p}) ensemble … support S randomly chosen, uniformly over all (p choose s) subspaces"; "Asymptotically reliable recovery is impossible … n < [C′/(s M²(β∗))] s log(p/s)"; "they apply to completely general scaling of the triplet (n, p, s)" | PARTLY. The order is right. The design is the standard i.i.d. Gaussian, not general Gaussian designs. Polynomial growth is not a condition of the result. | See fix table. |
| C32 | backing/A7p.tex:17-18, p. 7 | log p + ½ log n per predictor is the EBIC penalty with γ = 1 (Chen & Chen 2008) | Biometrika 95, printed p. 761 | "BICγ(s) = −2 log Ln{θ̂(s)} + ν(s) log n + 2γ log τ(Sj), 0 ≤ γ ≤ 1" | SUPPORTED. It matches on the log-likelihood scale, with log C(p,j) ≈ j log p. | — |
| C33 | backing/A7p.tex:18-19, p. 7 | Threshold log(√n ∨ p) in "the signal condition 4.4" of Narisetty & He | arXiv copy p. 11; discussion pp. 15–16 | "Condition 4.4 (Identifiability). There is K > 1+8/δ such that ∆n(K) > γn := 5σ²\|t\|(1 + δ) log(√n ∨ pn)."; "It serves to restrict the magnitude of the correlation between active and inactive covariates, and also to bound the signal to noise ratio from below." | PARTLY. The number and the threshold are right; the label is wrong. | See fix table. |
| C34 | backing/A8.tex:7-9, p. 8 | A8 keeps Song & Liang's fixed subset and the moment condition of Theorem 4 (their Condition 4), and drops their full Gaussian linear model | printed pp. 956–957 | "Condition 4. There is a constant δ > 0 such that for any a … with \|ai\| ≤ δ …, we have E{(aᵀxs)²} < ∞"; "Theorem 4. (posterior consistency for misspecified models). Assume that condition 4 holds for a given subset s." | SUPPORTED | — |
| C35 | backing/A9p.tex:7-9, p. 8 | Equivalence by Cramér's decomposition theorem | Math. Z. 41, printed p. 406, Satz 1 | "Wenn die Summe von zwei unabhängigen nicht-konstanten stochastischen Variablen normal verteilt ist, so ist auch jede Komponente für sich normal verteilt." | SUPPORTED. The brief applies it conditionally on x_C, which it does not say. | optional: "(applied given $x_{\mathcal C}$)" |
| C36 | backing/A9p.tex:13-15, p. 8 | In high dimension, misspecification of the error law can make Bayesian linear regression overfit; Grünwald & van Ommen show it empirically | Bayesian Analysis 12, journal printed pp. 1069–1070, 1072 | "We empirically show that Bayesian inference can be inconsistent under misspecification … We use the standard linear model, which assumes homoskedasticity, whereas the data are heteroskedastic (though, significantly, there are no outliers)."; "Standard Bayes overfits" | PARTLY. "Empirically", "high dimension" and "overfit" are right. The misspecification is heteroskedasticity, not a non-Gaussian error law. | See fix table. |
| C37 | backing/A10.tex:5-6, p. 8 | A10 is automatic for a fixed candidate set, as in Song & Liang | printed p. 956; supplement p. 7 | "X_s contains only s = \|s\| < Pn predictors"; supplement: "Since the number of predictors s is fixed, there are only a fixed number of possible models" | SUPPORTED | — |
| C38 | misspec_discussion.tex:9, 15-16, p. 10 | Table compares Song & Liang Theorem 4 and Corollary 2 (misspecified models) | printed p. 957 | "Theorem 4. (posterior consistency for misspecified models)"; "Corollary 2. Assume that the conditions of theorem 4 hold." | SUPPORTED | — |
| C39 | misspec_discussion.tex:21-22, p. 10 | Their true law: Gaussian linear in all predictors, Gaussian errors, predictors with finite second moments; true predictors left out | printed pp. 947, 956–957 | "Assume that X_s does not include all of the true predictors of model (1). Therefore, the model y = X_s β_s + ε is misspecified."; Condition 4: "E{(aᵀxs)²} < ∞" | SUPPORTED | — |
| C40 | misspec_discussion.tex:23, p. 10 | Target is the KL projection f0 on the Gaussian linear laws of the subset | printed pp. 956–957 | "Let f0 denote the minimization point of the Kullback–Leibler divergence in P_s"; "f0 = φ(y; β0ᵀxs, σ0) ν(xs)" | SUPPORTED | — |
| C41 | misspec_discussion.tex:25, p. 10 | Fitted law consistent at f0, almost surely | printed p. 957, eq. (18) | "π[{f ∈ P_s : d(f0, f) > ε}\|D_n^s] → 0, almost surely" | SUPPORTED | — |
| C42 | misspec_discussion.tex:26, p. 10 | Target support included, in probability | printed p. 957, Cor. 2 | "π(s̃ ⊂ ξ\|D_n^s) →p 1" | SUPPORTED | — |
| C43 | misspec_discussion.tex:31-32, p. 10 | Their Theorem 4 keeps the Gaussian linear model for the full set; the only misspecification is missing true predictors | printed p. 956 | "Assume that X_s does not include all of the true predictors of model (1). Therefore, the model y = X_s β_s + ε is misspecified." | SUPPORTED | — |
| C44 | misspec_discussion.tex:33-35, p. 10 | "their discussion states the converse for true predictors among the candidates" | printed p. 957, remark after Cor. 2 (Sec. 2.3), not their Sec. 7 "Discussion" | "For any true predictor xt with t ∈ t ∩ s, it will be asymptotically selected under this criterion if and only if β0,t ≠ 0" | PARTLY. The passage exists, but it is a remark asserted without proof, and it is not in their discussion section. | See fix table. |

## Source comments (LaTeX `%` lines that claim a source or quote)

| ID | Location | Claim | Verdict and evidence | Fix |
|---|---|---|---|---|
| S01 | simulation.tex:84-88 | MB 2006 Sec. 2.2 quotes; "p. 6 of the IMS reprint" | SUPPORTED. Both sentences are verbatim on reprint p. 6. The λ_cv sentence ("An estimate of λoracle is obtained by the cross-validated choice λcv.") is on p. 5. | "pp. 5–6" |
| S02 | simulation.tex:89-90 | LLW 2006 abstract quote, p. 1273 | SUPPORTED. Verbatim on printed p. 1273. | — |
| S03 | simulation.tex:91-95 | LLW prove their result for orthogonal designs and a two-predictor correlated case | SUPPORTED. Abstract p. 1273: "the design matrix is orthogonal … also shown to hold for two-dimensional problems with general correlated design matrices"; Thm 4.1 is on p. 1280. | — |
| S04 | theory_results.tex:10-11 | The misspecification table covers their Theorem 4 and Corollary 2 | SUPPORTED (see C38). | — |
| S05 | misspec_discussion.tex:3; assumptions_backing.tex:11-12 | "cite-audited wording" | A process claim, not a source claim. This audit finds 4 wording flaws in that text (C26, C27, C31, C33), plus 2 in text added later (C36, C44). | Update the comment once the fixes are ruled on. |
| S06 | refs.bib:14 | "Book chapter; no DOI exists. Fields as in the published volume." | Orphaned: it sits above YangWainwrightJordan2016, a journal article with a DOI. See the reference-entry section. | Delete. |
| S07 | refs.bib:185 | GvO "chosen from the citing context in 03_theory.tex (… EBIC, signal-to-log p ratio); Lead 3 to confirm" | The entry is correct for the paper cited in C36. The comment is stale. | Delete. |
| S08 | refs.bib:38 | LiangLivingstoneGriffin2022 "Article number 84 (no page range)" | See the reference-entry section. | — |
| S09 | refs_extra.bib:2 | "Crossref has no DOI for the Statistica Sinica entry" | See the reference-entry section. | — |
| S10 | scaling.tex comment (line 131 @ aa5bd26b; line 162 @ 014fe473) | "Griffin et al. Sec. 4.1 … n 500, p 10^6" | PARTLY. The generator is Griffin Sec. 4.1, but their p stops at 5000 (Table 1), so p = 10^6 is an extension. √(log 10^6/500) = 0.16623 checks. | See fix table. |

## Reference entries (refs.bib, refs_extra.bib)

All 24 entries were checked against Crossref (`api.crossref.org`) and against the first page of each PDF we hold.
- **DOIs.** All 23 DOIs resolve to the right paper. The one entry with no DOI is LengLinWahba2006.
- **Errors.** There is no wrong author, year, journal, volume or page range.
- **refs_extra.bib.** Its two entries are byte-identical to their refs.bib copies.
- **Printed list.** The bibliography in the built brief renders correctly, including the diacritics, "van Ommen" and "Article 84".

| Entry | Finding | Verdict | Fix |
|---|---|---|---|
| GriffinLatuszynskiSteel2021 | The title has "Adaptive" capitalised after the colon. The journal title has lowercase "adaptive"; the capital comes from the arXiv title. | MINOR | "…: adaptive {M}arkov chain…" |
| LengLinWahba2006 | Crossref has no record of the paper, so no DOI exists, as the refs_extra.bib comment says (S09). Volume 16 and pages 1273–1284 match the PDF. Issue 4 is not printed on the PDF and could not be confirmed. | MINOR (unconfirmed issue) | Confirm the issue number on the journal site, or drop `number`. |
| refs.bib:14 comment (S06) | "Book chapter; no DOI exists" belongs to an entry of the paper's bibliography that the brief does not cite. `scripts/subset_bib.py` drops the entry but keeps its comment, which then lands above YangWainwrightJordan2016, a journal article with a DOI. | Orphaned comment | Delete the line, and make subset_bib.py drop a comment together with its entry. |
| refs.bib:38 comment (S08) | "Article number 84 (no page range)" is right: Crossref gives article 84, issue 5, and no pages. | OK | — |
| refs.bib:185 comment (S07) | A stale internal note; the entry itself is correct. | Stale | Delete. |
| ShinBhattacharyaJohnson2018 | Crossref's own record has garbled authors and no volume, issue or pages. The bib matches the journal PDF. | OK | Do not "correct" it to Crossref. |
| The other 20 entries | Authors, year, title, journal, volume, issue, pages and DOI all agree with Crossref and the PDF. ZellnerSiow1980 and RafteryMadiganHoeting1997 were checked against Crossref first and then against the owner's PDFs (V6). Every Raftery et al. field matches the publisher's cover page. For Zellner & Siow the scan confirms the authors, the title and pp. 585–603. It has no journal header, so the journal, volume, issue, year and DOI rest on Crossref alone. | OK | — |

## Sources and versions used

- **Journal or published versions:**
  - Song & Liang 2015, with its supplement
  - Chen & Chen 2008
  - Johnson & Rossell 2012
  - Leng, Lin & Wahba 2006
  - Fan & Li 2001
  - Friedman et al. 2010
  - Tibshirani 1996 (scan)
  - Wilson 1927 (scan, JSTOR copy)
  - Cramér 1936
  - Grünwald & van Ommen 2017
  - Liang et al. 2022
  - Shin et al. 2018
  - Bickel et al. 2009
  - Griffin et al. 2021 (advance-access copy, paginated 1–17; numbering checked against arXiv v3)
- **IMS reprints on arXiv, carrying the journal header:** Meinshausen & Bühlmann 2006, Narisetty & He 2014, Breheny & Huang 2011.
- **Preprints only:**
  - Yang, Wainwright & Jordan 2016 (arXiv v1, 2015)
  - Wainwright 2009 (arXiv v2, 2007)
  - Rudelson & Zhou 2013 (arXiv v1)
  - Clyde et al. 2011 (preprint)
  - Wang et al. 2020 (early-view copy)

  Their section and condition numbers are checked in those versions only.
- **Supplied by the owner:**
  - Raftery, Madigan & Hoeting 1997: the JASA journal version.
  - Zellner & Siow 1980: a scan of the journal pages, printed pp. 585–603.

## Method and agents

- **Inventory and spot checks:** the task lead, Opus 5.5.
  - The lead spot-checked all eight PARTLY verdicts (C14, C26, C27, C31, C33, C36, C44 and S10) against the PDFs or code.
  - For C14, the lead found the source of the run lengths in the authors' PARNI repository.
- **PDF fetching:** one Sonnet 5.5 worker.
- **Verification:** six fresh Sonnet 5.5 verifiers, none of them the fetcher:
  - V1: Song & Liang
  - V2: the design papers
  - V3: the theory papers
  - V4: the methods and lasso papers
  - V5: the reference entries against Crossref
  - V6, added later: C11 and C12, checked against the PDFs the owner supplied
- **Account:** every agent ran on the Claude Work account (provider instance `claudeAgent`).
