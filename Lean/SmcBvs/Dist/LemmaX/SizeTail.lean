import SmcBvs.Dist.LemmaX.Moment

/-!
# Lemma X §4 (X4(a)): sizes above `m_n(t)`

Source: `X.md` §4 (l.138–152): the event `𝓕₁ = {N_m ≤ e^t ϖ(|S| > m)}` (`lem:num` + Markov); on `𝓔_t ∩ 𝓕₁`,
`thm:Ta` + the denominator bound `lem:den` (`ρ′` version) + the prior ratio `R_m` give `π(|S| > m) ≤ e^{−1.5t}`
(uses `(E1)`/(N1) for `Λ″ ≤ t/2 + 1 + B/2`, `(E2)` for `𝓑_n`, `lem:prior`(c) proof line `Σ_{k>m} q_k ≤ 2^{−m}`,
`D_{S₀} ≤ (n+1)^{s₀}`, `t ≥ 16`, `n ≥ 16`, and condition (g)).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory Matrix

namespace SmcBvs.LX

variable {n p : ℕ}

open Classical in
/-- The event `𝓕₁ = {N_m ≤ e^t ϖ(|S| > m)}`, `m = m_n(t)` (X.md l.143). -/
def F1ev (n p : ℕ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (t : ℝ) (ε : Fin n → ℝ) : Prop :=
  Nm (noiseData X β ε) ε (fun S => mn n p β t < S.card) ≤
    Real.exp t * ∑ S ∈ (Omega (noiseData X β ε)).filter (fun S => mn n p β t < S.card),
      modelPrior (noiseData X β ε) S

/-- **`P(𝓕₁ᶜ) ≤ e^{−t}`** (X.md l.143): Markov from `lemNum` (`E N_m = ϖ(|S| > m)`). (Measurability of
`ε ↦ N_m` is elementary: a continuous function of `ε` on the model sets.) **Sorry.** -/
theorem F1_prob {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
    (h : Setting P n p X β t) :
    stdGaussPi n {ε | ¬ F1ev n p X β t ε} ≤ ENNReal.ofReal (Real.exp (-t)) := by
  sorry

/-- **X.md §4 Assembly**: on `𝓔_t ∩ 𝓕₁`, `Π(|S| > m_n(t) | y) ≤ e^{−1.5t}`, from `thmTa` (with `Bev` from
`(E2)`), `lemDenRho`, `F1ev`, the prior ratio `R_m ≤ 2(2p)^{s₀}2^{−m}` and `(g)`. **Sorry.** -/
theorem sizeTail_det {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
    (h : Setting P n p X β t) {ε : Fin n → ℝ} (hE : NoiseEv P n p X β t ε)
    (hC : NoiseCons P n p X β t ε) (hF : F1ev n p X β t ε) :
    postProb (noiseData X β ε) (fun S _ _ => mn n p β t < S.card) ≤ Real.exp (-(3 / 2) * t) := by
  sorry

end SmcBvs.LX
