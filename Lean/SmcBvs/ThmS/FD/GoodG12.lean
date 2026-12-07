import SmcBvs.ThmS.FD.GoodDefs

/-!
# Theorem FD: (G1) and (G2) of Lemma C.3 (W1, skeleton)

`THM2.md` Lemma C.3, first two items.
* (G1): `tail_N1` (`Dist/LemmaX/NoiseAux.lean`) at `t = log n` gives `|‖e_c‖² − N| ≤ 2√(N log n) + 2 log n` outside
  probability `2/n`, and `2 log n ≤ √(N log n)` once `N ≥ 4 log n`.
* (G2): for `|T| = k`, `‖P_T e_c‖² = εᵀP_Tε` (`sqPT_eq`) with `tr P_T ≤ k` (`colProj_trace_eq_rank`); `chi_upper` with
  `x_k = k(log p + 1) + log n`, at most `p^k` sets `T`, `Σ_k e^{−k}/n ≤ 1/n`; `2k + 3x_k ≤ C_A k log n` (`log p ≤ A log n`,
  `log n ≥ 1`).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix
open SmcBvs.LX (eC)

namespace SmcBvs
namespace TS

variable {n p : ℕ}

/-- **(G1)**: `P_e(G1ᶜ) ≤ 2/n` for `n ≥ 3` and `N ≥ 4 log n`. -/
theorem g1_bad_le (hn : 3 ≤ n) (hN : 4 * Real.log n ≤ (n : ℝ) - 1) :
    stdGaussPi n {ε | ¬ G1 n ε} ≤ ENNReal.ofReal (2 / n) := by
  sorry

/-- **(G2)**: `P_e(G2ᶜ) ≤ 1/n` for `n ≥ 3`, `1 ≤ A`, `1 ≤ p ≤ n^A`. -/
theorem g2_bad_le (hn : 3 ≤ n) {A : ℝ} (hA : 1 ≤ A) (hp : 1 ≤ p) (hpA : (p : ℝ) ≤ (n : ℝ) ^ A)
    (s0 : ℕ) (X : Fin n → Fin p → ℝ) :
    stdGaussPi n {ε | ¬ G2 s0 A X ε} ≤ ENNReal.ofReal (1 / n) := by
  sorry

end TS
end SmcBvs
