import Mathlib

/-! Categorical draws, cursor-threaded composition and sampling without replacement. -/

noncomputable section

open MeasureTheory ProbabilityTheory Set
open scoped BigOperators ENNReal Function

namespace SmcBvs.Thm4.ListCatCore

/-- The index `y` (from `0`) of the first cumulative sum `C_{y+1} = p_0 + ⋯ + p_y` that exceeds `x`, so that
`C_y ≤ x < C_{y+1}` for `x ≥ 0`; the last index if there is none. -/
def catIndex (ps : List ℝ) (x : ℝ) : ℕ :=
  ((List.range ps.length).find? fun y => decide (x < (ps.take (y + 1)).sum)).getD (ps.length - 1)

/-- **(M2) Elementary categorical draw.** `outs` is the fixed list of outcomes with their stated probabilities. A draw
with at most one outcome reads no entry; otherwise it reads the first unread entry `u idx` of the island's stream,
advances the cursor and returns the outcome selected by the cumulative sums. Returns `(outcome, new cursor)`. -/
def catDraw {α : Type} (u : ℕ → ℝ) (outs : List (α × ℝ)) (idx : ℕ) : Option α × ℕ :=
  if outs.length ≤ 1 then (outs.head?.map Prod.fst, idx)
  else ((outs[catIndex (outs.map Prod.snd) (u idx)]?).map Prod.fst, idx + 1)

/-- Perform `f` on each element of a list in order, threading the stream cursor. -/
def seqMap {β α : Type} (f : β → ℕ → α × ℕ) : List β → ℕ → List α × ℕ
  | [], idx => ([], idx)
  | b :: bs, idx =>
    let r := f b idx
    let rs := seqMap f bs r.2
    (r.1 :: rs.1, rs.2)

/-- The order of a round: `m_* - 1` draws, position by position, each uniform among the labels not yet placed (the
last position has one outcome and reads no entry). -/
def drawOrder {m : ℕ} (u : ℕ → ℝ) (dflt : Fin m) : List (Fin m) → ℕ → ℕ → List (Fin m) × ℕ
  | _, 0, idx => ([], idx)
  | rem, f + 1, idx =>
    let r := catDraw u ((List.range rem.length).map fun y => (y, (1 : ℝ) / rem.length)) idx
    let y := r.1.getD 0
    let rest := drawOrder u dflt (rem.eraseIdx y) f r.2
    (rem.getD y dflt :: rest.1, rest.2)

/-- **(I2)/(M1)** `V` is an i.i.d. `U[0,1)` stream on the probability space `(Ω', P)`. -/
def IsIIDUniformStream {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (V : Ω' → ℕ → ℝ) : Prop :=
  (∀ i, Measurable fun ω => V ω i) ∧ iIndepFun (fun i ω => V ω i) P ∧
    ∀ i, P.map (fun ω => V ω i) = volume.restrict (Set.Ico (0 : ℝ) 1)


private theorem find_range_iff (p : ℕ → Bool) (n y : ℕ) :
    (List.range n).find? p = some y ↔ p y ∧ y < n ∧ ∀ j < y, p j = false := by
  simp [List.find?_eq_some_iff_getElem]

theorem catIndex_lt (ps : List ℝ) (hne : ps ≠ []) (x : ℝ) :
    catIndex ps x < ps.length := by
  unfold catIndex
  cases h : (List.range ps.length).find? (fun y => decide (x < (ps.take (y + 1)).sum)) with
  | none =>
    have := List.length_pos_iff.mpr hne
    simp only [Option.getD_none]
    omega
  | some y => simpa using List.mem_of_find?_eq_some h

private theorem prefix_mono (ps : List ℝ) (hp : ∀ p ∈ ps, 0 ≤ p) :
    Monotone fun n => (ps.take n).sum := by
  apply monotone_nat_of_le_succ
  intro n
  by_cases hn : n < ps.length
  · change (ps.take n).sum ≤ (ps.take (n+1)).sum
    rw [List.take_succ_eq_append_getElem hn, List.sum_append, List.sum_singleton]
    exact le_add_of_nonneg_right (hp _ (List.getElem_mem ..))
  · simp [List.take_of_length_le (show ps.length ≤ n by omega),
      List.take_of_length_le (show ps.length ≤ n+1 by omega)]

theorem catIndex_eq_iff (ps : List ℝ) (_hne : ps ≠ []) (hp : ∀ p ∈ ps, 0 ≤ p)
    (hs : ps.sum = 1) (x : ℝ) (hx : x ∈ Ico 0 1) (y : ℕ) (hy : y < ps.length) :
    catIndex ps x = y ↔ (ps.take y).sum ≤ x ∧ x < (ps.take (y+1)).sum := by
  let p := fun j => decide (x < (ps.take (j+1)).sum)
  have hn : ps.length - 1 + 1 = ps.length := by omega
  have hex : (List.range ps.length).find? p ≠ none := by
    intro h
    have := List.find?_eq_none.mp h (ps.length - 1) (List.mem_range.mpr (by omega))
    simp [p, hn, hs, hx.2] at this
  obtain ⟨k, hk⟩ := Option.ne_none_iff_exists'.mp hex
  have hidx : catIndex ps x = k := by
    change ((List.range ps.length).find? p).getD _ = k
    simp [hk]
  have hfirst := (find_range_iff p ps.length k).mp hk
  constructor
  · intro h
    obtain rfl := hidx.symm.trans h
    refine ⟨?_, of_decide_eq_true hfirst.1⟩
    cases k with
    | zero => simpa using hx.1
    | succ j => simpa [p] using hfirst.2.2 j (by omega)
  · rintro ⟨hl, hr⟩
    have h := (find_range_iff p ps.length y).mpr ⟨decide_eq_true hr, hy, fun j hj => by
      simp [p, (prefix_mono ps hp (show j+1 ≤ y by omega)).trans hl]⟩
    rw [hk] at h
    exact hidx.trans (Option.some.inj h)

theorem catDraw_cursor {α : Type} (u : ℕ → ℝ) (outs : List (α × ℝ)) (idx : ℕ) :
    (catDraw u outs idx).2 = idx + (if outs.length ≤ 1 then 0 else 1) := by
  unfold catDraw
  split <;> simp_all

theorem catDraw_index {α : Type} (u : ℕ → ℝ) (outs : List (α × ℝ)) (hne : outs ≠ [])
    (idx : ℕ) :
    (catDraw u outs idx).1 = some (outs[catIndex (outs.map Prod.snd) (u idx)]'(by simpa using catIndex_lt (outs.map Prod.snd) (by simpa using hne) (u idx))).1 := by

  have hk := catIndex_lt (outs.map Prod.snd) (by simpa using hne) (u idx)
  simp only [List.length_map] at hk
  unfold catDraw
  split <;> rename_i h
  · have hz : catIndex (outs.map Prod.snd) (u idx) = 0 := by omega
    cases outs with
    | nil => contradiction
    | cons a l => simp only [hz]; rfl
  · simp [List.getElem?_eq_getElem hk]

theorem catDraw_mem {α : Type} (u : ℕ → ℝ) (outs : List (α × ℝ)) (hne : outs ≠ [])
    (idx : ℕ) : ∃ a ∈ outs.map Prod.fst, (catDraw u outs idx).1 = some a := by
  rw [catDraw_index u outs hne]
  exact ⟨_, List.mem_map_of_mem (List.getElem_mem ..), rfl⟩

private def positions (n : ℕ) := (List.range n).map fun y => (y, (1 : ℝ) / n)

private theorem chosen_lt (u : ℕ → ℝ) (n idx : ℕ) (hn : 0 < n) :
    ((catDraw u (positions n) idx).1.getD 0) < n := by
  obtain ⟨a, ha, h⟩ := catDraw_mem u (positions n) (by simp [positions]; omega) idx
  simpa [h] using (show a < n by simpa [positions, List.map_map, Function.comp_def] using ha)

theorem drawOrder_perm_cursor {m : ℕ} (u : ℕ → ℝ) (dflt : Fin m)
    (rem : List (Fin m)) (f idx : ℕ) (hf : rem.length = f) :
    (drawOrder u dflt rem f idx).1.Perm rem ∧
      (drawOrder u dflt rem f idx).2 = idx + (f - 1) := by
  induction f generalizing rem idx with
  | zero => simp_all [drawOrder]
  | succ f ih =>
    let r := catDraw u (positions rem.length) idx
    let y := r.1.getD 0
    have hy : y < rem.length := chosen_lt u _ _ (by omega)
    obtain ⟨hp, hc⟩ := ih (rem.eraseIdx y) r.2 (by rw [List.length_eraseIdx_of_lt hy]; omega)
    change ((rem.getD y dflt :: _).Perm rem) ∧ (drawOrder u dflt (rem.eraseIdx y) f r.2).2 = _
    constructor
    · rw [List.getD_eq_getElem _ _ hy]
      exact (hp.cons _).trans (List.getElem_cons_eraseIdx_perm hy)
    · rw [hc]
      have hr := catDraw_cursor u (positions rem.length) idx
      change r.2 = _ at hr
      simp only [positions, List.length_map, List.length_range, hf] at hr
      split at hr <;> omega

theorem drawOrder_finRange {m : ℕ} (u : ℕ → ℝ) (dflt : Fin m) (idx : ℕ) :
    let r := drawOrder u dflt (List.finRange m) m idx
    r.1.length = m ∧ r.1.Nodup ∧ (Function.Bijective fun k : Fin m => r.1.getD k.val dflt)
      ∧ r.2 = idx + (m - 1) := by
  let r := drawOrder u dflt (List.finRange m) m idx
  obtain ⟨hp, hc⟩ := drawOrder_perm_cursor u dflt (List.finRange m) m idx (by simp)
  have hl : r.1.length = m := by simpa [r] using hp.length_eq
  have hd : r.1.Nodup := hp.nodup_iff.mpr (List.nodup_finRange _)
  refine ⟨hl, hd, Finite.injective_iff_bijective.mp ?_, hc⟩
  intro i j hij
  change r.1.getD i.val dflt = r.1.getD j.val dflt at hij
  rw [List.getD_eq_getElem _ _ (hl.symm ▸ i.isLt), List.getD_eq_getElem _ _ (hl.symm ▸ j.isLt)] at hij
  exact Fin.ext (hd.getElem_inj_iff.mp hij)


private theorem findD_measurable {Θ : Type*} [MeasurableSpace Θ]
    (p : Θ → ℕ → Bool) (hp : ∀ i, MeasurableSet {θ | p θ i = true})
    (l : List ℕ) (fallback : ℕ) : Measurable fun θ => (l.find? (p θ)).getD fallback := by
  induction l with
  | nil => exact measurable_const
  | cons i l ih =>
    convert Measurable.ite (p := fun θ => p θ i = true) (hp i) (measurable_const (a := i)) ih using 1
    funext θ
    by_cases h : p θ i = true <;> simp [h]
    exact fun θ => inferInstanceAs (Decidable (p θ i = true))

theorem measurable_catIndex {Θ : Type*} [MeasurableSpace Θ] (ps : Θ → List ℝ)
    (n : ℕ) (hn : ∀ θ, (ps θ).length = n)
    (hw : ∀ i, Measurable fun θ => (ps θ).getD i 0)
    (x : Θ → ℝ) (hx : Measurable x) : Measurable fun θ => catIndex (ps θ) (x θ) := by
  have hc (j : ℕ) : Measurable fun θ => ((ps θ).take j).sum := by
    induction j with
    | zero => simp
    | succ j ih =>
      convert ih.add (hw j) using 1
      funext θ
      change ((ps θ).take (j+1)).sum = ((ps θ).take j).sum + (ps θ).getD j 0
      rw [List.take_add_one, List.sum_append, List.getD_eq_getElem?_getD]
      cases (ps θ)[j]? <;> simp
  simp only [catIndex, hn]
  apply findD_measurable
  intro j
  simpa using measurableSet_lt hx (hc (j+1))

theorem measurable_catDraw {Θ α : Type} [MeasurableSpace Θ] [MeasurableSpace (Option α)]
    (outs : Θ → List (α × ℝ)) (labels : List α)
    (hl : ∀ θ, (outs θ).map Prod.fst = labels)
    (hw : ∀ i, Measurable fun θ => ((outs θ).map Prod.snd).getD i 0)
    (idx : ℕ) : Measurable fun z : Θ × (ℕ → ℝ) => catDraw z.2 (outs z.1) idx := by
  have hn (θ : Θ) : (outs θ).length = labels.length := by simpa using congrArg List.length (hl θ)
  have hk := measurable_catIndex (fun z : Θ × (ℕ → ℝ) => (outs z.1).map Prod.snd)
    labels.length (fun z => by simp [hn]) (fun i => (hw i).comp measurable_fst)
    (fun z => z.2 idx) ((measurable_pi_apply idx).comp measurable_snd)
  simp only [catDraw, hn, ← List.head?_map, ← List.getElem?_map, hl]
  split
  · exact measurable_const
  · exact ((Measurable.of_discrete (f := fun i : ℕ => labels[i]?)).comp hk).prodMk measurable_const

theorem measurable_foldl {Θ S β : Type*} [MeasurableSpace Θ] [MeasurableSpace S]
    (step : Θ → S → β → S) (hs : ∀ b, Measurable fun z : Θ × S => step z.1 z.2 b)
    (bs : List β) (init : Θ → S) (hi : Measurable init) :
    Measurable fun θ => bs.foldl (step θ) (init θ) := by
  induction bs generalizing init with
  | nil => exact hi
  | cons b bs ih => exact ih _ ((hs b).comp (measurable_id.prodMk hi))

theorem measurable_seqMap {Θ α β : Type} [MeasurableSpace Θ] [MeasurableSpace α]
    [MeasurableSpace (List α)] (hcons : Measurable fun z : α × List α => z.1 :: z.2)
    (step : Θ → β → ℕ → α × ℕ)
    (hs : ∀ b i, Measurable fun θ => step θ b i) (bs : List β)
    (idx : Θ → ℕ) (hi : Measurable idx) :
    Measurable fun θ => seqMap (step θ) bs (idx θ) := by
  induction bs generalizing idx with
  | nil => exact measurable_const.prodMk hi
  | cons b bs ih =>
    have h : Measurable fun θ => step θ b (idx θ) :=
      (measurable_from_prod_countable_left (f := fun z : Θ × ℕ => step z.1 b z.2) (hs b)).comp
        (measurable_id.prodMk hi)
    have htail := ih _ h.snd
    exact (hcons.comp (h.fst.prodMk htail.fst)).prodMk htail.snd

private abbrev unitLaw : Measure ℝ := volume.restrict (Ico (0 : ℝ) 1)

private theorem measure_index (ps : List ℝ) (hp : ∀ p ∈ ps, 0 ≤ p) (hs : ps.sum = 1)
    (i : Fin ps.length) : unitLaw {x | catIndex ps x = i.val} = ENNReal.ofReal ps[i.val] := by
  let C := fun j => (ps.take j).sum
  have hne : ps ≠ [] := by rintro rfl; simp at hs
  have hzero : 0 ≤ C i := by simpa [C] using prefix_mono ps hp (Nat.zero_le i.val)
  have hone : C (i.val+1) ≤ 1 := by
    simpa [C, hs] using prefix_mono ps hp (show i.val+1 ≤ ps.length from i.isLt)
  have he : {x | catIndex ps x = i.val} ∩ Ico (0 : ℝ) 1 = Ico (C i) (C (i.val+1)) := by
    ext x
    constructor
    · rintro ⟨h, hx⟩
      exact (catIndex_eq_iff ps hne hp hs x hx i i.isLt).mp h
    · intro hx
      have hu : x ∈ Ico (0 : ℝ) 1 := ⟨hzero.trans hx.1, hx.2.trans_le hone⟩
      exact ⟨(catIndex_eq_iff ps hne hp hs x hu i i.isLt).mpr hx, hu⟩
  rw [unitLaw, Measure.restrict_apply' measurableSet_Ico, he, Real.volume_Ico]
  simp [C]

theorem measure_catDraw {α : Type} [DecidableEq α] (outs : List (α × ℝ)) (hne : outs ≠ [])
    (hp : ∀ o ∈ outs, 0 ≤ o.2) (hs : (outs.map Prod.snd).sum = 1) (a : α) :
    (volume.restrict (Ico (0 : ℝ) 1)) {x | (catDraw (fun _ => x) outs 0).1 = some a} =
      ∑ i : Fin outs.length, if outs[i.val].1 = a then ENNReal.ofReal outs[i.val].2 else 0 := by
  classical
  let ps := outs.map Prod.snd
  let s : Finset (Fin outs.length) := Finset.univ.filter fun i => outs[i.val].1 = a
  let E := fun i : Fin outs.length => {x : ℝ | catIndex ps x = i.val}
  have hm : Measurable (catIndex ps) := measurable_catIndex (fun _ : ℝ => ps) ps.length
    (fun _ => rfl) (fun _ => measurable_const) id measurable_id
  have he : {x | (catDraw (fun _ => x) outs 0).1 = some a} = ⋃ i ∈ s, E i := by
    ext x
    simp only [mem_ofPred_eq, mem_iUnion, E, s, Finset.mem_filter, Finset.mem_univ, true_and]
    rw [catDraw_index _ outs hne]
    simp only [Option.some.injEq]
    constructor
    · intro h
      exact ⟨⟨catIndex ps x, by simpa [ps] using catIndex_lt ps (by simpa [ps] using hne) x⟩, h, rfl⟩
    · rintro ⟨i, hi, h⟩
      simpa only [show catIndex (outs.map Prod.snd) x = i.val from h] using hi
  rw [he, measure_biUnion_finset]
  · rw [← Finset.sum_filter]
    apply Finset.sum_congr rfl
    intro i _
    simpa [ps, E] using measure_index ps (List.forall_mem_map.mpr hp) hs
      (⟨i.val, by simp [ps]⟩ : Fin ps.length)
  · intro i _ j _ hij
    exact Set.disjoint_left.mpr fun _ hi hj => hij (Fin.ext (hi.symm.trans hj))
  · exact fun i _ => measurableSet_eq_fun hm measurable_const


/-- A history event at cursor `n` is the pullback of a Borel set of the first `n` entries. -/
def History {Ω : Type*} (U : Ω → ℕ → ℝ) (n : ℕ) (A : Set Ω) : Prop :=
  ∃ s : Set ((i : ↥(Finset.range n)) → ℝ), MeasurableSet s ∧
    A = (fun ω i => U ω i.val) ⁻¹' s

theorem History.univ {Ω : Type*} (U : Ω → ℕ → ℝ) (n : ℕ) : History U n univ :=
  ⟨Set.univ, MeasurableSet.univ, rfl⟩

theorem History.measurable {Ω : Type*} [MeasurableSpace Ω] {U : Ω → ℕ → ℝ}
    (hU : ∀ i, Measurable fun ω => U ω i) {n : ℕ} {A : Set Ω} (h : History U n A) :
    MeasurableSet A := by
  obtain ⟨s, hs, rfl⟩ := h
  exact (Measurable.of_eval fun i => hU i.val) hs

theorem History.mono {Ω : Type*} {U : Ω → ℕ → ℝ} {n m : ℕ} {A : Set Ω}
    (h : History U n A) (hn : n ≤ m) : History U m A := by
  obtain ⟨s, hs, rfl⟩ := h
  let res (v : ↥(Finset.range m) → ℝ) (i : ↥(Finset.range n)) :=
    v ⟨i, Finset.mem_range.mpr ((Finset.mem_range.mp i.property).trans_le hn)⟩
  exact ⟨res ⁻¹' s, (Measurable.of_eval fun _ => measurable_pi_apply _) hs, rfl⟩

theorem History.inter {Ω : Type*} {U : Ω → ℕ → ℝ} {n : ℕ} {A B : Set Ω}
    (ha : History U n A) (hb : History U n B) : History U n (A ∩ B) := by
  obtain ⟨s, hs, rfl⟩ := ha
  obtain ⟨t, ht, rfl⟩ := hb
  exact ⟨s ∩ t, hs.inter ht, rfl⟩

theorem History.coord {Ω : Type*} (U : Ω → ℕ → ℝ) (n : ℕ) {E : Set ℝ}
    (hE : MeasurableSet E) : History U (n+1) ((fun ω => U ω n) ⁻¹' E) :=
  ⟨(fun v => v ⟨n, Finset.mem_range.mpr (Nat.lt_succ_self _)⟩) ⁻¹' E,
    measurable_pi_apply _ hE, rfl⟩

theorem fresh_coord {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (U : Ω → ℕ → ℝ)
    (hu : IsIIDUniformStream P U) (n : ℕ) {A : Set Ω} (hA : History U n A)
    {E : Set ℝ} (hE : MeasurableSet E) :
    P (A ∩ (fun ω => U ω n) ⁻¹' E) = P A * unitLaw E := by
  obtain ⟨s, hs, rfl⟩ := hA
  have h := hu.2.1.indepFun_finset (Finset.range n) {n} (by simp) hu.1
  have he := h.comp measurable_id (measurable_pi_apply (⟨n, by simp⟩ : ↥({n} : Finset ℕ)))
  have hprob := indepFun_iff_measure_inter_preimage_eq_mul.mp he s E hs hE
  rw [unitLaw, ← hu.2.2 n, Measure.map_apply (hu.1 n) hE]
  exact hprob

private theorem stopping_split {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (τ : Ω → ℕ)
    (A : Set Ω) (hA : ∀ n, MeasurableSet (A ∩ {ω | τ ω = n})) (E : ℕ → Set Ω)
    (hE : ∀ n, MeasurableSet (E n)) (p : ℝ≥0∞)
    (he : ∀ n, P ((A ∩ {ω | τ ω = n}) ∩ E n) = P (A ∩ {ω | τ ω = n}) * p) :
    P (A ∩ {ω | ω ∈ E (τ ω)}) = P A * p := by
  let B := fun n => A ∩ {ω | τ ω = n}
  let C := fun n => B n ∩ E n
  have hB : (⋃ n, B n) = A := by ext ω; simp [B]
  have hC : (⋃ n, C n) = A ∩ {ω | ω ∈ E (τ ω)} := by ext ω; simp [C, B]
  have hd : Pairwise (Disjoint on B) := by
    intro i j hij
    exact disjoint_left.mpr fun _ hi hj => hij (hi.2.symm.trans hj.2)
  have hd' : Pairwise (Disjoint on C) := fun i j hij =>
    (hd hij).mono inter_subset_left inter_subset_left
  rw [← hC, measure_iUnion hd' (fun n => (hA n).inter (hE n))]
  conv_rhs => rw [← hB, measure_iUnion hd hA, ← ENNReal.tsum_mul_right]
  exact tsum_congr he

/-- The event formulation of conditional probability, including stopping times with unbounded range. -/
theorem fresh_at_stop {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (U : Ω → ℕ → ℝ)
    (hu : IsIIDUniformStream P U) (τ : Ω → ℕ) (A : Set Ω)
    (hA : ∀ n, History U n (A ∩ {ω | τ ω = n})) (E : Set ℝ) (hE : MeasurableSet E) :
    P (A ∩ {ω | U ω (τ ω) ∈ E}) = P A * unitLaw E :=
  stopping_split P τ A (fun n => (hA n).measurable hu.1) (fun n => (fun ω => U ω n) ⁻¹' E)
    (fun n => hu.1 n hE) _ (fun n => fresh_coord P U hu n (hA n) hE)

theorem catDraw_at_stop {Ω : Type*} {α : Type} [MeasurableSpace Ω] [DecidableEq α]
    (P : Measure Ω) (U : Ω → ℕ → ℝ) (hu : IsIIDUniformStream P U)
    (τ : Ω → ℕ) (A : Set Ω) (hA : ∀ n, History U n (A ∩ {ω | τ ω = n}))
    (outs : List (α × ℝ)) (hne : outs ≠ []) (hp : ∀ o ∈ outs, 0 ≤ o.2)
    (hs : (outs.map Prod.snd).sum = 1) (a : α) :
    P (A ∩ {ω | (catDraw (U ω) outs (τ ω)).1 = some a}) =
      P A * ∑ i : Fin outs.length, if outs[i.val].1 = a then ENNReal.ofReal outs[i.val].2 else 0 := by
  let E := {x : ℝ | (catDraw (fun _ => x) outs 0).1 = some a}
  have hE : MeasurableSet E := by
    let : MeasurableSpace (Option α) := ⊤
    have h : Measurable fun x : ℝ => (catDraw (fun _ => x) outs 0).1 :=
      (measurable_catDraw (fun _ : ℝ => outs) _ (fun _ => rfl) (fun _ => measurable_const) 0).fst.comp
        (measurable_id.prodMk (Measurable.of_eval fun _ => measurable_id))
    exact h (MeasurableSet.of_discrete (s := {some a}))
  convert (fresh_at_stop P U hu τ A hA E hE).trans
      (congrArg (P A * ·) (measure_catDraw outs hne hp hs a)) using 2
  ext ω
  by_cases h : outs.length ≤ 1 <;> simp [E, catDraw, h]


universe w

abbrev Stream := ℕ → ℝ
abbrev Machine (β : Type) := Stream → ℕ → β × ℕ

def bind {β γ : Type} (f : Machine β) (g : β → Machine γ) : Machine γ :=
  fun u n => let r := f u n; g r.1 u r.2

/-- A finite partition into execution traces. On each trace the output, consumed length and
conditional probability are fixed. Different traces may have the same observable output. -/
structure StreamStep {β : Type} (f : Machine β) where
  Trace : Type
  finite : Fintype Trace
  choose : Stream → ℕ → Trace
  answer : Trace → β
  reads : Trace → ℕ
  mass : Trace → ℝ≥0∞
  run_eq : ∀ u n, f u n = (answer (choose u n), n + reads (choose u n))
  local_eq : ∀ u v n, (∀ j, n ≤ j → j < n + reads (choose u n) → u j = v j) →
    choose v n = choose u n
  stopped : ∀ {Ω : Type w} (U : Ω → Stream) (n : ℕ) (t : Trace),
    History U (n + reads t) {ω | choose (U ω) n = t}
  law : ∀ {Ω : Type w} [MeasurableSpace Ω] (P : Measure Ω) (U : Ω → Stream),
    IsIIDUniformStream P U → ∀ n (A : Set Ω), History U n A → ∀ t,
    P (A ∩ {ω | choose (U ω) n = t}) = P A * mass t

def StreamStep.pure {β : Type} (b : β) : StreamStep.{w} (fun _ n => (b,n)) where
  Trace := Unit
  finite := inferInstance
  choose := fun _ _ => ()
  answer := fun _ => b
  reads := fun _ => 0
  mass := fun _ => 1
  run_eq := by simp
  local_eq := by simp
  stopped := by intro Ω U n t; simpa using History.univ U n
  law := by simp

/-- Bind splits on the first trace and uses the second transition at that trace's cursor.
Its trace probabilities are the products of the two transition probabilities. -/
def StreamStep.bind {β γ : Type} {f : Machine β} {g : β → Machine γ}
    (s : StreamStep.{w} f) (k : ∀ b, StreamStep.{w} (g b)) : StreamStep.{w} (bind f g) := by
  letI := s.finite
  letI (t : s.Trace) := (k (s.answer t)).finite
  let choose (u : Stream) (n : ℕ) : (t : s.Trace) × (k (s.answer t)).Trace :=
    ⟨s.choose u n, (k _).choose u (n + s.reads (s.choose u n))⟩
  have fiber {Ω : Type w} (U : Ω → Stream) (n : ℕ) (t : s.Trace) (v : (k (s.answer t)).Trace) :
      {ω | choose (U ω) n = ⟨t,v⟩} =
      {ω | s.choose (U ω) n = t} ∩ {ω | (k (s.answer t)).choose (U ω) (n+s.reads t) = v} := by
    ext ω
    change (choose (U ω) n = ⟨t,v⟩) ↔ s.choose (U ω) n = t ∧ _
    dsimp only [choose]
    generalize s.choose (U ω) n = t'
    by_cases h : t' = t
    · subst t'; simp
    · simp [h, Sigma.ext_iff]
  refine {
    Trace := (t : s.Trace) × (k (s.answer t)).Trace
    finite := inferInstance
    choose := choose
    answer := fun t => (k _).answer t.2
    reads := fun t => s.reads t.1 + (k _).reads t.2
    mass := fun t => s.mass t.1 * (k _).mass t.2
    run_eq := ?_, local_eq := ?_, stopped := ?_, law := ?_ }
  · intro u n
    unfold ListCatCore.bind
    rw [s.run_eq u n]
    exact ((k _).run_eq u _).trans (by simp [choose, Nat.add_assoc])
  · intro u v n hv
    let t := s.choose u n
    have h₁ : s.choose v n = t := s.local_eq u v n (fun j h₁ h₂ => hv j h₁ (by
      exact lt_of_lt_of_le h₂ (Nat.add_le_add_left (Nat.le_add_right _ _) _)))
    have h₂ := (k (s.answer t)).local_eq u v (n+s.reads t) (fun j hj hj' =>
      hv j (by omega) (by simpa [choose, t, Nat.add_assoc] using hj'))
    dsimp only [choose]
    generalize s.choose v n = tv at h₁ ⊢
    subst tv
    exact congrArg (Sigma.mk t) h₂
  · intro Ω U n t
    obtain ⟨t,v⟩ := t
    rw [fiber, ← Nat.add_assoc]
    exact ((s.stopped U n t).mono (Nat.le_add_right _ _)).inter ((k _).stopped U _ v)
  · intro Ω _ P U hU n A hA t
    obtain ⟨t,v⟩ := t
    rw [fiber, ← inter_assoc, (k _).law P U hU _ _ ((hA.mono (by omega)).inter (s.stopped U n t)),
      s.law P U hU n A hA t, mul_assoc]

def StreamStep.map {β γ : Type} {f : Machine β} (s : StreamStep.{w} f) (g : β → γ) :
    StreamStep.{w} (fun u n => (g (f u n).1, (f u n).2)) :=
  s.bind (fun b => StreamStep.pure (g b))

def StreamStep.seqMap {α β : Type} (f : β → Machine α) (s : ∀ b, StreamStep.{w} (f b))
    (bs : List β) : StreamStep.{w} (fun u n => seqMap (fun b => f b u) bs n) := by
  induction bs with
  | nil => exact StreamStep.pure []
  | cons b bs ih => exact (s b).bind fun a => ih.map (List.cons a)

def StreamStep.foldl {α β : Type} (f : α → β → Machine α) (s : ∀ a b, StreamStep.{w} (f a b))
    (bs : List β) (init : α) :
    StreamStep.{w} (fun u n => bs.foldl (fun (r : α × ℕ) b => f r.1 b u r.2) (init,n)) := by
  induction bs generalizing init with
  | nil => exact StreamStep.pure init
  | cons b bs ih => exact (s init b).bind ih

/-- Summing the probabilities of the finitely many reachable traces gives the observable law,
even when a single output can occur at several different cursors. -/
theorem StreamStep.measure {Ω : Type w} {β : Type} [MeasurableSpace Ω] {f : Machine β} (s : StreamStep.{w} f)
    (P : Measure Ω) (U : Ω → Stream) (hU : IsIIDUniformStream P U)
    (n : ℕ) (A : Set Ω) (hA : History U n A) (E : Set (β × ℕ)) :
    letI := s.finite
    letI := Classical.propDecidable
    P (A ∩ {ω | f (U ω) n ∈ E}) =
      P A * ∑ t : s.Trace, if (s.answer t, n + s.reads t) ∈ E then s.mass t else 0 := by
  classical
  let := s.finite
  let T := Finset.univ.filter fun t => (s.answer t, n+s.reads t) ∈ E
  let B := fun t => A ∩ {ω | s.choose (U ω) n = t}
  have he : A ∩ {ω | f (U ω) n ∈ E} = ⋃ t ∈ T, B t := by
    ext ω
    simp [T, B, s.run_eq, and_comm]
  rw [he, measure_biUnion_finset, ← Finset.sum_filter, Finset.mul_sum]
  · exact Finset.sum_congr rfl fun t _ => s.law P U hU n A hA t
  · exact fun i _ j _ hij => disjoint_left.mpr fun _ hi hj => hij (hi.2.symm.trans hj.2)
  · exact fun t _ => (hA.measurable hU.1).inter ((s.stopped U n t).measurable hU.1)


private def pick {α : Type} (outs : List (α × ℝ)) (hne : outs ≠ [])
    (u : Stream) (n : ℕ) : Fin outs.length :=
  ⟨catIndex (outs.map Prod.snd) (u n), by simpa using catIndex_lt (outs.map Prod.snd) (by simpa using hne) (u n)⟩

private def readCount {α : Type} (outs : List (α × ℝ)) := if outs.length ≤ 1 then 0 else 1

private theorem pick_set {α : Type} {Ω : Type*} (outs : List (α × ℝ)) (hne : outs ≠ [])
    (U : Ω → Stream) (n : ℕ) (t : Fin outs.length) :
    {ω | pick outs hne (U ω) n = t} =
      (fun ω => U ω n) ⁻¹' {x | catIndex (outs.map Prod.snd) x = t.val} := by
  ext
  exact Fin.ext_iff

private theorem pick_meas {α : Type} (outs : List (α × ℝ)) (i : ℕ) :
    MeasurableSet {x | catIndex (outs.map Prod.snd) x = i} := by
  exact measurableSet_eq_fun (measurable_catIndex (fun _ : ℝ => outs.map Prod.snd) _
    (fun _ => rfl) (fun _ => measurable_const) id measurable_id) measurable_const

def catStep {α : Type} (outs : List (α × ℝ)) (hne : outs ≠ [])
    (hp : ∀ o ∈ outs, 0 ≤ o.2) (hs : (outs.map Prod.snd).sum = 1) :
    StreamStep.{w} (fun u n => catDraw u outs n) where
  Trace := Fin outs.length
  finite := inferInstance
  choose := pick outs hne
  answer := fun t => some outs[t.val].1
  reads := fun _ => readCount outs
  mass := fun t => ENNReal.ofReal outs[t.val].2
  run_eq := fun u n => Prod.ext (catDraw_index u outs hne n) (catDraw_cursor u outs n)
  local_eq := by
    intro u v n h
    by_cases hlen : outs.length ≤ 1
    · exact Fin.ext (by have := (pick outs hne v n).isLt; have := (pick outs hne u n).isLt; omega)
    · have he := h n le_rfl (by simp [readCount, hlen])
      exact Fin.ext (by simp [pick, he])
  stopped := by
    intro Ω U n t
    by_cases hlen : outs.length ≤ 1
    · have he (ω) : pick outs hne (U ω) n = t := Fin.ext (by
        have := (pick outs hne (U ω) n).isLt; have := t.isLt; omega)
      simp only [he, ofPred_true]
      exact History.univ U _
    · rw [pick_set]
      simpa [readCount, hlen] using History.coord U n (pick_meas outs t.val)
  law := by
    intro Ω _ P U hU n A hA t
    rw [pick_set, fresh_coord P U hU n hA (pick_meas outs t.val)]
    congr 1
    simpa using measure_index (outs.map Prod.snd) (List.forall_mem_map.mpr hp) hs
      (⟨t.val, by simp⟩ : Fin (outs.map Prod.snd).length)

private theorem pos_sum (n : ℕ) (hn : 0 < n) : ((positions n).map Prod.snd).sum = 1 := by
  simp [positions, List.map_map, Function.comp_def, nsmul_eq_mul,
    Nat.ne_of_gt hn]

private def positionStep (n : ℕ) (hn : 0 < n) :
    StreamStep.{w} (fun u idx => catDraw u (positions n) idx) :=
  catStep (positions n) (by simp [positions]; omega)
    (by simp [positions]) (pos_sum n hn)

private theorem position_run (len : ℕ) (hn : 0 < len) (u : Stream) (idx : ℕ) :
    let t := (positionStep.{w} len hn).choose u idx
    catDraw u (positions len) idx = (some t.val, idx + (if len ≤ 1 then 0 else 1)) := by
  have h := (positionStep.{w} len hn).run_eq u idx
  simpa [positionStep, catStep, positions, readCount] using h

/-- Conditional uniformity of the remaining permutation, for any prefix event.
The induction fixes the unique position of the target head, then deletes it. -/
theorem drawOrder_perm_law {Ω : Type w} [MeasurableSpace Ω] {m : ℕ}
    (P : Measure Ω) (U : Ω → Stream) (hu : IsIIDUniformStream P U) (dflt : Fin m)
    (rem target : List (Fin m)) (hd : rem.Nodup) (ht : target.Perm rem)
    (idx : ℕ) (A : Set Ω) (hA : History U idx A) :
    P (A ∩ {ω | (drawOrder (U ω) dflt rem rem.length idx).1 = target}) =
      P A * ENNReal.ofReal (1 / (rem.length.factorial : ℝ)) := by
  induction target generalizing rem idx A with
  | nil =>
    have hr : rem = [] := by simpa using ht.symm
    subst rem
    simp [drawOrder]
  | cons a tail ih =>
    have ha : a ∈ rem := ht.mem_iff.mp (by simp)
    obtain ⟨i, hi, hai⟩ := List.mem_iff_getElem.mp ha
    let len := rem.length
    have hn : 0 < len := by dsimp [len]; omega
    let s := positionStep.{w} len hn
    let t : Fin (positions len).length := ⟨i, by simpa [positions, len] using hi⟩
    let B := {ω | s.choose (U ω) idx = t}
    let next := idx + (if len ≤ 1 then 0 else 1)
    have hl : (rem.eraseIdx i).length + 1 = rem.length := List.length_eraseIdx_add_one hi
    have hp := List.getElem_cons_eraseIdx_perm hi
    have ht' : tail.Perm (rem.eraseIdx i) := by
      apply List.Perm.cons_inv (a := a)
      simpa [hai] using ht.trans hp.symm
    have hB : History U next B := by
      simpa [B, next, s, positionStep, catStep, readCount, positions] using s.stopped U idx t
    have hAB := (hA.mono (show idx ≤ next by simp [next])).inter hB
    have hprob : P (A ∩ B) = P A * ENNReal.ofReal (1 / (len : ℝ)) := by
      simpa [B, s, positionStep, catStep, positions] using s.law P U hu idx A hA t
    have he : A ∩ {ω | (drawOrder (U ω) dflt rem rem.length idx).1 = a :: tail} =
        (A ∩ B) ∩ {ω | (drawOrder (U ω) dflt (rem.eraseIdx i) (rem.eraseIdx i).length next).1 = tail} := by
      ext ω
      have hr := position_run.{w} len hn (U ω) idx
      let j := (s.choose (U ω) idx).val
      have hj : j < rem.length := by simpa [j, s, positionStep, catStep, positions, len] using
        (s.choose (U ω) idx).isLt
      have hji : rem.getD j dflt = a ↔ j = i := by
        rw [List.getD_eq_getElem _ _ hj, ← hai, hd.getElem_inj_iff]
      have hb : ω ∈ B ↔ j = i := Fin.ext_iff
      simp only [mem_inter_iff, mem_ofPred_eq, hb]
      conv_lhs => arg 2; lhs; rw [← hl]; unfold drawOrder
      change (ω ∈ A ∧ (let r := catDraw (U ω) (positions len) idx
                         let y := r.1.getD 0
                         rem.getD y dflt :: (drawOrder (U ω) dflt (rem.eraseIdx y)
                           (rem.eraseIdx i).length r.2).1) = a :: tail) ↔ _
      rw [hr]
      change (_ ∧ rem.getD j dflt :: (drawOrder (U ω) dflt (rem.eraseIdx j) _ next).1 = _) ↔ _
      simp only [List.cons.injEq, hji]
      by_cases h : j = i <;> simp [h]
    rw [he, ih _ (hp.nodup_iff.mpr hd).of_cons ht' next _ hAB, hprob, mul_assoc]
    congr 1
    rw [← ENNReal.ofReal_mul (by positivity), ← hl, Nat.factorial_succ]
    push_cast
    dsimp only [len]
    rw [← hl]
    push_cast
    simp [mul_inv_rev, mul_comm]


theorem drawOrder_uniform {Ω : Type*} [MeasurableSpace Ω] {m : ℕ}
    (P : Measure Ω) (U : Ω → Stream) (hu : IsIIDUniformStream P U) (dflt : Fin m)
    (idx : ℕ) (σ : Fin m → Fin m) :
    P {ω | (fun k : Fin m => (drawOrder (U ω) dflt (List.finRange m) m idx).1.getD k.val dflt) = σ} =
      if Function.Bijective σ then ENNReal.ofReal (1 / (m.factorial : ℝ)) else 0 := by
  classical
  let ro := fun ω => (drawOrder (U ω) dflt (List.finRange m) m idx).1
  by_cases hσ : Function.Bijective σ
  · rw [ite_eq_left hσ]
    let e := Equiv.ofBijective σ hσ
    have ht : (List.ofFn σ).Perm (List.finRange m) := Equiv.Perm.ofFn_comp_perm e id
    have he : {ω | (fun k : Fin m => (ro ω).getD k.val dflt) = σ} = {ω | ro ω = List.ofFn σ} := by
      ext ω
      have hl : (ro ω).length = m := (drawOrder_finRange (U ω) dflt idx).1
      constructor
      · intro h
        apply List.ext_getElem (by simp [hl])
        intro i hi hi'
        have hh := congrFun h (⟨i, hl ▸ hi⟩ : Fin m)
        change (ro ω).getD i dflt = σ ⟨i, hl ▸ hi⟩ at hh
        rw [List.getD_eq_getElem _ _ hi] at hh
        simpa only [List.getElem_ofFn] using hh
      · intro h
        change ro ω = List.ofFn σ at h
        funext k
        simp [h]
    let := hu.2.1.isProbabilityMeasure
    change P {ω | (fun k : Fin m => (ro ω).getD k.val dflt) = σ} = _
    rw [he]
    simpa [ro] using drawOrder_perm_law P U hu dflt (List.finRange m) (List.ofFn σ)
      (List.nodup_finRange m) ht idx univ (History.univ U idx)
  · rw [ite_eq_right hσ]
    suffices {ω | (fun k : Fin m => (ro ω).getD k.val dflt) = σ} = ∅ by
      change P {ω | (fun k : Fin m => (ro ω).getD k.val dflt) = σ} = 0
      rw [this, measure_empty]
    apply eq_empty_iff_forall_notMem.mpr
    intro ω h
    exact hσ (h ▸ (drawOrder_finRange (U ω) dflt idx).2.2.1)


theorem measure_catDraw_ofReal {α : Type} [DecidableEq α] (outs : List (α × ℝ)) (hne : outs ≠ [])
    (hp : ∀ o ∈ outs, 0 ≤ o.2) (hs : (outs.map Prod.snd).sum = 1) (a : α) :
    (volume.restrict (Ico (0 : ℝ) 1)) {x | (catDraw (fun _ => x) outs 0).1 = some a} =
      ENNReal.ofReal (∑ i : Fin outs.length, if outs[i.val].1 = a then outs[i.val].2 else 0) := by
  rw [measure_catDraw outs hne hp hs a, ENNReal.ofReal_sum_of_nonneg]
  · apply Finset.sum_congr rfl
    intro i _
    split <;> simp_all
  · intro i _
    split
    · exact hp _ (List.getElem_mem ..)
    · exact le_rfl

theorem measurable_seqMap_discrete {Θ α β : Type} [MeasurableSpace Θ]
    [MeasurableSpace α] [MeasurableSingletonClass α] [Countable α]
    [MeasurableSpace (List α)] [MeasurableSingletonClass (List α)]
    (step : Θ → β → ℕ → α × ℕ) (hs : ∀ b i, Measurable fun θ => step θ b i)
    (bs : List β) (idx : Θ → ℕ) (hi : Measurable idx) :
    Measurable fun θ => seqMap (step θ) bs (idx θ) :=
  measurable_seqMap (measurable_of_countable _) step hs bs idx hi


theorem StreamStep.cursor_bounds {β : Type} {f : Machine β} (s : StreamStep.{w} f) :
    ∃ bound : ℕ, ∀ u n, n ≤ (f u n).2 ∧ (f u n).2 ≤ n + bound := by
  let := s.finite
  refine ⟨Finset.univ.sup s.reads, fun u n => ?_⟩
  rw [s.run_eq]
  exact ⟨Nat.le_add_right _ _, Nat.add_le_add_left (Finset.le_sup (Finset.mem_univ _)) _⟩

theorem StreamStep.dependsOnRead {β : Type} {f : Machine β} (s : StreamStep.{w} f)
    (u v : Stream) (n : ℕ) (h : ∀ j, n ≤ j → j < (f u n).2 → u j = v j) :
    f v n = f u n := by
  rw [s.run_eq] at h
  rw [s.run_eq, s.run_eq, s.local_eq u v n h]


@[simp] theorem catDraw_singleton {α : Type} (u : Stream) (a : α) (p : ℝ) (idx : ℕ) :
    catDraw u [(a,p)] idx = (some a, idx) := by simp [catDraw]

/-- The weights need only be supplied at the valid positions of the fixed label list. -/
theorem measurable_catDraw_fixedLabels {Θ α : Type} [MeasurableSpace Θ]
    [MeasurableSpace (Option α)] (outs : Θ → List (α × ℝ)) (labels : List α)
    (hl : ∀ θ, (outs θ).map Prod.fst = labels)
    (hw : ∀ i : Fin labels.length, Measurable fun θ =>
      ((outs θ)[i.val]'(by simpa only [← hl θ, List.length_map] using i.isLt)).2) (idx : ℕ) :
    Measurable fun z : Θ × Stream => catDraw z.2 (outs z.1) idx := by
  apply measurable_catDraw outs labels hl _ idx
  intro j
  have hn (θ : Θ) : (outs θ).length = labels.length := by simpa using congrArg List.length (hl θ)
  by_cases h : j < labels.length
  · convert hw ⟨j,h⟩ using 1
    funext θ
    rw [List.getD_eq_getElem ((outs θ).map Prod.snd) 0 (by simpa [hn] using h)]
    simp
  · convert (measurable_const : Measurable (fun _ : Θ => (0 : ℝ))) using 1
    funext θ
    exact List.getD_eq_default _ _ (by simpa [hn] using Nat.le_of_not_gt h)


/-- The entire unread stream has the original stream law independently of a stopped history.
In particular this applies to every Borel event on any finite block of future coordinates. -/
theorem fresh_tail_at_stop {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (U : Ω → Stream)
    (hu : IsIIDUniformStream P U) (τ : Ω → ℕ) (A : Set Ω)
    (hA : ∀ n, History U n (A ∩ {ω | τ ω = n})) (E : Set Stream) (hE : MeasurableSet E) :
    P (A ∩ {ω | (fun j => U ω (τ ω + j)) ∈ E}) = P A * (P.map U) E := by
  let shift (n : ℕ) (ω : Ω) (j : ℕ) := U ω (n+j)
  have hm n : Measurable (shift n) := Measurable.of_eval fun j => hu.1 (n+j)
  apply stopping_split P τ A (fun n => (hA n).measurable hu.1) (fun n => shift n ⁻¹' E)
    (fun n => hm n hE)
  intro n
  obtain ⟨s, hs, hB⟩ := hA n
  let past := fun (ω : Ω) (i : ↥(Finset.range n)) => U ω i.val
  let m := fun i => MeasurableSpace.comap (fun ω => U ω i) inferInstance
  have hind := indep_iSup_of_disjoint (m := m) (fun i => (hu.1 i).comap_le) hu.2.1
    (show Disjoint (Iio n) (Ici n) from disjoint_left.mpr fun _ hi hj => Nat.not_lt_of_ge hj hi)
  have hpt : IndepFun past (shift n) P := by
    change Indep (MeasurableSpace.comap past inferInstance) (MeasurableSpace.comap (shift n) inferInstance) P
    refine indep_of_indep_of_le_right (indep_of_indep_of_le_left hind ?_) ?_
    · dsimp only [past]
      rw [MeasurableSpace.comap_process_pi (fun (i : ↥(Finset.range n)) ω => U ω i.val)]
      exact iSup_le fun i => le_iSup_of_le i.val (le_iSup_of_le (Finset.mem_range.mp i.property) le_rfl)
    · dsimp only [shift]
      rw [MeasurableSpace.comap_process_pi (fun j ω => U ω (n+j))]
      exact iSup_le fun j => le_iSup_of_le (n+j) (le_iSup_of_le (Nat.le_add_right n j) le_rfl)
  have hshift := hu.2.1.precomp (g := (n + ·)) (fun _ _ h => Nat.add_left_cancel h)
  have hlaw : P.map (shift n) = P.map U := by
    calc
      P.map (shift n) = Measure.infinitePi (fun j => P.map (fun ω => U ω (n+j))) :=
        hshift.map_fun_eq_infinitePi_map (fun j => hu.1 (n+j))
      _ = Measure.infinitePi (fun i => P.map (fun ω => U ω i)) := by simp_rw [hu.2.2]
      _ = P.map U := (hu.2.1.map_fun_eq_infinitePi_map hu.1).symm
  rw [hB, ← hlaw, Measure.map_apply (hm n) hE]
  exact indepFun_iff_measure_inter_preimage_eq_mul.mp hpt s E hs hE

end SmcBvs.Thm4.ListCatCore
