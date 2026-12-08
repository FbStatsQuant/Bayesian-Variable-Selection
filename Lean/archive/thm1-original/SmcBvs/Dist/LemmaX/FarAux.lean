import SmcBvs.Dist.LemmaX.SizeAux

/-!
# Lemma X §5 (X3): the lower bound on `Q^c_S` for far models

`Q_S = L_S + 2 εᵀ(I − M_S)μ + eᵀ(I − M_S)e ≥ L_S + 2 εᵀ(I − M_S)μ + ‖e‖² − ‖P_S ε‖²`
(`M_S ⪯ P_S`, `(I − M_S)μ ⊥ 1`, `M_S 1 = 0`): the first display of X.md §5.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory Matrix Finset

namespace SmcBvs.LX

variable {n p : ℕ}

theorem Msmooth_mulVec_one {κ : Type*} [Fintype κ] [DecidableEq κ] (A : Matrix (Fin n) κ ℝ)
    (hA : ∀ j, ∑ i, A i j = 0) : Msmooth n A *ᵥ (fun _ => (1 : ℝ)) = 0 := by
  have hAt : Aᵀ *ᵥ (fun _ => (1 : ℝ)) = 0 := by
    ext j
    simp only [Matrix.mulVec, dotProduct, Matrix.transpose_apply, mul_one, Pi.zero_apply]
    exact hA j
  unfold Msmooth
  rw [Matrix.smul_mulVec, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, hAt]
  simp

theorem sym_dot {m : Type*} [Fintype m] {T : Matrix m m ℝ} (hT : Tᵀ = T) (v w : m → ℝ) :
    v ⬝ᵥ (T *ᵥ w) = (T *ᵥ v) ⬝ᵥ w := by
  rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hT]

/-- `e = Cε`: `eᵀ(I − M)μ = εᵀ(I − M)μ` (as `(I − M)1 = 1` and `1ᵀμ = 0`). -/
theorem eC_dot_oneSub (hn : 1 ≤ n) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (S : Finset (Fin p))
    (ε : Fin n → ℝ) :
    eC ε ⬝ᵥ ((1 - Msmooth n (Aof (DX X) S)) *ᵥ muVec (DX X) β) =
      ε ⬝ᵥ ((1 - Msmooth n (Aof (DX X) S)) *ᵥ muVec (DX X) β) := by
  have hT : (1 - Msmooth n (Aof (DX X) S))ᵀ = 1 - Msmooth n (Aof (DX X) S) := by
    rw [Matrix.transpose_sub, Matrix.transpose_one, Msmooth_symm hn]
  have h1 : eC ε = ε - ((∑ k, ε k) / n) • (fun _ => (1 : ℝ)) := by
    funext i; simp [eC]
  have h2 : (fun _ : Fin n => (1 : ℝ)) ⬝ᵥ ((1 - Msmooth n (Aof (DX X) S)) *ᵥ muVec (DX X) β) = 0 := by
    rw [sym_dot hT, Matrix.sub_mulVec, Matrix.one_mulVec, Msmooth_mulVec_one _ (Aof_col_sum hn X S),
      sub_zero]
    simpa [dotProduct] using muVec_sum hn X β
  rw [h1, sub_dotProduct, smul_dotProduct, h2]
  simp

/-- The lower bound for `Q^c_S`: `L_S + 2 εᵀ(I − M_S)μ + ‖e‖² − ‖P_S ε‖² ≤ Q^c_S`. -/
theorem Qc_ge_far (hn : 2 ≤ n) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (S : Finset (Fin p))
    (ε : Fin n → ℝ) :
    Lpop X β S + 2 * (ε ⬝ᵥ ((1 - Msmooth n (Aof (DX X) S)) *ᵥ muVec (DX X) β)) +
        (eC ε ⬝ᵥ eC ε - projSq (Aof (DX X) S) ε) ≤ Qc (noiseData X β ε) S := by
  have hn1 : 1 ≤ n := by omega
  set A := Aof (DX X) S with hA
  set T := 1 - Msmooth n A with hTd
  have hT : Tᵀ = T := by
    rw [hTd, Matrix.transpose_sub, Matrix.transpose_one, Msmooth_symm hn1]
  rw [Qc_eq_Qscore hn1, Aof_noiseData, ← hA]
  have hycen : ycen (noiseData X β ε) = muVec (DX X) β + eC ε := ycen_noise X β ε
  rw [hycen, Qscore_eq_dot]
  set μ := muVec (DX X) β with hμ
  have hsym : eC ε ⬝ᵥ (T *ᵥ μ) = μ ⬝ᵥ (T *ᵥ eC ε) := by
    rw [sym_dot hT μ (eC ε), dotProduct_comm]
  have hexp : (μ + eC ε) ⬝ᵥ (T *ᵥ (μ + eC ε)) =
      μ ⬝ᵥ (T *ᵥ μ) + 2 * (eC ε ⬝ᵥ (T *ᵥ μ)) + eC ε ⬝ᵥ (T *ᵥ eC ε) := by
    rw [Matrix.mulVec_add, dotProduct_add, add_dotProduct, add_dotProduct, hsym]
    ring
  have hc : eC ε ⬝ᵥ (T *ᵥ μ) = ε ⬝ᵥ (T *ᵥ μ) := eC_dot_oneSub hn1 X β S ε
  rw [hexp, hc]
  have hL : Lpop X β S = μ ⬝ᵥ (T *ᵥ μ) := by
    unfold Lpop; rw [Qscore_eq_dot]
  have hq : eC ε ⬝ᵥ eC ε - projSq A ε ≤ eC ε ⬝ᵥ (T *ᵥ eC ε) := by
    rw [← Qscore_eq_dot]
    refine le_trans ?_ (Qscore_ge_proj hn1 A (eC ε))
    have h1 := dot_self_split A (eC ε)
    have h2 := dot_colProj A (eC ε)
    rw [← projSq_eC A (Aof_col_sum hn1 X S) ε, projSq_eq]
    linarith
  rw [hL]
  linarith


/-- `Q_S − Q_{S₀} ≥ Λ t / 4` (X.md l.157–158). -/
theorem far_gap {L E Pj c QS Q0 B t Λ CPv Cx x : ℝ}
    (hQS : L + 2 * c + (E - Pj) ≤ QS) (hc : |c| ≤ Real.sqrt (2 * x * L))
    (hx : x ≤ Cx * t) (hPj : Pj ≤ CPv * t) (hL : Λ * t < L) (hQ0 : Q0 ≤ E + B)
    (hΛ1 : 32 * Cx ≤ Λ) (hΛ2 : 8 * CPv ≤ Λ) (hΛ3 : 8 * B ≤ Λ) (ht : 1 ≤ t) (hCx : 0 ≤ Cx)
    (hΛ0 : 0 < Λ) : Λ * t / 4 ≤ QS - Q0 := by
  have ht0 : 0 < t := by linarith
  have hL0 : 0 < L := lt_trans (by positivity) hL
  have h1 : Real.sqrt (2 * x * L) ≤ L / 4 := by
    apply Real.sqrt_le_iff.2
    refine ⟨by positivity, ?_⟩
    have h32 : 32 * Cx * t ≤ L := by
      have : 32 * Cx * t ≤ Λ * t := mul_le_mul_of_nonneg_right hΛ1 ht0.le
      linarith
    have h2 : 2 * x * L ≤ 2 * (Cx * t) * L := by
      have := mul_le_mul_of_nonneg_right hx hL0.le
      linarith
    nlinarith
  have h2 : |2 * c| ≤ L / 2 := by
    rw [abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)]; linarith
  have h3 := (abs_le.1 h2).1
  have h4 : CPv * t ≤ Λ * t / 8 := by
    have := mul_le_mul_of_nonneg_right hΛ2 ht0.le
    linarith
  have h5 : B ≤ Λ * t / 8 := by
    have : B ≤ Λ / 8 := by linarith
    nlinarith
  have h6 : Λ * t / 8 ≤ L / 8 := by linarith
  linarith

/-- `log(1 + u) ≥ u log 2` for `u ∈ [0, 1]`. -/
theorem log_one_add_ge {u : ℝ} (hu0 : 0 ≤ u) (hu1 : u ≤ 1) : u * Real.log 2 ≤ Real.log (1 + u) := by
  have h := rpow_one_add_le_one_add_mul_self (s := 1) (p := u) (by norm_num) hu0 hu1
  have h2 : (0 : ℝ) < (1 + 1) ^ u := Real.rpow_pos_of_pos (by norm_num) _
  have := Real.log_le_log h2 (by linarith : (1 + 1 : ℝ) ^ u ≤ 1 + u)
  rw [Real.log_rpow (by norm_num)] at this
  norm_num at this
  linarith

/-- `(W₀ + Δ)^{−ν} ≤ e^{−3t} W₀^{−ν}` (X.md l.159–160). -/
theorem gain_arith {W0 Δ ν N n t Λ : ℝ} (hW0 : 0 < W0) (hN : 0 < N) (hWN : W0 ≤ 2 * N)
    (hNn : N ≤ n) (hν : n / 2 ≤ ν) (hΔ : Λ * t / 4 ≤ Δ) (hΛn : Λ * t ≤ 8 * n)
    (hΛ : 48 ≤ Λ * Real.log 2) (ht : 0 ≤ t) (hΛ0 : 0 < Λ) :
    (W0 + Δ) ^ (-ν) ≤ Real.exp (-3 * t) * W0 ^ (-ν) := by
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hΔ0 : 0 ≤ Δ := le_trans (by positivity) hΔ
  have hν0 : 0 < ν := by
    have : 0 < n := lt_of_lt_of_le hN hNn
    linarith
  set u := Δ / W0 with hu
  have hu0 : 0 ≤ u := div_nonneg hΔ0 hW0.le
  have hkey : 3 * t ≤ ν * Real.log (1 + u) := by
    rcases le_total u 1 with h1 | h1
    · have hl := log_one_add_ge hu0 h1
      have hu2 : Λ * t / (8 * N) ≤ u := by
        rw [hu, div_le_div_iff₀ (by positivity) hW0]
        nlinarith
      have h3 : ν * (u * Real.log 2) ≤ ν * Real.log (1 + u) := mul_le_mul_of_nonneg_left hl hν0.le
      have h4 : (N / 2) * (Λ * t / (8 * N)) * Real.log 2 ≤ ν * (u * Real.log 2) := by
        have : (N / 2) * (Λ * t / (8 * N)) ≤ ν * u := by
          apply mul_le_mul (by linarith) hu2 (by positivity) hν0.le
        nlinarith
      have h5 : (N / 2) * (Λ * t / (8 * N)) * Real.log 2 = Λ * Real.log 2 * t / 16 := by
        field_simp; ring
      have h6 : 3 * t ≤ Λ * Real.log 2 * t / 16 := by nlinarith
      linarith
    · have hl : Real.log 2 ≤ Real.log (1 + u) := Real.log_le_log (by norm_num) (by linarith)
      have h3 : ν * Real.log 2 ≤ ν * Real.log (1 + u) := mul_le_mul_of_nonneg_left hl hν0.le
      have h4 : (n / 2) * Real.log 2 ≤ ν * Real.log 2 := mul_le_mul_of_nonneg_right hν hl2.le
      have h5 : Λ * t / 8 * Real.log 2 / 2 ≤ (n / 2) * Real.log 2 := by nlinarith
      have h6 : 3 * t ≤ Λ * t / 8 * Real.log 2 / 2 := by nlinarith
      linarith
  have hW : W0 + Δ = W0 * (1 + u) := by rw [hu]; field_simp
  rw [hW, Real.mul_rpow hW0.le (by linarith), mul_comm]
  have h1u : 0 < 1 + u := by linarith
  have : (1 + u) ^ (-ν) ≤ Real.exp (-3 * t) := by
    rw [Real.rpow_def_of_pos h1u]
    apply Real.exp_le_exp.2
    nlinarith
  exact mul_le_mul_of_nonneg_right this (by positivity)


/-- `Σ_{S∈Ω} f(|S|) = Σ_{k ≤ K} C(p,k) f(k)` (no constant column). -/
theorem sum_Omega_card {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} (ε : Fin n → ℝ)
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) (f : ℕ → ℝ) :
    ∑ S ∈ Omega (noiseData X β ε), f S.card =
      ∑ k ∈ range (capK n p + 1), (Nat.choose p k : ℝ) * f k := by
  classical
  have hret := retained_eq_univ_of_nonconst (β := β) ε hnc
  have hpret := pret_eq_of_nonconst (β := β) ε hnc
  have hΩ : Omega (noiseData X β ε) =
      (Finset.univ : Finset (Fin p)).powerset.filter fun S => S.card ≤ capK n p := by
    unfold Omega; rw [hret, hpret]
  rw [hΩ, Finset.sum_filter]
  have := Finset.sum_powerset_apply_card
    (fun k => if k ≤ capK n p then f k else 0) (x := (Finset.univ : Finset (Fin p)))
  simp only [Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at this
  rw [this]
  have hK : capK n p ≤ p := min_le_left _ _
  have h1 : ∑ k ∈ range (p + 1), (Nat.choose p k : ℝ) * (if k ≤ capK n p then f k else 0)
      = ∑ k ∈ range (capK n p + 1), (Nat.choose p k : ℝ) * (if k ≤ capK n p then f k else 0) := by
    symm
    refine Finset.sum_subset (fun k hk => ?_) (fun k hk hk' => ?_)
    · simp only [mem_range] at hk ⊢; omega
    · simp only [mem_range] at hk hk'
      have : ¬ (k ≤ capK n p) := fun h => by omega
      simp [this]
  rw [h1]
  refine Finset.sum_congr rfl fun k hk => ?_
  simp only [mem_range] at hk
  simp [show k ≤ capK n p by omega]

/-- `Σ_{S∈Ω} ϖ(S) = 1`. -/
theorem sum_modelPrior_Omega {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
    (h : Setting P n p X β t) (ε : Fin n → ℝ) :
    ∑ S ∈ Omega (noiseData X β ε), modelPrior (noiseData X β ε) S = 1 := by
  have hp : 1 ≤ p := by have := h.two_le_p; omega
  have hpret := pret_eq_of_nonconst (β := β) ε h.nonconst
  have hmp : ∀ S, modelPrior (noiseData X β ε) S = varpi n p S.card := fun S => by
    unfold modelPrior; rw [hpret]
  simp_rw [hmp]
  rw [sum_Omega_card ε h.nonconst (varpi n p)]
  obtain ⟨-, hW1, -⟩ := lem_prior_a_WK (p := p) n hp
  have hWpos : 0 < WK n p := by linarith
  have h1 : ∀ k, (Nat.choose p k : ℝ) * varpi n p k = qPrior p k / WK n p := by
    intro k; rw [varpi_eq]; unfold qPrior; ring
  simp_rw [h1]
  rw [← Finset.sum_div]
  exact div_self hWpos.ne'

/-- The closing arithmetic of X.md §5: `2 (2p)^{s₀} (n+1)^{s₀/2} e^{−2t} ≤ 1`. -/
theorem far_arith {n p s0 : ℕ} {t A : ℝ} (hn : 2 ≤ n) (hp : 1 ≤ p) (hA : 1 ≤ A)
    (hlogp : Real.log p ≤ A * Real.log n)
    (h1 : (A + 1) * s0 * Real.log n ≤ t) (h2 : ((s0 : ℝ) + 1) * Real.log 2 ≤ t) :
    2 * (2 * (p : ℝ)) ^ s0 * Real.exp ((s0 : ℝ) / 2 * Real.log ((n : ℝ) + 1)) * Real.exp (-2 * t) ≤ 1 := by
  have hn' : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have hp' : (1 : ℝ) ≤ p := by exact_mod_cast hp
  have hs0 : (0 : ℝ) ≤ s0 := Nat.cast_nonneg _
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hpow : (2 * (p : ℝ)) ^ s0 = Real.exp ((s0 : ℝ) * Real.log (2 * p)) := by
    rw [Real.exp_nat_mul, Real.exp_log (by linarith)]
  have h2e : (2 : ℝ) = Real.exp (Real.log 2) := (Real.exp_log (by norm_num)).symm
  have hlog2p : Real.log (2 * (p : ℝ)) = Real.log 2 + Real.log p :=
    Real.log_mul (by norm_num) (by linarith)
  have hlogn1 : Real.log ((n : ℝ) + 1) ≤ 2 * Real.log n := by
    have : Real.log ((n : ℝ) + 1) ≤ Real.log ((n : ℝ) ^ 2) :=
      Real.log_le_log (by linarith) (by nlinarith)
    rwa [Real.log_pow, Nat.cast_ofNat] at this
  rw [hpow]
  have hL : 2 * Real.exp ((s0 : ℝ) * Real.log (2 * p)) * Real.exp ((s0 : ℝ) / 2 * Real.log ((n : ℝ) + 1)) *
      Real.exp (-2 * t) = Real.exp (Real.log 2 + (s0 : ℝ) * Real.log (2 * p) +
        (s0 : ℝ) / 2 * Real.log ((n : ℝ) + 1) + -2 * t) := by
    rw [Real.exp_add, Real.exp_add, Real.exp_add, Real.exp_log (by norm_num)]
  rw [hL, Real.exp_le_one_iff]
  have h3 : (s0 : ℝ) * Real.log p ≤ (s0 : ℝ) * (A * Real.log n) := mul_le_mul_of_nonneg_left hlogp hs0
  have h4 : (s0 : ℝ) / 2 * Real.log ((n : ℝ) + 1) ≤ (s0 : ℝ) * Real.log n := by nlinarith
  rw [hlog2p]
  nlinarith


section Cond
variable {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}

theorem Setting.supp_M0 (h : Setting P n p X β t) : (P.A + 1) * (suppF β).card ≤ P.M0 := by
  have hs0' : ((suppF β).card : ℝ) ≤ P.s := by exact_mod_cast h.supp_le
  have hM0a : (P.A + 1) * P.s ≤ P.M0 := le_trans (le_max_right _ _) (le_max_left _ _)
  have hA1 : 0 ≤ P.A + 1 := by linarith [P.hA]
  exact le_trans (mul_le_mul_of_nonneg_left hs0' hA1) hM0a

theorem Setting.far_cond1 (h : Setting P n p X β t) :
    (P.A + 1) * (suppF β).card * Real.log n ≤ t := by
  have hL := h.log_ge
  have h1 := h.supp_M0
  have h2 := h.t_lo
  have := mul_le_mul_of_nonneg_right h1 (by linarith : 0 ≤ Real.log n)
  linarith

theorem Setting.far_cond2 (h : Setting P n p X β t) :
    (((suppF β).card : ℝ) + 1) * Real.log 2 ≤ t := by
  have hL := h.log_ge
  have hl2' := Real.log_two_lt_d9
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hs0' : ((suppF β).card : ℝ) ≤ P.s := by exact_mod_cast h.supp_le
  have hM0 := P.M0_ge
  have hM0a : (P.A + 1) * P.s ≤ P.M0 := le_trans (le_max_right _ _) (le_max_left _ _)
  have hs : (0 : ℝ) ≤ P.s := Nat.cast_nonneg _
  have h1 : ((suppF β).card : ℝ) + 1 ≤ P.M0 := by
    by_cases hs15 : (P.s : ℝ) ≤ 15
    · linarith
    · have : (2 : ℝ) * P.s ≤ P.M0 := by nlinarith [P.hA]
      linarith
  have h2 := h.t_lo
  have h3 : P.M0 * 1 ≤ P.M0 * Real.log n := mul_le_mul_of_nonneg_left (by linarith) (by linarith)
  have h4 : (((suppF β).card : ℝ) + 1) * Real.log 2 ≤ (((suppF β).card : ℝ) + 1) * 1 :=
    mul_le_mul_of_nonneg_left (by linarith) (by positivity)
  linarith

end Cond

end SmcBvs.LX
