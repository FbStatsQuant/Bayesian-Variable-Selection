import SmcBvs.Dist.LemmaX.P1

/-!
# Lemma X: `d_t` and the projection norm `projSq`

What is left of the old Theorem 1-only file after the old route was removed (p1b-thm12 DEL-A): `dt` and the
`projSq` facts, which are outside the class-B deletion list (no current user; kept pending a decision).
-/

noncomputable section

namespace SmcBvs.LX

section
open scoped BigOperators ENNReal
open MeasureTheory

/-- `d_t = s₀ + ⌈32 t / log n⌉` (`C′ = 32`). -/
def dt (n s0 : ℕ) (t : ℝ) : ℕ := s0 + ⌈32 * t / Real.log n⌉₊

end

section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Matrix
variable {n p : ℕ}

/-- `‖P_T u‖²` where `P_T` is the orthogonal projection onto `col A`, as `‖u‖² − min_φ ‖u − Aφ‖²`. -/
def projSq {κ : Type*} [Fintype κ] (A : Matrix (Fin n) κ ℝ) (u : Fin n → ℝ) : ℝ :=
  u ⬝ᵥ u - ⨅ φ : κ → ℝ, (u - A *ᵥ φ) ⬝ᵥ (u - A *ᵥ φ)

theorem projSq_eq {κ : Type*} [Fintype κ] (A : Matrix (Fin n) κ ℝ) (u : Fin n → ℝ) :
    projSq A u = u ⬝ᵥ colProj A *ᵥ u := by
  unfold projSq
  have h : (⨅ φ : κ → ℝ, (u - A *ᵥ φ) ⬝ᵥ (u - A *ᵥ φ))
      = (u - colProj A *ᵥ u) ⬝ᵥ (u - colProj A *ᵥ u) := by
    apply le_antisymm
    · obtain ⟨θ, hθ⟩ := colProj_mulVec_mem A u
      calc (⨅ φ : κ → ℝ, (u - A *ᵥ φ) ⬝ᵥ (u - A *ᵥ φ))
          ≤ (u - A *ᵥ θ) ⬝ᵥ (u - A *ᵥ θ) :=
            ciInf_le ⟨0, by rintro _ ⟨φ, rfl⟩; exact dot_self_nonneg' _⟩ θ
        _ = (u - colProj A *ᵥ u) ⬝ᵥ (u - colProj A *ᵥ u) := by rw [← hθ]
    · exact le_ciInf fun φ => colProj_least_squares A u φ
  rw [h]
  have h1 := dot_self_split A u
  have h2 := dot_colProj A u
  linarith

/-- (F2): `P(‖P_A ε‖² ≥ 2 d log 2 + 4x) ≤ e^{−x}` with `d = #columns`. -/
theorem projSq_tail {κ : Type*} [Fintype κ] (A : Matrix (Fin n) κ ℝ) {x : ℝ} (hx : 0 ≤ x) :
    stdGaussPi n {ε | 2 * (Fintype.card κ : ℝ) * Real.log 2 + 4 * x ≤ projSq A ε}
      ≤ ENNReal.ofReal (Real.exp (-x)) := by
  obtain ⟨r, htr, hr⟩ := colProj_trace_eq_rank A
  have hX := chiSqMgf_proj (colProj_isHermitian A) (colProj_idem A) htr
  have hle : ChiSqMgfLe (fun z => z ⬝ᵥ colProj A *ᵥ z) (stdGaussPi n) r :=
    hX.toLe (ae_of_all _ fun z => by rw [dot_colProj]; exact dot_self_nonneg' _)
  have := lem_chi_a hle hr hx
  simpa only [projSq_eq] using this

/-- `projSq` of the centred noise equals `projSq` of the noise (`P_A 1 = 0`). -/
theorem projSq_eC {κ : Type*} [Fintype κ] (A : Matrix (Fin n) κ ℝ) (hA : ∀ j, ∑ i, A i j = 0)
    (ε : Fin n → ℝ) : projSq A (eC ε) = projSq A ε := by
  rw [projSq_eq, projSq_eq, colProj_eC A hA, dotProduct_comm (eC ε), colProj_dot_symm,
    colProj_eC A hA, dotProduct_comm]

end

end SmcBvs.LX
