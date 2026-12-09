import Mathlib

/-!
# The Lebesgue Gaussian integral with a positive definite matrix

`∫_{ℝ^κ} exp(-xᵀ B x / 2) dx = (2π)^{|κ|/2} det(B)^{-1/2}` for `B` positive definite, together with the translated form
`∫ exp(-(x - m)ᵀ B (x - m)/2) dx` (same value).  Not in Mathlib (checked: only the isotropic and the `stdGaussian` forms).

Route: spectral theorem `B = Uᵀ diag(d) U` (`d > 0`, `U Uᵀ = 1`); the linear map `x ↦ U x` is Lebesgue-preserving
(`Measure.map_linearMap_addHaar_eq_smul_addHaar`, `|det U| = 1`); then the product formula
`integral_fintype_prod_eq_prod` and `integral_gaussian`.  Source: [P1] `lem:slab` proof ("`∫ e^{-(θ-m)ᵀH(θ-m)/(2nv)} dθ = (2π)^{k/2} det(nvH⁻¹)^{1/2}`").
-/

noncomputable section
open MeasureTheory Matrix
open scoped ENNReal

namespace SmcBvs

section GaussInt

variable {κ : Type*} [Fintype κ]

/-- Spectral decomposition on an arbitrary finite index type: `B = Uᵀ diag(d) U`, `Uᵀ U = 1`. -/
lemma exists_orthDiag' [DecidableEq κ] {B : Matrix κ κ ℝ} (hB : B.IsHermitian) :
    ∃ (U : Matrix κ κ ℝ) (d : κ → ℝ), Uᵀ * U = 1 ∧ B = Uᵀ * diagonal d * U := by
  have h := hB.spectral_theorem
  set V : Matrix κ κ ℝ := (Matrix.IsHermitian.eigenvectorUnitary hB : Matrix κ κ ℝ) with hV
  have hs : star V = Vᵀ := by
    simp [Matrix.star_eq_conjTranspose, Matrix.conjTranspose_eq_transpose_of_trivial]
  have h1 : V * Vᵀ = 1 := by
    rw [← hs]; exact Unitary.coe_mul_star_self _
  refine ⟨Vᵀ, hB.eigenvalues, ?_, ?_⟩
  · rw [Matrix.transpose_transpose]; exact h1
  · rw [Matrix.transpose_transpose]
    rw [Unitary.conjStarAlgAut_apply] at h
    rw [← hV] at h
    rw [hs] at h
    refine h.trans ?_
    simp

lemma quad_orthDiag' [DecidableEq κ] (U : Matrix κ κ ℝ) (d : κ → ℝ) (z : κ → ℝ) :
    z ⬝ᵥ (Uᵀ * diagonal d * U) *ᵥ z = ∑ i, d i * (U *ᵥ z) i ^ 2 := by
  rw [← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec,
    ← Matrix.mulVec_transpose, Matrix.transpose_transpose]
  simp only [Matrix.mulVec_diagonal, dotProduct]
  exact Finset.sum_congr rfl fun x _ => by ring

/-- One-dimensional integral: `∫ exp(-d x²/2) = √(2π/d)` (`d > 0`), as a `lintegral`. -/
lemma lintegral_exp_neg_sq {d : ℝ} (hd : 0 < d) :
    ∫⁻ x : ℝ, ENNReal.ofReal (Real.exp (-(d * x ^ 2 / 2))) = ENNReal.ofReal (Real.sqrt (2 * Real.pi / d)) := by
  have hb : 0 < d / 2 := by linarith
  have hint := integrable_exp_neg_mul_sq hb
  have e : ∀ x : ℝ, -(d * x ^ 2 / 2) = -(d / 2) * x ^ 2 := fun x => by ring
  simp_rw [e]
  rw [← ofReal_integral_eq_lintegral_ofReal hint (ae_of_all _ fun x => (Real.exp_pos _).le),
    integral_gaussian]
  congr 2
  rw [show Real.pi / (d / 2) = 2 * Real.pi / d by field_simp]

/-- Diagonal Gaussian integral over `ℝ^κ`. -/
lemma lintegral_exp_neg_diag {d : κ → ℝ} (hd : ∀ i, 0 < d i) :
    ∫⁻ w : κ → ℝ, ENNReal.ofReal (Real.exp (-(∑ i, d i * w i ^ 2 / 2)))
      = ENNReal.ofReal (∏ i, Real.sqrt (2 * Real.pi / d i)) := by
  have e : ∀ w : κ → ℝ, Real.exp (-(∑ i, d i * w i ^ 2 / 2)) = ∏ i, Real.exp (-(d i * w i ^ 2 / 2)) := by
    intro w; rw [← Real.exp_sum, ← Finset.sum_neg_distrib]
  simp_rw [e]
  have hint : Integrable (fun w : κ → ℝ => ∏ i, Real.exp (-(d i * w i ^ 2 / 2))) volume := by
    have := Integrable.fintype_prod (f := fun i (x : ℝ) => Real.exp (-(d i / 2) * x ^ 2))
      (μ := fun _ => (volume : Measure ℝ)) (fun i => integrable_exp_neg_mul_sq (by linarith [hd i]))
    refine this.congr (ae_of_all _ fun w => ?_)
    refine Finset.prod_congr rfl fun i _ => ?_
    congr 1; ring
  rw [← ofReal_integral_eq_lintegral_ofReal hint
    (ae_of_all _ fun w => Finset.prod_nonneg fun i _ => (Real.exp_pos _).le)]
  congr 1
  have := integral_fintype_prod_eq_prod (μ := fun _ => (volume : Measure ℝ))
    (fun i (x : ℝ) => Real.exp (-(d i * x ^ 2 / 2)))
  rw [show (volume : Measure (κ → ℝ)) = Measure.pi (fun _ => (volume : Measure ℝ)) from rfl, this]
  refine Finset.prod_congr rfl fun i _ => ?_
  have hb : 0 < d i / 2 := by linarith [hd i]
  have e2 : ∀ x : ℝ, -(d i * x ^ 2 / 2) = -(d i / 2) * x ^ 2 := fun x => by ring
  simp_rw [e2]
  rw [integral_gaussian]
  rw [show Real.pi / (d i / 2) = 2 * Real.pi / d i by field_simp]

/-- Rotated diagonal form: `∫ exp(-(zᵀ Uᵀ diag(d) U z)/2) dz = ∏ √(2π/dᵢ)` for `U Uᵀ = 1`. -/
lemma lintegral_exp_neg_orthDiag [DecidableEq κ] {U : Matrix κ κ ℝ} (hU : Uᵀ * U = 1) {d : κ → ℝ}
    (hd : ∀ i, 0 < d i) :
    ∫⁻ z : κ → ℝ, ENNReal.ofReal (Real.exp (-(z ⬝ᵥ (Uᵀ * diagonal d * U) *ᵥ z / 2)))
      = ENNReal.ofReal (∏ i, Real.sqrt (2 * Real.pi / d i)) := by
  have e : ∀ z : κ → ℝ, z ⬝ᵥ (Uᵀ * diagonal d * U) *ᵥ z / 2 = ∑ i, d i * (U *ᵥ z) i ^ 2 / 2 := by
    intro z; rw [quad_orthDiag', Finset.sum_div]
  simp_rw [e]
  have hdet : (U.det) ^ 2 = 1 := by
    have := congrArg Matrix.det hU
    rw [Matrix.det_mul, Matrix.det_transpose, Matrix.det_one] at this
    rw [sq]; exact this
  have habs : |U.det| = 1 := by
    have : |U.det| ^ 2 = 1 := by rw [sq_abs]; exact hdet
    exact (pow_eq_one_iff_of_nonneg (abs_nonneg _) two_ne_zero).mp this
  have hlin : LinearMap.det (Matrix.toLin' U) ≠ 0 := by
    rw [LinearMap.det_toLin']; intro h; rw [h] at habs; simp at habs
  have hmap := Measure.map_linearMap_addHaar_eq_smul_addHaar (volume : Measure (κ → ℝ)) hlin
  have hab : |(LinearMap.det (Matrix.toLin' U))⁻¹| = 1 := by
    rw [LinearMap.det_toLin', abs_inv, habs, inv_one]
  have e2 : (⇑(Matrix.toLin' U) : (κ → ℝ) → (κ → ℝ)) = fun z => U *ᵥ z := by
    funext z; exact Matrix.toLin'_apply U z
  rw [hab, ENNReal.ofReal_one, one_smul, e2] at hmap
  have hm : Measurable (fun z : κ → ℝ => U *ᵥ z) := by fun_prop
  have h2 := lintegral_exp_neg_diag hd
  rw [← hmap, lintegral_map (by fun_prop) hm] at h2
  exact h2

/-- **The Gaussian integral for a positive definite matrix**:
`∫_{ℝ^κ} exp(-xᵀBx/2) dx = (2π)^{|κ|/2} det(B)^{-1/2}`. -/
theorem lintegral_exp_neg_quad [DecidableEq κ] {B : Matrix κ κ ℝ} (hB : B.PosDef) :
    ∫⁻ x : κ → ℝ, ENNReal.ofReal (Real.exp (-(x ⬝ᵥ B *ᵥ x / 2)))
      = ENNReal.ofReal ((2 * Real.pi) ^ ((Fintype.card κ : ℝ) / 2) * B.det ^ (-(1 : ℝ) / 2)) := by
  obtain ⟨U, d, hU, hBeq⟩ := exists_orthDiag' hB.isHermitian
  have hU' : U * Uᵀ = 1 := mul_eq_one_comm.mp hU
  have hd : ∀ i, 0 < d i := by
    intro i
    set z : κ → ℝ := Uᵀ *ᵥ Pi.single i 1 with hz
    have hUz : U *ᵥ z = Pi.single i 1 := by
      rw [hz, Matrix.mulVec_mulVec, hU', Matrix.one_mulVec]
    have hz0 : z ≠ 0 := by
      intro h0
      have : (Pi.single i (1 : ℝ) : κ → ℝ) = 0 := by rw [← hUz, h0, Matrix.mulVec_zero]
      have := congrFun this i
      simp at this
    have hpos := hB.dotProduct_mulVec_pos hz0
    rw [star_trivial, hBeq, quad_orthDiag', hUz] at hpos
    simpa [Pi.single_apply] using hpos
  have hdet : (U.det) ^ 2 = 1 := by
    have := congrArg Matrix.det hU
    rw [Matrix.det_mul, Matrix.det_transpose, Matrix.det_one] at this
    rw [sq]; exact this
  have hdetB : B.det = ∏ i, d i := by
    rw [hBeq, Matrix.det_mul, Matrix.det_mul, Matrix.det_transpose, Matrix.det_diagonal]
    calc U.det * (∏ i, d i) * U.det = (U.det * U.det) * ∏ i, d i := by ring
      _ = ∏ i, d i := by rw [← sq, hdet, one_mul]
  have key : ∏ i, Real.sqrt (2 * Real.pi / d i)
      = (2 * Real.pi) ^ ((Fintype.card κ : ℝ) / 2) * (∏ i, d i) ^ (-(1 : ℝ) / 2) := by
    have h1 : ∀ i, Real.sqrt (2 * Real.pi / d i)
        = (2 * Real.pi) ^ ((1 : ℝ) / 2) * (d i) ^ (-(1 : ℝ) / 2) := by
      intro i
      rw [Real.sqrt_eq_rpow, Real.div_rpow (by positivity) (hd i).le,
        show -(1 : ℝ) / 2 = -(1 / 2) by ring, Real.rpow_neg (hd i).le, div_eq_mul_inv]
    simp_rw [h1]
    rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, ← Real.rpow_natCast,
      ← Real.rpow_mul (by positivity), Real.finsetProd_rpow _ _ (fun i _ => (hd i).le)]
    rw [show (1 : ℝ) / 2 * (Fintype.card κ : ℝ) = (Fintype.card κ : ℝ) / 2 by ring]
  rw [hdetB, ← key]
  rw [hBeq]
  exact lintegral_exp_neg_orthDiag hU hd

/-- Translated form: `∫ exp(-(x-m)ᵀ B (x-m)/2) dx = (2π)^{|κ|/2} det(B)^{-1/2}` (translation invariance). -/
theorem lintegral_exp_neg_quad_shift [DecidableEq κ] {B : Matrix κ κ ℝ} (hB : B.PosDef) (m : κ → ℝ) :
    ∫⁻ x : κ → ℝ, ENNReal.ofReal (Real.exp (-((x - m) ⬝ᵥ B *ᵥ (x - m) / 2)))
      = ENNReal.ofReal ((2 * Real.pi) ^ ((Fintype.card κ : ℝ) / 2) * B.det ^ (-(1 : ℝ) / 2)) := by
  rw [lintegral_sub_right_eq_self
    (fun x : κ → ℝ => ENNReal.ofReal (Real.exp (-(x ⬝ᵥ B *ᵥ x / 2)))) m]
  exact lintegral_exp_neg_quad hB

end GaussInt

end SmcBvs
