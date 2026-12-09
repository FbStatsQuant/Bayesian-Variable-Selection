import SmcBvs.Dist.LemmaX.Far
import SmcBvs.Dist.LemmaX.CondLaw

/-!
# Lemma X §6 (X2): good models

Source: `X.md` §6 (l.165–181). `Good = {S ∈ Ω : |S| ≤ d_t, L_S ≤ Λ t}`; on `𝓔_t`, `n ≥ n₀`, simultaneously for all
good `S`:
* centre: `‖s_y A θ̂_S − μ‖² ≤ 2(C_P + Λ) t` (`M_S y_c − μ_c = M_S e − (I − M_S)μ_c`);
* scale: `|(2b + Q^c_S)/n − 1| ≤ C_β √(t/n)` (`|Q_S − ‖e‖²| ≤ C_Q t`, (N1), `2b ≤ b̄`);
* `v`: by `igMeasure_tail`, conditionally `≥ 1 − 2e^{−t}`: `|2β_S/v − n| ≤ 6√(nt)`, whence
  `|s_y² v − 1| ≤ C_v √(t/n)` and `s_y² v ≤ 2` (condition (f));
* `θ`: by `cond_theta`, conditionally `≥ 1 − e^{−t}`: `‖A(θ − θ̂_S)‖² ≤ v(2|S| log 2 + 4t) ≤ v(2C_d + 4)t`.
Together (conditional prob `≥ 1 − 3e^{−t}`): `‖μ̂ − μ‖² ≤ 2·2(2C_d+4)t + 2·2(C_P+Λ)t ≤ C t`,
`|s_y² v − 1| ≤ C_v√(t/n) ≤ C√(t/n)`; for `|S| ≤ d_t` the third disjunct of `badX` is empty.
-/

set_option linter.unusedSectionVars false

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory Matrix

namespace SmcBvs.LX

variable {n p : ℕ}

section GoodAux
variable {κ : Type*} [Fintype κ] [DecidableEq κ]

/-- `M Y = A m(Y)`. -/
theorem Msmooth_mulVec_eq (A : Matrix (Fin n) κ ℝ) (Y : Fin n → ℝ) :
    Msmooth n A *ᵥ Y = A *ᵥ slabMean n A Y := by
  have h := oneSub_apply A Y
  rw [Matrix.sub_mulVec, Matrix.one_mulVec] at h
  exact sub_right_inj.1 h

/-- `‖M Y‖² ≤ Yᵀ M Y`. -/
theorem Msmooth_sq_le (hn : 1 ≤ n) (A : Matrix (Fin n) κ ℝ) (Y : Fin n → ℝ) :
    (Msmooth n A *ᵥ Y) ⬝ᵥ (Msmooth n A *ᵥ Y) ≤ Y ⬝ᵥ Msmooth n A *ᵥ Y := by
  have h := oneSub_sq_le hn A Y
  rw [Qscore_eq_dot, Matrix.sub_mulVec, Matrix.one_mulVec] at h
  simp only [sub_dotProduct, dotProduct_sub] at h
  rw [dotProduct_comm (Msmooth n A *ᵥ Y) Y] at h
  linarith

/-- `Yᵀ M Y ≤ Yᵀ P Y`. -/
theorem Msmooth_dot_le_proj (hn : 1 ≤ n) (A : Matrix (Fin n) κ ℝ) (Y : Fin n → ℝ) :
    Y ⬝ᵥ Msmooth n A *ᵥ Y ≤ Y ⬝ᵥ colProj A *ᵥ Y := by
  have := (Msmooth_le_proj hn A).dotProduct_mulVec_nonneg Y
  simp only [star_trivial, Matrix.sub_mulVec, dotProduct_sub] at this
  linarith

theorem dot_sub_le (a b : Fin n → ℝ) :
    (a - b) ⬝ᵥ (a - b) ≤ 2 * (a ⬝ᵥ a) + 2 * (b ⬝ᵥ b) := by
  unfold dotProduct
  rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_le_sum fun i _ => ?_
  simp only [Pi.sub_apply]
  nlinarith [sq_nonneg (a i + b i)]

end GoodAux


section Good
variable {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ} {ε : Fin n → ℝ}

theorem sy_nonneg' (D : Data n p) : 0 ≤ sy D := by unfold sy ssd; exact Real.sqrt_nonneg _

theorem sy_pos_of (h : Setting P n p X β t) (hC : NoiseCons P n p X β t ε) :
    0 < sy (noiseData X β ε) := by
  have h1 := hC.E2.1
  have h0 := sy_nonneg' (noiseData X β ε)
  rcases h0.lt_or_eq with h2 | h2
  · exact h2
  · rw [← h2] at h1; norm_num at h1

theorem slabMean_smul {κ : Type*} [Fintype κ] [DecidableEq κ] (A : Matrix (Fin n) κ ℝ) (c : ℝ)
    (Y : Fin n → ℝ) : slabMean n A (c • Y) = c • slabMean n A Y := by
  unfold slabMean
  rw [Matrix.mulVec_smul, Matrix.mulVec_smul, smul_comm]

theorem ystd_eq (D : Data n p) (hs : 0 < sy D) : ycen D = sy D • ystd D := by
  funext i
  simp only [ycen, ystd, Pi.smul_apply, smul_eq_mul, ybar]
  field_simp

theorem fit_eq {κ : Type*} [Fintype κ] [DecidableEq κ] (D : Data n p) (hs : 0 < sy D)
    (A : Matrix (Fin n) κ ℝ) :
    (fun i => sy D * (A *ᵥ slabMean n A (ystd D)) i) = Msmooth n A *ᵥ ycen D := by
  rw [ystd_eq D hs, Matrix.mulVec_smul, Msmooth_mulVec_eq]
  funext i
  simp

/-- **§6 centre** (deterministic, on `𝓔_t`; X.md l.169). -/
theorem good_center {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
    (h : Setting P n p X β t) {ε : Fin n → ℝ} (hE : NoiseEv P n p X β t ε)
    (hC : NoiseCons P n p X β t ε) {S : Finset (Fin p)}
    (hS : S ∈ Omega (noiseData X β ε)) (hd : S.card ≤ dt n (supSize β) t)
    (hL : Lpop X β S ≤ P.Lam * t) :
    ∑ i, (sy (noiseData X β ε) *
        (Aof (noiseData X β ε) S *ᵥ slabMean n (Aof (noiseData X β ε) S) (ystd (noiseData X β ε))) i
        - muVec (noiseData X β ε) β i) ^ 2 ≤ 2 * (P.CP + P.Lam) * t := by
  have hn1 : 1 ≤ n := by have := h.nine_le; omega
  have hsy := sy_pos_of h hC
  have hAD : Aof (noiseData X β ε) S = Aof (DX X) S := rfl
  have hmuD : muVec (noiseData X β ε) β = muVec (DX X) β := rfl
  rw [hAD, hmuD]
  set A := Aof (DX X) S with hA
  set μ := muVec (DX X) β with hμ
  have hfit := fit_eq (noiseData X β ε) hsy A
  have hy : ycen (noiseData X β ε) = μ + eC ε := by
    rw [ycen_noise X β ε]; rfl
  have hvec : (fun i => sy (noiseData X β ε) * (A *ᵥ slabMean n A (ystd (noiseData X β ε))) i - μ i)
      = Msmooth n A *ᵥ eC ε - (1 - Msmooth n A) *ᵥ μ := by
    have h1 : (fun i => sy (noiseData X β ε) * (A *ᵥ slabMean n A (ystd (noiseData X β ε))) i)
        = Msmooth n A *ᵥ μ + Msmooth n A *ᵥ eC ε := by
      rw [hfit, hy, Matrix.mulVec_add]
    funext i
    have := congrFun h1 i
    simp only [Pi.sub_apply, Matrix.sub_mulVec, Matrix.one_mulVec, Pi.add_apply] at this ⊢
    rw [this]; ring
  have hsum : ∀ v : Fin n → ℝ, ∑ i, v i ^ 2 = v ⬝ᵥ v := fun v => by simp [dotProduct, sq]
  have hv2 : ∑ i, (sy (noiseData X β ε) * (A *ᵥ slabMean n A (ystd (noiseData X β ε))) i - μ i) ^ 2
      = (Msmooth n A *ᵥ eC ε - (1 - Msmooth n A) *ᵥ μ) ⬝ᵥ (Msmooth n A *ᵥ eC ε - (1 - Msmooth n A) *ᵥ μ) := by
    rw [← hvec, ← hsum]
  rw [hv2]
  refine le_trans (dot_sub_le _ _) ?_
  have h1 := Msmooth_sq_le hn1 A (eC ε)
  have h2 := Msmooth_dot_le_proj hn1 A (eC ε)
  have h3 := oneSub_sq_le hn1 A μ
  have hE4 := (hC.E4 S hS hd).1
  have h4 : projSq A (eC ε) = projSq A ε := projSq_eC A (Aof_col_sum hn1 X S) ε
  rw [projSq_eq] at h4
  have hL' : Qscore n A μ ≤ P.Lam * t := hL
  nlinarith


/-- `v ⬝ M w = w ⬝ M v` (symmetry of `M`). -/
theorem dot_M_comm (hn : 1 ≤ n) {κ : Type*} [Fintype κ] [DecidableEq κ] (A : Matrix (Fin n) κ ℝ)
    (v w : Fin n → ℝ) : v ⬝ᵥ Msmooth n A *ᵥ w = w ⬝ᵥ Msmooth n A *ᵥ v := by
  have hs := Msmooth_symm hn A
  calc v ⬝ᵥ Msmooth n A *ᵥ w = (v ᵥ* Msmooth n A) ⬝ᵥ w := Matrix.dotProduct_mulVec _ _ _
    _ = (v ᵥ* (Msmooth n A)ᵀ) ⬝ᵥ w := by rw [hs]
    _ = (Msmooth n A *ᵥ v) ⬝ᵥ w := by rw [Matrix.vecMul_transpose]
    _ = w ⬝ᵥ Msmooth n A *ᵥ v := dotProduct_comm _ _

/-- `Q(μ + e) = Q(μ) + 2 eᵀ(I − M)μ + Q(e)`. -/
theorem Qscore_add (hn : 1 ≤ n) {κ : Type*} [Fintype κ] [DecidableEq κ] (A : Matrix (Fin n) κ ℝ)
    (μ e : Fin n → ℝ) :
    Qscore n A (μ + e) = Qscore n A μ + 2 * (e ⬝ᵥ (1 - Msmooth n A) *ᵥ μ) + Qscore n A e := by
  simp only [Qscore_eq_dot, Matrix.sub_mulVec, Matrix.one_mulVec, Matrix.mulVec_add, dotProduct_sub,
    dotProduct_add, add_dotProduct]
  rw [dotProduct_comm μ e, dot_M_comm hn A μ e]
  ring

theorem sum_mulVec_centred {κ : Type*} [Fintype κ] (A : Matrix (Fin n) κ ℝ)
    (hA : ∀ j, ∑ i, A i j = 0) (m : κ → ℝ) : ∑ i, (A *ᵥ m) i = 0 := by
  simp only [Matrix.mulVec, dotProduct]
  rw [Finset.sum_comm]
  refine Finset.sum_eq_zero fun j _ => ?_
  rw [← Finset.sum_mul, hA j, zero_mul]

theorem eC_dot_centred (ε w : Fin n → ℝ) (hw : ∑ i, w i = 0) : eC ε ⬝ᵥ w = ε ⬝ᵥ w := by
  have h : eC ε = ε - ((∑ k, ε k) / n) • (fun _ => (1 : ℝ)) := by funext i; simp [eC]
  rw [h, sub_dotProduct, smul_dotProduct]
  have : (fun _ : Fin n => (1 : ℝ)) ⬝ᵥ w = 0 := by simpa [dotProduct] using hw
  rw [this]; simp

theorem Par.CP_pos' (P : Par) : 0 < P.CP := by
  unfold Par.CP Cd; have := P.CAp_pos; positivity

theorem Par.Cx_pos' (P : Par) : 0 < P.Cx := by
  unfold Par.Cx Cd; have := P.hA; nlinarith

theorem Par.CQ_nonneg (P : Par) : 0 ≤ P.CQ := by
  unfold Par.CQ
  have := P.CP_pos'; have := P.Lam_pos
  positivity

/-- `Lpop ≥ 0`. -/
theorem Lpop_nonneg (hn : 1 ≤ n) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (S : Finset (Fin p)) :
    0 ≤ Lpop X β S :=
  le_trans (dot_self_nonneg'' _) (oneSub_sq_le hn _ _)

/-- `|Q^c_S − ‖e‖²| ≤ C_Q t` for good `S` (X.md l.170). -/
theorem good_Qc_sub (h : Setting P n p X β t) (hE : NoiseEv P n p X β t ε)
    (hC : NoiseCons P n p X β t ε) {S : Finset (Fin p)}
    (hS : S ∈ Omega (noiseData X β ε)) (hd : S.card ≤ dt n (supSize β) t)
    (hL : Lpop X β S ≤ P.Lam * t) :
    |Qc (noiseData X β ε) S - eC ε ⬝ᵥ eC ε| ≤ P.CQ * t := by
  have hn1 : 1 ≤ n := by have := h.nine_le; omega
  have ht := h.t_ge
  set A := Aof (DX X) S with hA
  set μ := muVec (DX X) β with hμ
  have hy : ycen (noiseData X β ε) = μ + eC ε := by
    rw [ycen_noise X β ε]; rfl
  have hQc : Qc (noiseData X β ε) S = Qscore n A μ + 2 * (eC ε ⬝ᵥ (1 - Msmooth n A) *ᵥ μ)
      + Qscore n A (eC ε) := by
    rw [Qc_eq_Qscore hn1, Aof_noiseData, hy, Qscore_add hn1]
  -- centred `(I − M) μ`
  have hcen : ∑ i, ((1 - Msmooth n A) *ᵥ μ) i = 0 := by
    rw [oneSub_apply]
    simp only [Pi.sub_apply, Finset.sum_sub_distrib]
    rw [muVec_sum hn1 X β, sum_mulVec_centred A (Aof_col_sum hn1 X S) _, sub_zero]
  rw [eC_dot_centred ε _ hcen] at hQc
  have hN3 := hE.N3 S (le_mn h (h.omega_card ε hS) hd)
  have hE4 := hC.E4 S hS hd
  have hLn := Lpop_nonneg hn1 X β S
  have hxk0 : 0 ≤ xk p t S.card := by
    unfold xk
    have : 0 ≤ Real.log p := Real.log_natCast_nonneg p
    positivity
  set c := Real.sqrt (2 * P.Cx * P.Lam) with hc
  have hc2 : c ^ 2 = 2 * P.Cx * P.Lam := Real.sq_sqrt (by have := P.Cx_pos'; have := P.Lam_pos; positivity)
  have hc0 : 0 ≤ c := Real.sqrt_nonneg _
  have hq : |ε ⬝ᵥ ((1 - Msmooth n A) *ᵥ μ)| ≤ c * t := by
    refine hN3.trans ?_
    rw [Real.sqrt_le_iff]
    refine ⟨mul_nonneg hc0 (by linarith), ?_⟩
    have h1 : 2 * xk p t S.card * Lpop X β S ≤ 2 * (P.Cx * t) * (P.Lam * t) :=
      mul_le_mul (mul_le_mul_of_nonneg_left hE4.2 (by norm_num)) hL hLn (mul_nonneg (by norm_num) (mul_nonneg P.Cx_pos'.le (by linarith)))
    have h2 : (c * t) ^ 2 = 2 * (P.Cx * t) * (P.Lam * t) := by
      rw [mul_pow, hc2]; ring
    linarith
  have heMe0 : 0 ≤ eC ε ⬝ᵥ Msmooth n A *ᵥ eC ε := by
    have := (Msmooth_posSemidef hn1 A).dotProduct_mulVec_nonneg (eC ε)
    simpa using this
  have heMe := Msmooth_dot_le_proj hn1 A (eC ε)
  have h4 : projSq A (eC ε) = projSq A ε := projSq_eC A (Aof_col_sum hn1 X S) ε
  rw [projSq_eq] at h4
  have hQe : Qscore n A (eC ε) = eC ε ⬝ᵥ eC ε - eC ε ⬝ᵥ Msmooth n A *ᵥ eC ε := by
    rw [Qscore_eq_dot, Matrix.sub_mulVec, Matrix.one_mulVec, dotProduct_sub]
  have hLd : Qscore n A μ = Lpop X β S := rfl
  have hq' := abs_le.1 hq
  have hCQ : P.CQ = P.CP + 2 * c + P.Lam := rfl
  rw [abs_le]
  have := hE4.1
  constructor <;> nlinarith

/-- **§6 scale** (deterministic, on `𝓔_t`; X.md l.170–171): `|2β_S/n − 1| ≤ C_β √(t/n)` with
`2β_S = 2b + Q^c_S` in response units (`b = b₀ s_y²`). -/
theorem good_scale {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
    (h : Setting P n p X β t) {ε : Fin n → ℝ} (hE : NoiseEv P n p X β t ε)
    (hC : NoiseCons P n p X β t ε) {S : Finset (Fin p)}
    (hS : S ∈ Omega (noiseData X β ε)) (hd : S.card ≤ dt n (supSize β) t)
    (hL : Lpop X β S ≤ P.Lam * t) :
    |(2 * (b0 * sy (noiseData X β ε) ^ 2) + Qc (noiseData X β ε) S) / n - 1|
      ≤ P.Cbeta * Real.sqrt (t / n) := by
  have hn9 : (9 : ℝ) ≤ n := by exact_mod_cast h.nine_le
  have ht := h.t_ge
  have hN : (0 : ℝ) < n := by linarith
  have hQ := good_Qc_sub h hE hC hS hd hL
  have hN1 := hE.N1
  have hE2 := hC.E2
  have hM := P.hM
  have hb0 : (b0 : ℝ) = 0.01 := rfl
  have hbb : 2 * (b0 * sy (noiseData X β ε) ^ 2) ≤ P.bbar := by
    unfold Par.bbar; rw [hb0]; nlinarith [hE2.2]
  have hbb0 : 0 ≤ 2 * (b0 * sy (noiseData X β ε) ^ 2) := by rw [hb0]; positivity
  have hbar0 : 0 ≤ P.bbar := by unfold Par.bbar; positivity
  -- `r = √(n t)`
  set r := Real.sqrt ((n : ℝ) * t) with hr
  have hnt : 1 ≤ (n : ℝ) * t := by nlinarith
  have hr1 : 1 ≤ r := by rw [hr]; exact Real.one_le_sqrt.2 hnt
  have hr0 : 0 ≤ r := by linarith
  have htr : t ≤ r := by
    rw [hr]
    apply Real.le_sqrt_of_sq_le
    have h1 : t ^ 2 ≤ n := by
      have := h.t_hi
      have h2 := Real.sq_sqrt (show (0 : ℝ) ≤ n from hN.le)
      nlinarith [Real.sqrt_nonneg (n : ℝ)]
    nlinarith
  have hNr : Real.sqrt (((n : ℝ) - 1) * t) ≤ r := by
    rw [hr]; exact Real.sqrt_le_sqrt (by nlinarith)
  have hCQ0 := P.CQ_nonneg
  have hQa := abs_le.1 hQ
  have hN1a := abs_le.1 hN1
  have hsq : Real.sqrt (t / n) = r / n := by
    have : t / n = ((n : ℝ) * t) / (n : ℝ) ^ 2 := by field_simp
    rw [this, Real.sqrt_div (by positivity), Real.sqrt_sq hN.le]
  rw [hsq]
  have hCb : P.Cbeta = P.bbar + 5 + P.CQ := rfl
  have hkey : |2 * (b0 * sy (noiseData X β ε) ^ 2) + Qc (noiseData X β ε) S - n| ≤ P.Cbeta * r := by
    rw [abs_le]
    rw [hCb]
    constructor <;> nlinarith [mul_le_mul_of_nonneg_left htr hCQ0, mul_nonneg hbar0 (sub_nonneg.2 hr1)]
  have : (2 * (b0 * sy (noiseData X β ε) ^ 2) + Qc (noiseData X β ε) S) / n - 1
      = (2 * (b0 * sy (noiseData X β ε) ^ 2) + Qc (noiseData X β ε) S - n) / n := by
    field_simp
  rw [this, abs_div, abs_of_pos hN, ← mul_div_assoc, div_le_div_iff_of_pos_right hN]
  exact hkey

/-- (f): `C_v √(t/n) ≤ 1` on the range. -/
theorem Cv_sigma_le (h : Setting P n p X β t) : P.Cv * Real.sqrt (t / n) ≤ 1 := by
  have hf := (P.n0_spec h.n0_le).2.2.2.1
  have hn9 : (9 : ℝ) ≤ n := by exact_mod_cast h.nine_le
  have hN : (0 : ℝ) < n := by linarith
  have ht0 : 0 ≤ t := by have := h.t_ge; linarith
  set w : ℝ := (n : ℝ) ^ (-(1 : ℝ) / 4) with hw
  have hw0 : 0 < w := Real.rpow_pos_of_pos hN _
  have hw2 : w ^ 2 = 1 / Real.sqrt n := by
    rw [hw, ← Real.rpow_natCast, ← Real.rpow_mul hN.le, Real.sqrt_eq_rpow, one_div, ← Real.rpow_neg hN.le]
    norm_num
  have hσ : Real.sqrt (t / n) ≤ w := by
    rw [Real.sqrt_le_iff]
    refine ⟨hw0.le, ?_⟩
    rw [hw2]
    have hs := Real.sq_sqrt hN.le
    have hs0 : 0 < Real.sqrt n := Real.sqrt_pos.2 hN
    rw [div_le_div_iff₀ hN hs0]
    have := h.t_hi
    nlinarith
  have hCv : 0 ≤ P.Cv := by
    unfold Par.Cv Par.Cbeta
    have := P.CQ_nonneg
    have : 0 ≤ P.bbar := by unfold Par.bbar; have := P.hM; positivity
    linarith
  calc P.Cv * Real.sqrt (t / n) ≤ P.Cv * w := mul_le_mul_of_nonneg_left hσ hCv
    _ ≤ 1 := hf

theorem Cv_ge (P : Par) : 12 ≤ P.Cv := by
  unfold Par.Cv Par.Cbeta
  have := P.CQ_nonneg
  have : 0 ≤ P.bbar := by unfold Par.bbar; have := P.hM; positivity
  linarith

/-- On the conditional-`v` good set: `|s_y² v − 1| ≤ C_v √(t/n)` and `s_y² v ≤ 2`. -/
theorem good_v (h : Setting P n p X β t) (hE : NoiseEv P n p X β t ε)
    (hC : NoiseCons P n p X β t ε) {S : Finset (Fin p)}
    (hS : S ∈ Omega (noiseData X β ε)) (hd : S.card ≤ dt n (supSize β) t)
    (hL : Lpop X β S ≤ P.Lam * t) {v : ℝ} (hv : 0 < v)
    (hvg : ¬ (nuPost n + Real.sqrt (2 * nuPost n * t) + t ≤ bPost (noiseData X β ε) S / v ∨
        bPost (noiseData X β ε) S / v ≤ nuPost n - Real.sqrt (2 * nuPost n * t))) :
    |sy (noiseData X β ε) ^ 2 * v - 1| ≤ P.Cv * Real.sqrt (t / n) ∧
      sy (noiseData X β ε) ^ 2 * v ≤ 2 := by
  have hn9 : (9 : ℝ) ≤ n := by exact_mod_cast h.nine_le
  have ht := h.t_ge
  have hN : (0 : ℝ) < n := by linarith
  have hn1 : 1 ≤ n := by have := h.nine_le; omega
  have hB := good_scale h hE hC hS hd hL
  have hCv := Cv_sigma_le h
  have hCv12 := Cv_ge P
  set D := noiseData X β ε with hD
  set σ := Real.sqrt (t / n) with hσ
  set ρ := Real.sqrt ((n : ℝ) * t) with hρ
  have hnt : 1 ≤ (n : ℝ) * t := by nlinarith
  have hρ1 : 1 ≤ ρ := by rw [hρ]; exact Real.one_le_sqrt.2 hnt
  have hρσ : ρ = n * σ := by
    have : t / n = ((n : ℝ) * t) / (n : ℝ) ^ 2 := by field_simp
    rw [hσ, this, Real.sqrt_div (by positivity), Real.sqrt_sq hN.le, hρ]
    field_simp
  have htρ : t ≤ ρ := by
    rw [hρ]
    apply Real.le_sqrt_of_sq_le
    have h1 : t ^ 2 ≤ n := by
      have := h.t_hi
      have h2 := Real.sq_sqrt (show (0 : ℝ) ≤ n from hN.le)
      nlinarith [Real.sqrt_nonneg (n : ℝ)]
    nlinarith
  have hρ2 : ρ ^ 2 = n * t := Real.sq_sqrt (by positivity)
  set B := 2 * (b0 * sy D ^ 2) + Qc D S with hBdef
  have hBn : |B - n| ≤ P.Cbeta * ρ := by
    have h1 : B - n = (B / n - 1) * n := by field_simp
    rw [h1, abs_mul, abs_of_pos hN]
    have h2 : |B / n - 1| ≤ P.Cbeta * (ρ / n) := by
      have : σ = ρ / n := by rw [hρσ]; field_simp
      rw [← this]; exact hB
    calc |B / n - 1| * n ≤ P.Cbeta * (ρ / n) * n := mul_le_mul_of_nonneg_right h2 hN.le
      _ = P.Cbeta * ρ := by field_simp
  have hbP : sy D ^ 2 * bPost D S = B / 2 := by
    show sy D ^ 2 * (b0 + QS D S / 2) = (2 * (b0 * sy D ^ 2) + Qc D S) / 2
    unfold Qc; ring
  set r := bPost D S / v with hr
  have hbpos : 0 < bPost D S := bPost_pos hn1 D S
  have hr0 : 0 < r := div_pos hbpos hv
  have hrv : r * v = bPost D S := by rw [hr]; field_simp
  have hν : nuPost n = ((n : ℝ) + 0.02) / 2 := by unfold nuPost a0; ring
  rw [not_or, not_le, not_le] at hvg
  obtain ⟨hr_up, hr_lo⟩ := hvg
  set q := Real.sqrt (2 * nuPost n * t) with hq
  have hq0 : 0 ≤ q := Real.sqrt_nonneg _
  have hq1 : q ≤ 1.01 * ρ := by
    rw [hq, Real.sqrt_le_iff]
    refine ⟨by positivity, ?_⟩
    rw [hν]
    nlinarith
  have h2r : |2 * r - n| ≤ 6 * ρ := by
    rw [hν] at hr_up hr_lo
    rw [abs_le]; constructor <;> nlinarith
  have hnσ : 12 * σ ≤ 1 := by nlinarith
  have h2rge : (n : ℝ) / 2 ≤ 2 * r := by
    have := (abs_le.1 h2r).1
    have : 6 * ρ ≤ n / 2 := by rw [hρσ]; nlinarith
    linarith
  -- `2 r (s_y² v) = B`
  have hprod : 2 * r * (sy D ^ 2 * v) = B := by
    have : 2 * r * (sy D ^ 2 * v) = 2 * sy D ^ 2 * (r * v) := by ring
    rw [this, hrv]
    have h3 : 2 * (sy D ^ 2 * bPost D S) = B := by rw [hbP]; ring
    linarith
  set u := sy D ^ 2 * v - 1 with hu
  have hu1 : 2 * r * u = B - 2 * r := by rw [hu]; linarith [hprod]
  have hBb : |B - 2 * r| ≤ (P.Cbeta + 6) * ρ := by
    have : B - 2 * r = (B - n) - (2 * r - n) := by ring
    rw [this]
    calc |(B - n) - (2 * r - n)| ≤ |B - n| + |2 * r - n| := abs_sub _ _
      _ ≤ P.Cbeta * ρ + 6 * ρ := add_le_add hBn h2r
      _ = (P.Cbeta + 6) * ρ := by ring
  have hu2 : (n : ℝ) / 2 * |u| ≤ (n : ℝ) / 2 * (P.Cv * σ) := by
    have h1 : (n : ℝ) / 2 * |u| ≤ 2 * r * |u| := mul_le_mul_of_nonneg_right h2rge (abs_nonneg _)
    have h2 : 2 * r * |u| = |B - 2 * r| := by
      rw [← hu1, abs_mul, abs_of_pos (by positivity : (0 : ℝ) < 2 * r)]
    have h3 : (P.Cbeta + 6) * ρ = (n : ℝ) / 2 * (P.Cv * σ) := by
      rw [hρσ]; unfold Par.Cv; ring
    linarith
  have hu3 : |u| ≤ P.Cv * σ := le_of_mul_le_mul_left hu2 (by positivity)
  refine ⟨hu3, ?_⟩
  have := (abs_le.1 hu3).2
  rw [hu] at this
  linarith

theorem dot_add_le (a b : Fin n → ℝ) :
    (a + b) ⬝ᵥ (a + b) ≤ 2 * (a ⬝ᵥ a) + 2 * (b ⬝ᵥ b) := by
  have := dot_sub_le a (-b)
  simpa [sub_eq_add_neg] using this

/-- `|S| ≤ 5 t` for `|S| ≤ d_t`. -/
theorem card_le_five (h : Setting P n p X β t) {S : Finset (Fin p)}
    (hd : S.card ≤ dt n (supSize β) t) : (S.card : ℝ) ≤ 5 * t := by
  have ht := h.t_ge
  have hL := h.log_ge
  have hLpos : 0 < Real.log n := by linarith
  have ht0 : 0 < t := by linarith
  have hk1 : (S.card : ℝ) ≤ supSize β + ⌈32 * t / Real.log n⌉₊ := by
    have : S.card ≤ supSize β + ⌈32 * t / Real.log n⌉₊ := hd
    exact_mod_cast this
  have hceil := Nat.ceil_lt_add_one (show 0 ≤ 32 * t / Real.log n by positivity)
  have hs0 : (supSize β : ℝ) ≤ P.s := by exact_mod_cast h.supp_le
  have hM0a : (P.A + 1) * P.s ≤ P.M0 :=
    le_trans (le_max_right _ _) (le_trans (le_max_left _ _) (le_refl _))
  have hM0b := P.M0_ge
  have hA := P.hA
  have hs : (0 : ℝ) ≤ P.s := Nat.cast_nonneg _
  have hsM : (P.s : ℝ) ≤ P.M0 := by nlinarith
  have hMt : P.M0 * 8 ≤ t := by
    have := h.t_lo
    nlinarith
  have h32 : 32 * t / Real.log n ≤ 4 * t := by
    rw [div_le_iff₀ hLpos]; nlinarith
  linarith

/-- A good `(S, v)` (`v` outside the IG tail set) and a non-tail `θ` is not bad. -/
theorem good_notbad (h : Setting P n p X β t) (hE : NoiseEv P n p X β t ε)
    (hC : NoiseCons P n p X β t ε) {S : Finset (Fin p)}
    (hS : S ∈ Omega (noiseData X β ε)) (hd : S.card ≤ dt n (supSize β) t)
    (hL : Lpop X β S ≤ P.Lam * t) {v : ℝ} (hv : 0 < v)
    (hvg : ¬ (nuPost n + Real.sqrt (2 * nuPost n * t) + t ≤ bPost (noiseData X β ε) S / v ∨
        bPost (noiseData X β ε) S / v ≤ nuPost n - Real.sqrt (2 * nuPost n * t)))
    {θ : S → ℝ}
    (hθ : ¬ (v * (2 * S.card * Real.log 2 + 4 * t) <
        (Aof (noiseData X β ε) S *ᵥ (θ - slabMean n (Aof (noiseData X β ε) S) (ystd (noiseData X β ε)))) ⬝ᵥ
          (Aof (noiseData X β ε) S *ᵥ (θ - slabMean n (Aof (noiseData X β ε) S) (ystd (noiseData X β ε)))))) :
    ¬ badX (noiseData X β ε) β (supSize β) P.C 32 t S θ v := by
  have hn9 : (9 : ℝ) ≤ n := by exact_mod_cast h.nine_le
  have ht := h.t_ge
  have hN : (0 : ℝ) < n := by linarith
  have ht0 : 0 < t := by linarith
  obtain ⟨hv1, hv2⟩ := good_v h hE hC hS hd hL hv hvg
  have hcen := good_center h hE hC hS hd hL
  have hk := card_le_five h hd
  have hC0 := P.C_pos
  have hCv : P.Cv ≤ P.C := le_max_right _ _
  have hCa : 4 * (2 * Cd + 4 + P.CP + P.Lam) ≤ P.C := le_max_left _ _
  have hσ0 : 0 ≤ Real.sqrt (t / n) := Real.sqrt_nonneg _
  have hlog2 : Real.log 2 ≤ 1 := by have := Real.log_two_lt_d9; linarith
  have hlog20 : 0 ≤ Real.log 2 := (Real.log_pos (by norm_num)).le
  unfold badX
  intro hbad
  rcases hbad with h1 | h2 | h3
  · -- centre
    set A := Aof (noiseData X β ε) S with hA
    set m := slabMean n A (ystd (noiseData X β ε)) with hm
    set a : Fin n → ℝ := fun i => sy (noiseData X β ε) * (A *ᵥ m) i - muVec (noiseData X β ε) β i with ha
    set b : Fin n → ℝ := sy (noiseData X β ε) • (A *ᵥ (θ - m)) with hb
    have hfit : ∀ i, fitCent (noiseData X β ε) S θ i - muVec (noiseData X β ε) β i = (a + b) i := by
      intro i
      simp only [fitCent, XSθ_eq, ha, hb, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
      have : A *ᵥ θ = A *ᵥ m + A *ᵥ (θ - m) := by rw [← Matrix.mulVec_add]; congr 1; abel
      rw [this]; simp only [Pi.add_apply]; ring
    have hsum : ∑ i, (fitCent (noiseData X β ε) S θ i - muVec (noiseData X β ε) β i) ^ 2
        = (a + b) ⬝ᵥ (a + b) := by
      simp only [hfit, dotProduct, sq]
    rw [hsum] at h1
    have haa : a ⬝ᵥ a ≤ 2 * (P.CP + P.Lam) * t := by
      have : a ⬝ᵥ a = ∑ i, (sy (noiseData X β ε) * (A *ᵥ m) i - muVec (noiseData X β ε) β i) ^ 2 := by
        simp [ha, dotProduct, sq]
      rw [this]; exact hcen
    have hbb : b ⬝ᵥ b = sy (noiseData X β ε) ^ 2 * ((A *ᵥ (θ - m)) ⬝ᵥ (A *ᵥ (θ - m))) := by
      rw [hb, smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul]; ring
    have hq : (A *ᵥ (θ - m)) ⬝ᵥ (A *ᵥ (θ - m)) ≤ v * (2 * S.card * Real.log 2 + 4 * t) := not_lt.1 hθ
    have hbd : b ⬝ᵥ b ≤ 28 * t := by
      rw [hbb]
      have hq0 : 0 ≤ 2 * (S.card : ℝ) * Real.log 2 + 4 * t := by positivity
      have h14 : 2 * (S.card : ℝ) * Real.log 2 + 4 * t ≤ 14 * t := by
        have : (S.card : ℝ) * Real.log 2 ≤ 5 * t := by
          calc (S.card : ℝ) * Real.log 2 ≤ (S.card : ℝ) * 1 :=
                mul_le_mul_of_nonneg_left hlog2 (Nat.cast_nonneg _)
            _ ≤ 5 * t := by linarith
        linarith
      calc sy (noiseData X β ε) ^ 2 * ((A *ᵥ (θ - m)) ⬝ᵥ (A *ᵥ (θ - m)))
          ≤ sy (noiseData X β ε) ^ 2 * (v * (2 * S.card * Real.log 2 + 4 * t)) :=
            mul_le_mul_of_nonneg_left hq (sq_nonneg _)
        _ = (sy (noiseData X β ε) ^ 2 * v) * (2 * S.card * Real.log 2 + 4 * t) := by ring
        _ ≤ 2 * (14 * t) := mul_le_mul hv2 h14 hq0 (by norm_num)
        _ = 28 * t := by ring
    have := dot_add_le a b
    unfold Cd at hCa
    nlinarith [P.Lam_pos, P.CP_pos']
  · -- scale
    have : sigma2Orig (noiseData X β ε) v = sy (noiseData X β ε) ^ 2 * v := rfl
    rw [this] at h2
    have := mul_le_mul_of_nonneg_right hCv hσ0
    linarith
  · exact absurd hd (not_le.2 h3)

theorem meas_igDens' (a b : ℝ) : Measurable fun v : ℝ => igDens a b v := by
  unfold igDens
  refine Measurable.ite measurableSet_Ioi ?_ measurable_const
  have hA : Measurable fun v : ℝ => v ^ (-a - 1) := measurable_id.pow_const _
  have hB : Measurable fun v : ℝ => Real.exp (-b / v) :=
    Real.measurable_exp.comp (measurable_const.div measurable_id)
  exact (measurable_const.mul hA).mul hB

/-- **§6 conclusion**: for every good model `S`, the conditional probability of `Bad` is at most `3e^{−t}`:
`modelMass S Bad ≤ 3e^{−t} · modelMass S ⊤` (X.md l.181; from `good_center`, `good_scale`, `cond_law_integral` +
`igMeasure_tail` for `v`, `cond_theta` for `θ`, and a union bound; `|S| ≤ d_t` kills the size disjunct). -/
theorem good_cond {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
    (h : Setting P n p X β t) {ε : Fin n → ℝ} (hE : NoiseEv P n p X β t ε)
    (hC : NoiseCons P n p X β t ε) {S : Finset (Fin p)}
    (hS : S ∈ Omega (noiseData X β ε)) (hd : S.card ≤ dt n (supSize β) t)
    (hL : Lpop X β S ≤ P.Lam * t) :
    modelMass (noiseData X β ε) S (badX (noiseData X β ε) β (supSize β) P.C 32 t) ≤
      ENNReal.ofReal (3 * Real.exp (-t)) * modelMass (noiseData X β ε) S (fun _ _ _ => True) := by
  classical
  have hn1 : 1 ≤ n := by have := h.nine_le; omega
  have ht := h.t_ge
  have ht0 : 0 < t := by linarith
  set D := noiseData X β ε with hD
  set ν := nuPost n with hν
  set bS := bPost D S with hbS
  have hνpos : 0 < ν := nuPost_pos n
  have hbpos : 0 < bS := bPost_pos hn1 D S
  set Vbad : Set ℝ := {v | ν + Real.sqrt (2 * ν * t) + t ≤ bS / v ∨ bS / v ≤ ν - Real.sqrt (2 * ν * t)} with hVbad
  have hVm : MeasurableSet Vbad := by
    refine MeasurableSet.union ?_ ?_
    · exact measurableSet_le measurable_const (measurable_const.div measurable_id)
    · exact measurableSet_le (measurable_const.div measurable_id) measurable_const
  set F : ℝ → ℝ≥0∞ := fun v => ∫⁻ θ : S → ℝ, ENNReal.ofReal (joint D S θ v) with hF
  have hFform : ∀ v, F v = ENNReal.ofReal (modelPrior D S) *
      (ENNReal.ofReal (mS D S) * ENNReal.ofReal (igDens ν bS v)) := by
    intro v
    simp only [hF]
    simp_rw [joint_eq, ENNReal.ofReal_mul (modelPrior_nonneg D S)]
    rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, inner_u hn1 D S v]
  have hFmeas : Measurable F := by
    have : F = fun v => ENNReal.ofReal (modelPrior D S) *
        (ENNReal.ofReal (mS D S) * ENNReal.ofReal (igDens ν bS v)) := funext hFform
    rw [this]
    exact measurable_const.mul (measurable_const.mul (Measurable.ennreal_ofReal (meas_igDens' ν bS)))
  set c : ℝ≥0∞ := ENNReal.ofReal (Real.exp (-t)) with hc
  -- pointwise in `v`
  have hpt : ∀ v ∈ Set.Ioi (0 : ℝ),
      (∫⁻ θ : S → ℝ, if badX D β (supSize β) P.C 32 t S θ v then ENNReal.ofReal (joint D S θ v) else 0)
        ≤ Vbad.indicator F v + c * F v := by
    intro v hv
    have hv : 0 < v := hv
    by_cases hvb : v ∈ Vbad
    · rw [Set.indicator_of_mem hvb]
      refine le_trans (lintegral_mono fun θ => ?_) le_self_add
      split_ifs <;> simp
    · rw [Set.indicator_of_notMem hvb, zero_add]
      have hvg : ¬ (ν + Real.sqrt (2 * ν * t) + t ≤ bS / v ∨ bS / v ≤ ν - Real.sqrt (2 * ν * t)) := hvb
      refine le_trans (lintegral_mono fun θ => ?_) (cond_theta hn1 D S hv ht0.le)
      by_cases hθ : v * (2 * S.card * Real.log 2 + 4 * t) <
          (Aof D S *ᵥ (θ - slabMean n (Aof D S) (ystd D))) ⬝ᵥ (Aof D S *ᵥ (θ - slabMean n (Aof D S) (ystd D)))
      · simp only [hθ, if_true]
        split_ifs <;> simp
      · have this : ¬ badX D β (supSize β) P.C 32 t S θ v := good_notbad h hE hC hS hd hL hv hvg hθ
        rw [if_neg this]; exact zero_le
  have hmeasInd : Measurable (Vbad.indicator F) := hFmeas.indicator hVm
  have hnum : modelMass D S (badX D β (supSize β) P.C 32 t) ≤
      ∫⁻ v in Set.Ioi (0 : ℝ), (Vbad.indicator F v + c * F v) :=
    setLIntegral_mono' measurableSet_Ioi hpt
  rw [lintegral_add_left hmeasInd, lintegral_indicator hVm, Measure.restrict_restrict hVm,
    lintegral_const_mul' _ _ (ENNReal.ofReal_ne_top)] at hnum
  have hcl := cond_law_integral hn1 D S (B := Vbad ∩ Set.Ioi 0) (hVm.inter measurableSet_Ioi)
  have hall : modelMass D S (fun _ _ _ => True) = ENNReal.ofReal (modelPrior D S * mS D S) := by
    unfold modelMass
    simp only [if_true]
    rw [cond_law_integral hn1 D S measurableSet_Ioi, igMeasure_Ioi hνpos hbpos, mul_one]
  have hIn : ∫⁻ v in Set.Ioi (0 : ℝ), F v = ENNReal.ofReal (modelPrior D S * mS D S) := by
    have := cond_law_integral hn1 D S (B := Set.Ioi 0) measurableSet_Ioi
    rw [igMeasure_Ioi hνpos hbpos, mul_one] at this
    exact this
  have htail := igMeasure_tail hνpos hbpos ht0
  rw [hall]
  refine hnum.trans ?_
  have hVc : ∫⁻ v in Vbad ∩ Set.Ioi 0, F v ≤ ENNReal.ofReal (modelPrior D S * mS D S) *
      ENNReal.ofReal (2 * Real.exp (-t)) := by
    rw [hcl]
    exact mul_le_mul_right (le_trans (measure_mono Set.inter_subset_left) htail) _
  rw [hIn]
  refine le_trans (add_le_add hVc le_rfl) (le_of_eq ?_)
  rw [mul_comm (ENNReal.ofReal (modelPrior D S * mS D S)), ← add_mul,
    ← ENNReal.ofReal_add (by positivity) (Real.exp_pos _).le]
  congr 2; ring

end Good

end SmcBvs.LX
