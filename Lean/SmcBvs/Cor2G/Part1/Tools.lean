import SmcBvs.Cor2G.Part1.Defs
import SmcBvs.Probability.Gaussian
import SmcBvs.Design.LDes
import SmcBvs.Design.BR

/-!
# Corollary 2G, Part I: the four tools (`A4_cor2g_part1.tex` §§1.2–1.4)

* §1.2 whitened blocks `u_D = Corr(x_D)^{-1/2} ζ_D`, `u_{D|A}` and the stacked block `(u_A, u_{D|A})`;
  Lemma E3 (`A4:lemE3`): the probability bound, item (i) and item (ii) (`ℰ₃ ⊆ ℰ⁺_des(q)` and its consequences).
* §1.3 Lemma SC (`A4:lemSC`): (a) cumulant bound, (c) truncated exponential moment, (b) tail with leading constant `ϰ`.
* §1.4 Lemma PR (`A4:lemPR`): sample projections through population-whitened scores.

Wave-1 inputs that are proved in parallel files (W3-Prob `GenericProb.lean`: Lemma B (a)–(c) and the spherical nets;
W4-Det `DetFacts.lean`: `corrMat_posDef`) enter as explicit hypothesis structures (`LemBHyp`, `SphereNetHyp`,
`CorrPosDefHyp`), so the file is standalone, with no `sorry`/`admit`/`axiom`/`native_decide`.

**Status (W8-P1Tools, 2026-12-09): DRAFT, NOT YET COMPILED.** Every desktop/NOTS build attempt was blocked (desktop
memory watchdog; NOTS job cancelled by HQ/manager order, compilation centralised by the COR2G lead). Expect
name/elaboration fixes at the first compile; the proof routes are complete.

Conventions. "Operator-norm" statements `‖F‖ ≤ c` for symmetric `F` are stated in the equivalent quadratic-form
shape `∀ a, |aᵀ F a| ≤ c aᵀa`; Euclidean norms `‖x‖` are `√(x ⬝ᵥ x)`. The projection `P_S` of `A4` §0.2 acts on
`e = Uᵀε` in contrast coordinates; since `U` is an isometry onto `𝟏^⊥` with `U Uᵀ = C`, `‖P_S e‖` equals the length
of the orthogonal projection of the centred residual vector `Cε` onto `col(X_S)` (`X = Xmat D`, the centred and
scaled design), which is the form used in Lemma PR here.
-/

set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
noncomputable section
open scoped BigOperators ENNReal Matrix
open MeasureTheory ProbabilityTheory Finset Matrix

namespace SmcBvs
namespace Cor2G

/-! ## §0 Wave-1 interface hypotheses -/

/-- **Lemma B (`A4:lemB`)**, Wave 1 W3-Prob (`GenericProb.lean`): for a real `X` with `E X² = 1` and
`E e^{tX} ≤ e^{c²t²/2}` (`c ≥ 1`): (a) `E e^{X²/(4c²)} ≤ √2`; (b) `P{|n⁻¹ Σ (X_i² - 1)| ≥ τ} ≤ 2 e^{-nτ²/(640c⁴)}`
for `0 < τ ≤ 1`; (c) `P{|n⁻¹ Σ X_i| ≥ τ} ≤ 2 e^{-nτ²/(2c²)}` for `τ > 0` (i.i.d. copies). -/
structure LemBHyp : Prop where
  sq_mgf : ∀ {α : Type} [MeasurableSpace α] (μ : Measure α) [IsProbabilityMeasure μ] (X : α → ℝ) (c : ℝ),
    Measurable X → 1 ≤ c → ∫ a, X a ^ 2 ∂μ = 1 →
    (∀ t : ℝ, ∫⁻ a, ENNReal.ofReal (Real.exp (t * X a)) ∂μ ≤ ENNReal.ofReal (Real.exp (c ^ 2 * t ^ 2 / 2))) →
    ∫⁻ a, ENNReal.ofReal (Real.exp (X a ^ 2 / (4 * c ^ 2))) ∂μ ≤ ENNReal.ofReal (Real.sqrt 2)
  sq_tail : ∀ {α : Type} [MeasurableSpace α] (μ : Measure α) [IsProbabilityMeasure μ] (X : α → ℝ) (c : ℝ),
    Measurable X → 1 ≤ c → ∫ a, X a ^ 2 ∂μ = 1 →
    (∀ t : ℝ, ∫⁻ a, ENNReal.ofReal (Real.exp (t * X a)) ∂μ ≤ ENNReal.ofReal (Real.exp (c ^ 2 * t ^ 2 / 2))) →
    ∀ (n : ℕ) (τ : ℝ), 0 < τ → τ ≤ 1 →
      (Measure.pi fun _ : Fin n => μ) {ω | τ ≤ |(n : ℝ)⁻¹ * ∑ i, (X (ω i) ^ 2 - 1)|}
        ≤ ENNReal.ofReal (2 * Real.exp (-((n : ℝ) * τ ^ 2 / (640 * c ^ 4))))
  mean_tail : ∀ {α : Type} [MeasurableSpace α] (μ : Measure α) [IsProbabilityMeasure μ] (X : α → ℝ) (c : ℝ),
    Measurable X → 1 ≤ c → ∫ a, X a ^ 2 ∂μ = 1 →
    (∀ t : ℝ, ∫⁻ a, ENNReal.ofReal (Real.exp (t * X a)) ∂μ ≤ ENNReal.ofReal (Real.exp (c ^ 2 * t ^ 2 / 2))) →
    ∀ (n : ℕ) (τ : ℝ), 0 < τ →
      (Measure.pi fun _ : Fin n => μ) {ω | τ ≤ |(n : ℝ)⁻¹ * ∑ i, X (ω i)|}
        ≤ ENNReal.ofReal (2 * Real.exp (-((n : ℝ) * τ ^ 2 / (2 * c ^ 2))))

/-- **Spherical nets (`A4` §1.1 "Nets")**, Wave 1 W3-Prob (`exists_sphere_net`, `sym_quad_le_of_quarter_net`,
`vec_norm_le_of_half_net`): the unit sphere of `ℝ^ι` has a `1/4`-net of at most `9^{|ι|}` points, on which
`‖F‖ ≤ 2 max_N |aᵀFa|` for symmetric `F`; and a `1/2`-net of at most `5^{|ι|}` points, on which
`‖m‖ ≤ 2 max_N aᵀm`. -/
structure SphereNetHyp : Prop where
  quarter : ∀ (ι : Type) [Fintype ι] [DecidableEq ι], ∃ N : Finset (ι → ℝ), N.card ≤ 9 ^ Fintype.card ι ∧
    (∀ a ∈ N, a ⬝ᵥ a = 1) ∧
    ∀ (F : Matrix ι ι ℝ), Fᵀ = F → ∀ c : ℝ, (∀ a ∈ N, |a ⬝ᵥ F *ᵥ a| ≤ c) →
      ∀ b : ι → ℝ, |b ⬝ᵥ F *ᵥ b| ≤ 2 * c * (b ⬝ᵥ b)
  half : ∀ (ι : Type) [Fintype ι] [DecidableEq ι], ∃ N : Finset (ι → ℝ), N.card ≤ 5 ^ Fintype.card ι ∧
    (∀ a ∈ N, a ⬝ᵥ a = 1) ∧
    ∀ (m : ι → ℝ) (c : ℝ), 0 ≤ c → (∀ a ∈ N, a ⬝ᵥ m ≤ c) → Real.sqrt (m ⬝ᵥ m) ≤ 2 * c

/-- **`Corr(x_D)` is positive definite**, Wave 1 W4-Det (`corrMat_posDef`, from `CandidateProjection`). -/
def CorrPosDefHyp (tr : TruthSeq) : Prop :=
  ∀ (n : ℕ) (Dset : Finset (Fin (tr.p n))), (corrMat tr n Dset).PosDef

/-- A4 at sample size `n` on the window `q`: `E e^{t wᵀζ} ≤ e^{L² t² Var(wᵀζ)/2}` for `w` supported on `≤ q` candidates. -/
def SubGaussianWin (tr : TruthSeq) (L : ℝ) (q n : ℕ) : Prop :=
  ∀ (t : ℝ) (w : Fin (tr.p n) → ℝ), #{j | w j ≠ 0} ≤ q →
    ∫⁻ x, ENNReal.ofReal (Real.exp (t * tr.wz n w x)) ∂(tr.Px n)
      ≤ ENNReal.ofReal (Real.exp (L ^ 2 * t ^ 2 * variance (tr.wz n w) (tr.Px n) / 2))

/-- (R2) at sample size `n` on the window `q`: `E[(wᵀζ)² ε²] ≤ ϰ σ² Var(wᵀζ)` for `w` supported on `≤ q` candidates. -/
def ScoreVarWin (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)) (varkappa : ℝ) (q n : ℕ) : Prop :=
  ∀ w : Fin (tr.p n) → ℝ, #{j | w j ≠ 0} ≤ q →
    ∫⁻ z, ENNReal.ofReal ((tr.wz n w z.1) ^ 2 * (candRes tr n z) ^ 2) ∂(Q n)
      ≤ ENNReal.ofReal (varkappa * tr.σ n ^ 2 * variance (tr.wz n w) (tr.Px n))

/-! ## §1 Generic linear algebra: orthogonal diagonalisation and `S^{-1/2}` -/

section InvSqrt

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

lemma exists_orthDiag_gen {S : Matrix ι ι ℝ} (hS : S.IsHermitian) :
    (hS.eigenvectorUnitary : Matrix ι ι ℝ) * (hS.eigenvectorUnitary : Matrix ι ι ℝ)ᵀ = 1 ∧
    (hS.eigenvectorUnitary : Matrix ι ι ℝ)ᵀ * (hS.eigenvectorUnitary : Matrix ι ι ℝ) = 1 ∧
    S = (hS.eigenvectorUnitary : Matrix ι ι ℝ) * diagonal hS.eigenvalues *
      (hS.eigenvectorUnitary : Matrix ι ι ℝ)ᵀ := by
  have h := hS.spectral_theorem
  set V : Matrix ι ι ℝ := (hS.eigenvectorUnitary : Matrix ι ι ℝ) with hV
  have hs : star V = Vᵀ := by
    simp [Matrix.star_eq_conjTranspose, Matrix.conjTranspose_eq_transpose_of_trivial]
  have h1 : V * Vᵀ = 1 := by rw [← hs]; exact Unitary.coe_mul_star_self _
  have h2 : Vᵀ * V = 1 := by rw [← hs]; exact Unitary.coe_star_mul_self _
  refine ⟨h1, h2, ?_⟩
  rw [Unitary.conjStarAlgAut_apply] at h
  rw [← hV, hs] at h
  refine h.trans ?_
  simp [Function.comp_def]

lemma conj_diag_eq_one {V : Matrix ι ι ℝ} (h1 : V * Vᵀ = 1) (h2 : Vᵀ * V = 1) {d l : ι → ℝ}
    (hdl : ∀ i, d i * l i * d i = 1) :
    (V * diagonal d * Vᵀ) * (V * diagonal l * Vᵀ) * (V * diagonal d * Vᵀ)ᵀ = 1 := by
  have hD : diagonal d * (diagonal l * (diagonal d * Vᵀ)) = Vᵀ := by
    rw [← Matrix.mul_assoc, ← Matrix.mul_assoc, diagonal_mul_diagonal, diagonal_mul_diagonal]
    have : (fun i => d i * l i * d i) = fun _ => (1 : ℝ) := funext hdl
    rw [this, diagonal_one, Matrix.one_mul]
  have h2' : ∀ X : Matrix ι ι ℝ, Vᵀ * (V * X) = X := fun X => by
    rw [← Matrix.mul_assoc, h2, Matrix.one_mul]
  simp only [transpose_mul, transpose_transpose, diagonal_transpose, Matrix.mul_assoc, h2']
  rw [hD, h1]

/-- `S^{-1/2} := V diag(λ^{-1/2}) Vᵀ` by the spectral theorem (`0` if `S` is not symmetric). -/
def invSqrtM (S : Matrix ι ι ℝ) : Matrix ι ι ℝ := by
  classical
  exact if h : S.IsHermitian then
    (h.eigenvectorUnitary : Matrix ι ι ℝ) * diagonal (fun i => (Real.sqrt (h.eigenvalues i))⁻¹) *
      (h.eigenvectorUnitary : Matrix ι ι ℝ)ᵀ
  else 0

/-- `S^{-1/2} S S^{-1/2} = I` for positive definite `S`. -/
theorem invSqrtM_whiten {S : Matrix ι ι ℝ} (hS : S.PosDef) :
    invSqrtM S * S * (invSqrtM S)ᵀ = 1 := by
  classical
  have hH : S.IsHermitian := hS.isHermitian
  obtain ⟨h1, h2, hSe⟩ := exists_orthDiag_gen hH
  have e : invSqrtM S = (hH.eigenvectorUnitary : Matrix ι ι ℝ) *
      diagonal (fun i => (Real.sqrt (hH.eigenvalues i))⁻¹) * (hH.eigenvectorUnitary : Matrix ι ι ℝ)ᵀ := by
    unfold invSqrtM; rw [dif_pos hH]
  rw [e]
  conv_lhs => arg 1; arg 2; rw [hSe]
  refine conj_diag_eq_one h1 h2 fun i => ?_
  have hp : 0 < hH.eigenvalues i := hS.eigenvalues_pos i
  have hs : Real.sqrt (hH.eigenvalues i) ^ 2 = hH.eigenvalues i := Real.sq_sqrt hp.le
  have hs0 : 0 < Real.sqrt (hH.eigenvalues i) := Real.sqrt_pos.2 hp
  field_simp
  nlinarith [hs]

end InvSqrt

/-! ## §1.2 Whitened blocks: algebra -/

section Blocks

variable (tr : TruthSeq) (n : ℕ)

/-- The coefficient vector `w = pad(Λᵀ a) ∈ ℝ^p` with `aᵀ v = wᵀ ζ` for the block `v = Λ ζ_D`. -/
def wOf {d : ℕ} {Dset : Finset (Fin (tr.p n))} (Λ : Matrix (Fin d) Dset ℝ) (a : Fin d → ℝ) :
    Fin (tr.p n) → ℝ :=
  padVec (Subtype.val : Dset → Fin (tr.p n)) (Λᵀ *ᵥ a)

variable {tr n}

lemma wz_wOf {d : ℕ} {Dset : Finset (Fin (tr.p n))} (Λ : Matrix (Fin d) Dset ℝ) (a : Fin d → ℝ)
    (x : Fin (tr.p n) → ℝ) :
    tr.wz n (wOf tr n Λ a) x = a ⬝ᵥ evalBlock tr n d Dset Λ x := by
  unfold TruthSeq.wz wOf evalBlock
  rw [sum_pad Subtype.val_injective (Λᵀ *ᵥ a) (fun j t => t * tr.zeta n j x) (fun j => by simp)]
  rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose]
  rfl

lemma card_wOf_le {d : ℕ} {Dset : Finset (Fin (tr.p n))} (Λ : Matrix (Fin d) Dset ℝ) (a : Fin d → ℝ) :
    #{j | wOf tr n Λ a j ≠ 0} ≤ Dset.card := by
  classical
  refine Finset.card_le_card fun j hj => ?_
  simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hj
  by_contra hjD
  apply hj
  refine padVec_apply_of_notMem _ ?_
  rintro ⟨k, rfl⟩
  exact hjD k.2

/-- The population variance of `aᵀ v` for a whitened block: `Var(aᵀ v) = aᵀ a`. -/
lemma variance_wOf {d : ℕ} {Dset : Finset (Fin (tr.p n))} {Λ : Matrix (Fin d) Dset ℝ}
    (hΛ : IsWhitenedBlock tr n d Dset Λ)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) (a : Fin d → ℝ) :
    variance (tr.wz n (wOf tr n Λ a)) (tr.Px n) = a ⬝ᵥ a := by
  classical
  have h := variance_wzs (Px := tr.Px n) hL2 (wOf tr n Λ a)
  rw [wzs_eq, Gam_eq] at h
  rw [h]
  unfold wOf
  rw [pad_quad Subtype.val_injective]
  have e : (Matrix.of (tr.corr n)).submatrix (Subtype.val : Dset → Fin (tr.p n)) Subtype.val =
      corrMat tr n Dset := rfl
  rw [e]
  unfold IsWhitenedBlock at hΛ
  rw [Matrix.mulVec_transpose, ← Matrix.dotProduct_mulVec, Matrix.mulVec_mulVec, ← Matrix.mulVec_transpose,
    Matrix.mulVec_mulVec, hΛ, Matrix.one_mulVec]

/-- Rows `v_i = Λ ζ_{D,i}` of a block on a data set. -/
def blockRow {d : ℕ} {Dset : Finset (Fin (tr.p n))} (Λ : Matrix (Fin d) Dset ℝ) (D : Data n (tr.p n))
    (i : Fin n) : Fin d → ℝ :=
  evalBlock tr n d Dset Λ (D i).1

/-- The sample mean `v̄ = n⁻¹ Σ v_i`. -/
def blockMean {d : ℕ} {Dset : Finset (Fin (tr.p n))} (Λ : Matrix (Fin d) Dset ℝ) (D : Data n (tr.p n)) :
    Fin d → ℝ :=
  fun k => (n : ℝ)⁻¹ * ∑ i, blockRow Λ D i k

/-- The matrix `n⁻¹ Σ v_i v_iᵀ`. -/
def blockSecond {d : ℕ} {Dset : Finset (Fin (tr.p n))} (Λ : Matrix (Fin d) Dset ℝ) (D : Data n (tr.p n)) :
    Matrix (Fin d) (Fin d) ℝ :=
  Matrix.of fun k l => (n : ℝ)⁻¹ * ∑ i, blockRow Λ D i k * blockRow Λ D i l

/-- The centred sample second moment `Ĝ = n⁻¹ Σ (v_i - v̄)(v_i - v̄)ᵀ`. -/
def blockGhat {d : ℕ} {Dset : Finset (Fin (tr.p n))} (Λ : Matrix (Fin d) Dset ℝ) (D : Data n (tr.p n)) :
    Matrix (Fin d) (Fin d) ℝ :=
  Matrix.of fun k l => (n : ℝ)⁻¹ * ∑ i, (blockRow Λ D i k - blockMean Λ D k) *
    (blockRow Λ D i l - blockMean Λ D l)

end Blocks

/-! ### Elementary sums -/

section Sums

variable {n d : ℕ}

lemma quad_of_sum (v : Fin n → Fin d → ℝ) (a : Fin d → ℝ) (c : ℝ) :
    a ⬝ᵥ (Matrix.of (fun k l => c * ∑ i, v i k * v i l) *ᵥ a) = c * ∑ i, (a ⬝ᵥ v i) ^ 2 := by
  have h1 : ∀ i, (a ⬝ᵥ v i) ^ 2 = ∑ k, ∑ l, a k * v i k * (a l * v i l) := fun i => by
    rw [sq, dotProduct, Finset.sum_mul_sum]
  calc a ⬝ᵥ (Matrix.of (fun k l => c * ∑ i, v i k * v i l) *ᵥ a)
      = ∑ k, ∑ l, ∑ i, c * (a k * v i k * (a l * v i l)) := by
        simp only [dotProduct, mulVec, of_apply, Finset.mul_sum, Finset.sum_mul]
        refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun l _ =>
          Finset.sum_congr rfl fun i _ => ?_
        ring
    _ = ∑ k, ∑ i, ∑ l, c * (a k * v i k * (a l * v i l)) :=
        Finset.sum_congr rfl fun k _ => Finset.sum_comm
    _ = ∑ i, ∑ k, ∑ l, c * (a k * v i k * (a l * v i l)) := Finset.sum_comm
    _ = c * ∑ i, (a ⬝ᵥ v i) ^ 2 := by
        simp only [h1, Finset.mul_sum]

lemma dot_mean (v : Fin n → Fin d → ℝ) (a : Fin d → ℝ) :
    a ⬝ᵥ (fun k => (n : ℝ)⁻¹ * ∑ i, v i k) = (n : ℝ)⁻¹ * ∑ i, a ⬝ᵥ v i := by
  simp only [dotProduct, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun i _ => by ring

/-- `n⁻¹ Σ (x_i - x̄)² = n⁻¹ Σ x_i² - x̄²` with `x̄ = n⁻¹ Σ x_i`, `n ≥ 1`. -/
lemma mean_sq_sub_mean (hn : 1 ≤ n) (x : Fin n → ℝ) :
    (n : ℝ)⁻¹ * ∑ i, (x i - (n : ℝ)⁻¹ * ∑ j, x j) ^ 2 =
      (n : ℝ)⁻¹ * ∑ i, x i ^ 2 - ((n : ℝ)⁻¹ * ∑ j, x j) ^ 2 := by
  have hn0 : (n : ℝ) ≠ 0 := by positivity
  set m := (n : ℝ)⁻¹ * ∑ j, x j with hm
  have hsum : ∑ j, x j = n * m := by rw [hm]; field_simp
  have : ∑ i, (x i - m) ^ 2 = ∑ i, x i ^ 2 - 2 * m * ∑ i, x i + n * m ^ 2 := by
    have e : ∀ i, (x i - m) ^ 2 = x i ^ 2 - 2 * m * x i + m ^ 2 := fun i => by ring
    have h2 : ∑ i, 2 * m * x i = 2 * m * ∑ i, x i := (Finset.mul_sum _ _ _).symm
    have h3 : ∑ _i : Fin n, m ^ 2 = n * m ^ 2 := by simp
    simp only [e]
    rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, h2, h3]
  rw [this, hsum]
  have hinv : (n : ℝ)⁻¹ * n = 1 := inv_mul_cancel₀ hn0
  linear_combination (-(m ^ 2)) * hinv

lemma dot_sq_le (a b : Fin d → ℝ) : (a ⬝ᵥ b) ^ 2 ≤ (a ⬝ᵥ a) * (b ⬝ᵥ b) := by
  simp only [dotProduct]
  have := Finset.sum_mul_sq_le_sq_mul_sq Finset.univ a b
  simpa [sq] using this

lemma dot_self_nonneg (a : Fin d → ℝ) : 0 ≤ a ⬝ᵥ a := by
  simp only [dotProduct]; exact Finset.sum_nonneg fun i _ => mul_self_nonneg _

end Sums

/-! ## §1.2 Lemma E3, item (i) -/

section E3i

variable {tr : TruthSeq} {n : ℕ}

lemma quad_blockSecond_sub_one {d : ℕ} {Dset : Finset (Fin (tr.p n))} (Λ : Matrix (Fin d) Dset ℝ)
    (D : Data n (tr.p n)) (a : Fin d → ℝ) :
    a ⬝ᵥ (blockSecond Λ D - 1) *ᵥ a = (n : ℝ)⁻¹ * ∑ i, (a ⬝ᵥ blockRow Λ D i) ^ 2 - a ⬝ᵥ a := by
  rw [Matrix.sub_mulVec, dotProduct_sub, Matrix.one_mulVec]
  unfold blockSecond
  rw [quad_of_sum]

lemma mean_sub_one (hn : 1 ≤ n) (x : Fin n → ℝ) :
    (n : ℝ)⁻¹ * ∑ i, (x i - 1) = (n : ℝ)⁻¹ * ∑ i, x i - 1 := by
  have hn0 : (n : ℝ) ≠ 0 := by positivity
  have hs : ∑ i, (x i - 1) = ∑ i, x i - n := by
    rw [Finset.sum_sub_distrib]; simp
  rw [hs]
  linear_combination (-1 : ℝ) * inv_mul_cancel₀ hn0

/-- The two displays of `ℰ₃` for the coefficient vector `wOf Λ a` of a whitened block, in block form. -/
lemma E3_block_displays {q d : ℕ} {Dset : Finset (Fin (tr.p n))} {Λ : Matrix (Fin d) Dset ℝ} {δ : ℝ}
    {D : Data n (tr.p n)} (hE : EventE3 tr n q δ D) (hΛ : IsWhitenedBlock tr n d Dset Λ)
    (hDq : Dset.card ≤ q) (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n))
    (a : Fin d → ℝ) :
    |(n : ℝ)⁻¹ * ∑ i, (a ⬝ᵥ blockRow Λ D i) ^ 2 - a ⬝ᵥ a| ≤ δ * (a ⬝ᵥ a) ∧
    |a ⬝ᵥ blockMean Λ D| ≤ δ * Real.sqrt (a ⬝ᵥ a) := by
  obtain ⟨h1, h2⟩ := hE (wOf tr n Λ a) ((card_wOf_le Λ a).trans hDq)
  rw [variance_wOf hΛ hL2] at h1 h2
  simp only [wz_wOf] at h1 h2
  refine ⟨h1, ?_⟩
  unfold blockMean
  rw [dot_mean]
  exact h2

/-- **Lemma E3 (i)** (`A4:lemE3`): on `ℰ₃` with `δ ≤ 1/8`, for every whitened block `v` in a set of at most `q`
candidates: `‖n⁻¹ Σ v_i v_iᵀ - I‖ ≤ δ`, `‖v̄‖ ≤ δ`, and `‖Ĝ - I‖ ≤ 2δ` (quadratic-form shape). -/
theorem lemE3_i {q d : ℕ} {Dset : Finset (Fin (tr.p n))} {Λ : Matrix (Fin d) Dset ℝ} {δ : ℝ}
    {D : Data n (tr.p n)} (hn : 1 ≤ n) (hδ0 : 0 ≤ δ) (hδ1 : δ ≤ 1 / 8) (hE : EventE3 tr n q δ D)
    (hΛ : IsWhitenedBlock tr n d Dset Λ) (hDq : Dset.card ≤ q)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) :
    (∀ a : Fin d → ℝ, |a ⬝ᵥ (blockSecond Λ D - 1) *ᵥ a| ≤ δ * (a ⬝ᵥ a)) ∧
    blockMean Λ D ⬝ᵥ blockMean Λ D ≤ δ ^ 2 ∧
    (∀ a : Fin d → ℝ, |a ⬝ᵥ (blockGhat Λ D - 1) *ᵥ a| ≤ 2 * δ * (a ⬝ᵥ a)) := by
  have hdisp := E3_block_displays hE hΛ hDq hL2
  -- the mean
  have hmean : blockMean Λ D ⬝ᵥ blockMean Λ D ≤ δ ^ 2 := by
    have h := (hdisp (blockMean Λ D)).2
    set t := Real.sqrt (blockMean Λ D ⬝ᵥ blockMean Λ D) with ht
    have ht0 : 0 ≤ t := Real.sqrt_nonneg _
    have htt : t ^ 2 = blockMean Λ D ⬝ᵥ blockMean Λ D := Real.sq_sqrt (dot_self_nonneg _)
    rw [← htt] at h ⊢
    have h' : t ^ 2 ≤ δ * t := (le_abs_self _).trans h
    nlinarith
  have hquad : ∀ a : Fin d → ℝ, a ⬝ᵥ (blockSecond Λ D - 1) *ᵥ a =
      (n : ℝ)⁻¹ * ∑ i, (a ⬝ᵥ blockRow Λ D i) ^ 2 - a ⬝ᵥ a := by
    intro a
    rw [Matrix.sub_mulVec, dotProduct_sub, Matrix.one_mulVec]
    unfold blockSecond
    rw [quad_of_sum]
  refine ⟨fun a => by rw [hquad]; exact (hdisp a).1, hmean, fun a => ?_⟩
  -- `Ĝ = n⁻¹ Σ v vᵀ - v̄ v̄ᵀ`
  have hG : a ⬝ᵥ (blockGhat Λ D - 1) *ᵥ a =
      ((n : ℝ)⁻¹ * ∑ i, (a ⬝ᵥ blockRow Λ D i) ^ 2 - a ⬝ᵥ a) - (a ⬝ᵥ blockMean Λ D) ^ 2 := by
    rw [Matrix.sub_mulVec, dotProduct_sub, Matrix.one_mulVec]
    unfold blockGhat
    rw [quad_of_sum (fun i k => blockRow Λ D i k - blockMean Λ D k)]
    have e1 : ∀ i, a ⬝ᵥ (fun k => blockRow Λ D i k - blockMean Λ D k) =
        a ⬝ᵥ blockRow Λ D i - (n : ℝ)⁻¹ * ∑ j, a ⬝ᵥ blockRow Λ D j := by
      intro i
      have : (fun k => blockRow Λ D i k - blockMean Λ D k) = blockRow Λ D i - blockMean Λ D := rfl
      rw [this, dotProduct_sub]
      unfold blockMean
      rw [dot_mean]
    simp_rw [e1]
    rw [mean_sq_sub_mean hn (fun i => a ⬝ᵥ blockRow Λ D i)]
    unfold blockMean
    rw [dot_mean]
    ring
  rw [hG]
  have hcs : (a ⬝ᵥ blockMean Λ D) ^ 2 ≤ (a ⬝ᵥ a) * δ ^ 2 :=
    (dot_sq_le a _).trans (mul_le_mul_of_nonneg_left hmean (dot_self_nonneg a))
  have h1 := (hdisp a).1
  have haa := dot_self_nonneg a
  have hd2 : (a ⬝ᵥ a) * δ ^ 2 ≤ δ * (a ⬝ᵥ a) := by nlinarith
  rw [abs_le] at h1 ⊢
  constructor <;> nlinarith [sq_nonneg (a ⬝ᵥ blockMean Λ D)]

end E3i

/-! ## §1.2 Lemma E3, item (ii): `ℰ₃ ⊆ ℰ⁺_des(q)` and what the design event gives -/

section E3ii

variable {tr : TruthSeq} {n : ℕ}

lemma wz_single (j : Fin (tr.p n)) (x : Fin (tr.p n) → ℝ) :
    tr.wz n (Pi.single j 1) x = tr.zeta n j x := by
  unfold TruthSeq.wz
  rw [Finset.sum_eq_single j (fun k _ hk => by simp [Pi.single_apply, hk]) (by simp)]
  simp

lemma card_single (j : Fin (tr.p n)) : #{k | (Pi.single j (1 : ℝ) : Fin (tr.p n) → ℝ) k ≠ 0} = 1 := by
  classical
  rw [Finset.card_eq_one]
  refine ⟨j, ?_⟩
  ext k
  by_cases hk : k = j <;> simp [Pi.single_apply, hk]

lemma variance_zeta (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n))
    (hvar : ∀ j, 0 < tr.var n j) (j : Fin (tr.p n)) :
    variance (tr.wz n (Pi.single j 1)) (tr.Px n) = 1 := by
  have h := variance_wzs (Px := tr.Px n) hL2 (Pi.single j 1)
  rw [wzs_eq] at h
  rw [h]
  have hd : Gam (tr.Px n) j j = 1 := Gam_diag j (hvar j)
  simp [Matrix.mulVec_single, hd]

/-- A sample sum identity: `Σ (a + u_i)² = n a² + 2 a Σ u_i + Σ u_i²`. -/
lemma sum_add_sq (a : ℝ) (u : Fin n → ℝ) :
    ∑ i, (a + u i) ^ 2 = n * a ^ 2 + 2 * a * ∑ i, u i + ∑ i, u i ^ 2 := by
  simp only [add_sq, Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    nsmul_eq_mul, Finset.mul_sum]

/-- Lemma E3 (ii), event form used internally (no `s₀ ≤ q` needed for `ℰ₁`, `ℰ₂(q)`; `ℰ₀` under `s₀ ≤ q`). -/
theorem lemE3_ii_events {q : ℕ} {δ : ℝ} {D : Data n (tr.p n)} (hn : 3 ≤ n) (hq : 1 ≤ q) (hδ0 : 0 ≤ δ)
    (hδ1 : δ ≤ 1 / 8) (hE : EventE3 tr n q δ D)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) (hvar : ∀ j, 0 < tr.var n j) :
    E1 (tr.sd n) D ∧ E2 (tr.mean n) (tr.sd n) (Matrix.of (tr.corr n)) q D ∧
      ((tr.S0 n).card ≤ q → E0 (tr.β n) (sigVar tr n) D) := by
  classical
  have hnR : (3 : ℝ) ≤ n := by exact_mod_cast hn
  have hn0 : (0 : ℝ) < n := by linarith
  refine ⟨?_, ?_, ?_⟩
  · -- `ℰ₁`
    intro j
    obtain ⟨h1, h2⟩ := hE (Pi.single j 1) (by rw [card_single]; exact hq)
    rw [variance_zeta hL2 hvar] at h1 h2
    simp only [wz_single, Real.sqrt_one, mul_one] at h1 h2
    set s := tr.sd n j with hs
    have hs0 : 0 < s := Real.sqrt_pos.2 (hvar j)
    set z : Fin n → ℝ := fun i => tr.zeta n j (D i).1 with hz
    set S := (n : ℝ)⁻¹ * ∑ i, z i ^ 2 with hS
    set zb := (n : ℝ)⁻¹ * ∑ i, z i with hzb
    have hx : ∀ i, xcol D j i = tr.mean n j + s * z i := by
      intro i
      show (D i).1 j = tr.mean n j + s * (((D i).1 j - tr.mean n j) / s)
      rw [mul_div_cancel₀ _ hs0.ne']
      ring
    have hxb : smean (xcol D j) = tr.mean n j + s * zb := by
      unfold smean
      simp_rw [hx]
      rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul,
        ← Finset.mul_sum, hzb]
      field_simp
    have hsum : ∑ i, (xcol D j i - smean (xcol D j)) ^ 2 = s ^ 2 * (n * (S - zb ^ 2)) := by
      have hm := mean_sq_sub_mean (by omega : 1 ≤ n) z
      have e : ∀ i, (xcol D j i - smean (xcol D j)) ^ 2 = s ^ 2 * (z i - zb) ^ 2 := by
        intro i; rw [hx, hxb]; ring
      simp_rw [e]
      rw [← Finset.mul_sum]
      congr 1
      rw [← hzb] at hm
      rw [← hS] at hm
      field_simp at hm ⊢
      linarith
    have hd2 : dcol D j ^ 2 = s ^ 2 * (n * (S - zb ^ 2)) / ((n : ℝ) - 1) := by
      unfold dcol ssd
      rw [Real.sq_sqrt]
      · rw [hsum]
      · apply div_nonneg
        · exact Finset.sum_nonneg fun i _ => sq_nonneg _
        · linarith
    have hzb2 : zb ^ 2 ≤ δ ^ 2 := by
      have := abs_le.1 h2
      nlinarith
    rw [abs_le] at h1
    have hn1 : (0 : ℝ) < (n : ℝ) - 1 := by linarith
    have hs2 : 0 < s ^ 2 := by positivity
    rw [hd2]
    constructor
    · rw [le_div_iff₀ hn1]
      have hSz : (1 / 2 : ℝ) ≤ S - zb ^ 2 := by
        nlinarith [mul_nonneg hδ0 (sub_nonneg.2 hδ1)]
      have : (1 / 2 : ℝ) * ((n : ℝ) - 1) ≤ n * (S - zb ^ 2) := by
        nlinarith [mul_le_mul_of_nonneg_left hSz hn0.le]
      nlinarith
    · rw [div_le_iff₀ hn1]
      have : n * (S - zb ^ 2) ≤ 2 * ((n : ℝ) - 1) := by nlinarith
      nlinarith
  · -- `ℰ₂(q)`
    intro a w hw
    have hwq : #{j | w j ≠ 0} ≤ q := by
      have : (#{j | w j ≠ 0} : ℕ) = supSize w := by unfold supSize; rfl
      rw [this]; exact hw
    obtain ⟨h1, h2⟩ := hE w hwq
    have hV : variance (tr.wz n w) (tr.Px n) = w ⬝ᵥ Matrix.of (tr.corr n) *ᵥ w := by
      have h := variance_wzs (Px := tr.Px n) hL2 w
      rwa [wzs_eq, Gam_eq] at h
    rw [← hV]
    set V := variance (tr.wz n w) (tr.Px n) with hVdef
    have hV0 : 0 ≤ V := variance_nonneg _ _
    have hrow : ∀ i, (a + ∑ j, w j * zrow (tr.mean n) (tr.sd n) D i j) = a + tr.wz n w (D i).1 := by
      intro i; rfl
    simp_rw [hrow]
    set u : Fin n → ℝ := fun i => tr.wz n w (D i).1 with hu
    rw [sum_add_sq a u]
    set r := Real.sqrt V with hr
    have hr2 : r ^ 2 = V := Real.sq_sqrt hV0
    have hr0 : 0 ≤ r := Real.sqrt_nonneg _
    set S := (n : ℝ)⁻¹ * ∑ i, u i ^ 2 with hS
    set ub := (n : ℝ)⁻¹ * ∑ i, u i with hub
    have hexp : (n : ℝ)⁻¹ * (n * a ^ 2 + 2 * a * ∑ i, u i + ∑ i, u i ^ 2) = a ^ 2 + 2 * a * ub + S := by
      rw [hS, hub]; field_simp
    rw [hexp]
    rw [abs_le] at h1 h2
    have hau : -(δ * (a ^ 2 + V)) ≤ 2 * a * ub := by
      have hab : 2 * |a| * r ≤ a ^ 2 + V := by
        rw [← hr2]; nlinarith [sq_nonneg (|a| - r), sq_abs a]
      have hub' : |ub| ≤ δ * r := abs_le.2 ⟨h2.1, h2.2⟩
      have : |2 * a * ub| ≤ δ * (a ^ 2 + V) := by
        rw [abs_mul, abs_mul]
        calc |2| * |a| * |ub| ≤ |2| * |a| * (δ * r) := by gcongr
          _ = δ * (2 * |a| * r) := by norm_num; ring
          _ ≤ δ * (a ^ 2 + V) := by gcongr
      linarith [neg_abs_le (2 * a * ub)]
    nlinarith
  · -- `ℰ₀`
    intro hs0q
    set w : Fin (tr.p n) → ℝ := fun j => tr.β n j * tr.sd n j with hw
    have hsd : ∀ j, 0 < tr.sd n j := fun j => Real.sqrt_pos.2 (hvar j)
    have hwc : #{j | w j ≠ 0} ≤ q := by
      have : (#{j | w j ≠ 0} : ℕ) = (tr.S0 n).card := by
        unfold TruthSeq.S0
        congr 1
        ext j
        simp [hw, (hsd j).ne']
      rw [this]; exact hs0q
    obtain ⟨h1, -⟩ := hE w hwc
    set c := ∑ j, tr.β n j * tr.mean n j with hc
    have hwz : ∀ x, tr.wz n w x = tr.signal n x - c := by
      intro x
      unfold TruthSeq.wz TruthSeq.zeta TruthSeq.signal
      rw [hc, ← Finset.sum_sub_distrib]
      refine Finset.sum_congr rfl fun j _ => ?_
      simp only [hw]
      field_simp [(hsd j).ne']
    have hsigm : Measurable (tr.signal n) := by
      unfold TruthSeq.signal
      exact Finset.measurable_sum _ fun j _ => (measurable_pi_apply j).mul_const _
    have hVeq : variance (tr.wz n w) (tr.Px n) = sigVar tr n := by
      have : tr.wz n w = fun x => tr.signal n x - c := funext hwz
      rw [this]
      exact variance_sub_const hsigm.aestronglyMeasurable c
    rw [hVeq] at h1
    have hV0 : 0 ≤ sigVar tr n := variance_nonneg _ _
    set u : Fin n → ℝ := fun i => tr.wz n w (D i).1 with hu
    have hsigU : ∀ i, sigU D (tr.β n) i = u i + c := by
      intro i
      simp only [hu, hwz]
      unfold sigU TruthSeq.signal
      ring
    unfold E0
    have hm : smean (sigU D (tr.β n)) = (n : ℝ)⁻¹ * ∑ i, u i + c := by
      unfold smean
      simp_rw [hsigU]
      rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
      field_simp
    have e : ∀ i, (sigU D (tr.β n) i - smean (sigU D (tr.β n))) ^ 2 =
        (u i - (n : ℝ)⁻¹ * ∑ j, u j) ^ 2 := by
      intro i; rw [hsigU, hm]; ring
    simp_rw [e]
    have hmq := mean_sq_sub_mean (by omega : 1 ≤ n) u
    have hle : ∑ i, (u i - (n : ℝ)⁻¹ * ∑ j, u j) ^ 2 ≤ ∑ i, u i ^ 2 := by
      have : (n : ℝ)⁻¹ * ∑ i, (u i - (n : ℝ)⁻¹ * ∑ j, u j) ^ 2 ≤ (n : ℝ)⁻¹ * ∑ i, u i ^ 2 := by
        rw [hmq]; nlinarith [sq_nonneg ((n : ℝ)⁻¹ * ∑ j, u j)]
      have hninv : (0 : ℝ) < (n : ℝ)⁻¹ := inv_pos.2 hn0
      exact le_of_mul_le_mul_left this hninv
    have hS : ∑ i, u i ^ 2 ≤ n * ((1 + δ) * sigVar tr n) := by
      have := (abs_le.1 h1).2
      have h' : (n : ℝ)⁻¹ * ∑ i, u i ^ 2 ≤ (1 + δ) * sigVar tr n := by linarith
      rw [inv_mul_le_iff₀ hn0] at h'
      exact h'
    refine hle.trans (hS.trans ?_)
    have hk : (n : ℝ) * (1 + δ) ≤ 2 * ((n : ℝ) - 1) := by
      nlinarith [mul_nonneg (sub_nonneg.2 hnR) (sub_nonneg.2 hδ1)]
    nlinarith [mul_le_mul_of_nonneg_right hk hV0]

/-- **Lemma E3 (ii)** (`A4:lemE3`; HQ CP-B correction: `s₀ ≤ q` is an explicit hypothesis): on `ℰ₃(q, δ)` with
`δ ≤ 1/8`, `n ≥ 3`, `q ≥ 1` and `s₀ ≤ q`, the events `ℰ₁`, `ℰ₂(q)`, `ℰ₀` hold, i.e. `ℰ₃ ⊆ ℰ⁺_des(q)`. -/
theorem lemE3_ii {q : ℕ} {δ : ℝ} {D : Data n (tr.p n)} (hn : 3 ≤ n) (hq : 1 ≤ q)
    (hs0q : (tr.S0 n).card ≤ q) (hδ0 : 0 ≤ δ) (hδ1 : δ ≤ 1 / 8) (hE : EventE3 tr n q δ D)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) (hvar : ∀ j, 0 < tr.var n j) :
    E1 (tr.sd n) D ∧ E2 (tr.mean n) (tr.sd n) (Matrix.of (tr.corr n)) q D ∧ E0 (tr.β n) (sigVar tr n) D := by
  obtain ⟨h1, h2, h0⟩ := lemE3_ii_events hn hq hδ0 hδ1 hE hL2 hvar
  exact ⟨h1, h2, h0 hs0q⟩

/-- `ℰ₃ ⊆ ℰ⁺_des(q)` (`A4:lemE3` (ii)), under `s₀ ≤ q`. -/
theorem lemE3_subset_EdesPlus {q : ℕ} {δ : ℝ} {D : Data n (tr.p n)} (hn : 3 ≤ n) (hq : 1 ≤ q)
    (hs0q : (tr.S0 n).card ≤ q) (hδ0 : 0 ≤ δ) (hδ1 : δ ≤ 1 / 8) (hE : EventE3 tr n q δ D)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) (hvar : ∀ j, 0 < tr.var n j) :
    EdesPlus tr q n D := by
  obtain ⟨h1, h2, h0⟩ := lemE3_ii hn hq hs0q hδ0 hδ1 hE hL2 hvar
  exact ⟨⟨h1, h2⟩, h0⟩

/-- **What the design event gives on `ℰ₃`** (`A4` §1.2, after Lemma E3; `L-DES` v1.1 §3 (i), (iii), (iv)′, (v)):
on `ℰ₃(q, δ)` with `δ ≤ 1/8`, `n ≥ 3`, under A5 at `n` through `q` (`c_ψ ≤ n λ_min Corr(x_T)` for
`1 ≤ |T| ≤ q`), `s₀ ≤ q` and A6 (`BoundedSNR`): `ℰ₃ ⊆ ℰ⁺_des(q)`, `p_ret = p`, `½ ≤ ŝ_j²/Var(x_j) ≤ 2`,
`(WF)` `λ_min(G_T) ≥ g₀ = c_ψ/8` for `1 ≤ |T| ≤ q`, `(DG)` `D_{S∪J}/D_S ≥ [c_D(n+1)]^{|J|}`,
`(E)` `‖μ‖² ≤ n M_E σ²` and `(C)` `‖θ*‖² ≤ n M_C σ²` with `M_E = 2κ̄`, `M_C = 16κ̄/c_ψ`. -/
theorem lemE3_ii_consequences {q : ℕ} {δ cψ κbar : ℝ} {D : Data n (tr.p n)} (hn : 3 ≤ n) (hq : 1 ≤ q)
    (hδ0 : 0 ≤ δ) (hδ1 : δ ≤ 1 / 8) (hcψ : 0 < cψ) (hκ : 0 ≤ κbar) (hE : EventE3 tr n q δ D)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) (hvar : ∀ j, 0 < tr.var n j)
    (hA5 : ∀ T : Finset (Fin (tr.p n)), T.Nonempty → T.card ≤ q → cψ ≤ n * lambdaMin (corrMat tr n T))
    (hs0q : (tr.S0 n).card ≤ q) (hSNR : BoundedSNR tr κbar) :
    EdesPlus tr q n D ∧ pret D = tr.p n ∧
      (∀ j, (1 / 2) * tr.var n j ≤ dcol D j ^ 2 ∧ dcol D j ^ 2 ≤ 2 * tr.var n j) ∧
      FW (Xmat D) q (p1_g0 cψ) ∧
      (∀ {S J : Finset (Fin (tr.p n))}, Disjoint S J → (S ∪ J).card ≤ q →
        (p1_cD cψ * ((n : ℝ) + 1)) ^ J.card ≤
          Dfac n (colSub (Xmat D) (S ∪ J)) / Dfac n (colSub (Xmat D) S)) ∧
      ∑ i, muVec D (tr.β n) i ^ 2 ≤ n * p1_ME κbar * tr.σ n ^ 2 ∧
      ∑ j, thetaVec D (tr.β n) j ^ 2 ≤ n * p1_MC cψ κbar * tr.σ n ^ 2 := by
  classical
  obtain ⟨hE1, hE2, hE0⟩ := lemE3_ii hn hq hs0q hδ0 hδ1 hE hL2 hvar
  have hEdes : Edes (tr.mean n) (tr.sd n) (Matrix.of (tr.corr n)) q D := ⟨hE1, hE2⟩
  have hplus : EdesPlus tr q n D := ⟨hEdes, hE0⟩
  have hσ : ∀ j, 0 < tr.sd n j := fun j => Real.sqrt_pos.2 (hvar j)
  have hΓ : (Matrix.of (tr.corr n)).IsHermitian := by
    have := (Gam_posSemidef (Px := tr.Px n) hL2).isHermitian
    rwa [Gam_eq] at this
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hA5' : ∀ T : Finset (Fin (tr.p n)), T.Nonempty → T.card ≤ q →
      cψ / n ≤ lambdaMin ((Matrix.of (tr.corr n)).submatrix (Subtype.val : T → Fin (tr.p n)) Subtype.val) := by
    intro T hT hTq
    have := hA5 T hT hTq
    rw [div_le_iff₀ hn0]
    have e : corrMat tr n T =
        (Matrix.of (tr.corr n)).submatrix (Subtype.val : T → Fin (tr.p n)) Subtype.val := rfl
    rw [e] at this
    linarith
  have hn1 : 1 ≤ n := by omega
  have hv : ∀ j, 0 < colVar (tr.Px n) j := hvar
  have hD : D ∈ E1D (tr.Px n) n := mem_E1D_of_E1 hv hE1
  have hFW : FW (Xmat D) q (cψ / 8) := FW_of_Edes (tr.mean n) (tr.sd n) _ q D hn1 hcψ hσ hΓ hEdes hA5'
  have hκσ : 0 ≤ κbar * tr.σ n ^ 2 := by positivity
  obtain ⟨-, hE2'⟩ := BR_E hn1 hκ hE0 (sigVar_le hSNR n hL2 hκσ)
  have hβq : supSize (tr.β n) ≤ q := by
    have : supSize (tr.β n) = (tr.S0 n).card := by unfold supSize TruthSeq.S0; rfl
    rw [this]; exact hs0q
  have hC := BR_C_floor (tr.Px n) hD hFW (tr.β n) hβq
  have hg : 0 < cψ / 8 := by positivity
  refine ⟨hplus, B1b_pret _ hD, fun j => ?_, hFW, fun hd hSJ => ?_, ?_, ?_⟩
  · have h := hE1 j
    have hs : tr.sd n j ^ 2 = tr.var n j := Real.sq_sqrt (hvar j).le
    rw [hs] at h
    exact h
  · exact DG_of_Edes (tr.mean n) (tr.sd n) _ q D hn1 hcψ hσ hΓ hEdes hA5' hd hSJ
  · unfold p1_ME; linarith [hE2']
  · unfold p1_MC
    have hC1 : ∑ j, thetaVec D (tr.β n) j ^ 2 ≤ (∑ i, muVec D (tr.β n) i ^ 2) / (cψ / 8) := by
      rw [le_div_iff₀ hg, mul_comm]; exact hC
    refine hC1.trans ?_
    rw [div_le_iff₀ hg]
    calc ∑ i, muVec D (tr.β n) i ^ 2 ≤ n * (2 * κbar) * tr.σ n ^ 2 := hE2'
      _ = n * (16 * κbar / cψ) * tr.σ n ^ 2 * (cψ / 8) := by field_simp; ring

end E3ii

/-! ## §1.2 The whitened block `u_D = Corr(x_D)^{-1/2} ζ_D` -/

section UBlock

variable (tr : TruthSeq) (n : ℕ)

/-- `u_D := Corr(x_D)^{-1/2} ζ_D`, with output coordinates indexed by `Fin |D|`. -/
def uBlock (Dset : Finset (Fin (tr.p n))) : Matrix (Fin Dset.card) Dset ℝ :=
  (invSqrtM (corrMat tr n Dset)).submatrix Dset.equivFin.symm id

variable {tr n}

/-- Reindexing the output coordinates of a block by an equivalence preserves whitening. -/
lemma isWhitened_reindex {d d' : ℕ} {Dset : Finset (Fin (tr.p n))} (M : Matrix (Fin d') Dset ℝ)
    (e : Fin d ≃ Fin d') (hM : M * corrMat tr n Dset * Mᵀ = 1) :
    IsWhitenedBlock tr n d Dset (M.submatrix e id) := by
  unfold IsWhitenedBlock
  ext k l
  have := congrFun (congrFun hM (e k)) (e l)
  simp only [Matrix.mul_apply, Matrix.submatrix_apply, Matrix.transpose_apply, id] at this ⊢
  rw [this]
  simp [Matrix.one_apply, e.injective.eq_iff]

lemma isWhitened_reindex' {d : ℕ} {Dset : Finset (Fin (tr.p n))} (M : Matrix Dset Dset ℝ)
    (e : Fin d ≃ Dset) (hM : M * corrMat tr n Dset * Mᵀ = 1) :
    IsWhitenedBlock tr n d Dset (M.submatrix e id) := by
  unfold IsWhitenedBlock
  ext k l
  have := congrFun (congrFun hM (e k)) (e l)
  simp only [Matrix.mul_apply, Matrix.submatrix_apply, Matrix.transpose_apply, id] at this ⊢
  rw [this]
  simp [Matrix.one_apply, e.injective.eq_iff]

/-- **`u_D` is a whitened block in `D`** (`A4` §1.2), given `Corr(x_D) ≻ 0` (A9″, W4-Det `corrMat_posDef`). -/
theorem uBlock_whitened {Dset : Finset (Fin (tr.p n))} (hPD : (corrMat tr n Dset).PosDef) :
    IsWhitenedBlock tr n Dset.card Dset (uBlock tr n Dset) :=
  isWhitened_reindex' _ Dset.equivFin.symm (invSqrtM_whiten hPD)

/-- A whitened block of full dimension `|D|` is invertible: `Λᵀ (Λ Corr(x_D)) = I`. -/
lemma whitened_left_inv {d : ℕ} {Dset : Finset (Fin (tr.p n))} {Λ : Matrix (Fin d) Dset ℝ}
    (hΛ : IsWhitenedBlock tr n d Dset Λ) (e : Fin d ≃ Dset) :
    Λᵀ * (Λ * corrMat tr n Dset) = 1 :=
  (Matrix.mul_eq_one_comm_of_equiv e).1 hΛ

/-- Every `w` supported in `D` is `wOf Λ b` for `b = Λ Corr(x_D) w_D` (full-dimension whitened block). -/
lemma eq_wOf_of_supp {d : ℕ} {Dset : Finset (Fin (tr.p n))} {Λ : Matrix (Fin d) Dset ℝ}
    (hΛ : IsWhitenedBlock tr n d Dset Λ) (e : Fin d ≃ Dset) (w : Fin (tr.p n) → ℝ)
    (hw : ∀ j, j ∉ Dset → w j = 0) :
    wOf tr n Λ ((Λ * corrMat tr n Dset) *ᵥ fun k : Dset => w k.1) = w := by
  have hinv := whitened_left_inv hΛ e
  unfold wOf
  rw [Matrix.mulVec_mulVec, hinv, Matrix.one_mulVec]
  funext j
  by_cases hj : j ∈ Dset
  · exact padVec_apply Subtype.val_injective (fun k : Dset => w k.1) ⟨j, hj⟩
  · rw [hw j hj]
    refine padVec_apply_of_notMem _ ?_
    rintro ⟨k, rfl⟩
    exact hj k.2

end UBlock

/-! ## §1.2 Lemma E3: the probability bound -/

section E3Prob

variable {tr : TruthSeq} {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)} {P : ∀ n, Measure (Data n (tr.p n))}
  {n : ℕ}

lemma measurable_zeta (j : Fin (tr.p n)) : Measurable (tr.zeta n j) := by
  unfold TruthSeq.zeta
  exact ((measurable_pi_apply j).sub measurable_const).div_const _

lemma measurable_wz (w : Fin (tr.p n) → ℝ) : Measurable (tr.wz n w) := by
  unfold TruthSeq.wz
  exact Finset.measurable_sum _ fun j _ => (measurable_zeta j).const_mul _

lemma measurable_evalBlock {d : ℕ} {Dset : Finset (Fin (tr.p n))} (Λ : Matrix (Fin d) Dset ℝ) (a : Fin d → ℝ) :
    Measurable fun x => a ⬝ᵥ evalBlock tr n d Dset Λ x := by
  have : (fun x => a ⬝ᵥ evalBlock tr n d Dset Λ x) = tr.wz n (wOf tr n Λ a) := by
    funext x; rw [wz_wOf]
  rw [this]; exact measurable_wz _

/-- Lower integrals of functions of the design row under `Q n` are integrals under `P_x`. -/
lemma lintegral_fst (hCP : CandidateProjection tr Q P) {f : (Fin (tr.p n) → ℝ) → ℝ≥0∞} (hf : Measurable f) :
    ∫⁻ z, f z.1 ∂(Q n) = ∫⁻ x, f x ∂(tr.Px n) := by
  rw [← hCP.Px_eq n, lintegral_map hf measurable_fst]

lemma integral_fst (hCP : CandidateProjection tr Q P) {f : (Fin (tr.p n) → ℝ) → ℝ} (hf : Measurable f) :
    ∫ z, f z.1 ∂(Q n) = ∫ x, f x ∂(tr.Px n) := by
  rw [← hCP.Px_eq n, integral_map measurable_fst.aemeasurable hf.aestronglyMeasurable]

/-- A unit direction of a whitened block satisfies the hypotheses of Lemma B with `c = L` (under `Q n`). -/
lemma unit_dir_lemB_hyps (hCP : CandidateProjection tr Q P) {L : ℝ} {q d : ℕ}
    {Dset : Finset (Fin (tr.p n))} {Λ : Matrix (Fin d) Dset ℝ} (hΛ : IsWhitenedBlock tr n d Dset Λ)
    (hDq : Dset.card ≤ q) (hSG : SubGaussianWin tr L q n)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) {a : Fin d → ℝ} (ha : a ⬝ᵥ a = 1) :
    Measurable (fun z : (Fin (tr.p n) → ℝ) × ℝ => a ⬝ᵥ evalBlock tr n d Dset Λ z.1) ∧
    ∫ z, (a ⬝ᵥ evalBlock tr n d Dset Λ z.1) ^ 2 ∂(Q n) = 1 ∧
    ∀ t : ℝ, ∫⁻ z, ENNReal.ofReal (Real.exp (t * (a ⬝ᵥ evalBlock tr n d Dset Λ z.1))) ∂(Q n)
      ≤ ENNReal.ofReal (Real.exp (L ^ 2 * t ^ 2 / 2)) := by
  have hm := measurable_evalBlock Λ a
  have hV := variance_wOf hΛ hL2 a
  rw [ha] at hV
  refine ⟨hm.comp measurable_fst, ?_, fun t => ?_⟩
  · rw [integral_fst hCP (hm.pow_const 2)]
    have : (fun x => (a ⬝ᵥ evalBlock tr n d Dset Λ x) ^ 2) = fun x => wzs (tr.Px n) (wOf tr n Λ a) x ^ 2 := by
      funext x; rw [wzs_eq, wz_wOf]
    rw [this, integral_wzs_sq hL2]
    have h := variance_wzs (Px := tr.Px n) hL2 (wOf tr n Λ a)
    rw [← h, wzs_eq, hV]
  · have hf : Measurable fun x => ENNReal.ofReal (Real.exp (t * (a ⬝ᵥ evalBlock tr n d Dset Λ x))) :=
      ENNReal.measurable_ofReal.comp (Real.measurable_exp.comp (hm.const_mul t))
    refine (lintegral_fst hCP hf).trans_le ?_
    have h := hSG t (wOf tr n Λ a) ((card_wOf_le Λ a).trans hDq)
    rw [hV] at h
    simp only [wz_wOf] at h
    simpa using h

/-- The numeric step of Lemma E3: with `δ = δ_n(q,t)` and `Y = q log(9p) + t + 3`, `n δ²/(2560 L⁴) ≥ Y` and
`n δ²/(8 L²) ≥ Y`. -/
lemma deltaE3_sq {L : ℝ} (hL : 1 ≤ L) {p q : ℕ} {t : ℝ} (hY : 0 ≤ (q : ℝ) * Real.log (9 * (p : ℝ)) + t + 3)
    (hn : 1 ≤ n) :
    (q : ℝ) * Real.log (9 * (p : ℝ)) + t + 3 ≤ (n : ℝ) * (deltaE3 L n p q t / 2) ^ 2 / (640 * L ^ 4) ∧
    (q : ℝ) * Real.log (9 * (p : ℝ)) + t + 3 ≤ (n : ℝ) * (deltaE3 L n p q t / 2) ^ 2 / (2 * L ^ 2) := by
  set Y := (q : ℝ) * Real.log (9 * (p : ℝ)) + t + 3 with hYdef
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
  have hsq : Real.sqrt (Y / n) ^ 2 = Y / n := Real.sq_sqrt (div_nonneg hY hn0.le)
  have hd : (n : ℝ) * (deltaE3 L n p q t / 2) ^ 2 = 51 ^ 2 * L ^ 4 * Y / 4 := by
    unfold deltaE3
    rw [← hYdef]
    have : (51 * L ^ 2 * Real.sqrt (Y / n) / 2) ^ 2 = 51 ^ 2 * L ^ 4 * (Real.sqrt (Y / n) ^ 2) / 4 := by ring
    rw [this, hsq]
    field_simp
  have hL4 : 0 < L ^ 4 := by positivity
  have hL2 : 1 ≤ L ^ 2 := by nlinarith
  rw [hd]
  constructor
  · rw [le_div_iff₀ (by positivity)]
    nlinarith
  · rw [le_div_iff₀ (by positivity)]
    have : (0 : ℝ) ≤ L ^ 2 * Y := by positivity
    nlinarith

/-- **Lemma E3, probability** (`A4:lemE3`): `P(ℰ₃(q,t)ᶜ) ≤ e^{-t}`, for `n ≥ 3`, `q ≥ 1`, `t > 0`, A4 at `n` for
sets of size `≤ q`, and `δ_n(q,t) ≤ 1/8` (Lemma B (b), (c), a `1/4`-net of `≤ 9^{q'}` points, a `1/2`-net of
`≤ 5^{q'}` points, and at most `p^{q'}` sets `T`, `q' = min(q, p)`). -/
theorem lemE3_prob (hB : LemBHyp) (hN : SphereNetHyp) (hPD : CorrPosDefHyp tr)
    (hCP : CandidateProjection tr Q P) {L t : ℝ} {q : ℕ} (hL : 1 ≤ L) (hn : 3 ≤ n) (hq : 1 ≤ q)
    (hp : 1 ≤ tr.p n) (ht : 0 < t) (hSG : SubGaussianWin tr L q n)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n))
    (hδ : deltaE3 L n (tr.p n) q t ≤ 1 / 8) :
    P n {D | ¬ EventE3 tr n q (deltaE3 L n (tr.p n) q t) D} ≤ ENNReal.ofReal (Real.exp (-t)) := by
  classical
  haveI := hCP.Q_prob n
  set δ := deltaE3 L n (tr.p n) q t with hδdef
  set p := tr.p n with hpdef
  set q' := min q p with hq'
  have hq'p : q' ≤ p := min_le_right _ _
  have hq'q : q' ≤ q := min_le_left _ _
  have hn1 : 1 ≤ n := by omega
  have hδ0 : 0 ≤ δ := by
    rw [hδdef]; unfold deltaE3; positivity
  set Y := (q : ℝ) * Real.log (9 * (p : ℝ)) + t + 3 with hYdef
  have hlog9p : 0 ≤ Real.log (9 * (p : ℝ)) := by
    apply Real.log_nonneg
    have : (1 : ℝ) ≤ p := by exact_mod_cast hp
    linarith
  have hY : 0 ≤ Y := by positivity
  obtain ⟨hsqY, hmeanY⟩ := deltaE3_sq (n := n) hL (p := p) (q := q) (t := t) hY hn1
  -- the sets `T` and the nets
  set 𝒯 := Finset.powersetCard q' (Finset.univ : Finset (Fin p)) with h𝒯
  choose N9 hN9card hN9unit hN9net using fun T : Finset (Fin p) => hN.quarter (Fin T.card)
  choose N5 hN5card hN5unit hN5net using fun T : Finset (Fin p) => hN.half (Fin T.card)
  have hYpos : 0 < Y := by positivity
  have hδpos : 0 < δ := by
    rw [hδdef]; unfold deltaE3
    have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
    have : 0 < Real.sqrt (Y / n) := Real.sqrt_pos.2 (div_pos hYpos hn0)
    rw [← hYdef]; positivity
  -- bad events
  let B1 : (T : Finset (Fin p)) → (Fin T.card → ℝ) → Set (Data n p) := fun T a =>
    {D | δ / 2 ≤ |(n : ℝ)⁻¹ * ∑ i, ((a ⬝ᵥ blockRow (uBlock tr n T) D i) ^ 2 - 1)|}
  let B2 : (T : Finset (Fin p)) → (Fin T.card → ℝ) → Set (Data n p) := fun T a =>
    {D | δ / 2 ≤ |(n : ℝ)⁻¹ * ∑ i, a ⬝ᵥ blockRow (uBlock tr n T) D i|}
  -- Step 1: the inclusion `ℰ₃ᶜ ⊆ ⋃_T (⋃_{N9} B1 ∪ ⋃_{N5} B2)`
  have hsub : {D | ¬ EventE3 tr n q δ D} ⊆
      ⋃ T ∈ 𝒯, ((⋃ a ∈ N9 T, B1 T a) ∪ (⋃ a ∈ N5 T, B2 T a)) := by
    intro D hD
    by_contra hnot
    apply hD
    simp only [Set.mem_iUnion, Set.mem_union, not_exists, not_or] at hnot
    intro w hw
    set sw := Finset.univ.filter fun j => w j ≠ 0 with hsw
    have hswc : sw.card ≤ q' := le_min hw ((Finset.card_le_univ sw).trans (Fintype.card_fin _).le)
    obtain ⟨T, hswT, -, hTc⟩ :=
      Finset.exists_subsuperset_card_eq (Finset.subset_univ sw) hswc (by simpa using hq'p)
    have hT𝒯 : T ∈ 𝒯 := Finset.mem_powersetCard.2 ⟨Finset.subset_univ _, hTc⟩
    have hnot1 : ∀ a ∈ N9 T, D ∉ B1 T a := (hnot T hT𝒯).1
    have hnot2 : ∀ a ∈ N5 T, D ∉ B2 T a := (hnot T hT𝒯).2
    set Λ := uBlock tr n T with hΛdef
    have hΛ : IsWhitenedBlock tr n T.card T Λ := uBlock_whitened (hPD n T)
    -- the second-moment matrix
    have hF : ∀ b : Fin T.card → ℝ, |b ⬝ᵥ (blockSecond Λ D - 1) *ᵥ b| ≤ δ * (b ⬝ᵥ b) := by
      have hsym : (blockSecond Λ D - 1)ᵀ = blockSecond Λ D - 1 := by
        rw [Matrix.transpose_sub, Matrix.transpose_one]
        congr 1
        ext k l
        simp only [blockSecond, Matrix.transpose_apply, Matrix.of_apply]
        congr 1
        exact Finset.sum_congr rfl fun i _ => mul_comm _ _
      have hnet : ∀ a ∈ N9 T, |a ⬝ᵥ (blockSecond Λ D - 1) *ᵥ a| ≤ δ / 2 := by
        intro a ha
        have hb : ¬ (δ / 2 ≤ |(n : ℝ)⁻¹ * ∑ i, ((a ⬝ᵥ blockRow (uBlock tr n T) D i) ^ 2 - 1)|) :=
          hnot1 a ha
        rw [quad_blockSecond_sub_one, hN9unit T a ha, ← mean_sub_one (by omega)]
        exact (not_le.1 hb).le
      intro b
      have := hN9net T (blockSecond Λ D - 1) hsym (δ / 2) hnet b
      linarith
    -- the mean
    have hmean : Real.sqrt (blockMean Λ D ⬝ᵥ blockMean Λ D) ≤ δ := by
      have hnet : ∀ a ∈ N5 T, a ⬝ᵥ blockMean Λ D ≤ δ / 2 := by
        intro a ha
        have hb : ¬ (δ / 2 ≤ |(n : ℝ)⁻¹ * ∑ i, a ⬝ᵥ blockRow (uBlock tr n T) D i|) := hnot2 a ha
        unfold blockMean
        rw [dot_mean]
        exact (le_abs_self _).trans (not_le.1 hb).le
      have := hN5net T (blockMean Λ D) (δ / 2) (by linarith) hnet
      linarith
    -- the coefficient vector in block coordinates
    have hwT : ∀ j, j ∉ T → w j = 0 := by
      intro j hj
      by_contra hne
      exact hj (hswT (by simp [hsw, hne]))
    have hweq := eq_wOf_of_supp hΛ T.equivFin.symm w hwT
    set b := (Λ * corrMat tr n T) *ᵥ fun k : T => w k.1 with hb
    rw [← hweq, variance_wOf hΛ hL2 b]
    simp only [wz_wOf]
    refine ⟨?_, ?_⟩
    · have := hF b
      rwa [quad_blockSecond_sub_one] at this
    · have e : (n : ℝ)⁻¹ * ∑ i, b ⬝ᵥ evalBlock tr n T.card T Λ (D i).1 = b ⬝ᵥ blockMean Λ D := by
        unfold blockMean; rw [dot_mean]; rfl
      rw [e]
      have hcs := dot_sq_le b (blockMean Λ D)
      have h1 : |b ⬝ᵥ blockMean Λ D| ≤ Real.sqrt (b ⬝ᵥ b) * Real.sqrt (blockMean Λ D ⬝ᵥ blockMean Λ D) := by
        rw [← Real.sqrt_mul (dot_self_nonneg b)]
        exact Real.abs_le_sqrt hcs
      calc |b ⬝ᵥ blockMean Λ D| ≤ Real.sqrt (b ⬝ᵥ b) * Real.sqrt (blockMean Λ D ⬝ᵥ blockMean Λ D) := h1
        _ ≤ Real.sqrt (b ⬝ᵥ b) * δ := by gcongr
        _ = δ * Real.sqrt (b ⬝ᵥ b) := mul_comm _ _
  -- Step 2: each bad event has probability at most `2 e^{-Y}`
  set c := 2 * Real.exp (-Y) with hc
  have hc0 : 0 ≤ c := by positivity
  have hB1 : ∀ T ∈ 𝒯, ∀ a ∈ N9 T, P n (B1 T a) ≤ ENNReal.ofReal c := by
    intro T hT a ha
    obtain ⟨hXm, hX2, hXmgf⟩ := unit_dir_lemB_hyps hCP (uBlock_whitened (hPD n T))
      (by rw [(Finset.mem_powersetCard.1 hT).2]; exact hq'q) hSG hL2 (hN9unit T a ha)
    rw [hCP.law n]
    have h := hB.sq_tail (Q n) _ L hXm hL hX2 hXmgf n (δ / 2) (by linarith) (by linarith)
    refine le_trans (le_of_eq_of_le rfl h) (ENNReal.ofReal_le_ofReal ?_)
    rw [hc]
    gcongr
    all_goals linarith [hsqY]
  have hB2 : ∀ T ∈ 𝒯, ∀ a ∈ N5 T, P n (B2 T a) ≤ ENNReal.ofReal c := by
    intro T hT a ha
    obtain ⟨hXm, hX2, hXmgf⟩ := unit_dir_lemB_hyps hCP (uBlock_whitened (hPD n T))
      (by rw [(Finset.mem_powersetCard.1 hT).2]; exact hq'q) hSG hL2 (hN5unit T a ha)
    rw [hCP.law n]
    have h := hB.mean_tail (Q n) _ L hXm hL hX2 hXmgf n (δ / 2) (by linarith)
    refine le_trans (le_of_eq_of_le rfl h) (ENNReal.ofReal_le_ofReal ?_)
    rw [hc]
    gcongr
    all_goals linarith [hmeanY]
  -- Step 3: the union bound
  have hcardT : ∀ T ∈ 𝒯, T.card = q' := fun T hT => (Finset.mem_powersetCard.1 hT).2
  have hstep : ∀ T ∈ 𝒯, P n ((⋃ a ∈ N9 T, B1 T a) ∪ (⋃ a ∈ N5 T, B2 T a)) ≤
      ENNReal.ofReal (((9 : ℝ) ^ q' + 5 ^ q') * c) := by
    intro T hT
    refine (measure_union_le _ _).trans ?_
    have h9 : P n (⋃ a ∈ N9 T, B1 T a) ≤ ENNReal.ofReal ((9 : ℝ) ^ q' * c) := by
      refine (measure_biUnion_finset_le _ _).trans ?_
      refine (Finset.sum_le_sum (hB1 T hT)).trans ?_
      rw [Finset.sum_const, nsmul_eq_mul, ENNReal.ofReal_mul (by positivity : (0 : ℝ) ≤ 9 ^ q')]
      gcongr
      have h0 := hN9card T
      rw [Fintype.card_fin] at h0
      have this : (N9 T).card ≤ 9 ^ q' := h0.trans (le_of_eq (by rw [hcardT T hT]))
      rw [← ENNReal.ofReal_natCast]
      exact ENNReal.ofReal_le_ofReal (by exact_mod_cast this)
    have h5 : P n (⋃ a ∈ N5 T, B2 T a) ≤ ENNReal.ofReal ((5 : ℝ) ^ q' * c) := by
      refine (measure_biUnion_finset_le _ _).trans ?_
      refine (Finset.sum_le_sum (hB2 T hT)).trans ?_
      rw [Finset.sum_const, nsmul_eq_mul, ENNReal.ofReal_mul (by positivity : (0 : ℝ) ≤ 5 ^ q')]
      gcongr
      have h0 := hN5card T
      rw [Fintype.card_fin] at h0
      have this : (N5 T).card ≤ 5 ^ q' := h0.trans (le_of_eq (by rw [hcardT T hT]))
      rw [← ENNReal.ofReal_natCast]
      exact ENNReal.ofReal_le_ofReal (by exact_mod_cast this)
    refine (add_le_add h9 h5).trans (le_of_eq ?_)
    rw [← ENNReal.ofReal_add (by positivity) (by positivity), add_mul]
  have hunion : P n {D | ¬ EventE3 tr n q δ D} ≤
      ENNReal.ofReal ((p : ℝ) ^ q' * (((9 : ℝ) ^ q' + 5 ^ q') * c)) := by
    refine (measure_mono hsub).trans ((measure_biUnion_finset_le _ _).trans ?_)
    refine (Finset.sum_le_sum hstep).trans ?_
    rw [Finset.sum_const, nsmul_eq_mul, ENNReal.ofReal_mul (by positivity : (0 : ℝ) ≤ (p : ℝ) ^ q')]
    gcongr
    rw [h𝒯, Finset.card_powersetCard, Finset.card_univ, Fintype.card_fin, ← ENNReal.ofReal_natCast]
    exact ENNReal.ofReal_le_ofReal (by exact_mod_cast Nat.choose_le_pow p q')
  refine hunion.trans (ENNReal.ofReal_le_ofReal ?_)
  -- Step 4: arithmetic, `p^{q'} (9^{q'} + 5^{q'}) 2 e^{-Y} ≤ 4 (9p)^q e^{-Y} = 4 e^{-3} e^{-t} ≤ e^{-t}`
  have hp1 : (1 : ℝ) ≤ p := by exact_mod_cast hp
  have h95 : (9 : ℝ) ^ q' + 5 ^ q' ≤ 2 * 9 ^ q' := by
    have : (5 : ℝ) ^ q' ≤ 9 ^ q' := pow_le_pow_left₀ (by norm_num) (by norm_num) _
    linarith
  have h9p : ((9 : ℝ) * p) ^ q' ≤ (9 * p) ^ q := pow_le_pow_right₀ (by nlinarith) hq'q
  have hexp : ((9 : ℝ) * p) ^ q = Real.exp ((q : ℝ) * Real.log (9 * p)) := by
    rw [← Real.log_pow, Real.exp_log (by positivity)]
  have he3 : (4 : ℝ) ≤ Real.exp 3 := by
    have := Real.add_one_le_exp (3 : ℝ); linarith
  calc (p : ℝ) ^ q' * (((9 : ℝ) ^ q' + 5 ^ q') * c)
      ≤ (p : ℝ) ^ q' * ((2 * 9 ^ q') * c) := by gcongr
    _ = 4 * ((9 : ℝ) * p) ^ q' * Real.exp (-Y) := by rw [hc, mul_pow]; ring
    _ ≤ 4 * ((9 : ℝ) * p) ^ q * Real.exp (-Y) := by gcongr
    _ = 4 * Real.exp (-3) * Real.exp (-t) := by
        rw [hexp, hYdef]
        have e : Real.exp (-3) * Real.exp (-t) = Real.exp ((q : ℝ) * Real.log (9 * p)) *
            Real.exp (-((q : ℝ) * Real.log (9 * (p : ℝ)) + t + 3)) := by
          rw [← Real.exp_add, ← Real.exp_add]; congr 1; ring
        rw [mul_assoc 4 (Real.exp (-3)), e]; ring
    _ ≤ Real.exp (-t) := by
        have : 4 * Real.exp (-3) ≤ 1 := by
          rw [Real.exp_neg]
          rw [mul_inv_le_iff₀ (Real.exp_pos 3)]
          linarith
        nlinarith [Real.exp_pos (-t)]

end E3Prob

/-! ## §1.3 Lemma SC (a): the cumulant bound -/

section RealIneq

/-- Third-order Taylor bound: `e^x ≤ 1 + x + x²/2 + |x|³ e^{|x|}/6`. -/
lemma exp_le_taylor3 (x : ℝ) : Real.exp x ≤ 1 + x + x ^ 2 / 2 + |x| ^ 3 / 6 * Real.exp |x| := by
  rcases le_or_gt x 0 with hx | hx
  · have h := exp_neg_le_quad (u := -x) (by linarith)
    rw [neg_neg] at h
    have : 0 ≤ |x| ^ 3 / 6 * Real.exp |x| := by positivity
    nlinarith
  · rw [abs_of_pos hx]
    have hs : Summable (fun k : ℕ => x ^ k / (k.factorial : ℝ)) := Real.summable_pow_div_factorial x
    have he : Real.exp x = ∑' k : ℕ, x ^ k / (k.factorial : ℝ) := by
      rw [Real.exp_eq_exp_ℝ, NormedSpace.exp_eq_tsum_div]
    have hs3 : Summable (fun k : ℕ => x ^ (k + 3) / ((k + 3).factorial : ℝ)) :=
      (summable_nat_add_iff 3).2 hs
    have hsplit := hs.sum_add_tsum_nat_add 3
    have hsum3 : ∑ i ∈ Finset.range 3, x ^ i / (i.factorial : ℝ) = 1 + x + x ^ 2 / 2 := by
      simp [Finset.sum_range_succ, Nat.factorial]
    have hterm : ∀ k : ℕ, x ^ (k + 3) / ((k + 3).factorial : ℝ) ≤ x ^ 3 / 6 * (x ^ k / (k.factorial : ℝ)) := by
      intro k
      have hf : (6 : ℝ) * (k.factorial : ℝ) ≤ ((k + 3).factorial : ℝ) := by
        have : 6 * k.factorial ≤ (k + 3).factorial := by
          rw [show k + 3 = (k + 2) + 1 by ring, Nat.factorial_succ, show k + 2 = (k + 1) + 1 by ring,
            Nat.factorial_succ, Nat.factorial_succ]
          have h1 : 1 ≤ k + 1 := by omega
          have h2 : 2 ≤ k + 1 + 1 := by omega
          have h3 : 3 ≤ k + 1 + 1 + 1 := by omega
          calc 6 * k.factorial = 3 * (2 * (1 * k.factorial)) := by ring
            _ ≤ (k + 1 + 1 + 1) * ((k + 1 + 1) * ((k + 1) * k.factorial)) := by gcongr
        exact_mod_cast this
      have hk0 : (0 : ℝ) < k.factorial := by exact_mod_cast Nat.factorial_pos k
      have hxk : 0 ≤ x ^ (k + 3) := by positivity
      calc x ^ (k + 3) / ((k + 3).factorial : ℝ) ≤ x ^ (k + 3) / (6 * (k.factorial : ℝ)) :=
            div_le_div_of_nonneg_left hxk (by positivity) hf
        _ = x ^ 3 / 6 * (x ^ k / (k.factorial : ℝ)) := by rw [pow_add]; field_simp
    have hle : ∑' k : ℕ, x ^ (k + 3) / ((k + 3).factorial : ℝ) ≤
        ∑' k : ℕ, x ^ 3 / 6 * (x ^ k / (k.factorial : ℝ)) :=
      hs3.tsum_le_tsum hterm (hs.mul_left _)
    rw [tsum_mul_left, ← he] at hle
    linarith [hsplit, hsum3, he, hle]

/-- `y³ e^{s y} ≤ 64 e^{-3} e^{y}` for `y ≥ 0`, `s ≤ 1/4`. -/
lemma cube_exp_le {y s : ℝ} (hy : 0 ≤ y) (hs : s ≤ 1 / 4) :
    y ^ 3 * Real.exp (s * y) ≤ 64 * Real.exp (-3) * Real.exp y := by
  have h1 : y / 4 ≤ Real.exp (y / 4 - 1) := by
    have := Real.add_one_le_exp (y / 4 - 1); linarith
  have h3 : (y / 4) ^ 3 ≤ Real.exp (y / 4 - 1) ^ 3 := pow_le_pow_left₀ (by positivity) h1 3
  rw [← Real.exp_nat_mul] at h3
  have h4 : y ^ 3 ≤ 64 * Real.exp (3 * y / 4 - 3) := by
    have e : ((3 : ℕ) : ℝ) * (y / 4 - 1) = 3 * y / 4 - 3 := by push_cast; ring
    rw [e] at h3
    nlinarith
  have h5 : Real.exp (3 * y / 4 - 3) * Real.exp (s * y) ≤ Real.exp (-3) * Real.exp y := by
    rw [← Real.exp_add, ← Real.exp_add]
    apply Real.exp_le_exp.2
    nlinarith
  calc y ^ 3 * Real.exp (s * y) ≤ 64 * Real.exp (3 * y / 4 - 3) * Real.exp (s * y) :=
        mul_le_mul_of_nonneg_right h4 (Real.exp_pos _).le
    _ = 64 * (Real.exp (3 * y / 4 - 3) * Real.exp (s * y)) := by ring
    _ ≤ 64 * (Real.exp (-3) * Real.exp y) := by gcongr
    _ = 64 * Real.exp (-3) * Real.exp y := by ring

lemma exp_neg_three_le : Real.exp (-3) ≤ 1 / 16 := by
  have h := Real.exp_one_gt_d9
  have h3 : Real.exp 3 = Real.exp 1 ^ 3 := by rw [← Real.exp_nat_mul]; norm_num
  have he1 : (27 : ℝ) < 10 * Real.exp 1 := by
    have h27 : (27 / 10 : ℝ) < Real.exp 1 := lt_trans (by norm_num) h
    linarith
  have : (16 : ℝ) ≤ Real.exp 3 := by
    rw [h3]
    have hq2 : (27 : ℝ) * 27 < (10 * Real.exp 1) * (10 * Real.exp 1) :=
      mul_lt_mul'' he1 he1 (by norm_num) (by norm_num)
    have hq3 : (27 : ℝ) * 27 * 27 < (10 * Real.exp 1) * (10 * Real.exp 1) * (10 * Real.exp 1) :=
      mul_lt_mul'' hq2 he1 (by norm_num) (by norm_num)
    nlinarith [hq3]
  rw [Real.exp_neg, inv_le_comm₀ (Real.exp_pos 3) (by norm_num)]
  linarith

end RealIneq

section Integrability

variable {α : Type*} [MeasurableSpace α] {μ : Measure α}

/-- A nonnegative measurable `f` with `∫⁻ f ≤ B` is integrable with `∫ f ≤ B`. -/
lemma integrable_of_lintegral_le {f : α → ℝ} (hf : Measurable f) (h0 : ∀ x, 0 ≤ f x) {B : ℝ} (hB0 : 0 ≤ B)
    (hB : ∫⁻ x, ENNReal.ofReal (f x) ∂μ ≤ ENNReal.ofReal B) : Integrable f μ ∧ ∫ x, f x ∂μ ≤ B := by
  have hne : ∫⁻ x, ENNReal.ofReal (f x) ∂μ ≠ ⊤ := ne_top_of_le_ne_top ENNReal.ofReal_ne_top hB
  have hi := integrable_toReal_of_lintegral_ne_top hf.ennreal_ofReal.aemeasurable hne
  have e : (fun x => (ENNReal.ofReal (f x)).toReal) = f := funext fun x => ENNReal.toReal_ofReal (h0 x)
  rw [e] at hi
  refine ⟨hi, ?_⟩
  rw [integral_eq_lintegral_of_nonneg_ae (ae_of_all _ h0) hf.aestronglyMeasurable]
  exact ENNReal.toReal_le_of_le_ofReal hB0 hB

end Integrability

section SCrow

variable {α : Type*} [MeasurableSpace α] {μ : Measure α} [IsProbabilityMeasure μ]

/-- **Per-row cumulant bound** (proof of `A4:lemSC`(a)): for `ξ = u ε` with `E ξ = 0`, `E ξ² ≤ ϰ`,
`E e^{u²/(4L²)} ≤ √2`, `E e^{ε²/(4K²)} ≤ √2` and `|r| ≤ 1/(4b)`, `b = 4LK`:
`E e^{rξ} ≤ exp{ϰ r²/2 + 3 b³ |r|³}`. -/
lemma row_mgf_bound {u e : α → ℝ} (hu : Measurable u) (he : Measurable e) {L K varkappa : ℝ}
    (hL : 1 ≤ L) (hK : 1 ≤ K) (hvk : 0 ≤ varkappa)
    (hint : Integrable (fun z => u z * e z) μ) (hmean : ∫ z, u z * e z ∂μ = 0)
    (hvar : ∫⁻ z, ENNReal.ofReal (u z ^ 2 * e z ^ 2) ∂μ ≤ ENNReal.ofReal varkappa)
    (hu2 : ∫⁻ z, ENNReal.ofReal (Real.exp (u z ^ 2 / (4 * L ^ 2))) ∂μ ≤ ENNReal.ofReal (Real.sqrt 2))
    (he2 : ∫⁻ z, ENNReal.ofReal (Real.exp (e z ^ 2 / (4 * K ^ 2))) ∂μ ≤ ENNReal.ofReal (Real.sqrt 2))
    {r : ℝ} (hr : |r| ≤ 1 / (4 * bSC L K)) :
    ∫⁻ z, ENNReal.ofReal (Real.exp (r * (u z * e z))) ∂μ ≤
      ENNReal.ofReal (Real.exp (varkappa * r ^ 2 / 2 + 3 * bSC L K ^ 3 * |r| ^ 3)) := by
  set b := bSC L K with hb
  have hL0 : 0 < L := by linarith
  have hK0 : 0 < K := by linarith
  have hb0 : 0 < b := by rw [hb]; unfold bSC; positivity
  set ξ : α → ℝ := fun z => u z * e z with hξ
  have hξm : Measurable ξ := hu.mul he
  set y : α → ℝ := fun z => |ξ z| / b with hy
  have hym : Measurable y := (hξm.abs).div_const _
  have hy0 : ∀ z, 0 ≤ y z := fun z => div_nonneg (abs_nonneg _) hb0.le
  set s := |r| * b with hs
  have hs0 : 0 ≤ s := by positivity
  have hs14 : s ≤ 1 / 4 := by
    rw [hs]
    have := mul_le_mul_of_nonneg_right hr hb0.le
    have e1 : 1 / (4 * b) * b = 1 / 4 := by field_simp
    linarith
  -- (1) `e^{y} ≤ (e^{u²/(4L²)} + e^{ε²/(4K²)})/2`
  have hpt1 : ∀ z, Real.exp (y z) ≤
      (Real.exp (u z ^ 2 / (4 * L ^ 2)) + Real.exp (e z ^ 2 / (4 * K ^ 2))) / 2 := by
    intro z
    set A := u z ^ 2 / (8 * L ^ 2)
    set B := e z ^ 2 / (8 * K ^ 2)
    have hyAB : y z ≤ A + B := by
      simp only [hy, hξ, hb]
      unfold bSC
      rw [abs_mul, div_le_iff₀ (by positivity)]
      have h := sq_nonneg (K * |u z| - L * |e z|)
      have hu' : |u z| ^ 2 = u z ^ 2 := sq_abs _
      have he' : |e z| ^ 2 = e z ^ 2 := sq_abs _
      simp only [A, B]
      field_simp
      nlinarith [abs_nonneg (u z), abs_nonneg (e z)]
    have h2A : Real.exp (u z ^ 2 / (4 * L ^ 2)) = Real.exp A ^ 2 := by
      rw [← Real.exp_nat_mul]; congr 1; simp only [A]; push_cast; field_simp; ring
    have h2B : Real.exp (e z ^ 2 / (4 * K ^ 2)) = Real.exp B ^ 2 := by
      rw [← Real.exp_nat_mul]; congr 1; simp only [B]; push_cast; field_simp; ring
    rw [h2A, h2B]
    calc Real.exp (y z) ≤ Real.exp (A + B) := Real.exp_le_exp.2 hyAB
      _ = Real.exp A * Real.exp B := Real.exp_add _ _
      _ ≤ (Real.exp A ^ 2 + Real.exp B ^ 2) / 2 := by nlinarith [sq_nonneg (Real.exp A - Real.exp B)]
  -- (2) `E e^{y} ≤ √2`
  have hEy : ∫⁻ z, ENNReal.ofReal (Real.exp (y z)) ∂μ ≤ ENNReal.ofReal (Real.sqrt 2) := by
    have hmA : Measurable fun z => Real.exp (u z ^ 2 / (4 * L ^ 2)) :=
      Real.measurable_exp.comp ((hu.pow_const 2).div_const _)
    have hmB : Measurable fun z => Real.exp (e z ^ 2 / (4 * K ^ 2)) :=
      Real.measurable_exp.comp ((he.pow_const 2).div_const _)
    calc ∫⁻ z, ENNReal.ofReal (Real.exp (y z)) ∂μ
        ≤ ∫⁻ z, (ENNReal.ofReal (Real.exp (u z ^ 2 / (4 * L ^ 2))) +
            ENNReal.ofReal (Real.exp (e z ^ 2 / (4 * K ^ 2)))) * ENNReal.ofReal (1 / 2) ∂μ := by
          refine lintegral_mono fun z => ?_
          rw [← ENNReal.ofReal_add (Real.exp_pos _).le (Real.exp_pos _).le,
            ← ENNReal.ofReal_mul (by positivity)]
          refine ENNReal.ofReal_le_ofReal ?_
          have := hpt1 z
          linarith
      _ = (∫⁻ z, ENNReal.ofReal (Real.exp (u z ^ 2 / (4 * L ^ 2))) ∂μ +
            ∫⁻ z, ENNReal.ofReal (Real.exp (e z ^ 2 / (4 * K ^ 2))) ∂μ) * ENNReal.ofReal (1 / 2) := by
          have hmAB : Measurable fun z => ENNReal.ofReal (Real.exp (u z ^ 2 / (4 * L ^ 2))) +
              ENNReal.ofReal (Real.exp (e z ^ 2 / (4 * K ^ 2))) :=
            hmA.ennreal_ofReal.add hmB.ennreal_ofReal
          rw [lintegral_mul_const _ hmAB, lintegral_add_left hmA.ennreal_ofReal]
      _ ≤ (ENNReal.ofReal (Real.sqrt 2) + ENNReal.ofReal (Real.sqrt 2)) * ENNReal.ofReal (1 / 2) := by
          gcongr
      _ = ENNReal.ofReal (Real.sqrt 2) := by
          rw [← ENNReal.ofReal_add (by positivity) (by positivity), ← ENNReal.ofReal_mul (by positivity)]
          congr 1; ring
  obtain ⟨hEyi, hEyle⟩ := integrable_of_lintegral_le (μ := μ) (Real.measurable_exp.comp hym)
    (fun z => (Real.exp_pos _).le) (by positivity) hEy
  -- `E ξ² ≤ ϰ`
  have hξ2m : Measurable fun z => ξ z ^ 2 := hξm.pow_const 2
  have hvar' : ∫⁻ z, ENNReal.ofReal (ξ z ^ 2) ∂μ ≤ ENNReal.ofReal varkappa := by
    have : ∀ z, ξ z ^ 2 = u z ^ 2 * e z ^ 2 := fun z => by simp only [hξ]; ring
    simp only [this]; exact hvar
  obtain ⟨hξ2i, hξ2le⟩ := integrable_of_lintegral_le (μ := μ) hξ2m (fun z => sq_nonneg _) hvk hvar'
  -- (3) pointwise Taylor bound
  set C := 64 / 6 * Real.exp (-3) with hC
  set G : α → ℝ := fun z => 1 + r * ξ z + r ^ 2 / 2 * ξ z ^ 2 + C * s ^ 3 * Real.exp (y z) with hG
  have hpt : ∀ z, Real.exp (r * ξ z) ≤ G z := by
    intro z
    have h := exp_le_taylor3 (r * ξ z)
    have habs : |r * ξ z| = s * y z := by
      simp only [hs, hy]; rw [abs_mul]; field_simp
    rw [habs] at h
    have hcube := cube_exp_le (hy0 z) hs14
    have : (s * y z) ^ 3 / 6 * Real.exp (s * y z) ≤ C * s ^ 3 * Real.exp (y z) := by
      have e1 : (s * y z) ^ 3 / 6 * Real.exp (s * y z) = s ^ 3 / 6 * (y z ^ 3 * Real.exp (s * y z)) := by ring
      rw [e1, hC]
      have hs3 : 0 ≤ s ^ 3 / 6 := by positivity
      calc s ^ 3 / 6 * (y z ^ 3 * Real.exp (s * y z)) ≤ s ^ 3 / 6 * (64 * Real.exp (-3) * Real.exp (y z)) :=
            mul_le_mul_of_nonneg_left hcube hs3
        _ = 64 / 6 * Real.exp (-3) * s ^ 3 * Real.exp (y z) := by ring
    simp only [hG]
    nlinarith [this]
  -- (4) integrate
  have hGi : Integrable G μ := by
    simp only [hG]
    exact (((integrable_const 1).add (hint.const_mul r)).add (hξ2i.const_mul _)).add (hEyi.const_mul _)
  have hGint : ∫ z, G z ∂μ ≤ 1 + varkappa * r ^ 2 / 2 + C * s ^ 3 * Real.sqrt 2 := by
    have i4 : Integrable (fun z => r * ξ z) μ := hint.const_mul r
    have i5 : Integrable (fun z => r ^ 2 / 2 * ξ z ^ 2) μ := hξ2i.const_mul _
    have i1 : Integrable (fun z => (1 : ℝ) + r * ξ z) μ := (integrable_const 1).add i4
    have i2 : Integrable (fun z => (1 : ℝ) + r * ξ z + r ^ 2 / 2 * ξ z ^ 2) μ := i1.add i5
    have i3 : Integrable (fun z => C * s ^ 3 * Real.exp (y z)) μ := hEyi.const_mul _
    simp only [hG]
    rw [integral_add i2 i3, integral_add i1 i5, integral_add (integrable_const 1) i4,
      integral_const_mul, integral_const_mul, integral_const_mul, integral_const]
    have hm : ∫ z, ξ z ∂μ = 0 := hmean
    rw [hm]
    simp only [probReal_univ, smul_eq_mul, mul_one, mul_zero, add_zero]
    have hC0 : 0 ≤ C * s ^ 3 := by rw [hC]; positivity
    have hr2 : 0 ≤ r ^ 2 / 2 := by positivity
    have h1 : r ^ 2 / 2 * ∫ z, ξ z ^ 2 ∂μ ≤ r ^ 2 / 2 * varkappa := mul_le_mul_of_nonneg_left hξ2le hr2
    have h2 : C * s ^ 3 * ∫ z, Real.exp (y z) ∂μ ≤ C * s ^ 3 * Real.sqrt 2 :=
      mul_le_mul_of_nonneg_left hEyle hC0
    linarith
  have hfinal : 1 + varkappa * r ^ 2 / 2 + C * s ^ 3 * Real.sqrt 2 ≤
      Real.exp (varkappa * r ^ 2 / 2 + 3 * b ^ 3 * |r| ^ 3) := by
    have hsq2 : Real.sqrt 2 ≤ 3 / 2 := by
      rw [Real.sqrt_le_left (by norm_num)]; norm_num
    have hC' : C * Real.sqrt 2 ≤ 3 := by
      rw [hC]
      have := exp_neg_three_le
      have h0 : 0 ≤ Real.exp (-3) := (Real.exp_pos _).le
      nlinarith [Real.sqrt_nonneg 2]
    have hs3 : s ^ 3 = |r| ^ 3 * b ^ 3 := by rw [hs, mul_pow]
    have : C * s ^ 3 * Real.sqrt 2 ≤ 3 * b ^ 3 * |r| ^ 3 := by
      rw [hs3]
      have hrb : 0 ≤ |r| ^ 3 * b ^ 3 := by positivity
      nlinarith
    have := Real.add_one_le_exp (varkappa * r ^ 2 / 2 + 3 * b ^ 3 * |r| ^ 3)
    linarith
  calc ∫⁻ z, ENNReal.ofReal (Real.exp (r * (u z * e z))) ∂μ ≤ ∫⁻ z, ENNReal.ofReal (G z) ∂μ :=
        lintegral_mono fun z => ENNReal.ofReal_le_ofReal (hpt z)
    _ = ENNReal.ofReal (∫ z, G z ∂μ) :=
        (ofReal_integral_eq_lintegral_ofReal hGi
          (ae_of_all _ fun z => (Real.exp_pos _).le.trans (hpt z))).symm
    _ ≤ ENNReal.ofReal (Real.exp (varkappa * r ^ 2 / 2 + 3 * b ^ 3 * |r| ^ 3)) :=
        ENNReal.ofReal_le_ofReal (hGint.trans hfinal)

end SCrow

section SCa

variable {tr : TruthSeq} {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)} {P : ∀ n, Measure (Data n (tr.p n))}
  {n : ℕ}

lemma measurable_trueMean' : Measurable (tr.trueMean n) := by
  unfold TruthSeq.trueMean
  exact measurable_const.add (Finset.measurable_sum _ fun j _ => (measurable_pi_apply j).mul_const _)

lemma measurable_candRes : Measurable (candRes tr n) := by
  unfold candRes
  exact measurable_snd.sub (measurable_trueMean'.comp measurable_fst)

lemma memLp_candRes (hCP : CandidateProjection tr Q P) : MemLp (candRes tr n) 2 (Q n) := by
  haveI := hCP.Q_prob n
  have hs : MemLp (fun z : (Fin (tr.p n) → ℝ) × ℝ => ∑ j, z.1 j * tr.β n j) 2 (Q n) :=
    memLp_finsetSum Finset.univ fun j _ => (hCP.x_memLp n j).mul_const (tr.β n j)
  have ha : MemLp (fun z : (Fin (tr.p n) → ℝ) × ℝ => tr.α n + ∑ j, z.1 j * tr.β n j) 2 (Q n) :=
    (memLp_const (tr.α n)).add hs
  have h : MemLp (fun z : (Fin (tr.p n) → ℝ) × ℝ => z.2 - (tr.α n + ∑ j, z.1 j * tr.β n j)) 2 (Q n) :=
    (hCP.y_memLp n).sub ha
  exact h

lemma memLp_wz_fst (hCP : CandidateProjection tr Q P) (w : Fin (tr.p n) → ℝ) :
    MemLp (fun z : (Fin (tr.p n) → ℝ) × ℝ => tr.wz n w z.1) 2 (Q n) := by
  haveI := hCP.Q_prob n
  have h : MemLp (fun z : (Fin (tr.p n) → ℝ) × ℝ =>
      ∑ j, w j * ((z.1 j - tr.mean n j) * (tr.sd n j)⁻¹)) 2 (Q n) :=
    memLp_finsetSum _ fun j _ => (((hCP.x_memLp n j).sub (memLp_const _)).mul_const _).const_mul _
  have e : (fun z : (Fin (tr.p n) → ℝ) × ℝ => tr.wz n w z.1) =
      fun z => ∑ j, w j * ((z.1 j - tr.mean n j) * (tr.sd n j)⁻¹) := by
    funext z; unfold TruthSeq.wz TruthSeq.zeta; rfl
  rw [e]; exact h

/-- The normal equations (P0) give `E[(wᵀζ) ε] = 0`. -/
lemma integral_wz_candRes (hCP : CandidateProjection tr Q P) (w : Fin (tr.p n) → ℝ) :
    Integrable (fun z => tr.wz n w z.1 * candRes tr n z) (Q n) ∧
    ∫ z, tr.wz n w z.1 * candRes tr n z ∂(Q n) = 0 := by
  haveI := hCP.Q_prob n
  have he := memLp_candRes hCP (n := n)
  have hint : Integrable (fun z => tr.wz n w z.1 * candRes tr n z) (Q n) :=
    (memLp_wz_fst hCP w).integrable_mul he
  refine ⟨hint, ?_⟩
  have hxe : ∀ j, Integrable (fun z : (Fin (tr.p n) → ℝ) × ℝ => z.1 j * candRes tr n z) (Q n) :=
    fun j => (hCP.x_memLp n j).integrable_mul he
  have hei : Integrable (candRes tr n) (Q n) := he.integrable (by norm_num)
  set c := ∑ j, w j * tr.mean n j * (tr.sd n j)⁻¹ with hc
  have hpt : (fun z => tr.wz n w z.1 * candRes tr n z) =
      fun z => ∑ j, (w j * (tr.sd n j)⁻¹) * (z.1 j * candRes tr n z) - c * candRes tr n z := by
    funext z
    unfold TruthSeq.wz TruthSeq.zeta
    rw [hc, Finset.sum_mul, Finset.sum_mul, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [div_eq_mul_inv]; ring
  rw [hpt, integral_sub (integrable_finset_sum _ fun j _ => (hxe j).const_mul _) (hei.const_mul _),
    integral_finset_sum _ fun j _ => (hxe j).const_mul _, integral_const_mul]
  simp_rw [integral_const_mul]
  rw [hCP.res_mean_zero n]
  simp [hCP.res_orth n]

/-- **Lemma SC (a)** (`A4:lemSC`, cumulant bound): for the reduced unit-variance problem (`σ = 1`), A4 and (R2)
at `n` on the window `q`, (R1), a whitened block `v` of dimension `d` in a set of at most `q` candidates, and
`‖θ‖ ≤ √n/(4b)`, `b = 4LK`: `log E exp(θᵀW) ≤ ϰ‖θ‖²/2 + 3 b³ ‖θ‖³/√n`. -/
theorem lemSC_cumulant (hB : LemBHyp) (hCP : CandidateProjection tr Q P) (hσ : tr.σ n = 1)
    {L K varkappa : ℝ} {q d : ℕ} (hL : 1 ≤ L) (hK : 1 ≤ K) (hvk : 0 ≤ varkappa) (hn : 1 ≤ n)
    (hSG : SubGaussianWin tr L q n) (hR2 : ScoreVarWin tr Q varkappa q n) (hR1 : SubGaussianResidual tr Q K)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n))
    {Dset : Finset (Fin (tr.p n))} {Λ : Matrix (Fin d) Dset ℝ} (hΛ : IsWhitenedBlock tr n d Dset Λ)
    (hDq : Dset.card ≤ q) (θ : Fin d → ℝ) (hθ : Real.sqrt (θ ⬝ᵥ θ) ≤ Real.sqrt n / (4 * bSC L K)) :
    ∫⁻ D, ENNReal.ofReal (Real.exp (θ ⬝ᵥ scoreSum tr n d Dset Λ D)) ∂(P n) ≤
      ENNReal.ofReal (Real.exp (varkappa / 2 * (θ ⬝ᵥ θ) +
        3 * bSC L K ^ 3 * Real.sqrt (θ ⬝ᵥ θ) ^ 3 / Real.sqrt n)) := by
  haveI := hCP.Q_prob n
  set ρ := Real.sqrt (θ ⬝ᵥ θ) with hρ
  have hρ0 : 0 ≤ ρ := Real.sqrt_nonneg _
  have hρ2 : ρ ^ 2 = θ ⬝ᵥ θ := Real.sq_sqrt (dot_self_nonneg θ)
  set t := Real.sqrt (n : ℝ) with ht
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have ht0 : 0 < t := Real.sqrt_pos.2 hn0
  have htn : t ^ 2 = n := Real.sq_sqrt hn0.le
  have hb0 : 0 < bSC L K := by unfold bSC; nlinarith
  -- the score sum as an i.i.d. sum
  have hW : ∀ D : Data n (tr.p n), θ ⬝ᵥ scoreSum tr n d Dset Λ D =
      ∑ i, t⁻¹ * (θ ⬝ᵥ evalBlock tr n d Dset Λ (D i).1) * candRes tr n (D i) := by
    intro D
    simp only [scoreSum, dotProduct, Finset.mul_sum, Finset.sum_mul]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun k _ => by ring
  rcases hρ0.eq_or_lt with hρz | hρpos
  · -- `θ = 0`
    have hθ0 : θ = 0 := by
      have : θ ⬝ᵥ θ = 0 := by rw [← hρ2, ← hρz]; ring
      exact dotProduct_self_eq_zero.1 this
    have hL1 : ∫⁻ D, ENNReal.ofReal (Real.exp (θ ⬝ᵥ scoreSum tr n d Dset Λ D)) ∂(P n) = 1 := by
      rw [hθ0]
      simp only [zero_dotProduct, Real.exp_zero, ENNReal.ofReal_one, lintegral_const, one_mul]
      rw [hCP.law n]
      simp
    rw [hL1, ← ENNReal.ofReal_one]
    apply ENNReal.ofReal_le_ofReal
    apply Real.one_le_exp
    have h1 : 0 ≤ varkappa / 2 * (θ ⬝ᵥ θ) := mul_nonneg (by linarith) (dot_self_nonneg θ)
    have h2 : 0 ≤ 3 * bSC L K ^ 3 * ρ ^ 3 / t :=
      div_nonneg (mul_nonneg (mul_nonneg (by norm_num) (pow_nonneg hb0.le 3)) (pow_nonneg hρ0 3)) ht0.le
    linarith
  -- `θ = ρ a` with a unit `a`
  set a : Fin d → ℝ := ρ⁻¹ • θ with ha
  have hθa : θ = ρ • a := by rw [ha, smul_smul, mul_inv_cancel₀ hρpos.ne', one_smul]
  have haa : a ⬝ᵥ a = 1 := by
    rw [ha, smul_dotProduct, dotProduct_smul, ← hρ2, smul_eq_mul, smul_eq_mul]
    field_simp
  set r := ρ / t with hr
  have hr0 : 0 ≤ r := div_nonneg hρ0 ht0.le
  have hrb : |r| ≤ 1 / (4 * bSC L K) := by
    rw [abs_of_nonneg hr0, hr, div_le_iff₀ ht0]
    calc ρ ≤ t / (4 * bSC L K) := hθ
      _ = 1 / (4 * bSC L K) * t := by ring
  set u : (Fin (tr.p n) → ℝ) × ℝ → ℝ := fun z => a ⬝ᵥ evalBlock tr n d Dset Λ z.1 with hu
  set f : (Fin (tr.p n) → ℝ) × ℝ → ℝ := fun z => r * (u z * candRes tr n z) with hf
  have hW' : ∀ D : Data n (tr.p n), θ ⬝ᵥ scoreSum tr n d Dset Λ D = 1 * ∑ i, f (D i) := by
    intro D
    rw [hW, one_mul]
    refine Finset.sum_congr rfl fun i _ => ?_
    simp only [hf, hu, hr]
    rw [hθa, smul_dotProduct, smul_eq_mul]
    field_simp
  obtain ⟨hum, hu2int, hu_mgf⟩ := unit_dir_lemB_hyps hCP hΛ hDq hSG hL2 haa
  have hfm : Measurable f := measurable_const.mul (hum.mul measurable_candRes)
  -- per-row bound
  have hwz : ∀ z : (Fin (tr.p n) → ℝ) × ℝ, u z = tr.wz n (wOf tr n Λ a) z.1 := fun z => by
    simp only [hu]; rw [wz_wOf]
  have hV : variance (tr.wz n (wOf tr n Λ a)) (tr.Px n) = 1 := by rw [variance_wOf hΛ hL2, haa]
  obtain ⟨hint, hmean⟩ := integral_wz_candRes hCP (wOf tr n Λ a)
  have hint' : Integrable (fun z => u z * candRes tr n z) (Q n) := by
    simp_rw [hwz]; exact hint
  have hmean' : ∫ z, u z * candRes tr n z ∂(Q n) = 0 := by simp_rw [hwz]; exact hmean
  have hvar : ∫⁻ z, ENNReal.ofReal (u z ^ 2 * candRes tr n z ^ 2) ∂(Q n) ≤ ENNReal.ofReal varkappa := by
    have h := hR2 (wOf tr n Λ a) ((card_wOf_le Λ a).trans hDq)
    rw [hV, hσ] at h
    simp_rw [hwz]
    simpa using h
  have hu2 := hB.sq_mgf (Q n) u L hum hL hu2int hu_mgf
  have hstd : stdRes tr n = candRes tr n := by
    funext z; unfold stdRes; rw [hσ, div_one]
  have he2 := hB.sq_mgf (Q n) (candRes tr n) K measurable_candRes hK
    (by rw [hCP.res_var_eq n, hσ]; norm_num)
    (fun s => by have := hR1.mgf_le n s; rwa [hstd] at this)
  have hrow := row_mgf_bound (μ := Q n) hum measurable_candRes hL hK hvk hint' hmean' hvar hu2 he2 hrb
  -- the product
  have hprod : ∫⁻ D, ENNReal.ofReal (Real.exp (θ ⬝ᵥ scoreSum tr n d Dset Λ D)) ∂(P n) =
      (∫⁻ z, ENNReal.ofReal (Real.exp (1 * f z)) ∂(Q n)) ^ n := by
    simp_rw [hW']
    rw [hCP.law n]
    exact pi_lintegral_exp_sum hfm n 1
  rw [hprod]
  have hrow' : ∫⁻ z, ENNReal.ofReal (Real.exp (1 * f z)) ∂(Q n) ≤
      ENNReal.ofReal (Real.exp (varkappa * r ^ 2 / 2 + 3 * bSC L K ^ 3 * |r| ^ 3)) := by
    simp only [one_mul, hf]; exact hrow
  calc (∫⁻ z, ENNReal.ofReal (Real.exp (1 * f z)) ∂(Q n)) ^ n
      ≤ (ENNReal.ofReal (Real.exp (varkappa * r ^ 2 / 2 + 3 * bSC L K ^ 3 * |r| ^ 3))) ^ n := by gcongr
    _ = ENNReal.ofReal (Real.exp ((n : ℝ) * (varkappa * r ^ 2 / 2 + 3 * bSC L K ^ 3 * |r| ^ 3))) := by
        rw [← ENNReal.ofReal_pow (Real.exp_pos _).le, ← Real.exp_nat_mul]
    _ = _ := by
        congr 2
        rw [abs_of_nonneg hr0, hr, ← hρ2, ← htn]
        field_simp

end SCa

/-! ## §1.3 Lemma SC (c): the truncated exponential moment -/

section Gauss

variable {d : ℕ}

/-- `E exp(aᵀ g) = exp(‖a‖²/2)` for `g ~ N(0, I_d)`. -/
lemma gauss_lintegral_exp_dot (a : Fin d → ℝ) :
    ∫⁻ g, ENNReal.ofReal (Real.exp (a ⬝ᵥ g)) ∂(stdGaussPi d) = ENNReal.ofReal (Real.exp ((a ⬝ᵥ a) / 2)) := by
  have hm : Measurable fun g : Fin d → ℝ => a ⬝ᵥ g := by fun_prop
  have h := lintegral_map (μ := stdGaussPi d) (f := fun x : ℝ => ENNReal.ofReal (Real.exp x))
    (by fun_prop) hm
  rw [stdGaussPi_map_dotProduct] at h
  rw [← h]
  have hint : Integrable (fun x : ℝ => Real.exp (1 * x))
      (gaussianReal 0 (NNReal.mk (a ⬝ᵥ a) (dotProduct_self_nonneg' a))) :=
    integrable_exp_mul_gaussianReal 1
  simp only [one_mul] at hint
  rw [← ofReal_integral_eq_lintegral_ofReal hint (ae_of_all _ fun x => (Real.exp_pos _).le)]
  congr 1
  have := congrFun (mgf_id_gaussianReal (μ := 0) (v := NNReal.mk (a ⬝ᵥ a) (dotProduct_self_nonneg' a))) 1
  simp only [mgf, id, one_mul] at this
  rw [this]
  simp

/-- `E exp(c ‖g‖²/2) = (1 - c)^{-d/2}` for `c < 1`, `g ~ N(0, I_d)`. -/
lemma gauss_sq_mgf {c : ℝ} (hc : c < 1) :
    ∫⁻ g, ENNReal.ofReal (Real.exp (c * (g ⬝ᵥ g) / 2)) ∂(stdGaussPi d) =
      ENNReal.ofReal ((1 - c) ^ (-(d : ℝ) / 2)) := by
  have e : ∀ g : Fin d → ℝ, c * (g ⬝ᵥ g) / 2 = ∑ i, (fun _ : Fin d => c) i * g i ^ 2 / 2 := by
    intro g
    simp only [dotProduct, Finset.mul_sum, Finset.sum_div, sq]
  simp_rw [e]
  rw [lintegral_exp_diag (N := d) (d := fun _ => c) (fun _ => hc)]
  congr 1
  rw [Finset.prod_const, Finset.card_univ, Fintype.card_fin, ← Real.rpow_natCast,
    ← Real.rpow_mul (by linarith)]
  congr 1
  ring

end Gauss

/-- `ϰ(R₀) := ϰ + 24 b³ R₀/√n` (`A4:lemSC`). -/
def vkR (varkappa b R0 : ℝ) (n : ℕ) : ℝ := varkappa + 24 * b ^ 3 * R0 / Real.sqrt n

section SCc

variable {tr : TruthSeq} {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)} {P : ∀ n, Measure (Data n (tr.p n))}
  {n : ℕ}

lemma measurable_scoreSum {d : ℕ} {Dset : Finset (Fin (tr.p n))} (Λ : Matrix (Fin d) Dset ℝ) :
    Measurable (scoreSum tr n d Dset Λ) := by
  rw [measurable_pi_iff]
  intro k
  unfold scoreSum
  refine measurable_const.mul (Finset.measurable_sum _ fun i _ => ?_)
  have h1 : Measurable fun D : Data n (tr.p n) => evalBlock tr n d Dset Λ (D i).1 k := by
    unfold evalBlock
    simp only [Matrix.mulVec, dotProduct]
    exact Finset.measurable_sum _ fun j _ => measurable_const.mul
      ((measurable_zeta j.1).comp ((measurable_pi_apply i).fst))
  exact h1.mul (measurable_candRes.comp (measurable_pi_apply i))

lemma abs_dot_le {d : ℕ} (a b : Fin d → ℝ) : |a ⬝ᵥ b| ≤ Real.sqrt (a ⬝ᵥ a) * Real.sqrt (b ⬝ᵥ b) := by
  rw [← Real.sqrt_mul (dot_self_nonneg a)]
  exact Real.abs_le_sqrt (dot_sq_le a b)

/-- **Lemma SC (c)** (`A4:lemSC`, truncated exponential moment): for `R₀² ≥ 4d`, `0 ≤ R₀ ≤ √n/(16b)`,
`0 < λ ≤ 1` and `λ ϰ(R₀) < 1`: `E[e^{λ‖W‖²/2} 1{‖W‖ ≤ R₀}] ≤ {1 - λϰ(R₀)}^{-d/2} + e^{-2R₀²}`. -/
theorem lemSC_trunc_mgf (hB : LemBHyp) (hCP : CandidateProjection tr Q P) (hσ : tr.σ n = 1)
    {L K varkappa : ℝ} {q d : ℕ} (hL : 1 ≤ L) (hK : 1 ≤ K) (hvk : 0 ≤ varkappa) (hn : 1 ≤ n)
    (hSG : SubGaussianWin tr L q n) (hR2 : ScoreVarWin tr Q varkappa q n) (hR1 : SubGaussianResidual tr Q K)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n))
    {Dset : Finset (Fin (tr.p n))} {Λ : Matrix (Fin d) Dset ℝ} (hΛ : IsWhitenedBlock tr n d Dset Λ)
    (hDq : Dset.card ≤ q) {R0 lam : ℝ} (hR00 : 0 ≤ R0) (hR0d : 4 * (d : ℝ) ≤ R0 ^ 2)
    (hR0n : R0 ≤ Real.sqrt n / (16 * bSC L K)) (hlam0 : 0 < lam) (hlam1 : lam ≤ 1)
    (hlamk : lam * vkR varkappa (bSC L K) R0 n < 1) :
    ∫⁻ D, (if scoreSum tr n d Dset Λ D ⬝ᵥ scoreSum tr n d Dset Λ D ≤ R0 ^ 2 then
        ENNReal.ofReal (Real.exp (lam * (scoreSum tr n d Dset Λ D ⬝ᵥ scoreSum tr n d Dset Λ D) / 2))
        else 0) ∂(P n) ≤
      ENNReal.ofReal ((1 - lam * vkR varkappa (bSC L K) R0 n) ^ (-(d : ℝ) / 2) + Real.exp (-2 * R0 ^ 2)) := by
  haveI := hCP.Q_prob n
  haveI : IsProbabilityMeasure (P n) := by rw [hCP.law n]; infer_instance
  set W := scoreSum tr n d Dset Λ with hWdef
  have hWm : Measurable W := measurable_scoreSum Λ
  set b := bSC L K with hb
  have hb0 : 0 < b := by rw [hb]; unfold bSC; nlinarith
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have ht0 : 0 < Real.sqrt (n : ℝ) := Real.sqrt_pos.2 hn0
  set c := lam * vkR varkappa b R0 n with hc
  set γ := stdGaussPi d with hγ
  set sl := Real.sqrt lam with hsl
  have hsl0 : 0 ≤ sl := Real.sqrt_nonneg _
  have hsl2 : sl ^ 2 = lam := Real.sq_sqrt hlam0.le
  have hsl1 : sl ≤ 1 := by rw [hsl]; exact Real.sqrt_le_one.2 hlam1
  -- the kernel `F(D, g)`
  set S : Set (Data n (tr.p n)) := {D | W D ⬝ᵥ W D ≤ R0 ^ 2} with hS
  have hSm : MeasurableSet S := by
    have : Measurable fun D => W D ⬝ᵥ W D := by
      simp only [dotProduct]
      exact Finset.measurable_sum _ fun k _ =>
        ((measurable_pi_apply k).comp hWm).mul ((measurable_pi_apply k).comp hWm)
    exact measurableSet_le this measurable_const
  let F : Data n (tr.p n) → (Fin d → ℝ) → ℝ≥0∞ := fun D g =>
    S.indicator (fun D => ENNReal.ofReal (Real.exp ((sl • W D) ⬝ᵥ g))) D
  have hFm : Measurable (Function.uncurry F) := by
    refine Measurable.indicator ?_ (hSm.preimage measurable_fst)
    refine ENNReal.measurable_ofReal.comp (Real.measurable_exp.comp ?_)
    simp only [dotProduct, Pi.smul_apply, smul_eq_mul]
    exact Finset.measurable_sum _ fun k _ =>
      (measurable_const.mul ((measurable_pi_apply k).comp (hWm.comp measurable_fst))).mul
        ((measurable_pi_apply k).comp measurable_snd)
  -- Step 1: the integrand is `∫⁻ g, F(D, g)`
  have hstep1 : ∀ D, (if W D ⬝ᵥ W D ≤ R0 ^ 2 then
      ENNReal.ofReal (Real.exp (lam * (W D ⬝ᵥ W D) / 2)) else 0) = ∫⁻ g, F D g ∂γ := by
    intro D
    by_cases hD : W D ⬝ᵥ W D ≤ R0 ^ 2
    · rw [if_pos hD]
      have hF : ∀ g, F D g = ENNReal.ofReal (Real.exp ((sl • W D) ⬝ᵥ g)) := fun g => by
        simp only [F, Set.indicator_of_mem (show D ∈ S from hD)]
      simp_rw [hF]
      rw [gauss_lintegral_exp_dot]
      congr 2
      rw [smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul, ← mul_assoc, ← sq, hsl2]
    · rw [if_neg hD]
      have hF : ∀ g, F D g = 0 := fun g => by
        simp only [F, Set.indicator_of_notMem (show D ∉ S from hD)]
      simp [hF]
  simp_rw [hstep1]
  rw [lintegral_lintegral_swap hFm.aemeasurable]
  -- Step 2: bound `∫⁻ D, F(D, g)` for each `g`
  set R1 := 4 * R0 with hR1def
  let H : (Fin d → ℝ) → ℝ≥0∞ := fun g =>
    ENNReal.ofReal (Real.exp (c * (g ⬝ᵥ g) / 2)) +
      ENNReal.ofReal (Real.exp ((7 / 8) * (g ⬝ᵥ g) / 2 - 3 * R0 ^ 2))
  have hstep2 : ∀ g, ∫⁻ D, F D g ∂(P n) ≤ H g := by
    intro g
    set ng := Real.sqrt (g ⬝ᵥ g) with hng
    have hng0 : 0 ≤ ng := Real.sqrt_nonneg _
    have hng2 : ng ^ 2 = g ⬝ᵥ g := Real.sq_sqrt (dot_self_nonneg g)
    by_cases hg : ng ≤ R1
    · -- inner region: drop the indicator and use (a)
      refine le_trans ?_ le_self_add
      have hdrop : ∀ D, F D g ≤ ENNReal.ofReal (Real.exp ((sl • g) ⬝ᵥ W D)) := by
        intro D
        simp only [F]
        refine (Set.indicator_le_self _ _ D).trans (le_of_eq ?_)
        congr 2
        rw [smul_dotProduct, smul_dotProduct, dotProduct_comm]
      refine (lintegral_mono hdrop).trans ?_
      have hθ : Real.sqrt ((sl • g) ⬝ᵥ (sl • g)) ≤ Real.sqrt n / (4 * b) := by
        have e : (sl • g) ⬝ᵥ (sl • g) = lam * (g ⬝ᵥ g) := by
          rw [smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul, ← mul_assoc, ← sq, hsl2]
        rw [e, Real.sqrt_mul hlam0.le, ← hng]
        calc Real.sqrt lam * ng ≤ 1 * R1 := mul_le_mul hsl1 hg hng0 zero_le_one
          _ = 4 * R0 := by ring
          _ ≤ 4 * (Real.sqrt n / (16 * b)) := by gcongr
          _ = Real.sqrt n / (4 * b) := by field_simp; ring
      have ha := lemSC_cumulant hB hCP hσ hL hK hvk hn hSG hR2 hR1 hL2 hΛ hDq (sl • g) hθ
      refine ha.trans (ENNReal.ofReal_le_ofReal (Real.exp_le_exp.2 ?_))
      have e : (sl • g) ⬝ᵥ (sl • g) = lam * (g ⬝ᵥ g) := by
        rw [smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul, ← mul_assoc, ← sq, hsl2]
      rw [e, Real.sqrt_mul hlam0.le, ← hng]
      -- `3 b³ (√λ ‖g‖)³/√n ≤ 12 b³ R₀ λ ‖g‖²/√n`
      have hcube : (Real.sqrt lam * ng) ^ 3 ≤ lam * ng ^ 2 * (4 * R0) := by
        have h1 : (Real.sqrt lam * ng) ^ 3 = Real.sqrt lam * lam * ng ^ 2 * ng := by
          rw [← hsl, ← hsl2]; ring
        rw [h1]
        have h2 : Real.sqrt lam * lam * ng ^ 2 * ng ≤ 1 * lam * ng ^ 2 * ng := by
          have : 0 ≤ lam * ng ^ 2 * ng := by positivity
          nlinarith
        have h3 : 1 * lam * ng ^ 2 * ng ≤ lam * ng ^ 2 * (4 * R0) := by
          have : 0 ≤ lam * ng ^ 2 := by positivity
          have : ng ≤ 4 * R0 := hg
          nlinarith
        linarith
      rw [hc, vkR, ← hng2]
      have hb3 : 0 ≤ 3 * b ^ 3 / Real.sqrt n := by positivity
      have := mul_le_mul_of_nonneg_left hcube hb3
      have e2 : 3 * b ^ 3 * (Real.sqrt lam * ng) ^ 3 / Real.sqrt n =
          3 * b ^ 3 / Real.sqrt n * (Real.sqrt lam * ng) ^ 3 := by ring
      rw [e2]
      have e3 : lam * (varkappa + 24 * b ^ 3 * R0 / Real.sqrt n) * ng ^ 2 / 2 =
          varkappa / 2 * (lam * ng ^ 2) + 3 * b ^ 3 / Real.sqrt n * (lam * ng ^ 2 * (4 * R0)) := by
        field_simp; ring
      rw [e3]
      linarith
    · -- outer region: `F ≤ e^{‖g‖R₀} ≤ e^{‖g‖²/4}`
      push_neg at hg
      refine le_trans ?_ le_add_self
      have hbd : ∀ D, F D g ≤ ENNReal.ofReal (Real.exp ((7 / 8) * (g ⬝ᵥ g) / 2 - 3 * R0 ^ 2)) := by
        intro D
        simp only [F]
        by_cases hD : D ∈ S
        · rw [Set.indicator_of_mem hD]
          refine ENNReal.ofReal_le_ofReal (Real.exp_le_exp.2 ?_)
          have hWD : Real.sqrt (W D ⬝ᵥ W D) ≤ R0 := by
            rw [Real.sqrt_le_left hR00]; exact hD
          have h1 : (sl • W D) ⬝ᵥ g ≤ R0 * ng := by
            rw [smul_dotProduct, smul_eq_mul]
            have := abs_dot_le (W D) g
            have h2 : W D ⬝ᵥ g ≤ Real.sqrt (W D ⬝ᵥ W D) * ng := (le_abs_self _).trans this
            have h3 : Real.sqrt (W D ⬝ᵥ W D) * ng ≤ R0 * ng := mul_le_mul_of_nonneg_right hWD hng0
            have h4 : 0 ≤ Real.sqrt (W D ⬝ᵥ W D) * ng := by positivity
            have h5 : sl * (W D ⬝ᵥ g) ≤ sl * (R0 * ng) := mul_le_mul_of_nonneg_left (h2.trans h3) hsl0
            have h6 : sl * (R0 * ng) ≤ 1 * (R0 * ng) := mul_le_mul_of_nonneg_right hsl1 (by positivity)
            linarith
          -- `R₀‖g‖ ≤ ‖g‖²/4 ≤ (7/16)‖g‖² - 3R₀²`, as `‖g‖ > 4R₀`
          rw [← hng2]
          nlinarith
        · rw [Set.indicator_of_notMem hD]; exact zero_le
      refine (lintegral_mono hbd).trans (le_of_eq ?_)
      rw [lintegral_const, measure_univ, mul_one]
  refine (lintegral_mono hstep2).trans ?_
  -- Step 3: integrate `H` over `g`
  have hm1 : Measurable fun g : Fin d → ℝ => ENNReal.ofReal (Real.exp (c * (g ⬝ᵥ g) / 2)) := by fun_prop
  simp only [H]
  rw [lintegral_add_left hm1]
  have hc1 : c < 1 := hlamk
  rw [gauss_sq_mgf hc1]
  have e2 : ∀ g : Fin d → ℝ, Real.exp ((7 / 8) * (g ⬝ᵥ g) / 2 - 3 * R0 ^ 2) =
      Real.exp (-3 * R0 ^ 2) * Real.exp ((7 / 8) * (g ⬝ᵥ g) / 2) := by
    intro g; rw [← Real.exp_add]; congr 1; ring
  simp_rw [e2, ENNReal.ofReal_mul (Real.exp_pos _).le]
  rw [lintegral_const_mul _ (by fun_prop), gauss_sq_mgf (by norm_num : (7 / 8 : ℝ) < 1),
    ← ENNReal.ofReal_mul (Real.exp_pos _).le,
    ← ENNReal.ofReal_add (Real.rpow_nonneg (by linarith) _) (by positivity)]
  refine ENNReal.ofReal_le_ofReal (add_le_add le_rfl ?_)
  -- `e^{-3R₀²} 8^{d/2} ≤ e^{-2R₀²}`
  rw [show (1 : ℝ) - 7 / 8 = 1 / 8 by norm_num, Real.rpow_def_of_pos (by norm_num), ← Real.exp_add]
  apply Real.exp_le_exp.2
  have hlog : Real.log (1 / 8) = -(3 * Real.log 2) := by
    have h8 : (1 / 8 : ℝ) = ((2 : ℝ) ^ 3)⁻¹ := by norm_num
    have h3 : Real.log ((2 : ℝ) ^ 3) = 3 * Real.log 2 := by exact_mod_cast Real.log_pow (2 : ℝ) 3
    rw [h8, Real.log_inv, h3]
  rw [hlog]
  have hlog2 : Real.log 2 < 1 := by
    have := Real.log_two_lt_d9; linarith
  have hd0 : (0 : ℝ) ≤ d := Nat.cast_nonneg d
  nlinarith [mul_le_mul_of_nonneg_left hlog2.le hd0]

set_option maxHeartbeats 800000 in
/-- Lemma SC(c) at the critical power `1/ϰ`, by comparison with a subcritical truncated moment. -/
theorem lemSC_crit_mgf (hB : LemBHyp) (hCP : CandidateProjection tr Q P) (hσ : tr.σ n = 1)
    {L K varkappa : ℝ} {q d : ℕ} (hL : 1 ≤ L) (hK : 1 ≤ K) (hvk : 1 ≤ varkappa) (hn : 1 ≤ n)
    (hSG : SubGaussianWin tr L q n) (hR2 : ScoreVarWin tr Q varkappa q n) (hR1 : SubGaussianResidual tr Q K)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n))
    {Dset : Finset (Fin (tr.p n))} {Λ : Matrix (Fin d) Dset ℝ} (hΛ : IsWhitenedBlock tr n d Dset Λ)
    (hDq : Dset.card ≤ q) (hd : 1 ≤ d)
    {R : ℝ} (hR0 : 0 ≤ R) (hRd : 4 * (d : ℝ) ≤ R ^ 2) (hRn : 16 * bSC L K * R ≤ Real.sqrt n) :
    ∫⁻ D, (if scoreSum tr n d Dset Λ D ⬝ᵥ scoreSum tr n d Dset Λ D ≤ R ^ 2 then
        ENNReal.ofReal (Real.exp ((scoreSum tr n d Dset Λ D ⬝ᵥ scoreSum tr n d Dset Λ D) / (2 * varkappa)))
        else 0) ∂(P n) ≤
      ENNReal.ofReal (2 * Real.exp (24 * bSC L K ^ 3 * R ^ 3 / Real.sqrt n) *
        (4 * Real.exp 1 * R ^ 2 / (d : ℝ)) ^ ((d : ℝ) / 2)) := by
  let b := bSC L K
  let v := vkR varkappa b R n
  let lam := (1 - (d : ℝ) / R ^ 2) / v
  have hb : 0 < b := mul_pos (mul_pos (by norm_num : (0 : ℝ) < 4) (by linarith : 0 < L)) (by linarith : 0 < K)
  have hvk0 : 0 ≤ varkappa := by linarith
  have hk : 0 < varkappa := by linarith
  have hd0 : (0 : ℝ) < d := by exact_mod_cast (by omega : 0 < d)
  have hR2pos : 0 < R ^ 2 := by linarith
  have hRne : R ≠ 0 := by rintro rfl; norm_num at hR2pos
  have hkv : varkappa ≤ v := le_add_of_nonneg_right (by positivity : 0 ≤ 24 * b ^ 3 * R / Real.sqrt n)
  have hv1 : 1 ≤ v := hvk.trans hkv
  have hv : 0 < v := by linarith
  have hratio : 0 < (d : ℝ) / R ^ 2 := div_pos hd0 hR2pos
  have hratio1 : (d : ℝ) / R ^ 2 < 1 := (div_lt_one hR2pos).2 (by linarith)
  have hlam : 0 < lam := div_pos (sub_pos.2 hratio1) hv
  have hlam1 : lam ≤ 1 := (div_le_one hv).2 (by linarith)
  have hlamv : lam * v = 1 - (d : ℝ) / R ^ 2 := div_mul_cancel₀ _ hv.ne'
  have hsub : lam * v < 1 := by linarith
  have hgap : 0 ≤ 1 / varkappa - lam := by
    apply sub_nonneg.2
    exact (le_div_iff₀ hk).2 ((mul_le_mul_of_nonneg_left hkv hlam.le).trans hsub.le)
  have hcut : R ≤ Real.sqrt n / (16 * b) := (le_div_iff₀ (by positivity)).2 (by rw [mul_comm R]; exact hRn)
  have hmgf := lemSC_trunc_mgf hB hCP hσ hL hK hvk0 hn hSG hR2 hR1 hL2 hΛ hDq hR0 hRd hcut hlam hlam1 hsub
  let Z := fun D => scoreSum tr n d Dset Λ D ⬝ᵥ scoreSum tr n d Dset Λ D
  let F := fun D => if Z D ≤ R ^ 2 then ENNReal.ofReal (Real.exp (lam * Z D / 2)) else 0
  let c := (1 / varkappa - lam) * R ^ 2 / 2
  have htilt : ∀ D, (if Z D ≤ R ^ 2 then ENNReal.ofReal (Real.exp (Z D / (2 * varkappa))) else 0) ≤
      ENNReal.ofReal (Real.exp c) * F D := by
    intro D
    by_cases hD : Z D ≤ R ^ 2
    · simp only [F, if_pos hD]
      rw [← ENNReal.ofReal_mul (Real.exp_pos _).le, ← Real.exp_add]
      apply ENNReal.ofReal_le_ofReal
      apply Real.exp_le_exp.2
      calc Z D / (2 * varkappa) = (1 / varkappa - lam) * Z D / 2 + lam * Z D / 2 := by
             field_simp [hk.ne'] <;> ring
        _ ≤ c + lam * Z D / 2 := by
             dsimp [c]
             linarith only [mul_le_mul_of_nonneg_left hD hgap]
    · simp [F, hD]
  let E := 24 * b ^ 3 * R ^ 3 / Real.sqrt n
  have hE : 0 ≤ E := by dsimp [E]; positivity
  have hdiff : (v - varkappa) * R ^ 2 = E := by dsimp [v, vkR, E]; ring
  have hc : c ≤ E + (d : ℝ) / 2 := by
    have heq : (1 / varkappa - lam) * R ^ 2 = E / (varkappa * v) + d / v := by
      rw [← hdiff]
      dsimp only [lam]
      field_simp [hk.ne', hv.ne', hRne] <;> ring
    have hprod : 1 ≤ varkappa * v := hvk.trans (by simpa only [mul_one] using mul_le_mul_of_nonneg_left hv1 hk.le)
    dsimp only [c]
    rw [heq]
    linarith only [div_le_self hE hprod, div_le_self hd0.le hv1, hE]
  let A := R ^ 2 / (d : ℝ)
  let u := (d : ℝ) / 2
  have hA : 1 ≤ A := (le_div_iff₀ hd0).2 (by linarith)
  have hA0 : 0 ≤ A := by linarith
  have hu : 0 ≤ u := by dsimp [u]; positivity
  have hpow : (1 - lam * v) ^ (-(d : ℝ) / 2) = A ^ u := by
    rw [hlamv, show 1 - (1 - (d : ℝ) / R ^ 2) = (d : ℝ) / R ^ 2 by ring,
      show -(d : ℝ) / 2 = -u by dsimp [u]; ring, Real.rpow_neg hratio.le, ← Real.inv_rpow hratio.le,
      inv_div]
  have hsum : (1 - lam * v) ^ (-(d : ℝ) / 2) + Real.exp (-2 * R ^ 2) ≤ 2 * A ^ u := by
    rw [hpow]
    have htail : Real.exp (-2 * R ^ 2) ≤ 1 := Real.exp_le_one_iff.2 (by nlinarith only [hR2pos])
    linarith only [htail, Real.one_le_rpow hA hu]
  have hbase : Real.exp 1 * A ≤ 4 * Real.exp 1 * R ^ 2 / (d : ℝ) := by
    change Real.exp 1 * (R ^ 2 / (d : ℝ)) ≤ _
    rw [← mul_div_assoc]
    exact div_le_div_of_nonneg_right (by nlinarith only [mul_nonneg (Real.exp_pos 1).le (sq_nonneg R)]) hd0.le
  refine (lintegral_mono (μ := P n) htilt).trans ?_
  rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  refine (mul_le_mul' le_rfl hmgf).trans ?_
  rw [← ENNReal.ofReal_mul (Real.exp_pos _).le]
  apply ENNReal.ofReal_le_ofReal
  calc Real.exp c * ((1 - lam * v) ^ (-(d : ℝ) / 2) + Real.exp (-2 * R ^ 2))
      ≤ Real.exp (E + u) * (2 * A ^ u) :=
        mul_le_mul (Real.exp_le_exp.2 hc) hsum
          (by rw [hpow]; positivity) (Real.exp_pos _).le
    _ = 2 * Real.exp E * (Real.exp 1 * A) ^ u := by
        rw [Real.exp_add, Real.mul_rpow (Real.exp_pos 1).le hA0, Real.exp_one_rpow]
        ring
    _ ≤ _ := mul_le_mul_of_nonneg_left
      (Real.rpow_le_rpow (mul_nonneg (Real.exp_pos 1).le hA0) hbase hu) (by positivity)

end SCc

/-! ## §1.3 Lemma SC (b): the tail with leading constant `ϰ` -/

section SCb

variable {tr : TruthSeq} {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)} {P : ∀ n, Measure (Data n (tr.p n))}
  {n : ℕ}

/-- The Laurent–Massart arithmetic (`A4:lemSC`(b)): with `λ = √x/(√d + 2√x)`,
`e^{-λ(d + 2√(dx) + 2x)} (1 - 2λ)^{-d/2} ≤ e^{-x}`. -/
lemma lm_arith {d : ℕ} (hd : 1 ≤ d) {x : ℝ} (hx : 0 < x) :
    Real.exp (-(Real.sqrt x / (Real.sqrt d + 2 * Real.sqrt x)) *
        ((d : ℝ) + 2 * Real.sqrt (d * x) + 2 * x)) *
      (1 - 2 * (Real.sqrt x / (Real.sqrt d + 2 * Real.sqrt x))) ^ (-(d : ℝ) / 2) ≤ Real.exp (-x) := by
  set A := Real.sqrt (d : ℝ) with hA
  set S := Real.sqrt x with hS
  have hd0 : (0 : ℝ) < d := by exact_mod_cast hd
  have hA0 : 0 < A := Real.sqrt_pos.2 hd0
  have hS0 : 0 < S := Real.sqrt_pos.2 hx
  have hA2 : A ^ 2 = d := Real.sq_sqrt hd0.le
  have hS2 : S ^ 2 = x := Real.sq_sqrt hx.le
  have hdx : Real.sqrt ((d : ℝ) * x) = A * S := Real.sqrt_mul hd0.le x
  set l := S / (A + 2 * S) with hl
  have hl0 : 0 < l := div_pos hS0 (by positivity)
  have hl1 : 2 * l < 1 := by
    rw [hl, ← mul_div_assoc, div_lt_one (by positivity)]; linarith
  have hchi := chiSq_mgf_bound_right d hl0 hl1
  calc Real.exp (-l * ((d : ℝ) + 2 * Real.sqrt (d * x) + 2 * x)) * (1 - 2 * l) ^ (-(d : ℝ) / 2)
      ≤ Real.exp (-l * ((d : ℝ) + 2 * Real.sqrt (d * x) + 2 * x)) *
          Real.exp (l * d + 2 * d * l ^ 2 / (2 * (1 - 2 * l))) := by gcongr
    _ = Real.exp (-x) := by
        rw [← Real.exp_add]
        congr 1
        rw [hdx, ← hA2, ← hS2, hl]
        have h1 : A + 2 * S ≠ 0 := by positivity
        have h2 : 1 - 2 * (S / (A + 2 * S)) = A / (A + 2 * S) := by field_simp; ring
        rw [h2]
        field_simp
        ring

set_option maxHeartbeats 1600000 in
/-- **Lemma SC (b)** (`A4:lemSC`, tail with the leading constant `ϰ`): for `d ≥ 1`, `ϰ ≥ 1`, `x > 0`,
`R₀ := √(16ϰ(2d + x))` and `R₀ ≤ √n/(6b³)`: `P{‖W‖² > ϰ(R₀)(d + 2√(dx) + 2x)} ≤ 3e^{-x}` (via a `1/2`-net
truncation, Markov with (c), and the Laurent–Massart arithmetic). -/
theorem lemSC_tail (hB : LemBHyp) (hN : SphereNetHyp) (hCP : CandidateProjection tr Q P) (hσ : tr.σ n = 1)
    {L K varkappa : ℝ} {q d : ℕ} (hL : 1 ≤ L) (hK : 1 ≤ K) (hvk : 1 ≤ varkappa) (hn : 1 ≤ n)
    (hSG : SubGaussianWin tr L q n) (hR2 : ScoreVarWin tr Q varkappa q n) (hR1 : SubGaussianResidual tr Q K)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n))
    {Dset : Finset (Fin (tr.p n))} {Λ : Matrix (Fin d) Dset ℝ} (hΛ : IsWhitenedBlock tr n d Dset Λ)
    (hDq : Dset.card ≤ q) (hd : 1 ≤ d) {x : ℝ} (hx : 0 < x)
    (hR0n : Real.sqrt (16 * varkappa * (2 * d + x)) ≤ Real.sqrt n / (6 * bSC L K ^ 3)) :
    P n {D | vkR varkappa (bSC L K) (Real.sqrt (16 * varkappa * (2 * d + x))) n *
        ((d : ℝ) + 2 * Real.sqrt (d * x) + 2 * x) <
          scoreSum tr n d Dset Λ D ⬝ᵥ scoreSum tr n d Dset Λ D} ≤ ENNReal.ofReal (3 * Real.exp (-x)) := by
  haveI := hCP.Q_prob n
  haveI : IsProbabilityMeasure (P n) := by rw [hCP.law n]; infer_instance
  set W := scoreSum tr n d Dset Λ with hWdef
  have hWm : Measurable W := measurable_scoreSum Λ
  have hWW : Measurable fun D => W D ⬝ᵥ W D := by
    simp only [dotProduct]
    exact Finset.measurable_sum _ fun k _ =>
      ((measurable_pi_apply k).comp hWm).mul ((measurable_pi_apply k).comp hWm)
  set b := bSC L K with hb
  have hb4 : 4 ≤ b := by rw [hb]; unfold bSC; nlinarith
  have hb0 : 0 < b := by linarith
  have hvk0 : 0 ≤ varkappa := by linarith
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have ht0 : 0 < Real.sqrt (n : ℝ) := Real.sqrt_pos.2 hn0
  have hd0 : (0 : ℝ) < d := by exact_mod_cast hd
  set R0 := Real.sqrt (16 * varkappa * (2 * d + x)) with hR0
  have hR00 : 0 ≤ R0 := Real.sqrt_nonneg _
  have hR02 : R0 ^ 2 = 16 * varkappa * (2 * d + x) := Real.sq_sqrt (by positivity)
  set vR := vkR varkappa b R0 n with hvR
  have hvR1 : varkappa ≤ vR := by
    rw [hvR, vkR]; have : 0 ≤ 24 * b ^ 3 * R0 / Real.sqrt n := by positivity
    linarith
  set u := vR * ((d : ℝ) + 2 * Real.sqrt (d * x) + 2 * x) with hu
  -- the two pieces
  set Tset : Set (Data n (tr.p n)) := {D | R0 ^ 2 < W D ⬝ᵥ W D} with hT
  set S : Set (Data n (tr.p n)) := {D | W D ⬝ᵥ W D ≤ R0 ^ 2} with hS
  have hSm : MeasurableSet S := measurableSet_le hWW measurable_const
  have hsplit : {D | u < W D ⬝ᵥ W D} ⊆ Tset ∪ ({D | u ≤ W D ⬝ᵥ W D} ∩ S) := by
    intro D hD
    have hD' : u < W D ⬝ᵥ W D := hD
    by_cases h : R0 ^ 2 < W D ⬝ᵥ W D
    · exact Or.inl h
    · have h1 : u ≤ W D ⬝ᵥ W D := le_of_lt hD'
      have h2 : W D ⬝ᵥ W D ≤ R0 ^ 2 := not_lt.1 h
      exact Or.inr ⟨h1, h2⟩
  -- Step 1: truncation, `P(‖W‖ > R₀) ≤ e^{-x}`
  have hτ : R0 / 2 ≤ Real.sqrt n / (12 * b ^ 3) := by
    have : R0 / 2 ≤ Real.sqrt n / (6 * b ^ 3) / 2 := by linarith
    calc R0 / 2 ≤ Real.sqrt n / (6 * b ^ 3) / 2 := this
      _ = Real.sqrt n / (12 * b ^ 3) := by field_simp; ring
  obtain ⟨N5, hN5card, hN5unit, hN5net⟩ := hN.half (Fin d)
  have hTsub : Tset ⊆ ⋃ a ∈ N5, {D | R0 / 2 ≤ a ⬝ᵥ W D} := by
    intro D hD
    by_contra hnot
    simp only [Set.mem_iUnion, Set.mem_setOf_eq, not_exists, not_le] at hnot
    have h := hN5net (W D) (R0 / 2) (by positivity) fun a ha => (hnot a ha).le
    have h2 : W D ⬝ᵥ W D ≤ R0 ^ 2 := by
      have hsq := Real.sq_sqrt (dot_self_nonneg (W D))
      rw [← hsq]
      have : Real.sqrt (W D ⬝ᵥ W D) ≤ R0 := by linarith
      exact pow_le_pow_left₀ (Real.sqrt_nonneg _) this 2
    exact absurd hD (not_lt.2 h2)
  have hdir : ∀ a ∈ N5, P n {D | R0 / 2 ≤ a ⬝ᵥ W D} ≤ ENNReal.ofReal (Real.exp (-(2 * d + x))) := by
    intro a ha
    set s := R0 / 2 / varkappa with hs
    have hs0 : 0 ≤ s := by positivity
    have hfm : Measurable fun D => a ⬝ᵥ W D := by
      simp only [dotProduct]
      exact Finset.measurable_sum _ fun k _ => measurable_const.mul ((measurable_pi_apply k).comp hWm)
    have hch := chernoff_ge (μ := P n) hfm hs0 (R0 / 2)
    have haa := hN5unit a ha
    have hθ : Real.sqrt ((s • a) ⬝ᵥ (s • a)) ≤ Real.sqrt n / (4 * b) := by
      rw [smul_dotProduct, dotProduct_smul, haa, smul_eq_mul, smul_eq_mul, mul_one, ← sq,
        Real.sqrt_sq hs0]
      have h1 : s ≤ R0 / 2 := by rw [hs]; exact div_le_self (by positivity) hvk
      have h2 : Real.sqrt n / (12 * b ^ 3) ≤ Real.sqrt n / (4 * b) := by
        apply div_le_div_of_nonneg_left ht0.le (by positivity)
        have hb2 : (16 : ℝ) ≤ b ^ 2 := by nlinarith
        have hb3 : b * 16 ≤ b * b ^ 2 := mul_le_mul_of_nonneg_left hb2 hb0.le
        nlinarith
      linarith
    have ha' := lemSC_cumulant hB hCP hσ hL hK hvk0 hn hSG hR2 hR1 hL2 hΛ hDq (s • a) hθ
    have e1 : ∀ D, s * (a ⬝ᵥ W D) = (s • a) ⬝ᵥ W D := fun D => by rw [smul_dotProduct, smul_eq_mul]
    simp_rw [e1] at hch
    refine hch.trans ?_
    rw [smul_dotProduct, dotProduct_smul, haa, smul_eq_mul, smul_eq_mul, mul_one, ← sq,
      Real.sqrt_sq hs0] at ha'
    refine (mul_le_mul' le_rfl ha').trans ?_
    rw [← ENNReal.ofReal_mul (Real.exp_pos _).le, ← Real.exp_add]
    refine ENNReal.ofReal_le_ofReal (Real.exp_le_exp.2 ?_)
    -- `-sτ + ϰs²/2 + 3b³s³/√n ≤ -τ²/(4ϰ) = -(2d + x)`
    have hτ0 : 0 ≤ R0 / 2 := by positivity
    have hκ0 : varkappa ≠ 0 := (by linarith : (0 : ℝ) < varkappa).ne'
    have hcub : 3 * b ^ 3 * s ^ 3 / Real.sqrt n ≤ (R0 / 2) ^ 2 / (4 * varkappa) := by
      rw [hs, div_le_div_iff₀ ht0 (by linarith)]
      have hb3 : 12 * b ^ 3 * (R0 / 2) ≤ Real.sqrt n := by
        rw [le_div_iff₀ (by positivity)] at hτ; linarith
      have hv2 : 1 ≤ varkappa ^ 2 := by nlinarith
      have e : 3 * b ^ 3 * (R0 / 2 / varkappa) ^ 3 * (4 * varkappa) =
          (12 * b ^ 3 * (R0 / 2)) * (R0 / 2) ^ 2 / varkappa ^ 2 := by
        field_simp
        try ring
      rw [e, div_le_iff₀ (pow_pos (by linarith : (0 : ℝ) < varkappa) 2)]
      have hR2 : 0 ≤ (R0 / 2) ^ 2 := sq_nonneg _
      have step1 : 12 * b ^ 3 * (R0 / 2) * (R0 / 2) ^ 2 ≤ Real.sqrt n * (R0 / 2) ^ 2 :=
        mul_le_mul_of_nonneg_right hb3 hR2
      have h0 : 0 ≤ Real.sqrt n * (R0 / 2) ^ 2 := by positivity
      have step2 : Real.sqrt n * (R0 / 2) ^ 2 * 1 ≤ Real.sqrt n * (R0 / 2) ^ 2 * varkappa ^ 2 :=
        mul_le_mul_of_nonneg_left hv2 h0
      linarith
    have e2 : -(s * (R0 / 2)) + (varkappa / 2 * s ^ 2) = -((R0 / 2) ^ 2 / (2 * varkappa)) := by
      rw [hs]
      field_simp
      try ring
    have e3 : (R0 / 2) ^ 2 / (4 * varkappa) = 2 * d + x := by
      rw [div_pow, hR02]
      field_simp
      try ring
    have e4 : (R0 / 2) ^ 2 / (2 * varkappa) = 2 * ((R0 / 2) ^ 2 / (4 * varkappa)) := by
      ring
    linarith
  have hTbound : P n Tset ≤ ENNReal.ofReal (Real.exp (-x)) := by
    refine (measure_mono hTsub).trans ((measure_biUnion_finset_le _ _).trans ?_)
    refine (Finset.sum_le_sum hdir).trans ?_
    rw [Finset.sum_const, nsmul_eq_mul, ← ENNReal.ofReal_natCast,
      ← ENNReal.ofReal_mul (Nat.cast_nonneg _)]
    refine ENNReal.ofReal_le_ofReal ?_
    have hc : ((N5.card : ℕ) : ℝ) ≤ 5 ^ d := by
      have := hN5card; rw [Fintype.card_fin] at this; exact_mod_cast this
    have h5 : (5 : ℝ) ^ d ≤ Real.exp (2 * d) := by
      have he : (5 : ℝ) ≤ Real.exp 2 := by
        have h := Real.exp_one_gt_d9
        have : Real.exp 2 = Real.exp 1 ^ 2 := by rw [← Real.exp_nat_mul]; norm_num
        rw [this]; nlinarith
      calc (5 : ℝ) ^ d ≤ Real.exp 2 ^ d := pow_le_pow_left₀ (by norm_num) he d
        _ = Real.exp (2 * d) := by rw [← Real.exp_nat_mul]; ring_nf
    calc ((N5.card : ℕ) : ℝ) * Real.exp (-(2 * d + x)) ≤ 5 ^ d * Real.exp (-(2 * d + x)) := by gcongr
      _ ≤ Real.exp (2 * d) * Real.exp (-(2 * d + x)) := by gcongr
      _ = Real.exp (-x) := by rw [← Real.exp_add]; congr 1; ring
  -- Step 2: on the truncation event, Markov with (c)
  set A := Real.sqrt (d : ℝ) with hA
  set Ssx := Real.sqrt x with hSsx
  have hA0 : 0 < A := Real.sqrt_pos.2 hd0
  have hS0 : 0 < Ssx := Real.sqrt_pos.2 hx
  set lLM := Ssx / (A + 2 * Ssx) with hlLM
  have hlLM0 : 0 < lLM := div_pos hS0 (by positivity)
  have hlLM1 : 2 * lLM < 1 := by
    rw [hlLM, ← mul_div_assoc, div_lt_one (by positivity)]; linarith
  have hvR0 : 0 < vR := by linarith
  set lam := 2 * lLM / vR with hlam
  have hlam0 : 0 < lam := by positivity
  have hlamvR : lam * vR = 2 * lLM := by rw [hlam]; field_simp
  have hlam1 : lam ≤ 1 := by
    rw [hlam, div_le_one hvR0]; linarith
  have hR0d : 4 * (d : ℝ) ≤ R0 ^ 2 := by rw [hR02]; nlinarith
  have hR016 : R0 ≤ Real.sqrt n / (16 * b) := by
    refine hR0n.trans ?_
    apply div_le_div_of_nonneg_left ht0.le (by positivity)
    have hb2 : (16 : ℝ) ≤ b ^ 2 := by nlinarith
    have hb3 : b * 16 ≤ b * b ^ 2 := mul_le_mul_of_nonneg_left hb2 hb0.le
    nlinarith
  have hc := lemSC_trunc_mgf hB hCP hσ hL hK hvk0 hn hSG hR2 hR1 hL2 hΛ hDq hR00 hR0d hR016 hlam0 hlam1
    (by rw [hlamvR]; exact hlLM1)
  have hMbound : P n ({D | u ≤ W D ⬝ᵥ W D} ∩ S) ≤
      ENNReal.ofReal (Real.exp (-(lam / 2 * u))) *
        ENNReal.ofReal ((1 - lam * vR) ^ (-(d : ℝ) / 2) + Real.exp (-2 * R0 ^ 2)) := by
    refine (Measure.le_restrict_apply S _).trans ?_
    have hch := chernoff_ge (μ := (P n).restrict S) hWW (by positivity : 0 ≤ lam / 2) u
    refine hch.trans (mul_le_mul' le_rfl ?_)
    rw [← lintegral_indicator hSm]
    refine le_trans (le_of_eq ?_) hc
    refine lintegral_congr fun D => ?_
    by_cases hD : W D ⬝ᵥ W D ≤ R0 ^ 2
    · have hD' : D ∈ S := hD
      rw [Set.indicator_of_mem hD', if_pos hD]
      congr 2
      ring
    · have hD' : D ∉ S := hD
      rw [Set.indicator_of_notMem hD', if_neg hD]
  have hMreal : Real.exp (-(lam / 2 * u)) * ((1 - lam * vR) ^ (-(d : ℝ) / 2) + Real.exp (-2 * R0 ^ 2)) ≤
      2 * Real.exp (-x) := by
    have hlu : lam / 2 * u = lLM * ((d : ℝ) + 2 * Real.sqrt (d * x) + 2 * x) := by
      rw [hu, ← mul_assoc, show lam / 2 * vR = lam * vR / 2 by ring, hlamvR]; ring
    rw [hlu, hlamvR, mul_add]
    have h1 := lm_arith hd hx
    have h2 : Real.exp (-(lLM * ((d : ℝ) + 2 * Real.sqrt (d * x) + 2 * x))) * Real.exp (-2 * R0 ^ 2) ≤
        Real.exp (-x) := by
      rw [← Real.exp_add]
      apply Real.exp_le_exp.2
      have : 0 ≤ lLM * ((d : ℝ) + 2 * Real.sqrt (d * x) + 2 * x) := by positivity
      have hk1 : 0 ≤ (varkappa - 1) * (2 * (d : ℝ) + x) :=
        mul_nonneg (by linarith) (by linarith)
      rw [hR02]; linarith [hk1, hd0, hx, this]
    have e : -(lLM * ((d : ℝ) + 2 * Real.sqrt (d * x) + 2 * x)) =
        -(Ssx / (A + 2 * Ssx)) * ((d : ℝ) + 2 * Real.sqrt (d * x) + 2 * x) := by rw [hlLM]; ring
    rw [e] at h2 ⊢
    linarith
  calc P n {D | u < W D ⬝ᵥ W D} ≤ P n (Tset ∪ ({D | u ≤ W D ⬝ᵥ W D} ∩ S)) := measure_mono hsplit
    _ ≤ P n Tset + P n ({D | u ≤ W D ⬝ᵥ W D} ∩ S) := measure_union_le _ _
    _ ≤ ENNReal.ofReal (Real.exp (-x)) + ENNReal.ofReal (2 * Real.exp (-x)) := by
        refine add_le_add hTbound (hMbound.trans ?_)
        rw [← ENNReal.ofReal_mul (Real.exp_pos _).le]
        exact ENNReal.ofReal_le_ofReal hMreal
    _ = ENNReal.ofReal (3 * Real.exp (-x)) := by
        rw [← ENNReal.ofReal_add (Real.exp_pos _).le (by positivity)]; ring_nf

set_option maxHeartbeats 800000 in
/-- Lemma SC(b), the half-net tail at level `8 ϰ x` in the Phase 1B appendix. -/
theorem lemSC_net_tail (hB : LemBHyp) (hN : SphereNetHyp) (hCP : CandidateProjection tr Q P) (hσ : tr.σ n = 1)
    {L K varkappa : ℝ} {q d : ℕ} (hL : 1 ≤ L) (hK : 1 ≤ K) (hvk : 1 ≤ varkappa) (hn : 1 ≤ n)
    (hSG : SubGaussianWin tr L q n) (hR2 : ScoreVarWin tr Q varkappa q n) (hR1 : SubGaussianResidual tr Q K)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n))
    {Dset : Finset (Fin (tr.p n))} {Λ : Matrix (Fin d) Dset ℝ} (hΛ : IsWhitenedBlock tr n d Dset Λ)
    (hDq : Dset.card ≤ q) (hd : 1 ≤ d)
    {x : ℝ} (hx : 0 < x) (hxn : Real.sqrt (2 * x) ≤ Real.sqrt n / (4 * bSC L K)) :
    P n {D | 8 * varkappa * x < scoreSum tr n d Dset Λ D ⬝ᵥ scoreSum tr n d Dset Λ D} ≤
      ENNReal.ofReal (5 ^ d * Real.exp (-x + 9 * bSC L K ^ 3 * x ^ (3 / 2 : ℝ) / Real.sqrt n)) := by
  classical
  set W := scoreSum tr n d Dset Λ
  have hWm : Measurable W := measurable_scoreSum Λ
  have hvpos : 0 < varkappa := by linarith
  have hb : 0 < bSC L K := mul_pos (mul_pos (by norm_num : (0 : ℝ) < 4) (by linarith : 0 < L)) (by linarith : 0 < K)
  let t := Real.sqrt (2 * varkappa * x)
  have ht : 0 ≤ t := Real.sqrt_nonneg _
  have ht2 : t ^ 2 = 2 * varkappa * x := Real.sq_sqrt (by positivity)
  obtain ⟨N, hcard, hunit, hnet⟩ := hN.half (Fin d)
  have hsub : {D | 8 * varkappa * x < W D ⬝ᵥ W D} ⊆ ⋃ a ∈ N, {D | t ≤ a ⬝ᵥ W D} := by
    intro D hD
    by_contra hnot
    simp only [Set.mem_iUnion, Set.mem_setOf_eq, not_exists, not_le] at hnot
    have h := hnet (W D) t ht fun a ha => (hnot a ha).le
    have hsq := pow_le_pow_left₀ (Real.sqrt_nonneg _) h 2
    rw [Real.sq_sqrt (dot_self_nonneg _)] at hsq
    change 8 * varkappa * x < W D ⬝ᵥ W D at hD
    nlinarith only [hD, hsq, ht2]
  let s := Real.sqrt (2 * x / varkappa)
  have hs : 0 ≤ s := Real.sqrt_nonneg _
  have hsle : s ≤ Real.sqrt (2 * x) := Real.sqrt_le_sqrt (div_le_self (by positivity) hvk)
  have hst : s * t = 2 * x := by
    dsimp [s, t]
    rw [← Real.sqrt_mul (by positivity : 0 ≤ 2 * x / varkappa),
      show 2 * x / varkappa * (2 * varkappa * x) = (2 * x) ^ 2 by field_simp [hvpos.ne'] <;> ring,
      Real.sqrt_sq (by positivity)]
  have hquad : varkappa / 2 * s ^ 2 = x := by
    rw [show s ^ 2 = 2 * x / varkappa from Real.sq_sqrt (by positivity)]
    field_simp [hvpos.ne'] <;> ring
  have hcub : s ^ 3 ≤ 3 * x ^ (3 / 2 : ℝ) := by
    have htwo : Real.sqrt 2 ≤ 3 / 2 := by
      by_contra! h
      have hh := mul_self_lt_mul_self (by norm_num : (0 : ℝ) ≤ 3 / 2) h
      nlinarith only [hh, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]
    have htwo3 : Real.sqrt 2 ^ 3 ≤ 3 := by
      rw [pow_succ, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]
      linarith
    have hx3 : Real.sqrt x ^ 3 = x ^ (3 / 2 : ℝ) := by
      rw [Real.sqrt_eq_rpow, ← Real.rpow_natCast _ 3, ← Real.rpow_mul hx.le]
      norm_num
    calc s ^ 3 ≤ Real.sqrt (2 * x) ^ 3 := pow_le_pow_left₀ hs hsle 3
      _ = Real.sqrt 2 ^ 3 * x ^ (3 / 2 : ℝ) := by rw [Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 2), mul_pow, hx3]
      _ ≤ 3 * x ^ (3 / 2 : ℝ) := mul_le_mul_of_nonneg_right htwo3 (Real.rpow_nonneg hx.le _)
  have hdir : ∀ a ∈ N, P n {D | t ≤ a ⬝ᵥ W D} ≤
      ENNReal.ofReal (Real.exp (-x + 9 * bSC L K ^ 3 * x ^ (3 / 2 : ℝ) / Real.sqrt n)) := by
    intro a ha
    have hfm : Measurable fun D => a ⬝ᵥ W D := by
      simp only [dotProduct]
      exact Finset.measurable_sum _ fun k _ => measurable_const.mul ((measurable_pi_apply k).comp hWm)
    have hnorm : (s • a) ⬝ᵥ (s • a) = s ^ 2 := by
      rw [smul_dotProduct, dotProduct_smul, hunit a ha, smul_eq_mul, smul_eq_mul, mul_one, sq]
    have hθ : Real.sqrt ((s • a) ⬝ᵥ (s • a)) ≤ Real.sqrt n / (4 * bSC L K) := by
      rw [hnorm, Real.sqrt_sq hs]
      exact hsle.trans hxn
    have hmgf := lemSC_cumulant hB hCP hσ hL hK hvpos.le hn hSG hR2 hR1 hL2 hΛ hDq (s • a) hθ
    rw [hnorm, Real.sqrt_sq hs, hquad] at hmgf
    have hch := chernoff_ge (μ := P n) hfm hs t
    have hdot (D) : s * (a ⬝ᵥ W D) = (s • a) ⬝ᵥ W D := by rw [smul_dotProduct, smul_eq_mul]
    simp_rw [hdot] at hch
    refine hch.trans ((mul_le_mul' le_rfl hmgf).trans ?_)
    rw [← ENNReal.ofReal_mul (Real.exp_pos _).le, ← Real.exp_add]
    apply ENNReal.ofReal_le_ofReal
    apply Real.exp_le_exp.2
    have hrem : 3 * bSC L K ^ 3 * s ^ 3 / Real.sqrt n ≤
        9 * bSC L K ^ 3 * x ^ (3 / 2 : ℝ) / Real.sqrt n := by
      calc 3 * bSC L K ^ 3 * s ^ 3 / Real.sqrt n
          ≤ 3 * bSC L K ^ 3 * (3 * x ^ (3 / 2 : ℝ)) / Real.sqrt n :=
            div_le_div_of_nonneg_right
              (mul_le_mul_of_nonneg_left hcub (by positivity : 0 ≤ 3 * bSC L K ^ 3))
              (Real.sqrt_nonneg (n : ℝ))
        _ = 9 * bSC L K ^ 3 * x ^ (3 / 2 : ℝ) / Real.sqrt n := by ring
    linarith only [hst, hrem]
  refine (measure_mono hsub).trans ((measure_biUnion_finset_le _ _).trans ((Finset.sum_le_sum hdir).trans ?_))
  rw [Finset.sum_const, nsmul_eq_mul, ← ENNReal.ofReal_natCast, ← ENNReal.ofReal_mul (Nat.cast_nonneg _)]
  apply ENNReal.ofReal_le_ofReal
  refine mul_le_mul_of_nonneg_right ?_ (Real.exp_pos _).le
  rw [Fintype.card_fin] at hcard
  exact_mod_cast hcard

end SCb

/-! ## §1.2 The conditional block `u_{D|A}` and the stacked block `(u_A, u_{D|A})` -/

section CondBlock

variable (tr : TruthSeq) (n : ℕ)

/-- The rows `[-Σ_{JA} Σ_{AA}^{-1} | I_J]` in `D` coordinates (`J = D \ A`), so that
`condRows ζ_D = ζ_J - Σ_{JA} Σ_{AA}^{-1} ζ_A`. -/
def condRows (Aset Dset : Finset (Fin (tr.p n))) : Matrix ↥(Dset \ Aset) ↥Dset ℝ :=
  Matrix.of fun j c => if h : c.1 ∈ Aset then
      -((Matrix.of fun (j' : ↥(Dset \ Aset)) (a : ↥Aset) => tr.corr n j'.1 a.1) * (corrMat tr n Aset)⁻¹) j ⟨c.1, h⟩
    else if c.1 = j.1 then 1 else 0

/-- `u_{D|A} := Σ_{J·A}^{-1/2} (ζ_J - Σ_{JA} Σ_{AA}^{-1} ζ_A)`, with `Σ_{J·A} = condRows Σ_D condRowsᵀ` the
Schur complement; output coordinates indexed by `Fin |D \ A|`. -/
def uCondBlock (Aset Dset : Finset (Fin (tr.p n))) : Matrix (Fin (Dset \ Aset).card) ↥Dset ℝ :=
  (invSqrtM (condRows tr n Aset Dset * corrMat tr n Dset * (condRows tr n Aset Dset)ᵀ) *
    condRows tr n Aset Dset).submatrix (Dset \ Aset).equivFin.symm id

variable {tr n}

lemma vecMul_condRows_apply {Aset Dset : Finset (Fin (tr.p n))} (x : ↥(Dset \ Aset) → ℝ)
    (j : ↥(Dset \ Aset)) :
    (x ᵥ* condRows tr n Aset Dset) ⟨j.1, (Finset.mem_sdiff.1 j.2).1⟩ = x j := by
  have hjA : j.1 ∉ Aset := (Finset.mem_sdiff.1 j.2).2
  simp only [Matrix.vecMul, dotProduct, condRows, Matrix.of_apply, hjA, dite_false]
  rw [Finset.sum_eq_single j]
  · simp
  · intro j' _ hj'
    have : ¬ (j.1 = j'.1) := fun h => hj' (Subtype.ext h.symm)
    simp [this]
  · simp

lemma condRows_vecMul_injective (Aset Dset : Finset (Fin (tr.p n))) :
    Function.Injective (condRows tr n Aset Dset).vecMul := by
  intro x y h
  have h' : x ᵥ* condRows tr n Aset Dset = y ᵥ* condRows tr n Aset Dset := h
  funext j
  have := congrFun h' ⟨j.1, (Finset.mem_sdiff.1 j.2).1⟩
  rwa [vecMul_condRows_apply, vecMul_condRows_apply] at this

/-- Reindexing output coordinates of a block with rows indexed by any type `ι` (by an equivalence `Fin d ≃ ι`)
preserves whitening. -/
lemma isWhitened_reindex_gen {ι : Type*} [DecidableEq ι] {d : ℕ} {Dset : Finset (Fin (tr.p n))}
    (M : Matrix ι Dset ℝ) (e : Fin d ≃ ι) (hM : M * corrMat tr n Dset * Mᵀ = 1) :
    IsWhitenedBlock tr n d Dset (M.submatrix e id) := by
  unfold IsWhitenedBlock
  ext k l
  have := congrFun (congrFun hM (e k)) (e l)
  simp only [Matrix.mul_apply, Matrix.submatrix_apply, Matrix.transpose_apply, id] at this ⊢
  rw [this]
  simp [Matrix.one_apply, e.injective.eq_iff]

set_option maxHeartbeats 1000000 in
/-- **`u_{D|A}` is a whitened block in `D`** (`A4` §1.2), given `Corr(x_D) ≻ 0`. -/
theorem uCondBlock_whitened {Aset Dset : Finset (Fin (tr.p n))} (hPD : (corrMat tr n Dset).PosDef) :
    IsWhitenedBlock tr n (Dset \ Aset).card Dset (uCondBlock tr n Aset Dset) := by
  set M := condRows tr n Aset Dset with hM
  have hpd : (M * corrMat tr n Dset * Mᵀ).PosDef := by
    have h := hPD.mul_mul_conjTranspose_same (condRows_vecMul_injective (tr := tr) (n := n) Aset Dset)
    rwa [Matrix.conjTranspose_eq_transpose_of_trivial] at h
  have hw := invSqrtM_whiten hpd
  refine isWhitened_reindex_gen (Dset := Dset) _ (Dset \ Aset).equivFin.symm ?_
  rw [Matrix.transpose_mul]
  calc invSqrtM (M * corrMat tr n Dset * Mᵀ) * M * corrMat tr n Dset * (Mᵀ * (invSqrtM (M * corrMat tr n Dset * Mᵀ))ᵀ)
      = invSqrtM (M * corrMat tr n Dset * Mᵀ) * (M * corrMat tr n Dset * Mᵀ) *
          (invSqrtM (M * corrMat tr n Dset * Mᵀ))ᵀ := by simp only [Matrix.mul_assoc]
    _ = 1 := hw

end CondBlock

/-! ### The stacked block `(u_A, u_{D|A})` -/

section Stacked

variable {tr : TruthSeq} {n : ℕ}

lemma corr_symm (j k : Fin (tr.p n)) : tr.corr n j k = tr.corr n k j := by
  unfold TruthSeq.corr
  congr 1
  · congr 1; funext x; ring
  · ring

lemma corrMat_transpose (T : Finset (Fin (tr.p n))) : (corrMat tr n T)ᵀ = corrMat tr n T := by
  ext j k
  simp only [corrMat, Matrix.transpose_apply, Matrix.of_apply]
  exact corr_symm _ _

lemma mul_mul_transpose_apply' {m κ : Type*} [Fintype κ] (Λ : Matrix m κ ℝ) (S : Matrix κ κ ℝ) (k l : m) :
    (Λ * S * Λᵀ) k l = Λ k ⬝ᵥ (S *ᵥ Λ l) := by
  simp only [Matrix.mul_apply, Matrix.transpose_apply, dotProduct, Matrix.mulVec, Finset.sum_mul,
    Finset.mul_sum]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun c' _ => by ring

lemma padVec_dot {κ₁ κ₂ : Type*} [Fintype κ₁] [Fintype κ₂] {e : κ₁ → κ₂} (he : Function.Injective e)
    (θ : κ₁ → ℝ) (v : κ₂ → ℝ) : padVec e θ ⬝ᵥ v = θ ⬝ᵥ (fun k => v (e k)) := by
  simp only [dotProduct]
  exact sum_pad he θ (fun j t => t * v j) (fun j => by simp)

/-- The decomposition `condRows_j = pad(-Σ_{jA} Σ_{AA}^{-1}) + e_j`. -/
lemma condRows_eq {Aset Dset : Finset (Fin (tr.p n))} (hAD : Aset ⊆ Dset) (j : ↥(Dset \ Aset)) :
    condRows tr n Aset Dset j =
      padVec (inclSub hAD) (fun a => -((Matrix.of fun (j' : ↥(Dset \ Aset)) (a : ↥Aset) =>
        tr.corr n j'.1 a.1) * (corrMat tr n Aset)⁻¹) j a) +
      Pi.single (⟨j.1, (Finset.mem_sdiff.1 j.2).1⟩ : ↥Dset) 1 := by
  classical
  have hjA := (Finset.mem_sdiff.1 j.2).2
  funext c
  simp only [Pi.add_apply]
  by_cases hc : c.1 ∈ Aset
  · have hce : c = inclSub hAD ⟨c.1, hc⟩ := Subtype.ext rfl
    have hcj : c ≠ (⟨j.1, (Finset.mem_sdiff.1 j.2).1⟩ : ↥Dset) := by
      intro h; apply hjA; rw [← congrArg Subtype.val h]; exact hc
    rw [Pi.single_apply, if_neg hcj, add_zero]
    conv_rhs => rw [hce]
    rw [padVec_apply (inclSub_injective hAD)]
    simp only [condRows, Matrix.of_apply, dif_pos hc]
  · have hnot : c ∉ Set.range (inclSub hAD) := by
      rintro ⟨a, rfl⟩; exact hc a.2
    rw [padVec_apply_of_notMem _ hnot, zero_add]
    simp only [condRows, Matrix.of_apply, dif_neg hc, Pi.single_apply, Subtype.ext_iff]

/-- `Σ_{AD} condRows_jᵀ = 0`: the population residual `ζ_J - Σ_{JA}Σ_{AA}^{-1}ζ_A` is uncorrelated with `ζ_A`. -/
lemma corr_mulVec_condRows {Aset Dset : Finset (Fin (tr.p n))} (hAD : Aset ⊆ Dset)
    (hPDA : (corrMat tr n Aset).PosDef) (j : ↥(Dset \ Aset)) (a : ↥Aset) :
    (corrMat tr n Dset *ᵥ condRows tr n Aset Dset j) (inclSub hAD a) = 0 := by
  classical
  rw [condRows_eq hAD j, Matrix.mulVec_add, pad_mulVec (inclSub_injective hAD), Pi.add_apply]
  set R : Matrix ↥(Dset \ Aset) ↥Aset ℝ := Matrix.of fun j' a => tr.corr n j'.1 a.1 with hR
  have hdet : IsUnit (corrMat tr n Aset).det := isUnit_iff_ne_zero.2 hPDA.det_pos.ne'
  have h1 : ((corrMat tr n Dset).submatrix id (inclSub hAD) *ᵥ
      (fun a' => -(R * (corrMat tr n Aset)⁻¹) j a')) (inclSub hAD a) =
      -(corrMat tr n Aset *ᵥ ((corrMat tr n Aset)⁻¹ᵀ *ᵥ R j)) a := by
    simp only [Matrix.mulVec, dotProduct, Matrix.submatrix_apply, id, Matrix.mul_apply,
      Matrix.transpose_apply, Finset.sum_neg_distrib, mul_neg]
    have hc : ∀ x : ↥Aset, corrMat tr n Dset (inclSub hAD a) (inclSub hAD x) = corrMat tr n Aset a x :=
      fun x => rfl
    congr 1
    refine Finset.sum_congr rfl fun x _ => ?_
    rw [hc x]
    congr 1
    exact Finset.sum_congr rfl fun y _ => mul_comm _ _
  have h2 : (corrMat tr n Aset)⁻¹ᵀ = (corrMat tr n Aset)⁻¹ := by
    rw [Matrix.transpose_nonsing_inv, corrMat_transpose]
  rw [h1, h2, Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv _ hdet, Matrix.one_mulVec]
  simp only [Matrix.mulVec, dotProduct, Pi.single_apply, mul_ite, mul_one, mul_zero,
    Finset.sum_ite_eq', Finset.mem_univ, if_true]
  simp only [hR, Matrix.of_apply, corrMat, inclSub]
  rw [corr_symm]
  ring

variable (tr n)

/-- The stacked block `(u_A, u_{D|A})` in `D`: rows of `u_A` (padded by zero outside `A`), then rows of `u_{D|A}`. -/
def stackBlock {Aset Dset : Finset (Fin (tr.p n))} (hAD : Aset ⊆ Dset) :
    Matrix (Fin (Aset.card + (Dset \ Aset).card)) ↥Dset ℝ :=
  Matrix.of fun k => Fin.addCases (fun i => padVec (inclSub hAD) (uBlock tr n Aset i))
    (fun j => uCondBlock tr n Aset Dset j) k

variable {tr n}

lemma stackBlock_left {Aset Dset : Finset (Fin (tr.p n))} (hAD : Aset ⊆ Dset) (i : Fin Aset.card) :
    stackBlock tr n hAD (Fin.castAdd _ i) = padVec (inclSub hAD) (uBlock tr n Aset i) := by
  show Fin.addCases (motive := fun _ => ↥Dset → ℝ) (fun i => padVec (inclSub hAD) (uBlock tr n Aset i))
    (fun j => uCondBlock tr n Aset Dset j) (Fin.castAdd _ i) = _
  exact Fin.addCases_left i

lemma stackBlock_right {Aset Dset : Finset (Fin (tr.p n))} (hAD : Aset ⊆ Dset) (j : Fin (Dset \ Aset).card) :
    stackBlock tr n hAD (Fin.natAdd _ j) = uCondBlock tr n Aset Dset j := by
  show Fin.addCases (motive := fun _ => ↥Dset → ℝ) (fun i => padVec (inclSub hAD) (uBlock tr n Aset i))
    (fun j => uCondBlock tr n Aset Dset j) (Fin.natAdd _ j) = _
  exact Fin.addCases_right j

lemma corr_mulVec_uCond_zero {Aset Dset : Finset (Fin (tr.p n))} (hAD : Aset ⊆ Dset)
    (hPDA : (corrMat tr n Aset).PosDef) (j : Fin (Dset \ Aset).card) (a : ↥Aset) :
    (corrMat tr n Dset *ᵥ uCondBlock tr n Aset Dset j) (inclSub hAD a) = 0 := by
  classical
  set M := condRows tr n Aset Dset with hM
  set iS := invSqrtM (M * corrMat tr n Dset * Mᵀ) with hiS
  have hrow : uCondBlock tr n Aset Dset j = ∑ j', iS ((Dset \ Aset).equivFin.symm j) j' • M j' := by
    funext c
    simp only [uCondBlock, Matrix.submatrix_apply, id, Matrix.mul_apply, Finset.sum_apply, Pi.smul_apply,
      smul_eq_mul, hiS, hM]
  rw [hrow, Matrix.mulVec_sum, Finset.sum_apply]
  refine Finset.sum_eq_zero fun j' _ => ?_
  rw [Matrix.mulVec_smul, Pi.smul_apply, corr_mulVec_condRows hAD hPDA j' a, smul_zero]

/-- The stacked block has dimension `|A| + |D \ A| = |D|`. -/
lemma stackBlock_dim {Aset Dset : Finset (Fin (tr.p n))} (hAD : Aset ⊆ Dset) :
    Aset.card + (Dset \ Aset).card = Dset.card := by
  rw [add_comm, Finset.card_sdiff_add_card_eq_card hAD]

/-- **The stacked block `(u_A, u_{D|A})` is a whitened block in `D` of dimension `|D|`** (`A4` §1.2). -/
theorem stackBlock_whitened {Aset Dset : Finset (Fin (tr.p n))} (hAD : Aset ⊆ Dset)
    (hPD : CorrPosDefHyp tr) :
    IsWhitenedBlock tr n (Aset.card + (Dset \ Aset).card) Dset (stackBlock tr n hAD) := by
  classical
  have hA := uBlock_whitened (hPD n Aset)
  have hJ := uCondBlock_whitened (Aset := Aset) (hPD n Dset)
  have hsymD := corrMat_transpose (tr := tr) (n := n) Dset
  unfold IsWhitenedBlock at hA hJ ⊢
  -- `A`–`A` entries reduce to `u_A`
  have hAA : ∀ i i' : Fin Aset.card, padVec (inclSub hAD) (uBlock tr n Aset i) ⬝ᵥ
      (corrMat tr n Dset *ᵥ padVec (inclSub hAD) (uBlock tr n Aset i')) =
      (uBlock tr n Aset * corrMat tr n Aset * (uBlock tr n Aset)ᵀ) i i' := by
    intro i i'
    rw [mul_mul_transpose_apply', pad_mulVec (inclSub_injective hAD), padVec_dot (inclSub_injective hAD)]
    rfl
  -- `A`–`J` entries vanish
  have hAJ : ∀ (i : Fin Aset.card) (j : Fin (Dset \ Aset).card),
      padVec (inclSub hAD) (uBlock tr n Aset i) ⬝ᵥ (corrMat tr n Dset *ᵥ uCondBlock tr n Aset Dset j) = 0 := by
    intro i j
    rw [padVec_dot (inclSub_injective hAD)]
    have : (fun a => (corrMat tr n Dset *ᵥ uCondBlock tr n Aset Dset j) (inclSub hAD a)) = 0 := by
      funext a; exact corr_mulVec_uCond_zero hAD (hPD n Aset) j a
    rw [this, dotProduct_zero]
  have hsymdot : ∀ u v : ↥Dset → ℝ, u ⬝ᵥ (corrMat tr n Dset *ᵥ v) = v ⬝ᵥ (corrMat tr n Dset *ᵥ u) := by
    intro u v
    rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hsymD, dotProduct_comm]
  ext k l
  rw [mul_mul_transpose_apply']
  refine Fin.addCases (fun i => ?_) (fun j => ?_) k <;> refine Fin.addCases (fun i' => ?_) (fun j' => ?_) l
  · rw [stackBlock_left, stackBlock_left, hAA, hA]
    simp [Matrix.one_apply, Fin.ext_iff]
  · rw [stackBlock_left, stackBlock_right, hAJ]
    simp [Matrix.one_apply, Fin.ext_iff]
    omega
  · rw [stackBlock_right, stackBlock_left, hsymdot, hAJ]
    simp [Matrix.one_apply, Fin.ext_iff]
    omega
  · rw [stackBlock_right, stackBlock_right, ← mul_mul_transpose_apply', hJ]
    simp [Matrix.one_apply, Fin.natAdd_inj]

end Stacked

/-! ## §1.4 Lemma PR: the deterministic core -/

section PRcore

variable {ι : Type*} [Fintype ι]

lemma dot_sq_le' (a b : ι → ℝ) : (a ⬝ᵥ b) ^ 2 ≤ (a ⬝ᵥ a) * (b ⬝ᵥ b) := by
  simp only [dotProduct]
  have := Finset.sum_mul_sq_le_sq_mul_sq Finset.univ a b
  simpa [sq] using this

lemma dot_self_nonneg'' (a : ι → ℝ) : 0 ≤ a ⬝ᵥ a := by
  simp only [dotProduct]; exact Finset.sum_nonneg fun i _ => mul_self_nonneg _

lemma abs_dot_le' (a b : ι → ℝ) : |a ⬝ᵥ b| ≤ Real.sqrt (a ⬝ᵥ a) * Real.sqrt (b ⬝ᵥ b) := by
  rw [← Real.sqrt_mul (dot_self_nonneg'' a)]
  exact Real.abs_le_sqrt (dot_sq_le' a b)

/-- Polarisation: for a symmetric `F` with `|zᵀFz| ≤ c zᵀz` for all `z`, `|xᵀFy| ≤ c ‖x‖ ‖y‖`. -/
lemma bilin_le_of_quad {F : Matrix ι ι ℝ} (hF : Fᵀ = F) {c : ℝ}
    (h : ∀ z, |z ⬝ᵥ F *ᵥ z| ≤ c * (z ⬝ᵥ z)) (x y : ι → ℝ) :
    |x ⬝ᵥ F *ᵥ y| ≤ c * (Real.sqrt (x ⬝ᵥ x) * Real.sqrt (y ⬝ᵥ y)) := by
  have hsym : ∀ u v : ι → ℝ, v ⬝ᵥ F *ᵥ u = u ⬝ᵥ F *ᵥ v := by
    intro u v
    rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hF, dotProduct_comm]
  have key : ∀ u v : ι → ℝ, |4 * (u ⬝ᵥ F *ᵥ v)| ≤ 2 * c * (u ⬝ᵥ u + v ⬝ᵥ v) := by
    intro u v
    have e : 4 * (u ⬝ᵥ F *ᵥ v) = (u + v) ⬝ᵥ F *ᵥ (u + v) - (u - v) ⬝ᵥ F *ᵥ (u - v) := by
      simp only [Matrix.mulVec_add, Matrix.mulVec_sub, add_dotProduct, dotProduct_add, sub_dotProduct,
        dotProduct_sub]
      rw [hsym u v]; ring
    have e2 : (u + v) ⬝ᵥ (u + v) + (u - v) ⬝ᵥ (u - v) = 2 * (u ⬝ᵥ u + v ⬝ᵥ v) := by
      simp only [add_dotProduct, dotProduct_add, sub_dotProduct, dotProduct_sub]
      rw [dotProduct_comm v u]; ring
    rw [e]
    have h1 := h (u + v)
    have h2 := h (u - v)
    calc |(u + v) ⬝ᵥ F *ᵥ (u + v) - (u - v) ⬝ᵥ F *ᵥ (u - v)|
        ≤ |(u + v) ⬝ᵥ F *ᵥ (u + v)| + |(u - v) ⬝ᵥ F *ᵥ (u - v)| := abs_sub _ _
      _ ≤ c * ((u + v) ⬝ᵥ (u + v)) + c * ((u - v) ⬝ᵥ (u - v)) := add_le_add h1 h2
      _ = 2 * c * (u ⬝ᵥ u + v ⬝ᵥ v) := by rw [← mul_add, e2]; ring
  set X := Real.sqrt (x ⬝ᵥ x) with hX
  set Y := Real.sqrt (y ⬝ᵥ y) with hY
  have hX0 : 0 ≤ X := Real.sqrt_nonneg _
  have hY0 : 0 ≤ Y := Real.sqrt_nonneg _
  have hX2 : X ^ 2 = x ⬝ᵥ x := Real.sq_sqrt (dot_self_nonneg'' x)
  have hY2 : Y ^ 2 = y ⬝ᵥ y := Real.sq_sqrt (dot_self_nonneg'' y)
  rcases hX0.eq_or_lt with hXz | hXp
  · have hx : x = 0 := dotProduct_self_eq_zero.1 (by rw [← hX2, ← hXz]; ring)
    subst hx
    rw [← hXz]
    simp
  rcases hY0.eq_or_lt with hYz | hYp
  · have hy : y = 0 := dotProduct_self_eq_zero.1 (by rw [← hY2, ← hYz]; ring)
    subst hy
    rw [← hYz]
    simp
  have k := key (Y • x) (X • y)
  simp only [Matrix.mulVec_smul, dotProduct_smul, smul_dotProduct, smul_eq_mul] at k
  rw [← hX2, ← hY2] at k
  have e : 4 * (X * (Y * (x ⬝ᵥ F *ᵥ y))) = (4 * (X * Y)) * (x ⬝ᵥ F *ᵥ y) := by ring
  rw [e, abs_mul, abs_of_pos (by positivity : (0 : ℝ) < 4 * (X * Y))] at k
  have e2 : 2 * c * (Y * (Y * X ^ 2) + X * (X * Y ^ 2)) = (4 * (X * Y)) * (c * (X * Y)) := by ring
  rw [e2] at k
  exact le_of_mul_le_mul_left k (by positivity)

/-- `v` restricted to the coordinates where `p` holds (zero elsewhere). -/
def restrictP (p : ι → Prop) [DecidablePred p] (v : ι → ℝ) : ι → ℝ := fun k => if p k then v k else 0

lemma restrictP_add_not (p : ι → Prop) [DecidablePred p] (v : ι → ℝ) :
    restrictP p v + restrictP (fun k => ¬ p k) v = v := by
  funext k; simp only [restrictP, Pi.add_apply]; split_ifs <;> simp_all

lemma restrictP_dot_not (p : ι → Prop) [DecidablePred p] (v w : ι → ℝ) :
    restrictP p v ⬝ᵥ restrictP (fun k => ¬ p k) w = 0 := by
  simp only [dotProduct, restrictP]
  exact Finset.sum_eq_zero fun k _ => by split_ifs <;> simp_all

lemma restrictP_dot (p : ι → Prop) [DecidablePred p] (v w : ι → ℝ) :
    restrictP p v ⬝ᵥ w = restrictP p v ⬝ᵥ restrictP p w := by
  simp only [dotProduct, restrictP]
  exact Finset.sum_congr rfl fun k _ => by split_ifs <;> simp

set_option maxHeartbeats 1000000 in
/-- **Lemma PR, deterministic core.** Let `B` have Gram matrix `G = BᵀB` with `|θᵀ(G - I)θ| ≤ 2δ θᵀθ`, `δ ≤ 1/8`,
and split the coordinates by `p` ("`A`") and `¬p` ("`J`"). If `h = Bθ`, `(Bᵀh)_k = 0` for `k ∈ A` and
`hᵀh = hᵀy`, then `‖h‖² ≤ (1 + 5δ)(‖s_J‖ + 3δ‖s_A‖)²` with `s = Bᵀy`. -/
theorem pr_core {m : ℕ} (B : Matrix (Fin m) ι ℝ) (p : ι → Prop) [DecidablePred p] [DecidableEq ι] {δ : ℝ}
    (hδ0 : 0 ≤ δ) (hδ : δ ≤ 1 / 8)
    (hG : ∀ θ : ι → ℝ, |θ ⬝ᵥ (Bᵀ * B - 1) *ᵥ θ| ≤ 2 * δ * (θ ⬝ᵥ θ))
    (y h : Fin m → ℝ) (θ : ι → ℝ) (hh : h = B *ᵥ θ) (horth : ∀ k, p k → (Bᵀ *ᵥ h) k = 0)
    (hhy : h ⬝ᵥ h = h ⬝ᵥ y) :
    h ⬝ᵥ h ≤ (1 + 5 * δ) *
      (Real.sqrt (restrictP (fun k => ¬ p k) (Bᵀ *ᵥ y) ⬝ᵥ restrictP (fun k => ¬ p k) (Bᵀ *ᵥ y)) +
        3 * δ * Real.sqrt (restrictP p (Bᵀ *ᵥ y) ⬝ᵥ restrictP p (Bᵀ *ᵥ y))) ^ 2 := by
  set F := Bᵀ * B - 1 with hFdef
  have hFs : Fᵀ = F := by
    rw [hFdef, Matrix.transpose_sub, Matrix.transpose_mul, Matrix.transpose_transpose, Matrix.transpose_one]
  have hbil := bilin_le_of_quad hFs hG
  set s := Bᵀ *ᵥ y with hs
  set θA := restrictP p θ with hθA
  set θJ := restrictP (fun k => ¬ p k) θ with hθJ
  set sA := restrictP p s with hsA
  set sJ := restrictP (fun k => ¬ p k) s with hsJ
  have hθsplit : θ = θA + θJ := (restrictP_add_not p θ).symm
  have hAJ : θA ⬝ᵥ θJ = 0 := restrictP_dot_not p θ θ
  have hJA : θJ ⬝ᵥ θA = 0 := by rw [dotProduct_comm]; exact hAJ
  -- `Gθ = Bᵀ h` and the Gram identities
  have hGθ : (Bᵀ * B) *ᵥ θ = Bᵀ *ᵥ h := by rw [hh, Matrix.mulVec_mulVec]
  have hquadG : ∀ u v : ι → ℝ, u ⬝ᵥ (Bᵀ * B) *ᵥ v = u ⬝ᵥ F *ᵥ v + u ⬝ᵥ v := by
    intro u v
    rw [hFdef, Matrix.sub_mulVec, dotProduct_sub, Matrix.one_mulVec]; ring
  have hhh : h ⬝ᵥ h = θ ⬝ᵥ (Bᵀ * B) *ᵥ θ := by
    rw [hh, ← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec θ, Matrix.vecMul_transpose]
  -- the constraint: `θ_Aᵀ G θ = 0`
  have hcon : θA ⬝ᵥ (Bᵀ * B) *ᵥ θ = 0 := by
    rw [hGθ]
    simp only [dotProduct, hθA, restrictP]
    exact Finset.sum_eq_zero fun k _ => by
      split_ifs with hk
      · rw [horth k hk, mul_zero]
      · rw [zero_mul]
  rw [hθsplit, Matrix.mulVec_add, dotProduct_add] at hcon
  -- norms
  set tA := Real.sqrt (θA ⬝ᵥ θA) with htA
  set tJ := Real.sqrt (θJ ⬝ᵥ θJ) with htJ
  have htA0 : 0 ≤ tA := Real.sqrt_nonneg _
  have htJ0 : 0 ≤ tJ := Real.sqrt_nonneg _
  have htA2 : tA ^ 2 = θA ⬝ᵥ θA := Real.sq_sqrt (dot_self_nonneg'' _)
  have htJ2 : tJ ^ 2 = θJ ⬝ᵥ θJ := Real.sq_sqrt (dot_self_nonneg'' _)
  set nA := Real.sqrt (sA ⬝ᵥ sA) with hnA
  set nJ := Real.sqrt (sJ ⬝ᵥ sJ) with hnJ
  have hnA0 : 0 ≤ nA := Real.sqrt_nonneg _
  have hnJ0 : 0 ≤ nJ := Real.sqrt_nonneg _
  -- `(1 - 2δ) ‖θ_A‖² ≤ 2δ ‖θ_A‖ ‖θ_J‖`
  have hAA : θA ⬝ᵥ (Bᵀ * B) *ᵥ θA = θA ⬝ᵥ F *ᵥ θA + tA ^ 2 := by rw [hquadG, ← htA2]
  have hAJ' : θA ⬝ᵥ (Bᵀ * B) *ᵥ θJ = θA ⬝ᵥ F *ᵥ θJ := by rw [hquadG, hAJ, add_zero]
  have hcon' : θA ⬝ᵥ F *ᵥ θA + tA ^ 2 + θA ⬝ᵥ F *ᵥ θJ = 0 := by
    have h0 : θA ⬝ᵥ (Bᵀ * B) *ᵥ θA + θA ⬝ᵥ (Bᵀ * B) *ᵥ θJ = 0 := hcon
    rw [hAA, hAJ'] at h0; exact h0
  have hFA := hG θA
  rw [← htA2] at hFA
  have hFAJ := hbil θA θJ
  rw [← htA, ← htJ] at hFAJ
  have hA_le : tA ≤ 3 * δ * tJ := by
    have h1 : (1 - 2 * δ) * tA ^ 2 ≤ 2 * δ * (tA * tJ) := by
      linarith [hcon', (abs_le.1 hFA).1, (abs_le.1 hFAJ).1]
    rcases htA0.eq_or_lt with hz | hp
    · rw [← hz]; positivity
    · have h2 : (1 - 2 * δ) * tA ≤ 2 * δ * tJ := by
        by_contra hc
        push_neg at hc
        have := mul_lt_mul_of_pos_left hc hp
        linarith
      have h3 : 0 ≤ (1 - 2 * δ) * (3 * δ * tJ - tA) := by
        have hq : δ * (δ * tJ) ≤ (1 / 8) * (δ * tJ) :=
          mul_le_mul_of_nonneg_right hδ (mul_nonneg hδ0 htJ0)
        linarith [hq, h2, mul_nonneg hδ0 htJ0]
      by_contra hc
      push_neg at hc
      have : (1 - 2 * δ) * (3 * δ * tJ - tA) < 0 :=
        mul_neg_of_pos_of_neg (by linarith) (by linarith)
      linarith
  -- `(1 - 2δ) ‖θ_J‖² ≤ ‖h‖²`
  have hθθ : θ ⬝ᵥ θ = tA ^ 2 + tJ ^ 2 := by
    rw [hθsplit, add_dotProduct, dotProduct_add, dotProduct_add, hAJ, hJA, ← htA2, ← htJ2]; ring
  have hlow : (1 - 2 * δ) * tJ ^ 2 ≤ h ⬝ᵥ h := by
    rw [hhh, hquadG]
    have := (abs_le.1 (hG θ)).1
    rw [hθθ] at this ⊢
    linarith [mul_nonneg (by linarith : (0 : ℝ) ≤ 1 - 2 * δ) (sq_nonneg tA)]
  -- `‖h‖² = hᵀy = θᵀs ≤ ‖θ_J‖ (‖s_J‖ + 3δ ‖s_A‖)`
  have hhs : h ⬝ᵥ y = θ ⬝ᵥ s := by
    rw [hh, hs, Matrix.dotProduct_mulVec θ, Matrix.vecMul_transpose]
  have hup : h ⬝ᵥ h ≤ tJ * (nJ + 3 * δ * nA) := by
    rw [hhy, hhs, hθsplit, add_dotProduct]
    have e1 : θA ⬝ᵥ s = θA ⬝ᵥ sA := restrictP_dot p θ s
    have e2 : θJ ⬝ᵥ s = θJ ⬝ᵥ sJ := restrictP_dot (fun k => ¬ p k) θ s
    rw [e1, e2]
    have c1 := (le_abs_self _).trans (abs_dot_le' θA sA)
    have c2 := (le_abs_self _).trans (abs_dot_le' θJ sJ)
    rw [← htA, ← hnA] at c1
    rw [← htJ, ← hnJ] at c2
    have : tA * nA ≤ 3 * δ * tJ * nA := mul_le_mul_of_nonneg_right hA_le hnA0
    linarith
  -- conclude
  set H := h ⬝ᵥ h with hH
  have hH0 : 0 ≤ H := dot_self_nonneg'' h
  set Kc := nJ + 3 * δ * nA with hKc
  have hK0 : 0 ≤ Kc := by positivity
  have h12 : 0 < 1 - 2 * δ := by linarith
  rcases hH0.eq_or_lt with hz | hp
  · rw [← hz]; positivity
  · have hmain : (1 - 2 * δ) * H ≤ Kc ^ 2 := by
      have h1 : H ^ 2 ≤ tJ ^ 2 * Kc ^ 2 := by
        have := mul_le_mul hup hup hH0 (by positivity)
        linarith
      have h1' : (1 - 2 * δ) * H ^ 2 ≤ (1 - 2 * δ) * (tJ ^ 2 * Kc ^ 2) :=
        mul_le_mul_of_nonneg_left h1 h12.le
      have h2' : (1 - 2 * δ) * tJ ^ 2 * Kc ^ 2 ≤ H * Kc ^ 2 :=
        mul_le_mul_of_nonneg_right hlow (sq_nonneg Kc)
      have h2 : (1 - 2 * δ) * H * H ≤ Kc ^ 2 * H := by linarith
      exact le_of_mul_le_mul_right h2 hp
    have h3 : Kc ^ 2 ≤ (1 + 5 * δ) * (1 - 2 * δ) * Kc ^ 2 := by
      have h4 : 1 ≤ (1 + 5 * δ) * (1 - 2 * δ) := by
        have := mul_nonneg hδ0 (by linarith : (0 : ℝ) ≤ 3 - 10 * δ)
        linarith
      have := mul_le_mul_of_nonneg_right h4 (sq_nonneg Kc)
      linarith
    have : (1 - 2 * δ) * H ≤ (1 - 2 * δ) * ((1 + 5 * δ) * Kc ^ 2) := by linarith
    exact le_of_mul_le_mul_left this h12

end PRcore

/-! ## §1.4 Lemma PR: sample projections through population-whitened scores -/

section PRglue

variable {tr : TruthSeq} {n : ℕ}

/-- The residual vector `ε_i = y_i - α - x_iᵀβ` of a data set. -/
def resVec (D : Data n (tr.p n)) : Fin n → ℝ := fun i => candRes tr n (D i)

/-- `ε̄ = n⁻¹ Σ ε_i`. -/
def resBar (D : Data n (tr.p n)) : ℝ := (n : ℝ)⁻¹ * ∑ i, resVec D i

/-- The centred residual vector `Cε = (ε_i - ε̄)_i`. -/
def resC (D : Data n (tr.p n)) : Fin n → ℝ := fun i => resVec D i - resBar D

/-- `B = n^{-1/2} C V`, the centred and scaled block matrix (`Ĝ = BᵀB`, `s = Bᵀ Cε`). -/
def blockB {d : ℕ} {Dset : Finset (Fin (tr.p n))} (Λ : Matrix (Fin d) Dset ℝ) (D : Data n (tr.p n)) :
    Matrix (Fin n) (Fin d) ℝ :=
  Matrix.of fun i k => (Real.sqrt n)⁻¹ * (blockRow Λ D i k - blockMean Λ D k)

lemma blockB_gram (hn : 1 ≤ n) {d : ℕ} {Dset : Finset (Fin (tr.p n))} (Λ : Matrix (Fin d) Dset ℝ)
    (D : Data n (tr.p n)) : (blockB Λ D)ᵀ * blockB Λ D = blockGhat Λ D := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hs : (Real.sqrt n)⁻¹ * (Real.sqrt n)⁻¹ = (n : ℝ)⁻¹ := by
    rw [← mul_inv, Real.mul_self_sqrt hn0.le]
  ext k l
  simp only [blockB, blockGhat, Matrix.mul_apply, Matrix.transpose_apply, Matrix.of_apply, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [← hs]; ring

lemma blockB_tr_resC (hn : 1 ≤ n) {d : ℕ} {Dset : Finset (Fin (tr.p n))} (Λ : Matrix (Fin d) Dset ℝ)
    (D : Data n (tr.p n)) :
    (blockB Λ D)ᵀ *ᵥ resC D =
      fun k => scoreSum tr n d Dset Λ D k - Real.sqrt n * resBar D * blockMean Λ D k := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have ht0 : 0 < Real.sqrt (n : ℝ) := Real.sqrt_pos.2 hn0
  have htn : Real.sqrt (n : ℝ) ^ 2 = n := Real.sq_sqrt hn0.le
  funext k
  set v : Fin n → ℝ := fun i => blockRow Λ D i k with hv
  set e : Fin n → ℝ := resVec D with he
  have hW : scoreSum tr n d Dset Λ D k = (Real.sqrt n)⁻¹ * ∑ i, v i * e i := rfl
  have hm : blockMean Λ D k = (n : ℝ)⁻¹ * ∑ i, v i := rfl
  have hb : resBar D = (n : ℝ)⁻¹ * ∑ i, e i := rfl
  simp only [Matrix.mulVec, dotProduct, Matrix.transpose_apply, blockB, Matrix.of_apply, resC]
  rw [hW, hm, hb]
  set a := (n : ℝ)⁻¹ * ∑ i, v i
  set b := (n : ℝ)⁻¹ * ∑ i, e i
  have e1 : ∀ i, (Real.sqrt n)⁻¹ * (v i - a) * (e i - b) =
      (Real.sqrt n)⁻¹ * (v i * e i) - (Real.sqrt n)⁻¹ * b * v i - (Real.sqrt n)⁻¹ * a * e i +
        (Real.sqrt n)⁻¹ * a * b := fun i => by ring
  have e1' : ∀ i, (Real.sqrt n)⁻¹ * (blockRow Λ D i k - a) * (resVec D i - b) =
      (Real.sqrt n)⁻¹ * (v i - a) * (e i - b) := fun i => rfl
  simp_rw [e1', e1]
  rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum,
    ← Finset.mul_sum, ← Finset.mul_sum, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  have hva : ∑ i, v i = n * a := by simp only [a]; field_simp
  have heb : ∑ i, e i = n * b := by simp only [b]; field_simp
  rw [hva, heb]
  field_simp
  rw [htn]
  ring

lemma blockRow_eq {d : ℕ} {Dset : Finset (Fin (tr.p n))} (Λ : Matrix (Fin d) Dset ℝ) (D : Data n (tr.p n))
    (i : Fin n) (k : Fin d) : blockRow Λ D i k = ∑ c, Λ k c * tr.zeta n c.1 (D i).1 := rfl

lemma blockMean_eq {d : ℕ} {Dset : Finset (Fin (tr.p n))} (Λ : Matrix (Fin d) Dset ℝ) (D : Data n (tr.p n))
    (k : Fin d) : blockMean Λ D k = ∑ c, Λ k c * ((n : ℝ)⁻¹ * ∑ i, tr.zeta n c.1 (D i).1) := by
  unfold blockMean
  simp_rw [blockRow_eq]
  rw [Finset.sum_comm, Finset.mul_sum]
  refine Finset.sum_congr rfl fun c _ => ?_
  rw [← Finset.mul_sum]; ring

/-- `ζ_{ic} - ζ̄_c = X_{ic} ŝ_c / sd_c` (`X = Xmat D`, `ŝ_c = dcol D c ≠ 0`). -/
lemma zeta_sub_mean (hn : 1 ≤ n) (D : Data n (tr.p n)) (c : Fin (tr.p n)) (hd : dcol D c ≠ 0)
    (hs : tr.sd n c ≠ 0) (i : Fin n) :
    tr.zeta n c (D i).1 - (n : ℝ)⁻¹ * ∑ i', tr.zeta n c (D i').1 = Xmat D i c * dcol D c / tr.sd n c := by
  have hn0 : (n : ℝ) ≠ 0 := by positivity
  have hzbar : (n : ℝ)⁻¹ * ∑ i', tr.zeta n c (D i').1 = (xbar D c - tr.mean n c) / tr.sd n c := by
    have hx : xbar D c = (∑ i', (D i').1 c) / (n : ℝ) := rfl
    have hz : ∀ i' : Fin n, tr.zeta n c (D i').1 = ((D i').1 c - tr.mean n c) / tr.sd n c :=
      fun i' => rfl
    simp only [hz]
    rw [hx, ← Finset.sum_div, Finset.sum_sub_distrib]
    have hc : ∑ _i' : Fin n, tr.mean n c = n * tr.mean n c := by simp
    rw [hc]
    field_simp
    try ring
  have hX : Xmat D i c = ((D i).1 c - xbar D c) / dcol D c := rfl
  have hzi : tr.zeta n c (D i).1 = ((D i).1 c - tr.mean n c) / tr.sd n c := rfl
  rw [hzbar, hX, hzi, div_mul_cancel₀ _ hd]
  ring

/-- `Mt` with `B = X_D Mt`: `Mt_{ck} = n^{-1/2} (ŝ_c / sd_c) Λ_{kc}`. -/
def prMt {d : ℕ} {Dset : Finset (Fin (tr.p n))} (Λ : Matrix (Fin d) Dset ℝ) (D : Data n (tr.p n)) :
    Matrix ↥Dset (Fin d) ℝ :=
  Matrix.of fun c k => (Real.sqrt n)⁻¹ * (dcol D c.1 / tr.sd n c.1) * Λ k c

/-- `N` with `X_D = B N`: `N_{kc} = n^{1/2} (Λ Corr(x_D))_{kc} sd_c / ŝ_c`. -/
def prN {d : ℕ} {Dset : Finset (Fin (tr.p n))} (Λ : Matrix (Fin d) Dset ℝ) (D : Data n (tr.p n)) :
    Matrix (Fin d) ↥Dset ℝ :=
  Matrix.of fun k c => Real.sqrt n * (Λ * corrMat tr n Dset) k c * (tr.sd n c.1 / dcol D c.1)

lemma blockB_eq_X (hn : 1 ≤ n) {d : ℕ} {Dset : Finset (Fin (tr.p n))} (Λ : Matrix (Fin d) Dset ℝ)
    (D : Data n (tr.p n)) (hd : ∀ c, dcol D c ≠ 0) (hs : ∀ c, tr.sd n c ≠ 0) :
    blockB Λ D = colSub (Xmat D) Dset * prMt Λ D := by
  ext i k
  simp only [blockB, prMt, colSub, Matrix.mul_apply, Matrix.submatrix_apply, id, Matrix.of_apply]
  rw [blockRow_eq, blockMean_eq, ← Finset.sum_sub_distrib, Finset.mul_sum]
  refine Finset.sum_congr rfl fun c _ => ?_
  rw [← mul_sub, zeta_sub_mean hn D c.1 (hd c.1) (hs c.1) i]
  unfold Xmat
  simp only [Matrix.of_apply]
  ring

lemma prMt_mul_prN {d : ℕ} {Dset : Finset (Fin (tr.p n))} {Λ : Matrix (Fin d) Dset ℝ}
    (hn : 1 ≤ n) (hΛ : IsWhitenedBlock tr n d Dset Λ) (e : Fin d ≃ Dset) (D : Data n (tr.p n))
    (hd : ∀ c, dcol D c ≠ 0) (hs : ∀ c, tr.sd n c ≠ 0) : prMt Λ D * prN Λ D = 1 := by
  classical
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have ht0 : Real.sqrt (n : ℝ) ≠ 0 := (Real.sqrt_pos.2 hn0).ne'
  have hinv := whitened_left_inv hΛ e
  ext c c'
  have h1 := congrFun (congrFun hinv c) c'
  simp only [Matrix.mul_apply, Matrix.transpose_apply] at h1
  simp only [prMt, prN, Matrix.mul_apply, Matrix.of_apply]
  have e1 : ∀ k, (Real.sqrt n)⁻¹ * (dcol D c.1 / tr.sd n c.1) * Λ k c *
      (Real.sqrt n * (∑ x, Λ k x * corrMat tr n Dset x c') * (tr.sd n c'.1 / dcol D c'.1)) =
      ((dcol D c.1 / tr.sd n c.1) * (tr.sd n c'.1 / dcol D c'.1)) *
        (Λ k c * ∑ x, Λ k x * corrMat tr n Dset x c') := by
    intro k; field_simp
  simp_rw [e1]
  rw [← Finset.mul_sum, h1]
  by_cases hcc : c = c'
  · subst hcc; simp only [Matrix.one_apply_eq, mul_one]; field_simp [hd c.1, hs c.1]
  · simp [Matrix.one_apply_ne hcc]

lemma X_eq_blockB_mul (hn : 1 ≤ n) {d : ℕ} {Dset : Finset (Fin (tr.p n))} {Λ : Matrix (Fin d) Dset ℝ}
    (hΛ : IsWhitenedBlock tr n d Dset Λ) (e : Fin d ≃ Dset) (D : Data n (tr.p n))
    (hd : ∀ c, dcol D c ≠ 0) (hs : ∀ c, tr.sd n c ≠ 0) :
    colSub (Xmat D) Dset = blockB Λ D * prN Λ D := by
  rw [blockB_eq_X hn Λ D hd hs, Matrix.mul_assoc, prMt_mul_prN hn hΛ e D hd hs, Matrix.mul_one]

/-- `‖a - c b‖ ≤ ‖a‖ + |c| ‖b‖`. -/
lemma norm_sub_smul_le {ι : Type*} [Fintype ι] (a b : ι → ℝ) (c : ℝ) :
    Real.sqrt ((a - c • b) ⬝ᵥ (a - c • b)) ≤ Real.sqrt (a ⬝ᵥ a) + |c| * Real.sqrt (b ⬝ᵥ b) := by
  have ha := Real.sq_sqrt (dot_self_nonneg'' a)
  have hb := Real.sq_sqrt (dot_self_nonneg'' b)
  have hab := abs_dot_le' a b
  rw [Real.sqrt_le_left (by positivity)]
  have e : (a - c • b) ⬝ᵥ (a - c • b) = a ⬝ᵥ a - 2 * c * (a ⬝ᵥ b) + c ^ 2 * (b ⬝ᵥ b) := by
    simp only [sub_dotProduct, dotProduct_sub, smul_dotProduct, dotProduct_smul, smul_eq_mul]
    rw [dotProduct_comm b a]; ring
  rw [e]
  have h2 : -(2 * c * (a ⬝ᵥ b)) ≤ 2 * |c| * (Real.sqrt (a ⬝ᵥ a) * Real.sqrt (b ⬝ᵥ b)) := by
    have := neg_abs_le (2 * c * (a ⬝ᵥ b))
    rw [abs_mul, abs_mul, abs_two] at this
    have h3 : |c| * |a ⬝ᵥ b| ≤ |c| * (Real.sqrt (a ⬝ᵥ a) * Real.sqrt (b ⬝ᵥ b)) :=
      mul_le_mul_of_nonneg_left hab (abs_nonneg c)
    linarith
  have hc2 : c ^ 2 = |c| ^ 2 := (sq_abs c).symm
  nlinarith [Real.sqrt_nonneg (a ⬝ᵥ a), Real.sqrt_nonneg (b ⬝ᵥ b)]

lemma restrictP_norm_le {ι : Type*} [Fintype ι] (p : ι → Prop) [DecidablePred p] (v : ι → ℝ) :
    Real.sqrt (restrictP p v ⬝ᵥ restrictP p v) ≤ Real.sqrt (v ⬝ᵥ v) := by
  apply Real.sqrt_le_sqrt
  simp only [dotProduct, restrictP]
  exact Finset.sum_le_sum fun k _ => by split_ifs <;> simp [mul_self_nonneg]

lemma restrictP_sub_smul {ι : Type*} (p : ι → Prop) [DecidablePred p] (a b : ι → ℝ) (c : ℝ) :
    restrictP p (a - c • b) = restrictP p a - c • restrictP p b := by
  funext k; simp only [restrictP, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]; split_ifs <;> ring

/-- The data-level input of `pr_core` for a full-dimension whitened block on `ℰ₃`: the Gram bound and
`‖s_S‖ ≤ ‖W_S‖ + δ √n |ε̄|` on any coordinate subset `S`. -/
lemma pr_block_bounds {q d : ℕ} {Dset : Finset (Fin (tr.p n))} {Λ : Matrix (Fin d) Dset ℝ} {δ : ℝ}
    {D : Data n (tr.p n)} (hn : 1 ≤ n) (hδ0 : 0 ≤ δ) (hδ1 : δ ≤ 1 / 8) (hE : EventE3 tr n q δ D)
    (hΛ : IsWhitenedBlock tr n d Dset Λ) (hDq : Dset.card ≤ q)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) :
    (∀ θ : Fin d → ℝ, |θ ⬝ᵥ ((blockB Λ D)ᵀ * blockB Λ D - 1) *ᵥ θ| ≤ 2 * δ * (θ ⬝ᵥ θ)) ∧
    ∀ (p : Fin d → Prop) [DecidablePred p],
      Real.sqrt (restrictP p ((blockB Λ D)ᵀ *ᵥ resC D) ⬝ᵥ restrictP p ((blockB Λ D)ᵀ *ᵥ resC D)) ≤
        Real.sqrt (restrictP p (scoreSum tr n d Dset Λ D) ⬝ᵥ restrictP p (scoreSum tr n d Dset Λ D)) +
          δ * (Real.sqrt n * |resBar D|) := by
  obtain ⟨-, hmean, hG⟩ := lemE3_i hn hδ0 hδ1 hE hΛ hDq hL2
  refine ⟨fun θ => by rw [blockB_gram hn]; exact hG θ, fun p _ => ?_⟩
  rw [blockB_tr_resC hn]
  have e : (fun k => scoreSum tr n d Dset Λ D k - Real.sqrt n * resBar D * blockMean Λ D k) =
      scoreSum tr n d Dset Λ D - (Real.sqrt n * resBar D) • blockMean Λ D := by
    funext k; simp [Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
  rw [e, restrictP_sub_smul]
  refine (norm_sub_smul_le _ _ _).trans ?_
  have hvb : Real.sqrt (restrictP p (blockMean Λ D) ⬝ᵥ restrictP p (blockMean Λ D)) ≤ δ := by
    refine (restrictP_norm_le p _).trans ?_
    rw [Real.sqrt_le_left hδ0]; exact hmean
  have hc : |Real.sqrt n * resBar D| = Real.sqrt n * |resBar D| := by
    rw [abs_mul, abs_of_nonneg (Real.sqrt_nonneg _)]
  rw [hc]
  have : Real.sqrt n * |resBar D| * Real.sqrt (restrictP p (blockMean Λ D) ⬝ᵥ restrictP p (blockMean Λ D)) ≤
      Real.sqrt n * |resBar D| * δ := mul_le_mul_of_nonneg_left hvb (by positivity)
  linarith

/-- **Lemma PR, second display** (`A4:lemPR`): on `ℰ₃` with `δ ≤ 1/8` and `|D| ≤ q`,
`‖P_D e‖² ≤ (1 + 5δ)(‖W_D‖ + δ √n |ε̄|)²`, where `P_D e` is the projection of `Cε` on `col(X_D)` and
`W_D` the score sum of `u_D`. -/
theorem lemPR_full (hPD : CorrPosDefHyp tr) {q : ℕ} {δ : ℝ} {D : Data n (tr.p n)} (hn : 3 ≤ n) (hq : 1 ≤ q)
    (hδ0 : 0 ≤ δ) (hδ1 : δ ≤ 1 / 8) (hE : EventE3 tr n q δ D)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) (hvar : ∀ j, 0 < tr.var n j)
    {Dset : Finset (Fin (tr.p n))} (hDq : Dset.card ≤ q) :
    (colProj (colSub (Xmat D) Dset) *ᵥ resC D) ⬝ᵥ (colProj (colSub (Xmat D) Dset) *ᵥ resC D) ≤
      (1 + 5 * δ) * (Real.sqrt (scoreSum tr n _ Dset (uBlock tr n Dset) D ⬝ᵥ
          scoreSum tr n _ Dset (uBlock tr n Dset) D) + δ * (Real.sqrt n * |resBar D|)) ^ 2 := by
  classical
  have hn1 : 1 ≤ n := by omega
  obtain ⟨hE1, -, -⟩ := lemE3_ii_events hn hq hδ0 hδ1 hE hL2 hvar
  have hsd : ∀ c, tr.sd n c ≠ 0 := fun c => (Real.sqrt_pos.2 (hvar c)).ne'
  have hd : ∀ c, dcol D c ≠ 0 := by
    intro c h0
    have := (hE1 c).1
    rw [h0] at this
    have : 0 < tr.sd n c ^ 2 := by have := hsd c; positivity
    linarith
  set Λ := uBlock tr n Dset with hΛdef
  have hΛ : IsWhitenedBlock tr n Dset.card Dset Λ := uBlock_whitened (hPD n Dset)
  set B := blockB Λ D with hB
  set X := colSub (Xmat D) Dset with hX
  have hXB : X = B * prN Λ D := X_eq_blockB_mul hn1 hΛ Dset.equivFin.symm D hd hsd
  obtain ⟨hG, hs⟩ := pr_block_bounds hn1 hδ0 hδ1 hE hΛ hDq hL2
  set y := resC D with hy
  set h := colProj X *ᵥ y with hh
  obtain ⟨θ1, hθ1⟩ := colProj_mulVec_mem X y
  have hhB : h = B *ᵥ (prN Λ D *ᵥ θ1) := by rw [hh, hθ1, hXB, Matrix.mulVec_mulVec]
  have hhy : h ⬝ᵥ h = h ⬝ᵥ y := by rw [hh, ← dot_colProj, dotProduct_comm]
  have hcore := pr_core B (fun _ => False) hδ0 hδ1 hG y h _ hhB (fun k hk => hk.elim) hhy
  have e1 : restrictP (fun _ : Fin Dset.card => ¬ False) (Bᵀ *ᵥ y) = Bᵀ *ᵥ y := by
    funext k; simp [restrictP]
  have e2 : restrictP (fun _ : Fin Dset.card => False) (Bᵀ *ᵥ y) = 0 := by
    funext k; simp [restrictP]
  rw [e1, e2, dotProduct_zero, Real.sqrt_zero, mul_zero, add_zero] at hcore
  refine hcore.trans ?_
  have h5 : 0 ≤ 1 + 5 * δ := by linarith
  refine mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (Real.sqrt_nonneg _) ?_ 2) h5
  have := hs (fun _ => ¬ False)
  have e3 : restrictP (fun _ : Fin Dset.card => ¬ False) (scoreSum tr n _ Dset Λ D) = scoreSum tr n _ Dset Λ D := by
    funext k; simp [restrictP]
  rw [e1, e3] at this
  exact this


lemma eval_stack_left {Aset Dset : Finset (Fin (tr.p n))} (hAD : Aset ⊆ Dset) (x : Fin (tr.p n) → ℝ)
    (i : Fin Aset.card) :
    evalBlock tr n _ Dset (stackBlock tr n hAD) x (Fin.castAdd _ i) = evalBlock tr n _ Aset (uBlock tr n Aset) x i := by
  have e : evalBlock tr n _ Dset (stackBlock tr n hAD) x (Fin.castAdd _ i) =
      stackBlock tr n hAD (Fin.castAdd _ i) ⬝ᵥ (fun c : ↥Dset => tr.zeta n c.1 x) := rfl
  rw [e, stackBlock_left, padVec_dot (inclSub_injective hAD)]
  rfl

lemma eval_stack_right {Aset Dset : Finset (Fin (tr.p n))} (hAD : Aset ⊆ Dset) (x : Fin (tr.p n) → ℝ)
    (j : Fin (Dset \ Aset).card) :
    evalBlock tr n _ Dset (stackBlock tr n hAD) x (Fin.natAdd _ j) =
      evalBlock tr n _ Dset (uCondBlock tr n Aset Dset) x j := by
  have e : evalBlock tr n _ Dset (stackBlock tr n hAD) x (Fin.natAdd _ j) =
      stackBlock tr n hAD (Fin.natAdd _ j) ⬝ᵥ (fun c : ↥Dset => tr.zeta n c.1 x) := rfl
  rw [e, stackBlock_right]
  rfl

lemma prMt_stack_col {Aset Dset : Finset (Fin (tr.p n))} (hAD : Aset ⊆ Dset) (D : Data n (tr.p n))
    (i : Fin Aset.card) :
    (fun c => prMt (stackBlock tr n hAD) D c (Fin.castAdd _ i)) =
      padVec (inclSub hAD) (fun a => (Real.sqrt n)⁻¹ * (dcol D a.1 / tr.sd n a.1) * uBlock tr n Aset i a) := by
  funext c
  simp only [prMt, Matrix.of_apply, stackBlock_left]
  by_cases hc : c.1 ∈ Aset
  · have hce : c = inclSub hAD ⟨c.1, hc⟩ := Subtype.ext rfl
    rw [hce, padVec_apply (inclSub_injective hAD), padVec_apply (inclSub_injective hAD)]
    rfl
  · have hnot : c ∉ Set.range (inclSub hAD) := by
      rintro ⟨a, rfl⟩; exact hc a.2
    rw [padVec_apply_of_notMem _ hnot, padVec_apply_of_notMem _ hnot, mul_zero]

set_option maxHeartbeats 1000000 in
/-- **Lemma PR, first display** (`A4:lemPR`): on `ℰ₃` with `δ ≤ 1/8`, `A ⊆ D`, `|D| ≤ q`:
`‖(P_D - P_A) e‖² ≤ (1 + 5δ)(‖W_{D|A}‖ + 3δ ‖W_A‖ + 2δ √n |ε̄|)²`, where `P_S e` is the projection of `Cε` on
`col(X_S)`, `W_A` the score sum of `u_A` and `W_{D|A}` that of `u_{D|A}`. -/
theorem lemPR (hPD : CorrPosDefHyp tr) {q : ℕ} {δ : ℝ} {D : Data n (tr.p n)} (hn : 3 ≤ n) (hq : 1 ≤ q)
    (hδ0 : 0 ≤ δ) (hδ1 : δ ≤ 1 / 8) (hE : EventE3 tr n q δ D)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) (hvar : ∀ j, 0 < tr.var n j)
    {Aset Dset : Finset (Fin (tr.p n))} (hAD : Aset ⊆ Dset) (hDq : Dset.card ≤ q) :
    (colProj (colSub (Xmat D) Dset) *ᵥ resC D - colProj (colSub (Xmat D) Aset) *ᵥ resC D) ⬝ᵥ
        (colProj (colSub (Xmat D) Dset) *ᵥ resC D - colProj (colSub (Xmat D) Aset) *ᵥ resC D) ≤
      (1 + 5 * δ) * (Real.sqrt (scoreSum tr n _ Dset (uCondBlock tr n Aset Dset) D ⬝ᵥ
          scoreSum tr n _ Dset (uCondBlock tr n Aset Dset) D) +
        3 * δ * Real.sqrt (scoreSum tr n _ Aset (uBlock tr n Aset) D ⬝ᵥ scoreSum tr n _ Aset (uBlock tr n Aset) D) +
        2 * δ * (Real.sqrt n * |resBar D|)) ^ 2 := by
  classical
  have hn1 : 1 ≤ n := by omega
  obtain ⟨hE1, -, -⟩ := lemE3_ii_events hn hq hδ0 hδ1 hE hL2 hvar
  have hsd : ∀ c, tr.sd n c ≠ 0 := fun c => (Real.sqrt_pos.2 (hvar c)).ne'
  have hd : ∀ c, dcol D c ≠ 0 := by
    intro c h0
    have := (hE1 c).1
    rw [h0] at this
    have : 0 < tr.sd n c ^ 2 := by have := hsd c; positivity
    linarith
  set a := Aset.card with ha
  set b := (Dset \ Aset).card with hb
  have hcard : a + b = Dset.card := by rw [ha, hb, add_comm, Finset.card_sdiff_add_card_eq_card hAD]
  set Λ := stackBlock tr n hAD with hΛdef
  have hΛ : IsWhitenedBlock tr n (a + b) Dset Λ := stackBlock_whitened hAD hPD
  have e : Fin (a + b) ≃ ↥Dset := (finCongr hcard).trans Dset.equivFin.symm
  set B := blockB Λ D with hB
  set XD := colSub (Xmat D) Dset with hXD
  set XA := colSub (Xmat D) Aset with hXA
  have hXB : XD = B * prN Λ D := X_eq_blockB_mul hn1 hΛ e D hd hsd
  have hBX : B = XD * prMt Λ D := blockB_eq_X hn1 Λ D hd hsd
  obtain ⟨hG, hs⟩ := pr_block_bounds hn1 hδ0 hδ1 hE hΛ hDq hL2
  set y := resC D with hy
  set hD' := colProj XD *ᵥ y with hhD
  set hA' := colProj XA *ᵥ y with hhA
  obtain ⟨θ1, hθ1⟩ := colProj_mulVec_mem XD y
  obtain ⟨θ2, hθ2⟩ := colProj_mulVec_mem XA y
  have hXApad : ∀ φ, XA *ᵥ φ = XD *ᵥ padVec (inclSub hAD) φ := by
    intro φ; rw [pad_mulVec (inclSub_injective hAD)]; rfl
  set h := hD' - hA' with hh
  have hhB : h = B *ᵥ (prN Λ D *ᵥ (θ1 - padVec (inclSub hAD) θ2)) := by
    rw [hh, hhD, hhA, hθ1, hθ2, hXApad, ← Matrix.mulVec_sub, hXB, Matrix.mulVec_mulVec]
  have horthA : ∀ φ, h ⬝ᵥ (XA *ᵥ φ) = 0 := by
    intro φ
    have e1 : h = (y - hA') - (y - hD') := by rw [hh]; abel
    rw [e1, hhA, hhD, sub_dotProduct, colProj_orth XA y φ, hXApad, colProj_orth XD y]
    ring
  set p : Fin (a + b) → Prop := fun k => (k : ℕ) < a with hp
  have horth : ∀ k, p k → (Bᵀ *ᵥ h) k = 0 := by
    intro k hk
    have hk' : Fin.castAdd b ⟨k.1, hk⟩ = k := Fin.ext rfl
    rw [← hk']
    have e2 : (Bᵀ *ᵥ h) (Fin.castAdd b ⟨k.1, hk⟩) =
        (XD *ᵥ fun c => prMt Λ D c (Fin.castAdd b ⟨k.1, hk⟩)) ⬝ᵥ h := by
      rw [hBX]
      simp only [Matrix.mulVec, dotProduct, Matrix.mul_apply, Matrix.transpose_apply]
    rw [e2, hΛdef, prMt_stack_col hAD D, ← hXApad, dotProduct_comm]
    exact horthA _
  have hhy : h ⬝ᵥ h = h ⬝ᵥ y := by
    have hhX : h = XD *ᵥ (θ1 - padVec (inclSub hAD) θ2) := by
      rw [hh, hhD, hhA, hθ1, hθ2, hXApad, ← Matrix.mulVec_sub]
    have e3 : h ⬝ᵥ (y - hD') = 0 := by
      rw [dotProduct_comm, hhX, hhD]
      exact colProj_orth XD y _
    have e4 : h ⬝ᵥ hA' = 0 := by rw [hhA, hθ2]; exact horthA θ2
    have e5 : y = (y - hD') + hA' + h := by rw [hh]; abel
    conv_rhs => rw [e5]
    rw [dotProduct_add, dotProduct_add, e3, e4]; ring
  have hcore := pr_core B p hδ0 hδ1 hG y h _ hhB horth hhy
  refine hcore.trans ?_
  -- the score sums of the stacked block
  set Wst := scoreSum tr n _ Dset Λ D with hWst
  set WA := scoreSum tr n _ Aset (uBlock tr n Aset) D with hWA
  set WDA := scoreSum tr n _ Dset (uCondBlock tr n Aset Dset) D with hWDA
  have hWl : ∀ i, Wst (Fin.castAdd b i) = WA i := by
    intro i
    simp only [hWst, hWA, scoreSum, hΛdef]
    congr 1
    refine Finset.sum_congr rfl fun k _ => ?_
    exact congrArg (fun z => z * candRes tr n (D k)) (eval_stack_left hAD (D k).1 i)
  have hWr : ∀ j, Wst (Fin.natAdd a j) = WDA j := by
    intro j
    simp only [hWst, hWDA, scoreSum, hΛdef]
    congr 1
    refine Finset.sum_congr rfl fun k _ => ?_
    exact congrArg (fun z => z * candRes tr n (D k)) (eval_stack_right hAD (D k).1 j)
  have hnA : restrictP p Wst ⬝ᵥ restrictP p Wst = WA ⬝ᵥ WA := by
    simp only [dotProduct, restrictP, hp]
    rw [Fin.sum_univ_add, Finset.sum_eq_zero (s := Finset.univ) (f := fun j : Fin b =>
      (if ((Fin.natAdd a j : Fin (a + b)) : ℕ) < a then Wst (Fin.natAdd a j) else 0) *
      (if ((Fin.natAdd a j : Fin (a + b)) : ℕ) < a then Wst (Fin.natAdd a j) else 0)), add_zero]
    · refine Finset.sum_congr rfl fun i _ => ?_
      simp [hWl]
    · intro j _
      simp
  have hnJ : restrictP (fun k => ¬ p k) Wst ⬝ᵥ restrictP (fun k => ¬ p k) Wst = WDA ⬝ᵥ WDA := by
    simp only [dotProduct, restrictP, hp]
    rw [Fin.sum_univ_add, Finset.sum_eq_zero (s := Finset.univ) (f := fun i : Fin a =>
      (if ¬ ((Fin.castAdd b i : Fin (a + b)) : ℕ) < a then Wst (Fin.castAdd b i) else 0) *
      (if ¬ ((Fin.castAdd b i : Fin (a + b)) : ℕ) < a then Wst (Fin.castAdd b i) else 0)), zero_add]
    · refine Finset.sum_congr rfl fun j _ => ?_
      simp [hWr]
    · intro i _
      simp
  have hsA := hs p
  have hsJ := hs (fun k => ¬ p k)
  rw [hnA] at hsA
  rw [hnJ] at hsJ
  set c := Real.sqrt n * |resBar D| with hc
  have hc0 : 0 ≤ c := by positivity
  have h5 : 0 ≤ 1 + 5 * δ := by linarith
  refine mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) ?_ 2) h5
  have h3 : 3 * δ * (δ * c) ≤ δ * c := by nlinarith [mul_nonneg hδ0 hc0]
  nlinarith [mul_le_mul_of_nonneg_left hsA (by linarith : (0 : ℝ) ≤ 3 * δ)]

end PRglue

section OrthScore

variable {tr : TruthSeq} {n : ℕ}

/-- Full-dimensional whitenings of the same candidate set have identical squared score norms. -/
theorem scoreSum_orth_eq (hPD : CorrPosDefHyp tr) {d d' : ℕ} {Dset : Finset (Fin (tr.p n))}
    (Λ : Matrix (Fin d) Dset ℝ) (Λ' : Matrix (Fin d') Dset ℝ)
    (hΛ : IsWhitenedBlock tr n d Dset Λ) (hΛ' : IsWhitenedBlock tr n d' Dset Λ')
    (hd : d = Dset.card) (hd' : d' = Dset.card) (D : Data n (tr.p n)) :
    scoreSum tr n d' Dset Λ' D ⬝ᵥ scoreSum tr n d' Dset Λ' D =
      scoreSum tr n d Dset Λ D ⬝ᵥ scoreSum tr n d Dset Λ D := by
  let S := corrMat tr n Dset
  let O := Λ' * S * Λᵀ
  have hsym : Sᵀ = S := corrMat_transpose Dset
  have hinv := whitened_left_inv hΛ ((finCongr hd).trans Dset.equivFin.symm)
  have hinv' : Λ'ᵀ * (Λ' * S) = 1 := whitened_left_inv hΛ' ((finCongr hd').trans Dset.equivFin.symm)
  have hright : S * Λᵀ * Λ = 1 := by
    change Λᵀ * (Λ * S) = 1 at hinv
    simpa only [Matrix.transpose_mul, Matrix.transpose_transpose, Matrix.transpose_one, hsym]
      using congrArg Matrix.transpose hinv
  have hOΛ : O * Λ = Λ' := by
    calc O * Λ = Λ' * (S * Λᵀ * Λ) := by simp only [O, Matrix.mul_assoc]
      _ = Λ' := by rw [hright, Matrix.mul_one]
  have hO : Oᵀ * O = 1 := by
    calc Oᵀ * O = ((Λ * S) * (Λ'ᵀ * (Λ' * S))) * Λᵀ := by
           simp only [O, Matrix.transpose_mul, Matrix.transpose_transpose, hsym, Matrix.mul_assoc]
      _ = 1 := by rw [hinv', Matrix.mul_one]; exact hΛ
  have heval (x) : evalBlock tr n d' Dset Λ' x = O *ᵥ evalBlock tr n d Dset Λ x := by
    unfold evalBlock
    rw [Matrix.mulVec_mulVec, hOΛ]
  have hsum {k : ℕ} (M : Matrix (Fin k) Dset ℝ) :
      scoreSum tr n k Dset M D =
        (Real.sqrt n)⁻¹ • ∑ i : Fin n, candRes tr n (D i) • evalBlock tr n k Dset M (D i).1 := by
    funext a
    simp only [scoreSum, Pi.smul_apply, Finset.sum_apply, smul_eq_mul]
    congr 1
    exact Finset.sum_congr rfl fun i _ => mul_comm _ _
  have hscore : scoreSum tr n d' Dset Λ' D = O *ᵥ scoreSum tr n d Dset Λ D := by
    rw [hsum Λ', hsum Λ]
    simp only [heval, Matrix.mulVec_smul, Matrix.mulVec_sum]
  rw [hscore, Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, Matrix.mulVec_mulVec, hO, Matrix.one_mulVec]

/-- Appendix (1.1). Stacking the marginal and conditional blocks splits the full squared score norm. -/
theorem scoreSum_sq_eq_add_cond (hPD : CorrPosDefHyp tr) {Aset Dset : Finset (Fin (tr.p n))}
    (hAD : Aset ⊆ Dset) (D : Data n (tr.p n)) :
    scoreSum tr n Dset.card Dset (uBlock tr n Dset) D ⬝ᵥ
        scoreSum tr n Dset.card Dset (uBlock tr n Dset) D =
      scoreSum tr n Aset.card Aset (uBlock tr n Aset) D ⬝ᵥ
          scoreSum tr n Aset.card Aset (uBlock tr n Aset) D +
        scoreSum tr n (Dset \ Aset).card Dset (uCondBlock tr n Aset Dset) D ⬝ᵥ
          scoreSum tr n (Dset \ Aset).card Dset (uCondBlock tr n Aset Dset) D := by
  rw [← scoreSum_orth_eq hPD (uBlock tr n Dset) (stackBlock tr n hAD)
    (uBlock_whitened (hPD n Dset)) (stackBlock_whitened hAD hPD) rfl (stackBlock_dim hAD) D]
  unfold dotProduct
  rw [Fin.sum_univ_add]
  simp only [scoreSum, eval_stack_left, eval_stack_right]

/-- The score identity for adjoining a candidate set `J` to `S0`, allowing overlap. -/
theorem scoreSum_union_sq_eq (hPD : CorrPosDefHyp tr) (S0 J : Finset (Fin (tr.p n)))
    (D : Data n (tr.p n)) :
    scoreSum tr n (S0 ∪ J).card (S0 ∪ J) (uBlock tr n (S0 ∪ J)) D ⬝ᵥ
        scoreSum tr n (S0 ∪ J).card (S0 ∪ J) (uBlock tr n (S0 ∪ J)) D =
      scoreSum tr n S0.card S0 (uBlock tr n S0) D ⬝ᵥ scoreSum tr n S0.card S0 (uBlock tr n S0) D +
        scoreSum tr n ((S0 ∪ J) \ S0).card (S0 ∪ J) (uCondBlock tr n S0 (S0 ∪ J)) D ⬝ᵥ
          scoreSum tr n ((S0 ∪ J) \ S0).card (S0 ∪ J) (uCondBlock tr n S0 (S0 ∪ J)) D :=
  scoreSum_sq_eq_add_cond hPD (Finset.subset_union_left : S0 ⊆ S0 ∪ J) D

/-- The union score controls the squared conditional score. -/
theorem scoreSum_cond_sq_le_union (hPD : CorrPosDefHyp tr) (S0 J : Finset (Fin (tr.p n)))
    (D : Data n (tr.p n)) :
    scoreSum tr n ((S0 ∪ J) \ S0).card (S0 ∪ J) (uCondBlock tr n S0 (S0 ∪ J)) D ⬝ᵥ
        scoreSum tr n ((S0 ∪ J) \ S0).card (S0 ∪ J) (uCondBlock tr n S0 (S0 ∪ J)) D ≤
      scoreSum tr n (S0 ∪ J).card (S0 ∪ J) (uBlock tr n (S0 ∪ J)) D ⬝ᵥ
        scoreSum tr n (S0 ∪ J).card (S0 ∪ J) (uBlock tr n (S0 ∪ J)) D := by
  rw [scoreSum_union_sq_eq hPD S0 J D]
  exact le_add_of_nonneg_left (dot_self_nonneg _)

end OrthScore

end Cor2G
end SmcBvs
