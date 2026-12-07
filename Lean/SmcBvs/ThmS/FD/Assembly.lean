import SmcBvs.ThmS.FD.UnderMass
import SmcBvs.ThmS.FD.SizeTail
import SmcBvs.ThmS.FD.Good

/-!
# Theorem FD: pointwise bounds for `Z^(iv)` and `Z^(i)` (proof of Theorem FD, first half) (W1, skeleton)

`THM2.md` "Proof of Theorem FD": the signal bound (C.5) and the two displayed pointwise inequalities, for every noise
vector with a defined posterior (`y` not constant). Off `𝒢_n` they hold because `Z ≤ 1` and every other term is
`≥ 0`; on `𝒢_n` they follow from (C.1) (`postProb_le_sum_lr`, `postProb_union_le`, `postProb_mono`), Lemma C.6(a)
(`superset_sum_le`) and Lemma C.9 (`under_mass_le` with `κ = e^{ρ_n} n^{−2}` from `signal_kappa`), `ρ_n ≤ 1`,
`|J^samp| ≤ s₀`. The expectations are taken in `Main.lean`.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix

namespace SmcBvs
namespace TS

variable {n p : ℕ} {s0 : ℕ} {A M φ0 g0 c : ℝ} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ}

/-- **(C.5) The signal**: on `𝒢_n`, for `j ∈ J^samp` and underfitting `S ∌ j` with `|S| ≤ m♯`, `|J′(S)| ≤ j₀`:
`ℓ(S)/ℓ(S′) ≤ e^{ρ_n} n^{−2}` (Lemma C.8 with `L = L_*`; `NCond.sig`, `NCond.prior`). -/
theorem signal_kappa (h : FDHyp s0 A M φ0 g0 c n p X β) {ε : Fin n → ℝ}
    (hy : ¬ IsConstVec (yraw (noiseData X β ε))) (hG : Good s0 A X β ε) {j : Fin p}
    (hj : j ∈ Jsamp n c φ0 X β) {S : Finset (Fin p)} (hjS : j ∉ S) (hcard : S.card ≤ msharp n p s0)
    (hJ' : (S \ suppF β).card ≤ j0sel A s0) :
    lr X β ε S (S ∪ suppF β) ≤ Real.exp (rhoN M φ0 n) / (n : ℝ) ^ 2 := by
  sorry

/-- The common underfitting term `2^{s₀} e n^{−2} (1 + eΥ_n) + 2^{s₀} e (2p)^{s₀}(n+1)^{s₀/2} Υ_n^{>j₀}`. -/
def underTerm (s0 : ℕ) (A g0 : ℝ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) : ℝ :=
  (2 : ℝ) ^ s0 * Real.exp 1 / (n : ℝ) ^ 2 * (1 + Real.exp 1 * ups s0 A g0 X β ε 0) +
    (2 : ℝ) ^ s0 * Real.exp 1 * (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) *
      ups s0 A g0 X β ε (j0sel A s0)

open Classical in
/-- **Pointwise bound for `Z^(iv)`**: `Z^(iv) ≤ π(|S| > m♯) + 1_{𝒢ᶜ} + s₀·underTerm`. -/
theorem Ziv_pointwise (h : FDHyp s0 A M φ0 g0 c n p X β) {ε : Fin n → ℝ}
    (hy : ¬ IsConstVec (yraw (noiseData X β ε))) :
    Ziv n c φ0 X β ε ≤
      postProb (noiseData X β ε) (fun S _ _ => msharp n p s0 < S.card) +
        (if Good s0 A X β ε then 0 else 1) + s0 * underTerm s0 A g0 X β ε := by
  sorry

open Classical in
/-- **Pointwise bound for `Z^(i)` under BM(c)**: `Z^(i) ≤ π(|S| > m♯) + 1_{𝒢ᶜ} + eΥ_n + underTerm`. -/
theorem Zi_pointwise (h : FDHyp s0 A M φ0 g0 c n p X β) (hBM : BM n c φ0 X β) {ε : Fin n → ℝ}
    (hy : ¬ IsConstVec (yraw (noiseData X β ε))) :
    Zi X β ε ≤
      postProb (noiseData X β ε) (fun S _ _ => msharp n p s0 < S.card) +
        (if Good s0 A X β ε then 0 else 1) + Real.exp 1 * ups s0 A g0 X β ε 0 +
        underTerm s0 A g0 X β ε := by
  sorry

end TS
end SmcBvs
