import SmcBvs.Cor2G.Part1.Base

/-!
# Corollary 2G, Part I: constants, sequence envelopes and the threshold `n_I`

`LEAN_SKETCH_PART1.md` v5 §§2.2–2.4, §3, §4.1 (file **Thresholds**); `A_linecheck_part1.md` §§2.2–2.4, §6.

* §2.1 constants: positivity, monotonicity, and the algebraic relations used in §§2.5–2.8 (`p1_cH_mul_M0_ge`,
  `p1_Cstar_sq_eq`, `p1_Cj_mul_theta`, `p1_cD_eq`, ...); the new constants `C_W`, `C_𝔮`, `ρ_u` and the restated `C_R`.
* §3.1 selection constants (`p1_CselKappa`, `j0kappa`, `rNKappa`, `log_rN`) and the margins retargeted to
  `c = C_β²/16` (review note N3).
* CP-A gap-fixed `p1_delta`: dominance of `deltaE3` and decay to `0`.
* `P1D`: the eventual-inequality helpers (`ev_log_ge` is used by `exists_nA`, review note (ii)).
* `P1Par`: positivity/identities of the accessors, envelopes of the sequences, `ev_CondI`, `exists_nI`.
* `CondI`: the scalar consequences of `n ≥ n_I` used by Lemmas 2.1, 2.2, the superset lemma and §3.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Filter Topology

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

theorem p1_Cj_pos {A varkappa : ℝ} (hA : 1 ≤ A) (hv : 1 ≤ varkappa)
    (hv2 : varkappa < 1 + 1 / (2 * A)) : 0 < p1_Cj A varkappa := by
  unfold p1_Cj
  exact div_pos (by linarith) (thetaKappa_pos hA hv2)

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

/-! ## New and restated constants (`C_W`, `C_R`, `C_𝔮`, `ρ_u`; sketch §5) -/

theorem p1_CW_pos (s : ℕ) {A : ℝ} (hA : 0 ≤ A) : 0 < p1_CW s A := by
  unfold p1_CW
  have hs : (0 : ℝ) ≤ s := Nat.cast_nonneg s
  have : 0 ≤ ((s : ℝ) + 1) * (A + 1) := mul_nonneg (by linarith) (by linarith)
  linarith

theorem p1_CW_ge_36 (s : ℕ) {A : ℝ} (hA : 1 ≤ A) : 36 ≤ p1_CW s A := by
  unfold p1_CW
  have hs : (0 : ℝ) ≤ s := Nat.cast_nonneg s
  have h1 : 0 ≤ (s : ℝ) * (A + 1) := mul_nonneg hs (by linarith)
  have e : ((s : ℝ) + 1) * (A + 1) = (s : ℝ) * (A + 1) + (A + 1) := by ring
  linarith

theorem p1_CR_pos (s : ℕ) {A cw : ℝ} (hA : 0 ≤ A) (hcw : 0 < cw) : 0 < p1_CR s A cw := by
  unfold p1_CR
  have h := p1_CW_pos s hA
  have hs : (0 : ℝ) ≤ s := Nat.cast_nonneg s
  exact Real.sqrt_pos.2 (mul_pos h (by linarith))

theorem p1_CR_sq (s : ℕ) {A cw : ℝ} (hA : 0 ≤ A) (hcw : 0 ≤ cw) :
    p1_CR s A cw ^ 2 = p1_CW s A * (cw + (s : ℝ) + 1) := by
  unfold p1_CR
  have h := p1_CW_pos s hA
  have hs : (0 : ℝ) ≤ s := Nat.cast_nonneg s
  exact Real.sq_sqrt (mul_nonneg h.le (by linarith))

theorem p1_Cq_pos (s : ℕ) {A cψ varkappa : ℝ} (hA : 0 ≤ A) (hψ : 0 < cψ) :
    0 < p1_Cq s A cψ varkappa := by
  unfold p1_Cq
  have hW := p1_CW_pos s hA
  have hcD := p1_cD_pos hψ
  have hnum : 0 < (4 * Real.exp 1 * p1_CW s A) ^ (varkappa / 2) :=
    Real.rpow_pos_of_pos (by positivity) _
  have hden : 0 < 2 * Real.sqrt (p1_cD cψ) := by
    have := Real.sqrt_pos.2 hcD; linarith
  exact div_pos hnum hden

/-- `C_𝔮 ≥ 1`: the numerator is at least `(4 · 2 · 36)^{1/2} ≥ 2` and the denominator `2 √c_D < 2`. -/
theorem p1_Cq_ge_one (s : ℕ) {A cψ varkappa : ℝ} (hA : 1 ≤ A) (hψ : 0 < cψ) (hv : 1 ≤ varkappa) :
    1 ≤ p1_Cq s A cψ varkappa := by
  have hW := p1_CW_ge_36 s hA
  have he : 2 ≤ Real.exp 1 := by have := Real.add_one_le_exp (1 : ℝ); linarith
  have hX : 4 ≤ 4 * Real.exp 1 * p1_CW s A := by
    have := mul_le_mul he hW (by norm_num) (by linarith : (0 : ℝ) ≤ Real.exp 1)
    linarith
  have hX1 : 1 ≤ 4 * Real.exp 1 * p1_CW s A := by linarith
  have hnum : 2 ≤ (4 * Real.exp 1 * p1_CW s A) ^ (varkappa / 2) := by
    have h1 : (4 * Real.exp 1 * p1_CW s A) ^ ((1 : ℝ) / 2) ≤
        (4 * Real.exp 1 * p1_CW s A) ^ (varkappa / 2) :=
      Real.rpow_le_rpow_of_exponent_le hX1 (by linarith)
    have h2 : 2 ≤ (4 * Real.exp 1 * p1_CW s A) ^ ((1 : ℝ) / 2) := by
      rw [← Real.sqrt_eq_rpow]
      calc (2 : ℝ) = Real.sqrt (2 ^ 2) := (Real.sqrt_sq (by norm_num)).symm
        _ ≤ Real.sqrt (4 * Real.exp 1 * p1_CW s A) := Real.sqrt_le_sqrt (by linarith)
    linarith
  have hcD := p1_cD_pos hψ
  have hden0 : 0 < 2 * Real.sqrt (p1_cD cψ) := by have := Real.sqrt_pos.2 hcD; linarith
  have hden : 2 * Real.sqrt (p1_cD cψ) ≤ 2 := by
    have : Real.sqrt (p1_cD cψ) ≤ 1 := by
      calc Real.sqrt (p1_cD cψ) ≤ Real.sqrt 1 := Real.sqrt_le_sqrt (p1_cD_lt_one hψ).le
        _ = 1 := Real.sqrt_one
    linarith
  unfold p1_Cq
  rw [le_div_iff₀ hden0, one_mul]
  linarith

theorem p1_rhou_pos {cψ κbar : ℝ} (hψ : 0 < cψ) (hκ : 0 ≤ κbar) : 0 < p1_rhou cψ κbar := by
  unfold p1_rhou
  have hg := p1_g0_pos hψ
  have h1 : 0 < 1 + 1 / p1_g0 cψ := by
    have : 0 < 1 / p1_g0 cψ := by positivity
    linarith
  have h2 : 0 < p1_ME κbar + 1 := by unfold p1_ME; linarith
  exact mul_pos (mul_pos two_pos h1) h2

/-- `e⁸ ≥ 256` (from `e ≥ 2`). -/
theorem exp8_ge : (256 : ℝ) ≤ Real.exp 8 := by
  have e : Real.exp 8 = Real.exp 1 ^ 8 := by rw [← Real.exp_nat_mul]; norm_num
  have h2 : (2 : ℝ) ≤ Real.exp 1 := by have := Real.add_one_le_exp (1 : ℝ); linarith
  rw [e]
  calc (256 : ℝ) = 2 ^ 8 := by norm_num
    _ ≤ Real.exp 1 ^ 8 := pow_le_pow_left₀ (by norm_num) h2 8

/-! ## `r_{n,ϰ}`: logarithm and positivity (N3: `log_rN` is kept) -/

/-- `log r_{n,ϰ} = (ϰ - 1) log p + (ϰ/2) log log n - (1/2) log n`. -/
theorem log_rN {n p : ℕ} (vk : ℝ) (hn : 1 < Real.log n) (hp : 1 ≤ p) :
    Real.log (rNKappa n p vk) =
      (vk - 1) * Real.log p + vk / 2 * Real.log (Real.log n) - Real.log n / 2 := by
  have hl0 : 0 < Real.log n := by linarith
  have hn0 : (0 : ℝ) < n := by
    by_contra h
    push_neg at h
    have : (n : ℝ) = 0 := le_antisymm h (Nat.cast_nonneg n)
    rw [this, Real.log_zero] at hn
    linarith
  have hp0 : (0 : ℝ) < p := by exact_mod_cast hp
  unfold rNKappa
  have hx : 0 < Real.log n ^ vk / n := by positivity
  rw [Real.log_mul (by positivity) (Real.sqrt_pos.mpr hx).ne', Real.log_rpow hp0, Real.log_sqrt hx.le,
    Real.log_div (by positivity) hn0.ne', Real.log_rpow hl0]
  ring

theorem rNKappa_pos {n p : ℕ} (vk : ℝ) (hn : 1 < Real.log n) (hp : 1 ≤ p) : 0 < rNKappa n p vk := by
  have hl0 : 0 < Real.log n := by linarith
  have hn0 : (0 : ℝ) < n := by
    by_contra h
    push_neg at h
    have : (n : ℝ) = 0 := le_antisymm h (Nat.cast_nonneg n)
    rw [this, Real.log_zero] at hn
    linarith
  have hp0 : (0 : ℝ) < p := by exact_mod_cast hp
  unfold rNKappa
  have : 0 < Real.log n ^ vk / n := by positivity
  exact mul_pos (Real.rpow_pos_of_pos hp0 _) (Real.sqrt_pos.mpr this)

theorem rNKappa_nonneg (n p : ℕ) (vk : ℝ) : 0 ≤ rNKappa n p vk := by
  unfold rNKappa
  exact mul_nonneg (Real.rpow_nonneg (Nat.cast_nonneg _) _) (Real.sqrt_nonneg _)

/-! ## §3.1 margins retargeted to `c = C_β²/16` (N3) -/

/-- `c_0^ϰ(s₀, A) < C_β²/16` for `1 ≤ s₀ ≤ s` when `C_sel(s, A, ϰ) < C_β`. -/
theorem c0Sel_lt_cc {s s0 : ℕ} {A vk Cβ : ℝ} (hC : p1_CselKappa s A vk < Cβ) (h1 : 1 ≤ s0)
    (hs : s0 ≤ s) : p1_c0Sel s0 A vk < Cβ ^ 2 / 16 := by
  have h4 := p1_CselKappa_ge_c0Sel (A := A) (varkappa := vk) h1 hs
  have hlt : 4 * Real.sqrt (p1_c0Sel s0 A vk) < Cβ := lt_of_le_of_lt h4 hC
  rcases le_or_gt 0 (p1_c0Sel s0 A vk) with hc | hc
  · have hsq := Real.sq_sqrt hc
    have hs0 := Real.sqrt_nonneg (p1_c0Sel s0 A vk)
    have hpos : 0 < Cβ + 4 * Real.sqrt (p1_c0Sel s0 A vk) := by linarith
    nlinarith [mul_pos (sub_pos.2 hlt) hpos]
  · have : 0 ≤ Cβ ^ 2 / 16 := by positivity
    linarith

theorem four_vk_Cst_lt_cc {s s0 : ℕ} {A vk Cβ : ℝ} (hC : p1_CselKappa s A vk < Cβ) (h1 : 1 ≤ s0)
    (hs : s0 ≤ s) : 4 * vk * p1_CstarSel s0 A vk < Cβ ^ 2 / 16 :=
  lt_of_le_of_lt (le_max_left _ _) (c0Sel_lt_cc hC h1 hs)

theorem thirtytwo_margin_lt_cc {s s0 : ℕ} {A vk Cβ : ℝ} (hC : p1_CselKappa s A vk < Cβ)
    (h1 : 1 ≤ s0) (hs : s0 ≤ s) : 32 * ((s0 : ℝ) * (A + 1) + 2) < Cβ ^ 2 / 16 :=
  lt_of_le_of_lt (le_max_right _ _) (c0Sel_lt_cc hC h1 hs)

/-! ## `P1D`: eventual-inequality helpers (from `Dist.lean` and the W1-B staging file) -/

namespace P1D

lemma tendsto_log_nat : Tendsto (fun n : ℕ => Real.log n) atTop atTop :=
  Real.tendsto_log_atTop.comp tendsto_natCast_atTop_atTop

lemma ev_log_ge (c : ℝ) : ∀ᶠ n : ℕ in atTop, c ≤ Real.log n :=
  tendsto_log_nat.eventually_ge_atTop c

lemma ev_nat_ge (c : ℝ) : ∀ᶠ n : ℕ in atTop, c ≤ (n : ℝ) :=
  tendsto_natCast_atTop_atTop.eventually_ge_atTop c

/-- `(log n)^k ≤ c n` eventually, for every `c > 0`. -/
lemma ev_logpow_le (k : ℕ) {c : ℝ} (hc : 0 < c) :
    ∀ᶠ n : ℕ in atTop, Real.log n ^ k ≤ c * n := by
  have h := (Real.tendsto_pow_log_div_mul_add_atTop 1 0 k one_ne_zero).comp
    tendsto_natCast_atTop_atTop
  have h2 := h.eventually (gt_mem_nhds hc)
  filter_upwards [h2, ev_nat_ge 1] with n hn hn1
  simp only [Function.comp, one_mul, add_zero] at hn
  have hpos : (0 : ℝ) < n := by linarith
  rw [div_lt_iff₀ hpos] at hn
  linarith

/-- `c (log n)^k ≤ η n` eventually (`c ≥ 0`, `η > 0`). -/
lemma ev_c_logpow_le (k : ℕ) {c η : ℝ} (hc : 0 ≤ c) (hη : 0 < η) :
    ∀ᶠ n : ℕ in atTop, c * Real.log n ^ k ≤ η * n := by
  filter_upwards [ev_logpow_le k (c := η / (c + 1)) (by positivity), ev_log_ge 0] with n h1 h2
  have hl : 0 ≤ Real.log n ^ k := pow_nonneg h2 k
  calc c * Real.log n ^ k ≤ (c + 1) * Real.log n ^ k := by nlinarith
    _ ≤ (c + 1) * (η / (c + 1) * n) := mul_le_mul_of_nonneg_left h1 (by linarith)
    _ = η * n := by field_simp

/-- `(log n)^a ≤ c n^b` eventually (`b > 0`, `c > 0`). -/
lemma ev_log_rpow_le (a b c : ℝ) (hb : 0 < b) (hc : 0 < c) :
    ∀ᶠ n : ℕ in atTop, Real.log n ^ a ≤ c * (n : ℝ) ^ b := by
  have h := (isLittleO_log_rpow_rpow_atTop a hb).bound hc
  have h2 : ∀ᶠ x : ℝ in atTop, Real.log x ^ a ≤ c * x ^ b := by
    filter_upwards [h, eventually_ge_atTop (1 : ℝ)] with x hx hx1
    have hl : 0 ≤ Real.log x := Real.log_nonneg hx1
    rwa [Real.norm_of_nonneg (Real.rpow_nonneg hl a),
      Real.norm_of_nonneg (Real.rpow_nonneg (by linarith) b)] at hx
  exact tendsto_natCast_atTop_atTop.eventually h2

/-- `c (log n)^k ≤ η √n` eventually (`c ≥ 0`, `η > 0`). -/
lemma ev_c_logpow_le_sqrt (k : ℕ) {c η : ℝ} (hc : 0 ≤ c) (hη : 0 < η) :
    ∀ᶠ n : ℕ in atTop, c * Real.log n ^ k ≤ η * Real.sqrt n := by
  filter_upwards [ev_log_rpow_le (k : ℝ) (1 / 2) (η / (c + 1)) (by norm_num) (by positivity),
    ev_log_ge 0] with n h h0
  rw [Real.rpow_natCast, ← Real.sqrt_eq_rpow] at h
  have hl : 0 ≤ Real.log n ^ k := pow_nonneg h0 k
  calc c * Real.log n ^ k ≤ (c + 1) * Real.log n ^ k := by nlinarith
    _ ≤ (c + 1) * (η / (c + 1) * Real.sqrt n) := mul_le_mul_of_nonneg_left h (by linarith)
    _ = η * Real.sqrt n := by field_simp

/-- `n^a ≥ c` eventually (`a > 0`). -/
lemma ev_rpow_ge {a : ℝ} (ha : 0 < a) (c : ℝ) : ∀ᶠ n : ℕ in atTop, c ≤ (n : ℝ) ^ a :=
  ((tendsto_rpow_atTop ha).comp tendsto_natCast_atTop_atTop).eventually_ge_atTop c

/-- `C (log n)^a n^{-θ} ≤ ε` eventually (`θ, C, ε > 0`). -/
lemma ev_logrpow_mul_rpow_neg_le (a θ C ε : ℝ) (hθ : 0 < θ) (hC : 0 < C) (hε : 0 < ε) :
    ∀ᶠ n : ℕ in atTop, C * Real.log n ^ a * (n : ℝ) ^ (-θ) ≤ ε := by
  filter_upwards [ev_log_rpow_le a θ (ε / C) hθ (by positivity), ev_nat_ge 1] with n h h1
  have hp : 0 < (n : ℝ) ^ θ := Real.rpow_pos_of_pos (by linarith) θ
  rw [mul_right_comm, Real.rpow_neg (by linarith)]
  calc C * ((n : ℝ) ^ θ)⁻¹ * Real.log n ^ a ≤ C * ((n : ℝ) ^ θ)⁻¹ * (ε / C * (n : ℝ) ^ θ) := by
        gcongr
    _ = ε := by field_simp

/-- `x ≤ √y` from `x² ≤ y` (`x ≥ 0`). -/
lemma le_sqrt_of_sq_le {x y : ℝ} (hx : 0 ≤ x) (h : x ^ 2 ≤ y) : x ≤ Real.sqrt y := by
  calc x = Real.sqrt (x ^ 2) := (Real.sqrt_sq hx).symm
    _ ≤ Real.sqrt y := Real.sqrt_le_sqrt h

/-- `√x ≤ y` from `x ≤ y²` (`y ≥ 0`). -/
lemma sqrt_le_of_le_sq {x y : ℝ} (hy : 0 ≤ y) (h : x ≤ y ^ 2) : Real.sqrt x ≤ y := by
  calc Real.sqrt x ≤ Real.sqrt (y ^ 2) := Real.sqrt_le_sqrt h
    _ = y := Real.sqrt_sq hy

/-- `c · log n / √n ≤ η` eventually (`c ≥ 0`, `η > 0`). -/
lemma ev_log_div_sqrt {c η : ℝ} (hc : 0 ≤ c) (hη : 0 < η) :
    ∀ᶠ n : ℕ in atTop, c * Real.log n ≤ η * Real.sqrt n := by
  filter_upwards [ev_logpow_le 2 (c := η ^ 2 / (c ^ 2 + 1)) (by positivity), ev_log_ge 0,
    ev_nat_ge 1] with n h1 h2 h3
  have hn : (0 : ℝ) ≤ n := by linarith
  have hsq : (c * Real.log n) ^ 2 ≤ (η * Real.sqrt n) ^ 2 := by
    rw [mul_pow, mul_pow, Real.sq_sqrt hn]
    have hc2 : c ^ 2 ≤ c ^ 2 + 1 := by linarith
    have : c ^ 2 * Real.log n ^ 2 ≤ (c ^ 2 + 1) * Real.log n ^ 2 :=
      mul_le_mul_of_nonneg_right hc2 (sq_nonneg _)
    have h4 : (c ^ 2 + 1) * Real.log n ^ 2 ≤ η ^ 2 * n := by
      have := mul_le_mul_of_nonneg_left h1 (by positivity : (0 : ℝ) ≤ c ^ 2 + 1)
      calc (c ^ 2 + 1) * Real.log n ^ 2 ≤ (c ^ 2 + 1) * (η ^ 2 / (c ^ 2 + 1) * n) := this
        _ = η ^ 2 * n := by field_simp
    linarith
  have hcl : 0 ≤ c * Real.log n := mul_nonneg hc h2
  exact (pow_le_pow_iff_left₀ hcl (by positivity) two_ne_zero).mp hsq

/-- `n^{-a} ≤ ε` eventually (`a > 0`, `ε > 0`). -/
lemma ev_rpow_small {a : ℝ} (ha : 0 < a) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ n : ℕ in atTop, (n : ℝ) ^ (-a) ≤ ε := by
  filter_upwards [ev_rpow_ge ha ε⁻¹, ev_nat_ge 1] with n h h1
  have hn0 : (0 : ℝ) < n := by linarith
  rw [Real.rpow_neg hn0.le, inv_eq_one_div]
  calc 1 / (n : ℝ) ^ a ≤ 1 / ε⁻¹ := div_le_div_of_nonneg_left zero_le_one (inv_pos.mpr hε) h
    _ = ε := by rw [one_div, inv_inv]

end P1D

/-! ## `P1Par`: positivity and identities of the accessors -/

namespace P1Par

variable (P : P1Par)

open P1D

lemma A_pos : 0 < P.A := lt_of_lt_of_le one_pos P.hA
lemma vk_pos : 0 < P.vk := lt_of_lt_of_le one_pos P.hvk1
lemma K_pos : 0 < P.K := lt_of_lt_of_le one_pos P.hK

lemma th_pos : 0 < P.th := by
  have hA := P.A_pos
  have h2 := P.hvk2
  unfold th thetaKappa
  have : P.A * (P.vk - 1) < P.A * (1 / (2 * P.A)) := mul_lt_mul_of_pos_left (by linarith) hA
  have e : P.A * (1 / (2 * P.A)) = 1 / 2 := by field_simp
  linarith

lemma th_le_half : P.th ≤ 1 / 2 := by
  unfold th thetaKappa
  have := mul_nonneg P.A_pos.le (sub_nonneg.mpr P.hvk1)
  linarith

lemma vk_lt : P.vk < 3 / 2 := by
  have hA := P.A_pos
  have : 1 / (2 * P.A) ≤ 1 / 2 := by
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]; linarith [P.hA]
  linarith [P.hvk2]

/-- `C_j ϑ / (4ϰ) = 4`. -/
lemma Cj_th : P.Cj * P.th / (4 * P.vk) = 4 := by
  have h1 := P.th_pos; have h2 := P.vk_pos
  unfold Cj p1_Cj
  have hth : thetaKappa P.A P.vk = P.th := rfl
  rw [hth, div_mul_cancel₀ _ h1.ne', div_eq_iff (by positivity)]
  ring

lemma Cj_pos : 0 < P.Cj := by
  unfold Cj p1_Cj; have := P.th_pos; have := P.vk_pos; positivity

lemma CN_pos : 0 < P.CN := by unfold CN p1_CN; linarith [P.A_pos]
lemma Cd_eq : P.Cd = P.Cj + 2 := rfl
lemma Cd_pos : 0 < P.Cd := by rw [Cd_eq]; linarith [P.Cj_pos]
lemma CP_eq : P.CP = P.CN * (P.Cd + 1) := rfl
lemma Cx_eq : P.Cx = P.CN * (P.Cd + 2) / 2 := rfl
lemma CP_pos : 0 < P.CP := by rw [CP_eq]; exact mul_pos P.CN_pos (by linarith [P.Cd_pos])
lemma Cx_pos : 0 < P.Cx := by rw [Cx_eq]; have := P.CN_pos; have := P.Cd_pos; positivity
lemma ME_pos : 0 < P.ME := by unfold ME p1_ME; linarith [P.hκbar]
lemma MC_pos : 0 < P.MC := by unfold MC p1_MC; have := P.hcψ; have := P.hκbar; positivity
lemma B_eq : P.B = P.ME + P.MC := rfl
lemma B_pos : 0 < P.B := by rw [B_eq]; linarith [P.ME_pos, P.MC_pos]
lemma g0_pos : 0 < P.g0 := by unfold g0 p1_g0; linarith [P.hcψ]
lemma cD_eq : P.cD = P.g0 / (1 + P.g0) := rfl
lemma cD_pos : 0 < P.cD := by rw [cD_eq]; have := P.g0_pos; positivity
lemma cD_lt_one : P.cD < 1 := by
  rw [cD_eq, div_lt_one (by linarith [P.g0_pos])]; linarith
lemma rhow_eq : P.rhow = 2 * (P.ME + 1) / P.g0 := rfl
lemma rhow_pos : 0 < P.rhow := by rw [rhow_eq]; have := P.ME_pos; have := P.g0_pos; positivity

lemma Lam_ge : 32 * P.Cx ≤ P.Lam ∧ 8 * P.CP ≤ P.Lam ∧ 8 * P.B ≤ P.Lam ∧ 48 / Real.log 2 ≤ P.Lam := by
  unfold Lam p1_Lambda
  refine ⟨?_, ?_, ?_, ?_⟩
  · exact le_trans (le_max_left _ _) (le_max_left _ _)
  · exact le_trans (le_max_right _ _) (le_max_left _ _)
  · exact le_trans (le_max_left _ _) (le_max_right _ _)
  · exact le_trans (le_max_right _ _) (le_max_right _ _)

lemma Lam_pos : 0 < P.Lam := lt_of_lt_of_le (by have := P.Cx_pos; linarith) P.Lam_ge.1

lemma CQ_eq : P.CQ = P.CP + 2 * Real.sqrt (2 * P.Cx * P.Lam) + P.Lam := rfl
lemma bbar_eq : P.bbar = 0.04 * (P.ME + 1) := rfl
lemma Cb_eq : P.Cb = P.bbar + 1 + P.CQ + 29 * P.K ^ 2 := rfl
lemma Cv_eq : P.Cv = 2 * (P.Cb + 6) := rfl
lemma CQ_pos : 0 < P.CQ := by
  rw [CQ_eq]; have := P.CP_pos; have := P.Lam_pos; positivity
lemma bbar_pos : 0 < P.bbar := by rw [bbar_eq]; have := P.ME_pos; positivity
lemma Cb_pos : 0 < P.Cb := by
  rw [Cb_eq]; have := P.bbar_pos; have := P.CQ_pos; positivity
lemma Cv_ge : 12 ≤ P.Cv := by rw [Cv_eq]; linarith [P.Cb_pos]
lemma CX_ge : 4 * (2 * P.Cd + 4 + P.CP + P.Lam) ≤ P.CX ∧ P.Cv ≤ P.CX := by
  unfold CX p1_CX; exact ⟨le_max_left _ _, le_max_right _ _⟩
lemma CX_pos : 0 < P.CX := lt_of_lt_of_le (by linarith [P.Cv_ge]) P.CX_ge.2
lemma Cst_sq : P.Cst ^ 2 = P.CX ^ 2 + P.K ^ 2 + P.CX / 2 := by
  unfold Cst p1_Cstar
  rw [Real.sq_sqrt (by have := P.CX_pos; positivity)]
  rfl
lemma Cst_pos : 0 < P.Cst := by
  unfold Cst p1_Cstar; apply Real.sqrt_pos.mpr; have := P.CX_pos; positivity
lemma M0s_ge : 16 ≤ P.M0s ∧ (P.A + 1) * (P.s : ℝ) ≤ P.M0s ∧ Real.log P.C5 ≤ P.M0s := by
  unfold M0s p1_M0star
  exact ⟨le_max_left _ _, le_trans (le_max_left _ _) (le_max_right _ _),
    le_trans (le_max_right _ _) (le_max_right _ _)⟩
lemma C5_eq : P.C5 = 16 * (4 : ℝ) ^ P.s * Real.exp P.rhow := rfl
lemma bS_ge : 4 ≤ P.bS := by
  unfold bS bSC; nlinarith [P.hL, P.hK]
lemma bS_pos : 0 < P.bS := by linarith [P.bS_ge]

lemma CW_eq : P.CW = 12 * (((P.s : ℝ) + 1) * (P.A + 1) + 1) := rfl
lemma CW_pos : 0 < P.CW := p1_CW_pos P.s P.A_pos.le
lemma CW_ge : 36 ≤ P.CW := p1_CW_ge_36 P.s P.hA
lemma Cq_eq : P.Cq = (4 * Real.exp 1 * P.CW) ^ (P.vk / 2) / (2 * Real.sqrt P.cD) := rfl
lemma Cq_pos : 0 < P.Cq := p1_Cq_pos P.s P.A_pos.le P.hcψ
lemma Cq_ge_one : 1 ≤ P.Cq := p1_Cq_ge_one P.s P.hA P.hcψ P.hvk1
lemma CR_pos : 0 < P.CR := p1_CR_pos P.s P.A_pos.le P.hcw
lemma CR_sq : P.CR ^ 2 = P.CW * (P.cw + P.s + 1) := p1_CR_sq P.s P.A_pos.le P.hcw.le
lemma CR_sq' : P.CR ^ 2 = 12 * (((P.s : ℝ) + 1) * (P.A + 1) + 1) * (P.cw + P.s + 1) := by
  rw [P.CR_sq, P.CW_eq]
lemma rhou_eq : P.rhou = 2 * (1 + 1 / P.g0) * (P.ME + 1) := rfl
lemma rhou_pos : 0 < P.rhou := p1_rhou_pos P.hcψ P.hκbar.le

lemma cH_eq : P.cH = 1 / (4 * P.Cst ^ 2) := rfl
lemma cH_pos : 0 < P.cH := by rw [cH_eq]; have := P.Cst_pos; positivity
lemma M0_eq : P.M0 = max 1 (P.Cst ^ 2 * P.M0s) := rfl
lemma one_le_M0 : 1 ≤ P.M0 := le_max_left _ _

/-! ## `P1Par`: the sequences (equations, signs and envelopes) -/

lemma rho_eq (n : ℕ) : P.rho n = 24 * P.bS ^ 3 * P.CR ^ 3 * (Real.log n) ^ 3 / Real.sqrt n := rfl

lemma Del_eq (n : ℕ) : P.Del n = P.dn n * (3 * P.CR + 3 * P.K) * Real.log n := rfl

lemma hn_eq (n : ℕ) : P.hn n =
    5 * P.dn n * P.CR ^ 2 * (Real.log n) ^ 2 + 2 * (2 * P.CR * Real.log n * P.Del n + P.Del n ^ 2) := rfl

lemma sig_eq (n : ℕ) : P.sig n = (1 / 2) * P.eps3Star n * (P.rhow + P.CR ^ 2 * (Real.log n) ^ 2) +
    (1 / 2) * (1 + P.eps3Star n) * P.hn n := rfl

lemma dn_nonneg (n : ℕ) : 0 ≤ P.dn n := by
  unfold dn p1_delta; have := P.hL; positivity

lemma Del_nonneg (n : ℕ) : 0 ≤ P.Del n := by
  rw [P.Del_eq]
  have := P.dn_nonneg n; have := P.CR_pos; have := P.K_pos
  have hl : 0 ≤ Real.log n := Real.log_natCast_nonneg n
  positivity

lemma hn_nonneg (n : ℕ) : 0 ≤ P.hn n := by
  rw [P.hn_eq]
  have := P.dn_nonneg n; have := P.CR_pos; have := P.Del_nonneg n
  have hl : 0 ≤ Real.log n := Real.log_natCast_nonneg n
  positivity

lemma eps1Star_nonneg (n : ℕ) : 0 ≤ P.eps1Star n := by
  unfold eps1Star eps1; positivity

lemma eps2Star_nonneg (n : ℕ) : 0 ≤ P.eps2Star n := by
  have := P.CN_pos
  have hl : 0 ≤ Real.log n := Real.log_natCast_nonneg n
  unfold eps2Star eps2 eps1
  positivity

lemma qSup_nonneg (p n : ℕ) : 0 ≤ P.qSup p n := by
  unfold qSup
  have := P.cD_pos
  positivity

/-- `ε₁ ≤ ε₁^*` for `t ≤ (log n)²`. -/
lemma eps1_le_eps1Star {n : ℕ} {t : ℝ} (ht : t ≤ (Real.log n) ^ 2) : P.eps1 n t ≤ P.eps1Star n := by
  unfold eps1Star eps1
  exact mul_le_mul_of_nonneg_left
    (Real.sqrt_le_sqrt (div_le_div_of_nonneg_right ht (Nat.cast_nonneg n))) (by positivity)

/-- `ε₂ ≤ ε₂^*` for `t ≤ (log n)²`. -/
lemma eps2_le_eps2Star {n : ℕ} {t : ℝ} (ht : t ≤ (Real.log n) ^ 2) : P.eps2 n t ≤ P.eps2Star n := by
  have h1 := P.eps1_le_eps1Star ht
  have hCN := P.CN_pos
  have h2 : 1.5 * P.CN * ((P.q n : ℝ) * Real.log n + t) / n ≤
      1.5 * P.CN * ((P.q n : ℝ) * Real.log n + (Real.log n) ^ 2) / n := by
    apply div_le_div_of_nonneg_right _ (Nat.cast_nonneg n)
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    linarith
  have e1 : P.eps2Star n = P.eps1Star n + 1.5 * P.CN * ((P.q n : ℝ) * Real.log n + (Real.log n) ^ 2) / n :=
    rfl
  unfold eps2
  rw [e1]
  linarith


/-- `q ≤ (c_w + s) log n` for `n ≥ 1`. -/
lemma q_le (n : ℕ) (hn : 1 ≤ n) : (P.q n : ℝ) ≤ (P.cw + P.s) * Real.log n := by
  unfold q p1_q
  apply Nat.floor_le
  have := Real.log_nonneg (by exact_mod_cast hn : (1 : ℝ) ≤ n)
  have := P.hcw
  positivity

/-- `c_X := (c_w + s)(A + 3) + 4`: `q log(9 n^A) + (log n)² + 3 ≤ c_X (log n)²` for `log n ≥ 3`. -/
def cXd : ℝ := (P.cw + P.s) * (P.A + 3) + 4

lemma cXd_pos : 0 < P.cXd := by unfold cXd; have := P.hcw; have := P.A_pos; positivity

/-- `c_δ := (51 L²)² c_X`. -/
def cdel : ℝ := (51 * P.L ^ 2) ^ 2 * P.cXd

lemma cdel_pos : 0 < P.cdel := by unfold cdel; have := P.cXd_pos; have := P.hL; positivity

lemma inner_le (n : ℕ) (hn : 1 ≤ n) (hl : 3 ≤ Real.log n) :
    (P.q n : ℝ) * Real.log (9 * (n : ℝ) ^ P.A) + Real.log n ^ 2 + 3 ≤ P.cXd * Real.log n ^ 2 := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
  have hlog9 : Real.log (9 * (n : ℝ) ^ P.A) = Real.log 9 + P.A * Real.log n := by
    rw [Real.log_mul (by norm_num) (by positivity), Real.log_rpow hn0]
  have h9 : Real.log 9 ≤ 3 := by
    have h3 : Real.log 3 ≤ 3 / 2 := by
      have := Real.log_le_sub_one_of_pos (show (0 : ℝ) < 3 / Real.exp 1 by positivity)
      rw [Real.log_div (by norm_num) (Real.exp_pos 1).ne', Real.log_exp] at this
      have he : 2.7 ≤ Real.exp 1 := by have := Real.exp_one_gt_d9; linarith
      have : 3 / Real.exp 1 ≤ 3 / 2.7 := div_le_div_of_nonneg_left (by norm_num) (by norm_num) he
      linarith
    have e9 : Real.log 9 = 2 * Real.log 3 := by
      rw [show (9 : ℝ) = 3 ^ 2 by norm_num, Real.log_pow]; norm_num
    linarith
  have hq := P.q_le n hn
  have hql : 0 ≤ (P.q n : ℝ) := Nat.cast_nonneg _
  have hlogpos : 0 ≤ Real.log n := by linarith
  have h1 : Real.log (9 * (n : ℝ) ^ P.A) ≤ (P.A + 3) * Real.log n := by
    rw [hlog9]; nlinarith
  have h2 : (P.q n : ℝ) * Real.log (9 * (n : ℝ) ^ P.A) ≤
      (P.cw + P.s) * Real.log n * ((P.A + 3) * Real.log n) := by
    have hl9 : 0 ≤ Real.log (9 * (n : ℝ) ^ P.A) := by rw [hlog9]; have := P.A_pos; positivity
    exact mul_le_mul hq h1 hl9 (by have := P.hcw; positivity)
  have h3 : (3 : ℝ) ≤ 3 * Real.log n ^ 2 := by nlinarith
  unfold cXd
  nlinarith

/-- `δ_n ≤ √(c_δ (log n)² / n)` with `c_δ = (51 L²)² c_X`. -/
lemma dn_le (n : ℕ) (hn : 1 ≤ n) (hl : 3 ≤ Real.log n) :
    P.dn n ≤ Real.sqrt (P.cdel * Real.log n ^ 2 / n) := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
  have := P.cXd_pos
  unfold dn p1_delta cdel
  rw [show (51 * P.L ^ 2) ^ 2 * P.cXd * Real.log n ^ 2 / n =
      (51 * P.L ^ 2) ^ 2 * (P.cXd * Real.log n ^ 2 / n) by ring,
    Real.sqrt_mul (by positivity), Real.sqrt_sq (by positivity)]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply Real.sqrt_le_sqrt
  apply div_le_div_of_nonneg_right _ hn0.le
  exact P.inner_le n hn hl

/-- If `c_δ (log n)^{2+2k} ≤ η² n` then `δ_n (log n)^k ≤ η`. -/
lemma dn_logpow_le (n : ℕ) (k : ℕ) {η : ℝ} (hη : 0 ≤ η) (hn : 1 ≤ n) (hl : 3 ≤ Real.log n)
    (h : P.cdel * Real.log n ^ (2 + 2 * k) ≤ η ^ 2 * n) :
    P.dn n * Real.log n ^ k ≤ η := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
  have hlp : 0 ≤ Real.log n := by linarith
  have hc := P.cdel_pos
  have hX : 0 ≤ P.cdel * Real.log n ^ 2 / n := by positivity
  have hlhs : 0 ≤ Real.sqrt (P.cdel * Real.log n ^ 2 / n) * Real.log n ^ k := by positivity
  refine (mul_le_mul_of_nonneg_right (P.dn_le n hn hl) (pow_nonneg hlp k)).trans ?_
  rw [← pow_le_pow_iff_left₀ hlhs hη two_ne_zero, mul_pow, Real.sq_sqrt hX,
    div_mul_eq_mul_div, div_le_iff₀ hn0]
  calc P.cdel * Real.log n ^ 2 * (Real.log n ^ k) ^ 2 = P.cdel * Real.log n ^ (2 + 2 * k) := by ring
    _ ≤ η ^ 2 * n := h


/-- `ε₁^* ≤ 44 K² log n / √n`. -/
lemma eps1Star_le {n : ℕ} (hn : 1 ≤ n) : P.eps1Star n ≤ 44 * P.K ^ 2 * Real.log n / Real.sqrt n := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
  have hl : 0 ≤ Real.log n := Real.log_natCast_nonneg n
  have h : Real.sqrt ((Real.log n) ^ 2 / n) ≤ Real.log n / Real.sqrt n := by
    rw [Real.sqrt_div' _ hn0.le]
    exact div_le_div_of_nonneg_right (le_of_eq (Real.sqrt_sq hl)) (Real.sqrt_nonneg _)
  unfold eps1Star eps1
  calc 44 * P.K ^ 2 * Real.sqrt ((Real.log n) ^ 2 / n) ≤ 44 * P.K ^ 2 * (Real.log n / Real.sqrt n) :=
        mul_le_mul_of_nonneg_left h (by positivity)
    _ = 44 * P.K ^ 2 * Real.log n / Real.sqrt n := by ring

/-- `1.5 C_N (q log n + (log n)²)/n ≤ 1.5 C_N (c_w + s + 1)(log n)²/n`. -/
lemma eps2_part_le {n : ℕ} (hn : 1 ≤ n) :
    1.5 * P.CN * ((P.q n : ℝ) * Real.log n + Real.log n ^ 2) / n ≤
      1.5 * P.CN * (P.cw + P.s + 1) * Real.log n ^ 2 / n := by
  have hl : 0 ≤ Real.log n := Real.log_natCast_nonneg n
  have hq := P.q_le n hn
  have hCN := P.CN_pos
  have h1 : (P.q n : ℝ) * Real.log n ≤ (P.cw + P.s) * Real.log n * Real.log n :=
    mul_le_mul_of_nonneg_right hq hl
  have h3 : (P.q n : ℝ) * Real.log n + Real.log n ^ 2 ≤ (P.cw + P.s + 1) * Real.log n ^ 2 := by
    nlinarith
  have h2 : 1.5 * P.CN * ((P.q n : ℝ) * Real.log n + Real.log n ^ 2) ≤
      1.5 * P.CN * (P.cw + P.s + 1) * Real.log n ^ 2 := by
    calc 1.5 * P.CN * ((P.q n : ℝ) * Real.log n + Real.log n ^ 2)
        ≤ 1.5 * P.CN * ((P.cw + P.s + 1) * Real.log n ^ 2) :=
          mul_le_mul_of_nonneg_left h3 (by positivity)
      _ = 1.5 * P.CN * (P.cw + P.s + 1) * Real.log n ^ 2 := by ring
  exact div_le_div_of_nonneg_right h2 (Nat.cast_nonneg n)

/-- `ε₂^* ≤ 44 K² log n/√n + 1.5 C_N (c_w + s + 1)(log n)²/n`. -/
lemma eps2Star_le {n : ℕ} (hn : 1 ≤ n) :
    P.eps2Star n ≤ 44 * P.K ^ 2 * Real.log n / Real.sqrt n +
      1.5 * P.CN * (P.cw + P.s + 1) * Real.log n ^ 2 / n := by
  have h1 := P.eps1Star_le hn
  have h2 := P.eps2_part_le hn
  have e : P.eps2Star n =
      P.eps1Star n + 1.5 * P.CN * ((P.q n : ℝ) * Real.log n + Real.log n ^ 2) / n := rfl
  rw [e]
  linarith

/-- `ε₃^* ≤ 2.04/(n - 1) + 2 ε₂^*` when `n ≥ 2` and `0 ≤ ε₂^* ≤ 1/2`. -/
lemma eps3Star_le {n : ℕ} (hn : (2 : ℝ) ≤ n) (h0 : 0 ≤ P.eps2Star n) (h2 : P.eps2Star n ≤ 1 / 2) :
    P.eps3Star n ≤ 2.04 / ((n : ℝ) - 1) + 2 * P.eps2Star n := by
  have hN : 0 < (n : ℝ) - 1 := by linarith
  have h1x : 0 < 1 - P.eps2Star n := by linarith
  have hy : 2.04 / ((n : ℝ) - 1) * ((n : ℝ) - 1) = 2.04 := div_mul_cancel₀ _ hN.ne'
  have k1 : 0 ≤ ((n : ℝ) - 1) * P.eps2Star n * (1 - 2 * P.eps2Star n) :=
    mul_nonneg (mul_nonneg hN.le h0) (by linarith)
  have k2 : 2.04 / ((n : ℝ) - 1) * ((n : ℝ) - 1) * P.eps2Star n = 2.04 * P.eps2Star n := by
    rw [hy]
  unfold eps3Star
  rw [sub_le_iff_le_add, div_le_iff₀ (mul_pos hN h1x)]
  nlinarith [k1, k2, hy]

/-- `δ_n(q, t) ≤ δ_n` for `p ≤ n^A` and `t ≤ (log n)²` (the CP-A gap fix; moved from `Dist.lean` 1199). -/
lemma deltaE3_le {n p : ℕ} (hn : 1 ≤ n) (hp : 1 ≤ p) (hpA : (p : ℝ) ≤ (n : ℝ) ^ P.A) {t : ℝ}
    (ht : t ≤ Real.log n ^ 2) : deltaE3 P.L n p (P.q n) t ≤ P.dn n := by
  unfold deltaE3 dn p1_delta q
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply Real.sqrt_le_sqrt
  apply div_le_div_of_nonneg_right _ (Nat.cast_nonneg _)
  have h1 : Real.log (9 * (p : ℝ)) ≤ Real.log (9 * (n : ℝ) ^ P.A) :=
    Real.log_le_log (by positivity) (by linarith)
  have := mul_le_mul_of_nonneg_left h1 (Nat.cast_nonneg (p1_q P.s P.cw n))
  linarith

/-! ## The threshold `n_I` (paper §2.2 (a)–(e); sketch §3) -/

set_option maxHeartbeats 1600000 in
/-- **Existence of `n_I`**: (a)–(e) hold for all large `n`. -/
theorem ev_CondI : ∀ᶠ n : ℕ in atTop, Cor2G.CondI P n := by
  have hA := P.A_pos; have hK := P.K_pos; have hcw := P.hcw; have hCN := P.CN_pos
  have hth := P.th_pos; have hvk := P.vk_pos; have hrw := P.rhow_pos
  have hbS := P.bS_pos; have hCR := P.CR_pos; have hcδ := P.cdel_pos
  have hbb := P.bbar_pos; have hB := P.B_pos; have hLam := P.Lam_pos; have hCq := P.Cq_pos
  have hCv : 0 < P.Cv := by linarith [P.Cv_ge]
  have hs0 : (0 : ℝ) ≤ P.s := Nat.cast_nonneg _
  obtain ⟨c2, hc2⟩ : ∃ c2 : ℝ, c2 = 3 * P.CR + 3 * P.K := ⟨_, rfl⟩
  have hc2p : 0 < c2 := by rw [hc2]; positivity
  obtain ⟨W, hW⟩ : ∃ W : ℝ, W = 5 * P.CR ^ 2 + 4 * P.CR * c2 + 2 * c2 ^ 2 := ⟨_, rfl⟩
  have hW0 : 0 ≤ W := by rw [hW]; positivity
  obtain ⟨ζ, hζ⟩ : ∃ ζ : ℝ, ζ = 1 / (8 * W + 8) := ⟨_, rfl⟩
  have hζ0 : 0 < ζ := by rw [hζ]; positivity
  obtain ⟨M, hM⟩ : ∃ M : ℝ, M = P.rhow + P.CR ^ 2 := ⟨_, rfl⟩
  have hM0 : 0 < M := by rw [hM]; positivity
  obtain ⟨C0, hC0⟩ : ∃ C0 : ℝ, C0 = Real.exp P.s * P.Cq ^ (1 / P.vk) := ⟨_, rfl⟩
  have hC00 : 0 < C0 := by rw [hC0]; positivity
  filter_upwards [ev_nat_ge (Real.exp 8), ev_nat_ge (2 * (P.s : ℝ) + 3),
    ev_log_ge (((P.s : ℝ) + 1) / P.cw), ev_log_ge 8,
    ev_c_logpow_le 2 (c := P.cdel) (η := 1 / 64) hcδ.le (by norm_num),
    ev_c_logpow_le 2 (c := P.cdel * P.K ^ 2) (η := 1) (by positivity) one_pos,
    ev_c_logpow_le 2 (c := 640 * P.K ^ 4) (η := 1) (by positivity) one_pos,
    ev_c_logpow_le_sqrt 3 (c := 24 * P.bS ^ 3 * P.CR ^ 3) (η := Real.log 2) (by positivity)
      (Real.log_pos (by norm_num)),
    ev_c_logpow_le_sqrt 1 (c := 44 * P.K ^ 2) (η := 1 / 8) (by positivity) (by norm_num),
    ev_c_logpow_le 2 (c := 24 * ((P.s : ℝ) + 1) * P.CN) (η := 1) (by positivity) one_pos,
    ev_c_logpow_le 2 (c := 6 * P.CN * (P.cw + P.s + 1)) (η := 1) (by positivity) one_pos,
    ev_nat_ge (2 * (P.bbar + P.B) + 2),
    ev_c_logpow_le 2 (c := P.Lam) (η := 8) hLam.le (by norm_num),
    ev_c_logpow_le_sqrt 1 (c := P.Cv) (η := 1) hCv.le one_pos,
    ev_c_logpow_le 6 (c := P.cdel) (η := ζ ^ 2) hcδ.le (by positivity),
    ev_c_logpow_le 2 (c := 20 * M) (η := 1) (by positivity) one_pos,
    ev_c_logpow_le_sqrt 3 (c := 44 * P.K ^ 2 * M) (η := 1 / 16) (by positivity) (by norm_num),
    ev_c_logpow_le 4 (c := 24 * P.CN * (P.cw + P.s + 1) * M) (η := 1) (by positivity) one_pos,
    ev_log_rpow_le (1 / 2) (3 * P.th / (4 * P.vk)) (1 / C0) (by positivity) (by positivity),
    ev_rpow_ge (a := P.th / (4 * P.vk)) (by positivity) 2]
    with n h8 h2s hlcw hl8 hδ8 hδK h640 hρ hE1 hd1 hF1 hnb hΛ hCvn hζn hM20 hE3 hF2 heq he2
  have h256 : (256 : ℝ) ≤ n := le_trans exp8_ge h8
  have hn1 : (1 : ℝ) ≤ n := by linarith
  have hn1' : 1 ≤ n := by exact_mod_cast hn1
  have hn0 : (0 : ℝ) < n := by linarith
  have hn2 : (2 : ℝ) ≤ n := by linarith
  have hl0 : 0 ≤ Real.log n := by linarith
  have hl3 : 3 ≤ Real.log n := by linarith
  have hsqn : 0 < Real.sqrt n := Real.sqrt_pos.mpr hn0
  have hNpos : 0 < (n : ℝ) - 1 := by linarith
  -- `δ_n` bounds
  have hd0 := P.dn_nonneg n
  have hd8 : P.dn n ≤ 1 / 8 := by
    have := P.dn_logpow_le n 0 (η := 1 / 8) (by norm_num) hn1' hl3 (by
      rw [show 2 + 2 * 0 = 2 from rfl]; linarith)
    simpa using this
  have hdK : P.dn n * P.K ≤ 1 := by
    have h := P.dn_logpow_le n 0 (η := 1 / P.K) (by positivity) hn1' hl3 (by
      rw [show 2 + 2 * 0 = 2 from rfl, div_pow, one_pow, one_div, ← div_eq_inv_mul,
        le_div_iff₀ (by positivity)]
      linarith)
    rw [pow_zero, mul_one, le_div_iff₀ hK] at h
    exact h
  have hdζ : P.dn n * Real.log n ^ 2 ≤ ζ := P.dn_logpow_le n 2 hζ0.le hn1' hl3 (by
    rw [show 2 + 2 * 2 = 6 from rfl]; exact hζn)
  -- the window
  have hscw : (P.s : ℝ) + 1 ≤ P.cw * Real.log n := by
    rw [div_le_iff₀ hcw] at hlcw; linarith
  have hsl : 0 ≤ (P.s : ℝ) * Real.log n := mul_nonneg hs0 hl0
  have hsq : P.s ≤ P.q n := by
    unfold q p1_q; apply Nat.le_floor
    rw [add_mul]; linarith
  have hq1 : 1 ≤ P.q n := by
    unfold q p1_q; apply Nat.le_floor
    push_cast; rw [add_mul]; linarith
  -- `h_n ≤ 1/8`
  have hdd : P.dn n ^ 2 * Real.log n ^ 2 ≤ ζ := by
    have : P.dn n ^ 2 ≤ P.dn n := by nlinarith only [hd0, hd8]
    calc P.dn n ^ 2 * Real.log n ^ 2 ≤ P.dn n * Real.log n ^ 2 :=
          mul_le_mul_of_nonneg_right this (sq_nonneg _)
      _ ≤ ζ := hdζ
  have hhnX : P.hn n = 5 * P.CR ^ 2 * (P.dn n * Real.log n ^ 2) +
      4 * P.CR * c2 * (P.dn n * Real.log n ^ 2) + 2 * c2 ^ 2 * (P.dn n ^ 2 * Real.log n ^ 2) := by
    rw [P.hn_eq, P.Del_eq, hc2]; ring
  have hhn8 : P.hn n ≤ 1 / 8 := by
    rw [hhnX]
    have k1 := mul_le_mul_of_nonneg_left hdζ (by positivity : (0 : ℝ) ≤ 5 * P.CR ^ 2)
    have k2 := mul_le_mul_of_nonneg_left hdζ (by positivity : (0 : ℝ) ≤ 4 * P.CR * c2)
    have k3 := mul_le_mul_of_nonneg_left hdd (by positivity : (0 : ℝ) ≤ 2 * c2 ^ 2)
    have hWζ : W * ζ ≤ 1 / 8 := by
      rw [hζ, mul_one_div, div_le_iff₀ (by positivity)]; linarith
    have hWe : 5 * P.CR ^ 2 * ζ + 4 * P.CR * c2 * ζ + 2 * c2 ^ 2 * ζ = W * ζ := by rw [hW]; ring
    linarith
  have hhn0 : 0 ≤ P.hn n := P.hn_nonneg n
  -- `ε₁^*, ε₂^*`
  rw [pow_one] at hE1 hCvn
  have hE : 44 * P.K ^ 2 * Real.log n / Real.sqrt n ≤ 1 / 8 := by
    rw [div_le_iff₀ hsqn]; linarith
  have he1s : P.eps1Star n ≤ 1 / 8 := le_trans (P.eps1Star_le hn1') hE
  have hFs : 1.5 * P.CN * (P.cw + P.s + 1) * Real.log n ^ 2 / n ≤ 1 / 4 := by
    rw [div_le_iff₀ hn0]; linarith
  have he2s : P.eps2Star n ≤ 3 / 8 := by linarith [P.eps2Star_le hn1']
  have he2nn : 0 ≤ P.eps2Star n := P.eps2Star_nonneg n
  -- `ε₃^*` and `ς_n`
  have he3 := P.eps3Star_le hn2 he2nn (by linarith)
  have hU1 : 2.04 / ((n : ℝ) - 1) * M * Real.log n ^ 2 ≤ 1 / 8 := by
    rw [div_mul_eq_mul_div, div_mul_eq_mul_div, div_le_iff₀ hNpos]
    linarith
  have hU2 : P.eps2Star n * (M * Real.log n ^ 2) ≤ 1 / 8 := by
    have h1 : 44 * P.K ^ 2 * Real.log n / Real.sqrt n * (M * Real.log n ^ 2) ≤ 1 / 16 := by
      rw [div_mul_eq_mul_div, div_le_iff₀ hsqn]
      have e : 44 * P.K ^ 2 * Real.log n * (M * Real.log n ^ 2) =
          44 * P.K ^ 2 * M * Real.log n ^ 3 := by ring
      rw [e]; exact hE3
    have h2 : 1.5 * P.CN * (P.cw + P.s + 1) * Real.log n ^ 2 / n * (M * Real.log n ^ 2) ≤ 1 / 16 := by
      rw [div_mul_eq_mul_div, div_le_iff₀ hn0]
      have e2 : 1.5 * P.CN * (P.cw + P.s + 1) * Real.log n ^ 2 * (M * Real.log n ^ 2) =
          (1 / 16) * (24 * P.CN * (P.cw + P.s + 1) * M * Real.log n ^ 4) := by ring
      rw [e2]; linarith only [hF2]
    have hML : 0 ≤ M * Real.log n ^ 2 := by positivity
    have h3 := mul_le_mul_of_nonneg_right (P.eps2Star_le hn1') hML
    rw [add_mul] at h3
    linarith only [h1, h2, h3]
  have hl2 : 1 ≤ Real.log n ^ 2 := by nlinarith only [hl3]
  have hR0 : 0 ≤ P.rhow + P.CR ^ 2 * Real.log n ^ 2 := by positivity
  have hRM : P.rhow + P.CR ^ 2 * Real.log n ^ 2 ≤ M * Real.log n ^ 2 := by
    rw [hM, add_mul]
    linarith only [le_mul_of_one_le_right hrw.le hl2]
  have h204 : 2.04 / ((n : ℝ) - 1) ≤ 1 / 4 := by rw [div_le_iff₀ hNpos]; linarith only [h256]
  have h204nn : 0 ≤ 2.04 / ((n : ℝ) - 1) := div_nonneg (by norm_num) hNpos.le
  have hUnn : 0 ≤ 2.04 / ((n : ℝ) - 1) + 2 * P.eps2Star n := by linarith only [h204nn, he2nn]
  have he3U : P.eps3Star n * (P.rhow + P.CR ^ 2 * Real.log n ^ 2) ≤ 1 / 2 := by
    have k1 := mul_le_mul_of_nonneg_right he3 hR0
    have k2 := mul_le_mul_of_nonneg_left hRM hUnn
    have hadd : (2.04 / ((n : ℝ) - 1) + 2 * P.eps2Star n) * (M * Real.log n ^ 2) =
        2.04 / ((n : ℝ) - 1) * M * Real.log n ^ 2 + 2 * (P.eps2Star n * (M * Real.log n ^ 2)) := by
      ring
    linarith only [hU1, hU2, k1, k2, hadd]
  have he31 : P.eps3Star n ≤ 1 := by linarith only [he3, he2s, h204]
  have hsign : P.sig n ≤ 3 / 8 := by
    have k3 : (1 + P.eps3Star n) * P.hn n ≤ 2 * (1 / 8) :=
      mul_le_mul (by linarith only [he31]) hhn8 hhn0 (by norm_num)
    rw [P.sig_eq, mul_assoc, mul_assoc]
    linarith only [he3U, k3]
  have hlog2 := Real.log_two_gt_d9
  exact
    { a_exp := h8
      a_2s := by exact_mod_cast (show (2 * (P.s : ℝ)) ≤ n by linarith only [h2s])
      a_cw := by linarith only [hscw]
      a_q1 := hq1
      a_sq := hsq
      b_d := hd8
      b_dK := hdK
      b_640 := by linarith only [h640]
      c_rho := by rw [P.rho_eq, div_le_iff₀ hsqn]; exact hρ
      d1 := by
        have : 3 * ((P.s : ℝ) + 1) * P.CN * (Real.log n) ^ 2 / ((n : ℝ) - 1) ≤ 1 / 4 := by
          rw [div_le_iff₀ hNpos]
          have heq1 : 24 * ((P.s : ℝ) + 1) * P.CN * Real.log n ^ 2 =
              8 * (3 * ((P.s : ℝ) + 1) * P.CN * (Real.log n) ^ 2) := by ring
          linarith only [hd1, h256, heq1]
        linarith only [he1s, this]
      d2 := by linarith only [he2s]
      d3 := by linarith only [hhn8]
      d4 := by linarith only [hsign, hlog2]
      d5 := by
        have := mul_le_mul_of_nonneg_left he1s hNpos.le
        rw [mul_add, mul_one]
        linarith only [hnb, h256, this]
      d6_lam := by rw [le_div_iff₀ hLam, mul_comm]; exact hΛ
      d6_Cv := by linarith only [hCvn]
      e_q := by
        rw [← hC0]
        calc C0 * Real.log n ^ (1 / 2 : ℝ) ≤ C0 * (1 / C0 * (n : ℝ) ^ (3 * P.th / (4 * P.vk))) :=
              mul_le_mul_of_nonneg_left heq hC00.le
          _ = (n : ℝ) ^ (3 * P.th / (4 * P.vk)) := by
              rw [← mul_assoc, mul_one_div_cancel hC00.ne', one_mul]
      e_two := he2 }

/-- `n_I` (paper §2.2). -/
theorem exists_nI : ∃ nI : ℕ, ∀ n ≥ nI, Cor2G.CondI P n :=
  Filter.eventually_atTop.mp P.ev_CondI

/-! ### The superset base `𝔮_n`: the power-`ϰ` identity (no threshold needed) -/

/-- `𝔮_n^ϰ = ½ p^{ϰ-1} [c_D(n+1)]^{-1/2} (4 e C_W log n)^{ϰ/2}`. -/
lemma qSup_rpow_vk (p n : ℕ) :
    P.qSup p n ^ P.vk = 2⁻¹ * (p : ℝ) ^ (P.vk - 1) * (P.cD * ((n : ℝ) + 1)) ^ (-(1 / 2 : ℝ)) *
      (4 * Real.exp 1 * P.CW * Real.log n) ^ (P.vk / 2) := by
  have hv := P.vk_pos
  have hv0 : P.vk ≠ 0 := hv.ne'
  have hl : 0 ≤ Real.log n := Real.log_natCast_nonneg n
  have hcD := P.cD_pos
  have hCW := P.CW_pos
  have h2 : (0 : ℝ) ≤ 2 := by norm_num
  have hp0 : (0 : ℝ) ≤ p := Nat.cast_nonneg p
  have hc0 : 0 ≤ P.cD * ((n : ℝ) + 1) := by positivity
  have hX0 : 0 ≤ 4 * Real.exp 1 * P.CW * Real.log n := by positivity
  have ha : (0 : ℝ) ≤ (2 : ℝ) ^ (-(1 / P.vk)) := Real.rpow_nonneg h2 _
  have hb : (0 : ℝ) ≤ (p : ℝ) ^ (1 - 1 / P.vk) := Real.rpow_nonneg hp0 _
  have hc : (0 : ℝ) ≤ (P.cD * ((n : ℝ) + 1)) ^ (-(1 / (2 * P.vk))) := Real.rpow_nonneg hc0 _
  have hd : (0 : ℝ) ≤ Real.sqrt (4 * Real.exp 1 * P.CW * Real.log n) := Real.sqrt_nonneg _
  have e3 : 1 / (2 * P.vk) * P.vk = 1 / 2 := by
    rw [div_mul_eq_mul_div, one_mul, div_eq_div_iff (by positivity) (by norm_num)]; ring
  have ea : ((2 : ℝ) ^ (-(1 / P.vk))) ^ P.vk = 2⁻¹ := by
    rw [← Real.rpow_mul h2, neg_mul, div_mul_cancel₀ (1 : ℝ) hv0, Real.rpow_neg_one]
  have eb : ((p : ℝ) ^ (1 - 1 / P.vk)) ^ P.vk = (p : ℝ) ^ (P.vk - 1) := by
    rw [← Real.rpow_mul hp0, sub_mul, one_mul, div_mul_cancel₀ (1 : ℝ) hv0]
  have ec : ((P.cD * ((n : ℝ) + 1)) ^ (-(1 / (2 * P.vk)))) ^ P.vk =
      (P.cD * ((n : ℝ) + 1)) ^ (-(1 / 2 : ℝ)) := by
    rw [← Real.rpow_mul hc0, neg_mul, e3]
  have ed : (Real.sqrt (4 * Real.exp 1 * P.CW * Real.log n)) ^ P.vk =
      (4 * Real.exp 1 * P.CW * Real.log n) ^ (P.vk / 2) := by
    rw [Real.sqrt_eq_rpow, ← Real.rpow_mul hX0, show (1 : ℝ) / 2 * P.vk = P.vk / 2 by ring]
  unfold qSup
  rw [Real.mul_rpow (mul_nonneg (mul_nonneg ha hb) hc) hd, Real.mul_rpow (mul_nonneg ha hb) hc,
    Real.mul_rpow ha hb, ea, eb, ec, ed]

/-- `𝔮_n^ϰ ≤ C_𝔮 r_{n,ϰ}` for `n ≥ 1` and every `p` (the factor `2^{-1}` of `𝔮_n^ϰ` matches the `2` in
`C_𝔮 = (4eC_W)^{ϰ/2}/(2√c_D)`; the only loss is `(n+1)^{-1/2} ≤ n^{-1/2}`). -/
lemma qSup_rpow_vk_le (p : ℕ) {n : ℕ} (hn : 1 ≤ n) :
    P.qSup p n ^ P.vk ≤ P.Cq * rNKappa n p P.vk := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
  have hl : 0 ≤ Real.log n := Real.log_natCast_nonneg n
  have hv := P.vk_pos
  have hcD := P.cD_pos
  have hCW := P.CW_pos
  have hp0 : (0 : ℝ) ≤ p := Nat.cast_nonneg p
  have hsn : 0 < Real.sqrt n := Real.sqrt_pos.2 hn0
  have hsc : 0 < Real.sqrt P.cD := Real.sqrt_pos.2 hcD
  have hc0 : 0 ≤ P.cD * ((n : ℝ) + 1) := by positivity
  have hE0 : 0 ≤ 4 * Real.exp 1 * P.CW := by positivity
  have hc : (P.cD * ((n : ℝ) + 1)) ^ (-(1 / 2 : ℝ)) ≤ 1 / (Real.sqrt P.cD * Real.sqrt n) := by
    rw [Real.rpow_neg hc0, ← Real.sqrt_eq_rpow, inv_eq_one_div, ← Real.sqrt_mul hcD.le]
    apply div_le_div_of_nonneg_left zero_le_one (Real.sqrt_pos.2 (mul_pos hcD hn0))
    exact Real.sqrt_le_sqrt (by nlinarith)
  have hs : Real.sqrt (Real.log n ^ P.vk) = Real.log n ^ (P.vk / 2) := by
    rw [Real.sqrt_eq_rpow, ← Real.rpow_mul hl, show P.vk * (1 / 2) = P.vk / 2 by ring]
  have hr : rNKappa n p P.vk = (p : ℝ) ^ (P.vk - 1) * (Real.log n ^ (P.vk / 2) / Real.sqrt n) := by
    unfold rNKappa
    rw [Real.sqrt_div (Real.rpow_nonneg hl _), hs]
  rw [P.qSup_rpow_vk p n, Real.mul_rpow hE0 hl, hr, P.Cq_eq]
  calc 2⁻¹ * (p : ℝ) ^ (P.vk - 1) * (P.cD * ((n : ℝ) + 1)) ^ (-(1 / 2 : ℝ)) *
        ((4 * Real.exp 1 * P.CW) ^ (P.vk / 2) * Real.log n ^ (P.vk / 2))
      ≤ 2⁻¹ * (p : ℝ) ^ (P.vk - 1) * (1 / (Real.sqrt P.cD * Real.sqrt n)) *
        ((4 * Real.exp 1 * P.CW) ^ (P.vk / 2) * Real.log n ^ (P.vk / 2)) := by
        gcongr
    _ = (4 * Real.exp 1 * P.CW) ^ (P.vk / 2) / (2 * Real.sqrt P.cD) *
        ((p : ℝ) ^ (P.vk - 1) * (Real.log n ^ (P.vk / 2) / Real.sqrt n)) := by
        ring

/-- Lemma U, noise side: `8ϰ(A(s₀ + j_*) + 1) log n + 32(s₀ + j_*) + 1 ≤ 4ϰ C_* log n`
(`4C_* - 8(A(s₀+j_*)+1) ≥ 4(s₀ + j_*)` from `j_* ≥ (2A+1)s₀`; `log n ≥ 9`). -/
theorem lemU_noise_le {n s0 : ℕ} (hl : 9 ≤ Real.log n) (h1 : 1 ≤ s0) :
    8 * P.vk * (P.A * ((s0 : ℝ) + (j0kappa P.A P.vk s0 : ℝ)) + 1) * Real.log n
      + 32 * ((s0 : ℝ) + (j0kappa P.A P.vk s0 : ℝ)) + 1
      ≤ 4 * P.vk * p1_CstarSel s0 P.A P.vk * Real.log n := by
  have hA := P.hA
  have hv := P.hvk1
  have hθ : 0 < thetaKappa P.A P.vk := P.th_pos
  have hθ2 : thetaKappa P.A P.vk ≤ 1 / 2 := P.th_le_half
  have hs : (1 : ℝ) ≤ s0 := by exact_mod_cast h1
  have hj0 : (0 : ℝ) ≤ (j0kappa P.A P.vk s0 : ℝ) := Nat.cast_nonneg _
  have hjlow : (2 * P.A + 1) * (s0 : ℝ) ≤ (j0kappa P.A P.vk s0 : ℝ) := by
    have hlb := j0kappa_lower_bound P.A P.vk s0
    have h2θ : 0 < 2 * thetaKappa P.A P.vk := by linarith
    have hge : (2 * P.A + 1) * (s0 : ℝ) ≤ (2 * P.A + 1) * s0 / (2 * thetaKappa P.A P.vk) := by
      rw [le_div_iff₀ h2θ]
      exact mul_le_of_le_one_right (by have := P.A_pos; positivity) (by linarith)
    linarith
  have hlogj : 0 ≤ Real.log ((j0kappa P.A P.vk s0 : ℝ) + 1) := Real.log_nonneg (by linarith)
  have hCst : p1_CstarSel s0 P.A P.vk = 2 * (s0 : ℝ) + 3 * (P.A * (j0kappa P.A P.vk s0 : ℝ) +
      (s0 : ℝ) + Real.log ((j0kappa P.A P.vk s0 : ℝ) + 1) + 1) := rfl
  rw [hCst]
  have hq : 0 ≤ 2 * P.A ^ 2 - 3 * P.A + 3 := by nlinarith [sq_nonneg (P.A - 3 / 4)]
  have hm1 := mul_le_mul_of_nonneg_left hjlow (by linarith : (0 : ℝ) ≤ P.A - 1)
  have hm2 := mul_nonneg hq (by linarith : (0 : ℝ) ≤ (s0 : ℝ))
  have hkey : (s0 : ℝ) + (j0kappa P.A P.vk s0 : ℝ) ≤
      2 * (s0 : ℝ) + 3 * (P.A * (j0kappa P.A P.vk s0 : ℝ) + (s0 : ℝ) +
        Real.log ((j0kappa P.A P.vk s0 : ℝ) + 1) + 1) -
        2 * (P.A * ((s0 : ℝ) + (j0kappa P.A P.vk s0 : ℝ)) + 1) := by
    nlinarith [hm1, hm2, hlogj]
  have hl0 : 0 ≤ Real.log n := by linarith
  have hvp := P.vk_pos
  have h4 := mul_le_mul_of_nonneg_left hkey (by positivity : (0 : ℝ) ≤ 4 * P.vk * Real.log n)
  have h36 : 36 ≤ 4 * P.vk * Real.log n := by nlinarith
  have hsj : (0 : ℝ) ≤ (s0 : ℝ) + (j0kappa P.A P.vk s0 : ℝ) := by linarith
  have h5 := mul_le_mul_of_nonneg_right h36 hsj
  nlinarith [h4, h5]

end P1Par

/-- `n_I` (paper §2.2), at the top level of `SmcBvs.Cor2G`. -/
theorem exists_nI (P : P1Par) : ∃ nI : ℕ, ∀ n ≥ nI, CondI P n := P.exists_nI

/-! ### Scalar consequences of `n ≥ n_I` -/

namespace CondI

variable {P : P1Par} {n : ℕ}

theorem n_ge_256 (hI : CondI P n) : (256 : ℝ) ≤ n := le_trans exp8_ge hI.a_exp

theorem one_le_n (hI : CondI P n) : 1 ≤ n := by
  have := hI.n_ge_256
  exact_mod_cast (show (1 : ℝ) ≤ n by linarith)

theorem three_le_n (hI : CondI P n) : (3 : ℝ) ≤ n := by
  have := hI.n_ge_256; linarith

theorem log_ge_8 (hI : CondI P n) : 8 ≤ Real.log n := by
  have h := Real.log_le_log (Real.exp_pos 8) hI.a_exp
  rwa [Real.log_exp] at h

/-- Radius from (c) and `n ≥ e⁸`: `16 𝖻 C_R log n ≤ √n` (as `(16 𝖻 C_R log n)³ = (4096/24) ϱ_n √n`). -/
theorem radius_16b (hI : CondI P n) : 16 * P.bS * P.CR * Real.log n ≤ Real.sqrt n := by
  have hn := hI.n_ge_256
  have hn0 : (0 : ℝ) < n := by linarith
  have hr := Real.sqrt_pos.2 hn0
  have hr2 : Real.sqrt n ^ 2 = n := Real.sq_sqrt hn0.le
  have hl : 0 ≤ Real.log n := by linarith [hI.log_ge_8]
  have hc := hI.c_rho
  rw [P.rho_eq] at hc
  rw [div_le_iff₀ hr] at hc
  have hl2 : Real.log 2 ≤ 1 := by have := Real.log_two_lt_d9; linarith
  have hb := P.bS_pos
  have hC := P.CR_pos
  have hy0 : 0 ≤ 16 * P.bS * P.CR * Real.log n := by positivity
  have hcube : (16 * P.bS * P.CR * Real.log n) ^ 3 ≤ Real.sqrt n ^ 3 := by
    have e : (16 * P.bS * P.CR * Real.log n) ^ 3 =
        (4096 / 24) * (24 * P.bS ^ 3 * P.CR ^ 3 * Real.log n ^ 3) := by ring
    have e2 : Real.sqrt n ^ 3 = Real.sqrt n * Real.sqrt n ^ 2 := by ring
    rw [e, e2, hr2]
    have h1 : 24 * P.bS ^ 3 * P.CR ^ 3 * Real.log n ^ 3 ≤ Real.sqrt n := by
      calc 24 * P.bS ^ 3 * P.CR ^ 3 * Real.log n ^ 3 ≤ Real.log 2 * Real.sqrt n := hc
        _ ≤ 1 * Real.sqrt n := mul_le_mul_of_nonneg_right hl2 hr.le
        _ = Real.sqrt n := one_mul _
    nlinarith [mul_le_mul_of_nonneg_right hn hr.le]
  exact (pow_le_pow_iff_left₀ hy0 hr.le (by norm_num)).1 hcube

theorem radius_4b (hI : CondI P n) : P.CR * Real.log n ≤ Real.sqrt n / (4 * P.bS) := by
  have h := hI.radius_16b
  have hb := P.bS_pos
  have hC := P.CR_pos
  have hl : 0 ≤ Real.log n := by linarith [hI.log_ge_8]
  have hx : 0 ≤ P.bS * P.CR * Real.log n := by positivity
  rw [le_div_iff₀ (by positivity)]
  nlinarith

theorem eps3Star_nonneg (hI : CondI P n) : 0 ≤ P.eps3Star n := by
  have hn := hI.n_ge_256
  have hN : 0 < (n : ℝ) - 1 := by linarith
  have hx0 := P.eps2Star_nonneg n
  have hx2 := hI.d2
  have h1x : 0 < 1 - P.eps2Star n := by linarith
  unfold P1Par.eps3Star
  rw [sub_nonneg, le_div_iff₀ (mul_pos hN h1x), one_mul]
  have := mul_nonneg hN.le hx0
  nlinarith

/-- `ν/(2b + Q) ≤ (1 + ε₃^*)/2` with `ν = (n + 0.02)/2`, for `b ≥ 0` and `Q ≥ N(1 - ε₂^*)`. -/
theorem nu_div_le_half_one_add_eps3Star (hI : CondI P n) {b Q : ℝ} (hb : 0 ≤ b)
    (hQ : ((n : ℝ) - 1) * (1 - P.eps2Star n) ≤ Q) :
    ((n : ℝ) + 0.02) / 2 / (2 * b + Q) ≤ (1 + P.eps3Star n) / 2 := by
  have hn := hI.n_ge_256
  have hN : 0 < (n : ℝ) - 1 := by linarith
  have hD : 0 < ((n : ℝ) - 1) * (1 - P.eps2Star n) := mul_pos hN (by linarith [hI.d2])
  have h1 : 1 + P.eps3Star n = ((n : ℝ) + 0.02) / (((n : ℝ) - 1) * (1 - P.eps2Star n)) := by
    unfold P1Par.eps3Star; ring
  rw [h1]
  have hden : ((n : ℝ) - 1) * (1 - P.eps2Star n) ≤ 2 * b + Q := by linarith
  calc ((n : ℝ) + 0.02) / 2 / (2 * b + Q)
      ≤ ((n : ℝ) + 0.02) / 2 / (((n : ℝ) - 1) * (1 - P.eps2Star n)) :=
        div_le_div_of_nonneg_left (by positivity) hD hden
    _ = ((n : ℝ) + 0.02) / (((n : ℝ) - 1) * (1 - P.eps2Star n)) / 2 := by ring

/-- The scalar inequality (2.3): `(1 + 5δ_n)(w + a)² ≤ w² + h_n` for `0 ≤ w ≤ C_R log n`, `0 ≤ a ≤ Δ_n`. -/
theorem sq_add_le_add_hn (hI : CondI P n) {w a : ℝ} (hw0 : 0 ≤ w)
    (hw : w ≤ P.CR * Real.log n) (ha0 : 0 ≤ a) (ha : a ≤ P.Del n) :
    (1 + 5 * P.dn n) * (w + a) ^ 2 ≤ w ^ 2 + P.hn n := by
  have hd0 := P.dn_nonneg n
  have hd8 := hI.b_d
  have hR0 : 0 ≤ P.CR * Real.log n := le_trans hw0 hw
  have hΔ0 : 0 ≤ P.Del n := le_trans ha0 ha
  have h5 : 5 * P.dn n ≤ 1 := by linarith
  have hsq : (w + a) ^ 2 ≤ (P.CR * Real.log n + P.Del n) ^ 2 :=
    pow_le_pow_left₀ (by positivity) (by linarith) 2
  have hcross : 2 * w * a + a ^ 2 ≤ 2 * (P.CR * Real.log n) * P.Del n + P.Del n ^ 2 := by
    have h1 : w * a ≤ (P.CR * Real.log n) * P.Del n := mul_le_mul hw ha ha0 hR0
    have h2 : a ^ 2 ≤ P.Del n ^ 2 := pow_le_pow_left₀ ha0 ha 2
    linarith
  have hhn : P.hn n = 5 * P.dn n * (P.CR * Real.log n) ^ 2 +
      2 * (2 * (P.CR * Real.log n) * P.Del n + P.Del n ^ 2) := by
    rw [P.hn_eq]; ring
  rw [hhn]
  have h3 : 5 * P.dn n * (w + a) ^ 2 ≤ 5 * P.dn n * (P.CR * Real.log n + P.Del n) ^ 2 :=
    mul_le_mul_of_nonneg_left hsq (by linarith)
  have hY : 0 ≤ 2 * (P.CR * Real.log n) * P.Del n + P.Del n ^ 2 :=
    add_nonneg (mul_nonneg (mul_nonneg (by norm_num) hR0) hΔ0) (sq_nonneg _)
  have h4 : 5 * P.dn n * (2 * (P.CR * Real.log n) * P.Del n + P.Del n ^ 2) ≤
      2 * (P.CR * Real.log n) * P.Del n + P.Del n ^ 2 := mul_le_of_le_one_left hY h5
  nlinarith [h3, h4, hcross]

/-- `x_d = d{log(5p) + 1} + t ≤ C_R² (log n)²/12` for `d ≤ q`, `t ≤ (log n)²`, `2 ≤ p ≤ n^A`. -/
theorem xd_le_CR_sq (hI : CondI P n) {d p : ℕ} {t : ℝ} (hd : d ≤ P.q n) (_ht1 : 1 ≤ t)
    (ht : t ≤ (Real.log n) ^ 2) (hp : 2 ≤ p) (hpA : (p : ℝ) ≤ (n : ℝ) ^ P.A) :
    (d : ℝ) * (Real.log (5 * (p : ℝ)) + 1) + t ≤ P.CR ^ 2 * (Real.log n) ^ 2 / 12 := by
  have hl8 := hI.log_ge_8
  have hn1 := hI.one_le_n
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn1
  have hp1 : (1 : ℝ) ≤ p := by exact_mod_cast (show 1 ≤ p by omega)
  have hp0 : (0 : ℝ) < p := by linarith
  have hA := P.A_pos
  have hcw := P.hcw
  have hs0 : (0 : ℝ) ≤ P.s := Nat.cast_nonneg _
  have h5 : Real.log 5 + 1 ≤ Real.log n := by
    have := Real.log_le_sub_one_of_pos (show (0 : ℝ) < 5 by norm_num)
    linarith
  have hlogp : Real.log (p : ℝ) ≤ P.A * Real.log n := by
    have := Real.log_le_log hp0 hpA
    rwa [Real.log_rpow hn0] at this
  have hlog5p : Real.log (5 * (p : ℝ)) = Real.log 5 + Real.log p :=
    Real.log_mul (by norm_num) hp0.ne'
  have hX0 : 0 ≤ Real.log (5 * (p : ℝ)) + 1 := by
    have : 0 ≤ Real.log (5 * (p : ℝ)) := Real.log_nonneg (by linarith)
    linarith
  have hX : Real.log (5 * (p : ℝ)) + 1 ≤ (P.A + 1) * Real.log n := by
    rw [hlog5p]; linarith
  have hdq : (d : ℝ) ≤ (P.cw + P.s) * Real.log n :=
    le_trans (by exact_mod_cast hd) (P.q_le n hn1)
  have hl0 : 0 ≤ Real.log n := by linarith
  have h1 : (d : ℝ) * (Real.log (5 * (p : ℝ)) + 1) ≤
      (P.cw + P.s) * Real.log n * ((P.A + 1) * Real.log n) :=
    mul_le_mul hdq hX hX0 (by positivity)
  have hcoef : (P.cw + P.s) * (P.A + 1) + 1 ≤
      (((P.s : ℝ) + 1) * (P.A + 1) + 1) * (P.cw + P.s + 1) := by
    have : 0 ≤ (P.A + 1) * ((P.s : ℝ) * (P.cw + P.s + 1) + 1) := by positivity
    nlinarith
  have h2 := mul_le_mul_of_nonneg_right hcoef (sq_nonneg (Real.log n))
  rw [P.CR_sq']
  nlinarith [h1, h2, ht]

/-! ### The superset base `𝔮_n` (Lemma Sup(b)) -/

/-- `𝔮_n^ϰ ≤ C_𝔮 r_{n,ϰ}` (for every `p`; uses only `(n + 1)^{-1/2} ≤ n^{-1/2}`). -/
theorem qSup_rpow_vk_le (hI : CondI P n) (p : ℕ) :
    P.qSup p n ^ P.vk ≤ P.Cq * rNKappa n p P.vk :=
  P.qSup_rpow_vk_le p hI.one_le_n

/-- `𝔮_n ≤ C_𝔮^{1/ϰ} (log n)^{1/2} n^{-ϑ/ϰ}` for `2 ≤ p ≤ n^A`. -/
theorem qSup_le_env (hI : CondI P n) {p : ℕ} (hp2 : 2 ≤ p) (hpA : (p : ℝ) ≤ (n : ℝ) ^ P.A) :
    P.qSup p n ≤ P.Cq ^ (1 / P.vk) * (Real.log n ^ (1 / 2 : ℝ) / (n : ℝ) ^ (P.th / P.vk)) := by
  have hn1 := hI.one_le_n
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn1
  have hl : 0 ≤ Real.log n := by linarith [hI.log_ge_8]
  have hv := P.vk_pos
  have hq0 := P.qSup_nonneg p n
  have hCq := P.Cq_pos
  have hθ : 0 < (n : ℝ) ^ P.th := Real.rpow_pos_of_pos hn0 _
  have hB : P.qSup p n ^ P.vk ≤ P.Cq * (Real.log n ^ (P.vk / 2) / (n : ℝ) ^ P.th) :=
    le_trans (hI.qSup_rpow_vk_le p)
      (mul_le_mul_of_nonneg_left (rNKappa_le_envelope hn1 P.hvk1 hp2 hpA) hCq.le)
  have h1 : P.qSup p n ≤ (P.Cq * (Real.log n ^ (P.vk / 2) / (n : ℝ) ^ P.th)) ^ (1 / P.vk) := by
    have h := Real.rpow_le_rpow (Real.rpow_nonneg hq0 P.vk) hB (by positivity : (0 : ℝ) ≤ 1 / P.vk)
    rwa [← Real.rpow_mul hq0, mul_one_div_cancel hv.ne', Real.rpow_one] at h
  have h2 : (P.Cq * (Real.log n ^ (P.vk / 2) / (n : ℝ) ^ P.th)) ^ (1 / P.vk) =
      P.Cq ^ (1 / P.vk) * (Real.log n ^ (1 / 2 : ℝ) / (n : ℝ) ^ (P.th / P.vk)) := by
    rw [Real.mul_rpow hCq.le (div_nonneg (Real.rpow_nonneg hl _) hθ.le),
      Real.div_rpow (Real.rpow_nonneg hl _) hθ.le, ← Real.rpow_mul hl, ← Real.rpow_mul hn0.le,
      div_mul_eq_mul_div, mul_one_div_cancel hv.ne', mul_one_div]
  rw [← h2]
  exact h1

/-- `e^s 𝔮_n ≤ n^{-ϑ/(4ϰ)}` (condition (e), `2 ≤ p ≤ n^A`). -/
theorem exp_s_mul_qSup_le (hI : CondI P n) {p : ℕ} (hp2 : 2 ≤ p)
    (hpA : (p : ℝ) ≤ (n : ℝ) ^ P.A) :
    Real.exp P.s * P.qSup p n ≤ (n : ℝ) ^ (-(P.th / (4 * P.vk))) := by
  have hn0 : (0 : ℝ) < n := by have := hI.n_ge_256; linarith
  have h := hI.qSup_le_env hp2 hpA
  have he := hI.e_q
  calc Real.exp P.s * P.qSup p n
      ≤ Real.exp P.s * (P.Cq ^ (1 / P.vk) * (Real.log n ^ (1 / 2 : ℝ) / (n : ℝ) ^ (P.th / P.vk))) :=
        mul_le_mul_of_nonneg_left h (Real.exp_pos _).le
    _ = Real.exp P.s * P.Cq ^ (1 / P.vk) * Real.log n ^ (1 / 2 : ℝ) / (n : ℝ) ^ (P.th / P.vk) := by
        ring
    _ ≤ (n : ℝ) ^ (3 * P.th / (4 * P.vk)) / (n : ℝ) ^ (P.th / P.vk) :=
        div_le_div_of_nonneg_right he (Real.rpow_nonneg hn0.le _)
    _ = (n : ℝ) ^ (-(P.th / (4 * P.vk))) := by
        rw [← Real.rpow_sub hn0]
        congr 1
        ring

/-- `e^s 𝔮_n ≤ 1/2`. -/
theorem exp_s_mul_qSup_le_half (hI : CondI P n) {p : ℕ} (hp2 : 2 ≤ p)
    (hpA : (p : ℝ) ≤ (n : ℝ) ^ P.A) : Real.exp P.s * P.qSup p n ≤ 1 / 2 := by
  have hn0 : (0 : ℝ) < n := by have := hI.n_ge_256; linarith
  refine le_trans (hI.exp_s_mul_qSup_le hp2 hpA) ?_
  rw [Real.rpow_neg hn0.le, inv_eq_one_div]
  exact div_le_div_of_nonneg_left zero_le_one two_pos hI.e_two

/-- `𝔮_n ≤ 1/2`. -/
theorem qSup_le_half (hI : CondI P n) {p : ℕ} (hp2 : 2 ≤ p)
    (hpA : (p : ℝ) ≤ (n : ℝ) ^ P.A) : P.qSup p n ≤ 1 / 2 := by
  have h := hI.exp_s_mul_qSup_le_half hp2 hpA
  have h1 : 1 ≤ Real.exp (P.s : ℝ) := Real.one_le_exp (Nat.cast_nonneg _)
  have := le_mul_of_one_le_left (P.qSup_nonneg p n) h1
  linarith

/-- `C_𝔮 r_{n,ϰ} ≤ 1`, directly from (e) and `C_𝔮 ≥ 1` (sketch §2.4). -/
theorem Cq_mul_rNKappa_le_one (hI : CondI P n) {p : ℕ} (hp2 : 2 ≤ p)
    (hpA : (p : ℝ) ≤ (n : ℝ) ^ P.A) : P.Cq * rNKappa n p P.vk ≤ 1 := by
  have hn1 := hI.one_le_n
  have hn1' : (1 : ℝ) ≤ n := by exact_mod_cast hn1
  have hn0 : (0 : ℝ) < n := by linarith
  have hl : 0 ≤ Real.log n := by linarith [hI.log_ge_8]
  have hv := P.vk_pos
  have hCq := P.Cq_pos
  have hth := P.th_pos
  have hZ0 : 0 ≤ P.Cq ^ (1 / P.vk) * Real.log n ^ (1 / 2 : ℝ) := by positivity
  have hZ : P.Cq ^ (1 / P.vk) * Real.log n ^ (1 / 2 : ℝ) ≤ (n : ℝ) ^ (3 * P.th / (4 * P.vk)) := by
    have he := hI.e_q
    have h1 : 1 ≤ Real.exp (P.s : ℝ) := Real.one_le_exp (Nat.cast_nonneg _)
    have : P.Cq ^ (1 / P.vk) * Real.log n ^ (1 / 2 : ℝ) ≤
        Real.exp P.s * P.Cq ^ (1 / P.vk) * Real.log n ^ (1 / 2 : ℝ) := by
      rw [mul_assoc]; exact le_mul_of_one_le_left hZ0 h1
    linarith
  have e1 : (1 / 2 : ℝ) * P.vk = P.vk / 2 := by ring
  have e2 : 3 * P.th / (4 * P.vk) * P.vk = 3 * P.th / 4 := by
    rw [div_mul_eq_mul_div, div_eq_div_iff (by positivity) (by norm_num)]; ring
  have hZv : P.Cq * Real.log n ^ (P.vk / 2) ≤ (n : ℝ) ^ (3 * P.th / 4) := by
    have h := Real.rpow_le_rpow hZ0 hZ hv.le
    rw [Real.mul_rpow (by positivity) (by positivity), ← Real.rpow_mul hCq.le, ← Real.rpow_mul hl,
      ← Real.rpow_mul hn0.le, one_div_mul_cancel hv.ne', Real.rpow_one, e1, e2] at h
    exact h
  have hr := rNKappa_le_envelope hn1 P.hvk1 hp2 hpA
  calc P.Cq * rNKappa n p P.vk ≤ P.Cq * (Real.log n ^ (P.vk / 2) / (n : ℝ) ^ P.th) :=
        mul_le_mul_of_nonneg_left hr hCq.le
    _ = P.Cq * Real.log n ^ (P.vk / 2) / (n : ℝ) ^ P.th := by ring
    _ ≤ (n : ℝ) ^ (3 * P.th / 4) / (n : ℝ) ^ P.th :=
        div_le_div_of_nonneg_right hZv (Real.rpow_nonneg hn0.le _)
    _ ≤ 1 := by
        rw [div_le_one (Real.rpow_pos_of_pos hn0 _)]
        exact Real.rpow_le_rpow_of_exponent_le hn1' (by linarith)

/-- `r_{n,ϰ} ≤ 1`. -/
theorem rNKappa_le_one (hI : CondI P n) {p : ℕ} (hp2 : 2 ≤ p)
    (hpA : (p : ℝ) ≤ (n : ℝ) ^ P.A) : rNKappa n p P.vk ≤ 1 := by
  have h := hI.Cq_mul_rNKappa_le_one hp2 hpA
  have := le_mul_of_one_le_left (rNKappa_nonneg n p P.vk) P.Cq_ge_one
  linarith

/-- `n^{-2} ≤ r_{n,ϰ}` (for `p ≥ 1`). -/
theorem inv_sq_le_rNKappa (hI : CondI P n) {p : ℕ} (hp : 1 ≤ p) :
    (n : ℝ) ^ (-(2 : ℝ)) ≤ rNKappa n p P.vk := by
  have hl := hI.log_ge_8
  have hn0 : (0 : ℝ) < n := by have := hI.n_ge_256; linarith
  have hrN := rNKappa_pos P.vk (by linarith) hp
  rw [← Real.log_le_log_iff (by positivity) hrN, Real.log_rpow hn0, log_rN P.vk (by linarith) hp]
  have h1 : 0 ≤ (P.vk - 1) * Real.log p :=
    mul_nonneg (by linarith [P.hvk1]) (Real.log_natCast_nonneg p)
  have h2 : 0 ≤ P.vk / 2 * Real.log (Real.log n) :=
    mul_nonneg (by linarith [P.vk_pos]) (Real.log_nonneg (by linarith))
  linarith

end CondI

namespace P1Par

variable (P : P1Par)

/-- Every `|S| + s₀` with `|S| ≤ m̄ ≤ c_w log n` and `s₀ ≤ s` lies in the window (moved from `Dist.lean` 1188). -/
lemma card_le_q {n : ℕ} (h : Cor2G.CondI P n) {m s0 : ℕ} (hm : (m : ℝ) ≤ P.cw * Real.log n)
    (hs : s0 ≤ P.s) : m + s0 ≤ P.q n := by
  unfold q p1_q
  apply Nat.le_floor
  have hl := h.log_ge_8
  have : (s0 : ℝ) ≤ P.s := by exact_mod_cast hs
  push_cast
  have : (P.s : ℝ) ≤ P.s * Real.log n := le_mul_of_one_le_right (Nat.cast_nonneg _) (by linarith)
  nlinarith

end P1Par

end Cor2G
end SmcBvs
