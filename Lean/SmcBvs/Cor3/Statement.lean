import SmcBvs.Cor2.Statement
import SmcBvs.ThmM.Statement

/-!
# Corollary 3 (`cor:coef`): coefficients around the target — Lean statement (CP1)

Signed text: `Theory_work/Dept/cor3/COR3.md` Part A §1.1–§1.3 (verbatim from `phase1/PROPOSAL_FINAL.md`, SIGNED
2026-12-06 by HQ under owner delegation; REVISIT edits `REVISIT_T1.md`, `REVISIT_T3.md`), §1.5 notes 1–9, and Part B.
Manuscript: `Manuscript/jrssb_draft/sections/04_main_results.tex` l.340–423 (`\label{cor:coef}`, eqs. `norms`,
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
  five mains is explicit. The only instance binders are `[MeasurableSpace Ω]` (Part I, as in `thm_mis`) and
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

/-! ## Part I: fixed candidates, any response law -/

/-- **Corollary 3 (I-a), consistency.** Assume A8(a). On one measurable event `Ω₀` with `P Ω₀ = 1`, chosen before `ε`
(one null set for all `ε`): eventually every candidate data set has a defined posterior, and for every fixed `ε > 0`,
`Π{‖β - β^𝒞‖₂ > ε or |σ² - σ_𝒞²| > ε ∣ D_n^𝒞} → 0`. `S₀^𝒞 = ∅` is covered. -/
theorem cor_coef_Ia (k : ℕ) {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) :
    ∃ Ω0 : Set Ω, MeasurableSet Ω0 ∧ P Ω0 = 1 ∧ ∀ ω ∈ Ω0,
      (∀ᶠ n : ℕ in Filter.atTop, ¬ Exceptional (prefixData Z n ω)) ∧
      ∀ ε : ℝ, 0 < ε →
        Filter.Tendsto
          (fun n : ℕ => postProb (prefixData Z n ω)
            (fun S θ v => ε < euclidNorm (fun j => betaOrig (prefixData Z n ω) S θ j - betaC Q j) ∨
              ε < |sigma2Orig (prefixData Z n ω) v - sigma2C Q|))
          Filter.atTop (nhds 0) := by
  sorry

/-- **Corollary 3 (I-b), rate.** Assume A8(a) and A8(b). For every deterministic sequence `a_n → ∞`,
`Π{‖β - β^𝒞‖₂ > a_n / √n ∣ D_n^𝒞} → 0` in `P`-probability: for every `η > 0`, the outer probability that the
posterior is undefined or gives this event more than `η` tends to `0`. `S₀^𝒞 = ∅` is covered. -/
theorem cor_coef_Ib (k : ℕ) {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z)
    (hA8b : FixedCandA8b Q) :
    ∀ (a : ℕ → ℝ), Filter.Tendsto a Filter.atTop Filter.atTop → ∀ η : ℝ, 0 < η →
      Filter.Tendsto
        (fun n : ℕ => P {ω | Exceptional (prefixData Z n ω) ∨
          η < postProb (prefixData Z n ω)
            (fun S θ _ => a n / Real.sqrt (n : ℝ) <
              euclidNorm (fun j => betaOrig (prefixData Z n ω) S θ j - betaC Q j))})
        Filter.atTop (nhds 0) := by
  sorry

/-! ## Part II: many candidates -/

/-- **Corollary 3 (II-a), transfer from Corollary 2(i)** (sixth main, added at HQ's CP1 ruling; A5 §"Proof of (II-a)",
Steps 1–3 and "Standardised coefficients"; the Thresholds paragraph of `cor:coef`, `04_main_results.tex` l.418–422).
Fix any constants `C₁ > 0`, `c_H`, `M > 0` and any `n`. Under A9′, A10 and candidate A3, if at this `n`
* the candidate A4 holds on the window `c = C_q(s_𝒞, A) M + 1` (true from `n_{C_q M + 1}` on, hence from `n₀(M)` on),
* `ε_n ≤ 1/(29 L²)` (true from the paper's cutoff `n_ε(M)` on),
* `m_M ≤ (C_q M + 1) log n` (true from the paper's cutoff `n_m(M)` on), and
* the display of Corollary 2(i) holds with these `C₁`, `c_H`, `M` (true from `n₀(M)` on for the constants of
  Corollary 2(i)),
then `φ_n(M) > 0` and both displays of (II-a) hold at this `n` with the same `C₁`, `c_H`, `M` and `C_L = 162 L²`.
So for arbitrary witnesses `C₁`, `c_H`, `M`, `n₀(M)` of the display of Corollary 2(i), both coefficient bounds hold
from `max{n₀(M), n_{C_q M + 1}, n_ε(M), n_m(M)}` on, where `n_{C_q M + 1}` is the onset of the candidate A4 on the window
`c = C_q M + 1`. For the witnesses of Corollary 2(i) itself, `n₀(M) ≥ n_{C_q M + 1}` (it is the threshold of Theorem 1
for the candidate problem), so this is the paper's `n₁(M) = max{n₀(M), n_ε(M), n_m(M)}`. -/
theorem cor_coef_IIa_transfer (sC : ℕ) (A L C1 cH M : ℝ) (hL : 1 ≤ L) (hC1 : 0 < C1) (hM : 0 < M) :
    ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
      (Ω : ℕ → Type) [∀ n, MeasurableSpace (Ω n)]
      (Pstar : ∀ n, Measure (Ω n)) (DnC : ∀ n, Ω n → Data n (tr.p n)),
      CandGaussianResidual tr Q Ω Pstar DnC → Sparsity tr sC → Dimension tr A →
      ∀ n : ℕ, SubGaussianAt tr L (Cq sC A * M + 1) n →
        epsN M n ≤ 1 / (29 * L ^ 2) →
        (mM sC C1 M : ℝ) ≤ (Cq sC A * M + 1) * Real.log n →
        Pstar n {ω | Exceptional (DnC n ω) ∨
            (n : ℝ) ^ (-(cH * M)) < postProb (DnC n ω) (fun S θ v => epsN M n < dH tr n (DnC n ω) S θ v ∨
              ((tr.S0 n).card : ℝ) + C1 * M < (S.card : ℝ))}
          ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M))) →
        0 < phiN tr n (mM sC C1 M) ∧
        Pstar n {ω | Exceptional (DnC n ω) ∨
            (n : ℝ) ^ (-(cH * M)) < postProb (DnC n ω) (fun S θ v =>
              CL L * tr.σ n * epsN M n <
                  predNorm tr n (fun j => betaOrig (DnC n ω) S θ j - tr.β n j) ∨
                8 * epsN M n < |sigma2Orig (DnC n ω) v / tr.σ n ^ 2 - 1| ∨
                ((tr.S0 n).card : ℝ) + C1 * M < (S.card : ℝ))}
          ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M))) ∧
        Pstar n {ω | Exceptional (DnC n ω) ∨
            (n : ℝ) ^ (-(cH * M)) < postProb (DnC n ω) (fun S θ v =>
              CL L * tr.σ n * epsN M n / Real.sqrt (phiN tr n (mM sC C1 M)) <
                  stdNorm tr n (fun j => betaOrig (DnC n ω) S θ j - tr.β n j) ∨
                8 * epsN M n < |sigma2Orig (DnC n ω) v / tr.σ n ^ 2 - 1| ∨
                ((tr.S0 n).card : ℝ) + C1 * M < (S.card : ℝ))}
          ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M))) := by
  sorry

/-- **Corollary 3 (II-a), no signal condition.** Assume A9′, A10 and candidate A3–A6 (the hypotheses of Corollary 2(i)).
With `C₁` (bound before `L`, depending only on `(s_𝒞, A, c_ψ, κ̄)`), `c_H`, `M₀` the constants of Corollary 2(i) and
`C_L = 162 L²`: for every fixed `M ≥ M₀` there is `n₁(M)` such that for all `n ≥ n₁(M)`, `φ_n(M) > 0` and
`P*[Π{‖β - β^𝒞‖_pr > C_L σ_𝒞 ε_n or |σ²/σ_𝒞² - 1| > 8 ε_n or |S| > |S₀^𝒞| + C₁ M ∣ D_n^𝒞} > n^{-c_H M}] ≤ n^{-c_H M}`,
and the same with the first clause replaced by `‖β - β^𝒞‖_st > C_L σ_𝒞 ε_n / √φ_n(M)` (standardised coefficients).
In particular (headline), `Π{‖β - β^𝒞‖_pr > C_L √M₀ σ_𝒞 √(log n / n) ∣ D_n^𝒞} → 0` in `P*`-probability. -/
theorem cor_coef_IIa (sC : ℕ) (A cψ κbar : ℝ) (hA : 1 ≤ A) (hcψ : 0 < cψ) (hκ : 0 < κbar) :
    ∃ C1 : ℝ, 0 < C1 ∧ ∀ L : ℝ, 1 ≤ L →
    ∃ cH : ℝ, 0 < cH ∧ ∃ M0 : ℝ, 1 ≤ M0 ∧
      ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
        (Ω : ℕ → Type) [∀ n, MeasurableSpace (Ω n)]
        (Pstar : ∀ n, Measure (Ω n)) (DnC : ∀ n, Ω n → Data n (tr.p n)),
        CandGaussianResidual tr Q Ω Pstar DnC → Sparsity tr sC → Dimension tr A → SubGaussian tr L →
        NoNearCollinearity tr cψ → BoundedSNR tr κbar →
        (∀ M : ℝ, M0 ≤ M → ∃ n1 : ℕ, ∀ n : ℕ, n1 ≤ n →
          0 < phiN tr n (mM sC C1 M) ∧
          Pstar n {ω | Exceptional (DnC n ω) ∨
              (n : ℝ) ^ (-(cH * M)) < postProb (DnC n ω) (fun S θ v =>
                CL L * tr.σ n * epsN M n <
                    predNorm tr n (fun j => betaOrig (DnC n ω) S θ j - tr.β n j) ∨
                  8 * epsN M n < |sigma2Orig (DnC n ω) v / tr.σ n ^ 2 - 1| ∨
                  ((tr.S0 n).card : ℝ) + C1 * M < (S.card : ℝ))}
            ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M))) ∧
          Pstar n {ω | Exceptional (DnC n ω) ∨
              (n : ℝ) ^ (-(cH * M)) < postProb (DnC n ω) (fun S θ v =>
                CL L * tr.σ n * epsN M n / Real.sqrt (phiN tr n (mM sC C1 M)) <
                    stdNorm tr n (fun j => betaOrig (DnC n ω) S θ j - tr.β n j) ∨
                  8 * epsN M n < |sigma2Orig (DnC n ω) v / tr.σ n ^ 2 - 1| ∨
                  ((tr.S0 n).card : ℝ) + C1 * M < (S.card : ℝ))}
            ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M)))) ∧
        (∀ η : ℝ, 0 < η →
          Filter.Tendsto
            (fun n : ℕ => Pstar n {ω | Exceptional (DnC n ω) ∨
              η < postProb (DnC n ω) (fun S θ _ =>
                CL L * Real.sqrt M0 * tr.σ n * rN n <
                  predNorm tr n (fun j => betaOrig (DnC n ω) S θ j - tr.β n j))})
            Filter.atTop (nhds 0)) := by
  sorry

/-- **Corollary 3 (II-a), threshold companion** (the "Thresholds" paragraph of `cor:coef`): a law-free
`N₁ : ℝ → ℕ` (covering the least `n` with `ε_n ≤ 1/(29 L²)`, the least `n` with `m_M ≤ (C_q M + 1) log n`, and the
law-free part of the threshold of Corollary 2(i)), such that the two displays of (II-a) and `φ_n(M) > 0` hold at every
`n ≥ N₁(M)` at which candidate A4 and A5 hold on the window `c = C_q(s_𝒞, A) M + 1`. This is the form of
`cor_many_dist_window`; `n₁(M) = max{N₁(M), n_{C_q M + 1}}`. -/
theorem cor_coef_IIa_window (sC : ℕ) (A cψ κbar : ℝ) (hA : 1 ≤ A) (hcψ : 0 < cψ) (hκ : 0 < κbar) :
    ∃ C1 : ℝ, 0 < C1 ∧ ∀ L : ℝ, 1 ≤ L →
    ∃ cH : ℝ, 0 < cH ∧ ∃ M0 : ℝ, 1 ≤ M0 ∧ ∃ N1 : ℝ → ℕ,
      ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
        (Ω : ℕ → Type) [∀ n, MeasurableSpace (Ω n)]
        (Pstar : ∀ n, Measure (Ω n)) (DnC : ∀ n, Ω n → Data n (tr.p n)),
        CandGaussianResidual tr Q Ω Pstar DnC → Sparsity tr sC → Dimension tr A → BoundedSNR tr κbar →
        ∀ M : ℝ, M0 ≤ M → ∀ n : ℕ, N1 M ≤ n →
          SubGaussianAt tr L (Cq sC A * M + 1) n → NoNearCollinearityAt tr cψ (Cq sC A * M + 1) n →
          0 < phiN tr n (mM sC C1 M) ∧
          Pstar n {ω | Exceptional (DnC n ω) ∨
              (n : ℝ) ^ (-(cH * M)) < postProb (DnC n ω) (fun S θ v =>
                CL L * tr.σ n * epsN M n <
                    predNorm tr n (fun j => betaOrig (DnC n ω) S θ j - tr.β n j) ∨
                  8 * epsN M n < |sigma2Orig (DnC n ω) v / tr.σ n ^ 2 - 1| ∨
                  ((tr.S0 n).card : ℝ) + C1 * M < (S.card : ℝ))}
            ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M))) ∧
          Pstar n {ω | Exceptional (DnC n ω) ∨
              (n : ℝ) ^ (-(cH * M)) < postProb (DnC n ω) (fun S θ v =>
                CL L * tr.σ n * epsN M n / Real.sqrt (phiN tr n (mM sC C1 M)) <
                    stdNorm tr n (fun j => betaOrig (DnC n ω) S θ j - tr.β n j) ∨
                  8 * epsN M n < |sigma2Orig (DnC n ω) v / tr.σ n ^ 2 - 1| ∨
                  ((tr.S0 n).card : ℝ) + C1 * M < (S.card : ℝ))}
            ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M))) := by
  sorry

/-- **Corollary 3 (II-b), under exact selection.** Assume the hypotheses of (II-a), `|S₀^𝒞| ≥ 1`, candidate A7′(a) with
floor `φ ∈ (0, 1]` and candidate A7′(b) with a fixed `C_β > C_sel(s_𝒞, A)` (the hypotheses of Corollary 2(ii)(b)).
1. (TV line) On every data set with a defined posterior that gives `S₀^𝒞` positive probability, for every set `B`,
   `|Π(β ∈ B ∣ D) - Π(β ∈ B ∣ S = S₀^𝒞, D)| ≤ 1 - Π(S₀^𝒞 ∣ D)`.
2. `1 - Π(S₀^𝒞 ∣ D_n^𝒞) = O_P(r_n)`, read as in Corollary 2(ii) item 1 (starting index
   `max{n_{C_q+1}, n_β, n'_ε}`).
3. There is `R_n = R tr n (D_n^𝒞) ≥ 0` with `Π{‖β - β^𝒞‖_st > M σ_𝒞 / √n ∣ D} ≤ {1 - Π(S₀^𝒞 ∣ D)} + R_n / M²` for every
   `M > 0` on every data set with a defined posterior, and `R_n = O_P(1)` (`K_R`, `n_R` law-free, starting index
   `max{n_{C_q+1}, n_R}`).
4. For every deterministic `a_n → ∞`, `Π{‖β - β^𝒞‖_st > a_n σ_𝒞 / √n ∣ D_n^𝒞} → 0` and
   `Π{‖β - β^𝒞‖_pr > a_n σ_𝒞 / √n ∣ D_n^𝒞} → 0` in `P*`-probability, with law-free `n₀` and starting index
   `max{n_{C_q+1}, n_β, n₀}`. -/
theorem cor_coef_IIb (sC : ℕ) (A L cψ κbar φ Cβ : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hκ : 0 < κbar) (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hCβ : Csel sC A < Cβ) :
    -- 1. total-variation line, on every data set with a defined posterior giving `S₀^𝒞` positive mass
    (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), ¬ Exceptional D → 0 < postModel D (tr.S0 n) →
      ∀ B : Set (Fin (tr.p n) → ℝ),
        |postProb D (fun S θ _ => betaOrig D S θ ∈ B) -
            postProbCond D (tr.S0 n) (fun S θ _ => betaOrig D S θ ∈ B)|
          ≤ 1 - postModel D (tr.S0 n)) ∧
    -- 2. `1 - Π(S₀^𝒞 ∣ D_n^𝒞) = O_P(r_n)`
    (∀ ε : ℝ, 0 < ε → ∃ Kε : ℝ, ∃ nε : ℕ,
      ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
        (Ω : ℕ → Type) [∀ n, MeasurableSpace (Ω n)]
        (Pstar : ∀ n, Measure (Ω n)) (DnC : ∀ n, Ω n → Data n (tr.p n)),
        CandGaussianResidual tr Q Ω Pstar DnC → Sparsity tr sC → (∀ n : ℕ, 1 ≤ (tr.S0 n).card) →
        Dimension tr A → SubGaussian tr L → NoNearCollinearity tr cψ → BoundedSNR tr κbar →
        SmallSetFloor tr A φ →
        ∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n) →
          ∀ n : ℕ, max (nWindow tr sC A L cψ) (max nβ nε) ≤ n →
            Pstar n {ω | Exceptional (DnC n ω) ∨ Kε * rN n < 1 - postModel (DnC n ω) (tr.S0 n)}
              ≤ ENNReal.ofReal ε) ∧
    -- 3. the Markov remainder `R_n = O_P(1)`
    (∃ R : ∀ (tr : TruthSeq) (n : ℕ), Data n (tr.p n) → ℝ,
      (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), 0 ≤ R tr n D) ∧
      (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), ¬ Exceptional D → 0 < tr.σ n →
        ∀ M : ℝ, 0 < M →
          postProb D (fun S θ _ => M * tr.σ n / Real.sqrt (n : ℝ) <
              stdNorm tr n (fun j => betaOrig D S θ j - tr.β n j))
            ≤ (1 - postModel D (tr.S0 n)) + R tr n D / M ^ 2) ∧
      (∀ ε : ℝ, 0 < ε → ∃ KR : ℝ, ∃ nR : ℕ,
        ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
          (Ω : ℕ → Type) [∀ n, MeasurableSpace (Ω n)]
          (Pstar : ∀ n, Measure (Ω n)) (DnC : ∀ n, Ω n → Data n (tr.p n)),
          CandGaussianResidual tr Q Ω Pstar DnC → Sparsity tr sC → (∀ n : ℕ, 1 ≤ (tr.S0 n).card) →
          Dimension tr A → SubGaussian tr L → NoNearCollinearity tr cψ → BoundedSNR tr κbar →
          SmallSetFloor tr A φ →
          ∀ n : ℕ, max (nWindow tr sC A L cψ) nR ≤ n →
            Pstar n {ω | Exceptional (DnC n ω) ∨ KR < R tr n (DnC n ω)} ≤ ENNReal.ofReal ε)) ∧
    -- 4. convergence in `P*`-probability for every deterministic `a_n → ∞`, both norms
    (∀ (a : ℕ → ℝ), Filter.Tendsto a Filter.atTop Filter.atTop → ∀ η : ℝ, 0 < η →
      ∀ ε : ℝ, 0 < ε → ∃ n0 : ℕ,
      ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
        (Ω : ℕ → Type) [∀ n, MeasurableSpace (Ω n)]
        (Pstar : ∀ n, Measure (Ω n)) (DnC : ∀ n, Ω n → Data n (tr.p n)),
        CandGaussianResidual tr Q Ω Pstar DnC → Sparsity tr sC → (∀ n : ℕ, 1 ≤ (tr.S0 n).card) →
        Dimension tr A → SubGaussian tr L → NoNearCollinearity tr cψ → BoundedSNR tr κbar →
        SmallSetFloor tr A φ →
        ∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n) →
          ∀ n : ℕ, max (nWindow tr sC A L cψ) (max nβ n0) ≤ n →
            Pstar n {ω | Exceptional (DnC n ω) ∨
                η < postProb (DnC n ω) (fun S θ _ => a n * tr.σ n / Real.sqrt (n : ℝ) <
                  stdNorm tr n (fun j => betaOrig (DnC n ω) S θ j - tr.β n j))}
              ≤ ENNReal.ofReal ε ∧
            Pstar n {ω | Exceptional (DnC n ω) ∨
                η < postProb (DnC n ω) (fun S θ _ => a n * tr.σ n / Real.sqrt (n : ℝ) <
                  predNorm tr n (fun j => betaOrig (DnC n ω) S θ j - tr.β n j))}
              ≤ ENNReal.ofReal ε) := by
  sorry

end SmcBvs
