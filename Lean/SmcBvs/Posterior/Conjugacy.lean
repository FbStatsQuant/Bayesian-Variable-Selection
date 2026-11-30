import Mathlib
import SmcBvs.Prior.Slab

/-!
# Conjugacy: closed forms of the posterior (paper eqs. HS, condpost, marglik; [P1] lem:slab, lem:IGint, prop:closed)

Planned: `postNum_univ_pos`, `postNum_univ_lt_top` (the posterior is well defined on non-exceptional data, n ≥ 2);
the marginal likelihood `m(S)` and the conditional laws `v | S, y ∼ IG(a₀ + n/2, b₀ + SSq_S/2)`,
`θ_S | S, v, y ∼ N(n H_S⁻¹ z_S, n v H_S⁻¹)`; the contrast identity T01(i).

Status: complete for Theorem 1. Proved here: `lem_IGint` ([P1] `lem:IGint`, Bochner form), `lem_IGint_lintegral` (the same in `lintegral`
form), `igDens_integral` (`IG(a, b)` density integrates to `1`). The rest of the list above is proved elsewhere:
`postNum_univ_pos_lt_top`, the slab integral, `m(S)`, the `v`-conditional law and the guard
lemma `G-a` are in `Posterior/ClosedForm.lean` (Gaussian integral in `Posterior/GaussInt.lean`); the conditional laws as used
by Lemma X and the contrast identity are in `Dist/LemmaX/{CondLaw,Contrast}.lean`.
-/

noncomputable section
open MeasureTheory Set

namespace SmcBvs

/-- [P1] `lem:IGint`: `∫₀^∞ v^{-a-1} e^{-b/v} dv = Γ(a) b^{-a}` for `a, b > 0` (substitute `t = b / v`). -/
theorem lem_IGint {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    ∫ v in Set.Ioi (0 : ℝ), v ^ (-a - 1) * Real.exp (-b / v) = Real.Gamma a * b ^ (-a) := by
  have h := integral_comp_rpow_Ioi (fun y : ℝ => y ^ (a - 1) * Real.exp (-(b * y))) (p := -1) (by norm_num)
  have h2 := Real.integral_rpow_mul_exp_neg_mul_Ioi ha hb
  have e : ∀ v ∈ Set.Ioi (0 : ℝ),
      (|(-1 : ℝ)| * v ^ ((-1 : ℝ) - 1)) • (fun y : ℝ => y ^ (a - 1) * Real.exp (-(b * y))) (v ^ (-1 : ℝ))
        = v ^ (-a - 1) * Real.exp (-b / v) := by
    intro v hv
    have hv0 : 0 < v := hv
    simp only [smul_eq_mul, abs_neg, abs_one, one_mul, Real.rpow_neg_one]
    have : (-1 : ℝ) - 1 = -2 := by norm_num
    rw [this]
    have h3 : v ^ (-a - 1) = v ^ (-2 : ℝ) * v⁻¹ ^ (a - 1) := by
      rw [Real.inv_rpow hv0.le, ← Real.rpow_neg hv0.le, ← Real.rpow_add hv0]
      ring_nf
    rw [h3]
    have h4 : -(b * v⁻¹) = -b / v := by ring
    rw [h4]; ring
  rw [setIntegral_congr_fun measurableSet_Ioi e] at h
  rw [h, h2, Real.rpow_neg hb.le, one_div, Real.inv_rpow hb.le]
  ring

theorem lem_IGint_lintegral {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    ∫⁻ v in Set.Ioi (0 : ℝ), ENNReal.ofReal (v ^ (-a - 1) * Real.exp (-b / v))
      = ENNReal.ofReal (Real.Gamma a * b ^ (-a)) := by
  have hpos : 0 < Real.Gamma a * b ^ (-a) := mul_pos (Real.Gamma_pos_of_pos ha) (Real.rpow_pos_of_pos hb _)
  have hint : Integrable (fun v : ℝ => v ^ (-a - 1) * Real.exp (-b / v)) (volume.restrict (Ioi (0 : ℝ))) := by
    apply Integrable.of_integral_ne_zero
    rw [lem_IGint ha hb]; exact hpos.ne'
  rw [← ofReal_integral_eq_lintegral_ofReal hint, lem_IGint ha hb]
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with v hv
  have hv0 : 0 < v := hv
  positivity

theorem igDens_integral {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    ∫ v in Set.Ioi (0 : ℝ), igDens a b v = 1 := by
  have e : ∀ v ∈ Set.Ioi (0 : ℝ), igDens a b v
      = b ^ a / Real.Gamma a * (v ^ (-a - 1) * Real.exp (-b / v)) := by
    intro v hv
    have hv0 : 0 < v := hv
    simp [igDens, hv0, mul_assoc]
  rw [setIntegral_congr_fun measurableSet_Ioi e, integral_const_mul, lem_IGint ha hb]
  have hG := (Real.Gamma_pos_of_pos ha).ne'
  have hb' : b ^ a * b ^ (-a) = 1 := by rw [← Real.rpow_add hb]; simp
  field_simp
  linarith [hb']

end SmcBvs
