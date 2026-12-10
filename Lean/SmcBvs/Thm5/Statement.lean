import SmcBvs.Thm4.Statement
import SmcBvs.ThmS.Statement

/-!
# Theorem 5 (`thm:bridge`), Corollary 4 (`cor:visit`), Remark `rem:search`: definitions and structures (CP1)

Manuscript statement: `Manuscript/jrssb_draft/sections/04_main_results.tex` (`\label{sec:res-t5}` l.547–608,
`\label{thm:bridge}` l.610–744, `\label{cor:visit}` l.765–781, `\label{rem:search}` l.790–819); conditions
`sections/03_assumptions.tex` (Table `tab:smc-rows`, §`sec:asm-bridge`, Table `tab:bridge-rows`, l.292–433); proof
`appendix/A7_thm5.tex` (label prefix `A7:`).

This file contains ONLY sorry-free definitions, structures and three short lemmas (`islandRun_pipHat_eq`, `ScoredSpec.isBestScored`,
`Ccert_eq`); the main statements live in
`Lean/SmcBvs/Thm5/Proof.lean`. Clause-by-clause fidelity map and deviations `D-T5-*`: `Lean/CP1_thm5.md`.

## Conventions
* Everything at fixed data reuses Theorem 4 (`Thm4/Statement.lean`): the run `islandRun`, its terminal records, the
  recording `hRec`, `W_r = Wr`, `PIP̂ = pipHatPool`, `MPM̂ = mpmHat`, the exact posterior `piPost`, `pipPost`, `mpmPost`,
  `hpmPost`, the order `modelGt`, `ValidData` (so `p` is the number of retained predictors, D-T4-1 / D-T5-1).
* A terminal record `ρs : TerminalRecord p m L` has rounds `0, …, L + 4`: round `0` is the last bridge round, rounds
  `1, …, L` are burn-in, rounds `L + 1, …, L + 4` are measured (as in `hRec`).
* The joint experiment of §`A7:s-conv` (readings (R-B), (R-C)) is a `RunSetup` with law `Ps` (`RunLaw`). Outputs of
  the implementation that are not functions of the primary run (scored set, best scored model, store, candidate list,
  search endpoints, guarded outputs) are arbitrary functions of the outcome constrained by named conditions of the
  paper on the launch event (`RunOutSpec` = S5, `StoreSpec` = P1, `BlocksScored` = P2, `OccupiedScored` = P3,
  `NoImprovementAt` = P5, `AMSpec` = AM, `RunGuardedSpec` = S6). Events involving them are measured by the outer
  measure (as D-T4-6).
* Every probability of an event that involves an output of the run is `Ps {ω | ω ∈ E.launch ∧ …}` (the launch event
  `𝓛_n` of l.570–577).
* No `variable` blocks, no hidden hypotheses: every mathematical assumption is an explicit argument of each main.
-/

noncomputable section
open scoped BigOperators ENNReal Topology
open MeasureTheory ProbabilityTheory Finset Filter

namespace SmcBvs

/-! ## 1. Posterior quantities of a model (Notation, `04` l.581–585) -/

/-- `γ(S) = ϖ(S) m(S)`, so that `π = γ / Z` on `Ω` (`A7` l.30). -/
def gammaPost {n p : ℕ} (D : Data n p) (S : Finset (Fin p)) : ℝ := modelPrior D S * mS D S

/-- `δ_z = 1 - π(z)`, the posterior mass outside `z`. -/
def deltaZ {n p : ℕ} (D : Data n p) (z : Finset (Fin p)) : ℝ := 1 - piPost D z

/-- `ρ_z = δ_z / π(z)`, the posterior odds against `z` (real division: `0` when `π(z) = 0`, see D-T5-5). -/
def rhoZ {n p : ℕ} (D : Data n p) (z : Finset (Fin p)) : ℝ := deltaZ D z / piPost D z

/-- `o₀(z) = (1 - π₀(z)) / π₀(z)`, the odds against `z` under the start law (`0` when `π₀(z) = 0`, D-T5-5). -/
def o0Z {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (z : Finset (Fin p)) : ℝ :=
  (1 - pi0 D ss z) / pi0 D ss z

/-- The indicator `1{j ∈ z}`. -/
def indZ {p : ℕ} (z : Finset (Fin p)) (j : Fin p) : ℝ := if j ∈ z then 1 else 0

/-! ## 2. Marks, visits and the errors of part T at fixed data (Notation `04` l.586–604, `A7` l.267–297) -/

/-- The `N` terminal records `X_T^1, …, X_T^N` of one island: literally the list `terms` of `islandRun` (same `let`
chain). -/
def islandTerms {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) (u : ℕ → ℝ) :
    List (TerminalRecord p (mStar p ss.B) (calL c)) :=
  let r0 := seqMap (fun _ idx => drawBackward D ss u idx) (List.range (calN c)) 0
  let st0 : IslandState p (mStar p ss.B) := { pop := r0.1, prodF := 1, recs := [], props := r0.1, idx := r0.2 }
  let stT := (List.range (calT c)).foldl (stageStep D ss u c) st0
  let tr := (List.range (calL c + 4)).foldl (termStep D ss u) (stT.recs.map fun ρ => [ρ], stT.idx)
  tr.1.map fun recs => fun s => recs.getD s.1 (dfltRec p ss.B)

/-- The primary inclusion estimate of an island is the mean over `islandTerms` of the recordings `hRec` (link lemma;
definitional). -/
lemma islandRun_pipHat_eq {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) (u : ℕ → ℝ) (j : Fin p) :
    (islandRun D ss c u).pipHat j = ((islandTerms D ss c u).map (hRec D ss (calL c) j)).sum / calN c := rfl

/-- The mark `m = max_j |o_j(y_j, 1) - 1{j ∈ z}|` of one round, `y_j` the state entering Gibbs `j` (Lemma `A7:round`). -/
def markRound {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (z : Finset (Fin p))
    (ρ : RoundRecord p (mStar p ss.B)) : ℝ :=
  ⨆ j : Fin p, |oProb D ss 1 j (enterState ρ (gibbsPos j)) - indZ z j|

/-- `e = (1/4) ∑_{u=1}^{4} m_u` on a terminal record (`m_u` the mark of measured round `u`, index `L + u` as in `hRec`). -/
def eRec {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (L : ℕ) (z : Finset (Fin p))
    (ρs : TerminalRecord p (mStar p ss.B) L) : ℝ :=
  (1 / 4 : ℝ) * ∑ v : Fin 4, markRound D ss z (ρs ⟨L + 1 + v.1, by have := v.isLt; omega⟩)

/-- `ē_r = N⁻¹ ∑_i e_i` for the island read on the stream `u`. -/
def eBar {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) (z : Finset (Fin p)) (u : ℕ → ℝ) : ℝ :=
  ((islandTerms D ss c u).map (eRec D ss (calL c) z)).sum / calN c

/-- `D_r = max_j |PIP̂_{r,j} - 1{j ∈ z}|`. -/
def errIsland {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) (z : Finset (Fin p)) {R : ℕ}
    (u : Fin R → ℕ → ℝ) (r : Fin R) : ℝ :=
  ⨆ j : Fin p, |pipHatR D ss c u r j - indZ z j|

/-- `D = max_j |PIP̂_j - 1{j ∈ z}|`. -/
def errPool {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) (z : Finset (Fin p)) {R : ℕ}
    (u : Fin R → ℕ → ℝ) : ℝ :=
  ⨆ j : Fin p, |pipHatPool D ss c u j - indZ z j|

/-- **Visit** `V = 1`: the record occupies `z` at some elementary time of the window `{0, 1, …, L m_*}`, time `0` being
the entry state (end state of round `0`, the last bridge round), times of burn-in rounds `1, …, L` after every
elementary step (`A7` l.267–269). -/
def visitRec {p m L : ℕ} (z : Finset (Fin p)) (ρs : TerminalRecord p m L) : Prop :=
  endState (ρs ⟨0, by omega⟩) = z ∨ ∃ s : Fin (L + 5), 1 ≤ s.1 ∧ s.1 ≤ L ∧ ∃ k : Fin m, (ρs s).2.1 k.succ = z

open Classical in
/-- The non-visit share `ν_r = N⁻¹ ∑_i (1 - V_i)` of the island read on the stream `u`. -/
def nuIsland {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) (z : Finset (Fin p)) (u : ℕ → ℝ) : ℝ :=
  ((islandTerms D ss c u).map fun ρs => if visitRec z ρs then (0 : ℝ) else 1).sum / calN c

/-- `ν = R⁻¹ ∑_r ν_r`. -/
def nuPool {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) (z : Finset (Fin p)) {R : ℕ}
    (u : Fin R → ℕ → ℝ) : ℝ :=
  (∑ r, nuIsland D ss c z (u r)) / R

open Classical in
/-- The variable `U = (RN)⁻¹ ∑_{r,i} V_i e_i` of T(3) (`A7` l.270–272). -/
def Uvis {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) (z : Finset (Fin p)) {R : ℕ}
    (u : Fin R → ℕ → ℝ) : ℝ :=
  (∑ r, ((islandTerms D ss c (u r)).map fun ρs =>
    if visitRec z ρs then eRec D ss (calL c) z ρs else 0).sum) / (R * calN c)

/-! ## 3. Scored set, store, list outputs (S5, P1; `03` l.408–411) -/

/-- `H` is the `≻`-largest element of a scored set `Sc ⊆ Ω` (S5 for the method in question). -/
def IsBestScored {n p : ℕ} (D : Data n p) (Sc : Finset (Finset (Fin p))) (H : Finset (Fin p)) : Prop :=
  Sc ⊆ Omega D ∧ H ∈ Sc ∧ ∀ S ∈ Sc, S ≠ H → modelGt D H S

/-- Theorem 4's scoring hypothesis gives the best-scored-model property at every outcome (link lemma). -/
lemma ScoredSpec.isBestScored {n p : ℕ} {D : Data n p} {ss : SamplerSettings p} {Ω' : Type*} {R : ℕ}
    {Cal : Ω' → Calib} {U : Ω' → Fin R → ℕ → ℝ} {Sc : Ω' → Finset (Finset (Fin p))}
    {HPMhat : Ω' → Finset (Fin p)} (h : ScoredSpec D ss Cal U Sc HPMhat) (ω : Ω') :
    IsBestScored D (Sc ω) (HPMhat ω) :=
  ⟨h.sub_omega ω, h.hpm_mem ω, h.hpm_max ω⟩

/-- **(P1) Top store.** `T` holds the `min{|Sc|, 40p + 1}` `≻`-largest models of `Sc`. -/
def IsTopStore {n p : ℕ} (D : Data n p) (Sc T : Finset (Finset (Fin p))) : Prop :=
  T ⊆ Sc ∧ T.card = min Sc.card (40 * p + 1) ∧ ∀ S ∈ T, ∀ S' ∈ Sc, S' ∉ T → modelGt D S S'

/-- `π(T) = ∑_{S ∈ T} π(S)`. -/
def piSet {n p : ℕ} (D : Data n p) (T : Finset (Finset (Fin p))) : ℝ := ∑ S ∈ T, piPost D S

/-- The list evidence `Z_list = ∑_{S ∈ T} γ(S)` (P1). -/
def zList {n p : ℕ} (D : Data n p) (T : Finset (Finset (Fin p))) : ℝ := ∑ S ∈ T, gammaPost D S

open Classical in
/-- The list inclusion probability `PIP^list_j = ∑_{S ∈ T, S ∋ j} γ(S) / ∑_{S ∈ T} γ(S)` (P1). -/
def pipList {n p : ℕ} (D : Data n p) (T : Finset (Finset (Fin p))) (j : Fin p) : ℝ :=
  (∑ S ∈ T.filter (fun S => j ∈ S), gammaPost D S) / zList D T

open Classical in
/-- The list median model `MPM^list = {j : PIP^list_j > 1/2}` (P1). -/
def mpmList {n p : ℕ} (D : Data n p) (T : Finset (Finset (Fin p))) : Finset (Fin p) :=
  univ.filter fun j => 1 / 2 < pipList D T j

/-! ## 4. Checks (Part C, `04` l.677–688; check (H), `03` l.384–394) -/

/-- The cap `u = 16` of check (H). -/
def uCap : ℕ := 16

/-- `C_cert = √(2u) + √2` at `u = 16` (`= 5√2`). -/
def Ccert : ℝ := Real.sqrt (2 * 16) + Real.sqrt 2

/-- `C_cert = 5√2` (`04` l.699). -/
lemma Ccert_eq : Ccert = 5 * Real.sqrt 2 := by
  have h : Real.sqrt (2 * 16) = 4 * Real.sqrt 2 := by
    rw [show (2 : ℝ) * 16 = 4 ^ 2 * 2 by norm_num, Real.sqrt_mul (by positivity), Real.sqrt_sq (by norm_num)]
  unfold Ccert
  rw [h]
  ring

/-- `S` is **add-stationary**: `γ(S ∪ {j}) ≤ γ(S)` for every `j ∉ S` with `S ∪ {j} ∈ Ω`. -/
def AddStationary {n p : ℕ} (D : Data n p) (S : Finset (Fin p)) : Prop :=
  ∀ j : Fin p, j ∉ S → insert j S ∈ Omega D → gammaPost D (insert j S) ≤ gammaPost D S

/-- **(H) passes at `S`**: (H1) `|S| ≤ u` and (H2) `S` is add-stationary. -/
def PassH {n p : ℕ} (D : Data n p) (S : Finset (Fin p)) : Prop := S.card ≤ uCap ∧ AddStationary D S

/-- **(AG-M)** `MPM̂ = Ĥ`. -/
def passAGM {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) {R : ℕ} (u : Fin R → ℕ → ℝ)
    (H : Finset (Fin p)) : Prop :=
  mpmHat D ss c u = H

/-- **(AG-P)_t** `D̂ = max_j |PIP̂_j - 1{j ∈ Ĥ}| ≤ t`. -/
def passAGP {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) {R : ℕ} (u : Fin R → ℕ → ℝ)
    (H : Finset (Fin p)) (t : ℝ) : Prop :=
  errPool D ss c H u ≤ t

/-- **(EV)_t** `|Ẑ / γ(Ĥ) - 1| ≤ t`. -/
def passEV {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) {R : ℕ} (u : Fin R → ℕ → ℝ)
    (H : Finset (Fin p)) (t : ℝ) : Prop :=
  |ZhatPool D ss c u / gammaPost D H - 1| ≤ t

/-! ## 5. Conditions P2, P5 at fixed data -/

/-- **(P2) Block tables scored.** Every block submodel `V ⊆ C_b` with `|V| ≤ K` belongs to the scored set. -/
def BlocksScored {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (Sc : Finset (Finset (Fin p))) : Prop :=
  ∀ (b : Fin ss.J) (V : Finset (Fin p)), V ⊆ ss.blocks.block b → V.card ≤ Kc D → V ∈ Sc

/-- **(P5) Certified endpoints.** Every model of `LS` (endpoints of the local searches of the final run that
terminate with `no_improvement`) lies in `Ω`, and, when `|S̃| < K`, no single addition raises `γ`. -/
def NoImprovementAt {n p : ℕ} (D : Data n p) (LS : Finset (Finset (Fin p))) : Prop :=
  ∀ S ∈ LS, S ∈ Omega D ∧ (S.card < Kc D → ∀ j : Fin p, j ∉ S → gammaPost D (insert j S) ≤ gammaPost D S)

/-! ## 6. The joint experiment (`04` l.564–577; `A7` §`A7:s-conv`, readings (R-B), (R-C)) -/

/-- The joint experiment at sample size `n`: the data `Dat`, the frozen sampler settings `ssOf` (blocks, graph, `B`:
functions of the data only), the calibration outcome `(Cal, Deliv)` (`Deliv = false` is `∂`, failure to deliver), the
`R` final island streams `U`, and the set `branch` of data sets on which the method takes the sampler branch. -/
structure RunSetup (n p R : ℕ) (Ω' : Type*) where
  Dat : Ω' → Data n p
  ssOf : Data n p → SamplerSettings p
  Cal : Ω' → Calib
  Deliv : Ω' → Bool
  U : Ω' → Fin R → ℕ → ℝ
  branch : Set (Data n p)

/-- The **launch event** `𝓛_n`: valid data, sampler branch, delivered calibration. `ValidData` (Theorem 4) means that
EVERY column of the data is non-constant (the data are the retained design, `p` is the retained dimension), so data
sets with a constant raw column are outside the launch event and therefore outside every joint claim of Theorem 5,
Corollary 4 and Remark `rem:search` (declared restriction D-T5-1; `thm_bridge_retained` bounds their probability by
`4/n` under A1, A3, A4). -/
def RunSetup.launch {n p R : ℕ} {Ω' : Type*} (E : RunSetup n p R Ω') : Set Ω' :=
  {ω | ValidData (E.Dat ω) ∧ E.Dat ω ∈ E.branch ∧ E.Deliv ω = true}

/-- The settings of the run at `ω`. -/
def RunSetup.ss {n p R : ℕ} {Ω' : Type*} (E : RunSetup n p R Ω') (ω : Ω') : SamplerSettings p :=
  E.ssOf (E.Dat ω)

/-- **(R-B), (R-C)** The law `Ps` of data, calibration and streams: a probability; data, calibration outcome,
settings (fibrewise) and branch measurable; each island's stream i.i.d. `U[0,1)` and independent of
(data, calibration outcome), **one island at a time** (nothing on the joint law of the `R` streams). -/
structure RunLaw {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] (Ps : Measure Ω') (E : RunSetup n p R Ω') : Prop where
  prob : IsProbabilityMeasure Ps
  meas_dat : Measurable E.Dat
  meas_cal : Measurable E.Cal
  meas_deliv : Measurable E.Deliv
  meas_ss : ∀ ss : SamplerSettings p, MeasurableSet {D : Data n p | E.ssOf D = ss}
  meas_branch : MeasurableSet E.branch
  iid : ∀ r, IsIIDUniformStream Ps fun ω => E.U ω r
  indep : ∀ r, IndepFun (fun ω => (E.Dat ω, E.Cal ω, E.Deliv ω)) (fun ω => E.U ω r) Ps

/-- A target `z = zOf(data, calibration)` fixed before the final streams. -/
def TargetMeasurable {n p : ℕ} (zOf : Data n p → Calib → Finset (Fin p)) : Prop :=
  Measurable fun x : Data n p × Calib => zOf x.1 x.2

/-- The target at `ω`. -/
def RunSetup.tgt {n p R : ℕ} {Ω' : Type*} (E : RunSetup n p R Ω') (zOf : Data n p → Calib → Finset (Fin p))
    (ω : Ω') : Finset (Fin p) :=
  zOf (E.Dat ω) (E.Cal ω)

/-- `W_r` at `ω`. -/
def RunSetup.W {n p R : ℕ} {Ω' : Type*} (E : RunSetup n p R Ω') (ω : Ω') (r : Fin R) : ℝ :=
  Wr (E.Dat ω) (E.ss ω) (E.Cal ω) (E.U ω) r

/-- `Ẑ` at `ω`. -/
def RunSetup.Zhat {n p R : ℕ} {Ω' : Type*} (E : RunSetup n p R Ω') (ω : Ω') : ℝ :=
  ZhatPool (E.Dat ω) (E.ss ω) (E.Cal ω) (E.U ω)

/-- `MPM̂` at `ω`. -/
def RunSetup.mpm {n p R : ℕ} {Ω' : Type*} (E : RunSetup n p R Ω') (ω : Ω') : Finset (Fin p) :=
  mpmHat (E.Dat ω) (E.ss ω) (E.Cal ω) (E.U ω)

/-- `D_r` at `ω`, target `zOf`. -/
def RunSetup.errR {n p R : ℕ} {Ω' : Type*} (E : RunSetup n p R Ω') (zOf : Data n p → Calib → Finset (Fin p))
    (ω : Ω') (r : Fin R) : ℝ :=
  errIsland (E.Dat ω) (E.ss ω) (E.Cal ω) (E.tgt zOf ω) (E.U ω) r

/-- `D` at `ω`, target `zOf`. -/
def RunSetup.err {n p R : ℕ} {Ω' : Type*} (E : RunSetup n p R Ω') (zOf : Data n p → Calib → Finset (Fin p))
    (ω : Ω') : ℝ :=
  errPool (E.Dat ω) (E.ss ω) (E.Cal ω) (E.tgt zOf ω) (E.U ω)

/-- `ν` at `ω`, target `zOf`. -/
def RunSetup.nu {n p R : ℕ} {Ω' : Type*} (E : RunSetup n p R Ω') (zOf : Data n p → Calib → Finset (Fin p))
    (ω : Ω') : ℝ :=
  nuPool (E.Dat ω) (E.ss ω) (E.Cal ω) (E.tgt zOf ω) (E.U ω)

/-- `U` of T(3) at `ω`, target `zOf`. -/
def RunSetup.Uv {n p R : ℕ} {Ω' : Type*} (E : RunSetup n p R Ω') (zOf : Data n p → Calib → Finset (Fin p))
    (ω : Ω') : ℝ :=
  Uvis (E.Dat ω) (E.ss ω) (E.Cal ω) (E.tgt zOf ω) (E.U ω)

/-- `δ_z` at `ω`. -/
def RunSetup.delta {n p R : ℕ} {Ω' : Type*} (E : RunSetup n p R Ω') (zOf : Data n p → Calib → Finset (Fin p))
    (ω : Ω') : ℝ :=
  deltaZ (E.Dat ω) (E.tgt zOf ω)

/-- `ρ_z` at `ω`. -/
def RunSetup.rho {n p R : ℕ} {Ω' : Type*} (E : RunSetup n p R Ω') (zOf : Data n p → Calib → Finset (Fin p))
    (ω : Ω') : ℝ :=
  rhoZ (E.Dat ω) (E.tgt zOf ω)

/-- `o₀(z)` at `ω`. -/
def RunSetup.o0 {n p R : ℕ} {Ω' : Type*} (E : RunSetup n p R Ω') (zOf : Data n p → Calib → Finset (Fin p))
    (ω : Ω') : ℝ :=
  o0Z (E.Dat ω) (E.ss ω) (E.tgt zOf ω)

/-! ## 7. Outputs of the method in question and their conditions (S5, P1, P3, AM, S6) -/

/-- The outputs of a run of the method in question (released or augmented): island evidence estimates `Ẑ_r`, island
inclusion estimates `PIP̂_{r,j}`, scored set `Sc`, best scored model `hpm` (`HPM̂`, the `Ĥ` of Part C), store `Tlist`,
candidate list `CH` of check (H). -/
structure RunOut (p R : ℕ) where
  Zr : Fin R → ℝ
  pipr : Fin R → Fin p → ℝ
  Sc : Finset (Finset (Fin p))
  hpm : Finset (Fin p)
  Tlist : Finset (Finset (Fin p))
  CH : Finset (Finset (Fin p))

/-- `PIP̂_j = R⁻¹ ∑_r PIP̂_{r,j}` read on an output record. -/
def RunOut.pipOf {p R : ℕ} (o : RunOut p R) (j : Fin p) : ℝ := (∑ r, o.pipr r j) / R

open Classical in
/-- `MPM̂` read on an output record. -/
def RunOut.mpmOf {p R : ℕ} (o : RunOut p R) : Finset (Fin p) := univ.filter fun j => 1 / 2 < o.pipOf j

/-- `D = max_j |PIP̂_j - 1{j ∈ z}|` read on an output record. -/
def RunOut.errOf {p R : ℕ} (o : RunOut p R) (z : Finset (Fin p)) : ℝ := ⨆ j : Fin p, |o.pipOf j - indZ z j|

/-- **(S5) on the launch event, and the primary estimates.** On `𝓛_n` the output's primary estimates are those of the
run (S4); every start draw and independence proposal of every island is scored; every scored model lies in `Ω`;
`hpm` is the `≻`-largest scored model; the candidate list of check (H) lies in `Ω` (`03` l.388). -/
structure RunOutSpec {n p R : ℕ} {Ω' : Type*} (E : RunSetup n p R Ω') (out : Ω' → RunOut p R) : Prop where
  zr : ∀ ω ∈ E.launch, ∀ r, (out ω).Zr r = (islandRun (E.Dat ω) (E.ss ω) (E.Cal ω) (E.U ω r)).Zhat
  pipr : ∀ ω ∈ E.launch, ∀ r j, (out ω).pipr r j = pipHatR (E.Dat ω) (E.ss ω) (E.Cal ω) (E.U ω) r j
  draws_mem : ∀ ω ∈ E.launch, ∀ r, ∀ S ∈ (islandRun (E.Dat ω) (E.ss ω) (E.Cal ω) (E.U ω r)).draws, S ∈ (out ω).Sc
  best : ∀ ω ∈ E.launch, IsBestScored (E.Dat ω) (out ω).Sc (out ω).hpm
  ch_omega : ∀ ω ∈ E.launch, (out ω).CH ⊆ Omega (E.Dat ω)

/-- **(P1) on the launch event.** The store is the top store of the scored set. -/
def StoreSpec {n p R : ℕ} {Ω' : Type*} (E : RunSetup n p R Ω') (out : Ω' → RunOut p R) : Prop :=
  ∀ ω ∈ E.launch, IsTopStore (E.Dat ω) (out ω).Sc (out ω).Tlist

/-- **(P3) on the launch event** (the part used): every model of `Ω` occupied by a final particle in its terminal
rounds (rounds `0, …, L + 4` of its terminal record, every elementary time) is scored. (The guard `∈ Ω` only matters
on the null set of streams with an entry outside `[0, 1)`, where the deterministic machine can leave `Ω`; cf.
D-T4-8.) -/
def OccupiedScored {n p R : ℕ} {Ω' : Type*} (E : RunSetup n p R Ω') (out : Ω' → RunOut p R) : Prop :=
  ∀ ω ∈ E.launch, ∀ r, ∀ ρs ∈ islandTerms (E.Dat ω) (E.ss ω) (E.Cal ω) (E.U ω r),
    ∀ (s : Fin (calL (E.Cal ω) + 5)) (k : Fin (mStar p (E.ss ω).B + 1)),
      (ρs s).2.1 k ∈ Omega (E.Dat ω) → (ρs s).2.1 k ∈ (out ω).Sc

/-- **(AM) on the launch event** (the part used): every subset of every candidate at which (H) passes is in the
(enlarged) scored set of the augmented method. -/
def AMSpec {n p R : ℕ} {Ω' : Type*} (E : RunSetup n p R Ω') (out : Ω' → RunOut p R) : Prop :=
  ∀ ω ∈ E.launch, ∀ S ∈ (out ω).CH, PassH (E.Dat ω) S → ∀ V ⊆ S, V ∈ (out ω).Sc

/-- **(S6) on the launch event.** On the completion event `Cev` of the guarded call (same inputs and streams) the
delivered outputs `outG` are the outputs `out` of the uninterrupted run. The type `α` of the outputs is arbitrary
(an output record `RunOut`, or any tuple of delivered quantities: search endpoints, lists, checks, …). -/
def RunGuardedSpec {n p R : ℕ} {Ω' : Type*} {α : Type*} (E : RunSetup n p R Ω') (Cev : Set Ω')
    (out outG : Ω' → α) : Prop :=
  ∀ ω ∈ E.launch, ω ∈ Cev → outG ω = out ω

/-! ## 8. Large-sample vocabulary -/

/-- `Ps(𝓛_n ∩ {F_n}) → 0` (outer measure). -/
def LaunchNull {p R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)] (Ps : ∀ n, Measure (Ω' n))
    (E : ∀ n, RunSetup n (p n) (R n) (Ω' n)) (F : ∀ n, Ω' n → Prop) : Prop :=
  Tendsto (fun n => Ps n {ω | ω ∈ (E n).launch ∧ F n ω}) atTop (𝓝 0)

/-- **Concentration** `Π(z_n ∣ D_n) → 1` in probability, on the launch event: `Ps(𝓛_n, δ_{z_n} > ε) → 0`. -/
def LaunchConc {p R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)] (Ps : ∀ n, Measure (Ω' n))
    (E : ∀ n, RunSetup n (p n) (R n) (Ω' n)) (zOf : ∀ n, Data n (p n) → Calib → Finset (Fin (p n))) : Prop :=
  ∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ε < (E n).delta (zOf n) ω

/-- The floor of A7′(a) on a window `w_n`: `λ_min{Corr(x_{S₀ ∪ J})} ≥ φ²` for every `J` of at most `w_n`
predictors outside `S₀` (A7′ᵘ(a) with `w_n = max{j₀, 16}`; C2(i) uses `w_n = 16`). -/
def WindowFloor (tr : TruthSeq) (φ : ℝ) (w : ℕ → ℕ) : Prop :=
  ∀ (n : ℕ) (J : Finset (Fin (tr.p n))), Disjoint J (tr.S0 n) → J.card ≤ w n →
    φ ^ 2 ≤ lambdaMin (corrMat tr n (tr.S0 n ∪ J))

end SmcBvs
