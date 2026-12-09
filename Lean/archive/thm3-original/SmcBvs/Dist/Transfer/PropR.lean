import SmcBvs.Dist.Transfer.Ghost
import SmcBvs.Dist.Transfer.Rad

/-!
# Lemma T, Proposition R (T.md §T.3): the multiplicative VC inequality for a countable family

Ghost sample (Step 1, `ghost_step`) and random swaps (Step 2, `swap_step`), combined in `propR`.
The conclusion is a bound for the (measurable) event `E₁ = ⋃_k {ν A_k > 2 P_n A_k + η²}`.
-/

noncomputable section
open scoped BigOperators ENNReal Classical
open MeasureTheory ProbabilityTheory

namespace SmcBvs.Transfer

variable {α : Type*} [MeasurableSpace α]

/-- Step 1 (ghost sample): `P(E₁) ≤ 2 P(E₂)`. -/
theorem ghost_step (ν : Measure α) [IsProbabilityMeasure ν] (A : ℕ → Set α)
    (hA : ∀ k, MeasurableSet (A k)) (n : ℕ) (η2 : ℝ) (hη : 0 < η2) (h25 : 25 ≤ n * η2) :
    (Measure.pi fun _ : Fin n => ν)
        {X : Fin n → α | ∃ k, 2 * (cnt (A k) X / n) + η2 < ν.real (A k)}
      ≤ 2 * ((Measure.pi fun _ : Fin n => ν).prod (Measure.pi fun _ : Fin n => ν))
        {p : (Fin n → α) × (Fin n → α) |
          ∃ k, 4 / 5 * (2 * (cnt (A k) p.1 / n) + η2) < cnt (A k) p.2 / n} := by
  set μ : Measure (Fin n → α) := Measure.pi fun _ : Fin n => ν with hμ
  have hn : (0 : ℝ) < n := by
    rcases (Nat.cast_nonneg n : (0 : ℝ) ≤ n).eq_or_lt with h | h
    · rw [← h] at h25; linarith
    · exact h
  set C : ℕ → Set (Fin n → α) := fun k => {X | 2 * (cnt (A k) X / n) + η2 < ν.real (A k)} with hC
  have hCm : ∀ k, MeasurableSet (C k) := fun k =>
    measurableSet_lt ((((measurable_cnt (hA k)).div_const _).const_mul 2).add_const _)
      measurable_const
  set F : ℕ → Set (Fin n → α) := disjointed C with hF
  have hFm : ∀ k, MeasurableSet (F k) := MeasurableSet.disjointed hCm
  have hFd : Pairwise (Function.onFun Disjoint F) := disjoint_disjointed C
  have hFU : ⋃ k, F k = ⋃ k, C k := iUnion_disjointed
  set G : ℕ → Set (Fin n → α) := fun k => {X | 4 / 5 * ν.real (A k) ≤ cnt (A k) X / n} with hG
  have hGm : ∀ k, MeasurableSet (G k) := fun k =>
    measurableSet_le measurable_const ((measurable_cnt (hA k)).div_const _)
  have hE1 : {X : Fin n → α | ∃ k, 2 * (cnt (A k) X / n) + η2 < ν.real (A k)} = ⋃ k, C k := by
    ext X; simp [hC]
  have key : ∀ k, μ (F k) ≤ 2 * (μ.prod μ) (F k ×ˢ G k) := by
    intro k
    rw [Measure.prod_prod]
    by_cases hemp : F k = ∅
    · simp [hemp]
    · obtain ⟨X0, hX0⟩ := Set.nonempty_iff_ne_empty.mpr hemp
      have hC0 : X0 ∈ C k := disjointed_subset C k hX0
      have hC0' : 2 * (cnt (A k) X0 / n) + η2 < ν.real (A k) := hC0
      have hcn : 0 ≤ cnt (A k) X0 / n := div_nonneg (cnt_nonneg _ _) hn.le
      have hp : η2 < ν.real (A k) := by linarith
      have h25' : 25 ≤ n * ν.real (A k) := by nlinarith
      have hb := binom_lower ν (hA k) n h25'
      have hGc : G k = {X : Fin n → α | cnt (A k) X < 4 / 5 * (n * ν.real (A k))}ᶜ := by
        ext X
        simp only [hG, Set.mem_setOf_eq, Set.mem_compl_iff, not_lt]
        rw [le_div_iff₀ hn]
        constructor <;> intro h <;> linarith
      have hmeas : MeasurableSet {X : Fin n → α | cnt (A k) X < 4 / 5 * (n * ν.real (A k))} :=
        measurableSet_lt (measurable_cnt (hA k)) measurable_const
      have hGreal : 1 / 2 ≤ μ.real (G k) := by
        rw [hGc, probReal_compl_eq_one_sub hmeas]; linarith
      have h2 : (1 : ℝ≥0∞) ≤ 2 * μ (G k) := by
        rw [← ofReal_measureReal (μ := μ) (s := G k), ← ENNReal.ofReal_ofNat 2,
          ← ENNReal.ofReal_mul (by norm_num), ← ENNReal.ofReal_one]
        exact ENNReal.ofReal_le_ofReal (by linarith)
      calc μ (F k) = μ (F k) * 1 := (mul_one _).symm
        _ ≤ μ (F k) * (2 * μ (G k)) := by gcongr
        _ = 2 * (μ (F k) * μ (G k)) := by ring
  have hdisj : Pairwise (Function.onFun Disjoint fun k => F k ×ˢ G k) := by
    intro i j hij
    exact Set.disjoint_prod.mpr (Or.inl (hFd hij))
  calc μ {X : Fin n → α | ∃ k, 2 * (cnt (A k) X / n) + η2 < ν.real (A k)}
      = μ (⋃ k, F k) := by rw [hE1, hFU]
    _ = ∑' k, μ (F k) := measure_iUnion hFd hFm
    _ ≤ ∑' k, 2 * (μ.prod μ) (F k ×ˢ G k) := ENNReal.tsum_le_tsum key
    _ = 2 * ∑' k, (μ.prod μ) (F k ×ˢ G k) := ENNReal.tsum_mul_left
    _ = 2 * (μ.prod μ) (⋃ k, F k ×ˢ G k) := by
        rw [measure_iUnion hdisj fun k => (hFm k).prod (hGm k)]
    _ ≤ _ := by
        gcongr
        intro p hp
        simp only [Set.mem_iUnion, Set.mem_prod] at hp
        obtain ⟨k, hp1, hp2⟩ := hp
        have hC0 : p.1 ∈ C k := disjointed_subset C k hp1
        have hC0' : 2 * (cnt (A k) p.1 / n) + η2 < ν.real (A k) := hC0
        have hG0 : 4 / 5 * ν.real (A k) ≤ cnt (A k) p.2 / n := hp2
        exact ⟨k, by linarith⟩

/-! ### Step 2: random swaps -/

/-- The swap of the pairs `i` with `σ i = true`. -/
def swapMap {n : ℕ} (σ : Fin n → Bool) (ω : Fin n → α × α) : Fin n → α × α :=
  fun i => if σ i then (ω i).swap else ω i

theorem measurePreserving_swapMap (ν : Measure α) [IsProbabilityMeasure ν] {n : ℕ}
    (σ : Fin n → Bool) :
    MeasurePreserving (swapMap σ : (Fin n → α × α) → (Fin n → α × α))
      (Measure.pi fun _ : Fin n => ν.prod ν) (Measure.pi fun _ : Fin n => ν.prod ν) := by
  refine measurePreserving_pi (fun _ : Fin n => ν.prod ν) (fun _ : Fin n => ν.prod ν)
    (f := fun i (p : α × α) => if σ i then p.swap else p) fun i => ?_
  by_cases h : σ i
  · simp only [h, if_true]
    exact Measure.measurePreserving_swap
  · simp only [h, Bool.false_eq_true, if_false]
    exact MeasurePreserving.id _

/-- The pattern of `ω` with respect to `A`. -/
def patOf (A : Set α) {n : ℕ} (ω : Fin n → α × α) : Fin n → Bool × Bool :=
  fun i => (decide ((ω i).1 ∈ A), decide ((ω i).2 ∈ A))

theorem b01_decide (A : Set α) (x : α) : b01 (decide (x ∈ A)) = A.indicator (fun _ => (1 : ℝ)) x := by
  by_cases h : x ∈ A <;> simp [b01, h]

theorem cnt_fst_swap (A : Set α) {n : ℕ} (σ : Fin n → Bool) (ω : Fin n → α × α) :
    cnt A (fun i => (swapMap σ ω i).1) = K1 (patOf A ω) σ := by
  unfold cnt K1 swapMap patOf
  refine Finset.sum_congr rfl fun i _ => ?_
  by_cases h : σ i <;> simp [h, b01_decide]

theorem cnt_snd_swap (A : Set α) {n : ℕ} (σ : Fin n → Bool) (ω : Fin n → α × α) :
    cnt A (fun i => (swapMap σ ω i).2) = K2 (patOf A ω) σ := by
  unfold cnt K2 swapMap patOf
  refine Finset.sum_congr rfl fun i _ => ?_
  by_cases h : σ i <;> simp [h, b01_decide]

/-- The pair-form of the event `E₂`. -/
def E2 (ν : Measure α) (A : ℕ → Set α) (n : ℕ) (η2 : ℝ) : Set (Fin n → α × α) :=
  {ω | ∃ k, 4 / 5 * (2 * (cnt (A k) (fun i => (ω i).1) / n) + η2)
      < cnt (A k) (fun i => (ω i).2) / n}

theorem measurableSet_E2 (ν : Measure α) {A : ℕ → Set α} (hA : ∀ k, MeasurableSet (A k)) (n : ℕ)
    (η2 : ℝ) : MeasurableSet (E2 ν A n η2) := by
  have h1 : Measurable fun (ω : Fin n → α × α) => fun i => (ω i).1 :=
    measurable_pi_iff.mpr fun i => measurable_fst.comp (measurable_pi_apply i)
  have h2 : Measurable fun (ω : Fin n → α × α) => fun i => (ω i).2 :=
    measurable_pi_iff.mpr fun i => measurable_snd.comp (measurable_pi_apply i)
  unfold E2
  simp only [Set.setOf_exists]
  refine MeasurableSet.iUnion fun k => ?_
  exact measurableSet_lt
    ((((measurable_cnt (hA k)).comp h1).div_const _).const_mul 2 |>.add_const _ |>.const_mul _)
    (((measurable_cnt (hA k)).comp h2).div_const _)

/-- The counting bound for a fixed sample `ω`. -/
theorem swap_card_le (ν : Measure α) (A : ℕ → Set α) (n : ℕ) (η2 : ℝ) (hη : 0 < η2)
    (hn : (0 : ℝ) < n) (S : ℝ)
    (hS : ∀ z z' : Fin n → α, ∃ 𝒯 : Finset (Fin n → Bool × Bool), (𝒯.card : ℝ) ≤ S ∧
      ∀ k, (fun i => (decide (z i ∈ A k), decide (z' i ∈ A k))) ∈ 𝒯)
    (ω : Fin n → α × α) :
    ((Finset.univ.filter fun σ : Fin n → Bool => swapMap σ ω ∈ E2 ν A n η2).card : ℝ)
      ≤ 2 ^ n * S * Real.exp (-(48 * n * η2 / 169)) := by
  obtain ⟨𝒯, h𝒯, hmem⟩ := hS (fun i => (ω i).1) (fun i => (ω i).2)
  have hsub : (Finset.univ.filter fun σ : Fin n → Bool => swapMap σ ω ∈ E2 ν A n η2) ⊆
      𝒯.biUnion fun t => Finset.univ.filter fun σ : Fin n → Bool =>
        (4 / 5) * (2 * K1 t σ + n * η2) < K2 t σ := by
    intro σ hσ
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, E2, Set.mem_setOf_eq] at hσ
    obtain ⟨k, hk⟩ := hσ
    rw [Finset.mem_biUnion]
    refine ⟨patOf (A k) ω, hmem k, ?_⟩
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    rw [cnt_fst_swap, cnt_snd_swap] at hk
    rw [lt_div_iff₀ hn] at hk
    have : 4 / 5 * (2 * (K1 (patOf (A k) ω) σ / n) + η2) * n
        = 4 / 5 * (2 * K1 (patOf (A k) ω) σ + n * η2) := by field_simp
    linarith
  calc ((Finset.univ.filter fun σ : Fin n → Bool => swapMap σ ω ∈ E2 ν A n η2).card : ℝ)
      ≤ (((𝒯.biUnion fun t => Finset.univ.filter fun σ : Fin n → Bool =>
          (4 / 5) * (2 * K1 t σ + n * η2) < K2 t σ).card : ℕ) : ℝ) := by
        exact_mod_cast Finset.card_le_card hsub
    _ ≤ ∑ t ∈ 𝒯, ((Finset.univ.filter fun σ : Fin n → Bool =>
          (4 / 5) * (2 * K1 t σ + n * η2) < K2 t σ).card : ℝ) := by
        exact_mod_cast Finset.card_biUnion_le
    _ ≤ ∑ _t ∈ 𝒯, (2 ^ n * Real.exp (-(48 * n * η2 / 169))) :=
        Finset.sum_le_sum fun t _ => swap_count t η2 hη
    _ = 𝒯.card * (2 ^ n * Real.exp (-(48 * n * η2 / 169))) := by
        rw [Finset.sum_const, nsmul_eq_mul]
    _ ≤ S * (2 ^ n * Real.exp (-(48 * n * η2 / 169))) := by gcongr
    _ = _ := by ring

/-- Step 2: `P(E₂) ≤ S̄ exp(-48 n η² / 169)`, on the pair space. -/
theorem swap_step (ν : Measure α) [IsProbabilityMeasure ν] (A : ℕ → Set α)
    (hA : ∀ k, MeasurableSet (A k)) (n : ℕ) (η2 : ℝ) (hη : 0 < η2) (hn : (0 : ℝ) < n) (S : ℝ)
    (hS : ∀ z z' : Fin n → α, ∃ 𝒯 : Finset (Fin n → Bool × Bool), (𝒯.card : ℝ) ≤ S ∧
      ∀ k, (fun i => (decide (z i ∈ A k), decide (z' i ∈ A k))) ∈ 𝒯) :
    (Measure.pi fun _ : Fin n => ν.prod ν) (E2 ν A n η2)
      ≤ ENNReal.ofReal (S * Real.exp (-(48 * n * η2 / 169))) := by
  set Q : Measure (Fin n → α × α) := Measure.pi fun _ : Fin n => ν.prod ν with hQ
  set E := E2 ν A n η2 with hE
  have hEm : MeasurableSet E := measurableSet_E2 ν hA n η2
  have hpre : ∀ σ : Fin n → Bool, Q (swapMap σ ⁻¹' E) = Q E := fun σ =>
    (measurePreserving_swapMap ν σ).measure_preimage hEm.nullMeasurableSet
  have hmeas : ∀ σ : Fin n → Bool, MeasurableSet (swapMap σ ⁻¹' E) := fun σ =>
    (measurePreserving_swapMap ν σ).measurable hEm
  set g : (Fin n → α × α) → ℝ≥0∞ := fun ω =>
    ((Finset.univ.filter fun σ : Fin n → Bool => swapMap σ ω ∈ E).card : ℝ≥0∞) with hg
  have hgsum : ∀ ω, g ω = ∑ σ : Fin n → Bool, (swapMap σ ⁻¹' E).indicator (fun _ => (1 : ℝ≥0∞)) ω := by
    intro ω
    simp only [hg]
    rw [Finset.card_filter]; push_cast
    refine Finset.sum_congr rfl fun σ _ => ?_
    by_cases h : swapMap σ ω ∈ E <;> simp [h, Set.indicator]
  have hint : ∫⁻ ω, g ω ∂Q = ∑ σ : Fin n → Bool, Q (swapMap σ ⁻¹' E) := by
    simp_rw [hgsum]
    rw [lintegral_finset_sum _ fun σ _ => measurable_const.indicator (hmeas σ)]
    refine Finset.sum_congr rfl fun σ _ => ?_
    rw [lintegral_indicator_const (hmeas σ), one_mul]
  have hconst : ∑ σ : Fin n → Bool, Q (swapMap σ ⁻¹' E) = (2 : ℝ≥0∞) ^ n * Q E := by
    simp_rw [hpre]
    rw [Finset.sum_const, Finset.card_univ, Fintype.card_fun, Fintype.card_bool, Fintype.card_fin,
      nsmul_eq_mul]
    push_cast; rfl
  have hbound : ∫⁻ ω, g ω ∂Q ≤ ENNReal.ofReal (2 ^ n * S * Real.exp (-(48 * n * η2 / 169))) := by
    calc ∫⁻ ω, g ω ∂Q ≤ ∫⁻ _ω, ENNReal.ofReal (2 ^ n * S * Real.exp (-(48 * n * η2 / 169))) ∂Q := by
          refine lintegral_mono fun ω => ?_
          simp only [hg]
          rw [← ENNReal.ofReal_natCast]
          exact ENNReal.ofReal_le_ofReal (swap_card_le ν A n η2 hη hn S hS ω)
      _ = _ := by simp
  rw [hint, hconst] at hbound
  have h2n : (2 : ℝ≥0∞) ^ n ≠ 0 := by positivity
  have h2n' : (2 : ℝ≥0∞) ^ n ≠ ⊤ := ENNReal.pow_ne_top (by norm_num)
  have : (2 : ℝ≥0∞) ^ n * Q E ≤ (2 : ℝ≥0∞) ^ n * ENNReal.ofReal (S * Real.exp (-(48 * n * η2 / 169))) := by
    refine hbound.trans (le_of_eq ?_)
    have : ENNReal.ofReal (2 ^ n * S * Real.exp (-(48 * n * η2 / 169)))
        = ENNReal.ofReal (2 ^ n) * ENNReal.ofReal (S * Real.exp (-(48 * n * η2 / 169))) := by
      rw [← ENNReal.ofReal_mul (by positivity), mul_assoc]
    rw [this]
    congr 1
    rw [ENNReal.ofReal_pow (by norm_num)]; simp
  exact (ENNReal.mul_le_mul_iff_right h2n h2n').mp this |>.trans le_rfl

/-- **Proposition R** (T.md §T.3): the multiplicative VC inequality for a countable family whose
traces on `2n` points are covered by at most `S` patterns. -/
theorem propR (ν : Measure α) [IsProbabilityMeasure ν] (A : ℕ → Set α)
    (hA : ∀ k, MeasurableSet (A k)) (n : ℕ) (η2 : ℝ) (hη : 0 < η2) (h25 : 25 ≤ n * η2) (S : ℝ) (hS0 : 0 ≤ S)
    (hS : ∀ z z' : Fin n → α, ∃ 𝒯 : Finset (Fin n → Bool × Bool), (𝒯.card : ℝ) ≤ S ∧
      ∀ k, (fun i => (decide (z i ∈ A k), decide (z' i ∈ A k))) ∈ 𝒯) :
    (Measure.pi fun _ : Fin n => ν)
        {X : Fin n → α | ∃ k, 2 * (cnt (A k) X / n) + η2 < ν.real (A k)}
      ≤ ENNReal.ofReal (2 * S * Real.exp (-(n * η2 / 4))) := by
  have hn : (0 : ℝ) < n := by
    rcases (Nat.cast_nonneg n : (0 : ℝ) ≤ n).eq_or_lt with h | h
    · rw [← h] at h25; linarith
    · exact h
  refine (ghost_step ν A hA n η2 hη h25).trans ?_
  have hmp := measurePreserving_arrowProdEquivProdArrow α α (Fin n)
    (fun _ => ν) (fun _ => ν)
  have h1 : ((Measure.pi fun _ : Fin n => ν).prod (Measure.pi fun _ : Fin n => ν))
      {p : (Fin n → α) × (Fin n → α) |
        ∃ k, 4 / 5 * (2 * (cnt (A k) p.1 / n) + η2) < cnt (A k) p.2 / n}
      = (Measure.pi fun _ : Fin n => ν.prod ν) (E2 ν A n η2) := by
    rw [← hmp.measure_preimage_equiv]
    rfl
  rw [h1]
  have h2 := swap_step ν A hA n η2 hη hn S hS
  have h3 : ENNReal.ofReal (S * Real.exp (-(48 * n * η2 / 169)))
      ≤ ENNReal.ofReal (S * Real.exp (-(n * η2 / 4))) := by
    refine ENNReal.ofReal_le_ofReal (mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr ?_) hS0)
    have : 0 ≤ (n : ℝ) * η2 := by positivity
    linarith
  calc 2 * (Measure.pi fun _ : Fin n => ν.prod ν) (E2 ν A n η2)
      ≤ 2 * ENNReal.ofReal (S * Real.exp (-(n * η2 / 4))) := by gcongr; exact h2.trans h3
    _ = _ := by
      rw [← ENNReal.ofReal_ofNat 2, ← ENNReal.ofReal_mul (by norm_num), mul_assoc]

end SmcBvs.Transfer
