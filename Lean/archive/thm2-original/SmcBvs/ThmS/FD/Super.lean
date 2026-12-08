import SmcBvs.ThmS.FD.OnGood

/-!
# Theorem FD: Lemma C.5 (one superset) and Lemma C.6(a) (superset sums on `𝒢_n`) (W1, skeleton)

`THM2.md` §4 Part C. Route (`THM2_REUSE.md` Risk 1): **not** Lemma X's `BF_pointwise`; build C.5 from the A.4
lemmas: `lr_eq` (C.1), `Dfac_ratio_ge_lambdaMin` (determinant, (F_w)), `Msmooth_le_scaled_proj` for `S`,
`Msmooth_ge_proj_of_lambdaMin` for `S₀` (`g = Nφ₀²`, (F_λ) at `J = ∅`), `Msmooth_mono_cols` (`t_S ≥ t_{S₀}`),
`(P_S − P_{S₀}) y_c = (P_S − P_{S₀}) e_c` (`LX.muVec_mem`), Lemma C.4(b), (d) (`onGood_b`, `onGood_d`), `log(1+x) ≤ x`,
and `ν n/((n+1)N) = ½(1 + (2a₀n+1)/(n²−1))`.

`ups … j₁` is `Υ_n^{>j₁}` (`Υ_n = ups … 0`); its expectation is in `SuperExp.lean`.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix
open SmcBvs.LX (eC Qc)

namespace SmcBvs
namespace TS

variable {n p : ℕ} {s0 : ℕ} {A M φ0 g0 c : ℝ} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ}

open Classical in
/-- `Υ_n^{>j₁} = Σ_{J ⊆ [p]∖S₀, j₁ < |J| ≤ m♯} (w(s₀+|J|)/w(s₀)) (n+1)^{−|J|/2} (1+1/g₀)^{|J|/2} e^{|J|ε_n}
e^{χ²_J/2} 1{χ²_J ≤ τ_{|J|}}` (`THM2.md` Lemma C.6). -/
def ups (s0 : ℕ) (A g0 : ℝ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) (j1 : ℕ) : ℝ :=
  ∑ J ∈ (univ \ suppF β).powerset.filter (fun J => j1 < J.card ∧ J.card ≤ msharp n p s0),
    wPrior p (s0 + J.card) / wPrior p s0 * ((n : ℝ) + 1) ^ (-(J.card : ℝ) / 2) *
      (1 + 1 / g0) ^ ((J.card : ℝ) / 2) * Real.exp (J.card * epsN s0 A n) *
      (if chiJ X β ε J ≤ tauJ A n J.card then Real.exp (chiJ X β ε J / 2) else 0)

/-! ## Shared helpers (W1; also used by `Under`, `UnderMass`, `Assembly`, `Main`) -/

theorem fd_wP_nonneg (p k : ℕ) : 0 ≤ wPrior p k := by unfold wPrior; positivity

theorem fd_sq_nonneg (v : Fin n → ℝ) : 0 ≤ sq v := by unfold sq; exact dot_self_nonneg' v

theorem fd_one_le_log (hn : 3 ≤ n) : 1 ≤ Real.log n := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  rw [Real.le_log_iff_exp_le hn0]
  have h3 : (3 : ℝ) ≤ n := by exact_mod_cast hn
  linarith [Real.exp_one_lt_d9]

theorem fd_yc_add (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) :
    yc X β ε = muVec (DX X) β + eC ε := by
  rw [yc_eq]; rfl

theorem fd_Qc_eq (hn : 1 ≤ n) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ)
    (S : Finset (Fin p)) : Qc (noiseData X β ε) S = Qscore n (XT X S) (yc X β ε) := by
  unfold yc
  rw [LX.Qc_eq_Qscore hn, Aof_noiseData]

theorem fd_Qc_nonneg (hn : 1 ≤ n) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ)
    (S : Finset (Fin p)) : 0 ≤ Qc (noiseData X β ε) S := by
  rw [fd_Qc_eq hn]; exact Qscore_nonneg hn _ _

theorem fd_bsc_pos (hn : 2 ≤ n) {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {ε : Fin n → ℝ}
    (hy : ¬ IsConstVec (yraw (noiseData X β ε))) : 0 < bsc X β ε := by
  have := LX.ssd_pos_of_nonconst hn hy
  unfold bsc sy
  exact mul_pos b0_pos (pow_pos this 2)

/-- `P_T μ = μ` for `T ⊇ S₀`. -/
theorem fd_proj_mu (hn : 2 ≤ n) (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) {T : Finset (Fin p)}
    (hT : suppF β ⊆ T) : PT X T *ᵥ muVec (DX X) β = muVec (DX X) β := by
  obtain ⟨θ, hθ⟩ := LX.muVec_mem hn hnc hT
  rw [hθ]
  exact colProj_mulVec_col (XT X T) θ

/-- `0 ≤ yᵀP_Ty ≤ ‖y‖²`. -/
theorem fd_quad_le (X : Fin n → Fin p → ℝ) (T : Finset (Fin p)) (y : Fin n → ℝ) :
    0 ≤ y ⬝ᵥ PT X T *ᵥ y ∧ y ⬝ᵥ PT X T *ᵥ y ≤ sq y := by
  have h1 := dot_colProj (XT X T) y
  have h2 := dot_self_split (XT X T) y
  have h3 := dot_self_nonneg' (colProj (XT X T) *ᵥ y)
  have h4 := dot_self_nonneg' (y - colProj (XT X T) *ᵥ y)
  unfold PT sq
  constructor <;> linarith

/-- `t_T ≤ (n/(n+1)) yᵀP_Ty`. -/
theorem fd_M_le (hn : 1 ≤ n) (X : Fin n → Fin p → ℝ) (T : Finset (Fin p)) (y : Fin n → ℝ) :
    y ⬝ᵥ Msmooth n (XT X T) *ᵥ y ≤ (n : ℝ) / (n + 1) * (y ⬝ᵥ PT X T *ᵥ y) := by
  have h := forms_of_loewner (Msmooth_le_scaled_proj hn (XT X T)) y
  rw [smul_mulVec, dotProduct_smul, smul_eq_mul] at h
  exact h

/-- `(n/(n+1))(1 − η_n) yᵀP_Ty ≤ t_T` when `λ_min(G_T) ≥ Nφ₀² > 0`, `T ≠ ∅`. -/
theorem fd_M_ge (hn : 2 ≤ n) {φ0 : ℝ} (hφ0 : 0 < φ0) (X : Fin n → Fin p → ℝ) {T : Finset (Fin p)}
    (hT : T.Nonempty) (hl : ((n : ℝ) - 1) * φ0 ^ 2 ≤ lambdaMin (gramT X T)) (y : Fin n → ℝ) :
    (n : ℝ) / (n + 1) * (1 - etaN φ0 n) * (y ⬝ᵥ PT X T *ᵥ y) ≤ y ⬝ᵥ Msmooth n (XT X T) *ᵥ y := by
  have : Nonempty T := hT.to_subtype
  have hn2 : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have hN : (0 : ℝ) < (n : ℝ) - 1 := by linarith
  have hg : 0 < ((n : ℝ) - 1) * φ0 ^ 2 := mul_pos hN (pow_pos hφ0 2)
  have h := forms_of_loewner (Msmooth_ge_proj_of_lambdaMin (by omega : 1 ≤ n) hg (XT X T) hl) y
  rw [smul_mulVec, dotProduct_smul, smul_eq_mul] at h
  unfold etaN PT
  exact h

/-- `‖(P_T − P_S)y‖² = yᵀP_Ty − yᵀP_Sy` for `S ⊆ T`. -/
theorem fd_projdiff_sq (X : Fin n → Fin p → ℝ) {S T : Finset (Fin p)} (hST : S ⊆ T) (y : Fin n → ℝ) :
    sq ((PT X T - PT X S) *ᵥ y) = y ⬝ᵥ PT X T *ᵥ y - y ⬝ᵥ PT X S *ᵥ y := by
  have h : sq ((PT X T - PT X S) *ᵥ y) = y ⬝ᵥ (PT X T - PT X S) *ᵥ y :=
    sq_proj_eq (projDiff_isHermitian (Xmat (DX X)) S T) (projDiff_idem (Xmat (DX X)) hST) y
  rw [h, sub_mulVec, dotProduct_sub]

/-- `(P_T − P_S) y_c = (P_T − P_S) e_c` for `S₀ ⊆ S ⊆ T`... (both fix `μ`). -/
theorem fd_projdiff_yc (hn : 2 ≤ n) (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) {S T : Finset (Fin p)}
    (hS : suppF β ⊆ S) (hT : suppF β ⊆ T) (ε : Fin n → ℝ) :
    (PT X T - PT X S) *ᵥ yc X β ε = (PT X T - PT X S) *ᵥ eC ε := by
  have h0 : (PT X T - PT X S) *ᵥ muVec (DX X) β = 0 := by
    rw [sub_mulVec, fd_proj_mu hn hnc hT, fd_proj_mu hn hnc hS, sub_self]
  rw [fd_yc_add, mulVec_add, h0, zero_add]

/-- `ℓ(S)/ℓ(U) = (ℓ(S)/ℓ(T))(ℓ(T)/ℓ(U))`. -/
theorem fd_lr_mul (hn : 3 ≤ n) (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) {ε : Fin n → ℝ}
    (hy : ¬ IsConstVec (yraw (noiseData X β ε))) (S T U : Finset (Fin p)) :
    lr X β ε S U = lr X β ε S T * lr X β ε T U := by
  have hT := (ell_pos hn hnc β ε hy T).ne'
  have hU := (ell_pos hn hnc β ε hy U).ne'
  unfold lr
  field_simp

theorem fd_lr_nonneg (hn : 3 ≤ n) (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) {ε : Fin n → ℝ}
    (hy : ¬ IsConstVec (yraw (noiseData X β ε))) (S T : Finset (Fin p)) : 0 ≤ lr X β ε S T :=
  div_nonneg (ell_pos hn hnc β ε hy S).le (ell_pos hn hnc β ε hy T).le

theorem fd_lr_self (hn : 3 ≤ n) (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) {ε : Fin n → ℝ}
    (hy : ¬ IsConstVec (yraw (noiseData X β ε))) (S : Finset (Fin p)) : lr X β ε S S = 1 :=
  div_self (ell_pos hn hnc β ε hy S).ne'

/-- `(x^{j/2})² = x^j`. -/
theorem fd_rpow_half_sq {x : ℝ} (hx : 0 ≤ x) (j : ℕ) : (x ^ ((j : ℝ) / 2)) ^ 2 = x ^ j := by
  rw [← Real.rpow_natCast (x ^ ((j : ℝ) / 2)) 2, ← Real.rpow_mul hx, ← Real.rpow_natCast x j]
  congr 1; push_cast; ring

/-- `(y²)^{j/2} = y^j` for `y ≥ 0`. -/
theorem fd_sq_rpow_half {y : ℝ} (hy : 0 ≤ y) (j : ℕ) : (y ^ 2) ^ ((j : ℝ) / 2) = y ^ j := by
  rw [← Real.rpow_natCast y 2, ← Real.rpow_mul hy, ← Real.rpow_natCast y j]
  congr 1; push_cast; ring

/-- `υ_n ≥ 1`, `ε_n ≥ 0` (needs `1 ≤ A`; replaces the skeleton's `upsN_ge_one`, which was false without it and is removed, DECISIONS T2-8). -/
theorem fd_upsN_ge_one (hA : 1 ≤ A) (h : NCond s0 A M φ0 g0 c n) :
    1 ≤ upsN s0 A n ∧ 0 ≤ epsN s0 A n := by
  have hn : (16 : ℝ) ≤ n := by exact_mod_cast h.n16
  have hlog2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hCA : 0 < CAF A := by unfold CAF; linarith
  have hsA : 0 ≤ (s0 : ℝ) * A := mul_nonneg (Nat.cast_nonneg _) (by linarith)
  have hCm : 0 < CmF s0 A := by
    unfold CmF
    have : 0 ≤ ((s0 : ℝ) * A + ((s0 : ℝ) + 2) / 2) / Real.log 2 :=
      div_nonneg (add_nonneg hsA (by positivity)) hlog2.le
    have : (0 : ℝ) ≤ s0 := Nat.cast_nonneg _
    linarith
  have hlogn : 0 ≤ Real.log n := Real.log_natCast_nonneg n
  have hδ0 : 0 ≤ deltaN s0 A n := by
    unfold deltaN
    have : 0 ≤ CAF A * CmF s0 A * Real.log n ^ 2 / ((n : ℝ) - 1) :=
      div_nonneg (mul_nonneg (mul_nonneg hCA.le hCm.le) (sq_nonneg _)) (by linarith)
    have : 0 ≤ 3 * Real.sqrt (Real.log n / ((n : ℝ) - 1)) := by positivity
    linarith
  have hδ := h.delta
  have hr0 : 0 ≤ (2 * a0 * n + 1) / ((n : ℝ) ^ 2 - 1) :=
    div_nonneg (by unfold a0; positivity) (by nlinarith)
  have hups : 1 ≤ upsN s0 A n := by
    unfold upsN
    rw [le_div_iff₀ (by linarith)]
    linarith
  refine ⟨hups, ?_⟩
  unfold epsN
  exact div_nonneg (mul_nonneg (mul_nonneg (by linarith) hCA.le) hlogn) (by norm_num)

theorem ups_nonneg (hg0 : 0 < g0) (j1 : ℕ) (ε : Fin n → ℝ) : 0 ≤ ups s0 A g0 X β ε j1 := by
  unfold ups
  refine Finset.sum_nonneg fun J _ => ?_
  have h1 : 0 ≤ 1 + 1 / g0 := add_nonneg zero_le_one (one_div_pos.mpr hg0).le
  have hi : 0 ≤ (if chiJ X β ε J ≤ tauJ A n J.card then Real.exp (chiJ X β ε J / 2) else 0) := by
    split_ifs
    · exact (Real.exp_pos _).le
    · exact le_rfl
  exact mul_nonneg (mul_nonneg (mul_nonneg (mul_nonneg
    (div_nonneg (fd_wP_nonneg _ _) (fd_wP_nonneg _ _)) (Real.rpow_nonneg (by positivity) _))
    (Real.rpow_nonneg h1 _)) (Real.exp_pos _).le) hi

theorem fd_chiJ_continuous (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (J : Finset (Fin p)) :
    Continuous fun ε : Fin n → ℝ => chiJ X β ε J := by
  simp only [chiJ, sq, eC, dotProduct, Matrix.mulVec]
  fun_prop

/-- The truncated exponential `ε ↦ e^{χ²_J/2} 1{χ²_J ≤ τ}` is measurable. -/
theorem fd_trunc_measurable (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (J : Finset (Fin p)) (τ : ℝ) :
    Measurable fun ε : Fin n → ℝ =>
      if chiJ X β ε J ≤ τ then Real.exp (chiJ X β ε J / 2) else 0 := by
  have hc := fd_chiJ_continuous X β J
  exact Measurable.ite (measurableSet_le hc.measurable measurable_const)
    (Real.continuous_exp.comp (hc.div_const 2)).measurable measurable_const

/-- `ε ↦ Υ_n^{>j₁}(ε)` is measurable. -/
theorem ups_measurable (j1 : ℕ) : Measurable fun ε : Fin n → ℝ => ups s0 A g0 X β ε j1 := by
  unfold ups
  refine Finset.measurable_sum _ fun J _ => ?_
  exact (fd_trunc_measurable X β J _).const_mul _

/-- `ν n/((n+1)N(1−δ)) = υ_n/2`. -/
theorem fd_coef (hn : 16 ≤ n) {d : ℝ} (hd : d ≤ 1 / 2) :
    nuPost n * ((n : ℝ) / ((n : ℝ) + 1)) / (((n : ℝ) - 1) * (1 - d)) =
      (1 + (2 * a0 * n + 1) / ((n : ℝ) ^ 2 - 1)) / (1 - d) / 2 := by
  have hnR : (16 : ℝ) ≤ n := by exact_mod_cast hn
  have h1 : (n : ℝ) - 1 ≠ 0 := by linarith
  have h2 : (n : ℝ) + 1 ≠ 0 := by linarith
  have h3 : (n : ℝ) ^ 2 - 1 ≠ 0 := by
    rw [show (n : ℝ) ^ 2 - 1 = ((n : ℝ) - 1) * ((n : ℝ) + 1) by ring]; exact mul_ne_zero h1 h2
  have h4 : 1 - d ≠ 0 := by linarith
  unfold nuPost
  field_simp
  ring

/-- Determinant factor of C.5: `(D_{S₀}/D_S)^{1/2} ≤ (n+1)^{−j/2}(1+1/g₀)^{j/2}` from `D_S/D_{S₀} ≥ ((n+1)/(1+1/g₀))^j`. -/
theorem fd_det_part {g0 : ℝ} (hg0 : 0 < g0) (j : ℕ) {D0 DS : ℝ} (hD0 : 0 < D0) (hDS : 0 < DS)
    (hDr : (((n : ℝ) + 1) / (1 + 1 / g0)) ^ j ≤ DS / D0) :
    Real.sqrt (D0 / DS) ≤ ((n : ℝ) + 1) ^ (-(j : ℝ) / 2) * (1 + 1 / g0) ^ ((j : ℝ) / 2) := by
  have hx1 : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  have hgpos : 0 < 1 + 1 / g0 := by have := one_div_pos.mpr hg0; linarith
  have hRp : 0 < (((n : ℝ) + 1) / (1 + 1 / g0)) ^ j := pow_pos (div_pos hx1 hgpos) j
  have hE0 : 0 ≤ ((n : ℝ) + 1) ^ (-(j : ℝ) / 2) * (1 + 1 / g0) ^ ((j : ℝ) / 2) :=
    mul_nonneg (Real.rpow_nonneg hx1.le _) (Real.rpow_nonneg hgpos.le _)
  have hE2 : (((n : ℝ) + 1) ^ (-(j : ℝ) / 2) * (1 + 1 / g0) ^ ((j : ℝ) / 2)) ^ 2 =
      1 / (((n : ℝ) + 1) / (1 + 1 / g0)) ^ j := by
    rw [neg_div, Real.rpow_neg hx1.le, mul_pow, inv_pow, fd_rpow_half_sq hx1.le,
      fd_rpow_half_sq hgpos.le, div_pow]
    have : ((n : ℝ) + 1) ^ j ≠ 0 := (pow_pos hx1 j).ne'
    have : (1 + 1 / g0) ^ j ≠ 0 := (pow_pos hgpos j).ne'
    field_simp
  have h1 : D0 / DS ≤ 1 / (((n : ℝ) + 1) / (1 + 1 / g0)) ^ j := by
    rw [← one_div_div DS D0]
    exact one_div_le_one_div_of_le hRp hDr
  calc Real.sqrt (D0 / DS)
      ≤ Real.sqrt ((((n : ℝ) + 1) ^ (-(j : ℝ) / 2) * (1 + 1 / g0) ^ ((j : ℝ) / 2)) ^ 2) :=
        Real.sqrt_le_sqrt (by rw [hE2]; exact h1)
    _ = _ := Real.sqrt_sq hE0

/-- Score factor of C.5 (pure arithmetic): `(u₀/u)^ν ≤ e^{υχ/2 + ρ}`. -/
theorem fd_score_part {u u0 Δt χ ηY ν c B ρ υ : ℝ} (hu0eq : u0 = u + Δt) (hB : 0 < B)
    (hulow : B ≤ u) (hu0 : 0 < u0) (hΔ : Δt ≤ c * (χ + ηY)) (hχ : 0 ≤ χ) (hν : 0 ≤ ν) (hc : 0 ≤ c)
    (hcoef : ν * c / B = υ / 2) (hρ : ν * c * ηY / u ≤ ρ) :
    (u0 / u) ^ ν ≤ Real.exp (υ / 2 * χ + ρ) := by
  have hu : 0 < u := lt_of_lt_of_le hB hulow
  have hratio : u0 / u = Δt / u + 1 := by rw [hu0eq, add_div, div_self hu.ne', add_comm]
  have h1 : (u0 / u) ^ ν ≤ Real.exp (Δt / u) ^ ν := by
    refine Real.rpow_le_rpow (div_pos hu0 hu).le ?_ hν
    rw [hratio]; exact Real.add_one_le_exp _
  refine h1.trans ?_
  rw [← Real.exp_mul]
  apply Real.exp_le_exp.mpr
  have hK0 : 0 ≤ ν * c := mul_nonneg hν hc
  have hs1 : Δt / u * ν ≤ ν * c * χ / u + ν * c * ηY / u := by
    rw [div_mul_eq_mul_div, ← add_div]
    refine div_le_div_of_nonneg_right ?_ hu.le
    have := mul_le_mul_of_nonneg_left hΔ hν
    linarith only [this]
  have hs2 : ν * c * χ / u ≤ ν * c * χ / B :=
    div_le_div_of_nonneg_left (mul_nonneg hK0 hχ) hB hulow
  have hs3 : ν * c * χ / B = υ / 2 * χ := by rw [mul_div_right_comm, hcoef]
  linarith only [hs1, hs2, hs3, hρ]

/-- `t_S − t_{S₀} ≤ (n/(n+1))((yᵀP_Sy − yᵀP_{S₀}y) + η_n‖y‖²)` (A.4(b) for `S`, A.4(c) for `S₀`). -/
theorem fd_tdiff (hn : 2 ≤ n) {φ0 : ℝ} (hφ0 : 0 < φ0) (X : Fin n → Fin p → ℝ) {S0 S : Finset (Fin p)}
    (hS0ne : S0.Nonempty) (hl0 : ((n : ℝ) - 1) * φ0 ^ 2 ≤ lambdaMin (gramT X S0)) (y : Fin n → ℝ) :
    y ⬝ᵥ Msmooth n (XT X S) *ᵥ y - y ⬝ᵥ Msmooth n (XT X S0) *ᵥ y ≤
      (n : ℝ) / (n + 1) * ((y ⬝ᵥ PT X S *ᵥ y - y ⬝ᵥ PT X S0 *ᵥ y) + etaN φ0 n * sq y) := by
  have hMS := fd_M_le (by omega : 1 ≤ n) X S y
  have hM0 := fd_M_ge hn hφ0 X hS0ne hl0 y
  have hq0 := (fd_quad_le X S0 y).2
  have hη : 0 ≤ etaN φ0 n := by
    have hn2 : (2 : ℝ) ≤ n := by exact_mod_cast hn
    unfold etaN
    have : 0 < ((n : ℝ) + 1) * (((n : ℝ) - 1) * φ0 ^ 2) :=
      mul_pos (by linarith) (mul_pos (by linarith) (pow_pos hφ0 2))
    positivity
  have hnn : (0 : ℝ) ≤ (n : ℝ) / (n + 1) := by positivity
  have h3 := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hq0 hη) hnn
  linarith only [hMS, hM0, h3]

/-- **Lemma C.5 (one superset)**: on `𝒢_n`, for `J ⊆ [p]∖S₀` with `1 ≤ |J| ≤ m♯`,
`ℓ(S₀∪J)/ℓ(S₀) ≤ (w(s₀+j)/w(s₀)) (n+1)^{−j/2} (1+1/g₀)^{j/2} exp{υ_n χ²_J/2 + ρ_n}`. -/
theorem superset_ratio (h : FDHyp s0 A M φ0 g0 c n p X β) {ε : Fin n → ℝ}
    (hy : ¬ IsConstVec (yraw (noiseData X β ε))) (hG : Good s0 A X β ε) {J : Finset (Fin p)}
    (hJ : Disjoint J (suppF β)) (hj1 : 1 ≤ J.card) (hjm : J.card ≤ msharp n p s0) :
    lr X β ε (suppF β ∪ J) (suppF β) ≤
      wPrior p (s0 + J.card) / wPrior p s0 * ((n : ℝ) + 1) ^ (-(J.card : ℝ) / 2) *
        (1 + 1 / g0) ^ ((J.card : ℝ) / 2) *
        Real.exp (upsN s0 A n / 2 * chiJ X β ε J + rhoN M φ0 n) := by
  have hn16 := h.nc.n16
  have hn3 : 3 ≤ n := by omega
  have hn2 : 2 ≤ n := by omega
  have hn1 : 1 ≤ n := by omega
  have hnR : (16 : ℝ) ≤ n := by exact_mod_cast hn16
  have hnc := h.cl.nonconst
  have hcS0 := h.cl.card_S0
  have hS0S : suppF β ⊆ suppF β ∪ J := Finset.subset_union_left
  have hcardS : (suppF β ∪ J).card = s0 + J.card := by
    rw [Finset.card_union_of_disjoint hJ.symm, hcS0]
  rw [lr_eq hn3 hnc β ε hy (suppF β ∪ J) (suppF β), hcardS, hcS0]
  -- determinant factor
  have hSne : (suppF β ∪ J).Nonempty := by
    obtain ⟨x, hx⟩ := Finset.card_pos.mp (by omega : 0 < J.card)
    exact ⟨x, Finset.mem_union_right _ hx⟩
  have hDr : (((n : ℝ) + 1) / (1 + 1 / g0)) ^ ((suppF β ∪ J).card - (suppF β).card) ≤
      Dfac n (XT X (suppF β ∪ J)) / Dfac n (XT X (suppF β)) :=
    Dfac_ratio_ge_lambdaMin n (Xmat (DX X)) hS0S hSne h.hg0 (h.cl.floor_w J hJ hjm)
  rw [hcardS, hcS0, Nat.add_sub_cancel_left] at hDr
  have hsqrt := fd_det_part h.hg0 J.card (lt_of_lt_of_le one_pos (one_le_Dfac n _))
    (lt_of_lt_of_le one_pos (one_le_Dfac n _)) hDr
  -- score factor
  have hδ := h.nc.delta
  have hN : (0 : ℝ) < (n : ℝ) - 1 := by linarith
  have hNd : 0 < ((n : ℝ) - 1) * (1 - deltaN s0 A n) := mul_pos hN (by linarith)
  have hbpos := fd_bsc_pos hn2 hy
  have hQlow : ((n : ℝ) - 1) * (1 - deltaN s0 A n) ≤ Qc (noiseData X β ε) (suppF β ∪ J) :=
    onGood_b h hG hS0S (by rw [hcardS]; omega)
  have hulow : ((n : ℝ) - 1) * (1 - deltaN s0 A n) ≤
      2 * bsc X β ε + Qc (noiseData X β ε) (suppF β ∪ J) := by linarith
  have hu0 : 0 < 2 * bsc X β ε + Qc (noiseData X β ε) (suppF β) := by
    have := fd_Qc_nonneg hn1 X β ε (suppF β); linarith
  have hu0eq : 2 * bsc X β ε + Qc (noiseData X β ε) (suppF β) =
      (2 * bsc X β ε + Qc (noiseData X β ε) (suppF β ∪ J)) +
        (tS X β ε (suppF β ∪ J) - tS X β ε (suppF β)) := by
    rw [Qc_eq_sub hn1 X β ε, Qc_eq_sub hn1 X β ε]; ring
  have hS0ne : (suppF β).Nonempty := Finset.card_pos.mp (by rw [hcS0]; exact h.hs0)
  have hl0 : ((n : ℝ) - 1) * φ0 ^ 2 ≤ lambdaMin (gramT X (suppF β)) := by
    have := h.cl.floor_lam ∅ (Finset.disjoint_empty_left _) (Nat.zero_le _)
    rwa [Finset.union_empty] at this
  have hdiff : chiJ X β ε J = yc X β ε ⬝ᵥ PT X (suppF β ∪ J) *ᵥ yc X β ε -
      yc X β ε ⬝ᵥ PT X (suppF β) *ᵥ yc X β ε := by
    rw [← fd_projdiff_sq X hS0S (yc X β ε), fd_projdiff_yc hn2 hnc (Finset.Subset.refl _) hS0S ε]
    rfl
  have hΔ : tS X β ε (suppF β ∪ J) - tS X β ε (suppF β) ≤
      (n : ℝ) / (n + 1) * (chiJ X β ε J + etaN φ0 n * sq (yc X β ε)) := by
    rw [hdiff]
    exact fd_tdiff hn2 h.hφ0 X hS0ne hl0 (yc X β ε)
  have hcoef : nuPost n * ((n : ℝ) / ((n : ℝ) + 1)) / (((n : ℝ) - 1) * (1 - deltaN s0 A n)) =
      upsN s0 A n / 2 := fd_coef hn16 hδ
  have hQf := fd_score_part hu0eq hNd hulow hu0 hΔ (fd_sq_nonneg _) (nuPost_pos n).le
    (by positivity) hcoef (onGood_d h hG hulow)
  -- assemble
  have hw0 : 0 ≤ wPrior p (s0 + J.card) / wPrior p s0 :=
    div_nonneg (fd_wP_nonneg _ _) (fd_wP_nonneg _ _)
  have hE0 : 0 ≤ ((n : ℝ) + 1) ^ (-(J.card : ℝ) / 2) * (1 + 1 / g0) ^ ((J.card : ℝ) / 2) :=
    mul_nonneg (Real.rpow_nonneg (by positivity) _)
      (Real.rpow_nonneg (add_nonneg zero_le_one (one_div_pos.mpr h.hg0).le) _)
  calc _ ≤ wPrior p (s0 + J.card) / wPrior p s0 *
        (((n : ℝ) + 1) ^ (-(J.card : ℝ) / 2) * (1 + 1 / g0) ^ ((J.card : ℝ) / 2)) *
        Real.exp (upsN s0 A n / 2 * chiJ X β ε J + rhoN M φ0 n) :=
        mul_le_mul (mul_le_mul_of_nonneg_left hsqrt hw0) hQf
          (Real.rpow_nonneg (div_pos hu0 (lt_of_lt_of_le hNd hulow)).le _) (mul_nonneg hw0 hE0)
    _ = _ := by ring

open Classical in
/-- **Lemma C.6(a)**: on `𝒢_n`, `Σ_{j₁ < |J| ≤ m♯} ℓ(S₀∪J)/ℓ(S₀) ≤ e^{ρ_n} Υ_n^{>j₁}` (by (G3) every indicator is 1,
and `e^{υ_nχ²/2} ≤ e^{χ²/2} e^{jε_n}` for `χ² ≤ τ_j`). -/
theorem superset_sum_le (h : FDHyp s0 A M φ0 g0 c n p X β) {ε : Fin n → ℝ}
    (hy : ¬ IsConstVec (yraw (noiseData X β ε))) (hG : Good s0 A X β ε) (j1 : ℕ) :
    ∑ J ∈ (univ \ suppF β).powerset.filter (fun J => j1 < J.card ∧ J.card ≤ msharp n p s0),
        lr X β ε (suppF β ∪ J) (suppF β) ≤
      Real.exp (rhoN M φ0 n) * ups s0 A g0 X β ε j1 := by
  have hups := fd_upsN_ge_one h.hA h.nc
  unfold ups
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun J hJ => ?_
  rw [Finset.mem_filter, Finset.mem_powerset] at hJ
  obtain ⟨hJsub, hj1, hjm⟩ := hJ
  have hdisj : Disjoint J (suppF β) := Finset.disjoint_of_subset_left hJsub Finset.sdiff_disjoint
  have hj1' : 1 ≤ J.card := by omega
  have hchi := hG.g3 J hdisj hj1' hjm
  rw [if_pos hchi]
  refine (superset_ratio h hy hG hdisj hj1' hjm).trans ?_
  have hχ0 : 0 ≤ chiJ X β ε J := fd_sq_nonneg _
  have hexp : Real.exp (upsN s0 A n / 2 * chiJ X β ε J + rhoN M φ0 n) ≤
      Real.exp (rhoN M φ0 n) * (Real.exp (J.card * epsN s0 A n) * Real.exp (chiJ X β ε J / 2)) := by
    rw [← Real.exp_add, ← Real.exp_add]
    apply Real.exp_le_exp.mpr
    have key : (upsN s0 A n - 1) / 2 * chiJ X β ε J ≤ (upsN s0 A n - 1) / 2 * tauJ A n J.card :=
      mul_le_mul_of_nonneg_left hchi (by linarith [hups.1])
    have e : (upsN s0 A n - 1) / 2 * tauJ A n J.card = J.card * epsN s0 A n := by
      unfold tauJ epsN; ring
    linarith only [key, e]
  have h1 : 0 ≤ 1 + 1 / g0 := add_nonneg zero_le_one (one_div_pos.mpr h.hg0).le
  have hw : 0 ≤ wPrior p (s0 + J.card) / wPrior p s0 * ((n : ℝ) + 1) ^ (-(J.card : ℝ) / 2) *
      (1 + 1 / g0) ^ ((J.card : ℝ) / 2) :=
    mul_nonneg (mul_nonneg (div_nonneg (fd_wP_nonneg _ _) (fd_wP_nonneg _ _))
      (Real.rpow_nonneg (by positivity) _)) (Real.rpow_nonneg h1 _)
  calc _ ≤ wPrior p (s0 + J.card) / wPrior p s0 * ((n : ℝ) + 1) ^ (-(J.card : ℝ) / 2) *
        (1 + 1 / g0) ^ ((J.card : ℝ) / 2) *
        (Real.exp (rhoN M φ0 n) * (Real.exp (J.card * epsN s0 A n) * Real.exp (chiJ X β ε J / 2))) :=
        mul_le_mul_of_nonneg_left hexp hw
    _ = _ := by ring

end TS
end SmcBvs
