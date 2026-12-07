import SmcBvs.ThmS.FD.Assembly
import SmcBvs.ThmS.FD.Threshold

/-!
# Theorem FD (`THM2.md` §4 Part C): the threshold `n₀` and the proof (W1)

* `exists_n0FD`: the `n₀` conditions (`NCond`, `Frame.lean`) hold for all large `n` (each is an elementary `n → ∞`
  statement in `(s₀, A, M, φ₀, g₀, c)`; `Threshold.lean`, `m_ev_NCond`).
* `Ziv_expect`, `Zi_expect`: integrate the pointwise bounds of `Assembly.lean`. The null event `{y constant}` by
  `D1.const_y_null`; `∫⁻` of the sum is split with the measurable terms (`measurableSet_good`, `ups_measurable`) by
  `lintegral_add_right'`, the remaining term being Lemma C.2 (`sizeTail_msharp`); then Lemma C.3 (`good_bad_le`),
  Lemma C.6(b) (`ups_expect` at `j₁ = 0`, `qN_le_rN`), Lemma C.9 (`under_tail_expect`), and
  `n^{−1/2}, 1/n, n^{−2} ≤ r_n`, `(log n)^{j₀/2} n^{−1/2} ≤ (j₀/e)^{j₀/2}`.
* `thmFD`: the lead-fixed statement (moved verbatim from `Defs.lean`), proved from the three lemmas above.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix

namespace SmcBvs
namespace TS

/-! ## Helpers (W11) -/

section Helpers

variable {n p : ℕ} {s0 : ℕ} {A M φ0 g0 c : ℝ} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ}

theorem m_inv_sqrt_le_rN (hn : 3 ≤ n) : 1 / Real.sqrt n ≤ rN n := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hl := fd_one_le_log hn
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

/-- `(log n)^{(j+1)/2}/n ≤ j^{j/2} r_n` (from `log n ≤ j n^{1/j}`). -/
theorem m_logtail (hn : 3 ≤ n) {j : ℕ} (hj : 1 ≤ j) :
    Real.log n ^ (((j : ℝ) + 1) / 2) / n ≤ (j : ℝ) ^ ((j : ℝ) / 2) * rN n := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hL0 : 0 < Real.log n := lt_of_lt_of_le one_pos (fd_one_le_log hn)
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

open Classical in
/-- `E 1_{𝒢ᶜ} ≤ 5/n` (Lemma C.3). -/
theorem m_bad_le (h : FDHyp s0 A M φ0 g0 c n p X β) :
    ∫⁻ ε, ENNReal.ofReal (if Good s0 A X β ε then 0 else 1) ∂(stdGaussPi n) ≤
      ENNReal.ofReal (5 / n) := by
  have hn3 : 3 ≤ n := by have := h.nc.n16; omega
  have hm : MeasurableSet {ε : Fin n → ℝ | ¬ Good s0 A X β ε} := (measurableSet_good s0 A X β).compl
  have e : (fun ε => ENNReal.ofReal (if Good s0 A X β ε then 0 else 1)) =
      {ε : Fin n → ℝ | ¬ Good s0 A X β ε}.indicator 1 := by
    funext ε
    by_cases hG : Good s0 A X β ε <;> simp [Set.indicator, hG]
  rw [e, lintegral_indicator_one hm]
  exact good_bad_le hn3 h.nc.logN h.hA (by have := h.hp; omega) h.hpA X β h.cl.card_S0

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

/-- The constant of the underfitting and superset terms: `E[a·underTerm + b·Υ_n] ≤ KH·r_n`. -/
def KH (s0 : ℕ) (A g0 a b : ℝ) : ℝ :=
  a * 2 ^ s0 * Real.exp 1 + (a * 2 ^ s0 * Real.exp 1 * Real.exp 1 + b) * (2 * KS s0 0 * cqF A g0) +
    a * 2 ^ s0 * Real.exp 1 * (2 * KS s0 (j0sel A s0) * (2 : ℝ) ^ (3 * (s0 : ℝ) / 2) *
      cqF A g0 ^ (j0sel A s0 + 1) * (j0sel A s0 : ℝ) ^ ((j0sel A s0 : ℝ) / 2))

theorem m_cq_nonneg : 0 ≤ cqF A g0 := by unfold cqF; exact Real.sqrt_nonneg _

theorem m_KH_nonneg {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) : 0 ≤ KH s0 A g0 a b := by
  unfold KH
  have h0 : 0 ≤ a * 2 ^ s0 * Real.exp 1 := mul_nonneg (mul_nonneg ha (by positivity)) (Real.exp_pos 1).le
  have hcq := m_cq_nonneg (A := A) (g0 := g0)
  have h1 : 0 ≤ 2 * KS s0 0 * cqF A g0 := mul_nonneg (mul_nonneg two_pos.le (KS_nonneg _ _)) hcq
  have h2 : 0 ≤ 2 * KS s0 (j0sel A s0) * (2 : ℝ) ^ (3 * (s0 : ℝ) / 2) * cqF A g0 ^ (j0sel A s0 + 1) *
      (j0sel A s0 : ℝ) ^ ((j0sel A s0 : ℝ) / 2) :=
    mul_nonneg (mul_nonneg (mul_nonneg (mul_nonneg two_pos.le (KS_nonneg _ _)) (by positivity))
      (pow_nonneg hcq _)) (by positivity)
  exact add_nonneg (add_nonneg h0 (mul_nonneg (add_nonneg (mul_nonneg h0 (Real.exp_pos 1).le) hb) h1))
    (mul_nonneg h0 h2)

theorem m_H_measurable (a b : ℝ) :
    Measurable fun ε : Fin n → ℝ => a * underTerm s0 A g0 X β ε + b * ups s0 A g0 X β ε 0 := by
  have h0 := ups_measurable (s0 := s0) (A := A) (g0 := g0) (X := X) (β := β) 0
  have hj := ups_measurable (s0 := s0) (A := A) (g0 := g0) (X := X) (β := β) (j0sel A s0)
  unfold underTerm
  fun_prop

/-- **`E[a·underTerm + b·Υ_n] ≤ KH·r_n`** (Lemma C.6(b) at `j₁ = 0`, Lemma C.9 expectation, `q_n ≤ ½`). -/
theorem m_H_expect (h : FDHyp s0 A M φ0 g0 c n p X β) {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) :
    ∫⁻ ε, ENNReal.ofReal (a * underTerm s0 A g0 X β ε + b * ups s0 A g0 X β ε 0) ∂(stdGaussPi n) ≤
      ENNReal.ofReal (KH s0 A g0 a b * rN n) := by
  have hn3 : 3 ≤ n := by have := h.nc.n16; omega
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hn1 : (1 : ℝ) ≤ (n : ℝ) ^ 2 := by
    have : (1 : ℝ) ≤ n := by exact_mod_cast (by omega : 1 ≤ n)
    nlinarith
  have hk0 : 0 ≤ a * (2 ^ s0 * Real.exp 1) := mul_nonneg ha (by positivity)
  have hk1 : 0 ≤ a * (2 ^ s0 * Real.exp 1) / (n : ℝ) ^ 2 := div_nonneg hk0 (by positivity)
  have hk2 : 0 ≤ a * (2 ^ s0 * Real.exp 1) / (n : ℝ) ^ 2 * Real.exp 1 + b :=
    add_nonneg (mul_nonneg hk1 (Real.exp_pos 1).le) hb
  have e : ∀ ε, a * underTerm s0 A g0 X β ε + b * ups s0 A g0 X β ε 0 =
      a * (2 ^ s0 * Real.exp 1) / (n : ℝ) ^ 2 +
        (a * (2 ^ s0 * Real.exp 1) / (n : ℝ) ^ 2 * Real.exp 1 + b) * ups s0 A g0 X β ε 0 +
        a * (2 ^ s0 * Real.exp 1) * ((2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) *
          ups s0 A g0 X β ε (j0sel A s0)) := by
    intro ε; unfold underTerm; ring
  simp_rw [e]
  rw [m_lin3 (μ := stdGaussPi n) (U := fun ε => ups s0 A g0 X β ε 0)
    (V := fun ε => (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) * ups s0 A g0 X β ε (j0sel A s0))
    (ups_measurable 0) ((ups_measurable _).const_mul _) (fun ε => ups_nonneg h.hg0 0 ε)
    (fun ε => mul_nonneg (by positivity) (ups_nonneg h.hg0 _ ε)) _ _ _ hk1 hk2 hk0]
  have hU := ups_expect h 0
  rw [zero_add, pow_one] at hU
  have hV := under_tail_expect h
  set q := qN s0 A g0 n
  set B := 2 * KS s0 (j0sel A s0) * (2 : ℝ) ^ (3 * (s0 : ℝ) / 2) * cqF A g0 ^ (j0sel A s0 + 1) *
    Real.log n ^ (((j0sel A s0 : ℝ) + 1) / 2) / n with hB
  have hq0 : 0 ≤ q := Real.sqrt_nonneg _
  have hKS0 := KS_nonneg s0 0
  have hcq := m_cq_nonneg (A := A) (g0 := g0)
  have hKq : 0 ≤ 2 * KS s0 0 * q := mul_nonneg (mul_nonneg two_pos.le hKS0) hq0
  have hCj : 0 ≤ 2 * KS s0 (j0sel A s0) * (2 : ℝ) ^ (3 * (s0 : ℝ) / 2) * cqF A g0 ^ (j0sel A s0 + 1) :=
    mul_nonneg (mul_nonneg (mul_nonneg two_pos.le (KS_nonneg _ _)) (by positivity)) (pow_nonneg hcq _)
  have hB0 : 0 ≤ B := by
    rw [hB]
    exact div_nonneg (mul_nonneg hCj (Real.rpow_nonneg (Real.log_natCast_nonneg n) _)) hn0.le
  calc ENNReal.ofReal (a * (2 ^ s0 * Real.exp 1) / (n : ℝ) ^ 2) +
        ENNReal.ofReal (a * (2 ^ s0 * Real.exp 1) / (n : ℝ) ^ 2 * Real.exp 1 + b) *
          ∫⁻ ε, ENNReal.ofReal ((fun ε => ups s0 A g0 X β ε 0) ε) ∂(stdGaussPi n) +
        ENNReal.ofReal (a * (2 ^ s0 * Real.exp 1)) *
          ∫⁻ ε, ENNReal.ofReal ((fun ε => (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) *
            ups s0 A g0 X β ε (j0sel A s0)) ε) ∂(stdGaussPi n)
      ≤ ENNReal.ofReal (a * (2 ^ s0 * Real.exp 1) / (n : ℝ) ^ 2) +
        ENNReal.ofReal (a * (2 ^ s0 * Real.exp 1) / (n : ℝ) ^ 2 * Real.exp 1 + b) *
          ENNReal.ofReal (2 * KS s0 0 * q) +
        ENNReal.ofReal (a * (2 ^ s0 * Real.exp 1)) * ENNReal.ofReal B :=
        add_le_add (add_le_add le_rfl (mul_le_mul_of_nonneg_left hU zero_le))
          (mul_le_mul_of_nonneg_left hV zero_le)
    _ = ENNReal.ofReal (a * (2 ^ s0 * Real.exp 1) / (n : ℝ) ^ 2 +
          (a * (2 ^ s0 * Real.exp 1) / (n : ℝ) ^ 2 * Real.exp 1 + b) * (2 * KS s0 0 * q) +
          a * (2 ^ s0 * Real.exp 1) * B) := by
        rw [← ENNReal.ofReal_mul hk2, ← ENNReal.ofReal_mul hk0,
          ← ENNReal.ofReal_add hk1 (mul_nonneg hk2 hKq),
          ← ENNReal.ofReal_add (add_nonneg hk1 (mul_nonneg hk2 hKq)) (mul_nonneg hk0 hB0)]
    _ ≤ ENNReal.ofReal (KH s0 A g0 a b * rN n) := by
        refine ENNReal.ofReal_le_ofReal ?_
        have hr0 : 0 ≤ rN n := Real.sqrt_nonneg _
        have p1 : a * (2 ^ s0 * Real.exp 1) / (n : ℝ) ^ 2 ≤ a * (2 ^ s0 * Real.exp 1) * rN n := by
          rw [div_eq_mul_one_div]; exact mul_le_mul_of_nonneg_left (m_inv_sq_le_rN hn3) hk0
        have hk2' : a * (2 ^ s0 * Real.exp 1) / (n : ℝ) ^ 2 * Real.exp 1 + b ≤
            a * (2 ^ s0 * Real.exp 1) * Real.exp 1 + b := by
          have : a * (2 ^ s0 * Real.exp 1) / (n : ℝ) ^ 2 ≤ a * (2 ^ s0 * Real.exp 1) :=
            div_le_self hk0 hn1
          have := mul_le_mul_of_nonneg_right this (Real.exp_pos 1).le
          linarith
        have hq : 2 * KS s0 0 * q ≤ 2 * KS s0 0 * (cqF A g0 * rN n) :=
          mul_le_mul_of_nonneg_left (qN_le_rN h.hA h.hg0 h.nc) (mul_nonneg two_pos.le hKS0)
        have p2 : (a * (2 ^ s0 * Real.exp 1) / (n : ℝ) ^ 2 * Real.exp 1 + b) * (2 * KS s0 0 * q) ≤
            (a * (2 ^ s0 * Real.exp 1) * Real.exp 1 + b) * (2 * KS s0 0 * (cqF A g0 * rN n)) :=
          mul_le_mul hk2' hq hKq
            (add_nonneg (mul_nonneg hk0 (Real.exp_pos 1).le) hb)
        have hj1 : 1 ≤ j0sel A s0 := by unfold j0sel; omega
        have hBle : B ≤ 2 * KS s0 (j0sel A s0) * (2 : ℝ) ^ (3 * (s0 : ℝ) / 2) *
            cqF A g0 ^ (j0sel A s0 + 1) * ((j0sel A s0 : ℝ) ^ ((j0sel A s0 : ℝ) / 2) * rN n) := by
          rw [hB, mul_div_assoc (2 * KS s0 (j0sel A s0) * (2 : ℝ) ^ (3 * (s0 : ℝ) / 2) *
            cqF A g0 ^ (j0sel A s0 + 1))]
          exact mul_le_mul_of_nonneg_left (m_logtail hn3 hj1) hCj
        have p3 := mul_le_mul_of_nonneg_left hBle hk0
        have e2 : KH s0 A g0 a b * rN n = a * (2 ^ s0 * Real.exp 1) * rN n +
            (a * (2 ^ s0 * Real.exp 1) * Real.exp 1 + b) * (2 * KS s0 0 * (cqF A g0 * rN n)) +
            a * (2 ^ s0 * Real.exp 1) * (2 * KS s0 (j0sel A s0) * (2 : ℝ) ^ (3 * (s0 : ℝ) / 2) *
              cqF A g0 ^ (j0sel A s0 + 1) * ((j0sel A s0 : ℝ) ^ ((j0sel A s0 : ℝ) / 2) * rN n)) := by
          unfold KH; ring
        rw [e2]
        linarith

end Helpers

/-- **The threshold `n₀`**: the `n₀` conditions hold for all `n ≥ n₀`. -/
theorem exists_n0FD (s0 : ℕ) (hs0 : 1 ≤ s0) {A M φ0 g0 c : ℝ} (hA : 1 ≤ A) (hM : 0 ≤ M) (hφ0 : 0 < φ0)
    (hg0 : 0 < g0) (hc : Lstar s0 A < c) :
    ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n → NCond s0 A M φ0 g0 c n := by
  obtain ⟨n0, hn0⟩ := Filter.eventually_atTop.1 (m_ev_NCond hs0 hA hM hφ0 hg0 hc)
  exact ⟨n0, hn0⟩

/-- **`E_e Z^(iv) ≤ C r_n`** uniformly over `FDHyp` (constant depending only on `(s₀, A, M, φ₀, g₀, c)`). -/
theorem Ziv_expect (s0 : ℕ) (hs0 : 1 ≤ s0) {A M φ0 g0 c : ℝ} (hA : 1 ≤ A) (hM : 0 ≤ M) (hφ0 : 0 < φ0)
    (hφ1 : φ0 ≤ 1) (hg0 : 0 < g0) (hc : Lstar s0 A < c) :
    ∃ C : ℝ, ∀ (n p : ℕ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ), FDHyp s0 A M φ0 g0 c n p X β →
      ∫⁻ ε, ENNReal.ofReal (Ziv n c φ0 X β ε) ∂(stdGaussPi n) ≤ ENNReal.ofReal (C * rN n) := by
  classical
  refine ⟨|CT s0 M φ0| + 5 + KH s0 A g0 s0 0, fun n p X β h => ?_⟩
  have hn16 := h.nc.n16
  have hn3 : 3 ≤ n := by omega
  have hr0 : 0 ≤ rN n := Real.sqrt_nonneg _
  have hZ : ∀ᵐ ε ∂(stdGaussPi n), Ziv n c φ0 X β ε ≤
      postProb (noiseData X β ε) (fun S _ _ => msharp n p s0 < S.card) +
        (if Good s0 A X β ε then 0 else 1) +
        ((s0 : ℝ) * underTerm s0 A g0 X β ε + 0 * ups s0 A g0 X β ε 0) :=
    (m_ae_nonconst (by omega) X β).mono fun ε hy => by
      have := Ziv_pointwise h hy; linarith
  have hx : ∫⁻ ε, ENNReal.ofReal (postProb (noiseData X β ε) (fun S _ _ => msharp n p s0 < S.card))
      ∂(stdGaussPi n) ≤ ENNReal.ofReal (|CT s0 M φ0| * rN n) := by
    refine (sizeTail_msharp hn16 h.hp hs0 hM hφ0 h.cl).trans (ENNReal.ofReal_le_ofReal ?_)
    rw [div_eq_mul_one_div]
    exact mul_le_mul (le_abs_self _) (m_inv_sqrt_le_rN hn3) (by positivity) (abs_nonneg _)
  have hy : ∫⁻ ε, ENNReal.ofReal (if Good s0 A X β ε then 0 else 1) ∂(stdGaussPi n) ≤
      ENNReal.ofReal (5 * rN n) := by
    refine (m_bad_le h).trans (ENNReal.ofReal_le_ofReal ?_)
    rw [div_eq_mul_one_div]
    exact mul_le_mul_of_nonneg_left (m_inv_le_rN hn3) (by norm_num)
  have hz := m_H_expect h (a := (s0 : ℝ)) (b := 0) (Nat.cast_nonneg _) le_rfl
  have hmain := m_assemble (Z := fun ε => Ziv n c φ0 X β ε)
    (P := fun ε => postProb (noiseData X β ε) (fun S _ _ => msharp n p s0 < S.card))
    (G := fun ε => if Good s0 A X β ε then 0 else 1)
    (H := fun ε => (s0 : ℝ) * underTerm s0 A g0 X β ε + 0 * ups s0 A g0 X β ε 0) hZ
    (fun ε => ENNReal.toReal_nonneg)
    (fun ε => show (0 : ℝ) ≤ (if Good s0 A X β ε then 0 else 1) by split_ifs <;> norm_num)
    (fun ε => add_nonneg (mul_nonneg (Nat.cast_nonneg _) (a_underTerm_nonneg h.hg0 ε))
      (le_of_eq (zero_mul _).symm))
    (Measurable.ite (measurableSet_good s0 A X β) measurable_const measurable_const)
    (m_H_measurable _ _)
    (mul_nonneg (abs_nonneg _) hr0) (by positivity)
    (mul_nonneg (m_KH_nonneg (Nat.cast_nonneg _) le_rfl) hr0) hx hy hz
  refine hmain.trans (ENNReal.ofReal_le_ofReal (le_of_eq ?_))
  ring

/-- **`E_e Z^(i) ≤ C r_n` under BM(c)** uniformly over `FDHyp`. -/
theorem Zi_expect (s0 : ℕ) (hs0 : 1 ≤ s0) {A M φ0 g0 c : ℝ} (hA : 1 ≤ A) (hM : 0 ≤ M) (hφ0 : 0 < φ0)
    (hφ1 : φ0 ≤ 1) (hg0 : 0 < g0) (hc : Lstar s0 A < c) :
    ∃ C : ℝ, ∀ (n p : ℕ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ), FDHyp s0 A M φ0 g0 c n p X β →
      BM n c φ0 X β →
      ∫⁻ ε, ENNReal.ofReal (Zi X β ε) ∂(stdGaussPi n) ≤ ENNReal.ofReal (C * rN n) := by
  classical
  refine ⟨|CT s0 M φ0| + 5 + KH s0 A g0 1 (Real.exp 1), fun n p X β h hBM => ?_⟩
  have hn16 := h.nc.n16
  have hn3 : 3 ≤ n := by omega
  have hr0 : 0 ≤ rN n := Real.sqrt_nonneg _
  have hZ : ∀ᵐ ε ∂(stdGaussPi n), Zi X β ε ≤
      postProb (noiseData X β ε) (fun S _ _ => msharp n p s0 < S.card) +
        (if Good s0 A X β ε then 0 else 1) +
        (1 * underTerm s0 A g0 X β ε + Real.exp 1 * ups s0 A g0 X β ε 0) :=
    (m_ae_nonconst (by omega) X β).mono fun ε hy => by
      have := Zi_pointwise h hBM hy; linarith
  have hx : ∫⁻ ε, ENNReal.ofReal (postProb (noiseData X β ε) (fun S _ _ => msharp n p s0 < S.card))
      ∂(stdGaussPi n) ≤ ENNReal.ofReal (|CT s0 M φ0| * rN n) := by
    refine (sizeTail_msharp hn16 h.hp hs0 hM hφ0 h.cl).trans (ENNReal.ofReal_le_ofReal ?_)
    rw [div_eq_mul_one_div]
    exact mul_le_mul (le_abs_self _) (m_inv_sqrt_le_rN hn3) (by positivity) (abs_nonneg _)
  have hy : ∫⁻ ε, ENNReal.ofReal (if Good s0 A X β ε then 0 else 1) ∂(stdGaussPi n) ≤
      ENNReal.ofReal (5 * rN n) := by
    refine (m_bad_le h).trans (ENNReal.ofReal_le_ofReal ?_)
    rw [div_eq_mul_one_div]
    exact mul_le_mul_of_nonneg_left (m_inv_le_rN hn3) (by norm_num)
  have hz := m_H_expect h (a := 1) (b := Real.exp 1) zero_le_one (Real.exp_pos 1).le
  have hmain := m_assemble (Z := fun ε => Zi X β ε)
    (P := fun ε => postProb (noiseData X β ε) (fun S _ _ => msharp n p s0 < S.card))
    (G := fun ε => if Good s0 A X β ε then 0 else 1)
    (H := fun ε => 1 * underTerm s0 A g0 X β ε + Real.exp 1 * ups s0 A g0 X β ε 0) hZ
    (fun ε => ENNReal.toReal_nonneg)
    (fun ε => show (0 : ℝ) ≤ (if Good s0 A X β ε then 0 else 1) by split_ifs <;> norm_num)
    (fun ε => add_nonneg (mul_nonneg zero_le_one (a_underTerm_nonneg h.hg0 ε))
        (mul_nonneg (Real.exp_pos 1).le (ups_nonneg h.hg0 0 ε)))
    (Measurable.ite (measurableSet_good s0 A X β) measurable_const measurable_const)
    (m_H_measurable _ _)
    (mul_nonneg (abs_nonneg _) hr0) (by positivity)
    (mul_nonneg (m_KH_nonneg zero_le_one (Real.exp_pos 1).le) hr0) hx hy hz
  refine hmain.trans (ENNReal.ofReal_le_ofReal (le_of_eq ?_))
  ring

/-- **Theorem FD** (`THM2.md` Part C). There are `C_FD`, `n_FD` depending only on `(s₀, A, M, φ₀, g₀, c)` such that for
every `n ≥ n_FD`, every `2 ≤ p ≤ n^A` and every pair in the class: `E_e Z^(iv) ≤ C_FD r_n`, and under BM(c)
`E_e Z^(i) ≤ C_FD r_n`. -/
theorem thmFD (s0 : ℕ) (hs0 : 1 ≤ s0) {A M φ0 g0 c : ℝ} (hA : 1 ≤ A) (hM : 0 ≤ M) (hφ0 : 0 < φ0)
    (hφ1 : φ0 ≤ 1) (hg0 : 0 < g0) (hc : Lstar s0 A < c) :
    ∃ CFD : ℝ, ∃ nFD : ℕ, ∀ n : ℕ, nFD ≤ n → ∀ p : ℕ, 2 ≤ p → (p : ℝ) ≤ (n : ℝ) ^ A →
      ∀ (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ), FDClass n p s0 A M φ0 g0 X β →
        ∫⁻ ε, ENNReal.ofReal (Ziv n c φ0 X β ε) ∂(stdGaussPi n) ≤ ENNReal.ofReal (CFD * rN n) ∧
        (BM n c φ0 X β →
          ∫⁻ ε, ENNReal.ofReal (Zi X β ε) ∂(stdGaussPi n) ≤ ENNReal.ofReal (CFD * rN n)) := by
  obtain ⟨n0, hn0⟩ := exists_n0FD s0 hs0 hA hM hφ0 hg0 hc
  obtain ⟨C1, h1⟩ := Ziv_expect s0 hs0 hA hM hφ0 hφ1 hg0 hc
  obtain ⟨C2, h2⟩ := Zi_expect s0 hs0 hA hM hφ0 hφ1 hg0 hc
  refine ⟨max C1 C2, n0, fun n hn p hp hpA X β hcl => ?_⟩
  have hH : FDHyp s0 A M φ0 g0 c n p X β :=
    ⟨hs0, hA, hM, hφ0, hφ1, hg0, hc, hn0 n hn, hp, hpA, hcl⟩
  have hr : 0 ≤ rN n := Real.sqrt_nonneg _
  refine ⟨(h1 n p X β hH).trans ?_, fun hBM => (h2 n p X β hH hBM).trans ?_⟩
  · exact ENNReal.ofReal_le_ofReal (mul_le_mul_of_nonneg_right (le_max_left _ _) hr)
  · exact ENNReal.ofReal_le_ofReal (mul_le_mul_of_nonneg_right (le_max_right _ _) hr)

end TS
end SmcBvs
