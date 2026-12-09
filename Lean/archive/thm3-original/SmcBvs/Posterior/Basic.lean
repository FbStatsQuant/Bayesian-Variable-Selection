import SmcBvs.Prior.ModelPrior
import SmcBvs.Prior.Slab

/-!
# The exact posterior

Paper §2 (`sec:model-prior`, eqs. `lik`, `slab`, `posterior`) and §3 ("The posterior").

The posterior of `(S, θ_S, v)` on the standardised scale is defined by Bayes' formula from the prior
(model prior `π` on `Ω`, slab, `IG(a₀, b₀)`) and the working likelihood `y | S, θ_S, v ∼ N_n(X_S θ_S, v I_n)`:
for an event `E`,
`Π(E | Dₙ) = Σ_{S∈Ω} ∫_{v>0} ∫_{ℝ^S} 1_E · π(S) slab(θ) IG(v) lik(y | S, θ, v) dθ dv  /  (same with E = everything)`.
This is the paper's exact posterior (the closed forms eqs. `condpost`, `marglik` are consequences, proved in
`Posterior/Conjugacy.lean` at CP2). The posterior is used only on non-exceptional data sets.

A draw maps to the original units by `β_j = s_y θ_j / d_j` (`j ∈ S`, zero elsewhere), `σ² = s_y² v`, intercept
`ȳʳ - x̄ʳᵀβ` (paper §2, "Standardisation").
-/

noncomputable section
open scoped BigOperators ENNReal
open Finset MeasureTheory

namespace SmcBvs

variable {n p : ℕ}

/-- `(X_S θ)_i = ∑_{j∈S} X_{ij} θ_j` on the standardised scale. -/
def XSθ (D : Data n p) (S : Finset (Fin p)) (θ : S → ℝ) (i : Fin n) : ℝ := ∑ j : S, Xstd D i j * θ j

/-- The working likelihood `N_n(X_S θ, v I_n)` at the standardised response `y` (eq. `lik`). -/
def lik (D : Data n p) (S : Finset (Fin p)) (θ : S → ℝ) (v : ℝ) : ℝ :=
  (2 * Real.pi * v) ^ (-(n : ℝ) / 2) * Real.exp (-(∑ i, (ystd D i - XSθ D S θ i) ^ 2) / (2 * v))

/-- Prior density times likelihood of `(S, θ_S, v)`. -/
def joint (D : Data n p) (S : Finset (Fin p)) (θ : S → ℝ) (v : ℝ) : ℝ :=
  modelPrior D S * slabDens D S v θ * igDens a0 b0 v * lik D S θ v

/-- An event about a posterior draw `(S, θ_S, v)` on the standardised scale. -/
abbrev DrawEvent (p : ℕ) := (S : Finset (Fin p)) → (S → ℝ) → ℝ → Prop

open Classical in
/-- Unnormalised posterior mass of an event: `Σ_{S∈Ω} ∫_{v>0} ∫_{ℝ^S} 1_E · prior · likelihood`. -/
def postNum (D : Data n p) (E : DrawEvent p) : ℝ≥0∞ :=
  ∑ S ∈ Omega D, ∫⁻ v in Set.Ioi (0 : ℝ), ∫⁻ θ : S → ℝ,
    if E S θ v then ENNReal.ofReal (joint D S θ v) else 0

/-- The exact posterior probability `Π(E | Dₙ)` (Bayes' formula). -/
def postProb (D : Data n p) (E : DrawEvent p) : ℝ :=
  (postNum D E / postNum D fun _ _ _ => True).toReal

/-- Coefficients of a draw in the original units: `β_j = s_y θ_j / d_j` on `S`, zero elsewhere. -/
def betaOrig (D : Data n p) (S : Finset (Fin p)) (θ : S → ℝ) (j : Fin p) : ℝ :=
  if h : j ∈ S then sy D * θ ⟨j, h⟩ / dcol D j else 0

/-- Variance of a draw in the original units: `σ² = s_y² v`. -/
def sigma2Orig (D : Data n p) (v : ℝ) : ℝ := sy D ^ 2 * v

/-- Conditional mean of the fitted law of a draw: `ȳʳ + (x - x̄ʳ)ᵀβ` (paper eq. `th-dens`). -/
def fittedMean (D : Data n p) (S : Finset (Fin p)) (θ : S → ℝ) (x : Fin p → ℝ) : ℝ :=
  ybar D + ∑ j, (x j - xbar D j) * betaOrig D S θ j

end SmcBvs
