import SmcBvs.ThmS.FD.Assembly
import SmcBvs.ThmS.FD.Threshold

/-!
# Theorem FD (`A2_thm2.tex` Part C, Proposition `A2:FD`): the expectations and `thmFD`

Proof of Proposition `A2:FD`, paragraph *Expectations*. The response is a.s. non-constant (`D1.const_y_null`), so the
pointwise bounds of `Assembly.lean` hold a.e.:
`Z ≤ 1_H π(𝓛) + 1_{Hᶜ} + (underTerm + e^{h̄} ups(0))` (for `Z^(iv)` the last summand only enlarges the bound). The
first term is integrated by the testing bound (`sizes_expect_le`, `≤ (2^{s₀+1}κ²/c_den) n^{−1/2}`), the second is
`P_e(Hᶜ) ≤ 3/n` (`good_bad_le`), the third by `A2:supersums` (`ups_expect`, `ϱ_n ≤ min{½, c_ϱ r_n}`,
`rhoN_le_rN`) and, for the `ups(j₀)` term, `(2p)^{s₀}(n+1)^{s₀/2} r_n^{j₀+1} ≤ 2^{3s₀/2} (log n)^{(j₀+1)/2}/n ≤
2^{3s₀/2} j₀^{j₀/2} r_n` (`u_C_le`, `under_tail_expect`, `m_logtail`; `(j₀+1)/2 ≥ s₀(A+½)+1`). With
`n^{−2}, n^{−1}, n^{−1/2} ≤ r_n` every term is a constant times `r_n`; the constant (`CFDc`) depends only on
`(s₀, A, M, g₀)`. The threshold is `n_FD = n₀` (`exists_n0FD`, `Threshold.lean`).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix

namespace SmcBvs
namespace TS

/-! ## Helpers -/

section Helpers

variable {n p : ℕ}

theorem m_inv_sqrt_le_rN (hn : 3 ≤ n) : 1 / Real.sqrt n ≤ rN n := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hl := log_ge_one hn
  unfold rN
  calc 1 / Real.sqrt n = Real.sqrt ((n : ℝ)⁻¹) := by rw [Real.sqrt_inv, one_div]
    _ ≤ Real.sqrt (Real.log n / n) :=
        Real.sqrt_le_sqrt (by rw [inv_eq_one_div]; exact div_le_div_of_nonneg_right hl hn0.le)

theorem m_inv_le_rN (hn : 3 ≤ n) : 1 / (n : ℝ) ≤ rN n := by
  have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast (by omega : 1 ≤ n)
  have hs : Real.sqrt n ≤ n := Real.sqrt_le_iff.2 ⟨by linarith, by nlinarith⟩
  exact (one_div_le_one_div_of_le (Real.sqrt_pos.2 (by linarith)) hs).trans (m_inv_sqrt_le_rN hn)

theorem m_inv_sq_le_rN (hn : 3 ≤ n) : 1 / (n : ℝ) ^ 2 ≤ rN n := by
  have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast (by omega : 1 ≤ n)
  exact (one_div_le_one_div_of_le (by linarith) (by nlinarith)).trans (m_inv_le_rN hn)

/-- `n^{−1/2} ≤ r_n`. -/
theorem m_rpow_half_le_rN (hn : 3 ≤ n) : (n : ℝ) ^ (-(1 : ℝ) / 2) ≤ rN n := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  rw [neg_div, Real.rpow_neg hn0.le, ← Real.sqrt_eq_rpow, ← one_div]
  exact m_inv_sqrt_le_rN hn

/-- `(log n)^{(j+1)/2}/n ≤ j^{j/2} r_n` (from `log n ≤ j n^{1/j}`). -/
theorem m_logtail (hn : 3 ≤ n) {j : ℕ} (hj : 1 ≤ j) :
    Real.log n ^ (((j : ℝ) + 1) / 2) / n ≤ (j : ℝ) ^ ((j : ℝ) / 2) * rN n := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hL0 : 0 < Real.log n := lt_of_lt_of_le one_pos (log_ge_one hn)
  have hj0 : (0 : ℝ) < j := by exact_mod_cast hj
  have hjne : (j : ℝ) ≠ 0 := hj0.ne'
  have hlog : Real.log n ≤ j * (n : ℝ) ^ (1 / (j : ℝ)) := by
    have h := Real.log_le_rpow_div hn0.le (one_div_pos.2 hj0)
    have e : (n : ℝ) ^ (1 / (j : ℝ)) / (1 / (j : ℝ)) = j * (n : ℝ) ^ (1 / (j : ℝ)) := by
      field_simp
    rwa [e] at h
  have hpow : Real.log n ^ ((j : ℝ) / 2) ≤ (j : ℝ) ^ ((j : ℝ) / 2) * Real.sqrt n := by
    calc Real.log n ^ ((j : ℝ) / 2) ≤ (j * (n : ℝ) ^ (1 / (j : ℝ))) ^ ((j : ℝ) / 2) :=
          Real.rpow_le_rpow hL0.le hlog (by positivity)
      _ = (j : ℝ) ^ ((j : ℝ) / 2) * Real.sqrt n := by
          rw [Real.mul_rpow hj0.le (by positivity), ← Real.rpow_mul hn0.le, Real.sqrt_eq_rpow]
          congr 2
          field_simp
  have hsplit : Real.log n ^ (((j : ℝ) + 1) / 2) =
      Real.sqrt (Real.log n) * Real.log n ^ ((j : ℝ) / 2) := by
    rw [Real.sqrt_eq_rpow, ← Real.rpow_add hL0]
    congr 1
    ring
  have hrN : rN n = Real.sqrt (Real.log n) / Real.sqrt n := by
    unfold rN; rw [Real.sqrt_div hL0.le]
  rw [hsplit, hrN, div_le_iff₀ hn0]
  calc Real.sqrt (Real.log n) * Real.log n ^ ((j : ℝ) / 2)
      ≤ Real.sqrt (Real.log n) * ((j : ℝ) ^ ((j : ℝ) / 2) * Real.sqrt n) :=
        mul_le_mul_of_nonneg_left hpow (Real.sqrt_nonneg _)
    _ = (j : ℝ) ^ ((j : ℝ) / 2) * Real.sqrt (Real.log n) * ((n : ℝ) / Real.sqrt n) := by
        rw [Real.div_sqrt]; ring
    _ = (j : ℝ) ^ ((j : ℝ) / 2) * (Real.sqrt (Real.log n) / Real.sqrt n) * n := by ring

/-- The response is a.s. non-constant. -/
theorem m_ae_nonconst (hn : 2 ≤ n) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) :
    ∀ᵐ ε ∂(stdGaussPi n), ¬ IsConstVec (yraw (noiseData X β ε)) := by
  rw [ae_iff]
  simpa only [not_not] using D1.const_y_null hn X β

/-- `∫ (k₁ + k₂U + k₃V) = k₁ + k₂ ∫U + k₃ ∫V` for measurable `U, V ≥ 0` and a probability measure. -/
theorem m_lin3 {μ : Measure (Fin n → ℝ)} [IsProbabilityMeasure μ] {U V : (Fin n → ℝ) → ℝ}
    (hU : Measurable U) (hV : Measurable V) (hU0 : ∀ x, 0 ≤ U x) (hV0 : ∀ x, 0 ≤ V x)
    (k1 k2 k3 : ℝ) (h1 : 0 ≤ k1) (h2 : 0 ≤ k2) (h3 : 0 ≤ k3) :
    ∫⁻ x, ENNReal.ofReal (k1 + k2 * U x + k3 * V x) ∂μ =
      ENNReal.ofReal k1 + ENNReal.ofReal k2 * ∫⁻ x, ENNReal.ofReal (U x) ∂μ +
        ENNReal.ofReal k3 * ∫⁻ x, ENNReal.ofReal (V x) ∂μ := by
  have e : ∀ x, ENNReal.ofReal (k1 + k2 * U x + k3 * V x) =
      (ENNReal.ofReal k1 + ENNReal.ofReal k2 * ENNReal.ofReal (U x)) +
        ENNReal.ofReal k3 * ENNReal.ofReal (V x) := fun x => by
    rw [ENNReal.ofReal_add (add_nonneg h1 (mul_nonneg h2 (hU0 x))) (mul_nonneg h3 (hV0 x)),
      ENNReal.ofReal_add h1 (mul_nonneg h2 (hU0 x)), ENNReal.ofReal_mul h2, ENNReal.ofReal_mul h3]
  simp_rw [e]
  rw [lintegral_add_right _ (hV.ennreal_ofReal.const_mul _), lintegral_add_left measurable_const,
    lintegral_const, measure_univ, mul_one, lintegral_const_mul _ hU.ennreal_ofReal,
    lintegral_const_mul _ hV.ennreal_ofReal]

/-- Integrating a three-term pointwise bound, the first term possibly non-measurable. -/
theorem m_assemble {Z P G H : (Fin n → ℝ) → ℝ}
    (hZ : ∀ᵐ ε ∂(stdGaussPi n), Z ε ≤ P ε + G ε + H ε)
    (hP : ∀ ε, 0 ≤ P ε) (hG : ∀ ε, 0 ≤ G ε) (hH : ∀ ε, 0 ≤ H ε)
    (hGm : Measurable G) (hHm : Measurable H) {x y z : ℝ} (hx0 : 0 ≤ x) (hy0 : 0 ≤ y) (hz0 : 0 ≤ z)
    (hx : ∫⁻ ε, ENNReal.ofReal (P ε) ∂(stdGaussPi n) ≤ ENNReal.ofReal x)
    (hy : ∫⁻ ε, ENNReal.ofReal (G ε) ∂(stdGaussPi n) ≤ ENNReal.ofReal y)
    (hz : ∫⁻ ε, ENNReal.ofReal (H ε) ∂(stdGaussPi n) ≤ ENNReal.ofReal z) :
    ∫⁻ ε, ENNReal.ofReal (Z ε) ∂(stdGaussPi n) ≤ ENNReal.ofReal (x + y + z) := by
  calc ∫⁻ ε, ENNReal.ofReal (Z ε) ∂(stdGaussPi n)
      ≤ ∫⁻ ε, (ENNReal.ofReal (P ε) + ENNReal.ofReal (G ε)) + ENNReal.ofReal (H ε) ∂(stdGaussPi n) := by
        refine lintegral_mono_ae (hZ.mono fun ε hε => ?_)
        rw [← ENNReal.ofReal_add (hP ε) (hG ε),
          ← ENNReal.ofReal_add (add_nonneg (hP ε) (hG ε)) (hH ε)]
        exact ENNReal.ofReal_le_ofReal hε
    _ = (∫⁻ ε, ENNReal.ofReal (P ε) ∂(stdGaussPi n) + ∫⁻ ε, ENNReal.ofReal (G ε) ∂(stdGaussPi n)) +
          ∫⁻ ε, ENNReal.ofReal (H ε) ∂(stdGaussPi n) := by
        rw [lintegral_add_right' _ hHm.ennreal_ofReal.aemeasurable,
          lintegral_add_right' _ hGm.ennreal_ofReal.aemeasurable]
    _ ≤ (ENNReal.ofReal x + ENNReal.ofReal y) + ENNReal.ofReal z := add_le_add (add_le_add hx hy) hz
    _ = ENNReal.ofReal (x + y + z) := by
        rw [← ENNReal.ofReal_add hx0 hy0, ← ENNReal.ofReal_add (add_nonneg hx0 hy0) hz0]

variable {s0 : ℕ} {A M g0 c Cw : ℝ} {q : ℕ} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ}
  {Jc : Finset (Fin p)}

open Classical in
/-- `E 1_{Hᶜ} ≤ 3/n` (`good_bad_le`). -/
theorem m_bad_le (h : FDHyp s0 A M g0 c Cw n p q X β Jc) :
    ∫⁻ ε, ENNReal.ofReal (if Good A n X q ε then 0 else 1) ∂(stdGaussPi n) ≤
      ENNReal.ofReal (3 / n) := by
  have hn3 : 3 ≤ n := by have := h.nc.n5; omega
  have hm : MeasurableSet {ε : Fin n → ℝ | ¬ Good A n X q ε} := (measurableSet_good A n X q).compl
  have e : (fun ε => ENNReal.ofReal (if Good A n X q ε then 0 else 1)) =
      {ε : Fin n → ℝ | ¬ Good A n X q ε}.indicator 1 := by
    funext ε
    by_cases hG : Good A n X q ε <;> simp [Set.indicator, hG]
  rw [e, lintegral_indicator_one hm]
  exact good_bad_le hn3 h.hA (by have := h.hp; omega) h.hpA X q

/-- `(2p)^{s₀}(n+1)^{s₀/2} ≤ 2^{3s₀/2} n^{As₀ + s₀/2}` for `p ≤ n^A`. -/
theorem u_C_le (h : FDHyp s0 A M g0 c Cw n p q X β Jc) :
    (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) ≤
      (2 : ℝ) ^ (3 * (s0 : ℝ) / 2) * (n : ℝ) ^ (A * s0 + (s0 : ℝ) / 2) := by
  have hnR : (5 : ℝ) ≤ n := by exact_mod_cast h.nc.n5
  have hn0 : (0 : ℝ) < n := by linarith
  have h1 : (2 * (p : ℝ)) ^ s0 ≤ (2 : ℝ) ^ (s0 : ℝ) * (n : ℝ) ^ (A * s0) := by
    rw [Real.rpow_natCast, Real.rpow_mul_natCast hn0.le, ← mul_pow]
    exact pow_le_pow_left₀ (by positivity) (by linarith [h.hpA]) s0
  have h2 : ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) ≤ (2 : ℝ) ^ ((s0 : ℝ) / 2) * (n : ℝ) ^ ((s0 : ℝ) / 2) := by
    rw [← Real.mul_rpow (by norm_num) hn0.le]
    exact Real.rpow_le_rpow (by positivity) (by linarith) (by positivity)
  have e2 : (2 : ℝ) ^ (3 * (s0 : ℝ) / 2) = (2 : ℝ) ^ (s0 : ℝ) * (2 : ℝ) ^ ((s0 : ℝ) / 2) := by
    rw [← Real.rpow_add (by norm_num)]; congr 1; ring
  have en : (n : ℝ) ^ (A * s0 + (s0 : ℝ) / 2) = (n : ℝ) ^ (A * s0) * (n : ℝ) ^ ((s0 : ℝ) / 2) :=
    Real.rpow_add hn0 _ _
  rw [e2, en]
  calc (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2)
      ≤ ((2 : ℝ) ^ (s0 : ℝ) * (n : ℝ) ^ (A * s0)) *
          ((2 : ℝ) ^ ((s0 : ℝ) / 2) * (n : ℝ) ^ ((s0 : ℝ) / 2)) :=
        mul_le_mul h1 h2 (by positivity) (by positivity)
    _ = _ := by ring

/-- Expectation of the tail term:
`E_e[(2p)^{s₀}(n+1)^{s₀/2} ups(j₀)] ≤ 2K_{s₀,j₀} 2^{3s₀/2} c_ϱ^{j₀+1} (log n)^{(j₀+1)/2} / n`. -/
theorem under_tail_expect (h : FDHyp s0 A M g0 c Cw n p q X β Jc) :
    ∫⁻ ε, ENNReal.ofReal ((2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) *
        ups s0 A g0 Cw X β q ε (j0sel A s0)) ∂(stdGaussPi n) ≤
      ENNReal.ofReal (2 * KS s0 (j0sel A s0) * (2 : ℝ) ^ (3 * (s0 : ℝ) / 2) *
        cRho s0 A g0 ^ (j0sel A s0 + 1) * Real.log n ^ (((j0sel A s0 : ℝ) + 1) / 2) / n) := by
  have hnR : (5 : ℝ) ≤ n := by exact_mod_cast h.nc.n5
  have hn0 : (0 : ℝ) < n := by linarith
  have hC0 : 0 ≤ (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) := by positivity
  simp_rw [ENNReal.ofReal_mul hC0]
  rw [lintegral_const_mul _ (ups_measurable (s0 := s0) (A := A) (g0 := g0) (Cw := Cw) (X := X)
    (β := β) (q := q) (j0sel A s0)).ennreal_ofReal]
  refine (mul_le_mul_of_nonneg_left (ups_expect h (j0sel A s0)) zero_le).trans ?_
  rw [← ENNReal.ofReal_mul hC0]
  apply ENNReal.ofReal_le_ofReal
  -- the real inequality
  set m : ℕ := j0sel A s0 + 1 with hm
  have hlog0 : 0 ≤ Real.log n := Real.log_natCast_nonneg n
  have hK : 0 ≤ 2 * KS s0 (j0sel A s0) := mul_nonneg (by norm_num) (KS_nonneg _ _)
  have hcq : 0 ≤ cRho s0 A g0 := Real.sqrt_nonneg _
  have hq0 : 0 ≤ rhoN s0 A g0 Cw n := Real.sqrt_nonneg _
  have hq : rhoN s0 A g0 Cw n ≤ cRho s0 A g0 * rN n :=
    (rhoN_le_rN h.hA h.hg0 h.nc).trans (min_le_right _ _)
  have hmR : ((m : ℕ) : ℝ) = (j0sel A s0 : ℝ) + 1 := by rw [hm, Nat.cast_add, Nat.cast_one]
  -- `ϱ^m ≤ c_ϱ^m (log n)^{m/2} / n^{m/2}`
  have hrN : rN n ^ m = Real.log n ^ (((j0sel A s0 : ℝ) + 1) / 2) /
      (n : ℝ) ^ (((j0sel A s0 : ℝ) + 1) / 2) := by
    unfold rN
    rw [← fd_sq_rpow_half (Real.sqrt_nonneg _) m, Real.sq_sqrt (div_nonneg hlog0 hn0.le),
      Real.div_rpow hlog0 hn0.le, hmR]
  have hqb : rhoN s0 A g0 Cw n ^ m ≤ cRho s0 A g0 ^ m *
      (Real.log n ^ (((j0sel A s0 : ℝ) + 1) / 2) / (n : ℝ) ^ (((j0sel A s0 : ℝ) + 1) / 2)) := by
    rw [← hrN, ← mul_pow]
    exact pow_le_pow_left₀ hq0 hq m
  -- `n^{As₀ + s₀/2} / n^{m/2} ≤ 1/n`
  have hexp : A * s0 + (s0 : ℝ) / 2 + 1 ≤ ((j0sel A s0 : ℝ) + 1) / 2 := by
    have hc := Nat.le_ceil ((2 * A + 1) * (s0 : ℝ))
    have : (j0sel A s0 : ℝ) = (⌈(2 * A + 1) * (s0 : ℝ)⌉₊ : ℝ) + 1 := by
      unfold j0sel; rw [Nat.cast_add, Nat.cast_one]
    rw [this]
    linarith
  have hnb : (n : ℝ) ^ (A * s0 + (s0 : ℝ) / 2) / (n : ℝ) ^ (((j0sel A s0 : ℝ) + 1) / 2) ≤ 1 / n := by
    rw [div_le_div_iff₀ (Real.rpow_pos_of_pos hn0 _) hn0, one_mul, ← Real.rpow_add_one hn0.ne']
    exact Real.rpow_le_rpow_of_exponent_le (by linarith) hexp
  have hCb := u_C_le h
  calc (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) *
        (2 * KS s0 (j0sel A s0) * rhoN s0 A g0 Cw n ^ m)
      ≤ ((2 : ℝ) ^ (3 * (s0 : ℝ) / 2) * (n : ℝ) ^ (A * s0 + (s0 : ℝ) / 2)) *
        (2 * KS s0 (j0sel A s0) * (cRho s0 A g0 ^ m *
          (Real.log n ^ (((j0sel A s0 : ℝ) + 1) / 2) /
            (n : ℝ) ^ (((j0sel A s0 : ℝ) + 1) / 2)))) :=
        mul_le_mul hCb (mul_le_mul_of_nonneg_left hqb hK) (mul_nonneg hK (pow_nonneg hq0 _))
          (by positivity)
    _ = 2 * KS s0 (j0sel A s0) * (2 : ℝ) ^ (3 * (s0 : ℝ) / 2) * cRho s0 A g0 ^ m *
          Real.log n ^ (((j0sel A s0 : ℝ) + 1) / 2) *
          ((n : ℝ) ^ (A * s0 + (s0 : ℝ) / 2) / (n : ℝ) ^ (((j0sel A s0 : ℝ) + 1) / 2)) := by ring
    _ ≤ 2 * KS s0 (j0sel A s0) * (2 : ℝ) ^ (3 * (s0 : ℝ) / 2) * cRho s0 A g0 ^ m *
          Real.log n ^ (((j0sel A s0 : ℝ) + 1) / 2) * (1 / n) :=
        mul_le_mul_of_nonneg_left hnb (mul_nonneg (mul_nonneg (mul_nonneg hK (by positivity))
          (pow_nonneg hcq _)) (Real.rpow_nonneg hlog0 _))
    _ = _ := by ring

/-- The constant of the underfitting and superset terms: `E[a·underTerm + b·ups(0)] ≤ KH·r_n`. -/
def KH (s0 : ℕ) (A M g0 a b : ℝ) : ℝ :=
  a * (2 ^ s0 * Real.exp (2 * hBar M g0)) +
    (a * (2 ^ s0 * Real.exp (2 * hBar M g0)) * Real.exp (hBar M g0) + b) *
      (2 * KS s0 0 * cRho s0 A g0) +
    a * (2 ^ s0 * Real.exp (hBar M g0)) * (2 * KS s0 (j0sel A s0) * (2 : ℝ) ^ (3 * (s0 : ℝ) / 2) *
      cRho s0 A g0 ^ (j0sel A s0 + 1) * (j0sel A s0 : ℝ) ^ ((j0sel A s0 : ℝ) / 2))

theorem m_KH_nonneg {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) : 0 ≤ KH s0 A M g0 a b := by
  unfold KH
  have hcq : 0 ≤ cRho s0 A g0 := Real.sqrt_nonneg _
  have h0 : 0 ≤ a * (2 ^ s0 * Real.exp (2 * hBar M g0)) := mul_nonneg ha (by positivity)
  have h0' : 0 ≤ a * (2 ^ s0 * Real.exp (hBar M g0)) := mul_nonneg ha (by positivity)
  have h1 : 0 ≤ 2 * KS s0 0 * cRho s0 A g0 := mul_nonneg (mul_nonneg two_pos.le (KS_nonneg _ _)) hcq
  have h2 : 0 ≤ 2 * KS s0 (j0sel A s0) * (2 : ℝ) ^ (3 * (s0 : ℝ) / 2) * cRho s0 A g0 ^ (j0sel A s0 + 1) *
      (j0sel A s0 : ℝ) ^ ((j0sel A s0 : ℝ) / 2) :=
    mul_nonneg (mul_nonneg (mul_nonneg (mul_nonneg two_pos.le (KS_nonneg _ _)) (by positivity))
      (pow_nonneg hcq _)) (by positivity)
  exact add_nonneg (add_nonneg h0 (mul_nonneg (add_nonneg (mul_nonneg h0 (Real.exp_pos _).le) hb) h1))
    (mul_nonneg h0' h2)

theorem m_H_measurable (a b : ℝ) :
    Measurable fun ε : Fin n → ℝ =>
      a * underTerm s0 A M g0 Cw X β q ε + b * ups s0 A g0 Cw X β q ε 0 := by
  have h0 := ups_measurable (s0 := s0) (A := A) (g0 := g0) (Cw := Cw) (X := X) (β := β) (q := q) 0
  have hj := ups_measurable (s0 := s0) (A := A) (g0 := g0) (Cw := Cw) (X := X) (β := β) (q := q)
    (j0sel A s0)
  unfold underTerm
  fun_prop

/-- **`E[a·underTerm + b·ups(0)] ≤ KH·r_n`** (`ups_expect` at `a = 0`, `under_tail_expect`, `ϱ_n ≤ c_ϱ r_n`). -/
theorem m_H_expect (h : FDHyp s0 A M g0 c Cw n p q X β Jc) {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) :
    ∫⁻ ε, ENNReal.ofReal (a * underTerm s0 A M g0 Cw X β q ε + b * ups s0 A g0 Cw X β q ε 0)
        ∂(stdGaussPi n) ≤
      ENNReal.ofReal (KH s0 A M g0 a b * rN n) := by
  have hn3 : 3 ≤ n := by have := h.nc.n5; omega
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hn1 : (1 : ℝ) ≤ (n : ℝ) ^ 2 := by
    have : (1 : ℝ) ≤ n := by exact_mod_cast (by omega : 1 ≤ n)
    nlinarith
  have hE1 : 0 ≤ Real.exp (hBar M g0) := (Real.exp_pos _).le
  have hk0 : 0 ≤ a * (2 ^ s0 * Real.exp (hBar M g0)) := mul_nonneg ha (by positivity)
  have hk1' : 0 ≤ a * (2 ^ s0 * Real.exp (2 * hBar M g0)) := mul_nonneg ha (by positivity)
  have hk1 : 0 ≤ a * (2 ^ s0 * Real.exp (2 * hBar M g0)) / (n : ℝ) ^ 2 := div_nonneg hk1' (by positivity)
  have hk2 : 0 ≤ a * (2 ^ s0 * Real.exp (2 * hBar M g0)) / (n : ℝ) ^ 2 * Real.exp (hBar M g0) + b :=
    add_nonneg (mul_nonneg hk1 hE1) hb
  have e : ∀ ε, a * underTerm s0 A M g0 Cw X β q ε + b * ups s0 A g0 Cw X β q ε 0 =
      a * (2 ^ s0 * Real.exp (2 * hBar M g0)) / (n : ℝ) ^ 2 +
        (a * (2 ^ s0 * Real.exp (2 * hBar M g0)) / (n : ℝ) ^ 2 * Real.exp (hBar M g0) + b) *
          ups s0 A g0 Cw X β q ε 0 +
        a * (2 ^ s0 * Real.exp (hBar M g0)) * ((2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) *
          ups s0 A g0 Cw X β q ε (j0sel A s0)) := by
    intro ε; unfold underTerm; ring
  simp_rw [e]
  rw [m_lin3 (μ := stdGaussPi n) (U := fun ε => ups s0 A g0 Cw X β q ε 0)
    (V := fun ε => (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) *
      ups s0 A g0 Cw X β q ε (j0sel A s0))
    (ups_measurable 0) ((ups_measurable _).const_mul _) (fun ε => ups_nonneg h.hg0 0 ε)
    (fun ε => mul_nonneg (by positivity) (ups_nonneg h.hg0 _ ε)) _ _ _ hk1 hk2 hk0]
  have hU := ups_expect h 0
  rw [zero_add, pow_one] at hU
  have hV := under_tail_expect h
  set ρ := rhoN s0 A g0 Cw n with hρdef
  set B := 2 * KS s0 (j0sel A s0) * (2 : ℝ) ^ (3 * (s0 : ℝ) / 2) * cRho s0 A g0 ^ (j0sel A s0 + 1) *
    Real.log n ^ (((j0sel A s0 : ℝ) + 1) / 2) / n with hB
  have hq0 : 0 ≤ ρ := by rw [hρdef]; exact Real.sqrt_nonneg _
  have hKS0 := KS_nonneg s0 0
  have hcq : 0 ≤ cRho s0 A g0 := Real.sqrt_nonneg _
  have hKq : 0 ≤ 2 * KS s0 0 * ρ := mul_nonneg (mul_nonneg two_pos.le hKS0) hq0
  have hCj : 0 ≤ 2 * KS s0 (j0sel A s0) * (2 : ℝ) ^ (3 * (s0 : ℝ) / 2) *
      cRho s0 A g0 ^ (j0sel A s0 + 1) :=
    mul_nonneg (mul_nonneg (mul_nonneg two_pos.le (KS_nonneg _ _)) (by positivity)) (pow_nonneg hcq _)
  have hB0 : 0 ≤ B := by
    rw [hB]
    exact div_nonneg (mul_nonneg hCj (Real.rpow_nonneg (Real.log_natCast_nonneg n) _)) hn0.le
  calc _ ≤ ENNReal.ofReal (a * (2 ^ s0 * Real.exp (2 * hBar M g0)) / (n : ℝ) ^ 2) +
        ENNReal.ofReal (a * (2 ^ s0 * Real.exp (2 * hBar M g0)) / (n : ℝ) ^ 2 * Real.exp (hBar M g0) + b) *
          ENNReal.ofReal (2 * KS s0 0 * ρ) +
        ENNReal.ofReal (a * (2 ^ s0 * Real.exp (hBar M g0))) * ENNReal.ofReal B :=
        add_le_add (add_le_add le_rfl (mul_le_mul_of_nonneg_left hU zero_le))
          (mul_le_mul_of_nonneg_left hV zero_le)
    _ = ENNReal.ofReal (a * (2 ^ s0 * Real.exp (2 * hBar M g0)) / (n : ℝ) ^ 2 +
          (a * (2 ^ s0 * Real.exp (2 * hBar M g0)) / (n : ℝ) ^ 2 * Real.exp (hBar M g0) + b) *
            (2 * KS s0 0 * ρ) +
          a * (2 ^ s0 * Real.exp (hBar M g0)) * B) := by
        rw [← ENNReal.ofReal_mul hk2, ← ENNReal.ofReal_mul hk0,
          ← ENNReal.ofReal_add hk1 (mul_nonneg hk2 hKq),
          ← ENNReal.ofReal_add (add_nonneg hk1 (mul_nonneg hk2 hKq)) (mul_nonneg hk0 hB0)]
    _ ≤ ENNReal.ofReal (KH s0 A M g0 a b * rN n) := by
        refine ENNReal.ofReal_le_ofReal ?_
        have hr0 : 0 ≤ rN n := Real.sqrt_nonneg _
        have p1 : a * (2 ^ s0 * Real.exp (2 * hBar M g0)) / (n : ℝ) ^ 2 ≤
            a * (2 ^ s0 * Real.exp (2 * hBar M g0)) * rN n := by
          rw [div_eq_mul_one_div]; exact mul_le_mul_of_nonneg_left (m_inv_sq_le_rN hn3) hk1'
        have hk2' : a * (2 ^ s0 * Real.exp (2 * hBar M g0)) / (n : ℝ) ^ 2 * Real.exp (hBar M g0) + b ≤
            a * (2 ^ s0 * Real.exp (2 * hBar M g0)) * Real.exp (hBar M g0) + b := by
          have : a * (2 ^ s0 * Real.exp (2 * hBar M g0)) / (n : ℝ) ^ 2 ≤
              a * (2 ^ s0 * Real.exp (2 * hBar M g0)) := div_le_self hk1' hn1
          have := mul_le_mul_of_nonneg_right this hE1
          linarith
        have hq : 2 * KS s0 0 * ρ ≤ 2 * KS s0 0 * (cRho s0 A g0 * rN n) :=
          mul_le_mul_of_nonneg_left ((rhoN_le_rN h.hA h.hg0 h.nc).trans (min_le_right _ _))
            (mul_nonneg two_pos.le hKS0)
        have p2 : (a * (2 ^ s0 * Real.exp (2 * hBar M g0)) / (n : ℝ) ^ 2 * Real.exp (hBar M g0) + b) *
              (2 * KS s0 0 * ρ) ≤
            (a * (2 ^ s0 * Real.exp (2 * hBar M g0)) * Real.exp (hBar M g0) + b) *
              (2 * KS s0 0 * (cRho s0 A g0 * rN n)) :=
          mul_le_mul hk2' hq hKq (add_nonneg (mul_nonneg hk1' hE1) hb)
        have hj1 : 1 ≤ j0sel A s0 := by unfold j0sel; omega
        have hBle : B ≤ 2 * KS s0 (j0sel A s0) * (2 : ℝ) ^ (3 * (s0 : ℝ) / 2) *
            cRho s0 A g0 ^ (j0sel A s0 + 1) * ((j0sel A s0 : ℝ) ^ ((j0sel A s0 : ℝ) / 2) * rN n) := by
          rw [hB, mul_div_assoc (2 * KS s0 (j0sel A s0) * (2 : ℝ) ^ (3 * (s0 : ℝ) / 2) *
            cRho s0 A g0 ^ (j0sel A s0 + 1))]
          exact mul_le_mul_of_nonneg_left (m_logtail hn3 hj1) hCj
        have p3 := mul_le_mul_of_nonneg_left hBle hk0
        have e2 : KH s0 A M g0 a b * rN n = a * (2 ^ s0 * Real.exp (2 * hBar M g0)) * rN n +
            (a * (2 ^ s0 * Real.exp (2 * hBar M g0)) * Real.exp (hBar M g0) + b) *
              (2 * KS s0 0 * (cRho s0 A g0 * rN n)) +
            a * (2 ^ s0 * Real.exp (hBar M g0)) * (2 * KS s0 (j0sel A s0) * (2 : ℝ) ^ (3 * (s0 : ℝ) / 2) *
              cRho s0 A g0 ^ (j0sel A s0 + 1) * ((j0sel A s0 : ℝ) ^ ((j0sel A s0 : ℝ) / 2) * rN n)) := by
          unfold KH; ring
        rw [e2]
        linarith

end Helpers

/-! ## The expectation bound and Theorem FD -/

/-- The constant of Proposition `A2:FD`: sizes `2^{s₀+1}κ²/c_den`, `3` for `P_e(Hᶜ)`, and `KH` at `a = 1`,
`b = e^{h̄}`; it depends only on `(s₀, A, M, g₀)`. -/
def CFDc (s0 : ℕ) (A M g0 : ℝ) : ℝ :=
  |2 ^ (s0 + 1) * Frame.kappaF M ^ 2 / Frame.cdenF M g0| + 3 + KH s0 A M g0 1 (Real.exp (hBar M g0))

section Expect

variable {n p : ℕ} {s0 : ℕ} {A M g0 c Cw : ℝ} {q : ℕ} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ}
  {Jc : Finset (Fin p)}

open Classical in
/-- **Integration of the pointwise bounds**: if `Z ≤ 1_H π(𝓛) + 1_{Hᶜ} + (underTerm + e^{h̄} ups(0))` for every
noise with a non-constant response, then `E_e Z ≤ CFDc · r_n`. -/
theorem fd_expect (h : FDHyp s0 A M g0 c Cw n p q X β Jc) {Z : (Fin n → ℝ) → ℝ}
    (hZ : ∀ ε, ¬ IsConstVec (yraw (noiseData X β ε)) →
      Z ε ≤ (if Good A n X q ε then postProb (noiseData X β ε) (fun S _ _ => q < (S ∪ suppF β).card)
        else 0) + (if Good A n X q ε then 0 else 1) +
        (1 * underTerm s0 A M g0 Cw X β q ε + Real.exp (hBar M g0) * ups s0 A g0 Cw X β q ε 0)) :
    ∫⁻ ε, ENNReal.ofReal (Z ε) ∂(stdGaussPi n) ≤ ENNReal.ofReal (CFDc s0 A M g0 * rN n) := by
  have hn3 : 3 ≤ n := by have := h.nc.n5; omega
  have hr0 : 0 ≤ rN n := Real.sqrt_nonneg _
  have hE1 : 0 ≤ Real.exp (hBar M g0) := (Real.exp_pos _).le
  have hx : ∫⁻ ε, ENNReal.ofReal (if Good A n X q ε then
        postProb (noiseData X β ε) (fun S _ _ => q < (S ∪ suppF β).card) else 0) ∂(stdGaussPi n) ≤
      ENNReal.ofReal (|2 ^ (s0 + 1) * Frame.kappaF M ^ 2 / Frame.cdenF M g0| * rN n) := by
    refine (sizes_expect_le h).trans (ENNReal.ofReal_le_ofReal ?_)
    exact mul_le_mul (le_abs_self _) (m_rpow_half_le_rN hn3) (Real.rpow_nonneg (Nat.cast_nonneg n) _)
      (abs_nonneg _)
  have hy : ∫⁻ ε, ENNReal.ofReal (if Good A n X q ε then 0 else 1) ∂(stdGaussPi n) ≤
      ENNReal.ofReal (3 * rN n) := by
    refine (m_bad_le h).trans (ENNReal.ofReal_le_ofReal ?_)
    rw [div_eq_mul_one_div]
    exact mul_le_mul_of_nonneg_left (m_inv_le_rN hn3) (by norm_num)
  have hz := m_H_expect h (a := 1) (b := Real.exp (hBar M g0)) zero_le_one hE1
  have hmain := m_assemble (Z := Z)
    (P := fun ε => if Good A n X q ε then
      postProb (noiseData X β ε) (fun S _ _ => q < (S ∪ suppF β).card) else 0)
    (G := fun ε => if Good A n X q ε then 0 else 1)
    (H := fun ε => 1 * underTerm s0 A M g0 Cw X β q ε + Real.exp (hBar M g0) * ups s0 A g0 Cw X β q ε 0)
    ((m_ae_nonconst (by omega) X β).mono fun ε hy => hZ ε hy)
    (fun ε => by
      show (0 : ℝ) ≤ (if Good A n X q ε then
        postProb (noiseData X β ε) (fun S _ _ => q < (S ∪ suppF β).card) else 0)
      split_ifs
      · exact (postProb_mem_Icc (by omega) _ _).1
      · exact le_rfl)
    (fun ε => show (0 : ℝ) ≤ (if Good A n X q ε then 0 else 1) by split_ifs <;> norm_num)
    (fun ε => add_nonneg (mul_nonneg zero_le_one (underTerm_nonneg h.hg0 ε))
        (mul_nonneg hE1 (ups_nonneg h.hg0 0 ε)))
    (Measurable.ite (measurableSet_good A n X q) measurable_const measurable_const)
    (m_H_measurable _ _)
    (mul_nonneg (abs_nonneg _) hr0) (mul_nonneg (by norm_num) hr0)
    (mul_nonneg (m_KH_nonneg zero_le_one hE1) hr0) hx hy hz
  refine hmain.trans (ENNReal.ofReal_le_ofReal (le_of_eq ?_))
  unfold CFDc
  ring

end Expect

/-- **Theorem FD** (Proposition `A2:FD`). There are `C_FD`, `n_FD` depending only on `(s₀, A, M, g₀, c, C_w)`
such that for every `n ≥ n_FD`, every `2 ≤ p ≤ n^A` and every `(X, θ*, q, J°)` in the class:
`E_e Z^(iv) ≤ C_FD r_n`, and `E_e Z^(i) ≤ C_FD r_n` if `J° = S₀`. -/
theorem thmFD (s0 : ℕ) (hs0 : 1 ≤ s0) {A M g0 c Cw : ℝ} (hA : 1 ≤ A) (hM : 0 ≤ M)
    (hg0 : 0 < g0) (hCw : 1 ≤ Cw) (hc : Lstar s0 A < c) :
    ∃ CFD : ℝ, ∃ nFD : ℕ, ∀ n : ℕ, nFD ≤ n → ∀ p q : ℕ, 2 ≤ p → (p : ℝ) ≤ (n : ℝ) ^ A →
      ∀ (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (J : Finset (Fin p)),
        FDClassW n p s0 q A M g0 c Cw X β J →
        ∫⁻ ε, ENNReal.ofReal (Ziv X β J ε) ∂(stdGaussPi n) ≤ ENNReal.ofReal (CFD * rN n) ∧
        (J = suppF β →
          ∫⁻ ε, ENNReal.ofReal (Zi X β ε) ∂(stdGaussPi n) ≤ ENNReal.ofReal (CFD * rN n)) := by
  obtain ⟨n0, hn0⟩ := exists_n0FD s0 hs0 hA hM hg0 hCw hc
  refine ⟨CFDc s0 A M g0, n0, fun n hn p q hp hpA X β J hcl => ?_⟩
  have hH : FDHyp s0 A M g0 c Cw n p q X β J :=
    ⟨hs0, hA, hM, hg0, hCw, hc, hn0 n hn, hp, hpA, hcl⟩
  refine ⟨fd_expect hH (Z := fun ε => Ziv X β J ε) fun ε hy => ?_,
    fun hJ => fd_expect hH (Z := fun ε => Zi X β ε) fun ε hy => ?_⟩
  · show Ziv X β J ε ≤ _
    have h1 := Ziv_pointwise hH hy
    have h2 := mul_nonneg (Real.exp_pos (hBar M g0)).le
      (ups_nonneg (s0 := s0) (A := A) (Cw := Cw) (X := X) (β := β) (q := q) hg0 0 ε)
    linarith
  · show Zi X β ε ≤ _
    have h1 := Zi_pointwise hH hJ hy
    linarith

end TS
end SmcBvs
