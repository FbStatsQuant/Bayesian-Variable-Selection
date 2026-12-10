import SmcBvs.Dist.LemmaX.Defs

/-!
# Lemma X: elementary `n → ∞` facts used for the existence of `n₀` (X.md l.62)
-/

noncomputable section
open Filter Topology

namespace SmcBvs.LX

theorem tendsto_sqrt_nat : Tendsto (fun n : ℕ => Real.sqrt (n : ℝ)) atTop atTop :=
  Real.tendsto_sqrt_atTop.comp tendsto_natCast_atTop_atTop

theorem tendsto_log_div_sqrt_nat :
    Tendsto (fun n : ℕ => Real.log (n : ℝ) / Real.sqrt (n : ℝ)) atTop (𝓝 0) := by
  have h : Tendsto (fun x : ℝ => Real.log x / x ^ ((1 : ℝ) / 2)) atTop (𝓝 0) :=
    (isLittleO_log_rpow_atTop (by norm_num : (0 : ℝ) < 1 / 2)).tendsto_div_nhds_zero
  refine (h.comp tendsto_natCast_atTop_atTop).congr fun n => ?_
  simp [Function.comp, Real.sqrt_eq_rpow]

theorem tendsto_rpow_neg_nat {r : ℝ} (hr : 0 < r) :
    Tendsto (fun n : ℕ => (n : ℝ) ^ (-r)) atTop (𝓝 0) :=
  (tendsto_rpow_neg_atTop hr).comp tendsto_natCast_atTop_atTop

end SmcBvs.LX
