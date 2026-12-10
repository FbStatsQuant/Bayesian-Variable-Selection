# Wave 4 assembly map: Theorem 4 (`thm:smc`), the 9 bodies of `Proof.lean`

> **Note (2026-12-09 post-freeze trim).** The concrete FK layer exists once (`Structure`), so `KernelInvHyp`, `kernelInv123`/`kernelInv5` and `flow123_eq`/`flow5_eq` (GAP-6) named below no longer exist: the bridges take `Structure.KernelStepHyp` and `GlueKernel` keeps only `kernelStepHyp`. See `Lean/tasks/TRIM/STATUS.md`.

Sources read: `Proof.lean`, `Statement.lean`, `PLAN.md`, `STATUS.md`, `SORRY_LIST.md`, the integrated cores in the checkout
(`AbstractFeynmanKac`, `ListCatCore`, `ReversibilityCore`, `Positive`, `Invariance`, `WorstCase`, `RandomCalibCore`), and
the seven w3 modules in `scratchpad/w3_all/`. The map relies on the **public statements** of the w3 modules exactly as
they are in those files. Re-check it if any of those statements changes during compile-fixing.

Abbreviations. `P123` = `SmcBvs.Thm4.Part123Bridge`, `P5` = `SmcBvs.Thm4.Part5Bridge`, `STR` = `SmcBvs.Thm4.Structure`,
`SM` = `SmcBvs.Thm4.StreamMachine`, `INV` = `SmcBvs.Thm4.Invariance`, `RGB` = `SmcBvs.Thm4.RandomGuardBridge`,
`RC` = `SmcBvs.Thm4.RevCore` (ReversibilityCore), `LCC` = `SmcBvs.Thm4.ListCatCore`, `AFK` = `SmcBvs.Thm4.AbstractFK`.
`GAP-n` refers to §2. "Canonical space" means `(Fin R → ℕ → ℝ, P.map U)` with the identity streams `fun u => u`.

**Summary.** Every clause of all 9 statements has a bridge lemma whose conclusion matches it **verbatim**, with one
exception: `thm_smc_worst_case` is already proved in full. No statement clause is left without a module. The remaining
work is all glue: discharging bridge hypotheses that no module provides. The single substantive missing piece is
**GAP-3**, the law of the backward sampler at the level of stream traces (Lemma 0 as a `StreamStep`). Every theorem
except the worst case depends on it.

---

## 1. Per-theorem assembly map

### 1.1 `thm_smc_part1` (Proof.lean l.20–33)

| Clause (lines) | Delivered by | Extra hypotheses → discharged by |
|---|---|---|
| all 6 conjuncts: `E W_r = 1` (l.23), `E W = 1` (l.24), `E[W_r PIP̂] = PIP` (l.25–26), Markov (l.27), pointwise `0<W≤M_n` (l.28–30), a.s. version (l.31–32) | `P123.part1_of_fk_run D hD ss c hR P hP U hU H`, conclusion identical | `H : P123.ConcreteRunHyp D hD ss c P U hK` → **GAP-7** `concreteRunHyp`. Implicit `hK : P123.KernelInvHyp D ss c.1` → **GAP-5** `kernelInv123` |

### 1.2 `thm_smc_part2` (l.38–62)

| Clause | Delivered by | Extra hypotheses |
|---|---|---|
| all 9 conjuncts (l.41, 42, 43, 44–45, 46–47, 48–49, 50–51, 52–58, 59–61) | `P123.part2_of_fk_run`, conclusion identical | `H` → GAP-7 (same as Part 1). The independence transfer uses `H.measurable_evidence`, which is filled by `SM.measurable_evidence_section D ss c` (no hypotheses) |

### 1.3 `thm_smc_part3` (l.67–90)

| Clause | Delivered by | Extra hypotheses |
|---|---|---|
| all 7 conjuncts (l.71, 72–74, 75–76, 77–78, 79–82, 83–86, 87–89) | `P123.part3_of_fk_run … H α hα0 hα1`, conclusion identical | `H` → GAP-7 |

### 1.4 `thm_smc_part4` (l.94–107)

| Clause | Delivered by | Extra hypotheses |
|---|---|---|
| all 5 conjuncts (l.99, 100–102, 103, 104, 105–106) | `SM.thm_smc_part4_of_backward D hD ss hB c hR P hP U hU Sc HPMhat hS5`, conclusion identical | `hB : SM.BackwardLawHyp.{w} D ss` with `Ω' : Type w` → **GAP-4** `backwardLawHyp` (needs GAP-1, 2, 3). The universe of `hB` must equal that of `Ω'`, so GAP-4 must be universe-polymorphic |

Question (e): Part 4 is covered by **StreamMachine** (compulsory scoring `B_S^r`, `island_draws_miss_le`, plus
`Positive.hpmPost_eq_of_mem_scored` and `Positive.piPost_le_Mn_mul_pi0`).

### 1.5 `thm_smc_part5` (l.114–143)

| Clause | Delivered by | Extra hypotheses |
|---|---|---|
| (a) rates, two bounds (l.125–130) | `P123.part5a_rates_of_fk_run D hD ss g hR P hP U hU (H := fun k => concreteRunHyp … (calOf g k) …)`, conclusion identical | `H : ∀ k, P123.ConcreteRunHyp D hD ss (calOf g k) P (U k) hK` with one `hK : P123.KernelInvHyp D ss g` → GAP-7 + GAP-5. Relies on `(calOf g k).1 ≡ g` (defeq by `Prod.fst` on the literal pair) |
| (a) a.s. convergence (l.120–123), (b) (l.132), (c) (l.134) | `RGB.part5_abc_of_fixedN D hD ss g hR P hP U HPMhat hrate hhpm`, conclusion = (a.s., b, c) | `hrate` = `fun x hx k => (rates x hx k).1`, using the row above. `hhpm k` = `(thm_smc_part4 D hD ss (calOf g k) hR P hP (U k) (hU k) (Sc k) (HPMhat k) (hS5 k)).2.2.2.1`. Both are available, with no gap beyond GAP-7 |
| (d) `Σ ⪰ 0` (l.136), island CLT (l.137–139), pooled CLT (l.140–142) | `P5.part5d_of_runs D hD ss g hK5 hR P hP U hU I hW hE hmV`, conclusion = the three clauses verbatim | `hK5 : P5.KernelInvHyp D ss g` → GAP-5 `kernelInv5`. `I : Fin R → ∀ k, (P5.concreteDynamics …).flow.Run (k+1) (glT g) Ω' P` → GAP-7 `runs5`. `hW`, `hE` (a.e. agreement) → GAP-7 `runs5_W`, `runs5_E`. `hmV k r : Measurable fun s => Vtil D ss (calOf g k) (fun _ => s) r` → **`SM.measurable_Vtil_section D ss (calOf g k) r`** (exact) |

Question (f): Part 5(b)–(c) are covered by **RGB.part5_abc_of_fixedN**, which uses `RandomCalibCore` Borel–Cantelli
(`ae_eventually_not_of_geom_tail`, `limits_of_rate`, `mpm_eventually_eq_of_tendsto`). The `O_P` rates come from
**P123.part5a_rates_of_fk_run**.

### 1.6 `thm_smc_random_calib_fixedN` (l.147–213)

All four blocks (Part 1 l.154–161, Part 2 l.163–183, Part 3 l.185–204, Part 4 l.206–212) come from
`RGB.random_calib_fixedN_of_fixed`, whose conclusion matches verbatim.

| Hypothesis of `random_calib_fixedN_of_fixed` | Discharged by |
|---|---|
| `hmU : Measurable U` | `P5.measurable_streams hU` |
| `hWr`, `hWp`, `hPr`, `hPp` (joint measurability on `Calib × streams`) | `SM.measurable_Wr`, `SM.measurable_Wpool`, `SM.measurable_pipHatR`, `SM.measurable_pipHatPool` (exact, no hypotheses) |
| `hmiss : ∀ r, ∀ S ∈ Omega D, MeasurableSet {z \| ∀ S' ∈ (islandRun …).draws, S' ≠ S}` | `fun r S _ => SM.measurable_draws_miss D ss r S` (exact) |
| `hboundR`, `hboundP` (`∃ K, … StreamInUnit u → \|pipHat\| ≤ K`) | **GAP-9**, from `SM.pipHatR_mem_Icc_of_streamInUnit` and `SM.pipHatPool_mem_Icc_of_streamInUnit` with `K = 1` |
| `h1 : ∀ c, FixedPart1 D ss c (P.map U)`, `h2`, `h3` | `thm_smc_part1/2/3` instantiated on the canonical space: `Ω' := Fin R → ℕ → ℝ`, `P := P.map U`, `U := fun u => u`. Needs `IsProbabilityMeasure (P.map U)` and `∀ r, IsIIDUniformStream (P.map U) (fun u => u r)` → **GAP-8**. The `FixedPartk` defs equal the Part statements up to β-reduction, so `exact` should close them (unfold the def if needed) |
| `hdraw : ∀ c r, ∀ S ∈ Omega D, (P.map U) {u \| ∀ S' ∈ (islandRun D ss c (u r)).draws, S' ≠ S} ≤ …` | `SM.island_draws_miss_le D hD ss (backwardLawHyp.{0} D hD ss) c (P.map U) (fun u => u r) (GAP-8) S hS`, same set syntactically. Needs GAP-4 at universe 0 |

### 1.7 `thm_smc_random_calib_asymp` (l.220–262)

All clauses ((a) l.227–230, rates l.231–236, (b) l.238, (c) l.240–241, (d) island l.243–251, (d) pooled l.253–261) come
from `RGB.random_calib_asymp_of_fixed`, whose conclusion matches verbatim. This includes the measurability of
`g ↦ Q_N^g(E)` and the disintegration identity.

| Hypothesis | Discharged by |
|---|---|
| `hmU k` | `P5.measurable_streams (hU k)` |
| `hWr`, `hWp`, `hPr`, `hPp`, `hVr`, `hVp` (on `GridL × streams`) | `SM.measurable_Wr_grid`, `…Wpool_grid`, `…pipHatR_grid`, `…pipHatPool_grid`, `…Vtil_grid`, `…VtilPool_grid` (exact) |
| `hmiss k : MeasurableSet {z \| hpmPost D ∉ (islandRun D ss (calOf z.1 k) (z.2 ⟨0,_⟩)).draws}` | **GAP-9**: `SM.measurable_draws_miss_grid D ss k ⟨0,_⟩ (hpmPost D)` plus a set extensionality (`(∀ a ∈ l, a ≠ S) ↔ S ∉ l`) |
| `hrate : ∀ g, ∀ x>0, ∀ k, (P.map (U k)) {u \| AnyErrGt …} ≤ … ∧ …` (on the canonical space of each `k`) | **GAP-9 `canonical_rates`**: apply `P123.part5a_rates_of_fk_run` with `Ω' := Fin R → ℕ → ℝ`, `P := P.map (U k₀)`, `U' := fun _ u => u`, `H := fun k => concreteRunHyp …` (GAP-7, GAP-8), then specialise at `k = k₀` |
| `hdraw : ∀ g k, (P.map (U k)) {u \| hpmPost D ∉ (islandRun …(u ⟨0,_⟩)).draws} ≤ …` | **GAP-9**: `SM.island_draws_miss_le` on the canonical space (GAP-4 at universe 0, GAP-8), plus the same set extensionality |
| `hclt : ∀ r g F, Tendsto … condLawIsland …` | `(P5.random_calib_part5d_clt D hD ss hR P hP U hU (fun g => kernelInv5 D hD ss g) (fun g => runs5 … g …) runs5_W runs5_E hmV hmVu hmP).1`. Here `hmV` = `SM.measurable_Vtil_section`, and `hmVu`/`hmP` (fixed `c`, on `Fin R → ℕ → ℝ`) → **GAP-9** (`SM.measurable_Vtil_grid`/`…VtilPool_grid` composed with `fun u => (g,u)`) |
| `hcltPool : (∀ k, iIndepFun (fun r u => u r) (P.map (U k))) → …` | `(that).2 (fun k => iIndepFun_of_coords_map (hmU k) (hi k))`. The independence runs in the opposite direction here: see red flag R3 and **GAP-8** |

### 1.8 `thm_smc_guarded` (l.270–299)

| Clause | Delivered by | Extra hypotheses |
|---|---|---|
| all conjuncts: Φ-inclusion (l.278–281), non-scoring (l.282–285), HPM (l.286–288), truncated moments (l.289–298) | `RGB.guarded_of_parts124 … hS6 hmean hrange hvar hscore`, conclusion identical | `hmean` = first 3 conjuncts of `thm_smc_part1`; `hrange` = its 6th conjunct; `hvar` = conjuncts 2–4 of `thm_smc_part2`; `hscore` = all of `thm_smc_part4`. No gap: the body is just projections |

### 1.9 `thm_smc_worst_case` (l.307–326)

| Clause | Delivered by |
|---|---|
| all 6 conjuncts | `Thm4.WorstCase.thm_smc_worst_case_proof` (`WorstCase.lean` l.1307), statement identical. Body: `:= Thm4.WorstCase.thm_smc_worst_case_proof` |

### 1.10 Answers to (a)–(d), (g) in short

* **(a) Abstract run from `islandRun`.** `STR.islandFlowRun D hD ss H c hK P U hu r :
  (STR.concreteDynamics D hD ss c.1 hK).flow.Run (calN c) (calT c) Ω P` is Lemma 2 (P1–P3) in exactly the
  `AFK.Flow.Run` shape the bridges consume. It is built by `runOfAtoms` from the filtration generated by the
  populations, with `particles := islandParticles D ss c (U ω r)` by `rfl`. Agreement:
  * `STR.islandFlowRun_evidence`: `W(particles ω) = Wr D ss c (U ω) r` under `StreamInUnit (U ω)`. This is exactly the
    `P123.ConcreteRunHyp.evidence` field, and the a.e. form `P5 hW` follows via `SM.ae_streamInUnit`.
  * `STR.islandFlowRun_estimate`: `estimate run (hRec …) ω = pipHatR …` for **every** ω, which fills `inclusion`.
    `AFK.Dynamics.estimate` unfolds (`AbstractFeynmanKac.lean` l.2484) to
    `empirical (I.particles ω T) (terminalTest h)`, which is the `P5 hE` form; `T = calT (calOf g k) ≡ glT g`.
  * N/T indices: `calN (calOf g k) ≡ k+1` and `calT (calOf g k) ≡ glT g`, both by projection reduction.

  It takes two hypotheses: `H : STR.DrawBackwardHyp.{w} D ss` (**GAP-4**, the real gap) and
  `hK : STR.KernelStepHyp D ss c.1` (**GAP-5**, routine). The only mismatch is the **constant**: `STR.concreteDynamics`
  versus `P123.concreteDynamics` versus `P5.concreteDynamics` (see R2 / GAP-6).
* **(b) `KernelInvHyp`.** There are **two copies with identical fields**: `P123.KernelInvHyp` and `P5.KernelInvHyp`. They
  are distinct structures; the P5 docstring says "the same hypothesis". There is also a strict superset,
  `STR.KernelStepHyp`, with six extra step-level fields. All fields are supplied by `INV` (table in GAP-5); the
  projections to the two `KernelInvHyp`s are anonymous constructors.
* **(c) Measurability (Lemma 12).** Fully covered by `SM`, with no hypotheses: `measurable_Wr/Wpool/pipHatR/pipHatPool`
  (on `Calib × streams`), the `_grid` versions (on `GridL × streams`), `measurable_Vtil_grid`,
  `measurable_VtilPool_grid`, `measurable_Vtil_section`, `measurable_evidence_section`, `measurable_draws_miss(_grid)`.
  Two fixed-`c` forms (`hmVu`, `hmP`) need a one-line composition (GAP-9). Measurability of the run history is internal
  to STR (`island_history_measurable`).
* **(d) RGB interface.** `guarded_of_parts124` and `part5_abc_of_fixedN` take Parts 1/2/4 and the Part 5 rate **on the
  same space**, so they plug in directly. `random_calib_fixedN_of_fixed` and `random_calib_asymp_of_fixed` need the
  fixed-calibration facts **on the canonical space** `P.map U` (`FixedPart1/2/3`, `hrate`, `hdraw`). These come from
  the main theorems (or bridges) instantiated at `Ω' := Fin R → ℕ → ℝ`, which requires GAP-8. They also need the
  pooled-CLT independence pulled back (R3).
* **(g) Duplicates and clashes.** See R2 and R6–R7. There is **no hard name clash**: every w3 module lives in its own
  `SmcBvs.Thm4.<X>` namespace, so all of them can be imported into `Proof.lean` together. Ambiguity arises only if
  `Proof.lean` (namespace `SmcBvs`) **opens** more than one of them. Use qualified names
  (`Thm4.Part123Bridge.part1_of_fk_run`, …).

---

## 2. Gap list

`w` is a universe variable. Every GAP-3/4 object must be universe-polymorphic, because it is used at
`Type u` (the `Ω'` of the theorem) and at `Type 0` (the canonical space).

| # | Proposed name(s) | Difficulty | LOC |
|---|---|---|---|
| GAP-1 | `drawBackward_mem_Omega` | routine | 70–90 |
| GAP-2 | `drawBackwardStep` (+ `drawBlockSizesStep`, `drawSubsetsStep`) | moderate | 100–140 |
| GAP-3 | `drawBackward_answerMass` (Lemma 0 at trace level) | **hard** | 250–350 |
| GAP-4 | `drawBackwardHyp`, `backwardLawHyp` | routine | 30–40 |
| GAP-5 | `kernelStepHyp`, `kernelInv123`, `kernelInv5` | routine | 60–80 |
| GAP-6 | `flow123_eq`, `flow5_eq` (defeq probes / transport) | routine if `rfl`, else moderate | 10 / ≤120 |
| GAP-7 | `concreteRunHyp`, `runs5`, `runs5_W`, `runs5_E` | moderate | 80–120 |
| GAP-8 | canonical-space transport (`isProbabilityMeasure_map_streams`, `isIIDUniformStream_map_coord`, `iIndepFun_coords_map`, `iIndepFun_of_coords_map`) | moderate | 80–110 |
| GAP-9 | small adaptors (`hmiss`/`hdraw` set ext, `measurable_Vtil_fixed`, `measurable_VtilPool_fixed`, `pipHat*_abs_le_one`, `canonical_rates`) | routine | 60–90 |
| Bodies | 9 bodies in `Proof.lean` | routine | 250–320 |

**Totals.** 9 gaps: 1 hard, 3 moderate (GAP-2, 7, 8), 5 routine (GAP-1, 4, 5, 6, 9). Glue ≈ 750–1,050 LOC, plus
bodies ≈ 300. **Grand total ≈ 1,050–1,350 LOC (point estimate ~1,200).**

### GAP-1 `drawBackward_mem_Omega` (routine)
```lean
theorem drawBackward_mem_Omega {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (u : ℕ → ℝ) (idx : ℕ) : (drawBackward D ss u idx).1 ∈ Omega D
```
* Why it is true for **every** `u`: `catDraw` always returns an index `< length`. Each case:
  * size: `k ≤ Kc D` because the outcomes are `range (Kc D + 1)`;
  * block sizes: `j ≤ min (blockN ss b).card s`, so `∑_b js b ≤ k`;
  * subsets: `card ≤ js b`, or `∅`.

  Hence `card S ≤ Kc D`, so `S ∈ Omega D` by `INV.mem_Omega_iff`.
* If that is awkward, a version under `∀ i, u i ∈ Ico 0 1` is enough for both consumers (`STR.DrawBackwardHyp.support`,
  `SM.BackwardLawHyp.drawBackward_mem_Omega`).
* Paper: Lemma `A6:lem0` (l.40–52); `Ω`-support in "Consequences of (M2)" (l.120–137).
* Build from: `LCC.catIndex_lt`, `SM`'s `catDraw = LCC.catDraw` bridge (`SM` l.883), `INV.mem_Omega_iff`,
  `INV.Kc_le_p`.

### GAP-2 `drawBackwardStep` (moderate)
```lean
noncomputable def drawBlockSizesStep.{w} {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) :
    ∀ b s, LCC.StreamStep.{w} (fun u i => drawBlockSizes D ss u b s i)
noncomputable def drawSubsetsStep.{w} {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (js : ℕ → ℕ) :
    ∀ bs : List ℕ, LCC.StreamStep.{w} (fun u i => drawSubsets D ss u js bs i)
noncomputable def drawBackwardStep.{w} {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) :
    LCC.StreamStep.{w} (drawBackward D ss)
```
* Build by recursion from `STR.categoricalStep` (total: valid table → `LCC.catStep`, otherwise interval step),
  `LCC.StreamStep.bind` and `.map`.
* Transport along the funext identity between each `Statement` recursion and the corresponding `LCC.bind`, using the
  `simpa only [...] using h` pattern of `STR.stagePrefix_streamStep`.
* Paper: (M2)/(M3) reading l.85–137; Lemma 1(a)–(c) l.201–250 (finite stopped traces).

### GAP-3 `drawBackward_answerMass` — Lemma 0 at trace level (**hard**)
```lean
theorem drawBackward_answerMass.{w} {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (S : Finset (Fin p)) :
    STR.answerMass (drawBackwardStep.{w} D ss) S = ENNReal.ofReal (pi0 D ss S)
```
* Proof route:
  * expand `answerMass` with `STR.traceMean_bind`, `STR.traceMean_map` and `STR.categorical_mean`;
  * on branches of positive mass the tables are valid (nonneg, sum 1, nonempty), by `INV.lem0_denominators`,
    `INV.FTable_pos_iff`, `INV.eBlock_pos`, `RC.reach_j`;
  * on zero-mass branches the interval step's contribution is multiplied by 0 (needs a small
    "`traceMean` ignores zero-mass prefixes" lemma);
  * identify the remaining sum with `RC.ModelSpec.samplerLaw (INV.toModelSpec D hD ss) S`. This needs a bijection
    between positive-mass traces and `RC.ModelSpec.Outcome` triples (`Fin (K+1) × (Fin J → Fin (K+1)) × (Fin J →
    Finset)`), and the `Statement → RC` table equalities `INV.FTable_eq_rev`, `INV.eBlock_eq`, `INV.D0_eq`,
    `INV.blockN_eq`;
  * conclude with `INV.lem0_samplerLaw` for `S ∈ Ω`, and `pi0 = 0` / no valid outcome for `S ∉ Ω`.
* Paper: Lemma `A6:lem0` statement l.40–52, proof l.174–193; it composes with Lemma 1 (l.201–250).
* Risk: the ℕ-indexed, count-down `Function.update` encoding of `drawBlockSizes` against `RC.remSize`/`RC.jStep` is the
  fiddly part. Brief the prover with `RC` l.452–520 (outcome space) and `INV` l.100–255 (table bridges).
* The `SM.BackwardLawHyp.mass` form `∑ t, if answer t = S then mass t else 0` equals `answerMass` by unfolding
  `traceMean`. That is a 3-line lemma.

### GAP-4 hypothesis packaging (routine)
```lean
noncomputable def drawBackwardHyp.{w} {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) :
    STR.DrawBackwardHyp.{w} D ss where
  step := drawBackwardStep D ss
  law := drawBackward_answerMass D hD ss
  support := fun u _ idx => drawBackward_mem_Omega D hD ss u idx
  size_denom := INV.D0_pos D hD ss
  block_denom := fun b k hk hb => (INV.FTable_pos_iff D hD ss b k hk).mpr hb
  subset_denom := fun b _ j hj => INV.eBlock_pos D hD ss b j hj
noncomputable def backwardLawHyp.{w} … : SM.BackwardLawHyp.{w} D ss   -- same step; mass via the unfolding lemma
```
Both are `def`s, not `theorem`s, because the structures are `Type`-valued. Paper: same as GAP-3.

### GAP-5 kernel hypotheses (routine)
```lean
theorem kernelStepHyp {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (g : GridL) :
    STR.KernelStepHyp D ss g
theorem kernelInv123 … : P123.KernelInvHyp D ss g      -- ⟨support, nonneg, total, invariant, terminal_nonneg,
theorem kernelInv5   … : P5.KernelInvHyp D ss g       --   terminal_total, recording_mean, recording_bounds⟩
```

| Field | `INV` lemma |
|---|---|
| `step_nonneg` | `stepProb_nonneg D hD ss φ ℓ x y ξ` |
| `step_support` | `stepProb_eq_zero_of_not_mem D hD ss φ ℓ x.property hy ξ` |
| `ordinary_total` (`ℓ ≠ .indep`) | `stepProb_eq_stepKer` (needs `toRevLabel ℓ ≠ .indep`, by `cases ℓ`) + `RC.ModelSpec.stepKer_rev` + `IsRevKernel.sum_one` (+ `INV.mem_Omega_of_mem`) |
| `independence_total` | `Finset.sum_comm` + `sum_stepProb_indep` + the same row sum |
| `round_nonneg` / `round_total` | `Rker_nonneg` / `Rker_sum_eq_one` |
| `support` / `nonneg` / `total` | `Kker_eq_zero_of_not_mem … x.property hy` / `Kker_nonneg` / `Kker_sum_Omega_eq_one … x.property` |
| `invariant` | `Kker_qPhi_invariant` |
| `terminal_nonneg` / `terminal_total` | `KTker_nonneg` / `KTker_sum_eq_one` |
| `recording_mean` / `recording_bounds` | `piBar_hRec_eq_pipPost` / `hRec_mem_Icc` |

Paper: Lemma `A6:lem3` (l.298–326) and `A6:lem4` (l.327–351).

### GAP-6 FK-layer alignment (routine if `rfl`; otherwise moderate)
Probe these first. Both sides are well-typed because the `State`/`Record` abbrevs are reducible:
```lean
theorem flow123_eq … (h1 : P123.KernelInvHyp D ss g) (h2 : STR.KernelStepHyp D ss g) :
    (P123.concreteDynamics D hD ss g h1).flow = (STR.concreteDynamics D hD ss g h2).flow := rfl
theorem flow5_eq … (h1 : P5.KernelInvHyp D ss g) (h2 : STR.KernelStepHyp D ss g) :
    (P5.concreteDynamics D hD ss g h1).flow = (STR.concreteDynamics D hD ss g h2).flow := rfl
```
* The three `concreteModel`/`concreteGrid`/`concreteDynamics` bodies are textually identical apart from proof terms,
  so delta reduction plus proof irrelevance should make these `rfl`. The `Dynamics.W`/`estimate` equalities then also
  hold by `rfl`.
* If `rfl` fails or is too slow, use the fallback (R2): either (i) move `State`, `concreteModel`, `concreteGrid`,
  `Record` and `concreteDynamics` into one `Concrete.lean` that P123, P5 and STR import (an internal refactor of three
  w3 files; public statements change only in which constant they mention), or (ii) prove
  `P123.concreteModel = STR.concreteModel` and `P123.concreteGrid = STR.concreteGrid` and transport `Run` with `▸`.

### GAP-7 concrete runs (moderate)
```lean
noncomputable def concreteRunHyp {n p R : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (U : Ω' → Fin R → ℕ → ℝ) (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r) :
    P123.ConcreteRunHyp D hD ss c P U (kernelInv123 D hD ss c.1) where
  run r := STR.islandFlowRun D hD ss (drawBackwardHyp D hD ss) c (kernelStepHyp D hD ss c.1) P U hU r
  evidence r ω hω := STR.islandFlowRun_evidence … r ω hω
  inclusion r j ω _ := STR.islandFlowRun_estimate … r j ω
  measurable_evidence := SM.measurable_evidence_section D ss c
noncomputable def runs5 … (g : GridL) (U : ℕ → Ω' → Fin R → ℕ → ℝ) (hU : ∀ k r, IsIIDUniformStream P fun ω => U k ω r) :
    Fin R → ∀ k, (P5.concreteDynamics D hD ss g (kernelInv5 D hD ss g)).flow.Run (k + 1) (glT g) Ω' P :=
  fun r k => STR.islandFlowRun D hD ss (drawBackwardHyp D hD ss) (calOf g k) (kernelStepHyp D hD ss g) P (U k) (hU k) r
theorem runs5_W … : ∀ r k, ∀ᵐ ω ∂P, (P5.concreteDynamics …).W ((runs5 … r k).particles ω) = Wr D ss (calOf g k) (U k ω) r
theorem runs5_E … : ∀ r k j, ∀ᵐ ω ∂P, AFK.empirical ((runs5 … r k).particles ω (glT g))
    (AFK.terminalTest (E := P5.State D) (hRec D ss (glL g) j)) = pipHatR D ss (calOf g k) (U k ω) r j
```
* `islandFlowRun` takes `[IsProbabilityMeasure P]`: use `haveI := hP`.
* The a.e. forms use `SM.ae_streamInUnit` (`runs5_E` actually holds everywhere, via `STR.island_inclusion`).
* Built from GAP-4, 5, 6.
* Paper: Lemma `A6:lem2` (l.259–295); identities `A6:e-W` (l.360).

### GAP-8 canonical-space transport (moderate)
```lean
theorem isProbabilityMeasure_map_streams {R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {P : Measure Ω'}
    (hP : IsProbabilityMeasure P) {U : Ω' → Fin R → ℕ → ℝ} (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r) :
    IsProbabilityMeasure (P.map U)
theorem isIIDUniformStream_map_coord … (r : Fin R) :
    IsIIDUniformStream (P.map U) fun u : Fin R → ℕ → ℝ => u r
theorem iIndepFun_coords_map (hmU : Measurable U) (hi : iIndepFun (fun r ω => U ω r) P) :
    iIndepFun (fun (r : Fin R) (u : Fin R → ℕ → ℝ) => u r) (P.map U)       -- public copy of RGB's private lemma
theorem iIndepFun_of_coords_map (hmU : Measurable U)
    (hi : iIndepFun (fun (r : Fin R) (u : Fin R → ℕ → ℝ) => u r) (P.map U)) : iIndepFun (fun r ω => U ω r) P
```
* Build from `Measure.map_map`, `iIndepFun_iff_map_fun_eq_pi_map` (the pattern of RGB's private
  `indep_coordinates_map`), `iIndepFun_iff_measure_inter_preimage_eq_mul`, and `P5.measurable_streams`.
* Paper: §A.7.12 "Spaces" l.865–869; Lemma `A6:lem12` l.870–888; "Parts 1–4" l.889–910.

### GAP-9 adaptors (routine)
* `pipHatR_abs_le_one`, `pipHatPool_abs_le_one` in the `∃ K` form of `hboundR`/`hboundP`, from the `SM.*_mem_Icc_*`
  lemmas.
* `measurable_Vtil_fixed (c : Calib) (r)` and `measurable_VtilPool_fixed`, on `Fin R → ℕ → ℝ`. Take them at
  `c = calOf g k` from `SM.measurable_Vtil_grid … |>.comp (measurable_const.prodMk measurable_id)`.
* `hpm_miss_set_eq : {u | hpmPost D ∉ (islandRun …).draws} = {u | ∀ a ∈ (islandRun …).draws, a ≠ hpmPost D}`. This
  gives `hmiss` (asymp) from `SM.measurable_draws_miss_grid` and `hdraw` (asymp) from `SM.island_draws_miss_le` on
  the canonical space.
* `canonical_rates g`: see §1.7.

Paper: l.889–940.

---

## 3. Proposed Wave-4 file plan

New files go in `Lean/SmcBvs/Thm4/`. Each must be added to `SmcBvs.lean` and to the `check.sh` MAINS. None edits a
frozen file; `Proof.lean` changes only in its imports and bodies.

| Step | File | Contents | Imports | Parallel? |
|---|---|---|---|---|
| 0 | (probe, inside `GlueKernel.lean`) | GAP-6 `flow123_eq`, `flow5_eq` by `rfl`. Run it **first**: it decides whether the R2 refactor is needed | — | — |
| 1a | `GlueBackward.lean` | GAP-1, 2, 3, 4 | `STR`, `SM`, `INV` | yes; the critical path (one strong prover; GAP-3 may be split out to `GlueBackwardLaw.lean` for a second prover once GAP-2's signatures are frozen) |
| 1b | `GlueKernel.lean` | GAP-5, GAP-6 | `STR`, `P123`, `P5`, `INV` | yes |
| 1c | `GlueStreams.lean` | GAP-8 and the stream-only part of GAP-9 (abs bounds, `measurable_Vtil_fixed`, set equality) | `SM`, `P5` (for `measurable_streams`) | yes |
| 2 | `GlueRuns.lean` | GAP-7 | `GlueBackward`, `GlueKernel`, `GlueStreams`, `P123` | written in parallel against the frozen signatures of 1a/1b; compiles after them |
| 3a | `MainFixed.lean` | `part1_main`, `part2_main`, `part3_main`, `part4_main`, `guarded_main`, `part5_main` (each restates the frozen header and proves it as in §1) | `GlueRuns`, `SM`, `RGB`, `P5` | yes, after 2 |
| 3b | `MainRandom.lean` | `random_fixedN_main`, `random_asymp_main`, `canonical_rates` | `MainFixed` (calls `part1–4_main` on the canonical space), `GlueRuns`, `GlueStreams`, `RGB`, `P5` | after 3a's statements are frozen |
| 4 | `Proof.lean` | headers unchanged. Bodies: `:= Thm4.Wave4.part1_main D hD ss c hR P hP U hU` …; worst case `:= Thm4.WorstCase.thm_smc_worst_case_proof` | `MainFixed`, `MainRandom`, `WorstCase` | last; trivial |

* **Import DAG.** `{STR, SM, INV, P123, P5, RGB}` → `{GlueBackward, GlueKernel, GlueStreams}` → `GlueRuns` →
  `MainFixed` → `MainRandom` → `Proof`. `NormalBridge` is not needed (see R6).
* **Order and staffing.** Start 1a (hard, longest) at once, with 1b and 1c in parallel. Step 0 gates whether 1b also
  needs the `Concrete.lean` refactor. Steps 2 and 3a/3b are short: one prover can do them sequentially once 1a lands.
* **Cheaper alternative.** The bodies total about 300 LOC, so 3a/3b/4 can be merged into a single assembler writing
  directly in `Proof.lean`. It loses no parallelism that matters, since the critical path is GAP-3.
* **Paper skeleton preserved.** Lemma 0 → Lemma 1/2 (runs) → Lemmas 3–4 (kernels) → Lemmas 5–10 (AFK, already
  inside `P123`/`P5`) → Parts 1–5 → random calibration → guarded → worst case.
* **Conventions for every new file.** Use namespace `SmcBvs.Thm4.Wave4`. Never `open` P123, P5, STR, `NormalBridge`
  or `LCC`. No `variable`, `sorry`, `axiom` or `[Fact]`.

---

## 4. Red flags (by severity)

1. **R1 — critical path (high).** No module constructs `LCC.StreamStep (drawBackward D ss)` or its π₀ law. Both
   consumers take it as a hypothesis: `STR.DrawBackwardHyp` (for `islandFlowRun`, hence Parts 1–3, 5 and the random
   theorems) and `SM.BackwardLawHyp` (Part 4). Lemma 0 is proved only at the level of finite outcomes
   (`RC.lem0_samplerLaw`, `INV.lem0_samplerLaw`). The trace-to-outcome bridge (GAP-3) is the largest remaining proof.
   It is not false; the risk is schedule. Everything except `thm_smc_worst_case` is blocked on it.
2. **R2 — triplicated concrete FK layer (medium-high).** `State`, `concreteModel`, `concrete_b`, `concrete_M`,
   `concrete_q`, `concreteGrid`, `concrete_temp`, `Record`, `concreteDynamics`, `concrete_terminal_mass` and
   `concrete_target` are each defined in **three** namespaces: P123, STR, P5. The hypotheses differ:
   `P123.KernelInvHyp`, `P5.KernelInvHyp` (same fields, two structures) and `STR.KernelStepHyp` (a superset).
   * `STR.islandFlowRun` produces a run over `STR.concreteDynamics`, while P123 and P5 consume runs over their own
     constants.
   * I expect this to be definitional (identical bodies, proof irrelevance), but it is **unverified**. If elaboration
     fails or is slow, GAP-6 becomes a `Concrete.lean` refactor of three w3 files.
   * Probe before staffing GAP-7.
3. **R3 — independence direction mismatch (medium, cheap fix).** `P5.random_calib_part5d_clt` gives the pooled CLT
   under `∀ k, iIndepFun (fun r ω => U k ω r) P`. `RGB.random_calib_asymp_of_fixed` asks for `hcltPool` under
   `∀ k, iIndepFun (fun r u => u r) (P.map (U k))`. The pullback lemma (GAP-8 `iIndepFun_of_coords_map`) bridges the
   two. RGB's forward lemma `indep_coordinates_map` is **private**, so it cannot be reused and needs a public copy.
4. **R4 — canonical-space instantiation (medium-low).** `RGB.random_calib_fixedN_of_fixed` and
   `RGB.random_calib_asymp_of_fixed` require Parts 1–3, the Part 5 rate and the draw-miss bound on
   `(Fin R → ℕ → ℝ, P.map U)`. Nothing provides `IsIIDUniformStream (P.map U) (fun u => u r)` (GAP-8). This also
   forces GAP-3/4 to be **universe-polymorphic**: they are used at `Type u` and at `Type 0`.
   `SM.thm_smc_part4_of_backward` additionally ties `BackwardLawHyp.{w}` to `Ω' : Type w`.
5. **R5 — set-shape mismatches (low).** RGB's asymptotic hypotheses use `hpmPost D ∉ draws`; SM states
   `∀ a ∈ draws, a ≠ S`. A one-line `Set.ext` fixes it (GAP-9).
6. **R6 — redundant `NormalBridge` (low).** It duplicates P5 §1–2 (`normalLaw_eq_abstract_normalLaw`,
   `covFin_eq_sum_centered`, `sigmaMat_eq_abstract_sigma`, `vtilPool_eq_avg`, `pooled_clt_from_island_*`), and both
   declare an `IsProbabilityMeasure (normalLaw d Γ)` instance. The names are in different namespaces and two instances
   of the same `Prop` are harmless, so nothing breaks. However, no assembly step needs `NormalBridge`; drop it from the
   Wave-4 import set.
7. **R7 — namespace hygiene (low).** `LCC` (Mathlib-only) re-defines `catIndex`, `catDraw`, `seqMap`, `drawOrder` and
   `IsIIDUniformStream`. `STR.measure_answer` already relies on `SmcBvs.IsIIDUniformStream ≡ LCC.IsIIDUniformStream`
   by delta. Do not `open LCC` in Proof-side files, or `IsIIDUniformStream` becomes ambiguous.
8. **No false or unprovable statement found.** Each bridge conclusion was compared with the corresponding `Proof.lean`
   clause text: Parts 1/2/3 and the 5(a) rate (P123), Part 4 (SM), 5(a.s.)/(b)/(c) and guarded/fixedN/asymp (RGB), and
   5(d) (P5) all match. Every hypothesis of those bridges is either a main-theorem hypothesis, an output of another
   module, or one of GAP-1…9. All GAP statements are true:
   * GAP-1 holds for every stream (size cap via `range (Kc+1)` and `j ≤ min(card, s)`);
   * GAP-3 is Lemma 0;
   * GAP-5 follows field by field from `INV`.

   Caveat: this assumes the w3 modules compile with their current public statements. STR, P5 and SM are still being
   compile-fixed; re-diff their headers against this map before staffing.
