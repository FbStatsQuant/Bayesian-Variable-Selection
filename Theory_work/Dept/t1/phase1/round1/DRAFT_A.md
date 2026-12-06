# Theorem 1 and Corollary 2(i) — phase 1, round 1, Prover A

## 1. Proposed statements

Write $D_n=((x_i,y_i))_{i=1}^n$, where $x_i\in\mathbb R^p$ is in original units and $p$ is the raw dimension. The law may depend on $n$. Under A1 the true joint law $f^*$ has marginal $P_x$ and conditional density $\phi(y;\alpha^*+x^\top\beta^*,\sigma_*^2)$, where $\phi$ denotes the normal density. Put $S_0=\operatorname{supp}\beta^*$, $s_0=|S_0|$ and $\zeta_j=(x_j-Ex_j)/\operatorname{sd}(x_j)$.

Use the exact posterior of the method in signed Theorem 2 §1.1. Drop sample-constant columns, write $p_{\rm ret}$ for the number retained, and centre and scale each retained predictor and the response to squared norm $n-1$. Write $X,\tilde y$ for these standardised data. On $|S|\le K=\min(p_{\rm ret},\lfloor n/2\rfloor)$ the model prior is proportional to $1/\binom{2p_{\rm ret}-1}{|S|}$ (truncated Beta–Bernoulli with mixing law $\mathrm{Beta}(1,p_{\rm ret})$). The working likelihood is $N_n(X_S\theta,vI_n)$ for $\tilde y$, with $\theta\mid S,v\sim N(0,nv(X_S^\top X_S+I)^{-1})$ and $v\sim\mathrm{IG}(0.01,0.01)$. Map each draw to slope $\beta$ and variance $\sigma^2$ in original units, filling excluded coefficients with zero. Its fitted joint law $f$ has marginal $P_x$ and conditional density $\phi(y;\bar y+(x-\bar x)^\top\beta,\sigma^2)$. Write $d_H^2(f,g)=1-\int\sqrt{(df/d\nu)(dg/d\nu)}\,d\nu$ for any common dominating measure. This includes discrete designs. $P^*$ denotes the sampling law and $\Pi$ the posterior. A constant response or $p_{\rm ret}<2$ counts as a failure in each outer probability.

**Theorem 1 (consistency of the fitted density and control of model size).** Assume A1–A6 in §2. For fixed $(s,A,L,c_\psi,\bar\kappa)$ there are fixed $c_H>0$, $M_0\ge1$ and $C_1>0$ such that for every fixed $M\ge M_0$ and all $n\ge n_0(M)$,
$$
 P^*\!\left[\Pi\!\left\{d_H(f,f^*)>\epsilon_n\ \text{or}\ |S|>s_0+C_1M
                       \mid D_n\right\}>n^{-c_HM}\right]\le n^{-c_HM},
 \qquad \epsilon_n=\sqrt{M\log n/n}. \tag{1}
$$
One may take $C_1=C'_\star/C_\star^2$ from §3, depending only on $(s,A,c_\psi,\bar\kappa)$. The choices of $c_H,M_0,n_0(M)$ are those of the locked density bound. Write $C_q=2(s(A+2)+4)/\log 2$. At level $M$ the design window is $q_n(M)=\min(p,\lceil C_q M\log n\rceil)$. The onset $n_0(M)$ may depend on the sequence of laws through the larger A4–A5 onset at $c=C_qM+1$. It also enforces $n\ge3$, $n\ge2s$ and $M\log n\le\sqrt n$.

Thus, with sampling probability at least $1-n^{-c_HM}$, posterior mass at least $1-n^{-c_HM}$ is on draws that meet **both** bounds. At fixed $M$ the radius shrinks and the allowed excess model size stays fixed. The result covers $s_0=0$ and arbitrarily small nonzero effects. The size bound concerns the number of included predictors. The signed selection theorem separately treats their identities.

**Corollary 2(i) (density and size for a prespecified candidate set).** Fix $\mathcal C=\mathcal C_n$ before sampling with $2\le|\mathcal C|\le n^A$, $A\ge1$ fixed. For the population regression on $(1,x_{\mathcal C})$, let $(\alpha_{\mathcal C},\beta^{\mathcal C})$ minimise $E(y-\alpha-x_{\mathcal C}^\top b)^2$ over $(\alpha,b)$, and let $\sigma_{\mathcal C}^2$ be the minimum. Put $S_0^{\mathcal C}=\operatorname{supp}\beta^{\mathcal C}$. Assume A9′ and A10, and A4–A6 evaluated at $(x_{\mathcal C},\beta^{\mathcal C},\sigma_{\mathcal C}^2)$. Under A9′ the true joint law of the measured pair is
$$
 f_0(dx_{\mathcal C},dy)=P_{x_{\mathcal C}}(dx_{\mathcal C})\,
       \phi(y;\alpha_{\mathcal C}+x_{\mathcal C}^\top\beta^{\mathcal C},\sigma_{\mathcal C}^2)\,dy.
$$
Fit the same posterior using only $D_n^{\mathcal C}=((x_{\mathcal C,i},y_i))_{i=1}^n$, including the same retention and failure convention within the candidates. With the constants and onset of (1) evaluated for this problem ($s=s_{\mathcal C}$ and $p=|\mathcal C|$), for every fixed $M\ge M_0$ and all $n\ge n_0(M)$,
$$
 P^*\!\left[\Pi\!\left\{d_H(f,f_0)>\epsilon_n\ \text{or}\ |S|>|S_0^{\mathcal C}|+C_1M
                    \mid D_n^{\mathcal C}\right\}>n^{-c_HM}\right]\le n^{-c_HM}. \tag{2}
$$
Here the fitted joint law uses $P_{x_{\mathcal C}}$. The centring of the size threshold uses the actual projected support, including the empty support. The fixed bound $s_{\mathcal C}$ enters the constants. Full-design A4 and A5, when available, imply their candidate versions on restriction. Full-model A1 and A6 imply candidate A6 with the same $\bar\kappa$, since projection decreases the signal variance and increases the residual variance (Lemma R-M1(e)).

## 2. Assumptions and credibility

Theorem 1 uses L-01 through L-06. Corollary 2(i) uses L-09 to supply candidate L-01, L-10 to supply candidate L-02, and uses L-03 through L-06 on the candidates. L-07 (selection) and L-08 (fixed candidate law) are outside these two statements. There are zero NEW and zero CHANGES tags. The prior, scaling and exceptional data convention specify the posterior and the probability being bounded. The proof events and $C_1$ are derived quantities.

**uses L-01** — **A1 (Gaussian linear model).** The pairs $(x_i,y_i)$ are i.i.d. copies of $(x,y)$, and $y=\alpha^*+x^\top\beta^*+\varepsilon$ with $\varepsilon\sim N(0,\sigma_*^2)$ independent of $x$ and $\sigma_*^2>0$. The quantities $\alpha^*,\beta^*,\sigma_*$ and $P_x$ may depend on $n$.

**uses L-02** — **A2 (Sparsity).** $s_0\le s$ for a fixed integer $s\ge0$. $s_0$ may vary with $n$ inside $\{0,\dots,s\}$; constants are maxima over this range.

**uses L-03** — **A3 (Dimension).** $2\le p\le n^A$ for a fixed $A\ge1$.

**uses L-04** — **A4 (Sub-Gaussian predictors).** Every predictor has positive finite variance. There is a fixed $L\ge1$ such that, for every fixed $c>0$, there is $n_c$ with $E\exp(t\,w^\top\zeta)\le\exp\{L^2t^2\operatorname{Var}(w^\top\zeta)/2\}$ for all $n\ge n_c$, every $t\in\mathbb R$ and every $w\in\mathbb R^p$ supported on a set of at most $c\log n$ predictors.

**uses L-05** — **A5 (No near-exact collinearity).** There is a fixed $c_\psi>0$ such that, for every fixed $c>0$, there is $n_c$ with $n\,\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge c_\psi$ for all $n\ge n_c$ and every nonempty set $T$ of at most $c\log n$ predictors.

**uses L-06** — **A6 (Bounded signal-to-noise ratio).** There is a fixed $\bar\kappa>0$ with $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\,\sigma_*^2$.

**uses L-09** — **A9′ (Gaussian residual given the candidates), replaces A9.** For a candidate set $\mathcal C=\mathcal C_n$ that is fixed before the data are seen, the pairs $(x_{\mathcal C,i},y_i)$ are i.i.d., $\operatorname{Var}(x_{\mathcal C})$ is nonsingular, and the residual $\varepsilon_{\mathcal C}=y-\alpha_{\mathcal C}-x_{\mathcal C}^\top\beta^{\mathcal C}$ is $N(0,\sigma^2_{\mathcal C})$ and independent of the whole vector $x_{\mathcal C}$, with $\sigma^2_{\mathcal C}>0$.

**uses L-10** — **A10 (Sparse pseudo-true model).** $|S_0^{\mathcal C}|\le s_{\mathcal C}$ for a fixed integer $s_{\mathcal C}\ge0$.

### Credibility routes and Sonnet source locators

The following are the routes already recorded as passed in the main ledger, with the scope of each comparison. Source locators refer to the indicated versions. The verifier records are T2 phase 1 round 1, items 1, 3, 9–11 and 15, Cor3 phase 1 round 1, items 6–7, Cor3 round 2, V-A5b, and B1 phase 1 round 2, V-L10. The round-1 prover submits these as existing evidence for the judge. Every row has a Fundamental or Literature route. No row relies on the Empirical route, so there is no experiment or pass threshold to set.

| Row | Route and scope | Source for Sonnet |
|---|---|---|
| L-01 | Fundamental. Independent Gaussian noise in a linear mean defines the likelihood under correct specification. The i.i.d. pairs specify the sampling law. | Song & Liang (2015), model (1) and density (2), pp. 947, 950, support the random-design model. [Journal](https://doi.org/10.1111/rssb.12095) |
| L-02 | Literature. A fixed upper bound on the true support has the same sparsity order. Our proof takes a maximum over $0,\ldots,s$. | Song & Liang (2015), strict sparsity (4), p. 950. Narisetty & He (2014), Condition 4.3, arXiv v1 p. 11. [Song & Liang](https://doi.org/10.1111/rssb.12095), [Narisetty & He](https://doi.org/10.1214/14-AOS1207) |
| L-03 | Fundamental. Polynomial raw dimension defines the chosen high-dimensional regime. The lower endpoint gives the two-column proof domain. | The protocol explicitly gives $p\le n^A$ as its example. A wider comparator is Song & Liang (2015), supplement, Corollary S1, p. 16. [Journal](https://doi.org/10.1111/rssb.12095) |
| L-04 | Literature, by implication from a stronger class. For $x=m+Bu$ with centred isotropic $u$ uniformly sub-Gaussian in every direction and positive coordinate variances, put $D=\operatorname{diag}(\operatorname{sd}x_j)$ and $a=B^\top D^{-1}w$. Then $w^\top\zeta=a^\top u$ has variance $\\|a\\|^2$. The centred sub-Gaussian moment equivalence gives A4 with a fixed $L$ on all directions. Centring is required for the mgf implication. | Rudelson & Zhou (2013), Definition 1.5 and Theorem 1.6, v1 pp. 5–6. Vershynin (2018), *High-Dimensional Probability*, Proposition 2.5.2, first-edition draft dated May 20, 2024, pp. 24, 27. [Rudelson & Zhou](https://arxiv.org/abs/1106.1151v1), [Vershynin](https://doi.org/10.1017/9781108231596) |
| L-05 | Literature, by implication from a stronger population condition. For centred predictors the Riesz bounds give covariance floor $\rho_*$ and coordinate variances at most $\rho^*$. Standardising gives correlation floor $\rho_*/\rho^*$ on every finite subset. A5 permits the floor to decay as $1/n$ on the stated windows. | Zhang & Huang (2008), (4.5) and the centring in Proposition 2, arXiv v1 p. 14. [Paper](https://arxiv.org/abs/0808.0967v1) |
| L-06 | Literature, same form after unit-noise rescaling. In A1, $\operatorname{Var}(y)/\sigma_*^2=1+\operatorname{Var}(x^\top\beta^*)/\sigma_*^2$. With fixed positive noise variance a bounded response variance is exactly a bounded SNR. L-SCALE allows row-dependent noise scale here. | Fan & Lv (2008), Conditions 2–3, arXiv v2 pp. 24–25, used p. 30. The comparison concerns the response-variance clause. [Paper](https://arxiv.org/abs/math/0612857v2) |
| L-09 | Fundamental. This specifies a correct Gaussian linear likelihood for the measured pairs. Prespecification defines the sampling design. Nonsingular candidate covariance identifies the projected coefficient and support, even when the design window is smaller than the candidate set. The candidates can themselves be non-Gaussian. | An example follows by conditioning a joint Gaussian design with independent Gaussian linear noise. Wainwright (2009), Lasso paper, §§3–3.1, arXiv v1 p. 8 supplies the full model. The candidate implication is derived by Gaussian conditioning. [Paper](https://doi.org/10.1109/TIT.2009.2016018) |
| L-10 | Literature. The fixed bound has the form of L-02 applied to the projection. Bühlmann & van de Geer impose sparsity on this same projection, allowing growing support. Full-model sparsity alone does not imply candidate sparsity. For example, with one omitted active predictor and positively equicorrelated Gaussian covariates, its projection can use every candidate (ledger Note 4). | Song & Liang (2015), (4), p. 950 for the fixed-bound form. Bühlmann & van de Geer (2015), (A5)(b), arXiv v1 p. 5 for the target. [Song & Liang](https://doi.org/10.1111/rssb.12095), [Bühlmann & van de Geer](https://arxiv.org/abs/1503.06426v1) |

## 3. Proof sketch and the origin of the size clause

Source pins below are relative to `Theory_work/`. **D** = `Dept/wave2/D/PROOF.md` v1.1, SHA-256 prefix `917441014785cc60`. **M** = `Dept/wave2/M/PROOF.md`, prefix `92a063a7dd52b1b4` (both pinned at `97b9b890`). **DIST** = `Wave3/W3-DIST/lemmas/DIST12.md`, §§D.1–D.5, DIST-1 (1.1), registry `INFRA/registry/claims.tsv` row 484, version 1.0.3. These are the inputs named in `Dept/cor3/phase1/PROPOSAL_FINAL.md` §3.4 on `dept/theory-cor3`. The implication runs from D through M to (2) and thence to Corollary 3.

1. **Set the scale and the window.** D §§3.1–3.3 and §6 Steps 0–2. L-01 gives i.i.d. Gaussian linear observations. L-SCALE removes $\alpha^*$ and divides by $\sigma_*$, preserving $d_H$, the posterior draw probabilities, the model index and the exceptional event. L-02 gives $s_0\le q_n(M)$ and $s_0\le K$ on full retention for $n\ge2s$. Maximise the proof constants over the actual support sizes $0,\ldots,s$. L-03 controls the entropy via $\log p\le A\log n$ (DIST §D.1) and the design failure prefactor. Set $c_\star=1/2$, $C_\star,C'_\star\ge1$ as in D §3.3,
   $$
    c_H=\frac{1}{4C_\star^2},\quad M_0=\max(1,C_\star^2 M_{0\star}),\quad
    t=\frac{M\log n}{C_\star^2},\quad C_1=\frac{C'_\star}{C_\star^2}.
   $$
   The original $n_0(M)=\max(n_0^{\rm A},n_{C_qM+1},n_M)$ works, where $n_0^{\rm A}$ depends only on the fixed parameters and $n_M=\min\{N\ge8:\sqrt N/\log N\ge M\}$. Thus $M_{0\star}\log n\le t\le\sqrt n$.
2. **Produce the design inputs of DIST-1.** D §6 Step 4, `Dept/wave2/shared/L-DES.md` §3 (P$^+$), (i)–(v), and `Dept/a6_snr/BRIDGE.md` Lemma BR. L-04 gives concentration of the sample variances, the sparse empirical quadratic forms and the one true signal direction. On $\mathcal E_{\rm des}^+$ all columns survive. L-05 gives the unnormalised sample Gram floor $g_0=c_\psi/8$ through $q_n(M)$ and the determinant bound (ND) on the required model sizes. L-06 gives $\|\mu\|^2\le2\bar\kappa n$ on the signal event in unit-noise coordinates. Here $\mu$ is the centred signal and $\theta^*$ the corresponding coefficient on the scaled columns. The Gram floor gives $g_0\|\theta^*\|^2\le\|\mu\|^2$ for nonempty truth, and both quantities vanish for empty truth. These are precisely (E) and (C) with $M_E=2\bar\kappa$ and $M_C=16\bar\kappa/c_\psi$. This proves $\mathcal E_{\rm des}^+\subseteq G_t$, where $G_t$ collects the domain, (E), (C) and (ND). The upgraded signal event is what permits the v1.1 SNR assumption.
3. **Keep the entire bad set.** In DIST §D.4 lines 50–64, conditional on the design in $G_t$, Lemma X controls a union of the centred prediction error, the variance error and $|S|>s_0+\lceil32t/\log n\rceil$. L-01 supplies the conditional Gaussian contrasts and the intercept-noise tail (DIST §§D.0, D.2). The sparse transfer event in §§D.1–D.3 converts in-sample error to joint Hellinger error. Outside Lemma X's bad set, $|S|\le s_0+33t/\log n$ since $t/\log n\ge1$; rounding matters here. Hence on the common good event $\mathcal G$ the posterior controls the union
   $$
    \mathrm{Bad}_t=\{d_H>C_\star\sqrt{t/n}\}\ \cup\
                   \{|S|>s_0+C'_\star t/\log n\}.
   $$
   The master constants dominate the instance constants. D §6 Step 3 projects this union onto its first component for the old conclusion. Keeping both components gives exactly the event inside (1), since $C_\star\sqrt{t/n}=\epsilon_n$ and $C'_\star t/\log n=C_1M$.
4. **Account for exceptional data and both probability levels.** By D Lemma D-3.1(a),(b), all columns survive on $\mathcal E_{\rm des}^+$ and $\mathcal N=\{y\ \text{constant}\}$ has probability zero under L-01. By (c2), on $(\mathcal G\cap\mathcal E_{\rm des}^+)\setminus\mathcal N$ the ordinary posterior gives $\mathrm{Bad}_t$ mass at most $e^{-t/2}=n^{-2c_HM}$. This inclusion also covers the proof's larger failure convention, which charges every dropped column. Step 2 above gives $G_t^c\subseteq(\mathcal E_{\rm des}^+)^c$. Applying (c3) and then D §6 Steps 4–5 bounds the outer failure probability by
   $$
    3e^{-t/2}+P^*((\mathcal E_{\rm des}^+)^c)
    \le 3n^{-2c_HM}+5n^A e^{-10^{-5}n/L^4}\le n^{-c_HM}.
   $$
   The design failure enters once. The posterior controls the full union with the original exponent and onset.
5. **Apply (1) to the candidate data.** M §8.1 Lemma R-M1(a) uses L-09 for candidate A1. Part (b) identifies $f_0$ and $S_0^{\mathcal C}$. Part (c) uses L-10 for candidate A2 and $2\le|\mathcal C|\le n^A$ for candidate A3. Candidate L-04, L-05 and L-06 give precisely the inputs of step 2 with these substitutions. Part (d) identifies the posterior dataset by dataset, including the model index and failure convention. Consequently the sampling probability under the original law is exactly the marginal sampling probability of this event on the candidate data. M §8.2(i) now gives (2). This is the Lemma D⁺ display required by Corollary 3 §3.4 at its original threshold.

## 4. Delta for the Lean Department

| Item | Old text or interface | Proposed text or interface |
|---|---|---|
| Theorem 1 witnesses | Fixed $c_H>0,M_0\ge1$ before the law sequence | Carry an additional fixed $C_1>0$ before the law sequence and $M$. Its witness is $C'_\star/C_\star^2$ from the same instance as $c_H,M_0$. |
| Theorem 1 conclusion | Draw event $d_H(f,f^*)>\epsilon_n$ | Draw event $d_H(f,f^*)>\epsilon_n\ \lor\ \|S\|>\|S_0\|+C_1M$, inside the existing single posterior probability. |
| Corollary 2(i) | “The conclusion of Thm D holds” for the candidate posterior with $f_0$ and $s_{\mathcal C}$ in the constants. | Display (2) explicitly, with the candidate witness $C_1$, candidate model index, and actual projected size $\|S_0^{\mathcal C}\|$ in the draw event. |
| Hypotheses and quantifiers | A1–A6 for D. A9′, A10, candidate A3–A6 for M1(i). Fixed $M$ followed by eventual $n$. | Same hypotheses in the same places. The only new witness belongs to the conclusion. Keep $d_H$, $\epsilon_n$, both $n^{-c_HM}$ bounds, $n_0(M)$ and the exceptional-data rule. |

**Baseline.** In `lean/thm1` at `721cbf6f`, `Lean/SmcBvs/ThmD/Statement.lean` documents the old density conclusion, and `ThmD/Proof.lean` declares both `thm_th_dist` and `thm_th_dist_window` with `BoundedSNR tr κbar`. This is the Lean baseline for the delta above. The T1 checkout also has a historical skeleton whose `Statement.lean` still says `BoundedEffects tr bbar`. Relative to that skeleton only, the historical hypothesis change is “positive `bbar` and `BoundedEffects`” → “positive `κbar` and `BoundedSNR`”, with the corresponding constant dependency changed from $\bar b$ to $\bar\kappa$. The signed lock already made that change.

**Proof interface.** In each compiled declaration replace the predicate `epsN M n < dH tr n D S θ v` inside `postProb` by its disjunction with `((tr.S0 n).card : ℝ) + C1 * M < (S.card : ℝ)`. Keep `Exceptional D ∨ …` at the data level and the window companion's uniform `N M` and local design hypotheses. `Dist/Dist1.lean` currently drops size already in `dist1_good`. The underlying `Dist/LemmaX/Defs.lean` predicate `badX` still carries the integer ceiling. Restore the disjunction at that inclusion using $C'_\star\ge33$, then transport it through affine response scaling, which preserves the draw's $S$ and the truth support. A density-only caller follows by posterior monotonicity. The candidate instance uses its own `tr.S0`. This is a statement/proof handoff for after approval.

## 5. Open points and unreachable sources

The mathematical dependency for Corollary 3 is discharged by (2) **if signed**. Until then the pinned Lemma D⁺ in its §3.4 remains the input. The size control requires no new design, signal, empirical, or selection assumption. No theorem-breaking point emerged in the source comparison. Remaining decisions are the phase-1 credibility ruling, ledger cross-check and HQ/adviser sign-off under delegation. No source needed for a row test or for the proof sketch is listed as unreachable in the applicable verifier records.
