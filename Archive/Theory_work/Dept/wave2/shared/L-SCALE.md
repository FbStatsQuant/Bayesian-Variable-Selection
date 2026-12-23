# L-SCALE — scale reduction (shared lemma; owner Lead-D)

**Status: DEFINITIVE v1.0 (Wave 2 Lead-D, 2026-11-28).** Reviewed with Thm D: council R1 of Thm D PASSED (Opus 9.3/9.0, Sol 9.5/9.2, Neon 9.3/9.2; 0 blocking), with the Lead-D Sol line check (`wave2/D/council/LINECHECK_sol.md`). v1.0 = v0.1 + pins (LC-9). Base: LOCK v1.0.1 = `f47c99eb` on `dept/theory`
(`Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md`, `MASTER_PROOF_PLAN.md` §1). Consumers: Thm D (Lead-D), Thm S
(Lead-S), Cor M1 (Lead-M). Lean tier 1 (elementary: change of variables for an image measure and for a Gaussian density).
Cite as **L-SCALE@1.0**. Paths are relative to `Theory_work/Wave3/` unless they start with `Theory_work/`.

## 1. Interface (verbatim from `MASTER_PROOF_PLAN.md` §1, frozen)

> Domain: $p_{\rm ret}\ge2$, $y$ non-constant; $a\in\mathbb R$, $\sigma>0$ deterministic. Pathwise, $\Pi(\cdot\mid x,y)$ is
> the image of $\Pi(\cdot\mid x,\tilde y)$, $\tilde y=(y-a)/\sigma$, under $(S,\theta,v)\mapsto(S,\sigma\theta,\sigma^2v)$;
> truth maps as $(\alpha^*,\beta^*,\sigma_*^2)\mapsto((\alpha^*-a)/\sigma,\beta^*/\sigma,\sigma_*^2/\sigma^2)$; plug-in
> intercepts transform affinely; $d_H$ is preserved draw by draw. No response-dependent scaling (checklist T-5).

## 2. Sources (checked; cited by registry claim and checked sha, not by file headers)

| Source | File:lines | Checked sha (LF-normalised, 16 hex) | Registry | Check record |
|---|---|---|---|---|
| [DIST] B0 (statement) | `W3-DIST/STATEMENT.md:385–390` | STATEMENT `dd90dc79c3187892` | `claims.tsv:499` W3-DIST:B0@1.0.3, PROVED-CHECKED; council R2 (Astra 9.3, Opus 9.2) | — |
| B0 (proof, items (a)–(f)) | `W3-DIST/work/E_bridges/B0.md:7–40` (statement), `:60–109` (proof) | `e60274f7fb68242a` | DEPS.tsv row B0 = OK | `W3-DIST/reviews/L4_sol_E.md` (Sol, cross-family line check): VERIFIED |
| W3-MISR R′(a), (a′) | `W3-MISR/STATEMENT.md:70–77` | `84eb0f27000da51c` | `claims.tsv:412` W3-MISR:R′@1.0.2, PROVED-CHECKED; council R2 (Sol 9.2, Opus 8.9) | — |

The header of `B0.md` still reads "DRAFT (by this seat, unchecked)". That header is stale. The check state is the
registry row and the DEPS.tsv row above (checklist T-18; recorded in `Theory_work/Dept/wave2/D/STATUS.md`).

Quoted source facts used below:

- **R′(a′)** (`W3-MISR/STATEMENT.md:75–77`): "For $c>0$, $a\in\mathbb R$: $\Pi(\cdot\mid x,a\mathbf1+c\cdot y^{\rm r})$ is
  the image of $\Pi(\cdot\mid x,y^{\rm r})$ under $(S,\theta,v)\mapsto(S,c\theta,c^2v)$." Here $\Pi$ is the joint posterior of
  $(S,\theta_S,v)$ on the response scale ($\theta=s_y\beta$, $v=s_y^2\sigma^2$), for $n\ge3$, every raw design $x$ with at least one retained column,
  and every non-constant $y^{\rm r}$ (domain `W3-MISR/STATEMENT.md:19–24`, response-scale map l.75–77).
- **R′(a)** (`W3-MISR/STATEMENT.md:70–72`): $\pi(\cdot\mid x,a\mathbf1+cy^{\rm r})=\pi(\cdot\mid x,y^{\rm r})$ for $c\ne0$.
- **B0 (a)–(f)** (`B0.md:19–37`): the case $(a,\sigma)=(\alpha^*,\sigma_*)$ of the interface, including (c) "$d_H$ is
  preserved draw by draw", (d) the event identity, (e) the law of the reduced data, (f) the translation of (E), (C) and
  of every design-only interface.

## 3. Statement (as consumed)

Fix $n\ge3$ and a raw design $x\in\mathbb R^{n\times p}$ with $p_{\rm ret}(x)\ge2$. Let $a\in\mathbb R$ and $\sigma>0$ be
**deterministic** (they may depend on $n$, never on the data). For a non-constant $y\in\mathbb R^n$ put
$\tilde y:=(y-a\mathbf1)/\sigma$, and $T_\sigma(S,\theta,v):=(S,\sigma\theta,\sigma^2v)$. For a draw $(S,\theta,v)$ let
$b(\theta;x)$ ($b_j=\theta_j/\hat s_j$ on $S$, $0$ elsewhere), $\hat a(\theta;x,y):=\bar y-\bar x^\top b$ and
$f^{y}_{S,\theta,v}:=P_x(dx)\,\phi(y;\hat a+x^\top b,v)$ be the fitted objects. Let $f^*:=P_x\otimes N(\alpha^*+x^\top\beta^*,\sigma_*^2)$
and $\tilde f^*:=P_x\otimes N(\tilde\alpha+x^\top\tilde\beta,\tilde\sigma^2)$ with
$(\tilde\alpha,\tilde\beta,\tilde\sigma^2):=((\alpha^*-a)/\sigma,\ \beta^*/\sigma,\ \sigma_*^2/\sigma^2)$. Then:

1. **(posterior)** $\tilde y$ is non-constant, $\Pi(\cdot\mid x,y)=T_\sigma{}_\sharp\Pi(\cdot\mid x,\tilde y)$, and
   $\pi(\cdot\mid x,y)=\pi(\cdot\mid x,\tilde y)$.
2. **(intercept)** $b(\sigma\theta;x)=\sigma b(\theta;x)$ and $\hat a(\sigma\theta;x,y)=a+\sigma\,\hat a(\theta;x,\tilde y)$.
3. **(distance)** for every draw with $v>0$: $d_H(f^{y}_{T_\sigma(S,\theta,v)},f^*)=d_H(f^{\tilde y}_{S,\theta,v},\tilde f^*)$.
4. **(events)** for every Borel $B\subseteq[0,1]$ and every set $\mathcal S$ of models,
   $\Pi(d_H(f,f^*)\in B,\ S\in\mathcal S\mid x,y)=\Pi(d_H(f,\tilde f^*)\in B,\ S\in\mathcal S\mid x,\tilde y)$.
5. **(truth)** under A1 with $(\alpha^*,\beta^*,\sigma_*^2)$, the rows $(x_i,\tilde y_i)$ are i.i.d. from A1 with
   $(\tilde\alpha,\tilde\beta,\tilde\sigma^2)$, the same $P_x$ and $\operatorname{supp}\tilde\beta=\operatorname{supp}\beta^*$.
   The standardised effects $b_j=|\beta^*_j|\operatorname{sd}(x_j)/\sigma_*$ and the ratio
   $\operatorname{Var}(x^\top\beta^*)/\sigma_*^2$ (A6 of LOCK v1.1; $\operatorname{Var}(x^\top\tilde\beta)/\tilde\sigma^2=\operatorname{Var}(x^\top\beta^*)/\sigma_*^2$)
   are unchanged, so A2–A6 (and A7′) hold with the same constants for the transformed problem.
6. **(paper units)** items 1–4 hold verbatim for the paper's posterior of $(S,\beta,\sigma^2)$ in original units and
   for the paper's $f$ (mean $\bar y+(x-\bar x)^\top\beta$).

**Use.** With $(a,\sigma)=(\alpha^*,\sigma_*)$ the transformed problem is unit-noise ($\tilde\alpha=0$, $\tilde\sigma=1$,
$\tilde\beta=\beta^*/\sigma_*$). This is B0 verbatim.

## 4. Proof

The case $(a,\sigma)=(\alpha^*,\sigma_*)$ is B0 (a)–(e), checked. The general deterministic case uses the same proof
with $(a,\sigma)$ written for $(\alpha^*,\sigma_*)$. B0 uses only $a\in\mathbb R$ and $\sigma>0$, never the fact that
they are the true values, except in (e). The steps are written out here so that the citation is checkable.

*Item 1.* With $C=I-\mathbf1\mathbf1^\top/n$, $C\tilde y=Cy/\sigma\ne0$, so $\tilde y$ is non-constant. Since
$y=a\mathbf1+\sigma\tilde y$, R′(a′) with $(a,c)=(a,\sigma)$, applied to the non-constant $\tilde y$, gives
$\Pi(\cdot\mid x,y)=T_\sigma{}_\sharp\Pi(\cdot\mid x,\tilde y)$. $T_\sigma$ keeps $S$, so the model marginals coincide
(also R′(a)). This is `B0.md:62–65` with $(\alpha^*,\sigma_*)\to(a,\sigma)$.

*Item 2.* $\hat s_j$ and the retained set depend on $x$ only, so $b(\sigma\theta;x)=\sigma b(\theta;x)$. Also
$\bar y=a+\sigma\bar{\tilde y}$, so $\hat a(\sigma\theta;x,y)=a+\sigma(\bar{\tilde y}-\bar x^\top b(\theta;x))=a+\sigma\hat a(\theta;x,\tilde y)$
(`B0.md:67–69`).

*Item 3.* Let $h(u)=a+\sigma u$. For Lebesgue densities $g_1,g_2$ on $\mathbb R$ the substitution $y=h(u)$ preserves the
affinity $\int\sqrt{g_1g_2}$, and $h(N(m,w))=N(a+\sigma m,\sigma^2w)$. Hence
$H^2(N(a+\sigma m_1,\sigma^2w_1),N(a+\sigma m_2,\sigma^2w_2))=H^2(N(m_1,w_1),N(m_2,w_2))$ (`B0.md:71–76`, (B0.1)).
By item 2 the draw $T_\sigma(S,\theta,v)$ built from $(x,y)$ has conditional law $N(a+\sigma(\tilde a+x^\top\tilde b),\sigma^2v)$,
with $\tilde a=\hat a(\theta;x,\tilde y)$ and $\tilde b=b(\theta;x)$. The truth has conditional law
$N(\alpha^*+x^\top\beta^*,\sigma_*^2)=N(a+\sigma(\tilde\alpha+x^\top\tilde\beta),\sigma^2\tilde\sigma^2)$. Both joint densities
share the $x$-marginal $P_x$. By Tonelli and (B0.1) applied pointwise in $x$,
$1-d_H^2(f^{y}_{T_\sigma(\cdot)},f^*)=\int P_x(dx)\,[1-H^2(N(\tilde a+x^\top\tilde b,v),N(\tilde\alpha+x^\top\tilde\beta,\tilde\sigma^2))]=1-d_H^2(f^{\tilde y}_{S,\theta,v},\tilde f^*)$
(`B0.md:78–87`).

*Item 4.* Let $F:=\mathbf1\{d_H(f^{y}_{S,\theta,v},f^*)\in B,S\in\mathcal S\}$ and define $\tilde F$ in the same way. By
item 3, $F\circ T_\sigma=\tilde F$. By item 1 and the change-of-variables formula for image measures,
$\int F\,d\Pi(\cdot\mid x,y)=\int\tilde F\,d\Pi(\cdot\mid x,\tilde y)$ (`B0.md:89–96`).

*Item 5.* $\tilde y_i=(y_i-a)/\sigma=\tilde\alpha+x_i^\top\tilde\beta+\varepsilon_i/\sigma$, with
$\varepsilon_i/\sigma\sim N(0,\tilde\sigma^2)$ independent of $x_i$. The map is fixed and acts row by row, so the rows
stay i.i.d. (`B0.md:98–103`). Also $|\tilde\beta_j|\operatorname{sd}(x_j)/\tilde\sigma=|\beta^*_j|\operatorname{sd}(x_j)/\sigma_*$,
and A2–A5 and A7′(a) involve only $x$ and $\operatorname{supp}\beta^*$ (`B0.md:105–109`, B0(f)).

*Item 6.* The map $(S,\theta,v)\mapsto(S,(\theta_j/\hat s_j)_j,v)$ is a bijection depending on $x$ only, and it
commutes with $T_\sigma$. The paper's mean is $\bar y+(x-\bar x)^\top\beta=\hat a+x^\top b$ with $b=\beta$ (`B0.md:115–117`,
Remark 2). ∎

## 5. Fidelity and checklist

- **T-5 (no response-dependent scaling).** $(a,\sigma)$ are deterministic. The coded posterior's internal
  standardisation by $s_y$ is not a reduction step. It is part of the definition of $\Pi$, and R′(a′) already accounts
  for it. Consumers must not apply L-SCALE with $(a,\sigma)=(\bar y,s_y)$. Design-measurable quantities
  ($\theta^*=D_x\beta^*$, $J^{\rm samp}_n$) are unaffected because $x$ is unchanged.
- **Domain.** B0 needs $p_{\rm ret}\ge1$ and $y$ non-constant. The interface domain $p_{\rm ret}\ge2$ is smaller. Under A1,
  $P^*(y\text{ constant})=0$ ($\varepsilon$ has a density on $\mathbb R^n$; `B0.md:118–119`, Remark 3).
- **$\sigma_*$ may depend on $n$.** The reduction is applied at each $n$ and to each data set (`B0.md:32`).
- **Plug-in intercept.** The pathwise form (item 2) is needed because $f$ depends on the data through $\bar y$ and
  $\bar x$. An identity in law for $(S,\theta,v)$ alone would not transport the events of item 4 (`B0.md:112–114`).

## 6. Lean note

Tier 1. Items 1, 2, 4 and 6 are algebra plus `Measure.map` and `lintegral_map`. Item 3 needs the affine change of
variables for Lebesgue measure on ℝ and the Gaussian pushforward `gaussianReal_map_add_const`/`…_const_mul` (in
Mathlib). R′(a′) is cited as an axiom-free algebraic fact about the coded posterior (the score depends on $y$ only
through the standardised response).
