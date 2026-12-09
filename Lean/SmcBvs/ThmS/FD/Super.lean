import SmcBvs.ThmS.FD.OnGood

/-!
# Theorem FD: Lemma `A2:supersums`, the pointwise part ((C.3) and the superset sums on `H`)

`A2_thm2.tex` Part C, proof of Lemma `A2:supersums`. For `J ⊆ [p] \ S₀` with `1 ≤ |J| = j ≤ q − s₀` and
`D = S₀ ∪ J` (`lr_superset_le`, display (C.3)), on `H`:
`ℓ(D)/ℓ(S₀) ≤ e^{h̄} (w(s₀+j)/w(s₀)) [c_D(n+1)]^{−j/2} e^{jε_n} e^{χ²_J/2}`.
Route: (C.1) (`lr_eq`); the determinant by `A0r:comp`(e) (`Frame.comp_e`, floor on the window); the fit by (C.2)
(`Frame.comp_c` for `S₀`, never empty as `s₀ ≥ 1`; `Frame.comp_b_sup` for `D`), `2b + Q^c_D ≥ N(1 − δ_n)`
(`onGood_a`), `log(1+x) ≤ x` (`fd_score_le`), `ν = (υ_n/2) N(1 − δ_n)`, `1 ≤ υ_n ≤ 2` (`fd_upsN_bounds`, from
`e^{2ε_n} ≤ 4`), `𝗁 ≤ h̄` (`onGood_b`) and `χ²_J ≤ τ_j` (`chiJ_le_tauJ`).

`ups s0 A g0 Cw X β q ε a` is the right side of (C.3) without `e^{h̄}`, with the indicator `1{χ²_J ≤ τ_j}`, summed
over `a < |J|`, `s₀ + |J| ≤ q` (`Ξ_{>a}` bounded pointwise on `H`, `superset_sum_le`); its expectation is in
`SuperExp.lean`.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix
open SmcBvs.LX (eC Qc)

namespace SmcBvs
namespace TS

variable {n p : ℕ}

open Classical in
/-- The weighted superset sum `Σ_{J ⊆ [p]∖S₀, a < |J|, s₀+|J| ≤ q} (w(s₀+|J|)/w(s₀)) [c_D(n+1)]^{−|J|/2}
e^{|J|ε_n} e^{χ²_J/2} 1{χ²_J ≤ τ_{|J|}}` (the right side of (C.3) summed, without `e^{h̄}`). -/
def ups (s0 : ℕ) (A g0 Cw : ℝ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (q : ℕ)
    (ε : Fin n → ℝ) (a : ℕ) : ℝ :=
  ∑ J ∈ (Finset.univ \ suppF β).powerset.filter (fun J => a < J.card ∧ s0 + J.card ≤ q),
    wPrior p (s0 + J.card) / wPrior p s0 *
      (cDF g0 * ((n : ℝ) + 1)) ^ (-(J.card : ℝ) / 2) *
      Real.exp (J.card * epsN s0 A Cw n) *
      (if chiJ X β ε J ≤ tauJ s0 A n J.card then Real.exp (chiJ X β ε J / 2) else 0)

/-! ## Shared helpers (also used by `Under`, `UnderMass`, `Assembly`, `Main`) -/

/-- `t_T ≤ (n/(n+1)) yᵀP_Ty`. -/
theorem fd_M_le (hn : 1 ≤ n) (X : Fin n → Fin p → ℝ) (T : Finset (Fin p)) (y : Fin n → ℝ) :
    y ⬝ᵥ Msmooth n (XT X T) *ᵥ y ≤ (n : ℝ) / (n + 1) * (y ⬝ᵥ PT X T *ᵥ y) := by
  have h := forms_of_loewner (Msmooth_le_scaled_proj hn (XT X T)) y
  rw [smul_mulVec, dotProduct_smul, smul_eq_mul] at h
  exact h

/-- `‖(P_T − P_S)y‖² = yᵀP_Ty − yᵀP_Sy` for `S ⊆ T`. -/
theorem fd_projdiff_sq (X : Fin n → Fin p → ℝ) {S T : Finset (Fin p)} (hST : S ⊆ T) (y : Fin n → ℝ) :
    sq ((PT X T - PT X S) *ᵥ y) = y ⬝ᵥ PT X T *ᵥ y - y ⬝ᵥ PT X S *ᵥ y := by
  have h : sq ((PT X T - PT X S) *ᵥ y) = y ⬝ᵥ (PT X T - PT X S) *ᵥ y :=
    sq_proj_eq (projDiff_isHermitian (Xmat (DX X)) S T) (projDiff_idem (Xmat (DX X)) hST) y
  rw [h, sub_mulVec, dotProduct_sub]

/-- `(P_T − P_S) y_c = (P_T − P_S) e_c` for `S₀ ⊆ S`, `S₀ ⊆ T` (both fix `μ`). -/
theorem fd_projdiff_yc (hn : 2 ≤ n) {X : Fin n → Fin p → ℝ} (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j))
    {β : Fin p → ℝ} {S T : Finset (Fin p)} (hS : suppF β ⊆ S) (hT : suppF β ⊆ T) (ε : Fin n → ℝ) :
    (PT X T - PT X S) *ᵥ yc X β ε = (PT X T - PT X S) *ᵥ eC ε := by
  have h0 : (PT X T - PT X S) *ᵥ muVec (DX X) β = 0 := by
    rw [sub_mulVec, fd_proj_mu hn hnc hT, fd_proj_mu hn hnc hS, sub_self]
  rw [fd_yc_add, mulVec_add, h0, zero_add]

/-- `ℓ(S)/ℓ(U) = (ℓ(S)/ℓ(T))(ℓ(T)/ℓ(U))`. -/
theorem fd_lr_mul (hn : 3 ≤ n) {X : Fin n → Fin p → ℝ} (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j))
    {β : Fin p → ℝ} {ε : Fin n → ℝ} (hy : ¬ IsConstVec (yraw (noiseData X β ε))) (S T U : Finset (Fin p)) :
    lr X β ε S U = lr X β ε S T * lr X β ε T U := by
  have hT := (ell_pos hn hnc β ε hy T).ne'
  have hU := (ell_pos hn hnc β ε hy U).ne'
  unfold lr
  field_simp

theorem fd_lr_nonneg (hn : 3 ≤ n) {X : Fin n → Fin p → ℝ} (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j))
    {β : Fin p → ℝ} {ε : Fin n → ℝ} (hy : ¬ IsConstVec (yraw (noiseData X β ε))) (S T : Finset (Fin p)) :
    0 ≤ lr X β ε S T :=
  div_nonneg (ell_pos hn hnc β ε hy S).le (ell_pos hn hnc β ε hy T).le

theorem fd_lr_self (hn : 3 ≤ n) {X : Fin n → Fin p → ℝ} (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j))
    {β : Fin p → ℝ} {ε : Fin n → ℝ} (hy : ¬ IsConstVec (yraw (noiseData X β ε))) (S : Finset (Fin p)) :
    lr X β ε S S = 1 :=
  div_self (ell_pos hn hnc β ε hy S).ne'

/-- `(x^{j/2})² = x^j`. -/
theorem fd_rpow_half_sq {x : ℝ} (hx : 0 ≤ x) (j : ℕ) : (x ^ ((j : ℝ) / 2)) ^ 2 = x ^ j := by
  rw [← Real.rpow_natCast (x ^ ((j : ℝ) / 2)) 2, ← Real.rpow_mul hx, ← Real.rpow_natCast x j]
  congr 1; push_cast; ring

/-- `(y²)^{j/2} = y^j` for `y ≥ 0`. -/
theorem fd_sq_rpow_half {y : ℝ} (hy : 0 ≤ y) (j : ℕ) : (y ^ 2) ^ ((j : ℝ) / 2) = y ^ j := by
  rw [← Real.rpow_natCast y 2, ← Real.rpow_mul hy, ← Real.rpow_natCast y j]
  congr 1; push_cast; ring

/-- `𝖡_A ≥ 3`. -/
theorem fd_BA_ge_three (s0 : ℕ) {A : ℝ} (hA : 1 ≤ A) : 3 ≤ BA s0 A := by
  unfold BA
  have : 0 ≤ (3 * A + 5) * ((s0 : ℝ) + 1) := mul_nonneg (by linarith) (by positivity)
  linarith

/-- Determinant factor of (C.3): `(D₀/D)^{1/2} ≤ R^{−j/2}` from `R^j ≤ D/D₀`, `R > 0`. -/
theorem fd_sqrt_le_rpow {R D0 DD : ℝ} (hR : 0 < R) (j : ℕ) (h : R ^ j ≤ DD / D0) :
    Real.sqrt (D0 / DD) ≤ R ^ (-(j : ℝ) / 2) := by
  have hE0 : 0 ≤ R ^ (-(j : ℝ) / 2) := Real.rpow_nonneg hR.le _
  have hE2 : (R ^ (-(j : ℝ) / 2)) ^ 2 = (R ^ j)⁻¹ := by
    rw [neg_div, Real.rpow_neg hR.le, inv_pow, fd_rpow_half_sq hR.le]
  have h1 : D0 / DD ≤ (R ^ j)⁻¹ := by
    rw [← one_div, ← one_div_div DD D0]
    exact one_div_le_one_div_of_le (pow_pos hR j) h
  calc Real.sqrt (D0 / DD) ≤ Real.sqrt ((R ^ (-(j : ℝ) / 2)) ^ 2) :=
        Real.sqrt_le_sqrt (by rw [hE2]; exact h1)
    _ = R ^ (-(j : ℝ) / 2) := Real.sqrt_sq hE0

/-- Score factor of (C.3) (pure arithmetic): `(u₀/u)^ν ≤ exp(υx/2)` when `u ≥ B > 0`, `u₀ > 0`,
`0 ≤ x`, `u₀ − u ≤ x` and `ν = (υ/2)B ≥ 0` (`log(1 + t) ≤ t`). -/
theorem fd_score_le {u u0 B ν υ x : ℝ} (hB : 0 < B) (hu : B ≤ u) (hu0 : 0 < u0) (hx : u0 - u ≤ x)
    (hx0 : 0 ≤ x) (hν : ν = υ / 2 * B) (hν0 : 0 ≤ ν) :
    (u0 / u) ^ ν ≤ Real.exp (υ / 2 * x) := by
  have hu' : 0 < u := lt_of_lt_of_le hB hu
  have hratio : u0 / u = (u0 - u) / u + 1 := by
    rw [sub_div, div_self hu'.ne']; ring
  have h1 : (u0 / u) ^ ν ≤ Real.exp ((u0 - u) / u) ^ ν := by
    refine Real.rpow_le_rpow (div_pos hu0 hu').le ?_ hν0
    rw [hratio]; exact Real.add_one_le_exp _
  refine h1.trans ?_
  rw [← Real.exp_mul]
  apply Real.exp_le_exp.mpr
  have h2 : (u0 - u) / u ≤ x / u := div_le_div_of_nonneg_right hx hu'.le
  have h3 : x / u ≤ x / B := div_le_div_of_nonneg_left hx0 hB hu
  have h4 : x / B * B = x := div_mul_cancel₀ x hB.ne'
  have h5 : (u0 - u) / u * ν ≤ x / B * ν := mul_le_mul_of_nonneg_right (h2.trans h3) hν0
  have h6 : x / B * ν = υ / 2 * x := by
    rw [hν]; linear_combination (υ / 2) * h4
  linarith

variable {s0 : ℕ} {A M g0 c Cw : ℝ} {q : ℕ} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ}
  {Jc : Finset (Fin p)}

/-- **`1 ≤ υ_n ≤ 2`** under the `n₀` conditions: `υ_n ≥ 1` as `N(1 − δ_n) ≤ N < n + 2a₀`; `υ_n ≤ 2` as
`e^{2ε_n} ≤ 4` gives `(υ_n − 1)𝖡_A log n ≤ 3` and `𝖡_A log n ≥ 3`. -/
theorem fd_upsN_bounds (hA : 1 ≤ A) (hCw : 1 ≤ Cw) (hnc : NCond s0 A M g0 c Cw n) :
    1 ≤ upsN A Cw n ∧ upsN A Cw n ≤ 2 := by
  have h5 : 5 ≤ n := hnc.n5
  have h5R : (5 : ℝ) ≤ n := by exact_mod_cast h5
  have hN : (0 : ℝ) < (n : ℝ) - 1 := by linarith
  have hL1 : 1 ≤ Real.log n := log_ge_one (by omega)
  have hδ := hnc.delta
  have hδ0 := deltaN_nonneg hA hCw (by omega : 2 ≤ n)
  have hNd : 0 < ((n : ℝ) - 1) * (1 - deltaN A Cw n) := mul_pos hN (by linarith)
  have hmul : upsN A Cw n * (((n : ℝ) - 1) * (1 - deltaN A Cw n)) = (n : ℝ) + 2 * a0 := by
    unfold upsN; exact div_mul_cancel₀ _ hNd.ne'
  have ha0 : a0 = 1 / 100 := by unfold a0; norm_num
  have hNdle : ((n : ℝ) - 1) * (1 - deltaN A Cw n) ≤ (n : ℝ) - 1 := by
    have := mul_nonneg hN.le hδ0
    linarith
  constructor
  · by_contra hc
    push_neg at hc
    have := mul_lt_mul_of_pos_right hc hNd
    rw [ha0] at hmul
    linarith
  · have hB := BA_pos s0 hA
    have hB3 := fd_BA_ge_three s0 hA
    have hBL : BA s0 A ≤ BA s0 A * Real.log n := le_mul_of_one_le_right hB.le hL1
    have h2e : 2 * epsN s0 A Cw n = (upsN A Cw n - 1) * (BA s0 A * Real.log n) := by
      unfold epsN; ring
    have hexp := Real.add_one_le_exp (2 * epsN s0 A Cw n)
    have he4 := hnc.eps
    by_contra hc
    push_neg at hc
    have := mul_lt_mul_of_pos_right (show (1 : ℝ) < upsN A Cw n - 1 by linarith)
      (by linarith : (0 : ℝ) < BA s0 A * Real.log n)
    linarith

/-- `ν = (υ_n/2) N(1 − δ_n)`. -/
theorem fd_nu_eq (hA : 1 ≤ A) (hCw : 1 ≤ Cw) (hnc : NCond s0 A M g0 c Cw n) :
    nuPost n = upsN A Cw n / 2 * (((n : ℝ) - 1) * (1 - deltaN A Cw n)) := by
  have h5R : (5 : ℝ) ≤ n := by exact_mod_cast hnc.n5
  have hN : (0 : ℝ) < (n : ℝ) - 1 := by linarith
  have hδ := hnc.delta
  have hNd : 0 < ((n : ℝ) - 1) * (1 - deltaN A Cw n) := mul_pos hN (by linarith)
  have hmul : upsN A Cw n * (((n : ℝ) - 1) * (1 - deltaN A Cw n)) = (n : ℝ) + 2 * a0 := by
    unfold upsN; exact div_mul_cancel₀ _ hNd.ne'
  unfold nuPost
  linear_combination (-1 / 2 : ℝ) * hmul

/-! ## (C.3): one superset on the window -/

/-- **(C.3)**: on `H`, for `J ⊆ [p] \ S₀` with `|J| ≥ 1` and `s₀ + |J| ≤ q`,
`ℓ(S₀∪J)/ℓ(S₀) ≤ e^{h̄} (w(s₀+|J|)/w(s₀)) [c_D(n+1)]^{−|J|/2} e^{|J|ε_n} e^{χ²_J/2}`
(and `χ²_J ≤ τ_{|J|}` there, `chiJ_le_tauJ`). -/
theorem lr_superset_le (h : FDHyp s0 A M g0 c Cw n p q X β Jc) {ε : Fin n → ℝ} (hG : Good A n X q ε)
    {J : Finset (Fin p)} (hJ : J ⊆ Finset.univ \ suppF β) (hj1 : 1 ≤ J.card) (hjq : s0 + J.card ≤ q) :
    lr X β ε (suppF β ∪ J) (suppF β) ≤
      Real.exp (hBar M g0) * (wPrior p (s0 + J.card) / wPrior p s0 *
        (cDF g0 * ((n : ℝ) + 1)) ^ (-(J.card : ℝ) / 2) *
        Real.exp (J.card * epsN s0 A Cw n) * Real.exp (chiJ X β ε J / 2)) := by
  have h5 : 5 ≤ n := h.nc.n5
  have h5R : (5 : ℝ) ≤ n := by exact_mod_cast h5
  have hn2 : 2 ≤ n := by omega
  have hN : (0 : ℝ) < (n : ℝ) - 1 := by linarith
  have hnc := h.cl.nonconst
  obtain ⟨hy, -, hRle, -⟩ := onGood_b h hG
  -- the sets
  have hdisj : Disjoint (suppF β) J :=
    (Finset.disjoint_of_subset_left hJ Finset.sdiff_disjoint).symm
  have hcardD : (suppF β ∪ J).card = s0 + J.card := by
    rw [Finset.card_union_of_disjoint hdisj, h.cl.card_S0]
  have hDq : (suppF β ∪ J).card ≤ q := by rw [hcardD]; exact hjq
  have hS0ne : (suppF β).Nonempty := Finset.card_pos.mp (by rw [h.cl.card_S0]; exact h.hs0)
  have hsub : suppF β ⊆ suppF β ∪ J := Finset.subset_union_left
  have hDne : (suppF β ∪ J).Nonempty := hS0ne.mono hsub
  have hS0q : (suppF β).card ≤ q := by rw [h.cl.card_S0]; exact h.cl.window_lo
  -- determinant factor (`A0r:comp`(e), floor on the window)
  have hR : 0 < cDF g0 * ((n : ℝ) + 1) := mul_pos (cDF_pos h.hg0) (by linarith)
  have hdet : (cDF g0 * ((n : ℝ) + 1)) ^ J.card ≤
      Dfac n (XT X (suppF β ∪ J)) / Dfac n (XT X (suppF β)) :=
    Frame.comp_e X hdisj hDne h.hg0 (h.cl.floor (suppF β ∪ J) hDne hDq)
  have hsqrt := fd_sqrt_le_rpow hR J.card hdet
  -- fit (C.2): `Q^c_{S₀} ≤ ‖(I − P_{S₀})e_c‖² + 𝗁`, `Q^c_D ≥ ‖e_c‖² − ‖P_D e_c‖²`
  have hQ0 : Qc (noiseData X β ε) (suppF β) ≤
      sq ((1 - PT X (suppF β)) *ᵥ eC ε) + Frame.hRem g0 n (yc X β ε) :=
    Frame.comp_c hn2 hnc (Finset.Subset.refl _) hS0ne h.hg0 (h.cl.floor (suppF β) hS0ne hS0q) ε
  have hQD : sq (eC ε) - sq (PT X (suppF β ∪ J) *ᵥ eC ε) ≤ Qc (noiseData X β ε) (suppF β ∪ J) :=
    (Frame.comp_b_sup hn2 hnc hsub ε).2
  have hr0 := fd_resid_sq X (suppF β) (eC ε)
  have hrD := fd_resid_sq X (suppF β ∪ J) (eC ε)
  have hchi : chiJ X β ε J = sq (PT X (suppF β ∪ J) *ᵥ eC ε) - sq (PT X (suppF β) *ᵥ eC ε) := by
    have h1 := chiJ_eq X β ε J
    have h2 := sqPT_eq X (suppF β ∪ J) ε
    have h3 := sqPT_eq X (suppF β) ε
    rw [Matrix.sub_mulVec, dotProduct_sub] at h1
    linarith
  have hχ0 : 0 ≤ chiJ X β ε J := fd_sq_nonneg _
  have hh0 := Frame.hRem_nonneg h.hg0 (yc X β ε)
  have hb0 := fd_bsc_nonneg X β ε
  have hbpos := fd_bsc_pos hn2 hy
  have hQ0nn := fd_Qc_nonneg (by omega) X β ε (suppF β)
  have hδ : deltaN A Cw n ≤ 1 / 2 := h.nc.delta
  have hNd : 0 < ((n : ℝ) - 1) * (1 - deltaN A Cw n) := mul_pos hN (by linarith)
  have hlowD := (onGood_a h hG).2 (suppF β ∪ J) hsub hDq
  have hu : ((n : ℝ) - 1) * (1 - deltaN A Cw n) ≤
      2 * bsc X β ε + Qc (noiseData X β ε) (suppF β ∪ J) := by linarith
  have hu0 : 0 < 2 * bsc X β ε + Qc (noiseData X β ε) (suppF β) := by linarith
  have hx : (2 * bsc X β ε + Qc (noiseData X β ε) (suppF β)) -
      (2 * bsc X β ε + Qc (noiseData X β ε) (suppF β ∪ J)) ≤
      chiJ X β ε J + Frame.hRem g0 n (yc X β ε) := by linarith
  have hscore := fd_score_le hNd hu hu0 hx (by linarith) (fd_nu_eq h.hA h.hCw h.nc)
    (nuPost_pos n).le
  -- `υ_n (χ²_J + 𝗁)/2 ≤ h̄ + jε_n + χ²_J/2`
  obtain ⟨hU1, hU2⟩ := fd_upsN_bounds h.hA h.hCw h.nc
  have hchiτ := chiJ_le_tauJ h hG hJ hj1 hjq
  have hk1 : upsN A Cw n / 2 * Frame.hRem g0 n (yc X β ε) ≤ 1 * Frame.hRem g0 n (yc X β ε) :=
    mul_le_mul_of_nonneg_right (by linarith) hh0
  have hk2 : (upsN A Cw n - 1) / 2 * chiJ X β ε J ≤ (upsN A Cw n - 1) / 2 * tauJ s0 A n J.card :=
    mul_le_mul_of_nonneg_left hchiτ (by linarith)
  have hk3 : (upsN A Cw n - 1) / 2 * tauJ s0 A n J.card = J.card * epsN s0 A Cw n := by
    unfold tauJ epsN; ring
  have hexp : Real.exp (upsN A Cw n / 2 * (chiJ X β ε J + Frame.hRem g0 n (yc X β ε))) ≤
      Real.exp (hBar M g0 + J.card * epsN s0 A Cw n + chiJ X β ε J / 2) := by
    apply Real.exp_le_exp.mpr
    linarith
  -- assemble with (C.1)
  have hlr := lr_eq (by omega) hnc β ε hy (suppF β ∪ J) (suppF β)
  rw [hcardD, h.cl.card_S0] at hlr
  rw [hlr]
  have hW0 : 0 ≤ wPrior p (s0 + J.card) / wPrior p s0 :=
    div_nonneg (fd_wP_nonneg _ _) (fd_wP_nonneg _ _)
  have hRj0 : 0 ≤ (cDF g0 * ((n : ℝ) + 1)) ^ (-(J.card : ℝ) / 2) := Real.rpow_nonneg hR.le _
  have hF0 : 0 ≤ ((2 * bsc X β ε + Qc (noiseData X β ε) (suppF β)) /
      (2 * bsc X β ε + Qc (noiseData X β ε) (suppF β ∪ J))) ^ nuPost n :=
    Real.rpow_nonneg (div_nonneg hu0.le (lt_of_lt_of_le hNd hu).le) _
  calc _ ≤ wPrior p (s0 + J.card) / wPrior p s0 * (cDF g0 * ((n : ℝ) + 1)) ^ (-(J.card : ℝ) / 2) *
        Real.exp (hBar M g0 + J.card * epsN s0 A Cw n + chiJ X β ε J / 2) :=
        mul_le_mul (mul_le_mul_of_nonneg_left hsqrt hW0) (hscore.trans hexp) hF0 (mul_nonneg hW0 hRj0)
    _ = _ := by rw [Real.exp_add, Real.exp_add]; ring

/-! ## The superset sums on `H` -/

/-- **Superset sums, pointwise on `H`** (`Ξ_{>a}` of `A2:supersums`, restricted to the window `s₀ + |J| ≤ q`):
`Σ_{J ⊆ [p]∖S₀, a < |J|, s₀+|J| ≤ q} ℓ(S₀∪J)/ℓ(S₀) ≤ e^{h̄} ups(a)`. -/
theorem superset_sum_le (h : FDHyp s0 A M g0 c Cw n p q X β Jc) {ε : Fin n → ℝ} (hG : Good A n X q ε)
    (a : ℕ) :
    ∑ J ∈ (Finset.univ \ suppF β).powerset.filter (fun J => a < J.card ∧ s0 + J.card ≤ q),
        lr X β ε (suppF β ∪ J) (suppF β) ≤
      Real.exp (hBar M g0) * ups s0 A g0 Cw X β q ε a := by
  unfold ups
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun J hJ => ?_
  rw [Finset.mem_filter, Finset.mem_powerset] at hJ
  obtain ⟨hJsub, haj, hjq⟩ := hJ
  have hj1 : 1 ≤ J.card := by omega
  rw [if_pos (chiJ_le_tauJ h hG hJsub hj1 hjq)]
  exact lr_superset_le h hG hJsub hj1 hjq

/-! ## Nonnegativity and measurability of `ups` -/

theorem ups_nonneg (hg0 : 0 < g0) (a : ℕ) (ε : Fin n → ℝ) : 0 ≤ ups s0 A g0 Cw X β q ε a := by
  unfold ups
  have hR : 0 ≤ cDF g0 * ((n : ℝ) + 1) := (mul_pos (cDF_pos hg0) (by positivity)).le
  refine Finset.sum_nonneg fun J _ => ?_
  have hi : 0 ≤ (if chiJ X β ε J ≤ tauJ s0 A n J.card then Real.exp (chiJ X β ε J / 2) else 0) := by
    split_ifs
    · exact (Real.exp_pos _).le
    · exact le_rfl
  exact mul_nonneg (mul_nonneg (mul_nonneg (div_nonneg (fd_wP_nonneg _ _) (fd_wP_nonneg _ _))
    (Real.rpow_nonneg hR _)) (Real.exp_pos _).le) hi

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

/-- `ε ↦ ups(ε, a)` is measurable. -/
theorem ups_measurable (a : ℕ) : Measurable fun ε : Fin n → ℝ => ups s0 A g0 Cw X β q ε a := by
  unfold ups
  refine Finset.measurable_sum _ fun J _ => ?_
  exact (fd_trunc_measurable X β J _).const_mul _

end TS
end SmcBvs
