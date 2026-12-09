import Mathlib
import SmcBvs.Probability.Gaussian

/-!
# Corollary 2G: route-independent probability and analysis helpers

Source: `Theory_work/Dept/b1/COR2G.md` §1.1 (Lemma B, nets), §5.1 (Householder reflection),
§5.2 eq. (5.2) (Gamma bounds) and §5.4 (Hoeffding's lemma and inequality).

Contents (all fully proved, no placeholders and no new axioms):

* **Lemma B** (sub-Gaussian squares and means; `c ≥ 1`, `E e^{tX} ≤ e^{c²t²/2}`):
  `subg_sq_mgf` (a), `subg_sq_mgf_quarter` (a at `λ = 1/(4c²)`, value `√2`),
  `subg_sq_mean_tail` (b), `subg_mean_tail` (c).
* **Nets**: `exists_sphere_net` (volumetric `(1 + 2/ρ)^d` bound),
  `sym_quad_le_of_quarter_net`, `vec_norm_le_of_half_net`.
* **Hoeffding**: `hoeffding_mgf` (lemma), `hoeffding_iid_tail` (inequality).
* **Gamma**: `gamma_bounds` (`e^{-1/2} √z z^z e^{-z} ≤ Γ(z+1) ≤ 8 √z z^z e^{-z}`, `z ≥ 1`),
  `log_one_add_sub_ge` (`-u² ≤ log(1+u) - u` for `|u| ≤ 1/2`).
* **Householder**: `householderMat`, `householderMat_orth`, `householderMat_mulVec`,
  `measurable_householderMat`.

The i.i.d. tails are stated for `Measure.pi (fun _ : Fin n => μ)`; they go through the generic
Chernoff bound `pi_sum_ge_le` (Fubini for products, `integral_fintype_prod_eq_pow`).
-/

set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

noncomputable section
open MeasureTheory ProbabilityTheory Real Set Matrix

namespace SmcBvs.Cor2G

/-! ## 1. Elementary real inequalities -/

section RealIneq

/-- `log (1 + s) - s + s²/2` is monotone on `(-1, ∞)` (its derivative is `s²/(1+s)`). -/
lemma gp_logAux_mono :
    MonotoneOn (fun s : ℝ => Real.log (1 + s) - s + s ^ 2 / 2) (Ioi (-1)) := by
  apply monotoneOn_of_deriv_nonneg (convex_Ioi (-1))
  · intro s hs
    have : (1 + s) ≠ 0 := by have : (-1 : ℝ) < s := hs; linarith
    exact (ContinuousAt.continuousWithinAt (by fun_prop (disch := assumption)))
  · intro s hs
    rw [interior_Ioi] at hs
    have : (1 + s) ≠ 0 := by have : (-1 : ℝ) < s := hs; linarith
    exact (DifferentiableAt.differentiableWithinAt (by fun_prop (disch := assumption)))
  · intro s hs
    rw [interior_Ioi] at hs
    have hs' : (-1 : ℝ) < s := hs
    have h1 : (1 + s) ≠ 0 := by linarith
    have hd : HasDerivAt (fun s : ℝ => Real.log (1 + s) - s + s ^ 2 / 2)
        (1 / (1 + s) - 1 + s) s := by
      have := (((hasDerivAt_id s).const_add 1).log h1).sub (hasDerivAt_id s)
        |>.add ((hasDerivAt_pow 2 s).div_const 2)
      refine HasDerivAt.congr_deriv this ?_
      simp
    rw [hd.deriv]
    have hpos : 0 < 1 + s := by linarith
    have : 1 / (1 + s) - 1 + s = s ^ 2 / (1 + s) := by field_simp <;> ring
    rw [this]
    positivity

/-- For `-1 < u ≤ 0`: `log (1 + u) ≤ u - u²/2`. -/
lemma gp_log_one_add_le_of_nonpos {u : ℝ} (hu1 : -1 < u) (hu0 : u ≤ 0) :
    Real.log (1 + u) ≤ u - u ^ 2 / 2 := by
  have := gp_logAux_mono (mem_Ioi.mpr hu1) (mem_Ioi.mpr (by norm_num : (-1 : ℝ) < 0)) hu0
  simp only [add_zero, Real.log_one, sub_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
    zero_pow, zero_div] at this
  linarith

/-- For `0 ≤ u`: `u - u²/2 ≤ log (1 + u)`. -/
lemma gp_log_one_add_ge_of_nonneg {u : ℝ} (hu : 0 ≤ u) :
    u - u ^ 2 / 2 ≤ Real.log (1 + u) := by
  have := gp_logAux_mono (mem_Ioi.mpr (by norm_num : (-1 : ℝ) < 0))
    (mem_Ioi.mpr (by linarith : (-1 : ℝ) < u)) hu
  simp only [add_zero, Real.log_one, sub_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
    zero_pow, zero_div] at this
  linarith

/-- For `-1 < u ≤ 1`: `log (1 + u) ≤ u - u²/4`. -/
lemma gp_log_one_add_le_quarter {u : ℝ} (hu1 : -1 < u) (hu : u ≤ 1) :
    Real.log (1 + u) ≤ u - u ^ 2 / 4 := by
  rcases le_or_gt u 0 with h0 | h0
  · have := gp_log_one_add_le_of_nonpos hu1 h0
    nlinarith [sq_nonneg u]
  · -- `φ s = log (1+s) - s + s²/4` is antitone on `[0,1]`
    have hanti : AntitoneOn (fun s : ℝ => Real.log (1 + s) - s + s ^ 2 / 4) (Icc 0 1) := by
      apply antitoneOn_of_deriv_nonpos (convex_Icc 0 1)
      · intro s hs
        have : (1 + s) ≠ 0 := by have : (0 : ℝ) ≤ s := hs.1; linarith
        exact (ContinuousAt.continuousWithinAt (by fun_prop (disch := assumption)))
      · intro s hs
        rw [interior_Icc] at hs
        have : (1 + s) ≠ 0 := by have : (0 : ℝ) < s := hs.1; linarith
        exact (DifferentiableAt.differentiableWithinAt (by fun_prop (disch := assumption)))
      · intro s hs
        rw [interior_Icc] at hs
        have h1 : (1 + s) ≠ 0 := by linarith [hs.1]
        have hd : HasDerivAt (fun s : ℝ => Real.log (1 + s) - s + s ^ 2 / 4)
            (1 / (1 + s) - 1 + s / 2) s := by
          have := (((hasDerivAt_id s).const_add 1).log h1).sub (hasDerivAt_id s)
            |>.add ((hasDerivAt_pow 2 s).div_const 4)
          refine HasDerivAt.congr_deriv this ?_
          (try simp only [id]) <;> (try norm_num) <;> (try field_simp) <;> ring
        rw [hd.deriv]
        have hpos : 0 < 1 + s := by linarith [hs.1]
        have : 1 / (1 + s) - 1 + s / 2 = s * (s - 1) / (2 * (1 + s)) := by field_simp <;> ring
        rw [this]
        apply div_nonpos_of_nonpos_of_nonneg _ (by positivity)
        exact mul_nonpos_of_nonneg_of_nonpos hs.1.le (by linarith [hs.2])
    have := hanti (left_mem_Icc.mpr zero_le_one) ⟨h0.le, hu⟩ h0.le
    simp only [add_zero, Real.log_one, sub_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
      zero_pow, zero_div] at this
    linarith

/-- For `1 ≤ u`: `log (1 + u) ≤ 3u/4`. -/
lemma gp_log_one_add_le_three_quarter {u : ℝ} (hu : 1 ≤ u) :
    Real.log (1 + u) ≤ 3 * u / 4 := by
  have hmono : MonotoneOn (fun s : ℝ => 3 * s / 4 - Real.log (1 + s)) (Ici 1) := by
    apply monotoneOn_of_deriv_nonneg (convex_Ici 1)
    · intro s hs
      have : (1 + s) ≠ 0 := by have : (1 : ℝ) ≤ s := hs; linarith
      exact (ContinuousAt.continuousWithinAt (by fun_prop (disch := assumption)))
    · intro s hs
      rw [interior_Ici] at hs
      have : (1 + s) ≠ 0 := by have : (1 : ℝ) < s := hs; linarith
      exact (DifferentiableAt.differentiableWithinAt (by fun_prop (disch := assumption)))
    · intro s hs
      rw [interior_Ici] at hs
      have hs' : (1 : ℝ) < s := hs
      have h1 : (1 + s) ≠ 0 := by linarith
      have hd : HasDerivAt (fun s : ℝ => 3 * s / 4 - Real.log (1 + s))
          (3 / 4 - 1 / (1 + s)) s := by
        have := (((hasDerivAt_id s).const_mul 3).div_const 4).sub
          (((hasDerivAt_id s).const_add 1).log h1)
        refine HasDerivAt.congr_deriv this ?_
        (try simp only [id]) <;> (try norm_num) <;> (try field_simp) <;> ring
      rw [hd.deriv]
      have hpos : 0 < 1 + s := by linarith
      have : 1 / (1 + s) ≤ 1 / 2 := by
        rw [div_le_div_iff₀ hpos (by norm_num)]; linarith
      linarith
  have h := hmono (mem_Ici.mpr le_rfl) (mem_Ici.mpr hu) hu
  simp only at h
  have hl2 : Real.log (1 + 1) < 3 / 4 := by
    have := Real.log_two_lt_d9
    norm_num at this ⊢
    linarith
  linarith

/-- (`COR2G.md` §5.3) For `|u| ≤ 1/2`: `-u² ≤ log (1 + u) - u`. -/
theorem log_one_add_sub_ge {u : ℝ} (hu : |u| ≤ 1 / 2) : -u ^ 2 ≤ Real.log (1 + u) - u := by
  have hu' := abs_le.mp hu
  -- `k s = log (1+s) - s + s²`, derivative `s (1 + 2 s)/(1 + s)`
  have hderiv : ∀ s : ℝ, -1 < s → HasDerivAt (fun s : ℝ => Real.log (1 + s) - s + s ^ 2)
      (s * (1 + 2 * s) / (1 + s)) s := by
    intro s hs
    have h1 : (1 + s) ≠ 0 := by linarith
    have := (((hasDerivAt_id s).const_add 1).log h1).sub (hasDerivAt_id s)
      |>.add (hasDerivAt_pow 2 s)
    refine HasDerivAt.congr_deriv this ?_
    (try simp only [id]) <;> (try norm_num) <;> (try field_simp) <;> ring
  rcases le_or_gt 0 u with h0 | h0
  · have hmono : MonotoneOn (fun s : ℝ => Real.log (1 + s) - s + s ^ 2) (Icc 0 (1 / 2)) := by
      apply monotoneOn_of_deriv_nonneg (convex_Icc 0 (1 / 2))
      · intro s hs
        exact (hderiv s (by linarith [hs.1])).continuousAt.continuousWithinAt
      · intro s hs
        rw [interior_Icc] at hs
        exact (hderiv s (by linarith [hs.1])).differentiableAt.differentiableWithinAt
      · intro s hs
        rw [interior_Icc] at hs
        rw [(hderiv s (by linarith [hs.1])).deriv]
        have : 0 < 1 + s := by linarith [hs.1]
        have : 0 ≤ 1 + 2 * s := by linarith [hs.1]
        have : 0 ≤ s := hs.1.le
        positivity
    have := hmono (left_mem_Icc.mpr (by norm_num)) ⟨h0, hu'.2⟩ h0
    simp only [add_zero, Real.log_one, sub_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
      zero_pow] at this
    linarith
  · have hanti : AntitoneOn (fun s : ℝ => Real.log (1 + s) - s + s ^ 2) (Icc (-(1 / 2)) 0) := by
      apply antitoneOn_of_deriv_nonpos (convex_Icc (-(1 / 2)) 0)
      · intro s hs
        exact (hderiv s (by linarith [hs.1])).continuousAt.continuousWithinAt
      · intro s hs
        rw [interior_Icc] at hs
        exact (hderiv s (by linarith [hs.1])).differentiableAt.differentiableWithinAt
      · intro s hs
        rw [interior_Icc] at hs
        rw [(hderiv s (by linarith [hs.1])).deriv]
        have hp : 0 < 1 + s := by linarith [hs.1]
        apply div_nonpos_of_nonpos_of_nonneg _ hp.le
        exact mul_nonpos_of_nonpos_of_nonneg hs.2.le (by linarith [hs.1])
    have := hanti ⟨hu'.1, h0.le⟩ (right_mem_Icc.mpr (by norm_num)) h0.le
    simp only [add_zero, Real.log_one, sub_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
      zero_pow] at this
    linarith

/-- `e^u ≤ 1 + u + u² e^{|u|}` for every real `u`. -/
lemma gp_exp_le_quad (u : ℝ) : Real.exp u ≤ 1 + u + u ^ 2 * Real.exp |u| := by
  rcases le_or_gt 0 u with hu | hu
  · rw [abs_of_nonneg hu]
    have hneg := Real.add_one_le_exp (-u)
    have e : Real.exp (-u) * Real.exp u = 1 := by rw [← Real.exp_add]; simp
    have hpos := Real.exp_pos u
    -- `e^u - 1 ≤ u e^u`
    have h1 : Real.exp u - 1 ≤ u * Real.exp u := by nlinarith
    have h2 : u * (Real.exp u - 1) ≤ u * (u * Real.exp u) := mul_le_mul_of_nonneg_left h1 hu
    nlinarith
  · rw [abs_of_neg hu]
    have h2 : Real.exp u ≤ 1 + u + u ^ 2 := by
      rcases le_or_gt (-1) u with h | h
      · have := Real.abs_exp_sub_one_sub_id_le (x := u) (by rw [abs_le]; constructor <;> linarith)
        linarith [le_abs_self (Real.exp u - 1 - u)]
      · have : Real.exp u ≤ 1 := Real.exp_le_one_iff.mpr hu.le
        nlinarith
    have : 1 ≤ Real.exp (-u) := Real.one_le_exp (by linarith)
    nlinarith [sq_nonneg u]

end RealIneq

/-! ## 2. Chernoff bounds for i.i.d. sums under `Measure.pi` -/

section Chernoff

variable {Ω : Type*} [MeasurableSpace Ω]

/-- A nonnegative function whose `lintegral` (of `ofReal`) is at most `ofReal M` is integrable,
with integral at most `M`. -/
lemma gp_integrable_of_lintegral_le {μ : Measure Ω} {f : Ω → ℝ} (hf : AEStronglyMeasurable f μ)
    (h0 : ∀ x, 0 ≤ f x) {M : ℝ} (hM0 : 0 ≤ M)
    (h : ∫⁻ x, ENNReal.ofReal (f x) ∂μ ≤ ENNReal.ofReal M) :
    Integrable f μ ∧ ∫ x, f x ∂μ ≤ M := by
  have hlt : ∫⁻ x, ENNReal.ofReal (f x) ∂μ < ⊤ := lt_of_le_of_lt h ENNReal.ofReal_lt_top
  refine ⟨⟨hf, ?_⟩, ?_⟩
  · rw [hasFiniteIntegral_iff_ofReal (Filter.Eventually.of_forall h0)]
    exact hlt
  · rw [integral_eq_lintegral_of_nonneg_ae (Filter.Eventually.of_forall h0) hf]
    exact ENNReal.toReal_le_of_le_ofReal hM0 h

/-- **Chernoff bound** for i.i.d. sums: if `E e^{sY} ≤ M` (`s ≥ 0`) then
`P{t ≤ ∑ Y_i} ≤ e^{-st} M^n` under `μ^{⊗n}`. -/
lemma pi_sum_ge_le {μ : Measure Ω} [IsProbabilityMeasure μ] {Y : Ω → ℝ} {s M : ℝ} (hs : 0 ≤ s)
    (hint : Integrable (fun x => Real.exp (s * Y x)) μ)
    (hM : ∫ x, Real.exp (s * Y x) ∂μ ≤ M) (n : ℕ) (t : ℝ) :
    (Measure.pi (fun _ : Fin n => μ)).real {ω | t ≤ ∑ i, Y (ω i)} ≤
      Real.exp (-s * t) * M ^ n := by
  have hprod : ∀ ω : Fin n → Ω,
      Real.exp (s * ∑ i, Y (ω i)) = ∏ i, Real.exp (s * Y (ω i)) := by
    intro ω
    rw [Finset.mul_sum, Real.exp_sum]
  have hint' : Integrable (fun ω : Fin n → Ω => Real.exp (s * ∑ i, Y (ω i)))
      (Measure.pi (fun _ : Fin n => μ)) := by
    simp_rw [hprod]
    exact Integrable.fintype_prod (f := fun _ x => Real.exp (s * Y x)) (fun _ => hint)
  refine (measure_ge_le_exp_mul_mgf (X := fun ω : Fin n → Ω => ∑ i, Y (ω i)) t hs hint').trans ?_
  gcongr
  rw [mgf]
  simp_rw [hprod]
  rw [integral_fintype_prod_eq_pow (fun x => Real.exp (s * Y x)), Fintype.card_fin]
  exact pow_le_pow_left₀ (integral_nonneg (fun _ => (Real.exp_pos _).le)) hM n

lemma gp_measure_le_ofReal {P : Measure Ω} [IsFiniteMeasure P] {S : Set Ω} {b : ℝ}
    (h : P.real S ≤ b) : P S ≤ ENNReal.ofReal b := by
  rw [← ofReal_measureReal]
  exact ENNReal.ofReal_le_ofReal h

/-- Two-sided Chernoff bound for i.i.d. sums. -/
lemma pi_abs_sum_ge_le {μ : Measure Ω} [IsProbabilityMeasure μ] {Y : Ω → ℝ} {s K : ℝ}
    (hs : 0 ≤ s)
    (hp : Integrable (fun x => Real.exp (s * Y x)) μ)
    (hm : Integrable (fun x => Real.exp (s * -Y x)) μ)
    (hKp : ∫ x, Real.exp (s * Y x) ∂μ ≤ K) (hKm : ∫ x, Real.exp (s * -Y x) ∂μ ≤ K)
    (n : ℕ) (t : ℝ) :
    Measure.pi (fun _ : Fin n => μ) {ω | t ≤ |∑ i, Y (ω i)|} ≤
      ENNReal.ofReal (2 * (Real.exp (-s * t) * K ^ n)) := by
  have hK : 0 ≤ K := (integral_nonneg (fun _ => (Real.exp_pos _).le)).trans hKp
  have hB : 0 ≤ Real.exp (-s * t) * K ^ n := by positivity
  have hsub : {ω : Fin n → Ω | t ≤ |∑ i, Y (ω i)|} ⊆
      {ω | t ≤ ∑ i, Y (ω i)} ∪ {ω | t ≤ ∑ i, -Y (ω i)} := by
    intro ω hω
    simp only [Set.mem_setOf_eq, Set.mem_union] at hω ⊢
    rw [Finset.sum_neg_distrib]
    exact le_abs.mp hω
  have h1 := pi_sum_ge_le hs hp hKp n t
  have h2 := pi_sum_ge_le (Y := fun x => -Y x) hs hm hKm n t
  calc Measure.pi (fun _ : Fin n => μ) {ω | t ≤ |∑ i, Y (ω i)|}
      ≤ Measure.pi (fun _ : Fin n => μ) ({ω | t ≤ ∑ i, Y (ω i)} ∪ {ω | t ≤ ∑ i, -Y (ω i)}) :=
        measure_mono hsub
    _ ≤ Measure.pi (fun _ : Fin n => μ) {ω | t ≤ ∑ i, Y (ω i)} +
        Measure.pi (fun _ : Fin n => μ) {ω | t ≤ ∑ i, -Y (ω i)} := measure_union_le _ _
    _ ≤ ENNReal.ofReal (Real.exp (-s * t) * K ^ n) + ENNReal.ofReal (Real.exp (-s * t) * K ^ n) :=
        add_le_add (gp_measure_le_ofReal h1) (gp_measure_le_ofReal h2)
    _ = ENNReal.ofReal (2 * (Real.exp (-s * t) * K ^ n)) := by
        rw [← ENNReal.ofReal_add hB hB, two_mul]

/-- The event `τ ≤ |n⁻¹ S|` is the event `n τ ≤ |S|` (`n ≥ 1`). -/
lemma gp_mean_set_eq {α : Type*} {n : ℕ} (hn : 1 ≤ n) (τ : ℝ) (S : α → ℝ) :
    {ω | τ ≤ |(n : ℝ)⁻¹ * S ω|} = {ω | (n : ℝ) * τ ≤ |S ω|} := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  ext ω
  simp only [Set.mem_setOf_eq, abs_mul, abs_inv, Nat.abs_cast]
  rw [inv_mul_eq_div, le_div_iff₀ hn', mul_comm]

end Chernoff

/-! ## 3. Lemma B (`COR2G.md` §1.1) -/

section LemmaB

variable {Ω : Type*} [MeasurableSpace Ω]

/-- `E exp(d g²/2) = (1-d)^{-1/2}` for `g ~ N(0,1)`, `d < 1` (a copy of
`SmcBvs.gauss_exp_sq_lintegral`, kept local). -/
lemma gp_gauss_exp_sq_lintegral {d : ℝ} (hd : d < 1) :
    ∫⁻ x : ℝ, ENNReal.ofReal (Real.exp (d * x ^ 2 / 2)) ∂(gaussianReal 0 1)
      = ENNReal.ofReal ((1 - d) ^ (-(1 : ℝ) / 2)) := by
  have hb : 0 < (1 - d) / 2 := by linarith
  have e2 : (fun x : ℝ => gaussianPDFReal 0 1 x * Real.exp (d * x ^ 2 / 2))
      = fun x => (Real.sqrt (2 * π))⁻¹ * Real.exp (-((1 - d) / 2) * x ^ 2) := by
    funext x
    rw [gaussianPDFReal_def, mul_assoc, ← Real.exp_add]
    simp only [NNReal.coe_one, mul_one, sub_zero]
    congr 2
    ring
  rw [gaussianReal_of_var_ne_zero 0 one_ne_zero,
    lintegral_withDensity_eq_lintegral_mul _ (measurable_gaussianPDF 0 1) (by fun_prop)]
  simp_rw [Pi.mul_apply, gaussianPDF_def]
  have e : ∀ x : ℝ, ENNReal.ofReal (gaussianPDFReal 0 1 x) * ENNReal.ofReal (Real.exp (d * x ^ 2 / 2))
      = ENNReal.ofReal (gaussianPDFReal 0 1 x * Real.exp (d * x ^ 2 / 2)) := fun x =>
    (ENNReal.ofReal_mul (gaussianPDFReal_nonneg 0 1 x)).symm
  simp_rw [e]
  have hint : Integrable (fun x : ℝ => gaussianPDFReal 0 1 x * Real.exp (d * x ^ 2 / 2)) := by
    rw [e2]
    exact (integrable_exp_neg_mul_sq hb).const_mul _
  rw [← ofReal_integral_eq_lintegral_ofReal hint
    (ae_of_all _ (fun x => mul_nonneg (gaussianPDFReal_nonneg 0 1 x) (Real.exp_pos _).le))]
  congr 1
  rw [e2, integral_const_mul, integral_gaussian]
  have h1 : (0 : ℝ) < 1 - d := by linarith
  rw [Real.sqrt_eq_rpow, Real.sqrt_eq_rpow]
  have : π / ((1 - d) / 2) = (2 * π) * (1 - d)⁻¹ := by field_simp
  rw [this, Real.mul_rpow (x := 2 * π) (y := (1 - d)⁻¹) (by positivity) (by positivity),
    Real.inv_rpow h1.le, show (-1 : ℝ) / 2 = -(1 / 2) by norm_num, Real.rpow_neg h1.le]
  have h2 : (0 : ℝ) < (2 * π) ^ (1 / 2 : ℝ) := by positivity
  field_simp

/-- `e^{λy²} = E exp((√(2λ) g) y)` for `g ~ N(0,1)` (`λ ≥ 0`), as a `lintegral`. -/
lemma gp_exp_sq_eq_lintegral {lam : ℝ} (hl : 0 ≤ lam) (y : ℝ) :
    ENNReal.ofReal (Real.exp (lam * y ^ 2)) =
      ∫⁻ g, ENNReal.ofReal (Real.exp ((Real.sqrt (2 * lam) * y) * g)) ∂(gaussianReal 0 1) := by
  rw [← ofReal_integral_eq_lintegral_ofReal (integrable_exp_mul_gaussianReal _)
    (ae_of_all _ fun _ => (Real.exp_pos _).le)]
  congr 1
  have := congrFun (mgf_id_gaussianReal (μ := 0) (v := 1)) (Real.sqrt (2 * lam) * y)
  simp only [mgf, id] at this
  rw [this]
  congr 1
  rw [mul_pow, Real.sq_sqrt (by positivity)]
  push_cast
  ring

/-- **Lemma B(a)**: for `0 ≤ λ < 1/(2c²)`, `E e^{λ X²} ≤ (1 - 2λc²)^{-1/2}`. -/
theorem subg_sq_mgf {μ : Measure Ω} [IsProbabilityMeasure μ] {X : Ω → ℝ} (hX : Measurable X)
    {c : ℝ} (hc : 1 ≤ c)
    (hmgf : ∀ t : ℝ, ∫⁻ x, ENNReal.ofReal (Real.exp (t * X x)) ∂μ ≤
      ENNReal.ofReal (Real.exp (c ^ 2 * t ^ 2 / 2)))
    {lam : ℝ} (hl0 : 0 ≤ lam) (hl : lam < 1 / (2 * c ^ 2)) :
    ∫⁻ x, ENNReal.ofReal (Real.exp (lam * X x ^ 2)) ∂μ ≤
      ENNReal.ofReal ((1 - 2 * lam * c ^ 2) ^ (-(1 : ℝ) / 2)) := by
  have hc0 : 0 < c := by linarith
  have hd : 2 * lam * c ^ 2 < 1 := by
    have := (lt_div_iff₀ (by positivity : (0 : ℝ) < 2 * c ^ 2)).mp hl
    linarith
  set a := Real.sqrt (2 * lam) with ha
  have hmeas : Measurable (fun p : Ω × ℝ =>
      ENNReal.ofReal (Real.exp ((a * X p.1) * p.2))) := by
    fun_prop
  calc ∫⁻ x, ENNReal.ofReal (Real.exp (lam * X x ^ 2)) ∂μ
      = ∫⁻ x, ∫⁻ g, ENNReal.ofReal (Real.exp ((a * X x) * g)) ∂(gaussianReal 0 1) ∂μ := by
        congr 1; funext x; exact gp_exp_sq_eq_lintegral hl0 (X x)
    _ = ∫⁻ g, ∫⁻ x, ENNReal.ofReal (Real.exp ((a * X x) * g)) ∂μ ∂(gaussianReal 0 1) :=
        lintegral_lintegral_swap (f := fun x g => ENNReal.ofReal (Real.exp ((a * X x) * g)))
          hmeas.aemeasurable
    _ = ∫⁻ g, ∫⁻ x, ENNReal.ofReal (Real.exp ((a * g) * X x)) ∂μ ∂(gaussianReal 0 1) := by
        congr 1; funext g; congr 1; funext x; rw [mul_right_comm]
    _ ≤ ∫⁻ g, ENNReal.ofReal (Real.exp (c ^ 2 * (a * g) ^ 2 / 2)) ∂(gaussianReal 0 1) :=
        lintegral_mono fun g => hmgf (a * g)
    _ = ∫⁻ g, ENNReal.ofReal (Real.exp ((2 * lam * c ^ 2) * g ^ 2 / 2)) ∂(gaussianReal 0 1) := by
        congr 1; funext g
        have e : c ^ 2 * (a * g) ^ 2 / 2 = (2 * lam * c ^ 2) * g ^ 2 / 2 := by
          rw [mul_pow, ha, Real.sq_sqrt (by positivity)]; ring
        rw [e]
    _ = ENNReal.ofReal ((1 - 2 * lam * c ^ 2) ^ (-(1 : ℝ) / 2)) := gp_gauss_exp_sq_lintegral hd

/-- **Lemma B(a)** at `λ = 1/(4c²)`: `E e^{X²/(4c²)} ≤ √2`. -/
theorem subg_sq_mgf_quarter {μ : Measure Ω} [IsProbabilityMeasure μ] {X : Ω → ℝ}
    (hX : Measurable X) {c : ℝ} (hc : 1 ≤ c)
    (hmgf : ∀ t : ℝ, ∫⁻ x, ENNReal.ofReal (Real.exp (t * X x)) ∂μ ≤
      ENNReal.ofReal (Real.exp (c ^ 2 * t ^ 2 / 2))) :
    ∫⁻ x, ENNReal.ofReal (Real.exp (X x ^ 2 / (4 * c ^ 2))) ∂μ ≤ ENNReal.ofReal (Real.sqrt 2) := by
  have hc0 : 0 < c := by linarith
  have h := subg_sq_mgf hX hc hmgf (lam := 1 / (4 * c ^ 2)) (by positivity) (by
    rw [div_lt_div_iff₀ (by positivity) (by positivity)]; nlinarith [sq_nonneg c, pow_pos hc0 2])
  have e0 : 2 * (1 / (4 * c ^ 2)) * c ^ 2 = 1 / 2 := by field_simp <;> ring
  have e1 : (1 - 2 * (1 / (4 * c ^ 2)) * c ^ 2) = 2⁻¹ := by rw [e0]; norm_num
  have e2 : ((2 : ℝ)⁻¹) ^ (-(1 : ℝ) / 2) = Real.sqrt 2 := by
    rw [Real.inv_rpow (by norm_num), ← Real.rpow_neg (by norm_num), Real.sqrt_eq_rpow]
    norm_num
  rw [e1, e2] at h
  refine le_trans (le_of_eq ?_) h
  congr 1; funext x
  rw [show X x ^ 2 / (4 * c ^ 2) = 1 / (4 * c ^ 2) * X x ^ 2 by ring]

/-- **Lemma B(c)**: for `τ > 0`, `P{|n⁻¹ ∑ X_i| ≥ τ} ≤ 2 exp(-n τ²/(2c²))`. -/
theorem subg_mean_tail {μ : Measure Ω} [IsProbabilityMeasure μ] {X : Ω → ℝ} (hX : Measurable X)
    {c : ℝ} (hc : 1 ≤ c)
    (hmgf : ∀ t : ℝ, ∫⁻ x, ENNReal.ofReal (Real.exp (t * X x)) ∂μ ≤
      ENNReal.ofReal (Real.exp (c ^ 2 * t ^ 2 / 2)))
    {n : ℕ} (hn : 1 ≤ n) {τ : ℝ} (hτ : 0 < τ) :
    Measure.pi (fun _ : Fin n => μ) {ω | τ ≤ |((n : ℝ)⁻¹ * ∑ i : Fin n, X (ω i))|} ≤
      ENNReal.ofReal (2 * Real.exp (-(n * τ ^ 2 / (2 * c ^ 2)))) := by
  have hc0 : 0 < c := by linarith
  have hs : 0 ≤ τ / c ^ 2 := by positivity
  obtain ⟨hp, hKp⟩ := gp_integrable_of_lintegral_le (μ := μ)
    (f := fun x => Real.exp (τ / c ^ 2 * X x))
    (by fun_prop) (fun _ => (Real.exp_pos _).le) (Real.exp_pos _).le (hmgf (τ / c ^ 2))
  have hm' := hmgf (-(τ / c ^ 2))
  have e : ∀ x, -(τ / c ^ 2) * X x = τ / c ^ 2 * -X x := fun x => by ring
  simp_rw [e, neg_sq] at hm'
  obtain ⟨hm, hKm⟩ := gp_integrable_of_lintegral_le (μ := μ)
    (f := fun x => Real.exp (τ / c ^ 2 * -X x))
    (by fun_prop) (fun _ => (Real.exp_pos _).le) (Real.exp_pos _).le hm'
  rw [gp_mean_set_eq hn τ (fun ω : Fin n → Ω => ∑ i : Fin n, X (ω i))]
  refine (pi_abs_sum_ge_le hs hp hm hKp hKm n ((n : ℝ) * τ)).trans
    (ENNReal.ofReal_le_ofReal (le_of_eq ?_))
  rw [← Real.exp_nat_mul, ← Real.exp_add]
  congr 2
  field_simp
  try ring

/-- Pointwise bound used in Lemma B(b): for `|λ| ≤ 1/(320 c⁴)` and `A ≥ 0`,
`(A - 1)² e^{|λ||A - 1|} ≤ 102 c⁴ e^{A/(4c²)}`. -/
lemma gp_sq_pointwise {c : ℝ} (hc : 1 ≤ c) {lam : ℝ} (hl : |lam| ≤ 1 / (320 * c ^ 4))
    {A : ℝ} (hA : 0 ≤ A) :
    (A - 1) ^ 2 * Real.exp (|lam * (A - 1)|) ≤ 102 * c ^ 4 * Real.exp (A / (4 * c ^ 2)) := by
  have hc0 : 0 < c := by linarith
  have hc2 : 1 ≤ c ^ 2 := one_le_pow₀ hc
  have hc4 : 1 ≤ c ^ 4 := one_le_pow₀ hc
  have hc42 : c ^ 2 ≤ c ^ 4 := pow_le_pow_right₀ hc (by norm_num)
  have hc2p : 0 < c ^ 2 := by positivity
  have hc4p : 0 < c ^ 4 := by positivity
  -- the exponent
  have hw : |lam| * (A + 1) ≤ A / (320 * c ^ 2) + 1 / 320 := by
    have h1 : |lam| ≤ 1 / (320 * c ^ 2) :=
      hl.trans (one_div_le_one_div_of_le (by positivity) (by nlinarith))
    have h2 : |lam| ≤ 1 / 320 :=
      hl.trans (one_div_le_one_div_of_le (by norm_num) (by nlinarith))
    have : |lam| * A ≤ A / (320 * c ^ 2) := by
      rw [div_eq_mul_one_div A]; nlinarith [abs_nonneg lam]
    nlinarith [abs_nonneg lam]
  have habs : |lam * (A - 1)| ≤ |lam| * (A + 1) := by
    rw [abs_mul]
    exact mul_le_mul_of_nonneg_left (by rw [abs_le]; constructor <;> linarith) (abs_nonneg _)
  have hexp1 : Real.exp (1 / 320) ≤ 2 := by
    have := Real.abs_exp_sub_one_sub_id_le (x := 1 / 320) (by norm_num [abs_of_pos])
    have := le_abs_self (Real.exp (1 / 320) - 1 - 1 / 320)
    nlinarith
  have hE : Real.exp (|lam * (A - 1)|) ≤ 2 * Real.exp (A / (320 * c ^ 2)) := by
    calc Real.exp (|lam * (A - 1)|) ≤ Real.exp (A / (320 * c ^ 2) + 1 / 320) :=
          Real.exp_le_exp.mpr (habs.trans hw)
      _ = Real.exp (A / (320 * c ^ 2)) * Real.exp (1 / 320) := Real.exp_add _ _
      _ ≤ Real.exp (A / (320 * c ^ 2)) * 2 := by gcongr
      _ = 2 * Real.exp (A / (320 * c ^ 2)) := by ring
  -- the polynomial factor
  have hv0 : 0 ≤ A / c ^ 2 := by positivity
  set u := A / (5 * c ^ 2) with hu
  have hu0 : 0 ≤ u := by positivity
  have hqu := Real.quadratic_le_exp_of_nonneg hu0
  have hA2 : A ^ 2 = 25 * c ^ 4 * u ^ 2 := by rw [hu]; field_simp <;> ring
  have hpoly : (A - 1) ^ 2 ≤ 51 * c ^ 4 * Real.exp u := by
    have h1 : (A - 1) ^ 2 ≤ A ^ 2 + 1 := by nlinarith
    have h2 : u ^ 2 ≤ 2 * Real.exp u := by nlinarith
    have h3 : 1 ≤ Real.exp u := Real.one_le_exp hu0
    have h4 : 25 * c ^ 4 * u ^ 2 ≤ 50 * c ^ 4 * Real.exp u := by
      nlinarith [mul_le_mul_of_nonneg_left h2 hc4p.le]
    have h5 : 1 ≤ c ^ 4 * Real.exp u := by
      nlinarith [mul_le_mul hc4 h3 zero_le_one hc4p.le]
    linarith
  have hsum : Real.exp u * Real.exp (A / (320 * c ^ 2)) ≤ Real.exp (A / (4 * c ^ 2)) := by
    rw [← Real.exp_add]
    apply Real.exp_le_exp.mpr
    have e1 : u + A / (320 * c ^ 2) = (65 / 320) * (A / c ^ 2) := by rw [hu]; field_simp <;> ring
    have e2 : A / (4 * c ^ 2) = (80 / 320) * (A / c ^ 2) := by field_simp <;> ring
    rw [e1, e2]
    nlinarith
  calc (A - 1) ^ 2 * Real.exp (|lam * (A - 1)|)
      ≤ (51 * c ^ 4 * Real.exp u) * (2 * Real.exp (A / (320 * c ^ 2))) :=
        mul_le_mul hpoly hE (Real.exp_pos _).le (by positivity)
    _ = 102 * c ^ 4 * (Real.exp u * Real.exp (A / (320 * c ^ 2))) := by ring
    _ ≤ 102 * c ^ 4 * Real.exp (A / (4 * c ^ 2)) := by gcongr

/-- **Lemma B(b)**: for `0 < τ ≤ 1`, `P{|n⁻¹ ∑ (X_i² - 1)| ≥ τ} ≤ 2 exp(-n τ²/(640 c⁴))`. -/
theorem subg_sq_mean_tail {μ : Measure Ω} [IsProbabilityMeasure μ] {X : Ω → ℝ}
    (hX : Measurable X) {c : ℝ} (hc : 1 ≤ c) (h2 : ∫ x, X x ^ 2 ∂μ = 1)
    (hmgf : ∀ t : ℝ, ∫⁻ x, ENNReal.ofReal (Real.exp (t * X x)) ∂μ ≤
      ENNReal.ofReal (Real.exp (c ^ 2 * t ^ 2 / 2)))
    {n : ℕ} (hn : 1 ≤ n) {τ : ℝ} (hτ0 : 0 < τ) (hτ1 : τ ≤ 1) :
    Measure.pi (fun _ : Fin n => μ) {ω | τ ≤ |((n : ℝ)⁻¹ * ∑ i : Fin n, ((X (ω i)) ^ 2 - 1))|} ≤
      ENNReal.ofReal (2 * Real.exp (-(n * τ ^ 2 / (640 * c ^ 4)))) := by
  have hc0 : 0 < c := by linarith
  have hc4 : 1 ≤ c ^ 4 := one_le_pow₀ hc
  have hc2p : 0 < c ^ 2 := by positivity
  have hc4p : 0 < c ^ 4 := by positivity
  -- `G = e^{X²/(4c²)}` is integrable with `E G ≤ √2 ≤ 3/2`
  obtain ⟨hGi, hGle⟩ := gp_integrable_of_lintegral_le (μ := μ)
    (f := fun x => Real.exp (X x ^ 2 / (4 * c ^ 2))) (by fun_prop) (fun _ => (Real.exp_pos _).le)
    (Real.sqrt_nonneg 2) (subg_sq_mgf_quarter hX hc hmgf)
  have hsq2 : Real.sqrt 2 ≤ 3 / 2 := by
    rw [Real.sqrt_le_left (by norm_num)]; norm_num
  -- `X²` is integrable (`X² ≤ 4c² G`)
  have hX2i : Integrable (fun x => X x ^ 2) μ := by
    refine Integrable.mono' (hGi.const_mul (4 * c ^ 2)) (by fun_prop) (ae_of_all _ fun x => ?_)
    rw [Real.norm_eq_abs, abs_of_nonneg (sq_nonneg _)]
    have := Real.add_one_le_exp (X x ^ 2 / (4 * c ^ 2))
    have e : X x ^ 2 = 4 * c ^ 2 * (X x ^ 2 / (4 * c ^ 2)) := by field_simp
    nlinarith [mul_le_mul_of_nonneg_left this (by positivity : (0 : ℝ) ≤ 4 * c ^ 2)]
  have hYi : Integrable (fun x => X x ^ 2 - 1) μ := hX2i.sub (integrable_const _)
  have hY0 : ∫ x, (X x ^ 2 - 1) ∂μ = 0 := by
    rw [integral_sub hX2i (integrable_const _), h2]; simp
  -- the mgf of `Y = X² - 1` near `0`
  have hkey : ∀ lam : ℝ, |lam| ≤ 1 / (320 * c ^ 4) →
      Integrable (fun x => Real.exp (lam * (X x ^ 2 - 1))) μ ∧
      ∫ x, Real.exp (lam * (X x ^ 2 - 1)) ∂μ ≤ Real.exp (160 * c ^ 4 * lam ^ 2) := by
    intro lam hl
    have hpt : ∀ x, Real.exp (lam * (X x ^ 2 - 1)) ≤
        1 + lam * (X x ^ 2 - 1) + lam ^ 2 * (102 * c ^ 4) * Real.exp (X x ^ 2 / (4 * c ^ 2)) := by
      intro x
      have h1 := gp_exp_le_quad (lam * (X x ^ 2 - 1))
      have h2 := gp_sq_pointwise hc hl (sq_nonneg (X x))
      have e : (lam * (X x ^ 2 - 1)) ^ 2 * Real.exp |lam * (X x ^ 2 - 1)| =
          lam ^ 2 * ((X x ^ 2 - 1) ^ 2 * Real.exp |lam * (X x ^ 2 - 1)|) := by ring
      have h3 : lam ^ 2 * ((X x ^ 2 - 1) ^ 2 * Real.exp |lam * (X x ^ 2 - 1)|) ≤
          lam ^ 2 * (102 * c ^ 4 * Real.exp (X x ^ 2 / (4 * c ^ 2))) :=
        mul_le_mul_of_nonneg_left h2 (sq_nonneg _)
      nlinarith
    have hgi : Integrable (fun x => 1 + lam * (X x ^ 2 - 1) +
        lam ^ 2 * (102 * c ^ 4) * Real.exp (X x ^ 2 / (4 * c ^ 2))) μ :=
      ((integrable_const _).add (hYi.const_mul lam)).add (hGi.const_mul _)
    have hei : Integrable (fun x => Real.exp (lam * (X x ^ 2 - 1))) μ := by
      refine Integrable.mono' hgi (by fun_prop) (ae_of_all _ fun x => ?_)
      rw [Real.norm_eq_abs, abs_of_pos (Real.exp_pos _)]
      exact hpt x
    refine ⟨hei, ?_⟩
    calc ∫ x, Real.exp (lam * (X x ^ 2 - 1)) ∂μ
        ≤ ∫ x, (1 + lam * (X x ^ 2 - 1) +
            lam ^ 2 * (102 * c ^ 4) * Real.exp (X x ^ 2 / (4 * c ^ 2))) ∂μ :=
          integral_mono hei hgi hpt
      _ = 1 + lam * ∫ x, (X x ^ 2 - 1) ∂μ +
            lam ^ 2 * (102 * c ^ 4) * ∫ x, Real.exp (X x ^ 2 / (4 * c ^ 2)) ∂μ := by
          have hA : Integrable (fun x => (1 : ℝ) + lam * (X x ^ 2 - 1)) μ :=
            (integrable_const _).add (hYi.const_mul lam)
          have hB : Integrable (fun x =>
              lam ^ 2 * (102 * c ^ 4) * Real.exp (X x ^ 2 / (4 * c ^ 2))) μ :=
            hGi.const_mul _
          have hC : Integrable (fun x => lam * (X x ^ 2 - 1)) μ := hYi.const_mul lam
          rw [integral_add hA hB, integral_add (integrable_const (1 : ℝ)) hC, integral_const_mul,
            integral_const_mul]
          simp
      _ ≤ 1 + 160 * c ^ 4 * lam ^ 2 := by
          rw [hY0, mul_zero, add_zero]
          have : lam ^ 2 * (102 * c ^ 4) * ∫ x, Real.exp (X x ^ 2 / (4 * c ^ 2)) ∂μ ≤
              lam ^ 2 * (102 * c ^ 4) * (3 / 2) :=
            mul_le_mul_of_nonneg_left (hGle.trans hsq2) (by positivity)
          nlinarith [sq_nonneg lam]
      _ ≤ Real.exp (160 * c ^ 4 * lam ^ 2) := by
          linarith [Real.add_one_le_exp (160 * c ^ 4 * lam ^ 2)]
  -- Chernoff at `s = τ/(320 c⁴)`
  set s := τ / (320 * c ^ 4) with hs_def
  have hs0 : 0 ≤ s := by positivity
  have hsl : |s| ≤ 1 / (320 * c ^ 4) := by
    rw [abs_of_nonneg hs0, hs_def]
    exact div_le_div_of_nonneg_right hτ1 (by positivity)
  have hsl' : |-s| ≤ 1 / (320 * c ^ 4) := by rw [abs_neg]; exact hsl
  obtain ⟨hp, hKp⟩ := hkey s hsl
  obtain ⟨hm, hKm⟩ := hkey (-s) hsl'
  have e : ∀ x, -s * (X x ^ 2 - 1) = s * -(X x ^ 2 - 1) := fun x => by ring
  simp_rw [e, neg_sq] at hm hKm
  rw [gp_mean_set_eq hn τ (fun ω : Fin n → Ω => ∑ i : Fin n, (X (ω i) ^ 2 - 1))]
  refine (pi_abs_sum_ge_le (Y := fun x => X x ^ 2 - 1) hs0 hp hm hKp hKm n ((n : ℝ) * τ)).trans
    (ENNReal.ofReal_le_ofReal (le_of_eq ?_))
  rw [← Real.exp_nat_mul, ← Real.exp_add, hs_def]
  congr 2
  field_simp
  try ring

end LemmaB

/-! ## 4. Hoeffding's lemma and inequality (`COR2G.md` §5.4) -/

section Hoeffding

variable {Ω : Type*} [MeasurableSpace Ω]

/-- **Hoeffding's lemma**: if `E Y = 0` and `a ≤ Y ≤ b` a.s., then `E e^{rY} ≤ e^{r²(b-a)²/8}`. -/
theorem hoeffding_mgf {μ : Measure Ω} [IsProbabilityMeasure μ] {Y : Ω → ℝ}
    (hY : AEMeasurable Y μ) {a b : ℝ} (hb : ∀ᵐ x ∂μ, a ≤ Y x ∧ Y x ≤ b)
    (h0 : ∫ x, Y x ∂μ = 0) (r : ℝ) :
    ∫⁻ x, ENNReal.ofReal (Real.exp (r * Y x)) ∂μ ≤
      ENNReal.ofReal (Real.exp (r ^ 2 * (b - a) ^ 2 / 8)) := by
  have hb' : ∀ᵐ x ∂μ, Y x ∈ Icc a b := hb.mono fun x hx => hx
  have hsg := hasSubgaussianMGF_of_mem_Icc_of_integral_eq_zero hY hb' h0
  rw [← ofReal_integral_eq_lintegral_ofReal (hsg.integrable_exp_mul r)
    (ae_of_all _ fun x => (Real.exp_pos _).le)]
  apply ENNReal.ofReal_le_ofReal
  refine le_trans (show mgf Y μ r ≤ _ from hsg.mgf_le r) (le_of_eq ?_)
  congr 1
  simp only [NNReal.coe_pow, NNReal.coe_div, coe_nnnorm, Real.norm_eq_abs, NNReal.coe_ofNat]
  rw [div_pow, sq_abs]
  ring

/-- **Hoeffding's inequality**: for i.i.d. `Y_i ∈ [a, b]` and `τ > 0`,
`P{|∑ (Y_i - E Y)| ≥ τ} ≤ 2 exp(-2τ²/(n (b-a)²))`. -/
theorem hoeffding_iid_tail {μ : Measure Ω} [IsProbabilityMeasure μ] {Y : Ω → ℝ}
    (hY : AEMeasurable Y μ) {a b : ℝ} (hab : a < b) (hb : ∀ᵐ x ∂μ, a ≤ Y x ∧ Y x ≤ b)
    (n : ℕ) {τ : ℝ} (hτ : 0 < τ) :
    Measure.pi (fun _ : Fin n => μ) {ω | τ ≤ |∑ i : Fin n, (Y (ω i) - ∫ x, Y x ∂μ)|} ≤
      ENNReal.ofReal (2 * Real.exp (-(2 * τ ^ 2 / (n * (b - a) ^ 2)))) := by
  set m := ∫ x, Y x ∂μ with hm_def
  have hYi : Integrable Y μ := Integrable.of_mem_Icc a b hY (hb.mono fun x hx => hx)
  have hZm : AEMeasurable (fun x => Y x - m) μ := hY.sub_const m
  have hZ0 : ∫ x, (Y x - m) ∂μ = 0 := by
    rw [integral_sub hYi (integrable_const _)]; simp [hm_def]
  have hZb : ∀ᵐ x ∂μ, a - m ≤ Y x - m ∧ Y x - m ≤ b - m :=
    hb.mono fun x hx => ⟨by linarith [hx.1], by linarith [hx.2]⟩
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · have : {ω : Fin 0 → Ω | τ ≤ |∑ i : Fin 0, (Y (ω i) - m)|} = ∅ := by
      ext ω
      simp only [Finset.univ_eq_empty, Finset.sum_empty, abs_zero, Set.mem_setOf_eq,
        Set.mem_empty_iff_false, iff_false, not_le]
      exact hτ
    rw [this, measure_empty]
    exact zero_le
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hl : 0 < b - a := by linarith
  set s := 4 * τ / (n * (b - a) ^ 2) with hs_def
  have hs0 : 0 ≤ s := by positivity
  have hmgf : ∀ r : ℝ, ∫⁻ x, ENNReal.ofReal (Real.exp (r * (Y x - m))) ∂μ ≤
      ENNReal.ofReal (Real.exp (r ^ 2 * (b - a) ^ 2 / 8)) := by
    intro r
    have := hoeffding_mgf hZm hZb hZ0 r
    rwa [sub_sub_sub_cancel_right] at this
  have hmeas : ∀ r : ℝ, AEStronglyMeasurable (fun x => Real.exp (r * (Y x - m))) μ := fun r =>
    (Real.measurable_exp.comp_aemeasurable (hZm.const_mul r)).aestronglyMeasurable
  obtain ⟨hp, hKp⟩ := gp_integrable_of_lintegral_le (hmeas s) (fun _ => (Real.exp_pos _).le)
    (Real.exp_pos _).le (hmgf s)
  have hm' := hmgf (-s)
  have e : ∀ x, -s * (Y x - m) = s * -(Y x - m) := fun x => by ring
  have hmeas' := hmeas (-s)
  simp_rw [e, neg_sq] at hm' hmeas'
  obtain ⟨hm, hKm⟩ := gp_integrable_of_lintegral_le hmeas' (fun _ => (Real.exp_pos _).le)
    (Real.exp_pos _).le hm'
  refine (pi_abs_sum_ge_le (Y := fun x => Y x - m) hs0 hp hm hKp hKm n τ).trans
    (ENNReal.ofReal_le_ofReal (le_of_eq ?_))
  rw [← Real.exp_nat_mul, ← Real.exp_add, hs_def]
  congr 2
  field_simp
  try ring

end Hoeffding

/-! ## 5. Spherical nets (`COR2G.md` §1.1 "Nets") -/

section Nets

section Packing

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

open Metric Module

/-- Volumetric packing bound: an `ε`-separated finite subset of the unit sphere has at most
`(1 + 2/ε)^d` points (a copy of `SmcBvs.card_separated_le`, kept local). -/
lemma gp_card_separated_le {ε : ℝ} (hε : 0 < ε) (S : Finset E) (hS : ∀ x ∈ S, ‖x‖ = 1)
    (hsep : ∀ x ∈ S, ∀ y ∈ S, x ≠ y → ε < ‖x - y‖) :
    (S.card : ℝ) ≤ (1 + 2 / ε) ^ (finrank ℝ E) := by
  borelize E
  let μ : Measure E := (Module.finBasis ℝ E).addHaar
  have : μ.IsAddHaarMeasure := inferInstance
  set d := finrank ℝ E with hd
  set V : ENNReal := μ (ball (0 : E) 1) with hV
  have hV0 : V ≠ 0 := (measure_ball_pos μ (0 : E) one_pos).ne'
  have hVt : V ≠ ⊤ := (measure_ball_lt_top (μ := μ)).ne
  have hε2 : 0 < ε / 2 := by positivity
  have hdisj : (S : Set E).PairwiseDisjoint fun x => ball x (ε / 2) := by
    intro x hx y hy hxy
    rw [Function.onFun, Set.disjoint_left]
    intro z hzx hzy
    have h1 := hsep x hx y hy hxy
    have h2 : ‖x - y‖ ≤ dist z x + dist z y := by
      rw [← dist_eq_norm, dist_comm z x]; exact dist_triangle x z y
    have h3 := mem_ball.mp hzx
    have h4 := mem_ball.mp hzy
    linarith
  have hsub : (⋃ x ∈ S, ball x (ε / 2)) ⊆ ball (0 : E) (1 + ε / 2) := by
    intro z hz
    simp only [Set.mem_iUnion] at hz
    obtain ⟨x, hx, hzx⟩ := hz
    rw [mem_ball] at hzx ⊢
    rw [dist_eq_norm] at hzx ⊢
    have := hS x hx
    calc ‖z - 0‖ = ‖(z - x) + x‖ := by simp
      _ ≤ ‖z - x‖ + ‖x‖ := norm_add_le _ _
      _ < 1 + ε / 2 := by linarith
  have hmeas : ∀ x ∈ S, MeasurableSet (ball x (ε / 2)) := fun x _ => measurableSet_ball
  have hunion : μ (⋃ x ∈ S, ball x (ε / 2)) = ∑ x ∈ S, μ (ball x (ε / 2)) :=
    measure_biUnion_finset hdisj hmeas
  have hball : ∀ x : E, ∀ r : ℝ, 0 < r → μ (ball x r) = ENNReal.ofReal (r ^ d) * V := by
    intro x r hr
    rw [Measure.addHaar_ball_of_pos μ x hr, hV]
  have hle : (S.card : ENNReal) * (ENNReal.ofReal ((ε / 2) ^ d) * V)
      ≤ ENNReal.ofReal ((1 + ε / 2) ^ d) * V := by
    calc (S.card : ENNReal) * (ENNReal.ofReal ((ε / 2) ^ d) * V)
        = ∑ x ∈ S, μ (ball x (ε / 2)) := by
          rw [Finset.sum_congr rfl (fun x _ => hball x (ε / 2) hε2)]
          simp
      _ = μ (⋃ x ∈ S, ball x (ε / 2)) := hunion.symm
      _ ≤ μ (ball (0 : E) (1 + ε / 2)) := measure_mono hsub
      _ = ENNReal.ofReal ((1 + ε / 2) ^ d) * V := hball 0 _ (by positivity)
  have hle' : (S.card : ENNReal) * ENNReal.ofReal ((ε / 2) ^ d)
      ≤ ENNReal.ofReal ((1 + ε / 2) ^ d) := by
    rw [← mul_assoc] at hle
    exact (ENNReal.mul_le_mul_iff_left hV0 hVt).mp hle
  have hreal : (S.card : ℝ) * (ε / 2) ^ d ≤ (1 + ε / 2) ^ d := by
    have h1 : ((S.card : ENNReal) * ENNReal.ofReal ((ε / 2) ^ d)).toReal
        ≤ (ENNReal.ofReal ((1 + ε / 2) ^ d)).toReal :=
      ENNReal.toReal_mono ENNReal.ofReal_ne_top hle'
    rw [ENNReal.toReal_mul, ENNReal.toReal_ofReal (by positivity),
      ENNReal.toReal_ofReal (by positivity)] at h1
    simpa using h1
  have hpos : 0 < (ε / 2) ^ d := by positivity
  have : (1 + ε / 2) ^ d / (ε / 2) ^ d = (1 + 2 / ε) ^ d := by
    rw [← div_pow]
    congr 1
    field_simp
    ring
  rw [← this, le_div_iff₀ hpos]
  exact hreal

/-- A maximal separated subset of the unit sphere is an `ε`-net of at most `(1+2/ε)^d` points
(a copy of `SmcBvs.exists_net`, kept local). -/
lemma gp_exists_net {ε : ℝ} (hε : 0 < ε) :
    ∃ N : Finset E, (∀ x ∈ N, ‖x‖ = 1) ∧ (∀ x : E, ‖x‖ = 1 → ∃ y ∈ N, ‖x - y‖ ≤ ε) ∧
      (N.card : ℝ) ≤ (1 + 2 / ε) ^ (finrank ℝ E) := by
  classical
  let good : Finset E → Prop := fun S =>
    (∀ x ∈ S, ‖x‖ = 1) ∧ ∀ x ∈ S, ∀ y ∈ S, x ≠ y → ε < ‖x - y‖
  set B : ℕ := ⌈(1 + 2 / ε) ^ (finrank ℝ E)⌉₊ with hB
  have hbdd : BddAbove {k | ∃ S, good S ∧ S.card = k} := by
    refine ⟨B, ?_⟩
    rintro k ⟨S, hS, rfl⟩
    have := gp_card_separated_le hε S hS.1 hS.2
    exact_mod_cast this.trans (Nat.le_ceil _)
  have hne : {k | ∃ S, good S ∧ S.card = k}.Nonempty :=
    ⟨0, ∅, ⟨by simp, by simp⟩, rfl⟩
  obtain ⟨N, hN, hNc⟩ := Nat.sSup_mem hne hbdd
  refine ⟨N, hN.1, ?_, gp_card_separated_le hε N hN.1 hN.2⟩
  intro x hx
  by_contra hcon
  push_neg at hcon
  have hxN : x ∉ N := fun h => by
    have := hcon x h; simp at this; linarith
  have hgood : good (insert x N) := by
    refine ⟨?_, ?_⟩
    · intro y hy
      rcases Finset.mem_insert.mp hy with rfl | hy
      · exact hx
      · exact hN.1 y hy
    · intro y hy z hz hyz
      rcases Finset.mem_insert.mp hy with h1 | h1 <;> rcases Finset.mem_insert.mp hz with h2 | h2
      · exact absurd (h1.trans h2.symm) hyz
      · rw [h1]; exact hcon z h2
      · rw [h2, norm_sub_rev]; exact hcon y h1
      · exact hN.2 y h1 z h2 hyz
  have hle : (insert x N).card ≤ sSup {k | ∃ S, good S ∧ S.card = k} :=
    le_csSup hbdd ⟨_, hgood, rfl⟩
  rw [Finset.card_insert_of_notMem hxN, hNc] at hle
  omega

end Packing

variable {d : ℕ}

lemma gp_dot_self_nonneg (v : Fin d → ℝ) : 0 ≤ v ⬝ᵥ v :=
  Finset.sum_nonneg fun i _ => mul_self_nonneg (v i)

/-- `‖toLp 2 v‖² = v ⬝ᵥ v` in `EuclideanSpace ℝ (Fin d)`. -/
lemma gp_euc_norm_sq (v : Fin d → ℝ) :
    ‖(WithLp.toLp 2 v : EuclideanSpace ℝ (Fin d))‖ ^ 2 = v ⬝ᵥ v := by
  rw [EuclideanSpace.norm_eq, Real.sq_sqrt (Finset.sum_nonneg fun i _ => sq_nonneg _)]
  simp only [PiLp.toLp_apply, Real.norm_eq_abs, sq_abs, dotProduct]
  exact Finset.sum_congr rfl fun i _ => sq (v i)

/-- **Spherical nets** (`COR2G.md` §1.1): for `ρ ∈ (0,1)` the unit sphere of `ℝ^d` (Euclidean
norm, `u ⬝ᵥ u = 1`) has a `ρ`-net of at most `(1 + 2/ρ)^d` unit vectors. -/
theorem exists_sphere_net (d : ℕ) {ρ : ℝ} (hρ0 : 0 < ρ) (hρ1 : ρ < 1) :
    ∃ N : Finset (Fin d → ℝ), (∀ a ∈ N, a ⬝ᵥ a = 1) ∧ ((N.card : ℝ) ≤ (1 + 2 / ρ) ^ d) ∧
      ∀ u : Fin d → ℝ, u ⬝ᵥ u = 1 → ∃ a ∈ N, (u - a) ⬝ᵥ (u - a) ≤ ρ ^ 2 := by
  classical
  obtain ⟨N', hN'u, hN'c, hN'card⟩ := gp_exists_net (E := EuclideanSpace ℝ (Fin d)) hρ0
  rw [finrank_euclideanSpace_fin] at hN'card
  refine ⟨N'.image (fun x => WithLp.ofLp x), ?_, ?_, ?_⟩
  · intro a ha
    obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp ha
    rw [← gp_euc_norm_sq, WithLp.toLp_ofLp, hN'u x hx, one_pow]
  · exact le_trans (by exact_mod_cast Finset.card_image_le) hN'card
  · intro u hu
    have hnorm : ‖(WithLp.toLp 2 u : EuclideanSpace ℝ (Fin d))‖ = 1 := by
      have h := gp_euc_norm_sq u
      rw [hu] at h
      have h0 := norm_nonneg (WithLp.toLp 2 u : EuclideanSpace ℝ (Fin d))
      rw [← Real.sqrt_sq h0, h, Real.sqrt_one]
    obtain ⟨y, hy, hxy⟩ := hN'c _ hnorm
    refine ⟨WithLp.ofLp y, Finset.mem_image.mpr ⟨y, hy, rfl⟩, ?_⟩
    rw [← gp_euc_norm_sq, WithLp.toLp_sub, WithLp.toLp_ofLp]
    exact pow_le_pow_left₀ (norm_nonneg _) hxy 2

lemma gp_abs_sub_le (a b : ℝ) : |a - b| ≤ |a| + |b| := by
  rw [abs_le]; constructor <;> linarith [neg_abs_le a, le_abs_self a, neg_abs_le b, le_abs_self b]

lemma gp_abs_add_le (a b : ℝ) : |a + b| ≤ |a| + |b| := by
  rw [abs_le]; constructor <;> linarith [neg_abs_le a, le_abs_self a, neg_abs_le b, le_abs_self b]

/-- Polarization with a weight: `2t x ⬝ y ≤ t² x ⬝ x + y ⬝ y` for `t > 0`. -/
lemma gp_dot_le_weighted (x y : Fin d → ℝ) {t : ℝ} (ht : 0 < t) :
    x ⬝ᵥ y ≤ (t ^ 2 * (x ⬝ᵥ x) + y ⬝ᵥ y) / (2 * t) := by
  have h := gp_dot_self_nonneg (t • x - y)
  simp only [sub_dotProduct, dotProduct_sub, smul_dotProduct, dotProduct_smul, smul_eq_mul] at h
  rw [dotProduct_comm y x] at h
  rw [le_div_iff₀ (by positivity)]
  nlinarith

/-- **Quarter-net bound for symmetric quadratic forms** (`COR2G.md` §1.1): if `|aᵀFa| ≤ M` on a
`1/4`-net of unit vectors, then `|uᵀFu| ≤ 2M` for every unit vector `u`. -/
theorem sym_quad_le_of_quarter_net (F : Matrix (Fin d) (Fin d) ℝ) (hF : F.IsSymm)
    (N : Finset (Fin d → ℝ))
    (hN : ∀ u : Fin d → ℝ, u ⬝ᵥ u = 1 → ∃ a ∈ N, (u - a) ⬝ᵥ (u - a) ≤ (1 / 4) ^ 2)
    (hNu : ∀ a ∈ N, a ⬝ᵥ a = 1) {M : ℝ} (hM : ∀ a ∈ N, |a ⬝ᵥ F *ᵥ a| ≤ M) :
    ∀ u : Fin d → ℝ, u ⬝ᵥ u = 1 → |u ⬝ᵥ F *ᵥ u| ≤ 2 * M := by
  intro u0 hu0
  -- symmetry
  have hsym : ∀ x y : Fin d → ℝ, y ⬝ᵥ F *ᵥ x = x ⬝ᵥ F *ᵥ y := by
    intro x y
    rw [dotProduct_mulVec, ← mulVec_transpose, hF.eq, dotProduct_comm]
  -- coordinates of a unit vector are bounded by one
  have hcoord : ∀ u : Fin d → ℝ, u ⬝ᵥ u = 1 → ∀ i, |u i| ≤ 1 := by
    intro u hu i
    have : u i * u i ≤ u ⬝ᵥ u :=
      Finset.single_le_sum (f := fun j => u j * u j) (fun j _ => mul_self_nonneg (u j))
        (Finset.mem_univ i)
    rw [hu] at this
    rw [abs_le]; constructor <;> nlinarith
  set S : Set ℝ := {r | ∃ u : Fin d → ℝ, u ⬝ᵥ u = 1 ∧ r = |u ⬝ᵥ F *ᵥ u|} with hS
  have hbdd : BddAbove S := by
    refine ⟨∑ i, ∑ j, |F i j|, ?_⟩
    rintro r ⟨u, hu, rfl⟩
    have hc := hcoord u hu
    simp only [dotProduct, mulVec, Finset.mul_sum]
    refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
    refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun j _ => ?_)
    rw [abs_mul, abs_mul]
    have := hc i
    have := hc j
    have h0 := abs_nonneg (F i j)
    calc |u i| * (|F i j| * |u j|) ≤ 1 * (|F i j| * 1) := by gcongr
      _ = |F i j| := by ring
  have hne : S.Nonempty := ⟨_, u0, hu0, rfl⟩
  set K := sSup S with hK
  have hunit : ∀ u : Fin d → ℝ, u ⬝ᵥ u = 1 → |u ⬝ᵥ F *ᵥ u| ≤ K :=
    fun u hu => le_csSup hbdd ⟨u, hu, rfl⟩
  have hK0 : 0 ≤ K := (abs_nonneg _).trans (hunit u0 hu0)
  -- `|wᵀFw| ≤ K (w ⬝ w)` for every `w`
  have hall : ∀ w : Fin d → ℝ, |w ⬝ᵥ F *ᵥ w| ≤ K * (w ⬝ᵥ w) := by
    intro w
    rcases eq_or_lt_of_le (gp_dot_self_nonneg w) with h0 | hpos
    · have : w = 0 := dotProduct_self_eq_zero.mp h0.symm
      subst this
      simp
    · set r := Real.sqrt (w ⬝ᵥ w) with hr
      have hr0 : 0 < r := Real.sqrt_pos.mpr hpos
      have hr2 : r ^ 2 = w ⬝ᵥ w := Real.sq_sqrt hpos.le
      have hv : (r⁻¹ • w) ⬝ᵥ (r⁻¹ • w) = 1 := by
        simp only [smul_dotProduct, dotProduct_smul, smul_eq_mul]
        rw [← hr2]; field_simp
      have h1 := hunit _ hv
      simp only [mulVec_smul, smul_dotProduct, dotProduct_smul, smul_eq_mul] at h1
      rw [abs_mul, abs_mul, abs_of_pos (inv_pos.mpr hr0)] at h1
      rw [← hr2]
      have : |w ⬝ᵥ F *ᵥ w| = r ^ 2 * (r⁻¹ * (r⁻¹ * |w ⬝ᵥ F *ᵥ w|)) := by
        field_simp
      rw [this, mul_comm K]
      exact mul_le_mul_of_nonneg_left h1 (sq_nonneg r)
  -- weighted bilinear bound
  have hbil : ∀ x y : Fin d → ℝ, ∀ t : ℝ, 0 < t →
      |x ⬝ᵥ F *ᵥ y| ≤ K * (t ^ 2 * (x ⬝ᵥ x) + y ⬝ᵥ y) / (2 * t) := by
    intro x y t ht
    have hp := hall (t • x + y)
    have hm := hall (t • x - y)
    have hid : (t • x + y) ⬝ᵥ F *ᵥ (t • x + y) - (t • x - y) ⬝ᵥ F *ᵥ (t • x - y) =
        4 * t * (x ⬝ᵥ F *ᵥ y) := by
      simp only [add_dotProduct, sub_dotProduct, mulVec_add, mulVec_sub, dotProduct_add,
        dotProduct_sub, smul_dotProduct, mulVec_smul, dotProduct_smul, smul_eq_mul]
      rw [hsym x y]
      ring
    have hnp : (t • x + y) ⬝ᵥ (t • x + y) + (t • x - y) ⬝ᵥ (t • x - y) =
        2 * (t ^ 2 * (x ⬝ᵥ x) + y ⬝ᵥ y) := by
      simp only [add_dotProduct, sub_dotProduct, dotProduct_add, dotProduct_sub,
        smul_dotProduct, dotProduct_smul, smul_eq_mul]
      rw [dotProduct_comm y x]
      ring
    rw [le_div_iff₀ (by positivity)]
    have h4 : 4 * t * |x ⬝ᵥ F *ᵥ y| ≤ K * (2 * (t ^ 2 * (x ⬝ᵥ x) + y ⬝ᵥ y)) := by
      rw [← hnp, mul_add]
      have e : 4 * t * |x ⬝ᵥ F *ᵥ y| = |4 * t * (x ⬝ᵥ F *ᵥ y)| := by
        rw [abs_mul, abs_of_pos (by positivity : (0 : ℝ) < 4 * t)]
      rw [e, ← hid]
      exact (gp_abs_sub_le _ _).trans (add_le_add hp hm)
    linarith
  -- one net step: `|uᵀFu| ≤ M + K/2`
  have hstep : ∀ u : Fin d → ℝ, u ⬝ᵥ u = 1 → |u ⬝ᵥ F *ᵥ u| ≤ M + K / 2 := by
    intro u hu
    obtain ⟨a, ha, hua⟩ := hN u hu
    have hid : u ⬝ᵥ F *ᵥ u - a ⬝ᵥ F *ᵥ a = (u - a) ⬝ᵥ F *ᵥ (u + a) := by
      simp only [sub_dotProduct, mulVec_add, dotProduct_add]
      rw [hsym a u]
      ring
    have hyy : (u + a) ⬝ᵥ (u + a) = 4 - (u - a) ⬝ᵥ (u - a) := by
      simp only [add_dotProduct, dotProduct_add, sub_dotProduct, dotProduct_sub]
      rw [hu, hNu a ha, dotProduct_comm a u]
      ring
    have hb := hbil (u - a) (u + a) 8 (by norm_num)
    have hxx0 := gp_dot_self_nonneg (u - a)
    have hKb : K * ((8 : ℝ) ^ 2 * ((u - a) ⬝ᵥ (u - a)) + (u + a) ⬝ᵥ (u + a)) / (2 * 8) ≤ K / 2 := by
      rw [hyy, div_le_div_iff₀ (by norm_num) (by norm_num)]
      have : (u - a) ⬝ᵥ (u - a) ≤ 1 / 16 := by
        have h16 : ((1 : ℝ) / 4) ^ 2 = 1 / 16 := by norm_num
        rw [← h16]; exact hua
      nlinarith [mul_nonneg hK0 (sub_nonneg.mpr this)]
    have hMa := hM a ha
    calc |u ⬝ᵥ F *ᵥ u| = |a ⬝ᵥ F *ᵥ a + (u - a) ⬝ᵥ F *ᵥ (u + a)| := by
          rw [← hid]; congr 1; ring
      _ ≤ |a ⬝ᵥ F *ᵥ a| + |(u - a) ⬝ᵥ F *ᵥ (u + a)| := gp_abs_add_le _ _
      _ ≤ M + K / 2 := add_le_add hMa (hb.trans hKb)
  have hKle : K ≤ M + K / 2 := csSup_le hne (by rintro r ⟨u, hu, rfl⟩; exact hstep u hu)
  linarith [hunit u0 hu0]

/-- **Half-net bound for vectors** (`COR2G.md` §1.1): if `aᵀm ≤ M` on a `1/2`-net of unit
vectors (`M ≥ 0`), then `‖m‖ ≤ 2M`. -/
theorem vec_norm_le_of_half_net {d : ℕ} (N : Finset (Fin d → ℝ))
    (hN : ∀ u : Fin d → ℝ, u ⬝ᵥ u = 1 → ∃ a ∈ N, (u - a) ⬝ᵥ (u - a) ≤ (1 / 2) ^ 2)
    (m : Fin d → ℝ) {M : ℝ} (hM0 : 0 ≤ M) (hM : ∀ a ∈ N, a ⬝ᵥ m ≤ M) :
    Real.sqrt (m ⬝ᵥ m) ≤ 2 * M := by
  rcases eq_or_lt_of_le (gp_dot_self_nonneg m) with h0 | hpos
  · rw [← h0, Real.sqrt_zero]; linarith
  · set r := Real.sqrt (m ⬝ᵥ m) with hr
    have hr0 : 0 < r := Real.sqrt_pos.mpr hpos
    have hr2 : r ^ 2 = m ⬝ᵥ m := Real.sq_sqrt hpos.le
    set u := r⁻¹ • m with hu
    have huu : u ⬝ᵥ u = 1 := by
      simp only [hu, smul_dotProduct, dotProduct_smul, smul_eq_mul]
      rw [← hr2]; field_simp
    have hum : u ⬝ᵥ m = r := by
      simp only [hu, smul_dotProduct, smul_eq_mul]
      rw [← hr2]; field_simp
    obtain ⟨a, ha, hua⟩ := hN u huu
    have hmr : m = r • u := by rw [hu, smul_smul, mul_inv_cancel₀ hr0.ne', one_smul]
    have hw := gp_dot_le_weighted (u - a) u (t := 2) (by norm_num)
    have h1 : (u - a) ⬝ᵥ u ≤ 1 / 2 := by
      refine hw.trans ?_
      rw [huu, div_le_iff₀ (by norm_num)]
      have hua' : (u - a) ⬝ᵥ (u - a) ≤ 1 / 4 := by
        have h4 : ((1 : ℝ) / 2) ^ 2 = 1 / 4 := by norm_num
        rw [h4] at hua; exact hua
      linarith
    have hdiff : (u - a) ⬝ᵥ m = r * ((u - a) ⬝ᵥ u) := by
      conv_lhs => rw [hmr]
      rw [dotProduct_smul, smul_eq_mul]
    have ham : a ⬝ᵥ m = r - (u - a) ⬝ᵥ m := by rw [sub_dotProduct, hum]; ring
    have hMa := hM a ha
    have := mul_le_mul_of_nonneg_left h1 hr0.le
    linarith

end Nets

/-! ## 6. Two elementary Gamma bounds (`COR2G.md` §5.2, eq. (5.2)) -/

section GammaBounds

lemma gp_gamma_integrable {z : ℝ} (hz : 0 < z) :
    IntegrableOn (fun x : ℝ => Real.exp (-x) * x ^ z) (Ioi 0) := by
  have := Real.GammaIntegral_convergent (s := z + 1) (by linarith)
  simpa only [add_sub_cancel_right] using this

lemma gp_gamma_lower {z : ℝ} (hz : 1 ≤ z) :
    Real.exp (-(1 / 2)) * Real.sqrt z * z ^ z * Real.exp (-z) ≤ Real.Gamma (z + 1) := by
  have hz0 : 0 < z := by linarith
  rw [Real.Gamma_eq_integral (by linarith), add_sub_cancel_right]
  have hint := gp_gamma_integrable hz0
  have hsub : Icc z (z + Real.sqrt z) ⊆ Ioi 0 := fun x hx => lt_of_lt_of_le hz0 hx.1
  have hpt : ∀ x ∈ Icc z (z + Real.sqrt z),
      z ^ z * Real.exp (-z) * Real.exp (-(1 / 2)) ≤ Real.exp (-x) * x ^ z := by
    intro x hx
    have hx0 : 0 < x := hsub hx
    rw [Real.rpow_def_of_pos hx0, Real.rpow_def_of_pos hz0]
    simp only [← Real.exp_add]
    apply Real.exp_le_exp.mpr
    set u := (x - z) / z with hu
    have hu0 : 0 ≤ u := div_nonneg (by linarith [hx.1]) hz0.le
    have hzu : z * u = x - z := by rw [hu]; field_simp
    have hxe : z * (1 + u) = x := by rw [mul_add, mul_one, hzu]; ring
    have hlog : Real.log x = Real.log z + Real.log (1 + u) := by
      rw [← hxe, Real.log_mul hz0.ne' (ne_of_gt (by linarith))]
    have hxz2 : (x - z) ^ 2 ≤ z := by
      have h1 : x - z ≤ Real.sqrt z := by linarith [hx.2]
      have h2 : 0 ≤ x - z := by linarith [hx.1]
      calc (x - z) ^ 2 ≤ (Real.sqrt z) ^ 2 := pow_le_pow_left₀ h2 h1 2
        _ = z := Real.sq_sqrt hz0.le
    have hzu2 : z * u ^ 2 ≤ 1 := by
      have e : z * u ^ 2 * z = (x - z) ^ 2 := by rw [← hzu]; ring
      have : z * u ^ 2 * z ≤ 1 * z := by rw [e, one_mul]; exact hxz2
      exact le_of_mul_le_mul_right this hz0
    have hl := gp_log_one_add_ge_of_nonneg hu0
    have hk := mul_le_mul_of_nonneg_left hl hz0.le
    rw [hlog]
    nlinarith [hk, hzu, hzu2]
  have hvol : volume.real (Icc z (z + Real.sqrt z)) = Real.sqrt z := by
    rw [Real.volume_real_Icc, add_sub_cancel_left, max_eq_left (Real.sqrt_nonneg z)]
  calc Real.exp (-(1 / 2)) * Real.sqrt z * z ^ z * Real.exp (-z)
      = volume.real (Icc z (z + Real.sqrt z)) • (z ^ z * Real.exp (-z) * Real.exp (-(1 / 2))) := by
        rw [hvol, smul_eq_mul]; ring
    _ ≤ ∫ x in Icc z (z + Real.sqrt z), Real.exp (-x) * x ^ z :=
        setIntegral_ge_of_const_le measurableSet_Icc measure_Icc_lt_top.ne hpt (hint.mono_set hsub)
    _ ≤ ∫ x in Ioi 0, Real.exp (-x) * x ^ z := by
        refine setIntegral_mono_set hint ?_ hsub.eventuallyLE
        refine (ae_restrict_iff' measurableSet_Ioi).mpr (Filter.Eventually.of_forall fun x hx => ?_)
        exact mul_nonneg (Real.exp_pos _).le (Real.rpow_nonneg (le_of_lt hx) _)

lemma gp_gamma_upper {z : ℝ} (hz : 1 ≤ z) :
    Real.Gamma (z + 1) ≤ 8 * Real.sqrt z * z ^ z * Real.exp (-z) := by
  have hz0 : 0 < z := by linarith
  rw [Real.Gamma_eq_integral (by linarith), add_sub_cancel_right]
  have hint := gp_gamma_integrable hz0
  have hC0 : 0 < z ^ z * Real.exp (-z) := by positivity
  -- pointwise bounds
  have hpt1 : ∀ x ∈ Ioc 0 (2 * z), Real.exp (-x) * x ^ z ≤
      z ^ z * Real.exp (-z) * Real.exp (-(1 / (4 * z)) * (x - z) ^ 2) := by
    intro x hx
    have hx0 : 0 < x := hx.1
    rw [Real.rpow_def_of_pos hx0, Real.rpow_def_of_pos hz0]
    simp only [← Real.exp_add]
    apply Real.exp_le_exp.mpr
    set u := (x - z) / z with hu
    have hu1 : -1 < u := by rw [hu, lt_div_iff₀ hz0]; linarith
    have hu2 : u ≤ 1 := by rw [hu, div_le_one hz0]; linarith [hx.2]
    have hzu : z * u = x - z := by rw [hu]; field_simp
    have hx : z * (1 + u) = x := by rw [mul_add, mul_one, hzu]; ring
    have hlog : Real.log x = Real.log z + Real.log (1 + u) := by
      rw [← hx, Real.log_mul hz0.ne' (ne_of_gt (by linarith))]
    have hl := gp_log_one_add_le_quarter hu1 hu2
    have hk := mul_le_mul_of_nonneg_left hl hz0.le
    have e2 : 1 / (4 * z) * (x - z) ^ 2 = z * u ^ 2 / 4 := by rw [← hzu]; field_simp
    rw [hlog]
    nlinarith [hk, hzu, e2]
  have hpt2 : ∀ x ∈ Ioi (2 * z), Real.exp (-x) * x ^ z ≤
      z ^ z * Real.exp (-z) * Real.exp (z / 4) * Real.exp (-(1 / 4) * x) := by
    intro x hx
    have hx' : 2 * z < x := hx
    have hx0 : 0 < x := by linarith
    rw [Real.rpow_def_of_pos hx0, Real.rpow_def_of_pos hz0]
    simp only [← Real.exp_add]
    apply Real.exp_le_exp.mpr
    set u := (x - z) / z with hu
    have hu1 : 1 ≤ u := by rw [hu, le_div_iff₀ hz0]; linarith
    have hzu : z * u = x - z := by rw [hu]; field_simp
    have hx : z * (1 + u) = x := by rw [mul_add, mul_one, hzu]; ring
    have hlog : Real.log x = Real.log z + Real.log (1 + u) := by
      rw [← hx, Real.log_mul hz0.ne' (ne_of_gt (by linarith))]
    have hl := gp_log_one_add_le_three_quarter hu1
    have hk := mul_le_mul_of_nonneg_left hl hz0.le
    rw [hlog]
    nlinarith [hk, hzu]
  -- the two dominating integrals
  have hb : (0 : ℝ) < 1 / (4 * z) := by positivity
  have hg : Integrable (fun x : ℝ => z ^ z * Real.exp (-z) *
      Real.exp (-(1 / (4 * z)) * (x - z) ^ 2)) :=
    ((integrable_exp_neg_mul_sq hb).comp_sub_right z).const_mul _
  have hgval : ∫ x : ℝ, z ^ z * Real.exp (-z) * Real.exp (-(1 / (4 * z)) * (x - z) ^ 2) =
      z ^ z * Real.exp (-z) * Real.sqrt (π / (1 / (4 * z))) := by
    rw [integral_const_mul]
    rw [show (∫ x : ℝ, Real.exp (-(1 / (4 * z)) * (x - z) ^ 2)) =
        ∫ x : ℝ, Real.exp (-(1 / (4 * z)) * x ^ 2) from
      integral_sub_right_eq_self (fun x : ℝ => Real.exp (-(1 / (4 * z)) * x ^ 2)) z,
      integral_gaussian]
  have h2int : IntegrableOn (fun x : ℝ => z ^ z * Real.exp (-z) * Real.exp (z / 4) *
      Real.exp (-(1 / 4) * x)) (Ioi (2 * z)) :=
    (exp_neg_integrableOn_Ioi (2 * z) (by norm_num : (0 : ℝ) < 1 / 4)).const_mul _
  have h2val : ∫ x in Ioi (2 * z), z ^ z * Real.exp (-z) * Real.exp (z / 4) *
      Real.exp (-(1 / 4) * x) = z ^ z * Real.exp (-z) * (Real.exp (z / 4) * (4 * Real.exp (-(z / 2)))) := by
    rw [integral_const_mul, integral_exp_mul_Ioi (by norm_num : -(1 / 4 : ℝ) < 0),
      show (-(1 / 4 : ℝ)) * (2 * z) = -(z / 2) by ring]
    ring
  rw [← Ioc_union_Ioi_eq_Ioi (by linarith : (0 : ℝ) ≤ 2 * z),
    setIntegral_union Ioc_disjoint_Ioi_same measurableSet_Ioi
      (hint.mono_set Ioc_subset_Ioi_self) (hint.mono_set (Ioi_subset_Ioi (by linarith)))]
  have hs1 : Real.sqrt (π / (1 / (4 * z))) ≤ 4 * Real.sqrt z := by
    rw [show π / (1 / (4 * z)) = (4 * π) * z by rw [div_div_eq_mul_div, div_one]; ring]
    calc Real.sqrt ((4 * π) * z) ≤ Real.sqrt (16 * z) :=
          Real.sqrt_le_sqrt (by nlinarith [Real.pi_le_four])
      _ = 4 * Real.sqrt z := by
          rw [Real.sqrt_mul (by norm_num), show (16 : ℝ) = 4 ^ 2 by norm_num,
            Real.sqrt_sq (by norm_num)]
  have hs2 : Real.exp (z / 4) * (4 * Real.exp (-(z / 2))) ≤ 4 * Real.sqrt z := by
    have h1 : Real.exp (z / 4) * Real.exp (-(z / 2)) ≤ 1 := by
      rw [← Real.exp_add]; exact Real.exp_le_one_iff.mpr (by linarith)
    have h2 : 1 ≤ Real.sqrt z := Real.one_le_sqrt.mpr hz
    nlinarith
  calc (∫ x in Ioc 0 (2 * z), Real.exp (-x) * x ^ z) + ∫ x in Ioi (2 * z), Real.exp (-x) * x ^ z
      ≤ (∫ x in Ioc 0 (2 * z), z ^ z * Real.exp (-z) * Real.exp (-(1 / (4 * z)) * (x - z) ^ 2)) +
        ∫ x in Ioi (2 * z), z ^ z * Real.exp (-z) * Real.exp (z / 4) * Real.exp (-(1 / 4) * x) :=
        add_le_add
          (setIntegral_mono_on (hint.mono_set Ioc_subset_Ioi_self) hg.integrableOn
            measurableSet_Ioc hpt1)
          (setIntegral_mono_on (hint.mono_set (Ioi_subset_Ioi (by linarith))) h2int
            measurableSet_Ioi hpt2)
    _ ≤ (∫ x : ℝ, z ^ z * Real.exp (-z) * Real.exp (-(1 / (4 * z)) * (x - z) ^ 2)) +
        z ^ z * Real.exp (-z) * (Real.exp (z / 4) * (4 * Real.exp (-(z / 2)))) := by
        rw [h2val]
        exact add_le_add
          (setIntegral_le_integral hg (Filter.Eventually.of_forall fun x => by positivity)) le_rfl
    _ = z ^ z * Real.exp (-z) * Real.sqrt (π / (1 / (4 * z))) +
        z ^ z * Real.exp (-z) * (Real.exp (z / 4) * (4 * Real.exp (-(z / 2)))) := by rw [hgval]
    _ ≤ z ^ z * Real.exp (-z) * (4 * Real.sqrt z) + z ^ z * Real.exp (-z) * (4 * Real.sqrt z) :=
        add_le_add (mul_le_mul_of_nonneg_left hs1 hC0.le) (mul_le_mul_of_nonneg_left hs2 hC0.le)
    _ = 8 * Real.sqrt z * z ^ z * Real.exp (-z) := by ring

/-- **Two elementary Gamma bounds** (`COR2G.md` eq. (5.2)): for `z ≥ 1`,
`e^{-1/2} √z z^z e^{-z} ≤ Γ(z+1) ≤ 8 √z z^z e^{-z}`. -/
theorem gamma_bounds {z : ℝ} (hz : 1 ≤ z) :
    Real.exp (-(1 / 2)) * Real.sqrt z * z ^ z * Real.exp (-z) ≤ Real.Gamma (z + 1) ∧
      Real.Gamma (z + 1) ≤ 8 * Real.sqrt z * z ^ z * Real.exp (-z) :=
  ⟨gp_gamma_lower hz, gp_gamma_upper hz⟩

end GammaBounds

/-! ## 7. Householder reflection (`COR2G.md` §5.1) -/

section Householder

variable {d : ℕ} [NeZero d]

/-- `u = τ - √(τ ⬝ τ) e₀`, the Householder vector sending `τ` to `‖τ‖ e₀`. -/
def householderVec (τ : Fin d → ℝ) : Fin d → ℝ :=
  τ - Real.sqrt (τ ⬝ᵥ τ) • (Pi.single 0 1 : Fin d → ℝ)

open Classical in
/-- The Householder reflection `R_τ` of `COR2G.md` §5.1: `I` if `τ = √(τ ⬝ τ) e₀` (including
`τ = 0`), and `I - 2 u uᵀ/(u ⬝ u)` with `u = τ - √(τ ⬝ τ) e₀` otherwise. -/
def householderMat (τ : Fin d → ℝ) : Matrix (Fin d) (Fin d) ℝ :=
  if τ = Real.sqrt (τ ⬝ᵥ τ) • (Pi.single 0 1 : Fin d → ℝ) then 1
  else 1 - (2 / (householderVec τ ⬝ᵥ householderVec τ)) •
    vecMulVec (householderVec τ) (householderVec τ)

lemma householderVec_ne_zero {τ : Fin d → ℝ}
    (h : ¬ τ = Real.sqrt (τ ⬝ᵥ τ) • (Pi.single 0 1 : Fin d → ℝ)) : householderVec τ ≠ 0 := by
  intro h0
  apply h
  unfold householderVec at h0
  exact sub_eq_zero.mp h0

/-- `R_τ` is orthogonal: `R_τᵀ R_τ = I`. -/
theorem householderMat_orth (τ : Fin d → ℝ) : (householderMat τ)ᵀ * householderMat τ = 1 := by
  unfold householderMat
  split_ifs with h
  · simp
  · have hu0 := householderVec_ne_zero h
    set u := householderVec τ with hu
    have hq : u ⬝ᵥ u ≠ 0 := fun h0 => hu0 (dotProduct_self_eq_zero.mp h0)
    have hPP : vecMulVec u u * vecMulVec u u = (u ⬝ᵥ u) • vecMulVec u u := by
      rw [vecMulVec_mul_vecMulVec]
      ext i j
      simp only [vecMulVec_apply, Matrix.smul_apply, Pi.smul_apply, smul_eq_mul]
      ring
    rw [transpose_sub, transpose_one, transpose_smul, transpose_vecMulVec]
    simp only [sub_mul, mul_sub, one_mul, mul_one, Matrix.smul_mul, Matrix.mul_smul, hPP,
      smul_smul]
    have hc2 : 2 / (u ⬝ᵥ u) * (u ⬝ᵥ u) = 2 := div_mul_cancel₀ 2 hq
    ext i j
    simp only [Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul]
    linear_combination (2 / (u ⬝ᵥ u) * vecMulVec u u i j) * hc2

/-- `R_τ τ = √(τ ⬝ τ) e₀`. -/
theorem householderMat_mulVec (τ : Fin d → ℝ) :
    householderMat τ *ᵥ τ = Real.sqrt (τ ⬝ᵥ τ) • (Pi.single 0 1 : Fin d → ℝ) := by
  unfold householderMat
  split_ifs with h
  · rw [one_mulVec]; exact h
  · have hu0 := householderVec_ne_zero h
    have hs2 : Real.sqrt (τ ⬝ᵥ τ) * Real.sqrt (τ ⬝ᵥ τ) = τ ⬝ᵥ τ :=
      Real.mul_self_sqrt (gp_dot_self_nonneg τ)
    have hee : (Pi.single 0 1 : Fin d → ℝ) ⬝ᵥ (Pi.single 0 1 : Fin d → ℝ) = 1 := by
      rw [single_dotProduct]; simp
    have heτ : (Pi.single 0 1 : Fin d → ℝ) ⬝ᵥ τ = τ 0 := by rw [single_dotProduct, one_mul]
    have hτe : τ ⬝ᵥ (Pi.single 0 1 : Fin d → ℝ) = τ 0 := by rw [dotProduct_comm, heτ]
    have huτ : householderVec τ ⬝ᵥ τ = τ ⬝ᵥ τ - Real.sqrt (τ ⬝ᵥ τ) * τ 0 := by
      rw [householderVec, sub_dotProduct, smul_dotProduct, heτ, smul_eq_mul]
    have huu : householderVec τ ⬝ᵥ householderVec τ = 2 * (householderVec τ ⬝ᵥ τ) := by
      rw [huτ]
      unfold householderVec
      simp only [sub_dotProduct, dotProduct_sub, smul_dotProduct, dotProduct_smul, smul_eq_mul,
        hee, heτ, hτe]
      linear_combination hs2
    have hq : householderVec τ ⬝ᵥ householderVec τ ≠ 0 :=
      fun h0 => hu0 (dotProduct_self_eq_zero.mp h0)
    have huτ0 : householderVec τ ⬝ᵥ τ ≠ 0 := by
      intro h0; apply hq; rw [huu, h0, mul_zero]
    rw [sub_mulVec, one_mulVec, smul_mulVec, vecMulVec_mulVec, op_smul_eq_smul, smul_smul, huu]
    have hc : 2 / (2 * (householderVec τ ⬝ᵥ τ)) * (householderVec τ ⬝ᵥ τ) = 1 := by
      field_simp
    rw [hc, one_smul]
    unfold householderVec
    abel

/-- `τ ↦ R_τ` is measurable. -/
theorem measurable_householderMat :
    Measurable (householderMat : (Fin d → ℝ) → Matrix (Fin d) (Fin d) ℝ) := by
  have hc : Continuous fun τ : Fin d → ℝ => Real.sqrt (τ ⬝ᵥ τ) • (Pi.single 0 1 : Fin d → ℝ) := by
    simp only [dotProduct]
    fun_prop
  have hset : MeasurableSet
      {τ : Fin d → ℝ | τ = Real.sqrt (τ ⬝ᵥ τ) • (Pi.single 0 1 : Fin d → ℝ)} :=
    (isClosed_eq continuous_id hc).measurableSet
  unfold householderMat
  refine Measurable.ite hset measurable_const ?_
  apply Measurable.of_eval_matrix
  intro i j
  simp only [Matrix.sub_apply, Matrix.smul_apply, vecMulVec_apply, smul_eq_mul, householderVec,
    dotProduct, Pi.sub_apply, Pi.smul_apply]
  fun_prop

end Householder

end SmcBvs.Cor2G
