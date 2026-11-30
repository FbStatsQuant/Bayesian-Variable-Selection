import SmcBvs.Dist.LemmaX.P1

/-!
# Lemma X §3 (X4(b),(c)): sizes in `(d_t, m_n(t)]`, untruncated fractional moment

Source: `X.md` §3 (l.127–167). `mid_det` is Step 4 (deterministic, every data set); `mid_prob` is Steps 1–3 and 5
(Step 1: `(E3)` + Lemma V(a); Step 2: fractional moment `λ = (4A+1)/(4A+2)` with (F4) `lintegral_exp_quad`
[rank `D′_J ≤ s₀ + j`, eigenvalues in `[0,1)`]; Step 3: Jensen + (ND) + `lem:prior`(e) and the geometric sum;
Step 5: Markov at power `λ`, `P(𝓔_t ∩ 𝓕₂ᶜ) ≤ C₅ e^{−2t} ≤ e^{−t}`, `t ≥ log C₅`).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory Matrix

namespace SmcBvs.LX

variable {n p : ℕ}

/-- `A_n = 1 + 2^{s₀}(2p)^{s₀}(n+1)^{s₀/2}` (X.md l.162). -/
def An (n p s0 : ℕ) : ℝ := 1 + 2 ^ s0 * (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2)

/-- `V = Σ_{J ⊆ [p]∖S₀, j₁ < |J| ≤ min(m, p − s₀)} BF_J`, `BF_J = ℓ(S₀ ∪ J)/ℓ(S₀)` (X.md l.129, l.162). -/
def Vsum (D : Data n p) (S0 : Finset (Fin p)) (j1 m : ℕ) : ℝ :=
  ∑ j ∈ Finset.Ioc j1 (min m (p - S0.card)),
    ∑ J ∈ (S0ᶜ).powersetCard j, ell D (S0 ∪ J) / ell D S0

/-- The event `𝓕₂ = {A_n V ≤ e^{−t}}` (X.md l.164; `j₁ = ⌈32t/log n⌉`). -/
def F2ev (n p : ℕ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (t : ℝ) (ε : Fin n → ℝ) : Prop :=
  An n p (supSize β) *
      Vsum (noiseData X β ε) (suppF β) ⌈32 * t / Real.log n⌉₊ (mn n p β t) ≤ Real.exp (-t)

/-- **X.md §3 Step 4** (deterministic, every data set with `S₀ ∈ Ω`): the posterior mass of
`{d_t < |S| ≤ m}` is at most `A_n V` (union device through `S ∪ S₀`; `lem:prior`(b), Cauchy interlacing
`D_{S′}/D_S ≤ (n+1)^{|S′|−|S|}` [`lem:spec`(e)], `Q_{S′} ≤ Q_S` [`lem:spec`(d)]; `π(S) ≤ ℓ(S)/ℓ(S₀)`).
Here `j₁ = ⌈32t/log n⌉`, `d_t = s₀ + j₁`. **Sorry.** -/
theorem mid_det (hn : 3 ≤ n) (D : Data n p) (hsy : 0 < sy D) (hp : 2 ≤ p)
    (hD : ∀ j, ¬ IsConstVec (xcol D j)) {S0 : Finset (Fin p)} (hS0 : S0 ∈ Omega D) (j1 m : ℕ)
    (hm : m ≤ capK n p) :
    postProb D (fun S _ _ => S0.card + j1 < S.card ∧ S.card ≤ m) ≤ An n p S0.card * Vsum D S0 j1 m := by
  sorry

/-- **X.md §3 Steps 1–3, 5**: `P(𝓔_t ∩ 𝓕₂ᶜ) ≤ e^{−t}` (outer measure). Uses (ND), `(E3)` on `𝓔_t`, the `n₀`
conditions (c), (d) and `M₀ ≥ log C₅`. **Sorry.** -/
theorem mid_prob {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
    (h : Setting P n p X β t) :
    stdGaussPi n {ε | NoiseEv P n p X β t ε ∧ ¬ F2ev n p X β t ε} ≤ ENNReal.ofReal (Real.exp (-t)) := by
  sorry

end SmcBvs.LX
