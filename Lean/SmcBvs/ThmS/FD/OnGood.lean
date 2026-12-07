import SmcBvs.ThmS.FD.GoodDefs

/-!
# Theorem FD: Lemma C.4 (deterministic consequences of `𝒢_n`) (W1, skeleton)

`THM2.md` §4 Part C, Lemma C.4 (a)–(d), in the frame (`y_c = μ + e_c`, `Q^c_S = Qscore n X_S y_c`, `b = b₀ s_y²`).
All hypotheses at `n` are bundled in `FDHyp` (class, `n₀` conditions `NCond`, `2 ≤ p ≤ n^A`).
`δ_n` is the `p`-free `deltaN` (Frame docstring); (b) uses `msharp_add_le` to pass from `C_A(m♯+s₀) log n` to it.
Ingredients: `Qscore_ge_proj`, `Msmooth_ge_proj_of_lambdaMin`, `colProj_*`, `LX.muVec_mem` (`μ ∈ col X_S` for `S ⊇ S₀`),
`LX.sy_sq_eq` (`(n−1)s_y² = ‖y_c‖²`); `λ_min` of a principal submatrix via `gapSupp_of_lambdaMin`/`padVec`
(no interlacing, route R3).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix
open SmcBvs.LX (eC Qc)

namespace SmcBvs
namespace TS

variable {n p : ℕ} {s0 : ℕ} {A M φ0 g0 c : ℝ} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ}

/-- **Lemma C.4(a)**: on (G1), `‖y_c‖² ≤ 4n(M+1)` and `b ≤ 6b₀(M+1)`. -/
theorem onGood_a (h : FDHyp s0 A M φ0 g0 c n p X β) {ε : Fin n → ℝ} (hG1 : G1 n ε) :
    sq (yc X β ε) ≤ 4 * n * (M + 1) ∧ bsc X β ε ≤ 6 * b0 * (M + 1) := by
  sorry

/-- **Lemma C.4(b)**: on `𝒢_n`, `Q^c_S ≥ N(1 − δ_n)` for every `S ⊇ S₀` with `|S| ≤ m♯ + s₀` (and `δ_n ≤ ½` is
`NCond.delta`). -/
theorem onGood_b (h : FDHyp s0 A M φ0 g0 c n p X β) {ε : Fin n → ℝ} (hG : Good s0 A X β ε)
    {S : Finset (Fin p)} (hS : suppF β ⊆ S) (hcard : S.card ≤ msharp n p s0 + s0) :
    ((n : ℝ) - 1) * (1 - deltaN s0 A n) ≤ Qc (noiseData X β ε) S := by
  sorry

/-- **Lemma C.4(c)**, first part: on `𝒢_n`, for underfitting `S` with `|S| ≤ m♯` and `|J'(S)| ≤ j₀`,
`2b + Q^c_S ≤ E_n + V_S`. -/
theorem onGood_c (h : FDHyp s0 A M φ0 g0 c n p X β) {ε : Fin n → ℝ} (hG : Good s0 A X β ε)
    {S : Finset (Fin p)} (hu : ¬ suppF β ⊆ S) (hcard : S.card ≤ msharp n p s0)
    (hJ' : (S \ suppF β).card ≤ j0sel A s0) :
    2 * bsc X β ε + Qc (noiseData X β ε) S ≤ En X β ε + VS X β ε S := by
  sorry

/-- **Lemma C.4(c)**, second part: on `𝒢_n`, `N(1 − δ_n) ≤ E_n ≤ N(1 + δ''_n)`. -/
theorem onGood_En (h : FDHyp s0 A M φ0 g0 c n p X β) {ε : Fin n → ℝ} (hG : Good s0 A X β ε) :
    ((n : ℝ) - 1) * (1 - deltaN s0 A n) ≤ En X β ε ∧ En X β ε ≤ ((n : ℝ) - 1) * (1 + delta2N M n) := by
  sorry

/-- **Lemma C.4(d)**: on `𝒢_n`, if `B ≥ N(1 − δ_n)` then `ν (n/(n+1)) η_n ‖y_c‖² / B ≤ ρ_n`. -/
theorem onGood_d (h : FDHyp s0 A M φ0 g0 c n p X β) {ε : Fin n → ℝ} (hG : Good s0 A X β ε) {B : ℝ}
    (hB : ((n : ℝ) - 1) * (1 - deltaN s0 A n) ≤ B) :
    nuPost n * ((n : ℝ) / ((n : ℝ) + 1)) * (etaN φ0 n * sq (yc X β ε)) / B ≤ rhoN M φ0 n := by
  sorry

end TS
end SmcBvs
