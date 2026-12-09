import SmcBvs.Cor2G.Statement
import SmcBvs.ThmD.Proof
import SmcBvs.ThmS.Proof
import SmcBvs.Posterior.ClosedForm
import SmcBvs.Hellinger.Reduction

/-!
# Corollary 2G, Part II: the reference experiment, the statistic `H_n`, and the transfer proposition

Source: `Theory_work/Dept/b1/COR2G.md` §4 (appendix `A4_cor2g_part2.tex`, Lemmas `A4:lemRef`, `A4:lemMeas`,
Proposition `A4:propTransfer`).

* **Lemma 4.1** (`CandidateProjection.toRefGL`, `CandidateProjection.toRefSel`, `exists_isThm1DistConst`): under A9″
  the Gaussian reference experiment `G_n = tr.iidLaw n` satisfies A1 (`GaussianLinearModel`); A2–A6 and A7′ are
  statements about the same `tr` and so hold for `G_n` verbatim; Theorem 1 supplies valid reference constants
  `(c_H^ref, M_0)`.
* **The statistic** `H_n = n⁻¹ [1, X, y]ᵀ [1, X, y]` (`gramHn`), a measurable function of the data
  (`measurable_gramHn`).
* **Lemma 4.2** (`Psi1`, `Psi2`, `Psi3`): measurable functions of `H_n` (`measurable_Psi1/2/3`) with
  `Ψ₁(H_n) = Π{d_H(f, f₀) > ε_n ∣ D_n}`, `Ψ₂(H_n) = 1 - Π(S ⊇ J_n ∣ D_n)`, `Ψ₃(H_n) = 1 - Π(S₀ ∣ D_n)`, each read as
  `1` on exceptional data sets (`Psi1_gramHn`, `Psi2_gramHn`, `Psi3_gramHn`). Step 1 of the proof (the sample moments,
  the retained set and the failure set are functions of `H_n`) is `xbarH_gramHn`, `ybarH_gramHn`, `dcolH_gramHn`,
  `syH_gramHn`, `retainedH_gramHn`, `ExcH_gramHn`. Step 2 (`G_S`, `X_Sᵀ y`, `‖y‖²`, hence the prior, the slab and the
  likelihood, are functions of `H_n`) is `gramSH_gramHn`, `xySH_gramHn`, `yyH_gramHn`, `rssH_gramHn`, `jointH_gramHn`.
  Step 3 (the fitted law of a draw) is `dHH_gramHn`; integrating the indicator against the posterior kernel and
  Tonelli give the measurability (`measurable_numH`). The functions depend on the experiment only through
  `(P_{x_𝒞}, α, β, σ)`, `J_n` and `S₀` (Step 4): they are the same functions under the data and under `G_n`.
* **Inequality (K)** (`TransferIneqK`) and **Proposition 4.3** (`transfer_part2_dist`, `transfer_part2_select`).
-/

noncomputable section
open scoped BigOperators ENNReal Matrix Topology
open MeasureTheory ProbabilityTheory Finset Filter

namespace SmcBvs

/-! ## Lemma 4.1: the Gaussian reference experiment -/

/-- **Lemma 4.1 (A1 for the reference).** Under A9″ the Gaussian reference experiment `G_n = tr.iidLaw n`
(`x_i` i.i.d. `P_{x_𝒞}`, `y_i = α_𝒞 + x_iᵀ β^𝒞 + σ_𝒞 g_i`) is a Gaussian linear model with the same truth `tr`. -/
theorem CandidateProjection.toRefGL {tr : TruthSeq} {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)}
    {P : ∀ n, Measure (Data n (tr.p n))} (h : CandidateProjection tr Q P) :
    GaussianLinearModel tr (fun n => tr.iidLaw n) :=
  ⟨h.σ_pos, fun _ => rfl⟩

/-- **Lemma 4.1 (A1–A6, A7′(a) for the reference).** The candidate A2–A6, `|S₀^𝒞| ≥ 1` and A7′(a) are statements
about the same `tr`, so together with `toRefGL` they are the hypotheses of Theorem 2 for `G_n`. -/
theorem CandidateProjection.toRefSel {tr : TruthSeq} {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)}
    {P : ∀ n, Measure (Data n (tr.p n))} (h : CandidateProjection tr Q P) {s : ℕ} {A L cψ κbar φ : ℝ}
    (hSp : Sparsity tr s) (hs0 : ∀ n, 1 ≤ (tr.S0 n).card) (hDim : Dimension tr A) (hSG : SubGaussian tr L)
    (hNC : NoNearCollinearity tr cψ) (hSNR : BoundedSNR tr κbar) (hFl : SmallSetFloor tr A φ) :
    SelAssumptions tr (fun n => tr.iidLaw n) s A L cψ κbar φ :=
  ⟨h.toRefGL, hSp, hs0, hDim, hSG, hNC, hSNR, hFl⟩

/-- **Lemma 4.1 (reference constants).** Theorem 1 (density form) supplies constants `(c_H^ref, M_0)` satisfying
`IsThm1DistConst`. -/
theorem exists_isThm1DistConst (s : ℕ) (A L cψ κbar : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hκ : 0 < κbar) : ∃ cHref M0 : ℝ, IsThm1DistConst s A L cψ κbar cHref M0 := by
  obtain ⟨cH, hcH, M0, hM0, h⟩ := thm_th_dist_density s A L cψ κbar hA hL hcψ hκ
  refine ⟨cH, M0, ?_⟩
  unfold IsThm1DistConst
  exact ⟨hcH, hM0, h⟩

/-! ## The statistic `H_n = n⁻¹ [1, X, y]ᵀ [1, X, y]` -/

/-- The `(p+2) × (p+2)` matrices in which `H_n` takes its values. -/
abbrev HMat (p : ℕ) : Type := Matrix (Fin (p + 2)) (Fin (p + 2)) ℝ

/-- Index of the constant column `1` in `[1, X, y]`. -/
def hI0 (p : ℕ) : Fin (p + 2) := ⟨0, by omega⟩

/-- Index of the raw column `j` in `[1, X, y]` (position `j + 1`). -/
def hIx {p : ℕ} (j : Fin p) : Fin (p + 2) := ⟨j.1 + 1, by have := j.2; omega⟩

/-- Index of the response column `y` in `[1, X, y]` (position `p + 1`). -/
def hIy (p : ℕ) : Fin (p + 2) := ⟨p + 1, by omega⟩

/-- Row `i` of the augmented matrix `[1, X, y]`. -/
def augRow {n p : ℕ} (D : Data n p) (i : Fin n) (a : Fin (p + 2)) : ℝ :=
  if h0 : a.1 = 0 then 1 else if h : a.1 ≤ p then (D i).1 ⟨a.1 - 1, by omega⟩ else (D i).2

/-- Column `a` of the augmented matrix `[1, X, y]`. -/
def augCol {n p : ℕ} (D : Data n p) (a : Fin (p + 2)) : Fin n → ℝ := fun i => augRow D i a

/-- **The statistic** `H_n := n⁻¹ [1, X, y]ᵀ [1, X, y]` (`X` the raw `n × p` design, `y` the raw response). -/
def gramHn {n p : ℕ} (D : Data n p) : Matrix (Fin (p + 2)) (Fin (p + 2)) ℝ :=
  Matrix.of fun a b => (n : ℝ)⁻¹ * ∑ i, augRow D i a * augRow D i b

lemma augRow_I0 {n p : ℕ} (D : Data n p) (i : Fin n) : augRow D i (hI0 p) = 1 := by
  unfold augRow
  rw [dif_pos (show (hI0 p).1 = 0 from rfl)]

lemma augRow_Ix {n p : ℕ} (D : Data n p) (i : Fin n) (j : Fin p) : augRow D i (hIx j) = (D i).1 j := by
  have h0 : ¬ (hIx j).1 = 0 := by show ¬ (j.1 + 1 = 0); omega
  have h1 : (hIx j).1 ≤ p := by show j.1 + 1 ≤ p; exact j.2
  unfold augRow
  rw [dif_neg h0, dif_pos h1]
  congr 1
  exact Fin.ext (by show j.1 + 1 - 1 = j.1; omega)

lemma augRow_Iy {n p : ℕ} (D : Data n p) (i : Fin n) : augRow D i (hIy p) = (D i).2 := by
  have h0 : ¬ (hIy p).1 = 0 := by show ¬ (p + 1 = 0); omega
  have h1 : ¬ (hIy p).1 ≤ p := by show ¬ (p + 1 ≤ p); omega
  unfold augRow
  rw [dif_neg h0, dif_neg h1]

lemma augCol_I0 {n p : ℕ} (D : Data n p) : augCol D (hI0 p) = fun _ => 1 := by
  funext i; exact augRow_I0 D i

lemma augCol_Ix {n p : ℕ} (D : Data n p) (j : Fin p) : augCol D (hIx j) = xcol D j := by
  funext i; exact augRow_Ix D i j

lemma augCol_Iy {n p : ℕ} (D : Data n p) : augCol D (hIy p) = yraw D := by
  funext i; exact augRow_Iy D i

lemma gramHn_apply {n p : ℕ} (D : Data n p) (a b : Fin (p + 2)) :
    gramHn D a b = (n : ℝ)⁻¹ * ∑ i, augCol D a i * augCol D b i := rfl

/-- `H_n` is `n⁻¹ • [1, X, y]ᵀ [1, X, y]` as a matrix product. -/
lemma gramHn_eq_smul {n p : ℕ} (D : Data n p) :
    gramHn D = (n : ℝ)⁻¹ • ((Matrix.of fun i a => augRow D i a)ᵀ * Matrix.of fun i a => augRow D i a) := by
  ext a b
  simp only [gramHn, Matrix.of_apply, Matrix.smul_apply, Matrix.mul_apply, Matrix.transpose_apply, smul_eq_mul]

/-- The first row of `H_n`: sample means. -/
lemma gramHn_I0 {n p : ℕ} (D : Data n p) (a : Fin (p + 2)) : gramHn D (hI0 p) a = smean (augCol D a) := by
  rw [gramHn_apply, augCol_I0]
  simp only [one_mul]
  unfold smean
  rw [div_eq_inv_mul]

lemma gramHn_I0_I0 {n p : ℕ} (hn : n ≠ 0) (D : Data n p) : gramHn D (hI0 p) (hI0 p) = 1 := by
  rw [gramHn_I0, augCol_I0]
  unfold smean
  rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_one,
    div_self (Nat.cast_ne_zero.mpr hn)]

lemma gramHn_I0_Ix {n p : ℕ} (D : Data n p) (j : Fin p) : gramHn D (hI0 p) (hIx j) = xbar D j := by
  rw [gramHn_I0, augCol_Ix]; rfl

lemma gramHn_I0_Iy {n p : ℕ} (D : Data n p) : gramHn D (hI0 p) (hIy p) = ybar D := by
  rw [gramHn_I0, augCol_Iy]; rfl

lemma gramHn_Ix_Ix {n p : ℕ} (D : Data n p) (j k : Fin p) :
    gramHn D (hIx j) (hIx k) = (n : ℝ)⁻¹ * ∑ i, xcol D j i * xcol D k i := by
  rw [gramHn_apply, augCol_Ix, augCol_Ix]

lemma gramHn_Ix_Iy {n p : ℕ} (D : Data n p) (j : Fin p) :
    gramHn D (hIx j) (hIy p) = (n : ℝ)⁻¹ * ∑ i, xcol D j i * yraw D i := by
  rw [gramHn_apply, augCol_Ix, augCol_Iy]

lemma gramHn_Iy_Iy {n p : ℕ} (D : Data n p) :
    gramHn D (hIy p) (hIy p) = (n : ℝ)⁻¹ * ∑ i, yraw D i * yraw D i := by
  rw [gramHn_apply, augCol_Iy]

lemma gramHn_symm {n p : ℕ} (D : Data n p) (a b : Fin (p + 2)) : gramHn D a b = gramHn D b a := by
  rw [gramHn_apply, gramHn_apply]
  congr 1
  exact Finset.sum_congr rfl fun i _ => mul_comm _ _

lemma measurable_augRow {n p : ℕ} (i : Fin n) (a : Fin (p + 2)) :
    Measurable fun D : Data n p => augRow D i a := by
  by_cases h0 : a.1 = 0
  · simp only [augRow, dif_pos h0]
    exact measurable_const
  · by_cases h : a.1 ≤ p
    · simp only [augRow, dif_neg h0, dif_pos h]
      exact (measurable_pi_apply _).comp (measurable_fst.comp (measurable_pi_apply i))
    · simp only [augRow, dif_neg h0, dif_neg h]
      exact measurable_snd.comp (measurable_pi_apply i)

/-- `H_n` is a measurable function of the data. -/
theorem measurable_gramHn {n p : ℕ} : Measurable (@gramHn n p) := by
  refine Matrix.measurable_iff.2 fun a b => ?_
  simp only [gramHn, Matrix.of_apply]
  exact measurable_const.mul
    (Finset.measurable_sum _ fun i _ => (measurable_augRow i a).mul (measurable_augRow i b))

/-! ## Lemma 4.2, Step 1: sample moments, the retained set and the failure set as functions of `H_n` -/

/-- `n (H_{ab} - H_{0a} H_{0b})`: the centred cross-product `Σᵢ (uᵢ - ū)(wᵢ - w̄)` of columns `a`, `b`. -/
def cenH (n : ℕ) {p : ℕ} (H : HMat p) (a b : Fin (p + 2)) : ℝ :=
  (n : ℝ) * (H a b - H (hI0 p) a * H (hI0 p) b)

/-- The sample standard deviation (divisor `n - 1`) of column `a`, from `H`. -/
def ssdH (n : ℕ) {p : ℕ} (H : HMat p) (a : Fin (p + 2)) : ℝ :=
  Real.sqrt (cenH n H a a / ((n : ℝ) - 1))

/-- `x̄ʳ_j` from `H`. -/
def xbarH {p : ℕ} (H : HMat p) (j : Fin p) : ℝ := H (hI0 p) (hIx j)

/-- `ȳʳ` from `H`. -/
def ybarH {p : ℕ} (H : HMat p) : ℝ := H (hI0 p) (hIy p)

/-- `d_j` from `H`. -/
def dcolH (n : ℕ) {p : ℕ} (H : HMat p) (j : Fin p) : ℝ := ssdH n H (hIx j)

/-- `s_y` from `H`. -/
def syH (n : ℕ) {p : ℕ} (H : HMat p) : ℝ := ssdH n H (hIy p)

/-- The retained set `{j : ĥs_j > 0}` from `H`. -/
def retainedH (n : ℕ) {p : ℕ} (H : HMat p) : Finset (Fin p) := by
  classical exact univ.filter fun j => cenH n H (hIx j) (hIx j) ≠ 0

/-- The model space `Ω` determined by a retained set `R`. -/
def omegaOf (n : ℕ) {p : ℕ} (R : Finset (Fin p)) : Finset (Finset (Fin p)) :=
  R.powerset.filter fun S => S.card ≤ capK n R.card

/-- The model space `Ω` from `H`. -/
def OmegaH (n : ℕ) {p : ℕ} (H : HMat p) : Finset (Finset (Fin p)) := omegaOf n (retainedH n H)

/-- The failure set (`p_ret < 2` or `yᵀ C y = 0`) from `H`. -/
def ExcH (n : ℕ) {p : ℕ} (H : HMat p) : Prop :=
  (retainedH n H).card < 2 ∨ cenH n H (hIy p) (hIy p) = 0

lemma sum_eq_mul_smean {n : ℕ} (hn : (n : ℝ) ≠ 0) (u : Fin n → ℝ) : ∑ i, u i = n * smean u := by
  unfold smean
  rw [mul_div_assoc']
  exact (mul_div_cancel_left₀ (∑ i, u i) hn).symm

lemma sum_centred_mul_eq {n : ℕ} (hn : (n : ℝ) ≠ 0) (u w : Fin n → ℝ) :
    ∑ i, (u i - smean u) * (w i - smean w) = ∑ i, u i * w i - n * (smean u * smean w) := by
  have e : ∀ i, (u i - smean u) * (w i - smean w)
      = u i * w i - smean w * u i - smean u * w i + smean u * smean w := fun i => by ring
  simp only [e, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, Finset.sum_const,
    Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  rw [sum_eq_mul_smean hn u, sum_eq_mul_smean hn w]
  ring

lemma isConstVec_iff_sum {n : ℕ} (hn : n ≠ 0) (u : Fin n → ℝ) :
    IsConstVec u ↔ ∑ i, (u i - smean u) * (u i - smean u) = 0 := by
  have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn
  constructor
  · intro h
    have hm : ∀ k, smean u = u k := by
      intro k
      unfold smean
      rw [Finset.sum_congr rfl (fun i _ => h i k), Finset.sum_const, Finset.card_univ, Fintype.card_fin,
        nsmul_eq_mul, mul_div_cancel_left₀ _ hn']
    exact Finset.sum_eq_zero fun i _ => by rw [← hm i, sub_self, mul_zero]
  · intro h i k
    have h' := (Finset.sum_eq_zero_iff_of_nonneg (fun i _ => mul_self_nonneg (u i - smean u))).1 h
    have hi := mul_self_eq_zero.1 (h' i (Finset.mem_univ _))
    have hk := mul_self_eq_zero.1 (h' k (Finset.mem_univ _))
    linarith

lemma cenH_gramHn {n p : ℕ} (hn : n ≠ 0) (D : Data n p) (a b : Fin (p + 2)) :
    cenH n (gramHn D) a b = ∑ i, (augCol D a i - smean (augCol D a)) * (augCol D b i - smean (augCol D b)) := by
  have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn
  rw [sum_centred_mul_eq hn', cenH, gramHn_I0, gramHn_I0, gramHn_apply, mul_sub, mul_inv_cancel_left₀ hn']

lemma xbarH_gramHn {n p : ℕ} (D : Data n p) (j : Fin p) : xbarH (gramHn D) j = xbar D j := by
  unfold xbarH xbar
  rw [gramHn_I0, augCol_Ix]

lemma ybarH_gramHn {n p : ℕ} (D : Data n p) : ybarH (gramHn D) = ybar D := by
  unfold ybarH ybar
  rw [gramHn_I0, augCol_Iy]

lemma dcolH_gramHn {n p : ℕ} (hn : n ≠ 0) (D : Data n p) (j : Fin p) : dcolH n (gramHn D) j = dcol D j := by
  unfold dcolH ssdH dcol ssd
  rw [cenH_gramHn hn, augCol_Ix]
  simp only [sq]

lemma syH_gramHn {n p : ℕ} (hn : n ≠ 0) (D : Data n p) : syH n (gramHn D) = sy D := by
  unfold syH ssdH sy ssd
  rw [cenH_gramHn hn, augCol_Iy]
  simp only [sq]

lemma retainedH_gramHn {n p : ℕ} (hn : n ≠ 0) (D : Data n p) : retainedH n (gramHn D) = retained D := by
  ext j
  simp only [retainedH, retained, Finset.mem_filter, Finset.mem_univ, true_and]
  rw [cenH_gramHn hn, augCol_Ix, isConstVec_iff_sum hn]

lemma OmegaH_gramHn {n p : ℕ} (hn : n ≠ 0) (D : Data n p) : OmegaH n (gramHn D) = Omega D := by
  ext S
  simp only [OmegaH, omegaOf, Omega, pret, Finset.mem_filter, Finset.mem_powerset, retainedH_gramHn hn,
    iff_self]

lemma ne_zero_of_not_exc {n p : ℕ} (D : Data n p) (hD : ¬ Exceptional D) : n ≠ 0 := by
  rintro rfl
  exact hD (Or.inr fun i _ => i.elim0)

/-- The failure set is a function of `H_n` (for every `n`; at `n = 0` both sides hold). -/
lemma ExcH_gramHn {n p : ℕ} (D : Data n p) : ExcH n (gramHn D) ↔ Exceptional D := by
  rcases Nat.eq_zero_or_pos n with rfl | hpos
  · constructor
    · intro _
      exact Or.inr fun i _ => i.elim0
    · intro _
      right
      simp [cenH]
  · have hn : n ≠ 0 := hpos.ne'
    unfold ExcH Exceptional pret
    rw [retainedH_gramHn hn, cenH_gramHn hn, augCol_Iy, isConstVec_iff_sum hn]

/-! ### Measurability of the Step-1 statistics -/

lemma measurable_cenH (n : ℕ) {p : ℕ} (a b : Fin (p + 2)) : Measurable fun H : HMat p => cenH n H a b := by
  unfold cenH
  exact measurable_const.mul (Matrix.measurable_apply.sub (Matrix.measurable_apply.mul Matrix.measurable_apply))

lemma measurable_ssdH (n : ℕ) {p : ℕ} (a : Fin (p + 2)) : Measurable fun H : HMat p => ssdH n H a := by
  unfold ssdH
  exact ((measurable_cenH n a a).div_const _).sqrt

lemma measurable_xbarH {p : ℕ} (j : Fin p) : Measurable fun H : HMat p => xbarH H j := by
  unfold xbarH
  exact Matrix.measurable_apply

lemma measurable_ybarH {p : ℕ} : Measurable fun H : HMat p => ybarH H := by
  unfold ybarH
  exact Matrix.measurable_apply

lemma measurable_dcolH (n : ℕ) {p : ℕ} (j : Fin p) : Measurable fun H : HMat p => dcolH n H j :=
  measurable_ssdH n (hIx j)

lemma measurable_syH (n : ℕ) {p : ℕ} : Measurable fun H : HMat p => syH n H :=
  measurable_ssdH n (hIy p)

lemma measurableSet_cenH_eq_zero (n : ℕ) {p : ℕ} (a b : Fin (p + 2)) :
    MeasurableSet {H : HMat p | cenH n H a b = 0} :=
  measurable_cenH n a b (measurableSet_singleton (0 : ℝ))

lemma measurableSet_retainedH_eq (n : ℕ) {p : ℕ} (R : Finset (Fin p)) :
    MeasurableSet {H : HMat p | retainedH n H = R} := by
  have h : {H : HMat p | retainedH n H = R} =
      ⋂ j : Fin p, {H : HMat p | (cenH n H (hIx j) (hIx j) ≠ 0 ↔ j ∈ R)} := by
    ext H
    simp only [Set.mem_setOf_eq, Set.mem_iInter, retainedH, Finset.ext_iff, Finset.mem_filter,
      Finset.mem_univ, true_and, iff_self]
  rw [h]
  refine MeasurableSet.iInter fun j => ?_
  by_cases hj : j ∈ R
  · simp only [hj, iff_true]
    exact (measurableSet_cenH_eq_zero n (hIx j) (hIx j)).compl
  · simp only [hj, iff_false, not_not]
    exact measurableSet_cenH_eq_zero n (hIx j) (hIx j)

/-- Every property of the retained set is a measurable property of `H`. -/
lemma measurableSet_retainedH_pred (n : ℕ) {p : ℕ} (Φ : Finset (Fin p) → Prop) :
    MeasurableSet {H : HMat p | Φ (retainedH n H)} := by
  have h : {H : HMat p | Φ (retainedH n H)} = ⋃ R : Finset (Fin p), {H : HMat p | retainedH n H = R ∧ Φ R} := by
    ext H
    simp
  rw [h]
  refine MeasurableSet.iUnion fun R => ?_
  by_cases hR : Φ R
  · simp only [hR, and_true]
    exact measurableSet_retainedH_eq n R
  · simp only [hR, and_false]
    exact MeasurableSet.const False

/-- Every function of the retained set is a measurable function of `H`. -/
lemma measurable_retainedH_fun (n : ℕ) {p : ℕ} {β : Type*} [MeasurableSpace β] (g : Finset (Fin p) → β) :
    Measurable fun H : HMat p => g (retainedH n H) := by
  intro B _
  exact measurableSet_retainedH_pred n (fun R => g R ∈ B)

lemma measurableSet_ExcH (n : ℕ) {p : ℕ} : MeasurableSet {H : HMat p | ExcH n H} :=
  (measurableSet_retainedH_pred n (fun R => R.card < 2)).union (measurableSet_cenH_eq_zero n (hIy p) (hIy p))

/-! ## Lemma 4.2, Step 2: `G_S`, `X_Sᵀ y`, `‖y‖²`, and the posterior kernel as functions of `H_n` -/

/-- `G_S = D̂_S⁻¹ (Xᵀ C X)_{SS} D̂_S⁻¹`, the Gram matrix of the standardised columns, from `H`. -/
def gramSH (n : ℕ) {p : ℕ} (H : HMat p) (S : Finset (Fin p)) : Matrix S S ℝ :=
  Matrix.of fun j k => cenH n H (hIx (j : Fin p)) (hIx (k : Fin p)) / (dcolH n H j * dcolH n H k)

/-- `X_Sᵀ y = D̂_S⁻¹ (Xᵀ C y)_S / s_y` (standardised scale), from `H`. -/
def xySH (n : ℕ) {p : ℕ} (H : HMat p) (S : Finset (Fin p)) : S → ℝ :=
  fun j => cenH n H (hIx (j : Fin p)) (hIy p) / (dcolH n H j * syH n H)

/-- `‖y‖² = yᵀ C y / s_y²` (standardised scale), from `H`. -/
def yyH (n : ℕ) {p : ℕ} (H : HMat p) : ℝ := cenH n H (hIy p) (hIy p) / (syH n H * syH n H)

/-- `‖y - X_S θ‖² = ‖y‖² - 2 θᵀ X_Sᵀ y + θᵀ G_S θ`, from `H`. -/
def rssH (n : ℕ) {p : ℕ} (H : HMat p) (S : Finset (Fin p)) (θ : S → ℝ) : ℝ :=
  yyH n H - 2 * ∑ j, θ j * xySH n H S j + ∑ j, ∑ k, θ j * θ k * gramSH n H S j k

/-- The slab density, from `H` (same formula as `slabDens` with `G_S = gramSH`). -/
def slabH (n : ℕ) {p : ℕ} (H : HMat p) (S : Finset (Fin p)) (v : ℝ) (θ : S → ℝ) : ℝ :=
  (2 * Real.pi) ^ (-(S.card : ℝ) / 2) * Real.sqrt (gramSH n H S + 1).det
    * ((n : ℝ) * v) ^ (-(S.card : ℝ) / 2)
    * Real.exp (-(θ ⬝ᵥ (gramSH n H S + 1) *ᵥ θ) / (2 * n * v))

/-- The working likelihood, from `H` (same formula as `lik`). -/
def likH (n : ℕ) {p : ℕ} (H : HMat p) (S : Finset (Fin p)) (θ : S → ℝ) (v : ℝ) : ℝ :=
  (2 * Real.pi * v) ^ (-(n : ℝ) / 2) * Real.exp (-(rssH n H S θ) / (2 * v))

/-- Prior density times likelihood of `(S, θ_S, v)`, from `H` (same formula as `joint`). -/
def jointH (n : ℕ) {p : ℕ} (H : HMat p) (S : Finset (Fin p)) (θ : S → ℝ) (v : ℝ) : ℝ :=
  varpi n (retainedH n H).card S.card * slabH n H S v θ * igDens a0 b0 v * likH n H S θ v

lemma gramSH_gramHn {n p : ℕ} (hn : n ≠ 0) (D : Data n p) (S : Finset (Fin p)) :
    gramSH n (gramHn D) S = gram D S := by
  ext j k
  simp only [gramSH, gram, Matrix.of_apply, cenH_gramHn hn, augCol_Ix, dcolH_gramHn hn, Xstd, xbar]
  rw [Finset.sum_div]
  exact Finset.sum_congr rfl fun i _ => by rw [div_mul_div_comm]

lemma xySH_gramHn {n p : ℕ} (hn : n ≠ 0) (D : Data n p) (S : Finset (Fin p)) (j : S) :
    xySH n (gramHn D) S j = ∑ i, Xstd D i j * ystd D i := by
  simp only [xySH, cenH_gramHn hn, augCol_Ix, augCol_Iy, dcolH_gramHn hn, syH_gramHn hn, Xstd, ystd, xbar,
    ybar]
  rw [Finset.sum_div]
  exact Finset.sum_congr rfl fun i _ => by rw [div_mul_div_comm]

lemma yyH_gramHn {n p : ℕ} (hn : n ≠ 0) (D : Data n p) : yyH n (gramHn D) = ∑ i, ystd D i * ystd D i := by
  simp only [yyH, cenH_gramHn hn, augCol_Iy, syH_gramHn hn, ystd, ybar]
  rw [Finset.sum_div]
  exact Finset.sum_congr rfl fun i _ => by rw [div_mul_div_comm]

/-- `‖y - Aθ‖² = ‖y‖² - 2 θᵀ Aᵀ y + θᵀ AᵀA θ`, written with finite sums. -/
lemma rss_expand {ι κ : Type*} [Fintype ι] [Fintype κ] (a : ι → κ → ℝ) (y : ι → ℝ) (θ : κ → ℝ) :
    ∑ i, (y i - ∑ j, a i j * θ j) ^ 2 =
      ∑ i, y i * y i - 2 * ∑ j, θ j * ∑ i, a i j * y i + ∑ j, ∑ k, θ j * θ k * ∑ i, a i j * a i k := by
  have e : ∀ i, (y i - ∑ j, a i j * θ j) ^ 2 =
      y i * y i - 2 * ∑ j, θ j * (a i j * y i) + ∑ j, ∑ k, θ j * θ k * (a i j * a i k) := by
    intro i
    have e1 : ∑ j, θ j * (a i j * y i) = (∑ j, a i j * θ j) * y i := by
      rw [Finset.sum_mul]
      exact Finset.sum_congr rfl fun j _ => by ring
    have e2 : ∑ j, ∑ k, θ j * θ k * (a i j * a i k) = (∑ j, a i j * θ j) * (∑ k, a i k * θ k) := by
      rw [Finset.sum_mul_sum]
      exact Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun k _ => by ring
    rw [e1, e2]
    ring
  have h1 : ∑ i, ∑ j, θ j * (a i j * y i) = ∑ j, θ j * ∑ i, a i j * y i := by
    refine Finset.sum_comm.trans (Finset.sum_congr rfl fun j _ => ?_)
    rw [Finset.mul_sum]
  have h2 : ∑ i, ∑ j, ∑ k, θ j * θ k * (a i j * a i k) = ∑ j, ∑ k, θ j * θ k * ∑ i, a i j * a i k := by
    refine Finset.sum_comm.trans (Finset.sum_congr rfl fun j _ => ?_)
    refine Finset.sum_comm.trans (Finset.sum_congr rfl fun k _ => ?_)
    rw [Finset.mul_sum]
  rw [Finset.sum_congr rfl fun i _ => e i, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum,
    h1, h2]

lemma rssH_gramHn {n p : ℕ} (hn : n ≠ 0) (D : Data n p) (S : Finset (Fin p)) (θ : S → ℝ) :
    rssH n (gramHn D) S θ = ∑ i, (ystd D i - XSθ D S θ i) ^ 2 := by
  have h := rss_expand (fun i (j : S) => Xstd D i j) (ystd D) θ
  have hX : ∀ i, XSθ D S θ i = ∑ j : S, Xstd D i j * θ j := fun i => rfl
  simp only [hX]
  rw [h]
  simp only [rssH, yyH_gramHn hn, xySH_gramHn hn, gramSH_gramHn hn, gram, Matrix.of_apply]

lemma jointH_gramHn {n p : ℕ} (hn : n ≠ 0) (D : Data n p) (S : Finset (Fin p)) (θ : S → ℝ) (v : ℝ) :
    jointH n (gramHn D) S θ v = joint D S θ v := by
  simp only [jointH, joint, modelPrior, pret, retainedH_gramHn hn, slabH, slabDens, gramSH_gramHn hn, likH,
    lik, rssH_gramHn hn]

/-! ## Lemma 4.2, Step 3: the fitted law of a draw as a function of `H_n` and the draw -/

/-- `β_j = s_y θ_j / d_j` on `S`, zero elsewhere, from `H`. -/
def betaOrigH (n : ℕ) {p : ℕ} (H : HMat p) (S : Finset (Fin p)) (θ : S → ℝ) (j : Fin p) : ℝ :=
  if h : j ∈ S then syH n H * θ ⟨j, h⟩ / dcolH n H j else 0

/-- The mean `ȳʳ + (x - x̄ʳ)ᵀβ` of the fitted law of a draw, from `H`. -/
def fittedMeanH (n : ℕ) {p : ℕ} (H : HMat p) (S : Finset (Fin p)) (θ : S → ℝ) (x : Fin p → ℝ) : ℝ :=
  ybarH H + ∑ j, (x j - xbarH H j) * betaOrigH n H S θ j

/-- The variance `s_y² v` of the fitted law of a draw, from `H`. -/
def sigma2OrigH (n : ℕ) {p : ℕ} (H : HMat p) (v : ℝ) : ℝ := syH n H ^ 2 * v

/-- `d_H(f, f₀)` for the draw `(S, θ_S, v)`, from `H`. -/
def dHH (tr : TruthSeq) (n : ℕ) (H : HMat (tr.p n)) (S : Finset (Fin (tr.p n))) (θ : S → ℝ) (v : ℝ) : ℝ :=
  hellinger (tr.Px n) (fittedMeanH n H S θ) (sigma2OrigH n H v) (tr.trueMean n) (tr.σ n ^ 2)

lemma dHH_gramHn (tr : TruthSeq) {n : ℕ} (hn : n ≠ 0) (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n)))
    (θ : S → ℝ) (v : ℝ) : dHH tr n (gramHn D) S θ v = dH tr n D S θ v := by
  have h1 : fittedMeanH n (gramHn D) S θ = fittedMean D S θ := by
    funext x
    simp only [fittedMeanH, fittedMean, betaOrigH, betaOrig, ybarH_gramHn, xbarH_gramHn, syH_gramHn hn,
      dcolH_gramHn hn]
  have h2 : sigma2OrigH n (gramHn D) v = sigma2Orig D v := by
    simp only [sigma2OrigH, sigma2Orig, syH_gramHn hn]
  unfold dHH dH
  rw [h1, h2]

/-! ### Measurability of the kernel and of `d_H` in `(H, v, θ)` -/

lemma measurable_phi_param {X : Type*} [MeasurableSpace X] {μ s y : X → ℝ}
    (hμ : Measurable μ) (hs : Measurable s) (hy : Measurable y) :
    Measurable fun x => phi (μ x) (s x) (y x) := by
  have hv : Measurable fun x => ((s x).toNNReal : ℝ) := hs.real_toNNReal.coe_nnreal_real
  unfold phi gaussianPDFReal
  first
  | exact ((measurable_const.mul hv).sqrt.inv).mul
      ((((hy.sub hμ).pow_const 2).neg.div (measurable_const.mul hv)).exp)
  | fun_prop

lemma measurable_gramSH_entry (n : ℕ) {p : ℕ} (S : Finset (Fin p)) (j k : S) :
    Measurable fun H : HMat p => gramSH n H S j k := by
  simp only [gramSH, Matrix.of_apply]
  exact (measurable_cenH n _ _).div ((measurable_dcolH n _).mul (measurable_dcolH n _))

lemma measurable_xySH (n : ℕ) {p : ℕ} (S : Finset (Fin p)) (j : S) :
    Measurable fun H : HMat p => xySH n H S j := by
  unfold xySH
  exact (measurable_cenH n _ _).div ((measurable_dcolH n _).mul (measurable_syH n))

lemma measurable_yyH (n : ℕ) {p : ℕ} : Measurable fun H : HMat p => yyH n H := by
  unfold yyH
  exact (measurable_cenH n _ _).div ((measurable_syH n).mul (measurable_syH n))

lemma measurable_igDens_ab : Measurable fun v : ℝ => igDens a0 b0 v := by
  simp only [igDens]
  refine Measurable.ite measurableSet_Ioi ?_ measurable_const
  first
  | exact (measurable_const.mul (measurable_id.pow_const _)).mul (measurable_const.div measurable_id).exp
  | fun_prop

lemma measurable_jointH (n : ℕ) {p : ℕ} (S : Finset (Fin p)) :
    Measurable fun x : (HMat p × ℝ) × (S → ℝ) => jointH n x.1.1 S x.2 x.1.2 := by
  have hH : Measurable fun x : (HMat p × ℝ) × (S → ℝ) => x.1.1 := measurable_fst.comp measurable_fst
  have hv : Measurable fun x : (HMat p × ℝ) × (S → ℝ) => x.1.2 := measurable_snd.comp measurable_fst
  have hθ : ∀ j : S, Measurable fun x : (HMat p × ℝ) × (S → ℝ) => x.2 j :=
    fun j => (measurable_pi_apply j).comp measurable_snd
  have hG : ∀ j k : S, Measurable fun x : (HMat p × ℝ) × (S → ℝ) => gramSH n x.1.1 S j k :=
    fun j k => (measurable_gramSH_entry n S j k).comp hH
  have hG1 : ∀ j k : S, Measurable fun x : (HMat p × ℝ) × (S → ℝ) => (gramSH n x.1.1 S + 1) j k := by
    intro j k
    simp only [Matrix.add_apply]
    exact (hG j k).add measurable_const
  have hM : Measurable fun x : (HMat p × ℝ) × (S → ℝ) => gramSH n x.1.1 S + 1 :=
    Matrix.measurable_iff.2 hG1
  have hdet : Measurable fun x : (HMat p × ℝ) × (S → ℝ) => (gramSH n x.1.1 S + 1).det := by
    first
    | exact (Continuous.matrix_det (A := fun M : Matrix S S ℝ => M) continuous_id).measurable.comp hM
    | exact (show Continuous fun M : Matrix S S ℝ => M.det by fun_prop).measurable.comp hM
  have hq : Measurable fun x : (HMat p × ℝ) × (S → ℝ) => x.2 ⬝ᵥ (gramSH n x.1.1 S + 1) *ᵥ x.2 := by
    first
    | exact (show Continuous fun q : Matrix S S ℝ × (S → ℝ) => q.2 ⬝ᵥ q.1 *ᵥ q.2 by fun_prop).measurable.comp
        (hM.prodMk measurable_snd)
    | (simp only [dotProduct, Matrix.mulVec]; exact Finset.measurable_sum _ fun j _ => (hθ j).mul
         (Finset.measurable_sum _ fun k _ => (hG1 j k).mul (hθ k)))
  have hrss : Measurable fun x : (HMat p × ℝ) × (S → ℝ) => rssH n x.1.1 S x.2 := by
    unfold rssH
    exact (((measurable_yyH n).comp hH).sub (measurable_const.mul
      (Finset.measurable_sum _ fun j _ => (hθ j).mul ((measurable_xySH n S j).comp hH)))).add
      (Finset.measurable_sum _ fun j _ => Finset.measurable_sum _ fun k _ => ((hθ j).mul (hθ k)).mul (hG j k))
  have hvarpi : Measurable fun x : (HMat p × ℝ) × (S → ℝ) => varpi n (retainedH n x.1.1).card S.card :=
    (measurable_retainedH_fun n (fun R => varpi n R.card S.card)).comp hH
  have hslab : Measurable fun x : (HMat p × ℝ) × (S → ℝ) => slabH n x.1.1 S x.1.2 x.2 := by
    unfold slabH
    exact ((measurable_const.mul hdet.sqrt).mul ((measurable_const.mul hv).pow_const _)).mul
      ((hq.neg.div (measurable_const.mul hv)).exp)
  have hlik : Measurable fun x : (HMat p × ℝ) × (S → ℝ) => likH n x.1.1 S x.2 x.1.2 := by
    unfold likH
    exact ((measurable_const.mul hv).pow_const _).mul ((hrss.neg.div (measurable_const.mul hv)).exp)
  unfold jointH
  exact ((hvarpi.mul hslab).mul (measurable_igDens_ab.comp hv)).mul hlik

lemma measurable_fittedMeanH (n : ℕ) {p : ℕ} (S : Finset (Fin p)) :
    Measurable fun w : ((HMat p × ℝ) × (S → ℝ)) × ((Fin p → ℝ) × ℝ) => fittedMeanH n w.1.1.1 S w.1.2 w.2.1 := by
  have hH : Measurable fun w : ((HMat p × ℝ) × (S → ℝ)) × ((Fin p → ℝ) × ℝ) => w.1.1.1 :=
    measurable_fst.comp (measurable_fst.comp measurable_fst)
  have hθ : Measurable fun w : ((HMat p × ℝ) × (S → ℝ)) × ((Fin p → ℝ) × ℝ) => w.1.2 :=
    measurable_snd.comp measurable_fst
  have hx : Measurable fun w : ((HMat p × ℝ) × (S → ℝ)) × ((Fin p → ℝ) × ℝ) => w.2.1 :=
    measurable_fst.comp measurable_snd
  have hb : ∀ j : Fin p, Measurable fun w : ((HMat p × ℝ) × (S → ℝ)) × ((Fin p → ℝ) × ℝ) =>
      betaOrigH n w.1.1.1 S w.1.2 j := by
    intro j
    by_cases hj : j ∈ S
    · simp only [betaOrigH, dif_pos hj]
      exact (((measurable_syH n).comp hH).mul ((measurable_pi_apply _).comp hθ)).div
        ((measurable_dcolH n j).comp hH)
    · simp only [betaOrigH, dif_neg hj]
      exact measurable_const
  unfold fittedMeanH
  exact (measurable_ybarH.comp hH).add (Finset.measurable_sum _ fun j _ =>
    (((measurable_pi_apply j).comp hx).sub ((measurable_xbarH j).comp hH)).mul (hb j))

lemma measurable_dHH (tr : TruthSeq) (n : ℕ) (S : Finset (Fin (tr.p n))) :
    Measurable fun x : (HMat (tr.p n) × ℝ) × (S → ℝ) => dHH tr n x.1.1 S x.2 x.1.2 := by
  have hz2 : Measurable fun w : ((HMat (tr.p n) × ℝ) × (S → ℝ)) × ((Fin (tr.p n) → ℝ) × ℝ) => w.2.2 :=
    measurable_snd.comp measurable_snd
  have hz1 : Measurable fun w : ((HMat (tr.p n) × ℝ) × (S → ℝ)) × ((Fin (tr.p n) → ℝ) × ℝ) => w.2.1 :=
    measurable_fst.comp measurable_snd
  have hs : Measurable fun w : ((HMat (tr.p n) × ℝ) × (S → ℝ)) × ((Fin (tr.p n) → ℝ) × ℝ) =>
      sigma2OrigH n w.1.1.1 w.1.1.2 := by
    unfold sigma2OrigH
    exact (((measurable_syH n).comp (measurable_fst.comp (measurable_fst.comp measurable_fst))).pow_const 2).mul
      (measurable_snd.comp (measurable_fst.comp measurable_fst))
  have hf : Measurable fun w : ((HMat (tr.p n) × ℝ) × (S → ℝ)) × ((Fin (tr.p n) → ℝ) × ℝ) =>
      ENNReal.ofReal (Real.sqrt (phi (fittedMeanH n w.1.1.1 S w.1.2 w.2.1) (sigma2OrigH n w.1.1.1 w.1.1.2) w.2.2 *
        phi (tr.trueMean n w.2.1) (tr.σ n ^ 2) w.2.2)) :=
    ((measurable_phi_param (measurable_fittedMeanH n S) hs hz2).mul
      (measurable_phi_param ((measurable_trueMean tr n).comp hz1) measurable_const hz2)).sqrt.ennreal_ofReal
  have hl := hf.lintegral_prod_right' (ν := (tr.Px n).prod (volume : Measure ℝ))
  unfold dHH hellinger
  exact (measurable_const.sub hl.ennreal_toReal).sqrt

/-! ### The posterior mass of an event as a measurable function of `H_n` (Tonelli) -/

/-- An event about a draw, written through `H` (so that it can be read on the space of `H`). -/
abbrev HDrawEvent (p : ℕ) := (S : Finset (Fin p)) → HMat p → (S → ℝ) → ℝ → Prop

open Classical in
/-- `∫_{v>0} ∫_{ℝ^S} 1_E · prior · likelihood`, from `H`. -/
def intH (n : ℕ) {p : ℕ} (E' : HDrawEvent p) (S : Finset (Fin p)) (H : HMat p) : ℝ≥0∞ :=
  ∫⁻ v in Set.Ioi (0 : ℝ), ∫⁻ θ : S → ℝ, if E' S H θ v then ENNReal.ofReal (jointH n H S θ v) else 0

/-- `postNum`, from `H`. -/
def numH (n : ℕ) {p : ℕ} (E' : HDrawEvent p) (H : HMat p) : ℝ≥0∞ := ∑ S ∈ OmegaH n H, intH n E' S H

lemma postNum_eq_numH {n p : ℕ} (hn : n ≠ 0) (D : Data n p) (E : DrawEvent p) (E' : HDrawEvent p)
    (hE : ∀ S θ v, E S θ v ↔ E' S (gramHn D) θ v) : postNum D E = numH n E' (gramHn D) := by
  unfold postNum numH intH
  rw [OmegaH_gramHn hn]
  refine Finset.sum_congr rfl fun S _ => ?_
  refine lintegral_congr fun v => lintegral_congr fun θ => ?_
  rw [jointH_gramHn hn]
  by_cases h : E S θ v
  · rw [if_pos h, if_pos ((hE S θ v).1 h)]
  · rw [if_neg h, if_neg fun h' => h ((hE S θ v).2 h')]

open Classical in
lemma measurable_integrand (n : ℕ) {p : ℕ} (E' : HDrawEvent p) (S : Finset (Fin p))
    (hE : MeasurableSet {x : (HMat p × ℝ) × (S → ℝ) | E' S x.1.1 x.2 x.1.2}) :
    Measurable fun x : (HMat p × ℝ) × (S → ℝ) =>
      if E' S x.1.1 x.2 x.1.2 then ENNReal.ofReal (jointH n x.1.1 S x.2 x.1.2) else 0 :=
  Measurable.ite hE (measurable_jointH n S).ennreal_ofReal measurable_const

lemma measurable_intH (n : ℕ) {p : ℕ} (E' : HDrawEvent p) (S : Finset (Fin p))
    (hE : MeasurableSet {x : (HMat p × ℝ) × (S → ℝ) | E' S x.1.1 x.2 x.1.2}) :
    Measurable (intH n E' S) := by
  have h1 := (measurable_integrand n E' S hE).lintegral_prod_right' (ν := (volume : Measure (S → ℝ)))
  have h2 := h1.lintegral_prod_right' (ν := (volume : Measure ℝ).restrict (Set.Ioi (0 : ℝ)))
  exact h2

/-- **Tonelli step of Lemma 4.2.** The posterior mass of a measurable event is a measurable function of `H`. -/
theorem measurable_numH (n : ℕ) {p : ℕ} (E' : HDrawEvent p)
    (hE : ∀ S : Finset (Fin p), MeasurableSet {x : (HMat p × ℝ) × (S → ℝ) | E' S x.1.1 x.2 x.1.2}) :
    Measurable (numH n E') := by
  have hset : ∀ S : Finset (Fin p), MeasurableSet {H : HMat p | S ∈ OmegaH n H} :=
    fun S => measurableSet_retainedH_pred n (fun R => S ∈ omegaOf n R)
  have heq : numH n E' = fun H => ∑ S : Finset (Fin p), {H' : HMat p | S ∈ OmegaH n H'}.indicator (intH n E' S) H := by
    funext H
    unfold numH
    calc ∑ S ∈ OmegaH n H, intH n E' S H
        = ∑ S ∈ OmegaH n H, {H' : HMat p | S ∈ OmegaH n H'}.indicator (intH n E' S) H :=
          Finset.sum_congr rfl fun S hS => by simp [Set.indicator_apply, hS]
      _ = ∑ S, {H' : HMat p | S ∈ OmegaH n H'}.indicator (intH n E' S) H :=
          Finset.sum_subset (Finset.subset_univ _) fun S _ hS => by simp [Set.indicator_apply, hS]
  rw [heq]
  exact Finset.measurable_sum _ fun S _ => (measurable_intH n E' S (hE S)).indicator (hset S)

/-! ### `Ψ₁, Ψ₂, Ψ₃` (Lemma 4.2) -/

open Classical in
/-- The generic `Ψ`: `1` on the failure set, `g(Π(E ∣ D))` otherwise, written through `H`. -/
def PsiG (n : ℕ) {p : ℕ} (E' : HDrawEvent p) (g : ℝ → ℝ) (H : HMat p) : ℝ :=
  if ExcH n H then 1 else g ((numH n E' H / numH n (fun _ _ _ _ => True) H).toReal)

lemma measurable_PsiG (n : ℕ) {p : ℕ} (E' : HDrawEvent p)
    (hE : ∀ S : Finset (Fin p), MeasurableSet {x : (HMat p × ℝ) × (S → ℝ) | E' S x.1.1 x.2 x.1.2})
    {g : ℝ → ℝ} (hg : Measurable g) : Measurable (PsiG n E' g) := by
  have h1 := measurable_numH n E' hE
  have h2 := measurable_numH n (fun _ _ _ _ => True) (fun _ => MeasurableSet.const True)
  have h3 : Measurable fun H : HMat p => numH n E' H / numH n (fun _ _ _ _ => True) H := by
    first
    | exact h1.div h2
    | (simp only [div_eq_mul_inv]; exact h1.mul h2.inv)
  show Measurable fun H => PsiG n E' g H
  unfold PsiG
  exact Measurable.ite (measurableSet_ExcH n) measurable_const (hg.comp h3.ennreal_toReal)

open Classical in
lemma PsiG_gramHn {n p : ℕ} (D : Data n p) (E : DrawEvent p) (E' : HDrawEvent p) (g : ℝ → ℝ)
    (hE : ¬ Exceptional D → ∀ S θ v, E S θ v ↔ E' S (gramHn D) θ v) :
    PsiG n E' g (gramHn D) = if Exceptional D then 1 else g (postProb D E) := by
  unfold PsiG
  by_cases hD : Exceptional D
  · rw [if_pos ((ExcH_gramHn D).2 hD), if_pos hD]
  · have hn : n ≠ 0 := ne_zero_of_not_exc D hD
    rw [if_neg fun h => hD ((ExcH_gramHn D).1 h), if_neg hD]
    unfold postProb
    rw [postNum_eq_numH hn D E E' (hE hD),
      postNum_eq_numH hn D (fun _ _ _ => True) (fun _ _ _ _ => True) (fun _ _ _ => Iff.rfl)]

/-- **`Ψ₁`** (Lemma 4.2): `Π{d_H(f, f₀) > ε_n ∣ D_n}` as a function of `H_n`. -/
def Psi1 (tr : TruthSeq) (n : ℕ) (M : ℝ) : HMat (tr.p n) → ℝ :=
  PsiG n (fun S H θ v => epsN M n < dHH tr n H S θ v) id

/-- **`Ψ₂`** (Lemma 4.2): `1 - Π(S ⊇ J_n ∣ D_n)` as a function of `H_n`. -/
def Psi2 (tr : TruthSeq) (φ Cβ : ℝ) (n : ℕ) : HMat (tr.p n) → ℝ :=
  PsiG n (fun S _ _ _ => Jsel tr φ Cβ n ⊆ S) (fun t => 1 - t)

/-- **`Ψ₃`** (Lemma 4.2): `1 - Π(S₀ ∣ D_n)` as a function of `H_n`. -/
def Psi3 (tr : TruthSeq) (n : ℕ) : HMat (tr.p n) → ℝ :=
  PsiG n (fun S _ _ _ => S = tr.S0 n) (fun t => 1 - t)

theorem measurable_Psi1 (tr : TruthSeq) (n : ℕ) (M : ℝ) : Measurable (Psi1 tr n M) :=
  measurable_PsiG n (fun S H θ v => epsN M n < dHH tr n H S θ v)
    (fun S => measurableSet_lt measurable_const (measurable_dHH tr n S)) measurable_id

theorem measurable_Psi2 (tr : TruthSeq) (φ Cβ : ℝ) (n : ℕ) : Measurable (Psi2 tr φ Cβ n) :=
  measurable_PsiG n (fun S _ _ _ => Jsel tr φ Cβ n ⊆ S) (fun S => MeasurableSet.const (Jsel tr φ Cβ n ⊆ S))
    (measurable_const.sub measurable_id)

theorem measurable_Psi3 (tr : TruthSeq) (n : ℕ) : Measurable (Psi3 tr n) :=
  measurable_PsiG n (fun S _ _ _ => S = tr.S0 n) (fun S => MeasurableSet.const (S = tr.S0 n))
    (measurable_const.sub measurable_id)

open Classical in
/-- **Lemma 4.2 for `Ψ₁`.** -/
theorem Psi1_gramHn (tr : TruthSeq) (n : ℕ) (M : ℝ) (D : Data n (tr.p n)) :
    Psi1 tr n M (gramHn D) =
      if Exceptional D then 1 else postProb D (fun S θ v => epsN M n < dH tr n D S θ v) :=
  PsiG_gramHn D (fun S θ v => epsN M n < dH tr n D S θ v) (fun S H θ v => epsN M n < dHH tr n H S θ v) id
    fun hD S θ v => by simp only [dHH_gramHn tr (ne_zero_of_not_exc D hD), iff_self]

open Classical in
/-- **Lemma 4.2 for `Ψ₂`.** -/
theorem Psi2_gramHn (tr : TruthSeq) (φ Cβ : ℝ) (n : ℕ) (D : Data n (tr.p n)) :
    Psi2 tr φ Cβ n (gramHn D) =
      if Exceptional D then 1 else 1 - postProb D (fun S _ _ => Jsel tr φ Cβ n ⊆ S) :=
  PsiG_gramHn D (fun S _ _ => Jsel tr φ Cβ n ⊆ S) (fun S _ _ _ => Jsel tr φ Cβ n ⊆ S) (fun t => 1 - t)
    fun _ _ _ _ => Iff.rfl

open Classical in
/-- **Lemma 4.2 for `Ψ₃`.** -/
theorem Psi3_gramHn (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)) :
    Psi3 tr n (gramHn D) = if Exceptional D then 1 else 1 - postModel D (tr.S0 n) :=
  PsiG_gramHn D (fun S _ _ => S = tr.S0 n) (fun S _ _ _ => S = tr.S0 n) (fun t => 1 - t)
    fun _ _ _ _ => Iff.rfl

/-- The failure events of Part II(i) are preimages of measurable sets under `H_n`. -/
lemma Psi1_event (tr : TruthSeq) (n : ℕ) (M u : ℝ) :
    ∃ B : Set (Matrix (Fin (tr.p n + 2)) (Fin (tr.p n + 2)) ℝ), MeasurableSet B ∧
      {D : Data n (tr.p n) | Exceptional D ∨
        u < postProb D (fun S θ v => epsN M n < dH tr n D S θ v)} = gramHn ⁻¹' B := by
  refine ⟨{H | ExcH n H} ∪ {H | u < Psi1 tr n M H},
    (measurableSet_ExcH n).union (measurableSet_lt measurable_const (measurable_Psi1 tr n M)), ?_⟩
  ext D
  simp only [Set.mem_setOf_eq, Set.mem_preimage, Set.mem_union, ExcH_gramHn, Psi1_gramHn]
  by_cases hD : Exceptional D <;> simp [hD]

/-- The failure events of Part II(ii)(a) are preimages of measurable sets under `H_n`. -/
lemma Psi2_event (tr : TruthSeq) (φ Cβ : ℝ) (n : ℕ) (u : ℝ) :
    ∃ B : Set (Matrix (Fin (tr.p n + 2)) (Fin (tr.p n + 2)) ℝ), MeasurableSet B ∧
      {D : Data n (tr.p n) | Exceptional D ∨
        u < 1 - postProb D (fun S _ _ => Jsel tr φ Cβ n ⊆ S)} = gramHn ⁻¹' B := by
  refine ⟨{H | ExcH n H} ∪ {H | u < Psi2 tr φ Cβ n H},
    (measurableSet_ExcH n).union (measurableSet_lt measurable_const (measurable_Psi2 tr φ Cβ n)), ?_⟩
  ext D
  simp only [Set.mem_setOf_eq, Set.mem_preimage, Set.mem_union, ExcH_gramHn, Psi2_gramHn]
  by_cases hD : Exceptional D <;> simp [hD]

/-- The failure events of Part II(ii)(b) are preimages of measurable sets under `H_n`. -/
lemma Psi3_event (tr : TruthSeq) (n : ℕ) (u : ℝ) :
    ∃ B : Set (Matrix (Fin (tr.p n + 2)) (Fin (tr.p n + 2)) ℝ), MeasurableSet B ∧
      {D : Data n (tr.p n) | Exceptional D ∨ u < 1 - postModel D (tr.S0 n)} = gramHn ⁻¹' B := by
  refine ⟨{H | ExcH n H} ∪ {H | u < Psi3 tr n H},
    (measurableSet_ExcH n).union (measurableSet_lt measurable_const (measurable_Psi3 tr n)), ?_⟩
  ext D
  simp only [Set.mem_setOf_eq, Set.mem_preimage, Set.mem_union, ExcH_gramHn, Psi3_gramHn]
  by_cases hD : Exceptional D <;> simp [hD]

/-! ## Inequality (K) and Proposition 4.3 (transfer) -/

/-- **Inequality (K).** `P_n^H(B) ≤ C_K G_n^H(B)^γ + C_K e^{-c_K n}` for every measurable `B` and every `n ≥ n_K`,
with `C_K, c_K > 0` and `γ ∈ (0, 1]`; `P_n^H`, `G_n^H` are the laws of `H_n` under the data and under the Gaussian
reference `G_n = tr.iidLaw n`. -/
def TransferIneqK (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n)))
    (CK cK γ : ℝ) (nK : ℕ) : Prop :=
  0 < CK ∧ 0 < cK ∧ 0 < γ ∧ γ ≤ 1 ∧
  ∀ (n : ℕ), nK ≤ n → ∀ B : Set (Matrix (Fin (tr.p n + 2)) (Fin (tr.p n + 2)) ℝ),
    MeasurableSet B →
    (P n).map gramHn B ≤ ENNReal.ofReal CK * ((tr.iidLaw n).map gramHn B) ^ γ +
      ENNReal.ofReal (CK * Real.exp (-(cK * (n : ℝ))))

/-- `C_K n^{-a} + C_K e^{-c_K n} ≤ n^{-b}` for all large `n`, when `0 < b < a`. -/
lemma transfer_rate_eventually {CK cK a b : ℝ} (hCK : 0 < CK) (hcK : 0 < cK) (hb : 0 < b) (hab : b < a) :
    ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
      CK * (n : ℝ) ^ (-a) + CK * Real.exp (-(cK * n)) ≤ (n : ℝ) ^ (-b) := by
  have h1 : Tendsto (fun x : ℝ => x ^ (-(a - b))) atTop (𝓝 0) := tendsto_rpow_neg_atTop (by linarith)
  have h2 : Tendsto (fun x : ℝ => x ^ b * Real.exp (-cK * x)) atTop (𝓝 0) :=
    tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero b cK hcK
  have hε : 0 < 1 / (2 * CK) := div_pos one_pos (mul_pos two_pos hCK)
  have e1 := (h1.comp tendsto_natCast_atTop_atTop).eventually (gt_mem_nhds hε)
  have e2 := (h2.comp tendsto_natCast_atTop_atTop).eventually (gt_mem_nhds hε)
  obtain ⟨N, hN⟩ := eventually_atTop.1 (e1.and (e2.and (eventually_ge_atTop 1)))
  refine ⟨N, fun n hn => ?_⟩
  obtain ⟨k1, k2, k3⟩ := hN n hn
  have k1' : (n : ℝ) ^ (-(a - b)) < 1 / (2 * CK) := k1
  have k2' : (n : ℝ) ^ b * Real.exp (-cK * n) < 1 / (2 * CK) := k2
  have hx : (0 : ℝ) < n := by exact_mod_cast k3
  have hsplit1 : (n : ℝ) ^ (-a) = (n : ℝ) ^ (-b) * (n : ℝ) ^ (-(a - b)) := by
    rw [← Real.rpow_add hx]
    congr 1
    ring
  have hpow : (n : ℝ) ^ b * (n : ℝ) ^ (-b) = 1 := by
    rw [← Real.rpow_add hx]
    simp
  have hsplit2 : Real.exp (-(cK * n)) = ((n : ℝ) ^ b * Real.exp (-cK * n)) * (n : ℝ) ^ (-b) := by
    have e : -(cK * (n : ℝ)) = -cK * n := by ring
    calc Real.exp (-(cK * n)) = Real.exp (-cK * n) * ((n : ℝ) ^ b * (n : ℝ) ^ (-b)) := by
          rw [hpow, mul_one, e]
      _ = _ := by ring
  have hy : 0 < (n : ℝ) ^ (-b) := Real.rpow_pos_of_pos hx _
  have h2CK : CK * (1 / (2 * CK)) = 1 / 2 := by
    rw [show CK * (1 / (2 * CK)) = 1 / 2 * (CK / CK) by ring, div_self hCK.ne', mul_one]
  have i1 : CK * (n : ℝ) ^ (-(a - b)) ≤ 1 / 2 := by
    have := mul_lt_mul_of_pos_left k1' hCK
    linarith
  have i2 : CK * ((n : ℝ) ^ b * Real.exp (-cK * n)) ≤ 1 / 2 := by
    have := mul_lt_mul_of_pos_left k2' hCK
    linarith
  rw [hsplit1, hsplit2]
  nlinarith [mul_le_mul_of_nonneg_left i1 hy.le, mul_le_mul_of_nonneg_left i2 hy.le]

/-- `C_K e^{-c_K n} ≤ ε/2` for all large `n`. -/
lemma transfer_exp_index {CK cK ε : ℝ} (hCK : 0 < CK) (hcK : 0 < cK) (hε : 0 < ε) :
    ∃ N : ℕ, ∀ n : ℕ, N ≤ n → CK * Real.exp (-(cK * n)) ≤ ε / 2 := by
  have h : Tendsto (fun n : ℕ => Real.exp (-(cK * (n : ℝ)))) atTop (𝓝 0) :=
    Real.tendsto_exp_neg_atTop_nhds_zero.comp (tendsto_natCast_atTop_atTop.const_mul_atTop hcK)
  obtain ⟨N, hN⟩ := eventually_atTop.1 (h.eventually (gt_mem_nhds (div_pos hε (mul_pos two_pos hCK))))
  refine ⟨N, fun n hn => ?_⟩
  have h1 : Real.exp (-(cK * n)) < ε / (2 * CK) := hN n hn
  rw [lt_div_iff₀ (mul_pos two_pos hCK)] at h1
  nlinarith

/-- One transfer step of Proposition 4.3(ii): a `G_n^H`-probability at most `ε' = (ε/(2C_K))^{1/γ}` becomes a
`P_n^H`-probability at most `ε` once `C_K e^{-c_K n} ≤ ε/2`. -/
lemma transfer_event {tr : TruthSeq} {P : ∀ n, Measure (Data n (tr.p n))} {CK cK γ : ℝ} {nK n : ℕ}
    (hK : TransferIneqK tr P CK cK γ nK) (hn : nK ≤ n)
    {B : Set (Matrix (Fin (tr.p n + 2)) (Fin (tr.p n + 2)) ℝ)} (hB : MeasurableSet B)
    {ε : ℝ} (hε : 0 < ε)
    (hG : tr.iidLaw n (gramHn ⁻¹' B) ≤ ENNReal.ofReal ((ε / (2 * CK)) ^ (1 / γ)))
    (hexp : CK * Real.exp (-(cK * n)) ≤ ε / 2) :
    P n (gramHn ⁻¹' B) ≤ ENNReal.ofReal ε := by
  unfold TransferIneqK at hK
  obtain ⟨hCK, -, hγ, -, hKn⟩ := hK
  have hq : 0 < ε / (2 * CK) := div_pos hε (mul_pos two_pos hCK)
  have h1 : ((ε / (2 * CK)) ^ (1 / γ)) ^ γ = ε / (2 * CK) := by
    rw [← Real.rpow_mul hq.le, one_div_mul_cancel hγ.ne', Real.rpow_one]
  have h2 : CK * (ε / (2 * CK)) = ε / 2 := by
    rw [show CK * (ε / (2 * CK)) = ε / 2 * (CK / CK) by ring, div_self hCK.ne', mul_one]
  rw [← Measure.map_apply measurable_gramHn hB]
  calc (P n).map gramHn B
      ≤ ENNReal.ofReal CK * ((tr.iidLaw n).map gramHn B) ^ γ +
          ENNReal.ofReal (CK * Real.exp (-(cK * (n : ℝ)))) := hKn n hn B hB
    _ ≤ ENNReal.ofReal CK * (ENNReal.ofReal ((ε / (2 * CK)) ^ (1 / γ))) ^ γ + ENNReal.ofReal (ε / 2) := by
        rw [Measure.map_apply measurable_gramHn hB]
        exact add_le_add (mul_le_mul_left' (ENNReal.rpow_le_rpow hG hγ.le) _) (ENNReal.ofReal_le_ofReal hexp)
    _ = ENNReal.ofReal ε := by
        rw [ENNReal.ofReal_rpow_of_nonneg (Real.rpow_pos_of_pos hq _).le hγ.le, h1, ← ENNReal.ofReal_mul hCK.le,
          h2, ← ENNReal.ofReal_add (half_pos hε).le (half_pos hε).le]
        congr 1
        ring

/-- **Proposition 4.3(i) (transfer, density contraction).** Assume A9″, A10, the candidate A3–A6, valid Theorem 1
reference constants `(c_H^ref, M_0)` and (K). Then for every `η < γ`, every `M ≥ M_0` and all large `n`:
`P*[Π{d_H(f, f₀) > ε_n ∣ D_n^𝒞} > n^{-c_H M}] ≤ n^{-c_H M}` with `c_H = η c_H^ref` (failures counted). For
`η ≤ 0` the bound is trivial (`n^{-c_H M} ≥ 1`). -/
theorem transfer_part2_dist (sC : ℕ) (A L cψ κbar cHref M0 CK cK γ : ℝ) (nK : ℕ)
    (hThm1 : IsThm1DistConst sC A L cψ κbar cHref M0)
    (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)) (P : ∀ n, Measure (Data n (tr.p n)))
    (hCP : CandidateProjection tr Q P) (hSp : Sparsity tr sC) (hDim : Dimension tr A)
    (hSG : SubGaussian tr L) (hNC : NoNearCollinearity tr cψ) (hSNR : BoundedSNR tr κbar)
    (hK : TransferIneqK tr P CK cK γ nK) :
    ∀ η : ℝ, η < γ → ∀ M : ℝ, M0 ≤ M →
      ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
        P n {D | Exceptional D ∨
            (n : ℝ) ^ (-(η * cHref * M)) < postProb D (fun S θ v => epsN M n < dH tr n D S θ v)}
          ≤ ENNReal.ofReal ((n : ℝ) ^ (-(η * cHref * M))) := by
  intro η hη M hM
  unfold IsThm1DistConst at hThm1
  obtain ⟨hc, hM0, hT⟩ := hThm1
  have hK' := hK
  unfold TransferIneqK at hK'
  obtain ⟨hCK, hcK, hγ, hγ1, hKn⟩ := hK'
  have hMpos : 0 < M := by linarith
  have hcM : 0 < cHref * M := mul_pos hc hMpos
  by_cases hη0 : η ≤ 0
  · refine ⟨1, fun n hn => ?_⟩
    have hPprob : IsProbabilityMeasure (P n) := by
      rw [hCP.law n]
      haveI := hCP.Q_prob n
      infer_instance
    have hexp : 0 ≤ -(η * cHref * M) := by nlinarith
    have h1 : (1 : ℝ) ≤ (n : ℝ) ^ (-(η * cHref * M)) :=
      Real.one_le_rpow (by exact_mod_cast hn) hexp
    calc P n _ ≤ 1 := prob_le_one
      _ = ENNReal.ofReal 1 := ENNReal.ofReal_one.symm
      _ ≤ ENNReal.ofReal ((n : ℝ) ^ (-(η * cHref * M))) := ENNReal.ofReal_le_ofReal h1
  · push_neg at hη0
    obtain ⟨n1, hn0⟩ := hT tr (fun n => tr.iidLaw n) hCP.toRefGL hSp hDim hSG hNC hSNR M hM
    have hb : 0 < η * cHref * M := mul_pos (mul_pos hη0 hc) hMpos
    have hab : η * cHref * M < cHref * M * γ := by
      nlinarith [mul_lt_mul_of_pos_right hη hcM]
    obtain ⟨N, hN⟩ := transfer_rate_eventually hCK hcK hb hab
    refine ⟨max (max n1 nK) (max N 1), fun n hn => ?_⟩
    simp only [max_le_iff] at hn
    obtain ⟨⟨hn1', hnK⟩, hnN, hn1⟩ := hn
    have hnR : (1 : ℝ) ≤ n := by exact_mod_cast hn1
    obtain ⟨B, hB, hBeq⟩ := Psi1_event tr n M ((n : ℝ) ^ (-(η * cHref * M)))
    have hsub : gramHn ⁻¹' B ⊆ {D : Data n (tr.p n) | Exceptional D ∨
        (n : ℝ) ^ (-(cHref * M)) < postProb D (fun S θ v => epsN M n < dH tr n D S θ v)} := by
      rw [← hBeq]
      intro D hD
      rcases hD with hD | hD
      · exact Or.inl hD
      · refine Or.inr (lt_of_le_of_lt (Real.rpow_le_rpow_of_exponent_le hnR ?_) hD)
        nlinarith [mul_le_mul_of_nonneg_right (show η ≤ 1 by linarith) hcM.le]
    have hG : (tr.iidLaw n).map gramHn B ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cHref * M))) := by
      rw [Measure.map_apply measurable_gramHn hB]
      exact (measure_mono hsub).trans (hn0 n hn1')
    have hpow : ((n : ℝ) ^ (-(cHref * M))) ^ γ = (n : ℝ) ^ (-(cHref * M * γ)) := by
      rw [← Real.rpow_mul (Nat.cast_nonneg n)]
      congr 1
      ring
    rw [hBeq, ← Measure.map_apply measurable_gramHn hB]
    calc (P n).map gramHn B
        ≤ ENNReal.ofReal CK * ((tr.iidLaw n).map gramHn B) ^ γ +
            ENNReal.ofReal (CK * Real.exp (-(cK * (n : ℝ)))) := hKn n hnK B hB
      _ ≤ ENNReal.ofReal CK * (ENNReal.ofReal ((n : ℝ) ^ (-(cHref * M)))) ^ γ +
            ENNReal.ofReal (CK * Real.exp (-(cK * (n : ℝ)))) :=
          add_le_add_right (mul_le_mul_left' (ENNReal.rpow_le_rpow hG hγ.le) _) _
      _ = ENNReal.ofReal (CK * (n : ℝ) ^ (-(cHref * M * γ)) + CK * Real.exp (-(cK * (n : ℝ)))) := by
          rw [ENNReal.ofReal_rpow_of_nonneg (by positivity) hγ.le, hpow, ← ENNReal.ofReal_mul hCK.le,
            ← ENNReal.ofReal_add (mul_nonneg hCK.le (by positivity)) (mul_nonneg hCK.le (Real.exp_pos _).le)]
      _ ≤ ENNReal.ofReal ((n : ℝ) ^ (-(η * cHref * M))) := ENNReal.ofReal_le_ofReal (hN n hnN)

/-- **Proposition 4.3(ii) (transfer, selection).** Fix `s_𝒞, A, L, c_ψ, κ̄, φ`, `C_β > C_sel(s_𝒞, A)` and the
constants `(C_K, c_K, γ, n_K)` of (K). For every `ε > 0` there are `K_ε`, `n_ε` (chosen before the law: those of
Theorem 2 at `ε' = (ε/(2C_K))^{1/γ}`, with `n_ε` also beyond `n_K`, the index where `C_K e^{-c_K n} ≤ ε/2`, and the
index where `K_ε r_n < 1/2`) such that every law satisfying A9″, A10, `|S₀^𝒞| ≥ 1`, the candidate A3–A6, A7′(a)
and (K) satisfies the Part II(ii) conclusions; the deterministic `J_n = ∅` and PIP clauses hold on every data set
with a defined posterior. -/
theorem transfer_part2_select (sC : ℕ) (A L cψ κbar φ Cβ : ℝ)
    (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ) (hκbar : 0 < κbar)
    (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hCβ : Csel sC A < Cβ) (CK cK γ : ℝ) (nK : ℕ) :
    (∀ ε : ℝ, 0 < ε → ∃ Kε : ℝ, ∃ nε : ℕ,
      ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
        (P : ∀ n, Measure (Data n (tr.p n))),
        CandidateProjection tr Q P →
        Sparsity tr sC →
        (∀ n : ℕ, 1 ≤ (tr.S0 n).card) →
        Dimension tr A →
        SubGaussian tr L →
        NoNearCollinearity tr cψ →
        BoundedSNR tr κbar →
        SmallSetFloor tr A φ →
        TransferIneqK tr P CK cK γ nK →
        (∀ n : ℕ, max (nWindow tr sC A L cψ) nε ≤ n →
          P n {D | Exceptional D ∨ Kε * rN n < 1 - postProb D (fun S _ _ => Jsel tr φ Cβ n ⊆ S)}
              ≤ ENNReal.ofReal ε ∧
          P n {D | Exceptional D ∨ ∃ j ∈ Jsel tr φ Cβ n, Kε * rN n < 1 - pip D j}
              ≤ ENNReal.ofReal ε) ∧
        (∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n) →
          ∀ n : ℕ, max (nWindow tr sC A L cψ) (max nβ nε) ≤ n →
            P n {D | Exceptional D ∨ Kε * rN n < 1 - postModel D (tr.S0 n)} ≤ ENNReal.ofReal ε ∧
            ∀ hpm : Data n (tr.p n) → Finset (Fin (tr.p n)),
              (∀ D, ¬ Exceptional D → IsHPM D (hpm D)) →
              P n {D | Exceptional D ∨ hpm D ≠ tr.S0 n ∨ mpm D ≠ tr.S0 n} ≤ ENNReal.ofReal ε)) ∧
    (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), Jsel tr φ Cβ n = ∅ → ¬ Exceptional D →
      postProb D (fun S _ _ => Jsel tr φ Cβ n ⊆ S) = 1) ∧
    (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), ¬ Exceptional D →
      ∀ j : Fin (tr.p n), |pip D j - (if j ∈ tr.S0 n then 1 else 0)| ≤ 1 - postModel D (tr.S0 n)) := by
  have hTS := thm_th_select sC A L cψ κbar φ Cβ hA hL hcψ hκbar hφ0 hφ1 hCβ
  refine ⟨fun ε hε => ?_, hTS.2.1, hTS.2.2.1⟩
  by_cases hpar : 0 < CK ∧ 0 < cK ∧ 0 < γ ∧ γ ≤ 1
  swap
  · refine ⟨0, 0, fun tr Q P _ _ _ _ _ _ _ _ hK => ?_⟩
    exfalso
    unfold TransferIneqK at hK
    obtain ⟨h1, h2, h3, h4, -⟩ := hK
    exact hpar ⟨h1, h2, h3, h4⟩
  obtain ⟨hCK, hcK, hγ, -⟩ := hpar
  have hq : 0 < ε / (2 * CK) := div_pos hε (mul_pos two_pos hCK)
  have hε' : 0 < (ε / (2 * CK)) ^ (1 / γ) := Real.rpow_pos_of_pos hq _
  obtain ⟨K', n', hsel⟩ := hTS.1 _ hε'
  obtain ⟨nE, hnE⟩ := transfer_exp_index hCK hcK hε
  have hK1 : 0 < max K' 1 := lt_of_lt_of_le one_pos (le_max_right _ _)
  obtain ⟨nH, hnH⟩ := TS.PD.exists_rate_index hK1 (by norm_num : (0 : ℝ) < 1 / 2)
  refine ⟨K', max (max n' nK) (max nE nH), fun tr Q P hCP hSp hs0 hDim hSG hNC hSNR hFl hK => ?_⟩
  obtain ⟨ha, hb⟩ := hsel tr (fun n => tr.iidLaw n) (hCP.toRefSel hSp hs0 hDim hSG hNC hSNR hFl)
  have hKr : ∀ n : ℕ, nH ≤ n → K' * rN n < 1 / 2 := fun n hn =>
    lt_of_le_of_lt (mul_le_mul_of_nonneg_right (le_max_left _ _) (Real.sqrt_nonneg _)) (hnH n hn)
  refine ⟨fun n hn => ?_, fun nβ hβ n hn => ?_⟩
  · -- (a): `Π(S ⊇ J_n) = 1 - O_P(r_n)` through `Ψ₂`, then `max_{j∈J_n}(1 - PIP_j)` by (D7)
    simp only [max_le_iff] at hn
    obtain ⟨hnW, ⟨hn', hnK⟩, hnE', -⟩ := hn
    obtain ⟨B, hB, hBeq⟩ := Psi2_event tr φ Cβ n (K' * rN n)
    have hGa := (ha n (max_le_iff.2 ⟨hnW, hn'⟩)).1
    have hPa : P n {D | Exceptional D ∨ K' * rN n < 1 - postProb D (fun S _ _ => Jsel tr φ Cβ n ⊆ S)}
        ≤ ENNReal.ofReal ε := by
      rw [hBeq]
      refine transfer_event hK hnK hB hε ?_ (hnE n hnE')
      rw [← hBeq]
      exact hGa
    refine ⟨hPa, le_trans (measure_mono ?_) hPa⟩
    intro D hD
    rcases hD with hD | ⟨j, hj, hjD⟩
    · exact Or.inl hD
    · by_cases hE : Exceptional D
      · exact Or.inl hE
      · exact Or.inr (lt_of_lt_of_le hjD (TS.one_sub_pip_le (TS.one_le_of_not_exceptional D hE) D hE hj))
  · -- (b): `1 - Π(S₀) = O_P(r_n)` through `Ψ₃`, then `HPM = MPM = S₀` by (D7)
    simp only [max_le_iff] at hn
    obtain ⟨hnW, hnβ, ⟨hn', hnK⟩, hnE', hnH'⟩ := hn
    obtain ⟨B, hB, hBeq⟩ := Psi3_event tr n (K' * rN n)
    have hGb := hb nβ hβ n (max_le_iff.2 ⟨hnW, max_le_iff.2 ⟨hnβ, hn'⟩⟩)
    have hPb : P n {D | Exceptional D ∨ K' * rN n < 1 - postModel D (tr.S0 n)} ≤ ENNReal.ofReal ε := by
      rw [hBeq]
      refine transfer_event hK hnK hB hε ?_ (hnE n hnE')
      rw [← hBeq]
      exact hGb
    refine ⟨hPb, fun hpm hH => le_trans (measure_mono ?_) hPb⟩
    intro D hD
    have hD' : Exceptional D ∨ hpm D ≠ tr.S0 n ∨ mpm D ≠ tr.S0 n := hD
    by_cases hE : Exceptional D
    · exact Or.inl hE
    · refine Or.inr ?_
      by_contra hlt
      push_neg at hlt
      have hhalf : 1 / 2 < postModel D (tr.S0 n) := by linarith [hKr n hnH']
      obtain ⟨h1, h2⟩ := TS.hpm_mpm_of_half (TS.one_le_of_not_exceptional D hE) D hE (tr.S0 n) hhalf
      rcases hD' with h | h | h
      · exact hE h
      · exact h (h1 _ (hH D hE))
      · exact h h2

end SmcBvs
