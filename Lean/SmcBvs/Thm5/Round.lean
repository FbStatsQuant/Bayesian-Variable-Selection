import SmcBvs.Thm4.Invariance

/-!
# Theorem 5, part T: one round at temperature one (Lemmas `A7:stay`, `A7:dom`, `A7:round`)

Paper: `Manuscript/jrssb_draft/appendix/A7_thm5.tex`, l.144–158 (inputs (In-1)–(In-3)) and l.172–209
(Lemmas `A7:stay`, `A7:dom`, `A7:round`), with the consequences used in T(1) (l.221–226) and T(3)
(l.284–285).

All objects are the concrete kernels of `Thm4/Statement.lean` §9 at fixed valid data `D`, sampler
settings `ss` and temperature one; `π = piPost D`.

* **(In-1), proposal-marginalised.** `stepMarg D ss φ ℓ` is the state kernel of the step with label `ℓ`
  (for the independence label the recorded proposal `ξ` is summed out; the other labels do not read
  `ξ`). It is a Markov kernel on `Ω` (`stepMarg_nonneg`, `stepMarg_sum_eq_one`,
  `stepMarg_eq_zero_of_not_mem`) with detailed balance for `π` at `φ = 1` (`piPost_stepMarg_balance`),
  hence `π`-invariant (`piPost_stepMarg_invariant`).
* **Fixed-order path law (In-3).** `pathLaw D ss φ σ x xs` is the product of the scheduled step kernels
  along the path `xs` (zero unless `xs 0 = x`); `sum_Rker_xi_eq`, `sum_Rker_eq_orders` write the round
  record law `Rker` as the uniform mixture (`ordW`) over the orders of the fixed-order path laws.
* **`A7:stay`.** (a) `stay_fixed`, `stay_fixed_prob` (fixed order), `stay_avg` (order averaged);
  (b) `abs_oProb_sub_indZ_le`.
* **`A7:dom`.** `dom_step`, `dom_list`, `dirac_compU_le`, `dirac_compU_mean_le` (generic, list
  compositions `compU`), `steps_dirac_compU_le`, `steps_dirac_compU_mean_le` (the step kernels);
  `sum_pathL_last` links path sums to `compU`.
* **`A7:round`.** `markMean` (= `G_σ`), `markMean_nonneg`, `markMean_le_one`, `markMean_at_le`;
  order-averaged `round_avg_nonneg`, `round_avg_le_one`, `round_avg_at_le`; consequences
  `round_avg_piPost_le` (`≤ (B+5)δ_z`, T(1)) and `markMean_piPost_div_le` (`≤ (B+5)ρ_z`, T(3)).

The notation `deltaZ`, `rhoZ`, `indZ`, `markRound` is a verbatim local copy of BRIEF.md §A (to be
replaced by the definitions of `Thm5/Statement.lean`; the replacement is `rfl`).
-/

noncomputable section
open scoped BigOperators
open Finset

namespace SmcBvs.T5

/-- `δ_z = 1 - π(z)`. -/
def deltaZ {n p : ℕ} (D : Data n p) (z : Finset (Fin p)) : ℝ := 1 - piPost D z

/-- `ρ_z = δ_z / π(z)`. -/
def rhoZ {n p : ℕ} (D : Data n p) (z : Finset (Fin p)) : ℝ := deltaZ D z / piPost D z

/-- `1{j ∈ z}`. -/
def indZ {p : ℕ} (z : Finset (Fin p)) (j : Fin p) : ℝ := if j ∈ z then 1 else 0

/-- The mark `m = max_j |o_j(y_j, 1) - 1{j ∈ z}|` of a round record (`y_j` the state entering Gibbs `j`). -/
def markRound {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (z : Finset (Fin p))
    (ρ : RoundRecord p (mStar p ss.B)) : ℝ :=
  ⨆ j : Fin p, |oProb D ss 1 j (enterState ρ (gibbsPos j)) - indZ z j|

end SmcBvs.T5

namespace SmcBvs.T5.Round

open SmcBvs.Thm4

/-! ## 1. Generic finite Markov chains: path laws, compositions, domination -/

/-- The law of the path `x_0, …, x_n` of the chain with kernels `Ps 0, …, Ps (n-1)` started at `x`. -/
def pathL {X : Type*} [DecidableEq X] {n : ℕ} (Ps : Fin n → X → X → ℝ) (x : X)
    (xs : Fin (n + 1) → X) : ℝ :=
  if xs 0 = x then ∏ k : Fin n, Ps k (xs k.castSucc) (xs k.succ) else 0

theorem pathL_nonneg {X : Type*} [DecidableEq X] {n : ℕ} (Ps : Fin n → X → X → ℝ)
    (hP : ∀ k a b, 0 ≤ Ps k a b) (x : X) (xs : Fin (n + 1) → X) : 0 ≤ pathL Ps x xs := by
  unfold pathL
  split_ifs
  · exact Finset.prod_nonneg fun k _ => hP k _ _
  · exact le_rfl

theorem sum_pathL_mul {X : Type*} [Fintype X] [DecidableEq X] {n : ℕ} (Ps : Fin n → X → X → ℝ)
    (x : X) (F : (Fin (n + 1) → X) → ℝ) :
    ∑ xs, pathL Ps x xs * F xs =
      ∑ rest : Fin n → X, RevCore.chainProb id n Ps x rest * F (Fin.cons x rest) := by
  rw [RevCore.sum_pi_fin_succ, Finset.sum_eq_single x]
  · refine Finset.sum_congr rfl fun rest _ => ?_
    have h := Invariance.chainProb_id_eq_prod n Ps (Fin.cons x rest)
    simp only [Fin.cons_zero, Fin.tail_cons] at h
    rw [pathL, ite_eq_left (Fin.cons_zero (α := fun _ => X) x rest), h]
  · intro r _ hr
    refine Finset.sum_eq_zero fun rest _ => ?_
    rw [pathL, ite_eq_right (by rw [Fin.cons_zero]; exact hr), zero_mul]
  · intro h
    exact absurd (Finset.mem_univ x) h

theorem pathL_sum_one {X : Type*} [Fintype X] [DecidableEq X] {n : ℕ} (Ps : Fin n → X → X → ℝ)
    (hrow : ∀ k a, ∑ b, Ps k a b = 1) (x : X) : ∑ xs, pathL Ps x xs = 1 := by
  have h := sum_pathL_mul Ps x (fun _ => 1)
  simp only [mul_one] at h
  rw [h]
  exact RevCore.chainProb_sum_one id n Ps hrow x

theorem pathL_const {X : Type*} [DecidableEq X] {n : ℕ} (Ps : Fin n → X → X → ℝ) (x : X) :
    pathL Ps x (fun _ => x) = ∏ k : Fin n, Ps k x x := by
  unfold pathL
  exact ite_eq_left rfl

/-- `∏ a_i ≤ 1` for `a_i ∈ [0, 1]`. -/
theorem prod_le_one_of {ι : Type*} (s : Finset ι) (a : ι → ℝ) (h0 : ∀ i ∈ s, 0 ≤ a i)
    (h1 : ∀ i ∈ s, a i ≤ 1) : ∏ i ∈ s, a i ≤ 1 := by
  classical
  revert h0 h1
  refine Finset.induction_on s ?_ ?_
  · intro _ _
    simp
  · intro i s hi ih h0 h1
    rw [Finset.prod_insert hi]
    have hP1 := ih (fun k hk => h0 k (Finset.mem_insert_of_mem hk))
      (fun k hk => h1 k (Finset.mem_insert_of_mem hk))
    have hP0 : 0 ≤ ∏ k ∈ s, a k := Finset.prod_nonneg fun k hk => h0 k (Finset.mem_insert_of_mem hk)
    calc a i * ∏ k ∈ s, a k ≤ 1 * 1 :=
          mul_le_mul (h1 i (Finset.mem_insert_self i s)) hP1 hP0 zero_le_one
      _ = 1 := one_mul 1

/-- `1 - ∏ a_i ≤ ∑ (1 - a_i)` for `a_i ∈ [0, 1]`. -/
theorem one_sub_prod_le_sum {ι : Type*} (s : Finset ι) (a : ι → ℝ) (h0 : ∀ i ∈ s, 0 ≤ a i)
    (h1 : ∀ i ∈ s, a i ≤ 1) : 1 - ∏ i ∈ s, a i ≤ ∑ i ∈ s, (1 - a i) := by
  classical
  revert h0 h1
  refine Finset.induction_on s ?_ ?_
  · intro _ _
    simp
  · intro i s hi ih h0 h1
    rw [Finset.prod_insert hi, Finset.sum_insert hi]
    have ih' := ih (fun k hk => h0 k (Finset.mem_insert_of_mem hk))
      (fun k hk => h1 k (Finset.mem_insert_of_mem hk))
    have hP1 : ∏ k ∈ s, a k ≤ 1 := prod_le_one_of s a
      (fun k hk => h0 k (Finset.mem_insert_of_mem hk)) (fun k hk => h1 k (Finset.mem_insert_of_mem hk))
    have ha1 := h1 i (Finset.mem_insert_self i s)
    nlinarith [mul_nonneg (sub_nonneg.2 ha1) (sub_nonneg.2 hP1)]

/-- The probability that the path leaves its start: `1 - ∏_k P_k(x, x)`. -/
theorem sum_pathL_leave {X : Type*} [Fintype X] [DecidableEq X] {n : ℕ} (Ps : Fin n → X → X → ℝ)
    (hrow : ∀ k a, ∑ b, Ps k a b = 1) (x : X) :
    ∑ xs, pathL Ps x xs * (if ∃ i, xs i ≠ x then (1 : ℝ) else 0) = 1 - ∏ k : Fin n, Ps k x x := by
  have hind : ∀ xs : Fin (n + 1) → X, (if ∃ i, xs i ≠ x then (1 : ℝ) else 0) =
      1 - (if xs = (fun _ => x) then 1 else 0) := by
    intro xs
    by_cases h : xs = fun _ => x
    · subst h
      simp
    · have h' : ∃ i, xs i ≠ x := by
        by_contra hc
        push_neg at hc
        exact h (funext hc)
      rw [ite_eq_left h', ite_eq_right h]
      ring
  simp only [hind, mul_sub, mul_one, Finset.sum_sub_distrib, mul_ite, mul_zero, Finset.sum_ite_eq',
    Finset.mem_univ, ite_true, pathL_sum_one Ps hrow x, pathL_const]

/-- **Stay bound (generic).** The path leaves its start with probability at most `∑_k P_k(x, X ∖ {x})`. -/
theorem sum_pathL_leave_le {X : Type*} [Fintype X] [DecidableEq X] {n : ℕ} (Ps : Fin n → X → X → ℝ)
    (hP : ∀ k a b, 0 ≤ Ps k a b) (hrow : ∀ k a, ∑ b, Ps k a b = 1) (x : X) :
    ∑ xs, pathL Ps x xs * (if ∃ i, xs i ≠ x then (1 : ℝ) else 0) ≤ ∑ k : Fin n, (1 - Ps k x x) := by
  rw [sum_pathL_leave Ps hrow x]
  refine one_sub_prod_le_sum univ _ (fun k _ => hP k x x) (fun k _ => ?_)
  rw [← hrow k x]
  exact Finset.single_le_sum (fun b _ => hP k x b) (Finset.mem_univ x)

/-- The composition `P_1 ⋯ P_k` of a list of kernels (summing the intermediate states over `X`);
`compU [] = id`. `(Dirac(x) P_1 ⋯ P_k)(y) = compU [P_1, …, P_k] x y`. -/
def compU {X : Type*} [Fintype X] [DecidableEq X] : List (X → X → ℝ) → X → X → ℝ
  | [] => fun x y => if y = x then 1 else 0
  | P :: Ps => fun x y => ∑ w, P x w * compU Ps w y

/-- **`A7:dom` (one kernel).** `μ ≤ c π` and `π P = π` give `μ P ≤ c π`. -/
theorem dom_step {X : Type*} [Fintype X] (π μ : X → ℝ) (P : X → X → ℝ) (c : ℝ)
    (hP : ∀ a b, 0 ≤ P a b) (hinv : ∀ y, ∑ x, π x * P x y = π y) (hμ : ∀ x, μ x ≤ c * π x)
    (y : X) : ∑ x, μ x * P x y ≤ c * π y := by
  calc ∑ x, μ x * P x y ≤ ∑ x, c * π x * P x y :=
        Finset.sum_le_sum fun x _ => mul_le_mul_of_nonneg_right (hμ x) (hP x y)
    _ = c * π y := by
        rw [← hinv y, Finset.mul_sum]
        exact Finset.sum_congr rfl fun x _ => by ring

/-- **`A7:dom` (list of kernels).** If `μ ≤ c π` and every `P_i` is nonnegative and `π`-invariant, then
`μ P_1 ⋯ P_k ≤ c π` (also for the empty list). -/
theorem dom_list {X : Type*} [Fintype X] [DecidableEq X] (π : X → ℝ) :
    ∀ (Ps : List (X → X → ℝ)) (μ : X → ℝ) (c : ℝ),
      (∀ P ∈ Ps, (∀ a b, 0 ≤ P a b) ∧ ∀ y, ∑ x, π x * P x y = π y) →
      (∀ x, μ x ≤ c * π x) → ∀ y, ∑ x, μ x * compU Ps x y ≤ c * π y
  | [], μ, c, _, hμ, y => by
    simp only [compU, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq, Finset.mem_univ, ↓reduceIte]
    exact hμ y
  | P :: Ps, μ, c, h, hμ, y => by
    have e : ∑ x, μ x * compU (P :: Ps) x y = ∑ w, (∑ x, μ x * P x w) * compU Ps w y := by
      simp only [compU]
      simp_rw [Finset.mul_sum, Finset.sum_mul]
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun w _ => Finset.sum_congr rfl fun x _ => by ring
    rw [e]
    have hP := h P (List.mem_cons_self ..)
    exact dom_list π Ps _ c (fun Q hQ => h Q (List.mem_cons_of_mem _ hQ))
      (dom_step π μ P c hP.1 hP.2 hμ) y

/-- **`A7:dom`, Dirac form.** `Dirac(z) P_1 ⋯ P_k ≤ π / π(z)`. -/
theorem dirac_compU_le {X : Type*} [Fintype X] [DecidableEq X] (π : X → ℝ) (hπ : ∀ x, 0 ≤ π x)
    {z : X} (hz : 0 < π z) (Ps : List (X → X → ℝ))
    (h : ∀ P ∈ Ps, (∀ a b, 0 ≤ P a b) ∧ ∀ y, ∑ x, π x * P x y = π y) (y : X) :
    compU Ps z y ≤ π y / π z := by
  have hd := dom_list π Ps (fun x => if x = z then 1 else 0) (1 / π z) h (fun x => by
    by_cases hx : x = z
    · subst hx
      exact le_of_eq (by rw [ite_eq_left rfl, one_div, inv_mul_cancel₀ hz.ne'])
    · rw [ite_eq_right hx]
      exact mul_nonneg (one_div_nonneg.2 hz.le) (hπ x)) y
  simp only [ite_mul, one_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte] at hd
  rw [div_eq_inv_mul, ← one_div]
  exact hd

/-- **`A7:dom`, tested.** For `G ≥ 0`: `(Dirac(z) P_1 ⋯ P_k)(G) ≤ π(G) / π(z)`. -/
theorem dirac_compU_mean_le {X : Type*} [Fintype X] [DecidableEq X] (π : X → ℝ) (hπ : ∀ x, 0 ≤ π x)
    {z : X} (hz : 0 < π z) (Ps : List (X → X → ℝ))
    (h : ∀ P ∈ Ps, (∀ a b, 0 ≤ P a b) ∧ ∀ y, ∑ x, π x * P x y = π y) (G : X → ℝ)
    (hG : ∀ y, 0 ≤ G y) : ∑ y, compU Ps z y * G y ≤ (∑ y, π y * G y) / π z := by
  rw [Finset.sum_div]
  refine Finset.sum_le_sum fun y _ => ?_
  calc compU Ps z y * G y ≤ π y / π z * G y :=
        mul_le_mul_of_nonneg_right (dirac_compU_le π hπ hz Ps h y) (hG y)
    _ = π y * G y / π z := by ring

/-- The end state of a path in terms of the list composition. -/
theorem sum_chain_last {X : Type*} [Fintype X] [DecidableEq X] :
    ∀ (n : ℕ) (Ps : Fin n → X → X → ℝ) (x : X) (f : X → ℝ),
      ∑ rest : Fin n → X, RevCore.chainProb id n Ps x rest *
          f ((Fin.cons x rest : Fin (n + 1) → X) (Fin.last n)) =
        ∑ y, compU (List.ofFn Ps) x y * f y
  | 0, Ps, x, f => by
    simp [RevCore.chainProb, compU]
  | n + 1, Ps, x, f => by
    rw [RevCore.sum_pi_fin_succ]
    calc ∑ r, ∑ rest : Fin n → X, RevCore.chainProb id (n + 1) Ps x (Fin.cons r rest) *
          f ((Fin.cons x (Fin.cons r rest : Fin (n + 1) → X) : Fin (n + 1 + 1) → X) (Fin.last (n + 1)))
        = ∑ r, Ps 0 x r * ∑ rest : Fin n → X, RevCore.chainProb id n (fun s => Ps s.succ) r rest *
            f ((Fin.cons r rest : Fin (n + 1) → X) (Fin.last n)) := by
          refine Finset.sum_congr rfl fun r _ => ?_
          rw [Finset.mul_sum]
          refine Finset.sum_congr rfl fun rest _ => ?_
          simp only [RevCore.chainProb, Fin.cons_zero, Fin.cons_succ, id_eq]
          rw [← Fin.succ_last, Fin.cons_succ]
          ring
      _ = ∑ r, Ps 0 x r * ∑ y, compU (List.ofFn fun s : Fin n => Ps s.succ) r y * f y :=
          Finset.sum_congr rfl fun r _ => by rw [sum_chain_last n (fun s => Ps s.succ) r f]
      _ = ∑ y, compU (List.ofFn Ps) x y * f y := by
          rw [List.ofFn_succ]
          simp only [compU]
          simp_rw [Finset.mul_sum, Finset.sum_mul]
          rw [Finset.sum_comm]
          exact Finset.sum_congr rfl fun y _ => Finset.sum_congr rfl fun w _ => by ring

/-- **Path sums to compositions.** `E_x[f(X_n)] = (Dirac(x) P_0 ⋯ P_{n-1})(f)`. -/
theorem sum_pathL_last {X : Type*} [Fintype X] [DecidableEq X] {n : ℕ} (Ps : Fin n → X → X → ℝ)
    (x : X) (f : X → ℝ) :
    ∑ xs, pathL Ps x xs * f (xs (Fin.last n)) = ∑ y, compU (List.ofFn Ps) x y * f y := by
  rw [sum_pathL_mul Ps x (fun xs => f (xs (Fin.last n)))]
  exact sum_chain_last n Ps x f

/-! ## 2. Facts on `π` -/

theorem piPost_sum_univ {n p : ℕ} (D : Data n p) (hD : ValidData D) :
    ∑ S, piPost D S = 1 := by
  rw [← Finset.sum_subset (subset_univ (Omega D))
    (fun S _ hS => Invariance.piPost_eq_zero_of_not_mem D hD hS)]
  exact Positive.piPost_sum_eq_one D hD

theorem piPost_le_one {n p : ℕ} (D : Data n p) (hD : ValidData D) (S : Finset (Fin p)) :
    piPost D S ≤ 1 := by
  rw [← piPost_sum_univ D hD]
  exact Finset.single_le_sum (fun T _ => Positive.piPost_nonneg D hD T) (mem_univ S)

theorem sum_erase_piPost {n p : ℕ} (D : Data n p) (hD : ValidData D) (z : Finset (Fin p)) :
    ∑ S ∈ univ.erase z, piPost D S = 1 - piPost D z := by
  rw [Finset.sum_erase_eq_sub (mem_univ z), piPost_sum_univ D hD]

theorem piPost_le_one_sub {n p : ℕ} (D : Data n p) (hD : ValidData D) {S z : Finset (Fin p)}
    (h : S ≠ z) : piPost D S ≤ 1 - piPost D z := by
  rw [← sum_erase_piPost D hD z]
  exact Finset.single_le_sum (fun T _ => Positive.piPost_nonneg D hD T)
    (Finset.mem_erase.2 ⟨h, mem_univ S⟩)

theorem deltaZ_nonneg {n p : ℕ} (D : Data n p) (hD : ValidData D) (z : Finset (Fin p)) :
    0 ≤ deltaZ D z := by
  unfold deltaZ
  linarith [piPost_le_one D hD z]

theorem rhoZ_nonneg {n p : ℕ} (D : Data n p) (hD : ValidData D) (z : Finset (Fin p)) :
    0 ≤ rhoZ D z :=
  div_nonneg (deltaZ_nonneg D hD z) (Positive.piPost_nonneg D hD z)

theorem piPost_mul_rhoZ {n p : ℕ} (D : Data n p) (hD : ValidData D) {z : Finset (Fin p)}
    (hz : z ∈ Omega D) : piPost D z * rhoZ D z = deltaZ D z := by
  have h := (Positive.piPost_pos_of_mem_Omega D hD hz).ne'
  unfold rhoZ
  field_simp

theorem deltaZ_le_rhoZ {n p : ℕ} (D : Data n p) (hD : ValidData D) {z : Finset (Fin p)}
    (hz : z ∈ Omega D) : deltaZ D z ≤ rhoZ D z := by
  have hπ := Positive.piPost_pos_of_mem_Omega D hD hz
  unfold rhoZ
  rw [le_div_iff₀ hπ]
  exact mul_le_of_le_one_right (deltaZ_nonneg D hD z) (piPost_le_one D hD z)

/-- `(1 - π(z)) + π(z) {(B+3)ρ_z + δ_z} ≤ (B+5) δ_z` (paper l.223). -/
theorem round_arith {n p : ℕ} (D : Data n p) (hD : ValidData D) {z : Finset (Fin p)}
    (hz : z ∈ Omega D) (B : ℕ) :
    (1 - piPost D z) + piPost D z * (((B : ℝ) + 3) * rhoZ D z + deltaZ D z) ≤
      ((B : ℝ) + 5) * deltaZ D z := by
  have e := piPost_mul_rhoZ D hD hz
  have hδ := deltaZ_nonneg D hD z
  have h1 : piPost D z * deltaZ D z ≤ deltaZ D z :=
    mul_le_of_le_one_left hδ (piPost_le_one D hD z)
  have h2 : piPost D z * (((B : ℝ) + 3) * rhoZ D z + deltaZ D z) =
      ((B : ℝ) + 3) * deltaZ D z + piPost D z * deltaZ D z := by
    rw [mul_add, ← e]
    ring
  have h3 : 1 - piPost D z = deltaZ D z := rfl
  rw [h2, h3]
  linarith

/-- A `π`-mean of a function `A ≤ 1` with `A(z) ≤ c` is at most `(1 - π(z)) + π(z) c`. -/
theorem sum_piPost_mul_le {n p : ℕ} (D : Data n p) (hD : ValidData D) (z : Finset (Fin p))
    (A : Finset (Fin p) → ℝ) (c : ℝ) (hA1 : ∀ x, A x ≤ 1) (hAz : A z ≤ c) :
    ∑ x, piPost D x * A x ≤ (1 - piPost D z) + piPost D z * c := by
  rw [← Finset.add_sum_erase _ _ (mem_univ z), ← sum_erase_piPost D hD z]
  have h1 : piPost D z * A z ≤ piPost D z * c :=
    mul_le_mul_of_nonneg_left hAz (Positive.piPost_nonneg D hD z)
  have h2 : ∑ x ∈ univ.erase z, piPost D x * A x ≤ ∑ x ∈ univ.erase z, piPost D x :=
    Finset.sum_le_sum fun x _ => mul_le_of_le_one_right (Positive.piPost_nonneg D hD x) (hA1 x)
  linarith

/-- `γ_1 = π · ∑_Ω γ_1`. -/
theorem gammaPhi_one_eq_piPost_mul {n p : ℕ} (D : Data n p) (hD : ValidData D)
    (ss : SamplerSettings p) (T : Finset (Fin p)) :
    gammaPhi D ss 1 T = piPost D T * ∑ S ∈ Omega D, gammaPhi D ss 1 S := by
  have h := Positive.qPhi_one_eq_piPost D ss hD T
  have hZ := Positive.sum_gammaPhi_pos D ss hD 1
  rw [← h]
  unfold qPhi
  rw [div_mul_cancel₀ _ hZ.ne']

/-- `o_j(S, 1) = π(S ∪ {j}) / {π(S ∪ {j}) + π(S ∖ {j})}`. -/
theorem oProb_one_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (j : Fin p) (S : Finset (Fin p)) :
    oProb D ss 1 j S = piPost D (insert j S) / (piPost D (insert j S) + piPost D (S.erase j)) := by
  unfold oProb
  rw [gammaPhi_one_eq_piPost_mul D hD ss (insert j S), gammaPhi_one_eq_piPost_mul D hD ss (S.erase j),
    ← add_mul, mul_div_mul_right _ _ (Positive.sum_gammaPhi_pos D ss hD 1).ne']

/-! ## 3. (In-1): the proposal-marginalised step kernels -/

/-- The state kernel `P_ℓ(S, S')` of the step with label `ℓ` at temperature `φ`: for the independence
step the proposal `ξ` recorded by `stepProb` is summed out; the other steps do not read `ξ`. -/
def stepMarg {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (φ : ℝ) :
    StepLabel p ss.B → Finset (Fin p) → Finset (Fin p) → ℝ
  | .gibbs j, S, S' => stepProb D ss φ (.gibbs j) S S' ∅
  | .unifSwap, S, S' => stepProb D ss φ .unifSwap S S' ∅
  | .nbrSwap b, S, S' => stepProb D ss φ (.nbrSwap b) S S' ∅
  | .indep, S, S' => ∑ ξ, stepProb D ss φ .indep S S' ξ

/-- For a non-independence label, `stepProb` does not read the proposal `ξ`. -/
theorem stepProb_eq_stepMarg {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (φ : ℝ)
    (ℓ : StepLabel p ss.B) (hℓ : ℓ ≠ .indep) (S S' ξ : Finset (Fin p)) :
    stepProb D ss φ ℓ S S' ξ = stepMarg D ss φ ℓ S S' := by
  cases ℓ with
  | gibbs j => rfl
  | unifSwap => rfl
  | nbrSwap b => rfl
  | indep => exact absurd rfl hℓ

theorem stepMarg_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (φ : ℝ)
    (ℓ : StepLabel p ss.B) (S S' : Finset (Fin p)) :
    stepMarg D ss φ ℓ S S' =
      (Invariance.toModelSpec D hD ss).stepKer φ (Invariance.toRevLabel ℓ) S S' := by
  cases ℓ with
  | gibbs j =>
    exact Invariance.stepProb_eq_stepKer D hD ss φ (.gibbs j) (by simp [Invariance.toRevLabel]) S S' ∅
  | unifSwap =>
    exact Invariance.stepProb_eq_stepKer D hD ss φ .unifSwap (by simp [Invariance.toRevLabel]) S S' ∅
  | nbrSwap b =>
    exact Invariance.stepProb_eq_stepKer D hD ss φ (.nbrSwap b) (by simp [Invariance.toRevLabel])
      S S' ∅
  | indep => exact Invariance.sum_stepProb_indep D hD ss φ S S'

theorem stepMarg_nonneg {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (φ : ℝ)
    (ℓ : StepLabel p ss.B) (S S' : Finset (Fin p)) : 0 ≤ stepMarg D ss φ ℓ S S' := by
  rw [stepMarg_eq D hD]
  exact ((Invariance.toModelSpec D hD ss).stepKer_rev φ _).nonneg S S'

theorem stepMarg_sum_eq_one {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (φ : ℝ) (ℓ : StepLabel p ss.B) (S : Finset (Fin p)) : ∑ S', stepMarg D ss φ ℓ S S' = 1 := by
  rw [Finset.sum_congr rfl fun S' _ => stepMarg_eq D hD ss φ ℓ S S']
  exact ((Invariance.toModelSpec D hD ss).stepKer_rev φ _).sum_univ S

theorem stepMarg_le_one {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (φ : ℝ)
    (ℓ : StepLabel p ss.B) (S S' : Finset (Fin p)) : stepMarg D ss φ ℓ S S' ≤ 1 := by
  rw [← stepMarg_sum_eq_one D hD ss φ ℓ S]
  exact Finset.single_le_sum (fun T _ => stepMarg_nonneg D hD ss φ ℓ S T) (mem_univ S')

theorem stepMarg_eq_zero_of_not_mem {n p : ℕ} (D : Data n p) (hD : ValidData D)
    (ss : SamplerSettings p) (φ : ℝ) (ℓ : StepLabel p ss.B) {S S' : Finset (Fin p)}
    (hS : S ∈ Omega D) (hS' : S' ∉ Omega D) : stepMarg D ss φ ℓ S S' = 0 := by
  rw [stepMarg_eq D hD]
  exact ((Invariance.toModelSpec D hD ss).stepKer_rev φ _).zero_out S
    (Invariance.mem_Omega_of_mem D hD ss hS) S' (Invariance.notMem_Omega_of_notMem D hD ss hS')

/-- **(In-1) at temperature one: detailed balance for `π`** (for all models; both sides vanish off `Ω`). -/
theorem piPost_stepMarg_balance {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (ℓ : StepLabel p ss.B) (x y : Finset (Fin p)) :
    piPost D x * stepMarg D ss 1 ℓ x y = piPost D y * stepMarg D ss 1 ℓ y x := by
  rw [stepMarg_eq D hD, stepMarg_eq D hD, Invariance.piPost_eq_qPhi D hD ss x,
    Invariance.piPost_eq_qPhi D hD ss y]
  have hr := (Invariance.toModelSpec D hD ss).stepKer_rev 1 (Invariance.toRevLabel ℓ)
  by_cases hx : x ∈ (Invariance.toModelSpec D hD ss).Omega
  · by_cases hy : y ∈ (Invariance.toModelSpec D hD ss).Omega
    · unfold RevCore.ModelSpec.qPhi
      rw [div_mul_eq_mul_div, div_mul_eq_mul_div, hr.balance x hx y hy]
    · rw [hr.zero_out x hx y hy, RevCore.ModelSpec.qPhi_out _ 1 hy]
      ring
  · rw [RevCore.ModelSpec.qPhi_out _ 1 hx]
    by_cases hy : y ∈ (Invariance.toModelSpec D hD ss).Omega
    · rw [hr.zero_out y hy x hx]
      ring
    · rw [RevCore.ModelSpec.qPhi_out _ 1 hy]
      ring

/-- **(In-1) at temperature one: `π P_ℓ = π`.** -/
theorem piPost_stepMarg_invariant {n p : ℕ} (D : Data n p) (hD : ValidData D)
    (ss : SamplerSettings p) (ℓ : StepLabel p ss.B) (y : Finset (Fin p)) :
    ∑ x, piPost D x * stepMarg D ss 1 ℓ x y = piPost D y := by
  rw [Finset.sum_congr rfl fun x _ => piPost_stepMarg_balance D hD ss ℓ x y, ← Finset.mul_sum,
    stepMarg_sum_eq_one D hD ss 1 ℓ y, mul_one]

/-! ## 4. (In-3): fixed-order path laws and the round record law -/

/-- The fixed-order path law of a round at temperature `φ` with order `σ` (position ↦ label number)
started at `x`: the product of the scheduled (proposal-marginalised) step kernels along `xs`. -/
def pathLaw {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (φ : ℝ)
    (σ : Fin (mStar p ss.B) → Fin (mStar p ss.B)) (x : Finset (Fin p))
    (xs : Fin (mStar p ss.B + 1) → Finset (Fin p)) : ℝ :=
  pathL (fun k => stepMarg D ss φ (labelOf (σ k))) x xs

/-- The weight of an order: `1/m_*!` for a bijection, `0` otherwise (the uniform law of the order). -/
def ordW {p : ℕ} (ss : SamplerSettings p) (σ : Fin (mStar p ss.B) → Fin (mStar p ss.B)) : ℝ := by
  classical exact if Function.Bijective σ then 1 / ((mStar p ss.B).factorial : ℝ) else 0

theorem ordW_nonneg {p : ℕ} (ss : SamplerSettings p) (σ : Fin (mStar p ss.B) → Fin (mStar p ss.B)) :
    0 ≤ ordW ss σ := by
  unfold ordW
  split_ifs
  · positivity
  · exact le_rfl

theorem ordW_of_not {p : ℕ} (ss : SamplerSettings p) {σ : Fin (mStar p ss.B) → Fin (mStar p ss.B)}
    (hσ : ¬ Function.Bijective σ) : ordW ss σ = 0 := by
  unfold ordW
  exact ite_eq_right hσ

theorem pathLaw_nonneg {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (φ : ℝ)
    (σ : Fin (mStar p ss.B) → Fin (mStar p ss.B)) (x : Finset (Fin p))
    (xs : Fin (mStar p ss.B + 1) → Finset (Fin p)) : 0 ≤ pathLaw D ss φ σ x xs :=
  pathL_nonneg _ (fun _k a b => stepMarg_nonneg D hD ss φ _ a b) x xs

theorem pathLaw_sum_one {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (φ : ℝ)
    (σ : Fin (mStar p ss.B) → Fin (mStar p ss.B)) (x : Finset (Fin p)) :
    ∑ xs, pathLaw D ss φ σ x xs = 1 :=
  pathL_sum_one _ (fun _k a => stepMarg_sum_eq_one D hD ss φ _ a) x

/-- **`ξ`-marginal of a round record.** `∑_ξ R_φ(x, (σ, xs, ξ)) = ordW(σ) · pathLaw_σ(x, xs)`. -/
theorem sum_Rker_xi_eq {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (φ : ℝ)
    (x : Finset (Fin p)) (σ : Fin (mStar p ss.B) → Fin (mStar p ss.B))
    (xs : Fin (mStar p ss.B + 1) → Finset (Fin p)) :
    ∑ ξ, Rker D ss φ x (σ, xs, ξ) = ordW ss σ * pathLaw D ss φ σ x xs := by
  by_cases hσ : Function.Bijective σ
  · by_cases h0 : xs 0 = x
    · subst h0
      obtain ⟨k₀, hk₀⟩ := hσ.2 (Invariance.posOf p ss.B .indep)
      have hl : labelOf (σ k₀) = .indep :=
        (congrArg labelOf hk₀).trans (Invariance.labelOf_posOf_indep p ss.B)
      have hprod : ∑ ξ : Finset (Fin p), ∏ k : Fin (mStar p ss.B),
            stepProb D ss φ (labelOf (σ k)) (xs k.castSucc) (xs k.succ) ξ =
          ∏ k : Fin (mStar p ss.B), stepMarg D ss φ (labelOf (σ k)) (xs k.castSucc) (xs k.succ) := by
        refine Invariance.sum_prod_single _ _ k₀ ?_ ?_
        · intro k hk ξ
          refine stepProb_eq_stepMarg D ss φ _ ?_ _ _ ξ
          intro h
          apply hk
          apply hσ.1
          rw [hk₀]
          have e := Invariance.posOf_labelOf (σ k)
          rw [h] at e
          exact e.symm
        · show ∑ ξ : Finset (Fin p), stepProb D ss φ (labelOf (σ k₀)) (xs k₀.castSucc) (xs k₀.succ) ξ =
            stepMarg D ss φ (labelOf (σ k₀)) (xs k₀.castSucc) (xs k₀.succ)
          rw [hl]
          rfl
      rw [Finset.sum_congr rfl fun ξ _ => Invariance.Rker_of_bij D ss φ σ xs ξ hσ, ← Finset.mul_sum,
        hprod]
      unfold ordW pathLaw pathL
      rw [ite_eq_left hσ, ite_eq_left rfl]
    · rw [Finset.sum_eq_zero fun ξ _ => Invariance.Rker_of_not D ss φ x (σ, xs, ξ) (fun h => h0 h.2)]
      unfold pathLaw pathL
      rw [ite_eq_right h0, mul_zero]
  · rw [Finset.sum_eq_zero fun ξ _ => Invariance.Rker_of_not D ss φ x (σ, xs, ξ) (fun h => hσ h.1),
      ordW_of_not ss hσ, zero_mul]

/-- **(In-3) for one round.** The record law is the uniform mixture over the orders of the fixed-order
path laws: for every test `G` of the order and the path. -/
theorem sum_Rker_eq_orders {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (φ : ℝ)
    (x : Finset (Fin p))
    (G : (Fin (mStar p ss.B) → Fin (mStar p ss.B)) → (Fin (mStar p ss.B + 1) → Finset (Fin p)) → ℝ) :
    ∑ ρ : RoundRecord p (mStar p ss.B), Rker D ss φ x ρ * G ρ.1 ρ.2.1 =
      ∑ σ, ordW ss σ * ∑ xs, pathLaw D ss φ σ x xs * G σ xs := by
  simp only [Fintype.sum_prod_type]
  refine Finset.sum_congr rfl fun σ _ => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun xs _ => ?_
  rw [← Finset.sum_mul, sum_Rker_xi_eq D ss φ x σ xs]
  ring

theorem ordW_sum {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) :
    ∑ σ, ordW ss σ = 1 := by
  have h := sum_Rker_eq_orders D ss 1 ∅ (fun _ _ => 1)
  simp only [mul_one, pathLaw_sum_one D hD ss 1] at h
  rw [← h]
  exact Invariance.Rker_sum_eq_one D hD ss 1 ∅

/-- **Order averaging.** A bound valid for every fixed (bijective) order holds for the round record law. -/
theorem sum_Rker_le_of_fixed {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (φ : ℝ) (x : Finset (Fin p))
    (G : (Fin (mStar p ss.B) → Fin (mStar p ss.B)) → (Fin (mStar p ss.B + 1) → Finset (Fin p)) → ℝ)
    (c : ℝ) (h : ∀ σ, Function.Bijective σ → ∑ xs, pathLaw D ss φ σ x xs * G σ xs ≤ c) :
    ∑ ρ : RoundRecord p (mStar p ss.B), Rker D ss φ x ρ * G ρ.1 ρ.2.1 ≤ c := by
  rw [sum_Rker_eq_orders D ss φ x G]
  calc ∑ σ, ordW ss σ * ∑ xs, pathLaw D ss φ σ x xs * G σ xs ≤ ∑ σ, ordW ss σ * c :=
        Finset.sum_le_sum fun σ _ => by
          by_cases hσ : Function.Bijective σ
          · exact mul_le_mul_of_nonneg_left (h σ hσ) (ordW_nonneg ss σ)
          · rw [ordW_of_not ss hσ, zero_mul, zero_mul]
    _ = c := by rw [← Finset.sum_mul, ordW_sum D hD ss, one_mul]

/-! ## 5. Lemma `A7:stay` -/

/-- `z △ {j}`. -/
def flipAt {p : ℕ} (z : Finset (Fin p)) (j : Fin p) : Finset (Fin p) :=
  if j ∈ z then z.erase j else insert j z

theorem flipAt_ne {p : ℕ} (z : Finset (Fin p)) (j : Fin p) : flipAt z j ≠ z := by
  unfold flipAt
  split_ifs with hj
  · intro h
    exact Finset.notMem_erase j z (by rw [h]; exact hj)
  · intro h
    exact hj (by rw [← h]; exact Finset.mem_insert_self j z)

theorem flipAt_injective {p : ℕ} (z : Finset (Fin p)) : Function.Injective (flipAt z) := by
  intro j j' h
  by_contra hne
  have h1 : (j ∈ flipAt z j) ↔ (j ∈ flipAt z j') := by rw [h]
  unfold flipAt at h1
  by_cases hj : j ∈ z <;> by_cases hj' : j' ∈ z <;>
    simp [hj, hj', hne, Finset.mem_erase, Finset.mem_insert] at h1

theorem sum_piPost_flipAt_le {n p : ℕ} (D : Data n p) (hD : ValidData D) (z : Finset (Fin p)) :
    ∑ j, piPost D (flipAt z j) ≤ 1 - piPost D z := by
  have e := Finset.sum_image (f := piPost D) (s := (univ : Finset (Fin p))) (g := flipAt z)
    (fun j _ j' _ h => flipAt_injective z h)
  rw [← e, ← sum_erase_piPost D hD z]
  refine Finset.sum_le_sum_of_subset_of_nonneg ?_ (fun y _ _ => Positive.piPost_nonneg D hD y)
  intro y hy
  obtain ⟨j, _, rfl⟩ := Finset.mem_image.1 hy
  exact Finset.mem_erase.2 ⟨flipAt_ne z j, mem_univ _⟩

/-- The Gibbs-`j` step from `z`: its exit probability is `|o_j(z, 1) - 1{j ∈ z}|`. -/
theorem abs_oProb_sub_indZ_eq {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (hD : ValidData D)
    (z : Finset (Fin p)) (j : Fin p) :
    |oProb D ss 1 j z - indZ z j| = 1 - stepMarg D ss 1 (.gibbs j) z z := by
  have ho := Invariance.oProb_mem_Icc D hD ss 1 j z
  show _ = 1 - ((if z = insert j z then oProb D ss 1 j z else 0) +
    (if z = z.erase j then 1 - oProb D ss 1 j z else 0))
  unfold indZ
  by_cases hj : j ∈ z
  · have h1 : z = insert j z := (Finset.insert_eq_of_mem hj).symm
    have h2 : z ≠ z.erase j := fun h => Finset.notMem_erase j z (by rw [← h]; exact hj)
    rw [ite_eq_left hj, ite_eq_left h1, ite_eq_right h2, abs_sub_comm, abs_of_nonneg (sub_nonneg.2 ho.2)]
    ring
  · have h1 : z ≠ insert j z := fun h => hj (by rw [h]; exact Finset.mem_insert_self j z)
    have h2 : z = z.erase j := (Finset.erase_eq_self.2 hj).symm
    rw [ite_eq_right hj, ite_eq_right h1, ite_eq_left h2, sub_zero, abs_of_nonneg ho.1]
    ring

/-- The Gibbs-`j` exit from `z ∈ Ω`: `π(z △ {j}) / {π(z) + π(z △ {j})}`. -/
theorem gibbs_exit_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    {z : Finset (Fin p)} (hz : z ∈ Omega D) (j : Fin p) :
    1 - stepMarg D ss 1 (.gibbs j) z z =
      piPost D (flipAt z j) / (piPost D z + piPost D (flipAt z j)) := by
  have hπ := Positive.piPost_pos_of_mem_Omega D hD hz
  have hf := Positive.piPost_nonneg D hD (flipAt z j)
  have hpos : 0 < piPost D z + piPost D (flipAt z j) := by linarith
  rw [← abs_oProb_sub_indZ_eq D ss hD z j, oProb_one_eq D hD ss j z]
  by_cases hj : j ∈ z
  · have hf' : flipAt z j = z.erase j := ite_eq_left hj
    have hi : insert j z = z := Finset.insert_eq_of_mem hj
    have hind : indZ z j = 1 := ite_eq_left hj
    rw [hf'] at hpos ⊢
    rw [hi, hind, abs_sub_comm, abs_of_nonneg]
    · rw [eq_div_iff hpos.ne', sub_mul, div_mul_cancel₀ _ hpos.ne']
      ring
    · rw [sub_nonneg, div_le_one hpos]
      linarith [Positive.piPost_nonneg D hD (z.erase j)]
  · have hf' : flipAt z j = insert j z := ite_eq_right hj
    have he : z.erase j = z := Finset.erase_eq_self.2 hj
    have hind : indZ z j = 0 := ite_eq_right hj
    rw [hf'] at hpos ⊢
    rw [he, hind, sub_zero, add_comm (piPost D z)]
    exact abs_of_nonneg (div_nonneg (Positive.piPost_nonneg D hD _) (by rw [add_comm]; exact hpos.le))

/-- Every step exits `z ∈ Ω` with probability at most `ρ_z` (detailed balance, (In-1)). -/
theorem exit_le_rhoZ {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (ℓ : StepLabel p ss.B) {z : Finset (Fin p)} (hz : z ∈ Omega D) :
    1 - stepMarg D ss 1 ℓ z z ≤ rhoZ D z := by
  have hπz := Positive.piPost_pos_of_mem_Omega D hD hz
  have e : 1 - stepMarg D ss 1 ℓ z z = ∑ y ∈ univ.erase z, stepMarg D ss 1 ℓ z y := by
    rw [Finset.sum_erase_eq_sub (mem_univ z), stepMarg_sum_eq_one D hD ss 1 ℓ z]
  have key : piPost D z * (1 - stepMarg D ss 1 ℓ z z) ≤ 1 - piPost D z := by
    rw [e, Finset.mul_sum, ← sum_erase_piPost D hD z]
    refine Finset.sum_le_sum fun y _ => ?_
    rw [piPost_stepMarg_balance D hD ss ℓ z y]
    exact mul_le_of_le_one_right (Positive.piPost_nonneg D hD y) (stepMarg_le_one D hD ss 1 ℓ y z)
  unfold rhoZ deltaZ
  rw [le_div_iff₀ hπz, mul_comm]
  exact key

/-- The Gibbs exits from `z ∈ Ω` sum to at most `ρ_z` (the models `z △ {j}` are distinct). -/
theorem sum_gibbs_exit_le {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    {z : Finset (Fin p)} (hz : z ∈ Omega D) :
    ∑ j, (1 - stepMarg D ss 1 (.gibbs j) z z) ≤ rhoZ D z := by
  have hπz := Positive.piPost_pos_of_mem_Omega D hD hz
  calc ∑ j, (1 - stepMarg D ss 1 (.gibbs j) z z) ≤ ∑ j, piPost D (flipAt z j) / piPost D z := by
        refine Finset.sum_le_sum fun j _ => ?_
        rw [gibbs_exit_eq D hD ss hz j]
        have hf := Positive.piPost_nonneg D hD (flipAt z j)
        rw [div_le_div_iff₀ (by linarith) hπz]
        nlinarith [mul_nonneg hf hf]
    _ = (∑ j, piPost D (flipAt z j)) / piPost D z := (Finset.sum_div _ _ _).symm
    _ ≤ (1 - piPost D z) / piPost D z :=
        div_le_div_of_nonneg_right (sum_piPost_flipAt_le D hD z) hπz.le
    _ = rhoZ D z := rfl

/-- Splitting a sum over the `RevCore` labels. -/
theorem sum_stepLabel {p B : ℕ} (f : RevCore.StepLabel p B → ℝ) :
    ∑ ℓ, f ℓ = ∑ j, f (.gibbs j) + (f .uswap + (∑ b, f (.nswap b) + f .indep)) := by
  rw [← Equiv.sum_comp (RevCore.StepLabel.equivSum p B).symm f]
  simp only [Fintype.sum_sum_type, Fintype.univ_unit, Finset.sum_singleton]
  rfl

/-- **The exits of a round with a fixed order sum to at most `(B+3) ρ_z`.** -/
theorem exit_sum_le {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    {z : Finset (Fin p)} (hz : z ∈ Omega D) (σ : Fin (mStar p ss.B) → Fin (mStar p ss.B))
    (hσ : Function.Bijective σ) :
    ∑ k, (1 - stepMarg D ss 1 (labelOf (σ k)) z z) ≤ ((ss.B : ℝ) + 3) * rhoZ D z := by
  have e1 : ∑ k, (1 - stepMarg D ss 1 (labelOf (σ k)) z z) =
      ∑ k : Fin (mStar p ss.B), (1 - stepMarg D ss 1 (labelOf k) z z) :=
    Equiv.sum_comp (Equiv.ofBijective σ hσ) (fun k => 1 - stepMarg D ss 1 (labelOf k) z z)
  have e2 : ∑ k : Fin (mStar p ss.B), (1 - stepMarg D ss 1 (labelOf k) z z) =
      ∑ ℓ : RevCore.StepLabel p ss.B, (1 - (Invariance.toModelSpec D hD ss).stepKer 1 ℓ z z) :=
    (Finset.sum_congr rfl fun k _ => by rw [stepMarg_eq D hD]; rfl).trans
      (Equiv.sum_comp (Invariance.labelEquiv p ss.B)
        (fun ℓ => 1 - (Invariance.toModelSpec D hD ss).stepKer 1 ℓ z z))
  have hex : ∀ ℓ : StepLabel p ss.B,
      1 - (Invariance.toModelSpec D hD ss).stepKer 1 (Invariance.toRevLabel ℓ) z z ≤ rhoZ D z := by
    intro ℓ
    have h := exit_le_rhoZ D hD ss ℓ hz
    rw [stepMarg_eq D hD] at h
    exact h
  have hg : ∑ j, (1 - (Invariance.toModelSpec D hD ss).stepKer 1 (.gibbs j) z z) ≤ rhoZ D z := by
    have h := sum_gibbs_exit_le D hD ss hz
    simp only [stepMarg_eq D hD] at h
    exact h
  have hb : ∑ b, (1 - (Invariance.toModelSpec D hD ss).stepKer 1 (.nswap b) z z) ≤
      (ss.B : ℝ) * rhoZ D z := by
    calc ∑ b, (1 - (Invariance.toModelSpec D hD ss).stepKer 1 (.nswap b) z z)
        ≤ ∑ _b : Fin ss.B, rhoZ D z := Finset.sum_le_sum fun b _ => hex (.nbrSwap b)
      _ = (ss.B : ℝ) * rhoZ D z := by
          rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  rw [e1, e2, sum_stepLabel]
  have hu := hex .unifSwap
  have hi := hex .indep
  have hu' : 1 - (Invariance.toModelSpec D hD ss).stepKer 1 .uswap z z ≤ rhoZ D z := hu
  have hi' : 1 - (Invariance.toModelSpec D hD ss).stepKer 1 .indep z z ≤ rhoZ D z := hi
  linarith

/-- **`A7:stay`(a), fixed order.** A round at temperature one with a fixed order started at `z ∈ Ω`
leaves `z` with probability at most `(B+3) ρ_z`. -/
theorem stay_fixed {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    {z : Finset (Fin p)} (hz : z ∈ Omega D) (σ : Fin (mStar p ss.B) → Fin (mStar p ss.B))
    (hσ : Function.Bijective σ) :
    ∑ xs, pathLaw D ss 1 σ z xs * (if ∃ i, xs i ≠ z then (1 : ℝ) else 0) ≤
      ((ss.B : ℝ) + 3) * rhoZ D z :=
  (sum_pathL_leave_le (fun k => stepMarg D ss 1 (labelOf (σ k)))
    (fun _k a b => stepMarg_nonneg D hD ss 1 _ a b)
    (fun _k a => stepMarg_sum_eq_one D hD ss 1 _ a) z).trans (exit_sum_le D hD ss hz σ hσ)

/-- **`A7:stay`(a), fixed order, as stated.** All states of the round equal `z` with probability at
least `1 - (B+3) ρ_z`. -/
theorem stay_fixed_prob {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    {z : Finset (Fin p)} (hz : z ∈ Omega D) (σ : Fin (mStar p ss.B) → Fin (mStar p ss.B))
    (hσ : Function.Bijective σ) :
    1 - ((ss.B : ℝ) + 3) * rhoZ D z ≤ pathLaw D ss 1 σ z (fun _ => z) := by
  have h1 := sum_pathL_leave (fun k => stepMarg D ss 1 (labelOf (σ k)))
    (fun _k a => stepMarg_sum_eq_one D hD ss 1 _ a) z
  have h2 := stay_fixed D hD ss hz σ hσ
  unfold pathLaw at h2 ⊢
  rw [pathL_const]
  linarith

/-- **`A7:stay`(a), order averaged.** `∑_ρ R_1(z, ρ) 1{some state of ρ ≠ z} ≤ (B+3) ρ_z`. -/
theorem stay_avg {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    {z : Finset (Fin p)} (hz : z ∈ Omega D) :
    ∑ ρ : RoundRecord p (mStar p ss.B),
        Rker D ss 1 z ρ * (if ∃ i, ρ.2.1 i ≠ z then (1 : ℝ) else 0) ≤ ((ss.B : ℝ) + 3) * rhoZ D z :=
  sum_Rker_le_of_fixed D hD ss 1 z (fun _ xs => if ∃ i, xs i ≠ z then (1 : ℝ) else 0) _
    (fun σ hσ => stay_fixed D hD ss hz σ hσ)

/-- **`A7:stay`(b).** `|o_j(z, 1) - 1{j ∈ z}| ≤ δ_z` for `z ∈ Ω`. -/
theorem abs_oProb_sub_indZ_le {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    {z : Finset (Fin p)} (hz : z ∈ Omega D) (j : Fin p) :
    |oProb D ss 1 j z - indZ z j| ≤ deltaZ D z := by
  have hπ := Positive.piPost_pos_of_mem_Omega D hD hz
  have hf := Positive.piPost_nonneg D hD (flipAt z j)
  have hle := piPost_le_one_sub D hD (flipAt_ne z j)
  rw [abs_oProb_sub_indZ_eq D ss hD z j, gibbs_exit_eq D hD ss hz j, div_le_iff₀ (by linarith)]
  unfold deltaZ
  nlinarith [mul_nonneg hπ.le (sub_nonneg.2 hle)]

/-! ## 6. Lemma `A7:round` -/

theorem abs_oProb_sub_indZ_le_one {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (z S : Finset (Fin p)) (j : Fin p) : |oProb D ss 1 j S - indZ z j| ≤ 1 := by
  have ho := Invariance.oProb_mem_Icc D hD ss 1 j S
  unfold indZ
  rw [abs_le]
  split_ifs <;> constructor <;> linarith [ho.1, ho.2]

theorem markRound_nonneg {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (z : Finset (Fin p))
    (ρ : RoundRecord p (mStar p ss.B)) : 0 ≤ markRound D ss z ρ :=
  Real.iSup_nonneg fun _ => abs_nonneg _

theorem markRound_le_one {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (z : Finset (Fin p)) (ρ : RoundRecord p (mStar p ss.B)) : markRound D ss z ρ ≤ 1 :=
  Real.iSup_le (fun j => abs_oProb_sub_indZ_le_one D hD ss z _ j) zero_le_one

/-- The mark of a round record does not read the proposal `ξ`. -/
theorem markRound_xi {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (z : Finset (Fin p))
    (ρ : RoundRecord p (mStar p ss.B)) : markRound D ss z ρ = markRound D ss z (ρ.1, ρ.2.1, ∅) := rfl

/-- A round that stays at `z ∈ Ω` (with a bijective order) has mark at most `δ_z` (`A7:stay`(b)). -/
theorem markRound_const_le {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    {z : Finset (Fin p)} (hz : z ∈ Omega D) {σ : Fin (mStar p ss.B) → Fin (mStar p ss.B)}
    (hσ : Function.Bijective σ) (ξ : Finset (Fin p)) :
    markRound D ss z (σ, fun _ => z, ξ) ≤ deltaZ D z := by
  refine Real.iSup_le (fun j => ?_) (deltaZ_nonneg D hD z)
  obtain ⟨k, hk⟩ := hσ.2 (gibbsPos j)
  have he : enterState ((σ, fun _ => z, ξ) : RoundRecord p (mStar p ss.B)) (gibbsPos j) = z :=
    Invariance.enterState_eq (ρ := ((σ, fun _ => z, ξ) : RoundRecord p (mStar p ss.B))) hk hσ.1
  rw [he]
  exact abs_oProb_sub_indZ_le D hD ss hz j

/-- `G_σ(x)`: the mean of the mark for the round started at `x` with the fixed order `σ`. -/
def markMean {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (z : Finset (Fin p))
    (σ : Fin (mStar p ss.B) → Fin (mStar p ss.B)) (x : Finset (Fin p)) : ℝ :=
  ∑ xs, pathLaw D ss 1 σ x xs * markRound D ss z (σ, xs, ∅)

theorem markMean_nonneg {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (z : Finset (Fin p)) (σ : Fin (mStar p ss.B) → Fin (mStar p ss.B)) (x : Finset (Fin p)) :
    0 ≤ markMean D ss z σ x :=
  Finset.sum_nonneg fun xs _ =>
    mul_nonneg (pathLaw_nonneg D hD ss 1 σ x xs) (markRound_nonneg D ss z _)

/-- **`A7:round`: `G_σ ≤ 1`.** -/
theorem markMean_le_one {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (z : Finset (Fin p)) (σ : Fin (mStar p ss.B) → Fin (mStar p ss.B)) (x : Finset (Fin p)) :
    markMean D ss z σ x ≤ 1 := by
  calc markMean D ss z σ x ≤ ∑ xs, pathLaw D ss 1 σ x xs * 1 :=
        Finset.sum_le_sum fun xs _ =>
          mul_le_mul_of_nonneg_left (markRound_le_one D hD ss z _) (pathLaw_nonneg D hD ss 1 σ x xs)
    _ = 1 := by simp only [mul_one, pathLaw_sum_one D hD ss 1 σ x]

/-- **`A7:round`: `G_σ(z) ≤ (B+3) ρ_z + δ_z`.** -/
theorem markMean_at_le {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    {z : Finset (Fin p)} (hz : z ∈ Omega D) (σ : Fin (mStar p ss.B) → Fin (mStar p ss.B))
    (hσ : Function.Bijective σ) :
    markMean D ss z σ z ≤ ((ss.B : ℝ) + 3) * rhoZ D z + deltaZ D z := by
  have hm : ∀ xs : Fin (mStar p ss.B + 1) → Finset (Fin p),
      markRound D ss z (σ, xs, ∅) ≤ deltaZ D z + (if ∃ i, xs i ≠ z then (1 : ℝ) else 0) := by
    intro xs
    by_cases h : ∃ i, xs i ≠ z
    · rw [ite_eq_left h]
      linarith [markRound_le_one D hD ss z (σ, xs, ∅), deltaZ_nonneg D hD z]
    · rw [ite_eq_right h, add_zero]
      push_neg at h
      have hx : xs = fun _ => z := funext h
      subst hx
      exact markRound_const_le D hD ss hz hσ ∅
  have hs := stay_fixed D hD ss hz σ hσ
  calc markMean D ss z σ z
      ≤ ∑ xs, pathLaw D ss 1 σ z xs * (deltaZ D z + (if ∃ i, xs i ≠ z then (1 : ℝ) else 0)) :=
        Finset.sum_le_sum fun xs _ =>
          mul_le_mul_of_nonneg_left (hm xs) (pathLaw_nonneg D hD ss 1 σ z xs)
    _ = deltaZ D z + ∑ xs, pathLaw D ss 1 σ z xs * (if ∃ i, xs i ≠ z then (1 : ℝ) else 0) := by
        rw [Finset.sum_congr rfl fun xs _ => mul_add _ _ _, Finset.sum_add_distrib, ← Finset.sum_mul,
          pathLaw_sum_one D hD ss 1 σ z, one_mul]
    _ ≤ ((ss.B : ℝ) + 3) * rhoZ D z + deltaZ D z := by linarith

/-- **`A7:round` consequence (T(3), paper l.284–285).** `π(G_σ) / π(z) ≤ (B+5) ρ_z`. -/
theorem markMean_piPost_div_le {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    {z : Finset (Fin p)} (hz : z ∈ Omega D) (σ : Fin (mStar p ss.B) → Fin (mStar p ss.B))
    (hσ : Function.Bijective σ) :
    (∑ x, piPost D x * markMean D ss z σ x) / piPost D z ≤ ((ss.B : ℝ) + 5) * rhoZ D z := by
  have hπ := Positive.piPost_pos_of_mem_Omega D hD hz
  have h := (sum_piPost_mul_le D hD z (markMean D ss z σ) _ (markMean_le_one D hD ss z σ)
    (markMean_at_le D hD ss hz σ hσ)).trans (round_arith D hD hz ss.B)
  rw [div_le_iff₀ hπ, mul_assoc, mul_comm (rhoZ D z), piPost_mul_rhoZ D hD hz]
  exact h

/-- The order-averaged mark of a round from `x` is nonnegative. -/
theorem round_avg_nonneg {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (z x : Finset (Fin p)) : 0 ≤ ∑ ρ, Rker D ss 1 x ρ * markRound D ss z ρ :=
  Finset.sum_nonneg fun ρ _ =>
    mul_nonneg (Invariance.Rker_nonneg D hD ss 1 x ρ) (markRound_nonneg D ss z ρ)

/-- **`A7:round`, order averaged: `≤ 1`.** -/
theorem round_avg_le_one {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (z x : Finset (Fin p)) : ∑ ρ, Rker D ss 1 x ρ * markRound D ss z ρ ≤ 1 :=
  sum_Rker_le_of_fixed D hD ss 1 x (fun σ xs => markRound D ss z (σ, xs, ∅)) 1
    (fun σ _ => markMean_le_one D hD ss z σ x)

/-- **`A7:round`, order averaged: `≤ (B+3) ρ_z + δ_z` at `x = z`.** -/
theorem round_avg_at_le {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    {z : Finset (Fin p)} (hz : z ∈ Omega D) :
    ∑ ρ, Rker D ss 1 z ρ * markRound D ss z ρ ≤ ((ss.B : ℝ) + 3) * rhoZ D z + deltaZ D z :=
  sum_Rker_le_of_fixed D hD ss 1 z (fun σ xs => markRound D ss z (σ, xs, ∅)) _
    (fun σ hσ => markMean_at_le D hD ss hz σ hσ)

/-- **`A7:round` consequence (T(1), paper l.221–226).** A round started from `π` has mean mark at most
`(B+5) δ_z`. -/
theorem round_avg_piPost_le {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    {z : Finset (Fin p)} (hz : z ∈ Omega D) :
    ∑ x, piPost D x * (∑ ρ, Rker D ss 1 x ρ * markRound D ss z ρ) ≤ ((ss.B : ℝ) + 5) * deltaZ D z :=
  (sum_piPost_mul_le D hD z _ _ (round_avg_le_one D hD ss z) (round_avg_at_le D hD ss hz)).trans
    (round_arith D hD hz ss.B)

/-! ## 7. `A7:dom` for the step kernels (the form used by the first-visit argument of T(3)) -/

/-- Every step kernel at temperature one is nonnegative and `π`-invariant. -/
theorem stepMarg_dom_hyp {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (Ps : List (Finset (Fin p) → Finset (Fin p) → ℝ))
    (hPs : ∀ P ∈ Ps, ∃ ℓ : StepLabel p ss.B, P = stepMarg D ss 1 ℓ) :
    ∀ P ∈ Ps, (∀ a b, 0 ≤ P a b) ∧ ∀ y, ∑ x, piPost D x * P x y = piPost D y := by
  intro P hP
  obtain ⟨ℓ, rfl⟩ := hPs P hP
  exact ⟨stepMarg_nonneg D hD ss 1 ℓ, piPost_stepMarg_invariant D hD ss ℓ⟩

/-- **`A7:dom` for scheduled steps.** `(Dirac(z) P_{ℓ_1} ⋯ P_{ℓ_k})(y) ≤ π(y)/π(z)` (any `k ≥ 0`). -/
theorem steps_dirac_compU_le {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    {z : Finset (Fin p)} (hz : z ∈ Omega D) (Ps : List (Finset (Fin p) → Finset (Fin p) → ℝ))
    (hPs : ∀ P ∈ Ps, ∃ ℓ : StepLabel p ss.B, P = stepMarg D ss 1 ℓ) (y : Finset (Fin p)) :
    compU Ps z y ≤ piPost D y / piPost D z :=
  dirac_compU_le (piPost D) (Positive.piPost_nonneg D hD) (Positive.piPost_pos_of_mem_Omega D hD hz)
    Ps (stepMarg_dom_hyp D hD ss Ps hPs) y

/-- **`A7:dom` for scheduled steps, tested.** `(Dirac(z) P_{ℓ_1} ⋯ P_{ℓ_k})(G) ≤ π(G)/π(z)`, `G ≥ 0`. -/
theorem steps_dirac_compU_mean_le {n p : ℕ} (D : Data n p) (hD : ValidData D)
    (ss : SamplerSettings p) {z : Finset (Fin p)} (hz : z ∈ Omega D)
    (Ps : List (Finset (Fin p) → Finset (Fin p) → ℝ))
    (hPs : ∀ P ∈ Ps, ∃ ℓ : StepLabel p ss.B, P = stepMarg D ss 1 ℓ) (G : Finset (Fin p) → ℝ)
    (hG : ∀ y, 0 ≤ G y) :
    ∑ y, compU Ps z y * G y ≤ (∑ y, piPost D y * G y) / piPost D z :=
  dirac_compU_mean_le (piPost D) (Positive.piPost_nonneg D hD)
    (Positive.piPost_pos_of_mem_Omega D hD hz) Ps (stepMarg_dom_hyp D hD ss Ps hPs) G hG

/-- **The step that T(3) uses** (paper l.281–285): from `z` at time `s`, run any scheduled steps, then a
measured round with order `σ`; the mean mark is at most `(B+5) ρ_z`. -/
theorem steps_then_round_le {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    {z : Finset (Fin p)} (hz : z ∈ Omega D) (Ps : List (Finset (Fin p) → Finset (Fin p) → ℝ))
    (hPs : ∀ P ∈ Ps, ∃ ℓ : StepLabel p ss.B, P = stepMarg D ss 1 ℓ)
    (σ : Fin (mStar p ss.B) → Fin (mStar p ss.B)) (hσ : Function.Bijective σ) :
    ∑ y, compU Ps z y * markMean D ss z σ y ≤ ((ss.B : ℝ) + 5) * rhoZ D z :=
  (steps_dirac_compU_mean_le D hD ss hz Ps hPs _ (markMean_nonneg D hD ss z σ)).trans
    (markMean_piPost_div_le D hD ss hz σ hσ)

end SmcBvs.T5.Round
