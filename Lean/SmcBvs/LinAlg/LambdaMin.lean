import Mathlib

/-!
# Smallest eigenvalue of a real symmetric matrix

`lambdaMin C` is the infimum of the Rayleigh quotient `wᵀCw / wᵀw` over `w ≠ 0`. For a real symmetric matrix
this is its smallest eigenvalue (Courant–Fischer); the equivalence with Mathlib's
`Matrix.IsHermitian.eigenvalues` is proved in `LinAlg/LambdaMinEig.lean` (`lambdaMin_eq_min_eigenvalues`).
Used in Assumption `a:th-nec`.
-/

noncomputable section
open Matrix

namespace SmcBvs

/-- `λ_min(C) := inf_{w ≠ 0} wᵀCw / wᵀw`. -/
def lambdaMin {ι : Type*} [Fintype ι] (C : Matrix ι ι ℝ) : ℝ :=
  ⨅ w : {w : ι → ℝ // w ≠ 0}, (w.1 ⬝ᵥ C *ᵥ w.1) / (w.1 ⬝ᵥ w.1)

end SmcBvs
