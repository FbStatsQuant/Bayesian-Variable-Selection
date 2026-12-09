import SmcBvs.Cor2G.Statement

/-!
# Corollary 2 (`cor:many`): many candidates with a Gaussian residual — Lean statement (CP1)

Signed text: `Theory_work/Dept/t3/THM3.md` Part A §1.3 (Corollary 2, (i) and (ii)) and §1.5 notes 6–9;
`Theory_work/Dept/t1/THM1.md` Part A §1.3 (the text of Corollary 2(i)) and Part I (`L-Δ5`). Manuscript:
`Manuscript/jrssb_draft/sections/04_main_results.tex` l.167–233 (`\label{cor:many}`), `sections/03_assumptions.tex`
(A9′, A10, A1–A7′), `sections/02_model_method.tex` (`sec:set-cand`, eq. `pseudo`); proof
`appendix/A3_thm3.tex` l.569–751 (Lemma `A3:R`, `A3:sec-cor2i`, `A3:sec-cor2ii`) and `appendix/A1_thm1.tex`
(`A1:sec:cor`).

Line-by-line fidelity map, deviations and non-claims: `Lean/CP1_cor2.md`.

## Conventions
* The candidate problem is a `tr : TruthSeq`: `tr.p n = |𝒞_n|`, `tr.Px n = P_{x_𝒞}`,
  `(tr.α n, tr.β n, tr.σ n) = (α_𝒞, β^𝒞, σ_𝒞)`, so `tr.S0 n = S₀^𝒞`, `tr.beff n j = b^𝒞_j`,
  `tNp n (tr.p n) = t_{n,𝒞}`, `Jsel tr φ Cβ n = J^𝒞_n`, and `dH tr n D S θ v = d_H(f, f₀)`.
* The probability space is explicit: at sample size `n`, `Pstar n` is `P*` on a sample space `Ω n`, and
  `DnC n : Ω n → Data n (tr.p n)` is the candidate data `D_n^𝒞` (canonically `candProjectData (𝒞_n) ∘ D_n`).
  Probabilities of data events are outer measures `Pstar n {ω | …}` (Decision L-3, D-S1); expectations are outer
  expectations `OuterExpLE` (D-S1). Data sets without a defined posterior (`Exceptional`) are failures everywhere.
* A9′ is `CandGaussianResidual` (primitive form; the best-linear-predictor characterisation of eq. `pseudo`, the
  equality `Q n = tr.rowLaw n`, `y ∈ L²` and the normal equations are consequences, proved in `Cor2/LemmaR.lean`).
  A10 is `Sparsity tr sC`; candidate A3–A6 are `Dimension`, `SubGaussian`, `NoNearCollinearity`, `BoundedSNR`;
  candidate A7′(a), A7′(b) are `SmallSetFloor`, `BetaMinAt`.
* No `variable` blocks, hidden instances, `[Fact …]` or universe parameters; every outer binder of the three main
  theorems is explicit. The sample spaces carry their σ-algebras through an instance binder
  `[∀ n, MeasurableSpace (Ω n)]` *inside* the statement (a hypothesis of the quantified family, not of the theorem).
-/

noncomputable section
open scoped BigOperators ENNReal Matrix
open MeasureTheory ProbabilityTheory Finset

namespace SmcBvs

/-! ## Candidate data and Assumption A9′ (L-09) -/

/-- The candidate data `D_n^𝒞 = ((x_{𝒞,i}, y_i))_{i ≤ n}` of a full data set `D_n`, for a candidate set
`𝒞 ⊆ {1, …, p}` given as an embedding `C : Fin |𝒞| ↪ Fin p` (the order of the candidates is immaterial). -/
def candProjectData {n pC pFull : ℕ} (C : Fin pC ↪ Fin pFull) (D : Data n pFull) : Data n pC :=
  fun i => (fun j => (D i).1 (C j), (D i).2)

/-- **A9′ (Gaussian residual given the candidates, L-09).** For a candidate set `𝒞 = 𝒞_n` fixed before the data
are seen (`tr`, `Q` are deterministic in `n`), the candidate pairs `(x_{𝒞,i}, y_i)` are i.i.d. copies of the row law
`Q n` (the law under `Pstar n` of the candidate data `DnC n` is the product `Q n ^ n`), `x_𝒞 ∈ L²` with
`Var(x_𝒞)` nonsingular, and the residual `ε_𝒞 = y - α_𝒞 - x_𝒞ᵀβ^𝒞` is `N(0, σ_𝒞²)` and independent of the whole
vector `x_𝒞`, with `σ_𝒞 > 0`. Here `(α_𝒞, β^𝒞, σ_𝒞) = (tr.α n, tr.β n, tr.σ n)` and `P_{x_𝒞} = tr.Px n`.
That these are the best linear predictor and its residual standard deviation (eq. `pseudo`) is Lemma `A3:R`(o),
proved, not assumed (`Lean/CP1_cor2.md`, D-C2). -/
structure CandGaussianResidual (tr : TruthSeq)
    (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
    (Ω : ℕ → Type) [∀ n, MeasurableSpace (Ω n)]
    (Pstar : ∀ n, Measure (Ω n))
    (DnC : ∀ n, Ω n → Data n (tr.p n)) : Prop where
  Q_prob : ∀ n, IsProbabilityMeasure (Q n)
  DnC_meas : ∀ n, Measurable (DnC n)
  law : ∀ n, (Pstar n).map (DnC n) = Measure.pi (fun _ : Fin n => Q n)
  Px_eq : ∀ n, (Q n).map Prod.fst = tr.Px n
  x_memLp : ∀ n (j : Fin (tr.p n)), MemLp (fun z : (Fin (tr.p n) → ℝ) × ℝ => z.1 j) 2 (Q n)
  cov_nonsing : ∀ n, (covMat tr n).det ≠ 0
  σ_pos : ∀ n, 0 < tr.σ n
  res_indep : ∀ n, IndepFun Prod.fst (candRes tr n) (Q n)
  res_law : ∀ n, (Q n).map (candRes tr n) = gaussianReal 0 (tr.σ n ^ 2).toNNReal

/-! The three main theorem declarations of Corollary 2 (`cor_many_dist`, `cor_many_dist_window`,
`cor_many_select`) live with byte-identical HQ-signed CP1 (`a381c143`) signatures in `SmcBvs.Cor2.Proof`
(mirroring `Cor2G/Statement.lean` + `Cor2G/Proof.lean`, `ThmD/Statement.lean` + `ThmD/Proof.lean`, and
`ThmS/Statement.lean` + `ThmS/Proof.lean`). -/

end SmcBvs
