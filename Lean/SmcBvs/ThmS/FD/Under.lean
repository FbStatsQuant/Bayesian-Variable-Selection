import SmcBvs.ThmS.FD.OnGood

/-!
# Theorem FD: Lemmas C.7 (`S` against `S′`) and C.8 (signal) (W1, skeleton)

`THM2.md` §4 Part C. For a model `S`: `J(S) = S₀ \ S`, `J′(S) = S \ S₀`, `S′ = S ∪ S₀`; `S` is underfitting iff
`S₀ ⊄ S`. Ingredients: `lr_eq` (C.1); prior factor `w(|S|)/w(|S′|) ≤ (2p)^{|J|}` (iterate `wPrior_ratio_le`;
Lemma A.5(a)); `Dfac_ratio_le` (`D_{S′}/D_S ≤ (n+1)^{|J|}`); `Qscore_antitone_cols` (`Q^c_{S′} ≤ Q^c_S`);
for (b): (F_λ) at `J′(S)`, `Msmooth_ge_proj_of_lambdaMin` for `S′`, `Msmooth_le_scaled_proj` for `S`, `onGood_c`,
`onGood_En`, `onGood_d` (with `B = E_n`), `(1 − x)^ν ≤ e^{−νx}`, `ν ≥ n/2`, `E_n ≤ 2N`.
C.8: `(I − P_S)μ_c` is `X_{S′}ϑ` with `ϑ = (θ*_J, −γ)`, `‖X_{S′}ϑ‖² ≥ λ_min(G_{S′})‖ϑ‖²`; `√V_S ≥ √Δ_S − √N_S`, (G4).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix
open SmcBvs.LX (eC Qc)

namespace SmcBvs
namespace TS

variable {n p : ℕ} {s0 : ℕ} {A M φ0 g0 c : ℝ} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ}

/-- **Lemma C.7(a)**: for every data set with `s_y > 0` and no constant column, every `S`:
`ℓ(S)/ℓ(S′) ≤ (2p)^{|J(S)|} (n+1)^{|J(S)|/2}`. -/
theorem under_ratio_crude (hn : 3 ≤ n) (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) {ε : Fin n → ℝ}
    (hy : ¬ IsConstVec (yraw (noiseData X β ε))) (S : Finset (Fin p)) :
    lr X β ε S (S ∪ suppF β) ≤
      (2 * (p : ℝ)) ^ (suppF β \ S).card * ((n : ℝ) + 1) ^ (((suppF β \ S).card : ℝ) / 2) := by
  sorry

/-- **Lemma C.7(a)**, uniform form: `ℓ(S)/ℓ(S′) ≤ (2p)^{s₀} (n+1)^{s₀/2}` when `|S₀| = s₀`. -/
theorem under_ratio_crude' (hn : 3 ≤ n) (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j))
    (hS0 : (suppF β).card = s0) {ε : Fin n → ℝ} (hy : ¬ IsConstVec (yraw (noiseData X β ε)))
    (S : Finset (Fin p)) :
    lr X β ε S (S ∪ suppF β) ≤ (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) := by
  sorry

/-- **Lemma C.7(b)**: on `𝒢_n`, for underfitting `S` with `|S| ≤ m♯`, `|J′(S)| ≤ j₀`:
`ℓ(S)/ℓ(S′) ≤ (2p)^{|J|}(n+1)^{|J|/2} exp{−min(V_S/8, n/5) + ρ_n}`. -/
theorem under_ratio_good (h : FDHyp s0 A M φ0 g0 c n p X β) {ε : Fin n → ℝ}
    (hy : ¬ IsConstVec (yraw (noiseData X β ε))) (hG : Good s0 A X β ε) {S : Finset (Fin p)}
    (hu : ¬ suppF β ⊆ S) (hcard : S.card ≤ msharp n p s0) (hJ' : (S \ suppF β).card ≤ j0sel A s0) :
    lr X β ε S (S ∪ suppF β) ≤
      (2 * (p : ℝ)) ^ (suppF β \ S).card * ((n : ℝ) + 1) ^ (((suppF β \ S).card : ℝ) / 2) *
        Real.exp (-min (VS X β ε S / 8) ((n : ℝ) / 5) + rhoN M φ0 n) := by
  sorry

/-- **Lemma C.8(a)**: `Δ_S ≥ Nφ₀² ‖θ*_{J(S)}‖²` for `|J′(S)| ≤ j₀` (by (F_λ) at `J′(S)`). -/
theorem signal_lower (hn : 2 ≤ n) (hcl : FDClass n p s0 A M φ0 g0 X β) {S : Finset (Fin p)}
    (hJ' : (S \ suppF β).card ≤ j0sel A s0) :
    ((n : ℝ) - 1) * φ0 ^ 2 * ∑ j ∈ suppF β \ S, thetaVec (DX X) β j ^ 2 ≤ DeltaS X β S := by
  sorry

/-- **Lemma C.8(b)**: on `𝒢_n`, for underfitting `S` with `|S| ≤ m♯`, `|J′(S)| ≤ j₀`, if `Δ_S ≥ L log n` with
`L ≥ 4C_*`, then `ℓ(S)/ℓ(S′) ≤ exp{s₀(A+1) log n + ρ_n − min(L log n/32, n/5)}`. -/
theorem under_ratio_signal (h : FDHyp s0 A M φ0 g0 c n p X β) {ε : Fin n → ℝ}
    (hy : ¬ IsConstVec (yraw (noiseData X β ε))) (hG : Good s0 A X β ε) {S : Finset (Fin p)}
    (hu : ¬ suppF β ⊆ S) (hcard : S.card ≤ msharp n p s0) (hJ' : (S \ suppF β).card ≤ j0sel A s0)
    {L : ℝ} (hL : 4 * Cstar s0 A ≤ L) (hΔ : L * Real.log n ≤ DeltaS X β S) :
    lr X β ε S (S ∪ suppF β) ≤
      Real.exp ((s0 : ℝ) * (A + 1) * Real.log n + rhoN M φ0 n -
        min (L * Real.log n / 32) ((n : ℝ) / 5)) := by
  sorry

end TS
end SmcBvs
