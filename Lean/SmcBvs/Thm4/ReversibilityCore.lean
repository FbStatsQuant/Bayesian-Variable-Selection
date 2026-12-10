import Mathlib

/-!
# Theorem 4 (`thm:smc`), Wave 2A standalone core: Lemma 0, Lemma 3, Lemma 4

Source: `Manuscript/jrssb_draft/appendix/A6_thm4.tex`
* l.40–61  `Lemma A6:lem0` (backward sampler) and the rounds/records paragraph,
* l.174–193 proof of `Lemma A6:lem0`,
* l.296–350 Section `A6:inv`: `Lemma A6:lem3` (the moves are reversible) and `Lemma A6:lem4`
  (stationary rounds and the recording);
the moves (i)–(iv) are those of `sections/02_model_method.tex` (paragraph "One round") = (S3).

Everything is parameterised by an explicit `ModelSpec` (no `variable` blocks): `p K J B`, positive
marginal likelihoods `m`, positive size weights `w` (on `k ≤ K`), a block partition `blockOf` and a
symmetric irreflexive neighbour graph `nbr`.  The state space is `Finset (Fin p)`; the model space is
`Omega = {S : |S| ≤ K}`.  Kernels are functions `Finset (Fin p) → Finset (Fin p) → ℝ`.

Conventions (Lean ↔ paper):
* blocks are indexed by `Fin J` (`block b`) or by `ℕ` (`blockN i`, empty for `i ≥ J`); the paper's
  block `C_{i+1}` is the Lean block `i`, so the paper's `F_{i+1}` uses `eBlock i`;
* `S ∪ {j}` is `insert j S`, `S \ {j}` is `S.erase j`;
* the statements hold for every real temperature `φ` (in particular for `φ ∈ [0,1]`).

Main results:
* Lemma 0: `FTable_eq`, `FTable_J_eq`, `D0_div_WK`, `D0_pos`, `eBlock_pos`, `FTable_pos_iff`,
  `sizeStep_sum`, `jDraw_sum`, `uDraw_sum`, `reach_size`, `reach_j`, `outcomeProb_eq_of_valid`,
  `valid_of_outcomeProb_ne_zero`, `lem0_samplerLaw` (`P(S = s) = pi0 s` for `s ∈ Omega`).
* Lemma 3: `gibbsKer_rev`, `uswapKer_rev`, `nswapKer_rev`, `indepKer_rev`, `stepKer_rev`
  (nonnegativity, staying in `Omega`, rows summing to one, detailed balance), `stepKer_invariant`,
  `roundKer_invariant`, `compList_invariant`, `Kphi_invariant` (`q_φ K_φ = q_φ`).
* Lemma 4: `lem4a` (each entering state has law `π = qPhi 1`), `lem4a_law`, `lem4b`, `lem4c`.
-/

noncomputable section
open scoped BigOperators
open Finset Equiv

namespace SmcBvs.Thm4.RevCore

/-! ## The finite-state model -/

/-- The finite-state model and the move specification (all assumptions explicit). -/
structure ModelSpec where
  p : ℕ
  K : ℕ
  J : ℕ
  B : ℕ
  one_le_p : 1 ≤ p
  K_le_p : K ≤ p
  one_le_J : 1 ≤ J
  /-- marginal likelihoods `m(S) > 0` -/
  m : Finset (Fin p) → ℝ
  m_pos : ∀ S, 0 < m S
  /-- size weights `w(k) > 0` for `k ≤ K` -/
  w : ℕ → ℝ
  w_pos : ∀ k ≤ K, 0 < w k
  /-- the block partition `C_b = {j : blockOf j = b}` -/
  blockOf : Fin p → Fin J
  /-- the neighbourhoods `N(j)` of a symmetric irreflexive graph -/
  nbr : Fin p → Finset (Fin p)
  nbr_symm : ∀ j l, l ∈ nbr j ↔ j ∈ nbr l
  nbr_irrefl : ∀ j, j ∉ nbr j

namespace ModelSpec

/-- The model space `Ω = {S ⊆ [p] : |S| ≤ K}`. -/
def Omega (M : ModelSpec) : Finset (Finset (Fin M.p)) :=
  (Finset.univ : Finset (Fin M.p)).powerset.filter (fun S => S.card ≤ M.K)

theorem mem_Omega (M : ModelSpec) (S : Finset (Fin M.p)) : S ∈ M.Omega ↔ S.card ≤ M.K := by
  simp [Omega]

theorem empty_mem_Omega (M : ModelSpec) : (∅ : Finset (Fin M.p)) ∈ M.Omega := by
  simp [mem_Omega]

theorem erase_mem_Omega (M : ModelSpec) {S : Finset (Fin M.p)} (hS : S ∈ M.Omega) (j : Fin M.p) :
    S.erase j ∈ M.Omega := by
  rw [mem_Omega] at *
  exact (card_erase_le).trans hS

theorem Omega_nonempty (M : ModelSpec) : M.Omega.Nonempty := ⟨∅, M.empty_mem_Omega⟩

/-- `r(U) = m(U)/m(∅)`. -/
def r (M : ModelSpec) (U : Finset (Fin M.p)) : ℝ := M.m U / M.m ∅

theorem r_pos (M : ModelSpec) (U : Finset (Fin M.p)) : 0 < M.r U :=
  div_pos (M.m_pos U) (M.m_pos ∅)

/-- The block `C_b`, indexed by `Fin J`. -/
def block (M : ModelSpec) (b : Fin M.J) : Finset (Fin M.p) :=
  Finset.univ.filter (fun i => M.blockOf i = b)

/-- The block with a natural-number index (empty for indices `≥ J`). -/
def blockN (M : ModelSpec) (b : ℕ) : Finset (Fin M.p) :=
  Finset.univ.filter (fun i => (M.blockOf i : ℕ) = b)

theorem block_eq_blockN (M : ModelSpec) (b : Fin M.J) : M.block b = M.blockN b := by
  ext i; simp [block, blockN, Fin.ext_iff]

/-- The union of the blocks with index `< b`. -/
def prefixN (M : ModelSpec) (b : ℕ) : Finset (Fin M.p) :=
  Finset.univ.filter (fun i => (M.blockOf i : ℕ) < b)

theorem prefixN_zero (M : ModelSpec) : M.prefixN 0 = ∅ := by
  ext i; simp [prefixN]

theorem prefixN_succ (M : ModelSpec) (b : ℕ) : M.prefixN (b + 1) = M.prefixN b ∪ M.blockN b := by
  ext i; simp only [prefixN, blockN, mem_filter, mem_univ, true_and, mem_union]; omega

theorem disjoint_prefixN_blockN (M : ModelSpec) (b : ℕ) : Disjoint (M.prefixN b) (M.blockN b) := by
  rw [Finset.disjoint_left]
  intro i h1 h2
  simp only [prefixN, blockN, mem_filter, mem_univ, true_and] at h1 h2
  omega

theorem disjoint_blockN (M : ModelSpec) {a b : ℕ} (h : a ≠ b) : Disjoint (M.blockN a) (M.blockN b) := by
  rw [Finset.disjoint_left]
  intro i h1 h2
  simp only [blockN, mem_filter, mem_univ, true_and] at h1 h2
  exact h (h1.symm.trans h2)

theorem prefixN_J (M : ModelSpec) : M.prefixN M.J = Finset.univ := by
  ext i; simp [prefixN]

/-! ## Lemma 0: the backward sampler -/

/-- `e_b(j) = ∑_{U ⊆ C_b, |U| = j} r(U)` for `j ≤ min(|C_b|, K)`, else `0`. -/
def eBlock (M : ModelSpec) (b j : ℕ) : ℝ :=
  if j ≤ min (M.blockN b).card M.K then
    ∑ U ∈ (M.blockN b).powerset.filter (fun U => U.card = j), M.r U
  else 0

/-- `F_0(k) = 1{k = 0}`, `F_{b+1}(k) = ∑_{j ≤ k} e_b(j) F_b(k - j)`. -/
def FTable (M : ModelSpec) : ℕ → ℕ → ℝ
  | 0, k => if k = 0 then 1 else 0
  | b + 1, k => ∑ j ∈ range (k + 1), M.eBlock b j * M.FTable b (k - j)

/-- `D_0 = ∑_{k ≤ K} w(k) F_J(k)`. -/
def D0 (M : ModelSpec) : ℝ := ∑ k ∈ range (M.K + 1), M.w k * M.FTable M.J k

/-- `W_K = ∑_{k ≤ K} C(p,k) w(k)`, the normaliser of the prior `ϖ`. -/
def WK (M : ModelSpec) : ℝ := ∑ k ∈ range (M.K + 1), (M.p.choose k : ℝ) * M.w k

/-- The model prior `ϖ(S) = w(|S|) / W_K`. -/
def varpi (M : ModelSpec) (S : Finset (Fin M.p)) : ℝ := M.w S.card / M.WK

/-- `∏_b r(S ∩ C_b)`. -/
def blockProd (M : ModelSpec) (S : Finset (Fin M.p)) : ℝ := ∏ b : Fin M.J, M.r (S ∩ M.block b)

/-- `γ_0(S) = ϖ(S) ∏_b r(S ∩ C_b)`. -/
def gamma0 (M : ModelSpec) (S : Finset (Fin M.p)) : ℝ := M.varpi S * M.blockProd S

/-- `Z̄_0 = ∑_{S ∈ Ω} γ_0(S)`. -/
def Z0bar (M : ModelSpec) : ℝ := ∑ S ∈ M.Omega, M.gamma0 S

/-- `π_0 = γ_0 / Z̄_0` on `Ω`, zero outside. -/
def pi0 (M : ModelSpec) (S : Finset (Fin M.p)) : ℝ :=
  if S ∈ M.Omega then M.gamma0 S / M.Z0bar else 0

/-! ### Positivity of the basic quantities -/

theorem WK_pos (M : ModelSpec) : 0 < M.WK := by
  unfold WK
  apply Finset.sum_pos
  · intro k hk
    have hk' : k ≤ M.K := Nat.lt_succ_iff.mp (mem_range.mp hk)
    exact mul_pos (by exact_mod_cast Nat.choose_pos (hk'.trans M.K_le_p)) (M.w_pos k hk')
  · exact ⟨0, by simp⟩

theorem blockProd_pos (M : ModelSpec) (S : Finset (Fin M.p)) : 0 < M.blockProd S :=
  Finset.prod_pos (fun _ _ => M.r_pos _)

theorem gamma0_pos (M : ModelSpec) {S : Finset (Fin M.p)} (hS : S ∈ M.Omega) : 0 < M.gamma0 S :=
  mul_pos (div_pos (M.w_pos _ ((M.mem_Omega S).mp hS)) M.WK_pos) (M.blockProd_pos S)

theorem Z0bar_pos (M : ModelSpec) : 0 < M.Z0bar :=
  Finset.sum_pos (fun _ hS => M.gamma0_pos hS) M.Omega_nonempty

theorem pi0_nonneg (M : ModelSpec) (S : Finset (Fin M.p)) : 0 ≤ M.pi0 S := by
  unfold pi0
  split_ifs with h
  · exact (div_pos (M.gamma0_pos h) M.Z0bar_pos).le
  · exact le_rfl

theorem pi0_pos (M : ModelSpec) {S : Finset (Fin M.p)} (hS : S ∈ M.Omega) : 0 < M.pi0 S := by
  rw [pi0, ite_eq_left hS]; exact div_pos (M.gamma0_pos hS) M.Z0bar_pos

theorem sum_Omega_eq_sum_univ (M : ModelSpec) (f : Finset (Fin M.p) → ℝ)
    (hf : ∀ S, S ∉ M.Omega → f S = 0) : ∑ S ∈ M.Omega, f S = ∑ S, f S :=
  Finset.sum_subset (subset_univ _) (fun S _ hS => hf S hS)

theorem sum_pi0 (M : ModelSpec) : ∑ S, M.pi0 S = 1 := by
  rw [← M.sum_Omega_eq_sum_univ _ (fun S hS => by simp [pi0, hS])]
  rw [Finset.sum_congr rfl (fun S hS => by rw [pi0, ite_eq_left hS]), ← Finset.sum_div]
  exact div_self M.Z0bar_pos.ne'

/-! ### Set algebra for disjoint unions -/

theorem union_inter_right_of_subset {α : Type*} [DecidableEq α] {P C T U : Finset α}
    (hPC : Disjoint P C) (hT : T ⊆ P) (hU : U ⊆ C) : (T ∪ U) ∩ C = U := by
  ext x
  simp only [mem_inter, mem_union]
  constructor
  · rintro ⟨hx | hx, hxC⟩
    · exact absurd hxC (disjoint_left.mp hPC (hT hx))
    · exact hx
  · intro hx; exact ⟨Or.inr hx, hU hx⟩

theorem union_inter_left_of_subset {α : Type*} [DecidableEq α] {P C T U : Finset α}
    (hPC : Disjoint P C) (hT : T ⊆ P) (hU : U ⊆ C) : (T ∪ U) ∩ P = T := by
  ext x
  simp only [mem_inter, mem_union]
  constructor
  · rintro ⟨hx | hx, hxP⟩
    · exact hx
    · exact absurd (hU hx) (disjoint_left.mp hPC hxP)
  · intro hx; exact ⟨Or.inl hx, hT hx⟩

theorem inter_union_inter_of_subset {α : Type*} [DecidableEq α] {P C S : Finset α}
    (hS : S ⊆ P ∪ C) : S ∩ P ∪ S ∩ C = S := by
  rw [← Finset.inter_union_distrib_left, Finset.inter_eq_left.mpr hS]

/-- Splitting the `k`-subsets of a disjoint union `P ∪ C` by the size `j` of their part in `C`. -/
theorem sum_powersetCard_union {α : Type*} [DecidableEq α] (P C : Finset α) (hPC : Disjoint P C)
    (k : ℕ) (f : Finset α → ℝ) :
    ∑ S ∈ (P ∪ C).powersetCard k, f S =
      ∑ j ∈ range (k + 1), ∑ U ∈ C.powersetCard j, ∑ T ∈ P.powersetCard (k - j), f (T ∪ U) := by
  rw [← Finset.sum_fiberwise_of_maps_to (g := fun S => (S ∩ C).card) (t := range (k + 1))]
  · apply Finset.sum_congr rfl
    intro j hj
    have hjk : j ≤ k := Nat.lt_succ_iff.mp (mem_range.mp hj)
    rw [← Finset.sum_product']
    apply Finset.sum_nbij' (fun S => (S ∩ C, S ∩ P)) (fun x => x.2 ∪ x.1)
    · intro S hS
      simp only [mem_filter, mem_powersetCard] at hS
      obtain ⟨⟨hSPC, hScard⟩, hSj⟩ := hS
      have hdisj : Disjoint (S ∩ P) (S ∩ C) :=
        Finset.disjoint_of_subset_left inter_subset_right
          (Finset.disjoint_of_subset_right inter_subset_right hPC)
      have hcard := Finset.card_union_of_disjoint hdisj
      rw [inter_union_inter_of_subset hSPC] at hcard
      simp only [mem_product, mem_powersetCard]
      refine ⟨⟨inter_subset_right, hSj⟩, inter_subset_right, ?_⟩
      omega
    · intro x hx
      simp only [mem_product, mem_powersetCard] at hx
      obtain ⟨⟨hU, hUj⟩, hT, hTj⟩ := hx
      have hdisj : Disjoint x.2 x.1 :=
        Finset.disjoint_of_subset_left hT (Finset.disjoint_of_subset_right hU hPC)
      simp only [mem_filter, mem_powersetCard]
      refine ⟨⟨Finset.union_subset_union hT hU, ?_⟩, ?_⟩
      · rw [Finset.card_union_of_disjoint hdisj]; omega
      · rw [union_inter_right_of_subset hPC hT hU, hUj]
    · intro S hS
      simp only [mem_filter, mem_powersetCard] at hS
      exact inter_union_inter_of_subset hS.1.1
    · intro x hx
      simp only [mem_product, mem_powersetCard] at hx
      obtain ⟨⟨hU, _⟩, hT, _⟩ := hx
      ext1
      · exact union_inter_right_of_subset hPC hT hU
      · exact union_inter_left_of_subset hPC hT hU
    · intro S hS
      simp only [mem_filter, mem_powersetCard] at hS
      simp only
      rw [inter_union_inter_of_subset hS.1.1]
  · intro S hS
    simp only [mem_powersetCard] at hS
    rw [mem_range]
    have := Finset.card_le_card (inter_subset_left (s₁ := S) (s₂ := C))
    omega

/-! ### The tables `e_b` and `F_b` -/

theorem eBlock_eq_of_le (M : ModelSpec) (b j : ℕ) (hj : j ≤ M.K) :
    M.eBlock b j = ∑ U ∈ (M.blockN b).powersetCard j, M.r U := by
  unfold eBlock
  rw [← powersetCard_eq_filter]
  split_ifs with h
  · rfl
  · have : (M.blockN b).card < j := by
      simp only [le_min_iff, not_and_or, not_le] at h
      omega
    rw [powersetCard_eq_empty.mpr this, sum_empty]

theorem eBlock_nonneg (M : ModelSpec) (b j : ℕ) : 0 ≤ M.eBlock b j := by
  unfold eBlock
  split_ifs
  · exact Finset.sum_nonneg (fun U _ => (M.r_pos U).le)
  · exact le_rfl

/-- `e_b(j) > 0` for `0 ≤ j ≤ min(|C_b|, K)`. -/
theorem eBlock_pos (M : ModelSpec) (b j : ℕ) (hj : j ≤ min (M.blockN b).card M.K) :
    0 < M.eBlock b j := by
  rw [eBlock_eq_of_le M b j (hj.trans (min_le_right _ _))]
  apply Finset.sum_pos (fun U _ => M.r_pos U)
  exact powersetCard_nonempty.mpr (hj.trans (min_le_left _ _))

theorem FTable_nonneg (M : ModelSpec) (b k : ℕ) : 0 ≤ M.FTable b k := by
  induction b generalizing k with
  | zero => simp only [FTable]; split_ifs <;> norm_num
  | succ b ih =>
    simp only [FTable]
    exact Finset.sum_nonneg (fun j _ => mul_nonneg (M.eBlock_nonneg b j) (ih _))

/-- Inductive characterisation: for `k ≤ K`, `F_b(k)` is the sum of `∏_{i<b} r(S ∩ C_i)` over the
`k`-subsets `S` of the first `b` blocks. -/
theorem FTable_eq (M : ModelSpec) (b k : ℕ) (hk : k ≤ M.K) :
    M.FTable b k = ∑ S ∈ (M.prefixN b).powersetCard k, ∏ i ∈ range b, M.r (S ∩ M.blockN i) := by
  induction b generalizing k with
  | zero =>
    rw [prefixN_zero]
    rcases k with _ | k
    · simp [FTable]
    · simp [FTable]
  | succ b ih =>
    rw [FTable, prefixN_succ, sum_powersetCard_union _ _ (M.disjoint_prefixN_blockN b)]
    apply Finset.sum_congr rfl
    intro j hj
    have hjk : j ≤ k := Nat.lt_succ_iff.mp (mem_range.mp hj)
    rw [eBlock_eq_of_le M b j (hjk.trans hk), ih (k - j) (by omega), Finset.sum_mul_sum]
    apply Finset.sum_congr rfl
    intro U hU
    apply Finset.sum_congr rfl
    intro T hT
    rw [mem_powersetCard] at hU hT
    rw [prod_range_succ, union_inter_right_of_subset (M.disjoint_prefixN_blockN b) hT.1 hU.1,
      mul_comm]
    congr 1
    apply Finset.prod_congr rfl
    intro i hi
    have hib : i ≠ b := Nat.ne_of_lt (mem_range.mp hi)
    congr 1
    ext x
    simp only [mem_inter, mem_union]
    constructor
    · rintro ⟨hx, hxi⟩; exact ⟨Or.inl hx, hxi⟩
    · rintro ⟨hx | hx, hxi⟩
      · exact ⟨hx, hxi⟩
      · exact absurd hxi (disjoint_left.mp (M.disjoint_blockN (Ne.symm hib)) (hU.1 hx))

/-- `F_J(k) = ∑_{|S| = k} ∏_b r(S ∩ C_b)` for `k ≤ K`. -/
theorem FTable_J_eq (M : ModelSpec) (k : ℕ) (hk : k ≤ M.K) :
    M.FTable M.J k = ∑ S ∈ (Finset.univ : Finset (Fin M.p)).powersetCard k, M.blockProd S := by
  rw [FTable_eq M M.J k hk, prefixN_J]
  apply Finset.sum_congr rfl
  intro S _
  rw [blockProd, ← Fin.prod_univ_eq_prod_range (fun i => M.r (S ∩ M.blockN i)) M.J]
  apply Finset.prod_congr rfl
  intro b _
  rw [block_eq_blockN]

/-- Positivity of the reachable `F` entries: for `k ≤ K`, `F_b(k) > 0` iff the first `b` blocks
contain `k` predictors. -/
theorem FTable_pos_iff (M : ModelSpec) (b k : ℕ) (hk : k ≤ M.K) :
    0 < M.FTable b k ↔ k ≤ (M.prefixN b).card := by
  rw [FTable_eq M b k hk]
  constructor
  · intro h
    by_contra hlt
    rw [not_le] at hlt
    rw [powersetCard_eq_empty.mpr hlt, sum_empty] at h
    exact lt_irrefl _ h
  · intro h
    exact Finset.sum_pos (fun S _ => Finset.prod_pos (fun i _ => M.r_pos _))
      (powersetCard_nonempty.mpr h)

theorem D0_eq_sum (M : ModelSpec) : M.D0 = ∑ S ∈ M.Omega, M.w S.card * M.blockProd S := by
  rw [← Finset.sum_fiberwise_of_maps_to (g := Finset.card) (t := range (M.K + 1))]
  · unfold D0
    apply Finset.sum_congr rfl
    intro k hk
    have hkK : k ≤ M.K := Nat.lt_succ_iff.mp (mem_range.mp hk)
    rw [FTable_J_eq M k hkK, Finset.mul_sum]
    have hfib : M.Omega.filter (fun S => S.card = k) =
        (Finset.univ : Finset (Fin M.p)).powersetCard k := by
      ext S
      simp only [mem_filter, mem_Omega, mem_powersetCard, subset_univ, true_and]
      constructor
      · exact fun h => h.2
      · intro h; exact ⟨h ▸ hkK, h⟩
    rw [hfib]
    apply Finset.sum_congr rfl
    intro S hS
    rw [(mem_powersetCard.mp hS).2]
  · intro S hS
    rw [mem_range]
    have := (M.mem_Omega S).mp hS
    omega

/-- `D_0 / ∑_{k ≤ K} C(p,k) w(k) = Z̄_0`. -/
theorem D0_div_WK (M : ModelSpec) : M.D0 / M.WK = M.Z0bar := by
  rw [D0_eq_sum, Finset.sum_div, Z0bar]
  apply Finset.sum_congr rfl
  intro S _
  rw [gamma0, varpi]
  ring

theorem D0_eq (M : ModelSpec) : M.D0 = M.Z0bar * M.WK := by
  rw [← D0_div_WK]; field_simp [M.WK_pos.ne']

/-- `D_0 > 0`. -/
theorem D0_pos (M : ModelSpec) : 0 < M.D0 := by
  rw [D0_eq]; exact mul_pos M.Z0bar_pos M.WK_pos

/-! ### Each draw of the sampler is a probability distribution, and reachability -/

/-- Step (i): the size draw `w(k) F_J(k) / D_0` sums to one over `k ≤ K`. -/
theorem sizeStep_sum (M : ModelSpec) :
    ∑ k ∈ range (M.K + 1), M.w k * M.FTable M.J k / M.D0 = 1 := by
  rw [← Finset.sum_div]; exact div_self M.D0_pos.ne'

/-- Step (ii): at a positive denominator `F_{b+1}(s) > 0`, the draw `e_b(j) F_b(s-j) / F_{b+1}(s)`
sums to one over `j ≤ s`. -/
theorem jDraw_sum (M : ModelSpec) (b s : ℕ) (hs : 0 < M.FTable (b + 1) s) :
    ∑ j ∈ range (s + 1), M.eBlock b j * M.FTable b (s - j) / M.FTable (b + 1) s = 1 := by
  rw [← Finset.sum_div]
  have : ∑ j ∈ range (s + 1), M.eBlock b j * M.FTable b (s - j) = M.FTable (b + 1) s := rfl
  rw [this]; exact div_self hs.ne'

/-- Step (iii): at a positive denominator `e_b(j) > 0`, the draw `r(U)/e_b(j)` sums to one over the
`j`-subsets of `C_b`. -/
theorem uDraw_sum (M : ModelSpec) (b j : ℕ) (hj : 0 < M.eBlock b j) :
    ∑ U ∈ (M.blockN b).powerset.filter (fun U => U.card = j), M.r U / M.eBlock b j = 1 := by
  rw [← Finset.sum_div]
  have hj' : j ≤ min (M.blockN b).card M.K := by
    by_contra h
    simp [eBlock, h] at hj
  have : ∑ U ∈ (M.blockN b).powerset.filter (fun U => U.card = j), M.r U = M.eBlock b j := by
    rw [eBlock, ite_eq_left hj']
  rw [this]; exact div_self hj.ne'

/-- Reachability for step (i): a size drawn with positive probability has `F_J(k) > 0`. -/
theorem reach_size (M : ModelSpec) (k : ℕ) (h : 0 < M.w k * M.FTable M.J k / M.D0) :
    0 < M.FTable M.J k := by
  rcases (M.FTable_nonneg M.J k).lt_or_eq with hF | hF
  · exact hF
  · rw [← hF] at h; simp at h

/-- Reachability for step (ii): a value drawn with positive probability has `e_b(j) > 0` (the
denominator of step (iii)) and `F_b(s - j) > 0` (the next denominator of step (ii)). -/
theorem reach_j (M : ModelSpec) (b s j : ℕ)
    (h : 0 < M.eBlock b j * M.FTable b (s - j) / M.FTable (b + 1) s) :
    0 < M.eBlock b j ∧ 0 < M.FTable b (s - j) := by
  constructor
  · rcases (M.eBlock_nonneg b j).lt_or_eq with he | he
    · exact he
    · rw [← he] at h; simp at h
  · rcases (M.FTable_nonneg b (s - j)).lt_or_eq with hF | hF
    · exact hF
    · rw [← hF] at h; simp at h

/-! ### The outcome space of the sampler and the telescoping identity -/

/-- An outcome `(k, (j_b)_b, (U_b)_b)` of the backward sampler. -/
abbrev Outcome (M : ModelSpec) :=
  Fin (M.K + 1) × (Fin M.J → Fin (M.K + 1)) × (Fin M.J → Finset (Fin M.p))

/-- Extension of a `Fin J`-indexed family to `ℕ` by a default value. -/
def extN {J : ℕ} {α : Type*} (d : α) (f : Fin J → α) (i : ℕ) : α :=
  if h : i < J then f ⟨i, h⟩ else d

theorem extN_lt {J : ℕ} {α : Type*} (d : α) (f : Fin J → α) (i : ℕ) (h : i < J) :
    extN d f i = f ⟨i, h⟩ := by
  simp [extN, h]

/-- The size remaining after the blocks `i, …, J-1` have been processed (the paper's `s_i`):
`s_J = k`, `s_{i} = s_{i+1} - j_i`. -/
def remSize (M : ModelSpec) (k : ℕ) (js : ℕ → ℕ) (i : ℕ) : ℕ := k - ∑ i' ∈ Ico i M.J, js i'

theorem remSize_J (M : ModelSpec) (k : ℕ) (js : ℕ → ℕ) : M.remSize k js M.J = k := by
  simp [remSize]

theorem remSize_succ_sub (M : ModelSpec) (k : ℕ) (js : ℕ → ℕ) (i : ℕ) (hi : i < M.J) :
    M.remSize k js (i + 1) - js i = M.remSize k js i := by
  unfold remSize
  rw [Finset.sum_eq_sum_Ico_succ_bot hi]
  omega

/-- The probability of the draw `j_i` in step (ii) (block `i`, Lean indexing). -/
def jStep (M : ModelSpec) (k : ℕ) (js : ℕ → ℕ) (i : ℕ) : ℝ :=
  if js i ≤ M.remSize k js (i + 1) then
    M.eBlock i (js i) * M.FTable i (M.remSize k js (i + 1) - js i) /
      M.FTable (i + 1) (M.remSize k js (i + 1))
  else 0

/-- The probability of the draw `U_i` in step (iii). -/
def uStep (M : ModelSpec) (js : ℕ → ℕ) (Us : ℕ → Finset (Fin M.p)) (i : ℕ) : ℝ :=
  if Us i ⊆ M.blockN i ∧ (Us i).card = js i then M.r (Us i) / M.eBlock i (js i) else 0

/-- Components of an outcome. -/
def oK (M : ModelSpec) (o : M.Outcome) : ℕ := (o.1 : ℕ)
def oJs (M : ModelSpec) (o : M.Outcome) : ℕ → ℕ := extN 0 (fun b => (o.2.1 b : ℕ))
def oUs (M : ModelSpec) (o : M.Outcome) : ℕ → Finset (Fin M.p) := extN ∅ o.2.2

/-- The probability of an outcome: product of the conditional probabilities of steps (i)–(iii). -/
def outcomeProb (M : ModelSpec) (o : M.Outcome) : ℝ :=
  (M.w (M.oK o) * M.FTable M.J (M.oK o) / M.D0) *
    (∏ i ∈ range M.J, M.jStep (M.oK o) (M.oJs o) i) *
      ∏ i ∈ range M.J, M.uStep (M.oJs o) (M.oUs o) i

/-- The returned model `S = ⋃_b U_b`. -/
def outcomeSet (M : ModelSpec) (o : M.Outcome) : Finset (Fin M.p) := Finset.univ.biUnion o.2.2

/-- The law of the returned model: `P(S = s)`. -/
def samplerLaw (M : ModelSpec) (s : Finset (Fin M.p)) : ℝ :=
  ∑ o : M.Outcome, if M.outcomeSet o = s then M.outcomeProb o else 0

/-- Validity of the data `(k, js, Us)` of an outcome: all guards hold, all denominators are
nonzero, all `U_i ⊆ C_i` have size `j_i`. -/
structure Valid (M : ModelSpec) (k : ℕ) (js : ℕ → ℕ) (Us : ℕ → Finset (Fin M.p)) : Prop where
  guard : ∀ i < M.J, js i ≤ M.remSize k js (i + 1)
  F_ne : ∀ i ≤ M.J, M.FTable i (M.remSize k js i) ≠ 0
  e_ne : ∀ i < M.J, M.eBlock i (js i) ≠ 0
  U_ok : ∀ i < M.J, Us i ⊆ M.blockN i ∧ (Us i).card = js i

/-- Telescoping of a product of ratios. -/
theorem prod_range_div_telescope (f : ℕ → ℝ) (n : ℕ) (hf : ∀ i ≤ n, f i ≠ 0) :
    ∏ i ∈ range n, f i / f (i + 1) = f 0 / f n := by
  induction n with
  | zero => simp [div_self (hf 0 le_rfl)]
  | succ n ih =>
    rw [prod_range_succ, ih (fun i hi => hf i (by omega))]
    have h1 := hf n (by omega)
    have h2 := hf (n + 1) le_rfl
    field_simp

theorem Valid.remSize_zero {M : ModelSpec} {k : ℕ} {js : ℕ → ℕ} {Us : ℕ → Finset (Fin M.p)}
    (hv : M.Valid k js Us) : M.remSize k js 0 = 0 := by
  have h := hv.F_ne 0 (Nat.zero_le _)
  simp only [FTable] at h
  by_contra h'
  exact h (ite_eq_right h')

/-- Under validity, `s_i = j_0 + ⋯ + j_{i-1}`. -/
theorem Valid.remSize_eq {M : ModelSpec} {k : ℕ} {js : ℕ → ℕ} {Us : ℕ → Finset (Fin M.p)}
    (hv : M.Valid k js Us) : ∀ i ≤ M.J, M.remSize k js i = ∑ i' ∈ range i, js i' := by
  intro i
  induction i with
  | zero => intro _; simp [hv.remSize_zero]
  | succ i ih =>
    intro hi
    have h1 := M.remSize_succ_sub k js i (by omega)
    have h2 := hv.guard i (by omega)
    have h3 := ih (by omega)
    rw [sum_range_succ]
    omega

theorem Valid.k_eq {M : ModelSpec} {k : ℕ} {js : ℕ → ℕ} {Us : ℕ → Finset (Fin M.p)}
    (hv : M.Valid k js Us) : k = ∑ i ∈ range M.J, js i := by
  have := hv.remSize_eq M.J le_rfl
  rwa [remSize_J] at this

/-- The telescoping identity: for valid data the probability is `w(k) ∏_b r(U_b) / D_0`. -/
theorem outcomeProb_eq_of_valid (M : ModelSpec) (o : M.Outcome)
    (hv : M.Valid (M.oK o) (M.oJs o) (M.oUs o)) :
    M.outcomeProb o = M.w (M.oK o) * (∏ i ∈ range M.J, M.r (M.oUs o i)) / M.D0 := by
  unfold outcomeProb
  set k := M.oK o
  set js := M.oJs o
  set Us := M.oUs o
  have hj : ∀ i ∈ range M.J, M.jStep k js i =
      M.eBlock i (js i) * (M.FTable i (M.remSize k js i) / M.FTable (i + 1) (M.remSize k js (i + 1))) := by
    intro i hi
    have hi' := mem_range.mp hi
    rw [jStep, ite_eq_left (hv.guard i hi'), M.remSize_succ_sub k js i hi', mul_div_assoc]
  have hu : ∀ i ∈ range M.J, M.uStep js Us i = M.r (Us i) / M.eBlock i (js i) := by
    intro i hi
    rw [uStep, ite_eq_left (hv.U_ok i (mem_range.mp hi))]
  have htel := prod_range_div_telescope (fun i => M.FTable i (M.remSize k js i)) M.J hv.F_ne
  rw [hv.remSize_zero, remSize_J] at htel
  have hF0 : M.FTable 0 0 = 1 := by simp [FTable]
  rw [hF0] at htel
  have hFJ : M.FTable M.J k ≠ 0 := by
    have := hv.F_ne M.J le_rfl; rwa [remSize_J] at this
  have hE : ∏ i ∈ range M.J, M.eBlock i (js i) ≠ 0 :=
    Finset.prod_ne_zero_iff.mpr (fun i hi => hv.e_ne i (mem_range.mp hi))
  rw [Finset.prod_congr rfl hj, Finset.prod_congr rfl hu, Finset.prod_mul_distrib, htel,
    Finset.prod_div_distrib]
  have hD := M.D0_pos.ne'
  field_simp
  try ring

/-- Every outcome of positive (nonzero) probability is valid. -/
theorem valid_of_outcomeProb_ne_zero (M : ModelSpec) (o : M.Outcome) (h : M.outcomeProb o ≠ 0) :
    M.Valid (M.oK o) (M.oJs o) (M.oUs o) := by
  unfold outcomeProb at h
  rw [mul_ne_zero_iff, mul_ne_zero_iff] at h
  obtain ⟨⟨h1, h2⟩, h3⟩ := h
  rw [Finset.prod_ne_zero_iff] at h2 h3
  have hjs : ∀ i < M.J, M.jStep (M.oK o) (M.oJs o) i ≠ 0 := fun i hi => h2 i (mem_range.mpr hi)
  have hus : ∀ i < M.J, M.uStep (M.oJs o) (M.oUs o) i ≠ 0 := fun i hi => h3 i (mem_range.mpr hi)
  have hguard : ∀ i < M.J, M.oJs o i ≤ M.remSize (M.oK o) (M.oJs o) (i + 1) := by
    intro i hi
    have := hjs i hi
    unfold jStep at this
    by_contra hc
    exact this (ite_eq_right hc)
  refine ⟨hguard, ?_, ?_, ?_⟩
  · intro i hi
    rcases Nat.lt_or_eq_of_le hi with hi | hi
    · have := hjs i hi
      unfold jStep at this
      rw [ite_eq_left (hguard i hi), M.remSize_succ_sub _ _ i hi] at this
      intro hF; apply this; rw [hF]; simp
    · subst hi
      rw [remSize_J]
      intro hF; apply h1; rw [hF]; simp
  · intro i hi
    have := hjs i hi
    unfold jStep at this
    rw [ite_eq_left (hguard i hi)] at this
    intro he; apply this; rw [he]; simp
  · intro i hi
    have := hus i hi
    unfold uStep at this
    by_contra hc
    exact this (ite_eq_right hc)

/-- The canonical outcome producing `s ∈ Ω`: `k = |s|`, `j_b = |s ∩ C_b|`, `U_b = s ∩ C_b`. -/
def canon (M : ModelSpec) (s : Finset (Fin M.p)) (hs : s ∈ M.Omega) : M.Outcome :=
  (⟨s.card, Nat.lt_succ_of_le ((M.mem_Omega s).mp hs)⟩,
    fun b => ⟨(s ∩ M.block b).card,
      Nat.lt_succ_of_le ((Finset.card_le_card inter_subset_left).trans ((M.mem_Omega s).mp hs))⟩,
    fun b => s ∩ M.block b)

theorem card_inter_prefixN_succ (M : ModelSpec) (s : Finset (Fin M.p)) (i : ℕ) :
    (s ∩ M.prefixN (i + 1)).card = (s ∩ M.prefixN i).card + (s ∩ M.blockN i).card := by
  rw [prefixN_succ, Finset.inter_union_distrib_left]
  apply Finset.card_union_of_disjoint
  exact Finset.disjoint_of_subset_left inter_subset_right
    (Finset.disjoint_of_subset_right inter_subset_right (M.disjoint_prefixN_blockN i))

theorem sum_card_inter_blockN (M : ModelSpec) (s : Finset (Fin M.p)) (i : ℕ) :
    ∑ i' ∈ range i, (s ∩ M.blockN i').card = (s ∩ M.prefixN i).card := by
  induction i with
  | zero => simp [prefixN_zero]
  | succ i ih => rw [sum_range_succ, ih, card_inter_prefixN_succ]

theorem oK_canon (M : ModelSpec) (s : Finset (Fin M.p)) (hs : s ∈ M.Omega) :
    M.oK (M.canon s hs) = s.card := rfl

theorem oJs_canon (M : ModelSpec) (s : Finset (Fin M.p)) (hs : s ∈ M.Omega) (i : ℕ) (hi : i < M.J) :
    M.oJs (M.canon s hs) i = (s ∩ M.blockN i).card := by
  simp only [oJs, extN_lt _ _ i hi, canon]
  rw [block_eq_blockN]

theorem oUs_canon (M : ModelSpec) (s : Finset (Fin M.p)) (hs : s ∈ M.Omega) (i : ℕ) (hi : i < M.J) :
    M.oUs (M.canon s hs) i = s ∩ M.blockN i := by
  simp only [oUs, extN_lt _ _ i hi, canon]
  rw [block_eq_blockN]

theorem remSize_canon (M : ModelSpec) (s : Finset (Fin M.p)) (hs : s ∈ M.Omega) (i : ℕ)
    (hi : i ≤ M.J) :
    M.remSize (M.oK (M.canon s hs)) (M.oJs (M.canon s hs)) i = (s ∩ M.prefixN i).card := by
  unfold remSize
  rw [oK_canon]
  have hsum : ∑ i' ∈ Ico i M.J, M.oJs (M.canon s hs) i' = ∑ i' ∈ Ico i M.J, (s ∩ M.blockN i').card :=
    Finset.sum_congr rfl (fun i' hi' => M.oJs_canon s hs i' (mem_Ico.mp hi').2)
  rw [hsum]
  have htot := M.sum_card_inter_blockN s M.J
  rw [prefixN_J, inter_univ] at htot
  have hsplit := Finset.sum_range_add_sum_Ico (fun i' => (s ∩ M.blockN i').card) hi
  rw [M.sum_card_inter_blockN s i, htot] at hsplit
  omega

theorem canon_valid (M : ModelSpec) (s : Finset (Fin M.p)) (hs : s ∈ M.Omega) :
    M.Valid (M.oK (M.canon s hs)) (M.oJs (M.canon s hs)) (M.oUs (M.canon s hs)) := by
  have hsK := (M.mem_Omega s).mp hs
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro i hi
    rw [M.remSize_canon s hs (i + 1) hi, M.oJs_canon s hs i hi, card_inter_prefixN_succ]
    omega
  · intro i hi
    rw [M.remSize_canon s hs i hi]
    have hle : (s ∩ M.prefixN i).card ≤ M.K :=
      (Finset.card_le_card inter_subset_left).trans hsK
    exact ((M.FTable_pos_iff i _ hle).mpr (Finset.card_le_card inter_subset_right)).ne'
  · intro i hi
    rw [M.oJs_canon s hs i hi]
    apply (M.eBlock_pos i _ _).ne'
    exact le_min (Finset.card_le_card inter_subset_right)
      ((Finset.card_le_card inter_subset_left).trans hsK)
  · intro i hi
    rw [M.oUs_canon s hs i hi, M.oJs_canon s hs i hi]
    exact ⟨inter_subset_right, rfl⟩

theorem biUnion_inter_block (M : ModelSpec) (s : Finset (Fin M.p)) :
    Finset.univ.biUnion (fun b => s ∩ M.block b) = s := by
  ext x
  simp only [mem_biUnion, mem_univ, true_and, mem_inter, block, mem_filter]
  exact ⟨fun ⟨_, hx, _⟩ => hx, fun hx => ⟨M.blockOf x, hx, rfl⟩⟩

theorem outcomeSet_canon (M : ModelSpec) (s : Finset (Fin M.p)) (hs : s ∈ M.Omega) :
    M.outcomeSet (M.canon s hs) = s := M.biUnion_inter_block s

/-- A valid outcome returning `s` is the canonical outcome of `s`. -/
theorem eq_canon_of_valid (M : ModelSpec) (s : Finset (Fin M.p)) (hs : s ∈ M.Omega) (o : M.Outcome)
    (hv : M.Valid (M.oK o) (M.oJs o) (M.oUs o)) (ho : M.outcomeSet o = s) : o = M.canon s hs := by
  -- each `U_b = s ∩ C_b`
  have hU : ∀ b : Fin M.J, o.2.2 b = s ∩ M.block b := by
    intro b
    have hb := hv.U_ok b b.isLt
    simp only [oUs, extN_lt _ _ b b.isLt, Fin.eta] at hb
    rw [block_eq_blockN]
    rw [← ho]
    ext x
    simp only [outcomeSet, mem_inter, mem_biUnion, mem_univ, true_and]
    constructor
    · intro hx; exact ⟨⟨b, hx⟩, hb.1 hx⟩
    · rintro ⟨⟨b', hx'⟩, hxb⟩
      have hxb' := hv.U_ok b' b'.isLt
      simp only [oUs, extN_lt _ _ b' b'.isLt, Fin.eta] at hxb'
      have h1 := hxb'.1 hx'
      simp only [blockN, mem_filter, mem_univ, true_and] at h1 hxb
      have : b' = b := Fin.ext (h1.symm.trans hxb)
      rw [this] at hx'
      exact hx'
  have hJ : ∀ b : Fin M.J, (o.2.1 b : ℕ) = (s ∩ M.block b).card := by
    intro b
    have hb := (hv.U_ok b b.isLt).2
    simp only [oUs, oJs, extN_lt _ _ b b.isLt, Fin.eta] at hb
    rw [← hb, hU b]
  have hk : (o.1 : ℕ) = s.card := by
    have h1 := hv.k_eq
    have h2 : ∑ i ∈ range M.J, M.oJs o i = ∑ b : Fin M.J, (s ∩ M.block b).card := by
      rw [← Fin.sum_univ_eq_sum_range]
      apply Finset.sum_congr rfl
      intro b _
      simp only [oJs, extN_lt _ _ b b.isLt, Fin.eta]
      exact hJ b
    have h3 : ∑ b : Fin M.J, (s ∩ M.block b).card = s.card := by
      rw [← Finset.card_biUnion, M.biUnion_inter_block s]
      intro b _ b' _ hbb'
      simp only [Function.onFun]
      rw [block_eq_blockN, block_eq_blockN]
      exact Finset.disjoint_of_subset_left inter_subset_right
        (Finset.disjoint_of_subset_right inter_subset_right
          (M.disjoint_blockN (fun h => hbb' (Fin.ext h))))
    simp only [oK] at h1
    rw [h1, h2, h3]
  obtain ⟨ok, ojs, oUs⟩ := o
  simp only [canon, Prod.mk.injEq]
  refine ⟨Fin.ext hk, funext (fun b => Fin.ext (hJ b)), funext hU⟩

/-- **Lemma 0 (backward sampler).** For every `s ∈ Ω`, `P(S = s) = π_0(s)`. -/
theorem lem0_samplerLaw (M : ModelSpec) (s : Finset (Fin M.p)) (hs : s ∈ M.Omega) :
    M.samplerLaw s = M.pi0 s := by
  unfold samplerLaw
  rw [Finset.sum_eq_single (M.canon s hs)]
  · rw [ite_eq_left (M.outcomeSet_canon s hs), M.outcomeProb_eq_of_valid _ (M.canon_valid s hs),
      oK_canon, pi0, ite_eq_left hs]
    have hprod : ∏ i ∈ range M.J, M.r (M.oUs (M.canon s hs) i) = M.blockProd s := by
      rw [blockProd, ← Fin.prod_univ_eq_prod_range]
      apply Finset.prod_congr rfl
      intro b _
      rw [M.oUs_canon s hs b b.isLt, block_eq_blockN]
    rw [hprod, ← D0_div_WK, gamma0, varpi]
    have h1 := M.WK_pos.ne'
    have h2 := M.D0_pos.ne'
    field_simp
  · intro o _ ho
    split_ifs with hset
    · by_contra hne
      exact ho (M.eq_canon_of_valid s hs o (M.valid_of_outcomeProb_ne_zero o hne) hset)
    · rfl
  · intro h; exact absurd (mem_univ _) h

/-- **Lemma 0, positivity summary.** `D_0 > 0`, `e_b(j) > 0` on its range, and every denominator
met along an outcome of nonzero probability is nonzero. -/
theorem lem0_denominators (M : ModelSpec) (o : M.Outcome) (h : M.outcomeProb o ≠ 0) :
    0 < M.D0 ∧ (∀ i ≤ M.J, 0 < M.FTable i (M.remSize (M.oK o) (M.oJs o) i)) ∧
      ∀ i < M.J, 0 < M.eBlock i (M.oJs o i) := by
  have hv := M.valid_of_outcomeProb_ne_zero o h
  exact ⟨M.D0_pos, fun i hi => lt_of_le_of_ne (M.FTable_nonneg _ _) (hv.F_ne i hi).symm,
    fun i hi => lt_of_le_of_ne (M.eBlock_nonneg _ _) (hv.e_ne i hi).symm⟩

/-! ## Lemma 3: the moves are reversible -/

/-- A transition kernel on the subsets of `[p]`. -/
abbrev Kernel (M : ModelSpec) := Finset (Fin M.p) → Finset (Fin M.p) → ℝ

/-- `d(S) = log r(S) - ∑_b log r(S ∩ C_b)`. -/
def dFunc (M : ModelSpec) (S : Finset (Fin M.p)) : ℝ :=
  Real.log (M.r S) - ∑ b : Fin M.J, Real.log (M.r (S ∩ M.block b))

/-- `γ_φ = γ_0 e^{φ d}` on `Ω`, `0` outside. -/
def gammaPhi (M : ModelSpec) (φ : ℝ) (S : Finset (Fin M.p)) : ℝ :=
  if S ∈ M.Omega then M.gamma0 S * Real.exp (φ * M.dFunc S) else 0

/-- The normaliser `∑_{T ∈ Ω} γ_φ(T)`. -/
def Zphi (M : ModelSpec) (φ : ℝ) : ℝ := ∑ T ∈ M.Omega, M.gammaPhi φ T

/-- The tempered target `q_φ = γ_φ / ∑_Ω γ_φ`. -/
def qPhi (M : ModelSpec) (φ : ℝ) (S : Finset (Fin M.p)) : ℝ := M.gammaPhi φ S / M.Zphi φ

/-- `o_j(S, φ) = γ_φ(S ∪ {j}) / (γ_φ(S ∪ {j}) + γ_φ(S \ {j}))`. -/
def oProb (M : ModelSpec) (φ : ℝ) (S : Finset (Fin M.p)) (j : Fin M.p) : ℝ :=
  M.gammaPhi φ (insert j S) / (M.gammaPhi φ (insert j S) + M.gammaPhi φ (S.erase j))

theorem gammaPhi_pos (M : ModelSpec) (φ : ℝ) {S : Finset (Fin M.p)} (hS : S ∈ M.Omega) :
    0 < M.gammaPhi φ S := by
  rw [gammaPhi, ite_eq_left hS]; exact mul_pos (M.gamma0_pos hS) (Real.exp_pos _)

theorem gammaPhi_out (M : ModelSpec) (φ : ℝ) {S : Finset (Fin M.p)} (hS : S ∉ M.Omega) :
    M.gammaPhi φ S = 0 := by
  rw [gammaPhi, ite_eq_right hS]

theorem gammaPhi_nonneg (M : ModelSpec) (φ : ℝ) (S : Finset (Fin M.p)) : 0 ≤ M.gammaPhi φ S := by
  by_cases hS : S ∈ M.Omega
  · exact (M.gammaPhi_pos φ hS).le
  · rw [M.gammaPhi_out φ hS]

theorem Zphi_pos (M : ModelSpec) (φ : ℝ) : 0 < M.Zphi φ :=
  Finset.sum_pos (fun _ hS => M.gammaPhi_pos φ hS) M.Omega_nonempty

theorem qPhi_nonneg (M : ModelSpec) (φ : ℝ) (S : Finset (Fin M.p)) : 0 ≤ M.qPhi φ S :=
  div_nonneg (M.gammaPhi_nonneg φ S) (M.Zphi_pos φ).le

theorem qPhi_out (M : ModelSpec) (φ : ℝ) {S : Finset (Fin M.p)} (hS : S ∉ M.Omega) :
    M.qPhi φ S = 0 := by
  rw [qPhi, M.gammaPhi_out φ hS, zero_div]

theorem sum_qPhi (M : ModelSpec) (φ : ℝ) : ∑ S ∈ M.Omega, M.qPhi φ S = 1 := by
  unfold qPhi
  rw [← Finset.sum_div]; exact div_self (M.Zphi_pos φ).ne'

theorem sum_qPhi_mul_univ (M : ModelSpec) (φ : ℝ) (f : Finset (Fin M.p) → ℝ) :
    ∑ S ∈ M.Omega, M.qPhi φ S * f S = ∑ S, M.qPhi φ S * f S :=
  M.sum_Omega_eq_sum_univ _ (fun S hS => by rw [M.qPhi_out φ hS, zero_mul])

/-- `q_0 = π_0`. -/
theorem qPhi_zero_eq_pi0 (M : ModelSpec) (S : Finset (Fin M.p)) : M.qPhi 0 S = M.pi0 S := by
  have hg : ∀ T ∈ M.Omega, M.gammaPhi 0 T = M.gamma0 T := by
    intro T hT; rw [gammaPhi, ite_eq_left hT, zero_mul, Real.exp_zero, mul_one]
  have hZ : M.Zphi 0 = M.Z0bar := Finset.sum_congr rfl hg
  by_cases hS : S ∈ M.Omega
  · rw [qPhi, hZ, hg S hS, pi0, ite_eq_left hS]
  · rw [M.qPhi_out 0 hS, pi0, ite_eq_right hS]

theorem exp_dFunc (M : ModelSpec) (S : Finset (Fin M.p)) :
    Real.exp (M.dFunc S) = M.r S / M.blockProd S := by
  rw [dFunc, Real.exp_sub, Real.exp_log (M.r_pos S), Real.exp_sum, blockProd]
  congr 1
  apply Finset.prod_congr rfl
  intro b _
  exact Real.exp_log (M.r_pos _)

theorem gammaPhi_one (M : ModelSpec) {S : Finset (Fin M.p)} (hS : S ∈ M.Omega) :
    M.gammaPhi 1 S = M.varpi S * M.m S / M.m ∅ := by
  rw [gammaPhi, ite_eq_left hS, one_mul, exp_dFunc, gamma0, r]
  have h1 := (M.blockProd_pos S).ne'
  have h2 := (M.m_pos ∅).ne'
  field_simp

/-- `q_1 = π`, the posterior `∝ ϖ(S) m(S)` on `Ω`. -/
theorem qPhi_one_eq_posterior (M : ModelSpec) {S : Finset (Fin M.p)} (hS : S ∈ M.Omega) :
    M.qPhi 1 S = M.varpi S * M.m S / ∑ T ∈ M.Omega, M.varpi T * M.m T := by
  rw [qPhi, Zphi, M.gammaPhi_one hS, Finset.sum_congr rfl (fun T hT => M.gammaPhi_one hT),
    ← Finset.sum_div, div_div_div_cancel_right₀ (M.m_pos ∅).ne']

theorem oProb_nonneg (M : ModelSpec) (φ : ℝ) (S : Finset (Fin M.p)) (j : Fin M.p) :
    0 ≤ M.oProb φ S j :=
  div_nonneg (M.gammaPhi_nonneg φ _) (add_nonneg (M.gammaPhi_nonneg φ _) (M.gammaPhi_nonneg φ _))

theorem oProb_le_one (M : ModelSpec) (φ : ℝ) (S : Finset (Fin M.p)) (j : Fin M.p) :
    M.oProb φ S j ≤ 1 :=
  div_le_one_of_le₀ (le_add_of_nonneg_right (M.gammaPhi_nonneg φ _))
    (add_nonneg (M.gammaPhi_nonneg φ _) (M.gammaPhi_nonneg φ _))

theorem oProb_insert (M : ModelSpec) (φ : ℝ) (S : Finset (Fin M.p)) (j : Fin M.p) :
    M.oProb φ (insert j S) j = M.oProb φ S j := by
  simp only [oProb, Finset.insert_idem, Finset.erase_insert_eq_erase]

theorem oProb_erase (M : ModelSpec) (φ : ℝ) (S : Finset (Fin M.p)) (j : Fin M.p) :
    M.oProb φ (S.erase j) j = M.oProb φ S j := by
  simp only [oProb, Finset.insert_erase_eq_insert, Finset.erase_idem]

theorem oProb_of_not_mem_Omega (M : ModelSpec) (φ : ℝ) {S : Finset (Fin M.p)} {j : Fin M.p}
    (h : insert j S ∉ M.Omega) : M.oProb φ S j = 0 := by
  rw [oProb, M.gammaPhi_out φ h, zero_div]

theorem insert_ne_erase {α : Type*} [DecidableEq α] (j : α) (S : Finset α) :
    insert j S ≠ S.erase j := by
  intro h
  have := h ▸ Finset.mem_insert_self j S
  exact Finset.notMem_erase j S this

/-! ### Reversible kernels -/

/-- A kernel that is nonnegative, stays in `Ω`, has rows summing to one, and is reversible with
respect to `q_φ` (detailed balance for `γ_φ` on `Ω`). -/
structure IsRevKernel (M : ModelSpec) (φ : ℝ) (P : M.Kernel) : Prop where
  nonneg : ∀ S S', 0 ≤ P S S'
  zero_out : ∀ S ∈ M.Omega, ∀ S', S' ∉ M.Omega → P S S' = 0
  sum_univ : ∀ S, ∑ S', P S S' = 1
  balance : ∀ S ∈ M.Omega, ∀ S' ∈ M.Omega, M.gammaPhi φ S * P S S' = M.gammaPhi φ S' * P S' S

theorem IsRevKernel.sum_one {M : ModelSpec} {φ : ℝ} {P : M.Kernel} (h : M.IsRevKernel φ P)
    (S : Finset (Fin M.p)) (hS : S ∈ M.Omega) : ∑ S' ∈ M.Omega, P S S' = 1 := by
  rw [M.sum_Omega_eq_sum_univ _ (fun S' hS' => h.zero_out S hS S' hS')]
  exact h.sum_univ S

/-- Invariance: `∑_{S ∈ Ω} q_φ(S) P(S,S') = q_φ(S')` for every `S'`. -/
theorem IsRevKernel.invariant {M : ModelSpec} {φ : ℝ} {P : M.Kernel} (h : M.IsRevKernel φ P)
    (S' : Finset (Fin M.p)) : ∑ S ∈ M.Omega, M.qPhi φ S * P S S' = M.qPhi φ S' := by
  by_cases hS' : S' ∈ M.Omega
  · have hb : ∀ S ∈ M.Omega, M.qPhi φ S * P S S' = M.qPhi φ S' * P S' S := by
      intro S hS
      unfold qPhi
      rw [div_mul_eq_mul_div, div_mul_eq_mul_div, h.balance S hS S' hS']
    rw [Finset.sum_congr rfl hb, ← Finset.mul_sum, h.sum_one S' hS', mul_one]
  · rw [M.qPhi_out φ hS']
    apply Finset.sum_eq_zero
    intro S hS
    rw [h.zero_out S hS S' hS', mul_zero]

theorem IsRevKernel.invariant_univ {M : ModelSpec} {φ : ℝ} {P : M.Kernel} (h : M.IsRevKernel φ P)
    (S' : Finset (Fin M.p)) : ∑ S, M.qPhi φ S * P S S' = M.qPhi φ S' := by
  rw [← M.sum_qPhi_mul_univ φ (fun S => P S S')]
  exact h.invariant S'

/-- Invariance in functional form, summing over all subsets. -/
theorem IsRevKernel.funInvariant {M : ModelSpec} {φ : ℝ} {P : M.Kernel} (h : M.IsRevKernel φ P)
    (g : Finset (Fin M.p) → ℝ) :
    ∑ x, M.qPhi φ x * ∑ y, P x y * g y = ∑ x, M.qPhi φ x * g x := by
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro y _
  rw [← h.invariant_univ y, Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro x _
  ring

/-! ### Gibbs `j` -/

/-- Gibbs `j`: move to `S ∪ {j}` with probability `o_j(S, φ)`, to `S \ {j}` otherwise. -/
def gibbsKer (M : ModelSpec) (φ : ℝ) (j : Fin M.p) : M.Kernel := fun S S' =>
  M.oProb φ S j * (if S' = insert j S then 1 else 0) +
    (1 - M.oProb φ S j) * (if S' = S.erase j then 1 else 0)

theorem gibbsKer_zero (M : ModelSpec) (φ : ℝ) (j : Fin M.p) {S S' : Finset (Fin M.p)}
    (h1 : S' ≠ insert j S) (h2 : S' ≠ S.erase j) : M.gibbsKer φ j S S' = 0 := by
  simp [gibbsKer, h1, h2]

theorem gibbs_balance_mem (M : ModelSpec) (φ : ℝ) (j : Fin M.p) {S S' : Finset (Fin M.p)}
    (hS : S ∈ M.Omega) (hS' : S' ∈ M.Omega) (hj : j ∈ S) :
    M.gammaPhi φ S * M.gibbsKer φ j S S' = M.gammaPhi φ S' * M.gibbsKer φ j S' S := by
  have hI : insert j S = S := Finset.insert_eq_of_mem hj
  by_cases hSS : S' = S
  · rw [hSS]
  by_cases hE : S' = S.erase j
  · -- the pair `{S, S \ {j}}`
    have hjS' : j ∉ S' := hE ▸ Finset.notMem_erase j S
    have hIS' : insert j S' = S := by rw [hE, Finset.insert_erase hj]
    have hES' : S'.erase j = S' := Finset.erase_eq_of_notMem hjS'
    have hv1 : M.gibbsKer φ j S S' = 1 - M.oProb φ S j := by
      simp [gibbsKer, hI, hE, hj]
    have hv2 : M.gibbsKer φ j S' S = M.oProb φ S j := by
      have hne : S ≠ S' := fun h => hSS h.symm
      simp only [gibbsKer, hIS', hES', hne, ↓reduceIte]
      rw [hE, M.oProb_erase]; ring
    rw [hv1, hv2]
    have hg := M.gammaPhi_pos φ hS
    have hg' := M.gammaPhi_pos φ hS'
    have ho : M.oProb φ S j = M.gammaPhi φ S / (M.gammaPhi φ S + M.gammaPhi φ S') := by
      rw [oProb, hI, ← hE]
    rw [ho]
    have hsum : M.gammaPhi φ S + M.gammaPhi φ S' ≠ 0 := by positivity
    field_simp
    ring
  · rw [M.gibbsKer_zero φ j (hI.symm ▸ hSS) hE]
    have h1 : S ≠ insert j S' := by
      intro h
      have hjS' : j ∉ S' := fun hj' => hSS (by rw [h, Finset.insert_eq_of_mem hj'])
      apply hE
      rw [h, Finset.erase_insert hjS']
    have h2 : S ≠ S'.erase j := fun h => Finset.notMem_erase j S' (h ▸ hj)
    rw [M.gibbsKer_zero φ j h1 h2, mul_zero, mul_zero]

theorem gibbsKer_rev (M : ModelSpec) (φ : ℝ) (j : Fin M.p) : M.IsRevKernel φ (M.gibbsKer φ j) where
  nonneg S S' := by
    unfold gibbsKer
    apply add_nonneg
    · exact mul_nonneg (M.oProb_nonneg φ S j) (by split_ifs <;> norm_num)
    · exact mul_nonneg (sub_nonneg.mpr (M.oProb_le_one φ S j)) (by split_ifs <;> norm_num)
  zero_out S hS S' hS' := by
    have h1 : S' ≠ S.erase j := fun h => hS' (h ▸ M.erase_mem_Omega hS j)
    by_cases h2 : S' = insert j S
    · subst h2
      unfold gibbsKer
      rw [M.oProb_of_not_mem_Omega φ hS']
      simp [h1]
    · exact M.gibbsKer_zero φ j h2 h1
  sum_univ S := by
    unfold gibbsKer
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, Finset.sum_ite_eq',
      Finset.sum_ite_eq']
    simp
  balance S hS S' hS' := by
    by_cases hj : j ∈ S
    · exact M.gibbs_balance_mem φ j hS hS' hj
    by_cases hj' : j ∈ S'
    · exact (M.gibbs_balance_mem φ j hS' hS hj').symm
    have hES : S.erase j = S := Finset.erase_eq_of_notMem hj
    have hES' : S'.erase j = S' := Finset.erase_eq_of_notMem hj'
    by_cases hSS : S' = S
    · rw [hSS]
    have a1 : S' ≠ insert j S := fun h => hj' (h ▸ Finset.mem_insert_self j S)
    have a2 : S' ≠ S.erase j := by rw [hES]; exact hSS
    have b1 : S ≠ insert j S' := fun h => hj (h ▸ Finset.mem_insert_self j S')
    have b2 : S ≠ S'.erase j := by rw [hES']; exact fun h => hSS h.symm
    rw [M.gibbsKer_zero φ j a1 a2, M.gibbsKer_zero φ j b1 b2, mul_zero, mul_zero]

/-! ### Mixture kernels (proposal + acceptance), used by the swaps and the independence step -/

/-- A kernel that stays with probability `stay S`, otherwise picks a choice `c` with probability
`ω S c`, proposes `mv S c` and accepts it with probability `acc S c` (staying otherwise). -/
def mixKer (M : ModelSpec) {C : Type*} [Fintype C] (stay : Finset (Fin M.p) → ℝ)
    (ω : Finset (Fin M.p) → C → ℝ) (mv : Finset (Fin M.p) → C → Finset (Fin M.p))
    (acc : Finset (Fin M.p) → C → ℝ) : M.Kernel := fun S S' =>
  stay S * (if S' = S then 1 else 0) +
    ∑ c, ω S c * (acc S c * (if S' = mv S c then 1 else 0) + (1 - acc S c) * (if S' = S then 1 else 0))

theorem mixKer_nonneg (M : ModelSpec) {C : Type*} [Fintype C] (stay : Finset (Fin M.p) → ℝ)
    (ω : Finset (Fin M.p) → C → ℝ) (mv : Finset (Fin M.p) → C → Finset (Fin M.p))
    (acc : Finset (Fin M.p) → C → ℝ) (hstay : ∀ S, 0 ≤ stay S) (hω : ∀ S c, 0 ≤ ω S c)
    (hacc0 : ∀ S c, 0 ≤ acc S c) (hacc1 : ∀ S c, acc S c ≤ 1) (S S' : Finset (Fin M.p)) :
    0 ≤ M.mixKer stay ω mv acc S S' := by
  unfold mixKer
  apply add_nonneg (mul_nonneg (hstay S) (by split_ifs <;> norm_num))
  apply Finset.sum_nonneg
  intro c _
  apply mul_nonneg (hω S c)
  apply add_nonneg
  · exact mul_nonneg (hacc0 S c) (by split_ifs <;> norm_num)
  · exact mul_nonneg (sub_nonneg.mpr (hacc1 S c)) (by split_ifs <;> norm_num)

theorem mixKer_sum_univ (M : ModelSpec) {C : Type*} [Fintype C] (stay : Finset (Fin M.p) → ℝ)
    (ω : Finset (Fin M.p) → C → ℝ) (mv : Finset (Fin M.p) → C → Finset (Fin M.p))
    (acc : Finset (Fin M.p) → C → ℝ) (S : Finset (Fin M.p)) :
    ∑ S', M.mixKer stay ω mv acc S S' = stay S + ∑ c, ω S c := by
  unfold mixKer
  rw [Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_comm, Finset.sum_ite_eq']
  simp only [Finset.mem_univ, ↓reduceIte, mul_one]
  congr 1
  apply Finset.sum_congr rfl
  intro c _
  rw [← Finset.mul_sum, Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum,
    Finset.sum_ite_eq', Finset.sum_ite_eq']
  simp only [Finset.mem_univ, ↓reduceIte]
  ring

theorem mixKer_off (M : ModelSpec) {C : Type*} [Fintype C] (stay : Finset (Fin M.p) → ℝ)
    (ω : Finset (Fin M.p) → C → ℝ) (mv : Finset (Fin M.p) → C → Finset (Fin M.p))
    (acc : Finset (Fin M.p) → C → ℝ) {S S' : Finset (Fin M.p)} (hne : S' ≠ S) :
    M.mixKer stay ω mv acc S S' = ∑ c, ω S c * acc S c * (if S' = mv S c then 1 else 0) := by
  unfold mixKer
  simp only [hne, ↓reduceIte, mul_zero, add_zero, zero_add]
  apply Finset.sum_congr rfl
  intro c _
  ring

theorem mixKer_zero_out (M : ModelSpec) {C : Type*} [Fintype C] (stay : Finset (Fin M.p) → ℝ)
    (ω : Finset (Fin M.p) → C → ℝ) (mv : Finset (Fin M.p) → C → Finset (Fin M.p))
    (acc : Finset (Fin M.p) → C → ℝ) (hmv : ∀ S ∈ M.Omega, ∀ c, ω S c ≠ 0 → mv S c ∈ M.Omega)
    {S S' : Finset (Fin M.p)} (hS : S ∈ M.Omega) (hS' : S' ∉ M.Omega) :
    M.mixKer stay ω mv acc S S' = 0 := by
  have hne : S' ≠ S := fun h => hS' (h ▸ hS)
  rw [M.mixKer_off stay ω mv acc hne]
  apply Finset.sum_eq_zero
  intro c _
  by_cases hc : ω S c = 0
  · rw [hc]; ring
  · have : S' ≠ mv S c := fun h => hS' (h ▸ hmv S hS c hc)
    rw [ite_eq_right this, mul_zero]

/-- Detailed balance of a mixture kernel from a termwise identity along an involution of the choices. -/
theorem mixKer_balance_of_equiv (M : ModelSpec) {C : Type*} [Fintype C]
    (stay : Finset (Fin M.p) → ℝ) (ω : Finset (Fin M.p) → C → ℝ)
    (mv : Finset (Fin M.p) → C → Finset (Fin M.p)) (acc : Finset (Fin M.p) → C → ℝ)
    (γ : Finset (Fin M.p) → ℝ) (e : C ≃ C) (S S' : Finset (Fin M.p))
    (hterm : ∀ c, γ S * (ω S c * acc S c * (if S' = mv S c then 1 else 0)) =
      γ S' * (ω S' (e c) * acc S' (e c) * (if S = mv S' (e c) then 1 else 0))) :
    γ S * M.mixKer stay ω mv acc S S' = γ S' * M.mixKer stay ω mv acc S' S := by
  by_cases hne : S' = S
  · rw [hne]
  rw [M.mixKer_off stay ω mv acc hne, M.mixKer_off stay ω mv acc (Ne.symm hne), Finset.mul_sum,
    Finset.mul_sum, Finset.sum_congr rfl (fun c _ => hterm c)]
  exact e.sum_comp (fun c => γ S' * (ω S' c * acc S' c * (if S = mv S' c then 1 else 0)))

theorem mixKer_rev (M : ModelSpec) (φ : ℝ) {C : Type*} [Fintype C] (stay : Finset (Fin M.p) → ℝ)
    (ω : Finset (Fin M.p) → C → ℝ) (mv : Finset (Fin M.p) → C → Finset (Fin M.p))
    (acc : Finset (Fin M.p) → C → ℝ) (hstay : ∀ S, 0 ≤ stay S) (hω : ∀ S c, 0 ≤ ω S c)
    (hacc0 : ∀ S c, 0 ≤ acc S c) (hacc1 : ∀ S c, acc S c ≤ 1)
    (hmass : ∀ S, stay S + ∑ c, ω S c = 1)
    (hmv : ∀ S ∈ M.Omega, ∀ c, ω S c ≠ 0 → mv S c ∈ M.Omega)
    (hbal : ∀ S ∈ M.Omega, ∀ S' ∈ M.Omega, M.gammaPhi φ S * M.mixKer stay ω mv acc S S' =
      M.gammaPhi φ S' * M.mixKer stay ω mv acc S' S) :
    M.IsRevKernel φ (M.mixKer stay ω mv acc) where
  nonneg := M.mixKer_nonneg stay ω mv acc hstay hω hacc0 hacc1
  zero_out S hS S' hS' := M.mixKer_zero_out stay ω mv acc hmv hS hS'
  sum_univ S := by rw [M.mixKer_sum_univ]; exact hmass S
  balance := hbal

/-- The Metropolis–Hastings identity `a (1 ∧ b/a) = b (1 ∧ a/b)` for `a, b > 0`. -/
theorem mh_sym (a b : ℝ) (ha : 0 < a) (hb : 0 < b) : a * min 1 (b / a) = b * min 1 (a / b) := by
  rw [mul_min_of_nonneg _ _ ha.le, mul_min_of_nonneg _ _ hb.le, mul_one, mul_one]
  have h1 : a * (b / a) = b := by field_simp
  have h2 : b * (a / b) = a := by field_simp
  rw [h1, h2, min_comm]

/-! ### Swaps -/

/-- `S' = S \ {j} ∪ {l}`. -/
def swapSet {p : ℕ} (S : Finset (Fin p)) (j l : Fin p) : Finset (Fin p) := insert l (S.erase j)

theorem swap_pair {p : ℕ} {S S' : Finset (Fin p)} {j l : Fin p} (hj : j ∈ S) (hl : l ∉ S)
    (h : S' = swapSet S j l) : l ∈ S' ∧ j ∉ S' ∧ S = swapSet S' l j := by
  subst h
  have hjl : j ≠ l := fun h => hl (h ▸ hj)
  have hlE : l ∉ S.erase j := fun h => hl (Finset.mem_of_mem_erase h)
  refine ⟨Finset.mem_insert_self _ _, ?_, ?_⟩
  · intro h
    rcases Finset.mem_insert.mp h with h | h
    · exact hjl h
    · exact Finset.notMem_erase j S h
  · unfold swapSet
    rw [Finset.erase_insert hlE, Finset.insert_erase hj]

theorem card_swapSet {p : ℕ} {S : Finset (Fin p)} {j l : Fin p} (hj : j ∈ S) (hl : l ∉ S) :
    (swapSet S j l).card = S.card := by
  have hlE : l ∉ S.erase j := fun h => hl (Finset.mem_of_mem_erase h)
  rw [swapSet, Finset.card_insert_of_notMem hlE, Finset.card_erase_of_mem hj]
  have := Finset.card_pos.mpr ⟨j, hj⟩
  omega

theorem swapSet_mem_Omega (M : ModelSpec) {S : Finset (Fin M.p)} {j l : Fin M.p} (hS : S ∈ M.Omega)
    (hj : j ∈ S) (hl : l ∉ S) : swapSet S j l ∈ M.Omega := by
  rw [mem_Omega] at *; rw [card_swapSet hj hl]; exact hS

theorem ind_term_zero {P Q : Prop} [Decidable P] [Decidable Q] (v a : ℝ) (h : ¬ (P ∧ Q)) :
    (if P then v else 0) * a * (if Q then (1 : ℝ) else 0) = 0 := by
  by_cases hP : P
  · have hQ : ¬ Q := fun hQ => h ⟨hP, hQ⟩
    rw [ite_eq_right hQ, mul_zero]
  · rw [ite_eq_right hP, zero_mul, zero_mul]

/-! #### Uniform swap -/

/-- Uniform swap: stay if `|S| ∈ {0, p}`. -/
def uswapStay (M : ModelSpec) (S : Finset (Fin M.p)) : ℝ :=
  if S.card = 0 ∨ S.card = M.p then 1 else 0

/-- Draw `j` uniformly in `S` and `l` uniformly outside `S`. -/
def uswapProp (M : ModelSpec) (S : Finset (Fin M.p)) (c : Fin M.p × Fin M.p) : ℝ :=
  if c.1 ∈ S ∧ c.2 ∉ S then 1 / ((S.card : ℝ) * ((M.p - S.card : ℕ) : ℝ)) else 0

/-- Accept `S' = S \ {j} ∪ {l}` with probability `1 ∧ γ_φ(S')/γ_φ(S)`. -/
def uswapAcc (M : ModelSpec) (φ : ℝ) (S : Finset (Fin M.p)) (c : Fin M.p × Fin M.p) : ℝ :=
  min 1 (M.gammaPhi φ (swapSet S c.1 c.2) / M.gammaPhi φ S)

/-- The uniform swap kernel (S3)(ii). -/
def uswapKer (M : ModelSpec) (φ : ℝ) : M.Kernel :=
  M.mixKer M.uswapStay M.uswapProp (fun S c => swapSet S c.1 c.2) (M.uswapAcc φ)

theorem uswap_mass (M : ModelSpec) (S : Finset (Fin M.p)) :
    M.uswapStay S + ∑ c, M.uswapProp S c = 1 := by
  have hfilter : Finset.univ.filter (fun c : Fin M.p × Fin M.p => c.1 ∈ S ∧ c.2 ∉ S) = S ×ˢ Sᶜ := by
    ext c; simp
  have hsum : ∑ c, M.uswapProp S c =
      ((S.card * (M.p - S.card) : ℕ) : ℝ) * (1 / ((S.card : ℝ) * ((M.p - S.card : ℕ) : ℝ))) := by
    unfold uswapProp
    rw [← Finset.sum_filter, hfilter, Finset.sum_const, Finset.card_product, Finset.card_compl,
      Fintype.card_fin, nsmul_eq_mul]
  rw [hsum, Nat.cast_mul]
  have hle : S.card ≤ M.p := by simpa using Finset.card_le_univ S
  unfold uswapStay
  by_cases h : S.card = 0 ∨ S.card = M.p
  · rw [ite_eq_left h]
    rcases h with h | h
    · rw [h]; simp
    · rw [h]; simp
  · rw [ite_eq_right h]
    simp only [not_or] at h
    have h1 : (S.card : ℝ) ≠ 0 := by exact_mod_cast h.1
    have h2 : ((M.p - S.card : ℕ) : ℝ) ≠ 0 := by exact_mod_cast (by omega : M.p - S.card ≠ 0)
    field_simp
    ring

theorem uswapKer_rev (M : ModelSpec) (φ : ℝ) : M.IsRevKernel φ (M.uswapKer φ) := by
  apply M.mixKer_rev
  · intro S; unfold uswapStay; split_ifs <;> norm_num
  · intro S c; unfold uswapProp; split_ifs
    · exact div_nonneg zero_le_one (mul_nonneg (Nat.cast_nonneg _) (Nat.cast_nonneg _))
    · exact le_rfl
  · intro S c
    exact le_min zero_le_one (div_nonneg (M.gammaPhi_nonneg φ _) (M.gammaPhi_nonneg φ _))
  · intro S c; exact min_le_left _ _
  · exact M.uswap_mass
  · intro S hS c hc
    have : c.1 ∈ S ∧ c.2 ∉ S := by
      by_contra h; exact hc (by rw [uswapProp, ite_eq_right h])
    exact M.swapSet_mem_Omega hS this.1 this.2
  · intro S hS S' hS'
    apply M.mixKer_balance_of_equiv _ _ _ _ _ (Equiv.prodComm (Fin M.p) (Fin M.p))
    rintro ⟨j, l⟩
    show M.gammaPhi φ S * (M.uswapProp S (j, l) * M.uswapAcc φ S (j, l) *
        (if S' = swapSet S j l then 1 else 0)) =
      M.gammaPhi φ S' * (M.uswapProp S' (l, j) * M.uswapAcc φ S' (l, j) *
        (if S = swapSet S' l j then 1 else 0))
    by_cases hA : (j ∈ S ∧ l ∉ S) ∧ S' = swapSet S j l
    · obtain ⟨⟨hj, hl⟩, hS'eq⟩ := hA
      obtain ⟨hl', hj', hSeq⟩ := swap_pair hj hl hS'eq
      have hcard : S'.card = S.card := by rw [hS'eq]; exact card_swapSet hj hl
      have v1 : M.uswapProp S (j, l) = 1 / ((S.card : ℝ) * ((M.p - S.card : ℕ) : ℝ)) := by
        rw [uswapProp]; exact ite_eq_left (show j ∈ S ∧ l ∉ S from ⟨hj, hl⟩)
      have v2 : M.uswapProp S' (l, j) = 1 / ((S'.card : ℝ) * ((M.p - S'.card : ℕ) : ℝ)) := by
        rw [uswapProp]; exact ite_eq_left (show l ∈ S' ∧ j ∉ S' from ⟨hl', hj'⟩)
      have a1 : M.uswapAcc φ S (j, l) = min 1 (M.gammaPhi φ S' / M.gammaPhi φ S) := by
        show min 1 (M.gammaPhi φ (swapSet S j l) / M.gammaPhi φ S) = _
        rw [← hS'eq]
      have a2 : M.uswapAcc φ S' (l, j) = min 1 (M.gammaPhi φ S / M.gammaPhi φ S') := by
        show min 1 (M.gammaPhi φ (swapSet S' l j) / M.gammaPhi φ S') = _
        rw [← hSeq]
      have i1 : (if S' = swapSet S j l then (1 : ℝ) else 0) = 1 := ite_eq_left hS'eq
      have i2 : (if S = swapSet S' l j then (1 : ℝ) else 0) = 1 := ite_eq_left hSeq
      rw [v1, v2, a1, a2, i1, i2, hcard]
      have key := mh_sym (M.gammaPhi φ S) (M.gammaPhi φ S') (M.gammaPhi_pos φ hS)
        (M.gammaPhi_pos φ hS')
      linear_combination (1 / ((S.card : ℝ) * ((M.p - S.card : ℕ) : ℝ))) * key
    · have hA' : ¬ ((l ∈ S' ∧ j ∉ S') ∧ S = swapSet S' l j) := by
        rintro ⟨⟨hl', hj'⟩, hSeq⟩
        obtain ⟨hj, hl, hS'eq⟩ := swap_pair hl' hj' hSeq
        exact hA ⟨⟨hj, hl⟩, hS'eq⟩
      have h1 : M.uswapProp S (j, l) * M.uswapAcc φ S (j, l) *
          (if S' = swapSet S j l then (1 : ℝ) else 0) = 0 := ind_term_zero _ _ hA
      have h2 : M.uswapProp S' (l, j) * M.uswapAcc φ S' (l, j) *
          (if S = swapSet S' l j then (1 : ℝ) else 0) = 0 := ind_term_zero _ _ hA'
      rw [h1, h2, mul_zero, mul_zero]

/-! #### Neighbour swap -/

/-- Neighbour swap: stay if `S = ∅`, or (after drawing `j` uniformly in `S`) if `N(j) \ S = ∅`. -/
def nswapStay (M : ModelSpec) (S : Finset (Fin M.p)) : ℝ :=
  (if S = ∅ then 1 else 0) + ∑ j ∈ S, if M.nbr j \ S = ∅ then 1 / (S.card : ℝ) else 0

/-- Draw `j` uniformly in `S`, then `l` uniformly in `N(j) \ S`. -/
def nswapProp (M : ModelSpec) (S : Finset (Fin M.p)) (c : Fin M.p × Fin M.p) : ℝ :=
  if c.1 ∈ S ∧ c.2 ∈ M.nbr c.1 \ S then 1 / ((S.card : ℝ) * ((M.nbr c.1 \ S).card : ℝ)) else 0

/-- Accept with probability `1 ∧ γ_φ(S')/γ_φ(S) · |N(j) \ S| / |N(l) \ S'|`. -/
def nswapAcc (M : ModelSpec) (φ : ℝ) (S : Finset (Fin M.p)) (c : Fin M.p × Fin M.p) : ℝ :=
  min 1 (M.gammaPhi φ (swapSet S c.1 c.2) / M.gammaPhi φ S *
    (((M.nbr c.1 \ S).card : ℝ) / ((M.nbr c.2 \ swapSet S c.1 c.2).card : ℝ)))

/-- The neighbour swap kernel (S3)(iii) (each of the `B` neighbour-swap steps). -/
def nswapKer (M : ModelSpec) (φ : ℝ) : M.Kernel :=
  M.mixKer M.nswapStay M.nswapProp (fun S c => swapSet S c.1 c.2) (M.nswapAcc φ)

theorem nswap_mass (M : ModelSpec) (S : Finset (Fin M.p)) :
    M.nswapStay S + ∑ c, M.nswapProp S c = 1 := by
  have hrow : ∀ j : Fin M.p, ∑ l, M.nswapProp S (j, l) =
      if j ∈ S then (if M.nbr j \ S = ∅ then 0 else 1 / (S.card : ℝ)) else 0 := by
    intro j
    by_cases hj : j ∈ S
    · rw [ite_eq_left hj]
      have hl : ∀ l, M.nswapProp S (j, l) =
          if l ∈ M.nbr j \ S then 1 / ((S.card : ℝ) * ((M.nbr j \ S).card : ℝ)) else 0 := by
        intro l
        unfold nswapProp
        by_cases hl : l ∈ M.nbr j \ S
        · rw [ite_eq_left ⟨hj, hl⟩, ite_eq_left hl]
        · rw [ite_eq_right (fun h => hl h.2), ite_eq_right hl]
      rw [Finset.sum_congr rfl (fun l _ => hl l), ← Finset.sum_filter, Finset.sum_const,
        nsmul_eq_mul, Finset.filter_mem_eq_inter, Finset.univ_inter]
      by_cases hA : M.nbr j \ S = ∅
      · rw [ite_eq_left hA, hA]; simp
      · rw [ite_eq_right hA]
        have hS0 : (S.card : ℝ) ≠ 0 := by exact_mod_cast (Finset.card_pos.mpr ⟨j, hj⟩).ne'
        have hA0 : ((M.nbr j \ S).card : ℝ) ≠ 0 := by
          exact_mod_cast (Finset.card_pos.mpr (Finset.nonempty_iff_ne_empty.mpr hA)).ne'
        field_simp
    · rw [ite_eq_right hj]
      apply Finset.sum_eq_zero
      intro l _
      unfold nswapProp
      exact ite_eq_right (fun h => hj h.1)
  rw [Fintype.sum_prod_type, Finset.sum_congr rfl (fun j _ => hrow j), Finset.sum_ite_mem,
    Finset.univ_inter]
  unfold nswapStay
  rw [add_assoc, ← Finset.sum_add_distrib]
  have hterm : ∀ j ∈ S, ((if M.nbr j \ S = ∅ then 1 / (S.card : ℝ) else 0) +
      if M.nbr j \ S = ∅ then 0 else 1 / (S.card : ℝ)) = 1 / (S.card : ℝ) := by
    intro j _; split_ifs <;> simp
  rw [Finset.sum_congr rfl hterm, Finset.sum_const, nsmul_eq_mul]
  by_cases hS : S = ∅
  · simp [hS]
  · rw [ite_eq_right hS]
    have : (S.card : ℝ) ≠ 0 := by
      exact_mod_cast (Finset.card_pos.mpr (Finset.nonempty_iff_ne_empty.mpr hS)).ne'
    field_simp
    ring

theorem nswap_pair (M : ModelSpec) {S S' : Finset (Fin M.p)} {j l : Fin M.p}
    (h : (j ∈ S ∧ l ∈ M.nbr j \ S) ∧ S' = swapSet S j l) :
    (l ∈ S' ∧ j ∈ M.nbr l \ S') ∧ S = swapSet S' l j := by
  obtain ⟨⟨hj, hl⟩, hS'⟩ := h
  rw [Finset.mem_sdiff] at hl
  obtain ⟨hl', hj', hS⟩ := swap_pair hj hl.2 hS'
  exact ⟨⟨hl', Finset.mem_sdiff.mpr ⟨(M.nbr_symm j l).mp hl.1, hj'⟩⟩, hS⟩

theorem nswapKer_rev (M : ModelSpec) (φ : ℝ) : M.IsRevKernel φ (M.nswapKer φ) := by
  apply M.mixKer_rev
  · intro S; unfold nswapStay
    apply add_nonneg (by split_ifs <;> norm_num)
    apply Finset.sum_nonneg; intro j _; split_ifs
    · exact div_nonneg zero_le_one (Nat.cast_nonneg _)
    · exact le_rfl
  · intro S c; unfold nswapProp; split_ifs
    · exact div_nonneg zero_le_one (mul_nonneg (Nat.cast_nonneg _) (Nat.cast_nonneg _))
    · exact le_rfl
  · intro S c
    exact le_min zero_le_one (mul_nonneg
      (div_nonneg (M.gammaPhi_nonneg φ _) (M.gammaPhi_nonneg φ _))
      (div_nonneg (Nat.cast_nonneg _) (Nat.cast_nonneg _)))
  · intro S c; exact min_le_left _ _
  · exact M.nswap_mass
  · intro S hS c hc
    have : c.1 ∈ S ∧ c.2 ∈ M.nbr c.1 \ S := by
      by_contra h; exact hc (by rw [nswapProp, ite_eq_right h])
    exact M.swapSet_mem_Omega hS this.1 (Finset.mem_sdiff.mp this.2).2
  · intro S hS S' hS'
    apply M.mixKer_balance_of_equiv _ _ _ _ _ (Equiv.prodComm (Fin M.p) (Fin M.p))
    rintro ⟨j, l⟩
    show M.gammaPhi φ S * (M.nswapProp S (j, l) * M.nswapAcc φ S (j, l) *
        (if S' = swapSet S j l then 1 else 0)) =
      M.gammaPhi φ S' * (M.nswapProp S' (l, j) * M.nswapAcc φ S' (l, j) *
        (if S = swapSet S' l j then 1 else 0))
    by_cases hA : (j ∈ S ∧ l ∈ M.nbr j \ S) ∧ S' = swapSet S j l
    · have hA' := M.nswap_pair hA
      obtain ⟨⟨hj, hl⟩, hS'eq⟩ := hA
      obtain ⟨⟨hl', hj'⟩, hSeq⟩ := hA'
      have hcard : S'.card = S.card := by
        rw [hS'eq]; exact card_swapSet hj (Finset.mem_sdiff.mp hl).2
      have v1 : M.nswapProp S (j, l) = 1 / ((S.card : ℝ) * ((M.nbr j \ S).card : ℝ)) := by
        rw [nswapProp]; exact ite_eq_left (show j ∈ S ∧ l ∈ M.nbr j \ S from ⟨hj, hl⟩)
      have v2 : M.nswapProp S' (l, j) = 1 / ((S'.card : ℝ) * ((M.nbr l \ S').card : ℝ)) := by
        rw [nswapProp]; exact ite_eq_left (show l ∈ S' ∧ j ∈ M.nbr l \ S' from ⟨hl', hj'⟩)
      have a1 : M.nswapAcc φ S (j, l) = min 1 (M.gammaPhi φ S' / M.gammaPhi φ S *
          (((M.nbr j \ S).card : ℝ) / ((M.nbr l \ S').card : ℝ))) := by
        show min 1 (M.gammaPhi φ (swapSet S j l) / M.gammaPhi φ S *
          (((M.nbr j \ S).card : ℝ) / ((M.nbr l \ swapSet S j l).card : ℝ))) = _
        rw [← hS'eq]
      have a2 : M.nswapAcc φ S' (l, j) = min 1 (M.gammaPhi φ S / M.gammaPhi φ S' *
          (((M.nbr l \ S').card : ℝ) / ((M.nbr j \ S).card : ℝ))) := by
        show min 1 (M.gammaPhi φ (swapSet S' l j) / M.gammaPhi φ S' *
          (((M.nbr l \ S').card : ℝ) / ((M.nbr j \ swapSet S' l j).card : ℝ))) = _
        rw [← hSeq]
      have i1 : (if S' = swapSet S j l then (1 : ℝ) else 0) = 1 := ite_eq_left hS'eq
      have i2 : (if S = swapSet S' l j then (1 : ℝ) else 0) = 1 := ite_eq_left hSeq
      rw [v1, v2, a1, a2, i1, i2, hcard]
      have hg := M.gammaPhi_pos φ hS
      have hg' := M.gammaPhi_pos φ hS'
      have hk : (0 : ℝ) < S.card := by exact_mod_cast Finset.card_pos.mpr ⟨j, hj⟩
      have ha : (0 : ℝ) < (M.nbr j \ S).card := by exact_mod_cast Finset.card_pos.mpr ⟨l, hl⟩
      have hb : (0 : ℝ) < (M.nbr l \ S').card := by exact_mod_cast Finset.card_pos.mpr ⟨j, hj'⟩
      set g := M.gammaPhi φ S
      set g' := M.gammaPhi φ S'
      set k : ℝ := (S.card : ℝ)
      set a : ℝ := ((M.nbr j \ S).card : ℝ)
      set b : ℝ := ((M.nbr l \ S').card : ℝ)
      have hA0 : 0 < g / (k * a) := div_pos hg (mul_pos hk ha)
      have hB0 : 0 < g' / (k * b) := div_pos hg' (mul_pos hk hb)
      have key := mh_sym (g / (k * a)) (g' / (k * b)) hA0 hB0
      have hBA : g' / g * (a / b) = g' / (k * b) / (g / (k * a)) := by
        field_simp
      have hAB : g / g' * (b / a) = g / (k * a) / (g' / (k * b)) := by
        field_simp
      rw [hBA, hAB]
      have e1 : g * (1 / (k * a) * min 1 (g' / (k * b) / (g / (k * a))) * 1) =
          g / (k * a) * min 1 (g' / (k * b) / (g / (k * a))) := by ring
      have e2 : g' * (1 / (k * b) * min 1 (g / (k * a) / (g' / (k * b))) * 1) =
          g' / (k * b) * min 1 (g / (k * a) / (g' / (k * b))) := by ring
      rw [e1, e2, key]
    · have hA' : ¬ ((l ∈ S' ∧ j ∈ M.nbr l \ S') ∧ S = swapSet S' l j) := by
        intro h
        have := M.nswap_pair (S := S') (S' := S) h
        exact hA this
      have h1 : M.nswapProp S (j, l) * M.nswapAcc φ S (j, l) *
          (if S' = swapSet S j l then (1 : ℝ) else 0) = 0 := ind_term_zero _ _ hA
      have h2 : M.nswapProp S' (l, j) * M.nswapAcc φ S' (l, j) *
          (if S = swapSet S' l j then (1 : ℝ) else 0) = 0 := ind_term_zero _ _ hA'
      rw [h1, h2, mul_zero, mul_zero]

/-! ### Independence proposal -/

/-- Accept a `π_0`-draw `S''` with probability `1 ∧ e^{φ (d(S'') - d(S))}`. -/
def indepAcc (M : ModelSpec) (φ : ℝ) (S S'' : Finset (Fin M.p)) : ℝ :=
  min 1 (Real.exp (φ * (M.dFunc S'' - M.dFunc S)))

/-- The independence kernel (S3)(iv): propose `S'' ~ π_0`. -/
def indepKer (M : ModelSpec) (φ : ℝ) : M.Kernel :=
  M.mixKer (fun _ => 0) (fun _ S'' => M.pi0 S'') (fun _ S'' => S'') (M.indepAcc φ)

theorem exp_mul_min (a b : ℝ) : Real.exp a * min 1 (Real.exp (b - a)) = min (Real.exp a) (Real.exp b) := by
  rw [mul_min_of_nonneg _ _ (Real.exp_pos a).le, mul_one, ← Real.exp_add]
  congr 2; ring

theorem indepKer_off (M : ModelSpec) (φ : ℝ) {S S' : Finset (Fin M.p)} (hne : S' ≠ S) :
    M.indepKer φ S S' = M.pi0 S' * M.indepAcc φ S S' := by
  unfold indepKer
  rw [M.mixKer_off _ _ _ _ hne]
  simp only [mul_ite, mul_one, mul_zero]
  rw [Finset.sum_ite_eq]
  simp

theorem indepKer_rev (M : ModelSpec) (φ : ℝ) : M.IsRevKernel φ (M.indepKer φ) := by
  apply M.mixKer_rev
  · intro S; exact le_rfl
  · intro S c; exact M.pi0_nonneg c
  · intro S c; exact le_min zero_le_one (Real.exp_pos _).le
  · intro S c; exact min_le_left _ _
  · intro S; rw [zero_add]; exact M.sum_pi0
  · intro S _ c hc
    by_contra h; exact hc (by rw [pi0, ite_eq_right h])
  · intro S hS S' hS'
    by_cases hne : S' = S
    · rw [hne]
    rw [← indepKer, M.indepKer_off φ hne, M.indepKer_off φ (Ne.symm hne)]
    unfold gammaPhi pi0 indepAcc
    rw [ite_eq_left hS, ite_eq_left hS', ite_eq_left hS, ite_eq_left hS']
    have h1 : Real.exp (φ * M.dFunc S) * min 1 (Real.exp (φ * (M.dFunc S' - M.dFunc S))) =
        min (Real.exp (φ * M.dFunc S)) (Real.exp (φ * M.dFunc S')) := by
      rw [mul_sub]; exact exp_mul_min _ _
    have h2 : Real.exp (φ * M.dFunc S') * min 1 (Real.exp (φ * (M.dFunc S - M.dFunc S'))) =
        min (Real.exp (φ * M.dFunc S')) (Real.exp (φ * M.dFunc S)) := by
      rw [mul_sub]; exact exp_mul_min _ _
    calc M.gamma0 S * Real.exp (φ * M.dFunc S) *
          (M.gamma0 S' / M.Z0bar * min 1 (Real.exp (φ * (M.dFunc S' - M.dFunc S))))
        = M.gamma0 S * M.gamma0 S' / M.Z0bar *
          (Real.exp (φ * M.dFunc S) * min 1 (Real.exp (φ * (M.dFunc S' - M.dFunc S)))) := by ring
      _ = M.gamma0 S' * M.gamma0 S / M.Z0bar *
          (Real.exp (φ * M.dFunc S') * min 1 (Real.exp (φ * (M.dFunc S - M.dFunc S')))) := by
          rw [h1, h2, min_comm, mul_comm (M.gamma0 S)]
      _ = M.gamma0 S' * Real.exp (φ * M.dFunc S') *
          (M.gamma0 S / M.Z0bar * min 1 (Real.exp (φ * (M.dFunc S - M.dFunc S')))) := by ring

end ModelSpec

/-! ### Step labels and orders -/

/-- The labels of the `m_* = p + B + 2` steps of a round. -/
inductive StepLabel (p B : ℕ) where
  | gibbs (j : Fin p)
  | uswap
  | nswap (b : Fin B)
  | indep
  deriving DecidableEq

/-- `StepLabel p B ≃ Fin p ⊕ Unit ⊕ Fin B ⊕ Unit`. -/
def StepLabel.equivSum (p B : ℕ) : StepLabel p B ≃ Fin p ⊕ (Unit ⊕ (Fin B ⊕ Unit)) where
  toFun
    | .gibbs j => Sum.inl j
    | .uswap => Sum.inr (Sum.inl ())
    | .nswap b => Sum.inr (Sum.inr (Sum.inl b))
    | .indep => Sum.inr (Sum.inr (Sum.inr ()))
  invFun
    | Sum.inl j => .gibbs j
    | Sum.inr (Sum.inl _) => .uswap
    | Sum.inr (Sum.inr (Sum.inl b)) => .nswap b
    | Sum.inr (Sum.inr (Sum.inr _)) => .indep
  left_inv x := by cases x <;> rfl
  right_inv x := by rcases x with j | ⟨⟩ | b | ⟨⟩ <;> rfl

instance (p B : ℕ) : Fintype (StepLabel p B) := Fintype.ofEquiv _ (StepLabel.equivSum p B).symm

theorem card_StepLabel (p B : ℕ) : Fintype.card (StepLabel p B) = p + B + 2 := by
  rw [Fintype.card_congr (StepLabel.equivSum p B)]
  simp only [Fintype.card_sum, Fintype.card_fin, Fintype.card_unit]
  omega

/-! ### Generic chains of record kernels (used for the paths within a round and for the rounds) -/

/-- The probability of a sequence of records `recs 0, …, recs (n-1)` produced by the kernels
`Rs 0, …, Rs (n-1)`, started at `x`, each started at the end state of the previous record. -/
def chainProb {X R : Type*} (endS : R → X) : (n : ℕ) → (Fin n → X → R → ℝ) → X → (Fin n → R) → ℝ
  | 0, _, _, _ => 1
  | n + 1, Rs, x, recs =>
      Rs 0 x (recs 0) * chainProb endS n (fun s => Rs s.succ) (endS (recs 0)) (fun s => recs s.succ)

theorem sum_pi_fin_succ {R : Type*} [Fintype R] (n : ℕ) (F : (Fin (n + 1) → R) → ℝ) :
    ∑ recs, F recs = ∑ r, ∑ rest : Fin n → R, F (Fin.cons r rest) := by
  rw [← (Fin.consEquiv (fun _ => R)).sum_comp, Fintype.sum_prod_type]
  rfl

theorem chainProb_sum_one {X R : Type*} [Fintype R] (endS : R → X) :
    ∀ (n : ℕ) (Rs : Fin n → X → R → ℝ), (∀ s x, ∑ r, Rs s x r = 1) →
      ∀ x, ∑ recs, chainProb endS n Rs x recs = 1
  | 0, _, _, _ => by simp [chainProb]
  | n + 1, Rs, h, x => by
    rw [sum_pi_fin_succ]
    have hr : ∀ r, ∑ rest : Fin n → R, chainProb endS (n + 1) Rs x (Fin.cons r rest) = Rs 0 x r := by
      intro r
      simp only [chainProb, Fin.cons_zero, Fin.cons_succ]
      rw [← Finset.mul_sum, chainProb_sum_one endS n _ (fun s => h s.succ) (endS r), mul_one]
    rw [Finset.sum_congr rfl (fun r _ => hr r), h 0 x]

theorem chainProb_nonneg {X R : Type*} (endS : R → X) :
    ∀ (n : ℕ) (Rs : Fin n → X → R → ℝ), (∀ s x r, 0 ≤ Rs s x r) →
      ∀ x recs, 0 ≤ chainProb endS n Rs x recs
  | 0, _, _, _, _ => by simp [chainProb]
  | n + 1, Rs, h, x, recs => by
    simp only [chainProb]
    exact mul_nonneg (h 0 x _) (chainProb_nonneg endS n _ (fun s => h s.succ) _ _)

/-- **Stationary marginals of a chain of records.** If `x ~ π` and every kernel `Rs s` maps `π` to
`π` (through the end state of its record), then the record of step `s` has the law of a single
step of `Rs s` started from `π`. -/
theorem chainProb_marginal {X R : Type*} [Fintype X] [Fintype R] (endS : R → X) (π : X → ℝ) :
    ∀ (n : ℕ) (Rs : Fin n → X → R → ℝ), (∀ s x, ∑ r, Rs s x r = 1) →
      (∀ s (h : X → ℝ), ∑ x, π x * ∑ r, Rs s x r * h (endS r) = ∑ x, π x * h x) →
      ∀ (s : Fin n) (g : R → ℝ),
        ∑ x, π x * ∑ recs, chainProb endS n Rs x recs * g (recs s) =
          ∑ x, π x * ∑ r, Rs s x r * g r
  | 0, _, _, _, s, _ => s.elim0
  | n + 1, Rs, hsum, hinv, s, g => by
    have hexp : ∀ x, ∑ recs, chainProb endS (n + 1) Rs x recs * g (recs s) =
        ∑ r, Rs 0 x r * ∑ rest : Fin n → R,
          chainProb endS n (fun s => Rs s.succ) (endS r) rest *
            g ((Fin.cons r rest : Fin (n + 1) → R) s) := by
      intro x
      rw [sum_pi_fin_succ]
      apply Finset.sum_congr rfl
      intro r _
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro rest _
      simp only [chainProb, Fin.cons_zero, Fin.cons_succ]
      ring
    simp_rw [hexp]
    rcases Fin.eq_zero_or_eq_succ s with rfl | ⟨s', rfl⟩
    · simp only [Fin.cons_zero]
      apply Finset.sum_congr rfl
      intro x _
      congr 1
      apply Finset.sum_congr rfl
      intro r _
      rw [← Finset.sum_mul, chainProb_sum_one endS n _ (fun s => hsum s.succ), one_mul]
    · simp only [Fin.cons_succ]
      refine (hinv 0 (fun y => ∑ rest : Fin n → R,
        chainProb endS n (fun s => Rs s.succ) y rest * g (rest s'))).trans ?_
      exact chainProb_marginal endS π n (fun s => Rs s.succ) (fun s => hsum s.succ)
        (fun s => hinv s.succ) s' g

namespace ModelSpec

/-- The elementary step kernels, indexed by their labels. -/
def stepKer (M : ModelSpec) (φ : ℝ) : StepLabel M.p M.B → M.Kernel
  | .gibbs j => M.gibbsKer φ j
  | .uswap => M.uswapKer φ
  | .nswap _ => M.nswapKer φ
  | .indep => M.indepKer φ

/-- **Lemma 3.** Every elementary step is a Markov kernel on `Ω` (nonnegative, stays in `Ω`, rows
sum to one) satisfying detailed balance with respect to `γ_φ`. -/
theorem stepKer_rev (M : ModelSpec) (φ : ℝ) : ∀ ℓ, M.IsRevKernel φ (M.stepKer φ ℓ)
  | .gibbs j => M.gibbsKer_rev φ j
  | .uswap => M.uswapKer_rev φ
  | .nswap _ => M.nswapKer_rev φ
  | .indep => M.indepKer_rev φ

/-- **Lemma 3 (invariance of each step).** `q_φ P_ℓ = q_φ`. -/
theorem stepKer_invariant (M : ModelSpec) (φ : ℝ) (ℓ : StepLabel M.p M.B) (S' : Finset (Fin M.p)) :
    ∑ S ∈ M.Omega, M.qPhi φ S * M.stepKer φ ℓ S S' = M.qPhi φ S' :=
  (M.stepKer_rev φ ℓ).invariant S'

/-! ### Products of kernels and the random-order round kernel -/

def idKer (M : ModelSpec) : M.Kernel := fun S S' => if S' = S then 1 else 0

/-- `(P Q)(S, S'') = ∑_{S' ∈ Ω} P(S,S') Q(S',S'')`. -/
def compKer (M : ModelSpec) (P Q : M.Kernel) : M.Kernel := fun S S'' =>
  ∑ S' ∈ M.Omega, P S S' * Q S' S''

/-- `P_0 P_1 ⋯ P_{n-1}` (first `P_0`). -/
def compList (M : ModelSpec) : List M.Kernel → M.Kernel
  | [] => M.idKer
  | P :: Ps => M.compKer P (M.compList Ps)

/-- `q_φ` is invariant for `P`. -/
def IsInvariant (M : ModelSpec) (φ : ℝ) (P : M.Kernel) : Prop :=
  ∀ S', ∑ S ∈ M.Omega, M.qPhi φ S * P S S' = M.qPhi φ S'

/-- `P` is a Markov kernel on `Ω`. -/
def IsStochastic (M : ModelSpec) (P : M.Kernel) : Prop :=
  (∀ S S', 0 ≤ P S S') ∧ ∀ S ∈ M.Omega, ∑ S' ∈ M.Omega, P S S' = 1

theorem idKer_invariant (M : ModelSpec) (φ : ℝ) : M.IsInvariant φ M.idKer := by
  intro S'
  simp only [idKer, mul_ite, mul_one, mul_zero]
  rw [Finset.sum_ite_eq]
  split_ifs with h
  · rfl
  · rw [M.qPhi_out φ h]

theorem compKer_invariant (M : ModelSpec) (φ : ℝ) {P Q : M.Kernel} (hP : M.IsInvariant φ P)
    (hQ : M.IsInvariant φ Q) : M.IsInvariant φ (M.compKer P Q) := by
  intro S''
  simp only [compKer, Finset.mul_sum]
  rw [Finset.sum_comm, ← hQ S'']
  apply Finset.sum_congr rfl
  intro S' hS'
  rw [← hP S', Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro S _
  ring

theorem compList_invariant (M : ModelSpec) (φ : ℝ) :
    ∀ Ps : List M.Kernel, (∀ P ∈ Ps, M.IsInvariant φ P) → M.IsInvariant φ (M.compList Ps)
  | [], _ => M.idKer_invariant φ
  | P :: Ps, h => M.compKer_invariant φ (h P (List.mem_cons_self ..))
      (M.compList_invariant φ Ps (fun Q hQ => h Q (List.mem_cons_of_mem _ hQ)))

theorem idKer_stochastic (M : ModelSpec) : M.IsStochastic M.idKer := by
  refine ⟨fun S S' => by unfold idKer; split_ifs <;> norm_num, fun S hS => ?_⟩
  simp only [idKer]
  rw [Finset.sum_ite_eq', ite_eq_left hS]

theorem compKer_stochastic (M : ModelSpec) {P Q : M.Kernel} (hP : M.IsStochastic P)
    (hQ : M.IsStochastic Q) : M.IsStochastic (M.compKer P Q) := by
  refine ⟨fun S S'' => Finset.sum_nonneg (fun S' _ => mul_nonneg (hP.1 _ _) (hQ.1 _ _)),
    fun S hS => ?_⟩
  simp only [compKer]
  rw [Finset.sum_comm]
  rw [Finset.sum_congr rfl (fun S' hS' => by rw [← Finset.mul_sum, hQ.2 S' hS', mul_one])]
  exact hP.2 S hS

theorem compList_stochastic (M : ModelSpec) :
    ∀ Ps : List M.Kernel, (∀ P ∈ Ps, M.IsStochastic P) → M.IsStochastic (M.compList Ps)
  | [], _ => M.idKer_stochastic
  | P :: Ps, h => M.compKer_stochastic (h P (List.mem_cons_self ..))
      (M.compList_stochastic Ps (fun Q hQ => h Q (List.mem_cons_of_mem _ hQ)))

theorem IsRevKernel.isInvariant {M : ModelSpec} {φ : ℝ} {P : M.Kernel} (h : M.IsRevKernel φ P) :
    M.IsInvariant φ P := h.invariant

theorem IsRevKernel.isStochastic {M : ModelSpec} {φ : ℝ} {P : M.Kernel} (h : M.IsRevKernel φ P) :
    M.IsStochastic P := ⟨h.nonneg, h.sum_one⟩

/-- `m_* = p + B + 2`. -/
def mstar (M : ModelSpec) : ℕ := M.p + M.B + 2

/-- An order of a round: a bijection from the positions to the labels. -/
abbrev Order (M : ModelSpec) := Fin M.mstar ≃ StepLabel M.p M.B

theorem card_Order (M : ModelSpec) : Fintype.card M.Order = M.mstar.factorial := by
  have e : Fin M.mstar ≃ StepLabel M.p M.B :=
    (Fintype.equivFinOfCardEq (card_StepLabel M.p M.B)).symm
  rw [Fintype.card_equiv e, Fintype.card_fin]

theorem card_Order_ne_zero (M : ModelSpec) : (Fintype.card M.Order : ℝ) ≠ 0 := by
  rw [card_Order]; exact_mod_cast (Nat.factorial_pos _).ne'

/-- The kernel of a round with a fixed order: `P_{σ(0)} ⋯ P_{σ(m_*-1)}`. -/
def roundKer (M : ModelSpec) (φ : ℝ) (σ : M.Order) : M.Kernel :=
  M.compList (List.ofFn (fun k => M.stepKer φ (σ k)))

/-- The random-order round kernel `K_φ = (m_*!)⁻¹ ∑_σ P_{σ(0)} ⋯ P_{σ(m_*-1)}`. -/
def Kphi (M : ModelSpec) (φ : ℝ) : M.Kernel := fun S S' =>
  (Fintype.card M.Order : ℝ)⁻¹ * ∑ σ : M.Order, M.roundKer φ σ S S'

/-- **Lemma 3 (fixed-order composition).** `q_φ P_{σ(0)} ⋯ P_{σ(m_*-1)} = q_φ`. -/
theorem roundKer_invariant (M : ModelSpec) (φ : ℝ) (σ : M.Order) : M.IsInvariant φ (M.roundKer φ σ) := by
  apply M.compList_invariant
  intro P hP
  obtain ⟨k, rfl⟩ := List.mem_ofFn.mp hP
  exact (M.stepKer_rev φ (σ k)).isInvariant

theorem roundKer_stochastic (M : ModelSpec) (φ : ℝ) (σ : M.Order) :
    M.IsStochastic (M.roundKer φ σ) := by
  apply M.compList_stochastic
  intro P hP
  obtain ⟨k, rfl⟩ := List.mem_ofFn.mp hP
  exact (M.stepKer_rev φ (σ k)).isStochastic

/-- **Lemma 3 (random-order round kernel).** `q_φ K_φ = q_φ`. -/
theorem Kphi_invariant (M : ModelSpec) (φ : ℝ) : M.IsInvariant φ (M.Kphi φ) := by
  intro S'
  have h : ∀ σ : M.Order, ∑ S ∈ M.Omega, M.qPhi φ S * M.roundKer φ σ S S' = M.qPhi φ S' :=
    fun σ => M.roundKer_invariant φ σ S'
  calc ∑ S ∈ M.Omega, M.qPhi φ S * M.Kphi φ S S'
      = (Fintype.card M.Order : ℝ)⁻¹ *
          ∑ σ : M.Order, ∑ S ∈ M.Omega, M.qPhi φ S * M.roundKer φ σ S S' := by
        simp only [Kphi, Finset.mul_sum]
        rw [Finset.sum_comm]
        apply Finset.sum_congr rfl; intro σ _
        apply Finset.sum_congr rfl; intro S _
        ring
    _ = M.qPhi φ S' := by
        rw [Finset.sum_congr rfl (fun σ _ => h σ), Finset.sum_const, Finset.card_univ,
          nsmul_eq_mul, ← mul_assoc, inv_mul_cancel₀ M.card_Order_ne_zero, one_mul]

theorem Kphi_stochastic (M : ModelSpec) (φ : ℝ) : M.IsStochastic (M.Kphi φ) := by
  refine ⟨fun S S' => mul_nonneg (inv_nonneg.mpr (Nat.cast_nonneg _))
    (Finset.sum_nonneg (fun σ _ => (M.roundKer_stochastic φ σ).1 S S')), fun S hS => ?_⟩
  simp only [Kphi]
  rw [← Finset.mul_sum, Finset.sum_comm,
    Finset.sum_congr rfl (fun σ _ => (M.roundKer_stochastic φ σ).2 S hS), Finset.sum_const,
    Finset.card_univ, nsmul_eq_mul, mul_one, inv_mul_cancel₀ M.card_Order_ne_zero]

/-! ## Lemma 4: stationary rounds and the recording -/

/-- The probability of the path `x_0, …, x_{m_*}` of a round with order `σ` from `x`. -/
def pathProb (M : ModelSpec) (φ : ℝ) (σ : M.Order) (x : Finset (Fin M.p))
    (xs : Fin (M.mstar + 1) → Finset (Fin M.p)) : ℝ :=
  if xs 0 = x then chainProb id M.mstar (fun k => M.stepKer φ (σ k)) x (Fin.tail xs) else 0

/-- The record of a round: its order and its path `(σ, x_0, …, x_{m_*})`. -/
abbrev RoundRec (M : ModelSpec) := M.Order × (Fin (M.mstar + 1) → Finset (Fin M.p))

/-- The round record kernel `R_φ(x, ·)`: `σ` uniform (independent of `x`), then the path. -/
def Rker (M : ModelSpec) (φ : ℝ) (x : Finset (Fin M.p)) (ρ : M.RoundRec) : ℝ :=
  (Fintype.card M.Order : ℝ)⁻¹ * M.pathProb φ ρ.1 x ρ.2

/-- The end state `x_{m_*}` of a round record. -/
def recEnd (M : ModelSpec) (ρ : M.RoundRec) : Finset (Fin M.p) := ρ.2 (Fin.last M.mstar)

/-- The state entering the step with label `ℓ`: the path entry at position `σ⁻¹(ℓ)`. -/
def enter (M : ModelSpec) (ℓ : StepLabel M.p M.B) (ρ : M.RoundRec) : Finset (Fin M.p) :=
  ρ.2 (ρ.1.symm ℓ).castSucc

theorem sum_pathProb_mul (M : ModelSpec) (φ : ℝ) (σ : M.Order) (x : Finset (Fin M.p))
    (F : (Fin (M.mstar + 1) → Finset (Fin M.p)) → ℝ) :
    ∑ xs, M.pathProb φ σ x xs * F xs =
      ∑ rest, chainProb id M.mstar (fun k => M.stepKer φ (σ k)) x rest * F (Fin.cons x rest) := by
  rw [sum_pi_fin_succ, Finset.sum_eq_single x]
  · apply Finset.sum_congr rfl
    intro rest _
    simp [pathProb]
  · intro r _ hr
    apply Finset.sum_eq_zero
    intro rest _
    simp [pathProb, hr]
  · intro h; exact absurd (Finset.mem_univ x) h

theorem pathProb_sum_one (M : ModelSpec) (φ : ℝ) (σ : M.Order) (x : Finset (Fin M.p)) :
    ∑ xs, M.pathProb φ σ x xs = 1 := by
  have := M.sum_pathProb_mul φ σ x (fun _ => 1)
  simp only [mul_one] at this
  rw [this]
  exact chainProb_sum_one id M.mstar _ (fun s y => (M.stepKer_rev φ (σ s)).sum_univ y) x

/-- Within a round with fixed order `σ`, started from `q_φ`, every path entry has law `q_φ`. -/
theorem path_marginal (M : ModelSpec) (φ : ℝ) (σ : M.Order) (i : Fin (M.mstar + 1))
    (f : Finset (Fin M.p) → ℝ) :
    ∑ x, M.qPhi φ x * ∑ xs, M.pathProb φ σ x xs * f (xs i) = ∑ x, M.qPhi φ x * f x := by
  have h1 : ∀ x, ∑ xs, M.pathProb φ σ x xs * f (xs i) =
      ∑ rest, chainProb id M.mstar (fun k => M.stepKer φ (σ k)) x rest *
        f ((Fin.cons x rest : Fin (M.mstar + 1) → Finset (Fin M.p)) i) :=
    fun x => M.sum_pathProb_mul φ σ x (fun xs => f (xs i))
  simp_rw [h1]
  rcases Fin.eq_zero_or_eq_succ i with rfl | ⟨k, rfl⟩
  · simp only [Fin.cons_zero]
    apply Finset.sum_congr rfl
    intro x _
    rw [← Finset.sum_mul,
      chainProb_sum_one id M.mstar _ (fun s y => (M.stepKer_rev φ (σ s)).sum_univ y) x, one_mul]
  · simp only [Fin.cons_succ]
    refine (chainProb_marginal id (M.qPhi φ) M.mstar (fun k => M.stepKer φ (σ k))
      (fun s y => (M.stepKer_rev φ (σ s)).sum_univ y)
      (fun s h => (M.stepKer_rev φ (σ s)).funInvariant h) k f).trans ?_
    exact (M.stepKer_rev φ (σ k)).funInvariant f

/-- A round started from `q_φ`: for any position `idx σ` chosen as a function of the order, the
path entry at that position has law `q_φ` (the order is independent of the start). -/
theorem round_marginal (M : ModelSpec) (φ : ℝ) (idx : M.Order → Fin (M.mstar + 1))
    (f : Finset (Fin M.p) → ℝ) :
    ∑ x, M.qPhi φ x * ∑ ρ : M.RoundRec, M.Rker φ x ρ * f (ρ.2 (idx ρ.1)) =
      ∑ x, M.qPhi φ x * f x := by
  have h1 : ∀ x, M.qPhi φ x * ∑ ρ : M.RoundRec, M.Rker φ x ρ * f (ρ.2 (idx ρ.1)) =
      ∑ σ : M.Order, (Fintype.card M.Order : ℝ)⁻¹ *
        (M.qPhi φ x * ∑ xs, M.pathProb φ σ x xs * f (xs (idx σ))) := by
    intro x
    rw [Fintype.sum_prod_type, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro σ _
    rw [Finset.mul_sum, Finset.mul_sum, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro xs _
    simp only [Rker]
    ring
  have h2 : ∀ σ : M.Order, ∑ x, M.qPhi φ x * ∑ xs, M.pathProb φ σ x xs * f (xs (idx σ)) =
      ∑ x, M.qPhi φ x * f x := fun σ => M.path_marginal φ σ (idx σ) f
  rw [Finset.sum_congr rfl (fun x _ => h1 x), Finset.sum_comm]
  rw [Finset.sum_congr rfl (fun σ _ => by rw [← Finset.mul_sum, h2 σ])]
  rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, ← mul_assoc,
    mul_inv_cancel₀ M.card_Order_ne_zero, one_mul]

theorem Rker_sum_one (M : ModelSpec) (φ : ℝ) (x : Finset (Fin M.p)) :
    ∑ ρ : M.RoundRec, M.Rker φ x ρ = 1 := by
  rw [Fintype.sum_prod_type]
  simp only [Rker]
  rw [Finset.sum_congr rfl (fun σ _ => by rw [← Finset.mul_sum, M.pathProb_sum_one φ σ x]),
    Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one,
    mul_inv_cancel₀ M.card_Order_ne_zero]

theorem Rker_nonneg (M : ModelSpec) (φ : ℝ) (x : Finset (Fin M.p)) (ρ : M.RoundRec) :
    0 ≤ M.Rker φ x ρ := by
  unfold Rker pathProb
  apply mul_nonneg (inv_nonneg.mpr (Nat.cast_nonneg _))
  split_ifs
  · exact chainProb_nonneg id M.mstar _ (fun s y r => (M.stepKer_rev φ (ρ.1 s)).nonneg y r) _ _
  · exact le_rfl

/-- The end state of a round started from `q_φ` has law `q_φ`. -/
theorem Rker_funInvariant (M : ModelSpec) (φ : ℝ) (h : Finset (Fin M.p) → ℝ) :
    ∑ x, M.qPhi φ x * ∑ ρ : M.RoundRec, M.Rker φ x ρ * h (M.recEnd ρ) = ∑ x, M.qPhi φ x * h x :=
  M.round_marginal φ (fun _ => Fin.last M.mstar) h

/-- The terminal record kernel `K_T(x, ·)`: `L + 5` successive rounds at temperature one. -/
def KT (M : ModelSpec) (L : ℕ) (x : Finset (Fin M.p)) (recs : Fin (L + 5) → M.RoundRec) : ℝ :=
  chainProb M.recEnd (L + 5) (fun _ => M.Rker 1) x recs

/-- `π̄ = π K_T` on the terminal records, with `π = q_1`. -/
def barPi (M : ModelSpec) (L : ℕ) (recs : Fin (L + 5) → M.RoundRec) : ℝ :=
  ∑ x ∈ M.Omega, M.qPhi 1 x * M.KT L x recs

/-- The posterior inclusion probability `PIP_j = π(j ∈ S)`. -/
def PIP (M : ModelSpec) (j : Fin M.p) : ℝ := ∑ S ∈ M.Omega with j ∈ S, M.qPhi 1 S

/-- The state entering the Gibbs-`j` step of measured round `u` (round index `L + 1 + u`). -/
def yState (M : ModelSpec) (L : ℕ) (u : Fin 4) (j : Fin M.p) (recs : Fin (L + 5) → M.RoundRec) :
    Finset (Fin M.p) :=
  M.enter (.gibbs j) (recs ⟨L + 1 + u, by have := u.isLt; omega⟩)

/-- `h_j = (1/4) ∑_u o_j(y_{u,j}, 1)`. -/
def hRec (M : ModelSpec) (L : ℕ) (j : Fin M.p) (recs : Fin (L + 5) → M.RoundRec) : ℝ :=
  (1 / 4 : ℝ) * ∑ u : Fin 4, M.oProb 1 (M.yState L u j recs) j

theorem barPi_nonneg (M : ModelSpec) (L : ℕ) (recs : Fin (L + 5) → M.RoundRec) :
    0 ≤ M.barPi L recs :=
  Finset.sum_nonneg (fun x _ => mul_nonneg (M.qPhi_nonneg 1 x)
    (chainProb_nonneg _ _ _ (fun _ y ρ => M.Rker_nonneg 1 y ρ) _ _))

/-- **Lemma 4(a).** Under `π̄`, for every round `s < L + 5` and every label `ℓ`, the state entering
the step with label `ℓ` has law `π`: `π̄(f(entering state)) = π(f)` for every `f`. -/
theorem lem4a (M : ModelSpec) (L : ℕ) (s : Fin (L + 5)) (ℓ : StepLabel M.p M.B)
    (f : Finset (Fin M.p) → ℝ) :
    ∑ recs : Fin (L + 5) → M.RoundRec, M.barPi L recs * f (M.enter ℓ (recs s)) =
      ∑ S ∈ M.Omega, M.qPhi 1 S * f S := by
  calc ∑ recs : Fin (L + 5) → M.RoundRec, M.barPi L recs * f (M.enter ℓ (recs s))
      = ∑ x, M.qPhi 1 x * ∑ recs : Fin (L + 5) → M.RoundRec,
          chainProb M.recEnd (L + 5) (fun _ => M.Rker 1) x recs * f (M.enter ℓ (recs s)) := by
        simp only [barPi, KT, Finset.sum_mul]
        rw [Finset.sum_comm, M.sum_Omega_eq_sum_univ]
        · apply Finset.sum_congr rfl
          intro x _
          rw [Finset.mul_sum]
          apply Finset.sum_congr rfl
          intro recs _
          ring
        · intro x hx
          apply Finset.sum_eq_zero
          intro recs _
          rw [M.qPhi_out 1 hx]; ring
    _ = ∑ x, M.qPhi 1 x * ∑ ρ : M.RoundRec, M.Rker 1 x ρ * f (M.enter ℓ ρ) :=
        chainProb_marginal M.recEnd (M.qPhi 1) (L + 5) (fun _ => M.Rker 1)
          (fun _ x => M.Rker_sum_one 1 x) (fun _ h => M.Rker_funInvariant 1 h) s
          (fun ρ => f (M.enter ℓ ρ))
    _ = ∑ x, M.qPhi 1 x * f x := M.round_marginal 1 (fun σ => (σ.symm ℓ).castSucc) f
    _ = ∑ S ∈ M.Omega, M.qPhi 1 S * f S := (M.sum_qPhi_mul_univ 1 f).symm

/-- **Lemma 4(a), law form.** `π̄(entering state = y) = π(y)` for every `y`. -/
theorem lem4a_law (M : ModelSpec) (L : ℕ) (s : Fin (L + 5)) (ℓ : StepLabel M.p M.B)
    (y : Finset (Fin M.p)) :
    ∑ recs : Fin (L + 5) → M.RoundRec,
      M.barPi L recs * (if M.enter ℓ (recs s) = y then 1 else 0) = M.qPhi 1 y := by
  rw [M.lem4a L s ℓ (fun S => if S = y then 1 else 0)]
  simp only [mul_ite, mul_one, mul_zero]
  rw [Finset.sum_ite_eq']
  split_ifs with h
  · rfl
  · rw [M.qPhi_out 1 h]

/-- `π̄` is a probability on the terminal records. -/
theorem barPi_sum_one (M : ModelSpec) (L : ℕ) :
    ∑ recs : Fin (L + 5) → M.RoundRec, M.barPi L recs = 1 := by
  have := M.lem4a L 0 .indep (fun _ => 1)
  simp only [mul_one] at this
  rw [this, M.sum_qPhi]

theorem gibbs_row_incl (M : ModelSpec) (φ : ℝ) (j : Fin M.p) {S : Finset (Fin M.p)}
    (_hS : S ∈ M.Omega) :
    ∑ S' ∈ M.Omega, M.gibbsKer φ j S S' * (if j ∈ S' then 1 else 0) = M.oProb φ S j := by
  have h1 : ∀ S', M.gibbsKer φ j S S' * (if j ∈ S' then 1 else 0) =
      M.oProb φ S j * (if S' = insert j S then 1 else 0) := by
    intro S'
    unfold gibbsKer
    by_cases hI : S' = insert j S
    · subst hI
      simp [insert_ne_erase]
    · by_cases hE : S' = S.erase j
      · subst hE
        simp [hI]
      · simp [hI, hE]
  rw [Finset.sum_congr rfl (fun S' _ => h1 S'), ← Finset.mul_sum, Finset.sum_ite_eq']
  by_cases hI : insert j S ∈ M.Omega
  · rw [ite_eq_left hI, mul_one]
  · rw [ite_eq_right hI, mul_zero, M.oProb_of_not_mem_Omega φ hI]

/-- **Lemma 4(b).** `π(o_j(·, 1)) = PIP_j`. -/
theorem lem4b (M : ModelSpec) (j : Fin M.p) :
    ∑ S ∈ M.Omega, M.qPhi 1 S * M.oProb 1 S j = M.PIP j := by
  have hinv := (M.gibbsKer_rev 1 j).invariant
  unfold PIP
  rw [Finset.sum_filter]
  calc ∑ S ∈ M.Omega, M.qPhi 1 S * M.oProb 1 S j
      = ∑ S ∈ M.Omega, M.qPhi 1 S *
          ∑ S' ∈ M.Omega, M.gibbsKer 1 j S S' * (if j ∈ S' then 1 else 0) := by
        apply Finset.sum_congr rfl
        intro S hS
        rw [M.gibbs_row_incl 1 j hS]
    _ = ∑ S' ∈ M.Omega, (∑ S ∈ M.Omega, M.qPhi 1 S * M.gibbsKer 1 j S S') *
          (if j ∈ S' then 1 else 0) := by
        simp_rw [Finset.mul_sum, Finset.sum_mul]
        rw [Finset.sum_comm]
        apply Finset.sum_congr rfl; intro S' _
        apply Finset.sum_congr rfl; intro S _
        ring
    _ = ∑ S' ∈ M.Omega, M.qPhi 1 S' * (if j ∈ S' then 1 else 0) := by
        apply Finset.sum_congr rfl; intro S' _
        rw [hinv S']
    _ = ∑ S ∈ M.Omega, if j ∈ S then M.qPhi 1 S else 0 := by
        apply Finset.sum_congr rfl; intro S _
        split_ifs <;> simp

/-- **Lemma 4(c).** `π̄(h_j) = PIP_j`. -/
theorem lem4c (M : ModelSpec) (L : ℕ) (j : Fin M.p) :
    ∑ recs : Fin (L + 5) → M.RoundRec, M.barPi L recs * M.hRec L j recs = M.PIP j := by
  have hu : ∀ u : Fin 4, ∑ recs : Fin (L + 5) → M.RoundRec,
      M.barPi L recs * ((1 / 4 : ℝ) * M.oProb 1 (M.yState L u j recs) j) = (1 / 4 : ℝ) * M.PIP j := by
    intro u
    calc ∑ recs : Fin (L + 5) → M.RoundRec,
          M.barPi L recs * ((1 / 4 : ℝ) * M.oProb 1 (M.yState L u j recs) j)
        = ∑ S ∈ M.Omega, M.qPhi 1 S * ((1 / 4 : ℝ) * M.oProb 1 S j) :=
          M.lem4a L ⟨L + 1 + u, by have := u.isLt; omega⟩ (.gibbs j)
            (fun S => (1 / 4 : ℝ) * M.oProb 1 S j)
      _ = (1 / 4 : ℝ) * ∑ S ∈ M.Omega, M.qPhi 1 S * M.oProb 1 S j := by
          rw [Finset.mul_sum]
          apply Finset.sum_congr rfl; intro S _
          ring
      _ = (1 / 4 : ℝ) * M.PIP j := by rw [M.lem4b j]
  unfold hRec
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm, Finset.sum_congr rfl (fun u _ => hu u), Finset.sum_const, Finset.card_univ,
    Fintype.card_fin, nsmul_eq_mul]
  norm_num
  ring

end ModelSpec

end SmcBvs.Thm4.RevCore
