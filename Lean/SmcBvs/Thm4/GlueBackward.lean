import SmcBvs.Thm4.Structure
import SmcBvs.Thm4.StreamMachine
import SmcBvs.Thm4.Invariance

/-!
# Theorem 4, Wave 4: the backward sampler at the level of stream traces (GAP-1 to GAP-4)

Paper: `A6_thm4.tex`, Lemma `A6:lem0` (statement l.40–52, proof l.174–193), composed with Lemma 1
(l.201–250: every elementary draw is a finite stopped trace).

* GAP-1 `drawBackward_mem_Omega`: the backward sampler returns a model of `Omega D`, for every stream.
* GAP-2 `drawBlockSizesStep`, `drawSubsetsStep`, `drawBackwardStep`: the finite stopped traces of
  step (ii), step (iii) and of the whole sampler, built from `Structure.categoricalStep` by
  `bind`/`map`; `bwCongr` moves a trace structure to a pointwise equal machine (no casts).
* GAP-3 `drawBackward_answerMass`: the trace law of the returned model is `π₀` (Lemma 0). The proof is
  the paper's telescoping argument, by induction over the blocks:
  - step (iii) (`subsets_mean`): the subsets return `S` with mass `∏_b r(S ∩ C_b) / e_b(j_b)` when
    `|S ∩ C_b| = j_b` for every block;
  - step (ii) (`blockSizes_mean`): the ratios `e_b(j_b) F_{b-1}(s_{b-1}) / F_b(s_b)` telescope to
    `∏_b r(S ∩ C_b) / F_J(k)` on the unique size vector `j_b = |S ∩ C_b|`;
  - step (i): the size `k = |S|` has mass `w(k) F_J(k) / D_0`, and `w(|S|) ∏_b r(S ∩ C_b) / D_0 = π₀(S)`.
  Branches of mass zero are multiplied by zero, so the (interval) traces of their invalid tables never
  contribute; on branches of positive mass every table is a probability vector.
* GAP-4 `drawBackwardHyp`, `backwardLawHyp`: the two hypothesis packages of `Structure` and
  `StreamMachine`.

Everything is universe polymorphic in the universe `w` of the probability space of the streams.
-/

noncomputable section

set_option maxHeartbeats 1000000

open scoped BigOperators ENNReal

namespace SmcBvs.Thm4.Wave4

universe w

/-! ## 1. Trace structures for pointwise equal machines -/

/-- The same finite stopped traces, for a machine that agrees pointwise with the original one. -/
def bwCongr {β : Type} {f f' : ListCatCore.Machine β} (s : ListCatCore.StreamStep.{w} f)
    (h : ∀ u n, f' u n = f u n) : ListCatCore.StreamStep.{w} f' where
  Trace := s.Trace
  finite := s.finite
  choose := s.choose
  answer := s.answer
  reads := s.reads
  mass := s.mass
  run_eq := fun u n => (h u n).trans (s.run_eq u n)
  local_eq := s.local_eq
  stopped := by
    intro Ω U n t
    exact s.stopped U n t
  law := by
    intro Ω _ P U hU n A hA t
    exact s.law P U hU n A hA t

theorem traceMean_bwCongr {β : Type} {f f' : ListCatCore.Machine β}
    (s : ListCatCore.StreamStep.{w} f) (h : ∀ u n, f' u n = f u n) (g : β → ℝ≥0∞) :
    Structure.traceMean (bwCongr s h) g = Structure.traceMean s g := rfl

/-! ## 2. The tables and the trace structures of the backward sampler (GAP-2) -/

/-- The table of step (i): size `k ≤ K` with probability `w(k) F_J(k) / D_0`. -/
def bwSizeTable {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) : List (ℕ × ℝ) :=
  (List.range (Kc D + 1)).map fun k => (k, wPrior (pret D) k * FTable D ss ss.J k / D0Table D ss)

/-- The table of step (ii) for the block `b` (0-based) and the remaining size `s`. -/
def bwBlockTable {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (b s : ℕ) : List (ℕ × ℝ) :=
  (List.range (min (blockN ss b).card s + 1)).map fun j =>
    (j, eBlock D ss b j * FTable D ss b (s - j) / FTable D ss (b + 1) s)

/-- The table of step (iii) for the block `b` and the size `j`. -/
def bwSubsetTable {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (b j : ℕ) :
    List (Finset (Fin p) × ℝ) :=
  ((blockN ss b).powersetCard j).toList.map fun U => (U, rRatio D U / eBlock D ss b j)

/-- **GAP-2.** The finite stopped traces of step (ii) of the backward sampler. -/
def drawBlockSizesStep {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) :
    ∀ b s : ℕ, ListCatCore.StreamStep.{w} (fun u i => drawBlockSizes D ss u b s i)
  | 0, _ => bwCongr (ListCatCore.StreamStep.pure.{w} (fun _ : ℕ => (0 : ℕ))) (fun _ _ => id rfl)
  | b + 1, s => bwCongr
      ((Structure.categoricalStep.{w} (bwBlockTable D ss b s)).bind fun oj =>
        (drawBlockSizesStep D ss b (s - oj.getD 0)).map fun rest =>
          Function.update rest b (oj.getD 0))
      (fun _ _ => id rfl)

/-- **GAP-2.** The finite stopped traces of step (iii) of the backward sampler. -/
def drawSubsetsStep {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (js : ℕ → ℕ) :
    ∀ bs : List ℕ, ListCatCore.StreamStep.{w} (fun u i => drawSubsets D ss u js bs i)
  | [] => bwCongr (ListCatCore.StreamStep.pure.{w} (∅ : Finset (Fin p))) (fun _ _ => id rfl)
  | b :: bs => bwCongr
      ((Structure.categoricalStep.{w} (bwSubsetTable D ss b (js b))).bind fun oU =>
        (drawSubsetsStep D ss js bs).map fun R => oU.getD ∅ ∪ R)
      (fun _ _ => id rfl)

/-- **GAP-2.** The finite stopped traces of the backward sampler `drawBackward`. -/
def drawBackwardStep {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) :
    ListCatCore.StreamStep.{w} (drawBackward D ss) :=
  bwCongr
    ((Structure.categoricalStep.{w} (bwSizeTable D ss)).bind fun ok =>
      (drawBlockSizesStep.{w} D ss ss.J (ok.getD 0)).bind fun js =>
        drawSubsetsStep.{w} D ss js (List.range ss.J))
    (fun _ _ => id rfl)

/-! ## 3. Unfolding the trace means of the three steps -/

private theorem tm_blockSizes_zero {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (s : ℕ)
    (G : (ℕ → ℕ) → ℝ≥0∞) :
    Structure.traceMean (drawBlockSizesStep.{w} D ss 0 s) G = G (fun _ => 0) := by
  refine (traceMean_bwCongr _ _ G).trans ?_
  exact Structure.traceMean_pure (fun _ : ℕ => (0 : ℕ)) G

private theorem tm_blockSizes_succ {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (b s : ℕ)
    (G : (ℕ → ℕ) → ℝ≥0∞) :
    Structure.traceMean (drawBlockSizesStep.{w} D ss (b + 1) s) G =
      Structure.traceMean (Structure.categoricalStep.{w} (bwBlockTable D ss b s)) (fun oj =>
        Structure.traceMean (drawBlockSizesStep.{w} D ss b (s - oj.getD 0))
          (fun rest => G (Function.update rest b (oj.getD 0)))) := by
  refine (traceMean_bwCongr _ _ G).trans ?_
  rw [Structure.traceMean_bind]
  simp only [Structure.traceMean_map]

private theorem tm_subsets_nil {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (js : ℕ → ℕ)
    (g : Finset (Fin p) → ℝ≥0∞) :
    Structure.traceMean (drawSubsetsStep.{w} D ss js []) g = g ∅ := by
  refine (traceMean_bwCongr _ _ g).trans ?_
  exact Structure.traceMean_pure (∅ : Finset (Fin p)) g

private theorem tm_subsets_cons {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (js : ℕ → ℕ)
    (b : ℕ) (bs : List ℕ) (g : Finset (Fin p) → ℝ≥0∞) :
    Structure.traceMean (drawSubsetsStep.{w} D ss js (b :: bs)) g =
      Structure.traceMean (Structure.categoricalStep.{w} (bwSubsetTable D ss b (js b))) (fun oU =>
        Structure.traceMean (drawSubsetsStep.{w} D ss js bs) (fun R => g (oU.getD ∅ ∪ R))) := by
  refine (traceMean_bwCongr _ _ g).trans ?_
  rw [Structure.traceMean_bind]
  simp only [Structure.traceMean_map]

private theorem tm_backward {n p : ℕ} (D : Data n p) (ss : SamplerSettings p)
    (g : Finset (Fin p) → ℝ≥0∞) :
    Structure.traceMean (drawBackwardStep.{w} D ss) g =
      Structure.traceMean (Structure.categoricalStep.{w} (bwSizeTable D ss)) (fun ok =>
        Structure.traceMean (drawBlockSizesStep.{w} D ss ss.J (ok.getD 0)) (fun js =>
          Structure.traceMean (drawSubsetsStep.{w} D ss js (List.range ss.J)) g)) := by
  refine (traceMean_bwCongr _ _ g).trans ?_
  rw [Structure.traceMean_bind]
  simp only [Structure.traceMean_bind]

private theorem answerMass_eq {α : Type} [DecidableEq α] {f : ListCatCore.Machine α}
    (s : ListCatCore.StreamStep.{w} f) (a : α) :
    Structure.answerMass s a = Structure.traceMean s (fun b => if b = a then 1 else 0) := by
  simp only [Structure.answerMass, Structure.traceMean]
  all_goals
    refine Finset.sum_congr rfl (fun t _ => ?_)
    by_cases h : s.answer t = a <;> simp [h]

/-! ## 4. Lists, sums and categorical means -/

private theorem sum_list_range {M : Type*} [AddCommMonoid M] (f : ℕ → M) (m : ℕ) :
    ((List.range m).map f).sum = ∑ j ∈ Finset.range m, f j := by
  induction m with
  | zero => simp
  | succ m ih =>
    show ((List.range (Nat.succ m)).map f).sum = ∑ j ∈ Finset.range (m + 1), f j
    rw [List.sum_range_succ, Finset.sum_range_succ, ih]

private theorem prod_list_range {M : Type*} [CommMonoid M] (f : ℕ → M) (m : ℕ) :
    ((List.range m).map f).prod = ∏ j ∈ Finset.range m, f j := by
  induction m with
  | zero => simp
  | succ m ih =>
    show ((List.range (Nat.succ m)).map f).prod = ∏ j ∈ Finset.range (m + 1), f j
    rw [List.prod_range_succ, Finset.prod_range_succ, ih]

/-- The trace mean of a categorical draw over `0, …, m-1` with a probability vector `wt`. -/
private theorem mean_range (m : ℕ) (hm : 0 < m) (wt : ℕ → ℝ) (hp : ∀ j, j < m → 0 ≤ wt j)
    (hs : ∑ j ∈ Finset.range m, wt j = 1) (g : Option ℕ → ℝ≥0∞) :
    Structure.traceMean (Structure.categoricalStep.{w} ((List.range m).map fun j => (j, wt j))) g =
      ∑ j ∈ Finset.range m, ENNReal.ofReal (wt j) * g (some j) := by
  have hne : (List.range m).map (fun j => (j, wt j)) ≠ [] := by
    intro h
    have h' := congrArg List.length h
    rw [List.length_map, List.length_range, List.length_nil] at h'
    omega
  have hp' : ∀ a ∈ (List.range m).map (fun j => (j, wt j)), 0 ≤ a.2 := by
    intro a ha
    obtain ⟨j, hj, rfl⟩ := List.mem_map.mp ha
    exact hp j (List.mem_range.mp hj)
  have hs' : (((List.range m).map fun j => (j, wt j)).map Prod.snd).sum = 1 := by
    rw [List.map_map]
    exact (sum_list_range _ m).trans hs
  rw [Structure.categorical_mean _ hne hp' hs', List.map_map]
  exact sum_list_range _ m

/-- The trace mean of a categorical draw over a finset `L` with a probability vector `wt`. -/
private theorem mean_finset {α : Type} (L : Finset α) (hL : L.Nonempty) (wt : α → ℝ)
    (hp : ∀ a ∈ L, 0 ≤ wt a) (hs : ∑ a ∈ L, wt a = 1) (g : Option α → ℝ≥0∞) :
    Structure.traceMean (Structure.categoricalStep.{w} (L.toList.map fun a => (a, wt a))) g =
      ∑ a ∈ L, ENNReal.ofReal (wt a) * g (some a) := by
  have hne : L.toList.map (fun a => (a, wt a)) ≠ [] := by
    intro h
    have h' := congrArg List.length h
    rw [List.length_map, Finset.length_toList, List.length_nil] at h'
    exact (Finset.card_pos.mpr hL).ne' h'
  have hp' : ∀ x ∈ L.toList.map (fun a => (a, wt a)), 0 ≤ x.2 := by
    intro x hx
    obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hx
    exact hp a (Finset.mem_toList.mp ha)
  have hs' : ((L.toList.map fun a => (a, wt a)).map Prod.snd).sum = 1 := by
    rw [List.map_map]
    exact (Finset.sum_map_toList L _).trans hs
  rw [Structure.categorical_mean _ hne hp' hs', List.map_map]
  exact Finset.sum_map_toList L _

/-! ## 5. Properties of the tables -/

private theorem FTable_nonneg' {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (b k : ℕ) : 0 ≤ FTable D ss b k := by
  rw [Invariance.FTable_eq_rev D hD ss]
  exact RevCore.ModelSpec.FTable_nonneg _ b k

private theorem eBlock_nonneg' {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (b j : ℕ) : 0 ≤ eBlock D ss b j := by
  rw [Invariance.eBlock_eq D hD ss b j]
  exact RevCore.ModelSpec.eBlock_nonneg _ b j

private theorem rRatio_pos' {n p : ℕ} (D : Data n p) (hD : ValidData D) (U : Finset (Fin p)) :
    0 < rRatio D U :=
  div_pos (Positive.mS_pos_of_valid D hD U) (Positive.mS_pos_of_valid D hD ∅)

private theorem FTable_zero' {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (k : ℕ) :
    FTable D ss 0 k = if k = 0 then 1 else 0 := rfl

private theorem FTable_succ' {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (b s : ℕ) :
    FTable D ss (b + 1) s = ∑ j ∈ Finset.range (s + 1), eBlock D ss b j * FTable D ss b (s - j) :=
  rfl

private theorem eBlock_zero_of_lt {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (b j : ℕ)
    (h : (blockN ss b).card < j) : eBlock D ss b j = 0 := by
  unfold eBlock
  have h0 : (blockN ss b).powersetCard j = ∅ := Finset.powersetCard_eq_empty.mpr h
  rw [h0, Finset.sum_empty, ite_self]

private theorem eBlock_eq_sum {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (b j : ℕ)
    (hj : j ≤ Kc D) : eBlock D ss b j = ∑ U ∈ (blockN ss b).powersetCard j, rRatio D U := by
  unfold eBlock
  exact ite_eq_left hj

private theorem le_Kc_of_eBlock_pos {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (b j : ℕ)
    (h : 0 < eBlock D ss b j) : j ≤ Kc D := by
  by_contra hj
  have h0 : eBlock D ss b j = 0 := by
    unfold eBlock
    exact ite_eq_right hj
  rw [h0] at h
  exact lt_irrefl 0 h

private theorem mem_blockN {p : ℕ} (ss : SamplerSettings p) (b : ℕ) (x : Fin p) :
    x ∈ blockN ss b ↔ (ss.blocks.blockOf x : ℕ) = b := by
  unfold blockN
  split_ifs with h
  · rw [BlockPartition.block, Finset.mem_filter]
    constructor
    · rintro ⟨_, he⟩
      exact congrArg Fin.val he
    · intro he
      exact ⟨Finset.mem_univ x, Fin.ext he⟩
  · constructor
    · intro hx
      exact absurd hx (Finset.notMem_empty x)
    · intro he
      exact (h (he ▸ (ss.blocks.blockOf x).isLt)).elim

private theorem mem_Omega_iff' {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (S : Finset (Fin p)) : S ∈ Omega D ↔ S.card ≤ Kc D :=
  (Invariance.mem_Omega_iff D hD ss S).trans (RevCore.ModelSpec.mem_Omega (Invariance.toModelSpec D hD ss) S)

/-! ## 6. GAP-1: the backward sampler returns a model of `Ω`, for every stream -/

private theorem getD_map_fst {α : Type} (x : Option (α × ℝ)) (outs : List (α × ℝ)) (d : α)
    (P : α → Prop) (hd : P d) (hP : ∀ o ∈ outs, P o.1) (hx : ∀ o, x = some o → o ∈ outs) :
    P ((x.map Prod.fst).getD d) := by
  cases x with
  | none => exact hd
  | some o => exact hP o (hx o rfl)

/-- The value of a categorical draw (with a default) is the default or a listed outcome. -/
private theorem catDraw_getD_prop {α : Type} (u : ℕ → ℝ) (outs : List (α × ℝ)) (idx : ℕ) (d : α)
    (P : α → Prop) (hd : P d) (hP : ∀ o ∈ outs, P o.1) :
    P ((SmcBvs.catDraw u outs idx).1.getD d) := by
  unfold SmcBvs.catDraw
  split_ifs with h
  · cases outs with
    | nil => exact hd
    | cons o os => exact hP o (List.mem_cons.mpr (Or.inl rfl))
  · exact getD_map_fst _ outs d P hd hP (fun o ho => List.mem_of_getElem? ho)

private theorem drawBlockSizes_succ_eq {n p : ℕ} (D : Data n p) (ss : SamplerSettings p)
    (u : ℕ → ℝ) (b s idx : ℕ) :
    drawBlockSizes D ss u (b + 1) s idx =
      (Function.update (drawBlockSizes D ss u b
          (s - (SmcBvs.catDraw u (bwBlockTable D ss b s) idx).1.getD 0)
          (SmcBvs.catDraw u (bwBlockTable D ss b s) idx).2).1 b
          ((SmcBvs.catDraw u (bwBlockTable D ss b s) idx).1.getD 0),
        (drawBlockSizes D ss u b (s - (SmcBvs.catDraw u (bwBlockTable D ss b s) idx).1.getD 0)
          (SmcBvs.catDraw u (bwBlockTable D ss b s) idx).2).2) := rfl

private theorem drawSubsets_nil_eq {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (u : ℕ → ℝ)
    (js : ℕ → ℕ) (idx : ℕ) : drawSubsets D ss u js [] idx = (∅, idx) := rfl

private theorem drawSubsets_cons_eq {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (u : ℕ → ℝ)
    (js : ℕ → ℕ) (b : ℕ) (bs : List ℕ) (idx : ℕ) :
    drawSubsets D ss u js (b :: bs) idx =
      ((SmcBvs.catDraw u (bwSubsetTable D ss b (js b)) idx).1.getD ∅ ∪
          (drawSubsets D ss u js bs (SmcBvs.catDraw u (bwSubsetTable D ss b (js b)) idx).2).1,
        (drawSubsets D ss u js bs (SmcBvs.catDraw u (bwSubsetTable D ss b (js b)) idx).2).2) := rfl

private theorem drawBackward_eq {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (u : ℕ → ℝ)
    (idx : ℕ) :
    drawBackward D ss u idx =
      drawSubsets D ss u
        (drawBlockSizes D ss u ss.J ((SmcBvs.catDraw u (bwSizeTable D ss) idx).1.getD 0)
          (SmcBvs.catDraw u (bwSizeTable D ss) idx).2).1 (List.range ss.J)
        (drawBlockSizes D ss u ss.J ((SmcBvs.catDraw u (bwSizeTable D ss) idx).1.getD 0)
          (SmcBvs.catDraw u (bwSizeTable D ss) idx).2).2 := rfl

private theorem sum_update_le (b s j : ℕ) (rest : ℕ → ℕ) (hj : j ≤ s)
    (h : ∑ i ∈ Finset.range b, rest i ≤ s - j) :
    ∑ i ∈ Finset.range (b + 1), Function.update rest b j i ≤ s := by
  have h2 : ∑ i ∈ Finset.range b, Function.update rest b j i = ∑ i ∈ Finset.range b, rest i :=
    Finset.sum_congr rfl (fun i hi =>
      Function.update_of_ne (Nat.ne_of_lt (Finset.mem_range.mp hi)) j rest)
  rw [Finset.sum_range_succ, Function.update_self, h2]
  omega

/-- Step (ii) distributes at most the size it is given. -/
private theorem blockSizes_sum_le {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (u : ℕ → ℝ) :
    ∀ b s idx, ∑ i ∈ Finset.range b, (drawBlockSizes D ss u b s idx).1 i ≤ s := by
  intro b
  induction b with
  | zero =>
    intro s idx
    rw [Finset.sum_range_zero]
    exact Nat.zero_le s
  | succ b ih =>
    intro s idx
    have hj : (SmcBvs.catDraw u (bwBlockTable D ss b s) idx).1.getD 0 ≤ s := by
      apply catDraw_getD_prop u (bwBlockTable D ss b s) idx 0 (fun j : ℕ => j ≤ s) (Nat.zero_le s)
      intro o ho
      unfold bwBlockTable at ho
      obtain ⟨j, hj, rfl⟩ := List.mem_map.mp ho
      have h1 := List.mem_range.mp hj
      have h2 := Nat.min_le_right (blockN ss b).card s
      show j ≤ s
      omega
    rw [drawBlockSizes_succ_eq]
    exact sum_update_le b s _ _ hj (ih _ _)

/-- Step (iii) returns at most `∑_b j_b` predictors. -/
private theorem subsets_card_le {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (u : ℕ → ℝ)
    (js : ℕ → ℕ) : ∀ (bs : List ℕ) (idx : ℕ),
    (drawSubsets D ss u js bs idx).1.card ≤ (bs.map js).sum := by
  intro bs
  induction bs with
  | nil =>
    intro idx
    rw [drawSubsets_nil_eq]
    simp
  | cons b bs ih =>
    intro idx
    have hU : ((SmcBvs.catDraw u (bwSubsetTable D ss b (js b)) idx).1.getD ∅).card ≤ js b := by
      apply catDraw_getD_prop u (bwSubsetTable D ss b (js b)) idx ∅
        (fun U : Finset (Fin p) => U.card ≤ js b)
      · show (∅ : Finset (Fin p)).card ≤ js b
        rw [Finset.card_empty]
        exact Nat.zero_le _
      · intro o ho
        unfold bwSubsetTable at ho
        obtain ⟨U, hU, rfl⟩ := List.mem_map.mp ho
        show U.card ≤ js b
        exact le_of_eq (Finset.mem_powersetCard.mp (Finset.mem_toList.mp hU)).2
    rw [drawSubsets_cons_eq, List.map_cons, List.sum_cons]
    exact le_trans (Finset.card_union_le _ _) (Nat.add_le_add hU (ih _))

/-- **GAP-1.** For every stream and cursor, the backward sampler returns a model of `Ω`. -/
theorem drawBackward_mem_Omega {n p : ℕ} (D : Data n p) (hD : ValidData D)
    (ss : SamplerSettings p) (u : ℕ → ℝ) (idx : ℕ) : (drawBackward D ss u idx).1 ∈ Omega D := by
  have hk : (SmcBvs.catDraw u (bwSizeTable D ss) idx).1.getD 0 ≤ Kc D := by
    apply catDraw_getD_prop u (bwSizeTable D ss) idx 0 (fun k : ℕ => k ≤ Kc D) (Nat.zero_le _)
    intro o ho
    unfold bwSizeTable at ho
    obtain ⟨k, hk, rfl⟩ := List.mem_map.mp ho
    have h1 := List.mem_range.mp hk
    show k ≤ Kc D
    omega
  rw [drawBackward_eq, mem_Omega_iff' D hD ss]
  refine le_trans (subsets_card_le D ss u _ _ _) ?_
  rw [sum_list_range]
  exact le_trans (blockSizes_sum_le D ss u _ _ _) hk

/-! ## 7. The block counts of a target model `T` -/

/-- `|T ∩ C_i|` (0-based block index). -/
private def nB {p : ℕ} (ss : SamplerSettings p) (T : Finset (Fin p)) (i : ℕ) : ℕ :=
  (T ∩ blockN ss i).card

/-- `∑_{i < b} |T ∩ C_i|`. -/
private def NB {p : ℕ} (ss : SamplerSettings p) (T : Finset (Fin p)) (b : ℕ) : ℕ :=
  ∑ i ∈ Finset.range b, nB ss T i

/-- `∏_{i < b} r(T ∩ C_i)`. -/
private def RB {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (T : Finset (Fin p)) (b : ℕ) : ℝ :=
  ∏ i ∈ Finset.range b, rRatio D (T ∩ blockN ss i)

/-- The mass of the subset draw of block `i` at size `j` that returns `T ∩ C_i`. -/
private def phiB {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (T : Finset (Fin p))
    (i j : ℕ) : ℝ≥0∞ :=
  if nB ss T i = j then ENNReal.ofReal (rRatio D (T ∩ blockN ss i) / eBlock D ss i j) else 0

private theorem NB_succ {p : ℕ} (ss : SamplerSettings p) (T : Finset (Fin p)) (b : ℕ) :
    NB ss T (b + 1) = NB ss T b + nB ss T b := by
  unfold NB
  exact Finset.sum_range_succ _ _

private theorem RB_succ {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (T : Finset (Fin p))
    (b : ℕ) : RB D ss T (b + 1) = RB D ss T b * rRatio D (T ∩ blockN ss b) := by
  unfold RB
  exact Finset.prod_range_succ _ _

private theorem RB_nonneg {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (T : Finset (Fin p)) (b : ℕ) : 0 ≤ RB D ss T b := by
  unfold RB
  exact Finset.prod_nonneg (fun i _ => (rRatio_pos' D hD _).le)

private theorem NB_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (T : Finset (Fin p)) (b : ℕ) :
    NB ss T b = (T ∩ (Invariance.toModelSpec D hD ss).prefixN b).card := by
  calc NB ss T b
      = ∑ i ∈ Finset.range b, (T ∩ (Invariance.toModelSpec D hD ss).blockN i).card := by
        unfold NB nB
        exact Finset.sum_congr rfl (fun i _ => by rw [Invariance.blockN_eq D hD ss i])
    _ = (T ∩ (Invariance.toModelSpec D hD ss).prefixN b).card :=
        RevCore.ModelSpec.sum_card_inter_blockN (Invariance.toModelSpec D hD ss) T b

private theorem NB_le {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (T : Finset (Fin p)) (b : ℕ) :
    NB ss T b ≤ (Finset.univ.filter fun i => (ss.blocks.blockOf i : ℕ) < b).card := by
  rw [NB_eq D hD ss T b]
  exact Finset.card_le_card Finset.inter_subset_right

private theorem NB_J {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (S : Finset (Fin p)) : NB ss S ss.J = S.card := by
  have h : S ∩ (Invariance.toModelSpec D hD ss).prefixN ss.J = S :=
    Finset.inter_eq_left.mpr (fun x _ =>
      Finset.mem_filter.mpr ⟨Finset.mem_univ x, (ss.blocks.blockOf x).isLt⟩)
  rw [NB_eq D hD ss S ss.J, h]

private theorem RB_J {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (S : Finset (Fin p)) : RB D ss S ss.J = (Invariance.toModelSpec D hD ss).blockProd S := by
  have h : ∀ i : ℕ, rRatio D (S ∩ blockN ss i) =
      (Invariance.toModelSpec D hD ss).r (S ∩ (Invariance.toModelSpec D hD ss).blockN i) := by
    intro i
    rw [← Invariance.blockN_eq D hD ss i]
    rfl
  unfold RB
  rw [Finset.prod_congr rfl (fun i _ => h i), RevCore.ModelSpec.blockProd,
    ← Fin.prod_univ_eq_prod_range]
  refine Finset.prod_congr rfl (fun b _ => ?_)
  exact congrArg (fun X => (Invariance.toModelSpec D hD ss).r (S ∩ X))
    (RevCore.ModelSpec.block_eq_blockN (Invariance.toModelSpec D hD ss) b).symm

private theorem real_id1 (a F Z W B : ℝ) (hF : F ≠ 0) :
    a * F / (Z * W) * (B / F) = a / W * B / Z := by
  have h : a * F / (Z * W) * (B / F) = F / F * (a / W * B / Z) := by ring
  rw [h, div_self hF, one_mul]

private theorem real_id2 (e F F' R r : ℝ) (he : e ≠ 0) (hF : F ≠ 0) :
    e * F / F' * (R / F) * (r / e) = R * r / F' := by
  have h : e * F / F' * (R / F) * (r / e) = e / e * (F / F) * (R * r / F') := by ring
  rw [h, div_self he, div_self hF, one_mul, one_mul]

/-! ## 8. Step (iii): the subsets -/

/-- Blocks are disjoint, so `A ∪ U` (with `U ⊆ C_b`, `A` outside the blocks `b :: bs`) is the part of
`T` outside the blocks `bs` iff `U = T ∩ C_b` and `A` is the part of `T` outside `b :: bs`. -/
private theorem key_union {p : ℕ} (ss : SamplerSettings p) (b : ℕ) (bs : List ℕ) (hb : b ∉ bs)
    (A U T : Finset (Fin p)) (hU : ∀ x ∈ U, (ss.blocks.blockOf x : ℕ) = b)
    (hA : ∀ x ∈ A, (ss.blocks.blockOf x : ℕ) ∉ b :: bs) :
    A ∪ U = T.filter (fun x => (ss.blocks.blockOf x : ℕ) ∉ bs) ↔
      (U = T ∩ blockN ss b ∧ A = T.filter (fun x => (ss.blocks.blockOf x : ℕ) ∉ b :: bs)) := by
  have hU' : ∀ x, x ∈ U → (ss.blocks.blockOf x : ℕ) = b := hU
  have hA' : ∀ x, x ∈ A →
      ¬((ss.blocks.blockOf x : ℕ) = b ∨ (ss.blocks.blockOf x : ℕ) ∈ bs) :=
    fun x hx => by simpa only [List.mem_cons] using hA x hx
  have hb' : ∀ x : Fin p, (ss.blocks.blockOf x : ℕ) = b → (ss.blocks.blockOf x : ℕ) ∉ bs :=
    fun x e => by
      rw [e]
      exact hb
  simp only [Finset.ext_iff, Finset.mem_union, Finset.mem_filter, Finset.mem_inter, mem_blockN,
    List.mem_cons]
  constructor
  · intro h
    refine ⟨fun x => ?_, fun x => ?_⟩
    · have h1 := h x
      have h2 := hU' x
      have h3 := hA' x
      have h4 := hb' x
      tauto
    · have h1 := h x
      have h2 := hU' x
      have h3 := hA' x
      have h4 := hb' x
      tauto
  · rintro ⟨h1, h2⟩ x
    have h5 := h1 x
    have h6 := h2 x
    have h7 := hU' x
    have h8 := hA' x
    have h9 := hb' x
    tauto

/-- **Step (iii).** For pairwise different blocks `bs` with valid size tables, the subsets united
with a set `A` outside these blocks equal `T` with mass `∏_{b ∈ bs} 1{|T ∩ C_b| = j_b} r(T ∩ C_b) / e_b(j_b)`
when `A` is the part of `T` outside these blocks, and with mass zero otherwise. -/
private theorem subsets_mean {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (js : ℕ → ℕ) (T : Finset (Fin p)) : ∀ bs : List ℕ, bs.Nodup →
    (∀ b ∈ bs, 0 < eBlock D ss b (js b)) → ∀ A : Finset (Fin p),
    (∀ x ∈ A, (ss.blocks.blockOf x : ℕ) ∉ bs) →
    Structure.traceMean (drawSubsetsStep.{w} D ss js bs)
        (fun R => if A ∪ R = T then (1 : ℝ≥0∞) else 0) =
      if A = T.filter (fun x => (ss.blocks.blockOf x : ℕ) ∉ bs) then
        (bs.map fun b => phiB D ss T b (js b)).prod else 0 := by
  intro bs
  induction bs with
  | nil =>
    intro _ _ A _
    have hf : T.filter (fun x => (ss.blocks.blockOf x : ℕ) ∉ ([] : List ℕ)) = T :=
      Finset.filter_true_of_mem (fun x _ => List.not_mem_nil)
    rw [tm_subsets_nil, Finset.union_empty, hf, List.map_nil, List.prod_nil]
  | cons b bs ih =>
    intro hnd he A hA
    have hb : b ∉ bs := (List.nodup_cons.mp hnd).1
    have hnd' : bs.Nodup := (List.nodup_cons.mp hnd).2
    have he' : ∀ b' ∈ bs, 0 < eBlock D ss b' (js b') :=
      fun b' hb' => he b' (List.mem_cons_of_mem b hb')
    have heb : 0 < eBlock D ss b (js b) := he b (List.mem_cons.mpr (Or.inl rfl))
    have hjK : js b ≤ Kc D := le_Kc_of_eBlock_pos D ss b (js b) heb
    have hsum : ∑ U ∈ (blockN ss b).powersetCard (js b), rRatio D U = eBlock D ss b (js b) :=
      (eBlock_eq_sum D ss b (js b) hjK).symm
    have hne : ((blockN ss b).powersetCard (js b)).Nonempty := by
      rcases Finset.eq_empty_or_nonempty ((blockN ss b).powersetCard (js b)) with h | h
      · rw [h, Finset.sum_empty] at hsum
        exact absurd hsum.symm heb.ne'
      · exact h
    have hp : ∀ U ∈ (blockN ss b).powersetCard (js b), 0 ≤ rRatio D U / eBlock D ss b (js b) :=
      fun U _ => div_nonneg (rRatio_pos' D hD U).le heb.le
    have hs : ∑ U ∈ (blockN ss b).powersetCard (js b), rRatio D U / eBlock D ss b (js b) = 1 := by
      rw [← Finset.sum_div, hsum, div_self heb.ne']
    have hphi : phiB D ss T b (js b) = if nB ss T b = js b then
        ENNReal.ofReal (rRatio D (T ∩ blockN ss b) / eBlock D ss b (js b)) else 0 := rfl
    have step : ∀ U ∈ (blockN ss b).powersetCard (js b),
        ENNReal.ofReal (rRatio D U / eBlock D ss b (js b)) *
          Structure.traceMean (drawSubsetsStep.{w} D ss js bs)
            (fun R => if A ∪ ((some U).getD ∅ ∪ R) = T then (1 : ℝ≥0∞) else 0) =
        if U = T ∩ blockN ss b then
          ENNReal.ofReal (rRatio D U / eBlock D ss b (js b)) *
            (if A = T.filter (fun x => (ss.blocks.blockOf x : ℕ) ∉ b :: bs) then
              (bs.map fun b' => phiB D ss T b' (js b')).prod else 0)
        else 0 := by
      intro U hU
      have hUb : ∀ x ∈ U, (ss.blocks.blockOf x : ℕ) = b := fun x hx =>
        (mem_blockN ss b x).mp ((Finset.mem_powersetCard.mp hU).1 hx)
      have hAU : ∀ x ∈ A ∪ U, (ss.blocks.blockOf x : ℕ) ∉ bs := by
        intro x hx
        rcases Finset.mem_union.mp hx with hx | hx
        · exact fun h => hA x hx (List.mem_cons_of_mem b h)
        · rw [hUb x hx]
          exact hb
      have htest : (fun R => if A ∪ ((some U).getD ∅ ∪ R) = T then (1 : ℝ≥0∞) else 0) =
          (fun R => if A ∪ U ∪ R = T then (1 : ℝ≥0∞) else 0) := by
        funext R
        rw [Option.getD_some, Finset.union_assoc]
      rw [htest, ih hnd' he' (A ∪ U) hAU]
      have key := key_union ss b bs hb A U T hUb hA
      by_cases h1 : U = T ∩ blockN ss b
      · by_cases h2 : A = T.filter (fun x => (ss.blocks.blockOf x : ℕ) ∉ b :: bs)
        · rw [ite_eq_left (key.mpr ⟨h1, h2⟩), ite_eq_left h1, ite_eq_left h2]
        · rw [ite_eq_right (fun h => h2 (key.mp h).2), ite_eq_left h1, ite_eq_right h2,
            mul_zero]
      · rw [ite_eq_right (fun h => h1 (key.mp h).1), ite_eq_right h1, mul_zero]
    calc Structure.traceMean (drawSubsetsStep.{w} D ss js (b :: bs))
          (fun R => if A ∪ R = T then (1 : ℝ≥0∞) else 0)
        = Structure.traceMean (Structure.categoricalStep.{w} (bwSubsetTable D ss b (js b)))
            (fun oU => Structure.traceMean (drawSubsetsStep.{w} D ss js bs)
              (fun R => if A ∪ (oU.getD ∅ ∪ R) = T then (1 : ℝ≥0∞) else 0)) :=
          tm_subsets_cons D ss js b bs _
      _ = ∑ U ∈ (blockN ss b).powersetCard (js b),
            ENNReal.ofReal (rRatio D U / eBlock D ss b (js b)) *
              Structure.traceMean (drawSubsetsStep.{w} D ss js bs)
                (fun R => if A ∪ ((some U).getD ∅ ∪ R) = T then (1 : ℝ≥0∞) else 0) :=
          mean_finset ((blockN ss b).powersetCard (js b)) hne
            (fun U => rRatio D U / eBlock D ss b (js b)) hp hs _
      _ = ∑ U ∈ (blockN ss b).powersetCard (js b),
            if U = T ∩ blockN ss b then
              ENNReal.ofReal (rRatio D U / eBlock D ss b (js b)) *
                (if A = T.filter (fun x => (ss.blocks.blockOf x : ℕ) ∉ b :: bs) then
                  (bs.map fun b' => phiB D ss T b' (js b')).prod else 0)
            else 0 := Finset.sum_congr rfl step
      _ = if T ∩ blockN ss b ∈ (blockN ss b).powersetCard (js b) then
            ENNReal.ofReal (rRatio D (T ∩ blockN ss b) / eBlock D ss b (js b)) *
              (if A = T.filter (fun x => (ss.blocks.blockOf x : ℕ) ∉ b :: bs) then
                (bs.map fun b' => phiB D ss T b' (js b')).prod else 0)
          else 0 := Finset.sum_ite_eq' _ _ _
      _ = if A = T.filter (fun x => (ss.blocks.blockOf x : ℕ) ∉ b :: bs) then
            ((b :: bs).map fun b' => phiB D ss T b' (js b')).prod else 0 := by
        rw [List.map_cons, List.prod_cons]
        by_cases hc : nB ss T b = js b
        · have hm : T ∩ blockN ss b ∈ (blockN ss b).powersetCard (js b) :=
            Finset.mem_powersetCard.mpr ⟨Finset.inter_subset_right, hc⟩
          rw [ite_eq_left hm, hphi, ite_eq_left hc]
          by_cases h2 : A = T.filter (fun x => (ss.blocks.blockOf x : ℕ) ∉ b :: bs)
          · rw [ite_eq_left h2, ite_eq_left h2]
          · rw [ite_eq_right h2, ite_eq_right h2, mul_zero]
        · have hm : T ∩ blockN ss b ∉ (blockN ss b).powersetCard (js b) :=
            fun h => hc (Finset.mem_powersetCard.mp h).2
          rw [ite_eq_right hm, hphi, ite_eq_right hc, zero_mul, ite_self]

/-! ## 9. Step (ii): the block sizes (the telescoping product) -/

/-- **Step (ii).** Let `G` be a test of the block sizes that, on valid size vectors of the blocks
`< b`, is the product of the subset masses times `H`. Starting from the remaining size `s` with
`F_b(s) > 0`, its trace mean is `1{s = ∑_{i<b} |T ∩ C_i|} ∏_{i<b} r(T ∩ C_i) / F_b(s) · H`. -/
private theorem blockSizes_mean {n p : ℕ} (D : Data n p) (hD : ValidData D)
    (ss : SamplerSettings p) (T : Finset (Fin p)) : ∀ b s : ℕ, s ≤ Kc D → 0 < FTable D ss b s →
    ∀ (G : (ℕ → ℕ) → ℝ≥0∞) (H : ℝ≥0∞),
    (∀ js : ℕ → ℕ, (∀ i < b, 0 < eBlock D ss i (js i)) →
      G js = (∏ i ∈ Finset.range b, phiB D ss T i (js i)) * H) →
    Structure.traceMean (drawBlockSizesStep.{w} D ss b s) G =
      if s = NB ss T b then ENNReal.ofReal (RB D ss T b / FTable D ss b s) * H else 0 := by
  intro b
  induction b with
  | zero =>
    intro s _ hF G H hG
    have hs : s = 0 := by
      by_contra h
      have h0 : FTable D ss 0 s = 0 := by
        rw [FTable_zero']
        exact ite_eq_right h
      rw [h0] at hF
      exact lt_irrefl 0 hF
    subst hs
    have hN : (0 : ℕ) = NB ss T 0 := by
      unfold NB
      rw [Finset.sum_range_zero]
    have hR : RB D ss T 0 = 1 := by
      unfold RB
      rw [Finset.prod_range_zero]
    have hF0 : FTable D ss 0 0 = 1 := by
      show (if (0 : ℕ) = 0 then (1 : ℝ) else 0) = 1
      exact ite_eq_left rfl
    rw [tm_blockSizes_zero, hG _ (fun i hi => absurd hi (Nat.not_lt_zero i)), ite_eq_left hN, hR,
      hF0, Finset.prod_range_zero, div_one, ENNReal.ofReal_one]
  | succ b ih =>
    intro s hs hF G H hG
    have hwnn : ∀ j, 0 ≤ eBlock D ss b j * FTable D ss b (s - j) / FTable D ss (b + 1) s :=
      fun j => div_nonneg (mul_nonneg (eBlock_nonneg' D hD ss b j)
        (FTable_nonneg' D hD ss b (s - j))) hF.le
    have hsum : ∑ j ∈ Finset.range (min (blockN ss b).card s + 1),
        eBlock D ss b j * FTable D ss b (s - j) / FTable D ss (b + 1) s = 1 := by
      rw [← Finset.sum_div]
      have hfull : ∑ j ∈ Finset.range (min (blockN ss b).card s + 1),
          eBlock D ss b j * FTable D ss b (s - j) = FTable D ss (b + 1) s := by
        rw [FTable_succ']
        apply Finset.sum_subset
        · intro j hj
          have h1 := Finset.mem_range.mp hj
          have h2 := Nat.min_le_right (blockN ss b).card s
          exact Finset.mem_range.mpr (by omega)
        · intro j hj hj'
          have h1 := Finset.mem_range.mp hj
          have h2 : ¬ j < min (blockN ss b).card s + 1 := fun h => hj' (Finset.mem_range.mpr h)
          have h3 : (blockN ss b).card < j := by
            rcases Nat.le_total (blockN ss b).card s with h | h
            · rw [Nat.min_eq_left h] at h2
              omega
            · rw [Nat.min_eq_right h] at h2
              omega
          rw [eBlock_zero_of_lt D ss b j h3, zero_mul]
      rw [hfull, div_self hF.ne']
    have step : ∀ j ∈ Finset.range (min (blockN ss b).card s + 1),
        ENNReal.ofReal (eBlock D ss b j * FTable D ss b (s - j) / FTable D ss (b + 1) s) *
          Structure.traceMean (drawBlockSizesStep.{w} D ss b (s - j))
            (fun rest => G (Function.update rest b j)) =
        ENNReal.ofReal (eBlock D ss b j * FTable D ss b (s - j) / FTable D ss (b + 1) s) *
          (if s = j + NB ss T b then
            ENNReal.ofReal (RB D ss T b / FTable D ss b (s - j)) * (phiB D ss T b j * H)
          else 0) := by
      intro j hj
      have hjs : j ≤ s := by
        have h1 := Finset.mem_range.mp hj
        have h2 := Nat.min_le_right (blockN ss b).card s
        omega
      rcases (hwnn j).lt_or_eq with hw | hw
      · have he : 0 < eBlock D ss b j := by
          rcases (eBlock_nonneg' D hD ss b j).lt_or_eq with h | h
          · exact h
          · rw [← h, zero_mul, zero_div] at hw
            exact absurd hw (lt_irrefl 0)
        have hFj : 0 < FTable D ss b (s - j) := by
          rcases (FTable_nonneg' D hD ss b (s - j)).lt_or_eq with h | h
          · exact h
          · rw [← h, mul_zero, zero_div] at hw
            exact absurd hw (lt_irrefl 0)
        have hG' : ∀ rest : ℕ → ℕ, (∀ i < b, 0 < eBlock D ss i (rest i)) →
            G (Function.update rest b j) =
              (∏ i ∈ Finset.range b, phiB D ss T i (rest i)) * (phiB D ss T b j * H) := by
          intro rest hrest
          have hupd : ∀ i < b + 1, 0 < eBlock D ss i (Function.update rest b j i) := by
            intro i hi
            by_cases hib : i < b
            · rw [Function.update_of_ne (Nat.ne_of_lt hib)]
              exact hrest i hib
            · have hi' : i = b := by omega
              rw [hi', Function.update_self]
              exact he
          have hprod : ∏ i ∈ Finset.range b, phiB D ss T i (Function.update rest b j i) =
              ∏ i ∈ Finset.range b, phiB D ss T i (rest i) :=
            Finset.prod_congr rfl (fun i hi => by
              rw [Function.update_of_ne (Nat.ne_of_lt (Finset.mem_range.mp hi))])
          rw [hG _ hupd, Finset.prod_range_succ, Function.update_self, hprod, mul_assoc]
        rw [ih (s - j) (le_trans (Nat.sub_le s j) hs) hFj _ _ hG']
        by_cases h : s = j + NB ss T b
        · have h' : s - j = NB ss T b := by omega
          rw [ite_eq_left h', ite_eq_left h]
        · have h' : ¬ s - j = NB ss T b := by omega
          rw [ite_eq_right h', ite_eq_right h]
      · rw [← hw, ENNReal.ofReal_zero, zero_mul, zero_mul]
    have h0 : ∀ j ∈ Finset.range (min (blockN ss b).card s + 1), j ≠ nB ss T b →
        ENNReal.ofReal (eBlock D ss b j * FTable D ss b (s - j) / FTable D ss (b + 1) s) *
          (if s = j + NB ss T b then
            ENNReal.ofReal (RB D ss T b / FTable D ss b (s - j)) * (phiB D ss T b j * H)
          else 0) = 0 := by
      intro j _ hj
      have hz : phiB D ss T b j = 0 := by
        unfold phiB
        exact ite_eq_right (Ne.symm hj)
      rw [hz, zero_mul, mul_zero, ite_self, mul_zero]
    have h1 : nB ss T b ∉ Finset.range (min (blockN ss b).card s + 1) →
        ENNReal.ofReal (eBlock D ss b (nB ss T b) * FTable D ss b (s - nB ss T b) /
            FTable D ss (b + 1) s) *
          (if s = nB ss T b + NB ss T b then
            ENNReal.ofReal (RB D ss T b / FTable D ss b (s - nB ss T b)) *
              (phiB D ss T b (nB ss T b) * H)
          else 0) = 0 := by
      intro hn
      have hc : nB ss T b ≤ (blockN ss b).card := Finset.card_le_card Finset.inter_subset_right
      have hns : ¬ s = nB ss T b + NB ss T b := by
        intro h
        apply hn
        apply Finset.mem_range.mpr
        have h2 : nB ss T b ≤ min (blockN ss b).card s := le_min hc (by omega)
        omega
      rw [ite_eq_right hns, mul_zero]
    rw [tm_blockSizes_succ, bwBlockTable,
      mean_range (min (blockN ss b).card s + 1) (Nat.succ_pos _)
        (fun j => eBlock D ss b j * FTable D ss b (s - j) / FTable D ss (b + 1) s)
        (fun j _ => hwnn j) hsum]
    simp only [Option.getD_some]
    rw [Finset.sum_congr rfl step, Finset.sum_eq_single (nB ss T b) h0 h1, NB_succ, RB_succ]
    by_cases hc : s = nB ss T b + NB ss T b
    · have hc' : s = NB ss T b + nB ss T b := by omega
      have hnK : nB ss T b ≤ Kc D := by omega
      have hNK : NB ss T b ≤ Kc D := by omega
      have he : 0 < eBlock D ss b (nB ss T b) :=
        Invariance.eBlock_pos D hD ss b (nB ss T b)
          (le_min (Finset.card_le_card Finset.inter_subset_right) hnK)
      have hsn : s - nB ss T b = NB ss T b := by omega
      have hFb : 0 < FTable D ss b (s - nB ss T b) := by
        rw [hsn]
        exact (Invariance.FTable_pos_iff D hD ss b (NB ss T b) hNK).mpr (NB_le D hD ss T b)
      have hphi : phiB D ss T b (nB ss T b) =
          ENNReal.ofReal (rRatio D (T ∩ blockN ss b) / eBlock D ss b (nB ss T b)) := by
        unfold phiB
        exact ite_eq_left rfl
      have hRF : 0 ≤ RB D ss T b / FTable D ss b (s - nB ss T b) :=
        div_nonneg (RB_nonneg D hD ss T b) hFb.le
      rw [ite_eq_left hc, ite_eq_left hc', hphi, ← mul_assoc, ← mul_assoc,
        ← ENNReal.ofReal_mul (hwnn (nB ss T b)),
        ← ENNReal.ofReal_mul (mul_nonneg (hwnn (nB ss T b)) hRF),
        real_id2 _ _ _ _ _ he.ne' hFb.ne']
    · have hc' : ¬ s = NB ss T b + nB ss T b := by omega
      rw [ite_eq_right hc, ite_eq_right hc', mul_zero]

/-! ## 10. GAP-3: Lemma 0 at the level of stream traces -/

/-- **GAP-3 (Lemma 0).** The trace law of the model returned by the backward sampler is `π₀`. -/
theorem drawBackward_answerMass {n p : ℕ} (D : Data n p) (hD : ValidData D)
    (ss : SamplerSettings p) (S : Finset (Fin p)) :
    Structure.answerMass (drawBackwardStep.{w} D ss) S = ENNReal.ofReal (pi0 D ss S) := by
  have hD0 := Invariance.D0_pos D hD ss
  have hwnn : ∀ k, k < Kc D + 1 → 0 ≤ wPrior (pret D) k * FTable D ss ss.J k / D0Table D ss :=
    fun k hk => div_nonneg (mul_nonneg (Invariance.wPrior_pos_of_le D hD k (by omega)).le
      (FTable_nonneg' D hD ss ss.J k)) hD0.le
  have hsK : ∑ k ∈ Finset.range (Kc D + 1),
      wPrior (pret D) k * FTable D ss ss.J k / D0Table D ss = 1 := by
    rw [← Finset.sum_div]
    exact div_self hD0.ne'
  have hsub : ∀ js : ℕ → ℕ, (∀ i < ss.J, 0 < eBlock D ss i (js i)) →
      Structure.traceMean (drawSubsetsStep.{w} D ss js (List.range ss.J))
          (fun R => if R = S then (1 : ℝ≥0∞) else 0) =
        (∏ i ∈ Finset.range ss.J, phiB D ss S i (js i)) * 1 := by
    intro js hjs
    have h := subsets_mean D hD ss js S (List.range ss.J) List.nodup_range
      (fun b hb => hjs b (List.mem_range.mp hb)) ∅ (fun x hx => absurd hx (Finset.notMem_empty x))
    have hf : S.filter (fun x => (ss.blocks.blockOf x : ℕ) ∉ List.range ss.J) = ∅ :=
      Finset.filter_false_of_mem (fun x _ hx => hx (List.mem_range.mpr (ss.blocks.blockOf x).isLt))
    have htest : (fun R => if R = S then (1 : ℝ≥0∞) else 0) =
        (fun R => if ∅ ∪ R = S then (1 : ℝ≥0∞) else 0) := by
      funext R
      rw [Finset.empty_union]
    rw [htest, h, hf, ite_eq_left rfl, prod_list_range, mul_one]
  have hstep : ∀ k ∈ Finset.range (Kc D + 1),
      ENNReal.ofReal (wPrior (pret D) k * FTable D ss ss.J k / D0Table D ss) *
        Structure.traceMean (drawBlockSizesStep.{w} D ss ss.J k)
          (fun js => Structure.traceMean (drawSubsetsStep.{w} D ss js (List.range ss.J))
            (fun R => if R = S then (1 : ℝ≥0∞) else 0)) =
      ENNReal.ofReal (wPrior (pret D) k * FTable D ss ss.J k / D0Table D ss) *
        (if k = S.card then ENNReal.ofReal (RB D ss S ss.J / FTable D ss ss.J k) else 0) := by
    intro k hk
    have hk' := Finset.mem_range.mp hk
    have hkK : k ≤ Kc D := by omega
    rcases (hwnn k hk').lt_or_eq with hw | hw
    · have hF : 0 < FTable D ss ss.J k := by
        rcases (FTable_nonneg' D hD ss ss.J k).lt_or_eq with h | h
        · exact h
        · rw [← h, mul_zero, zero_div] at hw
          exact absurd hw (lt_irrefl 0)
      rw [blockSizes_mean D hD ss S ss.J k hkK hF
        (fun js => Structure.traceMean (drawSubsetsStep.{w} D ss js (List.range ss.J))
          (fun R => if R = S then (1 : ℝ≥0∞) else 0)) 1 hsub, NB_J D hD ss S, mul_one]
    · rw [← hw, ENNReal.ofReal_zero, zero_mul, zero_mul]
  rw [answerMass_eq (drawBackwardStep.{w} D ss) S, tm_backward, bwSizeTable,
    mean_range (Kc D + 1) (Nat.succ_pos _)
      (fun k => wPrior (pret D) k * FTable D ss ss.J k / D0Table D ss) hwnn hsK]
  simp only [Option.getD_some]
  rw [Finset.sum_congr rfl hstep]
  by_cases hS : S.card ≤ Kc D
  · have hmem : S ∈ (Invariance.toModelSpec D hD ss).Omega :=
      (RevCore.ModelSpec.mem_Omega (Invariance.toModelSpec D hD ss) S).mpr hS
    have hFS : 0 < FTable D ss ss.J S.card :=
      (Invariance.FTable_pos_iff D hD ss ss.J S.card hS).mpr
        (Finset.card_le_card (fun x _ =>
          Finset.mem_filter.mpr ⟨Finset.mem_univ x, (ss.blocks.blockOf x).isLt⟩))
    have hreal : wPrior (pret D) S.card * FTable D ss ss.J S.card / D0Table D ss *
        (RB D ss S ss.J / FTable D ss ss.J S.card) = pi0 D ss S := by
      rw [Invariance.pi0_eq D hD ss S, RevCore.ModelSpec.pi0, ite_eq_left hmem,
        RevCore.ModelSpec.gamma0, RevCore.ModelSpec.varpi, RB_J D hD ss S,
        Invariance.D0_eq D hD ss, RevCore.ModelSpec.D0_eq]
      exact real_id1 _ _ _ _ _ hFS.ne'
    have h0 : ∀ k ∈ Finset.range (Kc D + 1), k ≠ S.card →
        ENNReal.ofReal (wPrior (pret D) k * FTable D ss ss.J k / D0Table D ss) *
          (if k = S.card then ENNReal.ofReal (RB D ss S ss.J / FTable D ss ss.J k) else 0) = 0 := by
      intro k _ hk
      rw [ite_eq_right hk, mul_zero]
    have h1 : S.card ∉ Finset.range (Kc D + 1) →
        ENNReal.ofReal (wPrior (pret D) S.card * FTable D ss ss.J S.card / D0Table D ss) *
          (if S.card = S.card then
            ENNReal.ofReal (RB D ss S ss.J / FTable D ss ss.J S.card) else 0) = 0 := by
      intro h
      exact absurd (Finset.mem_range.mpr (by omega)) h
    rw [Finset.sum_eq_single S.card h0 h1, ite_eq_left rfl,
      ← ENNReal.ofReal_mul (hwnn S.card (by omega)), hreal]
  · have hzero : ∀ k ∈ Finset.range (Kc D + 1),
        ENNReal.ofReal (wPrior (pret D) k * FTable D ss ss.J k / D0Table D ss) *
          (if k = S.card then ENNReal.ofReal (RB D ss S ss.J / FTable D ss ss.J k) else 0) = 0 := by
      intro k hk
      have hne : ¬ k = S.card := by
        have := Finset.mem_range.mp hk
        omega
      rw [ite_eq_right hne, mul_zero]
    have hpi : pi0 D ss S = 0 := by
      unfold pi0
      exact ite_eq_right (fun h => hS ((mem_Omega_iff' D hD ss S).mp h))
    rw [Finset.sum_eq_zero hzero, hpi, ENNReal.ofReal_zero]

/-! ## 11. GAP-4: the hypothesis packages -/

/-- **GAP-4.** The backward-sampler hypothesis of `Structure` (Lemma 0 with its denominators). -/
def drawBackwardHyp {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) :
    Structure.DrawBackwardHyp.{w} D ss where
  step := drawBackwardStep.{w} D ss
  law := fun x => drawBackward_answerMass.{w} D hD ss x
  support := fun u _ idx => drawBackward_mem_Omega D hD ss u idx
  size_denom := Invariance.D0_pos D hD ss
  block_denom := fun b k hk hb => (Invariance.FTable_pos_iff D hD ss b k hk).mpr hb
  subset_denom := fun b _ j hj => Invariance.eBlock_pos D hD ss b j hj

/-- **GAP-4.** The backward-sampler hypothesis of `StreamMachine`; its `mass` field is the unfolded
form of `drawBackward_answerMass`. -/
def backwardLawHyp {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) :
    StreamMachine.BackwardLawHyp.{w} D ss where
  drawBackward_mem_Omega := fun u i _ => Wave4.drawBackward_mem_Omega D hD ss u i
  step := drawBackwardStep.{w} D ss
  mass := by
    intro S
    rw [← drawBackward_answerMass.{w} D hD ss S]
    simp only [Structure.answerMass, Structure.traceMean]
    refine Finset.sum_congr rfl (fun t _ => ?_)
    by_cases ht : (drawBackwardStep.{w} D ss).answer t = S <;> simp [ht]

end SmcBvs.Thm4.Wave4
