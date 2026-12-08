import Mathlib
import SmcBvs.Probability.ChiSquare

/-!
# Gaussian tools (replaces the old axiom G1; everything proved)

Planned: Gaussian affinity; `E exp(zᵀAz/2) = det(I - A)^{-1/2}` for symmetric `A ≺ I` (F4); Gaussian vectors on
`ℝⁿ` as `Measure.pi` of `gaussianReal`; rotation invariance; `P(|N(0,1)| > √(2x)) ≤ 2e^{-x}` (F3);
a proper affine subspace is Lebesgue-null (Lemma D-3.1(b)).

Status: complete for Theorem 1. Proved: `stdGaussPi N := Measure.pi (gaussianReal 0 1)`; rotation invariance
`stdGaussPi_map_orth` (`Oᵀ O = 1`); linear functionals `stdGaussPi_map_dotProduct` (`aᵀz ~ N(0, a⬝a)`); scaling
`stdGaussPi_map_smul` (`σ z ~ N(0,σ²)^{⊗N}`); (F3) `gaussianReal_one_abs_ge_le` (non-strict, stronger) /
`gaussianReal_one_abs_gt_le`, and the `N(0,s²)` versions `gaussianReal_abs_ge_le_sigma`; (F4)
`lintegral_exp_quad` (`E exp(zᵀAz/2) = det(1-A)^{-1/2}`, via `exists_orthDiag`, `lintegral_exp_orthDiag`);
χ² instances `chiSqMgf_proj` (`P` symmetric idempotent, `tr P = r`), `chiSqMgf_dotProduct_self`,
`chiSqMgfLe_of_le_proj` (`0 ⪯ B ⪯ P`), `lintegral_exp_le_proj` (X.md §3 Step 2 mgf bound). Lemma D-3.1(b) is
`D1.const_y_null` (`Dist/Dist1/Noise.lean`). Not needed on the Theorem 1 chain (not proved): Cochran, Gaussian affinity.
-/

noncomputable section
open MeasureTheory ProbabilityTheory Real Set Matrix

namespace SmcBvs

/-- The standard Gaussian vector on `ℝ^N`. -/
def stdGaussPi (N : ℕ) : Measure (Fin N → ℝ) := Measure.pi (fun _ : Fin N => gaussianReal 0 1)

instance (N : ℕ) : IsProbabilityMeasure (stdGaussPi N) := by unfold stdGaussPi; infer_instance

variable {N : ℕ}

lemma dotProduct_self_nonneg' (a : Fin N → ℝ) : 0 ≤ a ⬝ᵥ a :=
  Finset.sum_nonneg (fun _ _ => mul_self_nonneg _)

lemma stdGaussPi_eq_map :
    stdGaussPi N = (stdGaussian (EuclideanSpace ℝ (Fin N))).map (fun x => WithLp.ofLp x) := by
  rw [← map_pi_eq_stdGaussian, Measure.map_map (by fun_prop) (by fun_prop)]
  have : ((fun x : EuclideanSpace ℝ (Fin N) => WithLp.ofLp x) ∘ (WithLp.toLp 2)) = id := by
    funext x; rfl
  rw [this, Measure.map_id]; rfl

lemma dotProduct_mulVec_mulVec_self {O : Matrix (Fin N) (Fin N) ℝ} (hO : Oᵀ * O = 1) (x : Fin N → ℝ) :
    (O *ᵥ x) ⬝ᵥ (O *ᵥ x) = x ⬝ᵥ x := by
  rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, Matrix.mulVec_mulVec, hO, Matrix.one_mulVec]

/-- A matrix with `Oᵀ O = 1` as a linear isometry equivalence of `EuclideanSpace`. -/
def orthLM (O : Matrix (Fin N) (Fin N) ℝ) :
    EuclideanSpace ℝ (Fin N) →ₗ[ℝ] EuclideanSpace ℝ (Fin N) where
  toFun x := WithLp.toLp 2 (O *ᵥ WithLp.ofLp x)
  map_add' x y := by ext i; simp [Matrix.mulVec_add]
  map_smul' c x := by ext i; simp [Matrix.mulVec_smul]

lemma orthLM_apply (O : Matrix (Fin N) (Fin N) ℝ) (x : EuclideanSpace ℝ (Fin N)) :
    WithLp.ofLp (orthLM O x) = O *ᵥ WithLp.ofLp x := rfl

def orthEquiv (O : Matrix (Fin N) (Fin N) ℝ) (hO : Oᵀ * O = 1) :
    EuclideanSpace ℝ (Fin N) ≃ₗᵢ[ℝ] EuclideanSpace ℝ (Fin N) :=
  LinearIsometry.toLinearIsometryEquiv
    { toLinearMap := orthLM O
      norm_map' := by
        intro x
        have h := dotProduct_mulVec_mulVec_self hO (WithLp.ofLp x)
        have e : ∀ y : EuclideanSpace ℝ (Fin N), ‖y‖ ^ 2 = (WithLp.ofLp y) ⬝ᵥ (WithLp.ofLp y) := by
          intro y; rw [EuclideanSpace.real_norm_sq_eq]; simp [dotProduct, sq]
        have h2 : ‖orthLM O x‖ ^ 2 = ‖x‖ ^ 2 := by
          rw [e, e, orthLM_apply]; exact h
        exact (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp h2 }
    rfl

/-- **Item 1.** Rotation invariance. -/
theorem stdGaussPi_map_orth {O : Matrix (Fin N) (Fin N) ℝ} (hO : Oᵀ * O = 1) :
    (stdGaussPi N).map (fun z => O *ᵥ z) = stdGaussPi N := by
  have e : (fun z : Fin N → ℝ => O *ᵥ z) =
      (fun x : EuclideanSpace ℝ (Fin N) => WithLp.ofLp x) ∘ (orthEquiv O hO) ∘ (WithLp.toLp 2) := by
    funext z; rfl
  rw [e, ← Measure.map_map (by fun_prop) (by fun_prop), ← Measure.map_map (by fun_prop) (by fun_prop)]
  have h1 : (Measure.pi (fun _ : Fin N => gaussianReal 0 1)).map (WithLp.toLp 2)
      = stdGaussian (EuclideanSpace ℝ (Fin N)) := map_pi_eq_stdGaussian
  rw [stdGaussPi, h1]
  have := stdGaussian_map (orthEquiv O hO)
  rw [show (⇑(orthEquiv O hO) : EuclideanSpace ℝ (Fin N) → _) = ⇑(orthEquiv O hO) from rfl, this]
  exact stdGaussPi_eq_map.symm


/-- **Item 6.** Scaling: `σ z` has law `N(0, σ²)^{⊗N}`. -/
theorem stdGaussPi_map_smul (σ : ℝ) :
    (stdGaussPi N).map (fun z => σ • z)
      = Measure.pi (fun _ : Fin N => gaussianReal 0 (NNReal.mk (σ ^ 2) (sq_nonneg σ))) := by
  have h := Measure.pi_map_pi (μ := fun _ : Fin N => gaussianReal 0 1) (f := fun _ x => σ * x)
    (fun _ => (measurable_const_mul σ).aemeasurable)
  have e : (fun z : Fin N → ℝ => σ • z) = fun z i => σ * z i := by funext z i; rfl
  rw [e, stdGaussPi, h]
  congr 1; funext i
  rw [gaussianReal_map_const_mul]
  simp

/-- **Item 2.** Linear functionals of a standard Gaussian vector are `N(0, ‖a‖²)`. -/
theorem stdGaussPi_map_dotProduct (a : Fin N → ℝ) :
    (stdGaussPi N).map (fun z => a ⬝ᵥ z) = gaussianReal 0 (NNReal.mk (a ⬝ᵥ a) (dotProduct_self_nonneg' a)) := by
  have : IsProbabilityMeasure ((stdGaussPi N).map (fun z => a ⬝ᵥ z)) :=
    ⟨by rw [Measure.map_apply (by fun_prop) MeasurableSet.univ]; simp⟩
  have : IsProbabilityMeasure (gaussianReal 0 (NNReal.mk (a ⬝ᵥ a) (dotProduct_self_nonneg' a))) := inferInstance
  refine Measure.ext_of_charFun ?_
  funext t
  rw [charFun_apply_real, integral_map (by fun_prop) (by fun_prop), charFun_gaussianReal]
  have e : ∀ z : Fin N → ℝ, Complex.exp ((t : ℂ) * ((a ⬝ᵥ z : ℝ) : ℂ) * Complex.I)
      = ∏ j, Complex.exp (((t * a j : ℝ) : ℂ) * ((z j : ℝ) : ℂ) * Complex.I) := by
    intro z
    rw [← Complex.exp_sum]
    congr 1
    simp only [dotProduct, Complex.ofReal_sum, Complex.ofReal_mul, Finset.mul_sum, Finset.sum_mul]
    refine Finset.sum_congr rfl fun j _ => by ring
  simp_rw [e]
  rw [stdGaussPi, integral_fintype_prod_eq_prod
    (fun j (x : ℝ) => Complex.exp (((t * a j : ℝ) : ℂ) * ((x : ℝ) : ℂ) * Complex.I))]
  have e2 : ∀ j, ∫ x : ℝ, Complex.exp (((t * a j : ℝ) : ℂ) * ((x : ℝ) : ℂ) * Complex.I) ∂(gaussianReal 0 1)
      = Complex.exp (-(((t * a j) ^ 2 : ℝ) : ℂ) / 2) := by
    intro j
    rw [← charFun_apply_real, charFun_gaussianReal]
    congr 1; push_cast; ring
  simp_rw [e2]
  rw [← Complex.exp_sum]
  congr 1
  simp only [dotProduct, Complex.ofReal_sum, NNReal.coe_mk]
  push_cast
  have h3 : ∀ i, -((t : ℂ) * (a i : ℂ)) ^ 2 / 2 = -((a i : ℂ) * (a i : ℂ) * (t : ℂ) ^ 2 / 2) := by
    intro i; ring
  simp_rw [h3]
  rw [Finset.sum_neg_distrib, ← Finset.sum_div]
  simp [Finset.sum_mul]


section F3

/-- Generic Gaussian two-sided tail: `P(|X| ≥ τ) ≤ 2 exp(-τ²/(2v))` for `X ~ N(0, v)`, `v ≠ 0`. -/
theorem gaussianReal_abs_ge_le {v : NNReal} (hv : v ≠ 0) {τ : ℝ} (hτ : 0 ≤ τ) :
    gaussianReal 0 v {x | τ ≤ |x|} ≤ ENNReal.ofReal (2 * Real.exp (-(τ ^ 2) / (2 * v))) := by
  have hv' : (0 : ℝ) < v := by exact_mod_cast pos_iff_ne_zero.mpr hv
  have hsub : {x : ℝ | τ ≤ |x|} ⊆ {x | τ ≤ x} ∪ {x | x ≤ -τ} := by
    intro x hx
    simp only [Set.mem_ofPred_eq] at hx
    rcases le_abs'.mp hx with h | h
    · exact Or.inr h
    · exact Or.inl h
  have hR : (gaussianReal 0 v).real {x | τ ≤ x} ≤ Real.exp (-(τ ^ 2) / (2 * v)) := by
    have := measure_ge_le_exp_mul_mgf (μ := gaussianReal 0 v) (X := id) (t := τ / v) τ
      (by positivity) (integrable_exp_mul_gaussianReal _)
    refine this.trans ?_
    rw [mgf_id_gaussianReal, ← Real.exp_add]
    apply le_of_eq; congr 1; field_simp; ring
  have hL : (gaussianReal 0 v).real {x | x ≤ -τ} ≤ Real.exp (-(τ ^ 2) / (2 * v)) := by
    have := measure_le_le_exp_mul_mgf (μ := gaussianReal 0 v) (X := id) (t := -(τ / v)) (-τ)
      (by have : 0 ≤ τ / v := by positivity
          linarith) (integrable_exp_mul_gaussianReal _)
    refine this.trans ?_
    rw [mgf_id_gaussianReal, ← Real.exp_add]
    apply le_of_eq; congr 1; field_simp; ring
  calc gaussianReal 0 v {x | τ ≤ |x|} ≤ gaussianReal 0 v ({x | τ ≤ x} ∪ {x | x ≤ -τ}) := measure_mono hsub
    _ ≤ gaussianReal 0 v {x | τ ≤ x} + gaussianReal 0 v {x | x ≤ -τ} := measure_union_le _ _
    _ ≤ ENNReal.ofReal (Real.exp (-(τ ^ 2) / (2 * v))) + ENNReal.ofReal (Real.exp (-(τ ^ 2) / (2 * v))) := by
        gcongr
        · rw [← ofReal_measureReal]; exact ENNReal.ofReal_le_ofReal hR
        · rw [← ofReal_measureReal]; exact ENNReal.ofReal_le_ofReal hL
    _ = ENNReal.ofReal (2 * Real.exp (-(τ ^ 2) / (2 * v))) := by
        rw [← two_mul, ENNReal.ofReal_mul (by norm_num)]; simp

/-- **Item 3 (F3).** `P(√(2 x₀) ≤ |X|) ≤ 2 e^{-x₀}` for `X ~ N(0,1)`, `x₀ ≥ 0` (non-strict inequality inside:
this is stronger than the strict version `gaussianReal_one_abs_gt_le`). -/
theorem gaussianReal_one_abs_ge_le {x0 : ℝ} (hx0 : 0 ≤ x0) :
    gaussianReal 0 1 {x | Real.sqrt (2 * x0) ≤ |x|} ≤ ENNReal.ofReal (2 * Real.exp (-x0)) := by
  have := gaussianReal_abs_ge_le (v := 1) one_ne_zero (Real.sqrt_nonneg (2 * x0))
  rw [Real.sq_sqrt (by positivity)] at this
  convert this using 4
  simp; ring

theorem gaussianReal_one_abs_gt_le {x0 : ℝ} (hx0 : 0 ≤ x0) :
    gaussianReal 0 1 {x | Real.sqrt (2 * x0) < |x|} ≤ ENNReal.ofReal (2 * Real.exp (-x0)) :=
  (measure_mono (fun x (hx : Real.sqrt (2 * x0) < |x|) => (le_of_lt hx : Real.sqrt (2 * x0) ≤ |x|))).trans
    (gaussianReal_one_abs_ge_le hx0)

/-- `N(0, s²)` version: `P(s √(2 x₀) ≤ |X|) ≤ 2 e^{-x₀}`, `s > 0`. -/
theorem gaussianReal_abs_ge_le_sigma {s : ℝ} (hs : 0 < s) {x0 : ℝ} (hx0 : 0 ≤ x0) :
    gaussianReal 0 (NNReal.mk (s ^ 2) (sq_nonneg s)) {x | s * Real.sqrt (2 * x0) ≤ |x|}
      ≤ ENNReal.ofReal (2 * Real.exp (-x0)) := by
  have hne : NNReal.mk (s ^ 2) (sq_nonneg s) ≠ 0 := by
    intro h
    have := congrArg (fun r : NNReal => (r : ℝ)) h
    simp at this
    exact hs.ne' this
  have := gaussianReal_abs_ge_le hne (mul_nonneg hs.le (Real.sqrt_nonneg (2 * x0)))
  convert this using 4
  rw [mul_pow, Real.sq_sqrt (by positivity)]
  simp only [NNReal.coe_mk]
  field_simp

theorem gaussianReal_abs_gt_le_sigma {s : ℝ} (hs : 0 < s) {x0 : ℝ} (hx0 : 0 ≤ x0) :
    gaussianReal 0 (NNReal.mk (s ^ 2) (sq_nonneg s)) {x | s * Real.sqrt (2 * x0) < |x|}
      ≤ ENNReal.ofReal (2 * Real.exp (-x0)) :=
  (measure_mono (fun x (hx : s * Real.sqrt (2 * x0) < |x|) =>
    (le_of_lt hx : s * Real.sqrt (2 * x0) ≤ |x|))).trans (gaussianReal_abs_ge_le_sigma hs hx0)

end F3


lemma integral_gauss_exp_sq {d : ℝ} (hd : d < 1) :
    ∫ x : ℝ, gaussianPDFReal 0 1 x * Real.exp (d * x ^ 2 / 2) = (1 - d) ^ (-(1 : ℝ) / 2) := by
  have hb : 0 < (1 - d) / 2 := by linarith
  have e : ∀ x : ℝ, gaussianPDFReal 0 1 x * Real.exp (d * x ^ 2 / 2)
      = (Real.sqrt (2 * π))⁻¹ * Real.exp (-((1 - d) / 2) * x ^ 2) := by
    intro x
    rw [gaussianPDFReal_def, mul_assoc, ← Real.exp_add]
    simp only [NNReal.coe_one, mul_one, sub_zero]
    congr 2
    ring
  simp_rw [e]
  rw [integral_const_mul, integral_gaussian]
  have h1 : (0 : ℝ) < 1 - d := by linarith
  rw [Real.sqrt_eq_rpow, Real.sqrt_eq_rpow]
  have : π / ((1 - d) / 2) = (2 * π) * (1 - d)⁻¹ := by field_simp
  rw [this, Real.mul_rpow (x := 2 * π) (y := (1 - d)⁻¹) (by positivity) (by positivity), Real.inv_rpow h1.le,
    show (-1 : ℝ) / 2 = -(1 / 2) by norm_num, Real.rpow_neg h1.le]
  have h2 : (0 : ℝ) < (2 * π) ^ (1 / 2 : ℝ) := by positivity
  field_simp

lemma gauss_exp_sq_lintegral {d : ℝ} (hd : d < 1) :
    ∫⁻ x : ℝ, ENNReal.ofReal (Real.exp (d * x ^ 2 / 2)) ∂(gaussianReal 0 1)
      = ENNReal.ofReal ((1 - d) ^ (-(1 : ℝ) / 2)) := by
  have hb : 0 < (1 - d) / 2 := by linarith
  rw [gaussianReal_of_var_ne_zero 0 one_ne_zero,
    lintegral_withDensity_eq_lintegral_mul _ (measurable_gaussianPDF 0 1) (by fun_prop)]
  simp_rw [Pi.mul_apply, gaussianPDF_def]
  have e : ∀ x : ℝ, ENNReal.ofReal (gaussianPDFReal 0 1 x) * ENNReal.ofReal (Real.exp (d * x ^ 2 / 2))
      = ENNReal.ofReal (gaussianPDFReal 0 1 x * Real.exp (d * x ^ 2 / 2)) := fun x =>
    (ENNReal.ofReal_mul (gaussianPDFReal_nonneg 0 1 x)).symm
  simp_rw [e]
  have hint : Integrable (fun x : ℝ => gaussianPDFReal 0 1 x * Real.exp (d * x ^ 2 / 2)) := by
    have e2 : (fun x : ℝ => gaussianPDFReal 0 1 x * Real.exp (d * x ^ 2 / 2))
        = fun x => (Real.sqrt (2 * π))⁻¹ * Real.exp (-((1 - d) / 2) * x ^ 2) := by
      funext x
      rw [gaussianPDFReal_def, mul_assoc, ← Real.exp_add]
      simp only [NNReal.coe_one, mul_one, sub_zero]
      congr 2
      ring
    rw [e2]
    exact (integrable_exp_neg_mul_sq hb).const_mul _
  rw [← ofReal_integral_eq_lintegral_ofReal hint
    (ae_of_all _ (fun x => mul_nonneg (gaussianPDFReal_nonneg 0 1 x) (Real.exp_pos _).le)),
    integral_gauss_exp_sq hd]


section F4

variable {N : ℕ}

lemma quad_orthDiag (U : Matrix (Fin N) (Fin N) ℝ) (d : Fin N → ℝ) (z : Fin N → ℝ) :
    z ⬝ᵥ (Uᵀ * diagonal d * U) *ᵥ z = ∑ i, d i * (U *ᵥ z) i ^ 2 := by
  rw [← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec, Matrix.vecMul_transpose]
  simp only [dotProduct, Matrix.mulVec_diagonal, sq]
  exact Finset.sum_congr rfl fun i _ => by ring

lemma integrable_gauss_exp_sq {d : ℝ} (hd : d < 1) :
    Integrable (fun x : ℝ => Real.exp (d * x ^ 2 / 2)) (gaussianReal 0 1) := by
  rw [← lintegral_ofReal_ne_top_iff_integrable (by fun_prop) (ae_of_all _ fun x => (Real.exp_pos _).le),
    gauss_exp_sq_lintegral hd]
  exact ENNReal.ofReal_ne_top

lemma integral_gauss_exp_sq' {d : ℝ} (hd : d < 1) :
    ∫ x : ℝ, Real.exp (d * x ^ 2 / 2) ∂(gaussianReal 0 1) = (1 - d) ^ (-(1 : ℝ) / 2) := by
  rw [integral_eq_lintegral_of_nonneg_ae (ae_of_all _ fun x => (Real.exp_pos _).le) (by fun_prop),
    gauss_exp_sq_lintegral hd, ENNReal.toReal_ofReal (Real.rpow_nonneg (by linarith) _)]

/-- Diagonal form of (F4): `E exp(∑ dᵢ wᵢ²/2) = ∏ (1 - dᵢ)^{-1/2}`. -/
theorem lintegral_exp_diag {d : Fin N → ℝ} (hd : ∀ i, d i < 1) :
    ∫⁻ w, ENNReal.ofReal (Real.exp (∑ i, d i * w i ^ 2 / 2)) ∂(stdGaussPi N)
      = ENNReal.ofReal (∏ i, (1 - d i) ^ (-(1 : ℝ) / 2)) := by
  have e : ∀ w : Fin N → ℝ, Real.exp (∑ i, d i * w i ^ 2 / 2) = ∏ i, Real.exp (d i * w i ^ 2 / 2) := by
    intro w; rw [Real.exp_sum]
  simp_rw [e]
  have hint : Integrable (fun w : Fin N → ℝ => ∏ i, Real.exp (d i * w i ^ 2 / 2)) (stdGaussPi N) :=
    Integrable.fintype_prod (f := fun i (x : ℝ) => Real.exp (d i * x ^ 2 / 2)) (μ := fun _ => gaussianReal 0 1)
      (fun i => integrable_gauss_exp_sq (hd i))
  rw [← ofReal_integral_eq_lintegral_ofReal hint
    (ae_of_all _ fun w => Finset.prod_nonneg fun i _ => (Real.exp_pos _).le)]
  congr 1
  rw [stdGaussPi, integral_fintype_prod_eq_prod (fun i (x : ℝ) => Real.exp (d i * x ^ 2 / 2))]
  exact Finset.prod_congr rfl fun i _ => integral_gauss_exp_sq' (hd i)

/-- Rotated diagonal form: for `Uᵀ U = 1`, `E exp(zᵀ (Uᵀ diag(d) U) z / 2) = ∏ (1 - dᵢ)^{-1/2}`. -/
theorem lintegral_exp_orthDiag {U : Matrix (Fin N) (Fin N) ℝ} (hU : Uᵀ * U = 1) {d : Fin N → ℝ}
    (hd : ∀ i, d i < 1) :
    ∫⁻ z, ENNReal.ofReal (Real.exp (z ⬝ᵥ (Uᵀ * diagonal d * U) *ᵥ z / 2)) ∂(stdGaussPi N)
      = ENNReal.ofReal (∏ i, (1 - d i) ^ (-(1 : ℝ) / 2)) := by
  have e : ∀ z : Fin N → ℝ, z ⬝ᵥ (Uᵀ * diagonal d * U) *ᵥ z / 2 = ∑ i, d i * (U *ᵥ z) i ^ 2 / 2 := by
    intro z; rw [quad_orthDiag, Finset.sum_div]
  simp_rw [e]
  have hm : Measurable (fun z : Fin N → ℝ => U *ᵥ z) := by fun_prop
  have := lintegral_map (μ := stdGaussPi N) (f := fun w : Fin N → ℝ => ENNReal.ofReal (Real.exp (∑ i, d i * w i ^ 2 / 2)))
    (by fun_prop) hm
  rw [stdGaussPi_map_orth hU] at this
  rw [← this]
  exact lintegral_exp_diag hd

end F4

section Spectral

variable {N : ℕ}

/-- Orthogonal diagonalisation of a real symmetric matrix: `A = Uᵀ diag(d) U`, `Uᵀ U = 1`. -/
lemma exists_orthDiag {A : Matrix (Fin N) (Fin N) ℝ} (hA : A.IsHermitian) :
    ∃ (U : Matrix (Fin N) (Fin N) ℝ) (d : Fin N → ℝ), Uᵀ * U = 1 ∧ A = Uᵀ * diagonal d * U := by
  have h := hA.spectral_theorem
  set V : Matrix (Fin N) (Fin N) ℝ := (Matrix.IsHermitian.eigenvectorUnitary hA : Matrix (Fin N) (Fin N) ℝ)
    with hV
  have hs : star V = Vᵀ := by
    simp [Matrix.star_eq_conjTranspose, Matrix.conjTranspose_eq_transpose_of_trivial]
  have h1 : V * Vᵀ = 1 := by
    rw [← hs]; exact Unitary.coe_mul_star_self _
  refine ⟨Vᵀ, hA.eigenvalues, ?_, ?_⟩
  · rw [Matrix.transpose_transpose]; exact h1
  · rw [Matrix.transpose_transpose]
    rw [Unitary.conjStarAlgAut_apply] at h
    rw [← hV] at h
    rw [hs] at h
    refine h.trans ?_
    simp [Function.comp_def]

lemma mulTranspose_eq_one {U : Matrix (Fin N) (Fin N) ℝ} (hU : Uᵀ * U = 1) : U * Uᵀ = 1 := by
  exact mul_eq_one_comm.mp hU

/-- **Item 4 (F4).** For `A` symmetric with `1 - A` positive definite,
`E exp(zᵀAz/2) = det(1 - A)^{-1/2}` for `z ~ N(0, I_N)`. -/
theorem lintegral_exp_quad {A : Matrix (Fin N) (Fin N) ℝ} (hA : A.IsHermitian) (hpd : (1 - A).PosDef) :
    ∫⁻ z, ENNReal.ofReal (Real.exp (z ⬝ᵥ A *ᵥ z / 2)) ∂(stdGaussPi N)
      = ENNReal.ofReal ((1 - A).det ^ (-(1 : ℝ) / 2)) := by
  obtain ⟨U, d, hU, hAeq⟩ := exists_orthDiag hA
  have hU' := mulTranspose_eq_one hU
  have hd : ∀ i, d i < 1 := by
    intro i
    set z : Fin N → ℝ := Uᵀ *ᵥ Pi.single i 1 with hz
    have hUz : U *ᵥ z = Pi.single i 1 := by
      rw [hz, Matrix.mulVec_mulVec, hU', Matrix.one_mulVec]
    have hz0 : z ≠ 0 := by
      intro h0
      have : (Pi.single i (1 : ℝ) : Fin N → ℝ) = 0 := by rw [← hUz, h0, Matrix.mulVec_zero]
      have := congrFun this i
      simp at this
    have hpos := hpd.dotProduct_mulVec_pos hz0
    rw [star_trivial, Matrix.sub_mulVec, dotProduct_sub, Matrix.one_mulVec, hAeq, quad_orthDiag, hUz] at hpos
    have h2 : z ⬝ᵥ z = (U *ᵥ z) ⬝ᵥ (U *ᵥ z) := (dotProduct_mulVec_mulVec_self hU z).symm
    rw [h2, hUz] at hpos
    simpa [dotProduct, Pi.single_apply] using hpos
  have hdet : (1 - A).det = ∏ i, (1 - d i) := by
    have : 1 - A = Uᵀ * diagonal (fun i => 1 - d i) * U := by
      rw [hAeq]
      have : diagonal (fun i => 1 - d i) = (1 : Matrix (Fin N) (Fin N) ℝ) - diagonal d := by
        ext i j; by_cases h : i = j <;> simp [h]
      rw [this, Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_one, hU]
    rw [this, Matrix.det_mul, Matrix.det_mul, Matrix.det_diagonal, mul_right_comm, ← Matrix.det_mul, hU,
      Matrix.det_one, one_mul]
  rw [hdet, ← Real.finsetProd_rpow _ _ (fun i _ => by linarith [hd i])]
  rw [hAeq]
  exact lintegral_exp_orthDiag hU hd

end Spectral

section ChiSqInstances

variable {N : ℕ}

/-- Spectral decomposition of a symmetric idempotent matrix: `P = Uᵀ diag(e) U`, `eᵢ ∈ {0,1}`,
`∑ eᵢ = tr P`. -/
lemma orthDiag_idem {P : Matrix (Fin N) (Fin N) ℝ} (hs : P.IsHermitian) (hP : P * P = P) :
    ∃ (U : Matrix (Fin N) (Fin N) ℝ) (e : Fin N → ℝ), Uᵀ * U = 1 ∧ P = Uᵀ * diagonal e * U ∧
      (∀ i, e i = 0 ∨ e i = 1) ∧ ∑ i, e i = P.trace := by
  obtain ⟨U, d, hU, hPeq⟩ := exists_orthDiag hs
  have hU' := mulTranspose_eq_one hU
  have key : U * P * Uᵀ = diagonal d := by
    calc U * P * Uᵀ = (U * Uᵀ) * diagonal d * (U * Uᵀ) := by
          rw [hPeq]; simp only [Matrix.mul_assoc]
      _ = diagonal d := by rw [hU', Matrix.one_mul, Matrix.mul_one]
  have hDD : diagonal d * diagonal d = diagonal d := by
    calc diagonal d * diagonal d = (U * P * Uᵀ) * (U * P * Uᵀ) := by rw [key]
      _ = U * P * (Uᵀ * U) * P * Uᵀ := by simp only [Matrix.mul_assoc]
      _ = U * (P * P) * Uᵀ := by rw [hU, Matrix.mul_one]; simp only [Matrix.mul_assoc]
      _ = diagonal d := by rw [hP]; exact key
  rw [Matrix.diagonal_mul_diagonal] at hDD
  have hd : ∀ i, d i = 0 ∨ d i = 1 := by
    intro i
    have := congrFun (congrFun hDD i) i
    simp only [Matrix.diagonal_apply_eq] at this
    have h2 : d i * (d i - 1) = 0 := by linarith
    rcases mul_eq_zero.mp h2 with h | h
    · exact Or.inl h
    · exact Or.inr (by linarith)
  refine ⟨U, d, hU, hPeq, hd, ?_⟩
  rw [hPeq, Matrix.trace_mul_comm, ← Matrix.mul_assoc, hU', Matrix.one_mul, Matrix.trace_diagonal]

lemma continuous_quad (B : Matrix (Fin N) (Fin N) ℝ) :
    Continuous (fun z : Fin N → ℝ => z ⬝ᵥ B *ᵥ z) := by
  unfold dotProduct Matrix.mulVec
  fun_prop

/-- **Item 5 (χ² from projections).** For `P` symmetric idempotent with `tr P = r`,
`zᵀ P z ~ χ²_r` in the mgf sense. -/
theorem chiSqMgf_proj {P : Matrix (Fin N) (Fin N) ℝ} (hs : P.IsHermitian) (hP : P * P = P) {r : ℕ}
    (htr : P.trace = (r : ℝ)) :
    ChiSqMgf (fun z => z ⬝ᵥ P *ᵥ z) (stdGaussPi N) r := by
  intro u hu
  obtain ⟨U, e, hU, hPeq, he, hsum⟩ := orthDiag_idem hs hP
  have hd : ∀ i, 2 * u * e i < 1 := by
    intro i; rcases he i with h | h <;> rw [h] <;> linarith
  have hint : ∀ z : Fin N → ℝ, u * (z ⬝ᵥ P *ᵥ z)
      = (z ⬝ᵥ (Uᵀ * diagonal (fun i => 2 * u * e i) * U) *ᵥ z) / 2 := by
    intro z
    rw [quad_orthDiag, hPeq, quad_orthDiag, Finset.mul_sum, Finset.sum_div]
    exact Finset.sum_congr rfl fun i _ => by ring
  have hcont : Continuous (fun z : Fin N → ℝ => Real.exp (u * (z ⬝ᵥ P *ᵥ z))) := by
    have := continuous_quad P
    fun_prop
  unfold mgf
  rw [integral_eq_lintegral_of_nonneg_ae (ae_of_all _ fun z => (Real.exp_pos _).le)
    hcont.aestronglyMeasurable]
  simp_rw [hint]
  rw [lintegral_exp_orthDiag hU hd, ENNReal.toReal_ofReal
    (Finset.prod_nonneg fun i _ => Real.rpow_nonneg (by linarith [hd i]) _)]
  have h1 : (0 : ℝ) < 1 - 2 * u := by linarith
  have h2 : ∀ i, (1 - 2 * u * e i) ^ (-(1 : ℝ) / 2) = (1 - 2 * u) ^ (-(e i) / 2) := by
    intro i; rcases he i with h | h <;> rw [h]
    · simp
    · simp
  simp_rw [h2]
  rw [← Real.rpow_sum_of_pos h1]
  congr 1
  rw [← htr, ← hsum, ← Finset.sum_neg_distrib, ← Finset.sum_div]

theorem chiSqMgf_dotProduct_self (N : ℕ) : ChiSqMgf (fun z : Fin N → ℝ => z ⬝ᵥ z) (stdGaussPi N) N := by
  have := chiSqMgf_proj (P := (1 : Matrix (Fin N) (Fin N) ℝ)) (Matrix.isHermitian_one) (Matrix.one_mul _)
    (r := N) (by simp)
  simpa using this

/-- **Item 5 (one-sided).** `0 ⪯ B ⪯ P` with `P` a symmetric idempotent of trace `r`. -/
theorem chiSqMgfLe_of_le_proj {P B : Matrix (Fin N) (Fin N) ℝ} (hs : P.IsHermitian) (hP : P * P = P)
    {r : ℕ} (htr : P.trace = (r : ℝ)) (hB : B.PosSemidef) (hPB : (P - B).PosSemidef) :
    ChiSqMgfLe (fun z => z ⬝ᵥ B *ᵥ z) (stdGaussPi N) r := by
  have hX := chiSqMgf_proj hs hP htr
  have hle : ∀ z : Fin N → ℝ, z ⬝ᵥ B *ᵥ z ≤ z ⬝ᵥ P *ᵥ z := by
    intro z
    have := hPB.dotProduct_mulVec_nonneg z
    rw [star_trivial, Matrix.sub_mulVec, dotProduct_sub] at this
    linarith
  have hnn : ∀ z : Fin N → ℝ, 0 ≤ z ⬝ᵥ B *ᵥ z := by
    intro z; simpa using hB.dotProduct_mulVec_nonneg z
  have hint : ∀ u : ℝ, 0 ≤ u → u < 1 / 2 →
      Integrable (fun z : Fin N → ℝ => Real.exp (u * (z ⬝ᵥ B *ᵥ z))) (stdGaussPi N) := by
    intro u hu0 hu
    refine Integrable.mono' (hX.integrable hu) ?_ (ae_of_all _ fun z => ?_)
    · have := continuous_quad B
      exact (by fun_prop : Continuous (fun z : Fin N → ℝ => Real.exp (u * (z ⬝ᵥ B *ᵥ z)))).aestronglyMeasurable
    · rw [Real.norm_eq_abs, abs_of_pos (Real.exp_pos _)]
      exact Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left (hle z) hu0)
  refine ⟨ae_of_all _ hnn, hint, ?_⟩
  intro u hu0 hu
  have := integral_mono (hint u hu0 hu) (hX.integrable hu)
    (fun z => Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left (hle z) hu0))
  have h2 := hX u hu
  unfold mgf at h2 ⊢
  rw [← h2]; exact this

/-- **Item 5 (lintegral form, X.md §3 Step 2).** For `0 ⪯ B ⪯ P` (`P` symmetric idempotent, `tr P = r`)
and `0 ≤ l < 1`: `E exp(l zᵀBz/2) ≤ (1 - l)^{-r/2}`. -/
theorem lintegral_exp_le_proj {P B : Matrix (Fin N) (Fin N) ℝ} (hs : P.IsHermitian) (hP : P * P = P)
    {r : ℕ} (htr : P.trace = (r : ℝ)) (hB : B.PosSemidef) (hPB : (P - B).PosSemidef)
    {l : ℝ} (hl0 : 0 ≤ l) (hl1 : l < 1) :
    ∫⁻ z, ENNReal.ofReal (Real.exp (l * (z ⬝ᵥ B *ᵥ z) / 2)) ∂(stdGaussPi N)
      ≤ ENNReal.ofReal ((1 - l) ^ (-(r : ℝ) / 2)) := by
  have h := chiSqMgfLe_of_le_proj hs hP htr hB hPB
  have hu0 : 0 ≤ l / 2 := by linarith
  have hu : l / 2 < 1 / 2 := by linarith
  have e : ∀ z : Fin N → ℝ, l * (z ⬝ᵥ B *ᵥ z) / 2 = l / 2 * (z ⬝ᵥ B *ᵥ z) := fun z => by ring
  simp_rw [e]
  rw [← ofReal_integral_eq_lintegral_ofReal (h.integrable _ hu0 hu)
    (ae_of_all _ fun z => (Real.exp_pos _).le)]
  apply ENNReal.ofReal_le_ofReal
  have := h.mgf_le _ hu0 hu
  unfold mgf at this
  have e2 : 1 - 2 * (l / 2) = 1 - l := by ring
  rw [e2] at this
  exact this

end ChiSqInstances


/-- `N(0,s²)` tail for `0 ≤ s` (strict form).  At `s = 0` the law is `δ₀`, the event `{0 < |x|}` is null; the
non-strict form `{s√(2x₀) ≤ |x|}` is *false* at `s = 0` for `x₀ > log 2`, so only `<` is stated. -/
theorem gaussianReal_abs_gt_le_sigma_of_nonneg {s : ℝ} (hs : 0 ≤ s) {x0 : ℝ} (hx0 : 0 ≤ x0) :
    gaussianReal 0 (NNReal.mk (s ^ 2) (sq_nonneg s)) {x | s * Real.sqrt (2 * x0) < |x|}
      ≤ ENNReal.ofReal (2 * Real.exp (-x0)) := by
  rcases hs.eq_or_lt with h | h
  · subst h
    have hv : NNReal.mk ((0:ℝ) ^ 2) (sq_nonneg 0) = 0 := by ext; simp
    rw [hv, gaussianReal_zero_var]
    have : {x : ℝ | 0 * Real.sqrt (2 * x0) < |x|} = {0}ᶜ := by
      ext x; simp
    rw [this, Measure.dirac_apply' _ (measurableSet_singleton 0).compl]
    simp
  · exact gaussianReal_abs_gt_le_sigma h hx0

section RectIsometry

variable {N m : ℕ}

/-- Rectangular isometry: if `V` has orthonormal rows (`V Vᵀ = 1`, `m ≤ N`) then `V z ~ N(0,I_m)` for `z ~ N(0,I_N)`. -/
theorem stdGaussPi_map_mulVec_of_mul_transpose {V : Matrix (Fin m) (Fin N) ℝ} (hV : V * Vᵀ = 1) :
    (stdGaussPi N).map (fun z => V *ᵥ z) = stdGaussPi m := by
  have hmeas : Measurable (fun z : Fin N → ℝ => V *ᵥ z) := by fun_prop
  apply (MeasurableEquiv.toLp 2 (Fin m → ℝ)).map_measurableEquiv_injective
  rw [MeasurableEquiv.coe_toLp, Measure.map_map (by fun_prop) hmeas]
  have e1 : ((WithLp.toLp 2 : (Fin m → ℝ) → EuclideanSpace ℝ (Fin m)) ∘ fun z => V *ᵥ z) =
      (fun x : EuclideanSpace ℝ (Fin N) => (WithLp.toLp 2 (V *ᵥ WithLp.ofLp x) : EuclideanSpace ℝ (Fin m)))
        ∘ (WithLp.toLp 2 : (Fin N → ℝ) → EuclideanSpace ℝ (Fin N)) := by
    funext z; rfl
  rw [e1, ← Measure.map_map (by fun_prop) (by fun_prop)]
  have h1 : (stdGaussPi N).map (WithLp.toLp 2) = stdGaussian (EuclideanSpace ℝ (Fin N)) :=
    map_pi_eq_stdGaussian
  rw [h1, stdGaussPi, map_pi_eq_stdGaussian]
  apply Measure.ext_of_charFun
  ext t
  rw [charFun_stdGaussian, charFun_apply, integral_map (by fun_prop) (by fun_prop)]
  have hinner : ∀ x : EuclideanSpace ℝ (Fin N),
      inner ℝ (WithLp.toLp 2 (V *ᵥ WithLp.ofLp x) : EuclideanSpace ℝ (Fin m)) t
        = inner ℝ x (WithLp.toLp 2 (Vᵀ *ᵥ WithLp.ofLp t) : EuclideanSpace ℝ (Fin N)) := by
    intro x
    simp only [PiLp.inner_apply, RCLike.inner_apply, conj_trivial]
    change t.ofLp ⬝ᵥ (V *ᵥ x.ofLp) = (Vᵀ *ᵥ t.ofLp) ⬝ᵥ x.ofLp
    rw [dotProduct_mulVec, mulVec_transpose]
  simp_rw [hinner]
  rw [← charFun_apply, charFun_stdGaussian]
  congr 2
  have hn : ((Vᵀ *ᵥ t.ofLp) ⬝ᵥ (Vᵀ *ᵥ t.ofLp)) = t.ofLp ⬝ᵥ t.ofLp := by
    have h2 : t.ofLp ⬝ᵥ (V *ᵥ (Vᵀ *ᵥ t.ofLp)) = (Vᵀ *ᵥ t.ofLp) ⬝ᵥ (Vᵀ *ᵥ t.ofLp) := by
      rw [dotProduct_mulVec, mulVec_transpose]
    rw [← h2, mulVec_mulVec, hV, one_mulVec]
  have hs : ∀ {k : ℕ} (y : EuclideanSpace ℝ (Fin k)), ‖y‖ ^ 2 = y.ofLp ⬝ᵥ y.ofLp := by
    intro k y; rw [EuclideanSpace.real_norm_sq_eq]; simp [dotProduct, sq]
  rw [← Complex.ofReal_pow, ← Complex.ofReal_pow, hs, hs]
  rw [hn]

end RectIsometry

end SmcBvs
