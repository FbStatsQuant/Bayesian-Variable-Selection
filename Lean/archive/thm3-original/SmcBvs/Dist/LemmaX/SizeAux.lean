import SmcBvs.Dist.LemmaX.P1
import SmcBvs.Dist.LemmaX.Noise
import SmcBvs.Prior.Lemmas

/-!
# Lemma X §4/§5: helper lemmas (prior ratio, `D_{S₀}`) for `sizeTail_det` and `far_det`

* `Omega_eq_of_nonconst`: with no constant column, `Ω = {S ⊆ [p] : |S| ≤ K}`.
* `prior_tail_le`: `ϖ(|S| > m) ≤ ϖ(S₀) · 2(2p)^{s₀} 2^{−m}` (the line `Σ_{k>m} q_k ≤ 2^{−m}` of `lem:prior`(c)).
* `DS_le_pow`: `D_S ≤ (n+1)^{|S|}` (`lem:spec`(e)).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory Matrix Finset

namespace SmcBvs.LX

variable {n p : ℕ}

theorem retained_eq_univ_of_nonconst {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} (ε : Fin n → ℝ)
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) :
    retained (noiseData X β ε) = Finset.univ := by
  classical
  unfold retained
  exact Finset.filter_true_of_mem fun j _ => hnc j

theorem pret_eq_of_nonconst {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} (ε : Fin n → ℝ)
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) : pret (noiseData X β ε) = p := by
  unfold pret; rw [retained_eq_univ_of_nonconst ε hnc]; simp

theorem card_le_capK_of_mem {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} (ε : Fin n → ℝ)
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) {S : Finset (Fin p)}
    (hS : S ∈ Omega (noiseData X β ε)) : S.card ≤ capK n p := by
  classical
  have hpret := pret_eq_of_nonconst (β := β) ε hnc
  unfold Omega at hS
  rw [Finset.mem_filter, hpret] at hS
  exact hS.2

/-- Sum over `Ω` of a size-function, no constant column. -/
theorem sum_Omega_filter_card {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} (ε : Fin n → ℝ)
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) (m : ℕ) (f : ℕ → ℝ) :
    ∑ S ∈ (Omega (noiseData X β ε)).filter (fun S => m < S.card), f S.card =
      ∑ k ∈ (range (capK n p + 1)).filter (fun k => m < k), (Nat.choose p k : ℝ) * f k := by
  classical
  have hret := retained_eq_univ_of_nonconst (β := β) ε hnc
  have hpret := pret_eq_of_nonconst (β := β) ε hnc
  have hΩ : Omega (noiseData X β ε) =
      (Finset.univ : Finset (Fin p)).powerset.filter fun S => S.card ≤ capK n p := by
    unfold Omega; rw [hret, hpret]
  rw [hΩ, Finset.filter_filter, Finset.sum_filter]
  have := Finset.sum_powerset_apply_card
    (fun k => if (k ≤ capK n p ∧ m < k) then f k else 0) (x := (Finset.univ : Finset (Fin p)))
  simp only [Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at this
  rw [this, Finset.sum_filter]
  have hK : capK n p ≤ p := min_le_left _ _
  have h1 : ∑ k ∈ range (p + 1), (Nat.choose p k : ℝ) * (if (k ≤ capK n p ∧ m < k) then f k else 0)
      = ∑ k ∈ range (capK n p + 1), (Nat.choose p k : ℝ) * (if (k ≤ capK n p ∧ m < k) then f k else 0) := by
    symm
    refine Finset.sum_subset (fun k hk => ?_) (fun k hk hk' => ?_)
    · simp only [mem_range] at hk ⊢; omega
    · simp only [mem_range] at hk hk'
      have : ¬ (k ≤ capK n p ∧ m < k) := fun h => by omega
      simp [this]
  rw [h1]
  refine Finset.sum_congr rfl fun k hk => ?_
  simp only [mem_range] at hk
  by_cases hm : m < k
  · simp [hm, show k ≤ capK n p by omega]
  · simp [hm]


/-- `ϖ(|S| > m) ≤ ϖ(S₀) · 2(2p)^{s₀} 2^{−m}` (X.md l.140, the proof line of `lem:prior`(c)). -/
theorem prior_tail_le {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
    (h : Setting P n p X β t) (ε : Fin n → ℝ) (m : ℕ) :
    ∑ S ∈ (Omega (noiseData X β ε)).filter (fun S => m < S.card), modelPrior (noiseData X β ε) S
      ≤ modelPrior (noiseData X β ε) (suppF β) *
        (2 * (2 * (p : ℝ)) ^ (suppF β).card * (2⁻¹ : ℝ) ^ m) := by
  classical
  have hp : 1 ≤ p := by have := h.two_le_p; omega
  have hpret := pret_eq_of_nonconst (β := β) ε h.nonconst
  have hmp : ∀ S, modelPrior (noiseData X β ε) S = varpi n p S.card := fun S => by
    unfold modelPrior; rw [hpret]
  simp_rw [hmp]
  rw [sum_Omega_filter_card ε h.nonconst m (varpi n p)]
  have hS0 := h.suppF_mem_Omega ε
  have hs0 : (suppF β).card ≤ capK n p := by
    unfold Omega at hS0
    rw [Finset.mem_filter, hpret] at hS0
    exact hS0.2
  have hK : capK n p ≤ p := min_le_left _ _
  have hs0' : (suppF β).card ≤ 2 * p - 1 := by omega
  obtain ⟨-, hW1, -⟩ := lem_prior_a_WK (p := p) n hp
  have hWpos : 0 < WK n p := by linarith
  have h1 : ∀ k, (Nat.choose p k : ℝ) * varpi n p k = qPrior p k / WK n p := by
    intro k; rw [varpi_eq]; unfold qPrior; ring
  simp_rw [h1]
  rw [← sum_div]
  have h3 := lem_prior_c_tail hp m
  have h2 : ∑ k ∈ (range (capK n p + 1)).filter (fun k => m < k), qPrior p k
      ≤ ∑ k ∈ (range (p + 1)).filter (fun k => m < k), qPrior p k := by
    apply sum_le_sum_of_subset_of_nonneg
    · intro k hk; simp only [mem_filter, mem_range] at hk ⊢; omega
    · intro k _ _; exact qPrior_nonneg p k
  have hw := wPrior_ge hp hs0'
  have hwpos := wPrior_pos p _ hs0'
  have hpow : (0 : ℝ) < (2 * (p : ℝ)) ^ (suppF β).card := by
    have : (0 : ℝ) < p := by exact_mod_cast hp
    positivity
  rw [varpi_eq]
  rw [div_mul_eq_mul_div, div_le_div_iff_of_pos_right hWpos]
  have h4 : ∑ k ∈ (range (capK n p + 1)).filter (fun k => m < k), qPrior p k ≤ (2 : ℝ)⁻¹ ^ m :=
    h2.trans h3
  have h5 : 1 ≤ wPrior p (suppF β).card * (2 * (2 * (p : ℝ)) ^ (suppF β).card) := by
    exact (div_le_iff₀ (by positivity : (0 : ℝ) < 2 * (2 * (p : ℝ)) ^ (suppF β).card)).1 hw
  have h6 : (0 : ℝ) ≤ (2 : ℝ)⁻¹ ^ m := by positivity
  nlinarith

/-- `D_S ≤ (n+1)^{|S|}` (`lem:spec`(e)). -/
theorem DS_le_pow (D : Data n p) (S : Finset (Fin p)) : DS D S ≤ ((n : ℝ) + 1) ^ S.card := by
  have := Dfac_le_pow_card n (Aof D S)
  simpa [DS] using this


/-- `Λ″ ≤ t/2 + 1` pieces: `|E − N|/(2√n) + E/(2n) ≤ t/2 + 1` (X.md l.147, `t ≥ 16`, `t ≤ √n`, `E ≤ 2n`). -/
theorem lam_bound {n : ℕ} {E t : ℝ} (hn : 1 ≤ n) (ht : 16 ≤ t) (htn : t ≤ Real.sqrt n)
    (hE2 : E ≤ 2 * n) (h1 : |E - ((n : ℝ) - 1)| ≤ 2 * Real.sqrt (((n : ℝ) - 1) * t) + 2 * t) :
    |E - ((n : ℝ) - 1)| / (2 * Real.sqrt n) + E / (2 * n) ≤ t / 2 + 1 := by
  have hn' : (1 : ℝ) ≤ n := by exact_mod_cast hn
  have hsn : 16 ≤ Real.sqrt n := le_trans ht htn
  have hsp : 0 < Real.sqrt n := by linarith
  have hsq : Real.sqrt n * Real.sqrt n = n := Real.mul_self_sqrt (by linarith)
  have ht0 : 0 ≤ t := by linarith
  have hst : Real.sqrt t * Real.sqrt t = t := Real.mul_self_sqrt ht0
  have hst4 : 4 ≤ Real.sqrt t := by
    rw [show (4 : ℝ) = Real.sqrt 16 by
      rw [show (16 : ℝ) = 4 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]]
    exact Real.sqrt_le_sqrt ht
  have h2 : Real.sqrt (((n : ℝ) - 1) * t) ≤ Real.sqrt n * Real.sqrt t := by
    rw [← Real.sqrt_mul (by linarith)]
    exact Real.sqrt_le_sqrt (by nlinarith)
  have h3 : |E - ((n : ℝ) - 1)| ≤ 2 * (Real.sqrt n * Real.sqrt t) + 2 * t := by linarith
  have h4 : |E - ((n : ℝ) - 1)| / (2 * Real.sqrt n) ≤ Real.sqrt t + t / Real.sqrt n := by
    rw [div_le_iff₀ (by positivity)]
    have : (Real.sqrt t + t / Real.sqrt n) * (2 * Real.sqrt n) = 2 * (Real.sqrt n * Real.sqrt t) + 2 * t := by
      field_simp
    rw [this]; exact h3
  have h5 : t / Real.sqrt n ≤ t / 4 := by
    apply div_le_div_of_nonneg_left ht0 (by norm_num) (by linarith)
  have h6 : Real.sqrt t ≤ t / 4 := by nlinarith
  have h7 : E / (2 * n) ≤ 1 := by
    rw [div_le_one (by positivity)]; linarith
  linarith


/-- The closing arithmetic of X.md §4 (Assembly): with `x = s₀ log(2p) + ((s₀+2)/2) log(n+1) + 3t`,
`m log 2 ≥ s₀ log 2 + x`, `D^{-1/2} ≥ (n+1)^{-s₀/2}`, `Λ″ ≤ t/2 + 1 + B/2` and (g):
`κ² e^t · 2(2p)^{s₀}2^{−m} ≤ e^{−1.5t} · D^{-1/2} c_IG n^{-1/2} e^{−Λ″}`. -/
theorem tail_arith {n p s0 m : ℕ} {t B Λ Dm κ2 cI : ℝ} (hn : 1 ≤ n) (hp : 1 ≤ p)
    (hκ : 0 < κ2) (hcI : 0 < cI)
    (hm : (s0 : ℝ) * Real.log 2 + ((s0 : ℝ) * Real.log (2 * p) + (((s0 : ℝ) + 2) / 2) * Real.log ((n : ℝ) + 1)
      + 3 * t) ≤ m * Real.log 2)
    (hDm : Real.exp (-((s0 : ℝ) / 2 * Real.log ((n : ℝ) + 1))) ≤ Dm)
    (hΛ : Λ ≤ t / 2 + 1 + B / 2)
    (hg : 2 * (κ2 / cI) * Real.exp (1 + B / 2) ≤ Real.sqrt n) :
    κ2 * Real.exp t * (2 * (2 * (p : ℝ)) ^ s0 * (2⁻¹ : ℝ) ^ m) ≤
      Real.exp (-(3 / 2) * t) * (Dm * cI * (n : ℝ) ^ (-(1 : ℝ) / 2) * Real.exp (-Λ)) := by
  have hn' : (1 : ℝ) ≤ n := by exact_mod_cast hn
  have hp' : (1 : ℝ) ≤ p := by exact_mod_cast hp
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hs0 : (0 : ℝ) ≤ s0 := Nat.cast_nonneg _
  set q := Real.log ((n : ℝ) + 1) with hq
  have hqe : Real.exp q = (n : ℝ) + 1 := Real.exp_log (by linarith)
  have hpow : (2 * (p : ℝ)) ^ s0 = Real.exp ((s0 : ℝ) * Real.log (2 * p)) := by
    rw [Real.exp_nat_mul, Real.exp_log (by linarith)]
  have hinv : (2⁻¹ : ℝ) ^ m = Real.exp ((m : ℝ) * -Real.log 2) := by
    rw [Real.exp_nat_mul, Real.exp_neg, Real.exp_log (by norm_num)]
  set x : ℝ := (s0 : ℝ) * Real.log (2 * p) + (((s0 : ℝ) + 2) / 2) * q + 3 * t with hx
  have hxm : x ≤ (m : ℝ) * Real.log 2 := by
    have : 0 ≤ (s0 : ℝ) * Real.log 2 := by positivity
    linarith
  have hmx : (2⁻¹ : ℝ) ^ m ≤ Real.exp (-x) := by
    rw [hinv]; apply Real.exp_le_exp.2; linarith
  set Z : ℝ := Real.exp (-2 * t - (s0 : ℝ) / 2 * q) with hZ
  have hZpos : 0 < Z := Real.exp_pos _
  have e1 : κ2 * Real.exp t * (2 * (2 * (p : ℝ)) ^ s0 * (2⁻¹ : ℝ) ^ m) ≤ 2 * κ2 * Real.exp (-q) * Z := by
    have h0 : Real.exp t * Real.exp ((s0 : ℝ) * Real.log (2 * p)) * Real.exp (-x) = Real.exp (-q) * Z := by
      rw [← Real.exp_add, ← Real.exp_add, hZ, ← Real.exp_add]
      congr 1
      rw [hx]; ring
    rw [hpow]
    calc κ2 * Real.exp t * (2 * Real.exp ((s0 : ℝ) * Real.log (2 * p)) * (2⁻¹ : ℝ) ^ m)
        ≤ κ2 * Real.exp t * (2 * Real.exp ((s0 : ℝ) * Real.log (2 * p)) * Real.exp (-x)) := by
          gcongr
      _ = 2 * κ2 * (Real.exp t * Real.exp ((s0 : ℝ) * Real.log (2 * p)) * Real.exp (-x)) := by ring
      _ = 2 * κ2 * Real.exp (-q) * Z := by rw [h0]; ring
  have e2 : cI * (n : ℝ) ^ (-(1 : ℝ) / 2) * Real.exp (-(1 + B / 2)) * Z ≤
      Real.exp (-(3 / 2) * t) * (Dm * cI * (n : ℝ) ^ (-(1 : ℝ) / 2) * Real.exp (-Λ)) := by
    have hnr : 0 < (n : ℝ) ^ (-(1 : ℝ) / 2) := Real.rpow_pos_of_pos (by linarith) _
    have h1 : Real.exp (-(3 / 2) * t) * Real.exp (-((s0 : ℝ) / 2 * q)) * Real.exp (-(t / 2 + 1 + B / 2))
        = Real.exp (-(1 + B / 2)) * Z := by
      rw [← Real.exp_add, ← Real.exp_add, hZ, ← Real.exp_add]
      congr 1; ring
    have h2 : Real.exp (-(t / 2 + 1 + B / 2)) ≤ Real.exp (-Λ) := Real.exp_le_exp.2 (by linarith)
    calc cI * (n : ℝ) ^ (-(1 : ℝ) / 2) * Real.exp (-(1 + B / 2)) * Z
        = cI * (n : ℝ) ^ (-(1 : ℝ) / 2) *
          (Real.exp (-(3 / 2) * t) * Real.exp (-((s0 : ℝ) / 2 * q)) * Real.exp (-(t / 2 + 1 + B / 2))) := by
          rw [h1]; ring
      _ ≤ cI * (n : ℝ) ^ (-(1 : ℝ) / 2) *
          (Real.exp (-(3 / 2) * t) * Dm * Real.exp (-Λ)) := by
          have hDm0 : 0 ≤ Dm := le_trans (Real.exp_pos _).le hDm
          have := Real.exp_pos (-(3 / 2) * t)
          gcongr
      _ = _ := by ring
  have e3 : 2 * κ2 * Real.exp (-q) ≤ cI * (n : ℝ) ^ (-(1 : ℝ) / 2) * Real.exp (-(1 + B / 2)) := by
    have hsq : Real.sqrt n * Real.sqrt n = n := Real.mul_self_sqrt (by linarith)
    have hsp : 0 < Real.sqrt n := Real.sqrt_pos.2 (by linarith)
    have hnr : (n : ℝ) ^ (-(1 : ℝ) / 2) = (Real.sqrt n)⁻¹ := by
      rw [show (-(1 : ℝ) / 2) = -(1 / 2) by ring, Real.rpow_neg (by linarith), ← Real.sqrt_eq_rpow]
    have hE : 0 < Real.exp (1 + B / 2) := Real.exp_pos _
    have hg' : 2 * κ2 * Real.exp (1 + B / 2) ≤ cI * Real.sqrt n := by
      have := mul_le_mul_of_nonneg_left hg hcI.le
      have h' : cI * (2 * (κ2 / cI) * Real.exp (1 + B / 2)) = 2 * κ2 * Real.exp (1 + B / 2) := by
        field_simp
      linarith
    rw [Real.exp_neg, Real.exp_neg, hqe, hnr]
    rw [show 2 * κ2 * ((n : ℝ) + 1)⁻¹ = 2 * κ2 / ((n : ℝ) + 1) by rw [div_eq_mul_inv],
      show cI * (Real.sqrt n)⁻¹ * (Real.exp (1 + B / 2))⁻¹ = cI / (Real.sqrt n * Real.exp (1 + B / 2)) by
        field_simp]
    rw [div_le_div_iff₀ (by linarith) (by positivity)]
    nlinarith [mul_le_mul_of_nonneg_left hg' hsp.le]
  calc κ2 * Real.exp t * (2 * (2 * (p : ℝ)) ^ s0 * (2⁻¹ : ℝ) ^ m)
      ≤ 2 * κ2 * Real.exp (-q) * Z := e1
    _ ≤ cI * (n : ℝ) ^ (-(1 : ℝ) / 2) * Real.exp (-(1 + B / 2)) * Z :=
        mul_le_mul_of_nonneg_right e3 hZpos.le
    _ ≤ _ := e2

end SmcBvs.LX
