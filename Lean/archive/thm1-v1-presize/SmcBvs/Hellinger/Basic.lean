import SmcBvs.Model.Truth
import SmcBvs.Posterior.Basic

/-!
# Hellinger distance between joint laws with a common design marginal

Paper §3, eqs. `th-dens` and `th-hell`:
`f(x,y) = φ(y; ȳʳ + (x - x̄ʳ)ᵀβ, σ²)`, `f*(x,y) = φ(y; α* + xᵀβ*, σ*²)`, densities w.r.t. `Pₓ(dx) dy`, and
`d_H(f, g) = (1 - ∫∫ √(f g) Pₓ(dx) dy)^{1/2}`.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory

namespace SmcBvs

/-- `φ(y; μ, σ²)`, the `N(μ, σ²)` density. -/
def phi (μ s2 y : ℝ) : ℝ := gaussianPDFReal μ s2.toNNReal y

/-- `d_H` between `Pₓ(dx) φ(y; m₁(x), v₁) dy` and `Pₓ(dx) φ(y; m₂(x), v₂) dy`. -/
def hellinger {q : ℕ} (Px : Measure (Fin q → ℝ)) (m₁ : (Fin q → ℝ) → ℝ) (v₁ : ℝ)
    (m₂ : (Fin q → ℝ) → ℝ) (v₂ : ℝ) : ℝ :=
  Real.sqrt (1 - (∫⁻ z, ENNReal.ofReal (Real.sqrt (phi (m₁ z.1) v₁ z.2 * phi (m₂ z.1) v₂ z.2))
    ∂(Px.prod volume)).toReal)

/-- `d_H(f, f*)` for the draw `(S, θ_S, v)` of the posterior given the data set `D` at sample size `n`. -/
def dH (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) (θ : S → ℝ) (v : ℝ) : ℝ :=
  hellinger (tr.Px n) (fittedMean D S θ) (sigma2Orig D v) (tr.trueMean n) (tr.σ n ^ 2)

/-- The rate `εₙ = √(M log n / n)` (paper eq. `th-rates`). -/
def epsN (M : ℝ) (n : ℕ) : ℝ := Real.sqrt (M * Real.log n / n)

end SmcBvs
