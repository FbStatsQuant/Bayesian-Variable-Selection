# Checkpoint 1: Theorem 3 (`thm:mis`) statement (Lean)

**Note (2026-12-22).** The main now lives in `SmcBvs/ThmM/Proof.lean`, not in `Statement.lean`; words such as "`sorry` at CP1" below are the
CP1 record. Every main is proved; the current check of all mains is `REVISION_2026-12.md`.

**SIGNED by HQ (owner delegation), 2026-12-09, at `3ca0a822` (logged on `main` @ `b7d9fef5`)** (Astra + Fable CP SIGN WITH CONDITIONS; zero statement changes; `SmcBvs.thm_mis` frozen in `Statement.lean`; all three documentation/plan conditions satisfied below). Written by worker W1-CP1 (Claude Opus 5.5, high) on `work/thm3-cp1` from `origin/lean/thm3` (`17d8300f`).

Task THM3 (`Lean/tasks/THM3/BRIEF.md`). Branch `lean/thm3`.
Signed text: `Theory_work/Dept/t3/THM3.md` Part A §1.1–§1.2 (verbatim [P1F] §1.1–§1.2) and Part B (ledger row L-08),
SIGNED 2026-12-07 by HQ under owner delegation; the Lean delta is Part I (L3-Δ0 … L3-Δ6).
Manuscript statement: `Manuscript/jrssb_draft/sections/04_main_results.tex` l.133–157 (`\label{thm:mis}`),
`sections/03_assumptions.tex` l.148–166 (A8), `sections/02_model_method.tex` (`sec:set-post`, `sec:set-dens`,
`sec:set-cand`, eq. `pseudo`), appendix §A.4 `appendix/A3_thm3.tex` (`\label{app:thm3}`; l.1–85 conventions and inputs,
l.514–560 the setting and the remarks).
Lean file: `Lean/SmcBvs/ThmM/Statement.lean` (1 main declaration `SmcBvs.thm_mis`; proof `sorry` at CP1).

## 0. The Lean statement (`SmcBvs.thm_mis` in `SmcBvs/ThmM/Statement.lean`)

No `variable` blocks and no hidden instances. The only instance binder is `[MeasurableSpace Ω]`, which `Measure Ω`
needs in order to typecheck. `IsProbabilityMeasure Q` and `IsProbabilityMeasure P` are explicit fields of
`FixedCandA8a`. Every hypothesis is explicit: `(hA8a : FixedCandA8a k Q P Z)` on the theorem and `FixedCandA8b Q` as
the premise of conjunct (2).

```
theorem thm_mis (k : ℕ) {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) :
    (0) IsUniqueLogScoreMax Q (alphaC Q) (betaC Q) (sigma2C Q) ∧
    (1) (∃ Ω0, MeasurableSet Ω0 ∧ P Ω0 = 1 ∧ ∀ ω ∈ Ω0,
          eventually ¬ Exceptional (prefixData Z n ω) ∧ (i) ∀ ε > 0, Π{d_H > ε ∣ D_n} → 0 ∧ (ii) Π(S ⊇ S₀^𝒞 ∣ D_n) → 1) ∧
    (2) (FixedCandA8b Q → ∃ Ωstar, MeasurableSet Ωstar ∧ P Ωstar = 1 ∧ ∀ ω ∈ Ωstar,
          [the three items of (1)] ∧ (iii) Π(S₀^𝒞 ∣ D_n) → 1 ∧
          eventually (mpm D_n = S₀^𝒞 ∧ ∀ S, IsHPM D_n S ↔ S = S₀^𝒞))
```

Supporting declarations (all new, all in `namespace SmcBvs`, `St` = `ThmM/Statement.lean`):
`prefixData` (l.49), `popMeanX`, `popMeanY`, `popCovX`, `popCovXY`, `popVarY`, `popRisk`, `popRiskInf` (l.55–77),
`betaC`, `alphaC`, `sigma2C`, `epsC`, `S0C` (l.82–97), `expectedLogScore`, `gaussLinearLaw`, `IsUniqueLogScoreMax`
(l.102–131), `dH_mis` (l.137), `FixedCandA8a` (l.147), `FixedCandA8b` (l.171), `thm_mis` (CP1 stub at `Statement.lean:183`; moved verbatim to `ThmM/Proof.lean:34` once proved).

Reused (unchanged) from the verified baseline: `Data`, `Exceptional` (`Model/Data.lean:23,52`); `postProb`,
`DrawEvent`, `fittedMean`, `sigma2Orig` (`Posterior/Basic.lean:40,49,57,60`); `phi`, `hellinger`
(`Hellinger/Basic.lean:19,22`); `postModel`, `mpm`, `IsHPM` (`ThmS/Statement.lean:84,90,95`).

Wired into `Lean/scripts/check.sh` `MAINS` (`"SmcBvs.thm_mis"`) and `Lean/SmcBvs.lean` (`import SmcBvs.ThmM.Statement`, `SmcBvs.ThmM.Proof`, and supporting `ThmM.*` modules).

## 1. Clause-by-clause fidelity map

`THM3.md` line numbers at `17d8300f`; `04` = `sections/04_main_results.tex`; `03` = `sections/03_assumptions.tex`;
`02` = `sections/02_model_method.tex`; `A3` = `appendix/A3_thm3.tex`.

| # | Signed clause | Lean form | Deviation |
|---|---|---|---|
| 1 | `THM3.md` l.47–50, L-08 l.98; `03` l.149–150: `𝒞` a fixed set of candidates with `2 ≤ |𝒞| < ∞`; `x_𝒞` in original units | `k : ℕ` fixed (a theorem parameter, not indexed by `n`), `𝒞` relabelled `Fin k` (as `A3` l.18 "relabel `𝒞 = {1,…,k}`"); `FixedCandA8a.k_ge_two : 2 ≤ k`; finiteness built in | **D-M4** |
| 2 | L-08; `03` l.149: the pairs `(x_{𝒞,i}, y_i)`, `i = 1, 2, …`, form **one** i.i.d. sequence of copies of `(x_𝒞, y)`, whose joint law is fixed (does not depend on `n`) | `Z : ℕ → Ω → (Fin k → ℝ) × ℝ` on one space `(Ω, P)`; fields `P_prob`, `Q_prob`, `Z_meas`, `Z_indep : iIndepFun Z P` (mutual independence), `Z_law : ∀ i, P.map (Z i) = Q` (one fixed law `Q`, no `n`) | **D-M4** |
| 3 | `THM3.md` l.47–49: candidate data `D_n^𝒞 = ((x_{𝒞,i}, y_i))_{i≤n}`; `04` l.143 "all statements hold along one i.i.d. sequence" | `prefixData Z n ω : Data n k := fun i => Z i.val ω` (the first `n` rows of the one sequence; the `n`-th data set extends the `(n-1)`-th) | **D-M4** (0-based index) |
| 4 | L-08(a); `03` l.152: `E y² < ∞`, `E ‖x_𝒞‖² < ∞` | `y_memLp : MemLp (·.2) 2 Q`; `x_memLp : ∀ j, MemLp (·.1 j) 2 Q` (`E‖x‖² = Σ_j E x_j²`, so coordinatewise `L²` ⇔ `E‖x‖² < ∞`) | none |
| 5 | L-08(a): `Var(x_𝒞)` nonsingular | `cov_nonsing : (popCovX Q).det ≠ 0`, `popCovX Q j l = ∫ (x_j - E x_j)(x_l - E x_l) dQ` | none (`MemLp` makes every entry a true covariance, no Bochner junk) |
| 6 | L-08(a): `σ_𝒞² > 0`, `σ_𝒞²` the minimum of `E(y - α - x_𝒞ᵀβ)²` (`THM3.md` l.51–55, `02` eq. `pseudo`) | `sigma2_pos : 0 < popRiskInf Q`, `popRiskInf Q = ⨅ (a, b), popRisk Q a b` | **D-M1** |
| 7 | `THM3.md` l.51–55; `02` eq. `pseudo`: `(α_𝒞, β^𝒞) = argmin E(y - α - x_𝒞ᵀβ)²`, unique when `Var(x_𝒞)` nonsingular; `σ_𝒞²` the minimum; `ε_𝒞` the residual; `S₀^𝒞 = supp β^𝒞` | `betaC Q = (popCovX Q)⁻¹ *ᵥ popCovXY Q`; `alphaC Q = E y - Σ_j E x_j · betaC Q j`; `sigma2C Q = popRisk Q (alphaC Q) (betaC Q)`; `epsC Q z = y - alphaC Q - xᵀ betaC Q`; `S0C Q = {j | betaC Q j ≠ 0}` | **D-M2** |
| 8 | `THM3.md` l.106–109; `04` l.141–142: `f₀ = P_{x_𝒞}(dx) φ(y; α_𝒞 + xᵀβ^𝒞, σ_𝒞²)` is **defined** as the Gaussian linear law that maximises `E log φ(y; α + x_𝒞ᵀβ, σ²)`, uniquely by A8(a) | conjunct **(0)** `IsUniqueLogScoreMax Q (alphaC Q) (betaC Q) (sigma2C Q)`: `var_pos` (`0 < σ_𝒞²`), `integrable` (every log score is in `L¹(Q)`), `le_max` (maximiser over `(a, b, s² > 0)`), `max_unique` (unique), `law_ident` (`gaussLinearLaw (Q.map Prod.fst) a b s²` determines `(a, b, s²)`, `A3` Lemma M0(e) "distinct parameters give distinct laws") | **D-M7** |
| 9 | `THM3.md` l.72–74; `02` eq. `dens`: the law of a draw has marginal `P_{x_𝒞}` and conditional density `φ(y; ȳ + (x - x̄)ᵀβ, σ²)`, `β_j = s_y ϑ_j / ŝ_j`, `σ² = s_y² τ²` | `fittedMean D S θ` and `sigma2Orig D v` (baseline, `Posterior/Basic.lean:57,60`) | none (inherited) |
| 10 | `THM3.md` l.75–79; `02` eq. `hell`: `d_H²(f, g) = 1 - ∫√(f g) dν`, `ν = P_{x_𝒞} ⊗ Leb`; `d_H(f, f₀)` compares two Gaussian conditional laws averaged over the same `P_{x_𝒞}`, whatever the law of `y` | `dH_mis Q D S θ v = hellinger (Q.map Prod.fst) (fittedMean D S θ) (sigma2Orig D v) (x ↦ alphaC Q + xᵀ betaC Q) (sigma2C Q)` | none (`P_{x_𝒞}` is the true marginal `Q.map Prod.fst`, not a sample object) |
| 11 | `THM3.md` l.59–71, l.109; `04` l.143: `Π(· ∣ D_n^𝒞)` is the posterior of Theorems 1–2 run on the candidate data, `p` replaced by `|𝒞|`; `MPM = {j : PIP_j > 1/2}`; `HPM = argmax_S Π(S ∣ D_n^𝒞)` (any tie rule) | `postProb (prefixData Z n ω) E` with `p := k`; `postModel`, `mpm`, `IsHPM` (baseline) | `D3` (inherited), **D-M6** |
| 12 | `THM3.md` l.81–86: data sets without a defined posterior count as failures; "In Theorem 3 this convention plays no part in the limits: under A8(a), almost surely, for all large `n` the data set has a defined posterior" | first item of each path conclusion: `∀ᶠ n in atTop, ¬ Exceptional (prefixData Z n ω)` (`Exceptional` = fewer than two non-constant columns or constant response, `Model/Data.lean:52`) | **D-M8** |
| 13 | `THM3.md` l.100; `04` l.134: `P*`-almost surely (**one null set for all `ε`**) | `∃ Ω0 : Set Ω, MeasurableSet Ω0 ∧ P Ω0 = 1 ∧ ∀ ω ∈ Ω0, …`, with `∀ ε` **inside** `∀ ω ∈ Ω0` | **D-M5** |
| 14 | `THM3.md` l.101; `04` l.136: (i) `Π{d_H(f, f₀) > ε ∣ D_n^𝒞} → 0` for every fixed `ε > 0` | `∀ ε : ℝ, 0 < ε → Tendsto (fun n => postProb (prefixData Z n ω) (fun S θ v => ε < dH_mis Q (prefixData Z n ω) S θ v)) atTop (nhds 0)` | none |
| 15 | `THM3.md` l.102; `04` l.137: (ii) `Π(S ⊇ S₀^𝒞 ∣ D_n^𝒞) → 1` | `Tendsto (fun n => postProb (prefixData Z n ω) (fun S _ _ => S0C Q ⊆ S)) atTop (nhds 1)` | none |
| 16 | `THM3.md` l.100–102, l.113: (i), (ii) under "A8(a)" = the sampling clause + (a) | conjunct **(1)**, hypotheses `hA8a : FixedCandA8a k Q P Z` only | none |
| 17 | L-08(b); `THM3.md` l.103; `03` l.153; `04` l.138–139: `E(x_j² ε_𝒞²) < ∞` for every `j ∈ 𝒞` | `FixedCandA8b Q := ∀ j, Integrable (fun z => (z.1 j)² · (epsC Q z)²) Q` | **D-M3** |
| 18 | `THM3.md` l.103–104; `04` l.138–140: (iii) under A8(b) in addition: `Π(S₀^𝒞 ∣ D_n^𝒞) → 1`, and `HPM = MPM = S₀^𝒞` for all large `n` | conjunct **(2)**: `FixedCandA8b Q → …`: `Tendsto (fun n => postModel (prefixData Z n ω) (S0C Q)) atTop (nhds 1)` and `∀ᶠ n in atTop, mpm (prefixData Z n ω) = S0C Q ∧ ∀ S, IsHPM (prefixData Z n ω) S ↔ S = S0C Q` | **D-M6** |
| 19 | `THM3.md` l.113–115; `04` l.145–146: "Under (a) and (b) one event of probability one serves the three conclusions and all `ε`" | conjunct (2) gives **one** `Ωstar` on which (i), (ii), (iii), the MPM/HPM clause and the defined-posterior clause all hold, `ε` inside | **D-M5** |
| 20 | `THM3.md` l.111; `04` l.143: `S₀^𝒞 = ∅` is covered | no hypothesis excludes it: there is no `S0C Q ≠ ∅` or `1 ≤ (S0C Q).card` premise (contrast `SelAssumptions.s0_pos` of Theorem 2); non-vacuity witness 2 (§4) has `S0C Q = ∅` | none |
| 21 | L-08: "Results concern `n ≥ 2|𝒞|`. In this range `K = |𝒞|` whenever all candidate columns are retained" | not a separate clause: every conclusion is a limit or an "eventually" statement, so a finite set of `n` is irrelevant; the cap `K` is the baseline's `Omega D` | none (scope; asymptotic) |
| 22 | `THM3.md` §1.5 notes 1–5; `04` l.149–154 plain English; commentary notes 10–12 | not encoded (notes, remarks and commentary are not hypotheses or theorem clauses); note 5 non-claims verified absent in §3 | scope |

### 1.1 Deviations, complete list

Inherited from Theorems 1 and 2 (already signed by HQ):
- **D3:** Bayes-formula posterior pointwise in the data (`postProb`); closed forms are proved, not assumed.
- `D1`, `D2`, `D-S1`, `D-S2` are **not used**: no `Dimension` (the candidate set is fixed), no `lambdaMin`, no outer
  probability (every conclusion is pathwise on a measurable event), and the HPM clause has its own form (`D-M6`).

New for Theorem 3 (none weakens the signed text):
- **D-M1 (`σ_𝒞² > 0` as `0 < popRiskInf Q`; `⨅` for the minimum).** The signed `σ_𝒞²` is "the minimum" of
  `E(y - α - x_𝒞ᵀβ)²`. The hypothesis is written with the infimum `⨅ p : ℝ × (Fin k → ℝ), popRisk Q p.1 p.2`, so it
  presupposes neither attainment nor the closed form of the minimiser (both are content of `A3` Lemma M0(a), to be
  proved). Junk-value check: `ℝ`'s `⨅` is `sInf (Set.range _)`; the range is nonempty and bounded below by `0` (each
  `popRisk` is a Bochner integral of a nonnegative function, hence `≥ 0`), so `⨅` is the true infimum, not the junk
  value of an unbounded set; and under `y_memLp`, `x_memLp` every integrand `(y - a - xᵀb)²` is integrable, so each
  `popRisk Q a b` is the true expectation, not Bochner's `0`. Consistency with `sigma2C`: `sigma2C Q` is one of the
  values in the range, so `popRiskInf Q ≤ sigma2C Q`; conclusion (0) gives `sigma2C Q = popRiskInf Q` (see `D-M2`).
  So `0 < popRiskInf Q` is exactly the signed `σ_𝒞² > 0`, and is not stronger.
- **D-M2 (the target in closed form).** Eq. `pseudo` defines `(α_𝒞, β^𝒞)` as the argmin. The Lean definitions use
  the solution of the normal equations, `β^𝒞 = Var(x_𝒞)⁻¹ Cov(x_𝒞, y)`, `α_𝒞 = E y - (E x_𝒞)ᵀβ^𝒞` (`A3` Lemma M0(a),
  l.157–159), with Mathlib's `Matrix.inv` (`Ring.inverse det • adjugate`, the true inverse when `det ≠ 0`). Conclusion
  (0) **certifies** that this is the eq. `pseudo` target, so the definitional choice cannot drift silently: for any
  `(a, b)`, put `r := popRisk Q a b ≥ popRiskInf Q > 0`; then `expectedLogScore Q a b r = -½ log(2πr) - ½`, and
  `expectedLogScore Q α_𝒞 β^𝒞 σ_𝒞² = -½ log(2πσ_𝒞²) - ½` (`σ_𝒞² = popRisk` at the target, by definition). If
  `r ≤ σ_𝒞²`, then `le_max` forces equality, and `max_unique` gives `(a, b) = (α_𝒞, β^𝒞)`. Hence `(alphaC, betaC)` is
  the unique minimiser of `popRisk` and `sigma2C Q = popRiskInf Q` (this short derivation is informal, not part of the
  Lean statement).
- **D-M3 (A8(b) as `Integrable`).** `E(x_j² ε_𝒞²) < ∞` is written `Integrable (fun z => (z.1 j)² (epsC Q z)²) Q`, not
  as a bound on a Bochner integral `∫ … ∂Q`, which is `0` for non-integrable functions and would make the hypothesis
  vacuous. The integrand is continuous, hence strongly measurable, and nonnegative, so `Integrable` is exactly
  `∫⁻ ofReal(x_j² ε_𝒞²) dQ < ∞`, i.e. the signed `E(x_j² ε_𝒞²) < ∞`.
- **D-M4 (the sampling clause).** "One i.i.d. sequence from one fixed law" is `iIndepFun Z P` (mutual independence of
  the whole sequence) plus `P.map (Z i) = Q` for every `i`, with `Z i` measurable and `P`, `Q` probability measures.
  `Q_prob` is implied by `P_prob`, `Z_meas`, `Z_law` (a pushforward of a probability measure); it is listed for
  readability and costs nothing. Rows are indexed from `0`, and `D_n^𝒞` is `prefixData Z n ω`, the rows `0, …, n-1`
  (the signed `i = 1, …, n`; a relabelling). The fixed candidate set is `Fin k` (`A3` l.18 relabels in the same way).
- **D-M5 (`P*`-almost surely, one null set).** Encoded as `∃ Ω0 : Set Ω, MeasurableSet Ω0 ∧ P Ω0 = 1 ∧ ∀ ω ∈ Ω0, …`
  with `∀ ε > 0` inside. This is the literal "one null set for all `ε`" and is stronger than `∀ ε, ∀ᵐ ω ∂P, …`. The
  measurability of `Ω0` matches `A3` l.69–74 ("one measurable event `Ω⋆` with `P*(Ω⋆) = 1`") and is equivalent to a
  `∀ᵐ` form (every `P`-a.e. set contains a measurable set of full measure), and—by monotonicity of `Π{d_H > ε ∣ D_n}`
  in `ε`—equivalent to intersecting over countable rational thresholds `ε_m = 1/(m + 1)`. Under (a) and (b), conjunct (2) gives one
  `Ωstar` for all conclusions and all `ε` (row 19); `Ωstar` is existential (the proof will take `Ω₀ ∩ Ω₁`, `A3` l.71).
- **D-M6 (HPM under any tie rule).** "`HPM = MPM = S₀^𝒞` for all large `n`" with HPM "any tie rule" is encoded as:
  eventually `mpm D_n = S₀^𝒞` and `∀ S, IsHPM D_n S ↔ S = S₀^𝒞`. (→): every maximiser of `Π(· ∣ D_n^𝒞)` over all
  subsets of `Fin k` is `S₀^𝒞`, so every tie rule returns `S₀^𝒞`; (←): `S₀^𝒞` is a maximiser, so the arg max is
  nonempty. This covers every tie rule at once, and it is what the proof gives (`A3` (I-4)(2): `π(S₀) > ½` ⇒ `S₀` is
  the unique maximiser and `MPM = S₀`). It replaces the tie-rule-function quantification of `D-S2`, which is not
  needed when the maximiser is unique.
- **D-M7 (`f₀` "defined as the unique log-score maximiser").** The signed sentence asserts a fact ("uniquely by
  A8(a)"). It becomes conjunct (0) of the conclusion, `IsUniqueLogScoreMax Q (alphaC Q) (betaC Q) (sigma2C Q)`, with
  five fields: `var_pos`; `integrable` (each `z ↦ log φ(y; a + xᵀb, s²)` is in `L¹(Q)`, so `expectedLogScore` is a
  genuine expectation and a maximum cannot be reached through Bochner's `0` default); `le_max`; `max_unique`; and
  `law_ident` (the Gaussian linear law `g_{a,b,s²} = P_{x_𝒞}(dx) φ(y; a + xᵀb, s²) dy` determines `(a, b, s²)`), so
  "unique maximising parameters" and "unique maximising law" coincide, as in `A3` Lemma M0(e). The quantification is
  over `s² > 0` only (`phi` uses `s2.toNNReal`; `s² ≤ 0` is not a Gaussian law).
- **D-M8 (defined posterior, eventually).** The setting sentence of `THM3.md` l.84–86 ("under A8(a), almost surely,
  for all large `n` the data set has a defined posterior") is made an explicit conclusion on the same event:
  `∀ᶠ n in atTop, ¬ Exceptional (prefixData Z n ω)`. It shows that the convention for exceptional data sets plays no
  part in the limits. The further words "no candidate is dropped and every subset of `𝒞` is a model" (`A3` Lemma
  F2(a)) are a proof fact and are not stated.

## 2. (Reserved; Corollary 2 is out of scope)

Corollary 2 (`cor:many`, `THM3.md` §1.3, L3-Δ2 … L3-Δ5) is a separate task (`lean/cor2`); nothing of it is stated here.
L3-Δ1 ("Theorem 3: no formal change … (b) as a separate added premise of (iii) … one null set for all `ε` … P6 in
O-form is enough for (iii)") is implemented by rows 13–19.

## 3. Non-claims (signed note 5; commentary notes 3, 4, 10), explicit verification

| Non-claim | Source | Verified ABSENT in `ThmM/Statement.lean` |
|---|---|---|
| 1. **No rate** (for the density, for inclusion, or for exact support) | note 5; `04` l.149–154 | every conclusion is a `Tendsto … atTop` or `∀ᶠ n in atTop` statement; no `epsN`, `rN`, `n ^ (-…)` or explicit `N(ω)` appears |
| 2. **No recovery of the true conditional law** of `y` given `x_𝒞` | note 5; `04` l.153 "the theorem claims neither recovery of that law …" | the only law the conclusions mention is `f₀` (through `dH_mis` and `IsUniqueLogScoreMax`); nothing relates `f₀` to the conditional law of `Q` |
| 3. **No calibrated uncertainty** (credible sets, coverage) | note 5; `04` l.154 | no coverage, credible-set or frequentist-probability statement about the posterior |
| 4. **No necessity of A8(b)** | note 3 (sufficient, "its necessity is not claimed"); note 10 / Proposition N (commentary) | A8(b) appears only as the premise `FixedCandA8b Q → …` of conjunct (2); no converse; Proposition N is not formalised (`THM3.md` Part I, phase-2 notes) |
| 5. **No law changing with `n`, no growing candidate set** | note 5 | `Q` and `k` are fixed parameters; `Z_law : ∀ i, P.map (Z i) = Q` |
| 6. **No candidate set chosen from the same data** | note 5 | `k` and the column order are fixed before `Z`; the posterior uses all `k` columns |
| 7. **No laws without second moments; no exactly collinear candidates** | note 5 | `y_memLp`, `x_memLp`, `cov_nonsing` are hypotheses |
| 8. **No KL-projection claim** | note 4 | no Kullback–Leibler divergence appears; `f₀` is characterised by the log score only (witness 2 of §4 has infinite KL from every Gaussian law) |
| 9. **`S₀^𝒞 = ∅` is covered** (a positive claim, checked here because it is easy to lose) | `THM3.md` l.111; `04` l.143 | no `S0C Q ≠ ∅` / `1 ≤ card` hypothesis; at `S0C Q = ∅`, (ii) is `Π(True) → 1` (`A3` l.531–533: `A3:sec-ii`, first sentence), and (iii) is `Π(∅ ∣ D_n) → 1` with `HPM = MPM = ∅`, a non-trivial claim |

## 4. Non-vacuity check (explicit witnesses)

In both witnesses: `k = 2`, `Ω = ℕ → (Fin 2 → ℝ) × ℝ`, `P = Measure.infinitePi (fun _ => Q)`, `Z i ω = ω i`.
Then `P_prob` holds, `Z_meas` holds (evaluations are measurable), `Z_indep` is Mathlib's `iIndepFun_infinitePi`
(`Mathlib/Probability/Independence/InfinitePi.lean:125`, with `X i = id`), and `Z_law` is `infinitePi_map_eval`
(`Mathlib/Probability/ProductMeasure.lean:478`). So the sampling clause is satisfiable for every probability law `Q`.

1. **Standard Gaussian linear model** (the well-specified case). `x ~ N(0, I₂)`, `y = x₁ + e`, `e ~ N(0, 1)`
   independent of `x`. `E y² = 2`, `E‖x‖² = 2`, `popCovX Q = I₂` (`det = 1`), `popCovXY Q = (1, 0)`, so
   `betaC Q = (1, 0)`, `alphaC Q = 0`, `sigma2C Q = 1`, `S0C Q = {0}`; `popRisk Q a b = a² + (1 - b₀)² + b₁² + 1`, so
   `popRiskInf Q = 1 > 0`. A8(b): `E(x_j² ε²) = E x_j² · E e² = 1 < ∞`. Here `f₀` is the true law, (i) is posterior
   consistency, and (iii) is exact selection of `{0}`.
2. **Discrete Bernoulli response** (misspecified; note 4's example; `S₀^𝒞 = ∅`). `x ~ N(0, I₂)` and
   `y ~ Bernoulli(1/2)` independent of `x`. `E y² = 1/2`, `E‖x‖² = 2`, `popCovX Q = I₂`, `popCovXY Q = 0`, so
   `betaC Q = 0`, `alphaC Q = E y = 1/2`, `S0C Q = ∅`, and `popRisk Q a b = 1/4 + (1/2 - a)² + |b|²`, so
   `sigma2C Q = popRiskInf Q = 1/4 > 0`. A8(b): `ε = y - 1/2 = ±1/2` independent of `x`, `E(x_j² ε²) = 1/4 < ∞`.
   Conclusion (0) holds non-trivially: `expectedLogScore Q a b s² = -½ log(2πs²) - (1/4 + (1/2 - a)² + |b|²)/(2s²)`,
   uniquely maximised at `(1/2, 0, 1/4)`, i.e. `f₀ = P_x ⊗ N(1/2, 1/4)`, although `Q` gives mass one to
   `{y ∈ {0, 1}}` and every Gaussian linear law gives it mass zero (infinite KL from every working law). At `S₀^𝒞 = ∅`,
   inclusion `(ii)` (`Π(S ⊇ ∅ ∣ D_n) = 1` on every data set with a defined posterior) is automatic, whereas conclusion
   `(iii)` (`Π(∅ ∣ D_n) → 1`, `MPM = ∅`, and `∅` is the unique HPM eventually, almost surely) is substantive.

Neither witness makes a hypothesis contradictory, nor renders the theorem vacuous as a whole (at `S₀^𝒞 = ∅`, inclusion `(ii)` is automatic while `(0)`, `(i)`, and exact selection `(iii)` are substantive): `postProb` is a genuine probability
on non-exceptional data sets (`postNum_univ_pos_lt_top`, `Posterior/ClosedForm.lean`), and `hellinger` takes values
in `[0, 1]`.

## 5. Sizing note: the law of the iterated logarithm (input I-6) is in-house

- **Absent from Mathlib.** At the pinned Mathlib rev `065356127b1d` (Lean `v4.35.0-rc2`), a search of
  `Mathlib/Probability/` finds no law of the iterated logarithm; the only hit for "iterated logarithm" in all of
  Mathlib is `Analysis/SpecialFunctions/Log/InvLog.lean` (the derivative of `log ∘ log`), unrelated. Kronecker's
  lemma (summation) is also absent (the "Kronecker" hits are the delta and the matrix product).
- **What is needed.** Only the **upper half, O-form** (`THM3.md` L3-Δ1: "P6 in O-form is enough for (iii)"; `A3`
  Lemma L, l.433–457): for i.i.d. real `W_i` with `E W = 0`, `E W² < ∞`, almost surely, for all large `n`,
  `(Σ_{i≤n} W_i)² ≤ (E W² + δ) · 2n log log n` for a fixed `δ > 0` (applied to the `k + 1` coordinates of `Z u`, both
  signs, then a finite intersection). The lower half and the exact `limsup` constant are not needed.
- **Mathlib parts that help.** Doob's maximal inequality (`MeasureTheory.maximal_ineq`,
  `Probability/Martingale/OptionalStopping.lean:144`), Chernoff via the mgf (`ProbabilityTheory.measure_ge_le_exp_mul_mgf`,
  `Probability/Moments/Basic.lean:429`), Borel–Cantelli (`MeasureTheory.measure_limsup_atTop_eq_zero`,
  `MeasureTheory/OuterMeasure/BorelCantelli.lean:62`), and the strong law for (I-5)
  (`ProbabilityTheory.strong_law_ae_real`, `Probability/StrongLaw.lean:597`).
- **Estimate.** `ThmM/LILCore.lean` formalises the upper Hartman–Wintner LIL via **de Acosta's valid finite-variance
  truncation step**: `E Σ_n |W_n| · 1{|W_n| > τ √(n / log log n)} / √(n log log n) ≤ C · E W² / τ`, followed by
  Kronecker's lemma for the truncated/tail means, an exponential Taylor bound + elementary Doob maximal inequality
  for the bounded part, geometric blocks, and First Borel–Cantelli. (Unlike `Σ_n P(|W| > c √(n / log log n)) < ∞`,
  which is false under `E W² < ∞` alone—e.g., `P(W² > t) = 1/[t log t (log log t)²]`—de Acosta's weighted tail
  expectation holds whenever `E W² < ∞`.) The proof handles `ς = 0` separately without dividing by `ς` and exposes
  the direct eventual `δ`-bound (avoiding unbounded real `limsup` traps). Realistic sizing: **~800–1500 lines**
  (`PLAN.md`); `LILCore` is the critical path of the task and is needed for (iii) only ((i) and (ii) use SLLN alone).

## 6. Build record

- **2026-12-09, NOTS staged `check.sh --allow-sorry` (Slurm job `3164662`):** `smclean-thm3-chk`, 16 cores on
  `bb2u22c1`, commit `090b465dff4c22972e5f0fca549d47f23194cf5f` (`lean/thm3`), Lean `4.35.0-rc2` (`11acb17ec6b0`),
  Mathlib rev `065356127b1dc0016f66b7283ce0ce2c4055aa55` (`Mathlib up to date (no rebuild); mode=staged`), log
  `/scratch/fb31/smc_lean/logs/thm3-cp1-3164662.out`:
  - `== 1. build`: `Build completed successfully (9050 jobs).` Zero errors; exactly 1 warning:
    `warning: SmcBvs/ThmM/Statement.lean:183:8: declaration uses 'sorry'` (the CP1 `thm_mis` placeholder).
  - `== 2. source audit (comments stripped)`: `sorry: 1` (`SmcBvs/ThmM/Statement.lean: 1`), `admit: 0`,
    `native_decide: 0`, `axiom: 0`.
  - `== 3. axiom audit`: all 14 existing `MAINS` depend **only** on `[propext, Classical.choice, Quot.sound]`;
    `SmcBvs.thm_mis` depends **only** on `[propext, sorryAx, Classical.choice, Quot.sound]`.
  - `== result`: **`CHECK PASSED (checkpoint mode: sorries reported above)`** (`exit 0`, 5m47s).
  - Immutability guard note: `statement_guard.sh` exited 2 because `Lean/tasks/SHORT/guard/` resides on the SHORT
    branch rather than `9ae4b5eb`; verified `git diff 9ae4b5eb..HEAD` over all 14 existing mains and their statement
    closure (`ThmD/`, `ThmS/`, `Cor2G/`, `Assumptions/`, `Design/`, `Hellinger/`, `LinAlg/`, `Model/`, `Posterior/`,
    `Prior/`, `Probability/`, `Scale/`, `lean-toolchain`, `lakefile.toml`, `lake-manifest.json`) is empty.
- **2026-12-09, NOTS staged `check.sh` FINAL mode (Slurm job `3165044`):** `smclean-thm3-chk`, 16 cores on
  `bc12u21n2`, Lean-verified commit `0dd784fb451d880d2cadad10a7bfa14d2d571a1c` (`lean/thm3`), logs
  `/scratch/fb31/smc_lean/logs/thm3-final-3165044.out` and `/scratch/fb31/smc_lean/logs/thm3-final-3165044-check_build.log`:
  - `== 1. build`: `Build completed successfully (9060 jobs).` All 11 `SmcBvs.ThmM.*` modules compiled with 0 errors and 0 warnings.
  - `== 2. source audit (comments stripped)`: `sorry: 0`, `admit: 0`, `native_decide: 0`, `axiom keyword: 0`.
  - `== 3. axiom audit`: all 15 `MAINS` (14 existing + `SmcBvs.thm_mis`) depend **only** on `[propext, Classical.choice, Quot.sound]`.
  - `== result`: **`CHECK PASSED (final mode)`** (`exit 0`, 6m5.9s build + check, 13m42s total).
  - `BASE9AE PASS`: zero diffs vs `9ae4b5eb` across all 14 existing verified mains, their dependencies, and build pins; `statement_guard.sh` guard 2 confirmed `all 6 signatures identical` (diagnostic guard 1/3 diffs vs `a6741f15` are only pre-`9ae4b5eb` doc comments in `ThmS/Statement.lean` & `ThmD/Companion.lean` and `a6741f15` dump format `value-uses:` vs `value:`).
