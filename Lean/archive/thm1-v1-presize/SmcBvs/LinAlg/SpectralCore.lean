import SmcBvs.LinAlg.Ridge
import SmcBvs.LinAlg.Proj
import SmcBvs.LinAlg.LambdaMinEig

/-!
# Linear algebra of the score ([P1] `lem:spec`, `lem:slab`; W3-DIST Lemma X §1)

Notation of [P1] §2 "Deterministic preliminaries" for a real matrix `A : Matrix ι κ ℝ` and `n : ℕ`
(`1 ≤ n`, used as a real number):
`G = AᵀA`, `H = (n+1)G + I` (`Hmat`), `D = det H / det (G+I)` (`Dfac`),
`Q(Y) = YᵀY - n (AᵀY)ᵀ H⁻¹ (AᵀY)` (`Qscore`), `M = n A H⁻¹ Aᵀ` (`Msmooth`);
and, for `c > 0`, the c-version of X.md §1: `M^{(c)} = A (G + c(G+I)/n)⁻¹ Aᵀ` (`McSmooth`),
`Q^{(c)}(Y) = Yᵀ(I - M^{(c)})Y` (`QcScore`).  `M^{(1)} = M` (`McSmooth_one`).

The Loewner order is `Matrix.PosSemidef (B - A)`.  `P_A = colProj A` (`Proj.lean`).  A column subset
`S : Finset κ` is the matrix `colSub A S : Matrix ι S ℝ`.

The route differs from the paper in that the spectral calculus is replaced by the variational
(ridge) representation of `Q`: all of (a)–(d) follow from `Q^{(c)}(Y) = min_θ J_c(θ)`.
-/

set_option linter.unusedSectionVars false

noncomputable section
open Matrix

namespace SmcBvs

section Defs

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ] [DecidableEq ι]

/-- `H = (n+1) G + I`, `G = AᵀA`. -/
def Hmat (n : ℕ) (A : Matrix ι κ ℝ) : Matrix κ κ ℝ := ((n : ℝ) + 1) • (Aᵀ * A) + 1

/-- `D = det H / det (G + I)`. -/
def Dfac (n : ℕ) (A : Matrix ι κ ℝ) : ℝ := (Hmat n A).det / (Aᵀ * A + 1).det

/-- `Q(Y) = YᵀY - n (AᵀY)ᵀ H⁻¹ (AᵀY)`. -/
def Qscore (n : ℕ) (A : Matrix ι κ ℝ) (Y : ι → ℝ) : ℝ :=
  Y ⬝ᵥ Y - (n : ℝ) * ((Aᵀ *ᵥ Y) ⬝ᵥ (Hmat n A)⁻¹ *ᵥ (Aᵀ *ᵥ Y))

/-- `M = n A H⁻¹ Aᵀ`. -/
def Msmooth (n : ℕ) (A : Matrix ι κ ℝ) : Matrix ι ι ℝ := (n : ℝ) • (A * (Hmat n A)⁻¹ * Aᵀ)

/-- The penalty `c (G + I) / n`. -/
def penaltyC (n : ℕ) (c : ℝ) (A : Matrix ι κ ℝ) : Matrix κ κ ℝ := (c / n) • (Aᵀ * A + 1)

/-- `M^{(c)} = A (G + c(G+I)/n)⁻¹ Aᵀ`. -/
def McSmooth (n : ℕ) (c : ℝ) (A : Matrix ι κ ℝ) : Matrix ι ι ℝ :=
  A * (Aᵀ * A + penaltyC n c A)⁻¹ * Aᵀ

/-- `Q^{(c)}(Y) = Yᵀ (I - M^{(c)}) Y`. -/
def QcScore (n : ℕ) (c : ℝ) (A : Matrix ι κ ℝ) (Y : ι → ℝ) : ℝ :=
  Y ⬝ᵥ (1 - McSmooth n c A) *ᵥ Y

/-- The objective `J_c(θ) = ‖Y - Aθ‖² + c θᵀ(G+I)θ / n`. -/
def Jc (n : ℕ) (c : ℝ) (A : Matrix ι κ ℝ) (Y : ι → ℝ) (θ : κ → ℝ) : ℝ :=
  ridgeObj A (penaltyC n c A) Y θ

lemma McSmooth_eq_ridge (n : ℕ) (c : ℝ) (A : Matrix ι κ ℝ) :
    McSmooth n c A = ridgeSmoother A (penaltyC n c A) := rfl

lemma Jc_eq (n : ℕ) (c : ℝ) (A : Matrix ι κ ℝ) (Y : ι → ℝ) (θ : κ → ℝ) :
    Jc n c A Y θ = (Y - A *ᵥ θ) ⬝ᵥ (Y - A *ᵥ θ)
      + (c / n) * ((A *ᵥ θ) ⬝ᵥ (A *ᵥ θ) + θ ⬝ᵥ θ) := by
  unfold Jc ridgeObj penaltyC
  rw [smul_mulVec, dotProduct_smul, quad_G1, smul_eq_mul]

lemma posDef_penaltyC {n : ℕ} (hn : 1 ≤ n) {c : ℝ} (hc : 0 < c) (A : Matrix ι κ ℝ) :
    (penaltyC n c A).PosDef := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  exact (posDef_G1 A).smul (div_pos hc hn')

lemma posDef_K {n : ℕ} (hn : 1 ≤ n) {c : ℝ} (hc : 0 < c) (A : Matrix ι κ ℝ) :
    (Aᵀ * A + penaltyC n c A).PosDef :=
  posDef_ridge_of_posDef (posDef_penaltyC hn hc A)

lemma posDef_Hmat (n : ℕ) (A : Matrix ι κ ℝ) : (Hmat n A).PosDef := by
  have h := Matrix.posSemidef_conjTranspose_mul_self A
  rw [Matrix.conjTranspose_eq_transpose_of_trivial] at h
  have h2 := h.smul (a := ((n : ℝ) + 1)) (by positivity)
  exact Matrix.PosDef.posSemidef_add h2 Matrix.PosDef.one

lemma Jc_nonneg {n : ℕ} {c : ℝ} (hn : 1 ≤ n) (hc : 0 < c) (A : Matrix ι κ ℝ) (Y : ι → ℝ)
    (θ : κ → ℝ) : 0 ≤ Jc n c A Y θ := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  rw [Jc_eq]
  have h1 := dot_self_nonneg'' (Y - A *ᵥ θ)
  have h2 := dot_self_nonneg'' (A *ᵥ θ)
  have h3 := dot_self_nonneg'' θ
  have : 0 ≤ (c / n) * ((A *ᵥ θ) ⬝ᵥ (A *ᵥ θ) + θ ⬝ᵥ θ) :=
    mul_nonneg (div_pos hc hn').le (add_nonneg h2 h3)
  linarith

end Defs

/-! ## `lem:slab` (deterministic part) and the c-version -/

section Slab

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ] [DecidableEq ι]
variable {n : ℕ} {c : ℝ}

/-- The minimiser of `J_c`, `m = (G + c(G+I)/n)⁻¹ AᵀY`. -/
def McMin (n : ℕ) (c : ℝ) (A : Matrix ι κ ℝ) (Y : ι → ℝ) : κ → ℝ :=
  ridgeMin A (penaltyC n c A) Y

/-- **X.md §1 / [P1] `lem:slab`, c-version**: `Q^{(c)}(Y) = J_c(m_c)`. -/
lemma QcScore_eq_Jc_min (hn : 1 ≤ n) (hc : 0 < c) (A : Matrix ι κ ℝ) (Y : ι → ℝ) :
    QcScore n c A Y = Jc n c A Y (McMin n c A Y) :=
  (ridgeObj_min (posDef_K hn hc A) Y).symm

/-- **X.md §1 (minimum representation)**: `Q^{(c)}(Y) ≤ J_c(θ)` for every `θ`. -/
lemma QcScore_le_Jc (hn : 1 ≤ n) (hc : 0 < c) (A : Matrix ι κ ℝ) (Y : ι → ℝ) (θ : κ → ℝ) :
    QcScore n c A Y ≤ Jc n c A Y θ :=
  ridgeObj_ge (posDef_K hn hc A) Y θ

/-- `Q^{(c)} ≥ 0`. -/
lemma QcScore_nonneg (hn : 1 ≤ n) (hc : 0 < c) (A : Matrix ι κ ℝ) (Y : ι → ℝ) :
    0 ≤ QcScore n c A Y := by
  rw [QcScore_eq_Jc_min hn hc]; exact Jc_nonneg hn hc A Y _

/-- Completing the square for the c-version: `J_c(θ) = Q^{(c)}(Y) + (θ-m)ᵀ K_c (θ-m)`. -/
lemma Jc_eq_QcScore_add (hn : 1 ≤ n) (hc : 0 < c) (A : Matrix ι κ ℝ) (Y : ι → ℝ) (θ : κ → ℝ) :
    Jc n c A Y θ = QcScore n c A Y
      + (θ - McMin n c A Y) ⬝ᵥ (Aᵀ * A + penaltyC n c A) *ᵥ (θ - McMin n c A Y) :=
  ridgeObj_eq (posDef_K hn hc A) Y θ

lemma K_one_eq (hn : 1 ≤ n) (A : Matrix ι κ ℝ) :
    Aᵀ * A + penaltyC n 1 A = (1 / (n : ℝ)) • Hmat n A := by
  have hn' : (n : ℝ) ≠ 0 := by
    have : (0 : ℝ) < n := by exact_mod_cast hn
    exact this.ne'
  unfold penaltyC Hmat
  match_scalars <;> field_simp

lemma Hmat_inv_eq (hn : 1 ≤ n) (A : Matrix ι κ ℝ) :
    (Aᵀ * A + penaltyC n 1 A)⁻¹ = (n : ℝ) • (Hmat n A)⁻¹ := by
  have hn' : (n : ℝ) ≠ 0 := by
    have : (0 : ℝ) < n := by exact_mod_cast hn
    exact this.ne'
  apply Matrix.inv_eq_right_inv
  rw [K_one_eq hn, Matrix.smul_mul, Matrix.mul_smul, smul_smul,
    Matrix.mul_nonsing_inv _ (Matrix.isUnit_iff_isUnit_det _ |>.mp (posDef_Hmat n A).isUnit)]
  rw [one_div, inv_mul_cancel₀ hn', one_smul]

/-- `M^{(1)} = M`. -/
lemma McSmooth_one (hn : 1 ≤ n) (A : Matrix ι κ ℝ) : McSmooth n 1 A = Msmooth n A := by
  unfold McSmooth Msmooth
  rw [Hmat_inv_eq hn, Matrix.mul_smul, Matrix.smul_mul]

/-- **[P1] `lem:spec`(a)**, second part: `Q(Y) = Yᵀ (I - M) Y`. -/
lemma Qscore_eq_dot (A : Matrix ι κ ℝ) (n : ℕ) (Y : ι → ℝ) :
    Qscore n A Y = Y ⬝ᵥ (1 - Msmooth n A) *ᵥ Y := by
  unfold Qscore Msmooth
  rw [sub_mulVec, one_mulVec, dotProduct_sub, smul_mulVec, dotProduct_smul, dot_ASAt, smul_eq_mul]

lemma Qscore_eq_QcScore_one (hn : 1 ≤ n) (A : Matrix ι κ ℝ) (Y : ι → ℝ) :
    Qscore n A Y = QcScore n 1 A Y := by
  rw [Qscore_eq_dot, QcScore, McSmooth_one hn]

/-- The minimiser of `lem:slab`: `m = n H⁻¹ AᵀY`. -/
def slabMean (n : ℕ) (A : Matrix ι κ ℝ) (Y : ι → ℝ) : κ → ℝ :=
  (n : ℝ) • ((Hmat n A)⁻¹ *ᵥ (Aᵀ *ᵥ Y))

lemma McMin_one (hn : 1 ≤ n) (A : Matrix ι κ ℝ) (Y : ι → ℝ) : McMin n 1 A Y = slabMean n A Y := by
  unfold McMin slabMean ridgeMin
  rw [Hmat_inv_eq hn, smul_mulVec]

/-- **[P1] `lem:slab`, deterministic part (equality)**: `Q(Y) = ‖Y-Am‖² + mᵀ(G+I)m/n` at
`m = n H⁻¹ AᵀY`. -/
lemma Qscore_eq_J_at_min (hn : 1 ≤ n) (A : Matrix ι κ ℝ) (Y : ι → ℝ) :
    Qscore n A Y = (Y - A *ᵥ slabMean n A Y) ⬝ᵥ (Y - A *ᵥ slabMean n A Y)
      + (slabMean n A Y ⬝ᵥ (Aᵀ * A + 1) *ᵥ slabMean n A Y) / n := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  rw [Qscore_eq_QcScore_one hn, QcScore_eq_Jc_min hn one_pos, McMin_one hn, Jc_eq, quad_G1]
  field_simp

/-- **[P1] `lem:slab`, deterministic part (inequality)**:
`Q(Y) ≤ ‖Y-Aθ‖² + θᵀ(G+I)θ/n` for every `θ`. -/
lemma Qscore_le_J (hn : 1 ≤ n) (A : Matrix ι κ ℝ) (Y : ι → ℝ) (θ : κ → ℝ) :
    Qscore n A Y ≤ (Y - A *ᵥ θ) ⬝ᵥ (Y - A *ᵥ θ) + (θ ⬝ᵥ (Aᵀ * A + 1) *ᵥ θ) / n := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have := QcScore_le_Jc hn one_pos A Y θ
  rw [← Qscore_eq_QcScore_one hn, Jc_eq, ← quad_G1, one_div_mul_eq_div] at this
  exact this

/-- **[P1] `lem:slab`: `Q ≥ 0`.** -/
lemma Qscore_nonneg (hn : 1 ≤ n) (A : Matrix ι κ ℝ) (Y : ι → ℝ) : 0 ≤ Qscore n A Y := by
  rw [Qscore_eq_QcScore_one hn]; exact QcScore_nonneg hn one_pos A Y

/-- Completing the square for `lem:slab`: `J(θ) = Q(Y) + (θ-m)ᵀ H (θ-m) / n`. -/
lemma J_eq_Qscore_add (hn : 1 ≤ n) (A : Matrix ι κ ℝ) (Y : ι → ℝ) (θ : κ → ℝ) :
    (Y - A *ᵥ θ) ⬝ᵥ (Y - A *ᵥ θ) + (θ ⬝ᵥ (Aᵀ * A + 1) *ᵥ θ) / n
      = Qscore n A Y
        + ((θ - slabMean n A Y) ⬝ᵥ (Hmat n A) *ᵥ (θ - slabMean n A Y)) / n := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have h := Jc_eq_QcScore_add hn one_pos A Y θ
  rw [Jc_eq, ← quad_G1, K_one_eq hn, McMin_one hn, smul_mulVec, dotProduct_smul,
    ← Qscore_eq_QcScore_one hn, smul_eq_mul, one_div_mul_eq_div, one_div_mul_eq_div] at h
  exact h

end Slab

/-! ## `lem:spec`(a), (b) -/

section SpecAB

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ] [DecidableEq ι]
variable {n : ℕ} {c : ℝ}

lemma posDef_resolvent (n : ℕ) (A : Matrix ι κ ℝ) :
    (((n : ℝ) + 1) • (A * Aᵀ) + 1).PosDef := by
  have h := Matrix.posSemidef_self_mul_conjTranspose A
  rw [Matrix.conjTranspose_eq_transpose_of_trivial] at h
  have h2 := h.smul (a := ((n : ℝ) + 1)) (by positivity)
  exact Matrix.PosDef.posSemidef_add h2 Matrix.PosDef.one

/-- **[P1] `lem:spec`(a), first part**: `M = h(AAᵀ)` with `h(λ) = nλ/((n+1)λ+1)`, i.e.
`M = n ((n+1)AAᵀ + I)⁻¹ AAᵀ` (the two factors commute; proved by the push-through identity
`((n+1)AAᵀ+I) A = A H`, not by the spectral calculus). -/
lemma Msmooth_eq_resolvent (n : ℕ) (A : Matrix ι κ ℝ) :
    Msmooth n A = (n : ℝ) • ((((n : ℝ) + 1) • (A * Aᵀ) + 1)⁻¹ * (A * Aᵀ)) := by
  have hN := Matrix.isUnit_iff_isUnit_det _ |>.mp (posDef_resolvent n A).isUnit
  have hH := Matrix.isUnit_iff_isUnit_det _ |>.mp (posDef_Hmat n A).isUnit
  set N := ((n : ℝ) + 1) • (A * Aᵀ) + 1 with hNdef
  have hNA : N * A = A * Hmat n A := by
    rw [hNdef, Hmat, Matrix.add_mul, Matrix.smul_mul, Matrix.one_mul, Matrix.mul_add,
      Matrix.mul_smul, Matrix.mul_one, Matrix.mul_assoc]
  have hpush : A * (Hmat n A)⁻¹ = N⁻¹ * A := by
    have h1 : N⁻¹ * (N * A) * (Hmat n A)⁻¹ = A * (Hmat n A)⁻¹ := by
      rw [← Matrix.mul_assoc, Matrix.nonsing_inv_mul _ hN, Matrix.one_mul]
    rw [← h1, hNA, Matrix.mul_assoc N⁻¹ (A * Hmat n A), Matrix.mul_assoc A,
      Matrix.mul_nonsing_inv _ hH, Matrix.mul_one]
  unfold Msmooth
  rw [hpush, Matrix.mul_assoc]

lemma McSmooth_symm (hn : 1 ≤ n) (hc : 0 < c) (A : Matrix ι κ ℝ) :
    (McSmooth n c A)ᵀ = McSmooth n c A :=
  ridgeSmoother_symm (posDef_K hn hc A)

lemma Msmooth_symm (hn : 1 ≤ n) (A : Matrix ι κ ℝ) : (Msmooth n A)ᵀ = Msmooth n A := by
  rw [← McSmooth_one hn]; exact McSmooth_symm hn one_pos A

lemma dot_McSmooth_nonneg (hn : 1 ≤ n) (hc : 0 < c) (A : Matrix ι κ ℝ) (Y : ι → ℝ) :
    0 ≤ Y ⬝ᵥ McSmooth n c A *ᵥ Y :=
  ridgeSmoother_quad_nonneg (posDef_K hn hc A) Y

lemma dot_McSmooth (n : ℕ) (c : ℝ) (A : Matrix ι κ ℝ) (Y : ι → ℝ) :
    Y ⬝ᵥ McSmooth n c A *ᵥ Y = Y ⬝ᵥ Y - QcScore n c A Y := by
  unfold QcScore; rw [sub_mulVec, one_mulVec, dotProduct_sub]; ring

private lemma real_aux {a b d l : ℝ} (hl : 0 < l) (h : 0 ≤ d - 2 * (1 / (1 + l)) * b
    + (1 / (1 + l)) ^ 2 * a) : l / (1 + l) * a ≤ a - 2 * b + d + l * d := by
  have h1 : 0 < 1 + l := by linarith
  have := mul_nonneg h1.le h
  have e : (1 + l) * (d - 2 * (1 / (1 + l)) * b + (1 / (1 + l)) ^ 2 * a)
      = d * (1 + l) - 2 * b + a / (1 + l) := by field_simp
  rw [e] at this
  have e2 : l / (1 + l) * a = a - a / (1 + l) := by field_simp; ring
  rw [e2]; nlinarith

/-- `Q^{(c)}(Y) ≥ ‖(I-P)Y‖² + (c/(n+c)) ‖PY‖²`: the quantitative form of `M^{(c)} ⪯ (n/(n+c)) P`.
([P1] `lem:spec`(b) for `c = 1`; X.md §1 `eigenvalues in [0,1)`.) -/
lemma QcScore_ge_scaled (hn : 1 ≤ n) (hc : 0 < c) (A : Matrix ι κ ℝ) (Y : ι → ℝ) :
    (Y - colProj A *ᵥ Y) ⬝ᵥ (Y - colProj A *ᵥ Y) + c / (n + c) * ((colProj A *ᵥ Y) ⬝ᵥ (colProj A *ᵥ Y))
      ≤ QcScore n c A Y := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  rw [QcScore_eq_Jc_min hn hc, Jc_eq, dot_sub_col_eq A Y (McMin n c A Y)]
  set θ := McMin n c A Y
  set p := colProj A *ᵥ Y
  set x := A *ᵥ θ
  have hl : 0 < c / n := div_pos hc hn'
  have hnn := dot_self_nonneg'' (x - (1 / (1 + c / n)) • p)
  rw [sub_dotProduct, dotProduct_sub, dotProduct_sub, smul_dotProduct, dotProduct_smul,
    dotProduct_smul, smul_dotProduct, smul_eq_mul, smul_eq_mul, smul_eq_mul, smul_eq_mul,
    dotProduct_comm p x] at hnn
  have key := real_aux (a := p ⬝ᵥ p) (b := x ⬝ᵥ p) (d := x ⬝ᵥ x) hl (by nlinarith [hnn])
  have e : c / (n + c) = (c / n) / (1 + c / n) := by field_simp
  have h3 := dot_self_nonneg'' θ
  have hexp : (p - x) ⬝ᵥ (p - x) = p ⬝ᵥ p - 2 * (x ⬝ᵥ p) + x ⬝ᵥ x := by
    rw [sub_dotProduct, dotProduct_sub, dotProduct_sub, dotProduct_comm p x]; ring
  rw [hexp, e]
  have : 0 ≤ c / n * (θ ⬝ᵥ θ) := mul_nonneg hl.le h3
  nlinarith [key, this]

/-- `Q^{(c)}(Y) ≥ ‖(I-P)Y‖²`. -/
lemma QcScore_ge_proj (hn : 1 ≤ n) (hc : 0 < c) (A : Matrix ι κ ℝ) (Y : ι → ℝ) :
    (Y - colProj A *ᵥ Y) ⬝ᵥ (Y - colProj A *ᵥ Y) ≤ QcScore n c A Y := by
  have := QcScore_ge_scaled hn hc A Y
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have h2 := dot_self_nonneg'' (colProj A *ᵥ Y)
  have : 0 ≤ c / (n + c) * ((colProj A *ᵥ Y) ⬝ᵥ (colProj A *ᵥ Y)) :=
    mul_nonneg (div_pos hc (by linarith)).le h2
  linarith

/-- Rayleigh form of `M^{(c)} ⪯ (n/(n+c)) P`. -/
lemma dot_McSmooth_le (hn : 1 ≤ n) (hc : 0 < c) (A : Matrix ι κ ℝ) (Y : ι → ℝ) :
    Y ⬝ᵥ McSmooth n c A *ᵥ Y ≤ (n / (n + c)) * (Y ⬝ᵥ colProj A *ᵥ Y) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have h := QcScore_ge_scaled hn hc A Y
  have hs := dot_self_split A Y
  have hP := dot_colProj A Y
  rw [dot_McSmooth, hP]
  have e : (n : ℝ) / (n + c) = 1 - c / (n + c) := by field_simp; ring
  rw [e]
  nlinarith [h, hs]

/-- **[P1] `lem:spec`(b), c-version (X.md §1)**: `0 ⪯ M^{(c)}`. -/
lemma McSmooth_posSemidef (hn : 1 ≤ n) (hc : 0 < c) (A : Matrix ι κ ℝ) :
    (McSmooth n c A).PosSemidef := by
  refine Matrix.PosSemidef.of_dotProduct_mulVec_nonneg
    (Matrix.isHermitian_iff_isSymm.mpr (McSmooth_symm hn hc A)) fun y => ?_
  simpa using dot_McSmooth_nonneg hn hc A y

/-- **X.md §1**: `M^{(c)} ⪯ (n/(n+c)) P_A` (so `M^{(c)} ⪯ P_A`; `c = 1` is `lem:spec`(b)). -/
lemma McSmooth_le_scaled_proj (hn : 1 ≤ n) (hc : 0 < c) (A : Matrix ι κ ℝ) :
    (((n : ℝ) / (n + c)) • colProj A - McSmooth n c A).PosSemidef := by
  refine loewner_of_forms ?_ (McSmooth_symm hn hc A) fun y => ?_
  · rw [Matrix.transpose_smul, colProj_symm]
  · rw [smul_mulVec, dotProduct_smul, smul_eq_mul]; exact dot_McSmooth_le hn hc A y

lemma McSmooth_le_proj (hn : 1 ≤ n) (hc : 0 < c) (A : Matrix ι κ ℝ) :
    (colProj A - McSmooth n c A).PosSemidef := by
  refine loewner_of_forms (colProj_symm A) (McSmooth_symm hn hc A) fun y => ?_
  have h := dot_McSmooth_le hn hc A y
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hP : 0 ≤ y ⬝ᵥ colProj A *ᵥ y := by rw [dot_colProj]; exact dot_self_nonneg'' _
  have : (n : ℝ) / (n + c) ≤ 1 := by rw [div_le_one (by linarith)]; linarith
  nlinarith

/-- **X.md §1(ii)**: the eigenvalues of `M^{(c)}` lie in `[0, n/(n+c)] ⊂ [0,1)`. -/
lemma McSmooth_eigenvalues (hn : 1 ≤ n) (hc : 0 < c) (A : Matrix ι κ ℝ)
    (hM : (McSmooth n c A).IsHermitian) (i : ι) :
    0 ≤ hM.eigenvalues i ∧ hM.eigenvalues i ≤ (n : ℝ) / (n + c) ∧ hM.eigenvalues i < 1 := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hlt : (n : ℝ) / (n + c) < 1 := by rw [div_lt_one (by linarith)]; linarith
  have hle : hM.eigenvalues i ≤ (n : ℝ) / (n + c) := by
    refine eigenvalue_le_of_rayleigh hM (fun w => ?_) i
    have h := dot_McSmooth_le hn hc A w
    have hs := dot_self_split A w
    have hP := dot_colProj A w
    have h0 := dot_self_nonneg'' (w - colProj A *ᵥ w)
    have hq : 0 ≤ (n : ℝ) / (n + c) := by positivity
    have : w ⬝ᵥ colProj A *ᵥ w ≤ w ⬝ᵥ w := by rw [hP]; linarith
    nlinarith
  refine ⟨le_eigenvalue_of_rayleigh hM (fun w => ?_) i, hle, hle.trans_lt hlt⟩
  simpa using dot_McSmooth_nonneg hn hc A w

/-! ### `lem:spec`(b) for `M = M^{(1)}` -/

/-- **[P1] `lem:spec`(b)**: `0 ⪯ M`. -/
lemma Msmooth_posSemidef (hn : 1 ≤ n) (A : Matrix ι κ ℝ) : (Msmooth n A).PosSemidef := by
  rw [← McSmooth_one hn]; exact McSmooth_posSemidef hn one_pos A

/-- **[P1] `lem:spec`(b)**: `M ⪯ (n/(n+1)) P_A`. -/
lemma Msmooth_le_scaled_proj (hn : 1 ≤ n) (A : Matrix ι κ ℝ) :
    (((n : ℝ) / (n + 1)) • colProj A - Msmooth n A).PosSemidef := by
  rw [← McSmooth_one hn]; exact McSmooth_le_scaled_proj hn one_pos A

/-- `M ⪯ P_A`. -/
lemma Msmooth_le_proj (hn : 1 ≤ n) (A : Matrix ι κ ℝ) :
    (colProj A - Msmooth n A).PosSemidef := by
  rw [← McSmooth_one hn]; exact McSmooth_le_proj hn one_pos A

/-- **[P1] `lem:spec`(b)**: `I - M ⪰ I - P_A`. -/
lemma one_sub_Msmooth_ge_one_sub_proj (hn : 1 ≤ n) (A : Matrix ι κ ℝ) :
    ((1 - Msmooth n A) - (1 - colProj A)).PosSemidef := by
  have := Msmooth_le_proj hn A
  convert this using 1
  abel

/-- **[P1] `lem:spec`(b)**: `I - M ⪰ I/(n+1)`. -/
lemma one_sub_Msmooth_ge_inv (hn : 1 ≤ n) (A : Matrix ι κ ℝ) :
    ((1 - Msmooth n A) - (1 / ((n : ℝ) + 1)) • (1 : Matrix ι ι ℝ)).PosSemidef := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  refine loewner_of_forms ?_ ?_ fun y => ?_
  · rw [transpose_sub, transpose_one, Msmooth_symm hn]
  · rw [Matrix.transpose_smul, transpose_one]
  · rw [smul_mulVec, one_mulVec, dotProduct_smul, sub_mulVec, one_mulVec, dotProduct_sub,
      smul_eq_mul]
    have h := dot_McSmooth_le hn one_pos A y
    rw [McSmooth_one hn] at h
    have hs := dot_self_split A y
    have hP := dot_colProj A y
    have h0 := dot_self_nonneg'' (y - colProj A *ᵥ y)
    have e : (n : ℝ) / (n + 1) = 1 - 1 / (n + 1) := by field_simp; ring
    rw [e] at h
    have h1 : 0 ≤ 1 / ((n : ℝ) + 1) := by positivity
    have h2 : 1 / ((n : ℝ) + 1) ≤ 1 := by rw [div_le_one (by linarith)]; linarith
    nlinarith [mul_nonneg (sub_nonneg.mpr h2) h0]

/-- **[P1] `lem:spec`(b)**: `Q(Y) ≥ ‖(I-P_A)Y‖²`. -/
lemma Qscore_ge_proj (hn : 1 ≤ n) (A : Matrix ι κ ℝ) (Y : ι → ℝ) :
    (Y - colProj A *ᵥ Y) ⬝ᵥ (Y - colProj A *ᵥ Y) ≤ Qscore n A Y := by
  rw [Qscore_eq_QcScore_one hn]; exact QcScore_ge_proj hn one_pos A Y

/-- **[P1] `lem:spec`(b)**: `Q(Y) ≥ ‖Y‖²/(n+1)`. -/
lemma Qscore_ge_norm (hn : 1 ≤ n) (A : Matrix ι κ ℝ) (Y : ι → ℝ) :
    (Y ⬝ᵥ Y) / ((n : ℝ) + 1) ≤ Qscore n A Y := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have h := QcScore_ge_scaled hn (one_pos : (0 : ℝ) < 1) A Y
  rw [← Qscore_eq_QcScore_one hn] at h
  have hs := dot_self_split A Y
  have h0 := dot_self_nonneg'' (Y - colProj A *ᵥ Y)
  have e : (Y ⬝ᵥ Y) / ((n : ℝ) + 1) = (1 / ((n : ℝ) + 1)) * (Y ⬝ᵥ Y) := by ring
  rw [e]
  have h1 : 0 ≤ 1 / ((n : ℝ) + 1) := by positivity
  have h2 : 1 / ((n : ℝ) + 1) ≤ 1 := by rw [div_le_one (by linarith)]; linarith
  have h8 : ((1 : ℝ) / (n + 1)) * (Y ⬝ᵥ Y) = (1 / (n + 1)) * ((Y - colProj A *ᵥ Y) ⬝ᵥ (Y - colProj A *ᵥ Y))
      + (1 / (n + 1)) * ((colProj A *ᵥ Y) ⬝ᵥ (colProj A *ᵥ Y)) := by
    rw [hs]; ring
  nlinarith [mul_nonneg (sub_nonneg.mpr h2) h0]

/-- **X.md §1(ii)**: `0 ⪯ M^{(c)} ⪯ P_A` and `1 - M^{(c)} ⪰ (c/(n+c)) I`
(equivalently, every eigenvalue lies in `[0, n/(n+c)] ⊂ [0, 1)`). -/
lemma one_sub_McSmooth_ge (hn : 1 ≤ n) (hc : 0 < c) (A : Matrix ι κ ℝ) :
    ((1 - McSmooth n c A) - (c / ((n : ℝ) + c)) • (1 : Matrix ι ι ℝ)).PosSemidef := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  refine loewner_of_forms ?_ ?_ fun y => ?_
  · rw [transpose_sub, transpose_one, McSmooth_symm hn hc]
  · rw [Matrix.transpose_smul, transpose_one]
  · rw [smul_mulVec, one_mulVec, dotProduct_smul, sub_mulVec, one_mulVec, dotProduct_sub,
      smul_eq_mul]
    have h := dot_McSmooth_le hn hc A y
    have hs := dot_self_split A y
    have hP := dot_colProj A y
    have h0 := dot_self_nonneg'' (y - colProj A *ᵥ y)
    have e : (n : ℝ) / (n + c) = 1 - c / (n + c) := by field_simp; ring
    rw [e] at h
    have h1 : 0 ≤ c / ((n : ℝ) + c) := by positivity
    have h2 : c / ((n : ℝ) + c) ≤ 1 := by rw [div_le_one (by linarith)]; linarith
    nlinarith [mul_nonneg (sub_nonneg.mpr h2) h0]

end SpecAB

/-! ## `lem:spec`(d) and X.md §1(ii): monotonicity -/

section Mono

variable {ι κ₁ κ₂ : Type*} [Fintype ι] [Fintype κ₁] [Fintype κ₂]
  [DecidableEq κ₁] [DecidableEq κ₂] [DecidableEq ι] {n : ℕ} {c : ℝ}

/-- `J_c` is unchanged by zero-padding along an injection `e` of the column index types. -/
lemma Jc_pad (e : κ₁ → κ₂) (he : Function.Injective e) (A₂ : Matrix ι κ₂ ℝ) (Y : ι → ℝ)
    (θ : κ₁ → ℝ) :
    Jc n c A₂ Y (padVec e θ) = Jc n c (A₂.submatrix id e) Y θ := by
  rw [Jc_eq, Jc_eq, pad_mulVec he, pad_dot he]

/-- **[P1] `lem:spec`(d)** (and X.md §1(ii), "nonincreasing in T"): adjoining columns does not
increase `Q^{(c)}`.  Here `A₂` has the columns of `A₁ = A₂.submatrix id e` and possibly more. -/
lemma QcScore_le_submatrix (hn : 1 ≤ n) (hc : 0 < c) (e : κ₁ → κ₂) (he : Function.Injective e)
    (A₂ : Matrix ι κ₂ ℝ) (Y : ι → ℝ) :
    QcScore n c A₂ Y ≤ QcScore n c (A₂.submatrix id e) Y := by
  rw [QcScore_eq_Jc_min hn hc (A₂.submatrix id e), ← Jc_pad e he]
  exact QcScore_le_Jc hn hc A₂ Y _

/-- **[P1] `lem:spec`(d)**: `M_A ⪯ M_{A'}` when `A'` adjoins columns to `A`. -/
lemma McSmooth_mono_submatrix (hn : 1 ≤ n) (hc : 0 < c) (e : κ₁ → κ₂)
    (he : Function.Injective e) (A₂ : Matrix ι κ₂ ℝ) :
    (McSmooth n c A₂ - McSmooth n c (A₂.submatrix id e)).PosSemidef := by
  refine loewner_of_forms (McSmooth_symm hn hc A₂) (McSmooth_symm hn hc _) fun y => ?_
  rw [dot_McSmooth, dot_McSmooth]
  linarith [QcScore_le_submatrix hn hc e he A₂ y]

/-- **X.md §1(ii)**: `Q^{(c)}` is nondecreasing in `c`. -/
lemma QcScore_mono_c (hn : 1 ≤ n) {c₁ c₂ : ℝ} (h₁ : 0 < c₁) (h : c₁ ≤ c₂)
    (A : Matrix ι κ₁ ℝ) (Y : ι → ℝ) : QcScore n c₁ A Y ≤ QcScore n c₂ A Y := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have h₂ : 0 < c₂ := lt_of_lt_of_le h₁ h
  rw [QcScore_eq_Jc_min hn h₂ A Y]
  refine (QcScore_le_Jc hn h₁ A Y (McMin n c₂ A Y)).trans ?_
  rw [Jc_eq, Jc_eq]
  have h2 := dot_self_nonneg'' (A *ᵥ McMin n c₂ A Y)
  have h3 := dot_self_nonneg'' (McMin n c₂ A Y)
  have hcn : c₁ / n ≤ c₂ / n := div_le_div_of_nonneg_right h hn'.le
  nlinarith [mul_le_mul_of_nonneg_right hcn (add_nonneg h2 h3)]

/-- **X.md §1(ii)**: `M^{(c)}` is nonincreasing in `c`. -/
lemma McSmooth_anti_c (hn : 1 ≤ n) {c₁ c₂ : ℝ} (h₁ : 0 < c₁) (h : c₁ ≤ c₂)
    (A : Matrix ι κ₁ ℝ) : (McSmooth n c₁ A - McSmooth n c₂ A).PosSemidef := by
  have h₂ : 0 < c₂ := lt_of_lt_of_le h₁ h
  refine loewner_of_forms (McSmooth_symm hn h₁ A) (McSmooth_symm hn h₂ A) fun y => ?_
  rw [dot_McSmooth, dot_McSmooth]
  linarith [QcScore_mono_c hn h₁ h A y]

end Mono

section ColumnSubsets

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ] [DecidableEq ι] {n : ℕ} {c : ℝ}

/-- The inclusion `↥S → ↥T` for `S ⊆ T`. -/
def inclSub {S T : Finset κ} (h : S ⊆ T) : S → T := fun s => ⟨s.1, h s.2⟩

lemma inclSub_injective {S T : Finset κ} (h : S ⊆ T) : Function.Injective (inclSub h) :=
  fun _ _ hx => Subtype.ext (congrArg (fun t : T => t.1) hx)

lemma colSub_eq_submatrix (A : Matrix ι κ ℝ) {S T : Finset κ} (h : S ⊆ T) :
    colSub A S = (colSub A T).submatrix id (inclSub h) := rfl

/-- **[P1] `lem:spec`(d)** for column subsets `S ⊆ T` of one design `A`:
`Q^{(c)}_T ≤ Q^{(c)}_S`. -/
lemma QcScore_antitone_cols (hn : 1 ≤ n) (hc : 0 < c) (A : Matrix ι κ ℝ) {S T : Finset κ}
    (h : S ⊆ T) (Y : ι → ℝ) : QcScore n c (colSub A T) Y ≤ QcScore n c (colSub A S) Y := by
  rw [colSub_eq_submatrix A h]
  exact QcScore_le_submatrix hn hc _ (inclSub_injective h) _ Y

/-- **[P1] `lem:spec`(d)** for column subsets `S ⊆ T`: `M^{(c)}_S ⪯ M^{(c)}_T`. -/
lemma McSmooth_mono_cols (hn : 1 ≤ n) (hc : 0 < c) (A : Matrix ι κ ℝ) {S T : Finset κ}
    (h : S ⊆ T) :
    (McSmooth n c (colSub A T) - McSmooth n c (colSub A S)).PosSemidef := by
  rw [colSub_eq_submatrix A h]
  exact McSmooth_mono_submatrix hn hc _ (inclSub_injective h) _

/-- **[P1] `lem:spec`(d)**: `Q_T ≤ Q_S` for `S ⊆ T`. -/
lemma Qscore_antitone_cols (hn : 1 ≤ n) (A : Matrix ι κ ℝ) {S T : Finset κ} (h : S ⊆ T)
    (Y : ι → ℝ) : Qscore n (colSub A T) Y ≤ Qscore n (colSub A S) Y := by
  rw [Qscore_eq_QcScore_one hn, Qscore_eq_QcScore_one hn]
  exact QcScore_antitone_cols hn one_pos A h Y

/-- **[P1] `lem:spec`(d)**: `M_S ⪯ M_T` for `S ⊆ T`. -/
lemma Msmooth_mono_cols (hn : 1 ≤ n) (A : Matrix ι κ ℝ) {S T : Finset κ} (h : S ⊆ T) :
    (Msmooth n (colSub A T) - Msmooth n (colSub A S)).PosSemidef := by
  rw [← McSmooth_one hn, ← McSmooth_one hn]
  exact McSmooth_mono_cols hn one_pos A h

end ColumnSubsets

/-! ## `lem:spec`(c): a lower bound on `λ_min(G)` -/

section SpecC

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ] [DecidableEq ι] {n : ℕ} {c : ℝ}

private lemma split_arith {n c g : ℝ} (hn : 0 < n) (hc : 0 < c) (hg : 0 < g) :
    (1 - n / (n + c * (1 + 1 / g))) ^ 2 + c / n * ((n / (n + c * (1 + 1 / g))) ^ 2 * (1 + 1 / g))
      = c * (1 + 1 / g) / (n + c * (1 + 1 / g)) := by
  have hk : 0 < 1 + 1 / g := by positivity
  have h : 0 < n + c * (1 + 1 / g) := by positivity
  field_simp
  ring

/-- Upper bound for `Q^{(c)}`: if `wᵀGw ≥ g wᵀw` (`g > 0`), then
`Q^{(c)}(Y) ≤ ‖(I-P)Y‖² + (c κ/(n + c κ)) ‖PY‖²`, `κ = 1 + 1/g`. -/
lemma QcScore_le_split (hn : 1 ≤ n) (hc : 0 < c) {g : ℝ} (hg : 0 < g) (A : Matrix ι κ ℝ)
    (hGg : ∀ w : κ → ℝ, g * (w ⬝ᵥ w) ≤ w ⬝ᵥ (Aᵀ * A) *ᵥ w) (Y : ι → ℝ) :
    QcScore n c A Y ≤ (Y - colProj A *ᵥ Y) ⬝ᵥ (Y - colProj A *ᵥ Y)
      + (c * (1 + 1 / g) / (n + c * (1 + 1 / g))) * ((colProj A *ᵥ Y) ⬝ᵥ (colProj A *ᵥ Y)) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  obtain ⟨θ₀, hθ₀⟩ := colProj_mulVec_mem A Y
  set p := colProj A *ᵥ Y with hp
  set t : ℝ := n / (n + c * (1 + 1 / g)) with ht
  have hk : 0 < 1 + 1 / g := by positivity
  have hAθ : A *ᵥ (t • θ₀) = t • p := by rw [mulVec_smul, hθ₀]
  have hJ := QcScore_le_Jc hn hc A Y (t • θ₀)
  rw [Jc_eq, hAθ] at hJ
  have h1 : (Y - t • p) ⬝ᵥ (Y - t • p) = (Y - p) ⬝ᵥ (Y - p) + (1 - t) ^ 2 * (p ⬝ᵥ p) := by
    have := dot_sub_col_eq A Y (t • θ₀)
    rw [hAθ] at this
    rw [this]
    have e : p - t • p = (1 - t) • p := by rw [sub_smul, one_smul]
    rw [e, smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul]; ring
  have h2 : (t • p) ⬝ᵥ (t • p) = t ^ 2 * (p ⬝ᵥ p) := by
    rw [smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul]; ring
  have h3 : (t • θ₀) ⬝ᵥ (t • θ₀) = t ^ 2 * (θ₀ ⬝ᵥ θ₀) := by
    rw [smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul]; ring
  have h4 : θ₀ ⬝ᵥ θ₀ ≤ (p ⬝ᵥ p) / g := by
    have := hGg θ₀
    rw [quad_G, ← hθ₀] at this
    rw [le_div_iff₀ hg]; linarith
  rw [h1, h2, h3] at hJ
  have ht0 : 0 ≤ t := by positivity
  have hcn : 0 < c / n := div_pos hc hn'
  have h5 : t ^ 2 * (θ₀ ⬝ᵥ θ₀) ≤ t ^ 2 * ((p ⬝ᵥ p) / g) :=
    mul_le_mul_of_nonneg_left h4 (sq_nonneg t)
  have h6 : c / n * (t ^ 2 * (p ⬝ᵥ p) + t ^ 2 * (θ₀ ⬝ᵥ θ₀))
      ≤ c / n * (t ^ 2 * (p ⬝ᵥ p) + t ^ 2 * ((p ⬝ᵥ p) / g)) :=
    mul_le_mul_of_nonneg_left (by linarith) hcn.le
  have h7 := split_arith (n := (n : ℝ)) (c := c) hn' hc hg
  rw [← ht] at h7
  have h8 : c / n * (t ^ 2 * (p ⬝ᵥ p) + t ^ 2 * ((p ⬝ᵥ p) / g))
      = c / n * (t ^ 2 * (1 + 1 / g)) * (p ⬝ᵥ p) := by ring
  have h9 : ((1 - t) ^ 2 + c / n * (t ^ 2 * (1 + 1 / g))) * (p ⬝ᵥ p)
      = (c * (1 + 1 / g) / (n + c * (1 + 1 / g))) * (p ⬝ᵥ p) := by rw [h7]
  linarith [h9, h8, h6, hJ]

lemma isHermitian_gram (A : Matrix ι κ ℝ) : (Aᵀ * A).IsHermitian := by
  have h := (Matrix.posSemidef_conjTranspose_mul_self A).isHermitian
  rwa [Matrix.conjTranspose_eq_transpose_of_trivial] at h

private lemma c1_arith (n u : ℝ) (hn : 0 < n) (hu : 0 < u) :
    n / (n + 1) * (1 - u / (n + 1)) ≤ n / (n + (1 + u)) := by
  have h1 : 0 < n + 1 := by linarith
  have h2 : 0 < n + (1 + u) := by linarith
  have : n / (n + (1 + u)) - n / (n + 1) * (1 - u / (n + 1))
      = n * u ^ 2 / ((n + (1 + u)) * (n + 1) ^ 2) := by field_simp; ring
  have h3 : 0 ≤ n * u ^ 2 / ((n + (1 + u)) * (n + 1) ^ 2) := by positivity
  linarith

/-- **[P1] `lem:spec`(c), first claim**: if `wᵀGw ≥ g wᵀw` with `g > 0`, then
`M ⪰ (n/(n+1)) (1 - 1/((n+1) g)) P_A`. -/
lemma Msmooth_ge_proj_of_gram (hn : 1 ≤ n) {g : ℝ} (hg : 0 < g) (A : Matrix ι κ ℝ)
    (hGg : ∀ w : κ → ℝ, g * (w ⬝ᵥ w) ≤ w ⬝ᵥ (Aᵀ * A) *ᵥ w) :
    (Msmooth n A - (((n : ℝ) / (n + 1)) * (1 - 1 / ((n + 1) * g))) • colProj A).PosSemidef := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  refine loewner_of_forms (Msmooth_symm hn A) ?_ fun y => ?_
  · rw [Matrix.transpose_smul, colProj_symm]
  · have h := QcScore_le_split hn (one_pos : (0 : ℝ) < 1) hg A hGg y
    have hM := dot_McSmooth n 1 A y
    rw [McSmooth_one hn] at hM
    have hs := dot_self_split A y
    have hP := dot_colProj A y
    rw [smul_mulVec, dotProduct_smul, smul_eq_mul]
    have hu : 0 < 1 / g := by positivity
    have e1 : (1 : ℝ) * (1 + 1 / g) / (n + 1 * (1 + 1 / g)) = (1 + 1 / g) / (n + (1 + 1 / g)) := by
      simp only [one_mul]
    rw [e1] at h
    have hq := dot_self_nonneg'' (colProj A *ᵥ y)
    have hc1 := c1_arith (n : ℝ) (1 / g) hn' hu
    have e2 : 1 / (((n : ℝ) + 1) * g) = (1 / g) / (n + 1) := by field_simp
    rw [e2]
    have e3 : (1 : ℝ) - (1 + 1 / g) / (n + (1 + 1 / g)) = n / (n + (1 + 1 / g)) := by
      field_simp; ring
    have key : n / (n + (1 + 1 / g)) * (colProj A *ᵥ y ⬝ᵥ colProj A *ᵥ y) ≤ y ⬝ᵥ Msmooth n A *ᵥ y := by
      rw [← e3]
      nlinarith [h, hs, hM]
    rw [hP]
    nlinarith [mul_le_mul_of_nonneg_right hc1 hq, key]

/-- **[P1] `lem:spec`(c), second claim**: if `wᵀGw ≥ g wᵀw` with `g > 0`, then
`I - M ⪯ (I - P_A) + γ P_A`, `γ = (1 + 1/g)/(n+1)`. -/
lemma one_sub_Msmooth_le_of_gram (hn : 1 ≤ n) {g : ℝ} (hg : 0 < g) (A : Matrix ι κ ℝ)
    (hGg : ∀ w : κ → ℝ, g * (w ⬝ᵥ w) ≤ w ⬝ᵥ (Aᵀ * A) *ᵥ w) :
    (((1 - colProj A) + ((1 / ((n : ℝ) + 1)) * (1 + 1 / g)) • colProj A)
      - (1 - Msmooth n A)).PosSemidef := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  refine loewner_of_forms ?_ ?_ fun y => ?_
  · rw [transpose_add, transpose_sub, transpose_one, Matrix.transpose_smul, colProj_symm]
  · rw [transpose_sub, transpose_one, Msmooth_symm hn]
  · have h := QcScore_le_split hn (one_pos : (0 : ℝ) < 1) hg A hGg y
    have hs := dot_self_split A y
    have hP := dot_colProj A y
    have hu : 0 < 1 / g := by positivity
    have e1 : (1 : ℝ) * (1 + 1 / g) / (n + 1 * (1 + 1 / g)) = (1 + 1 / g) / (n + (1 + 1 / g)) := by
      simp only [one_mul]
    rw [e1] at h
    have hq := dot_self_nonneg'' (colProj A *ᵥ y)
    have hγ : (1 + 1 / g) / (n + (1 + 1 / g)) ≤ (1 / ((n : ℝ) + 1)) * (1 + 1 / g) := by
      have : 1 / ((n : ℝ) + 1) * (1 + 1 / g) - (1 + 1 / g) / (n + (1 + 1 / g))
          = (1 / g) * (1 + 1 / g) / (((n : ℝ) + 1) * (n + (1 + 1 / g))) := by field_simp; ring
      have h0 : 0 ≤ (1 / g) * (1 + 1 / g) / (((n : ℝ) + 1) * (n + (1 + 1 / g))) := by positivity
      linarith
    have hM : y ⬝ᵥ (1 - Msmooth n A) *ᵥ y = QcScore n 1 A y := by
      rw [QcScore, McSmooth_one hn]
    rw [hM, add_mulVec, smul_mulVec, dotProduct_add, dotProduct_smul, sub_mulVec, one_mulVec,
      dotProduct_sub, smul_eq_mul, hP]
    nlinarith [mul_le_mul_of_nonneg_right hγ hq, h, hs]

/-- Same, for `g ≤ λ_min(G)` in the sense of `lambdaMin` (nonempty column index). -/
lemma Msmooth_ge_proj_of_lambdaMin [Nonempty κ] (hn : 1 ≤ n) {g : ℝ} (hg : 0 < g)
    (A : Matrix ι κ ℝ) (hl : g ≤ lambdaMin (Aᵀ * A)) :
    (Msmooth n A - (((n : ℝ) / (n + 1)) * (1 - 1 / ((n + 1) * g))) • colProj A).PosSemidef :=
  Msmooth_ge_proj_of_gram hn hg A ((le_lambdaMin_iff (isHermitian_gram A) g).mp hl)

/-- Same, for `g ≤ λ_min(G)` in the sense of `lambdaMin` (nonempty column index). -/
lemma one_sub_Msmooth_le_of_lambdaMin [Nonempty κ] (hn : 1 ≤ n) {g : ℝ} (hg : 0 < g)
    (A : Matrix ι κ ℝ) (hl : g ≤ lambdaMin (Aᵀ * A)) :
    (((1 - colProj A) + ((1 / ((n : ℝ) + 1)) * (1 + 1 / g)) • colProj A)
      - (1 - Msmooth n A)).PosSemidef :=
  one_sub_Msmooth_le_of_gram hn hg A ((le_lambdaMin_iff (isHermitian_gram A) g).mp hl)

end SpecC

end SmcBvs
