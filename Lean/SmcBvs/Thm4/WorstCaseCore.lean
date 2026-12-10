import Mathlib

/-!
# Theorem 4 (`thm:smc`), §A.7.14 "The worst case" (`A6:worst`) — standalone core

Source: `Manuscript/jrssb_draft/appendix/A6_thm4.tex`, §A.7.14 (lines 963–1003), and the
paragraph "Worst case" of `thm:smc` in `Manuscript/jrssb_draft/sections/04_main_results.tex`
(lines 529–533).

This file is self-contained (it imports only `Mathlib`). It formalises every claim of §A.7.14
about the explicit two-state witness.

## The witness (`A6:worst`)
State space `Bool` (`false = e₁`, `true = e₂`). For `0 < a < 1 ≤ M`:
`w false = a`, `w true = M`, `q = (M - 1) / (M - a)`, `π₀ false = q`, `π₀ true = 1 - q`,
`d = log ∘ w`, `π = w · π₀` (the tilt `q₁ ∝ π₀ e^{d}`), identity kernels, and the grid
`ξ_t = t ε` (`t < T`), `ξ_T = 1`. The increments are `Δ_t = ε` for `1 ≤ t ≤ T - 1` and
`Δ_T = 1 - (T - 1) ε`.

## The island and its exact finite law
With identity moves `X_t^i = X_{t-1}^{A_t^i}`. A history is `(X_0^{1:N}, A_1^{1:N}, …, A_{T-1}^{1:N})`
(`Hist T N`). The resampling stage `t` (`1 ≤ t ≤ T - 1`) draws `A_t^i` iid with probabilities
`∝ e^{Δ_t d(X_{t-1}^l)}`; the evidence estimate is
`W_ε = ∏_{t=1}^T N⁻¹ ∑_l e^{Δ_t d(X_{t-1}^l)} / π₀(e^d)`.

The generic machinery (`pathProb`, `pathEvid`, `ancestor`) is written by head-first recursion on
the number of resampling stages, which makes the conditional-expectation (tower) arguments plain
finite-sum inductions.

## Main results
* `pi0_pos`, `sum_pi0`, `sum_pi0_mul_wt`, `piT_eq_tilt`, `iSup_ratio`, `sum_pi0_mul_wt_sq`:
  the witness (part 1).
* `histProb_nonneg`, `sum_histProb`, `continuous_histProb`, `continuousOn_histProb`,
  `continuous_W_eps`, `continuousOn_W_eps`, `EW_eq_one`, `tendsto_EW2` (part 2).
* `lineageSplitProb_eq` (`P(A(I) ≠ A(J)) = (1 - 1/N)^T`) and `EW2_zero_sub_one` (part 3).
* `claim1_sharpness`, `tendsto_VarW`, `VarW_eq_zero_of_M_eq_one` (Claim 1).
* `probWle_eq`, `claim2`, `claim2_M_eq_one`, `consequence_half`, `consequence_epsB` (Claim 2).
-/

noncomputable section

open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Real Set Filter Topology

namespace SmcBvs.Thm4.WorstCaseCore

/-! ## 1. Product laws on `Fin N → β` -/

/-- A sum over `Fin N → β` of a product is the product of the sums. -/
theorem sum_prod_eq_prod_sum {β : Type*} [Fintype β] {N : ℕ} (f : Fin N → β → ℝ) :
    ∑ x : Fin N → β, ∏ i, f i (x i) = ∏ i, ∑ b, f i b :=
  (Fintype.prod_sum f).symm

/-- The iid product law has total mass one. -/
theorem sum_prod_eq_one {β : Type*} [Fintype β] {N : ℕ} (p : β → ℝ) (hp : ∑ b, p b = 1) :
    ∑ x : Fin N → β, ∏ i, p (x i) = 1 := by
  calc ∑ x : Fin N → β, ∏ i, p (x i) = ∏ _i : Fin N, ∑ b, p b :=
        sum_prod_eq_prod_sum (fun _ b => p b)
    _ = 1 := by simp [hp]

/-- One-coordinate marginal of the iid product law. -/
theorem sum_prod_mul_apply {β : Type*} [Fintype β] {N : ℕ} (p : β → ℝ) (hp : ∑ b, p b = 1)
    (u : Fin N) (φ : β → ℝ) :
    ∑ x : Fin N → β, (∏ i, p (x i)) * φ (x u) = ∑ b, p b * φ b := by
  have key : ∀ x : Fin N → β, (∏ i, p (x i)) * φ (x u) =
      ∏ i, (p (x i) * if i = u then φ (x i) else 1) := by
    intro x
    rw [Finset.prod_mul_distrib, Fintype.prod_ite_eq']
  have hcol : ∀ i : Fin N, ∑ b, (p b * if i = u then φ b else 1) =
      if i = u then ∑ b, p b * φ b else 1 := by
    intro i
    by_cases h : i = u
    · simp [h]
    · simp [h, hp]
  calc ∑ x : Fin N → β, (∏ i, p (x i)) * φ (x u)
      = ∑ x : Fin N → β, ∏ i, (p (x i) * if i = u then φ (x i) else 1) :=
        Finset.sum_congr rfl fun x _ => key x
    _ = ∏ i : Fin N, ∑ b, (p b * if i = u then φ b else 1) :=
        sum_prod_eq_prod_sum (fun i b => p b * if i = u then φ b else 1)
    _ = ∏ i : Fin N, (if i = u then ∑ b, p b * φ b else 1) :=
        Finset.prod_congr rfl fun i _ => hcol i
    _ = ∑ b, p b * φ b := Fintype.prod_ite_eq' u (fun _ => ∑ b, p b * φ b)

/-- Two-coordinate marginal of the iid product law at two different coordinates. -/
theorem sum_prod_mul_apply_mul_apply {β : Type*} [Fintype β] {N : ℕ} (p : β → ℝ)
    (hp : ∑ b, p b = 1) {u v : Fin N} (huv : u ≠ v) (φ ψ : β → ℝ) :
    ∑ x : Fin N → β, (∏ i, p (x i)) * (φ (x u) * ψ (x v)) =
      (∑ b, p b * φ b) * ∑ b, p b * ψ b := by
  have key : ∀ x : Fin N → β, (∏ i, p (x i)) * (φ (x u) * ψ (x v)) =
      ∏ i, (p (x i) * ((if i = u then φ (x i) else 1) * if i = v then ψ (x i) else 1)) := by
    intro x
    rw [Finset.prod_mul_distrib, Finset.prod_mul_distrib, Fintype.prod_ite_eq',
      Fintype.prod_ite_eq']
  have hcol : ∀ i : Fin N,
      ∑ b, (p b * ((if i = u then φ b else 1) * if i = v then ψ b else 1)) =
        (if i = u then ∑ b, p b * φ b else 1) * (if i = v then ∑ b, p b * ψ b else 1) := by
    intro i
    rcases eq_or_ne i u with rfl | hu
    · simp [huv]
    · rcases eq_or_ne i v with rfl | hv
      · simp [hu]
      · simp [hu, hv, hp]
  calc ∑ x : Fin N → β, (∏ i, p (x i)) * (φ (x u) * ψ (x v))
      = ∑ x : Fin N → β,
          ∏ i, (p (x i) * ((if i = u then φ (x i) else 1) * if i = v then ψ (x i) else 1)) :=
        Finset.sum_congr rfl fun x _ => key x
    _ = ∏ i : Fin N, ∑ b, (p b * ((if i = u then φ b else 1) * if i = v then ψ b else 1)) :=
        sum_prod_eq_prod_sum
          (fun i b => p b * ((if i = u then φ b else 1) * if i = v then ψ b else 1))
    _ = ∏ i : Fin N,
          ((if i = u then ∑ b, p b * φ b else 1) * (if i = v then ∑ b, p b * ψ b else 1)) :=
        Finset.prod_congr rfl fun i _ => hcol i
    _ = (∑ b, p b * φ b) * ∑ b, p b * ψ b := by
        rw [Finset.prod_mul_distrib, Fintype.prod_ite_eq' u (fun _ => ∑ b, p b * φ b),
          Fintype.prod_ite_eq' v (fun _ => ∑ b, p b * ψ b)]

/-- Splitting a sum over `Fin (n+1) → X` into the head and the tail. -/
theorem sum_fin_succ_pi {X : Type*} [Fintype X] {n : ℕ} (F : (Fin (n + 1) → X) → ℝ) :
    ∑ As, F As = ∑ a : X, ∑ As' : Fin n → X, F (Fin.cons a As') := by
  rw [← Fintype.sum_prod_type']
  exact (Fintype.sum_equiv (Fin.consEquiv fun _ => X) _ _ fun _ => rfl).symm

/-! ## 2. Generic island: empirical means, multinomial resampling, paths -/

/-- Empirical mean `N⁻¹ ∑_i f(x_i)` of a population `x`. -/
def empMean {α : Type*} {N : ℕ} (x : Fin N → α) (f : α → ℝ) : ℝ :=
  (∑ i, f (x i)) / N

/-- Multinomial resampling: probability of the ancestor vector `A` (iid, `P(A_i = l) ∝ g(x_l)`). -/
def stepProb {α : Type*} {N : ℕ} (g : α → ℝ) (x : Fin N → α) (A : Fin N → Fin N) : ℝ :=
  ∏ i, (g (x (A i)) / ∑ l, g (x l))

/-- Probability of `n` successive resamplings `As 0, …, As (n-1)` with potential `g`, identity
moves, starting from population `x` (head-first recursion). -/
def pathProb {α : Type*} {N : ℕ} (g : α → ℝ) :
    (n : ℕ) → (Fin N → α) → (Fin n → Fin N → Fin N) → ℝ
  | 0, _, _ => 1
  | n + 1, x, As => stepProb g x (As 0) * pathProb g n (x ∘ As 0) (Fin.tail As)

/-- Evidence product along the path: `n` factors `N⁻¹ ∑ g` followed by the final factor
`N⁻¹ ∑ f` on the population after the `n` resamplings. -/
def pathEvid {α : Type*} {N : ℕ} (g f : α → ℝ) :
    (n : ℕ) → (Fin N → α) → (Fin n → Fin N → Fin N) → ℝ
  | 0, x, _ => empMean x f
  | n + 1, x, As => empMean x g * pathEvid g f n (x ∘ As 0) (Fin.tail As)

/-- The start slot from which final slot `i` descends after the resamplings `As`. -/
def ancestor {N : ℕ} : (n : ℕ) → (Fin n → Fin N → Fin N) → Fin N → Fin N
  | 0, _ => id
  | n + 1, As => As 0 ∘ ancestor n (Fin.tail As)

theorem empMean_const {α : Type*} {N : ℕ} (hN : 0 < N) (c : α) (f : α → ℝ) :
    empMean (fun _ : Fin N => c) f = f c := by
  have hN' : (N : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hN.ne'
  simp only [empMean, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  exact mul_div_cancel_left₀ _ hN'

theorem empMean_one {α : Type*} {N : ℕ} (hN : 0 < N) (x : Fin N → α) :
    empMean x (fun _ => (1 : ℝ)) = 1 := by
  have hN' : (N : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hN.ne'
  simp only [empMean, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul,
    mul_one]
  exact div_self hN'

theorem sum_pos_of_pos {α : Type*} {N : ℕ} (hN : 0 < N) (g : α → ℝ) (hg : ∀ y, 0 < g y)
    (x : Fin N → α) : 0 < ∑ l, g (x l) := by
  have : Nonempty (Fin N) := ⟨⟨0, hN⟩⟩
  exact Finset.sum_pos (fun l _ => hg _) Finset.univ_nonempty

theorem sum_weights_eq_one {α : Type*} {N : ℕ} (g : α → ℝ) (x : Fin N → α)
    (hS : ∑ l, g (x l) ≠ 0) : ∑ l, g (x l) / ∑ l, g (x l) = 1 := by
  rw [← Finset.sum_div, div_self hS]

/-- `E[N⁻¹ ∑_i H(X_i)] = π₀(H)` for an iid population. -/
theorem sum_prod_mul_empMean {β : Type*} [Fintype β] {N : ℕ} (hN : 0 < N) (p : β → ℝ)
    (hp : ∑ b, p b = 1) (H : β → ℝ) :
    ∑ x : Fin N → β, (∏ i, p (x i)) * empMean x H = ∑ b, p b * H b := by
  have hN' : (N : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hN.ne'
  have e : ∀ x : Fin N → β, (∏ i, p (x i)) * empMean x H =
      (∑ j, (∏ i, p (x i)) * H (x j)) / N := by
    intro x
    rw [empMean, ← mul_div_assoc, Finset.mul_sum]
  rw [Finset.sum_congr rfl fun x _ => e x, ← Finset.sum_div, Finset.sum_comm,
    Finset.sum_congr rfl fun j _ => sum_prod_mul_apply p hp j H, Finset.sum_const,
    Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_div_cancel_left₀ _ hN']

/-- One resampling step: `E[N⁻¹ ∑_i h(X'_i) | x] = ∑_l g(x_l) h(x_l) / ∑_l g(x_l)`. -/
theorem sum_stepProb_mul_empMean {α : Type*} {N : ℕ} (hN : 0 < N) (g : α → ℝ)
    (x : Fin N → α) (hS : ∑ l, g (x l) ≠ 0) (h : α → ℝ) :
    ∑ A, stepProb g x A * empMean (x ∘ A) h = ∑ l, g (x l) / (∑ l, g (x l)) * h (x l) :=
  sum_prod_mul_empMean hN (fun l => g (x l) / ∑ l, g (x l)) (sum_weights_eq_one g x hS)
    (fun l => h (x l))

theorem stepProb_nonneg {α : Type*} {N : ℕ} (g : α → ℝ) (hg : ∀ y, 0 ≤ g y) (x : Fin N → α)
    (A : Fin N → Fin N) : 0 ≤ stepProb g x A :=
  Finset.prod_nonneg fun _ _ => div_nonneg (hg _) (Finset.sum_nonneg fun _ _ => hg _)

theorem pathProb_nonneg {α : Type*} {N : ℕ} (g : α → ℝ) (hg : ∀ y, 0 ≤ g y) :
    ∀ (n : ℕ) (x : Fin N → α) (As : Fin n → Fin N → Fin N), 0 ≤ pathProb g n x As
  | 0, _, _ => by simp [pathProb]
  | n + 1, x, As => by
      simp only [pathProb]
      exact mul_nonneg (stepProb_nonneg g hg x _) (pathProb_nonneg g hg n _ _)

theorem sum_pathProb {α : Type*} {N : ℕ} (g : α → ℝ)
    (hS : ∀ x : Fin N → α, ∑ l, g (x l) ≠ 0) :
    ∀ (n : ℕ) (x : Fin N → α), ∑ As : Fin n → Fin N → Fin N, pathProb g n x As = 1
  | 0, x => by rw [Fintype.sum_unique]; simp [pathProb]
  | n + 1, x => by
      rw [sum_fin_succ_pi]
      simp only [pathProb, Fin.cons_zero, Fin.tail_cons]
      have h1 : ∀ a : Fin N → Fin N, ∑ As' : Fin n → Fin N → Fin N,
          stepProb g x a * pathProb g n (x ∘ a) As' = stepProb g x a := by
        intro a
        rw [← Finset.mul_sum, sum_pathProb g hS n (x ∘ a), mul_one]
      rw [Finset.sum_congr rfl fun a _ => h1 a]
      exact sum_prod_eq_one (fun l => g (x l) / ∑ l, g (x l)) (sum_weights_eq_one g x (hS x))

/-- Unbiasedness along the path (tower property, by induction on the number of stages):
`E[∏ stage factors · final factor | x] = N⁻¹ ∑_l g(x_l)^n f(x_l)`. -/
theorem sum_pathProb_mul_pathEvid {α : Type*} {N : ℕ} (hN : 0 < N) (g f : α → ℝ)
    (hS : ∀ x : Fin N → α, ∑ l, g (x l) ≠ 0) :
    ∀ (n : ℕ) (x : Fin N → α),
      ∑ As, pathProb g n x As * pathEvid g f n x As = empMean x (fun y => g y ^ n * f y)
  | 0, x => by rw [Fintype.sum_unique]; simp [pathProb, pathEvid]
  | n + 1, x => by
      have hN' : (N : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hN.ne'
      rw [sum_fin_succ_pi]
      simp only [pathProb, pathEvid, Fin.cons_zero, Fin.tail_cons]
      have h1 : ∀ a : Fin N → Fin N,
          ∑ As' : Fin n → Fin N → Fin N, stepProb g x a * pathProb g n (x ∘ a) As' *
            (empMean x g * pathEvid g f n (x ∘ a) As') =
          empMean x g * (stepProb g x a * empMean (x ∘ a) (fun y => g y ^ n * f y)) := by
        intro a
        rw [← sum_pathProb_mul_pathEvid hN g f hS n (x ∘ a), Finset.mul_sum, Finset.mul_sum]
        exact Finset.sum_congr rfl fun As' _ => by ring
      rw [Finset.sum_congr rfl fun a _ => h1 a, ← Finset.mul_sum,
        sum_stepProb_mul_empMean hN g x (hS x)]
      have hsum : ∑ l, g (x l) / (∑ l, g (x l)) * (g (x l) ^ n * f (x l)) =
          (∑ l, g (x l) ^ (n + 1) * f (x l)) / ∑ l, g (x l) := by
        rw [Finset.sum_div]
        exact Finset.sum_congr rfl fun l _ => by rw [pow_succ]; ring
      rw [hsum]
      simp only [empMean]
      rw [div_mul_div_comm, mul_comm (∑ l, g (x l)), mul_div_mul_right _ _ (hS x)]

/-- With the constant potential `1` every resampling is uniform. -/
theorem stepProb_one {α : Type*} {N : ℕ} (x : Fin N → α) (A : Fin N → Fin N) :
    stepProb (fun _ => (1 : ℝ)) x A = ((1 : ℝ) / N) ^ N := by
  simp [stepProb]

theorem pathProb_one {α : Type*} {N : ℕ} :
    ∀ (n : ℕ) (x : Fin N → α) (As : Fin n → Fin N → Fin N),
      pathProb (fun _ => (1 : ℝ)) n x As = ((1 : ℝ) / N) ^ (N * n)
  | 0, _, _ => by simp [pathProb]
  | n + 1, x, As => by
      simp only [pathProb]
      rw [stepProb_one, pathProb_one n, ← pow_add, show N + N * n = N * (n + 1) by ring]

/-- With the constant stage potential `1`, the evidence product is the final empirical mean of the
start population read through the ancestry. -/
theorem pathEvid_one {α : Type*} {N : ℕ} (hN : 0 < N) (f : α → ℝ) :
    ∀ (n : ℕ) (x : Fin N → α) (As : Fin n → Fin N → Fin N),
      pathEvid (fun _ => (1 : ℝ)) f n x As = empMean (x ∘ ancestor n As) f
  | 0, x, As => by simp [pathEvid, ancestor]
  | n + 1, x, As => by
      have h := pathEvid_one hN f n (x ∘ As 0) (Fin.tail As)
      simp only [pathEvid, ancestor, empMean_one hN, one_mul]
      exact h

/-- On a constant population the evidence product is deterministic. -/
theorem pathEvid_const {α : Type*} {N : ℕ} (hN : 0 < N) (g f : α → ℝ) (c : α) :
    ∀ (n : ℕ) (As : Fin n → Fin N → Fin N),
      pathEvid g f n (fun _ : Fin N => c) As = g c ^ n * f c
  | 0, _ => by simp [pathEvid, empMean_const hN]
  | n + 1, As => by
      simp only [pathEvid]
      have hc : (fun _ : Fin N => c) ∘ As 0 = fun _ => c := rfl
      rw [hc, empMean_const hN, pathEvid_const hN g f c n, pow_succ]
      ring

theorem continuous_pathProb {α : Type*} {N : ℕ} (hN : 0 < N) (G : ℝ → α → ℝ)
    (hGc : ∀ y, Continuous fun ε => G ε y) (hGp : ∀ ε y, 0 < G ε y) :
    ∀ (n : ℕ) (x : Fin N → α) (As : Fin n → Fin N → Fin N),
      Continuous fun ε => pathProb (G ε) n x As
  | 0, _, _ => by simp only [pathProb]; exact continuous_const
  | n + 1, x, As => by
      simp only [pathProb]
      refine Continuous.mul ?_ (continuous_pathProb hN G hGc hGp n _ _)
      unfold stepProb
      exact continuous_finsetProd _ fun i _ =>
        Continuous.div (hGc _) (continuous_finsetSum _ fun l _ => hGc _)
          fun ε => (sum_pos_of_pos hN (G ε) (hGp ε) x).ne'

theorem continuous_pathEvid {α : Type*} {N : ℕ} (G F : ℝ → α → ℝ)
    (hGc : ∀ y, Continuous fun ε => G ε y) (hFc : ∀ y, Continuous fun ε => F ε y) :
    ∀ (n : ℕ) (x : Fin N → α) (As : Fin n → Fin N → Fin N),
      Continuous fun ε => pathEvid (G ε) (F ε) n x As
  | 0, x, _ => by
      simp only [pathEvid, empMean]
      exact (continuous_finsetSum _ fun i _ => hFc _).div_const _
  | n + 1, x, As => by
      simp only [pathEvid, empMean]
      exact ((continuous_finsetSum _ fun i _ => hGc _).div_const _).mul
        (continuous_pathEvid G F hGc hFc n _ _)

/-! ## 3. Lineages under uniform resampling -/

/-- Weighted pair count over `n` uniform resamplings:
`∑_{As} N^{-Nn} ∑_{(I,J)} F(A(I), A(J))`. -/
def pairSum (N n : ℕ) (F : Fin N → Fin N → ℝ) : ℝ :=
  ∑ As : Fin n → Fin N → Fin N, ∑ IJ : Fin N × Fin N,
    ((1 : ℝ) / N) ^ (N * n) * F (ancestor n As IJ.1) (ancestor n As IJ.2)

theorem pairSum_succ (N n : ℕ) (F : Fin N → Fin N → ℝ) :
    pairSum N (n + 1) F =
      pairSum N n (fun u v => ∑ a : Fin N → Fin N, ((1 : ℝ) / N) ^ N * F (a u) (a v)) := by
  simp only [pairSum]
  rw [sum_fin_succ_pi]
  simp only [ancestor, Fin.cons_zero, Fin.tail_cons, Function.comp_apply]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun As' _ => ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun IJ _ => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [← mul_assoc, ← pow_add, show N * n + N = N * (n + 1) by ring]

theorem pairSum_smul (N n : ℕ) (c : ℝ) (F : Fin N → Fin N → ℝ) :
    pairSum N n (fun u v => c * F u v) = c * pairSum N n F := by
  simp only [pairSum, Finset.mul_sum]
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring

/-- Under one uniform resampling, the parents of two different slots differ w.p. `1 - 1/N`. -/
theorem sum_unif_ne {N : ℕ} (hN : 0 < N) {u v : Fin N} (huv : u ≠ v) :
    ∑ a : Fin N → Fin N, ((1 : ℝ) / N) ^ N * (if a u = a v then 0 else 1) = 1 - 1 / N := by
  have hN' : (N : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hN.ne'
  have hp : ∑ _b : Fin N, (1 : ℝ) / N = 1 := by
    rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul,
      mul_one_div_cancel hN']
  have hc : ((1 : ℝ) / N) ^ N = ∏ _i : Fin N, (1 : ℝ) / N := (Fin.prod_const N _).symm
  have hinv : (N : ℝ) * (1 / N) = 1 := mul_one_div_cancel hN'
  have hsplit : ∀ a : Fin N → Fin N, (if a u = a v then (0 : ℝ) else 1) =
      1 - ∑ l, (if a u = l then (1 : ℝ) else 0) * (if a v = l then (1 : ℝ) else 0) := by
    intro a
    simp only [boole_mul]
    rw [Finset.sum_ite_eq]
    by_cases h : a u = a v
    · simp [h]
    · simp [h, Ne.symm h]
  have h1 : ∑ a : Fin N → Fin N, ((1 : ℝ) / N) ^ N = 1 := by
    rw [hc]
    exact sum_prod_eq_one (fun _ : Fin N => (1 : ℝ) / N) hp
  have h2 : ∀ l : Fin N, ∑ a : Fin N → Fin N, ((1 : ℝ) / N) ^ N *
      ((if a u = l then (1 : ℝ) else 0) * (if a v = l then (1 : ℝ) else 0)) =
        (1 / N) * (1 / N) := by
    intro l
    rw [hc, sum_prod_mul_apply_mul_apply (fun _ : Fin N => (1 : ℝ) / N) hp huv
      (fun m => if m = l then (1 : ℝ) else 0) (fun m => if m = l then (1 : ℝ) else 0)]
    simp
  calc ∑ a : Fin N → Fin N, ((1 : ℝ) / N) ^ N * (if a u = a v then 0 else 1)
      = ∑ a : Fin N → Fin N, ((1 : ℝ) / N) ^ N - ∑ l : Fin N, ∑ a : Fin N → Fin N,
          ((1 : ℝ) / N) ^ N *
            ((if a u = l then (1 : ℝ) else 0) * (if a v = l then (1 : ℝ) else 0)) := by
        rw [Finset.sum_comm (s := (Finset.univ : Finset (Fin N))), ← Finset.sum_sub_distrib]
        refine Finset.sum_congr rfl fun a _ => ?_
        rw [hsplit a, mul_sub, mul_one, Finset.mul_sum]
    _ = 1 - 1 / N := by
        rw [h1, Finset.sum_congr rfl fun l _ => h2 l, Finset.sum_const, Finset.card_univ,
          Fintype.card_fin, nsmul_eq_mul]
        linear_combination (-(1 / (N : ℝ))) * hinv

/-- The pair-split count: `N⁻² · pairSum(1{u ≠ v}) = (1 - 1/N)^{n+1}`. -/
theorem pairSum_ne {N : ℕ} (hN : 0 < N) :
    ∀ n : ℕ, pairSum N n (fun u v => if u = v then 0 else 1) =
      (N : ℝ) ^ 2 * (1 - 1 / N) ^ (n + 1)
  | 0 => by
      have hN' : (N : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hN.ne'
      have e : ∀ (As : Fin 0 → Fin N → Fin N) (IJ : Fin N × Fin N),
          ((1 : ℝ) / N) ^ (N * 0) *
              (if ancestor 0 As IJ.1 = ancestor 0 As IJ.2 then (0 : ℝ) else 1) =
            if IJ.1 = IJ.2 then 0 else 1 := by
        intro As IJ
        simp only [mul_zero, pow_zero, one_mul]
        rfl
      simp only [pairSum]
      rw [Finset.sum_congr rfl fun As _ => Finset.sum_congr rfl fun IJ _ => e As IJ,
        Finset.sum_const, Finset.card_univ, Fintype.card_unique, one_nsmul]
      have hrow : ∀ I : Fin N, ∑ J : Fin N, (if I = J then (0 : ℝ) else 1) = N - 1 := by
        intro I
        have hsum : ∑ J : Fin N, ((if I = J then (0 : ℝ) else 1) + (if I = J then 1 else 0)) =
            N := by
          rw [Finset.sum_congr rfl fun J _ => (by split_ifs <;> norm_num :
            (if I = J then (0 : ℝ) else 1) + (if I = J then 1 else 0) = 1)]
          simp
        rw [Finset.sum_add_distrib, Finset.sum_ite_eq] at hsum
        simp only [Finset.mem_univ, ↓reduceIte] at hsum
        linarith
      rw [Fintype.sum_prod_type' (f := fun I J => if I = J then (0 : ℝ) else 1),
        Finset.sum_congr rfl fun I _ => hrow I, Finset.sum_const, Finset.card_univ,
        Fintype.card_fin, nsmul_eq_mul]
      linear_combination (N : ℝ) * mul_one_div_cancel hN'
  | n + 1 => by
      have hF : (fun u v : Fin N => ∑ a : Fin N → Fin N, ((1 : ℝ) / N) ^ N *
          (if a u = a v then 0 else 1)) = fun u v => (1 - 1 / (N : ℝ)) * (if u = v then 0 else 1) := by
        funext u v
        by_cases huv : u = v
        · subst huv; simp
        · rw [sum_unif_ne hN huv, ite_eq_right huv, mul_one]
      rw [pairSum_succ, hF, pairSum_smul, pairSum_ne hN n]
      ring

/-! ## 4. The two-state worst-case witness (`A6:worst`) -/

/-- The weights `w(e₁) = a`, `w(e₂) = M`. -/
def wt (a M : ℝ) : Bool → ℝ
  | false => a
  | true => M

/-- `q = (M - 1)/(M - a)`. -/
def qW (a M : ℝ) : ℝ := (M - 1) / (M - a)

/-- The initial law `π₀(e₁) = q`, `π₀(e₂) = 1 - q`. -/
def pi0 (a M : ℝ) : Bool → ℝ
  | false => qW a M
  | true => 1 - qW a M

/-- `d = log w`. -/
def dW (a M : ℝ) (x : Bool) : ℝ := Real.log (wt a M x)

/-- The target `π = w π₀`. -/
def piT (a M : ℝ) (x : Bool) : ℝ := wt a M x * pi0 a M x

/-- The normalising constant `π₀(e^d)` of the tilt `q₁ ∝ π₀ e^{d}`. -/
def Z0 (a M : ℝ) : ℝ := ∑ x, pi0 a M x * Real.exp (dW a M x)

/-- The identity Markov kernel. -/
def idKernel (x y : Bool) : ℝ := if x = y then 1 else 0

/-- The grid `ξ_t = t ε` for `t < T`, `ξ_T = 1`. -/
def grid (T : ℕ) (ε : ℝ) (t : ℕ) : ℝ := if t < T then t * ε else 1

section witness

theorem wt_pos {a M : ℝ} (ha0 : 0 < a) (hM : 0 < M) (x : Bool) : 0 < wt a M x := by
  cases x <;> simp [wt, ha0, hM]

theorem exp_dW {a M : ℝ} (ha0 : 0 < a) (hM : 0 < M) (x : Bool) :
    Real.exp (dW a M x) = wt a M x :=
  Real.exp_log (wt_pos ha0 hM x)

theorem qW_pos {a M : ℝ} (ha1 : a < 1) (hM : 1 < M) : 0 < qW a M :=
  div_pos (by linarith) (by linarith)

theorem qW_nonneg {a M : ℝ} (ha1 : a < 1) (hM : 1 ≤ M) : 0 ≤ qW a M :=
  div_nonneg (by linarith) (by linarith)

theorem one_sub_qW {a M : ℝ} (ha1 : a < 1) (hM : 1 ≤ M) :
    1 - qW a M = (1 - a) / (M - a) := by
  have hMa : M - a ≠ 0 := by linarith
  unfold qW
  field_simp
  ring

theorem pi0_pos {a M : ℝ} (ha1 : a < 1) (hM : 1 < M) (x : Bool) : 0 < pi0 a M x := by
  cases x
  · exact qW_pos ha1 hM
  · simp only [pi0]
    rw [one_sub_qW ha1 hM.le]
    exact div_pos (by linarith) (by linarith)

theorem pi0_nonneg {a M : ℝ} (ha1 : a < 1) (hM : 1 ≤ M) (x : Bool) : 0 ≤ pi0 a M x := by
  cases x
  · exact qW_nonneg ha1 hM
  · simp only [pi0]
    rw [one_sub_qW ha1 hM]
    exact div_nonneg (by linarith) (by linarith)

theorem sum_pi0 (a M : ℝ) : ∑ x, pi0 a M x = 1 := by
  simp [pi0]

theorem sum_pi0_mul_wt {a M : ℝ} (ha1 : a < 1) (hM : 1 ≤ M) :
    ∑ x, pi0 a M x * wt a M x = 1 := by
  have hMa : M - a ≠ 0 := by linarith
  simp only [Fintype.sum_bool, pi0, wt, qW]
  field_simp
  ring

theorem Z0_eq_one {a M : ℝ} (ha0 : 0 < a) (ha1 : a < 1) (hM : 1 ≤ M) : Z0 a M = 1 := by
  unfold Z0
  simp only [exp_dW ha0 (by linarith : (0 : ℝ) < M)]
  exact sum_pi0_mul_wt ha1 hM

/-- `π₀(w²) = M + a - a M`. -/
theorem sum_pi0_mul_wt_sq {a M : ℝ} (ha1 : a < 1) (hM : 1 ≤ M) :
    ∑ x, pi0 a M x * wt a M x ^ 2 = M + a - a * M := by
  have hMa : M - a ≠ 0 := by linarith
  simp only [Fintype.sum_bool, pi0, wt, qW]
  field_simp
  ring

/-- `π₀(w²) - 1 = (M - 1)(1 - a)`. -/
theorem sum_pi0_mul_wt_sq_sub_one {a M : ℝ} (ha1 : a < 1) (hM : 1 ≤ M) :
    ∑ x, pi0 a M x * wt a M x ^ 2 - 1 = (M - 1) * (1 - a) := by
  rw [sum_pi0_mul_wt_sq ha1 hM]; ring

/-- `π = q₁ = π₀ e^{d} / π₀(e^{d})`. -/
theorem piT_eq_tilt {a M : ℝ} (ha0 : 0 < a) (ha1 : a < 1) (hM : 1 ≤ M) (x : Bool) :
    piT a M x = pi0 a M x * Real.exp (1 * dW a M x) / Z0 a M := by
  rw [Z0_eq_one ha0 ha1 hM, div_one, one_mul, exp_dW ha0 (by linarith), piT, mul_comm]

theorem sum_piT {a M : ℝ} (ha1 : a < 1) (hM : 1 ≤ M) : ∑ x, piT a M x = 1 := by
  simp only [piT, mul_comm (wt a M _)]
  exact sum_pi0_mul_wt ha1 hM

theorem ratio_eq {a M : ℝ} (ha1 : a < 1) (hM : 1 < M) (x : Bool) :
    piT a M x / pi0 a M x = wt a M x := by
  rw [piT, mul_div_cancel_right₀ _ (pi0_pos ha1 hM x).ne']

/-- `max π/π₀ = M`. -/
theorem iSup_ratio {a M : ℝ} (ha1 : a < 1) (hM : 1 < M) :
    ⨆ x, piT a M x / pi0 a M x = M := by
  rw [show (fun x => piT a M x / pi0 a M x) = wt a M from funext (ratio_eq ha1 hM)]
  refine le_antisymm (ciSup_le fun b => ?_) ?_
  · cases b
    · simp only [wt]; linarith
    · simp [wt]
  · exact le_ciSup_of_le (Set.finite_range _).bddAbove true (by simp [wt])

/-- The identity kernel preserves every law. -/
theorem idKernel_invariant (μ : Bool → ℝ) (y : Bool) : ∑ x, μ x * idKernel x y = μ y := by
  simp [idKernel]

theorem grid_zero {T : ℕ} (hT : 1 ≤ T) (ε : ℝ) : grid T ε 0 = 0 := by
  simp [grid, show 0 < T by omega]

theorem grid_last (T : ℕ) (ε : ℝ) : grid T ε T = 1 := by simp [grid]

theorem grid_incr {T : ℕ} (ε : ℝ) {t : ℕ} (ht1 : 1 ≤ t) (ht : t < T) :
    grid T ε t - grid T ε (t - 1) = ε := by
  have h' : t - 1 < T := by omega
  simp only [grid, ite_eq_left ht, ite_eq_left h']
  rw [Nat.cast_sub ht1]
  push_cast
  ring

theorem grid_incr_last {T : ℕ} (hT : 1 ≤ T) (ε : ℝ) :
    grid T ε T - grid T ε (T - 1) = 1 - ((T - 1 : ℕ) : ℝ) * ε := by
  have h' : T - 1 < T := by omega
  simp only [grid, lt_irrefl, ↓reduceIte, ite_eq_left h']

/-- On `0 ≤ ε < 1/T` the grid is increasing at its last step: `ξ_{T-1} < ξ_T = 1`. -/
theorem grid_lt_one {T : ℕ} (hT : 1 ≤ T) {ε : ℝ} (hε0 : 0 ≤ ε) (hε : ε < 1 / T) :
    ((T - 1 : ℕ) : ℝ) * ε < 1 := by
  have hTpos : (0 : ℝ) < T := by exact_mod_cast hT
  have hle : ((T - 1 : ℕ) : ℝ) ≤ T := by exact_mod_cast Nat.sub_le T 1
  have h1 : ε * T < 1 := by rwa [lt_div_iff₀ hTpos] at hε
  have h2 := mul_le_mul_of_nonneg_right hle hε0
  linarith

end witness

/-! ## 5. The exact finite-history law -/

/-- A history: the start population `X_0^{1:N}` and the ancestor vectors `A_1, …, A_{T-1}`. -/
abbrev Hist (T N : ℕ) := (Fin N → Bool) × (Fin (T - 1) → Fin N → Fin N)

/-- The stage potential `e^{ε d}` (stages `1, …, T-1`, increment `Δ_t = ε`). -/
def gPot (a M ε : ℝ) (x : Bool) : ℝ := Real.exp (ε * dW a M x)

/-- The final potential `e^{(1 - (T-1)ε) d}` (stage `T`, increment `Δ_T = 1 - (T-1)ε`). -/
def fPot (a M : ℝ) (T : ℕ) (ε : ℝ) (x : Bool) : ℝ :=
  Real.exp ((1 - ((T - 1 : ℕ) : ℝ) * ε) * dW a M x)

/-- Probability of a history. -/
def histProb (a M : ℝ) (T N : ℕ) (ε : ℝ) (h : Hist T N) : ℝ :=
  (∏ i, pi0 a M (h.1 i)) * pathProb (gPot a M ε) (T - 1) h.1 h.2

/-- The evidence estimate `W_ε = ∏_t N⁻¹ ∑_l e^{Δ_t d(X_{t-1}^l)} / π₀(e^d)` on a history. -/
def W_eps (a M : ℝ) (T N : ℕ) (ε : ℝ) (h : Hist T N) : ℝ :=
  pathEvid (gPot a M ε) (fPot a M T ε) (T - 1) h.1 h.2 / Z0 a M

/-- `E W_ε`. -/
def EW (a M : ℝ) (T N : ℕ) (ε : ℝ) : ℝ := ∑ h : Hist T N, histProb a M T N ε h * W_eps a M T N ε h

/-- `E W_ε²`. -/
def EW2 (a M : ℝ) (T N : ℕ) (ε : ℝ) : ℝ :=
  ∑ h : Hist T N, histProb a M T N ε h * W_eps a M T N ε h ^ 2

/-- `Var(W_ε) = E W_ε² - (E W_ε)²`. -/
def VarW (a M : ℝ) (T N : ℕ) (ε : ℝ) : ℝ := EW2 a M T N ε - EW a M T N ε ^ 2

/-- The start slot `𝖠(i)` from which slot `i` (after the `T-1` resamplings) descends. -/
def anc {T N : ℕ} (h : Hist T N) (i : Fin N) : Fin N := ancestor (T - 1) h.2 i

theorem gPot_pos (a M ε : ℝ) (x : Bool) : 0 < gPot a M ε x := Real.exp_pos _

theorem gPot_zero (a M : ℝ) : gPot a M 0 = fun _ => 1 := by
  funext x; simp [gPot]

theorem fPot_zero {a M : ℝ} (ha0 : 0 < a) (hM : 0 < M) (T : ℕ) : fPot a M T 0 = wt a M := by
  funext x; simp [fPot, exp_dW ha0 hM]

theorem fPot_one {a M : ℝ} (ha0 : 0 < a) (hM : 0 < M) (ε : ℝ) : fPot a M 1 ε = wt a M := by
  funext x; simp [fPot, exp_dW ha0 hM]

/-- `(e^{εd})^{T-1} e^{(1-(T-1)ε)d} = e^{d}`: the increments sum to one. -/
theorem gPot_pow_mul_fPot (a M ε : ℝ) (T : ℕ) (x : Bool) :
    gPot a M ε x ^ (T - 1) * fPot a M T ε x = Real.exp (dW a M x) := by
  simp only [gPot, fPot]
  rw [← Real.exp_nat_mul, ← Real.exp_add]
  congr 1
  ring

theorem hS_gPot {a M ε : ℝ} {N : ℕ} (hN : 0 < N) (x : Fin N → Bool) :
    ∑ l, gPot a M ε (x l) ≠ 0 :=
  (sum_pos_of_pos hN _ (gPot_pos a M ε) x).ne'

/-- Factorisation of a sum over histories of a product of a start term and a resampling term. -/
theorem sum_hist_mul {T N : ℕ} (P : (Fin N → Bool) → ℝ) (Q : (Fin (T - 1) → Fin N → Fin N) → ℝ) :
    ∑ h : Hist T N, P h.1 * Q h.2 = (∑ x, P x) * ∑ As, Q As :=
  (Fintype.sum_prod_type _).trans (Finset.sum_mul_sum _ _ _ _).symm

theorem histProb_nonneg {a M : ℝ} (ha1 : a < 1) (hM : 1 ≤ M) (T N : ℕ) (ε : ℝ)
    (h : Hist T N) : 0 ≤ histProb a M T N ε h :=
  mul_nonneg (Finset.prod_nonneg fun _ _ => pi0_nonneg ha1 hM _)
    (pathProb_nonneg _ (fun y => (gPot_pos a M ε y).le) _ _ _)

theorem sum_histProb (a M : ℝ) (T : ℕ) {N : ℕ} (hN : 0 < N) (ε : ℝ) :
    ∑ h : Hist T N, histProb a M T N ε h = 1 := by
  have h1 : ∀ x0 : Fin N → Bool, ∑ As : Fin (T - 1) → Fin N → Fin N,
      histProb a M T N ε (x0, As) = ∏ i, pi0 a M (x0 i) := by
    intro x0
    simp only [histProb]
    rw [← Finset.mul_sum, sum_pathProb _ (hS_gPot hN) (T - 1) x0, mul_one]
  rw [Fintype.sum_prod_type, Finset.sum_congr rfl fun x0 _ => h1 x0]
  exact sum_prod_eq_one _ (sum_pi0 a M)

theorem continuous_histProb (a M : ℝ) (T : ℕ) {N : ℕ} (hN : 0 < N) (h : Hist T N) :
    Continuous fun ε => histProb a M T N ε h := by
  unfold histProb
  exact continuous_const.mul
    (continuous_pathProb hN (gPot a M) (fun y => by unfold gPot; fun_prop)
      (fun ε y => gPot_pos a M ε y) _ _ _)

theorem continuous_W_eps (a M : ℝ) (T : ℕ) {N : ℕ} (h : Hist T N) :
    Continuous fun ε => W_eps a M T N ε h := by
  unfold W_eps
  exact (continuous_pathEvid (gPot a M) (fPot a M T)
    (fun y => by unfold gPot; fun_prop) (fun y => by unfold fPot; fun_prop) _ _ _).div_const _

theorem continuousOn_histProb (a M : ℝ) (T : ℕ) {N : ℕ} (hN : 0 < N) (h : Hist T N) :
    ContinuousOn (fun ε => histProb a M T N ε h) (Ico 0 (1 / T)) :=
  (continuous_histProb a M T hN h).continuousOn

theorem continuousOn_W_eps (a M : ℝ) (T : ℕ) {N : ℕ} (h : Hist T N) :
    ContinuousOn (fun ε => W_eps a M T N ε h) (Ico 0 (1 / T)) :=
  (continuous_W_eps a M T h).continuousOn

theorem continuous_EW2 (a M : ℝ) (T : ℕ) {N : ℕ} (hN : 0 < N) :
    Continuous fun ε => EW2 a M T N ε := by
  unfold EW2
  exact continuous_finsetSum _ fun h _ =>
    (continuous_histProb a M T hN h).mul ((continuous_W_eps a M T h).pow 2)

/-- Unbiasedness: `E W_ε = 1` (for every `ε`, in particular on `[0, 1/T)`). -/
theorem EW_eq_one {a M : ℝ} (ha0 : 0 < a) (ha1 : a < 1) (hM : 1 ≤ M) (T : ℕ) {N : ℕ}
    (hN : 0 < N) (ε : ℝ) : EW a M T N ε = 1 := by
  have hZ : Z0 a M ≠ 0 := by rw [Z0_eq_one ha0 ha1 hM]; exact one_ne_zero
  have inner : ∀ x0 : Fin N → Bool,
      ∑ As : Fin (T - 1) → Fin N → Fin N, histProb a M T N ε (x0, As) * W_eps a M T N ε (x0, As)
        = (∏ i, pi0 a M (x0 i)) * empMean x0 (fun y => Real.exp (dW a M y)) / Z0 a M := by
    intro x0
    have hpow : (fun y => gPot a M ε y ^ (T - 1) * fPot a M T ε y) =
        fun y => Real.exp (dW a M y) := funext (gPot_pow_mul_fPot a M ε T)
    have key := sum_pathProb_mul_pathEvid hN (gPot a M ε) (fPot a M T ε) (hS_gPot hN) (T - 1) x0
    rw [hpow] at key
    rw [← key, Finset.mul_sum, Finset.sum_div]
    refine Finset.sum_congr rfl fun As _ => ?_
    simp only [histProb, W_eps]
    ring
  unfold EW
  rw [Fintype.sum_prod_type, Finset.sum_congr rfl fun x0 _ => inner x0, ← Finset.sum_div,
    sum_prod_mul_empMean hN _ (sum_pi0 a M)]
  exact div_self hZ

/-- `E W_ε² → E W_0²` as `ε ↓ 0`. -/
theorem tendsto_EW2 (a M : ℝ) (T : ℕ) {N : ℕ} (hN : 0 < N) :
    Tendsto (fun ε => ∑ h : Hist T N, histProb a M T N ε h * (W_eps a M T N ε h) ^ 2)
      (𝓝[>] 0) (𝓝 (∑ h : Hist T N, histProb a M T N 0 h * (W_eps a M T N 0 h) ^ 2)) :=
  ((continuous_EW2 a M T hN).tendsto 0).mono_left nhdsWithin_le_nhds

/-! ## 6. Lineage coalescence at `ε = 0` -/

theorem histProb_zero (a M : ℝ) (T N : ℕ) (h : Hist T N) :
    histProb a M T N 0 h = (∏ i, pi0 a M (h.1 i)) * ((1 : ℝ) / N) ^ (N * (T - 1)) := by
  rw [histProb, gPot_zero, pathProb_one]

theorem W_eps_zero {a M : ℝ} (ha0 : 0 < a) (ha1 : a < 1) (hM : 1 ≤ M) (T : ℕ) {N : ℕ}
    (hN : 0 < N) (h : Hist T N) :
    W_eps a M T N 0 h = empMean (h.1 ∘ ancestor (T - 1) h.2) (wt a M) := by
  rw [W_eps, gPot_zero, fPot_zero ha0 (by linarith), pathEvid_one hN, Z0_eq_one ha0 ha1 hM,
    div_one]

/-- The joint law of `(I, J)` (independent uniform slots) and the history at `ε = 0`:
`P(𝖠(I) ≠ 𝖠(J))`. -/
def lineageSplitProb (a M : ℝ) (T N : ℕ) : ℝ :=
  ∑ ω : (Fin N × Fin N) × Hist T N,
    (1 / (N : ℝ) ^ 2) * histProb a M T N 0 ω.2 * (if anc ω.2 ω.1.1 ≠ anc ω.2 ω.1.2 then 1 else 0)

/-- **Lineage coalescence.** `P(𝖠(I) ≠ 𝖠(J)) = (1 - 1/N)^T`. -/
theorem lineageSplitProb_eq (a M : ℝ) {T N : ℕ} (hT : 1 ≤ T) (hN : 0 < N) :
    lineageSplitProb a M T N = (1 - 1 / (N : ℝ)) ^ T := by
  have hN' : (N : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hN.ne'
  have hpi : ∑ x0 : Fin N → Bool, ∏ i, pi0 a M (x0 i) = 1 := sum_prod_eq_one _ (sum_pi0 a M)
  have hstep : ∀ IJ : Fin N × Fin N,
      ∑ h : Hist T N, (1 / (N : ℝ) ^ 2) * histProb a M T N 0 h *
          (if anc h IJ.1 ≠ anc h IJ.2 then 1 else 0) =
        ∑ As : Fin (T - 1) → Fin N → Fin N, (1 / (N : ℝ) ^ 2) *
          (((1 : ℝ) / N) ^ (N * (T - 1)) *
            (if ancestor (T - 1) As IJ.1 = ancestor (T - 1) As IJ.2 then 0 else 1)) := by
    intro IJ
    have e : ∀ h : Hist T N, (1 / (N : ℝ) ^ 2) * histProb a M T N 0 h *
        (if anc h IJ.1 ≠ anc h IJ.2 then 1 else 0) =
          (∏ i, pi0 a M (h.1 i)) * ((1 / (N : ℝ) ^ 2) * (((1 : ℝ) / N) ^ (N * (T - 1)) *
            (if ancestor (T - 1) h.2 IJ.1 = ancestor (T - 1) h.2 IJ.2 then 0 else 1))) := by
      intro h
      rw [histProb_zero]
      by_cases hc : ancestor (T - 1) h.2 IJ.1 = ancestor (T - 1) h.2 IJ.2
      · have hc' : ¬(anc h IJ.1 ≠ anc h IJ.2) := not_not.mpr hc
        rw [ite_eq_right hc', ite_eq_left hc]
        ring
      · have hc' : anc h IJ.1 ≠ anc h IJ.2 := hc
        rw [ite_eq_left hc', ite_eq_right hc]
        ring
    rw [Finset.sum_congr rfl fun h _ => e h,
      sum_hist_mul (fun x0 => ∏ i, pi0 a M (x0 i)) (fun As => (1 / (N : ℝ) ^ 2) *
        (((1 : ℝ) / N) ^ (N * (T - 1)) *
          (if ancestor (T - 1) As IJ.1 = ancestor (T - 1) As IJ.2 then 0 else 1))),
      hpi, one_mul]
  have hT' : T - 1 + 1 = T := by omega
  calc lineageSplitProb a M T N
      = ∑ IJ : Fin N × Fin N, ∑ h : Hist T N, (1 / (N : ℝ) ^ 2) * histProb a M T N 0 h *
          (if anc h IJ.1 ≠ anc h IJ.2 then 1 else 0) := by
        unfold lineageSplitProb
        exact Fintype.sum_prod_type _
    _ = ∑ IJ : Fin N × Fin N, ∑ As : Fin (T - 1) → Fin N → Fin N, (1 / (N : ℝ) ^ 2) *
          (((1 : ℝ) / N) ^ (N * (T - 1)) *
            (if ancestor (T - 1) As IJ.1 = ancestor (T - 1) As IJ.2 then 0 else 1)) :=
        Finset.sum_congr rfl fun IJ _ => hstep IJ
    _ = (1 / (N : ℝ) ^ 2) * pairSum N (T - 1) (fun u v => if u = v then 0 else 1) := by
        rw [Finset.sum_comm]
        simp only [pairSum, Finset.mul_sum]
    _ = (1 - 1 / (N : ℝ)) ^ T := by
        rw [pairSum_ne hN (T - 1), hT', ← mul_assoc, one_div_mul_cancel (pow_ne_zero 2 hN'),
          one_mul]

/-- Second moment of the iid start read through a slot map `k`. -/
theorem sum_prod_mul_empMean_sq {β : Type*} [Fintype β] {N : ℕ} (p : β → ℝ)
    (hp : ∑ b, p b = 1) (φ : β → ℝ) (k : Fin N → Fin N) :
    ∑ x : Fin N → β, (∏ i, p (x i)) * empMean (x ∘ k) φ ^ 2 =
      (1 / (N : ℝ) ^ 2) * ∑ IJ : Fin N × Fin N,
        (if k IJ.1 = k IJ.2 then ∑ b, p b * (φ b * φ b)
          else (∑ b, p b * φ b) * ∑ b, p b * φ b) := by
  have e : ∀ x : Fin N → β, (∏ i, p (x i)) * empMean (x ∘ k) φ ^ 2 =
      (1 / (N : ℝ) ^ 2) * ∑ IJ : Fin N × Fin N,
        (∏ i, p (x i)) * (φ (x (k IJ.1)) * φ (x (k IJ.2))) := by
    intro x
    have hsq : empMean (x ∘ k) φ ^ 2 =
        (1 / (N : ℝ) ^ 2) * ∑ IJ : Fin N × Fin N, φ (x (k IJ.1)) * φ (x (k IJ.2)) := by
      rw [Fintype.sum_prod_type' (f := fun I J => φ (x (k I)) * φ (x (k J))),
        ← Finset.sum_mul_sum]
      simp only [empMean, Function.comp_apply]
      ring
    rw [hsq]
    simp only [Finset.mul_sum]
    exact Finset.sum_congr rfl fun _ _ => by ring
  rw [Finset.sum_congr rfl fun x _ => e x, ← Finset.mul_sum, Finset.sum_comm]
  congr 1
  refine Finset.sum_congr rfl fun IJ _ => ?_
  by_cases hIJ : k IJ.1 = k IJ.2
  · rw [ite_eq_left hIJ, ← sum_prod_mul_apply p hp (k IJ.1) (fun b => φ b * φ b)]
    exact Finset.sum_congr rfl fun x _ => by rw [hIJ]
  · rw [ite_eq_right hIJ, sum_prod_mul_apply_mul_apply p hp hIJ φ φ]

/-- **The limit second moment.** `E W_0² - 1 = (M - 1)(1 - a)(1 - (1 - 1/N)^T)`. -/
theorem EW2_zero_sub_one {a M : ℝ} (ha0 : 0 < a) (ha1 : a < 1) (hM : 1 ≤ M) {T N : ℕ}
    (hT : 1 ≤ T) (hN : 0 < N) :
    ∑ h : Hist T N, histProb a M T N 0 h * (W_eps a M T N 0 h) ^ 2 - 1 =
      (M - 1) * (1 - a) * (1 - (1 - 1 / (N : ℝ)) ^ T) := by
  have hN' : (N : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hN.ne'
  have hNN : 1 / (N : ℝ) ^ 2 * (N : ℝ) ^ 2 = 1 := one_div_mul_cancel (pow_ne_zero 2 hN')
  have hs1 : ∑ b, pi0 a M b * wt a M b = 1 := sum_pi0_mul_wt ha1 hM
  have hs2 : ∑ b, pi0 a M b * (wt a M b * wt a M b) = (M - 1) * (1 - a) + 1 := by
    have := sum_pi0_mul_wt_sq_sub_one ha1 hM
    simp only [sq] at this
    linarith
  have hcsum : ∑ _As : Fin (T - 1) → Fin N → Fin N, ((1 : ℝ) / N) ^ (N * (T - 1)) = 1 := by
    have := sum_pathProb (fun _ : Bool => (1 : ℝ))
      (fun x => (sum_pos_of_pos hN _ (fun _ => one_pos) x).ne') (T - 1) (fun _ : Fin N => false)
    simpa only [pathProb_one] using this
  have hinner : ∀ As : Fin (T - 1) → Fin N → Fin N,
      ∑ x0 : Fin N → Bool, histProb a M T N 0 (x0, As) * W_eps a M T N 0 (x0, As) ^ 2 =
        ((M - 1) * (1 - a) + 1) * ((1 : ℝ) / N) ^ (N * (T - 1)) -
          (M - 1) * (1 - a) * (1 / (N : ℝ) ^ 2) * (((1 : ℝ) / N) ^ (N * (T - 1)) *
            ∑ IJ : Fin N × Fin N,
              (if ancestor (T - 1) As IJ.1 = ancestor (T - 1) As IJ.2 then 0 else 1)) := by
    intro As
    have e1 : ∀ x0 : Fin N → Bool,
        histProb a M T N 0 (x0, As) * W_eps a M T N 0 (x0, As) ^ 2 =
          ((1 : ℝ) / N) ^ (N * (T - 1)) *
            ((∏ i, pi0 a M (x0 i)) * empMean (x0 ∘ ancestor (T - 1) As) (wt a M) ^ 2) := by
      intro x0
      simp only [histProb_zero, W_eps_zero ha0 ha1 hM T hN]
      ring
    rw [Finset.sum_congr rfl fun x0 _ => e1 x0, ← Finset.mul_sum,
      sum_prod_mul_empMean_sq _ (sum_pi0 a M), hs1, hs2]
    have hite : ∀ IJ : Fin N × Fin N,
        (if ancestor (T - 1) As IJ.1 = ancestor (T - 1) As IJ.2
          then (M - 1) * (1 - a) + 1 else 1 * 1) =
          ((M - 1) * (1 - a) + 1) - (M - 1) * (1 - a) *
            (if ancestor (T - 1) As IJ.1 = ancestor (T - 1) As IJ.2 then 0 else 1) := by
      intro IJ
      split_ifs <;> ring
    rw [Finset.sum_congr rfl fun IJ _ => hite IJ, Finset.sum_sub_distrib, ← Finset.mul_sum,
      Finset.sum_const, Finset.card_univ, Fintype.card_prod, Fintype.card_fin, nsmul_eq_mul,
      Nat.cast_mul]
    linear_combination (((1 : ℝ) / N) ^ (N * (T - 1)) * ((M - 1) * (1 - a) + 1)) * hNN
  have hpair : ∑ As : Fin (T - 1) → Fin N → Fin N, ((1 : ℝ) / N) ^ (N * (T - 1)) *
      ∑ IJ : Fin N × Fin N,
        (if ancestor (T - 1) As IJ.1 = ancestor (T - 1) As IJ.2 then (0 : ℝ) else 1) =
      (N : ℝ) ^ 2 * (1 - 1 / N) ^ T := by
    have hT' : T - 1 + 1 = T := by omega
    have h := pairSum_ne hN (T - 1)
    rw [hT'] at h
    rw [← h]
    simp only [pairSum, Finset.mul_sum]
  have hsplit : ∑ h : Hist T N, histProb a M T N 0 h * W_eps a M T N 0 h ^ 2 =
      ∑ As : Fin (T - 1) → Fin N → Fin N, ∑ x0 : Fin N → Bool,
        histProb a M T N 0 (x0, As) * W_eps a M T N 0 (x0, As) ^ 2 := by
    rw [Fintype.sum_prod_type, Finset.sum_comm]
  rw [hsplit, Finset.sum_congr rfl fun As _ => hinner As, Finset.sum_sub_distrib,
    ← Finset.mul_sum, hcsum, ← Finset.mul_sum, hpair]
  linear_combination (-((M - 1) * (1 - a)) * (1 - 1 / (N : ℝ)) ^ T) * hNN

/-! ## 7. Claim 1: sharpness of `V` -/

/-- `Var(W_ε) = E[(W_ε - 1)²]`. -/
theorem VarW_eq {a M : ℝ} (ha0 : 0 < a) (ha1 : a < 1) (hM : 1 ≤ M) (T : ℕ) {N : ℕ}
    (hN : 0 < N) (ε : ℝ) :
    VarW a M T N ε = ∑ h : Hist T N, histProb a M T N ε h * (W_eps a M T N ε h - 1) ^ 2 := by
  have h1 := EW_eq_one ha0 ha1 hM T hN ε
  have h0 := sum_histProb a M T hN ε
  unfold VarW EW2
  rw [h1]
  unfold EW at h1
  have e : ∀ h : Hist T N, histProb a M T N ε h * (W_eps a M T N ε h - 1) ^ 2 =
      histProb a M T N ε h * W_eps a M T N ε h ^ 2 -
        2 * (histProb a M T N ε h * W_eps a M T N ε h) + histProb a M T N ε h := fun h => by
    ring
  rw [Finset.sum_congr rfl fun h _ => e h, Finset.sum_add_distrib, Finset.sum_sub_distrib,
    ← Finset.mul_sum, h1, h0]
  ring

theorem VarW_nonneg {a M : ℝ} (ha0 : 0 < a) (ha1 : a < 1) (hM : 1 ≤ M) (T : ℕ) {N : ℕ}
    (hN : 0 < N) (ε : ℝ) : 0 ≤ VarW a M T N ε := by
  rw [VarW_eq ha0 ha1 hM T hN ε]
  exact Finset.sum_nonneg fun h _ => mul_nonneg (histProb_nonneg ha1 hM T N ε h) (sq_nonneg _)

/-- `E W_ε = 1` on `[0, 1/T)`. -/
theorem EW_eq_one_on {a M : ℝ} (ha0 : 0 < a) (ha1 : a < 1) (hM : 1 ≤ M) (T : ℕ) {N : ℕ}
    (hN : 0 < N) : ∀ ε ∈ Ico (0 : ℝ) (1 / T), EW a M T N ε = 1 :=
  fun ε _ => EW_eq_one ha0 ha1 hM T hN ε

/-- `Var(W_ε) → (M - 1)(1 - a)(1 - (1 - 1/N)^T)` as `ε ↓ 0`. -/
theorem tendsto_VarW {a M : ℝ} (ha0 : 0 < a) (ha1 : a < 1) (hM : 1 ≤ M) {T N : ℕ}
    (hT : 1 ≤ T) (hN : 0 < N) :
    Tendsto (fun ε => VarW a M T N ε) (𝓝[>] 0)
      (𝓝 ((M - 1) * (1 - a) * (1 - (1 - 1 / (N : ℝ)) ^ T))) := by
  have hV : (fun ε => VarW a M T N ε) = fun ε => EW2 a M T N ε - 1 := by
    funext ε
    rw [VarW, EW_eq_one ha0 ha1 hM T hN ε]
    ring
  rw [hV, ← EW2_zero_sub_one ha0 ha1 hM hT hN]
  exact (tendsto_EW2 a M T hN).sub_const 1

/-- For `M = 1` the witness has `V = 0` and `Var(W_ε) = 0`. -/
theorem VarW_eq_zero_of_M_eq_one {a : ℝ} (ha0 : 0 < a) (ha1 : a < 1) (T : ℕ) {N : ℕ}
    (hN : 0 < N) (ε : ℝ) : VarW a 1 T N ε = 0 := by
  rw [VarW_eq ha0 ha1 le_rfl T hN ε]
  refine Finset.sum_eq_zero fun h _ => ?_
  by_cases hx : h.1 = fun _ => true
  · have hW : W_eps a 1 T N ε h = 1 := by
      rw [W_eps, hx, pathEvid_const hN, Z0_eq_one ha0 ha1 le_rfl, div_one]
      simp [gPot, fPot, dW, wt]
    rw [hW]
    ring
  · obtain ⟨j, hj⟩ : ∃ j, h.1 j = false := by
      by_contra hcon
      exact hx (funext fun j => by simpa using (not_exists.mp hcon) j)
    have h0 : ∏ i, pi0 a 1 (h.1 i) = 0 :=
      Finset.prod_eq_zero (Finset.mem_univ j) (by rw [hj]; simp [pi0, qW])
    rw [histProb, h0]
    ring

/-- **Claim 1 (sharpness of `V`).** For `M ≥ 1`, `N ≥ 1`, `T ≥ 1`, `η > 0` there are
`a ∈ (0, 1)` and `ε ∈ (0, 1/T)` for which the two-state witness has
`Var(W_ε) ≥ (M - 1)(1 - (1 - 1/N)^T) - η`. -/
theorem claim1_sharpness {M η : ℝ} {N T : ℕ} (hM : 1 ≤ M) (hN : 1 ≤ N) (hT : 1 ≤ T)
    (hη : 0 < η) :
    ∃ a ε : ℝ, 0 < a ∧ a < 1 ∧ 0 < ε ∧ ε < 1 / T ∧
      VarW a M T N ε ≥ (M - 1) * (1 - (1 - 1 / (N : ℝ)) ^ T) - η := by
  have hN0 : 0 < N := hN
  have hNr : (1 : ℝ) ≤ N := by exact_mod_cast hN
  have hTr : (0 : ℝ) < T := by exact_mod_cast hT
  have hTpos : (0 : ℝ) < 1 / T := div_pos one_pos hTr
  have hinv0 : 0 ≤ 1 / (N : ℝ) := by positivity
  have hinv1 : 1 / (N : ℝ) ≤ 1 := (div_le_one₀ (by linarith)).mpr hNr
  have hP0 : 0 ≤ (1 - 1 / (N : ℝ)) ^ T := pow_nonneg (by linarith) T
  have hP1 : (1 - 1 / (N : ℝ)) ^ T ≤ 1 := pow_le_one₀ (by linarith) (by linarith)
  rcases eq_or_lt_of_le hM with hM1 | hM1
  · refine ⟨1 / 2, 1 / (2 * T), by norm_num, by norm_num, div_pos one_pos (by linarith),
      one_div_lt_one_div_of_lt hTr (by linarith), ?_⟩
    rw [← hM1]
    have := VarW_nonneg (a := 1 / 2) (M := 1) (by norm_num) (by norm_num) le_rfl T hN0
      (1 / (2 * T))
    linarith
  · have hM1' : 0 < M - 1 := by linarith
    set a : ℝ := min (1 / 2) (η / (2 * (M - 1))) with ha
    have ha0 : 0 < a := lt_min (by norm_num) (by positivity)
    have ha1 : a < 1 := lt_of_le_of_lt (min_le_left _ _) (by norm_num)
    have haη : (M - 1) * a ≤ η / 2 := by
      have hle : a ≤ η / (2 * (M - 1)) := min_le_right _ _
      calc (M - 1) * a ≤ (M - 1) * (η / (2 * (M - 1))) :=
            mul_le_mul_of_nonneg_left hle hM1'.le
        _ = η / 2 := by field_simp
    have hac : (M - 1) * a * (1 - (1 - 1 / (N : ℝ)) ^ T) ≤ η / 2 := by
      have h1 : (M - 1) * a * (1 - (1 - 1 / (N : ℝ)) ^ T) ≤ (M - 1) * a * 1 :=
        mul_le_mul_of_nonneg_left (by linarith) (mul_nonneg hM1'.le ha0.le)
      linarith
    have hlim := tendsto_VarW ha0 ha1 hM hT hN0
    have hev : ∀ᶠ ε in 𝓝[>] (0 : ℝ),
        (M - 1) * (1 - a) * (1 - (1 - 1 / (N : ℝ)) ^ T) - η / 2 < VarW a M T N ε :=
      (tendsto_order.1 hlim).1 _ (by linarith)
    have hev2 : ∀ᶠ ε in 𝓝[>] (0 : ℝ), ε ∈ Ioo 0 (1 / (T : ℝ)) := Ioo_mem_nhdsGT hTpos
    obtain ⟨ε, hε1, hε2⟩ := (hev.and hev2).exists
    refine ⟨a, ε, ha0, ha1, hε2.1, hε2.2, ?_⟩
    have hexp : (M - 1) * (1 - a) * (1 - (1 - 1 / (N : ℝ)) ^ T) =
        (M - 1) * (1 - (1 - 1 / (N : ℝ)) ^ T) - (M - 1) * a * (1 - (1 - 1 / (N : ℝ)) ^ T) := by
      ring
    rw [hexp] at hε1
    linarith

/-! ## 8. Claim 2: the lower tail at `T = 1` -/

/-- `P(W ≤ a)` at `T = 1` (grid `(0, 1)`). -/
def probWle (a M : ℝ) (N : ℕ) (ε : ℝ) : ℝ :=
  ∑ h : Hist 1 N, histProb a M 1 N ε h * (if W_eps a M 1 N ε h ≤ a then 1 else 0)

theorem W_eps_T1 {a M : ℝ} (ha0 : 0 < a) (ha1 : a < 1) (hM : 1 ≤ M) {N : ℕ} (ε : ℝ)
    (h : Hist 1 N) : W_eps a M 1 N ε h = empMean h.1 (wt a M) := by
  rw [W_eps, fPot_one ha0 (by linarith), Z0_eq_one ha0 ha1 hM, div_one]
  rfl

/-- At `T = 1`, `W = N⁻¹ ∑_i w(X_0^i) ≤ a` exactly when every weight equals `a`. -/
theorem empMean_wt_le_iff {a M : ℝ} {N : ℕ} (hN : 0 < N) (haM : a < M) (x : Fin N → Bool) :
    empMean x (wt a M) ≤ a ↔ x = fun _ => false := by
  have hN' : (0 : ℝ) < N := Nat.cast_pos.mpr hN
  have hge : ∀ b, a ≤ wt a M b := by intro b; cases b <;> simp [wt, haM.le]
  constructor
  · intro h
    by_contra hx
    obtain ⟨j, hj⟩ : ∃ j, x j = true := by
      by_contra hcon
      exact hx (funext fun j => by simpa using (not_exists.mp hcon) j)
    have hsingle : wt a M (x j) - a ≤ ∑ i, (wt a M (x i) - a) :=
      Finset.single_le_sum (f := fun i => wt a M (x i) - a)
        (fun i _ => sub_nonneg.mpr (hge _)) (Finset.mem_univ j)
    have hMj : wt a M true = M := rfl
    rw [hj, hMj, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
      nsmul_eq_mul] at hsingle
    rw [empMean, div_le_iff₀ hN'] at h
    linarith
  · rintro rfl
    simp only [empMean, wt, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    exact (mul_div_cancel_left₀ _ hN'.ne').le

/-- `P(W ≤ a) = q^N` at `T = 1`. -/
theorem probWle_eq {a M : ℝ} (ha0 : 0 < a) (ha1 : a < 1) (hM : 1 ≤ M) {N : ℕ} (hN : 0 < N)
    (ε : ℝ) : probWle a M N ε = qW a M ^ N := by
  have haM : a < M := by linarith
  have h1 : ∀ x0 : Fin N → Bool, ∑ As : Fin (1 - 1) → Fin N → Fin N,
      histProb a M 1 N ε (x0, As) * (if W_eps a M 1 N ε (x0, As) ≤ a then 1 else 0) =
        (∏ i, pi0 a M (x0 i)) * (if x0 = fun _ => false then 1 else 0) := by
    intro x0
    have e : ∀ As : Fin (1 - 1) → Fin N → Fin N,
        histProb a M 1 N ε (x0, As) * (if W_eps a M 1 N ε (x0, As) ≤ a then 1 else 0) =
          ((∏ i, pi0 a M (x0 i)) * (if x0 = fun _ => false then 1 else 0)) *
            pathProb (gPot a M ε) (1 - 1) x0 As := by
      intro As
      rw [W_eps_T1 ha0 ha1 hM ε]
      simp only [histProb, empMean_wt_le_iff hN haM]
      ring
    rw [Finset.sum_congr rfl fun As _ => e As, ← Finset.mul_sum,
      sum_pathProb _ (hS_gPot hN) (1 - 1) x0, mul_one]
  unfold probWle
  rw [Fintype.sum_prod_type, Finset.sum_congr rfl fun x0 _ => h1 x0]
  simp only [mul_ite, mul_one, mul_zero]
  rw [Finset.sum_ite_eq']
  simp [pi0]

/-- **Claim 2.** At `T = 1`, `P(W ≤ a) = q^N ≥ 1 - N(1 - a)/(M - a)`. -/
theorem claim2 {a M : ℝ} (ha0 : 0 < a) (ha1 : a < 1) (hM : 1 ≤ M) {N : ℕ} (hN : 0 < N)
    (ε : ℝ) : 1 - (N : ℝ) * (1 - a) / (M - a) ≤ probWle a M N ε := by
  have hMa : 0 < M - a := by linarith
  rw [probWle_eq ha0 ha1 hM hN ε]
  have hq : qW a M - 1 = -((1 - a) / (M - a)) := by
    rw [← one_sub_qW ha1 hM]; ring
  have hle : (1 - a) / (M - a) ≤ 1 := (div_le_one₀ hMa).mpr (by linarith)
  have hq2 : -2 ≤ qW a M - 1 := by rw [hq]; linarith
  have hb := one_add_mul_le_pow hq2 N
  rw [show (1 : ℝ) + (qW a M - 1) = qW a M by ring, hq] at hb
  have e : 1 - (N : ℝ) * (1 - a) / (M - a) = 1 + (N : ℝ) * -((1 - a) / (M - a)) := by ring
  rw [e]
  exact hb

/-- For `M = 1` the bound of Claim 2 is `1 - N ≤ 0`, so it holds for any probability. -/
theorem claim2_M_eq_one {a : ℝ} (ha1 : a < 1) {N : ℕ} (hN : 1 ≤ N) :
    1 - (N : ℝ) * (1 - a) / (1 - a) = 1 - N ∧ 1 - (N : ℝ) ≤ 0 := by
  have h1a : (1 : ℝ) - a ≠ 0 := by linarith
  refine ⟨by rw [mul_div_cancel_right₀ _ h1a], ?_⟩
  have : (1 : ℝ) ≤ N := by exact_mod_cast hN
  linarith

/-- Consequence: if `N ≤ (M - a)/(2(1 - a))` then `P(W ≤ a) ≥ 1/2`. -/
theorem consequence_half {a M : ℝ} (ha0 : 0 < a) (ha1 : a < 1) (hM : 1 ≤ M) {N : ℕ}
    (hN : 0 < N) (ε : ℝ) (hNle : (N : ℝ) ≤ (M - a) / (2 * (1 - a))) :
    1 / 2 ≤ probWle a M N ε := by
  have hMa : 0 < M - a := by linarith
  have h1a : 0 < 1 - a := by linarith
  have h := claim2 ha0 ha1 hM hN ε
  have hk : (N : ℝ) * (1 - a) / (M - a) ≤ 1 / 2 := by
    rw [le_div_iff₀ (by positivity)] at hNle
    rw [div_le_iff₀ hMa]
    linarith
  linarith

/-- Consequence: if `N ≥ 4(T+1)Mℓ/s²` with `0 < s ≤ 1`, then `ε_B = 2√((T+1)Mℓ/N) ≤ s`. -/
theorem consequence_epsB {T N : ℕ} {M ℓ s : ℝ} (hM : 0 < M) (hℓ : 0 < ℓ) (hs0 : 0 < s)
    (_hs1 : s ≤ 1) (hN : 4 * (T + 1) * M * ℓ / s ^ 2 ≤ N) :
    2 * Real.sqrt ((T + 1) * M * ℓ / N) ≤ s := by
  have hs2 : 0 < s ^ 2 := by positivity
  have hNpos : (0 : ℝ) < N := lt_of_lt_of_le (by positivity) hN
  have h1 : (T + 1) * M * ℓ / N ≤ (s / 2) ^ 2 := by
    rw [div_le_iff₀ hNpos]
    rw [div_le_iff₀ hs2] at hN
    nlinarith
  have h2 : Real.sqrt ((T + 1) * M * ℓ / N) ≤ s / 2 :=
    calc Real.sqrt ((T + 1) * M * ℓ / N) ≤ Real.sqrt ((s / 2) ^ 2) := Real.sqrt_le_sqrt h1
      _ = s / 2 := Real.sqrt_sq (by positivity)
  linarith

end SmcBvs.Thm4.WorstCaseCore
