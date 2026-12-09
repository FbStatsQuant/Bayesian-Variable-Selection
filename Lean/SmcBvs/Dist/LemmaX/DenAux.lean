import SmcBvs.Dist.LemmaX.ContrastMarg
import SmcBvs.Dist.LemmaX.Constants

/-!
# Lemma X, `lemDenRho`: the analytic core (window `v ∈ [1, 1 + n^{-1/2}]`)

`c_m(b) (2b + Q)^{−ν} / f₀ ≥ c_IG n^{−1/2} exp(−Λ″)` for `Q ≤ E′ + B` ([P1] `lem:den` proof, `ρ′` version):
`c_m(b)(2b + x)^{−ν} = ∫_{v>0} IG(a,b)(v) (2πv)^{−N/2} e^{−x/(2v)} dv`, restricted to the window
`v ∈ [1, 1 + 1/√n] ⊂ [1,2]` where `IG ≥ c_IG` and
`v^{−N/2} e^{−(E′+B)/(2v)} ≥ e^{−E′/2} e^{−Λ″}` (`log v ≤ v − 1`, `1/v ≥ 2 − v`).
-/

set_option linter.unusedSectionVars false

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory Matrix

namespace SmcBvs.LX

/-- the `v`-integral of `IG(a,b)(v) · (2πv)^{−N/2} e^{−x/(2v)}`. -/
theorem lintegral_ig_gauss (N : ℕ) {a b x : ℝ} (ha : 0 < a) (hb : 0 < b) (hx : 0 ≤ x) :
    ∫⁻ v in Set.Ioi (0 : ℝ), ENNReal.ofReal (igDens a b v *
        ((2 * Real.pi * v) ^ (-(N : ℝ) / 2) * Real.exp (-x / (2 * v))))
      = ENNReal.ofReal ((2 * b) ^ a * Real.Gamma (a + (N : ℝ) / 2) /
          (Real.pi ^ ((N : ℝ) / 2) * Real.Gamma a) * (2 * b + x) ^ (-(a + (N : ℝ) / 2))) := by
  set β : ℝ := b + x / 2 with hβ
  have hβpos : 0 < β := by rw [hβ]; positivity
  set ν : ℝ := a + (N : ℝ) / 2 with hν
  have hνpos : 0 < ν := by rw [hν]; positivity
  set C1 : ℝ := b ^ a / Real.Gamma a * (2 * Real.pi) ^ (-(N : ℝ) / 2)
    * Real.Gamma ν * β ^ (-ν) with hC1
  have hC1pos : 0 ≤ C1 := by
    have := Real.Gamma_pos_of_pos ha
    have := Real.Gamma_pos_of_pos hνpos
    rw [hC1]; positivity
  have hmc : C1 = (2 * b) ^ a * Real.Gamma (a + (N : ℝ) / 2) /
          (Real.pi ^ ((N : ℝ) / 2) * Real.Gamma a) * (2 * b + x) ^ (-(a + (N : ℝ) / 2)) := by
    have := m_const (a := a) (b0 := b) (nn := (N : ℝ)) (Q := x) (dd := 1) hb hx
    rw [Real.one_rpow, mul_one, mul_one] at this
    rw [hC1, hβ, hν]
    exact this
  have hpt : ∀ v ∈ Set.Ioi (0 : ℝ), ENNReal.ofReal (igDens a b v *
        ((2 * Real.pi * v) ^ (-(N : ℝ) / 2) * Real.exp (-x / (2 * v))))
      = ENNReal.ofReal C1 * ENNReal.ofReal (igDens ν β v) := by
    intro v hv
    have hv : 0 < v := hv
    rw [← ENNReal.ofReal_mul hC1pos]
    congr 1
    have hig : igDens a b v = b ^ a / Real.Gamma a * v ^ (-a - 1) * Real.exp (-b / v) := by
      simp only [igDens, hv, ↓reduceIte]
    have hig2 : igDens ν β v = β ^ ν / Real.Gamma ν * v ^ (-ν - 1) * Real.exp (-β / v) := by
      simp only [igDens, hv, ↓reduceIte]
    have hΓ : Real.Gamma ν ≠ 0 := (Real.Gamma_pos_of_pos hνpos).ne'
    have hbb : β ^ (-ν) * β ^ ν = 1 := by
      rw [← Real.rpow_add hβpos]; simp
    have hv1 : v ^ (-a - 1) * v ^ (-(N : ℝ) / 2) = v ^ (-ν - 1) := by
      rw [← Real.rpow_add hv]; congr 1; rw [hν]; ring
    have hexp : Real.exp (-b / v) * Real.exp (-x / (2 * v)) = Real.exp (-β / v) := by
      rw [← Real.exp_add]; congr 1; rw [hβ]; field_simp; ring
    rw [hig, hig2, Real.mul_rpow (by positivity) hv.le]
    calc b ^ a / Real.Gamma a * v ^ (-a - 1) * Real.exp (-b / v) *
          ((2 * Real.pi) ^ (-(N : ℝ) / 2) * v ^ (-(N : ℝ) / 2) * Real.exp (-x / (2 * v)))
        = (b ^ a / Real.Gamma a * (2 * Real.pi) ^ (-(N : ℝ) / 2))
            * (v ^ (-a - 1) * v ^ (-(N : ℝ) / 2))
            * (Real.exp (-b / v) * Real.exp (-x / (2 * v))) := by ring
      _ = (b ^ a / Real.Gamma a * (2 * Real.pi) ^ (-(N : ℝ) / 2))
            * v ^ (-ν - 1) * Real.exp (-β / v) := by rw [hv1, hexp]
      _ = _ := by
        rw [hC1]
        calc _ = (b ^ a / Real.Gamma a * (2 * Real.pi) ^ (-(N : ℝ) / 2))
              * (Real.Gamma ν / Real.Gamma ν) * (β ^ (-ν) * β ^ ν)
              * v ^ (-ν - 1) * Real.exp (-β / v) := by
                rw [div_self hΓ, hbb]; ring
          _ = _ := by ring
  rw [setLIntegral_congr_fun measurableSet_Ioi hpt, lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  have := igMeasure_Ioi hνpos hβpos
  unfold igMeasure at this
  rw [withDensity_apply _ measurableSet_Ioi] at this
  rw [this, mul_one, hmc]

end SmcBvs.LX
