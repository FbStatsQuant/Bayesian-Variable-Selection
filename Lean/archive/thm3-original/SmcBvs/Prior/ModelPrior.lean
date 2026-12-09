import SmcBvs.Model.Data

/-!
# The model prior and the model space

Paper §2, eq. `space` and eq. `modelprior`. The prior is placed on the retained columns: `p` there is
`p_ret` (paper §2: "From here on ... `p` denotes the number of retained predictors").

* `Ω := {S ⊆ [p] : |S| ≤ K}`, `K := min(p, ⌊n/2⌋)`;
* `π(S) = ϖ(|S|)`, `ϖ(k) := w(k) / ∑_{k'=0}^{K} C(p,k') w(k')`, `w(k) := 1 / (2 C(2p-1, k))`.
-/

noncomputable section
open scoped BigOperators
open Finset

namespace SmcBvs

/-- `w(k) = 1 / (2 binom(2p-1, k))`, the `BB(1,p)` mass of one model of size `k` before the cap. -/
def wPrior (p k : ℕ) : ℝ := 1 / (2 * (Nat.choose (2 * p - 1) k : ℝ))

/-- The size cap `K = min(p, ⌊n/2⌋)`. -/
def capK (n p : ℕ) : ℕ := min p (n / 2)

/-- `ϖ(k) = w(k) / ∑_{k'=0}^{K} binom(p,k') w(k')`: prior mass of one model of size `k` in `Ω`. -/
def varpi (n p k : ℕ) : ℝ :=
  wPrior p k / ∑ k' ∈ range (capK n p + 1), (Nat.choose p k' : ℝ) * wPrior p k'

variable {n p : ℕ}

open Classical in
/-- The model space `Ω` of a data set: subsets of the retained columns with at most `K = min(p_ret, ⌊n/2⌋)`
elements. -/
def Omega (D : Data n p) : Finset (Finset (Fin p)) :=
  (retained D).powerset.filter fun S => S.card ≤ capK n (pret D)

/-- The model prior `π(S) = ϖ(|S|)` (with `p = p_ret`), for `S ∈ Ω`. -/
def modelPrior (D : Data n p) (S : Finset (Fin p)) : ℝ := varpi n (pret D) S.card

end SmcBvs
