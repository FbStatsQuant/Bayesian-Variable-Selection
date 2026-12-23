import SmcBvs.ThmS.FD.Frame

/-!
# Theorem FD: the threshold `n₀`

`A2_thm2.tex` Part C, "The threshold `n₀`": every `n ≥ n₀` satisfies `n ≥ max{5, M + 1}`, `δ_n ≤ ½`, `e^{2ε_n} ≤ 4`,
`ϱ_n ≤ ½` and `c log n ≤ 2n` (`NCond`, `Frame.lean`); each condition depends only on `(s₀, A, M, g₀, c, C_w)` and holds
for all large `n`. The only limit used is `(log n)^k/(n − 1) → 0` (`Real.tendsto_pow_log_div_mul_add_atTop`); every
condition is reduced to finitely many bounds `C (log n)^k ≤ n − 1`.

* `δ_n ≤ ½`: `2√(log n/N) ≤ ¼` and `[(3A+5)C_w+5](log n)²/N ≤ ¼`.
* `e^{2ε_n} ≤ 4`: `υ_n − 1 ≤ 2(2/N + δ_n)` for `0 ≤ δ_n ≤ ½` (`ups_sub_one_le`), so
  `2ε_n ≤ 4𝖡_A log n/N + 4𝖡_A √(log n/N) log n + 2𝖡_A[(3A+5)C_w+5](log n)³/N ≤ ¾ ≤ 1 < log 4`.
* `ϱ_n ≤ ½`: from `e^{2ε_n} ≤ 4` and `4e𝖡_A log n ≤ c_D N`.
-/

noncomputable section
open Filter Topology

namespace SmcBvs
namespace TS

variable {s0 : ℕ} {A M g0 c Cw : ℝ}

/-! ## Asymptotic helpers -/

/-- `(log m)^k ≤ η (m − 1)` and `m ≥ 16`, eventually. -/
theorem m_ev_pow (k : ℕ) {η : ℝ} (hη : 0 < η) :
    ∀ᶠ m : ℕ in atTop, 16 ≤ m ∧ Real.log m ^ k ≤ η * ((m : ℝ) - 1) := by
  have ht : Tendsto (fun x : ℝ => Real.log x ^ k / (1 * x + -1)) atTop (𝓝 0) :=
    Real.tendsto_pow_log_div_mul_add_atTop 1 (-1) k one_ne_zero
  have ht' := ht.comp tendsto_natCast_atTop_atTop
  filter_upwards [ht'.eventually (Iio_mem_nhds hη), eventually_ge_atTop 16] with m hm h16
  refine ⟨h16, ?_⟩
  have hm16 : (16 : ℝ) ≤ m := by exact_mod_cast h16
  have hm' : Real.log m ^ k / (1 * (m : ℝ) + -1) < η := hm
  have e : (1 : ℝ) * m + -1 = (m : ℝ) - 1 := by ring
  rw [e] at hm'
  have hN : (0 : ℝ) < (m : ℝ) - 1 := by linarith
  exact ((div_lt_iff₀ hN).1 hm').le

/-- `C (log m)^k ≤ m − 1` and `m ≥ 16`, eventually (`C > 0`). -/
theorem m_ev_powC (k : ℕ) {C : ℝ} (hC : 0 < C) :
    ∀ᶠ m : ℕ in atTop, 16 ≤ m ∧ C * Real.log m ^ k ≤ (m : ℝ) - 1 := by
  filter_upwards [m_ev_pow k (one_div_pos.2 hC)] with m hm
  refine ⟨hm.1, ?_⟩
  have h := mul_le_mul_of_nonneg_left hm.2 hC.le
  rwa [← mul_assoc, mul_one_div_cancel hC.ne', one_mul] at h

/-- `3 √(log m/(m−1)) ≤ r`, eventually. -/
theorem m_ev_sqrt {r : ℝ} (hr : 0 < r) :
    ∀ᶠ m : ℕ in atTop, 16 ≤ m ∧ 3 * Real.sqrt (Real.log m / ((m : ℝ) - 1)) ≤ r := by
  filter_upwards [m_ev_pow 1 (pow_pos (div_pos hr (by norm_num : (0 : ℝ) < 3)) 2)] with m hm
  obtain ⟨h16, h⟩ := hm
  refine ⟨h16, ?_⟩
  have hm16 : (16 : ℝ) ≤ m := by exact_mod_cast h16
  have hN : (0 : ℝ) < (m : ℝ) - 1 := by linarith
  rw [pow_one] at h
  have h' : Real.log m / ((m : ℝ) - 1) ≤ (r / 3) ^ 2 := by rw [div_le_iff₀ hN]; exact h
  have := Real.sqrt_le_sqrt h'
  rw [Real.sqrt_sq (div_pos hr (by norm_num : (0 : ℝ) < 3)).le] at this
  linarith

/-- `M + 1 ≤ m`, eventually. -/
theorem m_ev_nM (M : ℝ) : ∀ᶠ m : ℕ in atTop, M + 1 ≤ (m : ℝ) := by
  obtain ⟨N, hN⟩ := exists_nat_ge (M + 1)
  filter_upwards [eventually_ge_atTop N] with m hm
  exact hN.trans (by exact_mod_cast hm)

/-! ## Constants -/

/-- `K_δ = (3A + 5)C_w + 5 > 0`. -/
theorem m_K_pos (hA : 1 ≤ A) (hCw : 1 ≤ Cw) : 0 < (3 * A + 5) * Cw + 5 := by
  have := mul_pos (by linarith : (0 : ℝ) < 3 * A + 5) (by linarith : (0 : ℝ) < Cw)
  linarith

theorem m_Lstar_pos (hA : 1 ≤ A) : 0 < Lstar s0 A := by
  have h : 0 < 32 * ((s0 : ℝ) * (A + 1) + 2) := by
    have : 0 ≤ (s0 : ℝ) * (A + 1) := mul_nonneg (Nat.cast_nonneg _) (by linarith)
    linarith
  exact lt_of_lt_of_le h (le_max_right _ _)

theorem deltaN_nonneg (hA : 1 ≤ A) (hCw : 1 ≤ Cw) {m : ℕ} (hm : 2 ≤ m) : 0 ≤ deltaN A Cw m := by
  have hm2 : (2 : ℝ) ≤ m := by exact_mod_cast hm
  have hN : (0 : ℝ) < (m : ℝ) - 1 := by linarith
  have hK := m_K_pos hA hCw
  unfold deltaN
  exact add_nonneg (mul_nonneg (by norm_num) (Real.sqrt_nonneg _))
    (div_nonneg (mul_nonneg hK.le (sq_nonneg _)) hN.le)

/-- `υ_n − 1 ≤ 2(2/N + δ_n)` for `0 ≤ δ_n ≤ ½` (`a₀ = 0.01`). -/
theorem ups_sub_one_le {m : ℕ} (hm : 2 ≤ m) (hδ0 : 0 ≤ deltaN A Cw m) (hδ : deltaN A Cw m ≤ 1 / 2) :
    upsN A Cw m - 1 ≤ 2 * (2 / ((m : ℝ) - 1) + deltaN A Cw m) := by
  have hm2 : (2 : ℝ) ≤ m := by exact_mod_cast hm
  have hN : (0 : ℝ) < (m : ℝ) - 1 := by linarith
  have ha0 : a0 = 1 / 100 := by unfold a0; norm_num
  unfold upsN
  set δ := deltaN A Cw m with hδd
  set N : ℝ := (m : ℝ) - 1 with hNd
  have hden : 0 < N * (1 - δ) := mul_pos hN (by linarith)
  have hr : 2 / N * N = 2 := div_mul_cancel₀ 2 hN.ne'
  rw [sub_le_iff_le_add, div_le_iff₀ hden]
  have e : (2 * (2 / N + δ) + 1) * (N * (1 - δ)) =
      2 * (2 / N * N) * (1 - δ) + 2 * δ * N * (1 - δ) + N * (1 - δ) := by ring
  rw [e, hr]
  nlinarith [mul_nonneg (mul_nonneg hN.le hδ0) (show (0 : ℝ) ≤ 1 - 2 * δ by linarith)]

/-! ## The five conditions -/

theorem m_ev_delta (hA : 1 ≤ A) (hCw : 1 ≤ Cw) : ∀ᶠ m : ℕ in atTop, deltaN A Cw m ≤ 1 / 2 := by
  have hK := m_K_pos hA hCw
  filter_upwards [m_ev_sqrt (r := 1 / 4) (by norm_num),
    m_ev_powC 2 (C := 4 * ((3 * A + 5) * Cw + 5)) (mul_pos (by norm_num) hK)] with m hs hp
  obtain ⟨h16, hs⟩ := hs
  obtain ⟨_, hp⟩ := hp
  have hm16 : (16 : ℝ) ≤ m := by exact_mod_cast h16
  have hN : (0 : ℝ) < (m : ℝ) - 1 := by linarith
  have hsq0 := Real.sqrt_nonneg (Real.log m / ((m : ℝ) - 1))
  have h2 : ((3 * A + 5) * Cw + 5) * Real.log m ^ 2 / ((m : ℝ) - 1) ≤ 1 / 4 := by
    rw [div_le_iff₀ hN]
    linarith
  unfold deltaN
  linarith

/-- `2ε_m ≤ 1` from `δ_m ≤ ½` and three bounds on `log m`. -/
theorem m_eps_le {m : ℕ} (h16 : 16 ≤ m) (hA : 1 ≤ A) (hCw : 1 ≤ Cw) (hδ : deltaN A Cw m ≤ 1 / 2)
    (h1 : 16 * BA s0 A * Real.log m ^ 1 ≤ (m : ℝ) - 1)
    (h3 : (16 * BA s0 A) ^ 2 * Real.log m ^ 3 ≤ (m : ℝ) - 1)
    (h3' : 8 * BA s0 A * ((3 * A + 5) * Cw + 5) * Real.log m ^ 3 ≤ (m : ℝ) - 1) :
    2 * epsN s0 A Cw m ≤ 1 := by
  have hm16 : (16 : ℝ) ≤ m := by exact_mod_cast h16
  have hN : (0 : ℝ) < (m : ℝ) - 1 := by linarith
  have hL0 : 0 ≤ Real.log m := Real.log_nonneg (by linarith)
  have hB := BA_pos s0 hA
  have hδ0 := deltaN_nonneg hA hCw (by omega : 2 ≤ m)
  have hu := ups_sub_one_le (by omega : 2 ≤ m) hδ0 hδ
  rw [pow_one] at h1
  have hE : 2 * epsN s0 A Cw m = (upsN A Cw m - 1) * (BA s0 A * Real.log m) := by
    unfold epsN; ring
  have hdL : deltaN A Cw m * Real.log m = 2 * (Real.sqrt (Real.log m / ((m : ℝ) - 1)) * Real.log m) +
      ((3 * A + 5) * Cw + 5) * Real.log m ^ 3 / ((m : ℝ) - 1) := by
    unfold deltaN; ring
  set δ := deltaN A Cw m with hδd
  set L := Real.log m with hLd
  set N : ℝ := (m : ℝ) - 1 with hNd
  set K := (3 * A + 5) * Cw + 5 with hKd
  set B := BA s0 A with hBd
  -- the three pieces
  have ha : 16 * B * (L / N) ≤ 1 := by
    rw [mul_div_assoc', div_le_one hN]; exact h1
  have hb : 16 * B * (Real.sqrt (L / N) * L) ≤ 1 := by
    have e1 : Real.sqrt (L / N) * L = Real.sqrt (L ^ 3 / N) := by
      rw [show L ^ 3 / N = L / N * L ^ 2 by ring, Real.sqrt_mul (div_nonneg hL0 hN.le), Real.sqrt_sq hL0]
    have hx : (16 * B) ^ 2 * (L ^ 3 / N) ≤ 1 := by
      rw [mul_div_assoc', div_le_one hN]; exact h3
    have e2 : Real.sqrt ((16 * B) ^ 2 * (L ^ 3 / N)) = 16 * B * Real.sqrt (L ^ 3 / N) := by
      rw [Real.sqrt_mul (sq_nonneg _), Real.sqrt_sq (by linarith : (0 : ℝ) ≤ 16 * B)]
    have h4 := Real.sqrt_le_sqrt hx
    rw [e2, Real.sqrt_one] at h4
    rw [e1]; exact h4
  have hc : 8 * B * (K * L ^ 3 / N) ≤ 1 := by
    rw [mul_div_assoc', div_le_one hN]; linarith
  have hBL : 0 ≤ B * L := mul_nonneg hB.le hL0
  calc 2 * epsN s0 A Cw m = (upsN A Cw m - 1) * (B * L) := hE
    _ ≤ 2 * (2 / N + δ) * (B * L) := mul_le_mul_of_nonneg_right hu hBL
    _ = 4 * B * (L / N) + 2 * B * (δ * L) := by ring
    _ = 4 * B * (L / N) + 4 * B * (Real.sqrt (L / N) * L) + 2 * B * (K * L ^ 3 / N) := by
        rw [hdL]; ring
    _ ≤ 1 := by linarith

theorem m_ev_eps (hA : 1 ≤ A) (hCw : 1 ≤ Cw) :
    ∀ᶠ m : ℕ in atTop, Real.exp (2 * epsN s0 A Cw m) ≤ 4 := by
  have hB := BA_pos s0 hA
  have hK := m_K_pos hA hCw
  have e1 := m_ev_powC 1 (C := 16 * BA s0 A) (mul_pos (by norm_num) hB)
  have e3 := m_ev_powC 3 (C := (16 * BA s0 A) ^ 2) (pow_pos (mul_pos (by norm_num) hB) 2)
  have e3' := m_ev_powC 3 (C := 8 * BA s0 A * ((3 * A + 5) * Cw + 5))
    (mul_pos (mul_pos (by norm_num) hB) hK)
  filter_upwards [m_ev_delta hA hCw, e1, e3, e3'] with m hδ h1 h3 h3'
  have := m_eps_le h1.1 hA hCw hδ h1.2 h3.2 h3'.2
  exact (Real.exp_le_exp.2 this).trans (by linarith [Real.exp_one_lt_d9])

theorem m_ev_rho (hA : 1 ≤ A) (hg0 : 0 < g0) (hCw : 1 ≤ Cw) :
    ∀ᶠ m : ℕ in atTop, rhoN s0 A g0 Cw m ≤ 1 / 2 := by
  have hB := BA_pos s0 hA
  have hcD := cDF_pos hg0
  have he := Real.exp_pos 1
  have hC : 0 < 4 * Real.exp 1 * BA s0 A * (1 / cDF g0) :=
    mul_pos (mul_pos (mul_pos (by norm_num) he) hB) (one_div_pos.2 hcD)
  filter_upwards [m_ev_eps (s0 := s0) hA hCw, m_ev_powC 1 hC] with m hE h1
  obtain ⟨h16, h1⟩ := h1
  rw [pow_one] at h1
  have hm16 : (16 : ℝ) ≤ m := by exact_mod_cast h16
  have hL0 : 0 ≤ Real.log m := Real.log_nonneg (by linarith)
  set L := Real.log m with hLd
  set E := Real.exp (2 * epsN s0 A Cw m) with hEd
  set B := BA s0 A with hBd
  set D := cDF g0 with hDd
  -- `4 e B L ≤ c_D (m − 1)`
  have hkey : 4 * Real.exp 1 * B * L ≤ D * ((m : ℝ) - 1) := by
    have h2 := mul_le_mul_of_nonneg_left h1 hcD.le
    have e1 : D * (4 * Real.exp 1 * B * (1 / D) * L) = 4 * Real.exp 1 * B * L * (D * (1 / D)) := by ring
    rw [e1, mul_one_div_cancel hcD.ne', mul_one] at h2
    exact h2
  have hden : 0 < 4 * D * ((m : ℝ) + 1) := mul_pos (mul_pos (by norm_num) hcD) (by linarith)
  have hin : Real.exp 1 * B * L / (4 * D * ((m : ℝ) + 1)) * E ≤ 1 / 4 := by
    rw [div_mul_eq_mul_div, div_le_iff₀ hden]
    have h3 : Real.exp 1 * B * L * E ≤ Real.exp 1 * B * L * 4 :=
      mul_le_mul_of_nonneg_left hE (mul_nonneg (mul_nonneg he.le hB.le) hL0)
    have h4 : D * ((m : ℝ) - 1) ≤ D * ((m : ℝ) + 1) := mul_le_mul_of_nonneg_left (by linarith) hcD.le
    linarith
  have h14 : ((1 : ℝ) / 2) ^ 2 = 1 / 4 := by norm_num
  unfold rhoN
  rw [← hEd, ← hBd, ← hDd, ← hLd]
  calc Real.sqrt (Real.exp 1 * B * L / (4 * D * ((m : ℝ) + 1)) * E)
      ≤ Real.sqrt ((1 / 2) ^ 2) := Real.sqrt_le_sqrt (by rw [h14]; exact hin)
    _ = 1 / 2 := Real.sqrt_sq (by norm_num)

theorem m_ev_clog (hA : 1 ≤ A) (hc : Lstar s0 A < c) :
    ∀ᶠ m : ℕ in atTop, c * Real.log m ≤ 2 * (m : ℝ) := by
  have hc0 : 0 < c := (m_Lstar_pos hA).trans hc
  filter_upwards [m_ev_powC 1 hc0] with m hm
  obtain ⟨h16, h⟩ := hm
  rw [pow_one] at h
  have hm16 : (16 : ℝ) ≤ m := by exact_mod_cast h16
  linarith

/-- **All `n₀` conditions hold eventually.** -/
theorem m_ev_NCond (hA : 1 ≤ A) (hg0 : 0 < g0) (hCw : 1 ≤ Cw) (hc : Lstar s0 A < c) :
    ∀ᶠ m : ℕ in atTop, NCond s0 A M g0 c Cw m := by
  filter_upwards [eventually_ge_atTop 5, m_ev_nM M, m_ev_delta hA hCw, m_ev_eps (s0 := s0) hA hCw,
    m_ev_rho (s0 := s0) hA hg0 hCw, m_ev_clog hA hc] with m h5 hM h1 h2 h3 h4
  exact ⟨h5, hM, h1, h2, h3, h4⟩

/-- **The threshold `n₀`** (`SIGNATURES_R0R2.md` §3C): the `n₀` conditions hold for all `n ≥ n₀`, with `n₀`
depending only on `(s₀, A, M, g₀, c, C_w)`. -/
theorem exists_n0FD (s0 : ℕ) (_hs0 : 1 ≤ s0) {A M g0 c Cw : ℝ} (hA : 1 ≤ A) (_hM : 0 ≤ M) (hg0 : 0 < g0)
    (hCw : 1 ≤ Cw) (hc : Lstar s0 A < c) : ∃ n0 : ℕ, ∀ n, n0 ≤ n → NCond s0 A M g0 c Cw n := by
  obtain ⟨n0, hn0⟩ := Filter.eventually_atTop.1 (m_ev_NCond (s0 := s0) (M := M) hA hg0 hCw hc)
  exact ⟨n0, hn0⟩

end TS
end SmcBvs
