import SmcBvs.Thm5.Statement
import SmcBvs.Thm5.MeasurableRun
import SmcBvs.Thm5.SelectionInput
import SmcBvs.Thm4.Positive

/-!
# Theorem 5, module C2: Lemma `A7:lemM` ("One island") and its uses in Part T

Paper: `Manuscript/jrssb_draft/appendix/A7_thm5.tex`, readings (R-B), (R-C) (l.45–50), Lemma `A7:lemM`
(l.52–89), "Where Lemma A7:lemM is used" (l.110–124), "The target" (l.126–135), fact (E7) (l.375).

## Contents (namespace `SmcBvs.T5`)
* **Lemma M, abstract (nonnegative form).** `lemM`: for `X` independent of one stream `Y`, a jointly measurable
  `g ≥ 0` and `ḡ x = ∫⁻ y, g x y ∂(law Y)`: `ḡ` is measurable and `∫⁻_{X⁻¹ A} g(X, Y) = ∫⁻_{X⁻¹ A} ḡ(X)` for every
  measurable `A` (the integrated form of `E₀[g(X, Y)] = ḡ(X)`). `lemM_le` is (a); `lemM_measure_le` its event form;
  `lemM_sum_le`, `lemM_sum_measure_le` are (b) (several islands, one at a time; nothing on the joint law of the
  streams), the latter in the capped outer-measure form `P(F ∩ X⁻¹ A) ≤ ∫_{X⁻¹ A} min{1, ∑_r h̄_r(X)}`.
* **The joint experiment.** `runX E ω = (Dat ω, Cal ω, Deliv ω)`; `launchSet E` with `E.launch = runX E ⁻¹' launchSet E`
  (`launch_eq_preimage`, `measurableSet_launchSet`); `lemM_run`, `lemM_run_le` = Lemma M and (a) for `RunLaw`, with
  `λ_r` the law of island `r`'s stream (an i.i.d. `U[0,1)` stream by `RunLaw.iid`).
* **Data-dependent settings and target.** `measurable_of_param` (countable parameter with measurable fibres),
  `countable_samplerSettings`, `measurable_run_ssOf` ("the run quantity with `ss = ssOf D` is jointly measurable in
  `(D, c, u)`"); the target enters through module C1's statements with `zOf`.
* **Ready-to-use instances for Part T.** The fixed-data bounds of `thm_bridge_T1`–`T3` are hypotheses
  (`HypT1Avg`, `HypT1Pool`, `HypT1MeanWe`, `HypT1MeanD`, `HypT1Markov`, `HypT2Pos`, `HypT2Abs`, `HypT3U`), each
  literally one conjunct of a main at `P = Ps`, `U = E.U` and frozen `(D, ss, c, z)` with `z ∈ Ω`. The instances
  bound probabilities on `𝓛 ∩ {z ∈ Ω}` (PD-T5-1): `inst_T1_island` (i), `inst_T1_pool` (ii), `inst_T3_U` (iii),
  `inst_T2_abs` (iv), `inst_T2_D` (v). The pooled ones (ii), (iii), (v) are assembled from a pointwise Step-0 lemma
  (`T1pool_one_le`, `T3U_ofReal_eq`, `T2D_one_le`) and a capped conditional bound at one launch value
  (`T1pool_point`, `T3U_point`, `T2D_point`), with the island terms `OneIsland.gWe`, `gU`, `gD`.
* **Limit forms** with (E7): `null_T1_island`, `null_T1_pool`, `null_T3_U` under `LaunchConc` and `B ≤ 16` on launch;
  the part `𝓛 ∩ {z ∉ Ω}` lies in `{δ_z > 1/2}` (`launch_le_good`, D-T5-5); `launchNull_of_cap` is the (E7) step.

## Conventions
* `λ_r = Ps.map (U · r)`, the law of island `r`'s stream (no canonical product measure is needed: the fixed-data
  bounds are applied on `(Ps, E.U)` at frozen `(D, ss, c, z)`, which is an i.i.d. stream space by `RunLaw.iid`).
* Only the nonnegative form of the lemma is formalised (the only form used, `A7` l.84–86).
-/

noncomputable section
open scoped BigOperators ENNReal Topology
open MeasureTheory ProbabilityTheory Filter

namespace SmcBvs
namespace T5

/-! ## 1. Lemma `A7:lemM`, abstract form -/

/-- Restricting `X` leaves the independent stream marginal unchanged. -/
theorem lemM_map_restrict {Ω α β : Type*} [MeasurableSpace Ω] [MeasurableSpace α] [MeasurableSpace β]
    (P : Measure Ω) [IsProbabilityMeasure P] {X : Ω → α} {Y : Ω → β}
    (hX : Measurable X) (hY : Measurable Y) (hXY : IndepFun X Y P) {A : Set α} (hA : MeasurableSet A) :
    (P.restrict (X ⁻¹' A)).map (fun ω => (X ω, Y ω)) = ((P.map X).restrict A).prod (P.map Y) := by
  have hpre : (fun ω => (X ω, Y ω)) ⁻¹' (A ×ˢ (Set.univ : Set β)) = X ⁻¹' A := by
    ext ω
    simp
  rw [← hpre, ← Measure.restrict_map (hX.prodMk hY) (hA.prod .univ),
    hXY.map_prod_eq_prod_map_map hX.aemeasurable hY.aemeasurable,
    Measure.restrict_prod_eq_prod_univ]

/-- **Lemma `A7:lemM`** (one island, nonnegative form): `ḡ` is measurable and
`∫_{X⁻¹ A} g(X, Y) = ∫_{X⁻¹ A} ḡ(X)` for every measurable `A`. -/
theorem lemM {Ω α β : Type*} [MeasurableSpace Ω] [MeasurableSpace α] [MeasurableSpace β]
    (P : Measure Ω) [IsProbabilityMeasure P] {X : Ω → α} {Y : Ω → β}
    (hX : Measurable X) (hY : Measurable Y) (hXY : IndepFun X Y P)
    {g : α → β → ℝ≥0∞} (hg : Measurable (Function.uncurry g)) :
    Measurable (fun x => ∫⁻ y, g x y ∂(P.map Y)) ∧
      ∀ A : Set α, MeasurableSet A →
        ∫⁻ ω in X ⁻¹' A, g (X ω) (Y ω) ∂P = ∫⁻ ω in X ⁻¹' A, (∫⁻ y, g (X ω) y ∂(P.map Y)) ∂P := by
  have hm : Measurable (fun x => ∫⁻ y, g x y ∂(P.map Y)) := hg.lintegral_prod_right'
  refine ⟨hm, fun A hA => ?_⟩
  change ∫⁻ ω in X ⁻¹' A, Function.uncurry g ((fun x => (X x, Y x)) ω) ∂P = _
  rw [← lintegral_map hg (hX.prodMk hY), lemM_map_restrict P hX hY hXY hA,
    lintegral_prod _ hg.aemeasurable]
  exact setLIntegral_map hA hm hX

/-- **Lemma `A7:lemM`(a)**: a pointwise bound `ḡ ≤ h` on `A` gives `∫_{X⁻¹ A} g(X, Y) ≤ ∫_{X⁻¹ A} h(X)`. -/
theorem lemM_le {Ω α β : Type*} [MeasurableSpace Ω] [MeasurableSpace α] [MeasurableSpace β]
    (P : Measure Ω) [IsProbabilityMeasure P] {X : Ω → α} {Y : Ω → β}
    (hX : Measurable X) (hY : Measurable Y) (hXY : IndepFun X Y P)
    {g : α → β → ℝ≥0∞} (hg : Measurable (Function.uncurry g)) {h : α → ℝ≥0∞} {A : Set α}
    (hA : MeasurableSet A) (hb : ∀ x ∈ A, ∫⁻ y, g x y ∂(P.map Y) ≤ h x) :
    ∫⁻ ω in X ⁻¹' A, g (X ω) (Y ω) ∂P ≤ ∫⁻ ω in X ⁻¹' A, h (X ω) ∂P := by
  rw [(lemM P hX hY hXY hg).2 A hA]
  exact setLIntegral_mono' (hX hA) fun ω hω => hb (X ω) hω

/-- **Lemma `A7:lemM`(a), event form**: for an arbitrary `F` inside `X⁻¹ A ∩ {(X, Y) ∈ S}`,
`P F ≤ ∫_{X⁻¹ A} λ{y : (X, y) ∈ S}`. -/
theorem lemM_measure_le {Ω α β : Type*} [MeasurableSpace Ω] [MeasurableSpace α] [MeasurableSpace β]
    (P : Measure Ω) [IsProbabilityMeasure P] {X : Ω → α} {Y : Ω → β}
    (hX : Measurable X) (hY : Measurable Y) (hXY : IndepFun X Y P)
    {S : Set (α × β)} (hS : MeasurableSet S) {A : Set α} (hA : MeasurableSet A) {F : Set Ω}
    (hF : F ⊆ X ⁻¹' A ∩ {ω | (X ω, Y ω) ∈ S}) :
    P F ≤ ∫⁻ ω in X ⁻¹' A, (P.map Y) {y | (X ω, y) ∈ S} ∂P := by
  have hs := measurable_measure_prodMk_left (ν := P.map Y) hS
  refine (measure_mono hF).trans (le_of_eq ?_)
  have e : X ⁻¹' A ∩ {ω | (X ω, Y ω) ∈ S} = ((fun ω => (X ω, Y ω)) ⁻¹' S) ∩ X ⁻¹' A :=
    Set.inter_comm _ _
  rw [e, ← Measure.restrict_apply ((hX.prodMk hY) hS), ← Measure.map_apply (hX.prodMk hY) hS,
    lemM_map_restrict P hX hY hXY hA, Measure.prod_apply hS]
  exact setLIntegral_map hA hs hX

/-- **Lemma `A7:lemM`(b), mean form**: `H ≤ ∑_r h_r(X, Y_r)` on `X⁻¹ A` gives
`∫_{X⁻¹ A} H ≤ ∑_r ∫_{X⁻¹ A} h̄_r(X)` (each stream independent of `X`, one at a time). -/
theorem lemM_sum_le {Ω α β ι : Type*} [MeasurableSpace Ω] [MeasurableSpace α] [MeasurableSpace β]
    (P : Measure Ω) [IsProbabilityMeasure P] {X : Ω → α} (hX : Measurable X) (s : Finset ι)
    {Y : ι → Ω → β} (hY : ∀ i, Measurable (Y i)) (hXY : ∀ i, IndepFun X (Y i) P)
    {g : ι → α → β → ℝ≥0∞} (hg : ∀ i, Measurable (Function.uncurry (g i)))
    {A : Set α} (hA : MeasurableSet A) {H : Ω → ℝ≥0∞}
    (hH : ∀ ω ∈ X ⁻¹' A, H ω ≤ ∑ i ∈ s, g i (X ω) (Y i ω)) :
    ∫⁻ ω in X ⁻¹' A, H ω ∂P ≤ ∑ i ∈ s, ∫⁻ ω in X ⁻¹' A, (∫⁻ y, g i (X ω) y ∂(P.map (Y i))) ∂P := by
  have hm : ∀ i, Measurable fun ω => g i (X ω) (Y i ω) := fun i => (hg i).comp (hX.prodMk (hY i))
  calc ∫⁻ ω in X ⁻¹' A, H ω ∂P ≤ ∫⁻ ω in X ⁻¹' A, ∑ i ∈ s, g i (X ω) (Y i ω) ∂P :=
        setLIntegral_mono' (hX hA) hH
    _ = ∑ i ∈ s, ∫⁻ ω in X ⁻¹' A, g i (X ω) (Y i ω) ∂P := lintegral_finsetSum s fun i _ => hm i
    _ = _ := Finset.sum_congr rfl fun i _ => (lemM P hX (hY i) (hXY i) (hg i)).2 A hA

/-- A capped bound from bounds on every measurable piece: if `P(F ∩ X⁻¹ B) ≤ ∫_{X⁻¹ B} G(X)` for every measurable
`B ⊆ A`, then `P(F ∩ X⁻¹ A) ≤ ∫_{X⁻¹ A} min{1, G(X)}`. -/
theorem measure_le_capped {Ω α : Type*} [MeasurableSpace Ω] [MeasurableSpace α] (P : Measure Ω)
    {X : Ω → α} (hX : Measurable X) {G : α → ℝ≥0∞} (hG : Measurable G) {A : Set α} (hA : MeasurableSet A)
    {F : Set Ω}
    (hb : ∀ B : Set α, MeasurableSet B → B ⊆ A → P (F ∩ X ⁻¹' B) ≤ ∫⁻ ω in X ⁻¹' B, G (X ω) ∂P) :
    P (F ∩ X ⁻¹' A) ≤ ∫⁻ ω in X ⁻¹' A, min 1 (G (X ω)) ∂P := by
  have m1 : MeasurableSet (A ∩ {x | 1 ≤ G x}) := hA.inter (measurableSet_le measurable_const hG)
  have m2 : MeasurableSet (A ∩ {x | G x < 1}) := hA.inter (measurableSet_lt hG measurable_const)
  have hU : X ⁻¹' A = X ⁻¹' (A ∩ {x | 1 ≤ G x}) ∪ X ⁻¹' (A ∩ {x | G x < 1}) := by
    ext ω
    simp only [Set.mem_preimage, Set.mem_union, Set.mem_inter_iff, Set.mem_setOf_eq]
    constructor
    · intro h
      rcases le_or_gt 1 (G (X ω)) with h' | h'
      · exact Or.inl ⟨h, h'⟩
      · exact Or.inr ⟨h, h'⟩
    · rintro (h | h) <;> exact h.1
  have hd : Disjoint (X ⁻¹' (A ∩ {x | 1 ≤ G x})) (X ⁻¹' (A ∩ {x | G x < 1})) :=
    Set.disjoint_left.2 fun ω h1 h2 => absurd (show 1 ≤ G (X ω) from h1.2) (not_le.2 h2.2)
  calc P (F ∩ X ⁻¹' A)
      ≤ P (F ∩ X ⁻¹' (A ∩ {x | 1 ≤ G x})) + P (F ∩ X ⁻¹' (A ∩ {x | G x < 1})) := by
        rw [hU, Set.inter_union_distrib_left]
        exact measure_union_le _ _
    _ ≤ P (X ⁻¹' (A ∩ {x | 1 ≤ G x})) + ∫⁻ ω in X ⁻¹' (A ∩ {x | G x < 1}), G (X ω) ∂P :=
        add_le_add (measure_mono Set.inter_subset_right) (hb _ m2 Set.inter_subset_left)
    _ = ∫⁻ ω in X ⁻¹' (A ∩ {x | 1 ≤ G x}), min 1 (G (X ω)) ∂P +
          ∫⁻ ω in X ⁻¹' (A ∩ {x | G x < 1}), min 1 (G (X ω)) ∂P := by
        congr 1
        · rw [setLIntegral_congr_fun (hX m1) (f := fun ω => min 1 (G (X ω))) (g := fun _ => (1 : ℝ≥0∞))
            (fun ω hω => min_eq_left (show 1 ≤ G (X ω) from hω.2)), setLIntegral_const, one_mul]
        · exact (setLIntegral_congr_fun (hX m2) (f := fun ω => min 1 (G (X ω))) (g := fun ω => G (X ω))
            (fun ω hω => min_eq_right (le_of_lt (show G (X ω) < 1 from hω.2)))).symm
    _ = ∫⁻ ω in X ⁻¹' A, min 1 (G (X ω)) ∂P := by
        rw [hU, lintegral_union (hX m2) hd]

/-- **Lemma `A7:lemM`(b), event form (outer measure, capped)**: for an arbitrary `F` with
`1 ≤ ∑_r h_r(X, Y_r)` on `F ∩ X⁻¹ A`: `P(F ∩ X⁻¹ A) ≤ ∫_{X⁻¹ A} min{1, ∑_r h̄_r(X)}`. -/
theorem lemM_sum_measure_le {Ω α β ι : Type*} [MeasurableSpace Ω] [MeasurableSpace α] [MeasurableSpace β]
    (P : Measure Ω) [IsProbabilityMeasure P] {X : Ω → α} (hX : Measurable X) (s : Finset ι)
    {Y : ι → Ω → β} (hY : ∀ i, Measurable (Y i)) (hXY : ∀ i, IndepFun X (Y i) P)
    {g : ι → α → β → ℝ≥0∞} (hg : ∀ i, Measurable (Function.uncurry (g i)))
    {A : Set α} (hA : MeasurableSet A) {F : Set Ω}
    (hF : ∀ ω ∈ F ∩ X ⁻¹' A, 1 ≤ ∑ i ∈ s, g i (X ω) (Y i ω)) :
    P (F ∩ X ⁻¹' A) ≤
      ∫⁻ ω in X ⁻¹' A, min 1 (∑ i ∈ s, ∫⁻ y, g i (X ω) y ∂(P.map (Y i))) ∂P := by
  have hm : ∀ i, Measurable fun ω => g i (X ω) (Y i ω) := fun i => (hg i).comp (hX.prodMk (hY i))
  have hgb : ∀ i, Measurable fun x => ∫⁻ y, g i x y ∂(P.map (Y i)) :=
    fun i => (lemM P hX (hY i) (hXY i) (hg i)).1
  have hG : Measurable fun x => ∑ i ∈ s, ∫⁻ y, g i x y ∂(P.map (Y i)) :=
    Finset.measurable_sum s fun i _ => hgb i
  refine measure_le_capped P hX hG hA fun B hB hBA => ?_
  have hHm : Measurable fun ω => ∑ i ∈ s, g i (X ω) (Y i ω) := Finset.measurable_sum s fun i _ => hm i
  calc P (F ∩ X ⁻¹' B) ≤ P ({ω | 1 ≤ ∑ i ∈ s, g i (X ω) (Y i ω)} ∩ X ⁻¹' B) :=
        measure_mono fun ω hω => ⟨hF ω ⟨hω.1, hBA hω.2⟩, hω.2⟩
    _ = (P.restrict (X ⁻¹' B)) {ω | 1 ≤ ∑ i ∈ s, g i (X ω) (Y i ω)} :=
        (Measure.restrict_apply' (hX hB)).symm
    _ ≤ ∫⁻ ω in X ⁻¹' B, ∑ i ∈ s, g i (X ω) (Y i ω) ∂P := by
        have h := mul_meas_ge_le_lintegral₀ (μ := P.restrict (X ⁻¹' B)) hHm.aemeasurable 1
        rwa [one_mul] at h
    _ = ∑ i ∈ s, ∫⁻ ω in X ⁻¹' B, g i (X ω) (Y i ω) ∂P := lintegral_finsetSum s fun i _ => hm i
    _ = ∑ i ∈ s, ∫⁻ ω in X ⁻¹' B, (∫⁻ y, g i (X ω) y ∂(P.map (Y i))) ∂P :=
        Finset.sum_congr rfl fun i _ => (lemM P hX (hY i) (hXY i) (hg i)).2 B hB
    _ = ∫⁻ ω in X ⁻¹' B, ∑ i ∈ s, ∫⁻ y, g i (X ω) y ∂(P.map (Y i)) ∂P :=
        (lintegral_finsetSum s fun i _ => (hgb i).comp hX).symm

/-! ## 2. The joint experiment -/

/-- `X = (data, calibration outcome, delivery)`. -/
def runX {n p R : ℕ} {Ω' : Type*} (E : RunSetup n p R Ω') (ω : Ω') : Data n p × Calib × Bool :=
  (E.Dat ω, E.Cal ω, E.Deliv ω)

/-- The launch event as a set of values of `X`: valid data, sampler branch, delivered calibration. -/
def launchSet {n p R : ℕ} {Ω' : Type*} (E : RunSetup n p R Ω') : Set (Data n p × Calib × Bool) :=
  {x | ValidData x.1 ∧ x.1 ∈ E.branch ∧ x.2.2 = true}

/-- The launch values with the target in `Ω`. -/
def goodSet {n p R : ℕ} {Ω' : Type*} (E : RunSetup n p R Ω') (zOf : Data n p → Calib → Finset (Fin p)) :
    Set (Data n p × Calib × Bool) :=
  launchSet E ∩ {x | zOf x.1 x.2.1 ∈ Omega x.1}

theorem launch_eq_preimage {n p R : ℕ} {Ω' : Type*} (E : RunSetup n p R Ω') :
    E.launch = runX E ⁻¹' launchSet E := rfl

theorem measurableSet_launchSet {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {Ps : Measure Ω'}
    {E : RunSetup n p R Ω'} (hLaw : RunLaw Ps E) : MeasurableSet (launchSet E) := by
  show MeasurableSet ((Prod.fst ⁻¹' {D : Data n p | ValidData D}) ∩
    ((Prod.fst ⁻¹' E.branch) ∩ ((fun x : Data n p × Calib × Bool => x.2.2) ⁻¹' {true})))
  exact (measurable_fst measurableSet_validData).inter ((measurable_fst hLaw.meas_branch).inter
    (measurable_snd.snd (measurableSet_singleton true)))

theorem measurable_runX {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {Ps : Measure Ω'}
    {E : RunSetup n p R Ω'} (hLaw : RunLaw Ps E) : Measurable (runX E) :=
  hLaw.meas_dat.prodMk (hLaw.meas_cal.prodMk hLaw.meas_deliv)

theorem measurableSet_launch {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {Ps : Measure Ω'}
    {E : RunSetup n p R Ω'} (hLaw : RunLaw Ps E) : MeasurableSet E.launch := by
  rw [launch_eq_preimage]
  exact measurable_runX hLaw (measurableSet_launchSet hLaw)

theorem measurable_stream {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {Ps : Measure Ω'}
    {E : RunSetup n p R Ω'} (hLaw : RunLaw Ps E) (r : Fin R) : Measurable fun ω => E.U ω r :=
  measurable_pi_iff.2 (hLaw.iid r).1

theorem measurableSet_goodSet {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {Ps : Measure Ω'}
    {E : RunSetup n p R Ω'} (hLaw : RunLaw Ps E) {zOf : Data n p → Calib → Finset (Fin p)}
    (hzm : TargetMeasurable zOf) : MeasurableSet (goodSet E zOf) := by
  have h2 : Measurable fun x : Data n p × Calib × Bool => zOf x.1 x.2.1 :=
    (hzm : Measurable fun y : Data n p × Calib => zOf y.1 y.2).comp (measurable_fst.prodMk measurable_snd.fst)
  have hz' : DMeas fun x : Data n p × Calib × Bool => zOf x.1 x.2.1 := DMeas.of_measurable h2
  have h3 : Measurable fun x : Data n p × Calib × Bool => zOf x.1 x.2.1 ∈ Omega x.1 :=
    hz'.measurable_bind (fun S x => S ∈ Omega x.1) fun S =>
      (measurableSet_setOfPred.1 (measurableSet_mem_Omega (n := n) S)).comp measurable_fst
  unfold goodSet
  exact (measurableSet_launchSet hLaw).inter (measurableSet_setOfPred.2 h3)

/-- **Lemma `A7:lemM` for the joint experiment**, island `r`, with `λ_r = law of U^r` (an i.i.d. `U[0,1)` stream
by `RunLaw.iid`, independent of `X` by `RunLaw.indep`). -/
theorem lemM_run {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {Ps : Measure Ω'} {E : RunSetup n p R Ω'}
    (hLaw : RunLaw Ps E) (r : Fin R) {g : Data n p × Calib × Bool → (ℕ → ℝ) → ℝ≥0∞}
    (hg : Measurable (Function.uncurry g)) :
    Measurable (fun x => ∫⁻ y, g x y ∂(Ps.map fun ω => E.U ω r)) ∧
      ∀ A, MeasurableSet A →
        ∫⁻ ω in runX E ⁻¹' A, g (runX E ω) (E.U ω r) ∂Ps =
          ∫⁻ ω in runX E ⁻¹' A, (∫⁻ y, g (runX E ω) y ∂(Ps.map fun ω => E.U ω r)) ∂Ps := by
  have := hLaw.prob
  exact lemM Ps (measurable_runX hLaw) (measurable_stream hLaw r) (hLaw.indep r) hg

/-- **Lemma `A7:lemM`(a) on the launch event**: a pointwise bound `ḡ(x) ≤ h(x)` on launch values (valid data in
the branch, delivered calibration) gives `∫_𝓛 g(X, U^r) ≤ ∫_𝓛 h(X)`. -/
theorem lemM_run_le {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {Ps : Measure Ω'} {E : RunSetup n p R Ω'}
    (hLaw : RunLaw Ps E) (r : Fin R) {g : Data n p × Calib × Bool → (ℕ → ℝ) → ℝ≥0∞}
    (hg : Measurable (Function.uncurry g)) {h : Data n p × Calib × Bool → ℝ≥0∞}
    (hb : ∀ x ∈ launchSet E, ∫⁻ y, g x y ∂(Ps.map fun ω => E.U ω r) ≤ h x) :
    ∫⁻ ω in E.launch, g (runX E ω) (E.U ω r) ∂Ps ≤ ∫⁻ ω in E.launch, h (runX E ω) ∂Ps := by
  have := hLaw.prob
  rw [launch_eq_preimage]
  exact lemM_le Ps (measurable_runX hLaw) (measurable_stream hLaw r) (hLaw.indep r) hg
    (measurableSet_launchSet hLaw) hb

/-- The law of island `r`'s stream integrates a measurable function of the stream as `Ps` does. -/
theorem lintegral_map_stream {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {Ps : Measure Ω'}
    {E : RunSetup n p R Ω'} (hLaw : RunLaw Ps E) (r : Fin R) {f : (ℕ → ℝ) → ℝ≥0∞} (hf : Measurable f) :
    ∫⁻ y, f y ∂(Ps.map fun ω => E.U ω r) = ∫⁻ ω, f (E.U ω r) ∂Ps :=
  lintegral_map hf (measurable_stream hLaw r)

/-! ## 3. Data-dependent settings and target -/

/-- A map that depends on a parameter with countably many values and measurable fibres is measurable as soon as
each fixed-parameter map is (the countable union of the pieces). -/
theorem measurable_of_param {Z ι γ : Type*} [MeasurableSpace Z] [MeasurableSpace γ] [Countable ι]
    (k : Z → ι) (hk : ∀ i, MeasurableSet {q | k q = i}) (G : ι → Z → γ) (hG : ∀ i, Measurable (G i)) :
    Measurable fun q => G (k q) q :=
  measurable_of_cover (fun i => {q | k q = i}) hk (fun q => ⟨k q, rfl⟩) _ G hG fun i q hq => by
    show G (k q) q = G i q
    rw [show k q = i from hq]

/-- The frozen settings range over a countable type. -/
theorem countable_samplerSettings (p : ℕ) : Countable (SamplerSettings p) := by
  refine Function.Injective.countable (f := fun ss : SamplerSettings p =>
    (ss.J, (fun j => (ss.blocks.blockOf j : ℕ)), ss.graph.nbr, ss.B)) ?_
  rintro ⟨J, ⟨b⟩, ⟨g, _, _⟩, B⟩ ⟨J', ⟨b'⟩, ⟨g', _, _⟩, B'⟩ h
  simp only [Prod.mk.injEq] at h
  obtain ⟨rfl, hb, rfl, rfl⟩ := h
  obtain rfl : b = b' := funext fun j => Fin.ext (congrFun hb j)
  rfl

/-- **The run quantity with `ss = ssOf D` is jointly measurable in `(D, c, u)`** (paper l.91–108: countably many
pieces with fixed settings, each handled by module C1). -/
theorem measurable_run_ssOf {n p : ℕ} {γ : Type*} [MeasurableSpace γ] (ssOf : Data n p → SamplerSettings p)
    (hss : ∀ ss, MeasurableSet {D : Data n p | ssOf D = ss})
    (G : SamplerSettings p → Data n p × Calib × (ℕ → ℝ) → γ) (hG : ∀ ss, Measurable (G ss)) :
    Measurable fun q : (Data n p × Calib × Bool) × (ℕ → ℝ) => G (ssOf q.1.1) (q.1.1, q.1.2.1, q.2) := by
  have := countable_samplerSettings p
  exact measurable_of_param (fun q : (Data n p × Calib × Bool) × (ℕ → ℝ) => ssOf q.1.1)
    (fun ss => measurable_fst.fst (hss ss)) (fun ss q => G ss (q.1.1, q.1.2.1, q.2))
    fun ss => (hG ss).comp (measurable_fst.fst.prodMk (measurable_fst.snd.fst.prodMk measurable_snd))

/-! ## 4. Elementary facts used by the instances -/

namespace OneIsland

theorem le_ofReal_min_one {x : ℝ≥0∞} {b : ℝ} (h1 : x ≤ 1) (hb : x ≤ ENNReal.ofReal b) :
    x ≤ ENNReal.ofReal (min 1 b) := by
  rcases le_total 1 b with h | h
  · rw [min_eq_left h, ENNReal.ofReal_one]
    exact h1
  · rw [min_eq_right h]
    exact hb

theorem min_le_ofReal_min_one {x : ℝ≥0∞} {b : ℝ} (hb : x ≤ ENNReal.ofReal b) :
    min 1 x ≤ ENNReal.ofReal (min 1 b) :=
  le_ofReal_min_one (min_le_left _ _) ((min_le_right _ _).trans hb)

theorem lintegral_ofReal_le {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {f : Ω → ℝ}
    (hf : Integrable f P) (hf0 : ∀ ω, 0 ≤ f ω) {b : ℝ} (hb : ∫ ω, f ω ∂P ≤ b) :
    ∫⁻ ω, ENNReal.ofReal (f ω) ∂P ≤ ENNReal.ofReal b := by
  rw [← ofReal_integral_eq_lintegral_ofReal hf (ae_of_all _ hf0)]
  exact ENNReal.ofReal_le_ofReal hb

/-- Markov's inequality in the form used: `P(f > ε) ≤ b / ε` from `E f ≤ b`. -/
theorem measure_lt_le {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {f : Ω → ℝ}
    (hf : Integrable f P) (hf0 : ∀ ω, 0 ≤ f ω) {ε b : ℝ} (hε : 0 < ε) (hb : ∫ ω, f ω ∂P ≤ b) :
    P {ω | ε < f ω} ≤ ENNReal.ofReal (b / ε) := by
  have h1 : P {ω | ε < f ω} ≤ P {ω | ENNReal.ofReal ε ≤ ENNReal.ofReal (f ω)} :=
    measure_mono fun ω hω => ENNReal.ofReal_le_ofReal (le_of_lt hω)
  have h2 := meas_ge_le_lintegral_div (μ := P) hf.aemeasurable.ennreal_ofReal
    (ENNReal.ofReal_pos.2 hε).ne' ENNReal.ofReal_ne_top
  rw [← ofReal_integral_eq_lintegral_ofReal hf (ae_of_all _ hf0)] at h2
  refine h1.trans (h2.trans ?_)
  rw [← ENNReal.ofReal_div_of_pos hε]
  exact ENNReal.ofReal_le_ofReal ((div_le_div_iff_of_pos_right hε).2 hb)

theorem one_sub_mul_le {m v : ℝ} (hm : 0 ≤ m) (hv : 0 ≤ v) : (1 - m) * v ≤ v := by
  nlinarith

theorem sum_const_ofReal (R : ℕ) (c : ℝ) :
    ∑ _r : Fin R, ENNReal.ofReal c = ENNReal.ofReal (R * c) := by
  rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul,
    ENNReal.ofReal_mul (Nat.cast_nonneg R), ENNReal.ofReal_natCast]

theorem piPost_le_one' {n p : ℕ} {D : Data n p} (hD : ValidData D) (z : Finset (Fin p)) :
    piPost D z ≤ 1 := by
  by_cases hz : z ∈ Omega D
  · rw [← Thm4.Positive.piPost_sum_eq_one D hD]
    exact Finset.single_le_sum (fun S _ => Thm4.Positive.piPost_nonneg D hD S) hz
  · rw [Thm4.Positive.piPost_eq D hD, if_neg hz]
    norm_num

theorem deltaZ_nonneg {n p : ℕ} {D : Data n p} (hD : ValidData D) (z : Finset (Fin p)) :
    0 ≤ deltaZ D z := by
  unfold deltaZ
  linarith [piPost_le_one' hD z]

theorem deltaZ_eq_one {n p : ℕ} {D : Data n p} (hD : ValidData D) {z : Finset (Fin p)} (hz : z ∉ Omega D) :
    deltaZ D z = 1 := by
  unfold deltaZ
  rw [Thm4.Positive.piPost_eq D hD, if_neg hz]
  norm_num

theorem rhoZ_nonneg {n p : ℕ} {D : Data n p} (hD : ValidData D) (z : Finset (Fin p)) : 0 ≤ rhoZ D z :=
  div_nonneg (deltaZ_nonneg hD z) (Thm4.Positive.piPost_nonneg D hD z)

/-- `min{1, (B + 5) ρ_z} ≤ 42 δ_z` when `B ≤ 16` (on `{δ ≤ 1/2}`, `ρ ≤ 2δ`; otherwise `min ≤ 1 < 2δ`). -/
theorem vcap_le {n p : ℕ} {D : Data n p} (hD : ValidData D) (z : Finset (Fin p)) {B : ℕ} (hB : B ≤ 16) :
    min 1 (((B : ℝ) + 5) * rhoZ D z) ≤ 42 * deltaZ D z := by
  have hπ0 := Thm4.Positive.piPost_nonneg D hD z
  have hδ0 := deltaZ_nonneg hD z
  have hδ : deltaZ D z = 1 - piPost D z := rfl
  have hB' : (B : ℝ) ≤ 16 := by exact_mod_cast hB
  rcases le_or_gt (deltaZ D z) (1 / 2) with h | h
  · have hπ : 1 / 2 ≤ piPost D z := by linarith
    have hρ : rhoZ D z ≤ 2 * deltaZ D z := by
      unfold rhoZ
      rw [div_le_iff₀ (by linarith)]
      nlinarith [mul_le_mul_of_nonneg_left hπ hδ0]
    have hρ0 := rhoZ_nonneg hD z
    refine (min_le_right _ _).trans ?_
    have := mul_le_mul_of_nonneg_right (show (B : ℝ) + 5 ≤ 21 by linarith) hρ0
    linarith
  · refine (min_le_left _ _).trans ?_
    linarith

theorem prodF_foldl_nonneg {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (u : ℕ → ℝ) (c : Calib) :
    ∀ (l : List ℕ) (st : IslandState p (mStar p ss.B)), 0 ≤ st.prodF →
      0 ≤ (l.foldl (stageStep D ss u c) st).prodF
  | [], _, h => h
  | t :: l, st, h => by
    rw [List.foldl_cons]
    refine prodF_foldl_nonneg D ss u c l _ ?_
    rw [prodF_stageStep]
    refine mul_nonneg h (div_nonneg (List.sum_nonneg fun x hx => ?_) (Nat.cast_nonneg _))
    obtain ⟨S, -, rfl⟩ := List.mem_map.1 hx
    exact (Real.exp_pos _).le

theorem Zhat_nonneg {n p : ℕ} {D : Data n p} (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    (u : ℕ → ℝ) : 0 ≤ (islandRun D ss c u).Zhat := by
  rw [islandRun_Zhat_eq]
  refine mul_nonneg (mul_nonneg (Thm4.Positive.mS_pos_of_valid D hD ∅).le (Thm4.Positive.Z0bar_pos D ss hD).le) ?_
  exact prodF_foldl_nonneg D ss u c _ _ zero_le_one

theorem W1_nonneg {n p : ℕ} {D : Data n p} (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    (u : ℕ → ℝ) : 0 ≤ (islandRun D ss c u).Zhat / Zev D :=
  div_nonneg (Zhat_nonneg hD ss c u) (Thm4.Positive.Zev_pos D hD).le

theorem eRec_nonneg {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (L : ℕ) (z : Finset (Fin p))
    (ρs : TerminalRecord p (mStar p ss.B) L) : 0 ≤ eRec D ss L z ρs := by
  unfold eRec
  refine mul_nonneg (by norm_num) (Finset.sum_nonneg fun v _ => ?_)
  unfold markRound
  exact Real.iSup_nonneg fun _ => abs_nonneg _

theorem eBar_nonneg {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) (z : Finset (Fin p))
    (u : ℕ → ℝ) : 0 ≤ eBar D ss c z u := by
  unfold eBar
  refine div_nonneg (List.sum_nonneg fun x hx => ?_) (Nat.cast_nonneg _)
  obtain ⟨ρs, -, rfl⟩ := List.mem_map.1 hx
  exact eRec_nonneg _ _ _ _ _

theorem err1_nonneg {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) (z : Finset (Fin p))
    (u : ℕ → ℝ) : 0 ≤ ⨆ j : Fin p, |(islandRun D ss c u).pipHat j - indZ z j| :=
  Real.iSup_nonneg fun _ => abs_nonneg _

open Classical in
theorem Usum_nonneg {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) (z : Finset (Fin p))
    (u : ℕ → ℝ) :
    0 ≤ ((islandTerms D ss c u).map fun ρs => if visitRec z ρs then eRec D ss (calL c) z ρs else 0).sum := by
  refine List.sum_nonneg fun x hx => ?_
  obtain ⟨ρs, -, rfl⟩ := List.mem_map.1 hx
  split_ifs
  · exact eRec_nonneg _ _ _ _ _
  · exact le_refl _

theorem Uvis_nonneg {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) (z : Finset (Fin p))
    (u : Fin R → ℕ → ℝ) : 0 ≤ Uvis D ss c z u := by
  unfold Uvis
  exact div_nonneg (Finset.sum_nonneg fun r _ => Usum_nonneg D ss c z (u r)) (by positivity)

open Classical in
theorem nuPool_nonneg {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) (z : Finset (Fin p))
    (u : Fin R → ℕ → ℝ) : 0 ≤ nuPool D ss c z u := by
  unfold nuPool
  refine div_nonneg (Finset.sum_nonneg fun r _ => ?_) (Nat.cast_nonneg _)
  unfold nuIsland
  refine div_nonneg (List.sum_nonneg fun x hx => ?_) (Nat.cast_nonneg _)
  obtain ⟨ρs, -, rfl⟩ := List.mem_map.1 hx
  split_ifs <;> norm_num

/-- `(D, c, y) ↦ W` at the settings `ssOf D`. -/
theorem meas_W1 {n p : ℕ} (ssOf : Data n p → SamplerSettings p)
    (hss : ∀ ss, MeasurableSet {D : Data n p | ssOf D = ss}) :
    Measurable fun q : (Data n p × Calib × Bool) × (ℕ → ℝ) =>
      (islandRun q.1.1 (ssOf q.1.1) q.1.2.1 q.2).Zhat / Zev q.1.1 :=
  measurable_run_ssOf ssOf hss (fun ss q => (islandRun q.1 ss q.2.1 q.2.2).Zhat / Zev q.1)
    fun ss => measurable_Zhat_div_Zev ss

/-- `(D, c, y) ↦ ē` at the settings `ssOf D` and the target `zOf D c`. -/
theorem meas_eBar1 {n p : ℕ} (ssOf : Data n p → SamplerSettings p)
    (hss : ∀ ss, MeasurableSet {D : Data n p | ssOf D = ss}) {zOf : Data n p → Calib → Finset (Fin p)}
    (hzm : TargetMeasurable zOf) :
    Measurable fun q : (Data n p × Calib × Bool) × (ℕ → ℝ) =>
      eBar q.1.1 (ssOf q.1.1) q.1.2.1 (zOf q.1.1 q.1.2.1) q.2 :=
  measurable_run_ssOf ssOf hss (fun ss q => eBar q.1 ss q.2.1 (zOf q.1 q.2.1) q.2.2)
    fun ss => measurable_eBar ss hzm

/-- `(D, c, y) ↦ D_r` (one island) at the settings `ssOf D` and the target `zOf D c`. -/
theorem meas_err1 {n p : ℕ} (ssOf : Data n p → SamplerSettings p)
    (hss : ∀ ss, MeasurableSet {D : Data n p | ssOf D = ss}) {zOf : Data n p → Calib → Finset (Fin p)}
    (hzm : TargetMeasurable zOf) :
    Measurable fun q : (Data n p × Calib × Bool) × (ℕ → ℝ) =>
      ⨆ j : Fin p, |(islandRun q.1.1 (ssOf q.1.1) q.1.2.1 q.2).pipHat j - indZ (zOf q.1.1 q.1.2.1) j| :=
  measurable_run_ssOf ssOf hss
    (fun ss q => ⨆ j : Fin p, |(islandRun q.1 ss q.2.1 q.2.2).pipHat j - indZ (zOf q.1 q.2.1) j|)
    fun ss => measurable_errIsland1 ss hzm

open Classical in
/-- `(D, c, y) ↦ ∑_i V_i e_i` (one island) at the settings `ssOf D` and the target `zOf D c`. -/
theorem meas_Usum1 {n p : ℕ} (ssOf : Data n p → SamplerSettings p)
    (hss : ∀ ss, MeasurableSet {D : Data n p | ssOf D = ss}) {zOf : Data n p → Calib → Finset (Fin p)}
    (hzm : TargetMeasurable zOf) :
    Measurable fun q : (Data n p × Calib × Bool) × (ℕ → ℝ) =>
      ((islandTerms q.1.1 (ssOf q.1.1) q.1.2.1 q.2).map fun ρs =>
        if visitRec (zOf q.1.1 q.1.2.1) ρs then
          eRec q.1.1 (ssOf q.1.1) (calL q.1.2.1) (zOf q.1.1 q.1.2.1) ρs else 0).sum :=
  measurable_run_ssOf ssOf hss
    (fun ss q => ((islandTerms q.1 ss q.2.1 q.2.2).map fun ρs =>
      if visitRec (zOf q.1 q.2.1) ρs then eRec q.1 ss (calL q.2.1) (zOf q.1 q.2.1) ρs else 0).sum)
    fun ss => measurable_UvisSummand ss hzm

theorem meas_calN1 {n p : ℕ} :
    Measurable fun q : (Data n p × Calib × Bool) × (ℕ → ℝ) => ((calN q.1.2.1 : ℕ) : ℝ) :=
  (measurable_from_nat (f := fun k : ℕ => (k : ℝ))).comp (measurable_calN.comp measurable_fst.snd.fst)

/-- `δ_z` at a measurable target is measurable in `ω`. -/
theorem measurable_delta {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {Ps : Measure Ω'}
    {E : RunSetup n p R Ω'} (hLaw : RunLaw Ps E) {zOf : Data n p → Calib → Finset (Fin p)}
    (hzm : TargetMeasurable zOf) : Measurable fun ω => E.delta zOf ω := by
  show Measurable fun ω => (1 : ℝ) - piPost (E.Dat ω) (zOf (E.Dat ω) (E.Cal ω))
  have h2 : Measurable fun ω => zOf (E.Dat ω) (E.Cal ω) :=
    (hzm : Measurable fun y : Data n p × Calib => zOf y.1 y.2).comp (hLaw.meas_dat.prodMk hLaw.meas_cal)
  have hz' : DMeas fun ω => zOf (E.Dat ω) (E.Cal ω) := DMeas.of_measurable h2
  have h3 : Measurable fun ω => piPost (E.Dat ω) (zOf (E.Dat ω) (E.Cal ω)) :=
    hz'.measurable_bind (fun S ω => piPost (E.Dat ω) S) fun S => (measurable_piPost S).comp hLaw.meas_dat
  exact Measurable.sub measurable_const h3


/-! ### Island terms of the pooled instances, and their values on the run -/

/-- Island term of (ii): `W ē / c₀` (settings `ssOf D`, target `zOf D c`). -/
def gWe {n p : ℕ} (ssOf : Data n p → SamplerSettings p) (zOf : Data n p → Calib → Finset (Fin p)) (c0 : ℝ)
    (x : Data n p × Calib × Bool) (y : ℕ → ℝ) : ℝ≥0∞ :=
  ENNReal.ofReal ((islandRun x.1 (ssOf x.1) x.2.1 y).Zhat / Zev x.1 *
    eBar x.1 (ssOf x.1) x.2.1 (zOf x.1 x.2.1) y / c0)

theorem measurable_gWe {n p : ℕ} (ssOf : Data n p → SamplerSettings p)
    (hss : ∀ ss, MeasurableSet {D : Data n p | ssOf D = ss}) {zOf : Data n p → Calib → Finset (Fin p)}
    (hzm : TargetMeasurable zOf) (c0 : ℝ) : Measurable (Function.uncurry (gWe ssOf zOf c0)) := by
  show Measurable fun q : (Data n p × Calib × Bool) × (ℕ → ℝ) =>
    ENNReal.ofReal ((islandRun q.1.1 (ssOf q.1.1) q.1.2.1 q.2).Zhat / Zev q.1.1 *
      eBar q.1.1 (ssOf q.1.1) q.1.2.1 (zOf q.1.1 q.1.2.1) q.2 / c0)
  exact (((meas_W1 ssOf hss).mul (meas_eBar1 ssOf hss hzm)).div_const _).ennreal_ofReal

theorem gWe_run {n p R : ℕ} {Ω' : Type*} (E : RunSetup n p R Ω') (zOf : Data n p → Calib → Finset (Fin p))
    (c0 : ℝ) (ω ω' : Ω') (r : Fin R) :
    gWe E.ssOf zOf c0 (runX E ω) (E.U ω' r) =
      ENNReal.ofReal (Wr (E.Dat ω) (E.ssOf (E.Dat ω)) (E.Cal ω) (E.U ω') r *
        eBar (E.Dat ω) (E.ssOf (E.Dat ω)) (E.Cal ω) (zOf (E.Dat ω) (E.Cal ω)) (E.U ω' r) / c0) := rfl

/-- Island term of (v): `D_r / c₀`. -/
def gD {n p : ℕ} (ssOf : Data n p → SamplerSettings p) (zOf : Data n p → Calib → Finset (Fin p)) (c0 : ℝ)
    (x : Data n p × Calib × Bool) (y : ℕ → ℝ) : ℝ≥0∞ :=
  ENNReal.ofReal ((⨆ j : Fin p, |(islandRun x.1 (ssOf x.1) x.2.1 y).pipHat j - indZ (zOf x.1 x.2.1) j|) / c0)

theorem measurable_gD {n p : ℕ} (ssOf : Data n p → SamplerSettings p)
    (hss : ∀ ss, MeasurableSet {D : Data n p | ssOf D = ss}) {zOf : Data n p → Calib → Finset (Fin p)}
    (hzm : TargetMeasurable zOf) (c0 : ℝ) : Measurable (Function.uncurry (gD ssOf zOf c0)) := by
  show Measurable fun q : (Data n p × Calib × Bool) × (ℕ → ℝ) =>
    ENNReal.ofReal ((⨆ j : Fin p,
      |(islandRun q.1.1 (ssOf q.1.1) q.1.2.1 q.2).pipHat j - indZ (zOf q.1.1 q.1.2.1) j|) / c0)
  exact ((meas_err1 ssOf hss hzm).div_const _).ennreal_ofReal

theorem gD_run {n p R : ℕ} {Ω' : Type*} (E : RunSetup n p R Ω') (zOf : Data n p → Calib → Finset (Fin p))
    (c0 : ℝ) (ω ω' : Ω') (r : Fin R) :
    gD E.ssOf zOf c0 (runX E ω) (E.U ω' r) =
      ENNReal.ofReal (errIsland (E.Dat ω) (E.ssOf (E.Dat ω)) (E.Cal ω) (zOf (E.Dat ω) (E.Cal ω)) (E.U ω') r /
        c0) := rfl

open Classical in
/-- Island term of (iii): `(∑_i V_i e_i) / (c₀ N ε₀)`. -/
def gU {n p : ℕ} (ssOf : Data n p → SamplerSettings p) (zOf : Data n p → Calib → Finset (Fin p)) (c0 ε0 : ℝ)
    (x : Data n p × Calib × Bool) (y : ℕ → ℝ) : ℝ≥0∞ :=
  ENNReal.ofReal (((islandTerms x.1 (ssOf x.1) x.2.1 y).map fun ρs =>
      if visitRec (zOf x.1 x.2.1) ρs then eRec x.1 (ssOf x.1) (calL x.2.1) (zOf x.1 x.2.1) ρs else 0).sum /
    (c0 * calN x.2.1 * ε0))

open Classical in
theorem measurable_gU {n p : ℕ} (ssOf : Data n p → SamplerSettings p)
    (hss : ∀ ss, MeasurableSet {D : Data n p | ssOf D = ss}) {zOf : Data n p → Calib → Finset (Fin p)}
    (hzm : TargetMeasurable zOf) (c0 ε0 : ℝ) : Measurable (Function.uncurry (gU ssOf zOf c0 ε0)) := by
  show Measurable fun q : (Data n p × Calib × Bool) × (ℕ → ℝ) =>
    ENNReal.ofReal (((islandTerms q.1.1 (ssOf q.1.1) q.1.2.1 q.2).map fun ρs =>
      if visitRec (zOf q.1.1 q.1.2.1) ρs then
        eRec q.1.1 (ssOf q.1.1) (calL q.1.2.1) (zOf q.1.1 q.1.2.1) ρs else 0).sum /
      (c0 * calN q.1.2.1 * ε0))
  exact ((meas_Usum1 ssOf hss hzm).div ((measurable_const.mul meas_calN1).mul measurable_const)).ennreal_ofReal

open Classical in
theorem gU_run {n p R : ℕ} {Ω' : Type*} (E : RunSetup n p R Ω') (zOf : Data n p → Calib → Finset (Fin p))
    (c0 ε0 : ℝ) (ω ω' : Ω') (r : Fin R) :
    gU E.ssOf zOf c0 ε0 (runX E ω) (E.U ω' r) =
      ENNReal.ofReal (((islandTerms (E.Dat ω) (E.ssOf (E.Dat ω)) (E.Cal ω) (E.U ω' r)).map fun ρs =>
        if visitRec (zOf (E.Dat ω) (E.Cal ω)) ρs then
          eRec (E.Dat ω) (E.ssOf (E.Dat ω)) (calL (E.Cal ω)) (zOf (E.Dat ω) (E.Cal ω)) ρs else 0).sum /
        (c0 * calN (E.Cal ω) * ε0)) := rfl

end OneIsland

open OneIsland

/-! ## 5. Fixed-data bounds of Part T, as hypotheses (conjuncts of `thm_bridge_T1`–`T3` at `P = Ps`, `U = E.U`)

Module Z1 discharges each from the corresponding main, e.g.
`HypT1Markov Ps E` by `fun D hD ss c z hz => (thm_bridge_T1 D hD ss c hR Ps hLaw.prob E.U hLaw.iid z hz).2.2.2.2.2.1`. -/

/-- `thm_bridge_T1`, conjunct 2 (Step 0): `D ≤ R⁻¹ ∑_r D_r`. -/
def HypT1Avg {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] (_Ps : Measure Ω') (E : RunSetup n p R Ω') : Prop :=
  ∀ D : Data n p, ValidData D → ∀ (ss : SamplerSettings p) (c : Calib) (z : Finset (Fin p)), z ∈ Omega D →
    ∀ ω, errPool D ss c z (E.U ω) ≤ (∑ r, errIsland D ss c z (E.U ω) r) / R

/-- `thm_bridge_T1`, conjunct 3 (Step 0): on `{min_r W_r ≥ a}`, `D ≤ (aR)⁻¹ ∑_r W_r ē_r`. -/
def HypT1Pool {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] (_Ps : Measure Ω') (E : RunSetup n p R Ω') : Prop :=
  ∀ D : Data n p, ValidData D → ∀ (ss : SamplerSettings p) (c : Calib) (z : Finset (Fin p)), z ∈ Omega D →
    ∀ ω, ∀ a : ℝ, 0 < a → (∀ r, a ≤ Wr D ss c (E.U ω) r) →
      errPool D ss c z (E.U ω) ≤ (∑ r, Wr D ss c (E.U ω) r * eBar D ss c z (E.U ω r)) / (a * R)

/-- `thm_bridge_T1`, conjunct 4: `E[W_r ē_r] ≤ (B + 5) δ_z`. -/
def HypT1MeanWe {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] (Ps : Measure Ω') (E : RunSetup n p R Ω') : Prop :=
  ∀ D : Data n p, ValidData D → ∀ (ss : SamplerSettings p) (c : Calib) (z : Finset (Fin p)), z ∈ Omega D →
    ∀ r, Integrable (fun ω => Wr D ss c (E.U ω) r * eBar D ss c z (E.U ω r)) Ps ∧
      ∫ ω, Wr D ss c (E.U ω) r * eBar D ss c z (E.U ω r) ∂Ps ≤ ((ss.B : ℝ) + 5) * deltaZ D z

/-- `thm_bridge_T1`, conjunct 5: `E D_r ≤ (B + 5) δ_z + E(1 - W_r)⁺`. -/
def HypT1MeanD {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] (Ps : Measure Ω') (E : RunSetup n p R Ω') : Prop :=
  ∀ D : Data n p, ValidData D → ∀ (ss : SamplerSettings p) (c : Calib) (z : Finset (Fin p)), z ∈ Omega D →
    ∀ r, Integrable (fun ω => errIsland D ss c z (E.U ω) r) Ps ∧
      Integrable (fun ω => max (1 - Wr D ss c (E.U ω) r) 0) Ps ∧
      ∫ ω, errIsland D ss c z (E.U ω) r ∂Ps
        ≤ ((ss.B : ℝ) + 5) * deltaZ D z + ∫ ω, max (1 - Wr D ss c (E.U ω) r) 0 ∂Ps

/-- `thm_bridge_T1`, conjunct 6: `P(D_r > θ, W_r ≥ a) ≤ (B + 5) δ_z / (aθ)`. -/
def HypT1Markov {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] (Ps : Measure Ω') (E : RunSetup n p R Ω') : Prop :=
  ∀ D : Data n p, ValidData D → ∀ (ss : SamplerSettings p) (c : Calib) (z : Finset (Fin p)), z ∈ Omega D →
    ∀ r, ∀ a θ : ℝ, 0 < a → 0 < θ →
      Ps {ω | θ < errIsland D ss c z (E.U ω) r ∧ a ≤ Wr D ss c (E.U ω) r}
        ≤ ENNReal.ofReal (((ss.B : ℝ) + 5) * deltaZ D z / (a * θ))

/-- `thm_bridge_T2`, conjunct 1: `E(1 - W_r)⁺ ≤ π(z) max{o₀(z), ρ_z}`. -/
def HypT2Pos {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] (Ps : Measure Ω') (E : RunSetup n p R Ω') : Prop :=
  ∀ D : Data n p, ValidData D → ∀ (ss : SamplerSettings p) (c : Calib) (z : Finset (Fin p)), z ∈ Omega D →
    ∀ r, Integrable (fun ω => max (1 - Wr D ss c (E.U ω) r) 0) Ps ∧
      ∫ ω, max (1 - Wr D ss c (E.U ω) r) 0 ∂Ps ≤ piPost D z * max (o0Z D ss z) (rhoZ D z)

/-- `thm_bridge_T2`, conjunct 2: `E|W_r - 1| ≤ 2 π(z) max{o₀(z), ρ_z}`. -/
def HypT2Abs {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] (Ps : Measure Ω') (E : RunSetup n p R Ω') : Prop :=
  ∀ D : Data n p, ValidData D → ∀ (ss : SamplerSettings p) (c : Calib) (z : Finset (Fin p)), z ∈ Omega D →
    ∀ r, Integrable (fun ω => |Wr D ss c (E.U ω) r - 1|) Ps ∧
      ∫ ω, |Wr D ss c (E.U ω) r - 1| ∂Ps ≤ 2 * piPost D z * max (o0Z D ss z) (rhoZ D z)

/-- `thm_bridge_T3`, conjunct 3: `E U ≤ (1 - E ν) min{1, (B + 5) ρ_z}`. -/
def HypT3U {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] (Ps : Measure Ω') (E : RunSetup n p R Ω') : Prop :=
  ∀ D : Data n p, ValidData D → ∀ (ss : SamplerSettings p) (c : Calib) (z : Finset (Fin p)), z ∈ Omega D →
    Integrable (fun ω => Uvis D ss c z (E.U ω)) Ps ∧ Integrable (fun ω => nuPool D ss c z (E.U ω)) Ps ∧
      ∫ ω, Uvis D ss c z (E.U ω) ∂Ps
        ≤ (1 - ∫ ω, nuPool D ss c z (E.U ω) ∂Ps) * min 1 (((ss.B : ℝ) + 5) * rhoZ D z)

/-! ## 6. Ready-to-use instances on `𝓛 ∩ {z ∈ Ω}` (PD-T5-1) -/

/-- **(i) T(1), one island.** `Ps(𝓛 ∩ {z ∈ Ω} ∩ {D_r > θ, W_r ≥ a}) ≤ ∫_𝓛 min{1, (B + 5) δ_z / (aθ)}`. -/
theorem inst_T1_island {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {Ps : Measure Ω'} {E : RunSetup n p R Ω'}
    (hLaw : RunLaw Ps E) {zOf : Data n p → Calib → Finset (Fin p)} (hzm : TargetMeasurable zOf)
    (hT1 : HypT1Markov Ps E) (r : Fin R) {a θ : ℝ} (ha : 0 < a) (hθ : 0 < θ) :
    Ps {ω | ω ∈ E.launch ∧ E.tgt zOf ω ∈ Omega (E.Dat ω) ∧ θ < E.errR zOf ω r ∧ a ≤ E.W ω r}
      ≤ ∫⁻ ω in E.launch, ENNReal.ofReal (min 1 ((((E.ss ω).B : ℝ) + 5) * E.delta zOf ω / (a * θ))) ∂Ps := by
  have := hLaw.prob
  have hX := measurable_runX hLaw
  have hA := measurableSet_goodSet hLaw hzm
  let S : Set ((Data n p × Calib × Bool) × (ℕ → ℝ)) := {q |
    θ < ⨆ j : Fin p, |(islandRun q.1.1 (E.ssOf q.1.1) q.1.2.1 q.2).pipHat j - indZ (zOf q.1.1 q.1.2.1) j| ∧
      a ≤ (islandRun q.1.1 (E.ssOf q.1.1) q.1.2.1 q.2).Zhat / Zev q.1.1}
  have hS : MeasurableSet S :=
    (measurableSet_lt measurable_const (meas_err1 E.ssOf hLaw.meas_ss hzm)).inter
      (measurableSet_le measurable_const (meas_W1 E.ssOf hLaw.meas_ss))
  have hF : {ω | ω ∈ E.launch ∧ E.tgt zOf ω ∈ Omega (E.Dat ω) ∧ θ < E.errR zOf ω r ∧ a ≤ E.W ω r} ⊆
      runX E ⁻¹' goodSet E zOf ∩ {ω | (runX E ω, E.U ω r) ∈ S} :=
    fun ω hω => ⟨⟨hω.1, hω.2.1⟩, hω.2.2⟩
  refine le_trans (lemM_measure_le Ps hX (measurable_stream hLaw r) (hLaw.indep r) hS hA hF) ?_
  refine le_trans (setLIntegral_mono' (hX hA)
    (g := fun ω => ENNReal.ofReal (min 1 ((((E.ss ω).B : ℝ) + 5) * E.delta zOf ω / (a * θ))))
    fun ω hω => ?_) (lintegral_mono_set fun ω hω => hω.1)
  have hsec : MeasurableSet {y | (runX E ω, y) ∈ S} := measurable_prodMk_left hS
  rw [Measure.map_apply (measurable_stream hLaw r) hsec]
  exact le_ofReal_min_one prob_le_one
    (hT1 (E.Dat ω) hω.1.1 (E.ssOf (E.Dat ω)) (E.Cal ω) (zOf (E.Dat ω) (E.Cal ω)) hω.2 r a θ ha hθ)

/-- Step 0 for (ii), pointwise: on `{D > θ, min_r W_r ≥ a}` (`z ∈ Ω`), `1 ≤ ∑_r W_r ē_r / (aRθ)`. -/
theorem T1pool_one_le {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {Ps : Measure Ω'} {E : RunSetup n p R Ω'}
    (hR : 1 ≤ R) {zOf : Data n p → Calib → Finset (Fin p)} (hPool : HypT1Pool Ps E) {a θ : ℝ} (ha : 0 < a)
    (hθ : 0 < θ) (ω : Ω') (hv : ValidData (E.Dat ω)) (hz : zOf (E.Dat ω) (E.Cal ω) ∈ Omega (E.Dat ω))
    (hlt : θ < errPool (E.Dat ω) (E.ssOf (E.Dat ω)) (E.Cal ω) (zOf (E.Dat ω) (E.Cal ω)) (E.U ω))
    (hWa : ∀ r, a ≤ Wr (E.Dat ω) (E.ssOf (E.Dat ω)) (E.Cal ω) (E.U ω) r) :
    1 ≤ ∑ r, gWe E.ssOf zOf (a * R * θ) (runX E ω) (E.U ω r) := by
  have hR0 : (0 : ℝ) < R := by exact_mod_cast hR
  have hden : 0 < a * R * θ := mul_pos (mul_pos ha hR0) hθ
  have hP := hPool (E.Dat ω) hv (E.ssOf (E.Dat ω)) (E.Cal ω) (zOf (E.Dat ω) (E.Cal ω)) hz ω a ha hWa
  have hterm : ∀ r ∈ (Finset.univ : Finset (Fin R)),
      0 ≤ Wr (E.Dat ω) (E.ssOf (E.Dat ω)) (E.Cal ω) (E.U ω) r *
        eBar (E.Dat ω) (E.ssOf (E.Dat ω)) (E.Cal ω) (zOf (E.Dat ω) (E.Cal ω)) (E.U ω r) / (a * R * θ) :=
    fun r _ => div_nonneg (mul_nonneg (W1_nonneg hv _ _ _) (eBar_nonneg _ _ _ _ _)) hden.le
  have hsum : 1 ≤ ∑ r, Wr (E.Dat ω) (E.ssOf (E.Dat ω)) (E.Cal ω) (E.U ω) r *
      eBar (E.Dat ω) (E.ssOf (E.Dat ω)) (E.Cal ω) (zOf (E.Dat ω) (E.Cal ω)) (E.U ω r) / (a * R * θ) := by
    rw [← Finset.sum_div, le_div_iff₀ hden, one_mul]
    have h1 := lt_of_lt_of_le hlt hP
    rw [lt_div_iff₀ (mul_pos ha hR0)] at h1
    linarith
  simp only [gWe_run]
  calc (1 : ℝ≥0∞) = ENNReal.ofReal 1 := ENNReal.ofReal_one.symm
    _ ≤ ENNReal.ofReal (∑ r, Wr (E.Dat ω) (E.ssOf (E.Dat ω)) (E.Cal ω) (E.U ω) r *
        eBar (E.Dat ω) (E.ssOf (E.Dat ω)) (E.Cal ω) (zOf (E.Dat ω) (E.Cal ω)) (E.U ω r) / (a * R * θ)) :=
        ENNReal.ofReal_le_ofReal hsum
    _ = ∑ r, ENNReal.ofReal (Wr (E.Dat ω) (E.ssOf (E.Dat ω)) (E.Cal ω) (E.U ω) r *
        eBar (E.Dat ω) (E.ssOf (E.Dat ω)) (E.Cal ω) (zOf (E.Dat ω) (E.Cal ω)) (E.U ω r) / (a * R * θ)) :=
        ENNReal.ofReal_sum_of_nonneg hterm

theorem measurable_gWe_sec {n p : ℕ} (ssOf : Data n p → SamplerSettings p)
    (hss : ∀ ss, MeasurableSet {D : Data n p | ssOf D = ss}) {zOf : Data n p → Calib → Finset (Fin p)}
    (hzm : TargetMeasurable zOf) (c0 : ℝ) (x : Data n p × Calib × Bool) : Measurable (gWe ssOf zOf c0 x) :=
  (measurable_gWe ssOf hss hzm c0).of_uncurry_left

theorem T1pool_map_eq {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {Ps : Measure Ω'} {E : RunSetup n p R Ω'}
    (hLaw : RunLaw Ps E) {zOf : Data n p → Calib → Finset (Fin p)} (hzm : TargetMeasurable zOf) (c0 : ℝ)
    (ω : Ω') (r : Fin R) :
    ∫⁻ y, gWe E.ssOf zOf c0 (runX E ω) y ∂(Ps.map fun ω => E.U ω r) =
      ∫⁻ ω', ENNReal.ofReal (Wr (E.Dat ω) (E.ssOf (E.Dat ω)) (E.Cal ω) (E.U ω') r *
        eBar (E.Dat ω) (E.ssOf (E.Dat ω)) (E.Cal ω) (zOf (E.Dat ω) (E.Cal ω)) (E.U ω' r) / c0) ∂Ps := by
  rw [lintegral_map_stream hLaw r (measurable_gWe_sec E.ssOf hLaw.meas_ss hzm c0 (runX E ω))]
  exact lintegral_congr fun ω' => gWe_run E zOf c0 ω ω' r

theorem T1pool_island_le {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {Ps : Measure Ω'}
    {E : RunSetup n p R Ω'} (hLaw : RunLaw Ps E) (hR : 1 ≤ R) {zOf : Data n p → Calib → Finset (Fin p)}
    (hzm : TargetMeasurable zOf) (hMean : HypT1MeanWe Ps E) {a θ : ℝ} (ha : 0 < a) (hθ : 0 < θ) (ω : Ω')
    (hv : ValidData (E.Dat ω)) (hz : zOf (E.Dat ω) (E.Cal ω) ∈ Omega (E.Dat ω)) (r : Fin R) :
    ∫⁻ y, gWe E.ssOf zOf (a * R * θ) (runX E ω) y ∂(Ps.map fun ω => E.U ω r) ≤
      ENNReal.ofReal ((((E.ssOf (E.Dat ω)).B : ℝ) + 5) * deltaZ (E.Dat ω) (zOf (E.Dat ω) (E.Cal ω)) /
        (a * R * θ)) := by
  have hR0 : (0 : ℝ) < R := by exact_mod_cast hR
  have hden : 0 < a * R * θ := mul_pos (mul_pos ha hR0) hθ
  obtain ⟨hint, hle⟩ := hMean (E.Dat ω) hv (E.ssOf (E.Dat ω)) (E.Cal ω) (zOf (E.Dat ω) (E.Cal ω)) hz r
  rw [T1pool_map_eq hLaw hzm _ ω r]
  refine lintegral_ofReal_le (hint.div_const _)
    (fun ω' => div_nonneg (mul_nonneg (W1_nonneg hv _ _ _) (eBar_nonneg _ _ _ _ _)) hden.le) ?_
  rw [integral_div]
  exact (div_le_div_iff_of_pos_right hden).2 hle

/-- The capped conditional bound for (ii) at one launch value (island means `E[W_r ē_r] ≤ (B + 5) δ_z`). -/
theorem T1pool_point {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {Ps : Measure Ω'} {E : RunSetup n p R Ω'}
    (hLaw : RunLaw Ps E) (hR : 1 ≤ R) {zOf : Data n p → Calib → Finset (Fin p)} (hzm : TargetMeasurable zOf)
    (hMean : HypT1MeanWe Ps E) {a θ : ℝ} (ha : 0 < a) (hθ : 0 < θ) (ω : Ω') (hv : ValidData (E.Dat ω))
    (hz : zOf (E.Dat ω) (E.Cal ω) ∈ Omega (E.Dat ω)) :
    min 1 (∑ r, ∫⁻ y, gWe E.ssOf zOf (a * R * θ) (runX E ω) y ∂(Ps.map fun ω => E.U ω r)) ≤
      ENNReal.ofReal (min 1 ((((E.ssOf (E.Dat ω)).B : ℝ) + 5) *
        deltaZ (E.Dat ω) (zOf (E.Dat ω) (E.Cal ω)) / (a * θ))) := by
  have hR0 : (0 : ℝ) < R := by exact_mod_cast hR
  have hRc : (R : ℝ) * ((((E.ssOf (E.Dat ω)).B : ℝ) + 5) * deltaZ (E.Dat ω) (zOf (E.Dat ω) (E.Cal ω)) /
      (a * R * θ)) =
      (((E.ssOf (E.Dat ω)).B : ℝ) + 5) * deltaZ (E.Dat ω) (zOf (E.Dat ω) (E.Cal ω)) / (a * θ) := by
    rw [mul_div_assoc', show a * (R : ℝ) * θ = R * (a * θ) by ring, mul_div_mul_left _ _ hR0.ne']
  refine min_le_ofReal_min_one ((Finset.sum_le_sum fun r _ =>
    T1pool_island_le hLaw hR hzm hMean ha hθ ω hv hz r).trans (le_of_eq ?_))
  rw [sum_const_ofReal, hRc]

/-- **(ii) T(1), pooled.** `Ps(𝓛 ∩ {z ∈ Ω} ∩ {D > θ, min_r W_r ≥ a}) ≤ ∫_𝓛 min{1, (B + 5) δ_z / (aθ)}` (pointwise
Step 0 and (b), the island means `E[W_r ē_r]`). -/
theorem inst_T1_pool {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {Ps : Measure Ω'} {E : RunSetup n p R Ω'}
    (hLaw : RunLaw Ps E) (hR : 1 ≤ R) {zOf : Data n p → Calib → Finset (Fin p)} (hzm : TargetMeasurable zOf)
    (hPool : HypT1Pool Ps E) (hMean : HypT1MeanWe Ps E) {a θ : ℝ} (ha : 0 < a) (hθ : 0 < θ) :
    Ps {ω | ω ∈ E.launch ∧ E.tgt zOf ω ∈ Omega (E.Dat ω) ∧ θ < E.err zOf ω ∧ ∀ r, a ≤ E.W ω r}
      ≤ ∫⁻ ω in E.launch, ENNReal.ofReal (min 1 ((((E.ss ω).B : ℝ) + 5) * E.delta zOf ω / (a * θ))) ∂Ps := by
  have := hLaw.prob
  have hX := measurable_runX hLaw
  have hA := measurableSet_goodSet hLaw hzm
  have hg : ∀ _r : Fin R, Measurable (Function.uncurry (gWe E.ssOf zOf (a * R * θ))) :=
    fun _ => measurable_gWe E.ssOf hLaw.meas_ss hzm _
  have hsub : {ω | ω ∈ E.launch ∧ E.tgt zOf ω ∈ Omega (E.Dat ω) ∧ θ < E.err zOf ω ∧ ∀ r, a ≤ E.W ω r} ⊆
      runX E ⁻¹' goodSet E zOf := fun ω hω => ⟨hω.1, hω.2.1⟩
  have hF : ∀ ω ∈ {ω | ω ∈ E.launch ∧ E.tgt zOf ω ∈ Omega (E.Dat ω) ∧ θ < E.err zOf ω ∧
      ∀ r, a ≤ E.W ω r} ∩ runX E ⁻¹' goodSet E zOf,
      1 ≤ ∑ r ∈ Finset.univ, gWe E.ssOf zOf (a * R * θ) (runX E ω) (E.U ω r) :=
    fun ω hω => T1pool_one_le hR hPool ha hθ ω hω.1.1.1 hω.1.2.1 hω.1.2.2.1 hω.1.2.2.2
  rw [← Set.inter_eq_left.2 hsub]
  refine le_trans (lemM_sum_measure_le Ps hX Finset.univ (fun r => measurable_stream hLaw r)
    (fun r => hLaw.indep r) hg hA hF) ?_
  refine le_trans (setLIntegral_mono' (hX hA)
    (g := fun ω => ENNReal.ofReal (min 1 ((((E.ss ω).B : ℝ) + 5) * E.delta zOf ω / (a * θ))))
    fun ω hω => ?_) (lintegral_mono_set fun ω hω => hω.1)
  exact T1pool_point hLaw hR hzm hMean ha hθ ω hω.1.1 hω.2

open Classical in
/-- `ofReal (U / ε)` is the sum of the island terms `gU` (`U` pooled over the islands). -/
theorem T3U_ofReal_eq {n p R : ℕ} {Ω' : Type*} (E : RunSetup n p R Ω') (hR : 1 ≤ R)
    (zOf : Data n p → Calib → Finset (Fin p)) {ε : ℝ} (hε : 0 < ε) (ω ω' : Ω') :
    ENNReal.ofReal (Uvis (E.Dat ω) (E.ssOf (E.Dat ω)) (E.Cal ω) (zOf (E.Dat ω) (E.Cal ω)) (E.U ω') / ε) =
      ∑ r, gU E.ssOf zOf R ε (runX E ω) (E.U ω' r) := by
  have hR0 : (0 : ℝ) < R := by exact_mod_cast hR
  have hN : (0 : ℝ) < calN (E.Cal ω) := Nat.cast_pos.2 (lt_of_lt_of_le Nat.zero_lt_one (E.Cal ω).2.2)
  have hden : 0 < (R : ℝ) * calN (E.Cal ω) * ε := mul_pos (mul_pos hR0 hN) hε
  have hsplit : Uvis (E.Dat ω) (E.ssOf (E.Dat ω)) (E.Cal ω) (zOf (E.Dat ω) (E.Cal ω)) (E.U ω') / ε =
      ∑ r, ((islandTerms (E.Dat ω) (E.ssOf (E.Dat ω)) (E.Cal ω) (E.U ω' r)).map fun ρs =>
        if visitRec (zOf (E.Dat ω) (E.Cal ω)) ρs then
          eRec (E.Dat ω) (E.ssOf (E.Dat ω)) (calL (E.Cal ω)) (zOf (E.Dat ω) (E.Cal ω)) ρs else 0).sum /
        (R * calN (E.Cal ω) * ε) := by
    unfold Uvis
    rw [div_div, Finset.sum_div]
  simp only [gU_run]
  rw [hsplit]
  exact ENNReal.ofReal_sum_of_nonneg fun r _ => div_nonneg (Usum_nonneg _ _ _ _ _) hden.le

theorem measurable_gU_sec {n p : ℕ} (ssOf : Data n p → SamplerSettings p)
    (hss : ∀ ss, MeasurableSet {D : Data n p | ssOf D = ss}) {zOf : Data n p → Calib → Finset (Fin p)}
    (hzm : TargetMeasurable zOf) (c0 ε0 : ℝ) (x : Data n p × Calib × Bool) :
    Measurable (gU ssOf zOf c0 ε0 x) :=
  (measurable_gU ssOf hss hzm c0 ε0).of_uncurry_left

theorem T3U_map_eq {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {Ps : Measure Ω'} {E : RunSetup n p R Ω'}
    (hLaw : RunLaw Ps E) (hR : 1 ≤ R) {zOf : Data n p → Calib → Finset (Fin p)} (hzm : TargetMeasurable zOf)
    {ε : ℝ} (hε : 0 < ε) (ω : Ω') :
    ∑ r, ∫⁻ y, gU E.ssOf zOf R ε (runX E ω) y ∂(Ps.map fun ω => E.U ω r) =
      ∫⁻ ω', ENNReal.ofReal (Uvis (E.Dat ω) (E.ssOf (E.Dat ω)) (E.Cal ω) (zOf (E.Dat ω) (E.Cal ω))
        (E.U ω') / ε) ∂Ps := by
  have hgs := measurable_gU_sec E.ssOf hLaw.meas_ss hzm (R : ℝ) ε (runX E ω)
  calc ∑ r, ∫⁻ y, gU E.ssOf zOf R ε (runX E ω) y ∂(Ps.map fun ω => E.U ω r)
      = ∑ r, ∫⁻ ω', gU E.ssOf zOf R ε (runX E ω) (E.U ω' r) ∂Ps :=
        Finset.sum_congr rfl fun r _ => lintegral_map_stream hLaw r hgs
    _ = ∫⁻ ω', ∑ r, gU E.ssOf zOf R ε (runX E ω) (E.U ω' r) ∂Ps :=
        (lintegral_finsetSum Finset.univ fun r _ => hgs.comp (measurable_stream hLaw r)).symm
    _ = _ := lintegral_congr fun ω' => (T3U_ofReal_eq E hR zOf hε ω ω').symm

/-- The capped conditional bound for (iii) at one launch value (`E U ≤ (1 - E ν) v ≤ v`). -/
theorem T3U_point {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {Ps : Measure Ω'} {E : RunSetup n p R Ω'}
    (hLaw : RunLaw Ps E) (hR : 1 ≤ R) {zOf : Data n p → Calib → Finset (Fin p)} (hzm : TargetMeasurable zOf)
    (hT3 : HypT3U Ps E) {ε : ℝ} (hε : 0 < ε) (ω : Ω') (hv : ValidData (E.Dat ω))
    (hz : zOf (E.Dat ω) (E.Cal ω) ∈ Omega (E.Dat ω)) :
    min 1 (∑ r, ∫⁻ y, gU E.ssOf zOf R ε (runX E ω) y ∂(Ps.map fun ω => E.U ω r)) ≤
      ENNReal.ofReal (min 1 (min 1 ((((E.ssOf (E.Dat ω)).B : ℝ) + 5) *
        rhoZ (E.Dat ω) (zOf (E.Dat ω) (E.Cal ω))) / ε)) := by
  obtain ⟨hint, -, hle⟩ := hT3 (E.Dat ω) hv (E.ssOf (E.Dat ω)) (E.Cal ω) (zOf (E.Dat ω) (E.Cal ω)) hz
  have hν : 0 ≤ ∫ ω', nuPool (E.Dat ω) (E.ssOf (E.Dat ω)) (E.Cal ω) (zOf (E.Dat ω) (E.Cal ω)) (E.U ω') ∂Ps :=
    integral_nonneg fun ω' => nuPool_nonneg _ _ _ _ _
  have hv0 : 0 ≤ min 1 ((((E.ssOf (E.Dat ω)).B : ℝ) + 5) * rhoZ (E.Dat ω) (zOf (E.Dat ω) (E.Cal ω))) :=
    le_min zero_le_one (mul_nonneg (by positivity) (rhoZ_nonneg hv _))
  refine min_le_ofReal_min_one ?_
  rw [T3U_map_eq hLaw hR hzm hε ω]
  refine lintegral_ofReal_le (hint.div_const ε) (fun ω' => div_nonneg (Uvis_nonneg _ _ _ _ _) hε.le) ?_
  rw [integral_div]
  exact (div_le_div_iff_of_pos_right hε).2 (hle.trans (one_sub_mul_le hν hv0))

/-- **(iii) T(3), the variable `U`.** `Ps(𝓛 ∩ {z ∈ Ω} ∩ {U > ε}) ≤ ∫_𝓛 min{1, v / ε}`, `v = min{1, (B + 5) ρ_z}`
(the island sums `∑_i V_i e_i` and (b)). -/
theorem inst_T3_U {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {Ps : Measure Ω'} {E : RunSetup n p R Ω'}
    (hLaw : RunLaw Ps E) (hR : 1 ≤ R) {zOf : Data n p → Calib → Finset (Fin p)} (hzm : TargetMeasurable zOf)
    (hT3 : HypT3U Ps E) {ε : ℝ} (hε : 0 < ε) :
    Ps {ω | ω ∈ E.launch ∧ E.tgt zOf ω ∈ Omega (E.Dat ω) ∧ ε < E.Uv zOf ω}
      ≤ ∫⁻ ω in E.launch,
          ENNReal.ofReal (min 1 (min 1 ((((E.ss ω).B : ℝ) + 5) * E.rho zOf ω) / ε)) ∂Ps := by
  have := hLaw.prob
  have hX := measurable_runX hLaw
  have hA := measurableSet_goodSet hLaw hzm
  have hg : ∀ _r : Fin R, Measurable (Function.uncurry (gU E.ssOf zOf R ε)) :=
    fun _ => measurable_gU E.ssOf hLaw.meas_ss hzm _ _
  have hsub : {ω | ω ∈ E.launch ∧ E.tgt zOf ω ∈ Omega (E.Dat ω) ∧ ε < E.Uv zOf ω} ⊆
      runX E ⁻¹' goodSet E zOf := fun ω hω => ⟨hω.1, hω.2.1⟩
  have hF : ∀ ω ∈ {ω | ω ∈ E.launch ∧ E.tgt zOf ω ∈ Omega (E.Dat ω) ∧ ε < E.Uv zOf ω} ∩
      runX E ⁻¹' goodSet E zOf, 1 ≤ ∑ r ∈ Finset.univ, gU E.ssOf zOf R ε (runX E ω) (E.U ω r) := by
    intro ω hω
    have hlt : ε < Uvis (E.Dat ω) (E.ssOf (E.Dat ω)) (E.Cal ω) (zOf (E.Dat ω) (E.Cal ω)) (E.U ω) := hω.1.2.2
    have h1 : 1 ≤ Uvis (E.Dat ω) (E.ssOf (E.Dat ω)) (E.Cal ω) (zOf (E.Dat ω) (E.Cal ω)) (E.U ω) / ε := by
      rw [le_div_iff₀ hε, one_mul]
      exact le_of_lt hlt
    rw [← T3U_ofReal_eq E hR zOf hε ω ω, ← ENNReal.ofReal_one]
    exact ENNReal.ofReal_le_ofReal h1
  rw [← Set.inter_eq_left.2 hsub]
  refine le_trans (lemM_sum_measure_le Ps hX Finset.univ (fun r => measurable_stream hLaw r)
    (fun r => hLaw.indep r) hg hA hF) ?_
  refine le_trans (setLIntegral_mono' (hX hA)
    (g := fun ω => ENNReal.ofReal (min 1 (min 1 ((((E.ss ω).B : ℝ) + 5) * E.rho zOf ω) / ε)))
    fun ω hω => ?_) (lintegral_mono_set fun ω hω => hω.1)
  exact T3U_point hLaw hR hzm hT3 hε ω hω.1.1 hω.2

/-- **(iv) T(2), one island.** `Ps(𝓛 ∩ {z ∈ Ω} ∩ {|W_r - 1| > ε}) ≤ ∫_𝓛 min{1, 2π(z) max{o₀, ρ} / ε}`. -/
theorem inst_T2_abs {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {Ps : Measure Ω'} {E : RunSetup n p R Ω'}
    (hLaw : RunLaw Ps E) {zOf : Data n p → Calib → Finset (Fin p)} (hzm : TargetMeasurable zOf)
    (hT2 : HypT2Abs Ps E) (r : Fin R) {ε : ℝ} (hε : 0 < ε) :
    Ps {ω | ω ∈ E.launch ∧ E.tgt zOf ω ∈ Omega (E.Dat ω) ∧ ε < |E.W ω r - 1|}
      ≤ ∫⁻ ω in E.launch, ENNReal.ofReal (min 1 (2 * piPost (E.Dat ω) (E.tgt zOf ω) *
          max (E.o0 zOf ω) (E.rho zOf ω) / ε)) ∂Ps := by
  have := hLaw.prob
  have hX := measurable_runX hLaw
  have hA := measurableSet_goodSet hLaw hzm
  let S : Set ((Data n p × Calib × Bool) × (ℕ → ℝ)) :=
    {q | ε < |(islandRun q.1.1 (E.ssOf q.1.1) q.1.2.1 q.2).Zhat / Zev q.1.1 - 1|}
  have hS : MeasurableSet S :=
    measurableSet_lt measurable_const
      (continuous_abs.measurable.comp ((meas_W1 E.ssOf hLaw.meas_ss).sub_const 1))
  have hF : {ω | ω ∈ E.launch ∧ E.tgt zOf ω ∈ Omega (E.Dat ω) ∧ ε < |E.W ω r - 1|} ⊆
      runX E ⁻¹' goodSet E zOf ∩ {ω | (runX E ω, E.U ω r) ∈ S} :=
    fun ω hω => ⟨⟨hω.1, hω.2.1⟩, hω.2.2⟩
  refine le_trans (lemM_measure_le Ps hX (measurable_stream hLaw r) (hLaw.indep r) hS hA hF) ?_
  refine le_trans (setLIntegral_mono' (hX hA)
    (g := fun ω => ENNReal.ofReal (min 1 (2 * piPost (E.Dat ω) (E.tgt zOf ω) *
      max (E.o0 zOf ω) (E.rho zOf ω) / ε)))
    fun ω hω => ?_) (lintegral_mono_set fun ω hω => hω.1)
  have hsec : MeasurableSet {y | (runX E ω, y) ∈ S} := measurable_prodMk_left hS
  rw [Measure.map_apply (measurable_stream hLaw r) hsec]
  obtain ⟨hint, hle⟩ :=
    hT2 (E.Dat ω) hω.1.1 (E.ssOf (E.Dat ω)) (E.Cal ω) (zOf (E.Dat ω) (E.Cal ω)) hω.2 r
  exact le_ofReal_min_one prob_le_one (measure_lt_le hint (fun _ => abs_nonneg _) hε hle)

/-- Step 0 for (v), pointwise: on `{D > ε}` (`z ∈ Ω`), `1 ≤ ∑_r D_r / (Rε)`. -/
theorem T2D_one_le {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {Ps : Measure Ω'} {E : RunSetup n p R Ω'}
    (hR : 1 ≤ R) {zOf : Data n p → Calib → Finset (Fin p)} (hAvg : HypT1Avg Ps E) {ε : ℝ} (hε : 0 < ε)
    (ω : Ω') (hv : ValidData (E.Dat ω)) (hz : zOf (E.Dat ω) (E.Cal ω) ∈ Omega (E.Dat ω))
    (hlt : ε < errPool (E.Dat ω) (E.ssOf (E.Dat ω)) (E.Cal ω) (zOf (E.Dat ω) (E.Cal ω)) (E.U ω)) :
    1 ≤ ∑ r, gD E.ssOf zOf (R * ε) (runX E ω) (E.U ω r) := by
  have hR0 : (0 : ℝ) < R := by exact_mod_cast hR
  have hden : 0 < (R : ℝ) * ε := mul_pos hR0 hε
  have hP := hAvg (E.Dat ω) hv (E.ssOf (E.Dat ω)) (E.Cal ω) (zOf (E.Dat ω) (E.Cal ω)) hz ω
  have hterm : ∀ r ∈ (Finset.univ : Finset (Fin R)),
      0 ≤ errIsland (E.Dat ω) (E.ssOf (E.Dat ω)) (E.Cal ω) (zOf (E.Dat ω) (E.Cal ω)) (E.U ω) r / (R * ε) :=
    fun r _ => div_nonneg (err1_nonneg _ _ _ _ _) hden.le
  have hsum : 1 ≤ ∑ r, errIsland (E.Dat ω) (E.ssOf (E.Dat ω)) (E.Cal ω) (zOf (E.Dat ω) (E.Cal ω))
      (E.U ω) r / (R * ε) := by
    rw [← Finset.sum_div, le_div_iff₀ hden, one_mul]
    have h1 := lt_of_lt_of_le hlt hP
    rw [lt_div_iff₀ hR0] at h1
    linarith
  simp only [gD_run]
  calc (1 : ℝ≥0∞) = ENNReal.ofReal 1 := ENNReal.ofReal_one.symm
    _ ≤ ENNReal.ofReal (∑ r, errIsland (E.Dat ω) (E.ssOf (E.Dat ω)) (E.Cal ω) (zOf (E.Dat ω) (E.Cal ω))
        (E.U ω) r / (R * ε)) := ENNReal.ofReal_le_ofReal hsum
    _ = ∑ r, ENNReal.ofReal (errIsland (E.Dat ω) (E.ssOf (E.Dat ω)) (E.Cal ω) (zOf (E.Dat ω) (E.Cal ω))
        (E.U ω) r / (R * ε)) := ENNReal.ofReal_sum_of_nonneg hterm

theorem measurable_gD_sec {n p : ℕ} (ssOf : Data n p → SamplerSettings p)
    (hss : ∀ ss, MeasurableSet {D : Data n p | ssOf D = ss}) {zOf : Data n p → Calib → Finset (Fin p)}
    (hzm : TargetMeasurable zOf) (c0 : ℝ) (x : Data n p × Calib × Bool) : Measurable (gD ssOf zOf c0 x) :=
  (measurable_gD ssOf hss hzm c0).of_uncurry_left

theorem T2D_map_eq {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {Ps : Measure Ω'} {E : RunSetup n p R Ω'}
    (hLaw : RunLaw Ps E) {zOf : Data n p → Calib → Finset (Fin p)} (hzm : TargetMeasurable zOf) (c0 : ℝ)
    (ω : Ω') (r : Fin R) :
    ∫⁻ y, gD E.ssOf zOf c0 (runX E ω) y ∂(Ps.map fun ω => E.U ω r) =
      ∫⁻ ω', ENNReal.ofReal (errIsland (E.Dat ω) (E.ssOf (E.Dat ω)) (E.Cal ω) (zOf (E.Dat ω) (E.Cal ω))
        (E.U ω') r / c0) ∂Ps := by
  rw [lintegral_map_stream hLaw r (measurable_gD_sec E.ssOf hLaw.meas_ss hzm c0 (runX E ω))]
  exact lintegral_congr fun ω' => gD_run E zOf c0 ω ω' r

theorem T2D_island_le {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {Ps : Measure Ω'} {E : RunSetup n p R Ω'}
    (hLaw : RunLaw Ps E) (hR : 1 ≤ R) {zOf : Data n p → Calib → Finset (Fin p)} (hzm : TargetMeasurable zOf)
    (hMD : HypT1MeanD Ps E) (hT2 : HypT2Pos Ps E) {ε : ℝ} (hε : 0 < ε) (ω : Ω') (hv : ValidData (E.Dat ω))
    (hz : zOf (E.Dat ω) (E.Cal ω) ∈ Omega (E.Dat ω)) (r : Fin R) :
    ∫⁻ y, gD E.ssOf zOf (R * ε) (runX E ω) y ∂(Ps.map fun ω => E.U ω r) ≤
      ENNReal.ofReal (((((E.ssOf (E.Dat ω)).B : ℝ) + 5) * deltaZ (E.Dat ω) (zOf (E.Dat ω) (E.Cal ω)) +
        piPost (E.Dat ω) (zOf (E.Dat ω) (E.Cal ω)) * max (o0Z (E.Dat ω) (E.ssOf (E.Dat ω)) (zOf (E.Dat ω) (E.Cal ω)))
          (rhoZ (E.Dat ω) (zOf (E.Dat ω) (E.Cal ω)))) / (R * ε)) := by
  have hR0 : (0 : ℝ) < R := by exact_mod_cast hR
  have hden : 0 < (R : ℝ) * ε := mul_pos hR0 hε
  obtain ⟨hint, -, hle⟩ := hMD (E.Dat ω) hv (E.ssOf (E.Dat ω)) (E.Cal ω) (zOf (E.Dat ω) (E.Cal ω)) hz r
  obtain ⟨-, hle2⟩ := hT2 (E.Dat ω) hv (E.ssOf (E.Dat ω)) (E.Cal ω) (zOf (E.Dat ω) (E.Cal ω)) hz r
  rw [T2D_map_eq hLaw hzm _ ω r]
  refine lintegral_ofReal_le (hint.div_const _) (fun ω' => div_nonneg (err1_nonneg _ _ _ _ _) hden.le) ?_
  rw [integral_div]
  exact (div_le_div_iff_of_pos_right hden).2 (hle.trans (add_le_add le_rfl hle2))

/-- The capped conditional bound for (v) at one launch value. -/
theorem T2D_point {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {Ps : Measure Ω'} {E : RunSetup n p R Ω'}
    (hLaw : RunLaw Ps E) (hR : 1 ≤ R) {zOf : Data n p → Calib → Finset (Fin p)} (hzm : TargetMeasurable zOf)
    (hMD : HypT1MeanD Ps E) (hT2 : HypT2Pos Ps E) {ε : ℝ} (hε : 0 < ε) (ω : Ω') (hv : ValidData (E.Dat ω))
    (hz : zOf (E.Dat ω) (E.Cal ω) ∈ Omega (E.Dat ω)) :
    min 1 (∑ r, ∫⁻ y, gD E.ssOf zOf (R * ε) (runX E ω) y ∂(Ps.map fun ω => E.U ω r)) ≤
      ENNReal.ofReal (min 1 (((((E.ssOf (E.Dat ω)).B : ℝ) + 5) * deltaZ (E.Dat ω) (zOf (E.Dat ω) (E.Cal ω)) +
        piPost (E.Dat ω) (zOf (E.Dat ω) (E.Cal ω)) * max (o0Z (E.Dat ω) (E.ssOf (E.Dat ω)) (zOf (E.Dat ω) (E.Cal ω)))
          (rhoZ (E.Dat ω) (zOf (E.Dat ω) (E.Cal ω)))) / ε)) := by
  have hR0 : (0 : ℝ) < R := by exact_mod_cast hR
  refine min_le_ofReal_min_one ((Finset.sum_le_sum fun r _ =>
    T2D_island_le hLaw hR hzm hMD hT2 hε ω hv hz r).trans (le_of_eq ?_))
  rw [sum_const_ofReal, mul_div_assoc', mul_div_mul_left _ _ hR0.ne']

/-- **(v) T(2) reading, the mean of `D`.**
`Ps(𝓛 ∩ {z ∈ Ω} ∩ {D > ε}) ≤ ∫_𝓛 min{1, ((B + 5) δ_z + π(z) max{o₀, ρ}) / ε}`. -/
theorem inst_T2_D {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {Ps : Measure Ω'} {E : RunSetup n p R Ω'}
    (hLaw : RunLaw Ps E) (hR : 1 ≤ R) {zOf : Data n p → Calib → Finset (Fin p)} (hzm : TargetMeasurable zOf)
    (hAvg : HypT1Avg Ps E) (hMD : HypT1MeanD Ps E) (hT2 : HypT2Pos Ps E) {ε : ℝ} (hε : 0 < ε) :
    Ps {ω | ω ∈ E.launch ∧ E.tgt zOf ω ∈ Omega (E.Dat ω) ∧ ε < E.err zOf ω}
      ≤ ∫⁻ ω in E.launch, ENNReal.ofReal (min 1 (((((E.ss ω).B : ℝ) + 5) * E.delta zOf ω +
          piPost (E.Dat ω) (E.tgt zOf ω) * max (E.o0 zOf ω) (E.rho zOf ω)) / ε)) ∂Ps := by
  have := hLaw.prob
  have hX := measurable_runX hLaw
  have hA := measurableSet_goodSet hLaw hzm
  have hg : ∀ _r : Fin R, Measurable (Function.uncurry (gD E.ssOf zOf (R * ε))) :=
    fun _ => measurable_gD E.ssOf hLaw.meas_ss hzm _
  have hsub : {ω | ω ∈ E.launch ∧ E.tgt zOf ω ∈ Omega (E.Dat ω) ∧ ε < E.err zOf ω} ⊆
      runX E ⁻¹' goodSet E zOf := fun ω hω => ⟨hω.1, hω.2.1⟩
  have hF : ∀ ω ∈ {ω | ω ∈ E.launch ∧ E.tgt zOf ω ∈ Omega (E.Dat ω) ∧ ε < E.err zOf ω} ∩
      runX E ⁻¹' goodSet E zOf, 1 ≤ ∑ r ∈ Finset.univ, gD E.ssOf zOf (R * ε) (runX E ω) (E.U ω r) :=
    fun ω hω => T2D_one_le hR hAvg hε ω hω.1.1.1 hω.1.2.1 hω.1.2.2
  rw [← Set.inter_eq_left.2 hsub]
  refine le_trans (lemM_sum_measure_le Ps hX Finset.univ (fun r => measurable_stream hLaw r)
    (fun r => hLaw.indep r) hg hA hF) ?_
  refine le_trans (setLIntegral_mono' (hX hA)
    (g := fun ω => ENNReal.ofReal (min 1 (((((E.ss ω).B : ℝ) + 5) * E.delta zOf ω +
      piPost (E.Dat ω) (E.tgt zOf ω) * max (E.o0 zOf ω) (E.rho zOf ω)) / ε)))
    fun ω hω => ?_) (lintegral_mono_set fun ω hω => hω.1)
  exact T2D_point hLaw hR hzm hMD hT2 hε ω hω.1.1 hω.2

/-! ## 7. Limit forms with (E7) -/

/-- The part of the launch event where the target is infeasible lies in `{δ_z > 1/2}` (D-T5-5). -/
theorem launch_le_good {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] (Ps : Measure Ω')
    (E : RunSetup n p R Ω') (zOf : Data n p → Calib → Finset (Fin p)) (F : Ω' → Prop) :
    Ps {ω | ω ∈ E.launch ∧ F ω} ≤ Ps {ω | ω ∈ E.launch ∧ E.tgt zOf ω ∈ Omega (E.Dat ω) ∧ F ω} +
      Ps {ω | ω ∈ E.launch ∧ 1 / 2 < E.delta zOf ω} := by
  have hsub : {ω | ω ∈ E.launch ∧ F ω} ⊆
      {ω | ω ∈ E.launch ∧ E.tgt zOf ω ∈ Omega (E.Dat ω) ∧ F ω} ∪
        {ω | ω ∈ E.launch ∧ 1 / 2 < E.delta zOf ω} := by
    intro ω hω
    by_cases hz : E.tgt zOf ω ∈ Omega (E.Dat ω)
    · exact Or.inl ⟨hω.1, hz, hω.2⟩
    · refine Or.inr ⟨hω.1, ?_⟩
      show 1 / 2 < deltaZ (E.Dat ω) (E.tgt zOf ω)
      rw [deltaZ_eq_one hω.1.1 hz]
      norm_num
  exact (measure_mono hsub).trans (measure_union_le _ _)

/-- (E7) for the instances: a bound `∫_𝓛 min{1, K δ_z}` on the feasible part gives `LaunchNull`. -/
theorem launchNull_of_cap {p R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)]
    {Ps : ∀ n, Measure (Ω' n)} {E : ∀ n, RunSetup n (p n) (R n) (Ω' n)} (hLaw : ∀ n, RunLaw (Ps n) (E n))
    {zOf : ∀ n, Data n (p n) → Calib → Finset (Fin (p n))} (hzm : ∀ n, TargetMeasurable (zOf n))
    (hconc : LaunchConc Ps E zOf) {K : ℝ} (hK : 0 ≤ K) (F : ∀ n, Ω' n → Prop)
    (hF : ∀ n, Ps n {ω | ω ∈ (E n).launch ∧ (E n).tgt (zOf n) ω ∈ Omega ((E n).Dat ω) ∧ F n ω}
      ≤ ∫⁻ ω in (E n).launch, ENNReal.ofReal (min 1 (K * (E n).delta (zOf n) ω)) ∂(Ps n)) :
    LaunchNull Ps E F := by
  have : ∀ n, IsProbabilityMeasure (Ps n) := fun n => (hLaw n).prob
  have hδ : ∀ n, Measurable fun ω => (E n).delta (zOf n) ω := fun n => measurable_delta (hLaw n) (hzm n)
  have htail : ∀ ε : ℝ, 0 < ε →
      Tendsto (fun n => Ps n ((E n).launch ∩ {ω | ε < (E n).delta (zOf n) ω})) atTop (𝓝 0) :=
    fun ε hε => hconc ε hε
  have h1 := tendsto_setLIntegral_cap hδ htail hK
  have h2 : Tendsto (fun n => Ps n {ω | ω ∈ (E n).launch ∧ 1 / 2 < (E n).delta (zOf n) ω}) atTop (𝓝 0) :=
    hconc (1 / 2) (by norm_num)
  have h3 := h1.add h2
  rw [add_zero] at h3
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds h3 (fun _ => zero_le)
    fun n => (launch_le_good (Ps n) (E n) (zOf n) (F n)).trans (add_le_add (hF n) le_rfl)

/-- On the launch event with `B ≤ 16`, `min{1, (B + 5) δ / (aθ)} ≤ min{1, (21/(aθ)) δ}`. -/
theorem cap_T1_le {n p : ℕ} {D : Data n p} (hD : ValidData D) (z : Finset (Fin p)) {B : ℕ} (hB : B ≤ 16)
    {a θ : ℝ} (ha : 0 < a) (hθ : 0 < θ) :
    ENNReal.ofReal (min 1 (((B : ℝ) + 5) * deltaZ D z / (a * θ))) ≤
      ENNReal.ofReal (min 1 (21 / (a * θ) * deltaZ D z)) := by
  refine ENNReal.ofReal_le_ofReal (le_min (min_le_left _ _) ((min_le_right _ _).trans ?_))
  have hB' : (B : ℝ) ≤ 16 := by exact_mod_cast hB
  have h1 : ((B : ℝ) + 5) * deltaZ D z ≤ 21 * deltaZ D z :=
    mul_le_mul_of_nonneg_right (by linarith) (deltaZ_nonneg hD z)
  rw [show 21 / (a * θ) * deltaZ D z = 21 * deltaZ D z / (a * θ) by ring]
  exact (div_le_div_iff_of_pos_right (mul_pos ha hθ)).2 h1

/-- **T(1), one island, large samples**: under `LaunchConc` and `B ≤ 16` on launch, `Ps(𝓛, D_r > θ, W_r ≥ a) → 0`. -/
theorem null_T1_island {p R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)]
    {Ps : ∀ n, Measure (Ω' n)} {E : ∀ n, RunSetup n (p n) (R n) (Ω' n)} (hLaw : ∀ n, RunLaw (Ps n) (E n))
    {zOf : ∀ n, Data n (p n) → Calib → Finset (Fin (p n))} (hzm : ∀ n, TargetMeasurable (zOf n))
    (hconc : LaunchConc Ps E zOf) (hB : ∀ n, ∀ ω ∈ (E n).launch, ((E n).ss ω).B ≤ 16)
    (hT1 : ∀ n, HypT1Markov (Ps n) (E n)) (rs : ∀ n, Fin (R n)) {a θ : ℝ} (ha : 0 < a) (hθ : 0 < θ) :
    LaunchNull Ps E fun n ω => θ < (E n).errR (zOf n) ω (rs n) ∧ a ≤ (E n).W ω (rs n) := by
  refine launchNull_of_cap hLaw hzm hconc (K := 21 / (a * θ)) (by positivity) _ fun n => ?_
  refine le_trans (inst_T1_island (hLaw n) (hzm n) (hT1 n) (rs n) ha hθ)
    (setLIntegral_mono' (measurableSet_launch (hLaw n)) fun ω hω => ?_)
  exact cap_T1_le hω.1 _ (hB n ω hω) ha hθ

/-- **T(1), pooled, large samples**: `Ps(𝓛, D > θ, min_r W_r ≥ a) → 0`. -/
theorem null_T1_pool {p R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)]
    {Ps : ∀ n, Measure (Ω' n)} {E : ∀ n, RunSetup n (p n) (R n) (Ω' n)} (hLaw : ∀ n, RunLaw (Ps n) (E n))
    (hR : ∀ n, 1 ≤ R n) {zOf : ∀ n, Data n (p n) → Calib → Finset (Fin (p n))}
    (hzm : ∀ n, TargetMeasurable (zOf n)) (hconc : LaunchConc Ps E zOf)
    (hB : ∀ n, ∀ ω ∈ (E n).launch, ((E n).ss ω).B ≤ 16)
    (hPool : ∀ n, HypT1Pool (Ps n) (E n)) (hMean : ∀ n, HypT1MeanWe (Ps n) (E n)) {a θ : ℝ} (ha : 0 < a)
    (hθ : 0 < θ) :
    LaunchNull Ps E fun n ω => θ < (E n).err (zOf n) ω ∧ ∀ r, a ≤ (E n).W ω r := by
  refine launchNull_of_cap hLaw hzm hconc (K := 21 / (a * θ)) (by positivity) _ fun n => ?_
  refine le_trans (inst_T1_pool (hLaw n) (hR n) (hzm n) (hPool n) (hMean n) ha hθ)
    (setLIntegral_mono' (measurableSet_launch (hLaw n)) fun ω hω => ?_)
  exact cap_T1_le hω.1 _ (hB n ω hω) ha hθ

/-- **T(3), large samples**: `Ps(𝓛, U > ε) → 0`. -/
theorem null_T3_U {p R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)]
    {Ps : ∀ n, Measure (Ω' n)} {E : ∀ n, RunSetup n (p n) (R n) (Ω' n)} (hLaw : ∀ n, RunLaw (Ps n) (E n))
    (hR : ∀ n, 1 ≤ R n) {zOf : ∀ n, Data n (p n) → Calib → Finset (Fin (p n))}
    (hzm : ∀ n, TargetMeasurable (zOf n)) (hconc : LaunchConc Ps E zOf)
    (hB : ∀ n, ∀ ω ∈ (E n).launch, ((E n).ss ω).B ≤ 16)
    (hT3 : ∀ n, HypT3U (Ps n) (E n)) {ε : ℝ} (hε : 0 < ε) :
    LaunchNull Ps E fun n ω => ε < (E n).Uv (zOf n) ω := by
  refine launchNull_of_cap hLaw hzm hconc (K := 42 / ε) (by positivity) _ fun n => ?_
  refine le_trans (inst_T3_U (hLaw n) (hR n) (hzm n) (hT3 n) hε)
    (setLIntegral_mono' (measurableSet_launch (hLaw n)) fun ω hω => ?_)
  refine ENNReal.ofReal_le_ofReal (le_min (min_le_left _ _) ((min_le_right _ _).trans ?_))
  rw [show 42 / ε * (E n).delta (zOf n) ω = 42 * (E n).delta (zOf n) ω / ε by ring]
  exact (div_le_div_iff_of_pos_right hε).2 (vcap_le hω.1 _ (hB n ω hω))

end T5
end SmcBvs
