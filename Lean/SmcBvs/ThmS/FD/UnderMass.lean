import SmcBvs.ThmS.FD.SuperExp
import SmcBvs.ThmS.FD.Under

/-!
# Theorem FD: Lemma C.9 (assembling the underfitting mass) (W1, skeleton)

`THM2.md` Lemma C.9. `κ_n(𝒰)` is passed as any `κ ≥ 0` bounding `ℓ(S)/ℓ(S′)` on the members with `|J′(S)| ≤ j₀`.
Route: `ℓ(S)/ℓ(S₀) = (ℓ(S)/ℓ(S′))(ℓ(S′)/ℓ(S₀))`; `S ↦ (J′(S), S ∩ S₀)` is injective with `S ∩ S₀ ⊊ S₀`
(`< 2^{s₀}` underfitting `S` per `S′`); `|J′(S)| ≤ |S| ≤ m♯`; for `|J′| ≤ j₀`: factor `≤ κ`, and `Σ_{S′} ℓ(S′)/ℓ(S₀)`
is `1` (`J′ = ∅`) plus `superset_sum_le` at `j₁ = 0`; for `|J′| > j₀`: `under_ratio_crude'` and `superset_sum_le`
at `j₁ = j₀`. Expectation: `ups_expect` at `j₁ = j₀`, `qN_le_rN`, `(2p)^{s₀} ≤ 2^{s₀}n^{As₀}`, `(n+1)^{s₀/2} ≤ (2n)^{s₀/2}`,
and `(j₀+1)/2 ≥ s₀(A+½) + 1`.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix

namespace SmcBvs
namespace TS

variable {n p : ℕ} {s0 : ℕ} {A M φ0 g0 c : ℝ} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ}

/-- **Lemma C.9**: on `𝒢_n`, for a collection `𝒰` of underfitting models with `|S| ≤ m♯` and `κ ≥ 0` bounding
`ℓ(S)/ℓ(S′)` on its members with `|J′(S)| ≤ j₀`,
`Σ_{S∈𝒰} ℓ(S)/ℓ(S₀) ≤ 2^{s₀}κ(1 + e^{ρ_n}Υ_n) + 2^{s₀}(2p)^{s₀}(n+1)^{s₀/2} e^{ρ_n} Υ_n^{>j₀}`. -/
theorem under_mass_le (h : FDHyp s0 A M φ0 g0 c n p X β) {ε : Fin n → ℝ}
    (hy : ¬ IsConstVec (yraw (noiseData X β ε))) (hG : Good s0 A X β ε)
    (𝒰 : Finset (Finset (Fin p))) (h𝒰 : ∀ S ∈ 𝒰, ¬ suppF β ⊆ S ∧ S.card ≤ msharp n p s0)
    {κ : ℝ} (hκ0 : 0 ≤ κ)
    (hκ : ∀ S ∈ 𝒰, (S \ suppF β).card ≤ j0sel A s0 → lr X β ε S (S ∪ suppF β) ≤ κ) :
    ∑ S ∈ 𝒰, lr X β ε S (suppF β) ≤
      (2 : ℝ) ^ s0 * κ * (1 + Real.exp (rhoN M φ0 n) * ups s0 A g0 X β ε 0) +
        (2 : ℝ) ^ s0 * (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) *
          Real.exp (rhoN M φ0 n) * ups s0 A g0 X β ε (j0sel A s0) := by
  sorry

/-- **Lemma C.9**, expectation of the tail term:
`E_e[(2p)^{s₀}(n+1)^{s₀/2} Υ_n^{>j₀}] ≤ 2K_{s₀,j₀} 2^{3s₀/2} c_q^{j₀+1} (log n)^{(j₀+1)/2} / n`. -/
theorem under_tail_expect (h : FDHyp s0 A M φ0 g0 c n p X β) :
    ∫⁻ ε, ENNReal.ofReal ((2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) *
        ups s0 A g0 X β ε (j0sel A s0)) ∂(stdGaussPi n) ≤
      ENNReal.ofReal (2 * KS s0 (j0sel A s0) * (2 : ℝ) ^ (3 * (s0 : ℝ) / 2) *
        cqF A g0 ^ (j0sel A s0 + 1) * Real.log n ^ (((j0sel A s0 : ℝ) + 1) / 2) / n) := by
  sorry

end TS
end SmcBvs
