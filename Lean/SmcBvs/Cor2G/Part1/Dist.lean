import SmcBvs.Cor2G.Part1.Core
import SmcBvs.Hellinger.Reduction
import SmcBvs.Posterior.ClosedForm

/-!
# Corollary 2G, Part I(i): the size-capped posterior contracts (`A4_cor2g_part1.tex` §§2.4–2.8)

The density branch of Part I in the reduced units `α_𝒞 = 0`, `σ_𝒞 = 1` (§0.1), on top of the shared row layer of
`Part1/Core.lean` (`LEAN_SKETCH_PART1.md` v5 §§2.2–2.4, §4.1, file **Dist**).

* **Draw layer.** `RedSetting P n Ω Dr μ p S0 mbar` extends the row setting `RowSetting P n Ω μ p S0 mbar` by the
  size-capped posterior `Π^w` as a measure on draws `Dr` and the per-draw quantities; `piw`, `GS`; the inputs
  `P1DistInputs` = the row inputs `core : P1CoreInputs P n X.toRowSetting`, the closed form of `π^w` (0.2), the
  conditional laws (D9) and the window inequality (D8) (moved here from the row-only `DesFacts`).
* **Elaboration rule (§7).** Functions, definitions and theorems of the row layer are called through
  `X.toRowSetting` (`X.toRowSetting.ell`, `X.toRowSetting.good`, `X.toRowSetting.lem2_2`, …); fields of
  `RowSetting` (`X.Q`, `X.E3`, `X.Pe`, …) project directly; the index accessors `X.μ`, `X.p`, `X.S0`, `X.mbar` are
  abbreviations.
* **Proved here:** Step 4 of §2.4 (`step4`, deterministic), the new Step 5 (`step5`, Markov at power `1/ϰ` on the
  superset statistic `Υ_{j₁}` of Core, via `lemSup_b''`), far models (§2.5), the Gamma and chi-square tails and
  good models (§2.6), Proposition `X^w` (`propXw`, with `lemSup_a` inserted), the window inequality and the
  assembly (`cor2g_part1_dist_reduced`). Lemmas 2.1, 2.2, (E4′), (D11) and the superset lemma come from Core.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Filter Topology

namespace SmcBvs
namespace Cor2G

/-! ## Elementary tools: Chernoff bounds on a slice, two logarithm inequalities, Gamma and chi-square tails -/

namespace P1D

/-- Chernoff's bound on a measurable slice `s`: `ν(s ∩ {c ≤ f}) ≤ e^{-lc} ∫_s e^{lf}`. -/
lemma chernoff_on {α : Type*} [MeasurableSpace α] (ν : Measure α) {s : Set α} (hs : MeasurableSet s)
    {f : α → ℝ} (hf : Measurable f) {l c B : ℝ} (hl : 0 ≤ l)
    (hI : ∫⁻ a in s, ENNReal.ofReal (Real.exp (l * f a)) ∂ν ≤ ENNReal.ofReal B) :
    ν (s ∩ {a | c ≤ f a}) ≤ ENNReal.ofReal (Real.exp (-(l * c)) * B) := by
  have hg : AEMeasurable (fun a => ENNReal.ofReal (Real.exp (l * f a))) (ν.restrict s) :=
    (ENNReal.measurable_ofReal.comp (Real.measurable_exp.comp (hf.const_mul l))).aemeasurable
  have h1 := mul_meas_ge_le_lintegral₀ hg (ENNReal.ofReal (Real.exp (l * c)))
  have hsub : {a | c ≤ f a} ⊆
      {a | ENNReal.ofReal (Real.exp (l * c)) ≤ ENNReal.ofReal (Real.exp (l * f a))} := by
    intro a ha
    exact ENNReal.ofReal_le_ofReal (Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left ha hl))
  have h2 : ν (s ∩ {a | c ≤ f a}) ≤ (ν.restrict s)
      {a | ENNReal.ofReal (Real.exp (l * c)) ≤ ENNReal.ofReal (Real.exp (l * f a))} := by
    rw [Measure.restrict_apply' hs, Set.inter_comm]
    exact measure_mono (Set.inter_subset_inter_left _ hsub)
  have h3 : ENNReal.ofReal (Real.exp (l * c)) * ν (s ∩ {a | c ≤ f a}) ≤ ENNReal.ofReal B :=
    le_trans (mul_le_mul' le_rfl h2) (h1.trans hI)
  rw [ENNReal.ofReal_mul (Real.exp_pos _).le]
  calc ν (s ∩ {a | c ≤ f a})
      = ENNReal.ofReal (Real.exp (-(l * c))) *
          (ENNReal.ofReal (Real.exp (l * c)) * ν (s ∩ {a | c ≤ f a})) := by
        rw [← mul_assoc, ← ENNReal.ofReal_mul (Real.exp_pos _).le, ← Real.exp_add]
        simp
    _ ≤ ENNReal.ofReal (Real.exp (-(l * c))) * ENNReal.ofReal B := mul_le_mul' le_rfl h3

/-- Nonnegativity from a nonnegative derivative on `[a, ∞)` and `f a = 0`. -/
lemma nonneg_of_deriv {f f' : ℝ → ℝ} {a : ℝ} (hd : ∀ x, a ≤ x → HasDerivAt f (f' x) x)
    (h0 : ∀ x, a < x → 0 ≤ f' x) (ha : f a = 0) {x : ℝ} (hx : a ≤ x) : 0 ≤ f x := by
  have hmono : MonotoneOn f (Set.Ici a) := by
    refine monotoneOn_of_deriv_nonneg (convex_Ici a) ?_ ?_ ?_
    · intro y hy; exact (hd y hy).continuousAt.continuousWithinAt
    · intro y hy
      rw [interior_Ici] at hy
      exact (hd y (Set.mem_Ioi.mp hy).le).differentiableAt.differentiableWithinAt
    · intro y hy
      rw [interior_Ici] at hy
      rw [(hd y (Set.mem_Ioi.mp hy).le).deriv]; exact h0 y (Set.mem_Ioi.mp hy)
  have := hmono (Set.mem_Ici.mpr le_rfl) hx hx
  rwa [ha] at this

/-- `log x ≤ (x - 1/x)/2` for `x ≥ 1`. -/
lemma log_le_half_sub_inv {x : ℝ} (hx : 1 ≤ x) : Real.log x ≤ (x - x⁻¹) / 2 := by
  have key := nonneg_of_deriv (f := fun y => (y - y⁻¹) / 2 - Real.log y)
    (f' := fun y => (1 - -(y ^ 2)⁻¹) / 2 - y⁻¹) (a := 1) (fun y hy => by
      have hy0 : y ≠ 0 := (lt_of_lt_of_le one_pos hy).ne'
      exact (((hasDerivAt_id' y).sub (hasDerivAt_inv hy0)).div_const 2).sub (Real.hasDerivAt_log hy0))
    (fun y hy => by
      show 0 ≤ (1 - -(y ^ 2)⁻¹) / 2 - y⁻¹
      rw [← inv_pow]
      nlinarith [sq_nonneg (1 - y⁻¹)]) (by simp) hx
  have key' : 0 ≤ (x - x⁻¹) / 2 - Real.log x := key
  linarith

/-- `(y - 1/y)/2 ≤ log y` for `0 < y ≤ 1`. -/
lemma log_ge_half_sub_inv {y : ℝ} (h0 : 0 < y) (h1 : y ≤ 1) : (y - y⁻¹) / 2 ≤ Real.log y := by
  have h := log_le_half_sub_inv (x := y⁻¹) (one_le_inv₀ h0 |>.mpr h1)
  rw [Real.log_inv, inv_inv] at h
  linarith

/-- `l - l²/2 ≤ log(1 + l)` for `l ≥ 0`. -/
lemma log_one_add_ge {l : ℝ} (hl : 0 ≤ l) : l - l ^ 2 / 2 ≤ Real.log (1 + l) := by
  have key := nonneg_of_deriv (f := fun y => Real.log (1 + y) - y + y ^ 2 / 2)
    (f' := fun y => 1 / (1 + y) - 1 + (((2 : ℕ) : ℝ) * y ^ (2 - 1)) / 2) (a := 0) (fun y hy => by
      have hy0 : (1 + y) ≠ 0 := by linarith
      exact ((((hasDerivAt_id' y).const_add 1).log hy0).sub (hasDerivAt_id' y)).add
        ((hasDerivAt_pow 2 y).div_const 2))
    (fun y hy => by
      show 0 ≤ 1 / (1 + y) - 1 + (((2 : ℕ) : ℝ) * y ^ (2 - 1)) / 2
      have e : (((2 : ℕ) : ℝ) * y ^ (2 - 1)) / 2 = y := by norm_num
      rw [e, one_div]
      have hu : (1 + y)⁻¹ * (1 + y) = 1 := inv_mul_cancel₀ (by linarith)
      have hu0 : 0 ≤ (1 + y)⁻¹ := inv_nonneg.mpr (by linarith)
      nlinarith [mul_nonneg hu0 (sq_nonneg y)]) (by simp) hl
  have key' : 0 ≤ Real.log (1 + l) - l + l ^ 2 / 2 := key
  linarith

/-- Arithmetic of the upper Gamma tail (the chi-square arithmetic of Lemma SC(b) at `d = 2ν`). -/
lemma gamma_upper_arith {a σ : ℝ} (ha : 0 < a) (hσ : 0 ≤ σ) :
    -((2 * σ / (a + 2 * σ)) * (a ^ 2 / 2 + a * σ + σ ^ 2)) -
      a ^ 2 / 2 * ((1 - 2 * σ / (a + 2 * σ)) - (1 - 2 * σ / (a + 2 * σ))⁻¹) / 2 = -σ ^ 2 := by
  have h : a + 2 * σ ≠ 0 := by positivity
  have h1 : 1 - 2 * σ / (a + 2 * σ) = a / (a + 2 * σ) := by field_simp; ring
  rw [h1]
  field_simp
  ring

/-- **Upper Gamma tail** (D9): if `∫_s e^{l𝖦} ≤ π(1-l)^{-ν}` for `0 ≤ l < 1`, then
`ν(s ∩ {𝖦 ≥ ν + √(2νx) + x}) ≤ e^{-x} π`. -/
lemma gamma_upper {α : Type*} [MeasurableSpace α] (ν : Measure α) {s : Set α} (hs : MeasurableSet s)
    {G : α → ℝ} (hG : Measurable G) {nu π x : ℝ} (hnu : 0 < nu) (hx : 0 ≤ x) (hπ : 0 ≤ π)
    (hmgf : ∀ l : ℝ, 0 ≤ l → l < 1 →
      ∫⁻ a in s, ENNReal.ofReal (Real.exp (l * G a)) ∂ν ≤ ENNReal.ofReal (π * (1 - l) ^ (-nu))) :
    ν (s ∩ {a | nu + Real.sqrt (2 * nu * x) + x ≤ G a}) ≤ ENNReal.ofReal (Real.exp (-x) * π) := by
  set a := Real.sqrt (2 * nu) with ha_def
  set σ := Real.sqrt x with hσ_def
  have ha : 0 < a := Real.sqrt_pos.mpr (by linarith)
  have hσ : 0 ≤ σ := Real.sqrt_nonneg _
  have ha2 : a ^ 2 = 2 * nu := Real.sq_sqrt (by linarith)
  have hσ2 : σ ^ 2 = x := Real.sq_sqrt hx
  have hax : Real.sqrt (2 * nu * x) = a * σ := Real.sqrt_mul (by linarith) x
  set l := 2 * σ / (a + 2 * σ) with hl_def
  have hl0 : 0 ≤ l := by positivity
  have hl1 : l < 1 := by rw [hl_def, div_lt_one (by positivity)]; linarith
  have h1l : 0 < 1 - l := by linarith
  have hb := chernoff_on ν hs hG (c := nu + Real.sqrt (2 * nu * x) + x) hl0 (hmgf l hl0 hl1)
  refine hb.trans (ENNReal.ofReal_le_ofReal ?_)
  have hlog := log_ge_half_sub_inv h1l (by linarith)
  have hnu' : nu = a ^ 2 / 2 := by linarith
  have hc : nu + Real.sqrt (2 * nu * x) + x = a ^ 2 / 2 + a * σ + σ ^ 2 := by
    rw [hax, hσ2, hnu']
  have hid := gamma_upper_arith ha hσ
  rw [← hl_def] at hid
  have h3 : Real.log (1 - l) * -nu ≤ -(nu * ((1 - l) - (1 - l)⁻¹) / 2) := by
    have := mul_le_mul_of_nonneg_left hlog hnu.le
    linarith
  have key : -(l * (nu + Real.sqrt (2 * nu * x) + x)) + Real.log (1 - l) * -nu ≤ -x := by
    rw [hc]
    rw [hnu'] at h3
    have hx' : x = σ ^ 2 := hσ2.symm
    rw [hnu']
    linarith
  calc Real.exp (-(l * (nu + Real.sqrt (2 * nu * x) + x))) * (π * (1 - l) ^ (-nu))
      = π * Real.exp (-(l * (nu + Real.sqrt (2 * nu * x) + x)) + Real.log (1 - l) * -nu) := by
        rw [Real.rpow_def_of_pos h1l, Real.exp_add]; ring
    _ ≤ π * Real.exp (-x) := mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr key) hπ
    _ = Real.exp (-x) * π := mul_comm _ _

/-- **Lower Gamma tail** (D9): if `∫_s e^{-l𝖦} ≤ π(1+l)^{-ν}` for `l ≥ 0`, then
`ν(s ∩ {𝖦 ≤ ν - √(2νx)}) ≤ e^{-x} π`. -/
lemma gamma_lower {α : Type*} [MeasurableSpace α] (ν : Measure α) {s : Set α} (hs : MeasurableSet s)
    {G : α → ℝ} (hG : Measurable G) {nu π x : ℝ} (hnu : 0 < nu) (hx : 0 ≤ x) (hπ : 0 ≤ π)
    (hmgf : ∀ l : ℝ, 0 ≤ l →
      ∫⁻ a in s, ENNReal.ofReal (Real.exp (l * -G a)) ∂ν ≤ ENNReal.ofReal (π * (1 + l) ^ (-nu))) :
    ν (s ∩ {a | G a ≤ nu - Real.sqrt (2 * nu * x)}) ≤ ENNReal.ofReal (Real.exp (-x) * π) := by
  set r := Real.sqrt (2 * nu * x) with hr_def
  have hr : 0 ≤ r := Real.sqrt_nonneg _
  have hr2 : r ^ 2 = 2 * nu * x := Real.sq_sqrt (by positivity)
  set l := r / nu with hl_def
  have hl0 : 0 ≤ l := by positivity
  have hset : s ∩ {a | G a ≤ nu - r} = s ∩ {a | -(nu - r) ≤ -G a} := by
    ext a; simp only [Set.mem_inter_iff, Set.mem_setOf_eq]; constructor <;>
      rintro ⟨h1, h2⟩ <;> exact ⟨h1, by linarith⟩
  rw [hset]
  have hb := chernoff_on ν hs hG.neg (c := -(nu - r)) hl0 (hmgf l hl0)
  refine hb.trans (ENNReal.ofReal_le_ofReal ?_)
  have hlog := log_one_add_ge hl0
  have hnu0 : nu ≠ 0 := hnu.ne'
  have h3 : Real.log (1 + l) * -nu ≤ -(nu * (l - l ^ 2 / 2)) := by
    have := mul_le_mul_of_nonneg_left hlog hnu.le
    linarith
  -- `l(ν - r) - ν(l - l²/2) = -lr + νl²/2 = -r²/(2ν) = -x`
  have e1 : l * r = r ^ 2 / nu := by rw [hl_def]; ring
  have e2 : nu * l ^ 2 = r ^ 2 / nu := by rw [hl_def]; field_simp
  have e3 : r ^ 2 / nu = 2 * x := by rw [hr2]; field_simp
  have hfin : -(l * -(nu - r)) + -(nu * (l - l ^ 2 / 2)) = -x := by
    have : -(l * -(nu - r)) + -(nu * (l - l ^ 2 / 2)) = -(l * r) + (nu * l ^ 2) / 2 := by ring
    rw [this, e1, e2, e3]; ring
  have key : -(l * -(nu - r)) + Real.log (1 + l) * -nu ≤ -x := by linarith
  calc Real.exp (-(l * -(nu - r))) * (π * (1 + l) ^ (-nu))
      = π * Real.exp (-(l * -(nu - r)) + Real.log (1 + l) * -nu) := by
        rw [Real.rpow_def_of_pos (by linarith), Real.exp_add]; ring
    _ ≤ π * Real.exp (-x) := mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr key) hπ
    _ = Real.exp (-x) * π := mul_comm _ _

/-- **Chi-square tail** (D9): if `∫_s e^{χ/4} ≤ π 2^{r/2}` and `r ≤ d`, then
`ν(s ∩ {χ ≥ 2d log 2 + 4x}) ≤ e^{-x} π`. -/
lemma chi_tail {α : Type*} [MeasurableSpace α] (ν : Measure α) {s : Set α} (hs : MeasurableSet s)
    {χ : α → ℝ} (hχ : Measurable χ) {r d π x : ℝ} (hrd : r ≤ d) (hπ : 0 ≤ π)
    (hmgf : ∫⁻ a in s, ENNReal.ofReal (Real.exp (1 / 4 * χ a)) ∂ν ≤ ENNReal.ofReal (π * 2 ^ (r / 2))) :
    ν (s ∩ {a | 2 * d * Real.log 2 + 4 * x ≤ χ a}) ≤ ENNReal.ofReal (Real.exp (-x) * π) := by
  have hb := chernoff_on ν hs hχ (c := 2 * d * Real.log 2 + 4 * x) (by norm_num) hmgf
  refine hb.trans (ENNReal.ofReal_le_ofReal ?_)
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have key : -(1 / 4 * (2 * d * Real.log 2 + 4 * x)) + Real.log 2 * (r / 2) ≤ -x := by
    nlinarith [mul_le_mul_of_nonneg_right hrd hl2.le]
  calc Real.exp (-(1 / 4 * (2 * d * Real.log 2 + 4 * x))) * (π * 2 ^ (r / 2))
      = π * Real.exp (-(1 / 4 * (2 * d * Real.log 2 + 4 * x)) + Real.log 2 * (r / 2)) := by
        rw [Real.rpow_def_of_pos (by norm_num), Real.exp_add]; ring
    _ ≤ π * Real.exp (-x) := mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr key) hπ
    _ = Real.exp (-x) * π := mul_comm _ _

end P1D

/-- The geometric sum of Lemma 2.1: `∑_{d=1}^{D} p^d · 3e^{-x_d} ≤ 2e^{-t}`. -/
lemma P1D.geom_S {p : ℕ} (hp : 2 ≤ p) (D : ℕ) (t : ℝ) :
    ∑ d ∈ Finset.Icc 1 D, (p : ℝ) ^ d * (3 * Real.exp (-((d : ℝ) * (Real.log p + 1) + t))) ≤
      2 * Real.exp (-t) := by
  have hp0 : (0 : ℝ) < p := by positivity
  have hterm : ∀ d ∈ Finset.Icc 1 D, (p : ℝ) ^ d * (3 * Real.exp (-((d : ℝ) * (Real.log p + 1) + t)))
      = 3 * Real.exp (-t) * Real.exp (-1) ^ d := by
    intro d _
    have hpd : (p : ℝ) ^ d = Real.exp (d * Real.log p) := by
      rw [Real.exp_nat_mul, Real.exp_log hp0]
    have he1 : Real.exp (-1) ^ d = Real.exp (d * -1) := (Real.exp_nat_mul _ _).symm
    calc (p : ℝ) ^ d * (3 * Real.exp (-((d : ℝ) * (Real.log p + 1) + t)))
        = 3 * (Real.exp (d * Real.log p) * Real.exp (-((d : ℝ) * (Real.log p + 1) + t))) := by
          rw [hpd]; ring
      _ = 3 * Real.exp (d * Real.log p + -((d : ℝ) * (Real.log p + 1) + t)) := by rw [Real.exp_add]
      _ = 3 * Real.exp (-t + d * -1) := by congr 2; ring
      _ = 3 * Real.exp (-t) * Real.exp (-1) ^ d := by rw [Real.exp_add, he1]; ring
  rw [Finset.sum_congr rfl hterm, ← Finset.mul_sum]
  have he : Real.exp (-1) < 1 := Real.exp_lt_one_iff.mpr (by norm_num)
  have he0 : 0 ≤ Real.exp (-1) := (Real.exp_pos _).le
  have hgeom : ∑ d ∈ Finset.Icc 1 D, Real.exp (-1) ^ d ≤ Real.exp (-1) / (1 - Real.exp (-1)) := by
    have hI : Finset.Icc 1 D = Finset.Ico 1 (D + 1) := by
      ext d; simp only [Finset.mem_Icc, Finset.mem_Ico]; omega
    rw [hI]
    calc ∑ d ∈ Finset.Ico 1 (D + 1), Real.exp (-1) ^ d
        ≤ Real.exp (-1) ^ 1 / (1 - Real.exp (-1)) := geom_sum_Ico_le_of_lt_one he0 he
      _ = Real.exp (-1) / (1 - Real.exp (-1)) := by rw [pow_one]
  have hval : Real.exp (-1) / (1 - Real.exp (-1)) ≤ 2 / 3 := by
    have : Real.exp (-1) ≤ 2 / 5 := by
      have e : Real.exp (-1) = (Real.exp 1)⁻¹ := by rw [Real.exp_neg]
      rw [e, inv_le_comm₀ (Real.exp_pos 1) (by norm_num)]
      norm_num
      linarith [Real.exp_one_gt_d9]
    rw [div_le_iff₀ (by linarith)]; linarith
  have h3 : 0 ≤ 3 * Real.exp (-t) := by positivity
  calc 3 * Real.exp (-t) * ∑ d ∈ Finset.Icc 1 D, Real.exp (-1) ^ d
      ≤ 3 * Real.exp (-t) * (2 / 3) := mul_le_mul_of_nonneg_left (hgeom.trans hval) h3
    _ = 2 * Real.exp (-t) := by ring

/-- Union bound over a two-level finite family with a uniform bound in the inner index. -/
lemma P1D.union_bound {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) {ι κ : Type*} (I : Finset ι)
    (F : ι → Finset κ) (B : ι → κ → Set Ω) (c : ι → ℝ) (hc : ∀ i, 0 ≤ c i)
    (hB : ∀ i ∈ I, ∀ k ∈ F i, μ (B i k) ≤ ENNReal.ofReal (c i)) :
    μ (⋃ i ∈ I, ⋃ k ∈ F i, B i k) ≤ ENNReal.ofReal (∑ i ∈ I, ((F i).card : ℝ) * c i) := by
  calc μ (⋃ i ∈ I, ⋃ k ∈ F i, B i k) ≤ ∑ i ∈ I, μ (⋃ k ∈ F i, B i k) := measure_biUnion_finset_le _ _
    _ ≤ ∑ i ∈ I, ∑ k ∈ F i, μ (B i k) := Finset.sum_le_sum fun i _ => measure_biUnion_finset_le _ _
    _ ≤ ∑ i ∈ I, ∑ k ∈ F i, ENNReal.ofReal (c i) :=
        Finset.sum_le_sum fun i hi => Finset.sum_le_sum fun k hk => hB i hi k hk
    _ = ∑ i ∈ I, ENNReal.ofReal (((F i).card : ℝ) * c i) := by
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [Finset.sum_const, nsmul_eq_mul, ENNReal.ofReal_mul (Nat.cast_nonneg _),
          ENNReal.ofReal_natCast]
    _ = ENNReal.ofReal (∑ i ∈ I, ((F i).card : ℝ) * c i) :=
        (ENNReal.ofReal_sum_of_nonneg fun i _ => mul_nonneg (Nat.cast_nonneg _) (hc i)).symm

/-- `n √(a/n) = √(a n)`. -/
lemma P1D.mul_sqrt_div {n a : ℝ} (hn : 0 < n) (ha : 0 ≤ a) : n * Real.sqrt (a / n) = Real.sqrt (a * n) := by
  have : a * n = a / n * n ^ 2 := by field_simp
  rw [this, Real.sqrt_mul (div_nonneg ha hn.le), Real.sqrt_sq hn.le, mul_comm]

/-! ## Level arithmetic for `j₁ = ⌈C_j t / log n⌉` -/

namespace P1Dist

/-- `C_j ϑ = 16 ϰ` (from `C_j ϑ/(4ϰ) = 4`). -/
lemma Cj_mul_th (P : P1Par) : P.Cj * P.th = 16 * P.vk := by
  have h := P.Cj_th
  rw [div_eq_iff (by have := P.vk_pos; positivity)] at h
  linarith only [h]

/-- `C_j ≥ 32` (as `ϑ ≤ 1/2`, `ϰ ≥ 1`). -/
lemma Cj_ge (P : P1Par) : 32 ≤ P.Cj := by
  have h := Cj_mul_th P
  have h2 := mul_le_mul_of_nonneg_left P.th_le_half P.Cj_pos.le
  linarith only [h, h2, P.hvk1]

/-- `C_j t ≤ j₁ log n`. -/
lemma j1_mul_log {P : P1Par} {n : ℕ} (hI : CondI P n) (t : ℝ) :
    P.Cj * t ≤ (P.j1 n t : ℝ) * Real.log n := by
  have hl : 0 < Real.log n := by linarith only [hI.log_ge_8]
  have hk : P.Cj * t / Real.log n ≤ (P.j1 n t : ℝ) := Nat.le_ceil _
  exact (div_le_iff₀ hl).mp hk

/-- `t ≤ (j₁ + 1) log n` (the hypothesis `hk` of `lemSup_a` at `k = j₁`). -/
lemma t_le_j1 {P : P1Par} {n : ℕ} (hI : CondI P n) {t : ℝ} (ht : 0 ≤ t) :
    t ≤ ((P.j1 n t : ℝ) + 1) * Real.log n := by
  have hl : 0 ≤ Real.log n := by linarith only [hI.log_ge_8]
  have h1 := j1_mul_log hI t
  have h2 : t ≤ P.Cj * t := le_mul_of_one_le_left ht (by linarith only [Cj_ge P])
  have h3 : (P.j1 n t : ℝ) * Real.log n ≤ ((P.j1 n t : ℝ) + 1) * Real.log n := by
    rw [add_mul, one_mul]; linarith only [hl]
  linarith only [h1, h2, h3]

/-- The exponent of `lemSup_b''` at `k = j₁`: `4t ≤ log n · ϑ(j₁ + 1)/(4ϰ)`. -/
lemma four_t_le {P : P1Par} {n : ℕ} (hI : CondI P n) (t : ℝ) :
    4 * t ≤ Real.log n * (P.th * ((P.j1 n t : ℝ) + 1) / (4 * P.vk)) := by
  have hl : 0 ≤ Real.log n := by linarith only [hI.log_ge_8]
  have hvk := P.vk_pos
  have hth := P.th_pos
  rw [← mul_div_assoc, le_div_iff₀ (by positivity)]
  have h1 := j1_mul_log hI t
  have h3 : (P.j1 n t : ℝ) * Real.log n ≤ ((P.j1 n t : ℝ) + 1) * Real.log n := by
    rw [add_mul, one_mul]; linarith only [hl]
  calc 4 * t * (4 * P.vk) = P.th * (P.Cj * t) := by
        rw [show 4 * t * (4 * P.vk) = 16 * P.vk * t by ring, ← Cj_mul_th P]; ring
    _ ≤ P.th * ((P.j1 n t : ℝ) * Real.log n) := mul_le_mul_of_nonneg_left h1 hth.le
    _ ≤ P.th * (((P.j1 n t : ℝ) + 1) * Real.log n) := mul_le_mul_of_nonneg_left h3 hth.le
    _ = Real.log n * (P.th * ((P.j1 n t : ℝ) + 1)) := by ring

end P1Dist

/-! ## §0.2 The draw layer and the inputs -/

/-- **The reduced problem at sample size `n`, draw layer** (§0.1–§0.2): the row setting (indexed by the measure `μ`,
the dimension `p`, the support `S0` and the cap `mbar`) together with the size-capped posterior `Π^w` as a measure on
draws `Dr`; for a draw: its model (`mdl`), its variance `v` (`vD`), `‖X_{c,S}(θ - θ̂_S)‖²/v` (`chiD`), `‖μ̂ - μ‖²`
(`muErr`) and `d_H(f, f₀)` (`dH`). -/
structure RedSetting (P : P1Par) (n : ℕ) (Ω : Type*) [MeasurableSpace Ω] (Dr : Type*) [MeasurableSpace Dr]
    (μ : Measure Ω) (p : ℕ) (S0 : Finset (Fin p)) (mbar : ℕ)
    extends RowSetting P n Ω μ p S0 mbar where
  post : Ω → Measure Dr
  mdl : Dr → Finset (Fin p)
  vD : Dr → ℝ
  chiD : Ω → Dr → ℝ
  muErr : Ω → Dr → ℝ
  dH : Ω → Dr → ℝ

namespace RedSetting

/-! ### Index accessors (as `RowSetting.μ` etc. in Core §7; primed binders) -/

/-- The measure index `μ`. -/
abbrev μ {P : P1Par} {n : ℕ} {Ω : Type*} [MeasurableSpace Ω] {Dr : Type*} [MeasurableSpace Dr]
    {μ' : Measure Ω} {p' : ℕ} {S0' : Finset (Fin p')} {mbar' : ℕ}
    (_X : RedSetting P n Ω Dr μ' p' S0' mbar') : Measure Ω := μ'

/-- The dimension index `p`. -/
abbrev p {P : P1Par} {n : ℕ} {Ω : Type*} [MeasurableSpace Ω] {Dr : Type*} [MeasurableSpace Dr]
    {μ' : Measure Ω} {p' : ℕ} {S0' : Finset (Fin p')} {mbar' : ℕ}
    (_X : RedSetting P n Ω Dr μ' p' S0' mbar') : ℕ := p'

/-- The support index `S0`. -/
abbrev S0 {P : P1Par} {n : ℕ} {Ω : Type*} [MeasurableSpace Ω] {Dr : Type*} [MeasurableSpace Dr]
    {μ' : Measure Ω} {p' : ℕ} {S0' : Finset (Fin p')} {mbar' : ℕ}
    (_X : RedSetting P n Ω Dr μ' p' S0' mbar') : Finset (Fin p') := S0'

/-- The cap index `mbar`. -/
abbrev mbar {P : P1Par} {n : ℕ} {Ω : Type*} [MeasurableSpace Ω] {Dr : Type*} [MeasurableSpace Dr]
    {μ' : Measure Ω} {p' : ℕ} {S0' : Finset (Fin p')} {mbar' : ℕ}
    (_X : RedSetting P n Ω Dr μ' p' S0' mbar') : ℕ := mbar'

variable {P : P1Par} {n : ℕ} {Ω : Type*} [MeasurableSpace Ω] {Dr : Type*} [MeasurableSpace Dr]
  {μ : Measure Ω} {p : ℕ} {S0 : Finset (Fin p)} {mbar : ℕ}
variable (X : RedSetting P n Ω Dr μ p S0 mbar)

/-- `π^w(S ∣ D_n)`. -/
def piw (ω : Ω) (S : Finset (Fin X.p)) : ℝ := (X.post ω {d | X.mdl d = S}).toReal
/-- `𝖦 = (b + Q_S/2)/v`, `Gamma(ν, 1)` given `(S, y)` (D9). -/
def GS (ω : Ω) (S : Finset (Fin X.p)) (d : Dr) : ℝ := (X.toRowSetting.b ω + X.Q ω S / 2) / X.vD d

end RedSetting

/-- **The inputs of Part I(i)** at sample size `n`: the row inputs (`core`), the closed form of `π^w` (0.2), the
conditional laws (D9) of the draws, and (D8) with the window inequality `E₂(q)` (on `ℰ₃(q, δ)`, `δ ≤ 1/8`). -/
structure P1DistInputs (P : P1Par) (n : ℕ) {Ω : Type*} [MeasurableSpace Ω] {Dr : Type*}
    [MeasurableSpace Dr] {μ : Measure Ω} {p : ℕ} {S0 : Finset (Fin p)} {mbar : ℕ}
    (X : RedSetting P n Ω Dr μ p S0 mbar) : Prop where
  -- the row inputs (Lemmas B, E3, SC, PR and the deterministic facts (D1)–(D4), (0.1))
  core : P1CoreInputs P n X.toRowSetting
  -- the size-capped posterior: closed form of `π^w` (0.2), and the conditional laws (D9)
  post_out : ∀ ω, ¬ X.exc ω → X.post ω {d | X.mdl d ∉ X.toRowSetting.Omw} = 0
  post_model : ∀ ω, ¬ X.exc ω → ∀ S ∈ X.toRowSetting.Omw,
    X.post ω {d | X.mdl d = S} =
      ENNReal.ofReal (X.toRowSetting.ell ω S / ∑ S' ∈ X.toRowSetting.Omw, X.toRowSetting.ell ω S')
  mdl_meas : ∀ S, MeasurableSet {d : Dr | X.mdl d = S}
  vD_meas : Measurable X.vD
  vD_pos : ∀ d, 0 < X.vD d
  chiD_meas : ∀ ω, Measurable (X.chiD ω)
  Gup : ∀ ω, ¬ X.exc ω → ∀ S ∈ X.toRowSetting.Omw, ∀ l : ℝ, 0 ≤ l → l < 1 →
    ∫⁻ d in {d | X.mdl d = S}, ENNReal.ofReal (Real.exp (l * X.GS ω S d)) ∂(X.post ω)
      ≤ ENNReal.ofReal (X.piw ω S * (1 - l) ^ (-X.toRowSetting.nu))
  Glo : ∀ ω, ¬ X.exc ω → ∀ S ∈ X.toRowSetting.Omw, ∀ l : ℝ, 0 ≤ l →
    ∫⁻ d in {d | X.mdl d = S}, ENNReal.ofReal (Real.exp (l * -X.GS ω S d)) ∂(X.post ω)
      ≤ ENNReal.ofReal (X.piw ω S * (1 + l) ^ (-X.toRowSetting.nu))
  chiM : ∀ ω, ¬ X.exc ω → ∀ S ∈ X.toRowSetting.Omw,
    ∫⁻ d in {d | X.mdl d = S}, ENNReal.ofReal (Real.exp (1 / 4 * X.chiD ω d)) ∂(X.post ω)
      ≤ ENNReal.ofReal (X.piw ω S * 2 ^ ((S.card : ℝ) / 2))
  muErr_le : ∀ ω d, X.muErr ω d ≤ 2 * X.vD d * X.chiD ω d + 2 * X.ctr ω (X.mdl d)
  chiD_nn : ∀ ω d, 0 ≤ X.chiD ω d
  dH_nn : ∀ ω d, 0 ≤ X.dH ω d
  -- (D8) with the window inequality `E₂(q)` (formerly `DesFacts.D8`)
  D8 : ∀ (δ : ℝ) (ω : Ω), δ ≤ 1 / 8 → X.E3 δ ω → ∀ d : Dr, X.mdl d ∈ X.toRowSetting.Omw →
    X.dH ω d ^ 2 ≤ (X.vD d - 1) ^ 2 + (X.eb ω ^ 2 + X.muErr ω d / n) / 2

namespace RedSetting

variable {P : P1Par} {n : ℕ} {Ω : Type*} [MeasurableSpace Ω] {Dr : Type*} [MeasurableSpace Dr]
  {μ : Measure Ω} {p : ℕ} {S0 : Finset (Fin p)} {mbar : ℕ}
variable (X : RedSetting P n Ω Dr μ p S0 mbar)

/-! ## Level facts for `t` in (2.1) -/

lemma log_p_le (hn : 1 ≤ n) : Real.log X.toRowSetting.p ≤ P.A * Real.log n := by
  have hp : (0 : ℝ) < X.toRowSetting.p := lt_of_lt_of_le two_pos (by exact_mod_cast X.hp2)
  calc Real.log X.toRowSetting.p ≤ Real.log ((n : ℝ) ^ P.A) := Real.log_le_log hp X.hpA
    _ = P.A * Real.log n := Real.log_rpow (by exact_mod_cast hn) _

include X in
/-- Consequences of (2.1): `t ≥ 16 log n`, `s log n ≤ t`, `(s + 1) log n ≤ 2t`, `t ≥ 1`. -/
lemma t_facts (hI : CondI P n) {t : ℝ} (ht0 : P.M0s * Real.log n ≤ t) :
    16 * Real.log n ≤ t ∧ (P.s : ℝ) * Real.log n ≤ t ∧ ((P.s : ℝ) + 1) * Real.log n ≤ 2 * t ∧
      1 ≤ t := by
  have hl := hI.log_ge_8
  have hM := P.M0s_ge
  have hA := P.A_pos
  have h1 : 16 * Real.log n ≤ t := le_trans (mul_le_mul_of_nonneg_right hM.1 (by linarith)) ht0
  have h2 : (P.s : ℝ) * Real.log n ≤ t := by
    have : (P.s : ℝ) ≤ (P.A + 1) * P.s := by
      have := Nat.cast_nonneg (α := ℝ) P.s; nlinarith
    exact le_trans (mul_le_mul_of_nonneg_right (this.trans hM.2.1) (by linarith)) ht0
  exact ⟨h1, h2, by nlinarith, by nlinarith⟩

/-- `|S| log n ≤ C_d t` for `|S| ≤ d_t = s₀ + j₁` (§2.2, used in §2.5, §2.6). -/
lemma card_log_le (hI : CondI P n) {t : ℝ} (ht0 : P.M0s * Real.log n ≤ t) {S : Finset (Fin X.p)}
    (hS : S.card ≤ X.toRowSetting.s0 + P.j1 n t) : (S.card : ℝ) * Real.log n ≤ P.Cd * t := by
  obtain ⟨h16, hst, hs1, ht1⟩ := X.t_facts hI ht0
  have hl := hI.log_ge_8
  have hj : (P.j1 n t : ℝ) < P.Cj * t / Real.log n + 1 :=
    Nat.ceil_lt_add_one (div_nonneg (mul_nonneg P.Cj_pos.le (by linarith)) (by linarith))
  have hs0 : (X.toRowSetting.s0 : ℝ) ≤ P.s := by exact_mod_cast X.hS0
  have hS' : (S.card : ℝ) ≤ X.toRowSetting.s0 + P.j1 n t := by exact_mod_cast hS
  have hjl : (P.j1 n t : ℝ) * Real.log n ≤ P.Cj * t + Real.log n := by
    have := mul_le_mul_of_nonneg_right hj.le (by linarith : (0 : ℝ) ≤ Real.log n)
    rw [add_mul, div_mul_cancel₀ _ (by linarith)] at this
    linarith
  rw [P.Cd_eq]
  have := mul_le_mul_of_nonneg_right hS' (by linarith : (0 : ℝ) ≤ Real.log n)
  nlinarith

/-! ## §2.4 Sizes in `(d_t, m̄]`: Steps 4 and 5 -/

/-- `A_n = 1 + 2^{s₀} (2p)^{s₀} (n+1)^{s₀/2}` (§2.4, Step 4). -/
def An : ℝ := 1 + 2 ^ X.toRowSetting.s0 * X.toRowSetting.K11
/-- `V = ∑_{J : j₁ < |J| ≤ m̄} BF_J`. -/
def V (ω : Ω) (j1 : ℕ) : ℝ := ∑ J ∈ X.toRowSetting.Jbig j1, X.toRowSetting.BF ω J

lemma An_ge_one : 1 ≤ X.An := by
  unfold An
  have : 0 < X.toRowSetting.K11 := Real.exp_pos _
  have : (0 : ℝ) < 2 ^ X.toRowSetting.s0 := by positivity
  nlinarith

/-- `π^w(S) = ℓ(S)/∑_{Ω^w} ℓ` off the failure set (§0.2). -/
lemma piw_eq (I : P1DistInputs P n X) {ω : Ω} (hexc : ¬ X.exc ω) (hb : 0 < X.toRowSetting.b ω)
    {S : Finset (Fin X.p)} (hS : S ∈ X.toRowSetting.Omw) :
    X.piw ω S = X.toRowSetting.ell ω S / ∑ S' ∈ X.toRowSetting.Omw, X.toRowSetting.ell ω S' := by
  unfold piw
  rw [I.post_model ω hexc S hS, ENNReal.toReal_ofReal]
  exact div_nonneg (X.toRowSetting.ell_pos I.core hb S).le
    (Finset.sum_nonneg fun S' _ => (X.toRowSetting.ell_pos I.core hb S').le)

lemma piw_nn (ω : Ω) (S : Finset (Fin X.p)) : 0 ≤ X.piw ω S := ENNReal.toReal_nonneg

/-- **(0.2)**: `π^w(S) ≤ ℓ(S)/ℓ(S₀)` when `S₀ ∈ Ω^w`. -/
lemma piw_le (I : P1DistInputs P n X) {ω : Ω} (hexc : ¬ X.exc ω) (hb : 0 < X.toRowSetting.b ω)
    (hS0 : X.toRowSetting.S0 ∈ X.toRowSetting.Omw) {S : Finset (Fin X.p)} (hS : S ∈ X.toRowSetting.Omw) :
    X.piw ω S ≤ X.toRowSetting.ell ω S / X.toRowSetting.ell ω X.toRowSetting.S0 := by
  rw [X.piw_eq I hexc hb hS]
  exact div_le_div_of_nonneg_left (X.toRowSetting.ell_pos I.core hb S).le
    (X.toRowSetting.ell_pos I.core hb _)
    (Finset.single_le_sum (fun S' _ => (X.toRowSetting.ell_pos I.core hb S').le) hS0)

lemma sum_piw_le (I : P1DistInputs P n X) {ω : Ω} (hexc : ¬ X.exc ω) (hb : 0 < X.toRowSetting.b ω) :
    ∑ S ∈ X.toRowSetting.Omw, X.piw ω S ≤ 1 := by
  rw [Finset.sum_congr rfl fun S hS => X.piw_eq I hexc hb hS, ← Finset.sum_div]
  exact div_self_le_one _

/-- **§2.4, Step 4 (deterministic):** `π^w(|S| > d_t) ≤ A_n V`. -/
theorem step4 (I : P1DistInputs P n X) {ω : Ω} (hexc : ¬ X.exc ω) (hb : 0 < X.toRowSetting.b ω)
    (hS0 : X.toRowSetting.S0 ∈ X.toRowSetting.Omw) (j1 : ℕ) :
    ∑ S ∈ X.toRowSetting.Omw.filter (fun S => X.toRowSetting.s0 + j1 < S.card), X.piw ω S ≤
      X.An * X.V ω j1 := by
  classical
  obtain ⟨big, hbig⟩ : ∃ b, b = X.toRowSetting.Omw.filter (fun S => X.toRowSetting.s0 + j1 < S.card) :=
    ⟨_, rfl⟩
  rw [← hbig]
  have hmaps : ∀ S ∈ big, S \ X.toRowSetting.S0 ∈ X.toRowSetting.Jbig j1 := by
    intro S hS
    rw [hbig, Finset.mem_filter] at hS
    have h1 := Finset.card_sdiff_add_card_inter S X.toRowSetting.S0
    have h2 : (S ∩ X.toRowSetting.S0).card ≤ X.toRowSetting.s0 :=
      Finset.card_le_card Finset.inter_subset_right
    have h3 : (S \ X.toRowSetting.S0).card ≤ S.card := Finset.card_le_card Finset.sdiff_subset
    have h4 : S.card ≤ X.toRowSetting.mbar :=
      le_trans (X.toRowSetting.mem_Omw.mp hS.1) (min_le_left _ _)
    have h5 := hS.2
    exact X.toRowSetting.mem_Jbig.mpr ⟨Finset.sdiff_disjoint, by omega, le_trans h3 h4⟩
  -- each term: `π^w(S) ≤ K₁₁ BF_{S∖S₀}`
  have hterm : ∀ S ∈ big, X.piw ω S ≤ X.toRowSetting.K11 * X.toRowSetting.BF ω (S \ X.toRowSetting.S0) := by
    intro S hS
    have hSO : S ∈ X.toRowSetting.Omw := by rw [hbig, Finset.mem_filter] at hS; exact hS.1
    have e : S ∪ X.toRowSetting.S0 = X.toRowSetting.S0 ∪ (S \ X.toRowSetting.S0) := by
      rw [Finset.union_sdiff_self_eq_union, Finset.union_comm]
    calc X.piw ω S ≤ X.toRowSetting.ell ω S / X.toRowSetting.ell ω X.toRowSetting.S0 :=
          X.piw_le I hexc hb hS0 hSO
      _ ≤ X.toRowSetting.K11 * X.toRowSetting.ell ω (S ∪ X.toRowSetting.S0) /
            X.toRowSetting.ell ω X.toRowSetting.S0 :=
          div_le_div_of_nonneg_right (X.toRowSetting.D11_mul I.core hb S)
            (X.toRowSetting.ell_pos I.core hb _).le
      _ = X.toRowSetting.K11 * X.toRowSetting.BF ω (S \ X.toRowSetting.S0) := by
          rw [e, RowSetting.BF, mul_div_assoc]
  have hfib : ∀ J ∈ X.toRowSetting.Jbig j1,
      (big.filter fun S => S \ X.toRowSetting.S0 = J).card ≤ 2 ^ X.toRowSetting.s0 := by
    intro J _
    have hsub : big.filter (fun S => S \ X.toRowSetting.S0 = J) ⊆
        X.toRowSetting.S0.powerset.image (fun R => J ∪ R) := by
      intro S hS
      rw [Finset.mem_filter] at hS
      rw [Finset.mem_image]
      refine ⟨S ∩ X.toRowSetting.S0, Finset.mem_powerset.mpr Finset.inter_subset_right, ?_⟩
      rw [← hS.2, Finset.sdiff_union_inter]
    calc (big.filter fun S => S \ X.toRowSetting.S0 = J).card
        ≤ (X.toRowSetting.S0.powerset.image (fun R => J ∪ R)).card := Finset.card_le_card hsub
      _ ≤ X.toRowSetting.S0.powerset.card := Finset.card_image_le
      _ = 2 ^ X.toRowSetting.s0 := Finset.card_powerset X.toRowSetting.S0
  have hBF0 : ∀ J, 0 ≤ X.toRowSetting.BF ω J := fun J => (X.toRowSetting.BF_pos I.core hb J).le
  have hK0 : 0 < X.toRowSetting.K11 := Real.exp_pos _
  calc ∑ S ∈ big, X.piw ω S
      ≤ ∑ S ∈ big, X.toRowSetting.K11 * X.toRowSetting.BF ω (S \ X.toRowSetting.S0) :=
        Finset.sum_le_sum hterm
    _ = ∑ J ∈ X.toRowSetting.Jbig j1, ∑ S ∈ big.filter (fun S => S \ X.toRowSetting.S0 = J),
          X.toRowSetting.K11 * X.toRowSetting.BF ω (S \ X.toRowSetting.S0) :=
        (Finset.sum_fiberwise_of_maps_to hmaps _).symm
    _ = ∑ J ∈ X.toRowSetting.Jbig j1, ((big.filter fun S => S \ X.toRowSetting.S0 = J).card : ℝ) *
          (X.toRowSetting.K11 * X.toRowSetting.BF ω J) := by
        refine Finset.sum_congr rfl fun J _ => ?_
        have hc : ∀ S ∈ big.filter (fun S => S \ X.toRowSetting.S0 = J),
            X.toRowSetting.K11 * X.toRowSetting.BF ω (S \ X.toRowSetting.S0) =
              X.toRowSetting.K11 * X.toRowSetting.BF ω J := fun S hS => by
          rw [(Finset.mem_filter.mp hS).2]
        rw [Finset.sum_congr rfl hc, Finset.sum_const, nsmul_eq_mul]
    _ ≤ ∑ J ∈ X.toRowSetting.Jbig j1, (2 : ℝ) ^ X.toRowSetting.s0 *
          (X.toRowSetting.K11 * X.toRowSetting.BF ω J) := by
        refine Finset.sum_le_sum fun J hJ => mul_le_mul_of_nonneg_right ?_ ?_
        · exact_mod_cast hfib J hJ
        · exact mul_nonneg hK0.le (hBF0 J)
    _ = 2 ^ X.toRowSetting.s0 * X.toRowSetting.K11 * X.V ω j1 := by
        unfold V; rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun J _ => by ring
    _ ≤ X.An * X.V ω j1 := by
        apply mul_le_mul_of_nonneg_right _ (Finset.sum_nonneg fun J _ => hBF0 J)
        unfold An; linarith

/-- `s₀ log(2p) + (s₀/2) log(n+1) ≤ s₀ log 2 + t` for `t` in (2.1). -/
lemma K11_log (hI : CondI P n) {t : ℝ} (ht0 : P.M0s * Real.log n ≤ t) :
    X.toRowSetting.s0 * Real.log (2 * X.toRowSetting.p) +
        X.toRowSetting.s0 / 2 * Real.log ((n : ℝ) + 1) ≤ X.toRowSetting.s0 * Real.log 2 + t := by
  have hn256 := hI.n_ge_256
  have hn0 : (0 : ℝ) < n := by linarith
  have hn1 : 1 ≤ n := hI.one_le_n
  have hl := hI.log_ge_8
  have hp0 : (0 : ℝ) < X.toRowSetting.p := lt_of_lt_of_le two_pos (by exact_mod_cast X.hp2)
  have h2p : Real.log (2 * X.toRowSetting.p) = Real.log 2 + Real.log X.toRowSetting.p :=
    Real.log_mul (by norm_num) hp0.ne'
  have hlp := X.log_p_le hn1
  have hln1 : Real.log ((n : ℝ) + 1) ≤ 2 * Real.log n := by
    rw [← Real.log_rpow hn0]
    apply Real.log_le_log (by positivity)
    rw [show (2 : ℝ) = ((2 : ℕ) : ℝ) by norm_num, Real.rpow_natCast]
    nlinarith
  have hs0 : (X.toRowSetting.s0 : ℝ) ≤ P.s := by exact_mod_cast X.hS0
  have hM := P.M0s_ge
  have hA := P.A_pos
  have hst : (P.A + 1) * X.toRowSetting.s0 * Real.log n ≤ t := by
    have h1 : (P.A + 1) * (X.toRowSetting.s0 : ℝ) ≤ P.M0s := by
      have := mul_le_mul_of_nonneg_left hs0 (by linarith : (0 : ℝ) ≤ P.A + 1)
      linarith [hM.2.1]
    have := mul_le_mul_of_nonneg_right h1 (by linarith : (0 : ℝ) ≤ Real.log n)
    linarith
  have hs00 : (0 : ℝ) ≤ X.toRowSetting.s0 := Nat.cast_nonneg _
  rw [h2p]
  have e1 := mul_le_mul_of_nonneg_left hlp hs00
  have e2 := mul_le_mul_of_nonneg_left hln1 hs00
  nlinarith

lemma An_le (hI : CondI P n) {t : ℝ} (ht0 : P.M0s * Real.log n ≤ t) :
    X.An ≤ 2 * 4 ^ X.toRowSetting.s0 * Real.exp t := by
  have h := X.K11_log hI ht0
  have h1 : 2 ^ X.toRowSetting.s0 * X.toRowSetting.K11 ≤ 4 ^ X.toRowSetting.s0 * Real.exp t := by
    have p2 : (2 : ℝ) ^ X.toRowSetting.s0 = Real.exp (X.toRowSetting.s0 * Real.log 2) := by
      rw [← Real.log_pow, Real.exp_log (by positivity)]
    have p4 : (4 : ℝ) ^ X.toRowSetting.s0 = Real.exp (X.toRowSetting.s0 * Real.log 4) := by
      rw [← Real.log_pow, Real.exp_log (by positivity)]
    have e1 : (2 : ℝ) ^ X.toRowSetting.s0 * X.toRowSetting.K11 =
        Real.exp (X.toRowSetting.s0 * Real.log 2 + (X.toRowSetting.s0 * Real.log (2 * X.toRowSetting.p) +
          X.toRowSetting.s0 / 2 * Real.log ((n : ℝ) + 1))) := by
      rw [Real.exp_add, ← p2, RowSetting.K11]
    have e2 : (4 : ℝ) ^ X.toRowSetting.s0 * Real.exp t =
        Real.exp (X.toRowSetting.s0 * Real.log 4 + t) := by
      rw [Real.exp_add, ← p4]
    rw [e1, e2]
    apply Real.exp_le_exp.mpr
    have : Real.log 4 = 2 * Real.log 2 := by
      rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.log_pow]; norm_num
    nlinarith
  have h2 : 1 ≤ (4 : ℝ) ^ X.toRowSetting.s0 * Real.exp t := by
    have := one_le_pow₀ (by norm_num : (1 : ℝ) ≤ 4) (n := X.toRowSetting.s0)
    have : 1 ≤ Real.exp t := Real.one_le_exp (by
      obtain ⟨_, _, _, h⟩ := X.t_facts hI ht0; linarith)
    nlinarith
  unfold An; linarith

/-- The event `𝓕₂ = {A_n Υ_{j₁} ≤ e^{-t}}` of Step 5 (an event of the rows alone; `Υ_k` is the superset
statistic `UpsK` of Core, defined off the good event). -/
def F2 (t : ℝ) (ω : Ω) : Prop := X.An * X.toRowSetting.UpsK (P.j1 n t) ω ≤ Real.exp (-t)

set_option maxHeartbeats 800000 in
/-- **§2.4, Step 5 (Markov at power `1/ϰ`):** for `t` in (2.1), `P(𝓕₂ᶜ) ≤ e^{-t}`, from `lemSup_b''` at
`k = j₁` (`ϑ(j₁+1)/(4ϰ) · log n ≥ 4t` by `C_j ϑ/(4ϰ) = 4`) and `4 C_5 e^{-2t} ≤ e^{-t}` (`t ≥ 8 log C_5`). -/
theorem step5 (hI : CondI P n) (I : P1DistInputs P n X) {t : ℝ} (ht0 : P.M0s * Real.log n ≤ t) :
    X.μ {ω | ¬ X.F2 t ω} ≤ ENNReal.ofReal (Real.exp (-t)) := by
  obtain ⟨h16, hst, hs1, ht1⟩ := X.t_facts hI ht0
  have hn0 : (0 : ℝ) < n := by linarith only [hI.n_ge_256]
  have hl := hI.log_ge_8
  have hvk := P.vk_pos
  have hAn := X.An_ge_one
  have hAn0 : 0 < X.An := by linarith only [hAn]
  -- the Markov function `g = Υ_{j₁}^{1/ϰ}`
  obtain ⟨g, hg⟩ : ∃ g : Ω → ℝ≥0∞, g = fun ω =>
      ENNReal.ofReal (X.toRowSetting.UpsK (P.j1 n t) ω ^ (1 / P.vk)) := ⟨_, rfl⟩
  have hgm : Measurable g := by
    rw [hg]
    exact ((X.toRowSetting.UpsK_measurable I.core (P.j1 n t)).pow_const _).ennreal_ofReal
  -- the level `c = (e^{-t}/A_n)^{1/ϰ} ≥ e^{-t}/A_n`
  obtain ⟨x, hx⟩ : ∃ x : ℝ, x = Real.exp (-t) / X.An := ⟨_, rfl⟩
  have hx0 : 0 < x := by rw [hx]; exact div_pos (Real.exp_pos _) hAn0
  have hx1 : x ≤ 1 := by
    rw [hx, div_le_one hAn0]
    exact (Real.exp_le_one_iff.mpr (by linarith only [ht1])).trans hAn
  obtain ⟨c, hc⟩ : ∃ c : ℝ, c = x ^ (1 / P.vk) := ⟨_, rfl⟩
  have hc0 : 0 < c := by rw [hc]; exact Real.rpow_pos_of_pos hx0 _
  have hxc : x ≤ c := by
    rw [hc]
    calc x = x ^ (1 : ℝ) := (Real.rpow_one x).symm
      _ ≤ x ^ (1 / P.vk) :=
          Real.rpow_le_rpow_of_exponent_ge hx0 hx1 (by rw [div_le_one hvk]; exact P.hvk1)
  -- (i) inclusion
  have hsub : {ω | ¬ X.F2 t ω} ⊆ {ω | ENNReal.ofReal c ≤ g ω} := by
    intro ω hω
    have hω' : ¬ (X.An * X.toRowSetting.UpsK (P.j1 n t) ω ≤ Real.exp (-t)) := hω
    have hlt : Real.exp (-t) < X.An * X.toRowSetting.UpsK (P.j1 n t) ω := not_le.mp hω'
    have hxU : x ≤ X.toRowSetting.UpsK (P.j1 n t) ω := by
      rw [hx, div_le_iff₀ hAn0]; linarith only [hlt]
    show ENNReal.ofReal c ≤ g ω
    rw [hg, hc]
    exact ENNReal.ofReal_le_ofReal (Real.rpow_le_rpow hx0.le hxU (div_nonneg zero_le_one hvk.le))
  -- (ii) the integral, by `lemSup_b''` at `k = j₁`
  have hint : ∫⁻ ω, g ω ∂X.μ ≤ ENNReal.ofReal (32 * Real.exp P.rhow * Real.exp (-(4 * t))) := by
    rw [hg]
    refine (X.toRowSetting.lemSup_b'' hI I.core (P.j1 n t)).trans (ENNReal.ofReal_le_ofReal ?_)
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    rw [Real.rpow_def_of_pos hn0]
    apply Real.exp_le_exp.mpr
    rw [mul_neg]
    exact neg_le_neg (P1Dist.four_t_le hI t)
  -- (iii) Markov and the final arithmetic
  have hM := meas_ge_le_lintegral_div hgm.aemeasurable (ENNReal.ofReal_pos.mpr hc0).ne'
    ENNReal.ofReal_ne_top (μ := X.μ)
  have hAnle := X.An_le hI ht0
  have hs04 : (4 : ℝ) ^ X.toRowSetting.s0 ≤ 4 ^ P.s := pow_le_pow_right₀ (by norm_num) X.hS0
  have hC : 64 * (4 : ℝ) ^ P.s * Real.exp P.rhow ≤ Real.exp t := by
    have hC5pos : 0 < P.C5 := by rw [P.C5_eq]; positivity
    have e : 64 * (4 : ℝ) ^ P.s * Real.exp P.rhow = Real.exp (Real.log 4 + Real.log P.C5) := by
      rw [Real.exp_add, Real.exp_log (show (0 : ℝ) < 4 by norm_num), Real.exp_log hC5pos, P.C5_eq]
      ring
    rw [e]
    apply Real.exp_le_exp.mpr
    have hl4 : Real.log 4 ≤ 3 := by
      have := Real.log_le_sub_one_of_pos (show (0 : ℝ) < 4 by norm_num); linarith only [this]
    have hM0 := P.M0s_ge
    have hM1 := mul_le_mul_of_nonneg_left (show (8 : ℝ) ≤ Real.log n from hl)
      (by linarith only [hM0.1] : (0 : ℝ) ≤ P.M0s)
    linarith only [hl4, hM0.1, hM0.2.2, hM1, ht0]
  have hE : Real.exp (-(4 * t)) * Real.exp t * Real.exp t = Real.exp (-t) * Real.exp (-t) := by
    rw [← Real.exp_add, ← Real.exp_add, ← Real.exp_add]; congr 1; ring
  calc X.μ {ω | ¬ X.F2 t ω} ≤ X.μ {ω | ENNReal.ofReal c ≤ g ω} := measure_mono hsub
    _ ≤ (∫⁻ ω, g ω ∂X.μ) / ENNReal.ofReal c := hM
    _ ≤ ENNReal.ofReal (32 * Real.exp P.rhow * Real.exp (-(4 * t))) / ENNReal.ofReal c :=
        ENNReal.div_le_div_right hint _
    _ = ENNReal.ofReal (32 * Real.exp P.rhow * Real.exp (-(4 * t)) / c) :=
        (ENNReal.ofReal_div_of_pos hc0).symm
    _ ≤ ENNReal.ofReal (Real.exp (-t)) := by
        apply ENNReal.ofReal_le_ofReal
        rw [div_le_iff₀ hc0]
        have hx' : Real.exp (-t) * (Real.exp (-t) / X.An) ≤ Real.exp (-t) * c := by
          rw [← hx]; exact mul_le_mul_of_nonneg_left hxc (Real.exp_pos _).le
        refine le_trans ?_ hx'
        rw [← mul_div_assoc, le_div_iff₀ hAn0]
        calc 32 * Real.exp P.rhow * Real.exp (-(4 * t)) * X.An
            ≤ 32 * Real.exp P.rhow * Real.exp (-(4 * t)) * (2 * 4 ^ X.toRowSetting.s0 * Real.exp t) :=
              mul_le_mul_of_nonneg_left hAnle (by positivity)
          _ = (64 * 4 ^ X.toRowSetting.s0 * Real.exp P.rhow) * (Real.exp (-(4 * t)) * Real.exp t) := by
              ring
          _ ≤ Real.exp t * (Real.exp (-(4 * t)) * Real.exp t) := by
              apply mul_le_mul_of_nonneg_right _ (by positivity)
              have h64 : 64 * (4 : ℝ) ^ X.toRowSetting.s0 * Real.exp P.rhow ≤
                  64 * (4 : ℝ) ^ P.s * Real.exp P.rhow :=
                mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hs04 (by norm_num))
                  (Real.exp_pos P.rhow).le
              exact h64.trans hC
          _ = Real.exp (-t) * Real.exp (-t) := by rw [← hE]; ring

/-! ## §2.5 Small far models (deterministic on `ℰ_t`) -/

set_option maxHeartbeats 1600000 in
/-- The core of §2.5: `ν log((2b + Q_S)/(2b + Q_{S₀})) ≥ 3t` for far `S`. -/
theorem far_core (hI : CondI P n) (I : P1DistInputs P n X) {t : ℝ}
    (ht0 : P.M0s * Real.log n ≤ t) (ht2 : t ≤ Real.log n ^ 2) {ω : Ω}
    (hg : X.toRowSetting.good t ω) {S : Finset (Fin X.p)} (hS : S ∈ X.toRowSetting.Omw)
    (hSd : S.card ≤ X.toRowSetting.s0 + P.j1 n t) (hL : P.Lam * t < X.Lk ω S) :
    3 * t ≤ X.toRowSetting.nu * (Real.log (2 * X.toRowSetting.b ω + X.Q ω S) -
      Real.log (2 * X.toRowSetting.b ω + X.Q ω X.toRowSetting.S0)) := by
  obtain ⟨h16, hst, hs1, ht1⟩ := X.t_facts hI ht0
  have T1 := X.toRowSetting.lem2_2 hI I.core ht1 ht2 hg
  have T4 := X.toRowSetting.lem2_2_E4 hI I.core ht0 ht2 hg
  have hn256 := hI.n_ge_256
  have hn0 : (0 : ℝ) < n := by linarith
  have hN : (0 : ℝ) < (n : ℝ) - 1 := by linarith
  obtain ⟨hL32, hL8P, hL8B, hL48⟩ := P.Lam_ge
  have hLam := P.Lam_pos
  have hCx := P.Cx_pos; have hCP := P.CP_pos; have hB := P.B_pos
  have hLt : 0 < P.Lam * t := mul_pos hLam (by linarith)
  have hL0 : 0 ≤ X.Lk ω S := by linarith
  -- `Q_S - Q_{S₀} ≥ 𝖫_S/4 ≥ Λt/4`
  have hcr := T4.E4b S hS hSd
  have hPe := T4.E4a S hS hSd
  have hsq : Real.sqrt (2 * P.Cx * t * X.Lk ω S) ≤ X.Lk ω S / 4 := by
    apply P1D.sqrt_le_of_le_sq (by linarith only [hL0])
    have h32 : 32 * P.Cx * t ≤ X.Lk ω S := by
      linarith only [mul_le_mul_of_nonneg_right hL32 (by linarith only [ht1] : (0 : ℝ) ≤ t), hL]
    have h32' := mul_le_mul_of_nonneg_left h32 hL0
    linarith only [h32']
  have hQS : X.Lk ω S - 2 * (X.Lk ω S / 4) + X.e2 ω - P.CP * t ≤ X.Q ω S := by
    rw [I.core.Qdecomp ω S]
    have := (abs_le.mp (hcr.trans hsq)).1
    have := I.core.eMe_le ω S
    linarith
  have hQ0 : X.Q ω X.toRowSetting.S0 ≤ X.e2 ω + P.B := by
    have h := I.core.D4 ω
    have hE := T1.E0_des.E; have hC := T1.E0_des.C
    have hmt : (X.mu2 ω + X.th2 ω) / n ≤ P.B := by
      rw [div_le_iff₀ hn0, P.B_eq]; linarith only [hE, hC]
    linarith
  have hD : P.Lam * t / 4 ≤ X.Q ω S - X.Q ω X.toRowSetting.S0 := by
    have h1 : P.CP * t ≤ X.Lk ω S / 8 := by
      linarith only [mul_le_mul_of_nonneg_right hL8P (by linarith only [ht1] : (0 : ℝ) ≤ t), hL]
    have h2 : P.B ≤ X.Lk ω S / 8 := by
      linarith only [hL8B, mul_le_mul_of_nonneg_left ht1 hLam.le, hL]
    linarith only [hQS, hQ0, h1, h2, hL]
  -- `0 < 2b + Q_{S₀} ≤ 2N`
  have hb := T1.E2c.1
  have hQ0nn := I.core.Q_nn ω X.toRowSetting.S0
  have hden0 : 0 < 2 * X.toRowSetting.b ω + X.Q ω X.toRowSetting.S0 := by linarith
  have he2 : X.e2 ω ≤ ((n : ℝ) - 1) * (1 + P.eps1Star n) := by
    have he1 := (abs_le.mp T1.E1a).2; have he1b := T1.E1b
    have hε := mul_le_mul_of_nonneg_left (P.eps1_le_eps1Star ht2) hN.le
    linarith only [he1, he1b, hε]
  have hden : 2 * X.toRowSetting.b ω + X.Q ω X.toRowSetting.S0 ≤ 2 * ((n : ℝ) - 1) := by
    have := T1.E2c.2; have := hI.d5; linarith
  -- the ratio
  obtain ⟨u0, hu0⟩ : ∃ u0, u0 = P.Lam * t / (8 * ((n : ℝ) - 1)) := ⟨_, rfl⟩
  have hu00 : 0 ≤ u0 := by rw [hu0]; positivity
  have hu2 : u0 * (2 * ((n : ℝ) - 1)) = P.Lam * t / 4 := by rw [hu0]; field_simp <;> ring
  have hratio : 1 + u0 ≤ (2 * X.toRowSetting.b ω + X.Q ω S) /
      (2 * X.toRowSetting.b ω + X.Q ω X.toRowSetting.S0) := by
    rw [le_div_iff₀ hden0]
    have hu := mul_le_mul_of_nonneg_left hden hu00
    linarith only [hu, hu2, hD]
  have hQSpos : 0 < 2 * X.toRowSetting.b ω + X.Q ω S := by linarith [I.core.Q_nn ω S]
  have hlog : Real.log (1 + u0) ≤ Real.log (2 * X.toRowSetting.b ω + X.Q ω S) -
      Real.log (2 * X.toRowSetting.b ω + X.Q ω X.toRowSetting.S0) := by
    rw [← Real.log_div hQSpos.ne' hden0.ne']
    exact Real.log_le_log (by linarith) hratio
  have hnu1 : (n : ℝ) / 2 ≤ X.toRowSetting.nu := by rw [X.toRowSetting.nu_eq]; linarith
  have hnu2 : ((n : ℝ) - 1) / 2 ≤ X.toRowSetting.nu := by linarith
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hL48' : 48 ≤ P.Lam * Real.log 2 := by
    rw [div_le_iff₀ hl2] at hL48; linarith
  have hlog1 : 0 ≤ Real.log (1 + u0) := Real.log_nonneg (by linarith)
  have hnu0 : 0 ≤ X.toRowSetting.nu := by linarith
  rcases le_or_gt 1 u0 with hu | hu
  · -- `u₀ ≥ 1`: `ν log 2 ≥ (n/2) log 2 ≥ 3t`, by `t ≤ (log n)² ≤ 8n/Λ` and `Λ ≥ 48/log 2`
    have h1 : Real.log 2 ≤ Real.log (1 + u0) := Real.log_le_log (by norm_num) (by linarith)
    have hd4 : t ≤ 8 * (n : ℝ) / P.Lam := ht2.trans hI.d6_lam
    rw [le_div_iff₀ hLam] at hd4
    have h6 : 3 * t ≤ (n : ℝ) / 2 * Real.log 2 := by
      have k1 := mul_le_mul_of_nonneg_right hd4 hl2.le
      have k2 := mul_le_mul_of_nonneg_left hL48' (by linarith : (0 : ℝ) ≤ t)
      linarith only [k1, k2]
    calc 3 * t ≤ (n : ℝ) / 2 * Real.log 2 := h6
      _ ≤ X.toRowSetting.nu * Real.log (1 + u0) := mul_le_mul hnu1 h1 hl2.le hnu0
      _ ≤ _ := mul_le_mul_of_nonneg_left hlog hnu0
  · -- `u₀ < 1`: `log(1 + u₀) ≥ u₀ log 2`
    have h2u : (2 : ℝ) ^ u0 ≤ 1 + u0 := by
      have := rpow_one_add_le_one_add_mul_self (s := 1) (by norm_num) hu00 hu.le
      norm_num at this; linarith
    have h1 : u0 * Real.log 2 ≤ Real.log (1 + u0) := by
      rw [← Real.log_rpow (by norm_num)]; exact Real.log_le_log (by positivity) h2u
    have hnuu : ((n : ℝ) - 1) / 2 * u0 = P.Lam * t / 16 := by rw [hu0]; field_simp <;> ring
    have h3 : 3 * t ≤ ((n : ℝ) - 1) / 2 * u0 * Real.log 2 := by
      rw [hnuu]
      have k2 := mul_le_mul_of_nonneg_left hL48' (by linarith : (0 : ℝ) ≤ t)
      linarith only [k2]
    calc 3 * t ≤ ((n : ℝ) - 1) / 2 * u0 * Real.log 2 := h3
      _ = ((n : ℝ) - 1) / 2 * (u0 * Real.log 2) := by ring
      _ ≤ X.toRowSetting.nu * Real.log (1 + u0) := mul_le_mul hnu2 h1 (by positivity) hnu0
      _ ≤ _ := mul_le_mul_of_nonneg_left hlog hnu0

/-- **§2.5 (far models):** on `ℰ_t`, `π^w(Far) ≤ e^{-t}`. -/
theorem far (hI : CondI P n) (I : P1DistInputs P n X) {t : ℝ}
    (ht0 : P.M0s * Real.log n ≤ t) (ht2 : t ≤ Real.log n ^ 2) {ω : Ω}
    (hg : X.toRowSetting.good t ω) :
    ∑ S ∈ X.toRowSetting.Omw.filter
        (fun S => S.card ≤ X.toRowSetting.s0 + P.j1 n t ∧ P.Lam * t < X.Lk ω S), X.piw ω S ≤
      Real.exp (-t) := by
  obtain ⟨h16, hst, hs1, ht1⟩ := X.t_facts hI ht0
  have T1 := X.toRowSetting.lem2_2 hI I.core ht1 ht2 hg
  have hb := T1.E2c.1
  have hexc : ¬ X.exc ω := T1.E0_des.noexc (by linarith [T1.E2a])
  have hS0 := T1.E0_S0
  have hw0 := I.core.w_pos X.toRowSetting.s0
  obtain ⟨E, hE⟩ : ∃ E, E = Real.exp (X.toRowSetting.s0 / 2 * Real.log ((n : ℝ) + 1) - 3 * t) :=
    ⟨_, rfl⟩
  have hterm : ∀ S ∈ X.toRowSetting.Omw.filter
      (fun S => S.card ≤ X.toRowSetting.s0 + P.j1 n t ∧ P.Lam * t < X.Lk ω S),
      X.piw ω S ≤ X.w S.card / X.w X.toRowSetting.s0 * E := by
    intro S hS
    rw [Finset.mem_filter] at hS
    have hcore := X.far_core hI I ht0 ht2 hg hS.1 hS.2.1 hS.2.2
    refine (X.piw_le I hexc hb hS0 hS.1).trans ?_
    have h1 := X.toRowSetting.ell_pos I.core hb S
    have h2 := X.toRowSetting.ell_pos I.core hb X.toRowSetting.S0
    have hwr := div_pos (I.core.w_pos S.card) hw0
    rw [div_le_iff₀ h2, ← Real.exp_log h1, ← Real.exp_log h2, ← Real.exp_log hwr, hE,
      ← Real.exp_add, ← Real.exp_add]
    apply Real.exp_le_exp.mpr
    rw [X.toRowSetting.log_ell I.core hb, X.toRowSetting.log_ell I.core hb,
      Real.log_div (I.core.w_pos _).ne' hw0.ne']
    have hD0 : Real.log (X.Dd ω X.toRowSetting.S0) ≤ X.toRowSetting.s0 * Real.log ((n : ℝ) + 1) := by
      have := Real.log_le_log (by linarith [I.core.D2a ω X.toRowSetting.S0])
        (I.core.D2b ω X.toRowSetting.S0)
      rwa [Real.log_pow] at this
    have hDS : 0 ≤ Real.log (X.Dd ω S) := Real.log_nonneg (I.core.D2a ω S)
    unfold RowSetting.s0 at hD0 ⊢
    linarith
  have hsumw : ∑ S ∈ X.toRowSetting.Omw.filter
      (fun S => S.card ≤ X.toRowSetting.s0 + P.j1 n t ∧ P.Lam * t < X.Lk ω S), X.w S.card ≤ 1 := by
    rw [← I.core.D3d]
    exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) fun S _ _ => (I.core.w_pos _).le
  have hE0 : 0 ≤ E := by rw [hE]; exact (Real.exp_pos _).le
  have hp0 : (0 : ℝ) < 2 * X.toRowSetting.p := by
    have : (0 : ℝ) < X.toRowSetting.p := lt_of_lt_of_le two_pos (by exact_mod_cast X.hp2)
    linarith
  have h2p : (2 * (X.toRowSetting.p : ℝ)) ^ X.toRowSetting.s0 =
      Real.exp (X.toRowSetting.s0 * Real.log (2 * X.toRowSetting.p)) := by
    rw [← Real.log_pow, Real.exp_log (by positivity)]
  have hlast : 1 / X.w X.toRowSetting.s0 * E ≤ Real.exp (-t) := by
    calc 1 / X.w X.toRowSetting.s0 * E
        ≤ 2 * (2 * (X.toRowSetting.p : ℝ)) ^ X.toRowSetting.s0 * E :=
          mul_le_mul_of_nonneg_right I.core.D3c hE0
      _ = 2 * Real.exp (X.toRowSetting.s0 * Real.log (2 * X.toRowSetting.p) +
            (X.toRowSetting.s0 / 2 * Real.log ((n : ℝ) + 1) - 3 * t)) := by
          rw [h2p, hE, mul_assoc, ← Real.exp_add]
      _ ≤ 2 * Real.exp (X.toRowSetting.s0 * Real.log 2 - 2 * t) := by
          apply mul_le_mul_of_nonneg_left _ (by norm_num)
          apply Real.exp_le_exp.mpr
          have := X.K11_log hI ht0; linarith
      _ = Real.exp (Real.log 2 + (X.toRowSetting.s0 * Real.log 2 - 2 * t)) := by
          rw [Real.exp_add, Real.exp_log (by norm_num)]
      _ ≤ Real.exp (-t) := by
          apply Real.exp_le_exp.mpr
          have hl2 : Real.log 2 ≤ 1 := by
            have := Real.log_le_sub_one_of_pos (show (0 : ℝ) < 2 by norm_num); linarith
          have hl20 : 0 < Real.log 2 := Real.log_pos (by norm_num)
          have hs0 : (X.toRowSetting.s0 : ℝ) ≤ P.s := by exact_mod_cast X.hS0
          have hl8 := hI.log_ge_8
          have hs8 : 8 * (P.s : ℝ) ≤ t := by
            have := mul_le_mul_of_nonneg_left hl8 (Nat.cast_nonneg (α := ℝ) P.s)
            linarith
          have h2s := mul_le_mul_of_nonneg_left hl2 (by positivity : (0 : ℝ) ≤ X.toRowSetting.s0 + 1)
          linarith only [h2s, hs0, hs8, h16, hl8]
  calc _ ≤ ∑ S ∈ X.toRowSetting.Omw.filter
          (fun S => S.card ≤ X.toRowSetting.s0 + P.j1 n t ∧ P.Lam * t < X.Lk ω S),
        X.w S.card / X.w X.toRowSetting.s0 * E := Finset.sum_le_sum hterm
    _ = (∑ S ∈ X.toRowSetting.Omw.filter
          (fun S => S.card ≤ X.toRowSetting.s0 + P.j1 n t ∧ P.Lam * t < X.Lk ω S),
          X.w S.card) * (1 / X.w X.toRowSetting.s0 * E) := by
        rw [Finset.sum_mul]; exact Finset.sum_congr rfl fun S _ => by ring
    _ ≤ 1 * (1 / X.w X.toRowSetting.s0 * E) :=
        mul_le_mul_of_nonneg_right hsumw (mul_nonneg (div_nonneg zero_le_one hw0.le) hE0)
    _ ≤ Real.exp (-t) := by rw [one_mul]; exact hlast

/-! ## §2.6 Good models (deterministic on `ℰ_t`, plus conditional laws of draws) -/

set_option maxHeartbeats 1600000 in
/-- **§2.6:** for every good `S` (`|S| ≤ d_t`, `𝖫_S ≤ Λt`), on `ℰ_t`,
`Π^w(‖μ̂ - μ‖² > C_X t or |v - 1| > C_X √(t/n), S ∣ y) ≤ 3e^{-t} π^w(S)`. -/
theorem good_slice (hI : CondI P n) (I : P1DistInputs P n X) {t : ℝ}
    (ht0 : P.M0s * Real.log n ≤ t) (ht2 : t ≤ Real.log n ^ 2) {ω : Ω}
    (hg : X.toRowSetting.good t ω) {S : Finset (Fin X.p)} (hS : S ∈ X.toRowSetting.Omw)
    (hSd : S.card ≤ X.toRowSetting.s0 + P.j1 n t) (hL : X.Lk ω S ≤ P.Lam * t) :
    X.post ω ({d | X.mdl d = S} ∩
        {d | P.CX * t < X.muErr ω d ∨ P.CX * Real.sqrt (t / n) < |X.vD d - 1|}) ≤
      ENNReal.ofReal (3 * Real.exp (-t) * X.piw ω S) := by
  obtain ⟨h16, hst, hs1, ht1⟩ := X.t_facts hI ht0
  have T1 := X.toRowSetting.lem2_2 hI I.core ht1 ht2 hg
  have T4 := X.toRowSetting.lem2_2_E4 hI I.core ht0 ht2 hg
  have hb := T1.E2c.1
  have hexc : ¬ X.exc ω := T1.E0_des.noexc (by linarith [T1.E2a])
  have hn256 := hI.n_ge_256
  have hn0 : (0 : ℝ) < n := by linarith
  have hl := hI.log_ge_8
  have htn : t ≤ n := by
    have h640 := hI.b_640
    have hK4 : (1 : ℝ) ≤ 640 * P.K ^ 4 := by
      have := one_le_pow₀ (n := 4) P.hK; linarith
    have hK4' := mul_le_mul_of_nonneg_right hK4 (sq_nonneg (Real.log n))
    linarith only [ht2, hK4', h640]
  have hsl := I.mdl_meas S
  have hπ := X.piw_nn ω S
  have hnu : 0 < X.toRowSetting.nu := by rw [X.toRowSetting.nu_eq]; positivity
  have hGm : Measurable (X.GS ω S) := measurable_const.div I.vD_meas
  -- the three tail events
  obtain ⟨A1, hA1⟩ : ∃ A : Set Dr, A = {d | X.mdl d = S} ∩
      {d | X.toRowSetting.nu + Real.sqrt (2 * X.toRowSetting.nu * t) + t ≤ X.GS ω S d} := ⟨_, rfl⟩
  obtain ⟨A2, hA2⟩ : ∃ A : Set Dr, A = {d | X.mdl d = S} ∩
      {d | X.GS ω S d ≤ X.toRowSetting.nu - Real.sqrt (2 * X.toRowSetting.nu * t)} := ⟨_, rfl⟩
  obtain ⟨A3, hA3⟩ : ∃ A : Set Dr, A = {d | X.mdl d = S} ∩
      {d | 2 * (S.card : ℝ) * Real.log 2 + 4 * t ≤ X.chiD ω d} := ⟨_, rfl⟩
  have b1 : X.post ω A1 ≤ ENNReal.ofReal (Real.exp (-t) * X.piw ω S) := by
    rw [hA1]; exact P1D.gamma_upper _ hsl hGm hnu (by linarith) hπ (I.Gup ω hexc S hS)
  have b2 : X.post ω A2 ≤ ENNReal.ofReal (Real.exp (-t) * X.piw ω S) := by
    rw [hA2]; exact P1D.gamma_lower _ hsl hGm hnu (by linarith) hπ (I.Glo ω hexc S hS)
  have b3 : X.post ω A3 ≤ ENNReal.ofReal (Real.exp (-t) * X.piw ω S) := by
    rw [hA3]; exact P1D.chi_tail _ hsl (I.chiD_meas ω) le_rfl hπ (I.chiM ω hexc S hS)
  -- deterministic facts for this `S`
  have hQS := I.core.Q_nn ω S
  obtain ⟨β, hβ⟩ : ∃ β, β = X.toRowSetting.b ω + X.Q ω S / 2 := ⟨_, rfl⟩
  have hβ0 : 0 < β := by rw [hβ]; linarith
  obtain ⟨y, hy⟩ : ∃ y, y = Real.sqrt (t / n) := ⟨_, rfl⟩
  have hy0 : 0 ≤ y := by rw [hy]; exact Real.sqrt_nonneg _
  obtain ⟨r, hr⟩ : ∃ r, r = Real.sqrt (n * t) := ⟨_, rfl⟩
  have hr2 : r ^ 2 = n * t := by rw [hr]; exact Real.sq_sqrt (by positivity)
  have hr1 : 1 ≤ r := by
    rw [hr]; apply P1D.le_sqrt_of_sq_le zero_le_one
    have hnt := mul_le_mul hn256 ht1 zero_le_one (by linarith only [hn256])
    linarith only [hnt]
  have htr : t ≤ r := by
    rw [hr]; apply P1D.le_sqrt_of_sq_le (by linarith only [ht1])
    linarith only [mul_le_mul_of_nonneg_right htn (by linarith only [ht1] : (0 : ℝ) ≤ t)]
  have hyr : y * n = r := by
    rw [hy, hr, mul_comm, P1D.mul_sqrt_div hn0 (by linarith), mul_comm]
  -- `C_v √(t/n) ≤ C_v log n/√n ≤ 1` by (d6)
  have hsqn : 0 < Real.sqrt n := Real.sqrt_pos.mpr hn0
  have hCv : P.Cv * Real.sqrt (t / n) ≤ 1 := by
    have h1 : Real.sqrt (t / n) ≤ Real.log n / Real.sqrt n := by
      apply P1D.sqrt_le_of_le_sq (div_nonneg (by linarith) hsqn.le)
      rw [div_pow, Real.sq_sqrt hn0.le]
      exact div_le_div_of_nonneg_right ht2 hn0.le
    have h2 : P.Cv * (Real.log n / Real.sqrt n) ≤ 1 := by
      rw [← mul_div_assoc, div_le_one hsqn]; exact hI.d6_Cv
    calc P.Cv * Real.sqrt (t / n) ≤ P.Cv * (Real.log n / Real.sqrt n) :=
          mul_le_mul_of_nonneg_left h1 (by linarith [P.Cv_ge])
      _ ≤ 1 := h2
  rw [← hy] at hCv
  have hCv12 := P.Cv_ge
  have hy6 : 6 * y ≤ 1 / 2 := by
    linarith only [mul_le_mul_of_nonneg_right hCv12 hy0, hCv]
  -- scale: `|2β/n - 1| ≤ C_β' √(t/n)`
  have hL0 := I.core.Lk_nn ω S
  have hcr := T4.E4b S hS hSd
  have hPe := T4.E4a S hS hSd
  have hsqrt : Real.sqrt (2 * P.Cx * t * X.Lk ω S) ≤ Real.sqrt (2 * P.Cx * P.Lam) * t := by
    have hCx := P.Cx_pos
    have hLam := P.Lam_pos
    apply P1D.sqrt_le_of_le_sq (by positivity)
    rw [mul_pow, Real.sq_sqrt (by positivity)]
    have hcl := mul_le_mul_of_nonneg_left hL (by positivity : (0 : ℝ) ≤ 2 * P.Cx * t)
    linarith only [hcl]
  have hQe : |X.Q ω S - X.e2 ω| ≤ P.CQ * t := by
    rw [I.core.Qdecomp ω S, P.CQ_eq]
    have h1 := abs_le.mp (hcr.trans hsqrt)
    have h2 := I.core.eMe_nn ω S; have h3 := I.core.eMe_le ω S
    rw [abs_le]; constructor <;> linarith only [h1.1, h1.2, h2, h3, hPe, hL0, hL]
  have hE1 := abs_le.mp T1.E1a
  rw [← hr] at hE1
  have h2b := T1.E2c.2
  have ha : |2 * β / n - 1| ≤ P.Cb * y := by
    rw [show 2 * β / n - 1 = (2 * β - n) / n by field_simp, abs_div, abs_of_pos hn0,
      div_le_iff₀ hn0, mul_assoc, hyr, P.Cb_eq]
    have hQe' := abs_le.mp hQe
    have hK2 : 0 ≤ P.K ^ 2 := by positivity
    have hCQ := P.CQ_pos
    have hbb := P.bbar_pos
    have k1 := mul_le_mul_of_nonneg_left htr hCQ.le
    have k2 := mul_le_mul_of_nonneg_left hr1 hbb.le
    rw [hβ, abs_le]
    constructor <;> linarith only [hQe'.1, hQe'.2, hE1.1, hE1.2, h2b, hb, k1, k2, hr1, hbb]
  -- the window for `v`, from the two Gamma tails
  have hvwin : ∀ d, X.mdl d = S → d ∉ A1 → d ∉ A2 → |X.vD d - 1| ≤ P.Cv * y := by
    intro d hd h1 h2
    have hv := I.vD_pos d
    have hG1 : X.GS ω S d < X.toRowSetting.nu + Real.sqrt (2 * X.toRowSetting.nu * t) + t := by
      by_contra hc; apply h1; rw [hA1]; exact ⟨hd, not_lt.mp hc⟩
    have hG2 : X.toRowSetting.nu - Real.sqrt (2 * X.toRowSetting.nu * t) < X.GS ω S d := by
      by_contra hc; apply h2; rw [hA2]; exact ⟨hd, not_lt.mp hc⟩
    have hGeq : X.GS ω S d * X.vD d = β := by
      unfold GS; rw [← hβ]; exact div_mul_cancel₀ β hv.ne'
    have hs2 : Real.sqrt (2 * X.toRowSetting.nu * t) ≤ 1.5 * r := by
      apply P1D.sqrt_le_of_le_sq (by linarith only [hr1])
      rw [mul_pow, hr2, X.toRowSetting.nu_eq]
      linarith only [mul_le_mul_of_nonneg_right hn256 (by linarith only [ht1] : (0 : ℝ) ≤ t), ht1]
    have h2nu : 2 * X.toRowSetting.nu = n + 0.02 := by rw [X.toRowSetting.nu_eq]; ring
    have hg : |2 * X.GS ω S d / n - 1| ≤ 6 * y := by
      rw [show 2 * X.GS ω S d / n - 1 = (2 * X.GS ω S d - n) / n by field_simp, abs_div,
        abs_of_pos hn0, div_le_iff₀ hn0, mul_assoc, hyr]
      rw [abs_le]; constructor <;> linarith only [hG1, hG2, hs2, h2nu, htr, hr1]
    -- `(v - 1)(2𝖦/n) = (2β/n - 1) - (2𝖦/n - 1)`
    have hkey : (X.vD d - 1) * (2 * X.GS ω S d / n) =
        (2 * β / n - 1) - (2 * X.GS ω S d / n - 1) := by
      rw [← hGeq]; ring
    have hgpos : 1 / 2 ≤ 2 * X.GS ω S d / n := by
      have hg1 := (abs_le.mp hg).1; linarith only [hg1, hy6]
    have habs : |X.vD d - 1| * (2 * X.GS ω S d / n) ≤ (P.Cb + 6) * y := by
      rw [← abs_of_pos (by linarith : (0 : ℝ) < 2 * X.GS ω S d / n), ← abs_mul, hkey]
      have ha' := abs_le.mp ha; have hg' := abs_le.mp hg
      rw [abs_le]; constructor <;> linarith only [ha'.1, ha'.2, hg'.1, hg'.2]
    rw [P.Cv_eq]
    linarith only [mul_le_mul_of_nonneg_left hgpos (abs_nonneg (X.vD d - 1)), habs]
  -- inclusion
  have hsub : {d | X.mdl d = S} ∩
      {d | P.CX * t < X.muErr ω d ∨ P.CX * Real.sqrt (t / n) < |X.vD d - 1|} ⊆ A1 ∪ A2 ∪ A3 := by
    intro d hdd
    obtain ⟨hd, hbad⟩ := hdd
    simp only [Set.mem_setOf_eq] at hd hbad
    by_contra hc
    simp only [Set.mem_union, not_or] at hc
    obtain ⟨⟨h1, h2⟩, h3⟩ := hc
    have hvw := hvwin d hd h1 h2
    have hvle : |X.vD d - 1| ≤ P.CX * y :=
      hvw.trans (mul_le_mul_of_nonneg_right P.CX_ge.2 hy0)
    have hv2 : X.vD d ≤ 2 := by
      have hv1 := (abs_le.mp hvw).2; linarith only [hv1, hCv]
    have hchi : X.chiD ω d < 2 * (S.card : ℝ) * Real.log 2 + 4 * t := by
      by_contra hc; apply h3; rw [hA3]; exact ⟨hd, not_lt.mp hc⟩
    have hcard := X.card_log_le hI ht0 hSd
    have hl2 : Real.log 2 ≤ Real.log n := Real.log_le_log (by norm_num) (by linarith)
    have hchi' : X.chiD ω d ≤ (2 * P.Cd + 4) * t := by
      have hcl : (S.card : ℝ) * Real.log 2 ≤ (S.card : ℝ) * Real.log n :=
        mul_le_mul_of_nonneg_left hl2 (Nat.cast_nonneg _)
      linarith only [hchi, hcl, hcard]
    have hmu := I.muErr_le ω d
    rw [hd] at hmu
    have hctr := I.core.ctr_le ω S
    have hchi0 := I.chiD_nn ω d
    have hvc : X.vD d * X.chiD ω d ≤ 2 * ((2 * P.Cd + 4) * t) :=
      mul_le_mul hv2 hchi' hchi0 (by norm_num)
    have hmuX : X.muErr ω d ≤ P.CX * t := by
      have hcx := mul_le_mul_of_nonneg_right P.CX_ge.1 (by linarith only [ht1] : (0 : ℝ) ≤ t)
      linarith only [hcx, hmu, hvc, hctr, hPe, hL]
    rcases hbad with hb1 | hb2
    · linarith only [hb1, hmuX]
    · rw [← hy] at hb2; linarith only [hb2, hvle]
  calc X.post ω ({d | X.mdl d = S} ∩
        {d | P.CX * t < X.muErr ω d ∨ P.CX * Real.sqrt (t / n) < |X.vD d - 1|})
      ≤ X.post ω (A1 ∪ A2 ∪ A3) := measure_mono hsub
    _ ≤ X.post ω A1 + X.post ω A2 + X.post ω A3 :=
        (measure_union_le _ _).trans (add_le_add (measure_union_le _ _) le_rfl)
    _ ≤ ENNReal.ofReal (Real.exp (-t) * X.piw ω S) + ENNReal.ofReal (Real.exp (-t) * X.piw ω S) +
          ENNReal.ofReal (Real.exp (-t) * X.piw ω S) := by gcongr
    _ = ENNReal.ofReal (3 * Real.exp (-t) * X.piw ω S) := by
        have h0 : 0 ≤ Real.exp (-t) * X.piw ω S := mul_nonneg (Real.exp_pos _).le hπ
        rw [← ENNReal.ofReal_add h0 h0, ← ENNReal.ofReal_add (by positivity) h0]; ring_nf

/-! ## §2.7 Proposition `X^w` (the in-sample core for the size-capped posterior) -/

/-- `Bad_X = {‖μ̂ - μ‖² > C_X t} ∪ {|v - 1| > C_X √(t/n)} ∪ {|S| > d_t}`. -/
def BadX (t : ℝ) (ω : Ω) : Set Dr :=
  {d | P.CX * t < X.muErr ω d ∨ P.CX * Real.sqrt (t / n) < |X.vD d - 1| ∨
    X.toRowSetting.s0 + P.j1 n t < (X.mdl d).card}

/-- **Proposition `X^w`** (`A4:propXw`): for `n ≥ max(n_I, n_c)` and `t` in (2.1), on `ℰ_t ∩ 𝓕₂` the data set
is not a failure and `Π^w(Bad_X ∣ D_n) ≤ 5e^{-t}`; and `P{(ℰ_t ∩ 𝓕₂)ᶜ} ≤ 7e^{-t} + e^{-t} ≤ 10e^{-t}`. -/
theorem propXw (hI : CondI P n) (I : P1DistInputs P n X) {t : ℝ}
    (ht0 : P.M0s * Real.log n ≤ t) (ht2 : t ≤ Real.log n ^ 2) :
    (∀ ω, X.toRowSetting.good t ω → X.F2 t ω →
      ¬ X.exc ω ∧ X.post ω (X.BadX t ω) ≤ ENNReal.ofReal (5 * Real.exp (-t))) ∧
    X.μ {ω | ¬ (X.toRowSetting.good t ω ∧ X.F2 t ω)} ≤ ENNReal.ofReal (10 * Real.exp (-t)) := by
  obtain ⟨h16, hst, hs1, ht1⟩ := X.t_facts hI ht0
  refine ⟨fun ω hg hF => ?_, ?_⟩
  · have T1 := X.toRowSetting.lem2_2 hI I.core ht1 ht2 hg
    have hb := T1.E2c.1
    have hexc : ¬ X.exc ω := T1.E0_des.noexc (by linarith [T1.E2a])
    have hS0 := T1.E0_S0
    refine ⟨hexc, ?_⟩
    have het : 0 ≤ Real.exp (-t) := (Real.exp_pos _).le
    -- per-model bound
    obtain ⟨φ, hφ⟩ : ∃ φ : Finset (Fin X.p) → ℝ, φ = fun S =>
        if X.toRowSetting.s0 + P.j1 n t < S.card then X.piw ω S
        else if P.Lam * t < X.Lk ω S then X.piw ω S
        else 3 * Real.exp (-t) * X.piw ω S := ⟨_, rfl⟩
    have hslice : ∀ S ∈ X.toRowSetting.Omw,
        X.post ω ({d | X.mdl d = S} ∩ X.BadX t ω) ≤ ENNReal.ofReal (φ S) := by
      intro S hS
      have hpS : X.post ω {d | X.mdl d = S} = ENNReal.ofReal (X.piw ω S) := by
        unfold piw; rw [I.post_model ω hexc S hS, ENNReal.toReal_ofReal]
        exact div_nonneg (X.toRowSetting.ell_pos I.core hb S).le
          (Finset.sum_nonneg fun S' _ => (X.toRowSetting.ell_pos I.core hb S').le)
      rw [hφ]
      simp only
      split_ifs with h1 h2
      · exact (measure_mono Set.inter_subset_left).trans hpS.le
      · exact (measure_mono Set.inter_subset_left).trans hpS.le
      · refine le_trans (measure_mono ?_) (X.good_slice hI I ht0 ht2 hg hS (not_lt.mp h1)
          (not_lt.mp h2))
        intro d hdd
        obtain ⟨hd, hbad⟩ := hdd
        simp only [Set.mem_setOf_eq] at hd
        simp only [BadX, Set.mem_setOf_eq] at hbad
        refine ⟨hd, ?_⟩
        rcases hbad with hb1 | hb2 | hb3
        · exact Or.inl hb1
        · exact Or.inr hb2
        · exfalso; rw [hd] at hb3; exact h1 hb3
    -- the sum of `φ`
    have hpt : ∀ S ∈ X.toRowSetting.Omw,
        φ S ≤ (if X.toRowSetting.s0 + P.j1 n t < S.card then X.piw ω S else 0) +
          (if S.card ≤ X.toRowSetting.s0 + P.j1 n t ∧ P.Lam * t < X.Lk ω S then X.piw ω S else 0) +
          3 * Real.exp (-t) * X.piw ω S := by
      intro S _
      have hπ := X.piw_nn ω S
      have h3 : 0 ≤ 3 * Real.exp (-t) * X.piw ω S := by positivity
      rw [hφ]
      by_cases h1 : X.toRowSetting.s0 + P.j1 n t < S.card
      · have h1' : ¬ (S.card ≤ X.toRowSetting.s0 + P.j1 n t ∧ P.Lam * t < X.Lk ω S) :=
          fun h => absurd h.1 (not_le.mpr h1)
        simp only [if_pos h1, if_neg h1']
        linarith
      · by_cases h2 : P.Lam * t < X.Lk ω S
        · have h2' : S.card ≤ X.toRowSetting.s0 + P.j1 n t ∧ P.Lam * t < X.Lk ω S :=
            ⟨not_lt.mp h1, h2⟩
          simp only [if_neg h1, if_pos h2, if_pos h2']
          linarith
        · have h2' : ¬ (S.card ≤ X.toRowSetting.s0 + P.j1 n t ∧ P.Lam * t < X.Lk ω S) :=
            fun h => h2 h.2
          simp only [if_neg h1, if_neg h2, if_neg h2']
          linarith
    -- large models: Step 4, then `V ≤ Υ_{j₁}` (`lemSup_a`, `t ≤ (j₁ + 1) log n`), then `𝓕₂`
    have hbig := X.step4 I hexc hb hS0 (P.j1 n t)
    have hk : t ≤ ((P.j1 n t : ℝ) + 1) * Real.log n := P1Dist.t_le_j1 hI (by linarith)
    have hV : X.V ω (P.j1 n t) ≤ X.toRowSetting.UpsK (P.j1 n t) ω :=
      X.toRowSetting.lemSup_a hI I.core (P.j1 n t) ht1 ht2 hk hg
    have hF' : X.An * X.toRowSetting.UpsK (P.j1 n t) ω ≤ Real.exp (-t) := hF
    have hAn0 : 0 ≤ X.An := by linarith [X.An_ge_one]
    have hbig' := hbig.trans ((mul_le_mul_of_nonneg_left hV hAn0).trans hF')
    have hfar := X.far hI I ht0 ht2 hg
    have hall := X.sum_piw_le I hexc hb
    have hφsum : ∑ S ∈ X.toRowSetting.Omw, φ S ≤ 5 * Real.exp (-t) := by
      have hsplit : ∑ S ∈ X.toRowSetting.Omw,
            ((if X.toRowSetting.s0 + P.j1 n t < S.card then X.piw ω S else 0) +
            (if S.card ≤ X.toRowSetting.s0 + P.j1 n t ∧ P.Lam * t < X.Lk ω S then X.piw ω S else 0) +
            3 * Real.exp (-t) * X.piw ω S) =
          ∑ S ∈ X.toRowSetting.Omw.filter (fun S => X.toRowSetting.s0 + P.j1 n t < S.card), X.piw ω S +
          ∑ S ∈ X.toRowSetting.Omw.filter
            (fun S => S.card ≤ X.toRowSetting.s0 + P.j1 n t ∧ P.Lam * t < X.Lk ω S), X.piw ω S +
          3 * Real.exp (-t) * ∑ S ∈ X.toRowSetting.Omw, X.piw ω S := by
        rw [Finset.sum_add_distrib, Finset.sum_add_distrib, Finset.sum_filter, Finset.sum_filter,
          Finset.mul_sum]
      have h3 := mul_le_mul_of_nonneg_left hall (by positivity : (0 : ℝ) ≤ 3 * Real.exp (-t))
      calc ∑ S ∈ X.toRowSetting.Omw, φ S ≤ _ := Finset.sum_le_sum hpt
        _ = _ := hsplit
        _ ≤ 5 * Real.exp (-t) := by linarith [hbig', hfar, h3]
    have hφ0 : ∀ S, 0 ≤ φ S := by
      intro S; have hπ := X.piw_nn ω S; rw [hφ]; simp only
      split_ifs <;> positivity
    have hcover : X.BadX t ω ⊆ {d | X.mdl d ∉ X.toRowSetting.Omw} ∪
        ⋃ S ∈ X.toRowSetting.Omw, ({d | X.mdl d = S} ∩ X.BadX t ω) := by
      intro d hd
      by_cases hm : X.mdl d ∈ X.toRowSetting.Omw
      · right; simp only [Set.mem_iUnion]; exact ⟨X.mdl d, hm, rfl, hd⟩
      · left; exact hm
    calc X.post ω (X.BadX t ω) ≤ X.post ω {d | X.mdl d ∉ X.toRowSetting.Omw} +
          X.post ω (⋃ S ∈ X.toRowSetting.Omw, ({d | X.mdl d = S} ∩ X.BadX t ω)) :=
          (measure_mono hcover).trans (measure_union_le _ _)
      _ ≤ 0 + ∑ S ∈ X.toRowSetting.Omw, X.post ω ({d | X.mdl d = S} ∩ X.BadX t ω) := by
          rw [I.post_out ω hexc]; exact add_le_add le_rfl (measure_biUnion_finset_le _ _)
      _ ≤ 0 + ∑ S ∈ X.toRowSetting.Omw, ENNReal.ofReal (φ S) :=
          add_le_add le_rfl (Finset.sum_le_sum hslice)
      _ = ENNReal.ofReal (∑ S ∈ X.toRowSetting.Omw, φ S) := by
          rw [zero_add, ENNReal.ofReal_sum_of_nonneg fun S _ => hφ0 S]
      _ ≤ ENNReal.ofReal (5 * Real.exp (-t)) := ENNReal.ofReal_le_ofReal hφsum
  · have h1 := X.toRowSetting.lem2_1 hI I.core ht1 ht2
    have h2 := X.step5 hI I ht0
    have hsub : {ω | ¬ (X.toRowSetting.good t ω ∧ X.F2 t ω)} ⊆
        {ω | ¬ X.toRowSetting.good t ω} ∪ {ω | ¬ X.F2 t ω} := by
      intro ω hω
      simp only [Set.mem_setOf_eq, not_and] at hω
      by_cases hg : X.toRowSetting.good t ω
      · right; exact hω hg
      · left; exact hg
    have het : 0 ≤ Real.exp (-t) := (Real.exp_pos _).le
    calc X.μ {ω | ¬ (X.toRowSetting.good t ω ∧ X.F2 t ω)}
        ≤ X.μ {ω | ¬ X.toRowSetting.good t ω} + X.μ {ω | ¬ X.F2 t ω} :=
          (measure_mono hsub).trans (measure_union_le _ _)
      _ ≤ ENNReal.ofReal (7 * Real.exp (-t)) + ENNReal.ofReal (Real.exp (-t)) := add_le_add h1 h2
      _ = ENNReal.ofReal (7 * Real.exp (-t) + Real.exp (-t)) :=
          (ENNReal.ofReal_add (by positivity) het).symm
      _ ≤ ENNReal.ofReal (10 * Real.exp (-t)) :=
          ENNReal.ofReal_le_ofReal (by linarith only [het])

/-! ## §2.8 The window inequality and the proof of Part I(i) -/

/-- **The window inequality** (D8 + `E₂(q)`): on `ℰ_t`, a draw in `Ω^w` outside `Bad_X` has
`d_H(f, f₀) ≤ C_⋆ √(t/n)`; that is, `{d_H(f, f₀) > C_⋆√(t/n)} ⊆ Bad_X`. -/
theorem window (hI : CondI P n) (I : P1DistInputs P n X) {t : ℝ} (ht1 : 1 ≤ t)
    (ht2 : t ≤ Real.log n ^ 2) {ω : Ω} (hg : X.toRowSetting.good t ω) {d : Dr}
    (hd : X.mdl d ∈ X.toRowSetting.Omw) (hbad : d ∉ X.BadX t ω) :
    X.dH ω d ≤ P.Cst * Real.sqrt (t / n) := by
  have T1 := X.toRowSetting.lem2_2 hI I.core ht1 ht2 hg
  have hn0 : (0 : ℝ) < n := by have := hI.n_ge_256; linarith
  have hD8 := I.D8 (P.dn n) ω hI.b_d T1.E0_E3 d hd
  simp only [BadX, Set.mem_setOf_eq, not_or, not_lt] at hbad
  obtain ⟨hmu, hv, -⟩ := hbad
  have hCX := P.CX_pos
  have hy2 : Real.sqrt (t / n) ^ 2 = t / n := Real.sq_sqrt (by positivity)
  have hv2 : (X.vD d - 1) ^ 2 ≤ P.CX ^ 2 * (t / n) := by
    rw [← sq_abs, ← hy2, ← mul_pow]
    exact pow_le_pow_left₀ (abs_nonneg _) hv 2
  have heb := T1.E1c
  have hmun : X.muErr ω d / n ≤ P.CX * t / n := div_le_div_of_nonneg_right hmu hn0.le
  have hsq : X.dH ω d ^ 2 ≤ P.Cst ^ 2 * (t / n) := by
    rw [P.Cst_sq]
    have e1 : 2 * P.K ^ 2 * t / n = 2 * P.K ^ 2 * (t / n) := by ring
    have e2 : P.CX * t / n = P.CX * (t / n) := by ring
    rw [e1] at heb; rw [e2] at hmun
    nlinarith
  calc X.dH ω d = Real.sqrt (X.dH ω d ^ 2) := (Real.sqrt_sq (I.dH_nn ω d)).symm
    _ ≤ Real.sqrt (P.Cst ^ 2 * (t / n)) := Real.sqrt_le_sqrt hsq
    _ = P.Cst * Real.sqrt (t / n) := by
        rw [Real.sqrt_mul (sq_nonneg _), Real.sqrt_sq P.Cst_pos.le]

end RedSetting

/-- **Corollary 2G, Part I(i) in reduced units** (`A4_cor2g_part1.tex` §2.8): with `c_H = p1_cH` and
`M₀ = p1_M0`, for every `M ≥ M₀` there is `n₀(M)` such that for every `n ≥ n₀(M)` and every reduced problem at `n`
(any data space, draw space, measure, dimension, support and cap) satisfying the inputs,
`P*[Π^w{d_H(f, f₀) > ε_n ∣ D_n} > n^{-c_H M}] ≤ n^{-c_H M}` (failures counted as failures). `n₀(M)` depends only
on `M` and the parameters `(s, A, L, c_ψ, κ̄, K, ϰ, c_w)`; the onset `n_c` of A4, A5, (R2) at the window enters
through the inputs. -/
theorem cor2g_part1_dist_reduced (P : P1Par) :
    0 < P.cH ∧ 1 ≤ P.M0 ∧ P.cH = p1_cH P.A P.cψ P.κbar P.K P.vk ∧
      P.M0 = p1_M0 P.s P.A P.cψ P.κbar P.K P.vk ∧
    ∀ M : ℝ, P.M0 ≤ M → ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
      ∀ {Ω : Type*} [MeasurableSpace Ω] {Dr : Type*} [MeasurableSpace Dr]
        {μ : Measure Ω} {p : ℕ} {S0 : Finset (Fin p)} {mbar : ℕ}
        (X : RedSetting P n Ω Dr μ p S0 mbar), P1DistInputs P n X →
        μ {ω | X.exc ω ∨
            (n : ℝ) ^ (-(P.cH * M)) < (X.post ω {d | epsN M n < X.dH ω d}).toReal}
          ≤ ENNReal.ofReal ((n : ℝ) ^ (-(P.cH * M))) := by
  refine ⟨P.cH_pos, P.one_le_M0, rfl, rfl, fun M hM => ?_⟩
  obtain ⟨nI, hnI⟩ := P.exists_nI
  have hCst := P.Cst_pos
  have hcH := P.cH_pos
  have hM1 : 1 ≤ M := P.one_le_M0.trans hM
  refine ⟨max nI (max ⌈Real.exp (M / P.Cst ^ 2)⌉₊ ⌈(10 : ℝ) ^ (1 / (3 * P.cH))⌉₊), ?_⟩
  intro n hn Ω _ Dr _ μ p S0 mbar X I
  have hnI' : nI ≤ n := le_trans (le_max_left _ _) hn
  have hn2 : ⌈Real.exp (M / P.Cst ^ 2)⌉₊ ≤ n :=
    le_trans (le_trans (le_max_left _ _) (le_max_right _ _)) hn
  have hn3 : ⌈(10 : ℝ) ^ (1 / (3 * P.cH))⌉₊ ≤ n :=
    le_trans (le_trans (le_max_right _ _) (le_max_right _ _)) hn
  have hI : CondI P n := hnI n hnI'
  have hn256 := hI.n_ge_256
  have hn0 : (0 : ℝ) < n := by linarith
  have hl := hI.log_ge_8
  have hCst2 : 0 < P.Cst ^ 2 := by positivity
  obtain ⟨t, ht⟩ : ∃ t, t = M * Real.log n / P.Cst ^ 2 := ⟨_, rfl⟩
  have hlogM : M / P.Cst ^ 2 ≤ Real.log n := by
    have h1 : Real.exp (M / P.Cst ^ 2) ≤ n := le_trans (Nat.le_ceil _) (by exact_mod_cast hn2)
    have := Real.log_le_log (Real.exp_pos _) h1
    rwa [Real.log_exp] at this
  have ht0 : P.M0s * Real.log n ≤ t := by
    have h1 : P.Cst ^ 2 * P.M0s ≤ M := le_trans (le_max_right _ _) hM
    rw [ht, le_div_iff₀ hCst2]
    have := mul_le_mul_of_nonneg_right h1 (by linarith : (0 : ℝ) ≤ Real.log n)
    nlinarith
  have ht2 : t ≤ Real.log n ^ 2 := by
    rw [ht, show M * Real.log n / P.Cst ^ 2 = M / P.Cst ^ 2 * Real.log n by ring,
      show Real.log n ^ 2 = Real.log n * Real.log n by ring]
    exact mul_le_mul_of_nonneg_right hlogM (by linarith)
  obtain ⟨hprop, hμ⟩ := X.propXw hI I ht0 ht2
  obtain ⟨h16, hst, hs1, ht1⟩ := X.t_facts hI ht0
  -- `e^{-t} = n^{-4 c_H M}` and `10 n^{-4c_H M} ≤ n^{-c_H M}`
  have hexpt : Real.exp (-t) = (n : ℝ) ^ (-(4 * P.cH * M)) := by
    rw [Real.rpow_def_of_pos hn0, ht, P.cH_eq]
    congr 1; field_simp <;> ring
  have hlog10 : Real.log 10 ≤ 3 * P.cH * M * Real.log n := by
    have h1 : (10 : ℝ) ^ (1 / (3 * P.cH)) ≤ n := le_trans (Nat.le_ceil _) (by exact_mod_cast hn3)
    have h2 := Real.log_le_log (by positivity) h1
    rw [Real.log_rpow (by norm_num)] at h2
    have h3 : Real.log 10 ≤ 3 * P.cH * Real.log n := by
      rw [div_mul_eq_mul_div, one_mul, div_le_iff₀ (by positivity)] at h2; linarith
    have h4 : 3 * P.cH * Real.log n ≤ 3 * P.cH * M * Real.log n := by
      have : 0 ≤ 3 * P.cH * Real.log n := by positivity
      nlinarith
    linarith
  have h10 : 10 * Real.exp (-t) ≤ (n : ℝ) ^ (-(P.cH * M)) := by
    rw [hexpt, Real.rpow_def_of_pos hn0, Real.rpow_def_of_pos hn0]
    have e10 : (10 : ℝ) * Real.exp (Real.log n * -(4 * P.cH * M)) =
        Real.exp (Real.log 10 + Real.log n * -(4 * P.cH * M)) := by
      rw [Real.exp_add, Real.exp_log (by norm_num)]
    rw [e10]
    apply Real.exp_le_exp.mpr
    nlinarith
  have h5 : 5 * Real.exp (-t) ≤ (n : ℝ) ^ (-(P.cH * M)) := by
    have := Real.exp_pos (-t); linarith
  -- the bad set is inside `(ℰ_t ∩ 𝓕₂)ᶜ`
  have heps : P.Cst * Real.sqrt (t / n) = epsN M n := by
    unfold epsN
    have e : M * Real.log n / n = P.Cst ^ 2 * (t / n) := by rw [ht]; field_simp
    rw [e, Real.sqrt_mul (sq_nonneg _), Real.sqrt_sq hCst.le]
  have hsub : {ω | X.exc ω ∨
      (n : ℝ) ^ (-(P.cH * M)) < (X.post ω {d | epsN M n < X.dH ω d}).toReal} ⊆
      {ω | ¬ (X.toRowSetting.good t ω ∧ X.F2 t ω)} := by
    intro ω hω
    simp only [Set.mem_setOf_eq] at hω ⊢
    rintro ⟨hg, hF⟩
    obtain ⟨hexc, hbad⟩ := hprop ω hg hF
    have hcov : {d | epsN M n < X.dH ω d} ⊆ {d | X.mdl d ∉ X.toRowSetting.Omw} ∪ X.BadX t ω := by
      intro d hd
      simp only [Set.mem_setOf_eq] at hd
      by_contra hc
      simp only [Set.mem_union, not_or, Set.mem_setOf_eq, not_not] at hc
      have := X.window hI I ht1 ht2 hg hc.1 hc.2
      rw [heps] at this
      exact absurd hd (not_lt.mpr this)
    have hpost : X.post ω {d | epsN M n < X.dH ω d} ≤ ENNReal.ofReal (5 * Real.exp (-t)) := by
      calc X.post ω {d | epsN M n < X.dH ω d}
          ≤ X.post ω ({d | X.mdl d ∉ X.toRowSetting.Omw} ∪ X.BadX t ω) := measure_mono hcov
        _ ≤ X.post ω {d | X.mdl d ∉ X.toRowSetting.Omw} + X.post ω (X.BadX t ω) :=
            measure_union_le _ _
        _ ≤ 0 + ENNReal.ofReal (5 * Real.exp (-t)) := by
            rw [I.post_out ω hexc]; exact add_le_add le_rfl hbad
        _ = ENNReal.ofReal (5 * Real.exp (-t)) := zero_add _
    have hreal : (X.post ω {d | epsN M n < X.dH ω d}).toReal ≤ 5 * Real.exp (-t) :=
      ENNReal.toReal_le_of_le_ofReal (by positivity) hpost
    rcases hω with h | h
    · exact hexc h
    · linarith
  calc μ {ω | X.exc ω ∨
        (n : ℝ) ^ (-(P.cH * M)) < (X.post ω {d | epsN M n < X.dH ω d}).toReal}
      ≤ X.μ {ω | ¬ (X.toRowSetting.good t ω ∧ X.F2 t ω)} := measure_mono hsub
    _ ≤ ENNReal.ofReal (10 * Real.exp (-t)) := hμ
    _ ≤ ENNReal.ofReal ((n : ℝ) ^ (-(P.cH * M))) := ENNReal.ofReal_le_ofReal h10

end Cor2G
end SmcBvs
