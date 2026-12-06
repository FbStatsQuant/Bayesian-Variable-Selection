# Corollary 3. Posterior contraction of the coefficients of the best candidate linear predictor

**Prover A · phase 1, round 1 · provisional.**

## 1. Proposed statement

Write \(x=x_{\mathcal C}\), \(p=|\mathcal C|\), and let \((\alpha_{\mathcal C},\beta^{\mathcal C})\) minimize \(E(y-a-x^\top b)^2\) over \(a,b\). Thus \(\beta^{\mathcal C}=\operatorname{Var}(x)^{-1}\operatorname{Cov}(x,y)\). Put \(u=y-\alpha_{\mathcal C}-x^\top\beta^{\mathcal C}\), \(\sigma_{\mathcal C}^2=Eu^2\), \(T=\operatorname{supp}(\beta^{\mathcal C})\), and \(D=\operatorname{diag}(\operatorname{sd}(x_j):j\in\mathcal C)\). The dimension, law and target in part (b) may depend on \(n\).

On the centered, sample-standardized data the working likelihood is Gaussian with mean \(X_S\gamma_S\) and covariance \(v_{\rm std}I_n\). The slope prior given \(v_{\rm std},S\) is \(N(0,nv_{\rm std}(X_S^\top X_S+I)^{-1})\), and \(v_{\rm std}\sim\operatorname{IG}(0.01,0.01)\). The prior mass of a model is proportional to \(\binom{2p_{\rm ret}-1}{|S|}^{-1}\) on \(|S|\le\min(p_{\rm ret},\lfloor n/2\rfloor)\), where \(p_{\rm ret}\) counts the retained, nonconstant columns.

Let \(b\) denote a slope draw from the exact candidate posterior, mapped back to original predictor and response units and extended by zero on every omitted or dropped coordinate. Write \(\Pi_n=\Pi(\cdot\mid D_n^{\mathcal C})\). A tail probability is assigned the value one on an excluded data set (constant response or fewer than two retained predictors). All sampling probability statements use the law \(P^*\) of the observed pairs. Define the norm
\[
  \|h\|_{\mathcal C}=\frac{\|Dh\|_2}{\sigma_{\mathcal C}}
   =\left(\sum_{j\in\mathcal C}\frac{\operatorname{Var}(x_j)h_j^2}{\sigma_{\mathcal C}^2}\right)^{1/2}.
\]

**(a) Fixed candidates, arbitrary response law.** Under Theorem 3's A8(a), along the single i.i.d. sequence, on one event of \(P^*\)-probability one,
\[
  \Pi_n\!\left(\|b-\beta^{\mathcal C}\|_2>\epsilon\right)\longrightarrow0
       \qquad\text{for every }\epsilon>0 .
\]
Under A8(a,b), for every deterministic \(M_n\to\infty\),
\[
  \Pi_n\!\left(\|b-\beta^{\mathcal C}\|_2>M_n/\sqrt n\right)
        \xrightarrow{P^*}0 . \tag{1}
\]
Both assertions include \(T=\varnothing\). The two norms are equivalent here with constants of the fixed law. A8(a) supplies consistency at every fixed radius. A8(b) supplies the finite score variances used for the stated rate.

**(b) Many candidates.** Under the hypotheses of signed Corollary 2(ii)(b) for the candidate problem, including A9′, \(2\le p\le n^A\), \(1\le |T|\le s_{\mathcal C}\), and both parts of candidate A7′ with \(C_\beta>C_{\rm sel}(s_{\mathcal C},A)\), for every deterministic \(M_n\to\infty\),
\[
   \Pi_n\!\left(\|b-\beta^{\mathcal C}\|_{\mathcal C}>M_n/\sqrt n\right)
        \xrightarrow{P^*}0 . \tag{2}
\]
The multiplier can diverge arbitrarily slowly. Equivalently, for every \(\eta>0\), the probability that the displayed tail exceeds \(\eta\) tends to zero. The usual meaning of a contraction rate \(n^{-1/2}\) here allows a diverging multiplier because the conditional slope distribution itself has nonzero spread at that scale for a nonempty regular model.

**Contribution.** Selection controls the posterior mass of sets of coordinates. Equations (1) and (2) control the magnitudes and signs of the slopes jointly in an explicit norm: on the selected support, estimation has the fixed-dimensional parametric rate, even when the list of candidates grows polynomially. The fixed-radius result in (a) extracts a conclusion already established inside the density proof of Theorem 3. Both rate statements add a coefficient conclusion to the stated selection results. Their extra ingredient is the explicit conditional slope posterior. The target is the best linear predictor using the observed candidates, so an effect can include the contribution of omitted predictors through projection. 

## 2. Assumptions and theorem inputs

The following tags refer to the standing ledger on main. All high-dimensional assumptions refer to the candidate law. Every sign, threshold and fixed constant below has the convention of the signed selection input.

| Part | Ledger tag | Assumption and use |
|---|---|---|
| (a) | **uses L-08(a)** | One i.i.d. sequence with fixed law and fixed candidate set \(2\le p<\infty\). \(Ey^2,E\|x\|_2^2<\infty\), \(\operatorname{Var}(x)\succ0\), \(\sigma_{\mathcal C}^2>0\). Work along \(n\ge2p\). Gives a unique target, eventual retention and invertibility, and Theorem 3(ii)'s inclusion. |
| (a), rate | **uses L-08(b)** | \(E(x_j^2u^2)<\infty\) for every \(j\in\mathcal C\). Gives the square-integrable centered score and licenses Theorem 3(iii)'s exact selection. |
| (b) | **uses L-09** | A9′: candidate set fixed before seeing the data, i.i.d. candidate pairs, nonsingular candidate covariance, \(u\sim N(0,\sigma_{\mathcal C}^2)\) independent of the entire candidate vector, \(\sigma_{\mathcal C}^2>0\). Supplies the candidate version of **L-01**, and the conditional sampling covariance of the score on \(T\). |
| (b) | **uses L-10** | A10: \(|T|\le s_{\mathcal C}\) for a fixed integer \(s_{\mathcal C}\). Supplies the candidate version of **L-02** and bounds the dimension in the conditional spread. The selection input restricts this part to \(|T|\ge1\). |
| (b) | **uses L-03** | Candidate A3: \(2\le p\le n^A\), fixed \(A\ge1\). Used in Corollary 2 and the high-probability design bound. |
| (b) | **uses L-04** | Candidate A4: positive finite marginal variances and a fixed \(L\ge1\). For each fixed \(c>0\), eventually \(E e^{t w^\top\zeta}\le e^{L^2t^2\operatorname{Var}(w^\top\zeta)/2}\) for all \(t\in\mathbb R\) and all \(w\) supported on at most \(c\log n\) coordinates, where \(\zeta=D^{-1}(x-Ex)\). Gives sample scale and Gram control and enters selection. |
| (b) | **uses L-05** | Candidate A5: for a fixed \(c_\psi>0\) and each fixed \(c>0\), eventually \(n\lambda_{\min}(\operatorname{Corr}(x_U))\ge c_\psi\) for all nonempty \(U\) of size at most \(c\log n\). Inherited through Corollary 2(ii)(b). |
| (b) | **uses L-06** | Candidate A6: \(\operatorname{Var}(x^\top\beta^{\mathcal C})\le\bar\kappa\sigma_{\mathcal C}^2\) with fixed \(\bar\kappa>0\). Bounds the response variance and, with the anchored floor, the standardized size of the target. Also used in selection. |
| (b) | **uses L-07(a,b)** | Candidate A7′: put \(j_0=\lceil(2A+1)|T|\rceil+1\). For every \(J\subseteq\mathcal C\setminus T\) with \(|J|\le j_0\), \(\lambda_{\min}\{\operatorname{Corr}(x_{T\cup J})\}\ge\varphi^2\), fixed \(\varphi\in(0,1]\). From its index \(n_\beta\), \(\varphi\min_{j\in T}|\beta^{\mathcal C}_j|D_{jj}/\sigma_{\mathcal C}\ge C_\beta\sqrt{\log(p\sqrt n)/n}\). Both parts enter exact selection, whose theorem takes fixed \(C_\beta>C_{\rm sel}(s_{\mathcal C},A)\). Its floor at \(J=\varnothing\) also controls the conditional coefficient calculation. |

**Theorem inputs.** Use Theorem 3(ii) for (a)'s fixed-radius statement, Theorem 3(iii) for (1), and only the exact-support conclusion \(1-\Pi_n(T)=O_{P^*}(\sqrt{\log n/n})\) of signed Corollary 2(ii)(b) for (2). The high-dimensional argument needs only convergence of this mass to zero. It inherits the candidate A4/A5 window onset and \(n_\beta\) of its input. No NEW or changed ledger row, empirical premise, or additional full-model assumption. The posterior specification is a definition of the object under study.

## 3. Proof sketch

**Conditional calculation.** For a model \(S\) containing \(T\), write \(\hat D_S\) for its diagonal matrix of sample standard deviations and \(X_S\) for its centered design divided by these standard deviations. Write \(Y_c=(y_i-\bar y)_{i\le n}\), \(s_y^2=\|Y_c\|^2/(n-1)\), \(G=X_S^\top X_S\), \(H=(n+1)G+I\), and \(B=nH^{-1}\). Conditional on the model, the posterior for \(\theta=\hat D_S b_S\) given original-scale residual variance \(v\) has mean \(m=BX_S^\top Y_c\) and covariance \(vB\). Its variance marginal has inverse-gamma shape \(a_0+n/2\) and scale \(b_0s_y^2+Q_S^c/2\), with \(a_0=b_0=0.01\) and \(0\le Q_S^c\le\|Y_c\|^2\). Hence \(E_{\Pi_n}(v\mid S)=O(s_y^2)\) with a deterministic constant for all large \(n\). These identities are from wave2/shared/L-SCORE, (2)(c), for the working posterior used by both inputs.

Write \(\theta_0=\hat D_S\beta_S^{\mathcal C}\). Since \(X_S^\top{\bf1}=0\) and \(S\supseteq T\), the exact residual decomposition gives
\[
     m-\theta_0=(BG-I)\theta_0+B X_S^\top (u_i)_{i\le n}.
\]
If \(\lambda_{\min}(G)\ge c n\) for a fixed \(c>0\), then \(\|B\|_{\rm op}=O(n^{-1})\) and \(\|I-BG\|_{\rm op}=O(n^{-1})\). The first bound follows directly from \(H\); the eigenvalues in the second are \((\lambda+1)/((n+1)\lambda+1)\) for eigenvalues \(\lambda\) of \(G\). Thus the prior shrinkage and the sampling error can be bounded separately, including under a misspecified likelihood.

**Fixed candidates.** On the probability-one event of wave2/M/PROOF, Lemma F2, all scales converge to positive population values, all nonempty submodel Gram matrices divided by \(n\) have eigenvalues bounded away from zero, and \(s_y^2\to\operatorname{Var}(y)\). For each \(S\supseteq T\), \(n^{-1}X_S^\top u\to0\) almost surely by the strong law for \((x_S-Ex_S)u\) and the sample centering correction, since \(Eu=0\), \(E[(x_S-Ex_S)u]=0\) and the products are integrable by A8(a). The preceding identities give \(E_{\Pi_n}(\|b_S-\beta_S^{\mathcal C}\|_2^2\mid S)\to0\) almost surely. This is also equation (6.3) and its limit in wave2/M/PROOF. For \(S=\varnothing\supseteq T\) the error is zero. Conditional Markov, the finite number of supersets, and Theorem 3(ii) prove the first assertion simultaneously for every \(\epsilon>0\).

For (1), retain just the model \(T\). Under A8(b), the vector \((x_T-Ex_T)u\) has finite second moment. With \(u^{(n)}=(u_i)_{i\le n}\),
\[
 \hat D_T X_T^\top u^{(n)}
   =\sum_{i=1}^n(x_{i,T}-Ex_T)u_i
      -n(\bar x_T-Ex_T)\bar u=O_{P^*}(\sqrt n).
\]
The sum has mean zero and variance of order at most \(n\), and the centering term is \(O_{P^*}(1)\) by the marginal second moments. Consequently \(m-\theta_0=O_{P^*}(n^{-1/2})\) in Euclidean norm and \(E_{\Pi_n}(v\mid T)\operatorname{tr}(B)=O_{P^*}(1/n)\). Mapping through \(\hat D_T^{-1}\), bounded eventually almost surely, yields \(E_{\Pi_n}(\|b-\beta^{\mathcal C}\|_2^2\mid T)=O_{P^*}(1/n)\). If \(T=\varnothing\), the conditional error vanishes identically. Theorem 3(iii) supplies the vanishing wrong-model mass in the mixture step below.

**Many candidates.** Work on \(S=T\), with \(k=|T|\le s_{\mathcal C}\). By wave2/shared/L-DES, (P), (i), (ii), at \(q=k\), with probability tending to one all sample variances are within factors \(1/2,2\) of their population counterparts, and the centered sample covariance of \(\zeta_T\) is at least half its population covariance. Here \(k\log(ep/k)=O(\log n)\) and candidate A4 applies eventually on this support. Candidate A7′(a) and rescaling then give \(\lambda_{\min}(G)\ge(n-1)\varphi^2/4\), and \(\|D_T\hat D_T^{-1}\|_{\rm op}\le\sqrt2\). On this event the model is admissible for large \(n\); A9′ gives a nonconstant response almost surely.

Put \(\sigma=\sigma_{\mathcal C}\). The anchored population floor and A6 give \(\varphi^2\|D_T\beta_T^{\mathcal C}\|_2^2\le\operatorname{Var}(x^\top\beta^{\mathcal C})\le\bar\kappa\sigma^2\), whence \(\|\theta_0/\sigma\|_2=O_{P^*}(1)\). Conditional on the entire design, A9′ gives \(X_T^\top u^{(n)}/\sigma\sim N(0,G)\). Since \(\operatorname{tr}G=k(n-1)\), its Euclidean norm is \(O_{P^*}(\sqrt n)\) on retained designs. The conditional-mean identity therefore gives \(\|(m-\theta_0)/\sigma\|_2=O_{P^*}(n^{-1/2})\). Also \(E^*s_y^2/\sigma^2=\operatorname{Var}(y)/\sigma^2\le1+\bar\kappa\), so \(E_{\Pi_n}(v\mid T)/\sigma^2=O_{P^*}(1)\). Combining the squared estimation error of the posterior mean and the trace of the posterior covariance gives
\[
 E_{\Pi_n}\bigl(\|b-\beta^{\mathcal C}\|_{\mathcal C}^2\mid T\bigr)
 \le \|D_T\hat D_T^{-1}\|_{\rm op}^2
 \left(\|(m-\theta_0)/\sigma\|_2^2+
 \frac{E_{\Pi_n}(v\mid T)}{\sigma^2}\operatorname{tr}B\right)
 =O_{P^*}(n^{-1}).
\]
This calculation takes place in sampling probability on designs admitting \(T\). Events excluded above have probability tending to zero.

**Mixture step for both rates.** Write \(d\) for the norm of the error in the applicable assertion. On the preceding good events,
\[
 \Pi_n(d>M_n/\sqrt n)
 \le 1-\Pi_n(T)+\frac{n}{M_n^2}E_{\Pi_n}(d^2\mid T).
\]
The first term vanishes by the specified selection input. The second is \(O_{P^*}(M_n^{-2})\). This proves (1) and (2) without any coefficient-moment bound on incorrect supports. The selection error is a posterior **mass** and need not be added to the coefficient **radius**.

## 4. Scope and open points

- Original-unit \(\ell_2\) in (2) would require control of the change of units. For example, let \(x_1=z_1/\sqrt n\), \(y=z_1+e\), and let the remaining candidates, \(z_1\), and \(e\) be independent standard normals. Then \(T=\{1\}\), the candidate correlation is the identity, the standardized effect and noise scale are one, and the signed conditions hold eventually for any allowed polynomial \(p\). On \(T\), the original slope is \(\sqrt n\), \(\hat s_1\sim n^{-1/2}\) in probability, \(G=n-1\). Here \(H=(n+1)(n-1)+1=n^2\), so the original-unit posterior variance equals \(E_{\Pi_n}(v\mid T)/(n\hat s_1^2)\to1\) in probability (the residual quadratic divided by \(n\) tends to one by the law of large numbers for the least-squares residuals and the factor \(BG=1-1/n\) on the fitted direction). The conditional Gaussian spread persists on the raw scale as \(v\) itself concentrates at one. The population-standardized norm in (2) handles such changes of units without an extra ledger row.
- The fixed-candidate moment condition enters the root-\(n\) claim through the score of the population projection. A8(a) alone controls first absolute moments of the score. Exact selection of a nonempty high-dimensional target is invoked only in the form signed under A9′. The row \(T=\varnothing\) in the many-candidate setting lies outside that input.
- No open mathematical dependency in this sketch. Assumption credibility is inherited from the named inputs under the protocol. Any outstanding ledger verification for an inherited row stays with the parent theorem. Unreachable sources: none.
