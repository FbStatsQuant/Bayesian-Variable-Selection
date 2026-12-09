import SmcBvs.Cor2.Statement
import SmcBvs.Cor2G.DetFacts
import SmcBvs.Cor2G.RefAndTransfer
import SmcBvs.ThmS.Summaries

/-!
# Corollary 2 (`cor:many`): Lemma `A3:R` — the candidate problem (W2-LemmaR)

Paper: `Manuscript/jrssb_draft/appendix/A3_thm3.tex` l.574–667 (Lemma `A3:R`, parts (o), (a)–(d) and the positive
half of (e)); `appendix/A1_thm1.tex` (`A1:sec:cor`, items 1–2).

Every statement here is a consequence of A9′ (`CandGaussianResidual`, `Cor2/Statement.lean`); nothing is assumed.

* **(o) The target is well defined.** `x_𝒞 ∈ L²` is part of A9′; the residual is `N(0, σ_𝒞²)`, so it is in `L²`
  (`CandGaussianResidual.memLp_candRes`) and `y = ε_𝒞 + α_𝒞 + x_𝒞ᵀβ^𝒞 ∈ L²` (`memLp_y`); the normal equations
  `E ε_𝒞 = 0` (`res_mean_zero`), `E x_j ε_𝒞 = 0` (`res_orth`, from independence) and `E ε_𝒞² = σ_𝒞²` (`res_var_eq`)
  hold, so A9′ implies the projection framework A9″ (`toCandidateProjection`) and `(α_𝒞, β^𝒞)` is the unique best
  linear predictor (`blp_unique`, reusing `CandidateProjection.blp_unique`). The hypotheses `hL2`, `hvar` of
  `thm_th_dist_window` are `px_memLp`, `var_pos`.
* **(a)–(c) A1 for the candidate problem.** The row law is the Gaussian linear model row law
  (`rowLaw_eq : Q n = tr.rowLaw n`), the candidate data have law `tr.iidLaw n` (`candLaw_eq`), so A1
  (`toGaussianLinearModel`, and `toGaussianLinearModel_map` for the law of `D_n^𝒞` itself) and the hypotheses of
  Theorem 2 (`toSelAssumptions`) hold for the candidate problem; `P*` is a probability measure (`Pstar_prob`).
* **(d) Transfer.** For every set `B` of candidate data sets, measurable or not,
  `P*(D_n^𝒞 ∈ B) ≤ P'_n(B)` with `P'_n = tr.iidLaw n` (`measure_preimage_le_iidLaw`; equality for measurable `B`,
  `measure_preimage_eq_iidLaw`); outer expectations transfer (`outerExpLE_comp`); the loss `1 - Π(S₀^𝒞 ∣ ·)`
  (`lossExact`, `1` off the defined posteriors) is a Borel function with values in `[0, 1]`
  (`Cor2.measurable_lossExact`, `Cor2.lossExact_nonneg`, `Cor2.lossExact_le_one`), so it is `P*`-integrable
  (`integrable_lossExact`) and its Bochner expectation obeys the outer bound
  (`integral_lossExact_le_of_outerExpLE`), and `P*(HPM = MPM = S₀^𝒞) ≥ 1 - 2b` for every tie rule
  `hpm : Ω n → Finset _`, which may depend on `ω` and not only on `D_n^𝒞` (`hpm_mpm_of_outerExpLE`).
* **(e), positive half.** For a deterministic embedding `C : Fin |𝒞| ↪ Fin p` of the candidates with
  `P_{x_𝒞} = P_x ∘ (x ↦ x_𝒞)⁻¹`: the full-design A4 and A5 give the candidate A4 and A5 with the same `L`, `c_ψ` and
  `n_c` (`Cor2.full_to_cand_subGaussianAt`, `Cor2.full_to_cand_subGaussian`, `Cor2.full_to_cand_noNearCollinearityAt`,
  `Cor2.full_to_cand_noNearCollinearity`); the full-model A1 (candidate rows are the projections of rows of law
  `trF.rowLaw n`) and A6 give the candidate A6 with the same `κ̄` (`Cor2.full_to_cand_boundedSNR`), through
  `σ_𝒞² = σ*² + E h²` and `Var(x^⊤β*) = Var(x_𝒞^⊤β^𝒞) + Var(h)` with `h = α* + x^⊤β* - α_𝒞 - x_𝒞^⊤β^𝒞`.

No `variable` blocks: every binder of every declaration is written out.
-/

noncomputable section
open scoped BigOperators ENNReal Matrix
open MeasureTheory ProbabilityTheory Finset

namespace SmcBvs

namespace Cor2

/-! ## Measurability and Gaussian helpers -/

lemma measurable_coord {m : ℕ} (j : Fin m) : Measurable (fun x : Fin m → ℝ => x j) :=
  measurable_pi_apply j

/-- The candidate residual `ε_𝒞 = y - α_𝒞 - x_𝒞ᵀβ^𝒞` is a measurable function of a row. -/
theorem measurable_candRes (tr : TruthSeq) (n : ℕ) : Measurable (candRes tr n) := by
  have h := measurable_trueMean tr n
  show Measurable fun z : (Fin (tr.p n) → ℝ) × ℝ => z.2 - tr.trueMean n z.1
  fun_prop

/-- The map `(x, e) ↦ (x, α + xᵀβ + e)` of the Gaussian linear model row law `tr.rowLaw n`. -/
lemma measurable_rowMap (tr : TruthSeq) (n : ℕ) :
    Measurable (fun z : (Fin (tr.p n) → ℝ) × ℝ => (z.1, tr.trueMean n z.1 + z.2)) :=
  measurable_fst.prodMk (((measurable_trueMean tr n).comp measurable_fst).add measurable_snd)

lemma measurable_wz (tr : TruthSeq) (n : ℕ) (w : Fin (tr.p n) → ℝ) : Measurable (tr.wz n w) := by
  show Measurable fun x : Fin (tr.p n) → ℝ => ∑ j, w j * ((x j - tr.mean n j) / tr.sd n j)
  fun_prop

lemma measurable_signal (tr : TruthSeq) (n : ℕ) : Measurable (tr.signal n) := by
  show Measurable fun x : Fin (tr.p n) → ℝ => ∑ j, x j * tr.β n j
  fun_prop

lemma gauss_integral_sq (v : NNReal) : ∫ x, x ^ 2 ∂(gaussianReal 0 v) = v := by
  have h := variance_of_integral_eq_zero (μ := gaussianReal 0 v) (X := fun e : ℝ => e)
    (by fun_prop) (integral_id_gaussianReal (μ := 0) (v := v))
  rw [← h]
  exact variance_fun_id_gaussianReal

/-- `∫ f(z₁) d(μ ⊗ ν) = ∫ f dμ` for a probability measure `ν`. -/
lemma integral_fst_prob {α β : Type*} [MeasurableSpace α] [MeasurableSpace β] {μ : Measure α}
    {ν : Measure β} [SFinite μ] [SFinite ν] [IsProbabilityMeasure ν] (f : α → ℝ) :
    ∫ z, f z.1 ∂(μ.prod ν) = ∫ x, f x ∂μ := by
  rw [integral_fun_fst, probReal_univ, one_smul]

/-- `∫ f(z₂) d(μ ⊗ ν) = ∫ f dν` for a probability measure `μ`. -/
lemma integral_snd_prob {α β : Type*} [MeasurableSpace α] [MeasurableSpace β] {μ : Measure α}
    {ν : Measure β} [SFinite μ] [SFinite ν] [IsProbabilityMeasure μ] (f : β → ℝ) :
    ∫ z, f z.2 ∂(μ.prod ν) = ∫ y, f y ∂ν := by
  rw [integral_fun_snd, probReal_univ, one_smul]

/-- The extended-real variance of a measurable function under an image measure. -/
lemma evariance_map_of_measurable {α β : Type*} [MeasurableSpace α] [MeasurableSpace β] {μ : Measure α}
    {Y : α → β} {X : β → ℝ} (hX : Measurable X) (hY : Measurable Y) :
    evariance X (μ.map Y) = evariance (X ∘ Y) μ := by
  have hmean : ∫ x, X x ∂(μ.map Y) = ∫ x, (X ∘ Y) x ∂μ :=
    integral_map hY.aemeasurable hX.aestronglyMeasurable
  unfold evariance
  rw [hmean]
  exact lintegral_map ((hX.sub_const _).enorm.pow_const 2) hY

/-- `λ_min` is invariant under a simultaneous reindexing of rows and columns by an equivalence. -/
lemma lambdaMin_submatrix_equiv {ι κ : Type*} [Fintype ι] [Fintype κ] (M : Matrix ι ι ℝ) (e : κ ≃ ι) :
    lambdaMin (M.submatrix e e) = lambdaMin M := by
  have hquad : ∀ w : ι → ℝ, (w ∘ e) ⬝ᵥ (M.submatrix e e *ᵥ (w ∘ e)) = w ⬝ᵥ (M *ᵥ w) := by
    intro w
    simp only [dotProduct, Matrix.mulVec, Matrix.submatrix_apply, Function.comp_apply]
    have hin : ∀ k : κ, ∑ l : κ, M (e k) (e l) * w (e l) = ∑ j : ι, M (e k) j * w j :=
      fun k => Equiv.sum_comp e (fun j => M (e k) j * w j)
    simp only [hin]
    exact Equiv.sum_comp e (fun i => w i * ∑ j, M i j * w j)
  have hnorm : ∀ w : ι → ℝ, (w ∘ e) ⬝ᵥ (w ∘ e) = w ⬝ᵥ w := by
    intro w
    simp only [dotProduct, Function.comp_apply]
    exact Equiv.sum_comp e (fun i => w i * w i)
  have hne : ∀ w : ι → ℝ, w ≠ 0 → w ∘ e ≠ 0 := by
    intro w hw h0
    apply hw
    funext i
    have := congrFun h0 (e.symm i)
    simpa using this
  unfold lambdaMin
  symm
  refine Function.Surjective.iInf_congr
    (fun w : {w : ι → ℝ // w ≠ 0} => (⟨w.1 ∘ e, hne w.1 w.2⟩ : {v : κ → ℝ // v ≠ 0})) ?_ ?_
  · intro v
    refine ⟨⟨v.1 ∘ e.symm, ?_⟩, ?_⟩
    · intro h0
      apply v.2
      funext k
      have := congrFun h0 (e k)
      simpa using this
    · apply Subtype.ext
      funext k
      simp
  · intro w
    simp only [hquad, hnorm]

/-! ## The loss `1 - Π(S₀ ∣ D)` (Lemma `A3:R`(d)) -/

/-- The loss `lossExact` (`1 - Π(S₀ ∣ D)`, `1` off the defined posteriors) is a Borel function of the data. -/
theorem measurable_lossExact (tr : TruthSeq) (n : ℕ) : Measurable (lossExact tr n) := by
  classical
  show Measurable fun D : Data n (tr.p n) => lossExact tr n D
  unfold lossExact
  exact Measurable.ite TS.PD.meas_exceptional measurable_const
    (measurable_const.sub (TS.PD.meas_postProb_model _))

theorem lossExact_nonneg (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)) : 0 ≤ lossExact tr n D := by
  unfold lossExact
  split_ifs with hE
  · exact zero_le_one
  · have hn := TS.one_le_of_not_exceptional D hE
    have h1 : postModel D (tr.S0 n) ≤ 1 := (postProb_mem_Icc hn D (fun S' _ _ => S' = tr.S0 n)).2
    linarith

theorem lossExact_le_one (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)) : lossExact tr n D ≤ 1 :=
  TS.PD.lossExact_le_one tr n D

end Cor2

/-! ## Lemma `A3:R`(o): the target is well defined; A9′ implies A9″ -/

/-- The residual `ε_𝒞` is square integrable (its law is `N(0, σ_𝒞²)`). -/
theorem CandGaussianResidual.memLp_candRes {tr : TruthSeq} {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)}
    {Ω : ℕ → Type} [∀ n, MeasurableSpace (Ω n)] {Pstar : ∀ n, Measure (Ω n)}
    {DnC : ∀ n, Ω n → Data n (tr.p n)} (h : CandGaussianResidual tr Q Ω Pstar DnC) (n : ℕ) :
    MemLp (candRes tr n) 2 (Q n) := by
  have hG : MemLp (fun x : ℝ => x) 2 ((Q n).map (candRes tr n)) := by
    rw [h.res_law n]
    exact memLp_id_gaussianReal' 2 (by norm_num)
  exact (memLp_map_measure_iff hG.aestronglyMeasurable
    (Cor2.measurable_candRes tr n).aemeasurable).mp hG

/-- `y ∈ L²`: `y = ε_𝒞 + α_𝒞 + x_𝒞ᵀβ^𝒞` with every term square integrable. -/
theorem CandGaussianResidual.memLp_y {tr : TruthSeq} {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)}
    {Ω : ℕ → Type} [∀ n, MeasurableSpace (Ω n)] {Pstar : ∀ n, Measure (Ω n)}
    {DnC : ∀ n, Ω n → Data n (tr.p n)} (h : CandGaussianResidual tr Q Ω Pstar DnC) (n : ℕ) :
    MemLp (fun z : (Fin (tr.p n) → ℝ) × ℝ => z.2) 2 (Q n) := by
  haveI := h.Q_prob n
  have hlin : MemLp (fun z : (Fin (tr.p n) → ℝ) × ℝ => tr.α n + ∑ j, z.1 j * tr.β n j) 2 (Q n) :=
    memLp_lin (fun j (z : (Fin (tr.p n) → ℝ) × ℝ) => z.1 j) (h.x_memLp n) (tr.α n) (tr.β n)
  have hy : (fun z : (Fin (tr.p n) → ℝ) × ℝ => z.2)
      = fun z => candRes tr n z + (tr.α n + ∑ j, z.1 j * tr.β n j) := by
    funext z
    simp only [candRes, TruthSeq.trueMean]
    ring
  rw [hy]
  exact (h.memLp_candRes n).add hlin

/-- Normal equation `E ε_𝒞 = 0`. -/
theorem CandGaussianResidual.res_mean_zero {tr : TruthSeq} {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)}
    {Ω : ℕ → Type} [∀ n, MeasurableSpace (Ω n)] {Pstar : ∀ n, Measure (Ω n)}
    {DnC : ∀ n, Ω n → Data n (tr.p n)} (h : CandGaussianResidual tr Q Ω Pstar DnC) (n : ℕ) :
    ∫ z, candRes tr n z ∂(Q n) = 0 := by
  have h1 : ∫ z, candRes tr n z ∂(Q n) = ∫ x, x ∂((Q n).map (candRes tr n)) :=
    (integral_map (Cor2.measurable_candRes tr n).aemeasurable measurable_id'.aestronglyMeasurable).symm
  rw [h1, h.res_law n]
  exact integral_id_gaussianReal

/-- `E ε_𝒞² = σ_𝒞²`. -/
theorem CandGaussianResidual.res_var_eq {tr : TruthSeq} {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)}
    {Ω : ℕ → Type} [∀ n, MeasurableSpace (Ω n)] {Pstar : ∀ n, Measure (Ω n)}
    {DnC : ∀ n, Ω n → Data n (tr.p n)} (h : CandGaussianResidual tr Q Ω Pstar DnC) (n : ℕ) :
    ∫ z, candRes tr n z ^ 2 ∂(Q n) = tr.σ n ^ 2 := by
  have h1 : ∫ z, candRes tr n z ^ 2 ∂(Q n) = ∫ x, x ^ 2 ∂((Q n).map (candRes tr n)) :=
    (integral_map (Cor2.measurable_candRes tr n).aemeasurable
      (measurable_id'.pow_const 2).aestronglyMeasurable).symm
  rw [h1, h.res_law n, Cor2.gauss_integral_sq]
  exact Real.coe_toNNReal _ (sq_nonneg _)

/-- Normal equations `E x_j ε_𝒞 = 0` (independence of `ε_𝒞` and `x_𝒞`, and `E ε_𝒞 = 0`). -/
theorem CandGaussianResidual.res_orth {tr : TruthSeq} {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)}
    {Ω : ℕ → Type} [∀ n, MeasurableSpace (Ω n)] {Pstar : ∀ n, Measure (Ω n)}
    {DnC : ∀ n, Ω n → Data n (tr.p n)} (h : CandGaussianResidual tr Q Ω Pstar DnC) (n : ℕ)
    (j : Fin (tr.p n)) : ∫ z, z.1 j * candRes tr n z ∂(Q n) = 0 := by
  have hind : IndepFun (fun z : (Fin (tr.p n) → ℝ) × ℝ => z.1 j) (candRes tr n) (Q n) :=
    (h.res_indep n).comp (Cor2.measurable_coord j) measurable_id
  have hint := hind.integral_fun_mul_eq_mul_integral
    ((Cor2.measurable_coord j).comp measurable_fst).aestronglyMeasurable
    (Cor2.measurable_candRes tr n).aestronglyMeasurable
  rw [hint, h.res_mean_zero n, mul_zero]

/-- **A9′ ⇒ A9″.** The Gaussian-residual assumption implies the candidate projection framework (with the data law
`Q n ^ n`). -/
theorem CandGaussianResidual.toCandidateProjection {tr : TruthSeq}
    {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)} {Ω : ℕ → Type} [∀ n, MeasurableSpace (Ω n)]
    {Pstar : ∀ n, Measure (Ω n)} {DnC : ∀ n, Ω n → Data n (tr.p n)}
    (h : CandGaussianResidual tr Q Ω Pstar DnC) :
    CandidateProjection tr Q (fun n => Measure.pi fun _ : Fin n => Q n) :=
  { Q_prob := h.Q_prob
    law := fun _ => rfl
    Px_eq := h.Px_eq
    y_memLp := h.memLp_y
    x_memLp := h.x_memLp
    cov_nonsing := h.cov_nonsing
    σ_pos := h.σ_pos
    res_mean_zero := h.res_mean_zero
    res_orth := h.res_orth
    res_var_eq := h.res_var_eq }

/-- **(o)** `(α_𝒞, β^𝒞)` is the unique minimiser of `E(y - α' - x_𝒞ᵀβ')²` (eq. `pseudo`). -/
theorem CandGaussianResidual.blp_unique {tr : TruthSeq} {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)}
    {Ω : ℕ → Type} [∀ n, MeasurableSpace (Ω n)] {Pstar : ∀ n, Measure (Ω n)}
    {DnC : ∀ n, Ω n → Data n (tr.p n)} (h : CandGaussianResidual tr Q Ω Pstar DnC) (n : ℕ) :
    (∀ (α' : ℝ) (β' : Fin (tr.p n) → ℝ),
      ∫ z, (z.2 - tr.α n - ∑ j, z.1 j * tr.β n j) ^ 2 ∂(Q n)
        ≤ ∫ z, (z.2 - α' - ∑ j, z.1 j * β' j) ^ 2 ∂(Q n)) ∧
    (∀ (α' : ℝ) (β' : Fin (tr.p n) → ℝ),
      ∫ z, (z.2 - α' - ∑ j, z.1 j * β' j) ^ 2 ∂(Q n)
        ≤ ∫ z, (z.2 - tr.α n - ∑ j, z.1 j * tr.β n j) ^ 2 ∂(Q n) →
      α' = tr.α n ∧ β' = tr.β n) :=
  h.toCandidateProjection.blp_unique n

/-- `hL2` of `thm_th_dist_window`: every candidate is square integrable under `P_{x_𝒞}`. -/
theorem CandGaussianResidual.px_memLp {tr : TruthSeq} {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)}
    {Ω : ℕ → Type} [∀ n, MeasurableSpace (Ω n)] {Pstar : ∀ n, Measure (Ω n)}
    {DnC : ∀ n, Ω n → Data n (tr.p n)} (h : CandGaussianResidual tr Q Ω Pstar DnC) (n : ℕ)
    (j : Fin (tr.p n)) : MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n) :=
  h.toCandidateProjection.px_memLp n j

/-- `hvar` of `thm_th_dist_window`: every candidate has positive variance. -/
theorem CandGaussianResidual.var_pos {tr : TruthSeq} {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)}
    {Ω : ℕ → Type} [∀ n, MeasurableSpace (Ω n)] {Pstar : ∀ n, Measure (Ω n)}
    {DnC : ∀ n, Ω n → Data n (tr.p n)} (h : CandGaussianResidual tr Q Ω Pstar DnC) (n : ℕ)
    (j : Fin (tr.p n)) : 0 < tr.var n j :=
  h.toCandidateProjection.var_pos n j

/-! ## Lemma `A3:R`(a)–(c): A1 for the candidate problem -/

/-- **(a)–(b)** The candidate row law is the Gaussian linear model row law of `tr`: `Q n = tr.rowLaw n`.
(`(x_𝒞, ε_𝒞)` has law `P_{x_𝒞} ⊗ N(0, σ_𝒞²)` by independence, and `y = α_𝒞 + x_𝒞ᵀβ^𝒞 + ε_𝒞`.) -/
theorem CandGaussianResidual.rowLaw_eq {tr : TruthSeq} {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)}
    {Ω : ℕ → Type} [∀ n, MeasurableSpace (Ω n)] {Pstar : ∀ n, Measure (Ω n)}
    {DnC : ∀ n, Ω n → Data n (tr.p n)} (h : CandGaussianResidual tr Q Ω Pstar DnC) (n : ℕ) :
    Q n = tr.rowLaw n := by
  haveI := h.Q_prob n
  have hΦ : Measurable (fun z : (Fin (tr.p n) → ℝ) × ℝ => (z.1, candRes tr n z)) :=
    measurable_fst.prodMk (Cor2.measurable_candRes tr n)
  have hmap : (Q n).map (fun z : (Fin (tr.p n) → ℝ) × ℝ => (z.1, candRes tr n z))
      = (tr.Px n).prod (gaussianReal 0 (tr.σ n ^ 2).toNNReal) := by
    have h1 := (indepFun_iff_map_prod_eq_prod_map_map measurable_fst.aemeasurable
      (Cor2.measurable_candRes tr n).aemeasurable).mp (h.res_indep n)
    rwa [h.Px_eq n, h.res_law n] at h1
  have hid : (fun z : (Fin (tr.p n) → ℝ) × ℝ => (z.1, tr.trueMean n z.1 + z.2)) ∘
      (fun z : (Fin (tr.p n) → ℝ) × ℝ => (z.1, candRes tr n z)) = id := by
    funext z
    refine Prod.ext rfl ?_
    show tr.trueMean n z.1 + candRes tr n z = z.2
    unfold candRes
    ring
  calc Q n = (Q n).map ((fun z : (Fin (tr.p n) → ℝ) × ℝ => (z.1, tr.trueMean n z.1 + z.2)) ∘
        (fun z : (Fin (tr.p n) → ℝ) × ℝ => (z.1, candRes tr n z))) := by
        rw [hid, Measure.map_id]
    _ = ((Q n).map (fun z : (Fin (tr.p n) → ℝ) × ℝ => (z.1, candRes tr n z))).map
          (fun z : (Fin (tr.p n) → ℝ) × ℝ => (z.1, tr.trueMean n z.1 + z.2)) :=
        (Measure.map_map (Cor2.measurable_rowMap tr n) hΦ).symm
    _ = tr.rowLaw n := by
        rw [hmap]
        all_goals rfl

/-- **(a)** The candidate data `D_n^𝒞` have law `P'_n = tr.iidLaw n` (`n` i.i.d. rows of the Gaussian linear model). -/
theorem CandGaussianResidual.candLaw_eq {tr : TruthSeq} {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)}
    {Ω : ℕ → Type} [∀ n, MeasurableSpace (Ω n)] {Pstar : ∀ n, Measure (Ω n)}
    {DnC : ∀ n, Ω n → Data n (tr.p n)} (h : CandGaussianResidual tr Q Ω Pstar DnC) (n : ℕ) :
    (Pstar n).map (DnC n) = tr.iidLaw n := by
  rw [h.law n, TruthSeq.iidLaw, ← h.rowLaw_eq n]

/-- Alias of `candLaw_eq`. -/
theorem CandGaussianResidual.map_DnC_eq_iidLaw {tr : TruthSeq}
    {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)} {Ω : ℕ → Type} [∀ n, MeasurableSpace (Ω n)]
    {Pstar : ∀ n, Measure (Ω n)} {DnC : ∀ n, Ω n → Data n (tr.p n)}
    (h : CandGaussianResidual tr Q Ω Pstar DnC) (n : ℕ) :
    (Pstar n).map (DnC n) = tr.iidLaw n :=
  h.candLaw_eq n

/-- **(a)** A1 for the candidate problem, for the law `P'_n = tr.iidLaw n`. -/
theorem CandGaussianResidual.toGaussianLinearModel {tr : TruthSeq}
    {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)} {Ω : ℕ → Type} [∀ n, MeasurableSpace (Ω n)]
    {Pstar : ∀ n, Measure (Ω n)} {DnC : ∀ n, Ω n → Data n (tr.p n)}
    (h : CandGaussianResidual tr Q Ω Pstar DnC) :
    GaussianLinearModel tr (fun n => tr.iidLaw n) :=
  ⟨h.σ_pos, fun _ => rfl⟩

/-- **(a)** A1 for the candidate problem, for the law of `D_n^𝒞` under `P*` itself. -/
theorem CandGaussianResidual.toGaussianLinearModel_map {tr : TruthSeq}
    {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)} {Ω : ℕ → Type} [∀ n, MeasurableSpace (Ω n)]
    {Pstar : ∀ n, Measure (Ω n)} {DnC : ∀ n, Ω n → Data n (tr.p n)}
    (h : CandGaussianResidual tr Q Ω Pstar DnC) :
    GaussianLinearModel tr (fun n => (Pstar n).map (DnC n)) :=
  ⟨h.σ_pos, h.candLaw_eq⟩

/-- **(c)** The hypotheses of Theorem 2 for the candidate problem (law `P'_n = tr.iidLaw n`). -/
theorem CandGaussianResidual.toSelAssumptions {tr : TruthSeq}
    {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)} {Ω : ℕ → Type} [∀ n, MeasurableSpace (Ω n)]
    {Pstar : ∀ n, Measure (Ω n)} {DnC : ∀ n, Ω n → Data n (tr.p n)}
    (h : CandGaussianResidual tr Q Ω Pstar DnC) {s : ℕ} {A L cψ κbar φ : ℝ}
    (hSp : Sparsity tr s) (hs0 : ∀ n, 1 ≤ (tr.S0 n).card) (hDim : Dimension tr A)
    (hSG : SubGaussian tr L) (hNC : NoNearCollinearity tr cψ) (hSNR : BoundedSNR tr κbar)
    (hFl : SmallSetFloor tr A φ) :
    SelAssumptions tr (fun n => tr.iidLaw n) s A L cψ κbar φ :=
  ⟨h.toGaussianLinearModel, hSp, hs0, hDim, hSG, hNC, hSNR, hFl⟩

/-- `P*` is a probability measure at every `n` (it pushes forward to the probability measure `Q n ^ n`). -/
theorem CandGaussianResidual.Pstar_prob {tr : TruthSeq} {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)}
    {Ω : ℕ → Type} [∀ n, MeasurableSpace (Ω n)] {Pstar : ∀ n, Measure (Ω n)}
    {DnC : ∀ n, Ω n → Data n (tr.p n)} (h : CandGaussianResidual tr Q Ω Pstar DnC) (n : ℕ) :
    IsProbabilityMeasure (Pstar n) := by
  haveI := h.Q_prob n
  have h1 : (Pstar n) Set.univ = ((Pstar n).map (DnC n)) Set.univ := by
    rw [Measure.map_apply (h.DnC_meas n) MeasurableSet.univ, Set.preimage_univ]
  refine ⟨?_⟩
  rw [h1, h.law n]
  exact measure_univ

/-! ## Lemma `A3:R`(d): transfer of events and expectations -/

/-- **(d)** For every set `B` of candidate data sets (measurable or not), `P*(D_n^𝒞 ∈ B) ≤ P'_n(B)`. -/
theorem CandGaussianResidual.measure_preimage_le_iidLaw {tr : TruthSeq}
    {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)} {Ω : ℕ → Type} [∀ n, MeasurableSpace (Ω n)]
    {Pstar : ∀ n, Measure (Ω n)} {DnC : ∀ n, Ω n → Data n (tr.p n)}
    (h : CandGaussianResidual tr Q Ω Pstar DnC) (n : ℕ) (B : Set (Data n (tr.p n))) :
    Pstar n (DnC n ⁻¹' B) ≤ tr.iidLaw n B := by
  rw [← h.candLaw_eq n]
  exact Measure.le_map_apply (h.DnC_meas n).aemeasurable B

/-- **(d)** For a measurable set `B`, `P*(D_n^𝒞 ∈ B) = P'_n(B)`. -/
theorem CandGaussianResidual.measure_preimage_eq_iidLaw {tr : TruthSeq}
    {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)} {Ω : ℕ → Type} [∀ n, MeasurableSpace (Ω n)]
    {Pstar : ∀ n, Measure (Ω n)} {DnC : ∀ n, Ω n → Data n (tr.p n)}
    (h : CandGaussianResidual tr Q Ω Pstar DnC) (n : ℕ) {B : Set (Data n (tr.p n))}
    (hB : MeasurableSet B) : Pstar n (DnC n ⁻¹' B) = tr.iidLaw n B := by
  rw [← h.candLaw_eq n, Measure.map_apply (h.DnC_meas n) hB]

/-- **(d)** Outer expectations transfer: `E_{P'_n} f ≤ b` (outer) gives `E_{P*} f(D_n^𝒞) ≤ b` (outer). -/
theorem CandGaussianResidual.outerExpLE_comp {tr : TruthSeq}
    {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)} {Ω : ℕ → Type} [∀ n, MeasurableSpace (Ω n)]
    {Pstar : ∀ n, Measure (Ω n)} {DnC : ∀ n, Ω n → Data n (tr.p n)}
    (h : CandGaussianResidual tr Q Ω Pstar DnC) (n : ℕ) {f : Data n (tr.p n) → ℝ≥0∞} {b : ℝ≥0∞}
    (hf : OuterExpLE (tr.iidLaw n) f b) : OuterExpLE (Pstar n) (fun ω => f (DnC n ω)) b := by
  obtain ⟨g, hg, hfg, hb⟩ := hf
  refine ⟨fun ω => g (DnC n ω), hg.comp (h.DnC_meas n), fun ω => hfg (DnC n ω), ?_⟩
  calc ∫⁻ ω, g (DnC n ω) ∂(Pstar n) = ∫⁻ x, g x ∂((Pstar n).map (DnC n)) :=
        (lintegral_map hg (h.DnC_meas n)).symm
    _ = ∫⁻ x, g x ∂(tr.iidLaw n) := by rw [h.candLaw_eq n]
    _ ≤ b := hb

/-- **(d)** The loss `lossExact tr n (DnC n ω)` is integrable under `P*` (measurable, bounded in `[0, 1]`, on a
probability space). -/
theorem CandGaussianResidual.integrable_lossExact {tr : TruthSeq}
    {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)} {Ω : ℕ → Type} [∀ n, MeasurableSpace (Ω n)]
    {Pstar : ∀ n, Measure (Ω n)} {DnC : ∀ n, Ω n → Data n (tr.p n)}
    (h : CandGaussianResidual tr Q Ω Pstar DnC) (n : ℕ) :
    Integrable (fun ω => lossExact tr n (DnC n ω)) (Pstar n) := by
  haveI := h.Pstar_prob n
  have hmeas : Measurable (fun ω => lossExact tr n (DnC n ω)) :=
    (Cor2.measurable_lossExact tr n).comp (h.DnC_meas n)
  exact integrable_of_le_of_le (g₁ := fun _ => (0 : ℝ)) (g₂ := fun _ => (1 : ℝ))
    hmeas.aestronglyMeasurable
    (Filter.Eventually.of_forall fun ω => Cor2.lossExact_nonneg tr n (DnC n ω))
    (Filter.Eventually.of_forall fun ω => Cor2.lossExact_le_one tr n (DnC n ω))
    (integrable_const (0 : ℝ)) (integrable_const (1 : ℝ))

/-- **(d)** The Bochner expectation of the loss obeys the outer bound. -/
theorem CandGaussianResidual.integral_lossExact_le_of_outerExpLE {tr : TruthSeq}
    {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)} {Ω : ℕ → Type} [∀ n, MeasurableSpace (Ω n)]
    {Pstar : ∀ n, Measure (Ω n)} {DnC : ∀ n, Ω n → Data n (tr.p n)}
    (h : CandGaussianResidual tr Q Ω Pstar DnC) (n : ℕ) {b : ℝ} (hb : 0 ≤ b)
    (hE : OuterExpLE (tr.iidLaw n) (fun D => ENNReal.ofReal (lossExact tr n D)) (ENNReal.ofReal b)) :
    ∫ ω, lossExact tr n (DnC n ω) ∂(Pstar n) ≤ b := by
  obtain ⟨g, -, hfg, hgb⟩ := h.outerExpLE_comp n hE
  have hmeas : Measurable (fun ω => lossExact tr n (DnC n ω)) :=
    (Cor2.measurable_lossExact tr n).comp (h.DnC_meas n)
  rw [integral_eq_lintegral_of_nonneg_ae (f := fun ω => lossExact tr n (DnC n ω))
    (Filter.Eventually.of_forall fun ω => Cor2.lossExact_nonneg tr n (DnC n ω))
    hmeas.aestronglyMeasurable]
  have hle : ∫⁻ ω, ENNReal.ofReal (lossExact tr n (DnC n ω)) ∂(Pstar n) ≤ ENNReal.ofReal b :=
    (lintegral_mono hfg).trans hgb
  calc (∫⁻ ω, ENNReal.ofReal (lossExact tr n (DnC n ω)) ∂(Pstar n)).toReal
      ≤ (ENNReal.ofReal b).toReal := ENNReal.toReal_mono ENNReal.ofReal_ne_top hle
    _ = b := ENNReal.toReal_ofReal hb

/-- **(d)** `P*(HPM = MPM = S₀^𝒞 fails) ≤ 2b` for every tie rule `hpm` (which may depend on `ω`, not only on
`D_n^𝒞`), given the outer bound `E_{P'_n}{1 - Π(S₀^𝒞 ∣ ·)} ≤ b`. Data sets without a defined posterior count as
failures. -/
theorem CandGaussianResidual.hpm_mpm_of_outerExpLE {tr : TruthSeq}
    {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)} {Ω : ℕ → Type} [∀ n, MeasurableSpace (Ω n)]
    {Pstar : ∀ n, Measure (Ω n)} {DnC : ∀ n, Ω n → Data n (tr.p n)}
    (h : CandGaussianResidual tr Q Ω Pstar DnC) (n : ℕ) {b : ℝ}
    (hE : OuterExpLE (tr.iidLaw n) (fun D => ENNReal.ofReal (lossExact tr n D)) (ENNReal.ofReal b))
    (hpm : Ω n → Finset (Fin (tr.p n)))
    (hhpm : ∀ ω, ¬ Exceptional (DnC n ω) → IsHPM (DnC n ω) (hpm ω)) :
    Pstar n {ω | Exceptional (DnC n ω) ∨ hpm ω ≠ tr.S0 n ∨ mpm (DnC n ω) ≠ tr.S0 n}
      ≤ ENNReal.ofReal (2 * b) := by
  have hsub : {ω | Exceptional (DnC n ω) ∨ hpm ω ≠ tr.S0 n ∨ mpm (DnC n ω) ≠ tr.S0 n}
      ⊆ DnC n ⁻¹' {D | ENNReal.ofReal (1 / 2) ≤ ENNReal.ofReal (lossExact tr n D)} := by
    intro ω hω
    have hω' : Exceptional (DnC n ω) ∨ hpm ω ≠ tr.S0 n ∨ mpm (DnC n ω) ≠ tr.S0 n := hω
    show ENNReal.ofReal (1 / 2) ≤ ENNReal.ofReal (lossExact tr n (DnC n ω))
    apply ENNReal.ofReal_le_ofReal
    by_contra hlt
    rw [not_le] at hlt
    have hnE : ¬ Exceptional (DnC n ω) := by
      intro hEx
      have h1 : lossExact tr n (DnC n ω) = 1 := by
        unfold lossExact
        rw [if_pos hEx]
      linarith
    have hn := TS.one_le_of_not_exceptional (DnC n ω) hnE
    have hpost : 1 / 2 < postModel (DnC n ω) (tr.S0 n) := by
      have h1 : lossExact tr n (DnC n ω) = 1 - postModel (DnC n ω) (tr.S0 n) := by
        unfold lossExact
        rw [if_neg hnE]
      linarith
    obtain ⟨h1, h2⟩ := TS.hpm_mpm_of_half hn (DnC n ω) hnE (tr.S0 n) hpost
    rcases hω' with hEx | hH | hM
    · exact hnE hEx
    · exact hH (h1 _ (hhpm ω hnE))
    · exact hM h2
  have h12ne : ENNReal.ofReal (1 / 2) ≠ 0 :=
    (ENNReal.ofReal_pos.mpr (by norm_num : (0 : ℝ) < 1 / 2)).ne'
  have hdiv : ENNReal.ofReal b / ENNReal.ofReal (1 / 2) = ENNReal.ofReal (2 * b) := by
    rw [← ENNReal.ofReal_div_of_pos (by norm_num : (0 : ℝ) < 1 / 2)]
    congr 1
    ring
  calc Pstar n {ω | Exceptional (DnC n ω) ∨ hpm ω ≠ tr.S0 n ∨ mpm (DnC n ω) ≠ tr.S0 n}
      ≤ Pstar n (DnC n ⁻¹' {D | ENNReal.ofReal (1 / 2) ≤ ENNReal.ofReal (lossExact tr n D)}) :=
        measure_mono hsub
    _ ≤ tr.iidLaw n {D | ENNReal.ofReal (1 / 2) ≤ ENNReal.ofReal (lossExact tr n D)} :=
        h.measure_preimage_le_iidLaw n _
    _ ≤ ENNReal.ofReal b / ENNReal.ofReal (1 / 2) :=
        TS.outer_markov hE h12ne ENNReal.ofReal_ne_top
    _ = ENNReal.ofReal (2 * b) := hdiv

/-! ## Lemma `A3:R`(e), positive half: candidate A4, A5, A6 from the full model -/

namespace Cor2

/-- The projection `x ↦ x_𝒞 = (x_{C j})_j` of a full design row onto the candidates `C`. -/
def candProj {pC pF : ℕ} (C : Fin pC ↪ Fin pF) (x : Fin pF → ℝ) : Fin pC → ℝ := fun j => x (C j)

/-- The projection `(x, y) ↦ (x_𝒞, y)` of a full row. -/
def candProjRow {pC pF : ℕ} (C : Fin pC ↪ Fin pF) (z : (Fin pF → ℝ) × ℝ) : (Fin pC → ℝ) × ℝ :=
  (candProj C z.1, z.2)

/-- `candProjectData` is `candProjRow` row by row. -/
lemma candProjectData_apply {n pC pF : ℕ} (C : Fin pC ↪ Fin pF) (D : Data n pF) (i : Fin n) :
    candProjectData C D i = candProjRow C (D i) := rfl

lemma measurable_candProj {pC pF : ℕ} (C : Fin pC ↪ Fin pF) : Measurable (candProj C) := by
  show Measurable fun x : Fin pF → ℝ => fun j : Fin pC => x (C j)
  exact Measurable.of_eval fun j => measurable_pi_apply (C j)

lemma measurable_candProjRow {pC pF : ℕ} (C : Fin pC ↪ Fin pF) : Measurable (candProjRow C) :=
  ((measurable_candProj C).comp measurable_fst).prodMk measurable_snd

/-- A candidate vector `w`, extended by zero to all predictors. -/
def extendByZero {m p : ℕ} (C : Fin m ↪ Fin p) (w : Fin m → ℝ) (k : Fin p) : ℝ :=
  ∑ j, if C j = k then w j else 0

lemma sum_extendByZero_mul {m p : ℕ} (C : Fin m ↪ Fin p) (w : Fin m → ℝ) (F : Fin p → ℝ) :
    ∑ k, extendByZero C w k * F k = ∑ j, w j * F (C j) := by
  simp only [extendByZero, Finset.sum_mul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun j _ => ?_
  simp only [ite_mul, zero_mul]
  simp

/-- The support of the extension has at most as many elements as the support of `w`. -/
lemma card_extendByZero_le {m p : ℕ} (C : Fin m ↪ Fin p) (w : Fin m → ℝ) :
    #{k | extendByZero C w k ≠ 0} ≤ #{j | w j ≠ 0} := by
  refine (Finset.card_le_card ?_).trans (Finset.card_image_le (f := fun j => C j))
  intro k hk
  rw [Finset.mem_filter] at hk
  have hk' : (∑ j, if C j = k then w j else 0) ≠ 0 := hk.2
  obtain ⟨j, -, hj⟩ := Finset.exists_ne_zero_of_sum_ne_zero hk'
  have hjk : C j = k := by
    by_contra hne
    exact hj (if_neg hne)
  rw [if_pos hjk] at hj
  exact Finset.mem_image.mpr ⟨j, Finset.mem_filter.mpr ⟨Finset.mem_univ j, hj⟩, hjk⟩

/-- The equivalence `T ≃ C(T)` of a finite set of candidates with its image among the predictors. -/
def finsetMapEquiv {α β : Type*} (C : α ↪ β) (T : Finset α) : T ≃ T.map C where
  toFun j := ⟨C j.1, Finset.mem_map_of_mem C j.2⟩
  invFun k := ⟨(Finset.mem_map.mp k.2).choose, (Finset.mem_map.mp k.2).choose_spec.1⟩
  left_inv j := by
    apply Subtype.ext
    exact C.injective (Finset.mem_map.mp (Finset.mem_map_of_mem C j.2)).choose_spec.2
  right_inv k := Subtype.ext (Finset.mem_map.mp k.2).choose_spec.2

/-! ### Population moments under `P_{x_𝒞} = P_x ∘ (x ↦ x_𝒞)⁻¹` -/

lemma integral_candProj {trF trC : TruthSeq} {n : ℕ} (C : Fin (trC.p n) ↪ Fin (trF.p n))
    (hPx : trC.Px n = (trF.Px n).map (candProj C)) (F : (Fin (trC.p n) → ℝ) → ℝ) (hF : Measurable F) :
    ∫ x, F x ∂(trC.Px n) = ∫ x, F (candProj C x) ∂(trF.Px n) := by
  rw [hPx]
  exact integral_map (measurable_candProj C).aemeasurable hF.aestronglyMeasurable

lemma mean_candProj {trF trC : TruthSeq} {n : ℕ} (C : Fin (trC.p n) ↪ Fin (trF.p n))
    (hPx : trC.Px n = (trF.Px n).map (candProj C)) (j : Fin (trC.p n)) :
    trC.mean n j = trF.mean n (C j) := by
  show ∫ x, x j ∂(trC.Px n) = ∫ x, x (C j) ∂(trF.Px n)
  exact integral_candProj C hPx (fun x => x j) (measurable_coord j)

lemma var_candProj {trF trC : TruthSeq} {n : ℕ} (C : Fin (trC.p n) ↪ Fin (trF.p n))
    (hPx : trC.Px n = (trF.Px n).map (candProj C)) (j : Fin (trC.p n)) :
    trC.var n j = trF.var n (C j) := by
  unfold TruthSeq.var
  rw [hPx, variance_map (measurable_coord j).aemeasurable (measurable_candProj C).aemeasurable]
  all_goals rfl

lemma sd_candProj {trF trC : TruthSeq} {n : ℕ} (C : Fin (trC.p n) ↪ Fin (trF.p n))
    (hPx : trC.Px n = (trF.Px n).map (candProj C)) (j : Fin (trC.p n)) :
    trC.sd n j = trF.sd n (C j) := by
  unfold TruthSeq.sd
  rw [var_candProj C hPx j]

lemma zeta_candProj {trF trC : TruthSeq} {n : ℕ} (C : Fin (trC.p n) ↪ Fin (trF.p n))
    (hPx : trC.Px n = (trF.Px n).map (candProj C)) (j : Fin (trC.p n)) (x : Fin (trF.p n) → ℝ) :
    trC.zeta n j (candProj C x) = trF.zeta n (C j) x := by
  unfold TruthSeq.zeta
  rw [mean_candProj C hPx j, sd_candProj C hPx j]
  all_goals rfl

lemma corr_candProj {trF trC : TruthSeq} {n : ℕ} (C : Fin (trC.p n) ↪ Fin (trF.p n))
    (hPx : trC.Px n = (trF.Px n).map (candProj C)) (j k : Fin (trC.p n)) :
    trC.corr n j k = trF.corr n (C j) (C k) := by
  have hF : Measurable
      (fun x : Fin (trC.p n) → ℝ => (x j - trC.mean n j) * (x k - trC.mean n k)) :=
    ((measurable_coord j).sub_const _).mul ((measurable_coord k).sub_const _)
  unfold TruthSeq.corr
  rw [integral_candProj C hPx _ hF, sd_candProj C hPx j, sd_candProj C hPx k,
    mean_candProj C hPx j, mean_candProj C hPx k]
  all_goals rfl

lemma wz_candProj {trF trC : TruthSeq} {n : ℕ} (C : Fin (trC.p n) ↪ Fin (trF.p n))
    (hPx : trC.Px n = (trF.Px n).map (candProj C)) (w : Fin (trC.p n) → ℝ) (x : Fin (trF.p n) → ℝ) :
    trC.wz n w (candProj C x) = trF.wz n (extendByZero C w) x := by
  simp only [TruthSeq.wz, sum_extendByZero_mul, zeta_candProj C hPx]

lemma variance_wz_candProj {trF trC : TruthSeq} {n : ℕ} (C : Fin (trC.p n) ↪ Fin (trF.p n))
    (hPx : trC.Px n = (trF.Px n).map (candProj C)) (w : Fin (trC.p n) → ℝ) :
    variance (trC.wz n w) (trC.Px n) = variance (trF.wz n (extendByZero C w)) (trF.Px n) := by
  rw [hPx, variance_map (measurable_wz trC n w).aemeasurable (measurable_candProj C).aemeasurable]
  congr 1
  funext x
  exact wz_candProj C hPx w x

lemma lambdaMin_corrMat_candProj {trF trC : TruthSeq} {n : ℕ} (C : Fin (trC.p n) ↪ Fin (trF.p n))
    (hPx : trC.Px n = (trF.Px n).map (candProj C)) (T : Finset (Fin (trC.p n))) :
    lambdaMin (corrMat trC n T) = lambdaMin (corrMat trF n (T.map C)) := by
  have hM : corrMat trC n T
      = (corrMat trF n (T.map C)).submatrix (finsetMapEquiv C T) (finsetMapEquiv C T) := by
    ext j k
    simp only [corrMat, Matrix.of_apply, Matrix.submatrix_apply]
    exact corr_candProj C hPx j k
  rw [hM, lambdaMin_submatrix_equiv]

lemma memLp_coord_candProj {trF trC : TruthSeq} {n : ℕ} (C : Fin (trC.p n) ↪ Fin (trF.p n))
    (hPx : trC.Px n = (trF.Px n).map (candProj C)) (j : Fin (trC.p n))
    (hj : MemLp (fun x : Fin (trF.p n) → ℝ => x (C j)) 2 (trF.Px n)) :
    MemLp (fun x : Fin (trC.p n) → ℝ => x j) 2 (trC.Px n) := by
  rw [hPx]
  exact (memLp_map_measure_iff (measurable_coord j).aestronglyMeasurable
    (measurable_candProj C).aemeasurable).mpr hj

/-! ### (e) A4 -/

/-- **(e) A4 at sample size `n`.** The full-design sub-Gaussian bound on sets of at most `c log n` predictors gives
the candidate bound on sets of at most `c log n` candidates, with the same `L`. -/
theorem full_to_cand_subGaussianAt {trF trC : TruthSeq} {n : ℕ} (C : Fin (trC.p n) ↪ Fin (trF.p n))
    (hPx : trC.Px n = (trF.Px n).map (candProj C)) {L c : ℝ} (h : SubGaussianAt trF L c n) :
    SubGaussianAt trC L c n := by
  intro t w hw
  have hcard : (#{k | extendByZero C w k ≠ 0} : ℝ) ≤ c * Real.log n :=
    le_trans (Nat.cast_le.mpr (card_extendByZero_le C w)) hw
  have hm : Measurable (fun x : Fin (trC.p n) → ℝ => ENNReal.ofReal (Real.exp (t * trC.wz n w x))) :=
    (Real.measurable_exp.comp ((measurable_wz trC n w).const_mul t)).ennreal_ofReal
  calc ∫⁻ x, ENNReal.ofReal (Real.exp (t * trC.wz n w x)) ∂(trC.Px n)
      = ∫⁻ x, ENNReal.ofReal (Real.exp (t * trC.wz n w (candProj C x))) ∂(trF.Px n) := by
        rw [hPx]
        exact lintegral_map hm (measurable_candProj C)
    _ = ∫⁻ x, ENNReal.ofReal (Real.exp (t * trF.wz n (extendByZero C w) x)) ∂(trF.Px n) := by
        simp only [wz_candProj C hPx w]
    _ ≤ ENNReal.ofReal (Real.exp
          (L ^ 2 * t ^ 2 * variance (trF.wz n (extendByZero C w)) (trF.Px n) / 2)) :=
        h t (extendByZero C w) hcard
    _ = ENNReal.ofReal (Real.exp (L ^ 2 * t ^ 2 * variance (trC.wz n w) (trC.Px n) / 2)) := by
        rw [variance_wz_candProj C hPx w]

/-- **(e) A4.** The full-design A4 gives the candidate A4 with the same `L` and the same `n_c`. -/
theorem full_to_cand_subGaussian {trF trC : TruthSeq} (C : ∀ n, Fin (trC.p n) ↪ Fin (trF.p n))
    (hPx : ∀ n, trC.Px n = (trF.Px n).map (candProj (C n))) {L : ℝ} (h : SubGaussian trF L) :
    SubGaussian trC L :=
  ⟨fun n j => memLp_coord_candProj (C n) (hPx n) j (h.memLp_two n (C n j)),
   fun n j => by
     rw [var_candProj (C n) (hPx n) j]
     exact h.var_pos n (C n j),
   fun c hc => by
     obtain ⟨nc, hnc⟩ := h.mgf_le c hc
     exact ⟨nc, fun n hn => full_to_cand_subGaussianAt (C n) (hPx n) (hnc n hn)⟩⟩

/-! ### (e) A5 -/

/-- **(e) A5 at sample size `n`.** A set `T` of candidates has the same correlation matrix as its image `C(T)`. -/
theorem full_to_cand_noNearCollinearityAt {trF trC : TruthSeq} {n : ℕ}
    (C : Fin (trC.p n) ↪ Fin (trF.p n)) (hPx : trC.Px n = (trF.Px n).map (candProj C)) {cψ c : ℝ}
    (h : NoNearCollinearityAt trF cψ c n) : NoNearCollinearityAt trC cψ c n := by
  intro T hT hcard
  have h1 := h (T.map C) (Finset.map_nonempty.mpr hT) (by rw [Finset.card_map]; exact hcard)
  rwa [lambdaMin_corrMat_candProj C hPx T]

/-- **(e) A5.** The full-design A5 gives the candidate A5 with the same `c_ψ` and the same `n_c`. -/
theorem full_to_cand_noNearCollinearity {trF trC : TruthSeq} (C : ∀ n, Fin (trC.p n) ↪ Fin (trF.p n))
    (hPx : ∀ n, trC.Px n = (trF.Px n).map (candProj (C n))) {cψ : ℝ} (h : NoNearCollinearity trF cψ) :
    NoNearCollinearity trC cψ := by
  refine ⟨fun c hc => ?_⟩
  obtain ⟨nc, hnc⟩ := h.lmin_ge c hc
  exact ⟨nc, fun n hn => full_to_cand_noNearCollinearityAt (C n) (hPx n) (hnc n hn)⟩

/-! ### (e) A6 -/

/-- `x ↦ x_𝒞ᵀβ^𝒞` as a function of the full design row. -/
def candSignal (trF trC : TruthSeq) (n : ℕ) (C : Fin (trC.p n) ↪ Fin (trF.p n))
    (x : Fin (trF.p n) → ℝ) : ℝ :=
  trC.signal n (candProj C x)

/-- `h(x) = α* + xᵀβ* - α_𝒞 - x_𝒞ᵀβ^𝒞`: the error of the candidate projection of the full regression mean. -/
def projGap (trF trC : TruthSeq) (n : ℕ) (C : Fin (trC.p n) ↪ Fin (trF.p n))
    (x : Fin (trF.p n) → ℝ) : ℝ :=
  trF.α n + trF.signal n x - trC.α n - candSignal trF trC n C x

/-- Integrals against the image of the full-model row law `trF.rowLaw n` under `(x, y) ↦ (x_𝒞, y)`, written on the
product space `P_x ⊗ N(0, σ*²)`. -/
lemma integral_rowLaw_candProjRow {trF trC : TruthSeq} {n : ℕ} (C : Fin (trC.p n) ↪ Fin (trF.p n))
    (F : (Fin (trC.p n) → ℝ) × ℝ → ℝ) (hF : Measurable F) :
    ∫ z, F z ∂((trF.rowLaw n).map (candProjRow C)) =
      ∫ p, F (candProj C p.1, trF.trueMean n p.1 + p.2)
        ∂((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal)) := by
  rw [TruthSeq.rowLaw, Measure.map_map (measurable_candProjRow C) (measurable_rowMap trF n),
    integral_map ((measurable_candProjRow C).comp (measurable_rowMap trF n)).aemeasurable
      hF.aestronglyMeasurable]
  all_goals rfl

/-- If the candidate rows are the projections of the full-model A1 rows, then
`P_{x_𝒞} = P_x ∘ (x ↦ x_𝒞)⁻¹`. -/
lemma Px_eq_map_of_rowLaw {trF trC : TruthSeq} {n : ℕ} (C : Fin (trC.p n) ↪ Fin (trF.p n))
    (QC : Measure ((Fin (trC.p n) → ℝ) × ℝ)) (hQ : (trF.rowLaw n).map (candProjRow C) = QC)
    (hPxC : QC.map Prod.fst = trC.Px n) : trC.Px n = (trF.Px n).map (candProj C) := by
  subst hQ
  rw [← hPxC, TruthSeq.rowLaw, Measure.map_map (measurable_candProjRow C) (measurable_rowMap trF n),
    Measure.map_map measurable_fst ((measurable_candProjRow C).comp (measurable_rowMap trF n))]
  have hcomp : (Prod.fst ∘ (candProjRow C ∘
      fun z : (Fin (trF.p n) → ℝ) × ℝ => (z.1, trF.trueMean n z.1 + z.2))) = candProj C ∘ Prod.fst :=
    rfl
  rw [hcomp, ← Measure.map_map (measurable_candProj C) measurable_fst, Measure.map_fst_prod,
    measure_univ, one_smul]

/-- **(e) A6 at sample size `n`.** Let the candidate rows be the projections of the full-model A1 rows
(`(trF.rowLaw n).map (candProjRow C) = QC`) and let `QC` satisfy the normal equations with residual variance
`σ_𝒞²`. Then `Var(x^⊤β*) ≤ κ̄ σ*²` gives `Var(x_𝒞^⊤β^𝒞) ≤ κ̄ σ_𝒞²`. -/
theorem full_to_cand_boundedSNR_at {trF trC : TruthSeq} {n : ℕ} {κbar : ℝ}
    (C : Fin (trC.p n) ↪ Fin (trF.p n)) (QC : Measure ((Fin (trC.p n) → ℝ) × ℝ))
    (hQ : (trF.rowLaw n).map (candProjRow C) = QC)
    (hPx : trC.Px n = (trF.Px n).map (candProj C))
    (hxC : ∀ j, MemLp (fun x : Fin (trC.p n) → ℝ => x j) 2 (trC.Px n))
    (hres0 : ∫ z, candRes trC n z ∂QC = 0)
    (horth : ∀ j : Fin (trC.p n), ∫ z, z.1 j * candRes trC n z ∂QC = 0)
    (hvar : ∫ z, candRes trC n z ^ 2 ∂QC = trC.σ n ^ 2)
    (hSNR : evariance (trF.signal n) (trF.Px n) ≤ ENNReal.ofReal (κbar * trF.σ n ^ 2)) :
    evariance (trC.signal n) (trC.Px n) ≤ ENNReal.ofReal (κbar * trC.σ n ^ 2) := by
  subst hQ
  /- Square integrability on `P_x`. -/
  have hxF : ∀ j, MemLp (fun x : Fin (trF.p n) → ℝ => candProj C x j) 2 (trF.Px n) := by
    intro j
    have h1 := hxC j
    rw [hPx] at h1
    exact (memLp_map_measure_iff (measurable_coord j).aestronglyMeasurable
      (measurable_candProj C).aemeasurable).mp h1
  have hu : MemLp (candSignal trF trC n C) 2 (trF.Px n) := by
    have h1 : MemLp (fun x : Fin (trF.p n) → ℝ => ∑ j, candProj C x j * trC.β n j) 2 (trF.Px n) :=
      memLp_finsetSum _ fun j _ => (hxF j).mul_const (trC.β n j)
    exact h1
  have hg : MemLp (trF.signal n) 2 (trF.Px n) :=
    (evariance_lt_top_iff_memLp (measurable_signal trF n).aestronglyMeasurable).mp
      (lt_of_le_of_lt hSNR ENNReal.ofReal_lt_top)
  have hh : MemLp (projGap trF trC n C) 2 (trF.Px n) := by
    have h1 : MemLp (fun x : Fin (trF.p n) → ℝ =>
        trF.α n + trF.signal n x - trC.α n - candSignal trF trC n C x) 2 (trF.Px n) :=
      (((memLp_const (trF.α n)).add hg).sub (memLp_const (trC.α n))).sub hu
    exact h1
  /- The candidate residual on the product space `P_x ⊗ N(0, σ*²)` is `h(x) + e`. -/
  have hRes : ∀ p : (Fin (trF.p n) → ℝ) × ℝ,
      candRes trC n (candProj C p.1, trF.trueMean n p.1 + p.2) = projGap trF trC n C p.1 + p.2 := by
    intro p
    simp only [candRes, TruthSeq.trueMean, projGap, candSignal, TruthSeq.signal]
    ring
  have N0 : ∫ p, (projGap trF trC n C p.1 + p.2)
      ∂((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal)) = 0 := by
    have h1 := hres0
    rw [integral_rowLaw_candProjRow C (candRes trC n) (measurable_candRes trC n)] at h1
    simpa only [hRes] using h1
  have N1 : ∀ j : Fin (trC.p n), ∫ p, candProj C p.1 j * (projGap trF trC n C p.1 + p.2)
      ∂((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal)) = 0 := by
    intro j
    have hFm : Measurable (fun z : (Fin (trC.p n) → ℝ) × ℝ => z.1 j * candRes trC n z) :=
      ((measurable_coord j).comp measurable_fst).mul (measurable_candRes trC n)
    have h1 := horth j
    rw [integral_rowLaw_candProjRow C _ hFm] at h1
    simpa only [hRes] using h1
  have N2 : ∫ p, (projGap trF trC n C p.1 + p.2) ^ 2
      ∂((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal)) = trC.σ n ^ 2 := by
    have hFm : Measurable (fun z : (Fin (trC.p n) → ℝ) × ℝ => candRes trC n z ^ 2) :=
      (measurable_candRes trC n).pow_const 2
    have h1 := hvar
    rw [integral_rowLaw_candProjRow C _ hFm] at h1
    simpa only [hRes] using h1
  /- Square integrability on the product space. -/
  have hH : MemLp (fun p : (Fin (trF.p n) → ℝ) × ℝ => projGap trF trC n C p.1) 2
      ((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal)) := hh.comp_fst _
  have hE : MemLp (fun p : (Fin (trF.p n) → ℝ) × ℝ => p.2) 2
      ((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal)) :=
    (memLp_id_gaussianReal' 2 (by norm_num)).comp_snd _
  have hX : ∀ j : Fin (trC.p n), MemLp (fun p : (Fin (trF.p n) → ℝ) × ℝ => candProj C p.1 j) 2
      ((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal)) := fun j => (hxF j).comp_fst _
  /- Moments of the noise and of products with the noise. -/
  have hEint : ∫ p : (Fin (trF.p n) → ℝ) × ℝ, p.2
      ∂((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal)) = 0 := by
    rw [integral_snd_prob (fun e : ℝ => e)]
    exact integral_id_gaussianReal
  have hE2 : ∫ p : (Fin (trF.p n) → ℝ) × ℝ, p.2 ^ 2
      ∂((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal)) = trF.σ n ^ 2 := by
    rw [integral_snd_prob (fun e : ℝ => e ^ 2), gauss_integral_sq]
    exact Real.coe_toNNReal _ (sq_nonneg _)
  have hHint : ∫ p : (Fin (trF.p n) → ℝ) × ℝ, projGap trF trC n C p.1
      ∂((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal))
        = ∫ x, projGap trF trC n C x ∂(trF.Px n) :=
    integral_fst_prob (projGap trF trC n C)
  have hHE : ∫ p : (Fin (trF.p n) → ℝ) × ℝ, projGap trF trC n C p.1 * p.2
      ∂((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal)) = 0 := by
    have h2 := integral_prod_mul (μ := trF.Px n) (ν := gaussianReal 0 (trF.σ n ^ 2).toNNReal)
      (projGap trF trC n C) (fun e : ℝ => e)
    rw [integral_id_gaussianReal, mul_zero] at h2
    exact h2
  have hH2 : ∫ p : (Fin (trF.p n) → ℝ) × ℝ, projGap trF trC n C p.1 ^ 2
      ∂((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal))
        = ∫ x, projGap trF trC n C x ^ 2 ∂(trF.Px n) :=
    integral_fst_prob (fun x => projGap trF trC n C x ^ 2)
  /- Normal equations on `P_x`: `E h = 0`, `E x_{C j} h = 0`, and `σ_𝒞² = E h² + σ*²`. -/
  have Eh : ∫ x, projGap trF trC n C x ∂(trF.Px n) = 0 := by
    have h1 : ∫ p, (projGap trF trC n C p.1 + p.2)
        ∂((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal))
        = ∫ p, projGap trF trC n C p.1 ∂((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal))
          + ∫ p, p.2 ∂((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal)) :=
      integral_add (hH.integrable one_le_two) (hE.integrable one_le_two)
    have h2 := N0
    rw [h1, hHint, hEint, add_zero] at h2
    exact h2
  have Exh : ∀ j : Fin (trC.p n), ∫ x, candProj C x j * projGap trF trC n C x ∂(trF.Px n) = 0 := by
    intro j
    have hA : Integrable (fun p : (Fin (trF.p n) → ℝ) × ℝ => candProj C p.1 j * projGap trF trC n C p.1)
        ((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal)) := (hX j).integrable_mul hH
    have hB : Integrable (fun p : (Fin (trF.p n) → ℝ) × ℝ => candProj C p.1 j * p.2)
        ((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal)) := (hX j).integrable_mul hE
    have h1 : ∫ p, candProj C p.1 j * (projGap trF trC n C p.1 + p.2)
        ∂((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal))
        = ∫ p, candProj C p.1 j * projGap trF trC n C p.1
            ∂((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal))
          + ∫ p, candProj C p.1 j * p.2 ∂((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal)) := by
      calc ∫ p, candProj C p.1 j * (projGap trF trC n C p.1 + p.2)
            ∂((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal))
          = ∫ p, (candProj C p.1 j * projGap trF trC n C p.1 + candProj C p.1 j * p.2)
            ∂((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal)) :=
            integral_congr_pt fun p => mul_add _ _ _
        _ = _ := integral_add hA hB
    have hXE : ∫ p : (Fin (trF.p n) → ℝ) × ℝ, candProj C p.1 j * p.2
        ∂((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal)) = 0 := by
      have h2 := integral_prod_mul (μ := trF.Px n) (ν := gaussianReal 0 (trF.σ n ^ 2).toNNReal)
        (fun x : Fin (trF.p n) → ℝ => candProj C x j) (fun e : ℝ => e)
      rw [integral_id_gaussianReal, mul_zero] at h2
      exact h2
    have hXH : ∫ p : (Fin (trF.p n) → ℝ) × ℝ, candProj C p.1 j * projGap trF trC n C p.1
        ∂((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal))
          = ∫ x, candProj C x j * projGap trF trC n C x ∂(trF.Px n) :=
      integral_fst_prob (fun x => candProj C x j * projGap trF trC n C x)
    have h3 := N1 j
    rw [h1, hXH, hXE, add_zero] at h3
    exact h3
  have hσ : ∫ x, projGap trF trC n C x ^ 2 ∂(trF.Px n) + trF.σ n ^ 2 = trC.σ n ^ 2 := by
    have hI1 : Integrable (fun p : (Fin (trF.p n) → ℝ) × ℝ => projGap trF trC n C p.1 ^ 2)
        ((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal)) := hH.integrable_sq
    have hI2 : Integrable (fun p : (Fin (trF.p n) → ℝ) × ℝ => 2 * (projGap trF trC n C p.1 * p.2))
        ((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal)) :=
      (hH.integrable_mul hE).const_mul 2
    have hI3 : Integrable (fun p : (Fin (trF.p n) → ℝ) × ℝ => p.2 ^ 2)
        ((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal)) := hE.integrable_sq
    have hI23 : Integrable
        (fun p : (Fin (trF.p n) → ℝ) × ℝ => 2 * (projGap trF trC n C p.1 * p.2) + p.2 ^ 2)
        ((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal)) := hI2.add hI3
    have hsplit : ∫ p, (projGap trF trC n C p.1 + p.2) ^ 2
        ∂((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal))
        = ∫ p, projGap trF trC n C p.1 ^ 2 ∂((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal))
          + (2 * ∫ p, projGap trF trC n C p.1 * p.2
                ∂((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal))
            + ∫ p, p.2 ^ 2 ∂((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal))) := by
      calc ∫ p, (projGap trF trC n C p.1 + p.2) ^ 2
            ∂((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal))
          = ∫ p, (projGap trF trC n C p.1 ^ 2 + (2 * (projGap trF trC n C p.1 * p.2) + p.2 ^ 2))
            ∂((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal)) :=
            integral_congr_pt fun p => by ring
        _ = ∫ p, projGap trF trC n C p.1 ^ 2 ∂((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal))
            + ∫ p, (2 * (projGap trF trC n C p.1 * p.2) + p.2 ^ 2)
              ∂((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal)) :=
            integral_add hI1 hI23
        _ = ∫ p, projGap trF trC n C p.1 ^ 2 ∂((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal))
            + (∫ p, 2 * (projGap trF trC n C p.1 * p.2)
                ∂((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal))
              + ∫ p, p.2 ^ 2 ∂((trF.Px n).prod (gaussianReal 0 (trF.σ n ^ 2).toNNReal))) := by
            rw [integral_add hI2 hI3]
        _ = _ := by rw [integral_const_mul]
    have h3 := N2
    rw [hsplit, hH2, hHE, hE2] at h3
    linarith
  /- `E[x_𝒞ᵀβ^𝒞 · h] = 0`, so `Cov(x_𝒞ᵀβ^𝒞, h) = 0`. -/
  have Euh : ∫ x, candSignal trF trC n C x * projGap trF trC n C x ∂(trF.Px n) = 0 := by
    have e : ∀ x, candSignal trF trC n C x * projGap trF trC n C x
        = ∑ j, trC.β n j * (candProj C x j * projGap trF trC n C x) := by
      intro x
      simp only [candSignal, TruthSeq.signal, Finset.sum_mul]
      exact Finset.sum_congr rfl fun j _ => by ring
    have hI : ∀ j ∈ (Finset.univ : Finset (Fin (trC.p n))),
        Integrable (fun x => trC.β n j * (candProj C x j * projGap trF trC n C x)) (trF.Px n) :=
      fun j _ => ((hxF j).integrable_mul hh).const_mul _
    rw [integral_congr_pt e, integral_finsetSum _ hI]
    simp only [integral_const_mul, Exh, mul_zero, Finset.sum_const_zero]
  have hcov : covariance (candSignal trF trC n C) (projGap trF trC n C) (trF.Px n) = 0 := by
    rw [covariance_eq_sub hu hh]
    simp only [Pi.mul_apply, Euh, Eh, mul_zero, sub_zero]
  /- `Var(xᵀβ*) = Var(x_𝒞ᵀβ^𝒞) + Var(h)`. -/
  have hdec : ∀ x, trF.signal n x
      = (trC.α n - trF.α n) + (candSignal trF trC n C x + projGap trF trC n C x) := by
    intro x
    simp only [projGap]
    ring
  have hXm : AEStronglyMeasurable
      (fun x => candSignal trF trC n C x + projGap trF trC n C x) (trF.Px n) :=
    (hu.add hh).aestronglyMeasurable
  have hvar_eq : variance (trF.signal n) (trF.Px n)
      = variance (candSignal trF trC n C) (trF.Px n) + variance (projGap trF trC n C) (trF.Px n) := by
    have e1 : trF.signal n
        = fun x => (trC.α n - trF.α n) + (candSignal trF trC n C x + projGap trF trC n C x) :=
      funext hdec
    rw [e1, variance_const_add hXm, variance_fun_add hu hh, hcov]
    ring
  have hvarle : variance (candSignal trF trC n C) (trF.Px n) ≤ variance (trF.signal n) (trF.Px n) := by
    rw [hvar_eq]
    linarith [variance_nonneg (projGap trF trC n C) (trF.Px n)]
  have hσle : trF.σ n ^ 2 ≤ trC.σ n ^ 2 := by
    have h0 : 0 ≤ ∫ x, projGap trF trC n C x ^ 2 ∂(trF.Px n) := integral_nonneg fun x => sq_nonneg _
    linarith
  have hκσ : ENNReal.ofReal (κbar * trF.σ n ^ 2) ≤ ENNReal.ofReal (κbar * trC.σ n ^ 2) := by
    rcases le_or_gt 0 κbar with hκ | hκ
    · exact ENNReal.ofReal_le_ofReal (mul_le_mul_of_nonneg_left hσle hκ)
    · have hneg : κbar * trF.σ n ^ 2 ≤ 0 := by nlinarith [sq_nonneg (trF.σ n)]
      rw [ENNReal.ofReal_of_nonpos hneg]
      exact bot_le
  have hEv : evariance (trC.signal n) (trC.Px n) = evariance (candSignal trF trC n C) (trF.Px n) := by
    rw [hPx]
    exact evariance_map_of_measurable (measurable_signal trC n) (measurable_candProj C)
  rw [hEv, ← ofReal_variance hu]
  calc ENNReal.ofReal (variance (candSignal trF trC n C) (trF.Px n))
      ≤ ENNReal.ofReal (variance (trF.signal n) (trF.Px n)) := ENNReal.ofReal_le_ofReal hvarle
    _ = evariance (trF.signal n) (trF.Px n) := ofReal_variance hg
    _ ≤ ENNReal.ofReal (κbar * trF.σ n ^ 2) := hSNR
    _ ≤ ENNReal.ofReal (κbar * trC.σ n ^ 2) := hκσ

/-- **(e) A6.** If the full model satisfies A1 and A6 and the candidate rows are the projections of the full-model
rows (`(trF.rowLaw n).map (candProjRow (C n)) = Q n`, `trF.rowLaw n` being the A1 row law), then under A9′ the
candidate problem satisfies A6 with the same `κ̄`. -/
theorem full_to_cand_boundedSNR {trF trC : TruthSeq} {κbar : ℝ}
    {Q : ∀ n, Measure ((Fin (trC.p n) → ℝ) × ℝ)} {Ω : ℕ → Type} [∀ n, MeasurableSpace (Ω n)]
    {Pstar : ∀ n, Measure (Ω n)} {DnC : ∀ n, Ω n → Data n (trC.p n)}
    (hR : CandGaussianResidual trC Q Ω Pstar DnC) (C : ∀ n, Fin (trC.p n) ↪ Fin (trF.p n))
    (hQ : ∀ n, (trF.rowLaw n).map (candProjRow (C n)) = Q n) (hSNR : BoundedSNR trF κbar) :
    BoundedSNR trC κbar := by
  have hcp := hR.toCandidateProjection
  refine ⟨fun n => ?_⟩
  exact full_to_cand_boundedSNR_at (C n) (Q n) (hQ n)
    (Px_eq_map_of_rowLaw (C n) (Q n) (hQ n) (hR.Px_eq n)) (hcp.px_memLp n)
    (hcp.res_mean_zero n) (hcp.res_orth n) (hcp.res_var_eq n) (hSNR.var_le n)

/-- Under A9′ and the projection relation of `full_to_cand_boundedSNR`, `P_{x_𝒞} = P_x ∘ (x ↦ x_𝒞)⁻¹` (the
hypothesis `hPx` of the A4/A5 transfers). -/
theorem Px_eq_map_of_candGaussianResidual {trF trC : TruthSeq}
    {Q : ∀ n, Measure ((Fin (trC.p n) → ℝ) × ℝ)} {Ω : ℕ → Type} [∀ n, MeasurableSpace (Ω n)]
    {Pstar : ∀ n, Measure (Ω n)} {DnC : ∀ n, Ω n → Data n (trC.p n)}
    (hR : CandGaussianResidual trC Q Ω Pstar DnC) (C : ∀ n, Fin (trC.p n) ↪ Fin (trF.p n))
    (hQ : ∀ n, (trF.rowLaw n).map (candProjRow (C n)) = Q n) (n : ℕ) :
    trC.Px n = (trF.Px n).map (candProj (C n)) :=
  Px_eq_map_of_rowLaw (C n) (Q n) (hQ n) (hR.Px_eq n)

end Cor2

end SmcBvs
