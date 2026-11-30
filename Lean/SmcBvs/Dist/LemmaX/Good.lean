import SmcBvs.Dist.LemmaX.Far

/-!
# Lemma X §6 (X2): good models

Source: `X.md` §6 (l.165–181). `Good = {S ∈ Ω : |S| ≤ d_t, L_S ≤ Λ t}`; on `𝓔_t`, `n ≥ n₀`, simultaneously for all
good `S`:
* centre: `‖s_y A θ̂_S − μ‖² ≤ 2(C_P + Λ) t` (`M_S y_c − μ_c = M_S e − (I − M_S)μ_c`);
* scale: `|(2b + Q^c_S)/n − 1| ≤ C_β √(t/n)` (`|Q_S − ‖e‖²| ≤ C_Q t`, (N1), `2b ≤ b̄`);
* `v`: by `igMeasure_tail`, conditionally `≥ 1 − 2e^{−t}`: `|2β_S/v − n| ≤ 6√(nt)`, whence
  `|s_y² v − 1| ≤ C_v √(t/n)` and `s_y² v ≤ 2` (condition (f));
* `θ`: by `cond_theta`, conditionally `≥ 1 − e^{−t}`: `‖A(θ − θ̂_S)‖² ≤ v(2|S| log 2 + 4t) ≤ v(2C_d + 4)t`.
Together (conditional prob `≥ 1 − 3e^{−t}`): `‖μ̂ − μ‖² ≤ 2·2(2C_d+4)t + 2·2(C_P+Λ)t ≤ C t`,
`|s_y² v − 1| ≤ C_v√(t/n) ≤ C√(t/n)`; for `|S| ≤ d_t` the third disjunct of `badX` is empty.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory Matrix

namespace SmcBvs.LX

variable {n p : ℕ}

/-- **§6 centre** (deterministic, on `𝓔_t`; X.md l.169). **Sorry.** -/
theorem good_center {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
    (h : Setting P n p X β t) {ε : Fin n → ℝ} (hE : NoiseEv P n p X β t ε)
    (hC : NoiseCons P n p X β t ε) {S : Finset (Fin p)}
    (hS : S ∈ Omega (noiseData X β ε)) (hd : S.card ≤ dt n (supSize β) t)
    (hL : Lpop X β S ≤ P.Lam * t) :
    ∑ i, (sy (noiseData X β ε) *
        (Aof (noiseData X β ε) S *ᵥ slabMean n (Aof (noiseData X β ε) S) (ystd (noiseData X β ε))) i
        - muVec (noiseData X β ε) β i) ^ 2 ≤ 2 * (P.CP + P.Lam) * t := by
  sorry

/-- **§6 scale** (deterministic, on `𝓔_t`; X.md l.170–171): `|2β_S/n − 1| ≤ C_β √(t/n)` with
`2β_S = 2b + Q^c_S` in response units (`b = b₀ s_y²`). **Sorry.** -/
theorem good_scale {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
    (h : Setting P n p X β t) {ε : Fin n → ℝ} (hE : NoiseEv P n p X β t ε)
    (hC : NoiseCons P n p X β t ε) {S : Finset (Fin p)}
    (hS : S ∈ Omega (noiseData X β ε)) (hd : S.card ≤ dt n (supSize β) t)
    (hL : Lpop X β S ≤ P.Lam * t) :
    |(2 * (b0 * sy (noiseData X β ε) ^ 2) + Qc (noiseData X β ε) S) / n - 1|
      ≤ P.Cbeta * Real.sqrt (t / n) := by
  sorry

/-- **§6 conclusion**: for every good model `S`, the conditional probability of `Bad` is at most `3e^{−t}`:
`modelMass S Bad ≤ 3e^{−t} · modelMass S ⊤` (X.md l.181; from `good_center`, `good_scale`, `cond_law_integral` +
`igMeasure_tail` for `v`, `cond_theta` for `θ`, and a union bound; `|S| ≤ d_t` kills the size disjunct).
**Sorry.** -/
theorem good_cond {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
    (h : Setting P n p X β t) {ε : Fin n → ℝ} (hE : NoiseEv P n p X β t ε)
    (hC : NoiseCons P n p X β t ε) {S : Finset (Fin p)}
    (hS : S ∈ Omega (noiseData X β ε)) (hd : S.card ≤ dt n (supSize β) t)
    (hL : Lpop X β S ≤ P.Lam * t) :
    modelMass (noiseData X β ε) S (badX (noiseData X β ε) β (supSize β) P.C 32 t) ≤
      ENNReal.ofReal (3 * Real.exp (-t)) * modelMass (noiseData X β ε) S (fun _ _ _ => True) := by
  sorry

end SmcBvs.LX
