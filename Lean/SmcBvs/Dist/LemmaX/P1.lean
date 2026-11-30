import SmcBvs.Dist.LemmaX.CondLaw

/-!
# Lemma X: the locked [P1] results used (T01 contrast proof, `PROOF_v3.tex`)

* `ell`: `ℓ(S) = ϖ(S) D_S^{−1/2} (2b + Q^c_S)^{−ν}`, `b = b₀ s_y²` (X.md l.14; the model posterior is
  `π(S) = ℓ(S)/Σ_Ω ℓ`): `post_model_eq` = [P1] `thm:T01i` (l.173) + `prop:closed` (l.155) at the level of models.
* `mcB`: the contrast marginal `m^c_b(S)(y_c)` in closed form ([P1] `prop:closed` for the contrast model, `a = 0.51`):
  `m^c_b(S) = (2b)^{0.51} Γ(ν) / (π^{(n−1)/2} Γ(0.51)) · D_S^{−1/2} (2b + Q^c_S)^{−ν}`.
* `Bev` = the event `𝓑_n` ([P1] l.58); `thmTa` = [P1] `thm:Ta` (l.255), model events; `lemNum` = [P1] `lem:num`
  (l.317); `lemDenRho` = the proof of [P1] `lem:den` (l.324) with `R_n` replaced by `ρ′ ≤ B` (X.md l.147–148;
  `W3-POST2/lemmas/B_tail_approx.md` Steps 2–3, `r = 0`) — **X.md §10 item (1)**, to be line-checked.
All are stated for the data `D` of the instance and only for the model events needed here.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory Matrix

namespace SmcBvs.LX

variable {n p : ℕ}

/-- `ℓ(S) = ϖ(S) D_S^{−1/2} (2b + Q^c_S)^{−ν}`, `b = b₀ s_y²` (X.md l.14, with the normalised `ϖ`). -/
def ell (D : Data n p) (S : Finset (Fin p)) : ℝ :=
  modelPrior D S * DS D S ^ (-(1 : ℝ) / 2) *
    (2 * (b0 * sy D ^ 2) + Qc D S) ^ (-(nuPost n))

/-- The contrast marginal constant `(2b)^{0.51} Γ(ν) / (π^{(n−1)/2} Γ(0.51))`. -/
def cmarg (n : ℕ) (b : ℝ) : ℝ :=
  (2 * b) ^ (a0 + 1 / 2) * Real.Gamma (nuPost n) /
    (Real.pi ^ (((n : ℝ) - 1) / 2) * Real.Gamma (a0 + 1 / 2))

/-- `m^c_b(S)(y_c)` ([P1] l.58 and `prop:closed`): closed form of the contrast marginal at rate `b`. -/
def mcB (D : Data n p) (b : ℝ) (S : Finset (Fin p)) : ℝ :=
  cmarg n b * DS D S ^ (-(1 : ℝ) / 2) * (2 * b + Qc D S) ^ (-(nuPost n))

/-- The scale event `𝓑_n = {b₋ ≤ b₀ s_y² ≤ b₊}` ([P1] l.58; X.md l.173). -/
def Bev (D : Data n p) (M : ℝ) : Prop := bminus ≤ b0 * sy D ^ 2 ∧ b0 * sy D ^ 2 ≤ bplus M

open Classical in
/-- **[P1] `thm:T01i` + `prop:closed`, at the level of models**: the posterior probability of a model event is
`Σ_{S∈Ω, 𝒜(S)} ℓ(S) / Σ_Ω ℓ`. (`modelMass D S True = ofReal(ϖ(S) mS D S)` by `joint_lintegral`;
`mS` is `ℓ(S)` up to a factor free of `S`: `(2b₀ + Q_S)^{−ν} = s_y^{2ν}(2b + Q^c_S)^{−ν}`.) **Sorry.** -/
theorem post_model_eq (hn : 3 ≤ n) (D : Data n p) (hsy : 0 < sy D) (𝒜 : Finset (Fin p) → Prop) :
    postProb D (fun S _ _ => 𝒜 S) =
      (∑ S ∈ (Omega D).filter 𝒜, ell D S) / ∑ S ∈ Omega D, ell D S := by
  sorry

open Classical in
/-- **[P1] `thm:Ta` (l.255), model events**: on `𝓑_n`, for a model event `𝒜`,
`Π(𝒜 | y) ≤ κ² I_{b₋}(𝒜) / (ϖ(S₀) m^c_{b₊}(S₀))` with `I_b(𝒜) = Σ_{S∈Ω,𝒜} ϖ(S) m^c_b(S)`. **Sorry.** -/
theorem thmTa (hn : 3 ≤ n) (D : Data n p) (hsy : 0 < sy D) {M : ℝ} (hB : Bev D M)
    {S0 : Finset (Fin p)} (hS0 : S0 ∈ Omega D) (𝒜 : Finset (Fin p) → Prop) :
    postProb D (fun S _ _ => 𝒜 S) ≤
      kappa M ^ 2 * (∑ S ∈ (Omega D).filter 𝒜, modelPrior D S * mcB D bminus S) /
        (modelPrior D S0 * mcB D (bplus M) S0) := by
  sorry

open Classical in
/-- `N_𝒜 = Σ_{S∈Ω,𝒜} ϖ(S) m^c_{b₋}(S)(y_c) / f₀(y_c)` (X.md l.143; `𝒜 = {|S| > m}`). -/
def Nm (D : Data n p) (ε : Fin n → ℝ) (𝒜 : Finset (Fin p) → Prop) : ℝ :=
  (∑ S ∈ (Omega D).filter 𝒜, modelPrior D S * mcB D bminus S) / f0 n ε

open Classical in
/-- **[P1] `lem:num` (l.317)**: `E[Σ_{S∈𝒜} ϖ(S) m^c_b(S)/f₀(y_c)] = ϖ(𝒜)` for a fixed `b > 0`
(here `b = b₋`; `y_c = μ + e`, `e = Uᵀε ∼ N(0, I_{n−1})`, `m^c_b(S)` is a probability density in `y_c`,
Tonelli). The model sets `Ω`, `ϖ` do not depend on `ε` (non-constant columns). **Sorry.** -/
theorem lemNum (hn : 3 ≤ n) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (𝒜 : Finset (Fin p) → Prop) :
    ∫⁻ ε, ENNReal.ofReal (Nm (noiseData X β ε) ε 𝒜) ∂(stdGaussPi n) =
      ENNReal.ofReal (∑ S ∈ (Omega (noiseData X β 0)).filter 𝒜, modelPrior (noiseData X β 0) S) := by
  sorry

/-- **[P1] `lem:den` with `R_n` replaced by `ρ′ ≤ B`** (X.md l.147–148): with `E′ = ‖e‖²`, `N = n − 1`,
`m^c_{b₊}(S₀)/f₀(y_c) ≥ D_{S₀}^{−1/2} c_IG n^{−1/2} exp(−Λ″)`,
`Λ″ = |E′ − N|/(2√n) + E′/(2n) + B/2` (`σ = 1`). Deterministic in `ε` (uses `Q^c_{S₀} ≤ ‖e‖² + ρ′`,
`lem:slab`, and `ρ′ = (‖μ‖² + ‖θ*‖²)/n ≤ B`). **Sorry.** -/
theorem lemDenRho (hn : 3 ≤ n) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) {M M' : ℝ}
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j))
    (hmu : ∑ i, muVec (DX X) β i ^ 2 ≤ n * M) (hth : ∑ j, thetaVec (DX X) β j ^ 2 ≤ n * M')
    (ε : Fin n → ℝ) (hsy : 0 < sy (noiseData X β ε)) :
    DS (noiseData X β ε) (suppF β) ^ (-(1 : ℝ) / 2) * cIG M * (n : ℝ) ^ (-(1 : ℝ) / 2) *
        Real.exp (-(|(eC ε ⬝ᵥ eC ε) - ((n : ℝ) - 1)| / (2 * Real.sqrt n) + (eC ε ⬝ᵥ eC ε) / (2 * n)
          + (M + M') / 2)) ≤
      mcB (noiseData X β ε) (bplus M) (suppF β) / f0 n ε := by
  sorry

end SmcBvs.LX
