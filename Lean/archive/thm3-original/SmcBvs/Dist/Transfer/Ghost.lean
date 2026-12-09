import Mathlib

/-!
# Lemma T, ghost-sample part (T.md (T1) Cantelli and Proposition R, Step 1)
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory

namespace SmcBvs.Transfer

/-- (T1) Cantelli's inequality. -/
theorem cantelli {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ]
    (Y : Ω → ℝ) (hYm : Measurable Y) (hY : MemLp Y 2 μ) {t : ℝ} (ht : 0 < t) :
    μ.real {ω | Y ω ≤ μ[Y] - t} ≤ Var[Y; μ] / (Var[Y; μ] + t ^ 2) := by
  set m : ℝ := μ[Y] with hm
  set V : ℝ := Var[Y; μ] with hV
  have hV0 : 0 ≤ V := variance_nonneg _ _
  set lam : ℝ := V / t with hlam
  have hlam0 : 0 ≤ lam := by positivity
  have hpos : 0 < (t + lam) ^ 2 := by positivity
  have hYi : Integrable Y μ := hY.integrable one_le_two
  have hsqi : Integrable (fun ω => (Y ω - m) ^ 2) μ := by
    have := hY.sub (memLp_const m)
    simpa using this.integrable_sq
  have hVint : ∫ ω, (Y ω - m) ^ 2 ∂μ = V := (variance_eq_integral hY.aemeasurable).symm
  have hmean : ∫ ω, (Y ω - m) ∂μ = 0 := by
    rw [integral_sub hYi (integrable_const m)]
    simp [hm]
  have hlin : Integrable (fun ω => 2 * lam * (Y ω - m)) μ :=
    (hYi.sub (integrable_const m)).const_mul (2 * lam)
  have hA1 : Integrable (fun ω => (Y ω - m) ^ 2 - 2 * lam * (Y ω - m)) μ := hsqi.sub hlin
  have h1 : ∀ ω, (m - Y ω + lam) ^ 2 = (Y ω - m) ^ 2 - 2 * lam * (Y ω - m) + lam ^ 2 := by
    intro ω; ring
  have hint : Integrable (fun ω => (m - Y ω + lam) ^ 2) μ := by
    simp_rw [h1]; exact hA1.add (integrable_const _)
  have hval : ∫ ω, (m - Y ω + lam) ^ 2 ∂μ = V + lam ^ 2 := by
    simp_rw [h1]
    rw [integral_add hA1 (integrable_const _), integral_sub hsqi hlin,
      integral_const_mul, hmean, hVint]
    simp
  have hS : MeasurableSet {ω | Y ω ≤ m - t} := measurableSet_le hYm measurable_const
  have hle : μ.real {ω | Y ω ≤ m - t} * (t + lam) ^ 2 ≤ V + lam ^ 2 := by
    rw [← hval]
    have : μ.real {ω | Y ω ≤ m - t} * (t + lam) ^ 2
        = ∫ ω, Set.indicator {ω | Y ω ≤ m - t} (fun _ => (t + lam) ^ 2) ω ∂μ := by
      rw [integral_indicator_const _ hS, smul_eq_mul]
    rw [this]
    refine integral_mono ((integrable_const _).indicator hS) hint fun ω => ?_
    by_cases hω : Y ω ≤ m - t
    · rw [Set.indicator_of_mem (show ω ∈ {ω | Y ω ≤ m - t} from hω)]
      have : t + lam ≤ m - Y ω + lam := by linarith
      exact pow_le_pow_left₀ (by positivity) this 2
    · rw [Set.indicator_of_notMem (show ω ∉ {ω | Y ω ≤ m - t} from hω)]
      positivity
  have hfin : (V + lam ^ 2) / (t + lam) ^ 2 = V / (V + t ^ 2) := by
    rw [hlam]
    have ht0 : t ≠ 0 := ht.ne'
    have : V + t ^ 2 ≠ 0 := by positivity
    field_simp
    ring
  calc μ.real {ω | Y ω ≤ m - t} ≤ (V + lam ^ 2) / (t + lam) ^ 2 := by
        rw [le_div_iff₀ hpos]; exact hle
    _ = V / (V + t ^ 2) := hfin

variable {α : Type*} [MeasurableSpace α]

/-- The number of sample points in `A`. -/
def cnt (A : Set α) {n : ℕ} (X : Fin n → α) : ℝ := ∑ i, A.indicator (fun _ => (1 : ℝ)) (X i)

theorem cnt_nonneg (A : Set α) {n : ℕ} (X : Fin n → α) : 0 ≤ cnt A X :=
  Finset.sum_nonneg fun i _ => Set.indicator_nonneg (fun _ _ => zero_le_one) _

theorem cnt_le (A : Set α) {n : ℕ} (X : Fin n → α) : cnt A X ≤ n := by
  unfold cnt
  calc ∑ i, A.indicator (fun _ => (1 : ℝ)) (X i) ≤ ∑ _i : Fin n, (1 : ℝ) :=
        Finset.sum_le_sum fun i _ => Set.indicator_le_self' (fun _ _ => zero_le_one) _
    _ = n := by simp

theorem measurable_cnt {A : Set α} (hA : MeasurableSet A) {n : ℕ} :
    Measurable (cnt A : (Fin n → α) → ℝ) := by
  unfold cnt
  refine Finset.measurable_sum _ fun i _ => ?_
  exact (measurable_const.indicator hA).comp (measurable_pi_apply i)

theorem pi_integral_eval (ν : Measure α) [IsProbabilityMeasure ν] {n : ℕ} (f : α → ℝ)
    (hf : Measurable f) (i : Fin n) :
    ∫ X, f (X i) ∂(Measure.pi fun _ : Fin n => ν) = ∫ x, f x ∂ν := by
  have h := measurePreserving_eval (fun _ : Fin n => ν) i
  calc ∫ X, f (X i) ∂(Measure.pi fun _ : Fin n => ν)
      = ∫ x, f x ∂((Measure.pi fun _ : Fin n => ν).map (fun X => X i)) :=
        (integral_map (measurable_pi_apply i).aemeasurable hf.aestronglyMeasurable).symm
    _ = ∫ x, f x ∂ν := by rw [h.map_eq]

theorem integral_cnt (ν : Measure α) [IsProbabilityMeasure ν] {A : Set α} (hA : MeasurableSet A)
    (n : ℕ) : ∫ X, cnt A X ∂(Measure.pi fun _ : Fin n => ν) = n * ν.real A := by
  unfold cnt
  have hi : ∀ i : Fin n, Integrable (fun X : Fin n → α => A.indicator (fun _ => (1 : ℝ)) (X i))
      (Measure.pi fun _ : Fin n => ν) := by
    intro i
    refine Integrable.of_bound ((measurable_const.indicator hA).comp
      (measurable_pi_apply i)).aestronglyMeasurable 1 (Filter.Eventually.of_forall fun X => ?_)
    by_cases h : X i ∈ A <;> simp [h]
  rw [integral_finsetSum _ fun i _ => hi i]
  have : ∀ i : Fin n, ∫ X, A.indicator (fun _ => (1 : ℝ)) (X i) ∂(Measure.pi fun _ : Fin n => ν)
      = ν.real A := by
    intro i
    rw [pi_integral_eval ν (A.indicator fun _ => (1 : ℝ)) (measurable_const.indicator hA) i,
      integral_indicator_const _ hA, smul_eq_mul, mul_one]
  simp [this]

theorem variance_cnt_le (ν : Measure α) [IsProbabilityMeasure ν] {A : Set α} (hA : MeasurableSet A)
    (n : ℕ) : Var[(cnt A : (Fin n → α) → ℝ); Measure.pi fun _ : Fin n => ν] ≤ n * ν.real A := by
  have hmem : ∀ i : Fin n, MemLp (A.indicator fun _ => (1 : ℝ)) 2 ν := by
    intro i
    refine MemLp.of_bound (measurable_const.indicator hA).aestronglyMeasurable 1
      (Filter.Eventually.of_forall fun x => ?_)
    by_cases h : x ∈ A <;> simp [h]
  have h1 := variance_sum_pi (μ := fun _ : Fin n => ν)
    (X := fun _ => A.indicator fun _ => (1 : ℝ)) hmem
  have hc : (cnt A : (Fin n → α) → ℝ) =
      ∑ i : Fin n, fun ω : Fin n → α => (A.indicator fun _ => (1 : ℝ)) (ω i) := by
    funext X
    simp [cnt, Finset.sum_apply]
  rw [hc, h1]
  have h2 : Var[A.indicator fun _ => (1 : ℝ); ν] ≤ ν.real A := by
    refine (variance_le_expectation_sq (measurable_const.indicator hA).aestronglyMeasurable).trans ?_
    have : (A.indicator fun _ => (1 : ℝ)) ^ 2 = A.indicator fun _ => (1 : ℝ) := by
      funext x; by_cases h : x ∈ A <;> simp [h]
    rw [this, integral_indicator_const _ hA, smul_eq_mul, mul_one]
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  gcongr

/-- Lower tail of a binomial count (T.md Prop. R, Step 1, via Cantelli). -/
theorem binom_lower (ν : Measure α) [IsProbabilityMeasure ν] {A : Set α} (hA : MeasurableSet A)
    (n : ℕ) (h25 : 25 ≤ n * ν.real A) :
    (Measure.pi fun _ : Fin n => ν).real {X | cnt A X < 4 / 5 * (n * ν.real A)} ≤ 1 / 2 := by
  set μ : Measure (Fin n → α) := Measure.pi fun _ : Fin n => ν with hμ
  set q : ℝ := n * ν.real A with hq
  have hq0 : 0 < q := by linarith
  have hYm : Measurable (cnt A : (Fin n → α) → ℝ) := measurable_cnt hA
  have hmem : MemLp (cnt A : (Fin n → α) → ℝ) 2 μ :=
    MemLp.of_bound hYm.aestronglyMeasurable n (Filter.Eventually.of_forall fun X => by
      rw [Real.norm_of_nonneg (cnt_nonneg A X)]; exact cnt_le A X)
  have hc := cantelli μ (cnt A) hYm hmem (t := q / 5) (by positivity)
  rw [integral_cnt ν hA n] at hc
  have hsub : {X : Fin n → α | cnt A X < 4 / 5 * q} ⊆ {X : Fin n → α | cnt A X ≤ (n * ν.real A) - q / 5} := by
    intro X hX
    simp only [Set.mem_setOf_eq] at hX ⊢
    rw [← hq]; linarith
  refine (measureReal_mono hsub).trans (hc.trans ?_)
  set V := Var[(cnt A : (Fin n → α) → ℝ); μ] with hV
  have hV0 : 0 ≤ V := variance_nonneg _ _
  have hVq : V ≤ q := variance_cnt_le ν hA n
  have : V / (V + (q / 5) ^ 2) ≤ q / (q + (q / 5) ^ 2) := by
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith [sq_nonneg (q / 5)]
  refine this.trans ?_
  rw [div_le_iff₀ (by positivity)]
  nlinarith

end SmcBvs.Transfer
