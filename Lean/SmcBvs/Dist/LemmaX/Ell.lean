import SmcBvs.Dist.LemmaX.P1

/-!
# Lemma X: `ℓ(S) ≥ 0` and the product form of `ℓ(S)/ℓ(S₀)`

Moved verbatim from `Dist/LemmaX/Moment.lean` (SHORT cleanup, import pruning) so that `ThmS/FD/Frame.lean` can
use them without importing `Moment`.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory Matrix

namespace SmcBvs.LX

variable {n p : ℕ}

theorem ell_nonneg (hn : 1 ≤ n) (D : Data n p) (hsy : 0 < sy D) (S : Finset (Fin p)) : 0 ≤ ell D S := by
  have h1 := modelPrior_nonneg D S
  have h2 := b0_pos
  have h3 := QS_nonneg hn D S
  have hs2 : 0 < sy D ^ 2 := by positivity
  have h4 : 0 ≤ Qc D S := by unfold Qc; positivity
  have h5 := DS_pos D S
  have h6 : 0 < 2 * (b0 * sy D ^ 2) + Qc D S := by positivity
  unfold ell; positivity

/-- `ℓ(S)/ℓ(S₀)` in product form. -/
theorem ell_ratio_eq {D : Data n p} {S S0 : Finset (Fin p)} (h0 : 0 < modelPrior D S0)
    (hd : 0 < DS D S) (hd0 : 0 < DS D S0) (hu : 0 < 2 * (b0 * sy D ^ 2) + Qc D S)
    (hu0 : 0 < 2 * (b0 * sy D ^ 2) + Qc D S0) :
    ell D S / ell D S0 = (modelPrior D S / modelPrior D S0) * Real.sqrt (DS D S0 / DS D S) *
      ((2 * (b0 * sy D ^ 2) + Qc D S0) / (2 * (b0 * sy D ^ 2) + Qc D S)) ^ (nuPost n) := by
  unfold ell
  set a := modelPrior D S
  set a0 := modelPrior D S0
  set d := DS D S
  set d0 := DS D S0
  set u := 2 * (b0 * sy D ^ 2) + Qc D S
  set u0 := 2 * (b0 * sy D ^ 2) + Qc D S0
  have e1 : d ^ (-(1 : ℝ) / 2) = (d ^ (1 / 2 : ℝ))⁻¹ := by
    rw [show (-(1 : ℝ) / 2) = -(1 / 2) by ring, Real.rpow_neg hd.le]
  have e2 : d0 ^ (-(1 : ℝ) / 2) = (d0 ^ (1 / 2 : ℝ))⁻¹ := by
    rw [show (-(1 : ℝ) / 2) = -(1 / 2) by ring, Real.rpow_neg hd0.le]
  have e3 : u ^ (-(nuPost n)) = (u ^ (nuPost n))⁻¹ := Real.rpow_neg hu.le _
  have e4 : u0 ^ (-(nuPost n)) = (u0 ^ (nuPost n))⁻¹ := Real.rpow_neg hu0.le _
  rw [Real.sqrt_eq_rpow, Real.div_rpow hd0.le hd.le, Real.div_rpow hu0.le hu.le, e1, e2, e3, e4]
  have p1 : 0 < d ^ (1 / 2 : ℝ) := Real.rpow_pos_of_pos hd _
  have p2 : 0 < d0 ^ (1 / 2 : ℝ) := Real.rpow_pos_of_pos hd0 _
  have p3 : 0 < u ^ (nuPost n) := Real.rpow_pos_of_pos hu _
  have p4 : 0 < u0 ^ (nuPost n) := Real.rpow_pos_of_pos hu0 _
  field_simp

end SmcBvs.LX
