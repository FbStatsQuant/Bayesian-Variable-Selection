import Mathlib

/-!
# Lemma T: distribution-free sample-to-population transfer (W3-DIST `work/B_transfer/T.md`)

Source: `Theory_work/Wave3/W3-DIST/STATEMENT.md` §3 "Lemma T" and its proof `work/B_transfer/T.md` (§T.0–§T.4):
for `x₁, …, x_n` i.i.d. from **any** Borel probability `ν` on `ℝ^P`, `1 ≤ d ≤ min(P, n − 1)` and `δ ∈ (0, 1)`, with
probability at least `1 − δ`, simultaneously for all `a ∈ ℝ`, `c > 0` and `u ∈ ℝ^P` with `|supp u| ≤ d`,
`E_x min{1, (a + uᵀx)²/c} ≤ 2 n⁻¹ Σᵢ min{1, (a + uᵀxᵢ)²/c} + η²ₙ(d, δ)`,
`η²ₙ(d, δ) = (4/n)[d log(eP/d) + 2(d + 1) log(2en/(d + 1)) + log(4/δ)]`.

Lean form (lead-fixed statement, CP3): the bad set is measured by the outer measure of `ν^{⊗n}` (the D3
convention; no measurability side condition). T.md proves the bound `δ/2`; the statement keeps the cited `δ`.

Route (T.md): (T1) Cantelli, (T2) Hoeffding for Rademacher sums, (T3) binomial sums, (T4) Sauer–Shelah
(Mathlib `Finset.card_shatterer_le_sum_vcDim`), (T5) VC dimension of open half-spaces ≤ d + 1 (Dudley/Radon);
Lemma T-G growth function; Proposition R (ghost sample + random swaps) on the countable rational class `𝒜₀`;
Steps 2–5 (real thresholds by monotone limits, layer cake, rational-to-real approximation, all supports).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory

namespace SmcBvs

/-- The truncated loss `g_{a,u,c}(x) = min{1, (a + uᵀx)²/c}` (T.md §T.0). -/
def gLoss {P : ℕ} (a : ℝ) (u : Fin P → ℝ) (c : ℝ) (x : Fin P → ℝ) : ℝ :=
  min 1 ((a + u ⬝ᵥ x) ^ 2 / c)

/-- The remainder `η²ₙ(d, δ) = (4/n)[d log(eP/d) + 2(d + 1) log(2en/(d + 1)) + log(4/δ)]`. -/
def etaSq (P n d : ℕ) (δ : ℝ) : ℝ :=
  4 / n * ((d : ℝ) * Real.log (Real.exp 1 * P / d)
    + 2 * ((d : ℝ) + 1) * Real.log (2 * Real.exp 1 * n / ((d : ℝ) + 1)) + Real.log (4 / δ))

/-- The bad set of Lemma T: some `(a, c, u)` with `c > 0`, `|supp u| ≤ d` violates the transfer inequality. -/
def transferBad {P : ℕ} (ν : Measure (Fin P → ℝ)) (n d : ℕ) (δ : ℝ) : Set (Fin n → Fin P → ℝ) :=
  {X | ∃ (a c : ℝ) (u : Fin P → ℝ), 0 < c ∧ (Finset.univ.filter fun j => u j ≠ 0).card ≤ d ∧
    2 * ((∑ i, gLoss a u c (X i)) / n) + etaSq P n d δ < ∫ x, gLoss a u c x ∂ν}

/-- **Lemma T** (`STATEMENT.md` §3; T.md §T.0–§T.4). -/
theorem lemmaT {P n d : ℕ} (ν : Measure (Fin P → ℝ)) [IsProbabilityMeasure ν]
    (hd1 : 1 ≤ d) (hdP : d ≤ P) (hdn : d + 1 ≤ n) {δ : ℝ} (hδ0 : 0 < δ) (hδ1 : δ < 1) :
    (Measure.pi fun _ : Fin n => ν) (transferBad ν n d δ) ≤ ENNReal.ofReal δ := by
  sorry

end SmcBvs
