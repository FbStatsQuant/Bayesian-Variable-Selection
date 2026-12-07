import SmcBvs.ThmS.FD.SizeDen
import SmcBvs.ThmS.FD.SizeScale

/-!
# Theorem FD: Lemma C.2, the size tail in expectation (W1, skeleton)

`THM2.md` Lemma C.2: `E_e π(|S| > m) ≤ (κ²/c_den) R_m √D_{S₀} √n + P(bad scale)`, and at the R4 cutoff
`m♯ = mcut n p s₀ K 0`: `E_e π(|S| > m♯) ≤ C_T n^{−1/2}`.

* `prior_tail_msharp` (Lemma A.5(d) for the R4 cutoff): `Σ_{S∈Ω, |S|>m♯} ϖ(S) ≤ ϖ(S₀) n^{−(s₀+2)/2}`; route:
  `LX.prior_tail_le` (its proof uses only non-constant columns and `S₀ ∈ Ω`: restate without `Setting`) gives
  `ϖ(S₀)·2(2p)^{s₀}2^{−m♯}`; if `m♯ = K` the sum is empty, else `2^{−m♯} ≤ 2^{−s₀}(2p)^{−s₀}(n+1)^{−(s₀+2)/2}`.
* `sizeTail_general` (the displayed inequality of C.2, scale term by R2): on `SG` (`SG_imp`: `𝓑_n` and `E′ ≤ 2N`),
  `LX.thmTa` (envelope (C.3)) and `den_sign` (C.4) give `π ≤ (κ²/c_den) √D_{S₀} √n N_𝒜/ϖ(S₀)` with
  `N_𝒜 = LX.Nm`; `LX.lemNum` gives `E N_𝒜 = ϖ(𝒜)`, `LX.Nm_measurable` the measurability; off `SG`, `π ≤ 1` and
  `SG_bad_le`; the null event `{y constant}` by `D1.const_y_null`.
* `sizeTail_msharp`: `D_{S₀} ≤ (n+1)^{s₀}` (`Dfac_le_pow_card`), `(1+1/n)^{s₀/2} ≤ 2^{s₀/2}`, `1/n ≤ n^{−1/2}`.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix
open SmcBvs.LX (eC kappa)

namespace SmcBvs
namespace TS

variable {n p : ℕ}

/-- `C_T = 2^{s₀/2} κ²/c_den + C_B(M)`. -/
def CT (s0 : ℕ) (M φ0 : ℝ) : ℝ := (2 : ℝ) ^ ((s0 : ℝ) / 2) * kappa M ^ 2 / cden M φ0 + CB M

open Classical in
/-- **Lemma A.5(d), R4 cutoff**: `Σ_{S∈Ω, |S|>m♯} ϖ(S) ≤ ϖ(S₀) n^{−(s₀+2)/2}`. -/
theorem prior_tail_msharp (hn : 3 ≤ n) (hp : 2 ≤ p) {s0 : ℕ} (hs0 : 1 ≤ s0) {X : Fin n → Fin p → ℝ}
    {β : Fin p → ℝ} (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) (hS0 : (suppF β).card = s0)
    (hK : s0 ≤ capK n p) :
    ∑ S ∈ (Omega (DX X)).filter (fun S => msharp n p s0 < S.card), modelPrior (DX X) S ≤
      modelPrior (DX X) (suppF β) * (n : ℝ) ^ (-((s0 : ℝ) + 2) / 2) := by
  sorry

open Classical in
/-- **Lemma C.2** (general `m`; scale term by R2): for `n ≥ 16`, no constant column, `|S₀| ≤ K`, (E) and
`λ_min(G_{S₀}) ≥ Nφ₀²`,
`E_e π(|S| > m) ≤ (κ²/c_den) R_m √D_{S₀} √n + C_B(M)/n`, `R_m = Σ_{S∈Ω,|S|>m} ϖ(S)/ϖ(S₀)`. -/
theorem sizeTail_general (hn : 16 ≤ n) {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {M φ0 : ℝ} (hM : 0 ≤ M)
    (hφ0 : 0 < φ0) (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) (hK : (suppF β).card ≤ capK n p)
    (hmu : ∑ i, muVec (DX X) β i ^ 2 ≤ n * M)
    (hlam : ((n : ℝ) - 1) * φ0 ^ 2 ≤ lambdaMin (gramT X (suppF β))) (m : ℕ) :
    ∫⁻ ε, ENNReal.ofReal (postProb (noiseData X β ε) (fun S _ _ => m < S.card)) ∂(stdGaussPi n) ≤
      ENNReal.ofReal (kappa M ^ 2 / cden M φ0 *
        ((∑ S ∈ (Omega (DX X)).filter (fun S => m < S.card), modelPrior (DX X) S) /
          modelPrior (DX X) (suppF β)) *
        Real.sqrt (Dfac n (XT X (suppF β))) * Real.sqrt n + CB M / n) := by
  sorry

/-- **Lemma C.2 at `m♯`**: `E_e π(|S| > m♯) ≤ C_T n^{−1/2}` for `n ≥ 16`, `s₀ ≥ 1`, `p ≥ 2`, the class. -/
theorem sizeTail_msharp (hn : 16 ≤ n) (hp : 2 ≤ p) {s0 : ℕ} (hs0 : 1 ≤ s0) {A M φ0 g0 : ℝ}
    (hM : 0 ≤ M) (hφ0 : 0 < φ0) {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ}
    (hcl : FDClass n p s0 A M φ0 g0 X β) :
    ∫⁻ ε, ENNReal.ofReal (postProb (noiseData X β ε) (fun S _ _ => msharp n p s0 < S.card))
        ∂(stdGaussPi n) ≤ ENNReal.ofReal (CT s0 M φ0 / Real.sqrt n) := by
  sorry

end TS
end SmcBvs
