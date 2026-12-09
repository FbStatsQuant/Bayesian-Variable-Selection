import SmcBvs.Cor2G.Part1.Defs

/-!
# Corollary 2G, Part I: constant positivity and asymptotic thresholds
(`A_linecheck_part1.md` §§2.2–2.4, §6; `LEAN_HANDOFF.md` §5)

* §2.1 constants: positivity, monotonicity, and the algebraic relations used in §§2.5–2.8
  (`p1_cH_mul_M0_ge`, `p1_Cstar_sq_eq`, `p1_Gamma_mul_theta`, `p1_Cj_mul_theta`, `p1_cD_eq`, ...).
* §3.1 selection constants (`p1_CselKappa`, `p1_CqSel`, `j0kappa`, `rNKappa`).
* CP-A gap-fixed `p1_delta`: dominance of `deltaE3` and decay to `0`; `p1_vkbar → varkappa`.
* Standard `∃ n₀, ∀ n ≥ n₀, …` threshold helpers.
-/

noncomputable section
open scoped BigOperators ENNReal Matrix
open MeasureTheory ProbabilityTheory Finset

namespace SmcBvs
namespace Cor2G

/-! ## §2.1 constants: positivity and basic inequalities -/

theorem thetaKappa_pos {A varkappa : ℝ} (hA : 1 ≤ A) (hv2 : varkappa < 1 + 1 / (2 * A)) :
    0 < thetaKappa A varkappa := by
  have hA0 : 0 < 2 * A := by linarith
  have h1 : (varkappa - 1) * (2 * A) < 1 := (lt_div_iff₀ hA0).1 (by linarith)
  unfold thetaKappa
  linarith

theorem thetaKappa_le_half {A varkappa : ℝ} (hA : 1 ≤ A) (hv : 1 ≤ varkappa) :
    thetaKappa A varkappa ≤ 1 / 2 := by
  unfold thetaKappa
  have : 0 ≤ A * (varkappa - 1) := mul_nonneg (by linarith) (by linarith)
  linarith

theorem p1_g0_pos {cψ : ℝ} (hψ : 0 < cψ) : 0 < p1_g0 cψ := by
  unfold p1_g0; positivity

theorem p1_cD_pos {cψ : ℝ} (hψ : 0 < cψ) : 0 < p1_cD cψ := by
  unfold p1_cD
  have := p1_g0_pos hψ
  exact div_pos this (by linarith)

theorem p1_cD_lt_one {cψ : ℝ} (hψ : 0 < cψ) : p1_cD cψ < 1 := by
  unfold p1_cD
  have := p1_g0_pos hψ
  rw [div_lt_one (by linarith)]
  linarith

theorem p1_cD_eq (cψ : ℝ) : p1_g0 cψ / (1 + p1_g0 cψ) = p1_cD cψ := rfl

theorem p1_rhow_pos {cψ κbar : ℝ} (hψ : 0 < cψ) (hκ : 0 ≤ κbar) : 0 < p1_rhow cψ κbar := by
  unfold p1_rhow p1_ME
  have := p1_g0_pos hψ
  exact div_pos (by linarith) this

theorem p1_key_div {A varkappa : ℝ} (hA : 1 ≤ A) (hv : 1 ≤ varkappa)
    (hv2 : varkappa < 1 + 1 / (2 * A)) : 2 * A / (2 * A + 1) < 1 / varkappa := by
  have hA0 : 0 < 2 * A := by linarith
  have hv0 : 0 < varkappa := by linarith
  have h1 : (varkappa - 1) * (2 * A) < 1 := (lt_div_iff₀ hA0).1 (by linarith)
  rw [div_lt_div_iff₀ (by linarith) hv0]
  linarith

theorem p1_lam_gt_div {A varkappa : ℝ} (hA : 1 ≤ A) (hv : 1 ≤ varkappa)
    (hv2 : varkappa < 1 + 1 / (2 * A)) : 2 * A / (2 * A + 1) < p1_lam A varkappa := by
  have h := p1_key_div hA hv hv2
  unfold p1_lam
  linarith

theorem p1_lam_lt_inv {A varkappa : ℝ} (hA : 1 ≤ A) (hv : 1 ≤ varkappa)
    (hv2 : varkappa < 1 + 1 / (2 * A)) : p1_lam A varkappa < 1 / varkappa := by
  have h := p1_key_div hA hv hv2
  unfold p1_lam
  linarith

theorem p1_lam_pos {A varkappa : ℝ} (hA : 1 ≤ A) (hv : 1 ≤ varkappa)
    (hv2 : varkappa < 1 + 1 / (2 * A)) : 0 < p1_lam A varkappa := by
  have h := p1_lam_gt_div hA hv hv2
  have : 0 < 2 * A / (2 * A + 1) := div_pos (by linarith) (by linarith)
  linarith

theorem p1_lam_lt_one {A varkappa : ℝ} (hA : 1 ≤ A) (hv : 1 ≤ varkappa)
    (hv2 : varkappa < 1 + 1 / (2 * A)) : p1_lam A varkappa < 1 := by
  have h := p1_lam_lt_inv hA hv hv2
  have : 1 / varkappa ≤ 1 := by
    rw [div_le_one (by linarith)]; exact hv
  linarith

theorem p1_Gamma_pos {A varkappa : ℝ} (hA : 1 ≤ A) (hv2 : varkappa < 1 + 1 / (2 * A)) :
    0 < p1_Gamma A varkappa := by
  unfold p1_Gamma
  exact div_pos (by linarith) (thetaKappa_pos hA hv2)

theorem p1_Cj_pos {A varkappa : ℝ} (hA : 1 ≤ A) (hv : 1 ≤ varkappa)
    (hv2 : varkappa < 1 + 1 / (2 * A)) : 0 < p1_Cj A varkappa := by
  unfold p1_Cj
  exact div_pos (by linarith) (thetaKappa_pos hA hv2)

theorem p1_Gamma_mul_theta {A varkappa : ℝ} (hA : 1 ≤ A) (hv2 : varkappa < 1 + 1 / (2 * A)) :
    p1_Gamma A varkappa * thetaKappa A varkappa = 4 * A + 2 := by
  unfold p1_Gamma
  exact div_mul_cancel₀ _ (thetaKappa_pos hA hv2).ne'

theorem p1_Cj_mul_theta {A varkappa : ℝ} (hA : 1 ≤ A) (hv2 : varkappa < 1 + 1 / (2 * A)) :
    p1_Cj A varkappa * thetaKappa A varkappa = 16 * varkappa := by
  unfold p1_Cj
  exact div_mul_cancel₀ _ (thetaKappa_pos hA hv2).ne'

theorem p1_CN_pos {A : ℝ} (hA : 1 ≤ A) : 0 < p1_CN A := by
  unfold p1_CN; linarith

theorem p1_Cd_pos {A varkappa : ℝ} (hA : 1 ≤ A) (hv : 1 ≤ varkappa)
    (hv2 : varkappa < 1 + 1 / (2 * A)) : 0 < p1_Cd A varkappa := by
  unfold p1_Cd
  have := p1_Cj_pos hA hv hv2
  linarith

theorem p1_CP_pos {A varkappa : ℝ} (hA : 1 ≤ A) (hv : 1 ≤ varkappa)
    (hv2 : varkappa < 1 + 1 / (2 * A)) : 0 < p1_CP A varkappa := by
  unfold p1_CP
  have := p1_Cd_pos hA hv hv2
  exact mul_pos (p1_CN_pos hA) (by linarith)

theorem p1_Cx_pos {A varkappa : ℝ} (hA : 1 ≤ A) (hv : 1 ≤ varkappa)
    (hv2 : varkappa < 1 + 1 / (2 * A)) : 0 < p1_Cx A varkappa := by
  unfold p1_Cx
  have := p1_Cd_pos hA hv hv2
  exact div_pos (mul_pos (p1_CN_pos hA) (by linarith)) (by norm_num)

theorem p1_Lambda_ge_Cx (A cψ κbar varkappa : ℝ) :
    32 * p1_Cx A varkappa ≤ p1_Lambda A cψ κbar varkappa := by
  unfold p1_Lambda
  exact le_trans (le_max_left _ _) (le_max_left _ _)

theorem p1_Lambda_ge_CP (A cψ κbar varkappa : ℝ) :
    8 * p1_CP A varkappa ≤ p1_Lambda A cψ κbar varkappa := by
  unfold p1_Lambda
  exact le_trans (le_max_right _ _) (le_max_left _ _)

theorem p1_Lambda_ge_B (A cψ κbar varkappa : ℝ) :
    8 * p1_B cψ κbar ≤ p1_Lambda A cψ κbar varkappa := by
  unfold p1_Lambda
  exact le_trans (le_max_left _ _) (le_max_right _ _)

theorem p1_Lambda_ge_log (A cψ κbar varkappa : ℝ) :
    48 / Real.log 2 ≤ p1_Lambda A cψ κbar varkappa := by
  unfold p1_Lambda
  exact le_trans (le_max_right _ _) (le_max_right _ _)

theorem p1_Lambda_pos (A cψ κbar varkappa : ℝ) : 0 < p1_Lambda A cψ κbar varkappa := by
  have h : 0 < 48 / Real.log 2 := div_pos (by norm_num) (Real.log_pos (by norm_num))
  exact lt_of_lt_of_le h (p1_Lambda_ge_log A cψ κbar varkappa)

theorem p1_CQ_pos {A cψ κbar varkappa : ℝ} (hA : 1 ≤ A) (hv : 1 ≤ varkappa)
    (hv2 : varkappa < 1 + 1 / (2 * A)) : 0 < p1_CQ A cψ κbar varkappa := by
  unfold p1_CQ
  have h1 := p1_CP_pos hA hv hv2
  have h2 := p1_Lambda_pos A cψ κbar varkappa
  have h3 := Real.sqrt_nonneg (2 * p1_Cx A varkappa * p1_Lambda A cψ κbar varkappa)
  linarith

theorem p1_bbar_pos {κbar : ℝ} (hκ : 0 ≤ κbar) : 0 < p1_bbar κbar := by
  unfold p1_bbar p1_ME
  have h : (0 : ℝ) < 0.04 := by norm_num
  exact mul_pos h (by linarith)

theorem p1_Cbeta'_pos {A cψ κbar K varkappa : ℝ} (hA : 1 ≤ A) (hκ : 0 ≤ κbar)
    (hv : 1 ≤ varkappa) (hv2 : varkappa < 1 + 1 / (2 * A)) :
    0 < p1_Cbeta' A cψ κbar K varkappa := by
  unfold p1_Cbeta'
  have h1 := p1_bbar_pos hκ
  have h2 := p1_CQ_pos (cψ := cψ) (κbar := κbar) hA hv hv2
  have h3 : 0 ≤ K ^ 2 := sq_nonneg K
  linarith

theorem p1_Cv_pos {A cψ κbar K varkappa : ℝ} (hA : 1 ≤ A) (hκ : 0 ≤ κbar)
    (hv : 1 ≤ varkappa) (hv2 : varkappa < 1 + 1 / (2 * A)) :
    0 < p1_Cv A cψ κbar K varkappa := by
  unfold p1_Cv
  have := p1_Cbeta'_pos (cψ := cψ) (K := K) hA hκ hv hv2
  linarith

theorem p1_CX_ge_main (A cψ κbar K varkappa : ℝ) :
    4 * (2 * p1_Cd A varkappa + 4 + p1_CP A varkappa + p1_Lambda A cψ κbar varkappa) ≤
      p1_CX A cψ κbar K varkappa := by
  unfold p1_CX; exact le_max_left _ _

theorem p1_CX_ge_Cv (A cψ κbar K varkappa : ℝ) :
    p1_Cv A cψ κbar K varkappa ≤ p1_CX A cψ κbar K varkappa := by
  unfold p1_CX; exact le_max_right _ _

theorem p1_CX_pos {A cψ κbar K varkappa : ℝ} (hA : 1 ≤ A) (hκ : 0 ≤ κbar)
    (hv : 1 ≤ varkappa) (hv2 : varkappa < 1 + 1 / (2 * A)) :
    0 < p1_CX A cψ κbar K varkappa :=
  lt_of_lt_of_le (p1_Cv_pos (cψ := cψ) (K := K) hA hκ hv hv2) (p1_CX_ge_Cv A cψ κbar K varkappa)

theorem p1_Cstar_pos {A cψ κbar K varkappa : ℝ} (hA : 1 ≤ A) (hκ : 0 ≤ κbar)
    (hv : 1 ≤ varkappa) (hv2 : varkappa < 1 + 1 / (2 * A)) :
    0 < p1_Cstar A cψ κbar K varkappa := by
  unfold p1_Cstar
  have h := p1_CX_pos (cψ := cψ) (K := K) hA hκ hv hv2
  apply Real.sqrt_pos.2
  have : 0 ≤ K ^ 2 := sq_nonneg K
  positivity

theorem p1_C5_pos (s : ℕ) (cψ κbar : ℝ) : 0 < p1_C5 s cψ κbar := by
  unfold p1_C5; positivity

theorem p1_M0star_ge_16 (s : ℕ) (A cψ κbar : ℝ) : 16 ≤ p1_M0star s A cψ κbar := by
  unfold p1_M0star; exact le_max_left _ _

theorem p1_cH_pos {A cψ κbar K varkappa : ℝ} (hA : 1 ≤ A) (hκ : 0 ≤ κbar)
    (hv : 1 ≤ varkappa) (hv2 : varkappa < 1 + 1 / (2 * A)) :
    0 < p1_cH A cψ κbar K varkappa := by
  unfold p1_cH
  have := p1_Cstar_pos (cψ := cψ) (K := K) hA hκ hv hv2
  positivity

theorem p1_M0_ge_one (s : ℕ) (A cψ κbar K varkappa : ℝ) :
    1 ≤ p1_M0 s A cψ κbar K varkappa := by
  unfold p1_M0; exact le_max_left _ _

theorem p1_M0star_div_four_ge (s : ℕ) (A cψ κbar : ℝ) : 4 ≤ p1_M0star s A cψ κbar / 4 := by
  have := p1_M0star_ge_16 s A cψ κbar
  linarith

/-- `c_H M_0 ≥ M_{0⋆}/4`. -/
theorem p1_cH_mul_M0_ge {A cψ κbar K varkappa : ℝ} (s : ℕ) (hA : 1 ≤ A) (hκ : 0 ≤ κbar)
    (hv : 1 ≤ varkappa) (hv2 : varkappa < 1 + 1 / (2 * A)) :
    p1_M0star s A cψ κbar / 4 ≤
      p1_cH A cψ κbar K varkappa * p1_M0 s A cψ κbar K varkappa := by
  have hC := p1_Cstar_pos (cψ := cψ) (K := K) hA hκ hv hv2
  have hM : p1_Cstar A cψ κbar K varkappa ^ 2 * p1_M0star s A cψ κbar ≤
      p1_M0 s A cψ κbar K varkappa := by
    unfold p1_M0; exact le_max_right _ _
  have hcH : 0 ≤ p1_cH A cψ κbar K varkappa :=
    (p1_cH_pos (cψ := cψ) (K := K) hA hκ hv hv2).le
  calc p1_M0star s A cψ κbar / 4
      = p1_cH A cψ κbar K varkappa *
          (p1_Cstar A cψ κbar K varkappa ^ 2 * p1_M0star s A cψ κbar) := by
        unfold p1_cH; field_simp
    _ ≤ _ := mul_le_mul_of_nonneg_left hM hcH

/-- `c_H M_0 ≥ 4`. -/
theorem p1_cH_mul_M0_ge_four {A cψ κbar K varkappa : ℝ} (s : ℕ) (hA : 1 ≤ A) (hκ : 0 ≤ κbar)
    (hv : 1 ≤ varkappa) (hv2 : varkappa < 1 + 1 / (2 * A)) :
    4 ≤ p1_cH A cψ κbar K varkappa * p1_M0 s A cψ κbar K varkappa :=
  le_trans (p1_M0star_div_four_ge s A cψ κbar) (p1_cH_mul_M0_ge s hA hκ hv hv2)

theorem p1_Cstar_sq_eq {A cψ κbar K varkappa : ℝ} (hA : 1 ≤ A) (hκ : 0 ≤ κbar)
    (hv : 1 ≤ varkappa) (hv2 : varkappa < 1 + 1 / (2 * A)) :
    1 / (4 * p1_cH A cψ κbar K varkappa) = p1_Cstar A cψ κbar K varkappa ^ 2 := by
  have hC := p1_Cstar_pos (cψ := cψ) (K := K) hA hκ hv hv2
  unfold p1_cH
  field_simp

/-! ## §3.1 selection constants -/

theorem p1_c0Sel_pos (s0 : ℕ) {A : ℝ} (varkappa : ℝ) (hA : 1 ≤ A) :
    0 < p1_c0Sel s0 A varkappa := by
  unfold p1_c0Sel
  have h1 : 0 ≤ (s0 : ℝ) * (A + 1) := mul_nonneg (Nat.cast_nonneg _) (by linarith)
  have h2 : 0 < 32 * ((s0 : ℝ) * (A + 1) + 2) := by linarith
  exact lt_of_lt_of_le h2 (le_max_right _ _)

theorem p1_c0Sel_le_fold {s0 s : ℕ} (A varkappa : ℝ) (h1 : 1 ≤ s0) (h2 : s0 ≤ s) :
    p1_c0Sel s0 A varkappa ≤
      (Finset.Icc 1 s).fold max 0 fun k => p1_c0Sel k A varkappa :=
  (Finset.le_fold_max _).2 (Or.inr ⟨s0, Finset.mem_Icc.2 ⟨h1, h2⟩, le_refl _⟩)

theorem p1_CselKappa_pos {s : ℕ} {A varkappa : ℝ} (hs : 1 ≤ s) (hA : 1 ≤ A)
    (_hv : 1 ≤ varkappa) (_hv2 : varkappa < 1 + 1 / (2 * A)) :
    0 < p1_CselKappa s A varkappa := by
  unfold p1_CselKappa
  have h := p1_c0Sel_le_fold (s0 := 1) (s := s) A varkappa (le_refl 1) hs
  have h0 := p1_c0Sel_pos 1 varkappa hA
  have : 0 < Real.sqrt ((Finset.Icc 1 s).fold max 0 fun k => p1_c0Sel k A varkappa) :=
    Real.sqrt_pos.2 (lt_of_lt_of_le h0 h)
  linarith

theorem p1_CselKappa_ge_c0Sel {s s0 : ℕ} {A varkappa : ℝ} (h1 : 1 ≤ s0) (h2 : s0 ≤ s) :
    4 * Real.sqrt (p1_c0Sel s0 A varkappa) ≤ p1_CselKappa s A varkappa := by
  unfold p1_CselKappa
  have h := p1_c0Sel_le_fold A varkappa h1 h2
  have := Real.sqrt_le_sqrt h
  linarith

theorem p1_CqSel_pos {A cψ varkappa : ℝ} (hψ : 0 < cψ) : 0 < p1_CqSel A cψ varkappa := by
  unfold p1_CqSel
  exact mul_pos (Real.rpow_pos_of_pos (p1_cD_pos hψ) _) (Real.exp_pos _)

theorem j0kappa_ge_one (A varkappa : ℝ) (k : ℕ) : 1 ≤ j0kappa A varkappa k := by
  unfold j0kappa; omega

theorem j0kappa_lower_bound (A varkappa : ℝ) (s0 : ℕ) :
    (j0kappa A varkappa s0 : ℝ) > (2 * A + 1) * s0 / (2 * thetaKappa A varkappa) := by
  have h : (2 * A + 1) * (s0 : ℝ) / (1 - 2 * A * (varkappa - 1)) ≤
      ((⌈(2 * A + 1) * (s0 : ℝ) / (1 - 2 * A * (varkappa - 1))⌉₊ : ℕ) : ℝ) := Nat.le_ceil _
  have e : 2 * thetaKappa A varkappa = 1 - 2 * A * (varkappa - 1) := by
    unfold thetaKappa; ring
  rw [e]
  unfold j0kappa
  push_cast
  linarith

theorem j0kappa_at_one (A : ℝ) (s0 : ℕ) : j0kappa A 1 s0 = j0sel A s0 := by
  unfold j0kappa j0sel
  simp

theorem rNKappa_eq_rN_at_one {n p : ℕ} (_hn : 1 ≤ n) (_hp : 1 ≤ p) : rNKappa n p 1 = rN n := by
  unfold rNKappa rN
  simp

theorem rNKappa_le_envelope {A varkappa : ℝ} {n p : ℕ} (hn : 1 ≤ n) (hv : 1 ≤ varkappa)
    (_hp2 : 2 ≤ p) (hp : (p : ℝ) ≤ (n : ℝ) ^ A) :
    rNKappa n p varkappa ≤
      (Real.log n) ^ (varkappa / 2) / (n : ℝ) ^ (thetaKappa A varkappa) := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
  have hL : 0 ≤ Real.log n := Real.log_natCast_nonneg n
  have hp0 : (0 : ℝ) ≤ p := Nat.cast_nonneg _
  have h1 : (p : ℝ) ^ (varkappa - 1) ≤ ((n : ℝ) ^ A) ^ (varkappa - 1) :=
    Real.rpow_le_rpow hp0 hp (by linarith)
  have h2 : ((n : ℝ) ^ A) ^ (varkappa - 1) = (n : ℝ) ^ (A * (varkappa - 1)) :=
    (Real.rpow_mul hn0.le _ _).symm
  have h3 : Real.sqrt ((Real.log n) ^ varkappa / n) =
      (Real.log n) ^ (varkappa / 2) / (n : ℝ) ^ ((1 : ℝ) / 2) := by
    rw [Real.sqrt_div (Real.rpow_nonneg hL _), Real.sqrt_eq_rpow, Real.sqrt_eq_rpow,
      ← Real.rpow_mul hL]
    have : varkappa * (1 / 2) = varkappa / 2 := by ring
    rw [this]
  have hnA : (0 : ℝ) < (n : ℝ) ^ (A * (varkappa - 1)) := Real.rpow_pos_of_pos hn0 _
  have hnh : (0 : ℝ) < (n : ℝ) ^ ((1 : ℝ) / 2) := Real.rpow_pos_of_pos hn0 _
  calc rNKappa n p varkappa
      = (p : ℝ) ^ (varkappa - 1) *
          ((Real.log n) ^ (varkappa / 2) / (n : ℝ) ^ ((1 : ℝ) / 2)) := by
        unfold rNKappa; rw [h3]
    _ ≤ (n : ℝ) ^ (A * (varkappa - 1)) *
          ((Real.log n) ^ (varkappa / 2) / (n : ℝ) ^ ((1 : ℝ) / 2)) :=
        mul_le_mul_of_nonneg_right (h1.trans_eq h2)
          (div_nonneg (Real.rpow_nonneg hL _) hnh.le)
    _ = (Real.log n) ^ (varkappa / 2) / (n : ℝ) ^ (thetaKappa A varkappa) := by
        unfold thetaKappa
        rw [Real.rpow_sub hn0]
        field_simp

/-! ## Standard asymptotic helpers -/

theorem tendsto_log_cast :
    Filter.Tendsto (fun n : ℕ => Real.log (n : ℝ)) Filter.atTop Filter.atTop :=
  Real.tendsto_log_atTop.comp tendsto_natCast_atTop_atTop

theorem tendsto_log_rpow_div_rpow (k : ℝ) {a : ℝ} (ha : 0 < a) :
    Filter.Tendsto (fun n : ℕ => (Real.log (n : ℝ)) ^ k / (n : ℝ) ^ a) Filter.atTop (nhds 0) := by
  have h := (isLittleO_log_rpow_rpow_atTop k ha).tendsto_div_nhds_zero
  exact h.comp tendsto_natCast_atTop_atTop

theorem eventually_log_pow_div_rpow_le (k : ℝ) {a : ℝ} (ha : 0 < a) {ε : ℝ} (hε : 0 < ε) :
    ∃ n₀ : ℕ, ∀ n : ℕ, n₀ ≤ n → (Real.log (n : ℝ)) ^ k / (n : ℝ) ^ a ≤ ε :=
  Filter.eventually_atTop.1 ((tendsto_log_rpow_div_rpow k ha).eventually (ge_mem_nhds hε))

theorem eventually_n_rpow_dominates_log {a C : ℝ} (ha : 0 < a) (hC : 0 < C) (k : ℝ) :
    ∃ n₀ : ℕ, ∀ n : ℕ, n₀ ≤ n → C * (Real.log (n : ℝ)) ^ k ≤ (n : ℝ) ^ a := by
  obtain ⟨n0, hn0⟩ := eventually_log_pow_div_rpow_le k ha (ε := 1 / C) (by positivity)
  refine ⟨max n0 1, fun n hn => ?_⟩
  have h := hn0 n (le_trans (le_max_left _ _) hn)
  have hn1 : (0 : ℝ) < n := by
    have : 1 ≤ n := le_trans (le_max_right _ _) hn
    exact_mod_cast this
  have hpos : (0 : ℝ) < (n : ℝ) ^ a := Real.rpow_pos_of_pos hn1 _
  rw [div_le_iff₀ hpos] at h
  have : C * (Real.log (n : ℝ)) ^ k ≤ C * (1 / C * (n : ℝ) ^ a) :=
    mul_le_mul_of_nonneg_left h hC.le
  have e : C * (1 / C * (n : ℝ) ^ a) = (n : ℝ) ^ a := by field_simp
  linarith

theorem eventually_q_ge_s {cw : ℝ} (hcw : 0 < cw) (s : ℕ) :
    ∃ n₀ : ℕ, ∀ n : ℕ, n₀ ≤ n → s ≤ p1_q s cw n ∧ (s : ℝ) ≤ cw * Real.log n := by
  obtain ⟨n0, hn0⟩ := Filter.eventually_atTop.1
    (tendsto_log_cast.eventually (Filter.eventually_ge_atTop ((s : ℝ) / cw)))
  refine ⟨n0, fun n hn => ?_⟩
  have hl : (s : ℝ) / cw ≤ Real.log n := hn0 n hn
  have hl2 : (s : ℝ) ≤ cw * Real.log n := by
    rw [div_le_iff₀ hcw, mul_comm] at hl; exact hl
  have hlog0 : 0 ≤ Real.log n :=
    le_trans (div_nonneg (Nat.cast_nonneg _) hcw.le) hl
  refine ⟨?_, hl2⟩
  unfold p1_q
  apply Nat.le_floor
  have h1 : (0 : ℝ) ≤ (s : ℝ) * Real.log n := mul_nonneg (Nat.cast_nonneg _) hlog0
  have e : (cw + (s : ℝ)) * Real.log n = cw * Real.log n + (s : ℝ) * Real.log n := by ring
  rw [e]
  linarith

theorem eventually_mbar_le_half_n {cw : ℝ} (hcw : 0 < cw) :
    ∃ n₀ : ℕ, ∀ n : ℕ, n₀ ≤ n → cw * Real.log (n : ℝ) ≤ (n : ℝ) / 2 := by
  obtain ⟨n0, hn0⟩ := eventually_log_pow_div_rpow_le 1 (a := 1) one_pos
    (ε := 1 / (2 * cw)) (by positivity)
  refine ⟨max n0 1, fun n hn => ?_⟩
  have h := hn0 n (le_trans (le_max_left _ _) hn)
  have hn1 : (0 : ℝ) < n := by
    have : 1 ≤ n := le_trans (le_max_right _ _) hn
    exact_mod_cast this
  simp only [Real.rpow_one] at h
  rw [div_le_iff₀ hn1] at h
  have h2 : cw * Real.log (n : ℝ) ≤ cw * (1 / (2 * cw) * (n : ℝ)) :=
    mul_le_mul_of_nonneg_left h hcw.le
  have e : cw * (1 / (2 * cw) * (n : ℝ)) = (n : ℝ) / 2 := by field_simp
  linarith

/-! ## CP-A gap-fixed `p1_delta`: dominance and decay -/

theorem deltaE3_le_p1_delta {s : ℕ} {A L cw : ℝ} {n p q : ℕ} {t : ℝ} (_hL : 0 ≤ L)
    (hp2 : 2 ≤ p) (hp : (p : ℝ) ≤ (n : ℝ) ^ A) (hq : q ≤ p1_q s cw n)
    (ht : t ≤ (Real.log n) ^ 2) :
    deltaE3 L n p q t ≤ p1_delta s A L cw n := by
  unfold deltaE3 p1_delta
  have hp1 : (1 : ℝ) ≤ p := by exact_mod_cast (by omega : 1 ≤ p)
  have hlog9p : 0 ≤ Real.log (9 * (p : ℝ)) := Real.log_nonneg (by linarith)
  have hlogle : Real.log (9 * (p : ℝ)) ≤ Real.log (9 * (n : ℝ) ^ A) :=
    Real.log_le_log (by linarith) (by linarith)
  have hqq : (q : ℝ) ≤ (p1_q s cw n : ℝ) := by exact_mod_cast hq
  have hq0' : (0 : ℝ) ≤ (p1_q s cw n : ℝ) := Nat.cast_nonneg _
  have hmul : (q : ℝ) * Real.log (9 * (p : ℝ)) ≤
      (p1_q s cw n : ℝ) * Real.log (9 * (n : ℝ) ^ A) :=
    mul_le_mul hqq hlogle hlog9p hq0'
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply Real.sqrt_le_sqrt
  apply div_le_div_of_nonneg_right _ (Nat.cast_nonneg n)
  linarith

theorem p1_q_le_abs (s : ℕ) (cw : ℝ) (n : ℕ) :
    (p1_q s cw n : ℝ) ≤ |cw + (s : ℝ)| * Real.log n := by
  have hL : 0 ≤ Real.log n := Real.log_natCast_nonneg n
  unfold p1_q
  by_cases hx : 0 ≤ (cw + (s : ℝ)) * Real.log n
  · refine le_trans (Nat.floor_le hx) ?_
    calc (cw + (s : ℝ)) * Real.log n ≤ |(cw + (s : ℝ)) * Real.log n| := le_abs_self _
      _ = |cw + (s : ℝ)| * Real.log n := by rw [abs_mul, abs_of_nonneg hL]
  · have : ⌊(cw + (s : ℝ)) * Real.log n⌋₊ = 0 := Nat.floor_eq_zero.2 (by linarith [not_le.1 hx])
    rw [this]
    simp only [Nat.cast_zero]
    positivity

theorem tendsto_p1_delta_inner (s : ℕ) (A cw : ℝ) :
    Filter.Tendsto
      (fun n : ℕ => (((p1_q s cw n : ℝ) * Real.log (9 * (n : ℝ) ^ A) + (Real.log n) ^ 2 + 3) /
        (n : ℝ))) Filter.atTop (nhds 0) := by
  set c : ℝ := |cw + (s : ℝ)| with hc
  have hc0 : 0 ≤ c := abs_nonneg _
  have h1 : Filter.Tendsto (fun n : ℕ => (Real.log (n : ℝ)) ^ (1 : ℝ) / (n : ℝ) ^ (1 : ℝ))
      Filter.atTop (nhds 0) := tendsto_log_rpow_div_rpow 1 one_pos
  have h2 : Filter.Tendsto (fun n : ℕ => (Real.log (n : ℝ)) ^ (2 : ℝ) / (n : ℝ) ^ (1 : ℝ))
      Filter.atTop (nhds 0) := tendsto_log_rpow_div_rpow 2 one_pos
  have h3 : Filter.Tendsto (fun n : ℕ => 1 / (n : ℝ)) Filter.atTop (nhds 0) := by
    simp only [one_div]
    exact tendsto_inv_atTop_zero.comp tendsto_natCast_atTop_atTop
  simp only [Real.rpow_one] at h1
  have h2' : Filter.Tendsto (fun n : ℕ => (Real.log (n : ℝ)) ^ 2 / (n : ℝ)) Filter.atTop
      (nhds 0) := by
    refine h2.congr (fun n => ?_)
    simp only [Real.rpow_one]
    norm_cast
  have hb : Filter.Tendsto
      (fun n : ℕ => (c * Real.log 9) * (Real.log (n : ℝ) / (n : ℝ)) +
        (c * |A| + 1) * ((Real.log (n : ℝ)) ^ 2 / (n : ℝ)) + 3 * (1 / (n : ℝ)))
      Filter.atTop (nhds 0) := by
    have := ((h1.const_mul (c * Real.log 9)).add (h2'.const_mul (c * |A| + 1))).add
      (h3.const_mul 3)
    simpa using this
  refine squeeze_zero_norm' ?_ hb
  filter_upwards [Filter.eventually_ge_atTop 1] with n hn
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
  have hL : 0 ≤ Real.log n := Real.log_natCast_nonneg n
  have hlogn : Real.log (9 * (n : ℝ) ^ A) = Real.log 9 + A * Real.log n := by
    rw [Real.log_mul (by norm_num) (Real.rpow_pos_of_pos hn0 A).ne', Real.log_rpow hn0]
  have hq0 : (0 : ℝ) ≤ (p1_q s cw n : ℝ) := Nat.cast_nonneg _
  have hqc : (p1_q s cw n : ℝ) ≤ c * Real.log n := p1_q_le_abs s cw n
  have hl9 : 0 ≤ Real.log 9 := Real.log_nonneg (by norm_num)
  have hA1 : -(|A| * Real.log n) ≤ A * Real.log n :=
    by nlinarith [neg_abs_le A, mul_le_mul_of_nonneg_right (neg_abs_le A) hL]
  have hA2 : A * Real.log n ≤ |A| * Real.log n :=
    mul_le_mul_of_nonneg_right (le_abs_self A) hL
  have habsA : |Real.log 9 + A * Real.log n| ≤ Real.log 9 + |A| * Real.log n :=
    abs_le.2 ⟨by linarith, by linarith⟩
  have hX : |(p1_q s cw n : ℝ) * (Real.log 9 + A * Real.log n)| ≤
      c * Real.log n * (Real.log 9 + |A| * Real.log n) := by
    rw [abs_mul, abs_of_nonneg hq0]
    exact mul_le_mul hqc habsA (abs_nonneg _)
      (mul_nonneg hc0 hL)
  have hnum : |(p1_q s cw n : ℝ) * Real.log (9 * (n : ℝ) ^ A) + (Real.log n) ^ 2 + 3| ≤
      c * Real.log 9 * Real.log n + (c * |A| + 1) * (Real.log n) ^ 2 + 3 := by
    rw [hlogn]
    have hsq : 0 ≤ (Real.log n) ^ 2 := sq_nonneg _
    have hXu := (abs_le.1 hX).2
    have hXl := (abs_le.1 hX).1
    refine abs_le.2 ⟨?_, ?_⟩
    · nlinarith [hsq, hXl, mul_nonneg hc0 (mul_nonneg hL hl9),
        mul_nonneg (mul_nonneg hc0 (abs_nonneg A)) hsq]
    · nlinarith [hsq, hXu]
  have hrhs : (c * Real.log 9) * (Real.log (n : ℝ) / (n : ℝ)) +
        (c * |A| + 1) * ((Real.log (n : ℝ)) ^ 2 / (n : ℝ)) + 3 * (1 / (n : ℝ)) =
      (c * Real.log 9 * Real.log n + (c * |A| + 1) * (Real.log n) ^ 2 + 3) / (n : ℝ) := by
    ring
  rw [Real.norm_eq_abs, abs_div, abs_of_pos hn0, hrhs]
  exact div_le_div_of_nonneg_right hnum hn0.le

theorem tendsto_p1_delta_zero (s : ℕ) (A L cw : ℝ) :
    Filter.Tendsto (p1_delta s A L cw) Filter.atTop (nhds 0) := by
  have h := ((Real.continuous_sqrt.tendsto 0).comp (tendsto_p1_delta_inner s A cw)).const_mul
    (51 * L ^ 2)
  rw [Real.sqrt_zero, mul_zero] at h
  exact h

theorem tendsto_p1_vkbar (s : ℕ) (A L K varkappa cw : ℝ) :
    Filter.Tendsto (p1_vkbar s A L K varkappa cw) Filter.atTop (nhds varkappa) := by
  have h := tendsto_log_rpow_div_rpow 1 (a := 1 / 2) (by norm_num)
  have e : ∀ n : ℕ, (Real.log (n : ℝ)) ^ (1 : ℝ) / (n : ℝ) ^ ((1 : ℝ) / 2) =
      Real.log n / Real.sqrt n := by
    intro n; rw [Real.rpow_one, Real.sqrt_eq_rpow]
  have h2 : Filter.Tendsto (fun n : ℕ => Real.log (n : ℝ) / Real.sqrt n) Filter.atTop
      (nhds 0) := h.congr e
  have h3 := (tendsto_const_nhds (x := varkappa)).add
    (h2.const_mul (24 * bSC L K ^ 3 * p1_CR s A cw))
  simp only [mul_zero, add_zero] at h3
  refine h3.congr (fun n => ?_)
  unfold p1_vkbar
  ring

theorem p1_margin_lt_one {A varkappa : ℝ} (hA : 1 ≤ A) (hv : 1 ≤ varkappa)
    (hv2 : varkappa < 1 + 1 / (2 * A)) :
    (1 + varkappa * p1_lam A varkappa) / 2 < 1 := by
  have hv0 : 0 < varkappa := by linarith
  have h := p1_lam_lt_inv hA hv hv2
  have h1 : p1_lam A varkappa * varkappa < 1 := (lt_div_iff₀ hv0).1 h
  linarith

theorem eventually_vkbar_mul_lam_lt_one (s : ℕ) {A L K varkappa cw : ℝ} (hA : 1 ≤ A)
    (hv : 1 ≤ varkappa) (hv2 : varkappa < 1 + 1 / (2 * A)) :
    ∃ n₀ : ℕ, ∀ n : ℕ, n₀ ≤ n →
      p1_vkbar s A L K varkappa cw n * p1_lam A varkappa ≤
          (1 + varkappa * p1_lam A varkappa) / 2 ∧
        p1_vkbar s A L K varkappa cw n * p1_lam A varkappa < 1 := by
  have hm := p1_margin_lt_one hA hv hv2
  have hv0 : 0 < varkappa := by linarith
  have h1 : p1_lam A varkappa * varkappa < 1 :=
    (lt_div_iff₀ hv0).1 (p1_lam_lt_inv hA hv hv2)
  have hlt : varkappa * p1_lam A varkappa < (1 + varkappa * p1_lam A varkappa) / 2 := by
    linarith
  have ht := (tendsto_p1_vkbar s A L K varkappa cw).mul_const (p1_lam A varkappa)
  obtain ⟨n0, hn0⟩ := Filter.eventually_atTop.1 (ht.eventually (gt_mem_nhds hlt))
  refine ⟨n0, fun n hn => ?_⟩
  have := hn0 n hn
  exact ⟨this.le, lt_trans this hm⟩

theorem eventually_p1_delta_small (s : ℕ) (A L cw : ℝ) {cψ : ℝ} (hψ : 0 < cψ) :
    ∃ n₀ : ℕ, ∀ n : ℕ, n₀ ≤ n →
      p1_delta s A L cw n ≤ min (1 / 4) (cψ / 8) ∧ p1_delta s A L cw n ≤ 1 / 2 := by
  have hpos : 0 < min (1 / 4 : ℝ) (cψ / 8) := lt_min (by norm_num) (by linarith)
  obtain ⟨n0, hn0⟩ := Filter.eventually_atTop.1
    ((tendsto_p1_delta_zero s A L cw).eventually (ge_mem_nhds hpos))
  refine ⟨n0, fun n hn => ?_⟩
  have h := hn0 n hn
  exact ⟨h, le_trans h (le_trans (min_le_left _ _) (by norm_num))⟩

theorem eventually_rNKappa_tendsto_zero {A varkappa : ℝ} (hA : 1 ≤ A) (hv : 1 ≤ varkappa)
    (hv2 : varkappa < 1 + 1 / (2 * A)) (p : ℕ → ℕ)
    (hp : ∀ᶠ n : ℕ in Filter.atTop, 2 ≤ p n ∧ (p n : ℝ) ≤ (n : ℝ) ^ A) :
    Filter.Tendsto (fun n : ℕ => rNKappa n (p n) varkappa) Filter.atTop (nhds 0) := by
  have hθ := thetaKappa_pos hA hv2
  refine squeeze_zero' (Filter.Eventually.of_forall fun n => ?_) ?_
    (tendsto_log_rpow_div_rpow (varkappa / 2) hθ)
  · unfold rNKappa
    exact mul_nonneg (Real.rpow_nonneg (Nat.cast_nonneg _) _) (Real.sqrt_nonneg _)
  · filter_upwards [hp, Filter.eventually_ge_atTop 1] with n hpn hn
    exact rNKappa_le_envelope hn hv hpn.1 hpn.2

end Cor2G
end SmcBvs
