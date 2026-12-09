import SmcBvs.ThmS.FD.Frame

/-!
# Theorem FD: the threshold `n₀` (W11)

Each `n₀` condition of `NCond` (`THM2.md` "The threshold `n₀`") holds eventually in `n`, with constants depending only
on `(s₀, A, M, φ₀, g₀, c)`. The only limit used is `(log n)^k/(n − 1) → 0` (`Real.tendsto_pow_log_div_mul_add_atTop`);
every condition is reduced to finitely many bounds `(log n)^k ≤ η (n − 1)`. Assembled in `Main.exists_n0FD`.
-/

noncomputable section
open Filter Topology

namespace SmcBvs
namespace TS

variable {s0 : ℕ} {A M φ0 g0 c : ℝ}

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

theorem m_one_le_log {m : ℕ} (h16 : 16 ≤ m) : 1 ≤ Real.log m := by
  have hm : (16 : ℝ) ≤ m := by exact_mod_cast h16
  rw [Real.le_log_iff_exp_le (by linarith)]
  linarith [Real.exp_one_lt_d9]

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

theorem m_CA_pos (hA : 1 ≤ A) : 0 < CAF A := by unfold CAF; linarith

theorem m_Cm_pos (hA : 1 ≤ A) : 0 < CmF s0 A := by
  unfold CmF
  have hs : (0 : ℝ) ≤ s0 := Nat.cast_nonneg _
  have : 0 ≤ ((s0 : ℝ) * A + ((s0 : ℝ) + 2) / 2) / Real.log 2 :=
    div_nonneg (add_nonneg (mul_nonneg hs (by linarith)) (by positivity)) (Real.log_pos one_lt_two).le
  linarith

theorem m_ev_logN : ∀ᶠ m : ℕ in atTop, 4 * Real.log m ≤ (m : ℝ) - 1 := by
  filter_upwards [m_ev_pow 1 (by norm_num : (0 : ℝ) < 1 / 4)] with m hm
  obtain ⟨_, h⟩ := hm
  rw [pow_one] at h
  linarith

theorem m_ev_delta (hA : 1 ≤ A) : ∀ᶠ m : ℕ in atTop, deltaN s0 A m ≤ 1 / 2 := by
  have hK : 0 < CAF A * CmF s0 A := mul_pos (m_CA_pos hA) (m_Cm_pos hA)
  have hK' := hK.ne'
  have hCA' := (m_CA_pos hA).ne'
  have hCm' := (m_Cm_pos (s0 := s0) hA).ne'
  filter_upwards [m_ev_sqrt (r := 1 / 4) (by norm_num),
    m_ev_pow 2 (η := 1 / (4 * (CAF A * CmF s0 A))) (one_div_pos.2 (mul_pos (by norm_num) hK))] with m hs hp
  obtain ⟨h16, hs⟩ := hs
  obtain ⟨_, hp⟩ := hp
  have hm16 : (16 : ℝ) ≤ m := by exact_mod_cast h16
  have hN : (0 : ℝ) < (m : ℝ) - 1 := by linarith
  unfold deltaN
  have : CAF A * CmF s0 A * Real.log m ^ 2 / ((m : ℝ) - 1) ≤ 1 / 4 := by
    rw [div_le_iff₀ hN]
    calc CAF A * CmF s0 A * Real.log m ^ 2
        ≤ CAF A * CmF s0 A * (1 / (4 * (CAF A * CmF s0 A)) * ((m : ℝ) - 1)) :=
          mul_le_mul_of_nonneg_left hp hK.le
      _ = 1 / 4 * ((m : ℝ) - 1) := by field_simp
  linarith

theorem m_ev_floor (hφ0 : 0 < φ0) : ∀ᶠ m : ℕ in atTop, 1 ≤ ((m : ℝ) - 1) * φ0 ^ 2 := by
  filter_upwards [m_ev_pow 0 (pow_pos hφ0 2)] with m hm
  obtain ⟨_, h⟩ := hm
  rw [pow_zero, mul_comm] at h
  exact h

theorem m_ev_delta2 (hM : 0 ≤ M) : ∀ᶠ m : ℕ in atTop, delta2N M m ≤ 1 := by
  have hK : 0 < (12 * b0 + 8) * (M + 1) := mul_pos (by have := b0_pos; linarith) (by linarith)
  have hK' := hK.ne'
  have hb' : 12 * b0 + 8 ≠ 0 := by have := b0_pos; positivity
  have hM' : M + 1 ≠ 0 := by positivity
  filter_upwards [m_ev_sqrt (r := 1 / 2) (by norm_num),
    m_ev_pow 0 (η := 1 / (2 * ((12 * b0 + 8) * (M + 1)))) (one_div_pos.2 (mul_pos two_pos hK))] with m hs hp
  obtain ⟨h16, hs⟩ := hs
  obtain ⟨_, hp⟩ := hp
  rw [pow_zero] at hp
  have hm16 : (16 : ℝ) ≤ m := by exact_mod_cast h16
  have hN : (0 : ℝ) < (m : ℝ) - 1 := by linarith
  unfold delta2N
  have : (12 * b0 + 8) * (M + 1) / ((m : ℝ) - 1) ≤ 1 / 2 := by
    rw [div_le_iff₀ hN]
    calc (12 * b0 + 8) * (M + 1) = (12 * b0 + 8) * (M + 1) * 1 := by ring
      _ ≤ (12 * b0 + 8) * (M + 1) * (1 / (2 * ((12 * b0 + 8) * (M + 1))) * ((m : ℝ) - 1)) :=
          mul_le_mul_of_nonneg_left hp hK.le
      _ = 1 / 2 * ((m : ℝ) - 1) := by field_simp
  linarith

theorem m_ev_rho (hM : 0 ≤ M) (hφ0 : 0 < φ0) : ∀ᶠ m : ℕ in atTop, rhoN M φ0 m ≤ 1 := by
  have hK : 0 < 8 * (M + 1) := by linarith
  have hK' := hK.ne'
  have hφ2 : 0 < φ0 ^ 2 := pow_pos hφ0 2
  filter_upwards [m_ev_pow 0 (η := φ0 ^ 2 / (8 * (M + 1))) (div_pos hφ2 hK)] with m hm
  obtain ⟨h16, h⟩ := hm
  rw [pow_zero] at h
  have hm16 : (16 : ℝ) ≤ m := by exact_mod_cast h16
  have hN : (0 : ℝ) < (m : ℝ) - 1 := by linarith
  unfold rhoN
  rw [div_le_one (mul_pos hN hφ2)]
  calc 8 * (M + 1) = 8 * (M + 1) * 1 := by ring
    _ ≤ 8 * (M + 1) * (φ0 ^ 2 / (8 * (M + 1)) * ((m : ℝ) - 1)) := mul_le_mul_of_nonneg_left h hK.le
    _ = ((m : ℝ) - 1) * φ0 ^ 2 := by field_simp

theorem m_Lstar_pos (hs0 : 1 ≤ s0) (hA : 1 ≤ A) : 0 < Lstar s0 A := by
  have hs : (1 : ℝ) ≤ s0 := by exact_mod_cast hs0
  have h : 0 < 32 * ((s0 : ℝ) * (A + 1) + 2) := by
    have : 0 ≤ (s0 : ℝ) * (A + 1) := mul_nonneg (by linarith) (by linarith)
    linarith
  exact lt_of_lt_of_le h (le_max_right _ _)

theorem m_ev_sig (hs0 : 1 ≤ s0) (hA : 1 ≤ A) (hc : Lstar s0 A < c) :
    ∀ᶠ m : ℕ in atTop, Lstar s0 A ≤ (1 - 1 / (m : ℝ)) * c := by
  have hL := m_Lstar_pos hs0 hA
  have hc0 : 0 < c := hL.trans hc
  have hc' := hc0.ne'
  filter_upwards [m_ev_pow 0 (η := (c - Lstar s0 A) / c) (div_pos (by linarith) hc0)] with m hm
  obtain ⟨h16, h⟩ := hm
  rw [pow_zero] at h
  have hm16 : (16 : ℝ) ≤ m := by exact_mod_cast h16
  have hm0 : (0 : ℝ) < m := by linarith
  have h1 : c ≤ (c - Lstar s0 A) * ((m : ℝ) - 1) := by
    have := mul_le_mul_of_nonneg_left h hc0.le
    have e : c * ((c - Lstar s0 A) / c * ((m : ℝ) - 1)) = (c - Lstar s0 A) * ((m : ℝ) - 1) := by
      field_simp
    linarith
  have h2 : c / m ≤ c - Lstar s0 A := by
    rw [div_le_iff₀ hm0]; nlinarith
  have e : (1 - 1 / (m : ℝ)) * c = c - c / m := by ring
  linarith

theorem m_ev_prior (hA : 1 ≤ A) :
    ∀ᶠ m : ℕ in atTop, ((s0 : ℝ) * (A + 1) + 2) * Real.log m ≤ (m : ℝ) / 5 := by
  have hK : 0 < (s0 : ℝ) * (A + 1) + 2 := by
    have : 0 ≤ (s0 : ℝ) * (A + 1) := mul_nonneg (Nat.cast_nonneg _) (by linarith)
    linarith
  have hK' := hK.ne'
  filter_upwards [m_ev_pow 1 (η := 1 / (5 * ((s0 : ℝ) * (A + 1) + 2))) (one_div_pos.2 (mul_pos (by norm_num) hK))] with m hm
  obtain ⟨_, h⟩ := hm
  rw [pow_one] at h
  calc ((s0 : ℝ) * (A + 1) + 2) * Real.log m
      ≤ ((s0 : ℝ) * (A + 1) + 2) * (1 / (5 * ((s0 : ℝ) * (A + 1) + 2)) * ((m : ℝ) - 1)) :=
        mul_le_mul_of_nonneg_left h hK.le
    _ = ((m : ℝ) - 1) / 5 := by field_simp
    _ ≤ (m : ℝ) / 5 := by linarith

/-- The `ε_n` condition, deterministic part: `2ε_n ≤ 1` from `δ_n ≤ ½` and three bounds on `log m`. -/
theorem m_eps_le {m : ℕ} (h16 : 16 ≤ m) (hA : 1 ≤ A) (hδ : deltaN s0 A m ≤ 1 / 2)
    (h1 : Real.log m ≤ 1 / (6 * CAF A) * ((m : ℝ) - 1))
    (h3 : Real.log m ^ 3 ≤ (1 / (18 * CAF A)) ^ 2 * ((m : ℝ) - 1))
    (h3' : Real.log m ^ 3 ≤ 1 / (6 * CAF A ^ 2 * CmF s0 A) * ((m : ℝ) - 1)) :
    2 * epsN s0 A m ≤ 1 := by
  have hm16 : (16 : ℝ) ≤ m := by exact_mod_cast h16
  have hN : (0 : ℝ) < (m : ℝ) - 1 := by linarith
  have hL0 : 0 ≤ Real.log m := (m_one_le_log h16).trans' zero_le_one
  have hCA := m_CA_pos hA
  have hCm := m_Cm_pos (s0 := s0) hA
  have hCA' := hCA.ne'
  have hCm' := hCm.ne'
  have ha0 : a0 = 1 / 100 := by unfold a0; norm_num
  have hr0 : 0 ≤ (2 * a0 * m + 1) / ((m : ℝ) ^ 2 - 1) :=
    div_nonneg (by rw [ha0]; positivity) (by nlinarith)
  have hr : (2 * a0 * m + 1) / ((m : ℝ) ^ 2 - 1) ≤ 1 / ((m : ℝ) - 1) := by
    rw [div_le_div_iff₀ (by nlinarith) hN, ha0]
    nlinarith [mul_nonneg (by linarith : (0 : ℝ) ≤ m) hN.le]
  have hδ0 : 0 ≤ deltaN s0 A m := by
    unfold deltaN
    exact add_nonneg (mul_nonneg (by norm_num) (Real.sqrt_nonneg _))
      (div_nonneg (mul_nonneg (mul_nonneg hCA.le hCm.le) (sq_nonneg _)) hN.le)
  -- `r L ≤ 1/(6 C_A)`
  have hrL : (2 * a0 * m + 1) / ((m : ℝ) ^ 2 - 1) * Real.log m ≤ 1 / (6 * CAF A) := by
    have hLN : Real.log m / ((m : ℝ) - 1) ≤ 1 / (6 * CAF A) := by rw [div_le_iff₀ hN]; exact h1
    calc (2 * a0 * m + 1) / ((m : ℝ) ^ 2 - 1) * Real.log m ≤ 1 / ((m : ℝ) - 1) * Real.log m :=
          mul_le_mul_of_nonneg_right hr hL0
      _ = Real.log m / ((m : ℝ) - 1) := by ring
      _ ≤ 1 / (6 * CAF A) := hLN
  -- `√(L/N) L ≤ 1/(18 C_A)`
  have hsL : Real.sqrt (Real.log m / ((m : ℝ) - 1)) * Real.log m ≤ 1 / (18 * CAF A) := by
    have e : Real.sqrt (Real.log m / ((m : ℝ) - 1)) * Real.log m =
        Real.sqrt (Real.log m ^ 3 / ((m : ℝ) - 1)) := by
      rw [show Real.log m ^ 3 / ((m : ℝ) - 1) = Real.log m / ((m : ℝ) - 1) * Real.log m ^ 2 by ring,
        Real.sqrt_mul (div_nonneg hL0 hN.le), Real.sqrt_sq hL0]
    rw [e]
    calc Real.sqrt (Real.log m ^ 3 / ((m : ℝ) - 1)) ≤ Real.sqrt ((1 / (18 * CAF A)) ^ 2) :=
          Real.sqrt_le_sqrt (by rw [div_le_iff₀ hN]; exact h3)
      _ = 1 / (18 * CAF A) := Real.sqrt_sq (one_div_pos.2 (mul_pos (by norm_num) hCA)).le
  -- `C_A C_m L³/N ≤ 1/(6 C_A)`
  have hL3 : CAF A * CmF s0 A * Real.log m ^ 3 / ((m : ℝ) - 1) ≤ 1 / (6 * CAF A) := by
    rw [div_le_iff₀ hN]
    calc CAF A * CmF s0 A * Real.log m ^ 3
        ≤ CAF A * CmF s0 A * (1 / (6 * CAF A ^ 2 * CmF s0 A) * ((m : ℝ) - 1)) :=
          mul_le_mul_of_nonneg_left h3' (mul_pos hCA hCm).le
      _ = 1 / (6 * CAF A) * ((m : ℝ) - 1) := by field_simp
  set r := (2 * a0 * m + 1) / ((m : ℝ) ^ 2 - 1) with hrdef
  have key : (r + deltaN s0 A m) * Real.log m ≤ 1 / (2 * CAF A) := by
    have e : (r + deltaN s0 A m) * Real.log m = r * Real.log m +
        3 * (Real.sqrt (Real.log m / ((m : ℝ) - 1)) * Real.log m) +
        CAF A * CmF s0 A * Real.log m ^ 3 / ((m : ℝ) - 1) := by
      unfold deltaN; ring
    have e2 : 1 / (2 * CAF A) = 1 / (6 * CAF A) + 3 * (1 / (18 * CAF A)) + 1 / (6 * CAF A) := by
      field_simp
      ring
    rw [e, e2]
    linarith
  have hden : 0 < 1 - deltaN s0 A m := by linarith
  have hden' := hden.ne'
  have hu : upsN s0 A m - 1 ≤ 2 * (r + deltaN s0 A m) := by
    unfold upsN
    rw [← hrdef]
    have e : (1 + r) / (1 - deltaN s0 A m) - 1 = (r + deltaN s0 A m) / (1 - deltaN s0 A m) := by
      field_simp
      ring
    rw [e, div_le_iff₀ hden]
    nlinarith [mul_nonneg (add_nonneg hr0 hδ0) (show 0 ≤ (1 - deltaN s0 A m) - 1 / 2 by linarith)]
  calc 2 * epsN s0 A m = (upsN s0 A m - 1) * (CAF A * Real.log m) := by unfold epsN; ring
    _ ≤ 2 * (r + deltaN s0 A m) * (CAF A * Real.log m) :=
        mul_le_mul_of_nonneg_right hu (mul_nonneg hCA.le hL0)
    _ = 2 * CAF A * ((r + deltaN s0 A m) * Real.log m) := by ring
    _ ≤ 2 * CAF A * (1 / (2 * CAF A)) := mul_le_mul_of_nonneg_left key (by linarith)
    _ = 1 := by field_simp

theorem m_ev_eps (hA : 1 ≤ A) : ∀ᶠ m : ℕ in atTop, Real.exp (2 * epsN s0 A m) ≤ 4 := by
  have hCA := m_CA_pos hA
  have hCm := m_Cm_pos (s0 := s0) hA
  filter_upwards [m_ev_delta (s0 := s0) hA, m_ev_pow 1 (η := 1 / (6 * CAF A)) (one_div_pos.2 (mul_pos (by norm_num) hCA)),
    m_ev_pow 3 (η := (1 / (18 * CAF A)) ^ 2) (pow_pos (one_div_pos.2 (mul_pos (by norm_num) hCA)) 2),
    m_ev_pow 3 (η := 1 / (6 * CAF A ^ 2 * CmF s0 A))
      (one_div_pos.2 (mul_pos (mul_pos (by norm_num) (pow_pos hCA 2)) hCm))] with m hδ h1 h3 h3'
  obtain ⟨h16, h1⟩ := h1
  rw [pow_one] at h1
  have := m_eps_le h16 hA hδ h1 h3.2 h3'.2
  exact (Real.exp_le_exp.2 this).trans (by linarith [Real.exp_one_lt_d9])

/-- `K L E/(4(m+1)) ≤ 1/4` from `E ≤ 4` and `L ≤ (m−1)/(4K)`. -/
theorem m_q_alg {K L E x : ℝ} (hK : 0 < K) (hL : 0 ≤ L) (_hE0 : 0 ≤ E) (hE : E ≤ 4) (hx : 16 ≤ x)
    (h1 : L ≤ 1 / (4 * K) * (x - 1)) : K * L / (4 * (x + 1)) * E ≤ 1 / 4 := by
  have hK' := hK.ne'
  have hKL : K * L ≤ (x - 1) / 4 := by
    calc K * L ≤ K * (1 / (4 * K) * (x - 1)) := mul_le_mul_of_nonneg_left h1 hK.le
      _ = (x - 1) / 4 := by field_simp
  rw [div_mul_eq_mul_div, div_le_iff₀ (by linarith)]
  nlinarith [mul_nonneg (sub_nonneg.2 hE) (mul_nonneg hK.le hL)]

theorem m_ev_q (hA : 1 ≤ A) (hg0 : 0 < g0) : ∀ᶠ m : ℕ in atTop, qN s0 A g0 m ≤ 1 / 2 := by
  have hCA := m_CA_pos hA
  have hK : 0 < Real.exp 1 * CAF A * (1 + 1 / g0) :=
    mul_pos (mul_pos (Real.exp_pos 1) hCA) (add_pos one_pos (one_div_pos.2 hg0))
  filter_upwards [m_ev_eps (s0 := s0) hA,
    m_ev_pow 1 (η := 1 / (4 * (Real.exp 1 * CAF A * (1 + 1 / g0))))
      (one_div_pos.2 (mul_pos (by norm_num) hK))] with m he h1
  obtain ⟨h16, h1⟩ := h1
  rw [pow_one] at h1
  have hm16 : (16 : ℝ) ≤ m := by exact_mod_cast h16
  have hL0 : 0 ≤ Real.log m := (m_one_le_log h16).trans' zero_le_one
  have hin := m_q_alg hK hL0 (Real.exp_pos _).le he hm16 h1
  unfold qN
  have e : Real.exp 1 * CAF A * Real.log m / (4 * ((m : ℝ) + 1)) * (1 + 1 / g0) *
      Real.exp (2 * epsN s0 A m) = Real.exp 1 * CAF A * (1 + 1 / g0) * Real.log m / (4 * ((m : ℝ) + 1)) *
      Real.exp (2 * epsN s0 A m) := by ring
  rw [e]
  calc Real.sqrt (Real.exp 1 * CAF A * (1 + 1 / g0) * Real.log m / (4 * ((m : ℝ) + 1)) *
        Real.exp (2 * epsN s0 A m)) ≤ Real.sqrt ((1 / 2) ^ 2) := Real.sqrt_le_sqrt (by linarith)
    _ = 1 / 2 := Real.sqrt_sq (by norm_num)

/-- **All `n₀` conditions hold eventually.** -/
theorem m_ev_NCond (hs0 : 1 ≤ s0) (hA : 1 ≤ A) (hM : 0 ≤ M) (hφ0 : 0 < φ0) (hg0 : 0 < g0)
    (hc : Lstar s0 A < c) : ∀ᶠ m : ℕ in atTop, NCond s0 A M φ0 g0 c m := by
  filter_upwards [m_ev_pow 0 one_pos, m_ev_logN, m_ev_sqrt (r := 1) one_pos, m_ev_delta (s0 := s0) hA,
    m_ev_floor hφ0, m_ev_delta2 hM, m_ev_rho hM hφ0, m_ev_eps (s0 := s0) hA, m_ev_q (s0 := s0) hA hg0,
    m_ev_sig hs0 hA hc, m_ev_prior (s0 := s0) hA] with m h0 h1 h2 h3 h4 h5 h6 h7 h8 h9 h10
  exact ⟨h0.1, h1, h2.2, h3, h4, h5, h6, h7, h8, h9, h10⟩

end TS
end SmcBvs
