import SmcBvs.ThmM.Statement
import SmcBvs.Hellinger.Reduction
import SmcBvs.LinAlg.LambdaMinEig

/-!
# Theorem 3 (`thm:mis`), Lemma `A3:M0`: the population least-squares problem

Manuscript: `appendix/A3_thm3.tex` §`A3:sec-conv` (population objects) and Lemma `A3:M0` with its proof.

All statements take the `Q`-level fields of A8(a) as one explicit hypothesis `h : PopA8 Q` (or only the moment
fields, `h : PopMoments Q`); `PopA8.of_A8a` builds it from `FixedCandA8a k Q P Z`. No `variable` blocks, no
instances, no placeholders; only the standard axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Contents
* Integrability under `Q` of `y`, `x_j`, `x_j x_l`, `x_j y`, `y²`, `(y - a - xᵀb)²` (L² fields of A8(a)).
* `quad_gram`: the quadratic form of a Gram matrix `(∫ f_i f_j)` is `∫ (∑ v_i f_i)²`.
* `integral_lin_sq` (master identity): `E(t y - a - xᵀb)² = (t E y - a - mᵀb)² + t² τ_y² - 2 t bᵀc_{xy} + bᵀΣb`.
* (a) `popCovX_posDef`, `lambdaMin_popCovX_pos`; correlation matrix `popCorrX`, `popCorrX_posDef`,
  `lambdaMin_popCorrX_pos`; `Γ = E ZZᵀ` (`popGamma`), `popGamma_quad`, `popGamma_posDef`,
  `lambdaMin_popGamma_pos`; sub-blocks `popCovXS`, `betaS`, `alphaS`, `sigma2S`, `rho2S`; `popRisk_eq_quad_S`
  (completion of the square on `S`), unique minimiser `popRisk_padS_eq_sigma2S_iff`, `sigma2S_eq`,
  `sigma2S_eq_iInf`; full candidate set: `popRisk_eq_quad`, `popRiskInf_eq_sigma2C`, `popRisk_eq_popRiskInf_iff`,
  `sigma2C_pos`, `popVarY_pos`, `one_sub_rho2S_pos`; monotonicity `sigma2S_antitone`, `sigma2C_le_sigma2S`,
  `sigma2S_le_popVarY`.
* (b) `integral_epsC_eq_zero`, `integral_x_mul_epsC_eq_zero`, `integral_epsC_sq_eq_sigma2C`.
* (c) `lemma_M0_c`; (d) `lemma_M0_d`.
* (e) `lemma_M0_e : IsUniqueLogScoreMax Q (alphaC Q) (betaC Q) (sigma2C Q)` (log-score maximiser, uniqueness,
  identifiability of the Gaussian linear law over `P_x = Q.map Prod.fst`).
-/

noncomputable section
open scoped BigOperators ENNReal Matrix
open MeasureTheory ProbabilityTheory

namespace SmcBvs.ThmM

/-! ## Hypotheses -/

/-- The moment fields of A8(a) at the level of the row law `Q`. -/
structure PopMoments {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) : Prop where
  /-- `Q` is a probability measure. -/
  prob : IsProbabilityMeasure Q
  /-- `E y² < ∞`. -/
  y_memLp : MemLp (fun z : (Fin k → ℝ) × ℝ => z.2) 2 Q
  /-- `E x_j² < ∞`. -/
  x_memLp : ∀ j : Fin k, MemLp (fun z : (Fin k → ℝ) × ℝ => z.1 j) 2 Q

/-- The `Q`-level fields of A8(a): moments, nonsingular `Var(x_𝒞)`, `σ_𝒞² > 0`. -/
structure PopA8 {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) : Prop extends PopMoments Q where
  /-- `Var(x_𝒞)` is nonsingular. -/
  cov_nonsing : (popCovX Q).det ≠ 0
  /-- `σ_𝒞² > 0` (as the infimum). -/
  sigma2_pos : 0 < popRiskInf Q

/-- A8(a) gives the `Q`-level hypotheses. -/
theorem PopA8.of_A8a (k : ℕ) {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) : PopA8 Q :=
  { prob := hA8a.Q_prob, y_memLp := hA8a.y_memLp, x_memLp := hA8a.x_memLp,
    cov_nonsing := hA8a.cov_nonsing, sigma2_pos := hA8a.sigma2_pos }

/-- `0 < k` under A8(a). -/
theorem k_pos_of_A8a (k : ℕ) {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) : 0 < k :=
  lt_of_lt_of_le two_pos hA8a.k_ge_two

/-! ## Generic lemmas -/

/-- The product of two `L²` real functions is integrable (polarisation). -/
theorem integrable_mul_of_memLp_two {α : Type*} [MeasurableSpace α] {μ : Measure α} {f g : α → ℝ}
    (hf : MemLp f 2 μ) (hg : MemLp g 2 μ) : Integrable (fun x => f x * g x) μ := by
  have h1 : Integrable (fun x => (f x + g x) ^ 2) μ := (hf.add hg).integrable_sq
  have h2 : Integrable (fun x => (f x - g x) ^ 2) μ := (hf.sub hg).integrable_sq
  have h3 : Integrable (fun x => ((f x + g x) ^ 2 - (f x - g x) ^ 2) / 4) μ := (h1.sub h2).div_const 4
  refine h3.congr (Filter.Eventually.of_forall fun x => ?_)
  simp only
  ring

/-- The quadratic form of a Gram matrix: `vᵀ (∫ f_i f_j) v = ∫ (∑ v_i f_i)²`. -/
theorem quad_gram {ι : Type*} [Fintype ι] {α : Type*} [MeasurableSpace α] (μ : Measure α)
    (f : ι → α → ℝ) (hf : ∀ i j, Integrable (fun z => f i z * f j z) μ) (v : ι → ℝ) :
    v ⬝ᵥ (Matrix.of fun i j => ∫ z, f i z * f j z ∂μ) *ᵥ v = ∫ z, (∑ i, v i * f i z) ^ 2 ∂μ := by
  have hpt : ∀ z, (∑ i, v i * f i z) ^ 2 = ∑ i, ∑ j, v i * v j * (f i z * f j z) := by
    intro z
    rw [sq, Finset.sum_mul_sum]
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring
  have hi : ∀ i j, Integrable (fun z => v i * v j * (f i z * f j z)) μ := fun i j =>
    (hf i j).const_mul (v i * v j)
  have hi' : ∀ i ∈ (Finset.univ : Finset ι),
      Integrable (fun z => ∑ j, v i * v j * (f i z * f j z)) μ := fun i _ =>
    integrable_finsetSum _ fun j _ => hi i j
  rw [integral_congr_ae (Filter.Eventually.of_forall hpt), integral_finsetSum _ hi']
  simp only [dotProduct, Matrix.mulVec, Matrix.of_apply]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [integral_finsetSum _ fun j _ => hi i j, Finset.mul_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [integral_const_mul]
  ring

/-- `E g² = (E g)² + E (g - E g)²` for `g ∈ L²` under a probability measure. -/
theorem integral_sq_eq {α : Type*} [MeasurableSpace α] (μ : Measure α) (hμ : IsProbabilityMeasure μ)
    {g : α → ℝ} (hg : MemLp g 2 μ) :
    ∫ z, g z ^ 2 ∂μ = (∫ z, g z ∂μ) ^ 2 + ∫ z, (g z - ∫ w, g w ∂μ) ^ 2 ∂μ := by
  have hg1 : Integrable g μ := hg.integrable one_le_two
  have hg2 : Integrable (fun z => g z ^ 2) μ := hg.integrable_sq
  have e : ∀ z, (g z - ∫ w, g w ∂μ) ^ 2 = g z ^ 2 - 2 * (∫ w, g w ∂μ) * g z + (∫ w, g w ∂μ) ^ 2 :=
    fun z => by ring
  have i1 : Integrable (fun z => 2 * (∫ w, g w ∂μ) * g z) μ := hg1.const_mul _
  have i2 : Integrable (fun z => g z ^ 2 - 2 * (∫ w, g w ∂μ) * g z) μ := hg2.sub i1
  rw [integral_congr_ae (Filter.Eventually.of_forall e), integral_add i2 (integrable_const _),
    integral_sub hg2 i1, integral_const_mul, integral_const]
  simp only [probReal_univ, one_smul]
  ring

/-- Completion of the square for a symmetric invertible matrix. -/
theorem complete_sq {ι : Type*} [Fintype ι] [DecidableEq ι] (M : Matrix ι ι ℝ) (hMs : Mᵀ = M)
    (hM : IsUnit M.det) (τ μ : ℝ) (c m : ι → ℝ) (a : ℝ) (b : ι → ℝ) :
    (μ - a - ∑ i, m i * b i) ^ 2 + (τ - 2 * (b ⬝ᵥ c) + b ⬝ᵥ M *ᵥ b) =
      (τ - c ⬝ᵥ (M⁻¹ *ᵥ c)) + ((a - (μ - ∑ i, m i * (M⁻¹ *ᵥ c) i) + ∑ i, m i * (b i - (M⁻¹ *ᵥ c) i)) ^ 2
        + (b - M⁻¹ *ᵥ c) ⬝ᵥ M *ᵥ (b - M⁻¹ *ᵥ c)) := by
  set β := M⁻¹ *ᵥ c with hβ
  have hMβ : M *ᵥ β = c := by
    rw [hβ, Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv _ hM, Matrix.one_mulVec]
  have hsym : β ⬝ᵥ M *ᵥ b = b ⬝ᵥ M *ᵥ β := by
    rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hMs, dotProduct_comm]
  have hq : (b - β) ⬝ᵥ M *ᵥ (b - β) = b ⬝ᵥ M *ᵥ b - 2 * (b ⬝ᵥ c) + c ⬝ᵥ β := by
    rw [Matrix.mulVec_sub, sub_dotProduct, dotProduct_sub, dotProduct_sub, hsym, hMβ, dotProduct_comm β c]
    ring
  have hs : ∑ i, m i * (b i - β i) = ∑ i, m i * b i - ∑ i, m i * β i := by
    rw [← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun i _ => by ring
  rw [hq, hs]
  ring

/-- A real matrix equal to its transpose is Hermitian. -/
theorem isHermitian_of_transpose_eq {ι : Type*} {M : Matrix ι ι ℝ} (h : Mᵀ = M) : M.IsHermitian := by
  unfold Matrix.IsHermitian
  rw [Matrix.conjTranspose_eq_transpose_of_trivial, h]

/-- A positive definite matrix on a nonempty index type has `λ_min > 0`. -/
theorem lambdaMin_pos_of_posDef {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι] {C : Matrix ι ι ℝ}
    (hC : C.PosDef) : 0 < lambdaMin C := by
  rw [lambdaMin_eq_min_eigenvalues hC.isHermitian]
  exact (Finset.lt_inf'_iff _).mpr fun i _ => hC.eigenvalues_pos i

/-! ## Integrability under `Q` -/

theorem memLp_const_Q {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopMoments Q) (c : ℝ) :
    MemLp (fun _ : (Fin k → ℝ) × ℝ => c) 2 Q := by
  have := h.prob
  exact memLp_const c

/-- `t y - a - xᵀ b ∈ L²(Q)`. -/
theorem memLp_lin {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopMoments Q) (t a : ℝ) (b : Fin k → ℝ) :
    MemLp (fun z : (Fin k → ℝ) × ℝ => t * z.2 - a - ∑ j, z.1 j * b j) 2 Q := by
  have hs : MemLp (fun z : (Fin k → ℝ) × ℝ => ∑ j, z.1 j * b j) 2 Q :=
    memLp_finsetSum _ fun j _ => (h.x_memLp j).mul_const (b j)
  exact ((h.y_memLp.const_mul t).sub (memLp_const_Q Q h a)).sub hs

/-- `x_j - E x_j ∈ L²(Q)`. -/
theorem memLp_xc {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopMoments Q) (j : Fin k) :
    MemLp (fun z : (Fin k → ℝ) × ℝ => z.1 j - popMeanX Q j) 2 Q :=
  (h.x_memLp j).sub (memLp_const_Q Q h _)

/-- `y - E y ∈ L²(Q)`. -/
theorem memLp_yc {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopMoments Q) :
    MemLp (fun z : (Fin k → ℝ) × ℝ => z.2 - popMeanY Q) 2 Q :=
  h.y_memLp.sub (memLp_const_Q Q h _)

theorem integrable_y {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopMoments Q) :
    Integrable (fun z : (Fin k → ℝ) × ℝ => z.2) Q := by
  have := h.prob
  exact h.y_memLp.integrable one_le_two

theorem integrable_x {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopMoments Q) (j : Fin k) :
    Integrable (fun z : (Fin k → ℝ) × ℝ => z.1 j) Q := by
  have := h.prob
  exact (h.x_memLp j).integrable one_le_two

theorem integrable_x_mul_x {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopMoments Q) (j l : Fin k) :
    Integrable (fun z : (Fin k → ℝ) × ℝ => z.1 j * z.1 l) Q :=
  integrable_mul_of_memLp_two (h.x_memLp j) (h.x_memLp l)

theorem integrable_x_mul_y {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopMoments Q) (j : Fin k) :
    Integrable (fun z : (Fin k → ℝ) × ℝ => z.1 j * z.2) Q :=
  integrable_mul_of_memLp_two (h.x_memLp j) h.y_memLp

theorem integrable_y_sq {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopMoments Q) :
    Integrable (fun z : (Fin k → ℝ) × ℝ => z.2 ^ 2) Q :=
  h.y_memLp.integrable_sq

theorem integrable_lin_sq {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopMoments Q) (t a : ℝ)
    (b : Fin k → ℝ) :
    Integrable (fun z : (Fin k → ℝ) × ℝ => (t * z.2 - a - ∑ j, z.1 j * b j) ^ 2) Q :=
  (memLp_lin Q h t a b).integrable_sq

/-- The risk integrand `(y - a - xᵀ b)²` is integrable. -/
theorem integrable_risk {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopMoments Q) (a : ℝ)
    (b : Fin k → ℝ) :
    Integrable (fun z : (Fin k → ℝ) × ℝ => (z.2 - a - ∑ j, z.1 j * b j) ^ 2) Q := by
  have := integrable_lin_sq Q h 1 a b
  simpa only [one_mul] using this

/-! ## Master identities -/

/-- `E(t y - a - xᵀ b) = t E y - a - mᵀ b`. -/
theorem integral_lin {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopMoments Q) (t a : ℝ)
    (b : Fin k → ℝ) :
    ∫ z, (t * z.2 - a - ∑ j, z.1 j * b j) ∂Q = t * popMeanY Q - a - ∑ j, popMeanX Q j * b j := by
  have := h.prob
  have i1 : Integrable (fun z : (Fin k → ℝ) × ℝ => t * z.2) Q := (integrable_y Q h).const_mul t
  have i2 : Integrable (fun z : (Fin k → ℝ) × ℝ => t * z.2 - a) Q := i1.sub (integrable_const a)
  have i3 : ∀ j ∈ (Finset.univ : Finset (Fin k)),
      Integrable (fun z : (Fin k → ℝ) × ℝ => z.1 j * b j) Q :=
    fun j _ => (integrable_x Q h j).mul_const (b j)
  have i4 : Integrable (fun z : (Fin k → ℝ) × ℝ => ∑ j, z.1 j * b j) Q := integrable_finsetSum _ i3
  rw [integral_sub i2 i4, integral_sub i1 (integrable_const a), integral_const_mul,
    integral_finsetSum _ i3, integral_const]
  simp only [integral_mul_const, probReal_univ, one_smul]
  rfl

/-- `Var(x)` is the Gram matrix of the centred coordinates. -/
theorem popCovX_quad {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopMoments Q) (b : Fin k → ℝ) :
    b ⬝ᵥ popCovX Q *ᵥ b = ∫ z, (∑ j, b j * (z.1 j - popMeanX Q j)) ^ 2 ∂Q :=
  quad_gram Q (fun j z => z.1 j - popMeanX Q j)
    (fun j l => integrable_mul_of_memLp_two (memLp_xc Q h j) (memLp_xc Q h l)) b

theorem popCovX_quad_nonneg {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopMoments Q)
    (b : Fin k → ℝ) : 0 ≤ b ⬝ᵥ popCovX Q *ᵥ b := by
  rw [popCovX_quad Q h b]
  exact integral_nonneg fun z => sq_nonneg _

/-- **Master identity.** `E(t y - a - xᵀb)² = (t E y - a - mᵀb)² + (t² τ_y² - 2 t bᵀc_{xy} + bᵀΣb)`. -/
theorem integral_lin_sq {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopMoments Q) (t a : ℝ)
    (b : Fin k → ℝ) :
    ∫ z, (t * z.2 - a - ∑ j, z.1 j * b j) ^ 2 ∂Q =
      (t * popMeanY Q - a - ∑ j, popMeanX Q j * b j) ^ 2 +
        (t ^ 2 * popVarY Q - 2 * t * (b ⬝ᵥ popCovXY Q) + b ⬝ᵥ popCovX Q *ᵥ b) := by
  have := h.prob
  rw [integral_sq_eq Q h.prob (memLp_lin Q h t a b), integral_lin Q h t a b]
  congr 1
  have e : ∀ z : (Fin k → ℝ) × ℝ,
      (t * z.2 - a - ∑ j, z.1 j * b j - (t * popMeanY Q - a - ∑ j, popMeanX Q j * b j)) ^ 2 =
        (t ^ 2 * (z.2 - popMeanY Q) ^ 2 -
            2 * t * ∑ j, b j * ((z.1 j - popMeanX Q j) * (z.2 - popMeanY Q))) +
          (∑ j, b j * (z.1 j - popMeanX Q j)) ^ 2 := by
    intro z
    have h1 : ∑ j, b j * (z.1 j - popMeanX Q j) = ∑ j, z.1 j * b j - ∑ j, popMeanX Q j * b j := by
      rw [← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun j _ => by ring
    have h2 : ∑ j, b j * ((z.1 j - popMeanX Q j) * (z.2 - popMeanY Q)) =
        (∑ j, b j * (z.1 j - popMeanX Q j)) * (z.2 - popMeanY Q) := by
      rw [Finset.sum_mul]
      exact Finset.sum_congr rfl fun j _ => by ring
    rw [h2, h1]
    ring
  have i1 : Integrable (fun z : (Fin k → ℝ) × ℝ => t ^ 2 * (z.2 - popMeanY Q) ^ 2) Q :=
    (memLp_yc Q h).integrable_sq.const_mul _
  have i2' : ∀ j ∈ (Finset.univ : Finset (Fin k)), Integrable
      (fun z : (Fin k → ℝ) × ℝ => b j * ((z.1 j - popMeanX Q j) * (z.2 - popMeanY Q))) Q :=
    fun j _ => (integrable_mul_of_memLp_two (memLp_xc Q h j) (memLp_yc Q h)).const_mul _
  have i2 : Integrable (fun z : (Fin k → ℝ) × ℝ =>
      2 * t * ∑ j, b j * ((z.1 j - popMeanX Q j) * (z.2 - popMeanY Q))) Q :=
    (integrable_finsetSum _ i2').const_mul _
  have i12 : Integrable (fun z : (Fin k → ℝ) × ℝ => t ^ 2 * (z.2 - popMeanY Q) ^ 2 -
      2 * t * ∑ j, b j * ((z.1 j - popMeanX Q j) * (z.2 - popMeanY Q))) Q := i1.sub i2
  have i3 : Integrable (fun z : (Fin k → ℝ) × ℝ => (∑ j, b j * (z.1 j - popMeanX Q j)) ^ 2) Q :=
    (memLp_finsetSum _ fun j _ => (memLp_xc Q h j).const_mul (b j)).integrable_sq
  rw [integral_congr_ae (Filter.Eventually.of_forall e), integral_add i12 i3, integral_sub i1 i2,
    integral_const_mul, integral_const_mul, integral_finsetSum _ i2', ← popCovX_quad Q h b]
  have hc : ∑ j, ∫ z, b j * ((z.1 j - popMeanX Q j) * (z.2 - popMeanY Q)) ∂Q = b ⬝ᵥ popCovXY Q := by
    simp only [dotProduct]
    exact Finset.sum_congr rfl fun j _ => by rw [integral_const_mul]; rfl
  rw [hc]
  rfl

/-- `E(a + xᵀ b)² = (a + mᵀ b)² + bᵀ Σ b`. -/
theorem integral_affine_sq {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopMoments Q) (a : ℝ)
    (b : Fin k → ℝ) :
    ∫ z, (a + ∑ j, z.1 j * b j) ^ 2 ∂Q = (a + ∑ j, popMeanX Q j * b j) ^ 2 + b ⬝ᵥ popCovX Q *ᵥ b := by
  have e : ∀ z : (Fin k → ℝ) × ℝ,
      (a + ∑ j, z.1 j * b j) ^ 2 = (0 * z.2 - (-a) - ∑ j, z.1 j * (-b) j) ^ 2 := fun z => by
    simp only [Pi.neg_apply, mul_neg, Finset.sum_neg_distrib]
    ring
  rw [integral_congr_ae (Filter.Eventually.of_forall e), integral_lin_sq Q h 0 (-a) (-b)]
  simp only [Pi.neg_apply, mul_neg, Finset.sum_neg_distrib, Matrix.mulVec_neg, neg_dotProduct,
    dotProduct_neg, neg_neg]
  ring

/-- `popRisk` in closed form. -/
theorem popRisk_eq {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopMoments Q) (a : ℝ) (b : Fin k → ℝ) :
    popRisk Q a b = (popMeanY Q - a - ∑ j, popMeanX Q j * b j) ^ 2 +
      (popVarY Q - 2 * (b ⬝ᵥ popCovXY Q) + b ⬝ᵥ popCovX Q *ᵥ b) := by
  have := integral_lin_sq Q h 1 a b
  simp only [one_mul, one_pow, mul_one] at this
  exact this

/-- `popRisk Q (E y) 0 = Var(y)`. -/
theorem popRisk_mean_zero {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopMoments Q) :
    popRisk Q (popMeanY Q) 0 = popVarY Q := by
  rw [popRisk_eq Q h]
  simp

/-! ## (a) `Var(x)`, `Corr(x)` and `Γ = E ZZᵀ` are positive definite -/

theorem popCovX_apply_comm {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (j l : Fin k) :
    popCovX Q j l = popCovX Q l j := by
  simp only [popCovX, Matrix.of_apply]
  exact integral_congr_ae (Filter.Eventually.of_forall fun z => mul_comm _ _)

theorem popCovX_transpose {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) : (popCovX Q)ᵀ = popCovX Q := by
  ext j l
  exact popCovX_apply_comm Q l j

/-- `Var(x)` is symmetric. -/
theorem popCovX_symm {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) : (popCovX Q).IsHermitian :=
  isHermitian_of_transpose_eq (popCovX_transpose Q)

/-- `(Σ w)_j = E[(x_j - m_j) (∑_l w_l (x_l - m_l))]`. -/
theorem popCovX_mulVec {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopMoments Q) (w : Fin k → ℝ)
    (j : Fin k) :
    (popCovX Q *ᵥ w) j =
      ∫ z, (z.1 j - popMeanX Q j) * ∑ l, w l * (z.1 l - popMeanX Q l) ∂Q := by
  have e : ∀ z : (Fin k → ℝ) × ℝ, (z.1 j - popMeanX Q j) * ∑ l, w l * (z.1 l - popMeanX Q l) =
      ∑ l, w l * ((z.1 j - popMeanX Q j) * (z.1 l - popMeanX Q l)) := fun z => by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun l _ => by ring
  have hi : ∀ l ∈ (Finset.univ : Finset (Fin k)), Integrable
      (fun z : (Fin k → ℝ) × ℝ => w l * ((z.1 j - popMeanX Q j) * (z.1 l - popMeanX Q l))) Q :=
    fun l _ => (integrable_mul_of_memLp_two (memLp_xc Q h j) (memLp_xc Q h l)).const_mul _
  rw [integral_congr_ae (Filter.Eventually.of_forall e), integral_finsetSum _ hi]
  simp only [Matrix.mulVec, dotProduct]
  refine Finset.sum_congr rfl fun l _ => ?_
  rw [integral_const_mul, mul_comm]
  rfl

/-- **(a)** `wᵀ Var(x) w > 0` for `w ≠ 0`. -/
theorem popCovX_quad_pos {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) (w : Fin k → ℝ)
    (hw : w ≠ 0) : 0 < w ⬝ᵥ popCovX Q *ᵥ w := by
  have hm := h.toPopMoments
  refine lt_of_le_of_ne (popCovX_quad_nonneg Q hm w) fun h0 => hw ?_
  rw [popCovX_quad Q hm w] at h0
  have hsL2 : MemLp (fun z : (Fin k → ℝ) × ℝ => ∑ j, w j * (z.1 j - popMeanX Q j)) 2 Q :=
    memLp_finsetSum _ fun j _ => (memLp_xc Q hm j).const_mul (w j)
  have hae : (fun z : (Fin k → ℝ) × ℝ => (∑ j, w j * (z.1 j - popMeanX Q j)) ^ 2) =ᵐ[Q] 0 :=
    (integral_eq_zero_iff_of_nonneg (fun z => sq_nonneg _) hsL2.integrable_sq).mp h0.symm
  apply Matrix.eq_zero_of_mulVec_eq_zero h.cov_nonsing
  funext j
  rw [popCovX_mulVec Q hm w j, Pi.zero_apply]
  refine integral_eq_zero_of_ae (hae.mono fun z hz => ?_)
  simp only [Pi.zero_apply] at hz ⊢
  rw [(pow_eq_zero_iff two_ne_zero).mp hz, mul_zero]

/-- **(a)** `Var(x) ≻ 0`. -/
theorem popCovX_posDef {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) : (popCovX Q).PosDef :=
  Matrix.PosDef.of_dotProduct_mulVec_pos (popCovX_symm Q) fun w hw => by
    rw [star_trivial]
    exact popCovX_quad_pos Q h w hw

theorem popCovX_quad_eq_zero_iff {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q)
    (w : Fin k → ℝ) : w ⬝ᵥ popCovX Q *ᵥ w = 0 ↔ w = 0 := by
  constructor
  · intro h0
    by_contra hw
    exact (popCovX_quad_pos Q h w hw).ne' h0
  · rintro rfl
    simp

/-- **(a)** `λ_min(Var(x)) > 0`. -/
theorem lambdaMin_popCovX_pos {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) (hk : 0 < k) :
    0 < lambdaMin (popCovX Q) := by
  have : Nonempty (Fin k) := ⟨⟨0, hk⟩⟩
  exact lambdaMin_pos_of_posDef (popCovX_posDef Q h)

theorem popCovX_diag_pos {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) (j : Fin k) :
    0 < popCovX Q j j :=
  (popCovX_posDef Q h).diag_pos

/-- The population correlation matrix `R = Corr(x)`. -/
def popCorrX {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) : Matrix (Fin k) (Fin k) ℝ :=
  Matrix.of fun j l => popCovX Q j l / Real.sqrt (popCovX Q j j * popCovX Q l l)

theorem popCorrX_transpose {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) : (popCorrX Q)ᵀ = popCorrX Q := by
  ext j l
  simp only [popCorrX, Matrix.transpose_apply, Matrix.of_apply]
  rw [popCovX_apply_comm Q l j, mul_comm (popCovX Q l l)]

/-- `wᵀ R w = uᵀ Σ u` with `u_j = w_j / √Σ_jj`. -/
theorem popCorrX_quad {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) (w : Fin k → ℝ) :
    w ⬝ᵥ popCorrX Q *ᵥ w =
      (fun j => w j / Real.sqrt (popCovX Q j j)) ⬝ᵥ popCovX Q *ᵥ (fun j => w j / Real.sqrt (popCovX Q j j)) := by
  simp only [dotProduct, Matrix.mulVec, popCorrX, Matrix.of_apply]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [Finset.mul_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun l _ => ?_
  rw [Real.sqrt_mul (popCovX_diag_pos Q h j).le]
  have hj : Real.sqrt (popCovX Q j j) ≠ 0 := (Real.sqrt_pos.mpr (popCovX_diag_pos Q h j)).ne'
  have hl : Real.sqrt (popCovX Q l l) ≠ 0 := (Real.sqrt_pos.mpr (popCovX_diag_pos Q h l)).ne'
  field_simp

/-- **(a)** `R = Corr(x) ≻ 0`. -/
theorem popCorrX_posDef {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) : (popCorrX Q).PosDef :=
  Matrix.PosDef.of_dotProduct_mulVec_pos (isHermitian_of_transpose_eq (popCorrX_transpose Q)) fun w hw => by
    rw [star_trivial, popCorrX_quad Q h w]
    refine popCovX_quad_pos Q h _ fun hu => hw ?_
    funext j
    have := congrFun hu j
    simp only [Pi.zero_apply, div_eq_zero_iff] at this ⊢
    rcases this with h1 | h1
    · exact h1
    · exact absurd h1 (Real.sqrt_pos.mpr (popCovX_diag_pos Q h j)).ne'

/-- **(a)** `λ_min(R) > 0`. -/
theorem lambdaMin_popCorrX_pos {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) (hk : 0 < k) :
    0 < lambdaMin (popCorrX Q) := by
  have : Nonempty (Fin k) := ⟨⟨0, hk⟩⟩
  exact lambdaMin_pos_of_posDef (popCorrX_posDef Q h)

/-- `Z = (1, xᵀ)ᵀ`, indexed by `Option (Fin k)` (`none` is the intercept). -/
def popZ {k : ℕ} (x : Fin k → ℝ) : Option (Fin k) → ℝ := fun o =>
  match o with
  | none => 1
  | some j => x j

/-- `Γ = E ZZᵀ`. -/
def popGamma {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) : Matrix (Option (Fin k)) (Option (Fin k)) ℝ :=
  Matrix.of fun o₁ o₂ => ∫ z, popZ z.1 o₁ * popZ z.1 o₂ ∂Q

theorem memLp_popZ {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopMoments Q) (o : Option (Fin k)) :
    MemLp (fun z : (Fin k → ℝ) × ℝ => popZ z.1 o) 2 Q := by
  cases o with
  | none => exact memLp_const_Q Q h 1
  | some j => exact h.x_memLp j

theorem popGamma_transpose {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) : (popGamma Q)ᵀ = popGamma Q := by
  ext o₁ o₂
  simp only [popGamma, Matrix.transpose_apply, Matrix.of_apply]
  exact integral_congr_ae (Filter.Eventually.of_forall fun z => mul_comm _ _)

theorem popGamma_symm {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) : (popGamma Q).IsHermitian :=
  isHermitian_of_transpose_eq (popGamma_transpose Q)

/-- `vᵀ Γ v = E(v₀ + xᵀ v_x)² = (v₀ + mᵀ v_x)² + v_xᵀ Σ v_x`. -/
theorem popGamma_quad {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopMoments Q)
    (v : Option (Fin k) → ℝ) :
    v ⬝ᵥ popGamma Q *ᵥ v = ∫ z, (v none + ∑ j, z.1 j * v (some j)) ^ 2 ∂Q ∧
      v ⬝ᵥ popGamma Q *ᵥ v = (v none + ∑ j, popMeanX Q j * v (some j)) ^ 2 +
        (fun j => v (some j)) ⬝ᵥ popCovX Q *ᵥ (fun j => v (some j)) := by
  have h1 : v ⬝ᵥ popGamma Q *ᵥ v = ∫ z, (v none + ∑ j, z.1 j * v (some j)) ^ 2 ∂Q := by
    refine (quad_gram Q (fun o z => popZ z.1 o)
      (fun o₁ o₂ => integrable_mul_of_memLp_two (memLp_popZ Q h o₁) (memLp_popZ Q h o₂)) v).trans ?_
    refine integral_congr_ae (Filter.Eventually.of_forall fun z => ?_)
    simp only [Fintype.sum_option, popZ, mul_one]
    congr 2
    exact Finset.sum_congr rfl fun j _ => mul_comm _ _
  refine ⟨h1, ?_⟩
  rw [h1]
  exact integral_affine_sq Q h (v none) (fun j => v (some j))

/-- **(a)** `Γ ≻ 0`. -/
theorem popGamma_quad_pos {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q)
    (v : Option (Fin k) → ℝ) (hv : v ≠ 0) : 0 < v ⬝ᵥ popGamma Q *ᵥ v := by
  rw [(popGamma_quad Q h.toPopMoments v).2]
  by_cases hb : (fun j => v (some j)) = 0
  · have h0 : v none ≠ 0 := by
      intro h0
      apply hv
      funext o
      cases o with
      | none => exact h0
      | some j => exact congrFun hb j
    have hs : ∑ j, popMeanX Q j * v (some j) = 0 :=
      Finset.sum_eq_zero fun j _ => by rw [show v (some j) = 0 from congrFun hb j, mul_zero]
    rw [hs, add_zero, hb]
    simp only [Matrix.mulVec_zero, dotProduct_zero, add_zero]
    exact lt_of_le_of_ne (sq_nonneg _) (Ne.symm (pow_ne_zero 2 h0))
  · have := popCovX_quad_pos Q h _ hb
    nlinarith [sq_nonneg (v none + ∑ j, popMeanX Q j * v (some j))]

theorem popGamma_posDef {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) : (popGamma Q).PosDef :=
  Matrix.PosDef.of_dotProduct_mulVec_pos (popGamma_symm Q) fun v hv => by
    rw [star_trivial]
    exact popGamma_quad_pos Q h v hv

/-- **(a)** `λ_min(Γ) > 0`. -/
theorem lambdaMin_popGamma_pos {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) :
    0 < lambdaMin (popGamma Q) :=
  lambdaMin_pos_of_posDef (popGamma_posDef Q h)

/-! ## (a) The full candidate set: `(α_𝒞, β^𝒞)` is the unique minimiser -/

theorem popCovX_isUnit_det {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) :
    IsUnit (popCovX Q).det :=
  isUnit_iff_ne_zero.mpr h.cov_nonsing

/-- `Σ β^𝒞 = c_{xy}`. -/
theorem popCovX_mulVec_betaC {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) :
    popCovX Q *ᵥ betaC Q = popCovXY Q := by
  unfold betaC
  rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv _ (popCovX_isUnit_det Q h), Matrix.one_mulVec]

theorem popRisk_eq_aux {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) (a : ℝ) (b : Fin k → ℝ) :
    popRisk Q a b = (popVarY Q - popCovXY Q ⬝ᵥ betaC Q) +
      ((a - alphaC Q + ∑ j, popMeanX Q j * (b j - betaC Q j)) ^ 2 +
        (b - betaC Q) ⬝ᵥ popCovX Q *ᵥ (b - betaC Q)) := by
  rw [popRisk_eq Q h.toPopMoments]
  exact complete_sq (popCovX Q) (popCovX_transpose Q) (popCovX_isUnit_det Q h) _ _ _ _ a b

/-- `σ_𝒞² = τ_y² - c_{xy}ᵀ Σ⁻¹ c_{xy}`. -/
theorem sigma2C_eq {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) :
    sigma2C Q = popVarY Q - popCovXY Q ⬝ᵥ betaC Q := by
  unfold sigma2C
  rw [popRisk_eq_aux Q h]
  simp

/-- **Completion of the square (full set).** -/
theorem popRisk_eq_quad {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) (a : ℝ) (b : Fin k → ℝ) :
    popRisk Q a b = sigma2C Q +
      ((a - alphaC Q + ∑ j, popMeanX Q j * (b j - betaC Q j)) ^ 2 +
        (b - betaC Q) ⬝ᵥ popCovX Q *ᵥ (b - betaC Q)) := by
  rw [popRisk_eq_aux Q h, sigma2C_eq Q h]

theorem sigma2C_le_popRisk {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) (a : ℝ)
    (b : Fin k → ℝ) : sigma2C Q ≤ popRisk Q a b := by
  rw [popRisk_eq_quad Q h]
  have := popCovX_quad_nonneg Q h.toPopMoments (b - betaC Q)
  nlinarith [sq_nonneg (a - alphaC Q + ∑ j, popMeanX Q j * (b j - betaC Q j))]

/-- `(α_𝒞, β^𝒞)` is the **unique** minimiser of the risk. -/
theorem popRisk_eq_sigma2C_iff {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) (a : ℝ)
    (b : Fin k → ℝ) : popRisk Q a b = sigma2C Q ↔ a = alphaC Q ∧ b = betaC Q := by
  constructor
  · intro hr
    rw [popRisk_eq_quad Q h] at hr
    have hq := popCovX_quad_nonneg Q h.toPopMoments (b - betaC Q)
    have hsq := sq_nonneg (a - alphaC Q + ∑ j, popMeanX Q j * (b j - betaC Q j))
    have hq0 : (b - betaC Q) ⬝ᵥ popCovX Q *ᵥ (b - betaC Q) = 0 := by linarith
    have hb : b = betaC Q := sub_eq_zero.mp ((popCovX_quad_eq_zero_iff Q h _).mp hq0)
    refine ⟨?_, hb⟩
    have hs0 : (a - alphaC Q + ∑ j, popMeanX Q j * (b j - betaC Q j)) ^ 2 = 0 := by linarith
    have hs1 := (pow_eq_zero_iff two_ne_zero).mp hs0
    simp only [hb, sub_self, mul_zero, Finset.sum_const_zero, add_zero] at hs1
    linarith
  · rintro ⟨rfl, rfl⟩
    rfl

/-- `inf_{a,b} E(y - a - xᵀb)² = σ_𝒞²` (attained at `(α_𝒞, β^𝒞)`). -/
theorem popRiskInf_eq_sigma2C {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) :
    popRiskInf Q = sigma2C Q := by
  apply le_antisymm
  · exact ciInf_le ⟨sigma2C Q, by rintro _ ⟨p, rfl⟩; exact sigma2C_le_popRisk Q h p.1 p.2⟩
      (alphaC Q, betaC Q)
  · exact le_ciInf fun p => sigma2C_le_popRisk Q h p.1 p.2

/-- `(α_𝒞, β^𝒞)` uniquely attains `popRiskInf`. -/
theorem popRisk_eq_popRiskInf_iff {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) (a : ℝ)
    (b : Fin k → ℝ) : popRisk Q a b = popRiskInf Q ↔ a = alphaC Q ∧ b = betaC Q := by
  rw [popRiskInf_eq_sigma2C Q h]
  exact popRisk_eq_sigma2C_iff Q h a b

/-- `σ_𝒞² > 0`. -/
theorem sigma2C_pos {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) : 0 < sigma2C Q := by
  rw [← popRiskInf_eq_sigma2C Q h]
  exact h.sigma2_pos

/-- `σ_𝒞² ≤ τ_y²`. -/
theorem sigma2C_le_popVarY {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) :
    sigma2C Q ≤ popVarY Q := by
  rw [← popRisk_mean_zero Q h.toPopMoments]
  exact sigma2C_le_popRisk Q h _ _

/-- `τ_y² > 0`. -/
theorem popVarY_pos {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) : 0 < popVarY Q :=
  lt_of_lt_of_le (sigma2C_pos Q h) (sigma2C_le_popVarY Q h)

/-! ## (a) Sub-blocks `S ⊆ 𝒞` -/

/-- `Σ_S`. -/
def popCovXS {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (S : Finset (Fin k)) : Matrix S S ℝ :=
  (popCovX Q).submatrix Subtype.val Subtype.val

/-- `c_{Sy}`. -/
def popCovXSy {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (S : Finset (Fin k)) : S → ℝ :=
  fun j => popCovXY Q j.1

/-- `β^S = Σ_S⁻¹ c_{Sy}`. -/
def betaS {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (S : Finset (Fin k)) : S → ℝ :=
  (popCovXS Q S)⁻¹ *ᵥ popCovXSy Q S

/-- `α_S = E y - m_Sᵀ β^S`. -/
def alphaS {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (S : Finset (Fin k)) : ℝ :=
  popMeanY Q - ∑ j : S, popMeanX Q j.1 * betaS Q S j

/-- Zero padding of `b ∈ ℝ^S` to `ℝ^𝒞`. -/
def padS {k : ℕ} (S : Finset (Fin k)) (b : S → ℝ) : Fin k → ℝ :=
  fun j => if h : j ∈ S then b ⟨j, h⟩ else 0

/-- `σ_S² = E(y - α_S - x_Sᵀ β^S)²`. -/
def sigma2S {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (S : Finset (Fin k)) : ℝ :=
  popRisk Q (alphaS Q S) (padS S (betaS Q S))

/-- `ρ_S² = 1 - σ_S² / τ_y²`. -/
def rho2S {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (S : Finset (Fin k)) : ℝ :=
  1 - sigma2S Q S / popVarY Q

theorem sum_padS_mul {k : ℕ} (S : Finset (Fin k)) (b : S → ℝ) (f : Fin k → ℝ) :
    ∑ j, padS S b j * f j = ∑ j : S, b j * f j.1 := by
  have h1 : ∑ j ∈ S, padS S b j * f j = ∑ j, padS S b j * f j :=
    Finset.sum_subset (Finset.subset_univ S) fun j _ hj => by simp [padS, hj]
  rw [← h1, ← Finset.sum_coe_sort S]
  exact Finset.sum_congr rfl fun j _ => by simp [padS, j.2]

theorem sum_mul_padS {k : ℕ} (S : Finset (Fin k)) (b : S → ℝ) (f : Fin k → ℝ) :
    ∑ j, f j * padS S b j = ∑ j : S, f j.1 * b j := by
  calc ∑ j, f j * padS S b j = ∑ j, padS S b j * f j := Finset.sum_congr rfl fun j _ => mul_comm _ _
    _ = ∑ j : S, b j * f j.1 := sum_padS_mul S b f
    _ = ∑ j : S, f j.1 * b j := Finset.sum_congr rfl fun j _ => mul_comm _ _

theorem padS_zero {k : ℕ} (S : Finset (Fin k)) : padS S 0 = 0 := by
  funext j
  by_cases hj : j ∈ S <;> simp [padS, hj]

theorem padS_eq_zero_iff {k : ℕ} (S : Finset (Fin k)) (b : S → ℝ) : padS S b = 0 ↔ b = 0 := by
  constructor
  · intro H
    funext j
    have := congrFun H j.1
    simpa [padS, j.2] using this
  · rintro rfl
    exact padS_zero S

/-- A vector supported in `T` is the padding of its restriction. -/
theorem padS_restrict {k : ℕ} (T : Finset (Fin k)) (f : Fin k → ℝ) (hf : ∀ j, j ∉ T → f j = 0) :
    padS T (fun j : T => f j.1) = f := by
  funext j
  by_cases hj : j ∈ T
  · simp [padS, hj]
  · simp [padS, hj, hf j hj]

theorem popCovXS_quad {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopMoments Q) (S : Finset (Fin k))
    (w : S → ℝ) :
    w ⬝ᵥ popCovXS Q S *ᵥ w = ∫ z, (∑ j : S, w j * (z.1 j.1 - popMeanX Q j.1)) ^ 2 ∂Q :=
  quad_gram Q (fun (j : S) z => z.1 j.1 - popMeanX Q j.1)
    (fun j l => integrable_mul_of_memLp_two (memLp_xc Q h j.1) (memLp_xc Q h l.1)) w

/-- `pad(w)ᵀ Σ pad(w) = wᵀ Σ_S w`. -/
theorem quad_padS {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopMoments Q) (S : Finset (Fin k))
    (w : S → ℝ) : padS S w ⬝ᵥ popCovX Q *ᵥ padS S w = w ⬝ᵥ popCovXS Q S *ᵥ w := by
  rw [popCovX_quad Q h, popCovXS_quad Q h S]
  refine integral_congr_ae (Filter.Eventually.of_forall fun z => ?_)
  simp only
  rw [sum_padS_mul S w (fun j => z.1 j - popMeanX Q j)]

theorem popCovXS_transpose {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (S : Finset (Fin k)) :
    (popCovXS Q S)ᵀ = popCovXS Q S := by
  ext i j
  simp only [popCovXS, Matrix.transpose_apply, Matrix.submatrix_apply]
  exact popCovX_apply_comm Q j.1 i.1

/-- **(a)** `Σ_S ≻ 0`: `wᵀ Σ_S w > 0` for `w ≠ 0`. -/
theorem popCovXS_quad_pos {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) (S : Finset (Fin k))
    (w : S → ℝ) (hw : w ≠ 0) : 0 < w ⬝ᵥ popCovXS Q S *ᵥ w := by
  rw [← quad_padS Q h.toPopMoments S w]
  exact popCovX_quad_pos Q h _ fun H => hw ((padS_eq_zero_iff S w).mp H)

theorem popCovXS_posDef {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) (S : Finset (Fin k)) :
    (popCovXS Q S).PosDef :=
  Matrix.PosDef.of_dotProduct_mulVec_pos (isHermitian_of_transpose_eq (popCovXS_transpose Q S))
    fun w hw => by
      rw [star_trivial]
      exact popCovXS_quad_pos Q h S w hw

theorem popCovXS_isUnit_det {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) (S : Finset (Fin k)) :
    IsUnit (popCovXS Q S).det :=
  isUnit_iff_ne_zero.mpr (popCovXS_posDef Q h S).det_pos.ne'

/-- `popRisk` of a padded coefficient vector in closed form. -/
theorem popRisk_padS {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopMoments Q) (S : Finset (Fin k))
    (a : ℝ) (b : S → ℝ) :
    popRisk Q a (padS S b) = (popMeanY Q - a - ∑ j : S, popMeanX Q j.1 * b j) ^ 2 +
      (popVarY Q - 2 * (b ⬝ᵥ popCovXSy Q S) + b ⬝ᵥ popCovXS Q S *ᵥ b) := by
  have hc : padS S b ⬝ᵥ popCovXY Q = b ⬝ᵥ popCovXSy Q S := sum_padS_mul S b (popCovXY Q)
  rw [popRisk_eq Q h, sum_mul_padS, quad_padS Q h S, hc]

theorem popRisk_padS_aux {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) (S : Finset (Fin k))
    (a : ℝ) (b : S → ℝ) :
    popRisk Q a (padS S b) = (popVarY Q - popCovXSy Q S ⬝ᵥ betaS Q S) +
      ((a - alphaS Q S + ∑ j : S, popMeanX Q j.1 * (b j - betaS Q S j)) ^ 2 +
        (b - betaS Q S) ⬝ᵥ popCovXS Q S *ᵥ (b - betaS Q S)) := by
  rw [popRisk_padS Q h.toPopMoments S]
  exact complete_sq (popCovXS Q S) (popCovXS_transpose Q S) (popCovXS_isUnit_det Q h S) _ _ _
    (fun j : S => popMeanX Q j.1) a b

/-- **(a)** `σ_S² = τ_y² - c_{Sy}ᵀ Σ_S⁻¹ c_{Sy}`. -/
theorem sigma2S_eq {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) (S : Finset (Fin k)) :
    sigma2S Q S = popVarY Q - popCovXSy Q S ⬝ᵥ betaS Q S := by
  unfold sigma2S
  rw [popRisk_padS_aux Q h S]
  simp

/-- **(a) Completion of the square on `S`.** -/
theorem popRisk_eq_quad_S {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) (S : Finset (Fin k))
    (a : ℝ) (b : S → ℝ) :
    popRisk Q a (padS S b) = sigma2S Q S +
      ((a - alphaS Q S + ∑ j : S, popMeanX Q j.1 * (b j - betaS Q S j)) ^ 2 +
        (b - betaS Q S) ⬝ᵥ popCovXS Q S *ᵥ (b - betaS Q S)) := by
  rw [popRisk_padS_aux Q h S, sigma2S_eq Q h S]

theorem sigma2S_le_popRisk {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) (S : Finset (Fin k))
    (a : ℝ) (b : S → ℝ) : sigma2S Q S ≤ popRisk Q a (padS S b) := by
  rw [popRisk_eq_quad_S Q h S]
  have hq : 0 ≤ (b - betaS Q S) ⬝ᵥ popCovXS Q S *ᵥ (b - betaS Q S) := by
    rw [← quad_padS Q h.toPopMoments S]
    exact popCovX_quad_nonneg Q h.toPopMoments _
  nlinarith [sq_nonneg (a - alphaS Q S + ∑ j : S, popMeanX Q j.1 * (b j - betaS Q S j))]

/-- **(a)** `(α_S, β^S)` is the **unique** minimiser over `S`. -/
theorem popRisk_padS_eq_sigma2S_iff {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q)
    (S : Finset (Fin k)) (a : ℝ) (b : S → ℝ) :
    popRisk Q a (padS S b) = sigma2S Q S ↔ a = alphaS Q S ∧ b = betaS Q S := by
  constructor
  · intro hr
    rw [popRisk_eq_quad_S Q h S] at hr
    have hq : 0 ≤ (b - betaS Q S) ⬝ᵥ popCovXS Q S *ᵥ (b - betaS Q S) := by
      rw [← quad_padS Q h.toPopMoments S]
      exact popCovX_quad_nonneg Q h.toPopMoments _
    have hsq := sq_nonneg (a - alphaS Q S + ∑ j : S, popMeanX Q j.1 * (b j - betaS Q S j))
    have hq0 : (b - betaS Q S) ⬝ᵥ popCovXS Q S *ᵥ (b - betaS Q S) = 0 := by linarith
    have hb : b = betaS Q S := by
      by_contra hne
      exact (popCovXS_quad_pos Q h S _ (sub_ne_zero.mpr hne)).ne' hq0
    refine ⟨?_, hb⟩
    have hs0 : (a - alphaS Q S + ∑ j : S, popMeanX Q j.1 * (b j - betaS Q S j)) ^ 2 = 0 := by linarith
    have hs1 := (pow_eq_zero_iff two_ne_zero).mp hs0
    simp only [hb, sub_self, mul_zero, Finset.sum_const_zero, add_zero] at hs1
    linarith
  · rintro ⟨rfl, rfl⟩
    rfl

/-- `σ_S² = inf_{a, b ∈ ℝ^S} E(y - a - x_Sᵀ b)²` (the paper's definition). -/
theorem sigma2S_eq_iInf {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) (S : Finset (Fin k)) :
    sigma2S Q S = ⨅ p : ℝ × (S → ℝ), popRisk Q p.1 (padS S p.2) := by
  apply le_antisymm
  · exact le_ciInf fun p => sigma2S_le_popRisk Q h S p.1 p.2
  · exact ciInf_le ⟨sigma2S Q S, by rintro _ ⟨p, rfl⟩; exact sigma2S_le_popRisk Q h S p.1 p.2⟩
      (alphaS Q S, betaS Q S)

/-- `σ_𝒞² ≤ σ_S²`. -/
theorem sigma2C_le_sigma2S {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) (S : Finset (Fin k)) :
    sigma2C Q ≤ sigma2S Q S :=
  sigma2C_le_popRisk Q h _ _

/-- `σ_S² ≤ τ_y² = σ_∅²`. -/
theorem sigma2S_le_popVarY {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) (S : Finset (Fin k)) :
    sigma2S Q S ≤ popVarY Q := by
  have := sigma2S_le_popRisk Q h S (popMeanY Q) 0
  rwa [padS_zero, popRisk_mean_zero Q h.toPopMoments] at this

/-- **(a)** `σ_S²` decreases as `S` grows. -/
theorem sigma2S_antitone {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) {S T : Finset (Fin k)}
    (hST : S ⊆ T) : sigma2S Q T ≤ sigma2S Q S := by
  have hsupp : ∀ j, j ∉ T → padS S (betaS Q S) j = 0 := fun j hj => by
    have : j ∉ S := fun hS => hj (hST hS)
    simp [padS, this]
  have := sigma2S_le_popRisk Q h T (alphaS Q S) (fun j : T => padS S (betaS Q S) j.1)
  rwa [padS_restrict T _ hsupp] at this

theorem sigma2S_pos {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) (S : Finset (Fin k)) :
    0 < sigma2S Q S :=
  lt_of_lt_of_le (sigma2C_pos Q h) (sigma2C_le_sigma2S Q h S)

theorem one_sub_rho2S {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (S : Finset (Fin k)) :
    1 - rho2S Q S = sigma2S Q S / popVarY Q := by
  unfold rho2S
  ring

/-- **(a)** `1 - ρ_S² ≥ 1 - ρ_𝒞² = σ_𝒞²/τ_y² > 0`. -/
theorem one_sub_rho2S_pos {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) (S : Finset (Fin k)) :
    0 < 1 - rho2S Q S := by
  rw [one_sub_rho2S]
  exact div_pos (sigma2S_pos Q h S) (popVarY_pos Q h)

theorem one_sub_rho2S_ge {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) (S : Finset (Fin k)) :
    sigma2C Q / popVarY Q ≤ 1 - rho2S Q S := by
  rw [one_sub_rho2S]
  exact div_le_div_of_nonneg_right (sigma2C_le_sigma2S Q h S) (popVarY_pos Q h).le

/-! ## (b) Normal equations -/

theorem mem_S0C {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (j : Fin k) : j ∈ S0C Q ↔ betaC Q j ≠ 0 := by
  unfold S0C
  simp

/-- `ε_𝒞 = (y - E y) - ∑_l β_l (x_l - m_l)`. -/
theorem epsC_eq {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (z : (Fin k → ℝ) × ℝ) :
    epsC Q z = (z.2 - popMeanY Q) - ∑ l, betaC Q l * (z.1 l - popMeanX Q l) := by
  have : ∑ l, betaC Q l * (z.1 l - popMeanX Q l) = ∑ l, z.1 l * betaC Q l - ∑ l, popMeanX Q l * betaC Q l := by
    rw [← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun l _ => by ring
  rw [this]
  unfold epsC alphaC
  ring

theorem epsC_eq_lin {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) :
    epsC Q = fun z => 1 * z.2 - alphaC Q - ∑ j, z.1 j * betaC Q j := by
  funext z
  unfold epsC
  ring

theorem memLp_epsC {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopMoments Q) : MemLp (epsC Q) 2 Q := by
  rw [epsC_eq_lin]
  exact memLp_lin Q h 1 _ _

theorem integrable_epsC {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopMoments Q) :
    Integrable (epsC Q) Q := by
  have := h.prob
  exact (memLp_epsC Q h).integrable one_le_two

/-- **(b)** `E ε_𝒞 = 0`. -/
theorem integral_epsC_eq_zero {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopMoments Q) :
    ∫ z, epsC Q z ∂Q = 0 := by
  rw [epsC_eq_lin, integral_lin Q h 1]
  unfold alphaC
  ring

/-- **(b)** `E(x_j ε_𝒞) = 0`. -/
theorem integral_x_mul_epsC_eq_zero {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) (j : Fin k) :
    ∫ z, z.1 j * epsC Q z ∂Q = 0 := by
  have hm := h.toPopMoments
  have e : ∀ z : (Fin k → ℝ) × ℝ, z.1 j * epsC Q z =
      ((z.1 j - popMeanX Q j) * (z.2 - popMeanY Q) -
        ∑ l, betaC Q l * ((z.1 j - popMeanX Q j) * (z.1 l - popMeanX Q l))) +
        popMeanX Q j * epsC Q z := by
    intro z
    have h1 : ∑ l, betaC Q l * ((z.1 j - popMeanX Q j) * (z.1 l - popMeanX Q l)) =
        (z.1 j - popMeanX Q j) * ∑ l, betaC Q l * (z.1 l - popMeanX Q l) := by
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl fun l _ => by ring
    rw [h1, epsC_eq Q z]
    ring
  have i1 : Integrable (fun z : (Fin k → ℝ) × ℝ => (z.1 j - popMeanX Q j) * (z.2 - popMeanY Q)) Q :=
    integrable_mul_of_memLp_two (memLp_xc Q hm j) (memLp_yc Q hm)
  have i2' : ∀ l ∈ (Finset.univ : Finset (Fin k)), Integrable (fun z : (Fin k → ℝ) × ℝ =>
      betaC Q l * ((z.1 j - popMeanX Q j) * (z.1 l - popMeanX Q l))) Q :=
    fun l _ => (integrable_mul_of_memLp_two (memLp_xc Q hm j) (memLp_xc Q hm l)).const_mul _
  have i2 : Integrable (fun z : (Fin k → ℝ) × ℝ =>
      ∑ l, betaC Q l * ((z.1 j - popMeanX Q j) * (z.1 l - popMeanX Q l))) Q :=
    integrable_finsetSum _ i2'
  have i12 : Integrable (fun z : (Fin k → ℝ) × ℝ => (z.1 j - popMeanX Q j) * (z.2 - popMeanY Q) -
      ∑ l, betaC Q l * ((z.1 j - popMeanX Q j) * (z.1 l - popMeanX Q l))) Q := i1.sub i2
  have i3 : Integrable (fun z : (Fin k → ℝ) × ℝ => popMeanX Q j * epsC Q z) Q :=
    (integrable_epsC Q hm).const_mul _
  rw [integral_congr_ae (Filter.Eventually.of_forall e), integral_add i12 i3, integral_sub i1 i2,
    integral_const_mul, integral_epsC_eq_zero Q hm, mul_zero, add_zero, integral_finsetSum _ i2']
  have hj := congrFun (popCovX_mulVec_betaC Q h) j
  simp only [Matrix.mulVec, dotProduct] at hj
  have hsum : ∑ l, ∫ z, betaC Q l * ((z.1 j - popMeanX Q j) * (z.1 l - popMeanX Q l)) ∂Q =
      popCovXY Q j := by
    rw [← hj]
    exact Finset.sum_congr rfl fun l _ => by rw [integral_const_mul, mul_comm]; rfl
  rw [hsum]
  exact sub_self _

/-- **(b)** `E ε_𝒞² = σ_𝒞²`. -/
theorem integral_epsC_sq_eq_sigma2C {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) :
    ∫ z, (epsC Q z) ^ 2 ∂Q = sigma2C Q := by
  unfold sigma2C popRisk
  refine integral_congr_ae (Filter.Eventually.of_forall fun z => ?_)
  simp only [epsC]
  ring

/-! ## (c), (d) Inclusion and risk gap -/

/-- **(c)** If `S ⊇ S₀^𝒞`, then `(α_S, β^S) = (α_𝒞, β^𝒞_S)` and `σ_S² = σ_𝒞²`. -/
theorem lemma_M0_c {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) (S : Finset (Fin k))
    (hS : S0C Q ⊆ S) :
    alphaS Q S = alphaC Q ∧ (∀ j : S, betaS Q S j = betaC Q j.1) ∧ sigma2S Q S = sigma2C Q ∧
      rho2S Q S = 1 - sigma2C Q / popVarY Q := by
  have hsupp : ∀ j, j ∉ S → betaC Q j = 0 := fun j hj => by
    by_contra hne
    exact hj (hS ((mem_S0C Q j).mpr hne))
  have hpad : padS S (fun j : S => betaC Q j.1) = betaC Q := padS_restrict S _ hsupp
  have hle : sigma2S Q S ≤ sigma2C Q := by
    have := sigma2S_le_popRisk Q h S (alphaC Q) (fun j : S => betaC Q j.1)
    rwa [hpad] at this
  have hσ : sigma2S Q S = sigma2C Q := le_antisymm hle (sigma2C_le_sigma2S Q h S)
  have heq : popRisk Q (alphaC Q) (padS S fun j : S => betaC Q j.1) = sigma2S Q S := by
    rw [hpad, hσ]
    rfl
  obtain ⟨ha, hb⟩ := (popRisk_padS_eq_sigma2S_iff Q h S _ _).mp heq
  refine ⟨ha.symm, fun j => (congrFun hb j).symm, hσ, ?_⟩
  unfold rho2S
  rw [hσ]

/-- **(d) Risk gap.** If `S ⊉ S₀^𝒞`, then `σ_S² > σ_𝒞²`. -/
theorem lemma_M0_d {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) (S : Finset (Fin k))
    (hS : ¬ S0C Q ⊆ S) : sigma2C Q < sigma2S Q S := by
  refine lt_of_le_of_ne (sigma2C_le_sigma2S Q h S) fun heq => hS ?_
  have h1 : popRisk Q (alphaS Q S) (padS S (betaS Q S)) = sigma2C Q := heq.symm
  obtain ⟨-, hb⟩ := (popRisk_eq_sigma2C_iff Q h _ _).mp h1
  intro j hj
  rw [mem_S0C, ← hb] at hj
  by_contra hjS
  exact hj (by simp [padS, hjS])

/-! ## (e) Log score and identifiability -/

theorem log_phi (μ s y : ℝ) (hs : 0 < s) :
    Real.log (phi μ s y) = -(1 / 2) * Real.log (2 * Real.pi * s) - (y - μ) ^ 2 / (2 * s) := by
  have h2 : 0 < 2 * Real.pi * s := by positivity
  rw [phi_eq hs, Real.log_mul (inv_ne_zero (Real.sqrt_pos.mpr h2).ne') (Real.exp_pos _).ne',
    Real.log_inv, Real.log_exp, Real.log_sqrt h2.le]
  ring

theorem logScore_eq {k : ℕ} (a : ℝ) (b : Fin k → ℝ) (s : ℝ) (hs : 0 < s) (z : (Fin k → ℝ) × ℝ) :
    Real.log (phi (a + ∑ j, z.1 j * b j) s z.2) =
      -(1 / 2) * Real.log (2 * Real.pi * s) - (z.2 - a - ∑ j, z.1 j * b j) ^ 2 / (2 * s) := by
  rw [log_phi _ _ _ hs]
  ring

theorem integrable_logScore {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopMoments Q) (a : ℝ)
    (b : Fin k → ℝ) (s : ℝ) (hs : 0 < s) :
    Integrable (fun z : (Fin k → ℝ) × ℝ => Real.log (phi (a + ∑ j, z.1 j * b j) s z.2)) Q := by
  have := h.prob
  have i1 : Integrable (fun z : (Fin k → ℝ) × ℝ => -(1 / 2) * Real.log (2 * Real.pi * s) -
      (z.2 - a - ∑ j, z.1 j * b j) ^ 2 / (2 * s)) Q :=
    (integrable_const _).sub ((integrable_risk Q h a b).div_const _)
  exact i1.congr (Filter.Eventually.of_forall fun z => (logScore_eq a b s hs z).symm)

/-- `L(a, b, s²) = -½ log(2π s²) - E(y - a - xᵀb)²/(2 s²)`. -/
theorem expectedLogScore_eq {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopMoments Q) (a : ℝ)
    (b : Fin k → ℝ) (s : ℝ) (hs : 0 < s) :
    expectedLogScore Q a b s = -(1 / 2) * Real.log (2 * Real.pi * s) - popRisk Q a b / (2 * s) := by
  have := h.prob
  unfold expectedLogScore
  rw [integral_congr_ae (Filter.Eventually.of_forall (logScore_eq a b s hs)),
    integral_sub (integrable_const _) ((integrable_risk Q h a b).div_const _), integral_const,
    integral_div]
  simp only [probReal_univ, one_smul]
  rfl

/-- The profile `s ↦ -½ log(2π s) - σ/(2s)` is maximised at `s = σ`. -/
theorem profile_le (σ s : ℝ) (hσ : 0 < σ) (hs : 0 < s) :
    -(1 / 2) * Real.log (2 * Real.pi * s) - σ / (2 * s) ≤
      -(1 / 2) * Real.log (2 * Real.pi * σ) - σ / (2 * σ) := by
  have h2π : (0 : ℝ) < 2 * Real.pi := by positivity
  rw [Real.log_mul h2π.ne' hs.ne', Real.log_mul h2π.ne' hσ.ne']
  have hu : Real.log (σ / s) ≤ σ / s - 1 := Real.log_le_sub_one_of_pos (div_pos hσ hs)
  rw [Real.log_div hσ.ne' hs.ne'] at hu
  have e1 : σ / (2 * σ) = 1 / 2 := by field_simp
  have e2 : σ / (2 * s) = (σ / s) / 2 := by ring
  rw [e1, e2]
  linarith

theorem profile_lt (σ s : ℝ) (hσ : 0 < σ) (hs : 0 < s) (hne : s ≠ σ) :
    -(1 / 2) * Real.log (2 * Real.pi * s) - σ / (2 * s) <
      -(1 / 2) * Real.log (2 * Real.pi * σ) - σ / (2 * σ) := by
  have h2π : (0 : ℝ) < 2 * Real.pi := by positivity
  rw [Real.log_mul h2π.ne' hs.ne', Real.log_mul h2π.ne' hσ.ne']
  have hne' : σ / s ≠ 1 := fun h1 => hne ((div_eq_one_iff_eq hs.ne').mp h1).symm
  have hu : Real.log (σ / s) < σ / s - 1 := Real.log_lt_sub_one_of_pos (div_pos hσ hs) hne'
  rw [Real.log_div hσ.ne' hs.ne'] at hu
  have e1 : σ / (2 * σ) = 1 / 2 := by field_simp
  have e2 : σ / (2 * s) = (σ / s) / 2 := by ring
  rw [e1, e2]
  linarith

theorem continuous_phi (μ : ℝ) {s : ℝ} (hs : 0 < s) : Continuous fun y => phi μ s y := by
  have : (fun y => phi μ s y) =
      fun y => (Real.sqrt (2 * Real.pi * s))⁻¹ * Real.exp (-(y - μ) ^ 2 / (2 * s)) :=
    funext fun y => phi_eq hs
  rw [this]
  fun_prop

theorem phi_at_mean (μ : ℝ) {s : ℝ} (hs : 0 < s) : phi μ s μ = (Real.sqrt (2 * Real.pi * s))⁻¹ := by
  rw [phi_eq hs]
  simp

/-- Two normal densities that agree everywhere have the same mean and variance. -/
theorem phi_inj {m₁ m₂ s₁ s₂ : ℝ} (h₁ : 0 < s₁) (h₂ : 0 < s₂) (h : ∀ y, phi m₁ s₁ y = phi m₂ s₂ y) :
    m₁ = m₂ ∧ s₁ = s₂ := by
  set A₁ := (Real.sqrt (2 * Real.pi * s₁))⁻¹ with hA₁
  set A₂ := (Real.sqrt (2 * Real.pi * s₂))⁻¹ with hA₂
  have hp₁ : 0 < A₁ := inv_pos.mpr (Real.sqrt_pos.mpr (by positivity))
  have hp₂ : 0 < A₂ := inv_pos.mpr (Real.sqrt_pos.mpr (by positivity))
  have e1 : A₁ = A₂ * Real.exp (-(m₁ - m₂) ^ 2 / (2 * s₂)) := by
    rw [hA₁, ← phi_at_mean m₁ h₁, h m₁, phi_eq h₂]
  have e2 : A₂ = A₁ * Real.exp (-(m₂ - m₁) ^ 2 / (2 * s₁)) := by
    rw [hA₂, ← phi_at_mean m₂ h₂, ← h m₂, phi_eq h₁]
  have hE₁ : Real.exp (-(m₂ - m₁) ^ 2 / (2 * s₁)) ≤ 1 :=
    Real.exp_le_one_iff.mpr (div_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr (sq_nonneg _)) (by positivity))
  have hE₂ : Real.exp (-(m₁ - m₂) ^ 2 / (2 * s₂)) ≤ 1 :=
    Real.exp_le_one_iff.mpr (div_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr (sq_nonneg _)) (by positivity))
  have hle₁ : A₁ ≤ A₂ := by rw [e1]; exact mul_le_of_le_one_right hp₂.le hE₂
  have hle₂ : A₂ ≤ A₁ := by rw [e2]; exact mul_le_of_le_one_right hp₁.le hE₁
  have hA : A₁ = A₂ := le_antisymm hle₁ hle₂
  have hexp : Real.exp (-(m₁ - m₂) ^ 2 / (2 * s₂)) = 1 := by
    have h3 : A₂ * (Real.exp (-(m₁ - m₂) ^ 2 / (2 * s₂)) - 1) = 0 := by
      rw [mul_sub, mul_one, ← e1, hA, sub_self]
    rcases mul_eq_zero.mp h3 with h4 | h4
    · exact absurd h4 hp₂.ne'
    · linarith
  have hd : -(m₁ - m₂) ^ 2 / (2 * s₂) = 0 := Real.exp_eq_one_iff _ |>.mp hexp
  have hd' : (m₁ - m₂) ^ 2 = 0 := by
    rcases div_eq_zero_iff.mp hd with h5 | h5
    · exact neg_eq_zero.mp h5
    · exact absurd h5 (by positivity)
  refine ⟨sub_eq_zero.mp ((pow_eq_zero_iff two_ne_zero).mp hd'), ?_⟩
  have hsq : Real.sqrt (2 * Real.pi * s₁) = Real.sqrt (2 * Real.pi * s₂) := inv_inj.mp hA
  have h6 : 2 * Real.pi * s₁ = 2 * Real.pi * s₂ :=
    (Real.sqrt_inj (by positivity) (by positivity)).mp hsq
  have h2π : (2 * Real.pi) ≠ 0 := by positivity
  exact mul_left_cancel₀ h2π h6

/-- **(e) Identifiability.** The Gaussian linear law over `P_x = Q.map Prod.fst` determines its parameters. -/
theorem law_ident {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) (a₁ : ℝ) (b₁ : Fin k → ℝ)
    (s₁ a₂ : ℝ) (b₂ : Fin k → ℝ) (s₂ : ℝ) (h₁ : 0 < s₁) (h₂ : 0 < s₂)
    (hlaw : gaussLinearLaw (Q.map Prod.fst) a₁ b₁ s₁ = gaussLinearLaw (Q.map Prod.fst) a₂ b₂ s₂) :
    a₁ = a₂ ∧ b₁ = b₂ ∧ s₁ = s₂ := by
  have hm := h.toPopMoments
  have := hm.prob
  have hPx : IsProbabilityMeasure (Q.map Prod.fst) := inferInstance
  have hc₁ : Measurable fun x : Fin k → ℝ => a₁ + ∑ j, x j * b₁ j := by fun_prop
  have hc₂ : Measurable fun x : Fin k → ℝ => a₂ + ∑ j, x j * b₂ j := by fun_prop
  have hf₁ : AEMeasurable (fun z : (Fin k → ℝ) × ℝ =>
      ENNReal.ofReal (phi (a₁ + ∑ j, z.1 j * b₁ j) s₁ z.2)) ((Q.map Prod.fst).prod volume) :=
    (measurable_phi_comp hc₁ s₁).ennreal_ofReal.aemeasurable
  have hf₂ : AEMeasurable (fun z : (Fin k → ℝ) × ℝ =>
      ENNReal.ofReal (phi (a₂ + ∑ j, z.1 j * b₂ j) s₂ z.2)) ((Q.map Prod.fst).prod volume) :=
    (measurable_phi_comp hc₂ s₂).ennreal_ofReal.aemeasurable
  have hae := (withDensity_eq_iff_of_sigmaFinite hf₁ hf₂).mp hlaw
  have hae2 := Measure.ae_ae_of_ae_prod hae
  have key : ∀ᵐ x ∂(Q.map Prod.fst),
      a₁ + ∑ j, x j * b₁ j = a₂ + ∑ j, x j * b₂ j ∧ s₁ = s₂ := by
    filter_upwards [hae2] with x hx
    have hfun : (fun y => phi (a₁ + ∑ j, x j * b₁ j) s₁ y) = fun y => phi (a₂ + ∑ j, x j * b₂ j) s₂ y := by
      refine (Continuous.ae_eq_iff_eq volume (continuous_phi _ h₁) (continuous_phi _ h₂)).mp ?_
      filter_upwards [hx] with y hy
      exact (ENNReal.ofReal_eq_ofReal_iff (phi_nonneg _ _ _) (phi_nonneg _ _ _)).mp hy
    exact phi_inj h₁ h₂ (congrFun hfun)
  have : (ae (Q.map Prod.fst)).NeBot := ae_neBot.mpr (IsProbabilityMeasure.ne_zero _)
  obtain ⟨x0, -, hs⟩ := key.exists
  have hQ : ∀ᵐ z ∂Q, a₁ + ∑ j, z.1 j * b₁ j = a₂ + ∑ j, z.1 j * b₂ j :=
    ae_of_ae_map measurable_fst.aemeasurable (key.mono fun x hx => hx.1)
  have hint : ∫ z, ((a₁ - a₂) + ∑ j, z.1 j * (b₁ - b₂) j) ^ 2 ∂Q = 0 := by
    refine integral_eq_zero_of_ae (hQ.mono fun z hz => ?_)
    have : (a₁ - a₂) + ∑ j, z.1 j * (b₁ - b₂) j = 0 := by
      simp only [Pi.sub_apply, mul_sub, Finset.sum_sub_distrib]
      linarith
    simp only [Pi.zero_apply]
    rw [this]
    ring
  rw [integral_affine_sq Q hm] at hint
  have hq := popCovX_quad_nonneg Q hm (b₁ - b₂)
  have hsq := sq_nonneg ((a₁ - a₂) + ∑ j, popMeanX Q j * (b₁ - b₂) j)
  have hq0 : (b₁ - b₂) ⬝ᵥ popCovX Q *ᵥ (b₁ - b₂) = 0 := by linarith
  have hb : b₁ = b₂ := sub_eq_zero.mp ((popCovX_quad_eq_zero_iff Q h _).mp hq0)
  have hs0 : ((a₁ - a₂) + ∑ j, popMeanX Q j * (b₁ - b₂) j) ^ 2 = 0 := by linarith
  have hs1 := (pow_eq_zero_iff two_ne_zero).mp hs0
  simp only [hb, sub_self, Pi.zero_apply, mul_zero, Finset.sum_const_zero, add_zero] at hs1
  exact ⟨sub_eq_zero.mp hs1, hb, hs⟩

/-- **Lemma `A3:M0`(e).** `(α_𝒞, β^𝒞, σ_𝒞²)` is the unique maximiser of the expected Gaussian log score, every
log score is integrable, and the Gaussian linear law is identified. -/
theorem lemma_M0_e {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) :
    IsUniqueLogScoreMax Q (alphaC Q) (betaC Q) (sigma2C Q) := by
  have hm := h.toPopMoments
  have hσ := sigma2C_pos Q h
  have hαβ : popRisk Q (alphaC Q) (betaC Q) = sigma2C Q := rfl
  refine ⟨hσ, fun a b s hs => integrable_logScore Q hm a b s hs, ?_, ?_, ?_⟩
  · intro a b s hs
    rw [expectedLogScore_eq Q hm a b s hs, expectedLogScore_eq Q hm _ _ _ hσ, hαβ]
    have hR := sigma2C_le_popRisk Q h a b
    have hdiv : sigma2C Q / (2 * s) ≤ popRisk Q a b / (2 * s) :=
      div_le_div_of_nonneg_right hR (by positivity)
    have := profile_le (sigma2C Q) s hσ hs
    linarith
  · intro a b s hs heq
    rw [expectedLogScore_eq Q hm a b s hs, expectedLogScore_eq Q hm _ _ _ hσ, hαβ] at heq
    have hR := sigma2C_le_popRisk Q h a b
    have hdiv : sigma2C Q / (2 * s) ≤ popRisk Q a b / (2 * s) :=
      div_le_div_of_nonneg_right hR (by positivity)
    have hss : s = sigma2C Q := by
      by_contra hne
      have := profile_lt (sigma2C Q) s hσ hs hne
      linarith
    rw [hss] at heq
    have h3 : popRisk Q a b / (2 * sigma2C Q) = sigma2C Q / (2 * sigma2C Q) := by linarith
    have hRe : popRisk Q a b = sigma2C Q := (div_left_inj' (by positivity)).mp h3
    obtain ⟨ha, hb⟩ := (popRisk_eq_sigma2C_iff Q h a b).mp hRe
    exact ⟨ha, hb, hss⟩
  · intro a₁ b₁ s₁ a₂ b₂ s₂ h₁ h₂ hlaw
    exact law_ident Q h a₁ b₁ s₁ a₂ b₂ s₂ h₁ h₂ hlaw

/-! ## Wrappers from A8(a) -/

theorem lemma_M0_e_of_A8a (k : ℕ) {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) :
    IsUniqueLogScoreMax Q (alphaC Q) (betaC Q) (sigma2C Q) :=
  lemma_M0_e Q (PopA8.of_A8a k Q P Z hA8a)

theorem lambdaMin_popCovX_pos_of_A8a (k : ℕ) {Ω : Type*} [MeasurableSpace Ω]
    (Q : Measure ((Fin k → ℝ) × ℝ)) (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ)
    (hA8a : FixedCandA8a k Q P Z) : 0 < lambdaMin (popCovX Q) :=
  lambdaMin_popCovX_pos Q (PopA8.of_A8a k Q P Z hA8a) (k_pos_of_A8a k Q P Z hA8a)

theorem lambdaMin_popCorrX_pos_of_A8a (k : ℕ) {Ω : Type*} [MeasurableSpace Ω]
    (Q : Measure ((Fin k → ℝ) × ℝ)) (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ)
    (hA8a : FixedCandA8a k Q P Z) : 0 < lambdaMin (popCorrX Q) :=
  lambdaMin_popCorrX_pos Q (PopA8.of_A8a k Q P Z hA8a) (k_pos_of_A8a k Q P Z hA8a)

theorem lemma_M0_c_of_A8a (k : ℕ) {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) (S : Finset (Fin k))
    (hS : S0C Q ⊆ S) :
    alphaS Q S = alphaC Q ∧ (∀ j : S, betaS Q S j = betaC Q j.1) ∧ sigma2S Q S = sigma2C Q ∧
      rho2S Q S = 1 - sigma2C Q / popVarY Q :=
  lemma_M0_c Q (PopA8.of_A8a k Q P Z hA8a) S hS

theorem lemma_M0_d_of_A8a (k : ℕ) {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) (S : Finset (Fin k))
    (hS : ¬ S0C Q ⊆ S) : sigma2C Q < sigma2S Q S :=
  lemma_M0_d Q (PopA8.of_A8a k Q P Z hA8a) S hS

end SmcBvs.ThmM
