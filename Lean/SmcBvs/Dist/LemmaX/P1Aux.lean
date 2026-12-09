import SmcBvs.Dist.LemmaX.NoiseAux2
import SmcBvs.Prior.Lemmas

/-!
# Lemma X, helpers for `P1`: scaling `(2b₀ + Q_S)` versus `(2 b₀ s_y² + Q^c_S)`.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory Matrix

namespace SmcBvs.LX

variable {n p : ℕ}

theorem twoB_Qc (D : Data n p) (S : Finset (Fin p)) :
    2 * (b0 * sy D ^ 2) + Qc D S = sy D ^ 2 * (2 * b0 + QS D S) := by
  unfold Qc; ring

/-- `(2b₀ + Q_S)^{−ν} = (s_y²)^ν (2 b₀ s_y² + Q^c_S)^{−ν}`. -/
theorem rpow_scale (hn : 1 ≤ n) (D : Data n p) (hsy : 0 < sy D) (S : Finset (Fin p)) :
    (2 * b0 + QS D S) ^ (-(nuPost n)) =
      (sy D ^ 2) ^ (nuPost n) * (2 * (b0 * sy D ^ 2) + Qc D S) ^ (-(nuPost n)) := by
  have h1 := b0_pos
  have h2 := QS_nonneg hn D S
  have hs2 : 0 < sy D ^ 2 := by positivity
  have h3 : 0 < 2 * b0 + QS D S := by positivity
  rw [twoB_Qc, Real.mul_rpow hs2.le h3.le, Real.rpow_neg hs2.le, ← mul_assoc,
    mul_inv_cancel₀ (by positivity), one_mul]

open Classical in
theorem card_le_pret_of_mem {D : Data n p} {S : Finset (Fin p)} (hS : S ∈ Omega D) :
    S.card ≤ pret D := by
  unfold Omega at hS
  rw [Finset.mem_filter, Finset.mem_powerset] at hS
  exact Finset.card_le_card hS.1

open Classical in
theorem modelPrior_pos_of_mem {D : Data n p} {S : Finset (Fin p)} (hS : S ∈ Omega D) :
    0 < modelPrior D S := by
  have hk := card_le_pret_of_mem hS
  have hk' : S.card ≤ 2 * pret D - 1 := by omega
  unfold modelPrior; rw [varpi_eq]
  exact div_pos (wPrior_pos _ _ hk') (WK_pos _ _)


theorem muVec_eq_theta (hn : 2 ≤ n) {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ}
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) :
    muVec (DX X) β =
      Aof (DX X) (suppF β) *ᵥ (fun j : suppF β => thetaVec (DX X) β j) := by
  funext i
  have hd : ∀ j, dcol (DX X) j ≠ 0 := fun j => (ssd_pos_of_nonconst hn (hnc j)).ne'
  simp only [Matrix.mulVec, dotProduct, Aof, Matrix.of_apply, muVec, thetaVec]
  have h1 : ∀ j : suppF β, Xstd (DX X) i j * (dcol (DX X) j * β j)
      = β j * (xcol (DX X) j i - xbar (DX X) j) := by
    intro j
    unfold Xstd
    field_simp [hd j]
  rw [Finset.sum_congr rfl fun j _ => h1 j]
  rw [Finset.sum_coe_sort (suppF β) (fun j => β j * (xcol (DX X) j i - xbar (DX X) j))]
  symm
  apply Finset.sum_subset (Finset.subset_univ _)
  intro j _ hj
  have : β j = 0 := by
    by_contra hb
    exact hj (by simp [suppF, hb])
  rw [this, zero_mul]

/-- `Q^c_{S₀} ≤ ‖e‖² + ρ′` with `ρ′ ≤ M + M′` ([P1] `lem:den` proof). -/
theorem Qc_le_den (hn : 2 ≤ n) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) {M M' : ℝ}
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j))
    (hmu : ∑ i, muVec (DX X) β i ^ 2 ≤ n * M) (hth : ∑ j, thetaVec (DX X) β j ^ 2 ≤ n * M')
    (ε : Fin n → ℝ) :
    Qc (noiseData X β ε) (suppF β) ≤ (eC ε ⬝ᵥ eC ε) + (M + M') := by
  have hn1 : 1 ≤ n := by omega
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn1
  rw [Qc_eq_Qscore hn1]
  have hmem := muVec_eq_theta hn (X := X) (β := β) hnc
  set θ : suppF β → ℝ := fun j => thetaVec (DX X) β j with hθ
  have hle := Qscore_le_J hn1 (Aof (DX X) (suppF β)) (ycen (noiseData X β ε)) θ
  have hY : ycen (noiseData X β ε) - Aof (DX X) (suppF β) *ᵥ θ = eC ε := by
    rw [← hmem, ycen_noise]
    funext i; simp
  change Qscore n (Aof (DX X) (suppF β)) (ycen (noiseData X β ε)) ≤ _
  refine hle.trans ?_
  rw [hY, quad_G1, ← hmem]
  have h1 : (muVec (DX X) β) ⬝ᵥ (muVec (DX X) β) = ∑ i, muVec (DX X) β i ^ 2 := by
    simp [dotProduct, pow_two]
  have h2 : θ ⬝ᵥ θ ≤ ∑ j, thetaVec (DX X) β j ^ 2 := by
    have : θ ⬝ᵥ θ = ∑ j : suppF β, thetaVec (DX X) β j ^ 2 := by
      simp [dotProduct, pow_two, hθ]
    rw [this, Finset.sum_coe_sort (suppF β) (fun j => thetaVec (DX X) β j ^ 2)]
    exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) (fun j _ _ => sq_nonneg _)
  have h3 : (muVec (DX X) β ⬝ᵥ muVec (DX X) β + θ ⬝ᵥ θ) / n ≤ M + M' := by
    rw [div_le_iff₀ hn']
    nlinarith
  linarith

end SmcBvs.LX
