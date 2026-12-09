import SmcBvs.Dist.LemmaX.Defs

/-!
# Lemma X: the model space `Ω` with no constant column (`retained = univ`, `|S| ≤ K`, sums over `Ω` by size)

Moved verbatim from `Dist/LemmaX/SizeAux.lean` (SHORT cleanup, import pruning) so that `ThmS/FD/Frame.lean` can
use them without importing `SizeAux` (and through it `Noise`).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory Matrix Finset

namespace SmcBvs.LX

variable {n p : ℕ}

theorem retained_eq_univ_of_nonconst {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} (ε : Fin n → ℝ)
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) :
    retained (noiseData X β ε) = Finset.univ := by
  classical
  unfold retained
  exact Finset.filter_true_of_mem fun j _ => hnc j

theorem pret_eq_of_nonconst {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} (ε : Fin n → ℝ)
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) : pret (noiseData X β ε) = p := by
  unfold pret; rw [retained_eq_univ_of_nonconst ε hnc]; simp

theorem card_le_capK_of_mem {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} (ε : Fin n → ℝ)
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) {S : Finset (Fin p)}
    (hS : S ∈ Omega (noiseData X β ε)) : S.card ≤ capK n p := by
  classical
  have hpret := pret_eq_of_nonconst (β := β) ε hnc
  unfold Omega at hS
  rw [Finset.mem_filter, hpret] at hS
  exact hS.2

/-- Sum over `Ω` of a size-function, no constant column. -/
theorem sum_Omega_filter_card {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} (ε : Fin n → ℝ)
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) (m : ℕ) (f : ℕ → ℝ) :
    ∑ S ∈ (Omega (noiseData X β ε)).filter (fun S => m < S.card), f S.card =
      ∑ k ∈ (range (capK n p + 1)).filter (fun k => m < k), (Nat.choose p k : ℝ) * f k := by
  classical
  have hret := retained_eq_univ_of_nonconst (β := β) ε hnc
  have hpret := pret_eq_of_nonconst (β := β) ε hnc
  have hΩ : Omega (noiseData X β ε) =
      (Finset.univ : Finset (Fin p)).powerset.filter fun S => S.card ≤ capK n p := by
    unfold Omega; rw [hret, hpret]
  rw [hΩ, Finset.filter_filter, Finset.sum_filter]
  have := Finset.sum_powerset_apply_card
    (fun k => if (k ≤ capK n p ∧ m < k) then f k else 0) (x := (Finset.univ : Finset (Fin p)))
  simp only [Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at this
  rw [this, Finset.sum_filter]
  have hK : capK n p ≤ p := min_le_left _ _
  have h1 : ∑ k ∈ range (p + 1), (Nat.choose p k : ℝ) * (if (k ≤ capK n p ∧ m < k) then f k else 0)
      = ∑ k ∈ range (capK n p + 1), (Nat.choose p k : ℝ) * (if (k ≤ capK n p ∧ m < k) then f k else 0) := by
    symm
    refine Finset.sum_subset (fun k hk => ?_) (fun k hk hk' => ?_)
    · simp only [mem_range] at hk ⊢; omega
    · simp only [mem_range] at hk hk'
      have : ¬ (k ≤ capK n p ∧ m < k) := fun h => by omega
      simp [this]
  rw [h1]
  refine Finset.sum_congr rfl fun k hk => ?_
  simp only [mem_range] at hk
  by_cases hm : m < k
  · simp [hm, show k ≤ capK n p by omega]
  · simp [hm]

end SmcBvs.LX
