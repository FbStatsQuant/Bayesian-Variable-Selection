import SmcBvs.Thm4.StreamMachine

/-! # Wave 4, GAP-8 and the stream-side part of GAP-9

Paper: `A6_thm4.tex` §A.7.12, "Spaces" (l.865–869), Lemma `A6:lem12` (l.870–888) and "Parts 1–4" (l.889–910).

* GAP-8 moves the fixed-calibration statements to the canonical space of the streams,
  `(Fin R → ℕ → ℝ, P.map U)` with the identity streams `fun u => u`: the law of the streams is a probability
  measure, each coordinate is again an i.i.d. `U[0,1)` stream, and the independence of the islands transfers in
  both directions.
* GAP-9 supplies the bounds `0 ≤ PIP̂ ≤ 1` in the `∃ K` form of `RandomGuardBridge`, the fixed-grid measurability of
  `Vtil`/`VtilPool` in the form of `Part5Bridge`, and the draw-miss events of Lemma `A6:lem12` / "the event of
  Part 4" (l.900–908) in the set forms used by `RandomGuardBridge`.

Every lemma states, in a comment, the consumer hypothesis it discharges. -/

noncomputable section

open MeasureTheory ProbabilityTheory Set
open scoped BigOperators ENNReal

namespace SmcBvs.Thm4.Wave4

/-! ## GAP-8: transport to the canonical space -/

/-- The streams are jointly measurable (each coordinate of each island is). Same proof as
`Part5Bridge.measurable_streams`. -/
theorem measurable_streams_of_iid {R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {P : Measure Ω'}
    {U : Ω' → Fin R → ℕ → ℝ} (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r) : Measurable U :=
  measurable_pi_iff.mpr fun r => measurable_pi_iff.mpr fun i => (hU r).1 i

/-- Independence of a family `f i ∘ U` under `P` is independence of the family `f i` under the law `P.map U`. -/
private theorem iIndepFun_map_iff {Ω' α ι β : Type*} [MeasurableSpace Ω'] [MeasurableSpace α]
    [MeasurableSpace β] {P : Measure Ω'} {U : Ω' → α} (hU : Measurable U) (f : ι → α → β)
    (hf : ∀ i, Measurable (f i)) :
    iIndepFun f (P.map U) ↔ iIndepFun (fun i ω => f i (U ω)) P := by
  have hset : ∀ (S : Finset ι) (sets : ι → Set β), (∀ i, i ∈ S → MeasurableSet (sets i)) →
      (P.map U) (⋂ i ∈ S, f i ⁻¹' sets i) = P (⋂ i ∈ S, (fun ω => f i (U ω)) ⁻¹' sets i) := by
    intro S sets hs
    have hm : MeasurableSet (⋂ i ∈ S, f i ⁻¹' sets i) :=
      Finset.measurableSet_biInter S fun i hi => hf i (hs i hi)
    have hpre : U ⁻¹' (⋂ i ∈ S, f i ⁻¹' sets i) = ⋂ i ∈ S, (fun ω => f i (U ω)) ⁻¹' sets i := by
      ext ω
      simp only [Set.mem_preimage, Set.mem_iInter]
    rw [Measure.map_apply hU hm, hpre]
  have hprod : ∀ (S : Finset ι) (sets : ι → Set β), (∀ i, i ∈ S → MeasurableSet (sets i)) →
      ∏ i ∈ S, (P.map U) (f i ⁻¹' sets i) = ∏ i ∈ S, P ((fun ω => f i (U ω)) ⁻¹' sets i) := by
    intro S sets hs
    exact Finset.prod_congr rfl fun i hi => Measure.map_apply hU (hf i (hs i hi))
  rw [iIndepFun_iff_measure_inter_preimage_eq_mul, iIndepFun_iff_measure_inter_preimage_eq_mul]
  constructor
  · intro h S sets hs
    exact (hset S sets hs).symm.trans ((h S hs).trans (hprod S sets hs))
  · intro h S sets hs
    exact (hset S sets hs).trans ((h S hs).trans (hprod S sets hs).symm)

/-- GAP-8. The law of the streams is a probability measure.
Consumer: the `IsProbabilityMeasure` argument of the Parts 1–3 / Part 5 bridges instantiated at
`Ω' := Fin R → ℕ → ℝ`, `P := P.map U` (inputs `h1`, `h2`, `h3`, `hrate`, `hdraw` of
`RandomGuardBridge.random_calib_fixedN_of_fixed` / `random_calib_asymp_of_fixed`). -/
theorem isProbabilityMeasure_map_streams {R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {P : Measure Ω'}
    (hP : IsProbabilityMeasure P) {U : Ω' → Fin R → ℕ → ℝ}
    (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r) :
    IsProbabilityMeasure (P.map U) :=
  (Measure.isProbabilityMeasure_map_iff (measurable_streams_of_iid hU).aemeasurable).mpr hP

/-- GAP-8. Each coordinate of the canonical space is an i.i.d. `U[0,1)` stream under the law of the streams.
Consumer: the `hU` argument of the fixed-calibration theorems instantiated on the canonical space
(`U := fun u => u`), and the `hu` argument of `StreamMachine.island_draws_miss_le` there. -/
theorem isIIDUniformStream_map_coord {R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {P : Measure Ω'}
    (_hP : IsProbabilityMeasure P) {U : Ω' → Fin R → ℕ → ℝ}
    (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r) (r : Fin R) :
    IsIIDUniformStream (P.map U) fun u : Fin R → ℕ → ℝ => u r := by
  have hmU : Measurable U := measurable_streams_of_iid hU
  have hc : ∀ i : ℕ, Measurable fun u : Fin R → ℕ → ℝ => u r i := fun i =>
    (measurable_pi_apply r).eval
  show (∀ i : ℕ, Measurable fun u : Fin R → ℕ → ℝ => u r i) ∧
    iIndepFun (fun (i : ℕ) (u : Fin R → ℕ → ℝ) => u r i) (P.map U) ∧
    ∀ i : ℕ, (P.map U).map (fun u : Fin R → ℕ → ℝ => u r i) = volume.restrict (Set.Ico (0 : ℝ) 1)
  refine ⟨hc, ?_, fun i => ?_⟩
  · exact (iIndepFun_map_iff hmU (fun (i : ℕ) (u : Fin R → ℕ → ℝ) => u r i) hc).2 (hU r).2.1
  · exact (Measure.map_map (hc i) hmU).trans ((hU r).2.2 i)

/-- GAP-8 (public copy of `RandomGuardBridge`'s private `indep_coordinates_map`): independent islands give
independent coordinates under the law of the streams. -/
theorem iIndepFun_coords_map {R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {P : Measure Ω'}
    {U : Ω' → Fin R → ℕ → ℝ} (hmU : Measurable U) (hi : iIndepFun (fun r ω => U ω r) P) :
    iIndepFun (fun (r : Fin R) (u : Fin R → ℕ → ℝ) => u r) (P.map U) :=
  (iIndepFun_map_iff hmU (fun (r : Fin R) (u : Fin R → ℕ → ℝ) => u r)
    fun r => measurable_pi_apply r).2 hi

/-- GAP-8, pull-back direction (red flag R3). Consumer: the premise of `hcltPool` of
`RandomGuardBridge.random_calib_asymp_of_fixed` is the coordinate form; `Part5Bridge.random_calib_part5d_clt`
needs the island form `∀ k, iIndepFun (fun r ω => U k ω r) P`:
`fun hi => P5clt.2 (fun k => iIndepFun_of_coords_map (hmU k) (hi k))`. -/
theorem iIndepFun_of_coords_map {R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {P : Measure Ω'}
    {U : Ω' → Fin R → ℕ → ℝ} (hmU : Measurable U)
    (hi : iIndepFun (fun (r : Fin R) (u : Fin R → ℕ → ℝ) => u r) (P.map U)) :
    iIndepFun (fun r ω => U ω r) P :=
  (iIndepFun_map_iff hmU (fun (r : Fin R) (u : Fin R → ℕ → ℝ) => u r)
    fun r => measurable_pi_apply r).1 hi

/-! ## GAP-9: bounds `0 ≤ PIP̂ ≤ 1` ("Parts 1–4", l.896–898) -/

/-- Consumer: `hboundR` of `RandomGuardBridge.random_calib_fixedN_of_fixed`
(`∀ r j, ∃ K : ℝ, ∀ c (u : Fin R → ℕ → ℝ), StreamInUnit u → |pipHatR D ss c u r j| ≤ K`), with `K = 1`. -/
theorem pipHatR_abs_le_one {n p R : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) :
    ∀ (r : Fin R) (j : Fin p), ∃ K : ℝ, ∀ c (u : Fin R → ℕ → ℝ), StreamInUnit u →
      |pipHatR D ss c u r j| ≤ K := by
  intro r j
  refine ⟨1, fun c u hu => ?_⟩
  have h := StreamMachine.pipHatR_mem_Icc_of_streamInUnit D hD ss c u hu r j
  have h0 : (0 : ℝ) ≤ pipHatR D ss c u r j := h.1
  have h1 : pipHatR D ss c u r j ≤ 1 := h.2
  exact abs_le.mpr ⟨le_trans (by norm_num) h0, h1⟩

/-- Consumer: `hboundP` of `RandomGuardBridge.random_calib_fixedN_of_fixed`
(`∀ j, ∃ K : ℝ, ∀ c (u : Fin R → ℕ → ℝ), StreamInUnit u → |pipHatPool D ss c u j| ≤ K`), with `K = 1`. -/
theorem pipHatPool_abs_le_one {n p R : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) :
    ∀ j : Fin p, ∃ K : ℝ, ∀ c (u : Fin R → ℕ → ℝ), StreamInUnit u →
      |pipHatPool D ss c u j| ≤ K := by
  intro j
  refine ⟨1, fun c u hu => ?_⟩
  have h := StreamMachine.pipHatPool_mem_Icc_of_streamInUnit D hD ss c u hu j
  have h0 : (0 : ℝ) ≤ pipHatPool D ss c u j := h.1
  have h1 : pipHatPool D ss c u j ≤ 1 := h.2
  exact abs_le.mpr ⟨le_trans (by norm_num) h0, h1⟩

/-! ## GAP-9: measurability at a fixed grid (Lemma `A6:lem12`) -/

/-- Consumer: `hmVu` of `Part5Bridge.random_calib_part5d_clt`
(`∀ g k (r : Fin R), Measurable fun u : Fin R → ℕ → ℝ => Vtil D ss (calOf g k) u r`);
pass `measurable_Vtil_fixed D ss`. -/
theorem measurable_Vtil_fixed {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p) (g : GridL) (k : ℕ)
    (r : Fin R) : Measurable fun u : Fin R → ℕ → ℝ => Vtil D ss (calOf g k) u r := by
  have hpair : Measurable fun u : Fin R → ℕ → ℝ => ((g, u) : GridL × (Fin R → ℕ → ℝ)) :=
    measurable_prodMk_left
  -- elaborate the composition without an expected type (avoids unifying `?f ∘ ?g` against `Vtil`)
  have h := (StreamMachine.measurable_Vtil_grid D ss k r).comp hpair
  simp only [Function.comp_def] at h
  exact h

/-- Consumer: `hmP` of `Part5Bridge.random_calib_part5d_clt`
(`∀ g k, Measurable fun u : Fin R → ℕ → ℝ => VtilPool D ss (calOf g k) u`); pass `measurable_VtilPool_fixed D ss`. -/
theorem measurable_VtilPool_fixed {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p) (g : GridL) (k : ℕ) :
    Measurable fun u : Fin R → ℕ → ℝ => VtilPool D ss (calOf g k) u := by
  have hpair : Measurable fun u : Fin R → ℕ → ℝ => ((g, u) : GridL × (Fin R → ℕ → ℝ)) :=
    measurable_prodMk_left
  -- elaborate the composition without an expected type (avoids unifying `?f ∘ ?g` against `VtilPool`)
  have h := (StreamMachine.measurable_VtilPool_grid (R := R) D ss k).comp hpair
  simp only [Function.comp_def] at h
  exact h

/-! ## GAP-9: the draw-miss events ("the event of Part 4", l.900–908; red flag R5) -/

/-- `S ∉ draws` is `∀ a ∈ draws, a ≠ S`, pointwise in the outcome. -/
theorem hpm_miss_set_eq {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) {α : Type*} (C : α → Calib)
    (V : α → ℕ → ℝ) (S : Finset (Fin p)) :
    {x | S ∉ (islandRun D ss (C x) (V x)).draws} =
      {x | ∀ a ∈ (islandRun D ss (C x) (V x)).draws, a ≠ S} := by
  ext x
  show S ∉ (islandRun D ss (C x) (V x)).draws ↔ ∀ a ∈ (islandRun D ss (C x) (V x)).draws, a ≠ S
  constructor
  · intro h a ha hEq
    rw [hEq] at ha
    exact h ha
  · intro h hS
    exact h S hS rfl

/-- Consumer: `hmiss` of `RandomGuardBridge.random_calib_fixedN_of_fixed`
(`∀ r : Fin R, ∀ S ∈ Omega D, MeasurableSet {z : Calib × (Fin R → ℕ → ℝ) | ∀ S' ∈ … .draws, S' ≠ S}`). -/
theorem hmiss_fixedN {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p) :
    ∀ r : Fin R, ∀ S ∈ Omega D, MeasurableSet {z : Calib × (Fin R → ℕ → ℝ) |
      ∀ S' ∈ (islandRun D ss z.1 (z.2 r)).draws, S' ≠ S} :=
  fun r S _ => StreamMachine.measurable_draws_miss D ss r S

/-- Consumer: `hmiss` of `RandomGuardBridge.random_calib_asymp_of_fixed`
(`∀ k, MeasurableSet {z : GridL × (Fin R → ℕ → ℝ) | hpmPost D ∉ (islandRun … (z.2 ⟨0, _⟩)).draws}`). -/
theorem hmiss_asymp {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p) (hR : 1 ≤ R) :
    ∀ k, MeasurableSet {z : GridL × (Fin R → ℕ → ℝ) |
      hpmPost D ∉ (islandRun D ss (calOf z.1 k) (z.2 ⟨0, by omega⟩)).draws} := by
  intro k
  have he := hpm_miss_set_eq D ss (fun z : GridL × (Fin R → ℕ → ℝ) => calOf z.1 k)
    (fun z => z.2 ⟨0, by omega⟩) (hpmPost D)
  rw [he]
  exact StreamMachine.measurable_draws_miss_grid (R := R) D ss k ⟨0, by omega⟩ (hpmPost D)

/-- Consumer: `hdraw` of `RandomGuardBridge.random_calib_fixedN_of_fixed`
(`∀ c (r : Fin R), ∀ S ∈ Omega D, (P.map U) {u | ∀ S' ∈ (islandRun D ss c (u r)).draws, S' ≠ S} ≤ …`).
`hB` is GAP-4 at universe 0 (the canonical space lives in `Type`). -/
theorem hdraw_fixedN {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (hB : StreamMachine.BackwardLawHyp.{0} D ss) {R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {P : Measure Ω'}
    (hP : IsProbabilityMeasure P) {U : Ω' → Fin R → ℕ → ℝ}
    (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r) :
    ∀ c (r : Fin R), ∀ S ∈ Omega D, (P.map U) {u |
      ∀ S' ∈ (islandRun D ss c (u r)).draws, S' ≠ S} ≤ ENNReal.ofReal ((1 - pi0 D ss S) ^ Npi0 c) := by
  intro c r S hS
  have : IsProbabilityMeasure (P.map U) := isProbabilityMeasure_map_streams hP hU
  exact StreamMachine.island_draws_miss_le D hD ss hB c (P.map U) (fun u : Fin R → ℕ → ℝ => u r)
    (isIIDUniformStream_map_coord hP hU r) S hS

/-- Consumer: `hdraw` of `RandomGuardBridge.random_calib_asymp_of_fixed`
(`∀ (g : GridL) (k : ℕ), (P.map (U k)) {u | hpmPost D ∉ (islandRun D ss (calOf g k) (u ⟨0, _⟩)).draws} ≤ …`).
`hB` is GAP-4 at universe 0. -/
theorem hdraw_asymp {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (hB : StreamMachine.BackwardLawHyp.{0} D ss) {R : ℕ} (hR : 1 ≤ R) {Ω' : Type*} [MeasurableSpace Ω']
    {P : Measure Ω'} (hP : IsProbabilityMeasure P) {U : ℕ → Ω' → Fin R → ℕ → ℝ}
    (hU : ∀ k r, IsIIDUniformStream P fun ω => U k ω r) :
    ∀ (g : GridL) (k : ℕ), (P.map (U k)) {u |
      hpmPost D ∉ (islandRun D ss (calOf g k) (u ⟨0, by omega⟩)).draws} ≤
        ENNReal.ofReal ((1 - pi0 D ss (hpmPost D)) ^ Npi0 (calOf g k)) := by
  intro g k
  have : IsProbabilityMeasure (P.map (U k)) := isProbabilityMeasure_map_streams hP (hU k)
  have he := hpm_miss_set_eq D ss (fun _ : Fin R → ℕ → ℝ => calOf g k)
    (fun u : Fin R → ℕ → ℝ => u ⟨0, by omega⟩) (hpmPost D)
  rw [he]
  exact StreamMachine.island_draws_miss_le D hD ss hB (calOf g k) (P.map (U k))
    (fun u : Fin R → ℕ → ℝ => u ⟨0, by omega⟩) (isIIDUniformStream_map_coord hP (hU k) ⟨0, by omega⟩)
    (hpmPost D) (Positive.hpmPost_mem_Omega D hD)

end SmcBvs.Thm4.Wave4
