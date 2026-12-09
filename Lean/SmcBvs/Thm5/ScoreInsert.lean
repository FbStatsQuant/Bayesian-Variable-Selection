import SmcBvs.Posterior.ClosedForm
import SmcBvs.LinAlg.SpectralDet
import SmcBvs.Prior.Lemmas

/-!
# Theorem 5, Lemma `A7:improve`, steps (C.1) and (C.2): one addition to the score

Source: `Manuscript/jrssb_draft/appendix/A7_thm5.tex`, Lemma `A7:improve`, notation paragraph and steps
(C.1) "Exact one-addition identity" and (C.2) "Price bound"; fact (E4).

For `S ∈ Ω`, `j ∉ S` with `S⁺ = S ∪ {j} ∈ Ω`, `k = |S|`, `γ(S) = ϖ(S) m(S)` (`modelPrior D S * mS D S`):

* `B_S = I - X_S (G_S + ε₀ I)⁻¹ X_Sᵀ` (`T5.BIns`), `ε₀ = 1/(n+1)` (`T5.eps0`);
* `c_j = x_jᵀ B_S x_j` (`T5.cIns`), `a_j = x_jᵀ (I - X_S (G_S + I)⁻¹ X_Sᵀ) x_j` (`T5.aIns`);
* `x_jᵀ B_S y` (`T5.zIns`), `Δ_j = (x_jᵀ B_S y)² / ((1 + 1/n) c_j + 1/n)` (`T5.deltaIns`);
* price `log((2p-1-k)/(k+1)) + ½ log((1+(n+1)c_j)/(1+a_j))` (`T5.priceIns`), `p = pret D`.

Main results.
* (C.1) three ratios: `modelPrior_insert_div` (prior), `DS_insert` (determinants), `QS_insert`
  (`Q_{S⁺} = Q_S - Δ_j`); assembled: `gamma_insert_div` (ratio form) and `log_gamma_insert` (log form).
* (C.2) `cIns_nonneg`, `cIns_le_aIns`, `detRatio_le`, `priceIns_le`, `log_two_mul_add_le`, `priceIns_le_ell`.
* (C.3 input) `fitGain_ge`, `log_gamma_insert_ge`, `gamma_lt_gamma_insert`.

Route inside the steps.  Determinants: the library's `DW_step` (matrix determinant lemma on `W = X_S X_Sᵀ`), where
`c_j = uVal (n+1) W x_j` and `a_j = uVal 1 W x_j` (`cIns_eq_uVal`, `aIns_eq_uVal`).  Fit: instead of the augmented
least-squares projection of (E4), the same rank-one update is done on `B_S = ((n+1)W + I)⁻¹` (`BIns_eq_inv`):
`Q_S = (yᵀy + n yᵀB_S y)/(n+1)` (`Qscore_eq_inv`) and the Sherman–Morrison quadratic form
(`quad_inv_add_rankOne`), which gives the same identity `Q_{S⁺} = Q_S - Δ_j`.

Remark on (C.2).  The paper's last step `log 2 + ½ log(1 + 1/n) ≤ 1` holds for `n ≥ 2` and fails at `n = 1`
(`1.5 log 2 > 1`).  `log_two_mul_add_le` is stated for `n ≥ 2`; this costs nothing, since `S ∪ {j} ∈ Ω` forces
`n ≥ 2` (`two_le_of_insert_mem`: `|S ∪ {j}| ≥ 1` and `K ≤ ⌊n/2⌋`).
-/

set_option linter.unusedSectionVars false

noncomputable section
open Matrix

namespace SmcBvs

namespace T5

/-! ### Generic linear algebra -/

section Generic

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ] [DecidableEq ι]

lemma vecMulVec_self_mulVec (x u : ι → ℝ) : vecMulVec x x *ᵥ u = (x ⬝ᵥ u) • x := by
  funext i
  simp only [Matrix.mulVec, dotProduct, vecMulVec_apply, Pi.smul_apply, smul_eq_mul, Finset.sum_mul]
  exact Finset.sum_congr rfl fun k _ => by ring

/-- Sherman–Morrison, as a quadratic form: for symmetric invertible `M`,
`yᵀ (M + c x xᵀ)⁻¹ y = yᵀ M⁻¹ y - c (xᵀ M⁻¹ y)² / (1 + c xᵀ M⁻¹ x)`. -/
lemma quad_inv_add_rankOne {M : Matrix ι ι ℝ} (hMs : Mᵀ = M) (hM : IsUnit M.det) (c : ℝ)
    (x y : ι → ℝ) (hM' : IsUnit (M + c • vecMulVec x x).det)
    (h1 : 1 + c * (x ⬝ᵥ M⁻¹ *ᵥ x) ≠ 0) :
    y ⬝ᵥ (M + c • vecMulVec x x)⁻¹ *ᵥ y
      = y ⬝ᵥ M⁻¹ *ᵥ y - c * (x ⬝ᵥ M⁻¹ *ᵥ y) ^ 2 / (1 + c * (x ⬝ᵥ M⁻¹ *ᵥ x)) := by
  obtain ⟨u, hu⟩ : ∃ u, u = (M + c • vecMulVec x x)⁻¹ *ᵥ y := ⟨_, rfl⟩
  rw [← hu]
  have hMu : (M + c • vecMulVec x x) *ᵥ u = y := by
    rw [hu, mulVec_mulVec, Matrix.mul_nonsing_inv _ hM', one_mulVec]
  rw [add_mulVec, smul_mulVec, vecMulVec_self_mulVec] at hMu
  have hMu' : M *ᵥ u = y - (c * (x ⬝ᵥ u)) • x := by
    rw [eq_sub_iff_add_eq, ← hMu, smul_smul]
  have hu' : u = M⁻¹ *ᵥ y - (c * (x ⬝ᵥ u)) • (M⁻¹ *ᵥ x) := by
    calc u = M⁻¹ *ᵥ (M *ᵥ u) := by rw [mulVec_mulVec, Matrix.nonsing_inv_mul _ hM, one_mulVec]
      _ = _ := by rw [hMu', mulVec_sub, mulVec_smul]
  have hsym : (M⁻¹)ᵀ = M⁻¹ := by rw [Matrix.transpose_nonsing_inv, hMs]
  have hyx : y ⬝ᵥ M⁻¹ *ᵥ x = x ⬝ᵥ M⁻¹ *ᵥ y := dot_mulVec_comm hsym y x
  have ht : (x ⬝ᵥ u) * (1 + c * (x ⬝ᵥ M⁻¹ *ᵥ x)) = x ⬝ᵥ M⁻¹ *ᵥ y := by
    have h := congrArg (fun v => x ⬝ᵥ v) hu'
    simp only [dotProduct_sub, dotProduct_smul, smul_eq_mul] at h
    linear_combination h
  have hyu : y ⬝ᵥ u = y ⬝ᵥ M⁻¹ *ᵥ y - c * (x ⬝ᵥ u) * (x ⬝ᵥ M⁻¹ *ᵥ y) := by
    conv_lhs => rw [hu']
    rw [dotProduct_sub, dotProduct_smul, smul_eq_mul, hyx]
  have hxu : x ⬝ᵥ u = (x ⬝ᵥ M⁻¹ *ᵥ y) / (1 + c * (x ⬝ᵥ M⁻¹ *ᵥ x)) := by
    rw [eq_div_iff h1]; exact ht
  rw [hyu, hxu]
  ring

/-- `Q(Y) = (YᵀY + n Yᵀ((n+1) A Aᵀ + I)⁻¹ Y)/(n+1)`. -/
lemma Qscore_eq_inv (n : ℕ) (A : Matrix ι κ ℝ) (Y : ι → ℝ) :
    Qscore n A Y
      = (Y ⬝ᵥ Y + (n : ℝ) * (Y ⬝ᵥ (((n : ℝ) + 1) • (A * Aᵀ) + 1)⁻¹ *ᵥ Y)) / ((n : ℝ) + 1) := by
  have hc : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  have hK := posDef_ridge_scalar hc A
  have hH : Hmat n A = ((n : ℝ) + 1) • (Aᵀ * A + (1 / ((n : ℝ) + 1)) • (1 : Matrix κ κ ℝ)) := by
    unfold Hmat
    rw [smul_add, smul_smul, mul_one_div_cancel hc.ne', one_smul]
  have hHinv : (Hmat n A)⁻¹
      = ((n : ℝ) + 1)⁻¹ • (Aᵀ * A + (1 / ((n : ℝ) + 1)) • (1 : Matrix κ κ ℝ))⁻¹ := by
    rw [hH]
    apply Matrix.inv_eq_right_inv
    rw [Matrix.smul_mul, Matrix.mul_smul, smul_smul, mul_inv_cancel₀ hc.ne', one_smul,
      ridgeK_mul_inv hK]
  have hsm : A * (Hmat n A)⁻¹ * Aᵀ = ((n : ℝ) + 1)⁻¹ • (1 - (((n : ℝ) + 1) • (A * Aᵀ) + 1)⁻¹) := by
    rw [inv_eq_one_sub_smoother hc, sub_sub_cancel, hHinv]
    unfold ridgeSmoother
    rw [Matrix.mul_smul, Matrix.smul_mul]
  have hinv : ((n : ℝ) + 1) * ((n : ℝ) + 1)⁻¹ = 1 := mul_inv_cancel₀ hc.ne'
  unfold Qscore
  rw [← dot_ASAt A (Hmat n A)⁻¹ Y, hsm, smul_mulVec, dotProduct_smul, smul_eq_mul, sub_mulVec,
    one_mulVec, dotProduct_sub]
  rw [eq_div_iff hc.ne']
  linear_combination (-(n : ℝ) * (Y ⬝ᵥ Y - Y ⬝ᵥ (((n : ℝ) + 1) • (A * Aᵀ) + 1)⁻¹ *ᵥ Y)) * hinv

/-- The rank-one step of `Yᵀ((n+1)W + I)⁻¹Y` when `W = BBᵀ` becomes `W + xxᵀ`. -/
lemma quadInv_step (n : ℕ) (B : Matrix ι κ ℝ) (x y : ι → ℝ)
    (hW' : (B * Bᵀ + vecMulVec x x).PosSemidef) :
    y ⬝ᵥ (((n : ℝ) + 1) • (B * Bᵀ + vecMulVec x x) + 1)⁻¹ *ᵥ y
      = y ⬝ᵥ (((n : ℝ) + 1) • (B * Bᵀ) + 1)⁻¹ *ᵥ y
        - ((n : ℝ) + 1) * (x ⬝ᵥ (((n : ℝ) + 1) • (B * Bᵀ) + 1)⁻¹ *ᵥ y) ^ 2
          / (1 + ((n : ℝ) + 1) * uVal ((n : ℝ) + 1) (B * Bᵀ) x) := by
  have hc : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  have hWpsd := posSemidef_gram' B
  have hM := isUnit_det_of_posDef (posDef_smul_add_one hWpsd hc.le)
  have hM' := isUnit_det_of_posDef (posDef_smul_add_one hW' hc.le)
  have e : ((n : ℝ) + 1) • (B * Bᵀ + vecMulVec x x) + 1
      = (((n : ℝ) + 1) • (B * Bᵀ) + 1) + ((n : ℝ) + 1) • vecMulVec x x := by
    rw [smul_add]; abel
  rw [e] at hM' ⊢
  have hMs : (((n : ℝ) + 1) • (B * Bᵀ) + 1)ᵀ = ((n : ℝ) + 1) • (B * Bᵀ) + 1 := by
    rw [transpose_add, transpose_smul, transpose_mul, transpose_transpose, transpose_one]
  have hu : 0 ≤ x ⬝ᵥ (((n : ℝ) + 1) • (B * Bᵀ) + 1)⁻¹ *ᵥ x := uVal_nonneg hc B x
  have h1 : 1 + ((n : ℝ) + 1) * (x ⬝ᵥ (((n : ℝ) + 1) • (B * Bᵀ) + 1)⁻¹ *ᵥ x) ≠ 0 := by
    have := mul_nonneg hc.le hu
    linarith
  rw [quad_inv_add_rankOne hMs hM _ x y hM' h1]
  rfl

end Generic

/-! ### The objects of (C.1) -/

variable {n p : ℕ}

/-- `ε₀ = 1/(n+1)`. -/
def eps0 (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

/-- The standardised column `x_j`. -/
def xIns (D : Data n p) (j : Fin p) : Fin n → ℝ := fun i => Xstd D i j

/-- `B_S = I - X_S (G_S + ε₀ I)⁻¹ X_Sᵀ`. -/
def BIns (D : Data n p) (S : Finset (Fin p)) : Matrix (Fin n) (Fin n) ℝ :=
  1 - Aof D S * ((Aof D S)ᵀ * Aof D S + eps0 n • (1 : Matrix S S ℝ))⁻¹ * (Aof D S)ᵀ

/-- `c_j = x_jᵀ B_S x_j`. -/
def cIns (D : Data n p) (S : Finset (Fin p)) (j : Fin p) : ℝ := xIns D j ⬝ᵥ BIns D S *ᵥ xIns D j

/-- `a_j = x_jᵀ (I - X_S (G_S + I)⁻¹ X_Sᵀ) x_j`. -/
def aIns (D : Data n p) (S : Finset (Fin p)) (j : Fin p) : ℝ :=
  xIns D j ⬝ᵥ (1 - Aof D S * ((Aof D S)ᵀ * Aof D S + 1)⁻¹ * (Aof D S)ᵀ) *ᵥ xIns D j

/-- `x_jᵀ B_S y`. -/
def zIns (D : Data n p) (S : Finset (Fin p)) (j : Fin p) : ℝ := xIns D j ⬝ᵥ BIns D S *ᵥ ystd D

/-- `Δ_j = (x_jᵀ B_S y)² / ((1 + 1/n) c_j + 1/n)`. -/
def deltaIns (D : Data n p) (S : Finset (Fin p)) (j : Fin p) : ℝ :=
  zIns D S j ^ 2 / ((1 + 1 / (n : ℝ)) * cIns D S j + 1 / (n : ℝ))

/-- The price `log((2p-1-k)/(k+1)) + ½ log((1+(n+1)c_j)/(1+a_j))`, `p = pret D`, `k = |S|`. -/
def priceIns (D : Data n p) (S : Finset (Fin p)) (j : Fin p) : ℝ :=
  Real.log ((2 * (pret D : ℝ) - 1 - (S.card : ℝ)) / ((S.card : ℝ) + 1))
    + 1 / 2 * Real.log ((1 + ((n : ℝ) + 1) * cIns D S j) / (1 + aIns D S j))

/-! ### Relations to the library's objects -/

lemma BIns_eq_inv (D : Data n p) (S : Finset (Fin p)) :
    BIns D S = (((n : ℝ) + 1) • (Aof D S * (Aof D S)ᵀ) + 1)⁻¹ := by
  rw [inv_eq_one_sub_smoother (by positivity : (0 : ℝ) < (n : ℝ) + 1)]
  rfl

lemma cIns_eq_uVal (D : Data n p) (S : Finset (Fin p)) (j : Fin p) :
    cIns D S j = uVal ((n : ℝ) + 1) (Aof D S * (Aof D S)ᵀ) (xIns D j) := by
  unfold cIns uVal
  rw [BIns_eq_inv]

lemma aIns_eq_uVal (D : Data n p) (S : Finset (Fin p)) (j : Fin p) :
    aIns D S j = uVal 1 (Aof D S * (Aof D S)ᵀ) (xIns D j) := by
  rw [uVal_eq_ridge one_pos]
  unfold aIns ridgeSmoother
  simp only [div_one, one_smul]

lemma gram_insert (D : Data n p) {S : Finset (Fin p)} {j : Fin p} (hj : j ∉ S) :
    Aof D (insert j S) * (Aof D (insert j S))ᵀ
      = Aof D S * (Aof D S)ᵀ + vecMulVec (xIns D j) (xIns D j) := by
  exact gram_colSub_insert (Matrix.of (Xstd D)) hj

/-! ### Model-space facts -/

lemma card_le_of_mem_Omega {D : Data n p} {S : Finset (Fin p)} (hS : S ∈ Omega D) :
    S.card ≤ pret D ∧ S.card ≤ capK n (pret D) := by
  unfold Omega at hS
  rw [Finset.mem_filter, Finset.mem_powerset] at hS
  exact ⟨Finset.card_le_card hS.1, hS.2⟩

lemma mem_Omega_of_subset {D : Data n p} {S T : Finset (Fin p)} (hST : S ⊆ T) (hT : T ∈ Omega D) :
    S ∈ Omega D := by
  unfold Omega at hT ⊢
  rw [Finset.mem_filter, Finset.mem_powerset] at hT ⊢
  exact ⟨hST.trans hT.1, (Finset.card_le_card hST).trans hT.2⟩

lemma succ_card_le_pret {D : Data n p} {S : Finset (Fin p)} {j : Fin p} (hj : j ∉ S)
    (hS' : insert j S ∈ Omega D) : S.card + 1 ≤ pret D := by
  have h := (card_le_of_mem_Omega hS').1
  rwa [Finset.card_insert_of_notMem hj] at h

/-- `S ∪ {j} ∈ Ω` forces `n ≥ 2` (`K ≤ ⌊n/2⌋`). -/
lemma two_le_of_insert_mem {D : Data n p} {S : Finset (Fin p)} {j : Fin p} (hj : j ∉ S)
    (hS' : insert j S ∈ Omega D) : 2 ≤ n := by
  have h := (card_le_of_mem_Omega hS').2
  rw [Finset.card_insert_of_notMem hj] at h
  have h2 : capK n (pret D) ≤ n / 2 := min_le_right _ _
  omega

lemma modelPrior_pos_of_mem {D : Data n p} {S : Finset (Fin p)} (hS : S ∈ Omega D) :
    0 < modelPrior D S := by
  have hk := (card_le_of_mem_Omega hS).1
  unfold modelPrior
  rw [varpi_eq]
  exact div_pos (wPrior_pos _ _ (by omega)) (WK_pos _ _)

/-- `γ(S) > 0` on `Ω`. -/
lemma gamma_pos (hn : 1 ≤ n) {D : Data n p} {S : Finset (Fin p)} (hS : S ∈ Omega D) :
    0 < modelPrior D S * mS D S := by
  exact mul_pos (modelPrior_pos_of_mem hS) (mS_pos hn D S)

/-! ### Positivity facts -/

lemma cIns_nonneg (D : Data n p) (S : Finset (Fin p)) (j : Fin p) : 0 ≤ cIns D S j := by
  rw [cIns_eq_uVal]
  exact uVal_nonneg (by positivity) _ _

lemma aIns_nonneg (D : Data n p) (S : Finset (Fin p)) (j : Fin p) : 0 ≤ aIns D S j := by
  rw [aIns_eq_uVal]
  exact uVal_nonneg one_pos _ _

lemma deltaIns_den_pos (hn : 1 ≤ n) (D : Data n p) (S : Finset (Fin p)) (j : Fin p) :
    0 < (1 + 1 / (n : ℝ)) * cIns D S j + 1 / (n : ℝ) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have h1 : (0 : ℝ) < 1 / (n : ℝ) := by positivity
  have h2 := mul_nonneg (by positivity : (0 : ℝ) ≤ 1 + 1 / (n : ℝ)) (cIns_nonneg D S j)
  linarith

lemma deltaIns_nonneg (hn : 1 ≤ n) (D : Data n p) (S : Finset (Fin p)) (j : Fin p) :
    0 ≤ deltaIns D S j := by
  unfold deltaIns
  exact div_nonneg (sq_nonneg _) (deltaIns_den_pos hn D S j).le

lemma detRatio_pos (D : Data n p) (S : Finset (Fin p)) (j : Fin p) :
    0 < (1 + ((n : ℝ) + 1) * cIns D S j) / (1 + aIns D S j) := by
  have hc := cIns_nonneg D S j
  have ha := aIns_nonneg D S j
  have h := mul_nonneg (by positivity : (0 : ℝ) ≤ (n : ℝ) + 1) hc
  exact div_pos (by linarith) (by linarith)

/-- `Δ_j = n (x_jᵀ B_S y)² / (1 + (n+1) c_j)`. -/
lemma deltaIns_eq (hn : 1 ≤ n) (D : Data n p) (S : Finset (Fin p)) (j : Fin p) :
    deltaIns D S j = (n : ℝ) * zIns D S j ^ 2 / (1 + ((n : ℝ) + 1) * cIns D S j) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hc := cIns_nonneg D S j
  have hE : 0 < 1 + ((n : ℝ) + 1) * cIns D S j := by
    have := mul_nonneg (by positivity : (0 : ℝ) ≤ (n : ℝ) + 1) hc
    linarith
  have hinv : (n : ℝ) * (1 / (n : ℝ)) = 1 := mul_one_div_cancel hn'.ne'
  unfold deltaIns
  rw [div_eq_div_iff (deltaIns_den_pos hn D S j).ne' hE.ne']
  linear_combination (-(zIns D S j ^ 2 + zIns D S j ^ 2 * cIns D S j)) * hinv

/-! ### (C.1) The three ratios -/

/-- Prior ratio: `ϖ(S⁺)/ϖ(S) = (k+1)/(2p-1-k)`. -/
theorem modelPrior_insert_div (D : Data n p) {S : Finset (Fin p)} {j : Fin p} (hj : j ∉ S)
    (hS' : insert j S ∈ Omega D) :
    modelPrior D (insert j S) / modelPrior D S
      = ((S.card : ℝ) + 1) / (2 * (pret D : ℝ) - 1 - (S.card : ℝ)) := by
  have hk := succ_card_le_pret hj hS'
  have hw := wPrior_succ_mul hk
  have hW := WK_pos n (pret D)
  have hw0 : 0 < wPrior (pret D) S.card := wPrior_pos _ _ (by omega)
  have hk' : ((S.card : ℝ) + 1) ≤ (pret D : ℝ) := by exact_mod_cast hk
  have hk0 : (0 : ℝ) ≤ S.card := Nat.cast_nonneg _
  have hden : (0 : ℝ) < 2 * (pret D : ℝ) - 1 - S.card := by linarith
  unfold modelPrior
  rw [Finset.card_insert_of_notMem hj, varpi_eq, varpi_eq, div_div_div_cancel_right₀ hW.ne',
    div_eq_div_iff hw0.ne' hden.ne']
  linear_combination hw

/-- Determinant ratio: `D_{S⁺} = D_S (1 + (n+1) c_j)/(1 + a_j)`. -/
theorem DS_insert (D : Data n p) {S : Finset (Fin p)} {j : Fin p} (hj : j ∉ S) :
    DS D (insert j S) = DS D S * ((1 + ((n : ℝ) + 1) * cIns D S j) / (1 + aIns D S j)) := by
  unfold DS
  rw [Dfac_eq_DW, Dfac_eq_DW, gram_insert D hj, DW_step n (posSemidef_gram' (Aof D S)),
    ← cIns_eq_uVal D S j, ← aIns_eq_uVal D S j]

/-- Fit: `Q_{S⁺} = Q_S - Δ_j`. -/
theorem QS_insert (hn : 1 ≤ n) (D : Data n p) {S : Finset (Fin p)} {j : Fin p} (hj : j ∉ S) :
    QS D (insert j S) = QS D S - deltaIns D S j := by
  have hc : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  have hW' : (Aof D S * (Aof D S)ᵀ + vecMulVec (xIns D j) (xIns D j)).PosSemidef := by
    rw [← gram_insert D hj]; exact posSemidef_gram' _
  have hinv : ((n : ℝ) + 1) * ((n : ℝ) + 1)⁻¹ = 1 := mul_inv_cancel₀ hc.ne'
  unfold QS
  rw [Qscore_eq_inv, Qscore_eq_inv, gram_insert D hj, quadInv_step n (Aof D S) (xIns D j) (ystd D) hW',
    ← BIns_eq_inv D S, ← cIns_eq_uVal D S j, deltaIns_eq hn D S j]
  unfold zIns
  linear_combination (-((n : ℝ) * (xIns D j ⬝ᵥ BIns D S *ᵥ ystd D) ^ 2
    / (1 + ((n : ℝ) + 1) * cIns D S j))) * hinv

/-- `0 ≤ Δ_j < 2b₀ + Q_S`. -/
lemma deltaIns_lt (hn : 1 ≤ n) (D : Data n p) {S : Finset (Fin p)} {j : Fin p} (hj : j ∉ S) :
    deltaIns D S j < 2 * b0 + QS D S := by
  have hb := b0_pos
  have hQ1 := QS_nonneg hn D (insert j S)
  rw [QS_insert hn D hj] at hQ1
  linarith

lemma fit_den_pos (hn : 1 ≤ n) (D : Data n p) {S : Finset (Fin p)} {j : Fin p} (hj : j ∉ S) :
    0 < 2 * b0 + QS D S - deltaIns D S j := by
  have := deltaIns_lt hn D hj
  linarith

/-- `log m(S) = log C_n - ½ log D_S - ς_n log(2b₀ + Q_S)`. -/
lemma log_mS (hn : 1 ≤ n) (D : Data n p) (S : Finset (Fin p)) :
    Real.log (mS D S)
      = Real.log ((2 * b0) ^ a0 * Real.Gamma (nuPost n) / (Real.pi ^ ((n : ℝ) / 2) * Real.Gamma a0))
        + (-(1 : ℝ) / 2) * Real.log (DS D S) + (-(nuPost n)) * Real.log (2 * b0 + QS D S) := by
  have h1 := b0_pos
  have h2 := a0_pos
  have h3 := Real.Gamma_pos_of_pos (nuPost_pos n)
  have h4 := Real.Gamma_pos_of_pos h2
  have h5 := DS_pos D S
  have h6 := QS_nonneg hn D S
  have hF : 0 < 2 * b0 + QS D S := by linarith
  unfold mS
  rw [Real.log_mul (by positivity) (by positivity), Real.log_mul (by positivity) (by positivity),
    Real.log_rpow h5, Real.log_rpow hF]

/-- **(C.1), log form.** `log(γ(S⁺)/γ(S)) = -price + ς_n log((2b₀+Q_S)/(2b₀+Q_S-Δ_j))`. -/
theorem log_gamma_insert (D : Data n p) {S : Finset (Fin p)} {j : Fin p} (hj : j ∉ S)
    (hS' : insert j S ∈ Omega D) :
    Real.log (modelPrior D (insert j S) * mS D (insert j S) / (modelPrior D S * mS D S))
      = -priceIns D S j
        + nuPost n * Real.log ((2 * b0 + QS D S) / (2 * b0 + QS D S - deltaIns D S j)) := by
  have hn : 1 ≤ n := le_trans (by norm_num) (two_le_of_insert_mem hj hS')
  have hS : S ∈ Omega D := mem_Omega_of_subset (Finset.subset_insert j S) hS'
  have hp1 := modelPrior_pos_of_mem hS'
  have hp0 := modelPrior_pos_of_mem hS
  have hm1 := mS_pos hn D (insert j S)
  have hm0 := mS_pos hn D S
  have hb := b0_pos
  have hQ := QS_nonneg hn D S
  have hF1 := fit_den_pos hn D hj
  have hF0 : 0 < 2 * b0 + QS D S := by linarith
  have hR := detRatio_pos D S j
  have hpr : Real.log (modelPrior D (insert j S)) - Real.log (modelPrior D S)
      = -Real.log ((2 * (pret D : ℝ) - 1 - (S.card : ℝ)) / ((S.card : ℝ) + 1)) := by
    rw [← Real.log_div hp1.ne' hp0.ne', modelPrior_insert_div D hj hS', ← Real.log_inv, inv_div]
  have hfit : Real.log ((2 * b0 + QS D S) / (2 * b0 + QS D S - deltaIns D S j))
      = Real.log (2 * b0 + QS D S) - Real.log (2 * b0 + QS D S - deltaIns D S j) :=
    Real.log_div hF0.ne' hF1.ne'
  have hQ' : 2 * b0 + (QS D S - deltaIns D S j) = 2 * b0 + QS D S - deltaIns D S j := by ring
  rw [Real.log_div (mul_pos hp1 hm1).ne' (mul_pos hp0 hm0).ne', Real.log_mul hp1.ne' hm1.ne',
    Real.log_mul hp0.ne' hm0.ne', log_mS hn D (insert j S), log_mS hn D S, DS_insert D hj,
    QS_insert hn D hj, hQ', Real.log_mul (DS_pos D S).ne' hR.ne', hfit]
  unfold priceIns
  linear_combination hpr

/-- **(C.1), ratio form.**
`γ(S⁺)/γ(S) = (k+1)/(2p-1-k) · ((1+(n+1)c_j)/(1+a_j))^{-1/2} · ((2b₀+Q_S)/(2b₀+Q_S-Δ_j))^{ς_n}`. -/
theorem gamma_insert_div (D : Data n p) {S : Finset (Fin p)} {j : Fin p} (hj : j ∉ S)
    (hS' : insert j S ∈ Omega D) :
    modelPrior D (insert j S) * mS D (insert j S) / (modelPrior D S * mS D S)
      = ((S.card : ℝ) + 1) / (2 * (pret D : ℝ) - 1 - (S.card : ℝ))
        * ((1 + ((n : ℝ) + 1) * cIns D S j) / (1 + aIns D S j)) ^ (-(1 : ℝ) / 2)
        * ((2 * b0 + QS D S) / (2 * b0 + QS D S - deltaIns D S j)) ^ (nuPost n) := by
  have hn : 1 ≤ n := le_trans (by norm_num) (two_le_of_insert_mem hj hS')
  have hS : S ∈ Omega D := mem_Omega_of_subset (Finset.subset_insert j S) hS'
  have hL : 0 < modelPrior D (insert j S) * mS D (insert j S) / (modelPrior D S * mS D S) :=
    div_pos (gamma_pos hn hS') (gamma_pos hn hS)
  have hk := succ_card_le_pret hj hS'
  have hk' : ((S.card : ℝ) + 1) ≤ (pret D : ℝ) := by exact_mod_cast hk
  have hk0 : (0 : ℝ) ≤ S.card := Nat.cast_nonneg _
  have hden : (0 : ℝ) < 2 * (pret D : ℝ) - 1 - S.card := by linarith
  have hk1 : (0 : ℝ) < (S.card : ℝ) + 1 := by linarith
  have hb := b0_pos
  have hQ := QS_nonneg hn D S
  have hF1 := fit_den_pos hn D hj
  have hF0 : 0 < 2 * b0 + QS D S := by linarith
  have hF : 0 < (2 * b0 + QS D S) / (2 * b0 + QS D S - deltaIns D S j) := div_pos hF0 hF1
  have hR := detRatio_pos D S j
  have hA : 0 < ((S.card : ℝ) + 1) / (2 * (pret D : ℝ) - 1 - (S.card : ℝ)) := div_pos hk1 hden
  have hR' := Real.rpow_pos_of_pos hR (-(1 : ℝ) / 2)
  have hF' := Real.rpow_pos_of_pos hF (nuPost n)
  have hRHS := mul_pos (mul_pos hA hR') hF'
  refine Real.log_injOn_pos (Set.mem_Ioi.mpr hL) (Set.mem_Ioi.mpr hRHS) ?_
  have hinvr : Real.log (((S.card : ℝ) + 1) / (2 * (pret D : ℝ) - 1 - (S.card : ℝ)))
      = -Real.log ((2 * (pret D : ℝ) - 1 - (S.card : ℝ)) / ((S.card : ℝ) + 1)) := by
    rw [← Real.log_inv, inv_div]
  rw [log_gamma_insert D hj hS', Real.log_mul (mul_pos hA hR').ne' hF'.ne',
    Real.log_mul hA.ne' hR'.ne', Real.log_rpow hR, Real.log_rpow hF, hinvr]
  unfold priceIns
  ring

/-! ### (C.2) Price bound -/

/-- `c_j ≤ a_j` (`ε₀ ≤ 1`). -/
lemma cIns_le_aIns (D : Data n p) (S : Finset (Fin p)) (j : Fin p) : cIns D S j ≤ aIns D S j := by
  rw [cIns_eq_uVal, aIns_eq_uVal]
  have hn1 : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  obtain ⟨θ₀, hθ₀⟩ := uVal_exists (c := 1) one_pos (Aof D S) (xIns D j)
  have h1 := uVal_le hn1 (Aof D S) (xIns D j) θ₀
  have hθ : 0 ≤ θ₀ ⬝ᵥ θ₀ := dot_self_nonneg'' θ₀
  have hfrac : 1 / ((n : ℝ) + 1) ≤ 1 := by
    rw [div_le_one hn1]
    have : (0 : ℝ) ≤ n := by positivity
    linarith
  rw [hθ₀]
  nlinarith [mul_le_mul_of_nonneg_right hfrac hθ]

/-- `(1 + (n+1) c_j)/(1 + a_j) ≤ n + 1`. -/
lemma detRatio_le (D : Data n p) (S : Finset (Fin p)) (j : Fin p) :
    (1 + ((n : ℝ) + 1) * cIns D S j) / (1 + aIns D S j) ≤ (n : ℝ) + 1 := by
  have hn1 : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  have hca := cIns_le_aIns D S j
  have ha := aIns_nonneg D S j
  rw [div_le_iff₀ (by linarith)]
  have : (0 : ℝ) ≤ n := by positivity
  nlinarith [mul_le_mul_of_nonneg_left hca hn1.le]

/-- `price ≤ log(2p) + ½ log(n+1)`. -/
theorem priceIns_le (D : Data n p) {S : Finset (Fin p)} {j : Fin p} (hj : j ∉ S)
    (hS' : insert j S ∈ Omega D) :
    priceIns D S j ≤ Real.log (2 * (pret D : ℝ)) + 1 / 2 * Real.log ((n : ℝ) + 1) := by
  have hk := succ_card_le_pret hj hS'
  have hk' : ((S.card : ℝ) + 1) ≤ (pret D : ℝ) := by exact_mod_cast hk
  have hk0 : (0 : ℝ) ≤ S.card := Nat.cast_nonneg _
  have hden : (0 : ℝ) < 2 * (pret D : ℝ) - 1 - S.card := by linarith
  have hr : 0 < (2 * (pret D : ℝ) - 1 - S.card) / ((S.card : ℝ) + 1) := div_pos hden (by linarith)
  have hr2 : (2 * (pret D : ℝ) - 1 - S.card) / ((S.card : ℝ) + 1) ≤ 2 * (pret D : ℝ) := by
    rw [div_le_iff₀ (by linarith)]
    nlinarith [mul_nonneg (show (0 : ℝ) ≤ pret D by positivity) hk0]
  have h1 := Real.log_le_log hr hr2
  have h2 := Real.log_le_log (detRatio_pos D S j) (detRatio_le D S j)
  unfold priceIns
  linarith

/-- `log(2x) + ½ log(n+1) ≤ log(x √n) + 1` for `x > 0`, `n ≥ 2` (false at `n = 1`). -/
lemma log_two_mul_add_le {x : ℝ} (hx : 0 < x) {n : ℕ} (hn : 2 ≤ n) :
    Real.log (2 * x) + 1 / 2 * Real.log ((n : ℝ) + 1) ≤ Real.log (x * Real.sqrt n) + 1 := by
  have hn' : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have hnpos : (0 : ℝ) < n := by linarith
  have h1 : Real.log ((n : ℝ) + 1) - Real.log n ≤ 1 / n := by
    rw [← Real.log_div (x := (n : ℝ) + 1) (y := (n : ℝ)) (by positivity) hnpos.ne']
    have h := Real.log_le_sub_one_of_pos (show 0 < ((n : ℝ) + 1) / n by positivity)
    have e : ((n : ℝ) + 1) / n - 1 = 1 / n := by
      rw [div_sub_one hnpos.ne']; ring
    linarith
  have h2 : 1 / (n : ℝ) ≤ 1 / 2 := one_div_le_one_div_of_le (by norm_num) hn'
  have h3 := Real.log_two_lt_d9
  norm_num at h3
  rw [Real.log_mul (by norm_num : (2 : ℝ) ≠ 0) hx.ne', Real.log_mul hx.ne' (Real.sqrt_pos.2 hnpos).ne',
    Real.log_sqrt hnpos.le]
  linarith

/-- **(C.2).** `price ≤ ℓ_n + 1`, `ℓ_n = log(p √n)`, `p = pret D`. -/
theorem priceIns_le_ell (D : Data n p) {S : Finset (Fin p)} {j : Fin p} (hj : j ∉ S)
    (hS' : insert j S ∈ Omega D) :
    priceIns D S j ≤ Real.log ((pret D : ℝ) * Real.sqrt n) + 1 := by
  have hn2 := two_le_of_insert_mem hj hS'
  have hk := succ_card_le_pret hj hS'
  have hp : (0 : ℝ) < pret D := by exact_mod_cast (show 0 < pret D by omega)
  have h1 := priceIns_le D hj hS'
  have h2 := log_two_mul_add_le hp hn2
  linarith

/-! ### The form used in (C.3) -/

/-- Fit gain: `ς_n log((2b₀+Q_S)/(2b₀+Q_S-Δ_j)) ≥ (n/2) Δ_j/(2b₀+Q_S)`. -/
lemma fitGain_ge (hn : 1 ≤ n) (D : Data n p) {S : Finset (Fin p)} {j : Fin p} (hj : j ∉ S) :
    (n : ℝ) / 2 * (deltaIns D S j / (2 * b0 + QS D S))
      ≤ nuPost n * Real.log ((2 * b0 + QS D S) / (2 * b0 + QS D S - deltaIns D S j)) := by
  have hb := b0_pos
  have ha := a0_pos
  have hQ := QS_nonneg hn D S
  have hΔ := deltaIns_nonneg hn D S j
  have hF1 := fit_den_pos hn D hj
  have hF0 : 0 < 2 * b0 + QS D S := by linarith
  have hlog : deltaIns D S j / (2 * b0 + QS D S)
      ≤ Real.log ((2 * b0 + QS D S) / (2 * b0 + QS D S - deltaIns D S j)) := by
    have h := Real.log_le_sub_one_of_pos (div_pos hF1 hF0)
    rw [Real.log_div hF1.ne' hF0.ne'] at h
    rw [Real.log_div hF0.ne' hF1.ne']
    have e : (2 * b0 + QS D S - deltaIns D S j) / (2 * b0 + QS D S) - 1
        = -(deltaIns D S j / (2 * b0 + QS D S)) := by
      rw [sub_div, div_self hF0.ne']; ring
    linarith
  have hx : 0 ≤ deltaIns D S j / (2 * b0 + QS D S) := div_nonneg hΔ hF0.le
  have hν : (n : ℝ) / 2 ≤ nuPost n := by unfold nuPost; linarith
  calc (n : ℝ) / 2 * (deltaIns D S j / (2 * b0 + QS D S))
      ≤ (n : ℝ) / 2 * Real.log ((2 * b0 + QS D S) / (2 * b0 + QS D S - deltaIns D S j)) :=
        mul_le_mul_of_nonneg_left hlog (by positivity)
    _ ≤ nuPost n * Real.log ((2 * b0 + QS D S) / (2 * b0 + QS D S - deltaIns D S j)) :=
        mul_le_mul_of_nonneg_right hν (hx.trans hlog)

/-- `log(γ(S⁺)/γ(S)) ≥ -(log(p√n) + 1) + (n/2) Δ_j/(2b₀+Q_S)`. -/
theorem log_gamma_insert_ge (D : Data n p) {S : Finset (Fin p)} {j : Fin p} (hj : j ∉ S)
    (hS' : insert j S ∈ Omega D) :
    -(Real.log ((pret D : ℝ) * Real.sqrt n) + 1) + (n : ℝ) / 2 * (deltaIns D S j / (2 * b0 + QS D S))
      ≤ Real.log (modelPrior D (insert j S) * mS D (insert j S) / (modelPrior D S * mS D S)) := by
  have hn : 1 ≤ n := le_trans (by norm_num) (two_le_of_insert_mem hj hS')
  rw [log_gamma_insert D hj hS']
  have h1 := priceIns_le_ell D hj hS'
  have h2 := fitGain_ge hn D hj
  linarith

/-- Sign consequence: if `(n/2) Δ_j/(2b₀+Q_S) > log(p√n) + 1` then `γ(S ∪ {j}) > γ(S)`. -/
theorem gamma_lt_gamma_insert (D : Data n p) {S : Finset (Fin p)} {j : Fin p} (hj : j ∉ S)
    (hS' : insert j S ∈ Omega D)
    (h : Real.log ((pret D : ℝ) * Real.sqrt n) + 1 < (n : ℝ) / 2 * (deltaIns D S j / (2 * b0 + QS D S))) :
    modelPrior D S * mS D S < modelPrior D (insert j S) * mS D (insert j S) := by
  have hn : 1 ≤ n := le_trans (by norm_num) (two_le_of_insert_mem hj hS')
  have h0 := gamma_pos hn (mem_Omega_of_subset (Finset.subset_insert j S) hS')
  have h1 := gamma_pos hn hS'
  have hl := log_gamma_insert_ge D hj hS'
  by_contra hcon0
  have hcon := not_lt.mp hcon0
  have hle : modelPrior D (insert j S) * mS D (insert j S) / (modelPrior D S * mS D S) ≤ 1 :=
    (div_le_one h0).mpr hcon
  have := Real.log_nonpos (div_pos h1 h0).le hle
  linarith

end T5

end SmcBvs
