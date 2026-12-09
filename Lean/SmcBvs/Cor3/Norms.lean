import SmcBvs.Cor3.Statement
import SmcBvs.Cor2.LemmaR
import SmcBvs.Cor2G.DetFacts
import SmcBvs.ThmM.PopM0
import SmcBvs.LinAlg.LambdaMinEig

/-!
# Corollary 3 (`cor:coef`): the norms, Lemma `A5:N`(a)–(c), and the design quantity `φ_n(M)` (W2-Norms)

Manuscript: `appendix/A5_cor3.tex` Lemma `A5:N` (l.87–117); `Theory_work/Dept/cor3/COR3.md` C.1. Definitions:
`euclidNorm`, `predNorm`, `stdNorm`, `phiFamily`, `phiN`, `mM` of `Cor3/Statement.lean`.

## Contents
* **Norm identities.** `euclidNorm_nonneg`, `predNorm_nonneg`, `stdNorm_nonneg`; `euclidNorm_sq_eq`,
  `predNorm_sq_eq` (under `∀ j, x_j ∈ L²(P_x)`), `stdNorm_sq_eq`; vanishing on `δ = 0`.
* **Lemma `A5:N`(a)** (sparse support relation, eq. `normrel`): for `δ` supported on `U`,
  `λ_min(Corr(x_U)) ‖δ‖_st² ≤ ‖δ‖_pr² ≤ |U| ‖δ‖_st²`
  (`lambdaMin_corrMat_mul_stdNorm_sq_le_predNorm_sq`, `predNorm_sq_le_card_mul_stdNorm_sq`), and the coordinatewise
  bound `sd(x_j) |δ_j| ≤ ‖δ‖_st` (`sd_mul_abs_le_stdNorm`, no support hypothesis).
  The upper bound uses an elementary Cauchy–Schwarz argument in `L²(P_x)` (no `λ_max`).
* **Lemma `A5:N`(c)** (fixed law, `PopA8 Q`): `λ_min(Σ) ‖δ‖₂² ≤ δᵀΣδ ≤ tr(Σ) ‖δ‖₂²`
  (`pop_euclidNorm_sq_le_pred`, `pop_pred_sq_le_euclid`), `0 < Σ_jj`, and the diagonal-weighted comparison
  (`pop_diag_euclid_equiv`). The upper bound is a Cauchy–Schwarz argument in `L²(Q)`.
* **`φ_n(M)`.** `mem_phiFamily`, `phiFamily_nonempty` (and `_of_le`), `phiN_pos` (and `_of_posDef`),
  `phiN_le_lambdaMin`, and the combination `phiN_mul_stdNorm_sq_le_predNorm_sq`.

Hygiene: no section-level binder blocks, no hidden instances, no unfinished proofs.
-/

noncomputable section
open scoped BigOperators ENNReal Matrix
open MeasureTheory ProbabilityTheory Finset

namespace SmcBvs

namespace Cor3

/-! ## 1. Basic facts on the three norms -/

theorem euclidNorm_nonneg {k : ℕ} (δ : Fin k → ℝ) : 0 ≤ euclidNorm δ := Real.sqrt_nonneg _

theorem predNorm_nonneg (tr : TruthSeq) (n : ℕ) (δ : Fin (tr.p n) → ℝ) : 0 ≤ predNorm tr n δ :=
  Real.sqrt_nonneg _

theorem stdNorm_nonneg (tr : TruthSeq) (n : ℕ) (δ : Fin (tr.p n) → ℝ) : 0 ≤ stdNorm tr n δ :=
  Real.sqrt_nonneg _

/-- Every population variance is nonnegative. -/
theorem var_nonneg (tr : TruthSeq) (n : ℕ) (j : Fin (tr.p n)) : 0 ≤ tr.var n j := by
  first
  | exact variance_nonneg _ _
  | (unfold TruthSeq.var; exact variance_nonneg _ _)

/-- Under `x_j ∈ L²(P_x)`, the quadratic form `δᵀ Var(x_𝒞) δ` is nonnegative. -/
theorem covMat_quad_nonneg (tr : TruthSeq) (n : ℕ)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) (δ : Fin (tr.p n) → ℝ) :
    0 ≤ δ ⬝ᵥ covMat tr n *ᵥ δ := by
  rw [covMat_quad tr n hL2 δ]
  exact integral_nonneg fun x => sq_nonneg _

theorem euclidNorm_sq_eq {k : ℕ} (δ : Fin k → ℝ) : euclidNorm δ ^ 2 = ∑ j, δ j ^ 2 := by
  unfold euclidNorm
  exact Real.sq_sqrt (Finset.sum_nonneg fun j _ => sq_nonneg _)

theorem euclidNorm_sq_eq_dot {k : ℕ} (δ : Fin k → ℝ) : euclidNorm δ ^ 2 = δ ⬝ᵥ δ := by
  rw [euclidNorm_sq_eq]
  simp only [dotProduct, sq]

/-- `‖δ‖_pr² = δᵀ Var(x_𝒞) δ`. -/
theorem predNorm_sq_eq (tr : TruthSeq) (n : ℕ)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) (δ : Fin (tr.p n) → ℝ) :
    predNorm tr n δ ^ 2 = δ ⬝ᵥ covMat tr n *ᵥ δ := by
  unfold predNorm
  exact Real.sq_sqrt (covMat_quad_nonneg tr n hL2 δ)

/-- `‖δ‖_st² = ∑_j Var(x_j) δ_j²`. -/
theorem stdNorm_sq_eq (tr : TruthSeq) (n : ℕ) (δ : Fin (tr.p n) → ℝ) :
    stdNorm tr n δ ^ 2 = ∑ j, tr.var n j * δ j ^ 2 := by
  unfold stdNorm
  exact Real.sq_sqrt (Finset.sum_nonneg fun j _ => mul_nonneg (var_nonneg tr n j) (sq_nonneg _))

/-- The zero vector has Euclidean norm `0`. -/
theorem euclidNorm_eq_zero_of_forall_zero {k : ℕ} {δ : Fin k → ℝ} (hδ : ∀ j, δ j = 0) :
    euclidNorm δ = 0 := by
  have h0 : δ = 0 := funext hδ
  simp [euclidNorm, h0]

/-- `δ = 0` has prediction norm `0` (the empty-support case of `A5:N`(a)). -/
theorem predNorm_eq_zero_of_forall_zero (tr : TruthSeq) (n : ℕ) {δ : Fin (tr.p n) → ℝ}
    (hδ : ∀ j, δ j = 0) : predNorm tr n δ = 0 := by
  have h0 : δ = 0 := funext hδ
  simp [predNorm, h0]

/-- `δ = 0` has standardised norm `0` (the empty-support case of `A5:N`(a)). -/
theorem stdNorm_eq_zero_of_forall_zero (tr : TruthSeq) (n : ℕ) {δ : Fin (tr.p n) → ℝ}
    (hδ : ∀ j, δ j = 0) : stdNorm tr n δ = 0 := by
  have h0 : δ = 0 := funext hδ
  simp [stdNorm, h0]

/-! ## 2. Generic `L²` Cauchy–Schwarz bounds for quadratic forms of centred coordinates -/

/-- A sum over all indices equals the sum over a set outside which the summand vanishes. -/
theorem sum_eq_sum_support {ι : Type*} [Fintype ι] (U : Finset ι) (f : ι → ℝ)
    (hf : ∀ j, j ∉ U → f j = 0) : ∑ j, f j = ∑ j ∈ U, f j := by
  symm
  exact Finset.sum_subset (Finset.subset_univ U) fun j _ hj => hf j hj

/-- `E (∑_{j ∈ s} b_j Y_j)² ≤ |s| ∑_{j ∈ s} b_j² E Y_j²` for `Y_j ∈ L²` (Cauchy–Schwarz with the all-ones vector). -/
theorem integral_sq_sum_le_card_mul {α ι : Type*} [MeasurableSpace α] {μ : Measure α}
    (Y : ι → α → ℝ) (hY : ∀ j, MemLp (Y j) 2 μ) (s : Finset ι) (b : ι → ℝ) :
    ∫ x, (∑ j ∈ s, b j * Y j x) ^ 2 ∂μ
      ≤ (s.card : ℝ) * ∑ j ∈ s, b j ^ 2 * ∫ x, Y j x ^ 2 ∂μ := by
  have hlhs : Integrable (fun x => (∑ j ∈ s, b j * Y j x) ^ 2) μ :=
    (memLp_finsetSum s fun j _ => (hY j).const_mul (b j)).integrable_sq
  have hterm : ∀ j ∈ s, Integrable (fun x => b j ^ 2 * Y j x ^ 2) μ :=
    fun j _ => (hY j).integrable_sq.const_mul (b j ^ 2)
  have hrhs : Integrable (fun x => (s.card : ℝ) * ∑ j ∈ s, b j ^ 2 * Y j x ^ 2) μ :=
    (integrable_finsetSum s hterm).const_mul _
  have hmono : ∫ x, (∑ j ∈ s, b j * Y j x) ^ 2 ∂μ
      ≤ ∫ x, (s.card : ℝ) * ∑ j ∈ s, b j ^ 2 * Y j x ^ 2 ∂μ := by
    refine integral_mono hlhs hrhs fun x => ?_
    show (∑ j ∈ s, b j * Y j x) ^ 2 ≤ (s.card : ℝ) * ∑ j ∈ s, b j ^ 2 * Y j x ^ 2
    have h2 : (∑ j ∈ s, b j * Y j x) ^ 2 ≤ (s.card : ℝ) * ∑ j ∈ s, (b j * Y j x) ^ 2 :=
      sq_sum_le_card_mul_sum_sq
    refine h2.trans (le_of_eq ?_)
    refine congrArg (fun t => (s.card : ℝ) * t) ?_
    exact Finset.sum_congr rfl fun j _ => mul_pow _ _ _
  refine hmono.trans (le_of_eq ?_)
  rw [integral_const_mul, integral_finsetSum s hterm]
  refine congrArg (fun t => (s.card : ℝ) * t) ?_
  exact Finset.sum_congr rfl fun j _ => integral_const_mul _ _

/-- `E (∑_{j ∈ s} b_j Y_j)² ≤ (∑_{j ∈ s} b_j²) (∑_{j ∈ s} E Y_j²)` for `Y_j ∈ L²` (Cauchy–Schwarz). -/
theorem integral_sq_sum_le_sum_sq_mul {α ι : Type*} [MeasurableSpace α] {μ : Measure α}
    (Y : ι → α → ℝ) (hY : ∀ j, MemLp (Y j) 2 μ) (s : Finset ι) (b : ι → ℝ) :
    ∫ x, (∑ j ∈ s, b j * Y j x) ^ 2 ∂μ
      ≤ (∑ j ∈ s, b j ^ 2) * ∑ j ∈ s, ∫ x, Y j x ^ 2 ∂μ := by
  have hlhs : Integrable (fun x => (∑ j ∈ s, b j * Y j x) ^ 2) μ :=
    (memLp_finsetSum s fun j _ => (hY j).const_mul (b j)).integrable_sq
  have hterm : ∀ j ∈ s, Integrable (fun x => Y j x ^ 2) μ :=
    fun j _ => (hY j).integrable_sq
  have hrhs : Integrable (fun x => (∑ j ∈ s, b j ^ 2) * ∑ j ∈ s, Y j x ^ 2) μ :=
    (integrable_finsetSum s hterm).const_mul _
  have hmono : ∫ x, (∑ j ∈ s, b j * Y j x) ^ 2 ∂μ
      ≤ ∫ x, (∑ j ∈ s, b j ^ 2) * ∑ j ∈ s, Y j x ^ 2 ∂μ := by
    refine integral_mono hlhs hrhs fun x => ?_
    show (∑ j ∈ s, b j * Y j x) ^ 2 ≤ (∑ j ∈ s, b j ^ 2) * ∑ j ∈ s, Y j x ^ 2
    exact Finset.sum_mul_sq_le_sq_mul_sq s b (fun j => Y j x)
  refine hmono.trans (le_of_eq ?_)
  rw [integral_const_mul, integral_finsetSum s hterm]

/-! ## 3. Lemma `A5:N`(a): sparse support relation -/

/-- `E (x_j - E x_j)² = Var(x_j)`. -/
theorem integral_sq_centered_eq_var (tr : TruthSeq) (n : ℕ) (j : Fin (tr.p n)) :
    ∫ x, (x j - tr.mean n j) ^ 2 ∂(tr.Px n) = tr.var n j := by
  rw [← covMat_diag tr n j]
  simp only [covMat, Matrix.of_apply]
  exact integral_congr_pt fun x => sq _

/-- The correlation matrix of a candidate subset is Hermitian. -/
theorem corrMat_isHermitian (tr : TruthSeq) (n : ℕ) (T : Finset (Fin (tr.p n))) :
    (corrMat tr n T).IsHermitian := by
  refine Matrix.IsHermitian.ext_iff.mpr fun j k => ?_
  rw [star_trivial]
  show covMat tr n k j / (tr.sd n k * tr.sd n j) = covMat tr n j k / (tr.sd n j * tr.sd n k)
  rw [covMat_comm tr n k j, mul_comm (tr.sd n k) (tr.sd n j)]

/-- `Corr(x_j, x_k) = Cov(x_j, x_k) / (sd(x_j) sd(x_k))`. -/
theorem corr_eq_cov_div (tr : TruthSeq) (n : ℕ) (j k : Fin (tr.p n)) :
    tr.corr n j k = covMat tr n j k / (tr.sd n j * tr.sd n k) := rfl

/-- Pure algebra: `(a x) (S / (a b)) (b y) = x S y` for `a, b ≠ 0`. -/
theorem alg_corr (a b x y S : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) :
    a * x * (S / (a * b)) * (b * y) = x * S * y := by
  have hab : a * b ≠ 0 := mul_ne_zero ha hb
  calc a * x * (S / (a * b)) * (b * y) = x * S * y * ((a * b) * (a * b)⁻¹) := by ring
    _ = x * S * y := by rw [mul_inv_cancel₀ hab, mul_one]

/-- The quadratic form of a matrix on a vector supported on `U` is a double sum over `U`. -/
theorem dot_mulVec_eq_sum_support {p : ℕ} (A : Matrix (Fin p) (Fin p) ℝ) (U : Finset (Fin p))
    (δ : Fin p → ℝ) (hsupp : ∀ j, j ∉ U → δ j = 0) :
    δ ⬝ᵥ A *ᵥ δ = ∑ j ∈ U, ∑ k ∈ U, δ j * A j k * δ k := by
  have h1 : ∀ j, (A *ᵥ δ) j = ∑ k ∈ U, A j k * δ k := by
    intro j
    have h : ∑ k, A j k * δ k = ∑ k ∈ U, A j k * δ k :=
      sum_eq_sum_support U (fun k => A j k * δ k) (fun k hk => by simp [hsupp k hk])
    first
    | simpa only [Matrix.mulVec, dotProduct] using h
    | exact h
  have h3 : δ ⬝ᵥ A *ᵥ δ = ∑ j ∈ U, δ j * (A *ᵥ δ) j :=
    sum_eq_sum_support U (fun j => δ j * (A *ᵥ δ) j) (fun j hj => by simp [hsupp j hj])
  rw [h3]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [h1 j, Finset.mul_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  ring

/-- **Lemma `A5:N`(a), coordinatewise bound** (no support hypothesis): `sd(x_j) |δ_j| ≤ ‖δ‖_st`. -/
theorem sd_mul_abs_le_stdNorm (tr : TruthSeq) (n : ℕ) (δ : Fin (tr.p n) → ℝ)
    (j : Fin (tr.p n)) : tr.sd n j * |δ j| ≤ stdNorm tr n δ := by
  have h1 : tr.sd n j * |δ j| = Real.sqrt (tr.var n j * δ j ^ 2) := by
    simp only [TruthSeq.sd]
    rw [Real.sqrt_mul (var_nonneg tr n j), Real.sqrt_sq_eq_abs]
  rw [h1]
  unfold stdNorm
  apply Real.sqrt_le_sqrt
  exact Finset.single_le_sum (f := fun i => tr.var n i * δ i ^ 2)
    (fun i _ => mul_nonneg (var_nonneg tr n i) (sq_nonneg _)) (Finset.mem_univ j)

/-- **Lemma `A5:N`(a), lower bound** (eq. `normrel`, left): for `δ` supported on a nonempty `U`,
`λ_min(Corr(x_U)) ‖δ‖_st² ≤ ‖δ‖_pr²`. With `w_j = sd(x_j) δ_j` on `U`: `‖δ‖_st² = wᵀw` and
`‖δ‖_pr² = wᵀ Corr(x_U) w ≥ λ_min wᵀw`. -/
theorem lambdaMin_corrMat_mul_stdNorm_sq_le_predNorm_sq (tr : TruthSeq) (n : ℕ)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n))
    (hvar : ∀ j, 0 < tr.var n j) (U : Finset (Fin (tr.p n))) (hU : U.Nonempty)
    (δ : Fin (tr.p n) → ℝ) (hsupp : ∀ j, j ∉ U → δ j = 0) :
    lambdaMin (corrMat tr n U) * stdNorm tr n δ ^ 2 ≤ predNorm tr n δ ^ 2 := by
  haveI : Nonempty U := hU.to_subtype
  obtain ⟨w, hw⟩ : ∃ w : U → ℝ, w = fun j => tr.sd n j * δ j := ⟨_, rfl⟩
  have hwj : ∀ j : U, w j = tr.sd n j * δ j := fun j => congrFun hw j
  have hsd : ∀ j, 0 < tr.sd n j := fun j => Real.sqrt_pos.mpr (hvar j)
  have hray := (le_lambdaMin_iff (corrMat_isHermitian tr n U)
    (lambdaMin (corrMat tr n U))).mp le_rfl w
  -- `wᵀ w = ‖δ‖_st²`
  have hww : w ⬝ᵥ w = stdNorm tr n δ ^ 2 := by
    have e : w ⬝ᵥ w = ∑ j : U, tr.var n j * δ j ^ 2 := by
      simp only [dotProduct]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [hwj j]
      have hs : tr.sd n j * tr.sd n j = tr.var n j := Real.mul_self_sqrt (var_nonneg tr n j)
      linear_combination (δ j ^ 2) * hs
    rw [stdNorm_sq_eq]
    refine e.trans ((Finset.sum_coe_sort U (fun j => tr.var n j * δ j ^ 2)).trans ?_)
    exact (sum_eq_sum_support U (fun j => tr.var n j * δ j ^ 2)
      (fun j hj => by simp [hsupp j hj])).symm
  -- `wᵀ Corr(x_U) w = ‖δ‖_pr²`
  have hwRw : w ⬝ᵥ (corrMat tr n U) *ᵥ w = predNorm tr n δ ^ 2 := by
    rw [predNorm_sq_eq tr n hL2 δ, dot_mulVec_eq_sum_support (covMat tr n) U δ hsupp]
    have e1 : w ⬝ᵥ (corrMat tr n U) *ᵥ w = ∑ j : U, ∑ k : U, w j * tr.corr n j k * w k := by
      simp only [dotProduct, Matrix.mulVec, corrMat, Matrix.of_apply]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun k _ => ?_
      ring
    have e2 : ∑ j : U, ∑ k : U, w j * tr.corr n j k * w k
        = ∑ j : U, ∑ k : U, δ j * covMat tr n j k * δ k := by
      refine Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun k _ => ?_
      rw [hwj j, hwj k, corr_eq_cov_div]
      exact alg_corr _ _ _ _ _ (hsd j).ne' (hsd k).ne'
    have e3 : ∑ j : U, ∑ k : U, δ j * covMat tr n j k * δ k
        = ∑ j ∈ U, ∑ k ∈ U, δ j * covMat tr n j k * δ k := by
      calc ∑ j : U, ∑ k : U, δ j * covMat tr n j k * δ k
          = ∑ j : U, ∑ k ∈ U, δ j * covMat tr n j k * δ k :=
            Finset.sum_congr rfl fun j _ =>
              Finset.sum_coe_sort U (fun k => δ j * covMat tr n j k * δ k)
        _ = ∑ j ∈ U, ∑ k ∈ U, δ j * covMat tr n j k * δ k :=
            Finset.sum_coe_sort U (fun j => ∑ k ∈ U, δ j * covMat tr n j k * δ k)
    exact e1.trans (e2.trans e3)
  rw [hww, hwRw] at hray
  exact hray

/-- **Lemma `A5:N`(a), upper bound** (eq. `normrel`, right): for `δ` supported on `U`,
`‖δ‖_pr² ≤ |U| ‖δ‖_st²`. Cauchy–Schwarz in `L²(P_x)`: `E(∑_{j ∈ U} δ_j (x_j - m_j))² ≤ |U| ∑_{j ∈ U} δ_j² Var(x_j)`.
(No positivity of the variances and no nonemptiness of `U` is needed.) -/
theorem predNorm_sq_le_card_mul_stdNorm_sq (tr : TruthSeq) (n : ℕ)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n))
    (U : Finset (Fin (tr.p n))) (δ : Fin (tr.p n) → ℝ) (hsupp : ∀ j, j ∉ U → δ j = 0) :
    predNorm tr n δ ^ 2 ≤ (U.card : ℝ) * stdNorm tr n δ ^ 2 := by
  have hf : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j - tr.mean n j) 2 (tr.Px n) :=
    fun j => (hL2 j).sub (memLp_const _)
  have h1 : ∫ x, (∑ j ∈ U, δ j * (x j - tr.mean n j)) ^ 2 ∂(tr.Px n)
      ≤ (U.card : ℝ) * ∑ j ∈ U, δ j ^ 2 * ∫ x, (x j - tr.mean n j) ^ 2 ∂(tr.Px n) :=
    integral_sq_sum_le_card_mul
      (fun (j : Fin (tr.p n)) (x : Fin (tr.p n) → ℝ) => x j - tr.mean n j) hf U δ
  have hfull : ∫ x, (∑ j, δ j * (x j - tr.mean n j)) ^ 2 ∂(tr.Px n)
      = ∫ x, (∑ j ∈ U, δ j * (x j - tr.mean n j)) ^ 2 ∂(tr.Px n) := by
    refine integral_congr_pt fun x => ?_
    exact congrArg (fun t => t ^ 2)
      (sum_eq_sum_support U (fun j => δ j * (x j - tr.mean n j))
        (fun j hj => by simp [hsupp j hj]))
  have key : ∫ x, (∑ j, δ j * (x j - tr.mean n j)) ^ 2 ∂(tr.Px n)
      ≤ (U.card : ℝ) * ∑ j ∈ U, δ j ^ 2 * tr.var n j := by
    rw [hfull]
    refine h1.trans (le_of_eq ?_)
    refine congrArg (fun t => (U.card : ℝ) * t) ?_
    exact Finset.sum_congr rfl fun j _ => by rw [integral_sq_centered_eq_var tr n j]
  have hsd : ∑ j ∈ U, δ j ^ 2 * tr.var n j = ∑ j, tr.var n j * δ j ^ 2 := by
    calc ∑ j ∈ U, δ j ^ 2 * tr.var n j = ∑ j ∈ U, tr.var n j * δ j ^ 2 :=
          Finset.sum_congr rfl fun j _ => mul_comm _ _
      _ = ∑ j, tr.var n j * δ j ^ 2 :=
          (sum_eq_sum_support U (fun j => tr.var n j * δ j ^ 2)
            (fun j hj => by simp [hsupp j hj])).symm
  rw [predNorm_sq_eq tr n hL2 δ, stdNorm_sq_eq tr n δ, covMat_quad tr n hL2 δ]
  rw [hsd] at key
  exact key

/-- **Lemma `A5:N`(a), eq. `normrel`** in one statement: `λ_min(Corr(x_U)) ‖δ‖_st² ≤ ‖δ‖_pr² ≤ |U| ‖δ‖_st²`
for `δ` supported on a nonempty `U`. -/
theorem normrel (tr : TruthSeq) (n : ℕ)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n))
    (hvar : ∀ j, 0 < tr.var n j) (U : Finset (Fin (tr.p n))) (hU : U.Nonempty)
    (δ : Fin (tr.p n) → ℝ) (hsupp : ∀ j, j ∉ U → δ j = 0) :
    lambdaMin (corrMat tr n U) * stdNorm tr n δ ^ 2 ≤ predNorm tr n δ ^ 2 ∧
      predNorm tr n δ ^ 2 ≤ (U.card : ℝ) * stdNorm tr n δ ^ 2 :=
  ⟨lambdaMin_corrMat_mul_stdNorm_sq_le_predNorm_sq tr n hL2 hvar U hU δ hsupp,
    predNorm_sq_le_card_mul_stdNorm_sq tr n hL2 U δ hsupp⟩

/-! ## 4. Lemma `A5:N`(c): fixed law, norm equivalence under `PopA8 Q` -/

/-- `E (z_j - E z_j)² = Σ_jj`. -/
theorem integral_sq_centered_eq_popCovX_diag {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (j : Fin k) :
    ∫ z, (z.1 j - popMeanX Q j) ^ 2 ∂Q = popCovX Q j j := by
  simp only [popCovX, Matrix.of_apply]
  exact integral_congr_pt fun z => sq _

/-- **Lemma `A5:N`(c), lower bound:** `λ_min(Σ) ‖δ‖₂² ≤ δᵀ Σ δ` with `Σ = Var(x)` under `Q`
(`Σ` is symmetric; `0 < λ_min(Σ)` under `PopA8 Q` is `pop_lambdaMin_pos`). -/
theorem pop_euclidNorm_sq_le_pred {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (hk : 0 < k)
    (δ : Fin k → ℝ) :
    lambdaMin (popCovX Q) * euclidNorm δ ^ 2 ≤ δ ⬝ᵥ popCovX Q *ᵥ δ := by
  haveI : Nonempty (Fin k) := ⟨⟨0, hk⟩⟩
  rw [euclidNorm_sq_eq_dot]
  exact (le_lambdaMin_iff (ThmM.popCovX_symm Q) (lambdaMin (popCovX Q))).mp le_rfl δ

/-- `0 < λ_min(Var(x))` under `PopA8 Q` (`Lemma A3:M0(a)`). -/
theorem pop_lambdaMin_pos {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (hPop : ThmM.PopA8 Q)
    (hk : 0 < k) : 0 < lambdaMin (popCovX Q) :=
  ThmM.lambdaMin_popCovX_pos Q hPop hk

/-- Under `PopA8 Q`, every candidate has positive variance: `0 < Σ_jj`. -/
theorem pop_diag_pos {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (hPop : ThmM.PopA8 Q) (j : Fin k) :
    0 < popCovX Q j j :=
  ThmM.popCovX_diag_pos Q hPop j

/-- **Lemma `A5:N`(c), upper bound:** `δᵀ Σ δ ≤ tr(Σ) ‖δ‖₂²` (Cauchy–Schwarz in `L²(Q)`). -/
theorem pop_pred_sq_le_euclid {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (hPop : ThmM.PopA8 Q)
    (δ : Fin k → ℝ) :
    δ ⬝ᵥ popCovX Q *ᵥ δ ≤ (∑ j, popCovX Q j j) * euclidNorm δ ^ 2 := by
  have hm := hPop.toPopMoments
  have hY : ∀ j, MemLp (fun z : (Fin k → ℝ) × ℝ => z.1 j - popMeanX Q j) 2 Q :=
    ThmM.memLp_xc Q hm
  have h1 : ∫ z, (∑ j, δ j * (z.1 j - popMeanX Q j)) ^ 2 ∂Q
      ≤ (∑ j, δ j ^ 2) * ∑ j, ∫ z, (z.1 j - popMeanX Q j) ^ 2 ∂Q :=
    integral_sq_sum_le_sum_sq_mul
      (fun (j : Fin k) (z : (Fin k → ℝ) × ℝ) => z.1 j - popMeanX Q j) hY Finset.univ δ
  rw [ThmM.popCovX_quad Q hm δ, euclidNorm_sq_eq]
  refine h1.trans (le_of_eq ?_)
  rw [show (∑ j, ∫ z, (z.1 j - popMeanX Q j) ^ 2 ∂Q) = ∑ j, popCovX Q j j from
    Finset.sum_congr rfl fun j _ => integral_sq_centered_eq_popCovX_diag Q j]
  exact mul_comm _ _

/-- **Lemma `A5:N`(c)** (fixed-law norm equivalence): under `PopA8 Q` there are constants `0 < c₁, c₂`, depending
only on `Q`, with `c₁ ‖δ‖₂² ≤ δᵀ Var(x) δ ≤ c₂ ‖δ‖₂²` for all `δ` (explicitly `c₁ = λ_min(Σ)`, `c₂ = tr Σ`). -/
theorem pop_euclid_equiv_pred {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (hPop : ThmM.PopA8 Q)
    (hk : 0 < k) :
    ∃ c₁ c₂ : ℝ, 0 < c₁ ∧ 0 < c₂ ∧ ∀ δ : Fin k → ℝ,
      c₁ * euclidNorm δ ^ 2 ≤ δ ⬝ᵥ popCovX Q *ᵥ δ ∧
        δ ⬝ᵥ popCovX Q *ᵥ δ ≤ c₂ * euclidNorm δ ^ 2 := by
  haveI : Nonempty (Fin k) := ⟨⟨0, hk⟩⟩
  refine ⟨lambdaMin (popCovX Q), ∑ j, popCovX Q j j, pop_lambdaMin_pos Q hPop hk, ?_,
    fun δ => ⟨pop_euclidNorm_sq_le_pred Q hk δ, pop_pred_sq_le_euclid Q hPop δ⟩⟩
  exact Finset.sum_pos (fun j _ => pop_diag_pos Q hPop j) Finset.univ_nonempty

/-- **Lemma `A5:N`(c)** (diagonal-weighted comparison, the standardised norm of the fixed law): under `PopA8 Q`
there are constants `0 < c₁, c₂` (`c₁ = min_j Σ_jj`, `c₂ = tr Σ`) with
`c₁ ‖δ‖₂² ≤ ∑_j Σ_jj δ_j² ≤ c₂ ‖δ‖₂²`. -/
theorem pop_diag_euclid_equiv {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (hPop : ThmM.PopA8 Q)
    (hk : 0 < k) :
    ∃ c₁ c₂ : ℝ, 0 < c₁ ∧ 0 < c₂ ∧ ∀ δ : Fin k → ℝ,
      c₁ * euclidNorm δ ^ 2 ≤ ∑ j, popCovX Q j j * δ j ^ 2 ∧
        ∑ j, popCovX Q j j * δ j ^ 2 ≤ c₂ * euclidNorm δ ^ 2 := by
  haveI : Nonempty (Fin k) := ⟨⟨0, hk⟩⟩
  have hpos : ∀ j, 0 < popCovX Q j j := fun j => pop_diag_pos Q hPop j
  refine ⟨Finset.univ.inf' Finset.univ_nonempty (fun j => popCovX Q j j),
    ∑ j, popCovX Q j j, ?_, ?_, ?_⟩
  · exact (Finset.lt_inf'_iff _).mpr fun j _ => hpos j
  · exact Finset.sum_pos (fun j _ => hpos j) Finset.univ_nonempty
  · intro δ
    rw [euclidNorm_sq_eq]
    constructor
    · rw [Finset.mul_sum]
      exact Finset.sum_le_sum fun j _ =>
        mul_le_mul_of_nonneg_right (Finset.inf'_le _ (Finset.mem_univ j)) (sq_nonneg _)
    · rw [Finset.sum_mul]
      refine Finset.sum_le_sum fun j _ => mul_le_mul_of_nonneg_left ?_ (hpos j).le
      exact Finset.single_le_sum (f := fun i => δ i ^ 2) (fun i _ => sq_nonneg _)
        (Finset.mem_univ j)

/-! ## 5. The design quantity `φ_n(M)` -/

/-- Membership in the family `{U : S₀^𝒞 ⊆ U, 1 ≤ |U| ≤ m}`. -/
theorem mem_phiFamily (tr : TruthSeq) (n m : ℕ) (U : Finset (Fin (tr.p n))) :
    U ∈ phiFamily tr n m ↔ tr.S0 n ⊆ U ∧ 1 ≤ U.card ∧ U.card ≤ m := by
  first
  | (unfold phiFamily; simp only [Finset.mem_filter, Finset.mem_univ, true_and])
  | simp [phiFamily]

/-- The family `{U : S₀^𝒞 ⊆ U, 1 ≤ |U| ≤ m}` is nonempty as soon as `|S₀^𝒞| ≤ m`, `1 ≤ m`, `1 ≤ p`
(take `U = S₀^𝒞` if it is nonempty and a singleton otherwise). -/
theorem phiFamily_nonempty_of_le (tr : TruthSeq) (n m : ℕ) (hS0 : (tr.S0 n).card ≤ m)
    (hm : 1 ≤ m) (hp : 1 ≤ tr.p n) : (phiFamily tr n m).Nonempty := by
  by_cases h : (tr.S0 n).Nonempty
  · refine ⟨tr.S0 n, (mem_phiFamily tr n m _).mpr ⟨Finset.Subset.refl _, ?_, hS0⟩⟩
    exact Nat.succ_le_of_lt (Finset.card_pos.mpr h)
  · have hz : tr.S0 n = ∅ := Finset.not_nonempty_iff_eq_empty.mp h
    have hi : 0 < tr.p n := Nat.lt_of_lt_of_le Nat.zero_lt_one hp
    refine ⟨{(⟨0, hi⟩ : Fin (tr.p n))}, (mem_phiFamily tr n m _).mpr ⟨?_, ?_, ?_⟩⟩
    · rw [hz]
      exact Finset.empty_subset _
    · exact (Finset.card_singleton (⟨0, hi⟩ : Fin (tr.p n))).symm.le
    · exact (Finset.card_singleton (⟨0, hi⟩ : Fin (tr.p n))).le.trans hm

/-- `m_M ≥ 1` for `C₁ > 0`, `M > 0`. -/
theorem one_le_mM (sC : ℕ) {C1 M : ℝ} (hC1 : 0 < C1) (hM : 0 < M) : 1 ≤ mM sC C1 M := by
  have h : 0 < ⌈C1 * M⌉₊ := Nat.ceil_pos.mpr (mul_pos hC1 hM)
  unfold mM
  omega

/-- `s_𝒞 ≤ m_M`. -/
theorem le_mM (sC : ℕ) (C1 M : ℝ) : sC ≤ mM sC C1 M := by
  unfold mM
  omega

/-- Under A10 (`|S₀^𝒞| ≤ s_𝒞`) and A3 (`2 ≤ p` for `n ≥ 2`), for `C₁ > 0`, `M > 0`: the family of `φ_n(M)` is nonempty. -/
theorem phiFamily_nonempty {tr : TruthSeq} {sC : ℕ} {A C1 M : ℝ} (hSp : Sparsity tr sC)
    (hDim : Dimension tr A) (n : ℕ) (hn : 2 ≤ n) (hC1 : 0 < C1) (hM : 0 < M) :
    (phiFamily tr n (mM sC C1 M)).Nonempty := by
  have hp : 1 ≤ tr.p n := by
    have := (hDim.bounds n hn).1
    omega
  exact phiFamily_nonempty_of_le tr n _
    ((hSp.card_S0_le n).trans (le_mM sC C1 M)) (one_le_mM sC hC1 hM) hp

/-- `φ_n(M) > 0` whenever every `Corr(x_T)` is positive definite and the family is nonempty. -/
theorem phiN_pos_of_posDef (tr : TruthSeq) (n m : ℕ)
    (hpd : ∀ T : Finset (Fin (tr.p n)), (corrMat tr n T).PosDef)
    (hne : (phiFamily tr n m).Nonempty) : 0 < phiN tr n m := by
  unfold phiN
  rw [dif_pos hne]
  refine (Finset.lt_inf'_iff _).mpr fun U hU => ?_
  have hU1 : 1 ≤ U.card := ((mem_phiFamily tr n m U).mp hU).2.1
  haveI : Nonempty U :=
    (Finset.card_pos.mp (Nat.lt_of_lt_of_le Nat.zero_lt_one hU1)).to_subtype
  exact ThmM.lambdaMin_pos_of_posDef (hpd U)

/-- **`φ_n(M) > 0`** under A9′, A10, A3, for `n ≥ 2`, `C₁ > 0`, `M > 0` (`Var(x_𝒞) ≻ 0`, hence `Corr(x_T) ≻ 0`
for every nonempty `T`). -/
theorem phiN_pos {tr : TruthSeq} {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)} {Ω : ℕ → Type}
    [∀ n, MeasurableSpace (Ω n)] {Pstar : ∀ n, Measure (Ω n)}
    {DnC : ∀ n, Ω n → Data n (tr.p n)} {sC : ℕ} {A C1 M : ℝ}
    (hR : CandGaussianResidual tr Q Ω Pstar DnC) (hSp : Sparsity tr sC) (hDim : Dimension tr A)
    (n : ℕ) (hn : 2 ≤ n) (hC1 : 0 < C1) (hM : 0 < M) :
    0 < phiN tr n (mM sC C1 M) :=
  phiN_pos_of_posDef tr n _ (fun T => hR.toCandidateProjection.corrMat_posDef n T)
    (phiFamily_nonempty hSp hDim n hn hC1 hM)

/-- `φ_n ≤ λ_min Corr(x_U)` for every `U` of the family. -/
theorem phiN_le_lambdaMin (tr : TruthSeq) (n m : ℕ) (U : Finset (Fin (tr.p n)))
    (hS0 : tr.S0 n ⊆ U) (h1 : 1 ≤ U.card) (hm : U.card ≤ m) :
    phiN tr n m ≤ lambdaMin (corrMat tr n U) := by
  have hmem : U ∈ phiFamily tr n m := (mem_phiFamily tr n m U).mpr ⟨hS0, h1, hm⟩
  have hne : (phiFamily tr n m).Nonempty := ⟨U, hmem⟩
  unfold phiN
  rw [dif_pos hne]
  exact Finset.inf'_le _ hmem

/-- **Combination used in (II-a):** for `δ` supported on a set `U` of the family,
`φ_n ‖δ‖_st² ≤ ‖δ‖_pr²`. -/
theorem phiN_mul_stdNorm_sq_le_predNorm_sq (tr : TruthSeq) (n m : ℕ)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n))
    (hvar : ∀ j, 0 < tr.var n j) (U : Finset (Fin (tr.p n))) (hS0 : tr.S0 n ⊆ U)
    (h1 : 1 ≤ U.card) (hm : U.card ≤ m) (δ : Fin (tr.p n) → ℝ) (hsupp : ∀ j, j ∉ U → δ j = 0) :
    phiN tr n m * stdNorm tr n δ ^ 2 ≤ predNorm tr n δ ^ 2 :=
  (mul_le_mul_of_nonneg_right (phiN_le_lambdaMin tr n m U hS0 h1 hm) (sq_nonneg _)).trans
    (lambdaMin_corrMat_mul_stdNorm_sq_le_predNorm_sq tr n hL2 hvar U
      (Finset.card_pos.mp (Nat.lt_of_lt_of_le Nat.zero_lt_one h1)) δ hsupp)

end Cor3

end SmcBvs
