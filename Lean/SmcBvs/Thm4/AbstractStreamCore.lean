import Mathlib

/-! Adaptive categorical draws from a single stream of independent uniform variates. -/

noncomputable section

open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Real Set

namespace SmcBvs.Thm4.StreamCore

def uniform01 : Measure ℝ := volume.restrict (Ico 0 1)

instance : IsProbabilityMeasure uniform01 := ⟨by simp [uniform01, Real.volume_Ico]⟩

def cumProb {m : ℕ} (p : Fin m → ℝ) (y : Fin m) : ℝ := ∑ j with j ≤ y, p j

def lowerProb {m : ℕ} (p : Fin m → ℝ) (y : Fin m) : ℝ := ∑ j with j < y, p j

theorem cumProb_eq {m} (p : Fin m → ℝ) (y) :
    cumProb p y = lowerProb p y + p y := by
  classical
  have e : (Finset.univ.filter fun j => j ≤ y) =
      insert y (Finset.univ.filter fun j => j < y) := by
    ext j
    simp [le_iff_lt_or_eq, or_comm]
  simp [cumProb, lowerProb, e, add_comm]

private def firstMarked {m : ℕ} (hm : 0 < m) (b : Fin m → Bool) : Fin m :=
  let s := Finset.univ.filter fun j => b j = true
  if h : s.Nonempty then s.min' h else ⟨0, hm⟩

def catIndex {m : ℕ} (hm : 0 < m) (p : Fin m → ℝ) (u : ℝ) : Fin m :=
  firstMarked hm fun j => decide (u ∈ Ico (0 : ℝ) 1 ∧ u < cumProb p j)

theorem catIndex_outside {m} (hm : 0 < m) (p : Fin m → ℝ) {u}
    (hu : u ∉ Ico (0 : ℝ) 1) : catIndex hm p u = ⟨0, hm⟩ := by
  simp [catIndex, firstMarked, hu]

@[simp] theorem catIndex_one (p : Fin 1 → ℝ) (u : ℝ) :
    catIndex Nat.zero_lt_one p u = 0 := Subsingleton.elim _ _

theorem measurable_catIndex {Θ : Type*} [TopologicalSpace Θ] [MeasurableSpace Θ] [BorelSpace Θ]
    {m} (hm : 0 < m) {p : Θ → Fin m → ℝ} (hp : ∀ j, Continuous fun θ => p θ j) :
    Measurable (Function.uncurry fun θ u => catIndex hm (p θ) u) := by
  apply (measurable_of_countable (f := firstMarked hm)).comp
  apply Measurable.of_eval
  intro j
  apply measurable_to_countable'
  intro b
  have hc : Continuous fun θ => cumProb (p θ) j := continuous_finsetSum _ fun i _ => hp i
  have hs : MeasurableSet {z : Θ × ℝ | z.2 ∈ Ico (0 : ℝ) 1 ∧ z.2 < cumProb (p z.1) j} :=
    (measurable_snd measurableSet_Ico).inter (measurableSet_lt measurable_snd
      (hc.measurable.comp measurable_fst))
  cases b
  · simpa [Set.preimage, Set.compl_ofPred] using hs.compl
  · simpa [Set.preimage] using hs

theorem measurable_catIndex_fixed {m} (hm : 0 < m) (p : Fin m → ℝ) :
    Measurable (catIndex hm p) := by
  have h : Measurable (Function.uncurry fun (_ : ℝ) u => catIndex hm p u) :=
    measurable_catIndex (Θ := ℝ) hm (p := fun _ => p) (fun _ => continuous_const)
  exact Measurable.of_uncurry_left (f := fun (_ : ℝ) u => catIndex hm p u) (x := 0) h

theorem catIndex_interval {m} (hm : 0 < m) (p : Fin m → ℝ)
    (hp : ∀ j, 0 ≤ p j) (h1 : ∑ j, p j = 1) {u : ℝ} (hu : u ∈ Ico (0 : ℝ) 1) (y) :
    catIndex hm p u = y ↔ u ∈ Ico (lowerProb p y) (cumProb p y) := by
  classical
  let s := Finset.univ.filter fun j => u < cumProb p j
  have mem (j) : j ∈ s ↔ u < cumProb p j := by simp [s]
  let last : Fin m := ⟨m - 1, by omega⟩
  have hlast (j : Fin m) : j ≤ last := by change j.val ≤ m - 1; omega
  have hs : s.Nonempty := ⟨last, (mem _).2 (by simpa [cumProb, hlast, h1] using hu.2)⟩
  have e : catIndex hm p u = s.min' hs := by simp only [catIndex, firstMarked, hu, true_and, decide_eq_true_eq]; exact dite_eq_left hs
  rw [e]
  constructor
  · rintro rfl
    refine ⟨?_, (mem _).1 (s.min'_mem hs)⟩
    by_cases hz : (s.min' hs).val = 0
    · have hn (j : Fin m) : ¬ j < s.min' hs := by change ¬ j.val < _; omega
      simpa [lowerProb, hn] using hu.1
    · let prev : Fin m := ⟨(s.min' hs).val - 1, by have := (s.min' hs).isLt; omega⟩
      have hprev : prev < s.min' hs := by change (s.min' hs).val - 1 < _; omega
      have he (j : Fin m) : j < s.min' hs ↔ j ≤ prev := by
        change j.val < _ ↔ j.val ≤ (s.min' hs).val - 1
        omega
      have hnot : prev ∉ s := fun h => (not_le_of_gt hprev) (s.min'_le _ h)
      simpa [lowerProb, he, mem, cumProb] using (not_lt.mp (mt (mem prev).2 hnot))
  · intro hy
    have hle := s.min'_le y ((mem y).2 hy.2)
    apply le_antisymm hle
    by_contra! hlt
    have hb : cumProb p (s.min' hs) ≤ lowerProb p y :=
      Finset.sum_le_sum_of_subset_of_nonneg (by
        intro j hj
        simpa using lt_of_le_of_lt (Finset.mem_filter.mp hj).2 hlt) (fun j _ _ => hp j)
    exact (not_lt_of_ge hy.1) (((mem _).1 (s.min'_mem hs)).trans_le hb)

theorem catIndex_law {m} (hm : 0 < m) (p : Fin m → ℝ)
    (hp : ∀ j, 0 ≤ p j) (h1 : ∑ j, p j = 1) (y) :
    uniform01 {u | catIndex hm p u = y} = ENNReal.ofReal (p y) := by
  have hmeas := measurable_catIndex_fixed hm p
  have hset : MeasurableSet {u | catIndex hm p u = y} := hmeas (measurableSet_singleton y)
  rw [uniform01, Measure.restrict_apply hset]
  have hlo : 0 ≤ lowerProb p y := Finset.sum_nonneg fun j _ => hp j
  have hhi : cumProb p y ≤ 1 := by
    rw [← h1]
    exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _) (fun j _ _ => hp j)
  have eq : {u | catIndex hm p u = y} ∩ Ico (0 : ℝ) 1 = Ico (lowerProb p y) (cumProb p y) := by
    ext u
    constructor
    · exact fun h => (catIndex_interval hm p hp h1 h.2 y).1 h.1
    · intro h
      have hu : u ∈ Ico (0 : ℝ) 1 := ⟨hlo.trans h.1, h.2.trans_le hhi⟩
      exact ⟨(catIndex_interval hm p hp h1 hu y).2 h, hu⟩
  rw [eq, Real.volume_Ico, cumProb_eq, add_sub_cancel_left]

/-- The first n entries generate the past, with coordinates numbered from zero. -/
@[instance_reducible] def past {Ω : Type*} (U : Ω → ℕ → ℝ) (n : ℕ) : MeasurableSpace Ω :=
  MeasurableSpace.comap (fun ω (j : Fin n) => U ω j) inferInstance

def IsStopping {Ω : Type*} (U : Ω → ℕ → ℝ) (τ : Ω → ℕ) : Prop :=
  ∀ n, MeasurableSet[past U n] {ω | τ ω = n}

def StoppedEvent {Ω : Type*} (U : Ω → ℕ → ℝ) (τ : Ω → ℕ) (A : Set Ω) : Prop :=
  ∀ n, MeasurableSet[past U n] (A ∩ {ω | τ ω = n})

@[instance_reducible] def stoppedSpace {Ω : Type*} {U : Ω → ℕ → ℝ} {τ : Ω → ℕ} (hτ : IsStopping U τ) :
    MeasurableSpace Ω where
  MeasurableSet' := StoppedEvent U τ
  measurableSet_empty := fun n => by simp
  measurableSet_compl := by
    intro A hA n
    have e : Aᶜ ∩ {ω | τ ω = n} = {ω | τ ω = n} \ (A ∩ {ω | τ ω = n}) := by
      ext ω
      simp only [mem_inter_iff, mem_compl_iff, mem_sdiff, mem_ofPred_eq]
      tauto
    rw [e]
    exact (hτ n).diff (hA n)
  measurableSet_iUnion := by
    intro f hf n
    rw [iUnion_inter]
    exact MeasurableSet.iUnion fun j => hf j n

/-- The iid hypothesis contains only coordinate measurability, marginal laws and independence. -/
structure IIDUniform {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (U : Ω → ℕ → ℝ) : Prop where
  coord : ∀ n, Measurable fun ω => U ω n
  law : ∀ n, P.map (fun ω => U ω n) = uniform01
  independent : iIndepFun (fun n ω => U ω n) P

def streamBlock {Ω : Type*} (U : Ω → ℕ → ℝ) (n k : ℕ) (ω : Ω) (j : Fin k) : ℝ := U ω (n + j)

section Probability

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {U : Ω → ℕ → ℝ}

theorem past_le (H : IIDUniform P U) (n) : past U n ≤ ‹MeasurableSpace Ω› :=
  (Measurable.of_eval fun j : Fin n => H.coord j.val).comap_le

private theorem fixed_fresh (H : IIDUniform P U) (n k) {A : Set Ω}
    (hA : MeasurableSet[past U n] A) {B : Set (Fin k → ℝ)} (hB : MeasurableSet B) :
    P (A ∩ streamBlock U n k ⁻¹' B) = P A * Measure.pi (fun _ : Fin k => uniform01) B := by
  classical
  obtain ⟨C, hC, rfl⟩ := hA
  let S := Finset.range n
  let T := Finset.Ico n (n + k)
  have hd : Disjoint S T := Finset.disjoint_left.mpr fun i hi ht =>
    (not_le_of_gt (Finset.mem_range.mp hi)) (Finset.mem_Ico.mp ht).1
  let a (j : Fin n) : S := ⟨j, Finset.mem_range.mpr j.isLt⟩
  let b (j : Fin k) : T := ⟨n + j, Finset.mem_Ico.mpr ⟨by omega, by have := j.isLt; omega⟩⟩
  have hi := (H.independent.indepFun_finset S T hd H.coord).comp
    (φ := fun (v : S → ℝ) j => v (a j)) (ψ := fun (v : T → ℝ) j => v (b j))
    (by fun_prop) (by fun_prop)
  have he := hi.measure_inter_preimage_eq_mul C B hC hB
  have hinj : Function.Injective (fun j : Fin k => n + j.val) := fun i j h => Fin.ext (Nat.add_left_cancel h)
  have hmap : P.map (streamBlock U n k) = Measure.pi (fun _ : Fin k => uniform01) := by
    exact ((H.independent.precomp hinj).map_fun_eq_pi_map
      (fun j : Fin k => (H.coord (n + j.val)).aemeasurable)).trans (by simp_rw [H.law])
  have hm : Measurable (streamBlock U n k) := Measurable.of_eval fun j => H.coord _
  rw [← hmap, Measure.map_apply hm hB]
  exact he

/-- Countable partition over the possible cursor values. -/
private theorem slice_sum {τ : Ω → ℕ} (A : Set Ω)
    (hm : ∀ n, MeasurableSet (A ∩ {ω | τ ω = n})) :
    P A = ∑' n, P (A ∩ {ω | τ ω = n}) := by
  have e : A = ⋃ n, A ∩ {ω | τ ω = n} := by ext ω; simp
  exact (congrArg P e).trans (measure_iUnion (fun i j hij =>
    Set.disjoint_left.mpr fun _ hi hj => hij (hi.2.symm.trans hj.2)) hm)

theorem fresh_block_event (H : IIDUniform P U) {τ : Ω → ℕ} (k) {A : Set Ω}
    (hA : StoppedEvent U τ A) {B : Set (Fin k → ℝ)} (hB : MeasurableSet B) :
    P (A ∩ (fun ω => streamBlock U (τ ω) k ω) ⁻¹' B) =
      P A * Measure.pi (fun _ : Fin k => uniform01) B := by
  let D := A ∩ (fun ω => streamBlock U (τ ω) k ω) ⁻¹' B
  have ed (n) : D ∩ {ω | τ ω = n} = (A ∩ {ω | τ ω = n}) ∩ streamBlock U n k ⁻¹' B := by
    ext ω
    constructor
    · rintro ⟨⟨ha, hb⟩, ht⟩
      exact ⟨⟨ha, ht⟩, ht ▸ hb⟩
    · rintro ⟨⟨ha, ht⟩, hb⟩
      refine ⟨⟨ha, ?_⟩, ht⟩
      change streamBlock U (τ ω) k ω ∈ B
      rwa [ht]
  have hm (n) : MeasurableSet (A ∩ {ω | τ ω = n}) := past_le H n _ (hA n)
  have hD (n) : MeasurableSet (D ∩ {ω | τ ω = n}) := by
    rw [ed]
    have hb : Measurable (streamBlock U n k) := Measurable.of_eval fun j => H.coord _
    exact (hm n).inter (hb hB)
  change P D = _
  rw [slice_sum (τ := τ) D hD,
    slice_sum (τ := τ) A hm, ← ENNReal.tsum_mul_right]
  exact tsum_congr fun n => (congrArg P (ed n)).trans (fixed_fresh H n k (hA n) hB)

theorem fresh_block_law (H : IIDUniform P U) [IsProbabilityMeasure P]
    {τ : Ω → ℕ} (hτ : IsStopping U τ) (k) :
    P.map (fun ω => streamBlock U (τ ω) k ω) = Measure.pi (fun _ : Fin k => uniform01) := by
  have ht : Measurable τ := measurable_to_countable' fun n => past_le H n _ (hτ n)
  have hm : Measurable fun ω => streamBlock U (τ ω) k ω :=
    (measurable_from_prod_countable_left (f := fun z : Ω × ℕ => streamBlock U z.2 k z.1)
      fun n => Measurable.of_eval fun j : Fin k => H.coord (n + j.val)).comp (measurable_id.prodMk ht)
  ext B hB
  rw [Measure.map_apply hm hB]
  simpa using fresh_block_event H k (A := univ) (τ := τ) (fun n => by simpa using hτ n) hB

theorem fresh_block_indep (H : IIDUniform P U) [IsProbabilityMeasure P]
    {τ : Ω → ℕ} (hτ : IsStopping U τ) (k) :
    Indep (stoppedSpace hτ)
      (MeasurableSpace.comap (fun ω => streamBlock U (τ ω) k ω) inferInstance) P := by
  rw [Indep_iff]
  rintro A _ hA ⟨B, hB, rfl⟩
  have e := fresh_block_event H k (A := univ) (τ := τ) (fun n => by simpa using hτ n) hB
  simp only [univ_inter, measure_univ, one_mul] at e
  rw [e]
  exact fresh_block_event H k hA hB

/-- Freezing a bounded measurable integrand at the first independent random element. -/
theorem freezing [IsProbabilityMeasure P] {α β : Type*} [MeasurableSpace α] [MeasurableSpace β]
    {X : Ω → α} {Y : Ω → β} (hX : Measurable X) (hY : Measurable Y)
    (hi : IndepFun X Y P) {g : α × β → ℝ} (hg : Measurable g)
    (hb : ∃ K : ℝ, ∀ z, ‖g z‖ ≤ K) :
    Measurable (fun x => ∫ ω, g (x, Y ω) ∂P) ∧
      ∀ C : Set α, MeasurableSet C →
        ∫ ω in X ⁻¹' C, g (X ω, Y ω) ∂P =
        ∫ ω in X ⁻¹' C, (∫ v, g (X ω, Y v) ∂P) ∂P := by
  let f (x : α) := ∫ y, g (x,y) ∂(P.map Y)
  have hf : Measurable f := hg.stronglyMeasurable.integral_prod_right'.measurable
  have ef (x) : f x = ∫ ω, g (x,Y ω) ∂P :=
    integral_map hY.aemeasurable (hg.comp (measurable_const.prodMk measurable_id)).aestronglyMeasurable
  refine ⟨by simpa only [← ef] using hf, ?_⟩
  intro C hC
  obtain ⟨K, hK⟩ := hb
  have hgi : Integrable g ((P.map X).prod (P.map Y)) :=
    Integrable.of_bound hg.aestronglyMeasurable K (Filter.Eventually.of_forall hK)
  let Z (ω : Ω) := (X ω, Y ω)
  have e : X ⁻¹' C = Z ⁻¹' (C ×ˢ (univ : Set β)) := by ext; simp [Z]
  simp_rw [← ef]
  rw [← setIntegral_map hC hf.aestronglyMeasurable hX.aemeasurable]
  rw [e]
  change ∫ ω in Z ⁻¹' _, g (Z ω) ∂P = _
  rw [← setIntegral_map (hC.prod MeasurableSet.univ) hg.aestronglyMeasurable
    (hX.prodMk hY).aemeasurable, hi.map_prod_eq_prod_map_map hX.aemeasurable hY.aemeasurable,
    setIntegral_prod g hgi.integrableOn]
  simp [f]

end Probability


/-- A prefix carries exactly the outcomes of the first n draws. Only m 0 through
m (κ-1) are used in a depth-κ program. -/
abbrev Hist (m : ℕ → ℕ) (n : ℕ) := (j : Fin n) → Fin (m j.val)

def historyPrefix {m n} (h : Hist m n) (i : Fin n) : Hist m i.val :=
  fun j => h ⟨j.val, j.isLt.trans i.isLt⟩

def init {m n} (h : Hist m (n+1)) : Hist m n := fun j => h j.castSucc

def snoc {m n} (h : Hist m n) (y : Fin (m n)) : Hist m (n+1) :=
  Fin.lastCases (motive := fun j : Fin (n+1) => Fin (m j.val)) y h

@[simp] theorem init_snoc {m n} (h : Hist m n) (y) : init (snoc h y) = h := by
  funext j
  simp [init, snoc]

@[simp] theorem last_snoc {m n} (h : Hist m n) (y) : snoc h y (Fin.last n) = y := by
  simp [snoc]

theorem snoc_eq_iff {m n} {h : Hist m n} {y} {v : Hist m (n+1)} :
    snoc h y = v ↔ h = init v ∧ y = v (Fin.last n) := by
  constructor
  · rintro rfl
    simp
  · rintro ⟨rfl, rfl⟩
    funext j
    refine Fin.lastCases ?_ (fun i => ?_) j <;> simp [snoc, init]

structure CatProgram (Θ : Type*) [TopologicalSpace Θ] (m : ℕ → ℕ) (κ : ℕ) where
  positive : ∀ i : Fin κ, 0 < m i
  reads : (i : Fin κ) → Hist m i → Bool
  defaultOut : (i : Fin κ) → Hist m i → Fin (m i)
  probs : (i : Fin κ) → Θ → Hist m i → Fin (m i) → ℝ
  nonneg : ∀ i θ h y, 0 ≤ probs i θ h y
  normalized : ∀ i θ h, ∑ y, probs i θ h y = 1
  skipped : ∀ i θ h, reads i h = false →
    ∀ y, probs i θ h y = if defaultOut i h = y then 1 else 0
  continuous_prob : ∀ i h y, Continuous fun θ => probs i θ h y

namespace CatProgram

variable {Θ : Type*} [TopologicalSpace Θ] {m : ℕ → ℕ} {κ : ℕ} (P : CatProgram Θ m κ)

def draw (i : Fin κ) (θ : Θ) (h : Hist m i) (u : ℝ) : Fin (m i) :=
  if P.reads i h then catIndex (P.positive i) (P.probs i θ h) u else P.defaultOut i h

def advance (i : Fin κ) (h : Hist m i) (c : ℕ) : ℕ := if P.reads i h then c+1 else c

/-- The executable state consists of a prefix and the first unread stream index. -/
def runPrefix (θ : Θ) (u : ℕ → ℝ) : (n : ℕ) → n ≤ κ → Hist m n × ℕ
  | 0, _ => (fun j => Fin.elim0 j, 0)
  | n+1, hn =>
    let i : Fin κ := ⟨n, hn⟩
    let (h,c) := runPrefix θ u n (by omega)
    (snoc h (P.draw i θ h (u c)), P.advance i h c)

def runProgram (θ : Θ) (u : ℕ → ℝ) := P.runPrefix θ u κ le_rfl

def runOutcomes (θ : Θ) (u : ℕ → ℝ) : Hist m κ := (P.runProgram θ u).1

/-- Each potential prefix fixes its own cursor, even if that prefix has probability zero. -/
def cursor : (n : ℕ) → n ≤ κ → Hist m n → ℕ
  | 0, _, _ => 0
  | n+1, hn, v => P.advance ⟨n,hn⟩ (init v) (cursor n (by omega) (init v))

theorem cursor_le (n) (hn : n ≤ κ) (h : Hist m n) : P.cursor n hn h ≤ n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have := ih (by omega) (init h)
    simp only [cursor, advance]
    split <;> omega

theorem run_cursor (θ : Θ) (u) (n) (hn : n ≤ κ) :
    (P.runPrefix θ u n hn).2 = P.cursor n hn (P.runPrefix θ u n hn).1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [runPrefix, cursor, init_snoc, ih]

section Measurability
variable [MeasurableSpace Θ] [BorelSpace Θ]

theorem measurable_draw (i : Fin κ) (h : Hist m i) :
    Measurable (Function.uncurry fun θ u => P.draw i θ h u) := by
  cases hr : P.reads i h
  · change Measurable (fun z : Θ × ℝ => P.draw i z.1 h z.2)
    simpa only [draw, hr, Bool.false_eq_true, ite_false] using
      (measurable_const : Measurable fun _ : Θ × ℝ => P.defaultOut i h)
  · simpa [Function.uncurry, draw, hr] using
      measurable_catIndex (P.positive i) (P.continuous_prob i h)

theorem measurable_runPrefix (n) (hn : n ≤ κ) :
    Measurable (fun z : Θ × (ℕ → ℝ) => P.runPrefix z.1 z.2 n hn) := by
  induction n with
  | zero => exact measurable_const
  | succ n ih =>
    let i : Fin κ := ⟨n,hn⟩
    let step (z : (Θ × (ℕ → ℝ)) × (Hist m n × ℕ)) :=
      (snoc z.2.1 (P.draw i z.1.1 z.2.1 (z.1.2 z.2.2)), P.advance i z.2.1 z.2.2)
    have ms : Measurable step := by
      apply measurable_from_prod_countable_left
      rintro ⟨h,c⟩
      have pair : Measurable (fun z : Θ × (ℕ → ℝ) => (z.1, z.2 c)) := by fun_prop
      have md := (P.measurable_draw i h).comp pair
      change Measurable (fun z : Θ × (ℕ → ℝ) => (snoc h (P.draw i z.1 h (z.2 c)), P.advance i h c))
      exact ((measurable_of_countable (f := snoc h)).comp md).prodMk (measurable_const (a := P.advance i h c))
    exact ms.comp (measurable_id.prodMk (ih (by omega)))

theorem measurable_runProgram : Measurable (Function.uncurry P.runProgram) :=
  P.measurable_runPrefix κ le_rfl

theorem measurable_runOutcomes : Measurable (Function.uncurry P.runOutcomes) :=
  P.measurable_runProgram.fst

end Measurability

/-- Values beyond coordinate n-1 do not influence a prefix of length n. -/
theorem runPrefix_congr (θ : Θ) (u v : ℕ → ℝ) (n) (hn : n ≤ κ)
    (huv : ∀ j < n, u j = v j) : P.runPrefix θ u n hn = P.runPrefix θ v n hn := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have he := ih (by omega) (fun j hj => huv j (by omega))
    have hc := (P.run_cursor θ v n (by omega)).trans_le (P.cursor_le n (by omega) _)
    simp only [runPrefix, he, huv _ (Nat.lt_succ_of_le hc)]

/-- Finite-coordinate form of Lemma 12; arbitrary padding is valid by runPrefix_congr. -/
def runFinite (θ : Θ) (u : Fin κ → ℝ) :=
  P.runProgram θ (fun n => if h : n < κ then u ⟨n,h⟩ else 0)

theorem measurable_runFinite [MeasurableSpace Θ] [BorelSpace Θ] :
    Measurable (Function.uncurry P.runFinite) := by
  let pad (u : Fin κ → ℝ) (n : ℕ) := if h : n < κ then u ⟨n,h⟩ else 0
  have hp : Measurable pad := by
    apply Measurable.of_eval
    intro n
    by_cases h : n < κ
    · simpa only [pad, dite_eq_left h] using measurable_pi_apply (⟨n,h⟩ : Fin κ)
    · simpa only [pad, dite_eq_right h] using (measurable_const : Measurable fun _ : Fin κ → ℝ => (0 : ℝ))
  have hp' : Measurable (fun z : Θ × (Fin κ → ℝ) => (z.1, pad z.2)) := by fun_prop
  exact P.measurable_runProgram.comp hp'

theorem measurable_runFinite_Ico [MeasurableSpace Θ] [BorelSpace Θ] :
    Measurable (fun z : Θ × (Fin κ → Ico (0 : ℝ) 1) =>
      P.runFinite z.1 (fun j => (z.2 j).val)) := by
  have hm : Measurable (fun z : Θ × (Fin κ → Ico (0 : ℝ) 1) => (z.1, fun j => (z.2 j).val)) := by
    fun_prop
  exact P.measurable_runFinite.comp hm

theorem runFinite_eq (θ : Θ) (u : ℕ → ℝ) :
    P.runFinite θ (fun j => u j.val) = P.runProgram θ u :=
  P.runPrefix_congr θ _ _ κ le_rfl fun j hj => by simp [hj]


section Paths

variable {Ω : Type*} (U : Ω → ℕ → ℝ) (θ : Θ)

def historyAt (n : ℕ) (hn : n ≤ κ) (ω : Ω) : Hist m n := (P.runPrefix θ (U ω) n hn).1

def timeAt (n : ℕ) (hn : n ≤ κ) (ω : Ω) : ℕ := (P.runPrefix θ (U ω) n hn).2

def nextOutcome (i : Fin κ) (ω : Ω) : Fin (m i) :=
  P.draw i θ (P.historyAt U θ i (Nat.le_of_lt i.isLt) ω)
    (U ω (P.timeAt U θ i (Nat.le_of_lt i.isLt) ω))

theorem time_on_history {n : ℕ} {hn : n ≤ κ} {h : Hist m n} {ω : Ω}
    (hh : P.historyAt U θ n hn ω = h) : P.timeAt U θ n hn ω = P.cursor n hn h := by
  rw [← hh]
  exact P.run_cursor θ (U ω) n hn

theorem history_succ {n : ℕ} (hn : n+1 ≤ κ) (v : Hist m (n+1)) :
    {ω | P.historyAt U θ (n+1) hn ω = v} =
      {ω | P.historyAt U θ n (by omega) ω = init v} ∩
      {ω | P.nextOutcome U θ ⟨n,hn⟩ ω = v (Fin.last n)} := by
  ext ω
  exact snoc_eq_iff

private theorem past_coord {n : ℕ} (j : Fin n) :
    Measurable[past U n] (fun ω => U ω j) :=
  (measurable_pi_apply j).comp (comap_measurable (fun ω (j : Fin n) => U ω j.val))

private theorem past_mono {n k : ℕ} (hn : n ≤ k) : past U n ≤ past U k :=
  by
    let _ := past U k
    have hm : Measurable (fun ω (j : Fin n) => U ω j.val) :=
      Measurable.of_eval fun j => past_coord U (⟨j.val, j.isLt.trans_le hn⟩ : Fin k)
    exact hm.comap_le

private theorem fixed_lookup_meas (i : Fin κ) (h : Hist m i) :
    Measurable (catIndex (P.positive i) (P.probs i θ h)) :=
  measurable_catIndex_fixed (P.positive i) (P.probs i θ h)

/-- The cylinder of a particular path can already be decided at its deterministic cursor. -/
theorem measurable_history_fiber (n : ℕ) (hn : n ≤ κ) (v : Hist m n) :
    MeasurableSet[past U (P.cursor n hn v)] {ω | P.historyAt U θ n hn ω = v} := by
  induction n with
  | zero =>
    have e : {ω | P.historyAt U θ 0 hn ω = v} = univ :=
      eq_univ_of_forall fun _ => Subsingleton.elim _ _
    rw [e]
    exact MeasurableSet.univ
  | succ n ih =>
    let i : Fin κ := ⟨n,hn⟩
    let h := init v
    let c := P.cursor n (by omega) h
    let E := {ω | P.historyAt U θ n (by omega) ω = h}
    have hE : MeasurableSet[past U c] E := ih _ h
    have eq : {ω | P.historyAt U θ (n+1) hn ω = v} =
        E ∩ {ω | P.draw i θ h (U ω c) = v (Fin.last n)} := by
      rw [P.history_succ]
      ext ω
      apply and_congr_right
      intro he
      simp only [Set.mem_ofPred_eq, nextOutcome, show P.historyAt U θ n (by omega) ω = h from he,
        P.time_on_history U θ he]
      rfl
    rw [eq]
    change MeasurableSet[past U (P.advance i h c)] _
    cases hr : P.reads i h
    · rw [show P.advance i h c = c by simp [advance, hr]]
      simp only [draw, hr, Bool.false_eq_true, ite_false]
      by_cases hy : P.defaultOut i h = v (Fin.last n) <;> simp [hy, hE]
    · rw [show P.advance i h c = c+1 by simp [advance, hr]]
      simp only [draw, hr, ite_true]
      exact (past_mono U (Nat.le_succ c) _ hE).inter
        (((P.fixed_lookup_meas θ i h).comp (past_coord U (Fin.last c))) (measurableSet_singleton _))

/-- The stopped σ-field characterization holds for every event in the prefix history. -/
theorem stopped_history (n) (hn : n ≤ κ) (D : Set (Hist m n)) :
    StoppedEvent U (P.timeAt U θ n hn) (P.historyAt U θ n hn ⁻¹' D) := by
  intro c
  have eq : P.historyAt U θ n hn ⁻¹' D ∩ {ω | P.timeAt U θ n hn ω = c} =
      ⋃ v : {v : Hist m n // v ∈ D ∧ P.cursor n hn v = c}, {ω | P.historyAt U θ n hn ω = v.val} := by
    ext ω
    simp only [mem_inter_iff, mem_preimage, mem_ofPred_eq, mem_iUnion]
    constructor
    · rintro ⟨hd, ht⟩
      exact ⟨⟨_, hd, (P.run_cursor θ (U ω) n hn).symm.trans ht⟩, rfl⟩
    · rintro ⟨v, hv⟩
      exact ⟨hv ▸ v.property.1, (P.time_on_history U θ hv).trans v.property.2⟩
  rw [eq]
  apply MeasurableSet.iUnion
  intro v
  have hf := P.measurable_history_fiber U θ n hn v.val
  rwa [v.property.2] at hf

theorem time_isStopping (n) (hn : n ≤ κ) : IsStopping U (P.timeAt U θ n hn) := by
  intro c
  simpa using P.stopped_history U θ n hn univ c

theorem measurable_stopped_history (n) (hn : n ≤ κ) :
    Measurable[stoppedSpace (P.time_isStopping U θ n hn)] (P.historyAt U θ n hn) :=
  fun D _ => P.stopped_history U θ n hn D

variable [MeasurableSpace Ω] {μ : Measure Ω} (H : IIDUniform μ U)

include H

/-- Conditional multiplication on an arbitrary stopped event contained in a fixed prefix. -/
theorem conditional_step (i : Fin κ) (h : Hist m i) (y : Fin (m i)) {A : Set Ω}
    (hA : StoppedEvent U (P.timeAt U θ i i.isLt.le) A)
    (hfix : ∀ ω ∈ A, P.historyAt U θ i i.isLt.le ω = h) :
    μ (A ∩ {ω | P.nextOutcome U θ i ω = y}) = μ A * ENNReal.ofReal (P.probs i θ h y) := by
  cases hr : P.reads i h
  · have eq : A ∩ {ω | P.nextOutcome U θ i ω = y} =
        if P.defaultOut i h = y then A else ∅ := by
      ext ω
      by_cases ha : ω ∈ A <;> by_cases hy : P.defaultOut i h = y <;>
        simp [nextOutcome, draw, ha, hfix, hr, hy]
    rw [eq, P.skipped i θ h hr]
    split <;> simp
  · let C := {u | catIndex (P.positive i) (P.probs i θ h) u = y}
    have hm : MeasurableSet C := P.fixed_lookup_meas θ i h (measurableSet_singleton y)
    let B := (fun z : Fin 1 → ℝ => z 0) ⁻¹' C
    have hb : MeasurableSet B := measurable_pi_apply 0 hm
    have eq : A ∩ {ω | P.nextOutcome U θ i ω = y} =
        A ∩ (fun ω => streamBlock U (P.timeAt U θ i i.isLt.le ω) 1 ω) ⁻¹' B := by
      ext ω
      apply and_congr_right
      intro ha
      simp [nextOutcome, draw, hfix ω ha, hr, streamBlock, B, C]
    have eb : Measure.pi (fun _ : Fin 1 => uniform01) B = uniform01 C :=
      (measurePreserving_eval (fun _ : Fin 1 => uniform01) 0).measure_preimage hm.nullMeasurableSet
    rw [eq, fresh_block_event H 1 hA hb, eb]
    exact congrArg (μ A * ·) (catIndex_law _ _ (P.nonneg i θ h) (P.normalized i θ h) y)

/-- The prefix product, with each factor evaluated at its actual earlier history. -/
def pathWeight (n) (hn : n ≤ κ) (v : Hist m n) : ℝ :=
  ∏ j : Fin n, P.probs ⟨j.val, j.isLt.trans_le hn⟩ θ (historyPrefix v j) (v j)

theorem prefix_product [IsProbabilityMeasure μ] (n) (hn : n ≤ κ) (v : Hist m n) :
    μ {ω | P.historyAt U θ n hn ω = v} = ENNReal.ofReal (P.pathWeight θ n hn v) := by
  induction n with
  | zero =>
    have e : {ω | P.historyAt U θ 0 hn ω = v} = univ :=
      eq_univ_of_forall fun _ => Subsingleton.elim _ _
    simp [e, pathWeight]
  | succ n ih =>
    rw [P.history_succ]
    let h := init v
    have hs : StoppedEvent U (P.timeAt U θ n (by omega)) {ω | P.historyAt U θ n (by omega) ω = init v} :=
      P.stopped_history U θ n (by omega) ({h} : Set (Hist m n))
    rw [P.conditional_step U θ H ⟨n,hn⟩ h (v (Fin.last n)) hs (fun _ hh => hh),
      ih (by omega) h]
    have hp : 0 ≤ P.pathWeight θ n (by omega) h := Finset.prod_nonneg fun _ _ => P.nonneg _ _ _ _
    rw [← ENNReal.ofReal_mul hp]
    unfold pathWeight
    rw [Fin.prod_univ_castSucc (n := n)] <;> rfl

theorem joint_product [IsProbabilityMeasure μ] (v : Hist m κ) :
    μ {ω | P.runOutcomes θ (U ω) = v} =
      ENNReal.ofReal (∏ i : Fin κ, P.probs i θ (historyPrefix v i) (v i)) :=
  P.prefix_product U θ H κ le_rfl v

/-- A chronological block extends the prefix mass by its conditional kernel product.
The formula also covers zero-mass prefixes and empty blocks. -/
theorem consecutive_block [IsProbabilityMeasure μ] (a b : ℕ) (hn : a+b ≤ κ)
    (v : Hist m (a+b)) :
    μ {ω | P.historyAt U θ (a+b) hn ω = v} =
      μ {ω | P.historyAt U θ a (by omega) ω = fun j => v (Fin.castAdd b j)} *
      ENNReal.ofReal (∏ j : Fin b, P.probs
        ⟨(Fin.natAdd a j).val, (Fin.natAdd a j).isLt.trans_le hn⟩ θ
        (historyPrefix v (Fin.natAdd a j)) (v (Fin.natAdd a j))) := by
  rw [P.prefix_product U θ H, P.prefix_product U θ H, pathWeight, Fin.prod_univ_add,
    ENNReal.ofReal_mul (Finset.prod_nonneg fun _ _ => P.nonneg _ _ _ _)]
  rfl

/-- Group complete paths by any predicate on an operation or block of operations. -/
theorem block_probability [IsProbabilityMeasure μ] (paths : Finset (Hist m κ)) :
    μ {ω | P.runOutcomes θ (U ω) ∈ paths} =
      ∑ v ∈ paths, ENNReal.ofReal (P.pathWeight θ κ le_rfl v) := by
  change μ ((fun ω => P.runOutcomes θ (U ω)) ⁻¹' (paths : Set (Hist m κ))) = _
  rw [← sum_measure_preimage_singleton (μ := μ) paths (f := fun ω => P.runOutcomes θ (U ω))
    (fun v _ => past_le H _ _ (P.measurable_history_fiber U θ κ le_rfl v))]
  exact Finset.sum_congr rfl fun v _ => P.joint_product U θ H v

/-- A common prefix (or common kernel factor) factors out before marginalizing the block. -/
theorem block_factor [IsProbabilityMeasure μ] (paths : Finset (Hist m κ))
    (a : ℝ≥0∞) (b : Hist m κ → ℝ≥0∞)
    (hf : ∀ v ∈ paths, ENNReal.ofReal (P.pathWeight θ κ le_rfl v) = a * b v) :
    μ {ω | P.runOutcomes θ (U ω) ∈ paths} = a * ∑ v ∈ paths, b v := by
  rw [P.block_probability U θ H, Finset.mul_sum]
  exact Finset.sum_congr rfl hf

end Paths
end CatProgram
end SmcBvs.Thm4.StreamCore
