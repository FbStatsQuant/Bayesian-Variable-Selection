import SmcBvs.Thm5.Measurable
import SmcBvs.Thm5.Statement

/-!
# Theorem 5, module C1 (part 2): the island run is jointly measurable in (data, calibration, stream)

Paper: `appendix/A7_thm5.tex`, paragraph "Joint measurability used in Lemma `A7:lemM`" (l.91–108). On each piece
of `Calib` with fixed `(T, N, L)` (and fixed `ss`), every elementary draw of the run selects its outcome on the
Borel set `{C_{y-1}(x, d, ξ) ≤ u_{k+1} < C_y(x, d, ξ)}` given the discrete history `x` and the cursor `k`; the
thresholds are measurable in `(d, ξ)` (module part 1). Finite induction over the draws (here: structural induction
over the cursor-threaded definitions of `Thm4/Statement.lean` §4–§6) gives the discrete history as a `DMeas`
function of `(d, ξ, u)`, and the countable union over the pieces (`measurable_of_pieces`) gives joint
measurability on `Data n p × Calib × (ℕ → ℝ)`.

## Interface (exported; namespace `SmcBvs.T5`; `ss : SamplerSettings p` fixed throughout)
* `termsOf D ss c u : List (TerminalRecord p (mStar p ss.B) (calL c))` — the local `terms` of `islandRun`
  (same `let` chain, verbatim; `islandTerms_eq_termsOf` is `rfl`); `islandRun_pipHat_eq_termsOf` (`rfl`): `PIP̂_{r,j} = (terms.map (hRec … j)).sum / N`;
  `stTOf` (the state after the `T` stages) with `islandRun_Zhat_eq` (`rfl`). When `Thm5/Statement.lean`
  provides `islandTerms`, `islandTerms D ss c u = termsOf D ss c u` is `rfl`.
* `measurable_termsFun ss G hG` — for every `G : (L : ℕ) → Data n p × Calib → List (TerminalRecord … L) → γ`
  with `x ↦ G L x ts` measurable for each `L, ts`:
  `Measurable fun q : Data n p × Calib × (ℕ → ℝ) => G (calL q.2.1) (q.1, q.2.1) (termsOf q.1 ss q.2.1 q.2.2)`.
* `measurable_terms_sum ss F hF` — for `F : (L : ℕ) → Data n p × Calib → TerminalRecord … L → ℝ` with
  `x ↦ F L x ρs` measurable: `q ↦ ((termsOf q.1 ss q.2.1 q.2.2).map (F (calL q.2.1) (q.1, q.2.1))).sum` is
  measurable (covers `ē_r`, `ν_r`, the summand of `U`, visit indicators, marks: the target `z` may be a
  measurable function of `(D, c)`; divide by `calN` with `measurable_calN`).
* `measurable_Zhat ss`, `measurable_pipHat ss j` — `q ↦ (islandRun q.1 ss q.2.1 q.2.2).Zhat / .pipHat j`.
* Random inputs: `measurable_termsFun_comp`, `measurable_terms_sum_comp`, `measurable_Zhat_comp`,
  `measurable_pipHat_comp` — the same with `(D, c, u)` replaced by measurable `(Dat ω, Cal ω, V ω)`.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory Finset

namespace SmcBvs
namespace T5

/-! ## 0. Inputs and the categorical draw -/

/-- Measurable data and stream on a parameter space `Ω` (on each piece: `Ω = Data × 𝖦_T × (ℕ → ℝ)`). -/
structure RunIn (n p : ℕ) (Ω : Type*) [MeasurableSpace Ω] where
  D : Ω → Data n p
  u : Ω → ℕ → ℝ
  hD : Measurable D
  hu : Measurable u

/-- **One elementary draw (M2).** For a fixed list of labels and measurable weights, the outcome and the new
cursor are a `DMeas` function: the outcome `y` is selected on `{C_{y-1} ≤ u_idx < C_y}`. -/
theorem dmeas_catDraw {Ω : Type*} [MeasurableSpace Ω] {α : Type} (u : Ω → ℕ → ℝ) (hu : Measurable u)
    (outs : Ω → List (α × ℝ)) (labels : List α) (hl : ∀ ω, (outs ω).map Prod.fst = labels)
    (hw : ∀ i, Measurable fun ω => ((outs ω).map Prod.snd).getD i 0) (idx : ℕ) :
    DMeas fun ω => catDraw (u ω) (outs ω) idx := by
  have hn : ∀ ω, (outs ω).length = labels.length := fun ω => by
    simpa using congrArg List.length (hl ω)
  have hk : Measurable fun ω => catIndex ((outs ω).map Prod.snd) (u ω idx) :=
    Thm4.ListCatCore.measurable_catIndex (fun ω => (outs ω).map Prod.snd) labels.length
      (fun ω => by simp [hn]) hw (fun ω => u ω idx) ((measurable_pi_apply idx).comp hu)
  have e : (fun ω => catDraw (u ω) (outs ω) idx) = fun ω =>
      if labels.length ≤ 1 then (labels.head?, idx)
      else (labels[catIndex ((outs ω).map Prod.snd) (u ω idx)]?, idx + 1) := by
    funext ω
    simp only [catDraw, hn, ← List.head?_map, ← List.getElem?_map, hl]
  rw [e]
  by_cases h1 : labels.length ≤ 1
  · simp only [if_pos h1]
    exact DMeas.const _
  · simp only [if_neg h1]
    exact (DMeas.of_measurable hk).comp fun k => (labels[k]?, idx + 1)

/-- A draw whose outcome list is a fixed list mapped to `(label, measurable weight)`. -/
theorem dmeas_catDraw_map {Ω : Type*} [MeasurableSpace Ω] {β α : Type} (u : Ω → ℕ → ℝ) (hu : Measurable u)
    (ls : List β) (lab : β → α) (wt : β → Ω → ℝ) (hwt : ∀ b, Measurable (wt b)) (idx : ℕ) :
    DMeas fun ω => catDraw (u ω) (ls.map fun b => (lab b, wt b ω)) idx := by
  refine dmeas_catDraw u hu _ (ls.map lab) (fun ω => by rw [List.map_map] <;> rfl) (fun i => ?_) idx
  have e : (fun ω => ((ls.map fun b => (lab b, wt b ω)).map Prod.snd).getD i 0) =
      fun ω => (ls[i]?.map fun b => wt b ω).getD 0 := by
    funext ω
    rw [List.map_map, List.getD_eq_getElem?_getD, List.getElem?_map] <;> rfl
  rw [e]
  cases ls[i]? with
  | none => exact (measurable_const : Measurable fun _ : Ω => (0 : ℝ))
  | some b => exact hwt b

/-- A two-outcome draw `[(x, w), (y, 1 - w)]` (a Gibbs step, an acceptance). -/
theorem dmeas_catDraw_two {Ω : Type*} [MeasurableSpace Ω] {α : Type} (u : Ω → ℕ → ℝ) (hu : Measurable u)
    (x y : α) (w : Ω → ℝ) (hw : Measurable w) (idx : ℕ) :
    DMeas fun ω => catDraw (u ω) [(x, w ω), (y, 1 - w ω)] idx := by
  refine dmeas_catDraw u hu _ [x, y] (fun _ => rfl) (fun i => ?_) idx
  rcases i with _ | _ | i
  · simpa using hw
  · simp only [List.map_cons, List.map_nil, List.getD_cons_succ, List.getD_cons_zero]
    exact measurable_const.sub hw
  · simpa using (measurable_const : Measurable fun _ : Ω => (0 : ℝ))

/-- `seqMap` of draws that are `DMeas` for every fixed input. -/
theorem dmeas_seqMap {Ω : Type*} [MeasurableSpace Ω] {β α : Type} (f : Ω → β → ℕ → α × ℕ)
    (hf : ∀ b i, DMeas fun ω => f ω b i) (bs : List β) (idx : Ω → ℕ) (hidx : DMeas idx) :
    DMeas fun ω => seqMap (f ω) bs (idx ω) := by
  induction bs generalizing idx with
  | nil => exact hidx.comp fun i => (([] : List α), i)
  | cons b bs ih =>
    have hr : DMeas fun ω => f ω b (idx ω) := hidx.bind (fun i ω => f ω b i) fun i => hf b i
    have hrs := ih (fun ω => (f ω b (idx ω)).2) (hr.comp Prod.snd)
    exact (hr.prod hrs).comp fun z => (z.1.1 :: z.2.1, z.2.2)

/-- `foldl` of steps that are `DMeas` for every fixed state. -/
theorem dmeas_foldl {Ω : Type*} [MeasurableSpace Ω] {S β : Type} (step : Ω → S → β → S)
    (hs : ∀ s b, DMeas fun ω => step ω s b) (bs : List β) (init : Ω → S) (hi : DMeas init) :
    DMeas fun ω => bs.foldl (step ω) (init ω) := by
  induction bs generalizing init with
  | nil => exact hi
  | cons b bs ih => exact ih _ (hi.bind (fun s ω => step ω s b) fun s => hs s b)

/-! ## 1. The backward sampler, the moves, the rounds -/

variable {n p : ℕ}

theorem dmeas_drawBlockSizes {Ω : Type*} [MeasurableSpace Ω] (I : RunIn n p Ω) (ss : SamplerSettings p) :
    ∀ b s idx : ℕ, DMeas fun ω => drawBlockSizes (I.D ω) ss (I.u ω) b s idx
  | 0, _, idx => DMeas.const ((fun _ => 0 : ℕ → ℕ), idx)
  | b + 1, s, idx => by
    have hr := dmeas_catDraw_map I.u I.hu (List.range (min (blockN ss b).card s + 1)) (fun j => j)
      (fun j ω => eBlock (I.D ω) ss b j * FTable (I.D ω) ss b (s - j) / FTable (I.D ω) ss (b + 1) s)
      (fun j => (((measurable_eBlock ss b j).mul (measurable_FTable ss b _)).div
        (measurable_FTable ss _ _)).comp I.hD) idx
    exact hr.bind (fun r ω => (Function.update (drawBlockSizes (I.D ω) ss (I.u ω) b (s - r.1.getD 0) r.2).1 b
        (r.1.getD 0), (drawBlockSizes (I.D ω) ss (I.u ω) b (s - r.1.getD 0) r.2).2))
      fun r => (dmeas_drawBlockSizes I ss b _ _).comp fun rest => (Function.update rest.1 b (r.1.getD 0), rest.2)

theorem dmeas_drawSubsets {Ω : Type*} [MeasurableSpace Ω] (I : RunIn n p Ω) (ss : SamplerSettings p)
    (js : ℕ → ℕ) : ∀ (bs : List ℕ) (idx : ℕ), DMeas fun ω => drawSubsets (I.D ω) ss (I.u ω) js bs idx
  | [], idx => DMeas.const ((∅ : Finset (Fin p)), idx)
  | b :: bs, idx => by
    have hr := dmeas_catDraw_map I.u I.hu ((blockN ss b).powersetCard (js b)).toList (fun U => U)
      (fun U ω => rRatio (I.D ω) U / eBlock (I.D ω) ss b (js b))
      (fun U => ((measurable_rRatio U).div (measurable_eBlock ss b _)).comp I.hD) idx
    exact hr.bind (fun r ω => (r.1.getD ∅ ∪ (drawSubsets (I.D ω) ss (I.u ω) js bs r.2).1,
        (drawSubsets (I.D ω) ss (I.u ω) js bs r.2).2))
      fun r => (dmeas_drawSubsets I ss js bs r.2).comp fun rest => (r.1.getD ∅ ∪ rest.1, rest.2)

/-- The backward sampler (Lemma `A6:lem0`): its label list `0, …, K` depends on the data through `K = Kc D`,
a measurable integer, so the draw is first split along the value of `K`. -/
theorem dmeas_drawBackward {Ω : Type*} [MeasurableSpace Ω] (I : RunIn n p Ω) (ss : SamplerSettings p)
    (idx : ℕ) : DMeas fun ω => drawBackward (I.D ω) ss (I.u ω) idx := by
  have hK : DMeas fun ω => Kc (I.D ω) := DMeas.of_measurable (measurable_Kc.comp I.hD)
  have hr1 : DMeas fun ω => catDraw (I.u ω) ((List.range (Kc (I.D ω) + 1)).map fun k =>
      (k, wPrior (pret (I.D ω)) k * FTable (I.D ω) ss ss.J k / D0Table (I.D ω) ss)) idx :=
    hK.bind (fun K ω => catDraw (I.u ω) ((List.range (K + 1)).map fun k =>
        (k, wPrior (pret (I.D ω)) k * FTable (I.D ω) ss ss.J k / D0Table (I.D ω) ss)) idx)
      fun K => dmeas_catDraw_map I.u I.hu (List.range (K + 1)) (fun k => k)
        (fun k ω => wPrior (pret (I.D ω)) k * FTable (I.D ω) ss ss.J k / D0Table (I.D ω) ss)
        (fun k => (((measurable_wPrior_pret k).mul (measurable_FTable ss _ _)).div
          (measurable_D0Table ss)).comp I.hD) idx
  have hr2 := hr1.bind (fun r ω => drawBlockSizes (I.D ω) ss (I.u ω) ss.J (r.1.getD 0) r.2)
    fun r => dmeas_drawBlockSizes I ss _ _ _
  exact hr2.bind (fun r ω => drawSubsets (I.D ω) ss (I.u ω) r.1 (List.range ss.J) r.2)
    fun r => dmeas_drawSubsets I ss r.1 _ _

/-- One elementary step (S3) at a measurable temperature, from a fixed state and cursor. -/
theorem dmeas_drawStep {Ω : Type*} [MeasurableSpace Ω] (I : RunIn n p Ω) (ss : SamplerSettings p)
    (φ : Ω → ℝ) (hφ : Measurable φ) (ℓ : StepLabel p ss.B) (S : Finset (Fin p)) (idx : ℕ) :
    DMeas fun ω => drawStep (I.D ω) ss (I.u ω) (φ ω) ℓ S idx := by
  have hγ : ∀ S', Measurable fun ω => gammaPhi (I.D ω) ss (φ ω) S' := fun S' =>
    measurable_gammaPhi_comp ss S' I.hD hφ
  cases ℓ with
  | gibbs j =>
    have ho : Measurable fun ω => oProb (I.D ω) ss (φ ω) j S :=
      measurable_oProb_comp ss j S I.hD hφ
    exact (dmeas_catDraw_two I.u I.hu (insert j S) (S.erase j) _ ho idx).comp
      fun r => (r.1.getD S, (none : Option (Finset (Fin p))), r.2)
  | unifSwap =>
    by_cases hc : S.card = 0 ∨ S.card = p
    · refine (DMeas.const ((S, none, idx) : Finset (Fin p) × Option (Finset (Fin p)) × ℕ)).congr
        fun ω => ?_
      simp only [drawStep, if_pos hc] <;> rfl
    · have hrj := dmeas_catDraw_map I.u I.hu (S.sort (· ≤ ·)) (fun j => j)
        (fun _ _ => (1 : ℝ) / S.card) (fun _ => measurable_const) idx
      refine (hrj.bind (fun rj ω =>
          match rj.1, (catDraw (I.u ω) (((univ \ S).sort (· ≤ ·)).map fun l =>
            (l, (1 : ℝ) / ((p : ℝ) - S.card))) rj.2).1 with
          | some j, some l =>
            (if (catDraw (I.u ω) [(true, min 1 (gammaPhi (I.D ω) ss (φ ω) (insert l (S.erase j)) /
                gammaPhi (I.D ω) ss (φ ω) S)), (false, 1 - min 1 (gammaPhi (I.D ω) ss (φ ω)
                (insert l (S.erase j)) / gammaPhi (I.D ω) ss (φ ω) S))]
                (catDraw (I.u ω) (((univ \ S).sort (· ≤ ·)).map fun l =>
                  (l, (1 : ℝ) / ((p : ℝ) - S.card))) rj.2).2).1 = some true
              then insert l (S.erase j) else S, (none : Option (Finset (Fin p))),
              (catDraw (I.u ω) [(true, min 1 (gammaPhi (I.D ω) ss (φ ω) (insert l (S.erase j)) /
                gammaPhi (I.D ω) ss (φ ω) S)), (false, 1 - min 1 (gammaPhi (I.D ω) ss (φ ω)
                (insert l (S.erase j)) / gammaPhi (I.D ω) ss (φ ω) S))]
                (catDraw (I.u ω) (((univ \ S).sort (· ≤ ·)).map fun l =>
                  (l, (1 : ℝ) / ((p : ℝ) - S.card))) rj.2).2).2)
          | _, _ => (S, (none : Option (Finset (Fin p))), (catDraw (I.u ω) (((univ \ S).sort (· ≤ ·)).map fun l =>
            (l, (1 : ℝ) / ((p : ℝ) - S.card))) rj.2).2)) fun rj => ?_).congr fun ω => ?_
      · have hrl := dmeas_catDraw_map I.u I.hu ((univ \ S).sort (· ≤ ·)) (fun l => l)
          (fun _ _ => (1 : ℝ) / ((p : ℝ) - S.card)) (fun _ => measurable_const) rj.2
        refine hrl.bind (fun rl ω => match rj.1, rl.1 with
          | some j, some l =>
            (if (catDraw (I.u ω) [(true, min 1 (gammaPhi (I.D ω) ss (φ ω) (insert l (S.erase j)) /
                gammaPhi (I.D ω) ss (φ ω) S)), (false, 1 - min 1 (gammaPhi (I.D ω) ss (φ ω)
                (insert l (S.erase j)) / gammaPhi (I.D ω) ss (φ ω) S))] rl.2).1 = some true
              then insert l (S.erase j) else S, (none : Option (Finset (Fin p))),
              (catDraw (I.u ω) [(true, min 1 (gammaPhi (I.D ω) ss (φ ω) (insert l (S.erase j)) /
                gammaPhi (I.D ω) ss (φ ω) S)), (false, 1 - min 1 (gammaPhi (I.D ω) ss (φ ω)
                (insert l (S.erase j)) / gammaPhi (I.D ω) ss (φ ω) S))] rl.2).2)
          | _, _ => (S, (none : Option (Finset (Fin p))), rl.2)) fun rl => ?_
        rcases rj with ⟨_ | j, i1⟩ <;> rcases rl with ⟨_ | l, i2⟩
        · exact DMeas.const (S, (none : Option (Finset (Fin p))), i2)
        · exact DMeas.const (S, (none : Option (Finset (Fin p))), i2)
        · exact DMeas.const (S, (none : Option (Finset (Fin p))), i2)
        · exact (dmeas_catDraw_two I.u I.hu true false _
            (measurable_const.min ((hγ _).div (hγ S))) i2).comp
            fun ra => (if ra.1 = some true then insert l (S.erase j) else S,
              (none : Option (Finset (Fin p))), ra.2)
      · simp only [drawStep, if_neg hc] <;> rfl
  | nbrSwap b =>
    by_cases hc : S = ∅
    · refine (DMeas.const ((S, none, idx) : Finset (Fin p) × Option (Finset (Fin p)) × ℕ)).congr
        fun ω => ?_
      simp only [drawStep, if_pos hc] <;> rfl
    · have hrj := dmeas_catDraw_map I.u I.hu (S.sort (· ≤ ·)) (fun j => j)
        (fun _ _ => (1 : ℝ) / S.card) (fun _ => measurable_const) idx
      refine (hrj.bind (fun rj ω => match rj.1 with
          | none => (S, (none : Option (Finset (Fin p))), rj.2)
          | some j =>
            if ss.graph.nbr j \ S = ∅ then (S, (none : Option (Finset (Fin p))), rj.2) else
            match (catDraw (I.u ω) (((ss.graph.nbr j \ S).sort (· ≤ ·)).map fun l =>
                (l, (1 : ℝ) / (ss.graph.nbr j \ S).card)) rj.2).1 with
            | none => (S, (none : Option (Finset (Fin p))), (catDraw (I.u ω) (((ss.graph.nbr j \ S).sort (· ≤ ·)).map fun l =>
                (l, (1 : ℝ) / (ss.graph.nbr j \ S).card)) rj.2).2)
            | some l =>
              (if (catDraw (I.u ω) [(true, min 1 (gammaPhi (I.D ω) ss (φ ω) (insert l (S.erase j)) /
                  gammaPhi (I.D ω) ss (φ ω) S * (((ss.graph.nbr j \ S).card : ℝ) /
                  (ss.graph.nbr l \ insert l (S.erase j)).card))), (false, 1 - min 1
                  (gammaPhi (I.D ω) ss (φ ω) (insert l (S.erase j)) / gammaPhi (I.D ω) ss (φ ω) S *
                  (((ss.graph.nbr j \ S).card : ℝ) / (ss.graph.nbr l \ insert l (S.erase j)).card)))]
                  (catDraw (I.u ω) (((ss.graph.nbr j \ S).sort (· ≤ ·)).map fun l =>
                    (l, (1 : ℝ) / (ss.graph.nbr j \ S).card)) rj.2).2).1 = some true
                then insert l (S.erase j) else S, (none : Option (Finset (Fin p))),
                (catDraw (I.u ω) [(true, min 1 (gammaPhi (I.D ω) ss (φ ω) (insert l (S.erase j)) /
                  gammaPhi (I.D ω) ss (φ ω) S * (((ss.graph.nbr j \ S).card : ℝ) /
                  (ss.graph.nbr l \ insert l (S.erase j)).card))), (false, 1 - min 1
                  (gammaPhi (I.D ω) ss (φ ω) (insert l (S.erase j)) / gammaPhi (I.D ω) ss (φ ω) S *
                  (((ss.graph.nbr j \ S).card : ℝ) / (ss.graph.nbr l \ insert l (S.erase j)).card)))]
                  (catDraw (I.u ω) (((ss.graph.nbr j \ S).sort (· ≤ ·)).map fun l =>
                    (l, (1 : ℝ) / (ss.graph.nbr j \ S).card)) rj.2).2).2))
          fun rj => ?_).congr fun ω => ?_
      · rcases rj with ⟨_ | j, i1⟩
        · exact DMeas.const (S, (none : Option (Finset (Fin p))), i1)
        · by_cases hg : ss.graph.nbr j \ S = ∅
          · refine (DMeas.const ((S, none, i1) : Finset (Fin p) × Option (Finset (Fin p)) × ℕ)).congr
              fun ω => ?_
            simp only [if_pos hg] <;> rfl
          · have hrl := dmeas_catDraw_map I.u I.hu ((ss.graph.nbr j \ S).sort (· ≤ ·)) (fun l => l)
              (fun _ _ => (1 : ℝ) / (ss.graph.nbr j \ S).card) (fun _ => measurable_const) i1
            refine (hrl.bind (fun rl ω => match rl.1 with
                | none => (S, (none : Option (Finset (Fin p))), rl.2)
                | some l =>
                  (if (catDraw (I.u ω) [(true, min 1 (gammaPhi (I.D ω) ss (φ ω) (insert l (S.erase j)) /
                      gammaPhi (I.D ω) ss (φ ω) S * (((ss.graph.nbr j \ S).card : ℝ) /
                      (ss.graph.nbr l \ insert l (S.erase j)).card))), (false, 1 - min 1
                      (gammaPhi (I.D ω) ss (φ ω) (insert l (S.erase j)) / gammaPhi (I.D ω) ss (φ ω) S *
                      (((ss.graph.nbr j \ S).card : ℝ) / (ss.graph.nbr l \ insert l (S.erase j)).card)))]
                      rl.2).1 = some true then insert l (S.erase j) else S, (none : Option (Finset (Fin p))),
                    (catDraw (I.u ω) [(true, min 1 (gammaPhi (I.D ω) ss (φ ω) (insert l (S.erase j)) /
                      gammaPhi (I.D ω) ss (φ ω) S * (((ss.graph.nbr j \ S).card : ℝ) /
                      (ss.graph.nbr l \ insert l (S.erase j)).card))), (false, 1 - min 1
                      (gammaPhi (I.D ω) ss (φ ω) (insert l (S.erase j)) / gammaPhi (I.D ω) ss (φ ω) S *
                      (((ss.graph.nbr j \ S).card : ℝ) / (ss.graph.nbr l \ insert l (S.erase j)).card)))]
                      rl.2).2)) fun rl => ?_).congr fun ω => ?_
            · rcases rl with ⟨_ | l, i2⟩
              · exact DMeas.const (S, (none : Option (Finset (Fin p))), i2)
              · exact (dmeas_catDraw_two I.u I.hu true false _
                  (measurable_const.min (((hγ _).div (hγ S)).mul measurable_const)) i2).comp
                  fun ra => (if ra.1 = some true then insert l (S.erase j) else S,
                    (none : Option (Finset (Fin p))), ra.2)
            · simp only [if_neg hg] <;> rfl
      · simp only [drawStep, if_neg hc] <;> rfl
  | indep =>
    exact (dmeas_drawBackward I ss idx).bind
      (fun rb ω => (if (catDraw (I.u ω) [(true, min 1 (Real.exp (φ ω * (dFunc (I.D ω) ss rb.1 -
          dFunc (I.D ω) ss S)))), (false, 1 - min 1 (Real.exp (φ ω * (dFunc (I.D ω) ss rb.1 -
          dFunc (I.D ω) ss S))))] rb.2).1 = some true then rb.1 else S, some rb.1,
        (catDraw (I.u ω) [(true, min 1 (Real.exp (φ ω * (dFunc (I.D ω) ss rb.1 -
          dFunc (I.D ω) ss S)))), (false, 1 - min 1 (Real.exp (φ ω * (dFunc (I.D ω) ss rb.1 -
          dFunc (I.D ω) ss S))))] rb.2).2))
      fun rb => (dmeas_catDraw_two I.u I.hu true false _ (measurable_const.min
        (hφ.mul (((measurable_dFunc ss rb.1).comp I.hD).sub ((measurable_dFunc ss S).comp I.hD))).exp)
        rb.2).comp fun ra => (if ra.1 = some true then rb.1 else S, some rb.1, ra.2)

theorem dmeas_drawOrder {Ω : Type*} [MeasurableSpace Ω] (u : Ω → ℕ → ℝ) (hu : Measurable u) {m : ℕ}
    (dflt : Fin m) : ∀ (f : ℕ) (rem : List (Fin m)) (idx : ℕ), DMeas fun ω => drawOrder (u ω) dflt rem f idx
  | 0, _, idx => DMeas.const (([] : List (Fin m)), idx)
  | f + 1, rem, idx => by
    have hr := dmeas_catDraw_map u hu (List.range rem.length) (fun y => y)
      (fun _ _ => (1 : ℝ) / rem.length) (fun _ => measurable_const) idx
    exact hr.bind (fun r ω => (rem.getD (r.1.getD 0) dflt ::
        (drawOrder (u ω) dflt (rem.eraseIdx (r.1.getD 0)) f r.2).1,
        (drawOrder (u ω) dflt (rem.eraseIdx (r.1.getD 0)) f r.2).2))
      fun r => (dmeas_drawOrder u hu dflt f _ _).comp
        fun rest => (rem.getD (r.1.getD 0) dflt :: rest.1, rest.2)

theorem dmeas_runSteps {Ω : Type*} [MeasurableSpace Ω] (I : RunIn n p Ω) (ss : SamplerSettings p)
    (φ : Ω → ℝ) (hφ : Measurable φ) :
    ∀ (ls : List (Fin (mStar p ss.B))) (S : Finset (Fin p)) (idx : ℕ),
      DMeas fun ω => runSteps (I.D ω) ss (I.u ω) (φ ω) ls S idx
  | [], _, idx => DMeas.const (([] : List (Finset (Fin p))), (none : Option (Finset (Fin p))), idx)
  | ℓ :: ls, S, idx =>
    (dmeas_drawStep I ss φ hφ (labelOf ℓ) S idx).bind
      (fun r ω => (r.1 :: (runSteps (I.D ω) ss (I.u ω) (φ ω) ls r.1 r.2.2).1,
        r.2.1.or (runSteps (I.D ω) ss (I.u ω) (φ ω) ls r.1 r.2.2).2.1,
        (runSteps (I.D ω) ss (I.u ω) (φ ω) ls r.1 r.2.2).2.2))
      fun r => (dmeas_runSteps I ss φ hφ ls r.1 r.2.2).comp
        fun rest => (r.1 :: rest.1, r.2.1.or rest.2.1, rest.2.2)

/-- One round (S3) at a measurable temperature from a fixed state and cursor. -/
theorem dmeas_drawRound {Ω : Type*} [MeasurableSpace Ω] (I : RunIn n p Ω) (ss : SamplerSettings p)
    (φ : Ω → ℝ) (hφ : Measurable φ) (x : Finset (Fin p)) (idx : ℕ) :
    DMeas fun ω => drawRound (I.D ω) ss (I.u ω) (φ ω) x idx :=
  (dmeas_drawOrder I.u I.hu (dfltLabel p ss.B) (mStar p ss.B) (List.finRange (mStar p ss.B)) idx).bind
    (fun ro ω => (((fun k : Fin (mStar p ss.B) => ro.1.getD k.1 (dfltLabel p ss.B)),
        (fun k : Fin (mStar p ss.B + 1) => (x :: (runSteps (I.D ω) ss (I.u ω) (φ ω) ro.1 x ro.2).1).getD k.1 ∅),
        (runSteps (I.D ω) ss (I.u ω) (φ ω) ro.1 x ro.2).2.1.getD ∅),
      (runSteps (I.D ω) ss (I.u ω) (φ ω) ro.1 x ro.2).2.2))
    fun ro => (dmeas_runSteps I ss φ hφ ro.1 x ro.2).comp fun rs =>
      (((fun k : Fin (mStar p ss.B) => ro.1.getD k.1 (dfltLabel p ss.B)),
        (fun k : Fin (mStar p ss.B + 1) => (x :: rs.1).getD k.1 ∅), rs.2.1.getD ∅), rs.2.2)

/-! ## 2. Stages, terminal rounds, the island -/

/-- The discrete part of an island state (everything but the evidence product). -/
abbrev DState (p m : ℕ) : Type :=
  List (Finset (Fin p)) × List (RoundRecord p m) × List (Finset (Fin p)) × ℕ

def dpart {p m : ℕ} (st : IslandState p m) : DState p m := (st.pop, st.recs, st.props, st.idx)

def ofDpart {p m : ℕ} (d : DState p m) : IslandState p m :=
  { pop := d.1, prodF := 0, recs := d.2.1, props := d.2.2.1, idx := d.2.2.2 }

/-- The potential `G_{t+1}(S) = exp((ξ_{t+1} - ξ_t) d(S))` of stage `t + 1`. -/
def stageW (D : Data n p) (ss : SamplerSettings p) {T : ℕ} (ξ : GridSpace T) (t : ℕ) (S : Finset (Fin p)) :
    ℝ :=
  Real.exp ((gridAt ξ (t + 1) - gridAt ξ t) * dFunc D ss S)

theorem measurable_stageW (ss : SamplerSettings p) (T t : ℕ) (S : Finset (Fin p)) :
    Measurable fun x : Data n p × GridSpace T => stageW x.1 ss x.2 t S := by
  unfold stageW
  exact ((((measurable_gridAt T (t + 1)).comp measurable_snd).sub ((measurable_gridAt T t).comp
    measurable_snd)).mul ((measurable_dFunc ss S).comp measurable_fst)).exp

theorem dpart_stageStep (D : Data n p) (ss : SamplerSettings p) (u : ℕ → ℝ) (c : Calib)
    (st : IslandState p (mStar p ss.B)) (t : ℕ) :
    dpart (stageStep D ss u c st t) = dpart (stageStep D ss u c (ofDpart (dpart st)) t) := rfl

theorem prodF_stageStep (D : Data n p) (ss : SamplerSettings p) (u : ℕ → ℝ) (c : Calib)
    (st : IslandState p (mStar p ss.B)) (t : ℕ) :
    (stageStep D ss u c st t).prodF =
      st.prodF * ((st.pop.map (stageW D ss (glGrid c.1) t)).sum / calN c) := rfl

/-- One stage (S1, S2) on a piece, from a fixed state: resampling draws with measurable weights, then a round
from each ancestor at the measurable temperature `ξ_{t+1}`. -/
theorem dmeas_stageStep {Ω : Type*} [MeasurableSpace Ω] (I : RunIn n p Ω) (ss : SamplerSettings p) {T : ℕ}
    (ξ : Ω → GridSpace T) (hξ : Measurable ξ) (L N : ℕ) (hN : 1 ≤ N) (st : IslandState p (mStar p ss.B))
    (t : ℕ) : DMeas fun ω => dpart (stageStep (I.D ω) ss (I.u ω) (mkCal (ξ ω) L N hN) st t) := by
  have hG : ∀ S, Measurable fun ω => stageW (I.D ω) ss (ξ ω) t S := fun S =>
    (measurable_stageW ss T t S).comp (I.hD.prodMk hξ)
  have htot : Measurable fun ω => (st.pop.map (stageW (I.D ω) ss (ξ ω) t)).sum :=
    measurable_list_sum_map st.pop (fun S ω => stageW (I.D ω) ss (ξ ω) t S) hG
  have hra := dmeas_seqMap (fun ω (_ : ℕ) idx => catDraw (I.u ω) ((List.range N).map fun k =>
      (k, stageW (I.D ω) ss (ξ ω) t (st.pop.getD k ∅) / (st.pop.map (stageW (I.D ω) ss (ξ ω) t)).sum)) idx)
    (fun _ i => dmeas_catDraw_map I.u I.hu (List.range N) (fun k => k)
      (fun k ω => stageW (I.D ω) ss (ξ ω) t (st.pop.getD k ∅) / (st.pop.map (stageW (I.D ω) ss (ξ ω) t)).sum)
      (fun k => (hG _).div htot) i) (List.range N) (fun _ => st.idx) (DMeas.const _)
  have hφ : Measurable fun ω => gridAt (ξ ω) (t + 1) := (measurable_gridAt T (t + 1)).comp hξ
  exact hra.bind (fun ra ω =>
      ((seqMap (fun a idx => drawRound (I.D ω) ss (I.u ω) (gridAt (ξ ω) (t + 1)) (st.pop.getD a ∅) idx)
          (ra.1.map fun a => a.getD 0) ra.2).1.map endState,
        (seqMap (fun a idx => drawRound (I.D ω) ss (I.u ω) (gridAt (ξ ω) (t + 1)) (st.pop.getD a ∅) idx)
          (ra.1.map fun a => a.getD 0) ra.2).1,
        st.props ++ (seqMap (fun a idx => drawRound (I.D ω) ss (I.u ω) (gridAt (ξ ω) (t + 1))
          (st.pop.getD a ∅) idx) (ra.1.map fun a => a.getD 0) ra.2).1.map fun ρ => ρ.2.2,
        (seqMap (fun a idx => drawRound (I.D ω) ss (I.u ω) (gridAt (ξ ω) (t + 1)) (st.pop.getD a ∅) idx)
          (ra.1.map fun a => a.getD 0) ra.2).2))
    fun ra => (dmeas_seqMap (fun ω a idx => drawRound (I.D ω) ss (I.u ω) (gridAt (ξ ω) (t + 1))
        (st.pop.getD a ∅) idx) (fun a i => dmeas_drawRound I ss _ hφ _ i) _ (fun _ => ra.2)
        (DMeas.const _)).comp
      fun rr => (rr.1.map endState, rr.1, st.props ++ rr.1.map fun ρ => ρ.2.2, rr.2)

/-- The `T` stages on a piece: the discrete part of the state is `DMeas` and the evidence product measurable. -/
theorem piece_stageFold {Ω : Type*} [MeasurableSpace Ω] (I : RunIn n p Ω) (ss : SamplerSettings p) {T : ℕ}
    (ξ : Ω → GridSpace T) (hξ : Measurable ξ) (L N : ℕ) (hN : 1 ≤ N) :
    ∀ (ts : List ℕ) (st : Ω → IslandState p (mStar p ss.B)), DMeas (fun ω => dpart (st ω)) →
      Measurable (fun ω => (st ω).prodF) →
      (DMeas fun ω => dpart (ts.foldl (stageStep (I.D ω) ss (I.u ω) (mkCal (ξ ω) L N hN)) (st ω))) ∧
        Measurable fun ω => (ts.foldl (stageStep (I.D ω) ss (I.u ω) (mkCal (ξ ω) L N hN)) (st ω)).prodF
  | [], _, h1, h2 => ⟨h1, h2⟩
  | t :: ts, st, h1, h2 => by
    refine piece_stageFold I ss ξ hξ L N hN ts
      (fun ω => stageStep (I.D ω) ss (I.u ω) (mkCal (ξ ω) L N hN) (st ω) t) ?_ ?_
    · refine (h1.bind (fun d ω => dpart (stageStep (I.D ω) ss (I.u ω) (mkCal (ξ ω) L N hN) (ofDpart d) t))
        fun d => dmeas_stageStep I ss ξ hξ L N hN (ofDpart d) t).congr fun ω => ?_
      exact (dpart_stageStep _ _ _ _ _ _).symm
    · have hG : ∀ S, Measurable fun ω => stageW (I.D ω) ss (ξ ω) t S := fun S =>
        (measurable_stageW ss T t S).comp (I.hD.prodMk hξ)
      have hm := h1.measurable_bind (fun d ω => (d.1.map (stageW (I.D ω) ss (ξ ω) t)).sum / (N : ℝ))
        fun d => (measurable_list_sum_map d.1 (fun S ω => stageW (I.D ω) ss (ξ ω) t S) hG).div_const _
      exact h2.mul hm

/-- The island state after the `T` tempering stages (the `stT` of `islandRun`). -/
def stTOf (D : Data n p) (ss : SamplerSettings p) (c : Calib) (u : ℕ → ℝ) : IslandState p (mStar p ss.B) :=
  let r0 := seqMap (fun _ idx => drawBackward D ss u idx) (List.range (calN c)) 0
  let st0 : IslandState p (mStar p ss.B) := { pop := r0.1, prodF := 1, recs := [], props := r0.1, idx := r0.2 }
  (List.range (calT c)).foldl (stageStep D ss u c) st0

/-- **The terminal records of the run**: the local `terms` of `islandRun` (same `let` chain, verbatim). -/
def termsOf (D : Data n p) (ss : SamplerSettings p) (c : Calib) (u : ℕ → ℝ) :
    List (TerminalRecord p (mStar p ss.B) (calL c)) :=
  let r0 := seqMap (fun _ idx => drawBackward D ss u idx) (List.range (calN c)) 0
  let st0 : IslandState p (mStar p ss.B) := { pop := r0.1, prodF := 1, recs := [], props := r0.1, idx := r0.2 }
  let stT := (List.range (calT c)).foldl (stageStep D ss u c) st0
  let tr := (List.range (calL c + 4)).foldl (termStep D ss u) (stT.recs.map fun ρ => [ρ], stT.idx)
  tr.1.map fun recs => fun s => recs.getD s.1 (dfltRec p ss.B)

/-- The list of the rounds of one particle as a terminal record. -/
def toTerm {p B : ℕ} (L : ℕ) (recs : List (RoundRecord p (mStar p B))) : TerminalRecord p (mStar p B) L :=
  fun s => recs.getD s.1 (dfltRec p B)

/-- The terminal rounds and the record list, as a function of the discrete part of `stT`. -/
def termsFinish (D : Data n p) (ss : SamplerSettings p) (L : ℕ) (u : ℕ → ℝ) (d : DState p (mStar p ss.B)) :
    List (TerminalRecord p (mStar p ss.B) L) :=
  ((List.range (L + 4)).foldl (termStep D ss u) (d.2.1.map fun ρ => [ρ], d.2.2.2)).1.map
    fun recs => fun s => recs.getD s.1 (dfltRec p ss.B)

theorem termsOf_eq_finish (D : Data n p) (ss : SamplerSettings p) (c : Calib) (u : ℕ → ℝ) :
    termsOf D ss c u = termsFinish D ss (calL c) u (dpart (stTOf D ss c u)) := rfl

theorem islandRun_pipHat_eq_termsOf (D : Data n p) (ss : SamplerSettings p) (c : Calib) (u : ℕ → ℝ) (j : Fin p) :
    (islandRun D ss c u).pipHat j = ((termsOf D ss c u).map (hRec D ss (calL c) j)).sum / calN c := rfl

theorem islandRun_Zhat_eq (D : Data n p) (ss : SamplerSettings p) (c : Calib) (u : ℕ → ℝ) :
    (islandRun D ss c u).Zhat = mS D ∅ * Z0bar D ss * (stTOf D ss c u).prodF := rfl

theorem dmeas_termStep {Ω : Type*} [MeasurableSpace Ω] (I : RunIn n p Ω) (ss : SamplerSettings p)
    (st : List (List (RoundRecord p (mStar p ss.B))) × ℕ) (s : ℕ) :
    DMeas fun ω => termStep (I.D ω) ss (I.u ω) st s :=
  (dmeas_seqMap (fun ω recs idx => drawRound (I.D ω) ss (I.u ω) 1 (endState (recs.getLastD (dfltRec p ss.B))) idx)
    (fun _ i => dmeas_drawRound I ss (fun _ => 1) measurable_const _ i) st.1 (fun _ => st.2)
    (DMeas.const _)).comp
    fun r => (List.zipWith (fun recs ρ => recs ++ [ρ]) st.1 r.1, r.2)

/-- The state after the stages, on a piece. -/
theorem piece_stT {Ω : Type*} [MeasurableSpace Ω] (I : RunIn n p Ω) (ss : SamplerSettings p) {T : ℕ}
    (ξ : Ω → GridSpace T) (hξ : Measurable ξ) (L N : ℕ) (hN : 1 ≤ N) :
    (DMeas fun ω => dpart (stTOf (I.D ω) ss (mkCal (ξ ω) L N hN) (I.u ω))) ∧
      Measurable fun ω => (stTOf (I.D ω) ss (mkCal (ξ ω) L N hN) (I.u ω)).prodF := by
  have hr0 := dmeas_seqMap (fun ω (_ : ℕ) idx => drawBackward (I.D ω) ss (I.u ω) idx)
    (fun _ i => dmeas_drawBackward I ss i) (List.range N) (fun _ => 0) (DMeas.const _)
  exact piece_stageFold I ss ξ hξ L N hN (List.range T)
    (fun ω => IslandState.mk (seqMap (fun _ idx => drawBackward (I.D ω) ss (I.u ω) idx) (List.range N) 0).1
      1 [] (seqMap (fun _ idx => drawBackward (I.D ω) ss (I.u ω) idx) (List.range N) 0).1
      (seqMap (fun _ idx => drawBackward (I.D ω) ss (I.u ω) idx) (List.range N) 0).2)
    (hr0.comp fun r0 => ((r0.1, [], r0.1, r0.2) : DState p (mStar p ss.B))) measurable_const

/-- The terminal records on a piece are a `DMeas` function of `(data, grid, stream)`. -/
theorem piece_terms {Ω : Type*} [MeasurableSpace Ω] (I : RunIn n p Ω) (ss : SamplerSettings p) {T : ℕ}
    (ξ : Ω → GridSpace T) (hξ : Measurable ξ) (L N : ℕ) (hN : 1 ≤ N) :
    DMeas (α := List (TerminalRecord p (mStar p ss.B) L))
      fun ω => termsOf (I.D ω) ss (mkCal (ξ ω) L N hN) (I.u ω) :=
  (piece_stT I ss ξ hξ L N hN).1.bind (fun d ω => termsFinish (I.D ω) ss L (I.u ω) d)
    fun d => (dmeas_foldl (fun ω st s => termStep (I.D ω) ss (I.u ω) st s) (fun st s => dmeas_termStep I ss st s)
      (List.range (L + 4)) (fun _ => (d.2.1.map fun ρ => [ρ], d.2.2.2)) (DMeas.const _)).comp
      fun tr => tr.1.map (toTerm (B := ss.B) L)

/-! ## 3. Joint measurability on `Data n p × Calib × (ℕ → ℝ)` -/

/-- The inputs on the piece `Data × 𝖦_T × (ℕ → ℝ)`. -/
def pieceIn (n p T : ℕ) : RunIn n p (Data n p × GridSpace T × (ℕ → ℝ)) :=
  ⟨Prod.fst, fun q => q.2.2, measurable_fst, measurable_snd.snd⟩

/-- **Joint measurability of the run (A7, l.91–108).** Every functional `G` of the data, the calibration and the
list of terminal records which is measurable in `(D, c)` for each fixed record list is jointly measurable in
`(D, c, u)` when evaluated at the records of the run. -/
theorem measurable_termsFun (ss : SamplerSettings p) {γ : Type*} [MeasurableSpace γ]
    (G : (L : ℕ) → Data n p × Calib → List (TerminalRecord p (mStar p ss.B) L) → γ)
    (hG : ∀ L ts, Measurable fun x : Data n p × Calib => G L x ts) :
    Measurable fun q : Data n p × Calib × (ℕ → ℝ) =>
      G (calL q.2.1) (q.1, q.2.1) (termsOf q.1 ss q.2.1 q.2.2) := by
  refine measurable_of_pieces _ fun k L N => ?_
  have ht := piece_terms (pieceIn n p (k + 1)) ss (fun q => q.2.1) measurable_snd.fst L (N + 1)
    (Nat.le_add_left 1 N)
  exact ht.measurable_bind (fun ts q => G L (q.1, mkCal q.2.1 L (N + 1) (Nat.le_add_left 1 N)) ts)
    fun ts => (hG L ts).comp (measurable_fst.prodMk ((measurable_mkCal _ _ _ _).comp measurable_snd.fst))

/-- **Sums over the terminal records** (`ē_r`, `ν_r`, the summand of `U`, visit indicators, marks). -/
theorem measurable_terms_sum (ss : SamplerSettings p)
    (F : (L : ℕ) → Data n p × Calib → TerminalRecord p (mStar p ss.B) L → ℝ)
    (hF : ∀ L ρs, Measurable fun x : Data n p × Calib => F L x ρs) :
    Measurable fun q : Data n p × Calib × (ℕ → ℝ) =>
      ((termsOf q.1 ss q.2.1 q.2.2).map (F (calL q.2.1) (q.1, q.2.1))).sum :=
  measurable_termsFun ss (fun L x ts => (ts.map (F L x)).sum)
    fun L ts => measurable_list_sum_map ts (fun ρs x => F L x ρs) (hF L)

/-- `Ẑ_r` is jointly measurable in `(D, c, u)`. -/
theorem measurable_Zhat (ss : SamplerSettings p) :
    Measurable fun q : Data n p × Calib × (ℕ → ℝ) => (islandRun q.1 ss q.2.1 q.2.2).Zhat := by
  refine measurable_of_pieces _ fun k L N => ?_
  have h := (piece_stT (pieceIn n p (k + 1)) ss (fun q => q.2.1) measurable_snd.fst L (N + 1)
    (Nat.le_add_left 1 N)).2
  simp only [islandRun_Zhat_eq]
  exact (((measurable_mS ∅).comp measurable_fst).mul ((measurable_Z0bar ss).comp measurable_fst)).mul h

/-- `PIP̂_{r,j}` is jointly measurable in `(D, c, u)`. -/
theorem measurable_pipHat (ss : SamplerSettings p) (j : Fin p) :
    Measurable fun q : Data n p × Calib × (ℕ → ℝ) => (islandRun q.1 ss q.2.1 q.2.2).pipHat j := by
  simp only [islandRun_pipHat_eq_termsOf]
  exact (measurable_terms_sum ss (fun L x ρs => hRec x.1 ss L j ρs)
    fun L ρs => (measurable_hRec ss L j ρs).comp measurable_fst).div
    ((measurable_from_nat (f := fun k : ℕ => (k : ℝ))).comp (measurable_calN.comp measurable_snd.fst))

/-! ## 4. Random data, calibration and stream -/

theorem measurable_termsFun_comp (ss : SamplerSettings p) {Ω' γ : Type*} [MeasurableSpace Ω']
    [MeasurableSpace γ] (Dat : Ω' → Data n p) (Cal : Ω' → Calib) (V : Ω' → ℕ → ℝ) (hDat : Measurable Dat)
    (hCal : Measurable Cal) (hV : Measurable V)
    (G : (L : ℕ) → Data n p × Calib → List (TerminalRecord p (mStar p ss.B) L) → γ)
    (hG : ∀ L ts, Measurable fun x : Data n p × Calib => G L x ts) :
    Measurable fun ω => G (calL (Cal ω)) (Dat ω, Cal ω) (termsOf (Dat ω) ss (Cal ω) (V ω)) :=
  (measurable_termsFun ss G hG).comp (hDat.prodMk (hCal.prodMk hV))

theorem measurable_terms_sum_comp (ss : SamplerSettings p) {Ω' : Type*} [MeasurableSpace Ω']
    (Dat : Ω' → Data n p) (Cal : Ω' → Calib) (V : Ω' → ℕ → ℝ) (hDat : Measurable Dat)
    (hCal : Measurable Cal) (hV : Measurable V)
    (F : (L : ℕ) → Data n p × Calib → TerminalRecord p (mStar p ss.B) L → ℝ)
    (hF : ∀ L ρs, Measurable fun x : Data n p × Calib => F L x ρs) :
    Measurable fun ω => ((termsOf (Dat ω) ss (Cal ω) (V ω)).map (F (calL (Cal ω)) (Dat ω, Cal ω))).sum :=
  (measurable_terms_sum ss F hF).comp (hDat.prodMk (hCal.prodMk hV))

theorem measurable_Zhat_comp (ss : SamplerSettings p) {Ω' : Type*} [MeasurableSpace Ω']
    (Dat : Ω' → Data n p) (Cal : Ω' → Calib) (V : Ω' → ℕ → ℝ) (hDat : Measurable Dat)
    (hCal : Measurable Cal) (hV : Measurable V) :
    Measurable fun ω => (islandRun (Dat ω) ss (Cal ω) (V ω)).Zhat := by
  simpa only [Function.comp_def] using (measurable_Zhat (n := n) ss).comp (hDat.prodMk (hCal.prodMk hV))

theorem measurable_pipHat_comp (ss : SamplerSettings p) (j : Fin p) {Ω' : Type*} [MeasurableSpace Ω']
    (Dat : Ω' → Data n p) (Cal : Ω' → Calib) (V : Ω' → ℕ → ℝ) (hDat : Measurable Dat)
    (hCal : Measurable Cal) (hV : Measurable V) :
    Measurable fun ω => (islandRun (Dat ω) ss (Cal ω) (V ω)).pipHat j := by
  simpa only [Function.comp_def] using (measurable_pipHat (n := n) ss j).comp (hDat.prodMk (hCal.prodMk hV))

/-! ## 5. The same for `islandTerms` (`Thm5/Statement.lean`), and the Statement-level quantities

Consumers should use these: they never mention `termsOf`. -/

theorem islandTerms_eq_termsOf (D : Data n p) (ss : SamplerSettings p) (c : Calib) (u : ℕ → ℝ) :
    islandTerms D ss c u = termsOf D ss c u := rfl

/-- **Joint measurability of the run** (A7 l.91–108), for the terminal records `islandTerms`. -/
theorem measurable_islandTermsFun (ss : SamplerSettings p) {γ : Type*} [MeasurableSpace γ]
    (G : (L : ℕ) → Data n p × Calib → List (TerminalRecord p (mStar p ss.B) L) → γ)
    (hG : ∀ L ts, Measurable fun x : Data n p × Calib => G L x ts) :
    Measurable fun q : Data n p × Calib × (ℕ → ℝ) =>
      G (calL q.2.1) (q.1, q.2.1) (islandTerms q.1 ss q.2.1 q.2.2) := by
  simp only [islandTerms_eq_termsOf]
  exact measurable_termsFun ss G hG

/-- Sums over the terminal records `islandTerms`. -/
theorem measurable_islandTerms_sum (ss : SamplerSettings p)
    (F : (L : ℕ) → Data n p × Calib → TerminalRecord p (mStar p ss.B) L → ℝ)
    (hF : ∀ L ρs, Measurable fun x : Data n p × Calib => F L x ρs) :
    Measurable fun q : Data n p × Calib × (ℕ → ℝ) =>
      ((islandTerms q.1 ss q.2.1 q.2.2).map (F (calL q.2.1) (q.1, q.2.1))).sum := by
  simp only [islandTerms_eq_termsOf]
  exact measurable_terms_sum ss F hF

theorem measurable_islandTermsFun_comp (ss : SamplerSettings p) {Ω' γ : Type*} [MeasurableSpace Ω']
    [MeasurableSpace γ] (Dat : Ω' → Data n p) (Cal : Ω' → Calib) (V : Ω' → ℕ → ℝ) (hDat : Measurable Dat)
    (hCal : Measurable Cal) (hV : Measurable V)
    (G : (L : ℕ) → Data n p × Calib → List (TerminalRecord p (mStar p ss.B) L) → γ)
    (hG : ∀ L ts, Measurable fun x : Data n p × Calib => G L x ts) :
    Measurable fun ω => G (calL (Cal ω)) (Dat ω, Cal ω) (islandTerms (Dat ω) ss (Cal ω) (V ω)) := by
  simp only [islandTerms_eq_termsOf]
  exact measurable_termsFun_comp ss Dat Cal V hDat hCal hV G hG

theorem measurable_islandTerms_sum_comp (ss : SamplerSettings p) {Ω' : Type*} [MeasurableSpace Ω']
    (Dat : Ω' → Data n p) (Cal : Ω' → Calib) (V : Ω' → ℕ → ℝ) (hDat : Measurable Dat)
    (hCal : Measurable Cal) (hV : Measurable V)
    (F : (L : ℕ) → Data n p × Calib → TerminalRecord p (mStar p ss.B) L → ℝ)
    (hF : ∀ L ρs, Measurable fun x : Data n p × Calib => F L x ρs) :
    Measurable fun ω => ((islandTerms (Dat ω) ss (Cal ω) (V ω)).map (F (calL (Cal ω)) (Dat ω, Cal ω))).sum := by
  simp only [islandTerms_eq_termsOf]
  exact measurable_terms_sum_comp ss Dat Cal V hDat hCal hV F hF

/-- Composition of a map on `Data n p × Calib × (ℕ → ℝ)` with measurable `(Dat, Cal, V)`. -/
theorem measurable_comp_run {Ω' γ : Type*} [MeasurableSpace Ω'] [MeasurableSpace γ]
    {Φ : Data n p × Calib × (ℕ → ℝ) → γ} (hΦ : Measurable Φ) (Dat : Ω' → Data n p) (Cal : Ω' → Calib)
    (V : Ω' → ℕ → ℝ) (hDat : Measurable Dat) (hCal : Measurable Cal) (hV : Measurable V) :
    Measurable fun ω => Φ (Dat ω, Cal ω, V ω) :=
  hΦ.comp (hDat.prodMk (hCal.prodMk hV))

private theorem meas_abs {α : Type*} [MeasurableSpace α] {f : α → ℝ} (hf : Measurable f) :
    Measurable fun a => |f a| :=
  continuous_abs.measurable.comp hf

theorem measurable_indZ_comp {α : Type*} [MeasurableSpace α] {zf : α → Finset (Fin p)} (hz : Measurable zf)
    (j : Fin p) : Measurable fun a => indZ (zf a) j := by
  unfold indZ
  exact Measurable.ite (measurableSet_setOfPred.2 ((measurable_finset_mem j).comp hz)) measurable_const
    measurable_const

/-- The mark `m` of a fixed round record is measurable in the data. -/
theorem measurable_markRound (ss : SamplerSettings p) (z : Finset (Fin p)) (ρ : RoundRecord p (mStar p ss.B)) :
    Measurable fun D : Data n p => markRound D ss z ρ := by
  unfold markRound
  exact Measurable.iSup fun j =>
    meas_abs ((measurable_oProb_comp ss j _ measurable_id measurable_const).sub measurable_const)

/-- `e` of a fixed terminal record is measurable in the data. -/
theorem measurable_eRec (ss : SamplerSettings p) (L : ℕ) (z : Finset (Fin p))
    (ρs : TerminalRecord p (mStar p ss.B) L) : Measurable fun D : Data n p => eRec D ss L z ρs := by
  unfold eRec
  exact (Finset.measurable_sum _ fun v _ => measurable_markRound ss z _).const_mul _

private theorem meas_calN_cast : Measurable fun q : Data n p × Calib × (ℕ → ℝ) => ((calN q.2.1 : ℕ) : ℝ) :=
  (measurable_from_nat (f := fun k : ℕ => (k : ℝ))).comp (measurable_calN.comp measurable_snd.fst)

/-- `ē_r` at a measurable target `z = zOf(D, c)`. -/
theorem measurable_eBar (ss : SamplerSettings p) {zOf : Data n p → Calib → Finset (Fin p)}
    (hz : TargetMeasurable zOf) :
    Measurable fun q : Data n p × Calib × (ℕ → ℝ) => eBar q.1 ss q.2.1 (zOf q.1 q.2.1) q.2.2 := by
  have hz' : DMeas fun x : Data n p × Calib => zOf x.1 x.2 := DMeas.of_measurable hz
  have h := measurable_islandTerms_sum ss (fun L x ρs => eRec x.1 ss L (zOf x.1 x.2) ρs)
    fun L ρs => hz'.measurable_bind (fun z x => eRec x.1 ss L z ρs)
      fun z => (measurable_eRec ss L z ρs).comp measurable_fst
  unfold eBar
  exact h.div meas_calN_cast

open Classical in
/-- `ν_r` at a measurable target. -/
theorem measurable_nuIsland (ss : SamplerSettings p) {zOf : Data n p → Calib → Finset (Fin p)}
    (hz : TargetMeasurable zOf) :
    Measurable fun q : Data n p × Calib × (ℕ → ℝ) => nuIsland q.1 ss q.2.1 (zOf q.1 q.2.1) q.2.2 := by
  have hz' : DMeas fun x : Data n p × Calib => zOf x.1 x.2 := DMeas.of_measurable hz
  have h := measurable_islandTerms_sum ss
    (fun L x ρs => if visitRec (zOf x.1 x.2) ρs then (0 : ℝ) else 1)
    fun L ρs => hz'.measurable_bind (fun z _ => if visitRec z ρs then (0 : ℝ) else 1)
      fun z => measurable_const
  unfold nuIsland
  exact h.div meas_calN_cast

open Classical in
/-- The island summand of `U` (`Uvis`) at a measurable target. -/
theorem measurable_UvisSummand (ss : SamplerSettings p) {zOf : Data n p → Calib → Finset (Fin p)}
    (hz : TargetMeasurable zOf) :
    Measurable fun q : Data n p × Calib × (ℕ → ℝ) =>
      ((islandTerms q.1 ss q.2.1 q.2.2).map fun ρs =>
        if visitRec (zOf q.1 q.2.1) ρs then eRec q.1 ss (calL q.2.1) (zOf q.1 q.2.1) ρs else 0).sum := by
  have hz' : DMeas fun x : Data n p × Calib => zOf x.1 x.2 := DMeas.of_measurable hz
  exact measurable_islandTerms_sum ss
    (fun L x ρs => if visitRec (zOf x.1 x.2) ρs then eRec x.1 ss L (zOf x.1 x.2) ρs else 0)
    fun L ρs => hz'.measurable_bind (fun z x => if visitRec z ρs then eRec x.1 ss L z ρs else 0)
      fun z => Measurable.ite (MeasurableSet.const _) ((measurable_eRec ss L z ρs).comp measurable_fst)
        measurable_const

/-- `Ẑ_r / Z` (the ingredient of `W_r`). -/
theorem measurable_Zhat_div_Zev (ss : SamplerSettings p) :
    Measurable fun q : Data n p × Calib × (ℕ → ℝ) => (islandRun q.1 ss q.2.1 q.2.2).Zhat / Zev q.1 :=
  (measurable_Zhat ss).div (measurable_Zev.comp measurable_fst)

/-- `D_r = max_j |PIP̂_{r,j} − 1{j ∈ z}|` at a measurable target. -/
theorem measurable_errIsland1 (ss : SamplerSettings p) {zOf : Data n p → Calib → Finset (Fin p)}
    (hz : TargetMeasurable zOf) :
    Measurable fun q : Data n p × Calib × (ℕ → ℝ) =>
      ⨆ j : Fin p, |(islandRun q.1 ss q.2.1 q.2.2).pipHat j - indZ (zOf q.1 q.2.1) j| := by
  have hz2 : Measurable fun q : Data n p × Calib × (ℕ → ℝ) => zOf q.1 q.2.1 :=
    (hz : Measurable fun x : Data n p × Calib => zOf x.1 x.2).comp (measurable_fst.prodMk measurable_snd.fst)
  exact Measurable.iSup fun j => meas_abs ((measurable_pipHat ss j).sub (measurable_indZ_comp hz2 j))

end T5
end SmcBvs
