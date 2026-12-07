import SmcBvs.ThmS.FD.Frame

/-!
# Theorem FD: Lemma C.2, the denominator (C.4) with the sign-adapted window (W1, skeleton)

`THM2.md` Lemma C.2 proof, *Denominator*: on `{E′ ≤ 2N}` (`E′ = ‖e_c‖²`),
`m^c_{b₊}(S₀)(y_c)/f₀(y_c) ≥ c_den D_{S₀}^{−1/2} n^{−1/2}` with `c_den = c′_IG e^{−3−ρ̄}`,
`c′_IG = min_{v∈[1/2,2]} IG(v; 0.51, b₊)`, `ρ̄ = M + M/(2φ₀²)`.

Route (THM2): `Q^c_{S₀} ≤ E′ + ρ`, `ρ = (‖μ‖² + ‖θ*‖²)/n ≤ ρ̄` (`LX.Qc_le_den` with `M′ = M/(Nφ₀²) ≤ M/(2φ₀²)`, from `‖θ*‖² ≤ ‖μ‖²/λ_min(G_{S₀})`);
the exponent `≥ F(v) − ρ/(2v)`, `F(v) = −(N/2) log v + (E′/2)(1 − 1/v)`; on the window
`I = [1, 1+n^{−1/2}]` if `E′ ≥ N`, `I = [1 − n^{−1/2}, 1]` otherwise (`I ⊆ [3/4, 5/4]` for `n ≥ 16`),
`F′(1)(v−1) ≥ 0` and `|F″| ≤ 6N`, so `F ≥ −3`. Reusable: `LX.Qc_le_den` (P1Aux), `LX.lintegral_ig_gauss`
(DenAux), the integral form of `mcB` used in `LX.lemDenRho`/`LX.den_analytic` (whose one-sided window is too lossy,
`THM2_REUSE.md` Risk 2).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix
open SmcBvs.LX (eC Qc f0 mcB bplus)

namespace SmcBvs
namespace TS

variable {n p : ℕ}

/-- `c′_IG = min_{v∈[1/2,2]} IG(v; 0.51, b₊)`. -/
def cIGw (M : ℝ) : ℝ := sInf ((fun v => igDens (a0 + 1 / 2) (bplus M) v) '' Set.Icc (1 / 2 : ℝ) 2)

/-- `ρ̄ = M + M/(2φ₀²)`. -/
def rhoBar (M φ0 : ℝ) : ℝ := M + M / (2 * φ0 ^ 2)

/-- `c_den = c′_IG e^{−3−ρ̄}`. -/
def cden (M φ0 : ℝ) : ℝ := cIGw M * Real.exp (-3 - rhoBar M φ0)

theorem cIGw_pos {M : ℝ} (hM : 0 ≤ M) : 0 < cIGw M := by
  sorry

theorem cden_pos {M φ0 : ℝ} (hM : 0 ≤ M) : 0 < cden M φ0 := by
  unfold cden
  exact mul_pos (cIGw_pos hM) (Real.exp_pos _)

/-- **(C.4)** (sign-adapted window): for `n ≥ 16`, no constant column, (E), `λ_min(G_{S₀}) ≥ Nφ₀²`, `s_y > 0` and
`‖e_c‖² ≤ 2N`: `m^c_{b₊}(S₀)(y_c)/f₀(y_c) ≥ c_den D_{S₀}^{−1/2} n^{−1/2}`. -/
theorem den_sign (hn : 16 ≤ n) {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {M φ0 : ℝ} (hM : 0 ≤ M)
    (hφ0 : 0 < φ0) (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j))
    (hmu : ∑ i, muVec (DX X) β i ^ 2 ≤ n * M)
    (hlam : ((n : ℝ) - 1) * φ0 ^ 2 ≤ lambdaMin (gramT X (suppF β)))
    (ε : Fin n → ℝ) (hy : ¬ IsConstVec (yraw (noiseData X β ε)))
    (hE : sq (eC ε) ≤ 2 * ((n : ℝ) - 1)) :
    cden M φ0 * Dfac n (XT X (suppF β)) ^ (-(1 : ℝ) / 2) * (n : ℝ) ^ (-(1 : ℝ) / 2) ≤
      mcB (noiseData X β ε) (bplus M) (suppF β) / f0 n ε := by
  sorry

end TS
end SmcBvs
