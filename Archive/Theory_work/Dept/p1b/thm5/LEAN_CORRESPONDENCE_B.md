# Lean-correspondence check: Theorem 5 / Corollary 4 / Remark `rem:search`, paper B r2 vs frozen Lean

Non-author reviewer (Fable CT), 2026-12-09. Read-only on both sides.

| | |
|---|---|
| **Paper** | `dd8e7c384e4929cc74d479c0407b60a965d47f71` ("B r2", held): `Manuscript/jrssb_draft/appendix/A7_thm5.tex` (690 lines), statements in `sections/04_main_results.tex` (`sec:res-t5`) |
| **Lean** | `lean/thm5 @ a62adb884b227e55ca1057aacd04db3d162c4972` (cold FINAL passed, 0 sorry, 17 mains): `Lean/SmcBvs/Thm5/*.lean`, map `Lean/CP1_thm5.md` |
| **Verdict** | **CONSISTENT WITH FLAGS** |
| Steps mapped | 93: **SAME 59, LEAN FINER 16, DOCUMENTED DIFFERENCE 18, MISMATCH 0** |
| Flags | 8: five route-rule flags (F1–F5, each fails the rule on (iv); F1 and F3 also on (ii)), three reference/statement flags (F6–F8) |

**Summary.**
- Every A7 proof step has a Lean counterpart on the same skeleton, with the same lemmas in the same roles and the same constants ($B+5$, $21$, $u=16$, $C_{\rm cert}=5\sqrt2$, $2C_Er_n$, $4/n+2/\log^2n+2/\log n$, $1/128$, $c_y$, $d_n^*$, $q_n^*$).
- The two exceptions are declared free in `THEORY_LOCKS.md` §1.5 and are not formalised: "The class $s_0=1$" and "Sufficient conditions for (V0)".
- The three last-closed mains match the paper steps they formalise (§2).
- B1, B3, B5 are each compatible with the frozen Lean (§3). After B3 the (C.1) fit step is the **same** route on both sides, so the deviation note PD-T5-6 is obsolete.
- No step is a MISMATCH. The flags are five small route differences inside tool steps, none of which buys material paper space, two sets of stale Lean docstring references, and one unformalised prose qualifier.

**Conventions.**
- Paper lines "l.N" are lines of the B r2 file (as in `HANDOFF_B.md`). Lean docstrings still cite the pre-commit-A numbering (note N1).
- Lean names are in namespace `SmcBvs.T5` unless prefixed; file names are relative to `Lean/SmcBvs/Thm5/`.
- How I read condition (iv) of the route rule: "the paper is materially shorter because it does not follow the Lean route". Where the two routes cost the same number of printed lines, or the paper's is the longer one, (iv) fails. If HQ meant something else by (iv), F1–F5 should be re-read; the facts in each row stand either way.
- Method: all of A7 and `Proof.lean`, `ScoreInsert.lean`, `Improve.lean`, `CertC2.lean` in full; the abstract `lemM` block of `OneIsland.lean`; module docstrings and the statements of the named declarations elsewhere. I did not re-check Lean proofs line by line (the build did) and I did not rebuild.

---

## 1. Step table

Classes: **SAME** (same route, same intermediate statement); **FINER** (Lean splits or makes explicit; same route); **DOC** (documented difference, source cited); **MISMATCH** (none).

### 1.1 `A7:s-conv` (l.20–158)

| # | Paper step | Lean declaration(s) | Class | Note |
|---|---|---|---|---|
| 1 | Notation; fixed data and calibration (l.22–40) | `Statement.lean`: `deltaZ`, `rhoZ`, `o0Z`, `markRound`, `eRec`, `eBar`, `errIsland`, `errPool`, `visitRec`, `nuIsland`, `nuPool`, `Uvis`, `islandTerms` (`islandRun_pipHat_eq : rfl`) | SAME | CP1 S-6…S-9 |
| 2 | (R-B) (l.42–43) | `RunSetup` (`ssOf`, `Cal`, `Deliv`, `branch`), `RunLaw.meas_*`; `OneIsland.countable_samplerSettings`, `measurable_of_param` | DOC | D-T5-16 (encoding) |
| 3 | (R-C) (l.43–47) | `RunLaw.iid`, `RunLaw.indep` (one island at a time; nothing on the joint law of the $R$ streams) | DOC | D-T5-8, accepted by HQ: stated on the whole space, not only on valid data |
| 4 | `A7:lemM`, statement (l.49–56) | `OneIsland.lemM`, `lemM_run` | SAME | **B1.** `g : α → β → ℝ≥0∞`; conclusion in integrated form over every measurable `A` |
| 5 | `A7:lemM` proof: independence of $U^r$ and $X$ by rectangles (l.63–70) | hypothesis `RunLaw.indep r` | DOC | D-T5-8: Lean assumes the independence the paper reads off (R-C) |
| 6 | `A7:lemM` proof: bounded case by `A6:lem1`(b), then $g\wedge m\uparrow g$ (l.70–74) | `lemM_map_restrict`, `lemM` (Tonelli: `lintegral_prod` on the product law) | DOC | `HANDOFF_B.md` §3 B1. Route difference → **F2** |
| 7 | `A7:lemM`(a) (l.57–58, 76–77) | `lemM_le`, `lemM_measure_le`, `lemM_run_le`; $\mathbb 1_{\mathcal L_n}$ a function of $X$: `launch_eq_preimage`, `measurableSet_launchSet`, `measurableSet_launch` | FINER | `h` need not be measurable in Lean |
| 8 | `A7:lemM`(b) (l.59–60, 77–79) | `lemM_sum_le`, `lemM_sum_measure_le`, `measure_le_capped` | FINER | capped outer-measure form added |
| 9 | Joint measurability (l.82–99) | `Measurable.lean`: `DMeas.*`, `measurable_mS` … `measurable_hRec`, `measurableSet_validData`, `measurable_of_pieces`; `MeasurableRun.lean`: `dmeas_catDraw` … `dmeas_drawRound`, `piece_stageFold`, `piece_terms`, `measurable_termsFun`, `measurable_terms_sum`, `measurable_Zhat`, `measurable_pipHat`, `measurable_eBar`, `measurable_nuIsland`; `OneIsland.measurable_run_ssOf` | FINER | PD-T5-2. Thresholds proved measurable (the paper says continuous); structural induction over the cursor-threaded definitions replaces the induction up to $\bar k$; no "retained column set" piece (D-T5-1) |
| 10 | Where `A7:lemM` is used (l.101–115) | `OneIsland`: `gWe`, `gD`, `gU`, `HypT1Avg` … `HypT3U`, `inst_T1_island`, `inst_T1_pool`, `inst_T3_U`, `inst_T2_abs`, `inst_T2_D`; `LargeSample.instT3URel` | FINER | all integrands are `ofReal` of nonnegative reals |
| 11 | The target, $z\notin\Omega$ (l.117–125) | `LargeSample.half_lt_deltaZ_of_not_mem`, `launchNull_of_omega`; `OneIsland.goodSet`, `launch_le_good` | DOC | D-T5-5, PD-T5-1: no convention $e\equiv1$, $\nu\equiv1$, $U\equiv0$; Lean splits $\mathcal L_n$ on $\{z_n\in\Omega\}$ |
| 12 | Input (IN) (l.127–132) | `SelectionInput`: `selection_input_outerExp`, `selection_input_joint`, `selection_input_tail`, `markov_half_joint`, `lossExact_of_exceptional` | SAME | D-T5-7 (constants are Theorem 2's) |
| 13 | (In-1) (l.136–138) | `Round`: `stepMarg`, `piPost_stepMarg_balance`, `piPost_stepMarg_invariant` | FINER | proposal-marginalised step kernel at $\varphi=1$ |
| 14 | (In-2) (l.139–141) | `FirstVisit.piBar_round_marginal` | SAME | |
| 15 | (In-3) (l.142–148) | `Round`: `pathLaw`, `sum_Rker_xi_eq`, `sum_Rker_eq_orders`; `AbstractTransfer`: `terminal_condexp`, `proposal_last_mean`, `estimate_integral_proposal` | FINER | |
| 16 | (In-4), `A7:FK` (l.149–157) | `AbstractTransfer`: `FK_stage`, `FK_interior`, `FK_terminal`, `Wstage_zero`, `Wstage_last`, `Wstage_pos`; `TransferT.W_ae`, `W_mul_mean` | SAME | |

### 1.2 `A7:s-T` (l.160–321)

| # | Paper step | Lean declaration(s) | Class | Note |
|---|---|---|---|---|
| 17 | `A7:stay`(a) (l.164–176) | `Round`: `gibbs_exit_eq`, `sum_gibbs_exit_le`, `exit_le_rhoZ`, `exit_sum_le`, `stay_fixed`, `stay_fixed_prob`, `stay_avg` | FINER | $1-(B+3)\rho_z$ |
| 18 | `A7:stay`(b) (l.166, 178–179) | `Round.abs_oProb_sub_indZ_le` | SAME | |
| 19 | `A7:dom` (l.182–188) | `Round`: `dom_step`, `dom_list`, `dirac_compU_le`, `dirac_compU_mean_le`, `steps_dirac_compU_le` | SAME | |
| 20 | `A7:round` (l.190–199) | `Round`: `markMean` ($=G_\sigma$), `markMean_le_one`, `markMean_at_le`, `round_avg_at_le` | SAME | $(B+3)\rho_z+\delta_z$ |
| 21 | Step 0 (l.203–209) | `TransferT`: `errIsland_le_eBar`, `eBar_mem`, `errPool_le_avg`, `errPool_le_avg_eBar` | SAME | |
| 22 | T(1): $\bar\pi(m_u)\le(B+5)\delta_z$ (l.211–216) | `Round.round_avg_piPost_le`, `FirstVisit.piBar_eRec_le` | SAME | |
| 23 | T(1): `A7:FK` at $t=T$, $\bar e_r\le W_r\bar e_r+(1-W_r)^+$, mean, Markov tail (l.216–220) | `AbstractTransfer`: `T1_pointwise`, `T1_mean`, `T1_markov`; `TransferT.thm_bridge_T1` | SAME | |
| 24 | T(1) pooled form (l.222–224) | `TransferT.errPool_le_weighted`; `AbstractTransfer.T1_pooled_mean`, `T1_pooled_markov` | SAME | |
| 25 | T(2) recursion (l.229–235) | `AbstractTransfer`: `T2_recursion`, `T2_uh` | SAME | |
| 26 | T(2) one stage (l.237–241) | `T2_term`, `T2_one_stage` | SAME | |
| 27 | T(2) telescoping (l.243–245) | `T2_monotone`, `sum_posPart_monotone`, `T2_telescope`, `T2_sum_u0` | SAME | |
| 28 | T(2) conclusion (l.247–253) | `T2_pointwise`, `T2_conclusion`, `T2_abs`; `TransferT.thm_bridge_T2` | SAME | |
| 29 | T(3) visit, $D\le\nu+U$ (l.255–261) | `Statement.visitRec`, `FirstVisit.visitRec_iff`; `TransferT`: `Uvis_mem`, `eBar_le_split`, `errPool_le_nu_U` | SAME | explicit $U$ (D-T5-4) |
| 30 | T(3) Claim and its proof (l.263–276) | `FirstVisit`: `chain_hit_end_le`, `round_hit_end_le`, `chain_visit_le`, `KT_visit_mark_le`, `KT_visit_claim`, `KT_visit_claim_ite`; `Round.markMean_piPost_div_le`, `steps_then_round_le` | FINER | first-visit decomposition as a two-level recursion (inside a round with fixed order; over rounds with the order-averaged $G$); `FirstVisit.lean` docstring |
| 31 | T(3) bound on $U$ (l.278–281) | `AbstractTransfer`: `terminal_condexp`, `T3_bound`, `T3_bound_U`, `T3_pooled`; `TransferT.thm_bridge_T3` | SAME | |
| 32 | T(3) second claim (l.283–285) | `FirstVisit.piBar_nonvisit_le`, `piBar_nonvisit_le'`; `AbstractTransfer.T3_second` | SAME | |
| 33 | T(4) (l.287–290) | `Scoring`: `isSuccMax_of_half`, `pipPost_lower_of_mem`, `pipPost_upper_of_not_mem`, `eq_of_isBestScored_of_half`, `thm_bridge_T4` | SAME | |
| 34 | T(5) (l.292–300) | `Scoring`: `piSet_bounds`, `abs_pipList_sub_pipPost_le`, `abs_pipList_sub_indZ_le`, `zList_div_Zev`, `mpmList_eq_of_half`, `mem_of_isTopStore_of_half`, `thm_bridge_T5` | SAME | |
| 35 | Large-sample reading of T(4), T(5) (l.305–307) | `LargeSample.null_T4`, `list_T5`; at $S_0$: `CertS0.thm_bridge_S0` | SAME | |
| 36 | Large-sample reading of T(1) (l.308–312) | `OneIsland.inst_T1_island`, `inst_T1_pool`; `LargeSample`: `null_T1_island`, `null_T1_pool`, `null_T1_mpm`; `Scoring.half_le_errPool_of_mpmHat_ne` | SAME | $\theta'=1/4$ |
| 37 | Large-sample reading of T(3) (l.313–316) | `OneIsland.inst_T3_U`; `LargeSample`: `null_U`, `null_T3_D`, `null_T3_mpm` | SAME | |
| 38 | Large-sample reading of T(2) (l.317–319) | `OneIsland.inst_T2_abs`, `inst_T2_D`; `LargeSample`: `null_T2_W`, `null_T2_D` | SAME | |
| 39 | General $B_n$ (l.320) | `LargeSample.rho_tail` (right disjunct of `hmove`), `deltaB_tail`, `rho_plain_tail` | SAME | main: **`thm_bridge_T_large`** (§2.1) |

### 1.3 `A7:s-C1` (l.323–336)

| # | Paper step | Lean declaration(s) | Class | Note |
|---|---|---|---|---|
| 40 | C1(a) (l.325–327) | `Scoring.thm_bridge_C1a` | SAME | D-T5-15 (encoding at $\hat H=z$) |
| 41 | C1(b) (l.329–331) | `Scoring.piPost_le_half_of_passAGM`, `…AGP`, `…EV`; `SelectionInput.markov_half_joint`; `CertS0.thm_bridge_S0` | SAME | |
| 42 | Guarded delivery (l.333–336) | `CertS0.thm_bridge_guarded` | DOC | D-T5-12: every predicate $\Phi$ of outcome and outputs, arbitrary output type |

### 1.4 `A7:s-C2` (l.338–637)

| # | Paper step | Lean declaration(s) | Class | Note |
|---|---|---|---|---|
| 43 | (E1) (l.342–343) | `Design.lambdaMin_principal_mono`, `designEvent_gram_floor_sub` | SAME | |
| 44 | (E2) (l.344–347) | `ImproveBounds.resid_floor`, `resid_col_floor` | SAME | |
| 45 | (E3) (l.348–351) | `Design.DesignAux.quad_rowsum` with `le_lambdaMin_iff` | SAME | quadratic-form form (PD-T5-5) |
| 46 | (E5) (l.352–356) | first half: `Noise.dir_tail_fixed`; second half ($\chi^2_{n-1}$ mean and variance): no counterpart | DOC | `Noise.lean` docstring: Lean uses `LX.tail_N1` → **F3** |
| 47 | (E7) (l.357–358) | `SelectionInput`: `setLIntegral_cap_le`, `tendsto_setLIntegral_cap`, `tendsto_measure_of_le_cap`; `LargeSample`: `setLIntegral_cap_le_tail`, `launchNull_of_cap`; `OneIsland.launchNull_of_cap` | FINER | outer-measure form |
| 48 | `A7:design`, statement (l.361–371) | `Design`: `epsD`, `CD`, `designEvent`, `design_fixed_windows` | DOC | PD-T5-5, lock v1 §3: $C_D=528$; failure bound $4/n$ and row-sum floor $(s+w)\epsilon_n$ as in the paper. Qualifier on $n_D$ → **F8** |
| 49 | `A7:design` Step 1 (l.377–380) | `SGq_of_mgf`, `SGq.single` inside `designEventMoments_prob` | SAME | ruled |
| 50 | `A7:design` Steps 2–3 (l.382–397) | `DesignAux.subg_prod_mean_tail`, `prob_bad_prod`, `prob_bad_mean` (`Cor2G.subg_mean_tail`) | DOC | PD-T5-5: mgf route for the product instead of the Vershynin citations. **Ruled by HQ, not flagged** |
| 51 | `A7:design` Step 4 (l.399–411) | `sampleCovX_eq`, `cstd_near`, `corr_near`, `mem_designEventMoments_of_good`, `designEventMoments_prob` | SAME | |
| 52 | `A7:design` Step 5 (l.413–417) | `quad_rowsum`, `window_floor`, `gram_floor_sub`, `designEventMoments_subset`, `design_fixed_windows` | SAME | |
| 53 | `A7:improve`, statement (l.420–427) | `Imp.not_addStationary_of_good` (deterministic part), `Imp.tests_eventually` (index), `Imp.bad_prob` (probability); "$\to0$" in `c2i_display` | FINER | **B5**, §3. Exported conclusion is `¬ AddStationary D S`; the improving $j\in S_0\setminus S$ is produced inside the proof |
| 54 | Notation of `A7:improve` (l.429–435) | `ScoreInsert`: `eps0`, `xIns`, `BIns`, `cIns`, `aIns`, `zIns`, `deltaIns`, `priceIns` | SAME | |
| 55 | (C.1) prior ratio (l.443) | `modelPrior_insert_div` | SAME | |
| 56 | (C.1) determinants, Schur complement (l.444–447) | `DS_insert` (`Dfac_eq_DW`, `DW_step`: determinant lemma for the rank-one update of $W=X_SX_S^\top$) | DOC | `ScoreInsert.lean` docstring l.24–25; `HANDOFF_B.md` §3 B3. Route difference → **F4** |
| 57 | (C.1) fit, Sherman–Morrison (l.447–455) | `Qscore_eq_inv`, `BIns_eq_inv`, `gram_insert`, `quad_inv_add_rankOne`, `quadInv_step`, `deltaIns_eq`, `QS_insert` | SAME | **B3**, §3. Quadratic-form version of Sherman–Morrison |
| 58 | (C.1) assembled (`A7:C1`, l.438–442, 456) | `log_gamma_insert`, `gamma_insert_div` | SAME | |
| 59 | (C.2) (l.458–465) | `cIns_nonneg`, `cIns_le_aIns`, `detRatio_le`, `priceIns_le`, `log_two_mul_add_le`, `priceIns_le_ell` | FINER | PD-T5-4 ($n\ge2$ made explicit). $c_j\le a_j$ by the variational form → **F5** |
| 60 | (C.3) (l.467–479) | `Noise`: `noiseU`, `etaVec`, `tCoef`, `kappa`, `muSig`, `law_eq_map`, `law_apply`, `kappa_smul_ystd`, `tCoef_sq`, `ytilde_dot`, `Qscore_ytilde`, `const_null`, `nonconst_ae`; `ScoreInsert.fitGain_ge`; `ImproveBounds.GoodData.fitGain_eq` | FINER | |
| 61 | (C.4)(a) (l.483–485) | `GoodData.design`, `designEvent_ratio`, `GoodData.gapSupp`, `tCoef_sq_ge`, `tCoef_sq_le` | SAME | Lean carries the lower bound `lamD` $=\varphi^2-(s+u)\epsilon_n$ in place of the realised $\lambda_n$ (docstrings) |
| 62 | (C.4)(c), Chebyshev (l.486–487) | `Noise.eta_norm_tail` (`LX.tail_N1` at $t=\log n$, needs $\log n\ge16$) | DOC | `Noise.lean` docstring, `REUSE_INVENTORY.md`, `HANDOFF_B.md` §3 B5. Route difference → **F3** |
| 63 | (C.4)(d) (l.488–496) | `Noise`: `Qidx`, `card_Qidx_le`, `hDir`, `gDir`, `gramProj_eq_colProj`, `union_dir_le`, `dirs_union_le`, `dirs_tail`, `tauSq`, `tauSq_le` | FINER | directions defined for every design, zero when "left out" |
| 64 | (b) (l.500–503) | `ImproveBounds.sum_beff_sq_le`, `GoodData.mu_sq_le` | SAME | |
| 65 | (e) (l.504–505) | `GoodData.ytl_sq_le`, `GoodData.beta0_le` | SAME | $c_y=4s\bar\kappa/\varphi^2+4$ |
| 66 | (f) (l.506–508) | `lamD_ge_half`, `one_le_g`, `epsDd_le`, `rhoD_le` | SAME | $d_n^*$, $q_n^*$ identical |
| 67 | (g) (l.509–511) | `ell_ge_half`, `ell_le`, `epsD_le_dim` | SAME | `epsD_le_dim` is proved but unused: `tests_eventually` uses `tendsto_epsD` |
| 68 | Set-up after (g): $S=A\cup J$, feasibility, interlacing (l.513–516) | `GoodData.insert_mem_Omega`, `mem_Qidx_of`, `designEvent_gram_floor_sub` | SAME | |
| 69 | (C.5) (l.518–526) | `Qscore_le_rsd`, `rsd_sq_le`, `GoodData.denom_le` | SAME | |
| 70 | (C.6) (l.528–542) | `Bm`, `Rm`, `Bm_eq`, `Rm_nonneg`, `Rm_le`, `den_arith`, `delta_generic`, `GoodData.delta_ge` | DOC | `ImproveBounds.lean` docstring: smoother sandwich for $R_S$ instead of the eigenvector argument → **F5** |
| 71 | (C.7a), display `A7:amp1` (l.544–554) | `jstar_generic`, `GoodData.exists_jstar`, `tCoef_ge_betaMin`, `amp_identity`, `exists_jstar_beta` | DOC | `ImproveBounds.lean` docstring; `HANDOFF_B.md` §6.2 (B4 withdrawn). Route difference → **F1** |
| 72 | (C.7b), display `A7:amp2` (l.555–559) | `jstar_generic` (second conjunct), `exists_jstar` | SAME | |
| 73 | (C.8) (l.562–572) | `Imp.gain_C8`, `Tests.t4`, `Tests.t5` | DOC | `Improve.lean` docstring: the three-inequality chain is merged into `t5`; the constants $1+\eta_0/\sqrt2$ and $1+\eta_0/(2\sqrt2)$ are not Lean statements. Same route (note N3) |
| 74 | (C.9) (l.574–585) | `Imp.gain_C9`, `Tests.t6`–`t11` | SAME | $\varphi^2/(128s)$ identical |
| 75 | (C.10), index $n_C$ (l.587–597) | `Imp.Tests`, `tests_at`, `tests_eventually` (`t5_real`, `t7_real`, `t8_real`, `t11_real`, `ev_*`) | FINER | **B5**, §3. Lean lists the tests the paper no longer lists. See **F7**, **F8** |
| 76 | (C.10), $P^*(\mathcal G_n^c)$ (l.597–598) | `Imp.bad_prob` | SAME | same budget; onset $\max\{n_D,e^{16}\}$ |
| 77 | C2(i) (l.604–610) | `c2i_display`, `CertC2.c2i_lists`; main **`thm_bridge_C2i`** (§2.2) | SAME | |
| 78 | C2(i′) (l.612–615) | `CertC2.addStationary_of_noImprovement`, `c2i_search` | SAME | PD-T5-3 |
| 79 | C2(ii) (l.617–627) | `CertC2.c2ii` | SAME | Lean bounds by $P(\text{event of (i)})+2C_Er_n$, which is at most the paper's $P^*(\mathcal G_n^c)+2C_Er_n$ for $n\ge n_C$ |
| 80 | Converse (l.629–631) | `Scoring.addStationary_of_half`, `passH_of_half`; last conjunct of `thm_bridge_S0` | SAME | |
| 81 | The class $s_0=1$ (l.633–637) | none | DOC | not formalised; free by `THEORY_LOCKS.md` §1.5 |

### 1.5 `A7:s-search`, the C2 sentence, `A7:s-visit` (l.639–690)

| # | Paper step | Lean declaration(s) | Class | Note |
|---|---|---|---|---|
| 82 | Display of `rem:search` (l.641–647) | `CertS0.rem_search` (conjunct 1), `Scoring.list_outputs_of_half` | SAME | |
| 83 | $K_\varepsilon r_n$ form; C1(b) without $\{S_0\in\mathcal S_c\}$ (l.649–653) | `rem_search` (conjuncts 2–5), `SelectionInput.selection_input_tail`, `Scoring.abs_zList_div_sub_one_le` | SAME | |
| 84 | (SP) under P2, block clause (l.655–657) | `Scoring.rem_search_P2` | DOC | D-T5-14: deterministic, $2\lvert S\rvert\le n$ explicit (paper: "for $n\ge2s$", C1 on main) |
| 85 | (SP) for $s_0=1$ (l.658–661) | `CertS0.rem_search_SP` | DOC | D-T5-14, D-T5-1 (ruled): on $\mathcal L_n$ every column is retained, so the event is empty; the paper's bound is `thm_bridge_retained` |
| 86 | C2 Lean-correspondence sentence (l.663–665) | `Proof.thm_bridge_retained` = `Design.const_column_prob` (from `designEventMoments_prob`) | SAME | Lean uses A1, A3, A4 and items (i)–(ii) only (no A2, no floor): exactly "Steps 1–4" |
| 87 | Cor. 4: $D\le\nu+U$, $U=O_P(\rho_{z_n})$ (l.669–671) | `LargeSample`: `cor_visit_core` (conjuncts 1–2), `U_OP_rho`, `instT3URel`, `gUrel`, `tauRel` | FINER | conditional Markov at threshold $K\rho+c$, $c\downarrow0$; $K=42/\varepsilon$ is the paper's $21/K$ at level $\varepsilon/2$ |
| 88 | Cor. 4 display, $\widehat{\rm MPM}$ part (l.671) | `LargeSample.null_T3_mpm` | SAME | |
| 89 | Cor. 4 display, $\widehat{\rm HPM}$ part: $\nu<1\Rightarrow z_n\in\mathcal S_c$ (P3), T(4) (l.671–673) | `LargeSample`: `exists_visit_of_nuPool_lt_one`, `mem_Sc_of_visit`, `hpm_eq_of_nu_lt_one` | SAME | P3 guarded by $\in\Omega$ (CP1 R1) |
| 90 | (V½) (l.675–677) | `cor_visit_core`, `hV` first part | SAME | every $C_n$ (D-T5-13) |
| 91 | (V0) (l.679–680) | `cor_visit_core`, `hV` second part | SAME | |
| 92 | "on $C_n$ the delivered quantities are those of the uninterrupted run" (l.677) | `cor_visit_core` last conjunct; `mpmOf_eq`, `errOf_eq` | FINER | main: **`cor_visit`** (§2.3) |
| 93 | Sufficient conditions for (V0) (l.682–690) | none | DOC | not formalised; CP1 §1.5, `THEORY_LOCKS.md` §1.5 |

---

## 2. The three last-closed mains

### 2.1 `thm_bridge_T_large` ↔ "Large-sample readings" (l.302–321): **MATCH**

Lean (`Proof.lean` l.132–160; proof `LargeSample.thm_bridge_T_large` → `T_large_core`):
```lean
theorem thm_bridge_T_large … (hLaw : ∀ n, RunLaw (Ps n) (E n)) (hR : ∀ n, 1 ≤ R n)
    (hOut : ∀ n, RunOutSpec (E n) (out n)) (hzm : ∀ n, TargetMeasurable (zOf n))
    (hconc : LaunchConc Ps E zOf)
    (hmove : (∀ n, ∀ ω ∈ (E n).launch, ((E n).ss ω).B ≤ 16) ∨
      ∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ε < ((((E n).ss ω).B : ℝ) + 5) * (E n).rho (zOf n) ω) :
    LaunchNull Ps E (fun n ω => (E n).tgt (zOf n) ω ∈ (out n ω).Sc ∧ (out n ω).hpm ≠ (E n).tgt (zOf n) ω) ∧
    ((∀ n, StoreSpec (E n) (out n)) → ∀ n, ∀ ω ∈ (E n).launch, (E n).tgt (zOf n) ω ∈ (out n ω).Tlist →
        (∀ j, |pipList … j - indZ … j| ≤ (E n).delta (zOf n) ω) ∧ |zList … / Zev … - 1| ≤ (E n).delta (zOf n) ω) ∧
    (∀ rs a θ, 0 < a → 0 < θ → LaunchNull Ps E fun n ω => θ < (E n).errR (zOf n) ω (rs n) ∧ a ≤ (E n).W ω (rs n)) ∧
    (∀ a θ, 0 < a → 0 < θ → LaunchNull Ps E fun n ω => θ < (E n).err (zOf n) ω ∧ ∀ r, a ≤ (E n).W ω r) ∧
    (∀ a, 0 < a → LaunchNull Ps E fun n ω => (∀ r, a ≤ (E n).W ω r) ∧ (E n).mpm ω ≠ (E n).tgt (zOf n) ω) ∧
    (∀ ε, 0 < ε → LaunchNull Ps E fun n ω => (E n).nu (zOf n) ω + ε < (E n).err (zOf n) ω) ∧
    (∀ ε, 0 < ε → LaunchNull Ps E fun n ω => (E n).nu (zOf n) ω ≤ 1 / 2 - ε ∧ (E n).mpm ω ≠ (E n).tgt (zOf n) ω) ∧
    ((∀ ε, 0 < ε → LaunchNull Ps E fun n ω => ε < (E n).o0 (zOf n) ω) →
      (∀ rs ε, 0 < ε → LaunchNull Ps E fun n ω => ε < |(E n).W ω (rs n) - 1|) ∧
      ∀ ε, 0 < ε → LaunchNull Ps E fun n ω => ε < (E n).err (zOf n) ω)
```
with `LaunchNull Ps E F := Tendsto (fun n => Ps n {ω | ω ∈ (E n).launch ∧ F n ω}) atTop (𝓝 0)`.

Paper (l.302–321), bullet by bullet:

| Paper | Lean conjunct | Intermediate statement |
|---|---|---|
| "Let $\Pi(z_n\mid D_n)\to1$ in probability and $B_n\le16$ (P4), so that $B_n+5\le21$." | `hconc`, left disjunct of `hmove` | `rho_tail`: $(B+5)\rho\le21\rho\le42\delta$ on $\{\delta\le\frac12\}$ |
| "$P^*(z_n\in\mathcal S_c,\ \widehat{\rm HPM}\ne z_n)\le P^*(\Pi(z_n)\le\tfrac12)\to0$; on $\{z_n\in T_{\rm list}\}$ the list bounds are T(5)." | 1, 2 | `null_T4`, `list_T5` |
| "$P^*(D_r>\theta,\ W_r\ge a)\le E^*[\mathbb 1_{\mathcal L_n}\min\{1,21\,\delta_{z_n}/(a\theta)\}]\to0$ by Lemma `A7:lemM`(a) and (E7); the same with the pooled form." | 3, 4 | `InstT1Island`, `InstT1Pool`: `Ps {…} ≤ ∫⁻ ω in E.launch, ofReal (min 1 ((B+5) δ / (a θ)))`, then `launchNull_of_cap` |
| "$\widehat{\rm MPM}\ne z_n$ forces $D\ge\tfrac12$ … for any $\theta'<\tfrac12$." | 5 | `null_T1_mpm` at $\theta'=1/4$ |
| "$P^*(D>\nu+\varepsilon)\le P^*(U>\varepsilon)\le E^*[\mathbb 1_{\mathcal L_n}\min\{1,v_n/\varepsilon\}]\to0$. On $\{\nu\le\tfrac12-\varepsilon\}$, $\widehat{\rm MPM}\ne z_n$ forces $U\ge D-\nu\ge\varepsilon$." | 6, 7 | `InstT3U`, `null_U`, `null_T3_D`, `null_T3_mpm` |
| "If $o_0(z_n)\to0$ in probability: $P^*(\lvert W_r-1\rvert>\varepsilon)\le E^*[\mathbb 1_{\mathcal L_n}\min\{1,E_0\lvert W_r-1\rvert/\varepsilon\}]\to0$ by part 2 and (E7); and $P^*(D>\varepsilon)\to0$ by part 1 with part 2." | 8 | `InstT2Abs`, `InstT2D`, `null_T2_W`, `null_T2_D` |
| "General $B_n$. The same proofs with $(B_n+5)\rho_{z_n}=o_P(1)$ in place of $21\rho_{z_n}$." | right disjunct of `hmove` | same proof term |

Same route: fixed-data bound (`thm_bridge_T1`–`T3`) → `A7:lemM` with the capped bound → (E7). Recorded differences only:
- the $2C_Er_n$ clause at $z_n=S_0$ (l.306–307) is `thm_bridge_S0` (D-T5-7);
- island limits hold for every index sequence `rs` (D-T5-9);
- P1 is needed only for the list conjunct (CP1 R1);
- $\{z_n\notin\Omega\}$ is charged to $\{\delta>\tfrac12\}$ (D-T5-5).

### 2.2 `thm_bridge_C2i` ↔ paragraph C2(i) (l.604–610) with `A7:improve`: **MATCH**

Lean (`Proof.lean` l.233–247):
```lean
theorem thm_bridge_C2i (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))) (s : ℕ) (A L κbar φ Cβ : ℝ) …
    (hA1 : GaussianLinearModel tr P) (hA2 : Sparsity tr s) (hs0 : ∀ n, 1 ≤ (tr.S0 n).card)
    (hA3 : Dimension tr A) (hA4 : SubGaussian tr L) (hA6 : BoundedSNR tr κbar)
    (hfloor : WindowFloor tr φ fun _ => uCap) (hCβ : Ccert / φ < Cβ)
    (nβ : ℕ) (hβ : ∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n) :
    Tendsto (fun n => P n {D | ∃ S ∈ Omega D, S.card ≤ uCap ∧ ¬ tr.S0 n ⊆ S ∧ AddStationary D S}) atTop (𝓝 0) ∧
    ∀ R Ω' Ps E CH, (∀ n, Measurable (E n).Dat) → (∀ n, (Ps n).map (E n).Dat = P n) →
      (∀ n, ∀ ω ∈ (E n).launch, CH n ω ⊆ Omega ((E n).Dat ω)) →
      LaunchNull Ps E (fun n ω => ∃ S ∈ CH n ω, PassH ((E n).Dat ω) S ∧ ¬ tr.S0 n ⊆ S) ∧
      LaunchNull Ps E (fun n ω => uCap < (tr.S0 n).card ∧ ∃ S ∈ CH n ω, PassH ((E n).Dat ω) S) :=
  have disp := T5.c2i_display …
  ⟨disp, T5.c2i_lists tr P disp⟩
```

Paper (l.604–610):
> "Let $S\in\Omega$ with $\lvert S\rvert\le u$ and $S\not\supseteq S_0$. Then $\lvert S\setminus S_0\rvert\le u$, so for $n\ge n_C$ on $\mathcal G_n$ there is a feasible $j$ with $\gamma(S\cup\{j\})>\gamma(S)$: $S$ is not add-stationary. Hence the event of (i) is contained in $\mathcal G_n^c$ for $n\ge n_C$, and its probability is at most $P^*(\mathcal G_n^c)\to0$ (Lemma `A7:improve`). The event is simultaneous over all such $S$; so, for every list $\mathcal C_H$ chosen in any way from the data and the run, '(H) passes at some $\hat S\in\mathcal C_H$ with $\hat S\not\supseteq S_0$' is contained in it. For $u<s_0$ no model of size at most $u$ contains $S_0$, so '(H) passes at some $\hat S$' is itself contained in it."

Step by step:

| Paper | Lean (`c2i_display`, `Improve.lean` l.707–740; `c2i_lists`, `CertC2.lean` l.63–84) |
|---|---|
| $\lvert S\rvert\le u\Rightarrow\lvert S\setminus S_0\rvert\le u$ | `le_trans (Finset.card_le_card Finset.sdiff_subset) hcard` |
| on $\mathcal G_n$, $n\ge n_C$: $S$ is not add-stationary | `Imp.not_addStationary_of_good (hT n hnT) hη (hβ n hnβ) hGood … hS0 hAS` |
| event of (i) $\subseteq\mathcal G_n^c$ for $n\ge n_C$ | `measure_mono` into `{D | ¬ GoodData …}`, for `n ≥ max nG (max nT nβ)` |
| $P^*(\mathcal G_n^c)\to0$ | `Imp.bad_prob`: $\le4/n+2/\log^2n+2/\log n$; squeeze |
| every list $\mathcal C_H$ | first `LaunchNull` of `c2i_lists` (`launchNull_of_preimage`, `hCH`) |
| $u<s_0$ | second `LaunchNull` (`card_le_card hsub`, `omega`) |

Hypotheses: A1–A4, A6, $1\le s_0\le s$, floor on the window $u=16$, $C_\beta>C_{\rm cert}/\varphi$, with no A5, no Theorem 2 and no sampler condition, as the paper's "Assumptions used" (l.601). Recorded: the display is under the data law (D-T5-11); $\mathcal G_n$ is `GoodData`, which adds the almost-sure non-constant response and the standing deterministic fields.

### 2.3 `cor_visit` ↔ proof of Corollary 4 (l.669–680): **MATCH**

Lean (`Proof.lean` l.332–360; proof `LargeSample.cor_visit` → `cor_visit_core`), conclusions:
```lean
    (∀ n, ∀ ω ∈ (E n).launch, (E n).err (zOf n) ω ≤ (E n).nu (zOf n) ω + (E n).Uv (zOf n) ω) ∧
    (∀ ε, 0 < ε → ∃ K : ℝ, ∃ n₀ : ℕ, ∀ n, n₀ ≤ n →
      Ps n {ω | ω ∈ (E n).launch ∧ K * (E n).rho (zOf n) ω < (E n).Uv (zOf n) ω} ≤ ENNReal.ofReal ε) ∧
    (∀ ε, 0 < ε → LaunchNull Ps E fun n ω => (E n).nu (zOf n) ω ≤ 1 / 2 - ε ∧
      ((E n).mpm ω ≠ (E n).tgt (zOf n) ω ∨ (out n ω).hpm ≠ (E n).tgt (zOf n) ω)) ∧
    (∀ C : ∀ n, Set (Ω' n),
      ((∃ ε, 0 < ε ∧ LaunchNull Ps E fun n ω => ω ∈ C n ∧ 1 / 2 - ε < (E n).nu (zOf n) ω) →
        LaunchNull Ps E fun n ω => ω ∈ C n ∧ ((E n).mpm ω ≠ … ∨ (out n ω).hpm ≠ …)) ∧
      ((∀ ε, 0 < ε → LaunchNull Ps E fun n ω => ω ∈ C n ∧ ε < (E n).nu (zOf n) ω) →
        ∀ ε, 0 < ε → LaunchNull Ps E fun n ω => ω ∈ C n ∧ ε < (E n).err (zOf n) ω)) ∧
    (∀ Cev outG, (∀ n, RunGuardedSpec (E n) (Cev n) (out n) (outG n)) → … the same for (outG n ω).mpmOf, .hpm, .errOf …)
```
under `hLaw`, `hR`, `hOut` (S5), `hP3 : ∀ n, OccupiedScored (E n) (out n)`, `hzm`, `hconc`, `hP4`.

| Paper (l.669–680) | Lean step in `cor_visit_core` |
|---|---|
| "By T(3), $D\le\nu+U$ and $E_0U\le v_n=\min\{1,21\rho_{z_n}\}$" | `hle` (`TransferT.errPool_le_nu_U`); `InstT3U` from `thm_bridge_T3` |
| "conditional Markov gives $P^*(U>K\rho_{z_n})\le21/K$ on $\{\rho_{z_n}<\infty\}$, whose complement has vanishing probability: $U=O_P(\rho_{z_n})$" | `U_OP_rho` with `InstT3URel`: $K=42/\varepsilon$ gives $\varepsilon/2$, plus $\varepsilon/2$ for $\{z_n\notin\Omega\}\subseteq\{\delta>\tfrac12\}$ |
| "By the large-sample reading of T(3), $P^*(\nu\le\tfrac12-\varepsilon,\ \widehat{\rm MPM}\ne z_n)\to0$." | `hmpm := null_T3_mpm hR hU` |
| "If $\nu<1$ some final particle occupies $z_n$ at a time of its burn-in window, so $z_n\in\mathcal S_c$ by condition P3; with T(4), $P^*(\nu<1,\ \widehat{\rm HPM}\ne z_n)\le P^*(\Pi(z_n)\le\tfrac12)\to0$." | `hdisp`: `hpm_eq_of_nu_lt_one` (`exists_visit_of_nuPool_lt_one`, `mem_Sc_of_visit`, `eq_of_isBestScored_of_half`) and `hconc (1/4)` |
| (V½): "$\{C_n,\ \ldots\}\subseteq\{C_n,\ \nu>\tfrac12-\varepsilon\}\cup\{\nu\le\tfrac12-\varepsilon,\ \ldots\}$" | `hV`, first part: `launchNull_or hC (hdisp ε hε)`, split on `le_or_gt ν (1/2 - ε)` |
| (V0): "$\{C_n,\ D>\varepsilon\}\subseteq\{C_n,\ \nu>\varepsilon/2\}\cup\{U>\varepsilon/2\}$" | `hV`, second part: `launchNull_or (hC (ε/2)) (hU (ε/2))` with `hle` |
| "on $C_n$ the delivered quantities are those of the uninterrupted run"; "the whole experiment in place of $C_n$" | last conjunct (`hS6`, `mpmOf_eq`, `errOf_eq`); `C n = Set.univ` |

Same inclusions, same thresholds ($\tfrac12-\varepsilon$, $\varepsilon/2$, $21$). Recorded: explicit $U$ (D-T5-4), real-valued $\rho$ (D-T5-5), every $C_n$ (D-T5-13), P3 guarded by $\in\Omega$ (CP1 R1). The paragraph "Sufficient conditions for (V0)" (l.682–690) is not formalised (row 93).

---

## 3. B r2

### B1 (`A7:lemM`, $g\ge0$ only): **compatible; Lean is at least as general**
- `OneIsland.lemM` takes `g : α → β → ℝ≥0∞` with `Measurable (Function.uncurry g)`, so a nonnegative integrand that may take the value $+\infty$. `ḡ x = ∫⁻ y, g x y ∂(P.map Y)` is $[0,\infty]$-valued, as in l.53.
- (a) is `lemM_le`. It does not ask `h` to be measurable (the paper does, l.57). (b) is `lemM_sum_le` / `lemM_sum_measure_le`, with nonnegative single-island terms.
- No signed version exists in Lean: the module docstring says "Only the nonnegative form of the lemma is formalised (the only form used …)". So the deleted signed paragraph had no counterpart.
- Every use (`gWe`, `gD`, `gU`, `gUrel`) is `ENNReal.ofReal` of a nonnegative run quantity, matching "Where Lemma `A7:lemM` is used".
- The proof route differs (Tonelli; **F2**).
- Correction to `HANDOFF_B.md` §3 B1: the frozen Lean does **not** reuse `RandomCalibCore.condMeanLE_of_indep`. `OneIsland.lean` proves `lemM` directly (note N2).

### B3 ((C.1) fit by Sherman–Morrison, (E4) dropped): **same route; docstrings stale**
- `ScoreInsert.QS_insert` is `rw [Qscore_eq_inv, Qscore_eq_inv, gram_insert D hj, quadInv_step …, ← BIns_eq_inv D S, ← cIns_eq_uVal D S j, deltaIns_eq hn D S j]`. Line by line this is l.449–455:
  - $Q_S=\{y^\top y+n\,y^\top B_Sy\}/(n+1)$ is `Qscore_eq_inv`;
  - $B_S=\{I+(n+1)X_SX_S^\top\}^{-1}$ is `BIns_eq_inv`;
  - $X_{S^+}X_{S^+}^\top=X_SX_S^\top+x_jx_j^\top$ is `gram_insert`;
  - the rank-one update is `quad_inv_add_rankOne` / `quadInv_step` (quadratic-form version of Sherman–Morrison);
  - $1+(n+1)c_j\ne0$ comes from `uVal_nonneg` (the paper's $c_j\ge0$);
  - $\Delta_j=n(x_j^\top B_Sy)^2/\{1+(n+1)c_j\}$ is `deltaIns_eq`.
- `ScoreInsert.lean` is byte-identical between `403bb2046` (the SHA quoted in `HANDOFF_B.md`) and `a62adb884`.
- No augmented regression in $\mathbb R^{n+n+p}$, no $\check x_l$ and no (E4)-type lemma exists anywhere in `Thm5/`.
- **"(E4)" is still cited in Lean docstrings and in the map**: `ScoreInsert.lean` l.9 and l.26, `ImproveBounds.lean` l.13, `CP1_thm5.md` PD-T5-6. The paper no longer has (E4), and after B3 PD-T5-6 no longer describes a deviation. → **F6**.
- The determinant step still differs (Schur complement vs `DW_step`) → **F4**.

### B5 (`A7:improve` "$\to0$", (C.10) least index, (E6) dropped): **compatible; Lean packaged differently and stronger**
- **No single Lean `improve` theorem.** The lemma is three declarations:
  - `Imp.not_addStationary_of_good`: at one $n$ with `Tests` and `BetaMinAt`, on `GoodData`, every $S$ with $\lvert S\setminus S_0\rvert\le16$, $S\not\supseteq S_0$ is not add-stationary;
  - `Imp.tests_eventually : ∀ᶠ n in atTop, Tests tr s L κbar φ Cβ n`;
  - `Imp.bad_prob : ∃ nG, ∀ n ≥ nG, P n {D | ¬ GoodData …} ≤ ofReal (4/n) + ofReal (2/log n ^ 2) + ofReal (2/log n)`.
- **"$\to0$" form.** Lean states the explicit budget, which is the bound the paper keeps in the last sentence of (C.10) (l.597–598, the waived span) and is stronger than the new statement. The limit is taken once, in `c2i_display`. So the new statement of `A7:improve` is implied; nothing in Lean depends on the budget being in the lemma statement.
- **Index $n_C$.** Lean does not build a least index (no `Nat.find`). `tests_eventually` is an `Eventually`, and `c2i_display` takes `n ≥ max nG (max nT nβ)`, with `nG = max nD n16` and `nT` absorbing `max 3 (2 * (s + 16))`. This covers the paper's $n_C\ge\max\{n_D,n_\beta,2(s+u)\}$; the extra `n16` ($\log n\ge16$) comes from **F3**. "Least" has no mathematical content here, so this is the same statement.
- **Deterministic tests.** (g) is `ell_ge_half`, `ell_le`, `epsD_le_dim`. `tests_at` uses the first two as the paper does. For $\epsilon_n$ it uses `tendsto_epsD` rather than the explicit bound $C_DL^2\sqrt{(A+1)\log n/n}$ (`epsD_le_dim` is proved but unused). `HANDOFF_B.md` §3 B5 allows this ("Lean may take its own deterministic bound tending to 0").
- **(E6).** No Lean docstring cites it. Its four facts are inline or avoided: Markov is Mathlib; Chebyshev is not used (**F3**); $\log\{1/(1-x)\}\ge x$ is inside `ScoreInsert.fitGain_ge`; $nr/(n+r)\ge\frac12\min$ is `hmin` inside `Imp.gain_C9`.
- **Stale docstrings.** `Improve.lean` and `ImproveBounds.lean` describe (C.10) by "item 1 / item 2 / item 3" and by the majorants $l_n^\pm$, $E_n^*$, $a_n^*$, $b_n^*$, all removed by B5 → **F7**.
- **Unformalised qualifier.** "$n_C$ depends only on these constants …" (l.594–596) → **F8**.

---

## 4. HQ route rule, every route difference

(i) inside a self-contained tool lemma; (ii) statement and constants byte-identical; (iii) same role; (iv) paper saving material.

| Route difference | Rows | (i) | (ii) | (iii) | (iv) | Result |
|---|---|---|---|---|---|---|
| (C.7a): $\sqrt{\lvert M\rvert}$ chain of `A7:amp1` (paper) vs the $\ell_1$ chain $r(S)\le\lVert t_M\rVert_1d_{j^*}\lvert\alpha_{j^*}\rvert$, $\lVert t_M\rVert_2^2\ge\lVert t_M\rVert_1\min\lvert t_j\rvert$ (Lean) | 71 | yes | **no** (end bound identical; the two middle terms of the locked display are not Lean statements) | yes | **no** ("saves no printed line", `HANDOFF_B.md` §6.2) | **FLAG F1** |
| `A7:lemM` proof: `A6:lem1`(b) + truncation and monotone convergence (paper) vs one Tonelli step (Lean) | 6 | yes | yes (integrated form of the same identity; no constants) | yes | **no** (the paper's route is the longer one, by about 2 lines) | **FLAG F2** |
| (C.4)(c): Chebyshev with the $\chi^2_{n-1}$ variance of (E5) (paper) vs `LX.tail_N1` at $t=\log n$ (Lean) | 46, 62 | yes | **no** (same event, same bound $2/\log^2n$; Lean adds the onset $\log n\ge16$) | yes | **no** (one line either way) | **FLAG F3** |
| (C.1) determinants: Schur complement on $I+G_{S^+}$, $H_{S^+}$ (paper) vs determinant lemma for the rank-one update of $X_SX_S^\top$, `DW_step` (Lean) | 56 | yes | yes | yes | **no** (equal length) | **FLAG F4** |
| One-line sub-steps: (C.2) $c_j\le a_j$ by $(G_S+\varepsilon_0I)^{-1}\succeq(G_S+I)^{-1}$ (paper) vs variational form of `uVal` (Lean); (C.6) $\lVert R_S\rVert$ by an eigenvector of $G_S$ (paper) vs the smoother sandwich `Rm_nonneg`, `Rm_le` (Lean) | 59, 70 | yes | yes | yes | **no** (one line each) | **FLAG F5** |
| `A7:design` Steps 1–3: Vershynin 2.5.2, 2.7.7, 2.8.3 (paper) vs mgf-derived Bernstein (Lean) | 50 | — | — | — | — | already ruled by HQ: **no flag** |
| `A7:lemM` proof: independence derived from (R-C) (paper) vs hypothesis `RunLaw.indep` (Lean) | 5 | — | — | — | — | a hypothesis encoding, D-T5-8 accepted by HQ: **no flag** |
| `rem:search`, (SP) for $s_0=1$: bound by $P^*(\mathcal E_n^c)$ (paper) vs empty event on $\mathcal L_n$ (Lean) | 85 | — | — | — | — | consequence of D-T5-1, ruled; HQ added `rem_search_SP` and `thm_bridge_retained`: **no flag** |

Not route differences (same route, Lean finer or arithmetic merged): rows 9, 30, 53, 73, 75, 87. B2 (polarisation) is not in the paper and not in Lean: nothing to compare.

---

## 5. FLAGS

### F1. (C.7a): the chain in the locked display `A7:amp1` is not the Lean chain
- **Where.** Paper l.547–551 (`A7:amp1`, first three inequalities). Lean `ImproveBounds.jstar_generic` (l.536 ff.; comments "r ≤ ‖t_M‖₁ d_{j*} |α_{j*}|", "r ≥ (n−1) λ ‖t_M‖₂²"), `GoodData.exists_jstar`, `exists_jstar_beta`. Recorded in the `ImproveBounds.lean` docstring l.38–40 and in `HANDOFF_B.md` §6.2.
- **What.** Both sides take the same $j^*$ and reach the same bound $\lvert\alpha_{j^*}\rvert\ge\sqrt{n-1}\,\lambda_n\min_{j\in M}\lvert t_j\rvert\ge(1-\epsilon_1)\varphi C_\beta\sqrt{\ell_n}$. The paper's middle terms $\lVert\tilde Gt_M\rVert_2/(\sqrt{\lvert M\rvert}\sqrt{n-1})$ and $(n-1)\lambda_n\lVert t_M\rVert_2/(\sqrt{\lvert M\rvert}\sqrt{n-1})$ are not proved in Lean.
- **Rule.** Fails (ii) for the display and (iv). This is B4, withdrawn because it saves no printed line.
- **Proposed resolution.** *Paper wording* (preferred): apply B4, i.e. rewrite `A7:amp1` as the Lean chain. Zero net lines, same labels, same $j^*$, same end bound; one new scalar fact $\lVert t\rVert_2^2\ge\lVert t\rVert_1\min\lvert t_j\rvert$. Paper and Lean then coincide. It needs a lock waiver for the span `A7:amp1`. *Alternative:* an HQ ruling that the recorded difference stands.

### F2. `A7:lemM`: the paper proves the nonnegative case through the bounded case; Lean uses Tonelli
- **Where.** Paper l.70–74. Lean `OneIsland.lemM_map_restrict`, `OneIsland.lemM` (l.50–75).
- **Rule.** Fails (iv) only. After B1 only $g\ge0$ remains, and for $g\ge0$ the Lean route is the shorter one on paper as well.
- **Proposed resolution.** *Paper wording:* replace l.70–74 by one sentence, e.g. "Since $g\ge0$, Tonelli's theorem for the product law of $(X,U^r)$ gives the measurability of $\bar g$ and the stated conditional mean, allowing $+\infty$." This saves about 2 lines, leaves the statement unchanged and drops the citation of `A6:lem1`(b) here. *Alternative:* an HQ ruling to keep the text.

### F3. (C.4)(c): Chebyshev in the paper, a $\chi^2$ tail bound in Lean, with an extra onset
- **Where.** Paper l.486–487 and (E5), second sentence (l.354–356). Lean `Noise.eta_norm_tail` (l.344, hypothesis `16 ≤ Real.log n`); the onset reaches `Imp.bad_prob` as `nG = max nD n16`. Recorded in the `Noise.lean` docstring l.27–28, `REUSE_INVENTORY.md`, `HANDOFF_B.md` §3 B5.
- **What.** Same event, same bound $2/\log^2n$. The paper's bound holds for every $n$, Lean's from $\log n\ge16$. The $\chi^2_{n-1}$ mean and variance of (E5) have no Lean counterpart. Nothing downstream is affected: after B5 the statement is "$\to0$", and the paper's last line of (C.10) is asserted only "for $n\ge n_C$".
- **Rule.** Fails (ii) (extra onset) and (iv).
- **Proposed resolution.** *HQ ruling:* accept as recorded (the Lean lemma is the stronger tool; the onset is absorbed in $n_C$). *Optional Lean docstring:* say in `bad_prob` that its onset is $\max\{n_D,e^{16}\}$, not $n_D$.

### F4. (C.1) determinants: Schur complement in the paper, rank-one determinant lemma in Lean
- **Where.** Paper l.444–447. Lean `ScoreInsert.DS_insert` (l.295–299: `Dfac_eq_DW`, `gram_insert`, `DW_step`). Recorded in the `ScoreInsert.lean` docstring l.24–25 and in `HANDOFF_B.md` §3 B3 ("same statement").
- **Rule.** Fails (iv) only. Statement and constants are identical: $\det(I+G_{S^+})=\det(I+G_S)(1+a_j)$ and $\det H_{S^+}=\det H_S\{1+(n+1)c_j\}$.
- **Proposed resolution.** *HQ ruling:* accept. *Optional paper wording, same length:* B3 already displays $X_{S^+}X_{S^+}^\top=X_SX_S^\top+x_jx_j^\top$, so the determinant step can cite the determinant lemma for that same rank-one update. One update would then give both the determinant and the fit, as in Lean.

### F5. One-line sub-step techniques in (C.2) and (C.6)
- **Where.** (C.2) l.458–459 vs `ScoreInsert.cIns_le_aIns` (l.413–424). (C.6) l.529–531 vs `ImproveBounds.Rm_nonneg`, `Rm_le` (recorded in the docstring l.35–37).
- **Rule.** Fails (iv) only. Conclusions are identical: $0\le c_j\le a_j$, and $0\preceq R_S$ with $\lVert R_S\rVert\le\varepsilon_0/\{(n-1)\lambda_n\}$.
- **Proposed resolution.** *HQ ruling* (blanket): a one-line sub-step with identical conclusion inside a tool step is not a route difference. No paper or Lean change.

### F6. Lean docstrings and the CP1 map cite "(E4)", which the paper no longer has
- **Where.** `ScoreInsert.lean` l.9 ("fact (E4)") and l.26 ("instead of the augmented least-squares projection of (E4)"); `ImproveBounds.lean` l.13 ("elementary facts (E1), (E2), (E4)"); `CP1_thm5.md` l.239–240 (PD-T5-6).
- **Proposed resolution.** *Lean docstring* refresh at the freeze: drop "(E4)". In `ScoreInsert.lean` l.24–28 say that the fit step is the paper's route (rank-one update, as in A7 (C.1)). Mark PD-T5-6 "superseded by paper B r2: no deviation". Docstring-only, but the files change, so the usual merged-tree FINAL applies.

### F7. Lean docstrings describe the pre-B5 (C.10)
- **Where.** `Improve.lean` l.25–29 (majorants "`l_n^±`, `E_n^*`, `a_n^*`, `b_n^*`", "three tests of (C.10) item 2"), l.238–241, l.318, l.374, l.390, l.397, l.444; `ImproveBounds.lean` l.913–914 ("paper (C.10), item 1").
- **Proposed resolution.** *Lean docstring* refresh with F6: (C.10) no longer lists tests; `Imp.Tests` is the list of deterministic inequalities that (C.4)–(C.9) mark "for $n\ge n_C$". No statement change.

### F8. Onset-dependence qualifiers are prose only, and this is not recorded
- **Where.** Paper l.369–370 (statement of `A7:design`: "with $n_D$ depending on $(A,L)$ and on the onset $n_1$ of A4 at $c=1$") and l.594–596 ((C.10): "$n_C$ depends only on these constants, on the onset $n_1$ of A4 (through $n_D$) and on $n_\beta$; no onset is derived from a realised eigenvalue, $p$ or model"). Lean: `design_fixed_windows`, `const_column_prob`, `thm_bridge_retained` state `∃ nD` after the truth sequence and the law are fixed; `Imp.tests_eventually` is an `Eventually` for a fixed `tr`. The dependence appears only in docstring prose (`Design.lean` l.787, l.973).
- **What.** Uniformity in $S$ and in the data **is** formal (`Tests` and `NCond` are properties of $n$ alone). Uniformity over truth sequences and laws with the same constants is not. No main needs it.
- **Proposed resolution.** *HQ ruling* and a one-line record: add to `CP1_thm5.md` §1.5 "the dependence of $n_D$, $n_C$ on the constants only is not formalised (existence for each truth sequence is)". No paper change. If HQ wants paper and Lean literally equal here, the paper could drop the two qualifiers; I do not recommend it, since they are true and cheap.

### Notes (no action required)
- **N1. Stale line numbers.** Every `Thm5/*.lean` module docstring and `CP1_thm5.md` cite A7 lines of the pre-commit-A file (for example "Lemma `A7:lemM` (l.52–89)", now l.49–80; "`A7:improve` (l.438–646)", now l.420–602). Refresh or drop with F6 and F7.
- **N2. `HANDOFF_B.md` vs the frozen Lean.**
  - §3 B1 "Reused: `RandomCalibCore.condMeanLE_of_indep`": not used anywhere in `Thm5/`; `lemM` is proved in `OneIsland.lean`.
  - §3 B3 quotes `lean/thm5 @403bb2046`; the frozen SHA is `a62adb884` (the file is identical).
  - §4 B5 sketch (`Nat.find`, one `improve` theorem with a `Tendsto` conjunct) is not the packaging used; see §3 B5 above.
- **N3. (C.8) arithmetic merged.** `Imp.gain_C8` goes from (C.5), (C.6), (C.7a) straight to "price bound $\ell_n+1<$ fit-gain bound" through the single test `t5`. The paper's intermediate bounds $(1+\eta_0/\sqrt2)\ell_n/\{(1+\epsilon_d)(1+\epsilon_2)\}$ and $(1+\eta_0/(2\sqrt2))\ell_n$ are not Lean statements. Same route and same $\sqrt2+\eta_0/2$; recorded in the `Improve.lean` docstring.
- **N4. Realised $\lambda_n$.** Lean states (C.6), (C.7) at the deterministic lower bound `lamD` $=\varphi^2-(s+u)\epsilon_n$, so $\epsilon_d$, $\varrho_n$ are deterministic there. The generic lemmas `delta_generic`, `jstar_generic` hold for any floor, so the paper's versions with the realised $\lambda_n$ are covered.
