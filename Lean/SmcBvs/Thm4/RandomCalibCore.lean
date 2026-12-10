import Mathlib

/-! Independent calibration and stream laws, almost-sure tail estimates, and guarded delivery. -/

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal Topology

namespace SmcBvs.Thm4.RandomCalibCore

/-- Restricting the calibration leaves the independent stream marginal unchanged. -/
private theorem map_pair_restrict {Ω α β : Type*} [MeasurableSpace Ω] [MeasurableSpace α] [MeasurableSpace β]
    (P : Measure Ω) (hP : IsProbabilityMeasure P) {C : Ω → α} {U : Ω → β}
    (hC : Measurable C) (hU : Measurable U) (hCU : IndepFun C U P)
    {A : Set α} (hA : MeasurableSet A) :
    (P.restrict (C ⁻¹' A)).map (fun ω => (C ω, U ω)) =
      ((P.map C).restrict A).prod (P.map U) := by
  have hpre : (fun ω => (C ω, U ω)) ⁻¹' (A ×ˢ (univ : Set β)) = C ⁻¹' A := by
    ext ω
    simp
  rw [← hpre, ← Measure.restrict_map (hC.prodMk hU) (hA.prod .univ),
    hCU.map_prod_eq_prod_map_map hC.aemeasurable hU.aemeasurable,
    Measure.restrict_prod_eq_prod_univ]

private theorem measure_section {Ω α β : Type*} [MeasurableSpace Ω] [MeasurableSpace α] [MeasurableSpace β]
    (P : Measure Ω) (hP : IsProbabilityMeasure P) {C : Ω → α} {U : Ω → β}
    (hC : Measurable C) (hU : Measurable U) (hCU : IndepFun C U P)
    {S : Set (α × β)} (hS : MeasurableSet S) {A : Set α} (hA : MeasurableSet A) :
    P ({ω | (C ω, U ω) ∈ S} ∩ C ⁻¹' A) =
      ∫⁻ ω in C ⁻¹' A, (P.map U) {u | (C ω, u) ∈ S} ∂P := by
  have hs := measurable_measure_prodMk_left (ν := P.map U) hS
  change P (((fun ω => (C ω, U ω)) ⁻¹' S) ∩ C ⁻¹' A) = _
  rw [← Measure.restrict_apply ((hC.prodMk hU) hS)]
  change (P.restrict (C ⁻¹' A)) ((fun ω => (C ω, U ω)) ⁻¹' S) = _
  rw [← Measure.map_apply (hC.prodMk hU) hS, map_pair_restrict P hP hC hU hCU hA,
    Measure.prod_apply hS]
  exact setLIntegral_map hA hs hC

theorem condProbLE_of_indep {Ω α β : Type*} [MeasurableSpace Ω] [MeasurableSpace α] [MeasurableSpace β]
    (P : Measure Ω) (hP : IsProbabilityMeasure P) {C : Ω → α} {U : Ω → β}
    (hC : Measurable C) (hU : Measurable U) (hCU : IndepFun C U P)
    {S : Set (α × β)} (hS : MeasurableSet S) {E : Set Ω}
    (hE : E ⊆ {ω | (C ω, U ω) ∈ S}) {βfn : α → ℝ}
    (hb : ∀ c, (P.map U) {u | (c, u) ∈ S} ≤ ENNReal.ofReal (βfn c)) :
    ∀ A : Set α, MeasurableSet A →
      P (E ∩ C ⁻¹' A) ≤ ∫⁻ ω in C ⁻¹' A, ENNReal.ofReal (βfn (C ω)) ∂P := by
  intro A hA
  refine (measure_mono (inter_subset_inter_left _ hE)).trans ?_
  rw [measure_section P hP hC hU hCU hS hA]
  exact lintegral_mono fun ω => hb (C ω)

theorem condMeanLE_of_indep {Ω α β : Type*} [MeasurableSpace Ω] [MeasurableSpace α] [MeasurableSpace β]
    (P : Measure Ω) (hP : IsProbabilityMeasure P) {C : Ω → α} {U : Ω → β}
    (hC : Measurable C) (hU : Measurable U) (hCU : IndepFun C U P)
    {g : α × β → ℝ} (hg : Measurable g) {βfn : α → ℝ}
    (hb : ∀ c, ∫⁻ u, ENNReal.ofReal (g (c, u)) ∂(P.map U) ≤ ENNReal.ofReal (βfn c)) :
    ∀ A : Set α, MeasurableSet A →
      ∫⁻ ω in C ⁻¹' A, ENNReal.ofReal (g (C ω, U ω)) ∂P ≤
        ∫⁻ ω in C ⁻¹' A, ENNReal.ofReal (βfn (C ω)) ∂P := by
  intro A hA
  let f := fun z => ENNReal.ofReal (g z)
  have hf : Measurable f := hg.ennreal_ofReal
  change ∫⁻ ω in C ⁻¹' A, f ((fun x => (C x, U x)) ω) ∂P ≤ _
  rw [← lintegral_map hf (hC.prodMk hU), map_pair_restrict P hP hC hU hCU hA,
    lintegral_prod f hf.aemeasurable, setLIntegral_map hA hf.lintegral_prod_right' hC]
  exact lintegral_mono fun ω => hb (C ω)

theorem condMeanEq_of_indep {Ω α β : Type*} [MeasurableSpace Ω] [MeasurableSpace α] [MeasurableSpace β]
    (P : Measure Ω) (hP : IsProbabilityMeasure P) {C : Ω → α} {U : Ω → β}
    (hC : Measurable C) (hU : Measurable U) (hCU : IndepFun C U P)
    {g : α × β → ℝ} (hg : Measurable g) (hbound : ∃ K, ∀ c u, |g (c, u)| ≤ K)
    {βfn : α → ℝ} (hb : ∀ c, ∫ u, g (c, u) ∂(P.map U) = βfn c) :
    Integrable (fun ω => g (C ω, U ω)) P ∧ ∀ A : Set α, MeasurableSet A →
      ∫ ω in C ⁻¹' A, g (C ω, U ω) ∂P = ∫ ω in C ⁻¹' A, βfn (C ω) ∂P := by
  obtain ⟨K, hK⟩ := hbound
  refine ⟨Integrable.of_bound (hg.comp (hC.prodMk hU)).aestronglyMeasurable K
    (.of_forall fun ω => hK (C ω) (U ω)), ?_⟩
  intro A hA
  change ∫ ω in C ⁻¹' A, g ((fun x => (C x, U x)) ω) ∂P = _
  rw [← integral_map (hC.prodMk hU).aemeasurable hg.aestronglyMeasurable,
    map_pair_restrict P hP hC hU hCU hA,
    integral_prod g (Integrable.of_bound hg.aestronglyMeasurable K (.of_forall fun z => hK z.1 z.2)),
    setIntegral_map hA hg.stronglyMeasurable.integral_prod_right'.aestronglyMeasurable hC.aemeasurable]
  simp_rw [hb]

theorem condAbsMeanLE_of_indep {Ω α β : Type*} [MeasurableSpace Ω] [MeasurableSpace α] [MeasurableSpace β]
    (P : Measure Ω) (hP : IsProbabilityMeasure P) {C : Ω → α} {U : Ω → β}
    (hC : Measurable C) (hU : Measurable U) (hCU : IndepFun C U P)
    {g : α × β → ℝ} (hg : Measurable g) (hbound : ∃ K, ∀ c u, |g (c, u)| ≤ K)
    {βfn : α → ℝ} (hb : ∀ c, |∫ u, g (c, u) ∂(P.map U)| ≤ βfn c) :
    Integrable (fun ω => g (C ω, U ω)) P ∧ ∀ A : Set α, MeasurableSet A →
      ENNReal.ofReal |∫ ω in C ⁻¹' A, g (C ω, U ω) ∂P| ≤
        ∫⁻ ω in C ⁻¹' A, ENNReal.ofReal (βfn (C ω)) ∂P := by
  let avg := fun c => ∫ u, g (c, u) ∂(P.map U)
  obtain ⟨hi, heq⟩ := condMeanEq_of_indep P hP hC hU hCU hg hbound (βfn := avg) (fun _ => rfl)
  refine ⟨hi, fun A hA => ?_⟩
  rw [heq A hA]
  calc
    _ ≤ ∫⁻ ω in C ⁻¹' A, ‖avg (C ω)‖ₑ ∂P := by
      simpa only [Real.enorm_eq_ofReal_abs] using
        (enorm_integral_le_lintegral_enorm (μ := P.restrict (C ⁻¹' A)) fun ω => avg (C ω))
    _ ≤ _ := lintegral_mono fun ω => by
      rw [Real.enorm_eq_ofReal_abs]
      exact ENNReal.ofReal_le_ofReal (hb (C ω))

private theorem map_section_apply {α β E : Type*} [MeasurableSpace α] [MeasurableSpace β]
    [MeasurableSpace E] (ν : Measure β) {V : α × β → E} (hV : Measurable V)
    {B : Set E} (hB : MeasurableSet B) (c : α) :
    (ν.map fun u => V (c, u)) B = ν (Prod.mk c ⁻¹' (V ⁻¹' B)) :=
  Measure.map_apply (f := fun u => V (c, u)) (hV.comp measurable_prodMk_left) hB

theorem measurable_condLaw {α β E : Type*} [MeasurableSpace α] [MeasurableSpace β]
    [MeasurableSpace E] (ν : Measure β) [IsFiniteMeasure ν] {V : α × β → E} (hV : Measurable V) :
    ∀ B : Set E, MeasurableSet B → Measurable fun c => (ν.map fun u => V (c, u)) B := by
  intro B hB
  simp only [map_section_apply ν hV hB]
  exact measurable_measure_prodMk_left (hV hB)

theorem disintegrate_condLaw {Ω α β : Type*} [MeasurableSpace Ω] [MeasurableSpace α] [MeasurableSpace β]
    (P : Measure Ω) (hP : IsProbabilityMeasure P) {C : Ω → α} {U : Ω → β}
    (hC : Measurable C) (hU : Measurable U) (hCU : IndepFun C U P)
    {E : Type*} [MeasurableSpace E] {V : α × β → E} (hV : Measurable V) :
    ∀ (B : Set E) (A : Set α), MeasurableSet B → MeasurableSet A →
      P ({ω | V (C ω, U ω) ∈ B} ∩ C ⁻¹' A) =
        ∫⁻ ω in C ⁻¹' A, ((P.map U).map fun u => V (C ω, u)) B ∂P := by
  intro B A hB hA
  simp only [map_section_apply (P.map U) hV hB]
  exact measure_section P hP hC hU hCU (hV hB) hA

private theorem ae_eventually_not_of_summable {Ω : Type*} [MeasurableSpace Ω]
    (P : Measure Ω) {bad : ℕ → Set Ω} {b : ℕ → ℝ}
    (hsum : Summable b) (hb : ∀ k, P (bad k) ≤ ENNReal.ofReal (b k)) :
    ∀ᵐ ω ∂P, ∀ᶠ k in atTop, ω ∉ bad k :=
  ae_eventually_notMem (lt_of_le_of_lt (ENNReal.tsum_le_tsum hb) hsum.tsum_ofReal_lt_top).ne

private theorem summable_exp_tail (C c : ℝ) (hc : 0 < c) :
    Summable fun k : ℕ => C * Real.exp (-c * (k + 1)) := by
  have hs := Real.summable_exp_nat_mul_iff.mpr (neg_lt_zero.mpr hc)
  simp only [mul_add, mul_one, Real.exp_add]
  simpa only [mul_comm (-c) _] using
    (hs.mul_right (Real.exp (-c))).mul_left C

private theorem ae_tendsto_of_eventually_le {Ω : Type*} [MeasurableSpace Ω]
    (P : Measure Ω) (err : ℕ → Ω → ℝ) (herr : ∀ k ω, 0 ≤ err k ω)
    (ht : ∀ ε : ℝ, 0 < ε → ∀ᵐ ω ∂P, ∀ᶠ k in atTop, err k ω ≤ ε) :
    ∀ᵐ ω ∂P, Tendsto (fun k => err k ω) atTop (𝓝 0) := by
  have hcount : ∀ᵐ ω ∂P, ∀ i : ℕ, ∀ᶠ k in atTop, err k ω ≤ 1 / (i + 1 : ℝ) :=
    ae_all_iff.mpr fun i => ht _ (by positivity)
  filter_upwards [hcount] with ω hω
  apply tendsto_order.mpr
  refine ⟨fun a ha => .of_forall fun k => ha.trans_le (herr k ω), fun ε hε => ?_⟩
  obtain ⟨i, hi⟩ := exists_nat_one_div_lt hε
  exact (hω i).mono fun _ hk => hk.trans_lt hi

theorem ae_tendsto_zero_of_exp_tail {Ω : Type*} [MeasurableSpace Ω]
    (P : Measure Ω) (err : ℕ → Ω → ℝ) (herr : ∀ k ω, 0 ≤ err k ω)
    (ht : ∀ ε : ℝ, 0 < ε → ∃ C c : ℝ, 0 < c ∧ ∀ k : ℕ,
      P {ω | ε < err k ω} ≤ ENNReal.ofReal (C * Real.exp (-c * (k + 1)))) :
    ∀ᵐ ω ∂P, Tendsto (fun k => err k ω) atTop (𝓝 0) := by
  apply ae_tendsto_of_eventually_le P err herr
  intro ε hε
  obtain ⟨C, c, hc, hb⟩ := ht ε hε
  simpa only [mem_ofPred_eq, not_lt] using
    ae_eventually_not_of_summable P (summable_exp_tail C c hc) hb

theorem ae_eventually_not_of_geom_tail {Ω : Type*} [MeasurableSpace Ω]
    (P : Measure Ω) (bad : ℕ → Ω → Prop) {q : ℝ} (hq : 0 ≤ q) (hq' : q < 1)
    (ht : ∀ k : ℕ, P {ω | bad k ω} ≤ ENNReal.ofReal (q ^ (k + 1))) :
    ∀ᵐ ω ∂P, ∀ᶠ k in atTop, ¬ bad k ω := by
  apply ae_eventually_not_of_summable P _ ht
  simpa only [pow_succ] using (summable_geometric_of_lt_one hq hq').mul_right q

theorem ae_tendsto_zero_of_random_exp_tail {Ω α : Type*} [MeasurableSpace Ω] [MeasurableSpace α]
    (P : Measure Ω) (hP : IsProbabilityMeasure P) {T_fn : α → ℕ} (hT : Measurable T_fn)
    {G : Ω → α} (hG : Measurable G) (err : ℕ → Ω → ℝ) (herr : ∀ k ω, 0 ≤ err k ω)
    (ht : ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, ∃ c : ℕ → ℝ, (∀ τ, 0 < c τ) ∧
      ∀ (k : ℕ) (A : Set α), MeasurableSet A →
        P ({ω | ε < err k ω} ∩ G ⁻¹' A) ≤
          ∫⁻ ω in G ⁻¹' A, ENNReal.ofReal (C * Real.exp (-c (T_fn (G ω)) * (k + 1))) ∂P) :
    ∀ᵐ ω ∂P, Tendsto (fun k => err k ω) atTop (𝓝 0) := by
  apply ae_tendsto_of_eventually_le P err herr
  intro ε hε
  obtain ⟨C, c, hc, hb⟩ := ht ε hε
  have hfiber (τ : ℕ) : ∀ᵐ ω ∂P, ∀ᶠ k in atTop,
      ω ∉ {x | ε < err k x} ∩ G ⁻¹' (T_fn ⁻¹' {τ}) := by
    let A := T_fn ⁻¹' {τ}
    have hA : MeasurableSet A := hT (measurableSet_singleton τ)
    apply ae_eventually_not_of_summable P (summable_exp_tail C (c τ) (hc τ))
    intro k
    refine (hb k A hA).trans ?_
    calc
      _ = ∫⁻ _ in G ⁻¹' A, ENNReal.ofReal (C * Real.exp (-c τ * (k + 1))) ∂P := by
        apply setLIntegral_congr_fun (hG hA)
        intro ω hω
        change T_fn (G ω) = τ at hω
        simp only [hω]
      _ ≤ _ := by
        rw [setLIntegral_const]
        exact mul_le_of_le_one_right' (prob_le_one)
  filter_upwards [ae_all_iff.mpr hfiber] with ω hω
  exact (hω (T_fn (G ω))).mono fun k hk => le_of_not_gt fun h => hk ⟨h, rfl⟩

theorem ae_eventually_not_of_random_geom_tail {Ω α : Type*} [MeasurableSpace Ω] [MeasurableSpace α]
    (P : Measure Ω) (hP : IsProbabilityMeasure P) (G : Ω → α) (m : α → ℕ) (hm : ∀ g, 1 ≤ m g)
    (bad : ℕ → Ω → Prop) {q : ℝ} (hq : 0 ≤ q) (hq' : q < 1)
    (ht : ∀ (k : ℕ) (A : Set α), MeasurableSet A → P ({ω | bad k ω} ∩ G ⁻¹' A) ≤
      ∫⁻ ω in G ⁻¹' A, ENNReal.ofReal (q ^ ((k + 1) * m (G ω))) ∂P) :
    ∀ᵐ ω ∂P, ∀ᶠ k in atTop, ¬ bad k ω := by
  apply ae_eventually_not_of_geom_tail P bad hq hq'
  intro k
  have hb := ht k univ MeasurableSet.univ
  simp only [preimage_univ, inter_univ, Measure.restrict_univ] at hb
  refine hb.trans ?_
  calc
    _ ≤ ∫⁻ _ : Ω, ENNReal.ofReal (q ^ (k + 1)) ∂P := by
      apply lintegral_mono
      intro ω
      exact ENNReal.ofReal_le_ofReal (pow_le_pow_of_le_one hq hq'.le
        (Nat.le_mul_of_pos_right _ (hm (G ω))))
    _ = _ := by simp

theorem mpm_eventually_eq_of_tendsto {p : ℕ} (f : ℕ → Fin p → ℝ) (μ : Fin p → ℝ)
    (hf : ∀ j, Tendsto (fun k => f k j) atTop (𝓝 (μ j))) (hμ : ∀ j, μ j ≠ 1 / 2) :
    ∀ᶠ k in atTop, (Finset.univ.filter fun j => 1 / 2 < f k j) =
      (Finset.univ.filter fun j => 1 / 2 < μ j) := by
  have hj (j : Fin p) : ∀ᶠ k in atTop, (1 / 2 < f k j ↔ 1 / 2 < μ j) := by
    rcases lt_or_gt_of_ne (hμ j) with h | h
    · exact ((hf j).eventually_lt_const h).mono fun _ hk => iff_of_false hk.not_gt h.not_gt
    · exact ((hf j).eventually_const_lt h).mono fun _ hk => iff_of_true hk h
  filter_upwards [eventually_all.mpr hj] with k hk
  ext j
  simpa only [Finset.mem_filter, Finset.mem_univ, true_and] using hk j

theorem guarded_event_le {Ω E : Type*} [MeasurableSpace Ω] (P : Measure Ω)
    {Cev : Set Ω} {outG out : Ω → E} (hag : ∀ ω ∈ Cev, outG ω = out ω) (Φ : E → Prop) :
    P {ω | ω ∈ Cev ∧ Φ (outG ω)} ≤ P {ω | Φ (out ω)} :=
  measure_mono fun ω ⟨hc, hΦ⟩ => show Φ (out ω) from (hag ω hc) ▸ hΦ

theorem guarded_lintegral_le_integral {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω)
    {Cev : Set Ω} (hC : MeasurableSet Cev) {g f : Ω → ℝ} (hag : ∀ ω ∈ Cev, g ω = f ω)
    (hnn : 0 ≤ᵐ[P] f) (hi : Integrable f P) :
    ∫⁻ ω in Cev, ENNReal.ofReal (g ω) ∂P ≤ ENNReal.ofReal (∫ ω, f ω ∂P) := by
  rw [ofReal_integral_eq_lintegral_ofReal hi hnn]
  exact (setLIntegral_congr_fun hC (fun ω hω => congrArg ENNReal.ofReal (hag ω hω))).le.trans
    (setLIntegral_le_lintegral _ _)

theorem guarded_sq_lintegral_le_evariance {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω)
    {Cev : Set Ω} (hC : MeasurableSet Cev) {g f : Ω → ℝ} (hag : ∀ ω ∈ Cev, g ω = f ω)
    (_hf : AEMeasurable f P) (_hi : Integrable f P) (hmean : ∫ ω, f ω ∂P = 1) :
    ∫⁻ ω in Cev, ENNReal.ofReal ((g ω - 1) ^ 2) ∂P ≤ evariance f P := by
  rw [evariance_eq_lintegral_ofReal, hmean]
  refine (setLIntegral_congr_fun (μ := P) (g := fun ω => ENNReal.ofReal ((f ω - 1) ^ 2))
    hC ?_).le.trans (setLIntegral_le_lintegral _ _)
  intro ω hω
  simp only [hag ω hω]

end SmcBvs.Thm4.RandomCalibCore
