import SmcBvs.ThmS.FD.Super

/-!
# Theorem FD: Lemma `A2:supersums`, the expectation part

`A2_thm2.tex` Part C, Lemma `A2:supersums`: `ϱ_n ≤ min{½, c_ϱ r_n}` (`rhoN_le_rN`) and, for every integer `a ≥ 0`,
`E_e[1_H Ξ_{>a}] ≤ 2 e^{h̄} K_{s₀,a} ϱ_n^{a+1}` (`superset_expect_le`; `Ξ_{>a}` over the window `s₀ + |J| ≤ q`).

Route (`ups_expect`): the weights of `ups` are deterministic; `χ²_J = εᵀ(P_{S₀∪J} − P_{S₀})ε` (`chiJ_eq`) with a
symmetric idempotent of trace `≤ |J|` (`projDiff_*`), so `TS.chi_trunc` (Lemma `A2:chisq`(b), `d = j`, `τ = τ_j ≥ j`)
bounds each term's expectation by its weight times `(e𝖡_A log n)^{j/2}`; the weight algebra
`[c_D(n+1)]^{−j/2} e^{jε_n}(e𝖡_A log n)^{j/2} = (2ϱ_n)^j` (`fd_weight_eq`); the count
`C(p−s₀, j) w(s₀+j)/w(s₀) ≤ 2(j+1)^{s₀}2^{−j}` (`lem_prior_e`, `s₀ + j ≤ q ≤ p`); and
`Σ_{j>a} 2(j+1)^{s₀}ϱ_n^j ≤ 2K_{s₀,a}ϱ_n^{a+1}` for `ϱ_n ≤ ½` (`fd_prior_count`).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix

namespace SmcBvs
namespace TS

variable {n p : ℕ}

/-- `K_{s₀,a} = Σ_{i≥0} (a+2+i)^{s₀} 2^{−i}`. -/
def KS (s0 a : ℕ) : ℝ := ∑' i : ℕ, (((a + 2 + i : ℕ) : ℝ)) ^ s0 * (2 : ℝ)⁻¹ ^ i

theorem KS_summable (s0 a : ℕ) :
    Summable fun i : ℕ => (((a + 2 + i : ℕ) : ℝ)) ^ s0 * (2 : ℝ)⁻¹ ^ i := by
  have hr : ‖(2 : ℝ)⁻¹‖ < 1 := by
    rw [Real.norm_eq_abs, abs_of_pos (by norm_num)]; norm_num
  have hf := summable_pow_mul_geometric_of_norm_lt_one s0 hr
  have hg := (summable_nat_add_iff (a + 2)).mpr hf
  refine (hg.mul_left ((2 : ℝ) ^ (a + 2))).congr fun i => ?_
  have h2 : (2 : ℝ) ^ (a + 2) * (2 : ℝ)⁻¹ ^ (a + 2) = 1 := by
    rw [← mul_pow, mul_inv_cancel₀ two_ne_zero, one_pow]
  rw [show i + (a + 2) = a + 2 + i by omega]
  calc (2 : ℝ) ^ (a + 2) * ((((a + 2 + i : ℕ) : ℝ)) ^ s0 * (2 : ℝ)⁻¹ ^ (a + 2 + i))
      = (((a + 2 + i : ℕ) : ℝ)) ^ s0 * (2 : ℝ)⁻¹ ^ i *
          ((2 : ℝ) ^ (a + 2) * (2 : ℝ)⁻¹ ^ (a + 2)) := by rw [pow_add]; ring
    _ = _ := by rw [h2, mul_one]

theorem KS_nonneg (s0 a : ℕ) : 0 ≤ KS s0 a :=
  tsum_nonneg fun i => by positivity

variable {s0 : ℕ} {A M g0 c Cw : ℝ} {q : ℕ} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ}
  {Jc : Finset (Fin p)}

/-- **`ϱ_n ≤ min{½, c_ϱ r_n}`** (`A2:supersums`): `ϱ_n ≤ ½` is `NCond.rho`, and
`ϱ_n² = c_ϱ² r_n² (n/(n+1)) e^{2ε_n}/4 ≤ c_ϱ² r_n²` by `e^{2ε_n} ≤ 4` (`NCond.eps`). -/
theorem rhoN_le_rN (hA : 1 ≤ A) (hg0 : 0 < g0) (h : NCond s0 A M g0 c Cw n) :
    rhoN s0 A g0 Cw n ≤ min (1 / 2) (cRho s0 A g0 * rN n) := by
  refine le_min h.rho ?_
  have h5R : (5 : ℝ) ≤ n := by exact_mod_cast h.n5
  have hx : (0 : ℝ) < n := by linarith
  have hlog : 0 ≤ Real.log n := Real.log_natCast_nonneg n
  have hB := BA_pos s0 hA
  have hD := cDF_pos hg0
  have he := Real.exp_pos 1
  have ha : 0 ≤ Real.exp 1 * BA s0 A * Real.log n := mul_nonneg (mul_nonneg he.le hB.le) hlog
  have hK : 0 ≤ Real.exp 1 * BA s0 A / cDF g0 := div_nonneg (mul_nonneg he.le hB.le) hD.le
  have hden : 0 < 4 * cDF g0 * ((n : ℝ) + 1) := mul_pos (mul_pos (by norm_num) hD) (by linarith)
  unfold rhoN cRho rN
  rw [← Real.sqrt_mul hK]
  apply Real.sqrt_le_sqrt
  have h1 : Real.exp 1 * BA s0 A * Real.log n / (4 * cDF g0 * ((n : ℝ) + 1)) *
        Real.exp (2 * epsN s0 A Cw n) ≤
      Real.exp 1 * BA s0 A * Real.log n / (4 * cDF g0 * ((n : ℝ) + 1)) * 4 :=
    mul_le_mul_of_nonneg_left h.eps (div_nonneg ha hden.le)
  have h2 : Real.exp 1 * BA s0 A * Real.log n / (4 * cDF g0 * ((n : ℝ) + 1)) * 4 =
      Real.exp 1 * BA s0 A * Real.log n / (cDF g0 * ((n : ℝ) + 1)) := by
    rw [div_mul_eq_mul_div, show (4 : ℝ) * cDF g0 * ((n : ℝ) + 1) = 4 * (cDF g0 * ((n : ℝ) + 1)) by ring,
      mul_comm _ (4 : ℝ), mul_div_mul_left _ _ (four_ne_zero (α := ℝ))]
  have h3 : Real.exp 1 * BA s0 A * Real.log n / (cDF g0 * ((n : ℝ) + 1)) ≤
      Real.exp 1 * BA s0 A * Real.log n / (cDF g0 * (n : ℝ)) :=
    div_le_div_of_nonneg_left ha (mul_pos hD hx) (mul_le_mul_of_nonneg_left (by linarith) hD.le)
  have h4 : Real.exp 1 * BA s0 A * Real.log n / (cDF g0 * (n : ℝ)) =
      Real.exp 1 * BA s0 A / cDF g0 * (Real.log n / n) := by
    rw [div_mul_div_comm]
  linarith

/-- `x^{−j/2} e^{jε} a^{j/2} = (2ρ)^j` for `x = x₁x₂ > 0`, `ρ = √(a/(4x₁x₂) e^{2ε})`. -/
theorem fd_weight_eq {x1 x2 e a ρ : ℝ} (hx1 : 0 < x1) (hx2 : 0 < x2) (ha : 0 ≤ a)
    (hρ : ρ = Real.sqrt (a / (4 * x1 * x2) * Real.exp (2 * e))) (j : ℕ) :
    (x1 * x2) ^ (-(j : ℝ) / 2) * Real.exp (j * e) * a ^ ((j : ℝ) / 2) = (2 * ρ) ^ j := by
  have hx : 0 < x1 * x2 := mul_pos hx1 hx2
  have hE : 0 ≤ Real.exp (2 * e) := (Real.exp_pos _).le
  have h4 : 0 < 4 * x1 * x2 := mul_pos (mul_pos (by norm_num) hx1) hx2
  have hR : 0 ≤ a / (4 * x1 * x2) * Real.exp (2 * e) := mul_nonneg (div_nonneg ha h4.le) hE
  have hρ0 : 0 ≤ 2 * ρ := by rw [hρ]; positivity
  have hxi : 0 ≤ (x1 * x2)⁻¹ := inv_nonneg.mpr hx.le
  have key : (x1 * x2)⁻¹ * Real.exp (2 * e) * a = (2 * ρ) ^ 2 := by
    rw [hρ, mul_pow, Real.sq_sqrt hR]; ring
  rw [neg_div, Real.rpow_neg hx.le, ← Real.inv_rpow hx.le,
    show (j : ℝ) * e = 2 * e * ((j : ℝ) / 2) by ring, Real.exp_mul,
    ← Real.mul_rpow hxi hE, ← Real.mul_rpow (mul_nonneg hxi hE) ha, key, fd_sq_rpow_half hρ0]

open Classical in
/-- The prior count of `A2:supersums`: `Σ_{J⊆[p]∖S₀, a<|J|, s₀+|J|≤q} (w(s₀+|J|)/w(s₀)) (2ρ)^{|J|} ≤
2 K_{s₀,a} ρ^{a+1}` for `0 ≤ ρ ≤ ½`, `|S₀| = s₀` (`lem_prior_e`; no `J` of size `j` if `s₀ + j > p`). -/
theorem fd_prior_count {S0 : Finset (Fin p)} (hS0 : S0.card = s0) (a q : ℕ) {ρ : ℝ} (hq0 : 0 ≤ ρ)
    (hqh : ρ ≤ 1 / 2) :
    ∑ J ∈ (Finset.univ \ S0).powerset.filter (fun J => a < J.card ∧ s0 + J.card ≤ q),
        wPrior p (s0 + J.card) / wPrior p s0 * (2 * ρ) ^ J.card ≤ 2 * KS s0 a * ρ ^ (a + 1) := by
  have hs0p : s0 ≤ p := by
    have := Finset.card_le_univ S0; rw [Fintype.card_fin, hS0] at this; exact this
  set L := (Finset.univ \ S0).card with hLdef
  have hL : L = p - s0 := by
    rw [hLdef, Finset.card_univ_sdiff, Fintype.card_fin, hS0]
  have hpow := Finset.sum_powerset_apply_card (x := Finset.univ \ S0)
    (fun k => if a < k ∧ s0 + k ≤ q then wPrior p (s0 + k) / wPrior p s0 * (2 * ρ) ^ k else 0)
  beta_reduce at hpow
  rw [Finset.sum_filter, hpow, ← hLdef]
  have hq2 : ρ ≤ (2 : ℝ)⁻¹ := by norm_num; linarith
  let g : ℕ → ℝ := fun k => if a < k then 2 * ((k : ℝ) + 1) ^ s0 * ρ ^ k else 0
  have hg0 : ∀ k, 0 ≤ g k := fun k => by
    simp only [g]; split_ifs
    · exact mul_nonneg (by positivity) (pow_nonneg hq0 _)
    · exact le_rfl
  have step1 : ∑ k ∈ range (L + 1),
      L.choose k • (if a < k ∧ s0 + k ≤ q then wPrior p (s0 + k) / wPrior p s0 * (2 * ρ) ^ k else 0)
        ≤ ∑ k ∈ range (L + 1), g k := by
    refine Finset.sum_le_sum fun k hk => ?_
    have hkL : k ≤ L := Nat.lt_succ_iff.mp (Finset.mem_range.mp hk)
    by_cases hc : a < k ∧ s0 + k ≤ q
    · rw [if_pos hc, nsmul_eq_mul]
      simp only [g, if_pos hc.1]
      have hp := lem_prior_e (p := p) (s0 := s0) (j := k) (by omega) (by omega)
      rw [hL]
      calc ((p - s0).choose k : ℝ) * (wPrior p (s0 + k) / wPrior p s0 * (2 * ρ) ^ k)
          = ((p - s0).choose k : ℝ) * (wPrior p (s0 + k) / wPrior p s0) * (2 ^ k * ρ ^ k) := by
            rw [mul_pow]; ring
        _ ≤ (2 * ((k : ℝ) + 1) ^ s0 * (2 : ℝ)⁻¹ ^ k) * (2 ^ k * ρ ^ k) :=
            mul_le_mul_of_nonneg_right (hp.1.trans hp.2) (by positivity)
        _ = 2 * ((k : ℝ) + 1) ^ s0 * ρ ^ k * ((2 : ℝ)⁻¹ ^ k * 2 ^ k) := by ring
        _ = 2 * ((k : ℝ) + 1) ^ s0 * ρ ^ k := by
            rw [← mul_pow, inv_mul_cancel₀ two_ne_zero, one_pow, mul_one]
    · rw [if_neg hc, smul_zero]; exact hg0 k
  have step2 : ∑ k ∈ range (L + 1), g k ≤ ∑ k ∈ range (a + 1 + (L + 1)), g k :=
    Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono (by omega)) fun k _ _ => hg0 k
  have step3 : ∑ k ∈ range (a + 1 + (L + 1)), g k =
      ∑ i ∈ range (L + 1), 2 * ((((a + 2 + i : ℕ) : ℝ)) ^ s0 * ρ ^ (a + 1 + i)) := by
    rw [Finset.sum_range_add]
    have h0 : ∑ k ∈ range (a + 1), g k = 0 :=
      Finset.sum_eq_zero fun k hk => by
        have : ¬ a < k := by have := Finset.mem_range.mp hk; omega
        simp only [g, if_neg this]
    rw [h0, zero_add]
    refine Finset.sum_congr rfl fun i _ => ?_
    simp only [g, if_pos (show a < a + 1 + i by omega)]
    push_cast; ring
  have step4 : ∑ i ∈ range (L + 1), 2 * ((((a + 2 + i : ℕ) : ℝ)) ^ s0 * ρ ^ (a + 1 + i)) ≤
      2 * ρ ^ (a + 1) * ∑ i ∈ range (L + 1), (((a + 2 + i : ℕ) : ℝ)) ^ s0 * (2 : ℝ)⁻¹ ^ i := by
    rw [Finset.mul_sum]
    refine Finset.sum_le_sum fun i _ => ?_
    have hqi : ρ ^ i ≤ (2 : ℝ)⁻¹ ^ i := pow_le_pow_left₀ hq0 hq2 i
    have hc : (0 : ℝ) ≤ (((a + 2 + i : ℕ) : ℝ)) ^ s0 := by positivity
    calc 2 * ((((a + 2 + i : ℕ) : ℝ)) ^ s0 * ρ ^ (a + 1 + i))
        = 2 * ρ ^ (a + 1) * ((((a + 2 + i : ℕ) : ℝ)) ^ s0 * ρ ^ i) := by rw [pow_add]; ring
      _ ≤ 2 * ρ ^ (a + 1) * ((((a + 2 + i : ℕ) : ℝ)) ^ s0 * (2 : ℝ)⁻¹ ^ i) :=
          mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hqi hc) (by positivity)
  have step5 : ∑ i ∈ range (L + 1), (((a + 2 + i : ℕ) : ℝ)) ^ s0 * (2 : ℝ)⁻¹ ^ i ≤ KS s0 a :=
    (KS_summable s0 a).sum_le_tsum _ fun i _ => by positivity
  have hq1 : 0 ≤ 2 * ρ ^ (a + 1) := by positivity
  calc _ ≤ ∑ k ∈ range (L + 1), g k := step1
    _ ≤ _ := step2
    _ = _ := step3
    _ ≤ _ := step4
    _ ≤ 2 * ρ ^ (a + 1) * KS s0 a := mul_le_mul_of_nonneg_left step5 hq1
    _ = 2 * KS s0 a * ρ ^ (a + 1) := by ring

/-- **`A2:supersums`, expectation of `ups`**: `E_e ups(a) ≤ 2 K_{s₀,a} ϱ_n^{a+1}`. -/
theorem ups_expect (h : FDHyp s0 A M g0 c Cw n p q X β Jc) (a : ℕ) :
    ∫⁻ ε, ENNReal.ofReal (ups s0 A g0 Cw X β q ε a) ∂(stdGaussPi n) ≤
      ENNReal.ofReal (2 * KS s0 a * rhoN s0 A g0 Cw n ^ (a + 1)) := by
  have h5 : 5 ≤ n := h.nc.n5
  have h5R : (5 : ℝ) ≤ n := by exact_mod_cast h5
  have hL1 : 1 ≤ Real.log n := log_ge_one (by omega)
  have hB := BA_pos s0 h.hA
  have hB3 := fd_BA_ge_three s0 h.hA
  have hR : 0 < cDF g0 * ((n : ℝ) + 1) := mul_pos (cDF_pos h.hg0) (by linarith)
  have ha0 : 0 ≤ Real.exp 1 * BA s0 A * Real.log n :=
    mul_nonneg (mul_nonneg (Real.exp_pos 1).le hB.le) (by linarith)
  have hq0 : 0 ≤ rhoN s0 A g0 Cw n := Real.sqrt_nonneg _
  set 𝒥 := (Finset.univ \ suppF β).powerset.filter (fun J => a < J.card ∧ s0 + J.card ≤ q)
    with h𝒥
  -- per-set weights and truncated exponentials
  have hw0 : ∀ J : Finset (Fin p), 0 ≤ wPrior p (s0 + J.card) / wPrior p s0 *
      (cDF g0 * ((n : ℝ) + 1)) ^ (-(J.card : ℝ) / 2) * Real.exp (J.card * epsN s0 A Cw n) := fun J =>
    mul_nonneg (mul_nonneg (div_nonneg (fd_wP_nonneg _ _) (fd_wP_nonneg _ _))
      (Real.rpow_nonneg hR.le _)) (Real.exp_pos _).le
  have hf0 : ∀ (J : Finset (Fin p)) (ε : Fin n → ℝ),
      0 ≤ (if chiJ X β ε J ≤ tauJ s0 A n J.card then Real.exp (chiJ X β ε J / 2) else 0) := by
    intro J ε; split_ifs
    · exact (Real.exp_pos _).le
    · exact le_rfl
  have hfE : ∀ J ∈ 𝒥, ∫⁻ ε, ENNReal.ofReal
      (if chiJ X β ε J ≤ tauJ s0 A n J.card then Real.exp (chiJ X β ε J / 2) else 0) ∂(stdGaussPi n)
      ≤ ENNReal.ofReal ((Real.exp 1 * BA s0 A * Real.log n) ^ ((J.card : ℝ) / 2)) := by
    intro J hJ
    rw [h𝒥, Finset.mem_filter] at hJ
    have hJ1 : 1 ≤ J.card := by omega
    have hJ0 : (J.card : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
    obtain ⟨r, hr, hrJ⟩ := projDiff_trace (Xmat (DX X))
      (Finset.subset_union_left : suppF β ⊆ suppF β ∪ J)
    have hrJ' : r ≤ J.card := hrJ.trans (Finset.card_le_card fun x hx => by
      simp only [Finset.mem_sdiff, Finset.mem_union] at hx; tauto)
    have hjR : (0 : ℝ) ≤ J.card := Nat.cast_nonneg _
    have hτ : (J.card : ℝ) ≤ tauJ s0 A n J.card := by
      unfold tauJ
      have hBL : BA s0 A ≤ BA s0 A * Real.log n := le_mul_of_one_le_right hB.le hL1
      have h1 : (1 : ℝ) ≤ BA s0 A * Real.log n := by linarith
      have := mul_le_mul_of_nonneg_left h1 hjR
      linarith
    have hct := chi_trunc (projDiff_isHermitian (Xmat (DX X)) (suppF β) (suppF β ∪ J))
      (projDiff_idem (Xmat (DX X)) (Finset.subset_union_left : suppF β ⊆ suppF β ∪ J)) hr hrJ' hJ1 hτ
    have heq : Real.exp 1 * tauJ s0 A n J.card / J.card = Real.exp 1 * BA s0 A * Real.log n := by
      unfold tauJ; rw [div_eq_iff hJ0]; ring
    rw [heq] at hct
    simp only [chiJ_eq]
    exact hct
  have hwa : ∀ J : Finset (Fin p), wPrior p (s0 + J.card) / wPrior p s0 *
      (cDF g0 * ((n : ℝ) + 1)) ^ (-(J.card : ℝ) / 2) * Real.exp (J.card * epsN s0 A Cw n) *
      (Real.exp 1 * BA s0 A * Real.log n) ^ ((J.card : ℝ) / 2) =
      wPrior p (s0 + J.card) / wPrior p s0 * (2 * rhoN s0 A g0 Cw n) ^ J.card := by
    intro J
    rw [← fd_weight_eq (x1 := cDF g0) (x2 := (n : ℝ) + 1) (e := epsN s0 A Cw n)
      (a := Real.exp 1 * BA s0 A * Real.log n) (ρ := rhoN s0 A g0 Cw n) (cDF_pos h.hg0)
      (by linarith) ha0 rfl J.card]
    ring
  have hcount := fd_prior_count h.cl.card_S0 a q hq0 h.nc.rho
  calc ∫⁻ ε, ENNReal.ofReal (ups s0 A g0 Cw X β q ε a) ∂(stdGaussPi n)
      = ∫⁻ ε, ∑ J ∈ 𝒥, ENNReal.ofReal (wPrior p (s0 + J.card) / wPrior p s0 *
          (cDF g0 * ((n : ℝ) + 1)) ^ (-(J.card : ℝ) / 2) * Real.exp (J.card * epsN s0 A Cw n)) *
          ENNReal.ofReal
          (if chiJ X β ε J ≤ tauJ s0 A n J.card then Real.exp (chiJ X β ε J / 2) else 0)
          ∂(stdGaussPi n) := by
        refine lintegral_congr fun ε => ?_
        unfold ups
        rw [ENNReal.ofReal_sum_of_nonneg fun J _ => mul_nonneg (hw0 J) (hf0 J ε)]
        exact Finset.sum_congr rfl fun J _ => ENNReal.ofReal_mul (hw0 J)
    _ = ∑ J ∈ 𝒥, ENNReal.ofReal (wPrior p (s0 + J.card) / wPrior p s0 *
          (cDF g0 * ((n : ℝ) + 1)) ^ (-(J.card : ℝ) / 2) * Real.exp (J.card * epsN s0 A Cw n)) *
          ∫⁻ ε, ENNReal.ofReal
          (if chiJ X β ε J ≤ tauJ s0 A n J.card then Real.exp (chiJ X β ε J / 2) else 0)
          ∂(stdGaussPi n) := by
        rw [lintegral_finset_sum _ fun J _ =>
          ((fd_trunc_measurable X β J _).ennreal_ofReal).const_mul _]
        exact Finset.sum_congr rfl fun J _ =>
          lintegral_const_mul _ (fd_trunc_measurable X β J _).ennreal_ofReal
    _ ≤ ∑ J ∈ 𝒥, ENNReal.ofReal (wPrior p (s0 + J.card) / wPrior p s0 *
          (cDF g0 * ((n : ℝ) + 1)) ^ (-(J.card : ℝ) / 2) * Real.exp (J.card * epsN s0 A Cw n)) *
          ENNReal.ofReal ((Real.exp 1 * BA s0 A * Real.log n) ^ ((J.card : ℝ) / 2)) :=
        Finset.sum_le_sum fun J hJ => by gcongr; exact hfE J hJ
    _ = ENNReal.ofReal (∑ J ∈ 𝒥, wPrior p (s0 + J.card) / wPrior p s0 *
          (2 * rhoN s0 A g0 Cw n) ^ J.card) := by
        rw [ENNReal.ofReal_sum_of_nonneg fun J _ =>
          mul_nonneg (div_nonneg (fd_wP_nonneg _ _) (fd_wP_nonneg _ _))
            (pow_nonneg (mul_nonneg zero_le_two hq0) _)]
        refine Finset.sum_congr rfl fun J _ => ?_
        rw [← ENNReal.ofReal_mul (hw0 J), hwa J]
    _ ≤ ENNReal.ofReal (2 * KS s0 a * rhoN s0 A g0 Cw n ^ (a + 1)) :=
        ENNReal.ofReal_le_ofReal hcount

open Classical in
/-- **`A2:supersums`**: `E_e[1_H Ξ_{>a}] ≤ 2 e^{h̄} K_{s₀,a} ϱ_n^{a+1}` for every integer `a ≥ 0`
(`Ξ_{>a}` over the window `s₀ + |J| ≤ q`; pointwise `superset_sum_le` on `H`, then `ups_expect`). -/
theorem superset_expect_le (h : FDHyp s0 A M g0 c Cw n p q X β Jc) (a : ℕ) :
    ∫⁻ ε, ENNReal.ofReal (if Good A n X q ε then
        ∑ J ∈ (Finset.univ \ suppF β).powerset.filter (fun J => a < J.card ∧ s0 + J.card ≤ q),
          lr X β ε (suppF β ∪ J) (suppF β) else 0) ∂(stdGaussPi n) ≤
      ENNReal.ofReal (2 * Real.exp (hBar M g0) * KS s0 a * rhoN s0 A g0 Cw n ^ (a + 1)) := by
  have hc0 : 0 ≤ Real.exp (hBar M g0) := (Real.exp_pos _).le
  have hpt : ∀ ε : Fin n → ℝ, ENNReal.ofReal (if Good A n X q ε then
        ∑ J ∈ (Finset.univ \ suppF β).powerset.filter (fun J => a < J.card ∧ s0 + J.card ≤ q),
          lr X β ε (suppF β ∪ J) (suppF β) else 0) ≤
      ENNReal.ofReal (Real.exp (hBar M g0)) * ENNReal.ofReal (ups s0 A g0 Cw X β q ε a) := by
    intro ε
    rw [← ENNReal.ofReal_mul hc0]
    apply ENNReal.ofReal_le_ofReal
    split_ifs with hG
    · exact superset_sum_le h hG a
    · exact mul_nonneg hc0 (ups_nonneg h.hg0 a ε)
  calc _ ≤ ∫⁻ ε, ENNReal.ofReal (Real.exp (hBar M g0)) *
          ENNReal.ofReal (ups s0 A g0 Cw X β q ε a) ∂(stdGaussPi n) := lintegral_mono hpt
    _ = ENNReal.ofReal (Real.exp (hBar M g0)) *
          ∫⁻ ε, ENNReal.ofReal (ups s0 A g0 Cw X β q ε a) ∂(stdGaussPi n) :=
        lintegral_const_mul _ (ups_measurable a).ennreal_ofReal
    _ ≤ ENNReal.ofReal (Real.exp (hBar M g0)) *
          ENNReal.ofReal (2 * KS s0 a * rhoN s0 A g0 Cw n ^ (a + 1)) := by
        gcongr; exact ups_expect h a
    _ = ENNReal.ofReal (2 * Real.exp (hBar M g0) * KS s0 a * rhoN s0 A g0 Cw n ^ (a + 1)) := by
        rw [← ENNReal.ofReal_mul hc0]; congr 1; ring

end TS
end SmcBvs
