# THEORY_HANDOFF — Theorem 4 (`thm:smc`): what the Lean side depends on

A6 line numbers refer to `A6_thm4.tex` at main `febc8bdbc` (844 lines; theory commits A, A-F1 and B); refreshed 2026-12-09.

**Status: FINAL.** Lean Theorem 4 is frozen at tag `lean-thm4-original` = `d4274727463b6adef4462ed8da154585858f623c`: cold FINAL `check.sh` PASS (NOTS job 3169017), fresh-verifier PASS, merged to main. 9 main theorems (`thm_smc_*`), 0 `sorry`, axioms `[propext, Classical.choice, Quot.sound]`. The tag covers 25 modules (22,523 lines), `AnalyticHelpers` among them. One further module, `NonVacuity.lean` (308 lines, non-vacuity witnesses for the nine mains; see `Lean/CP1_thm4.md` §3), was merged to main later (gated tree `983cdcac8`, cold FINAL NOTS job 3170908, verifier 3171397 PASS); it is additive and `Statement.lean` and `Proof.lean` are byte-identical to the tag. So `Lean/SmcBvs/Thm4/` on main had 26 modules and 22,831 lines. **Post-freeze trim of 2026-12-09** (branch `lean/trim-thm4`; record in `Lean/tasks/TRIM/STATUS.md`): it deletes `AnalyticHelpers` (no module imported it but the root `SmcBvs.lean`), defines the concrete Feynman–Kac layer once (in `Structure`; §6.2) and drops the file-wide `maxHeartbeats` options of `StreamMachine` and `GlueBackward`. No statement of any main changed: `Statement`, `Proof`, `NonVacuity`, `Structure` and all of `Thm5/` are byte-identical to main before the trim. So `Lean/SmcBvs/Thm4/` after the trim has 25 modules and 21,745 lines (§2); every name below is a declaration of that tree (`NonVacuity` adds only the witnesses `thm4_nv_*` and the helpers in `SmcBvs.Thm4.NV`). The Wave-4 assembly (`GlueBackward`, `GlueKernel`, `GlueRuns`, `GlueStreams`, `MainFixed`, `MainRandom`; plan in `Lean/tasks/THM4/WAVE4_ASSEMBLY.md`) is done: `Proof.lean` proves all nine mains. The paper-side commits A, A-F1 and B (R1–R4) are in A6 (B is described in `Theory_work/Dept/p1b/thm4/LEAN_CORRESPONDENCE_B.md`; the old → new line maps are `HANDOFF_STEPMAP.md` for OLD 1003 → 863 and §1 here for the 844-line numbering).

**For whom.** The Theory pod revising `Manuscript/jrssb_draft/appendix/A6_thm4.tex` after the Lean freeze, and any reader of the frozen Lean. The lock list (§1) records the items of A6 that the Lean tree encodes or cites. A change to one of them (a statement, a labelled display, a constant, a label) needs a matching change of the Lean; prose inside a proof may change when the argument and the cited items stay.

**Conventions.**
- `A6` = `appendix/A6_thm4.tex`, `04` = `sections/04_main_results.tex`, `02` = `sections/02_model_method.tex`,
  `03` = `sections/03_assumptions.tex` (all under `Manuscript/jrssb_draft/`). The `02`, `03`, `04` line numbers were read at `8e1d9766e`; the cited labels are still on the same lines at `febc8bdbc`.
- Lean modules are under `Lean/SmcBvs/Thm4/`.
- Namespaces: `Statement`/`Proof` = `SmcBvs`; `AbstractFeynmanKac` = `SmcBvs.Thm4.AbstractFK`;
  `AbstractCltCore` = `…AbstractCLT`; `AbstractStreamCore` = `…StreamCore`; `ListCatCore` = `…ListCatCore`;
  `ReversibilityCore` = `…RevCore`; `PosteriorOrderCore` = `…PosOrderCore`; `Positive`, `Invariance`, `WorstCase`,
  `WorstCaseCore`, `RandomCalibCore`, `Part123Bridge`, `Part5Bridge`, `RandomGuardBridge`, `StreamMachine`, `Structure` = `SmcBvs.Thm4.<ModuleName>`;
  `GlueBackward`, `GlueKernel`, `GlueRuns`, `GlueStreams`, `MainFixed`, `MainRandom` = `SmcBvs.Thm4.Wave4`;
  `NonVacuity` (merged after the tag) = `SmcBvs.Thm4.NV` for its helpers and `SmcBvs` for the `thm4_nv_*` witnesses.
- Line numbers in `CP1_thm4.md` that point to `02` (`eq:Mn` "l.266–268", `sec:set-smc` "l.205–330") and to `04` (item
  lines "l.452" etc.) are **stale by 1–20 lines**; the numbers below are current. The labels themselves are unchanged.
- Commit B (R1–R4) changed A6 as follows: R1 restates `A6:e-exb` for every horizon (Lemma 9(c) now follows from (b) at `t=T-1`); R2 moves `\mathcal A_N` and `A6:e-tail` into the proof of Part 3 (Part 5 cites them); R3 treats random calibration through one conditional-law kernel `\mathcal K` for Parts 1–5 (heads kept); R4 drops the unused hypotheses of `A6:lemGauss` ("finitely many values", uniform `L²` bound) and the sentences that checked them.

---

## 1. LOCK LIST (binding)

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
| `A6:lem1` | A6:184 | CP1 §2.2, PLAN | (a) `ListCatCore.fresh_at_stop`, `catDraw_at_stop`; `StreamCore.fresh_block_law`; (b) `StreamCore.freezing`; (c) `StreamCore.prefix_product`, `joint_product` (`StreamCore` = `AbstractStreamCore`; the paper-form twins `fresh_variates` and `freezing` of `AnalyticHelpers` were deleted in the trim) |
| `A6:struct` | A6:230 | PLAN | — |
| `A6:lem2` | A6:236 | CP1 §2.2, PLAN | `Structure.start_population_law` (P1), `interior_kernel_law`/`terminal_kernel_law` (P2), `terminal_proposal_law`; (P3) only through its consequence `StreamMachine.island_draws_miss_le` (the miss-event bound, not the joint iid law) |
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
| `A6:lemHoeff` | A6:428 | CP1 §2.1 | `lemHoeff` (`AbstractFeynmanKac` l.347; twin `hoeffding_mgf_le` deleted in the trim) |
| `A6:lem8` | A6:436 | PLAN | `AbstractFK.Flow.Run.lem8`, `lem8_peel`, `lem8_tails` |
| `A6:lem9` | A6:463 | — | `triangle_exp` (a); `psi_plus_iterate`, `psi_minus_iterate` (b) (`AbstractFeynmanKac` l.876, 828, 851); `AbstractFK.Flow.Run.lem9`, `lem9_iterate` |
| `A6:e-ex`, `A6:e-exb`, `A6:e-exc` | A6:470, 474, 478 | (items of Lemma 9; `A6:e-exb` restated for every horizon by commit B-R1) | `AbstractFK.Flow.Run.lem9_conditional`, `lem9_iterate`, `lem9` |
| `A6:e-psi` | A6:503 | — | `AbstractFK` `psi_plus_iterate`, `psi_minus_iterate` (twins `psiPlus_iter_le`, `psiMinus_iter_ge` deleted in the trim) |
| `A6:part3` | A6:534 | PLAN | `AbstractFK` `part3`, `simultaneous`, `mse`, `bias` |
| `A6:lem10` | A6:536 | CP1 PD-T4-1 | `AbstractFK` `lem10`, `lem10_H_upper`, `lem10_B_upper` |
| `A6:part4` | A6:603 | PLAN | `StreamMachine.thm_smc_part4_of_backward`, `island_draws_miss_le`; `Positive.hpmPost_eq_of_mem_scored` |
| `A6:part5` | A6:620 | PLAN | see §3 |
| `A6:e-tail` | A6:577 (in the proof of Part 3; moved there from Part 5 by commit B-R2, body byte-identical, Part 5 cites it) | — | `RandomCalibCore.ae_tendsto_zero_of_exp_tail`; `Part123Bridge.part5a_rates_of_fk_run` (the display for every `s` and `N`, with `x = s√N`) |
| `A6:e-Sigma` | A6:636 | CP1 P5-d, D-T4-10, `Statement` docstring | `sigmaMat`, `covFin`, `fVec` (`Statement`); `AbstractCLT.sigma`; `Part5Bridge.fk_sigma_eq_sigmaMat` |
| `A6:e-ms` | A6:643 | — | `AbstractCLT.mean_square`, `Horizon.estimate_ms` |
| `A6:e-cf` | A6:661 | — | `AbstractCLT.particleCF_error`, `integrated_stage` |
| `A6:lemG` | A6:697 | CP1 PD-T4-3 (dropped) | **none** (not formalised; see §5) |
| `A6:lemGauss` | A6:712 | CP1 PD-T4-3 (dropped in the paper by A-F1), PLAN | `AbstractCLT.gaussian_limit`; `Part5Bridge.normalLaw_eq_abstract_normalLaw` |
| `A6:random` | A6:724 | PLAN | `RandomCalibCore`, `RandomGuardBridge` |
| `A6:lem12` | A6:731 | CP1 §2.2, PLAN | `ListCatCore.measurable_catDraw`, `measurable_seqMap` (twins `StreamCore.measurable_runFinite`, `measurable_history_fiber`); `StreamMachine.measurable_Wr_grid`, `measurable_Vtil_grid`, `measurable_draws_miss_grid` |
| `A6:guard` | A6:786 | PLAN | `RandomCalibCore.guarded_event_le`, `guarded_lintegral_le_integral`, `guarded_sq_lintegral_le_evariance`; `RandomGuardBridge.guarded_of_parts124` |
| `A6:worst` | A6:807 | `WorstCaseCore` docstring | `WorstCaseCore`, `WorstCase.thm_smc_worst_case_proof` |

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
| (C1)–(C4) | A6:109, 110, 112, 118 | `AbstractStreamCore` | (C1) `StreamCore.catIndex_law`, `ListCatCore.measure_catDraw`; (C2) `StreamCore.catIndex_interval`; (C3) `StreamCore.measurable_catIndex`; (C4) `StreamCore.cursor_le`, `StreamMachine.islandRun_draws_length` |
| Lemma 1 (a) fresh variates, (b) freezing, (c) product structure | A6:186, 188, 191 | CP1, PLAN | see `A6:lem1` row |
| (P1), (P2), (P3) of Lemma 2 | A6:238, 239, 243 (proofs :249, :251/:260, :266) | CP1, PLAN | `Structure` (see `A6:lem2` row) |
| Lemma 4 (a), (b), (c) | A6:305, 306, 307 | `ReversibilityCore` | `RevCore.lem4a`, `lem4b`, `lem4c` |
| Lemma 6 (a)–(d) | A6:378, 379, 381, 383 | — | `AbstractFK.Flow.lem6_telescope`, `Run.lem6_measurable`, `lem6_condMean`/`lem6_orthogonal`, `lem6_forecast` |
| Lemma 9 (a), (b) | A6:463–514 (b at :499, (c) at :512) | — | see `A6:lem9` row |
| Lemma 10 (H), (B) | A6:542, 543 | CP1 PD-T4-1 | `AbstractFK` `lem10_H_upper`, `lem10_B_upper` |
| "Proof of Part 3" case split | A6:574–582 (head :574, $\mathcal A_N$ and `A6:e-tail` :575–580, case test :581–582) | CP1 PD-T4-1 | `AbstractFK` `epsilonStar`, `part3` |
| Part 5 (a), (b), (c), (d) | A6:624, 629, 632, 635 | CP1 P5-a..d | §3 |
| Part 5(d) Steps 1–5 | A6:642, 649, 656, 665, 672 | PLAN, `AbstractCltCore` | `AbstractCLT` (§3) |
| (G1) and the first identity of (G3) of Lemma `A6:lemG` (the only items that survive; (G2), (G4) and the trace/Lipschitz clauses of (G3) were removed by A-F1) | A6:700, 701 | CP1 PD-T4-3 (dropped) | (G3): `charFun_multivariateGaussian`, `normalLaw_charFun`; (G1): none |
| Paragraphs "Spaces", "Parts 1--4", "Part 5" of §Random calibration | A6:726, 748, 764 | CP1 RC-1/RC-2, D-T4-11 | `GridSpace`, `GridL`, `Calib`; `CondProbLE`… ; `condLawIsland`, `condLawPool` |
| "The event of Part 4" ($B_S^r$, compulsory scoring) | A6:758–762 | CP1 D-T4-6, D-T4-11, PD-T4-2 | `StreamMachine.measurable_draws_miss`, `island_draws_miss_le` |
| Worst case: "The class", Claim 1, Claim 2, consequences | A6:809, 816, 836, 841–844 | CP1 WC-1..3, D-T4-12/13 | `WorstCaseInstance`, `wcPmf`; `WorstCaseCore.claim1_sharpness`, `claim2`, `consequence_half`, `consequence_epsB`; `WorstCase.sharp_var`, `sharp_tail`, `tail_wc` |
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
| $E_2 := (T+1)\min\{M_n^2, 8M_n\}/N$ | 04:476; A6:591 | `E2bound`; `E₂` (`AbstractFeynmanKac` l.1447) |
| bias bound $3(T+1)M_n/N$ | 04:480; A6:597 | `thm_smc_part3` last conjunct; `bias_rate` (`AbstractFeynmanKac` l.1449: `min{½√V, √(V·E₂)} ≤ 3(T+1)M/N`; twin `sqrt_eight_bound` deleted in the trim) |
| $N_{\pi_0} := N(T+L+5)$ (A6: $D$) | 04:484; A6:243 | `Npi0`; `IslandOut.draws` |
| $\Sigma$ (`A6:e-Sigma`) | A6:636–640 | `sigmaMat` |
| $\zeta_t$, $\zeta_T = c = 1/M$ | A6:340, 348, 360 | `zetaT`, `GammaOpT`; `AbstractFK.Model.zeta`, `Model.c` |
| $\Gamma_t$, $\mu_t$, $\bar\pi = \pi\mathbf K_T$ | A6:345–360 | `GammaOp`, `muT`, `piBar` |
| $H_t^g$ (backward functions), $Q_t$, $\bar G_t$ | A6:364–367 | `Hback`, `iterBack`, `Qop`, `QopT`, `Gbar` |
| $f_0 := 1$, $f_j := h_j - \mathrm{PIP}_j$ | A6:642 | `fVec` |
| $h_j$ (recording) | 02 `eq:zhat` area; A6 S4 | `hRec`, `enterState` |
| $\psi_+(u) = e^u-1$, $\psi_-(v) = 1-e^{-v}$ and iterates | A6:499, 503 | `ψplus`, `ψminus` (`AbstractFeynmanKac` l.819–820); iterates `psi_plus_iterate`, `psi_minus_iterate` (twins `psiPlus`, `psiMinus` deleted in the trim) |
| $m_* = p+B+2$; record $\rho$ | 02:319 ff.; A6:40–47 | `mStar`, `RoundRecord`, `TerminalRecord` |
| $\bar\kappa(T,N,L)$ | A6:118 | `StreamMachine.islandRun_draws_length`, `ListCatCore.StreamStep.cursor_bounds` (the draw-count bound (C4)) |
| $B_S^r$ | A6:758–762 | `StreamMachine.measurable_draws_miss` (event "no $\pi_0$-draw equals $S$") |
| $\mathfrak C$, $\mathfrak G$, $\mathsf G_T$ | A6:726–729 | `Calib`, `GridL`, `GridSpace` |
| $Q_N^g$ (conditional law kernel) | A6:780–783 (Part 5 (d) paragraph) | `condLawIsland`, `condLawPool`; `RandomCalibCore.measurable_condLaw`, `disintegrate_condLaw` |
| $\mathcal A_N$, $\delta_0$ | A6:575 ($\mathcal A_N$, in Part 3 since commit B-R2), A6:632 ($\delta_0$) | `AnyErrGt` (`Statement`); `RandomCalibCore.mpm_eventually_eq_of_tendsto` |

---

## 2. Module list with line counts

The 25 modules of `Lean/SmcBvs/Thm4/` after the post-freeze trim. History: tag `lean-thm4-original` (`d4274727`) = 25 modules including `AnalyticHelpers` (22,523 raw); plus the additive `NonVacuity` = 26 on main (22,831 raw, 19,127 code); the trim removes `AnalyticHelpers` and the duplicate Feynman–Kac layer = 25 (21,745 raw, 18,233 code). "Raw" = `wc -l` (comments and blank lines included); "code" = lines with comments, doc comments and blank lines removed. Both from `python Lean/scripts/lean_length.py --modules` on the trimmed tree (stdlib only, no build), restricted to `SmcBvs.Thm4.*`; whole library 187 modules, 93,032 raw, 75,791 code. Against the 26-module ledger of main, the rows of `Part123Bridge`, `Part5Bridge`, `StreamMachine`, `GlueKernel`, `GlueBackward` and `GlueRuns` changed and `AnalyticHelpers` is gone; the other 19 rows are unchanged. The A6 column is the part of A6 (844-line numbering) that the module formalises, read from the module's own top docstring where it names one and converted from OLD numbering through `HANDOFF_STEPMAP.md` and §1.

| Module | Raw | Code | Content | Paper |
|---|---:|---:|---|---|
| `Statement` | 751 | 419 | all definitions of the statement (data, prior, sampler, outputs, Σ, specs, worst-case class); frozen at CP1 | 04:444–536, 02, 03:310; A6 17–25 (objects), 40–70 (rounds, records, Def. `A6:def-island`), 636–640 (Σ), 809–814 (the class) |
| `Proof` | 331 | 262 | the nine `thm_smc_*` statements and their proofs, each by one `exact` of an assembly theorem (`MainFixed`, `MainRandom`, `WorstCase`) | 04:444–536 |
| `AbstractCltCore` | 1,242 | 1,071 | martingale-array vector CLT (`smc_vector_clt`, pooled limit), Σ, normal law, Lévy route `gaussian_limit` | A6 635–721 (Part 5(d), Steps 1–5, Pooled, `A6:lemG`, `A6:lemGauss`) |
| `RandomCalibCore` | 256 | 230 | independent-calibration integrated conditional forms, condLaw kernel, Borel–Cantelli lemmas, guarded inequalities | A6 620–633 (Part 5(a)–(c)), 748–806 (random calibration, guarded delivery) |
| `PosteriorOrderCore` | 369 | 297 | model order `≻`, posterior closed form, tempered start law, `M_n` | A6 133–159 (Lemma P); 02:133–149, 272–289 |
| `WorstCaseCore` | 1,063 | 828 | two-state witness, genealogy, sharpness, `T = 1` bound; standalone (imports only Mathlib) | A6 807–844 (§A.7.14); 04:529–533 |
| `WorstCase` | 1,334 | 1,137 | full proof `thm_smc_worst_case_proof` (six conjuncts) through the abstract FK engine | A6 807–844; 04:529–532 |
| `Positive` | 336 | 251 | Lemma P and the order bridge to `Statement`; grid and `muT`/`Gbar` facts | A6 133–159, 345–360 |
| `AbstractStreamCore` | 616 | 509 | adaptive categorical draws from one iid stream, stopping indices, fiberwise measurability (paper-form twin of `ListCatCore`). Compiled and frozen; imported by `Structure` and `StreamMachine`, no `StreamCore.` name is used there; `NonVacuity` and `Thm5.NonVacuity` also import it and use `StreamCore.uniform01` | A6 72–124, 178–229, 731–747 |
| `AbstractFeynmanKac` | 2,512 | 2,143 | abstract finite-state Feynman–Kac flow: Lemmas 5, 6, 8, 9, 10, Parts 1–3, island and pooled | A6 327–602 |
| `ReversibilityCore` | 1,964 | 1,552 | Lemma 0, Lemma 3, Lemma 4 on an abstract `ModelSpec` | A6 27–48, 160–176, 272–325 |
| `ListCatCore` | 760 | 660 | `List`-based `catIndex`/`catDraw`/`seqMap`/`drawOrder`; uniform order law; `StreamStep` monad | A6 72–121 ((M1)–(M3), (C1)–(C4)); 02:319 |
| `Invariance` | 1,085 | 911 | bridge of Lemmas 0, 3, 4 to the `Statement` objects | A6 27–48, 272–326 |
| `Part123Bridge` | 485 | 456 | Parts 1–3 and the Part 5(a) rate from an FK run (on `Structure`'s concrete FK layer) | A6 398–602, 620–627 |
| `RandomGuardBridge` | 969 | 906 | reductions from fixed calibration to guarded delivery and to both random-calibration theorems; Part 5(a)–(c) | A6 620–633, 724–806 |
| `Part5Bridge` | 1,347 | 1,165 | Part 5(d): FK runs to the CLT core (island, pooled), `sigmaMat`, conditional-law clauses of random calibration (on `Structure`'s concrete FK layer; keeps `State` and its `Nonempty` instance for Thm 5) | A6 635–689, 764–785 |
| `StreamMachine` | 1,398 | 1,248 | measurability and compulsory scoring of the concrete cursor-threaded sampler (Lemma 12, Part 4) | A6 118 ((C4)), 603–619, 731–762 |
| `GlueStreams` | 221 | 142 | Wave 4, GAP-8/9: transfer to the canonical stream space; stream-side bounds and draw-miss events | A6 726–762 (Spaces, Lemma 12, Parts 1–4, the event of Part 4) |
| `Structure` | 2,899 | 2,633 | the particle flow of the calibrated island sampler: Lemma 2 (P1)–(P3) as a run of the abstract FK flow | A6 230–271 (and the populations of Def. `A6:def-island`) |
| `GlueKernel` | 62 | 43 | Wave 4, GAP-5: `kernelStepHyp`, the kernel hypotheses `Structure.KernelStepHyp` from `Invariance` (the layer alignment of GAP-6 is gone: §6.2); still imports both bridges | A6 274–326 (Lemmas 3, 4) |
| `GlueBackward` | 911 | 773 | Wave 4, GAP-1 to GAP-4: the backward sampler at the level of stream traces (Lemma 0 with Lemma 1) | A6 27–39, 160–176, 184–228 |
| `GlueRuns` | 85 | 47 | Wave 4, GAP-7: `Structure.islandFlowRun` (Lemma 2) handed to `Part123Bridge` and `Part5Bridge` as it is | A6 236–271, 335 |
| `MainFixed` | 194 | 157 | assembly of the fixed-calibration mains: Parts 1–5 and guarded delivery | the proof of Theorem 4 in A6 as a whole (Parts 1–5, guarded delivery) |
| `MainRandom` | 247 | 206 | assembly of the two random-calibration mains on the canonical stream space | A6 726–785 (random calibration) |
| `NonVacuity` | 308 | 187 | non-vacuity witnesses of the nine mains (`D3`, `ss1`, `lam`; seven `thm4_nv_*` theorems, each followed by an `example` applying the main); not on the path of the mains. Merged to main after the tag (additive) | 04:444–536 (hypotheses of the nine `thm_smc_*`); `Lean/CP1_thm4.md` §3 |
| **Total (25 modules; 26 before the trim: 22,831 raw / 19,127 code; 25 at the tag, with `AnalyticHelpers`: 22,523 / 18,940)** | **21,745** | **18,233** | | |

Of the total, 21,745 − 751 − 331 − 308 = 20,355 raw lines are proof modules (`Statement`, `Proof` and `NonVacuity` excluded). `AbstractStreamCore` (616) is imported by `StreamMachine` and `Structure` but none of its declarations is used by the proof modules (only by `NonVacuity` and `Thm5.NonVacuity`, which use `StreamCore.uniform01`): it compiles at the tag and is kept as the paper-form twin of `ListCatCore` (§3.1). The other paper-form twin, `AnalyticHelpers` (614 lines, 30 declarations), was deleted in the trim: no module imported it but the root `SmcBvs.lean`. `NormalBridge` is not in the tree (it compiled but was not integrated; `Part5Bridge` carries the Gaussian/CLT bridge). Outside `Thm4/` the tree depends on `Posterior/ClosedForm.lean` and `Probability/Gaussian.lean` (§6.1).

---

## 3. Paper ↔ Lean correspondence

### 3.1 Paper → Lean (in the order of `A6_thm4.tex`)

| Paper unit | Lean module(s) | Principal Lean names |
|---|---|---|
| §`A6:setting`, "Objects of the statement" (A6:17–25, a pointer paragraph to §2) | `Statement`, `PosteriorOrderCore`, `Positive` | `ValidData`, `Omega`, `mS`, `modelPrior`, `piPost`, `pipPost`, `hpmPost`, `pi0`, `qPhi`, `Mn` |
| Lemma `A6:lem0` statement (A6:27–39) | `Statement`; `ReversibilityCore`; `Invariance`; `GlueBackward` | `drawBackward`; `RevCore.ModelSpec.lem0_samplerLaw`; `Invariance.lem0_samplerLaw`; `GlueBackward.drawBackward_answerMass`, `drawBackwardHyp`, `backwardLawHyp` |
| "Rounds and records", Def. `A6:def-island` (A6:40–71) | `Statement`, `Structure` | `drawRound`, `RoundRecord`, `stageStep`, `termStep`, `islandRun`; `Structure.stageState`, `terminalRows`, `interiorArray`, `terminalArray`, `island_inclusion` |
| (M1)–(M3) (A6:72–105) | `Statement`, `ListCatCore` (twin `AbstractStreamCore`) | `IsIIDUniformStream`, `catIndex`, `catDraw`; twin `StreamCore.CatProgram` |
| (C1)–(C4) (A6:107–121) | `ListCatCore`, `StreamMachine` (twin `AbstractStreamCore`) | `measure_catDraw`, `catStep`, `catIndex_eq_iff`, `measurable_catIndex`, `measurable_catDraw_fixedLabels`, `StreamStep.cursor_bounds`; `StreamMachine.islandRun_draws_length`; twins `catIndex_law`, `catIndex_interval`, `cursor_le` |
| Conventions (A6:125–132) incl. l.122–123 "deterministic function" | — | not needed (see PD-T4-2, fixed in A6) |
| §`A6:pos`, Lemma `A6:lemP` | `PosteriorOrderCore`, `Positive` | `pi0_pos_of_mem_Omega`, `piPost_div_pi0_eq`, `one_le_Mn`, `Zev_eq_mS_empty_mul_Z0bar_mul_pi0_exp_d` |
| §`A6:pf-lem0` | `ReversibilityCore`, `Invariance`, `GlueBackward` | `FTable_eq`, `D0_div_WK`, `reach_size`, `reach_j`, `outcomeProb_eq_of_valid`, `eq_canon_of_valid`, `lem0_samplerLaw`; `GlueBackward.subsets_mean`, `blockSizes_mean` |
| §`A6:fresh`, Lemma `A6:lem1` (a)(b)(c) | `ListCatCore`, `RandomCalibCore` (twin `AbstractStreamCore`) | `ListCatCore.fresh_at_stop`, `catDraw_at_stop`, `fresh_coord`, `stopping_split`, `fresh_tail_at_stop`, `StreamStep.bind`; `RandomCalibCore.map_pair_restrict`, `measure_section`; twins `StreamCore.fresh_block_law`, `freezing`, `prefix_product`, `joint_product` |
| §`A6:struct`, Lemma `A6:lem2` (P1)(P2)(P3) | `Structure`, `GlueRuns`, `StreamMachine` | `start_population_law`, `interior_kernel_law`, `terminal_kernel_law`, `terminal_proposal_law`, `islandFlowRun`, `islandFlowRun_evidence`, `islandFlowRun_estimate`; `GlueRuns.concreteRunHyp`, `runs5`; (P3): `StreamMachine.rule_backward`, `rule_island`, `island_draws_miss_le` (the miss-event bound only) |
| §`A6:inv`, Lemma `A6:lem3` | `ReversibilityCore`, `Invariance`, `GlueKernel` | `gibbsKer_rev`, `uswapKer_rev`, `nswapKer_rev`, `indepKer_rev`, `roundKer_invariant`, `Kphi_invariant`; `sum_stepProb_indep`, `Kker_qPhi_invariant`, `KTker_sum_eq_one`; `GlueKernel.kernelStepHyp` |
| Lemma `A6:lem4` | `ReversibilityCore`, `Invariance`, `GlueKernel` | `lem4a`, `lem4b`, `lem4c`; `piBar_hRec_eq_pipPost`, `piBar_fVec_zero`, `piBar_fVec_succ`, `abs_fVec_le_one` |
| §`A6:resc`, Lemma `A6:lem5` | `AbstractFeynmanKac`, `Positive` | `Flow.lem5`, `Dynamics.lem5`, `lem5_terminal`, `zeta_eq_tilt`; `Positive.muT_mul_Gbar_eq`, `prod_Gbar_eq` |
| Backward functions, Lemma `A6:lem6` | `AbstractFeynmanKac` | `lem6_telescope`, `lem6_forecast`, `Run.lem6_condMean`, `lem6_condVar`, `lem6_orthogonal`, `lem6` |
| §`A6:part1` | `AbstractFeynmanKac`, `Part123Bridge` | `Dynamics.part1`, `pooled_part1`; `part1_of_fk_run` |
| §`A6:part2`: Variance | `AbstractFeynmanKac` | `second_rec`, `second_bound`, `V_le`, `part2_variance`, `variance_rec`, `pooled_variance_indep` |
| Lemma `A6:lemHoeff` (a citation of Hoeffding 1963, eq. (4.16), in A6), Lemma `A6:lem8` | `AbstractFeynmanKac` | `lemHoeff` (l.347, Mathlib `hasSubgaussianMGF_of_mem_Icc`), `Run.lem8`, `lem8_tails` |
| First tail of Part 2 | `AbstractFeynmanKac` | `evidence_hoeff`, `gaussian_tail` |
| Lemma `A6:lem9` (a)(b)(c) (R1: (b) for every horizon, (c) is (b) at `t = T-1`) | `AbstractFeynmanKac` | `triangle_exp`, `psi_plus_iterate`, `psi_minus_iterate`, `lem9`, `evidence_exp_plus`, `evidence_exp_minus` |
| Second and third tails of Part 2; any-dependence tail | `AbstractFeynmanKac` | `upper_evidence_tail`, `lower_evidence_tail`, `part2`, `support_lower_tail`, `pooled_tails` (the choice of the Chernoff parameter, formerly the separate `upper_tail_opt_identity`/`lower_tail_opt_identity`, is inside `upper_evidence_tail` and `lower_evidence_tail`) |
| §`A6:part3`, Lemma `A6:lem10` (H)(B) | `AbstractFeynmanKac` | `lem10_H_upper`, `lem10_B_upper`, `lem10`, `inclusion_exponent` |
| Proof of Part 3: $\mathcal A_N$, `A6:e-tail` (R2), simultaneous, MPM, MSE, bias | `AbstractFeynmanKac`, `Part123Bridge` | `epsilonStar`, `part3`, `Dynamics.failure`, `simultaneous`, `simultaneous_bounds`, `median_decision`, `mse`, `layer_cake_sq`, `bias`, `bias_rate`, `pooled_mse`, `pooled_bias_bound`; `part3_of_fk_run`, `good_errors` |
| §`A6:part4` | `StreamMachine`, `Positive` | `island_draws_miss_le`, `thm_smc_part4_of_backward`; `hpmPost_eq_of_mem_scored` |
| §`A6:part5` (a)(b)(c) | `RandomCalibCore`, `Part123Bridge`, `RandomGuardBridge` | `ae_tendsto_zero_of_exp_tail`, `ae_eventually_not_of_geom_tail`, `mpm_eventually_eq_of_tendsto`; `part5a_rates_of_fk_run`; `part5_abc_of_fixedN` |
| (d) Σ (`A6:e-Sigma`) | `Statement`, `AbstractCltCore`, `Part5Bridge` | `sigmaMat`; `AbstractCLT.sigma`, `sigma_posSemidef`; `sigmaMat_eq_abstract_sigma`, `fk_sigma_eq_sigmaMat`, `sigmaMat_posSemidef` |
| (d) Step 1 | `AbstractCltCore` | `mean_square`, `inMeasure_of_mean_square`, `Horizon.estimate_ms`, `predicted_consistent`, `mass_consistent` |
| (d) Step 2 | `AbstractCltCore` | `variance_inMeasure`, `variance_bounds`, `StageArray.variance_limit`, `projected_variance_consistent` |
| (d) Step 3 | `AbstractCltCore` | `phase_taylor_three`, `exp_neg_taylor`, `particleCF_error`, `iid_particleCF`, `frozen_stage`, `integrated_stage` |
| (d) Step 4 | `AbstractCltCore` | `stage_induction`, `phase_perturbation`, `replace_variance`, `scalar_clt`, `prefix_clt` |
| (d) Step 5 (vector, `1/z_T → 1/c`, pooled) | `AbstractCltCore`, `Part5Bridge` | `terminal_projection`, `normalized_charFun`, `smc_vector_clt`, `pooled_limit`, `independent_copies_limit`; `fk_vector_clt`, `island_clt_of_runs`, `part5d_of_runs` |
| "Weak convergence and normal laws", Lemma `A6:lemG` | — | **not needed** (see §5, PD-T4-3: dropped from the paper by A-F1); only the definition of $\Rightarrow$ (A6:692) and (G3) are used, via `normalLaw`, `normalLaw_eq`, `normalLaw_charFun` |
| Lemma `A6:lemGauss` (R4: hypotheses are those of `gaussian_limit`) | `AbstractCltCore`, `Part5Bridge` | `gaussian_limit` (Lévy route); `Part5Bridge.normalLaw_eq_abstract_normalLaw` |
| §`A6:random`, Spaces, Lemma `A6:lem12` | `Statement`, `ListCatCore`, `StreamMachine`, `GlueStreams` (twin `AbstractStreamCore`) | `GridSpace`, `GridL`, `Calib`; `measurable_catDraw_fixedLabels`; `measurable_Wr_grid`, `measurable_pipHatR_grid`, `measurable_Vtil_grid`, `measurable_draws_miss_grid`; `GlueStreams.measurable_Vtil_fixed` (twins `StreamCore.measurable_runFinite`, `measurable_history_fiber`) |
| Parts 1–4 (random calibration, kernel $\mathcal K$, R3) | `RandomCalibCore`, `RandomGuardBridge` | `condProbLE_of_indep`, `condMeanLE_of_indep`, `condMeanEq_of_indep`, `condAbsMeanLE_of_indep`; `random_calib_fixedN_of_fixed` |
| Part 5 (random calibration) | `RandomCalibCore`, `RandomGuardBridge`, `Part5Bridge` | `measurable_condLaw`, `disintegrate_condLaw`, `ae_tendsto_zero_of_random_exp_tail`, `ae_eventually_not_of_random_geom_tail`; `random_calib_asymp_of_fixed`; `condLawIsland_clt`, `condLawPool_clt`, `random_calib_part5d_clt` |
| §`A6:guard` | `RandomCalibCore`, `RandomGuardBridge` | `guarded_event_le`, `guarded_lintegral_le_integral`, `guarded_sq_lintegral_le_evariance`; `guarded_of_parts124` |
| §`A6:worst`: the class | `Statement`, `WorstCase` | `WorstCaseInstance`, `wcPmf`; `WorstCase.dyn`, `histRun`, `markov` |
| Claim 1 | `WorstCaseCore`, `WorstCase` | `claim1_sharpness`, `VarW_eq`, `tendsto_VarW`, `lineageSplitProb_eq`; `wcVar_le`, `sharp_var` |
| Claim 2 | `WorstCaseCore`, `WorstCase` | `claim2`, `claim2_M_eq_one`, `probWle_eq`; `sharp_tail` |
| Consequences (A6:841–844) | `WorstCaseCore`, `WorstCase` | `consequence_half`, `consequence_epsB`; `tail_wc`, `tail_wc_ell`, `epsB_le` |
| Glue (Wave 4): `Statement` objects → abstract cores | `GlueBackward`, `GlueKernel`, `GlueRuns`, `GlueStreams` | `drawBackwardHyp`, `backwardLawHyp`; `kernelStepHyp`; `concreteRunHyp`, `runs5`; `measurable_Vtil_fixed` |
| Assembly: the nine bodies of `Proof.lean` | `MainFixed`, `MainRandom`, `WorstCase` | `Wave4.part1_main` … `part5_main`, `guarded_main`, `random_fixedN_main`, `random_asymp_main`; `WorstCase.thm_smc_worst_case_proof` (§3.2) |

The twin declarations of `AbstractStreamCore` are proved and frozen but no proof module uses them (§2). `AnalyticHelpers`, the paper-form twin of the analytic lemmas, was deleted in the trim; the versions the mains use are `lemHoeff`, `triangle_exp`, `psi_plus_iterate`, `psi_minus_iterate`, `upper_evidence_tail`, `lower_evidence_tail`, `layer_cake_sq` and `bias_rate` in `AbstractFeynmanKac`, and `fresh_at_stop` in `ListCatCore`. Lemma 1(a) (`fresh_variates` in the deleted file) is now cited as `ListCatCore.fresh_at_stop` and `StreamCore.fresh_block_law`; Lemma 1(b) (`freezing`) as `StreamCore.freezing`. Three places where the frozen Lean takes a different but equivalent route from the paper, none of them a statement change, are recorded in `Theory_work/Dept/p1b/thm4/LEAN_CORRESPONDENCE_B.md` §2.2: Lemma `A6:lem4`(b) (Gibbs row identity instead of the pairing $\{S^+,S^-\}$), Part 5(d) Step 5 (the normalisation by `1/z_T → 1/c` goes through Slutsky and `inv_inMeasure`; the paper's estimates `vector_second_moment` and `phase_perturbation` are proved but unused), and (P3) (only the miss-event bound is declared).

### 3.2 Lean main theorem → statement clauses (`04`)

| Main theorem (`Proof.lean` line) | Clauses of `thm:smc` | Proved by |
|---|---|---|
| `thm_smc_part1` (l.23) | Part 1, 04:451–453 (with standing conditions 04:445–449) | `Wave4.part1_main` (`MainFixed` l.25) |
| `thm_smc_part2` (l.41) | Part 2, 04:455–466 | `Wave4.part2_main` (l.41) |
| `thm_smc_part3` (l.70) | Part 3, 04:468–481 | `Wave4.part3_main` (l.68) |
| `thm_smc_part4` (l.97) | Part 4, 04:484–491 | `Wave4.part4_main` (l.95) |
| `thm_smc_part5` (l.117) | Part 5 (a)–(d), 04:493–509 | `Wave4.part5_main` (l.114) |
| `thm_smc_random_calib_fixedN` (l.150) | "Random calibration", Parts 1–4 sentence, 04:512–513 | `Wave4.random_fixedN_main` (`MainRandom` l.54) |
| `thm_smc_random_calib_asymp` (l.223) | "Random calibration", Part 5 sentences, 04:513–517 | `Wave4.random_asymp_main` (l.157) |
| `thm_smc_guarded` (l.273) | "Guarded delivery", 04:519–527 | `Wave4.guarded_main` (`MainFixed` l.158) |
| `thm_smc_worst_case` (l.310) | "Worst case", 04:529–532 | `WorstCase.thm_smc_worst_case_proof` (l.1307) |
| (none) | "Scope", 04:534–535 (non-claim) | — |

---

## 4. Heavy steps (Lean lines per paper step)

Lean lines are raw lines: whole-module sizes from §2, or declaration line ranges inside a file (≈; comments and blank lines included). Paper lines are the line span in `A6` at **844 lines** (the numbering of this refresh); the ratio is Lean lines / paper lines, rounded. `AbstractStreamCore` is counted where it stands for the paper step but none of its declarations is used by the proof modules (§2); the line counts of this table are those of the trimmed tree.

| # | Paper step (A6 lines) | Lean lines (where) | Paper lines | Lean/paper |
|---:|---|---|---:|---:|
| 1 | Parts 1–3 incl. Lemmas 5, 6, 8, 9, 10 (327–602) | ≈3,000 (`AbstractFeynmanKac` 2,512; `Part123Bridge` 485) | 276 | 11 |
| 2 | Stream machine: (M1)–(M3), (C1)–(C4), Lemma 1, Lemma 12 (72–124, 178–229, 731–747) | ≈2,690 (`AbstractStreamCore` 616; `ListCatCore` 760; `StreamMachine` l.1–1313) | 122 | 22 |
| 3 | Part 5(d) Steps 1–5 and Pooled (635–689; Lemma `A6:lemGauss` 712–721 replaced by the Lévy route) | ≈2,590 (`AbstractCltCore` 1,242; `Part5Bridge` 1,347) | 55 | 47 |
| 4 | Lemma 2 (P1)–(P3) (230–271) | 2,899 (`Structure`) | 42 | 69 |
| 5 | Worst case (807–844) | 2,397 (`WorstCaseCore` 1,063; `WorstCase` 1,334) | 38 | 63 |
| 6 | Lemma 3 reversibility (274–301) | ≈1,610 (`ReversibilityCore` l.781–1705; `Invariance` l.259–940) | 28 | 57 |
| 7 | Lemma 0 backward sampler (27–39, 160–177) | ≈1,910 (`ReversibilityCore` l.38–780; `Invariance` l.1–258; `GlueBackward` 911) | 31 | 62 |
| 8 | Random calibration, Parts 1–5 (748–785) | ≈1,310 (`RandomCalibCore` l.1–128; `RandomGuardBridge` l.258–969; `GlueStreams` 221; `MainRandom` 247) | 38 | 34 |
| 9 | Lemma P + order ≻ (133–159; 02:143) | 705 (`PosteriorOrderCore` 369; `Positive` 336) | 27 | 26 |
| 10 | Lemma 4 (302–326) | ≈400 (`ReversibilityCore` l.1706–1964; `Invariance` l.941–1085) | 25 | 16 |
| 11 | Part 5(a)–(c) (620–633) | ≈245 (`RandomCalibCore` l.129–232; `RandomGuardBridge` l.198–257; `Part123Bridge` l.404–485) | 14 | 18 |
| 12 | Guarded delivery (786–806) | ≈190 (`RandomCalibCore` l.233–256; `RandomGuardBridge` l.34–197) | 21 | 9 |
| 13 | Part 4 (603–619) | ≈85 (`StreamMachine` l.1314–1398) + `Positive.hpmPost_eq_of_mem_scored` | 17 | ≈5 |
| 14 | Wave-4 glue and assembly: kernel hypotheses, concrete runs, `Proof.lean` bodies | ≈340 (`GlueKernel` 62; `GlueRuns` 85; `MainFixed` 194) | — | — |

Not counted: `Statement` (751) and `Proof` (331), which encode `04:444–536` and the setting of `02`/`03`.

**Why the top items are heavy, and whether a paper rewrite helps.**
- **Worst case (63×).** The paper's Claim 1 is a limit "as ε ↓ 0, a ↓ 0" argued in a few lines; Lean needs continuity of
  finite-sum history laws in ε, an exact genealogy probability (`lineageSplitProb_eq`), and a second representation of the
  class's history law with its Markov property (`WorstCase.markov`) to plug it into the abstract FK engine. *A paper
  rewrite helps only a little*: stating the exact closed form of $\mathrm{Var}\,W_\varepsilon$ (Lean has `VarW_eq`) would
  shorten the paper's own argument, not the Lean one.
- **Lemma 2 (69×).** The paper reads (P1)–(P3) off "fresh variates" in a sentence per item; Lean must show that a
  cursor-threaded deterministic machine yields the stated conditional product laws (stopping indices at random cursors,
  record vs. state types at the last stage, and the particle-vs-round order permutation for (P3)). *Cursor threading and
  dependent types; a paper rewrite would not shorten it*, but stating (P3)'s execution order explicitly (rounds outer,
  particles inner, A6:57 and A6:266) is what Lean relies on — keep it.
- **Lemma 3 (57×).** One or two paper lines per move; Lean writes explicit kernels with all edge cases ($|S| \in \{0, p\}$,
  empty $N(j)\setminus S$, staying in $\Omega$ under the cap $K$), averages over $1/m_*!$ orders, marginalises the
  independence proposal ξ out of the record, and translates between two label encodings (`labelEquiv`, `σToEquiv`).
  *Bookkeeping; no paper change helps*, except to keep the ξ-marginalisation remark if the paper ever adds one.
- **Part 5(d) (49×).** The paper argues with conditional characteristic functions "in probability"; Lean builds an abstract
  martingale-array CLT (`Horizon`, `PredictionModel`, `CondIID`, `StageArray`) and then instantiates it from FK runs with
  `N = k+1` particles (index cases in the `fk_*` definitions). *Measurability and index bookkeeping; the paper
  could state Steps 1–5 as one abstract lemma (as Lean does), which would shorten the paper too.*
- **Lemma 0 (62×, with the stream-trace glue `GlueBackward`).** `FTable` recursion identities, reachable residuals, and the bijection between outcome sequences and
  models (`canon`, `eq_canon_of_valid`). *Combinatorial bookkeeping; no paper change helps.*
- **Stream machine (22×).** Mathlib has no lemma for "adaptive reading of an iid sequence", and joint measurability on
  $\mathfrak C \times$ streams needs a countable disjoint union over $(T, N, L)$. *Missing Mathlib fact + measurability;
  no paper change helps.*

---

## 5. Shorter routes already taken in Lean; prose fixes; deviations

### 5.1 Departures to a shorter route

| Id | Paper location | What Lean does instead | Paper could adopt? |
|---|---|---|---|
| PD-T4-3 | Lemma `A6:lemG` (G2), (G4) and Steps A–E of the proof of `A6:lemGauss` (OLD A6:773–862; **dropped from the paper by commit A-F1**, now `A6:lemG` NEW 697–710 and `A6:lemGauss` NEW 712–721); the "finitely many values" hypothesis and the uniform $L^2$ bound (OLD A6:757–758; **removed by commit B-R4**, with the sentences that checked them) | Mathlib's Lévy continuity theorem `TendstoInDistribution.of_tendsto_charFun` with `charFun_multivariateGaussian` and `normalLaw = multivariateGaussian 0 Γ` (`AbstractCLT.gaussian_limit`, `normalLaw_eq`, `normalLaw_charFun`; `Part5Bridge.normalLaw_eq_abstract_normalLaw`); covers singular PSD Σ | **Done in the paper (A-F1, B-R4)**: (G2), (G4) and Steps A–E dropped (≈90 lines); `A6:lemGauss` is proved by Lévy's continuity theorem (Durrett Thm 3.10.5) and has exactly the hypotheses of `gaussian_limit`. Labels kept. |
| ABS-FK | Lemmas 5–10 and Parts 1–3 (A6:327–602) **and** the worst-case class (A6:807–844) | one abstract FK engine (`AbstractFeynmanKac`) at worst-case-class generality proves both; `WorstCase` instantiates `Dynamics.part1`, `part2_variance`, `evidence_B` for every `WorstCaseInstance` | **Yes**: one sentence in §`A6:worst` ("Lemmas 5–10 and Parts 1–3 use only (P1)–(P2) and invariance, so they hold for the class"); the paper already argues in that spirit |
| ABS-CLT | Part 5(d) Steps 1–5 (A6:635–689) | proved once as an abstract martingale-array vector CLT (`AbstractCLT.smc_vector_clt`, `pooled_limit`, `independent_copies_limit`), then instantiated | **Optional**: isolating Steps 1–4 as a lemma about a generic stage array would make §(d) shorter and the pooled statement a corollary |
| ABS-STREAM | Lemma 1 (a)–(c) and Lemma 12 for each kind of draw | one generic `CatProgram`/`StreamStep` machine proves fresh variates, freezing, product structure and measurability for all draw kinds at once | Already the paper's structure ((M2) → (C1)–(C4)); no change |
| HOEFF | Lemma `A6:lemHoeff` (A6:428) | Mathlib `hasSubgaussianMGF_of_mem_Icc`, wrapped as `FK.lemHoeff` on the path (twin `hoeffding_mgf_le`) | **Done in A6 (commit A)**: the paper cites Hoeffding 1963, eq. (4.16), instead of proving the lemma |
| COND | "holds conditionally on the calibration" (A6:748–785) | integrated forms `CondProbLE`/`CondMeanEq`/`CondMeanLE`/`CondAbsMeanLE` over measurable sets of calibrations (D-T4-11); no regular conditional probabilities needed | **Yes, optional**: phrase the conditional claims as integrated inequalities (one line) |
| POST | posterior closed form (`eq:posterior`) | reuses `joint_lintegral`, `postNum_univ_eq` of Theorems 1–3 (`Posterior/ClosedForm.lean`) | No change |

### 5.2 Proof-prose fixes (`CP1_thm4.md` §1.4)

| Id | Paper location | Issue → what Lean does | Paper action |
|---|---|---|---|
| PD-T4-1 | A6:581–582 (OLD 633–634: "If $\varepsilon_*=\varepsilon_B$, then $\varepsilon_B\le1$ by the definition"; the false sentence is gone) | false when $\varepsilon_H=\varepsilon_B>1$; Lean splits on $\varepsilon_B\le1 \wedge \varepsilon_B\le\varepsilon_H$ (`epsilonStar`, `AbstractFeynmanKac` l.1681): then $\varepsilon_*=\varepsilon_B\le1$ and Lemma 10(B); else $\varepsilon_*=\varepsilon_H$ and Lemma 10(H) | **Done in A6** (NEW 581–582): the case test is now "if $\varepsilon_B\le1$ and $\varepsilon_B\le\varepsilon_H$", as Lean `epsilonStar`; statement unchanged |
| PD-T4-2 | A6:122–123 (OLD 135: "scoring (S5) … deterministic functions of the results") | contradicted A6:758–762 (scored set may hold calibration models); Lean uses only $B_S^r$ and $\{S\notin\mathcal S\}\subseteq B_S^r$ with outer measure (D-T4-6) | **Done in A6** (NEW 122–123): now says "the compulsory scoring of the start draws and the independence proposals (S5) is a deterministic function of the results" |
| PD-T4-3 | see §5.1 (dropped from the paper by A-F1) | — | — |

### 5.3 Deviations `D-T4-*` (statement encodings; none weakens the statement)

| Id | Paper location | Lean | One-line reason |
|---|---|---|---|
| D-T4-1 | Condition D, 03:315, 02:218 | `ValidData`: all `p` columns non-constant | "`p` = retained predictors" made literal; `Exceptional D` needs two predictors |
| D-T4-2 | `eq:posterior` | `piPost`, `pipPost` = Bayes-formula `postProb`; closed form is a lemma | reuse of Thms 1–3 posterior |
| D-T4-3 | tie rule 02:143 | `lexLT` = `List.Lex (<)` on sorted index lists; `hpmPost` via `Classical.epsilon` | proof uses only that ≻ is a strict total order |
| D-T4-4 | blocks/graph/B (02:319, A6:24–25) | `BlockPartition` as a map, empty blocks allowed | stronger; avoids a partition type |
| D-T4-5 | (M2) outcome lists (A6:80–102) | fixed concrete lists for every draw kind | (M2) fixes that lists exist, not which; laws are invariant |
| D-T4-6 | S5 (03:343), A6:758–760 | `ScoredSpec` hypothesis; outer measure on $\{S\notin\mathcal S\}$ | scored set is outside the primary estimates, maybe unmeasurable |
| D-T4-7 | S6 (03:347), A6:792–795 | `GuardedSpec` hypothesis; generic $P(C\cap E^g)\le P(E)$ plus explicit Part 4 bounds | S6 as its consequence used by the proof |
| D-T4-8 | $0<W_*\le M_n$ (04:453) | on every outcome with stream entries in $[0,1)$ (`StreamInUnit`) and a.s. | a sure statement fails on a null set of streams |
| D-T4-9 | Var (04:455–459) | `evariance` (lower integral) | non-integrability cannot make the bound vacuous |
| D-T4-10 | $\Rightarrow$, Σ (04:505–508, A6:692, `A6:e-Sigma`) | bounded-continuous-test definition; `sigmaMat`, `PosSemidef` | definition as at A6:692; Σ explicit, depends on $(D,$ settings, grid$)$ only |
| D-T4-11 | Random calibration (04:512–517) | integrated conditional forms; $Q_N^g$ for every $g$ | avoids junk values and regular conditional laws |
| D-T4-12 | Worst case (04:529–530; A6:809–840) | exact history law `wcPmf`; witnesses on `Fin 2`; $M\ge1$ | stronger ("some finite set", $M>1$) |
| D-T4-13 | A6:842–844 | class-wide tail $P(\lvert W-1\rvert>s)\le\alpha$ stated explicitly | HQ Decision 2: include the "enough" claim |

---

## 6. Shared declarations with live consumers

### 6.1 Outside `SmcBvs/Thm4/` (must not be deleted, renamed or moved)

Only two Thm4 files import non-Thm4 `SmcBvs` modules directly: `Statement` (`SmcBvs.Posterior.ClosedForm`,
`SmcBvs.Probability.Gaussian`) and `PosteriorOrderCore` (`SmcBvs.Posterior.ClosedForm`). All other Thm4 files import
Mathlib and/or Thm4 modules only, and reach the names below through `Statement`. "Users" lists files that use the name
(word match, checked by `grep` over the 25 modules at the tag, not recomputed after the trim; `NonVacuity`, merged later, is not covered by this grep; the eight Mathlib-only cores, which define their own homonyms such as `RevCore.ModelSpec.Omega` and `RevCore.ModelSpec.WK`, are excluded).

| Module (`Lean/SmcBvs/…`) | Declaration (line) | Thm4 users |
|---|---|---|
| `Model/Data.lean` | `Data` (23) | `Statement`, `Proof`, `PosteriorOrderCore`, `Positive`, `Invariance`, `Part123Bridge`, `RandomGuardBridge`, `Part5Bridge`, `StreamMachine`, `GlueStreams`, `Structure`, `GlueKernel`, `GlueBackward`, `GlueRuns`, `MainFixed`, `MainRandom` |
|  | `xcol` (28), `IsConstVec` (40) | `Statement`, `PosteriorOrderCore` |
|  | `yraw` (31) | `Statement` |
|  | `retained` (45) | `Statement`, `PosteriorOrderCore`, `Positive`, `Invariance` |
|  | `pret` (48) | `Statement`, `PosteriorOrderCore`, `Positive`, `Invariance`, `StreamMachine`, `GlueBackward` |
| `Prior/ModelPrior.lean` | `wPrior` (20) | `Statement`, `Invariance`, `StreamMachine`, `GlueBackward` |
|  | `capK` (23) | `Statement`, `Positive`, `Invariance` |
|  | `varpi` (26) |  |
|  | `Omega` (34) | `Statement`, `Proof`, `PosteriorOrderCore`, `Positive`, `Invariance`, `Part123Bridge`, `RandomGuardBridge`, `Part5Bridge`, `StreamMachine`, `GlueStreams`, `Structure`, `GlueBackward`, `MainFixed`, `MainRandom` |
|  | `modelPrior` (38) | `Statement`, `PosteriorOrderCore`, `Positive`, `Invariance` |
| `Prior/Lemmas.lean` | `WK` (26), `varpi_eq` (28), `wPrior_pos` (30) | `PosteriorOrderCore` |
| `Posterior/Basic.lean` | `postNum` (44), `DrawEvent` (type of events) | `PosteriorOrderCore` |
|  | `postProb` (49) | `Statement`, `PosteriorOrderCore` |
| `Posterior/ClosedForm.lean` | `mS` (226) | `Statement`, `PosteriorOrderCore`, `Positive`, `Invariance`, `StreamMachine`, `Structure` |
|  | `mS_pos` (239), `WK_pos` (352), `modelPrior_nonneg` (359), `joint_lintegral` (388), `postNum_univ_pos_lt_top` (413) | `PosteriorOrderCore` |
|  | `postNum_univ_eq` (399) | `Statement`, `PosteriorOrderCore` |
| `Probability/Gaussian.lean` | `stdGaussPi` (24) | `Statement` |

### 6.2 Inside `SmcBvs/Thm4/`: cross-module interfaces

| Consumer ← provider | Key names consumed |
|---|---|
| every module except the Mathlib-only cores ← `Statement` | the statement objects (`ValidData`, `SamplerSettings`, `Calib`, `GridL`, `islandRun`, `Wr`, `pipHatR`, `stepProb`, `Rker`, `Kker`, `KTker`, `sigmaMat`, `normalLaw`, `Vtil`, `condLawIsland`, `ScoredSpec`, `GuardedSpec`, `WorstCaseInstance`, `wcPmf`, …) |
| `Proof` ← `Statement`, `MainFixed`, `MainRandom`, `WorstCase` | all definitions of the 9 statements; the nine assembly theorems of §3.2 |
| `Positive` ← `PosteriorOrderCore` | `lexLT_*`, `modelGtOf_*`, `existsUnique_isSuccMax`, `succMax_eq_of_mem_subset`, `postProb_singleton_eq`, `pipPost_eq_sum`, `pi0_*`, `qPhi_*`, `gammaPhi_*`, `piPost_div_pi0_le_Mn`, `one_le_Mn`, `Zev_pos`, `Zev_eq_mS_empty_mul_Z0bar_mul_pi0_exp_d` |
| `Invariance` ← `ReversibilityCore` | `RevCore.ModelSpec` (+ `.FTable`, `.eBlock`, `.D0`, `.pi0`, `.gammaPhi`, `.Z0bar`, `.card_Order`, `.FTable_eq`, `.eBlock_eq_of_le`), `RevCore.StepLabel`, `RevCore.chainProb`, `chainProb_sum_one`, `chainProb_marginal` |
| `Invariance` ← `Positive` | `qPhi_one_eq_piPost`, `pret_eq`, `retained_eq_univ`, `piPost_eq`, `piPost_nonneg`, `piPost_sum_eq_one`, `pipPost_eq_sum`, `pipPost_mem_Icc`, `pi0_nonneg`, `pi0_eq_zero_of_not_mem`, `mS_pos_of_valid`, `Kc_eq` |
| `WorstCase` ← `AbstractFeynmanKac` | `AbstractFK.Law` (+ `.point`), `Dynamics`, `Flow.history`, `Flow.Past`, `Flow.z`, `Flow.Population`, `empirical`; `Dynamics.part1`, `part2_variance`, `evidence_B` (per docstring) |
| `WorstCase` ← `WorstCaseCore` | `pi0`, `gPot`, `fPot`, `empMean`, `dW`, `wt`, `pathProb`, `pathEvid`, `histProb`, `grid` (+ `grid_zero`/`_last`/`_incr`/`_lt_one`), `VarW`, `EW2`, `probWle`, `W_eps`, `iSup_ratio`, `consequence_epsB` |
| `StreamMachine` ← `ListCatCore` | `Machine`, `Stream`, `StreamStep` (+ `.pure`), `catDraw`, `catIndex`, `seqMap`, `drawOrder`, `History`, `measurable_catIndex`, `measurable_catDraw_fixedLabels`, `measurable_seqMap_discrete`, `measurable_foldl`, `fresh_coord`, `drawOrder_perm_cursor`, `catDraw_cursor`, `catDraw_index`, `catIndex_lt` |
| `StreamMachine` ← `Positive` | `pi0_nonneg`, `pi0_sum_eq_one`, `piPost_le_Mn_mul_pi0`, `one_le_calT`, `one_le_calN`, `one_le_Mn`, `mS_pos_of_valid`, `hpmPost_mem_Omega`, `hpmPost_eq_of_mem_scored`, `gammaPhi_pos_of_mem_Omega`, `Zev_pos`, `Z0bar_pos` |
| `StreamMachine`, `Structure` ← `AbstractStreamCore` | imported only; no qualified `StreamCore.` name is used (checked by `grep` at the tag and again after the trim) |
| `Structure` ← `ListCatCore` | `bind`, `catStep`, `drawOrder`, `drawOrder_uniform`, `drawOrder_perm_cursor`, `measurable_catIndex`, `fresh_tail_at_stop`, `fresh_coord`, `catIndex_lt`, `catDraw_mem`, `catDraw_index`, `catDraw_cursor`, `History.coord` |
| `Structure` ← `AbstractFeynmanKac` | `open SmcBvs.Thm4.AbstractFK`: `Model`, `Grid`, `Dynamics`, `Flow.Run` (unqualified) |
| `Structure` ← `Positive` | `one_le_calN`, `one_le_calT`, `one_le_glT`, `gridAt_zero`, `gridAt_last`, `pi0_*`, `gammaPhi_pos_of_mem_Omega`, `Z0bar_pos`, `Mn_eq_exp_dMax_div`, `qPhi_one_eq_piPost`, `Zev_eq_mS_empty_mul_Z0bar_mul_pi0_exp_d`, `mS_pos_of_valid` |
| `Part123Bridge`, `Part5Bridge` ← `Structure` | the concrete FK layer: `Structure.State`, `Record`, `KernelStepHyp`, `concreteModel`, `concreteGrid`, `concreteDynamics`, `concrete_b`, `concrete_M`, `concrete_q`, `concrete_temp`, `concrete_terminal_mass`, `concrete_target` (each bridge opens the names it uses; `Part123Bridge` does not use `concreteGrid`) |
| `Part123Bridge` ← `AbstractFeynmanKac`, `Positive` | `open AbstractFK` (Model/Grid/Dynamics/Flow.Run and Parts 1–3 lemmas); `one_le_calN`, `qPhi_one_eq_piPost`, `pi0_*`, `one_le_glT`, `one_le_Mn`, `Zev_pos`, `Z0bar_pos`, `Mn_eq_exp_dMax_div` |
| `Part5Bridge` ← `AbstractFeynmanKac` | `AbstractFK.Model`, `Grid`, `Dynamics`, `Flow`, `Flow.Run`, `Flow.history`, `Law` (+ `mean_map`, `mean_const`, `nonneg`), `terminalTest`, `empirical`, `Dynamics.lawAt`, `back_step`, `sumU_eq_sum` |
| `Part5Bridge` ← `AbstractCltCore` | `AbstractCLT.smc_vector_clt`, `sigma`, `sigma_apply`, `sigma_posSemidef`, `normalLaw`, `centered`, `terminalTest`, `particleVector`, `rescalePips`, `Vector`, `CondIID`, `Horizon` |
| `Part5Bridge` ← `Positive` | `muT_eq_zero_of_not_mem`, `muT_sum_eq_one`, `muT_nonneg`, `pi0_*`, `one_le_glT`, `qPhi_one_eq_piPost`, `pipPost_mem_Icc`, `Z0bar_pos`, `Mn_eq_exp_dMax_div` |
| `RandomGuardBridge` ← `RandomCalibCore` | `open RandomCalibCore`: `condProbLE_of_indep`, `condMeanLE_of_indep`, `condMeanEq_of_indep`, `condAbsMeanLE_of_indep`, `measurable_condLaw`, `disintegrate_condLaw`, Borel–Cantelli lemmas, `guarded_*` |
| `RandomGuardBridge` ← `PosteriorOrderCore` | `pi0_sum_eq_one`, `pi0_nonneg`, `pi0_pos_of_mem_Omega`, `one_le_Mn`, `gammaPhi_pos_of_mem_Omega`, `Zev_pos`, `existsUnique_isSuccMax`, `succMax_eq_of_mem_subset` |
| `GlueBackward` ← `Structure`, `StreamMachine`, `Invariance` | `Structure.traceMean`, `traceMean_bind`, `traceMean_pure`, `traceMean_map`, `answerMass`, `categoricalStep`, `categorical_mean`; `Invariance.toModelSpec`, `FTable_pos_iff`; `Positive.mS_pos_of_valid` |
| `GlueKernel` ← `Structure`, `Invariance`, `ReversibilityCore` | `Structure.KernelStepHyp`; `Invariance.toModelSpec`, `toRevLabel`, `stepProb_nonneg`, `stepProb_eq_stepKer`, `sum_stepProb_indep`, `Rker_sum_eq_one`, `Kker_qPhi_invariant`, `KTker_sum_eq_one`, `piBar_hRec_eq_pipPost`, `hRec_mem_Icc`; `RevCore.StepLabel`, `stepKer_rev`. It also imports `AbstractFeynmanKac`, `Part123Bridge` and `Part5Bridge` without using a name from them (kept so that Thm 5, which imports `GlueKernel`, keeps its import closure and instance order) |
| `GlueRuns` ← `Structure`, `StreamMachine`, `Part123Bridge`, `Part5Bridge`, `GlueBackward`, `GlueKernel` | `Structure.islandFlowRun`, `islandFlowRun_evidence`, `islandFlowRun_estimate`, `concreteDynamics`; `Part123Bridge.ConcreteRunHyp`; `Part5Bridge.State`; `GlueKernel.kernelStepHyp`; `GlueBackward.drawBackwardHyp`; `StreamMachine.measurable_evidence_section`, `ae_streamInUnit` (the run is handed over as `Structure.islandFlowRun`, no transport) |
| `GlueStreams` ← `StreamMachine`, `RandomGuardBridge`, `Part5Bridge` | `StreamMachine.island_draws_miss_le`, `measurable_draws_miss`, `measurable_draws_miss_grid`, `measurable_Vtil_grid`, `pipHatR_mem_Icc_of_streamInUnit`; `RandomGuardBridge.random_calib_fixedN_of_fixed`, `random_calib_asymp_of_fixed`; `Part5Bridge.random_calib_part5d_clt`, `measurable_streams` |
| `MainFixed` ← `GlueRuns`, `RandomGuardBridge`, `Part123Bridge`, `Part5Bridge`, `StreamMachine` | `Part123Bridge.part1_of_fk_run`, `part2_of_fk_run`, `part3_of_fk_run`, `part5a_rates_of_fk_run`, `ConcreteRunHyp`; `StreamMachine.thm_smc_part4_of_backward`; `RandomGuardBridge.part5_abc_of_fixedN`, `guarded_of_parts124`; `Part5Bridge.part5d_of_runs` |
| `MainRandom` ← `MainFixed`, `GlueStreams`, `StreamMachine`, `RandomGuardBridge`, `Part5Bridge`, `Part123Bridge` | `StreamMachine.island_draws_miss_le`, `measurable_pipHatR_grid`; `RandomGuardBridge.random_calib_fixedN_of_fixed`, `random_calib_asymp_of_fixed`; `Part5Bridge.random_calib_part5d_clt`, `measurable_streams`; `Part123Bridge.part5a_rates_of_fk_run` |

**Overlaps resolved in the trimmed tree (Lean-internal, no paper action).** The concrete Feynman–Kac layer (`State`, `concreteModel`, `concrete_b`/`concrete_M`/`concrete_q`, `concreteGrid`, `concrete_temp`, `Record`, `law_ext`, `concreteDynamics`, `concrete_terminal_mass`, `concrete_target`, and the kernel hypothesis structure `KernelStepHyp`) is defined once, in `Structure`. In the frozen tree `Structure`, `Part123Bridge` and `Part5Bridge` each had their own copy, with the structures `KernelStepHyp` (`Structure`) and `KernelInvHyp` (the two bridges); `GlueKernel` (GAP-6) aligned the three flows by `rfl` (`flow123_eq`, `flow5_eq`, `W123_eq`, `W5_eq`) and transported the runs (`run123_of_str`, `run5_of_str`, `run5_of_island`; `GlueRuns` had `dynW_eq_of_flow_eq`, `run123`, `run123_particles`, `runs5_particles`). Those declarations and both `KernelInvHyp` structures are deleted; `Part123Bridge` and `Part5Bridge` take `Structure.KernelStepHyp`, `GlueKernel` keeps only `kernelStepHyp`, and `GlueRuns` hands `Structure.islandFlowRun` over directly. `Part5Bridge.State` (an `abbrev`, reducibly equal to `Structure.State`) and its `Nonempty` instance stay on purpose: Thm 5 imports `GlueKernel` (hence both bridges) and picks the instance up by instance resolution. `AbstractCLT.normalLaw` duplicates `SmcBvs.normalLaw`; `Part5Bridge.normalLaw_eq_abstract_normalLaw` proves them equal. `Positive` re-exports `PosteriorOrderCore`. These are merge candidates for a later cleanup, not paper dependencies.
