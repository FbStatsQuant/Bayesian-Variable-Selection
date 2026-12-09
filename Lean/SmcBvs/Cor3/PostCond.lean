import SmcBvs.Cor3.Statement
import SmcBvs.ThmM.PostP
import SmcBvs.Cor2G.DetFacts

/-!
# Corollary 3 (`cor:coef`): the posterior given a model (W2-PostCond)

Source: `Manuscript/jrssb_draft/appendix/A5_cor3.tex`, Lemma `A5:Q` (l.252–265), Lemma `A5:C` (l.267–311),
Step 1 of (I-b) (`A5:mix`, l.376–391) and Step 1 of (II-b) (TV line, `A5:tv`, l.503–515);
`Theory_work/Dept/cor3/COR3.md` C.3, C.5 Step 1, C.7 Step 1.

All hypotheses are explicit binders; no `variable` blocks, no instances, no axioms.

## Contents
* **Per-model masses.** `modelNum D S E` (the slice of `postNum` at the model `S`), `postNum_eq_sum_modelNum`
  (`rfl`, every `E`), `modelNum_le_true`, `modelNum_true` (`= π(S) m(S)`), `c3_postNum_true_pos`,
  `c3_postNum_true_ne_top`, `postModel_eq_of_mem`, `postModel_eq_zero_of_not_mem`, `sum_postModel_eq_one`,
  `postProbCond_eq` (`Π(E ∣ S, D) = m_S(E)/m_S`), and the basic facts of a data set with a defined posterior
  (`c3_two_le`, `c3_sy_pos`, `c3_dcol_pos`).
* **Lemma `A5:Q`** (ridge sandwich): `QS_ge_proj'` and `QS_le_split'`
  (`‖(I-P_S)ỹ‖² ≤ Q_S ≤ ‖(I-P_S)ỹ‖² + (1+1/g)/(n+1) ‖P_Sỹ‖²` when `G_S ⪰ g I`, `g > 0`), `QS_empty`
  (`Q_∅ = ‖ỹ‖²`), `sum_ystd_sq` (`‖ỹ‖² = n - 1`), `QS_le_n_sub_one` (`Q_S ≤ Q_∅ = n - 1`).
* **Lemma `A5:C`.** (i) `condMeanV_le_two` (`E[σ² ∣ S, D] ≤ 2 s_y²`, `n ≥ 3`, every `S` including `∅`),
  `condMeanV_pos`, `condVarV_eq` (`Var = E²/(ν-2)`); (ii) the Markov bound `postProbCond_le_of_wsq` for the
  weighted squared error `∑_j (w_j (β_j - b_j))²` (see deviation D-PC1); (iii) `betaBar_eq_of_mem`;
  (iv) `Hmat_mulVec_slabMean_sub` (`H_S(θ̄_S - θ°) = n X_Sᵀ u - (G_S+I)θ°` when `ỹ = X_S θ° + u`).
* **(I-b) Step 1** (`A5:mix`): `postProb_le_mixture`, with the complement identity `postProb_not_add`.
* **(II-b) Step 1**: the TV line `postProb_sub_postProbCond_abs_le` (every event, no measurability), the combined
  TV + Markov bound `postProb_le_tv_markov`, the remainder `RnCoef` with `RnCoef_nonneg` and
  `postProb_stdNorm_le_RnCoef` (item 3 of `cor_coef_IIb`, first two clauses).

## Deviations (constants only)
* **D-PC1.** Lemma `A5:C`(ii) is an *identity* for `E[‖β_S - b°‖² ∣ S, D]` with the trace
  `n E[v ∣ S, D] tr(D̂_S⁻¹ H_S⁻¹ D̂_S⁻¹)`. Here it is used only through Markov, in the upper-bound form
  `E[∑_j (w_j(β_j - b_j))² ∣ S, D] ≤ condWSq D S w b λ :=
     2 ∑_j (w_j(b̄_{S,j} - b_j))² + 2 (∑_{j∈S} (w_j/d_j)²) · |S| n E[σ² ∣ S, D] / λ`
  for any `λ > 0` with `H_S ⪰ λ I` (`(a+b)² ≤ 2a² + 2b²`, `E‖θ - m_S‖² ≤ |S| n v/λ` from
  `ThmM.lintegral_sqnorm_gauss_le`, and `∑_j c_j x_j² ≤ (∑_j c_j) ‖x‖²`). This doubles both terms and replaces the
  trace by `|S| (∑_j (w_j/d_j)²)/λ`; with `λ = (n+1) g + 1`, `g ≤ λ_min(G_S)`, the order `n · E/λ = O(1/g)` of
  the paper's trace term is kept, which is all that (I-b) Step 2 and (II-b) Step 2 use. The choice used in
  `RnCoef` is `λ = lamS D S = (n+1) max(0, λ_min(G_S)) + 1` (always valid, `quad_Hmat_ge_lamS`).
* **D-PC2.** `RnCoef tr n D = (n/σ_𝒞²) condWSq D S₀ (sd) (β^𝒞) (lamS D S₀)` on data sets with a defined
  posterior and `σ_𝒞 > 0`, else `0`; the paper's `R_n` is `(n/σ_𝒞²) E[‖β - β^𝒞‖²_st ∣ S₀, D]`, which is at most
  this. The Markov bound `postProb_stdNorm_le_RnCoef` holds for every `M > 0` on every data set with a defined
  posterior (when `Π(S₀ ∣ D) = 0` it is trivial).
* **D-PC3.** `A5:mix` is proved with the weights `Π(S ∣ D)` and the conditional probabilities `Π(E ∣ S, D)`
  (`postProb_le_mixture`); the paper drops the weights (`≤ 1`). The case `S = ∅` is not excluded from the sum: it
  contributes `Π(∅ ∣ D) Π(E ∣ ∅, D)`, which is `0` for the events used (both `β` and `β^𝒞` vanish).
* Not formalised here (not used by the Cor 3 Lean route at this checkpoint): the inverse-Hessian diagonal bound,
  the data-level form of `A5:C`(iv) (centring of `yʳ = a + Xʳ_S b° + u`) and its `A_n⁻¹ ĉ_{Su}` display, and the
  positivity of `Π(S ∣ D)` for each `S ∈ Ω`.
-/

noncomputable section
open MeasureTheory Matrix
open scoped ENNReal BigOperators

namespace SmcBvs.Cor3

/-! ## 1. Basic facts of a data set with a defined posterior -/

/-- A data set with a defined posterior has `n ≥ 2` (a response of length `≤ 1` is constant). -/
lemma c3_two_le {n p : ℕ} (D : Data n p) (hD : ¬ Exceptional D) : 2 ≤ n := by
  by_contra h
  apply hD
  unfold Exceptional
  right
  unfold IsConstVec
  intro i k
  have hik : i = k := Fin.ext (by have h1 := i.isLt; have h2 := k.isLt; omega)
  rw [hik]

lemma c3_one_le {n p : ℕ} (D : Data n p) (hD : ¬ Exceptional D) : 1 ≤ n := by
  have := c3_two_le D hD
  omega

lemma c3_ssd_pos {n : ℕ} (hn : 2 ≤ n) {u : Fin n → ℝ} (h : ¬ IsConstVec u) : 0 < ssd u := by
  have hn' : (2 : ℝ) ≤ n := by exact_mod_cast hn
  unfold ssd
  apply Real.sqrt_pos.mpr
  apply div_pos _ (by linarith)
  obtain ⟨i, hi⟩ : ∃ i, u i ≠ smean u := by
    by_contra hcon
    have hcon' : ∀ i, u i = smean u := fun i => by
      by_contra hne; exact hcon ⟨i, hne⟩
    exact h fun i k => (hcon' i).trans (hcon' k).symm
  exact Finset.sum_pos' (fun i _ => sq_nonneg _)
    ⟨i, Finset.mem_univ _, sq_pos_of_ne_zero (sub_ne_zero.mpr hi)⟩

/-- `s_y > 0` on a data set with a defined posterior. -/
lemma c3_sy_pos {n p : ℕ} (D : Data n p) (hD : ¬ Exceptional D) : 0 < sy D :=
  c3_ssd_pos (c3_two_le D hD) fun h => hD (Or.inr h)

/-- A predictor of a model in `Ω` is not constant in the sample. -/
lemma c3_not_const_of_mem {n p : ℕ} {D : Data n p} {S : Finset (Fin p)} (hS : S ∈ Omega D)
    {j : Fin p} (hj : j ∈ S) : ¬ IsConstVec (xcol D j) := by
  unfold Omega at hS
  rw [Finset.mem_filter, Finset.mem_powerset] at hS
  have hr := hS.1 hj
  unfold retained at hr
  rw [Finset.mem_filter] at hr
  exact hr.2

/-- `d_j > 0` for every predictor of a model in `Ω`. -/
lemma c3_dcol_pos {n p : ℕ} (D : Data n p) (hD : ¬ Exceptional D) {S : Finset (Fin p)}
    (hS : S ∈ Omega D) {j : Fin p} (hj : j ∈ S) : 0 < dcol D j :=
  c3_ssd_pos (c3_two_le D hD) (c3_not_const_of_mem hS hj)

lemma c3_nuPost_gt_one {n : ℕ} (hn : 2 ≤ n) : 1 < nuPost n := by
  unfold nuPost
  have := a0_pos
  have h2 : (2 : ℝ) ≤ n := by exact_mod_cast hn
  linarith

/-! ## 2. Per-model posterior masses -/

open Classical in
/-- The slice of the posterior numerator at the model `S`: `∫_{v>0} ∫_θ 1_E · joint` (`postNum` is the sum of
these over `Ω`, by `rfl`). -/
def modelNum {n p : ℕ} (D : Data n p) (S : Finset (Fin p)) (E : DrawEvent p) : ℝ≥0∞ :=
  ∫⁻ v in Set.Ioi (0 : ℝ), ∫⁻ θ : S → ℝ, if E S θ v then ENNReal.ofReal (joint D S θ v) else 0

/-- `postNum D E = ∑_{S ∈ Ω} modelNum D S E`, for every event `E` (measurable or not). -/
theorem postNum_eq_sum_modelNum {n p : ℕ} (D : Data n p) (E : DrawEvent p) :
    postNum D E = ∑ S ∈ Omega D, modelNum D S E := rfl

lemma modelNum_le_true {n p : ℕ} (D : Data n p) (S : Finset (Fin p)) (E : DrawEvent p) :
    modelNum D S E ≤ modelNum D S (fun _ _ _ => True) := by
  unfold modelNum
  refine lintegral_mono fun v => lintegral_mono fun θ => ?_
  by_cases h : E S θ v <;> simp [h]

/-- `modelNum D S (everything) = π(S) m(S)`. -/
lemma modelNum_true {n p : ℕ} (hn : 1 ≤ n) (D : Data n p) (S : Finset (Fin p)) :
    modelNum D S (fun _ _ _ => True) = ENNReal.ofReal (modelPrior D S * mS D S) := by
  unfold modelNum
  rw [← joint_lintegral hn D S]
  simp

lemma modelNum_ne_top {n p : ℕ} (hn : 1 ≤ n) (D : Data n p) (S : Finset (Fin p)) (E : DrawEvent p) :
    modelNum D S E ≠ ⊤ :=
  ne_top_of_le_ne_top ENNReal.ofReal_ne_top ((modelNum_le_true D S E).trans_eq (modelNum_true hn D S))

lemma c3_postNum_true_pos {n p : ℕ} (D : Data n p) (hD : ¬ Exceptional D) :
    0 < postNum D (fun _ _ _ => True) :=
  (postNum_univ_pos_lt_top (c3_one_le D hD) D).1

lemma c3_postNum_true_ne_top {n p : ℕ} (D : Data n p) (hD : ¬ Exceptional D) :
    postNum D (fun _ _ _ => True) ≠ ⊤ :=
  (postNum_univ_pos_lt_top (c3_one_le D hD) D).2.ne

/-- The normalising constant as a real number. -/
def totR {n p : ℕ} (D : Data n p) : ℝ := (postNum D (fun _ _ _ => True)).toReal

lemma totR_pos {n p : ℕ} (hn : 1 ≤ n) (D : Data n p) : 0 < totR D :=
  ENNReal.toReal_pos (postNum_univ_pos_lt_top hn D).1.ne' (postNum_univ_pos_lt_top hn D).2.ne

lemma sum_modelNum_true_toReal {n p : ℕ} (hn : 1 ≤ n) (D : Data n p) :
    ∑ S ∈ Omega D, (modelNum D S (fun _ _ _ => True)).toReal = totR D := by
  unfold totR
  rw [postNum_eq_sum_modelNum, ENNReal.toReal_sum (fun S _ => modelNum_ne_top hn D S _)]

/-- `Π(E ∣ D) = ∑_{S ∈ Ω} m_S(E) / ∑_{S ∈ Ω} m_S`, as reals. -/
lemma postProb_eq_sum {n p : ℕ} (hn : 1 ≤ n) (D : Data n p) (F : DrawEvent p) :
    postProb D F = ∑ S ∈ Omega D, (modelNum D S F).toReal / totR D := by
  unfold postProb totR
  rw [ENNReal.toReal_div, postNum_eq_sum_modelNum D F,
    ENNReal.toReal_sum (fun S _ => modelNum_ne_top hn D S F), Finset.sum_div]

lemma postNum_and_of_mem {n p : ℕ} (D : Data n p) {S : Finset (Fin p)} (hS : S ∈ Omega D)
    (E : DrawEvent p) :
    postNum D (fun S' θ v => S' = S ∧ E S' θ v) = modelNum D S E := by
  have hzero : ∀ S' ∈ Omega D, S' ≠ S → modelNum D S' (fun S' θ v => S' = S ∧ E S' θ v) = 0 := by
    intro S' _ hne
    unfold modelNum
    simp [hne]
  rw [postNum_eq_sum_modelNum, Finset.sum_eq_single_of_mem S hS hzero]
  unfold modelNum
  refine lintegral_congr fun v => lintegral_congr fun θ => ?_
  by_cases h : E S θ v <;> simp [h]

lemma postNum_eq_of_mem {n p : ℕ} (D : Data n p) {S : Finset (Fin p)} (hS : S ∈ Omega D) :
    postNum D (fun S' _ _ => S' = S) = modelNum D S (fun _ _ _ => True) := by
  have hzero : ∀ S' ∈ Omega D, S' ≠ S → modelNum D S' (fun S' _ _ => S' = S) = 0 := by
    intro S' _ hne
    unfold modelNum
    simp [hne]
  rw [postNum_eq_sum_modelNum, Finset.sum_eq_single_of_mem S hS hzero]
  unfold modelNum
  simp

lemma postNum_eq_of_not_mem {n p : ℕ} (D : Data n p) {S : Finset (Fin p)} (hS : S ∉ Omega D) :
    postNum D (fun S' _ _ => S' = S) = 0 := by
  rw [postNum_eq_sum_modelNum]
  refine Finset.sum_eq_zero fun S' hS' => ?_
  have hne : S' ≠ S := fun h => hS (h ▸ hS')
  unfold modelNum
  simp [hne]

/-- `Π(S ∣ D) = m_S / ∑_{S' ∈ Ω} m_{S'}` for `S ∈ Ω`. -/
lemma postModel_eq_of_mem {n p : ℕ} (D : Data n p) {S : Finset (Fin p)} (hS : S ∈ Omega D) :
    postModel D S = (modelNum D S (fun _ _ _ => True)).toReal / totR D := by
  unfold postModel postProb totR
  rw [postNum_eq_of_mem D hS, ENNReal.toReal_div]

/-- `Π(S ∣ D) = 0` for `S ∉ Ω`. -/
lemma postModel_eq_zero_of_not_mem {n p : ℕ} (D : Data n p) {S : Finset (Fin p)} (hS : S ∉ Omega D) :
    postModel D S = 0 := by
  unfold postModel postProb
  rw [postNum_eq_of_not_mem D hS]
  simp

lemma mem_Omega_of_postModel_pos {n p : ℕ} (D : Data n p) {S : Finset (Fin p)}
    (h : 0 < postModel D S) : S ∈ Omega D := by
  by_contra hS
  rw [postModel_eq_zero_of_not_mem D hS] at h
  exact lt_irrefl 0 h

/-- `∑_{S ∈ Ω} Π(S ∣ D) = 1`. -/
theorem sum_postModel_eq_one {n p : ℕ} (D : Data n p) (hD : ¬ Exceptional D) :
    ∑ S ∈ Omega D, postModel D S = 1 := by
  have hn := c3_one_le D hD
  rw [Finset.sum_congr rfl fun S hS => postModel_eq_of_mem D hS, ← Finset.sum_div,
    sum_modelNum_true_toReal hn D, div_self (totR_pos hn D).ne']

/-- `Π(E ∣ S, D) = m_S(E)/m_S` for `S ∈ Ω`. -/
lemma postProbCond_eq {n p : ℕ} (D : Data n p) {S : Finset (Fin p)} (hS : S ∈ Omega D)
    (E : DrawEvent p) :
    postProbCond D S E = (modelNum D S E / modelNum D S (fun _ _ _ => True)).toReal := by
  unfold postProbCond
  rw [postNum_and_of_mem D hS E, postNum_eq_of_mem D hS]

/-- `Π(S ∣ D) Π(E ∣ S, D) = m_S(E) / ∑ m`, for `S ∈ Ω`. -/
lemma postModel_mul_postProbCond {n p : ℕ} (hn : 1 ≤ n) (D : Data n p) {S : Finset (Fin p)}
    (hS : S ∈ Omega D) (E : DrawEvent p) :
    postModel D S * postProbCond D S E = (modelNum D S E).toReal / totR D := by
  rw [postModel_eq_of_mem D hS, postProbCond_eq D hS, ENNReal.toReal_div]
  have he0 : 0 ≤ (modelNum D S E).toReal := ENNReal.toReal_nonneg
  have hea : (modelNum D S E).toReal ≤ (modelNum D S (fun _ _ _ => True)).toReal :=
    ENNReal.toReal_mono (modelNum_ne_top hn D S _) (modelNum_le_true D S E)
  by_cases ha : (modelNum D S (fun _ _ _ => True)).toReal = 0
  · have he : (modelNum D S E).toReal = 0 := by
      rw [ha] at hea
      exact le_antisymm hea he0
    rw [ha, he]
    simp
  · rw [div_mul_div_comm, mul_comm (modelNum D S (fun _ _ _ => True)).toReal,
      mul_div_mul_right _ _ ha]

/-! ## 3. Lemma `A5:Q` (ridge sandwich) and `Q_S ≤ Q_∅ = n - 1` -/

/-- **`A5:Q`, lower bound**: `‖(I - P_S) ỹ‖² ≤ Q_S`. -/
theorem QS_ge_proj' {n p : ℕ} (hn : 1 ≤ n) (D : Data n p) (S : Finset (Fin p)) :
    (ystd D - colProj (Aof D S) *ᵥ ystd D) ⬝ᵥ (ystd D - colProj (Aof D S) *ᵥ ystd D) ≤ QS D S :=
  Qscore_ge_proj hn (Aof D S) (ystd D)

/-- **`A5:Q`, upper bound**: if `G_S ⪰ g I`, `g > 0`, then
`Q_S ≤ ‖(I - P_S) ỹ‖² + (1 + 1/g)/(n+1) ‖P_S ỹ‖²`. -/
theorem QS_le_split' {n p : ℕ} (hn : 1 ≤ n) (D : Data n p) (S : Finset (Fin p)) {g : ℝ} (hg : 0 < g)
    (hG : ∀ w : S → ℝ, g * (w ⬝ᵥ w) ≤ w ⬝ᵥ gram D S *ᵥ w) :
    QS D S ≤ (ystd D - colProj (Aof D S) *ᵥ ystd D) ⬝ᵥ (ystd D - colProj (Aof D S) *ᵥ ystd D)
      + (1 + 1 / g) / ((n : ℝ) + 1) * ((colProj (Aof D S) *ᵥ ystd D) ⬝ᵥ (colProj (Aof D S) *ᵥ ystd D)) := by
  have hGg : ∀ w : S → ℝ, g * (w ⬝ᵥ w) ≤ w ⬝ᵥ ((Aof D S)ᵀ * Aof D S) *ᵥ w := by
    intro w
    rw [← gram_eq_Aof]
    exact hG w
  have h := QcScore_le_split hn one_pos hg (Aof D S) hGg (ystd D)
  rw [← Qscore_eq_QcScore_one hn] at h
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hg' : 0 < 1 / g := one_div_pos.mpr hg
  have hk : 0 < 1 + 1 / g := by linarith
  have hc : (1 : ℝ) * (1 + 1 / g) / ((n : ℝ) + 1 * (1 + 1 / g)) ≤ (1 + 1 / g) / ((n : ℝ) + 1) := by
    simp only [one_mul]
    exact div_le_div_of_nonneg_left hk.le (by linarith) (by linarith)
  have hq := dot_self_nonneg'' (colProj (Aof D S) *ᵥ ystd D)
  have h2 := mul_le_mul_of_nonneg_right hc hq
  unfold QS
  linarith

/-- `Q_∅ = ‖ỹ‖²`. -/
lemma QS_empty {n p : ℕ} (D : Data n p) : QS D ∅ = ∑ i, ystd D i ^ 2 := by
  unfold QS Qscore
  have h0 : ((Aof D ∅)ᵀ *ᵥ ystd D) ⬝ᵥ (Hmat n (Aof D ∅))⁻¹ *ᵥ ((Aof D ∅)ᵀ *ᵥ ystd D) = 0 := by
    simp [dotProduct]
  rw [h0, mul_zero, sub_zero]
  simp [dotProduct, sq]

/-- `‖ỹ‖² = n - 1` (the standardised response has sample variance `1`). -/
lemma sum_ystd_sq {n p : ℕ} (D : Data n p) (hn : 2 ≤ n) (hsy : 0 < sy D) :
    ∑ i, ystd D i ^ 2 = (n : ℝ) - 1 := by
  have hn' : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have hsy2 : sy D ^ 2 = (∑ i, (yraw D i - ybar D) ^ 2) / ((n : ℝ) - 1) := by
    unfold sy ssd ybar
    exact Real.sq_sqrt (div_nonneg (Finset.sum_nonneg fun _ _ => sq_nonneg _) (by linarith))
  have hpos : 0 < sy D ^ 2 := pow_pos hsy 2
  have e : ∑ i, ystd D i ^ 2 = (∑ i, (yraw D i - ybar D) ^ 2) / sy D ^ 2 := by
    unfold ystd
    rw [Finset.sum_div]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [div_pow]
  have hΣ : (∑ i, (yraw D i - ybar D) ^ 2) ≠ 0 := by
    intro h0
    rw [hsy2, h0, zero_div] at hpos
    exact lt_irrefl 0 hpos
  rw [e, hsy2, div_div_eq_mul_div, mul_div_right_comm, div_self hΣ, one_mul]

/-- `Q_S ≤ Q_∅ = n - 1` on a data set with a defined posterior (`A5:C`(i) uses this). -/
lemma QS_le_n_sub_one {n p : ℕ} (D : Data n p) (hD : ¬ Exceptional D) (S : Finset (Fin p)) :
    QS D S ≤ (n : ℝ) - 1 := by
  have hn2 := c3_two_le D hD
  have h1 := QS_antitone (by omega) D (Finset.empty_subset S)
  rw [QS_empty, sum_ystd_sq D hn2 (c3_sy_pos D hD)] at h1
  exact h1

/-! ## 4. Lemma `A5:C` (i), (iii), (iv) -/

lemma condMeanV_nonneg {n p : ℕ} (D : Data n p) (hD : ¬ Exceptional D) (S : Finset (Fin p)) :
    0 ≤ ThmM.condMeanV n D S := by
  have hn2 := c3_two_le D hD
  have hb := bPost_pos (by omega) D S
  have hν := c3_nuPost_gt_one hn2
  unfold ThmM.condMeanV ThmM.BS
  exact div_nonneg (mul_nonneg (sq_nonneg _) hb.le) (by linarith)

/-- `E[σ² ∣ S, D] = B_S/(ν - 1) > 0` (finite for every `n ≥ 2`: `ν = a₀ + n/2 > 1`). -/
lemma condMeanV_pos {n p : ℕ} (D : Data n p) (hD : ¬ Exceptional D) (S : Finset (Fin p)) :
    0 < ThmM.condMeanV n D S := by
  have hn2 := c3_two_le D hD
  have hb := bPost_pos (by omega) D S
  have hν := c3_nuPost_gt_one hn2
  have hsy := c3_sy_pos D hD
  unfold ThmM.condMeanV ThmM.BS
  exact div_pos (mul_pos (pow_pos hsy 2) hb) (by linarith)

/-- **`A5:C`(i)**: `E[σ² ∣ S, D] ≤ 2 s_y²` for `n ≥ 3`, every `S` (including `∅`). -/
theorem condMeanV_le_two {n p : ℕ} (D : Data n p) (hD : ¬ Exceptional D) (hn3 : 3 ≤ n)
    (S : Finset (Fin p)) : ThmM.condMeanV n D S ≤ 2 * sy D ^ 2 := by
  have hQ := QS_le_n_sub_one D hD S
  have h3 : (3 : ℝ) ≤ n := by exact_mod_cast hn3
  have ha0 : a0 = 1 / 100 := by unfold a0; norm_num
  have hb0 : b0 = 1 / 100 := by unfold b0; norm_num
  have hν : 0 < nuPost n - 1 := by
    unfold nuPost
    linarith
  have hb : b0 + QS D S / 2 ≤ 2 * (nuPost n - 1) := by
    unfold nuPost
    linarith
  have hs2 : 0 ≤ sy D ^ 2 := sq_nonneg _
  unfold ThmM.condMeanV ThmM.BS bPost
  rw [div_le_iff₀ hν]
  have := mul_le_mul_of_nonneg_left hb hs2
  linarith

/-- **`A5:C`(i)**, variance: `Var[σ² ∣ S, D] = E[σ² ∣ S, D]²/(ν - 2)`. -/
lemma condVarV_eq {n p : ℕ} (D : Data n p) (S : Finset (Fin p)) :
    ThmM.condVarV n D S = ThmM.condMeanV n D S ^ 2 / (nuPost n - 2) := by
  unfold ThmM.condVarV ThmM.condMeanV
  rw [div_pow, div_div]

/-- **`A5:C`(iii)**: `b̄_S = n/(n+1) (Σ̂_S + D̂_S²/((n+1)(n-1)))⁻¹ ĉ_{Sy}`, for `n ≥ 4`, `S ∈ Ω`. -/
theorem betaBar_eq_of_mem {n p : ℕ} (D : Data n p) (hD : ¬ Exceptional D) (hn4 : 4 ≤ n)
    {S : Finset (Fin p)} (hS : S ∈ Omega D) :
    (fun j : S => ThmM.betaBar D S j)
      = ((n : ℝ) / ((n : ℝ) + 1)) • ((ThmM.KS D S)⁻¹ *ᵥ ThmM.hatCSy D S) :=
  ThmM.betaBar_eq hn4 D (c3_sy_pos D hD) S (fun _ hj => c3_dcol_pos D hD hS hj)

/-- **`A5:C`(iv)**, first display (generic form): if `Y = A θ° + u` then
`H (θ̄ - θ°) = n Aᵀ u - (AᵀA + I) θ°`, i.e. `θ̄ - θ° = n H⁻¹ Aᵀ u - H⁻¹ (G + I) θ°`. -/
theorem Hmat_mulVec_slabMean_sub {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ] (n : ℕ)
    (A : Matrix ι κ ℝ) (θ0 : κ → ℝ) (u : ι → ℝ) :
    Hmat n A *ᵥ (slabMean n A (A *ᵥ θ0 + u) - θ0)
      = (n : ℝ) • (Aᵀ *ᵥ u) - (Aᵀ * A + 1) *ᵥ θ0 := by
  rw [Matrix.mulVec_sub, ThmM.Hmat_mulVec_slabMean, Matrix.mulVec_add]
  unfold Hmat
  simp only [Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec]
  rw [← Matrix.mulVec_mulVec]
  funext i
  simp only [Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
  ring

/-! ## 5. The precision floor `H_S ⪰ λ I` -/

lemma gram_quad_nonneg' {n p : ℕ} (D : Data n p) (S : Finset (Fin p)) (u : S → ℝ) :
    0 ≤ u ⬝ᵥ gram D S *ᵥ u := by
  rw [gram_eq_Aof, ← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec, Matrix.vecMul_transpose]
  exact dot_self_nonneg'' _

/-- `G_S ⪰ max(0, λ_min(G_S)) I`. -/
lemma gram_quad_max {n p : ℕ} (D : Data n p) (S : Finset (Fin p)) (u : S → ℝ) :
    max 0 (lambdaMin (gram D S)) * (u ⬝ᵥ u) ≤ u ⬝ᵥ gram D S *ᵥ u := by
  rcases le_total (lambdaMin (gram D S)) 0 with h | h
  · rw [max_eq_left h, zero_mul]
    exact gram_quad_nonneg' D S u
  · rw [max_eq_right h]
    by_cases hS : S.Nonempty
    · exact ThmM.gram_quad_of_le_lambdaMin D S hS le_rfl u
    · rw [Finset.not_nonempty_iff_eq_empty] at hS
      subst hS
      exact ThmM.gram_quad_empty D _ u

/-- The precision floor used in `RnCoef`: `λ_S = (n+1) max(0, λ_min(G_S)) + 1`. -/
def lamS {n p : ℕ} (D : Data n p) (S : Finset (Fin p)) : ℝ :=
  ((n : ℝ) + 1) * max 0 (lambdaMin (gram D S)) + 1

lemma lamS_pos {n p : ℕ} (D : Data n p) (S : Finset (Fin p)) : 0 < lamS D S := by
  unfold lamS
  have h1 : 0 ≤ max 0 (lambdaMin (gram D S)) := le_max_left _ _
  have h2 : (0 : ℝ) ≤ (n : ℝ) + 1 := by positivity
  have := mul_nonneg h2 h1
  linarith

/-- `H_S ⪰ λ_S I`. -/
lemma quad_Hmat_ge_lamS {n p : ℕ} (D : Data n p) (S : Finset (Fin p)) :
    ∀ w : S → ℝ, lamS D S * (w ⬝ᵥ w) ≤ w ⬝ᵥ Hmat n (Aof D S) *ᵥ w := by
  intro w
  have h2 : w ⬝ᵥ Hmat n (Aof D S) *ᵥ w
      = ((n : ℝ) + 1) * (w ⬝ᵥ ((Aof D S)ᵀ * Aof D S) *ᵥ w) + w ⬝ᵥ w := by
    unfold Hmat
    rw [Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec, dotProduct_add, dotProduct_smul,
      smul_eq_mul]
  rw [h2, ← gram_eq_Aof]
  have hG := gram_quad_max D S w
  have hn1 : (0 : ℝ) ≤ (n : ℝ) + 1 := by positivity
  have := mul_le_mul_of_nonneg_left hG hn1
  unfold lamS
  nlinarith

/-! ## 6. Conditional spread of `θ` given `(v, S)` under a general precision floor -/

/-- As `ThmM.theta_lintegral_le`, with the hypothesis `H_S ⪰ λ I` (`λ > 0`) in place of `G_S ⪰ g I`:
`∫ (P + R ‖θ - m_S‖²) joint(θ, v) dθ ≤ (P + R |S| n v / λ) · π(S) m(S) IG(ν, b_S)(v)`. -/
theorem theta_lintegral_le_H {n p : ℕ} (hn : 1 ≤ n) (D : Data n p) (S : Finset (Fin p)) {v : ℝ}
    (hv : 0 < v) {lamH : ℝ} (hlamH : 0 < lamH)
    (hH : ∀ w : S → ℝ, lamH * (w ⬝ᵥ w) ≤ w ⬝ᵥ Hmat n (Aof D S) *ᵥ w)
    {P R : ℝ} (hP : 0 ≤ P) (hR : 0 ≤ R) :
    ∫⁻ θ : S → ℝ, ENNReal.ofReal ((P + R * ∑ j : S, (θ j - slabMean n (Aof D S) (ystd D) j) ^ 2)
        * joint D S θ v)
      ≤ ENNReal.ofReal (P + R * ((S.card : ℝ) * ((n : ℝ) * v) / lamH))
        * (ENNReal.ofReal (modelPrior D S * mS D S)
          * ENNReal.ofReal (igDens (nuPost n) (bPost D S) v)) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hN : 0 < (n : ℝ) * v := mul_pos hn' hv
  have hBpd : ((1 / ((n : ℝ) * v)) • Hmat n (Aof D S)).PosDef :=
    (posDef_Hmat n (Aof D S)).smul (one_div_pos.mpr hN)
  -- the Gaussian form of the joint density in `θ`
  obtain ⟨c, hc0, hc⟩ : ∃ c : ℝ, 0 ≤ c ∧ ∀ θ : S → ℝ,
      slabG n (Aof D S) v θ * likG (Aof D S) (ystd D) v θ
        = c * Real.exp (-((θ - slabMean n (Aof D S) (ystd D)) ⬝ᵥ
            ((1 / ((n : ℝ) * v)) • Hmat n (Aof D S)) *ᵥ (θ - slabMean n (Aof D S) (ystd D)) / 2)) := by
    refine ⟨_, ?_, fun θ => SmcBvs.LX.slabG_mul_likG_eq hn (Aof D S) (ystd D) hv θ⟩
    positivity
  have hπ := modelPrior_nonneg D S
  have hig := igDens_nonneg a0_pos b0_pos.le v
  have hK0 : 0 ≤ modelPrior D S * igDens a0 b0 v * c := mul_nonneg (mul_nonneg hπ hig) hc0
  have hjK : ∀ θ : S → ℝ, joint D S θ v = (modelPrior D S * igDens a0 b0 v * c) *
      Real.exp (-((θ - slabMean n (Aof D S) (ystd D)) ⬝ᵥ
        ((1 / ((n : ℝ) * v)) • Hmat n (Aof D S)) *ᵥ (θ - slabMean n (Aof D S) (ystd D)) / 2)) := by
    intro θ
    have h1 : joint D S θ v = (modelPrior D S * igDens a0 b0 v) *
        (slabG n (Aof D S) v θ * likG (Aof D S) (ystd D) v θ) := by
      unfold joint; rw [slabDens_eq, lik_eq]; ring
    rw [h1, hc θ]; ring
  -- the precision `(1/(nv)) H_S ⪰ (λ/(nv)) I`
  have hlam : 0 < lamH / ((n : ℝ) * v) := div_pos hlamH hN
  have hBl : ∀ w : S → ℝ, lamH / ((n : ℝ) * v) * (w ⬝ᵥ w)
      ≤ w ⬝ᵥ ((1 / ((n : ℝ) * v)) • Hmat n (Aof D S)) *ᵥ w := by
    intro w
    rw [Matrix.smul_mulVec, dotProduct_smul, smul_eq_mul]
    have h := hH w
    calc lamH / ((n : ℝ) * v) * (w ⬝ᵥ w)
        = 1 / ((n : ℝ) * v) * (lamH * (w ⬝ᵥ w)) := by ring
      _ ≤ 1 / ((n : ℝ) * v) * (w ⬝ᵥ Hmat n (Aof D S) *ᵥ w) :=
          mul_le_mul_of_nonneg_left h (by positivity)
  have hgauss := ThmM.lintegral_sqnorm_gauss_le hBpd (slabMean n (Aof D S) (ystd D)) hlam hBl
  have hI := lintegral_exp_neg_quad_shift hBpd (slabMean n (Aof D S) (ystd D))
  set m := slabMean n (Aof D S) (ystd D) with hm
  set Bm := (1 / ((n : ℝ) * v)) • Hmat n (Aof D S) with hBm
  set K := modelPrior D S * igDens a0 b0 v * c with hK
  set Ir := (2 * Real.pi) ^ ((Fintype.card S : ℝ) / 2) * Bm.det ^ (-(1 : ℝ) / 2) with hIr
  have hIr0 : 0 ≤ Ir :=
    mul_nonneg (Real.rpow_nonneg (by positivity) _) (Real.rpow_nonneg hBpd.det_pos.le _)
  have hEm : Measurable fun θ : S → ℝ => ENNReal.ofReal (Real.exp (-((θ - m) ⬝ᵥ Bm *ᵥ (θ - m) / 2))) :=
    ((ThmM.continuous_quad Bm m).measurable.div_const 2).neg.exp.ennreal_ofReal
  have hw0 : ∀ θ : S → ℝ, 0 ≤ ∑ j : S, (θ j - m j) ^ 2 := fun θ =>
    Finset.sum_nonneg fun j _ => sq_nonneg _
  have hpt : ∀ θ : S → ℝ, ENNReal.ofReal ((P + R * ∑ j : S, (θ j - m j) ^ 2) * joint D S θ v)
      = ENNReal.ofReal (K * P) * ENNReal.ofReal (Real.exp (-((θ - m) ⬝ᵥ Bm *ᵥ (θ - m) / 2)))
        + ENNReal.ofReal (K * R) * ENNReal.ofReal ((∑ j : S, (θ j - m j) ^ 2) *
            Real.exp (-((θ - m) ⬝ᵥ Bm *ᵥ (θ - m) / 2))) := by
    intro θ
    have he := (Real.exp_pos (-((θ - m) ⬝ᵥ Bm *ᵥ (θ - m) / 2))).le
    rw [hjK θ, ← ENNReal.ofReal_mul (mul_nonneg hK0 hP), ← ENNReal.ofReal_mul (mul_nonneg hK0 hR),
      ← ENNReal.ofReal_add (mul_nonneg (mul_nonneg hK0 hP) he)
        (mul_nonneg (mul_nonneg hK0 hR) (mul_nonneg (hw0 θ) he))]
    congr 1
    ring
  have hJ : ∫⁻ θ : S → ℝ, ENNReal.ofReal (joint D S θ v) = ENNReal.ofReal (K * Ir) := by
    simp_rw [hjK, ENNReal.ofReal_mul hK0]
    rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, hI, ← ENNReal.ofReal_mul hK0]
  rw [← ThmM.lintegral_joint_theta hn D S v, hJ]
  simp_rw [hpt]
  rw [lintegral_add_left (hEm.const_mul _), lintegral_const_mul' _ _ ENNReal.ofReal_ne_top,
    lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, hI]
  have hlamdiv : (S.card : ℝ) / (lamH / ((n : ℝ) * v)) = (S.card : ℝ) * ((n : ℝ) * v) / lamH := by
    rw [div_div_eq_mul_div]
  have hcard : (Fintype.card S : ℝ) = (S.card : ℝ) := by rw [Fintype.card_coe]
  rw [hcard, hlamdiv] at hgauss
  have hT : 0 ≤ (S.card : ℝ) * ((n : ℝ) * v) / lamH :=
    div_nonneg (mul_nonneg (Nat.cast_nonneg _) hN.le) hlamH.le
  calc ENNReal.ofReal (K * P) * ENNReal.ofReal Ir
        + ENNReal.ofReal (K * R) * ∫⁻ θ : S → ℝ, ENNReal.ofReal ((∑ j : S, (θ j - m j) ^ 2) *
            Real.exp (-((θ - m) ⬝ᵥ Bm *ᵥ (θ - m) / 2)))
      ≤ ENNReal.ofReal (K * P) * ENNReal.ofReal Ir
        + ENNReal.ofReal (K * R) * ENNReal.ofReal ((S.card : ℝ) * ((n : ℝ) * v) / lamH * Ir) :=
        add_le_add (le_refl _) (mul_le_mul_right hgauss _)
    _ = ENNReal.ofReal (P + R * ((S.card : ℝ) * ((n : ℝ) * v) / lamH))
          * ENNReal.ofReal (K * Ir) := by
        rw [← ENNReal.ofReal_mul (mul_nonneg hK0 hP), ← ENNReal.ofReal_mul (mul_nonneg hK0 hR),
          ← ENNReal.ofReal_add (mul_nonneg (mul_nonneg hK0 hP) hIr0)
            (mul_nonneg (mul_nonneg hK0 hR) (mul_nonneg hT hIr0)),
          ← ENNReal.ofReal_mul (add_nonneg hP (mul_nonneg hR hT))]
        congr 1
        ring

/-! ## 7. The `v`-integral: `∫ IG(ν, B)(v) (P + K v) dv = P + K B/(ν - 1)` for `ν > 1` -/

/-- `∫_{v>0} IG(ν, B)(v) · v dv = B/(ν - 1)` for `ν > 1` (only `ν > 1` is needed; cf. `ThmM.ig_moment_one`). -/
lemma setIntegral_igDens_mul_id {ν B : ℝ} (hν : 1 < ν) (hB : 0 < B) :
    ∫ v in Set.Ioi (0 : ℝ), igDens ν B v * v = B / (ν - 1) := by
  have e : ∀ v ∈ Set.Ioi (0 : ℝ), igDens ν B v * v
      = B ^ ν / Real.Gamma ν * (v ^ (-(ν - 1) - 1) * Real.exp (-B / v)) := by
    intro v hv
    have hv0 : (0 : ℝ) < v := hv
    simp only [igDens, hv0, ↓reduceIte]
    rw [show -(ν - 1) - 1 = (-ν - 1) + 1 by ring, Real.rpow_add_one hv0.ne']
    ring
  rw [setIntegral_congr_fun measurableSet_Ioi e, integral_const_mul,
    lem_IGint (show 0 < ν - 1 by linarith) hB, ThmM.Gamma_sub_one (ν := ν) hν]
  have hG0 : Real.Gamma (ν - 1) ≠ 0 := (Real.Gamma_pos_of_pos (by linarith)).ne'
  have hBB : B ^ ν * B ^ (-(ν - 1)) = B := by
    rw [← Real.rpow_add hB, show ν + -(ν - 1) = 1 by ring, Real.rpow_one]
  calc B ^ ν / ((ν - 1) * Real.Gamma (ν - 1)) * (Real.Gamma (ν - 1) * B ^ (-(ν - 1)))
      = (B ^ ν * B ^ (-(ν - 1))) / (ν - 1) * (Real.Gamma (ν - 1) / Real.Gamma (ν - 1)) := by
        have hν1 : ν - 1 ≠ 0 := by linarith
        field_simp
    _ = B / (ν - 1) := by rw [hBB, div_self hG0, mul_one]

lemma integrable_igDens' {ν B : ℝ} (hν : 0 < ν) (hB : 0 < B) :
    Integrable (fun v : ℝ => igDens ν B v) (volume.restrict (Set.Ioi (0 : ℝ))) := by
  apply Integrable.of_integral_ne_zero
  rw [igDens_integral hν hB]
  exact one_ne_zero

lemma integrable_igDens_mul_id {ν B : ℝ} (hν : 1 < ν) (hB : 0 < B) :
    Integrable (fun v : ℝ => igDens ν B v * v) (volume.restrict (Set.Ioi (0 : ℝ))) := by
  apply Integrable.of_integral_ne_zero
  rw [setIntegral_igDens_mul_id hν hB]
  exact (div_pos hB (by linarith)).ne'

/-- `∫_{v>0} IG(ν, B)(v) (P + K v) dv = P + K B/(ν - 1)` (lower integral form), `ν > 1`, `P, K ≥ 0`. -/
lemma lintegral_ig_affine {ν B P K : ℝ} (hν : 1 < ν) (hB : 0 < B) (hP : 0 ≤ P) (hK : 0 ≤ K) :
    ∫⁻ v in Set.Ioi (0 : ℝ), ENNReal.ofReal (igDens ν B v) * ENNReal.ofReal (P + K * v)
      = ENNReal.ofReal (P + K * (B / (ν - 1))) := by
  have hν0 : 0 < ν := by linarith
  have hi0 := integrable_igDens' hν0 hB
  have hi1 := integrable_igDens_mul_id hν hB
  have hf : Integrable (fun v : ℝ => P * igDens ν B v + K * (igDens ν B v * v))
      (volume.restrict (Set.Ioi (0 : ℝ))) := (hi0.const_mul P).add (hi1.const_mul K)
  have hnn : ∀ v : ℝ, 0 ≤ P * igDens ν B v + K * (igDens ν B v * v) := by
    intro v
    by_cases hv : 0 < v
    · have hg := igDens_nonneg hν0 hB.le v
      exact add_nonneg (mul_nonneg hP hg) (mul_nonneg hK (mul_nonneg hg hv.le))
    · have h0 : igDens ν B v = 0 := by simp [igDens, hv]
      rw [h0]
      simp
  have e : ∀ v : ℝ, ENNReal.ofReal (igDens ν B v) * ENNReal.ofReal (P + K * v)
      = ENNReal.ofReal (P * igDens ν B v + K * (igDens ν B v * v)) := by
    intro v
    rw [← ENNReal.ofReal_mul (igDens_nonneg hν0 hB.le v)]
    congr 1
    ring
  rw [lintegral_congr e, ← ofReal_integral_eq_lintegral_ofReal hf (ae_of_all _ hnn),
    integral_add (hi0.const_mul P) (hi1.const_mul K), integral_const_mul, integral_const_mul,
    igDens_integral hν0 hB, setIntegral_igDens_mul_id hν hB, mul_one]

/-! ## 8. Lemma `A5:C`(ii) in Markov form -/

/-- `∑_j (w_j (b̄_{S,j} - b_j))²` (the "mean" term). -/
def meanW {n p : ℕ} (D : Data n p) (S : Finset (Fin p)) (wt b : Fin p → ℝ) : ℝ :=
  ∑ j, (wt j * (ThmM.betaBar D S j - b j)) ^ 2

/-- `∑_{j ∈ S} (w_j/d_j)²` (the weights of the spread term). -/
def cW {n p : ℕ} (D : Data n p) (S : Finset (Fin p)) (wt : Fin p → ℝ) : ℝ :=
  ∑ j : S, (wt j / dcol D j) ^ 2

/-- The bound on `E[∑_j (w_j(β_j - b_j))² ∣ S, D]` (deviation D-PC1):
`2 meanW + 2 cW · |S| n E[σ² ∣ S, D] / λ`, for a precision floor `H_S ⪰ λ I`. -/
def condWSq {n p : ℕ} (D : Data n p) (S : Finset (Fin p)) (wt b : Fin p → ℝ) (lamH : ℝ) : ℝ :=
  2 * meanW D S wt b + 2 * cW D S wt * ((S.card : ℝ) * n * ThmM.condMeanV n D S / lamH)

lemma meanW_nonneg {n p : ℕ} (D : Data n p) (S : Finset (Fin p)) (wt b : Fin p → ℝ) :
    0 ≤ meanW D S wt b :=
  Finset.sum_nonneg fun _ _ => sq_nonneg _

lemma cW_nonneg {n p : ℕ} (D : Data n p) (S : Finset (Fin p)) (wt : Fin p → ℝ) : 0 ≤ cW D S wt :=
  Finset.sum_nonneg fun _ _ => sq_nonneg _

lemma condWSq_nonneg {n p : ℕ} (D : Data n p) (hD : ¬ Exceptional D) (S : Finset (Fin p))
    (wt b : Fin p → ℝ) {lamH : ℝ} (hlam : 0 < lamH) : 0 ≤ condWSq D S wt b lamH := by
  have hcm := condMeanV_nonneg D hD S
  unfold condWSq
  exact add_nonneg (mul_nonneg zero_le_two (meanW_nonneg D S wt b))
    (mul_nonneg (mul_nonneg zero_le_two (cW_nonneg D S wt))
      (div_nonneg (mul_nonneg (mul_nonneg (Nat.cast_nonneg _) (Nat.cast_nonneg _)) hcm) hlam.le))

/-- A weighted version of `ThmM.sum_betaOrig_sub_sq`. -/
lemma sum_wt_betaOrig_sub_sq {n p : ℕ} (D : Data n p) (S : Finset (Fin p)) (wt : Fin p → ℝ)
    (θ θ' : S → ℝ) :
    ∑ j, (wt j * (betaOrig D S θ j - betaOrig D S θ' j)) ^ 2
      = ∑ j : S, (wt j * (sy D * (θ j - θ' j) / dcol D j)) ^ 2 := by
  rw [← Finset.sum_subset (Finset.subset_univ S) (fun j _ hj => by simp [betaOrig, hj])]
  rw [← Finset.sum_coe_sort S]
  refine Finset.sum_congr rfl fun j _ => ?_
  simp only [betaOrig, j.2, ↓reduceDIte]
  ring

/-- Pointwise: `∑_j (w_j(β_j - b_j))² ≤ 2 meanW + 2 cW s_y² ‖θ - m_S‖²`. -/
lemma wsq_le {n p : ℕ} (D : Data n p) (S : Finset (Fin p)) (wt b : Fin p → ℝ) (θ : S → ℝ) :
    ∑ j, (wt j * (betaOrig D S θ j - b j)) ^ 2
      ≤ 2 * meanW D S wt b + 2 * (cW D S wt * sy D ^ 2)
          * ∑ j : S, (θ j - slabMean n (Aof D S) (ystd D) j) ^ 2 := by
  have h1 : ∑ j, (wt j * (betaOrig D S θ j - b j)) ^ 2
      ≤ 2 * ∑ j, (wt j * (ThmM.betaBar D S j - b j)) ^ 2
        + 2 * ∑ j, (wt j * (betaOrig D S θ j - ThmM.betaBar D S j)) ^ 2 := by
    rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
    exact Finset.sum_le_sum fun j _ => by
      nlinarith [sq_nonneg (wt j * (betaOrig D S θ j - ThmM.betaBar D S j)
        - wt j * (ThmM.betaBar D S j - b j))]
  have h2 : ∑ j, (wt j * (betaOrig D S θ j - ThmM.betaBar D S j)) ^ 2
      ≤ cW D S wt * sy D ^ 2 * ∑ j : S, (θ j - slabMean n (Aof D S) (ystd D) j) ^ 2 := by
    rw [ThmM.betaBar_eq_betaOrig, sum_wt_betaOrig_sub_sq, Finset.mul_sum]
    refine Finset.sum_le_sum fun j _ => ?_
    have hc : (wt j / dcol D j) ^ 2 ≤ cW D S wt :=
      Finset.single_le_sum (f := fun i : S => (wt i / dcol D i) ^ 2) (fun i _ => sq_nonneg _)
        (Finset.mem_univ j)
    have hx : 0 ≤ sy D ^ 2 * (θ j - slabMean n (Aof D S) (ystd D) j) ^ 2 :=
      mul_nonneg (sq_nonneg _) (sq_nonneg _)
    calc (wt j * (sy D * (θ j - slabMean n (Aof D S) (ystd D) j) / dcol D j)) ^ 2
        = (wt j / dcol D j) ^ 2 * (sy D ^ 2 * (θ j - slabMean n (Aof D S) (ystd D) j) ^ 2) := by ring
      _ ≤ cW D S wt * (sy D ^ 2 * (θ j - slabMean n (Aof D S) (ystd D) j) ^ 2) :=
          mul_le_mul_of_nonneg_right hc hx
      _ = cW D S wt * sy D ^ 2 * (θ j - slabMean n (Aof D S) (ystd D) j) ^ 2 := by ring
  unfold meanW
  linarith

/-- **`A5:C`(ii), Markov form.** On a data set with a defined posterior, for `S ∈ Ω`, weights `w`, a target `b`,
a precision floor `H_S ⪰ λ I` (`λ > 0`) and `τ > 0`: every event `E` that on the model `S` forces
`τ < ∑_j (w_j(β_j - b_j))²` has `Π(E ∣ S, D) ≤ condWSq D S w b λ / τ`. -/
theorem postProbCond_le_of_wsq {n p : ℕ} (D : Data n p) (hD : ¬ Exceptional D) {S : Finset (Fin p)}
    (hS : S ∈ Omega D) (wt b : Fin p → ℝ) {lamH : ℝ} (hlam : 0 < lamH)
    (hH : ∀ w : S → ℝ, lamH * (w ⬝ᵥ w) ≤ w ⬝ᵥ Hmat n (Aof D S) *ᵥ w) {τ : ℝ} (hτ : 0 < τ)
    (E : DrawEvent p)
    (hE : ∀ (θ : S → ℝ) (v : ℝ), E S θ v → τ < ∑ j, (wt j * (betaOrig D S θ j - b j)) ^ 2) :
    postProbCond D S E ≤ condWSq D S wt b lamH / τ := by
  have hn2 := c3_two_le D hD
  have hn1 : 1 ≤ n := by omega
  have hν := c3_nuPost_gt_one hn2
  have hb := bPost_pos hn1 D S
  have hπm : 0 ≤ modelPrior D S * mS D S := mul_nonneg (modelPrior_nonneg D S) (mS_pos hn1 D S).le
  have hP : 0 ≤ 2 * meanW D S wt b := mul_nonneg zero_le_two (meanW_nonneg D S wt b)
  have hR : 0 ≤ 2 * (cW D S wt * sy D ^ 2) :=
    mul_nonneg zero_le_two (mul_nonneg (cW_nonneg D S wt) (sq_nonneg _))
  obtain ⟨Kc, hKc⟩ : ∃ K : ℝ, K = 2 * (cW D S wt * sy D ^ 2) * ((S.card : ℝ) * n / lamH) := ⟨_, rfl⟩
  have hK : 0 ≤ Kc := by
    rw [hKc]
    exact mul_nonneg hR (div_nonneg (mul_nonneg (Nat.cast_nonneg _) (Nat.cast_nonneg _)) hlam.le)
  have hC0 := condWSq_nonneg D hD S wt b hlam
  have hτ' : 0 ≤ 1 / τ := (one_div_pos.mpr hτ).le
  -- Markov, pointwise in `θ`
  have hmarkov : ∀ v : ℝ, 0 < v → ∀ θ : S → ℝ, ∀ (Q : Prop) (inst : Decidable Q),
      (Q → τ < ∑ j, (wt j * (betaOrig D S θ j - b j)) ^ 2) →
      @ite _ Q inst (ENNReal.ofReal (joint D S θ v)) 0
        ≤ ENNReal.ofReal (1 / τ) * ENNReal.ofReal ((2 * meanW D S wt b + 2 * (cW D S wt * sy D ^ 2)
            * ∑ j : S, (θ j - slabMean n (Aof D S) (ystd D) j) ^ 2) * joint D S θ v) := by
    intro v hv θ Q inst hQ
    split_ifs with h
    · have hlt := hQ h
      have hjn := ThmM.joint_nonneg D S θ hv
      have hw := wsq_le D S wt b θ
      rw [← ENNReal.ofReal_mul hτ']
      apply ENNReal.ofReal_le_ofReal
      have h1 : 1 ≤ 1 / τ * (2 * meanW D S wt b + 2 * (cW D S wt * sy D ^ 2)
            * ∑ j : S, (θ j - slabMean n (Aof D S) (ystd D) j) ^ 2) := by
        rw [div_mul_eq_mul_div, one_mul, le_div_iff₀ hτ]
        linarith
      calc joint D S θ v = 1 * joint D S θ v := (one_mul _).symm
        _ ≤ _ := mul_le_mul_of_nonneg_right h1 hjn
        _ = _ := by ring
    · exact zero_le
  -- the inner (`θ`) bound, for every `v > 0`
  have hinner : ∀ v : ℝ, 0 < v → ∀ (Q : (S → ℝ) → Prop) (inst : ∀ θ, Decidable (Q θ)),
      (∀ θ, Q θ → τ < ∑ j, (wt j * (betaOrig D S θ j - b j)) ^ 2) →
      (∫⁻ θ : S → ℝ, @ite _ (Q θ) (inst θ) (ENNReal.ofReal (joint D S θ v)) 0)
        ≤ ENNReal.ofReal (1 / τ * (modelPrior D S * mS D S))
          * (ENNReal.ofReal (igDens (nuPost n) (bPost D S) v)
            * ENNReal.ofReal (2 * meanW D S wt b + Kc * v)) := by
    intro v hv Q inst hQ
    calc _ ≤ ∫⁻ θ : S → ℝ, ENNReal.ofReal (1 / τ) * ENNReal.ofReal ((2 * meanW D S wt b
              + 2 * (cW D S wt * sy D ^ 2)
              * ∑ j : S, (θ j - slabMean n (Aof D S) (ystd D) j) ^ 2) * joint D S θ v) :=
          lintegral_mono fun θ => hmarkov v hv θ (Q θ) (inst θ) (hQ θ)
      _ = ENNReal.ofReal (1 / τ) * ∫⁻ θ : S → ℝ, ENNReal.ofReal ((2 * meanW D S wt b
              + 2 * (cW D S wt * sy D ^ 2)
              * ∑ j : S, (θ j - slabMean n (Aof D S) (ystd D) j) ^ 2) * joint D S θ v) :=
          lintegral_const_mul' _ _ ENNReal.ofReal_ne_top
      _ ≤ ENNReal.ofReal (1 / τ) * (ENNReal.ofReal (2 * meanW D S wt b + 2 * (cW D S wt * sy D ^ 2)
              * ((S.card : ℝ) * ((n : ℝ) * v) / lamH))
            * (ENNReal.ofReal (modelPrior D S * mS D S)
              * ENNReal.ofReal (igDens (nuPost n) (bPost D S) v))) :=
          mul_le_mul_right (theta_lintegral_le_H hn1 D S hv hlam hH hP hR) _
      _ = _ := by
          have e : 2 * meanW D S wt b + 2 * (cW D S wt * sy D ^ 2)
                * ((S.card : ℝ) * ((n : ℝ) * v) / lamH)
              = 2 * meanW D S wt b + Kc * v := by
            rw [hKc]
            ring
          rw [e, ENNReal.ofReal_mul hτ']
          ring
  -- the slice of the model `S`
  have hslice : modelNum D S E
      ≤ ENNReal.ofReal (condWSq D S wt b lamH / τ) * ENNReal.ofReal (modelPrior D S * mS D S) := by
    unfold modelNum
    calc _ ≤ ∫⁻ v in Set.Ioi (0 : ℝ), ENNReal.ofReal (1 / τ * (modelPrior D S * mS D S))
            * (ENNReal.ofReal (igDens (nuPost n) (bPost D S) v)
              * ENNReal.ofReal (2 * meanW D S wt b + Kc * v)) := by
          refine lintegral_mono_ae ?_
          filter_upwards [ae_restrict_mem measurableSet_Ioi] with v hv
          exact hinner v hv _ _ (fun θ h => hE θ v h)
      _ = ENNReal.ofReal (1 / τ * (modelPrior D S * mS D S))
            * ∫⁻ v in Set.Ioi (0 : ℝ), ENNReal.ofReal (igDens (nuPost n) (bPost D S) v)
              * ENNReal.ofReal (2 * meanW D S wt b + Kc * v) :=
          lintegral_const_mul' _ _ ENNReal.ofReal_ne_top
      _ = _ := by
          rw [lintegral_ig_affine hν hb hP hK, ← ENNReal.ofReal_mul (mul_nonneg hτ' hπm),
            ← ENNReal.ofReal_mul (div_nonneg hC0 hτ.le)]
          congr 1
          rw [hKc]
          unfold condWSq ThmM.condMeanV ThmM.BS
          ring
  rw [postProbCond_eq D hS, modelNum_true hn1 D S]
  have hdiv := ENNReal.div_le_of_le_mul hslice
  have h := ENNReal.toReal_mono ENNReal.ofReal_ne_top hdiv
  rwa [ENNReal.toReal_ofReal (div_nonneg hC0 hτ.le)] at h

/-! ## 9. (I-b) Step 1: the mixture inequality `A5:mix` -/

/-- **`A5:mix`**: `Π(E ∣ D) ≤ Π(S ⊉ T ∣ D) + ∑_{S ∈ Ω, S ⊇ T} Π(S ∣ D) Π(E ∣ S, D)`, for every event `E`. -/
theorem postProb_le_mixture {n p : ℕ} (D : Data n p) (hD : ¬ Exceptional D) (T : Finset (Fin p))
    (E : DrawEvent p) :
    postProb D E ≤ postProb D (fun S _ _ => ¬ T ⊆ S)
      + ∑ S ∈ (Omega D).filter (fun S => T ⊆ S), postModel D S * postProbCond D S E := by
  have hn := c3_one_le D hD
  have ht := totR_pos hn D
  rw [postProb_eq_sum hn D E, postProb_eq_sum hn D (fun S _ _ => ¬ T ⊆ S), Finset.sum_filter,
    ← Finset.sum_add_distrib]
  refine Finset.sum_le_sum fun S hS => ?_
  have hm0 : 0 ≤ (modelNum D S (fun S' _ _ => ¬ T ⊆ S')).toReal / totR D :=
    div_nonneg ENNReal.toReal_nonneg ht.le
  split_ifs with hTS
  · rw [postModel_mul_postProbCond hn D hS E]
    linarith
  · have hm : modelNum D S (fun S' _ _ => ¬ T ⊆ S') = modelNum D S (fun _ _ _ => True) := by
      unfold modelNum
      simp [hTS]
    rw [hm, add_zero]
    exact div_le_div_of_nonneg_right
      (ENNReal.toReal_mono (modelNum_ne_top hn D S _) (modelNum_le_true D S E)) ht.le

/-- `Π(S ⊉ T ∣ D) + Π(S ⊇ T ∣ D) = 1`. -/
theorem postProb_not_add {n p : ℕ} (D : Data n p) (hD : ¬ Exceptional D) (T : Finset (Fin p)) :
    postProb D (fun S _ _ => ¬ T ⊆ S) + postProb D (fun S _ _ => T ⊆ S) = 1 := by
  have hn := c3_one_le D hD
  have ht := totR_pos hn D
  rw [postProb_eq_sum hn D (fun S _ _ => ¬ T ⊆ S), postProb_eq_sum hn D (fun S _ _ => T ⊆ S),
    ← Finset.sum_add_distrib]
  have h : ∀ S ∈ Omega D, (modelNum D S (fun S' _ _ => ¬ T ⊆ S')).toReal / totR D
      + (modelNum D S (fun S' _ _ => T ⊆ S')).toReal / totR D
      = (modelNum D S (fun _ _ _ => True)).toReal / totR D := by
    intro S _
    by_cases hTS : T ⊆ S
    · have h1 : modelNum D S (fun S' _ _ => ¬ T ⊆ S') = 0 := by
        unfold modelNum
        simp [hTS]
      have h2 : modelNum D S (fun S' _ _ => T ⊆ S') = modelNum D S (fun _ _ _ => True) := by
        unfold modelNum
        simp [hTS]
      rw [h1, h2]
      simp
    · have h1 : modelNum D S (fun S' _ _ => ¬ T ⊆ S') = modelNum D S (fun _ _ _ => True) := by
        unfold modelNum
        simp [hTS]
      have h2 : modelNum D S (fun S' _ _ => T ⊆ S') = 0 := by
        unfold modelNum
        simp [hTS]
      rw [h1, h2]
      simp
  rw [Finset.sum_congr rfl h, ← Finset.sum_div, sum_modelNum_true_toReal hn D, div_self ht.ne']

/-! ## 10. (II-b) Step 1: the TV line and the Markov remainder -/

lemma tv_alg {e0 R a0 A : ℝ} (ha0 : 0 < a0) (hA : 0 ≤ A) (he0 : 0 ≤ e0) (he0a : e0 ≤ a0)
    (hR : 0 ≤ R) (hRA : R ≤ A) :
    |(e0 + R) / (a0 + A) - e0 / a0| ≤ 1 - a0 / (a0 + A) := by
  have ht : 0 < a0 + A := by linarith
  have key : (e0 + R) / (a0 + A) - e0 / a0 = (R * a0 - e0 * A) / (a0 * (a0 + A)) := by
    rw [div_sub_div _ _ ht.ne' ha0.ne']
    congr 1 <;> ring
  have hrhs : 1 - a0 / (a0 + A) = A * a0 / (a0 * (a0 + A)) := by
    rw [one_sub_div ht.ne', div_eq_div_iff ht.ne' (mul_pos ha0 ht).ne']
    ring
  rw [key, hrhs, abs_div, abs_of_pos (mul_pos ha0 ht)]
  refine div_le_div_of_nonneg_right ?_ (mul_pos ha0 ht).le
  rw [abs_le]
  have h1 : 0 ≤ R * a0 := mul_nonneg hR ha0.le
  have h2 : R * a0 ≤ A * a0 := mul_le_mul_of_nonneg_right hRA ha0.le
  have h3 : 0 ≤ e0 * A := mul_nonneg he0 hA
  have h4 : e0 * A ≤ a0 * A := mul_le_mul_of_nonneg_right he0a hA
  constructor <;> linarith

/-- **TV line** (`cor_coef_IIb` item 1, for every event): on a data set with a defined posterior with
`Π(S₀ ∣ D) > 0`, `|Π(E ∣ D) - Π(E ∣ S₀, D)| ≤ 1 - Π(S₀ ∣ D)`. No measurability of `E` is needed. -/
theorem postProb_sub_postProbCond_abs_le {n p : ℕ} (D : Data n p) (hD : ¬ Exceptional D)
    (S0 : Finset (Fin p)) (hpos : 0 < postModel D S0) (E : DrawEvent p) :
    |postProb D E - postProbCond D S0 E| ≤ 1 - postModel D S0 := by
  have hn := c3_one_le D hD
  have hS0 := mem_Omega_of_postModel_pos D hpos
  have hfinE : ∀ S ∈ Omega D, modelNum D S E ≠ ⊤ := fun S _ => modelNum_ne_top hn D S E
  have hfinT : ∀ S ∈ Omega D, modelNum D S (fun _ _ _ => True) ≠ ⊤ :=
    fun S _ => modelNum_ne_top hn D S _
  have htot : totR D = (modelNum D S0 (fun _ _ _ => True)).toReal
        + ∑ S ∈ (Omega D).erase S0, (modelNum D S (fun _ _ _ => True)).toReal := by
    unfold totR
    rw [postNum_eq_sum_modelNum, ENNReal.toReal_sum hfinT, ← Finset.add_sum_erase (Omega D) _ hS0]
  have hE : postProb D E = ((modelNum D S0 E).toReal
        + ∑ S ∈ (Omega D).erase S0, (modelNum D S E).toReal) / totR D := by
    unfold postProb totR
    rw [ENNReal.toReal_div, postNum_eq_sum_modelNum D E, ENNReal.toReal_sum hfinE,
      ← Finset.add_sum_erase (Omega D) _ hS0]
  have hcond : postProbCond D S0 E
      = (modelNum D S0 E).toReal / (modelNum D S0 (fun _ _ _ => True)).toReal := by
    rw [postProbCond_eq D hS0, ENNReal.toReal_div]
  have hmod := postModel_eq_of_mem D hS0
  have ha0 : 0 < (modelNum D S0 (fun _ _ _ => True)).toReal := by
    refine lt_of_le_of_ne ENNReal.toReal_nonneg fun h => ?_
    rw [hmod, ← h, zero_div] at hpos
    exact lt_irrefl 0 hpos
  have hA : 0 ≤ ∑ S ∈ (Omega D).erase S0, (modelNum D S (fun _ _ _ => True)).toReal :=
    Finset.sum_nonneg fun _ _ => ENNReal.toReal_nonneg
  have he0a : (modelNum D S0 E).toReal ≤ (modelNum D S0 (fun _ _ _ => True)).toReal :=
    ENNReal.toReal_mono (hfinT S0 hS0) (modelNum_le_true D S0 E)
  have hR : 0 ≤ ∑ S ∈ (Omega D).erase S0, (modelNum D S E).toReal :=
    Finset.sum_nonneg fun _ _ => ENNReal.toReal_nonneg
  have hRA : ∑ S ∈ (Omega D).erase S0, (modelNum D S E).toReal
      ≤ ∑ S ∈ (Omega D).erase S0, (modelNum D S (fun _ _ _ => True)).toReal :=
    Finset.sum_le_sum fun S hS =>
      ENNReal.toReal_mono (hfinT S (Finset.mem_of_mem_erase hS)) (modelNum_le_true D S E)
  rw [hE, hcond, hmod, htot]
  exact tv_alg ha0 hA ENNReal.toReal_nonneg he0a hR hRA

/-- **TV + Markov** (`A5:tv`, general form): for weights `w`, a target `b`, `τ > 0` and every event `E` that on
`S₀` forces `τ < ∑_j (w_j(β_j - b_j))²`:
`Π(E ∣ D) ≤ {1 - Π(S₀ ∣ D)} + condWSq D S₀ w b λ_{S₀} / τ`. -/
theorem postProb_le_tv_markov {n p : ℕ} (D : Data n p) (hD : ¬ Exceptional D) (S0 : Finset (Fin p))
    (wt b : Fin p → ℝ) {τ : ℝ} (hτ : 0 < τ) (E : DrawEvent p)
    (hE : ∀ (θ : S0 → ℝ) (v : ℝ), E S0 θ v → τ < ∑ j, (wt j * (betaOrig D S0 θ j - b j)) ^ 2) :
    postProb D E ≤ (1 - postModel D S0) + condWSq D S0 wt b (lamS D S0) / τ := by
  have hn1 := c3_one_le D hD
  have hC0 := condWSq_nonneg D hD S0 wt b (lamS_pos D S0)
  have hCτ : 0 ≤ condWSq D S0 wt b (lamS D S0) / τ := div_nonneg hC0 hτ.le
  by_cases hpos : 0 < postModel D S0
  · have hS0 := mem_Omega_of_postModel_pos D hpos
    have htv := postProb_sub_postProbCond_abs_le D hD S0 hpos E
    have hcond := postProbCond_le_of_wsq D hD hS0 wt b (lamS_pos D S0) (quad_Hmat_ge_lamS D S0) hτ E hE
    rw [abs_le] at htv
    linarith [htv.2]
  · have h0 : postModel D S0 ≤ 0 := not_lt.mp hpos
    have h1 := (postProb_mem_Icc hn1 D E).2
    linarith

/-- The standardised-norm event forces the weighted squared error with weights `sd(x_j)`. -/
lemma stdNorm_event_imp (tr : TruthSeq) (n : ℕ) (δ : Fin (tr.p n) → ℝ) {c : ℝ} (hc : 0 ≤ c)
    (h : c < stdNorm tr n δ) : c ^ 2 < ∑ j, (tr.sd n j * δ j) ^ 2 := by
  unfold stdNorm at h
  have h1 : c ^ 2 < ∑ j, tr.var n j * δ j ^ 2 := (Real.lt_sqrt hc).mp h
  have h2 : ∑ j, tr.var n j * δ j ^ 2 = ∑ j, (tr.sd n j * δ j) ^ 2 := by
    refine Finset.sum_congr rfl fun j _ => ?_
    have hv : 0 ≤ tr.var n j := ProbabilityTheory.variance_nonneg _ _
    have hs : tr.sd n j ^ 2 = tr.var n j := Real.sq_sqrt hv
    rw [mul_pow, hs]
  rw [← h2]
  exact h1

open Classical in
/-- **The Markov remainder `R_n` of (II-b)** (deviation D-PC2):
`R_n = (n/σ_𝒞²) condWSq D S₀ (sd) (β^𝒞) λ_{S₀}` on data sets with a defined posterior and `σ_𝒞 > 0`, else `0`. -/
def RnCoef (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)) : ℝ :=
  if ¬ Exceptional D ∧ 0 < tr.σ n then
    (n : ℝ) / tr.σ n ^ 2 * condWSq D (tr.S0 n) (tr.sd n) (tr.β n) (lamS D (tr.S0 n))
  else 0

lemma RnCoef_nonneg (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)) : 0 ≤ RnCoef tr n D := by
  unfold RnCoef
  split_ifs with h
  · exact mul_nonneg (div_nonneg (Nat.cast_nonneg _) (sq_nonneg _))
      (condWSq_nonneg D h.1 _ _ _ (lamS_pos D _))
  · exact le_rfl

/-- **`cor_coef_IIb` item 3, Markov clause**: on every data set with a defined posterior, `σ_𝒞 > 0`, every
`M > 0`: `Π{‖β - β^𝒞‖_st > M σ_𝒞/√n ∣ D} ≤ {1 - Π(S₀ ∣ D)} + R_n/M²`. -/
theorem postProb_stdNorm_le_RnCoef (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n))
    (hD : ¬ Exceptional D) (hσ : 0 < tr.σ n) (M : ℝ) (hM : 0 < M) :
    postProb D (fun S θ _ => M * tr.σ n / Real.sqrt (n : ℝ) <
        stdNorm tr n (fun j => betaOrig D S θ j - tr.β n j))
      ≤ (1 - postModel D (tr.S0 n)) + RnCoef tr n D / M ^ 2 := by
  have hn1 := c3_one_le D hD
  have hnpos : (0 : ℝ) < n := by exact_mod_cast hn1
  have hsq : 0 < Real.sqrt (n : ℝ) := Real.sqrt_pos.mpr hnpos
  have hc : 0 < M * tr.σ n / Real.sqrt (n : ℝ) := div_pos (mul_pos hM hσ) hsq
  have hτ : 0 < (M * tr.σ n / Real.sqrt (n : ℝ)) ^ 2 := pow_pos hc 2
  have h := postProb_le_tv_markov D hD (tr.S0 n) (tr.sd n) (tr.β n) hτ
    (fun S θ _ => M * tr.σ n / Real.sqrt (n : ℝ) < stdNorm tr n (fun j => betaOrig D S θ j - tr.β n j))
    (fun θ v hθ => stdNorm_event_imp tr n _ hc.le hθ)
  have hval : condWSq D (tr.S0 n) (tr.sd n) (tr.β n) (lamS D (tr.S0 n))
        / (M * tr.σ n / Real.sqrt (n : ℝ)) ^ 2
      = RnCoef tr n D / M ^ 2 := by
    unfold RnCoef
    rw [if_pos (And.intro hD hσ), div_pow, mul_pow, Real.sq_sqrt hnpos.le, div_div_eq_mul_div]
    ring
  rw [hval] at h
  exact h

end SmcBvs.Cor3
