import SmcBvs.ThmS.FD.GoodDefs

/-!
# Theorem FD: (G3) and (G4) of Lemma C.3 (W1, skeleton)

`THM2.md` Lemma C.3, last two items.
* (G3): `χ²_J = εᵀ(P_{S₀∪J} − P_{S₀})ε` (`chiJ_eq`), a symmetric idempotent of trace `≤ |J|` (`projDiff_*`);
  `chi_upper` with `x_j = j(log p + 1) + log n`, at most `p^j` sets `J` of size `j`, threshold `τ_j = C_A j log n`.
* (G4): `N_S = εᵀ(P_{S∪S₀} − P_S)ε` (`NS_eq`), trace `≤ |S₀ \ S| ≤ s₀`; `S` is determined by `J'(S) = S \ S₀`
  (`≤ (j₀+1)p^{j₀}` choices) and `S ∩ S₀` (`≤ 2^{s₀}` choices); `chi_upper` with
  `x = j₀ log p + s₀ log 2 + log(j₀+1) + log n`, and `2s₀ + 3x ≤ C_* log n`.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix
open SmcBvs.LX (eC)

namespace SmcBvs
namespace TS

variable {n p : ℕ}

/-- **(G3)**: `P_e(G3ᶜ) ≤ 1/n` for `n ≥ 3`, `1 ≤ A`, `1 ≤ p ≤ n^A`. -/
theorem g3_bad_le (hn : 3 ≤ n) {A : ℝ} (hA : 1 ≤ A) (hp : 1 ≤ p) (hpA : (p : ℝ) ≤ (n : ℝ) ^ A)
    (s0 : ℕ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) :
    stdGaussPi n {ε | ¬ G3 s0 A X β ε} ≤ ENNReal.ofReal (1 / n) := by
  sorry

/-- **(G4)**: `P_e(G4ᶜ) ≤ 1/n` for `n ≥ 3`, `1 ≤ A`, `1 ≤ p ≤ n^A`, `|S₀| = s₀`. -/
theorem g4_bad_le (hn : 3 ≤ n) {A : ℝ} (hA : 1 ≤ A) (hp : 1 ≤ p) (hpA : (p : ℝ) ≤ (n : ℝ) ^ A)
    {s0 : ℕ} (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (hS0 : (suppF β).card = s0) :
    stdGaussPi n {ε | ¬ G4 s0 A X β ε} ≤ ENNReal.ofReal (1 / n) := by
  sorry

end TS
end SmcBvs
