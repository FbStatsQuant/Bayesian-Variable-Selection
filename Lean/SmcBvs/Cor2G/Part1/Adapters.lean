import SmcBvs.Cor2G.Part1.Tools
import SmcBvs.Cor2G.GenericProb
import SmcBvs.Cor2G.DetFacts

noncomputable section
open scoped BigOperators ENNReal Matrix
open MeasureTheory ProbabilityTheory Finset Matrix

namespace SmcBvs
namespace Cor2G
namespace P1Bridge

/-! ## 1. The hypothesis structures of `Part1/Tools.lean` hold -/

section ToolsHyps

/-- **`LemBHyp` holds** (Lemma B (a)–(c), `GenericProb.lean`). -/
theorem lemBHyp_holds : LemBHyp where
  sq_mgf := by
    intro α _ μ _ X c hX hc _ hmgf
    exact subg_sq_mgf_quarter hX hc hmgf
  sq_tail := by
    intro α _ μ _ X c hX hc h2 hmgf n τ hτ hτ1
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · have hE : ∀ ω : Fin 0 → α, ¬ (τ ≤ |((0 : ℕ) : ℝ)⁻¹ * ∑ i, (X (ω i) ^ 2 - 1)|) := by
        intro ω; simpa using hτ
      calc (Measure.pi fun _ : Fin 0 => μ) {ω | τ ≤ |((0 : ℕ) : ℝ)⁻¹ * ∑ i, (X (ω i) ^ 2 - 1)|}
          ≤ (Measure.pi fun _ : Fin 0 => μ) ∅ := measure_mono fun ω hω => (hE ω hω).elim
        _ = 0 := measure_empty
        _ ≤ _ := zero_le
    · exact subg_sq_mean_tail hX hc h2 hmgf hn hτ hτ1
  mean_tail := by
    intro α _ μ _ X c hX hc _ hmgf n τ hτ
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · have hE : ∀ ω : Fin 0 → α, ¬ (τ ≤ |((0 : ℕ) : ℝ)⁻¹ * ∑ i, X (ω i)|) := by
        intro ω; simpa using hτ
      calc (Measure.pi fun _ : Fin 0 => μ) {ω | τ ≤ |((0 : ℕ) : ℝ)⁻¹ * ∑ i, X (ω i)|}
          ≤ (Measure.pi fun _ : Fin 0 => μ) ∅ := measure_mono fun ω hω => (hE ω hω).elim
        _ = 0 := measure_empty
        _ ≤ _ := zero_le
    · exact subg_mean_tail hX hc hmgf hn hτ

/-- Reindexing a dot product along an equivalence. -/
lemma dot_comp_equiv {ι κ : Type*} [Fintype ι] [Fintype κ] (e : ι ≃ κ) (x y : κ → ℝ) :
    (x ∘ e) ⬝ᵥ (y ∘ e) = x ⬝ᵥ y := by
  show ∑ i, x (e i) * y (e i) = ∑ k, x k * y k
  exact e.sum_comp (fun k => x k * y k)

/-- Reindexing a matrix-vector product along an equivalence. -/
lemma submatrix_mulVec_comp {ι κ : Type*} [Fintype ι] [Fintype κ] (e : ι ≃ κ) (F : Matrix κ κ ℝ)
    (x : κ → ℝ) : (F.submatrix e e) *ᵥ (x ∘ e) = (F *ᵥ x) ∘ e := by
  funext i
  show ∑ j, F (e i) (e j) * x (e j) = ∑ k, F (e i) k * x k
  exact e.sum_comp (fun k => F (e i) k * x k)

/-- Reindexing a quadratic form along `e.symm`. -/
lemma quad_reindex {ι : Type*} [Fintype ι] {d : ℕ} (e : ι ≃ Fin d) (F : Matrix ι ι ℝ) (x : ι → ℝ) :
    x ⬝ᵥ F *ᵥ x = (x ∘ e.symm) ⬝ᵥ (F.submatrix e.symm e.symm) *ᵥ (x ∘ e.symm) := by
  rw [submatrix_mulVec_comp e.symm F x, dot_comp_equiv e.symm]

lemma comp_symm_comp {ι : Type*} {d : ℕ} (e : ι ≃ Fin d) (a : Fin d → ℝ) : (a ∘ e) ∘ e.symm = a := by
  funext i; simp

/-- **`SphereNetHyp` holds** (spherical nets, `GenericProb.lean`). -/
theorem sphereNetHyp_holds : SphereNetHyp where
  quarter := by
    intro ι _ _
    classical
    obtain ⟨e⟩ : Nonempty (ι ≃ Fin (Fintype.card ι)) := ⟨Fintype.equivFin ι⟩
    obtain ⟨N0, hN0u, hN0c, hN0net⟩ :=
      exists_sphere_net (Fintype.card ι) (ρ := 1 / 4) (by norm_num) (by norm_num)
    refine ⟨N0.image (fun a => a ∘ e), ?_, ?_, ?_⟩
    · have h9 : (1 + 2 / (1 / 4 : ℝ)) = 9 := by norm_num
      rw [h9] at hN0c
      have h9' : N0.card ≤ 9 ^ Fintype.card ι := by exact_mod_cast hN0c
      exact le_trans Finset.card_image_le h9'
    · intro a ha
      obtain ⟨a0, ha0, rfl⟩ := Finset.mem_image.mp ha
      rw [dot_comp_equiv e a0 a0]
      exact hN0u a0 ha0
    · intro F hF c hc b
      have hF' : (F.submatrix e.symm e.symm).IsSymm := by
        show (F.submatrix e.symm e.symm)ᵀ = F.submatrix e.symm e.symm
        rw [Matrix.transpose_submatrix, hF]
      have hunit : ∀ a ∈ N0, |a ⬝ᵥ (F.submatrix e.symm e.symm) *ᵥ a| ≤ c := by
        intro a ha
        have h1 := hc (a ∘ e) (Finset.mem_image.mpr ⟨a, ha, rfl⟩)
        rw [quad_reindex e F (a ∘ e), comp_symm_comp e a] at h1
        exact h1
      have hsym := sym_quad_le_of_quarter_net (F.submatrix e.symm e.symm) hF' N0 hN0net hN0u hunit
      rw [quad_reindex e F b, ← dot_comp_equiv e.symm b b]
      rcases eq_or_lt_of_le (gp_dot_self_nonneg (b ∘ e.symm)) with h0 | hpos
      · have hu0 : b ∘ e.symm = 0 := dotProduct_self_eq_zero.mp h0.symm
        rw [hu0]
        simp
      · -- normalise `u = b ∘ e.symm` to the unit vector `v = u / ‖u‖` and use homogeneity
        obtain ⟨u, hu⟩ : ∃ u, u = b ∘ e.symm := ⟨_, rfl⟩
        rw [← hu] at hpos ⊢
        obtain ⟨G, hG⟩ : ∃ G, G = F.submatrix e.symm e.symm := ⟨_, rfl⟩
        rw [← hG] at hsym ⊢
        obtain ⟨r, hr⟩ : ∃ r, r = Real.sqrt (u ⬝ᵥ u) := ⟨_, rfl⟩
        have hr0 : 0 < r := by rw [hr]; exact Real.sqrt_pos.mpr hpos
        have hr2 : r ^ 2 = u ⬝ᵥ u := by rw [hr]; exact Real.sq_sqrt hpos.le
        have hrne : r ≠ 0 := hr0.ne'
        obtain ⟨v, hv⟩ : ∃ v : Fin (Fintype.card ι) → ℝ, v = r⁻¹ • u := ⟨_, rfl⟩
        have hvv : v ⬝ᵥ v = 1 := by
          rw [hv]
          simp only [smul_dotProduct, dotProduct_smul, smul_eq_mul]
          rw [← hr2]
          field_simp
        have huv : u = r • v := by
          rw [hv, smul_smul, mul_inv_cancel₀ hrne, one_smul]
        have hquad : u ⬝ᵥ G *ᵥ u = r ^ 2 * (v ⬝ᵥ G *ᵥ v) := by
          rw [huv, Matrix.mulVec_smul, smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul]
          ring
        have hvq := hsym v hvv
        rw [hquad, abs_mul, abs_of_nonneg (by positivity : (0 : ℝ) ≤ r ^ 2), ← hr2]
        have hr2' : 0 ≤ r ^ 2 := by positivity
        calc r ^ 2 * |v ⬝ᵥ G *ᵥ v| ≤ r ^ 2 * (2 * c) := mul_le_mul_of_nonneg_left hvq hr2'
          _ = 2 * c * r ^ 2 := by ring
  half := by
    intro ι _ _
    classical
    obtain ⟨e⟩ : Nonempty (ι ≃ Fin (Fintype.card ι)) := ⟨Fintype.equivFin ι⟩
    obtain ⟨N0, hN0u, hN0c, hN0net⟩ :=
      exists_sphere_net (Fintype.card ι) (ρ := 1 / 2) (by norm_num) (by norm_num)
    refine ⟨N0.image (fun a => a ∘ e), ?_, ?_, ?_⟩
    · have h5 : (1 + 2 / (1 / 2 : ℝ)) = 5 := by norm_num
      rw [h5] at hN0c
      have h5' : N0.card ≤ 5 ^ Fintype.card ι := by exact_mod_cast hN0c
      exact le_trans Finset.card_image_le h5'
    · intro a ha
      obtain ⟨a0, ha0, rfl⟩ := Finset.mem_image.mp ha
      rw [dot_comp_equiv e a0 a0]
      exact hN0u a0 ha0
    · intro m c hc0 hc
      have hdot : ∀ a : Fin (Fintype.card ι) → ℝ, (a ∘ e) ⬝ᵥ m = a ⬝ᵥ (m ∘ e.symm) := by
        intro a
        rw [← dot_comp_equiv e.symm (a ∘ e) m, comp_symm_comp e a]
      have h := vec_norm_le_of_half_net N0 hN0net (m ∘ e.symm) hc0 (fun a ha => by
        have h1 := hc (a ∘ e) (Finset.mem_image.mpr ⟨a, ha, rfl⟩)
        rw [hdot a] at h1
        exact h1)
      rwa [dot_comp_equiv e.symm m m] at h

/-- **`CorrPosDefHyp` holds** under A9″ (`DetFacts.lean`, `CandidateProjection.corrMat_posDef`). -/
theorem corrPosDefHyp_of_cp {tr : TruthSeq} {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)}
    {P : ∀ n, Measure (Data n (tr.p n))} (h : CandidateProjection tr Q P) : CorrPosDefHyp tr :=
  fun n T => h.corrMat_posDef n T

end ToolsHyps

end P1Bridge
end Cor2G
end SmcBvs
