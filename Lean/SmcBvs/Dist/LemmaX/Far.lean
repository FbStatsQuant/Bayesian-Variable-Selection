import SmcBvs.Dist.LemmaX.SizeTail

/-!
# Lemma X §5 (X3): small far models

Source: `X.md` §5 (l.154–163). `Far = {S ∈ Ω : |S| ≤ d_t, L_S > Λ t}` (`σ = 1`). On `𝓔_t`: by (N3), (E4) and
`M_S ⪯ P_S`, `Q_S ≥ L_S − 2√(2C_x t L_S) + ‖e‖² − C_P t`; `Q_{S₀} ≤ ‖e‖² + B`; hence `Q_S − Q_{S₀} ≥ Λ t/4`,
`ν log(1 + Δ/(2b + Q_{S₀})) ≥ 3t` (conditions (e), `Λ ≥ 48/log 2`), and with `D_S ≥ 1`, `D_{S₀} ≤ (n+1)^{s₀}`,
`Σ_Ω w(|S|)/w(s₀) ≤ 2(2p)^{s₀}`: `π(Far) ≤ 2(2p)^{s₀}(n+1)^{s₀/2}e^{−3t} ≤ e^{−t}`.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory Matrix

namespace SmcBvs.LX

variable {n p : ℕ}

/-- **`π(Far) ≤ e^{−t}` on `𝓔_t`, `n ≥ n₀`** (X.md l.163). **Sorry.** -/
theorem far_det {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
    (h : Setting P n p X β t) {ε : Fin n → ℝ} (hE : NoiseEv P n p X β t ε)
    (hC : NoiseCons P n p X β t ε) :
    postProb (noiseData X β ε)
        (fun S _ _ => S.card ≤ dt n (supSize β) t ∧ P.Lam * t < Lpop X β S) ≤ Real.exp (-t) := by
  sorry

end SmcBvs.LX
