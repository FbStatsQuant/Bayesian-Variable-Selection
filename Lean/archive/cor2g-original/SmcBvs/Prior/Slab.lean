import SmcBvs.Model.Data

/-!
# The slab and the variance prior

Paper §2, eq. `slab` and the variance prior:
* `θ_S | S, v ∼ N_{|S|}(0, n v (G_S + I)⁻¹)`, with `G_S = X_Sᵀ X_S` the Gram matrix of the standardised columns;
* `v ∼ IG(a₀, b₀)`, density `b₀^{a₀}/Γ(a₀) v^{-a₀-1} e^{-b₀/v}` on `v > 0`, with `a₀ = b₀ = 0.01`.

The slab is given by its Lebesgue density on `ℝ^S`:
`(2π)^{-|S|/2} det(n v (G_S+I)⁻¹)^{-1/2} exp(-θᵀ(G_S+I)θ/(2nv))`, and
`det(n v (G_S+I)⁻¹)^{-1/2} = det(G_S+I)^{1/2} (nv)^{-|S|/2}`.
-/

noncomputable section
open scoped BigOperators
open Finset Matrix

namespace SmcBvs

variable {n p : ℕ}

/-- `a₀ = 0.01`. -/
def a0 : ℝ := 0.01
/-- `b₀ = 0.01`. -/
def b0 : ℝ := 0.01

/-- The Gram matrix `G_S = X_Sᵀ X_S` of the standardised columns in `S`. -/
def gram (D : Data n p) (S : Finset (Fin p)) : Matrix S S ℝ :=
  Matrix.of fun j k => ∑ i, Xstd D i j * Xstd D i k

/-- The slab density of `θ_S ∼ N(0, n v (G_S + I)⁻¹)` on `ℝ^S` (`v > 0`). -/
def slabDens (D : Data n p) (S : Finset (Fin p)) (v : ℝ) (θ : S → ℝ) : ℝ :=
  (2 * Real.pi) ^ (-(S.card : ℝ) / 2) * Real.sqrt (gram D S + 1).det
    * ((n : ℝ) * v) ^ (-(S.card : ℝ) / 2)
    * Real.exp (-(θ ⬝ᵥ (gram D S + 1) *ᵥ θ) / (2 * n * v))

/-- The inverse-gamma density `IG(a, b)`: `b^a / Γ(a) v^{-a-1} e^{-b/v}` for `v > 0`, and `0` otherwise. -/
def igDens (a b v : ℝ) : ℝ :=
  if 0 < v then b ^ a / Real.Gamma a * v ^ (-a - 1) * Real.exp (-b / v) else 0

end SmcBvs
