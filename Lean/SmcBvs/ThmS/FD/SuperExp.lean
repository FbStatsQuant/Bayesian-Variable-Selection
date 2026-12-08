import SmcBvs.ThmS.FD.Super

/-!
# Theorem FD: Lemma C.6(b) (expectation of the superset sums) (W1, skeleton)

`THM2.md` Lemma C.6(b): `q_n ≤ min{½, c_q r_n}` and `E_e Υ_n^{>j₁} ≤ 2 K_{s₀,j₁} q_n^{j₁+1}`.
Route: the weights are deterministic; `χ²_J = εᵀ(P_{S₀∪J} − P_{S₀})ε` (`chiJ_eq`) with a symmetric idempotent of trace
`≤ |J|` (`projDiff_*`), so `chi_trunc` (C.1(b), `d = j`, `τ = τ_j ≥ j`) gives each term expectation at most its
weight times `(eC_A log n)^{j/2}`; `LX`-free counting by `lem_prior_e` (`C(p−s₀,j) w(s₀+j)/w(s₀) ≤ 2(j+1)^{s₀}2^{−j}`;
no `J` of size `j` if `s₀ + j > p`); then `Σ_{j>j₁} 2(j+1)^{s₀} q_n^j ≤ 2 q_n^{j₁+1} K_{s₀,j₁}` (`q_n ≤ ½`).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix

namespace SmcBvs
namespace TS

variable {n p : ℕ} {s0 : ℕ} {A M φ0 g0 c : ℝ} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ}

/-- `K_{s₀,j₁} = Σ_{i≥0} (j₁+2+i)^{s₀} 2^{−i}`. -/
def KS (s0 j1 : ℕ) : ℝ := ∑' i : ℕ, (((j1 + 2 + i : ℕ) : ℝ)) ^ s0 * (2 : ℝ)⁻¹ ^ i

theorem KS_summable (s0 j1 : ℕ) :
    Summable fun i : ℕ => (((j1 + 2 + i : ℕ) : ℝ)) ^ s0 * (2 : ℝ)⁻¹ ^ i := by
  have hr : ‖(2 : ℝ)⁻¹‖ < 1 := by
    rw [Real.norm_eq_abs, abs_of_pos (by norm_num)]; norm_num
  have hf := summable_pow_mul_geometric_of_norm_lt_one s0 hr
  have hg := (summable_nat_add_iff (j1 + 2)).mpr hf
  refine (hg.mul_left ((2 : ℝ) ^ (j1 + 2))).congr fun i => ?_
  have h2 : (2 : ℝ) ^ (j1 + 2) * (2 : ℝ)⁻¹ ^ (j1 + 2) = 1 := by
    rw [← mul_pow, mul_inv_cancel₀ two_ne_zero, one_pow]
  rw [show i + (j1 + 2) = j1 + 2 + i by omega]
  calc (2 : ℝ) ^ (j1 + 2) * ((((j1 + 2 + i : ℕ) : ℝ)) ^ s0 * (2 : ℝ)⁻¹ ^ (j1 + 2 + i))
      = (((j1 + 2 + i : ℕ) : ℝ)) ^ s0 * (2 : ℝ)⁻¹ ^ i *
          ((2 : ℝ) ^ (j1 + 2) * (2 : ℝ)⁻¹ ^ (j1 + 2)) := by rw [pow_add]; ring
    _ = _ := by rw [h2, mul_one]

theorem KS_nonneg (s0 j1 : ℕ) : 0 ≤ KS s0 j1 :=
  tsum_nonneg fun i => by positivity

/-- **Lemma C.6(b)**, first part: `q_n ≤ c_q r_n` (with `q_n ≤ ½` = `NCond.q`). -/
theorem qN_le_rN (hA : 1 ≤ A) (hg0 : 0 < g0) (h : NCond s0 A M φ0 g0 c n) :
    qN s0 A g0 n ≤ cqF A g0 * rN n := by
  have hnR : (16 : ℝ) ≤ n := by exact_mod_cast h.n16
  have hx : (0 : ℝ) < n := by linarith
  have hlog : 0 ≤ Real.log n := Real.log_natCast_nonneg n
  have hCA : 0 ≤ CAF A := by unfold CAF; linarith
  have hg : 0 ≤ 1 + 1 / g0 := add_nonneg zero_le_one (one_div_pos.mpr hg0).le
  have hK : 0 ≤ Real.exp 1 * CAF A * (1 + 1 / g0) :=
    mul_nonneg (mul_nonneg (Real.exp_pos 1).le hCA) hg
  have hb : 0 ≤ Real.exp 1 * CAF A * Real.log n / (4 * ((n : ℝ) + 1)) * (1 + 1 / g0) :=
    mul_nonneg (div_nonneg (mul_nonneg (mul_nonneg (Real.exp_pos 1).le hCA) hlog) (by positivity)) hg
  unfold qN cqF rN
  rw [← Real.sqrt_mul hK]
  apply Real.sqrt_le_sqrt
  have h1 := mul_le_mul_of_nonneg_left h.eps hb
  have h2 : Real.exp 1 * CAF A * Real.log n / (4 * ((n : ℝ) + 1)) * (1 + 1 / g0) * 4 ≤
      Real.exp 1 * CAF A * (1 + 1 / g0) * (Real.log n / n) := by
    rw [show Real.exp 1 * CAF A * Real.log n / (4 * ((n : ℝ) + 1)) * (1 + 1 / g0) * 4 =
      Real.exp 1 * CAF A * (1 + 1 / g0) * (Real.log n / ((n : ℝ) + 1)) by rw [← div_div]; ring]
    exact mul_le_mul_of_nonneg_left (div_le_div_of_nonneg_left hlog hx (by linarith)) hK
  linarith

/-- `(n+1)^{−j/2} g^{j/2} e^{jε} a^{j/2} = (2q)^j` for `q = √(a/(4(n+1)) g e^{2ε})`. -/
theorem fd_weight_eq {x g e a q : ℝ} (hx : 0 < x) (hg : 0 ≤ g) (ha : 0 ≤ a)
    (hq : q = Real.sqrt (a / (4 * x) * g * Real.exp (2 * e))) (j : ℕ) :
    x ^ (-(j : ℝ) / 2) * g ^ ((j : ℝ) / 2) * Real.exp (j * e) * a ^ ((j : ℝ) / 2) = (2 * q) ^ j := by
  have hE : 0 ≤ Real.exp (2 * e) := (Real.exp_pos _).le
  have hR : 0 ≤ a / (4 * x) * g * Real.exp (2 * e) :=
    mul_nonneg (mul_nonneg (div_nonneg ha (by positivity)) hg) hE
  have hq0 : 0 ≤ 2 * q := by rw [hq]; positivity
  have hxi : 0 ≤ x⁻¹ := inv_nonneg.mpr hx.le
  have key : x⁻¹ * g * Real.exp (2 * e) * a = (2 * q) ^ 2 := by
    rw [hq, mul_pow, Real.sq_sqrt hR]; ring
  rw [neg_div, Real.rpow_neg hx.le, ← Real.inv_rpow hx.le,
    show (j : ℝ) * e = 2 * e * ((j : ℝ) / 2) by ring, Real.exp_mul,
    ← Real.mul_rpow hxi hg, ← Real.mul_rpow (mul_nonneg hxi hg) hE,
    ← Real.mul_rpow (mul_nonneg (mul_nonneg hxi hg) hE) ha, key, fd_sq_rpow_half hq0]

open Classical in
/-- The prior count of C.6(b): `Σ_{J⊆[p]∖S₀, j₁<|J|≤m} (w(s₀+|J|)/w(s₀)) (2q)^{|J|} ≤ 2 K_{s₀,j₁} q^{j₁+1}`
for `0 ≤ q ≤ ½`, `|S₀| = s₀`. -/
theorem fd_prior_count {S0 : Finset (Fin p)} (hS0 : S0.card = s0) (j1 m : ℕ) {q : ℝ} (hq0 : 0 ≤ q)
    (hqh : q ≤ 1 / 2) :
    ∑ J ∈ (univ \ S0).powerset.filter (fun J => j1 < J.card ∧ J.card ≤ m),
        wPrior p (s0 + J.card) / wPrior p s0 * (2 * q) ^ J.card ≤ 2 * KS s0 j1 * q ^ (j1 + 1) := by
  have hs0p : s0 ≤ p := by
    have := Finset.card_le_univ S0; rw [Fintype.card_fin, hS0] at this; exact this
  set L := (univ \ S0).card with hLdef
  have hL : L = p - s0 := by
    rw [hLdef, Finset.card_univ_sdiff, Fintype.card_fin, hS0]
  have hpow := Finset.sum_powerset_apply_card (x := univ \ S0)
    (fun k => if j1 < k ∧ k ≤ m then wPrior p (s0 + k) / wPrior p s0 * (2 * q) ^ k else 0)
  beta_reduce at hpow
  rw [Finset.sum_filter, hpow, ← hLdef]
  have hq2 : q ≤ (2 : ℝ)⁻¹ := by norm_num; linarith
  let g : ℕ → ℝ := fun k => if j1 < k then 2 * ((k : ℝ) + 1) ^ s0 * q ^ k else 0
  have hg0 : ∀ k, 0 ≤ g k := fun k => by
    simp only [g]; split_ifs
    · exact mul_nonneg (by positivity) (pow_nonneg hq0 _)
    · exact le_rfl
  have step1 : ∑ k ∈ range (L + 1),
      L.choose k • (if j1 < k ∧ k ≤ m then wPrior p (s0 + k) / wPrior p s0 * (2 * q) ^ k else 0)
        ≤ ∑ k ∈ range (L + 1), g k := by
    refine Finset.sum_le_sum fun k hk => ?_
    have hkL : k ≤ L := Nat.lt_succ_iff.mp (Finset.mem_range.mp hk)
    by_cases hc : j1 < k ∧ k ≤ m
    · rw [if_pos hc, nsmul_eq_mul]
      simp only [g, if_pos hc.1]
      have hp := lem_prior_e (p := p) (s0 := s0) (j := k) (by omega) (by omega)
      rw [hL]
      calc ((p - s0).choose k : ℝ) * (wPrior p (s0 + k) / wPrior p s0 * (2 * q) ^ k)
          = ((p - s0).choose k : ℝ) * (wPrior p (s0 + k) / wPrior p s0) * (2 ^ k * q ^ k) := by
            rw [mul_pow]; ring
        _ ≤ (2 * ((k : ℝ) + 1) ^ s0 * (2 : ℝ)⁻¹ ^ k) * (2 ^ k * q ^ k) :=
            mul_le_mul_of_nonneg_right (hp.1.trans hp.2) (by positivity)
        _ = 2 * ((k : ℝ) + 1) ^ s0 * q ^ k * ((2 : ℝ)⁻¹ ^ k * 2 ^ k) := by ring
        _ = 2 * ((k : ℝ) + 1) ^ s0 * q ^ k := by
            rw [← mul_pow, inv_mul_cancel₀ two_ne_zero, one_pow, mul_one]
    · rw [if_neg hc, smul_zero]; exact hg0 k
  have step2 : ∑ k ∈ range (L + 1), g k ≤ ∑ k ∈ range (j1 + 1 + (L + 1)), g k :=
    Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono (by omega)) fun k _ _ => hg0 k
  have step3 : ∑ k ∈ range (j1 + 1 + (L + 1)), g k =
      ∑ i ∈ range (L + 1), 2 * ((((j1 + 2 + i : ℕ) : ℝ)) ^ s0 * q ^ (j1 + 1 + i)) := by
    rw [Finset.sum_range_add]
    have h0 : ∑ k ∈ range (j1 + 1), g k = 0 :=
      Finset.sum_eq_zero fun k hk => by
        have : ¬ j1 < k := by have := Finset.mem_range.mp hk; omega
        simp only [g, if_neg this]
    rw [h0, zero_add]
    refine Finset.sum_congr rfl fun i _ => ?_
    simp only [g, if_pos (show j1 < j1 + 1 + i by omega)]
    push_cast; ring
  have step4 : ∑ i ∈ range (L + 1), 2 * ((((j1 + 2 + i : ℕ) : ℝ)) ^ s0 * q ^ (j1 + 1 + i)) ≤
      2 * q ^ (j1 + 1) * ∑ i ∈ range (L + 1), (((j1 + 2 + i : ℕ) : ℝ)) ^ s0 * (2 : ℝ)⁻¹ ^ i := by
    rw [Finset.mul_sum]
    refine Finset.sum_le_sum fun i _ => ?_
    have hqi : q ^ i ≤ (2 : ℝ)⁻¹ ^ i := pow_le_pow_left₀ hq0 hq2 i
    have hc : (0 : ℝ) ≤ (((j1 + 2 + i : ℕ) : ℝ)) ^ s0 := by positivity
    calc 2 * ((((j1 + 2 + i : ℕ) : ℝ)) ^ s0 * q ^ (j1 + 1 + i))
        = 2 * q ^ (j1 + 1) * ((((j1 + 2 + i : ℕ) : ℝ)) ^ s0 * q ^ i) := by rw [pow_add]; ring
      _ ≤ 2 * q ^ (j1 + 1) * ((((j1 + 2 + i : ℕ) : ℝ)) ^ s0 * (2 : ℝ)⁻¹ ^ i) :=
          mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hqi hc) (by positivity)
  have step5 : ∑ i ∈ range (L + 1), (((j1 + 2 + i : ℕ) : ℝ)) ^ s0 * (2 : ℝ)⁻¹ ^ i ≤ KS s0 j1 :=
    (KS_summable s0 j1).sum_le_tsum _ fun i _ => by positivity
  have hq1 : 0 ≤ 2 * q ^ (j1 + 1) := by positivity
  calc _ ≤ ∑ k ∈ range (L + 1), g k := step1
    _ ≤ _ := step2
    _ = _ := step3
    _ ≤ _ := step4
    _ ≤ 2 * q ^ (j1 + 1) * KS s0 j1 := mul_le_mul_of_nonneg_left step5 hq1
    _ = 2 * KS s0 j1 * q ^ (j1 + 1) := by ring

/-- **Lemma C.6(b)**, second part: `E_e Υ_n^{>j₁} ≤ 2 K_{s₀,j₁} q_n^{j₁+1}`. -/
theorem ups_expect (h : FDHyp s0 A M φ0 g0 c n p X β) (j1 : ℕ) :
    ∫⁻ ε, ENNReal.ofReal (ups s0 A g0 X β ε j1) ∂(stdGaussPi n) ≤
      ENNReal.ofReal (2 * KS s0 j1 * qN s0 A g0 n ^ (j1 + 1)) := by
  classical
  have hn16 := h.nc.n16
  have hn3 : 3 ≤ n := by omega
  have hnR : (16 : ℝ) ≤ n := by exact_mod_cast hn16
  have hlog1 := fd_one_le_log hn3
  have hCA : 11 ≤ CAF A := by unfold CAF; linarith [h.hA]
  have hg : 0 ≤ 1 + 1 / g0 := add_nonneg zero_le_one (one_div_pos.mpr h.hg0).le
  have ha0 : 0 ≤ Real.exp 1 * CAF A * Real.log n :=
    mul_nonneg (mul_nonneg (Real.exp_pos 1).le (by linarith)) (by linarith)
  have hq0 : 0 ≤ qN s0 A g0 n := Real.sqrt_nonneg _
  set 𝒥 := (univ \ suppF β).powerset.filter (fun J => j1 < J.card ∧ J.card ≤ msharp n p s0)
    with h𝒥
  -- per-set weights and truncated exponentials
  have hw0 : ∀ J : Finset (Fin p), 0 ≤ wPrior p (s0 + J.card) / wPrior p s0 *
      ((n : ℝ) + 1) ^ (-(J.card : ℝ) / 2) * (1 + 1 / g0) ^ ((J.card : ℝ) / 2) *
      Real.exp (J.card * epsN s0 A n) := fun J =>
    mul_nonneg (mul_nonneg (mul_nonneg (div_nonneg (fd_wP_nonneg _ _) (fd_wP_nonneg _ _))
      (Real.rpow_nonneg (by positivity) _)) (Real.rpow_nonneg hg _)) (Real.exp_pos _).le
  have hf0 : ∀ (J : Finset (Fin p)) (ε : Fin n → ℝ),
      0 ≤ (if chiJ X β ε J ≤ tauJ A n J.card then Real.exp (chiJ X β ε J / 2) else 0) := by
    intro J ε; split_ifs
    · exact (Real.exp_pos _).le
    · exact le_rfl
  have hfE : ∀ J ∈ 𝒥, ∫⁻ ε, ENNReal.ofReal
      (if chiJ X β ε J ≤ tauJ A n J.card then Real.exp (chiJ X β ε J / 2) else 0) ∂(stdGaussPi n)
      ≤ ENNReal.ofReal ((Real.exp 1 * CAF A * Real.log n) ^ ((J.card : ℝ) / 2)) := by
    intro J hJ
    rw [h𝒥, Finset.mem_filter] at hJ
    have hJ1 : 1 ≤ J.card := by omega
    have hJ0 : (J.card : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
    obtain ⟨r, hr, hrJ⟩ := projDiff_trace (Xmat (DX X))
      (Finset.subset_union_left : suppF β ⊆ suppF β ∪ J)
    have hrJ' : r ≤ J.card := hrJ.trans (Finset.card_le_card fun x hx => by
      simp only [Finset.mem_sdiff, Finset.mem_union] at hx; tauto)
    have hjR : (0 : ℝ) ≤ J.card := Nat.cast_nonneg _
    have hτ : (J.card : ℝ) ≤ tauJ A n J.card := by
      unfold tauJ
      have h1 : (1 : ℝ) ≤ CAF A * Real.log n := by nlinarith
      have := mul_le_mul_of_nonneg_left h1 hjR
      linarith
    have hct := chi_trunc (projDiff_isHermitian (Xmat (DX X)) (suppF β) (suppF β ∪ J))
      (projDiff_idem (Xmat (DX X)) (Finset.subset_union_left : suppF β ⊆ suppF β ∪ J)) hr hrJ' hJ1 hτ
    have heq : Real.exp 1 * tauJ A n J.card / J.card = Real.exp 1 * CAF A * Real.log n := by
      unfold tauJ; rw [div_eq_iff hJ0]; ring
    rw [heq] at hct
    simp only [chiJ_eq]
    exact hct
  have hwa : ∀ J : Finset (Fin p), wPrior p (s0 + J.card) / wPrior p s0 *
      ((n : ℝ) + 1) ^ (-(J.card : ℝ) / 2) * (1 + 1 / g0) ^ ((J.card : ℝ) / 2) *
      Real.exp (J.card * epsN s0 A n) * (Real.exp 1 * CAF A * Real.log n) ^ ((J.card : ℝ) / 2) =
      wPrior p (s0 + J.card) / wPrior p s0 * (2 * qN s0 A g0 n) ^ J.card := by
    intro J
    rw [← fd_weight_eq (x := (n : ℝ) + 1) (g := 1 + 1 / g0) (e := epsN s0 A n)
      (a := Real.exp 1 * CAF A * Real.log n) (q := qN s0 A g0 n) (by positivity) hg ha0 rfl J.card]
    ring
  have hcount := fd_prior_count h.cl.card_S0 j1 (msharp n p s0) hq0 h.nc.q
  calc ∫⁻ ε, ENNReal.ofReal (ups s0 A g0 X β ε j1) ∂(stdGaussPi n)
      = ∫⁻ ε, ∑ J ∈ 𝒥, ENNReal.ofReal (wPrior p (s0 + J.card) / wPrior p s0 *
          ((n : ℝ) + 1) ^ (-(J.card : ℝ) / 2) * (1 + 1 / g0) ^ ((J.card : ℝ) / 2) *
          Real.exp (J.card * epsN s0 A n)) * ENNReal.ofReal
          (if chiJ X β ε J ≤ tauJ A n J.card then Real.exp (chiJ X β ε J / 2) else 0)
          ∂(stdGaussPi n) := by
        refine lintegral_congr fun ε => ?_
        unfold ups
        rw [ENNReal.ofReal_sum_of_nonneg fun J _ => mul_nonneg (hw0 J) (hf0 J ε)]
        exact Finset.sum_congr rfl fun J _ => ENNReal.ofReal_mul (hw0 J)
    _ = ∑ J ∈ 𝒥, ENNReal.ofReal (wPrior p (s0 + J.card) / wPrior p s0 *
          ((n : ℝ) + 1) ^ (-(J.card : ℝ) / 2) * (1 + 1 / g0) ^ ((J.card : ℝ) / 2) *
          Real.exp (J.card * epsN s0 A n)) * ∫⁻ ε, ENNReal.ofReal
          (if chiJ X β ε J ≤ tauJ A n J.card then Real.exp (chiJ X β ε J / 2) else 0)
          ∂(stdGaussPi n) := by
        rw [lintegral_finset_sum _ fun J _ =>
          ((fd_trunc_measurable X β J _).ennreal_ofReal).const_mul _]
        exact Finset.sum_congr rfl fun J _ =>
          lintegral_const_mul _ (fd_trunc_measurable X β J _).ennreal_ofReal
    _ ≤ ∑ J ∈ 𝒥, ENNReal.ofReal (wPrior p (s0 + J.card) / wPrior p s0 *
          ((n : ℝ) + 1) ^ (-(J.card : ℝ) / 2) * (1 + 1 / g0) ^ ((J.card : ℝ) / 2) *
          Real.exp (J.card * epsN s0 A n)) *
          ENNReal.ofReal ((Real.exp 1 * CAF A * Real.log n) ^ ((J.card : ℝ) / 2)) :=
        Finset.sum_le_sum fun J hJ => by gcongr; exact hfE J hJ
    _ = ENNReal.ofReal (∑ J ∈ 𝒥, wPrior p (s0 + J.card) / wPrior p s0 * (2 * qN s0 A g0 n) ^ J.card) := by
        rw [ENNReal.ofReal_sum_of_nonneg fun J _ =>
          mul_nonneg (div_nonneg (fd_wP_nonneg _ _) (fd_wP_nonneg _ _)) (by positivity)]
        refine Finset.sum_congr rfl fun J _ => ?_
        rw [← ENNReal.ofReal_mul (hw0 J), hwa J]
    _ ≤ ENNReal.ofReal (2 * KS s0 j1 * qN s0 A g0 n ^ (j1 + 1)) := ENNReal.ofReal_le_ofReal hcount

end TS
end SmcBvs
