import SmcBvs.Thm5.NonVacuity
import SmcBvs.Thm5.Proof
import SmcBvs.Thm4.GlueBackward
import SmcBvs.Thm4.NonVacuity
import SmcBvs.Thm4.Structure
import SmcBvs.ThmD.Proof

/-!
# Theorem 5 and Corollary 4: the output conditions hold together (`CP1_thm5.md` §3)

`Thm5/NonVacuity.lean` treats the assumptions on the data law and the law of the run. This file adds the conditions on
the outputs, jointly with them.

1. **Outputs built from the run** (§§1–3). For EVERY setup `E : RunSetup n p R Ω'` (any data, settings, calibration,
   streams):
   * `runModels`: the models of `Ω` that the run draws from `π₀` or occupies in its terminal rounds, and the block
     submodels of size at most `K`. It is a function of the run, not defined as all of `Ω`
     (with one block it is all of `Ω`);
   * `outRel`, the released method: `Sc = runModels`, `HPM̂` its best model, `T` its top `min{|Sc|, 40p + 1}` models,
     `CH = {HPM̂}`, and the estimates of `islandRun`. It satisfies S5, P1, P2, P3 (`outRel_spec`);
   * `outAug`, the augmented method of C2(ii): the same candidates `CH`, and `Sc` enlarged by all subsets of the
     candidates at which (H) passes. It satisfies S5, P1, P2, P3 and AM (`outAug_spec`);
   * `searchEnds`, all models of `Ω` where a local search can end with `no_improvement`: P5 holds and the set is not
     empty, since it contains the exact `HPM` (`noImprovement_searchEnds`, `hpmPost_mem_searchEnds`);
   * `guardedOut`: outputs that agree with the uninterrupted ones on ANY given completion event and are replaced by an
     arbitrary fallback off it (`runGuardedSpec_guardedOut`, S6).
2. **The joint witness** (§4), `thm5_outputs_nonvacuous`: the data law `trW κ̄`, `PW κ̄`, the joint experiment
   `runE`, `runPs`, any `R_n ≥ 1`, any calibrations, any settings with `B_n ≤ 16`. All assumptions on the data, the run
   and the outputs hold together, for every constant in its range.
3. **The witness is not trivial**: the launch event has probability tending to one (`launch_compl_tendsto`); the
   probability that (H) passes at no candidate tends to zero (`noPassH_tendsto`), so the event in C2(ii) is not
   negligible; and with one block (`J = 1`) the antecedent `o₀(S₀) → 0` of T(2) and the antecedents (V½), (V0) of
   Corollary 4 hold with `C_n` the whole experiment (`o0_tendsto`, `nu_tendsto`).
4. **The mains applied to the witness** (§6); `one_block_closed` has no free parameter.

**What is not shown.**
* In the joint witness `p = 2` and `CH = {HPM̂}`, and every proper subset of a scored model has at most one element,
  so it is already scored by P2; the candidate itself is scored too. AM holds and (H) does pass at the candidate, but the
  enlargement of `Sc` in `outAug` adds no model there (an argument on paper, not a lemma). `outAug_spec` itself holds for every setup and every `p`.
* The antecedents of T(2), (V½) and (V0) are shown only for `J = 1`. Then `π₀ = π` and `W_r = 1`, so tempering has
  nothing to correct. For `J ≥ 2` nothing is shown here.
* `CH = {HPM̂}` leaves out the end points of the local searches, which the paper also lists as candidates of the augmented
  method. The Lean conditions ask only `CH ⊆ Ω`.
* Settings with `B_n > 16`.
* The settings and the calibration of the witness do not depend on the data, and `|Sc| ≤ 4 < 81`, so the store holds
  every scored model.
-/

noncomputable section
open scoped BigOperators ENNReal Topology
open MeasureTheory ProbabilityTheory Finset Filter

namespace SmcBvs.T5.NV

open SmcBvs SmcBvs.Cor2NV SmcBvs.Thm4 SmcBvs.Thm4.Wave4 TransferT LargeSample OneIsland

/-! ## 1. Every start draw and every independence proposal lies in `Ω` -/

section Draws

variable {n p : ℕ}

lemma mem_Omega_iff_card {D : Data n p} (hD : ValidData D) (S : Finset (Fin p)) :
    S ∈ Omega D ↔ S.card ≤ Kc D := by
  unfold Omega Kc
  rw [Finset.mem_filter, Positive.retained_eq_univ D hD]
  simp

lemma Omega_down {D : Data n p} (hD : ValidData D) {S V : Finset (Fin p)} (hS : S ∈ Omega D) (hV : V ⊆ S) :
    V ∈ Omega D :=
  (mem_Omega_iff_card hD V).2 ((Finset.card_le_card hV).trans ((mem_Omega_iff_card hD S).1 hS))

lemma seqMap_all {α β : Type} (f : β → ℕ → α × ℕ) (P : α → Prop) (hf : ∀ b i, P (f b i).1) (bs : List β) :
    ∀ idx, ∀ a ∈ (SmcBvs.seqMap f bs idx).1, P a := by
  induction bs with
  | nil => intro idx a ha; simp [SmcBvs.seqMap] at ha
  | cons b bs ih =>
    intro idx a ha
    rcases List.mem_cons.mp ha with rfl | ha
    · exact hf b idx
    · exact ih _ a ha

lemma drawStep_prop {D : Data n p} (hD : ValidData D) (ss : SamplerSettings p) (u : ℕ → ℝ) (φ : ℝ)
    (ℓ : StepLabel p ss.B) (x : Finset (Fin p)) (i : ℕ) :
    ∀ ξ, (drawStep D ss u φ ℓ x i).2.1 = some ξ → ξ ∈ Omega D := by
  intro ξ h
  cases ℓ with
  | gibbs j => simp [drawStep] at h
  | indep =>
    simp only [drawStep, Option.some.injEq] at h
    rw [← h]
    exact drawBackward_mem_Omega D hD ss u i
  | unifSwap =>
    simp only [drawStep] at h
    split at h
    · simp at h
    · split at h <;> simp at h
  | nbrSwap b =>
    simp only [drawStep] at h
    split at h
    · simp at h
    · split at h
      · simp at h
      · split at h
        · simp at h
        · split at h <;> simp at h

lemma runSteps_prop {D : Data n p} (hD : ValidData D) (ss : SamplerSettings p) (u : ℕ → ℝ) (φ : ℝ)
    (ls : List (Fin (mStar p ss.B))) :
    ∀ (x : Finset (Fin p)) (i : ℕ) (ξ), (runSteps D ss u φ ls x i).2.1 = some ξ → ξ ∈ Omega D := by
  induction ls with
  | nil => intro x i ξ h; simp [runSteps] at h
  | cons ℓ ls ih =>
    intro x i ξ h
    simp only [runSteps] at h
    rcases Option.or_eq_some_iff.1 h with h | ⟨-, h⟩
    · exact drawStep_prop hD ss u φ (labelOf ℓ) x i ξ h
    · exact ih _ _ ξ h

/-- The proposal recorded by a round lies in `Ω`, for every stream. -/
lemma drawRound_prop {D : Data n p} (hD : ValidData D) (ss : SamplerSettings p) (u : ℕ → ℝ) (φ : ℝ)
    (x : Finset (Fin p)) (i : ℕ) : (drawRound D ss u φ x i).1.2.2 ∈ Omega D := by
  simp only [drawRound]
  rcases h : (runSteps D ss u φ (drawOrder u (dfltLabel p ss.B) (List.finRange (mStar p ss.B)) (mStar p ss.B) i).1 x
    (drawOrder u (dfltLabel p ss.B) (List.finRange (mStar p ss.B)) (mStar p ss.B) i).2).2.1 with _ | ξ
  · exact empty_mem_Omega D
  · exact runSteps_prop hD ss u φ _ _ _ ξ h

lemma zipAppend_all {α : Type} (P : α → Prop) :
    ∀ (l1 : List (List α)) (l2 : List α), (∀ r ∈ l1, ∀ x ∈ r, P x) → (∀ x ∈ l2, P x) →
      ∀ r ∈ List.zipWith (fun r x => r ++ [x]) l1 l2, ∀ x ∈ r, P x := by
  intro l1
  induction l1 with
  | nil => intro l2 _ _ r hr; simp at hr
  | cons a l1 ih =>
    intro l2 h1 h2 r hr
    cases l2 with
    | nil => simp at hr
    | cons b l2 =>
      rw [List.zipWith_cons_cons] at hr
      rcases List.mem_cons.1 hr with rfl | hr
      · intro x hx
        rcases List.mem_append.1 hx with hx | hx
        · exact h1 a List.mem_cons_self x hx
        · rw [List.mem_singleton.1 hx]
          exact h2 b List.mem_cons_self
      · exact ih l2 (fun r hr => h1 r (List.mem_cons_of_mem _ hr)) (fun x hx => h2 x (List.mem_cons_of_mem _ hx)) r hr

/-- **Every draw of an island lies in `Ω`**, for every stream (its `N` start draws and all proposals of its rounds). -/
theorem draws_mem_Omega {D : Data n p} (hD : ValidData D) (ss : SamplerSettings p) (c : Calib) (u : ℕ → ℝ) :
    ∀ S ∈ (islandRun D ss c u).draws, S ∈ Omega D := by
  -- the stages: the list of draws so far, and the proposals of the last round of each particle
  have hst : ∀ t, (∀ S ∈ (Structure.stageState D ss c u t).props, S ∈ Omega D) ∧
      ∀ ρ ∈ (Structure.stageState D ss c u t).recs, ρ.2.2 ∈ Omega D := by
    intro t
    induction t with
    | zero =>
      refine ⟨fun S hS => ?_, fun ρ hρ => ?_⟩
      · exact seqMap_all (fun (_ : ℕ) => drawBackward D ss u) (· ∈ Omega D)
          (fun _ i => drawBackward_mem_Omega D hD ss u i) (List.range (calN c)) 0 S hS
      · exact absurd hρ (List.not_mem_nil)
    | succ t ih =>
      rw [Structure.stageState_succ]
      have hr : ∀ ρ ∈ (stageStep D ss u c (Structure.stageState D ss c u t) t).recs, ρ.2.2 ∈ Omega D :=
        seqMap_all _ (fun ρ : RoundRecord p (mStar p ss.B) => ρ.2.2 ∈ Omega D)
          (fun a i => drawRound_prop hD ss u _ _ i) _ _
      refine ⟨fun S hS => ?_, hr⟩
      rcases List.mem_append.1 hS with hS | hS
      · exact ih.1 S hS
      · obtain ⟨ρ, hρ, rfl⟩ := List.mem_map.1 hS
        exact hr ρ hρ
  -- the terminal rounds
  have hterm : ∀ (ts : List ℕ) (st : List (List (RoundRecord p (mStar p ss.B))) × ℕ),
      (∀ r ∈ st.1, ∀ ρ ∈ r, ρ.2.2 ∈ Omega D) →
        ∀ r ∈ (ts.foldl (termStep D ss u) st).1, ∀ ρ ∈ r, ρ.2.2 ∈ Omega D := by
    intro ts
    induction ts with
    | nil => intro st h; exact h
    | cons t ts ih =>
      intro st h
      rw [List.foldl_cons]
      exact ih _ (zipAppend_all (fun ρ : RoundRecord p (mStar p ss.B) => ρ.2.2 ∈ Omega D) _ _ h
        (seqMap_all _ (fun ρ : RoundRecord p (mStar p ss.B) => ρ.2.2 ∈ Omega D)
          (fun recs i => drawRound_prop hD ss u 1 _ i) _ _))
  intro S hS
  have hS' : S ∈ (Structure.stageState D ss c u (calT c)).props ++
      (Structure.terminalRows D ss c u).flatMap fun recs => (recs.drop 1).map fun ρ => ρ.2.2 := hS
  rcases List.mem_append.1 hS' with hS | hS
  · exact (hst (calT c)).1 S hS
  · obtain ⟨recs, hrecs, hS⟩ := List.mem_flatMap.1 hS
    obtain ⟨ρ, hρ, rfl⟩ := List.mem_map.1 hS
    refine hterm (List.range (calL c + 4)) _ ?_ recs hrecs ρ (List.mem_of_mem_drop hρ)
    intro r hr ρ' hρ'
    obtain ⟨ρ0, hρ0, rfl⟩ := List.mem_map.1 hr
    rw [List.mem_singleton.1 hρ']
    exact (hst (calT c)).2 ρ0 hρ0

end Draws

/-! ## 2. Best scored model, top store, scored sets -/

section Outputs

variable {n p : ℕ}

lemma exists_best {D : Data n p} {Sc : Finset (Finset (Fin p))} (hsub : Sc ⊆ Omega D) (hne : Sc.Nonempty) :
    ∃ H, IsBestScored D Sc H := by
  obtain ⟨H, hH, -⟩ := PosOrderCore.existsUnique_isSuccMax (piPost D) Sc hne
  exact ⟨H, hsub, hH.1, hH.2⟩

open Classical in
/-- The `≻`-largest model of a scored set. -/
def bestOf (D : Data n p) (Sc : Finset (Finset (Fin p))) : Finset (Fin p) :=
  if h : ∃ H, IsBestScored D Sc H then Classical.choose h else ∅

lemma bestOf_spec {D : Data n p} {Sc : Finset (Finset (Fin p))} (hsub : Sc ⊆ Omega D) (hne : Sc.Nonempty) :
    IsBestScored D Sc (bestOf D Sc) := by
  have h := exists_best hsub hne
  rw [bestOf, dite_eq_left h]
  exact Classical.choose_spec h

/-- For every `k ≤ |Sc|` the `k` `≻`-largest models of `Sc` form a set. -/
lemma exists_top (D : Data n p) (Sc : Finset (Finset (Fin p))) :
    ∀ k ≤ Sc.card, ∃ T ⊆ Sc, T.card = k ∧ ∀ S ∈ T, ∀ S' ∈ Sc, S' ∉ T → modelGt D S S' := by
  classical
  intro k
  induction k with
  | zero => exact fun _ => ⟨∅, Finset.empty_subset _, rfl, fun S hS => absurd hS (Finset.notMem_empty S)⟩
  | succ k ih =>
    intro hk
    obtain ⟨T, hT, hcard, hbig⟩ := ih (by omega)
    have hne : (Sc \ T).Nonempty := by
      rw [← Finset.card_pos, Finset.card_sdiff_of_subset hT]
      omega
    obtain ⟨H, hH, -⟩ := PosOrderCore.existsUnique_isSuccMax (piPost D) (Sc \ T) hne
    obtain ⟨hHS, hHT⟩ := Finset.mem_sdiff.1 hH.1
    refine ⟨insert H T, Finset.insert_subset hHS hT, by rw [Finset.card_insert_of_notMem hHT, hcard], ?_⟩
    intro S hS S' hS' hn
    rw [Finset.mem_insert, not_or] at hn
    rcases Finset.mem_insert.1 hS with rfl | hS
    · exact hH.2 S' (Finset.mem_sdiff.2 ⟨hS', hn.2⟩) hn.1
    · exact hbig S hS S' hS' hn.2

lemma exists_topStore (D : Data n p) (Sc : Finset (Finset (Fin p))) : ∃ T, IsTopStore D Sc T := by
  obtain ⟨T, h1, h2, h3⟩ := exists_top D Sc (min Sc.card (40 * p + 1)) (min_le_left _ _)
  exact ⟨T, h1, h2, h3⟩

/-- The top store of a scored set (P1). -/
def storeOf (D : Data n p) (Sc : Finset (Finset (Fin p))) : Finset (Finset (Fin p)) :=
  Classical.choose (exists_topStore D Sc)

lemma storeOf_spec (D : Data n p) (Sc : Finset (Finset (Fin p))) : IsTopStore D Sc (storeOf D Sc) :=
  Classical.choose_spec (exists_topStore D Sc)

open Classical in
/-- The models scored by a run: the models of `Ω` that some island draws from `π₀` or occupies in its terminal rounds,
and the block submodels. -/
def runModels (D : Data n p) (ss : SamplerSettings p) (c : Calib) {R : ℕ} (u : Fin R → ℕ → ℝ) :
    Finset (Finset (Fin p)) :=
  (Omega D).filter fun S => (∃ r, S ∈ (islandRun D ss c (u r)).draws) ∨
    (∃ r, ∃ ρs ∈ islandTerms D ss c (u r), ∃ s k, (ρs s).2.1 k = S) ∨ ∃ b, S ⊆ ss.blocks.block b

lemma runModels_sub (D : Data n p) (ss : SamplerSettings p) (c : Calib) {R : ℕ} (u : Fin R → ℕ → ℝ) :
    runModels D ss c u ⊆ Omega D := Finset.filter_subset _ _

lemma runModels_block {D : Data n p} (hD : ValidData D) (ss : SamplerSettings p) (c : Calib) {R : ℕ}
    (u : Fin R → ℕ → ℝ) : BlocksScored D ss (runModels D ss c u) := fun b V hV hc =>
  Finset.mem_filter.2 ⟨(mem_Omega_iff_card hD V).2 hc, Or.inr (Or.inr ⟨b, hV⟩)⟩

lemma runModels_nonempty {D : Data n p} (hD : ValidData D) (ss : SamplerSettings p) (c : Calib) {R : ℕ}
    (u : Fin R → ℕ → ℝ) : (runModels D ss c u).Nonempty :=
  ⟨∅, runModels_block hD ss c u (ss.blocks.blockOf ⟨0, hD.2.1⟩) ∅ (Finset.empty_subset _) (Nat.zero_le _)⟩

open Classical in
/-- The enlarged scored set of the augmented method: `Sc` and all subsets of the candidates at which (H) passes. -/
def augModels (D : Data n p) (Sc CH : Finset (Finset (Fin p))) : Finset (Finset (Fin p)) :=
  Sc ∪ (Omega D).filter fun V => ∃ S ∈ CH, PassH D S ∧ V ⊆ S

/-- The output record of a run with scored set `Sc` and candidates `CH`. -/
def mkOut (D : Data n p) (ss : SamplerSettings p) (c : Calib) {R : ℕ} (u : Fin R → ℕ → ℝ)
    (Sc CH : Finset (Finset (Fin p))) : RunOut p R where
  Zr := fun r => (islandRun D ss c (u r)).Zhat
  pipr := fun r j => pipHatR D ss c u r j
  Sc := Sc
  hpm := bestOf D Sc
  Tlist := storeOf D Sc
  CH := CH

variable {R : ℕ} {Ω' : Type*}

/-- `runModels` at `ω`. -/
def scRel (E : RunSetup n p R Ω') (ω : Ω') : Finset (Finset (Fin p)) :=
  runModels (E.Dat ω) (E.ss ω) (E.Cal ω) (E.U ω)

/-- The candidate list of check (H): the best model found by the run. -/
def chOf (E : RunSetup n p R Ω') (ω : Ω') : Finset (Finset (Fin p)) := {bestOf (E.Dat ω) (scRel E ω)}

/-- The outputs of the **released** method. -/
def outRel (E : RunSetup n p R Ω') (ω : Ω') : RunOut p R :=
  mkOut (E.Dat ω) (E.ss ω) (E.Cal ω) (E.U ω) (scRel E ω) (chOf E ω)

/-- The outputs of the **augmented** method: same run, same candidates, scored set enlarged as in AM. -/
def outAug (E : RunSetup n p R Ω') (ω : Ω') : RunOut p R :=
  mkOut (E.Dat ω) (E.ss ω) (E.Cal ω) (E.U ω) (augModels (E.Dat ω) (scRel E ω) (chOf E ω)) (chOf E ω)

/-- S5, P1, P2, P3 for a scored set between `runModels` and `Ω`. -/
lemma mkOut_spec (E : RunSetup n p R Ω') (Sc CH : Ω' → Finset (Finset (Fin p)))
    (h1 : ∀ ω ∈ E.launch, scRel E ω ⊆ Sc ω) (h2 : ∀ ω ∈ E.launch, Sc ω ⊆ Omega (E.Dat ω))
    (h3 : ∀ ω ∈ E.launch, CH ω ⊆ Omega (E.Dat ω)) :
    let out := fun ω => mkOut (E.Dat ω) (E.ss ω) (E.Cal ω) (E.U ω) (Sc ω) (CH ω)
    RunOutSpec E out ∧ StoreSpec E out ∧
      (∀ ω ∈ E.launch, BlocksScored (E.Dat ω) (E.ss ω) (out ω).Sc) ∧ OccupiedScored E out := by
  intro out
  refine ⟨⟨fun _ _ _ => rfl, fun _ _ _ _ => rfl, fun ω hω r S hS => ?_, fun ω hω => ?_, h3⟩,
    fun ω _ => storeOf_spec _ _, fun ω hω b V hV hc => h1 ω hω (runModels_block hω.1 _ _ _ b V hV hc),
    fun ω hω r ρs hρs s k hmem => ?_⟩
  · exact h1 ω hω (Finset.mem_filter.2 ⟨draws_mem_Omega hω.1 _ _ _ S hS, Or.inl ⟨r, hS⟩⟩)
  · exact bestOf_spec (h2 ω hω) ((runModels_nonempty hω.1 _ _ _).mono (h1 ω hω))
  · exact h1 ω hω (Finset.mem_filter.2 ⟨hmem, Or.inr (Or.inl ⟨r, ρs, hρs, s, k, rfl⟩)⟩)

lemma chOf_sub (E : RunSetup n p R Ω') (ω : Ω') (hω : ω ∈ E.launch) : chOf E ω ⊆ Omega (E.Dat ω) := by
  have h := bestOf_spec (runModels_sub (E.Dat ω) (E.ss ω) (E.Cal ω) (E.U ω)) (runModels_nonempty hω.1 _ _ _)
  exact Finset.singleton_subset_iff.2 (h.1 h.2.1)

/-- **The released outputs satisfy S5, P1, P2, P3**, for every setup. -/
theorem outRel_spec (E : RunSetup n p R Ω') :
    RunOutSpec E (outRel E) ∧ StoreSpec E (outRel E) ∧
      (∀ ω ∈ E.launch, BlocksScored (E.Dat ω) (E.ss ω) (outRel E ω).Sc) ∧ OccupiedScored E (outRel E) :=
  mkOut_spec E (scRel E) (chOf E) (fun _ _ => Finset.Subset.refl _) (fun _ _ => runModels_sub _ _ _ _) (chOf_sub E)

/-- **The augmented outputs satisfy S5, P1, P2, P3 and AM**, for every setup. -/
theorem outAug_spec (E : RunSetup n p R Ω') :
    RunOutSpec E (outAug E) ∧ StoreSpec E (outAug E) ∧
      (∀ ω ∈ E.launch, BlocksScored (E.Dat ω) (E.ss ω) (outAug E ω).Sc) ∧ OccupiedScored E (outAug E) ∧
      AMSpec E (outAug E) := by
  classical
  obtain ⟨h1, h2, h3, h4⟩ := mkOut_spec E (fun ω => augModels (E.Dat ω) (scRel E ω) (chOf E ω)) (chOf E)
    (fun _ _ => Finset.subset_union_left)
    (fun _ _ => Finset.union_subset (runModels_sub _ _ _ _) (Finset.filter_subset _ _)) (chOf_sub E)
  refine ⟨h1, h2, h3, h4, fun ω hω S hS hP V hV => ?_⟩
  exact Finset.mem_union_right _
    (Finset.mem_filter.2 ⟨Omega_down hω.1 (chOf_sub E ω hω hS) hV, S, hS, hP, hV⟩)

/-! ## 3. Search endpoints (P5) and guarded outputs (S6) -/

open Classical in
/-- The models of `Ω` where a local search can end with `no_improvement`: no single addition raises `γ`. -/
def searchEnds (D : Data n p) : Finset (Finset (Fin p)) :=
  (Omega D).filter fun S => S.card < Kc D → ∀ j : Fin p, j ∉ S → gammaPost D (insert j S) ≤ gammaPost D S

theorem noImprovement_searchEnds (D : Data n p) : NoImprovementAt D (searchEnds D) := fun _ hS =>
  Finset.mem_filter.1 hS

/-- The set of endpoints is not empty: it contains the exact highest posterior model. -/
theorem hpmPost_mem_searchEnds {D : Data n p} (hD : ValidData D) : hpmPost D ∈ searchEnds D := by
  obtain ⟨hH, hmax⟩ := Positive.isSuccMax_hpmPost D hD
  refine Finset.mem_filter.2 ⟨hH, fun hc j hj => ?_⟩
  have hins : insert j (hpmPost D) ∈ Omega D := by
    rw [mem_Omega_iff_card hD, Finset.card_insert_of_notMem hj]
    exact hc
  have hle : piPost D (insert j (hpmPost D)) ≤ piPost D (hpmPost D) := by
    rcases hmax _ hins (fun h => hj (h ▸ Finset.mem_insert_self j (hpmPost D))) with h | h
    · exact h.le
    · exact h.1.ge
  rw [gammaPost_eq hD hins, gammaPost_eq hD hH]
  exact mul_le_mul_of_nonneg_right hle (Positive.Zev_pos D hD).le

open Classical in
/-- Delivered outputs of a guarded call: the uninterrupted outputs on the completion event, a fallback off it. -/
def guardedOut {α : Type*} (Cev : Set Ω') (out fallback : Ω' → α) (ω : Ω') : α :=
  if ω ∈ Cev then out ω else fallback ω

/-- S6 for every completion event and every fallback. -/
theorem runGuardedSpec_guardedOut {α : Type*} (E : RunSetup n p R Ω') (Cev : Set Ω') (out fallback : Ω' → α) :
    RunGuardedSpec E Cev out (guardedOut Cev out fallback) := fun _ _ h => ite_eq_left h

end Outputs

/-! ## 4. The joint witness -/

section Joint

variable (κbar : ℝ) (R : ℕ → ℕ) (ss : ∀ n, SamplerSettings ((trW κbar).p n)) (c : ℕ → Calib)

/-- The joint experiments: data and `R n` streams, settings `ss n`, calibration `c n`, delivered, sampler branch. -/
def EW (n : ℕ) : RunSetup n ((trW κbar).p n) (R n) (Data n ((trW κbar).p n) × (Fin (R n) → ℕ → ℝ)) :=
  runE n ((trW κbar).p n) (R n) (ss n) (c n)

/-- The joint laws `P_n ⊗ λ^{⊗R_n}`. -/
def PsW (n : ℕ) : Measure (Data n ((trW κbar).p n) × (Fin (R n) → ℕ → ℝ)) := runPs (R n) (PW κbar n)

instance (n : ℕ) : IsProbabilityMeasure (PW κbar n) := by
  unfold PW TruthSeq.iidLaw TruthSeq.rowLaw; infer_instance

instance : IsProbabilityMeasure lam := by unfold lam; infer_instance

lemma runLaw_W (n : ℕ) : RunLaw (PsW κbar R n) (EW κbar R ss c n) := runLaw (PW κbar n) (ss n) (c n)

lemma map_dat_W (n : ℕ) : (PsW κbar R n).map (EW κbar R ss c n).Dat = PW κbar n := by
  show ((PW κbar n).prod (Measure.pi fun _ : Fin (R n) => lam)).map Prod.fst = PW κbar n
  rw [Measure.map_fst_prod]
  simp

variable {κbar R ss c}

/-- The launch event has probability tending to one: a constant column or a constant response is exceptional
(`p = 2`), and exceptional data have probability tending to zero (Theorem 1). -/
theorem launch_compl_tendsto (hκ : 0 < κbar) :
    Tendsto (fun n => PsW κbar R n (EW κbar R ss c n).launchᶜ) atTop (𝓝 0) := by
  have hS := selAssumptions 1 1 1 1 κbar 1 le_rfl le_rfl le_rfl hκ zero_le_one le_rfl
  obtain ⟨cH, hcH, M0, hM0, h⟩ := thm_th_dist_density 1 1 1 1 κbar le_rfl le_rfl one_pos hκ
  obtain ⟨n0, hn0⟩ := h (trW κbar) (PW κbar) hS.gl hS.sparse hS.dim hS.subg hS.nec hS.snr M0 le_rfl
  have hlim : Tendsto (fun n : ℕ => ENNReal.ofReal ((n : ℝ) ^ (-(cH * M0)))) atTop (𝓝 0) := by
    have h1 := (tendsto_rpow_neg_atTop (mul_pos hcH (zero_lt_one.trans_le hM0))).comp tendsto_natCast_atTop_atTop
    have h2 := (ENNReal.continuous_ofReal.tendsto 0).comp h1
    rwa [ENNReal.ofReal_zero] at h2
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hlim
    (Eventually.of_forall fun _ => zero_le) ?_
  filter_upwards [eventually_ge_atTop (max n0 3)] with n hn
  refine le_trans ?_ (hn0 n (le_trans (le_max_left _ _) hn))
  have hmap := map_dat_W κbar R ss c n
  have hle : ∀ E : Set (Data n ((trW κbar).p n)), PsW κbar R n ((EW κbar R ss c n).Dat ⁻¹' E) ≤ PW κbar n E := fun E =>
    (Measure.le_map_apply (runLaw_W κbar R ss c n).meas_dat.aemeasurable E).trans_eq
      (congrArg (fun μ : Measure (Data n ((trW κbar).p n)) => μ E) hmap)
  refine le_trans ?_ (hle _)
  refine measure_mono fun ω hω => ?_
  refine Or.inl ?_
  show Exceptional ω.1
  have hnv : ¬ ValidData ω.1 := fun h => hω ⟨h, Set.mem_univ _, rfl⟩
  by_contra hE
  rw [Exceptional, not_or, not_lt] at hE
  refine hnv ⟨le_trans (le_max_right _ _) hn, one_le_two, hE.2, fun j => ?_⟩
  have hcard : (retained ω.1).card = Fintype.card (Fin ((trW κbar).p n)) :=
    le_antisymm (Finset.card_le_univ _) ((Fintype.card_fin _).trans_le hE.1)
  have hj : j ∈ retained ω.1 := by
    rw [Finset.eq_univ_of_card _ hcard]
    exact Finset.mem_univ j
  unfold retained at hj
  classical exact (Finset.mem_filter.1 hj).2

/-- The hypotheses of `thm_bridge_S0` for outputs with S5 give concentration at `S₀`. -/
theorem launchConc_W (hκ : 0 < κbar) :
    LaunchConc (PsW κbar R) (EW κbar R ss c) fun n _ _ => (trW κbar).S0 n := by
  obtain ⟨CE, nE, h⟩ := thm_bridge_S0 1 1 1 1 κbar 1 (Csel 1 1 + 1) le_rfl le_rfl one_pos hκ one_pos le_rfl
    (lt_add_one _)
  obtain ⟨nβ, hβ⟩ := betaMin hκ one_pos (Csel 1 1 + 1)
  exact ((h (trW κbar) (PW κbar) (selAssumptions 1 1 1 1 κbar 1 le_rfl le_rfl le_rfl hκ zero_le_one le_rfl) nβ hβ).2
    R _ (PsW κbar R) (EW κbar R ss c) (fun n => outRel (EW κbar R ss c n)) (fun n => (runLaw_W κbar R ss c n).meas_dat)
    (map_dat_W κbar R ss c) fun n => (outRel_spec _).1).1

/-- **The assumptions on the data, the run and the outputs hold together.** For every constant tuple in the ranges of
the mains, every `R_n ≥ 1`, every calibration and all settings with `B_n ≤ 16`: the truth `trW κ̄` with its i.i.d. law,
the joint experiment `EW`, `PsW`, and the augmented outputs `outAug` satisfy
* the data assumptions (`SelAssumptions`: A1–A6, `1 ≤ s₀ ≤ s`, A7′(a)), the floor on every window, A7′(b) from some
  `n_β` for every `C_β`, and `s₀ = 1`;
* (R-B), (R-C) (`RunLaw`), and the data of the run have law `P_n`;
* S5, P1, P2, P3, P4 and AM for ONE output map; P5 for the search endpoints; S6 for every completion event;
* a measurable target `z_n = S₀` with `Π(z_n ∣ D_n) → 1` on the launch event, whose probability tends to one. -/
theorem thm5_outputs_nonvacuous (s : ℕ) (A L cψ φ : ℝ) (hs : 1 ≤ s) (hA : 1 ≤ A) (hL : 1 ≤ L)
    (hκ : 0 < κbar) (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hR : ∀ n, 1 ≤ R n) (hB : ∀ n, (ss n).B ≤ 16) :
    let tr := trW κbar
    let E := EW κbar R ss c
    let Ps := PsW κbar R
    let out := fun n => outAug (E n)
    -- the data
    (SelAssumptions tr (PW κbar) s A L cψ κbar φ ∧ (∀ w : ℕ → ℕ, WindowFloor tr φ w) ∧
      (∀ Cβ : ℝ, ∃ nβ : ℕ, ∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n) ∧ ∀ n, (tr.S0 n).card = 1) ∧
    -- the run
    ((∀ n, RunLaw (Ps n) (E n)) ∧ (∀ n, Measurable (E n).Dat) ∧ (∀ n, (Ps n).map (E n).Dat = PW κbar n) ∧
      (∀ n, 1 ≤ R n) ∧ ∀ n, ∀ ω ∈ (E n).launch, ((E n).ss ω).B ≤ 16) ∧
    -- the outputs
    ((∀ n, RunOutSpec (E n) (out n)) ∧ (∀ n, StoreSpec (E n) (out n)) ∧
      (∀ n, ∀ ω ∈ (E n).launch, BlocksScored ((E n).Dat ω) ((E n).ss ω) (out n ω).Sc) ∧
      (∀ n, OccupiedScored (E n) (out n)) ∧ (∀ n, AMSpec (E n) (out n)) ∧
      (∀ n, ∀ ω ∈ (E n).launch, NoImprovementAt ((E n).Dat ω) (searchEnds ((E n).Dat ω)) ∧
        (searchEnds ((E n).Dat ω)).Nonempty) ∧
      ∀ (n : ℕ) (Cev : Set _) (fallback : _ → RunOut (tr.p n) (R n)),
        RunGuardedSpec (E n) Cev (out n) (guardedOut Cev (out n) fallback)) ∧
    -- the target and the launch event
    ((∀ n, TargetMeasurable fun (_ : Data n (tr.p n)) (_ : Calib) => tr.S0 n) ∧
      LaunchConc Ps E (fun n _ _ => tr.S0 n) ∧ Tendsto (fun n => Ps n (E n).launchᶜ) atTop (𝓝 0)) :=
  ⟨⟨selAssumptions s A L cψ κbar φ hs hA hL hκ hφ0.le hφ1, windowFloor hκ hφ0.le hφ1, betaMin hκ hφ0, card_S0_trW hκ⟩,
    ⟨runLaw_W κbar R ss c, fun n => (runLaw_W κbar R ss c n).meas_dat, map_dat_W κbar R ss c, hR, fun n _ _ => hB n⟩,
    ⟨fun _ => (outAug_spec _).1, fun _ => (outAug_spec _).2.1, fun _ => (outAug_spec _).2.2.1,
      fun _ => (outAug_spec _).2.2.2.1, fun _ => (outAug_spec _).2.2.2.2,
      fun _ _ hω => ⟨noImprovement_searchEnds _, _, hpmPost_mem_searchEnds hω.1⟩,
      fun _ Cev fallback => runGuardedSpec_guardedOut _ Cev _ fallback⟩,
    ⟨fun _ => measurable_const, launchConc_W hκ, launch_compl_tendsto hκ⟩⟩

/-! ## 5. The events and antecedents of the mains are not trivial -/

/-- The probability that (H) passes at NO candidate tends to zero: the event "(H) passes at some `Ŝ ∈ CH`" of C2(ii)
has probability tending to one. -/
theorem noPassH_tendsto (hκ : 0 < κbar) :
    LaunchNull (PsW κbar R) (EW κbar R ss c)
      (fun n ω => ¬ ∃ S ∈ (outAug (EW κbar R ss c n) ω).CH, PassH ((EW κbar R ss c n).Dat ω) S) := by
  obtain ⟨CE, nE, h⟩ := thm_bridge_S0 1 1 1 1 κbar 1 (Csel 1 1 + 1) le_rfl le_rfl one_pos hκ one_pos le_rfl
    (lt_add_one _)
  obtain ⟨nβ, hβ⟩ := betaMin hκ one_pos (Csel 1 1 + 1)
  have h' := ((h (trW κbar) (PW κbar) (selAssumptions 1 1 1 1 κbar 1 le_rfl le_rfl le_rfl hκ zero_le_one le_rfl)
    nβ hβ).2 R _ (PsW κbar R) (EW κbar R ss c) (fun n => outRel (EW κbar R ss c n))
    (fun n => (runLaw_W κbar R ss c n).meas_dat) (map_dat_W κbar R ss c) fun n => (outRel_spec _).1).2.2
  have hlim : Tendsto (fun n : ℕ => ENNReal.ofReal (2 * CE * rN n) + ENNReal.ofReal (2 * CE * rN n)) atTop (𝓝 0) := by
    have h1 := (ENNReal.continuous_ofReal.tendsto _).comp (TS.tendsto_rN.const_mul (2 * CE))
    rw [mul_zero, ENNReal.ofReal_zero] at h1
    have h2 := h1.add h1
    rwa [add_zero] at h2
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hlim (Eventually.of_forall fun _ => zero_le) ?_
  filter_upwards [eventually_ge_atTop (max (max (nWindow (trW κbar) 1 1 1 1) (max nβ nE)) 2)] with n hn
  obtain ⟨h1, -, -, -, h5⟩ := h' n (le_trans (le_max_left _ _) hn)
  refine le_trans (measure_mono fun ω hω => ?_) ((measure_union_le _ _).trans (add_le_add h1 h5))
  obtain ⟨hL, hno⟩ := hω
  have hS0 : (trW κbar).S0 n ∈ (outRel (EW κbar R ss c n) ω).Sc :=
    (rem_search_P2 _ hL.1 _ _ ((outRel_spec (EW κbar R ss c n)).2.2.1 ω hL) _).2 (card_S0_trW hκ n)
      (le_trans (le_max_right _ _) hn)
  by_cases hH : (outRel (EW κbar R ss c n) ω).hpm = (trW κbar).S0 n
  · refine Or.inr ⟨hL, ?_, (card_S0_trW hκ n).le.trans (by norm_num [uCap]), fun hP => hno ⟨_, ?_, hP⟩⟩
    · rw [← hH]; exact Finset.mem_singleton_self _
    · rw [← hH]; exact Finset.mem_singleton_self _
  · exact Or.inl ⟨hL, hS0, hH⟩

end Joint

/-! ### One block: `π₀ = π`, `W_r = 1`, and `ν → 0` -/

section OneBlock

variable {n p : ℕ}

lemma block_univ {ss : SamplerSettings p} (hJ : ss.J = 1) (b : Fin ss.J) : ss.blocks.block b = Finset.univ := by
  refine Finset.filter_true_of_mem fun j _ => Fin.ext ?_
  have := (ss.blocks.blockOf j).isLt
  have := b.isLt
  omega

lemma dFunc_one {ss : SamplerSettings p} (hJ : ss.J = 1) (D : Data n p) (S : Finset (Fin p)) : dFunc D ss S = 0 := by
  unfold dFunc
  simp only [block_univ hJ, Finset.inter_univ, Finset.sum_const, Finset.card_univ, Fintype.card_fin, hJ, one_smul,
    sub_self]

/-- With one block the start law is the posterior. -/
lemma pi0_one {ss : SamplerSettings p} (hJ : ss.J = 1) {D : Data n p} (hD : ValidData D) (S : Finset (Fin p)) :
    pi0 D ss S = piPost D S := by
  by_cases hS : S ∈ Omega D
  · have h := Positive.piPost_div_pi0_eq D ss hD hS
    have hZ := Positive.Zev_eq_mS_empty_mul_Z0bar_mul_pi0_exp_d D ss hD
    have h1 := Positive.pi0_sum_eq_one D ss hD
    simp only [dFunc_one hJ, Real.exp_zero, mul_one, h1] at h hZ
    have hp := Positive.pi0_pos_of_mem_Omega D ss hD hS
    rw [div_eq_iff hp.ne'] at h
    rw [h]
    simp
  · rw [Positive.pi0_eq_zero_of_not_mem D ss hS, Invariance.piPost_eq_zero_of_not_mem D hD hS]

lemma prodF_one {ss : SamplerSettings p} (hJ : ss.J = 1) (D : Data n p) (c : Calib) (u : ℕ → ℝ) :
    ∀ t, (Structure.stageState D ss c u t).prodF = 1 := by
  intro t
  induction t with
  | zero => rfl
  | succ t ih =>
    have hN : (calN c : ℝ) ≠ 0 := by exact_mod_cast (calN_pos c).ne'
    rw [Structure.stageState_succ]
    show (Structure.stageState D ss c u t).prodF * (((Structure.stageState D ss c u t).pop.map fun S =>
      Real.exp ((gridAt (glGrid c.1) (t + 1) - gridAt (glGrid c.1) t) * dFunc D ss S)).sum / calN c) = 1
    simp only [ih, dFunc_one hJ, mul_zero, Real.exp_zero, List.map_const', List.sum_replicate, nsmul_eq_mul, mul_one,
      Structure.stage_population_length, one_mul]
    exact div_self hN

/-- With one block every island evidence estimate is exact, for every stream. -/
lemma Wr_one {ss : SamplerSettings p} (hJ : ss.J = 1) {D : Data n p} (hD : ValidData D) (c : Calib) {R : ℕ}
    (u : Fin R → ℕ → ℝ) (r : Fin R) : Wr D ss c u r = 1 := by
  have hZ := Positive.Zev_eq_mS_empty_mul_Z0bar_mul_pi0_exp_d D ss hD
  simp only [dFunc_one hJ, Real.exp_zero, mul_one, Positive.pi0_sum_eq_one D ss hD] at hZ
  have hp : (stTOf D ss c (u r)).prodF = 1 := prodF_one hJ D c (u r) (calT c)
  unfold Wr
  rw [islandRun_Zhat_eq, hp, mul_one, ← hZ]
  exact div_self (Positive.Zev_pos D hD).ne'

/-- At fixed data with one block, `E ν ≤ δ_z` (T(3) and `W_r = 1`). -/
lemma mean_nu_le {ss : SamplerSettings p} (hJ : ss.J = 1) {D : Data n p} (hD : ValidData D) (c : Calib) {R : ℕ}
    (hR : 1 ≤ R) {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (U : Ω' → Fin R → ℕ → ℝ) (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r) {z : Finset (Fin p)}
    (hz : z ∈ Omega D) :
    Integrable (fun ω => nuPool D ss c z (U ω)) P ∧ ∫ ω, nuPool D ss c z (U ω) ∂P ≤ deltaZ D z := by
  obtain ⟨-, -, ⟨-, hi, -⟩, h4⟩ := thm_bridge_T3 D hD ss c hR P hP U hU z hz
  simp only [Wr_one hJ hD, one_mul] at h4
  refine ⟨hi, ?_⟩
  have hR0 : (0 : ℝ) < R := by exact_mod_cast hR
  unfold nuPool
  rw [integral_div, integral_finsetSum _ fun r _ => (h4 r).1, div_le_iff₀ hR0]
  calc ∑ r, ∫ ω, nuIsland D ss c z (U ω r) ∂P ≤ ∑ _r : Fin R, deltaZ D z := Finset.sum_le_sum fun r _ => (h4 r).2
    _ = deltaZ D z * R := by simp [mul_comm]

variable {κbar : ℝ} {R : ℕ → ℕ} {ss : ∀ n, SamplerSettings ((trW κbar).p n)} {c : ℕ → Calib}

lemma measurable_nuPool (n R : ℕ) (p : ℕ) (ss : SamplerSettings p) (c : Calib) (z : Finset (Fin p)) :
    Measurable fun q : Data n p × (Fin R → ℕ → ℝ) => nuPool q.1 ss c z q.2 := by
  have h1 : Measurable fun q : Data n p × Calib × (ℕ → ℝ) =>
      ((islandTerms q.1 ss q.2.1 q.2.2).map (visN (calL q.2.1) z)).sum :=
    measurable_islandTerms_sum ss (fun L _ ρs => visN L z ρs) fun _ _ => measurable_const
  have h2 : ∀ r : Fin R, Measurable fun q : Data n p × (Fin R → ℕ → ℝ) => nuIsland q.1 ss c z (q.2 r) := fun r =>
    (h1.comp (measurable_fst.prodMk (measurable_const.prodMk ((measurable_pi_apply r).comp measurable_snd)))).div_const
      (calN c : ℝ)
  exact (Finset.measurable_sum _ fun r _ => h2 r).div_const _

/-- **(V0) with `C_n` the whole experiment**, one block: `P(ν > ε) → 0` for every `ε > 0`. Hence also (V½). -/
theorem nu_tendsto (hκ : 0 < κbar) (hR : ∀ n, 1 ≤ R n) (hJ : ∀ n, (ss n).J = 1) :
    ∀ ε : ℝ, 0 < ε → LaunchNull (PsW κbar R) (EW κbar R ss c)
      fun n ω => ε < (EW κbar R ss c n).nu (fun _ _ => (trW κbar).S0 n) ω := by
  intro ε hε
  have hconc := launchConc_W (R := R) (ss := ss) (c := c) hκ
  refine launchNull_of_omega hconc ?_
  refine launchNull_of_cap (fun n => (runLaw_W κbar R ss c n).prob)
    (fun n => measurableSet_launch' (runLaw_W κbar R ss c n))
    (fun n ω => (EW κbar R ss c n).delta (fun _ _ => (trW κbar).S0 n) ω / ε)
    (fun n ω => (EW κbar R ss c n).delta (fun _ _ => (trW κbar).S0 n) ω / ε) (fun n => ?_)
    (fun n ω _ => min_le_right _ _) fun η hη => ?_
  · have hLaw := runLaw_W κbar R ss c n
    have := hLaw.prob
    have hS : MeasurableSet {q : Data n ((trW κbar).p n) × (Fin (R n) → ℕ → ℝ) |
        ε < nuPool q.1 (ss n) (c n) ((trW κbar).S0 n) q.2} :=
      measurableSet_lt measurable_const (measurable_nuPool n (R n) _ (ss n) (c n) _)
    have hA : MeasurableSet {D : Data n ((trW κbar).p n) | ValidData D} := measurableSet_validData
    have hind : IndepFun (Prod.fst : Data n ((trW κbar).p n) × (Fin (R n) → ℕ → ℝ) → _) Prod.snd (PsW κbar R n) :=
      indepFun_prod (μ := PW κbar n) (ν := Measure.pi fun _ : Fin (R n) => lam) measurable_id measurable_id
    have hlaunch : (EW κbar R ss c n).launch = Prod.fst ⁻¹' {D : Data n ((trW κbar).p n) | ValidData D} :=
      Set.ext fun ω => ⟨fun h => h.1, fun h => ⟨h, Set.mem_univ _, rfl⟩⟩
    by_cases hΩ : ∀ D : Data n ((trW κbar).p n), ValidData D → (trW κbar).S0 n ∈ Omega D
    · refine le_trans (lemM_measure_le (PsW κbar R n) measurable_fst measurable_snd hind hS hA
        fun ω hω => ⟨hω.1.1, hω.2.2⟩) ?_
      rw [hlaunch]
      refine setLIntegral_mono' (measurable_fst hA) fun ω hω => ?_
      have hD : ValidData ω.1 := hω
      refine (Measure.map_apply measurable_snd (measurable_prodMk_left (x := ω.1) hS)).trans_le ?_
      obtain ⟨hi, hle⟩ := mean_nu_le (hJ n) hD (c n) (hR n) (PsW κbar R n) hLaw.prob Prod.snd hLaw.iid (hΩ ω.1 hD)
      exact le_ofReal_min_one prob_le_one (measure_lt_le hi (fun ω' => nuPool_nonneg _ _ _ _ _) hε hle)
    · -- `n < 2`: there are no valid data
      refine absurd (fun D hD => ?_) hΩ
      rw [mem_Omega_iff_card hD, card_S0_trW hκ n, Positive.Kc_eq D hD]
      exact le_min hD.2.1 (by have := hD.1; omega)
  · have h := hconc (η * ε) (mul_pos hη hε)
    refine launchNull_mono h fun n ω _ hω => ?_
    exact (lt_div_iff₀ hε).1 hω

/-- **The antecedent of T(2)**, one block: `o₀(S₀) → 0` in probability. -/
theorem o0_tendsto (hκ : 0 < κbar) (hJ : ∀ n, (ss n).J = 1) :
    ∀ ε : ℝ, 0 < ε → LaunchNull (PsW κbar R) (EW κbar R ss c)
      fun n ω => ε < (EW κbar R ss c n).o0 (fun _ _ => (trW κbar).S0 n) ω := by
  intro ε hε
  have hconc := launchConc_W (R := R) (ss := ss) (c := c) hκ
  refine launchNull_mono (launchNull_or (hconc (1 / 2) (by norm_num)) (hconc (ε / 2) (by linarith)))
    fun n ω hL hω => ?_
  by_contra hno
  rw [not_or, not_lt, not_lt] at hno
  obtain ⟨h1, h2⟩ := hno
  have hπ : 1 / 2 ≤ piPost ((EW κbar R ss c n).Dat ω) ((trW κbar).S0 n) := by
    have : 1 - piPost ((EW κbar R ss c n).Dat ω) ((trW κbar).S0 n) ≤ 1 / 2 := h1
    linarith
  have h3 := rhoZ_le_two_deltaZ hL.1 hπ
  have h4 : ε < o0Z ((EW κbar R ss c n).Dat ω) (ss n) ((trW κbar).S0 n) := hω
  rw [o0Z, pi0_one (hJ n) hL.1] at h4
  have h5 : ε < rhoZ ((EW κbar R ss c n).Dat ω) ((trW κbar).S0 n) := h4
  have h6 : deltaZ ((EW κbar R ss c n).Dat ω) ((trW κbar).S0 n) ≤ ε / 2 := h2
  linarith

end OneBlock

/-! ## 6. The mains applied to the witness -/

section Applied

variable {κbar : ℝ} {R : ℕ → ℕ} {ss : ∀ n, SamplerSettings ((trW κbar).p n)} {c : ℕ → Calib}

/-- `thm_bridge_T_large` at the witness, with the antecedent of T(2) discharged (one block): `P(|W_r - 1| > ε) → 0`
and `P(D > ε) → 0`. -/
theorem T_large_applies (hκ : 0 < κbar) (hR : ∀ n, 1 ≤ R n) (hB : ∀ n, (ss n).B ≤ 16) (hJ : ∀ n, (ss n).J = 1) :
    (∀ (rs : ∀ n, Fin (R n)) (ε : ℝ), 0 < ε →
      LaunchNull (PsW κbar R) (EW κbar R ss c) fun n ω => ε < |(EW κbar R ss c n).W ω (rs n) - 1|) ∧
    ∀ ε : ℝ, 0 < ε → LaunchNull (PsW κbar R) (EW κbar R ss c)
      fun n ω => ε < (EW κbar R ss c n).err (fun _ _ => (trW κbar).S0 n) ω :=
  (thm_bridge_T_large (PsW κbar R) (EW κbar R ss c) (runLaw_W κbar R ss c) hR (fun n => outAug (EW κbar R ss c n))
    (fun _ => (outAug_spec _).1) (fun n _ _ => (trW κbar).S0 n) (fun _ => measurable_const) (launchConc_W hκ)
    (Or.inl fun n _ _ => hB n)).2.2.2.2.2.2.2 (o0_tendsto hκ hJ)

/-- `cor_visit` at the witness, with (V½) and (V0) discharged for the whole experiment (one block): both selected
models equal `S₀`, and the estimated inclusion probabilities are close to `1{j ∈ S₀}`, with probability tending to
one. -/
theorem cor_visit_applies (hκ : 0 < κbar) (hR : ∀ n, 1 ≤ R n) (hB : ∀ n, (ss n).B ≤ 16) (hJ : ∀ n, (ss n).J = 1) :
    LaunchNull (PsW κbar R) (EW κbar R ss c) (fun n ω => ω ∈ (Set.univ : Set _) ∧
      ((EW κbar R ss c n).mpm ω ≠ (trW κbar).S0 n ∨ (outAug (EW κbar R ss c n) ω).hpm ≠ (trW κbar).S0 n)) ∧
    ∀ ε : ℝ, 0 < ε → LaunchNull (PsW κbar R) (EW κbar R ss c) fun n ω => ω ∈ (Set.univ : Set _) ∧
      ε < (EW κbar R ss c n).err (fun _ _ => (trW κbar).S0 n) ω := by
  have h := (cor_visit (PsW κbar R) (EW κbar R ss c) (runLaw_W κbar R ss c) hR (fun n => outAug (EW κbar R ss c n))
    (fun _ => (outAug_spec _).1) (fun _ => (outAug_spec _).2.2.2.1) (fun n _ _ => (trW κbar).S0 n)
    (fun _ => measurable_const) (launchConc_W hκ) fun n _ _ => hB n).2.2.2.1 fun _ => Set.univ
  have hν := nu_tendsto (ss := ss) (c := c) hκ hR hJ
  refine ⟨h.1 ⟨1 / 4, by norm_num, launchNull_mono (hν (1 / 4) (by norm_num)) fun n ω _ hω => ?_⟩,
    h.2 fun ε hε => launchNull_mono (hν ε hε) fun n ω _ hω => hω.2⟩
  have := hω.2
  norm_num at this ⊢
  exact this

/-- `thm_bridge_C2ii` at the witness (all constants in their ranges): its hypotheses hold together. -/
theorem C2ii_applies (s : ℕ) (A L cψ φ : ℝ) (hs : 1 ≤ s) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hκ : 0 < κbar) (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) :
    LaunchNull (PsW κbar R) (EW κbar R ss c) fun n ω =>
      (∃ S ∈ (outAug (EW κbar R ss c n) ω).CH, PassH ((EW κbar R ss c n).Dat ω) S) ∧
        (outAug (EW κbar R ss c n) ω).hpm ≠ (trW κbar).S0 n := by
  obtain ⟨h1, h2, h3⟩ := hyps_C2ii s A L cψ κbar φ hs hA hL hκ hφ0 hφ1
  obtain ⟨nβ, hβ⟩ := h3 (max (Csel s A) (Ccert / φ) + 1)
  exact (thm_bridge_C2ii s A L cψ κbar φ _ hA hL hcψ hκ hφ0 hφ1 (lt_add_one _) (trW κbar) (PW κbar) h1 h2 nβ hβ
    (PsW κbar R) (EW κbar R ss c) (fun n => (runLaw_W κbar R ss c n).meas_dat) (map_dat_W κbar R ss c)
    (fun n => outAug (EW κbar R ss c n)) (fun _ => (outAug_spec _).1) fun _ => (outAug_spec _).2.2.2.2).1

/-- `thm_bridge_C2i_search` at the witness, with the non-empty endpoint sets `searchEnds`. -/
theorem C2i_search_applies (s : ℕ) (A L φ : ℝ) (hs : 1 ≤ s) (hA : 1 ≤ A) (hL : 1 ≤ L)
    (hκ : 0 < κbar) (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) :
    LaunchNull (PsW κbar R) (EW κbar R ss c) fun n ω =>
      ∃ S ∈ searchEnds ((EW κbar R ss c n).Dat ω), S.card ≤ uCap ∧ ¬ (trW κbar).S0 n ⊆ S := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩ := hyps_C2i s A L κbar φ hs hA hL hκ hφ0 hφ1
  obtain ⟨nβ, hβ⟩ := h8 (Ccert / φ + 1)
  exact thm_bridge_C2i_search (trW κbar) (PW κbar) s A L κbar φ _ hA hL hκ hφ0 hφ1 h1 h2 h3 h4 h5 h6 h7 (lt_add_one _)
    nβ hβ (PsW κbar R) (EW κbar R ss c) (fun n => (runLaw_W κbar R ss c n).meas_dat) (map_dat_W κbar R ss c)
    (fun n ω => searchEnds ((EW κbar R ss c n).Dat ω)) fun _ _ _ => noImprovement_searchEnds _

/-- `rem_search` at the witness; (SP) comes from P2 and `s₀ = 1` through `rem_search_SP`. -/
theorem rem_search_applies (s : ℕ) (A L cψ φ : ℝ) (hs : 1 ≤ s) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hκ : 0 < κbar) (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) :
    LaunchNull (PsW κbar R) (EW κbar R ss c) fun n ω =>
      (outRel (EW κbar R ss c n) ω).hpm ≠ (trW κbar).S0 n ∨
        mpmList ((EW κbar R ss c n).Dat ω) (outRel (EW κbar R ss c n) ω).Tlist ≠ (trW κbar).S0 n := by
  obtain ⟨nβ, hβ⟩ := betaMin hκ hφ0 (Csel s A + 1)
  have h := (rem_search s A L cψ κbar φ _ hA hL hcψ hκ hφ0 hφ1 (lt_add_one _) (trW κbar) (PW κbar)
    (selAssumptions s A L cψ κbar φ hs hA hL hκ hφ0.le hφ1) nβ hβ (PsW κbar R) (EW κbar R ss c)
    (fun n => (runLaw_W κbar R ss c n).meas_dat) (map_dat_W κbar R ss c) (fun n => outRel (EW κbar R ss c n))
    (fun _ => (outRel_spec _).1) (fun _ => (outRel_spec _).2.1)
    (rem_search_SP (trW κbar) (PsW κbar R) (EW κbar R ss c) (fun n => outRel (EW κbar R ss c n))
      (fun _ => (outRel_spec _).2.2.1) (card_S0_trW hκ))).1
  refine launchNull_mono h fun n ω _ hω => ?_
  rcases hω with h | h
  · exact Or.inl h
  · exact Or.inr (Or.inl h)

/-- `thm_bridge_guarded` at the witness: any completion event, any fallback, any event read on the outputs. -/
example (n : ℕ) (Cev : Set _) (fallback : _ → RunOut ((trW κbar).p n) (R n))
    (Φ : _ → RunOut ((trW κbar).p n) (R n) → Prop) :
    PsW κbar R n {ω | ω ∈ (EW κbar R ss c n).launch ∧ ω ∈ Cev ∧
        Φ ω (guardedOut Cev (outRel (EW κbar R ss c n)) fallback ω)}
      ≤ PsW κbar R n {ω | ω ∈ (EW κbar R ss c n).launch ∧ Φ ω (outRel (EW κbar R ss c n) ω)} :=
  (thm_bridge_guarded (PsW κbar R n) (EW κbar R ss c n) (outRel (EW κbar R ss c n)) _ Cev
    (runGuardedSpec_guardedOut _ Cev _ fallback) fun _ o => o).1 Φ

/-- Concrete settings for `p = 2`: one block, the two predictors are neighbours, one neighbour swap per round. -/
def ssOne : SamplerSettings 2 where
  J := 1
  blocks := ⟨fun _ => 0⟩
  graph :=
    { nbr := fun j => Finset.univ.erase j
      symm := fun j l => by simp [eq_comm]
      irrefl := fun j => Finset.notMem_erase j _ }
  B := 1

/-- A concrete calibration: the grid `ξ = (0, 1/2, 1)`, `N = 2` particles, `L = 1` burn-in round. -/
def cTwo : Calib := calOf ⟨2, (Thm4.NV.gridUnif 2 one_le_two, 1)⟩ 1

/-- `T_large_applies` and `cor_visit_applies` with nothing left open: `κ̄ = 1`, `R_n = 2`, `ssOne`, `cTwo`. -/
theorem one_block_closed :
    let E := EW 1 (fun _ => 2) (fun _ => ssOne) fun _ => cTwo
    let Ps := PsW 1 fun _ => 2
    (∀ (r : Fin 2) (ε : ℝ), 0 < ε → LaunchNull Ps E fun n ω => ε < |(E n).W ω r - 1|) ∧
    (∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ε < (E n).err (fun _ _ => (trW 1).S0 n) ω) ∧
    LaunchNull Ps E fun n ω => (E n).mpm ω ≠ (trW 1).S0 n ∨ (outAug (E n) ω).hpm ≠ (trW 1).S0 n := by
  intro E Ps
  have h1 := T_large_applies (κbar := 1) (R := fun _ => 2) (ss := fun _ => ssOne) (c := fun _ => cTwo) one_pos
    (fun _ => one_le_two) (fun _ => by norm_num [ssOne]) fun _ => rfl
  have h2 := cor_visit_applies (κbar := 1) (R := fun _ => 2) (ss := fun _ => ssOne) (c := fun _ => cTwo) one_pos
    (fun _ => one_le_two) (fun _ => by norm_num [ssOne]) fun _ => rfl
  exact ⟨fun r => h1.1 fun _ => r, h1.2, launchNull_mono h2.1 fun _ _ _ h => ⟨Set.mem_univ _, h⟩⟩

end Applied

end SmcBvs.T5.NV
