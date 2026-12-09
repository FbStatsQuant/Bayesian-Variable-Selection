import Mathlib

/-!
# Column subsets and the orthogonal projection onto the column span

* `colSub A S : Matrix ι S ℝ` is the submatrix of the columns of `A` indexed by the finset `S` (the
  columns of `A` indexed by `S`, as a matrix on the subtype `↥S`), so that the Gram matrix `G_S` of
  `Smcbvs.Prior.Slab` is `(colSub A S)ᵀ * colSub A S`.
* `colProj A : Matrix ι ι ℝ` is the orthogonal projection `P_A` onto the column span of `A`
  (`P_A = 0` if `A` has no columns).  It is defined by choice from the existence theorem
  `exists_proj` (proved with Mathlib's `Submodule.starProjection` on `EuclideanSpace`); its
  characterisation is `colProj_mulVec_mem`, `colProj_orth` (+ `colProj_unique`), and everything
  used later (symmetry, idempotence, `P A = A`, least squares, Pythagoras) is derived from them.
-/

set_option linter.unusedSectionVars false

noncomputable section
open Matrix

namespace SmcBvs

variable {ι κ : Type*} [Fintype ι] [Fintype κ]

/-- The columns of `A` indexed by `S`, as a matrix on the subtype `↥S`. -/
def colSub (A : Matrix ι κ ℝ) (S : Finset κ) : Matrix ι S ℝ := A.submatrix id Subtype.val

lemma exists_proj (A : Matrix ι κ ℝ) :
    ∃ P : Matrix ι ι ℝ, (∀ y z, (P *ᵥ y) ⬝ᵥ z = y ⬝ᵥ (P *ᵥ z)) ∧ (∀ y, ∃ θ, P *ᵥ y = A *ᵥ θ) ∧
      (∀ y θ, (y - P *ᵥ y) ⬝ᵥ (A *ᵥ θ) = 0) := by
  classical
  let V : Submodule ℝ (EuclideanSpace ℝ ι) := LinearMap.range (Matrix.toEuclideanLin A)
  let PE : EuclideanSpace ℝ ι →ₗ[ℝ] EuclideanSpace ℝ ι := (V.starProjection).toLinearMap
  have hP : ∀ y : ι → ℝ,
      (Matrix.toEuclideanLin.symm PE *ᵥ y) = (V.starProjection (WithLp.toLp 2 y)).ofLp := by
    intro y
    have h1 : Matrix.toEuclideanLin (Matrix.toEuclideanLin.symm PE) (WithLp.toLp 2 y)
        = PE (WithLp.toLp 2 y) := by
      rw [LinearEquiv.apply_symm_apply]
    rw [Matrix.toLpLin_apply] at h1
    have := congrArg WithLp.ofLp h1
    simpa [PE] using this
  refine ⟨Matrix.toEuclideanLin.symm PE, ?_, ?_, ?_⟩
  · intro y z
    rw [hP, hP]
    have := V.inner_starProjection_left_eq_right (WithLp.toLp 2 y) (WithLp.toLp 2 z)
    rw [EuclideanSpace.inner_eq_star_dotProduct, EuclideanSpace.inner_eq_star_dotProduct] at this
    simpa [dotProduct_comm] using this
  · intro y
    have hm := V.starProjection_apply_mem (WithLp.toLp 2 y)
    obtain ⟨x, hx⟩ := hm
    refine ⟨x.ofLp, ?_⟩
    rw [hP]
    have := congrArg WithLp.ofLp hx
    simpa [Matrix.toLpLin_apply] using this.symm
  · intro y θ
    rw [hP]
    have hw : (Matrix.toEuclideanLin A) (WithLp.toLp 2 θ) ∈ V := LinearMap.mem_range_self _ _
    have := V.starProjection_inner_eq_zero (WithLp.toLp 2 y) _ hw
    rw [EuclideanSpace.inner_eq_star_dotProduct] at this
    simpa [Matrix.toLpLin_apply, dotProduct_comm] using this

/-- `P_A`: the orthogonal projection onto the column span of `A`. -/
def colProj (A : Matrix ι κ ℝ) : Matrix ι ι ℝ := Classical.choose (exists_proj A)

lemma colProj_dot_symm (A : Matrix ι κ ℝ) (y z : ι → ℝ) :
    (colProj A *ᵥ y) ⬝ᵥ z = y ⬝ᵥ (colProj A *ᵥ z) :=
  (Classical.choose_spec (exists_proj A)).1 y z

/-- `P_A Y` lies in the column span of `A`. -/
lemma colProj_mulVec_mem (A : Matrix ι κ ℝ) (y : ι → ℝ) : ∃ θ, colProj A *ᵥ y = A *ᵥ θ :=
  (Classical.choose_spec (exists_proj A)).2.1 y

/-- `Y - P_A Y` is orthogonal to the column span. -/
lemma colProj_orth (A : Matrix ι κ ℝ) (y : ι → ℝ) (θ : κ → ℝ) :
    (y - colProj A *ᵥ y) ⬝ᵥ (A *ᵥ θ) = 0 :=
  (Classical.choose_spec (exists_proj A)).2.2 y θ

lemma dot_self_nonneg' {κ : Type*} [Fintype κ] (v : κ → ℝ) : 0 ≤ v ⬝ᵥ v :=
  Finset.sum_nonneg fun i _ => mul_self_nonneg _

lemma dot_self_eq_zero_iff' {v : ι → ℝ} : v ⬝ᵥ v = 0 ↔ v = 0 := dotProduct_self_eq_zero

/-- Uniqueness: the two properties `colProj_mulVec_mem` and `colProj_orth` fix `P_A`. -/
lemma colProj_unique (A : Matrix ι κ ℝ) (P : Matrix ι ι ℝ) (h1 : ∀ y, ∃ θ, P *ᵥ y = A *ᵥ θ)
    (h2 : ∀ y θ, (y - P *ᵥ y) ⬝ᵥ (A *ᵥ θ) = 0) : P = colProj A := by
  rw [Matrix.ext_iff_mulVec]
  intro y
  obtain ⟨θ₁, h₁⟩ := h1 y
  obtain ⟨θ₂, h₂⟩ := colProj_mulVec_mem A y
  have e1 := h2 y (θ₁ - θ₂)
  have e2 := colProj_orth A y (θ₁ - θ₂)
  have hd : P *ᵥ y - colProj A *ᵥ y = A *ᵥ (θ₁ - θ₂) := by
    rw [h₁, h₂, mulVec_sub]
  have : (P *ᵥ y - colProj A *ᵥ y) ⬝ᵥ (P *ᵥ y - colProj A *ᵥ y) = 0 := by
    have := sub_dotProduct (y - colProj A *ᵥ y) (y - P *ᵥ y) (A *ᵥ (θ₁ - θ₂))
    rw [e1, e2, sub_zero] at this
    have h3 : (y - colProj A *ᵥ y) - (y - P *ᵥ y) = P *ᵥ y - colProj A *ᵥ y := by abel
    rw [h3, hd] at this
    rw [hd]; exact this
  exact sub_eq_zero.mp (dot_self_eq_zero_iff'.mp this)

/-- `P_A (A θ) = A θ`. -/
lemma colProj_mulVec_col (A : Matrix ι κ ℝ) (θ : κ → ℝ) : colProj A *ᵥ (A *ᵥ θ) = A *ᵥ θ := by
  obtain ⟨θ₂, h₂⟩ := colProj_mulVec_mem A (A *ᵥ θ)
  have e := colProj_orth A (A *ᵥ θ) (θ - θ₂)
  have hd : A *ᵥ θ - colProj A *ᵥ (A *ᵥ θ) = A *ᵥ (θ - θ₂) := by
    rw [h₂, mulVec_sub]
  have h0 : (A *ᵥ θ - colProj A *ᵥ (A *ᵥ θ)) ⬝ᵥ (A *ᵥ θ - colProj A *ᵥ (A *ᵥ θ)) = 0 := by
    rw [hd]; rw [hd] at e; exact e
  exact (sub_eq_zero.mp (dot_self_eq_zero_iff'.mp h0)).symm

lemma colProj_mul_self (A : Matrix ι κ ℝ) : colProj A * colProj A = colProj A := by
  rw [Matrix.ext_iff_mulVec]
  intro y
  obtain ⟨θ, hθ⟩ := colProj_mulVec_mem A y
  rw [← mulVec_mulVec, hθ, colProj_mulVec_col]

lemma colProj_mul_A (A : Matrix ι κ ℝ) : colProj A * A = A := by
  rw [Matrix.ext_iff_mulVec]
  intro θ
  rw [← mulVec_mulVec, colProj_mulVec_col]

lemma colProj_symm (A : Matrix ι κ ℝ) : (colProj A)ᵀ = colProj A := by
  classical
  ext i j
  have h := colProj_dot_symm A (Pi.single i 1) (Pi.single j 1)
  simpa [Matrix.mulVec_single_one, Pi.single_apply, dotProduct_single, single_dotProduct] using h

/-- `Yᵀ P_A Y = ‖P_A Y‖²`. -/
lemma dot_colProj (A : Matrix ι κ ℝ) (y : ι → ℝ) :
    y ⬝ᵥ colProj A *ᵥ y = (colProj A *ᵥ y) ⬝ᵥ (colProj A *ᵥ y) := by
  obtain ⟨θ, hθ⟩ := colProj_mulVec_mem A y
  have := colProj_orth A y θ
  rw [← hθ, sub_dotProduct] at this
  exact sub_eq_zero.mp this

/-- `Yᵀ Y = ‖(I - P_A) Y‖² + ‖P_A Y‖²`. -/
lemma dot_self_split (A : Matrix ι κ ℝ) (y : ι → ℝ) :
    y ⬝ᵥ y = (y - colProj A *ᵥ y) ⬝ᵥ (y - colProj A *ᵥ y)
      + (colProj A *ᵥ y) ⬝ᵥ (colProj A *ᵥ y) := by
  have h := dot_colProj A y
  simp only [sub_dotProduct, dotProduct_sub]
  rw [dotProduct_comm (colProj A *ᵥ y) y]
  linarith

/-- Pythagoras: `‖Y - Aθ‖² = ‖Y - P_A Y‖² + ‖P_A Y - Aθ‖²`. -/
lemma dot_sub_col_eq (A : Matrix ι κ ℝ) (y : ι → ℝ) (θ : κ → ℝ) :
    (y - A *ᵥ θ) ⬝ᵥ (y - A *ᵥ θ) = (y - colProj A *ᵥ y) ⬝ᵥ (y - colProj A *ᵥ y)
      + (colProj A *ᵥ y - A *ᵥ θ) ⬝ᵥ (colProj A *ᵥ y - A *ᵥ θ) := by
  obtain ⟨θ₁, hθ₁⟩ := colProj_mulVec_mem A y
  have e1 := colProj_orth A y θ
  have e2 := colProj_orth A y θ₁
  rw [← hθ₁] at e2
  have h : y - A *ᵥ θ = (y - colProj A *ᵥ y) + (colProj A *ᵥ y - A *ᵥ θ) := by abel
  rw [h, add_dotProduct, dotProduct_add, dotProduct_add]
  have c1 : (y - colProj A *ᵥ y) ⬝ᵥ (colProj A *ᵥ y - A *ᵥ θ) = 0 := by
    rw [dotProduct_sub, e2, e1]; ring
  rw [c1, dotProduct_comm (colProj A *ᵥ y - A *ᵥ θ) (y - colProj A *ᵥ y), c1]
  ring

/-- Least squares: `‖Y - P_A Y‖² ≤ ‖Y - Aθ‖²`. -/
lemma colProj_least_squares (A : Matrix ι κ ℝ) (y : ι → ℝ) (θ : κ → ℝ) :
    (y - colProj A *ᵥ y) ⬝ᵥ (y - colProj A *ᵥ y) ≤ (y - A *ᵥ θ) ⬝ᵥ (y - A *ᵥ θ) := by
  rw [dot_sub_col_eq A y θ]
  have := dot_self_nonneg' (colProj A *ᵥ y - A *ᵥ θ)
  linarith

lemma colProj_posSemidef (A : Matrix ι κ ℝ) : (colProj A).PosSemidef := by
  refine PosSemidef.of_dotProduct_mulVec_nonneg ?_ ?_
  · exact Matrix.isHermitian_iff_isSymm.mpr (colProj_symm A)
  · intro y
    simp only [star_trivial]
    rw [dot_colProj]
    exact dot_self_nonneg' _

/-- `P_A` is Hermitian, in the exact form `P.IsHermitian` used by `chiSqMgf_proj` etc.
(`Probability/Gaussian.lean`). -/
lemma colProj_isHermitian (A : Matrix ι κ ℝ) : (colProj A).IsHermitian :=
  Matrix.isHermitian_iff_isSymm.mpr (colProj_symm A)

/-- `P_A` is idempotent, in the exact form `P * P = P` (alias of `colProj_mul_self`). -/
lemma colProj_idem (A : Matrix ι κ ℝ) : colProj A * colProj A = colProj A := colProj_mul_self A

/-- Trace/rank bridge: `tr P_A = dim (column span of A)`, hence an integer `r ≤ #κ`.
Proof: `P_A` is an idempotent endomorphism (`Matrix.toLin'`), so its trace is the `finrank` of its
range (`LinearMap.IsProj.trace`); the range is contained in `range A`, a quotient of `ℝ^κ`.
Source: Neon CP2a statement read, M1; Mathlib `LinearMap.IsProj.trace`. -/
lemma colProj_trace_eq_rank (A : Matrix ι κ ℝ) :
    ∃ r : ℕ, (colProj A).trace = (r : ℝ) ∧ r ≤ Fintype.card κ := by
  classical
  set f : (ι → ℝ) →ₗ[ℝ] (ι → ℝ) := Matrix.toLin' (colProj A) with hf
  have hidem : IsIdempotentElem f := by
    show f * f = f
    rw [Module.End.mul_eq_comp, hf, ← Matrix.toLin'_mul, colProj_mul_self]
  have hproj := (LinearMap.isProj_range_iff_isIdempotentElem f).mpr hidem
  have htr : LinearMap.trace ℝ (ι → ℝ) f = (Module.finrank ℝ (LinearMap.range f) : ℝ) :=
    hproj.trace
  refine ⟨Module.finrank ℝ (LinearMap.range f), ?_, ?_⟩
  · rw [← htr, hf, Matrix.trace_toLin'_eq]
  · have hle : LinearMap.range f ≤ LinearMap.range (Matrix.toLin' A) := by
      rintro _ ⟨y, rfl⟩
      obtain ⟨θ, hθ⟩ := colProj_mulVec_mem A y
      exact ⟨θ, by simpa [hf] using hθ.symm⟩
    calc Module.finrank ℝ (LinearMap.range f)
        ≤ Module.finrank ℝ (LinearMap.range (Matrix.toLin' A)) :=
          Submodule.finrank_mono hle
      _ ≤ Module.finrank ℝ (κ → ℝ) := LinearMap.finrank_range_le _
      _ = Fintype.card κ := by simp

/-- Column-subset form: `tr P_{A_S} = r ≤ |S|`. -/
lemma colProj_colSub_trace (A : Matrix ι κ ℝ) (S : Finset κ) :
    ∃ r : ℕ, (colProj (colSub A S)).trace = (r : ℝ) ∧ r ≤ S.card := by
  obtain ⟨r, h1, h2⟩ := colProj_trace_eq_rank (colSub A S)
  exact ⟨r, h1, by simpa using h2⟩

end SmcBvs
