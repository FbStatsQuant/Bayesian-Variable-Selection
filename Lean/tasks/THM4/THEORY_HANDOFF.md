# THEORY_HANDOFF — Theorem 4 (`thm:smc`): what the Lean side depends on

A6 line numbers refer to `A6_thm4.tex` at main `c9d49ad28` (863 lines = theory commit `0710e3b5`); refreshed 2026-12-09 from Pod 4's `HANDOFF_STEPMAP.md`.

**Status: EARLY DRAFT** (proof not final: 12 helper modules compile with 0 sorry; 6 modules drafted and in compile-fix; the 9 main theorem bodies are not yet written); the lock list is binding now, the rest will be refreshed at the Lean freeze.

Branch `lean/thm4`, commit `8e1d9766e` (this file is added on top of it). Date 2026-12-09.

**Lead addendum (2026-12-09 17:30 CT).** Since this draft was read: `Structure` has been repaired and is back in a NOTS build; the Wave-4 assembly map is at `Lean/tasks/THM4/WAVE4_ASSEMBLY.md` (9 glue gaps, about 1,200 Lean lines, no false statement found). The one hard remaining Lean step is Lemma `A6:lem0` at the level of stream traces: the paper proves the law of the outcome `(k, (j_b), (U_b))` (A6 l.160–175), which Lean already has for finite outcomes (`ReversibilityCore`, `Invariance`); what is still to be written is the Lean bookkeeping that reads those sequential draws off the uniform stream of `drawBackward` (Lemma 1, A6 l.184–228). This is a Lean encoding cost (cursor threading, zero-mass branches), not a gap in the paper argument; no paper change is requested for it.

**For whom.** The Theory pod revising `Manuscript/jrssb_draft/appendix/A6_thm4.tex` before the Lean freeze. Until then only
**label-stable** edits: do not rename, renumber, merge or split anything in §1. Prose inside a lemma may change.

**Conventions.**
- `A6` = `appendix/A6_thm4.tex`, `04` = `sections/04_main_results.tex`, `02` = `sections/02_model_method.tex`,
  `03` = `sections/03_assumptions.tex` (all under `Manuscript/jrssb_draft/`). Line numbers were read at `8e1d9766e`.
- Lean modules are under `Lean/SmcBvs/Thm4/`. **DRAFT** = one of the six modules written but **not yet compiled**
  (read from the Wave 3 scratch copy `w3_all/`: `StreamMachine`, `Structure`, `Part123Bridge`, `Part5Bridge`,
  `NormalBridge`, `RandomGuardBridge`). Names from DRAFT modules can still change.
- Namespaces: `Statement`/`Proof`/`AnalyticHelpers` = `SmcBvs`; `AbstractFeynmanKac` = `SmcBvs.Thm4.AbstractFK`;
  `AbstractCltCore` = `…AbstractCLT`; `AbstractStreamCore` = `…StreamCore`; `ListCatCore` = `…ListCatCore`;
  `ReversibilityCore` = `…RevCore`; `PosteriorOrderCore` = `…PosOrderCore`; `Positive`, `Invariance`, `WorstCase`,
  `WorstCaseCore`, `RandomCalibCore` and each DRAFT module = `SmcBvs.Thm4.<ModuleName>`.
- Line numbers in `CP1_thm4.md` that point to `02` (`eq:Mn` "l.266–268", `sec:set-smc` "l.205–330") and to `04` (item
  lines "l.452" etc.) are **stale by 1–20 lines**; the numbers below are current. The labels themselves are unchanged.

---

## 1. LOCK LIST (binding now)

Do not rename, renumber or remove any of these. "Cited by" = where the Lean side names it (`CP1` = `Lean/CP1_thm4.md`,
`PLAN` = `Lean/tasks/THM4/PLAN.md`, otherwise the module whose docstring/comments cite it).

### 1.1 Labels (`\label{...}`)

| Item | .tex file:line | Cited by | Lean object(s) that encode it |
|---|---|---|---|
| `thm:smc` | 04:444 (theorem ends 04:536) | CP1, PLAN, `Statement`, `Proof`, `WorstCaseCore` docstrings | the 9 `thm_smc_*` in `Proof` |
| `sec:res-t4` | 04:436 | — (section that holds `thm:smc`) | — |
| `sec:set-smc` | 02:205 | CP1 §header, `Statement` docstring | `SamplerSettings`, `islandRun` etc. (`Statement`) |
| `sec:model-output` | 02:387 | CP1, `Statement` docstring | `IslandOut`, `ZhatPool`, `pipHatPool`, `mpmHat`, `Wr`, `Wpool` |
| `eq:posterior` | 02:133 | CP1 S-3 | `Zev`, `piPost`, `pipPost` (`Statement`; closed form in `PosteriorOrderCore`/`Positive`) |
| `eq:summaries` | 02:139 | CP1 S-3 | `mpmPost`, `hpmPost` |
| `eq:start` | 02:272 | CP1 S-6 | `rRatio`, `gamma0`, `Z0bar`, `pi0`, `dFunc`, `gammaPhi`, `qPhi` |
| `eq:Mn` | 02:286 | CP1 S-7, `Statement` docstring | `Mn`, `dMax`; `Positive.Mn_eq_exp_dMax_div`, `Positive.one_le_Mn` |
| `eq:zhat` | 02:396 | CP1 S-11 | `IslandOut.Zhat`, `hRec`, `IslandOut.pipHat` |
| `eq:pipmpm` | 02:401 | CP1 S-12 | `ZhatPool`, `pipHatPool`, `mpmHat`, `Wr`, `Wpool` |
| `sec:asm-smc` | 03:292 | (holds the table below) | — |
| `tab:smc-rows` | 03:310 (rows D 03:315, I1 :317, I2 :319, I3 :322, I4 :325, I5 :327, S1 :330, S2 :334, S3 :337, S4 :340, S5 :343, S6 :347) | CP1 §1.1, `Statement` docstring | see §1.2 rows D, I1–I5, S1–S6 |
| `app:thm4` | A6:6 | CP1, `Statement` docstring | — |
| `A6:setting` | A6:15 | (paragraphs (M1)–(M3), (C1)–(C4)) | `catIndex`, `catDraw`, `islandRun` |
| `A6:lem0` | A6:27 | CP1 S-8, `ReversibilityCore`, `Invariance` | `drawBackward`, `eBlock`, `FTable`, `D0Table` (`Statement`); `RevCore.ModelSpec.lem0_samplerLaw`, `lem0_denominators`; `Invariance.lem0_samplerLaw` |
| `A6:def-island` | A6:49 | CP1 S-10, `Statement` docstring | `stageStep`, `termStep`, `islandRun` |
| `A6:pos` | A6:133 | PLAN (§A.7.2) | — |
| `A6:lemP` | A6:135 | CP1 §2.2, PLAN | `PosteriorOrderCore`, `Positive` (positivity lemmas, e.g. `pi0_pos_of_mem_Omega`, `Zev_pos`, `one_le_Mn`) |
| `A6:e-pos` | A6:155 | (used for `ζ_T = 1/M`) | `Positive.Zev_eq_mS_empty_mul_Z0bar_mul_pi0_exp_d`, `Positive.Mn_eq_exp_dMax_div` |
| `A6:pf-lem0` | A6:160 | `ReversibilityCore` docstring ("l.174–193", OLD numbering; NEW 160–175) | `RevCore` Lemma 0 block |
| `A6:fresh` | A6:178 | — | — |
| `A6:lem1` | A6:184 | CP1 §2.2, PLAN, `AnalyticHelpers` | (a) `fresh_variates`, (b) `freezing` (`AnalyticHelpers`); `StreamCore.fresh_block_law`, `StreamCore.freezing`; (c) `StreamCore.prefix_product`, `joint_product` |
| `A6:struct` | A6:230 | PLAN | — |
| `A6:lem2` | A6:236 | CP1 §2.2, PLAN | DRAFT `Structure.start_population_law` (P1), `interior_kernel_law`/`terminal_kernel_law` (P2), `terminal_proposal_law`; (P3) UNVERIFIED Lean name |
| `A6:inv` | A6:272 | `ReversibilityCore` docstring | — |
| `A6:lem3` | A6:274 | CP1, PLAN, `ReversibilityCore`, `Invariance` | `RevCore.gibbsKer_rev`, `uswapKer_rev`, `nswapKer_rev`, `indepKer_rev`, `stepKer_rev`, `Kphi_invariant`; `Invariance.Kker_qPhi_invariant`, `Kker_piPost_invariant` |
| `A6:lem4` | A6:302 | CP1, PLAN, `ReversibilityCore`, `Invariance` | `RevCore.lem4a`, `lem4a_law`, `lem4b`, `lem4c`; `Invariance.piBar_hRec_eq_pipPost`, `piBar_fVec_zero`, `piBar_fVec_succ` |
| `A6:resc` | A6:327 | PLAN | — |
| `A6:e-W` | A6:335 | — | `Wr` (`Statement`); `AbstractFK.Dynamics.W` |
| `A6:e-Phi` | A6:341 | — | `AbstractFK.Flow.phi` |
| `A6:lem5` | A6:345 | CP1 §2.2, PLAN, `AbstractFeynmanKac` | `AbstractFK.Flow.lem5`, `AbstractFK.Dynamics.lem5`, `lem5_terminal`; `GammaOp`, `zetaT`, `muT` (`Statement`) |
| `A6:e-H` | A6:367 | CP1 §2.2 | `Hback`, `iterBack` (`Statement`); `AbstractFK.Flow.back` |
| `A6:lem6` | A6:372 | CP1 §2.2, PLAN, `AbstractFeynmanKac` | `AbstractFK.Flow.lem6_telescope`, `lem6_forecast`, `Flow.Run.lem6_condMean`, `lem6_condVar`, `lem6_measurable`, `lem6_orthogonal` |
| `A6:e-tele` | A6:389 | — | `AbstractFK.Flow.lem6_telescope` |
| `A6:part1` | A6:398 | PLAN | `AbstractFK.Dynamics.part1`, `part1_weighted`, `part1_markov` |
| `A6:part2` | A6:407 | PLAN | `AbstractFK.Dynamics.part2_variance`, `part2`, `variance_rec`, `pooled_tails` |
| `A6:lemHoeff` | A6:428 | CP1 §2.1, `AnalyticHelpers` | `hoeffding_mgf_le` (`AnalyticHelpers`); `lemHoeff` (`AbstractFeynmanKac` l.347) |
| `A6:lem8` | A6:436 | PLAN | `AbstractFK.Flow.Run.lem8`, `lem8_peel`, `lem8_tails` |
| `A6:lem9` | A6:463 | `AnalyticHelpers` | `exp_convex_triangle_le` (a); `psiPlus`, `psiMinus`, `psiPlus_iter_le`, `psiMinus_iter_ge` (b); `AbstractFK.Flow.Run.lem9`, `lem9_iterate` |
| `A6:e-ex`, `A6:e-exb`, `A6:e-exc` | A6:470, 474, 478 | (items of Lemma 9) | `AbstractFK.Flow.Run.lem9_conditional`, `lem9_iterate`, `lem9` |
| `A6:e-psi` | A6:503 | `AnalyticHelpers` docstring | `psiPlus_iter_le`, `psiMinus_iter_ge`; `AbstractFK` `psi_plus_iterate`, `psi_minus_iterate` |
| `A6:part3` | A6:538 | PLAN | `AbstractFK` `part3`, `simultaneous`, `mse`, `bias` |
| `A6:lem10` | A6:540 | CP1 PD-T4-1, `AnalyticHelpers` | `AbstractFK` `lem10`, `lem10_H_upper`, `lem10_B_upper` |
| `A6:part4` | A6:605 | PLAN | DRAFT `StreamMachine.thm_smc_part4_of_backward`, `island_draws_miss_le`; `Positive.hpmPost_eq_of_mem_scored` |
| `A6:part5` | A6:622 | PLAN | see §3 |
| `A6:e-tail` | A6:626 | — | `RandomCalibCore.ae_tendsto_zero_of_exp_tail`; DRAFT `Part123Bridge.part5a_rates_of_fk_run` |
| `A6:e-Sigma` | A6:643 | CP1 P5-d, D-T4-10, `Statement` docstring | `sigmaMat`, `covFin`, `fVec` (`Statement`); `AbstractCLT.sigma`; DRAFT `Part5Bridge.fk_sigma_eq_sigmaMat` |
| `A6:e-ms` | A6:650 | — | `AbstractCLT.mean_square`, `Horizon.estimate_ms` |
| `A6:e-cf` | A6:668 | — | `AbstractCLT.particleCF_error`, `integrated_stage` |
| `A6:lemG` | A6:707 | CP1 PD-T4-3 (dropped) | **none** (not formalised; see §5) |
| `A6:lemGauss` | A6:722 | CP1 PD-T4-3 (dropped in the paper by A-F1), PLAN | `AbstractCLT.gaussian_limit`; DRAFT `NormalBridge.lemGauss_optionA` |
| `A6:random` | A6:735 | PLAN | `RandomCalibCore`, DRAFT `RandomGuardBridge` |
| `A6:lem12` | A6:742 | CP1 §2.2, PLAN | `StreamCore.measurable_runFinite`, `measurable_history_fiber`; `ListCatCore.measurable_catDraw`, `measurable_seqMap`; DRAFT `StreamMachine.measurable_Wr_grid`, `measurable_Vtil_grid`, `measurable_draws_miss_grid` |
| `A6:guard` | A6:805 | PLAN | `RandomCalibCore.guarded_event_le`, `guarded_lintegral_le_integral`, `guarded_sq_lintegral_le_evariance`; DRAFT `RandomGuardBridge.guarded_of_parts124` |
| `A6:worst` | A6:826 | `WorstCaseCore` docstring | `WorstCaseCore`, `WorstCase.thm_smc_worst_case_proof` |

### 1.2 Lettered/numbered items, named parts and steps

| Item | .tex file:line | Cited by | Lean object(s) |
|---|---|---|---|
| Condition D | 03:315; 02:218 | CP1 S-1, D-T4-1 | `ValidData` |
| I1–I5 | 03:317–327 | CP1 I1–I5 | real arithmetic; `IsIIDUniformStream`; `drawBackward`; fixed `c : Calib`; `islandRun` |
| S1–S5 | 03:330–343 | CP1 S1–S5 | `stageStep`, `termStep`, `drawRound`, `drawStep`, `drawOrder`, `hRec`, `ScoredSpec` |
| S6 | 03:347 | CP1 S6, D-T4-7 | `GuardedSpec` |
| Moves (i)–(iv) of "One round" | 02:319 (para.), 02:322 (enumerate) | CP1 S-9, `ReversibilityCore` docstring | `StepLabel`, `labelOf`, `drawStep`, `stepProb`; `RevCore.gibbsKer`, `uswap…`, `nswap…`, `indepKer` |
| HPM tie rule ("smaller model, then lexicographically smaller") | 02:143 | CP1 S-4, D-T4-3 | `lexLT`, `modelGt`, `IsSuccMax`, `hpmPost`; `PosOrderCore.existsUnique_isSuccMax` |
| (M1), (M2), (M3) | A6:78, 80, 103 | CP1 M2, D-T4-5, PLAN | `IsIIDUniformStream`, `catIndex`, `catDraw`; `StreamCore.CatProgram` |
| (M2)(i), (M2)(ii) | A6:99, 101 | CP1 M2 | `ListCatCore.catDraw_cursor`, `catIndex_eq_iff` |
| (C1)–(C4) | A6:109, 110, 112, 118 | `AbstractStreamCore` | (C1) `StreamCore.catIndex_law`, `ListCatCore.measure_catDraw`; (C2) `StreamCore.catIndex_interval`; (C3) `StreamCore.measurable_catIndex`; (C4) `StreamCore.cursor_le`, DRAFT `StreamMachine.islandRun_draws_length` |
| Lemma 1 (a) fresh variates, (b) freezing, (c) product structure | A6:186, 188, 191 | CP1, PLAN, `AnalyticHelpers` | see `A6:lem1` row |
| (P1), (P2), (P3) of Lemma 2 | A6:238, 239, 243 (proofs :249, :251/:260, :266) | CP1, PLAN | DRAFT `Structure` (see `A6:lem2` row) |
| Lemma 4 (a), (b), (c) | A6:305, 306, 307 | `ReversibilityCore` | `RevCore.lem4a`, `lem4b`, `lem4c` |
| Lemma 6 (a)–(d) | A6:378, 379, 381, 383 | — | `AbstractFK.Flow.lem6_telescope`, `Run.lem6_measurable`, `lem6_condMean`/`lem6_orthogonal`, `lem6_forecast` |
| Lemma 9 (a), (b) | A6:463–518 (b at :499) | `AnalyticHelpers` | see `A6:lem9` row |
| Lemma 10 (H), (B) | A6:546, 547 | CP1 PD-T4-1, `AnalyticHelpers` | `AbstractFK` `lem10_H_upper`, `lem10_B_upper` |
| "Proof of Part 3" case split | A6:578–582 | CP1 PD-T4-1 | `AbstractFK` `epsilonStar`, `part3` |
| Part 5 (a), (b), (c), (d) | A6:631, 636, 639, 642 | CP1 P5-a..d | §3 |
| Part 5(d) Steps 1–5 | A6:649, 656, 663, 672, 679 | PLAN, `AbstractCltCore` | `AbstractCLT` (§3) |
| (G1) and the first identity of (G3) of Lemma `A6:lemG` (the only items that survive; (G2), (G4) and the trace/Lipschitz clauses of (G3) were removed by A-F1) | A6:710, 711 | CP1 PD-T4-3 (dropped) | (G3): `charFun_multivariateGaussian`, `normalLaw_charFun`; (G1): none |
| Paragraphs "Spaces", "Parts 1--4", "Part 5" of §Random calibration | A6:737, 759, 777 | CP1 RC-1/RC-2, D-T4-11 | `GridSpace`, `GridL`, `Calib`; `CondProbLE`… ; `condLawIsland`, `condLawPool` |
| "The event of Part 4" ($B_S^r$, compulsory scoring) | A6:771–775 | CP1 D-T4-6, D-T4-11, PD-T4-2 | DRAFT `StreamMachine.measurable_draws_miss`, `island_draws_miss_le` |
| Worst case: "The class", Claim 1, Claim 2, consequences | A6:828, 835, 855, 860–863 | CP1 WC-1..3, D-T4-12/13 | `WorstCaseInstance`, `wcPmf`; `WorstCaseCore.claim1_sharpness`, `claim2`, `consequence_half`, `consequence_epsB`; `WorstCase.sharp_var`, `sharp_tail`, `tail_wc` |
| Theorem items: Part 1 "Unbiased evidence" … Part 5 "Consistency"; (a)–(d) | 04:451, 455, 468, 484, 493; (a) :496, (b) :503, (c) :504, (d) :505 | CP1 §1.2 | `thm_smc_part1` … `thm_smc_part5` |
| Paragraphs "Random calibration", "Guarded delivery", "Worst case", "Scope" | 04:512, 519, 529, 534 | CP1 RC/GD/WC/SC | `thm_smc_random_calib_fixedN`, `thm_smc_random_calib_asymp`, `thm_smc_guarded`, `thm_smc_worst_case` |

### 1.3 Named constants and symbols (keep the symbol and its defining formula)

| Symbol | Defined at | Lean object(s) |
|---|---|---|
| $K$, $\Omega$, $m(S)$, $\varpi(S)$, $w(k)$ | 02 §`sec:set-post` (`eq:space` 02:66 ff.) | `Kc`, `Omega` (Prior), `mS`, `modelPrior`, `wPrior` |
| $M_n$ (in A6 written $M$) | 02:286–287 (`eq:Mn`) | `Mn` (`Statement`); `AbstractFK.Model.M`; `wcM` |
| $W_r$, $W$, $W_*$ | 02:407 | `Wr`, `Wpool` |
| $V := (M_n-1)\{1-(1-1/N)^T\}$ | 04:455 | `Vbound`; `V` (`AbstractFeynmanKac` l.1174) |
| $\ell := \log\{2R(p+1)/\alpha\}$ | 04:468 | `ellA` |
| $\varepsilon_H$, $\varepsilon_B$, $\varepsilon_*$ | 04:470, 04:472 | `epsH`, `epsB`, `epsStar`; `epsilonStar` (`AbstractFeynmanKac` l.1681, see PD-T4-1) |
| $E_2 := (T+1)\min\{M_n^2, 8M_n\}/N$ | 04:476; A6:593 | `E2bound`; `E₂` (`AbstractFeynmanKac` l.1447) |
| bias bound $3(T+1)M_n/N$ | 04:480; A6:599 | `thm_smc_part3` last conjunct; `sqrt_eight_bound` (`AnalyticHelpers`) |
| $N_{\pi_0} := N(T+L+5)$ (A6: $D$) | 04:484; A6:243 | `Npi0`; `IslandOut.draws` |
| $\Sigma$ (`A6:e-Sigma`) | A6:643–647 | `sigmaMat` |
| $\zeta_t$, $\zeta_T = c = 1/M$ | A6:340, 348, 360 | `zetaT`, `GammaOpT`; `AbstractFK.Model.zeta`, `Model.c` |
| $\Gamma_t$, $\mu_t$, $\bar\pi = \pi\mathbf K_T$ | A6:345–360 | `GammaOp`, `muT`, `piBar` |
| $H_t^g$ (backward functions), $Q_t$, $\bar G_t$ | A6:364–367 | `Hback`, `iterBack`, `Qop`, `QopT`, `Gbar` |
| $f_0 := 1$, $f_j := h_j - \mathrm{PIP}_j$ | A6:642 | `fVec` |
| $h_j$ (recording) | 02 `eq:zhat` area; A6 S4 | `hRec`, `enterState` |
| $\psi_+(u) = e^u-1$, $\psi_-(v) = 1-e^{-v}$ and iterates | A6:499, 503 | `psiPlus`, `psiMinus` (`AnalyticHelpers`); `ψplus`, `ψminus` (`AbstractFeynmanKac` l.819–820) |
| $m_* = p+B+2$; record $\rho$ | 02:319 ff.; A6:40–47 | `mStar`, `RoundRecord`, `TerminalRecord` |
| $\bar\kappa(T,N,L)$ | A6:118 | UNVERIFIED (no Lean name found; the fiberwise bound is used inside `StreamCore.measurable_runFinite`) |
| $B_S^r$ | A6:771–775 | DRAFT `StreamMachine.measurable_draws_miss` (event "no $\pi_0$-draw equals $S$") |
| $\mathfrak C$, $\mathfrak G$, $\mathsf G_T$ | A6:737–740 | `Calib`, `GridL`, `GridSpace` |
| $Q_N^g$ (conditional law kernel) | A6:797–802 (Part 5 para.) | `condLawIsland`, `condLawPool`; `RandomCalibCore.measurable_condLaw`, `disintegrate_condLaw` |
| $\mathcal A_N$, $\delta_0$ | A6:639 | `AnyErrGt` (`Statement`); `RandomCalibCore.mpm_eventually_eq_of_tendsto` |

---

## 2. Module list with line counts

`wc -l` = total lines including comments and blank lines.

| Module | Lines | Status | Content | Paper |
|---|---:|---|---|---|
| `Statement` | 751 | integrated-verified, FROZEN at CP1 | all definitions of the statement (data, prior, sampler, outputs, Σ, specs) | 04:444–536, 02, 03:310 |
| `Proof` | 328 | integrated; 9 bodies `sorry` | the 9 `thm_smc_*` statements | 04:444–536 |
| `AnalyticHelpers` | 614 | integrated-verified | Hoeffding MGF, Lemma 9, Part 2/3 algebra, layer cake; Lemma 1(a)(b) | A6:178–229, 428–518, 538–604 |
| `AbstractFeynmanKac` | 2,512 | integrated-verified | abstract finite-state FK flow: Lemmas 5, 6, 8, 9, 10, Parts 1–3 (island + pooled) | A6:327–604 |
| `AbstractStreamCore` | 616 | integrated-verified | adaptive categorical draws from one iid stream; stopping indices; Lemma 1; fiberwise measurability | A6:72–124, 178–229, 742–758 |
| `ListCatCore` | 760 | integrated-verified | `List`-based `catIndex`/`catDraw`/`seqMap`/`drawOrder`; uniform order law; `StreamStep` monad | A6:80–105, 02:319 |
| `AbstractCltCore` | 1,242 | integrated-verified | martingale-array vector CLT (Steps 1–5), Σ, normal law, Lévy route | A6:642–734 |
| `RandomCalibCore` | 256 | integrated-verified | integrated conditional forms, condLaw kernel, Borel–Cantelli, guarded inequalities | A6:622–641, 735–825 |
| `PosteriorOrderCore` | 369 | integrated-verified | `≻` order, posterior closed form, tempered start law, `M_n` | A6:133–159, 02:133–149, 272–289 |
| `WorstCaseCore` | 1,063 | integrated-verified | two-state witness, genealogy, sharpness, T = 1 bound | A6:826–863 |
| `Positive` | 336 | integrated-verified | Lemma P & order bridge to `Statement`; grid and `muT`/`Gbar` facts | A6:133–159, 345–360 |
| `ReversibilityCore` | 1,964 | integrated-verified | Lemma 0, Lemma 3, Lemma 4 on an abstract `ModelSpec` | A6:27–48, 160–177, 272–326 |
| `WorstCase` | 1,334 | integrated-verified | full proof `thm_smc_worst_case_proof` (6 conjuncts) | A6:826–863, 04:529–532 |
| `Invariance` | 1,085 | integrated-verified | bridge of Lemmas 0, 3, 4 to `Statement` objects | A6:27–48, 272–326 |
| `StreamMachine` | 1,399 | DRAFT, not yet compiled | Lemma 12 measurability of the concrete sampler; streams in `[0,1)`; Part 4 | A6:118, 605–621, 742–775 |
| `Structure` | 2,565 | DRAFT, not yet compiled (failed NOTS build, being fixed) | Lemma 2 (P1)–(P3): concrete island as an `AbstractFK.Flow.Run` | A6:230–271 |
| `Part123Bridge` | 585 | DRAFT, not yet compiled | Parts 1–3 and Part 5(a) rates from an FK run | A6:398–604, 622–635 |
| `Part5Bridge` | 1,450 | DRAFT, not yet compiled | Part 5(d) and its random-calibration form from FK runs + CLT core | A6:642–700, 777–804 |
| `NormalBridge` | 230 | DRAFT, not yet compiled | `normalLaw = multivariateGaussian`, `lemGauss_optionA`, Σ PSD, pooled CLT | A6:701–734 |
| `RandomGuardBridge` | 969 | DRAFT, not yet compiled | reductions: guarded delivery, Part 5(a)–(c), both random-calibration theorems | A6:622–641, 735–825 |

Totals: 14 integrated files 13,230 lines (12 helpers 12,151 + `Statement` 751 + `Proof` 328); 6 DRAFT files 7,198 lines.

---

## 3. Paper ↔ Lean correspondence

### 3.1 Paper → Lean (in the order of `A6_thm4.tex`)

| Paper unit | Lean module(s) | Principal Lean names |
|---|---|---|
| §`A6:setting`, "Objects of the statement" (A6:17–26, now a pointer paragraph to §2) | `Statement`, `PosteriorOrderCore`, `Positive` | `ValidData`, `Omega`, `mS`, `modelPrior`, `piPost`, `pipPost`, `hpmPost`, `pi0`, `qPhi`, `Mn` |
| Lemma `A6:lem0` statement (A6:27–39) | `Statement`; `ReversibilityCore`; `Invariance` | `drawBackward`; `RevCore.ModelSpec.lem0_samplerLaw`; `Invariance.lem0_samplerLaw` |
| "Rounds and records", Def. `A6:def-island` (A6:40–71) | `Statement` | `drawRound`, `RoundRecord`, `stageStep`, `termStep`, `islandRun` |
| (M1)–(M3) (A6:72–105) | `Statement`, `ListCatCore`, `AbstractStreamCore` | `IsIIDUniformStream`, `catIndex`, `catDraw`, `StreamCore.CatProgram` |
| (C1)–(C4) (A6:107–121) | `AbstractStreamCore`, `ListCatCore` | `catIndex_law`, `catIndex_interval`, `measurable_catIndex`, `cursor_le`; `measure_catDraw` |
| Conventions (A6:125–132) incl. l.122–123 "deterministic function" | — | not needed (see PD-T4-2, fixed in A6) |
| §`A6:pos`, Lemma `A6:lemP` | `PosteriorOrderCore`, `Positive` | `pi0_pos_of_mem_Omega`, `piPost_div_pi0_eq`, `one_le_Mn`, `Zev_eq_mS_empty_mul_Z0bar_mul_pi0_exp_d` |
| §`A6:pf-lem0` | `ReversibilityCore`, `Invariance` | `FTable_eq`, `D0_div_WK`, `reach_size`, `reach_j`, `outcomeProb_eq_of_valid`, `eq_canon_of_valid`, `lem0_samplerLaw` |
| §`A6:fresh`, Lemma `A6:lem1` (a)(b)(c) | `AnalyticHelpers`, `AbstractStreamCore`, `ListCatCore` | `fresh_variates`, `freezing`; `StreamCore.fresh_block_law`, `freezing`, `prefix_product`, `joint_product`; `ListCatCore.fresh_at_stop`, `catDraw_at_stop` |
| §`A6:struct`, Lemma `A6:lem2` (P1)(P2)(P3) | DRAFT `Structure` | `start_population_law`, `interior_kernel_law`, `terminal_kernel_law`, `terminal_proposal_law`, `islandFlowRun`, `islandFlowRun_evidence`, `islandFlowRun_estimate` |
| §`A6:inv`, Lemma `A6:lem3` | `ReversibilityCore`, `Invariance` | `gibbsKer_rev`, `uswapKer_rev`, `nswapKer_rev`, `indepKer_rev`, `roundKer_invariant`, `Kphi_invariant`; `sum_stepProb_indep`, `Kker_qPhi_invariant`, `KTker_sum_eq_one` |
| Lemma `A6:lem4` | `ReversibilityCore`, `Invariance` | `lem4a`, `lem4b`, `lem4c`; `piBar_hRec_eq_pipPost`, `piBar_fVec_zero`, `piBar_fVec_succ`, `abs_fVec_le_one` |
| §`A6:resc`, Lemma `A6:lem5` | `AbstractFeynmanKac`, `Positive` | `Flow.lem5`, `Dynamics.lem5`, `lem5_terminal`, `zeta_eq_tilt`; `Positive.muT_mul_Gbar_eq`, `prod_Gbar_eq` |
| Backward functions, Lemma `A6:lem6` | `AbstractFeynmanKac` | `lem6_telescope`, `lem6_forecast`, `Run.lem6_condMean`, `lem6_condVar`, `lem6_orthogonal`, `lem6` |
| §`A6:part1` | `AbstractFeynmanKac`; DRAFT `Part123Bridge` | `Dynamics.part1`, `pooled_part1`; `part1_of_fk_run` |
| §`A6:part2`: Variance | `AbstractFeynmanKac` | `second_rec`, `second_bound`, `V_le`, `part2_variance`, `variance_rec`, `pooled_variance_indep` |
| Lemma `A6:lemHoeff`, Lemma `A6:lem8` | `AnalyticHelpers`, `AbstractFeynmanKac` | `hoeffding_mgf_le`; `lemHoeff` (l.347), `Run.lem8`, `lem8_tails` |
| First tail of Part 2 | `AbstractFeynmanKac` | `evidence_hoeff`, `gaussian_tail` |
| Lemma `A6:lem9` (a)(b) | `AnalyticHelpers`, `AbstractFeynmanKac` | `exp_convex_triangle_le`, `psiPlus_iter_le`, `psiMinus_iter_ge`; `lem9`, `evidence_exp_plus`, `evidence_exp_minus` |
| Second and third tails of Part 2; any-dependence tail | `AbstractFeynmanKac`, `AnalyticHelpers` | `upper_evidence_tail`, `lower_evidence_tail`, `part2`, `support_lower_tail`, `pooled_tails`; `upper_tail_opt_identity`, `lower_tail_opt_identity` |
| §`A6:part3`, Lemma `A6:lem10` (H)(B) | `AbstractFeynmanKac` | `lem10_H_upper`, `lem10_B_upper`, `lem10`, `inclusion_exponent` |
| Proof of Part 3 (simultaneous, MPM, MSE, bias) | `AbstractFeynmanKac`, `AnalyticHelpers`; DRAFT `Part123Bridge` | `epsilonStar`, `part3`, `simultaneous`, `median_decision`, `mse`, `layer_cake_sq`, `bias`, `bias_rate`, `pooled_mse`, `pooled_bias_bound`; `part3_of_fk_run` |
| §`A6:part4` | DRAFT `StreamMachine`; `Positive` | `island_draws_miss_le`, `thm_smc_part4_of_backward`; `hpmPost_eq_of_mem_scored` |
| §`A6:part5` (a)(b)(c) | `RandomCalibCore`; DRAFT `Part123Bridge`, `RandomGuardBridge` | `ae_tendsto_zero_of_exp_tail`, `ae_eventually_not_of_geom_tail`, `mpm_eventually_eq_of_tendsto`; `part5a_rates_of_fk_run`; `part5_abc_of_fixedN` |
| (d) Σ (`A6:e-Sigma`) | `Statement`, `AbstractCltCore`; DRAFT `Part5Bridge`/`NormalBridge` | `sigmaMat`; `AbstractCLT.sigma`, `sigma_posSemidef`; `sigmaMat_eq_abstract_sigma`, `fk_sigma_eq_sigmaMat`, `sigmaMat_posSemidef` |
| (d) Step 1 | `AbstractCltCore` | `mean_square`, `inMeasure_of_mean_square`, `Horizon.estimate_ms`, `predicted_consistent`, `mass_consistent` |
| (d) Step 2 | `AbstractCltCore` | `variance_inMeasure`, `variance_bounds`, `StageArray.variance_limit`, `projected_variance_consistent` |
| (d) Step 3 | `AbstractCltCore` | `phase_taylor_three`, `exp_neg_taylor`, `particleCF_error`, `iid_particleCF`, `frozen_stage`, `integrated_stage` |
| (d) Step 4 | `AbstractCltCore` | `stage_induction`, `phase_perturbation`, `replace_variance`, `scalar_clt`, `prefix_clt` |
| (d) Step 5 (vector, `1/z_T → 1/c`, pooled) | `AbstractCltCore`; DRAFT `Part5Bridge` | `terminal_projection`, `normalized_charFun`, `smc_vector_clt`, `pooled_limit`, `independent_copies_limit`; `fk_vector_clt`, `island_clt_of_runs`, `part5d_of_runs` |
| "Weak convergence and normal laws", Lemma `A6:lemG` | — | **not needed** (see §5, PD-T4-3: dropped from the paper by A-F1); only the definition of $\Rightarrow$ (A6:702) and (G3) are used, via `normalLaw`, `normalLaw_eq`, `normalLaw_charFun` |
| Lemma `A6:lemGauss` | `AbstractCltCore`; DRAFT `NormalBridge` | `gaussian_limit` (Lévy route); `lemGauss_optionA` |
| §`A6:random`, Spaces, Lemma `A6:lem12` | `Statement`, `AbstractStreamCore`, `ListCatCore`; DRAFT `StreamMachine` | `GridSpace`, `GridL`, `Calib`; `measurable_runFinite`, `measurable_history_fiber`; `measurable_catDraw_fixedLabels`; `measurable_Wr_grid`, `measurable_pipHatR_grid`, `measurable_Vtil_grid`, `measurable_draws_miss_grid` |
| Parts 1–4 (random calibration) | `RandomCalibCore`; DRAFT `RandomGuardBridge` | `condProbLE_of_indep`, `condMeanLE_of_indep`, `condMeanEq_of_indep`, `condAbsMeanLE_of_indep`; `random_calib_fixedN_of_fixed` |
| Part 5 (random calibration) | `RandomCalibCore`; DRAFT `RandomGuardBridge`, `Part5Bridge` | `measurable_condLaw`, `disintegrate_condLaw`, `ae_tendsto_zero_of_random_exp_tail`, `ae_eventually_not_of_random_geom_tail`; `random_calib_asymp_of_fixed`; `condLawIsland_clt`, `condLawPool_clt`, `random_calib_part5d_clt` |
| §`A6:guard` | `RandomCalibCore`; DRAFT `RandomGuardBridge` | `guarded_event_le`, `guarded_lintegral_le_integral`, `guarded_sq_lintegral_le_evariance`; `guarded_of_parts124` |
| §`A6:worst`: the class | `Statement`, `WorstCase` | `WorstCaseInstance`, `wcPmf`; `WorstCase.dyn`, `histRun`, `markov` |
| Claim 1 | `WorstCaseCore`, `WorstCase` | `claim1_sharpness`, `VarW_eq`, `tendsto_VarW`, `lineageSplitProb_eq`; `wcVar_le`, `sharp_var` |
| Claim 2 | `WorstCaseCore`, `WorstCase` | `claim2`, `claim2_M_eq_one`, `probWle_eq`; `sharp_tail` |
| Consequences (A6:860–863) | `WorstCaseCore`, `WorstCase` | `consequence_half`, `consequence_epsB`; `tail_wc`, `tail_wc_ell`, `epsB_le` |
| Glue: Lean `Statement` objects → abstract cores, then `Proof.lean` bodies | Wave 4 | **not yet formalised (Wave 4 glue)** for all nine bodies; `thm_smc_worst_case` already has its full proof `WorstCase.thm_smc_worst_case_proof` (not yet wired into `Proof.lean`) |

### 3.2 Lean main theorem → statement clauses (`04`)

| Main theorem (`Proof.lean` line) | Clauses of `thm:smc` |
|---|---|
| `thm_smc_part1` (l.20) | Part 1, 04:451–453 (with standing conditions 04:445–449) |
| `thm_smc_part2` (l.38) | Part 2, 04:455–466 |
| `thm_smc_part3` (l.67) | Part 3, 04:468–481 |
| `thm_smc_part4` (l.94) | Part 4, 04:484–491 |
| `thm_smc_part5` (l.114) | Part 5 (a)–(d), 04:493–509 |
| `thm_smc_random_calib_fixedN` (l.147) | "Random calibration", Parts 1–4 sentence, 04:512–513 |
| `thm_smc_random_calib_asymp` (l.220) | "Random calibration", Part 5 sentences, 04:513–517 |
| `thm_smc_guarded` (l.270) | "Guarded delivery", 04:519–527 |
| `thm_smc_worst_case` (l.307) | "Worst case", 04:529–532 |
| (none) | "Scope", 04:534–535 (non-claim) |

---

## 4. Heavy steps (Lean lines per paper step)

Lean lines are counted from declaration line ranges inside each file (≈, includes comments/blank lines); DRAFT files
included. Paper lines are the line span in `A6` (the "Paper lines" and "Lean/paper" columns are still the OLD 1003-line counts, not recomputed).

| # | Paper step (A6 lines) | Lean lines (where) | Paper lines | Lean/paper |
|---:|---|---|---:|---:|
| 1 | Parts 1–3 incl. Lemmas 5, 6, 8, 9, 10 (327–604) | ≈3,500 (`AbstractFeynmanKac` 2,512; `AnalyticHelpers` l.1–403; DRAFT `Part123Bridge` 585) | 308 | 11 |
| 2 | Stream machine: (M1)–(M3), (C1)–(C4), Lemma 1, Lemma 12 (72–124, 178–229, 742–758) | ≈2,990 (`AbstractStreamCore` 616; `ListCatCore` 760; `AnalyticHelpers` l.404–614; DRAFT `StreamMachine` 1,399) | 129 | 23 |
| 3 | Part 5(d) Steps 1–5 (642–700; Lemma `A6:lemGauss` NEW 722–732, OLD proof 815–862 replaced) | ≈2,920 (`AbstractCltCore` 1,242; DRAFT `Part5Bridge` 1,450; DRAFT `NormalBridge` 230) | 65 | 45 |
| 4 | Lemma 2 (P1)–(P3) (230–271) | 2,565 (DRAFT `Structure`) | 44 | 58 |
| 5 | Worst case (826–863) | 2,397 (`WorstCaseCore` 1,063; `WorstCase` 1,334) | 40 | 60 |
| 6 | Lemma 3 reversibility (274–301) | ≈1,610 (`ReversibilityCore` l.781–1705; `Invariance` l.259–940) | 29 | 55 |
| 7 | Lemma 0 backward sampler (27–39, 160–177) | ≈1,000 (`ReversibilityCore` l.38–780; `Invariance` l.1–258) | 34 | 29 |
| 8 | Random calibration, Parts 1–5 (759–804) | ≈840 (`RandomCalibCore` l.1–128; DRAFT `RandomGuardBridge` l.258–969) | 52 | 16 |
| 9 | Lemma P + order ≻ (133–159; 02:143) | 705 (`PosteriorOrderCore` 369; `Positive` 336) | 27 | 26 |
| 10 | Lemma 4 (302–326) | ≈400 (`ReversibilityCore` l.1706–1964; `Invariance` l.941–1085) | 25 | 16 |
| 11 | Part 5(a)–(c) (622–641) | ≈245 (`RandomCalibCore` l.129–232; DRAFT `RandomGuardBridge` l.198–257; DRAFT `Part123Bridge` l.504–585) | 22 | 11 |
| 12 | Guarded delivery (805–825) | ≈190 (`RandomCalibCore` l.233–256; DRAFT `RandomGuardBridge` l.34–197) | 23 | 8 |
| 13 | Part 4 (605–621) | ≈85 (DRAFT `StreamMachine` l.1315–1399) + `Positive.hpmPost_eq_of_mem_scored` | 18 | ≈5 |

Not counted: `Statement` (751) and `Proof` (328), which encode `04:444–536` and the setting of `02`/`03`.

**Why the top items are heavy, and whether a paper rewrite helps.**
- **Worst case (60×).** The paper's Claim 1 is a limit "as ε ↓ 0, a ↓ 0" argued in a few lines; Lean needs continuity of
  finite-sum history laws in ε, an exact genealogy probability (`lineageSplitProb_eq`), and a second representation of the
  class's history law with its Markov property (`WorstCase.markov`) to plug it into the abstract FK engine. *A paper
  rewrite helps only a little*: stating the exact closed form of $\mathrm{Var}\,W_\varepsilon$ (Lean has `VarW_eq`) would
  shorten the paper's own argument, not the Lean one.
- **Lemma 2 (58×, DRAFT).** The paper reads (P1)–(P3) off "fresh variates" in a sentence per item; Lean must show that a
  cursor-threaded deterministic machine yields the stated conditional product laws (stopping indices at random cursors,
  record vs. state types at the last stage, and the particle-vs-round order permutation for (P3)). *Cursor threading and
  dependent types; a paper rewrite would not shorten it*, but stating (P3)'s execution order explicitly (rounds outer,
  particles inner, A6:57 and A6:266) is what Lean relies on — keep it.
- **Lemma 3 (55×).** One or two paper lines per move; Lean writes explicit kernels with all edge cases ($|S| \in \{0, p\}$,
  empty $N(j)\setminus S$, staying in $\Omega$ under the cap $K$), averages over $1/m_*!$ orders, marginalises the
  independence proposal ξ out of the record, and translates between two label encodings (`labelEquiv`, `σToEquiv`).
  *Bookkeeping; no paper change helps*, except to keep the ξ-marginalisation remark if the paper ever adds one.
- **Part 5(d) (45×).** The paper argues with conditional characteristic functions "in probability"; Lean builds an abstract
  martingale-array CLT (`Horizon`, `PredictionModel`, `CondIID`, `StageArray`) and then instantiates it from FK runs with
  `N = k+1` particles (`fk_*` definitions with `of_le`/`of_gt` index cases). *Measurability and index bookkeeping; the paper
  could state Steps 1–5 as one abstract lemma (as Lean does), which would shorten the paper too.*
- **Lemma 0 (29×).** `FTable` recursion identities, reachable residuals, and the bijection between outcome sequences and
  models (`canon`, `eq_canon_of_valid`). *Combinatorial bookkeeping; no paper change helps.*
- **Stream machine (23×).** Mathlib has no lemma for "adaptive reading of an iid sequence", and joint measurability on
  $\mathfrak C \times$ streams needs a countable disjoint union over $(T, N, L)$. *Missing Mathlib fact + measurability;
  no paper change helps.*

---

## 5. Shorter routes already taken in Lean; prose fixes; deviations

### 5.1 Departures to a shorter route

| Id | Paper location | What Lean does instead | Paper could adopt? |
|---|---|---|---|
| PD-T4-3 | Lemma `A6:lemG` (G2), (G4) and Steps A–E of the proof of `A6:lemGauss` (OLD A6:773–862; **dropped from the paper by commit A-F1**, now `A6:lemG` NEW 707–720 and `A6:lemGauss` NEW 722–732); the uniform $L^2$ bound (A6:693–694, kept) | Mathlib's Lévy continuity theorem `TendstoInDistribution.of_tendsto_charFun` with `charFun_multivariateGaussian` and `normalLaw = multivariateGaussian 0 Γ` (`AbstractCLT.gaussian_limit`, `normalLaw_eq`, `normalLaw_charFun`; DRAFT `NormalBridge.lemGauss_optionA`); covers singular PSD Σ | **Done in the paper (A-F1)**: (G2), (G4) and Steps A–E dropped (≈90 lines); `A6:lemGauss` is proved by Lévy's continuity theorem (Durrett Thm 3.10.5). Labels kept. |
| ABS-FK | Lemmas 5–10 and Parts 1–3 (A6:327–604) **and** the worst-case class (A6:826–863) | one abstract FK engine (`AbstractFeynmanKac`) at worst-case-class generality proves both; `WorstCase` instantiates `Dynamics.part1`, `part2_variance`, `evidence_B` for every `WorstCaseInstance` | **Yes**: one sentence in §`A6:worst` ("Lemmas 5–10 and Parts 1–3 use only (P1)–(P2) and invariance, so they hold for the class"); the paper already argues in that spirit |
| ABS-CLT | Part 5(d) Steps 1–5 (A6:642–700) | proved once as an abstract martingale-array vector CLT (`AbstractCLT.smc_vector_clt`, `pooled_limit`, `independent_copies_limit`), then instantiated | **Optional**: isolating Steps 1–4 as a lemma about a generic stage array would make §(d) shorter and the pooled statement a corollary |
| ABS-STREAM | Lemma 1 (a)–(c) and Lemma 12 for each kind of draw | one generic `CatProgram`/`StreamStep` machine proves fresh variates, freezing, product structure and measurability for all draw kinds at once | Already the paper's structure ((M2) → (C1)–(C4)); no change |
| HOEFF | Lemma `A6:lemHoeff` (A6:428) | Mathlib `hasSubgaussianMGF_of_mem_Icc` wrapped as `hoeffding_mgf_le` | Paper may cite Hoeffding's lemma instead of proving it (if it proves it) |
| COND | "holds conditionally on the calibration" (A6:759–804) | integrated forms `CondProbLE`/`CondMeanEq`/`CondMeanLE`/`CondAbsMeanLE` over measurable sets of calibrations (D-T4-11); no regular conditional probabilities needed | **Yes, optional**: phrase the conditional claims as integrated inequalities (one line) |
| POST | posterior closed form (`eq:posterior`) | reuses `joint_lintegral`, `postNum_univ_eq` of Theorems 1–3 (`Posterior/ClosedForm.lean`) | No change |

### 5.2 Proof-prose fixes (`CP1_thm4.md` §1.4)

| Id | Paper location | Issue → what Lean does | Paper action |
|---|---|---|---|
| PD-T4-1 | A6:579–582 (OLD 633–634: "If $\varepsilon_*=\varepsilon_B$, then $\varepsilon_B\le1$ by the definition"; the false sentence is gone) | false when $\varepsilon_H=\varepsilon_B>1$; Lean splits on $\varepsilon_B\le1 \wedge \varepsilon_B\le\varepsilon_H$ (`epsilonStar`, `AbstractFeynmanKac` l.1681): then $\varepsilon_*=\varepsilon_B\le1$ and Lemma 10(B); else $\varepsilon_*=\varepsilon_H$ and Lemma 10(H) | **Done in A6** (NEW 579–582): the case test is now "if $\varepsilon_B\le1$ and $\varepsilon_B\le\varepsilon_H$", as Lean `epsilonStar`; statement unchanged |
| PD-T4-2 | A6:122–123 (OLD 135: "scoring (S5) … deterministic functions of the results") | contradicted A6:771–775 (scored set may hold calibration models); Lean uses only $B_S^r$ and $\{S\notin\mathcal S\}\subseteq B_S^r$ with outer measure (D-T4-6) | **Done in A6** (NEW 122–123): now says "the compulsory scoring of the start draws and the independence proposals (S5) is a deterministic function of the results" |
| PD-T4-3 | see §5.1 (dropped from the paper by A-F1) | — | — |

### 5.3 Deviations `D-T4-*` (statement encodings; none weakens the statement)

| Id | Paper location | Lean | One-line reason |
|---|---|---|---|
| D-T4-1 | Condition D, 03:315, 02:218 | `ValidData`: all `p` columns non-constant | "`p` = retained predictors" made literal; `Exceptional D` needs two predictors |
| D-T4-2 | `eq:posterior` | `piPost`, `pipPost` = Bayes-formula `postProb`; closed form is a lemma | reuse of Thms 1–3 posterior |
| D-T4-3 | tie rule 02:143 | `lexLT` = `List.Lex (<)` on sorted index lists; `hpmPost` via `Classical.epsilon` | proof uses only that ≻ is a strict total order |
| D-T4-4 | blocks/graph/B (02:319, A6:24–25) | `BlockPartition` as a map, empty blocks allowed | stronger; avoids a partition type |
| D-T4-5 | (M2) outcome lists (A6:80–102) | fixed concrete lists for every draw kind | (M2) fixes that lists exist, not which; laws are invariant |
| D-T4-6 | S5 (03:343), A6:771–773 | `ScoredSpec` hypothesis; outer measure on $\{S\notin\mathcal S\}$ | scored set is outside the primary estimates, maybe unmeasurable |
| D-T4-7 | S6 (03:347), A6:811–814 | `GuardedSpec` hypothesis; generic $P(C\cap E^g)\le P(E)$ plus explicit Part 4 bounds | S6 as its consequence used by the proof |
| D-T4-8 | $0<W_*\le M_n$ (04:453) | on every outcome with stream entries in $[0,1)$ (`StreamInUnit`) and a.s. | a sure statement fails on a null set of streams |
| D-T4-9 | Var (04:455–459) | `evariance` (lower integral) | non-integrability cannot make the bound vacuous |
| D-T4-10 | $\Rightarrow$, Σ (04:505–508, A6:702, `A6:e-Sigma`) | bounded-continuous-test definition; `sigmaMat`, `PosSemidef` | definition as at A6:702; Σ explicit, depends on $(D,$ settings, grid$)$ only |
| D-T4-11 | Random calibration (04:512–517) | integrated conditional forms; $Q_N^g$ for every $g$ | avoids junk values and regular conditional laws |
| D-T4-12 | Worst case (04:529–530; A6:828–859) | exact history law `wcPmf`; witnesses on `Fin 2`; $M\ge1$ | stronger ("some finite set", $M>1$) |
| D-T4-13 | A6:861–863 | class-wide tail $P(\lvert W-1\rvert>s)\le\alpha$ stated explicitly | HQ Decision 2: include the "enough" claim |

---

## 6. Shared declarations with live consumers

### 6.1 Outside `SmcBvs/Thm4/` (must not be deleted, renamed or moved)

Only two Thm4 files import non-Thm4 `SmcBvs` modules directly: `Statement` (`SmcBvs.Posterior.ClosedForm`,
`SmcBvs.Probability.Gaussian`) and `PosteriorOrderCore` (`SmcBvs.Posterior.ClosedForm`). All other Thm4 files import
Mathlib and/or Thm4 modules only, and reach the names below through `Statement`. "Users" lists files that use the name
(word match, checked by `grep`; matches in Mathlib-only files that define their own homonyms, e.g. `RevCore.ModelSpec.Omega`,
`RevCore.ModelSpec.WK`, are excluded).

| Module (`Lean/SmcBvs/…`) | Declaration (line) | Thm4 users |
|---|---|---|
| `Model/Data.lean` | `Data` (23) | `Statement`, `Proof`, `PosteriorOrderCore`, `Positive`, `Invariance`; DRAFT all six |
| | `xcol` (28), `IsConstVec` (40) | `Statement`, `PosteriorOrderCore` |
| | `yraw` (31) | `Statement` |
| | `retained` (45) | `Statement`, `PosteriorOrderCore`, `Positive`, `Invariance` |
| | `pret` (48) | `Statement`, `PosteriorOrderCore`, `Positive`, `Invariance`; DRAFT `StreamMachine` |
| `Prior/ModelPrior.lean` | `wPrior` (20) | `Statement`, `Invariance`; DRAFT `StreamMachine` |
| | `capK` (23) | `Statement`, `Positive`, `Invariance` |
| | `varpi` (26) | `Invariance` (and via `varpi_eq` in `PosteriorOrderCore`) |
| | `Omega` (34) | `Statement`, `Proof`, `PosteriorOrderCore`, `Positive`, `Invariance`; DRAFT `StreamMachine`, `Structure`, `Part123Bridge`, `Part5Bridge`, `RandomGuardBridge` |
| | `modelPrior` (38) | `Statement`, `PosteriorOrderCore`, `Positive`, `Invariance` |
| `Prior/Lemmas.lean` | `WK` (26), `varpi_eq` (28), `wPrior_pos` (30) | `PosteriorOrderCore` |
| `Posterior/Basic.lean` | `postNum` (44), `DrawEvent` (type of events) | `PosteriorOrderCore` |
| | `postProb` (49) | `Statement`, `PosteriorOrderCore` |
| `Posterior/ClosedForm.lean` | `mS` (226) | `Statement`, `PosteriorOrderCore`, `Positive`, `Invariance`; DRAFT `StreamMachine`, `Structure` |
| | `mS_pos` (239), `WK_pos` (352), `modelPrior_nonneg` (359), `joint_lintegral` (388), `postNum_univ_pos_lt_top` (413) | `PosteriorOrderCore` |
| | `postNum_univ_eq` (399) | `Statement` (docstring), `PosteriorOrderCore` |
| `Probability/Gaussian.lean` | `stdGaussPi` (24) | `Statement` (`normalLaw`) |

### 6.2 Inside `SmcBvs/Thm4/`: cross-module interfaces

| Consumer ← provider | Key names consumed |
|---|---|
| every module except the Mathlib-only cores ← `Statement` | the statement objects (`ValidData`, `SamplerSettings`, `Calib`, `GridL`, `islandRun`, `Wr`, `pipHatR`, `stepProb`, `Rker`, `Kker`, `KTker`, `sigmaMat`, `normalLaw`, `Vtil`, `condLawIsland`, `ScoredSpec`, `GuardedSpec`, `WorstCaseInstance`, `wcPmf`, …) |
| `Proof` ← `Statement` | all definitions of the 9 statements |
| `Positive` ← `PosteriorOrderCore` | `lexLT_*`, `modelGtOf_*`, `existsUnique_isSuccMax`, `succMax_eq_of_mem_subset`, `postProb_singleton_eq`, `pipPost_eq_sum`, `pi0_*`, `qPhi_*`, `gammaPhi_*`, `piPost_div_pi0_le_Mn`, `one_le_Mn`, `Zev_pos`, `Zev_eq_mS_empty_mul_Z0bar_mul_pi0_exp_d` |
| `Invariance` ← `ReversibilityCore` | `RevCore.ModelSpec` (+ `.FTable`, `.eBlock`, `.D0`, `.pi0`, `.gammaPhi`, `.Z0bar`, `.card_Order`, `.FTable_eq`, `.eBlock_eq_of_le`), `RevCore.StepLabel`, `RevCore.chainProb`, `chainProb_sum_one`, `chainProb_marginal` |
| `Invariance` ← `Positive` | `qPhi_one_eq_piPost`, `pret_eq`, `retained_eq_univ`, `piPost_eq`, `piPost_nonneg`, `piPost_sum_eq_one`, `pipPost_eq_sum`, `pipPost_mem_Icc`, `pi0_nonneg`, `pi0_eq_zero_of_not_mem`, `mS_pos_of_valid`, `Kc_eq` |
| `WorstCase` ← `AbstractFeynmanKac` | `AbstractFK.Law` (+ `.point`), `Dynamics`, `Flow.history`, `Flow.Past`, `Flow.z`, `Flow.Population`, `empirical`; `Dynamics.part1`, `part2_variance`, `evidence_B` (per docstring) |
| `WorstCase` ← `WorstCaseCore` | `pi0`, `gPot`, `fPot`, `empMean`, `dW`, `wt`, `pathProb`, `pathEvid`, `histProb`, `grid` (+ `grid_zero`/`_last`/`_incr`/`_lt_one`), `VarW`, `EW2`, `probWle`, `W_eps`, `iSup_ratio`, `consequence_epsB` |
| DRAFT `StreamMachine` ← `ListCatCore` | `Machine`, `Stream`, `StreamStep` (+ `.pure`), `catDraw`, `catIndex`, `seqMap`, `drawOrder`, `History`, `measurable_catIndex`, `measurable_catDraw_fixedLabels`, `measurable_seqMap_discrete`, `measurable_foldl`, `fresh_coord`, `drawOrder_perm_cursor`, `catDraw_cursor`, `catDraw_index`, `catIndex_lt` |
| DRAFT `StreamMachine` ← `Positive` | `pi0_nonneg`, `pi0_sum_eq_one`, `piPost_le_Mn_mul_pi0`, `one_le_calT`, `one_le_calN`, `one_le_Mn`, `mS_pos_of_valid`, `hpmPost_mem_Omega`, `hpmPost_eq_of_mem_scored`, `gammaPhi_pos_of_mem_Omega`, `Zev_pos`, `Z0bar_pos` |
| DRAFT `StreamMachine` ← `AbstractStreamCore` | imported; no qualified `StreamCore.` use found (UNVERIFIED whether any opened name is used) |
| DRAFT `Structure` ← `ListCatCore` | `bind`, `catStep`, `drawOrder`, `drawOrder_uniform`, `drawOrder_perm_cursor`, `measurable_catIndex`, `fresh_tail_at_stop`, `fresh_coord`, `catIndex_lt`, `catDraw_mem`, `catDraw_index`, `catDraw_cursor`, `History.coord` |
| DRAFT `Structure` ← `AbstractFeynmanKac` | `open SmcBvs.Thm4.AbstractFK`: `Model`, `Grid`, `Dynamics`, `Flow.Run` (unqualified) |
| DRAFT `Structure` ← `Positive` | `one_le_calN`, `one_le_calT`, `one_le_glT`, `gridAt_zero`, `gridAt_last`, `pi0_*`, `gammaPhi_pos_of_mem_Omega`, `Z0bar_pos`, `Mn_eq_exp_dMax_div`, `qPhi_one_eq_piPost`, `Zev_eq_mS_empty_mul_Z0bar_mul_pi0_exp_d`, `mS_pos_of_valid` |
| DRAFT `Part123Bridge` ← `AbstractFeynmanKac`, `Positive` | `open AbstractFK` (Model/Grid/Dynamics/Flow.Run and Parts 1–3 lemmas); `one_le_calN`, `qPhi_one_eq_piPost`, `pi0_*`, `one_le_glT`, `one_le_Mn`, `Zev_pos`, `Z0bar_pos`, `Mn_eq_exp_dMax_div` |
| DRAFT `Part5Bridge` ← `AbstractFeynmanKac` | `AbstractFK.Model`, `Grid`, `Dynamics`, `Flow`, `Flow.Run`, `Flow.history`, `Law` (+ `mean_map`, `mean_const`, `nonneg`), `terminalTest`, `empirical`, `Dynamics.lawAt`, `back_step`, `sumU_eq_sum` |
| DRAFT `Part5Bridge` ← `AbstractCltCore` | `AbstractCLT.smc_vector_clt`, `sigma`, `sigma_apply`, `sigma_posSemidef`, `normalLaw`, `centered`, `terminalTest`, `particleVector`, `rescalePips`, `Vector`, `CondIID`, `Horizon` |
| DRAFT `Part5Bridge` ← `Positive` | `muT_eq_zero_of_not_mem`, `muT_sum_eq_one`, `muT_nonneg`, `pi0_*`, `one_le_glT`, `qPhi_one_eq_piPost`, `pipPost_mem_Icc`, `Z0bar_pos`, `Mn_eq_exp_dMax_div` |
| DRAFT `NormalBridge` ← `AbstractCltCore` | `gaussianCF`, `gaussian_limit`, `charFun_map_integral`, `normalLaw`, `normalLaw_eq`, `normalLaw_charFun`, `sigma`, `sigma_apply`, `sigma_posSemidef`, `centered`, `pooled_limit` |
| DRAFT `RandomGuardBridge` ← `RandomCalibCore` | `open RandomCalibCore`: `condProbLE_of_indep`, `condMeanLE_of_indep`, `condMeanEq_of_indep`, `condAbsMeanLE_of_indep`, `measurable_condLaw`, `disintegrate_condLaw`, Borel–Cantelli lemmas, `guarded_*` |
| DRAFT `RandomGuardBridge` ← `PosteriorOrderCore` | `pi0_sum_eq_one`, `pi0_nonneg`, `pi0_pos_of_mem_Omega`, `one_le_Mn`, `gammaPhi_pos_of_mem_Omega`, `Zev_pos`, `existsUnique_isSuccMax`, `succMax_eq_of_mem_subset` |

**Overlaps to resolve at Wave 4 (Lean-internal, no paper action).** `Structure`, `Part123Bridge` and `Part5Bridge` each
define their own `State`, `concreteModel`, `concreteGrid`, `concreteDynamics` and kernel hypothesis structure
(`KernelStepHyp` / `KernelInvHyp`); `NormalBridge` and `Part5Bridge` both define `normalLaw_eq_abstract_normalLaw`,
`sigmaMat_eq_abstract_sigma`, `sigmaMat_posSemidef`, `vtilPool_eq_avg` and the pooled-CLT lemmas (in different
namespaces); `AbstractCLT.normalLaw` duplicates `SmcBvs.normalLaw` (proved equal in DRAFT bridges); `Positive` re-exports
`PosteriorOrderCore`. These are merge candidates, not paper dependencies.
