# Checkpoint 1 — Theorem 1 statement (Lean)

**Note (2026-12-22).** Record of the first checkpoint (2026-11-30). The statement below is superseded: A6 changed in `CP1_v1.1.md` and the
size clause was added in `CP1_thm1_size.md`. The current theorem is in `SmcBvs/ThmD/Proof.lean`; `Size/Tail` no longer exists. Every main is proved; the current check of all mains is `REVISION_2026-12.md`.

Task lead: Opus 5.5 (Claude Personal, high). Partner: Gemini 4 Neon (antigravity, high). Branch `lean/thm1`.
Paper source: `Docs/Writing/paper_smcbvs/sections/03_theory.tex` and `01_model.tex` on `writing/main` @ 954a81f1.
Proof sources: `Theory_work/Dept/wave2/D/PROOF.md` v1.0 and the shared lemmas it cites.

Build state: `scripts/check.sh --allow-sorry` passes; one `sorry` (the main theorem); `#print axioms
SmcBvs.thm_th_dist` = `[propext, sorryAx, Classical.choice, Quot.sound]`. Final mode fails, as expected, on that `sorry`.

## 0. The Lean statement

```lean
theorem thm_th_dist (s : ℕ) (A L cψ bbar : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hbbar : 0 < bbar) :
    ∃ cH : ℝ, 0 < cH ∧ ∃ M0 : ℝ, 1 ≤ M0 ∧
      ∀ (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))),
        GaussianLinearModel tr P → Sparsity tr s → Dimension tr A → SubGaussian tr L →
        NoNearCollinearity tr cψ → BoundedEffects tr bbar →
        ∀ M : ℝ, M0 ≤ M → ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
          P n {D | Exceptional D ∨
              (n : ℝ) ^ (-(cH * M)) < postProb D (fun S θ v => epsN M n < dH tr n D S θ v)}
            ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M)))
```

Reading: for the fixed constants `s, A, L, c_ψ, b̄` there are `c_H > 0` and `M₀ ≥ 1` (chosen before the sequence of laws,
so they depend only on these constants; `a₀ = b₀ = 0.01` are fixed definitions) such that for every sequence of
laws satisfying the six assumptions, for every `M ≥ M₀` there is `n₀` with, for all `n ≥ n₀`,
`P*[ Dₙ exceptional, or Π{d_H(f, f*) > εₙ | Dₙ} > n^{-c_H M} ] ≤ n^{-c_H M}`.

## 1. Fidelity table

Paper lines are in `03_theory.tex` (T) or `01_model.tex` (M) at 954a81f1. Lean paths are under `Lean/SmcBvs/`.

| # | Paper clause (verbatim LaTeX, abridged only by "…") | Lean form | Deviation |
|---|---|---|---|
| 1 | T l.45–48: `\yr=\alpha^*+x^\top\bstar+\varepsilon,\qquad \varepsilon\sim\Normal(0,\sigs^2)` | `TruthSeq.rowLaw` (`Model/Truth.lean:70`): image of `Pₓ ⊗ N(0, σ*²)` under `(x, e) ↦ (x, α* + xᵀβ* + e)` | none (independence of `ε` and `x` is the product measure) |
| 2 | T l.100–103 (`a:th-gl`): "The pairs $(x_i,\yr_i)$, $i=1,\dots,n$, are independent copies of $(x,\yr)$, and $\yr$ follows~\eqref{eq:th-truth} with $\varepsilon$ independent of $x$ and $\sigs^2>0$. The quantities $\alpha^*$, $\bstar$, $\sigs$ and $\Px$ may depend on $n$." | `GaussianLinearModel tr P` (`Assumptions/Basic.lean:23`): `σ_pos : ∀ n, 0 < σ* n`, `law : ∀ n, P n = Measure.pi (fun _ : Fin n => rowLaw n)`; dependence on `n` through `TruthSeq` | `σ* > 0` stated for the standard deviation (⇔ `σ*² > 0` with `σ* := √σ*²`). `Pₓ` a probability law: field `TruthSeq.Px_prob` (part of "the law of $x$") |
| 3 | T l.40–43: "$p$ is the number of predictors before any column is removed … Both $p$ and the law of $(x,\yr)$ may depend on $n$." | `TruthSeq.p : ℕ → ℕ`, `Px n : Measure (Fin (p n) → ℝ)`; `Data n p` rows in `ℝ^p` raw | none |
| 4 | T l.94–96 (exceptional data sets): "The proofs work on data sets with at least two non-constant columns and a non-constant response. … Every probability statement counts the other data sets as failures." | `Exceptional D := pret D < 2 ∨ IsConstVec (yraw D)` (`Model/Data.lean:52`); the theorem's event is `Exceptional D ∨ …` | none |
| 5 | M l.37–41: "A predictor that is constant in the sample … is removed … $p$ denotes the number of retained predictors … indexed $1,\dots,p$ in their original order. All models below are sets of retained indices" | `retained D` = non-constant columns (`Data.lean:45`), `pret`; models are subsets of `retained D` (`Omega`); the prior uses `p = pret D` | none |
| 6 | M l.46–51 (eq. standardise): `X:=P^\perp_{\one}\Xr \DX^{-1},\qquad y:=P^\perp_{\one}\yr/s_y`, sample SDs "all with divisor $n-1$" | `Xstd`, `ystd`, `ssd` with `/(n - 1)` (`Data.lean:37,67,70`) | none |
| 7 | M l.66–68 (eq. space): `\Om:=\{S\subseteq\set{p}:\abs{S}\le K\},\qquad K:=\min\big(p,\lfloor n/2\rfloor\big)` | `Omega D`, `capK n p := min p (n / 2)` (`Prior/ModelPrior.lean:23,34`) | none |
| 8 | M l.93–96 (eq. modelprior): `\pi(S)=\varpi(\abs S),\ \varpi(k):=\frac{w(k)}{\sum_{k'=0}^{K}\binom p{k'}w(k')},\ w(k):=\frac{1}{2\binom{2p-1}{k}}` | `wPrior`, `varpi`, `modelPrior` (`ModelPrior.lean:20,26,38`) | none |
| 9 | M l.107–109 (eq. slab): `\theta_S\mid S,v\ \sim\ \Normal_{\abs S}\big(0,\ nv(G_S+I)^{-1}\big)`; M l.64 `G_S:=X_S^\top X_S` | `gram`, `slabDens` (`Prior/Slab.lean:29,33`): the Lebesgue density `(2π)^{-|S|/2} det(G_S+I)^{1/2} (nv)^{-|S|/2} exp(-θᵀ(G_S+I)θ/(2nv))` on `ℝ^S` | none (this is the `N(0, nv(G_S+I)^{-1})` density; `G_S + I ≻ 0`) |
| 10 | M l.114–116: "$v\sim\IG(a_0,b_0)$ with shape $a_0=0.01$ and scale $b_0=0.01$, that is, density proportional to $v^{-a_0-1}e^{-b_0/v}$" | `igDens a0 b0` with normaliser `b₀^{a₀}/Γ(a₀)`; `a0 = b0 = 0.01` (`Slab.lean:24–39`) | none |
| 11 | M l.72–74 (eq. lik): `y\mid S,\theta_S,v\ \sim\ \Normal_n(X_S\theta_S,\ vI_n)` | `lik` (`Posterior/Basic.lean:32`) | none |
| 12 | T l.58–61: "A posterior draw $(S,\theta_S,v)$ on the standardised scale … maps to coefficients $\beta$ and a variance $\sigma^2=s_y^2v$ … Let $\Pin{\cdot}$ be the resulting exact posterior of $(S,\beta,\sigma^2)$"; M l.56–58: `\beta_j:=s_y\theta_j/d_j`, `\sigma^2:=s_y^2v` | `postProb` = Bayes formula `Σ_{S∈Ω} ∫_{v>0} ∫_{ℝ^S} 1_E · π(S) slab IG lik / (same, E = all)` (`Basic.lean:44,49`); events are written on `(S, θ, v)` and the map `betaOrig`, `sigma2Orig` is applied inside the event (image measure) | **D3** (version choice): the Bayes-formula version of the posterior, pointwise in the data. The closed forms eqs. `condpost`, `marglik` are to be proved from it (`Posterior/Conjugacy.lean`), not assumed |
| 13 | T l.68–74 (eq. th-dens): `f(x,y)=\phi\big(y;\bar y^{\mathrm r}+(x-\bar x^{\mathrm r})^\top\beta,\sigma^2\big),\ f^*(x,y)=\phi\big(y;\alpha^*+x^\top\bstar,\sigs^2\big)`, w.r.t. $\Px(dx)\,dy$ | `fittedMean` (`Basic.lean:60`), `trueMean` (`Truth.lean:66`), `phi = gaussianPDFReal` | none |
| 14 | T l.76–79 (eq. th-hell): `d_H(f,g)=\Big(1-\int\!\!\int\sqrt{f(x,y)\,g(x,y)}\;\Px(dx)\,dy\Big)^{1/2}` | `hellinger` (`Hellinger/Basic.lean:22`): `√(1 - (∫⁻ √(f g) d(Pₓ ⊗ Leb)).toReal)` | none (the affinity is in `[0,1]` by Cauchy–Schwarz, so `toReal` and `Real.sqrt` truncation never act; a planned lemma records this) |
| 15 | T l.80–82 (eq. th-rates): `\epsilon_n:=\sqrt{M\log n/n}` | `epsN` (`Hellinger/Basic.lean:32`) | none |
| 16 | T l.45–48, 60–61: $\Pin{S}$ is the model marginal; $\sz=\abs{\Sz}$, `\Sz=\supp\bstar` | `TruthSeq.S0` (`Truth.lean:41`) | none |
| 17 | `a:th-sparse` T l.124: "$\sz\le s$ for a fixed integer $s\ge0$." | `Sparsity tr s`: `∀ n, (S0 n).card ≤ s`, `s : ℕ` | none |
| 18 | `a:th-dim` T l.140: "$2\le p\le n^A$ for a fixed $A\ge1$." | `Dimension tr A`: `∀ n ≥ 2, 2 ≤ p n ∧ p n ≤ n^A`; `1 ≤ A` in the theorem | **D1**: required for `n ≥ 2` only. At `n = 1` the display is false for every law (`1^A = 1 < 2`), so the literal "for all `n`" would make the theorem vacuous. Weaker hypothesis ⇒ stronger theorem |
| 19 | `a:th-subg` T l.158–165: "Every predictor has positive finite variance. There is a fixed $L\ge1$ such that, for every fixed $c>0$, there is $n_c$ with `\E\exp(t\,w^\top\zeta)\le\exp\{L^2t^2\Var(w^\top\zeta)/2\}` for all $n\ge n_c$, every $t\in\R$ and every $w\in\R^p$ supported on a set of at most $c\log n$ predictors." | `SubGaussian tr L` (`Assumptions/Basic.lean:40`): `memLp_two`, `var_pos` (all `n`, `j`), `mgf_le : ∀ c > 0, ∃ nc, ∀ n ≥ nc, ∀ t w, #{j | w j ≠ 0} ≤ c log n → ∫⁻ exp(t wᵀζ) dPₓ ≤ exp(L²t² Var(wᵀζ)/2)`; `ζ_j = (x_j - E x_j)/sd(x_j)` (`Truth.lean:53`); `1 ≤ L` in the theorem | none. `E exp` is the lower Lebesgue integral (may be `∞`), so non-integrable cases are not silently dropped (L-4). `Var` is Mathlib's `variance`, equal to the true variance because `wᵀζ ∈ L²` by `memLp_two` |
| 20 | `a:th-nec` T l.183–188: "There is a fixed $c_\psi>0$ such that, for every fixed $c>0$, there is $n_c$ with `n\,\lmin\{\Corr(x_T)\}\ge c_\psi` for all $n\ge n_c$ and every nonempty set $T$ of at most $c\log n$ predictors." | `NoNearCollinearity tr cψ` (`Assumptions/Basic.lean:55`), `corrMat` with `Corr(x_j,x_k) = Cov/(sd sd)` (`Truth.lean:59`), `lambdaMin` = inf of the Rayleigh quotient (`LinAlg/LambdaMin.lean:18`) | **D2** (definition form): `λ_min` defined as `inf_{w≠0} wᵀCw/wᵀw`, which equals the smallest eigenvalue for a symmetric matrix; the equality is a planned lemma (L-5) |
| 21 | `a:th-bs` T l.207–208: "There is a fixed $\bar b>0$ with $b_j\le\bar b$ for every $j$"; T l.53–56 (eq. th-beff) `b_j:=\frac{\abs{\beta^*_j}\,\sd(x_j)}{\sigs}` | `BoundedEffects tr bbar`, `beff` (`Truth.lean:63`) | none |
| 22 | T l.84–92 sparse-set convention: "for every fixed $c>0$ there is $n_c$ such that, for $n\ge n_c$, they hold for all sets of at most $c\log n$ predictors, with constants that do not depend on $c$" | `∀ c > 0, ∃ nc, ∀ n ≥ nc, …` inside `mgf_le` and `lmin_ge`; `L`, `cψ` are fixed before `c` | none |
| 23 | T l.228–229: "There are fixed constants $c_H>0$ and $M_0$, depending only on $s,A,L,c_\psi,\bar b$ (with $a_0=b_0=0.01$ fixed)" | quantifier order: `∀ s A L cψ bbar, ∃ cH > 0, ∃ M0, ∀ tr P, (assumptions) → …` | none |
| 24 | T l.229–230: "for every fixed $M\ge M_0$ and all $n\ge n_0(M)$" | `∀ M ≥ M0, ∃ n0, ∀ n ≥ n0` (`n0` may depend on `M` and on the sequence) | none for the theorem text. The remark after it (T l.241–244: $n_0(M)$ depends only on $M$, the constants and the onset $n_c$ at $c=C_qM+1$) is **not** encoded; see Q1 |
| 25 | T l.231–232: `\P^*\big[\,\Pi\{d_H(f,f^*)>\epsilon_n\mid\Dn\}>n^{-c_HM}\,\big]\le n^{-c_HM}` | `P n {D | Exceptional D ∨ n^{-cH M} < postProb D (ε_n < d_H)} ≤ ofReal (n^{-cH M})` | none. `P n` of an arbitrary set is its outer measure (L-3), so no measurability side condition |

**Deviations, complete list.**
- **D1** `a:th-dim` required only for `n ≥ 2` (forced: the literal clause fails at `n = 1`). Strengthens the theorem.
- **D2** `λ_min` defined as the infimum of the Rayleigh quotient (equal to the smallest eigenvalue for symmetric
  matrices; equality to be proved, so this is a definition choice, not a change of meaning).
- **D3** The posterior is the Bayes-formula version, pointwise in the data (a version choice for a conditional law;
  it is the paper's closed-form posterior once conjugacy is proved in Lean).

Not deviations, but recorded: outer measure for `P*` (L-3); lower integrals for `E exp` and the affinity (L-4);
`Pₓ` is a probability measure (`TruthSeq.Px_prob`); `σ* > 0` for the standard deviation.

**Planned guard lemmas (fidelity, proved by CP2):** (G-a) `postNum D univ ∈ (0, ∞)` on non-exceptional data with
`n ≥ 2`, so `postProb` is a probability; (G-b) the Hellinger affinity lies in `[0, 1]`; (G-c) `lambdaMin` = smallest
eigenvalue; (G-d) a non-vacuity instance: Gaussian design `N(0, I₂)`, `p = 2`, `β* = 0`, `σ* = 1` satisfies all six
structures (with `s = 0`, any `A ≥ 1`, `L = 1`, `cψ ≤ 1`, any `b̄ > 0`).

## 2. Neon's independent fidelity read

Gemini 4 Neon (antigravity, thought_level high; the provider reported `gemini-4-neon-high`), given the paper text
and the Lean files only, at commit 3bb3991f. Full report: `plan/NEON_CP1_READ.md`.

**Verdict: MATCH-WITH-LISTED-DEVIATIONS, statement fidelity 9.5/10. 0 BLOCKING, 1 MINOR, 3 NOTE.** Every clause of
its table is MATCH except `a:th-dim` (DEVIATION, acceptable: D1). Non-vacuity: Neon gives a law sequence satisfying
all six structures (`p = 2`, `Pₓ = N(0,1)⊗N(0,1)`, `β* = 0`, `σ* = 1`; also a `p ≍ n^A` variant) and finds no
definition that makes the event trivially empty (it checked lower integrals, `memLp_two` + `var_pos` against the
`variance` default, real `n − 1`, `lambdaMin` on nonempty `T`, the empty model in `Ω`, a positive finite normaliser).

| Neon point | Lead's resolution |
|---|---|
| **M1 (MINOR)** the remark that `n₀(M)` depends on the sequence only through `n_c` at one window (T l.88–90, 241–243) is not encoded | Agreed; it is not part of the theorem display. Recorded as scope item **S1** (below) and put to HQ as **Q1**, with the lead's recommendation to prove the stronger form as a companion theorem at CP3. |
| **N1 (NOTE)** `Dimension` has the `2 ≤ n` guard, the other structures quantify over all `n` | No change; D1 stays on the list. The other fields are satisfiable at every `n`. |
| **N2 (NOTE)** the paper says "for a level `M ≥ 1`"; the statement had `∃ M0` without `1 ≤ M0` | Adopted (cosmetic, logically equivalent): the statement now reads `∃ M0, 1 ≤ M0 ∧ …`. |
| **N3 (NOTE)** soundness of `∫⁻`, `variance`, `lambdaMin`, outer measure | No change; matches L-3…L-5. Its claims that the normaliser is finite and positive and that `lambdaMin` equals the smallest eigenvalue become guard lemmas G-a and G-c (proved by CP2). |

**Scope item S1 (not a deviation of the theorem display).** The paper's prose on thresholds (T l.88–90, 241–244) is
not part of `thm_th_dist`; see Q1.

## 3. Proof plan

### 3.1 Dependency graph

```
Thm 1 (PROOF.md §6, Thm D.1)
├── §3 constants, Lemma D-1.1 (window onset), D-1.2 (√u/log u ↑)          [ThmD/Proof]
├── Step 1  L-SCALE (B0 + R′(a′))                                          [Scale/Basic]
├── Step 4  L-DES (P),(i)–(v)                                              [Design/Basic]
│     ├── B1: sub-Gaussian ⇒ sub-exponential; Chernoff for ζ²−1             [Probability/SubExp]
│     ├── B2-core: 1/10-net on the sphere of ℝ^{1+q'}, two-sided Bernstein  [Probability/SubExp]
│     └── B2(a)–(d): Gram floor, interlacing (DG), (ND), window (W)          [LinAlg/Spectral, Size/Tail]
├── §5 Lemma D-3.1: (a) via L-DES(i); (b) affine line is null; (c) events   [ThmD/Proof, Probability/Gaussian]
└── Steps 2–5  DIST-1 (1.1) good-event form (DIST12 §D.0–D.5)              [Dist/Dist1]
      ├── Lemma H = L-HELL (H-pop), (H-id)                                   [Hellinger/Reduction]
      │     └── Gaussian affinity closed form                               [Probability/Gaussian]
      ├── Lemma T (T.md): Dudley VC bound for half-spaces, Sauer–Shelah,     [Dist/Transfer]
      │     Prop. R (ghost sample + Cantelli, swaps + Hoeffding), layer cake
      ├── intercept event: ε̄ ∼ N(0, σ²/n), P(|N(0,1)| > √(2t)) ≤ 2e^{-t}    [Probability/Gaussian]
      └── Lemma X (X.md §0–§8)                                               [Dist/LemmaX]
            ├── posterior closed forms + contrast identity T01(i)            [Posterior/Conjugacy]
            │     ([P1] lem:slab, lem:IGint, prop:closed, thm:T01i)
            ├── Lemma V(a); [P1] lem:spec (smoother eigenvalues, Q monotone)  [LinAlg/Spectral]
            ├── (F1) Gamma tails real shape; (F2) lem:chi(a); (F4) Gaussian   [Probability/ChiSquare,
            │     quadratic-form mgf; Cochran; [P1] lem:num, lem:den, thm:Ta    Probability/Gaussian]
            ├── X1 noise event, X2 good models, X3 small models
            └── X4 large models: fractional moment of Bayes factors + Markov;  [Size/Tail]
                  size tail of the capped BB(1,p) prior ([P1] lem:prior)
```

Data-law plumbing used throughout (Fubini over the design then the noise, `Measure.pi` of `rowLaw`, conditioning
on `X` by product structure, outer-measure union bounds) sits in `Model/` and `ThmD/Proof`.

### 3.2 Per-lemma coverage, gap and effort

Mathlib coverage is from the Sonnet survey of the pinned rev (`plan/MATHLIB_SURVEY.md`; every name grepped or
`#check`ed). Effort is in **agent-days** of one Sonnet/Opus worker writing and repairing Lean (serial), build
iterations included; the ranges are wide because nothing of this size has been formalised in this repo yet.

| # | Module / lemma (source) | Mathlib coverage | Gap to build | Effort (agent-days) |
|---|---|---|---|---|
| 1 | Guard lemmas G-a…G-d (§1) | Gamma integral `Real.integral_rpow_mul_exp_neg_mul_Ioi` FOUND; Gaussian pdf FOUND | finiteness of the posterior normaliser; affinity ≤ 1 (Cauchy–Schwarz); non-vacuity instance | 3–5 |
| 2 | `Posterior/Conjugacy`: closed forms (eqs. HS, condpost, marglik), contrast identity T01(i) ([P1] lem:slab, lem:IGint, prop:closed, thm:T01i) | PARTIAL: no n-dim Gaussian integral with determinant; route = spectral theorem + `GaussianFourier.integral_rexp_neg_mul_sq_norm` + `Measure.map_linearMap_addHaar_eq_smul_addHaar` | completing the square in θ, the determinant integral, IG integral, orthonormal contrast basis `U` | 6–10 |
| 3 | `Scale/Basic` (L-SCALE, R′(a′)) | algebra; `gaussianReal_map_*` FOUND | `ystd` invariant under `y ↦ a + σy` makes R′(a′) definitional; draw-wise `d_H` identity | 2–3 |
| 4 | `Hellinger/Reduction` (L-HELL: H-pop, H-id) | Tonelli FOUND; 1-d Gaussian integral FOUND | closed-form affinity of two normals; pointwise bounds; (H-id) algebra | 3–5 |
| 5 | `LinAlg/Spectral` ([P1] lem:spec; L-SCORE(1); B2(a)–(c); λ_min lemma) | PARTIAL: spectral theorem, `PosDef`, `det_add_mul`, `det_fromBlocks₁₁`; Rayleigh infimum is an eigenvalue | **Courant–Fischer and Cauchy interlacing MISSING**; Loewner monotonicity of inverses/determinants; smoother eigenvalues in `[0,1)`; `D_{S∪J}/D_S` bound | 8–14 |
| 6 | `Probability/Gaussian` ((F3), (F4), D-3.1(b), rotation invariance) | `addHaar_affineSubspace` FOUND; Gaussian mgf FOUND; no `HasSubgaussianMGF` instance or tail | `E exp(zᵀAz/2) = det(I−A)^{-1/2}` (MISSING), Gaussian tail via sub-Gaussian bridge, `N_n(0,I)` invariance under orthogonal maps | 5–8 |
| 7 | `Probability/ChiSquare` ((F1), (F2), Cochran) | Chernoff `measure_ge_le_exp_mul_mgf`, `iIndepFun.mgf_sum` FOUND; `gammaMeasure` only | **Cochran MISSING**; χ² and Gamma mgf; Laurent–Massart; Gamma tails for real shape; inverse-gamma concentration | 8–12 |
| 8 | `Probability/SubExp` (Bernstein, for B1/B2-core) | Chernoff, Hoeffding, Hoeffding's lemma FOUND | two-sided Bernstein for sub-exponential i.i.d. sums (MISSING) | 4–6 |
| 9 | `Design/Basic` (L-DES: B1, B2-core, B2, window D-1.1, `n_B`) | covering numbers exist; no `(1+2/ε)^d` bound | volumetric 1/10-net bound; union over supports; B1 Chernoff for `ζ²−1`; event algebra | 8–12 |
| 10 | `Dist/Transfer` (Lemma T: T1–T5, Prop. R, layer cake) | Sauer–Shelah `Finset.card_shatterer_le_sum_vcDim` FOUND (Finset families); Hoeffding FOUND; Chebyshev FOUND | Cantelli (short); Dudley's VC bound for half-spaces (linear algebra); binomial-sum bound; **ghost-sample symmetrisation on product measures** (measurability of the sup event or an outer-measure version) | 12–20 |
| 11 | `Size/Tail` (cutoff `mₙ(t)`, B2(d), prior size tail [P1] lem:prior) | elementary | `Nat.choose` ratio identities, geometric tails, the window arithmetic | 3–5 |
| 12 | `Dist/LemmaX` (X.md §0–§8: Lemma V(a), X1–X4; [P1] lem:num, lem:den, thm:Ta) | built on 2, 5, 6, 7, 11 | the longest step: noise event, good-model bound from the conditional Normal–IG laws, small models, fractional moment `λ = (4A+1)/(4A+2)` of Bayes factors + Markov, constants `C, M₀, n₀` | 20–35 |
| 13 | `Dist/Dist1` (DIST12 §D.0–D.5: levels `d₁`, events `𝒯`, `𝓘`, (D.3), (1.1)) | built on 4, 10, 12 | assembly and union bounds | 4–6 |
| 14 | `ThmD/Proof` (PROOF.md §3–§6, D-1.1, D-1.2, D-3.1; data-law plumbing: rows as `Measure.pi`, Fubini design-then-noise, outer-measure union bounds) | `iIndepFun_pi`, `Measure.pi_map_pi`, Tonelli FOUND; `Real.log_div_sqrt_antitoneOn` (D-1.2) FOUND | conditioning on the design for a triangular array whose types depend on `n`; constants `c_H, M₀, n₀(M)` | 6–10 |
| 15 | Neon module reviews, fixes, final audit and fidelity council | — | — | 5–8 |

### 3.3 Overall estimate and risks

**Total: about 100–160 agent-days** of serial worker time (roughly 20–35k lines of Lean), i.e. **about 14–22 weeks
wall-clock** at one worker at a time with Neon reviews, or **about 9–14 weeks** if two workers run on independent
modules (e.g. `LinAlg`/`Probability` in parallel with `Dist/Transfer`). CP2 (shared lemmas: modules 1–9 and 11) is
about 55% of the total. For comparison, the old plan (`Theory_work/Dept/wave1_plan/LEAN_PLAN.md`) estimated 10–20
person-weeks for Thm D alone **with** axioms G1, P1–P4 allowed; the new brief forbids every axiom, which adds
modules 6–8 and the Cochran / Courant–Fischer gaps.

**Risks, in order.**
1. **Lemma X (top risk).** Long, constant-heavy, and it rests on the locked [P1] T01 proof
   (`Theory_work/Old_Projects/.../T01_T02_contrast_dimension/PROOF_v3.tex`: lem:num, lem:den, thm:Ta, T01(i)), which is
   not among the brief's shared lemmas and has not been re-read for this task. A formalisation gap there triggers the
   counterexample rule.
2. **Lemma T symmetrisation.** The ghost-sample argument needs Fubini on a supremum over an uncountable class;
   either the measurability claim of T.md (`Ω_T` measurable) is formalised or the argument is redone with outer
   measures. Mathlib has no empirical-process library.
3. **Matrix analysis and Gaussian quadratic forms.** Courant–Fischer, interlacing, Cochran and the determinant
   formula (F4) are all missing from Mathlib and are needed in several places.
4. **Triangular-array plumbing.** Types depend on `n` (`Fin (p n)`); conditioning on the design must be done by hand
   with `Measure.pi` and product measures.
5. **Build cost.** Each file importing Mathlib takes 2–5 min to elaborate on Owls at 8 cores; iteration speed bounds
   throughput.

### 3.4 Questions for HQ / the owner

- **Q1.** Encode the paper's remark on `n₀(M)` (T l.241–244: `n₀(M)` depends only on `M`, the constants and the
  onset `n_c` at one window `c = C_q M + 1`) as a second, stronger Lean theorem? It is provable by the same proof
  and makes the remark machine-checked too. Lead's recommendation: yes, as a corollary at CP3 (cheap; it does not
  change the main statement).
- **Q2.** Approve deviations D1–D3 (§1).
- **Q3.** Staffing: allow two concurrent Sonnet workers on independent modules (cuts wall-clock by about a third)?
  The brief says "serially and lean"; the lead will keep one worker unless told otherwise.
