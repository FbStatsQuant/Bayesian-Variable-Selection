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
  sorry

/-- Sherman–Morrison, as a quadratic form: for symmetric invertible `M`,
`yᵀ (M + c x xᵀ)⁻¹ y = yᵀ M⁻¹ y - c (xᵀ M⁻¹ y)² / (1 + c xᵀ M⁻¹ x)`. -/
lemma quad_inv_add_rankOne {M : Matrix ι ι ℝ} (hMs : Mᵀ = M) (hM : IsUnit M.det) (c : ℝ)
    (x y : ι → ℝ) (hM' : IsUnit (M + c • vecMulVec x x).det)
    (h1 : 1 + c * (x ⬝ᵥ M⁻¹ *ᵥ x) ≠ 0) :
    y ⬝ᵥ (M + c • vecMulVec x x)⁻¹ *ᵥ y
      = y ⬝ᵥ M⁻¹ *ᵥ y - c * (x ⬝ᵥ M⁻¹ *ᵥ y) ^ 2 / (1 + c * (x ⬝ᵥ M⁻¹ *ᵥ x)) := by
  sorry

/-- `Q(Y) = (YᵀY + n Yᵀ((n+1) A Aᵀ + I)⁻¹ Y)/(n+1)`. -/
lemma Qscore_eq_inv (n : ℕ) (A : Matrix ι κ ℝ) (Y : ι → ℝ) :
    Qscore n A Y
      = (Y ⬝ᵥ Y + (n : ℝ) * (Y ⬝ᵥ (((n : ℝ) + 1) • (A * Aᵀ) + 1)⁻¹ *ᵥ Y)) / ((n : ℝ) + 1) := by
  sorry

/-- The rank-one step of `Yᵀ((n+1)W + I)⁻¹Y` when `W = BBᵀ` becomes `W + xxᵀ`. -/
lemma quadInv_step (n : ℕ) (B : Matrix ι κ ℝ) (x y : ι → ℝ)
    (hW' : (B * Bᵀ + vecMulVec x x).PosSemidef) :
    y ⬝ᵥ (((n : ℝ) + 1) • (B * Bᵀ + vecMulVec x x) + 1)⁻¹ *ᵥ y
      = y ⬝ᵥ (((n : ℝ) + 1) • (B * Bᵀ) + 1)⁻¹ *ᵥ y
        - ((n : ℝ) + 1) * (x ⬝ᵥ (((n : ℝ) + 1) • (B * Bᵀ) + 1)⁻¹ *ᵥ y) ^ 2
          / (1 + ((n : ℝ) + 1) * uVal ((n : ℝ) + 1) (B * Bᵀ) x) := by
  sorry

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
  sorry

lemma cIns_eq_uVal (D : Data n p) (S : Finset (Fin p)) (j : Fin p) :
    cIns D S j = uVal ((n : ℝ) + 1) (Aof D S * (Aof D S)ᵀ) (xIns D j) := by
  sorry

lemma aIns_eq_uVal (D : Data n p) (S : Finset (Fin p)) (j : Fin p) :
    aIns D S j = uVal 1 (Aof D S * (Aof D S)ᵀ) (xIns D j) := by
  sorry

lemma gram_insert (D : Data n p) {S : Finset (Fin p)} {j : Fin p} (hj : j ∉ S) :
    Aof D (insert j S) * (Aof D (insert j S))ᵀ
      = Aof D S * (Aof D S)ᵀ + vecMulVec (xIns D j) (xIns D j) := by
  sorry

/-! ### Model-space facts -/

lemma card_le_of_mem_Omega {D : Data n p} {S : Finset (Fin p)} (hS : S ∈ Omega D) :
    S.card ≤ pret D ∧ S.card ≤ capK n (pret D) := by
  sorry

lemma mem_Omega_of_subset {D : Data n p} {S T : Finset (Fin p)} (hST : S ⊆ T) (hT : T ∈ Omega D) :
    S ∈ Omega D := by
  sorry

lemma succ_card_le_pret {D : Data n p} {S : Finset (Fin p)} {j : Fin p} (hj : j ∉ S)
    (hS' : insert j S ∈ Omega D) : S.card + 1 ≤ pret D := by
  sorry

/-- `S ∪ {j} ∈ Ω` forces `n ≥ 2` (`K ≤ ⌊n/2⌋`). -/
lemma two_le_of_insert_mem {D : Data n p} {S : Finset (Fin p)} {j : Fin p} (hj : j ∉ S)
    (hS' : insert j S ∈ Omega D) : 2 ≤ n := by
  sorry

lemma modelPrior_pos_of_mem {D : Data n p} {S : Finset (Fin p)} (hS : S ∈ Omega D) :
    0 < modelPrior D S := by
  sorry

/-- `γ(S) > 0` on `Ω`. -/
lemma gamma_pos (hn : 1 ≤ n) {D : Data n p} {S : Finset (Fin p)} (hS : S ∈ Omega D) :
    0 < modelPrior D S * mS D S := by
  sorry

/-! ### Positivity facts -/

lemma cIns_nonneg (D : Data n p) (S : Finset (Fin p)) (j : Fin p) : 0 ≤ cIns D S j := by
  sorry

lemma aIns_nonneg (D : Data n p) (S : Finset (Fin p)) (j : Fin p) : 0 ≤ aIns D S j := by
  sorry

lemma deltaIns_den_pos (hn : 1 ≤ n) (D : Data n p) (S : Finset (Fin p)) (j : Fin p) :
    0 < (1 + 1 / (n : ℝ)) * cIns D S j + 1 / (n : ℝ) := by
  sorry

lemma deltaIns_nonneg (hn : 1 ≤ n) (D : Data n p) (S : Finset (Fin p)) (j : Fin p) :
    0 ≤ deltaIns D S j := by
  sorry

lemma detRatio_pos (D : Data n p) (S : Finset (Fin p)) (j : Fin p) :
    0 < (1 + ((n : ℝ) + 1) * cIns D S j) / (1 + aIns D S j) := by
  sorry

/-- `Δ_j = n (x_jᵀ B_S y)² / (1 + (n+1) c_j)`. -/
lemma deltaIns_eq (hn : 1 ≤ n) (D : Data n p) (S : Finset (Fin p)) (j : Fin p) :
    deltaIns D S j = (n : ℝ) * zIns D S j ^ 2 / (1 + ((n : ℝ) + 1) * cIns D S j) := by
  sorry

/-! ### (C.1) The three ratios -/

/-- Prior ratio: `ϖ(S⁺)/ϖ(S) = (k+1)/(2p-1-k)`. -/
theorem modelPrior_insert_div (D : Data n p) {S : Finset (Fin p)} {j : Fin p} (hj : j ∉ S)
    (hS' : insert j S ∈ Omega D) :
    modelPrior D (insert j S) / modelPrior D S
      = ((S.card : ℝ) + 1) / (2 * (pret D : ℝ) - 1 - (S.card : ℝ)) := by
  sorry

/-- Determinant ratio: `D_{S⁺} = D_S (1 + (n+1) c_j)/(1 + a_j)`. -/
theorem DS_insert (D : Data n p) {S : Finset (Fin p)} {j : Fin p} (hj : j ∉ S) :
    DS D (insert j S) = DS D S * ((1 + ((n : ℝ) + 1) * cIns D S j) / (1 + aIns D S j)) := by
  sorry

/-- Fit: `Q_{S⁺} = Q_S - Δ_j`. -/
theorem QS_insert (hn : 1 ≤ n) (D : Data n p) {S : Finset (Fin p)} {j : Fin p} (hj : j ∉ S) :
    QS D (insert j S) = QS D S - deltaIns D S j := by
  sorry

/-- `0 ≤ Δ_j < 2b₀ + Q_S`. -/
lemma deltaIns_lt (hn : 1 ≤ n) (D : Data n p) {S : Finset (Fin p)} {j : Fin p} (hj : j ∉ S) :
    deltaIns D S j < 2 * b0 + QS D S := by
  sorry

lemma fit_den_pos (hn : 1 ≤ n) (D : Data n p) {S : Finset (Fin p)} {j : Fin p} (hj : j ∉ S) :
    0 < 2 * b0 + QS D S - deltaIns D S j := by
  sorry

/-- `log m(S) = log C_n - ½ log D_S - ς_n log(2b₀ + Q_S)`. -/
lemma log_mS (hn : 1 ≤ n) (D : Data n p) (S : Finset (Fin p)) :
    Real.log (mS D S)
      = Real.log ((2 * b0) ^ a0 * Real.Gamma (nuPost n) / (Real.pi ^ ((n : ℝ) / 2) * Real.Gamma a0))
        + (-(1 : ℝ) / 2) * Real.log (DS D S) + (-(nuPost n)) * Real.log (2 * b0 + QS D S) := by
  sorry

/-- **(C.1), log form.** `log(γ(S⁺)/γ(S)) = -price + ς_n log((2b₀+Q_S)/(2b₀+Q_S-Δ_j))`. -/
theorem log_gamma_insert (D : Data n p) {S : Finset (Fin p)} {j : Fin p} (hj : j ∉ S)
    (hS' : insert j S ∈ Omega D) :
    Real.log (modelPrior D (insert j S) * mS D (insert j S) / (modelPrior D S * mS D S))
      = -priceIns D S j
        + nuPost n * Real.log ((2 * b0 + QS D S) / (2 * b0 + QS D S - deltaIns D S j)) := by
  sorry

/-- **(C.1), ratio form.**
`γ(S⁺)/γ(S) = (k+1)/(2p-1-k) · ((1+(n+1)c_j)/(1+a_j))^{-1/2} · ((2b₀+Q_S)/(2b₀+Q_S-Δ_j))^{ς_n}`. -/
theorem gamma_insert_div (D : Data n p) {S : Finset (Fin p)} {j : Fin p} (hj : j ∉ S)
    (hS' : insert j S ∈ Omega D) :
    modelPrior D (insert j S) * mS D (insert j S) / (modelPrior D S * mS D S)
      = ((S.card : ℝ) + 1) / (2 * (pret D : ℝ) - 1 - (S.card : ℝ))
        * ((1 + ((n : ℝ) + 1) * cIns D S j) / (1 + aIns D S j)) ^ (-(1 : ℝ) / 2)
        * ((2 * b0 + QS D S) / (2 * b0 + QS D S - deltaIns D S j)) ^ (nuPost n) := by
  sorry

/-! ### (C.2) Price bound -/

/-- `c_j ≤ a_j` (`ε₀ ≤ 1`). -/
lemma cIns_le_aIns (D : Data n p) (S : Finset (Fin p)) (j : Fin p) : cIns D S j ≤ aIns D S j := by
  sorry

/-- `(1 + (n+1) c_j)/(1 + a_j) ≤ n + 1`. -/
lemma detRatio_le (D : Data n p) (S : Finset (Fin p)) (j : Fin p) :
    (1 + ((n : ℝ) + 1) * cIns D S j) / (1 + aIns D S j) ≤ (n : ℝ) + 1 := by
  sorry

/-- `price ≤ log(2p) + ½ log(n+1)`. -/
theorem priceIns_le (D : Data n p) {S : Finset (Fin p)} {j : Fin p} (hj : j ∉ S)
    (hS' : insert j S ∈ Omega D) :
    priceIns D S j ≤ Real.log (2 * (pret D : ℝ)) + 1 / 2 * Real.log ((n : ℝ) + 1) := by
  sorry

/-- `log(2x) + ½ log(n+1) ≤ log(x √n) + 1` for `x > 0`, `n ≥ 2` (false at `n = 1`). -/
lemma log_two_mul_add_le {x : ℝ} (hx : 0 < x) {n : ℕ} (hn : 2 ≤ n) :
    Real.log (2 * x) + 1 / 2 * Real.log ((n : ℝ) + 1) ≤ Real.log (x * Real.sqrt n) + 1 := by
  sorry

/-- **(C.2).** `price ≤ ℓ_n + 1`, `ℓ_n = log(p √n)`, `p = pret D`. -/
theorem priceIns_le_ell (D : Data n p) {S : Finset (Fin p)} {j : Fin p} (hj : j ∉ S)
    (hS' : insert j S ∈ Omega D) :
    priceIns D S j ≤ Real.log ((pret D : ℝ) * Real.sqrt n) + 1 := by
  sorry

/-! ### The form used in (C.3) -/

/-- Fit gain: `ς_n log((2b₀+Q_S)/(2b₀+Q_S-Δ_j)) ≥ (n/2) Δ_j/(2b₀+Q_S)`. -/
lemma fitGain_ge (hn : 1 ≤ n) (D : Data n p) {S : Finset (Fin p)} {j : Fin p} (hj : j ∉ S) :
    (n : ℝ) / 2 * (deltaIns D S j / (2 * b0 + QS D S))
      ≤ nuPost n * Real.log ((2 * b0 + QS D S) / (2 * b0 + QS D S - deltaIns D S j)) := by
  sorry

/-- `log(γ(S⁺)/γ(S)) ≥ -(log(p√n) + 1) + (n/2) Δ_j/(2b₀+Q_S)`. -/
theorem log_gamma_insert_ge (D : Data n p) {S : Finset (Fin p)} {j : Fin p} (hj : j ∉ S)
    (hS' : insert j S ∈ Omega D) :
    -(Real.log ((pret D : ℝ) * Real.sqrt n) + 1) + (n : ℝ) / 2 * (deltaIns D S j / (2 * b0 + QS D S))
      ≤ Real.log (modelPrior D (insert j S) * mS D (insert j S) / (modelPrior D S * mS D S)) := by
  sorry

/-- Sign consequence: if `(n/2) Δ_j/(2b₀+Q_S) > log(p√n) + 1` then `γ(S ∪ {j}) > γ(S)`. -/
theorem gamma_lt_gamma_insert (D : Data n p) {S : Finset (Fin p)} {j : Fin p} (hj : j ∉ S)
    (hS' : insert j S ∈ Omega D)
    (h : Real.log ((pret D : ℝ) * Real.sqrt n) + 1 < (n : ℝ) / 2 * (deltaIns D S j / (2 * b0 + QS D S))) :
    modelPrior D S * mS D S < modelPrior D (insert j S) * mS D (insert j S) := by
  sorry

end T5

end SmcBvs
