import SmcBvs.Dist.LemmaX.Defs
import SmcBvs.Dist.Transfer

/-!
# DIST-1, step 3: the numerics of the transfer level and two small posterior facts

* `etaSq_le`: with `d = min{P, 2s + ⌈32t/log n⌉}`, `δ = e^{-t}`, `η²ₙ(d, δ) ≤ C_T t/n`, `C_T = 4(34(A+9)+2)`
  (needs `2s log n ≤ t`, `16 log n ≤ t`, `P ≤ n^A`; DIST12.md §D.4 / N2);
* `d_succ_le`: `d + 1 ≤ n` for `n ≥ 1600`, `t ≤ √n`;
* `postProb_mono`: monotonicity of `Π(· | D)` in the event on `v > 0`;
* `ssd_pos_of_not_const`.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory

namespace SmcBvs
namespace D1

variable {n p : ℕ}

lemma ssd_pos_of_not_const (hn : 2 ≤ n) {u : Fin n → ℝ} (h : ¬ IsConstVec u) : 0 < ssd u := by
  have hn' : (2 : ℝ) ≤ n := by exact_mod_cast hn
  unfold ssd
  apply Real.sqrt_pos.mpr
  apply div_pos _ (by linarith)
  obtain ⟨i, hi⟩ : ∃ i, u i ≠ smean u := by
    by_contra hcon
    have hcon' : ∀ i, u i = smean u := fun i => by
      by_contra hne; exact hcon ⟨i, hne⟩
    exact h fun i k => (hcon' i).trans (hcon' k).symm
  exact Finset.sum_pos' (fun i _ => sq_nonneg _)
    ⟨i, Finset.mem_univ _, sq_pos_of_ne_zero (sub_ne_zero.mpr hi)⟩

lemma postNum_mono (D : Data n p) {E1 E2 : DrawEvent p}
    (h : ∀ S θ v, 0 < v → E1 S θ v → E2 S θ v) : postNum D E1 ≤ postNum D E2 := by
  unfold postNum
  refine Finset.sum_le_sum fun S _ => ?_
  refine setLIntegral_mono' measurableSet_Ioi fun v hv => ?_
  refine lintegral_mono fun θ => ?_
  by_cases h1 : E1 S θ v
  · simp [h1, h S θ v hv h1]
  · simp [h1]

theorem postProb_mono (D : Data n p) {E1 E2 : DrawEvent p}
    (h : ∀ S θ v, 0 < v → E1 S θ v → E2 S θ v) : postProb D E1 ≤ postProb D E2 := by
  unfold postProb
  have h1 := postNum_mono D h
  have h2 : postNum D E2 ≤ postNum D (fun _ _ _ => True) :=
    postNum_mono D (fun _ _ _ _ _ => trivial)
  have h3 : postNum D E2 / postNum D (fun _ _ _ => True) ≤ 1 :=
    ENNReal.div_le_of_le_mul (by simpa using h2)
  refine ENNReal.toReal_mono (ne_top_of_le_ne_top ENNReal.one_ne_top h3) ?_
  exact ENNReal.div_le_div_right h1 _

/-- `d₁ + 1 ≤ n` in the range `t ≤ √n`, `2 s log n ≤ t`, `n ≥ 1600`. -/
lemma d_succ_le {s : ℕ} {t : ℝ} (hn : 1600 ≤ n) (hL : 1 ≤ Real.log n) (ht0 : 0 ≤ t)
    (ht : t ≤ Real.sqrt n) (hs : 2 * (s : ℝ) * Real.log n ≤ t) :
    2 * s + ⌈32 * t / Real.log n⌉₊ + 1 ≤ n := by
  have hnR : (1600 : ℝ) ≤ n := by exact_mod_cast hn
  set r := Real.sqrt n with hr
  have hr2 : r ^ 2 = n := Real.sq_sqrt (by linarith)
  have hr40 : 40 ≤ r := by
    rw [hr]; apply Real.le_sqrt_of_sq_le; linarith
  have hL0 : 0 < Real.log n := by linarith
  have h2s : 2 * (s : ℝ) ≤ r := by
    have : 2 * (s : ℝ) * 1 ≤ 2 * (s : ℝ) * Real.log n :=
      mul_le_mul_of_nonneg_left hL (by positivity)
    linarith
  have hm : (⌈32 * t / Real.log n⌉₊ : ℝ) ≤ 32 * r + 1 := by
    have h1 := (Nat.ceil_lt_add_one (a := 32 * t / Real.log n) (by positivity)).le
    have h2 : 32 * t / Real.log n ≤ 32 * t := by
      rw [div_le_iff₀ hL0]; nlinarith
    linarith
  have : ((2 * s + ⌈32 * t / Real.log n⌉₊ + 1 : ℕ) : ℝ) ≤ n := by
    push_cast
    nlinarith
  exact_mod_cast this

lemma etaSq_le {P s : ℕ} {A t : ℝ} (hA : 1 ≤ A) (hn : 3 ≤ n) (hP2 : 2 ≤ P)
    (hP : (P : ℝ) ≤ (n : ℝ) ^ A) (ht : 16 * Real.log n ≤ t) (hs : 2 * (s : ℝ) * Real.log n ≤ t) :
    etaSq P n (min P (2 * s + ⌈32 * t / Real.log n⌉₊)) (Real.exp (-t))
      ≤ 4 * (34 * (A + 9) + 2) * (t / n) := by
  have hnR : (3 : ℝ) ≤ n := by exact_mod_cast hn
  have hn0 : (0 : ℝ) < n := by linarith
  have hL := log_ge_one hn
  have hL0 : 0 < Real.log n := by linarith
  have ht0 : 16 ≤ t := by linarith
  set m := ⌈32 * t / Real.log n⌉₊ with hm
  set d := min P (2 * s + m) with hd
  have hm1 : 1 ≤ m := by
    rw [hm]; exact Nat.one_le_iff_ne_zero.mpr (Nat.pos_iff_ne_zero.mp (Nat.ceil_pos.mpr (by positivity)))
  have hd1 : 1 ≤ d := le_min (by omega) (by omega)
  have hdP : d ≤ P := min_le_left _ _
  have hdm : d ≤ 2 * s + m := min_le_right _ _
  have hd1R : (1 : ℝ) ≤ d := by exact_mod_cast hd1
  have hdPR : (d : ℝ) ≤ P := by exact_mod_cast hdP
  have hdmR : (d : ℝ) ≤ 2 * s + m := by exact_mod_cast hdm
  have hmR : (m : ℝ) ≤ 32 * t / Real.log n + 1 :=
    (Nat.ceil_lt_add_one (a := 32 * t / Real.log n) (by positivity)).le
  have hd0 : (0 : ℝ) < d := by linarith
  have hP0 : (0 : ℝ) < P := by linarith
  -- bound 1
  have hb1 : Real.log (Real.exp 1 * P / d) ≤ (A + 1) * Real.log n := by
    have h1 : Real.exp 1 * P / d ≤ Real.exp 1 * (n : ℝ) ^ A := by
      rw [div_le_iff₀ hd0]
      have : Real.exp 1 * (P : ℝ) ≤ Real.exp 1 * ((n : ℝ) ^ A) := by
        exact mul_le_mul_of_nonneg_left hP (Real.exp_pos 1).le
      have h5 : 0 ≤ Real.exp 1 * (n : ℝ) ^ A * ((d : ℝ) - 1) :=
        mul_nonneg (mul_nonneg (Real.exp_pos 1).le (Real.rpow_pos_of_pos hn0 A).le) (by linarith)
      nlinarith
    calc Real.log (Real.exp 1 * P / d) ≤ Real.log (Real.exp 1 * (n : ℝ) ^ A) :=
          Real.log_le_log (by positivity) h1
      _ = 1 + A * Real.log n := by
          rw [Real.log_mul (Real.exp_pos 1).ne' (Real.rpow_pos_of_pos hn0 A).ne', Real.log_exp,
            Real.log_rpow hn0]
      _ ≤ (A + 1) * Real.log n := by nlinarith
  -- bound 2
  have hb2 : Real.log (2 * Real.exp 1 * n / ((d : ℝ) + 1)) ≤ 2 * Real.log n := by
    have h1 : 2 * Real.exp 1 * n / ((d : ℝ) + 1) ≤ Real.exp 1 * n := by
      rw [div_le_iff₀ (by linarith)]
      have h5 : 0 ≤ Real.exp 1 * (n : ℝ) * ((d : ℝ) - 1) :=
        mul_nonneg (mul_nonneg (Real.exp_pos 1).le hn0.le) (by linarith)
      nlinarith
    calc Real.log (2 * Real.exp 1 * n / ((d : ℝ) + 1)) ≤ Real.log (Real.exp 1 * n) :=
          Real.log_le_log (by positivity) h1
      _ = 1 + Real.log n := by rw [Real.log_mul (Real.exp_pos 1).ne' hn0.ne', Real.log_exp]
      _ ≤ 2 * Real.log n := by linarith
  -- d log n ≤ 34 t
  have hdL : (d : ℝ) * Real.log n ≤ 34 * t := by
    have h1 : (d : ℝ) * Real.log n ≤ (2 * s + m) * Real.log n :=
      mul_le_mul_of_nonneg_right hdmR hL0.le
    have h2 : (m : ℝ) * Real.log n ≤ 32 * t + Real.log n := by
      have := mul_le_mul_of_nonneg_right hmR hL0.le
      have e : (32 * t / Real.log n + 1) * Real.log n = 32 * t + Real.log n := by
        field_simp
      linarith
    nlinarith
  have hLval : Lval P n d ≤ 34 * (A + 9) * t := by
    unfold Lval
    have e1 : (d : ℝ) * Real.log (Real.exp 1 * P / d) ≤ d * ((A + 1) * Real.log n) :=
      mul_le_mul_of_nonneg_left hb1 hd0.le
    have e2 : 2 * ((d : ℝ) + 1) * Real.log (2 * Real.exp 1 * n / ((d : ℝ) + 1))
        ≤ 2 * ((d : ℝ) + 1) * (2 * Real.log n) :=
      mul_le_mul_of_nonneg_left hb2 (by positivity)
    have hA0 : 0 ≤ A := by linarith
    have : (d : ℝ) * ((A + 1) * Real.log n) + 2 * ((d : ℝ) + 1) * (2 * Real.log n)
        ≤ (A + 9) * ((d : ℝ) * Real.log n) := by nlinarith [mul_nonneg hd0.le hL0.le]
    have h3 : (A + 9) * ((d : ℝ) * Real.log n) ≤ (A + 9) * (34 * t) :=
      mul_le_mul_of_nonneg_left hdL (by linarith)
    nlinarith
  have hlog4 : Real.log (4 / Real.exp (-t)) ≤ 2 * t := by
    rw [Real.log_div (by norm_num) (Real.exp_pos _).ne', Real.log_exp]
    have : Real.log 4 ≤ 4 - 1 := Real.log_le_sub_one_of_pos (by norm_num)
    linarith
  rw [etaSq_eq]
  have : 4 / (n : ℝ) * (Lval P n d + Real.log (4 / Real.exp (-t)))
      ≤ 4 / (n : ℝ) * (34 * (A + 9) * t + 2 * t) :=
    mul_le_mul_of_nonneg_left (by linarith) (by positivity)
  calc 4 / (n : ℝ) * (Lval P n d + Real.log (4 / Real.exp (-t)))
      ≤ 4 / (n : ℝ) * (34 * (A + 9) * t + 2 * t) := this
    _ = 4 * (34 * (A + 9) + 2) * (t / n) := by field_simp

end D1
end SmcBvs
