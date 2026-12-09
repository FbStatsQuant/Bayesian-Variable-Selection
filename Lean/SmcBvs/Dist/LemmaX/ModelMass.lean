import SmcBvs.Posterior.Basic
import SmcBvs.Prior.ModelPrior

/-!
# Lemma X: per-model slices of the posterior numerator (`modelMass`, `postNum_eq_sum`)

Moved verbatim from `Dist/LemmaX/CondLaw.lean` (SHORT cleanup, import pruning) so that `P1` (and Theorem 2) do not
import `CondLaw` and `Noise`.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory Matrix

namespace SmcBvs.LX

variable {n p : ℕ}

open Classical in
/-- The slice of the posterior numerator at the model `S`: `∫_{v>0}∫_θ 1_E · joint` (so that
`postNum D E = ∑_{S ∈ Ω} modelMass D S E`, by `rfl`). -/
def modelMass (D : Data n p) (S : Finset (Fin p)) (E : DrawEvent p) : ℝ≥0∞ :=
  ∫⁻ v in Set.Ioi (0 : ℝ), ∫⁻ θ : S → ℝ, if E S θ v then ENNReal.ofReal (joint D S θ v) else 0

theorem postNum_eq_sum (D : Data n p) (E : DrawEvent p) :
    postNum D E = ∑ S ∈ Omega D, modelMass D S E := rfl

end SmcBvs.LX
