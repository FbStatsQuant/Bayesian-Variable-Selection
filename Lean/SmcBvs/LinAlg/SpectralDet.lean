import SmcBvs.LinAlg.SpectralCore

/-!
# `lem:spec`(e): the determinant factor `D`

`D = det H / det (G + I)` for `G = AᵀA`, `H = (n+1)G + I`.

Route (differs from the paper's Cauchy interlacing): `D` depends on `A` only through `W = AAᵀ`
(Weinstein–Aronszajn: `det(c AᵀA + I) = det(c AAᵀ + I)`), and adjoining one column `a` replaces
`W` by `W + aaᵀ`.  The matrix determinant lemma gives
`D' / D = (1 + (n+1) u₁) / (1 + u₀)`, `u_c = aᵀ (c W + I)⁻¹ a`, and `u_c` has the ridge
representation `min_θ ‖a - Bθ‖² + ‖θ‖²/c`.  This yields, one column at a time,
`D' ≤ (n+1) D` and (if the Gram matrix of the enlarged set has `λ_min ≥ g`) `D' ≥ f(g) D`,
`f(g) = ((n+1)g+1)/(g+1)`.  Induction over the added columns gives the statements for `S ⊆ T`.
The eigenvalue product formula `D = ∏ f(λ_i(G))` is proved separately from the characteristic
polynomial.
-/

set_option linter.unusedSectionVars false

noncomputable section
open Matrix

namespace SmcBvs

section WLevel

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ] [DecidableEq ι]

/-- `D` as a function of `W = AAᵀ`. -/
def DW (n : ℕ) (W : Matrix ι ι ℝ) : ℝ :=
  (((n : ℝ) + 1) • W + 1).det / ((1 : ℝ) • W + 1).det

lemma det_Hmat_eq (n : ℕ) (B : Matrix ι κ ℝ) :
    (Hmat n B).det = (((n : ℝ) + 1) • (B * Bᵀ) + 1).det := by
  unfold Hmat
  have : ((n : ℝ) + 1) • (Bᵀ * B) = (((n : ℝ) + 1) • Bᵀ) * B := by rw [Matrix.smul_mul]
  rw [this, Matrix.det_mul_add_one_comm, Matrix.mul_smul]

lemma det_G1_eq (B : Matrix ι κ ℝ) : (Bᵀ * B + 1).det = ((1 : ℝ) • (B * Bᵀ) + 1).det := by
  rw [Matrix.det_mul_add_one_comm, one_smul]

lemma Dfac_eq_DW (n : ℕ) (B : Matrix ι κ ℝ) : Dfac n B = DW n (B * Bᵀ) := by
  unfold Dfac DW
  rw [det_Hmat_eq, det_G1_eq]

/-- Matrix determinant lemma for `M + u aᵀ`. -/
lemma det_add_vecMulVec {M : Matrix ι ι ℝ} (hM : IsUnit M.det) (u a : ι → ℝ) :
    (M + vecMulVec u a).det = M.det * (1 + a ⬝ᵥ (M⁻¹ *ᵥ u)) := by
  rw [vecMulVec_eq Unit, Matrix.det_add_replicateCol_mul_replicateRow hM]
  congr 1
  rw [Matrix.det_unique (n := Unit)]
  simp only [Matrix.add_apply, Matrix.one_apply_eq, Matrix.mul_apply, Matrix.replicateRow_apply,
    Matrix.replicateCol_apply, dotProduct,
    Matrix.mulVec, Finset.mul_sum]
  congr 1
  simp only [Finset.sum_mul]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring

lemma isUnit_det_of_posDef {M : Matrix ι ι ℝ} (h : M.PosDef) : IsUnit M.det :=
  (Matrix.isUnit_iff_isUnit_det _).mp h.isUnit

lemma posDef_smul_add_one {W : Matrix ι ι ℝ} (hW : W.PosSemidef) {c : ℝ} (hc : 0 ≤ c) :
    (c • W + 1).PosDef :=
  Matrix.PosDef.posSemidef_add (hW.smul hc) Matrix.PosDef.one

/-- `u_c = aᵀ (c W + I)⁻¹ a`. -/
def uVal (c : ℝ) (W : Matrix ι ι ℝ) (a : ι → ℝ) : ℝ := a ⬝ᵥ (c • W + 1)⁻¹ *ᵥ a

lemma DW_pos {W : Matrix ι ι ℝ} (hW : W.PosSemidef) (n : ℕ) : 0 < DW n W := by
  unfold DW
  exact div_pos (posDef_smul_add_one hW (by positivity)).det_pos
    (posDef_smul_add_one hW zero_le_one).det_pos

/-- Adjoining a column: `D' = D (1 + (n+1) u₁)/(1 + u₀)`. -/
lemma DW_step (n : ℕ) {W : Matrix ι ι ℝ} (hW : W.PosSemidef) (a : ι → ℝ) :
    DW n (W + vecMulVec a a)
      = DW n W * ((1 + ((n : ℝ) + 1) * uVal ((n : ℝ) + 1) W a) / (1 + uVal 1 W a)) := by
  have h1 := isUnit_det_of_posDef (posDef_smul_add_one hW (c := (n : ℝ) + 1) (by positivity))
  have h0 := isUnit_det_of_posDef (posDef_smul_add_one hW (c := 1) zero_le_one)
  unfold DW
  have e1 : ((n : ℝ) + 1) • (W + vecMulVec a a) + 1
      = (((n : ℝ) + 1) • W + 1) + vecMulVec (((n : ℝ) + 1) • a) a := by
    rw [smul_add, smul_vecMulVec]; abel
  have e0 : (1 : ℝ) • (W + vecMulVec a a) + 1 = ((1 : ℝ) • W + 1) + vecMulVec ((1 : ℝ) • a) a := by
    rw [smul_add, smul_vecMulVec]; abel
  rw [e1, e0, det_add_vecMulVec h1, det_add_vecMulVec h0, mulVec_smul, dotProduct_smul,
    mulVec_smul, dotProduct_smul, smul_eq_mul, smul_eq_mul]
  unfold uVal
  rw [div_mul_div_comm]
  congr 1; ring

end WLevel

section Variational

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ] [DecidableEq ι]

lemma posDef_ridge_scalar {c : ℝ} (hc : 0 < c) (B : Matrix ι κ ℝ) :
    (Bᵀ * B + (1 / c) • (1 : Matrix κ κ ℝ)).PosDef :=
  posDef_ridge_of_posDef (Matrix.PosDef.one.smul (by positivity))

lemma inv_eq_one_sub_smoother {c : ℝ} (hc : 0 < c) (B : Matrix ι κ ℝ) :
    (c • (B * Bᵀ) + 1)⁻¹ = 1 - ridgeSmoother B ((1 / c) • 1) := by
  have hK := posDef_ridge_scalar hc B
  set K := Bᵀ * B + (1 / c) • (1 : Matrix κ κ ℝ) with hKdef
  have hcK : c • K = c • (Bᵀ * B) + 1 := by
    rw [hKdef, smul_add, smul_smul, mul_one_div_cancel hc.ne', one_smul]
  have hKK : K * K⁻¹ = 1 := ridgeK_mul_inv hK
  have h1 : B * (c • K) * K⁻¹ * Bᵀ = c • (B * Bᵀ) := by
    rw [Matrix.mul_smul, Matrix.smul_mul, Matrix.smul_mul, Matrix.mul_assoc B K, hKK,
      Matrix.mul_one]
  have key : (c • (B * Bᵀ)) * (B * K⁻¹ * Bᵀ) + B * K⁻¹ * Bᵀ = c • (B * Bᵀ) := by
    refine Eq.trans ?_ h1
    rw [hcK]
    simp only [Matrix.mul_add, Matrix.add_mul, Matrix.mul_one, Matrix.mul_smul, Matrix.smul_mul,
      Matrix.mul_assoc]
  apply Matrix.inv_eq_right_inv
  unfold ridgeSmoother
  rw [← hKdef]
  rw [Matrix.mul_sub, Matrix.mul_one, Matrix.add_mul, Matrix.one_mul]
  have : (c • (B * Bᵀ)) * (B * K⁻¹ * Bᵀ) = c • (B * Bᵀ) - B * K⁻¹ * Bᵀ := by
    rw [eq_sub_iff_add_eq]; exact key
  rw [this]
  abel

lemma ridgeObj_scalar (B : Matrix ι κ ℝ) {c : ℝ} (a : ι → ℝ) (θ : κ → ℝ) :
    ridgeObj B ((1 / c) • (1 : Matrix κ κ ℝ)) a θ
      = (a - B *ᵥ θ) ⬝ᵥ (a - B *ᵥ θ) + (1 / c) * (θ ⬝ᵥ θ) := by
  unfold ridgeObj
  rw [smul_mulVec, one_mulVec, dotProduct_smul, smul_eq_mul]

lemma uVal_eq_ridge {c : ℝ} (hc : 0 < c) (B : Matrix ι κ ℝ) (a : ι → ℝ) :
    uVal c (B * Bᵀ) a = a ⬝ᵥ (1 - ridgeSmoother B ((1 / c) • 1)) *ᵥ a := by
  unfold uVal; rw [inv_eq_one_sub_smoother hc]

/-- `u_c` is a minimum: `u_c ≤ ‖a - Bθ‖² + ‖θ‖²/c`. -/
lemma uVal_le {c : ℝ} (hc : 0 < c) (B : Matrix ι κ ℝ) (a : ι → ℝ) (θ : κ → ℝ) :
    uVal c (B * Bᵀ) a ≤ (a - B *ᵥ θ) ⬝ᵥ (a - B *ᵥ θ) + (1 / c) * (θ ⬝ᵥ θ) := by
  rw [uVal_eq_ridge hc, ← ridgeObj_scalar (c := c)]
  exact ridgeObj_ge (posDef_ridge_scalar hc B) a θ

/-- … attained. -/
lemma uVal_exists {c : ℝ} (hc : 0 < c) (B : Matrix ι κ ℝ) (a : ι → ℝ) :
    ∃ θ : κ → ℝ, uVal c (B * Bᵀ) a = (a - B *ᵥ θ) ⬝ᵥ (a - B *ᵥ θ) + (1 / c) * (θ ⬝ᵥ θ) :=
  ⟨ridgeMin B ((1 / c) • 1) a, by
    rw [uVal_eq_ridge hc, ← ridgeObj_scalar (c := c), ridgeObj_min (posDef_ridge_scalar hc B)]⟩

lemma uVal_nonneg {c : ℝ} (hc : 0 < c) (B : Matrix ι κ ℝ) (a : ι → ℝ) :
    0 ≤ uVal c (B * Bᵀ) a := by
  obtain ⟨θ, hθ⟩ := uVal_exists hc B a
  rw [hθ]
  have := dot_self_nonneg'' (a - B *ᵥ θ)
  have := dot_self_nonneg'' θ
  have : 0 ≤ 1 / c := by positivity
  positivity

end Variational

section StepBounds

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ] [DecidableEq ι]

lemma posSemidef_gram' (B : Matrix ι κ ℝ) : (B * Bᵀ).PosSemidef := by
  have h := Matrix.posSemidef_self_mul_conjTranspose B
  rwa [Matrix.conjTranspose_eq_transpose_of_trivial] at h

/-- Adjoining one column multiplies `D` by at most `n+1`. -/
lemma DW_step_le (n : ℕ) (B : Matrix ι κ ℝ) (a : ι → ℝ) :
    DW n (B * Bᵀ + vecMulVec a a) ≤ ((n : ℝ) + 1) * DW n (B * Bᵀ) := by
  have hW := posSemidef_gram' B
  rw [DW_step n hW a]
  have hD := DW_pos hW n
  have hu0 := uVal_nonneg (c := 1) one_pos B a
  have hn1 : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  obtain ⟨θ₀, hθ₀⟩ := uVal_exists (c := 1) one_pos B a
  have h1 := uVal_le (c := (n : ℝ) + 1) hn1 B a θ₀
  have hθ : 0 ≤ θ₀ ⬝ᵥ θ₀ := dot_self_nonneg'' θ₀
  have hfrac : 1 / ((n : ℝ) + 1) ≤ 1 := by
    rw [div_le_one hn1]; have : (0 : ℝ) ≤ n := by positivity
    linarith
  have hu : uVal ((n : ℝ) + 1) (B * Bᵀ) a ≤ uVal 1 (B * Bᵀ) a := by
    rw [hθ₀]
    nlinarith [mul_le_mul_of_nonneg_right hfrac hθ]
  have hr : (1 + ((n : ℝ) + 1) * uVal ((n : ℝ) + 1) (B * Bᵀ) a) / (1 + uVal 1 (B * Bᵀ) a)
      ≤ (n : ℝ) + 1 := by
    rw [div_le_iff₀ (by linarith)]
    have : (0 : ℝ) ≤ n := by positivity
    nlinarith [mul_le_mul_of_nonneg_left hu hn1.le]
  calc DW n (B * Bᵀ) * _ ≤ DW n (B * Bᵀ) * ((n : ℝ) + 1) := mul_le_mul_of_nonneg_left hr hD.le
    _ = _ := by ring

/-- Adjoining one column multiplies `D` by at least `f(g)` if the Schur gap is `≥ g`. -/
lemma DW_step_ge (n : ℕ) (B : Matrix ι κ ℝ) (a : ι → ℝ) {g : ℝ} (hg : 0 ≤ g)
    (hgap : ∀ θ : κ → ℝ, g * (1 + θ ⬝ᵥ θ) ≤ (a - B *ᵥ θ) ⬝ᵥ (a - B *ᵥ θ)) :
    (((n : ℝ) + 1) * g + 1) / (g + 1) * DW n (B * Bᵀ) ≤ DW n (B * Bᵀ + vecMulVec a a) := by
  have hW := posSemidef_gram' B
  rw [DW_step n hW a]
  have hD := DW_pos hW n
  have hu0 := uVal_nonneg (c := 1) one_pos B a
  have hn1 : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  obtain ⟨θ₁, hθ₁⟩ := uVal_exists (c := (n : ℝ) + 1) hn1 B a
  have h0 := uVal_le (c := 1) one_pos B a θ₁
  set r := (a - B *ᵥ θ₁) ⬝ᵥ (a - B *ᵥ θ₁) with hr
  set u := θ₁ ⬝ᵥ θ₁ with hu
  have hgap1 := hgap θ₁
  have hfg : 0 ≤ (((n : ℝ) + 1) * g + 1) / (g + 1) := by positivity
  have hmul : ((n : ℝ) + 1) * uVal ((n : ℝ) + 1) (B * Bᵀ) a = ((n : ℝ) + 1) * r + u := by
    rw [hθ₁]; field_simp
  have hratio : (((n : ℝ) + 1) * g + 1) / (g + 1)
      ≤ (1 + ((n : ℝ) + 1) * uVal ((n : ℝ) + 1) (B * Bᵀ) a) / (1 + uVal 1 (B * Bᵀ) a) := by
    rw [le_div_iff₀ (by linarith), hmul]
    have h2 : (((n : ℝ) + 1) * g + 1) / (g + 1) * (1 + uVal 1 (B * Bᵀ) a)
        ≤ (((n : ℝ) + 1) * g + 1) / (g + 1) * (1 + (r + 1 / 1 * u)) :=
      mul_le_mul_of_nonneg_left (by linarith) hfg
    refine h2.trans ?_
    rw [div_mul_eq_mul_div, div_le_iff₀ (by linarith)]
    have hn0 : (0 : ℝ) ≤ n := by positivity
    have hu0' : 0 ≤ u := dot_self_nonneg'' θ₁
    nlinarith [mul_nonneg hn0 (sub_nonneg.mpr hgap1)]
  calc (((n : ℝ) + 1) * g + 1) / (g + 1) * DW n (B * Bᵀ)
      = DW n (B * Bᵀ) * ((((n : ℝ) + 1) * g + 1) / (g + 1)) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left hratio hD.le

end StepBounds

section FinsetLevel

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ] [DecidableEq ι]

/-- Column `j` of `A` as a vector. -/
def colVecM (A : Matrix ι κ ℝ) (j : κ) : ι → ℝ := fun i => A i j

lemma gram_colSub (A : Matrix ι κ ℝ) (S : Finset κ) :
    colSub A S * (colSub A S)ᵀ = ∑ j ∈ S, vecMulVec (colVecM A j) (colVecM A j) := by
  ext i i'
  simp only [Matrix.mul_apply, colSub, Matrix.submatrix_apply, Matrix.transpose_apply,
    Matrix.sum_apply, Matrix.vecMulVec_apply, colVecM, id]
  exact Finset.sum_coe_sort S (fun j => A i j * A i' j)

lemma gram_colSub_insert (A : Matrix ι κ ℝ) {S : Finset κ} {x : κ} (hx : x ∉ S) :
    colSub A (insert x S) * (colSub A (insert x S))ᵀ
      = colSub A S * (colSub A S)ᵀ + vecMulVec (colVecM A x) (colVecM A x) := by
  rw [gram_colSub, gram_colSub, Finset.sum_insert hx, add_comm]

/-- Support condition: the Rayleigh bound `g ‖w‖² ≤ ‖A w‖²` for all `w` supported in `T`. -/
def GapSupp (A : Matrix ι κ ℝ) (T : Finset κ) (g : ℝ) : Prop :=
  ∀ w : κ → ℝ, (∀ j, j ∉ T → w j = 0) → g * (w ⬝ᵥ w) ≤ (A *ᵥ w) ⬝ᵥ (A *ᵥ w)

lemma gapSupp_zero (A : Matrix ι κ ℝ) (T : Finset κ) : GapSupp A T 0 := by
  intro w _
  rw [zero_mul]; exact dot_self_nonneg'' _

lemma gap_step (A : Matrix ι κ ℝ) {S T : Finset κ} {x : κ} {g : ℝ} (hx : x ∉ S)
    (hT : insert x S ⊆ T) (hg : GapSupp A T g) (θ : S → ℝ) :
    g * (1 + θ ⬝ᵥ θ) ≤ (colVecM A x - colSub A S *ᵥ θ) ⬝ᵥ (colVecM A x - colSub A S *ᵥ θ) := by
  have hinj : Function.Injective (Subtype.val : S → κ) := Subtype.val_injective
  set p : κ → ℝ := padVec (Subtype.val : S → κ) θ with hp
  have hpx : p x = 0 := padVec_apply_of_notMem θ (by
    rintro ⟨j, hj⟩; exact hx (hj ▸ j.2))
  have hsupp : ∀ j, j ∉ T → (Pi.single x (1 : ℝ) - p : κ → ℝ) j = 0 := by
    intro j hj
    have hjx : j ≠ x := fun h => hj (hT (h ▸ Finset.mem_insert_self _ _))
    have hjS : j ∉ S := fun h => hj (hT (Finset.mem_insert_of_mem h))
    have hpj : p j = 0 := padVec_apply_of_notMem θ (by
      rintro ⟨i, hi⟩
      exact hjS (by rw [← hi]; exact i.2))
    rw [Pi.sub_apply, Pi.single_eq_of_ne hjx, hpj]
    simp
  have h := hg _ hsupp
  have e1 : A *ᵥ (Pi.single x (1 : ℝ) - p) = colVecM A x - colSub A S *ᵥ θ := by
    rw [Matrix.mulVec_sub, Matrix.mulVec_single_one, hp, pad_mulVec hinj]
    rfl
  have e2 : (Pi.single x (1 : ℝ) - p) ⬝ᵥ (Pi.single x (1 : ℝ) - p) = 1 + θ ⬝ᵥ θ := by
    have hpp : p ⬝ᵥ p = θ ⬝ᵥ θ := pad_dot hinj θ
    simp only [dotProduct_sub, sub_dotProduct, single_dotProduct, dotProduct_single, hpx,
      hpp, mul_one, mul_zero, Pi.sub_apply, Pi.single_eq_same]
    ring
  rw [e1, e2] at h
  exact h

lemma Dset_insert_le (n : ℕ) (A : Matrix ι κ ℝ) {S : Finset κ} {x : κ} (hx : x ∉ S) :
    Dfac n (colSub A (insert x S)) ≤ ((n : ℝ) + 1) * Dfac n (colSub A S) := by
  rw [Dfac_eq_DW, Dfac_eq_DW, gram_colSub_insert A hx]
  exact DW_step_le n _ _

lemma Dset_insert_ge (n : ℕ) (A : Matrix ι κ ℝ) {S T : Finset κ} {x : κ} {g : ℝ} (hg0 : 0 ≤ g)
    (hx : x ∉ S) (hT : insert x S ⊆ T) (hg : GapSupp A T g) :
    (((n : ℝ) + 1) * g + 1) / (g + 1) * Dfac n (colSub A S) ≤ Dfac n (colSub A (insert x S)) := by
  rw [Dfac_eq_DW, Dfac_eq_DW, gram_colSub_insert A hx]
  exact DW_step_ge n _ _ hg0 (gap_step A hx hT hg)

lemma Dfac_empty (n : ℕ) (A : Matrix ι κ ℝ) : Dfac n (colSub A ∅) = 1 := by
  unfold Dfac Hmat
  have : IsEmpty (({} : Finset κ) : Set κ) := by simp
  simp [Matrix.det_isEmpty]

/-- Upper bound for adding columns: `D_T ≤ (n+1)^{|T|-|S|} D_S`. -/
lemma Dfac_le_of_subset (n : ℕ) (A : Matrix ι κ ℝ) {S T : Finset κ} (hST : S ⊆ T) :
    Dfac n (colSub A T) ≤ ((n : ℝ) + 1) ^ (T.card - S.card) * Dfac n (colSub A S) := by
  have key : ∀ U : Finset κ, Disjoint U S →
      Dfac n (colSub A (S ∪ U)) ≤ ((n : ℝ) + 1) ^ U.card * Dfac n (colSub A S) := by
    intro U
    induction U using Finset.induction_on with
    | empty =>
      intro _
      have e0 : S ∪ ∅ = S := by ext; simp
      rw [e0]; simp
    | insert x U hxU ih =>
      intro hd
      have hxS : x ∉ S := fun h => (Finset.disjoint_left.mp hd (Finset.mem_insert_self _ _)) h
      have hdU : Disjoint U S := Finset.disjoint_of_subset_left (Finset.subset_insert _ _) hd
      have hxSU : x ∉ S ∪ U := by simp [hxS, hxU]
      have e : S ∪ insert x U = insert x (S ∪ U) := by
        rw [Finset.union_insert]
      rw [e, Finset.card_insert_of_notMem hxU, pow_succ]
      refine (Dset_insert_le n A hxSU).trans ?_
      have := mul_le_mul_of_nonneg_left (ih hdU) (by positivity : (0 : ℝ) ≤ (n : ℝ) + 1)
      nlinarith [this]
  have h := key (T \ S) Finset.sdiff_disjoint
  rw [Finset.union_sdiff_of_subset hST, Finset.card_sdiff_of_subset hST] at h
  exact h

/-- Lower bound for adding columns under a Rayleigh gap on the larger set. -/
lemma Dfac_ge_of_subset (n : ℕ) (A : Matrix ι κ ℝ) {S T : Finset κ} (hST : S ⊆ T) {g : ℝ}
    (hg0 : 0 ≤ g) (hg : GapSupp A T g) :
    ((((n : ℝ) + 1) * g + 1) / (g + 1)) ^ (T.card - S.card) * Dfac n (colSub A S)
      ≤ Dfac n (colSub A T) := by
  have hf : 0 ≤ (((n : ℝ) + 1) * g + 1) / (g + 1) := by positivity
  have key : ∀ U : Finset κ, Disjoint U S → S ∪ U ⊆ T →
      ((((n : ℝ) + 1) * g + 1) / (g + 1)) ^ U.card * Dfac n (colSub A S)
        ≤ Dfac n (colSub A (S ∪ U)) := by
    intro U
    induction U using Finset.induction_on with
    | empty =>
      intro _ _
      have e0 : S ∪ ∅ = S := by ext; simp
      rw [e0]; simp
    | insert x U hxU ih =>
      intro hd hsub
      have hxS : x ∉ S := fun h => (Finset.disjoint_left.mp hd (Finset.mem_insert_self _ _)) h
      have hdU : Disjoint U S := Finset.disjoint_of_subset_left (Finset.subset_insert _ _) hd
      have hxSU : x ∉ S ∪ U := by simp [hxS, hxU]
      have e : S ∪ insert x U = insert x (S ∪ U) := by
        rw [Finset.union_insert]
      rw [e] at hsub ⊢
      have hsub' : S ∪ U ⊆ T := (Finset.subset_insert _ _).trans hsub
      rw [Finset.card_insert_of_notMem hxU, pow_succ]
      refine le_trans ?_ (Dset_insert_ge n A hg0 hxSU hsub hg)
      have := mul_le_mul_of_nonneg_left (ih hdU hsub') hf
      nlinarith [this]
  have h := key (T \ S) Finset.sdiff_disjoint (by rw [Finset.union_sdiff_of_subset hST])
  rw [Finset.union_sdiff_of_subset hST, Finset.card_sdiff_of_subset hST] at h
  exact h

end FinsetLevel

section Final

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ] [DecidableEq ι]

/-- `det (c G + I) = ∏ (c λ_i + 1)` for symmetric `G`, `c ≠ 0`. -/
lemma det_smul_add_one_eq_prod {G : Matrix κ κ ℝ} (hG : G.IsHermitian) {c : ℝ} (hc : c ≠ 0) :
    (c • G + 1).det = ∏ i, (c * hG.eigenvalues i + 1) := by
  have h1 := Matrix.eval_charpoly G (-1 / c)
  rw [hG.charpoly_eq, Polynomial.eval_prod] at h1
  simp only [Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C] at h1
  simp only [RCLike.ofReal_real_eq_id, id] at h1
  have h2 : (Matrix.scalar κ (-1 / c) - G) = (-c⁻¹) • (c • G + 1) := by
    ext i j
    by_cases hij : i = j
    · subst hij
      simp [Matrix.scalar_apply]
      field_simp
      ring
    · simp [Matrix.scalar_apply, hij, Matrix.one_apply_ne hij]
      field_simp
  have h3 : (-c⁻¹) ^ Fintype.card κ * (c • G + 1).det = ∏ i, (-1 / c - hG.eigenvalues i) := by
    rw [h1, h2, Matrix.det_smul]
  have h4 : (∏ i, (c * hG.eigenvalues i + 1)) * (-c⁻¹) ^ Fintype.card κ
      = ∏ i, (-1 / c - hG.eigenvalues i) := by
    rw [← Finset.card_univ, ← Finset.prod_const, ← Finset.prod_mul_distrib]
    refine Finset.prod_congr rfl fun i _ => ?_
    field_simp
    ring
  have hne : (-c⁻¹) ^ Fintype.card κ ≠ 0 := pow_ne_zero _ (neg_ne_zero.mpr (inv_ne_zero hc))
  apply mul_right_cancel₀ hne
  rw [mul_comm _ ((-c⁻¹) ^ Fintype.card κ), h3, h4]

/-- `D = ∏ f(λ_i(G))`, `f(λ) = ((n+1)λ+1)/(λ+1)`: [P1] lem:spec(e). -/
lemma Dfac_eq_prod (n : ℕ) (A : Matrix ι κ ℝ) :
    Dfac n A = ∏ i, (((n : ℝ) + 1) * (isHermitian_gram A).eigenvalues i + 1)
      / ((isHermitian_gram A).eigenvalues i + 1) := by
  have hG := isHermitian_gram A
  have hn : ((n : ℝ) + 1) ≠ 0 := by positivity
  unfold Dfac Hmat
  have e1 : (((n : ℝ) + 1) • (Aᵀ * A) + 1).det
      = ∏ i, (((n : ℝ) + 1) * hG.eigenvalues i + 1) := det_smul_add_one_eq_prod hG hn
  have e2 : (Aᵀ * A + 1).det = ∏ i, (1 * hG.eigenvalues i + 1) := by
    have := det_smul_add_one_eq_prod hG (one_ne_zero : (1 : ℝ) ≠ 0)
    rwa [one_smul] at this
  rw [e1, e2, ← Finset.prod_div_distrib]
  simp only [one_mul]

end Final

section Bounds

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ] [DecidableEq ι]

lemma eig_gram_nonneg (A : Matrix ι κ ℝ) (i : κ) : 0 ≤ (isHermitian_gram A).eigenvalues i := by
  have h : (Aᵀ * A).PosSemidef := by
    have := Matrix.posSemidef_conjTranspose_mul_self A
    rwa [Matrix.conjTranspose_eq_transpose_of_trivial] at this
  exact h.eigenvalues_nonneg i

lemma one_le_f (n : ℕ) {l : ℝ} (hl : 0 ≤ l) : 1 ≤ (((n : ℝ) + 1) * l + 1) / (l + 1) := by
  rw [le_div_iff₀ (by linarith)]
  have : (0 : ℝ) ≤ n := by positivity
  nlinarith [mul_nonneg this hl]

lemma f_le (n : ℕ) {l : ℝ} (hl : 0 ≤ l) : (((n : ℝ) + 1) * l + 1) / (l + 1) ≤ (n : ℝ) + 1 := by
  rw [div_le_iff₀ (by linarith)]
  nlinarith

/-- `1 ≤ D` for a general matrix: [P1] lem:spec(e), via the eigenvalue product. -/
lemma one_le_Dfac (n : ℕ) (A : Matrix ι κ ℝ) : 1 ≤ Dfac n A := by
  rw [Dfac_eq_prod]
  exact Finset.one_le_prod₀ fun i _ => one_le_f n (eig_gram_nonneg A i)

/-- `D ≤ (n+1)^k` for a general matrix with `k` columns: [P1] lem:spec(e). -/
lemma Dfac_le_pow_card (n : ℕ) (A : Matrix ι κ ℝ) :
    Dfac n A ≤ ((n : ℝ) + 1) ^ Fintype.card κ := by
  rw [Dfac_eq_prod]
  have h0 : ∀ i ∈ (Finset.univ : Finset κ),
      0 ≤ (((n : ℝ) + 1) * (isHermitian_gram A).eigenvalues i + 1)
        / ((isHermitian_gram A).eigenvalues i + 1) :=
    fun i _ => le_trans zero_le_one (one_le_f n (eig_gram_nonneg A i))
  have h1 : ∀ i ∈ (Finset.univ : Finset κ),
      (((n : ℝ) + 1) * (isHermitian_gram A).eigenvalues i + 1)
        / ((isHermitian_gram A).eigenvalues i + 1) ≤ (n : ℝ) + 1 :=
    fun i _ => f_le n (eig_gram_nonneg A i)
  refine (Finset.prod_le_prod₀ h0 h1).trans ?_
  simp

lemma gapSupp_of_lambdaMin (A : Matrix ι κ ℝ) {T : Finset κ} (hT : T.Nonempty) {g : ℝ}
    (hg : g ≤ lambdaMin ((colSub A T)ᵀ * colSub A T)) : GapSupp A T g := by
  have : Nonempty T := hT.to_subtype
  intro w hw
  have hH := isHermitian_gram (colSub A T)
  have h := (le_lambdaMin_iff hH g).mp hg (fun j : T => w j)
  have hw' : padVec (Subtype.val : T → κ) (fun j : T => w j) = w := by
    funext j
    by_cases hj : j ∈ T
    · exact padVec_apply Subtype.val_injective (fun j : T => w j) ⟨j, hj⟩
    · rw [padVec_apply_of_notMem _ (by rintro ⟨i, hi⟩; exact hj (by rw [← hi]; exact i.2)),
        hw j hj]
  have hdot := pad_dot (Subtype.val_injective (p := (· ∈ T))) (fun j : T => w j)
  have hmv := pad_mulVec (Subtype.val_injective (p := (· ∈ T))) A (fun j : T => w j)
  rw [hw'] at hdot hmv
  rw [quad_G] at h
  rw [hdot, hmv]
  exact h

lemma Dfac_ge_one_sub (n : ℕ) (A : Matrix ι κ ℝ) (S : Finset κ) : 1 ≤ Dfac n (colSub A S) :=
  one_le_Dfac n _

/-- [P1] lem:spec(e), growth upper bound: `D_T / D_S ≤ (n+1)^{|T|-|S|}` for `S ⊆ T`. -/
theorem Dfac_ratio_le (n : ℕ) (A : Matrix ι κ ℝ) {S T : Finset κ} (hST : S ⊆ T) :
    Dfac n (colSub A T) / Dfac n (colSub A S) ≤ ((n : ℝ) + 1) ^ (T.card - S.card) := by
  have hpos : 0 < Dfac n (colSub A S) := lt_of_lt_of_le one_pos (one_le_Dfac n _)
  rw [div_le_iff₀ hpos]
  exact Dfac_le_of_subset n A hST

/-- [P1] lem:spec(e), growth lower bound under a Rayleigh gap `g` on the larger set `T`:
`D_T / D_S ≥ f(g)^{|T|-|S|} ≥ ((n+1)/(1+1/g))^{|T|-|S|}`. -/
theorem Dfac_ratio_ge (n : ℕ) (A : Matrix ι κ ℝ) {S T : Finset κ} (hST : S ⊆ T) {g : ℝ}
    (hg : 0 < g) (hgap : GapSupp A T g) :
    ((((n : ℝ) + 1) * g + 1) / (g + 1)) ^ (T.card - S.card)
        ≤ Dfac n (colSub A T) / Dfac n (colSub A S) := by
  have hpos : 0 < Dfac n (colSub A S) := lt_of_lt_of_le one_pos (one_le_Dfac n _)
  rw [le_div_iff₀ hpos]
  exact Dfac_ge_of_subset n A hST hg.le hgap

theorem Dfac_ratio_ge' (n : ℕ) (A : Matrix ι κ ℝ) {S T : Finset κ} (hST : S ⊆ T) {g : ℝ}
    (hg : 0 < g) (hgap : GapSupp A T g) :
    (((n : ℝ) + 1) / (1 + 1 / g)) ^ (T.card - S.card)
        ≤ Dfac n (colSub A T) / Dfac n (colSub A S) := by
  refine le_trans ?_ (Dfac_ratio_ge n A hST hg hgap)
  have h1 : ((n : ℝ) + 1) / (1 + 1 / g) = ((n : ℝ) + 1) * g / (g + 1) := by
    field_simp
  have h2 : ((n : ℝ) + 1) / (1 + 1 / g) ≤ (((n : ℝ) + 1) * g + 1) / (g + 1) := by
    rw [h1]
    exact div_le_div_of_nonneg_right (by linarith) (by linarith)
  refine pow_le_pow_left₀ (by positivity) h2 _

/-- The same with the hypothesis as `g ≤ λ_min(G_T)`. -/
theorem Dfac_ratio_ge_lambdaMin (n : ℕ) (A : Matrix ι κ ℝ) {S T : Finset κ} (hST : S ⊆ T)
    (hT : T.Nonempty) {g : ℝ} (hg : 0 < g)
    (hmin : g ≤ lambdaMin ((colSub A T)ᵀ * colSub A T)) :
    (((n : ℝ) + 1) / (1 + 1 / g)) ^ (T.card - S.card)
        ≤ Dfac n (colSub A T) / Dfac n (colSub A S) :=
  Dfac_ratio_ge' n A hST hg (gapSupp_of_lambdaMin A hT hmin)

end Bounds

end SmcBvs
