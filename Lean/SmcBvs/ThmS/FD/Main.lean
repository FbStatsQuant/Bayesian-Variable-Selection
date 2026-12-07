import SmcBvs.ThmS.FD.Assembly

/-!
# Theorem FD (`THM2.md` §4 Part C): the threshold `n₀` and the proof (W1)

* `exists_n0FD`: the `n₀` conditions (`NCond`, `Frame.lean`) hold for all large `n` (each is an elementary `n → ∞`
  statement in `(s₀, A, M, φ₀, g₀, c)`; pattern `LX.exists_n0`, `Dist/LemmaX/Asymp.lean`).
* `Ziv_expect`, `Zi_expect`: integrate the pointwise bounds of `Assembly.lean`. The null event `{y constant}` by
  `D1.const_y_null`; `∫⁻` of the sum is split with the measurable terms (`measurableSet_good`, `ups_measurable`) by
  `lintegral_add_right'`, the remaining term being Lemma C.2 (`sizeTail_msharp`); then Lemma C.3 (`good_bad_le`),
  Lemma C.6(b) (`ups_expect` at `j₁ = 0`, `qN_le_rN`), Lemma C.9 (`under_tail_expect`), and
  `n^{−1/2}, 1/n, n^{−2} ≤ r_n`, `(log n)^{j₀/2} n^{−1/2} ≤ (j₀/e)^{j₀/2}`.
* `thmFD`: the lead-fixed statement (moved verbatim from `Defs.lean`), proved from the three lemmas above.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix

namespace SmcBvs
namespace TS

/-- **The threshold `n₀`**: the `n₀` conditions hold for all `n ≥ n₀`. -/
theorem exists_n0FD (s0 : ℕ) (hs0 : 1 ≤ s0) {A M φ0 g0 c : ℝ} (hA : 1 ≤ A) (hM : 0 ≤ M) (hφ0 : 0 < φ0)
    (hg0 : 0 < g0) (hc : Lstar s0 A < c) :
    ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n → NCond s0 A M φ0 g0 c n := by
  sorry

/-- **`E_e Z^(iv) ≤ C r_n`** uniformly over `FDHyp` (constant depending only on `(s₀, A, M, φ₀, g₀, c)`). -/
theorem Ziv_expect (s0 : ℕ) (hs0 : 1 ≤ s0) {A M φ0 g0 c : ℝ} (hA : 1 ≤ A) (hM : 0 ≤ M) (hφ0 : 0 < φ0)
    (hφ1 : φ0 ≤ 1) (hg0 : 0 < g0) (hc : Lstar s0 A < c) :
    ∃ C : ℝ, ∀ (n p : ℕ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ), FDHyp s0 A M φ0 g0 c n p X β →
      ∫⁻ ε, ENNReal.ofReal (Ziv n c φ0 X β ε) ∂(stdGaussPi n) ≤ ENNReal.ofReal (C * rN n) := by
  sorry

/-- **`E_e Z^(i) ≤ C r_n` under BM(c)** uniformly over `FDHyp`. -/
theorem Zi_expect (s0 : ℕ) (hs0 : 1 ≤ s0) {A M φ0 g0 c : ℝ} (hA : 1 ≤ A) (hM : 0 ≤ M) (hφ0 : 0 < φ0)
    (hφ1 : φ0 ≤ 1) (hg0 : 0 < g0) (hc : Lstar s0 A < c) :
    ∃ C : ℝ, ∀ (n p : ℕ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ), FDHyp s0 A M φ0 g0 c n p X β →
      BM n c φ0 X β →
      ∫⁻ ε, ENNReal.ofReal (Zi X β ε) ∂(stdGaussPi n) ≤ ENNReal.ofReal (C * rN n) := by
  sorry

/-- **Theorem FD** (`THM2.md` Part C). There are `C_FD`, `n_FD` depending only on `(s₀, A, M, φ₀, g₀, c)` such that for
every `n ≥ n_FD`, every `2 ≤ p ≤ n^A` and every pair in the class: `E_e Z^(iv) ≤ C_FD r_n`, and under BM(c)
`E_e Z^(i) ≤ C_FD r_n`. -/
theorem thmFD (s0 : ℕ) (hs0 : 1 ≤ s0) {A M φ0 g0 c : ℝ} (hA : 1 ≤ A) (hM : 0 ≤ M) (hφ0 : 0 < φ0)
    (hφ1 : φ0 ≤ 1) (hg0 : 0 < g0) (hc : Lstar s0 A < c) :
    ∃ CFD : ℝ, ∃ nFD : ℕ, ∀ n : ℕ, nFD ≤ n → ∀ p : ℕ, 2 ≤ p → (p : ℝ) ≤ (n : ℝ) ^ A →
      ∀ (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ), FDClass n p s0 A M φ0 g0 X β →
        ∫⁻ ε, ENNReal.ofReal (Ziv n c φ0 X β ε) ∂(stdGaussPi n) ≤ ENNReal.ofReal (CFD * rN n) ∧
        (BM n c φ0 X β →
          ∫⁻ ε, ENNReal.ofReal (Zi X β ε) ∂(stdGaussPi n) ≤ ENNReal.ofReal (CFD * rN n)) := by
  obtain ⟨n0, hn0⟩ := exists_n0FD s0 hs0 hA hM hφ0 hg0 hc
  obtain ⟨C1, h1⟩ := Ziv_expect s0 hs0 hA hM hφ0 hφ1 hg0 hc
  obtain ⟨C2, h2⟩ := Zi_expect s0 hs0 hA hM hφ0 hφ1 hg0 hc
  refine ⟨max C1 C2, n0, fun n hn p hp hpA X β hcl => ?_⟩
  have hH : FDHyp s0 A M φ0 g0 c n p X β :=
    ⟨hs0, hA, hM, hφ0, hφ1, hg0, hc, hn0 n hn, hp, hpA, hcl⟩
  have hr : 0 ≤ rN n := Real.sqrt_nonneg _
  refine ⟨(h1 n p X β hH).trans ?_, fun hBM => (h2 n p X β hH hBM).trans ?_⟩
  · exact ENNReal.ofReal_le_ofReal (mul_le_mul_of_nonneg_right (le_max_left _ _) hr)
  · exact ENNReal.ofReal_le_ofReal (mul_le_mul_of_nonneg_right (le_max_right _ _) hr)

end TS
end SmcBvs
