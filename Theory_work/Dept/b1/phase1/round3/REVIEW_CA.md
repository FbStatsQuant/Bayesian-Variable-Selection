Overall: All three required fixes are complete, and I recommend accepting (FG-H) with minor corrections to its example, scope explanation and incorporation instructions.

| J2 item | FIXED / NOT FIXED | One-line reason (location) |
|---|---|---|
| J2-1 | FIXED | Part II names (FG-0) and (FJ), §2.3 derives the constants from the three cell probabilities and $C_0$, and Remark (5c) and the example table place the wider (FG) outside the formal hypotheses (§§0, 2.3, 3, 4.1, 5.2, 5.4, 6.1–6.2, 6.5). |
| J2-2 | FIXED | The final plain-English sentence gives the judge's two failure cases, including independence, a fixed residual law, $p\ge2n$ and the fourth-moment qualification in the sign-design case (§3). |
| J2-3 | FIXED | The paper sentence includes full-model A1, A2, A4, A6 and candidate A10. E5b separately requires (R1) and explains why its variance test can pass for a dense signal that violates (R1) (§§2.2, 4.1). |

The four optional edits are accounted for. The rejected nesting claim is gone, the plain English includes the local-departure remark, the table key includes E1, and §3 writes the cap explicitly. The six assumption texts in §§2.1–2.3 match main's L-28 through L-33 verbatim.

### (FG-H) verdict — ACCEPT

**Derivation.** Write $X=x_{\mathcal C}$ and $e=(y-c(H)-d^\top X)/\tau$. Since the conditional law of $e$ given $(H,X)$ is the same standard normal law in every cell and at every $X$, $e$ is independent of the pair. Together with $H\perp X$, this gives $X\perp(H,e)$. The conditional mean given $X$ is already affine, so the unique population linear predictor is $Ec(H)+d^\top X$. Its residual is $h(H)+\tau e$, where $h(H)=c(H)-Ec(H)$, with variance $\sigma_{\mathcal C}^2=\operatorname{Var}(c(H))+\tau^2$.

Set $z=\Sigma_n^{-1/2}(X-m_n)$, $V=h(H)/\sigma_{\mathcal C}$ and $a_n=\tau/\sigma_{\mathcal C}$. Then $z$ is standard Gaussian and independent of $(V,e)$, and $U=V+a_ne$ is centered with unit variance. For $R=\max c-\min c$ on the supported levels, $|h|\le R$ and $\operatorname{Var}(c(H))\le R^2/4$. Hence
$$
 |V|\le C_0,\qquad a_n\ge(1+C_0^2/4)^{-1/2}.
$$
This is (FG) with $k=0$, $w=1$ and $c_0=1$. The bounds hold as cell probabilities change. The A9″ experiment can be realized with independent copies of this row representation. The family proposition therefore supplies (K) with constants depending only on $C_0$, and §5.1 transfers the conclusions under the common corollary assumptions. The residual is independent of $X$, so its conditional variance is constant and its score-variance ratio is one.

**Credibility.** The proposed Route L stands on V-E6 claim 1 and flag 2. Given $H=h$, the vector $(X,y)$ is jointly Gaussian with mean $(m_n,c(h)+d^\top m_n)$ and covariance
$$
 \begin{pmatrix}\Sigma_n&\Sigma_n d\\ d^\top\Sigma_n&d^\top\Sigma_n d+\tau^2\end{pmatrix}.
$$
This covariance is positive definite and common to the cells. Thus the augmented law is a restricted instance of the conditional Gaussian class recorded for Lee and Hastie, §2, eqs. (4)–(5), p. 4. The proposal specifies which factor is omitted, imposes its independence from the candidates and bounds $R/\tau$. Flag 2 identifies the no-candidate-shift case in which the residual calculation applies. The derivation above supplies the implication used for this posterior. No new citation is needed.

**Substitutions.** The third disjunct in §3, the dependence of its comparison exponent on $C_0$ alone, and the promotion of the bounded-shift E3 case are correct. The list needs the following minor edits to be exact.

**CA3-1 [minor] — §§7.1 and 7.5(6), E3.** Full-model A1 allows an intercept $\alpha^*$. To reproduce its conditional response law on the original scale, set $c(H)=\alpha^*+\beta_O^*H$ for the $0/1$ omitted predictor, $d=\beta^*_{\mathcal C}$ and $\tau=\sigma_*$. The proposed $c(H)=\beta_O^*H$ applies after subtracting the intercept. The range and centered residual are the same under either convention.

**CA3-2 [minor] — §7.2, sentence following step 5.** A factor shifting the candidates removes the independence argument. The slope changes by $\operatorname{Var}(X)^{-1}\operatorname{Cov}(X,c(H))$, which can vanish even when the cell means of $X$ differ. Replace “would differ” with “can differ” and say that the proof then needs a separate check. The accepted family explicitly assumes $H\perp X$.

**CA3-3 [minor] — §7.5, incorporation into §§0–6.** Also update §0 item 5, which currently says items 1–4 omit (FG-H), the “two family hypotheses” sentence in §6.1, the six-row count in §6.2 once the new row is entered, and the V-E6 “Used for” cell in §6.5. In §5.4 include both implications $(\mathrm{FG\text{-}0})\Rightarrow(\mathrm{FG})$ and $(\mathrm{FG\text{-}H})\Rightarrow(\mathrm{FG})$ in the proof-use column. Update the header's ledger pointer when the manager assigns the ID. Keep the L-32 test's omitted-factor limitation: it accurately describes that particular row.
