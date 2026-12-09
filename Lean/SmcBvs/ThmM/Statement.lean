import SmcBvs.ThmS.Statement
import SmcBvs.Hellinger.Basic
import Mathlib.Probability.Independence.Basic

/-!
# Theorem 3 (`thm:mis`): misspecification, fixed candidates, any response law — Lean statement (CP1)

Signed text: `Theory_work/Dept/t3/THM3.md` Part A §1.1–§1.2 (verbatim from `phase1/PROPOSAL_FINAL.md` §1.1–§1.2,
SIGNED 2026-12-07 by HQ under owner delegation) and Part B (ledger row L-08 = Assumption A8). Manuscript:
`Manuscript/jrssb_draft/sections/04_main_results.tex` l.133–157 (`\label{thm:mis}`), `sections/03_assumptions.tex`
l.148–156 (A8), `sections/02_model_method.tex` (`sec:set-post`, `sec:set-dens`, `sec:set-cand`, eq. `pseudo`), and
appendix §A.4 (`appendix/A3_thm3.tex`, `\label{app:thm3}`).

Line-by-line fidelity map, deviations `D-M1` …, non-claims and non-vacuity: `Lean/CP1_thm3.md`.

## Conventions
* **One i.i.d. sequence from one fixed law.** `Z : ℕ → Ω → (Fin k → ℝ) × ℝ` is the sequence of candidate rows
  `(x_{𝒞,i}, y_i)`, `i = 0, 1, 2, …`, on one probability space `(Ω, P)`; the rows are mutually independent
  (`iIndepFun Z P`) with common law `Q` (`P.map (Z i) = Q`). The candidate set is relabelled `𝒞 = {0, …, k-1}`
  (`Fin k`), fixed, with `2 ≤ k`. The candidate data `D_n^𝒞` are the first `n` rows: `prefixData Z n ω`.
* **Target (eq. `pseudo`).** `(alphaC Q, betaC Q)` is the best linear predictor in its closed form
  (`β^𝒞 = Var(x)⁻¹ Cov(x, y)`, `α_𝒞 = E y - E xᵀ β^𝒞`), `sigma2C Q` its mean squared error, `epsC Q` its residual,
  `S0C Q = supp β^𝒞`. Conclusion (0) of `thm_mis` proves that this is the unique maximiser of the expected Gaussian
  log score (the definition of `f₀` in the signed statement) and that the Gaussian linear law it builds is identified.
* **`d_H(f, f₀)`** is `dH_mis Q D S θ v`: the Hellinger distance (`hellinger`, paper eq. `hell`) between the fitted law
  of the draw `(S, θ_S, v)` (conditional mean `fittedMean`, variance `sigma2Orig`) and `f₀`, both with the design
  marginal `P_{x_𝒞} = Q.map Prod.fst`.
* **Posterior.** `postProb D E` is the exact Bayes-formula posterior of Theorems 1–2 (`Posterior/Basic.lean`) run on
  the candidate data, with `p` replaced by `k`; `postModel`, `mpm`, `IsHPM` are those of `ThmS/Statement.lean`.
* **Almost sure, one null set.** Each conclusion is stated pathwise on one measurable event of probability one,
  chosen before `ε` (and, under A8(b), one event for all three parts and all `ε`).
* No `variable` blocks and no hidden instances: the only instance binder is `[MeasurableSpace Ω]` (needed for
  `Measure Ω` to typecheck); `IsProbabilityMeasure Q`, `IsProbabilityMeasure P` are explicit fields of
  `FixedCandA8a`.
* Non-claims (signed note 5, commentary note 10), NOT stated here: no rate; no recovery of the true conditional law; no
  calibrated uncertainty; no law changing with `n` or growing candidate set; no data-chosen candidate set; no
  necessity of A8(b).
-/

noncomputable section
open scoped BigOperators ENNReal Matrix
open MeasureTheory ProbabilityTheory Finset

namespace SmcBvs

/-! ## The candidate data along one sequence -/

/-- The candidate data `D_n^𝒞 = ((x_{𝒞,i}, y_i))_{i < n}`: the first `n` rows of the sequence `Z` at the path `ω`. -/
def prefixData {k : ℕ} {Ω : Type*} (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (n : ℕ) (ω : Ω) : Data n k :=
  fun i => Z i.val ω

/-! ## Population moments of one row `(x_𝒞, y) ∼ Q` -/

/-- `E x_j`. -/
def popMeanX {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (j : Fin k) : ℝ := ∫ z, z.1 j ∂Q

/-- `E y`. -/
def popMeanY {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) : ℝ := ∫ z, z.2 ∂Q

/-- `Var(x_𝒞)`, the `k × k` population covariance matrix of the candidates. -/
def popCovX {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) : Matrix (Fin k) (Fin k) ℝ :=
  Matrix.of fun j l => ∫ z, (z.1 j - popMeanX Q j) * (z.1 l - popMeanX Q l) ∂Q

/-- `Cov(x_𝒞, y)`. -/
def popCovXY {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) : Fin k → ℝ :=
  fun j => ∫ z, (z.1 j - popMeanX Q j) * (z.2 - popMeanY Q) ∂Q

/-- `Var(y)`. -/
def popVarY {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) : ℝ := ∫ z, (z.2 - popMeanY Q) ^ 2 ∂Q

/-- The population squared-error risk `E(y - a - x_𝒞ᵀ b)²` of the linear predictor `(a, b)`. -/
def popRisk {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (a : ℝ) (b : Fin k → ℝ) : ℝ :=
  ∫ z, (z.2 - a - ∑ j, z.1 j * b j) ^ 2 ∂Q

/-- `inf_{a, b} E(y - a - x_𝒞ᵀ b)²` (the minimum of eq. `pseudo`, written as an infimum; `D-M1`). -/
def popRiskInf {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) : ℝ :=
  ⨅ p : ℝ × (Fin k → ℝ), popRisk Q p.1 p.2

/-! ## The target (pseudo-true objects, eq. `pseudo`) -/

/-- `β^𝒞 = Var(x_𝒞)⁻¹ Cov(x_𝒞, y)` (closed form of the best linear predictor; `D-M2`). -/
def betaC {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) : Fin k → ℝ := (popCovX Q)⁻¹ *ᵥ popCovXY Q

/-- `α_𝒞 = E y - (E x_𝒞)ᵀ β^𝒞`. -/
def alphaC {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) : ℝ :=
  popMeanY Q - ∑ j, popMeanX Q j * betaC Q j

/-- `σ_𝒞² = E(y - α_𝒞 - x_𝒞ᵀ β^𝒞)²`. -/
def sigma2C {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) : ℝ := popRisk Q (alphaC Q) (betaC Q)

/-- The residual `ε_𝒞 = y - α_𝒞 - x_𝒞ᵀ β^𝒞` of one row `z = (x_𝒞, y)`. -/
def epsC {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (z : (Fin k → ℝ) × ℝ) : ℝ :=
  z.2 - (alphaC Q + ∑ j, z.1 j * betaC Q j)

/-- The target support `S₀^𝒞 = supp β^𝒞` (`∅` allowed). -/
def S0C {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) : Finset (Fin k) := by
  classical exact Finset.univ.filter fun j => betaC Q j ≠ 0

/-! ## `f₀` as the unique maximiser of the expected Gaussian log score -/

/-- The expected Gaussian log score `E log φ(y; a + x_𝒞ᵀ b, s²)` under `Q`. -/
def expectedLogScore {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (a : ℝ) (b : Fin k → ℝ) (s2 : ℝ) : ℝ :=
  ∫ z, Real.log (phi (a + ∑ j, z.1 j * b j) s2 z.2) ∂Q

/-- The Gaussian linear law `g_{a,b,s²}(dx, dy) = P_x(dx) φ(y; a + xᵀ b, s²) dy`. -/
def gaussLinearLaw {k : ℕ} (Px : Measure (Fin k → ℝ)) (a : ℝ) (b : Fin k → ℝ) (s2 : ℝ) :
    Measure ((Fin k → ℝ) × ℝ) :=
  (Px.prod volume).withDensity fun z => ENNReal.ofReal (phi (a + ∑ j, z.1 j * b j) s2 z.2)

/-- `(α, β, σ²)` is the **unique** maximiser of the expected Gaussian log score over `(a, b, s² > 0)`, every log score
is integrable (so no maximum is reached through Bochner's `0` default), and the Gaussian linear law built on the design
marginal `P_{x_𝒞} = Q.map Prod.fst` is identified by its parameters (so "unique maximising law" and "unique
maximising parameters" coincide). This is the definition of `f₀` in the signed statement. -/
structure IsUniqueLogScoreMax {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (α : ℝ) (β : Fin k → ℝ) (σ2 : ℝ) :
    Prop where
  /-- `σ² > 0`. -/
  var_pos : 0 < σ2
  /-- Every Gaussian log score is integrable under `Q`. -/
  integrable : ∀ (a : ℝ) (b : Fin k → ℝ) (s2 : ℝ), 0 < s2 →
    Integrable (fun z : (Fin k → ℝ) × ℝ => Real.log (phi (a + ∑ j, z.1 j * b j) s2 z.2)) Q
  /-- `(α, β, σ²)` maximises the expected log score. -/
  le_max : ∀ (a : ℝ) (b : Fin k → ℝ) (s2 : ℝ), 0 < s2 →
    expectedLogScore Q a b s2 ≤ expectedLogScore Q α β σ2
  /-- The maximiser is unique. -/
  max_unique : ∀ (a : ℝ) (b : Fin k → ℝ) (s2 : ℝ), 0 < s2 →
    expectedLogScore Q a b s2 = expectedLogScore Q α β σ2 → a = α ∧ b = β ∧ s2 = σ2
  /-- The Gaussian linear law over `P_{x_𝒞}` determines its parameters. -/
  law_ident : ∀ (a₁ : ℝ) (b₁ : Fin k → ℝ) (s₁ : ℝ) (a₂ : ℝ) (b₂ : Fin k → ℝ) (s₂ : ℝ), 0 < s₁ → 0 < s₂ →
    gaussLinearLaw (Q.map Prod.fst) a₁ b₁ s₁ = gaussLinearLaw (Q.map Prod.fst) a₂ b₂ s₂ →
      a₁ = a₂ ∧ b₁ = b₂ ∧ s₁ = s₂

/-! ## The distance `d_H(f, f₀)` -/

/-- `d_H(f, f₀)` for the draw `(S, θ_S, v)` of the posterior given the candidate data `D`: the fitted law has
conditional mean `ȳ + (x - x̄)ᵀ β` and variance `s_y² v`, `f₀` has conditional mean `α_𝒞 + xᵀ β^𝒞` and variance
`σ_𝒞²`, both over the design marginal `P_{x_𝒞} = Q.map Prod.fst` (paper eqs. `dens`, `hell`, `pseudo`). -/
def dH_mis {k n : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (D : Data n k) (S : Finset (Fin k)) (θ : S → ℝ) (v : ℝ) :
    ℝ :=
  hellinger (Q.map Prod.fst) (fittedMean D S θ) (sigma2Orig D v)
    (fun x => alphaC Q + ∑ j, x j * betaC Q j) (sigma2C Q)

/-! ## Assumption A8 (ledger row L-08) -/

/-- **A8, sampling clause and part (a)** (L-08). The rows `Z i = (x_{𝒞,i}, y_i)`, `i = 0, 1, …`, form **one** i.i.d.
sequence on `(Ω, P)` with the fixed law `Q` (it does not depend on `n`); `𝒞` is fixed with `2 ≤ |𝒞| = k < ∞`;
**(a)** `E y² < ∞`, `E ‖x_𝒞‖² < ∞`, `Var(x_𝒞)` is nonsingular and `σ_𝒞² > 0`. -/
structure FixedCandA8a (k : ℕ) {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) : Prop where
  /-- `2 ≤ |𝒞|` (`|𝒞| < ∞` is built in: `𝒞 = Fin k`). -/
  k_ge_two : 2 ≤ k
  /-- `Q`, the fixed law of one row `(x_𝒞, y)`, is a probability measure. -/
  Q_prob : IsProbabilityMeasure Q
  /-- `P` is a probability measure. -/
  P_prob : IsProbabilityMeasure P
  /-- Every row is a random variable. -/
  Z_meas : ∀ i, Measurable (Z i)
  /-- The rows are mutually independent. -/
  Z_indep : ProbabilityTheory.iIndepFun Z P
  /-- Every row has the one fixed law `Q`. -/
  Z_law : ∀ i, P.map (Z i) = Q
  /-- `E y² < ∞`. -/
  y_memLp : MemLp (fun z : (Fin k → ℝ) × ℝ => z.2) 2 Q
  /-- `E ‖x_𝒞‖² < ∞` (coordinatewise). -/
  x_memLp : ∀ j : Fin k, MemLp (fun z : (Fin k → ℝ) × ℝ => z.1 j) 2 Q
  /-- `Var(x_𝒞)` is nonsingular. -/
  cov_nonsing : (popCovX Q).det ≠ 0
  /-- `σ_𝒞² > 0`, with `σ_𝒞²` the minimum risk of eq. `pseudo`, written as the infimum (`D-M1`). -/
  sigma2_pos : 0 < popRiskInf Q

/-- **A8, part (b)** (L-08): `E(x_j² ε_𝒞²) < ∞` for every `j ∈ 𝒞`, written as integrability (`D-M3`). -/
def FixedCandA8b {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) : Prop :=
  ∀ j : Fin k, Integrable (fun z : (Fin k → ℝ) × ℝ => (z.1 j) ^ 2 * (epsC Q z) ^ 2) Q

/-! ## Theorem 3 -/

/-- **Theorem 3 (`thm:mis`).** Assume A8(a). Then
(0) `f₀` (built from `(α_𝒞, β^𝒞, σ_𝒞²)`) is the unique maximiser of the expected Gaussian log score, and is identified;
(1) on one measurable event `Ω₀` with `P Ω₀ = 1`, chosen before `ε`: eventually every data set has a defined
posterior, and **(i)** `Π{d_H(f, f₀) > ε ∣ D_n^𝒞} → 0` for every `ε > 0`, **(ii)** `Π(S ⊇ S₀^𝒞 ∣ D_n^𝒞) → 1`;
(2) if in addition A8(b) holds, on one measurable event `Ω⋆` with `P Ω⋆ = 1` the conclusions of (1) hold together
with **(iii)** `Π(S₀^𝒞 ∣ D_n^𝒞) → 1`, and for all large `n`, `MPM = S₀^𝒞` and `S₀^𝒞` is the unique highest-probability
model (so `HPM = S₀^𝒞` under any tie rule). `S₀^𝒞 = ∅` is covered. -/
theorem thm_mis (k : ℕ) {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) :
    IsUniqueLogScoreMax Q (alphaC Q) (betaC Q) (sigma2C Q) ∧
    (∃ Ω0 : Set Ω, MeasurableSet Ω0 ∧ P Ω0 = 1 ∧ ∀ ω ∈ Ω0,
      (∀ᶠ n : ℕ in Filter.atTop, ¬ Exceptional (prefixData Z n ω)) ∧
      (∀ ε : ℝ, 0 < ε →
        Filter.Tendsto
          (fun n : ℕ => postProb (prefixData Z n ω)
            (fun S θ v => ε < dH_mis Q (prefixData Z n ω) S θ v))
          Filter.atTop (nhds 0)) ∧
      Filter.Tendsto (fun n : ℕ => postProb (prefixData Z n ω) (fun S _ _ => S0C Q ⊆ S))
        Filter.atTop (nhds 1)) ∧
    (FixedCandA8b Q →
      ∃ Ωstar : Set Ω, MeasurableSet Ωstar ∧ P Ωstar = 1 ∧ ∀ ω ∈ Ωstar,
        (∀ᶠ n : ℕ in Filter.atTop, ¬ Exceptional (prefixData Z n ω)) ∧
        (∀ ε : ℝ, 0 < ε →
          Filter.Tendsto
            (fun n : ℕ => postProb (prefixData Z n ω)
              (fun S θ v => ε < dH_mis Q (prefixData Z n ω) S θ v))
            Filter.atTop (nhds 0)) ∧
        Filter.Tendsto (fun n : ℕ => postProb (prefixData Z n ω) (fun S _ _ => S0C Q ⊆ S))
          Filter.atTop (nhds 1) ∧
        Filter.Tendsto (fun n : ℕ => postModel (prefixData Z n ω) (S0C Q)) Filter.atTop (nhds 1) ∧
        (∀ᶠ n : ℕ in Filter.atTop,
          mpm (prefixData Z n ω) = S0C Q ∧
          ∀ S : Finset (Fin k), IsHPM (prefixData Z n ω) S ↔ S = S0C Q)) := by
  sorry

end SmcBvs
