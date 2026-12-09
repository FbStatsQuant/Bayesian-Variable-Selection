import SmcBvs.Posterior.ClosedForm
import SmcBvs.Probability.Gaussian

/-!
# Theorem 4 (`thm:smc`): Monte Carlo error of the SMC-BVS sampler — Lean statement (CP1)

Manuscript statement: `Manuscript/jrssb_draft/sections/04_main_results.tex` (`\label{thm:smc}`, l.444–536), with the
setting of `sections/02_model_method.tex` (`\label{sec:set-smc}`, `\label{sec:model-output}`, eq. `\label{eq:Mn}`) and
the conditions of `sections/03_assumptions.tex` (Table `\label{tab:smc-rows}`: D, I1–I5, S1–S6). Proof:
`appendix/A6_thm4.tex` (rendered §A.7, `\label{app:thm4}`); department source `Theory_work/Dept/t4/THM4.md`.

Clause-by-clause fidelity map, deviations `D-T4-*`, architecture and Mathlib audit: `Lean/CP1_thm4.md`.

## Conventions
* `p` is the number of retained predictors: `ValidData D` (condition D) makes every column non-constant, so
  `retained D = univ`, `pret D = p` and `Omega D = {S ⊆ [p] : |S| ≤ K}` with `K = min(p, ⌊n/2⌋)`.
* The exact posterior `π(S)`, `PIP_j` are the Bayes-formula posterior `postProb` of `Posterior/Basic.lean` (the closed
  form `ϖ(S) m(S) / Z` is a lemma, `postNum_univ_eq`); `Z = Zev D = ∑_{S ∈ Ω} ϖ(S) m(S)`.
* **The run is a deterministic function of the streams (readings M1–M3 of §A.7.1).** `islandRun D ss c u` executes the
  operations of Definition `A6:def-island` in the stated order (I5, S1–S4), each elementary draw being the categorical
  draw `catDraw` of (M2): it reads one entry of the island's stream `u : ℕ → ℝ` (the first unread one) when it has at
  least two outcomes, none otherwise, and returns the outcome `y` with `C_{y-1} ≤ u < C_y`. Exact arithmetic (I1) is
  real arithmetic; ideal random numbers (I2) are `IsIIDUniformStream`; exact block sampling (I3) is `drawBackward`;
  the frozen calibration (I4) is a fixed `c : Calib` (or a random one independent of the streams).
* Scored set and best model (S5) and the time guard (S6) are hypotheses on the implementation (`ScoredSpec`,
  `GuardedSpec`), because the scored set and the clock involve parts of the method outside the primary estimates.
* Probabilities of events are measures of sets (outer measure when the set is not measurable), so an unmeasurable
  event cannot make a bound vacuous. Second moments of nonnegative quantities use `∫⁻` / `evariance`.
* The covariance matrix `Σ` of Part 5(d) is the explicit `sigmaMat` (eq. `A6:e-Sigma`), built from explicit transition
  kernels (`stepProb`, `Rker`, `Kker`, `KTker`).
* No `variable` blocks and no hidden hypotheses: every mathematical assumption is an explicit argument of each main
  theorem. Structure fields (`SymGraph.symm`, `WorstCaseInstance.K_inv`, …) are part of the objects' definitions.
-/

noncomputable section
open scoped BigOperators ENNReal Matrix MatrixOrder Topology BoundedContinuousFunction
open MeasureTheory ProbabilityTheory Finset Filter

namespace SmcBvs

/-! ## 1. Condition D and the exact posterior -/

/-- **Condition D (valid data).** `n ≥ 3`, at least one predictor, a non-constant response, and every predictor
non-constant (`p` counts the retained predictors; `02_model_method.tex` l.217–222, Table `tab:smc-rows` row D). -/
def ValidData {n p : ℕ} (D : Data n p) : Prop :=
  3 ≤ n ∧ 1 ≤ p ∧ ¬ IsConstVec (yraw D) ∧ ∀ j : Fin p, ¬ IsConstVec (xcol D j)

/-- The size cap `K = min(p, ⌊n/2⌋)` of the model space `Omega D`. -/
def Kc {n p : ℕ} (D : Data n p) : ℕ := capK n (pret D)

/-- The evidence `Z = ∑_{S ∈ Ω} ϖ(S) m(S)` (eq. `posterior`). -/
def Zev {n p : ℕ} (D : Data n p) : ℝ := ∑ S ∈ Omega D, modelPrior D S * mS D S

/-- The exact posterior probability `π(S) = Π(S ∣ D_n)` of a model. -/
def piPost {n p : ℕ} (D : Data n p) (S : Finset (Fin p)) : ℝ := postProb D fun S' _ _ => S' = S

/-- The exact posterior inclusion probability `PIP_j = Π(j ∈ S ∣ D_n)`. -/
def pipPost {n p : ℕ} (D : Data n p) (j : Fin p) : ℝ := postProb D fun S _ _ => j ∈ S

/-- The median probability model `MPM = {j : PIP_j > 1/2}`. -/
def mpmPost {n p : ℕ} (D : Data n p) : Finset (Fin p) := by
  classical exact univ.filter fun j => 1 / 2 < pipPost D j

/-- Lexicographic comparison of two models through their increasingly sorted index lists. -/
def lexLT {p : ℕ} (S₁ S₂ : Finset (Fin p)) : Prop :=
  List.Lex (· < ·) (S₁.sort (· ≤ ·)) (S₂.sort (· ≤ ·))

/-- The method's total order `S₁ ≻ S₂` on models (`02_model_method.tex` l.147–149): larger posterior mass; then smaller
size; then lexicographically smaller. -/
def modelGt {n p : ℕ} (D : Data n p) (S₁ S₂ : Finset (Fin p)) : Prop :=
  piPost D S₂ < piPost D S₁ ∨
    (piPost D S₁ = piPost D S₂ ∧ (S₁.card < S₂.card ∨ (S₁.card = S₂.card ∧ lexLT S₁ S₂)))

/-- `H` is the `≻`-largest model of `Ω`. -/
def IsSuccMax {n p : ℕ} (D : Data n p) (H : Finset (Fin p)) : Prop :=
  H ∈ Omega D ∧ ∀ S ∈ Omega D, S ≠ H → modelGt D H S

/-- The highest posterior model `HPM` with the method's tie rule: the `≻`-largest element of `Ω` (it exists and is
unique because `≻` is a strict total order on the finite nonempty set `Ω`). -/
def hpmPost {n p : ℕ} (D : Data n p) : Finset (Fin p) := Classical.epsilon (IsSuccMax D)

/-! ## 2. Blocks, graph, start law, tempering path, `M_n` -/

/-- A partition of the predictors into blocks `C_1, …, C_J` (`blockOf j` is the block of `j`). -/
structure BlockPartition (p J : ℕ) where
  blockOf : Fin p → Fin J

/-- The block `C_b`. -/
def BlockPartition.block {p J : ℕ} (bp : BlockPartition p J) (b : Fin J) : Finset (Fin p) :=
  univ.filter fun j => bp.blockOf j = b

/-- A symmetric graph on `[p]` without loops, with neighbourhoods `N(j)`. -/
structure SymGraph (p : ℕ) where
  nbr : Fin p → Finset (Fin p)
  symm : ∀ j l : Fin p, l ∈ nbr j ↔ j ∈ nbr l
  irrefl : ∀ j : Fin p, j ∉ nbr j

/-- The data-dependent frozen settings of the sampler: a block partition, a symmetric neighbour graph, and the number
`B ≥ 0` of neighbour swaps per round (the theorem allows any of them). -/
structure SamplerSettings (p : ℕ) where
  J : ℕ
  blocks : BlockPartition p J
  graph : SymGraph p
  B : ℕ

/-- `r(U) = m(U) / m(∅)`. -/
def rRatio {n p : ℕ} (D : Data n p) (U : Finset (Fin p)) : ℝ := mS D U / mS D ∅

/-- `γ₀(S) = ϖ(S) ∏_b r(S ∩ C_b)` (eq. `start`). -/
def gamma0 {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (S : Finset (Fin p)) : ℝ :=
  modelPrior D S * ∏ b : Fin ss.J, rRatio D (S ∩ ss.blocks.block b)

/-- `Z̄₀ = ∑_{S ∈ Ω} γ₀(S)`. -/
def Z0bar {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) : ℝ := ∑ S ∈ Omega D, gamma0 D ss S

/-- The start law `π₀ = γ₀ / Z̄₀` on `Ω` (zero outside `Ω`). -/
def pi0 {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (S : Finset (Fin p)) : ℝ :=
  if S ∈ Omega D then gamma0 D ss S / Z0bar D ss else 0

/-- `d(S) = log r(S) - ∑_b log r(S ∩ C_b)`. -/
def dFunc {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (S : Finset (Fin p)) : ℝ :=
  Real.log (rRatio D S) - ∑ b : Fin ss.J, Real.log (rRatio D (S ∩ ss.blocks.block b))

/-- `γ_φ = γ₀ e^{φ d}` on `Ω` and `0` outside. -/
def gammaPhi {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (φ : ℝ) (S : Finset (Fin p)) : ℝ :=
  if S ∈ Omega D then gamma0 D ss S * Real.exp (φ * dFunc D ss S) else 0

/-- `q_φ ∝ γ_φ`. -/
def qPhi {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (φ : ℝ) (S : Finset (Fin p)) : ℝ :=
  gammaPhi D ss φ S / ∑ S' ∈ Omega D, gammaPhi D ss φ S'

/-- `M_n = max_{S ∈ Ω} π(S) / π₀(S)` (eq. `Mn`). -/
def Mn {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) : ℝ :=
  (Omega D).sup' ⟨∅, empty_mem_Omega D⟩ fun S => piPost D S / pi0 D ss S

/-- `b = max_{Ω} d`. -/
def dMax {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) : ℝ :=
  (Omega D).sup' ⟨∅, empty_mem_Omega D⟩ (dFunc D ss)

/-! ## 3. Calibrations -/

/-- A grid with `T` stages: `0 = ξ₀ < ξ₁ < ⋯ < ξ_T = 1` (empty for `T = 0`). -/
abbrev GridSpace (T : ℕ) : Type := {ξ : Fin (T + 1) → ℝ // ξ 0 = 0 ∧ ξ (Fin.last T) = 1 ∧ StrictMono ξ}

/-- `ξ_t` (`= 1` beyond the grid). -/
def gridAt {T : ℕ} (ξ : GridSpace T) (t : ℕ) : ℝ := if h : t < T + 1 then ξ.1 ⟨t, h⟩ else 1

/-- A grid together with the number `L ≥ 0` of burn-in rounds: a point of `⋃_{T,L} 𝖦_T × {L}`. -/
abbrev GridL : Type := Σ T : ℕ, GridSpace T × ℕ

/-- The number of stages `T` of a grid. -/
def glT (g : GridL) : ℕ := g.1

/-- The grid `ξ` itself. -/
def glGrid (g : GridL) : GridSpace (glT g) := g.2.1

/-- The number `L` of burn-in rounds. -/
def glL (g : GridL) : ℕ := g.2.2

/-- A frozen calibration `𝔠 = (ξ, N, L)` (§A.7.12 "Spaces"): a grid with `T ≥ 1` stages and `L`, and `N ≥ 1`. -/
abbrev Calib : Type := GridL × {N : ℕ // 1 ≤ N}

/-- `T` of a calibration. -/
def calT (c : Calib) : ℕ := glT c.1
/-- `N` of a calibration. -/
def calN (c : Calib) : ℕ := c.2.1
/-- `L` of a calibration. -/
def calL (c : Calib) : ℕ := glL c.1

/-- The calibration of the run with `N = k + 1` particles on the grid and `L` of `g` (Part 5). -/
def calOf (g : GridL) (k : ℕ) : Calib := (g, ⟨k + 1, Nat.le_add_left 1 k⟩)

/-- The number of draws from `π₀` of one island: `N_{π₀} = N(T + L + 5)`. -/
def Npi0 (c : Calib) : ℕ := calN c * (calT c + calL c + 5)

/-! ## 4. The categorical draw (M2) and the backward sampler (Lemma `A6:lem0`) -/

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

/-- The block `C_{b+1}` with 0-based index `b` (`∅` out of range). -/
def blockN {p : ℕ} (ss : SamplerSettings p) (b : ℕ) : Finset (Fin p) :=
  if h : b < ss.J then ss.blocks.block ⟨b, h⟩ else ∅

/-- `e_{b+1}(j) = ∑_{U ⊆ C_{b+1}, |U| = j} r(U)` for `j ≤ K`, `0` otherwise (0-based block index `b`). -/
def eBlock {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (b j : ℕ) : ℝ :=
  if j ≤ Kc D then ∑ U ∈ (blockN ss b).powersetCard j, rRatio D U else 0

/-- `F_0(k) = 1{k = 0}`, `F_{b+1}(k) = ∑_j e_{b+1}(j) F_b(k - j)` (entries out of range are zero). -/
def FTable {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) : ℕ → ℕ → ℝ
  | 0, k => if k = 0 then 1 else 0
  | b + 1, k => ∑ j ∈ range (k + 1), eBlock D ss b j * FTable D ss b (k - j)

/-- `D_0 = ∑_{k ≤ K} w(k) F_J(k)`. -/
def D0Table {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) : ℝ :=
  ∑ k ∈ range (Kc D + 1), wPrior (pret D) k * FTable D ss ss.J k

/-- Step (ii) of the backward sampler: for blocks `b = J, …, 1` (here `b+1` with `b` counting down), draw `j_b` with
probability `e_b(j_b) F_{b-1}(s_b - j_b) / F_b(s_b)` and set `s_{b-1} = s_b - j_b`. Returns `b ↦ j_{b+1}`. -/
def drawBlockSizes {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (u : ℕ → ℝ) :
    ℕ → ℕ → ℕ → (ℕ → ℕ) × ℕ
  | 0, _, idx => (fun _ => 0, idx)
  | b + 1, s, idx =>
    let r := catDraw u ((List.range (min (blockN ss b).card s + 1)).map fun j =>
      (j, eBlock D ss b j * FTable D ss b (s - j) / FTable D ss (b + 1) s)) idx
    let j := r.1.getD 0
    let rest := drawBlockSizes D ss u b (s - j) r.2
    (Function.update rest.1 b j, rest.2)

/-- Step (iii) of the backward sampler: for each block (in increasing order) draw `U_b ⊆ C_b` of size `j_b` with
probability `r(U_b) / e_b(j_b)`. Returns `⋃_b U_b`. -/
def drawSubsets {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (u : ℕ → ℝ) (js : ℕ → ℕ) :
    List ℕ → ℕ → Finset (Fin p) × ℕ
  | [], idx => (∅, idx)
  | b :: bs, idx =>
    let r := catDraw u (((blockN ss b).powersetCard (js b)).toList.map fun U =>
      (U, rRatio D U / eBlock D ss b (js b))) idx
    let rest := drawSubsets D ss u js bs r.2
    (r.1.getD ∅ ∪ rest.1, rest.2)

/-- **The backward sampler** (Lemma `A6:lem0`, I3): (i) draw a size `k ≤ K` with probability `w(k) F_J(k) / D_0`;
(ii) the block sizes; (iii) the subsets. At most `1 + 2J` elementary draws. -/
def drawBackward {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (u : ℕ → ℝ) (idx : ℕ) :
    Finset (Fin p) × ℕ :=
  let r1 := catDraw u ((List.range (Kc D + 1)).map fun k =>
    (k, wPrior (pret D) k * FTable D ss ss.J k / D0Table D ss)) idx
  let r2 := drawBlockSizes D ss u ss.J (r1.1.getD 0) r1.2
  drawSubsets D ss u r2.1 (List.range ss.J) r2.2

/-! ## 5. Moves, rounds, records (S3, S4) -/

/-- The number of steps of a round, `m_* = p + B + 2`. -/
abbrev mStar (p B : ℕ) : ℕ := p + B + 2

/-- The labels of the steps of a round: Gibbs `j`, uniform swap, neighbour swap `b` (`B` times), independence. -/
inductive StepLabel (p B : ℕ) where
  | gibbs (j : Fin p)
  | unifSwap
  | nbrSwap (b : Fin B)
  | indep

/-- Labels are numbered `0, …, m_* - 1`: Gibbs `0, …, p-1`, then the uniform swap, the `B` neighbour swaps, and the
independence proposal. -/
def labelOf {p B : ℕ} (k : Fin (mStar p B)) : StepLabel p B :=
  if h1 : k.1 < p then .gibbs ⟨k.1, h1⟩
  else if h2 : k.1 = p then .unifSwap
  else if h3 : k.1 < p + 1 + B then .nbrSwap ⟨k.1 - (p + 1), by omega⟩
  else .indep

/-- The number of the label Gibbs `j`. -/
def gibbsPos {p B : ℕ} (j : Fin p) : Fin (mStar p B) := ⟨j.1, by have := j.isLt; unfold mStar; omega⟩

/-- A default label (used only for out-of-range list access). -/
def dfltLabel (p B : ℕ) : Fin (mStar p B) := ⟨0, by unfold mStar; omega⟩

/-- `o_j(S, φ) = γ_φ(S ∪ {j}) / {γ_φ(S ∪ {j}) + γ_φ(S \ {j})}`. -/
def oProb {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (φ : ℝ) (j : Fin p) (S : Finset (Fin p)) : ℝ :=
  gammaPhi D ss φ (insert j S) / (gammaPhi D ss φ (insert j S) + gammaPhi D ss φ (S.erase j))

/-- **One elementary step (S3)** at temperature `φ` from `S`, with its elementary draws (M2): one draw for a Gibbs
step; for a swap the draws of `j`, of `l` and the acceptance draw (none when the step stays without a choice); for the
independence step a backward-sampler call and the acceptance draw. Returns `(new state, proposal of an independence
step, cursor)`. -/
def drawStep {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (u : ℕ → ℝ) (φ : ℝ) :
    StepLabel p ss.B → Finset (Fin p) → ℕ → Finset (Fin p) × Option (Finset (Fin p)) × ℕ
  | .gibbs j, S, idx =>
    let o := oProb D ss φ j S
    let r := catDraw u [(insert j S, o), (S.erase j, 1 - o)] idx
    (r.1.getD S, none, r.2)
  | .unifSwap, S, idx =>
    if S.card = 0 ∨ S.card = p then (S, none, idx) else
    let rj := catDraw u ((S.sort (· ≤ ·)).map fun j => (j, (1 : ℝ) / S.card)) idx
    let rl := catDraw u (((univ \ S).sort (· ≤ ·)).map fun l => (l, (1 : ℝ) / ((p : ℝ) - S.card))) rj.2
    match rj.1, rl.1 with
    | some j, some l =>
      let S' := insert l (S.erase j)
      let a := min 1 (gammaPhi D ss φ S' / gammaPhi D ss φ S)
      let ra := catDraw u [(true, a), (false, 1 - a)] rl.2
      (if ra.1 = some true then S' else S, none, ra.2)
    | _, _ => (S, none, rl.2)
  | .nbrSwap _, S, idx =>
    if S = ∅ then (S, none, idx) else
    let rj := catDraw u ((S.sort (· ≤ ·)).map fun j => (j, (1 : ℝ) / S.card)) idx
    match rj.1 with
    | none => (S, none, rj.2)
    | some j =>
      if ss.graph.nbr j \ S = ∅ then (S, none, rj.2) else
      let rl := catDraw u (((ss.graph.nbr j \ S).sort (· ≤ ·)).map fun l =>
        (l, (1 : ℝ) / (ss.graph.nbr j \ S).card)) rj.2
      match rl.1 with
      | none => (S, none, rl.2)
      | some l =>
        let S' := insert l (S.erase j)
        let a := min 1 (gammaPhi D ss φ S' / gammaPhi D ss φ S *
          (((ss.graph.nbr j \ S).card : ℝ) / (ss.graph.nbr l \ S').card))
        let ra := catDraw u [(true, a), (false, 1 - a)] rl.2
        (if ra.1 = some true then S' else S, none, ra.2)
  | .indep, S, idx =>
    let rb := drawBackward D ss u idx
    let a := min 1 (Real.exp (φ * (dFunc D ss rb.1 - dFunc D ss S)))
    let ra := catDraw u [(true, a), (false, 1 - a)] rb.2
    (if ra.1 = some true then rb.1 else S, some rb.1, ra.2)

/-- The order of a round: `m_* - 1` draws, position by position, each uniform among the labels not yet placed (the
last position has one outcome and reads no entry). -/
def drawOrder {m : ℕ} (u : ℕ → ℝ) (dflt : Fin m) : List (Fin m) → ℕ → ℕ → List (Fin m) × ℕ
  | _, 0, idx => ([], idx)
  | rem, f + 1, idx =>
    let r := catDraw u ((List.range rem.length).map fun y => (y, (1 : ℝ) / rem.length)) idx
    let y := r.1.getD 0
    let rest := drawOrder u dflt (rem.eraseIdx y) f r.2
    (rem.getD y dflt :: rest.1, rest.2)

/-- The steps of a round in the drawn order; returns the path `x_1, …, x_{m_*}`, the independence proposal, cursor. -/
def runSteps {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (u : ℕ → ℝ) (φ : ℝ) :
    List (Fin (mStar p ss.B)) → Finset (Fin p) → ℕ → List (Finset (Fin p)) × Option (Finset (Fin p)) × ℕ
  | [], _, idx => ([], none, idx)
  | ℓ :: ls, S, idx =>
    let r := drawStep D ss u φ (labelOf ℓ) S idx
    let rest := runSteps D ss u φ ls r.1 r.2.2
    (r.1 :: rest.1, r.2.1.or rest.2.1, rest.2.2)

/-- The record `ρ = (σ, x_0, …, x_{m_*}, ξ)` of a round: the order `σ` (position ↦ label), the path, and the model `ξ`
proposed by the independence step. A finite type. -/
abbrev RoundRecord (p m : ℕ) : Type := (Fin m → Fin m) × (Fin (m + 1) → Finset (Fin p)) × Finset (Fin p)

/-- The end state `x_{m_*}` of a round record. -/
def endState {p m : ℕ} (ρ : RoundRecord p m) : Finset (Fin p) := ρ.2.1 (Fin.last m)

/-- A default record (used only for out-of-range list access). -/
def dfltRec (p B : ℕ) : RoundRecord p (mStar p B) := (fun _ => dfltLabel p B, fun _ => ∅, ∅)

/-- **One round** at temperature `φ` from `x` (S3): draw the order, then apply the `m_*` steps in that order. -/
def drawRound {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (u : ℕ → ℝ) (φ : ℝ) (x : Finset (Fin p))
    (idx : ℕ) : RoundRecord p (mStar p ss.B) × ℕ :=
  let ro := drawOrder u (dfltLabel p ss.B) (List.finRange (mStar p ss.B)) (mStar p ss.B) idx
  let rs := runSteps D ss u φ ro.1 x ro.2
  ((fun k => ro.1.getD k.1 (dfltLabel p ss.B), fun k => (x :: rs.1).getD k.1 ∅, rs.2.1.getD ∅), rs.2.2)

/-- A terminal record `X_T^i = (ρ_T^i, ρ_{T+1}^i, …, ρ_{T+L+4}^i)`: the records of `L + 5` rounds (a finite set `𝔓`). -/
abbrev TerminalRecord (p m L : ℕ) : Type := Fin (L + 5) → RoundRecord p m

/-- The state that enters the step with label `ℓ` in a round record (position `σ⁻¹(ℓ)` of the path, 0-based). -/
def enterState {p m : ℕ} (ρ : RoundRecord p m) (ℓ : Fin m) : Finset (Fin p) := by
  classical exact if h : ∃ k, ρ.1 k = ℓ then ρ.2.1 (Classical.choose h).castSucc else ∅

/-- **Recording (S4).** `h_j = (1/4) ∑_{u=1}^{4} o_j(y_{u,j}, 1)`, `y_{u,j}` the state entering Gibbs `j` in measured
round `u` (round `T + L + u`, index `L + u` of the terminal record). -/
def hRec {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (L : ℕ) (j : Fin p)
    (ρs : TerminalRecord p (mStar p ss.B) L) : ℝ :=
  (1 / 4 : ℝ) * ∑ v : Fin 4,
    oProb D ss 1 j (enterState (ρs ⟨L + 1 + v.1, by have := v.isLt; omega⟩) (gibbsPos j))

/-! ## 6. One island and the pooled estimates (Definition `A6:def-island`, S1, S2, S4) -/

/-- The outputs of one island: `Ẑ_r`, `PIP̂_{r,j}` and the list of its `N(T + L + 5)` draws from `π₀` (its `N` start
draws and the proposal of each of its `N(T + L + 4)` rounds). -/
structure IslandOut (p : ℕ) where
  Zhat : ℝ
  pipHat : Fin p → ℝ
  draws : List (Finset (Fin p))

/-- The state of an island between stages. -/
structure IslandState (p m : ℕ) where
  pop : List (Finset (Fin p))
  prodF : ℝ
  recs : List (RoundRecord p m)
  props : List (Finset (Fin p))
  idx : ℕ

/-- **Stage `t + 1` (S1, S2)**: (a) evidence factor `N⁻¹ ∑_l G(X_t^l)`; (b) `N` ancestor draws with probabilities
`G(X_t^k) / ∑_l G(X_t^l)`; (c) for each slot a round at `ξ_{t+1}` from its ancestor; `G = e^{(ξ_{t+1} - ξ_t) d}`. -/
def stageStep {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (u : ℕ → ℝ) (c : Calib)
    (st : IslandState p (mStar p ss.B)) (t : ℕ) : IslandState p (mStar p ss.B) :=
  let N := calN c
  let Gw : Finset (Fin p) → ℝ := fun S =>
    Real.exp ((gridAt (glGrid c.1) (t + 1) - gridAt (glGrid c.1) t) * dFunc D ss S)
  let tot := (st.pop.map Gw).sum
  let ra := seqMap (fun _ idx => catDraw u ((List.range N).map fun k => (k, Gw (st.pop.getD k ∅) / tot)) idx)
    (List.range N) st.idx
  let rr := seqMap (fun a idx => drawRound D ss u (gridAt (glGrid c.1) (t + 1)) (st.pop.getD a ∅) idx)
    (ra.1.map fun a => a.getD 0) ra.2
  { pop := rr.1.map endState
    prodF := st.prodF * (tot / N)
    recs := rr.1
    props := st.props ++ rr.1.map fun ρ => ρ.2.2
    idx := rr.2 }

/-- One terminal round (temperature one, no resampling) for every particle in turn. -/
def termStep {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (u : ℕ → ℝ)
    (st : List (List (RoundRecord p (mStar p ss.B))) × ℕ) (_s : ℕ) :
    List (List (RoundRecord p (mStar p ss.B))) × ℕ :=
  let r := seqMap (fun recs idx => drawRound D ss u 1 (endState (recs.getLastD (dfltRec p ss.B))) idx) st.1 st.2
  (List.zipWith (fun recs ρ => recs ++ [ρ]) st.1 r.1, r.2)

/-- **One island** (Definition `A6:def-island`, I3, I5, S1–S4), run on its stream `u` from cursor `0`:
1. `N` start draws from `π₀`; 2. stages `t = 1, …, T`; 3. `L` burn-in and `4` measured rounds at temperature one.
`Ẑ_r = m(∅) Z̄₀ ∏_t N⁻¹ ∑_l G_t(X_{t-1}^l)` and `PIP̂_{r,j} = N⁻¹ ∑_i h_j(X_T^i)`. -/
def islandRun {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) (u : ℕ → ℝ) : IslandOut p :=
  let r0 := seqMap (fun _ idx => drawBackward D ss u idx) (List.range (calN c)) 0
  let st0 : IslandState p (mStar p ss.B) := { pop := r0.1, prodF := 1, recs := [], props := r0.1, idx := r0.2 }
  let stT := (List.range (calT c)).foldl (stageStep D ss u c) st0
  let tr := (List.range (calL c + 4)).foldl (termStep D ss u) (stT.recs.map fun ρ => [ρ], stT.idx)
  let terms : List (TerminalRecord p (mStar p ss.B) (calL c)) :=
    tr.1.map fun recs => fun s => recs.getD s.1 (dfltRec p ss.B)
  { Zhat := mS D ∅ * Z0bar D ss * stT.prodF
    pipHat := fun j => (terms.map (hRec D ss (calL c) j)).sum / calN c
    draws := stT.props ++ tr.1.flatMap fun recs => (recs.drop 1).map fun ρ => ρ.2.2 }

/-- `W_r = Ẑ_r / Z` for island `r` of the stream family `u`. -/
def Wr {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) {R : ℕ} (u : Fin R → ℕ → ℝ) (r : Fin R) : ℝ :=
  (islandRun D ss c (u r)).Zhat / Zev D

/-- The pooled evidence estimate `Ẑ = R⁻¹ ∑_r Ẑ_r`. -/
def ZhatPool {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) {R : ℕ} (u : Fin R → ℕ → ℝ) : ℝ :=
  (∑ r, (islandRun D ss c (u r)).Zhat) / R

/-- `W = Ẑ / Z`. -/
def Wpool {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) {R : ℕ} (u : Fin R → ℕ → ℝ) : ℝ :=
  ZhatPool D ss c u / Zev D

/-- `PIP̂_{r,j}`. -/
def pipHatR {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) {R : ℕ} (u : Fin R → ℕ → ℝ) (r : Fin R)
    (j : Fin p) : ℝ :=
  (islandRun D ss c (u r)).pipHat j

/-- `PIP̂_j = R⁻¹ ∑_r PIP̂_{r,j}`. -/
def pipHatPool {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) {R : ℕ} (u : Fin R → ℕ → ℝ)
    (j : Fin p) : ℝ :=
  (∑ r, pipHatR D ss c u r j) / R

/-- `MPM̂ = {j : PIP̂_j > 1/2}`. -/
def mpmHat {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) {R : ℕ} (u : Fin R → ℕ → ℝ) :
    Finset (Fin p) := by
  classical exact univ.filter fun j => 1 / 2 < pipHatPool D ss c u j

/-- All stream entries lie in `[0, 1)`. -/
def StreamInUnit {R : ℕ} (u : Fin R → ℕ → ℝ) : Prop := ∀ r i, u r i ∈ Set.Ico (0 : ℝ) 1

/-! ## 7. Ideal random numbers (I2), scoring (S5), time guard (S6) -/

/-- **(I2)/(M1)** `V` is an i.i.d. `U[0,1)` stream on the probability space `(Ω', P)`. -/
def IsIIDUniformStream {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (V : Ω' → ℕ → ℝ) : Prop :=
  (∀ i, Measurable fun ω => V ω i) ∧ iIndepFun (fun i ω => V ω i) P ∧
    ∀ i, P.map (fun ω => V ω i) = volume.restrict (Set.Ico (0 : ℝ) 1)

/-- **(S5) Scoring.** `Sc ω` is the scored set and `HPMhat ω` the best scored model of the run whose calibration is
`Cal ω` and whose island streams are `U ω`: every scored model lies in `Ω`; every start draw and every independence
proposal of every island is scored; `HPMhat ω` is the `≻`-largest scored model. -/
structure ScoredSpec {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) {Ω' : Type*} {R : ℕ}
    (Cal : Ω' → Calib) (U : Ω' → Fin R → ℕ → ℝ) (Sc : Ω' → Finset (Finset (Fin p)))
    (HPMhat : Ω' → Finset (Fin p)) : Prop where
  sub_omega : ∀ ω, Sc ω ⊆ Omega D
  draws_mem : ∀ ω r, ∀ S ∈ (islandRun D ss (Cal ω) (U ω r)).draws, S ∈ Sc ω
  hpm_mem : ∀ ω, HPMhat ω ∈ Sc ω
  hpm_max : ∀ ω, ∀ S ∈ Sc ω, S ≠ HPMhat ω → modelGt D (HPMhat ω) S

/-- **(S6) Time guard.** `Cev` is the event that the guarded ideal call (same inputs and streams as the uninterrupted
run, I1–I4) returns with completed status; on `Cev` it delivers the outputs `ZhatG`, `pipG`, `hpmG` of the
uninterrupted run. -/
structure GuardedSpec {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) {Ω' : Type*}
    [MeasurableSpace Ω'] {R : ℕ} (U : Ω' → Fin R → ℕ → ℝ) (HPMhat : Ω' → Finset (Fin p)) (Cev : Set Ω')
    (ZhatG : Ω' → Fin R → ℝ) (pipG : Ω' → Fin R → Fin p → ℝ) (hpmG : Ω' → Finset (Fin p)) : Prop where
  meas : MeasurableSet Cev
  same : ∀ ω ∈ Cev, (∀ r, ZhatG ω r = (islandRun D ss c (U ω r)).Zhat) ∧
    (∀ r j, pipG ω r j = pipHatR D ss c (U ω) r j) ∧ hpmG ω = HPMhat ω

/-! ## 8. Constants of Parts 2–5 -/

/-- `V = (M - 1){1 - (1 - 1/N)^T}`. -/
def Vbound (M : ℝ) (N T : ℕ) : ℝ := (M - 1) * (1 - (1 - 1 / (N : ℝ)) ^ T)

/-- `E_2 = (T + 1) min{M², 8M} / N`. -/
def E2bound (M : ℝ) (T N : ℕ) : ℝ := (T + 1) * min (M ^ 2) (8 * M) / N

/-- `ℓ = log{2R(p + 1)/α}`. -/
def ellA (R p : ℕ) (α : ℝ) : ℝ := Real.log (2 * R * (p + 1) / α)

/-- `ε_H = M √((T + 1) ℓ / (2N))`. -/
def epsH (M : ℝ) (T N : ℕ) (ℓ : ℝ) : ℝ := M * Real.sqrt ((T + 1) * ℓ / (2 * N))

/-- `ε_B = 2 √((T + 1) M ℓ / N)`. -/
def epsB (M : ℝ) (T N : ℕ) (ℓ : ℝ) : ℝ := 2 * Real.sqrt ((T + 1) * M * ℓ / N)

/-- `ε_* = min{ε_H, ε_B}` if `ε_B ≤ 1`, `ε_H` otherwise. -/
def epsStar (M : ℝ) (T N : ℕ) (ℓ : ℝ) : ℝ :=
  if epsB M T N ℓ ≤ 1 then min (epsH M T N ℓ) (epsB M T N ℓ) else epsH M T N ℓ

/-- All errors `|W_r - 1|`, `|W - 1|`, `|PIP̂_{r,j} - PIP_j|`, `|PIP̂_j - PIP_j|` are at most `ε`. -/
def AllErrLE {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) {R : ℕ} (u : Fin R → ℕ → ℝ)
    (ε : ℝ) : Prop :=
  (∀ r, |Wr D ss c u r - 1| ≤ ε) ∧ |Wpool D ss c u - 1| ≤ ε ∧
    (∀ r j, |pipHatR D ss c u r j - pipPost D j| ≤ ε) ∧ ∀ j, |pipHatPool D ss c u j - pipPost D j| ≤ ε

/-- Some error (island or pooled, evidence or inclusion) exceeds `s`. -/
def AnyErrGt {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) {R : ℕ} (u : Fin R → ℕ → ℝ)
    (s : ℝ) : Prop :=
  (∃ r, s < |Wr D ss c u r - 1|) ∨ s < |Wpool D ss c u - 1| ∨
    (∃ r j, s < |pipHatR D ss c u r j - pipPost D j|) ∨ ∃ j, s < |pipHatPool D ss c u j - pipPost D j|

/-! ## 9. Kernels, backward functions and the CLT covariance `Σ` (§A.7.6–§A.7.7, eq. `A6:e-Sigma`) -/

/-- The transition probability `P_ℓ(S, S')` of one elementary step with label `ℓ` at temperature `φ`; for the
independence step it is the joint probability of the proposal `ξ` and the new state `S'`. -/
def stepProb {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (φ : ℝ) :
    StepLabel p ss.B → Finset (Fin p) → Finset (Fin p) → Finset (Fin p) → ℝ
  | .gibbs j, S, S', _ =>
    (if S' = insert j S then oProb D ss φ j S else 0) + (if S' = S.erase j then 1 - oProb D ss φ j S else 0)
  | .unifSwap, S, S', _ =>
    if S.card = 0 ∨ S.card = p then (if S' = S then 1 else 0) else
    ∑ j ∈ S, ∑ l ∈ univ \ S, (1 / ((S.card : ℝ) * ((p : ℝ) - S.card))) *
      ((if S' = insert l (S.erase j) then
          min 1 (gammaPhi D ss φ (insert l (S.erase j)) / gammaPhi D ss φ S) else 0) +
        (if S' = S then 1 - min 1 (gammaPhi D ss φ (insert l (S.erase j)) / gammaPhi D ss φ S) else 0))
  | .nbrSwap _, S, S', _ =>
    if S = ∅ then (if S' = S then 1 else 0) else
    ∑ j ∈ S, (1 / (S.card : ℝ)) *
      (if ss.graph.nbr j \ S = ∅ then (if S' = S then 1 else 0) else
        ∑ l ∈ ss.graph.nbr j \ S, (1 / ((ss.graph.nbr j \ S).card : ℝ)) *
          ((if S' = insert l (S.erase j) then
              min 1 (gammaPhi D ss φ (insert l (S.erase j)) / gammaPhi D ss φ S *
                (((ss.graph.nbr j \ S).card : ℝ) / (ss.graph.nbr l \ insert l (S.erase j)).card)) else 0) +
            (if S' = S then
              1 - min 1 (gammaPhi D ss φ (insert l (S.erase j)) / gammaPhi D ss φ S *
                (((ss.graph.nbr j \ S).card : ℝ) / (ss.graph.nbr l \ insert l (S.erase j)).card)) else 0)))
  | .indep, S, S', ξ =>
    pi0 D ss ξ *
      ((if S' = ξ then min 1 (Real.exp (φ * (dFunc D ss ξ - dFunc D ss S))) else 0) +
        (if S' = S then 1 - min 1 (Real.exp (φ * (dFunc D ss ξ - dFunc D ss S))) else 0))

/-- `𝐑_φ(x, ρ)`: the law of the record of a round at temperature `φ` from `x` (order uniform over the `m_*!` orders). -/
def Rker {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (φ : ℝ) (x : Finset (Fin p))
    (ρ : RoundRecord p (mStar p ss.B)) : ℝ := by
  classical exact
    if Function.Bijective ρ.1 ∧ ρ.2.1 0 = x then
      (1 / ((mStar p ss.B).factorial : ℝ)) *
        ∏ k : Fin (mStar p ss.B), stepProb D ss φ (labelOf (ρ.1 k)) (ρ.2.1 k.castSucc) (ρ.2.1 k.succ) ρ.2.2
    else 0

/-- `K_φ(x, y)`: the law of the end state of a round. -/
def Kker {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (φ : ℝ) (x y : Finset (Fin p)) : ℝ :=
  ∑ ρ : RoundRecord p (mStar p ss.B), if endState ρ = y then Rker D ss φ x ρ else 0

/-- The start of round `s` of a terminal record begun at `x`: `x` for `s = 0`, else the end of round `s - 1`. -/
def prevEnd {p m L : ℕ} (x : Finset (Fin p)) (ρs : TerminalRecord p m L) (s : Fin (L + 5)) : Finset (Fin p) :=
  if s.1 = 0 then x else endState (ρs ⟨s.1 - 1, by have := s.isLt; omega⟩)

/-- `𝐊_T(x, ·)`: the law on `𝔓` of the records of `L + 5` successive rounds at temperature one started at `x`. -/
def KTker {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (L : ℕ) (x : Finset (Fin p))
    (ρs : TerminalRecord p (mStar p ss.B) L) : ℝ :=
  ∏ s : Fin (L + 5), Rker D ss 1 (prevEnd x ρs s) (ρs s)

/-- `Ḡ_t = e^{Δ_t (d - b)}`, `Δ_t = ξ_t - ξ_{t-1}`. -/
def Gbar {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (g : GridL) (t : ℕ) (S : Finset (Fin p)) : ℝ :=
  Real.exp ((gridAt (glGrid g) t - gridAt (glGrid g) (t - 1)) * (dFunc D ss S - dMax D ss))

/-- `Q_t h = Ḡ_t · K_{ξ_t} h` for `1 ≤ t < T` (functions on models). -/
def Qop {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (g : GridL) (t : ℕ) (h : Finset (Fin p) → ℝ) :
    Finset (Fin p) → ℝ :=
  fun S => Gbar D ss g t S * ∑ S', Kker D ss (gridAt (glGrid g) t) S S' * h S'

/-- `Q_T f = Ḡ_T · 𝐊_T f` (functions on terminal records to functions on models). -/
def QopT {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (g : GridL)
    (f : TerminalRecord p (mStar p ss.B) (glL g) → ℝ) : Finset (Fin p) → ℝ :=
  fun S => Gbar D ss g (glT g) S * ∑ ρs, KTker D ss (glL g) S ρs * f ρs

/-- Backward iteration on model functions: `iterBack h s k = H_{s-k}` for horizon `s`, `H_s = h`, `H_{t-1} = Q_t H_t`. -/
def iterBack {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (g : GridL) (h : Finset (Fin p) → ℝ) (s : ℕ) :
    ℕ → Finset (Fin p) → ℝ
  | 0 => h
  | k + 1 => Qop D ss g (s - k) (iterBack D ss g h s k)

/-- **Backward functions** `H_t^f` (horizon `T`, terminal `f`) for `t < T`: `H_{T-1} = Q_T f`, `H_{t-1} = Q_t H_t`. -/
def Hback {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (g : GridL)
    (f : TerminalRecord p (mStar p ss.B) (glL g) → ℝ) (t : ℕ) : Finset (Fin p) → ℝ :=
  iterBack D ss g (QopT D ss g f) (glT g - 1) (glT g - 1 - t)

/-- `Γ_T(f) = π₀ Q_1 ⋯ Q_T f`. -/
def GammaOpT {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (g : GridL)
    (f : TerminalRecord p (mStar p ss.B) (glL g) → ℝ) : ℝ :=
  ∑ S, pi0 D ss S * Hback D ss g f 0 S

/-- `Γ_s(h) = π₀ Q_1 ⋯ Q_s h` for a horizon `s < T` and a model function `h`. -/
def GammaOp {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (g : GridL) (s : ℕ) (h : Finset (Fin p) → ℝ) : ℝ :=
  ∑ S, pi0 D ss S * iterBack D ss g h s s S

/-- `ζ_t = Γ_t(1)`. -/
def zetaT {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (g : GridL) (t : ℕ) : ℝ :=
  if t < glT g then GammaOp D ss g t fun _ => 1 else GammaOpT D ss g fun _ => 1

/-- `μ_t = q_{ξ_t}` for `t < T` (on models). -/
def muT {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (g : GridL) (t : ℕ) (S : Finset (Fin p)) : ℝ :=
  qPhi D ss (gridAt (glGrid g) t) S

/-- `μ_T = π̄ = π 𝐊_T` (on terminal records). -/
def piBar {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (g : GridL)
    (ρs : TerminalRecord p (mStar p ss.B) (glL g)) : ℝ :=
  ∑ x ∈ Omega D, piPost D x * KTker D ss (glL g) x ρs

/-- `Cov_μ(f, h) = μ(f h) - μ(f) μ(h)` for a weight function `μ` on a finite type. -/
def covFin {α : Type} [Fintype α] (μ : α → ℝ) (f h : α → ℝ) : ℝ :=
  ∑ a, μ a * f a * h a - (∑ a, μ a * f a) * ∑ a, μ a * h a

/-- `f_0 = 1`, `f_j = h_j - PIP_j` (`j = 1, …, p`). -/
def fVec {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (L : ℕ) (k : Fin (p + 1)) :
    TerminalRecord p (mStar p ss.B) L → ℝ :=
  Matrix.vecCons (fun _ => 1) (fun j ρs => hRec D ss L j ρs - pipPost D j) k

/-- **The CLT covariance** `Σ_{kl} = M_n² ∑_{t=0}^{T} ζ_t² Cov_{μ_t}(H_t^k, H_t^l)` (eq. `A6:e-Sigma`); `H_T^k = f_k`. -/
def sigmaMat {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (g : GridL) :
    Matrix (Fin (p + 1)) (Fin (p + 1)) ℝ :=
  Matrix.of fun k l => Mn D ss ^ 2 *
    ((∑ t ∈ range (glT g), zetaT D ss g t ^ 2 *
        covFin (muT D ss g t) (Hback D ss g (fVec D ss (glL g) k) t) (Hback D ss g (fVec D ss (glL g) l) t)) +
      zetaT D ss g (glT g) ^ 2 * covFin (piBar D ss g) (fVec D ss (glL g) k) (fVec D ss (glL g) l))

/-- The multivariate normal law `𝒩_d(0, Γ)`: the law of `Γ^{1/2} G`, `G` standard normal (covers singular `Γ`). -/
def normalLaw (d : ℕ) (Γ : Matrix (Fin d) (Fin d) ℝ) : Measure (EuclideanSpace ℝ (Fin d)) :=
  (stdGaussPi d).map fun g => WithLp.toLp 2 (CFC.sqrt Γ *ᵥ g)

/-- The island error vector `√N (W_r - 1, PIP̂_{r,1} - PIP_1, …, PIP̂_{r,p} - PIP_p)`. -/
def Vtil {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) {R : ℕ} (u : Fin R → ℕ → ℝ) (r : Fin R) :
    EuclideanSpace ℝ (Fin (p + 1)) :=
  WithLp.toLp 2 fun i => Real.sqrt (calN c) *
    Matrix.vecCons (Wr D ss c u r - 1) (fun j => pipHatR D ss c u r j - pipPost D j) i

/-- The pooled error vector `√N (W - 1, PIP̂_1 - PIP_1, …, PIP̂_p - PIP_p)`. -/
def VtilPool {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) {R : ℕ} (u : Fin R → ℕ → ℝ) :
    EuclideanSpace ℝ (Fin (p + 1)) :=
  WithLp.toLp 2 fun i => Real.sqrt (calN c) *
    Matrix.vecCons (Wpool D ss c u - 1) (fun j => pipHatPool D ss c u j - pipPost D j) i

/-- The law `Q_N^g` of the island vector at calibration `c` for a stream family with law `μU` (§A.7.12 (d)). -/
def condLawIsland {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) {R : ℕ} (μU : Measure (Fin R → ℕ → ℝ))
    (r : Fin R) (c : Calib) : Measure (EuclideanSpace ℝ (Fin (p + 1))) :=
  μU.map fun u => Vtil D ss c u r

/-- The law of the pooled vector at calibration `c` for a stream family with law `μU`. -/
def condLawPool {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) {R : ℕ} (μU : Measure (Fin R → ℕ → ℝ))
    (c : Calib) : Measure (EuclideanSpace ℝ (Fin (p + 1))) :=
  μU.map fun u => VtilPool D ss c u

/-! ## 10. Conditional statements given a random calibration (integrated form) -/

/-- `P(E ∣ C) ≤ β(C)` a.s., in integrated form: `P(E ∩ {C ∈ A}) ≤ ∫_{C ∈ A} β(C) dP` for every measurable `A`. -/
def CondProbLE {Ω' α : Type*} [MeasurableSpace Ω'] [MeasurableSpace α] (P : Measure Ω') (C : Ω' → α)
    (E : Set Ω') (β : α → ℝ) : Prop :=
  ∀ A : Set α, MeasurableSet A → P (E ∩ C ⁻¹' A) ≤ ∫⁻ ω in C ⁻¹' A, ENNReal.ofReal (β (C ω)) ∂P

/-- `E[f ∣ C] = β(C)` a.s. (with `f` integrable), in integrated form. -/
def CondMeanEq {Ω' α : Type*} [MeasurableSpace Ω'] [MeasurableSpace α] (P : Measure Ω') (C : Ω' → α)
    (f : Ω' → ℝ) (β : α → ℝ) : Prop :=
  Integrable f P ∧ ∀ A : Set α, MeasurableSet A → ∫ ω in C ⁻¹' A, f ω ∂P = ∫ ω in C ⁻¹' A, β (C ω) ∂P

/-- `E[f ∣ C] ≤ β(C)` a.s. for `f ≥ 0`, in integrated form (lower Lebesgue integrals). -/
def CondMeanLE {Ω' α : Type*} [MeasurableSpace Ω'] [MeasurableSpace α] (P : Measure Ω') (C : Ω' → α)
    (f : Ω' → ℝ) (β : α → ℝ) : Prop :=
  ∀ A : Set α, MeasurableSet A →
    ∫⁻ ω in C ⁻¹' A, ENNReal.ofReal (f ω) ∂P ≤ ∫⁻ ω in C ⁻¹' A, ENNReal.ofReal (β (C ω)) ∂P

/-- `|E[f ∣ C]| ≤ β(C)` a.s. (with `f` integrable), in integrated form: `|∫_{C ∈ A} f| ≤ ∫_{C ∈ A} β(C)`. -/
def CondAbsMeanLE {Ω' α : Type*} [MeasurableSpace Ω'] [MeasurableSpace α] (P : Measure Ω') (C : Ω' → α)
    (f : Ω' → ℝ) (β : α → ℝ) : Prop :=
  Integrable f P ∧ ∀ A : Set α, MeasurableSet A →
    ENNReal.ofReal |∫ ω in C ⁻¹' A, f ω ∂P| ≤ ∫⁻ ω in C ⁻¹' A, ENNReal.ofReal (β (C ω)) ∂P

/-! ## 11. The worst-case class (§A.7.14) -/

/-- `q_φ ∝ π₀ e^{φ d}` on a finite set. -/
def wcq {E : Type} [Fintype E] (π₀ d : E → ℝ) (φ : ℝ) (x : E) : ℝ :=
  π₀ x * Real.exp (φ * d x) / ∑ y, π₀ y * Real.exp (φ * d y)

/-- **The worst-case class.** A finite set `E`, a probability `π₀ > 0` on `E`, a function `d`, a grid with `T` stages,
and Markov kernels `K_1, …, K_T` with `q_{ξ_t} K_t = q_{ξ_t}`. -/
structure WorstCaseInstance (E : Type) [Fintype E] (T : ℕ) where
  pi0 : E → ℝ
  pi0_pos : ∀ x, 0 < pi0 x
  pi0_sum : ∑ x, pi0 x = 1
  d : E → ℝ
  grid : GridSpace T
  K : ℕ → E → E → ℝ
  K_nonneg : ∀ t x y, 0 ≤ K t x y
  K_row : ∀ t x, ∑ y, K t x y = 1
  K_inv : ∀ t, 1 ≤ t → t ≤ T → ∀ y, ∑ x, wcq pi0 d (gridAt grid t) x * K t x y = wcq pi0 d (gridAt grid t) y

/-- A history of the island of the class: the start population `X_0` and, for each stage `t = 1, …, T`, the ancestors
`A_t` and the moved population `X_t`. -/
abbrev WCHist (E : Type) (T N : ℕ) : Type := (Fin N → E) × (Fin T → (Fin N → Fin N) × (Fin N → E))

/-- The population `X_t` of a history (`X_0` for `t = 0`). -/
def wcPop {E : Type} {T N : ℕ} (h : WCHist E T N) (t : ℕ) : Fin N → E :=
  if t = 0 then h.1 else if h1 : t - 1 < T then (h.2 ⟨t - 1, h1⟩).2 else h.1

/-- The weight `e^{Δ_t d}` of stage `t`. -/
def wcG {E : Type} [Fintype E] {T : ℕ} (inst : WorstCaseInstance E T) (t : ℕ) (x : E) : ℝ :=
  Real.exp ((gridAt inst.grid t - gridAt inst.grid (t - 1)) * inst.d x)

/-- The probability of a history: `N` i.i.d. start draws from `π₀`, then at each stage multinomial resampling with
weights `e^{Δ_t d}` and independent moves by `K_t`. -/
def wcPmf {E : Type} [Fintype E] {T N : ℕ} (inst : WorstCaseInstance E T) (h : WCHist E T N) : ℝ :=
  (∏ i, inst.pi0 (h.1 i)) * ∏ t : Fin T, ∏ i : Fin N,
    (wcG inst (t.1 + 1) (wcPop h t.1 ((h.2 t).1 i)) / ∑ k, wcG inst (t.1 + 1) (wcPop h t.1 k)) *
      inst.K (t.1 + 1) (wcPop h t.1 ((h.2 t).1 i)) ((h.2 t).2 i)

/-- `W = ∏_t N⁻¹ ∑_l e^{Δ_t d(X_{t-1}^l)} / π₀(e^d)` on a history. -/
def wcW {E : Type} [Fintype E] {T N : ℕ} (inst : WorstCaseInstance E T) (h : WCHist E T N) : ℝ :=
  (∏ t : Fin T, (∑ l, wcG inst (t.1 + 1) (wcPop h t.1 l)) / N) / ∑ x, inst.pi0 x * Real.exp (inst.d x)

/-- `E W`. -/
def wcMean {E : Type} [Fintype E] {T : ℕ} (inst : WorstCaseInstance E T) (N : ℕ) : ℝ :=
  ∑ h : WCHist E T N, wcPmf inst h * wcW inst h

/-- `Var W`. -/
def wcVar {E : Type} [Fintype E] {T : ℕ} (inst : WorstCaseInstance E T) (N : ℕ) : ℝ :=
  ∑ h : WCHist E T N, wcPmf inst h * (wcW inst h - wcMean inst N) ^ 2

/-- `P(W ≤ a)`. -/
def wcProbLE {E : Type} [Fintype E] {T : ℕ} (inst : WorstCaseInstance E T) (N : ℕ) (a : ℝ) : ℝ := by
  classical exact ∑ h : WCHist E T N, if wcW inst h ≤ a then wcPmf inst h else 0

/-- `M = max π / π₀ = max_x e^{d(x)} / π₀(e^d)`. -/
def wcM {E : Type} [Fintype E] {T : ℕ} (inst : WorstCaseInstance E T) : ℝ :=
  ⨆ x, Real.exp (inst.d x) / ∑ y, inst.pi0 y * Real.exp (inst.d y)

/-! ## 12. The nine main statements -/

/-- **Theorem 4, Part 1 (unbiased evidence).** `E W_r = E W = 1`, `E[W_r PIP̂_{r,j}] = PIP_j`, `P(a Ẑ > Z) ≤ a`, and
`0 < W_* ≤ M_n` (on every outcome whose stream entries lie in `[0, 1)`, hence almost surely). Any dependence between
the island streams. -/
theorem thm_smc_part1 {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    {R : ℕ} (hR : 1 ≤ R) {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (U : Ω' → Fin R → ℕ → ℝ) (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r) :
    (∀ r, ∫ ω, Wr D ss c (U ω) r ∂P = 1) ∧
    ∫ ω, Wpool D ss c (U ω) ∂P = 1 ∧
    (∀ r j, ∫ ω, Wr D ss c (U ω) r * pipHatR D ss c (U ω) r j ∂P = pipPost D j) ∧
    (∀ a : ℝ, 0 < a → a < 1 → P {ω | Zev D < a * ZhatPool D ss c (U ω)} ≤ ENNReal.ofReal a) ∧
    (∀ ω, StreamInUnit (U ω) →
      (∀ r, 0 < Wr D ss c (U ω) r ∧ Wr D ss c (U ω) r ≤ Mn D ss) ∧
        0 < Wpool D ss c (U ω) ∧ Wpool D ss c (U ω) ≤ Mn D ss) ∧
    (∀ᵐ ω ∂P, (∀ r, 0 < Wr D ss c (U ω) r ∧ Wr D ss c (U ω) r ≤ Mn D ss) ∧
        0 < Wpool D ss c (U ω) ∧ Wpool D ss c (U ω) ≤ Mn D ss) := by
  sorry

/-- **Theorem 4, Part 2 (evidence error).** With `V = (M_n - 1){1 - (1 - 1/N)^T} ≤ (M_n - 1) min{1, T/N}`:
`Var W_r ≤ V`, `Var W ≤ V` (`≤ V/R` for independent islands), three exponential tails for `W_r` (for `W` with `RN` in
place of `N` for independent islands), and `P(W_* ≤ a) ≤ (M_n - 1)/(M_n - a)` with any dependence. -/
theorem thm_smc_part2 {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    {R : ℕ} (hR : 1 ≤ R) {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (U : Ω' → Fin R → ℕ → ℝ) (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r) :
    Vbound (Mn D ss) (calN c) (calT c) ≤ (Mn D ss - 1) * min 1 ((calT c : ℝ) / calN c) ∧
    (∀ r, evariance (fun ω => Wr D ss c (U ω) r) P ≤ ENNReal.ofReal (Vbound (Mn D ss) (calN c) (calT c))) ∧
    evariance (fun ω => Wpool D ss c (U ω)) P ≤ ENNReal.ofReal (Vbound (Mn D ss) (calN c) (calT c)) ∧
    (iIndepFun (fun r ω => U ω r) P →
      evariance (fun ω => Wpool D ss c (U ω)) P ≤ ENNReal.ofReal (Vbound (Mn D ss) (calN c) (calT c) / R)) ∧
    (∀ r, ∀ v : ℝ, 0 < v → P {ω | Mn D ss * v ≤ |Wr D ss c (U ω) r - 1|}
      ≤ ENNReal.ofReal (2 * Real.exp (-(2 * calN c * v ^ 2 / calT c)))) ∧
    (∀ r, ∀ δ : ℝ, 0 < δ → P {ω | 1 + δ ≤ Wr D ss c (U ω) r}
      ≤ ENNReal.ofReal (Real.exp (-(2 * calN c / (calT c * Mn D ss) * (Real.sqrt (1 + δ) - 1) ^ 2)))) ∧
    (∀ r, ∀ a : ℝ, 0 < a → a < 1 → P {ω | Wr D ss c (U ω) r ≤ a}
      ≤ ENNReal.ofReal (Real.exp (-(calN c / (calT c * Mn D ss) * (1 - Real.sqrt a) ^ 2)))) ∧
    (iIndepFun (fun r ω => U ω r) P →
      (∀ v : ℝ, 0 < v → P {ω | Mn D ss * v ≤ |Wpool D ss c (U ω) - 1|}
        ≤ ENNReal.ofReal (2 * Real.exp (-(2 * (R * calN c) * v ^ 2 / calT c)))) ∧
      (∀ δ : ℝ, 0 < δ → P {ω | 1 + δ ≤ Wpool D ss c (U ω)}
        ≤ ENNReal.ofReal (Real.exp (-(2 * (R * calN c) / (calT c * Mn D ss) * (Real.sqrt (1 + δ) - 1) ^ 2)))) ∧
      (∀ a : ℝ, 0 < a → a < 1 → P {ω | Wpool D ss c (U ω) ≤ a}
        ≤ ENNReal.ofReal (Real.exp (-((R * calN c) / (calT c * Mn D ss) * (1 - Real.sqrt a) ^ 2))))) ∧
    (∀ a : ℝ, 0 < a → a < 1 →
      (∀ r, P {ω | Wr D ss c (U ω) r ≤ a} ≤ ENNReal.ofReal ((Mn D ss - 1) / (Mn D ss - a))) ∧
      P {ω | Wpool D ss c (U ω) ≤ a} ≤ ENNReal.ofReal ((Mn D ss - 1) / (Mn D ss - a))) := by
  sorry

/-- **Theorem 4, Part 3 (all estimates at once).** With probability at least `1 - α` all island and pooled errors are
at most `ε_*`; on this event `MPM̂ = MPM` if `ε_* < min_j |PIP_j - 1/2|`; mean-square error at most `E_2` and bias at
most `min{√V/2, √(V E_2)} ≤ 3(T + 1)M_n/N`, for each island and for the pooled estimate. Any dependence. -/
theorem thm_smc_part3 {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    {R : ℕ} (hR : 1 ≤ R) {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (U : Ω' → Fin R → ℕ → ℝ) (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r)
    (α : ℝ) (hα0 : 0 < α) (hα1 : α < 1) :
    P {ω | ¬ AllErrLE D ss c (U ω) (epsStar (Mn D ss) (calT c) (calN c) (ellA R p α))} ≤ ENNReal.ofReal α ∧
    (∀ ω, AllErrLE D ss c (U ω) (epsStar (Mn D ss) (calT c) (calN c) (ellA R p α)) →
      (∀ j, epsStar (Mn D ss) (calT c) (calN c) (ellA R p α) < |pipPost D j - 1 / 2|) →
      mpmHat D ss c (U ω) = mpmPost D) ∧
    (∀ r j, ∫⁻ ω, ENNReal.ofReal ((pipHatR D ss c (U ω) r j - pipPost D j) ^ 2) ∂P
      ≤ ENNReal.ofReal (E2bound (Mn D ss) (calT c) (calN c))) ∧
    (∀ j, ∫⁻ ω, ENNReal.ofReal ((pipHatPool D ss c (U ω) j - pipPost D j) ^ 2) ∂P
      ≤ ENNReal.ofReal (E2bound (Mn D ss) (calT c) (calN c))) ∧
    (∀ r j, Integrable (fun ω => pipHatR D ss c (U ω) r j) P ∧
      |∫ ω, pipHatR D ss c (U ω) r j ∂P - pipPost D j|
        ≤ min (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c)) / 2)
          (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c) * E2bound (Mn D ss) (calT c) (calN c)))) ∧
    (∀ j, Integrable (fun ω => pipHatPool D ss c (U ω) j) P ∧
      |∫ ω, pipHatPool D ss c (U ω) j ∂P - pipPost D j|
        ≤ min (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c)) / 2)
          (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c) * E2bound (Mn D ss) (calT c) (calN c)))) ∧
    min (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c)) / 2)
        (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c) * E2bound (Mn D ss) (calT c) (calN c)))
      ≤ 3 * (calT c + 1) * Mn D ss / calN c := by
  sorry

/-- **Theorem 4, Part 4 (best model).** `P(S not scored) ≤ {1 - π₀(S)}^{N_{π₀}}` (`^{R N_{π₀}} ≤ e^{-R N_{π₀} π(S)/M_n}`
for independent islands); if the `HPM` is scored then `HPM̂ = HPM`; hence the same bounds for `P(HPM̂ ≠ HPM)`. -/
theorem thm_smc_part4 {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    {R : ℕ} (hR : 1 ≤ R) {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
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
  sorry

/-- **Theorem 4, Part 5 (consistency as `N → ∞`).** Fixed data, blocks, grid, `L`, `R`; the run with `N = k + 1`
particles uses the streams `U k`, all on one probability space with any joint law. (a) Almost sure convergence of all
island and pooled errors, and two `O_P(N^{-1/2})` tail bounds; (b) a.s. `HPM̂ = HPM` eventually; (c) if no
`PIP_j = 1/2`, a.s. `MPM̂ = MPM` eventually; (d) `Σ` is a covariance matrix and the island vector converges in
distribution to `𝒩_{p+1}(0, Σ)`, the pooled one to `𝒩_{p+1}(0, Σ/R)` for independent islands. -/
theorem thm_smc_part5 {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (g : GridL)
    {R : ℕ} (hR : 1 ≤ R) {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (U : ℕ → Ω' → Fin R → ℕ → ℝ) (hU : ∀ k r, IsIIDUniformStream P fun ω => U k ω r)
    (Sc : ℕ → Ω' → Finset (Finset (Fin p))) (HPMhat : ℕ → Ω' → Finset (Fin p))
    (hS5 : ∀ k, ScoredSpec D ss (fun _ => (calOf g k)) (U k) (Sc k) (HPMhat k)) :
    -- (a) almost sure convergence
    (∀ᵐ ω ∂P, Tendsto (fun k => Wpool D ss (calOf g k) (U k ω)) atTop (𝓝 1) ∧
      (∀ j, Tendsto (fun k => pipHatPool D ss (calOf g k) (U k ω) j) atTop (𝓝 (pipPost D j))) ∧
      (∀ r, Tendsto (fun k => Wr D ss (calOf g k) (U k ω) r) atTop (𝓝 1)) ∧
      (∀ r j, Tendsto (fun k => pipHatR D ss (calOf g k) (U k ω) r j) atTop (𝓝 (pipPost D j)))) ∧
    -- (a) rate `O_P(N^{-1/2})`
    (∀ x : ℝ, 0 < x → ∀ k : ℕ,
      P {ω | AnyErrGt D ss (calOf g k) (U k ω) (x / Real.sqrt (k + 1))}
        ≤ ENNReal.ofReal (2 * R * (p + 1) * Real.exp (-(2 * x ^ 2 / (Mn D ss ^ 2 * (glT g + 1))))) ∧
      (x ≤ Real.sqrt (k + 1) →
        P {ω | AnyErrGt D ss (calOf g k) (U k ω) (x / Real.sqrt (k + 1))}
          ≤ ENNReal.ofReal (2 * R * (p + 1) * Real.exp (-(x ^ 2 / (4 * (glT g + 1) * Mn D ss)))))) ∧
    -- (b)
    (∀ᵐ ω ∂P, ∀ᶠ k in atTop, HPMhat k ω = hpmPost D) ∧
    -- (c)
    ((∀ j, pipPost D j ≠ 1 / 2) → ∀ᵐ ω ∂P, ∀ᶠ k in atTop, mpmHat D ss (calOf g k) (U k ω) = mpmPost D) ∧
    -- (d)
    (sigmaMat D ss g).PosSemidef ∧
    (∀ r (F : EuclideanSpace ℝ (Fin (p + 1)) →ᵇ ℝ),
      Tendsto (fun k => ∫ ω, F (Vtil D ss (calOf g k) (U k ω) r) ∂P) atTop
        (𝓝 (∫ y, F y ∂(normalLaw (p + 1) (sigmaMat D ss g))))) ∧
    ((∀ k, iIndepFun (fun r ω => U k ω r) P) → ∀ F : EuclideanSpace ℝ (Fin (p + 1)) →ᵇ ℝ,
      Tendsto (fun k => ∫ ω, F (VtilPool D ss (calOf g k) (U k ω)) ∂P) atTop
        (𝓝 (∫ y, F y ∂(normalLaw (p + 1) ((1 / (R : ℝ)) • sigmaMat D ss g))))) := by
  sorry

/-- **Theorem 4, random calibration, Parts 1–4.** The calibration `C = (grid, L, N)` is random and independent of the
final streams; Parts 1–4 hold conditionally on `C`, with `T, N, L` those of `C` (integrated form, §10). -/
theorem thm_smc_random_calib_fixedN {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    {R : ℕ} (hR : 1 ≤ R) {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (C : Ω' → Calib) (hC : Measurable C) (U : Ω' → Fin R → ℕ → ℝ)
    (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r) (hCU : IndepFun C U P)
    (Sc : Ω' → Finset (Finset (Fin p))) (HPMhat : Ω' → Finset (Fin p))
    (hS5 : ScoredSpec D ss C U Sc HPMhat) :
    -- Part 1
    (∀ r, CondMeanEq P C (fun ω => Wr D ss (C ω) (U ω) r) fun _ => 1) ∧
    CondMeanEq P C (fun ω => Wpool D ss (C ω) (U ω)) (fun _ => 1) ∧
    (∀ r j, CondMeanEq P C (fun ω => Wr D ss (C ω) (U ω) r * pipHatR D ss (C ω) (U ω) r j)
      fun _ => pipPost D j) ∧
    (∀ a : ℝ, 0 < a → a < 1 → CondProbLE P C {ω | Zev D < a * ZhatPool D ss (C ω) (U ω)} fun _ => a) ∧
    (∀ ω, StreamInUnit (U ω) →
      (∀ r, 0 < Wr D ss (C ω) (U ω) r ∧ Wr D ss (C ω) (U ω) r ≤ Mn D ss) ∧
        0 < Wpool D ss (C ω) (U ω) ∧ Wpool D ss (C ω) (U ω) ≤ Mn D ss) ∧
    -- Part 2
    (∀ r, CondMeanLE P C (fun ω => (Wr D ss (C ω) (U ω) r - 1) ^ 2)
      fun c => Vbound (Mn D ss) (calN c) (calT c)) ∧
    CondMeanLE P C (fun ω => (Wpool D ss (C ω) (U ω) - 1) ^ 2) (fun c => Vbound (Mn D ss) (calN c) (calT c)) ∧
    (iIndepFun (fun r ω => U ω r) P → CondMeanLE P C (fun ω => (Wpool D ss (C ω) (U ω) - 1) ^ 2)
      fun c => Vbound (Mn D ss) (calN c) (calT c) / R) ∧
    (∀ r, ∀ v : ℝ, 0 < v → CondProbLE P C {ω | Mn D ss * v ≤ |Wr D ss (C ω) (U ω) r - 1|}
      fun c => 2 * Real.exp (-(2 * calN c * v ^ 2 / calT c))) ∧
    (∀ r, ∀ δ : ℝ, 0 < δ → CondProbLE P C {ω | 1 + δ ≤ Wr D ss (C ω) (U ω) r}
      fun c => Real.exp (-(2 * calN c / (calT c * Mn D ss) * (Real.sqrt (1 + δ) - 1) ^ 2))) ∧
    (∀ r, ∀ a : ℝ, 0 < a → a < 1 → CondProbLE P C {ω | Wr D ss (C ω) (U ω) r ≤ a}
      fun c => Real.exp (-(calN c / (calT c * Mn D ss) * (1 - Real.sqrt a) ^ 2))) ∧
    (iIndepFun (fun r ω => U ω r) P →
      (∀ v : ℝ, 0 < v → CondProbLE P C {ω | Mn D ss * v ≤ |Wpool D ss (C ω) (U ω) - 1|}
        fun c => 2 * Real.exp (-(2 * (R * calN c) * v ^ 2 / calT c))) ∧
      (∀ δ : ℝ, 0 < δ → CondProbLE P C {ω | 1 + δ ≤ Wpool D ss (C ω) (U ω)}
        fun c => Real.exp (-(2 * (R * calN c) / (calT c * Mn D ss) * (Real.sqrt (1 + δ) - 1) ^ 2))) ∧
      (∀ a : ℝ, 0 < a → a < 1 → CondProbLE P C {ω | Wpool D ss (C ω) (U ω) ≤ a}
        fun c => Real.exp (-((R * calN c) / (calT c * Mn D ss) * (1 - Real.sqrt a) ^ 2)))) ∧
    (∀ a : ℝ, 0 < a → a < 1 →
      (∀ r, CondProbLE P C {ω | Wr D ss (C ω) (U ω) r ≤ a} fun _ => (Mn D ss - 1) / (Mn D ss - a)) ∧
      CondProbLE P C {ω | Wpool D ss (C ω) (U ω) ≤ a} fun _ => (Mn D ss - 1) / (Mn D ss - a)) ∧
    -- Part 3
    (∀ α : ℝ, 0 < α → α < 1 →
      CondProbLE P C {ω | ¬ AllErrLE D ss (C ω) (U ω) (epsStar (Mn D ss) (calT (C ω)) (calN (C ω)) (ellA R p α))}
        (fun _ => α) ∧
      ∀ ω, AllErrLE D ss (C ω) (U ω) (epsStar (Mn D ss) (calT (C ω)) (calN (C ω)) (ellA R p α)) →
        (∀ j, epsStar (Mn D ss) (calT (C ω)) (calN (C ω)) (ellA R p α) < |pipPost D j - 1 / 2|) →
        mpmHat D ss (C ω) (U ω) = mpmPost D) ∧
    (∀ r j, CondMeanLE P C (fun ω => (pipHatR D ss (C ω) (U ω) r j - pipPost D j) ^ 2)
      fun c => E2bound (Mn D ss) (calT c) (calN c)) ∧
    (∀ j, CondMeanLE P C (fun ω => (pipHatPool D ss (C ω) (U ω) j - pipPost D j) ^ 2)
      fun c => E2bound (Mn D ss) (calT c) (calN c)) ∧
    (∀ r j, CondAbsMeanLE P C (fun ω => pipHatR D ss (C ω) (U ω) r j - pipPost D j)
      fun c => min (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c)) / 2)
        (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c) * E2bound (Mn D ss) (calT c) (calN c)))) ∧
    (∀ j, CondAbsMeanLE P C (fun ω => pipHatPool D ss (C ω) (U ω) j - pipPost D j)
      fun c => min (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c)) / 2)
        (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c) * E2bound (Mn D ss) (calT c) (calN c)))) ∧
    (∀ r j, CondAbsMeanLE P C (fun ω => pipHatR D ss (C ω) (U ω) r j - pipPost D j)
      fun c => 3 * (calT c + 1) * Mn D ss / calN c) ∧
    (∀ j, CondAbsMeanLE P C (fun ω => pipHatPool D ss (C ω) (U ω) j - pipPost D j)
      fun c => 3 * (calT c + 1) * Mn D ss / calN c) ∧
    -- Part 4
    (∀ S ∈ Omega D, CondProbLE P C {ω | S ∉ Sc ω} fun c => (1 - pi0 D ss S) ^ Npi0 c) ∧
    (iIndepFun (fun r ω => U ω r) P → ∀ S ∈ Omega D,
      CondProbLE P C {ω | S ∉ Sc ω} fun c => (1 - pi0 D ss S) ^ (R * Npi0 c)) ∧
    (∀ ω, hpmPost D ∈ Sc ω → HPMhat ω = hpmPost D) ∧
    CondProbLE P C {ω | HPMhat ω ≠ hpmPost D} (fun c => (1 - pi0 D ss (hpmPost D)) ^ Npi0 c) ∧
    (iIndepFun (fun r ω => U ω r) P →
      CondProbLE P C {ω | HPMhat ω ≠ hpmPost D} fun c => (1 - pi0 D ss (hpmPost D)) ^ (R * Npi0 c)) := by
  sorry

/-- **Theorem 4, random calibration, Part 5.** `N = k + 1` is a deterministic index; the grid and `L` (`G`) are random,
the same for every `N`, and independent of the final streams `U k` of each run. Then (a)–(c) hold almost surely, the
two tail bounds of (a) hold conditionally on `G`, and in (d) the conditional law `Q_N^{G}` (§A.7.12 (d)) of the island
vector (of the pooled vector, for independent islands) converges to `𝒩_{p+1}(0, Σ(G))` (`𝒩_{p+1}(0, Σ(G)/R)`) at every
value of the grid and `L`. -/
theorem thm_smc_random_calib_asymp {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    {R : ℕ} (hR : 1 ≤ R) {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (G : Ω' → GridL) (hG : Measurable G) (U : ℕ → Ω' → Fin R → ℕ → ℝ)
    (hU : ∀ k r, IsIIDUniformStream P fun ω => U k ω r) (hGU : ∀ k, IndepFun G (U k) P)
    (Sc : ℕ → Ω' → Finset (Finset (Fin p))) (HPMhat : ℕ → Ω' → Finset (Fin p))
    (hS5 : ∀ k, ScoredSpec D ss (fun ω => (calOf (G ω) k)) (U k) (Sc k) (HPMhat k)) :
    -- (a)
    (∀ᵐ ω ∂P, Tendsto (fun k => Wpool D ss (calOf (G ω) k) (U k ω)) atTop (𝓝 1) ∧
      (∀ j, Tendsto (fun k => pipHatPool D ss (calOf (G ω) k) (U k ω) j) atTop (𝓝 (pipPost D j))) ∧
      (∀ r, Tendsto (fun k => Wr D ss (calOf (G ω) k) (U k ω) r) atTop (𝓝 1)) ∧
      (∀ r j, Tendsto (fun k => pipHatR D ss (calOf (G ω) k) (U k ω) r j) atTop (𝓝 (pipPost D j)))) ∧
    (∀ x : ℝ, 0 < x → ∀ k : ℕ,
      CondProbLE P G {ω | AnyErrGt D ss (calOf (G ω) k) (U k ω) (x / Real.sqrt (k + 1))}
        (fun g => 2 * R * (p + 1) * Real.exp (-(2 * x ^ 2 / (Mn D ss ^ 2 * (glT g + 1))))) ∧
      (x ≤ Real.sqrt (k + 1) →
        CondProbLE P G {ω | AnyErrGt D ss (calOf (G ω) k) (U k ω) (x / Real.sqrt (k + 1))}
          fun g => 2 * R * (p + 1) * Real.exp (-(x ^ 2 / (4 * (glT g + 1) * Mn D ss))))) ∧
    -- (b)
    (∀ᵐ ω ∂P, ∀ᶠ k in atTop, HPMhat k ω = hpmPost D) ∧
    -- (c)
    ((∀ j, pipPost D j ≠ 1 / 2) →
      ∀ᵐ ω ∂P, ∀ᶠ k in atTop, mpmHat D ss (calOf (G ω) k) (U k ω) = mpmPost D) ∧
    -- (d) island vectors
    (∀ r : Fin R,
      (∀ k (E : Set (EuclideanSpace ℝ (Fin (p + 1)))), MeasurableSet E →
        Measurable fun g : GridL => condLawIsland D ss (P.map (U k)) r (calOf g k) E) ∧
      (∀ k (E : Set (EuclideanSpace ℝ (Fin (p + 1)))) (A : Set GridL), MeasurableSet E → MeasurableSet A →
        P ({ω | Vtil D ss (calOf (G ω) k) (U k ω) r ∈ E} ∩ G ⁻¹' A)
          = ∫⁻ ω in G ⁻¹' A, condLawIsland D ss (P.map (U k)) r (calOf (G ω) k) E ∂P) ∧
      (∀ (g : GridL) (F : EuclideanSpace ℝ (Fin (p + 1)) →ᵇ ℝ),
        Tendsto (fun k => ∫ y, F y ∂(condLawIsland D ss (P.map (U k)) r (calOf g k))) atTop
          (𝓝 (∫ y, F y ∂(normalLaw (p + 1) (sigmaMat D ss g)))))) ∧
    -- (d) pooled vector, independent islands
    ((∀ k, iIndepFun (fun r ω => U k ω r) P) →
      (∀ k (E : Set (EuclideanSpace ℝ (Fin (p + 1)))), MeasurableSet E →
        Measurable fun g : GridL => condLawPool D ss (P.map (U k)) (calOf g k) E) ∧
      (∀ k (E : Set (EuclideanSpace ℝ (Fin (p + 1)))) (A : Set GridL), MeasurableSet E → MeasurableSet A →
        P ({ω | VtilPool D ss (calOf (G ω) k) (U k ω) ∈ E} ∩ G ⁻¹' A)
          = ∫⁻ ω in G ⁻¹' A, condLawPool D ss (P.map (U k)) (calOf (G ω) k) E ∂P) ∧
      (∀ (g : GridL) (F : EuclideanSpace ℝ (Fin (p + 1)) →ᵇ ℝ),
        Tendsto (fun k => ∫ y, F y ∂(condLawPool D ss (P.map (U k)) (calOf g k))) atTop
          (𝓝 (∫ y, F y ∂(normalLaw (p + 1) ((1 / (R : ℝ)) • sigmaMat D ss g)))))) := by
  sorry

/-- **Theorem 4, guarded delivery.** With `C` the completion event of the guarded ideal call (S6): every error event at
fixed `N`, defined from the delivered outputs, has joint probability with `C` at most the probability of the same event
for the uninterrupted run (so every bound of Parts 1–4 and of Part 5(a) at fixed `N` bounds it); and, with delivered
quantities counted as zero off `C`, `E[1_C W_*] ≤ 1`, `E[1_C W_r PIP̂_{r,j}] ≤ PIP_j`, `E[1_C (W_* - 1)²] ≤ V`
(`V/R` for the pooled estimate with independent islands). Nothing is claimed conditionally on `C`. -/
theorem thm_smc_guarded {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    {R : ℕ} (hR : 1 ≤ R) {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (U : Ω' → Fin R → ℕ → ℝ) (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r)
    (HPMhat : Ω' → Finset (Fin p)) (Cev : Set Ω') (ZhatG : Ω' → Fin R → ℝ) (pipG : Ω' → Fin R → Fin p → ℝ)
    (hpmG : Ω' → Finset (Fin p)) (hS6 : GuardedSpec D ss c U HPMhat Cev ZhatG pipG hpmG) :
    (∀ Φ : (Fin R → ℝ) → (Fin R → Fin p → ℝ) → Finset (Fin p) → Prop,
      P {ω | ω ∈ Cev ∧ Φ (ZhatG ω) (pipG ω) (hpmG ω)}
        ≤ P {ω | Φ (fun r => (islandRun D ss c (U ω r)).Zhat) (fun r j => pipHatR D ss c (U ω) r j) (HPMhat ω)}) ∧
    (∀ r, ∫⁻ ω in Cev, ENNReal.ofReal (ZhatG ω r / Zev D) ∂P ≤ 1) ∧
    ∫⁻ ω in Cev, ENNReal.ofReal ((∑ r, ZhatG ω r) / R / Zev D) ∂P ≤ 1 ∧
    (∀ r j, ∫⁻ ω in Cev, ENNReal.ofReal (ZhatG ω r / Zev D * pipG ω r j) ∂P ≤ ENNReal.ofReal (pipPost D j)) ∧
    (∀ r, ∫⁻ ω in Cev, ENNReal.ofReal ((ZhatG ω r / Zev D - 1) ^ 2) ∂P
      ≤ ENNReal.ofReal (Vbound (Mn D ss) (calN c) (calT c))) ∧
    ∫⁻ ω in Cev, ENNReal.ofReal (((∑ r, ZhatG ω r) / R / Zev D - 1) ^ 2) ∂P
      ≤ ENNReal.ofReal (Vbound (Mn D ss) (calN c) (calT c)) ∧
    (iIndepFun (fun r ω => U ω r) P →
      ∫⁻ ω in Cev, ENNReal.ofReal (((∑ r, ZhatG ω r) / R / Zev D - 1) ^ 2) ∂P
        ≤ ENNReal.ofReal (Vbound (Mn D ss) (calN c) (calT c) / R)) := by
  sorry

/-- **Theorem 4, worst case.** Over finite targets with arbitrary invariant moves (`WorstCaseInstance`): `E W = 1` and
`Var W ≤ V` throughout the class, and `V` cannot be improved for given `M ≥ 1`, `N`, `T`; at `T = 1` there are positive
weights with the given `M` for which `P(W ≤ a) ≥ 1 - N(1 - a)/(M - a)` (so `P(W ≤ a) ≥ 1/2` when
`N ≤ (M - a)/{2(1 - a)}`: `N` of order `M` is needed); and `N ≥ 4(T + 1)M ℓ / s²` gives `ε_B ≤ s` (Part 3: `N` of
order `(T + 1) M ℓ` is enough). -/
theorem thm_smc_worst_case :
    (∀ (E : Type) [Fintype E] (T : ℕ) (inst : WorstCaseInstance E T) (N : ℕ), 1 ≤ N →
      wcMean inst N = 1 ∧ wcVar inst N ≤ Vbound (wcM inst) N T) ∧
    (∀ (T N : ℕ), 1 ≤ T → 1 ≤ N → ∀ M : ℝ, 1 ≤ M → ∀ ε : ℝ, 0 < ε →
      ∃ inst : WorstCaseInstance (Fin 2) T, wcM inst = M ∧ Vbound M N T - ε < wcVar inst N) ∧
    (∀ N : ℕ, 1 ≤ N → ∀ M a : ℝ, 1 ≤ M → 0 < a → a < 1 →
      ∃ inst : WorstCaseInstance (Fin 2) 1, wcM inst = M ∧
        1 - N * (1 - a) / (M - a) ≤ wcProbLE inst N a ∧
        ((N : ℝ) ≤ (M - a) / (2 * (1 - a)) → 1 / 2 ≤ wcProbLE inst N a)) ∧
    (∀ (M : ℝ) (T N R p : ℕ) (α s : ℝ), 1 ≤ M → 0 < α → α < 1 → 1 ≤ R → 0 < s → s ≤ 1 → 1 ≤ N →
      4 * (T + 1) * M * ellA R p α / s ^ 2 ≤ N → epsB M T N (ellA R p α) ≤ s) := by
  sorry

end SmcBvs
