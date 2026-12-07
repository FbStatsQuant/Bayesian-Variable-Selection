import SmcBvs.Model.Truth
import SmcBvs.LinAlg.LambdaMin

/-!
# Assumptions `a:th-gl` … `a:th-bs`

Paper §3.2 (`sec:theory-assumptions`), branch `writing/main` at 954a81f1, `03_theory.tex` l.98–224, with `a:th-bs` as
edited by LOCK v1.1 (`dept/theory` 5fdaaad4, `LOCKED_STATEMENTS.md` l.110; paper package `lock_03.diff`). Each
assumption is one `structure` (a `Prop`), taken as an explicit hypothesis by the main theorem. The fixed constants
`s, A, L, c_ψ, κ̄` are parameters of the structures. "Sparse-set" assumptions (`a:th-subg`, `a:th-nec`) are in the
paper's form: for every fixed `c > 0` there is `n_c` such that for `n ≥ n_c` they hold on all sets of at most
`c log n` predictors, with constants that do not depend on `c`.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset

namespace SmcBvs

/-- **`a:th-gl` (Gaussian linear model).** The pairs `(x_i, yʳ_i)`, `i = 1..n`, are independent copies of
`(x, yʳ)`, and `yʳ = α* + xᵀβ* + ε` with `ε ∼ N(0, σ*²)` independent of `x` and `σ*² > 0`
(`α*, β*, σ*, Pₓ` may depend on `n`). `P n` is the law `P*` of the data at sample size `n`. -/
structure GaussianLinearModel (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))) : Prop where
  σ_pos : ∀ n, 0 < tr.σ n
  law : ∀ n, P n = tr.iidLaw n

/-- **`a:th-sparse` (Sparsity).** `s₀ = |supp β*| ≤ s` for a fixed integer `s ≥ 0`. -/
structure Sparsity (tr : TruthSeq) (s : ℕ) : Prop where
  card_S0_le : ∀ n, (tr.S0 n).card ≤ s

/-- **`a:th-dim` (Dimension).** `2 ≤ p ≤ n^A` for a fixed `A ≥ 1`. Required for `n ≥ 2` (at `n = 1` the
display is unsatisfiable: `n^A = 1 < 2`); see `CP1.md`, deviation D1. -/
structure Dimension (tr : TruthSeq) (A : ℝ) : Prop where
  bounds : ∀ n : ℕ, 2 ≤ n → 2 ≤ tr.p n ∧ (tr.p n : ℝ) ≤ (n : ℝ) ^ A

/-- **`a:th-subg` (Sub-Gaussian predictors).** Every predictor has positive finite variance. There is a fixed
`L ≥ 1` such that, for every fixed `c > 0`, there is `n_c` with
`E exp(t wᵀζ) ≤ exp{L² t² Var(wᵀζ) / 2}` for all `n ≥ n_c`, every `t ∈ ℝ` and every `w ∈ ℝ^p` supported on a set
of at most `c log n` predictors. (`E exp` is the lower Lebesgue integral, so it is `∞` when not integrable.) -/
structure SubGaussian (tr : TruthSeq) (L : ℝ) : Prop where
  memLp_two : ∀ n j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)
  var_pos : ∀ n j, 0 < tr.var n j
  mgf_le : ∀ c : ℝ, 0 < c → ∃ nc : ℕ, ∀ n : ℕ, nc ≤ n → ∀ (t : ℝ) (w : Fin (tr.p n) → ℝ),
    (#{j | w j ≠ 0} : ℝ) ≤ c * Real.log n →
    ∫⁻ x, ENNReal.ofReal (Real.exp (t * tr.wz n w x)) ∂(tr.Px n)
      ≤ ENNReal.ofReal (Real.exp (L ^ 2 * t ^ 2 * variance (tr.wz n w) (tr.Px n) / 2))

/-- The population correlation matrix `Corr(x_T)` of the predictors in `T`. -/
def corrMat (tr : TruthSeq) (n : ℕ) (T : Finset (Fin (tr.p n))) : Matrix T T ℝ :=
  Matrix.of fun j k => tr.corr n j k

/-- **`a:th-nec` (No near-exact collinearity).** There is a fixed `c_ψ > 0` such that, for every fixed `c > 0`,
there is `n_c` with `n λ_min{Corr(x_T)} ≥ c_ψ` for all `n ≥ n_c` and every nonempty set `T` of at most `c log n`
predictors. -/
structure NoNearCollinearity (tr : TruthSeq) (cψ : ℝ) : Prop where
  lmin_ge : ∀ c : ℝ, 0 < c → ∃ nc : ℕ, ∀ n : ℕ, nc ≤ n → ∀ T : Finset (Fin (tr.p n)),
    T.Nonempty → (T.card : ℝ) ≤ c * Real.log n → cψ ≤ n * lambdaMin (corrMat tr n T)

/-- The signal `xᵀβ*` as a function of the design row (`= trueMean − α*`). -/
def TruthSeq.signal (tr : TruthSeq) (n : ℕ) (x : Fin (tr.p n) → ℝ) : ℝ := ∑ j, x j * tr.β n j

/-- **`a:th-bs` (Bounded signal-to-noise ratio; LOCK v1.1).** There is a fixed `κ̄ > 0` with
`Var(xᵀβ*) ≤ κ̄ σ*²`. (`evariance` is the extended-real variance, `∞` when `xᵀβ*` is not square integrable, so
the field says exactly what the lock says; the label `a:th-bs` is kept, as in the paper package.) -/
structure BoundedSNR (tr : TruthSeq) (κbar : ℝ) : Prop where
  var_le : ∀ n, evariance (tr.signal n) (tr.Px n) ≤ ENNReal.ofReal (κbar * tr.σ n ^ 2)

end SmcBvs
