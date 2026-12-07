import SmcBvs.ThmS.FD.Super

/-!
# Theorem FD: Lemma C.6(b) (expectation of the superset sums) (W1, skeleton)

`THM2.md` Lemma C.6(b): `q_n ≤ min{½, c_q r_n}` and `E_e Υ_n^{>j₁} ≤ 2 K_{s₀,j₁} q_n^{j₁+1}`.
Route: the weights are deterministic; `χ²_J = εᵀ(P_{S₀∪J} − P_{S₀})ε` (`chiJ_eq`) with a symmetric idempotent of trace
`≤ |J|` (`projDiff_*`), so `chi_trunc` (C.1(b), `d = j`, `τ = τ_j ≥ j`) gives each term expectation at most its
weight times `(eC_A log n)^{j/2}`; `LX`-free counting by `lem_prior_e` (`C(p−s₀,j) w(s₀+j)/w(s₀) ≤ 2(j+1)^{s₀}2^{−j}`;
no `J` of size `j` if `s₀ + j > p`); then `Σ_{j>j₁} 2(j+1)^{s₀} q_n^j ≤ 2 q_n^{j₁+1} K_{s₀,j₁}` (`q_n ≤ ½`).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix

namespace SmcBvs
namespace TS

variable {n p : ℕ} {s0 : ℕ} {A M φ0 g0 c : ℝ} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ}

/-- `K_{s₀,j₁} = Σ_{i≥0} (j₁+2+i)^{s₀} 2^{−i}`. -/
def KS (s0 j1 : ℕ) : ℝ := ∑' i : ℕ, (((j1 + 2 + i : ℕ) : ℝ)) ^ s0 * (2 : ℝ)⁻¹ ^ i

theorem KS_summable (s0 j1 : ℕ) :
    Summable fun i : ℕ => (((j1 + 2 + i : ℕ) : ℝ)) ^ s0 * (2 : ℝ)⁻¹ ^ i := by
  sorry

theorem KS_nonneg (s0 j1 : ℕ) : 0 ≤ KS s0 j1 := by
  sorry

/-- **Lemma C.6(b)**, first part: `q_n ≤ c_q r_n` (with `q_n ≤ ½` = `NCond.q`). -/
theorem qN_le_rN (hA : 1 ≤ A) (hg0 : 0 < g0) (h : NCond s0 A M φ0 g0 c n) :
    qN s0 A g0 n ≤ cqF A g0 * rN n := by
  sorry

/-- **Lemma C.6(b)**, second part: `E_e Υ_n^{>j₁} ≤ 2 K_{s₀,j₁} q_n^{j₁+1}`. -/
theorem ups_expect (h : FDHyp s0 A M φ0 g0 c n p X β) (j1 : ℕ) :
    ∫⁻ ε, ENNReal.ofReal (ups s0 A g0 X β ε j1) ∂(stdGaussPi n) ≤
      ENNReal.ofReal (2 * KS s0 j1 * qN s0 A g0 n ^ (j1 + 1)) := by
  sorry

end TS
end SmcBvs
