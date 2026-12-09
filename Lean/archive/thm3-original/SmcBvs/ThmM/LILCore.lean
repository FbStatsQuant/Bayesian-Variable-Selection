/-
SMC-BVS Lean, Theorem 3 (`thm:mis`), input (I-6): the sharp upper Hartman–Wintner law of the
iterated logarithm, proved from Mathlib only.

For i.i.d. real `W i` with mean `0` and finite second moment `ς² = E[W 0 ^ 2]`,
`limsup_n |∑_{i<n} W i| / √(2 n log log n) ≤ ς` almost surely.

Proof route (elementary; no martingale embedding):
* weights `bW j = √((j+1) L j)` with `L x = max 1 (log log x)`, partial sums `sW n = ∑_{j<n} 1/bW j`,
  truncation levels `c j = τ sW (j+1)` (monotone by construction);
* the tail parts `Z j = X j 1{|X j| > c j}` satisfy `E ∑ |Z j| / bW j ≤ E X² / τ`, hence are a.s.
  summable against `bW`; the nonnegative Kronecker lemma makes their partial sums `o(bW n)`;
* the truncated centred parts `Y j` are bounded by `2 c j`, so `exp u ≤ 1 + u + u²/2 (1+η)` gives
  `E exp(λ Y j) ≤ exp(λ² (1+η)/2)`;
* an elementary exponential maximal inequality (first-passage decomposition + independence of
  disjoint blocks) bounds `P(max_{m ≤ N} S m ≥ a) ≤ e^{-λ a} E e^{λ S N}`;
* geometric blocks `N k = ⌊ρ^k⌋₊` and the first Borel–Cantelli lemma.
-/
import Mathlib.Probability.Moments.Basic
import Mathlib.Probability.Moments.Variance
import Mathlib.Probability.Independence.Integration
import Mathlib.Probability.IdentDistrib
import Mathlib.MeasureTheory.OuterMeasure.BorelCantelli
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Constructions.Polish.Basic

namespace SmcBvs.ThmM

open MeasureTheory ProbabilityTheory Filter Finset
open scoped ENNReal Topology

/-! ### 1. Deterministic lemmas -/

/-- The iterated-logarithm weight `L x = max 1 (log log x)`. -/
noncomputable def lilL (x : ℝ) : ℝ := max 1 (Real.log (Real.log x))

lemma one_le_lilL (x : ℝ) : 1 ≤ lilL x := le_max_left _ _

lemma lilL_pos (x : ℝ) : 0 < lilL x := lt_of_lt_of_le one_pos (one_le_lilL x)

lemma log_pos_of_one_lt_loglog {x : ℝ} (hx : 1 ≤ x) {c : ℝ} (hc : 0 ≤ c)
    (h : c < Real.log (Real.log x)) : 0 < Real.log x := by
  rcases (Real.log_nonneg hx).eq_or_lt with h0 | h0
  · rw [← h0, Real.log_zero] at h; linarith
  · exact h0

lemma lilL_mono {x y : ℝ} (hx : 1 ≤ x) (hxy : x ≤ y) : lilL x ≤ lilL y := by
  unfold lilL
  rcases le_or_gt (Real.log (Real.log x)) 1 with h | h
  · exact max_le (le_max_left _ _) (h.trans (le_max_left _ _))
  · have hlx : 0 < Real.log x := log_pos_of_one_lt_loglog hx zero_le_one h
    have h1 : Real.log x ≤ Real.log y := Real.log_le_log (by linarith) hxy
    exact max_le_max le_rfl (Real.log_le_log hlx h1)

lemma lilL_natCast_zero : lilL ((0 : ℕ) : ℝ) = 1 := by
  simp [lilL]

lemma lilL_mono_nat {i j : ℕ} (hij : i ≤ j) : lilL (i : ℝ) ≤ lilL (j : ℝ) := by
  rcases Nat.eq_zero_or_pos i with rfl | hi
  · rw [lilL_natCast_zero]; exact one_le_lilL _
  · exact lilL_mono (by exact_mod_cast hi) (by exact_mod_cast hij)

lemma lilL_le_two_mul_sqrt {x : ℝ} (hx : 1 ≤ x) : lilL x ≤ 2 * lilL (Real.sqrt x) := by
  unfold lilL
  rcases le_or_gt (Real.log (Real.log x)) 2 with h | h
  · have := le_max_left 1 (Real.log (Real.log (Real.sqrt x)))
    exact max_le (by linarith) (by linarith)
  · have hlx : 0 < Real.log x := log_pos_of_one_lt_loglog hx zero_le_two h
    have hs : Real.log (Real.sqrt x) = Real.log x / 2 := Real.log_sqrt (by linarith)
    have hd : Real.log (Real.log x / 2) = Real.log (Real.log x) - Real.log 2 :=
      Real.log_div hlx.ne' two_ne_zero
    have hl2 : Real.log 2 < 1 := by have := Real.log_two_lt_d9; linarith
    rw [hs, hd]
    have h1 := le_max_left 1 (Real.log (Real.log x) - Real.log 2)
    have h2 := le_max_right 1 (Real.log (Real.log x) - Real.log 2)
    exact max_le (by linarith) (by linarith)

lemma lilL_le_one_add {x : ℝ} (hx : 1 ≤ x) : lilL x ≤ 1 + 2 * Real.sqrt x := by
  have hs0 := Real.sqrt_nonneg x
  have hlog : Real.log x ≤ 2 * Real.sqrt x := by
    have h1 : Real.log (Real.sqrt x) ≤ Real.sqrt x - 1 :=
      Real.log_le_sub_one_of_pos (Real.sqrt_pos.mpr (by linarith))
    rw [Real.log_sqrt (by linarith)] at h1
    linarith
  unfold lilL
  refine max_le (by linarith) ?_
  rcases le_or_gt (Real.log x) 0 with h | h
  · have : Real.log x = 0 := le_antisymm h (Real.log_nonneg hx)
    rw [this, Real.log_zero]; linarith
  · have := Real.log_le_sub_one_of_pos h
    linarith

lemma sum_inv_sqrt_le (n : ℕ) :
    ∑ j ∈ range n, 1 / Real.sqrt ((j : ℝ) + 1) ≤ 2 * Real.sqrt n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ]
    have ha := Real.sqrt_nonneg (n : ℝ)
    have hb : 0 < Real.sqrt ((n : ℝ) + 1) := Real.sqrt_pos.mpr (by positivity)
    have hsa := Real.sq_sqrt (Nat.cast_nonneg n : (0 : ℝ) ≤ n)
    have hsb := Real.sq_sqrt (by positivity : (0 : ℝ) ≤ (n : ℝ) + 1)
    have key : 1 / Real.sqrt ((n : ℝ) + 1) ≤ 2 * Real.sqrt ((n : ℝ) + 1) - 2 * Real.sqrt n := by
      rw [div_le_iff₀ hb]
      nlinarith [sq_nonneg (Real.sqrt ((n : ℝ) + 1) - Real.sqrt n)]
    push_cast
    linarith

/-- Kronecker weights `bW j = √((j+1) L j)`. -/
noncomputable def bW (j : ℕ) : ℝ := Real.sqrt (((j : ℝ) + 1) * lilL j)

/-- Partial sums `sW n = ∑_{j<n} 1 / bW j`. -/
noncomputable def sW (n : ℕ) : ℝ := ∑ j ∈ range n, 1 / bW j

lemma bW_pos (j : ℕ) : 0 < bW j :=
  Real.sqrt_pos.mpr (mul_pos (by positivity) (lilL_pos _))

lemma bW_mono : Monotone bW := by
  intro i j hij
  apply Real.sqrt_le_sqrt
  have hij' : (i : ℝ) ≤ j := by exact_mod_cast hij
  exact mul_le_mul (by linarith) (lilL_mono_nat hij) (lilL_pos _).le (by positivity)

lemma bW_tendsto : Tendsto bW atTop atTop := by
  rw [tendsto_atTop]
  intro C
  filter_upwards [eventually_ge_atTop ⌈C ^ 2⌉₊] with n hn
  have h1 : C ^ 2 ≤ (n : ℝ) := (Nat.ceil_le.mp hn)
  have h2 := one_le_lilL (n : ℝ)
  have h3 : C ^ 2 ≤ ((n : ℝ) + 1) * lilL n := by nlinarith
  exact (le_abs_self C).trans (Real.abs_le_sqrt h3)

lemma bW_le (n : ℕ) (hn : 1 ≤ n) : bW n ≤ Real.sqrt (2 * n * lilL n) := by
  apply Real.sqrt_le_sqrt
  have : (1 : ℝ) ≤ n := by exact_mod_cast hn
  have := lilL_pos (n : ℝ)
  nlinarith

lemma sW_succ (j : ℕ) : sW (j + 1) = sW j + 1 / bW j := by
  simp [sW, sum_range_succ]

lemma sW_zero : sW 0 = 0 := by simp [sW]

lemma sW_mono : Monotone sW := by
  apply monotone_nat_of_le_succ
  intro j
  rw [sW_succ]
  have := bW_pos j
  have : 0 < 1 / bW j := by positivity
  linarith

lemma sW_nonneg (n : ℕ) : 0 ≤ sW n := by
  rw [← sW_zero]; exact sW_mono (Nat.zero_le n)

/-- The one genuine estimate on the weights: `sW N ≤ 8 √(N / L N)`. -/
lemma sW_le (N : ℕ) (hN : 1 ≤ N) : sW N ≤ 8 * Real.sqrt ((N : ℝ) / lilL N) := by
  set x : ℝ := (N : ℝ) with hxdef
  have hx1 : (1 : ℝ) ≤ x := by rw [hxdef]; exact_mod_cast hN
  set M : ℕ := ⌈Real.sqrt x⌉₊ with hMdef
  have hsx1 : 1 ≤ Real.sqrt x := Real.one_le_sqrt.mpr hx1
  have hsq : Real.sqrt x ^ 2 = x := Real.sq_sqrt (by linarith)
  have hsx_le : Real.sqrt x ≤ x := by nlinarith
  have hMN : M ≤ N := Nat.ceil_le.mpr hsx_le
  have hM_lt : (M : ℝ) < Real.sqrt x + 1 := Nat.ceil_lt_add_one (Real.sqrt_nonneg x)
  have hM_ge : Real.sqrt x ≤ M := Nat.le_ceil _
  have hL := lilL_pos x
  have hLle := lilL_le_one_add hx1
  unfold sW
  rw [← sum_range_add_sum_Ico _ hMN]
  have h1 : ∑ j ∈ range M, 1 / bW j ≤ 2 * Real.sqrt M := by
    refine le_trans (sum_le_sum fun j _ => ?_) (sum_inv_sqrt_le M)
    apply one_div_le_one_div_of_le (Real.sqrt_pos.mpr (by positivity))
    apply Real.sqrt_le_sqrt
    have := one_le_lilL (j : ℝ)
    have : (0 : ℝ) ≤ j := Nat.cast_nonneg j
    nlinarith
  have h2 : ∑ j ∈ Ico M N, 1 / bW j ≤ Real.sqrt (2 / lilL x) * (2 * Real.sqrt x) := by
    have hterm : ∀ j ∈ Ico M N,
        1 / bW j ≤ Real.sqrt (2 / lilL x) * (1 / Real.sqrt ((j : ℝ) + 1)) := by
      intro j hj
      have hjM : M ≤ j := (mem_Ico.mp hj).1
      have hLj : lilL x ≤ 2 * lilL j := by
        have hjM' : (M : ℝ) ≤ (j : ℝ) := by exact_mod_cast hjM
        have := lilL_mono hsx1 (le_trans hM_ge hjM')
        linarith [lilL_le_two_mul_sqrt hx1]
      have hLj0 := lilL_pos (j : ℝ)
      have hj1 : (0 : ℝ) < (j : ℝ) + 1 := by positivity
      rw [bW, one_div, ← Real.sqrt_inv, one_div, ← Real.sqrt_inv,
        ← Real.sqrt_mul (by positivity)]
      apply Real.sqrt_le_sqrt
      rw [inv_eq_one_div, inv_eq_one_div, div_mul_div_comm, mul_one,
        div_le_div_iff₀ (by positivity) (by positivity)]
      nlinarith
    refine le_trans (sum_le_sum hterm) ?_
    rw [← mul_sum]
    apply mul_le_mul_of_nonneg_left _ (Real.sqrt_nonneg _)
    refine le_trans ?_ (sum_inv_sqrt_le N)
    apply sum_le_sum_of_subset_of_nonneg
    · intro j hj; exact mem_range.mpr (mem_Ico.mp hj).2
    · intro j _ _; positivity
  -- combine
  have hw := Real.sq_sqrt (div_nonneg (by linarith : (0 : ℝ) ≤ x) hL.le)
  have hw0 := Real.sqrt_nonneg (x / lilL x)
  have hu := Real.sq_sqrt (Nat.cast_nonneg M : (0 : ℝ) ≤ M)
  have hu0 := Real.sqrt_nonneg (M : ℝ)
  have hA : 4 * (M : ℝ) * lilL x ≤ 25 * x := by
    have hM0 : (0 : ℝ) ≤ M := Nat.cast_nonneg M
    have : (M : ℝ) * lilL x ≤ (Real.sqrt x + 1) * (1 + 2 * Real.sqrt x) := by
      apply mul_le_mul hM_lt.le hLle hL.le (by positivity)
    nlinarith
  have hA' : 4 * (M : ℝ) ≤ 25 * (x / lilL x) := by
    rw [← mul_div_assoc, le_div_iff₀ hL]; linarith
  have hB : 2 * Real.sqrt M ≤ 5 * Real.sqrt (x / lilL x) := by
    nlinarith [sq_nonneg (2 * Real.sqrt M - 5 * Real.sqrt (x / lilL x))]
  have hC : Real.sqrt (2 / lilL x) * (2 * Real.sqrt x) ≤ 3 * Real.sqrt (x / lilL x) := by
    have hr : Real.sqrt (2 / lilL x) * Real.sqrt x = Real.sqrt (2 * (x / lilL x)) := by
      rw [← Real.sqrt_mul (by positivity)]; congr 1; ring
    have hr2 := Real.sq_sqrt (by positivity : (0 : ℝ) ≤ 2 * (x / lilL x))
    have hr0 := Real.sqrt_nonneg (2 * (x / lilL x))
    have : Real.sqrt (2 / lilL x) * (2 * Real.sqrt x) = 2 * Real.sqrt (2 * (x / lilL x)) := by
      rw [← hr]; ring
    rw [this]
    nlinarith [sq_nonneg (2 * Real.sqrt (2 * (x / lilL x)) - 3 * Real.sqrt (x / lilL x))]
  linarith

/-- `exp u ≤ 1 + u + u²/2 (1+η)` for `|u| ≤ η ≤ 1` (third-order Taylor bound). -/
lemma exp_taylor_upper {u η : ℝ} (hη : η ≤ 1) (hu : |u| ≤ η) :
    Real.exp u ≤ 1 + u + u ^ 2 / 2 * (1 + η) := by
  have hu1 : |u| ≤ 1 := hu.trans hη
  have h := Real.exp_bound hu1 (n := 3) (by norm_num)
  norm_num [Finset.sum_range_succ, Nat.factorial] at h
  have h' := (abs_le.mp h).2
  have h3 : |u| ^ 3 ≤ u ^ 2 * η := by
    have : |u| ^ 3 = u ^ 2 * |u| := by rw [pow_succ, sq_abs]
    rw [this]; exact mul_le_mul_of_nonneg_left hu (sq_nonneg u)
  have hη0 : 0 ≤ η := (abs_nonneg u).trans hu
  nlinarith [sq_nonneg u, mul_nonneg (sq_nonneg u) hη0]

/-- Threshold sums: `∑_{j<n} 1{s(j+1) < y} (s(j+1) - s j) ≤ y` for monotone `s` with `s 0 = 0`. -/
lemma sum_ite_incr_le (s : ℕ → ℝ) (hs : Monotone s) (h0 : s 0 = 0) {y : ℝ} (hy : 0 ≤ y)
    (n : ℕ) : ∑ j ∈ range n, (if s (j + 1) < y then s (j + 1) - s j else 0) ≤ y := by
  have key : ∀ n, ∑ j ∈ range n, (if s (j + 1) < y then s (j + 1) - s j else 0) ≤ s n ∧
      ∑ j ∈ range n, (if s (j + 1) < y then s (j + 1) - s j else 0) ≤ y := by
    intro n
    induction n with
    | zero => simp [h0, hy]
    | succ n ih =>
      rw [sum_range_succ]
      split_ifs with h
      · constructor <;> linarith [ih.1]
      · have := hs (Nat.le_succ n)
        constructor <;> linarith [ih.1, ih.2]
  exact (key n).2

/-- **Kronecker's lemma** (nonnegative form): if `a ≥ 0`, `b > 0` is monotone with `b → ∞` and
`∑ a j / b j < ∞`, then eventually `∑_{j<n} a j ≤ δ b n`. -/
lemma kronecker_nonneg {a b : ℕ → ℝ} (ha : ∀ j, 0 ≤ a j) (hb : ∀ j, 0 < b j)
    (hbm : Monotone b) (hbt : Tendsto b atTop atTop) (hs : Summable (fun j => a j / b j))
    {δ : ℝ} (hδ : 0 < δ) : ∀ᶠ n in atTop, ∑ j ∈ range n, a j ≤ δ * b n := by
  have htail : Tendsto (fun m => ∑' j, a (j + m) / b (j + m)) atTop (𝓝 0) :=
    tendsto_sum_nat_add (fun j => a j / b j)
  obtain ⟨m, hm⟩ := (htail.eventually (gt_mem_nhds (half_pos hδ))).exists
  filter_upwards [hbt.eventually_ge_atTop (2 * (∑ j ∈ range m, a j) / δ),
    eventually_ge_atTop m] with n hn hmn
  rw [← sum_range_add_sum_Ico _ hmn]
  have h1 : ∑ j ∈ Ico m n, a j ≤ b n * (δ / 2) := by
    have hle : ∑ j ∈ Ico m n, a j ≤ ∑ j ∈ Ico m n, b n * (a j / b j) := by
      apply sum_le_sum
      intro j hj
      have hjn : j < n := (mem_Ico.mp hj).2
      have hbj := hbm hjn.le
      rw [← mul_div_assoc, le_div_iff₀ (hb j)]
      nlinarith [ha j]
    refine hle.trans ?_
    rw [← mul_sum]
    apply mul_le_mul_of_nonneg_left _ (hb n).le
    calc ∑ j ∈ Ico m n, a j / b j = ∑ j ∈ range (n - m), a (j + m) / b (j + m) := by
          rw [sum_Ico_eq_sum_range]; simp [add_comm]
      _ ≤ ∑' j, a (j + m) / b (j + m) :=
          Summable.sum_le_tsum _ (fun j _ => div_nonneg (ha _) (hb _).le)
            ((summable_nat_add_iff m).mpr hs)
      _ ≤ δ / 2 := hm.le
  have h2 : ∑ j ∈ range m, a j ≤ b n * (δ / 2) := by
    rw [div_le_iff₀ hδ] at hn
    linarith
  linarith

/-! ### 2. Elementary exponential maximal inequality -/

lemma integrable_of_abs_le {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω)
    (hP : IsProbabilityMeasure P) {f : Ω → ℝ} (hf : Measurable f) (C : ℝ)
    (h : ∀ ω, |f ω| ≤ C) : Integrable f P := by
  exact Integrable.of_bound hf.aestronglyMeasurable C (ae_of_all _ fun ω => by
    rw [Real.norm_eq_abs]; exact h ω)

lemma sum_subtype_range_ite {m k : ℕ} (hk : k ≤ m) (y : ℕ → ℝ) :
    ∑ i : ↥(range m), (if (i : ℕ) < k then y i else 0) = ∑ i ∈ range k, y i := by
  rw [Finset.sum_coe_sort (range m) (fun i => if i < k then y i else 0), ← Finset.sum_filter]
  congr 1
  ext i
  simp only [mem_filter, mem_range]
  omega

lemma measurable_sum_subtype_ite (m k : ℕ) :
    Measurable (fun y : ↥(range m) → ℝ => ∑ i : ↥(range m), (if (i : ℕ) < k then y i else 0)) := by
  apply Finset.measurable_sum
  intro i _
  by_cases h : (i : ℕ) < k
  · simp only [h, ite_true]; exact measurable_pi_apply _
  · simp only [h, ite_false]; exact measurable_const

/-- **Exponential maximal inequality** for partial sums of independent, bounded, centred
summands: `P(∃ m ≤ N, a ≤ S m) ≤ e^{-λ a} E[e^{λ S N}]`. -/
theorem doob_exp_maximal {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω)
    (hP : IsProbabilityMeasure P) (Y : ℕ → Ω → ℝ) (hmeas : ∀ i, Measurable (Y i))
    (hindep : iIndepFun Y P) (hbdd : ∀ i, ∃ C, ∀ ω, |Y i ω| ≤ C)
    (hmean : ∀ i, ∫ ω, Y i ω ∂P = 0) (N : ℕ) {lam a : ℝ} (hlam : 0 < lam) :
    P.real {ω | ∃ m ≤ N, a ≤ ∑ i ∈ range m, Y i ω} ≤
      Real.exp (-(lam * a)) * ∫ ω, Real.exp (lam * ∑ i ∈ range N, Y i ω) ∂P := by
  classical
  choose C hC using hbdd
  have hYint : ∀ i, Integrable (Y i) P := fun i => integrable_of_abs_le P hP (hmeas i) (C i) (hC i)
  have hsum_bd : ∀ (s : Finset ℕ) ω, |∑ i ∈ s, Y i ω| ≤ ∑ i ∈ s, C i := fun s ω =>
    (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun i _ => hC i ω)
  have hsum_meas : ∀ s : Finset ℕ, Measurable (fun ω => ∑ i ∈ s, Y i ω) := fun s =>
    Finset.measurable_sum _ (fun i _ => hmeas i)
  have hexp_int : ∀ (s : Finset ℕ),
      Integrable (fun ω => Real.exp (lam * ∑ i ∈ s, Y i ω)) P := by
    intro s
    refine integrable_of_abs_le P hP ?_ (Real.exp (lam * ∑ i ∈ s, C i)) fun ω => ?_
    · exact (measurable_const.mul (hsum_meas s)).exp
    · rw [abs_of_pos (Real.exp_pos _), Real.exp_le_exp]
      exact mul_le_mul_of_nonneg_left ((le_abs_self _).trans (hsum_bd s ω)) hlam.le
  -- first-passage events
  set A : ℕ → Set Ω := fun m =>
    {ω | (∀ k < m, ∑ i ∈ range k, Y i ω < a) ∧ a ≤ ∑ i ∈ range m, Y i ω} with hAdef
  have hAmeas : ∀ m, MeasurableSet (A m) := by
    intro m
    have : A m = (⋂ k ∈ range m, {ω | ∑ i ∈ range k, Y i ω < a}) ∩
        {ω | a ≤ ∑ i ∈ range m, Y i ω} := by
      ext ω; simp [hAdef]
    rw [this]
    exact (Finset.measurableSet_biInter _ fun k _ =>
      measurableSet_lt (hsum_meas _) measurable_const).inter
      (measurableSet_le measurable_const (hsum_meas _))
  have hunion : {ω | ∃ m ≤ N, a ≤ ∑ i ∈ range m, Y i ω} = ⋃ m ∈ range (N + 1), A m := by
    ext ω
    simp only [Set.mem_ofPred_eq, Set.mem_iUnion, mem_range, hAdef, exists_prop]
    constructor
    · rintro ⟨m, hmN, hm⟩
      have hex : ∃ m, a ≤ ∑ i ∈ range m, Y i ω := ⟨m, hm⟩
      refine ⟨Nat.find hex, ?_, fun k hk => lt_of_not_ge (Nat.find_min hex hk),
        Nat.find_spec hex⟩
      have := Nat.find_min' hex hm
      omega
    · rintro ⟨m, hm, -, h⟩
      exact ⟨m, by omega, h⟩
  have hdisj : (↑(range (N + 1)) : Set ℕ).PairwiseDisjoint A := by
    intro m _ m' _ hne
    rw [Function.onFun, Set.disjoint_left]
    rintro ω ⟨h1, h2⟩ ⟨h1', h2'⟩
    rcases lt_or_gt_of_ne hne with h | h
    · exact absurd h2 (not_le.mpr (h1' m h))
    · exact absurd h2' (not_le.mpr (h1 m' h))
  -- the key estimate on each first-passage event
  have hkey : ∀ m ≤ N, Real.exp (lam * a) * P.real (A m) ≤
      ∫ ω in A m, Real.exp (lam * ∑ i ∈ range N, Y i ω) ∂P := by
    intro m hmN
    set f1 : Ω → ℝ := (A m).indicator (fun ω => Real.exp (lam * ∑ i ∈ range m, Y i ω))
      with hf1
    set g1 : Ω → ℝ := fun ω => Real.exp (lam * ∑ i ∈ Ico m N, Y i ω) with hg1
    have hf1int : Integrable f1 P := (hexp_int (range m)).indicator (hAmeas m)
    have hg1int : Integrable g1 P := hexp_int (Ico m N)
    -- independence of the two blocks
    have hind : IndepFun f1 g1 P := by
      have hdj : Disjoint (range m) (Ico m N) := by
        rw [Finset.disjoint_left]
        intro i hi hi'
        simp only [mem_range, mem_Ico] at hi hi'
        omega
      have h0 := hindep.indepFun_finset (range m) (Ico m N) hdj hmeas
      set T : ℕ → (↥(range m) → ℝ) → ℝ :=
        fun k y => ∑ i : ↥(range m), (if (i : ℕ) < k then y i else 0) with hT
      have hTmeas : ∀ k, Measurable (T k) := fun k => measurable_sum_subtype_ite m k
      set B : Set (↥(range m) → ℝ) := {y | (∀ k < m, T k y < a) ∧ a ≤ T m y} with hB
      have hBmeas : MeasurableSet B := by
        have : B = (⋂ k ∈ range m, {y | T k y < a}) ∩ {y | a ≤ T m y} := by
          ext y; simp [hB]
        rw [this]
        exact (Finset.measurableSet_biInter _ fun k _ =>
          measurableSet_lt (hTmeas k) measurable_const).inter
          (measurableSet_le measurable_const (hTmeas m))
      set φ : (↥(range m) → ℝ) → ℝ := B.indicator (fun y => Real.exp (lam * T m y)) with hφ
      have hφmeas : Measurable φ := ((measurable_const.mul (hTmeas m)).exp).indicator hBmeas
      set ψ : (↥(Ico m N) → ℝ) → ℝ := fun z => Real.exp (lam * ∑ i : ↥(Ico m N), z i) with hψ
      have hψmeas : Measurable ψ :=
        (measurable_const.mul (Finset.measurable_sum _ fun i _ => measurable_pi_apply i)).exp
      have h1 := h0.comp hφmeas hψmeas
      have hTv : ∀ ω, ∀ k ≤ m, T k (fun i : ↥(range m) => Y i ω) = ∑ i ∈ range k, Y i ω := by
        intro ω k hk
        simp only [hT]
        exact sum_subtype_range_ite hk (fun i => Y i ω)
      have e1 : f1 = φ ∘ (fun ω (i : ↥(range m)) => Y i ω) := by
        funext ω
        simp only [Function.comp, hf1, hφ, Set.indicator]
        have hmem : ω ∈ A m ↔ (fun i : ↥(range m) => Y i ω) ∈ B := by
          simp only [hAdef, hB, Set.mem_ofPred_eq]
          constructor
          · rintro ⟨h1, h2⟩
            refine ⟨fun k hk => ?_, ?_⟩
            · rw [hTv ω k hk.le]; exact h1 k hk
            · rw [hTv ω m le_rfl]; exact h2
          · rintro ⟨h1, h2⟩
            refine ⟨fun k hk => ?_, ?_⟩
            · rw [← hTv ω k hk.le]; exact h1 k hk
            · rw [← hTv ω m le_rfl]; exact h2
        by_cases h : ω ∈ A m
        · simp only [h, hmem.mp h, ite_true, hTv ω m le_rfl]
        · have h' : (fun i : ↥(range m) => Y i ω) ∉ B := fun h' => h (hmem.mpr h')
          simp only [h, h', ite_false]
      have e2 : g1 = ψ ∘ (fun ω (i : ↥(Ico m N)) => Y i ω) := by
        funext ω
        simp only [Function.comp, hg1, hψ]
        congr 2
        exact (Finset.sum_coe_sort (Ico m N) (fun i => Y i ω)).symm
      rw [e1, e2]
      exact h1
    have hmul : ∫ ω, (f1 * g1) ω ∂P = (∫ ω, f1 ω ∂P) * ∫ ω, g1 ω ∂P :=
      hind.integral_mul_eq_mul_integral hf1int.aestronglyMeasurable hg1int.aestronglyMeasurable
    -- `E g1 ≥ 1`
    have hg1ge : 1 ≤ ∫ ω, g1 ω ∂P := by
      have hsi : Integrable (fun ω => ∑ i ∈ Ico m N, Y i ω) P :=
        integrable_finsetSum _ (fun i _ => hYint i)
      have hsum0 : ∫ ω, ∑ i ∈ Ico m N, Y i ω ∂P = 0 := by
        rw [integral_finsetSum _ (fun i _ => hYint i)]
        simp [hmean]
      have hlin : ∫ ω, (1 + lam * ∑ i ∈ Ico m N, Y i ω) ∂P = 1 := by
        rw [integral_add (integrable_const _) (hsi.const_mul lam), integral_const,
          integral_const_mul, hsum0]
        simp
      rw [← hlin]
      refine integral_mono ((integrable_const _).add (hsi.const_mul lam)) hg1int fun ω => ?_
      simp only [hg1]
      linarith [Real.add_one_le_exp (lam * ∑ i ∈ Ico m N, Y i ω)]
    have hf1nn : 0 ≤ ∫ ω, f1 ω ∂P :=
      integral_nonneg fun ω => Set.indicator_nonneg (fun ω _ => (Real.exp_pos _).le) ω
    -- `e^{λ a} P(A m) ≤ E f1`
    have hlow : Real.exp (lam * a) * P.real (A m) ≤ ∫ ω, f1 ω ∂P := by
      have hc : ∫ ω, (A m).indicator (fun _ => Real.exp (lam * a)) ω ∂P =
          P.real (A m) * Real.exp (lam * a) := by
        rw [integral_indicator_const _ (hAmeas m), smul_eq_mul]
      rw [mul_comm, ← hc]
      refine integral_mono ((integrable_const _).indicator (hAmeas m)) hf1int fun ω => ?_
      simp only [hf1, Set.indicator]
      split_ifs with h
      · rw [Real.exp_le_exp]
        exact mul_le_mul_of_nonneg_left h.2 hlam.le
      · exact le_rfl
    have hprod : f1 * g1 = (A m).indicator (fun ω => Real.exp (lam * ∑ i ∈ range N, Y i ω)) := by
      funext ω
      simp only [Pi.mul_apply, hf1, hg1, Set.indicator]
      split_ifs with h
      · rw [← Real.exp_add, ← mul_add, sum_range_add_sum_Ico _ hmN]
      · simp
    calc Real.exp (lam * a) * P.real (A m) ≤ ∫ ω, f1 ω ∂P := hlow
      _ ≤ (∫ ω, f1 ω ∂P) * ∫ ω, g1 ω ∂P := le_mul_of_one_le_right hf1nn hg1ge
      _ = ∫ ω, (f1 * g1) ω ∂P := hmul.symm
      _ = ∫ ω in A m, Real.exp (lam * ∑ i ∈ range N, Y i ω) ∂P := by
          rw [hprod, integral_indicator (hAmeas m)]
  -- sum over the first-passage events
  have hE : P.real {ω | ∃ m ≤ N, a ≤ ∑ i ∈ range m, Y i ω} =
      ∑ m ∈ range (N + 1), P.real (A m) := by
    rw [hunion, measureReal_biUnion_finset hdisj (fun m _ => hAmeas m)]
  have hsumI : ∑ m ∈ range (N + 1), ∫ ω in A m, Real.exp (lam * ∑ i ∈ range N, Y i ω) ∂P =
      ∫ ω in ⋃ m ∈ range (N + 1), A m, Real.exp (lam * ∑ i ∈ range N, Y i ω) ∂P :=
    (integral_biUnion_finset _ (fun m _ => hAmeas m) hdisj
      (fun m _ => (hexp_int _).integrableOn)).symm
  have hle : ∫ ω in ⋃ m ∈ range (N + 1), A m, Real.exp (lam * ∑ i ∈ range N, Y i ω) ∂P ≤
      ∫ ω, Real.exp (lam * ∑ i ∈ range N, Y i ω) ∂P :=
    setIntegral_le_integral (hexp_int _) (ae_of_all _ fun ω => (Real.exp_pos _).le)
  have hmain : Real.exp (lam * a) * P.real {ω | ∃ m ≤ N, a ≤ ∑ i ∈ range m, Y i ω} ≤
      ∫ ω, Real.exp (lam * ∑ i ∈ range N, Y i ω) ∂P := by
    rw [hE, mul_sum]
    calc ∑ m ∈ range (N + 1), Real.exp (lam * a) * P.real (A m)
        ≤ ∑ m ∈ range (N + 1), ∫ ω in A m, Real.exp (lam * ∑ i ∈ range N, Y i ω) ∂P :=
          sum_le_sum fun m hm => hkey m (by rw [mem_range] at hm; omega)
      _ = _ := hsumI
      _ ≤ _ := hle
  have hpos := Real.exp_pos (lam * a)
  rw [Real.exp_neg, ← div_eq_inv_mul, le_div_iff₀ hpos]
  linarith

/-! ### 3. The bounded (truncated, centred) part: one block, then Borel–Cantelli -/

/-- One geometric block: for centred independent `Y j` with `E Y j² ≤ 1` and
`|Y j| ≤ 2 (ε/64) sW (j+1)`, the probability that a partial sum up to `N ≤ R` exceeds
`(1+ε) √(2 R ℓ)` is at most `exp (-(1+ε) ℓ)`, provided `ℓ ≤ L N`. -/
lemma block_prob_le {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω)
    (hP : IsProbabilityMeasure P) (Y : ℕ → Ω → ℝ) (hmeas : ∀ i, Measurable (Y i))
    (hindep : iIndepFun Y P) {ε : ℝ} (hε0 : 0 < ε) (hε1 : ε ≤ 1)
    (hbd : ∀ j ω, |Y j ω| ≤ 2 * (ε / 64) * sW (j + 1))
    (hmean : ∀ j, ∫ ω, Y j ω ∂P = 0) (hvar : ∀ j, ∫ ω, Y j ω ^ 2 ∂P ≤ 1)
    {R ℓ : ℝ} {N : ℕ} (hN1 : 1 ≤ N) (hNR : (N : ℝ) ≤ R) (hℓL : ℓ ≤ lilL N) (hℓ : 0 < ℓ) :
    P.real {ω | ∃ m ≤ N, (1 + ε) * Real.sqrt (2 * R * ℓ) ≤ ∑ i ∈ range m, Y i ω} ≤
      Real.exp (-(1 + ε) * ℓ) := by
  have hN1' : (1 : ℝ) ≤ N := by exact_mod_cast hN1
  have hR : 0 < R := by linarith
  have hLN := lilL_pos (N : ℝ)
  set lam : ℝ := Real.sqrt (2 * ℓ / R) with hlam
  have hlam0 : 0 < lam := Real.sqrt_pos.mpr (by positivity)
  have hlamsq : lam ^ 2 = 2 * ℓ / R := Real.sq_sqrt (by positivity)
  set a : ℝ := (1 + ε) * Real.sqrt (2 * R * ℓ) with ha
  have hlama : lam * a = 2 * (1 + ε) * ℓ := by
    have h1 : lam * Real.sqrt (2 * R * ℓ) = 2 * ℓ := by
      rw [hlam, ← Real.sqrt_mul (by positivity)]
      have : 2 * ℓ / R * (2 * R * ℓ) = (2 * ℓ) ^ 2 := by field_simp
      rw [this, Real.sqrt_sq (by positivity)]
    rw [ha, ← mul_assoc, mul_comm lam, mul_assoc, h1]; ring
  -- `λ √(N / L N) ≤ 2`
  have hlamw : lam * Real.sqrt ((N : ℝ) / lilL N) ≤ 2 := by
    have hw := Real.sq_sqrt (by positivity : (0 : ℝ) ≤ (N : ℝ) / lilL N)
    have hw0 := Real.sqrt_nonneg ((N : ℝ) / lilL N)
    have hsq : (lam * Real.sqrt ((N : ℝ) / lilL N)) ^ 2 ≤ 2 := by
      rw [mul_pow, hlamsq, hw, div_mul_div_comm, div_le_iff₀ (by positivity)]
      have : ℓ * (N : ℝ) ≤ lilL N * R := mul_le_mul hℓL hNR (by positivity) hLN.le
      nlinarith
    nlinarith [mul_nonneg hlam0.le hw0]
  -- uniform bound `|λ Y j| ≤ ε` for `j < N`
  have hYj : ∀ j < N, ∀ ω, |lam * Y j ω| ≤ ε := by
    intro j hj ω
    have hs : sW (j + 1) ≤ sW N := sW_mono (by omega)
    have hsN := sW_le N hN1
    rw [abs_mul, abs_of_pos hlam0]
    calc lam * |Y j ω| ≤ lam * (2 * (ε / 64) * (8 * Real.sqrt ((N : ℝ) / lilL N))) := by
          apply mul_le_mul_of_nonneg_left _ hlam0.le
          refine (hbd j ω).trans ?_
          apply mul_le_mul_of_nonneg_left (hs.trans hsN) (by positivity)
      _ = ε / 4 * (lam * Real.sqrt ((N : ℝ) / lilL N)) := by ring
      _ ≤ ε / 4 * 2 := mul_le_mul_of_nonneg_left hlamw (by positivity)
      _ ≤ ε := by linarith
  -- moment generating function of one summand
  set c : ℝ := lam ^ 2 * (1 + ε) / 2 with hc
  have hc0 : 0 ≤ c := by positivity
  have hYint : ∀ j, Integrable (Y j) P := fun j =>
    integrable_of_abs_le P hP (hmeas j) _ (hbd j)
  have hY2int : ∀ j, Integrable (fun ω => Y j ω ^ 2) P := fun j =>
    integrable_of_abs_le P hP ((hmeas j).pow_const 2) ((2 * (ε / 64) * sW (j + 1)) ^ 2)
      (fun ω => by
        rw [abs_of_nonneg (sq_nonneg _), ← sq_abs]
        exact pow_le_pow_left₀ (abs_nonneg _) (hbd j ω) 2)
  have hmgf : ∀ j < N, mgf (Y j) P lam ≤ Real.exp c := by
    intro j hj
    have hi0 : Integrable (fun _ : Ω => (1 : ℝ)) P := integrable_const _
    have hi1 : Integrable (fun ω => lam * Y j ω) P := (hYint j).const_mul lam
    have hi2 : Integrable (fun ω => c * Y j ω ^ 2) P := (hY2int j).const_mul c
    have hi01 : Integrable (fun ω => 1 + lam * Y j ω) P := hi0.add hi1
    have hint1 : Integrable (fun ω => 1 + lam * Y j ω + c * Y j ω ^ 2) P := hi01.add hi2
    have hval : ∫ ω, (1 + lam * Y j ω + c * Y j ω ^ 2) ∂P = 1 + c * ∫ ω, Y j ω ^ 2 ∂P := by
      rw [integral_add hi01 hi2, integral_add hi0 hi1, integral_const, integral_const_mul,
        integral_const_mul, hmean j]
      simp
    have hexpint : Integrable (fun ω => Real.exp (lam * Y j ω)) P := by
      refine integrable_of_abs_le P hP ((measurable_const.mul (hmeas j)).exp) (Real.exp ε)
        fun ω => ?_
      rw [abs_of_pos (Real.exp_pos _), Real.exp_le_exp]
      exact (le_abs_self _).trans (hYj j hj ω)
    calc mgf (Y j) P lam = ∫ ω, Real.exp (lam * Y j ω) ∂P := rfl
      _ ≤ ∫ ω, (1 + lam * Y j ω + c * Y j ω ^ 2) ∂P := by
          refine integral_mono hexpint hint1 fun ω => ?_
          have := exp_taylor_upper hε1 (hYj j hj ω)
          simp only [hc]
          nlinarith [this]
      _ = 1 + c * ∫ ω, Y j ω ^ 2 ∂P := hval
      _ ≤ 1 + c := by nlinarith [hvar j]
      _ ≤ Real.exp c := by linarith [Real.add_one_le_exp c]
  -- moment generating function of the block sum
  have hsum : ∫ ω, Real.exp (lam * ∑ i ∈ range N, Y i ω) ∂P ≤ Real.exp (N * c) := by
    have h1 : ∫ ω, Real.exp (lam * ∑ i ∈ range N, Y i ω) ∂P = mgf (∑ i ∈ range N, Y i) P lam := by
      simp only [mgf, Finset.sum_apply]
    rw [h1, hindep.mgf_sum hmeas]
    calc ∏ i ∈ range N, mgf (Y i) P lam ≤ ∏ _i ∈ range N, Real.exp c :=
          Finset.prod_le_prod₀ (fun i _ => mgf_nonneg) (fun i hi => hmgf i (mem_range.mp hi))
      _ = Real.exp (N * c) := by rw [prod_const, card_range, ← Real.exp_nat_mul]
  have hmax := doob_exp_maximal P hP Y hmeas hindep
    (fun i => ⟨_, hbd i⟩) hmean N (a := a) hlam0
  calc P.real {ω | ∃ m ≤ N, a ≤ ∑ i ∈ range m, Y i ω}
      ≤ Real.exp (-(lam * a)) * ∫ ω, Real.exp (lam * ∑ i ∈ range N, Y i ω) ∂P := hmax
    _ ≤ Real.exp (-(lam * a)) * Real.exp (N * c) :=
        mul_le_mul_of_nonneg_left hsum (Real.exp_pos _).le
    _ = Real.exp (-(lam * a) + N * c) := (Real.exp_add _ _).symm
    _ ≤ Real.exp (-(1 + ε) * ℓ) := by
        rw [Real.exp_le_exp, hlama]
        have hNc : (N : ℝ) * c ≤ R * c := mul_le_mul_of_nonneg_right hNR hc0
        have hRc : R * c = (1 + ε) * ℓ := by
          rw [hc, hlamsq]; field_simp
        nlinarith

lemma summable_exp_neg_lilL {ε : ℝ} (hε0 : 0 < ε) :
    Summable (fun k : ℕ => Real.exp (-(1 + ε) * lilL ((1 + ε) ^ k))) := by
  rw [← summable_nat_add_iff 1]
  have hlogρ : 0 < Real.log (1 + ε) := Real.log_pos (by linarith)
  have hbase : Summable (fun k : ℕ => ((k : ℝ) + 1) ^ (-(1 + ε))) := by
    have h := (summable_nat_add_iff 1).mpr (Real.summable_nat_rpow.mpr
      (by linarith : -(1 + ε) < -1))
    refine h.congr fun k => ?_
    push_cast; ring_nf
  refine Summable.of_nonneg_of_le (fun k => (Real.exp_pos _).le) (fun k => ?_)
    (hbase.mul_left (Real.log (1 + ε) ^ (-(1 + ε))))
  have hy0 : 0 < ((k : ℝ) + 1) * Real.log (1 + ε) := by positivity
  have hlogeq : Real.log ((1 + ε) ^ (k + 1)) = ((k : ℝ) + 1) * Real.log (1 + ε) := by
    rw [Real.log_pow]; push_cast; ring
  have hL : Real.log (((k : ℝ) + 1) * Real.log (1 + ε)) ≤ lilL ((1 + ε) ^ (k + 1)) := by
    rw [lilL, hlogeq]; exact le_max_right _ _
  calc Real.exp (-(1 + ε) * lilL ((1 + ε) ^ (k + 1)))
      ≤ Real.exp (Real.log (((k : ℝ) + 1) * Real.log (1 + ε)) * (-(1 + ε))) := by
        rw [Real.exp_le_exp]
        nlinarith [mul_le_mul_of_nonneg_left hL (by linarith : (0 : ℝ) ≤ 1 + ε)]
    _ = (((k : ℝ) + 1) * Real.log (1 + ε)) ^ (-(1 + ε)) := (Real.rpow_def_of_pos hy0 _).symm
    _ = Real.log (1 + ε) ^ (-(1 + ε)) * ((k : ℝ) + 1) ^ (-(1 + ε)) := by
        rw [Real.mul_rpow (by positivity) hlogρ.le, mul_comm]

/-- The bounded part obeys the upper LIL bound with constant `(1+ε)^{3/2}` (blocks `⌊(1+ε)^k⌋₊`,
first Borel–Cantelli lemma). -/
theorem bounded_part_upper {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω)
    (hP : IsProbabilityMeasure P) (Y : ℕ → Ω → ℝ) (hmeas : ∀ i, Measurable (Y i))
    (hindep : iIndepFun Y P) {ε : ℝ} (hε0 : 0 < ε) (hε1 : ε ≤ 1)
    (hbd : ∀ j ω, |Y j ω| ≤ 2 * (ε / 64) * sW (j + 1))
    (hmean : ∀ j, ∫ ω, Y j ω ∂P = 0) (hvar : ∀ j, ∫ ω, Y j ω ^ 2 ∂P ≤ 1) :
    ∀ᵐ ω ∂P, ∀ᶠ n in atTop, ∑ i ∈ range n, Y i ω ≤
      (1 + ε) * Real.sqrt (1 + ε) * Real.sqrt (2 * n * lilL n) := by
  have hρ1 : 1 < 1 + ε := by linarith
  have hρ0 : (0 : ℝ) ≤ 1 + ε := by linarith
  set E : ℕ → Set Ω := fun k => {ω | ∃ m ≤ ⌊(1 + ε) ^ (k + 1)⌋₊,
    (1 + ε) * Real.sqrt (2 * (1 + ε) ^ (k + 1) * lilL ((1 + ε) ^ k)) ≤
      ∑ i ∈ range m, Y i ω} with hE
  have hev : ∀ᶠ k in atTop, (1 + ε) ^ k ≤ (⌊(1 + ε) ^ (k + 1)⌋₊ : ℝ) := by
    filter_upwards [(tendsto_pow_atTop_atTop_of_one_lt hρ1).eventually_ge_atTop (1 / ε)]
      with k hk
    have h1 : (1 + ε) ^ (k + 1) - 1 < (⌊(1 + ε) ^ (k + 1)⌋₊ : ℝ) := Nat.sub_one_lt_floor _
    have h2 : (1 + ε) ^ (k + 1) = (1 + ε) ^ k + ε * (1 + ε) ^ k := by rw [pow_succ]; ring
    have h3 : 1 ≤ ε * (1 + ε) ^ k := by rw [div_le_iff₀ hε0] at hk; linarith
    linarith
  have hbound : ∀ᶠ k in atTop, P.real (E k) ≤ Real.exp (-(1 + ε) * lilL ((1 + ε) ^ k)) := by
    filter_upwards [hev] with k hk
    have hρk : 1 ≤ (1 + ε) ^ k := one_le_pow₀ hρ1.le
    have hN1 : 1 ≤ ⌊(1 + ε) ^ (k + 1)⌋₊ := by
      have : (1 : ℝ) ≤ (⌊(1 + ε) ^ (k + 1)⌋₊ : ℝ) := hρk.trans hk
      exact_mod_cast this
    exact block_prob_le P hP Y hmeas hindep hε0 hε1 hbd hmean hvar hN1
      (Nat.floor_le (by positivity)) (lilL_mono hρk hk) (lilL_pos _)
  have hsum : Summable (fun k => P.real (E k)) := by
    obtain ⟨k₀, hk₀⟩ := eventually_atTop.mp hbound
    rw [← summable_nat_add_iff k₀]
    exact Summable.of_nonneg_of_le (fun k => measureReal_nonneg)
      (fun k => hk₀ (k + k₀) (by omega))
      ((summable_nat_add_iff k₀).mpr (summable_exp_neg_lilL hε0))
  have htsum : ∑' k, P (E k) ≠ ∞ := by
    have h : ∀ k, P (E k) = ENNReal.ofReal (P.real (E k)) := fun k =>
      (ofReal_measureReal (measure_ne_top P _)).symm
    simp_rw [h]
    rw [← ENNReal.ofReal_tsum_of_nonneg (fun k => measureReal_nonneg) hsum]
    exact ENNReal.ofReal_ne_top
  filter_upwards [ae_eventually_notMem htsum] with ω hω
  obtain ⟨k₁, hk₁⟩ := eventually_atTop.mp hω
  filter_upwards [eventually_gt_atTop ⌊(1 + ε) ^ k₁⌋₊] with n hn
  classical
  have hex : ∃ k, n ≤ ⌊(1 + ε) ^ k⌋₊ := by
    obtain ⟨k, hk⟩ :=
      ((tendsto_pow_atTop_atTop_of_one_lt hρ1).eventually_ge_atTop (n : ℝ)).exists
    exact ⟨k, Nat.le_floor hk⟩
  have hkk : n ≤ ⌊(1 + ε) ^ Nat.find hex⌋₊ := Nat.find_spec hex
  have hkk1 : k₁ < Nat.find hex := by
    by_contra h
    rw [not_lt] at h
    have : ⌊(1 + ε) ^ Nat.find hex⌋₊ ≤ ⌊(1 + ε) ^ k₁⌋₊ :=
      Nat.floor_le_floor (pow_le_pow_right₀ hρ1.le h)
    omega
  obtain ⟨k, hk⟩ : ∃ k, Nat.find hex = k + 1 := ⟨Nat.find hex - 1, by omega⟩
  have hnk : n ≤ ⌊(1 + ε) ^ (k + 1)⌋₊ := hk ▸ hkk
  have hlow : ⌊(1 + ε) ^ k⌋₊ < n := by
    have := Nat.find_min hex (show k < Nat.find hex by omega)
    omega
  have hρk_lt : (1 + ε) ^ k < n := (Nat.floor_lt (by positivity)).mp hlow
  have hρk : 1 ≤ (1 + ε) ^ k := one_le_pow₀ hρ1.le
  have hnot := hk₁ k (by omega)
  simp only [hE, Set.mem_ofPred_eq, not_exists, not_and, not_le] at hnot
  have hlt := hnot n hnk
  refine hlt.le.trans ?_
  -- compare the block threshold with `√(2 n L n)`
  have hLn : lilL ((1 + ε) ^ k) ≤ lilL n := lilL_mono hρk hρk_lt.le
  have hin : 2 * (1 + ε) ^ (k + 1) * lilL ((1 + ε) ^ k) ≤ (1 + ε) * (2 * n * lilL n) := by
    rw [pow_succ]
    have h0 := lilL_pos ((1 + ε) ^ k)
    have : (1 + ε) ^ k * lilL ((1 + ε) ^ k) ≤ (n : ℝ) * lilL n :=
      mul_le_mul hρk_lt.le hLn h0.le (by positivity)
    nlinarith
  have hr : (1 + ε) * Real.sqrt (1 + ε) * Real.sqrt (2 * n * lilL n) =
      (1 + ε) * Real.sqrt ((1 + ε) * (2 * n * lilL n)) := by
    rw [Real.sqrt_mul hρ0, mul_assoc]
  rw [hr]
  exact mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt hin) hρ0

/-! ### 4. Truncation, the tail part, and the normalised upper bound -/

/-- Truncated part `x 1{|x| ≤ c}`. -/
noncomputable def truncU (c x : ℝ) : ℝ := if |x| ≤ c then x else 0

/-- Tail part `x 1{c < |x|}`. -/
noncomputable def truncZ (c x : ℝ) : ℝ := if c < |x| then x else 0

lemma truncU_add_truncZ (c x : ℝ) : truncU c x + truncZ c x = x := by
  unfold truncU truncZ
  by_cases h : |x| ≤ c
  · simp only [h, not_lt.mpr h, ite_true, ite_false]; ring
  · simp only [h, not_le.mp h, ite_true, ite_false]; ring

lemma abs_truncU_le (c x : ℝ) (hc : 0 ≤ c) : |truncU c x| ≤ c := by
  unfold truncU
  split_ifs with h
  · exact h
  · simpa using hc

lemma truncU_sq_le (c x : ℝ) : truncU c x ^ 2 ≤ x ^ 2 := by
  unfold truncU
  split_ifs
  · exact le_rfl
  · nlinarith [sq_nonneg x]

lemma abs_truncZ_le (c x : ℝ) : |truncZ c x| ≤ |x| := by
  unfold truncZ
  split_ifs
  · exact le_rfl
  · simp

lemma measurable_truncU (c : ℝ) : Measurable (truncU c) := by
  unfold truncU
  exact Measurable.ite (measurableSet_le continuous_abs.measurable measurable_const)
    measurable_id measurable_const

lemma measurable_truncZ (c : ℝ) : Measurable (truncZ c) := by
  unfold truncZ
  exact Measurable.ite (measurableSet_lt measurable_const continuous_abs.measurable)
    measurable_id measurable_const

/-- Deterministic core of the tail estimate: `∑_{j<n} |x 1{c j < |x|}| / bW j ≤ x² / τ` for the
levels `c j = τ sW (j+1)`. -/
lemma tail_weight_sum_le {τ : ℝ} (hτ : 0 < τ) (x : ℝ) (n : ℕ) :
    ∑ j ∈ range n, |truncZ (τ * sW (j + 1)) x| / bW j ≤ x ^ 2 / τ := by
  have hterm : ∀ j, |truncZ (τ * sW (j + 1)) x| / bW j =
      |x| * (if sW (j + 1) < |x| / τ then sW (j + 1) - sW j else 0) := by
    intro j
    have hiff : τ * sW (j + 1) < |x| ↔ sW (j + 1) < |x| / τ := by
      rw [lt_div_iff₀ hτ, mul_comm]
    have hd : sW (j + 1) - sW j = 1 / bW j := by rw [sW_succ]; ring
    unfold truncZ
    by_cases h : τ * sW (j + 1) < |x|
    · simp only [h, hiff.mp h, ite_true, hd]; ring
    · have h' : ¬ sW (j + 1) < |x| / τ := fun h' => h (hiff.mpr h')
      simp only [h, h', ite_false, abs_zero, zero_div, mul_zero]
  rw [sum_congr rfl (fun j _ => hterm j), ← mul_sum]
  have h := sum_ite_incr_le sW sW_mono sW_zero (div_nonneg (abs_nonneg x) hτ.le) n
  calc |x| * ∑ j ∈ range n, (if sW (j + 1) < |x| / τ then sW (j + 1) - sW j else 0)
      ≤ |x| * (|x| / τ) := mul_le_mul_of_nonneg_left h (abs_nonneg x)
    _ = x ^ 2 / τ := by rw [← sq_abs]; ring

/-- Nonnegative random series with summable expectations converge almost surely. -/
lemma ae_summable_of_integral {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω)
    (f : ℕ → Ω → ℝ) (hf : ∀ j, Measurable (f j)) (hnn : ∀ j ω, 0 ≤ f j ω)
    (hint : ∀ j, Integrable (f j) P) (hs : Summable (fun j => ∫ ω, f j ω ∂P)) :
    ∀ᵐ ω ∂P, Summable (fun j => f j ω) := by
  have hlin : ∫⁻ ω, ∑' j, ENNReal.ofReal (f j ω) ∂P ≠ ∞ := by
    rw [lintegral_tsum (fun j => (hf j).ennreal_ofReal.aemeasurable)]
    have h : ∀ j, ∫⁻ ω, ENNReal.ofReal (f j ω) ∂P = ENNReal.ofReal (∫ ω, f j ω ∂P) := fun j =>
      (ofReal_integral_eq_lintegral_ofReal (hint j) (ae_of_all _ (hnn j))).symm
    simp_rw [h]
    rw [← ENNReal.ofReal_tsum_of_nonneg (fun j => integral_nonneg (hnn j)) hs]
    exact ENNReal.ofReal_ne_top
  filter_upwards [ae_lt_top (Measurable.tsum fun j => (hf j).ennreal_ofReal) hlin]
    with ω hω
  refine (ENNReal.summable_toReal hω.ne).congr fun j => ?_
  exact ENNReal.toReal_ofReal (hnn j ω)

/-- **Normalised upper bound.** For i.i.d. centred `X i` with `E X 0² = 1` and `0 < ε ≤ 1`,
a.s. eventually `∑_{i<n} X i ≤ (1 + 5 ε) √(2 n L n)`. -/
theorem lil_upper_normalized {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω)
    (hP : IsProbabilityMeasure P) (X : ℕ → Ω → ℝ) (hmeas : ∀ i, Measurable (X i))
    (hindep : iIndepFun X P) (hident : ∀ i, IdentDistrib (X i) (X 0) P P)
    (hint : Integrable (X 0) P) (hmean : ∫ ω, X 0 ω ∂P = 0)
    (hint2 : Integrable (fun ω => X 0 ω ^ 2) P) (hvar : ∫ ω, X 0 ω ^ 2 ∂P = 1)
    {ε : ℝ} (hε0 : 0 < ε) (hε1 : ε ≤ 1) :
    ∀ᵐ ω ∂P, ∀ᶠ n in atTop,
      ∑ i ∈ range n, X i ω ≤ (1 + 5 * ε) * Real.sqrt (2 * n * lilL n) := by
  set τ : ℝ := ε / 64 with hτ
  have hτ0 : 0 < τ := by positivity
  set cT : ℕ → ℝ := fun j => τ * sW (j + 1) with hcT
  have hcT0 : ∀ j, 0 ≤ cT j := fun j => mul_nonneg hτ0.le (sW_nonneg _)
  -- transfer along identical distribution
  have hXint : ∀ j, Integrable (X j) P := fun j => (hident j).integrable_iff.mpr hint
  have hX2 : ∀ j, ∫ ω, X j ω ^ 2 ∂P = 1 := fun j => by
    have h := ((hident j).comp (continuous_pow 2).measurable).integral_eq
    simp only [Function.comp_def] at h
    rw [h, hvar]
  have hX2int : ∀ j, Integrable (fun ω => X j ω ^ 2) P := fun j => by
    have h := ((hident j).comp (continuous_pow 2).measurable).integrable_iff
    simp only [Function.comp_def] at h
    exact h.mpr hint2
  -- truncated and tail parts
  set mU : ℕ → ℝ := fun j => ∫ ω, truncU (cT j) (X 0 ω) ∂P with hmU
  set Y : ℕ → Ω → ℝ := fun j ω => truncU (cT j) (X j ω) - mU j with hY
  set Z : ℕ → Ω → ℝ := fun j ω => truncZ (cT j) (X j ω) with hZ
  have hUmeas : ∀ j, Measurable (fun ω => truncU (cT j) (X j ω)) := fun j =>
    (measurable_truncU _).comp (hmeas j)
  have hZmeas : ∀ j, Measurable (Z j) := fun j => (measurable_truncZ _).comp (hmeas j)
  have hUint : ∀ j, Integrable (fun ω => truncU (cT j) (X j ω)) P := fun j =>
    integrable_of_abs_le P hP (hUmeas j) (cT j) (fun ω => abs_truncU_le _ _ (hcT0 j))
  have hU2int : ∀ j, Integrable (fun ω => truncU (cT j) (X j ω) ^ 2) P := fun j =>
    integrable_of_abs_le P hP ((hUmeas j).pow_const 2) (cT j ^ 2) (fun ω => by
      rw [abs_of_nonneg (sq_nonneg _), ← sq_abs]
      exact pow_le_pow_left₀ (abs_nonneg _) (abs_truncU_le _ _ (hcT0 j)) 2)
  have hZint : ∀ j, Integrable (Z j) P := fun j =>
    (hXint j).abs.mono' (hZmeas j).aestronglyMeasurable
      (ae_of_all _ fun ω => by rw [Real.norm_eq_abs]; exact abs_truncZ_le _ _)
  have hUmean : ∀ j, ∫ ω, truncU (cT j) (X j ω) ∂P = mU j := fun j => by
    have h := ((hident j).comp (measurable_truncU (cT j))).integral_eq
    simp only [Function.comp_def] at h
    exact h
  have hmUbd : ∀ j, |mU j| ≤ cT j := by
    intro j
    rw [← hUmean j]
    refine abs_integral_le_integral_abs.trans ?_
    calc ∫ ω, |truncU (cT j) (X j ω)| ∂P ≤ ∫ _ω, cT j ∂P :=
          integral_mono (hUint j).abs (integrable_const _)
            (fun ω => abs_truncU_le _ _ (hcT0 j))
      _ = cT j := by simp
  -- properties of the bounded part
  have hYmeas : ∀ j, Measurable (Y j) := fun j => (hUmeas j).sub_const _
  have hYindep : iIndepFun Y P :=
    hindep.comp (fun j x => truncU (cT j) x - mU j)
      (fun j => (measurable_truncU _).sub_const _)
  have hYbd : ∀ j ω, |Y j ω| ≤ 2 * (ε / 64) * sW (j + 1) := by
    intro j ω
    have h1 := abs_truncU_le (cT j) (X j ω) (hcT0 j)
    have h2 := hmUbd j
    calc |Y j ω| = |truncU (cT j) (X j ω) - mU j| := rfl
      _ ≤ |truncU (cT j) (X j ω)| + |mU j| := abs_sub _ _
      _ ≤ cT j + cT j := add_le_add h1 h2
      _ = 2 * (ε / 64) * sW (j + 1) := by simp only [hcT, hτ]; ring
  have hYmean : ∀ j, ∫ ω, Y j ω ∂P = 0 := by
    intro j
    show ∫ ω, (truncU (cT j) (X j ω) - mU j) ∂P = 0
    rw [integral_sub (hUint j) (integrable_const _), hUmean j, integral_const]
    simp
  have hYvar : ∀ j, ∫ ω, Y j ω ^ 2 ∂P ≤ 1 := by
    intro j
    have hUm : AEMeasurable (fun ω => truncU (cT j) (X j ω)) P := (hUmeas j).aemeasurable
    have hle := variance_le_expectation_sq hUm.aestronglyMeasurable
    rw [variance_eq_integral hUm, hUmean j] at hle
    have hle' : ∫ ω, Y j ω ^ 2 ∂P ≤ ∫ ω, truncU (cT j) (X j ω) ^ 2 ∂P := by
      simpa only [Pi.pow_apply] using hle
    refine hle'.trans ?_
    rw [← hX2 j]
    exact integral_mono (hU2int j) (hX2int j) (fun ω => truncU_sq_le _ _)
  have hYbound := bounded_part_upper P hP Y hYmeas hYindep hε0 hε1 hYbd hYmean hYvar
  -- decomposition `X j = Y j + (Z j - E Z j)`
  have hdecomp : ∀ j ω, X j ω = Y j ω + (Z j ω - ∫ ω', Z j ω' ∂P) := by
    intro j ω
    have hsum0 : mU j + ∫ ω', Z j ω' ∂P = 0 := by
      rw [← hUmean j, ← integral_add (hUint j) (hZint j)]
      have : ∀ ω', truncU (cT j) (X j ω') + Z j ω' = X j ω' := fun ω' =>
        truncU_add_truncZ _ _
      simp_rw [this]
      rw [← hmean]
      exact (hident j).integral_eq
    have h1 : Y j ω = truncU (cT j) (X j ω) - mU j := rfl
    have h2 : Z j ω = truncZ (cT j) (X j ω) := rfl
    have h3 := truncU_add_truncZ (cT j) (X j ω)
    rw [h1, h2]
    linarith
  -- the tail part: deterministic expectations
  set A : ℕ → ℝ := fun j => ∫ ω, |Z j ω| ∂P with hA
  have hAnn : ∀ j, 0 ≤ A j := fun j => integral_nonneg fun ω => abs_nonneg _
  have hAeq : ∀ j, A j = ∫ ω, |truncZ (cT j) (X 0 ω)| ∂P := fun j => by
    have h := ((hident j).comp
      (continuous_abs.measurable.comp (measurable_truncZ (cT j)))).integral_eq
    simp only [Function.comp_def] at h
    exact h
  have hint_j : ∀ j, Integrable (fun ω => |truncZ (cT j) (X 0 ω)| / bW j) P := fun j => by
    have hm : Measurable (fun ω => |truncZ (cT j) (X 0 ω)|) :=
      continuous_abs.measurable.comp ((measurable_truncZ (cT j)).comp (hmeas 0))
    have hi : Integrable (fun ω => |truncZ (cT j) (X 0 ω)|) P :=
      hint.abs.mono' hm.aestronglyMeasurable
        (ae_of_all _ fun ω => by rw [Real.norm_eq_abs, abs_abs]; exact abs_truncZ_le _ _)
    exact hi.div_const _
  have hAsum : Summable (fun j => A j / bW j) := by
    refine summable_of_sum_range_le (c := 1 / τ)
      (fun j => div_nonneg (hAnn j) (bW_pos j).le) fun n => ?_
    calc ∑ j ∈ range n, A j / bW j
        = ∫ ω, ∑ j ∈ range n, |truncZ (cT j) (X 0 ω)| / bW j ∂P := by
          rw [integral_finsetSum _ (fun j _ => hint_j j)]
          refine sum_congr rfl fun j _ => ?_
          rw [hAeq j, integral_div]
      _ ≤ ∫ ω, X 0 ω ^ 2 / τ ∂P :=
          integral_mono (integrable_finsetSum _ fun j _ => hint_j j) (hint2.div_const τ)
            (fun ω => tail_weight_sum_le hτ0 (X 0 ω) n)
      _ = 1 / τ := by rw [integral_div, hvar]
  -- the tail part: almost sure summability
  have hZae : ∀ᵐ ω ∂P, Summable (fun j => |Z j ω| / bW j) := by
    refine ae_summable_of_integral P (fun j ω => |Z j ω| / bW j)
      (fun j => (continuous_abs.measurable.comp (hZmeas j)).div_const _)
      (fun j ω => div_nonneg (abs_nonneg _) (bW_pos j).le)
      (fun j => (hZint j).abs.div_const _) ?_
    refine hAsum.congr fun j => ?_
    rw [integral_div]
  have hAkr := kronecker_nonneg hAnn bW_pos bW_mono bW_tendsto hAsum hε0
  filter_upwards [hYbound, hZae] with ω hYω hZω
  have hZkr := kronecker_nonneg (a := fun j => |Z j ω|) (fun j => abs_nonneg _) bW_pos bW_mono
    bW_tendsto hZω hε0
  filter_upwards [hYω, hZkr, hAkr, eventually_ge_atTop 1] with n h1 h2 h3 hn1
  have hsplit : ∑ i ∈ range n, X i ω =
      ∑ i ∈ range n, Y i ω + ∑ i ∈ range n, (Z i ω - ∫ ω', Z i ω' ∂P) := by
    rw [← sum_add_distrib]
    exact sum_congr rfl fun i _ => hdecomp i ω
  have htail : ∑ i ∈ range n, (Z i ω - ∫ ω', Z i ω' ∂P) ≤
      ∑ i ∈ range n, |Z i ω| + ∑ i ∈ range n, A i := by
    rw [← sum_add_distrib]
    refine sum_le_sum fun i _ => ?_
    have := abs_integral_le_integral_abs (f := Z i) (μ := P)
    have := neg_abs_le (∫ ω', Z i ω' ∂P)
    have := le_abs_self (Z i ω)
    simp only [hA]
    linarith
  have hbW := bW_le n hn1
  have hD0 := Real.sqrt_nonneg (2 * (n : ℝ) * lilL n)
  have hs1 : Real.sqrt (1 + ε) ≤ 1 + ε := by
    have hs := Real.sq_sqrt (by linarith : (0 : ℝ) ≤ 1 + ε)
    have hs0 := Real.sqrt_nonneg (1 + ε)
    nlinarith
  have hcoef : (1 + ε) * Real.sqrt (1 + ε) ≤ 1 + 3 * ε := by
    have := mul_le_mul_of_nonneg_left hs1 (by linarith : (0 : ℝ) ≤ 1 + ε)
    nlinarith
  rw [hsplit]
  have h2' : ∑ i ∈ range n, |Z i ω| ≤ ε * Real.sqrt (2 * n * lilL n) :=
    h2.trans (mul_le_mul_of_nonneg_left hbW hε0.le)
  have h3' : ∑ i ∈ range n, A i ≤ ε * Real.sqrt (2 * n * lilL n) :=
    h3.trans (mul_le_mul_of_nonneg_left hbW hε0.le)
  have h1' : ∑ i ∈ range n, Y i ω ≤ (1 + 3 * ε) * Real.sqrt (2 * n * lilL n) :=
    h1.trans (mul_le_mul_of_nonneg_right hcoef hD0)
  nlinarith

/-! ### 5. The sharp upper Hartman–Wintner law of the iterated logarithm -/

/-- **Upper Hartman–Wintner LIL, eventual form** (does not pass through `limsup`): for i.i.d.
centred square-integrable `W i` and every `δ > 0`, almost surely, eventually
`|∑_{i<n} W i| ≤ (ς + δ) √(2 n log log n)` with `ς = √(E W 0²)`. The degenerate case `ς = 0` is
handled separately (then `W i = 0` a.s. for every `i`). -/
theorem hartman_wintner_upper_eventually
    {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (hP : IsProbabilityMeasure P)
    (W : ℕ → Ω → ℝ)
    (hmeas : ∀ i, Measurable (W i))
    (hindep : ProbabilityTheory.iIndepFun W P)
    (hident : ∀ i, ProbabilityTheory.IdentDistrib (W i) (W 0) P P)
    (hmean : ∫ ω, W 0 ω ∂P = 0)
    (hL2 : MeasureTheory.MemLp (W 0) 2 P) :
    ∀ δ : ℝ, 0 < δ → ∀ᵐ ω ∂P, ∀ᶠ n in Filter.atTop,
      |∑ i ∈ Finset.range n, W i ω| ≤
        (Real.sqrt (∫ ω, (W 0 ω) ^ 2 ∂P) + δ) *
          Real.sqrt (2 * (n : ℝ) * Real.log (Real.log (n : ℝ))) := by
  intro δ hδ
  set v : ℝ := ∫ ω, (W 0 ω) ^ 2 ∂P with hv
  have hv0 : 0 ≤ v := integral_nonneg fun ω => sq_nonneg _
  have hint2 : Integrable (fun ω => W 0 ω ^ 2) P := hL2.integrable_sq
  rcases hv0.eq_or_lt with hv00 | hvpos
  · -- degenerate case `ς = 0`: every `W i` vanishes almost surely
    have hW0 : ∀ᵐ ω ∂P, W 0 ω = 0 := by
      have h := (integral_eq_zero_iff_of_nonneg (fun ω => sq_nonneg (W 0 ω)) hint2).mp
        hv00.symm
      filter_upwards [h] with ω hω
      simpa using hω
    have hall : ∀ᵐ ω ∂P, ∀ i, W i ω = 0 := by
      rw [ae_all_iff]
      intro i
      exact (hident i).symm.ae_snd (p := fun x => x = 0) (measurableSet_singleton 0) hW0
    filter_upwards [hall] with ω hω
    refine Eventually.of_forall fun n => ?_
    simp only [hω, sum_const_zero, abs_zero]
    exact mul_nonneg (add_nonneg (Real.sqrt_nonneg _) hδ.le) (Real.sqrt_nonneg _)
  · -- non-degenerate case: normalise by `ς = √v > 0`
    set σ : ℝ := Real.sqrt v with hσ
    have hσ0 : 0 < σ := Real.sqrt_pos.mpr hvpos
    have hσsq : σ ^ 2 = v := Real.sq_sqrt hv0
    set ε : ℝ := min 1 (δ / (5 * σ)) with hε
    have hε0 : 0 < ε := lt_min one_pos (by positivity)
    have hε1 : ε ≤ 1 := min_le_left _ _
    have hεδ : σ * (1 + 5 * ε) ≤ σ + δ := by
      have h := min_le_right 1 (δ / (5 * σ))
      have : 5 * σ * ε ≤ 5 * σ * (δ / (5 * σ)) := mul_le_mul_of_nonneg_left h (by positivity)
      have h5 : 5 * σ * (δ / (5 * σ)) = δ := by field_simp
      nlinarith
    have hint : Integrable (W 0) P := hL2.integrable one_le_two
    have hnorm : ∀ s : ℝ, s ^ 2 = 1 → ∀ᵐ ω ∂P, ∀ᶠ n in atTop,
        ∑ i ∈ range n, s * W i ω / σ ≤ (1 + 5 * ε) * Real.sqrt (2 * n * lilL n) := by
      intro s hs2
      have h2eq : ∀ ω, (s * W 0 ω / σ) ^ 2 = W 0 ω ^ 2 / v := by
        intro ω; rw [div_pow, mul_pow, hs2, one_mul, hσsq]
      have hint2' : Integrable (fun ω => (s * W 0 ω / σ) ^ 2) P := by
        simp_rw [h2eq]; exact hint2.div_const v
      have hvar' : ∫ ω, (s * W 0 ω / σ) ^ 2 ∂P = 1 := by
        simp_rw [h2eq]
        rw [integral_div]
        exact div_self hvpos.ne'
      have hmean' : ∫ ω, s * W 0 ω / σ ∂P = 0 := by
        rw [integral_div, integral_const_mul, hmean]; simp
      exact lil_upper_normalized P hP (fun i ω => s * W i ω / σ)
        (fun i => ((hmeas i).const_mul s).div_const σ)
        (hindep.comp (fun _ x => s * x / σ) (fun _ => (measurable_id.const_mul s).div_const σ))
        (fun i => (hident i).comp ((measurable_id.const_mul s).div_const σ))
        ((hint.const_mul s).div_const σ) hmean' hint2' hvar' hε0 hε1
    have hLL : ∀ᶠ n : ℕ in atTop, 1 ≤ Real.log (Real.log n) :=
      (Real.tendsto_log_atTop.comp (Real.tendsto_log_atTop.comp
        tendsto_natCast_atTop_atTop)).eventually_ge_atTop 1
    filter_upwards [hnorm 1 (by norm_num), hnorm (-1) (by norm_num)] with ω h1 h2
    filter_upwards [h1, h2, hLL] with n hn1 hn2 hn3
    have hL : lilL n = Real.log (Real.log n) := max_eq_right hn3
    rw [hL] at hn1 hn2
    have e1 : ∑ i ∈ range n, 1 * W i ω / σ = (∑ i ∈ range n, W i ω) / σ := by
      simp only [one_mul, sum_div]
    have e2 : ∑ i ∈ range n, -1 * W i ω / σ = -((∑ i ∈ range n, W i ω) / σ) := by
      simp only [neg_one_mul, neg_div, sum_neg_distrib, sum_div]
    rw [e1] at hn1
    rw [e2] at hn2
    set D : ℝ := Real.sqrt (2 * (n : ℝ) * Real.log (Real.log n)) with hD
    have hD0 : 0 ≤ D := Real.sqrt_nonneg _
    have habs : |(∑ i ∈ range n, W i ω) / σ| ≤ (1 + 5 * ε) * D :=
      abs_le.mpr ⟨by linarith, by linarith⟩
    rw [abs_div, abs_of_pos hσ0, div_le_iff₀ hσ0] at habs
    calc |∑ i ∈ range n, W i ω| ≤ (1 + 5 * ε) * D * σ := habs
      _ = σ * (1 + 5 * ε) * D := by ring
      _ ≤ (σ + δ) * D := mul_le_mul_of_nonneg_right hεδ hD0

/-- **Sharp upper Hartman–Wintner law of the iterated logarithm.** For i.i.d. centred
square-integrable `W i`, almost surely
`limsup_n |∑_{i<n} W i| / √(2 n log log n) ≤ √(E W 0²)`. -/
theorem hartman_wintner_upper_lil
    {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (hP : IsProbabilityMeasure P)
    (W : ℕ → Ω → ℝ)
    (hmeas : ∀ i, Measurable (W i))
    (hindep : ProbabilityTheory.iIndepFun W P)
    (hident : ∀ i, ProbabilityTheory.IdentDistrib (W i) (W 0) P P)
    (hmean : ∫ ω, W 0 ω ∂P = 0)
    (hL2 : MeasureTheory.MemLp (W 0) 2 P) :
    ∀ᵐ ω ∂P, Filter.limsup (fun n : ℕ => |∑ i ∈ Finset.range n, W i ω| /
        Real.sqrt (2 * (n : ℝ) * Real.log (Real.log (n : ℝ)))) Filter.atTop
      ≤ Real.sqrt (∫ ω, (W 0 ω) ^ 2 ∂P) := by
  have hev := hartman_wintner_upper_eventually P hP W hmeas hindep hident hmean hL2
  have hall : ∀ᵐ ω ∂P, ∀ m : ℕ, ∀ᶠ n in atTop, |∑ i ∈ range n, W i ω| ≤
      (Real.sqrt (∫ ω, (W 0 ω) ^ 2 ∂P) + 1 / ((m : ℝ) + 1)) *
        Real.sqrt (2 * (n : ℝ) * Real.log (Real.log (n : ℝ))) := by
    rw [ae_all_iff]
    intro m
    exact hev _ (by positivity)
  filter_upwards [hall] with ω hω
  have hcob : IsCoboundedUnder (· ≤ ·) atTop (fun n : ℕ => |∑ i ∈ range n, W i ω| /
      Real.sqrt (2 * (n : ℝ) * Real.log (Real.log (n : ℝ)))) :=
    isCoboundedUnder_le_of_le atTop (fun n => div_nonneg (abs_nonneg _) (Real.sqrt_nonneg _))
  refine le_of_forall_pos_le_add fun ε hε => ?_
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt hε
  refine (limsup_le_of_le hcob ?_).trans
    (by linarith : Real.sqrt (∫ ω, (W 0 ω) ^ 2 ∂P) + 1 / ((m : ℝ) + 1) ≤
      Real.sqrt (∫ ω, (W 0 ω) ^ 2 ∂P) + ε)
  filter_upwards [hω m] with n hn
  exact div_le_of_le_mul₀ (Real.sqrt_nonneg _) (by positivity) hn

end SmcBvs.ThmM
