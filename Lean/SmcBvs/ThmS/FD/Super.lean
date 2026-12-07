import SmcBvs.ThmS.FD.OnGood

/-!
# Theorem FD: Lemma C.5 (one superset) and Lemma C.6(a) (superset sums on `𝒢_n`) (W1, skeleton)

`THM2.md` §4 Part C. Route (`THM2_REUSE.md` Risk 1): **not** Lemma X's `BF_pointwise`; build C.5 from the A.4
lemmas: `lr_eq` (C.1), `Dfac_ratio_ge_lambdaMin` (determinant, (F_w)), `Msmooth_le_scaled_proj` for `S`,
`Msmooth_ge_proj_of_lambdaMin` for `S₀` (`g = Nφ₀²`, (F_λ) at `J = ∅`), `Msmooth_mono_cols` (`t_S ≥ t_{S₀}`),
`(P_S − P_{S₀}) y_c = (P_S − P_{S₀}) e_c` (`LX.muVec_mem`), Lemma C.4(b), (d) (`onGood_b`, `onGood_d`), `log(1+x) ≤ x`,
and `ν n/((n+1)N) = ½(1 + (2a₀n+1)/(n²−1))`.

`ups … j₁` is `Υ_n^{>j₁}` (`Υ_n = ups … 0`); its expectation is in `SuperExp.lean`.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix
open SmcBvs.LX (eC Qc)

namespace SmcBvs
namespace TS

variable {n p : ℕ} {s0 : ℕ} {A M φ0 g0 c : ℝ} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ}

open Classical in
/-- `Υ_n^{>j₁} = Σ_{J ⊆ [p]∖S₀, j₁ < |J| ≤ m♯} (w(s₀+|J|)/w(s₀)) (n+1)^{−|J|/2} (1+1/g₀)^{|J|/2} e^{|J|ε_n}
e^{χ²_J/2} 1{χ²_J ≤ τ_{|J|}}` (`THM2.md` Lemma C.6). -/
def ups (s0 : ℕ) (A g0 : ℝ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) (j1 : ℕ) : ℝ :=
  ∑ J ∈ (univ \ suppF β).powerset.filter (fun J => j1 < J.card ∧ J.card ≤ msharp n p s0),
    wPrior p (s0 + J.card) / wPrior p s0 * ((n : ℝ) + 1) ^ (-(J.card : ℝ) / 2) *
      (1 + 1 / g0) ^ ((J.card : ℝ) / 2) * Real.exp (J.card * epsN s0 A n) *
      (if chiJ X β ε J ≤ tauJ A n J.card then Real.exp (chiJ X β ε J / 2) else 0)

theorem ups_nonneg (hg0 : 0 < g0) (j1 : ℕ) (ε : Fin n → ℝ) : 0 ≤ ups s0 A g0 X β ε j1 := by
  sorry

/-- `ε ↦ Υ_n^{>j₁}(ε)` is measurable. -/
theorem ups_measurable (j1 : ℕ) : Measurable fun ε : Fin n → ℝ => ups s0 A g0 X β ε j1 := by
  sorry

/-- `υ_n ≥ 1` and `ε_n ≥ 0` under the `n₀` conditions. -/
theorem upsN_ge_one (h : NCond s0 A M φ0 g0 c n) : 1 ≤ upsN s0 A n ∧ 0 ≤ epsN s0 A n := by
  sorry

/-- **Lemma C.5 (one superset)**: on `𝒢_n`, for `J ⊆ [p]∖S₀` with `1 ≤ |J| ≤ m♯`,
`ℓ(S₀∪J)/ℓ(S₀) ≤ (w(s₀+j)/w(s₀)) (n+1)^{−j/2} (1+1/g₀)^{j/2} exp{υ_n χ²_J/2 + ρ_n}`. -/
theorem superset_ratio (h : FDHyp s0 A M φ0 g0 c n p X β) {ε : Fin n → ℝ}
    (hy : ¬ IsConstVec (yraw (noiseData X β ε))) (hG : Good s0 A X β ε) {J : Finset (Fin p)}
    (hJ : Disjoint J (suppF β)) (hj1 : 1 ≤ J.card) (hjm : J.card ≤ msharp n p s0) :
    lr X β ε (suppF β ∪ J) (suppF β) ≤
      wPrior p (s0 + J.card) / wPrior p s0 * ((n : ℝ) + 1) ^ (-(J.card : ℝ) / 2) *
        (1 + 1 / g0) ^ ((J.card : ℝ) / 2) *
        Real.exp (upsN s0 A n / 2 * chiJ X β ε J + rhoN M φ0 n) := by
  sorry

open Classical in
/-- **Lemma C.6(a)**: on `𝒢_n`, `Σ_{j₁ < |J| ≤ m♯} ℓ(S₀∪J)/ℓ(S₀) ≤ e^{ρ_n} Υ_n^{>j₁}` (by (G3) every indicator is 1,
and `e^{υ_nχ²/2} ≤ e^{χ²/2} e^{jε_n}` for `χ² ≤ τ_j`). -/
theorem superset_sum_le (h : FDHyp s0 A M φ0 g0 c n p X β) {ε : Fin n → ℝ}
    (hy : ¬ IsConstVec (yraw (noiseData X β ε))) (hG : Good s0 A X β ε) (j1 : ℕ) :
    ∑ J ∈ (univ \ suppF β).powerset.filter (fun J => j1 < J.card ∧ J.card ≤ msharp n p s0),
        lr X β ε (suppF β ∪ J) (suppF β) ≤
      Real.exp (rhoN M φ0 n) * ups s0 A g0 X β ε j1 := by
  sorry

end TS
end SmcBvs
