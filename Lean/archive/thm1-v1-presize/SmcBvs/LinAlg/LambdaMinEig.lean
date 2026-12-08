import SmcBvs.LinAlg.LambdaMin

/-!
# `lambdaMin` is the smallest eigenvalue (guard lemma G-c)

For a real symmetric matrix `C` on a nonempty index type:
* `lambdaMin_eq_min_eigenvalues`: `lambdaMin C = min_i λ_i(C)` (`Matrix.IsHermitian.eigenvalues`);
* `le_lambdaMin_iff`: `g ≤ lambdaMin C ↔ ∀ w, g * (w ⬝ᵥ w) ≤ w ⬝ᵥ C *ᵥ w` (the Rayleigh form used
  by `lem:spec(c)`).
Also the Rayleigh bounds for each eigenvalue (`eigenvalue_le_of_rayleigh`, `le_eigenvalue_of_rayleigh`).
-/

set_option linter.unusedSectionVars false

noncomputable section
open Matrix

namespace SmcBvs

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

lemma dot_self_pos' {v : ι → ℝ} (hv : v ≠ 0) : 0 < v ⬝ᵥ v := by
  rcases (Finset.sum_nonneg fun i _ => mul_self_nonneg (v i) : 0 ≤ v ⬝ᵥ v).lt_or_eq with h | h
  · exact h
  · exact absurd (dotProduct_self_eq_zero.mp h.symm) hv

/-- Each eigenvalue has a nonzero eigenvector. -/
lemma exists_eigenvector {C : Matrix ι ι ℝ} (hC : C.IsHermitian) (i : ι) :
    ∃ v : ι → ℝ, v ≠ 0 ∧ C *ᵥ v = hC.eigenvalues i • v := by
  refine ⟨(hC.eigenvectorBasis i).ofLp, ?_, hC.mulVec_eigenvectorBasis i⟩
  intro h0
  have h1 : ‖hC.eigenvectorBasis i‖ = 1 := (hC.eigenvectorBasis).norm_eq_one i
  have : hC.eigenvectorBasis i = 0 := by
    apply WithLp.ofLp_injective 2
    simpa using h0
  rw [this] at h1
  simp at h1

lemma rayleigh_eigenvalue {C : Matrix ι ι ℝ} (hC : C.IsHermitian) (i : ι) :
    ∃ v : ι → ℝ, v ≠ 0 ∧ v ⬝ᵥ C *ᵥ v = hC.eigenvalues i * (v ⬝ᵥ v) := by
  obtain ⟨v, hv, h⟩ := exists_eigenvector hC i
  exact ⟨v, hv, by rw [h, dotProduct_smul, smul_eq_mul]⟩

/-- If `wᵀCw ≤ b wᵀw` for all `w`, every eigenvalue is `≤ b`. -/
lemma eigenvalue_le_of_rayleigh {C : Matrix ι ι ℝ} (hC : C.IsHermitian) {b : ℝ}
    (h : ∀ w : ι → ℝ, w ⬝ᵥ C *ᵥ w ≤ b * (w ⬝ᵥ w)) (i : ι) : hC.eigenvalues i ≤ b := by
  obtain ⟨v, hv, hr⟩ := rayleigh_eigenvalue hC i
  have := h v
  rw [hr] at this
  exact le_of_mul_le_mul_right this (dot_self_pos' hv)

/-- If `b wᵀw ≤ wᵀCw` for all `w`, every eigenvalue is `≥ b`. -/
lemma le_eigenvalue_of_rayleigh {C : Matrix ι ι ℝ} (hC : C.IsHermitian) {b : ℝ}
    (h : ∀ w : ι → ℝ, b * (w ⬝ᵥ w) ≤ w ⬝ᵥ C *ᵥ w) (i : ι) : b ≤ hC.eigenvalues i := by
  obtain ⟨v, hv, hr⟩ := rayleigh_eigenvalue hC i
  have := h v
  rw [hr] at this
  exact le_of_mul_le_mul_right this (dot_self_pos' hv)

/-- Rayleigh lower bound by the minimal eigenvalue. -/
lemma rayleigh_ge_of_eigenvalues {C : Matrix ι ι ℝ} (hC : C.IsHermitian) {μ : ℝ}
    (hμ : ∀ i, μ ≤ hC.eigenvalues i) (w : ι → ℝ) : μ * (w ⬝ᵥ w) ≤ w ⬝ᵥ C *ᵥ w := by
  have hpsd : (C - μ • (1 : Matrix ι ι ℝ)).PosSemidef := by
    have hd : (Matrix.diagonal (fun i => hC.eigenvalues i - μ)).PosSemidef :=
      Matrix.posSemidef_diagonal_iff.mpr fun i => sub_nonneg.mpr (hμ i)
    have h1 := hd.mul_mul_conjTranspose_same (hC.eigenvectorUnitary : Matrix ι ι ℝ)
    have h2 : (hC.eigenvectorUnitary : Matrix ι ι ℝ) * Matrix.diagonal (fun i => hC.eigenvalues i - μ)
        * (hC.eigenvectorUnitary : Matrix ι ι ℝ)ᴴ = C - μ • (1 : Matrix ι ι ℝ) := by
      have hsp := hC.spectral_theorem
      rw [Unitary.conjStarAlgAut_apply] at hsp
      have hU : (hC.eigenvectorUnitary : Matrix ι ι ℝ) * (hC.eigenvectorUnitary : Matrix ι ι ℝ)ᴴ
          = 1 := by
        have := Unitary.coe_mul_star_self (hC.eigenvectorUnitary)
        rwa [Unitary.coe_star, Matrix.star_eq_conjTranspose] at this
      have hd2 : Matrix.diagonal (fun i => hC.eigenvalues i - μ)
          = Matrix.diagonal (RCLike.ofReal ∘ hC.eigenvalues) - μ • (1 : Matrix ι ι ℝ) := by
        ext i j
        by_cases hij : i = j
        · subst hij; simp
        · simp [hij]
      rw [hd2, Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_smul, Matrix.mul_one, Matrix.smul_mul,
        hU]
      conv_rhs => rw [hsp]
      simp [Matrix.star_eq_conjTranspose, Matrix.conjTranspose_eq_transpose_of_trivial]
    rwa [h2] at h1
  have := hpsd.dotProduct_mulVec_nonneg w
  simp only [star_trivial, sub_mulVec, dotProduct_sub, smul_mulVec, one_mulVec,
    dotProduct_smul, smul_eq_mul] at this
  linarith

/-- **Guard lemma G-c.** `lambdaMin C` is the minimum of the eigenvalues. -/
lemma lambdaMin_eq_min_eigenvalues [Nonempty ι] {C : Matrix ι ι ℝ} (hC : C.IsHermitian) :
    lambdaMin C = Finset.univ.inf' Finset.univ_nonempty hC.eigenvalues := by
  set μ := Finset.univ.inf' Finset.univ_nonempty hC.eigenvalues with hμdef
  have hμ : ∀ i, μ ≤ hC.eigenvalues i := fun i => Finset.inf'_le _ (Finset.mem_univ i)
  obtain ⟨i0, -, hi0⟩ := Finset.exists_mem_eq_inf' Finset.univ_nonempty hC.eigenvalues
  have hray := rayleigh_ge_of_eigenvalues hC hμ
  have hlow : ∀ w : {w : ι → ℝ // w ≠ 0}, μ ≤ (w.1 ⬝ᵥ C *ᵥ w.1) / (w.1 ⬝ᵥ w.1) := by
    intro w
    rw [le_div_iff₀ (dot_self_pos' w.2)]
    exact hray w.1
  obtain ⟨v, hv, hr⟩ := rayleigh_eigenvalue hC i0
  have : Nonempty {w : ι → ℝ // w ≠ 0} := ⟨⟨v, hv⟩⟩
  apply le_antisymm
  · have hb : BddBelow (Set.range fun w : {w : ι → ℝ // w ≠ 0} =>
        (w.1 ⬝ᵥ C *ᵥ w.1) / (w.1 ⬝ᵥ w.1)) := ⟨μ, by rintro _ ⟨w, rfl⟩; exact hlow w⟩
    refine (ciInf_le hb ⟨v, hv⟩).trans ?_
    show (v ⬝ᵥ C *ᵥ v) / (v ⬝ᵥ v) ≤ μ
    rw [hr, mul_div_assoc, div_self (dot_self_pos' hv).ne', mul_one]
    exact hi0.symm.le
  · exact le_ciInf hlow

/-- Rayleigh characterisation of `g ≤ λ_min`. -/
lemma le_lambdaMin_iff [Nonempty ι] {C : Matrix ι ι ℝ} (hC : C.IsHermitian) (g : ℝ) :
    g ≤ lambdaMin C ↔ ∀ w : ι → ℝ, g * (w ⬝ᵥ w) ≤ w ⬝ᵥ C *ᵥ w := by
  rw [lambdaMin_eq_min_eigenvalues hC]
  constructor
  · intro h w
    exact (rayleigh_ge_of_eigenvalues hC (fun i => h.trans (Finset.inf'_le _ (Finset.mem_univ i)))) w
  · intro h
    rw [Finset.le_inf'_iff]
    intro i _
    exact le_eigenvalue_of_rayleigh hC h i

end SmcBvs
