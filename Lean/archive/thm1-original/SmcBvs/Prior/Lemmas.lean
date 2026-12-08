import SmcBvs.Prior.ModelPrior

/-!
# The capped `BB(1,p)` prior: [P1] `lem:prior` (a)–(e)

Source: [P1] = `Theory_work/Old_Projects/New_BVS_Headquarters/branch_snapshots/main@c4ef0dc/Docs/Theory/proofs/`
`T01_T02_contrast_dimension/PROOF_v3.tex`, Lemma `lem:prior` (l.113–137), and the line `∑_{k>m} q_k ≤ 2^{-m}`
of its proof of (c), used by W3-DIST `X.md` §4 (re-derived there, v0.3 P2-F4).

Notation: `w = wPrior p`, `q_k = C(p,k) w(k)`, `W_K = ∑_{k ≤ K} q_k`, `ϖ = varpi n p`. Throughout `1 ≤ p`
(at `p = 0`, `2p - 1` truncates to `0` in `ℕ` and (a) fails; the paper has `p ≥ 1`).

Statements written by the lead (fixed); proofs by the worker.
-/

noncomputable section
open scoped BigOperators
open Finset

namespace SmcBvs

/-- `q_k = C(p,k) w(k)`, the prior mass of all models of size `k` before the cap. -/
def qPrior (p k : ℕ) : ℝ := (Nat.choose p k : ℝ) * wPrior p k

/-- `W_K = ∑_{k ≤ K} q_k`, the normaliser of `ϖ`. -/
def WK (n p : ℕ) : ℝ := ∑ k ∈ range (capK n p + 1), qPrior p k

lemma varpi_eq (n p k : ℕ) : varpi n p k = wPrior p k / WK n p := rfl

lemma wPrior_pos (p k : ℕ) (hk : k ≤ 2 * p - 1) : 0 < wPrior p k := by
  have : (0 : ℝ) < (Nat.choose (2 * p - 1) k : ℝ) := by exact_mod_cast Nat.choose_pos hk
  unfold wPrior; positivity

lemma wPrior_nonneg (p k : ℕ) : 0 ≤ wPrior p k := by
  unfold wPrior; positivity

lemma qPrior_nonneg (p k : ℕ) : 0 ≤ qPrior p k := by
  unfold qPrior; exact mul_nonneg (by positivity) (wPrior_nonneg p k)

lemma wPrior_zero (p : ℕ) : wPrior p 0 = 1 / 2 := by
  simp [wPrior]

lemma qPrior_zero (p : ℕ) : qPrior p 0 = 1 / 2 := by
  simp [qPrior, wPrior_zero]

lemma wPrior_ne_zero {p k : ℕ} (hk : k ≤ 2 * p - 1) : wPrior p k ≠ 0 :=
  (wPrior_pos p k hk).ne'

/-- Ratio identity for `w`, valid whenever `k + 1 ≤ 2p - 1`... stated for `k + 1 ≤ p`. -/
lemma wPrior_succ_mul {p k : ℕ} (hk : k + 1 ≤ p) :
    wPrior p (k + 1) * (2 * (p : ℝ) - k - 1) = wPrior p k * ((k : ℝ) + 1) := by
  have hp : 1 ≤ p := by omega
  have hN : k + 1 ≤ 2 * p - 1 := by omega
  have h1 := Nat.choose_succ_right_eq (2 * p - 1) k
  have hpos1 : (0 : ℝ) < (Nat.choose (2 * p - 1) (k + 1) : ℝ) := by
    exact_mod_cast Nat.choose_pos hN
  have hpos0 : (0 : ℝ) < (Nat.choose (2 * p - 1) k : ℝ) := by
    exact_mod_cast Nat.choose_pos (by omega : k ≤ 2 * p - 1)
  have h1' : (Nat.choose (2 * p - 1) (k + 1) : ℝ) * ((k : ℝ) + 1)
      = (Nat.choose (2 * p - 1) k : ℝ) * (2 * (p : ℝ) - 1 - k) := by
    have := congrArg (fun x : ℕ => (x : ℝ)) h1
    simp only [Nat.cast_mul, Nat.cast_add, Nat.cast_one] at this
    rw [Nat.cast_sub (by omega : k ≤ 2 * p - 1), Nat.cast_sub (by omega : 1 ≤ 2 * p)] at this
    push_cast at this
    linarith
  unfold wPrior
  field_simp
  linarith

lemma qPrior_succ_mul {p k : ℕ} (hk : k + 1 ≤ p) :
    qPrior p (k + 1) * (2 * (p : ℝ) - k - 1) = qPrior p k * ((p : ℝ) - k) := by
  have hp : 1 ≤ p := by omega
  have hA := Nat.choose_succ_right_eq p k
  have hA' : (Nat.choose p (k + 1) : ℝ) * ((k : ℝ) + 1) = (Nat.choose p k : ℝ) * ((p : ℝ) - k) := by
    have := congrArg (fun x : ℕ => (x : ℝ)) hA
    simp only [Nat.cast_mul, Nat.cast_add, Nat.cast_one] at this
    rw [Nat.cast_sub (by omega : k ≤ p)] at this
    exact this
  have hB := wPrior_succ_mul hk
  have hk1 : (0 : ℝ) < (k : ℝ) + 1 := by positivity
  unfold qPrior
  have : ((Nat.choose p (k + 1) : ℝ) * ((k : ℝ) + 1)) * (wPrior p (k + 1) * (2 * (p : ℝ) - k - 1))
      = ((Nat.choose p k : ℝ) * ((p : ℝ) - k)) * (wPrior p k * ((k : ℝ) + 1)) := by
    rw [hA', hB]
  apply mul_right_cancel₀ hk1.ne'
  linarith [this]

lemma capK_le (n p : ℕ) : capK n p ≤ p := min_le_left _ _

lemma qPrior_partial {p : ℕ} :
    ∀ K, K ≤ p → (p : ℝ) * ∑ k ∈ range K, qPrior p k = p - (2 * (p : ℝ) - K) * qPrior p K := by
  intro K
  induction K with
  | zero => intro _; simp [qPrior_zero]; ring
  | succ K ih =>
    intro hK
    have h := ih (by omega)
    have h2 := qPrior_succ_mul hK
    rw [sum_range_succ, mul_add, h]
    push_cast
    linarith

lemma qPrior_le_pow {p : ℕ} (hp : 1 ≤ p) : ∀ k, 1 ≤ k → k ≤ p → qPrior p k ≤ (2 : ℝ)⁻¹ ^ k := by
  intro k hk
  induction k, hk using Nat.le_induction with
  | base =>
    intro _
    have h := qPrior_succ_mul (p := p) (k := 0) (by omega)
    rw [qPrior_zero] at h
    have hq := qPrior_nonneg p 1
    have hp' : (1 : ℝ) ≤ p := by exact_mod_cast hp
    simp at h ⊢
    nlinarith
  | succ k hk ih =>
    intro hkp
    have h := ih (by omega)
    have h2 := qPrior_succ_mul (p := p) (k := k) hkp
    have hq := qPrior_nonneg p (k + 1)
    have hq0 := qPrior_nonneg p k
    have hk' : (1 : ℝ) ≤ k := by exact_mod_cast hk
    have hkp' : (k : ℝ) + 1 ≤ p := by exact_mod_cast hkp
    have hpos : (0 : ℝ) < (p : ℝ) - k := by linarith
    have h3 : qPrior p (k + 1) ≤ qPrior p k / 2 := by
      have : qPrior p (k + 1) * (2 * ((p : ℝ) - k)) ≤ qPrior p (k + 1) * (2 * (p : ℝ) - k - 1) :=
        mul_le_mul_of_nonneg_left (by linarith) hq
      have : qPrior p (k + 1) * (2 * ((p : ℝ) - k)) ≤ qPrior p k * ((p : ℝ) - k) := by linarith
      by_contra! hcon
      nlinarith
    calc qPrior p (k + 1) ≤ qPrior p k / 2 := h3
      _ ≤ (2 : ℝ)⁻¹ ^ k / 2 := by linarith
      _ = (2 : ℝ)⁻¹ ^ (k + 1) := by rw [pow_succ]; ring

lemma geo_Ico (m N : ℕ) : ∑ k ∈ Ico (m + 1) (N + 1), (2 : ℝ)⁻¹ ^ k ≤ (2 : ℝ)⁻¹ ^ m := by
  rcases le_or_gt N m with h | h
  · rw [Ico_eq_empty (by omega)]; simp
  · have key : ∀ N, m ≤ N → ∑ k ∈ Ico (m + 1) (N + 1), (2 : ℝ)⁻¹ ^ k = (2 : ℝ)⁻¹ ^ m - (2 : ℝ)⁻¹ ^ N := by
      intro N hN
      induction N, hN using Nat.le_induction with
      | base => simp
      | succ N hN ih =>
        rw [sum_Ico_succ_top (by omega), ih, pow_succ]; ring
    rw [key N h.le]
    have : 0 ≤ (2 : ℝ)⁻¹ ^ N := by positivity
    linarith

/-- `lem:prior`(a), sum form: `∑_{k=0}^p C(p,k) w(k) = 1`. -/
theorem lem_prior_a_sum {p : ℕ} (hp : 1 ≤ p) : ∑ k ∈ range (p + 1), qPrior p k = 1 := by
  have h := qPrior_partial p le_rfl
  have hp' : (0 : ℝ) < p := by exact_mod_cast hp
  rw [sum_range_succ]
  have : ∑ k ∈ range p, qPrior p k = 1 - qPrior p p := by
    apply mul_left_cancel₀ hp'.ne'
    rw [h]; ring
  rw [this]; ring

/-- `lem:prior`(a), consequence: `1/2 = w(0) ≤ W_K ≤ 1`. -/
theorem lem_prior_a_WK {p : ℕ} (n : ℕ) (hp : 1 ≤ p) : wPrior p 0 = 1 / 2 ∧ 1 / 2 ≤ WK n p ∧ WK n p ≤ 1 := by
  refine ⟨wPrior_zero p, ?_, ?_⟩
  · unfold WK
    have h0 : (0 : ℕ) ∈ range (capK n p + 1) := by simp
    have := Finset.single_le_sum (f := fun k => qPrior p k) (fun k _ => qPrior_nonneg p k) h0
    simpa [qPrior_zero] using this
  · rw [← lem_prior_a_sum hp]
    unfold WK
    apply sum_le_sum_of_subset_of_nonneg
    · intro k hk; simp only [mem_range] at hk ⊢; have := capK_le n p; omega
    · intro k _ _; exact qPrior_nonneg p k

/-- `lem:prior`(b): `w(k+1)/w(k) = (k+1)/(2p-k-1)` for `0 ≤ k ≤ p-1`, written without division. -/
theorem lem_prior_b {p k : ℕ} (hp : 1 ≤ p) (hk : k ≤ p - 1) :
    wPrior p (k + 1) * (2 * (p : ℝ) - k - 1) = wPrior p k * ((k : ℝ) + 1) := by
  exact wPrior_succ_mul (by omega)

/-- The line in the proof of `lem:prior`(c) used by `X.md` §4: `∑_{k > m} q_k ≤ 2^{-m}` for every `m ≥ 0`. -/
theorem lem_prior_c_tail {p : ℕ} (hp : 1 ≤ p) (m : ℕ) :
    ∑ k ∈ (range (p + 1)).filter (fun k => m < k), qPrior p k ≤ (2 : ℝ)⁻¹ ^ m := by
  calc ∑ k ∈ (range (p + 1)).filter (fun k => m < k), qPrior p k
      ≤ ∑ k ∈ Ico (m + 1) (p + 1), (2 : ℝ)⁻¹ ^ k := by
        calc ∑ k ∈ (range (p + 1)).filter (fun k => m < k), qPrior p k
            ≤ ∑ k ∈ (range (p + 1)).filter (fun k => m < k), (2 : ℝ)⁻¹ ^ k := by
              apply sum_le_sum
              intro k hk
              simp only [mem_filter, mem_range] at hk
              exact qPrior_le_pow hp k (by omega) (by omega)
          _ ≤ ∑ k ∈ Ico (m + 1) (p + 1), (2 : ℝ)⁻¹ ^ k := by
              apply sum_le_sum_of_subset_of_nonneg
              · intro k hk; simp only [mem_filter, mem_range, mem_Ico] at hk ⊢; omega
              · intro k _ _; positivity
    _ ≤ (2 : ℝ)⁻¹ ^ m := geo_Ico m p

/-- `lem:prior`(c): `ϖ({S ∈ Ω : |S| > m}) ≤ 2^{1-m}` for every integer `m ≥ 0` (for `m < 0` the bound exceeds 1).
The mass of the models of size `k` in `Ω` is `C(p,k) ϖ(k)`. -/
theorem lem_prior_c {p : ℕ} (n : ℕ) (hp : 1 ≤ p) (m : ℕ) :
    ∑ k ∈ (range (capK n p + 1)).filter (fun k => m < k), (Nat.choose p k : ℝ) * varpi n p k
      ≤ 2 * (2 : ℝ)⁻¹ ^ m := by
  obtain ⟨-, hW1, -⟩ := lem_prior_a_WK (p := p) n hp
  have hWpos : 0 < WK n p := by linarith
  have h1 : ∀ k, (Nat.choose p k : ℝ) * varpi n p k = qPrior p k / WK n p := by
    intro k; rw [varpi_eq]; unfold qPrior; ring
  simp_rw [h1]
  rw [← sum_div, div_le_iff₀ hWpos]
  have h2 : ∑ k ∈ (range (capK n p + 1)).filter (fun k => m < k), qPrior p k
      ≤ ∑ k ∈ (range (p + 1)).filter (fun k => m < k), qPrior p k := by
    apply sum_le_sum_of_subset_of_nonneg
    · intro k hk; simp only [mem_filter, mem_range] at hk ⊢; have := capK_le n p; omega
    · intro k _ _; exact qPrior_nonneg p k
  have h3 := lem_prior_c_tail hp m
  have h4 : 0 ≤ (2 : ℝ)⁻¹ ^ m := by positivity
  nlinarith

/-- Lower bound on the size weight: `w(s₀) ≥ ½ (2p)^{-s₀}` for `s₀ ≤ 2p-1`. -/
theorem wPrior_ge {p s0 : ℕ} (hp : 1 ≤ p) (hs : s0 ≤ 2 * p - 1) :
    1 / (2 * (2 * (p : ℝ)) ^ s0) ≤ wPrior p s0 := by
  have hc : (Nat.choose (2 * p - 1) s0 : ℝ) ≤ (2 * (p : ℝ)) ^ s0 := by
    have h1 : Nat.choose (2 * p - 1) s0 ≤ (2 * p - 1) ^ s0 := Nat.choose_le_pow _ _
    have h2 : (2 * p - 1) ^ s0 ≤ (2 * p) ^ s0 := Nat.pow_le_pow_left (by omega) _
    have := h1.trans h2
    exact_mod_cast this
  have hcpos : (0 : ℝ) < (Nat.choose (2 * p - 1) s0 : ℝ) := by exact_mod_cast Nat.choose_pos hs
  unfold wPrior
  apply one_div_le_one_div_of_le (by positivity)
  linarith

/-- `lem:prior`(d): if `s₀ ≤ K` then `ϖ(s₀) ≥ ½ (2p)^{-s₀}`. -/
theorem lem_prior_d {n p s0 : ℕ} (hp : 1 ≤ p) (hs : s0 ≤ capK n p) :
    1 / (2 * (2 * (p : ℝ)) ^ s0) ≤ varpi n p s0 := by
  obtain ⟨-, hW1, hW2⟩ := lem_prior_a_WK (p := p) n hp
  have hWpos : 0 < WK n p := by linarith
  have hs' : s0 ≤ 2 * p - 1 := by have := capK_le n p; omega
  have hw := wPrior_pos p s0 hs'
  have hc : (Nat.choose (2 * p - 1) s0 : ℝ) ≤ (2 * (p : ℝ)) ^ s0 := by
    have h1 : Nat.choose (2 * p - 1) s0 ≤ (2 * p - 1) ^ s0 := Nat.choose_le_pow _ _
    have h2 : (2 * p - 1) ^ s0 ≤ (2 * p) ^ s0 := Nat.pow_le_pow_left (by omega) _
    have := h1.trans h2
    exact_mod_cast this
  have hcpos : (0 : ℝ) < (Nat.choose (2 * p - 1) s0 : ℝ) := by exact_mod_cast Nat.choose_pos hs'
  have h3 : 1 / (2 * (2 * (p : ℝ)) ^ s0) ≤ wPrior p s0 := by
    unfold wPrior
    apply one_div_le_one_div_of_le (by positivity)
    linarith
  rw [varpi_eq, le_div_iff₀ hWpos]
  nlinarith

/-- `R s0 j = C(p-s0, j) w(s0+j)/w(s0)`, the quantity bounded in `lem:prior`(e). -/
def RPrior (p s0 j : ℕ) : ℝ := (Nat.choose (p - s0) j : ℝ) * (wPrior p (s0 + j) / wPrior p s0)

lemma RPrior_zero {p s0 : ℕ} (hs : s0 ≤ 2 * p - 1) : RPrior p s0 0 = 1 := by
  have := wPrior_ne_zero (p := p) hs
  simp [RPrior, this]

lemma RPrior_succ {p s0 j : ℕ} (hsj : s0 + j + 1 ≤ p) :
    RPrior p s0 (j + 1) * ((j : ℝ) + 1) * (2 * (p : ℝ) - (s0 + j : ℕ) - 1)
      = RPrior p s0 j * ((p : ℝ) - s0 - j) * ((s0 + j : ℕ) + 1) := by
  have hA := Nat.choose_succ_right_eq (p - s0) j
  have hA' : (Nat.choose (p - s0) (j + 1) : ℝ) * ((j : ℝ) + 1)
      = (Nat.choose (p - s0) j : ℝ) * ((p : ℝ) - s0 - j) := by
    have := congrArg (fun x : ℕ => (x : ℝ)) hA
    simp only [Nat.cast_mul, Nat.cast_add, Nat.cast_one] at this
    rw [Nat.cast_sub (by omega : j ≤ p - s0), Nat.cast_sub (by omega : s0 ≤ p)] at this
    exact this
  have hB := wPrior_succ_mul (p := p) (k := s0 + j) hsj
  have ha := wPrior_ne_zero (p := p) (k := s0) (by omega)
  have key : ((Nat.choose (p - s0) (j + 1) : ℝ) * ((j : ℝ) + 1)) *
        (wPrior p (s0 + j + 1) * (2 * (p : ℝ) - (s0 + j : ℕ) - 1))
      = ((Nat.choose (p - s0) j : ℝ) * ((p : ℝ) - s0 - j)) *
        (wPrior p (s0 + j) * (((s0 + j : ℕ) : ℝ) + 1)) := by
    rw [hA', hB]
  unfold RPrior
  have e : s0 + (j + 1) = s0 + j + 1 := rfl
  rw [e]
  calc (Nat.choose (p - s0) (j + 1) : ℝ) * (wPrior p (s0 + j + 1) / wPrior p s0) * ((j : ℝ) + 1)
          * (2 * (p : ℝ) - (s0 + j : ℕ) - 1)
        = (((Nat.choose (p - s0) (j + 1) : ℝ) * ((j : ℝ) + 1)) *
          (wPrior p (s0 + j + 1) * (2 * (p : ℝ) - (s0 + j : ℕ) - 1))) / wPrior p s0 := by ring
    _ = (((Nat.choose (p - s0) j : ℝ) * ((p : ℝ) - s0 - j)) *
        (wPrior p (s0 + j) * (((s0 + j : ℕ) : ℝ) + 1))) / wPrior p s0 := by rw [key]
    _ = _ := by ring

lemma RPrior_le {p s0 : ℕ} (hs : s0 ≤ 2 * p - 1) :
    ∀ j, 1 ≤ j → s0 + j ≤ p →
      RPrior p s0 j ≤ (Nat.choose (s0 + j) j : ℝ) * (2 * (2 : ℝ)⁻¹ ^ j) := by
  intro j hj
  induction j, hj using Nat.le_induction with
  | base =>
    intro hsj
    have h := RPrior_succ (p := p) (s0 := s0) (j := 0) (by omega)
    rw [RPrior_zero hs] at h
    have hp' : (s0 : ℝ) + 1 ≤ p := by exact_mod_cast hsj
    have hs0 : (0 : ℝ) ≤ s0 := by positivity
    simp only [Nat.add_zero, Nat.cast_zero, zero_add, mul_one, one_mul, Nat.choose_one_right,
      Nat.cast_add, Nat.cast_one, pow_one] at h ⊢
    have hD : (0 : ℝ) < 2 * (p : ℝ) - s0 - 1 := by linarith
    have : RPrior p s0 1 * (2 * (p : ℝ) - s0 - 1) ≤ ((s0 : ℝ) + 1) * (2 * (p : ℝ) - s0 - 1) := by
      rw [h]; nlinarith
    have := le_of_mul_le_mul_right this hD
    calc RPrior p s0 1 ≤ (s0 : ℝ) + 1 := this
      _ = ((s0 : ℝ) + 1) * (2 * 2⁻¹) := by ring
  | succ j hj ih =>
    intro hsj
    have ih' := ih (by omega)
    have hR := RPrior_succ (p := p) (s0 := s0) (j := j) hsj
    have hC := Nat.add_one_mul_choose_eq (s0 + j) j
    have hC' : ((s0 : ℝ) + j + 1) * (Nat.choose (s0 + j) j : ℝ)
        = (Nat.choose (s0 + j + 1) (j + 1) : ℝ) * ((j : ℝ) + 1) := by
      have := congrArg (fun x : ℕ => (x : ℝ)) hC
      simp only [Nat.cast_mul, Nat.cast_add, Nat.cast_one] at this
      exact this
    simp only [Nat.cast_add] at hR
    have hj' : (1 : ℝ) ≤ j := by exact_mod_cast hj
    have hs0 : (0 : ℝ) ≤ s0 := by positivity
    have hp' : (s0 : ℝ) + j + 1 ≤ p := by exact_mod_cast hsj
    have hP : (0 : ℝ) < (p : ℝ) - s0 - j := by linarith
    have hD : (0 : ℝ) < ((j : ℝ) + 1) * (2 * (p : ℝ) - (s0 + j) - 1) := by
      have : (0 : ℝ) < 2 * (p : ℝ) - (s0 + j) - 1 := by linarith
      positivity
    have hcC : (0 : ℝ) ≤ (Nat.choose (s0 + j + 1) (j + 1) : ℝ) := by positivity
    have hh : (0 : ℝ) ≤ (2 : ℝ)⁻¹ ^ j := by positivity
    have e1 : RPrior p s0 (j + 1) * (((j : ℝ) + 1) * (2 * (p : ℝ) - (s0 + j) - 1))
        ≤ (Nat.choose (s0 + j + 1) (j + 1) : ℝ) * (2 * (2 : ℝ)⁻¹ ^ (j + 1))
          * (((j : ℝ) + 1) * (2 * (p : ℝ) - (s0 + j) - 1)) := by
      have step1 : RPrior p s0 (j + 1) * (((j : ℝ) + 1) * (2 * (p : ℝ) - (s0 + j) - 1))
          = RPrior p s0 j * ((p : ℝ) - s0 - j) * ((s0 : ℝ) + j + 1) := by
        rw [← mul_assoc]; rw [hR]
      have step2 : RPrior p s0 j * ((p : ℝ) - s0 - j) * ((s0 : ℝ) + j + 1)
          ≤ (Nat.choose (s0 + j) j : ℝ) * (2 * (2 : ℝ)⁻¹ ^ j) * ((p : ℝ) - s0 - j) * ((s0 : ℝ) + j + 1) := by
        apply mul_le_mul_of_nonneg_right _ (by positivity)
        exact mul_le_mul_of_nonneg_right ih' hP.le
      have step3 : (Nat.choose (s0 + j) j : ℝ) * (2 * (2 : ℝ)⁻¹ ^ j) * ((p : ℝ) - s0 - j) * ((s0 : ℝ) + j + 1)
          = (Nat.choose (s0 + j + 1) (j + 1) : ℝ) * ((j : ℝ) + 1) * (2 * (2 : ℝ)⁻¹ ^ j) * ((p : ℝ) - s0 - j) := by
        rw [← hC']; ring
      have step4 : (Nat.choose (s0 + j + 1) (j + 1) : ℝ) * ((j : ℝ) + 1) * (2 * (2 : ℝ)⁻¹ ^ j) * ((p : ℝ) - s0 - j)
          ≤ (Nat.choose (s0 + j + 1) (j + 1) : ℝ) * (2 * (2 : ℝ)⁻¹ ^ (j + 1))
            * (((j : ℝ) + 1) * (2 * (p : ℝ) - (s0 + j) - 1)) := by
        have hpp : (2 * (2 : ℝ)⁻¹ ^ (j + 1)) = (2 : ℝ)⁻¹ ^ j := by rw [pow_succ]; ring
        rw [hpp]
        have h5 : ((p : ℝ) - s0 - j) * 2 ≤ 2 * (p : ℝ) - (s0 + j) - 1 := by linarith
        have h6 : (Nat.choose (s0 + j + 1) (j + 1) : ℝ) * ((j : ℝ) + 1) * (2 : ℝ)⁻¹ ^ j ≥ 0 := by positivity
        nlinarith
      linarith
    exact le_of_mul_le_mul_right e1 hD

lemma choose_add_le_pow (j : ℕ) : ∀ s0, Nat.choose (s0 + j) s0 ≤ (j + 1) ^ s0 := by
  intro s0
  induction s0 with
  | zero => simp
  | succ s0 ih =>
    have hC := Nat.add_one_mul_choose_eq (s0 + j) s0
    have e : s0 + 1 + j = s0 + j + 1 := by omega
    rw [e]
    have h1 : Nat.choose (s0 + j + 1) (s0 + 1) * (s0 + 1) ≤ (s0 + 1) * (j + 1) ^ (s0 + 1) := by
      rw [← hC, pow_succ]
      calc (s0 + j + 1) * Nat.choose (s0 + j) s0 ≤ (s0 + j + 1) * (j + 1) ^ s0 :=
            Nat.mul_le_mul_left _ ih
        _ ≤ (s0 + 1) * ((j + 1) ^ s0 * (j + 1)) := by
            have : s0 + j + 1 ≤ (s0 + 1) * (j + 1) := by nlinarith
            calc (s0 + j + 1) * (j + 1) ^ s0 ≤ ((s0 + 1) * (j + 1)) * (j + 1) ^ s0 :=
                  Nat.mul_le_mul_right _ this
              _ = (s0 + 1) * ((j + 1) ^ s0 * (j + 1)) := by ring
    rw [mul_comm (s0 + 1)] at h1
    exact Nat.le_of_mul_le_mul_right h1 (by omega)

/-- `lem:prior`(e): for `j ≥ 1` with `s₀ + j ≤ p`,
`C(p-s₀, j) w(s₀+j)/w(s₀) ≤ 2 C(s₀+j, j) 2^{-j} ≤ 2 (j+1)^{s₀} 2^{-j}`. -/
theorem lem_prior_e {p s0 j : ℕ} (hj : 1 ≤ j) (hsj : s0 + j ≤ p) :
    (Nat.choose (p - s0) j : ℝ) * (wPrior p (s0 + j) / wPrior p s0)
        ≤ 2 * (Nat.choose (s0 + j) j : ℝ) * (2 : ℝ)⁻¹ ^ j ∧
      2 * (Nat.choose (s0 + j) j : ℝ) * (2 : ℝ)⁻¹ ^ j ≤ 2 * ((j : ℝ) + 1) ^ s0 * (2 : ℝ)⁻¹ ^ j := by
  constructor
  · have h := RPrior_le (p := p) (s0 := s0) (by omega) j hj hsj
    unfold RPrior at h
    calc _ ≤ _ := h
      _ = _ := by ring
  · have h1 : Nat.choose (s0 + j) j ≤ (j + 1) ^ s0 := by
      have := choose_add_le_pow j s0
      rwa [Nat.choose_symm_add] at this
    have h2 : (Nat.choose (s0 + j) j : ℝ) ≤ ((j : ℝ) + 1) ^ s0 := by exact_mod_cast h1
    have h3 : (0 : ℝ) ≤ (2 : ℝ)⁻¹ ^ j := by positivity
    nlinarith

/-- Used in `X.md` §3 Step 4: `w(k)/w(k+1) = (2p-1-k)/(k+1) ≤ 2p` for `k + 1 ≤ p`. -/
theorem wPrior_ratio_le {p k : ℕ} (hk : k + 1 ≤ p) : wPrior p k ≤ 2 * p * wPrior p (k + 1) := by
  have h := wPrior_succ_mul hk
  have hw := wPrior_pos p (k + 1) (by omega)
  have hk0 : (0 : ℝ) ≤ k := by positivity
  have hp' : (k : ℝ) + 1 ≤ p := by exact_mod_cast hk
  have hw0 := wPrior_nonneg p k
  have h5 : wPrior p k ≤ wPrior p k * ((k : ℝ) + 1) := by nlinarith
  have h6 : wPrior p (k + 1) * (2 * (p : ℝ) - k - 1) ≤ wPrior p (k + 1) * (2 * p) :=
    mul_le_mul_of_nonneg_left (by linarith) hw.le
  nlinarith

end SmcBvs
