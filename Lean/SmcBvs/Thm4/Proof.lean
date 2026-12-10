import SmcBvs.Thm4.Statement
import SmcBvs.Thm4.MainFixed
import SmcBvs.Thm4.MainRandom
import SmcBvs.Thm4.WorstCase

/-!
# Theorem 4 (`thm:smc`): Final / CP1 Main Statements

Holds the nine main theorem statements of Theorem 4 (`thm:smc`) against the sorry-free definitions and structures in
`SmcBvs.Thm4.Statement`. At CP1 the theorem bodies are `sorry` stubs; all statements have zero `variable` blocks, zero
`[Fact ...]`, and explicit mathematical hypotheses only.
-/

noncomputable section
open scoped BigOperators ENNReal Matrix MatrixOrder Topology BoundedContinuousFunction
open MeasureTheory ProbabilityTheory Finset Filter

namespace SmcBvs

/-- **Theorem 4, Part 1 (unbiased evidence).** `E W_r = E W = 1`, `E[W_r PIP̂_{r,j}] = PIP_j` (each with explicit
`Integrable`), `P(a Ẑ > Z) ≤ a`, and `0 < W_* ≤ M_n` (on every outcome whose stream entries lie in `[0, 1)`, hence
almost surely). Any dependence between the island streams. -/
theorem thm_smc_part1 {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    {R : ℕ} (hR : 1 ≤ R) {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (U : Ω' → Fin R → ℕ → ℝ) (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r) :
    (∀ r, Integrable (fun ω => Wr D ss c (U ω) r) P ∧ ∫ ω, Wr D ss c (U ω) r ∂P = 1) ∧
    (Integrable (fun ω => Wpool D ss c (U ω)) P ∧ ∫ ω, Wpool D ss c (U ω) ∂P = 1) ∧
    (∀ r j, Integrable (fun ω => Wr D ss c (U ω) r * pipHatR D ss c (U ω) r j) P ∧
      ∫ ω, Wr D ss c (U ω) r * pipHatR D ss c (U ω) r j ∂P = pipPost D j) ∧
    (∀ a : ℝ, 0 < a → a < 1 → P {ω | Zev D < a * ZhatPool D ss c (U ω)} ≤ ENNReal.ofReal a) ∧
    (∀ ω, StreamInUnit (U ω) →
      (∀ r, 0 < Wr D ss c (U ω) r ∧ Wr D ss c (U ω) r ≤ Mn D ss) ∧
        0 < Wpool D ss c (U ω) ∧ Wpool D ss c (U ω) ≤ Mn D ss) ∧
    (∀ᵐ ω ∂P, (∀ r, 0 < Wr D ss c (U ω) r ∧ Wr D ss c (U ω) r ≤ Mn D ss) ∧
        0 < Wpool D ss c (U ω) ∧ Wpool D ss c (U ω) ≤ Mn D ss) := by
  exact Thm4.Wave4.part1_main D hD ss c hR P hP U hU

/-- **Theorem 4, Part 2 (evidence error).** With `V = (M_n - 1){1 - (1 - 1/N)^T} ≤ (M_n - 1) min{1, T/N}`:
`Var W_r ≤ V`, `Var W ≤ V` (`≤ V/R` for independent islands), three exponential tails for `W_r` (for `W` with `RN` in
place of `N` for independent islands), and `P(W_* ≤ a) ≤ (M_n - 1)/(M_n - a)` with any dependence. -/
theorem thm_smc_part2 {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    {R : ℕ} (hR : 1 ≤ R) {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (U : Ω' → Fin R → ℕ → ℝ) (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r) :
    Vbound (Mn D ss) (calN c) (calT c) ≤ (Mn D ss - 1) * min 1 ((calT c : ℝ) / calN c) ∧
    (∀ r, evariance (fun ω => Wr D ss c (U ω) r) P ≤ ENNReal.ofReal (Vbound (Mn D ss) (calN c) (calT c))) ∧
    evariance (fun ω => Wpool D ss c (U ω)) P ≤ ENNReal.ofReal (Vbound (Mn D ss) (calN c) (calT c)) ∧
    (iIndepFun (fun r ω => U ω r) P →
      evariance (fun ω => Wpool D ss c (U ω)) P ≤ ENNReal.ofReal (Vbound (Mn D ss) (calN c) (calT c) / R)) ∧
    (∀ r, ∀ v : ℝ, 0 < v → P {ω | Mn D ss * v ≤ |Wr D ss c (U ω) r - 1|}
      ≤ ENNReal.ofReal (2 * Real.exp (-(2 * calN c * v ^ 2 / calT c)))) ∧
    (∀ r, ∀ δ : ℝ, 0 < δ → P {ω | 1 + δ ≤ Wr D ss c (U ω) r}
      ≤ ENNReal.ofReal (Real.exp (-(2 * calN c / (calT c * Mn D ss) * (Real.sqrt (1 + δ) - 1) ^ 2)))) ∧
    (∀ r, ∀ a : ℝ, 0 < a → a < 1 → P {ω | Wr D ss c (U ω) r ≤ a}
      ≤ ENNReal.ofReal (Real.exp (-(calN c / (calT c * Mn D ss) * (1 - Real.sqrt a) ^ 2)))) ∧
    (iIndepFun (fun r ω => U ω r) P →
      (∀ v : ℝ, 0 < v → P {ω | Mn D ss * v ≤ |Wpool D ss c (U ω) - 1|}
        ≤ ENNReal.ofReal (2 * Real.exp (-(2 * (R * calN c) * v ^ 2 / calT c)))) ∧
      (∀ δ : ℝ, 0 < δ → P {ω | 1 + δ ≤ Wpool D ss c (U ω)}
        ≤ ENNReal.ofReal (Real.exp (-(2 * (R * calN c) / (calT c * Mn D ss) * (Real.sqrt (1 + δ) - 1) ^ 2)))) ∧
      (∀ a : ℝ, 0 < a → a < 1 → P {ω | Wpool D ss c (U ω) ≤ a}
        ≤ ENNReal.ofReal (Real.exp (-((R * calN c) / (calT c * Mn D ss) * (1 - Real.sqrt a) ^ 2))))) ∧
    (∀ a : ℝ, 0 < a → a < 1 →
      (∀ r, P {ω | Wr D ss c (U ω) r ≤ a} ≤ ENNReal.ofReal ((Mn D ss - 1) / (Mn D ss - a))) ∧
      P {ω | Wpool D ss c (U ω) ≤ a} ≤ ENNReal.ofReal ((Mn D ss - 1) / (Mn D ss - a))) := by
  exact Thm4.Wave4.part2_main D hD ss c hR P hP U hU

/-- **Theorem 4, Part 3 (all estimates at once).** With probability at least `1 - α` all island and pooled errors are
at most `ε_*`; on this event `MPM̂ = MPM` if `ε_* < min_j |PIP_j - 1/2|`; mean-square error at most `E_2` and bias at
most `min{√V/2, √(V E_2)} ≤ 3(T + 1)M_n/N`, for each island and for the pooled estimate. Any dependence. -/
theorem thm_smc_part3 {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    {R : ℕ} (hR : 1 ≤ R) {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (U : Ω' → Fin R → ℕ → ℝ) (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r)
    (α : ℝ) (hα0 : 0 < α) (hα1 : α < 1) :
    P {ω | ¬ AllErrLE D ss c (U ω) (epsStar (Mn D ss) (calT c) (calN c) (ellA R p α))} ≤ ENNReal.ofReal α ∧
    (∀ ω, AllErrLE D ss c (U ω) (epsStar (Mn D ss) (calT c) (calN c) (ellA R p α)) →
      (∀ j, epsStar (Mn D ss) (calT c) (calN c) (ellA R p α) < |pipPost D j - 1 / 2|) →
      mpmHat D ss c (U ω) = mpmPost D) ∧
    (∀ r j, ∫⁻ ω, ENNReal.ofReal ((pipHatR D ss c (U ω) r j - pipPost D j) ^ 2) ∂P
      ≤ ENNReal.ofReal (E2bound (Mn D ss) (calT c) (calN c))) ∧
    (∀ j, ∫⁻ ω, ENNReal.ofReal ((pipHatPool D ss c (U ω) j - pipPost D j) ^ 2) ∂P
      ≤ ENNReal.ofReal (E2bound (Mn D ss) (calT c) (calN c))) ∧
    (∀ r j, Integrable (fun ω => pipHatR D ss c (U ω) r j) P ∧
      |∫ ω, pipHatR D ss c (U ω) r j ∂P - pipPost D j|
        ≤ min (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c)) / 2)
          (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c) * E2bound (Mn D ss) (calT c) (calN c)))) ∧
    (∀ j, Integrable (fun ω => pipHatPool D ss c (U ω) j) P ∧
      |∫ ω, pipHatPool D ss c (U ω) j ∂P - pipPost D j|
        ≤ min (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c)) / 2)
          (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c) * E2bound (Mn D ss) (calT c) (calN c)))) ∧
    min (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c)) / 2)
        (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c) * E2bound (Mn D ss) (calT c) (calN c)))
      ≤ 3 * (calT c + 1) * Mn D ss / calN c := by
  exact Thm4.Wave4.part3_main D hD ss c hR P hP U hU α hα0 hα1

/-- **Theorem 4, Part 4 (best model).** `P(S not scored) ≤ {1 - π₀(S)}^{N_{π₀}}` (`^{R N_{π₀}} ≤ e^{-R N_{π₀} π(S)/M_n}`
for independent islands); if the `HPM` is scored then `HPM̂ = HPM`; hence the same bounds for `P(HPM̂ ≠ HPM)`. -/
theorem thm_smc_part4 {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    {R : ℕ} (hR : 1 ≤ R) {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (U : Ω' → Fin R → ℕ → ℝ) (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r)
    (Sc : Ω' → Finset (Finset (Fin p))) (HPMhat : Ω' → Finset (Fin p))
    (hS5 : ScoredSpec D ss (fun _ => c) U Sc HPMhat) :
    (∀ S ∈ Omega D, P {ω | S ∉ Sc ω} ≤ ENNReal.ofReal ((1 - pi0 D ss S) ^ Npi0 c)) ∧
    (iIndepFun (fun r ω => U ω r) P → ∀ S ∈ Omega D,
      P {ω | S ∉ Sc ω} ≤ ENNReal.ofReal ((1 - pi0 D ss S) ^ (R * Npi0 c)) ∧
      (1 - pi0 D ss S) ^ (R * Npi0 c) ≤ Real.exp (-((R * Npi0 c : ℕ) * piPost D S / Mn D ss))) ∧
    (∀ ω, hpmPost D ∈ Sc ω → HPMhat ω = hpmPost D) ∧
    P {ω | HPMhat ω ≠ hpmPost D} ≤ ENNReal.ofReal ((1 - pi0 D ss (hpmPost D)) ^ Npi0 c) ∧
    (iIndepFun (fun r ω => U ω r) P →
      P {ω | HPMhat ω ≠ hpmPost D} ≤ ENNReal.ofReal ((1 - pi0 D ss (hpmPost D)) ^ (R * Npi0 c))) := by
  exact Thm4.Wave4.part4_main D hD ss c hR P hP U hU Sc HPMhat hS5

/-- **Theorem 4, Part 5 (consistency as `N → ∞`).** Fixed data, blocks, grid, `L`, `R`; the run with `N = k + 1`
particles uses the streams `U k`, all on one probability space with any joint law. (a) Almost sure convergence of all
island and pooled errors, and two `O_P(N^{-1/2})` tail bounds; (b) a.s. `HPM̂ = HPM` eventually; (c) if no
`PIP_j = 1/2`, a.s. `MPM̂ = MPM` eventually; (d) `Σ` is a covariance matrix and the island vector converges in
distribution to `𝒩_{p+1}(0, Σ)`, the pooled one to `𝒩_{p+1}(0, Σ/R)` for independent islands. -/
theorem thm_smc_part5 {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (g : GridL)
    {R : ℕ} (hR : 1 ≤ R) {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (U : ℕ → Ω' → Fin R → ℕ → ℝ) (hU : ∀ k r, IsIIDUniformStream P fun ω => U k ω r)
    (Sc : ℕ → Ω' → Finset (Finset (Fin p))) (HPMhat : ℕ → Ω' → Finset (Fin p))
    (hS5 : ∀ k, ScoredSpec D ss (fun _ => (calOf g k)) (U k) (Sc k) (HPMhat k)) :
    -- (a) almost sure convergence
    (∀ᵐ ω ∂P, Tendsto (fun k => Wpool D ss (calOf g k) (U k ω)) atTop (𝓝 1) ∧
      (∀ j, Tendsto (fun k => pipHatPool D ss (calOf g k) (U k ω) j) atTop (𝓝 (pipPost D j))) ∧
      (∀ r, Tendsto (fun k => Wr D ss (calOf g k) (U k ω) r) atTop (𝓝 1)) ∧
      (∀ r j, Tendsto (fun k => pipHatR D ss (calOf g k) (U k ω) r j) atTop (𝓝 (pipPost D j)))) ∧
    -- (a) rate `O_P(N^{-1/2})`
    (∀ x : ℝ, 0 < x → ∀ k : ℕ,
      P {ω | AnyErrGt D ss (calOf g k) (U k ω) (x / Real.sqrt (k + 1))}
        ≤ ENNReal.ofReal (2 * R * (p + 1) * Real.exp (-(2 * x ^ 2 / (Mn D ss ^ 2 * (glT g + 1))))) ∧
      (x ≤ Real.sqrt (k + 1) →
        P {ω | AnyErrGt D ss (calOf g k) (U k ω) (x / Real.sqrt (k + 1))}
          ≤ ENNReal.ofReal (2 * R * (p + 1) * Real.exp (-(x ^ 2 / (4 * (glT g + 1) * Mn D ss)))))) ∧
    -- (b)
    (∀ᵐ ω ∂P, ∀ᶠ k in atTop, HPMhat k ω = hpmPost D) ∧
    -- (c)
    ((∀ j, pipPost D j ≠ 1 / 2) → ∀ᵐ ω ∂P, ∀ᶠ k in atTop, mpmHat D ss (calOf g k) (U k ω) = mpmPost D) ∧
    -- (d)
    (sigmaMat D ss g).PosSemidef ∧
    (∀ r (F : EuclideanSpace ℝ (Fin (p + 1)) →ᵇ ℝ),
      Tendsto (fun k => ∫ ω, F (Vtil D ss (calOf g k) (U k ω) r) ∂P) atTop
        (𝓝 (∫ y, F y ∂(normalLaw (p + 1) (sigmaMat D ss g))))) ∧
    ((∀ k, iIndepFun (fun r ω => U k ω r) P) → ∀ F : EuclideanSpace ℝ (Fin (p + 1)) →ᵇ ℝ,
      Tendsto (fun k => ∫ ω, F (VtilPool D ss (calOf g k) (U k ω)) ∂P) atTop
        (𝓝 (∫ y, F y ∂(normalLaw (p + 1) ((1 / (R : ℝ)) • sigmaMat D ss g))))) := by
  exact Thm4.Wave4.part5_main D hD ss g hR P hP U hU Sc HPMhat hS5

/-- **Theorem 4, random calibration, Parts 1–4.** The calibration `C = (grid, L, N)` is random and independent of the
final streams; Parts 1–4 hold conditionally on `C`, with `T, N, L` those of `C` (integrated form, §10). -/
theorem thm_smc_random_calib_fixedN {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    {R : ℕ} (hR : 1 ≤ R) {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (C : Ω' → Calib) (hC : Measurable C) (U : Ω' → Fin R → ℕ → ℝ)
    (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r) (hCU : IndepFun C U P)
    (Sc : Ω' → Finset (Finset (Fin p))) (HPMhat : Ω' → Finset (Fin p))
    (hS5 : ScoredSpec D ss C U Sc HPMhat) :
    -- Part 1
    (∀ r, CondMeanEq P C (fun ω => Wr D ss (C ω) (U ω) r) fun _ => 1) ∧
    CondMeanEq P C (fun ω => Wpool D ss (C ω) (U ω)) (fun _ => 1) ∧
    (∀ r j, CondMeanEq P C (fun ω => Wr D ss (C ω) (U ω) r * pipHatR D ss (C ω) (U ω) r j)
      fun _ => pipPost D j) ∧
    (∀ a : ℝ, 0 < a → a < 1 → CondProbLE P C {ω | Zev D < a * ZhatPool D ss (C ω) (U ω)} fun _ => a) ∧
    (∀ ω, StreamInUnit (U ω) →
      (∀ r, 0 < Wr D ss (C ω) (U ω) r ∧ Wr D ss (C ω) (U ω) r ≤ Mn D ss) ∧
        0 < Wpool D ss (C ω) (U ω) ∧ Wpool D ss (C ω) (U ω) ≤ Mn D ss) ∧
    -- Part 2
    (∀ r, CondMeanLE P C (fun ω => (Wr D ss (C ω) (U ω) r - 1) ^ 2)
      fun c => Vbound (Mn D ss) (calN c) (calT c)) ∧
    CondMeanLE P C (fun ω => (Wpool D ss (C ω) (U ω) - 1) ^ 2) (fun c => Vbound (Mn D ss) (calN c) (calT c)) ∧
    (iIndepFun (fun r ω => U ω r) P → CondMeanLE P C (fun ω => (Wpool D ss (C ω) (U ω) - 1) ^ 2)
      fun c => Vbound (Mn D ss) (calN c) (calT c) / R) ∧
    (∀ r, ∀ v : ℝ, 0 < v → CondProbLE P C {ω | Mn D ss * v ≤ |Wr D ss (C ω) (U ω) r - 1|}
      fun c => 2 * Real.exp (-(2 * calN c * v ^ 2 / calT c))) ∧
    (∀ r, ∀ δ : ℝ, 0 < δ → CondProbLE P C {ω | 1 + δ ≤ Wr D ss (C ω) (U ω) r}
      fun c => Real.exp (-(2 * calN c / (calT c * Mn D ss) * (Real.sqrt (1 + δ) - 1) ^ 2))) ∧
    (∀ r, ∀ a : ℝ, 0 < a → a < 1 → CondProbLE P C {ω | Wr D ss (C ω) (U ω) r ≤ a}
      fun c => Real.exp (-(calN c / (calT c * Mn D ss) * (1 - Real.sqrt a) ^ 2))) ∧
    (iIndepFun (fun r ω => U ω r) P →
      (∀ v : ℝ, 0 < v → CondProbLE P C {ω | Mn D ss * v ≤ |Wpool D ss (C ω) (U ω) - 1|}
        fun c => 2 * Real.exp (-(2 * (R * calN c) * v ^ 2 / calT c))) ∧
      (∀ δ : ℝ, 0 < δ → CondProbLE P C {ω | 1 + δ ≤ Wpool D ss (C ω) (U ω)}
        fun c => Real.exp (-(2 * (R * calN c) / (calT c * Mn D ss) * (Real.sqrt (1 + δ) - 1) ^ 2))) ∧
      (∀ a : ℝ, 0 < a → a < 1 → CondProbLE P C {ω | Wpool D ss (C ω) (U ω) ≤ a}
        fun c => Real.exp (-((R * calN c) / (calT c * Mn D ss) * (1 - Real.sqrt a) ^ 2)))) ∧
    (∀ a : ℝ, 0 < a → a < 1 →
      (∀ r, CondProbLE P C {ω | Wr D ss (C ω) (U ω) r ≤ a} fun _ => (Mn D ss - 1) / (Mn D ss - a)) ∧
      CondProbLE P C {ω | Wpool D ss (C ω) (U ω) ≤ a} fun _ => (Mn D ss - 1) / (Mn D ss - a)) ∧
    -- Part 3
    (∀ α : ℝ, 0 < α → α < 1 →
      CondProbLE P C {ω | ¬ AllErrLE D ss (C ω) (U ω) (epsStar (Mn D ss) (calT (C ω)) (calN (C ω)) (ellA R p α))}
        (fun _ => α) ∧
      ∀ ω, AllErrLE D ss (C ω) (U ω) (epsStar (Mn D ss) (calT (C ω)) (calN (C ω)) (ellA R p α)) →
        (∀ j, epsStar (Mn D ss) (calT (C ω)) (calN (C ω)) (ellA R p α) < |pipPost D j - 1 / 2|) →
        mpmHat D ss (C ω) (U ω) = mpmPost D) ∧
    (∀ r j, CondMeanLE P C (fun ω => (pipHatR D ss (C ω) (U ω) r j - pipPost D j) ^ 2)
      fun c => E2bound (Mn D ss) (calT c) (calN c)) ∧
    (∀ j, CondMeanLE P C (fun ω => (pipHatPool D ss (C ω) (U ω) j - pipPost D j) ^ 2)
      fun c => E2bound (Mn D ss) (calT c) (calN c)) ∧
    (∀ r j, CondAbsMeanLE P C (fun ω => pipHatR D ss (C ω) (U ω) r j - pipPost D j)
      fun c => min (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c)) / 2)
        (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c) * E2bound (Mn D ss) (calT c) (calN c)))) ∧
    (∀ j, CondAbsMeanLE P C (fun ω => pipHatPool D ss (C ω) (U ω) j - pipPost D j)
      fun c => min (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c)) / 2)
        (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c) * E2bound (Mn D ss) (calT c) (calN c)))) ∧
    (∀ r j, CondAbsMeanLE P C (fun ω => pipHatR D ss (C ω) (U ω) r j - pipPost D j)
      fun c => 3 * (calT c + 1) * Mn D ss / calN c) ∧
    (∀ j, CondAbsMeanLE P C (fun ω => pipHatPool D ss (C ω) (U ω) j - pipPost D j)
      fun c => 3 * (calT c + 1) * Mn D ss / calN c) ∧
    -- Part 4
    (∀ S ∈ Omega D, CondProbLE P C {ω | S ∉ Sc ω} fun c => (1 - pi0 D ss S) ^ Npi0 c) ∧
    (iIndepFun (fun r ω => U ω r) P → ∀ S ∈ Omega D,
      CondProbLE P C {ω | S ∉ Sc ω} fun c => (1 - pi0 D ss S) ^ (R * Npi0 c)) ∧
    (∀ ω, hpmPost D ∈ Sc ω → HPMhat ω = hpmPost D) ∧
    CondProbLE P C {ω | HPMhat ω ≠ hpmPost D} (fun c => (1 - pi0 D ss (hpmPost D)) ^ Npi0 c) ∧
    (iIndepFun (fun r ω => U ω r) P →
      CondProbLE P C {ω | HPMhat ω ≠ hpmPost D} fun c => (1 - pi0 D ss (hpmPost D)) ^ (R * Npi0 c)) := by
  exact Thm4.Wave4.random_fixedN_main D hD ss hR P hP C hC U hU hCU Sc HPMhat hS5

/-- **Theorem 4, random calibration, Part 5.** `N = k + 1` is a deterministic index; the grid and `L` (`G`) are random,
the same for every `N`, and independent of the final streams `U k` of each run. Then (a)–(c) hold almost surely, the
two tail bounds of (a) hold conditionally on `G`, and in (d) the conditional law `Q_N^{G}` (§A.7.12 (d)) of the island
vector (of the pooled vector, for independent islands) converges to `𝒩_{p+1}(0, Σ(G))` (`𝒩_{p+1}(0, Σ(G)/R)`) at every
value of the grid and `L`. -/
theorem thm_smc_random_calib_asymp {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    {R : ℕ} (hR : 1 ≤ R) {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (G : Ω' → GridL) (hG : Measurable G) (U : ℕ → Ω' → Fin R → ℕ → ℝ)
    (hU : ∀ k r, IsIIDUniformStream P fun ω => U k ω r) (hGU : ∀ k, IndepFun G (U k) P)
    (Sc : ℕ → Ω' → Finset (Finset (Fin p))) (HPMhat : ℕ → Ω' → Finset (Fin p))
    (hS5 : ∀ k, ScoredSpec D ss (fun ω => (calOf (G ω) k)) (U k) (Sc k) (HPMhat k)) :
    -- (a)
    (∀ᵐ ω ∂P, Tendsto (fun k => Wpool D ss (calOf (G ω) k) (U k ω)) atTop (𝓝 1) ∧
      (∀ j, Tendsto (fun k => pipHatPool D ss (calOf (G ω) k) (U k ω) j) atTop (𝓝 (pipPost D j))) ∧
      (∀ r, Tendsto (fun k => Wr D ss (calOf (G ω) k) (U k ω) r) atTop (𝓝 1)) ∧
      (∀ r j, Tendsto (fun k => pipHatR D ss (calOf (G ω) k) (U k ω) r j) atTop (𝓝 (pipPost D j)))) ∧
    (∀ x : ℝ, 0 < x → ∀ k : ℕ,
      CondProbLE P G {ω | AnyErrGt D ss (calOf (G ω) k) (U k ω) (x / Real.sqrt (k + 1))}
        (fun g => 2 * R * (p + 1) * Real.exp (-(2 * x ^ 2 / (Mn D ss ^ 2 * (glT g + 1))))) ∧
      (x ≤ Real.sqrt (k + 1) →
        CondProbLE P G {ω | AnyErrGt D ss (calOf (G ω) k) (U k ω) (x / Real.sqrt (k + 1))}
          fun g => 2 * R * (p + 1) * Real.exp (-(x ^ 2 / (4 * (glT g + 1) * Mn D ss))))) ∧
    -- (b)
    (∀ᵐ ω ∂P, ∀ᶠ k in atTop, HPMhat k ω = hpmPost D) ∧
    -- (c)
    ((∀ j, pipPost D j ≠ 1 / 2) →
      ∀ᵐ ω ∂P, ∀ᶠ k in atTop, mpmHat D ss (calOf (G ω) k) (U k ω) = mpmPost D) ∧
    -- (d) island vectors
    (∀ r : Fin R,
      (∀ k (E : Set (EuclideanSpace ℝ (Fin (p + 1)))), MeasurableSet E →
        Measurable fun g : GridL => condLawIsland D ss (P.map (U k)) r (calOf g k) E) ∧
      (∀ k (E : Set (EuclideanSpace ℝ (Fin (p + 1)))) (A : Set GridL), MeasurableSet E → MeasurableSet A →
        P ({ω | Vtil D ss (calOf (G ω) k) (U k ω) r ∈ E} ∩ G ⁻¹' A)
          = ∫⁻ ω in G ⁻¹' A, condLawIsland D ss (P.map (U k)) r (calOf (G ω) k) E ∂P) ∧
      (∀ (g : GridL) (F : EuclideanSpace ℝ (Fin (p + 1)) →ᵇ ℝ),
        Tendsto (fun k => ∫ y, F y ∂(condLawIsland D ss (P.map (U k)) r (calOf g k))) atTop
          (𝓝 (∫ y, F y ∂(normalLaw (p + 1) (sigmaMat D ss g)))))) ∧
    -- (d) pooled vector, independent islands
    ((∀ k, iIndepFun (fun r ω => U k ω r) P) →
      (∀ k (E : Set (EuclideanSpace ℝ (Fin (p + 1)))), MeasurableSet E →
        Measurable fun g : GridL => condLawPool D ss (P.map (U k)) (calOf g k) E) ∧
      (∀ k (E : Set (EuclideanSpace ℝ (Fin (p + 1)))) (A : Set GridL), MeasurableSet E → MeasurableSet A →
        P ({ω | VtilPool D ss (calOf (G ω) k) (U k ω) ∈ E} ∩ G ⁻¹' A)
          = ∫⁻ ω in G ⁻¹' A, condLawPool D ss (P.map (U k)) (calOf (G ω) k) E ∂P) ∧
      (∀ (g : GridL) (F : EuclideanSpace ℝ (Fin (p + 1)) →ᵇ ℝ),
        Tendsto (fun k => ∫ y, F y ∂(condLawPool D ss (P.map (U k)) (calOf g k))) atTop
          (𝓝 (∫ y, F y ∂(normalLaw (p + 1) ((1 / (R : ℝ)) • sigmaMat D ss g)))))) := by
  exact Thm4.Wave4.random_asymp_main D hD ss hR P hP G hG U hU hGU Sc HPMhat hS5

/-- **Theorem 4, guarded delivery.** With `C` the completion event of the guarded ideal call (S6): every error event at
fixed `N`, defined from the delivered outputs (including the scored set `ScG`), has joint probability with `C` at most
the probability of the same event for the uninterrupted run (giving the Part 4 non-scoring and `HPM` error bounds);
and, with delivered quantities counted as zero off `C`, `E[1_C W_*] ≤ 1`, `E[1_C W_r PIP̂_{r,j}] ≤ PIP_j`,
`E[1_C (W_* - 1)²] ≤ V` (`V/R` for the pooled estimate with independent islands). Nothing is claimed conditionally
on `C`. -/
theorem thm_smc_guarded {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    {R : ℕ} (hR : 1 ≤ R) {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (U : Ω' → Fin R → ℕ → ℝ) (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r)
    (Sc : Ω' → Finset (Finset (Fin p))) (HPMhat : Ω' → Finset (Fin p))
    (hS5 : ScoredSpec D ss (fun _ => c) U Sc HPMhat)
    (Cev : Set Ω') (ZhatG : Ω' → Fin R → ℝ) (pipG : Ω' → Fin R → Fin p → ℝ)
    (ScG : Ω' → Finset (Finset (Fin p))) (hpmG : Ω' → Finset (Fin p))
    (hS6 : GuardedSpec D ss c U Sc HPMhat Cev ZhatG pipG ScG hpmG) :
    (∀ Φ : (Fin R → ℝ) → (Fin R → Fin p → ℝ) → Finset (Finset (Fin p)) → Finset (Fin p) → Prop,
      P {ω | ω ∈ Cev ∧ Φ (ZhatG ω) (pipG ω) (ScG ω) (hpmG ω)}
        ≤ P {ω | Φ (fun r => (islandRun D ss c (U ω r)).Zhat) (fun r j => pipHatR D ss c (U ω) r j)
          (Sc ω) (HPMhat ω)}) ∧
    (∀ S ∈ Omega D, P {ω | ω ∈ Cev ∧ S ∉ ScG ω} ≤ ENNReal.ofReal ((1 - pi0 D ss S) ^ Npi0 c)) ∧
    (iIndepFun (fun r ω => U ω r) P → ∀ S ∈ Omega D,
      P {ω | ω ∈ Cev ∧ S ∉ ScG ω} ≤ ENNReal.ofReal ((1 - pi0 D ss S) ^ (R * Npi0 c)) ∧
      (1 - pi0 D ss S) ^ (R * Npi0 c) ≤ Real.exp (-((R * Npi0 c : ℕ) * piPost D S / Mn D ss))) ∧
    P {ω | ω ∈ Cev ∧ hpmG ω ≠ hpmPost D} ≤ ENNReal.ofReal ((1 - pi0 D ss (hpmPost D)) ^ Npi0 c) ∧
    (iIndepFun (fun r ω => U ω r) P →
      P {ω | ω ∈ Cev ∧ hpmG ω ≠ hpmPost D} ≤ ENNReal.ofReal ((1 - pi0 D ss (hpmPost D)) ^ (R * Npi0 c))) ∧
    (∀ r, ∫⁻ ω in Cev, ENNReal.ofReal (ZhatG ω r / Zev D) ∂P ≤ 1) ∧
    ∫⁻ ω in Cev, ENNReal.ofReal ((∑ r, ZhatG ω r) / R / Zev D) ∂P ≤ 1 ∧
    (∀ r j, ∫⁻ ω in Cev, ENNReal.ofReal (ZhatG ω r / Zev D * pipG ω r j) ∂P ≤ ENNReal.ofReal (pipPost D j)) ∧
    (∀ r, ∫⁻ ω in Cev, ENNReal.ofReal ((ZhatG ω r / Zev D - 1) ^ 2) ∂P
      ≤ ENNReal.ofReal (Vbound (Mn D ss) (calN c) (calT c))) ∧
    ∫⁻ ω in Cev, ENNReal.ofReal (((∑ r, ZhatG ω r) / R / Zev D - 1) ^ 2) ∂P
      ≤ ENNReal.ofReal (Vbound (Mn D ss) (calN c) (calT c)) ∧
    (iIndepFun (fun r ω => U ω r) P →
      ∫⁻ ω in Cev, ENNReal.ofReal (((∑ r, ZhatG ω r) / R / Zev D - 1) ^ 2) ∂P
        ≤ ENNReal.ofReal (Vbound (Mn D ss) (calN c) (calT c) / R)) := by
  exact Thm4.Wave4.guarded_main D hD ss c hR P hP U hU Sc HPMhat hS5 Cev ZhatG pipG ScG hpmG hS6

/-- **Theorem 4, worst case.** Over finite targets with arbitrary invariant moves (`WorstCaseInstance`): `E W = 1` and
`Var W ≤ V` throughout the class, and `V` cannot be improved for given `M ≥ 1`, `N`, `T`; at `T = 1` there are positive
weights with the given `M` for which `P(W ≤ a) ≥ 1 - N(1 - a)/(M - a)` (so `P(W ≤ a) ≥ 1/2` when
`N ≤ (M - a)/{2(1 - a)}`: `N` of order `M` is needed); `N ≥ 4(T + 1)M ℓ / s²` gives `ε_B ≤ s` (Part 3: `N` of
order `(T + 1) M ℓ` is enough); and over the whole class, `N ≥ 4(T + 1)M log(2/α)/s²` (and `N ≥ 4(T + 1)M ℓ/s²`)
gives `P(|W - 1| > s) ≤ α` for any `s ∈ (0, 1]`. -/
theorem thm_smc_worst_case :
    (∀ (E : Type) [Fintype E] (T : ℕ) (inst : WorstCaseInstance E T) (N : ℕ), 1 ≤ N →
      wcMean inst N = 1 ∧ wcVar inst N ≤ Vbound (wcM inst) N T) ∧
    (∀ (T N : ℕ), 1 ≤ T → 1 ≤ N → ∀ M : ℝ, 1 ≤ M → ∀ ε : ℝ, 0 < ε →
      ∃ inst : WorstCaseInstance (Fin 2) T, wcM inst = M ∧ Vbound M N T - ε < wcVar inst N) ∧
    (∀ N : ℕ, 1 ≤ N → ∀ M a : ℝ, 1 ≤ M → 0 < a → a < 1 →
      ∃ inst : WorstCaseInstance (Fin 2) 1, wcM inst = M ∧
        1 - N * (1 - a) / (M - a) ≤ wcProbLE inst N a ∧
        ((N : ℝ) ≤ (M - a) / (2 * (1 - a)) → 1 / 2 ≤ wcProbLE inst N a)) ∧
    (∀ (M : ℝ) (T N R p : ℕ) (α s : ℝ), 1 ≤ M → 0 < α → α < 1 → 1 ≤ R → 0 < s → s ≤ 1 → 1 ≤ N →
      4 * (T + 1) * M * ellA R p α / s ^ 2 ≤ N → epsB M T N (ellA R p α) ≤ s) ∧
    (∀ (E : Type) [Fintype E] (T : ℕ) (inst : WorstCaseInstance E T) (N : ℕ) (α s : ℝ),
      0 < α → α < 1 → 0 < s → s ≤ 1 → 1 ≤ N →
      4 * (T + 1) * wcM inst * Real.log (2 / α) / s ^ 2 ≤ N →
      wcProbAbsGt inst N s ≤ α) ∧
    (∀ (E : Type) [Fintype E] (T : ℕ) (inst : WorstCaseInstance E T) (N R p : ℕ) (α s : ℝ),
      0 < α → α < 1 → 1 ≤ R → 0 < s → s ≤ 1 → 1 ≤ N →
      4 * (T + 1) * wcM inst * ellA R p α / s ^ 2 ≤ N →
      wcProbAbsGt inst N s ≤ α) := by
  exact Thm4.WorstCase.thm_smc_worst_case_proof

end SmcBvs
