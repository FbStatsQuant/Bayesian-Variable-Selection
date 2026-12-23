# Lean-correspondence check: final A6 (commit B) against `lean-thm4-original`

Reviewer: non-author Fable 5.2. Date 2026-12-09.

- **Paper:** `Manuscript/jrssb_draft/appendix/A6_thm4.tex` at `origin/theory/p1b-thm4-b` = `49c90ade` (844 lines; A + A-F1 + B with the two R3 fixes). Line numbers below are of this file.
- **Lean:** tag `lean-thm4-original` = `d4274727463b6adef4462ed8da154585858f623c`, `Lean/SmcBvs/Thm4/` (25 modules, 22,523 lines). Line numbers are of the files at the tag.

## 0. Verdict

**FLAG — 3 items.** All three are differences between the original signed proof and the frozen Lean. **None was introduced by commit A, A-F1 or B**, none is a mathematical error, and none touches the statement of `thm:smc` or a printed constant. They are flagged because they are not registered under a PD-T4-*/D-T4-* id and do not meet all four conditions of HQ's route rule.

| Id | Where | What | Severity |
|---|---|---|---|
| F1 | Lemma `A6:lem4`(b), l.318–320 | Paper: pairing $\{S^+,S^-\}$. Lean: Gibbs row identity plus invariance. Different proof of the same identity | low |
| F2 | Part 5(d) Step 5, normalisation, l.680–685 | Paper: explicit characteristic-function estimate with $\E\lvert V_N\rvert^2\le(p+1)(T+1)$. Lean: Slutsky from Mathlib. The paper's two estimates are proved in Lean but have no user | low |
| F3 | Lemma `A6:lem2` (P3), l.243, 266–269 | Paper: the $D$ draws are iid $\pi_0$ (and equalities $\{1-\pi_0(S)\}^D$). Lean: only the consequence $\P(\text{no draw}=S)\le\{1-\pi_0(S)\}^D$ | low |

**Commit B itself is clean:** R1–R4 each move the paper towards the Lean (§3), and both required confirmations hold (§5).

Counts over the 62 steps of §1:

| Class | Count |
|---|---|
| SAME | 35 |
| LEAN FINER | 9 |
| DOCUMENTED DIFFERENCE | 15 (2 citation alignments, 1 PD-T4-3 item, 12 statement encodings D-T4-*) |
| MISMATCH | 3 (= F1, F2, F3) |

**What was checked.** I read the final A6 in full, every Lean statement cited below, and the proof bodies of the FK core (Lemmas 5–10, Parts 1–3), Lemma 4, the Gaussian/normalisation block, `RandomCalibCore`, the Part 4 chain and the assembly modules. I built an index of all 1,874 declarations at the tag and checked each name and line by `grep`.

**What was not checked.**
- No Lean build was run. The word `sorry` occurs at the tag only in two docstrings (`Proof.lean` l.9–10, `Statement.lean` l.12); there is no `axiom` line.
- `Structure` (2,899 lines) and `StreamMachine` (1,400 lines) were read at the level of statements and module docstrings, not line by line.
- `Posterior/ClosedForm.lean` (Thms 1–3, reused for Lemma P) was not opened.
- `lean/thm5` was not read; the consumer list of §5 is the manager's.

**Two facts HQ should know about the inputs.**
1. `git show d4274727:Lean/tasks/THM4/THEORY_HANDOFF.md` is still the **early draft** (byte-identical to `plan/THEORY_HANDOFF_be52dff4.md`: 20 modules, including `NormalBridge`, which does not exist at the tag, and none of `GlueBackward`, `GlueKernel`, `GlueRuns`, `GlueStreams`, `MainFixed`, `MainRandom`). `origin/main` (`c9d49ad2`) and `origin/lean/thm4` (`9f43a8b0`) hold the same file. The figures "25 modules, 22,523 LOC" are true of the tree at the tag, not of that file. This report maps against the tree.
2. `AnalyticHelpers` and `AbstractStreamCore` compile at the tag but are **not on the dependency path of the nine `thm_smc_*`**: `AnalyticHelpers` is imported only by the root `SmcBvs.lean`; `AbstractStreamCore` is imported by `Structure` and `StreamMachine`, but no `StreamCore.` name is used there. Their lemmas are paper-form twins. The table cites the declaration on the path first and the twin second.

## 1. Correspondence table

Classes: **S** = SAME, **LF** = LEAN FINER, **DD** = DOCUMENTED DIFFERENCE, **MM** = MISMATCH. Module prefixes: `FK` = `AbstractFeynmanKac`, `CLT` = `AbstractCltCore`, `Rev` = `ReversibilityCore`, `Inv` = `Invariance`, `LC` = `ListCatCore`, `Str` = `Structure`, `SM` = `StreamMachine`, `RC` = `RandomCalibCore`, `RGB` = `RandomGuardBridge`, `P123` = `Part123Bridge`, `P5B` = `Part5Bridge`, `WC` = `WorstCase`, `WCC` = `WorstCaseCore`, `POC` = `PosteriorOrderCore`, `St` = `Statement`. A number after a name is its line.

### 1.1 Setting, Lemma P, Lemma 0

| # | A6 step (lines) | Lean declarations | Class | Note |
|---|---|---|---|---|
| 1 | Objects of the statement (17–25) | `St`: `ValidData`, `piPost`, `pipPost`, `hpmPost`, `pi0`, `gammaPhi`, `qPhi`, `Mn`; `POC` | DD | D-T4-1..4 (statement encodings) |
| 2 | Lemma `A6:lem0`, statement (27–38) and proof (160–175) | `GlueBackward`: `subsets_mean` 527, `blockSizes_mean` 635, `drawBackward_answerMass` 799, `drawBackward_mem_Omega` 388, `drawBackwardHyp` 891, `backwardLawHyp` 902. `Rev.ModelSpec`: `FTable_eq` 308, `D0_div_WK` 392, `outcomeProb_eq_of_valid` 555, `eq_canon_of_valid` 698, `lem0_samplerLaw` 747, `lem0_denominators` 771. `Inv`: `lem0_denominators` 239, `lem0_samplerLaw` 250 | LF | The paper's telescoping, once for finite outcomes (`Rev`) and once on stream traces, with zero-mass branches |
| 3 | Rounds and records; Def. `A6:def-island` (40–70) | `St`: `drawOrder`, `drawRound`, `stageStep`, `termStep`, `islandRun` 419, `hRec` 369, `Wr` 431, `Npi0` 177. `Str`: `stageState` 643, `terminalRows` 682, `interiorArray` 707, `terminalArray` 711, `island_inclusion` 726, `island_evidence` 743 | S | definitions |
| 4 | (M1)–(M3) (78–105) | `LC`: `IsIIDUniformStream` 43, `catIndex` 14, `catDraw` 20, `catIndex_eq_iff` 73, `catDraw_cursor` 100, `catDraw_singleton` 702 | DD | D-T4-5 (fixed outcome lists) |
| 5 | (C1)–(C4) (109–121) | (C1) `LC.measure_catDraw` 253, `catStep` 517; (C2) `catIndex_eq_iff` 73; (C3) `LC.measurable_catIndex` 178, `measurable_catDraw_fixedLabels` 706; (C4) `LC.StreamStep.cursor_bounds` 688, `SM.islandRun_draws_length` 148 | LF | |
| 6 | Scoring sentence, conventions (122–130) | `St.ScoredSpec` 470 (`draws_mem`) | S | PD-T4-2 closed by commit A: the paper now says what the Lean uses |
| 7 | Lemma `A6:lemP` (135–151), identities and `A6:e-pos` (153–157) | `POC`: `mS_pos_of_valid` 115, `pi0_pos_of_mem_Omega` 237, `qPhi_one_eq_piPost` 301, `Zev_eq_mS_empty_mul_Z0bar_mul_pi0_exp_d` 318, `piPost_div_pi0_eq` 331, `one_le_Mn` 349, `Mn_eq_exp_dMax_div` 356; re-exported in `Positive` | DD | D-T4-2 and hand-off §5.1 POST: $m(S)>0$ is reused from `Posterior/ClosedForm` (not opened). The clause "$M_n=1$ only if $\pi=\pi_0$" has no Lean declaration; the proof never uses it |

### 1.2 Lemmas 1–4

| # | A6 step (lines) | Lean declarations | Class | Note |
|---|---|---|---|---|
| 8 | Lemma 1(a) (186–187; proof 201–205) | `LC`: `fresh_coord` 316, `stopping_split` 327, `fresh_at_stop` 346, `fresh_tail_at_stop` 727 | S | Twins off the path: `StreamCore.fresh_block_law` 215, `SmcBvs.fresh_variates` |
| 9 | Lemma 1(b) (188–190; proof 207–210) | `RC`: `map_pair_restrict` 11, `measure_section` 24 (private) | S | Product measure and Fubini, as in the paper. Twins off the path: `StreamCore.freezing` 238, `SmcBvs.freezing` |
| 10 | Lemma 1(c) (191–196; proof 212–226) | `LC`: `StreamStep` 383, `StreamStep.bind` 413, `StreamStep.measure` 479, `catDraw_at_stop` 353, `drawOrder_uniform` 626. `Str`: `categoricalStep` 337, `drawStep_streamStep` 382, `drawRound_streamStep` 507, `drawRound_record_law` 2016 | LF | |
| 11 | Lemma 2 (P1) (238; proof 249) | `Str`: `start_population_law` 260, `start_atom` 2682 | S | |
| 12 | (P2), $t<T$ (239–242; proof 251–258) | `Str`: `grouped_proposal_law` 1124, `stage_population_law` 1156, `stage_kernel_product` 1402, `interior_kernel_law` 2169 | LF | |
| 13 | (P2), $t=T$ (proof 260–264) | `Str`: `terminal_continuation_law` 1056, `terminal_from_ancestors` 1468, `terminal_kernel_law` 2134, `terminal_proposal_law` 2242; packaged by `island_history_atom` 2716, `runOfAtoms` 1211, `islandFlowRun` 2822 | LF | `Run.filtration` is generated by the populations; the atom laws hold after any event of the stream prefix |
| 14 | (P3) (243; proof 266–269) | `SM`: `rule_backward` 858, `rule_island` 1261, `island_draws_miss_le` 1316 | **MM** | **F3.** Same conditional argument, but the Lean declares only the miss-event bound ($\le$), not the joint iid law |
| 15 | Lemma `A6:lem3` (274–300) | `Rev`: `gibbsKer_rev` 982, `mh_sym` 1108, `uswapKer_rev` 1192, `nswapKer_rev` 1314, `indepKer_rev` 1419, `stepKer_rev` 1568, `roundKer_invariant` 1675, `Kphi_invariant` 1689. `Inv`: `sum_stepProb_indep` 531, `stepProb_eq_stepKer` 550, `Kker_qPhi_invariant` 866 | LF | |
| 16 | Lemma 4(a) (305; proof 312–316) | `Rev`: `chainProb_marginal` 1521, `round_marginal` 1778, `lem4a` 1849, `lem4a_law` 1876. `Inv`: `KTker_eq_chain` 910, `piBar_enter_gibbs` 970 | S | |
| 17 | Lemma 4(b) (306; proof 318–320) | `Rev`: `gibbs_row_incl` 1894, `lem4b` 1914. `Inv.piPost_oProb_sum` 1009 | **MM** | **F1.** Lean: $o_j(S,1)=\sum_{S'}P_j(S,S')\mathbf 1\{j\in S'\}$ and $\pi P_j=\pi$. Paper: pairing |
| 18 | Lemma 4(c) (307; proof 322–323) | `Rev.lem4c` 1940; `Inv.piBar_hRec_eq_pipPost` 1022 | S | |

### 1.3 Rescaling, Lemmas 5–6, Part 1, Part 2

| # | A6 step (lines) | Lean declarations | Class | Note |
|---|---|---|---|---|
| 19 | Rescaling, `A6:e-W`, `A6:e-Phi` (329–343) | `FK`: `Flow.z` 299, `z_mem` 303, `Flow.phi` 313, `Dynamics.W` 421, `W_eq_div` 424, `Flow.proposal_mean` 562. `Positive.prod_Gbar_eq` 265. `Str`: `concrete_M` 46, `islandFlowRun_evidence` 2829 | S | |
| 20 | Lemma `A6:lem5` (345–362) | `FK`: `Model.tilt_step` 141, `Model.advance` 151, `Flow.lem5` 260, `Dynamics.lem5` 398, `lem5_terminal` 414, `gamma_one` 418, `Model.zeta_one` 112 | S | |
| 21 | Backward functions, `A6:e-H` (364–370) | `FK`: `Q_bounds` 205, `Flow.back` 238, `back_bounds` 242, `gamma_back` 250, `back_abs_le` 256 | S | |
| 22 | Lemma `A6:lem6` (a)–(d), `A6:e-tele` (372–395) | (a) `Flow.lem6_telescope` 331, `sumU_eq_sum` 2365; `A6:e-tele` = `Flow.forecast` 320; (b) `Run.sample` (field, 577), `Run.lem6_measurable` 643; (c) `lem6_condMean` 622, `lem6_condVar` 630, `lem6_orthogonal` 1095; (d) `lem6_forecast` 339 | S | (a), (c) are used by `P5B.runHorizon`; (d) has no user |
| 23 | Part 1 (400–404) | `FK`: `Run.weighted_mean` 658, `Dynamics.part1_weighted` 681, `part1` 688, `part1_markov` 692, `W_mem` 427, `pooled_part1` 2157, `pooled_markov` 2450. `P123.part1_of_fk_run` 172 | S | E1 of §2.3. Range: D-T4-8 |
| 24 | Part 2, variance (409–426) | `FK`: `Run.second_rec` 1116, `second_bound` 1152, `V_le` 1176, `Dynamics.part2_variance` 1197, `pooled_variance` 1926, `pooled_variance_indep` 1942. `P123.part2_of_fk_run` 252 | S | E2 of §2.3. Variance as `evariance`: D-T4-9 |
| 25 | Lemma `A6:lemHoeff` (428–434) | `FK.lemHoeff` 347 (Mathlib `hasSubgaussianMGF_of_mem_Icc`), `Law.hoeffding` 719 | DD | Citation alignment. Twin off the path: `SmcBvs.hoeffding_mgf_le` (`AnalyticHelpers` 29) |
| 26 | Lemma `A6:lem8` (436–452) | `FK`: `Law.empirical_exp` 725, `empirical_hoeff` 739, `Run.lem8_peel` 768, `lem8` 799, `exp_markov` 1220, `gaussian_tail` 1227 | S | |
| 27 | First tail, pooled (455–461) | `FK`: `Run.evidence_hoeff` 1060, `Dynamics.evidenceMoments` 1306, `EvidenceMoments.gaussian_one` 1340, `.part2` 1352, `EvidenceMoments.pool` 1378, `Dynamics.pooled_tails` 2178 | S | E3 of §2.3 |
| 28 | Lemma 9(a), `A6:e-ex` (469–472; proof 485–497) | `FK`: `triangle_exp` 876, `Law.lem9_one_draw` 895, `Law.lem9_product` 910, `Flow.step_triangle` 933, `Run.lem9_conditional` 964 | S | E4 of §2.3 |
| 29 | Lemma 9(b), `A6:e-exb`, `A6:e-psi` (473–476; proof 499–510) | `FK`: `psi_plus_iterate` 828, `psi_minus_iterate` 851, `Run.lem9_iterate` 983, `Run.lem9` 1029 | S | R1: the paper is now per horizon, as the Lean always was |
| 30 | Lemma 9(c), `A6:e-exc` (477–480; proof 512–513) | `FK`: `z_eq_post` 1052, `gamma_G` 1055, `evidence_exp_plus` 1066, `evidence_exp_minus` 1074, `Dynamics.evidenceMoments` 1306 | S | R1: "(b) at $t=T-1$" is the Lean's own derivation |
| 31 | Second and third tails, pooled, any dependence (516–531) | `FK`: `upper_evidence_tail` 1239, `lower_evidence_tail` 1264, `Dynamics.part2` 2439, `EvidenceMoments.pool` 1378, `support_lower_tail` 1957, `pooled_lower` 2173 | S | Same optimisers: $\sigma=1-1/\beta$; $1+Tv=a^{-1/2}$ |

### 1.4 Parts 3–5

| # | A6 step (lines) | Lean declarations | Class | Note |
|---|---|---|---|---|
| 32 | Lemma 10 (H) (542; proof 548–554) | `FK`: `evidence_H` 1738, `lem10_H_upper` 1513, `lem10` 1613 | S | |
| 33 | Lemma 10 (B) (543; proof 556–571) | `FK`: `inclusion_exponent` 1467, `lem10_B_upper` 1547 (calls `I.lem9 le_rfl` at 1569), `lem10` 1613, `evidence_B` 1762 | S | |
| 34 | $\mathcal A_N$, `A6:e-tail`, Part 3 at $\varepsilon_\ast$, MPM (575–584) | `FK`: `epsilonStar` 1681, `part3` 1685, `Dynamics.failure` 1988, `simultaneous` 1995, `simultaneous_bounds` 2401, `median_decision` 2507. `P123`: `good_errors` 352, `part3_of_fk_run` 415, `part5a_rates_of_fk_run` 504 | LF | `A6:e-tail` for all $s$ and $N$ is `part5a_rates_of_fk_run` with $x=s\sqrt N$. The Lean runs the same union bound a second time at $\varepsilon_\ast$. PD-T4-1 closed by commit A |
| 35 | Mean-square error (586–592) | `FK`: `layer_cake_sq` 1428, `E₂` 1447, `Dynamics.mse` 1630, `pooled_mse` 2105 | S | |
| 36 | Bias (593–600) | `FK`: `bias_rate` 1449, `integral_cauchy_schwarz` 1824, `Dynamics.bias` 1845, `pooled_bias_bound` 2116 | S | E5 of §2.3 |
| 37 | Part 4, non-scoring (605–612) | `SM`: `island_draws_miss_le` 1316, `thm_smc_part4_of_backward` 1339. `Positive.piPost_le_Mn_mul_pi0` 203 | DD | D-T4-6 (S5 as `ScoredSpec`, outer measure). Rests on row 14 |
| 38 | Part 4, best model (614–617) | `POC.existsUnique_isSuccMax` 75; `Positive.hpmPost_eq_of_mem_scored` 58 | DD | D-T4-3 |
| 39 | Part 5(a) (624–627) | `P123.part5a_rates_of_fk_run` 504; `RC`: `ae_eventually_not_of_summable` 129, `ae_tendsto_zero_of_exp_tail` 154; `RGB`: `limits_of_rate` 148, `part5_abc_of_fixedN` 198 | S | |
| 40 | Part 5(b) (629–630) | `RC.ae_eventually_not_of_geom_tail` 165; `RGB.part5_abc_of_fixedN` 198 | S | |
| 41 | Part 5(c) (632–633) | `RC.mpm_eventually_eq_of_tendsto` 221 | S | |
| 42 | (d): $\Sigma$, `A6:e-Sigma` (635–640) | `St.sigmaMat` 632; `CLT`: `sigma` 28, `sigma_posSemidef` 57, `sigma_quadratic` 70; `P5B`: `fk_sigma_eq_sigmaMat` 1256, `sigmaMat_posSemidef_of_kernel` 1276 | S | |
| 43 | Step 1, `A6:e-ms` (642–647) | `CLT`: `mean_square` 91, `inMeasure_of_mean_square` 114, `Horizon.second_moment` 241, `estimate_ms` 265, `predicted_consistent` 308, `mass_consistent` 323. `P5B`: `runHorizon` 586, `runPredictionModel` 672 | S | |
| 44 | Step 2 (649–654) | `CLT`: `variance_inMeasure` 165, `StageArray.variance_limit` 891, `projected_variance_consistent` 912 | S | |
| 45 | Step 3, `A6:e-cf` (656–663) | `CLT`: `pow_sub_le` 382, `phase_taylor_three` 450, `exp_neg_taylor` 455, `particleCF_error` 493, `iid_particleCF` 548, `frozen_stage` 587, `integrated_stage` 627. `P5B.condIID_of_run` 461 | S | |
| 46 | Step 4 (665–670) | `CLT`: `stage_induction` 365, `exp_neg_sub_le` 756, `replace_variance` 771, `scalar_clt` 828, `StageArray.prefix_clt` 924. `P5B.runStageArray` 828 | S | |
| 47 | Step 5, vector (672–676) | `CLT`: `terminal_projection` 984, `scaled_vector_charFun` 1105. `P5B.fk_projection` 944 | S | |
| 48 | Step 5, normalisation (677–686) | `CLT`: `inv_inMeasure` 135, `rescalePips` 1043, `normalized_charFun` 1125, `smc_vector_clt` 1147. `P5B`: `fk_vector_clt` 990, `island_clt_of_runs` 1316 | **MM** | **F2** |
| 49 | Pooled (688–689) | `CLT`: `pooled_charFun` 1199, `pooled_limit` 1219. `P5B`: `pooled_clt_from_island_cf` 196, `part5d_of_runs` 1342 | S | |
| 50 | Weak convergence; Lemma `A6:lemG` (G1), (G3) (691–710) | `St.normalLaw` 640; `CLT`: `normalLaw` 1066, `normalLaw_eq` 1070, `normalLaw_charFun` 1082 (Mathlib `charFun_multivariateGaussian`) | DD | PD-T4-3; D-T4-10 |
| 51 | Lemma `A6:lemGauss` (712–721) | `CLT.gaussian_limit` 1092 (Mathlib `TendstoInDistribution.of_tendsto_charFun`) | DD | PD-T4-3; citation alignment |

### 1.5 Random calibration, guarded delivery, worst case, assembly

| # | A6 step (lines) | Lean declarations | Class | Note |
|---|---|---|---|---|
| 52 | Spaces (726–729) | `St`: `GridSpace`, `GridL`, `Calib`, `calOf` | S | |
| 53 | Lemma `A6:lem12` (731–746) | `LC`: `measurable_catIndex` 178, `measurable_catDraw_fixedLabels` 706. `SM`: `Branches` 245, `borel_island` 616, `measurable_Wr` 655, `measurable_pipHatR` 667, `measurable_draws_miss` 675, `measurable_Vtil_grid` 728, `measurable_Vtil_section` 742. `GlueStreams.measurable_Vtil_fixed` 134 | LF | |
| 54 | Parts 1–4: kernel $\mathcal K$ (748–756) | `RC`: `measure_section` 24, `condProbLE_of_indep` 38, `condMeanLE_of_indep` 51, `condMeanEq_of_indep` 67, `condAbsMeanLE_of_indep` 85. `RGB`: `random_means` 534, `random_weight_bounds` 593, `random_allErr_bound` 677, `random_pip_mse_bounds` 707, `random_pip_bias_bounds` 730, `random_calib_fixedN_of_fixed` 871. `MainRandom.random_fixedN_main` 54 | DD | D-T4-11 (integrated conditional forms). R3: the paper is now kernel-first, as the Lean is |
| 55 | The event of Part 4 (758–762) | `SM.measurable_draws_miss` 675; `GlueStreams`: `hpm_miss_set_eq` 157, `hmiss_fixedN` 172, `hdraw_fixedN` 191; `RGB`: `miss_all_bound` 436, `scoreI` 781, `random_score_bounds` 813 | DD | D-T4-6, D-T4-11. The Lean has $\le$ where the paper writes $\mathcal K(\mathfrak c,\{1\})=\{1-\pi_0(S)\}^D$ (see F3) |
| 56 | Part 5 (a)–(c) (764–778) | `MainRandom.canonical_rates` 31; `RC`: `ae_tendsto_zero_of_random_exp_tail` 172, `ae_eventually_not_of_random_geom_tail` 202; `RGB.random_calib_asymp_of_fixed` 258; `GlueStreams`: `hmiss_asymp` 179, `hdraw_asymp` 205 | DD | D-T4-11. Slices $\{T(\mathcal G)=\tau\}$ are `G ⁻¹' (T_fn ⁻¹' {τ})` |
| 57 | Part 5 (d): $Q_N^g$ (780–783) | `St`: `condLawIsland` 656, `condLawPool` 661. `RC`: `measurable_condLaw` 111, `disintegrate_condLaw` 118. `P5B`: `condLawIsland_clt` 1389, `condLawPool_clt` 1405, `random_calib_part5d_clt` 1423. `MainRandom.random_asymp_main` 157 | DD | D-T4-11 |
| 58 | Guarded delivery (788–804) | `St.GuardedSpec` 481. `RC`: `guarded_event_le` 233, `guarded_lintegral_le_integral` 238, `guarded_sq_lintegral_le_evariance` 246. `RGB.guarded_of_parts124` 34. `MainFixed.guarded_main` 158 | DD | D-T4-7 (the consequence of S6 is the hypothesis) |
| 59 | Worst case: the class (809–814) | `St`: `WorstCaseInstance`, `wcPmf`. `WC`: `dyn` 254, `markov` 610, `histRun` 724, `wcMean_eq_one` 738, `wcVar_le` 753 | LF | The Lean proves the Markov property that the paper takes "by definition", then applies `Dynamics.part1`, `part2_variance` |
| 60 | Claim 1 (816–834) | `WCC`: `continuous_histProb` 639, `tendsto_EW2` 688, `lineageSplitProb_eq` 712, `EW2_zero_sub_one` 787, `tendsto_VarW` 876, `claim1_sharpness` 909. `WC`: `wcVar_wit` 1184, `sharp_var` 1256 | DD | D-T4-12 (witness on `Fin 2`, $M\ge1$). Same argument |
| 61 | Claim 2 (836–838) | `WCC`: `probWle_eq` 989, `claim2` 1013, `claim2_M_eq_one` 1028. `WC.sharp_tail` 1273 | S | |
| 62 | Consequences (840–844) | `WCC`: `consequence_half` 1036, `consequence_epsB` 1049. `WC`: `tail_wc` 769, `tail_wc_ell` 866, `epsB_le` 875 | DD | D-T4-13 (class-wide tail stated) |

**Assembly.** `Proof.thm_smc_part1..5`, `thm_smc_guarded` ← `Wave4.part1_main` 25, `part2_main` 41, `part3_main` 68, `part4_main` 95, `part5_main` 114, `guarded_main` 158 (`MainFixed`); `thm_smc_random_calib_fixedN`, `_asymp` ← `Wave4.random_fixedN_main` 54, `random_asymp_main` 157 (`MainRandom`); `thm_smc_worst_case` ← `WorstCase.thm_smc_worst_case_proof` 1307. Lemma 2 and Lemma 0 enter through `GlueRuns.concreteRunHyp` 82, `runs5` 105 and `GlueBackward.drawBackwardHyp` 891, `backwardLawHyp` 902; Lemmas 3–4 through `GlueKernel.kernelStepHyp` 40.

## 2. HQ's route rule

The rule: a route difference is acceptable only if (i) it sits inside a self-contained tool lemma, (ii) the statement and constants are byte-identical, (iii) the lemma plays the same role, (iv) the paper saving is material.

### 2.1 Documented differences

| Item | (i) | (ii) | (iii) | (iv) | Verdict |
|---|---|---|---|---|---|
| **Hoeffding** (row 25). Paper cites Hoeffding (1963, eq. (4.16)); Lean wraps Mathlib `hasSubgaussianMGF_of_mem_Icc` in `FK.lemHoeff` | yes | yes: $\E e^{\lambda(Y-\E Y)}\le e^{\lambda^2(u-l)^2/8}$, all real $\lambda$. The Lean drops "finitely many values" (more general) | yes: feeds `Law.hoeffding` → `empirical_hoeff` → `lem8` | yes, as a citation alignment: neither side proves the lemma; commit A removed the paper's own proof | **PASS** |
| **Lévy / PD-T4-3** (rows 50, 51). Paper: `A6:lemGauss` by Durrett Thm 3.10.5, with (G1) cited and (G3) by Fubini. Lean: `gaussian_limit` by Mathlib's Lévy theorem, `normalLaw_charFun` by `charFun_multivariateGaussian` | yes | yes after R4: hypotheses are positive semidefinite $\Gamma$, measurable $Y_N$, pointwise convergence of characteristic functions (signature in §5) | yes: last inference of Step 5 and of "Pooled" | yes: A-F1 removed 64 lines | **PASS** |
| **D-T4-1..13** (rows 1, 4, 7, 37, 38, 54–58, 60, 62). Statement encodings frozen at CP1 | n/a | n/a | n/a | n/a | **Outside the rule.** They are encodings of the statement and of S5/S6, approved at the CP1 freeze. In each of these rows the proof route is the paper's |

### 2.2 Mismatches (the FLAG list)

**F1. Lemma `A6:lem4`(b).**
- Paper (l.318–320): group $\Omega$ into pairs $\{S^+,S^-\}$; each pair with $S^+\in\Omega$ contributes $\pi(S^+)$.
- Lean (`Rev.gibbs_row_incl` 1894, `lem4b` 1914): $o_j(S,1)=\sum_{S'}P_j(S,S')\mathbf 1\{j\in S'\}$ for the Gibbs kernel $P_j$, then $\pi P_j=\pi$ from Lemma 3. There is no pairing lemma in the Lean.
- Record: `plan/LEAN_MAP.md` §3 only. No PD-T4/D-T4 id.
- Rule: (i) yes; (ii) yes, the statement $\pi(o_j(\cdot,1))=\PIP_j$ is identical; (iii) yes; **(iv) no**: both proofs take three lines, so no saving is attached.
- Origin: the original signed proof; commit A reworded it, B did not touch it.
- Options: (a) HQ registers it as a PD-T4 item and accepts it; (b) a zero-Lean paper edit of l.318–320 to the Lean's argument, same length, for example: "(b) For $S\in\Omega$ the Gibbs-$j$ step at $\varphi=1$, with kernel $P_j$, moves to $S\cup\{j\}$ with probability $o_j(S,1)$ and to $S\setminus\{j\}$ otherwise, so $o_j(S,1)=\sum_{S'}P_j(S,S')\mathbf 1\{j\in S'\}$. As $\pi P_j=\pi$ (Lemma 3), $\pi(o_j(\cdot,1))=\sum_{S'\ni j}\pi(S')=\PIP_j$."

**F2. Part 5(d), Step 5, normalisation.**
- Paper (l.680–685): $\E\lvert V_N\rvert^2\le(p+1)(T+1)$ from `A6:e-ms`, then $\lvert\E e^{ia\cdot\tilde V_N}-\E e^{ia\cdot V_N/c}\rvert\le2\,\P(\lvert1/z_T-1/c\rvert>\eta)+\lvert a\rvert\eta\sqrt{(p+1)(T+1)}$, then Lévy once.
- Lean (`CLT.normalized_charFun` 1125): `gaussian_limit` for $V_N/c$, then Mathlib's `continuous_comp_prodMk_of_tendstoInMeasure_const` (Slutsky) with $1/z_T\to1/c$ in measure (`inv_inMeasure` 135), then `gaussian_limit` again in `smc_vector_clt` 1147.
- The paper's two estimates **are proved at the tag**: `CLT.vector_second_moment_of_horizons` 1027 and `CLT.phase_perturbation` 707 (the same bound $2\,\P(s)+\delta\sqrt C$). Neither has a user, so they are not on the path of `thm_smc_part5`.
- Record: `plan/LEAN_MAP.md` §3, `b/R4_LEAN_MEMO.md` §3, `HANDOFF.md` §3. No PD-T4/D-T4 id. PD-T4-3 covers `A6:lemGauss`, `A6:lemG` and the bound on $\tilde V_N$ that R4 removed, not this step.
- Rule: **(i) no** in the paper (the step is inside the proof of Part 5(d); in the Lean it is one lemma); (ii) yes, the conclusion $\E e^{ia\cdot\tilde V_N}\to e^{-a^\top\Sigma a/2}$ is identical and no printed constant is involved; (iii) yes; **(iv) no**: the paper is the longer side.
- Origin: the original signed proof against the frozen Lean. R4 edited the neighbouring sentences and deliberately kept the bound on $V_N$ because the paper's route needs it.
- Options: (a) HQ registers it as a PD-T4 item and accepts it, noting that both paper estimates are machine-checked though unused; (b) a zero-Lean paper edit replacing l.680–685 by a Slutsky citation (about −3 lines; needs a verified citation that the method list at l.8–12 does not yet have); (c) after the freeze, rewire `normalized_charFun` through `phase_perturbation`.

**F3. Lemma `A6:lem2` (P3).**
- Paper (l.243, 266–269): the $D=N(T+L+5)$ draws from $\pi_0$ are iid $\pi_0$. Part 4 (l.607), the event of Part 4 (l.760) and random-calibration (b) (l.776) then write equalities $\{1-\pi_0(S)\}^D$.
- Lean: no declaration of the joint law. `SM.rule_backward` 858 gives the conditional miss mass $1-\pi_0(S)$ of one backward call after any prefix event; `rule_island` 1261 chains the $D$ calls; `island_draws_miss_le` 1316 concludes $\P(\text{no draw}=S)\le\{1-\pi_0(S)\}^{D}$. All later uses (`thm_smc_part4_of_backward`, `GlueStreams.hdraw_fixedN`, `hdraw_asymp`) are inequalities.
- This is the same route (the conditional law of each call given the past, multiplied over the calls). It is a coverage gap, not a route difference: the Lean proves the consequence that `thm:smc` needs, and the theorem states only upper bounds.
- Record: the frozen hand-off row `A6:lem2` says "(P3) UNVERIFIED Lean name"; `plan/LEAN_MAP.md` §2 says "a full concrete P3 product-law export is unverified". No PD-T4/D-T4 id.
- Origin: the original signed proof against the frozen Lean; B's R3 kept the equality at l.760 that the base already had.
- Options: (a) HQ registers it as a D-T4 item ("(P3) is formalised through its consequence"); (b) nothing in the paper needs to change for correctness.

### 2.3 Equivalent forms that I classed SAME

These are reorganisations of one argument, with the same ingredients and the same constants. I did not class them as route differences. HQ can reclassify.

| Id | Step | Paper | Lean on the path | Paper-form twin at the tag |
|---|---|---|---|---|
| E1 | Part 1 mean (row 23) | sum of the telescope $\sum_tU_t$ with $\E U_t=0$ | induction on the horizon with the same two facts (`Run.weighted_mean` 658: `integrate_step`, `Flow.forecast`) | `lem6_telescope` 331 with `integral_U` 653 |
| E2 | Variance recursion (row 24) | $A_{t+1}\le(1-1/N)A_t+c(1-c)/N$ with $A_t=\sum_{r<t}\E U_r^2$ | the same recursion for $\E[(z_t\eta_t(H_t))^2]$ (`second_rec` 1116, `second_bound` 1152), with the same inequality $z^2\Phi(H^2)\le z\Phi(H)$ | `Run.variance_rec` 2280 is the paper's display word for word; no user |
| E3 | $T$ instead of $T+1$ for the evidence (rows 27, 30) | "$U_T=0$ for $f=1$" in Lemma 8 | $z_T=z_{T-1}\eta_{T-1}(\bar G_T)$ and Lemma 8 at horizon $T-1$ (`evidence_hoeff` 1060) | `lem8_zero_final` 2218, `lem8_tails` 2234; no user |
| E4 | Lemma 9(a) convexity (row 28) | two convexity steps: on the triangle at $(x,y)$, then on $[0,u]$, $[-v,0]$ | one convexity step on the triangle at $(zx,zy)$ (`triangle_exp` 876) | `SmcBvs.exp_convex_triangle_le` (`AnalyticHelpers` 47); off the path |
| E5 | Bias $\tfrac12\sqrt V$ (row 36) | $\lvert\Cov(W_r,\widehat{\mathrm{PIP}})\rvert$ with $\Var(\widehat{\mathrm{PIP}})\le1/4$ | Cauchy–Schwarz for $\E[(1-W)(Y-a)]$ at $a=1/2$, with $(Y-\tfrac12)^2\le\tfrac14$ (`Dynamics.bias` 1845) | none needed |

## 3. Re-check of the four B Lean memos against `d4274727`

All four memos read `origin/lean/thm4` before the tag. Every declaration they name exists at the tag at the line they give, except as noted.

| Memo | Claims confirmed at the tag | Corrections |
|---|---|---|
| **R1** | `FK`: `Run.lem9` 1029 with `(ht : t ≤ T)` and `hku : (t+1)*u < 2`; `lem9_conditional` 964; `lem9_iterate` 983; `evidence_exp_plus` 1066 and `evidence_exp_minus` 1074 call `I.lem9 ht.le` with $(G_t,0)$, $(0,G_t)$; `Dynamics.evidenceMoments` 1306 writes $T=t+1$; `lem10_B_upper` 1547 calls `I.lem9 le_rfl` at 1569. `AnalyticHelpers` docstrings at l.10 and l.79. Lean delta 0 | **One.** The memo lists `AnalyticHelpers.exp_convex_triangle_le`, `psiPlus`, `psiMinus`, `psiPlus_iter_le`, `psiMinus_iter_ge` as the Lean of (a) and `A6:e-psi`. They exist (l.47, 82, 85, 147, 178), but `AnalyticHelpers` is not imported by any module on the path of `thm_smc_*`. The declarations on the path are `FK.triangle_exp` 876, `ψplus` 819, `ψminus` 820, `psi_plus_iterate` 828, `psi_minus_iterate` 851 |
| **R2** | `FK`: `part3` 1685, `Dynamics.failure` 1988 (evidence events closed, inclusion events open), `simultaneous` 1995, `simultaneous_bounds` 2401. `P123`: `good_errors` 352 (it uses `simultaneous_bounds` at 359), `part3_of_fk_run` 415, `part5a_rates_of_fk_run` 504 with its local `union_bound`. `RC.ae_tendsto_zero_of_exp_tail` 154. The update line is right: `MainFixed` l.145 and `MainRandom` l.46 call `part5a_rates_of_fk_run`. Option A (0 lines) holds | None. Addition: `part5a_rates_of_fk_run` is `A6:e-tail` for every $s>0$ and $N$ (take $x=s\sqrt N$), so the paper's single display has an exact Lean statement |
| **R3** | `RC`: `map_pair_restrict` 11, `measure_section` 24, `condProbLE_of_indep` 38, `condMeanLE_of_indep` 51, `condMeanEq_of_indep` 67, `condAbsMeanLE_of_indep` 85, `measurable_condLaw` 111, `disintegrate_condLaw` 118 (kernel written `(ν.map fun u => V (c, u))`), `ae_tendsto_zero_of_random_exp_tail` 172 (fibres `T_fn ⁻¹' {τ}`), `ae_eventually_not_of_random_geom_tail` 202. `RGB`: `limits_of_rate` 148, `random_calib_asymp_of_fixed` 258, `random_means` 534, `random_weight_bounds` 593, `random_pip_mse_bounds` 707, `random_pip_bias_bounds` 730, `scoreI` 781, `random_score_bounds` 813, `random_calib_fixedN_of_fixed` 871. `P5B`: `condLawIsland_clt` 1389, `condLawPool_clt` 1405, `random_calib_part5d_clt` 1423. `St`: `condLawIsland` 656, `condLawPool` 661. `GlueStreams` docstrings name both consumers (l.60, 93, 131, 143, 177, 202). Lean delta 0 | **One precision.** For the event of Part 4 the Lean has the bound $\le\{1-\pi_0(S)\}^D$ (`GlueStreams.hdraw_fixedN` 191 from `SM.island_draws_miss_le`), not the equality $\mathcal K(\mathfrak c,\{1\})=\{1-\pi_0(S)\}^D$ that the paper writes at l.760 (base text; see F3) |
| **R4** | `CLT.gaussian_limit` 1092 has exactly three hypotheses (§5). Its users are l.1135 (inside `normalized_charFun` 1125), l.1194 (inside `smc_vector_clt` 1147), l.1225 (inside `pooled_limit` 1219); then `P5B` l.209 and l.1004. `NormalBridge.lean` is not in the tree at the tag. The chain `scaled_estimate_ms` 275 → `vector_second_moment_of_horizons` 1027, `vector_second_moment` 1018, and `phase_perturbation` 707 (docstring from 704) has no user outside itself in the 25 modules. Lean delta 0 | None for the tag. I did not read `lean/thm5`, so "no user on `lean/thm5`" is unverified here. The memo's remark that the Lean takes the Slutsky route is the substance of F2 |

## 4. PD-T4 and hand-off items: status in the final A6

| Item | Status |
|---|---|
| PD-T4-1 | Closed in the paper (l.581–582 is the test of `epsilonStar`) |
| PD-T4-2 | Closed in the paper (l.122–123) |
| PD-T4-3 | Paper and Lean both use Lévy; R4 made the statement of `A6:lemGauss` one-to-one with `gaussian_limit` |
| Hand-off §5.1 ABS-FK, ABS-CLT, ABS-STREAM, COND | Generality of the Lean cores; rows 59, 43–49, 10, 54 are LF or the paper's route |
| Hand-off lock list | All 45 labels are present in the final A6. The frozen file's line numbers are those of the 1003-line A6; use `HANDOFF_STEPMAP.md` for A and A-F1 and §1 here for B. Its rows that name `NormalBridge.*`, `StreamCore.*` or `AnalyticHelpers.*` as the Lean of a step are stale or off the path (§0) |

## 5. Live consumers (Thm 5 Lean)

Consumer declarations named by the manager, with what each encodes.

| Declaration (at the tag) | A6 item it encodes |
|---|---|
| `Structure.concreteDynamics` 110 (with `concreteModel` 31, `concreteGrid` 71, `KernelStepHyp` 88) | the kernels $K_{\xi_t}$, $\mathbf K_T$ of "Rounds and records" and `A6:def-island`; the definitions of `A6:resc`; the conclusion of `A6:lem3` (field `invariant`); `A6:lem4`(c) (field `recording_mean`) |
| `Structure.stageState` 643, `terminalRows` 682, `interiorArray` 707, `terminalArray` 711 | `A6:def-island` (populations $X_t^i$, terminal records) |
| `Structure.islandFlowRun` 2822 | `A6:lem2` (P1), (P2), with $\Phi_t$ of `A6:e-Phi` |
| `Structure.islandFlowRun_evidence` 2829 | `A6:e-W` |
| `Structure.islandFlowRun_estimate` 2838, `island_inclusion` 726 | the display of `A6:def-island`: $\widehat{\mathrm{PIP}}_{r,j}=N^{-1}\sum_ih_j(X_T^i)$ |
| `Wave4.drawBackwardHyp` (`GlueBackward` 891) | `A6:lem0` |
| `Proof.thm_smc_*` | `thm:smc`, `sections/04_main_results.tex` l.444–536 |

**(C1) Confirmed.** None of R1–R4 changes the statement of any A6 lemma or display that these declarations encode.
- I compared the A6 at the tag (863 lines, = A + A-F1) with the final A6 by labelled environment (29 environments, 45 labels, script on both blobs). Exactly three bodies differ: the lemma `A6:lem9` (item (b) only), the display `A6:e-exb` inside it, and the lemma `A6:lemGauss`. `A6:e-tail` moved from Part 5 to Part 3 with a byte-identical body. R3 changes prose of `A6:random` only.
- `A6:lem0`, `A6:def-island`, `A6:lem2`, `A6:lem3`, `A6:lem4`, `A6:e-W`, `A6:e-Phi` and every other labelled statement are byte-identical.
- `Structure.lean` and `GlueBackward.lean` contain no reference to Lemma 9, $\psi_\pm$, exponential moments, characteristic functions or the normal law (`grep`).
- `thm:smc`: against `main` at the merge point `7719eae4`, commit B changes only `A6_thm4.tex` under `Manuscript/` and nothing under `Lean/`. Against the tag, `04_main_results.tex` differs in one line (l.815, the "(SP)" paragraph of another pod, outside l.444–536).

**(C2) Confirmed.** `A6:lemGauss` is encoded by none of the declarations above. Its only Lean counterpart is `AbstractCLT.gaussian_limit`, which is used inside `AbstractCltCore` and through `Part5Bridge`. At `d4274727`, `AbstractCltCore.lean` l.1088–1090 (section variables) and l.1092–1097:

```lean
variable {d : ℕ} {Ω : ℕ → Type*} [∀ k, MeasurableSpace (Ω k)]
  {P : (k : ℕ) → Measure (Ω k)} [∀ k, IsProbabilityMeasure (P k)]
  {Γ : Matrix (Fin d) (Fin d) ℝ}

theorem gaussian_limit {X : (k : ℕ) → Ω k → Vector d} (hΓ : Γ.PosSemidef)
    (hm : ∀ k, AEMeasurable (X k) (P k))
    (h : ∀ a, Tendsto (fun k => charFun ((P k).map (X k)) a) atTop (𝓝 (gaussianCF Γ a))) :
    TendstoInDistribution X atTop id P (normalLaw d Γ) := by
  apply TendstoInDistribution.of_tendsto_charFun hm aemeasurable_id
  simpa only [Measure.map_id, normalLaw_charFun hΓ] using h
```

It requires neither "finitely many values" nor $\sup_N\E\lvert Y_N\rvert^2\le C_2$. No caller passes such a fact (`normalized_charFun` l.1135, `smc_vector_clt` l.1194, `pooled_limit` l.1225).
