# L-HELL — Hellinger reduction (shared lemma; owner Lead-D)

**Status: DEFINITIVE v1.0 (Wave 2 Lead-D, 2026-11-28).** Reviewed with Thm D: council R1 of Thm D PASSED (Opus 9.3/9.0, Sol 9.5/9.2, Neon 9.3/9.2; 0 blocking), with the Lead-D Sol line check (`wave2/D/council/LINECHECK_sol.md`). v1.0 = v0.1 (no content change). Base: LOCK v1.0.1 = `f47c99eb` on `dept/theory`.
Consumers: Thm D (Lead-D; (H-pop) and (H-id)), Thm M(i) (Lead-M; (H-pop) with $f^\dagger=f_0$). Lean tier 2 (Gaussian
affinity, axiom G1). Cite as **L-HELL@1.0**. Paths are relative to `Theory_work/Wave3/` unless they start with `Theory_work/`.

## 1. Interface (verbatim from `MASTER_PROOF_PLAN.md` §1, frozen)

> For Gaussian conditionals sharing the $x$-marginal, with target variance $\sigma_\dagger^2>0$:
> $d_H^2(f_{S,\theta,v},f^\dagger)\le(v/\sigma_\dagger^2-1)^2+E_x\min\{1,\Delta(x)^2/(4\sigma_\dagger^2)\}$, $\Delta$ = the difference of
> the conditional means. Deterministic; $f^\dagger$ may be $f^*$ or $f_0$. Plus the in-sample identity (H-id): with
> plug-in intercept, $n^{-1}\sum_i\Delta_i^2=\bar\varepsilon^2+\|\hat\mu-\mu\|^2/n$ (used by Thm D only, D-2(2)).

## 2. Sources (checked)

| Source | File:lines | Checked sha | Registry | Check record |
|---|---|---|---|---|
| [DIST] Lemma H (statement) | `W3-DIST/STATEMENT.md:322–326` | `dd90dc79c3187892` | `claims.tsv:491` W3-DIST:H@1.0.2, PROVED-CHECKED; council R2 (Astra 9.3, Opus 9.2) | — |
| Lemma H (proof) | `W3-DIST/work/B_transfer/H.md` (statement H.1 l.33–42; proof H.2–H.6 l.44–98) | `1ca0d39c24eebd49` | DEPS.tsv row H = OK | `W3-DIST/reviews/L3_sol_B.md` (Sol, cross-family line check): VERIFIED, no findings |

Two stale labels are not check states: the "(not line-checked.)" at `W3-DIST/STATEMENT.md:325` and the "DRAFT
(by this seat, unchecked)" header of `H.md:3` (RECONCILIATION D4; checklist T-18).

Quoted source statement (`H.md:35–40`):
> **Lemma H.** For every data set, every set S of retained columns, every θ ∈ ℝ^S and every v > 0:
> (H-pop) d_H²(f_{S,θ,v}, f*) ≤ (v/σ*² − 1)² + E_x[min{1, Δ(x)²/(4σ*²)}] ≤ (v/σ*² − 1)² + E_x[Δ(x)²]/(4σ*²) …
> **In-sample identity.** For the same objects, whether or not some columns of supp β* are dropped,
> (H-id) Δ = ε̄1 + (μ̂ − μ) ∈ ℝⁿ, 1ᵀ(μ̂ − μ) = 0, n⁻¹Σ_{i=1}^n Δ_i² = ε̄² + ‖μ̂ − μ‖²/n.

Here Δ(x) := (â + xᵀb) − (α* + xᵀβ*), â := ȳ − x̄ᵀb (plug-in intercept), μ := CX^rβ*, μ̂ := X_Sθ, ε̄ := n⁻¹1ᵀε
(`H.md:15–28`).

## 3. Statement (as consumed)

**(H-pop), general target.** Let $P_x$ be any law on $\mathbb R^p$, and let $m^\dagger:\mathbb R^p\to\mathbb R$ be
Borel. Let $\sigma_\dagger^2>0$ and $f^\dagger:=P_x(dx)\,\phi(y;m^\dagger(x),\sigma_\dagger^2)$. For every data set,
every set $S$ of retained columns, every $\theta\in\mathbb R^S$ and every $v>0$, put
$\Delta(x):=(\hat a+x^\top b)-m^\dagger(x)$. Then
$$d_H^2(f_{S,\theta,v},f^\dagger)\le(v/\sigma_\dagger^2-1)^2+E_x\min\{1,\Delta(x)^2/(4\sigma_\dagger^2)\}.$$
- With $m^\dagger(x)=\alpha^*+x^\top\beta^*$ and $\sigma_\dagger^2=\sigma_*^2$ ($f^\dagger=f^*$) this is Lemma H (H-pop) verbatim.
- With $f^\dagger=f_0$ (Lead-M) it is the same inequality. Here $m^\dagger$ is $f_0$'s conditional mean, $\sigma_\dagger^2$ is its
  variance, and the $x$-marginal of $f_0$ is $P_x$.

**(H-id)** (Thm D only; uses the model equation A1). Under $y=\alpha^*\mathbf1+X^r\beta^*+\varepsilon$, for the same
objects with $\Delta_i:=\Delta(x_i)$ at $f^\dagger=f^*$:
$\Delta=\bar\varepsilon\mathbf1+(\hat\mu-\mu)$, $\mathbf1^\top(\hat\mu-\mu)=0$, and
$n^{-1}\sum_i\Delta_i^2=\bar\varepsilon^2+\|\hat\mu-\mu\|^2/n$. These hold whether or not columns of $\operatorname{supp}\beta^*$
are dropped.

## 4. Proof of the general-target extension

`H.md` H.2–H.5 (l.44–80) proves (H-pop) for $f^*$. That proof uses three facts and nothing else:
1. Claim 1, the closed-form affinity of two univariate normals. It is a pure identity in $(m_1,m_2,s_1,s_2)$.
2. Claim 2, Tonelli over the common $x$-marginal $\nu_x$. This needs both densities to be of the form
   $\nu_x(dx)\phi(y;m(x),s)$ with Borel $m$, which gives Borel integrands.
3. The pointwise bound (H.1), which depends only on $r=v/\sigma_*^2$ and the mean difference at $x$.

None of these uses linearity of the target mean, the model equation, or the identity of the target with the truth.
So replace $(\alpha^*+x^\top\beta^*,\sigma_*^2)$ by $(m^\dagger(x),\sigma_\dagger^2)$ throughout H.3–H.5. Claim 2 then
reads $d_H^2(f_{S,\theta,v},f^\dagger)=E_x[1-A\,B(x)]$, with $A=(2\sqrt{v\sigma_\dagger^2}/(v+\sigma_\dagger^2))^{1/2}$ and
$B(x)=\exp(-\Delta(x)^2/(4(v+\sigma_\dagger^2)))$. The bounds H.4(a)–(c) give
$1-AB(x)\le(v/\sigma_\dagger^2-1)^2+\min\{1,\Delta(x)^2/(4\sigma_\dagger^2)\}$ pointwise. Integrating over $P_x$ gives
the claim. $\Delta$ is Borel because $m^\dagger$ is Borel and $x\mapsto\hat a+x^\top b$ is affine for fixed data. ∎

(H-id) is used only with $f^\dagger=f^*$ and is cited verbatim (`H.md:82–98`, H.6). It is the one place where the model
equation $\bar y=\alpha^*+\bar x^\top\beta^*+\bar\varepsilon$ is used (`H.md:89`). Consumers with $f^\dagger=f_0$ must not
use (H-id) (checklist T-2: Thm M(i) checks the plug-in intercept convergence and the cross term instead, at M-3).

## 5. Fidelity and checklist

- **Normalisation (T-12).** $d_H^2(f,g)=1-\iint\sqrt{fg}$ (`H.md:26`), which is [LS] §0's $d_H$ (SL's distance$/\sqrt2$).
- **Plug-in intercept (T-2).** $\Delta$ is built with $\hat a=\bar y-\bar x^\top b$. This matches [LS] §0's
  $f=P_x\,\phi(y;\bar y+(x-\bar x)^\top\beta,\sigma^2)$ with $b=\beta$. The $\bar\varepsilon^2$ term of (H-id) is the
  intercept term in Thm D.
- **Supports.** $\Delta(x)$ depends on $x$ only through $x_{S\cup\operatorname{supp}\beta^*}$ when $f^\dagger=f^*$
  (`H.md:115–116`). This is the support fed to Lemma T.
- **No condition on $P_x$.** $E_x\Delta^2$ may be infinite; only the truncated form is used (`H.md:112–114`).
- **Constants.** None (`H.md:117`).

## 6. Lean note

Tier 2. Claim 1 (Gaussian affinity) is taken as axiom G1, or proved from `integral_gaussian`. Tonelli is
`lintegral_lintegral`. The pointwise bounds are real-analysis inequalities (`Real.add_one_le_exp`, AM–GM). (H-id) is
finite-dimensional linear algebra (tier 1).
