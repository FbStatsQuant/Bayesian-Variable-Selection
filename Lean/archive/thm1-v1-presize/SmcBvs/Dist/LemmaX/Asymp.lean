import SmcBvs.Dist.LemmaX.Defs

/-!
# Lemma X: elementary `n → ∞` facts used for the existence of `n₀` (X.md l.62)
-/

noncomputable section
open Filter Topology

namespace SmcBvs.LX

theorem tendsto_sqrt_nat : Tendsto (fun n : ℕ => Real.sqrt (n : ℝ)) atTop atTop :=
  Real.tendsto_sqrt_atTop.comp tendsto_natCast_atTop_atTop

theorem tendsto_inv_sqrt_nat : Tendsto (fun n : ℕ => 1 / Real.sqrt (n : ℝ)) atTop (𝓝 0) :=
  tendsto_const_nhds.div_atTop tendsto_sqrt_nat

theorem tendsto_log_div_sqrt_nat :
    Tendsto (fun n : ℕ => Real.log (n : ℝ) / Real.sqrt (n : ℝ)) atTop (𝓝 0) := by
  have h : Tendsto (fun x : ℝ => Real.log x / x ^ ((1 : ℝ) / 2)) atTop (𝓝 0) :=
    (isLittleO_log_rpow_atTop (by norm_num : (0 : ℝ) < 1 / 2)).tendsto_div_nhds_zero
  refine (h.comp tendsto_natCast_atTop_atTop).congr fun n => ?_
  simp [Function.comp, Real.sqrt_eq_rpow]

theorem tendsto_rpow_nat {r : ℝ} (hr : 0 < r) :
    Tendsto (fun n : ℕ => (n : ℝ) ^ r) atTop atTop :=
  (tendsto_rpow_atTop hr).comp tendsto_natCast_atTop_atTop

theorem tendsto_rpow_neg_nat {r : ℝ} (hr : 0 < r) :
    Tendsto (fun n : ℕ => (n : ℝ) ^ (-r)) atTop (𝓝 0) :=
  (tendsto_rpow_neg_atTop hr).comp tendsto_natCast_atTop_atTop

/-- `t/(n−1) ≤ 2/√n` for `0 < t ≤ √n`, `n ≥ 2`. -/
theorem t_div_N_le {n : ℕ} (hn : 2 ≤ n) {t : ℝ} (ht : t ≤ Real.sqrt n) :
    t / ((n : ℝ) - 1) ≤ 2 * (1 / Real.sqrt n) := by
  have hn2 : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have hs : 0 < Real.sqrt (n : ℝ) := Real.sqrt_pos.mpr (by linarith)
  have hss : Real.sqrt (n : ℝ) * Real.sqrt n = n := Real.mul_self_sqrt (by linarith)
  have hN : 0 < (n : ℝ) - 1 := by linarith
  rw [div_le_iff₀ hN]
  have : 2 * (1 / Real.sqrt (n : ℝ)) * ((n : ℝ) - 1) = 2 * Real.sqrt n * (1 - 1 / n) := by
    field_simp
    nlinarith [hss]
  rw [this]
  have h1 : 1 / (n : ℝ) ≤ 1 / 2 := one_div_le_one_div_of_le (by norm_num) hn2
  nlinarith

end SmcBvs.LX
