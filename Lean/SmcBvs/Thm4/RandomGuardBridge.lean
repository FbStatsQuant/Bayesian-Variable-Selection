import SmcBvs.Thm4.Statement
import SmcBvs.Thm4.RandomCalibCore
import SmcBvs.Thm4.PosteriorOrderCore

/-! Reductions from fixed calibration to guarded delivery and independent random calibration. -/

noncomputable section
open scoped BigOperators ENNReal Matrix MatrixOrder Topology BoundedContinuousFunction
open MeasureTheory ProbabilityTheory Finset Filter
namespace SmcBvs.Thm4.RandomGuardBridge

open RandomCalibCore

private theorem pipHatR_nonneg {n p R : ℕ} (D : Data n p) (hD : ValidData D)
    (ss : SamplerSettings p) (c : Calib) (u : Fin R → ℕ → ℝ) (r : Fin R) (j : Fin p) :
    0 ≤ pipHatR D ss c u r j := by
  have hg (s : Finset (Fin p)) : 0 ≤ gammaPhi D ss 1 s := by
    by_cases hs : s ∈ Omega D
    · exact (PosOrderCore.gammaPhi_pos_of_mem_Omega D ss.blocks.blockOf hD.1 1 hs).le
    · simp [gammaPhi, hs]
  have ho (s : Finset (Fin p)) : 0 ≤ oProb D ss 1 j s :=
    div_nonneg (hg _) (add_nonneg (hg _) (hg _))
  have hh (rec : TerminalRecord p (mStar p ss.B) (calL c)) :
      0 ≤ hRec D ss (calL c) j rec :=
    mul_nonneg (by norm_num) (sum_nonneg fun _ _ => ho _)
  unfold pipHatR islandRun
  apply div_nonneg _ (Nat.cast_nonneg _)
  apply List.sum_nonneg
  intro x hx
  obtain ⟨a, _, rfl⟩ := List.mem_map.mp hx
  exact hh a

/-- Transfer events by inclusion and moments by restriction to the completion event. -/
theorem guarded_of_parts124 {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    {R : ℕ} (_hR : 1 ≤ R) {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (_hP : IsProbabilityMeasure P)
    (U : Ω' → Fin R → ℕ → ℝ) (_hU : ∀ r, IsIIDUniformStream P fun ω => U ω r)
    (Sc : Ω' → Finset (Finset (Fin p))) (HPMhat : Ω' → Finset (Fin p))
    (_hS5 : ScoredSpec D ss (fun _ => c) U Sc HPMhat)
    (Cev : Set Ω') (ZhatG : Ω' → Fin R → ℝ) (pipG : Ω' → Fin R → Fin p → ℝ)
    (ScG : Ω' → Finset (Finset (Fin p))) (hpmG : Ω' → Finset (Fin p))
    (hS6 : GuardedSpec D ss c U Sc HPMhat Cev ZhatG pipG ScG hpmG)
    (hmean : (∀ r, Integrable (fun ω => Wr D ss c (U ω) r) P ∧ ∫ ω, Wr D ss c (U ω) r ∂P = 1) ∧
    (Integrable (fun ω => Wpool D ss c (U ω)) P ∧ ∫ ω, Wpool D ss c (U ω) ∂P = 1) ∧
    (∀ r j, Integrable (fun ω => Wr D ss c (U ω) r * pipHatR D ss c (U ω) r j) P ∧
      ∫ ω, Wr D ss c (U ω) r * pipHatR D ss c (U ω) r j ∂P = pipPost D j))
    (hrange : (∀ᵐ ω ∂P, (∀ r, 0 < Wr D ss c (U ω) r ∧ Wr D ss c (U ω) r ≤ Mn D ss) ∧
        0 < Wpool D ss c (U ω) ∧ Wpool D ss c (U ω) ≤ Mn D ss))
    (hvar : (∀ r, evariance (fun ω => Wr D ss c (U ω) r) P ≤ ENNReal.ofReal (Vbound (Mn D ss) (calN c) (calT c))) ∧
    evariance (fun ω => Wpool D ss c (U ω)) P ≤ ENNReal.ofReal (Vbound (Mn D ss) (calN c) (calT c)) ∧
    (iIndepFun (fun r ω => U ω r) P →
      evariance (fun ω => Wpool D ss c (U ω)) P ≤ ENNReal.ofReal (Vbound (Mn D ss) (calN c) (calT c) / R)))
    (hscore : (∀ S ∈ Omega D, P {ω | S ∉ Sc ω} ≤ ENNReal.ofReal ((1 - pi0 D ss S) ^ Npi0 c)) ∧
    (iIndepFun (fun r ω => U ω r) P → ∀ S ∈ Omega D,
      P {ω | S ∉ Sc ω} ≤ ENNReal.ofReal ((1 - pi0 D ss S) ^ (R * Npi0 c)) ∧
      (1 - pi0 D ss S) ^ (R * Npi0 c) ≤ Real.exp (-((R * Npi0 c : ℕ) * piPost D S / Mn D ss))) ∧
    (∀ ω, hpmPost D ∈ Sc ω → HPMhat ω = hpmPost D) ∧
    P {ω | HPMhat ω ≠ hpmPost D} ≤ ENNReal.ofReal ((1 - pi0 D ss (hpmPost D)) ^ Npi0 c) ∧
    (iIndepFun (fun r ω => U ω r) P →
      P {ω | HPMhat ω ≠ hpmPost D} ≤ ENNReal.ofReal ((1 - pi0 D ss (hpmPost D)) ^ (R * Npi0 c)))) :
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
  classical
  obtain ⟨hr, hp, hrj⟩ := hmean
  obtain ⟨hs, hsi, _, hh, hhi⟩ := hscore
  have agreeR (r) (ω) (hw : ω ∈ Cev) : ZhatG ω r / Zev D = Wr D ss c (U ω) r := by
    rw [(hS6.same ω hw).1 r, Wr]
  have agreeP (ω) (hw : ω ∈ Cev) : (∑ r, ZhatG ω r) / R / Zev D = Wpool D ss c (U ω) := by
    simp only [Wpool, ZhatPool, (hS6.same ω hw).1]
  have score (S) := guarded_event_le P (fun ω hw => (hS6.same ω hw).2.2.1) (fun s => S ∉ s)
  have hpm := guarded_event_le P (fun ω hw => (hS6.same ω hw).2.2.2) (fun s => s ≠ hpmPost D)
  have sqP := guarded_sq_lintegral_le_evariance P hS6.meas agreeP hp.1.aemeasurable hp.1 hp.2
  refine ⟨?_, fun S h => (score S).trans (hs S h), ?_, hpm.trans hh,
    fun hi => hpm.trans (hhi hi), ?_, ?_, ?_, ?_, sqP.trans hvar.2.1,
    fun hi => sqP.trans (hvar.2.2 hi)⟩
  · intro Φ
    apply measure_mono
    rintro ω ⟨hw, hΦ⟩
    obtain ⟨hz, hj, hs', hh'⟩ := hS6.same ω hw
    change Φ _ _ (Sc ω) (HPMhat ω)
    simpa only [funext hz, funext (fun r => funext (hj r)), hs', hh'] using hΦ
  · intro hi S hS
    exact ⟨(score S).trans (hsi hi S hS).1, (hsi hi S hS).2⟩
  · intro r
    simpa only [(hr r).2, ENNReal.ofReal_one] using
      guarded_lintegral_le_integral P hS6.meas (agreeR r)
        (hrange.mono fun ω h => (h.1 r).1.le) (hr r).1
  · simpa only [hp.2, ENNReal.ofReal_one] using
      guarded_lintegral_le_integral P hS6.meas agreeP
        (hrange.mono fun ω h => h.2.1.le) hp.1
  · intro r j
    rw [← (hrj r j).2]
    exact guarded_lintegral_le_integral P hS6.meas
      (fun ω hw => congrArg₂ (· * ·) (agreeR r ω hw) ((hS6.same ω hw).2.1 r j))
      (hrange.mono fun ω h => mul_nonneg (h.1 r).1.le (pipHatR_nonneg D hD ss c (U ω) r j))
      (hrj r j).1
  · intro r
    exact (guarded_sq_lintegral_le_evariance P hS6.meas (agreeR r)
      (hr r).1.aemeasurable (hr r).1 (hr r).2).trans (hvar.1 r)

private theorem hpm_spec {n p : ℕ} (D : Data n p) : IsSuccMax D (hpmPost D) :=
  Classical.epsilon_spec (PosOrderCore.existsUnique_isSuccMax (piPost D) (Omega D)
    ⟨∅, empty_mem_Omega D⟩).exists

private theorem hpm_eq_of_scored {n p R : ℕ} {D : Data n p} {ss : SamplerSettings p}
    {Ω : Type*} {C : Ω → Calib} {U : Ω → Fin R → ℕ → ℝ}
    {Sc : Ω → Finset (Finset (Fin p))} {H : Ω → Finset (Fin p)}
    (hs : ScoredSpec D ss C U Sc H) (ω : Ω) (hm : hpmPost D ∈ Sc ω) : H ω = hpmPost D :=
  PosOrderCore.succMax_eq_of_mem_subset (π := piPost D) (hpm_spec D).1 (hpm_spec D).2
    (hs.sub_omega ω) hm (hs.hpm_mem ω) (hs.hpm_max ω)

private theorem pi0_hpm_range {n p : ℕ} (D : Data n p) (hD : ValidData D)
    (ss : SamplerSettings p) : 0 < pi0 D ss (hpmPost D) ∧ pi0 D ss (hpmPost D) ≤ 1 := by
  have hm := (hpm_spec D).1
  refine ⟨PosOrderCore.pi0_pos_of_mem_Omega D ss.blocks.blockOf hD.1 hm, ?_⟩
  calc
    _ ≤ ∑ S ∈ Omega D, pi0 D ss S :=
      single_le_sum (fun S _ => PosOrderCore.pi0_nonneg D ss.blocks.blockOf hD.1 S) hm
    _ = 1 := PosOrderCore.pi0_sum_eq_one D ss.blocks.blockOf hD.1

private theorem glT_meas : Measurable glT := by
  intro s hs
  apply MeasurableSpace.measurableSet_iInf.mpr
  intro t
  change MeasurableSet ((fun _ : GridSpace t × ℕ => t) ⁻¹' s)
  exact measurable_const hs

/-- The first scaled tail gives a summable exponential at each fixed error threshold,
on each level set of the (possibly random) number of stages. -/
private theorem limits_of_rate {n p R : ℕ} (D : Data n p) (hD : ValidData D)
    (ss : SamplerSettings p) {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω')
    (hP : IsProbabilityMeasure P) (G : Ω' → GridL) (hG : Measurable G)
    (U : ℕ → Ω' → Fin R → ℕ → ℝ)
    (hrate : ∀ x : ℝ, 0 < x → ∀ k : ℕ,
      CondProbLE P G {ω | AnyErrGt D ss (calOf (G ω) k) (U k ω) (x / Real.sqrt (k + 1))}
        (fun g => 2 * R * (p + 1) * Real.exp (-(2 * x ^ 2 / (Mn D ss ^ 2 * (glT g + 1)))))) :
    (∀ᵐ ω ∂P, Tendsto (fun k => Wpool D ss (calOf (G ω) k) (U k ω)) atTop (𝓝 1) ∧
      (∀ j, Tendsto (fun k => pipHatPool D ss (calOf (G ω) k) (U k ω) j) atTop (𝓝 (pipPost D j))) ∧
      (∀ r, Tendsto (fun k => Wr D ss (calOf (G ω) k) (U k ω) r) atTop (𝓝 1)) ∧
      (∀ r j, Tendsto (fun k => pipHatR D ss (calOf (G ω) k) (U k ω) r j) atTop (𝓝 (pipPost D j)))) := by
  have hM : 0 < Mn D ss := lt_of_lt_of_le zero_lt_one
    (PosOrderCore.one_le_Mn D ss.blocks.blockOf hD.1)
  have coord (f : ℕ → Ω' → ℝ) (m : ℝ)
      (sub : ∀ k ω ε, ε < |f k ω - m| → AnyErrGt D ss (calOf (G ω) k) (U k ω) ε) :
      ∀ᵐ ω ∂P, Tendsto (fun k => f k ω) atTop (𝓝 m) := by
    have h := ae_tendsto_zero_of_random_exp_tail P hP (T_fn := glT)
      glT_meas hG (fun k ω => |f k ω - m|)
      (fun _ _ => abs_nonneg _) ?_
    · filter_upwards [h] with ω hw
      exact tendsto_iff_dist_tendsto_zero.mpr (by simpa only [Real.dist_eq] using hw)
    · intro ε hε
      refine ⟨2 * R * (p + 1), fun t => 2 * ε ^ 2 / (Mn D ss ^ 2 * (t + 1)), fun t => by positivity, ?_⟩
      intro k A hA
      have hs : 0 < Real.sqrt (k + 1 : ℝ) := by positivity
      have hx := hrate (ε * Real.sqrt (k + 1)) (mul_pos hε hs) k A hA
      rw [mul_div_cancel_right₀ _ hs.ne'] at hx
      refine (measure_mono (Set.inter_subset_inter_left _ (fun ω hw => sub k ω ε hw))).trans (hx.trans ?_)
      apply le_of_eq
      apply lintegral_congr
      intro ω
      have hexp : -(2 * (ε * Real.sqrt (k + 1)) ^ 2 / (Mn D ss ^ 2 * (glT (G ω) + 1))) =
          -(2 * ε ^ 2 / (Mn D ss ^ 2 * (glT (G ω) + 1))) * (k + 1) := by
        rw [mul_pow, Real.sq_sqrt (by positivity : 0 ≤ (k : ℝ) + 1)]
        ring
      exact congrArg (fun t : ℝ => ENNReal.ofReal (2 * R * (p + 1) * Real.exp t)) hexp
  have hp := coord (fun k ω => Wpool D ss (calOf (G ω) k) (U k ω)) 1
    (fun _ _ _ h => Or.inr (Or.inl h))
  have hj (j) := coord (fun k ω => pipHatPool D ss (calOf (G ω) k) (U k ω) j) (pipPost D j)
    (fun _ _ _ h => Or.inr (Or.inr (Or.inr ⟨j, h⟩)))
  have hr (r) := coord (fun k ω => Wr D ss (calOf (G ω) k) (U k ω) r) 1
    (fun _ _ _ h => Or.inl ⟨r, h⟩)
  have hrj (r j) := coord (fun k ω => pipHatR D ss (calOf (G ω) k) (U k ω) r j) (pipPost D j)
    (fun _ _ _ h => Or.inr (Or.inr (Or.inl ⟨r, j, h⟩)))
  filter_upwards [hp, ae_all_iff.mpr hj, ae_all_iff.mpr hr,
    ae_all_iff.mpr (fun r => ae_all_iff.mpr (hrj r))] with ω hp' hj' hr' hrj'
  exact ⟨hp', hj', hr', hrj'⟩

/-- Fixed-grid consistency needs only the finite-sample rate and scoring estimates.
The runs may be arbitrarily dependent across particle counts. -/
theorem part5_abc_of_fixedN {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (g : GridL)
    {R : ℕ} (_hR : 1 ≤ R) {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (U : ℕ → Ω' → Fin R → ℕ → ℝ)
    (HPMhat : ℕ → Ω' → Finset (Fin p))
    (hrate : ∀ x : ℝ, 0 < x → ∀ k : ℕ,
      P {ω | AnyErrGt D ss (calOf g k) (U k ω) (x / Real.sqrt (k + 1))}
        ≤ ENNReal.ofReal (2 * R * (p + 1) * Real.exp (-(2 * x ^ 2 / (Mn D ss ^ 2 * (glT g + 1))))))
    (hhpm : ∀ k, P {ω | HPMhat k ω ≠ hpmPost D} ≤
      ENNReal.ofReal ((1 - pi0 D ss (hpmPost D)) ^ Npi0 (calOf g k))) :
    -- (a) almost sure convergence
    (∀ᵐ ω ∂P, Tendsto (fun k => Wpool D ss (calOf g k) (U k ω)) atTop (𝓝 1) ∧
      (∀ j, Tendsto (fun k => pipHatPool D ss (calOf g k) (U k ω) j) atTop (𝓝 (pipPost D j))) ∧
      (∀ r, Tendsto (fun k => Wr D ss (calOf g k) (U k ω) r) atTop (𝓝 1)) ∧
      (∀ r j, Tendsto (fun k => pipHatR D ss (calOf g k) (U k ω) r j) atTop (𝓝 (pipPost D j)))) ∧
    -- (b)
    (∀ᵐ ω ∂P, ∀ᶠ k in atTop, HPMhat k ω = hpmPost D) ∧
    -- (c)
    ((∀ j, pipPost D j ≠ 1 / 2) → ∀ᵐ ω ∂P, ∀ᶠ k in atTop, mpmHat D ss (calOf g k) (U k ω) = mpmPost D) := by
  have ha := limits_of_rate D hD ss P hP (fun _ => g) measurable_const U (by
    intro x hx k A hA
    by_cases hg : g ∈ A
    · simpa [Set.preimage_const_of_mem hg] using hrate x hx k
    · simp [Set.preimage_const_of_notMem hg])
  obtain ⟨hpos, hle⟩ := pi0_hpm_range D hD ss
  refine ⟨ha, ?_, ?_⟩
  · have h := ae_eventually_not_of_geom_tail P (fun k ω => HPMhat k ω ≠ hpmPost D)
      (sub_nonneg.mpr hle) (sub_lt_self _ hpos) (fun k => (hhpm k).trans
        (ENNReal.ofReal_le_ofReal (pow_le_pow_of_le_one (sub_nonneg.mpr hle)
          (sub_le_self _ hpos.le) (Nat.le_mul_of_pos_right _ (by
            change 0 < glT g + glL g + 5
            omega)))))
    simpa only [not_not] using h
  · intro hsep
    filter_upwards [ha] with ω hw
    exact mpm_eventually_eq_of_tendsto _ _ hw.2.1 hsep

/-- Joint tail events are measurable even though the scored-set selector need not be. -/
private theorem anyErr_meas {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p)
    {α : Type*} [MeasurableSpace α] (c : α → Calib) (u : α → Fin R → ℕ → ℝ)
    (hr : ∀ r, Measurable fun z => Wr D ss (c z) (u z) r)
    (hp : Measurable fun z => Wpool D ss (c z) (u z))
    (hjr : ∀ r j, Measurable fun z => pipHatR D ss (c z) (u z) r j)
    (hjp : ∀ j, Measurable fun z => pipHatPool D ss (c z) (u z) j)
    (s : α → ℝ) (hs : Measurable s) : MeasurableSet {z | AnyErrGt D ss (c z) (u z) (s z)} := by
  simp only [AnyErrGt, Set.ofPred_or, Set.ofPred_exists]
  repeat' first | apply MeasurableSet.union | apply MeasurableSet.iUnion; intro _
  all_goals apply measurableSet_lt hs; fun_prop (disch := assumption)

private theorem indep_coordinates_map {R : ℕ} {Ω : Type*} [MeasurableSpace Ω]
    (P : Measure Ω) (hP : IsProbabilityMeasure P) {U : Ω → Fin R → ℕ → ℝ}
    (hm : Measurable U) (hi : iIndepFun (fun r ω => U ω r) P) :
    iIndepFun (fun (r : Fin R) (u : Fin R → ℕ → ℝ) => u r) (P.map U) := by
  rw [iIndepFun_iff_map_fun_eq_pi_map (fun r => (measurable_pi_apply r).aemeasurable)]
  change (P.map U).map id = _
  rw [Measure.map_id]
  simpa only [Measure.map_map (measurable_pi_apply _) hm, Function.comp_def] using
    hi.map_fun_eq_pi_map (fun r => ((measurable_pi_apply r).comp hm).aemeasurable)

/-- Disintegrate the fixed-grid rate and law for each particle count, and use the
compulsory draw on one island to control failure of highest-model selection. -/
theorem random_calib_asymp_of_fixed {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    {R : ℕ} (hR : 1 ≤ R) {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (G : Ω' → GridL) (hG : Measurable G) (U : ℕ → Ω' → Fin R → ℕ → ℝ)
    (_hU : ∀ k r, IsIIDUniformStream P fun ω => U k ω r) (hGU : ∀ k, IndepFun G (U k) P)
    (Sc : ℕ → Ω' → Finset (Finset (Fin p))) (HPMhat : ℕ → Ω' → Finset (Fin p))
    (hS5 : ∀ k, ScoredSpec D ss (fun ω => (calOf (G ω) k)) (U k) (Sc k) (HPMhat k))
    (hmU : ∀ k, Measurable (U k))
    (hWr : ∀ k r, Measurable fun z : GridL × (Fin R → ℕ → ℝ) =>
      Wr D ss (calOf z.1 k) z.2 r)
    (hWp : ∀ k, Measurable fun z : GridL × (Fin R → ℕ → ℝ) =>
      Wpool D ss (calOf z.1 k) z.2)
    (hPr : ∀ k r j, Measurable fun z : GridL × (Fin R → ℕ → ℝ) =>
      pipHatR D ss (calOf z.1 k) z.2 r j)
    (hPp : ∀ k j, Measurable fun z : GridL × (Fin R → ℕ → ℝ) =>
      pipHatPool D ss (calOf z.1 k) z.2 j)
    (hVr : ∀ k r, Measurable fun z : GridL × (Fin R → ℕ → ℝ) =>
      Vtil D ss (calOf z.1 k) z.2 r)
    (hVp : ∀ k, Measurable fun z : GridL × (Fin R → ℕ → ℝ) =>
      VtilPool D ss (calOf z.1 k) z.2)
    (hmiss : ∀ k, MeasurableSet {z : GridL × (Fin R → ℕ → ℝ) |
      hpmPost D ∉ (islandRun D ss (calOf z.1 k) (z.2 ⟨0, by omega⟩)).draws})
    (hrate : ∀ g : GridL, (∀ x : ℝ, 0 < x → ∀ k : ℕ,
      (P.map (U k)) {u | AnyErrGt D ss (calOf g k) u (x / Real.sqrt (k + 1))}
        ≤ ENNReal.ofReal (2 * R * (p + 1) * Real.exp (-(2 * x ^ 2 / (Mn D ss ^ 2 * (glT g + 1))))) ∧
      (x ≤ Real.sqrt (k + 1) →
        (P.map (U k)) {u | AnyErrGt D ss (calOf g k) u (x / Real.sqrt (k + 1))}
          ≤ ENNReal.ofReal (2 * R * (p + 1) * Real.exp (-(x ^ 2 / (4 * (glT g + 1) * Mn D ss)))))))
    (hdraw : ∀ (g : GridL) (k : ℕ), (P.map (U k)) {u |
      hpmPost D ∉ (islandRun D ss (calOf g k) (u ⟨0, by omega⟩)).draws} ≤
        ENNReal.ofReal ((1 - pi0 D ss (hpmPost D)) ^ Npi0 (calOf g k)))
    (hclt : ∀ r, ∀ (g : GridL) (F : EuclideanSpace ℝ (Fin (p + 1)) →ᵇ ℝ),
        Tendsto (fun k => ∫ y, F y ∂(condLawIsland D ss (P.map (U k)) r (calOf g k))) atTop
          (𝓝 (∫ y, F y ∂(normalLaw (p + 1) (sigmaMat D ss g)))))
    (hcltPool : (∀ k, iIndepFun (fun (r : Fin R) (u : Fin R → ℕ → ℝ) => u r) (P.map (U k))) →
      ∀ (g : GridL) (F : EuclideanSpace ℝ (Fin (p + 1)) →ᵇ ℝ),
        Tendsto (fun k => ∫ y, F y ∂(condLawPool D ss (P.map (U k)) (calOf g k))) atTop
          (𝓝 (∫ y, F y ∂(normalLaw (p + 1) ((1 / (R : ℝ)) • sigmaMat D ss g))))) :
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
  have rates : (∀ x : ℝ, 0 < x → ∀ k : ℕ,
      CondProbLE P G {ω | AnyErrGt D ss (calOf (G ω) k) (U k ω) (x / Real.sqrt (k + 1))}
        (fun g => 2 * R * (p + 1) * Real.exp (-(2 * x ^ 2 / (Mn D ss ^ 2 * (glT g + 1))))) ∧
      (x ≤ Real.sqrt (k + 1) →
        CondProbLE P G {ω | AnyErrGt D ss (calOf (G ω) k) (U k ω) (x / Real.sqrt (k + 1))}
          fun g => 2 * R * (p + 1) * Real.exp (-(x ^ 2 / (4 * (glT g + 1) * Mn D ss))))) := by
    intro x hx k
    have hm := anyErr_meas D ss (fun z : GridL × (Fin R → ℕ → ℝ) => calOf z.1 k)
      Prod.snd (hWr k) (hWp k) (hPr k) (hPp k) (fun _ => x / Real.sqrt (k + 1)) measurable_const
    exact ⟨condProbLE_of_indep P hP hG (hmU k) (hGU k) hm (fun _ h => h)
      (fun g => (hrate g x hx k).1), fun hsmall =>
      condProbLE_of_indep P hP hG (hmU k) (hGU k) hm (fun _ h => h)
        (fun g => (hrate g x hx k).2 hsmall)⟩
  have ha := limits_of_rate D hD ss P hP G hG U (fun x hx k => (rates x hx k).1)
  refine ⟨ha, rates, ?_, ?_, ?_, ?_⟩
  · obtain ⟨hpos, hle⟩ := pi0_hpm_range D hD ss
    have h := ae_eventually_not_of_random_geom_tail P hP G (fun g => glT g + glL g + 5)
      (fun g => by omega) (fun k ω => HPMhat k ω ≠ hpmPost D)
      (sub_nonneg.mpr hle) (sub_lt_self _ hpos) (fun k =>
        condProbLE_of_indep P hP hG (hmU k) (hGU k) (hmiss k)
          (E := {ω | HPMhat k ω ≠ hpmPost D}) (fun ω herr hmem => herr (hpm_eq_of_scored (hS5 k) ω
            ((hS5 k).draws_mem ω ⟨0, by omega⟩ _ hmem))) (fun g => hdraw g k))
    simpa only [not_not] using h
  · intro hsep
    filter_upwards [ha] with ω hw
    exact mpm_eventually_eq_of_tendsto _ _ hw.2.1 hsep
  · intro r
    exact ⟨fun k => measurable_condLaw (P.map (U k)) (hVr k r),
      fun k => disintegrate_condLaw P hP hG (hmU k) (hGU k) (hVr k r), hclt r⟩
  · intro hi
    exact ⟨fun k => measurable_condLaw (P.map (U k)) (hVp k),
      fun k => disintegrate_condLaw P hP hG (hmU k) (hGU k) (hVp k),
      hcltPool (fun k => indep_coordinates_map P hP (hmU k) (hi k))⟩

private theorem stream_unit_meas {R : ℕ} :
    MeasurableSet {u : Fin R → ℕ → ℝ | StreamInUnit u} := by
  simp only [StreamInUnit, Set.ofPred_forall]
  exact MeasurableSet.iInter fun r => MeasurableSet.iInter fun i =>
    ((measurable_pi_apply i).comp (measurable_pi_apply r)) measurableSet_Ico

private theorem ae_stream_unit {Ω : Type*} [MeasurableSpace Ω] {R : ℕ}
    (P : Measure Ω) (U : Ω → Fin R → ℕ → ℝ)
    (hu : ∀ r, IsIIDUniformStream P fun ω => U ω r) :
    ∀ᵐ ω ∂P, StreamInUnit (U ω) := by
  apply ae_all_iff.mpr
  intro r
  apply ae_all_iff.mpr
  intro i
  apply (ae_map_iff ((hu r).1 i).aemeasurable measurableSet_Ico).mp
  rw [(hu r).2.2 i]
  exact ae_restrict_mem measurableSet_Ico

/-- On the full-measure stream support, the original integrand agrees with a bounded
measurable function, both after random calibration and on each fixed section. -/
private theorem bounded_on_support {Ω α β : Type*} [MeasurableSpace Ω] [MeasurableSpace α]
    [MeasurableSpace β] (P : Measure Ω)
    {C : Ω → α} {U : Ω → β} (hu : Measurable U)
    {s : Set β} (hs : MeasurableSet s) (ha : ∀ᵐ ω ∂P, U ω ∈ s)
    (f : α × β → ℝ) (hf : Measurable f) (hb : ∃ K : ℝ, ∀ c u, u ∈ s → |f (c, u)| ≤ K) :
    ∃ F : α × β → ℝ, Measurable F ∧ (∃ B, ∀ c u, |F (c,u)| ≤ B) ∧
      (fun ω => F (C ω,U ω)) =ᵐ[P] (fun ω => f (C ω,U ω)) ∧
      ∀ c, (fun u => F (c,u)) =ᵐ[P.map U] (fun u => f (c,u)) := by
  classical
  let F := (Prod.snd ⁻¹' s : Set (α × β)).indicator f
  have hF : Measurable F := hf.indicator (measurable_snd hs)
  have eqv (z : α × β) (hz : z.2 ∈ s) : F z = f z := Set.indicator_of_mem (show z ∈ Prod.snd ⁻¹' s from hz) _
  have eω : (fun ω => F (C ω, U ω)) =ᵐ[P] (fun ω => f (C ω, U ω)) :=
    ha.mono fun ω h => eqv _ h
  have eu := (ae_map_iff hu.aemeasurable hs).mpr ha
  obtain ⟨K, hK⟩ := hb
  have bound : ∃ B, ∀ c u, |F (c,u)| ≤ B := by
    refine ⟨max 0 K, fun c u => ?_⟩
    by_cases h : u ∈ s
    · rw [eqv _ h]
      exact (hK c u h).trans (le_max_right _ _)
    · simpa only [F, Set.indicator_of_notMem (show (c,u) ∉ Prod.snd ⁻¹' s from h) _, abs_zero]
        using le_max_left 0 K
  exact ⟨F, hF, bound, eω, fun c => eu.mono fun u h => eqv (c,u) h⟩

private theorem conditional_average {Ω α β : Type*} [MeasurableSpace Ω] [MeasurableSpace α]
    [MeasurableSpace β] (P : Measure Ω) (hP : IsProbabilityMeasure P)
    {C : Ω → α} {U : Ω → β} (hc : Measurable C) (hu : Measurable U) (hi : IndepFun C U P)
    {s : Set β} (hs : MeasurableSet s) (ha : ∀ᵐ ω ∂P, U ω ∈ s)
    (f : α × β → ℝ) (hf : Measurable f) (hb : ∃ K : ℝ, ∀ c u, u ∈ s → |f (c, u)| ≤ K) :
    CondMeanEq P C (fun ω => f (C ω, U ω)) (fun c => ∫ u, f (c, u) ∂(P.map U)) := by
  obtain ⟨F, hF, bound, eω, eu⟩ := bounded_on_support P hu hs ha f hf hb (C := C)
  obtain ⟨hint, heq⟩ := condMeanEq_of_indep P hP hc hu hi hF bound
    (fun c => integral_congr_ae (eu c))
  exact ⟨hint.congr eω, fun A hA =>
    (integral_congr_ae (ae_restrict_of_ae eω)).symm.trans (heq A hA)⟩

private theorem conditional_bias {Ω α β : Type*} [MeasurableSpace Ω] [MeasurableSpace α]
    [MeasurableSpace β] (P : Measure Ω) (hP : IsProbabilityMeasure P)
    {C : Ω → α} {U : Ω → β} (hc : Measurable C) (hu : Measurable U) (hi : IndepFun C U P)
    {s : Set β} (hs : MeasurableSet s) (ha : ∀ᵐ ω ∂P, U ω ∈ s)
    (f : α × β → ℝ) (hf : Measurable f) (hb : ∃ K : ℝ, ∀ c u, u ∈ s → |f (c, u)| ≤ K)
    (b : α → ℝ) (hsec : ∀ c, |∫ u, f (c,u) ∂(P.map U)| ≤ b c) :
    CondAbsMeanLE P C (fun ω => f (C ω,U ω)) b := by
  obtain ⟨F, hF, bound, eω, eu⟩ := bounded_on_support P hu hs ha f hf hb (C := C)
  obtain ⟨hint, hle⟩ := condAbsMeanLE_of_indep P hP hc hu hi hF bound (βfn := b)
    (fun c => by rw [integral_congr_ae (eu c)]; exact hsec c)
  refine ⟨hint.congr eω, fun A hA => ?_⟩
  rw [← integral_congr_ae (ae_restrict_of_ae eω)]
  exact hle A hA

private theorem miss_all_bound {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p)
    (c : Calib) (S : Finset (Fin p)) (μ : Measure (Fin R → ℕ → ℝ))
    (hi : iIndepFun (fun (r : Fin R) (u : Fin R → ℕ → ℝ) => u r) μ)
    (hm : ∀ r : Fin R, MeasurableSet {u : Fin R → ℕ → ℝ | S ∉ (islandRun D ss c (u r)).draws})
    (hb : ∀ r : Fin R, μ {u | S ∉ (islandRun D ss c (u r)).draws} ≤
      ENNReal.ofReal ((1 - pi0 D ss S) ^ Npi0 c)) (hq : 0 ≤ 1 - pi0 D ss S) :
    μ {u | ∀ r, S ∉ (islandRun D ss c (u r)).draws} ≤
      ENNReal.ofReal ((1 - pi0 D ss S) ^ (R * Npi0 c)) := by
  let B := {v : ℕ → ℝ | S ∉ (islandRun D ss c v).draws}
  have hB (r : Fin R) : MeasurableSet B :=
    (show Measurable (fun (v : ℕ → ℝ) (_ : Fin R) => v) from Measurable.of_eval fun _ => measurable_id) (hm r)
  rw [Set.ofPred_forall]
  change μ (⋂ r : Fin R, (fun u : Fin R → ℕ → ℝ => u r) ⁻¹' B) ≤ _
  rw [hi.meas_iInter (fun r => ⟨B, hB r, rfl⟩)]
  calc
    _ ≤ ∏ _r : Fin R, ENNReal.ofReal ((1 - pi0 D ss S) ^ Npi0 c) := Finset.prod_le_prod fun r _ => hb r
    _ = _ := by simp [← ENNReal.ofReal_pow (pow_nonneg hq _), ← pow_mul, Nat.mul_comm]

/-- Fixed-calibration Part 1 on the joint stream space. -/
def FixedPart1 {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib)
    (μ : Measure (Fin R → ℕ → ℝ)) : Prop :=
    (∀ r, Integrable (fun u => Wr D ss c u r) μ ∧ ∫ u, Wr D ss c u r ∂μ = 1) ∧
    (Integrable (fun u => Wpool D ss c u) μ ∧ ∫ u, Wpool D ss c u ∂μ = 1) ∧
    (∀ r j, Integrable (fun u => Wr D ss c u r * pipHatR D ss c u r j) μ ∧
      ∫ u, Wr D ss c u r * pipHatR D ss c u r j ∂μ = pipPost D j) ∧
    (∀ a : ℝ, 0 < a → a < 1 → μ {u | Zev D < a * ZhatPool D ss c u} ≤ ENNReal.ofReal a) ∧
    (∀ u : Fin R → ℕ → ℝ, StreamInUnit u →
      (∀ r, 0 < Wr D ss c u r ∧ Wr D ss c u r ≤ Mn D ss) ∧
        0 < Wpool D ss c u ∧ Wpool D ss c u ≤ Mn D ss) ∧
    (∀ᵐ u ∂μ, (∀ r, 0 < Wr D ss c u r ∧ Wr D ss c u r ≤ Mn D ss) ∧
        0 < Wpool D ss c u ∧ Wpool D ss c u ≤ Mn D ss)

/-- Fixed-calibration Part 2 on the joint stream space. -/
def FixedPart2 {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib)
    (μ : Measure (Fin R → ℕ → ℝ)) : Prop :=
    Vbound (Mn D ss) (calN c) (calT c) ≤ (Mn D ss - 1) * min 1 ((calT c : ℝ) / calN c) ∧
    (∀ r, evariance (fun u => Wr D ss c u r) μ ≤ ENNReal.ofReal (Vbound (Mn D ss) (calN c) (calT c))) ∧
    evariance (fun u => Wpool D ss c u) μ ≤ ENNReal.ofReal (Vbound (Mn D ss) (calN c) (calT c)) ∧
    (iIndepFun (fun (r : Fin R) (u : Fin R → ℕ → ℝ) => u r) μ →
      evariance (fun u => Wpool D ss c u) μ ≤ ENNReal.ofReal (Vbound (Mn D ss) (calN c) (calT c) / R)) ∧
    (∀ r, ∀ v : ℝ, 0 < v → μ {u | Mn D ss * v ≤ |Wr D ss c u r - 1|}
      ≤ ENNReal.ofReal (2 * Real.exp (-(2 * calN c * v ^ 2 / calT c)))) ∧
    (∀ r, ∀ δ : ℝ, 0 < δ → μ {u | 1 + δ ≤ Wr D ss c u r}
      ≤ ENNReal.ofReal (Real.exp (-(2 * calN c / (calT c * Mn D ss) * (Real.sqrt (1 + δ) - 1) ^ 2)))) ∧
    (∀ r, ∀ a : ℝ, 0 < a → a < 1 → μ {u | Wr D ss c u r ≤ a}
      ≤ ENNReal.ofReal (Real.exp (-(calN c / (calT c * Mn D ss) * (1 - Real.sqrt a) ^ 2)))) ∧
    (iIndepFun (fun (r : Fin R) (u : Fin R → ℕ → ℝ) => u r) μ →
      (∀ v : ℝ, 0 < v → μ {u | Mn D ss * v ≤ |Wpool D ss c u - 1|}
        ≤ ENNReal.ofReal (2 * Real.exp (-(2 * (R * calN c) * v ^ 2 / calT c)))) ∧
      (∀ δ : ℝ, 0 < δ → μ {u | 1 + δ ≤ Wpool D ss c u}
        ≤ ENNReal.ofReal (Real.exp (-(2 * (R * calN c) / (calT c * Mn D ss) * (Real.sqrt (1 + δ) - 1) ^ 2)))) ∧
      (∀ a : ℝ, 0 < a → a < 1 → μ {u | Wpool D ss c u ≤ a}
        ≤ ENNReal.ofReal (Real.exp (-((R * calN c) / (calT c * Mn D ss) * (1 - Real.sqrt a) ^ 2))))) ∧
    (∀ a : ℝ, 0 < a → a < 1 →
      (∀ r, μ {u | Wr D ss c u r ≤ a} ≤ ENNReal.ofReal ((Mn D ss - 1) / (Mn D ss - a))) ∧
      μ {u | Wpool D ss c u ≤ a} ≤ ENNReal.ofReal ((Mn D ss - 1) / (Mn D ss - a)))

/-- Fixed-calibration Part 3 on the joint stream space. -/
def FixedPart3 {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib)
    (μ : Measure (Fin R → ℕ → ℝ)) (α : ℝ) : Prop :=
    μ {u | ¬ AllErrLE D ss c u (epsStar (Mn D ss) (calT c) (calN c) (ellA R p α))} ≤ ENNReal.ofReal α ∧
    (∀ u : Fin R → ℕ → ℝ, AllErrLE D ss c u (epsStar (Mn D ss) (calT c) (calN c) (ellA R p α)) →
      (∀ j, epsStar (Mn D ss) (calT c) (calN c) (ellA R p α) < |pipPost D j - 1 / 2|) →
      mpmHat D ss c u = mpmPost D) ∧
    (∀ r j, ∫⁻ u, ENNReal.ofReal ((pipHatR D ss c u r j - pipPost D j) ^ 2) ∂μ
      ≤ ENNReal.ofReal (E2bound (Mn D ss) (calT c) (calN c))) ∧
    (∀ j, ∫⁻ u, ENNReal.ofReal ((pipHatPool D ss c u j - pipPost D j) ^ 2) ∂μ
      ≤ ENNReal.ofReal (E2bound (Mn D ss) (calT c) (calN c))) ∧
    (∀ r j, Integrable (fun u => pipHatR D ss c u r j) μ ∧
      |∫ u, pipHatR D ss c u r j ∂μ - pipPost D j|
        ≤ min (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c)) / 2)
          (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c) * E2bound (Mn D ss) (calT c) (calN c)))) ∧
    (∀ j, Integrable (fun u => pipHatPool D ss c u j) μ ∧
      |∫ u, pipHatPool D ss c u j ∂μ - pipPost D j|
        ≤ min (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c)) / 2)
          (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c) * E2bound (Mn D ss) (calT c) (calN c)))) ∧
    min (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c)) / 2)
        (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c) * E2bound (Mn D ss) (calT c) (calN c)))
      ≤ 3 * (calT c + 1) * Mn D ss / calN c

private theorem event_bound_of_sections {Ω α β : Type*}
    [MeasurableSpace Ω] [MeasurableSpace α] [MeasurableSpace β]
    (P : Measure Ω) (hP : IsProbabilityMeasure P) {C : Ω → α} {U : Ω → β}
    (hC : Measurable C) (hU : Measurable U) (hi : IndepFun C U P)
    (S : Set (α × β)) (hm : MeasurableSet S) (b : α → ℝ)
    (hb : ∀ c, (P.map U) {u | (c, u) ∈ S} ≤ ENNReal.ofReal (b c)) :
    CondProbLE P C {ω | (C ω, U ω) ∈ S} b :=
  condProbLE_of_indep P hP hC hU hi hm (fun _ h => h) hb

private theorem moment_bound_of_sections {Ω α β : Type*}
    [MeasurableSpace Ω] [MeasurableSpace α] [MeasurableSpace β]
    (P : Measure Ω) (hP : IsProbabilityMeasure P) {C : Ω → α} {U : Ω → β}
    (hC : Measurable C) (hU : Measurable U) (hi : IndepFun C U P)
    (f : α × β → ℝ) (hm : Measurable f) (b : α → ℝ)
    (hb : ∀ c, ∫⁻ u, ENNReal.ofReal (f (c, u)) ∂(P.map U) ≤ ENNReal.ofReal (b c)) :
    CondMeanLE P C (fun ω => f (C ω, U ω)) b :=
  condMeanLE_of_indep P hP hC hU hi hm hb

private theorem random_means {n p R : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (C : Ω' → Calib) (hC : Measurable C) (U : Ω' → Fin R → ℕ → ℝ)
    (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r) (hCU : IndepFun C U P)
    (hmU : Measurable U)
    (hWr : ∀ r, Measurable fun z : Calib × (Fin R → ℕ → ℝ) =>
      Wr D ss z.1 z.2 r)
    (hWp : Measurable fun z : Calib × (Fin R → ℕ → ℝ) =>
      Wpool D ss z.1 z.2)
    (hPr : ∀ r j, Measurable fun z : Calib × (Fin R → ℕ → ℝ) =>
      pipHatR D ss z.1 z.2 r j)
    (hboundR : ∀ r j, ∃ K : ℝ, ∀ c (u : Fin R → ℕ → ℝ), StreamInUnit u → |pipHatR D ss c u r j| ≤ K)
    (h1 : ∀ c, FixedPart1 D ss c (P.map U)) :
    (∀ r, CondMeanEq P C (fun ω => Wr D ss (C ω) (U ω) r) fun _ => 1) ∧
    CondMeanEq P C (fun ω => Wpool D ss (C ω) (U ω)) (fun _ => 1) ∧
    (∀ r j, CondMeanEq P C (fun ω => Wr D ss (C ω) (U ω) r * pipHatR D ss (C ω) (U ω) r j)
      fun _ => pipPost D j) ∧
    (∀ a : ℝ, 0 < a → a < 1 → CondProbLE P C {ω | Zev D < a * ZhatPool D ss (C ω) (U ω)} fun _ => a) ∧
    (∀ ω, StreamInUnit (U ω) →
      (∀ r, 0 < Wr D ss (C ω) (U ω) r ∧ Wr D ss (C ω) (U ω) r ≤ Mn D ss) ∧
        0 < Wpool D ss (C ω) (U ω) ∧ Wpool D ss (C ω) (U ω) ≤ Mn D ss) := by
  classical
  let μ := P.map U
  have : IsProbabilityMeasure μ := inferInstanceAs (IsProbabilityMeasure (P.map U))
  have hu := ae_stream_unit P U hU
  have avg (f : Calib × (Fin R → ℕ → ℝ) → ℝ) (hm : Measurable f)
      (hb : ∃ K : ℝ, ∀ c u, StreamInUnit u → |f (c,u)| ≤ K) :=
    conditional_average P hP hC hmU hCU stream_unit_meas hu f hm hb
  have eqMean (f : Calib × (Fin R → ℕ → ℝ) → ℝ) (hm : Measurable f)
      (hb : ∃ K : ℝ, ∀ c u, StreamInUnit u → |f (c,u)| ≤ K) (m : ℝ)
      (he : ∀ c, ∫ u, f (c,u) ∂μ = m) :
      CondMeanEq P C (fun ω => f (C ω,U ω)) (fun _ => m) := by
    simpa only [he] using (show CondMeanEq P C _ (fun c => ∫ u, f (c,u) ∂μ) from avg f hm hb)
  have prob := event_bound_of_sections P hP hC hmU hCU
  have rangeW c u (h : StreamInUnit u) := (h1 c).2.2.2.2.1 u h
  have boundWr (r : Fin R) c (u : Fin R → ℕ → ℝ) (h : StreamInUnit u) : |Wr D ss c u r| ≤ Mn D ss := by
    obtain ⟨hp, hb⟩ := (rangeW c u h).1 r
    rwa [abs_of_pos hp]
  have boundWp c (u : Fin R → ℕ → ℝ) (h : StreamInUnit u) : |Wpool D ss c u| ≤ Mn D ss := by
    obtain ⟨_, hp, hb⟩ := rangeW c u h
    rwa [abs_of_pos hp]
  refine ⟨fun r => eqMean _ (hWr r) ⟨_, boundWr r⟩ 1 (fun c => ((h1 c).1 r).2),
    eqMean _ hWp ⟨_, boundWp⟩ 1 (fun c => (h1 c).2.1.2), ?_, ?_,
    fun ω h => rangeW (C ω) (U ω) h⟩
  · intro r j
    obtain ⟨K, hK⟩ := hboundR r j
    apply eqMean _ ((hWr r).mul (hPr r j)) _ _ (fun c => ((h1 c).2.2.1 r j).2)
    exact ⟨Mn D ss * K, fun c u hu => by
      change |Wr D ss c u r * pipHatR D ss c u r j| ≤ _
      rw [abs_mul]
      exact mul_le_mul (boundWr r c u hu) (hK c u hu) (abs_nonneg _)
        ((abs_nonneg _).trans (boundWr r c u hu))⟩
  · intro a ha h1a
    have hZ : Zev D ≠ 0 := (PosOrderCore.Zev_pos D hD.1).ne'
    have hz : Measurable fun z : Calib × (Fin R → ℕ → ℝ) => ZhatPool D ss z.1 z.2 := by
      simpa only [Pi.mul_def, Wpool, div_mul_cancel₀ _ hZ] using hWp.mul (measurable_const (a := Zev D))
    exact prob _ (measurableSet_lt measurable_const (measurable_const.mul hz)) _
      (fun c => (h1 c).2.2.2.1 a ha h1a)

private theorem random_weight_bounds {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p)
    {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (C : Ω' → Calib) (hC : Measurable C) (U : Ω' → Fin R → ℕ → ℝ)
    (hCU : IndepFun C U P)
    (hmU : Measurable U)
    (hWr : ∀ r, Measurable fun z : Calib × (Fin R → ℕ → ℝ) =>
      Wr D ss z.1 z.2 r)
    (hWp : Measurable fun z : Calib × (Fin R → ℕ → ℝ) =>
      Wpool D ss z.1 z.2)
    (h1 : ∀ c, FixedPart1 D ss c (P.map U))
    (h2 : ∀ c, FixedPart2 D ss c (P.map U)) :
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
      CondProbLE P C {ω | Wpool D ss (C ω) (U ω) ≤ a} fun _ => (Mn D ss - 1) / (Mn D ss - a)) := by
  classical
  let μ := P.map U
  have : IsProbabilityMeasure μ := inferInstanceAs (IsProbabilityMeasure (P.map U))
  have prob := event_bound_of_sections P hP hC hmU hCU
  have moment := moment_bound_of_sections P hP hC hmU hCU
  have indep := indep_coordinates_map P hP hmU
  have sq (f : (Fin R → ℕ → ℝ) → ℝ) (he : ∫ u, f u ∂μ = 1) :
      ∫⁻ u, ENNReal.ofReal ((f u - 1) ^ 2) ∂μ = evariance f μ := by
    rw [evariance_eq_lintegral_ofReal, he]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro r
    exact moment _ (((hWr r).sub measurable_const).pow_const 2) _ (fun c =>
      (sq _ ((h1 c).1 r).2).le.trans ((h2 c).2.1 r))
  · exact moment _ ((hWp.sub measurable_const).pow_const 2) _ (fun c =>
      (sq _ (h1 c).2.1.2).le.trans (h2 c).2.2.1)
  · intro hi
    exact moment _ ((hWp.sub measurable_const).pow_const 2) _ (fun c =>
      (sq _ (h1 c).2.1.2).le.trans ((h2 c).2.2.2.1 (indep hi)))
  · intro r v hv
    exact prob _ (measurableSet_le measurable_const ((hWr r).sub measurable_const).abs) _
      (fun c => (h2 c).2.2.2.2.1 r v hv)
  · intro r δ hδ
    exact prob _ (measurableSet_le measurable_const (hWr r)) _ (fun c => (h2 c).2.2.2.2.2.1 r δ hδ)
  · intro r a ha h1a
    exact prob _ (measurableSet_le (hWr r) measurable_const) _ (fun c => (h2 c).2.2.2.2.2.2.1 r a ha h1a)
  · intro hi
    have tails c := (h2 c).2.2.2.2.2.2.2.1 (indep hi)
    exact ⟨fun v hv => prob _ (measurableSet_le measurable_const (hWp.sub measurable_const).abs) _
        (fun c => (tails c).1 v hv),
      fun δ hδ => prob _ (measurableSet_le measurable_const hWp) _ (fun c => (tails c).2.1 δ hδ),
      fun a ha h1a => prob _ (measurableSet_le hWp measurable_const) _ (fun c => (tails c).2.2 a ha h1a)⟩
  · intro a ha h1a
    have tail c := (h2 c).2.2.2.2.2.2.2.2 a ha h1a
    exact ⟨fun r => prob _ (measurableSet_le (hWr r) measurable_const) _ (fun c => (tail c).1 r),
      prob _ (measurableSet_le hWp measurable_const) _ (fun c => (tail c).2)⟩

private theorem epsStar_meas (M ℓ : ℝ) :
    Measurable (fun c : Calib => epsStar M (calT c) (calN c) ℓ) := by
  have hcast : Measurable (fun n : ℕ => (n : ℝ)) := measurable_from_top
  have hT : Measurable (fun c : Calib => (calT c : ℝ)) :=
    hcast.comp (show Measurable calT from glT_meas.comp measurable_fst)
  have hN : Measurable (fun c : Calib => (calN c : ℝ)) :=
    hcast.comp (show Measurable calN from measurable_subtype_coe.comp measurable_snd)
  have hH : Measurable (fun c : Calib => epsH M (calT c) (calN c) ℓ) := by
    unfold epsH
    exact (((hT.add_const 1).mul_const ℓ).div (hN.const_mul 2)).sqrt.const_mul M
  have hB : Measurable (fun c : Calib => epsB M (calT c) (calN c) ℓ) := by
    unfold epsB
    exact ((((hT.add_const 1).mul_const M).mul_const ℓ).div hN).sqrt.const_mul 2
  unfold epsStar
  exact Measurable.ite (measurableSet_le hB measurable_const) (hH.min hB) hH

private theorem random_allErr_bound {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p)
    {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (C : Ω' → Calib) (hC : Measurable C) (U : Ω' → Fin R → ℕ → ℝ)
    (hCU : IndepFun C U P)
    (hmU : Measurable U)
    (hWr : ∀ r, Measurable fun z : Calib × (Fin R → ℕ → ℝ) =>
      Wr D ss z.1 z.2 r)
    (hWp : Measurable fun z : Calib × (Fin R → ℕ → ℝ) =>
      Wpool D ss z.1 z.2)
    (hPr : ∀ r j, Measurable fun z : Calib × (Fin R → ℕ → ℝ) =>
      pipHatR D ss z.1 z.2 r j)
    (hPp : ∀ j, Measurable fun z : Calib × (Fin R → ℕ → ℝ) =>
      pipHatPool D ss z.1 z.2 j)
    (h3 : ∀ c α, 0 < α → α < 1 → FixedPart3 D ss c (P.map U) α) :
    ∀ α : ℝ, 0 < α → α < 1 →
      CondProbLE P C {ω | ¬ AllErrLE D ss (C ω) (U ω) (epsStar (Mn D ss) (calT (C ω)) (calN (C ω)) (ellA R p α))}
        (fun _ => α) ∧
      ∀ ω, AllErrLE D ss (C ω) (U ω) (epsStar (Mn D ss) (calT (C ω)) (calN (C ω)) (ellA R p α)) →
        (∀ j, epsStar (Mn D ss) (calT (C ω)) (calN (C ω)) (ellA R p α) < |pipPost D j - 1 / 2|) →
        mpmHat D ss (C ω) (U ω) = mpmPost D := by
  classical
  intro α h0 h1α
  let e := fun c => epsStar (Mn D ss) (calT c) (calN c) (ellA R p α)
  have hm : Measurable e := epsStar_meas (Mn D ss) (ellA R p α)
  have he : MeasurableSet {z : Calib × (Fin R → ℕ → ℝ) | ¬ AllErrLE D ss z.1 z.2 (e z.1)} := by
    simpa only [AnyErrGt, AllErrLE, not_and_or, not_forall, not_le] using
      anyErr_meas D ss Prod.fst Prod.snd hWr hWp hPr hPp (fun z => e z.1) (hm.comp measurable_fst)
  exact ⟨event_bound_of_sections P hP hC hmU hCU _ he (fun _ => α) (fun c => (h3 c α h0 h1α).1),
    fun ω => (h3 (C ω) α h0 h1α).2.1 (U ω)⟩

private theorem random_pip_mse_bounds {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p)
    {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (C : Ω' → Calib) (hC : Measurable C) (U : Ω' → Fin R → ℕ → ℝ)
    (hCU : IndepFun C U P)
    (hmU : Measurable U)
    (hPr : ∀ r j, Measurable fun z : Calib × (Fin R → ℕ → ℝ) =>
      pipHatR D ss z.1 z.2 r j)
    (hPp : ∀ j, Measurable fun z : Calib × (Fin R → ℕ → ℝ) =>
      pipHatPool D ss z.1 z.2 j)
    (hhalf : ∀ c, FixedPart3 D ss c (P.map U) (1 / 2)) :
    (∀ r j, CondMeanLE P C (fun ω => (pipHatR D ss (C ω) (U ω) r j - pipPost D j) ^ 2)
      fun c => E2bound (Mn D ss) (calT c) (calN c)) ∧
    (∀ j, CondMeanLE P C (fun ω => (pipHatPool D ss (C ω) (U ω) j - pipPost D j) ^ 2)
      fun c => E2bound (Mn D ss) (calT c) (calN c)) := by
  have moment := moment_bound_of_sections P hP hC hmU hCU
  constructor
  · intro r j
    exact moment (fun z => (pipHatR D ss z.1 z.2 r j - pipPost D j) ^ 2)
      (((hPr r j).sub measurable_const).pow_const 2) _ (fun c => (hhalf c).2.2.1 r j)
  · intro j
    exact moment (fun z => (pipHatPool D ss z.1 z.2 j - pipPost D j) ^ 2)
      (((hPp j).sub measurable_const).pow_const 2) _ (fun c => (hhalf c).2.2.2.1 j)

private theorem random_pip_bias_bounds {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p)
    {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (C : Ω' → Calib) (hC : Measurable C) (U : Ω' → Fin R → ℕ → ℝ)
    (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r) (hCU : IndepFun C U P)
    (hmU : Measurable U)
    (hPr : ∀ r j, Measurable fun z : Calib × (Fin R → ℕ → ℝ) =>
      pipHatR D ss z.1 z.2 r j)
    (hPp : ∀ j, Measurable fun z : Calib × (Fin R → ℕ → ℝ) =>
      pipHatPool D ss z.1 z.2 j)
    (hboundR : ∀ r j, ∃ K : ℝ, ∀ c (u : Fin R → ℕ → ℝ), StreamInUnit u → |pipHatR D ss c u r j| ≤ K)
    (hboundP : ∀ j, ∃ K : ℝ, ∀ c (u : Fin R → ℕ → ℝ), StreamInUnit u → |pipHatPool D ss c u j| ≤ K)
    (hhalf : ∀ c, FixedPart3 D ss c (P.map U) (1 / 2)) :
    (∀ r j, CondAbsMeanLE P C (fun ω => pipHatR D ss (C ω) (U ω) r j - pipPost D j)
      fun c => min (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c)) / 2)
        (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c) * E2bound (Mn D ss) (calT c) (calN c)))) ∧
    (∀ j, CondAbsMeanLE P C (fun ω => pipHatPool D ss (C ω) (U ω) j - pipPost D j)
      fun c => min (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c)) / 2)
        (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c) * E2bound (Mn D ss) (calT c) (calN c)))) ∧
    (∀ r j, CondAbsMeanLE P C (fun ω => pipHatR D ss (C ω) (U ω) r j - pipPost D j)
      fun c => 3 * (calT c + 1) * Mn D ss / calN c) ∧
    (∀ j, CondAbsMeanLE P C (fun ω => pipHatPool D ss (C ω) (U ω) j - pipPost D j)
      fun c => 3 * (calT c + 1) * Mn D ss / calN c) := by
  classical
  let μ := P.map U
  have : IsProbabilityMeasure μ := inferInstanceAs (IsProbabilityMeasure (P.map U))
  have hu := ae_stream_unit P U hU
  have bias (f : Calib × (Fin R → ℕ → ℝ) → ℝ) (hm : Measurable f)
      (hb : ∃ K : ℝ, ∀ c u, StreamInUnit u → |f (c,u)| ≤ K)
      (m : ℝ) (b : Calib → ℝ) (hf : ∀ c, Integrable (fun u => f (c,u)) μ)
      (he : ∀ c, |∫ u, f (c,u) ∂μ - m| ≤ b c) :
      CondAbsMeanLE P C (fun ω => f (C ω,U ω) - m) b := by
    obtain ⟨K, hK⟩ := hb
    apply conditional_bias P hP hC hmU hCU stream_unit_meas hu (fun z => f z - m)
      (hm.sub measurable_const)
      ⟨K + |m|, fun c u h => (norm_sub_le (f (c,u)) m).trans (add_le_add (hK c u h) (le_refl |m|))⟩ b
    intro c
    rw [integral_sub (hf c) (integrable_const m)]
    simpa using he c
  let b := fun c => min (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c)) / 2)
    (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c) * E2bound (Mn D ss) (calT c) (calN c)))
  have biasR r j (B : Calib → ℝ) (hb : ∀ c, b c ≤ B c) :=
    bias _ (hPr r j) (hboundR r j) (pipPost D j) B (fun c => ((hhalf c).2.2.2.2.1 r j).1)
      (fun c => (((hhalf c).2.2.2.2.1 r j).2).trans (hb c))
  have biasP j (B : Calib → ℝ) (hb : ∀ c, b c ≤ B c) :=
    bias _ (hPp j) (hboundP j) (pipPost D j) B (fun c => ((hhalf c).2.2.2.2.2.1 j).1)
      (fun c => (((hhalf c).2.2.2.2.2.1 j).2).trans (hb c))
  exact ⟨fun r j => biasR r j b (fun _ => le_rfl),
    fun j => biasP j b (fun _ => le_rfl),
    fun r j => biasR r j _ (fun c => (hhalf c).2.2.2.2.2.2),
    fun j => biasP j _ (fun c => (hhalf c).2.2.2.2.2.2)⟩

private theorem scoreI {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p) (hD : ValidData D)
    {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (C : Ω' → Calib) (hC : Measurable C) (U : Ω' → Fin R → ℕ → ℝ)
    (hCU : IndepFun C U P)
    (Sc : Ω' → Finset (Finset (Fin p))) (HPMhat : Ω' → Finset (Fin p))
    (hS5 : ScoredSpec D ss C U Sc HPMhat)
    (hmU : Measurable U)
    (hi : iIndepFun (fun r ω => U ω r) P) (S : Finset (Fin p)) (hs : S ∈ Omega D)
    (hm : ∀ r : Fin R, MeasurableSet {z : Calib × (Fin R → ℕ → ℝ) |
      S ∉ (islandRun D ss z.1 (z.2 r)).draws})
    (hb : ∀ c (r : Fin R), (P.map U) {u | S ∉ (islandRun D ss c (u r)).draws} ≤
      ENNReal.ofReal ((1 - pi0 D ss S) ^ Npi0 c)) :
    CondProbLE P C {ω | S ∉ Sc ω} (fun c => (1 - pi0 D ss S) ^ (R * Npi0 c)) := by
  classical
  have hall : MeasurableSet {z : Calib × (Fin R → ℕ → ℝ) |
      ∀ r : Fin R, S ∉ (islandRun D ss z.1 (z.2 r)).draws} := by
    rw [Set.ofPred_forall]
    exact MeasurableSet.iInter hm
  have hq : 0 ≤ 1 - pi0 D ss S := by
    apply sub_nonneg.mpr
    calc
      pi0 D ss S ≤ ∑ s ∈ Omega D, pi0 D ss s :=
        single_le_sum (fun s _ => PosOrderCore.pi0_nonneg D ss.blocks.blockOf hD.1 s) hs
      _ = 1 := PosOrderCore.pi0_sum_eq_one D ss.blocks.blockOf hD.1
  refine condProbLE_of_indep P hP hC hmU hCU hall (E := {ω | S ∉ Sc ω})
    (βfn := fun c => (1 - pi0 D ss S) ^ (R * Npi0 c))
    (fun ω h r hr => h (hS5.draws_mem ω r S hr)) ?_
  intro c
  have hpair : Measurable (fun u : Fin R → ℕ → ℝ => (c, u)) := measurable_prodMk_left
  exact miss_all_bound D ss c S (P.map U) (indep_coordinates_map P hP hmU hi)
    (fun r => hpair (hm r)) (hb c) hq

private theorem random_score_bounds {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p)
    (hD : ValidData D) (hR : 1 ≤ R)
    {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (C : Ω' → Calib) (hC : Measurable C) (U : Ω' → Fin R → ℕ → ℝ)
    (hCU : IndepFun C U P)
    (Sc : Ω' → Finset (Finset (Fin p))) (HPMhat : Ω' → Finset (Fin p))
    (hS5 : ScoredSpec D ss C U Sc HPMhat)
    (hmU : Measurable U)
    (hmiss : ∀ r : Fin R, ∀ S ∈ Omega D, MeasurableSet {z : Calib × (Fin R → ℕ → ℝ) |
      ∀ S' ∈ (islandRun D ss z.1 (z.2 r)).draws, S' ≠ S})
    (hdraw : ∀ c (r : Fin R), ∀ S ∈ Omega D, (P.map U) {u |
      ∀ S' ∈ (islandRun D ss c (u r)).draws, S' ≠ S} ≤ ENNReal.ofReal ((1 - pi0 D ss S) ^ Npi0 c)) :
    (∀ S ∈ Omega D, CondProbLE P C {ω | S ∉ Sc ω} fun c => (1 - pi0 D ss S) ^ Npi0 c) ∧
    (iIndepFun (fun r ω => U ω r) P → ∀ S ∈ Omega D,
      CondProbLE P C {ω | S ∉ Sc ω} fun c => (1 - pi0 D ss S) ^ (R * Npi0 c)) ∧
    (∀ ω, hpmPost D ∈ Sc ω → HPMhat ω = hpmPost D) ∧
    CondProbLE P C {ω | HPMhat ω ≠ hpmPost D} (fun c => (1 - pi0 D ss (hpmPost D)) ^ Npi0 c) ∧
    (iIndepFun (fun r ω => U ω r) P →
      CondProbLE P C {ω | HPMhat ω ≠ hpmPost D} fun c => (1 - pi0 D ss (hpmPost D)) ^ (R * Npi0 c)) := by
  classical
  let μ := P.map U
  let miss := fun (r : Fin R) (S : Finset (Fin p)) =>
    {z : Calib × (Fin R → ℕ → ℝ) | S ∉ (islandRun D ss z.1 (z.2 r)).draws}
  have absent (l : List (Finset (Fin p))) (a : Finset (Fin p)) : (∀ a' ∈ l, a' ≠ a) ↔ a ∉ l :=
    ⟨fun h ha => h a ha rfl, fun ha a' h' he => ha (he ▸ h')⟩
  have missMeas r S (hs : S ∈ Omega D) : MeasurableSet (miss r S) := by
    have hEq : {z : Calib × (Fin R → ℕ → ℝ) | S ∉ (islandRun D ss z.1 (z.2 r)).draws} =
        {z | ∀ S' ∈ (islandRun D ss z.1 (z.2 r)).draws, S' ≠ S} :=
      Set.ext fun _ => (absent _ S).symm
    change MeasurableSet {z : Calib × (Fin R → ℕ → ℝ) | S ∉ (islandRun D ss z.1 (z.2 r)).draws}
    rw [hEq]
    exact hmiss r S hs
  have missBound c r S (hs : S ∈ Omega D) :
      μ {u | (c,u) ∈ miss r S} ≤ ENNReal.ofReal ((1 - pi0 D ss S) ^ Npi0 c) := by
    change μ {u | S ∉ (islandRun D ss c (u r)).draws} ≤ _
    have hEq : {u : Fin R → ℕ → ℝ | S ∉ (islandRun D ss c (u r)).draws} =
        {u | ∀ S' ∈ (islandRun D ss c (u r)).draws, S' ≠ S} :=
      Set.ext fun _ => (absent _ S).symm
    rw [hEq]
    exact hdraw c r S hs
  have score S (hs : S ∈ Omega D) :
      CondProbLE P C {ω | S ∉ Sc ω} (fun c => (1 - pi0 D ss S) ^ Npi0 c) := by
    let r : Fin R := ⟨0, by omega⟩
    exact condProbLE_of_indep P hP hC hmU hCU (missMeas r S hs) (E := {ω | S ∉ Sc ω})
      (fun ω h hm => h (hS5.draws_mem ω r S hm)) (fun c => missBound c r S hs)
  have independent (hi : iIndepFun (fun r ω => U ω r) P) (S : Finset (Fin p)) (hs : S ∈ Omega D) :=
    scoreI D ss hD P hP C hC U hCU Sc HPMhat hS5 hmU hi S hs
      (fun r => missMeas r S hs) (fun c r => missBound c r S hs)
  have hpm (B : Calib → ℝ) (h : CondProbLE P C {ω | hpmPost D ∉ Sc ω} B) :
      CondProbLE P C {ω | HPMhat ω ≠ hpmPost D} B :=
    fun A hA => (measure_mono (Set.inter_subset_inter_left _
      (show {ω | HPMhat ω ≠ hpmPost D} ⊆ {ω | hpmPost D ∉ Sc ω} from
        fun ω he hm => he (hpm_eq_of_scored hS5 ω hm)))).trans (h A hA)
  exact ⟨score, independent, hpm_eq_of_scored hS5, hpm _ (score _ (hpm_spec D).1),
    fun hi => hpm _ (independent hi _ (hpm_spec D).1)⟩

/-- Lift fixed-calibration moments, tails and compulsory-scoring probabilities through
independence of calibration and the joint stream. -/
theorem random_calib_fixedN_of_fixed {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    {R : ℕ} (hR : 1 ≤ R) {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (C : Ω' → Calib) (hC : Measurable C) (U : Ω' → Fin R → ℕ → ℝ)
    (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r) (hCU : IndepFun C U P)
    (Sc : Ω' → Finset (Finset (Fin p))) (HPMhat : Ω' → Finset (Fin p))
    (hS5 : ScoredSpec D ss C U Sc HPMhat)
    (hmU : Measurable U)
    (hWr : ∀ r, Measurable fun z : Calib × (Fin R → ℕ → ℝ) =>
      Wr D ss z.1 z.2 r)
    (hWp : Measurable fun z : Calib × (Fin R → ℕ → ℝ) =>
      Wpool D ss z.1 z.2)
    (hPr : ∀ r j, Measurable fun z : Calib × (Fin R → ℕ → ℝ) =>
      pipHatR D ss z.1 z.2 r j)
    (hPp : ∀ j, Measurable fun z : Calib × (Fin R → ℕ → ℝ) =>
      pipHatPool D ss z.1 z.2 j)
    (hmiss : ∀ r : Fin R, ∀ S ∈ Omega D, MeasurableSet {z : Calib × (Fin R → ℕ → ℝ) |
      ∀ S' ∈ (islandRun D ss z.1 (z.2 r)).draws, S' ≠ S})
    (hboundR : ∀ r j, ∃ K : ℝ, ∀ c (u : Fin R → ℕ → ℝ), StreamInUnit u → |pipHatR D ss c u r j| ≤ K)
    (hboundP : ∀ j, ∃ K : ℝ, ∀ c (u : Fin R → ℕ → ℝ), StreamInUnit u → |pipHatPool D ss c u j| ≤ K)
    (h1 : ∀ c, FixedPart1 D ss c (P.map U))
    (h2 : ∀ c, FixedPart2 D ss c (P.map U))
    (h3 : ∀ c α, 0 < α → α < 1 → FixedPart3 D ss c (P.map U) α)
    (hdraw : ∀ c (r : Fin R), ∀ S ∈ Omega D, (P.map U) {u |
      ∀ S' ∈ (islandRun D ss c (u r)).draws, S' ≠ S} ≤ ENNReal.ofReal ((1 - pi0 D ss S) ^ Npi0 c)) :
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
  obtain ⟨wr, wp, joint, evidence, support⟩ :=
    random_means D hD ss P hP C hC U hU hCU hmU hWr hWp hPr hboundR h1
  obtain ⟨vr, vp, vpi, dev, upper, lower, pooled, small⟩ :=
    random_weight_bounds D ss P hP C hC U hCU hmU hWr hWp h1 h2
  have conf := random_allErr_bound D ss P hP C hC U hCU hmU hWr hWp hPr hPp h3
  have hhalf (c : Calib) : FixedPart3 D ss c (P.map U) (1 / 2) :=
    h3 c (1 / 2) (by norm_num) (by norm_num)
  obtain ⟨er, ep⟩ := random_pip_mse_bounds D ss P hP C hC U hCU hmU hPr hPp hhalf
  obtain ⟨br, bp, lr, lp⟩ :=
    random_pip_bias_bounds D ss P hP C hC U hU hCU hmU hPr hPp hboundR hboundP hhalf
  exact ⟨wr, wp, joint, evidence, support, vr, vp, vpi, dev, upper, lower, pooled, small,
    conf, er, ep, br, bp, lr, lp,
    random_score_bounds D ss hD hR P hP C hC U hCU Sc HPMhat hS5 hmU hmiss hdraw⟩

end SmcBvs.Thm4.RandomGuardBridge
