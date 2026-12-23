import Mathlib

/-!
# Ridge least squares: the deterministic core of `lem:slab` and `lem:spec`

Everything in this file is for a general real matrix `A : Matrix ι κ ℝ` and a general penalty matrix
`R : Matrix κ κ ℝ` such that `Aᵀ A + R` is positive definite.  The objective is
`ridgeObj A R Y θ = ‖Y - Aθ‖² + θᵀ R θ`; its minimum value is `Yᵀ (1 - A (AᵀA+R)⁻¹ Aᵀ) Y`, attained at
`(AᵀA+R)⁻¹ Aᵀ Y`.  The paper's `Q`, `M` (`lem:slab`, `lem:spec(a)`) and the c-versions of
`W3-DIST/lemmas/X.md` §1 are the cases `R = (c/n)(AᵀA + 1)`.
-/

noncomputable section
open Matrix

namespace SmcBvs

section Ridge

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ] [DecidableEq ι]

omit [DecidableEq κ] [DecidableEq ι] in
lemma dot_mulVec_transpose (B : Matrix ι κ ℝ) (x : κ → ℝ) (y : ι → ℝ) :
    x ⬝ᵥ Bᵀ *ᵥ y = B *ᵥ x ⬝ᵥ y := by
  rw [mulVec_transpose, dotProduct_comm, ← dotProduct_mulVec, dotProduct_comm]

omit [DecidableEq κ] [DecidableEq ι] in
lemma dot_mulVec_eq_transpose (B : Matrix ι κ ℝ) (y : ι → ℝ) (x : κ → ℝ) :
    y ⬝ᵥ B *ᵥ x = x ⬝ᵥ Bᵀ *ᵥ y := by
  rw [dot_mulVec_transpose, dotProduct_comm]

omit [DecidableEq κ] in
lemma dot_mulVec_comm {K : Matrix κ κ ℝ} (hK : Kᵀ = K) (x y : κ → ℝ) :
    x ⬝ᵥ K *ᵥ y = y ⬝ᵥ K *ᵥ x := by
  conv_lhs => rw [← hK]
  rw [dot_mulVec_transpose, dotProduct_comm]

/-- The ridge objective `‖Y - Aθ‖² + θᵀ R θ`. -/
def ridgeObj (A : Matrix ι κ ℝ) (R : Matrix κ κ ℝ) (Y : ι → ℝ) (θ : κ → ℝ) : ℝ :=
  (Y - A *ᵥ θ) ⬝ᵥ (Y - A *ᵥ θ) + θ ⬝ᵥ R *ᵥ θ

/-- The ridge smoother `A (AᵀA + R)⁻¹ Aᵀ`. -/
def ridgeSmoother (A : Matrix ι κ ℝ) (R : Matrix κ κ ℝ) : Matrix ι ι ℝ :=
  A * (Aᵀ * A + R)⁻¹ * Aᵀ

/-- The ridge minimiser `(AᵀA + R)⁻¹ Aᵀ Y`. -/
def ridgeMin (A : Matrix ι κ ℝ) (R : Matrix κ κ ℝ) (Y : ι → ℝ) : κ → ℝ :=
  (Aᵀ * A + R)⁻¹ *ᵥ (Aᵀ *ᵥ Y)

omit [DecidableEq κ] [DecidableEq ι] in
lemma ridgeObj_expand (A : Matrix ι κ ℝ) (R : Matrix κ κ ℝ) (Y : ι → ℝ) (θ : κ → ℝ) :
    ridgeObj A R Y θ = Y ⬝ᵥ Y - 2 * (θ ⬝ᵥ (Aᵀ *ᵥ Y)) + θ ⬝ᵥ (Aᵀ * A + R) *ᵥ θ := by
  unfold ridgeObj
  have h1 : Y ⬝ᵥ A *ᵥ θ = θ ⬝ᵥ Aᵀ *ᵥ Y := by
    rw [dot_mulVec_transpose, dotProduct_comm]
  have h2 : θ ⬝ᵥ (Aᵀ * A) *ᵥ θ = A *ᵥ θ ⬝ᵥ A *ᵥ θ := by
    rw [← mulVec_mulVec, dot_mulVec_transpose]
  rw [add_mulVec, dotProduct_add, h2, sub_dotProduct, dotProduct_sub, dotProduct_sub, h1,
    dotProduct_comm (A *ᵥ θ) Y, h1]
  ring

section Complete

variable {A : Matrix ι κ ℝ} {R : Matrix κ κ ℝ}

omit [Fintype κ] [DecidableEq κ] [DecidableEq ι] in
lemma ridgeK_symm (hK : (Aᵀ * A + R).PosDef) : (Aᵀ * A + R)ᵀ = Aᵀ * A + R :=
  Matrix.isHermitian_iff_isSymm.mp hK.isHermitian

omit [DecidableEq ι] in
lemma ridgeK_mul_inv (hK : (Aᵀ * A + R).PosDef) : (Aᵀ * A + R) * (Aᵀ * A + R)⁻¹ = 1 :=
  Matrix.mul_nonsing_inv _ (Matrix.isUnit_iff_isUnit_det _ |>.mp hK.isUnit)

omit [DecidableEq ι] in
lemma ridgeK_inv_symm (hK : (Aᵀ * A + R).PosDef) : ((Aᵀ * A + R)⁻¹)ᵀ = (Aᵀ * A + R)⁻¹ := by
  rw [Matrix.transpose_nonsing_inv, ridgeK_symm hK]

omit [DecidableEq ι] in
lemma ridgeK_mulVec_min (hK : (Aᵀ * A + R).PosDef) (Y : ι → ℝ) :
    (Aᵀ * A + R) *ᵥ ridgeMin A R Y = Aᵀ *ᵥ Y := by
  unfold ridgeMin
  rw [mulVec_mulVec, ridgeK_mul_inv hK, one_mulVec]

lemma ridgeSmoother_form (Y : ι → ℝ) :
    Y ⬝ᵥ (1 - ridgeSmoother A R) *ᵥ Y = Y ⬝ᵥ Y - ridgeMin A R Y ⬝ᵥ (Aᵀ *ᵥ Y) := by
  have h : Y ⬝ᵥ ridgeSmoother A R *ᵥ Y = ridgeMin A R Y ⬝ᵥ (Aᵀ *ᵥ Y) := by
    unfold ridgeSmoother ridgeMin
    rw [← mulVec_mulVec, ← mulVec_mulVec, dot_mulVec_eq_transpose]
  rw [sub_mulVec, one_mulVec, dotProduct_sub, h]

/-- Completing the square: `‖Y-Aθ‖² + θᵀRθ = Yᵀ(1-S)Y + (θ-m)ᵀ K (θ-m)`. -/
lemma ridgeObj_eq (hK : (Aᵀ * A + R).PosDef) (Y : ι → ℝ) (θ : κ → ℝ) :
    ridgeObj A R Y θ = Y ⬝ᵥ (1 - ridgeSmoother A R) *ᵥ Y
      + (θ - ridgeMin A R Y) ⬝ᵥ (Aᵀ * A + R) *ᵥ (θ - ridgeMin A R Y) := by
  have hKm := ridgeK_mulVec_min hK Y
  have hs := ridgeK_symm hK
  rw [ridgeObj_expand, ridgeSmoother_form, mulVec_sub, dotProduct_sub, sub_dotProduct,
    sub_dotProduct, hKm, dot_mulVec_comm hs (ridgeMin A R Y) θ, hKm]
  ring

lemma ridgeObj_min (hK : (Aᵀ * A + R).PosDef) (Y : ι → ℝ) :
    ridgeObj A R Y (ridgeMin A R Y) = Y ⬝ᵥ (1 - ridgeSmoother A R) *ᵥ Y := by
  rw [ridgeObj_eq hK]; simp

/-- Minimality: `Yᵀ(1-S)Y ≤ ridgeObj θ` for every `θ`. -/
lemma ridgeObj_ge (hK : (Aᵀ * A + R).PosDef) (Y : ι → ℝ) (θ : κ → ℝ) :
    Y ⬝ᵥ (1 - ridgeSmoother A R) *ᵥ Y ≤ ridgeObj A R Y θ := by
  rw [ridgeObj_eq hK Y θ]
  have := hK.posSemidef.dotProduct_mulVec_nonneg (θ - ridgeMin A R Y)
  simp only [star_trivial] at this
  linarith

omit [DecidableEq ι] in
lemma ridgeSmoother_symm (hK : (Aᵀ * A + R).PosDef) : (ridgeSmoother A R)ᵀ = ridgeSmoother A R := by
  unfold ridgeSmoother
  rw [Matrix.transpose_mul, Matrix.transpose_mul, ridgeK_inv_symm hK, transpose_transpose,
    Matrix.mul_assoc]

omit [DecidableEq ι] in
/-- `Yᵀ S Y = (AᵀY)ᵀ K⁻¹ (AᵀY) ≥ 0`. -/
lemma ridgeSmoother_quad_nonneg (hK : (Aᵀ * A + R).PosDef) (Y : ι → ℝ) :
    0 ≤ Y ⬝ᵥ ridgeSmoother A R *ᵥ Y := by
  have h : Y ⬝ᵥ ridgeSmoother A R *ᵥ Y = (Aᵀ *ᵥ Y) ⬝ᵥ (Aᵀ * A + R)⁻¹ *ᵥ (Aᵀ *ᵥ Y) := by
    unfold ridgeSmoother
    rw [← mulVec_mulVec, ← mulVec_mulVec, dot_mulVec_eq_transpose]
    rw [dotProduct_comm]
  rw [h]
  have := hK.inv.posSemidef.dotProduct_mulVec_nonneg (Aᵀ *ᵥ Y)
  simpa using this

end Complete

omit [DecidableEq κ] [DecidableEq ι] in
lemma dot_ASAt (A : Matrix ι κ ℝ) (K : Matrix κ κ ℝ) (Y : ι → ℝ) :
    Y ⬝ᵥ (A * K * Aᵀ) *ᵥ Y = (Aᵀ *ᵥ Y) ⬝ᵥ K *ᵥ (Aᵀ *ᵥ Y) := by
  rw [← mulVec_mulVec, ← mulVec_mulVec, dot_mulVec_eq_transpose, dotProduct_comm]

omit [DecidableEq ι] in
lemma quad_G1 (A : Matrix ι κ ℝ) (θ : κ → ℝ) :
    θ ⬝ᵥ (Aᵀ * A + 1) *ᵥ θ = (A *ᵥ θ) ⬝ᵥ (A *ᵥ θ) + θ ⬝ᵥ θ := by
  rw [add_mulVec, dotProduct_add, ← mulVec_mulVec, dot_mulVec_transpose, one_mulVec]

omit [DecidableEq κ] [DecidableEq ι] in
lemma quad_G (A : Matrix ι κ ℝ) (θ : κ → ℝ) :
    θ ⬝ᵥ (Aᵀ * A) *ᵥ θ = (A *ᵥ θ) ⬝ᵥ (A *ᵥ θ) := by
  rw [← mulVec_mulVec, dot_mulVec_transpose]

omit [DecidableEq κ] in
lemma dot_self_nonneg'' (v : κ → ℝ) : 0 ≤ v ⬝ᵥ v :=
  Finset.sum_nonneg fun _i _ => mul_self_nonneg _

omit [DecidableEq κ] [DecidableEq ι] in
lemma posDef_ridge_of_posDef {A : Matrix ι κ ℝ} {R : Matrix κ κ ℝ} (hR : R.PosDef) :
    (Aᵀ * A + R).PosDef := by
  have h := Matrix.posSemidef_conjTranspose_mul_self A
  rw [Matrix.conjTranspose_eq_transpose_of_trivial] at h
  exact Matrix.PosDef.posSemidef_add h hR

omit [DecidableEq ι] in
/-- The matrix `AᵀA + 1` is positive definite. -/
lemma posDef_G1 (A : Matrix ι κ ℝ) : (Aᵀ * A + 1).PosDef := by
  have h := Matrix.posSemidef_conjTranspose_mul_self A
  rw [Matrix.conjTranspose_eq_transpose_of_trivial] at h
  exact Matrix.PosDef.posSemidef_add h Matrix.PosDef.one

/-! ### Loewner order via quadratic forms -/

omit [DecidableEq ι] in
lemma loewner_of_forms {B C : Matrix ι ι ℝ} (hB : Bᵀ = B) (hC : Cᵀ = C)
    (h : ∀ y, y ⬝ᵥ C *ᵥ y ≤ y ⬝ᵥ B *ᵥ y) : (B - C).PosSemidef := by
  refine Matrix.PosSemidef.of_dotProduct_mulVec_nonneg ?_ ?_
  · exact Matrix.isHermitian_iff_isSymm.mpr (by
      show (B - C)ᵀ = B - C
      rw [transpose_sub, hB, hC])
  · intro y
    simp only [star_trivial, sub_mulVec, dotProduct_sub]
    linarith [h y]

omit [DecidableEq ι] in
lemma forms_of_loewner {B C : Matrix ι ι ℝ} (h : (B - C).PosSemidef) (y : ι → ℝ) :
    y ⬝ᵥ C *ᵥ y ≤ y ⬝ᵥ B *ᵥ y := by
  have := h.dotProduct_mulVec_nonneg y
  simp only [star_trivial, sub_mulVec, dotProduct_sub] at this
  linarith

/-! ### Zero padding along an injection of column index types -/

section Pad

variable {κ₁ κ₂ : Type*} [Fintype κ₁] [Fintype κ₂]

/-- Extend `θ : κ₁ → ℝ` by zero along `e : κ₁ → κ₂`. -/
def padVec (e : κ₁ → κ₂) (θ : κ₁ → ℝ) : κ₂ → ℝ := Function.extend e θ 0

omit [Fintype κ₁] [Fintype κ₂] in
lemma padVec_apply {e : κ₁ → κ₂} (he : Function.Injective e) (θ : κ₁ → ℝ) (j : κ₁) :
    padVec e θ (e j) = θ j := he.extend_apply θ 0 j

omit [Fintype κ₁] [Fintype κ₂] in
lemma padVec_apply_of_notMem {e : κ₁ → κ₂} (θ : κ₁ → ℝ) {j : κ₂} (hj : j ∉ Set.range e) :
    padVec e θ j = 0 := by
  unfold padVec
  rw [Function.extend_apply' _ _ _ (by simpa [Set.mem_range] using hj)]
  rfl

lemma sum_pad {e : κ₁ → κ₂} (he : Function.Injective e) (θ : κ₁ → ℝ) (f : κ₂ → ℝ → ℝ)
    (hf : ∀ j, f j 0 = 0) :
    ∑ j, f j (padVec e θ j) = ∑ j, f (e j) (θ j) := by
  symm
  refine Fintype.sum_of_injective e he _ _ ?_ ?_
  · intro j hj
    rw [padVec_apply_of_notMem θ hj, hf]
  · intro j
    rw [padVec_apply he]

omit [Fintype ι] [DecidableEq ι] in
lemma pad_mulVec {e : κ₁ → κ₂} (he : Function.Injective e) (A₂ : Matrix ι κ₂ ℝ) (θ : κ₁ → ℝ) :
    A₂ *ᵥ padVec e θ = (A₂.submatrix id e) *ᵥ θ := by
  ext i
  simp only [mulVec, dotProduct, submatrix_apply, id]
  exact sum_pad he θ (fun j t => A₂ i j * t) (fun j => by simp)

lemma pad_dot {e : κ₁ → κ₂} (he : Function.Injective e) (θ : κ₁ → ℝ) :
    padVec e θ ⬝ᵥ padVec e θ = θ ⬝ᵥ θ := by
  simp only [dotProduct]
  exact sum_pad he θ (fun _ t => t * t) (fun j => by simp)

end Pad

end Ridge

end SmcBvs
