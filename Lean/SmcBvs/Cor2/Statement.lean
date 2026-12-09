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

/-! ## Corollary 2(i): density and model size -/

/-- **Corollary 2(i)** (`cor:many`(i), display `cor2i`). Under A9′, A10 (`|S₀^𝒞| ≤ s_𝒞`) and candidate A3–A6, the
conclusion of Theorem 1 (`thm_th_dist`) holds for `Π(· ∣ D_n^𝒞)` with `f₀`, `S₀^𝒞`, `s_𝒞`: there are `c_H > 0`,
`M₀ ≥ 1` (depending only on `(s_𝒞, A, L, c_ψ, κ̄)`) and `C₁ > 0` (on `(s_𝒞, A, c_ψ, κ̄)` only: bound before `L`)
such that for every `M ≥ M₀` and all `n ≥ n₀(M)`,
`P*[Π{d_H(f, f₀) > ε_n or |S| > |S₀^𝒞| + C₁ M ∣ D_n^𝒞} > n^{-c_H M}] ≤ n^{-c_H M}`
(data sets without a defined posterior count as failures). -/
theorem cor_many_dist (sC : ℕ) (A cψ κbar : ℝ) (hA : 1 ≤ A) (hcψ : 0 < cψ) (hκ : 0 < κbar) :
    ∃ C1 : ℝ, 0 < C1 ∧ ∀ L : ℝ, 1 ≤ L →
    ∃ cH : ℝ, 0 < cH ∧ ∃ M0 : ℝ, 1 ≤ M0 ∧
      ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
        (Ω : ℕ → Type) [∀ n, MeasurableSpace (Ω n)]
        (Pstar : ∀ n, Measure (Ω n)) (DnC : ∀ n, Ω n → Data n (tr.p n)),
        CandGaussianResidual tr Q Ω Pstar DnC → Sparsity tr sC → Dimension tr A → SubGaussian tr L →
        NoNearCollinearity tr cψ → BoundedSNR tr κbar →
        ∀ M : ℝ, M0 ≤ M → ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
          Pstar n {ω | Exceptional (DnC n ω) ∨
              (n : ℝ) ^ (-(cH * M)) < postProb (DnC n ω) (fun S θ v => epsN M n < dH tr n (DnC n ω) S θ v ∨
                ((tr.S0 n).card : ℝ) + C1 * M < (S.card : ℝ))}
            ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M))) := by
  sorry

/-- **Corollary 2(i), threshold companion** (`cor:many`(i): "the threshold `n₀(M)` is that of Theorem 1 with the
candidate problem's index `n_{C_q M + 1}`, `C_q` computed at `s_𝒞`"), mirroring `thm_th_dist_window`: a law-free
`N : ℝ → ℕ` such that the bound holds at every `n ≥ N M` at which the candidate A4 and A5 hold on sets of at most
`(C_q M + 1) log n` candidates. (The hypotheses `hL2`, `hvar` of `thm_th_dist_window` are consequences of A9′:
`x_memLp`, `Px_eq` and `cov_nonsing`.) -/
theorem cor_many_dist_window (sC : ℕ) (A cψ κbar : ℝ) (hA : 1 ≤ A) (hcψ : 0 < cψ) (hκ : 0 < κbar) :
    ∃ C1 : ℝ, 0 < C1 ∧ ∀ L : ℝ, 1 ≤ L →
    ∃ cH : ℝ, 0 < cH ∧ ∃ M0 : ℝ, 1 ≤ M0 ∧ ∃ N : ℝ → ℕ,
      ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
        (Ω : ℕ → Type) [∀ n, MeasurableSpace (Ω n)]
        (Pstar : ∀ n, Measure (Ω n)) (DnC : ∀ n, Ω n → Data n (tr.p n)),
        CandGaussianResidual tr Q Ω Pstar DnC → Sparsity tr sC → Dimension tr A → BoundedSNR tr κbar →
        ∀ M : ℝ, M0 ≤ M → ∀ n : ℕ, N M ≤ n →
          SubGaussianAt tr L (Cq sC A * M + 1) n → NoNearCollinearityAt tr cψ (Cq sC A * M + 1) n →
          Pstar n {ω | Exceptional (DnC n ω) ∨
              (n : ℝ) ^ (-(cH * M)) < postProb (DnC n ω) (fun S θ v => epsN M n < dH tr n (DnC n ω) S θ v ∨
                ((tr.S0 n).card : ℝ) + C1 * M < (S.card : ℝ))}
            ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M))) := by
  sorry

/-! ## Corollary 2(ii): selection -/

/-- **Corollary 2(ii)** (`cor:many`(ii)), mirroring `thm_th_select` item by item for the candidate problem. Assume
A9′, A10, `|S₀^𝒞| ≥ 1` at every `n`, candidate A3–A6 and candidate A7′(a) with floor `φ ∈ (0, 1]`; fix
`C_β > C_sel(s_𝒞, A)`. `J^𝒞_n = Jsel tr φ Cβ n`, `t_{n,𝒞} = tNp n (tr.p n)`, `n_{C_q+1} = nWindow tr sC A L cψ`.
1. (a) and (b) in probability, every starting index shown: `K_ε`, `n'_ε` depend only on `ε` and the constants.
2. (a) `J^𝒞_n = ∅` ⇒ `Π(S ⊇ J^𝒞_n ∣ D_n^𝒞) = 1` on every data set with a defined posterior.
3. (b) `|PIP_j - 1{j ∈ S₀^𝒞}| ≤ 1 - Π(S₀^𝒞 ∣ D_n^𝒞)` on every data set with a defined posterior.
4. (b) `C_E`, `n_E` depending only on the constants: for `n ≥ max{n_{C_q+1}, n_β, n_E}`,
   `E*{1 - Π(S₀^𝒞 ∣ D_n^𝒞)} ≤ C_E r_n` (loss `1` off the defined posteriors; as an outer expectation, and also as
   the Bochner integral) and `P*(HPM = MPM = S₀^𝒞) ≥ 1 - 2 C_E r_n` for every tie rule. -/
theorem cor_many_select (sC : ℕ) (A L cψ κbar φ Cβ : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hκ : 0 < κbar) (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hCβ : Csel sC A < Cβ) :
    -- 1. (a) and (b) in probability, with every starting index shown
    (∀ ε : ℝ, 0 < ε → ∃ Kε : ℝ, ∃ nε : ℕ,
      ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
        (Ω : ℕ → Type) [∀ n, MeasurableSpace (Ω n)]
        (Pstar : ∀ n, Measure (Ω n)) (DnC : ∀ n, Ω n → Data n (tr.p n)),
        CandGaussianResidual tr Q Ω Pstar DnC → Sparsity tr sC → (∀ n : ℕ, 1 ≤ (tr.S0 n).card) →
        Dimension tr A → SubGaussian tr L → NoNearCollinearity tr cψ → BoundedSNR tr κbar →
        SmallSetFloor tr A φ →
        (∀ n : ℕ, max (nWindow tr sC A L cψ) nε ≤ n →
          Pstar n {ω | Exceptional (DnC n ω) ∨
              Kε * rN n < 1 - postProb (DnC n ω) (fun S _ _ => Jsel tr φ Cβ n ⊆ S)}
            ≤ ENNReal.ofReal ε ∧
          Pstar n {ω | Exceptional (DnC n ω) ∨ ∃ j ∈ Jsel tr φ Cβ n, Kε * rN n < 1 - pip (DnC n ω) j}
            ≤ ENNReal.ofReal ε) ∧
        (∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n) →
          ∀ n : ℕ, max (nWindow tr sC A L cψ) (max nβ nε) ≤ n →
            Pstar n {ω | Exceptional (DnC n ω) ∨ Kε * rN n < 1 - postModel (DnC n ω) (tr.S0 n)}
              ≤ ENNReal.ofReal ε)) ∧
    -- 2. (a): `J^𝒞_n = ∅` gives posterior probability 1 on every data set with a defined posterior
    (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), Jsel tr φ Cβ n = ∅ → ¬ Exceptional D →
      postProb D (fun S _ _ => Jsel tr φ Cβ n ⊆ S) = 1) ∧
    -- 3. (b): inclusion probabilities, on every data set with a defined posterior
    (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), ¬ Exceptional D →
      ∀ j : Fin (tr.p n), |pip D j - (if j ∈ tr.S0 n then 1 else 0)| ≤ 1 - postModel D (tr.S0 n)) ∧
    -- 4. (b): expectation bound and HPM = MPM = S₀^𝒞
    (∃ CE : ℝ, ∃ nE : ℕ,
      ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
        (Ω : ℕ → Type) [∀ n, MeasurableSpace (Ω n)]
        (Pstar : ∀ n, Measure (Ω n)) (DnC : ∀ n, Ω n → Data n (tr.p n)),
        CandGaussianResidual tr Q Ω Pstar DnC → Sparsity tr sC → (∀ n : ℕ, 1 ≤ (tr.S0 n).card) →
        Dimension tr A → SubGaussian tr L → NoNearCollinearity tr cψ → BoundedSNR tr κbar →
        SmallSetFloor tr A φ →
        ∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n) →
          ∀ n : ℕ, max (nWindow tr sC A L cψ) (max nβ nE) ≤ n →
            Integrable (fun ω => lossExact tr n (DnC n ω)) (Pstar n) ∧
            (∫ ω, lossExact tr n (DnC n ω) ∂(Pstar n) ≤ CE * rN n) ∧
            OuterExpLE (Pstar n) (fun ω => ENNReal.ofReal (lossExact tr n (DnC n ω)))
              (ENNReal.ofReal (CE * rN n)) ∧
            ∀ hpm : Ω n → Finset (Fin (tr.p n)),
              (∀ ω, ¬ Exceptional (DnC n ω) → IsHPM (DnC n ω) (hpm ω)) →
              Pstar n {ω | Exceptional (DnC n ω) ∨ hpm ω ≠ tr.S0 n ∨ mpm (DnC n ω) ≠ tr.S0 n}
                ≤ ENNReal.ofReal (2 * CE * rN n)) := by
  sorry

end SmcBvs
