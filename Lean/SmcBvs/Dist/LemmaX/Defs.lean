import SmcBvs.Design.LDes
import SmcBvs.Hellinger.Reduction
import SmcBvs.Posterior.ClosedForm
import SmcBvs.Probability.Gaussian

/-!
# Lemma X: the lead-fixed definitions `noiseData`, `suppF`, `badX`

Moved verbatim from `Dist/LemmaX.lean` (CP3 X0) so that the sub-lemma files under `Dist/LemmaX/` can import
them without a cycle (`Dist/LemmaX.lean` imports all of them). See the module docstring of
`Dist/LemmaX.lean` for the statement and its conventions.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory

namespace SmcBvs

variable {n p : ℕ}

/-- Fixed-design data with zero intercept and the given noise: row `i` is `(Xᵢ, Xᵢᵀβ + εᵢ)`. -/
def noiseData (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) : Data n p :=
  fun i => (X i, ∑ j, X i j * β j + ε i)

/-- The support `supp β` as a finset. -/
def suppF (β : Fin p → ℝ) : Finset (Fin p) := by classical exact Finset.univ.filter fun j => β j ≠ 0

/-- The bad set of Lemma X (unit noise) for a standardised draw `(S, θ, v)`:
`‖μ̂ − μ‖² > C t`, or `|s_y² v − 1| > C √(t/n)`, or `|S| > s₀ + ⌈C′ t / log n⌉`. -/
def badX (D : Data n p) (β : Fin p → ℝ) (s0 : ℕ) (C C' t : ℝ) : DrawEvent p :=
  fun S θ v => C * t < ∑ i, (fitCent D S θ i - muVec D β i) ^ 2 ∨
    C * Real.sqrt (t / n) < |sigma2Orig D v - 1| ∨
    s0 + ⌈C' * t / Real.log n⌉₊ < S.card

end SmcBvs
