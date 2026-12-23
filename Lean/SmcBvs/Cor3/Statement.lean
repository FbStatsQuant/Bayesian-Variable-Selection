import SmcBvs.Cor2.Statement
import SmcBvs.ThmM.Statement

/-!
# Corollary 3 (`cor:coef`): coefficients around the target — definitions of the Lean statement

Signed text: `Theory_work/Dept/cor3/COR3.md` Part A §1.1–§1.3 (verbatim from `phase1/PROPOSAL_FINAL.md`, SIGNED
2026-12-06 by HQ under owner delegation; REVISIT edits `REVISIT_T1.md`, `REVISIT_T3.md`), §1.5 notes 1–9, and Part B.
Manuscript: `Manuscript/jrssb_draft/sections/04_main_results.tex` (`\label{cor:coef}`, eqs. `norms`,
`normrel`), `sections/03_assumptions.tex` (A8, A9′, A10, A4–A7′); proof `appendix/A5_cor3.tex` (`\label{app:cor3}`).

Line-by-line fidelity map, deviations `D-C3-…`, non-claims and non-vacuity: `Lean/CP1_cor3.md`.

## Conventions
* **Part I** (`cor_coef_Ia`, `cor_coef_Ib`) is in the setting of Theorem 3 (`ThmM/Statement.lean`): one i.i.d.
  sequence `Z` of candidate rows with the fixed law `Q` on `(Ω, P)`, A8(a) = `FixedCandA8a`, A8(b) = `FixedCandA8b`,
  the target `(alphaC Q, betaC Q, sigma2C Q)`, candidate data `prefixData Z n ω`.
* **Part II** (`cor_coef_IIa`, `cor_coef_IIa_window`, `cor_coef_IIb`, and the transfer main `cor_coef_IIa_transfer`)
  is in the setting of Corollary 2 (`Cor2/Statement.lean`): the candidate problem is a `tr : TruthSeq` with `(tr.α n, tr.β n, tr.σ n) = (α_𝒞, β^𝒞, σ_𝒞)`,
  `tr.Px n = P_{x_𝒞}`, `tr.S0 n = S₀^𝒞`; the sample spaces `Ω n`, laws `Pstar n` and candidate data
  `DnC n : Ω n → Data n (tr.p n)` are explicit; A9′ = `CandGaussianResidual`, A10 = `Sparsity tr sC`, candidate A3–A6 =
  `Dimension`, `SubGaussian`, `NoNearCollinearity`, `BoundedSNR`; candidate A7′(a), A7′(b) = `SmallSetFloor`,
  `BetaMinAt`.
* **A posterior draw** `(S, θ_S, v)` is mapped to original units by `betaOrig D S θ` (zero off `S` and on dropped
  columns) and `sigma2Orig D v` (`Posterior/Basic.lean`). Data sets without a defined posterior (`Exceptional`) are
  failures everywhere ("the posterior probability of a bad event is read as 1").
* **Norms (eq. `norms`).** `euclidNorm` is the Euclidean norm `‖·‖₂` (Mathlib's `‖·‖` on `Fin k → ℝ` is the sup norm,
  so it is not used); `predNorm tr n δ = (δᵀ Var(x_𝒞) δ)^{1/2}` with `Var(x_𝒞) = covMat tr n`; `stdNorm tr n δ =
  (∑_j Var(x_j) δ_j²)^{1/2}` with `Var(x_j) = tr.var n j`.
* **Probabilities of data events** are outer measures `P {ω | …}`, `Pstar n {ω | …}` (Decision L-3, `D-S1`).
* **Hygiene.** No `variable` blocks, hidden instances, `[Fact …]` or `universe` declarations. Every outer binder of the
  six mains is explicit. The only instance binders are `[MeasurableSpace Ω]` (Part I, as in `thm_mis`) and
  `[∀ n, MeasurableSpace (Ω n)]` *inside* the quantified law family (Part II, as in `cor_many_*`).
-/

noncomputable section
open scoped BigOperators ENNReal Matrix
open MeasureTheory ProbabilityTheory Finset

namespace SmcBvs

/-! ## The norms of eq. `norms` -/

/-- The Euclidean norm `‖δ‖₂ = (∑_j δ_j²)^{1/2}` on `ℝ^k` (Part I). Mathlib's `‖·‖` on `Fin k → ℝ` is the sup norm, so
the Euclidean norm is written out. -/
def euclidNorm {k : ℕ} (δ : Fin k → ℝ) : ℝ := Real.sqrt (∑ j : Fin k, (δ j) ^ 2)

/-- The **prediction norm** `‖δ‖_pr = {δᵀ Var(x_𝒞) δ}^{1/2} = sd(x_𝒞ᵀ δ)` (eq. `norms`), with
`Var(x_𝒞) = covMat tr n` the population covariance under `P_{x_𝒞} = tr.Px n`. -/
def predNorm (tr : TruthSeq) (n : ℕ) (δ : Fin (tr.p n) → ℝ) : ℝ :=
  Real.sqrt (δ ⬝ᵥ covMat tr n *ᵥ δ)

/-- The **standardised coefficient norm** `‖δ‖_st = {∑_{j ∈ 𝒞} Var(x_j) δ_j²}^{1/2}` (eq. `norms`). -/
def stdNorm (tr : TruthSeq) (n : ℕ) (δ : Fin (tr.p n) → ℝ) : ℝ :=
  Real.sqrt (∑ j : Fin (tr.p n), tr.var n j * (δ j) ^ 2)

/-! ## Constants and the design quantity `φ_n(M)` of (II-a) -/

/-- The constant `C_L = 162 L²` of (II-a) ("one may take `C_L = 162 L²`"). -/
def CL (L : ℝ) : ℝ := 162 * L ^ 2

/-- `m_M := 2 s_𝒞 + ⌈C₁ M⌉`. -/
def mM (sC : ℕ) (C1 M : ℝ) : ℕ := 2 * sC + ⌈C1 * M⌉₊

/-- The family `{U : S₀^𝒞 ⊆ U ⊆ 𝒞, 1 ≤ |U| ≤ m}` over which `φ_n(M)` is a minimum. -/
def phiFamily (tr : TruthSeq) (n m : ℕ) : Finset (Finset (Fin (tr.p n))) := by
  classical exact Finset.univ.filter fun U => tr.S0 n ⊆ U ∧ 1 ≤ U.card ∧ U.card ≤ m

/-- `φ_n(M) := min{λ_min Corr(x_U) : S₀^𝒞 ⊆ U ⊆ 𝒞, 1 ≤ |U| ≤ m_M}`, evaluated at `m = m_M`. On an empty family (which
does not occur under the hypotheses of (II-a), where `m_M ≥ 1` and `|𝒞| ≥ 2`) it is `0` by convention; (II-a) asserts
`0 < φ_n(M)` explicitly. -/
def phiN (tr : TruthSeq) (n m : ℕ) : ℝ :=
  if h : (phiFamily tr n m).Nonempty then
    (phiFamily tr n m).inf' h fun U => lambdaMin (corrMat tr n U)
  else 0

/-! ## The posterior given the model -/

/-- The conditional posterior `Π(E ∣ S = S₀, D)` of a draw event: `Π(S = S₀ and E ∣ D) / Π(S = S₀ ∣ D)`, as the ratio
of the unnormalised posterior masses (`Posterior/Basic.lean`). Used only when `Π(S₀ ∣ D) > 0`. -/
def postProbCond {n p : ℕ} (D : Data n p) (S0 : Finset (Fin p)) (E : DrawEvent p) : ℝ :=
  (postNum D (fun S θ v => S = S0 ∧ E S θ v) / postNum D (fun S _ _ => S = S0)).toReal

/-! ## The main theorems

The six mains (`cor_coef_Ia`, `cor_coef_Ib`, `cor_coef_IIa_transfer`, `cor_coef_IIa`, `cor_coef_IIa_window`,
`cor_coef_IIb`) are stated and proved in `Cor3/Proof.lean`, with the CP1 headers byte for byte. -/

end SmcBvs
