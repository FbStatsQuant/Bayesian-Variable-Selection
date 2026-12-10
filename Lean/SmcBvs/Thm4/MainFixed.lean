import SmcBvs.Thm4.GlueRuns
import SmcBvs.Thm4.RandomGuardBridge

/-!
# Theorem 4, assembly: the fixed-calibration parts

Each `*_main` theorem has exactly the hypotheses and the conclusion of the corresponding frozen
theorem of `SmcBvs.Thm4.Proof` (only the name differs), and proves it from the bridges, following
the proof of Theorem 4 in `A6_thm4.tex`:
* Parts 1–3: `Part123Bridge` applied to the island runs of Lemma 2 (`concreteRunHyp`, GAP-7);
* Part 4: `StreamMachine.thm_smc_part4_of_backward` (compulsory scoring) with the backward law of
  Lemma 0 (`backwardLawHyp`, GAP-4);
* Part 5: the rate from `Part123Bridge.part5a_rates_of_fk_run`, (a.s.), (b), (c) from
  `RandomGuardBridge.part5_abc_of_fixedN` (Borel–Cantelli), (d) from `Part5Bridge.part5d_of_runs`;
* guarded delivery: `RandomGuardBridge.guarded_of_parts124` fed with Parts 1, 2 and 4.
-/

noncomputable section
open scoped BigOperators ENNReal Matrix MatrixOrder Topology BoundedContinuousFunction
open MeasureTheory ProbabilityTheory Finset Filter

namespace SmcBvs.Thm4.Wave4

/-- Theorem 4, Part 1 (`thm_smc_part1`), from `Part123Bridge.part1_of_fk_run` and Lemma 2. -/
theorem part1_main {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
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
  exact Part123Bridge.part1_of_fk_run D hD ss c hR P hP U hU (concreteRunHyp D hD ss c P hP U hU)

/-- Theorem 4, Part 2 (`thm_smc_part2`), from `Part123Bridge.part2_of_fk_run` and Lemma 2. -/
theorem part2_main {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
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
  exact Part123Bridge.part2_of_fk_run D hD ss c hR P hP U hU (concreteRunHyp D hD ss c P hP U hU)

/-- Theorem 4, Part 3 (`thm_smc_part3`), from `Part123Bridge.part3_of_fk_run` and Lemma 2. -/
theorem part3_main {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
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
  exact Part123Bridge.part3_of_fk_run D hD ss c hR P hP U hU (concreteRunHyp D hD ss c P hP U hU)
    α hα0 hα1

/-- Theorem 4, Part 4 (`thm_smc_part4`), from compulsory scoring and the backward law of Lemma 0. -/
theorem part4_main {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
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
  exact StreamMachine.thm_smc_part4_of_backward D hD ss (backwardLawHyp D hD ss) c hR P hP U hU
    Sc HPMhat hS5

/-- Theorem 4, Part 5 (`thm_smc_part5`): the rate of (a) from `Part123Bridge`, (a.s.), (b), (c)
from `RandomGuardBridge.part5_abc_of_fixedN` (fed with the rate and with Part 4 at each `N`), and
(d) from `Part5Bridge.part5d_of_runs` (fed with the runs of Lemma 2). -/
theorem part5_main {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (g : GridL)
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
  have H : ∀ k, Part123Bridge.ConcreteRunHyp D hD ss (calOf g k) P (U k) (kernelStepHyp D hD ss g) :=
    fun k => concreteRunHyp D hD ss (calOf g k) P hP (U k) (hU k)
  have rates := Part123Bridge.part5a_rates_of_fk_run D hD ss g hR P hP U hU H
  have hhpm : ∀ k, P {ω | HPMhat k ω ≠ hpmPost D} ≤
      ENNReal.ofReal ((1 - pi0 D ss (hpmPost D)) ^ Npi0 (calOf g k)) := fun k =>
    (part4_main D hD ss (calOf g k) hR P hP (U k) (hU k) (Sc k) (HPMhat k) (hS5 k)).2.2.2.1
  have abc := RandomGuardBridge.part5_abc_of_fixedN D hD ss g hR P hP U HPMhat
    (fun x hx k => (rates x hx k).1) hhpm
  have d := Part5Bridge.part5d_of_runs D hD ss g (kernelStepHyp D hD ss g) hR P hP U hU
    (runs5 D hD ss g P hP U hU) (runs5_W D hD ss g P hP U hU) (runs5_E D hD ss g P hP U hU)
    (fun k r => StreamMachine.measurable_Vtil_section D ss (calOf g k) r)
  exact ⟨abc.1, rates, abc.2.1, abc.2.2, d.1, d.2.1, d.2.2⟩

/-- Theorem 4, guarded delivery (`thm_smc_guarded`), from `RandomGuardBridge.guarded_of_parts124`
fed with Part 1 (means and range), Part 2 (variances) and Part 4 (scoring). -/
theorem guarded_main {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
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
  have h1 := part1_main D hD ss c hR P hP U hU
  have h2 := part2_main D hD ss c hR P hP U hU
  have h4 := part4_main D hD ss c hR P hP U hU Sc HPMhat hS5
  exact RandomGuardBridge.guarded_of_parts124 D hD ss c hR P hP U hU Sc HPMhat hS5
    Cev ZhatG pipG ScG hpmG hS6 ⟨h1.1, h1.2.1, h1.2.2.1⟩ h1.2.2.2.2.2
    ⟨h2.2.1, h2.2.2.1, h2.2.2.2.1⟩ h4

end SmcBvs.Thm4.Wave4
