import Mathlib
import SmcBvs.Hellinger.Basic

/-!
# L-HELL: the centred means `centMean`, `fitCent`

Moved verbatim from `Hellinger/Reduction.lean` (SHORT cleanup, T2 handoff item 4) so that `Dist/LemmaX/Defs.lean`
(on Theorem 2's path, for `badX`) does not import the Hellinger reduction. Names unchanged.
-/

noncomputable section
open MeasureTheory ProbabilityTheory Real
namespace SmcBvs

section HId
variable {n p : ℕ}

/-- `(C Xʳ c)_i = ∑_j (x_ij - x̄_j) c_j`. -/
def centMean (D : Data n p) (c : Fin p → ℝ) (i : Fin n) : ℝ := ∑ j, (xcol D j i - xbar D j) * c j

/-- `μ̂ = s_y X_S θ` (fitted centred mean, response scale). -/
def fitCent (D : Data n p) (S : Finset (Fin p)) (θ : S → ℝ) (i : Fin n) : ℝ := sy D * XSθ D S θ i

end HId

end SmcBvs
