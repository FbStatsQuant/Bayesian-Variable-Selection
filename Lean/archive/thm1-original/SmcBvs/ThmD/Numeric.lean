import SmcBvs.Design.B2

/-!
# Numerical thresholds for the Theorem 1 assembly (`PROOF.md` §3.3, §6 Step 5, Lemma D-1.2)

Three explicit onsets, each a pure real-analysis statement:

* `exists_window_onset`: for every `M` there is `N` with `M log n ≤ √n` for `n ≥ N` (the onset `n_M` of `PROOF.md`
  §3.3; this replaces the monotonicity of `√u/log u` (D-1.2) by the direct bound `log n ≤ 4 n^{1/4}`);
* `exists_onset_six`: `6 n^{-c M} ≤ 1` for `n ≥ N` and `M ≥ 1` (the `⌈6^{1/c_H}⌉` of Step 5);
* `exists_onset_design`: `10 n^A e^{-c₂ n/L⁴} ≤ n^{-c M}` whenever `M log n ≤ √n` and `n ≥ N` (the `n_R` of Step 5).
-/

noncomputable section

namespace SmcBvs

/-- `log n ≤ 4 n^{1/4}`-type bound: for `x ≥ 1`, `log x ≤ 4 x^{1/4}`. -/
lemma log_le_four_rpow {x : ℝ} (hx : 1 ≤ x) : Real.log x ≤ 4 * x ^ ((1 : ℝ) / 4) := by
  have hx0 : 0 < x := by linarith
  have h := Real.log_le_sub_one_of_pos (Real.rpow_pos_of_pos hx0 ((1 : ℝ) / 4))
  rw [Real.log_rpow hx0] at h
  linarith

lemma exists_window_onset (M : ℝ) :
    ∃ N : ℕ, 3 ≤ N ∧ ∀ n : ℕ, N ≤ n → M * Real.log n ≤ Real.sqrt n := by
  set R : ℝ := 4 * max M 1 with hR
  have hR1 : 1 ≤ R := by have := le_max_right M 1; rw [hR]; linarith
  refine ⟨⌈R ^ 4⌉₊ + 3, by omega, fun n hn => ?_⟩
  have hN1 : (1 : ℝ) ≤ n := by exact_mod_cast (by omega : 1 ≤ n)
  have hN0 : (0 : ℝ) ≤ n := by linarith
  set r : ℝ := (n : ℝ) ^ ((1 : ℝ) / 4) with hr
  have hr1 : 1 ≤ r := Real.one_le_rpow hN1 (by norm_num)
  have hr4 : r ^ 4 = n := by
    rw [hr, ← Real.rpow_natCast, ← Real.rpow_mul hN0]; norm_num
  have hrR : R ≤ r := by
    have h1 : R ^ 4 ≤ n := by
      have := Nat.le_ceil (R ^ 4)
      have h2 : (⌈R ^ 4⌉₊ : ℝ) ≤ n := by exact_mod_cast (by omega : ⌈R ^ 4⌉₊ ≤ n)
      linarith
    rw [← hr4] at h1
    exact le_of_pow_le_pow_left₀ (by norm_num) (by linarith) h1
  have hsq : Real.sqrt n = r ^ 2 := by
    rw [show (n : ℝ) = (r ^ 2) ^ 2 by rw [← hr4]; ring]
    exact Real.sqrt_sq (by positivity)
  have hlog : Real.log n ≤ 4 * r := log_le_four_rpow hN1
  have hlog0 : 0 ≤ Real.log n := Real.log_nonneg hN1
  have hM : M ≤ max M 1 := le_max_left _ _
  have hM0 : 0 ≤ max M 1 := by linarith [le_max_right M 1]
  calc M * Real.log n ≤ max M 1 * Real.log n := mul_le_mul_of_nonneg_right hM hlog0
    _ ≤ max M 1 * (4 * r) := mul_le_mul_of_nonneg_left hlog hM0
    _ = R * r := by rw [hR]; ring
    _ ≤ r * r := mul_le_mul_of_nonneg_right hrR (by linarith)
    _ = Real.sqrt n := by rw [hsq]; ring

lemma exists_onset_six {c : ℝ} (hc : 0 < c) :
    ∃ N : ℕ, ∀ n : ℕ, N ≤ n → ∀ M : ℝ, 1 ≤ M → 6 * (n : ℝ) ^ (-(c * M)) ≤ 1 := by
  refine ⟨⌈(6 : ℝ) ^ (1 / c)⌉₊ + 1, fun n hn M hM => ?_⟩
  have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast (by omega : 1 ≤ n)
  have hn0 : (0 : ℝ) < n := by linarith
  have h6 : (6 : ℝ) ^ (1 / c) ≤ n := by
    have := Nat.le_ceil ((6 : ℝ) ^ (1 / c))
    have h2 : (⌈(6 : ℝ) ^ (1 / c)⌉₊ : ℝ) ≤ n := by exact_mod_cast (by omega : ⌈(6 : ℝ) ^ (1 / c)⌉₊ ≤ n)
    linarith
  have h1 : (6 : ℝ) ≤ (n : ℝ) ^ c := by
    have := Real.rpow_le_rpow (by positivity) h6 hc.le
    rwa [← Real.rpow_mul (by norm_num), one_div, inv_mul_cancel₀ hc.ne', Real.rpow_one] at this
  have h2 : (n : ℝ) ^ c ≤ (n : ℝ) ^ (c * M) := by
    apply Real.rpow_le_rpow_of_exponent_le hn1
    nlinarith
  rw [Real.rpow_neg hn0.le]
  have h3 : (6 : ℝ) ≤ (n : ℝ) ^ (c * M) := h1.trans h2
  have h4 : 0 < (n : ℝ) ^ (c * M) := Real.rpow_pos_of_pos hn0 _
  rw [← div_eq_mul_inv, div_le_one h4]
  exact h3

lemma exists_onset_design {c A L : ℝ} (hc : 0 < c) (hA : 0 ≤ A) (hL : 0 < L) :
    ∃ N : ℕ, ∀ n : ℕ, N ≤ n → ∀ M : ℝ, M * Real.log n ≤ Real.sqrt n →
      10 * (n : ℝ) ^ A * Real.exp (-(c2 * n / L ^ 4)) ≤ (n : ℝ) ^ (-(c * M)) := by
  have hc2 : 0 < c2 := by unfold c2; norm_num
  set R : ℝ := (4 * A + c + 4) * L ^ 4 / c2 with hR
  have hR0 : 0 ≤ R := by rw [hR]; positivity
  refine ⟨⌈R ^ 2⌉₊ + 1, fun n hn M hM => ?_⟩
  have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast (by omega : 1 ≤ n)
  have hn0 : (0 : ℝ) < n := by linarith
  have hsn : R ≤ Real.sqrt n := by
    apply Real.le_sqrt_of_sq_le
    have := Nat.le_ceil (R ^ 2)
    have h2 : (⌈R ^ 2⌉₊ : ℝ) ≤ n := by exact_mod_cast (by omega : ⌈R ^ 2⌉₊ ≤ n)
    linarith
  have hs1 : 1 ≤ Real.sqrt n := by rw [Real.one_le_sqrt]; exact hn1
  have hlog : Real.log n ≤ 2 * Real.sqrt n := by
    have h := Real.log_le_sub_one_of_pos (Real.sqrt_pos.2 hn0)
    rw [Real.log_sqrt hn0.le] at h
    linarith
  -- exponent inequality
  have hex : 4 + A * Real.log n + c * Real.sqrt n ≤ c2 * n / L ^ 4 := by
    have hL4 : 0 < L ^ 4 := by positivity
    rw [le_div_iff₀ hL4]
    have h1 : A * Real.log n ≤ A * (2 * Real.sqrt n) := mul_le_mul_of_nonneg_left hlog hA
    have h2 : R * c2 ≤ Real.sqrt n * c2 := mul_le_mul_of_nonneg_right hsn hc2.le
    have h3 : R * c2 = (4 * A + c + 4) * L ^ 4 := by rw [hR]; field_simp
    have h4 : (4 + A * Real.log n + c * Real.sqrt n) ≤ (4 * A + c + 4) * Real.sqrt n := by nlinarith
    calc (4 + A * Real.log n + c * Real.sqrt n) * L ^ 4 ≤ (4 * A + c + 4) * Real.sqrt n * L ^ 4 :=
          mul_le_mul_of_nonneg_right h4 hL4.le
      _ = Real.sqrt n * ((4 * A + c + 4) * L ^ 4) := by ring
      _ = Real.sqrt n * (R * c2) := by rw [h3]
      _ ≤ Real.sqrt n * (Real.sqrt n * c2) := mul_le_mul_of_nonneg_left h2 (by linarith)
      _ = c2 * (Real.sqrt n * Real.sqrt n) := by ring
      _ = c2 * n := by rw [Real.mul_self_sqrt hn0.le]
  have hcM : c * M * Real.log n ≤ c * Real.sqrt n := by
    rw [mul_assoc]; exact mul_le_mul_of_nonneg_left hM hc.le
  have h10 : (10 : ℝ) ≤ Real.exp 4 := by
    have h1 : (2 : ℝ) ≤ Real.exp 1 := by linarith [Real.add_one_le_exp (1 : ℝ)]
    have : Real.exp 4 = Real.exp 1 ^ 4 := by rw [← Real.exp_nat_mul]; norm_num
    rw [this]; nlinarith [sq_nonneg (Real.exp 1 ^ 2 - 4), pow_le_pow_left₀ (by norm_num) h1 4]
  have hnA : (n : ℝ) ^ A = Real.exp (A * Real.log n) := by
    rw [Real.rpow_def_of_pos hn0]; ring_nf
  have hnc : (n : ℝ) ^ (-(c * M)) = Real.exp (-(c * M * Real.log n)) := by
    rw [Real.rpow_def_of_pos hn0]; ring_nf
  rw [hnA, hnc]
  calc 10 * Real.exp (A * Real.log n) * Real.exp (-(c2 * n / L ^ 4))
      ≤ Real.exp 4 * Real.exp (A * Real.log n) * Real.exp (-(c2 * n / L ^ 4)) := by
        gcongr
    _ = Real.exp (4 + A * Real.log n + -(c2 * n / L ^ 4)) := by rw [← Real.exp_add, ← Real.exp_add]
    _ ≤ Real.exp (-(c * M * Real.log n)) := by
        apply Real.exp_le_exp.2
        nlinarith

end SmcBvs
