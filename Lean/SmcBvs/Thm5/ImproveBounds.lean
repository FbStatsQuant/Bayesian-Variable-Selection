import SmcBvs.Thm5.ScoreInsert
import SmcBvs.Thm5.Design
import SmcBvs.Thm5.Noise
import SmcBvs.Design.BR
import SmcBvs.Cor2G.DetFacts
import SmcBvs.Cor2G.Part1.Tools

/-!
# Theorem 5, Lemma `A7:improve`: the deterministic core (C.4)(b),(e)–(g), (C.5), (C.6), (C.7)

Source: `Manuscript/jrssb_draft/appendix/A7_thm5.tex`, Lemma `A7:improve` (l.438–646): consequences (b), (e),
(f), (g) of the good event (l.516–534), steps (C.5) "Denominator", (C.6) "Numerator", (C.7) "A missing true predictor
with a large signal amplitude" (l.536–578); elementary facts (E1), (E2) (l.353–367).

Everything here is a **deterministic** implication for one data set `D : Data n (tr.p n)` satisfying the conditions
`GoodData tr φ s u ε τ κbar n D` (the good event of (C.4) at one `n`: the design event of `A7:design` with window `u`
and level `ε`, the two noise bounds at threshold `τ`, a non-constant response, A2, A6 in the form
`∑_{S₀} b_j² ≤ κ̄/φ²`) and the numerical conditions `NCond s u φ ε n`.

Notation (paper → Lean).  `X = Xmat D`, `x_j = xIns D j`, `X_S = Aof D S`, `P_S = colProj (Aof D S)`,
`(I − P_S) v = rsd (Aof D S) v`; `μ = muSig tr n D`, `η = etaVec tr n D`, `ỹ = κ y = ytl tr D` (`= μ + η`);
`Q̃_S = QT tr D S`, `Δ̃_j = deltaY D S j ỹ`, `β₀ = beta0 tr D = 2 b₀ κ²`; `r(S) = rS tr D S`;
`α_j = alphaIns tr D S j = h_{S,j}ᵀ μ`; `λ_n` is replaced by its lower bound `lam = φ² − (s+u)ε` (`lamD`), which is
what the paper uses in (C.4)(a), (f) and (C.7a); `c_y = cyD s κbar φ`, `ϱ_n = rhoD c_y lam n`,
`ε_d = epsDd lam n`, `1 − ε₁ = oneMinusEps1 φ s u ε n`.

Main exported results (see the report of worker d4 for the exact list):
* A6 → `∑ b_j² ≤ κ̄/φ²`: `sum_beff_sq_le`.
* (b) `GoodData.mu_sq_le`; (e) `GoodData.ytl_sq_le`, `GoodData.beta0_le`; (f) `lamD_ge_half`, `one_le_g`,
  `epsDd_le`, `rhoD_le`; (g) `ell_ge_half`, `ell_le`, `epsD_le_dim`.
* feasibility `GoodData.insert_mem_Omega`.
* (C.5) `GoodData.denom_le`; (C.6) `GoodData.delta_ge`; (C.7) `GoodData.exists_jstar`, `GoodData.exists_jstar_beta`.
* scaling and the fit gain: `GoodData.fitGain_eq`, `GoodData.fitGain_ge`.

Route inside the steps.  (C.6): instead of the eigen-decomposition of `R_S`, the smoother sandwich
`Msmooth_le_scaled_proj` / `Msmooth_ge_proj_of_gram` gives `0 ⪯ R_S ⪯ P_S/((n+1) g)` (`Rm_nonneg`, `Rm_le`) with
`B_S = I − ((n+1)/n) M` (`Bm_eq`), hence the same bound `‖R_S‖ ≤ ε₀/g`, `g = (n−1) λ`.
(C.7): `j*` maximises `|(G̃ t_M)_j| = d_j |α_j|` as in the paper; (C.7a) is obtained from
`r(S) ≤ ‖t_M‖₁ d_{j*} |α_{j*}|`, `r(S) ≥ (n−1)λ ‖t_M‖₂²`, `d_j ≤ √(n−1)` and `‖t_M‖₂² ≥ min|t_j| ‖t_M‖₁`, which
avoids the `√|M|` step but gives the same displayed bound; (C.7b) as in the paper.
-/

set_option linter.unusedSectionVars false

noncomputable section
open Matrix Finset MeasureTheory

namespace SmcBvs

namespace T5

/-! ## Generic linear algebra -/

section Generic

variable {n : ℕ} {κ : Type*} [Fintype κ] [DecidableEq κ]

/-- `(I − P_A) v`. -/
def rsd (A : Matrix (Fin n) κ ℝ) (v : Fin n → ℝ) : Fin n → ℝ := v - colProj A *ᵥ v

lemma rsd_dot_rsd_le (A : Matrix (Fin n) κ ℝ) (v : Fin n → ℝ) : rsd A v ⬝ᵥ rsd A v ≤ v ⬝ᵥ v := by
  have h := dot_self_split A v
  have h2 := dot_self_nonneg'' (colProj A *ᵥ v)
  unfold rsd
  linarith

lemma proj_dot_le (A : Matrix (Fin n) κ ℝ) (v : Fin n → ℝ) :
    (colProj A *ᵥ v) ⬝ᵥ (colProj A *ᵥ v) ≤ v ⬝ᵥ v := by
  have h := dot_self_split A v
  have h2 := dot_self_nonneg'' (v - colProj A *ᵥ v)
  linarith

/-- `uᵀ(I − P)v = ((I − P)u)ᵀ((I − P)v)`. -/
lemma dot_rsd (A : Matrix (Fin n) κ ℝ) (u v : Fin n → ℝ) : u ⬝ᵥ rsd A v = rsd A u ⬝ᵥ rsd A v := by
  have h1 := colProj_dot_symm A u v
  have h2 : (colProj A *ᵥ u) ⬝ᵥ (colProj A *ᵥ v) = u ⬝ᵥ (colProj A *ᵥ v) := by
    rw [colProj_dot_symm, mulVec_mulVec, colProj_mul_self]
  unfold rsd
  simp only [dotProduct_sub, sub_dotProduct]
  linarith

/-- `((I − P)u)ᵀ v = ((I − P)u)ᵀ((I − P)v)`. -/
lemma rsd_dot (A : Matrix (Fin n) κ ℝ) (u v : Fin n → ℝ) : rsd A u ⬝ᵥ v = rsd A u ⬝ᵥ rsd A v := by
  rw [dotProduct_comm, dot_rsd, dotProduct_comm]

lemma rsd_add (A : Matrix (Fin n) κ ℝ) (u v : Fin n → ℝ) : rsd A (u + v) = rsd A u + rsd A v := by
  unfold rsd
  rw [mulVec_add]
  abel

lemma rsd_smul (A : Matrix (Fin n) κ ℝ) (c : ℝ) (v : Fin n → ℝ) : rsd A (c • v) = c • rsd A v := by
  unfold rsd
  rw [mulVec_smul, smul_sub]

lemma rsd_zero (A : Matrix (Fin n) κ ℝ) : rsd A 0 = 0 := by
  unfold rsd
  rw [mulVec_zero, sub_zero]

lemma rsd_sum (A : Matrix (Fin n) κ ℝ) {ι : Type*} (s : Finset ι) (v : ι → Fin n → ℝ) :
    rsd A (∑ i ∈ s, v i) = ∑ i ∈ s, rsd A (v i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp only [Finset.sum_empty, rsd_zero]
  | insert a s ha ih => rw [Finset.sum_insert ha, Finset.sum_insert ha, rsd_add, ih]

/-- `(I − P_A)(A θ) = 0`. -/
lemma rsd_col (A : Matrix (Fin n) κ ℝ) (θ : κ → ℝ) : rsd A (A *ᵥ θ) = 0 := by
  unfold rsd
  rw [colProj_mulVec_col, sub_self]

/-- A Gram floor `g > 0` makes `AᵀA` nonsingular. -/
lemma det_ne_zero_of_floor {A : Matrix (Fin n) κ ℝ} {g : ℝ} (hg : 0 < g)
    (h : ∀ w : κ → ℝ, g * (w ⬝ᵥ w) ≤ w ⬝ᵥ (Aᵀ * A) *ᵥ w) : (Aᵀ * A).det ≠ 0 := by
  intro hdet
  obtain ⟨v, hv, hGv⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hdet
  have h1 := h v
  rw [hGv, dotProduct_zero] at h1
  have h2 : 0 < v ⬝ᵥ v := dot_self_pos' hv
  nlinarith

/-- `X t = ∑_j t_j x_j`. -/
lemma mulVec_eq_sum_col {p : ℕ} (X : Matrix (Fin n) (Fin p) ℝ) (t : Fin p → ℝ) :
    X *ᵥ t = ∑ j, t j • colVecM X j := by
  funext i
  simp only [mulVec, dotProduct, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, colVecM]
  exact Finset.sum_congr rfl fun j _ => mul_comm _ _

/-- **(E2)** For `t` supported on `M`, `M ∩ S = ∅`, `M ∪ S ⊆ W` and the floor `g` on `W`:
`‖(I − P_S) X t‖² ≥ g ‖t‖²`. -/
lemma resid_floor {p : ℕ} (X : Matrix (Fin n) (Fin p) ℝ) {S M W : Finset (Fin p)} {g : ℝ} (hg : 0 ≤ g)
    (hW : GapSupp X W g) (hMS : Disjoint M S) (hsub : M ∪ S ⊆ W) (t : Fin p → ℝ)
    (ht : ∀ j, j ∉ M → t j = 0) :
    g * (t ⬝ᵥ t) ≤ rsd (colSub X S) (X *ᵥ t) ⬝ᵥ rsd (colSub X S) (X *ᵥ t) := by
  obtain ⟨θ, hθ⟩ := colProj_mulVec_mem (colSub X S) (X *ᵥ t)
  have hinj : Function.Injective (Subtype.val : S → Fin p) := Subtype.val_injective
  set w : Fin p → ℝ := t - padVec (Subtype.val : S → Fin p) θ with hw
  have hpad : ∀ j, j ∉ S → padVec (Subtype.val : S → Fin p) θ j = 0 := fun j hj =>
    padVec_apply_of_notMem θ (by rintro ⟨i, rfl⟩; exact hj i.2)
  have hXw : X *ᵥ w = rsd (colSub X S) (X *ᵥ t) := by
    rw [hw, mulVec_sub, pad_mulVec hinj, rsd, hθ]
    rfl
  have hsupp : ∀ j, j ∉ W → w j = 0 := by
    intro j hj
    have hjM : j ∉ M := fun h => hj (hsub (Finset.mem_union_left _ h))
    have hjS : j ∉ S := fun h => hj (hsub (Finset.mem_union_right _ h))
    rw [hw, Pi.sub_apply, ht j hjM, hpad j hjS, sub_zero]
  have h := hW w hsupp
  have hww : t ⬝ᵥ t ≤ w ⬝ᵥ w := by
    simp only [dotProduct]
    refine Finset.sum_le_sum fun j _ => ?_
    by_cases hjM : j ∈ M
    · have hjS : j ∉ S := Finset.disjoint_left.mp hMS hjM
      rw [hw, Pi.sub_apply, hpad j hjS, sub_zero]
    · rw [hw, Pi.sub_apply, ht j hjM]
      nlinarith [mul_self_nonneg (padVec (Subtype.val : S → Fin p) θ j)]
  rw [hXw] at h
  nlinarith [mul_le_mul_of_nonneg_left hww hg]

/-- **(E2), one column.** `‖(I − P_S) x_j‖² ≥ g` for `j ∉ S`, `S ∪ {j} ⊆ W`. -/
lemma resid_col_floor {p : ℕ} (X : Matrix (Fin n) (Fin p) ℝ) {S W : Finset (Fin p)} {j : Fin p} {g : ℝ}
    (hg : 0 ≤ g) (hW : GapSupp X W g) (hj : j ∉ S) (hsub : insert j S ⊆ W) :
    g ≤ rsd (colSub X S) (colVecM X j) ⬝ᵥ rsd (colSub X S) (colVecM X j) := by
  have h := resid_floor X hg hW (M := {j}) (Finset.disjoint_singleton_left.mpr hj)
    (by rw [← Finset.insert_eq]; exact hsub) (Pi.single j 1)
    (fun k hk => Pi.single_eq_of_ne (Finset.notMem_singleton.mp hk) 1)
  have e : (Pi.single j (1 : ℝ)) ⬝ᵥ Pi.single j 1 = 1 := by simp
  have e2 : X *ᵥ Pi.single j (1 : ℝ) = colVecM X j := by
    rw [Matrix.mulVec_single_one]; rfl
  rw [e, mul_one, e2] at h
  exact h

/-- The matrix `B = I − A (AᵀA + ε₀ I)⁻¹ Aᵀ` (`BIns D S = Bm n (Aof D S)`). -/
def Bm (n : ℕ) (A : Matrix (Fin n) κ ℝ) : Matrix (Fin n) (Fin n) ℝ :=
  1 - A * (Aᵀ * A + eps0 n • (1 : Matrix κ κ ℝ))⁻¹ * Aᵀ

/-- `R = B − (I − P_A)`. -/
def Rm (n : ℕ) (A : Matrix (Fin n) κ ℝ) : Matrix (Fin n) (Fin n) ℝ := Bm n A - (1 - colProj A)

/-- `B = I − ((n+1)/n) M`. -/
lemma Bm_eq (hn : 1 ≤ n) (A : Matrix (Fin n) κ ℝ) :
    Bm n A = 1 - (((n : ℝ) + 1) / n) • Msmooth n A := by
  have hc : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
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
  have e : ((n : ℝ) + 1) / n * (n : ℝ) * ((n : ℝ) + 1)⁻¹ = 1 := by
    field_simp
  unfold Bm Msmooth eps0
  rw [hHinv, Matrix.mul_smul, Matrix.smul_mul, smul_smul, smul_smul, e, one_smul]

lemma Bm_symm (hn : 1 ≤ n) (A : Matrix (Fin n) κ ℝ) : (Bm n A)ᵀ = Bm n A := by
  rw [Bm_eq hn, transpose_sub, transpose_one, Matrix.transpose_smul, Msmooth_symm hn]

lemma Rm_symm (hn : 1 ≤ n) (A : Matrix (Fin n) κ ℝ) : (Rm n A)ᵀ = Rm n A := by
  unfold Rm
  rw [transpose_sub, Bm_symm hn, transpose_sub, transpose_one, colProj_symm]

/-- `vᵀ R v = vᵀ P v − ((n+1)/n) vᵀ M v`. -/
lemma Rm_dot (hn : 1 ≤ n) (A : Matrix (Fin n) κ ℝ) (v : Fin n → ℝ) :
    v ⬝ᵥ Rm n A *ᵥ v
      = v ⬝ᵥ colProj A *ᵥ v - ((n : ℝ) + 1) / n * (v ⬝ᵥ Msmooth n A *ᵥ v) := by
  unfold Rm
  rw [Bm_eq hn]
  simp only [sub_mulVec, one_mulVec, smul_mulVec, dotProduct_sub, dotProduct_smul, smul_eq_mul]
  ring

/-- `R ⪰ 0`. -/
lemma Rm_nonneg (hn : 1 ≤ n) (A : Matrix (Fin n) κ ℝ) (v : Fin n → ℝ) : 0 ≤ v ⬝ᵥ Rm n A *ᵥ v := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  rw [Rm_dot hn]
  have h := forms_of_loewner (Msmooth_le_scaled_proj hn A) v
  rw [smul_mulVec, dotProduct_smul, smul_eq_mul] at h
  have h2 := mul_le_mul_of_nonneg_left h (by positivity : (0 : ℝ) ≤ ((n : ℝ) + 1) / n)
  have e : ((n : ℝ) + 1) / n * ((n : ℝ) / (n + 1) * (v ⬝ᵥ colProj A *ᵥ v)) = v ⬝ᵥ colProj A *ᵥ v := by
    field_simp
  linarith

/-- `R ⪯ P_A/((n+1) g)` under the Gram floor `g`. -/
lemma Rm_le (hn : 1 ≤ n) {g : ℝ} (hg : 0 < g) (A : Matrix (Fin n) κ ℝ)
    (hGg : ∀ w : κ → ℝ, g * (w ⬝ᵥ w) ≤ w ⬝ᵥ (Aᵀ * A) *ᵥ w) (v : Fin n → ℝ) :
    v ⬝ᵥ Rm n A *ᵥ v ≤ 1 / (((n : ℝ) + 1) * g) * ((colProj A *ᵥ v) ⬝ᵥ (colProj A *ᵥ v)) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  rw [Rm_dot hn, ← dot_colProj]
  have h := forms_of_loewner (Msmooth_ge_proj_of_gram hn hg A hGg) v
  rw [smul_mulVec, dotProduct_smul, smul_eq_mul] at h
  have h2 := mul_le_mul_of_nonneg_left h (by positivity : (0 : ℝ) ≤ ((n : ℝ) + 1) / n)
  have e : ((n : ℝ) + 1) / n * ((n : ℝ) / (n + 1) * (1 - 1 / ((n + 1) * g)) * (v ⬝ᵥ colProj A *ᵥ v))
      = v ⬝ᵥ colProj A *ᵥ v - 1 / (((n : ℝ) + 1) * g) * (v ⬝ᵥ colProj A *ᵥ v) := by
    field_simp
  linarith

/-- `|uᵀ R v| ≤ ‖u‖ ‖v‖/((n+1) g)`. -/
lemma Rm_bilin (hn : 1 ≤ n) {g : ℝ} (hg : 0 < g) (A : Matrix (Fin n) κ ℝ)
    (hGg : ∀ w : κ → ℝ, g * (w ⬝ᵥ w) ≤ w ⬝ᵥ (Aᵀ * A) *ᵥ w) (u v : Fin n → ℝ) :
    |u ⬝ᵥ Rm n A *ᵥ v| ≤ 1 / (((n : ℝ) + 1) * g) * (Real.sqrt (u ⬝ᵥ u) * Real.sqrt (v ⬝ᵥ v)) := by
  refine Cor2G.bilin_le_of_quad (Rm_symm hn A) (fun z => ?_) u v
  have h0 := Rm_nonneg hn A z
  have h1 := Rm_le hn hg A hGg z
  have h2 := proj_dot_le A z
  have hc : 0 ≤ 1 / (((n : ℝ) + 1) * g) := by positivity
  rw [abs_of_nonneg h0]
  exact h1.trans (mul_le_mul_of_nonneg_left h2 hc)

/-- `uᵀ B v = ((I−P)u)ᵀ((I−P)v) + uᵀ R v`. -/
lemma Bm_dot (A : Matrix (Fin n) κ ℝ) (u v : Fin n → ℝ) :
    u ⬝ᵥ Bm n A *ᵥ v = rsd A u ⬝ᵥ rsd A v + u ⬝ᵥ Rm n A *ᵥ v := by
  have e : Bm n A = Rm n A + (1 - colProj A) := by unfold Rm; abel
  rw [e, add_mulVec, dotProduct_add, sub_mulVec, one_mulVec]
  rw [show u ⬝ᵥ (v - colProj A *ᵥ v) = u ⬝ᵥ rsd A v from rfl, dot_rsd]
  ring

/-- **(C.5), least-squares part.** With a Gram floor `g ≥ 1` on `A`:
`Q(Y) ≤ ‖(I − P_A) Y‖² + 2 ‖Y‖²/n`. -/
lemma Qscore_le_rsd (hn : 1 ≤ n) {g : ℝ} (hg : 1 ≤ g) (A : Matrix (Fin n) κ ℝ)
    (hGg : ∀ w : κ → ℝ, g * (w ⬝ᵥ w) ≤ w ⬝ᵥ (Aᵀ * A) *ᵥ w) (Y : Fin n → ℝ) :
    Qscore n A Y ≤ rsd A Y ⬝ᵥ rsd A Y + 2 * (Y ⬝ᵥ Y) / n := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  obtain ⟨θ, hθ⟩ := colProj_mulVec_mem A Y
  have hQ := Qscore_le_J hn A Y θ
  have e1 : θ ⬝ᵥ (Aᵀ * A + 1) *ᵥ θ = (A *ᵥ θ) ⬝ᵥ (A *ᵥ θ) + θ ⬝ᵥ θ := by
    rw [add_mulVec, one_mulVec, dotProduct_add, quad_G]
  have hYP : Y - A *ᵥ θ = rsd A Y := by rw [rsd, hθ]
  have hP := proj_dot_le A Y
  rw [hθ] at hP
  have hfl := hGg θ
  rw [quad_G] at hfl
  have hθ0 := dot_self_nonneg'' θ
  have hθθ : θ ⬝ᵥ θ ≤ Y ⬝ᵥ Y := by nlinarith
  rw [e1, hYP] at hQ
  have h2 : ((A *ᵥ θ) ⬝ᵥ (A *ᵥ θ) + θ ⬝ᵥ θ) / n ≤ 2 * (Y ⬝ᵥ Y) / n :=
    div_le_div_of_nonneg_right (by linarith) hn'.le
  linarith

/-- `v/‖v‖ ⬝ w` times `‖v‖` is `v ⬝ w`. -/
lemma dot_eq_sqrt_mul_unitDir (v w : Fin n → ℝ) :
    v ⬝ᵥ w = Real.sqrt (v ⬝ᵥ v) * (unitDir v ⬝ᵥ w) := by
  unfold unitDir
  rw [smul_dotProduct, smul_eq_mul]
  by_cases h : Real.sqrt (v ⬝ᵥ v) = 0
  · have hv : v ⬝ᵥ v = 0 := le_antisymm (Real.sqrt_eq_zero'.mp h) (dot_self_nonneg'' v)
    have : v = 0 := dotProduct_self_eq_zero.mp hv
    subst this
    simp
  · rw [← mul_assoc, mul_inv_cancel₀ h, one_mul]

/-- **(C.5), residual part.** `‖(I−P)(μ+η)‖² ≤ r + 2 √r τ + ‖η‖²` when `|g_Sᵀ η| ≤ τ`,
`g_S = (I−P)μ/‖(I−P)μ‖`, `r = ‖(I−P)μ‖²`. -/
lemma rsd_sq_le (A : Matrix (Fin n) κ ℝ) (μ η : Fin n → ℝ) {τ : ℝ}
    (hτ : |unitDir (rsd A μ) ⬝ᵥ η| ≤ τ) :
    rsd A (μ + η) ⬝ᵥ rsd A (μ + η)
      ≤ rsd A μ ⬝ᵥ rsd A μ + 2 * Real.sqrt (rsd A μ ⬝ᵥ rsd A μ) * τ + η ⬝ᵥ η := by
  rw [rsd_add]
  have h1 : rsd A μ ⬝ᵥ rsd A η = rsd A μ ⬝ᵥ η := (rsd_dot A μ η).symm
  have h2 := dot_eq_sqrt_mul_unitDir (rsd A μ) η
  have h3 := rsd_dot_rsd_le A η
  have h4 : rsd A μ ⬝ᵥ η ≤ Real.sqrt (rsd A μ ⬝ᵥ rsd A μ) * τ := by
    rw [h2]
    exact mul_le_mul_of_nonneg_left ((le_abs_self _).trans hτ) (Real.sqrt_nonneg _)
  have e : (rsd A μ + rsd A η) ⬝ᵥ (rsd A μ + rsd A η)
      = rsd A μ ⬝ᵥ rsd A μ + 2 * (rsd A μ ⬝ᵥ rsd A η) + rsd A η ⬝ᵥ rsd A η := by
    simp only [dotProduct_add, add_dotProduct]
    rw [dotProduct_comm (rsd A η) (rsd A μ)]
    ring
  rw [e, h1]
  linarith

end Generic

/-! ## Scalar facts -/

/-- `ε_d = 4/(n λ²)`. -/
def epsDd (lam : ℝ) (n : ℕ) : ℝ := 4 / ((n : ℝ) * lam ^ 2)

/-- `ϱ_n = √c_y/(λ^{3/2} (n − 1))`. -/
def rhoD (cy lam : ℝ) (n : ℕ) : ℝ := Real.sqrt cy / (lam * Real.sqrt lam * ((n : ℝ) - 1))

/-- `λ = φ² − (s+u) ε`. -/
def lamD (φ : ℝ) (s u : ℕ) (ε : ℝ) : ℝ := φ ^ 2 - ((s : ℝ) + u) * ε

/-- `c_y = 4 s κ̄/φ² + 4`. -/
def cyD (s : ℕ) (κbar φ : ℝ) : ℝ := 4 * s * κbar / φ ^ 2 + 4

/-- `1 − ε₁ = (1 − (s+u)ε/φ²) √(1−ε) √((n−1)/n)`. -/
def oneMinusEps1 (φ : ℝ) (s u : ℕ) (ε : ℝ) (n : ℕ) : ℝ :=
  (1 - ((s : ℝ) + u) * ε / φ ^ 2) * Real.sqrt (1 - ε) * Real.sqrt (((n : ℝ) - 1) / n)

/-- **(C.6), denominator arithmetic.** `(1+1/n)(d² + 1/((n+1)λ)) + 1/n ≤ d²(1 + ε_d)` for `d² ≥ (n−1)λ`,
`0 < λ ≤ 1`, `n ≥ 2`. -/
lemma den_arith {n : ℕ} (hn : 2 ≤ n) {lam d2 : ℝ} (hl : 0 < lam) (hl1 : lam ≤ 1)
    (hd : ((n : ℝ) - 1) * lam ≤ d2) :
    (1 + 1 / (n : ℝ)) * (d2 + 1 / (((n : ℝ) + 1) * lam)) + 1 / n ≤ d2 * (1 + epsDd lam n) := by
  unfold epsDd
  have hn' : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have hnpos : (0 : ℝ) < n := by linarith
  have hd2 : lam ≤ d2 := by nlinarith
  have hl2 : lam ^ 2 ≤ lam := by nlinarith
  have hl3 : d2 * lam ^ 2 ≤ d2 := by
    have : lam ^ 2 ≤ 1 := by nlinarith
    nlinarith
  have hpos : 0 < (n : ℝ) * lam ^ 2 := by positivity
  have e : (1 + 1 / (n : ℝ)) * (d2 + 1 / (((n : ℝ) + 1) * lam)) + 1 / n
      = d2 + (d2 * lam ^ 2 + lam + lam ^ 2) / (n * lam ^ 2) := by
    field_simp
    ring
  have e2 : d2 * (1 + 4 / ((n : ℝ) * lam ^ 2)) = d2 + 4 * d2 / (n * lam ^ 2) := by
    field_simp
  rw [e, e2]
  have h5 : (d2 * lam ^ 2 + lam + lam ^ 2) / (n * lam ^ 2) ≤ 4 * d2 / (n * lam ^ 2) :=
    div_le_div_of_nonneg_right (by linarith) hpos.le
  linarith

/-- **(f)** `ε_d ≤ 16/(n φ⁴)` when `λ ≥ φ²/2 > 0`. -/
lemma epsDd_le {n : ℕ} (hn : 1 ≤ n) {φ lam : ℝ} (hφ : 0 < φ) (hl : φ ^ 2 / 2 ≤ lam) :
    epsDd lam n ≤ 16 / ((n : ℝ) * φ ^ 4) := by
  unfold epsDd
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hlpos : 0 < lam := lt_of_lt_of_le (by positivity) hl
  have hl2 : (φ ^ 2 / 2) ^ 2 ≤ lam ^ 2 := pow_le_pow_left₀ (by positivity) hl 2
  have hφ4 : 0 < φ ^ 4 := by positivity
  rw [div_le_div_iff₀ (mul_pos hn' (pow_pos hlpos 2)) (mul_pos hn' hφ4)]
  nlinarith

/-- **(f)** `ϱ_n ≤ 2^{3/2} √c_y/(φ³ (n−1))` when `λ ≥ φ²/2 > 0`, `n ≥ 2`. -/
lemma rhoD_le {n : ℕ} (hn : 2 ≤ n) {φ lam cy : ℝ} (hφ : 0 < φ) (hl : φ ^ 2 / 2 ≤ lam) :
    rhoD cy lam n ≤ 2 * Real.sqrt 2 * Real.sqrt cy / (φ ^ 3 * ((n : ℝ) - 1)) := by
  unfold rhoD
  have hn' : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have hn1 : (0 : ℝ) < (n : ℝ) - 1 := by linarith
  have hlpos : 0 < lam := lt_of_lt_of_le (by positivity) hl
  have hs2 : 0 < Real.sqrt 2 := by positivity
  have hsl : φ / Real.sqrt 2 ≤ Real.sqrt lam := by
    rw [div_le_iff₀ hs2]
    calc φ = Real.sqrt (φ ^ 2) := (Real.sqrt_sq hφ.le).symm
      _ ≤ Real.sqrt (lam * 2) := Real.sqrt_le_sqrt (by linarith)
      _ = Real.sqrt lam * Real.sqrt 2 := Real.sqrt_mul hlpos.le 2
  have hb : 0 < φ ^ 3 / (2 * Real.sqrt 2) * ((n : ℝ) - 1) := by positivity
  have hab : φ ^ 3 / (2 * Real.sqrt 2) * ((n : ℝ) - 1) ≤ lam * Real.sqrt lam * ((n : ℝ) - 1) := by
    apply mul_le_mul_of_nonneg_right _ hn1.le
    calc φ ^ 3 / (2 * Real.sqrt 2) = (φ ^ 2 / 2) * (φ / Real.sqrt 2) := by
          field_simp
      _ ≤ lam * Real.sqrt lam := mul_le_mul hl hsl (by positivity) hlpos.le
  calc Real.sqrt cy / (lam * Real.sqrt lam * ((n : ℝ) - 1))
      ≤ Real.sqrt cy / (φ ^ 3 / (2 * Real.sqrt 2) * ((n : ℝ) - 1)) :=
        div_le_div_of_nonneg_left (Real.sqrt_nonneg _) hb hab
    _ = 2 * Real.sqrt 2 * Real.sqrt cy / (φ ^ 3 * ((n : ℝ) - 1)) := by
        field_simp

/-- **(g)** `½ log n ≤ ℓ_n = log(p √n)` for `p ≥ 1`. -/
lemma ell_ge_half {n p : ℕ} (hn : 1 ≤ n) (hp : 1 ≤ p) :
    Real.log n / 2 ≤ Real.log ((p : ℝ) * Real.sqrt n) := by
  have hp' : (1 : ℝ) ≤ p := by exact_mod_cast hp
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  rw [Real.log_mul (lt_of_lt_of_le one_pos hp').ne' (Real.sqrt_pos.2 hn').ne', Real.log_sqrt hn'.le]
  have := Real.log_nonneg hp'
  linarith

/-- **(g)** `ℓ_n ≤ (A + ½) log n` for `1 ≤ p ≤ n^A`. -/
lemma ell_le {n p : ℕ} (hn : 1 ≤ n) (hp : 1 ≤ p) {A : ℝ} (hpA : (p : ℝ) ≤ (n : ℝ) ^ A) :
    Real.log ((p : ℝ) * Real.sqrt n) ≤ (A + 1 / 2) * Real.log n := by
  have hp' : (1 : ℝ) ≤ p := by exact_mod_cast hp
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  rw [Real.log_mul (lt_of_lt_of_le one_pos hp').ne' (Real.sqrt_pos.2 hn').ne', Real.log_sqrt hn'.le]
  have h1 := Real.log_le_log (lt_of_lt_of_le one_pos hp') hpA
  rw [Real.log_rpow hn'] at h1
  linarith

/-- **(g)** Under A3, `ε_n ≤ C_D L² √((A+1) log n / n)` (`n ≥ 2`). -/
lemma epsD_le_dim {tr : TruthSeq} {A : ℝ} (hA : Dimension tr A) (L : ℝ) {n : ℕ} (hn : 2 ≤ n) :
    epsD tr L n ≤ CD * L ^ 2 * Real.sqrt ((A + 1) * Real.log n / n) := by
  obtain ⟨hp2, hpA⟩ := hA.bounds n hn
  have hn' : (0 : ℝ) < n := by
    have : (2 : ℝ) ≤ n := by exact_mod_cast hn
    linarith
  have hp' : (0 : ℝ) < tr.p n := by
    have : (2 : ℝ) ≤ tr.p n := by exact_mod_cast hp2
    linarith
  have hlog : logPN tr n ≤ (A + 1) * Real.log n := by
    unfold logPN
    rw [Real.log_mul hp'.ne' hn'.ne']
    have h1 := Real.log_le_log hp' hpA
    rw [Real.log_rpow hn'] at h1
    linarith
  unfold epsD rateD
  have hCD : (0 : ℝ) ≤ CD * L ^ 2 := by unfold CD; positivity
  exact mul_le_mul_of_nonneg_left
    (Real.sqrt_le_sqrt (div_le_div_of_nonneg_right hlog hn'.le)) hCD

/-! ## Data-level objects -/

section DataLevel

variable {n p : ℕ}

lemma Aof_eq_colSub (D : Data n p) (S : Finset (Fin p)) : Aof D S = colSub (Xmat D) S := rfl

lemma xIns_eq_colVecM (D : Data n p) (j : Fin p) : xIns D j = colVecM (Xmat D) j := rfl

lemma BIns_eq_Bm (D : Data n p) (S : Finset (Fin p)) : BIns D S = Bm n (Aof D S) := rfl

/-- `‖x_j‖² ≤ n − 1` (`= n − 1` for a non-constant column, `0` otherwise). -/
lemma xIns_dot_le (hn : 1 ≤ n) (D : Data n p) (j : Fin p) : xIns D j ⬝ᵥ xIns D j ≤ (n : ℝ) - 1 := by
  have hn1 : (0 : ℝ) ≤ (n : ℝ) - 1 := by
    have : (1 : ℝ) ≤ n := by exact_mod_cast hn
    linarith
  by_cases hd : dcol D j = 0
  · have : xIns D j = 0 := by
      funext i
      simp [xIns, Xstd, hd]
    rw [this, dotProduct_zero]
    exact hn1
  · set S2 : ℝ := ∑ i, (xcol D j i - smean (xcol D j)) ^ 2 with hS2def
    have hS2 : 0 ≤ S2 := Finset.sum_nonneg fun i _ => sq_nonneg _
    have hdsq : dcol D j ^ 2 = S2 / ((n : ℝ) - 1) := by
      unfold dcol ssd
      rw [Real.sq_sqrt (div_nonneg hS2 hn1)]
    have hne : S2 / ((n : ℝ) - 1) ≠ 0 := by
      rw [← hdsq]
      exact pow_ne_zero 2 hd
    have hS2ne : S2 ≠ 0 := fun h => hne (by rw [h, zero_div])
    have hsum : xIns D j ⬝ᵥ xIns D j = S2 / dcol D j ^ 2 := by
      simp only [dotProduct, xIns, Xstd, xbar, hS2def]
      rw [Finset.sum_div]
      refine Finset.sum_congr rfl fun i _ => ?_
      ring
    rw [hsum, hdsq, div_div_eq_mul_div, mul_div_cancel_left₀ _ hS2ne]

/-- `Δ` computed from a response `Y`: `(x_jᵀ B_S Y)²/((1+1/n) c_j + 1/n)` (`deltaIns D S j = deltaY D S j (ystd D)`). -/
def deltaY (D : Data n p) (S : Finset (Fin p)) (j : Fin p) (Y : Fin n → ℝ) : ℝ :=
  (xIns D j ⬝ᵥ BIns D S *ᵥ Y) ^ 2 / ((1 + 1 / (n : ℝ)) * cIns D S j + 1 / (n : ℝ))

lemma deltaY_ystd (D : Data n p) (S : Finset (Fin p)) (j : Fin p) : deltaY D S j (ystd D) = deltaIns D S j := rfl

lemma deltaY_smul (D : Data n p) (S : Finset (Fin p)) (j : Fin p) (c : ℝ) (Y : Fin n → ℝ) :
    deltaY D S j (c • Y) = c ^ 2 * deltaY D S j Y := by
  unfold deltaY
  rw [mulVec_smul, dotProduct_smul, smul_eq_mul, mul_pow, mul_div_assoc]

/-- `h_{S,j} = hDir` on a nonsingular `G_S`. -/
lemma hDir_designOf (D : Data n p) (S : Finset (Fin p)) (j : Fin p)
    (hdet : ((Aof D S)ᵀ * Aof D S).det ≠ 0) :
    hDir (designOf D) S j = unitDir (rsd (Aof D S) (xIns D j)) := by
  have h := gramProj_eq_colProj (Aof D S) hdet
  unfold hDir resid
  change unitDir (xIns D j - gramProj (Aof D S) *ᵥ xIns D j) = _
  rw [h]
  rfl

/-- `g_S = gDir` on a nonsingular `G_S`. -/
lemma gDir_designOf (tr : TruthSeq) (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n)))
    (hdet : ((Aof D S)ᵀ * Aof D S).det ≠ 0) :
    gDir tr n (designOf D) S = unitDir (rsd (Aof D S) (muSig tr n D)) := by
  have h := gramProj_eq_colProj (Aof D S) hdet
  unfold gDir resid
  change unitDir (muSig tr n D - gramProj (Aof D S) *ᵥ muSig tr n D) = _
  rw [h]
  rfl

end DataLevel

/-! ## Generic forms of (C.6) and (C.7) -/

section Generic2

/-- `(I − P_S) X t = ∑_{j ∈ M} t_j (I − P_S) x_j` when `t` vanishes off `M ∪ S` (the columns of `S` are
annihilated). -/
lemma rsd_mulVec_eq_sum {n p : ℕ} (X : Matrix (Fin n) (Fin p) ℝ) (S M : Finset (Fin p)) (t : Fin p → ℝ)
    (ht : ∀ j, j ∉ M → j ∉ S → t j = 0) :
    rsd (colSub X S) (X *ᵥ t) = ∑ j ∈ M, t j • rsd (colSub X S) (colVecM X j) := by
  classical
  have hcolS : ∀ j ∈ S, rsd (colSub X S) (colVecM X j) = 0 := by
    intro j hj
    have e : colVecM X j = colSub X S *ᵥ Pi.single (⟨j, hj⟩ : S) 1 := by
      rw [Matrix.mulVec_single_one]
      rfl
    rw [e, rsd_col]
  rw [mulVec_eq_sum_col, rsd_sum]
  simp only [rsd_smul]
  symm
  refine Finset.sum_subset (Finset.subset_univ _) ?_
  intro j _ hjM
  by_cases hjS : j ∈ S
  · rw [hcolS j hjS, smul_zero]
  · rw [ht j hjM hjS, zero_smul]

/-- **(C.7), generic form.** Window floor `(n−1)λ` on `W ⊇ S ∪ S₀`, `t` supported on `S₀`, `M = S₀ \ S ≠ ∅`,
`|S₀| ≤ s`, columns of norm `≤ √(n−1)`. The maximiser `j*` of `|(G̃ t_M)_j| = d_j |α_j|` over `M` satisfies
(C.7a) `|α_{j*}| ≥ √(n−1) λ m` for every lower bound `m` of `|t_j|` on `M`, and (C.7b) `|α_{j*}| ≥ √(λ r/s)`. -/
theorem jstar_generic {n p : ℕ} (hn : 2 ≤ n) (X : Matrix (Fin n) (Fin p) ℝ) {S S0 W : Finset (Fin p)}
    {lam : ℝ} (hlam : 0 < lam) (hW : GapSupp X W (((n : ℝ) - 1) * lam)) (hsub : S ∪ S0 ⊆ W)
    (hcol : ∀ j, colVecM X j ⬝ᵥ colVecM X j ≤ (n : ℝ) - 1) (t : Fin p → ℝ)
    (ht : ∀ j, j ∉ S0 → t j = 0) (hM : (S0 \ S).Nonempty) {s : ℕ} (hs : S0.card ≤ s) :
    ∃ j ∈ S0 \ S,
      (∀ m : ℝ, (∀ k ∈ S0 \ S, m ≤ |t k|) →
        Real.sqrt ((n : ℝ) - 1) * lam * m
          ≤ |unitDir (rsd (colSub X S) (colVecM X j)) ⬝ᵥ (X *ᵥ t)|) ∧
      Real.sqrt (lam * (rsd (colSub X S) (X *ᵥ t) ⬝ᵥ rsd (colSub X S) (X *ᵥ t)) / s)
        ≤ |unitDir (rsd (colSub X S) (colVecM X j)) ⬝ᵥ (X *ᵥ t)| := by
  classical
  have hn' : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have hn1 : (0 : ℝ) < (n : ℝ) - 1 := by linarith
  have hg : 0 < ((n : ℝ) - 1) * lam := mul_pos hn1 hlam
  have hMS : Disjoint (S0 \ S) S := Finset.sdiff_disjoint
  -- (I − P_S) μ = ∑_{M} t_j r_j
  have hνsum : rsd (colSub X S) (X *ᵥ t)
      = ∑ j ∈ S0 \ S, t j • rsd (colSub X S) (colVecM X j) :=
    rsd_mulVec_eq_sum X S (S0 \ S) t
      (fun j hjM hjS => ht j (fun h => hjM (Finset.mem_sdiff.mpr ⟨h, hjS⟩)))
  -- r_jᵀ ν = d_j α_j
  have hrν : ∀ j, rsd (colSub X S) (colVecM X j) ⬝ᵥ rsd (colSub X S) (X *ᵥ t)
      = Real.sqrt (rsd (colSub X S) (colVecM X j) ⬝ᵥ rsd (colSub X S) (colVecM X j))
        * (unitDir (rsd (colSub X S) (colVecM X j)) ⬝ᵥ (X *ᵥ t)) := by
    intro j
    rw [← rsd_dot (colSub X S) (colVecM X j) (X *ᵥ t),
      dot_eq_sqrt_mul_unitDir (rsd (colSub X S) (colVecM X j)) (X *ᵥ t)]
  -- r = ∑_M t_j (r_jᵀ ν)
  have hrsum : rsd (colSub X S) (X *ᵥ t) ⬝ᵥ rsd (colSub X S) (X *ᵥ t)
      = ∑ j ∈ S0 \ S, t j * (rsd (colSub X S) (colVecM X j) ⬝ᵥ rsd (colSub X S) (X *ᵥ t)) := by
    conv_lhs => rw [hνsum]
    rw [sum_dotProduct, ← hνsum]
    simp only [smul_dotProduct, smul_eq_mul]
  obtain ⟨jst, hjst, hmax⟩ := Finset.exists_max_image (S0 \ S)
    (fun j => |rsd (colSub X S) (colVecM X j) ⬝ᵥ rsd (colSub X S) (X *ᵥ t)|) hM
  have hjS : jst ∉ S := (Finset.mem_sdiff.mp hjst).2
  have hjS0 : jst ∈ S0 := (Finset.mem_sdiff.mp hjst).1
  have hdle : Real.sqrt (rsd (colSub X S) (colVecM X jst) ⬝ᵥ rsd (colSub X S) (colVecM X jst))
      ≤ Real.sqrt ((n : ℝ) - 1) :=
    Real.sqrt_le_sqrt ((rsd_dot_rsd_le _ _).trans (hcol jst))
  have hd0 := Real.sqrt_nonneg (rsd (colSub X S) (colVecM X jst) ⬝ᵥ rsd (colSub X S) (colVecM X jst))
  have ha0 := abs_nonneg (unitDir (rsd (colSub X S) (colVecM X jst)) ⬝ᵥ (X *ᵥ t))
  have hT1nn : 0 ≤ ∑ j ∈ S0 \ S, |t j| := Finset.sum_nonneg fun j _ => abs_nonneg _
  have hT2nn : 0 ≤ ∑ j ∈ S0 \ S, t j ^ 2 := Finset.sum_nonneg fun j _ => sq_nonneg _
  have hB : |rsd (colSub X S) (colVecM X jst) ⬝ᵥ rsd (colSub X S) (X *ᵥ t)|
      = Real.sqrt (rsd (colSub X S) (colVecM X jst) ⬝ᵥ rsd (colSub X S) (colVecM X jst))
        * |unitDir (rsd (colSub X S) (colVecM X jst)) ⬝ᵥ (X *ᵥ t)| := by
    rw [hrν, abs_mul, abs_of_nonneg hd0]
  -- r ≤ ‖t_M‖₁ d_{j*} |α_{j*}| ≤ ‖t_M‖₁ √(n−1) |α_{j*}|
  have hr_up : rsd (colSub X S) (X *ᵥ t) ⬝ᵥ rsd (colSub X S) (X *ᵥ t)
      ≤ (∑ j ∈ S0 \ S, |t j|) * (Real.sqrt ((n : ℝ) - 1)
        * |unitDir (rsd (colSub X S) (colVecM X jst)) ⬝ᵥ (X *ᵥ t)|) := by
    rw [hrsum, Finset.sum_mul]
    refine Finset.sum_le_sum fun j hj => ?_
    have hmj : |rsd (colSub X S) (colVecM X j) ⬝ᵥ rsd (colSub X S) (X *ᵥ t)|
        ≤ Real.sqrt ((n : ℝ) - 1) * |unitDir (rsd (colSub X S) (colVecM X jst)) ⬝ᵥ (X *ᵥ t)| :=
      ((hmax j hj).trans_eq hB).trans (mul_le_mul_of_nonneg_right hdle ha0)
    calc t j * (rsd (colSub X S) (colVecM X j) ⬝ᵥ rsd (colSub X S) (X *ᵥ t))
        ≤ |t j * (rsd (colSub X S) (colVecM X j) ⬝ᵥ rsd (colSub X S) (X *ᵥ t))| := le_abs_self _
      _ = |t j| * |rsd (colSub X S) (colVecM X j) ⬝ᵥ rsd (colSub X S) (X *ᵥ t)| := abs_mul _ _
      _ ≤ |t j| * (Real.sqrt ((n : ℝ) - 1)
            * |unitDir (rsd (colSub X S) (colVecM X jst)) ⬝ᵥ (X *ᵥ t)|) :=
          mul_le_mul_of_nonneg_left hmj (abs_nonneg _)
  -- r ≥ (n−1) λ ‖t_M‖₂²  ((E2))
  have ht'0 : ∀ j, j ∉ S0 \ S → (fun k => if k ∈ S0 \ S then t k else 0) j = 0 := fun j hj => by
    exact if_neg hj
  have hνt' : rsd (colSub X S) (X *ᵥ fun k => if k ∈ S0 \ S then t k else 0)
      = rsd (colSub X S) (X *ᵥ t) := by
    rw [rsd_mulVec_eq_sum X S (S0 \ S) _ (fun j hjM _ => ht'0 j hjM), hνsum]
    refine Finset.sum_congr rfl fun j hj => ?_
    simp only [hj, ↓reduceIte]
  have ht't' : (fun k => if k ∈ S0 \ S then t k else 0) ⬝ᵥ (fun k => if k ∈ S0 \ S then t k else 0)
      = ∑ j ∈ S0 \ S, t j ^ 2 := by
    have hsub' : ∑ j ∈ S0 \ S, (if j ∈ S0 \ S then t j else 0) * (if j ∈ S0 \ S then t j else 0)
        = ∑ j, (if j ∈ S0 \ S then t j else 0) * (if j ∈ S0 \ S then t j else 0) := by
      refine Finset.sum_subset (Finset.subset_univ _) ?_
      intro j _ hj
      rw [if_neg hj, mul_zero]
    rw [dotProduct, ← hsub']
    refine Finset.sum_congr rfl fun j hj => ?_
    rw [if_pos hj, sq]
  have hr_low : ((n : ℝ) - 1) * lam * ∑ j ∈ S0 \ S, t j ^ 2
      ≤ rsd (colSub X S) (X *ᵥ t) ⬝ᵥ rsd (colSub X S) (X *ᵥ t) := by
    have h := resid_floor X hg.le hW hMS
      (Finset.union_subset (fun k hk => hsub (Finset.mem_union_right _ (Finset.mem_sdiff.mp hk).1))
        (fun k hk => hsub (Finset.mem_union_left _ hk))) _ ht'0
    rw [hνt', ht't'] at h
    exact h
  refine ⟨jst, hjst, ?_, ?_⟩
  · -- (C.7a)
    intro m hm
    have hmT : m * ∑ j ∈ S0 \ S, |t j| ≤ ∑ j ∈ S0 \ S, t j ^ 2 := by
      rw [Finset.mul_sum]
      refine Finset.sum_le_sum fun k hk => ?_
      have h1 := hm k hk
      have h2 := abs_nonneg (t k)
      rw [← sq_abs]
      nlinarith
    by_cases hT1z : ∑ j ∈ S0 \ S, |t j| = 0
    · obtain ⟨k, hk⟩ := hM
      have hk0 : |t k| = 0 :=
        (Finset.sum_eq_zero_iff_of_nonneg (fun j _ => abs_nonneg (t j))).mp hT1z k hk
      have hm0 : m ≤ 0 := hk0 ▸ hm k hk
      have : Real.sqrt ((n : ℝ) - 1) * lam * m ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos (mul_nonneg (Real.sqrt_nonneg _) hlam.le) hm0
      linarith
    · have hT1p : 0 < ∑ j ∈ S0 \ S, |t j| := lt_of_le_of_ne hT1nn (Ne.symm hT1z)
      have h1 := mul_le_mul_of_nonneg_left hmT hg.le
      have h2 : ((n : ℝ) - 1) * lam * m * ∑ j ∈ S0 \ S, |t j|
          ≤ (Real.sqrt ((n : ℝ) - 1)
            * |unitDir (rsd (colSub X S) (colVecM X jst)) ⬝ᵥ (X *ᵥ t)|) * ∑ j ∈ S0 \ S, |t j| := by
        linarith
      have h3 := le_of_mul_le_mul_right h2 hT1p
      have hsq : Real.sqrt ((n : ℝ) - 1) * Real.sqrt ((n : ℝ) - 1) = (n : ℝ) - 1 :=
        Real.mul_self_sqrt hn1.le
      have hspos : 0 < Real.sqrt ((n : ℝ) - 1) := Real.sqrt_pos.2 hn1
      have h4 : Real.sqrt ((n : ℝ) - 1) * (Real.sqrt ((n : ℝ) - 1) * lam * m)
          ≤ Real.sqrt ((n : ℝ) - 1) * |unitDir (rsd (colSub X S) (colVecM X jst)) ⬝ᵥ (X *ᵥ t)| := by
        rw [← mul_assoc, ← mul_assoc, hsq]
        exact h3
      exact le_of_mul_le_mul_left h4 hspos
  · -- (C.7b)
    have hMc : ((S0 \ S).card : ℝ) ≤ s := by
      exact_mod_cast (Finset.card_le_card Finset.sdiff_subset).trans hs
    have hs1 : (1 : ℝ) ≤ s := by
      have : (1 : ℝ) ≤ ((S0 \ S).card : ℝ) := by exact_mod_cast Finset.card_pos.mpr hM
      linarith
    have hspos : (0 : ℝ) < s := by linarith
    have hCS : (∑ j ∈ S0 \ S, |t j|) ^ 2 ≤ s * ∑ j ∈ S0 \ S, t j ^ 2 := by
      have h := sq_sum_le_card_mul_sum_sq (s := S0 \ S) (f := fun j => |t j|)
      simp only [sq_abs] at h
      exact h.trans (mul_le_mul_of_nonneg_right hMc hT2nn)
    have hr0 := dot_self_nonneg'' (rsd (colSub X S) (X *ᵥ t))
    by_cases hrz : rsd (colSub X S) (X *ᵥ t) ⬝ᵥ rsd (colSub X S) (X *ᵥ t) = 0
    · rw [hrz, mul_zero, zero_div, Real.sqrt_zero]
      exact ha0
    · have hrp := lt_of_le_of_ne hr0 (Ne.symm hrz)
      have hb1 := pow_le_pow_left₀ hr0 hr_up 2
      have hsq : Real.sqrt ((n : ℝ) - 1) ^ 2 = (n : ℝ) - 1 := Real.sq_sqrt hn1.le
      rw [mul_pow, mul_pow, hsq] at hb1
      have e1 := mul_le_mul_of_nonneg_left hb1 hlam.le
      have e2 := mul_le_mul_of_nonneg_right hCS
        (mul_nonneg hn1.le (sq_nonneg (|unitDir (rsd (colSub X S) (colVecM X jst)) ⬝ᵥ (X *ᵥ t)|)))
      have e2' := mul_le_mul_of_nonneg_left e2 hlam.le
      have e3 := mul_le_mul_of_nonneg_left hr_low
        (mul_nonneg hspos.le (sq_nonneg (|unitDir (rsd (colSub X S) (colVecM X jst)) ⬝ᵥ (X *ᵥ t)|)))
      have hb3 : (lam * (rsd (colSub X S) (X *ᵥ t) ⬝ᵥ rsd (colSub X S) (X *ᵥ t)))
            * (rsd (colSub X S) (X *ᵥ t) ⬝ᵥ rsd (colSub X S) (X *ᵥ t))
          ≤ (s * |unitDir (rsd (colSub X S) (colVecM X jst)) ⬝ᵥ (X *ᵥ t)| ^ 2)
            * (rsd (colSub X S) (X *ᵥ t) ⬝ᵥ rsd (colSub X S) (X *ᵥ t)) := by
        nlinarith
      have hb4 := le_of_mul_le_mul_right hb3 hrp
      have hb5 : lam * (rsd (colSub X S) (X *ᵥ t) ⬝ᵥ rsd (colSub X S) (X *ᵥ t)) / s
          ≤ |unitDir (rsd (colSub X S) (colVecM X jst)) ⬝ᵥ (X *ᵥ t)| ^ 2 := by
        rw [div_le_iff₀ hspos]
        linarith
      calc Real.sqrt (lam * (rsd (colSub X S) (X *ᵥ t) ⬝ᵥ rsd (colSub X S) (X *ᵥ t)) / s)
          ≤ Real.sqrt (|unitDir (rsd (colSub X S) (colVecM X jst)) ⬝ᵥ (X *ᵥ t)| ^ 2) :=
            Real.sqrt_le_sqrt hb5
        _ = |unitDir (rsd (colSub X S) (colVecM X jst)) ⬝ᵥ (X *ᵥ t)| := Real.sqrt_sq ha0

/-- **(C.6), generic form.** Gram floor `(n−1)λ` on `A = X_S`, a column `x` with `‖x‖² ≤ n − 1` and
`‖(I − P)x‖² ≥ (n−1)λ`, a response `μ + η` with `‖μ + η‖² ≤ c_y n` and `|h_xᵀ η| ≤ τ`:
`(xᵀ B (μ+η))²/((1+1/n) xᵀBx + 1/n) ≥ (|h_xᵀ μ| − τ − ϱ_n)₊²/(1 + ε_d)`. -/
theorem delta_generic {n : ℕ} {κ : Type*} [Fintype κ] [DecidableEq κ] (hn : 2 ≤ n)
    (A : Matrix (Fin n) κ ℝ) {lam : ℝ} (hlam : 0 < lam)
    (hfl : ∀ w : κ → ℝ, ((n : ℝ) - 1) * lam * (w ⬝ᵥ w) ≤ w ⬝ᵥ (Aᵀ * A) *ᵥ w)
    (x μ η : Fin n → ℝ) (hxx : x ⬝ᵥ x ≤ (n : ℝ) - 1)
    (hd2 : ((n : ℝ) - 1) * lam ≤ rsd A x ⬝ᵥ rsd A x) {τ cy : ℝ} (hcy : 0 ≤ cy)
    (hτ : |unitDir (rsd A x) ⬝ᵥ η| ≤ τ) (hY : (μ + η) ⬝ᵥ (μ + η) ≤ cy * n) :
    max 0 (|unitDir (rsd A x) ⬝ᵥ μ| - τ - rhoD cy lam n) ^ 2 / (1 + epsDd lam n)
      ≤ (x ⬝ᵥ Bm n A *ᵥ (μ + η)) ^ 2 / ((1 + 1 / (n : ℝ)) * (x ⬝ᵥ Bm n A *ᵥ x) + 1 / n) := by
  have hn' : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have hn1 : 1 ≤ n := by omega
  have hnpos : (0 : ℝ) < n := by linarith
  have hn1r : (0 : ℝ) < (n : ℝ) - 1 := by linarith
  have hgpos : 0 < ((n : ℝ) - 1) * lam := mul_pos hn1r hlam
  obtain ⟨d2, hd2e⟩ : ∃ v, rsd A x ⬝ᵥ rsd A x = v := ⟨_, rfl⟩
  rw [hd2e] at hd2
  have hd2le : d2 ≤ (n : ℝ) - 1 := hd2e ▸ (rsd_dot_rsd_le A x).trans hxx
  have hlam1 : lam ≤ 1 := by nlinarith
  have hd2pos : 0 < d2 := lt_of_lt_of_le hgpos hd2
  obtain ⟨d, hde⟩ : ∃ v, Real.sqrt d2 = v := ⟨_, rfl⟩
  have hd0 : 0 < d := hde ▸ Real.sqrt_pos.2 hd2pos
  have hdd : d * d = d2 := hde ▸ Real.mul_self_sqrt hd2pos.le
  -- the denominator
  have hc : x ⬝ᵥ Bm n A *ᵥ x ≤ d2 + 1 / (((n : ℝ) + 1) * lam) := by
    rw [Bm_dot, hd2e]
    have hR := Rm_le hn1 hgpos A hfl x
    have hP := (proj_dot_le A x).trans hxx
    have hk : 1 / (((n : ℝ) + 1) * (((n : ℝ) - 1) * lam))
        * ((colProj A *ᵥ x) ⬝ᵥ (colProj A *ᵥ x)) ≤ 1 / (((n : ℝ) + 1) * lam) := by
      calc 1 / (((n : ℝ) + 1) * (((n : ℝ) - 1) * lam)) * ((colProj A *ᵥ x) ⬝ᵥ (colProj A *ᵥ x))
          ≤ 1 / (((n : ℝ) + 1) * (((n : ℝ) - 1) * lam)) * ((n : ℝ) - 1) :=
            mul_le_mul_of_nonneg_left hP (by positivity)
        _ = 1 / (((n : ℝ) + 1) * lam) := by
            field_simp
    linarith
  have hcnn : 0 ≤ x ⬝ᵥ Bm n A *ᵥ x := by
    rw [Bm_dot]
    have := Rm_nonneg hn1 A x
    have := dot_self_nonneg'' (rsd A x)
    linarith
  have hden_pos : 0 < (1 + 1 / (n : ℝ)) * (x ⬝ᵥ Bm n A *ᵥ x) + 1 / n := by
    have := mul_nonneg (by positivity : (0 : ℝ) ≤ 1 + 1 / (n : ℝ)) hcnn
    have : (0 : ℝ) < 1 / n := by positivity
    linarith
  have hden : (1 + 1 / (n : ℝ)) * (x ⬝ᵥ Bm n A *ᵥ x) + 1 / n ≤ d2 * (1 + epsDd lam n) := by
    have := den_arith hn hlam hlam1 hd2
    have h' : (1 + 1 / (n : ℝ)) * (x ⬝ᵥ Bm n A *ᵥ x)
        ≤ (1 + 1 / (n : ℝ)) * (d2 + 1 / (((n : ℝ) + 1) * lam)) :=
      mul_le_mul_of_nonneg_left hc (by positivity)
    linarith
  -- the numerator
  have hz : x ⬝ᵥ Bm n A *ᵥ (μ + η)
      = d * (unitDir (rsd A x) ⬝ᵥ μ + unitDir (rsd A x) ⬝ᵥ η) + x ⬝ᵥ Rm n A *ᵥ (μ + η) := by
    rw [Bm_dot, ← rsd_dot A x (μ + η), dot_eq_sqrt_mul_unitDir (rsd A x) (μ + η), hd2e, hde,
      dotProduct_add (unitDir (rsd A x)) μ η]
  have hRb : |x ⬝ᵥ Rm n A *ᵥ (μ + η)| ≤ d * rhoD cy lam n := by
    have h := Rm_bilin hn1 hgpos A hfl x (μ + η)
    have hsx : Real.sqrt (x ⬝ᵥ x) ≤ Real.sqrt ((n : ℝ) - 1) := Real.sqrt_le_sqrt hxx
    have hsy : Real.sqrt ((μ + η) ⬝ᵥ (μ + η)) ≤ Real.sqrt (cy * n) := Real.sqrt_le_sqrt hY
    have hsl : 0 < Real.sqrt lam := Real.sqrt_pos.2 hlam
    have hsn1 : 0 < Real.sqrt ((n : ℝ) - 1) := Real.sqrt_pos.2 hn1r
    have hsc : 0 ≤ Real.sqrt cy := Real.sqrt_nonneg _
    have hsn0 : 0 ≤ Real.sqrt (n : ℝ) := Real.sqrt_nonneg _
    have hsn : Real.sqrt n ≤ (n : ℝ) + 1 := by
      have := Real.sqrt_le_sqrt (show (n : ℝ) ≤ ((n : ℝ) + 1) ^ 2 by nlinarith)
      rwa [Real.sqrt_sq (by positivity)] at this
    have hdl : Real.sqrt ((n : ℝ) - 1) * Real.sqrt lam ≤ d := by
      rw [← Real.sqrt_mul hn1r.le, ← hde]
      exact Real.sqrt_le_sqrt hd2
    have stepA : 1 / (((n : ℝ) + 1) * (((n : ℝ) - 1) * lam))
          * (Real.sqrt ((n : ℝ) - 1) * Real.sqrt (cy * n))
        ≤ Real.sqrt ((n : ℝ) - 1) * Real.sqrt cy / (lam * ((n : ℝ) - 1)) := by
      rw [Real.sqrt_mul hcy, one_div_mul_eq_div,
        div_le_div_iff₀ (by positivity) (by positivity)]
      have hq : 0 ≤ Real.sqrt ((n : ℝ) - 1) * Real.sqrt cy * (lam * ((n : ℝ) - 1)) := by positivity
      nlinarith [mul_le_mul_of_nonneg_left hsn hq]
    have stepB : Real.sqrt ((n : ℝ) - 1) * Real.sqrt cy / (lam * ((n : ℝ) - 1)) ≤ d * rhoD cy lam n := by
      unfold rhoD
      have e : Real.sqrt ((n : ℝ) - 1) * Real.sqrt cy / (lam * ((n : ℝ) - 1))
          = (Real.sqrt ((n : ℝ) - 1) * Real.sqrt lam) * Real.sqrt cy
            / (lam * Real.sqrt lam * ((n : ℝ) - 1)) := by
        field_simp
      rw [e, mul_div_assoc']
      exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right hdl hsc) (by positivity)
    calc |x ⬝ᵥ Rm n A *ᵥ (μ + η)|
        ≤ 1 / (((n : ℝ) + 1) * (((n : ℝ) - 1) * lam))
          * (Real.sqrt (x ⬝ᵥ x) * Real.sqrt ((μ + η) ⬝ᵥ (μ + η))) := h
      _ ≤ 1 / (((n : ℝ) + 1) * (((n : ℝ) - 1) * lam))
          * (Real.sqrt ((n : ℝ) - 1) * Real.sqrt (cy * n)) :=
          mul_le_mul_of_nonneg_left (mul_le_mul hsx hsy (Real.sqrt_nonneg _) (Real.sqrt_nonneg _))
            (by positivity)
      _ ≤ Real.sqrt ((n : ℝ) - 1) * Real.sqrt cy / (lam * ((n : ℝ) - 1)) := stepA
      _ ≤ d * rhoD cy lam n := stepB
  -- d (|α| − τ − ϱ)₊ ≤ |z|
  have hza : d * max 0 (|unitDir (rsd A x) ⬝ᵥ μ| - τ - rhoD cy lam n)
      ≤ |x ⬝ᵥ Bm n A *ᵥ (μ + η)| := by
    rcases le_total (|unitDir (rsd A x) ⬝ᵥ μ| - τ - rhoD cy lam n) 0 with h | h
    · rw [max_eq_left h, mul_zero]
      exact abs_nonneg _
    · rw [max_eq_right h]
      have h2 : |unitDir (rsd A x) ⬝ᵥ μ|
          ≤ |unitDir (rsd A x) ⬝ᵥ μ + unitDir (rsd A x) ⬝ᵥ η| + |unitDir (rsd A x) ⬝ᵥ η| := by
        have := abs_add_le (unitDir (rsd A x) ⬝ᵥ μ + unitDir (rsd A x) ⬝ᵥ η)
          (-(unitDir (rsd A x) ⬝ᵥ η))
        rwa [add_neg_cancel_right, abs_neg] at this
      have h3 : |d * (unitDir (rsd A x) ⬝ᵥ μ + unitDir (rsd A x) ⬝ᵥ η)|
          ≤ |x ⬝ᵥ Bm n A *ᵥ (μ + η)| + |x ⬝ᵥ Rm n A *ᵥ (μ + η)| := by
        have := abs_add_le (x ⬝ᵥ Bm n A *ᵥ (μ + η)) (-(x ⬝ᵥ Rm n A *ᵥ (μ + η)))
        rwa [hz, add_neg_cancel_right, abs_neg, ← hz] at this
      rw [abs_mul, abs_of_pos hd0] at h3
      have h4 := mul_le_mul_of_nonneg_left (show |unitDir (rsd A x) ⬝ᵥ μ| - τ
          ≤ |unitDir (rsd A x) ⬝ᵥ μ + unitDir (rsd A x) ⬝ᵥ η| by linarith) hd0.le
      nlinarith
  have hz2 : d2 * max 0 (|unitDir (rsd A x) ⬝ᵥ μ| - τ - rhoD cy lam n) ^ 2
      ≤ (x ⬝ᵥ Bm n A *ᵥ (μ + η)) ^ 2 := by
    have := pow_le_pow_left₀ (mul_nonneg hd0.le (le_max_left _ _)) hza 2
    rw [mul_pow, sq_abs, sq, hdd] at this
    exact this
  have hεd : 0 ≤ epsDd lam n := by unfold epsDd; positivity
  have hnum : 0 ≤ d2 * max 0 (|unitDir (rsd A x) ⬝ᵥ μ| - τ - rhoD cy lam n) ^ 2 :=
    mul_nonneg hd2pos.le (sq_nonneg _)
  calc max 0 (|unitDir (rsd A x) ⬝ᵥ μ| - τ - rhoD cy lam n) ^ 2 / (1 + epsDd lam n)
      = d2 * max 0 (|unitDir (rsd A x) ⬝ᵥ μ| - τ - rhoD cy lam n) ^ 2 / (d2 * (1 + epsDd lam n)) := by
        rw [mul_div_mul_left _ _ hd2pos.ne']
    _ ≤ d2 * max 0 (|unitDir (rsd A x) ⬝ᵥ μ| - τ - rhoD cy lam n) ^ 2
          / ((1 + 1 / (n : ℝ)) * (x ⬝ᵥ Bm n A *ᵥ x) + 1 / n) :=
        div_le_div_of_nonneg_left hnum hden_pos hden
    _ ≤ (x ⬝ᵥ Bm n A *ᵥ (μ + η)) ^ 2 / ((1 + 1 / (n : ℝ)) * (x ⬝ᵥ Bm n A *ᵥ x) + 1 / n) :=
        div_le_div_of_nonneg_right hz2 hden_pos.le

end Generic2

/-! ## A6 in the form `∑_{S₀} b_j² ≤ κ̄/φ²` ((C.4)(b), first sentence) -/

/-- **(b), first step.** A6 (`Var(xᵀβ*) ≤ κ̄ σ*²`) and the population floor `φ²` at `J = ∅`
(`λ_min Corr(x_{S₀}) ≥ φ²`) give `∑_{j ∈ S₀} b_j² ≤ κ̄/φ²`. -/
theorem sum_beff_sq_le (tr : TruthSeq) {κbar φ : ℝ} (n : ℕ) (hSNR : BoundedSNR tr κbar)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) (hvar : ∀ j, 0 < tr.var n j)
    (hσ : 0 < tr.σ n) (hφ : 0 < φ) (hκ : 0 ≤ κbar) (hne : (tr.S0 n).Nonempty)
    (hfl : φ ^ 2 ≤ lambdaMin (corrMat tr n (tr.S0 n))) :
    ∑ j ∈ tr.S0 n, tr.beff n j ^ 2 ≤ κbar / φ ^ 2 := by
  classical
  have hκσ : 0 ≤ κbar * tr.σ n ^ 2 := by positivity
  have hV := sigVar_le hSNR n hL2 hκσ
  have hv : ∀ j, 0 < colVar (tr.Px n) j := hvar
  have hsig : sigVar tr n
      = wSig (tr.Px n) (tr.β n) ⬝ᵥ Gam (tr.Px n) *ᵥ wSig (tr.Px n) (tr.β n) :=
    variance_signal hL2 hv (tr.β n)
  have hΓ : (Gam (tr.Px n)).IsHermitian := Matrix.isHermitian_iff_isSymm.mpr Gam_symm
  have hsupp : ∀ j, j ∉ tr.S0 n → wSig (tr.Px n) (tr.β n) j = 0 := by
    intro j hj
    have : tr.β n j = 0 := by
      by_contra h
      exact hj (Finset.mem_filter.mpr ⟨Finset.mem_univ _, h⟩)
    simp [wSig, this]
  have hR := rayleigh_supp (Gam (tr.Px n)) hΓ hne (g := φ ^ 2) hfl (wSig (tr.Px n) (tr.β n)) hsupp
  have hsub : ∑ j ∈ tr.S0 n, wSig (tr.Px n) (tr.β n) j * wSig (tr.Px n) (tr.β n) j / tr.σ n ^ 2
      = ∑ j, wSig (tr.Px n) (tr.β n) j * wSig (tr.Px n) (tr.β n) j / tr.σ n ^ 2 := by
    refine Finset.sum_subset (Finset.subset_univ _) ?_
    intro j _ hj
    rw [hsupp j hj, zero_mul, zero_div]
  have hsum : ∑ j ∈ tr.S0 n, tr.beff n j ^ 2
      = (wSig (tr.Px n) (tr.β n) ⬝ᵥ wSig (tr.Px n) (tr.β n)) / tr.σ n ^ 2 := by
    rw [dotProduct, Finset.sum_div, ← hsub]
    refine Finset.sum_congr rfl fun j _ => ?_
    have e : tr.sd n j = Real.sqrt (colVar (tr.Px n) j) := rfl
    simp only [TruthSeq.beff, wSig, e]
    rw [div_pow, mul_pow, sq_abs]
    ring
  rw [hsum, div_le_div_iff₀ (pow_pos hσ 2) (pow_pos hφ 2)]
  linarith [hR, hV, hsig]

/-! ## The good data sets and the numerical conditions -/

/-- `ỹ = κ y`. -/
def ytl (tr : TruthSeq) {n : ℕ} (D : Data n (tr.p n)) : Fin n → ℝ := kappa tr n D • ystd D

/-- `Q̃_S`, the score of `ỹ`. -/
def QT (tr : TruthSeq) {n : ℕ} (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) : ℝ :=
  Qscore n (Aof D S) (ytl tr D)

/-- `β₀ = 2 b₀ κ²`. -/
def beta0 (tr : TruthSeq) {n : ℕ} (D : Data n (tr.p n)) : ℝ := 2 * b0 * kappa tr n D ^ 2

/-- `r(S) = ‖(I − P_S) μ‖²`. -/
def rS (tr : TruthSeq) {n : ℕ} (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) : ℝ :=
  rsd (Aof D S) (muSig tr n D) ⬝ᵥ rsd (Aof D S) (muSig tr n D)

/-- `α_j = h_{S,j}ᵀ μ`. -/
def alphaIns (tr : TruthSeq) {n : ℕ} (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) (j : Fin (tr.p n)) : ℝ :=
  unitDir (rsd (Aof D S) (xIns D j)) ⬝ᵥ muSig tr n D

/-- **The good event at one `n`** ((C.4)(a),(c),(d), with the standing conditions). -/
structure GoodData (tr : TruthSeq) (φ : ℝ) (s u : ℕ) (ε τ κbar : ℝ) (n : ℕ) (D : Data n (tr.p n)) : Prop where
  /-- (a) the design event of `A7:design`, window `u`, level `ε` -/
  design : D ∈ designEvent tr φ s u ε n
  /-- (c) `‖η‖² ≤ n + √n log n` -/
  eta_sq : etaVec tr n D ⬝ᵥ etaVec tr n D ≤ (n : ℝ) + Real.sqrt n * Real.log n
  /-- (d) the noise directions -/
  dirs : ∀ q ∈ Qidx (tr.S0 n) u, |hDir (designOf D) q.1 q.2 ⬝ᵥ etaVec tr n D| ≤ τ ∧
    |gDir tr n (designOf D) q.1 ⬝ᵥ etaVec tr n D| ≤ τ
  /-- non-constant response -/
  sy_ne : sy D ≠ 0
  /-- `σ* > 0` -/
  σ_pos : 0 < tr.σ n
  /-- A2 -/
  card_le : (tr.S0 n).card ≤ s
  /-- `1 ≤ s₀` -/
  one_le_card : 1 ≤ (tr.S0 n).card
  /-- A6 with the floor at `J = ∅` (`sum_beff_sq_le`) -/
  snr : ∑ j ∈ tr.S0 n, tr.beff n j ^ 2 ≤ κbar / φ ^ 2
  /-- `φ > 0` -/
  φ_pos : 0 < φ

/-- **The numerical conditions on `n`** used by (b), (e), (f), (C.5)–(C.7) and the feasibility of additions:
the inequalities of (C.4)–(C.9) "for `n ≥ n_C`" that do not involve `τ_n`, `ℓ_n` (the others are in `Imp.Tests`). -/
def NCond (s u : ℕ) (φ ε : ℝ) (n : ℕ) : Prop :=
  3 ≤ n ∧ ε ≤ 1 / 2 ∧ ((s : ℝ) + u) * ε ≤ φ ^ 2 / 2 ∧ 2 * (s + u) ≤ n ∧
    Real.log n ≤ Real.sqrt n ∧ 1 ≤ ((n : ℝ) - 1) * (φ ^ 2 / 2)

/-- **(f)** `λ ≥ φ²/2`. -/
lemma lamD_ge_half {s u : ℕ} {φ ε : ℝ} {n : ℕ} (hN : NCond s u φ ε n) : φ ^ 2 / 2 ≤ lamD φ s u ε := by
  unfold lamD
  obtain ⟨-, -, h3, -⟩ := hN
  linarith

/-- **(f)** `(n − 1) λ ≥ 1`. -/
lemma one_le_g {s u : ℕ} {φ ε : ℝ} {n : ℕ} (hN : NCond s u φ ε n) : 1 ≤ ((n : ℝ) - 1) * lamD φ s u ε := by
  have h := lamD_ge_half hN
  obtain ⟨h1, -, -, -, -, h6⟩ := hN
  have hn1 : (0 : ℝ) ≤ (n : ℝ) - 1 := by
    have : (3 : ℝ) ≤ n := by exact_mod_cast h1
    linarith
  nlinarith [mul_le_mul_of_nonneg_left h hn1]

namespace GoodData

variable {tr : TruthSeq} {φ : ℝ} {s u : ℕ} {ε τ κbar : ℝ} {n : ℕ} {D : Data n (tr.p n)}

lemma ratio_ge (hG : GoodData tr φ s u ε τ κbar n D) (j : Fin (tr.p n)) :
    1 - ε ≤ dcol D j ^ 2 / tr.var n j := (designEvent_ratio hG.design j).1

lemma ratio_le (hG : GoodData tr φ s u ε τ κbar n D) (j : Fin (tr.p n)) :
    dcol D j ^ 2 / tr.var n j ≤ 1 + ε := (designEvent_ratio hG.design j).2

lemma eps_nonneg (hG : GoodData tr φ s u ε τ κbar n D) : 0 ≤ ε := by
  obtain ⟨j, -⟩ := Finset.card_pos.mp (lt_of_lt_of_le one_pos hG.one_le_card)
  linarith [hG.ratio_ge j, hG.ratio_le j]

lemma var_ne (hG : GoodData tr φ s u ε τ κbar n D) (hε : ε < 1) (j : Fin (tr.p n)) : tr.var n j ≠ 0 := by
  intro h0
  have h := hG.ratio_ge j
  rw [h0, div_zero] at h
  linarith

lemma dcol_ne (hG : GoodData tr φ s u ε τ κbar n D) (hε : ε < 1) (j : Fin (tr.p n)) : dcol D j ≠ 0 := by
  intro h0
  have h := hG.ratio_ge j
  rw [h0, zero_pow two_ne_zero, zero_div] at h
  linarith

lemma kappa_ne (hG : GoodData tr φ s u ε τ κbar n D) : kappa tr n D ≠ 0 := by
  unfold kappa
  exact div_ne_zero hG.sy_ne hG.σ_pos.ne'

/-- (C.3) `ỹ = μ + η`. -/
lemma ytl_eq (hG : GoodData tr φ s u ε τ κbar n D) (hn : 1 ≤ n) (hε : ε < 1) :
    ytl tr D = muSig tr n D + etaVec tr n D := by
  unfold ytl
  exact kappa_smul_ystd tr n hn hG.σ_pos.ne' D (fun j _ => hG.dcol_ne hε j)

/-- `t_j² ≥ b_j² (1 − ε)`. -/
lemma tCoef_sq_ge (hG : GoodData tr φ s u ε τ κbar n D) (hε : ε < 1) (j : Fin (tr.p n)) :
    tr.beff n j ^ 2 * (1 - ε) ≤ tCoef tr n D j ^ 2 := by
  rw [tCoef_sq tr n hG.σ_pos.ne' D j (hG.var_ne hε j), mul_div_assoc]
  exact mul_le_mul_of_nonneg_left (hG.ratio_ge j) (sq_nonneg _)

/-- `t_j² ≤ b_j² (1 + ε)`. -/
lemma tCoef_sq_le (hG : GoodData tr φ s u ε τ κbar n D) (hε : ε < 1) (j : Fin (tr.p n)) :
    tCoef tr n D j ^ 2 ≤ tr.beff n j ^ 2 * (1 + ε) := by
  rw [tCoef_sq tr n hG.σ_pos.ne' D j (hG.var_ne hε j), mul_div_assoc]
  exact mul_le_mul_of_nonneg_left (hG.ratio_le j) (sq_nonneg _)

/-- The window floor in the `GapSupp` form, `g = (n − 1) λ`. -/
lemma gapSupp (hG : GoodData tr φ s u ε τ κbar n D) (hn : 2 ≤ n) {J : Finset (Fin (tr.p n))}
    (hJ : Disjoint J (tr.S0 n)) (hJu : J.card ≤ u) :
    GapSupp (Xmat D) (tr.S0 n ∪ J) (((n : ℝ) - 1) * lamD φ s u ε) := by
  obtain ⟨j0, hj0⟩ := Finset.card_pos.mp (lt_of_lt_of_le one_pos hG.one_le_card)
  have hne : (tr.S0 n ∪ J).Nonempty := ⟨j0, Finset.mem_union_left _ hj0⟩
  have h := designEvent_gram_floor hn hG.design hJ hJu hne
  rw [gram_eq_Aof] at h
  exact gapSupp_of_lambdaMin (Xmat D) hne h

/-- **(b)** `‖μ‖² ≤ 2 s κ̄ n/φ²`. -/
theorem mu_sq_le (hG : GoodData tr φ s u ε τ κbar n D) (hn : 2 ≤ n) (hε : ε < 1) :
    muSig tr n D ⬝ᵥ muSig tr n D ≤ 2 * s * κbar * n / φ ^ 2 := by
  classical
  have hφ2 : 0 < φ ^ 2 := pow_pos hG.φ_pos 2
  have hn1 : (0 : ℝ) ≤ (n : ℝ) - 1 := by
    have : (2 : ℝ) ≤ n := by exact_mod_cast hn
    linarith
  have ht0 : ∀ j, j ∉ tr.S0 n → tCoef tr n D j = 0 := fun j hj => tCoef_eq_zero_of_not_mem tr n D hj
  have hμ : ∀ i, muSig tr n D i = ∑ j ∈ tr.S0 n, Xmat D i j * tCoef tr n D j := by
    intro i
    simp only [muSig, mulVec, dotProduct]
    refine (Finset.sum_subset (Finset.subset_univ _) ?_).symm
    intro j _ hj
    rw [ht0 j hj, mul_zero]
  have hcol : ∀ j, ∑ i, Xmat D i j ^ 2 ≤ (n : ℝ) - 1 := by
    intro j
    have h := xIns_dot_le (by omega) D j
    simp only [dotProduct, xIns] at h
    simpa only [sq, Xmat, Matrix.of_apply] using h
  have hstep : ∀ i, muSig tr n D i ^ 2
      ≤ ((tr.S0 n).card : ℝ) * ∑ j ∈ tr.S0 n, Xmat D i j ^ 2 * tCoef tr n D j ^ 2 := by
    intro i
    rw [hμ i]
    have h := sq_sum_le_card_mul_sum_sq (s := tr.S0 n) (f := fun j => Xmat D i j * tCoef tr n D j)
    simpa only [mul_pow] using h
  have htsum : ∑ j ∈ tr.S0 n, tCoef tr n D j ^ 2 ≤ 2 * (κbar / φ ^ 2) := by
    have h0 : 0 ≤ ∑ j ∈ tr.S0 n, tr.beff n j ^ 2 := Finset.sum_nonneg fun j _ => sq_nonneg _
    have h1 := hG.snr
    have he := hG.eps_nonneg
    calc ∑ j ∈ tr.S0 n, tCoef tr n D j ^ 2 ≤ ∑ j ∈ tr.S0 n, tr.beff n j ^ 2 * (1 + ε) :=
          Finset.sum_le_sum fun j _ => hG.tCoef_sq_le hε j
      _ = (1 + ε) * ∑ j ∈ tr.S0 n, tr.beff n j ^ 2 := by
          rw [Finset.mul_sum]
          exact Finset.sum_congr rfl fun j _ => by ring
      _ ≤ 2 * (κbar / φ ^ 2) := by nlinarith
  have hdot : muSig tr n D ⬝ᵥ muSig tr n D = ∑ i, muSig tr n D i ^ 2 := by
    simp only [dotProduct, sq]
  have hswap : ∑ i, ∑ j ∈ tr.S0 n, Xmat D i j ^ 2 * tCoef tr n D j ^ 2
      = ∑ j ∈ tr.S0 n, tCoef tr n D j ^ 2 * ∑ i, Xmat D i j ^ 2 := by
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun i _ => by ring
  have hb : ∑ j ∈ tr.S0 n, tCoef tr n D j ^ 2 * ∑ i, Xmat D i j ^ 2
      ≤ ∑ j ∈ tr.S0 n, tCoef tr n D j ^ 2 * ((n : ℝ) - 1) :=
    Finset.sum_le_sum fun j _ => mul_le_mul_of_nonneg_left (hcol j) (sq_nonneg _)
  have hc : ((tr.S0 n).card : ℝ) ≤ s := by exact_mod_cast hG.card_le
  have h2 : 0 ≤ ∑ j ∈ tr.S0 n, tCoef tr n D j ^ 2 := Finset.sum_nonneg fun j _ => sq_nonneg _
  have h1 : ((tr.S0 n).card : ℝ) * ((n : ℝ) - 1) ≤ s * n :=
    mul_le_mul hc (by linarith) hn1 (Nat.cast_nonneg _)
  calc muSig tr n D ⬝ᵥ muSig tr n D = ∑ i, muSig tr n D i ^ 2 := hdot
    _ ≤ ∑ i, ((tr.S0 n).card : ℝ) * ∑ j ∈ tr.S0 n, Xmat D i j ^ 2 * tCoef tr n D j ^ 2 :=
        Finset.sum_le_sum fun i _ => hstep i
    _ = ((tr.S0 n).card : ℝ) * ∑ j ∈ tr.S0 n, tCoef tr n D j ^ 2 * ∑ i, Xmat D i j ^ 2 := by
        rw [← Finset.mul_sum, hswap]
    _ ≤ ((tr.S0 n).card : ℝ) * ∑ j ∈ tr.S0 n, tCoef tr n D j ^ 2 * ((n : ℝ) - 1) :=
        mul_le_mul_of_nonneg_left hb (Nat.cast_nonneg _)
    _ = ((tr.S0 n).card : ℝ) * ((n : ℝ) - 1) * ∑ j ∈ tr.S0 n, tCoef tr n D j ^ 2 := by
        rw [← Finset.sum_mul]
        ring
    _ ≤ s * n * ∑ j ∈ tr.S0 n, tCoef tr n D j ^ 2 := mul_le_mul_of_nonneg_right h1 h2
    _ ≤ s * n * (2 * (κbar / φ ^ 2)) := mul_le_mul_of_nonneg_left htsum (by positivity)
    _ = 2 * s * κbar * n / φ ^ 2 := by ring

lemma cyD_pos (hG : GoodData tr φ s u ε τ κbar n D) : 0 < cyD s κbar φ := by
  unfold cyD
  have hκ : 0 ≤ κbar / φ ^ 2 := le_trans (Finset.sum_nonneg fun j _ => sq_nonneg _) hG.snr
  have e : 4 * (s : ℝ) * κbar / φ ^ 2 = 4 * s * (κbar / φ ^ 2) := by ring
  rw [e]
  have := mul_nonneg (by positivity : (0 : ℝ) ≤ 4 * s) hκ
  linarith

/-- **(e)** `‖ỹ‖² ≤ c_y n`. -/
theorem ytl_sq_le (hG : GoodData tr φ s u ε τ κbar n D) (hN : NCond s u φ ε n) :
    ytl tr D ⬝ᵥ ytl tr D ≤ cyD s κbar φ * n := by
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := hN
  have hn2 : 2 ≤ n := by omega
  have hε1 : ε < 1 := by linarith
  have hμ := hG.mu_sq_le hn2 hε1
  have hη := hG.eta_sq
  rw [hG.ytl_eq (by omega) hε1]
  have hc := dotProduct_comm (etaVec tr n D) (muSig tr n D)
  have hpar : (muSig tr n D + etaVec tr n D) ⬝ᵥ (muSig tr n D + etaVec tr n D)
      ≤ 2 * (muSig tr n D ⬝ᵥ muSig tr n D) + 2 * (etaVec tr n D ⬝ᵥ etaVec tr n D) := by
    have := dot_self_nonneg'' (muSig tr n D - etaVec tr n D)
    simp only [dotProduct_add, add_dotProduct, dotProduct_sub, sub_dotProduct] at this ⊢
    linarith
  have hsq : Real.sqrt n * Real.log n ≤ n := by
    have hs := Real.sqrt_nonneg (n : ℝ)
    have : Real.sqrt n * Real.sqrt n = n := Real.mul_self_sqrt (Nat.cast_nonneg n)
    nlinarith [mul_le_mul_of_nonneg_left h5 hs]
  have e : cyD s κbar φ * n = 2 * (2 * s * κbar * n / φ ^ 2) + 4 * n := by
    unfold cyD
    ring
  rw [e]
  linarith

/-- **(e)** `β₀ ≤ 0.04 c_y`. -/
theorem beta0_le (hG : GoodData tr φ s u ε τ κbar n D) (hN : NCond s u φ ε n) :
    beta0 tr D ≤ 0.04 * cyD s κbar φ := by
  have hy := hG.ytl_sq_le hN
  have hcy := hG.cyD_pos
  obtain ⟨h1, -, -, -, -, -⟩ := hN
  have hn3 : (3 : ℝ) ≤ n := by exact_mod_cast h1
  unfold ytl at hy
  rw [ytilde_dot tr n (by omega) D] at hy
  have hk : kappa tr n D ^ 2 ≤ 2 * cyD s κbar φ := by
    by_contra hc
    have hc := lt_of_not_ge hc
    nlinarith [mul_lt_mul_of_pos_right hc (by linarith : (0 : ℝ) < n - 1)]
  unfold beta0 b0
  linarith

/-- **Feasibility.** Every addition `S ∪ {j}`, `j ∈ S₀ \ S`, stays in `Ω` (`n ≥ 2(s+u)`, all columns
retained). -/
theorem insert_mem_Omega (hG : GoodData tr φ s u ε τ κbar n D) (hN : NCond s u φ ε n)
    {S : Finset (Fin (tr.p n))} (hSu : (S \ tr.S0 n).card ≤ u) {j : Fin (tr.p n)} (hj : j ∈ tr.S0 n)
    (hjS : j ∉ S) : insert j S ∈ Omega D := by
  have hone := hG.one_le_card
  have hs := hG.card_le
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := hN
  have hε1 : ε < 1 := by linarith
  unfold Omega
  rw [Finset.mem_filter, Finset.mem_powerset, designEvent_retained hG.design hε1,
    designEvent_pret hG.design hε1]
  refine ⟨Finset.subset_univ _, ?_⟩
  unfold capK
  rw [Finset.card_insert_of_notMem hjS]
  have hp := Finset.card_le_univ (insert j S)
  rw [Finset.card_insert_of_notMem hjS, Fintype.card_fin] at hp
  have e1 := Finset.card_inter_add_card_sdiff S (tr.S0 n)
  have h2' : S ∩ tr.S0 n ⊆ (tr.S0 n).erase j := fun k hk =>
    Finset.mem_erase.mpr ⟨fun h => hjS (h ▸ (Finset.mem_inter.mp hk).1), (Finset.mem_inter.mp hk).2⟩
  have h3' := Finset.card_le_card h2'
  rw [Finset.card_erase_of_mem hj] at h3'
  omega

/-- `(S, j) ∈ 𝒬` for `j ∈ S₀ \ S`, `|S \ S₀| ≤ u`. -/
lemma mem_Qidx_of {S : Finset (Fin (tr.p n))} (hSu : (S \ tr.S0 n).card ≤ u) {j : Fin (tr.p n)}
    (hj : j ∈ tr.S0 n) (hjS : j ∉ S) : (S, j) ∈ Qidx (tr.S0 n) u := by
  refine mem_Qidx.mpr ⟨S ∩ tr.S0 n, S \ tr.S0 n, ?_, Finset.sdiff_disjoint, hSu, ?_, hj, ?_⟩
  · refine Finset.ssubset_iff_subset_ne.mpr ⟨Finset.inter_subset_right, fun h => ?_⟩
    have : j ∈ S ∩ tr.S0 n := by rw [h]; exact hj
    exact hjS (Finset.mem_inter.mp this).1
  · show S = S ∩ tr.S0 n ∪ S \ tr.S0 n
    ext k
    simp only [Finset.mem_union, Finset.mem_inter, Finset.mem_sdiff]
    tauto
  · exact fun h => hjS (Finset.mem_inter.mp h).1

/-- **(C.5) Denominator.** `β₀ + Q̃_S ≤ n + r(S) + √n log n + 2 √r(S) τ + 3 c_y`. -/
theorem denom_le (hG : GoodData tr φ s u ε τ κbar n D) (hN : NCond s u φ ε n)
    {S : Finset (Fin (tr.p n))} (hSu : (S \ tr.S0 n).card ≤ u) (hS0 : ¬ tr.S0 n ⊆ S) :
    beta0 tr D + QT tr D S ≤ (n : ℝ) + rS tr D S + Real.sqrt n * Real.log n
      + 2 * Real.sqrt (rS tr D S) * τ + 3 * cyD s κbar φ := by
  have hN' := hN
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := hN'
  have hn2 : 2 ≤ n := by omega
  have hn1 : 1 ≤ n := by omega
  have hε1 : ε < 1 := by linarith
  have hg1 := one_le_g hN
  have hW := hG.gapSupp hn2 (J := S \ tr.S0 n) Finset.sdiff_disjoint hSu
  have hSW : S ⊆ tr.S0 n ∪ (S \ tr.S0 n) := by
    intro k hk
    by_cases h : k ∈ tr.S0 n
    · exact Finset.mem_union_left _ h
    · exact Finset.mem_union_right _ (Finset.mem_sdiff.mpr ⟨hk, h⟩)
  have hfl := gram_floor_of_gapSupp hSW hW
  have hdet := det_ne_zero_of_floor (by linarith) hfl
  obtain ⟨j0, hj0⟩ : (tr.S0 n \ S).Nonempty := by
    rw [Finset.nonempty_iff_ne_empty, Ne, Finset.sdiff_eq_empty_iff_subset]
    exact hS0
  have hq := hG.dirs (S, j0) (mem_Qidx_of hSu (Finset.mem_sdiff.mp hj0).1 (Finset.mem_sdiff.mp hj0).2)
  have hτ : |unitDir (rsd (Aof D S) (muSig tr n D)) ⬝ᵥ etaVec tr n D| ≤ τ := by
    have := hq.2
    rw [gDir_designOf tr D S hdet] at this
    exact this
  have hQ := Qscore_le_rsd hn1 hg1 (Aof D S) hfl (ytl tr D)
  have hy := hG.ytl_sq_le hN
  have hβ := hG.beta0_le hN
  have hcy := hG.cyD_pos
  have hR := rsd_sq_le (Aof D S) (muSig tr n D) (etaVec tr n D) hτ
  have hη := hG.eta_sq
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn1
  have h2y : 2 * (ytl tr D ⬝ᵥ ytl tr D) / n ≤ 2 * cyD s κbar φ := by
    rw [div_le_iff₀ hn']
    linarith
  rw [hG.ytl_eq hn1 hε1] at hQ
  unfold QT rS
  rw [hG.ytl_eq hn1 hε1]
  rw [hG.ytl_eq hn1 hε1] at h2y
  linarith

/-- **(C.6) Numerator.** For `j ∈ S₀ \ S`: `Δ̃_j ≥ (|α_j| − τ − ϱ_n)₊²/(1 + ε_d)`. -/
theorem delta_ge (hG : GoodData tr φ s u ε τ κbar n D) (hN : NCond s u φ ε n)
    {S : Finset (Fin (tr.p n))} (hSu : (S \ tr.S0 n).card ≤ u) {j : Fin (tr.p n)} (hj : j ∈ tr.S0 n)
    (hjS : j ∉ S) :
    max 0 (|alphaIns tr D S j| - τ - rhoD (cyD s κbar φ) (lamD φ s u ε) n) ^ 2
        / (1 + epsDd (lamD φ s u ε) n)
      ≤ deltaY D S j (ytl tr D) := by
  have hN' := hN
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := hN'
  have hn2 : 2 ≤ n := by omega
  have hn1 : 1 ≤ n := by omega
  have hε1 : ε < 1 := by linarith
  have hg1 := one_le_g hN
  have hlam : 0 < lamD φ s u ε := by
    have := lamD_ge_half hN
    have := pow_pos hG.φ_pos 2
    linarith
  have hW := hG.gapSupp hn2 (J := S \ tr.S0 n) Finset.sdiff_disjoint hSu
  have hSW : S ⊆ tr.S0 n ∪ (S \ tr.S0 n) := by
    intro k hk
    by_cases h : k ∈ tr.S0 n
    · exact Finset.mem_union_left _ h
    · exact Finset.mem_union_right _ (Finset.mem_sdiff.mpr ⟨hk, h⟩)
  have hfl := gram_floor_of_gapSupp hSW hW
  have hdet := det_ne_zero_of_floor (by linarith) hfl
  have hq := hG.dirs (S, j) (mem_Qidx_of hSu hj hjS)
  have hτ : |unitDir (rsd (Aof D S) (xIns D j)) ⬝ᵥ etaVec tr n D| ≤ τ := by
    have := hq.1
    rw [hDir_designOf D S j hdet] at this
    exact this
  have hd2 : ((n : ℝ) - 1) * lamD φ s u ε ≤ rsd (Aof D S) (xIns D j) ⬝ᵥ rsd (Aof D S) (xIns D j) :=
    resid_col_floor (Xmat D) (by linarith) hW hjS (by
      intro k hk
      rcases Finset.mem_insert.mp hk with h | h
      · exact Finset.mem_union_left _ (h ▸ hj)
      · exact hSW h)
  have hy := hG.ytl_sq_le hN
  rw [hG.ytl_eq hn1 hε1] at hy
  have h := delta_generic hn2 (Aof D S) hlam hfl (xIns D j) (muSig tr n D) (etaVec tr n D)
    (xIns_dot_le hn1 D j) hd2 hG.cyD_pos.le hτ hy
  unfold deltaY
  rw [hG.ytl_eq hn1 hε1]
  exact h

/-- **(C.7) A missing true predictor with a large signal amplitude.** One `j* ∈ S₀ \ S` satisfies both
(C.7a) `|α_{j*}| ≥ √(n−1) λ m` for every lower bound `m` of `|t_j|` on `S₀ \ S`, and
(C.7b) `|α_{j*}| ≥ √(λ r(S)/s)`. -/
theorem exists_jstar (hG : GoodData tr φ s u ε τ κbar n D) (hN : NCond s u φ ε n)
    {S : Finset (Fin (tr.p n))} (hSu : (S \ tr.S0 n).card ≤ u) (hS0 : ¬ tr.S0 n ⊆ S) :
    ∃ j ∈ tr.S0 n, j ∉ S ∧
      (∀ m : ℝ, (∀ k ∈ tr.S0 n, k ∉ S → m ≤ |tCoef tr n D k|) →
        Real.sqrt ((n : ℝ) - 1) * lamD φ s u ε * m ≤ |alphaIns tr D S j|) ∧
      Real.sqrt (lamD φ s u ε * rS tr D S / s) ≤ |alphaIns tr D S j| := by
  have hN' := hN
  obtain ⟨h1, -⟩ := hN'
  have hn2 : 2 ≤ n := by omega
  have hlam : 0 < lamD φ s u ε := by
    have := lamD_ge_half hN
    have := pow_pos hG.φ_pos 2
    linarith
  have hW := hG.gapSupp hn2 (J := S \ tr.S0 n) Finset.sdiff_disjoint hSu
  have hsub : S ∪ tr.S0 n ⊆ tr.S0 n ∪ (S \ tr.S0 n) := by
    intro k hk
    simp only [Finset.mem_union, Finset.mem_sdiff] at hk ⊢
    tauto
  have hM : (tr.S0 n \ S).Nonempty := by
    rw [Finset.nonempty_iff_ne_empty, Ne, Finset.sdiff_eq_empty_iff_subset]
    exact hS0
  obtain ⟨j, hjM, ha, hb⟩ := jstar_generic hn2 (Xmat D) hlam hW hsub
    (fun j => xIns_dot_le (by omega) D j) (tCoef tr n D)
    (fun j hj => tCoef_eq_zero_of_not_mem tr n D hj) hM hG.card_le
  exact ⟨j, (Finset.mem_sdiff.mp hjM).1, (Finset.mem_sdiff.mp hjM).2,
    fun m hm => ha m (fun k hk => hm k (Finset.mem_sdiff.mp hk).1 (Finset.mem_sdiff.mp hk).2), hb⟩

/-- Under A7′(b) at `n` (`BetaMinAt tr φ Cβ n`): `|t_j| ≥ C_β t_{n,p} √(1−ε)/φ` on `S₀`. -/
lemma tCoef_ge_betaMin (hG : GoodData tr φ s u ε τ κbar n D) (hε : ε < 1) {Cβ : ℝ}
    (hβ : BetaMinAt tr φ Cβ n) {k : Fin (tr.p n)} (hk : k ∈ tr.S0 n) :
    Cβ * tNp n (tr.p n) * Real.sqrt (1 - ε) / φ ≤ |tCoef tr n D k| := by
  have hb : 0 ≤ tr.beff n k := by
    unfold TruthSeq.beff
    exact div_nonneg (mul_nonneg (abs_nonneg _) (Real.sqrt_nonneg _)) hG.σ_pos.le
  have h1 : tr.beff n k * Real.sqrt (1 - ε) ≤ |tCoef tr n D k| := by
    rw [← Real.sqrt_sq (abs_nonneg (tCoef tr n D k)), sq_abs, ← Real.sqrt_sq hb,
      ← Real.sqrt_mul (sq_nonneg _)]
    exact Real.sqrt_le_sqrt (hG.tCoef_sq_ge hε k)
  rw [div_le_iff₀ hG.φ_pos]
  have h2 := mul_le_mul_of_nonneg_right (hβ k hk) (Real.sqrt_nonneg (1 - ε))
  have h3 := mul_le_mul_of_nonneg_left h1 hG.φ_pos.le
  linarith

/-- `√(n−1) λ C_β t_{n,p} √(1−ε)/φ = (1 − ε₁) φ C_β √ℓ_n`. -/
lemma amp_identity {φ : ℝ} (hφ : φ ≠ 0) {s u : ℕ} {ε Cβ : ℝ} {n p : ℕ} (hn : 1 ≤ n) :
    Real.sqrt ((n : ℝ) - 1) * lamD φ s u ε * (Cβ * tNp n p * Real.sqrt (1 - ε) / φ)
      = oneMinusEps1 φ s u ε n * (φ * Cβ * Real.sqrt (Real.log ((p : ℝ) * Real.sqrt n))) := by
  unfold lamD oneMinusEps1 tNp
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  rw [Real.sqrt_div' _ (Nat.cast_nonneg n), Real.sqrt_div' _ (Nat.cast_nonneg n)]
  have hsn : Real.sqrt n ≠ 0 := (Real.sqrt_pos.2 hn').ne'
  field_simp

/-- **(C.7a) with A7′(b)**, and (C.7b), for the same `j*`. -/
theorem exists_jstar_beta (hG : GoodData tr φ s u ε τ κbar n D) (hN : NCond s u φ ε n) {Cβ : ℝ}
    (hβ : BetaMinAt tr φ Cβ n) {S : Finset (Fin (tr.p n))} (hSu : (S \ tr.S0 n).card ≤ u)
    (hS0 : ¬ tr.S0 n ⊆ S) :
    ∃ j ∈ tr.S0 n, j ∉ S ∧
      oneMinusEps1 φ s u ε n * (φ * Cβ * Real.sqrt (Real.log ((tr.p n : ℝ) * Real.sqrt n)))
        ≤ |alphaIns tr D S j| ∧
      Real.sqrt (lamD φ s u ε * rS tr D S / s) ≤ |alphaIns tr D S j| := by
  have hN' := hN
  obtain ⟨h1, h2, -⟩ := hN'
  have hε1 : ε < 1 := by linarith
  obtain ⟨j, hj, hjS, ha, hb⟩ := hG.exists_jstar hN hSu hS0
  refine ⟨j, hj, hjS, ?_, hb⟩
  have h := ha _ (fun k hk _ => hG.tCoef_ge_betaMin hε1 hβ hk)
  rw [amp_identity hG.φ_pos.ne' (by omega)] at h
  exact h

/-- **(C.3) scaling.** `(n/2) Δ_j/(2b₀ + Q_S) = (n/2) Δ̃_j/(β₀ + Q̃_S)`. -/
theorem fitGain_eq (hG : GoodData tr φ s u ε τ κbar n D) (S : Finset (Fin (tr.p n))) (j : Fin (tr.p n)) :
    (n : ℝ) / 2 * (deltaIns D S j / (2 * b0 + QS D S))
      = (n : ℝ) / 2 * (deltaY D S j (ytl tr D) / (beta0 tr D + QT tr D S)) := by
  unfold QT beta0 ytl
  rw [deltaY_smul, deltaY_ystd, Qscore_ytilde]
  have hk : kappa tr n D ^ 2 ≠ 0 := pow_ne_zero 2 hG.kappa_ne
  rw [show 2 * b0 * kappa tr n D ^ 2 + kappa tr n D ^ 2 * QS D S
      = kappa tr n D ^ 2 * (2 * b0 + QS D S) by ring, mul_div_mul_left _ _ hk]

/-- **The fit gain, (C.5) + (C.6).** For `j ∈ S₀ \ S`:
`(n/2) Δ_j/(2b₀ + Q_S) ≥ (n/2) [(|α_j| − τ − ϱ_n)₊²/(1 + ε_d)] / [n + r + √n log n + 2√r τ + 3 c_y]`. -/
theorem fitGain_ge (hG : GoodData tr φ s u ε τ κbar n D) (hN : NCond s u φ ε n)
    {S : Finset (Fin (tr.p n))} (hSu : (S \ tr.S0 n).card ≤ u) (hS0 : ¬ tr.S0 n ⊆ S) {j : Fin (tr.p n)}
    (hj : j ∈ tr.S0 n) (hjS : j ∉ S) :
    (n : ℝ) / 2 * (max 0 (|alphaIns tr D S j| - τ - rhoD (cyD s κbar φ) (lamD φ s u ε) n) ^ 2
        / (1 + epsDd (lamD φ s u ε) n)
        / ((n : ℝ) + rS tr D S + Real.sqrt n * Real.log n + 2 * Real.sqrt (rS tr D S) * τ
          + 3 * cyD s κbar φ))
      ≤ (n : ℝ) / 2 * (deltaIns D S j / (2 * b0 + QS D S)) := by
  have hN' := hN
  obtain ⟨h1, -⟩ := hN'
  have hn1 : 1 ≤ n := by omega
  have hL := hG.delta_ge hN hSu hj hjS
  have hU := hG.denom_le hN hSu hS0
  have hk2 : 0 < kappa tr n D ^ 2 := lt_of_le_of_ne (sq_nonneg _) (Ne.symm (pow_ne_zero 2 hG.kappa_ne))
  have hb0 : 0 < beta0 tr D := by
    unfold beta0 b0
    positivity
  have hQ : 0 ≤ QT tr D S := Qscore_nonneg hn1 _ _
  have hpos : 0 < beta0 tr D + QT tr D S := by linarith
  have hεd : 0 ≤ epsDd (lamD φ s u ε) n := by unfold epsDd; positivity
  have hL0 : 0 ≤ max 0 (|alphaIns tr D S j| - τ - rhoD (cyD s κbar φ) (lamD φ s u ε) n) ^ 2
      / (1 + epsDd (lamD φ s u ε) n) := div_nonneg (sq_nonneg _) (by linarith)
  rw [hG.fitGain_eq S j]
  refine mul_le_mul_of_nonneg_left ?_ (by positivity)
  exact le_trans (div_le_div_of_nonneg_left hL0 hpos hU) (div_le_div_of_nonneg_right hL hpos.le)

end GoodData

end T5

end SmcBvs
