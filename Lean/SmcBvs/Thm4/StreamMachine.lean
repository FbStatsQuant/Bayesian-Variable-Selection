import SmcBvs.Thm4.Statement
import SmcBvs.Thm4.Positive
import SmcBvs.Thm4.ListCatCore
import SmcBvs.Thm4.AbstractStreamCore

/-! Measurability and compulsory scoring for the concrete cursor-threaded sampler. -/

noncomputable section

set_option maxHeartbeats 2000000

open MeasureTheory ProbabilityTheory Set
open scoped BigOperators ENNReal

namespace SmcBvs.Thm4.StreamMachine

universe w

abbrev StreamInUnit1 (u : ℕ → ℝ) : Prop := ∀ i, u i ∈ Ico (0 : ℝ) 1

/-- The backward sampler's finite stopped traces and their observable law. -/
structure BackwardLawHyp {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) where
  drawBackward_mem_Omega : ∀ u i, StreamInUnit1 u → (drawBackward D ss u i).1 ∈ Omega D
  step : ListCatCore.StreamStep.{w} (drawBackward D ss)
  mass : ∀ S : Finset (Fin p),
    letI := step.finite
    letI := Classical.propDecidable
    (∑ t : step.Trace, if step.answer t = S then step.mass t else 0) = ENNReal.ofReal (pi0 D ss S)

theorem drawBackward_mem_Omega_of_unit {n p : ℕ} {D : Data n p} {ss : SamplerSettings p}
    (hB : BackwardLawHyp D ss) (u : ℕ → ℝ) (i : ℕ) (hu : StreamInUnit1 u) :
    (drawBackward D ss u i).1 ∈ Omega D :=
  hB.drawBackward_mem_Omega u i hu

theorem ae_streamInUnit {Ω : Type*} [MeasurableSpace Ω] {R : ℕ} (P : Measure Ω)
    (U : Ω → Fin R → ℕ → ℝ) (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r) :
    ∀ᵐ ω ∂P, StreamInUnit (U ω) := by
  apply ae_all_iff.mpr
  intro r
  apply ae_all_iff.mpr
  intro i
  apply (ae_map_iff ((hU r).1 i).aemeasurable measurableSet_Ico).mp
  rw [(hU r).2.2 i]
  exact ae_restrict_mem measurableSet_Ico

private theorem seq_length {α β : Type} (f : β → ℕ → α × ℕ) (l : List β) (i : ℕ) :
    (seqMap f l i).1.length = l.length := by
  induction l generalizing i with
  | nil => rfl
  | cons b bs ih => simp [seqMap, ih]

private theorem stage_lengths {n p : ℕ} (D : Data n p) (ss : SamplerSettings p)
    (u : ℕ → ℝ) (c : Calib) (st : IslandState p (mStar p ss.B)) (t : ℕ) :
    let a := stageStep D ss u c st t
    a.pop.length = calN c ∧ a.recs.length = calN c ∧
      a.props.length = st.props.length + calN c := by
  simp [stageStep, seq_length]

private theorem stage_fold_lengths {n p : ℕ} (D : Data n p) (ss : SamplerSettings p)
    (u : ℕ → ℝ) (c : Calib) (ts : List ℕ) (st : IslandState p (mStar p ss.B)) :
    let a := ts.foldl (stageStep D ss u c) st
    a.props.length = st.props.length + ts.length * calN c ∧
      (ts ≠ [] → a.recs.length = calN c) := by
  induction ts generalizing st with
  | nil => simp
  | cons t ts ih =>
    obtain ⟨hp, hr, hd⟩ := stage_lengths D ss u c st t
    obtain ⟨h₁, h₂⟩ := ih (stageStep D ss u c st t)
    constructor
    · simp only [List.foldl_cons, List.length_cons, h₁, hd, Nat.succ_mul]
      omega
    · intro _
      cases ts with
      | nil => exact hr
      | cons _ _ => exact h₂ (by simp)

private theorem zip_append_lengths {α : Type} (xs : List (List α)) (ys : List α)
    (h : xs.length = ys.length) (k : ℕ) (hk : ∀ x ∈ xs, x.length = k) :
    let zs := List.zipWith (fun x y => x ++ [y]) xs ys
    zs.length = xs.length ∧ ∀ z ∈ zs, z.length = k+1 := by
  induction xs generalizing ys with
  | nil => simp
  | cons a as ih =>
    cases ys with
    | nil => simp at h
    | cons b bs =>
      have ht := ih bs (by simpa using h) (fun x hx => hk x (by simp [hx]))
      simp_all

private theorem term_lengths {n p : ℕ} (D : Data n p) (ss : SamplerSettings p)
    (u : ℕ → ℝ) (ts : List ℕ) (st : List (List (RoundRecord p (mStar p ss.B))) × ℕ)
    (k : ℕ) (hk : ∀ x ∈ st.1, x.length = k) :
    let a := ts.foldl (termStep D ss u) st
    a.1.length = st.1.length ∧ ∀ x ∈ a.1, x.length = k + ts.length := by
  induction ts generalizing st k with
  | nil => simpa using hk
  | cons t ts ih =>
    have hs : (termStep D ss u st t).1.length = st.1.length ∧
        ∀ x ∈ (termStep D ss u st t).1, x.length = k+1 :=
      zip_append_lengths _ _ (seq_length ..).symm k hk
    obtain ⟨h₁,h₂⟩ := ih _ _ hs.2
    exact ⟨h₁.trans hs.1, fun x hx => (h₂ x hx).trans (by simp only [List.length_cons]; omega)⟩

private theorem flat_drop_length {α β : Type} (xs : List (List α)) (f : α → β) (k : ℕ)
    (hk : ∀ x ∈ xs, x.length = k+1) :
    (xs.flatMap fun x => (x.drop 1).map f).length = xs.length * k := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have htail := ih (fun y hy => hk y (List.mem_cons_of_mem _ hy))
    rw [List.flatMap_cons, List.length_append, List.length_map, List.length_drop,
      hk x List.mem_cons_self, htail, List.length_cons, Nat.succ_mul]
    omega

private def startState {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) (u : ℕ → ℝ) :
    IslandState p (mStar p ss.B) :=
  let r := seqMap (fun (_ : ℕ) => drawBackward D ss u) (List.range (calN c)) 0
  ⟨r.1,1,[],r.1,r.2⟩

private def lastState {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) (u : ℕ → ℝ) :=
  (List.range (calT c)).foldl (stageStep D ss u c) (startState D ss c u)

private def lastPaths {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) (u : ℕ → ℝ) :=
  let a := lastState D ss c u
  (List.range (calL c+4)).foldl (termStep D ss u) (a.recs.map (fun r => [r]),a.idx)

private theorem stages_ne_nil (c : Calib) : List.range (calT c) ≠ [] := by
  intro h
  have hh := congrArg List.length h
  simp only [List.length_range,List.length_nil] at hh
  have := Positive.one_le_calT c
  omega

private theorem lastPaths_shape {n p : ℕ} (D : Data n p) (ss : SamplerSettings p)
    (c : Calib) (u : ℕ → ℝ) :
    (lastPaths D ss c u).1.length = calN c ∧
    ∀ xs ∈ (lastPaths D ss c u).1, xs.length = (calL c+4)+1 := by
  let a := lastState D ss c u
  have hr : a.recs.length = calN c :=
    (stage_fold_lengths D ss u c (List.range (calT c)) (startState D ss c u)).2 (stages_ne_nil c)
  have ht := term_lengths D ss u (List.range (calL c+4)) (a.recs.map (fun r => [r]),a.idx) 1 (by
    intro xs hxs
    obtain ⟨r, _, rfl⟩ := List.mem_map.mp hxs
    rfl)
  exact ⟨ht.1.trans (by simpa only [List.length_map] using hr),
    fun xs hx => by simpa only [List.length_range,Nat.add_comm 1] using ht.2 xs hx⟩

theorem islandRun_draws_length {n p : ℕ} (D : Data n p) (ss : SamplerSettings p)
    (c : Calib) (u : ℕ → ℝ) : (islandRun D ss c u).draws.length = Npi0 c := by
  have ht := (stage_fold_lengths D ss u c (List.range (calT c)) (startState D ss c u)).1
  have hp : (lastState D ss c u).props.length = calN c + calT c * calN c := by
    simpa only [lastState,startState,List.length_range,seq_length] using ht
  obtain ⟨hn,hk⟩ := lastPaths_shape D ss c u
  change ((lastState D ss c u).props ++ (lastPaths D ss c u).1.flatMap
    (fun rs => (rs.drop 1).map (fun r => r.2.2))).length = Npi0 c
  rw [List.length_append, flat_drop_length _ _ _ hk, hp, hn]
  unfold Npi0
  ring

private theorem gamma_nonneg {n p : ℕ} (D : Data n p) (ss : SamplerSettings p)
    (hD : ValidData D) (φ : ℝ) (S : Finset (Fin p)) : 0 ≤ gammaPhi D ss φ S := by
  by_cases h : S ∈ Omega D
  · exact (Positive.gammaPhi_pos_of_mem_Omega D ss hD φ h).le
  · simp [gammaPhi, h]

private theorem hRec_bounds {n p : ℕ} (D : Data n p) (ss : SamplerSettings p)
    (hD : ValidData D) (L : ℕ) (j : Fin p) (x : TerminalRecord p (mStar p ss.B) L) :
    hRec D ss L j x ∈ Icc (0 : ℝ) 1 := by
  have ho (S : Finset (Fin p)) : oProb D ss 1 j S ∈ Icc (0 : ℝ) 1 := by
    have ha := gamma_nonneg D ss hD 1 (insert j S)
    have hb := gamma_nonneg D ss hD 1 (S.erase j)
    exact ⟨div_nonneg ha (add_nonneg ha hb), div_le_one_of_le₀ (by linarith) (by linarith)⟩
  unfold hRec
  constructor
  · exact mul_nonneg (by norm_num) (Finset.sum_nonneg fun _ _ => (ho _).1)
  · calc
      _ ≤ (1 / 4 : ℝ) * ∑ _ : Fin 4, (1 : ℝ) :=
        mul_le_mul_of_nonneg_left (Finset.sum_le_sum fun _ _ => (ho _).2) (by norm_num)
      _ = 1 := by norm_num

private theorem list_mean_bounds {α : Type} (xs : List α) (f : α → ℝ)
    (hf : ∀ x, f x ∈ Icc (0 : ℝ) 1) :
    0 ≤ (xs.map f).sum ∧ (xs.map f).sum ≤ (xs.length : ℝ) := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.cast_add, Nat.cast_one]
    exact ⟨add_nonneg (hf a).1 ih.1, by linarith [(hf a).2, ih.2]⟩

theorem pipHatR_mem_Icc_of_streamInUnit {n p R : ℕ} (D : Data n p) (hD : ValidData D)
    (ss : SamplerSettings p) (c : Calib) (u : Fin R → ℕ → ℝ) (_hu : StreamInUnit u)
    (r : Fin R) (j : Fin p) : pipHatR D ss c u r j ∈ Icc (0 : ℝ) 1 := by
  let terms := (lastPaths D ss c (u r)).1.map fun rs => fun i : Fin (calL c+5) => rs.getD i.val (dfltRec p ss.B)
  have hn : terms.length = calN c := by
    simpa only [terms,List.length_map] using (lastPaths_shape D ss c (u r)).1
  have hb := list_mean_bounds terms _ (hRec_bounds D ss hD (calL c) j)
  change (terms.map _).sum / (calN c : ℝ) ∈ _
  exact ⟨div_nonneg hb.1 (Nat.cast_nonneg _),
    div_le_one_of_le₀ (by simpa only [hn] using hb.2) (Nat.cast_nonneg _)⟩

theorem pipHatPool_mem_Icc_of_streamInUnit {n p R : ℕ} (D : Data n p) (hD : ValidData D)
    (ss : SamplerSettings p) (c : Calib) (u : Fin R → ℕ → ℝ) (hu : StreamInUnit u)
    (j : Fin p) : pipHatPool D ss c u j ∈ Icc (0 : ℝ) 1 := by
  have h := fun r => pipHatR_mem_Icc_of_streamInUnit D hD ss c u hu r j
  unfold pipHatPool
  exact ⟨div_nonneg (Finset.sum_nonneg fun r _ => (h r).1) (Nat.cast_nonneg _),
    div_le_one_of_le₀ ((Finset.sum_le_sum fun r (_ : r ∈ Finset.univ) => (h r).2).trans
      (by simp)) (Nat.cast_nonneg _)⟩

private theorem sum_exp_pos {α : Type} (xs : List α) (h : xs ≠ []) (g : α → ℝ) :
    0 < (xs.map fun x => Real.exp (g x)).sum := by
  cases xs with
  | nil => contradiction
  | cons x xs =>
    apply add_pos_of_pos_of_nonneg (Real.exp_pos _)
    exact List.sum_nonneg fun a ha => by
      obtain ⟨_, _, rfl⟩ := List.mem_map.mp ha
      exact (Real.exp_pos _).le

private theorem prodF_pos {n p : ℕ} (D : Data n p) (ss : SamplerSettings p)
    (c : Calib) (u : ℕ → ℝ) (ts : List ℕ) (st : IslandState p (mStar p ss.B))
    (hp : st.pop.length = calN c) (hz : 0 < st.prodF) :
    0 < (ts.foldl (stageStep D ss u c) st).prodF := by
  induction ts generalizing st with
  | nil => exact hz
  | cons t ts ih =>
    have hn := Positive.one_le_calN c
    have hne : st.pop ≠ [] := by intro h; simp [h] at hp; omega
    apply ih _ (stage_lengths D ss u c st t).1
    exact mul_pos hz (div_pos (sum_exp_pos _ hne _) (show (0 : ℝ) < calN c by exact_mod_cast (show 0 < calN c from hn)))

theorem Wr_pos_of_streamInUnit {n p R : ℕ} (D : Data n p) (hD : ValidData D)
    (ss : SamplerSettings p) (c : Calib) (u : Fin R → ℕ → ℝ) (_hu : StreamInUnit u)
    (r : Fin R) : 0 < Wr D ss c u r := by
  change 0 < mS D ∅ * Z0bar D ss * (lastState D ss c (u r)).prodF / Zev D
  apply div_pos _ (Positive.Zev_pos D hD)
  exact mul_pos (mul_pos (Positive.mS_pos_of_valid D hD _) (Positive.Z0bar_pos D ss hD))
    (prodF_pos D ss c (u r) _ (startState D ss c (u r))
      (by simp [startState, seq_length]) (by norm_num [startState]))


/-! Discrete outcomes can be fixed one at a time, even when the Lean type used to
store them (such as the block-size function) has no countability instance. -/

private def Branches {X α : Type} [MeasurableSpace X] (a : X → α) : Prop :=
  ∀ E : α → Set X, (∀ x, MeasurableSet (E x)) → MeasurableSet {z | z ∈ E (a z)}

private theorem Branches.const {X α : Type} [MeasurableSpace X] (a : α) :
    Branches (fun _ : X => a) := fun E h => h a

private theorem Branches.bind {X α β : Type} [MeasurableSpace X] {a : X → α}
    (ha : Branches a) (b : α → X → β) (hb : ∀ x, Branches (b x)) :
    Branches (fun z => b (a z) z) := fun E h => ha _ fun x => hb x E h

private theorem Branches.map {X α β : Type} [MeasurableSpace X] {a : X → α}
    (ha : Branches a) (f : α → β) : Branches (fun z => f (a z)) := fun E h => ha _ fun x => h (f x)

private theorem Branches.pair {X α β : Type} [MeasurableSpace X] {a : X → α} {b : X → β}
    (ha : Branches a) (hb : Branches b) : Branches (fun z => (a z,b z)) :=
  ha.bind _ fun x => hb.map (Prod.mk x)

private theorem Branches.meas {X α β : Type} [MeasurableSpace X] [MeasurableSpace β]
    {a : X → α} (ha : Branches a) (f : α → X → β) (hf : ∀ x, Measurable (f x)) :
    Measurable (fun z => f (a z) z) := fun _ h => ha _ fun x => hf x h

private theorem Branches.event {X α : Type} [MeasurableSpace X] {a : X → α}
    (ha : Branches a) (F : α → Prop) : MeasurableSet {z | F (a z)} := by
  apply ha (fun x => {_z : X | F x})
  intro x
  by_cases h : F x <;> simp [h]

private theorem branches_of_meas {X α : Type} [MeasurableSpace X] [MeasurableSpace α]
    [Countable α] [MeasurableSingletonClass α] {a : X → α} (ha : Measurable a) : Branches a := by
  intro E hE
  have he : {z | z ∈ E (a z)} = ⋃ x, a ⁻¹' {x} ∩ E x := by ext z; simp
  rw [he]
  exact MeasurableSet.iUnion fun x => (ha (measurableSet_singleton x)).inter (hE x)

private theorem branch_cat {X α : Type} [MeasurableSpace X] [Countable α]
    (U : X → ℕ → ℝ) (hU : Measurable U) (out : X → List (α × ℝ)) (l : List α)
    (hl : ∀ z, (out z).map Prod.fst = l)
    (hw : ∀ i : Fin l.length, Measurable fun z =>
      ((out z)[i.val]'(by simpa only [← hl z, List.length_map] using i.isLt)).2) (i : ℕ) :
    Branches (fun z => catDraw (U z) (out z) i) := by
  letI : MeasurableSpace (Option α) := ⊤
  exact branches_of_meas ((ListCatCore.measurable_catDraw_fixedLabels out l hl hw i).comp
    (measurable_id.prodMk hU))

private theorem branch_cat_fixed {X α : Type} [MeasurableSpace X] [Countable α]
    (U : X → ℕ → ℝ) (hU : Measurable U) (out : List (α × ℝ)) (i : ℕ) :
    Branches (fun z => catDraw (U z) out i) :=
  branch_cat U hU _ _ (fun _ => rfl) (fun _ => measurable_const) i

private theorem branch_coin {X α : Type} [MeasurableSpace X] [Countable α]
    (U : X → ℕ → ℝ) (hU : Measurable U) (a b : α) (q : X → ℝ) (hq : Measurable q) (i : ℕ) :
    Branches (fun z => catDraw (U z) [(a,q z),(b,1-q z)] i) := by
  apply branch_cat U hU _ [a,b] (fun _ => rfl) _ i
  intro k
  fin_cases k <;> first | exact hq | exact measurable_const.sub hq

private theorem branch_sizes {X : Type} [MeasurableSpace X] {n p : ℕ}
    (D : Data n p) (ss : SamplerSettings p) (U : X → ℕ → ℝ) (hU : Measurable U) (b s i : ℕ) :
    Branches (fun z => drawBlockSizes D ss (U z) b s i) := by
  induction b generalizing s i with
  | zero => exact Branches.const _
  | succ b ih =>
    let outs := (List.range (min (blockN ss b).card s + 1)).map fun j =>
      (j, eBlock D ss b j * FTable D ss b (s-j) / FTable D ss (b+1) s)
    exact (branch_cat_fixed U hU outs i).bind _ fun a =>
      (ih (s-a.1.getD 0) a.2).map (fun r => (Function.update r.1 b (a.1.getD 0),r.2))

private theorem branch_subsets {X : Type} [MeasurableSpace X] {n p : ℕ}
    (D : Data n p) (ss : SamplerSettings p) (U : X → ℕ → ℝ) (hU : Measurable U)
    (js : ℕ → ℕ) (bs : List ℕ) (i : ℕ) : Branches (fun z => drawSubsets D ss (U z) js bs i) := by
  induction bs generalizing i with
  | nil => exact Branches.const _
  | cons b bs ih =>
    let outs := ((blockN ss b).powersetCard (js b)).toList.map fun x =>
      (x,rRatio D x / eBlock D ss b (js b))
    exact (branch_cat_fixed U hU outs i).bind _ fun a =>
      (ih a.2).map fun r => (a.1.getD ∅ ∪ r.1,r.2)

private theorem branch_backward {X : Type} [MeasurableSpace X] {n p : ℕ}
    (D : Data n p) (ss : SamplerSettings p) (U : X → ℕ → ℝ) (hU : Measurable U) (i : ℕ) :
    Branches (fun z => drawBackward D ss (U z) i) := by
  let outs := (List.range (Kc D+1)).map fun k =>
    (k,wPrior (pret D) k * FTable D ss ss.J k / D0Table D ss)
  exact (branch_cat_fixed U hU outs i).bind _ fun r =>
    (branch_sizes D ss U hU ss.J (r.1.getD 0) r.2).bind _ fun s =>
      branch_subsets D ss U hU s.1 (List.range ss.J) s.2

private theorem branch_order {X : Type} [MeasurableSpace X] {m : ℕ}
    (U : X → ℕ → ℝ) (hU : Measurable U) (d : Fin m) (rem : List (Fin m)) (k i : ℕ) :
    Branches (fun z => drawOrder (U z) d rem k i) := by
  induction k generalizing rem i with
  | zero => exact Branches.const _
  | succ k ih =>
    let outs := (List.range rem.length).map fun j => (j,(1 : ℝ)/rem.length)
    exact (branch_cat_fixed U hU outs i).bind _ fun a =>
      (ih (rem.eraseIdx (a.1.getD 0)) a.2).map fun r => (rem.getD (a.1.getD 0) d :: r.1,r.2)

private theorem meas_gamma {X : Type} [MeasurableSpace X] {n p : ℕ}
    (D : Data n p) (ss : SamplerSettings p) {φ : X → ℝ} (hφ : Measurable φ) (S : Finset (Fin p)) :
    Measurable fun z => gammaPhi D ss (φ z) S := by
  unfold gammaPhi
  split
  · exact measurable_const.mul (hφ.mul measurable_const).exp
  · exact measurable_const

private def swapFinish {p : ℕ} (u : ℕ → ℝ) (i : ℕ) (S S' : Finset (Fin p)) (a : ℝ) :
    Finset (Fin p) × Option (Finset (Fin p)) × ℕ :=
  let b := catDraw u [(true,a),(false,1-a)] i
  (if b.1 = some true then S' else S,none,b.2)

private def uniformFinish {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (φ : ℝ)
    (S : Finset (Fin p)) (j l : Option (Fin p)) (u : ℕ → ℝ) (i : ℕ) :=
  match j,l with
  | some j,some l =>
    let S' := insert l (S.erase j)
    swapFinish u i S S' (min 1 (gammaPhi D ss φ S' / gammaPhi D ss φ S))
  | _,_ => (S,none,i)

private def nbrFinish {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (φ : ℝ)
    (S : Finset (Fin p)) (j : Fin p) (l : Option (Fin p)) (u : ℕ → ℝ) (i : ℕ) :=
  match l with
  | none => (S,none,i)
  | some l =>
    let S' := insert l (S.erase j)
    swapFinish u i S S' (min 1 (gammaPhi D ss φ S' / gammaPhi D ss φ S *
      (((ss.graph.nbr j \ S).card : ℝ) / (ss.graph.nbr l \ S').card)))

private def nbrAfter {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (φ : ℝ)
    (S : Finset (Fin p)) (j : Option (Fin p)) (u : ℕ → ℝ) (i : ℕ) :=
  match j with
  | none => (S,none,i)
  | some j =>
    if ss.graph.nbr j \ S = ∅ then (S,none,i) else
    let r := catDraw u (((ss.graph.nbr j \ S).sort (· ≤ ·)).map
      fun l => (l,(1 : ℝ)/(ss.graph.nbr j \ S).card)) i
    nbrFinish D ss φ S j r.1 u r.2

private theorem branch_step {X : Type} [MeasurableSpace X] {n p : ℕ}
    (D : Data n p) (ss : SamplerSettings p) (U : X → ℕ → ℝ) (hU : Measurable U)
    (φ : X → ℝ) (hφ : Measurable φ) (l : StepLabel p ss.B) (S : Finset (Fin p)) (i : ℕ) :
    Branches (fun z => drawStep D ss (U z) (φ z) l S i) := by
  have hg := meas_gamma D ss hφ
  have finish (i : ℕ) (y : Finset (Fin p)) {q : X → ℝ} (hq : Measurable q) :
      Branches (fun z => swapFinish (U z) i S y (q z)) :=
    (branch_coin U hU true false q hq i).map (fun v => (if v.1 = some true then y else S,none,v.2))
  let J := (S.sort (· ≤ ·)).map fun j => (j,(1 : ℝ)/S.card)
  cases l with
  | gibbs j =>
    exact (branch_coin U hU (insert j S) (S.erase j) _ ((hg _).div ((hg _).add (hg _))) i).map
      (fun a => (a.1.getD S,none,a.2))
  | unifSwap =>
    by_cases h : S.card = 0 ∨ S.card = p
    · simpa only [drawStep,ite_eq_left h] using (Branches.const (X := X)
        (S,(none : Option (Finset (Fin p))),i))
    · have hu (j l : Option (Fin p)) (k : ℕ) :
          Branches (fun z => uniformFinish D ss (φ z) S j l (U z) k) := by
        cases j <;> cases l <;> first
          | exact Branches.const _
          | exact finish k _ (measurable_const.min ((hg _).div (hg _)))
      let L := ((Finset.univ \ S).sort (· ≤ ·)).map fun l => (l,(1 : ℝ)/((p : ℝ)-S.card))
      simp only [drawStep,ite_eq_right h]
      exact (branch_cat_fixed U hU J i).bind _ fun a =>
        (branch_cat_fixed U hU L a.2).bind _ fun b => hu a.1 b.1 b.2
  | nbrSwap _ =>
    by_cases h : S = ∅
    · simpa only [drawStep,ite_eq_left h] using (Branches.const (X := X)
        (S,(none : Option (Finset (Fin p))),i))
    · have hn (j : Option (Fin p)) (k : ℕ) :
          Branches (fun z => nbrAfter D ss (φ z) S j (U z) k) := by
        cases j with
        | none => exact Branches.const _
        | some j =>
          by_cases he : ss.graph.nbr j \ S = ∅
          · simpa only [nbrAfter,ite_eq_left he] using (Branches.const (X := X)
              (S,(none : Option (Finset (Fin p))),k))
          · have hl (l : Option (Fin p)) (t : ℕ) :
                Branches (fun z => nbrFinish D ss (φ z) S j l (U z) t) := by
              cases l with
              | none => exact Branches.const _
              | some l => exact finish t _ (measurable_const.min (((hg _).div (hg _)).mul measurable_const))
            simp only [nbrAfter,ite_eq_right he]
            exact (branch_cat_fixed U hU (((ss.graph.nbr j \ S).sort (· ≤ ·)).map
              fun l => (l,(1 : ℝ)/(ss.graph.nbr j \ S).card)) k).bind _ fun r => hl r.1 r.2
      simp only [drawStep,ite_eq_right h]
      exact (branch_cat_fixed U hU J i).bind _ fun a => hn a.1 a.2
  | indep =>
    exact (branch_backward D ss U hU i).bind _ fun a =>
      (branch_coin U hU true false (fun z => min 1 (Real.exp ((φ z)*(dFunc D ss a.1 - dFunc D ss S))))
        (measurable_const.min (hφ.mul measurable_const).exp) a.2).map
        (fun v => (if v.1 = some true then a.1 else S,some a.1,v.2))

private theorem branch_steps {X : Type} [MeasurableSpace X] {n p : ℕ}
    (D : Data n p) (ss : SamplerSettings p) (U : X → ℕ → ℝ) (hU : Measurable U)
    (φ : X → ℝ) (hφ : Measurable φ) (ls : List (Fin (mStar p ss.B))) (S : Finset (Fin p)) (i : ℕ) :
    Branches (fun z => runSteps D ss (U z) (φ z) ls S i) := by
  induction ls generalizing S i with
  | nil => exact Branches.const _
  | cons l ls ih =>
    exact (branch_step D ss U hU φ hφ (labelOf l) S i).bind _ fun a =>
      (ih a.1 a.2.2).map fun r => (a.1 :: r.1,a.2.1.or r.2.1,r.2.2)

private theorem branch_round {X : Type} [MeasurableSpace X] {n p : ℕ}
    (D : Data n p) (ss : SamplerSettings p) (U : X → ℕ → ℝ) (hU : Measurable U)
    (φ : X → ℝ) (hφ : Measurable φ) (S : Finset (Fin p)) (i : ℕ) :
    Branches (fun z => drawRound D ss (U z) (φ z) S i) := by
  let m := mStar p ss.B
  exact (branch_order U hU (dfltLabel p ss.B) (List.finRange m) m i).bind _ fun o =>
    (branch_steps D ss U hU φ hφ o.1 S o.2).map fun a =>
      ((fun k : Fin m => o.1.getD k.val (dfltLabel p ss.B),
        fun k : Fin (m+1) => (S :: a.1).getD k.val ∅,a.2.1.getD ∅),a.2.2)

private theorem seq_core {α β : Type} (f : β → ℕ → α × ℕ) (bs : List β) (i : ℕ) :
    seqMap f bs i = ListCatCore.seqMap f bs i := by
  induction bs generalizing i with
  | nil => rfl
  | cons b bs ih => simp only [seqMap, ListCatCore.seqMap, ih]

private theorem branch_seq {X α β : Type} [MeasurableSpace X] [Countable α]
    (f : X → β → ℕ → α × ℕ) (hf : ∀ b i, Branches (fun z => f z b i))
    (bs : List β) (i : ℕ) : Branches (fun z => seqMap (f z) bs i) := by
  letI : MeasurableSpace α := ⊤
  letI : MeasurableSpace (List α) := ⊤
  simp_rw [seq_core]
  exact branches_of_meas (ListCatCore.measurable_seqMap_discrete f
    (fun b j => (hf b j).meas (fun a _ => a) (fun _ => measurable_const)) bs _ measurable_const)

private theorem meas_sigma_elim {ι β : Type} {F : ι → Type} [∀ i, MeasurableSpace (F i)]
    [MeasurableSpace β] {f : Sigma F → β} (h : ∀ i, Measurable fun a => f ⟨i,a⟩) :
    Measurable f := by
  intro s hs
  exact MeasurableSpace.measurableSet_iInf.mpr (fun i => h i hs)

private theorem meas_grid_coord (t : ℕ) :
    Measurable (fun c : Calib => gridAt (glGrid c.1) t) := by
  refine (Measurable.comp (g := fun g : GridL => gridAt (glGrid g) t) ?_ measurable_fst)
  apply meas_sigma_elim
  intro T
  change Measurable (fun a : GridSpace T × ℕ => gridAt a.1 t)
  by_cases ht : t < T+1
  · simp only [gridAt, dite_eq_left ht]
    have hg : Measurable (fun a : GridSpace T × ℕ => a.1.val) :=
      measurable_subtype_coe.comp measurable_fst
    exact (measurable_pi_apply (X := fun _ : Fin (T+1) => ℝ) ⟨t, ht⟩).comp hg
  · simp only [gridAt, dite_eq_right ht]
    exact measurable_const

private theorem meas_calT : Measurable calT :=
  (meas_sigma_elim (f := glT) (fun _ => measurable_const)).comp measurable_fst

private theorem meas_calL : Measurable calL :=
  (meas_sigma_elim (f := glL) (fun _ => measurable_snd)).comp measurable_fst

private theorem meas_calN : Measurable calN := measurable_subtype_coe.comp measurable_snd


private def weight {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib)
    (t : ℕ) (a : Finset (Fin p)) : ℝ :=
  Real.exp ((gridAt (glGrid c.1) (t+1) - gridAt (glGrid c.1) t) * dFunc D ss a)

private theorem meas_weight {X : Type} [MeasurableSpace X] {n p : ℕ} (D : Data n p)
    (ss : SamplerSettings p) {C : X → Calib} (hC : Measurable C) (t : ℕ) (a : Finset (Fin p)) :
    Measurable fun z => weight D ss (C z) t a :=
  ((((meas_grid_coord (t+1)).comp hC).sub ((meas_grid_coord t).comp hC)).mul measurable_const).exp

private theorem meas_list_sum {X α : Type} [MeasurableSpace X] (f : X → α → ℝ)
    (hf : ∀ a, Measurable fun z => f z a) (xs : List α) :
    Measurable fun z => (xs.map (f z)).sum := by
  induction xs with
  | nil => exact measurable_const
  | cons x xs ih => exact (hf x).add ih

private def stageRounds {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (u : ℕ → ℝ)
    (c : Calib) (t N : ℕ) (pop : List (Finset (Fin p))) (i : ℕ) :=
  let G := weight D ss c t
  let ra := seqMap (fun _ k => catDraw u ((List.range N).map fun a =>
    (a,G (pop.getD a ∅) / (pop.map G).sum)) k) (List.range N) i
  seqMap (fun a k => drawRound D ss u (gridAt (glGrid c.1) (t+1)) (pop.getD a ∅) k)
    (ra.1.map fun a => a.getD 0) ra.2

private theorem branch_cat_weights {X α : Type} [MeasurableSpace X] [Countable α]
    (U : X → ℕ → ℝ) (hU : Measurable U) (labels : List α)
    (w : α → X → ℝ) (hw : ∀ a, Measurable (w a)) (i : ℕ) :
    Branches (fun z => catDraw (U z) (labels.map (fun a => (a, w a z))) i) := by
  let outs := fun z : X => labels.map fun a => (a, w a z)
  apply branch_cat U hU outs labels (by simp [outs, List.map_map, Function.comp_def]) _ i
  intro a
  simpa only [outs, List.getElem_map] using hw (labels[a.val]'(a.isLt))

private theorem branch_ancestors {X : Type} [MeasurableSpace X] {n p : ℕ} (D : Data n p)
    (ss : SamplerSettings p) (U : X → ℕ → ℝ) (hU : Measurable U)
    (C : X → Calib) (hC : Measurable C) (t N : ℕ) (pop : List (Finset (Fin p))) (i : ℕ) :
    let G := fun z => weight D ss (C z) t
    let outs := fun z => (List.range N).map fun a => (a,G z (pop.getD a ∅) / (pop.map (G z)).sum)
    Branches (fun z => seqMap (fun _ : ℕ => catDraw (U z) (outs z)) (List.range N) i) := by
  let G := fun z => weight D ss (C z) t
  let w := fun (a : ℕ) (z : X) => G z (pop.getD a ∅) / (pop.map (G z)).sum
  have hsum := meas_list_sum G (meas_weight D ss hC t) pop
  have hw (a : ℕ) : Measurable (w a) :=
    (meas_weight D ss hC t (pop.getD a ∅)).div hsum
  exact branch_seq (fun z (_ : ℕ) => catDraw (U z) ((List.range N).map fun a => (a, w a z)))
    (fun _ k => branch_cat_weights U hU (List.range N) w hw k) (List.range N) i

private theorem branch_stageRounds {X : Type} [MeasurableSpace X] {n p : ℕ} (D : Data n p)
    (ss : SamplerSettings p) (U : X → ℕ → ℝ) (hU : Measurable U)
    (C : X → Calib) (hC : Measurable C) (t N : ℕ) (pop : List (Finset (Fin p))) (i : ℕ) :
    Branches fun z => stageRounds D ss (U z) (C z) t N pop i := by
  let φ := fun z => gridAt (glGrid (C z).1) (t+1)
  have hφ : Measurable φ := (meas_grid_coord (t+1)).comp hC
  let rounds := fun (z : X) (a : ℕ) => drawRound D ss (U z) (φ z) (pop.getD a ∅)
  let run := fun (r : List (Option ℕ) × ℕ) (z : X) =>
    seqMap (rounds z) (r.1.map fun a => a.getD 0) r.2
  have hr (r : List (Option ℕ) × ℕ) : Branches (run r) :=
    branch_seq rounds (fun a k => branch_round D ss U hU φ hφ (pop.getD a ∅) k)
      (r.1.map fun a => a.getD 0) r.2
  exact (branch_ancestors D ss U hU C hC t N pop i).bind run hr

private abbrev Control (p m : ℕ) :=
  List (Finset (Fin p)) × List (RoundRecord p m) × List (Finset (Fin p)) × ℕ

private def control {p m : ℕ} (a : IslandState p m) : Control p m :=
  (a.pop, a.recs, a.props, a.idx)

private def roundControl {p m : ℕ} (props : List (Finset (Fin p)))
    (r : List (RoundRecord p m) × ℕ) : Control p m :=
  (r.1.map endState, r.1, props ++ r.1.map (fun a => a.2.2), r.2)

private def BorelState {X : Type} [MeasurableSpace X] {p m : ℕ} (st : X → IslandState p m) :=
  Branches (fun z => control (st z)) ∧ Measurable (fun z => (st z).prodF)

private theorem borel_stage {X : Type} [MeasurableSpace X] {n p : ℕ} (D : Data n p)
    (ss : SamplerSettings p) (U : X → ℕ → ℝ) (hU : Measurable U)
    (C : X → Calib) (hC : Measurable C) (t : ℕ) (st : X → IslandState p (mStar p ss.B))
    (hs : BorelState st) : BorelState fun z => stageStep D ss (U z) (C z) (st z) t := by
  let tag := fun z => (calN (C z), control (st z))
  have tags : Branches tag := (branches_of_meas (meas_calN.comp hC)).pair hs.1
  let next := fun (v : ℕ × Control p (mStar p ss.B)) (z : X) =>
    roundControl v.2.2.2.1 (stageRounds D ss (U z) (C z) t v.1 v.2.1 v.2.2.2.2)
  let factor := fun (v : ℕ × Control p (mStar p ss.B)) (z : X) =>
    (v.2.1.map (weight D ss (C z) t)).sum / (v.1 : ℝ)
  constructor
  · change Branches (fun z => next (tag z) z)
    exact tags.bind next fun v =>
      (branch_stageRounds D ss U hU C hC t v.1 v.2.1 v.2.2.2.2).map (roundControl v.2.2.2.1)
  · change Measurable (fun z => (st z).prodF * factor (tag z) z)
    exact hs.2.mul (tags.meas factor fun v =>
      (meas_list_sum (fun z => weight D ss (C z) t) (meas_weight D ss hC t) v.2.1).div_const (v.1 : ℝ))

private theorem borel_stages {X : Type} [MeasurableSpace X] {n p : ℕ} (D : Data n p)
    (ss : SamplerSettings p) (U : X → ℕ → ℝ) (hU : Measurable U)
    (C : X → Calib) (hC : Measurable C) (ts : List ℕ) (st : X → IslandState p (mStar p ss.B))
    (hs : BorelState st) :
    BorelState fun z => ts.foldl (stageStep D ss (U z) (C z)) (st z) := by
  induction ts generalizing st with
  | nil => exact hs
  | cons t ts ih => exact ih _ (borel_stage D ss U hU C hC t st hs)

private theorem branch_terms {X : Type} [MeasurableSpace X] {n p : ℕ} (D : Data n p)
    (ss : SamplerSettings p) (U : X → ℕ → ℝ) (hU : Measurable U) (ts : List ℕ)
    (st : List (List (RoundRecord p (mStar p ss.B))) × ℕ) :
    Branches fun z => ts.foldl (termStep D ss (U z)) st := by
  letI : MeasurableSpace (List (List (RoundRecord p (mStar p ss.B))) × ℕ) := ⊤
  have hs (a : List (List (RoundRecord p (mStar p ss.B))) × ℕ) (t : ℕ) :
      Branches (fun z => termStep D ss (U z) a t) := by
    let hr := branch_seq _ (fun (rs : List (RoundRecord p (mStar p ss.B))) i =>
      branch_round D ss U hU (fun _ => 1) measurable_const (endState (rs.getLastD (dfltRec p ss.B))) i)
      a.1 a.2
    exact hr.map fun r => (List.zipWith (fun xs x => xs ++ [x]) a.1 r.1,r.2)
  exact branches_of_meas (ListCatCore.measurable_foldl (fun z => termStep D ss (U z))
    (fun t => measurable_from_prod_countable_left (fun a =>
      (hs a t).meas (fun r _ => r) (fun _ => measurable_const))) ts _ measurable_const)

private theorem borel_island {X : Type} [MeasurableSpace X] {n p : ℕ} (D : Data n p)
    (ss : SamplerSettings p) (C : X → Calib) (hC : Measurable C)
    (U : X → ℕ → ℝ) (hU : Measurable U) :
    Measurable (fun z => (islandRun D ss (C z) (U z)).Zhat) ∧
    (∀ j, Measurable fun z => (islandRun D ss (C z) (U z)).pipHat j) ∧
    Branches (fun z => (islandRun D ss (C z) (U z)).draws) := by
  let starts := fun (N : ℕ) (z : X) => seqMap (fun (_ : ℕ) => drawBackward D ss (U z)) (List.range N) 0
  let r0 := fun z => starts (calN (C z)) z
  let st0 := fun z => (⟨(r0 z).1,1,[],(r0 z).1,(r0 z).2⟩ : IslandState p (mStar p ss.B))
  let stages := fun (T : ℕ) (z : X) => (List.range T).foldl (stageStep D ss (U z) (C z)) (st0 z)
  let st := fun z => stages (calT (C z)) z
  let tr := fun z => (List.range (calL (C z)+4)).foldl (termStep D ss (U z))
    ((st z).recs.map (fun a => [a]),(st z).idx)
  have hr₀ : Branches r0 := (branches_of_meas (meas_calN.comp hC)).bind starts
    fun N => branch_seq (fun z (_ : ℕ) => drawBackward D ss (U z))
      (fun _ k => branch_backward D ss U hU k) (List.range N) 0
  have h₀ : BorelState st0 := ⟨hr₀.map (fun a => (a.1,[],a.1,a.2)),measurable_const⟩
  have hT := branches_of_meas (meas_calT.comp hC)
  have hStages (T : ℕ) : BorelState (stages T) := borel_stages D ss U hU C hC (List.range T) st0 h₀
  have hs : BorelState st :=
    ⟨hT.bind (fun T z => control (stages T z)) (fun T => (hStages T).1),
      hT.meas (fun T z => (stages T z).prodF) (fun T => (hStages T).2)⟩
  have hL := branches_of_meas (meas_calL.comp hC)
  let terminal := fun (v : ℕ × Control p (mStar p ss.B)) (z : X) =>
    (List.range (v.1+4)).foldl (termStep D ss (U z)) (v.2.2.1.map (fun a => [a]), v.2.2.2.2)
  have ht : Branches tr := (hL.pair hs.1).bind terminal fun v =>
    branch_terms D ss U hU (List.range (v.1+4)) (v.2.2.1.map (fun a => [a]), v.2.2.2.2)
  have hz : Measurable (fun z => (mS D ∅ * Z0bar D ss) * (st z).prodF) :=
    measurable_const.mul hs.2
  refine ⟨hz, fun j => ?_, ?_⟩
  · let score := fun (v : ℕ × (List (List (RoundRecord p (mStar p ss.B))) × ℕ)) =>
      ((v.2.1.map (fun rs => fun s : Fin (v.1+5) => rs.getD s.val (dfltRec p ss.B))).map
        (hRec D ss v.1 j)).sum
    have hsum := (hL.pair ht).meas (fun v _ => score v) (fun _ => measurable_const)
    have hn := (measurable_of_countable (fun k : ℕ => (k : ℝ))).comp (meas_calN.comp hC)
    exact hsum.div hn
  · exact (hs.1.pair ht).map fun v =>
      v.1.2.2.1 ++ v.2.1.flatMap fun rs => (rs.drop 1).map (fun r => r.2.2)

theorem measurable_Wr {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p) (r : Fin R) :
    Measurable fun z : Calib × (Fin R → ℕ → ℝ) => Wr D ss z.1 z.2 r :=
  (borel_island D ss _ measurable_fst _ ((measurable_pi_apply r).comp measurable_snd)).1.div_const _

theorem measurable_Wpool {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p) :
    Measurable fun z : Calib × (Fin R → ℕ → ℝ) => Wpool D ss z.1 z.2 := by
  unfold Wpool ZhatPool
  apply Measurable.div_const
  apply Measurable.div_const
  exact Finset.measurable_sum _ fun r _ =>
    (borel_island D ss _ measurable_fst _ ((measurable_pi_apply r).comp measurable_snd)).1

theorem measurable_pipHatR {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p) (r : Fin R) (j : Fin p) :
    Measurable fun z : Calib × (Fin R → ℕ → ℝ) => pipHatR D ss z.1 z.2 r j :=
  (borel_island D ss _ measurable_fst _ ((measurable_pi_apply r).comp measurable_snd)).2.1 j

theorem measurable_pipHatPool {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p) (j : Fin p) :
    Measurable fun z : Calib × (Fin R → ℕ → ℝ) => pipHatPool D ss z.1 z.2 j :=
  (Finset.measurable_sum _ fun r _ => measurable_pipHatR D ss r j).div_const _

theorem measurable_draws_miss {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p)
    (r : Fin R) (S : Finset (Fin p)) : MeasurableSet {z : Calib × (Fin R → ℕ → ℝ) |
      ∀ a ∈ (islandRun D ss z.1 (z.2 r)).draws, a ≠ S} := by
  exact (borel_island D ss Prod.fst measurable_fst (fun z : Calib × (Fin R → ℕ → ℝ) => z.2 r)
    ((measurable_pi_apply r).comp measurable_snd)).2.2.event (fun l => ∀ a ∈ l, a ≠ S)

private theorem meas_calOf_map {R : ℕ} (k : ℕ) :
    Measurable (fun z : GridL × (Fin R → ℕ → ℝ) => (calOf z.1 k,z.2)) :=
  (measurable_fst.prodMk measurable_const).prodMk measurable_snd

private theorem meas_grid_section {R : ℕ} (k : ℕ)
    (f : Calib → (Fin R → ℕ → ℝ) → ℝ)
    (hf : Measurable (fun z : Calib × (Fin R → ℕ → ℝ) => f z.1 z.2)) :
    Measurable (fun z : GridL × (Fin R → ℕ → ℝ) => f (calOf z.1 k) z.2) :=
  hf.comp (meas_calOf_map (R := R) k)

theorem measurable_Wr_grid {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p) (k : ℕ) (r : Fin R) :
    Measurable fun z : GridL × (Fin R → ℕ → ℝ) => Wr D ss (calOf z.1 k) z.2 r :=
  meas_grid_section (R := R) k (fun c u => Wr D ss c u r) (measurable_Wr D ss r)

theorem measurable_Wpool_grid {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p) (k : ℕ) :
    Measurable fun z : GridL × (Fin R → ℕ → ℝ) => Wpool D ss (calOf z.1 k) z.2 :=
  meas_grid_section (R := R) k (fun c u => Wpool D ss c u) (measurable_Wpool D ss)

theorem measurable_pipHatR_grid {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p)
    (k : ℕ) (r : Fin R) (j : Fin p) :
    Measurable fun z : GridL × (Fin R → ℕ → ℝ) => pipHatR D ss (calOf z.1 k) z.2 r j :=
  meas_grid_section (R := R) k (fun c u => pipHatR D ss c u r j) (measurable_pipHatR D ss r j)

theorem measurable_pipHatPool_grid {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p) (k : ℕ) (j : Fin p) :
    Measurable fun z : GridL × (Fin R → ℕ → ℝ) => pipHatPool D ss (calOf z.1 k) z.2 j :=
  meas_grid_section (R := R) k (fun c u => pipHatPool D ss c u j) (measurable_pipHatPool D ss j)

theorem measurable_draws_miss_grid {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p)
    (k : ℕ) (r : Fin R) (S : Finset (Fin p)) : MeasurableSet {z : GridL × (Fin R → ℕ → ℝ) |
      ∀ a ∈ (islandRun D ss (calOf z.1 k) (z.2 r)).draws, a ≠ S} :=
  meas_calOf_map k (measurable_draws_miss D ss r S)

private theorem meas_vec {X : Type} [MeasurableSpace X] {p : ℕ}
    (a w : X → ℝ) (b : Fin p → X → ℝ) (ha : Measurable a) (hw : Measurable w) (hb : ∀ j, Measurable (b j)) :
    Measurable fun z => WithLp.toLp 2 (fun i : Fin (p+1) => a z * Matrix.vecCons (w z) (fun j => b j z) i) := by
  apply (MeasurableEquiv.toLp 2 (Fin (p+1) → ℝ)).measurable.comp
  apply Measurable.of_eval
  intro i
  refine Fin.cases ?_ (fun j => ?_) i
  · exact ha.mul hw
  · exact ha.mul (hb j)

private theorem meas_grid_scale {R : ℕ} (k : ℕ) :
    Measurable (fun z : GridL × (Fin R → ℕ → ℝ) => Real.sqrt (calN (calOf z.1 k) : ℝ)) := by
  change Measurable (fun _ : GridL × (Fin R → ℕ → ℝ) => Real.sqrt ((k + 1 : ℕ) : ℝ))
  exact measurable_const

theorem measurable_Vtil_grid {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p) (k : ℕ) (r : Fin R) :
    Measurable fun z : GridL × (Fin R → ℕ → ℝ) => Vtil D ss (calOf z.1 k) z.2 r :=
  meas_vec _ _ _ (meas_grid_scale (R := R) k) ((measurable_Wr_grid D ss k r).sub_const 1)
    (fun j => (measurable_pipHatR_grid D ss k r j).sub_const _)

theorem measurable_VtilPool_grid {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p) (k : ℕ) :
    Measurable fun z : GridL × (Fin R → ℕ → ℝ) => VtilPool D ss (calOf z.1 k) z.2 :=
  meas_vec _ _ _ (meas_grid_scale (R := R) k) ((measurable_Wpool_grid D ss k).sub_const 1)
    (fun j => (measurable_pipHatPool_grid D ss k j).sub_const _)

theorem measurable_evidence_section {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) :
    Measurable fun u : ℕ → ℝ => (islandRun D ss c u).Zhat / Zev D :=
  (borel_island D ss _ measurable_const _ measurable_id).1.div_const _

theorem measurable_Vtil_section {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p)
    (c : Calib) (r : Fin R) : Measurable fun u : ℕ → ℝ => Vtil D ss c (fun _ => u) r :=
  meas_vec _ _ _ measurable_const ((measurable_evidence_section D ss c).sub_const 1)
    (fun j => ((borel_island D ss _ measurable_const _ measurable_id).2.1 j).sub_const _)


/-! A continuation is tested against every event in the prefix at its incoming cursor.
This formulation also bounds outer probabilities of continuations. -/

private structure Source (Ω : Type w) [MeasurableSpace Ω] where
  P : Measure Ω
  U : Ω → ListCatCore.Stream
  iid : IsIIDUniformStream P U
  prob : IsProbabilityMeasure P

private def Source.test {Ω : Type w} [MeasurableSpace Ω] (s : Source Ω) (i : ℕ)
    (E : Set Ω) (b : ℝ≥0∞) : Prop :=
  ∀ A, ListCatCore.History s.U i A → s.P (A ∩ E) ≤ s.P A * b

private def Source.Rule {Ω : Type w} [MeasurableSpace Ω] (s : Source Ω) {α : Type}
    (f : ListCatCore.Machine α) (F : α → Prop) (q : ℝ≥0∞) : Prop :=
  ∀ (K : α → ℕ → Set Ω) (v : ℝ≥0∞), (∀ a, F a → ∀ j, s.test j (K a j) v) →
    ∀ i, s.test i {ω | let a := f (s.U ω) i; F a.1 ∧ ω ∈ K a.1 a.2} (q*v)

private theorem Source.rule_pure {Ω : Type w} [MeasurableSpace Ω] (s : Source Ω)
    {α : Type} (a : α) (F : α → Prop) : s.Rule (fun _ i => (a,i)) F 1 := by
  intro K v h i A hA
  by_cases ha : F a
  · simpa [ha] using h a ha i A hA
  · simp [ha]

private theorem Source.Rule.map {Ω : Type w} [MeasurableSpace Ω] {s : Source Ω}
    {α β : Type} {f : ListCatCore.Machine α} {F : α → Prop} {q : ℝ≥0∞}
    (hf : s.Rule f F q) (b : α → β) (G : β → Prop)
    (h : ∀ u i, G (b (f u i).1) → F (f u i).1) :
    s.Rule (fun u i => (b (f u i).1,(f u i).2)) G q := by
  intro K v hK i A hA
  let K' := fun a j => {ω | G (b a) ∧ ω ∈ K (b a) j}
  have hk (a) (_ : F a) (j) : s.test j (K' a j) v := by
    by_cases hg : G (b a)
    · simpa [K',hg] using hK (b a) hg j
    · intro B _; simp [K',hg]
  refine (measure_mono ?_).trans (hf K' v hk i A hA)
  exact fun ω hw => ⟨hw.1,h _ _ hw.2.1,hw.2⟩

private def chain {α β γ : Type} (f : ListCatCore.Machine α) (g : α → ListCatCore.Machine β)
    (b : α → β → γ) : ListCatCore.Machine γ := fun u i =>
  let x := f u i
  let y := g x.1 u x.2
  (b x.1 y.1,y.2)

private theorem Source.Rule.chain {Ω : Type w} [MeasurableSpace Ω] {s : Source Ω}
    {α β γ : Type} {f : ListCatCore.Machine α} {F : α → Prop} {q r : ℝ≥0∞}
    (hf : s.Rule f F q) (g : α → ListCatCore.Machine β) (G : α → β → Prop)
    (hg : ∀ a, F a → s.Rule (g a) (G a) r) (b : α → β → γ) (H : γ → Prop)
    (h : ∀ u i, H (b (f u i).1 (g (f u i).1 u (f u i).2).1) →
      F (f u i).1 ∧ G (f u i).1 (g (f u i).1 u (f u i).2).1) :
    s.Rule (StreamMachine.chain f g b) H (q*r) := by
  intro K v hK i A hA
  let K₂ := fun a y j => {ω | H (b a y) ∧ ω ∈ K (b a y) j}
  have h₂ a y (_ : G a y) j : s.test j (K₂ a y j) v := by
    by_cases hb : H (b a y)
    · simpa [K₂,hb] using hK _ hb j
    · intro B _; simp [K₂,hb]
  let K₁ := fun a k => {ω | let y := g a (s.U ω) k; G a y.1 ∧ ω ∈ K₂ a y.1 y.2}
  have h₁ a (ha : F a) j : s.test j (K₁ a j) (r*v) := hg a ha _ v (h₂ a) j
  rw [mul_assoc q r v]
  apply le_trans (measure_mono ?_) (hf K₁ (r*v) h₁ i A hA)
  intro ω hw
  obtain ⟨hx,hy⟩ := h (s.U ω) i hw.2.1
  exact ⟨hw.1,hx,hy,hw.2⟩

private theorem trace_total {Ω : Type w} [MeasurableSpace Ω] (s : Source Ω)
    {α : Type} {f : ListCatCore.Machine α} (a : ListCatCore.StreamStep.{w} f) :
    letI := a.finite
    ∑ t, a.mass t = 1 := by
  classical
  letI := a.finite
  letI := s.prob
  have h := a.measure s.P s.U s.iid 0 univ (ListCatCore.History.univ _ _) univ
  simpa using h.symm

private theorem rule_of_trace {Ω : Type w} [MeasurableSpace Ω] (s : Source Ω)
    {α : Type} {f : ListCatCore.Machine α} (a : ListCatCore.StreamStep.{w} f)
    (F : α → Prop) (q : ℝ≥0∞)
    (hq :
      letI := a.finite
      letI := Classical.propDecidable
      (∑ t, if F (a.answer t) then a.mass t else 0) ≤ q) : s.Rule f F q := by
  classical
  letI := a.finite
  intro K v hK i A hA
  let T := Finset.univ.filter fun t => F (a.answer t)
  let B := fun t => A ∩ {ω | a.choose (s.U ω) i = t}
  let E := fun t => B t ∩ K (a.answer t) (i+a.reads t)
  have he : A ∩ {ω | let x := f (s.U ω) i; F x.1 ∧ ω ∈ K x.1 x.2} ⊆ ⋃ t ∈ T, E t := by
    intro ω hw
    rcases hw with ⟨hAω,hw⟩
    simp only [mem_ofPred_eq, a.run_eq] at hw
    exact mem_iUnion.mpr ⟨a.choose (s.U ω) i,mem_iUnion.mpr
      ⟨Finset.mem_filter.mpr ⟨Finset.mem_univ _,hw.1⟩,⟨hAω,rfl⟩,hw.2⟩⟩
  have hB t : ListCatCore.History s.U (i+a.reads t) (B t) :=
    (hA.mono (Nat.le_add_right _ _)).inter (a.stopped s.U i t)
  have ht : ∑ t ∈ T, a.mass t ≤ q := by simpa [T,Finset.sum_filter] using hq
  calc
    _ ≤ s.P (⋃ t ∈ T, E t) := measure_mono he
    _ ≤ ∑ t ∈ T, s.P (E t) := measure_biUnion_finset_le _ _
    _ ≤ ∑ t ∈ T, (s.P A * a.mass t) * v := by
      apply Finset.sum_le_sum
      intro t h
      have hh := hK _ (Finset.mem_filter.mp h).2 _ (B t) (hB t)
      simpa only [B, a.law s.P s.U s.iid i A hA] using hh
    _ = s.P A * ((∑ t ∈ T, a.mass t)*v) := by
      rw [← Finset.sum_mul, ← Finset.mul_sum, mul_assoc]
    _ ≤ _ := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right ht (zero_le v)) (zero_le _)

private theorem rule_backward {Ω : Type w} [MeasurableSpace Ω] (s : Source Ω)
    {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (hD : ValidData D)
    (hB : BackwardLawHyp.{w} D ss) (S : Finset (Fin p)) :
    s.Rule (drawBackward D ss) (· ≠ S) (ENNReal.ofReal (1 - pi0 D ss S)) := by
  classical
  let a := hB.step
  letI := a.finite
  apply rule_of_trace s a
  let massOf := fun (F : Finset (Fin p) → Prop) =>
    ∑ t : a.Trace, @ite ℝ≥0∞ (F (a.answer t)) (Classical.propDecidable _) (a.mass t) 0
  change massOf (· ≠ S) ≤ ENNReal.ofReal (1 - pi0 D ss S)
  have hmass : massOf (· = S) = ENNReal.ofReal (pi0 D ss S) := hB.mass S
  have hadd : massOf (· ≠ S) + massOf (· = S) = 1 := by
    dsimp only [massOf]
    rw [← Finset.sum_add_distrib, ← trace_total s a]
    exact Finset.sum_congr rfl fun t _ => by by_cases h : a.answer t = S <;> simp [h]
  rw [hmass] at hadd
  rw [ENNReal.ofReal_sub _ (Positive.pi0_nonneg D ss hD S), ENNReal.ofReal_one]
  exact ((ENNReal.cancel_of_ne (by simp : ENNReal.ofReal (pi0 D ss S) ≠ ⊤)).tsub_eq_of_eq_add
    hadd.symm).symm.le

private theorem catIndex_eq_core (ps : List ℝ) (x : ℝ) :
    catIndex ps x = ListCatCore.catIndex ps x := rfl

private theorem catDraw_eq_core {α : Type} (u : ℕ → ℝ) (outs : List (α × ℝ)) (i : ℕ) :
    catDraw u outs i = ListCatCore.catDraw u outs i := by
  simp only [catDraw, ListCatCore.catDraw, catIndex_eq_core]

private theorem drawOrder_eq_core {m : ℕ} (u : ℕ → ℝ) (d : Fin m) (ls : List (Fin m)) (k i : ℕ) :
    drawOrder u d ls k i = ListCatCore.drawOrder u d ls k i := by
  induction k generalizing ls i with
  | zero => rfl
  | succ k ih => simp only [drawOrder, ListCatCore.drawOrder, catDraw_eq_core, ih]

/-- For an unscored draw only its partition and cursor matter. The interval masses
work for any weight list, including empty lists and impossible incoming states. -/
private def rawCat {α : Type} (outs : List (α × ℝ)) :
    ListCatCore.StreamStep.{w} (fun u i => catDraw u outs i) := by
  classical
  change ListCatCore.StreamStep.{w} (fun u i => ListCatCore.catDraw u outs i)
  by_cases hl : outs.length ≤ 1
  · simpa only [ListCatCore.catDraw, ite_eq_left hl] using
      (ListCatCore.StreamStep.pure.{w} (outs.head?.map Prod.fst))
  · have hn : outs ≠ [] := by intro he; simp [he] at hl
    let pick := fun x => (⟨ListCatCore.catIndex (outs.map Prod.snd) x,
      by simpa using ListCatCore.catIndex_lt (outs.map Prod.snd) (by simpa using hn) x⟩ : Fin outs.length)
    have hm (t : Fin outs.length) : MeasurableSet {x | pick x = t} := by
      simp only [pick, Fin.ext_iff]
      exact measurableSet_eq_fun (ListCatCore.measurable_catIndex (fun _ : ℝ => outs.map Prod.snd)
        _ (fun _ => rfl) (fun _ => measurable_const) id measurable_id) measurable_const
    exact {
      Trace := Fin outs.length
      finite := inferInstance
      choose := fun u i => pick (u i)
      answer := fun t => some outs[t.val].1
      reads := fun _ => 1
      mass := fun t => (volume.restrict (Ico (0 : ℝ) 1)) {x | pick x = t}
      run_eq := fun u i => Prod.ext (ListCatCore.catDraw_index u outs hn i)
        (by simpa [hl] using ListCatCore.catDraw_cursor u outs i)
      local_eq := fun u v i h => congrArg pick (h i le_rfl (by omega)).symm
      stopped := fun U i t => ListCatCore.History.coord U i (hm t)
      law := fun P U hu i A hA t => ListCatCore.fresh_coord P U hu i hA (hm t) }

private theorem rule_skip {Ω : Type w} [MeasurableSpace Ω] (s : Source Ω) {α : Type}
    {f : ListCatCore.Machine α} (a : ListCatCore.StreamStep.{w} f) : s.Rule f (fun _ => True) 1 :=
  rule_of_trace s a _ _ (by
    classical
    simpa only [ite_true] using (trace_total s a).le)

private def orderTrace {m : ℕ} (d : Fin m) (rem : List (Fin m)) (k : ℕ) :
    ListCatCore.StreamStep.{w} (fun u i => drawOrder u d rem k i) := by
  induction k generalizing rem with
  | zero => exact ListCatCore.StreamStep.pure []
  | succ k ih =>
    exact (rawCat ((List.range rem.length).map fun y => (y,(1 : ℝ)/rem.length))).bind
      fun a => (ih (rem.eraseIdx (a.getD 0))).map (List.cons (rem.getD (a.getD 0) d))

private theorem order_perm {m : ℕ} (u : ℕ → ℝ) (d : Fin m) (ls : List (Fin m)) (k i : ℕ)
    (hk : ls.length = k) : (drawOrder u d ls k i).1.Perm ls := by
  rw [drawOrder_eq_core]
  exact (ListCatCore.drawOrder_perm_cursor u d ls k i hk).1


private def stepPacket {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (φ : ℝ)
    (l : StepLabel p ss.B) (x : Finset (Fin p)) : ListCatCore.Machine (Finset (Fin p) × Option (Finset (Fin p))) :=
  fun u i => let a := drawStep D ss u φ l x i; ((a.1,a.2.1),a.2.2)

private def stepsPacket {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (φ : ℝ)
    (ls : List (Fin (mStar p ss.B))) (x : Finset (Fin p)) :
    ListCatCore.Machine (List (Finset (Fin p)) × Option (Finset (Fin p))) :=
  fun u i => let a := runSteps D ss u φ ls x i; ((a.1,a.2.1),a.2.2)

private def acceptTrace {p : ℕ} (a : ℝ) (x y : Finset (Fin p)) (o : Option (Finset (Fin p))) :=
  (rawCat.{w} [(true,a),(false,1-a)]).map (fun r => (if r = some true then y else x,o))

private def pack {α β : Type} (a : α × β × ℕ) : (α × β) × ℕ := ((a.1,a.2.1),a.2.2)

private def stepTrace {n p : ℕ} (D : Data n p) (ss : SamplerSettings p)
    (hB : BackwardLawHyp.{w} D ss) (φ : ℝ) (l : StepLabel p ss.B) (x : Finset (Fin p)) :
    ListCatCore.StreamStep.{w} (stepPacket D ss φ l x) := by
  let J := (x.sort (· ≤ ·)).map fun j => (j,(1 : ℝ)/x.card)
  cases l with
  | gibbs j =>
    let o := oProb D ss φ j x
    exact (rawCat [(insert j x,o),(x.erase j,1-o)]).map (fun r => (r.getD x,none))
  | unifSwap =>
    change ListCatCore.StreamStep.{w} (fun u i => pack (drawStep D ss u φ .unifSwap x i))
    by_cases h : x.card = 0 ∨ x.card = p
    · simpa only [drawStep,ite_eq_left h,pack] using
        (ListCatCore.StreamStep.pure.{w} (x,(none : Option (Finset (Fin p)))))
    · have hu (a b : Option (Fin p)) :
          ListCatCore.StreamStep.{w} (fun u i => pack (uniformFinish D ss φ x a b u i)) := by
        cases a <;> cases b <;> first
          | exact ListCatCore.StreamStep.pure (x,none)
          | exact acceptTrace _ x _ none
      let L := ((Finset.univ \ x).sort (· ≤ ·)).map fun l => (l,(1 : ℝ)/((p : ℝ)-x.card))
      simp only [drawStep,ite_eq_right h]
      exact (rawCat J).bind fun a => (rawCat L).bind (hu a)
  | nbrSwap k =>
    change ListCatCore.StreamStep.{w} (fun u i => pack (drawStep D ss u φ (.nbrSwap k) x i))
    by_cases h : x = ∅
    · simpa only [drawStep,ite_eq_left h,pack] using
        (ListCatCore.StreamStep.pure.{w} (x,(none : Option (Finset (Fin p)))))
    · have hj (a : Option (Fin p)) :
          ListCatCore.StreamStep.{w} (fun u i => pack (nbrAfter D ss φ x a u i)) := by
        cases a with
        | none => exact ListCatCore.StreamStep.pure (x,none)
        | some j =>
          by_cases he : ss.graph.nbr j \ x = ∅
          · simp only [nbrAfter,ite_eq_left he]
            exact ListCatCore.StreamStep.pure (x,none)
          · have hl (b : Option (Fin p)) :
                ListCatCore.StreamStep.{w} (fun u i => pack (nbrFinish D ss φ x j b u i)) := by
              cases b with
              | none => exact ListCatCore.StreamStep.pure (x,none)
              | some l => exact acceptTrace _ x _ none
            simp only [nbrAfter,ite_eq_right he]
            exact (rawCat (((ss.graph.nbr j \ x).sort (· ≤ ·)).map fun l =>
              (l,(1 : ℝ)/(ss.graph.nbr j \ x).card))).bind hl
      simp only [drawStep,ite_eq_right h]
      exact (rawCat J).bind hj
  | indep =>
    exact hB.step.bind fun y =>
      acceptTrace (min 1 (Real.exp (φ*(dFunc D ss y - dFunc D ss x)))) x y (some y)

private def stepsTrace {n p : ℕ} (D : Data n p) (ss : SamplerSettings p)
    (hB : BackwardLawHyp.{w} D ss) (φ : ℝ) (ls : List (Fin (mStar p ss.B))) (x : Finset (Fin p)) :
    ListCatCore.StreamStep.{w} (stepsPacket D ss φ ls x) := by
  induction ls generalizing x with
  | nil => exact ListCatCore.StreamStep.pure ([],none)
  | cons l ls ih =>
    exact (stepTrace D ss hB φ (labelOf l) x).bind fun a =>
      (ih a.1).map fun r => (a.1 :: r.1,a.2.or r.2)

private theorem no_proposal {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (φ : ℝ)
    (u : ℕ → ℝ) (i : ℕ) (x : Finset (Fin p)) {l : StepLabel p ss.B} (hl : l ≠ .indep) :
    (stepPacket D ss φ l x u i).1.2 = none := by
  cases l <;> simp_all only [stepPacket,drawStep,ne_eq,not_true_eq_false]
  all_goals repeat' first | split | rfl

private theorem rule_steps {Ω : Type w} [MeasurableSpace Ω] (s : Source Ω)
    {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (hD : ValidData D)
    (hB : BackwardLawHyp.{w} D ss) (φ : ℝ) (S x : Finset (Fin p)) (ls : List (Fin (mStar p ss.B)))
    (hm : ∃ l ∈ ls, labelOf l = StepLabel.indep (p := p) (B := ss.B)) :
    s.Rule (stepsPacket D ss φ ls x) (fun y => y.2 ≠ some S) (ENNReal.ofReal (1-pi0 D ss S)) := by
  classical
  induction ls generalizing x with
  | nil => simp at hm
  | cons l ls ih =>
    let merge := fun (a : Finset (Fin p) × Option (Finset (Fin p)))
        (r : List (Finset (Fin p)) × Option (Finset (Fin p))) => (a.1 :: r.1,a.2.or r.2)
    by_cases hl : labelOf l = StepLabel.indep (p := p) (B := ss.B)
    · have hs : s.Rule (stepPacket D ss φ (labelOf l) x) (fun a => a.2 ≠ some S)
          (ENNReal.ofReal (1-pi0 D ss S)) := by
        rw [hl]
        let acc := fun y => acceptTrace.{w} (min 1 (Real.exp (φ*(dFunc D ss y - dFunc D ss x)))) x y (some y)
        simpa only [mul_one] using! (rule_backward s D ss hD hB S).chain _
          (fun _ _ => True) (fun y _ => rule_skip s (acc y)) (fun _ a => a)
          (fun a => a.2 ≠ some S) (by
            intro u i h
            exact ⟨fun he => h (congrArg some he),trivial⟩)
      simpa only [mul_one] using! hs.chain (fun a => stepsPacket D ss φ ls a.1)
        (fun _ _ => True) (fun a _ => rule_skip s (stepsTrace D ss hB φ ls a.1))
        merge (fun y => y.2 ≠ some S) (by
          intro u i h
          exact ⟨fun he => h (by simp [merge,he]),trivial⟩)
    · have ht : ∃ k ∈ ls, labelOf k = StepLabel.indep (p := p) (B := ss.B) := by
        obtain ⟨k,hk,he⟩ := hm
        rcases List.mem_cons.mp hk with rfl | hk
        · contradiction
        · exact ⟨k,hk,he⟩
      simpa only [one_mul] using! (rule_skip s (stepTrace D ss hB φ (labelOf l) x)).chain
        (fun a => stepsPacket D ss φ ls a.1) (fun _ y => y.2 ≠ some S) (fun a _ => ih a.1 ht)
        merge (fun y => y.2 ≠ some S) (by
          intro u i h
          exact ⟨trivial,by simpa only [merge,no_proposal D ss φ u i x hl,Option.none_or] using h⟩)

private theorem rule_round {Ω : Type w} [MeasurableSpace Ω] (s : Source Ω)
    {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (hD : ValidData D) (hB : BackwardLawHyp.{w} D ss)
    (φ : ℝ) (S x : Finset (Fin p)) :
    s.Rule (fun u => drawRound D ss u φ x) (fun r => r.2.2 ≠ S) (ENNReal.ofReal (1-pi0 D ss S)) := by
  let m := mStar p ss.B
  let d := dfltLabel p ss.B
  let o := orderTrace.{w} d (List.finRange m) m
  let mark : Fin m := ⟨p+ss.B+1,by dsimp [m,mStar]; omega⟩
  have hm : labelOf mark = StepLabel.indep (p := p) (B := ss.B) := by
    simp [labelOf,mark,show ¬ p+ss.B+1 < p by omega,show p+ss.B+1 ≠ p by omega,
      show ¬ p+ss.B+1 < p+1+ss.B by omega]
  have ha : s.Rule (fun u i => drawOrder u d (List.finRange m) m i) (fun ls => mark ∈ ls) 1 :=
    (rule_skip s o).map id (fun ls => mark ∈ ls) (fun _ _ _ => trivial)
  let b := fun (ls : List (Fin m)) (a : List (Finset (Fin p)) × Option (Finset (Fin p))) =>
    ((fun k : Fin m => ls.getD k.val d), (fun k : Fin (m+1) => (x :: a.1).getD k.val ∅), a.2.getD ∅)
  simpa only [one_mul] using! ha.chain (fun ls => stepsPacket D ss φ ls x)
    (fun _ a => a.2 ≠ some S) (fun ls h => rule_steps s D ss hD hB φ S x ls ⟨mark,h,hm⟩)
    b (fun r => r.2.2 ≠ S) (by
      intro u i h
      refine ⟨(order_perm u d (List.finRange m) m i (by simp)).mem_iff.mpr (List.mem_finRange mark),?_⟩
      intro he
      apply h
      simp [b,he])

private theorem rule_seq {Ω : Type w} [MeasurableSpace Ω] (s : Source Ω) {α β : Type}
    (f : β → ListCatCore.Machine α) (F : α → Prop) (q : ℝ≥0∞) (hf : ∀ b, s.Rule (f b) F q)
    (bs : List β) : s.Rule (fun u i => seqMap (fun b => f b u) bs i)
      (fun xs => ∀ a ∈ xs, F a) (q^bs.length) := by
  induction bs with
  | nil =>
    rw [List.length_nil, pow_zero]
    exact s.rule_pure ([] : List α) (fun xs => ∀ a ∈ xs, F a)
  | cons b bs ih =>
    simpa only [List.length_cons,pow_succ',seqMap,chain] using
      (hf b).chain (fun _ u i => seqMap (fun b => f b u) bs i) (fun _ xs => ∀ a ∈ xs, F a)
        (fun _ _ => ih) List.cons (fun xs => ∀ a ∈ xs, F a)
        (by intro u i h; simpa only [List.forall_mem_cons] using h)


private theorem Source.Rule.atEnd {Ω : Type w} [MeasurableSpace Ω] {s : Source Ω}
    {α : Type} {f : ListCatCore.Machine α} {F : α → Prop} {q : ℝ≥0∞} (h : s.Rule f F q) :
    s.Rule (fun u i => (f u i,(f u i).2)) (fun r => F r.1) q := by
  intro K v hK
  exact h (fun x j => K (x,j) j) v (fun x hx j => hK (x,j) hx j)

private def stagePacket {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib)
    (st : IslandState p (mStar p ss.B)) (t : ℕ) : ListCatCore.Machine (IslandState p (mStar p ss.B)) :=
  fun u i => let a := stageStep D ss u c {st with idx := i} t; (a,a.idx)

private def stagesPacket {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib)
    (st : IslandState p (mStar p ss.B)) (ts : List ℕ) : ListCatCore.Machine (IslandState p (mStar p ss.B)) :=
  fun u i => let a := ts.foldl (stageStep D ss u c) {st with idx := i}; (a,a.idx)

private theorem props_persist {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib)
    (st : IslandState p (mStar p ss.B)) (ts : List ℕ) (u : ℕ → ℝ) :
    ∀ a ∈ st.props, a ∈ (ts.foldl (stageStep D ss u c) st).props := by
  induction ts generalizing st with
  | nil => exact fun _ h => h
  | cons t ts ih =>
    intro a ha
    exact ih _ a (List.mem_append_left _ ha)

private theorem rule_stage {Ω : Type w} [MeasurableSpace Ω] (s : Source Ω)
    {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (hD : ValidData D)
    (hB : BackwardLawHyp.{w} D ss) (c : Calib) (S : Finset (Fin p))
    (st : IslandState p (mStar p ss.B)) (t : ℕ) :
    s.Rule (stagePacket D ss c st t) (fun a => S ∉ a.props)
      (ENNReal.ofReal (1-pi0 D ss S) ^ calN c) := by
  let N := calN c
  let q := ENNReal.ofReal (1-pi0 D ss S)
  let φ := gridAt (glGrid c.1) (t+1)
  let G := weight D ss c t
  let outs := (List.range N).map fun k => (k,G (st.pop.getD k ∅)/(st.pop.map G).sum)
  let a := fun (u : ℕ → ℝ) i => seqMap (fun (_ : ℕ) => fun j => catDraw u outs j) (List.range N) i
  have ha : s.Rule a (fun ys => ys.length = N) 1 := by
    have h := rule_seq s (fun (_ : ℕ) u j => catDraw u outs j) (fun _ => True) 1
      (fun _ => rule_skip s (rawCat outs)) (List.range N)
    have hr := h.map id (fun ys => ys.length = N) (fun _ _ _ _ _ => trivial)
    rw [one_pow] at hr
    exact hr
  let g := fun (ys : List (Option ℕ)) (u : ℕ → ℝ) i =>
    seqMap (fun k => drawRound D ss u φ (st.pop.getD k ∅)) (ys.map fun x => x.getD 0) i
  have hg (ys : List (Option ℕ)) (hy : ys.length = N) :
      s.Rule (fun u i => (g ys u i,(g ys u i).2))
        (fun a => ∀ r ∈ a.1, r.2.2 ≠ S) (q^N) := by
    have hr := (rule_seq s (fun k u => drawRound D ss u φ (st.pop.getD k ∅))
      (fun r : RoundRecord p (mStar p ss.B) => r.2.2 ≠ S) q
      (fun k => rule_round s D ss hD hB φ S (st.pop.getD k ∅)) (ys.map fun x => x.getD 0)).atEnd
    rw [List.length_map, hy] at hr
    exact hr
  let b := fun (_ : List (Option ℕ)) (r : List (RoundRecord p (mStar p ss.B)) × ℕ) =>
    (⟨r.1.map endState,st.prodF*((st.pop.map G).sum/N),r.1,st.props ++ r.1.map (fun a => a.2.2),r.2⟩ :
      IslandState p (mStar p ss.B))
  simpa only [one_mul] using! ha.chain (fun ys u i => (g ys u i,(g ys u i).2)) _ hg b
    (fun r => S ∉ r.props) (by
      intro u i h
      refine ⟨by simp [a,seq_length],?_⟩
      intro r hr he
      apply h
      exact List.mem_append_right _ (List.mem_map.mpr ⟨r,hr,he⟩))

private theorem rule_stages {Ω : Type w} [MeasurableSpace Ω] (s : Source Ω)
    {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (hD : ValidData D)
    (hB : BackwardLawHyp.{w} D ss) (c : Calib) (S : Finset (Fin p))
    (ts : List ℕ) (st : IslandState p (mStar p ss.B)) :
    s.Rule (stagesPacket D ss c st ts) (fun a => S ∉ a.props)
      (ENNReal.ofReal (1-pi0 D ss S) ^ (ts.length * calN c)) := by
  induction ts generalizing st with
  | nil =>
    intro K v hK i A hA
    by_cases h : S ∈ st.props
    · simp [stagesPacket,h]
    · simpa [stagesPacket,h] using hK {st with idx := i} h i A hA
  | cons t ts ih =>
    simpa only [List.length_cons,Nat.succ_mul,pow_add,mul_comm] using!
      (rule_stage s D ss hD hB c S st t).chain (fun a => stagesPacket D ss c a ts)
        (fun _ a => S ∉ a.props) (fun a _ => ih a) (fun _ b => b) (fun a => S ∉ a.props)
        (by
          intro u i h
          let a := (stagePacket D ss c st t u i).1
          exact ⟨fun hm => h (props_persist D ss c a ts u S hm),h⟩)

private def Clean {α : Type} (F : α → Prop) (xss : List (List α)) : Prop :=
  ∀ xs ∈ xss, ∀ x ∈ xs.drop 1, F x

private theorem clean_zip {α : Type} (F : α → Prop) (xs : List (List α)) (ys : List α)
    (hlen : xs.length = ys.length) (hne : ∀ x ∈ xs, x ≠ []) :
    Clean F (List.zipWith (fun x y => x ++ [y]) xs ys) ↔ Clean F xs ∧ ∀ y ∈ ys, F y := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp_all [Clean]
  | cons x xs ih =>
    cases ys with
    | nil => simp at hlen
    | cons y ys =>
      have ht := ih ys (by simpa using hlen) (fun a ha => hne a (by simp [ha]))
      cases x with
      | nil => exact False.elim (hne [] (by simp) rfl)
      | cons a as =>
        simp only [Clean,List.zipWith_cons_cons,List.cons_append,List.forall_mem_cons,
          List.drop_succ_cons,List.drop_zero,List.forall_mem_append] at ht ⊢
        tauto

private theorem term_shape {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (u : ℕ → ℝ)
    (xs : List (List (RoundRecord p (mStar p ss.B)))) (i t : ℕ) :
    let z := (termStep D ss u (xs,i) t).1
    z.length = xs.length ∧ ∀ x ∈ z, x ≠ [] := by
  let f := fun (rs : List (RoundRecord p (mStar p ss.B))) j =>
    drawRound D ss u 1 (endState (rs.getLastD (dfltRec p ss.B))) j
  let ys := (seqMap f xs i).1
  have hl : ys.length = xs.length := seq_length f xs i
  change (List.zipWith (fun x y => x ++ [y]) xs ys).length = xs.length ∧ _
  constructor
  · simp [hl]
  · have hn {α : Type} (as : List (List α)) (bs : List α) :
        ∀ x ∈ List.zipWith (fun x y => x ++ [y]) as bs, x ≠ [] := by
      induction as generalizing bs with
      | nil => simp
      | cons a as ih =>
        cases bs with
        | nil => simp
        | cons b bs =>
          rw [List.zipWith_cons_cons, List.forall_mem_cons]
          exact ⟨by simp, ih bs⟩
    exact hn xs ys

private theorem term_clean_prev {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (u : ℕ → ℝ)
    (F : RoundRecord p (mStar p ss.B) → Prop) (ts : List ℕ)
    (st : List (List (RoundRecord p (mStar p ss.B))) × ℕ) (hn : ∀ x ∈ st.1, x ≠ []) :
    Clean F (ts.foldl (termStep D ss u) st).1 → Clean F st.1 := by
  induction ts generalizing st with
  | nil => exact id
  | cons t ts ih =>
    intro h
    have hc := ih (termStep D ss u st t) (term_shape D ss u st.1 st.2 t).2 h
    exact ((clean_zip F st.1 _ (seq_length ..).symm hn).mp hc).1

private theorem rule_terms {Ω : Type w} [MeasurableSpace Ω] (s : Source Ω)
    {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (hD : ValidData D)
    (hB : BackwardLawHyp.{w} D ss) (S : Finset (Fin p)) (ts : List ℕ)
    (xs : List (List (RoundRecord p (mStar p ss.B)))) (hn : ∀ x ∈ xs, x ≠ []) :
    s.Rule (fun u i => ts.foldl (termStep D ss u) (xs,i)) (Clean (fun r => r.2.2 ≠ S))
      (ENNReal.ofReal (1-pi0 D ss S) ^ (ts.length * xs.length)) := by
  let F := fun r : RoundRecord p (mStar p ss.B) => r.2.2 ≠ S
  let q := ENNReal.ofReal (1-pi0 D ss S)
  induction ts generalizing xs with
  | nil => simpa using s.rule_pure xs (Clean F)
  | cons t ts ih =>
    let f := fun (rs : List (RoundRecord p (mStar p ss.B))) (u : ℕ → ℝ) =>
      drawRound D ss u 1 (endState (rs.getLastD (dfltRec p ss.B)))
    let Z := fun ys => List.zipWith (fun x y => x ++ [y]) xs ys
    let G := fun (ys : List (List (RoundRecord p (mStar p ss.B)))) =>
      Clean F ys ∧ ys.length = xs.length ∧ ∀ x ∈ ys, x ≠ []
    have hr := rule_seq s f F q (fun rs => rule_round s D ss hD hB 1 S _) xs
    have h₁ : s.Rule (fun u i => termStep D ss u (xs,i) t) G (q^xs.length) :=
      hr.map Z G (fun u i h => ((clean_zip F xs _ (seq_length ..).symm hn).mp h.1).2)
    have h₂ (ys) (h : G ys) : s.Rule (fun u i => ts.foldl (termStep D ss u) (ys,i))
        (Clean F) (q^(ts.length * xs.length)) := by simpa only [h.2.1] using ih ys h.2.2
    simpa only [List.length_cons,Nat.succ_mul,pow_add,mul_comm] using!
      h₁.chain (fun ys u i => ts.foldl (termStep D ss u) (ys,i)) (fun _ => Clean F) h₂
        (fun _ b => b) (Clean F) (by
          intro u i h
          have hs := term_shape D ss u xs i t
          exact ⟨⟨term_clean_prev D ss u F ts (termStep D ss u (xs,i) t) hs.2 h,hs⟩,h⟩)


private theorem rule_island {Ω : Type w} [MeasurableSpace Ω] (s : Source Ω)
    {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (hD : ValidData D)
    (hB : BackwardLawHyp.{w} D ss) (c : Calib) (S : Finset (Fin p)) :
    ∃ f : ListCatCore.Machine (List (Finset (Fin p))),
      (∀ u, (f u 0).1 = (islandRun D ss c u).draws) ∧
      s.Rule f (fun xs => S ∉ xs) (ENNReal.ofReal (1-pi0 D ss S) ^ Npi0 c) := by
  let q := ENNReal.ofReal (1-pi0 D ss S)
  let N := calN c
  let ts := List.range (calT c)
  let ls := List.range (calL c + 4)
  let f₀ := fun (u : ℕ → ℝ) i => seqMap (fun (_ : ℕ) => drawBackward D ss u) (List.range N) i
  let init := fun xs => (⟨xs,1,[],xs,0⟩ : IslandState p (mStar p ss.B))
  let fstPart := chain f₀ (fun xs => stagesPacket D ss c (init xs) ts) (fun _ b => b)
  let term := fun (a : IslandState p (mStar p ss.B)) (u : ℕ → ℝ) i =>
    ls.foldl (termStep D ss u) (a.recs.map (fun r => [r]),i)
  let collect := fun (a : IslandState p (mStar p ss.B))
      (paths : List (List (RoundRecord p (mStar p ss.B)))) =>
    a.props ++ paths.flatMap fun rs => (rs.drop 1).map fun r => r.2.2
  refine ⟨chain fstPart term collect,fun _ => rfl,?_⟩
  have h₀ : s.Rule f₀ (fun xs => S ∉ xs) (q^N) := by
    simpa [f₀,List.length_range] using
      (rule_seq s (fun (_ : ℕ) => drawBackward D ss) (· ≠ S) q
        (fun _ => rule_backward s D ss hD hB S) (List.range N)).map id (fun xs => S ∉ xs)
        (fun u i h x hx he => h (he ▸ hx))
  have hts : ts ≠ [] := stages_ne_nil c
  let G := fun a : IslandState p (mStar p ss.B) => S ∉ a.props ∧ a.recs.length = N
  have h₁ : s.Rule fstPart G (q^N * q^(ts.length*N)) := by
    apply h₀.chain _ (fun _ a => S ∉ a.props) (fun xs _ => rule_stages s D ss hD hB c S ts (init xs))
      (fun _ b => b) G
    intro u i h
    let r := f₀ u i
    let a := {init r.1 with idx := r.2}
    exact ⟨fun hx => h.1 (props_persist D ss c a ts u S hx),h.1⟩
  have h₂ a (ha : G a) : s.Rule (term a) (Clean (fun r => r.2.2 ≠ S)) (q^(ls.length*N)) := by
    simpa only [List.length_map,ha.2] using!
      rule_terms s D ss hD hB S ls (a.recs.map (fun r => [r])) (by
        intro xs hxs
        obtain ⟨r, _, rfl⟩ := List.mem_map.mp hxs
        simp)
  have hh := h₁.chain term (fun _ => Clean (fun r => r.2.2 ≠ S)) h₂ collect (fun xs => S ∉ xs)
    (by
      intro u i h
      let a := (fstPart u i).1
      let r := f₀ u i
      have hr : a.recs.length = N :=
        (stage_fold_lengths D ss u c ts {init r.1 with idx := r.2}).2 hts
      refine ⟨⟨fun hx => h (List.mem_append_left _ hx),hr⟩,?_⟩
      intro rs hrs r hrr he
      apply h
      exact List.mem_append_right _ (List.mem_flatMap.mpr ⟨rs,hrs,List.mem_map.mpr ⟨r,hrr,he⟩⟩))
  have he : N+ts.length*N+ls.length*N = Npi0 c := by
    simp only [N,ts,ls,List.length_range,Npi0]
    ring
  simpa only [← pow_add,he] using! hh

theorem island_draws_miss_le {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (hB : BackwardLawHyp.{w} D ss) (c : Calib) {Ω : Type w} [MeasurableSpace Ω]
    (P : Measure Ω) [IsProbabilityMeasure P] (U : Ω → ℕ → ℝ) (hu : IsIIDUniformStream P U)
    (S : Finset (Fin p)) (hS : S ∈ Omega D) :
    P {ω | ∀ x ∈ (islandRun D ss c (U ω)).draws, x ≠ S} ≤
      ENNReal.ofReal ((1-pi0 D ss S)^Npi0 c) := by
  let s : Source Ω := ⟨P,U,hu,inferInstance⟩
  obtain ⟨f,hr,h⟩ := rule_island s D ss hD hB c S
  have hle : pi0 D ss S ≤ 1 := by
    rw [← Positive.pi0_sum_eq_one D ss hD]
    exact Finset.single_le_sum (fun a _ => Positive.pi0_nonneg D ss hD a) hS
  haveI : IsProbabilityMeasure s.P := s.prob
  have hb := h (fun _ _ => univ) 1 (fun _ _ _ A _ => by simp) 0 univ (ListCatCore.History.univ _ _)
  rw [ENNReal.ofReal_pow (sub_nonneg.mpr hle)]
  have he : {ω | ∀ x ∈ (islandRun D ss c (U ω)).draws, x ≠ S} =
      {ω | S ∉ (f (U ω) 0).1} := by
    ext ω
    change (∀ x ∈ (islandRun D ss c (U ω)).draws, x ≠ S) ↔ S ∉ (f (U ω) 0).1
    rw [hr (U ω)]
    exact ⟨fun h hm => h S hm rfl,fun h x hx he => h (he ▸ hx)⟩
  rw [he]
  simpa [s] using hb

theorem thm_smc_part4_of_backward {n p : ℕ} (D : Data n p) (hD : ValidData D)
    (ss : SamplerSettings p) (hB : BackwardLawHyp.{w} D ss) (c : Calib)
    {R : ℕ} (hR : 1 ≤ R) {Ω' : Type w} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (U : Ω' → Fin R → ℕ → ℝ) (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r)
    (Sc : Ω' → Finset (Finset (Fin p))) (HPMhat : Ω' → Finset (Fin p))
    (hS5 : ScoredSpec D ss (fun _ => c) U Sc HPMhat) :
    (∀ S ∈ Omega D, P {ω | S ∉ Sc ω} ≤ ENNReal.ofReal ((1 - pi0 D ss S) ^ Npi0 c)) ∧
    (iIndepFun (fun r ω => U ω r) P → ∀ S ∈ Omega D,
      P {ω | S ∉ Sc ω} ≤ ENNReal.ofReal ((1 - pi0 D ss S) ^ (R * Npi0 c)) ∧
      (1 - pi0 D ss S) ^ (R * Npi0 c) ≤ Real.exp (-((R * Npi0 c : ℕ) * piPost D S / Mn D ss))) ∧
    (∀ ω, hpmPost D ∈ Sc ω → HPMhat ω = hpmPost D) ∧
    P {ω | HPMhat ω ≠ hpmPost D} ≤ ENNReal.ofReal ((1 - pi0 D ss (hpmPost D)) ^ Npi0 c) ∧
    (iIndepFun (fun r ω => U ω r) P →
      P {ω | HPMhat ω ≠ hpmPost D} ≤ ENNReal.ofReal ((1 - pi0 D ss (hpmPost D)) ^ (R * Npi0 c))) := by
  classical
  letI : IsProbabilityMeasure P := hP
  let E := fun S => {u : ℕ → ℝ | ∀ x ∈ (islandRun D ss c u).draws, x ≠ S}
  have score (S) (r : Fin R) :
      {ω | S ∉ Sc ω} ⊆ (fun ω => U ω r) ⁻¹' E S := by
    intro ω h x hx he
    exact h (he ▸ hS5.draws_mem ω r x hx)
  have single (S) (hS : S ∈ Omega D) := (measure_mono (score S ⟨0,hR⟩)).trans
    (island_draws_miss_le D hD ss hB c P _ (hU ⟨0,hR⟩) S hS)
  have allIslands (hi : iIndepFun (fun r ω => U ω r) P) (S) (hS : S ∈ Omega D) :
      P {ω | S ∉ Sc ω} ≤ ENNReal.ofReal ((1 - pi0 D ss S) ^ (R*Npi0 c)) ∧
      (1 - pi0 D ss S) ^ (R*Npi0 c) ≤ Real.exp (-((R*Npi0 c : ℕ)*piPost D S/Mn D ss)) := by
    have hle : pi0 D ss S ≤ 1 := by
      rw [← Positive.pi0_sum_eq_one D ss hD]
      exact Finset.single_le_sum (fun a _ => Positive.pi0_nonneg D ss hD a) hS
    have hq := sub_nonneg.mpr hle
    have hm : MeasurableSet (E S) := by
      exact (borel_island D ss (fun _ : ℕ → ℝ => c) measurable_const id measurable_id).2.2.event
        (fun l => ∀ a ∈ l, a ≠ S)
    constructor
    · calc
        P {ω | S ∉ Sc ω} ≤ P (⋂ r ∈ (Finset.univ : Finset (Fin R)), (fun ω => U ω r) ⁻¹' E S) :=
          measure_mono (fun ω h => mem_iInter.mpr fun r => mem_iInter.mpr fun _ => score S r h)
        _ = ∏ r : Fin R, P ((fun ω => U ω r) ⁻¹' E S) :=
          hi.measure_inter_preimage_eq_mul Finset.univ (fun _ _ => hm)
        _ ≤ ∏ _ : Fin R, ENNReal.ofReal ((1-pi0 D ss S)^Npi0 c) :=
          Finset.prod_le_prod (fun r _ => island_draws_miss_le D hD ss hB c P _ (hU r) S hS)
        _ = _ := by simp [ENNReal.ofReal_pow hq,← pow_mul,Nat.mul_comm]
    · let k := R*Npi0 c
      have hM : 0 < Mn D ss := lt_of_lt_of_le zero_lt_one (Positive.one_le_Mn D ss hD)
      have hd : piPost D S / Mn D ss ≤ pi0 D ss S := (div_le_iff₀ hM).mpr
        (by simpa [mul_comm] using Positive.piPost_le_Mn_mul_pi0 D ss hD hS)
      calc
        _ ≤ (Real.exp (-(pi0 D ss S)))^k := pow_le_pow_left₀ hq
          (by linarith [Real.add_one_le_exp (-(pi0 D ss S))]) k
        _ = Real.exp (-((k : ℝ)*pi0 D ss S)) := by rw [← Real.exp_nat_mul]; congr 1; ring
        _ ≤ _ := Real.exp_le_exp.mpr (by
          have hh := mul_le_mul_of_nonneg_left hd (Nat.cast_nonneg k : (0 : ℝ) ≤ k)
          dsimp only [k] at *
          exact neg_le_neg (by simpa only [mul_div_assoc] using hh))
  have hbest := Positive.hpmPost_eq_of_mem_scored hS5 hD
  have hmiss : {ω | HPMhat ω ≠ hpmPost D} ⊆ {ω | hpmPost D ∉ Sc ω} :=
    fun ω h hm => h (hbest ω hm)
  have hmem := Positive.hpmPost_mem_Omega D hD
  exact ⟨single,allIslands,hbest,(measure_mono hmiss).trans (single _ hmem),
    fun hi => (measure_mono hmiss).trans (allIslands hi _ hmem).1⟩

end SmcBvs.Thm4.StreamMachine
