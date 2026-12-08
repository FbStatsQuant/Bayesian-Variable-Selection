import SmcBvs.ThmS.FD.GoodG12
import SmcBvs.ThmS.FD.GoodG34

/-!
# Theorem FD: Lemma C.3, `P_e(𝒢_nᶜ) ≤ 5/n` (W1)

`THM2.md` Lemma C.3, assembled from (G1)–(G4) (`GoodG12.lean`, `GoodG34.lean`) by subadditivity of the (outer)
measure; no measurability is needed. The conditions on `n` (`n ≥ 3`, `N ≥ 4 log n`) are among the `n₀` conditions.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix

namespace SmcBvs
namespace TS

variable {n p : ℕ}

/-- **Lemma C.3**: `P_e(𝒢_nᶜ) ≤ 5/n` for `n ≥ 3`, `N ≥ 4 log n`, `1 ≤ A`, `1 ≤ p ≤ n^A`, `|S₀| = s₀`. -/
theorem good_bad_le (hn : 3 ≤ n) (hN : 4 * Real.log n ≤ (n : ℝ) - 1) {A : ℝ} (hA : 1 ≤ A) (hp : 1 ≤ p)
    (hpA : (p : ℝ) ≤ (n : ℝ) ^ A) {s0 : ℕ} (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ)
    (hS0 : (suppF β).card = s0) :
    stdGaussPi n {ε | ¬ Good s0 A X β ε} ≤ ENNReal.ofReal (5 / n) := by
  set a : Set (Fin n → ℝ) := {ε | ¬ G1 n ε} with ha
  set b : Set (Fin n → ℝ) := {ε | ¬ G2 s0 A X ε} with hb
  set c : Set (Fin n → ℝ) := {ε | ¬ G3 s0 A X β ε} with hc
  set d : Set (Fin n → ℝ) := {ε | ¬ G4 s0 A X β ε} with hd
  have hsub : {ε | ¬ Good s0 A X β ε} ⊆ ((a ∪ b) ∪ c) ∪ d := by
    intro ε hε
    by_contra h
    simp only [ha, hb, hc, hd, Set.mem_union, Set.mem_ofPred_eq, not_or, not_not] at h
    exact (show ¬ Good s0 A X β ε from hε) ⟨h.1.1.1, h.1.1.2, h.1.2, h.2⟩
  have hn0 : (0 : ℝ) ≤ 1 / n := by positivity
  have h2 : (0 : ℝ) ≤ 2 / n := by positivity
  calc stdGaussPi n {ε | ¬ Good s0 A X β ε}
      ≤ stdGaussPi n (((a ∪ b) ∪ c) ∪ d) := measure_mono hsub
    _ ≤ ((stdGaussPi n a + stdGaussPi n b) + stdGaussPi n c) + stdGaussPi n d := by
        calc stdGaussPi n (((a ∪ b) ∪ c) ∪ d)
            ≤ stdGaussPi n ((a ∪ b) ∪ c) + stdGaussPi n d := measure_union_le _ _
          _ ≤ (stdGaussPi n (a ∪ b) + stdGaussPi n c) + stdGaussPi n d := by
              gcongr; exact measure_union_le _ _
          _ ≤ ((stdGaussPi n a + stdGaussPi n b) + stdGaussPi n c) + stdGaussPi n d := by
              gcongr; exact measure_union_le _ _
    _ ≤ ((ENNReal.ofReal (2 / n) + ENNReal.ofReal (1 / n)) + ENNReal.ofReal (1 / n)) +
          ENNReal.ofReal (1 / n) :=
        add_le_add (add_le_add (add_le_add (g1_bad_le hn hN) (g2_bad_le hn hA hp hpA s0 X))
          (g3_bad_le hn hA hp hpA s0 X β)) (g4_bad_le hn hA hp hpA X β hS0)
    _ = ENNReal.ofReal (5 / n) := by
        rw [← ENNReal.ofReal_add h2 hn0,
          ← ENNReal.ofReal_add (by positivity : (0 : ℝ) ≤ 2 / n + 1 / n) hn0,
          ← ENNReal.ofReal_add (by positivity : (0 : ℝ) ≤ 2 / n + 1 / n + 1 / n) hn0]
        congr 1
        ring

end TS
end SmcBvs
