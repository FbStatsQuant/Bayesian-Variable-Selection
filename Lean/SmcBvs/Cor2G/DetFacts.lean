import SmcBvs.Cor2G.Statement
import SmcBvs.LinAlg.Spectral
import SmcBvs.Prior.Lemmas
import SmcBvs.Posterior.ClosedForm

/-!
# Corollary 2G: route-independent deterministic facts (W4-Det)

File owned by worker W4-Det.  Everything here is deterministic and independent of the proof route of
Corollary 2G (`COR2G.md` §B, appendix `A4_cor2g_part1.tex`, `A4_cor2g_part2.tex`).

## Contents
* **A. `CandidateProjection` (A9″) covariance facts**:
  `covMat_isHermitian`, `covMat_posSemidef`, `covMat_posDef`, `CandidateProjection.var_pos`,
  `CandidateProjection.corrMat_posDef`, and the exact best-linear-predictor characterisation
  `CandidateProjection.blp_unique` (`eq:pseudo`, deviation D-G1).
* **B. (D3) prior identity**: `sum_wPrior_subsets_eq_one` and the multi-step ratio bound `wPrior_div_le_pow`
  (the one-step bound is `wPrior_ratio_le` in `Prior/Lemmas.lean`).
* **C. (D1), (D2), (D5), (D10) smoother and determinant bounds** for the column-subset smoother
  `M_S = Msmooth n (colSub A S)` with projection `P_S = colProj (colSub A S)`.
* **D. (D11) posterior-ratio bound** between a model `S` and an enlargement `S ∪ S₀ ∈ Ω`.

-/

set_option linter.unusedSectionVars false

noncomputable section
open scoped BigOperators
open MeasureTheory ProbabilityTheory Matrix

namespace SmcBvs

/-! ## A. The covariance matrix of the candidate design under A9″ -/

section Cov

/-- Pointwise equal integrands have equal integrals. -/
lemma integral_congr_pt {α : Type*} [MeasurableSpace α] {μ : Measure α} {f g : α → ℝ}
    (h : ∀ x, f x = g x) : ∫ x, f x ∂μ = ∫ x, g x ∂μ :=
  integral_congr_ae (Filter.Eventually.of_forall h)

lemma covMat_comm (tr : TruthSeq) (n : ℕ) (j k : Fin (tr.p n)) :
    covMat tr n j k = covMat tr n k j := by
  simp only [covMat, Matrix.of_apply]
  exact integral_congr_pt fun x => mul_comm _ _

/-- `Var(x_𝒞)` is Hermitian (symmetric). -/
theorem covMat_isHermitian (tr : TruthSeq) (n : ℕ) : (covMat tr n).IsHermitian :=
  Matrix.IsHermitian.ext_iff.mpr fun j k => by
    rw [star_trivial]
    exact covMat_comm tr n k j

/-- Quadratic form of the covariance matrix: `vᵀ Σ v = E (∑_j v_j (x_j - E x_j))²`. -/
lemma covMat_quad (tr : TruthSeq) (n : ℕ)
    (hL : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) (v : Fin (tr.p n) → ℝ) :
    v ⬝ᵥ (covMat tr n) *ᵥ v = ∫ x, (∑ j, v j * (x j - tr.mean n j)) ^ 2 ∂(tr.Px n) := by
  have hf : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j - tr.mean n j) 2 (tr.Px n) :=
    fun j => (hL j).sub (memLp_const _)
  have hint : ∀ j k, Integrable
      (fun x : Fin (tr.p n) → ℝ => (x j - tr.mean n j) * (x k - tr.mean n k)) (tr.Px n) :=
    fun j k => (hf j).integrable_mul (hf k)
  have hI2 : ∀ j k, Integrable (fun x : Fin (tr.p n) → ℝ =>
      v j * v k * ((x j - tr.mean n j) * (x k - tr.mean n k))) (tr.Px n) :=
    fun j k => (hint j k).const_mul _
  have hI1 : ∀ j ∈ (Finset.univ : Finset (Fin (tr.p n))), Integrable (fun x : Fin (tr.p n) → ℝ =>
      ∑ k, v j * v k * ((x j - tr.mean n j) * (x k - tr.mean n k))) (tr.Px n) :=
    fun j _ => integrable_finsetSum _ (fun k _ => hI2 j k)
  have e1 : ∀ x : Fin (tr.p n) → ℝ, (∑ j, v j * (x j - tr.mean n j)) ^ 2
      = ∑ j, ∑ k, v j * v k * ((x j - tr.mean n j) * (x k - tr.mean n k)) := by
    intro x
    rw [sq, Finset.sum_mul_sum]
    exact Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun k _ => by ring
  have hcongr : ∫ x, (∑ j, v j * (x j - tr.mean n j)) ^ 2 ∂(tr.Px n)
      = ∫ x, ∑ j, ∑ k, v j * v k * ((x j - tr.mean n j) * (x k - tr.mean n k)) ∂(tr.Px n) :=
    integral_congr_pt e1
  rw [hcongr, integral_finsetSum _ hI1]
  simp only [dotProduct, Matrix.mulVec]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [integral_finsetSum _ (fun k _ => hI2 j k), Finset.mul_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [integral_const_mul]
  simp only [covMat, Matrix.of_apply]
  ring

/-- `Var(x_𝒞) ⪰ 0` when every coordinate is square integrable. -/
theorem covMat_posSemidef (tr : TruthSeq) (n : ℕ)
    (hL : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) :
    (covMat tr n).PosSemidef := by
  refine Matrix.PosSemidef.of_dotProduct_mulVec_nonneg (covMat_isHermitian tr n) fun v => ?_
  simp only [star_trivial]
  rw [covMat_quad tr n hL v]
  exact integral_nonneg fun x => sq_nonneg _

/-- The diagonal of `Σ` is the variance. -/
lemma covMat_diag (tr : TruthSeq) (n : ℕ) (j : Fin (tr.p n)) : covMat tr n j j = tr.var n j := by
  unfold TruthSeq.var
  rw [variance_eq_integral (μ := tr.Px n) (measurable_pi_apply j).aemeasurable]
  simp only [covMat, Matrix.of_apply, TruthSeq.mean]
  exact integral_congr_pt fun x => (sq _).symm

variable {tr : TruthSeq} {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)}
  {P : ∀ n, Measure (Data n (tr.p n))}

/-- Under A9″ the design marginal has square-integrable coordinates (transport of `x_memLp` along `Px_eq`). -/
theorem CandidateProjection.px_memLp (h : CandidateProjection tr Q P) (n : ℕ) (j : Fin (tr.p n)) :
    MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n) := by
  rw [← h.Px_eq n]
  exact (memLp_map_measure_iff (measurable_pi_apply j).aestronglyMeasurable
    measurable_fst.aemeasurable).mpr (h.x_memLp n j)

/-- **`Var(x_𝒞) ≻ 0`** under A9″ (positive semidefinite plus `cov_nonsing`). -/
theorem covMat_posDef (h : CandidateProjection tr Q P) (n : ℕ) : (covMat tr n).PosDef :=
  ((covMat_posSemidef tr n (h.px_memLp n)).posDef_iff_det_ne_zero).mpr (h.cov_nonsing n)

/-- Every candidate has a strictly positive variance (from `covMat_posDef` at the `j`-th unit vector). -/
theorem CandidateProjection.var_pos (h : CandidateProjection tr Q P) (n : ℕ) (j : Fin (tr.p n)) :
    0 < tr.var n j := by
  rw [← covMat_diag tr n j]
  exact (covMat_posDef h n).diag_pos

/-- Every candidate has a strictly positive standard deviation. -/
theorem CandidateProjection.sd_pos (h : CandidateProjection tr Q P) (n : ℕ) (j : Fin (tr.p n)) :
    0 < tr.sd n j :=
  Real.sqrt_pos.mpr (h.var_pos n j)

/-- **The correlation matrix of every candidate subset is positive definite** under A9″. -/
theorem CandidateProjection.corrMat_posDef (h : CandidateProjection tr Q P) (n : ℕ)
    (T : Finset (Fin (tr.p n))) : (corrMat tr n T).PosDef := by
  have hpd := covMat_posDef h n
  have hsd : ∀ j, 0 < tr.sd n j := h.sd_pos n
  have hcorr : ∀ j k : Fin (tr.p n),
      tr.corr n j k = covMat tr n j k / (tr.sd n j * tr.sd n k) := fun j k => rfl
  refine Matrix.PosDef.of_dotProduct_mulVec_pos ?_ ?_
  · refine Matrix.IsHermitian.ext_iff.mpr fun j k => ?_
    rw [star_trivial]
    show covMat tr n k j / (tr.sd n k * tr.sd n j) = covMat tr n j k / (tr.sd n j * tr.sd n k)
    rw [covMat_comm tr n k j, mul_comm (tr.sd n k) (tr.sd n j)]
  · intro v hv
    obtain ⟨w, hw⟩ : ∃ w : T → ℝ, w = fun j => v j / tr.sd n j := ⟨_, rfl⟩
    have hw0 : w ≠ 0 := by
      intro h0
      apply hv
      funext j
      have h1 := congrFun h0 j
      rw [hw] at h1
      simp only [Pi.zero_apply, div_eq_zero_iff] at h1
      rcases h1 with h1 | h1
      · exact h1
      · exact absurd h1 (hsd j).ne'
    have hpos := (hpd.submatrix (e := (Subtype.val : T → Fin (tr.p n)))
      Subtype.val_injective).dotProduct_mulVec_pos hw0
    have heq : star v ⬝ᵥ (corrMat tr n T *ᵥ v)
        = star w ⬝ᵥ ((covMat tr n).submatrix Subtype.val Subtype.val *ᵥ w) := by
      simp only [star_trivial, dotProduct, Matrix.mulVec, corrMat, Matrix.of_apply,
        Matrix.submatrix_apply, hw]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [Finset.mul_sum, Finset.mul_sum]
      refine Finset.sum_congr rfl fun k _ => ?_
      rw [hcorr]
      ring
    rw [heq]
    exact hpos

/-! ### The best linear predictor is the unique minimiser of the squared error (`eq:pseudo`) -/

/-- Square-integrability of an affine combination `a + ∑ᵢ fᵢ bᵢ` of square-integrable functions. -/
lemma memLp_lin {Z : Type*} [MeasurableSpace Z] {μ : Measure Z} [IsFiniteMeasure μ]
    {ι : Type*} [Fintype ι] (f : ι → Z → ℝ) (hf : ∀ i, MemLp (f i) 2 μ) (a : ℝ) (b : ι → ℝ) :
    MemLp (fun z => a + ∑ i, f i z * b i) 2 μ :=
  (memLp_const a).add (memLp_finsetSum _ fun i _ => (hf i).mul_const (b i))

/-- Linearity of `E[ε · (a + ∑ᵢ fᵢ bᵢ)]` for square-integrable `ε`, `fᵢ`. -/
lemma integral_mul_lin {Z : Type*} [MeasurableSpace Z] {μ : Measure Z} [IsFiniteMeasure μ]
    {ι : Type*} [Fintype ι] (ε : Z → ℝ) (f : ι → Z → ℝ) (a : ℝ) (b : ι → ℝ)
    (hε : MemLp ε 2 μ) (hf : ∀ i, MemLp (f i) 2 μ) :
    ∫ z, ε z * (a + ∑ i, f i z * b i) ∂μ = a * ∫ z, ε z ∂μ + ∑ i, b i * ∫ z, ε z * f i z ∂μ := by
  have h1 : Integrable ε μ := hε.integrable one_le_two
  have h2 : ∀ i, Integrable (fun z => ε z * f i z) μ := fun i => hε.integrable_mul (hf i)
  have h3 : ∀ i, Integrable (fun z => b i * (ε z * f i z)) μ := fun i => (h2 i).const_mul (b i)
  have h3' : ∀ i ∈ (Finset.univ : Finset ι), Integrable (fun z => b i * (ε z * f i z)) μ :=
    fun i _ => h3 i
  have hs : Integrable (fun z => ∑ i, b i * (ε z * f i z)) μ :=
    integrable_finsetSum _ h3'
  have ha : Integrable (fun z => a * ε z) μ := h1.const_mul a
  have e : ∀ z, ε z * (a + ∑ i, f i z * b i) = a * ε z + ∑ i, b i * (ε z * f i z) := by
    intro z
    rw [mul_add, Finset.mul_sum, mul_comm (ε z) a]
    congr 1
    exact Finset.sum_congr rfl fun i _ => by ring
  calc ∫ z, ε z * (a + ∑ i, f i z * b i) ∂μ
      = ∫ z, (a * ε z + ∑ i, b i * (ε z * f i z)) ∂μ := integral_congr_pt e
    _ = a * ∫ z, ε z ∂μ + ∑ i, b i * ∫ z, ε z * f i z ∂μ := by
      rw [integral_add ha hs, integral_const_mul, integral_finsetSum _ h3']
      simp only [integral_const_mul]

/-- `E z.1_j = E x_j`: the row marginal of the candidates is `Px`. -/
lemma CandidateProjection.integral_fst (h : CandidateProjection tr Q P) (n : ℕ)
    (F : (Fin (tr.p n) → ℝ) → ℝ) (hF : Measurable F) :
    ∫ z, F z.1 ∂(Q n) = ∫ x, F x ∂(tr.Px n) := by
  rw [← h.Px_eq n]
  exact (integral_map measurable_fst.aemeasurable hF.aestronglyMeasurable).symm

lemma CandidateProjection.integral_coord (h : CandidateProjection tr Q P) (n : ℕ)
    (j : Fin (tr.p n)) : ∫ z, z.1 j ∂(Q n) = tr.mean n j :=
  h.integral_fst n (fun x => x j) (measurable_pi_apply j)

/-- The projection residual `ε_𝒞` is square integrable. -/
lemma CandidateProjection.memLp_candRes (h : CandidateProjection tr Q P) (n : ℕ) :
    MemLp (candRes tr n) 2 (Q n) := by
  haveI := h.Q_prob n
  have hlin : MemLp (fun z : (Fin (tr.p n) → ℝ) × ℝ => tr.α n + ∑ j, z.1 j * tr.β n j) 2 (Q n) :=
    memLp_lin (fun j (z : (Fin (tr.p n) → ℝ) × ℝ) => z.1 j) (h.x_memLp n) (tr.α n) (tr.β n)
  have hc : candRes tr n
      = fun z : (Fin (tr.p n) → ℝ) × ℝ => z.2 - (tr.α n + ∑ j, z.1 j * tr.β n j) := rfl
  rw [hc]
  exact (h.y_memLp n).sub hlin

/-- Pythagoras for the squared error: `E (y - α' - xᵀβ')² = σ² + E (a + xᵀb)²` with `a = α - α'`,
`b = β - β'` (uses `E ε = 0`, `E x_j ε = 0`, `E ε² = σ²`). -/
lemma CandidateProjection.blp_obj_eq (h : CandidateProjection tr Q P) (n : ℕ) (α' : ℝ)
    (β' : Fin (tr.p n) → ℝ) :
    ∫ z, (z.2 - α' - ∑ j, z.1 j * β' j) ^ 2 ∂(Q n)
      = tr.σ n ^ 2 + ∫ z, ((tr.α n - α') + ∑ j, z.1 j * (tr.β n j - β' j)) ^ 2 ∂(Q n) := by
  haveI := h.Q_prob n
  obtain ⟨a, ha⟩ : ∃ a : ℝ, a = tr.α n - α' := ⟨_, rfl⟩
  obtain ⟨b, hb⟩ : ∃ b : Fin (tr.p n) → ℝ, b = fun j => tr.β n j - β' j := ⟨_, rfl⟩
  have hε := h.memLp_candRes n
  have hu : MemLp (fun z : (Fin (tr.p n) → ℝ) × ℝ => a + ∑ j, z.1 j * b j) 2 (Q n) :=
    memLp_lin (fun j (z : (Fin (tr.p n) → ℝ) × ℝ) => z.1 j) (h.x_memLp n) a b
  have hεu : Integrable (fun z => candRes tr n z * (a + ∑ j, z.1 j * b j)) (Q n) :=
    hε.integrable_mul hu
  have horth' : ∀ i, ∫ z, candRes tr n z * z.1 i ∂(Q n) = 0 := fun i => by
    calc ∫ z, candRes tr n z * z.1 i ∂(Q n) = ∫ z, z.1 i * candRes tr n z ∂(Q n) :=
          integral_congr_pt fun z => mul_comm _ _
      _ = 0 := h.res_orth n i
  have horth : ∫ z, candRes tr n z * (a + ∑ j, z.1 j * b j) ∂(Q n) = 0 := by
    rw [integral_mul_lin (candRes tr n) (fun j (z : (Fin (tr.p n) → ℝ) × ℝ) => z.1 j) a b hε
      (h.x_memLp n)]
    simp only [horth', h.res_mean_zero n, mul_zero, Finset.sum_const_zero, add_zero]
  have hpt : ∀ z : (Fin (tr.p n) → ℝ) × ℝ,
      z.2 - α' - ∑ j, z.1 j * β' j = candRes tr n z + (a + ∑ j, z.1 j * b j) := by
    intro z
    have e : ∑ j, z.1 j * b j = ∑ j, z.1 j * tr.β n j - ∑ j, z.1 j * β' j := by
      rw [← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun j _ => by simp only [hb]; ring
    rw [e, ha]
    simp only [candRes, TruthSeq.trueMean]
    ring
  have hsq : ∀ z : (Fin (tr.p n) → ℝ) × ℝ, (z.2 - α' - ∑ j, z.1 j * β' j) ^ 2
      = candRes tr n z ^ 2 + 2 * (candRes tr n z * (a + ∑ j, z.1 j * b j))
        + (a + ∑ j, z.1 j * b j) ^ 2 := by
    intro z; rw [hpt z]; ring
  have hint1 : Integrable (fun z => candRes tr n z ^ 2) (Q n) := hε.integrable_sq
  have hint2 : Integrable (fun z : (Fin (tr.p n) → ℝ) × ℝ => (a + ∑ j, z.1 j * b j) ^ 2) (Q n) :=
    hu.integrable_sq
  have hint12 : Integrable (fun z : (Fin (tr.p n) → ℝ) × ℝ =>
      candRes tr n z ^ 2 + 2 * (candRes tr n z * (a + ∑ j, z.1 j * b j))) (Q n) :=
    hint1.add (hεu.const_mul 2)
  have hint1' : Integrable (fun z : (Fin (tr.p n) → ℝ) × ℝ =>
      2 * (candRes tr n z * (a + ∑ j, z.1 j * b j))) (Q n) := hεu.const_mul 2
  have hb' : ∀ z : (Fin (tr.p n) → ℝ) × ℝ,
      (tr.α n - α') + ∑ j, z.1 j * (tr.β n j - β' j) = a + ∑ j, z.1 j * b j := by
    intro z; simp only [ha, hb]
  calc ∫ z, (z.2 - α' - ∑ j, z.1 j * β' j) ^ 2 ∂(Q n)
      = ∫ z, (candRes tr n z ^ 2 + 2 * (candRes tr n z * (a + ∑ j, z.1 j * b j))
          + (a + ∑ j, z.1 j * b j) ^ 2) ∂(Q n) := integral_congr_pt hsq
    _ = tr.σ n ^ 2 + ∫ z, (a + ∑ j, z.1 j * b j) ^ 2 ∂(Q n) := by
      rw [integral_add hint12 hint2, integral_add hint1 hint1', integral_const_mul, horth,
        h.res_var_eq n]
      ring
    _ = tr.σ n ^ 2 + ∫ z, ((tr.α n - α') + ∑ j, z.1 j * (tr.β n j - β' j)) ^ 2 ∂(Q n) := by
      congr 1
      exact integral_congr_pt fun z => by rw [hb' z]

/-- Nondegeneracy: if `E (a + xᵀb)² = 0` (under the row law) then `a = 0` and `b = 0`, because
`Var(x_𝒞) ≻ 0`. -/
lemma CandidateProjection.lin_sq_integral_eq_zero (h : CandidateProjection tr Q P) (n : ℕ)
    (a : ℝ) (b : Fin (tr.p n) → ℝ)
    (h0 : ∫ z, (a + ∑ j, z.1 j * b j) ^ 2 ∂(Q n) = 0) : a = 0 ∧ b = 0 := by
  haveI := h.Q_prob n
  have hxint : ∀ j, Integrable (fun z : (Fin (tr.p n) → ℝ) × ℝ => z.1 j) (Q n) :=
    fun j => (h.x_memLp n j).integrable one_le_two
  have hu : MemLp (fun z : (Fin (tr.p n) → ℝ) × ℝ => a + ∑ j, z.1 j * b j) 2 (Q n) :=
    memLp_lin (fun j (z : (Fin (tr.p n) → ℝ) × ℝ) => z.1 j) (h.x_memLp n) a b
  have hIj : ∀ j ∈ (Finset.univ : Finset (Fin (tr.p n))),
      Integrable (fun z : (Fin (tr.p n) → ℝ) × ℝ => z.1 j * b j) (Q n) :=
    fun j _ => (hxint j).mul_const (b j)
  have hI : Integrable (fun z : (Fin (tr.p n) → ℝ) × ℝ => ∑ j, z.1 j * b j) (Q n) :=
    integrable_finsetSum _ hIj
  have hmean_u : ∫ z, (a + ∑ j, z.1 j * b j) ∂(Q n) = a + ∑ j, tr.mean n j * b j := by
    rw [integral_add (integrable_const a) hI, integral_finsetSum _ hIj]
    simp only [integral_const, probReal_univ, smul_eq_mul, one_mul, integral_mul_const,
      h.integral_coord n]
  have hF : ∫ z : (Fin (tr.p n) → ℝ) × ℝ, (∑ j, b j * (z.1 j - tr.mean n j)) ^ 2 ∂(Q n)
      = ∫ x : Fin (tr.p n) → ℝ, (∑ j, b j * (x j - tr.mean n j)) ^ 2 ∂(tr.Px n) :=
    h.integral_fst n (fun x => (∑ j, b j * (x j - tr.mean n j)) ^ 2) (by fun_prop)
  have hvar : variance (fun z : (Fin (tr.p n) → ℝ) × ℝ => a + ∑ j, z.1 j * b j) (Q n)
      = b ⬝ᵥ (covMat tr n) *ᵥ b := by
    rw [variance_eq_integral hu.aestronglyMeasurable.aemeasurable, hmean_u,
      covMat_quad tr n (h.px_memLp n) b, ← hF]
    refine integral_congr_pt fun z => ?_
    have e : ∑ j, b j * (z.1 j - tr.mean n j) = ∑ j, z.1 j * b j - ∑ j, tr.mean n j * b j := by
      rw [← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun j _ => by ring
    show (a + ∑ j, z.1 j * b j - (a + ∑ j, tr.mean n j * b j)) ^ 2
      = (∑ j, b j * (z.1 j - tr.mean n j)) ^ 2
    rw [e]
    ring
  have hle : variance (fun z : (Fin (tr.p n) → ℝ) × ℝ => a + ∑ j, z.1 j * b j) (Q n)
      ≤ ∫ z, (a + ∑ j, z.1 j * b j) ^ 2 ∂(Q n) :=
    variance_le_expectation_sq hu.aestronglyMeasurable
  rw [hvar, h0] at hle
  have hb0 : b = 0 := by
    by_contra hne
    have hpos := (covMat_posDef h n).dotProduct_mulVec_pos hne
    simp only [star_trivial] at hpos
    linarith
  refine ⟨?_, hb0⟩
  subst hb0
  simpa using h0

/-- **Best linear predictor (`eq:pseudo`, deviation D-G1).** Under A9″ the pair `(α_𝒞, β^𝒞) = (tr.α n, tr.β n)`
is the unique minimiser of `(α', β') ↦ E (y - α' - x_𝒞ᵀ β')²` under the row law `Q n`:
(1) it attains the minimum, (2) every competitor with value `≤` the minimum equals it. -/
theorem CandidateProjection.blp_unique (h : CandidateProjection tr Q P) (n : ℕ) :
    (∀ (α' : ℝ) (β' : Fin (tr.p n) → ℝ),
      ∫ z, (z.2 - tr.α n - ∑ j, z.1 j * tr.β n j) ^ 2 ∂(Q n)
        ≤ ∫ z, (z.2 - α' - ∑ j, z.1 j * β' j) ^ 2 ∂(Q n)) ∧
    (∀ (α' : ℝ) (β' : Fin (tr.p n) → ℝ),
      ∫ z, (z.2 - α' - ∑ j, z.1 j * β' j) ^ 2 ∂(Q n)
        ≤ ∫ z, (z.2 - tr.α n - ∑ j, z.1 j * tr.β n j) ^ 2 ∂(Q n) →
      α' = tr.α n ∧ β' = tr.β n) := by
  have hval : ∫ z, (z.2 - tr.α n - ∑ j, z.1 j * tr.β n j) ^ 2 ∂(Q n) = tr.σ n ^ 2 := by
    rw [← h.res_var_eq n]
    refine integral_congr_pt fun z => ?_
    simp only [candRes, TruthSeq.trueMean, sub_sub]
  refine ⟨fun α' β' => ?_, fun α' β' hle => ?_⟩
  · rw [hval, h.blp_obj_eq n α' β']
    exact le_add_of_nonneg_right (integral_nonneg fun z => sq_nonneg _)
  · rw [hval, h.blp_obj_eq n α' β'] at hle
    have hnn : 0 ≤ ∫ z, ((tr.α n - α') + ∑ j, z.1 j * (tr.β n j - β' j)) ^ 2 ∂(Q n) :=
      integral_nonneg fun z => sq_nonneg _
    have h0 : ∫ z, ((tr.α n - α') + ∑ j, z.1 j * (tr.β n j - β' j)) ^ 2 ∂(Q n) = 0 := by
      linarith
    obtain ⟨ha, hb⟩ := h.lin_sq_integral_eq_zero n (tr.α n - α') (fun j => tr.β n j - β' j) h0
    refine ⟨by linarith, ?_⟩
    funext j
    have hj := congrFun hb j
    simp only [Pi.zero_apply] at hj
    linarith

end Cov

/-! ## B. (D3) The prior identity and the multi-step prior ratio -/

section Prior

/-- **(D3)** The size-weighted prior masses of all `2^p` subsets sum to `1` (Beta–Binomial normalisation
`∑_k C(p,k) w(k) = 1`, `lem_prior_a_sum`). -/
theorem sum_wPrior_subsets_eq_one {p : ℕ} (hp : 1 ≤ p) :
    ∑ S : Finset (Fin p), wPrior p S.card = 1 := by
  have h1 : ∑ S : Finset (Fin p), wPrior p S.card
      = ∑ S ∈ (Finset.univ : Finset (Fin p)).powerset, wPrior p S.card := by
    rw [Finset.powerset_univ]
  rw [h1, Finset.sum_powerset_apply_card (wPrior p)]
  have h2 := lem_prior_a_sum hp
  simpa [qPrior, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] using h2

lemma wPrior_le_pow_mul {p : ℕ} :
    ∀ (d k : ℕ), k + d ≤ p → wPrior p k ≤ (2 * (p : ℝ)) ^ d * wPrior p (k + d) := by
  intro d
  induction d with
  | zero => intro k _; simp
  | succ d ih =>
    intro k hk
    have h1 : wPrior p k ≤ 2 * (p : ℝ) * wPrior p (k + 1) := wPrior_ratio_le (by omega)
    have h2 := ih (k + 1) (by omega)
    have e : k + 1 + d = k + (d + 1) := by omega
    rw [e] at h2
    calc wPrior p k ≤ 2 * (p : ℝ) * wPrior p (k + 1) := h1
      _ ≤ 2 * (p : ℝ) * ((2 * (p : ℝ)) ^ d * wPrior p (k + (d + 1))) := by
          apply mul_le_mul_of_nonneg_left h2
          positivity
      _ = (2 * (p : ℝ)) ^ (d + 1) * wPrior p (k + (d + 1)) := by ring

/-- **Multi-step prior ratio** (`k ≤ k' ≤ p`): `w(k) / w(k') ≤ (2p)^{k' - k}`.  (The one-step form is
`wPrior_ratio_le` in `Prior/Lemmas.lean`.) -/
theorem wPrior_div_le_pow {p k k' : ℕ} (hkk : k ≤ k') (hk' : k' ≤ p) :
    wPrior p k / wPrior p k' ≤ (2 * (p : ℝ)) ^ (k' - k) := by
  have hpos : 0 < wPrior p k' := wPrior_pos p k' (by omega)
  rw [div_le_iff₀ hpos]
  have h := wPrior_le_pow_mul (p := p) (k' - k) k (by omega)
  have e : k + (k' - k) = k' := by omega
  rw [e] at h
  exact h

end Prior

/-! ## C. (D1), (D2), (D5), (D10): smoother and determinant bounds for column subsets -/

section Smoother

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ] [DecidableEq ι]

/-! ### (D1) `M_S ⪯ (n/(n+1)) P_S` and `M_S ⪰ (n/(n+1)) (1 - 1/((n+1) g)) P_S` -/

/-- **(D1), upper bound, Loewner form.** `M_S ⪯ (n/(n+1)) P_S`. -/
theorem D1_upper_loewner {n : ℕ} (hn : 1 ≤ n) (A : Matrix ι κ ℝ) (S : Finset κ) :
    (((n : ℝ) / (n + 1)) • colProj (colSub A S) - Msmooth n (colSub A S)).PosSemidef :=
  Msmooth_le_scaled_proj hn (colSub A S)

/-- **(D1), upper bound, quadratic form.** -/
theorem D1_upper {n : ℕ} (hn : 1 ≤ n) (A : Matrix ι κ ℝ) (S : Finset κ) (u : ι → ℝ) :
    u ⬝ᵥ (Msmooth n (colSub A S)) *ᵥ u
      ≤ ((n : ℝ) / (n + 1)) * ((colProj (colSub A S) *ᵥ u) ⬝ᵥ (colProj (colSub A S) *ᵥ u)) := by
  have h := dot_McSmooth_le hn (one_pos : (0 : ℝ) < 1) (colSub A S) u
  rw [McSmooth_one hn, dot_colProj] at h
  exact h

/-- **(D1), lower bound, Gram-floor form.**  If `wᵀ G_S w ≥ g wᵀ w` for all `w`, then
`M_S ⪰ (n/(n+1)) (1 - 1/((n+1) g)) P_S`. -/
theorem D1_lower_of_gram {n : ℕ} (hn : 1 ≤ n) {g : ℝ} (hg : 0 < g) (A : Matrix ι κ ℝ)
    (S : Finset κ)
    (hGg : ∀ w : S → ℝ, g * (w ⬝ᵥ w) ≤ w ⬝ᵥ ((colSub A S)ᵀ * colSub A S) *ᵥ w) (u : ι → ℝ) :
    ((n : ℝ) / (n + 1)) * (1 - 1 / (((n : ℝ) + 1) * g))
        * ((colProj (colSub A S) *ᵥ u) ⬝ᵥ (colProj (colSub A S) *ᵥ u))
      ≤ u ⬝ᵥ (Msmooth n (colSub A S)) *ᵥ u := by
  have h := forms_of_loewner (Msmooth_ge_proj_of_gram hn hg (colSub A S) hGg) u
  rw [smul_mulVec, dotProduct_smul, smul_eq_mul, dot_colProj] at h
  exact h

/-- **(D1), lower bound, `λ_min` form.**  `S` nonempty with `λ_min(G_S) ≥ g > 0`. -/
theorem D1_lower {n : ℕ} (hn : 1 ≤ n) {g : ℝ} (hg : 0 < g) (A : Matrix ι κ ℝ) {S : Finset κ}
    (hS : S.Nonempty) (hmin : g ≤ lambdaMin ((colSub A S)ᵀ * colSub A S)) (u : ι → ℝ) :
    ((n : ℝ) / (n + 1)) * (1 - 1 / (((n : ℝ) + 1) * g))
        * ((colProj (colSub A S) *ᵥ u) ⬝ᵥ (colProj (colSub A S) *ᵥ u))
      ≤ u ⬝ᵥ (Msmooth n (colSub A S)) *ᵥ u := by
  haveI : Nonempty S := hS.to_subtype
  exact D1_lower_of_gram hn hg A S
    ((le_lambdaMin_iff (isHermitian_gram (colSub A S)) g).mp hmin) u

/-- **(D1), lower bound, Loewner form.** -/
theorem D1_lower_loewner {n : ℕ} (hn : 1 ≤ n) {g : ℝ} (hg : 0 < g) (A : Matrix ι κ ℝ)
    {S : Finset κ} (hS : S.Nonempty) (hmin : g ≤ lambdaMin ((colSub A S)ᵀ * colSub A S)) :
    (Msmooth n (colSub A S)
      - (((n : ℝ) / (n + 1)) * (1 - 1 / (((n : ℝ) + 1) * g))) • colProj (colSub A S)).PosSemidef := by
  haveI : Nonempty S := hS.to_subtype
  exact Msmooth_ge_proj_of_lambdaMin hn hg (colSub A S) hmin

/-! ### (D2) determinant ratios (re-exports of `lem:spec`(e)) -/

/-- **(D2), growth upper bound**: `D_T / D_S ≤ (n+1)^{|T|-|S|}` for `S ⊆ T`. -/
theorem D2_det_ratio_le (n : ℕ) (A : Matrix ι κ ℝ) {S T : Finset κ} (hST : S ⊆ T) :
    Dfac n (colSub A T) / Dfac n (colSub A S) ≤ ((n : ℝ) + 1) ^ (T.card - S.card) :=
  Dfac_ratio_le n A hST

/-- **(D2), growth lower bound** under `λ_min(G_T) ≥ g > 0`. -/
theorem D2_det_ratio_ge (n : ℕ) (A : Matrix ι κ ℝ) {S T : Finset κ} (hST : S ⊆ T)
    (hT : T.Nonempty) {g : ℝ} (hg : 0 < g) (hmin : g ≤ lambdaMin ((colSub A T)ᵀ * colSub A T)) :
    (((n : ℝ) + 1) / (1 + 1 / g)) ^ (T.card - S.card)
      ≤ Dfac n (colSub A T) / Dfac n (colSub A S) :=
  Dfac_ratio_ge_lambdaMin n A hST hT hg hmin

/-! ### Nested projections -/

/-- A vector in the column span of `S ⊆ T` is a combination of the `T`-columns (zero padded). -/
lemma colSub_mulVec_eq_pad (A : Matrix ι κ ℝ) {S T : Finset κ} (hST : S ⊆ T) (θ : S → ℝ) :
    colSub A S *ᵥ θ = colSub A T *ᵥ padVec (inclSub hST) θ := by
  exact (pad_mulVec (inclSub_injective hST) (colSub A T) θ).symm

/-- `P_T (X_S θ) = X_S θ` for `S ⊆ T`. -/
lemma colProj_colSub_mulVec_of_subset (A : Matrix ι κ ℝ) {S T : Finset κ} (hST : S ⊆ T)
    (θ : S → ℝ) : colProj (colSub A T) *ᵥ (colSub A S *ᵥ θ) = colSub A S *ᵥ θ := by
  rw [colSub_mulVec_eq_pad A hST θ]
  exact colProj_mulVec_col _ _

private lemma pyth_abstract {ι' : Type*} [Fintype ι'] (u pS pT : ι' → ℝ)
    (h1 : (u - pT) ⬝ᵥ pS = 0) (h2 : (u - pS) ⬝ᵥ pS = 0) :
    (pT - pS) ⬝ᵥ (pT - pS) = pT ⬝ᵥ pT - pS ⬝ᵥ pS := by
  have hc := dotProduct_comm pS pT
  simp only [sub_dotProduct, dotProduct_sub] at h1 h2 ⊢
  linarith

/-- Pythagoras for nested column spans: `‖(P_T - P_S) u‖² = ‖P_T u‖² - ‖P_S u‖²` for `S ⊆ T`. -/
theorem proj_nested_pyth (A : Matrix ι κ ℝ) {S T : Finset κ} (hST : S ⊆ T) (u : ι → ℝ) :
    ((colProj (colSub A T) - colProj (colSub A S)) *ᵥ u)
        ⬝ᵥ ((colProj (colSub A T) - colProj (colSub A S)) *ᵥ u)
      = (colProj (colSub A T) *ᵥ u) ⬝ᵥ (colProj (colSub A T) *ᵥ u)
        - (colProj (colSub A S) *ᵥ u) ⬝ᵥ (colProj (colSub A S) *ᵥ u) := by
  obtain ⟨θ, hθ⟩ := colProj_mulVec_mem (colSub A S) u
  have hθ' : colProj (colSub A S) *ᵥ u = colSub A T *ᵥ padVec (inclSub hST) θ := by
    rw [hθ]; exact colSub_mulVec_eq_pad A hST θ
  have h1 := colProj_orth (colSub A T) u (padVec (inclSub hST) θ)
  have h2 := colProj_orth (colSub A S) u θ
  rw [← hθ'] at h1
  rw [← hθ] at h2
  rw [Matrix.sub_mulVec]
  exact pyth_abstract u _ _ h1 h2

/-- A Gram floor `g` on the larger set `T ⊇ S` (in the `GapSupp` form) gives the Gram floor on `S`. -/
lemma gram_floor_of_gapSupp {A : Matrix ι κ ℝ} {S T : Finset κ} (hST : S ⊆ T) {g : ℝ}
    (hg : GapSupp A T g) :
    ∀ w : S → ℝ, g * (w ⬝ᵥ w) ≤ w ⬝ᵥ ((colSub A S)ᵀ * colSub A S) *ᵥ w := by
  intro w
  have hsupp : ∀ j, j ∉ T → padVec (Subtype.val : S → κ) w j = 0 := by
    intro j hj
    exact padVec_apply_of_notMem w (by rintro ⟨i, rfl⟩; exact hj (hST i.2))
  have h := hg (padVec (Subtype.val : S → κ) w) hsupp
  rw [pad_dot (Subtype.val_injective (p := (· ∈ S))),
    pad_mulVec (Subtype.val_injective (p := (· ∈ S)))] at h
  rw [quad_G]
  exact h

/-! ### (D5) the difference of two smoothers for nested models -/

/-- **(D5), lower bound.**  `S ⊆ T`, `T` nonempty, `λ_min(G_T) ≥ g > 0`, `η = 1/((n+1) g)`:
`(n/(n+1)) (‖(P_T - P_S) u‖² - η ‖P_T u‖²) ≤ uᵀ (M_T - M_S) u`. -/
theorem D5_lower {n : ℕ} (hn : 1 ≤ n) {g : ℝ} (hg : 0 < g) (A : Matrix ι κ ℝ) {S T : Finset κ}
    (hST : S ⊆ T) (hT : T.Nonempty) (hmin : g ≤ lambdaMin ((colSub A T)ᵀ * colSub A T))
    (u : ι → ℝ) :
    ((n : ℝ) / (n + 1)) *
        (((colProj (colSub A T) - colProj (colSub A S)) *ᵥ u)
            ⬝ᵥ ((colProj (colSub A T) - colProj (colSub A S)) *ᵥ u)
          - (1 / (((n : ℝ) + 1) * g)) * ((colProj (colSub A T) *ᵥ u) ⬝ᵥ (colProj (colSub A T) *ᵥ u)))
      ≤ u ⬝ᵥ (Msmooth n (colSub A T) - Msmooth n (colSub A S)) *ᵥ u := by
  have h1 := D1_lower hn hg A hT hmin u
  have h2 := D1_upper hn A S u
  have h3 := proj_nested_pyth A hST u
  have e : u ⬝ᵥ (Msmooth n (colSub A T) - Msmooth n (colSub A S)) *ᵥ u
      = u ⬝ᵥ (Msmooth n (colSub A T)) *ᵥ u - u ⬝ᵥ (Msmooth n (colSub A S)) *ᵥ u := by
    rw [Matrix.sub_mulVec, dotProduct_sub]
  rw [e, h3]
  nlinarith [h1, h2]

/-- **(D5), upper bound, Gram floor on the smaller model.**  `S ⊆ T` and `wᵀ G_S w ≥ g wᵀ w`:
`uᵀ (M_T - M_S) u ≤ (n/(n+1)) (‖(P_T - P_S) u‖² + η ‖P_S u‖²)`. -/
theorem D5_upper_of_gram {n : ℕ} (hn : 1 ≤ n) {g : ℝ} (hg : 0 < g) (A : Matrix ι κ ℝ)
    {S T : Finset κ} (hST : S ⊆ T)
    (hGg : ∀ w : S → ℝ, g * (w ⬝ᵥ w) ≤ w ⬝ᵥ ((colSub A S)ᵀ * colSub A S) *ᵥ w) (u : ι → ℝ) :
    u ⬝ᵥ (Msmooth n (colSub A T) - Msmooth n (colSub A S)) *ᵥ u
      ≤ ((n : ℝ) / (n + 1)) *
        (((colProj (colSub A T) - colProj (colSub A S)) *ᵥ u)
            ⬝ᵥ ((colProj (colSub A T) - colProj (colSub A S)) *ᵥ u)
          + (1 / (((n : ℝ) + 1) * g)) * ((colProj (colSub A S) *ᵥ u) ⬝ᵥ (colProj (colSub A S) *ᵥ u))) := by
  have h1 := D1_upper hn A T u
  have h2 := D1_lower_of_gram hn hg A S hGg u
  have h3 := proj_nested_pyth A hST u
  have e : u ⬝ᵥ (Msmooth n (colSub A T) - Msmooth n (colSub A S)) *ᵥ u
      = u ⬝ᵥ (Msmooth n (colSub A T)) *ᵥ u - u ⬝ᵥ (Msmooth n (colSub A S)) *ᵥ u := by
    rw [Matrix.sub_mulVec, dotProduct_sub]
  rw [e, h3]
  nlinarith [h1, h2]

/-- **(D5), upper bound.**  `S ⊆ T`, `T` nonempty, `λ_min(G_T) ≥ g > 0`, `η = 1/((n+1) g)`:
`uᵀ (M_T - M_S) u ≤ (n/(n+1)) (‖(P_T - P_S) u‖² + η ‖P_S u‖²)`. -/
theorem D5_upper {n : ℕ} (hn : 1 ≤ n) {g : ℝ} (hg : 0 < g) (A : Matrix ι κ ℝ) {S T : Finset κ}
    (hST : S ⊆ T) (hT : T.Nonempty) (hmin : g ≤ lambdaMin ((colSub A T)ᵀ * colSub A T))
    (u : ι → ℝ) :
    u ⬝ᵥ (Msmooth n (colSub A T) - Msmooth n (colSub A S)) *ᵥ u
      ≤ ((n : ℝ) / (n + 1)) *
        (((colProj (colSub A T) - colProj (colSub A S)) *ᵥ u)
            ⬝ᵥ ((colProj (colSub A T) - colProj (colSub A S)) *ᵥ u)
          + (1 / (((n : ℝ) + 1) * g)) * ((colProj (colSub A S) *ᵥ u) ⬝ᵥ (colProj (colSub A S) *ᵥ u))) :=
  D5_upper_of_gram hn hg A hST (gram_floor_of_gapSupp hST (gapSupp_of_lambdaMin A hT hmin)) u

/-! ### (D10) score-difference bound under a signal contained in the smaller model -/

/-- **(D10).**  `S₀ ⊆ S`, `S₀ = ∅` or `λ_min(G_{S₀}) ≥ g > 0`, `y = μ + e` with `μ ∈ col(X_{S₀})`:
`Q_{S₀} - Q_S ≤ (n/(n+1)) (‖(P_S - P_{S₀}) e‖² + (if S₀ = ∅ then 0 else ‖y‖²/((n+1) g)))`. -/
theorem D10 {n : ℕ} (hn : 1 ≤ n) {g : ℝ} (hg : 0 < g) (A : Matrix ι κ ℝ) {S₀ S : Finset κ}
    (hS : S₀ ⊆ S) (hfloor : S₀ = ∅ ∨ g ≤ lambdaMin ((colSub A S₀)ᵀ * colSub A S₀))
    (μc e y : ι → ℝ) (θ0 : S₀ → ℝ) (hμ : μc = colSub A S₀ *ᵥ θ0) (hy : y = μc + e) :
    Qscore n (colSub A S₀) y - Qscore n (colSub A S) y
      ≤ ((n : ℝ) / (n + 1)) *
        (((colProj (colSub A S) - colProj (colSub A S₀)) *ᵥ e)
            ⬝ᵥ ((colProj (colSub A S) - colProj (colSub A S₀)) *ᵥ e)
          + (if S₀ = ∅ then 0 else (y ⬝ᵥ y) / (((n : ℝ) + 1) * g))) := by
  have hy' : y = colSub A S₀ *ᵥ θ0 + e := by rw [hy, hμ]
  have h1 : (colProj (colSub A S) - colProj (colSub A S₀)) *ᵥ (colSub A S₀ *ᵥ θ0) = 0 := by
    rw [Matrix.sub_mulVec, colProj_colSub_mulVec_of_subset A hS θ0, colProj_mulVec_col, sub_self]
  have hPy : (colProj (colSub A S) - colProj (colSub A S₀)) *ᵥ y
      = (colProj (colSub A S) - colProj (colSub A S₀)) *ᵥ e := by
    rw [hy', Matrix.mulVec_add, h1, zero_add]
  have hdiff : Qscore n (colSub A S₀) y - Qscore n (colSub A S) y
      = y ⬝ᵥ (Msmooth n (colSub A S) - Msmooth n (colSub A S₀)) *ᵥ y := by
    simp only [Qscore_eq_dot, Matrix.sub_mulVec, dotProduct_sub, Matrix.one_mulVec]
    ring
  rw [hdiff]
  have hc : 0 ≤ (n : ℝ) / (n + 1) := by positivity
  by_cases h0 : S₀ = ∅
  · -- empty smaller model: `M_∅ = 0`-type degeneracy; all the relevant sums are over an empty index type
    have hEmpty : IsEmpty S₀ := ⟨fun x => by have hx := x.2; simp [h0] at hx⟩
    haveI := hEmpty
    have hGg : ∀ w : S₀ → ℝ, g * (w ⬝ᵥ w) ≤ w ⬝ᵥ ((colSub A S₀)ᵀ * colSub A S₀) *ᵥ w := by
      intro w; simp [dotProduct]
    have hP0 : colProj (colSub A S₀) *ᵥ y = 0 := by
      obtain ⟨θ, hθ⟩ := colProj_mulVec_mem (colSub A S₀) y
      rw [hθ]; ext i; simp [Matrix.mulVec, dotProduct]
    have hup := D5_upper_of_gram hn hg A hS hGg y
    have h00 : (0 : ι → ℝ) ⬝ᵥ 0 = 0 := dotProduct_zero 0
    rw [hPy, hP0, h00, mul_zero, add_zero] at hup
    rw [if_pos h0, add_zero]
    exact hup
  · have hne : S₀.Nonempty := Finset.nonempty_iff_ne_empty.mpr h0
    have hmin := hfloor.resolve_left h0
    haveI : Nonempty S₀ := hne.to_subtype
    have hGg := (le_lambdaMin_iff (isHermitian_gram (colSub A S₀)) g).mp hmin
    have hup := D5_upper_of_gram hn hg A hS hGg y
    rw [hPy] at hup
    rw [if_neg h0]
    have hsplit := dot_self_split (colSub A S₀) y
    have hnn := dot_self_nonneg'' (y - colProj (colSub A S₀) *ᵥ y)
    have hη : 0 ≤ 1 / (((n : ℝ) + 1) * g) := by positivity
    have hPle : (colProj (colSub A S₀) *ᵥ y) ⬝ᵥ (colProj (colSub A S₀) *ᵥ y) ≤ y ⬝ᵥ y := by
      linarith
    have hη' : (y ⬝ᵥ y) / (((n : ℝ) + 1) * g) = (1 / (((n : ℝ) + 1) * g)) * (y ⬝ᵥ y) := by
      ring
    rw [hη']
    refine hup.trans (mul_le_mul_of_nonneg_left ?_ hc)
    have := mul_le_mul_of_nonneg_left hPle hη
    linarith

end Smoother

/-! ## D. (D11) Posterior-ratio bound between a model and its enlargement -/

section PostRatio

variable {n p : ℕ}

/-- `Aof D S` is the column subset `S` of the standardised design matrix `Xmat D` (`Design/B2.lean`). -/
lemma Aof_eq_colSub (D : Data n p) (S : Finset (Fin p)) : Aof D S = colSub (Xmat D) S := rfl

lemma QS_eq_Qscore_colSub (D : Data n p) (S : Finset (Fin p)) :
    QS D S = Qscore n (colSub (Xmat D) S) (ystd D) := rfl

lemma DS_eq_Dfac_colSub (D : Data n p) (S : Finset (Fin p)) :
    DS D S = Dfac n (colSub (Xmat D) S) := rfl

/-- `Q_{S'} ≤ Q_S` for `S ⊆ S'`. -/
lemma QS_antitone (hn : 1 ≤ n) (D : Data n p) {S S' : Finset (Fin p)} (h : S ⊆ S') :
    QS D S' ≤ QS D S :=
  Qscore_antitone_cols hn (Xmat D) h (ystd D)

/-- `mS` comparison for `S ⊆ S'`: `m(S) ≤ (n+1)^{(|S'|-|S|)/2} m(S')`. -/
theorem mS_le_pow_mul (hn : 1 ≤ n) (D : Data n p) {S S' : Finset (Fin p)} (h : S ⊆ S') :
    mS D S ≤ ((n : ℝ) + 1) ^ (((S'.card - S.card : ℕ) : ℝ) / 2) * mS D S' := by
  have hn' : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  obtain ⟨d, hd⟩ : ∃ d : ℕ, d = S'.card - S.card := ⟨_, rfl⟩
  rw [← hd]
  obtain ⟨s, hs⟩ : ∃ s : ℝ, s = ((n : ℝ) + 1) ^ ((d : ℝ) / 2) := ⟨_, rfl⟩
  rw [← hs]
  have hspos : 0 < s := by rw [hs]; exact Real.rpow_pos_of_pos hn' _
  -- the determinant factor: `D_{S'} ≤ (n+1)^d D_S`
  have hDS : DS D S' ≤ ((n : ℝ) + 1) ^ d * DS D S := by
    have h2 : DS D S' / DS D S ≤ ((n : ℝ) + 1) ^ (S'.card - S.card) :=
      Dfac_ratio_le n (Xmat D) h
    rw [← hd, div_le_iff₀ (DS_pos D S)] at h2
    exact h2
  have hx0 : 0 ≤ ((n : ℝ) + 1) ^ d := by positivity
  have hsq : (((n : ℝ) + 1) ^ d) ^ ((1 : ℝ) / 2) = s := by
    rw [hs, ← Real.rpow_natCast, ← Real.rpow_mul hn'.le]
    congr 1
    ring
  have hDS' : (DS D S') ^ ((1 : ℝ) / 2) ≤ s * (DS D S) ^ ((1 : ℝ) / 2) := by
    have h3 := Real.rpow_le_rpow (DS_pos D S').le hDS (by norm_num : (0 : ℝ) ≤ 1 / 2)
    rw [Real.mul_rpow hx0 (DS_pos D S).le, hsq] at h3
    exact h3
  have hpowneg : ∀ x : ℝ, 0 < x → x ^ (-(1 : ℝ) / 2) = (x ^ ((1 : ℝ) / 2))⁻¹ := by
    intro x hx
    rw [show -(1 : ℝ) / 2 = -((1 : ℝ) / 2) by ring, Real.rpow_neg hx.le]
  have ha : 0 < (DS D S) ^ ((1 : ℝ) / 2) := Real.rpow_pos_of_pos (DS_pos D S) _
  have ha' : 0 < (DS D S') ^ ((1 : ℝ) / 2) := Real.rpow_pos_of_pos (DS_pos D S') _
  have hDSneg : (DS D S) ^ (-(1 : ℝ) / 2) ≤ s * (DS D S') ^ (-(1 : ℝ) / 2) := by
    rw [hpowneg _ (DS_pos D S), hpowneg _ (DS_pos D S')]
    have h4 : 1 / (DS D S) ^ ((1 : ℝ) / 2) ≤ s / (DS D S') ^ ((1 : ℝ) / 2) := by
      rw [le_div_iff₀ ha', div_mul_eq_mul_div, div_le_iff₀ ha]
      linarith
    calc ((DS D S) ^ ((1 : ℝ) / 2))⁻¹ = 1 / (DS D S) ^ ((1 : ℝ) / 2) := (one_div _).symm
      _ ≤ s / (DS D S') ^ ((1 : ℝ) / 2) := h4
      _ = s * ((DS D S') ^ ((1 : ℝ) / 2))⁻¹ := div_eq_mul_inv _ _
  -- the residual factor
  have hb : bPost D S' ≤ bPost D S := by
    unfold bPost
    have := QS_antitone hn D h
    linarith
  have hbneg : (bPost D S) ^ (-(nuPost n)) ≤ (bPost D S') ^ (-(nuPost n)) :=
    Real.rpow_le_rpow_of_nonpos (bPost_pos hn D S') hb (by linarith [nuPost_pos n])
  -- assemble
  obtain ⟨K, hK⟩ : ∃ K : ℝ, K = b0 ^ a0 / Real.Gamma a0 * (2 * Real.pi) ^ (-(n : ℝ) / 2)
      * Real.Gamma (nuPost n) := ⟨_, rfl⟩
  have hKpos : 0 < K := by
    have h1 := b0_pos
    have h2 := a0_pos
    have h3 := Real.Gamma_pos_of_pos (nuPost_pos n)
    have h4 := Real.Gamma_pos_of_pos h2
    rw [hK]
    positivity
  have e : ∀ T : Finset (Fin p), mS D T
      = K * ((DS D T) ^ (-(1 : ℝ) / 2) * (bPost D T) ^ (-(nuPost n))) := by
    intro T
    rw [mS_eq hn, hK]
    ring
  rw [e S, e S']
  have hD0 : 0 ≤ (DS D S') ^ (-(1 : ℝ) / 2) := Real.rpow_nonneg (DS_pos D S').le _
  have hB0 : 0 ≤ (bPost D S) ^ (-(nuPost n)) := Real.rpow_nonneg (bPost_pos hn D S).le _
  have hprod : (DS D S) ^ (-(1 : ℝ) / 2) * (bPost D S) ^ (-(nuPost n))
      ≤ (s * (DS D S') ^ (-(1 : ℝ) / 2)) * (bPost D S') ^ (-(nuPost n)) :=
    mul_le_mul hDSneg hbneg hB0 (mul_nonneg hspos.le hD0)
  calc K * ((DS D S) ^ (-(1 : ℝ) / 2) * (bPost D S) ^ (-(nuPost n)))
      ≤ K * ((s * (DS D S') ^ (-(1 : ℝ) / 2)) * (bPost D S') ^ (-(nuPost n))) :=
        mul_le_mul_of_nonneg_left hprod hKpos.le
    _ = s * (K * ((DS D S') ^ (-(1 : ℝ) / 2) * (bPost D S') ^ (-(nuPost n)))) := by ring

/-- **(D11).**  For any `S, S₀` with `S' = S ∪ S₀ ∈ Ω` (so `S, S' ⊆ retained D` and `|S'| ≤ K_cap`):
`π(S) m(S) / (π(S') m(S')) ≤ (2 p_ret)^{|S₀ \ S|} (n+1)^{|S₀ \ S|/2}`. -/
theorem D11 (hn : 1 ≤ n) (D : Data n p) (S S₀ : Finset (Fin p)) (hS' : S ∪ S₀ ∈ Omega D) :
    (modelPrior D S * mS D S) / (modelPrior D (S ∪ S₀) * mS D (S ∪ S₀))
      ≤ (2 * (pret D : ℝ)) ^ (S₀ \ S).card * ((n : ℝ) + 1) ^ (((S₀ \ S).card : ℝ) / 2) := by
  have hcap : (S ∪ S₀).card ≤ capK n (pret D) := by
    simp only [Omega, Finset.mem_filter, Finset.mem_powerset] at hS'
    exact hS'.2
  have hle : (S ∪ S₀).card ≤ pret D := hcap.trans (capK_le n (pret D))
  have hSS : S ⊆ S ∪ S₀ := Finset.subset_union_left
  have hcard : (S ∪ S₀).card = S.card + (S₀ \ S).card := by
    have h := Finset.card_sdiff_add_card_eq_card hSS
    rw [Finset.union_sdiff_left] at h
    omega
  have hdiff : (S ∪ S₀).card - S.card = (S₀ \ S).card := by omega
  -- prior ratio
  have hprior : modelPrior D S / modelPrior D (S ∪ S₀) ≤ (2 * (pret D : ℝ)) ^ (S₀ \ S).card := by
    have hW := (WK_pos n (pret D)).ne'
    have hpos : 0 < wPrior (pret D) (S ∪ S₀).card := wPrior_pos _ _ (by omega)
    have hne := hpos.ne'
    have hr : modelPrior D S / modelPrior D (S ∪ S₀)
        = wPrior (pret D) S.card / wPrior (pret D) (S ∪ S₀).card := by
      unfold modelPrior
      rw [varpi_eq, varpi_eq]
      exact div_div_div_cancel_right₀ hW _ _
    rw [hr]
    have h := wPrior_div_le_pow (p := pret D) (k := S.card) (k' := (S ∪ S₀).card) (by omega) hle
    rwa [hdiff] at h
  -- marginal likelihood ratio
  have hm : mS D S / mS D (S ∪ S₀) ≤ ((n : ℝ) + 1) ^ (((S₀ \ S).card : ℝ) / 2) := by
    have h := mS_le_pow_mul hn D hSS
    rw [hdiff] at h
    rw [div_le_iff₀ (mS_pos hn D (S ∪ S₀))]
    exact h
  have hπpos : 0 < modelPrior D (S ∪ S₀) := by
    have hpos : 0 < wPrior (pret D) (S ∪ S₀).card := wPrior_pos _ _ (by omega)
    unfold modelPrior
    rw [varpi_eq]
    exact div_pos hpos (WK_pos n (pret D))
  have hmpos := mS_pos hn D (S ∪ S₀)
  rw [mul_div_mul_comm]
  exact mul_le_mul hprior hm (div_nonneg (mS_pos hn D S).le hmpos.le) (by positivity)

end PostRatio

end SmcBvs
