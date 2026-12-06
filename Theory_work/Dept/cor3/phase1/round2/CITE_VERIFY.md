# Corollary 3, phase 1, round 2: citation verification addendum (CITE_VERIFY)

Verifier: Sonnet 5.5, effort high, 2026-12-06. Protocol: `Docs/HQ/THEORY_PROTOCOL.md`, credibility rule 1 (Literature).
Request: manager, round 2, judge ruling J1-3. Two conditions of one source, as in `phase1/round1/CITE_VERIFY.md` (item 4).
Both passages were read by the verifier on page images (pp. 4 and 5), not only in extracted text. No Haiku helper. Nothing is
saved in the repo except this file; nothing was committed. Conventions (match / weaker / stronger / different; "derived") are
those of the round-1 file.

**Source read.** Bühlmann, P. and van de Geer, S. (2015). High-dimensional inference in misspecified linear models.
*Electron. J. Stat.* 9(1), 1449–1473. arXiv:1503.06426v1 (22 Mar 2015), https://arxiv.org/pdf/1503.06426v1. Page numbers are this
version's; the EJS numbering may differ.
**DOI check.** Crossref (2026-12-06): "High-dimensional inference in misspecified linear models", *Electronic Journal of
Statistics* 9(1), 1449–1473, Bühlmann, van de Geer, issued 2015. 10.1214/15-EJS1041. OK.

## Summary table

| Item | Condition | Page | Supports | Verdict |
|---|---|---|---|---|
| V-A2 | (A2) $\max_j\|X_j^{(0)}\|_\infty\le C_2<\infty$ (bounded covariates) | p. 4 | L-08(b): stronger sufficient condition, $E(x_j^2\varepsilon^2_{\mathcal C})\le C_2^2\sigma^2_{\mathcal C}<\infty$ (derived) | VERIFIED: states bounded covariates as needed (a.s. bound; on the centred covariates) |
| V-A5b | (A5)(b) $s_0=\lvert S_0\rvert=\lVert\beta^0\rVert_0^0=\sum_jI(\beta^0_j\ne0)=o(\sqrt n/\log p)$ | p. 5 | L-10, same-object leg (sparsity of the least-squares projection) | VERIFIED: same object; more permissive than L-10 (growing sparsity allowed); a fixed bound is a special case |

**Correction to my round-1 record (item 4(b), not part of this request).** I wrote there that (A6) on p. 5 is the upper
bound "$\omega^2_{p;jj}\le C_4$". The page image shows **(A6): $\omega^2_{p;jj}:=E|\varepsilon^{(0)}Z_j^0|^2\ge C_4$ for some constant $C_4>0$**,
a *lower* bound, with the remark "(The existence of $\omega_{p;jj}<\infty$ is implied by (A3) and (A7).)". The finiteness of the score
variance, which is what round 1 used it for, therefore rests on that parenthetical remark with (A3) ($\|Z_j^{(0)}\|_\infty\le C_3$)
and (A7), not on (A6) itself, and "indeed bounded" in my round-1 wording is not supported. The verdict of item 4 does not change
(form match for the object; different strength); the sentence should be read as "finite, by (A3) and (A7)". I did not edit the
round-1 file (the request was to write this file only); the manager may have it corrected.

---

## V-A2. Condition (A2), bounded covariates (p. 4), for L-08(b)

**Quote (p. 4, "Assumptions. The covariables are such that:").** "(A2) $\max_j\|X_j^{(0)}\|_\infty\le C_2<\infty$;" (read on the
page image; $\|\cdot\|_\infty$ is the sup norm of the random variable, i.e. an almost-sure bound). Context on the same
page: "(A1) $\operatorname{Cov}(X^{(0)})=\Sigma$ has smallest eigenvalue $\Lambda^2_{\min}(\Sigma)\ge C_1>0$"; "(A3) $\|Z_j^{(0)}\|_\infty\le C_3<\infty$".
Comment on the next page (p. 5): "The assumptions (A2) and (A3) are somewhat restrictive ... Assumption (A3) is implied by (A2) and
assuming that $\|\gamma_j^0\|_1$ is bounded."
**Setting of the condition.** The covariates are those of the random-design model (5), p. 3, which is centred ("we assume that
$E[f^0(X^{(0)})]=0$ as well as $E[X^{(0)}]=0$"), with i.i.d. rows and second moments existing (p. 3). So (A2) bounds the *centred*
covariates by a constant $C_2$ that does not depend on $j$ (nor, as stated, on $p$).

**Match to our use: yes, as the stronger sufficient condition.** (A2) states exactly what the use needs, a uniform almost-sure
bound on each covariate. **(derived, the manager's; I checked only that (A2) states what it needs)** If $|x_j|\le C_2$ a.s. then
$E(x_j^2\varepsilon_{\mathcal C}^2)\le C_2^2E\varepsilon_{\mathcal C}^2=C_2^2\sigma^2_{\mathcal C}<\infty$, where $E\varepsilon^2_{\mathcal C}=\sigma^2_{\mathcal C}$ is finite
because $Ey^2<\infty$ (A8(a)). Two precisions for the statement of the derivation:
1. *Centring.* (A2) bounds the centred $X_j^{(0)}=x_j-Ex_j$. For the raw $x_j$ of A8(b) the same argument gives
   $E(x_j^2\varepsilon^2)\le2C_2^2\sigma^2+2(Ex_j)^2\sigma^2<\infty$ (using $(a+b)^2\le2a^2+2b^2$; $Ex_j$ is a fixed finite number
   because the law is fixed in A8). If A8(b) is read for the centred predictors, as in the proof of (I-b) ([PM] and `MERGED.md` §3.3,
   where $(x_{iS}-Ex_S)u_i$ enters), no factor 2 is needed.
2. *Sup norm over $j$.* Under A8 the candidate set is fixed and finite, so $\max_{j\in\mathcal C}$ is a finite maximum and the
   "uniform in $j$" feature of (A2) is not needed; any finite bound for each $j$ suffices.
**Strength: stronger** than A8(b) (it implies it, and, in the fixed-$\mathcal C$ case, more: bounded covariates give the fourth-moment-type
condition for any $\varepsilon$ with second moment). It is not the same object: (A2) is a condition on the covariates alone, A8(b) on the
product $x_j\varepsilon$; the paper itself uses (A2) together with a $2+\delta$ or bounded moment condition on the projection error (A7, p. 5),
which is a separate assumption and is not needed in the derivation above.
**Limits the council should see.** (i) (A2) excludes Gaussian covariates: p. 8, §3.3: "This is in conflict with assumption (A2)."
So the (A2) leg for L-08(b) and the Gaussian leg for L-09 (where A9′ is discussed) cannot both be read off this paper for one design.
(ii) The authors call (A2)–(A3) "somewhat restrictive" (p. 5). (iii) Their Lemma 1 (p. 17) uses "(A2) and $E|\varepsilon^{(0)}|^2\le C<\infty$"
together — the same pair of ingredients (bounded covariates, second moment of the error) as in the derivation.
**VERIFIED**

## V-A5b. Condition (A5)(b), sparsity of the projection (p. 5), for L-10, same-object leg

**Quote (pp. 4–5).** "(A5) The sparsity satisfies either: (a) $\|\beta^0\|_1=o(\sqrt{n/\log(p)})$, ... or (b) $s_0=|S_0|=\|\beta^0\|_0^0=\sum_{j=1}^pI(\beta_j^0\ne0)=o(\sqrt n/\log(p))$."
(Condition (A5) starts at the bottom of p. 4; (b) is the first item on p. 5; read on the page images.) Definition of the object (p. 3, display (6)):
$\beta^0=\operatorname{argmin}_\beta E|f^0(X^{(0)})-(X^{(0)})^T\beta|^2$ and "We denote the support of $\beta^0$ by $S_0=\{j;\beta_j^0\ne0\}$."
Comment (p. 5): "Finally, a sparsity assumption as in (A5) is typical for the de-sparsified Lasso."
Context (§3.2, p. 6): "(A5) requires sparsity of the projected parameter vector: even if the underlying true nonlinear regression function depends only
on a few covariables, the projected parameter $\beta^0$ in (6) is not necessarily sparse. We provide here some sufficient conditions ensuring a sparse $\beta^0$."

**Match to L-10: yes, same object.** $S_0$ here is the support of the population least-squares projection of the response mean on the
predictors, and L-10 bounds $|S_0^{\mathcal C}|\le s_{\mathcal C}$, the support of the projection on the candidates (the pseudo-true model). Both
the object and the form (a cap on the number of nonzero projection coefficients) agree.
**Strength: weaker as an assumption (more permissive), so L-10 is implied by it in the fixed case.** (A5)(b) lets the cap grow, $s_0=o(\sqrt n/\log p)$, whereas
L-10 asks a fixed $s_{\mathcal C}$. **(derived)** If $p\le n^A$ (our A3), then $\sqrt n/\log p\ge\sqrt n/(A\log n)\to\infty$, so any fixed $s_{\mathcal C}$ satisfies (A5)(b)
eventually; a fixed cap is a special case of the paper's condition. The paper states it as an *assumption* for an inference result (de-sparsified Lasso), not as a result
about posteriors, and p. 6 says the condition can fail for the projection outside structured cases; so the leg supports "the sparsity of the projection is a standard,
explicitly stated assumption in the literature", not that L-10 holds for a general law. (This is the same reading as in the B1 round-2 record, V-L10.)
**VERIFIED**
