import SmcBvs.Dist.LemmaX.Defs

/-!
# DIST-1, step 2: two noise facts

* `noise_mean_tail`: `P(ε̄² > 2t/n) ≤ 2e^{-t}` for `ε ∼ N(0, I_n)` (the event `𝓘_t` of DIST12.md §D.1);
* `const_y_null`: for each fixed design, `y = Xβ + ε` is a.s. non-constant (Lemma D-3.1(b); needs `n ≥ 2`).
-/

noncomputable section
open scoped BigOperators ENNReal NNReal
open MeasureTheory ProbabilityTheory Matrix

namespace SmcBvs
namespace D1

lemma meas_dot {N : ℕ} (a : Fin N → ℝ) : Measurable fun z : Fin N → ℝ => a ⬝ᵥ z := by
  unfold dotProduct
  exact Finset.measurable_sum _ fun i _ => (measurable_const.mul (measurable_pi_apply i))

/-- `P(ε̄² > 2t/n) ≤ 2 e^{-t}` for `ε ∼ N(0, I_n)`. -/
theorem noise_mean_tail {n : ℕ} (hn : 1 ≤ n) {t : ℝ} (ht : 0 ≤ t) :
    stdGaussPi n {ε | 2 * t / n < smean ε ^ 2} ≤ ENNReal.ofReal (2 * Real.exp (-t)) := by
  have hnR : (0 : ℝ) < n := by exact_mod_cast hn
  set a : Fin n → ℝ := fun _ => 1 with ha
  have haa : a ⬝ᵥ a = n := by simp [ha, dotProduct]
  have hmap := stdGaussPi_map_dotProduct a
  have hv : (NNReal.mk (a ⬝ᵥ a) (dotProduct_self_nonneg' a)) = NNReal.mk ((Real.sqrt n) ^ 2) (sq_nonneg _) := by
    apply Subtype.ext
    show a ⬝ᵥ a = Real.sqrt n ^ 2
    rw [haa, Real.sq_sqrt hnR.le]
  rw [hv] at hmap
  have hB : MeasurableSet {x : ℝ | Real.sqrt n * Real.sqrt (2 * t) < |x|} :=
    measurableSet_lt measurable_const measurable_id.abs
  have hsub : {ε : Fin n → ℝ | 2 * t / n < smean ε ^ 2} ⊆
      (fun z : Fin n → ℝ => a ⬝ᵥ z) ⁻¹' {x : ℝ | Real.sqrt n * Real.sqrt (2 * t) < |x|} := by
    intro ε hε
    simp only [Set.mem_ofPred_eq, Set.mem_preimage] at hε ⊢
    have hs : a ⬝ᵥ ε = ∑ i, ε i := by simp [ha, dotProduct]
    rw [hs]
    unfold smean at hε
    -- hε : 2t/n < ((∑ ε)/n)^2
    set T := ∑ i, ε i with hT
    have h1 : 2 * t / n < (T / n) ^ 2 := hε
    have h2 : (Real.sqrt n * Real.sqrt (2 * t)) ^ 2 < T ^ 2 := by
      have : (Real.sqrt n * Real.sqrt (2 * t)) ^ 2 = n * (2 * t) := by
        rw [mul_pow, Real.sq_sqrt hnR.le, Real.sq_sqrt (by linarith)]
      rw [this]
      have h3 : 2 * t / n * n ^ 2 < (T / n) ^ 2 * n ^ 2 := by gcongr
      have e1 : 2 * t / n * n ^ 2 = n * (2 * t) := by field_simp
      have e2 : (T / n) ^ 2 * n ^ 2 = T ^ 2 := by field_simp
      linarith
    exact lt_of_pow_lt_pow_left₀ 2 (abs_nonneg _) (by simpa [sq_abs] using h2)
  calc stdGaussPi n {ε | 2 * t / n < smean ε ^ 2}
      ≤ stdGaussPi n ((fun z : Fin n → ℝ => a ⬝ᵥ z) ⁻¹' {x : ℝ | Real.sqrt n * Real.sqrt (2 * t) < |x|}) :=
        measure_mono hsub
    _ ≤ ((stdGaussPi n).map (fun z : Fin n → ℝ => a ⬝ᵥ z)) {x : ℝ | Real.sqrt n * Real.sqrt (2 * t) < |x|} :=
        Measure.le_map_apply (meas_dot a).aemeasurable _
    _ = gaussianReal 0 (NNReal.mk ((Real.sqrt n) ^ 2) (sq_nonneg _))
          {x : ℝ | Real.sqrt n * Real.sqrt (2 * t) < |x|} := by rw [hmap]
    _ ≤ ENNReal.ofReal (2 * Real.exp (-t)) :=
        gaussianReal_abs_gt_le_sigma_of_nonneg (Real.sqrt_nonneg _) ht

/-- A constant response is a null event for each fixed design (`n ≥ 2`): Lemma D-3.1(b). -/
theorem const_y_null {n p : ℕ} (hn : 2 ≤ n) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) :
    stdGaussPi n {ε | IsConstVec (yraw (noiseData X β ε))} = 0 := by
  set i0 : Fin n := ⟨0, by omega⟩
  set i1 : Fin n := ⟨1, by omega⟩
  have hne : i0 ≠ i1 := by simp [i0, i1, Fin.ext_iff]
  set w : Fin n → ℝ := fun i => (if i = i0 then 1 else 0) - (if i = i1 then 1 else 0) with hw
  set c : ℝ := (∑ j, X i1 j * β j) - ∑ j, X i0 j * β j with hc
  have hww : w ⬝ᵥ w = 2 := by
    have : w ⬝ᵥ w = ∑ i, w i * w i := rfl
    rw [this]
    have e : ∀ i, w i * w i = (if i = i0 then 1 else 0) + (if i = i1 then 1 else 0) := by
      intro i
      by_cases h0 : i = i0
      · have h1 : i ≠ i1 := fun h => hne (h0.symm.trans h)
        simp [hw, h0, hne]
      · by_cases h1 : i = i1
        · simp [hw, h1, hne.symm]
        · simp [hw, h0, h1]
    simp only [e, Finset.sum_add_distrib, Finset.sum_ite_eq', Finset.mem_univ, ite_true]
    norm_num
  have hsub : {ε : Fin n → ℝ | IsConstVec (yraw (noiseData X β ε))} ⊆
      (fun z : Fin n → ℝ => w ⬝ᵥ z) ⁻¹' {c} := by
    intro ε hε
    simp only [Set.mem_ofPred_eq, Set.mem_preimage, Set.mem_singleton_iff] at hε ⊢
    have h := hε i0 i1
    simp only [yraw, noiseData] at h
    have hs : w ⬝ᵥ ε = ε i0 - ε i1 := by
      have : w ⬝ᵥ ε = ∑ i, w i * ε i := rfl
      rw [this]
      simp only [hw, sub_mul, Finset.sum_sub_distrib, ite_mul, one_mul, zero_mul,
        Finset.sum_ite_eq', Finset.mem_univ, ite_true]
    rw [hs, hc]
    linarith
  have hmap := stdGaussPi_map_dotProduct w
  have hv : (NNReal.mk (w ⬝ᵥ w) (dotProduct_self_nonneg' w)) ≠ 0 := by
    intro h
    have : w ⬝ᵥ w = 0 := by simpa using congrArg NNReal.toReal h
    rw [hww] at this; norm_num at this
  refine le_antisymm ?_ bot_le
  calc stdGaussPi n {ε | IsConstVec (yraw (noiseData X β ε))}
      ≤ stdGaussPi n ((fun z : Fin n → ℝ => w ⬝ᵥ z) ⁻¹' {c}) := measure_mono hsub
    _ ≤ ((stdGaussPi n).map (fun z : Fin n → ℝ => w ⬝ᵥ z)) {c} :=
        Measure.le_map_apply (meas_dot w).aemeasurable _
    _ = 0 := by
        rw [hmap]
        exact gaussianReal_absolutelyContinuous 0 hv (by simp)

end D1
end SmcBvs
