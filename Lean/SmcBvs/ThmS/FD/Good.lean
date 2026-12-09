import SmcBvs.ThmS.FD.Chi
import SmcBvs.Frame.Noise

/-!
# Theorem FD: the good event `H = ℋ_{log n}(q)` and `P_e(Hᶜ) ≤ 3/n`

`A2_thm2.tex` Part C, "The good event": `H` is the noise event `ℋ_x(d̄)` of `A0r:noise` (`Frame/Noise.lean`) at
`x = log n` and `d̄ = q` (the window): (N1) `|‖e_c‖² − N| ≤ 2√(N log n) + 2 log n` and (N2)
`‖P_T e_c‖² ≤ (3A + 5)|T| log n + 3 log n` for every `T` with `1 ≤ |T| ≤ min{q, p}`. No property of the design is
used; `P_e(Hᶜ) ≤ 3 e^{−log n} = 3/n` for `n ≥ 3`, `1 ≤ A`, `1 ≤ p ≤ n^A`.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix

namespace SmcBvs
namespace TS

variable {n p : ℕ}

/-- **The good event** `H = ℋ_{log n}(q)` (`A0r:noise` at `x = log n`, `d̄ = q`). -/
def Good (A : ℝ) (n : ℕ) (X : Fin n → Fin p → ℝ) (q : ℕ) (ε : Fin n → ℝ) : Prop :=
  Frame.NoiseEvent A n X q (Real.log n) ε

theorem measurableSet_good (A : ℝ) (n : ℕ) (X : Fin n → Fin p → ℝ) (q : ℕ) :
    MeasurableSet {ε : Fin n → ℝ | Good A n X q ε} :=
  Frame.measurableSet_noiseEvent A n X q (Real.log n)

/-- **`P_e(Hᶜ) ≤ 3/n`** for `n ≥ 3`, `1 ≤ A`, `1 ≤ p ≤ n^A` (`Frame.noiseEvent_bad_le` at `x = log n`). -/
theorem good_bad_le (hn : 3 ≤ n) {A : ℝ} (hA : 1 ≤ A) (hp : 1 ≤ p) (hpA : (p : ℝ) ≤ (n : ℝ) ^ A)
    (X : Fin n → Fin p → ℝ) (q : ℕ) :
    stdGaussPi n {ε | ¬ Good A n X q ε} ≤ ENNReal.ofReal (3 / n) := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hlog : 0 < Real.log n := lt_of_lt_of_le one_pos (log_ge_one hn)
  have h := Frame.noiseEvent_bad_le hn hA hp hpA X q hlog
  rw [Real.exp_neg, Real.exp_log hn0, ← div_eq_mul_inv] at h
  exact h

end TS
end SmcBvs
