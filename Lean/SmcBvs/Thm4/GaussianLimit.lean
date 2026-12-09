import Mathlib
import SmcBvs.Probability.Gaussian

/-!
# Theorem 4: normal laws and the Gaussian limit criterion

Paper: `Manuscript/jrssb_draft/appendix/A6_thm4.tex`, Lemmas `A6:lemG`, `A6:lemGauss` (l.765–861) and the
elementary inequalities of Part 5(d), Steps 3–5 (l.723–755).

* `psdSqrt Γ := CFC.sqrt Γ`, the positive semidefinite square root (`psdSqrt_mul_self`).
* `normalLaw d Γ := N_d(0, Γ)`, the law of `Γ^{1/2} G` for `G ∼ N(0, I_d)` (covers singular `Γ`).
* `A6:lemG`: (G1) `lemG1`; (G3) `charFun_normalLaw`, `integral_norm_sq_psdSqrt`, `integral_norm_sq_normalLaw`,
  `norm_charFun_normalLaw_sub_le`. ((G2), (G4) are only used by the paper's in-house inversion proof of
  `A6:lemGauss`; here `A6:lemGauss` follows from Mathlib's Lévy continuity theorem instead.)
* `A6:lemGauss`: `tendstoInDistribution_normalLaw`, `lemGauss_bcf` (+ `Fin d → ℝ` wrappers `…_pi`). Mathlib's
  Lévy theorem needs neither the finite-support nor the second-moment hypothesis of the paper's statement.
* Steps 3–5: `norm_cexp_I_sub_taylor`, `abs_exp_neg_sub_one_add`, `norm_pow_sub_pow_le`, `norm_cexp_I_sub_le`,
  `abs_exp_neg_sub_exp_neg_le`; the one-step CF bound `norm_integral_cexp_sub_gauss_le` and its `N`-fold version
  `norm_integral_cexp_pow_sub_gauss_le` (display `A6:e-cf`).
-/

noncomputable section
open scoped BigOperators RealInnerProductSpace Matrix MatrixOrder
open MeasureTheory ProbabilityTheory Complex Real Filter Topology

namespace SmcBvs

/-! ## 1. PSD square root -/

/-- The positive semidefinite square root `Γ^{1/2}` (continuous functional calculus). -/
def psdSqrt {d : ℕ} (Γ : Matrix (Fin d) (Fin d) ℝ) : Matrix (Fin d) (Fin d) ℝ := CFC.sqrt Γ

theorem psdSqrt_posSemidef {d : ℕ} (Γ : Matrix (Fin d) (Fin d) ℝ) : (psdSqrt Γ).PosSemidef :=
  Matrix.LE.le.posSemidef (CFC.sqrt_nonneg Γ)

theorem psdSqrt_isHermitian {d : ℕ} (Γ : Matrix (Fin d) (Fin d) ℝ) : (psdSqrt Γ).IsHermitian :=
  (psdSqrt_posSemidef Γ).isHermitian

theorem psdSqrt_isSymm {d : ℕ} (Γ : Matrix (Fin d) (Fin d) ℝ) : (psdSqrt Γ).IsSymm :=
  (psdSqrt_isHermitian Γ).isSymm

theorem psdSqrt_transpose {d : ℕ} (Γ : Matrix (Fin d) (Fin d) ℝ) : (psdSqrt Γ)ᵀ = psdSqrt Γ :=
  psdSqrt_isSymm Γ

theorem psdSqrt_mul_self {d : ℕ} {Γ : Matrix (Fin d) (Fin d) ℝ} (hΓ : Γ.PosSemidef) :
    psdSqrt Γ * psdSqrt Γ = Γ :=
  CFC.sqrt_mul_sqrt_self Γ hΓ.nonneg

/-! ## 2. The normal law `N_d(0, Γ)` -/

theorem continuous_toLp_mulVec {d : ℕ} (A : Matrix (Fin d) (Fin d) ℝ) :
    Continuous (fun g : Fin d → ℝ => WithLp.toLp 2 (A *ᵥ g)) :=
  (PiLp.continuous_toLp 2 _).comp (Continuous.matrix_mulVec continuous_const continuous_id)

theorem measurable_toLp_mulVec {d : ℕ} (A : Matrix (Fin d) (Fin d) ℝ) :
    Measurable (fun g : Fin d → ℝ => WithLp.toLp 2 (A *ᵥ g)) :=
  (continuous_toLp_mulVec A).measurable

/-- `N_d(0, Γ)`: the law of `Γ^{1/2} G`, `G ∼ N(0, I_d)`. -/
def normalLaw (d : ℕ) (Γ : Matrix (Fin d) (Fin d) ℝ) : Measure (EuclideanSpace ℝ (Fin d)) :=
  (stdGaussPi d).map (fun g => WithLp.toLp 2 (psdSqrt Γ *ᵥ g))

instance (d : ℕ) (Γ : Matrix (Fin d) (Fin d) ℝ) : IsProbabilityMeasure (normalLaw d Γ) := by
  unfold normalLaw
  infer_instance

theorem integral_normalLaw {d : ℕ} (Γ : Matrix (Fin d) (Fin d) ℝ) {E : Type*} [NormedAddCommGroup E]
    [NormedSpace ℝ E] {f : EuclideanSpace ℝ (Fin d) → E} (hf : AEStronglyMeasurable f (normalLaw d Γ)) :
    ∫ x, f x ∂(normalLaw d Γ) = ∫ g, f (WithLp.toLp 2 (psdSqrt Γ *ᵥ g)) ∂(stdGaussPi d) :=
  integral_map (measurable_toLp_mulVec _).aemeasurable hf

/-! ## 3. Lemma `A6:lemG` -/

/-- (G1) The characteristic function of `N(0,1)`. -/
theorem lemG1 (t : ℝ) :
    ∫ x : ℝ, Complex.exp ((t * x : ℂ) * Complex.I) ∂(gaussianReal 0 1) = Complex.exp (-(t : ℂ) ^ 2 / 2) := by
  rw [← charFun_apply_real, charFun_gaussianReal]
  congr 1
  push_cast
  ring

/-- `∫ exp(i x) dN(0, v) = exp(-v/2)`. -/
theorem integral_cexp_gaussianReal (v : NNReal) :
    ∫ x : ℝ, Complex.exp ((x : ℂ) * Complex.I) ∂(gaussianReal 0 v) = Complex.exp (-((v : ℝ) : ℂ) / 2) := by
  have h := charFun_gaussianReal (μ := 0) (v := v) 1
  rw [charFun_apply_real] at h
  simp only [Complex.ofReal_one, one_mul] at h
  rw [h]
  congr 1
  push_cast
  ring

theorem inner_toLp_mulVec_symm {d : ℕ} {S : Matrix (Fin d) (Fin d) ℝ} (hS : Sᵀ = S) (g : Fin d → ℝ)
    (t : EuclideanSpace ℝ (Fin d)) :
    inner ℝ (WithLp.toLp 2 (S *ᵥ g) : EuclideanSpace ℝ (Fin d)) t = (S *ᵥ WithLp.ofLp t) ⬝ᵥ g := by
  rw [EuclideanSpace.inner_eq_star_dotProduct, star_trivial]
  show WithLp.ofLp t ⬝ᵥ (S *ᵥ g) = _
  rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hS]

theorem quad_psdSqrt {d : ℕ} {Γ : Matrix (Fin d) (Fin d) ℝ} (hΓ : Γ.PosSemidef) (a : Fin d → ℝ) :
    (psdSqrt Γ *ᵥ a) ⬝ᵥ (psdSqrt Γ *ᵥ a) = a ⬝ᵥ (Γ *ᵥ a) := by
  conv_rhs => rw [← psdSqrt_mul_self hΓ, ← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec,
    ← Matrix.mulVec_transpose, psdSqrt_transpose]

/-- (G3a) The characteristic function of `N_d(0, Γ)`. -/
theorem charFun_normalLaw {d : ℕ} {Γ : Matrix (Fin d) (Fin d) ℝ} (hΓ : Γ.PosSemidef)
    (t : EuclideanSpace ℝ (Fin d)) :
    charFun (normalLaw d Γ) t =
      Complex.exp (-((WithLp.ofLp t ⬝ᵥ (Γ *ᵥ WithLp.ofLp t) : ℝ) : ℂ) / 2) := by
  set S := psdSqrt Γ
  set a := S *ᵥ WithLp.ofLp t
  rw [charFun_apply, integral_normalLaw _ (by fun_prop)]
  simp_rw [inner_toLp_mulVec_symm (psdSqrt_transpose Γ)]
  have hm : Measurable (fun g : Fin d → ℝ => a ⬝ᵥ g) := by fun_prop
  rw [← integral_map (f := fun x : ℝ => Complex.exp ((x : ℂ) * Complex.I)) hm.aemeasurable
    (by fun_prop), stdGaussPi_map_dotProduct, integral_cexp_gaussianReal]
  simp only [NNReal.coe_mk]
  rw [show a ⬝ᵥ a = WithLp.ofLp t ⬝ᵥ (Γ *ᵥ WithLp.ofLp t) from quad_psdSqrt hΓ _]

theorem integral_sq_dotProduct_stdGaussPi {d : ℕ} (a : Fin d → ℝ) :
    ∫ g, (a ⬝ᵥ g) ^ 2 ∂(stdGaussPi d) = a ⬝ᵥ a := by
  have hm : Measurable (fun g : Fin d → ℝ => a ⬝ᵥ g) := by fun_prop
  rw [← integral_map (f := fun x : ℝ => x ^ 2) hm.aemeasurable (by fun_prop), stdGaussPi_map_dotProduct]
  have h := variance_of_integral_eq_zero
    (μ := gaussianReal 0 (NNReal.mk (a ⬝ᵥ a) (dotProduct_self_nonneg' a))) (X := id) aemeasurable_id
    integral_id_gaussianReal
  rw [variance_id_gaussianReal] at h
  simpa using h.symm

theorem integrable_sq_dotProduct_stdGaussPi {d : ℕ} (a : Fin d → ℝ) :
    Integrable (fun g => (a ⬝ᵥ g) ^ 2) (stdGaussPi d) := by
  have hm : Measurable (fun g : Fin d → ℝ => a ⬝ᵥ g) := by fun_prop
  have h := (memLp_id_gaussianReal (μ := 0) (v := NNReal.mk (a ⬝ᵥ a) (dotProduct_self_nonneg' a)) 2).integrable_sq
  rw [← stdGaussPi_map_dotProduct, integrable_map_measure (by fun_prop) hm.aemeasurable] at h
  exact h

theorem norm_sq_toLp {d : ℕ} (v : Fin d → ℝ) : ‖WithLp.toLp 2 v‖ ^ 2 = ∑ i, v i ^ 2 := by
  rw [EuclideanSpace.norm_sq_eq]
  simp [Real.norm_eq_abs, sq_abs]

theorem integrable_norm_sq_psdSqrt {d : ℕ} (Γ : Matrix (Fin d) (Fin d) ℝ) :
    Integrable (fun g : Fin d → ℝ => ‖WithLp.toLp 2 (psdSqrt Γ *ᵥ g)‖ ^ 2) (stdGaussPi d) := by
  simp_rw [norm_sq_toLp]
  exact integrable_finsetSum _ fun i _ => integrable_sq_dotProduct_stdGaussPi _

/-- (G3b) `E|Γ^{1/2} G|² = tr Γ`. -/
theorem integral_norm_sq_psdSqrt {d : ℕ} {Γ : Matrix (Fin d) (Fin d) ℝ} (hΓ : Γ.PosSemidef) :
    ∫ g : Fin d → ℝ, ‖WithLp.toLp 2 (psdSqrt Γ *ᵥ g)‖ ^ 2 ∂(stdGaussPi d) = Matrix.trace Γ := by
  have e : ∀ g : Fin d → ℝ, psdSqrt Γ *ᵥ g = fun i => psdSqrt Γ i ⬝ᵥ g := fun g => rfl
  simp_rw [norm_sq_toLp, e]
  rw [integral_finsetSum _ fun i _ => integrable_sq_dotProduct_stdGaussPi (psdSqrt Γ i)]
  simp_rw [integral_sq_dotProduct_stdGaussPi]
  conv_rhs => rw [← psdSqrt_mul_self hΓ]
  simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, dotProduct]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  rw [show psdSqrt Γ j i = psdSqrt Γ i j from congrFun (congrFun (psdSqrt_transpose Γ) i) j]

theorem integrable_norm_sq_normalLaw {d : ℕ} (Γ : Matrix (Fin d) (Fin d) ℝ) :
    Integrable (fun x => ‖x‖ ^ 2) (normalLaw d Γ) := by
  rw [normalLaw, integrable_map_measure (by fun_prop) (measurable_toLp_mulVec _).aemeasurable]
  exact integrable_norm_sq_psdSqrt Γ

/-- (G3b), on `N_d(0, Γ)`. -/
theorem integral_norm_sq_normalLaw {d : ℕ} {Γ : Matrix (Fin d) (Fin d) ℝ} (hΓ : Γ.PosSemidef) :
    ∫ x, ‖x‖ ^ 2 ∂(normalLaw d Γ) = Matrix.trace Γ := by
  rw [integral_normalLaw _ (by fun_prop), integral_norm_sq_psdSqrt hΓ]

theorem integral_norm_normalLaw_le {d : ℕ} {Γ : Matrix (Fin d) (Fin d) ℝ} (hΓ : Γ.PosSemidef) :
    ∫ x, ‖x‖ ∂(normalLaw d Γ) ≤ Real.sqrt (Matrix.trace Γ) := by
  have hL : MemLp (fun x : EuclideanSpace ℝ (Fin d) => ‖x‖) 2 (normalLaw d Γ) :=
    (memLp_two_iff_integrable_sq (by fun_prop)).2 (integrable_norm_sq_normalLaw Γ)
  have hv := variance_nonneg (fun x : EuclideanSpace ℝ (Fin d) => ‖x‖) (normalLaw d Γ)
  rw [variance_eq_sub hL] at hv
  simp only [Pi.pow_apply] at hv
  rw [integral_norm_sq_normalLaw hΓ] at hv
  exact le_trans (le_abs_self _) (Real.abs_le_sqrt (by linarith))

/-- `|e^{ix} - e^{iy}| ≤ |x - y|`. -/
theorem norm_cexp_I_sub_le_abs (x y : ℝ) :
    ‖Complex.exp ((x : ℂ) * Complex.I) - Complex.exp ((y : ℂ) * Complex.I)‖ ≤ |x - y| := by
  have h : Complex.exp ((x : ℂ) * Complex.I) - Complex.exp ((y : ℂ) * Complex.I) =
      Complex.exp ((y : ℂ) * Complex.I) * (Complex.exp (Complex.I * ((x - y : ℝ) : ℂ)) - 1) := by
    rw [mul_sub, ← Complex.exp_add, mul_one]
    congr 2
    push_cast
    ring
  rw [h, norm_mul, Complex.norm_exp_ofReal_mul_I, one_mul, ← Real.norm_eq_abs]
  exact Real.norm_exp_I_mul_ofReal_sub_one_le

/-- (G3c) The characteristic function of `N_d(0, Γ)` is `√(tr Γ)`-Lipschitz. -/
theorem norm_charFun_normalLaw_sub_le {d : ℕ} {Γ : Matrix (Fin d) (Fin d) ℝ} (hΓ : Γ.PosSemidef)
    (t t' : EuclideanSpace ℝ (Fin d)) :
    ‖charFun (normalLaw d Γ) t - charFun (normalLaw d Γ) t'‖ ≤ ‖t - t'‖ * Real.sqrt (Matrix.trace Γ) := by
  have hint : ∀ s : EuclideanSpace ℝ (Fin d),
      Integrable (fun x : EuclideanSpace ℝ (Fin d) => Complex.exp ((inner ℝ x s : ℂ) * Complex.I)) (normalLaw d Γ) :=
    fun s => (integrable_const (1 : ℝ)).mono' (by fun_prop)
      (ae_of_all _ fun x => by rw [Complex.norm_exp_ofReal_mul_I])
  have hnorm : Integrable (fun x : EuclideanSpace ℝ (Fin d) => ‖x‖) (normalLaw d Γ) :=
    MemLp.integrable one_le_two ((memLp_two_iff_integrable_sq (by fun_prop)).2 (integrable_norm_sq_normalLaw Γ))
  rw [charFun_apply, charFun_apply, ← integral_sub (hint t) (hint t')]
  calc _ ≤ ∫ x, ‖t - t'‖ * ‖x‖ ∂(normalLaw d Γ) :=
        norm_integral_le_of_norm_le (hnorm.const_mul _) (ae_of_all _ fun x => by
          refine (norm_cexp_I_sub_le_abs _ _).trans ?_
          rw [← inner_sub_right]
          exact (abs_real_inner_le_norm _ _).trans (le_of_eq (mul_comm _ _)))
    _ = ‖t - t'‖ * ∫ x, ‖x‖ ∂(normalLaw d Γ) := integral_const_mul _ _
    _ ≤ _ := mul_le_mul_of_nonneg_left (integral_norm_normalLaw_le hΓ) (norm_nonneg _)

/-! ## 4. Lemma `A6:lemGauss` (via Lévy's continuity theorem) -/

/-- **`A6:lemGauss`**: pointwise convergence of the characteristic functions to `exp(-tᵀΓt/2)` gives
convergence in distribution to `N_d(0, Γ)`. -/
theorem tendstoInDistribution_normalLaw {d : ℕ} {Γ : Matrix (Fin d) (Fin d) ℝ} (hΓ : Γ.PosSemidef)
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {Y : ℕ → Ω → EuclideanSpace ℝ (Fin d)} (hY : ∀ n, AEMeasurable (Y n) P)
    (hcf : ∀ t : EuclideanSpace ℝ (Fin d),
      Tendsto (fun n => ∫ ω, Complex.exp (((inner ℝ t (Y n ω) : ℝ) : ℂ) * Complex.I) ∂P) atTop
        (𝓝 (Complex.exp (-((WithLp.ofLp t ⬝ᵥ (Γ *ᵥ WithLp.ofLp t) : ℝ) : ℂ) / 2)))) :
    TendstoInDistribution Y atTop id (fun _ => P) (normalLaw d Γ) := by
  refine TendstoInDistribution.of_tendsto_charFun hY aemeasurable_id fun t => ?_
  rw [Measure.map_id, charFun_normalLaw hΓ]
  refine (hcf t).congr fun n => ?_
  rw [charFun_apply, integral_map (hY n) (by fun_prop)]
  simp_rw [real_inner_comm]

/-- **`A6:lemGauss`**, in the paper's form: `E F(Y_N) → E F(Y)` for every bounded continuous `F`. -/
theorem lemGauss_bcf {d : ℕ} {Γ : Matrix (Fin d) (Fin d) ℝ} (hΓ : Γ.PosSemidef)
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {Y : ℕ → Ω → EuclideanSpace ℝ (Fin d)} (hY : ∀ n, AEMeasurable (Y n) P)
    (hcf : ∀ t : EuclideanSpace ℝ (Fin d),
      Tendsto (fun n => ∫ ω, Complex.exp (((inner ℝ t (Y n ω) : ℝ) : ℂ) * Complex.I) ∂P) atTop
        (𝓝 (Complex.exp (-((WithLp.ofLp t ⬝ᵥ (Γ *ᵥ WithLp.ofLp t) : ℝ) : ℂ) / 2)))) :
    ∀ F : BoundedContinuousFunction (EuclideanSpace ℝ (Fin d)) ℝ,
      Tendsto (fun n => ∫ ω, F (Y n ω) ∂P) atTop (𝓝 (∫ x, F x ∂(normalLaw d Γ))) :=
  (tendstoInDistribution_iff_forall_integral_rclike_tendsto ℝ hY aemeasurable_id).1
    (tendstoInDistribution_normalLaw hΓ hY hcf)

theorem inner_toLp_toLp_eq_dotProduct {d : ℕ} (a y : Fin d → ℝ) :
    inner ℝ (WithLp.toLp 2 a : EuclideanSpace ℝ (Fin d)) (WithLp.toLp 2 y) = a ⬝ᵥ y := by
  rw [EuclideanSpace.inner_toLp_toLp, star_trivial, dotProduct_comm]

/-- `A6:lemGauss` for `Fin d → ℝ`-valued vectors (embedded with `WithLp.toLp 2`). -/
theorem tendstoInDistribution_normalLaw_pi {d : ℕ} {Γ : Matrix (Fin d) (Fin d) ℝ} (hΓ : Γ.PosSemidef)
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {Y : ℕ → Ω → Fin d → ℝ} (hY : ∀ n, AEMeasurable (Y n) P)
    (hcf : ∀ a : Fin d → ℝ,
      Tendsto (fun n => ∫ ω, Complex.exp (((a ⬝ᵥ Y n ω : ℝ) : ℂ) * Complex.I) ∂P) atTop
        (𝓝 (Complex.exp (-((a ⬝ᵥ (Γ *ᵥ a) : ℝ) : ℂ) / 2)))) :
    TendstoInDistribution (fun n ω => (WithLp.toLp 2 (Y n ω) : EuclideanSpace ℝ (Fin d))) atTop id
      (fun _ => P) (normalLaw d Γ) := by
  refine tendstoInDistribution_normalLaw hΓ
    (fun n => (PiLp.continuous_toLp 2 _).measurable.comp_aemeasurable (hY n)) fun t => ?_
  have h := hcf (WithLp.ofLp t)
  refine h.congr fun n => ?_
  congr 1
  funext ω
  rw [show t = WithLp.toLp 2 (WithLp.ofLp t) from rfl, inner_toLp_toLp_eq_dotProduct]

/-- `A6:lemGauss` (bounded continuous test functions) for `Fin d → ℝ`-valued vectors. -/
theorem lemGauss_bcf_pi {d : ℕ} {Γ : Matrix (Fin d) (Fin d) ℝ} (hΓ : Γ.PosSemidef)
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {Y : ℕ → Ω → Fin d → ℝ} (hY : ∀ n, AEMeasurable (Y n) P)
    (hcf : ∀ a : Fin d → ℝ,
      Tendsto (fun n => ∫ ω, Complex.exp (((a ⬝ᵥ Y n ω : ℝ) : ℂ) * Complex.I) ∂P) atTop
        (𝓝 (Complex.exp (-((a ⬝ᵥ (Γ *ᵥ a) : ℝ) : ℂ) / 2)))) :
    ∀ F : BoundedContinuousFunction (EuclideanSpace ℝ (Fin d)) ℝ,
      Tendsto (fun n => ∫ ω, F (WithLp.toLp 2 (Y n ω)) ∂P) atTop (𝓝 (∫ x, F x ∂(normalLaw d Γ))) :=
  (tendstoInDistribution_iff_forall_integral_rclike_tendsto ℝ
    (fun n => (PiLp.continuous_toLp 2 _).measurable.comp_aemeasurable (hY n)) aemeasurable_id).1
    (tendstoInDistribution_normalLaw_pi hΓ hY hcf)

/-! ## 5. Elementary inequalities of Part 5(d), Steps 3–5 -/

theorem hasDerivAt_ofReal_mul_I (s : ℝ) :
    HasDerivAt (fun s : ℝ => (s : ℂ) * Complex.I) Complex.I s := by
  have h0 : HasDerivAt (fun s : ℝ => (s : ℂ)) 1 s := by simpa using (hasDerivAt_id s).ofReal_comp
  simpa using h0.mul_const Complex.I

theorem norm_cexp_I_sub_one_sub_le_of_nonneg {x : ℝ} (hx : 0 ≤ x) :
    ‖Complex.exp ((x : ℂ) * Complex.I) - 1 - (x : ℂ) * Complex.I‖ ≤ x ^ 2 / 2 := by
  let f : ℝ → ℂ := fun s => Complex.exp ((s : ℂ) * Complex.I) - 1 - (s : ℂ) * Complex.I
  have hd : ∀ s : ℝ, HasDerivAt f (Complex.I * (Complex.exp ((s : ℂ) * Complex.I) - 1)) s := by
    intro s
    have h1 := hasDerivAt_ofReal_mul_I s
    have := (h1.cexp.sub_const 1).sub h1
    convert this using 1
    ring
  have hB : ∀ s : ℝ, HasDerivAt (fun s : ℝ => s ^ 2 / 2) s s := by
    intro s
    convert (hasDerivAt_pow 2 s).div_const 2 using 1
    norm_num
  refine image_norm_le_of_norm_deriv_right_le_deriv_boundary (f := f) (a := 0) (b := x)
    (fun s _ => (hd s).continuousAt.continuousWithinAt) (fun s _ => (hd s).hasDerivWithinAt)
    (by simp [f]) hB ?_ ⟨hx, le_rfl⟩
  intro s hs
  rw [norm_mul, Complex.norm_I, one_mul]
  have := Real.norm_exp_I_mul_ofReal_sub_one_le (x := s)
  rw [mul_comm] at this
  simpa [Real.norm_eq_abs, abs_of_nonneg hs.1] using this

theorem norm_cexp_I_sub_taylor_of_nonneg {x : ℝ} (hx : 0 ≤ x) :
    ‖Complex.exp ((x : ℂ) * Complex.I) - 1 - (x : ℂ) * Complex.I + (x : ℂ) ^ 2 / 2‖ ≤ x ^ 3 / 6 := by
  let f : ℝ → ℂ := fun s => Complex.exp ((s : ℂ) * Complex.I) - 1 - (s : ℂ) * Complex.I + (s : ℂ) ^ 2 / 2
  have hd : ∀ s : ℝ,
      HasDerivAt f (Complex.I * (Complex.exp ((s : ℂ) * Complex.I) - 1 - (s : ℂ) * Complex.I)) s := by
    intro s
    have h1 := hasDerivAt_ofReal_mul_I s
    have h0 : HasDerivAt (fun s : ℝ => (s : ℂ)) 1 s := by simpa using (hasDerivAt_id s).ofReal_comp
    have h2 : HasDerivAt (fun s : ℝ => (s : ℂ) ^ 2 / 2) (s : ℂ) s := by
      have := (h0.mul h0).div_const 2
      convert this using 1 <;> first
        | (funext r; simp only [Pi.mul_apply]; ring)
        | ring
    have := ((h1.cexp.sub_const 1).sub h1).add h2
    convert this using 1
    ring_nf
    rw [Complex.I_sq]
    ring
  have hB : ∀ s : ℝ, HasDerivAt (fun s : ℝ => s ^ 3 / 6) (s ^ 2 / 2) s := by
    intro s
    convert (hasDerivAt_pow 3 s).div_const 6 using 1
    norm_num
    ring
  refine image_norm_le_of_norm_deriv_right_le_deriv_boundary (f := f) (a := 0) (b := x)
    (fun s _ => (hd s).continuousAt.continuousWithinAt) (fun s _ => (hd s).hasDerivWithinAt)
    (by simp [f]) hB ?_ ⟨hx, le_rfl⟩
  intro s hs
  rw [norm_mul, Complex.norm_I, one_mul]
  exact norm_cexp_I_sub_one_sub_le_of_nonneg hs.1

/-- Step 3, first inequality: `|e^{ix} - 1 - ix + x²/2| ≤ |x|³/6`. -/
theorem norm_cexp_I_sub_taylor (x : ℝ) :
    ‖Complex.exp ((x : ℂ) * Complex.I) - 1 - (x : ℂ) * Complex.I + (x : ℂ) ^ 2 / 2‖ ≤ |x| ^ 3 / 6 := by
  rcases le_total 0 x with hx | hx
  · rw [abs_of_nonneg hx]
    exact norm_cexp_I_sub_taylor_of_nonneg hx
  · have h := norm_cexp_I_sub_taylor_of_nonneg (neg_nonneg.2 hx)
    have hc : Complex.exp ((x : ℂ) * Complex.I) - 1 - (x : ℂ) * Complex.I + (x : ℂ) ^ 2 / 2 =
        (starRingEnd ℂ) (Complex.exp (((-x : ℝ) : ℂ) * Complex.I) - 1 - ((-x : ℝ) : ℂ) * Complex.I
          + ((-x : ℝ) : ℂ) ^ 2 / 2) := by
      simp only [map_add, map_sub, map_div₀, map_pow, map_one, map_mul, ← Complex.exp_conj,
        Complex.conj_ofReal, Complex.conj_I, map_ofNat]
      push_cast
      ring_nf
    rw [hc, Complex.norm_conj, abs_of_nonpos hx]
    exact h

/-- Step 3, second inequality: `|e^{-y} - 1 + y| ≤ y²/2` for `y ≥ 0`. -/
theorem abs_exp_neg_sub_one_add {y : ℝ} (hy : 0 ≤ y) : |Real.exp (-y) - 1 + y| ≤ y ^ 2 / 2 := by
  let f : ℝ → ℝ := fun s => Real.exp (-s) - 1 + s
  have hd : ∀ s : ℝ, HasDerivAt f (1 - Real.exp (-s)) s := by
    intro s
    have := (((hasDerivAt_neg s).exp).sub_const 1).add (hasDerivAt_id s)
    convert this using 1
    · funext r
      simp [f]
    · ring
  have hB : ∀ s : ℝ, HasDerivAt (fun s : ℝ => s ^ 2 / 2) s s := by
    intro s
    convert (hasDerivAt_pow 2 s).div_const 2 using 1
    norm_num
  have key : ‖f y‖ ≤ y ^ 2 / 2 := image_norm_le_of_norm_deriv_right_le_deriv_boundary (f := f) (a := 0)
    (b := y) (fun s _ => (hd s).continuousAt.continuousWithinAt) (fun s _ => (hd s).hasDerivWithinAt)
    (by simp [f]) hB ?_ ⟨hy, le_rfl⟩
  · rw [Real.norm_eq_abs] at key
    exact key
  · intro s hs
    rw [Real.norm_eq_abs, abs_le]
    have h1 := Real.add_one_le_exp (-s)
    have h2 : Real.exp (-s) ≤ 1 := Real.exp_le_one_iff.2 (neg_nonpos.2 hs.1)
    constructor <;> linarith [hs.1]

/-- Step 3, third inequality: `|a^N - b^N| ≤ N |a - b|` for `|a|, |b| ≤ 1`. -/
theorem norm_pow_sub_pow_le {a b : ℂ} (ha : ‖a‖ ≤ 1) (hb : ‖b‖ ≤ 1) (N : ℕ) :
    ‖a ^ N - b ^ N‖ ≤ N * ‖a - b‖ := by
  induction N with
  | zero => simp
  | succ n ih =>
    have e : a ^ (n + 1) - b ^ (n + 1) = a * (a ^ n - b ^ n) + (a - b) * b ^ n := by ring
    rw [e]
    calc _ ≤ ‖a * (a ^ n - b ^ n)‖ + ‖(a - b) * b ^ n‖ := norm_add_le _ _
      _ ≤ 1 * (n * ‖a - b‖) + ‖a - b‖ * 1 := by
        rw [norm_mul, norm_mul, norm_pow]
        exact add_le_add (mul_le_mul ha ih (norm_nonneg _) zero_le_one)
          (mul_le_mul_of_nonneg_left (pow_le_one₀ (norm_nonneg _) hb) (norm_nonneg _))
      _ = _ := by push_cast; ring

/-- Step 5: `|e^{ix} - e^{iy}| ≤ min{2, |x - y|}`. -/
theorem norm_cexp_I_sub_le (x y : ℝ) :
    ‖Complex.exp ((x : ℂ) * Complex.I) - Complex.exp ((y : ℂ) * Complex.I)‖ ≤ min 2 |x - y| := by
  refine le_min ?_ (norm_cexp_I_sub_le_abs x y)
  refine (norm_sub_le _ _).trans ?_
  rw [Complex.norm_exp_ofReal_mul_I, Complex.norm_exp_ofReal_mul_I]
  norm_num

/-- Step 4: `|e^{-x} - e^{-y}| ≤ min{1, |x - y|}` for `x, y ≥ 0`. -/
theorem abs_exp_neg_sub_exp_neg_le {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) :
    |Real.exp (-x) - Real.exp (-y)| ≤ min 1 |x - y| := by
  have hx1 : Real.exp (-x) ≤ 1 := Real.exp_le_one_iff.2 (neg_nonpos.2 hx)
  have hy1 : Real.exp (-y) ≤ 1 := Real.exp_le_one_iff.2 (neg_nonpos.2 hy)
  have hx0 := Real.exp_pos (-x)
  have hy0 := Real.exp_pos (-y)
  refine le_min (abs_le.2 ⟨by linarith, by linarith⟩) ?_
  -- Lipschitz bound, by symmetry from `u ≤ v`
  have lip : ∀ u v : ℝ, 0 ≤ u → u ≤ v → Real.exp (-u) - Real.exp (-v) ≤ v - u := by
    intro u v hu huv
    have e : Real.exp (-v) = Real.exp (-u) * Real.exp (-(v - u)) := by
      rw [← Real.exp_add]
      ring_nf
    have h2 := Real.add_one_le_exp (-(v - u))
    have hu1 : Real.exp (-u) ≤ 1 := Real.exp_le_one_iff.2 (neg_nonpos.2 hu)
    have hu0 := Real.exp_pos (-u)
    rw [e]
    nlinarith [mul_le_mul_of_nonneg_left h2 hu0.le, mul_nonneg (sub_nonneg.2 hu1) (sub_nonneg.2 huv)]
  rcases le_total x y with hxy | hxy
  · rw [abs_of_nonneg (by linarith [Real.exp_le_exp.2 (neg_le_neg hxy)]), abs_of_nonpos (by linarith)]
    linarith [lip x y hx hxy]
  · rw [abs_of_nonpos (by linarith [Real.exp_le_exp.2 (neg_le_neg hxy)]), abs_of_nonneg (by linarith)]
    linarith [lip y x hy hxy]

/-- Step 3, one variable (`A6_thm4.tex` l.726–727): for `Y` centred with `|Y| ≤ κ` and `σ² = E Y²`,
`|E e^{iwY} - e^{-w²σ²/2}| ≤ |w|³κ³/6 + w⁴κ⁴/8`. -/
theorem norm_integral_cexp_sub_gauss_le {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    [IsProbabilityMeasure μ] {Y : Ω → ℝ} (hYm : AEMeasurable Y μ) {κ : ℝ} (hYb : ∀ᵐ ω ∂μ, |Y ω| ≤ κ)
    (hY0 : ∫ ω, Y ω ∂μ = 0) (w : ℝ) :
    ‖∫ ω, Complex.exp (((w * Y ω : ℝ) : ℂ) * Complex.I) ∂μ
        - Complex.exp (-(((w ^ 2 * ∫ ω, Y ω ^ 2 ∂μ : ℝ)) : ℂ) / 2)‖
      ≤ |w| ^ 3 * κ ^ 3 / 6 + w ^ 4 * κ ^ 4 / 8 := by
  obtain ⟨ω0, hω0⟩ := hYb.exists
  have hκ : 0 ≤ κ := (abs_nonneg _).trans hω0
  set σ2 := ∫ ω, Y ω ^ 2 ∂μ with hσ2
  have hYi : Integrable Y μ :=
    (integrable_const κ).mono' hYm.aestronglyMeasurable (hYb.mono fun ω h => by rwa [Real.norm_eq_abs])
  have hY2i : Integrable (fun ω => Y ω ^ 2) μ :=
    (integrable_const (κ ^ 2)).mono' (hYm.pow_const 2).aestronglyMeasurable (hYb.mono fun ω h => by
      rw [Real.norm_eq_abs, abs_pow]
      exact pow_le_pow_left₀ (abs_nonneg _) h 2)
  have hσ0 : 0 ≤ σ2 := integral_nonneg fun ω => sq_nonneg _
  have hσκ : σ2 ≤ κ ^ 2 := by
    calc σ2 ≤ ∫ _ω, κ ^ 2 ∂μ := integral_mono_ae hY2i (integrable_const _) (hYb.mono fun ω h => by
          show Y ω ^ 2 ≤ κ ^ 2
          rw [← sq_abs (Y ω)]
          exact pow_le_pow_left₀ (abs_nonneg _) h 2)
      _ = κ ^ 2 := by simp
  set R : Ω → ℂ := fun ω => Complex.exp (((w * Y ω : ℝ) : ℂ) * Complex.I) - 1 - ((w * Y ω : ℝ) : ℂ) * Complex.I
    + ((w * Y ω : ℝ) : ℂ) ^ 2 / 2 with hR
  have hRb : ∀ᵐ ω ∂μ, ‖R ω‖ ≤ |w| ^ 3 * κ ^ 3 / 6 := hYb.mono fun ω h => by
    refine (norm_cexp_I_sub_taylor _).trans ?_
    rw [abs_mul, mul_pow]
    gcongr
  have hYc : AEMeasurable (fun ω => ((w * Y ω : ℝ) : ℂ)) μ :=
    Complex.measurable_ofReal.comp_aemeasurable (hYm.const_mul w)
  have hRm : AEStronglyMeasurable R μ := by
    have : AEMeasurable R μ := by
      simp only [hR]
      exact ((((hYc.mul_const Complex.I).cexp).sub_const 1).sub (hYc.mul_const Complex.I)).add
        ((hYc.pow_const 2).div_const 2)
    exact this.aestronglyMeasurable
  have hRi : Integrable R μ := (integrable_const _).mono' hRm hRb
  have hAi : Integrable (fun ω => (((1 - w ^ 2 * Y ω ^ 2 / 2 : ℝ)) : ℂ)) μ :=
    ((integrable_const 1).sub ((hY2i.const_mul (w ^ 2)).div_const 2)).ofReal
  have hBi : Integrable (fun ω => ((w * Y ω : ℝ) : ℂ) * Complex.I) μ :=
    (hYi.const_mul w).ofReal.mul_const _
  have hdec : (fun ω => Complex.exp (((w * Y ω : ℝ) : ℂ) * Complex.I)) =
      fun ω => (((1 - w ^ 2 * Y ω ^ 2 / 2 : ℝ)) : ℂ) + ((w * Y ω : ℝ) : ℂ) * Complex.I + R ω := by
    funext ω
    simp only [hR]
    push_cast
    ring
  have hA : ∫ ω, (((1 - w ^ 2 * Y ω ^ 2 / 2 : ℝ)) : ℂ) ∂μ = ((1 - w ^ 2 * σ2 / 2 : ℝ) : ℂ) := by
    rw [integral_complex_ofReal]
    congr 1
    rw [integral_sub (integrable_const 1) ((hY2i.const_mul (w ^ 2)).div_const 2), integral_div,
      integral_const_mul]
    simp [hσ2]
  have hB : ∫ ω, ((w * Y ω : ℝ) : ℂ) * Complex.I ∂μ = 0 := by
    rw [integral_mul_const, integral_complex_ofReal, integral_const_mul, hY0]
    simp
  have hI : ∫ ω, Complex.exp (((w * Y ω : ℝ) : ℂ) * Complex.I) ∂μ
      = ((1 - w ^ 2 * σ2 / 2 : ℝ) : ℂ) + ∫ ω, R ω ∂μ := by
    rw [hdec, integral_add (f := fun ω => (((1 - w ^ 2 * Y ω ^ 2 / 2 : ℝ)) : ℂ) + ((w * Y ω : ℝ) : ℂ) * Complex.I)
      (hAi.add hBi) hRi, integral_add hAi hBi, hA, hB, add_zero]
  have hE : Complex.exp (-(((w ^ 2 * σ2 : ℝ)) : ℂ) / 2) = ((Real.exp (-(w ^ 2 * σ2 / 2)) : ℝ) : ℂ) := by
    rw [Complex.ofReal_exp]
    congr 1
    push_cast
    ring
  have hRI : ‖∫ ω, R ω ∂μ‖ ≤ |w| ^ 3 * κ ^ 3 / 6 := by
    have := norm_integral_le_of_norm_le_const hRb
    simpa using this
  have hexp := abs_exp_neg_sub_one_add (y := w ^ 2 * σ2 / 2) (by positivity)
  rw [hI, hE]
  have e : ((1 - w ^ 2 * σ2 / 2 : ℝ) : ℂ) + ∫ ω, R ω ∂μ - ((Real.exp (-(w ^ 2 * σ2 / 2)) : ℝ) : ℂ)
      = (∫ ω, R ω ∂μ) - ((Real.exp (-(w ^ 2 * σ2 / 2)) - 1 + w ^ 2 * σ2 / 2 : ℝ) : ℂ) := by
    push_cast
    ring
  rw [e]
  refine (norm_sub_le _ _).trans ?_
  rw [Complex.norm_real, Real.norm_eq_abs]
  have hσ4 : σ2 ^ 2 ≤ (κ ^ 2) ^ 2 := pow_le_pow_left₀ hσ0 hσκ 2
  have hw4 : (w ^ 2 * σ2 / 2) ^ 2 / 2 ≤ w ^ 4 * κ ^ 4 / 8 := by
    have : (w ^ 2 * σ2 / 2) ^ 2 / 2 = w ^ 4 * σ2 ^ 2 / 8 := by ring
    rw [this]
    have : (κ ^ 2) ^ 2 = κ ^ 4 := by ring
    rw [this] at hσ4
    gcongr
  linarith

/-- Step 3, display `A6:e-cf` (analytic form): with `w = θ z/√N`, `0 ≤ z ≤ 1`, the `N`-th power of the
one-variable characteristic function `E e^{iwY}` (the CF of a sum of `N` iid copies) is within
`|θ|³κ³/(6√N) + θ⁴κ⁴/(8N)` of `exp(-θ² z² σ²/2)`. -/
theorem norm_integral_cexp_pow_sub_gauss_le {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    [IsProbabilityMeasure μ] {Y : Ω → ℝ} (hYm : AEMeasurable Y μ) {κ : ℝ} (hYb : ∀ᵐ ω ∂μ, |Y ω| ≤ κ)
    (hY0 : ∫ ω, Y ω ∂μ = 0) {N : ℕ} (hN : 0 < N) (θ : ℝ) {z : ℝ} (hz0 : 0 ≤ z) (hz1 : z ≤ 1) :
    ‖(∫ ω, Complex.exp (((θ * z / Real.sqrt N * Y ω : ℝ) : ℂ) * Complex.I) ∂μ) ^ N
        - Complex.exp (-(((θ ^ 2 * (z ^ 2 * ∫ ω, Y ω ^ 2 ∂μ) : ℝ)) : ℂ) / 2)‖
      ≤ |θ| ^ 3 * κ ^ 3 / (6 * Real.sqrt N) + θ ^ 4 * κ ^ 4 / (8 * N) := by
  obtain ⟨ω0, hω0⟩ := hYb.exists
  have hκ : 0 ≤ κ := (abs_nonneg _).trans hω0
  set s := Real.sqrt N with hs
  have hs0 : 0 < s := Real.sqrt_pos.2 (Nat.cast_pos.2 hN)
  have hNs : (N : ℝ) = s ^ 2 := (Real.sq_sqrt (Nat.cast_nonneg N)).symm
  set w := θ * z / s with hw
  set σ2 := ∫ ω, Y ω ^ 2 ∂μ with hσ2
  have hσ0 : 0 ≤ σ2 := integral_nonneg fun ω => sq_nonneg _
  set a := ∫ ω, Complex.exp (((w * Y ω : ℝ) : ℂ) * Complex.I) ∂μ with ha
  set b := Complex.exp (-(((w ^ 2 * σ2 : ℝ)) : ℂ) / 2) with hb
  have hbN : b ^ N = Complex.exp (-(((θ ^ 2 * (z ^ 2 * σ2) : ℝ)) : ℂ) / 2) := by
    rw [hb, ← Complex.exp_nat_mul]
    congr 1
    have hNw : (N : ℝ) * (w ^ 2 * σ2) = θ ^ 2 * (z ^ 2 * σ2) := by
      rw [hNs, hw]
      field_simp
    rw [← hNw]
    push_cast
    ring
  have ha1 : ‖a‖ ≤ 1 := by
    have := norm_integral_le_of_norm_le_const (μ := μ)
      (f := fun ω => Complex.exp (((w * Y ω : ℝ) : ℂ) * Complex.I)) (C := 1)
      (ae_of_all _ fun ω => by rw [Complex.norm_exp_ofReal_mul_I])
    simpa [ha] using this
  have hb1 : ‖b‖ ≤ 1 := by
    have : b = ((Real.exp (-(w ^ 2 * σ2 / 2)) : ℝ) : ℂ) := by
      rw [hb, Complex.ofReal_exp]
      congr 1
      push_cast
      ring
    rw [this, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (Real.exp_pos _)]
    exact Real.exp_le_one_iff.2 (by have : 0 ≤ w ^ 2 * σ2 / 2 := by positivity
                                    linarith)
  rw [← hbN]
  refine (norm_pow_sub_pow_le ha1 hb1 N).trans ?_
  refine (mul_le_mul_of_nonneg_left (norm_integral_cexp_sub_gauss_le hYm hYb hY0 w)
    (Nat.cast_nonneg N)).trans ?_
  have habs : |w| = |θ| * z / s := by
    rw [hw, abs_div, abs_mul, abs_of_nonneg hz0, abs_of_pos hs0]
  rw [habs, hNs]
  have e1 : s ^ 2 * ((|θ| * z / s) ^ 3 * κ ^ 3 / 6 + w ^ 4 * κ ^ 4 / 8)
      = |θ| ^ 3 * κ ^ 3 / (6 * s) * z ^ 3 + θ ^ 4 * κ ^ 4 / (8 * s ^ 2) * z ^ 4 := by
    rw [hw]
    field_simp
  rw [e1]
  have hz3 : z ^ 3 ≤ 1 := pow_le_one₀ hz0 hz1
  have hz4 : z ^ 4 ≤ 1 := pow_le_one₀ hz0 hz1
  have c1 : 0 ≤ |θ| ^ 3 * κ ^ 3 / (6 * s) := by positivity
  have c2 : 0 ≤ θ ^ 4 * κ ^ 4 / (8 * s ^ 2) := by positivity
  nlinarith [mul_le_mul_of_nonneg_left hz3 c1, mul_le_mul_of_nonneg_left hz4 c2]

end SmcBvs
