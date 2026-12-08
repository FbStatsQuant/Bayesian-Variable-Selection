import Mathlib

/-!
# Lemma T, Rademacher part (T.md (T2) and the swap-count of Proposition R, Step 2)

`rad_count` is Hoeffding's inequality for Rademacher sums in counting form; `swap_count` is the
counting bound for the sign patterns `σ` of one fixed pattern `t` (T.md Prop. R, Step 2).
-/

noncomputable section
open scoped BigOperators Classical
open Finset

namespace SmcBvs.Transfer

/-- The sign attached to a Boolean (`true` = swapped = sign `-1`). -/
def sgn (b : Bool) : ℝ := if b then -1 else 1

/-- (T2), counting form. -/
theorem rad_count {n : ℕ} (a : Fin n → ℝ) (w A : ℝ) (hw : 0 < w) (hA : 0 < A)
    (hAa : ∑ i, a i ^ 2 ≤ A) :
    ((Finset.univ.filter fun σ : Fin n → Bool => w ≤ ∑ i, sgn (σ i) * a i).card : ℝ)
      ≤ 2 ^ n * Real.exp (-(w ^ 2) / (2 * A)) := by
  set lam : ℝ := w / A with hlam
  have hlam0 : 0 < lam := by positivity
  have h1 : ((Finset.univ.filter fun σ : Fin n → Bool => w ≤ ∑ i, sgn (σ i) * a i).card : ℝ)
      ≤ ∑ σ : Fin n → Bool, Real.exp (lam * (∑ i, sgn (σ i) * a i - w)) := by
    rw [Finset.card_filter, Nat.cast_sum]
    refine Finset.sum_le_sum fun σ _ => ?_
    split_ifs with h
    · push_cast
      apply Real.one_le_exp
      exact mul_nonneg hlam0.le (by linarith)
    · push_cast
      exact (Real.exp_pos _).le
  have h2 : ∑ σ : Fin n → Bool, Real.exp (lam * (∑ i, sgn (σ i) * a i - w))
      = Real.exp (-(lam * w)) * ∏ i, (Real.exp (-(lam * a i)) + Real.exp (lam * a i)) := by
    have key : ∀ σ : Fin n → Bool, Real.exp (lam * (∑ i, sgn (σ i) * a i - w))
        = Real.exp (-(lam * w)) * ∏ i, Real.exp (lam * (sgn (σ i) * a i)) := by
      intro σ
      rw [← Real.exp_sum, ← Real.exp_add]
      congr 1
      rw [← Finset.mul_sum]; ring
    simp_rw [key]
    rw [← Finset.mul_sum]
    congr 1
    have := Finset.prod_univ_sum (fun _ : Fin n => (Finset.univ : Finset Bool))
      (fun i b => Real.exp (lam * (sgn b * a i)))
    rw [Fintype.piFinset_univ] at this
    rw [← this]
    refine Finset.prod_congr rfl fun i _ => ?_
    rw [Fintype.sum_bool]
    simp [sgn]
  have h3 : ∏ i, (Real.exp (-(lam * a i)) + Real.exp (lam * a i))
      ≤ ∏ i : Fin n, (2 * Real.exp ((lam * a i) ^ 2 / 2)) := by
    refine Finset.prod_le_prod₀ (fun i _ => by positivity) fun i _ => ?_
    have := Real.cosh_le_exp_half_sq (lam * a i)
    rw [Real.cosh_eq] at this
    linarith
  have h4 : ∏ i : Fin n, (2 * Real.exp ((lam * a i) ^ 2 / 2))
      = 2 ^ n * Real.exp (∑ i, (lam * a i) ^ 2 / 2) := by
    rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, Fintype.card_fin,
      Real.exp_sum]
  have h5 : ∑ i, (lam * a i) ^ 2 / 2 ≤ lam ^ 2 * A / 2 := by
    have : ∑ i, (lam * a i) ^ 2 / 2 = lam ^ 2 / 2 * ∑ i, a i ^ 2 := by
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl fun i _ => by ring
    rw [this]
    have : 0 ≤ lam ^ 2 / 2 := by positivity
    nlinarith
  calc _ ≤ _ := h1
    _ = _ := h2
    _ ≤ Real.exp (-(lam * w)) * (2 ^ n * Real.exp (∑ i, (lam * a i) ^ 2 / 2)) := by
        rw [← h4]; gcongr
    _ ≤ Real.exp (-(lam * w)) * (2 ^ n * Real.exp (lam ^ 2 * A / 2)) := by
        gcongr
    _ = 2 ^ n * Real.exp (-(w ^ 2) / (2 * A)) := by
        rw [mul_left_comm, ← Real.exp_add]
        congr 2
        rw [hlam]; field_simp; ring

/-- `0/1` value of a Boolean. -/
def b01 (b : Bool) : ℝ := if b then 1 else 0

/-- The numbers of points of the two halves after the swap `σ` (`σ i = true` exchanges the `i`th pair). -/
def K1 {n : ℕ} (t : Fin n → Bool × Bool) (σ : Fin n → Bool) : ℝ :=
  ∑ i, if σ i then b01 (t i).2 else b01 (t i).1

def K2 {n : ℕ} (t : Fin n → Bool × Bool) (σ : Fin n → Bool) : ℝ :=
  ∑ i, if σ i then b01 (t i).1 else b01 (t i).2

/-- Proposition R, Step 2: the counting bound over the sign patterns for one trace pattern. -/
theorem swap_count {n : ℕ} (t : Fin n → Bool × Bool) (η2 : ℝ) (hη : 0 < η2) :
    ((Finset.univ.filter fun σ : Fin n → Bool =>
        (4 / 5) * (2 * K1 t σ + n * η2) < K2 t σ).card : ℝ)
      ≤ 2 ^ n * Real.exp (-(48 * n * η2 / 169)) := by
  set N : ℝ := ∑ i, (b01 (t i).1 + b01 (t i).2) with hN
  have hb : ∀ i, 0 ≤ b01 (t i).1 ∧ 0 ≤ b01 (t i).2 := by
    intro i; unfold b01; split_ifs <;> simp
  have hN0 : 0 ≤ N := Finset.sum_nonneg fun i _ => add_nonneg (hb i).1 (hb i).2
  set a : Fin n → ℝ := fun i => b01 (t i).2 - b01 (t i).1 with ha
  have hKsum : ∀ σ, K1 t σ + K2 t σ = N := by
    intro σ
    rw [hN, K1, K2, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    split_ifs <;> ring
  have hKdiff : ∀ σ, K2 t σ - K1 t σ = ∑ i, sgn (σ i) * a i := by
    intro σ
    rw [K1, K2, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    simp only [ha, sgn]
    split_ifs <;> ring
  have hsq : ∑ i, a i ^ 2 ≤ N := by
    rw [hN]
    refine Finset.sum_le_sum fun i _ => ?_
    simp only [ha, b01]
    split_ifs <;> simp
  rcases hN0.eq_or_lt with h0 | hpos
  · -- N = 0: all indicators vanish, the condition is never met
    have : (Finset.univ.filter fun σ : Fin n → Bool =>
        (4 / 5) * (2 * K1 t σ + n * η2) < K2 t σ) = ∅ := by
      rw [Finset.filter_eq_empty_iff]
      intro σ _
      have h1 : 0 ≤ K1 t σ := Finset.sum_nonneg fun i _ => by
        split_ifs <;> [exact (hb i).2; exact (hb i).1]
      have h2 : 0 ≤ K2 t σ := Finset.sum_nonneg fun i _ => by
        split_ifs <;> [exact (hb i).1; exact (hb i).2]
      have := hKsum σ
      have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
      nlinarith [mul_nonneg hn hη.le]
    rw [this]
    simp only [Finset.card_empty, Nat.cast_zero]
    positivity
  · set w : ℝ := (3 * N + 8 * n * η2) / 13 with hw
    have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    have hw0 : 0 < w := by rw [hw]; have := mul_nonneg hn hη.le; positivity
    have hsub : (Finset.univ.filter fun σ : Fin n → Bool =>
        (4 / 5) * (2 * K1 t σ + n * η2) < K2 t σ) ⊆
        Finset.univ.filter fun σ : Fin n → Bool => w ≤ ∑ i, sgn (σ i) * a i := by
      intro σ hσ
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hσ ⊢
      rw [← hKdiff]
      have := hKsum σ
      rw [hw]
      linarith
    refine (Nat.cast_le.mpr (Finset.card_le_card hsub)).trans ?_
    refine (rad_count a w N hw0 hpos hsq).trans ?_
    gcongr
    -- exponent comparison
    have h169 : 48 * n * η2 / 169 ≤ w ^ 2 / (2 * N) := by
      rw [div_le_div_iff₀ (by norm_num) (by positivity), hw]
      have : 0 ≤ (3 * N - 8 * n * η2) ^ 2 := sq_nonneg _
      nlinarith [this]
    have : -(w ^ 2) / (2 * N) = -(w ^ 2 / (2 * N)) := by ring
    rw [this]
    linarith

end SmcBvs.Transfer
