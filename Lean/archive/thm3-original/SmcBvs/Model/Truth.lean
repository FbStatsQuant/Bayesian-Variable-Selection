import SmcBvs.Model.Data

/-!
# The truth, the population moments of the design, and the law of the data

Paper §3 (`sec:theory-setting`, eq. `th-truth`, eq. `th-beff`) and Assumption `a:th-gl`.

A sequence of problems indexed by the sample size `n`: `p n` raw predictors, a design law `Px n` on `ℝ^{p n}`,
true intercept `α n`, coefficients `β n` and noise standard deviation `σ n`. All of them may depend on `n`
(paper §3: "Both `p` and the law of `(x, yʳ)` may depend on `n`").
-/

noncomputable section
open scoped BigOperators ENNReal NNReal
open MeasureTheory ProbabilityTheory Finset

namespace SmcBvs

/-- The truth along the sequence `n ↦ (p, Pₓ, α*, β*, σ*)`. `Px n` is a law (a probability measure). -/
structure TruthSeq where
  /-- number of raw predictors `p = p_raw` at sample size `n` -/
  p : ℕ → ℕ
  /-- the law `Pₓ` of a design row `x ∈ ℝ^p` -/
  Px : (n : ℕ) → Measure (Fin (p n) → ℝ)
  /-- `Pₓ` is a probability measure -/
  Px_prob : ∀ n, IsProbabilityMeasure (Px n)
  /-- true intercept `α*` -/
  α : ℕ → ℝ
  /-- true coefficients `β*` -/
  β : (n : ℕ) → Fin (p n) → ℝ
  /-- true noise standard deviation `σ*` (so the noise variance is `σ*²`) -/
  σ : ℕ → ℝ

namespace TruthSeq

variable (T : TruthSeq) (n : ℕ)

attribute [instance] TruthSeq.Px_prob

/-- The true model `S₀ = supp β*`. -/
def S0 : Finset (Fin (T.p n)) := by classical exact univ.filter fun j => T.β n j ≠ 0

/-- Population mean `E x_j`. -/
def mean (j : Fin (T.p n)) : ℝ := ∫ x, x j ∂(T.Px n)

/-- Population variance `Var(x_j)`. -/
def var (j : Fin (T.p n)) : ℝ := variance (fun x : Fin (T.p n) → ℝ => x j) (T.Px n)

/-- Population standard deviation `sd(x_j)`. -/
def sd (j : Fin (T.p n)) : ℝ := Real.sqrt (T.var n j)

/-- The standardised predictor `ζ_j = (x_j - E x_j) / sd(x_j)` (paper §3). -/
def zeta (j : Fin (T.p n)) (x : Fin (T.p n) → ℝ) : ℝ := (x j - T.mean n j) / T.sd n j

/-- The linear combination `wᵀζ` as a function of the design row. -/
def wz (w : Fin (T.p n) → ℝ) (x : Fin (T.p n) → ℝ) : ℝ := ∑ j, w j * T.zeta n j x

/-- Population correlation `Corr(x_j, x_k) = Cov(x_j, x_k) / (sd(x_j) sd(x_k))`. -/
def corr (j k : Fin (T.p n)) : ℝ :=
  (∫ x, (x j - T.mean n j) * (x k - T.mean n k) ∂(T.Px n)) / (T.sd n j * T.sd n k)

/-- The standardised effect `b_j = |β*_j| sd(x_j) / σ*` (paper eq. `th-beff`). -/
def beff (j : Fin (T.p n)) : ℝ := |T.β n j| * T.sd n j / T.σ n

/-- The true regression mean `α* + xᵀβ*`. -/
def trueMean (x : Fin (T.p n) → ℝ) : ℝ := T.α n + ∑ j, x j * T.β n j

/-- Law of one row `(x, yʳ)` under eq. `th-truth`: `x ∼ Pₓ`, `ε ∼ N(0, σ*²)` independent of `x`,
`yʳ = α* + xᵀβ* + ε`. -/
def rowLaw : Measure ((Fin (T.p n) → ℝ) × ℝ) :=
  ((T.Px n).prod (gaussianReal 0 (T.σ n ^ 2).toNNReal)).map fun z => (z.1, T.trueMean n z.1 + z.2)

/-- The law of the data under `a:th-gl`: the `n` rows are independent copies of `(x, yʳ)`. -/
def iidLaw : Measure (Data n (T.p n)) := Measure.pi fun _ : Fin n => T.rowLaw n

end TruthSeq

end SmcBvs
