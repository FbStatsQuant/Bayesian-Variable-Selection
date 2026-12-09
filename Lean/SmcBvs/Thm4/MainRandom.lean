import SmcBvs.Thm4.MainFixed
import SmcBvs.Thm4.GlueStreams

/-!
# Theorem 4, assembly: random calibration

Paper: §A.7.12 (`A6_thm4.tex` l.865–940). The calibration is independent of the final streams, so
the fixed-calibration facts are used on the canonical space `(Fin R → ℕ → ℝ, P.map U)` of the
streams, with the coordinate streams `fun u => u r` (Lemma `A6:lem12`; GAP-8 gives the i.i.d.
uniform law of the coordinates and the pull-back of island independence). They are fed to
`RandomGuardBridge.random_calib_fixedN_of_fixed` and `RandomGuardBridge.random_calib_asymp_of_fixed`:
* Parts 1–3 on the canonical space: `part1_main`, `part2_main`, `part3_main` at `Ω' := Fin R → ℕ → ℝ`;
* the draw-miss bounds: `StreamMachine.island_draws_miss_le` on the canonical space;
* the Part 5(a) rate on the canonical space of each `N`: `canonical_rates`;
* the conditional CLTs: `Part5Bridge.random_calib_part5d_clt` with the runs of Lemma 2.
-/

noncomputable section
open scoped BigOperators ENNReal Matrix MatrixOrder Topology BoundedContinuousFunction
open MeasureTheory ProbabilityTheory Finset Filter

namespace SmcBvs.Thm4.Wave4

/-- Missing an element of a list is the same as differing from each entry. -/
theorem listMiss_iff {α : Type*} (l : List α) (x : α) : x ∉ l ↔ ∀ a ∈ l, a ≠ x :=
  ⟨fun h a ha hax => h (hax ▸ ha), fun h hx => h x hx rfl⟩

/-- **Part 5(a) rate on the canonical space** (GAP-9). For each `N = k + 1`, the rate of
`Part123Bridge.part5a_rates_of_fk_run` for the coordinate streams under the law `P.map (U k)`,
at every grid and burn-in `g`. -/
theorem canonical_rates {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    {R : ℕ} (hR : 1 ≤ R) {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (U : ℕ → Ω' → Fin R → ℕ → ℝ) (hU : ∀ k r, IsIIDUniformStream P fun ω => U k ω r) (g : GridL) :
    ∀ x : ℝ, 0 < x → ∀ k : ℕ,
      (P.map (U k)) {u | AnyErrGt D ss (calOf g k) u (x / Real.sqrt (k + 1))}
        ≤ ENNReal.ofReal (2 * R * (p + 1) * Real.exp (-(2 * x ^ 2 / (Mn D ss ^ 2 * (glT g + 1))))) ∧
      (x ≤ Real.sqrt (k + 1) →
        (P.map (U k)) {u | AnyErrGt D ss (calOf g k) u (x / Real.sqrt (k + 1))}
          ≤ ENNReal.ofReal (2 * R * (p + 1) * Real.exp (-(x ^ 2 / (4 * (glT g + 1) * Mn D ss))))) := by
  intro x hx k
  have hmU : Measurable (U k) := Part5Bridge.measurable_streams (hU k)
  have hPm : IsProbabilityMeasure (P.map (U k)) :=
    (Measure.isProbabilityMeasure_map_iff hmU.aemeasurable).mpr hP
  have hUc : ∀ r : Fin R, IsIIDUniformStream (P.map (U k)) fun u : Fin R → ℕ → ℝ => u r :=
    fun r => isIIDUniformStream_map_coord hP (hU k) r
  exact Part123Bridge.part5a_rates_of_fk_run D hD ss g hR (P.map (U k)) hPm
    (fun (_ : ℕ) (u : Fin R → ℕ → ℝ) => u) (fun _ r => hUc r) (hK := kernelInv123 D hD ss g)
    (fun k' => concreteRunHyp D hD ss (calOf g k') (P.map (U k)) hPm
      (fun u : Fin R → ℕ → ℝ => u) hUc) x hx k

/-- Theorem 4, random calibration, Parts 1–4 (`thm_smc_random_calib_fixedN`), from
`RandomGuardBridge.random_calib_fixedN_of_fixed` with Parts 1–3 and the draw-miss bound on the
canonical space. -/
theorem random_fixedN_main {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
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
  have hmU : Measurable U := Part5Bridge.measurable_streams hU
  have hPm : IsProbabilityMeasure (P.map U) :=
    (Measure.isProbabilityMeasure_map_iff hmU.aemeasurable).mpr hP
  have hUc : ∀ r : Fin R, IsIIDUniformStream (P.map U) fun u : Fin R → ℕ → ℝ => u r :=
    fun r => isIIDUniformStream_map_coord hP hU r
  have hboundR : ∀ (r : Fin R) (j : Fin p), ∃ K : ℝ, ∀ (c : Calib) (u : Fin R → ℕ → ℝ),
      StreamInUnit u → |pipHatR D ss c u r j| ≤ K := by
    intro r j
    refine ⟨1, fun c u hu => ?_⟩
    have h := Set.mem_Icc.mp (StreamMachine.pipHatR_mem_Icc_of_streamInUnit D hD ss c u hu r j)
    exact abs_le.mpr ⟨by linarith [h.1], h.2⟩
  have hboundP : ∀ j : Fin p, ∃ K : ℝ, ∀ (c : Calib) (u : Fin R → ℕ → ℝ),
      StreamInUnit u → |pipHatPool D ss c u j| ≤ K := by
    intro j
    refine ⟨1, fun c u hu => ?_⟩
    have h := Set.mem_Icc.mp (StreamMachine.pipHatPool_mem_Icc_of_streamInUnit D hD ss c u hu j)
    exact abs_le.mpr ⟨by linarith [h.1], h.2⟩
  have hdraw : ∀ (c : Calib) (r : Fin R), ∀ S ∈ Omega D, (P.map U) {u : Fin R → ℕ → ℝ |
      ∀ S' ∈ (islandRun D ss c (u r)).draws, S' ≠ S} ≤ ENNReal.ofReal ((1 - pi0 D ss S) ^ Npi0 c) := by
    intro c r S hS
    haveI := hPm
    exact StreamMachine.island_draws_miss_le D hD ss (backwardLawHyp D hD ss) c (P.map U)
      (fun u : Fin R → ℕ → ℝ => u r) (hUc r) S hS
  exact RandomGuardBridge.random_calib_fixedN_of_fixed D hD ss hR P hP C hC U hU hCU Sc HPMhat hS5
    hmU (fun r => StreamMachine.measurable_Wr D ss r) (StreamMachine.measurable_Wpool D ss)
    (fun r j => StreamMachine.measurable_pipHatR D ss r j)
    (fun j => StreamMachine.measurable_pipHatPool D ss j)
    (fun r S _ => StreamMachine.measurable_draws_miss D ss r S) hboundR hboundP
    (fun c => part1_main D hD ss c hR (P.map U) hPm (fun u => u) hUc)
    (fun c => part2_main D hD ss c hR (P.map U) hPm (fun u => u) hUc)
    (fun c α hα0 hα1 => part3_main D hD ss c hR (P.map U) hPm (fun u => u) hUc α hα0 hα1)
    hdraw

/-- Theorem 4, random calibration, Part 5 (`thm_smc_random_calib_asymp`), from
`RandomGuardBridge.random_calib_asymp_of_fixed` with the canonical rates, the draw-miss bound on the
canonical space, and the conditional CLTs of `Part5Bridge.random_calib_part5d_clt` (the pooled one
after pulling the coordinate independence back to the streams). -/
theorem random_asymp_main {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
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
  have hmU : ∀ k, Measurable (U k) := fun k => Part5Bridge.measurable_streams (hU k)
  have hPm : ∀ k, IsProbabilityMeasure (P.map (U k)) := fun k =>
    (Measure.isProbabilityMeasure_map_iff (hmU k).aemeasurable).mpr hP
  have hUc : ∀ k (r : Fin R), IsIIDUniformStream (P.map (U k)) fun u : Fin R → ℕ → ℝ => u r :=
    fun k r => isIIDUniformStream_map_coord hP (hU k) r
  have hmiss : ∀ k, MeasurableSet {z : GridL × (Fin R → ℕ → ℝ) |
      hpmPost D ∉ (islandRun D ss (calOf z.1 k) (z.2 ⟨0, hR⟩)).draws} := by
    intro k
    have h := StreamMachine.measurable_draws_miss_grid D ss k (⟨0, hR⟩ : Fin R) (hpmPost D)
    have e : {z : GridL × (Fin R → ℕ → ℝ) |
        ∀ a ∈ (islandRun D ss (calOf z.1 k) (z.2 ⟨0, hR⟩)).draws, a ≠ hpmPost D} =
        {z : GridL × (Fin R → ℕ → ℝ) |
          hpmPost D ∉ (islandRun D ss (calOf z.1 k) (z.2 ⟨0, hR⟩)).draws} :=
      Set.ext fun z =>
        (listMiss_iff (islandRun D ss (calOf z.1 k) (z.2 ⟨0, hR⟩)).draws (hpmPost D)).symm
    rw [e] at h
    exact h
  have hdraw : ∀ (g : GridL) (k : ℕ), (P.map (U k)) {u : Fin R → ℕ → ℝ |
      hpmPost D ∉ (islandRun D ss (calOf g k) (u ⟨0, hR⟩)).draws} ≤
        ENNReal.ofReal ((1 - pi0 D ss (hpmPost D)) ^ Npi0 (calOf g k)) := by
    intro g k
    haveI := hPm k
    refine le_trans (measure_mono ?_) (StreamMachine.island_draws_miss_le D hD ss
      (backwardLawHyp D hD ss) (calOf g k) (P.map (U k)) (fun u : Fin R → ℕ → ℝ => u ⟨0, hR⟩)
      (hUc k ⟨0, hR⟩) (hpmPost D) (Positive.hpmPost_mem_Omega D hD))
    intro u hu
    show ∀ a ∈ (islandRun D ss (calOf g k) (u ⟨0, hR⟩)).draws, a ≠ hpmPost D
    exact (listMiss_iff (islandRun D ss (calOf g k) (u ⟨0, hR⟩)).draws (hpmPost D)).mp hu
  have hpair : ∀ g : GridL,
      Measurable fun u : Fin R → ℕ → ℝ => ((g, u) : GridL × (Fin R → ℕ → ℝ)) :=
    fun _ => measurable_const.prodMk measurable_id
  have hmVu : ∀ (g : GridL) (k : ℕ) (r : Fin R),
      Measurable fun u : Fin R → ℕ → ℝ => Vtil D ss (calOf g k) u r :=
    fun g k r => (StreamMachine.measurable_Vtil_grid D ss k r).comp (hpair g)
  have hmP : ∀ (g : GridL) (k : ℕ),
      Measurable fun u : Fin R → ℕ → ℝ => VtilPool D ss (calOf g k) u :=
    fun g k => (StreamMachine.measurable_VtilPool_grid D ss k).comp (hpair g)
  have hclt := Part5Bridge.random_calib_part5d_clt D hD ss hR P hP U hU
    (fun g => kernelInv5 D hD ss g) (fun g => runs5 D hD ss g P hP U hU)
    (fun g => runs5_W D hD ss g P hP U hU) (fun g => runs5_E D hD ss g P hP U hU)
    (fun g k r => StreamMachine.measurable_Vtil_section D ss (calOf g k) r) hmVu hmP
  exact RandomGuardBridge.random_calib_asymp_of_fixed D hD ss hR P hP G hG U hU hGU Sc HPMhat hS5
    hmU (fun k r => StreamMachine.measurable_Wr_grid D ss k r)
    (fun k => StreamMachine.measurable_Wpool_grid D ss k)
    (fun k r j => StreamMachine.measurable_pipHatR_grid D ss k r j)
    (fun k j => StreamMachine.measurable_pipHatPool_grid D ss k j)
    (fun k r => StreamMachine.measurable_Vtil_grid D ss k r)
    (fun k => StreamMachine.measurable_VtilPool_grid D ss k)
    hmiss (fun g => canonical_rates D hD ss hR P hP U hU g) hdraw hclt.1
    (fun hi => hclt.2 (fun k => iIndepFun_of_coords_map (hmU k) (hi k)))

end SmcBvs.Thm4.Wave4
