import SmcBvs.Dist.LemmaX.NoiseAux

/-!
# Lemma X §2 helpers for `noise_consequences` (deterministic linear algebra / arithmetic)

* design facts: `Aof (noiseData X β ε) = Aof (DX X)`, centred columns, `col A ⊥ 1`, `μ ∈ col A_S` for `S ⊇ supp β`;
* `projSq` of the centred noise equals `projSq` of the noise (`P_T 1 = 0`);
* the size window: `m_n(t) + s₀ ≤ C_m t` and `min(d_t, K) ≤ m_n(t)` (X.md §0, l.60 and §2 (E3), (E4)).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Matrix

namespace SmcBvs.LX

variable {n p : ℕ}

theorem Aof_noiseData (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) (S : Finset (Fin p)) :
    Aof (noiseData X β ε) S = Aof (DX X) S := rfl

/-- `ssd` of a non-constant vector is positive (`n ≥ 2`). -/
theorem ssd_pos_of_nonconst (hn : 2 ≤ n) {u : Fin n → ℝ} (h : ¬ IsConstVec u) : 0 < ssd u := by
  have hn' : (2 : ℝ) ≤ n := by exact_mod_cast hn
  unfold ssd
  apply Real.sqrt_pos.mpr
  apply div_pos _ (by linarith)
  obtain ⟨i, hi⟩ : ∃ i, u i ≠ smean u := by
    by_contra hcon
    have hcon' : ∀ i, u i = smean u := fun i => by
      by_contra hne; exact hcon ⟨i, hne⟩
    exact h fun i k => (hcon' i).trans (hcon' k).symm
  exact Finset.sum_pos' (fun i _ => sq_nonneg _)
    ⟨i, Finset.mem_univ _, sq_pos_of_ne_zero (sub_ne_zero.mpr hi)⟩

/-- Standardised columns are centred: `∑ᵢ X_{ij} = 0`. -/
theorem sum_Xstd (D : Data n p) (hn : 1 ≤ n) (j : Fin p) : ∑ i, Xstd D i j = 0 := by
  have hn' : (n : ℝ) ≠ 0 := by positivity
  unfold Xstd
  rw [← Finset.sum_div, Finset.sum_sub_distrib]
  unfold xbar smean
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  rw [mul_div_cancel₀ _ hn']
  simp

/-- `P_{A} 1 = 0` for a design with centred columns. -/
theorem colProj_one {κ : Type*} [Fintype κ] (A : Matrix (Fin n) κ ℝ) (hA : ∀ j, ∑ i, A i j = 0) :
    colProj A *ᵥ (fun _ => (1 : ℝ)) = 0 := by
  obtain ⟨θ, hθ⟩ := colProj_mulVec_mem A (fun _ => (1 : ℝ))
  have h1 := colProj_orth A (fun _ => (1 : ℝ)) θ
  rw [hθ, sub_dotProduct] at h1
  have h2 : (fun _ : Fin n => (1 : ℝ)) ⬝ᵥ (A *ᵥ θ) = 0 := by
    simp only [dotProduct, one_mul, Matrix.mulVec]
    rw [Finset.sum_comm]
    refine Finset.sum_eq_zero fun j _ => ?_
    rw [← Finset.sum_mul, hA j, zero_mul]
  rw [h2, zero_sub, neg_eq_zero] at h1
  rw [hθ, dotProduct_self_eq_zero.1 h1]

/-- `P_A (Cε) = P_A ε` for a design with centred columns. -/
theorem colProj_eC {κ : Type*} [Fintype κ] (A : Matrix (Fin n) κ ℝ) (hA : ∀ j, ∑ i, A i j = 0)
    (ε : Fin n → ℝ) : colProj A *ᵥ eC ε = colProj A *ᵥ ε := by
  have h : eC ε = ε - ((∑ k, ε k) / n) • (fun _ => (1 : ℝ)) := by
    funext i; simp [eC]
  rw [h, Matrix.mulVec_sub, Matrix.mulVec_smul, colProj_one A hA, smul_zero, sub_zero]

/-- `Aof (DX X)` has centred columns. -/
theorem Aof_col_sum (hn : 1 ≤ n) (X : Fin n → Fin p → ℝ) (S : Finset (Fin p)) (j : S) :
    ∑ i, Aof (DX X) S i j = 0 := sum_Xstd (DX X) hn j

/-- `1ᵀ μ = 0`: `μ` is centred. -/
theorem muVec_sum (hn : 1 ≤ n) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) :
    ∑ i, muVec (DX X) β i = 0 := by
  have hn' : (n : ℝ) ≠ 0 := by positivity
  unfold muVec
  rw [Finset.sum_comm]
  refine Finset.sum_eq_zero fun j _ => ?_
  rw [← Finset.mul_sum]
  have : ∑ i, (xcol (DX X) j i - xbar (DX X) j) = 0 := by
    rw [Finset.sum_sub_distrib]
    unfold xbar smean
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    rw [mul_div_cancel₀ _ hn']
    simp
  rw [this, mul_zero]

/-- `μ ∈ col A_S` for `S ⊇ supp β` (`μ = A_S (d_j β_j)_{j ∈ S}`; non-constant columns). -/
theorem muVec_mem (hn : 2 ≤ n) {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ}
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) {S : Finset (Fin p)} (hS : suppF β ⊆ S) :
    ∃ θ : S → ℝ, muVec (DX X) β = Aof (DX X) S *ᵥ θ := by
  refine ⟨fun j => dcol (DX X) j * β j, ?_⟩
  funext i
  have hd : ∀ j, dcol (DX X) j ≠ 0 := fun j => (ssd_pos_of_nonconst hn (hnc j)).ne'
  simp only [Matrix.mulVec, dotProduct, Aof, Matrix.of_apply, muVec]
  have h1 : ∀ j : S, Xstd (DX X) i j * (dcol (DX X) j * β j)
      = β j * (xcol (DX X) j i - xbar (DX X) j) := by
    intro j
    unfold Xstd
    field_simp [hd j]
  rw [Finset.sum_congr rfl fun j _ => h1 j]
  rw [Finset.sum_coe_sort S (fun j => β j * (xcol (DX X) j i - xbar (DX X) j))]
  symm
  apply Finset.sum_subset (Finset.subset_univ _)
  intro j _ hj
  have : β j = 0 := by
    by_contra hb
    exact hj (hS (by simp [suppF, hb]))
  rw [this, zero_mul]

end SmcBvs.LX
