import SmcBvs.Probability.Gaussian

/-!
# Lemma X: Lebesgue density of `stdGaussPi N`

`stdGaussPi N = volume.withDensity (e ↦ ofReal (∏ i, φ(e i)))` (used in `lemNum`: the density `f₀` cancels).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Matrix

namespace SmcBvs.LX

theorem stdGaussPi_eq_withDensity (N : ℕ) :
    stdGaussPi N = (volume : Measure (Fin N → ℝ)).withDensity
      (fun e => ENNReal.ofReal (∏ i, gaussianPDFReal 0 1 (e i))) := by
  unfold stdGaussPi
  refine Measure.pi_eq fun s hs => ?_
  rw [withDensity_apply _ (MeasurableSet.univ_pi hs)]
  rw [← lintegral_indicator (MeasurableSet.univ_pi hs)]
  have hind : ∀ x : Fin N → ℝ, (Set.pi Set.univ s).indicator
      (fun e => ENNReal.ofReal (∏ i, gaussianPDFReal 0 1 (e i))) x
      = ENNReal.ofReal (∏ i, (s i).indicator (gaussianPDFReal 0 1) (x i)) := by
    intro x
    by_cases hx : x ∈ Set.pi Set.univ s
    · rw [Set.indicator_of_mem hx]
      congr 1
      refine Finset.prod_congr rfl fun i _ => ?_
      rw [Set.indicator_of_mem (hx i (Set.mem_univ i))]
    · rw [Set.indicator_of_notMem hx]
      simp only [Set.mem_pi, Set.mem_univ, true_implies, not_forall] at hx
      obtain ⟨i, hi⟩ := hx
      rw [Finset.prod_eq_zero (Finset.mem_univ i) (Set.indicator_of_notMem hi _)]
      simp
  simp_rw [hind]
  have hint : ∀ i, Integrable ((s i).indicator (gaussianPDFReal 0 1)) volume := fun i =>
    (integrable_gaussianPDFReal 0 1).indicator (hs i)
  have hint2 : Integrable (fun x : Fin N → ℝ => ∏ i, (s i).indicator (gaussianPDFReal 0 1) (x i))
      volume := Integrable.fintype_prod (f := fun i => (s i).indicator (gaussianPDFReal 0 1))
        (μ := fun _ => (volume : Measure ℝ)) hint
  have hnn : ∀ x : Fin N → ℝ, 0 ≤ ∏ i, (s i).indicator (gaussianPDFReal 0 1) (x i) := fun x =>
    Finset.prod_nonneg fun i _ => Set.indicator_nonneg (fun y _ => gaussianPDFReal_nonneg 0 1 y) _
  rw [← ofReal_integral_eq_lintegral_ofReal hint2 (ae_of_all _ hnn)]
  rw [show (volume : Measure (Fin N → ℝ)) = Measure.pi (fun _ => (volume : Measure ℝ)) from rfl,
    integral_fintype_prod_eq_prod (μ := fun _ => (volume : Measure ℝ))
      (fun i => (s i).indicator (gaussianPDFReal 0 1))]
  rw [ENNReal.ofReal_prod_of_nonneg (fun i _ => integral_nonneg fun y =>
    Set.indicator_nonneg (fun y _ => gaussianPDFReal_nonneg 0 1 y) _)]
  refine Finset.prod_congr rfl fun i _ => ?_
  rw [integral_indicator (hs i), gaussianReal_apply_eq_integral 0 one_ne_zero (s i)]

theorem prod_gaussPDF (N : ℕ) (e : Fin N → ℝ) :
    ∏ i, gaussianPDFReal 0 1 (e i) =
      (2 * Real.pi) ^ (-(N : ℝ) / 2) * Real.exp (-(e ⬝ᵥ e) / 2) := by
  have h1 : ∀ i, gaussianPDFReal 0 1 (e i) =
      (Real.sqrt (2 * Real.pi))⁻¹ * Real.exp (-(e i * e i) / 2) := by
    intro i
    rw [gaussianPDFReal_def]
    simp only [NNReal.coe_one, mul_one, sub_zero]
    congr 2
    ring
  simp_rw [h1]
  rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, Fintype.card_fin]
  congr 1
  · have : (Real.sqrt (2 * Real.pi))⁻¹ = (2 * Real.pi) ^ (-(1 / 2 : ℝ)) := by
      rw [Real.sqrt_eq_rpow, Real.rpow_neg (by positivity)]
    rw [this, ← Real.rpow_natCast, ← Real.rpow_mul (by positivity)]
    congr 1; ring
  · rw [← Real.exp_sum]
    congr 1
    unfold dotProduct
    rw [← Finset.sum_div, ← Finset.sum_neg_distrib]

/-- Density form of `stdGaussPi`: `∫ h dγ_N = ∫ φ_N · h`. -/
theorem lintegral_stdGaussPi (N : ℕ) (h : (Fin N → ℝ) → ℝ≥0∞) (hh : Measurable h) :
    ∫⁻ e, h e ∂(stdGaussPi N) =
      ∫⁻ e, ENNReal.ofReal ((2 * Real.pi) ^ (-(N : ℝ) / 2) * Real.exp (-(e ⬝ᵥ e) / 2)) * h e := by
  rw [stdGaussPi_eq_withDensity, lintegral_withDensity_eq_lintegral_mul₀]
  · simp_rw [Pi.mul_apply, prod_gaussPDF]
  · refine Measurable.aemeasurable (Measurable.ennreal_ofReal ?_)
    exact Finset.measurable_prod _ fun i _ => (measurable_gaussianPDFReal 0 1).comp (measurable_pi_apply i)
  · exact hh.aemeasurable

end SmcBvs.LX
