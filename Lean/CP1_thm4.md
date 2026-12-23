# Checkpoint 1: Theorem 4 statement (Lean)

**Note (2026-12-22).** The nine mains are proved; "`sorry`" below is the CP1 record. The planned `GaussianLimit.lean` was not needed: its
role is in `AbstractCltCore.lean` and `Part5Bridge.lean` (`AbstractCLT.normalLaw` is the same law as `normalLaw`, by `rfl`). Every main is proved; the current check of all mains is `REVISION_2026-12.md`.

A6 line numbers refer to `A6_thm4.tex` at main `febc8bdbc` (844 lines; theory commits A, A-F1 and B); refreshed 2026-12-09.

**Status: FROZEN at `lean/thm4 @ 8b11d70b` (`main @ b3abd990`, 2026-12-09).** Fable CP 5/5 PASS (`0` blockers); `Statement.lean` (751 lines, `0 sorry`) and the 9 `thm_smc_*` headers in `Proof.lean` are frozen byte-identical. Applies the four pre-freeze fixes, HQ Decision 1 (Option A approved), Decision 2 (`D-T4-13` class-wide tail included), and doc/plan updates over `a18b8996`.

Task THM4. Branch `lean/thm4`.
Manuscript statement: `Manuscript/jrssb_draft/sections/04_main_results.tex` (`\label{thm:smc}`, l.444–536), setting
`sections/02_model_method.tex` (`\label{sec:set-smc}` l.205–330, `\label{sec:model-output}` l.373–445, eq. `\label{eq:Mn}`
l.266–268), conditions `sections/03_assumptions.tex` (Table `\label{tab:smc-rows}`, l.292–356), proof
`appendix/A6_thm4.tex` (rendered **§A.7**, `\label{app:thm4}`), department source `Theory_work/Dept/t4/THM4.md`.
Lean files:
- `Lean/SmcBvs/Thm4/Statement.lean` — 100% sorry-free definitions and structures (imports only `SmcBvs.Posterior.ClosedForm` and `SmcBvs.Probability.Gaussian`).
- `Lean/SmcBvs/Thm4/NonVacuity.lean` — added after the freeze (additive; `Statement.lean` and `Proof.lean` unchanged): non-vacuity witnesses for the 9 mains, see §3.
- `Lean/SmcBvs/Thm4/Proof.lean` — 9 main theorem declarations against `SmcBvs.Thm4.Statement` (bodies `sorry` at CP1; wired alongside `Statement` in `Lean/SmcBvs.lean`, matching `ThmD`/`ThmS`/`Cor2G`).

**Manuscript vs `THM4.md`.** The two statements agree clause by clause (checked: Parts 1–5, Random calibration,
Guarded delivery, Worst case). Differences are editorial only: "the engine's final call" (THM4) vs "the final call of
the implementation" (manuscript); THM4 writes `D = N(T+L+5)`, the manuscript `N_{π₀}`; THM4's Scope names "the v3
sampler", "list-renormalised inclusion probabilities", "the 1M engine"; THM4 Part 5(d) says "Σ as in §3", the
manuscript "given in the proof … depends on the data, the grid and `L`, not on `N`". No mathematical difference.

## 0. The Lean statements (9 main declarations in `SmcBvs/Thm4/Proof.lean`)

No `variable` blocks, no `[Fact …]`, no new instances; every hypothesis is an explicit argument of every main theorem.
The only typeclass binders are `[MeasurableSpace Ω']` (the probability space) and `[Fintype E]` (worst-case class).

1. `SmcBvs.thm_smc_part1` — Part 1: `E W_r = E W = 1`, `E[W_r PIP̂_{r,j}] = PIP_j`, `P(aẐ > Z) ≤ a`, `0 < W_* ≤ M_n`.
2. `SmcBvs.thm_smc_part2` — Part 2: `V ≤ (M_n−1)min{1,T/N}`, variance bounds, three tails (island; pooled with `RN`
   for independent islands), any-dependence lower tail.
3. `SmcBvs.thm_smc_part3` — Part 3: simultaneous `ε_*` event (prob. `≥ 1−α`), `MPM̂ = MPM` on it under the margin,
   MSE `≤ E_2`, bias `≤ min{√V/2, √(V E_2)} ≤ 3(T+1)M_n/N` (island and pooled).
4. `SmcBvs.thm_smc_part4` — Part 4: scoring bounds, `HPM` scored ⇒ `HPM̂ = HPM`, bounds on `P(HPM̂ ≠ HPM)`.
5. `SmcBvs.thm_smc_part5` — Part 5 (a)–(d) at fixed data, blocks, grid, `L`, `R`; runs `N = k+1` on one space.
6. `SmcBvs.thm_smc_random_calib_fixedN` — "Random calibration", Parts 1–4 conditionally on the calibration.
7. `SmcBvs.thm_smc_random_calib_asymp` — "Random calibration", Part 5 conditionally on the grid and `L`.
8. `SmcBvs.thm_smc_guarded` — "Guarded delivery" (S6).
9. `SmcBvs.thm_smc_worst_case` — "Worst case" (§A.7.14).

## 1. Clause-by-clause fidelity map

`St` = `Thm4/Statement.lean`. Manuscript line numbers: `04` = `04_main_results.tex`, `02` = `02_model_method.tex`,
`03` = `03_assumptions.tex`, `A6` = `A6_thm4.tex`.

### 1.1 Setting and conditions (Table `tab:smc-rows`)

| # | Clause | Lean form | Dev. |
|---|---|---|---|
| S-1 | `02` l.217–222, `03` row D: data fixed and valid: finite, `n ≥ 3`, non-constant response, ≥ 1 non-constant predictor; `p` = number of retained predictors | `ValidData D := 3 ≤ n ∧ 1 ≤ p ∧ ¬IsConstVec (yraw D) ∧ ∀ j, ¬IsConstVec (xcol D j)` (all `p` columns non-constant ⇒ `retained D = univ`, `pret D = p`) | **D-T4-1** |
| S-2 | `02` l.120–140 / `A6` l.17–23 (a pointer paragraph to §2 `eq:score`, `eq:HS`, `eq:space`; the `m(S)`, `ϖ(S)`, `w(k)` and prior formulas are no longer printed in A6): `K`, `Ω`, `m(S)`, `ϖ(S)`, `w(k)` | `Kc D = capK n (pret D)`, `Omega D`, `mS D S`, `modelPrior D S = varpi …`, `wPrior` (reused, `Prior/ModelPrior.lean`, `Posterior/ClosedForm.lean`) | none |
| S-3 | `02` eq. `posterior`: `Z`, `π(S)`, `PIP_j`; eq. `summaries`: `MPM = {j : PIP_j > 1/2}` | `Zev D = ∑_{S∈Ω} ϖ(S) m(S)`; `piPost D S = postProb D (· = S)`, `pipPost D j = postProb D (j ∈ ·)` (Bayes-formula posterior of `Posterior/Basic.lean`; closed form is a lemma); `mpmPost` | **D-T4-2** |
| S-4 | `02` l.147–149: `HPM = argmax π`, ties to the smaller model, then lexicographically smaller; total order `≻` | `modelGt` (larger `piPost`; then smaller `card`; then `lexLT` = `List.Lex (<)` on increasingly sorted index lists); `IsSuccMax`; `hpmPost D := Classical.epsilon (IsSuccMax D)` | **D-T4-3** |
| S-5 | `02` l.243–258, `A6` l.24–25: blocks partition `[p]`; symmetric graph `l ∈ N(j) ⇔ j ∈ N(l)`, `j ∉ N(j)`; integer `B ≥ 0`; any partition, graph, `B`; functions of the data only | `BlockPartition p J` (`blockOf : Fin p → Fin J`, `block b`), `SymGraph p` (`nbr`, `symm`, `irrefl`), `SamplerSettings p` (`J`, `blocks`, `graph`, `B`), fixed arguments of every theorem | **D-T4-4** |
| S-6 | `02` eq. `start`: `r`, `γ₀`, `Z̄₀`, `π₀`, `d`; `γ_ξ`, `q_ξ` | `rRatio`, `gamma0`, `Z0bar`, `pi0` (zero off `Ω`), `dFunc`, `gammaPhi` (zero off `Ω`), `qPhi` | none |
| S-7 | `02` eq. `Mn`: `M_n = max_{S∈Ω} π(S)/π₀(S)` | `Mn D ss = (Omega D).sup' _ (piPost / pi0)` | none |
| S-8 | `A6` Lemma `A6:lem0` (backward sampler): size draw `w(k)F_J(k)/D_0`; block sizes `b = J,…,1` with `e_b(j)F_{b−1}(s_b−j)/F_b(s_b)`; subsets `r(U_b)/e_b(j_b)` | `eBlock`, `FTable`, `D0Table`, `drawBlockSizes`, `drawSubsets`, `drawBackward` | **D-T4-5** |
| S-9 | `02` l.306–330 / `03` S3 / `A6` l.40–47: round = `m_* = p+B+2` steps (i)–(iv), order uniform among all orders, not looking at the state; record `ρ = (σ, x_0,…,x_{m_*}, ξ)` | `mStar`, `StepLabel` + `labelOf`, `oProb`, `drawStep` (steps (i)–(iv) with the elementary draws of (M2)), `drawOrder` (`m_*−1` draws uniform among labels not yet placed), `runSteps`, `drawRound`, `RoundRecord` | **D-T4-5** |
| S-10 | `A6` Def. `A6:def-island` / `02` l.291–299 / `03` S1, S2: start `N` draws; stage `t`: (a) factor, (b) `N` multinomial ancestors, (c) a round per slot; terminal `L` burn-in + 4 measured rounds; no resampling after stage `T` | `stageStep` (factor `tot/N`, ancestors via `catDraw` with probabilities `G_t(X^k)/∑G_t`, then rounds), `termStep`, `islandRun` (start → `foldl stageStep` over `t = 1..T` → `foldl termStep` over `L+4` rounds) | none |
| S-11 | `02` eq. `zhat`, `03` S4, `A6` l.60–67: `Ẑ_r = m(∅)Z̄₀∏_t N⁻¹∑_l G_t(X_{t−1}^l)`; `h_j = ¼∑_u o_j(y_{u,j},1)` recorded at the state entering Gibbs `j`, before its draw; `PIP̂_{r,j}` = mean over particles | `IslandOut.Zhat`, `hRec` (via `enterState`, path position `σ⁻¹(Gibbs j)`), `IslandOut.pipHat` | none |
| S-12 | `02` eq. `pipmpm`: `Ẑ`, `PIP̂_j` equal averages, `MPM̂`; `W_r = Ẑ_r/Z`, `W = Ẑ/Z` | `ZhatPool`, `pipHatPool`, `mpmHat`, `Wr`, `Wpool` | none |
| S-13 | `A6` l.68, `04` l.488: `N_{π₀} = N(T+L+5)` draws from `π₀` (start draws + one proposal per round) | `Npi0 c`; `IslandOut.draws` (start draws ++ proposals of all `N(T+L+4)` rounds) | none |
| S-14 | `A6` l.727–729: calibration `𝔠 = (ξ, N, L)` in `𝔊 = ⋃ 𝖦_T × {N} × {L}`, `𝖦_T = {0=ξ_0<⋯<ξ_T=1}` Borel | `GridSpace T` (subtype of `Fin (T+1) → ℝ`, empty for `T=0`), `GridL = Σ T, GridSpace T × ℕ`, `Calib = GridL × {N // 1 ≤ N}`, with the subtype/sigma/product measurable structures | none |
| I1 | Exact arithmetic | real arithmetic throughout (`catDraw` compares exact real cumulative sums) | none |
| I2 | Each island reads an i.i.d. `U[0,1)` stream; streams independent of the calibration; "independent islands" only where stated | `IsIIDUniformStream P (fun ω => U ω r)` for every `r` (measurable coordinates, `iIndepFun`, each law `volume.restrict (Ico 0 1)`); independence of islands is the explicit premise `iIndepFun (fun r ω => U ω r) P` of the clauses that use it; independence of the calibration: fixed `c` or `IndepFun C U P` / `IndepFun G (U k) P` | none |
| I3 | Every start draw and independence proposal is one backward-sampler call with fresh variates | `drawBackward` called by `islandRun` (start) and `drawStep .indep`, reading the island's stream at the current cursor | none |
| I4 | Calibration frozen before, and independent of, the final streams; blocks/tables/graph depend on data only | fixed `c : Calib` and `ss` (Parts 1–5, guarded); random `C` independent of `U` (random calibration) | none |
| I5 | Uninterrupted final experiment | `islandRun` executes every operation; no stopping | none |
| M2 | `A6` l.80–102: every elementary draw categorical; reads one entry (first unread) iff ≥ 2 outcomes; outcome `y` with `C_{y−1} ≤ u < C_y`; list fixed by kind and input | `catIndex`, `catDraw` (cursor-threading); outcome lists in `drawBackward`, `drawOrder`, `drawStep`, ancestors | **D-T4-5** |
| S1 | Multinomial resampling at every stage, factor first, no resampling after `T` | `stageStep` order: factor, `N` ancestor draws, rounds; `termStep` has no resampling | none |
| S2 | Independent moves with fresh variates, kernel depends on the slot's own state and frozen settings | `drawRound … (st.pop.getD a ∅)` reads only the slot's ancestor state, `c`, `ss`, `D`, and the stream | none |
| S3 | The moves (i)–(iv), uniform order, independence proposal as in I3 | `drawStep`, `drawOrder` | none |
| S4 | Recording before the draw in the 4 measured rounds; `PIP̂_{r,j}` = mean of the `4N` recordings | `hRec` (`enterState` = state entering the step), `pipHat` | none |
| S5 | Every start draw and independence proposal scored; every scored model in `Ω`; `HPM̂` = `≻`-largest scored model | `ScoredSpec D ss Cal U Sc HPMhat` (`sub_omega`, `draws_mem`, `hpm_mem`, `hpm_max`) | **D-T4-6** |
| S6 | Guarded call differs only in that it may stop at a checkpoint; completed status ⇒ all operations executed with the same variates | `GuardedSpec D ss c U Sc HPMhat Cev ZhatG pipG ScG hpmG` (`Cev` measurable; on `Cev` delivered `ZhatG`, `pipG`, `ScG`, `hpmG` = uninterrupted `Zhat`, `pipHatR`, `Sc`, `HPMhat`) | **D-T4-7** |

### 1.2 The theorem (`04` l.444–536)

| # | Clause | Lean form | Dev. |
|---|---|---|---|
| T-0 | l.445–449: assume D, I1–I5, S1–S5; probabilities over the final random numbers at fixed data and calibration; island streams of any dependence unless stated; all `R, N ≥ 1` | every main: `(hD : ValidData D)`, `(hR : 1 ≤ R)`, `c : Calib` (`N ≥ 1` in its type, `T ≥ 1` since `GridSpace 0` is empty), `(hP : IsProbabilityMeasure P)`, `(hU : ∀ r, IsIIDUniformStream …)`; independence only as an explicit premise of the clauses that need it | none |
| P1-a | l.452: `E W_r = E W = 1`, `E[W_r PIP̂_{r,j}] = PIP_j` | `thm_smc_part1` conjuncts 1–3: explicit `Integrable ... ∧ ∫ ... = 1` / `pipPost D j` (uniform with Part 3) | none |
| P1-b | l.453: `P(aẐ > Z) ≤ a` for `a ∈ (0,1)` | `P {ω | Zev D < a * ZhatPool …} ≤ ofReal a` | none |
| P1-c | l.454: `0 < W_* ≤ M_n` | on every outcome with stream entries in `[0,1)` (`StreamInUnit`) **and** `∀ᵐ` | **D-T4-8** |
| P2-a | l.456–459: `V := (M_n−1){1−(1−1/N)^T} ≤ (M_n−1)min{1,T/N}`; `Var W_r ≤ V`, `Var W ≤ V`, `≤ V/R` for independent islands | `Vbound`; `evariance … ≤ ofReal V` (lower-integral variance) | **D-T4-9** |
| P2-b | l.460–466: three tails for `W_r`, all `v, δ > 0`, `a ∈ (0,1)` | `thm_smc_part2` conjuncts 5–7 (event `M_n v ≤ |W_r − 1|`, `1+δ ≤ W_r`, `W_r ≤ a`) | none |
| P2-c | l.467: for independent islands the three bounds for `W` with `RN` | conjunct 8 under `iIndepFun` | none |
| P2-d | l.468: any dependence `P(W_* ≤ a) ≤ (M_n−1)/(M_n−a)` | conjunct 9 (island and pooled) | none |
| P3-a | l.470–476: `ℓ`, `ε_H`, `ε_B`, `ε_*`; w.p. `≥ 1−α` all errors `≤ ε_*` | `ellA`, `epsH`, `epsB`, `epsStar`, `AllErrLE`; `P {¬ AllErrLE … ε_*} ≤ ofReal α` | none |
| P3-b | l.477: on this event `MPM̂ = MPM` if `ε_* < min_j |PIP_j − 1/2|` | `∀ ω, AllErrLE … → (∀ j, ε_* < |PIP_j − 1/2|) → mpmHat … = mpmPost D` | none (`∀ j` ⇔ `< min_j`) |
| P3-c | l.478–483: MSE `≤ E_2`, bias `≤ min{√V/2, √(V E_2)} ≤ 3(T+1)M_n/N`, island and pooled | `E2bound`; `∫⁻ ofReal((PIP̂ − PIP)²) ≤ ofReal E_2`; `Integrable ∧ |∫ PIP̂ − PIP| ≤ min …`; the last inequality as a separate conjunct | none |
| P4-a | l.486–491: `P(S not scored) ≤ {1−π₀(S)}^{N_{π₀}}`; independent islands `≤ {1−π₀(S)}^{RN_{π₀}} ≤ exp{−RN_{π₀}π(S)/M_n}` | `P {ω | S ∉ Sc ω}` (outer measure) with `ScoredSpec` | **D-T4-6** |
| P4-b | l.492–494: HPM scored ⇒ `HPM̂ = HPM` (also with ties); so the bounds with `S = HPM` bound `P(HPM̂ ≠ HPM)` | `∀ ω, hpmPost D ∈ Sc ω → HPMhat ω = hpmPost D`; `P {HPMhat ≠ hpmPost D} ≤ …` (both dependence cases) | none |
| P5-0 | l.496–497: fix data, blocks, grid, `L`, `R`; runs for `N = 1,2,…` on one space in any way | `g : GridL`; `U : ℕ → Ω' → Fin R → ℕ → ℝ` (run `k` has `N = k+1`, `calOf g k`); no joint-law assumption across `k` | none |
| P5-a | l.499–505: `W → 1`, `max_j |PIP̂_j − PIP_j| → 0` a.s., island errors too; `O_P(N^{−1/2})` with the two explicit tail bounds | `∀ᵐ ω, Tendsto …` (pooled, `∀ j`, `∀ r`, `∀ r j`); `AnyErrGt` at `x/√N` with the two bounds (`x ≤ √N` for the second) | none (`∀ j` ⇔ max over finite `j`) |
| P5-b | l.506: a.s. `HPM̂ = HPM` for all large `N` | `∀ᵐ ω, ∀ᶠ k in atTop, HPMhat k ω = hpmPost D` (with `ScoredSpec` for every `k`) | none |
| P5-c | l.507: no `PIP_j = 1/2` ⇒ a.s. `MPM̂ = MPM` eventually | same form | none |
| P5-d | l.508–511: island vector `⇒ 𝒩_{p+1}(0, Σ)`, `Σ` possibly singular, given in the proof, depends on data, grid, `L`, not on `N`; pooled `⇒ 𝒩_{p+1}(0, Σ/R)` for independent islands | `sigmaMat D ss g` (eq. `A6:e-Sigma`, depends on `D, ss, g` only); `(sigmaMat D ss g).PosSemidef`; `∀ F : E →ᵇ ℝ, ∫ F(Vtil …) dP → ∫ F d(normalLaw (p+1) Σ)` (the definition of `⇒` at `A6` l.692); pooled under `∀ k, iIndepFun …` with `(1/R) • Σ` | **D-T4-10** |
| RC-1 | l.514–515: calibration (grid, `N`, `L`) random, independent of final streams ⇒ Parts 1–4 conditionally on it | `thm_smc_random_calib_fixedN`: `C : Ω' → Calib` measurable, `IndepFun C U P`; every clause of Parts 1–4 as `CondMeanEq` / `CondMeanLE` / `CondProbLE` / `CondAbsMeanLE` with `T, N, L` of `C`; Part 4 via the outer measure of `{S ∉ Sc}` (cf. `A6` l.758–762) | **D-T4-11** |
| RC-2 | l.515–519: in Part 5 `N` deterministic; grid and `L` random, same for every `N`, final streams of each run independent of them ⇒ (a)–(c) a.s., (d) conditional laws `→ 𝒩(0, Σ)` (`Σ/R` pooled, independent islands), `Σ` at the realised grid and `L` | `thm_smc_random_calib_asymp`: `G : Ω' → GridL` measurable, `∀ k, IndepFun G (U k) P`; (a)–(c) `∀ᵐ`; (a) tail bounds as `CondProbLE` given `G`; (d) the kernel `Q_N^g = condLawIsland D ss (P.map (U k)) r (calOf g k)` (`A6` l.780–783): measurable in `g`, is the conditional law (`P(Ṽ_N ∈ E, G ∈ A) = ∫_{G∈A} Q_N^G(E)`), and `Q_N^g ⇒ 𝒩(0, Σ(g))` for **every** `g`; pooled likewise | **D-T4-11** |
| GD | l.521–529: guarded ideal call, completion event `C`; on `C` same output (S6); every fixed-`N` error-event bound bounds `P(C ∩ error)`; `E[1_C W_*] ≤ 1`, `E[1_C W_r PIP̂_{r,j}] ≤ PIP_j`, `E[1_C (W_* − 1)²] ≤ V` (`V/R` pooled, independent islands); nothing conditional on `C`, nothing for a stopped call | `thm_smc_guarded`: takes `ScoredSpec` (`Sc`, `HPMhat`) and `GuardedSpec` (including guarded scored set `ScG`); `∀ Φ`, `P {ω ∈ Cev ∧ Φ(ZhatG, pipG, ScG, hpmG)} ≤ P {Φ(uninterrupted)}`; explicit Part 4 guarded bounds on `P(Cev ∧ S ∉ ScG)` and `P(Cev ∧ hpmG ≠ HPM)`; moment bounds as set-lower-integrals over `Cev` | **D-T4-7** |
| WC-1 | l.531: `V` cannot be improved for given `M_n, N, T` over finite targets with arbitrary invariant moves | `WorstCaseInstance E T` (finite `E`, `π₀ > 0`, `d`, grid, Markov `K_t` with `q_{ξ_t}K_t = q_{ξ_t}`), island law `wcPmf` (i.i.d. start, multinomial resampling, independent moves), `wcW`, `wcMean`, `wcVar`, `wcProbLE`, `wcProbAbsGt`, `wcM`; (i) `∀ E inst N, E W = 1 ∧ Var W ≤ V(wcM inst)`; (ii) `∀ M ≥ 1, ε > 0, ∃ inst on Fin 2 with wcM = M, Var W > V − ε` | **D-T4-12** |
| WC-2 | l.532: at `T = 1` positive weights with the given `M_n` with `P(W ≤ a) ≥ 1 − N(1−a)/(M_n−a)` | `∃ inst : WorstCaseInstance (Fin 2) 1, wcM inst = M ∧ 1 − N(1−a)/(M−a) ≤ wcProbLE inst N a` | **D-T4-12** |
| WC-3 | l.532–534: `N` of order `M_n` needed; by Part 3 `N` of order `(T+1)M_nℓ` enough (`A6` l.842–844 class-wide evidence probability guarantee); `M_n` not supplied by the run | `N ≤ (M−a)/{2(1−a)} → 1/2 ≤ P(W ≤ a)` (`A6` l.841); `N ≥ 4(T+1)Mℓ/s², 0 < s ≤ 1 → ε_B ≤ s` (`A6` l.842); **class-wide** `wcProbAbsGt inst N s ≤ α` under `N ≥ 4(T+1)M log(2/α)/s²` and `N ≥ 4(T+1)Mℓ/s²` (`A6` l.842–844); last sentence is a comment (`A6` l.844) | **D-T4-13** |
| SC | l.536–537: Scope: primary estimates; enumeration, list outputs, very-large-`p` implementation outside the claim | nothing is claimed about them; no list outputs (`Tlist`, `Z_list`, `PIP_list`) appear in `St` | none |

### 1.3 Deviations, complete list

None of these weakens the manuscript statement; each is either an encoding forced by Lean or a strengthening.

- **D-T4-1 (`ValidData`).** Condition D is defined directly (not via `Exceptional D`, which needs two retained
  predictors). "`p` counts the retained predictors" is encoded by requiring every column of the data to be
  non-constant (so `Data n p` *is* the retained design and `pret D = p`); a raw data set with constant columns is
  covered by first deleting them, exactly as the method does. "Finite" is automatic (real entries).
- **D-T4-2 (posterior).** `π(S)` and `PIP_j` are the Bayes-formula posterior `postProb` (as in Thms 1–3); equality with
  `ϖ(S)m(S)/Z` is a lemma (from `joint_lintegral`, valid for `n ≥ 1`). `Zev` is the closed-form evidence.
- **D-T4-3 (tie rule).** "Lexicographically smaller" is read as `List.Lex (<)` on the increasingly sorted index
  lists, the standard reading. The proof (`A6` l.614–617) only uses that `≻` is a strict total order on `Ω` with
  larger `π` first, so any lexicographic reading gives the same theorem. `hpmPost` is `Classical.epsilon` of
  "`≻`-largest element of `Ω`"; existence and uniqueness are proof obligations (true: `Ω` finite, nonempty, `≻` total).
- **D-T4-4 (blocks).** `BlockPartition` is a map `Fin p → Fin J`; empty blocks are allowed (they contribute
  `r(∅) = 1` and `e_b = 1{j=0}`), so the theorem covers every partition of `[p]` into nonempty blocks and more
  (stronger). `1 ≤ J` is automatic from `p ≥ 1`. The graph and `B` are arbitrary, as in the statement.
- **D-T4-5 (outcome lists of (M2); marginal-only invariance).** (M2) fixes that each draw has a fixed list of outcomes determined by its kind and input, but not the lists themselves. Chosen: size draw `0..K`; block-size draw of block `b` at input `s_b`: `0..min(|C_b|, s_b)`; subset draw: `((C_b).powersetCard j_b).toList` (a fixed, choice-defined order); order draw: indices into the list of labels not yet placed (increasing); swaps: `j` over `S` sorted increasingly, `l` over `[p] \ S` (resp. `N(j) \ S`) sorted increasingly; Gibbs `[S ∪ {j}, S \ {j}]`; acceptance `[accept, reject]`; ancestors `0..N−1`. **Marginal-only invariance:** different fixed orderings give different pointwise maps of the stream `u`, but induce the exact same marginal law on every draw and path probability on streams in `[0,1)^ℕ`, leaving every distribution and moment in the theorem invariant. `catIndex` returns the last outcome if the entry exceeds every cumulative sum (impossible for entries in `[0,1)` with exact probabilities summing to one).
- **D-T4-6 (S5 as a hypothesis; outer measure).** The scored set and `HPM̂` involve models from the calibration, moves
  and searches outside the primary estimates, so S5 is the hypothesis `ScoredSpec` on arbitrary functions
  `Sc : Ω' → Finset (Finset (Fin p))`, `HPMhat : Ω' → Finset (Fin p)` (no measurability assumed). Events such as
  `{S ∉ Sc}` and `{HPM̂ ≠ HPM}` are therefore measured by the outer measure `P`, which is the stronger statement and
  matches `A6` l.758–760 ("`{S ∉ Sc}` need not be a function of `(C, U)`").
- **D-T4-7 (S6 as a hypothesis; guarded scored sets & generic event form).** `GuardedSpec` states S6's consequence used by the proof (`A6` l.792–795): on `Cev` the delivered outputs `(ZhatG, pipG, ScG, hpmG)` equal the uninterrupted ones `(Zhat, pipHatR, Sc, HPMhat)` (with `ScoredSpec` assumed on the uninterrupted run). "Every probability bound above for an error event at fixed `N` bounds the joint probability of `C` and that error" is formalised as the generic inequality `P(Cev ∩ E^g) ≤ P(E)` for **every** event `E` defined from `(Ẑ_r)_r, (PIP̂_{r,j}), Sc, HPM̂`, **plus** the explicit Part 4 guarded bounds on `P(Cev ∧ S ∉ ScG)` and `P(Cev ∧ hpmG ≠ HPM)` (general and independent islands). Moments "with delivered quantities counted as zero off `C`" are `∫⁻_{Cev}` of the delivered quantities.
- **D-T4-8 (`0 < W_* ≤ M_n`).** Holds on every outcome whose stream entries lie in `[0,1)` (then no zero-probability
  outcome is ever selected and every state stays in `Ω`), hence almost surely; both forms are stated. On a null set
  of streams with entries outside `[0,1)` the deterministic machine can select a zero-probability outcome, so a
  sure statement would require an extra assumption on the streams.
- **D-T4-9 (variance).** `Var` is Mathlib's `evariance` (lower integral, in `ℝ≥0∞`), so non-integrability cannot
  make the bound vacuous.
- **D-T4-10 (weak convergence; `Σ`).** `Y_N ⇒ Y` is stated by its definition at `A6` l.692 (`E F(Y_N) → E F(Y)` for
  every bounded continuous `F`), on `EuclideanSpace ℝ (Fin (p+1))`; `normalLaw d Γ` is the law of `Γ^{1/2}G`
  (`CFC.sqrt`, `stdGaussPi`, defined once in `Statement.lean`) as at `A6` l.693–695. `Σ = sigmaMat` is the explicit eq. `A6:e-Sigma` built from explicit
  kernels: `stepProb` (step laws of (S3)), `Rker` (law of a round record, `1/m_*!` per bijective order), `Kker`,
  `KTker`, `Gbar`, `Qop`/`QopT`, backward functions `Hback`, `ζ_t = Γ_t(1)` (`GammaOp`, `GammaOpT`), `μ_t = q_{ξ_t}`
  (`muT`), `μ_T = π̄ = π𝐊_T` (`piBar`), `f_0 = 1`, `f_j = h_j − PIP_j` (`fVec`). "Possibly singular" is covered:
  `PosSemidef` only. `Σ` is a function of `(D, ss, g)` only, so "not on `N`" is by construction.
- **D-T4-11 (conditional statements; outer measure on nonmeasurable events).** "Holds conditionally on `C`" is stated in integrated form over every measurable set of calibrations: `CondMeanEq` (`E[f|C] = β(C)`, with `Integrable f`), `CondMeanLE` (`E[f|C] ≤ β(C)` for `f ≥ 0`, lower integrals), `CondProbLE` (`P(E ∩ C⁻¹' A) ≤ ∫⁻_{C ∈ A} ENNReal.ofReal(β(C)) ∂P`, outer measure on the left), `CondAbsMeanLE` (`|E[f|C]| ≤ β(C)`, `Integrable f`). In particular, `CondProbLE` uses outer-measure monotonicity on potentially nonmeasurable Part 4 events (`{S ∉ Sc}`, `{HPMhat ≠ HPM}`), dominating them via the jointly measurable compulsory-scoring event `B_S^r` (`A6` l.758–762). These are equivalent to the a.s. conditional statements and avoid junk values for unbounded right sides (`3(T+1)M_n/N` with random `T`). Variance bound: `E[(W_* − 1)² | C] ≤ V(C)` together with `E[W_* | C] = 1` (`A6` l.755). Part 5(d) states `Q_N^g` (law of `Ṽ_N` at `(g, N)` under `P.map (U k)`), measurability in `g`, disintegration, and convergence for **every** `g`. The two mains `thm_smc_random_calib_fixedN` and `thm_smc_random_calib_asymp` do not repeat three deterministic facts that Parts 2, 4 and 5 state (two bounds, and that `Σ` is positive semidefinite): these hold for every calibration, hence at every realised one, so nothing is lost (O6 of `REVISION_2026-12.md`, approved by the owner 2026-12-23).
- **D-T4-12 (worst-case class).** The island of the class is given by its exact law on histories (`wcPmf`: i.i.d. `π₀` start, multinomial ancestors with weights `e^{Δ_t d}`, independent `K_t` moves, `A6` l.810–813 verbatim); `W`, `E W`, `Var W`, `wcProbLE`, `wcProbAbsGt` are finite sums. Existence claims are on `E = Fin 2` (stronger than "some finite set") and cover `M ≥ 1` (stronger than `M > 1`). Witnesses: for `M = 1`, uniform `π₀ = (1/2, 1/2)`, `d = 0`, identity moves on any grid gives `Var W = 0 = V`; for `M > 1`, two-point `π₀ = (q, 1-q)` with `q = (M-1)/(M-a)`, `w = (a, M)`, `d = log w`, identity moves: `Var W` approaches `V` in the collapsed-grid limit `ξ_t = tε` (`t < T`, `ξ_T = 1`) as `ε ↓ 0` and `a ↓ 0` (whereas for `T = 1`, grid `(0, 1)` directly witnesses `P(W ≤ a) ≥ 1 - N(1-a)/(M-a)`). In the third claim (`thm_smc_worst_case`, `T = 1`) the Lean example may depend on `N`, while in the paper the weights depend only on `a` and `M`; the paper's sentence can be read both ways, and both readings support its conclusion that about `M_n` particles are needed (O5 of `REVISION_2026-12.md`, approved by the owner 2026-12-23).
- **D-T4-13 (worst-case "enough" — INCLUDED, HQ Decision 2).** In addition to the arithmetic implication `N ≥ 4(T+1)Mℓ/s² ⇒ ε_B ≤ s` (`A6` l.842) and the `N = O(M)` lower bound, `thm_smc_worst_case` explicitly states the class-wide evidence probability guarantee (`A6` l.842–844): for every `WorstCaseInstance`, `0 < s ≤ 1`, and `0 < α < 1`, `N ≥ 4(T+1)M log(2/α)/s²` (and `N ≥ 4(T+1)Mℓ/s²`) gives `wcProbAbsGt inst N s ≤ α` (`P(|W - 1| > s) ≤ α`). Only the informal comment `"M_n can be very large and the run does not supply it"` (`A6` l.844) is unstated.

### 1.4 Proof-prose notes (statement unaffected)

- **PD-T4-1 (`A6_thm4.tex` Part 3 case split; fixed in A6, NEW l.581–582, same case test as Lean `epsilonStar`).** The proof said (OLD l.633) "If `ε_* = ε_B`, then `ε_B ≤ 1` by the definition of `ε_*`". In **abstract weights** that sentence failed when `ε_H = ε_B > 1` (e.g. `p = 1, M = 8`, where `ε_H/ε_B = √(M/8) = 1`; e.g., two-state `π₀ = (1/16, 15/16)`, `e^d = (1, 1/15)`): the `else` branch sets `ε_* = ε_H`, which numerically equals `ε_B`, although `ε_B > 1`. Resolution in Lean: split on `ε_B ≤ 1 ∧ ε_B ≤ ε_H` (then `ε_* = ε_B ≤ 1`; apply Lemma `A6:lem10` (B)) versus the `else` case (then `ε_* = ε_H`; apply Lemma `A6:lem10` (H)). The case decision still depends only on `α, R, p, T, N, M_n`. Statement unchanged. The false sentence is gone from A6: NEW l.581–582 now reads "If `ε_B ≤ 1` and `ε_B ≤ ε_H`, then `ε_* = ε_B` … Otherwise `ε_* = ε_H`".
- **PD-T4-2 (`A6_thm4.tex` OLD l.135 vs OLD l.904–908, scoring; fixed in A6, NEW l.122–123 vs l.758–761).** OLD l.135 informally called the scoring (S5) "a deterministic function of the results". But S5 and the event of Part 4 (NEW l.758–761) allow models inherited from the calibration (and other models) in `Sc`, so `{S ∉ Sc}` need not be a function of the draws. The proof uses only the compulsory-scoring event `B_S^r = {no π₀-draw of island r equals S}`, which is a deterministic function of island `r`'s draws, together with `{S ∉ Sc} ⊆ B_S^r` from S5. The Lean statement already follows this: `ScoredSpec` is a hypothesis on arbitrary `Sc`, and the events are measured by the outer measure (D-T4-6). Statement unaffected. Fixed in A6: NEW l.122–123 now reads "The compulsory scoring of the start draws and the independence proposals (S5) is a deterministic function of the results".
- **PD-T4-3 (`A6:lemGauss` — HQ Decision 1, Option A APPROVED unanimously; dropped from the paper by commits A-F1 and B-R4).** Instead of rebuilding the Gaussian-smoothing proof of OLD `A6` l.773–860 (`A6:lemG` `(G2)`/`(G4)` + Steps A–E) and the intermediate uniform `L²` bound (OLD `A6` l.757–758), `A6:lemGauss` is proved via Mathlib's Lévy continuity theorem (`ProbabilityMeasure.tendsto_of_tendsto_charFun`, `LevyConvergence.lean`), `charFun_multivariateGaussian`, `normalLaw d Γ = multivariateGaussian 0 Γ`, and Lemma 12 measurability of `Vtil`/`VtilPool` (covering singular PSD `Σ`). Same lemma in the same role; unused `A6:lemG` and intermediate `L²` items are omitted (as `A6` itself cites Durrett). In A6 `(G2)`, `(G4)` and Steps A–E were removed (commit A-F1): `A6:lemG` is NEW l.697–710, `A6:lemGauss` NEW l.712–721, proved by Lévy's continuity theorem (Durrett 2019, Thm 3.10.5). Commit B-R4 then removed the unused hypotheses of `A6:lemGauss` ("finitely many values" and the uniform `L²` bound) together with the sentences that verified them (Step 5 and "Pooled"), matching Lean, which never used them; `A6:lemGauss` now has exactly the hypotheses of `AbstractCLT.gaussian_limit`.

### 1.5 Non-claims (explicitly absent)

- Nothing conditional on completion `C`; nothing for a stopped call (`04` l.527–528).
- No finite-precision statement (`04` l.529).
- No list outputs, enumeration branch, local searches, or the very-large-`p` implementation (Scope, `04` l.536–537).
- No mixing rate is used or claimed (`A6:lem5` NEW l.359: only `q_{ξ_t} K_{ξ_t} = q_{ξ_t}` is used; the sentence "No rate of mixing is used" that stood after Lemma 5 was deleted from A6).

## 2. Architecture and Mathlib CF / Lévy / CLT audit

Mathlib at `lake-manifest.json` rev (Lean `v4.35.0-rc2`); all names below verified by `grep` in
`Lean/.lake/packages/mathlib/Mathlib` on 2026-12-09.

### 2.1 Verified Mathlib declarations

| Need (paper) | Mathlib declaration (file) |
|---|---|
| Weak convergence ⇔ charFun convergence (Lévy) | `ProbabilityMeasure.tendsto_iff_tendsto_charFun` (l.216), `ProbabilityMeasure.tendsto_of_tendsto_charFun` (l.203), `TendstoInDistribution.of_tendsto_charFun` (l.232), `tendstoInDistribution_iff_tendsto_charFun` (l.253), `isTightMeasureSet_of_tendsto_charFun` (l.46) — `MeasureTheory/Measure/LevyConvergence.lean` |
| `⇒` as convergence of `∫ F` for bounded continuous `F` | `TendstoInDistribution` (structure, l.64) and `tendstoInDistribution_iff_forall_integral_rclike_tendsto` (l.72) — `MeasureTheory/Function/ConvergenceInDistribution.lean` |
| Cramér–Wold | `tendstoInDistribution_iff_tendstoInDistribution_inner` — `Probability/CramerWold.lean` |
| Normal CF (G1) | `charFun_gaussianReal` — `Probability/Distributions/Gaussian/Real.lean` l.483; `IsGaussian.charFun_eq'`, `isGaussian_iff_gaussian_charFun` — `Gaussian/CharFun.lean` |
| Multivariate normal `𝒩_d(0, Γ)` (G3) | `multivariateGaussian μ S := (stdGaussian _).map (μ + toEuclideanCLM (CFC.sqrt S) ·)`, `charFun_multivariateGaussian` (l.236, needs `S.PosSemidef`), `map_pi_eq_stdGaussian` (l.135), `measurable_multivariateGaussian` — `Probability/Distributions/Gaussian/Multivariate.lean` |
| PSD square root | `CFC.sqrt` with `open scoped MatrixOrder` (`Analysis/Matrix/Order.lean`; `PosSemidef.nonneg`, `instStarOrderedRing`), `CFC.sq_sqrt`, `CFC.sqrt_nonneg` (`…/ContinuousFunctionalCalculus/Rpow/Basic.lean` l.645, l.238), `Matrix.det_sqrt` |
| Hoeffding's lemma (`A6:lemHoeff`) | `hasSubgaussianMGF_of_mem_Icc` (l.857), `hasSubgaussianMGF_of_mem_Icc_of_integral_eq_zero` (l.839) — `Probability/Moments/SubGaussian.lean` |
| Borel–Cantelli (Part 5(a)–(c)) | `measure_limsup_atTop_eq_zero` — `MeasureTheory/OuterMeasure/BorelCantelli.lean` l.62 (outer-measure version: fits the unmeasurable events of D-T4-6) |
| i.i.d. stream (non-vacuity) | `Measure.infinitePi` — `Probability/ProductMeasure.lean` l.355 |
| Variance | `evariance` — `Probability/Moments/Variance.lean` l.58 |
| CLT | `Probability/CentralLimitTheorem.lean`: univariate i.i.d. only — **not usable** (no martingale / Lindeberg CLT); the paper does not need it |

### 2.2 Built in-house (with sizing; Option A approved)

1. **Positive weights, Lemma 0 (backward sampler law), `Mn ∈ [1,∞)`** (`A6:lemP`, `A6:lem0`): ~350 LOC (`FTable` identities restricted to `k ≤ K` and reachable residuals).
2. **Stream machine** (`A6:lem1` (a) fresh variates at stopping indices, (b) freezing, (c) product structure; (C4)
   draw bound; `A6:lem12` Borel measurability on `Calib × ([0,1)^ℕ)^R` via countable disjoint union over `(T, N, L)` fibers `GridSpace T × streams`, `IsIIDUniformStream` → finite-window `Measure.pi`, and per-step cursor-threading law + measurability): ~700 LOC.
3. **Island structure (P1)–(P3), reversibility, stationary recording** (`A6:lem2`–`A6:lem4`): ~550 LOC (kernel support on `Ω`, marginalizing independence proposal `ξ` before state-kernel reversibility, distinguishing `TerminalRecord` from model states `Finset (Fin p)`, accounting for `(P3)` particle-vs-round permutation).
4. **Feynman–Kac rescaling, exact values, martingale decomposition** (`A6:lem5`, `A6:lem6`, eq. `A6:e-H`; designed at `WorstCaseInstance` class generality from the start): ~350 LOC.
5. **Parts 1–4** (variance recursion, `A6:lem8`, `A6:lem9` triangle/iterates, `A6:lem10`, union bound, layer cake,
   bias, best model): ~800 LOC.
6. **Part 5(a)–(c)** (Borel–Cantelli over `N`): ~150 LOC. **Part 5(d) Steps 1–5** (mean-square consistency,
   conditional variances, `|e^{ix} − 1 − ix + x²/2| ≤ |x|³/6`, stage induction, `1/z_T → 1/c` perturbation, pooled
   CF product): ~420 LOC.
7. **Random calibration** (freezing ⇒ integrated conditional forms; Borel–Cantelli per `T`; `Q_N^g`): ~300 LOC.
8. **Guarded delivery** ~60 LOC; **worst case** (two-point example, genealogy `(1−1/N)^T`, continuity in `ε`, class-wide evidence tail `D-T4-13`) ~420 LOC.
9. **`A6:lemGauss` — HQ Decision 1: Option A APPROVED (~40 LOC):** `normalLaw d Γ` is defined once in `Statement.lean` (imported by `GaussianLimit.lean`, never duplicated), proved equal to `multivariateGaussian 0 Γ` via `map_pi_eq_stdGaussian`, CF from `charFun_multivariateGaussian`, then `ProbabilityMeasure.tendsto_of_tendsto_charFun` + `tendstoInDistribution_iff_forall_integral_rclike_tendsto` + Lemma 12 measurability of `Vtil`/`VtilPool` (covering singular PSD `Σ`). Unused `A6:lemG` density/convolution steps (`G2`, `G4`, smoothing `Steps A–E`) and intermediate uniform `L²` bound (OLD `A6` l.757–758) are dropped in Lean; `(G2)`, `(G4)` and Steps A–E (A-F1), and the `L²` bound with its hypotheses of `A6:lemGauss` (B-R4), are also gone from the paper.

Total in-house estimate: ~4,000–4,500 LOC (Option A) across `Lean/tasks/THM4/PLAN.md` §3.

### 2.3 Bridge Targets & Notes for the Proof Teams

- **Single `normalLaw` (using `CFC.sqrt` directly):** `Statement.lean` defines the sole `normalLaw` (via `CFC.sqrt` and `stdGaussPi`); `GaussianLimit.lean` imports `Statement.lean` at integration so there is no duplicate definition.
- **Bridge targets to `Statement.lean`:**
  - `WorstCaseCore` → `WorstCaseInstance`, `wcPmf`, `wcW`, `wcMean`, `wcVar`, `wcProbLE`, `wcProbAbsGt`, `wcM`;
  - `ReversibilityCore` → `drawBackward`, `stepProb`, `Rker`, `Kker`, `KTker`, `piBar`, `hRec` (`FTable` restricted to `k ≤ K` and reachable residuals; support on `Ω`; marginalizing `ξ` in `stepProb .indep`);
  - `AbstractFeynmanKac` (at `WorstCaseInstance` class generality from the start) → Parts 1–3 & worst-case evidence tail (`P1`–`P3`, `Gbar`, `Qop`/`QopT`, `Hback`, `GammaOp`/`GammaOpT`);
  - `AbstractStreamCore` + `ListCatCore` → `islandRun`, `stageStep`, `termStep`, `catIndex`/`catDraw`/`seqMap`/`drawOrder` (countable-disjoint-union measurability on `Calib × streams`, `IsIIDUniformStream` → finite-window product law, per-step cursor-threading law + measurability, `(P3)` particle-vs-round permutation);
  - `AbstractCltCore` + `GaussianLimit` → `sigmaMat`, `normalLaw`, `Vtil`, `VtilPool`, Part 5(d) CLT (`tendsto_of_tendsto_charFun`);
  - `RandomCalibCore` + `PosteriorOrderCore` → `Lemma P`, `modelGt`/`hpmPost`, `CondProbLE/MeanEq/MeanLE/AbsMeanLE`, `condLawIsland`/`condLawPool`, `GuardedSpec`, `ScoredSpec`, Borel–Cantelli. The Hoeffding / iterates / layer-cake lemmas are in `AbstractFeynmanKac` (`lemHoeff`, `psi_plus_iterate`, `psi_minus_iterate`, `layer_cake_sq`); the separate module `AnalyticHelpers` planned here was deleted in the post-freeze trim of 2026-12-09.

## 3. Non-vacuity witnesses (`SmcBvs/Thm4/NonVacuity.lean`)

**Status: merged to main** (gated tree `983cdcac8`; lean/thm4-nv head `1aa3c3b3`). Cold FINAL NOTS job `3170908`; fresh non-author Fable CP verifier `3171397` PASS (0 blocking). Strictly additive: one new module (308 lines, 0 `sorry`) plus its import in `Lean/SmcBvs.lean`; `Statement.lean` and `Proof.lean` are byte-identical to tag `lean-thm4-original`. No new tag.

The module states, at fully concrete objects, the hypothesis list of each of the 9 `thm_smc_*` mains, and each witness is followed by an `example` that applies the main to it. So every main is machine-applied on a real probability space with a genuine `ValidData`.

**Common objects** (namespace `SmcBvs.Thm4.NV`):
- Data `D3 : Data 3 1`: `x = (0, 1, 2)`, `y = (0, 1, 0)`; `validData_D3` proves `ValidData`. `K = 1`, and every model of `Fin 1` lies in `Ω` (`mem_Omega_D3`).
- Sampler `ss1 : SamplerSettings 1`: `J = 1`, `blockOf = 0`, `nbr = ∅` (symmetric, loop-free), `B = 0`.
- Grid `grid1` (`T = 1`, `ξ = (0, 1)`, from `gridUnif`), `g1 = (grid1, L = 0)`, `c1 = calOf g1 0` (`N = 1`).
- Space `Ω' = ℕ → ℝ`, `P = lam = Measure.infinitePi (fun _ => uniform01)` (`isProb_lam`); `R = 1`, `U ω 0 = ω` is an i.i.d. `U[0,1)` stream by the product structure (`iid_id`, `hU`); for Part 5, `Uk k = U` for every `k` (`hUk`).
- Scoring (S5): `Sc ω = Ω`, `HPMhat ω = hpmPost D3` (`scoredSpec_D3`, for every calibration map and all streams).
- Guard (S6): `Cev = univ`, `ZhatG`, `pipG`, `ScG`, `hpmG` equal to the unguarded objects (`guardedSpec_univ`).
- Random calibration: `C = c1` and `G = g1` constant, hence independent of the streams (`indep_const`).
- Worst case: `E = Fin 2`, `π₀ = (1/2, 1/2)`, `d = 0`, identity moves `idK`, grid `ξ_i = i/T` (`wcInst`, `gridUnif`), for every `T ≥ 1` (`GridSpace 0` is empty).

**Witnesses and the mains they are applied to:**

| Witness | Main(s) applied in its `example` |
|---|---|
| `thm4_nv_fixed` | `thm_smc_part1`, `thm_smc_part2`, `thm_smc_part3` (`α = 1/2`) |
| `thm4_nv_scored` | `thm_smc_part4` |
| `thm4_nv_part5` | `thm_smc_part5` (grid `g1`, streams `Uk`) |
| `thm4_nv_random_fixedN` | `thm_smc_random_calib_fixedN` |
| `thm4_nv_random_asymp` | `thm_smc_random_calib_asymp` |
| `thm4_nv_guarded` | `thm_smc_guarded` |
| `thm4_nv_worst_case` | none by name: `∀ T ≥ 1, Nonempty (WorstCaseInstance (Fin 2) T)`; the `example` applies the first conjunct of `thm_smc_worst_case` to `wcInst grid1` (`T = 1`, `N = 1`) |

**Deviations from the earlier sketch (dropped from this section because the module does not implement them):**
- `Sc` is the constant `Ω`, not the finset of the run's `π₀`-draws (with `p = 1` every model is in `Ω`, so all four fields of `ScoredSpec` hold with no reasoning about the run).
- Worst case is the `M = 1` instance only; the `M > 1` two-point family (`w = (a, M)`, collapsed-grid limit, `WC-1`/`WC-2`) is not built.

**Known limits of the witnesses (recorded by HQ, non-blocking):**
- `Sc = Ω` makes Part 4 and Part 5(b) trivial at the witness (the scored set contains every model, so the "inside the scored set" side is automatic); a witness using the run's own draw set is optional.
- Several choices are degenerate: `R = 1`, constant `C` and `G`, `M = 1`, `T = 1`.
- The inner antecedents of the mains are not witnessed: island independence (`iIndepFun (fun r ω => U ω r) P` and its Part 5 / random-calibration analogues, used in the independent-islands clauses and Part 5(d) pooled), `∀ j, pipPost D j ≠ 1/2` (Part 5(c) and the asymptotic random-calibration clause), and the premises of the worst-case bounds beyond the class being non-empty (the other conjuncts of `thm_smc_worst_case` are not instantiated at the witness).

## 4. Build record

- 2026-12-09 (resubmission after HQ pre-freeze conditions), Lean 4.35.0-rc2 guarded desktop build (`Lean/scripts/desktop_build.sh build SmcBvs.Thm4.Proof`, log `Lean/.lake/desktop_build-20261209-134109.log`): **PASS** (`Build completed successfully (8950 jobs)`, `end: exit 0` at `13:51:17 CT`, free RAM `11221 MB` → `12123 MB`):
  - `✔ [8949/8950] Built SmcBvs.Thm4.Statement (24s)` — **0 errors, 0 warnings, 0 `sorry`** (comment-stripped source audit: `0` sorry / admit / native_decide / axiom / variable / `[Fact`).
  - `⚠ [8950/8950] Built SmcBvs.Thm4.Proof (26s)` — **0 errors, exactly 9 `declaration uses 'sorry'` warnings** (one per `thm_smc_*` main at lines 20, 38, 67, 94, 114, 147, 220, 270, 307; comment-stripped source audit: `9` sorry, `0` admit / native_decide / axiom / variable / `[Fact`).
- Earlier initial CP1 single-file check (`a18b8996`, `Lean/SmcBvs/Thm4/Statement.lean`, log `desktop_build-20261209-130054.log`): **PASS** (`end: exit 0`, `13:06:15`–`13:12:45 CT`).
- NOTS cleared by Manager at `13:46 CT`; first `smclean-thm4-*` job will run once verified standalone cores are integrated post-CP1 freeze (zero NOTS jobs submitted yet).
- 2026-12-09 post-freeze trim (`lean/trim-thm4`): `AnalyticHelpers` removed, FK layer de-duplicated, file-wide `maxHeartbeats` dropped; statements unchanged. NOTS FINAL job `3173464` PASS at `633cb72aa` (cold; guard + `check.sh`). Record: `Lean/tasks/TRIM/STATUS.md`.
