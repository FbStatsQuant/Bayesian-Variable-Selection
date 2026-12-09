# Lean declaration inventory for R1, R2 and R3

## V2 decision under HQ’s live-consumer rule

**The Lean pod can delete 275 old-route declarations (5,833 code lines) after the three route changes and the caller migrations below. Keep 60 declarations (556 code lines) in the decision set.** This set contains the 329 declarations measured in v1 and six additional explicit keeps. Class C protects the signed statements and headers. The v1 ledger is preserved below as historical evidence. V2 controls every keep and deletion decision.

| Scope of the decision | A · keep, declarations / code lines | B · deletable, declarations / code lines |
|---|---|---|
| Same 329 declarations as v1 | 54 / 474 | 275 / 5,833 |
| Pod 1 reservation and five Lean Department keeps | 6 / 82 | 0 / 0 |
| **V2 decision set (335 declarations)** | **60 / 556** | **275 / 5,833** |
| Other live dependencies in the theorem import closures, outside the delta | 422 / 3,091 | 0 / 0 |
| All explicitly indexed A and B declarations, including context | 482 / 3,647 | 275 / 5,833 |

The starting estimate was 279 declarations / 5,896 code lines. Four have surviving uses. The new window tail keeps `lem_prior_c_tail` (15 lines), `qPrior_le_pow` (29) and `geo_Ico` (12). Pod 1’s reserved `TS.chi_trunc` reaches `ChiSqMgf.integrable` (7) through `lintegral_exp_le_proj → chiSqMgfLe_of_le_proj`. Subtracting those four declarations and 63 lines gives 275 / 5,833. B spans 5,923 physical lines. The four restored helpers contribute 15 code lines measured on the repair branch. All other decision-set budgets use main.

**C remains locked.** `ThmD/Statement.lean` has no authored declaration. `ThmS/Statement.lean` has 18. The four Thm D headers and the two Thm S headers in `Lean/tasks/SHORT/guard/headers.txt` bring the count to 24 signed declarations or headers. Header protection permits rebuilding the bodies. Preserve the other live results’ statement files at their respective refs. The 454 remaining entries from the original import census are implementation, rewrite or import context outside this A/B decision. They have no deletion authorization from v2.

### Per-module budgets

Each cell gives declarations / nonblank, noncomment Lean code lines. The first two columns reconcile to the decision set. The third records other A declarations reached from live consumers, including Thm 3. Modules with three zeros are omitted. Each authored declaration is charged once, and structure projections carry no extra source-line charge.

| Module | A · decision set | B · deletable | A · other live code |
|---|---|---|---|
| [Assumptions/Basic.lean](../../../../Lean/SmcBvs/Assumptions/Basic.lean) | 0 / 0 | 0 / 0 | 8 / 22 |
| [Design/B1.lean](../../../../Lean/SmcBvs/Design/B1.lean) | 0 / 0 | 0 / 0 | 15 / 55 |
| [Design/B2.lean](../../../../Lean/SmcBvs/Design/B2.lean) | 0 / 0 | 9 / 181 | 19 / 188 |
| [Design/BR.lean](../../../../Lean/SmcBvs/Design/BR.lean) | 2 / 34 | 0 / 0 | 8 / 41 |
| [Design/LDes.lean](../../../../Lean/SmcBvs/Design/LDes.lean) | 1 / 1 | 0 / 0 | 20 / 91 |
| [Dist/Dist1/Meas.lean](../../../../Lean/SmcBvs/Dist/Dist1/Meas.lean) | 0 / 0 | 0 / 0 | 21 / 172 |
| [Dist/LemmaX.lean](../../../../Lean/SmcBvs/Dist/LemmaX.lean) | 0 / 0 | 7 / 168 | 0 / 0 |
| [Dist/LemmaX/Asymp.lean](../../../../Lean/SmcBvs/Dist/LemmaX/Asymp.lean) | 0 / 0 | 6 / 29 | 0 / 0 |
| [Dist/LemmaX/CondLaw.lean](../../../../Lean/SmcBvs/Dist/LemmaX/CondLaw.lean) | 1 / 35 | 5 / 241 | 0 / 0 |
| [Dist/LemmaX/Constants.lean](../../../../Lean/SmcBvs/Dist/LemmaX/Constants.lean) | 0 / 0 | 26 / 184 | 0 / 0 |
| [Dist/LemmaX/Core.lean](../../../../Lean/SmcBvs/Dist/LemmaX/Core.lean) | 0 / 0 | 38 / 494 | 0 / 0 |
| [Dist/LemmaX/DenAux.lean](../../../../Lean/SmcBvs/Dist/LemmaX/DenAux.lean) | 0 / 0 | 1 / 59 | 0 / 0 |
| [Dist/LemmaX/Far.lean](../../../../Lean/SmcBvs/Dist/LemmaX/Far.lean) | 0 / 0 | 1 / 186 | 0 / 0 |
| [Dist/LemmaX/FarAux.lean](../../../../Lean/SmcBvs/Dist/LemmaX/FarAux.lean) | 0 / 0 | 13 / 235 | 0 / 0 |
| [Dist/LemmaX/GaussDens.lean](../../../../Lean/SmcBvs/Dist/LemmaX/GaussDens.lean) | 0 / 0 | 0 / 0 | 2 / 58 |
| [Dist/LemmaX/Good.lean](../../../../Lean/SmcBvs/Dist/LemmaX/Good.lean) | 0 / 0 | 27 / 529 | 0 / 0 |
| [Dist/LemmaX/ModelMass.lean](../../../../Lean/SmcBvs/Dist/LemmaX/ModelMass.lean) | 0 / 0 | 0 / 0 | 2 / 4 |
| [Dist/LemmaX/Moment.lean](../../../../Lean/SmcBvs/Dist/LemmaX/Moment.lean) | 0 / 0 | 48 / 1,189 | 0 / 0 |
| [Dist/LemmaX/Noise.lean](../../../../Lean/SmcBvs/Dist/LemmaX/Noise.lean) | 0 / 0 | 10 / 365 | 0 / 0 |
| [Dist/LemmaX/P1.lean](../../../../Lean/SmcBvs/Dist/LemmaX/P1.lean) | 0 / 0 | 1 / 41 | 0 / 0 |
| [Dist/LemmaX/P1Aux.lean](../../../../Lean/SmcBvs/Dist/LemmaX/P1Aux.lean) | 0 / 0 | 1 / 28 | 0 / 0 |
| [Dist/LemmaX/Retained.lean](../../../../Lean/SmcBvs/Dist/LemmaX/Retained.lean) | 0 / 0 | 1 / 8 | 0 / 0 |
| [Dist/LemmaX/SizeAux.lean](../../../../Lean/SmcBvs/Dist/LemmaX/SizeAux.lean) | 0 / 0 | 4 / 153 | 0 / 0 |
| [Dist/LemmaX/SizeTail.lean](../../../../Lean/SmcBvs/Dist/LemmaX/SizeTail.lean) | 0 / 0 | 3 / 193 | 0 / 0 |
| [Hellinger/Basic.lean](../../../../Lean/SmcBvs/Hellinger/Basic.lean) | 0 / 0 | 0 / 0 | 4 / 8 |
| [Hellinger/FitCent.lean](../../../../Lean/SmcBvs/Hellinger/FitCent.lean) | 0 / 0 | 0 / 0 | 2 / 2 |
| [Hellinger/Reduction.lean](../../../../Lean/SmcBvs/Hellinger/Reduction.lean) | 1 / 1 | 0 / 0 | 25 / 247 |
| [LinAlg/LambdaMin.lean](../../../../Lean/SmcBvs/LinAlg/LambdaMin.lean) | 0 / 0 | 0 / 0 | 1 / 2 |
| [LinAlg/LambdaMinEig.lean](../../../../Lean/SmcBvs/LinAlg/LambdaMinEig.lean) | 0 / 0 | 0 / 0 | 7 / 83 |
| [LinAlg/Proj.lean](../../../../Lean/SmcBvs/LinAlg/Proj.lean) | 0 / 0 | 1 / 4 | 14 / 91 |
| [LinAlg/Ridge.lean](../../../../Lean/SmcBvs/LinAlg/Ridge.lean) | 0 / 0 | 0 / 0 | 31 / 132 |
| [LinAlg/SpectralCore.lean](../../../../Lean/SmcBvs/LinAlg/SpectralCore.lean) | 25 / 121 | 3 / 24 | 29 / 195 |
| [LinAlg/SpectralDet.lean](../../../../Lean/SmcBvs/LinAlg/SpectralDet.lean) | 0 / 0 | 0 / 0 | 41 / 373 |
| [Model/Data.lean](../../../../Lean/SmcBvs/Model/Data.lean) | 0 / 0 | 0 / 0 | 15 / 15 |
| [Model/Truth.lean](../../../../Lean/SmcBvs/Model/Truth.lean) | 0 / 0 | 0 / 0 | 12 / 20 |
| [Posterior/Basic.lean](../../../../Lean/SmcBvs/Posterior/Basic.lean) | 0 / 0 | 0 / 0 | 9 / 16 |
| [Posterior/ClosedForm.lean](../../../../Lean/SmcBvs/Posterior/ClosedForm.lean) | 1 / 2 | 0 / 0 | 40 / 313 |
| [Posterior/Conjugacy.lean](../../../../Lean/SmcBvs/Posterior/Conjugacy.lean) | 1 / 11 | 0 / 0 | 2 / 33 |
| [Posterior/GaussInt.lean](../../../../Lean/SmcBvs/Posterior/GaussInt.lean) | 0 / 0 | 0 / 0 | 6 / 118 |
| [Prior/Lemmas.lean](../../../../Lean/SmcBvs/Prior/Lemmas.lean) | 25 / 277 | 2 / 29 | 0 / 0 |
| [Prior/ModelPrior.lean](../../../../Lean/SmcBvs/Prior/ModelPrior.lean) | 0 / 0 | 0 / 0 | 5 / 7 |
| [Prior/Slab.lean](../../../../Lean/SmcBvs/Prior/Slab.lean) | 0 / 0 | 0 / 0 | 5 / 10 |
| [Probability/ChiSquare.lean](../../../../Lean/SmcBvs/Probability/ChiSquare.lean) | 1 / 7 | 9 / 88 | 5 / 74 |
| [Probability/Gaussian.lean](../../../../Lean/SmcBvs/Probability/Gaussian.lean) | 0 / 0 | 0 / 0 | 26 / 351 |
| [Probability/SubExp.lean](../../../../Lean/SmcBvs/Probability/SubExp.lean) | 0 / 0 | 0 / 0 | 3 / 54 |
| [Scale/Basic.lean](../../../../Lean/SmcBvs/Scale/Basic.lean) | 0 / 0 | 0 / 0 | 21 / 81 |
| [Scale/Hellinger.lean](../../../../Lean/SmcBvs/Scale/Hellinger.lean) | 1 / 12 | 0 / 0 | 6 / 76 |
| [ThmD/Companion.lean](../../../../Lean/SmcBvs/ThmD/Companion.lean) | 0 / 0 | 0 / 0 | 2 / 7 |
| [ThmS/Consts.lean](../../../../Lean/SmcBvs/ThmS/Consts.lean) | 0 / 0 | 0 / 0 | 2 / 6 |
| [ThmS/FD/Assembly.lean](../../../../Lean/SmcBvs/ThmS/FD/Assembly.lean) | 0 / 0 | 3 / 100 | 0 / 0 |
| [ThmS/FD/Chi.lean](../../../../Lean/SmcBvs/ThmS/FD/Chi.lean) | 1 / 55 | 0 / 0 | 1 / 8 |
| [ThmS/FD/Defs.lean](../../../../Lean/SmcBvs/ThmS/FD/Defs.lean) | 0 / 0 | 3 / 5 | 0 / 0 |
| [ThmS/FD/Frame.lean](../../../../Lean/SmcBvs/ThmS/FD/Frame.lean) | 0 / 0 | 7 / 63 | 0 / 0 |
| [ThmS/FD/GoodDefs.lean](../../../../Lean/SmcBvs/ThmS/FD/GoodDefs.lean) | 0 / 0 | 2 / 6 | 0 / 0 |
| [ThmS/FD/GoodG34.lean](../../../../Lean/SmcBvs/ThmS/FD/GoodG34.lean) | 0 / 0 | 4 / 153 | 0 / 0 |
| [ThmS/FD/OnGood.lean](../../../../Lean/SmcBvs/ThmS/FD/OnGood.lean) | 0 / 0 | 6 / 139 | 0 / 0 |
| [ThmS/FD/SizeDen.lean](../../../../Lean/SmcBvs/ThmS/FD/SizeDen.lean) | 0 / 0 | 14 / 282 | 0 / 0 |
| [ThmS/FD/SizeScale.lean](../../../../Lean/SmcBvs/ThmS/FD/SizeScale.lean) | 0 / 0 | 5 / 135 | 0 / 0 |
| [ThmS/FD/SizeTail.lean](../../../../Lean/SmcBvs/ThmS/FD/SizeTail.lean) | 0 / 0 | 5 / 281 | 0 / 0 |
| [ThmS/FD/Super.lean](../../../../Lean/SmcBvs/ThmS/FD/Super.lean) | 0 / 0 | 2 / 27 | 0 / 0 |
| [ThmS/FD/Threshold.lean](../../../../Lean/SmcBvs/ThmS/FD/Threshold.lean) | 0 / 0 | 5 / 46 | 0 / 0 |
| [ThmS/FD/Under.lean](../../../../Lean/SmcBvs/ThmS/FD/Under.lean) | 0 / 0 | 3 / 168 | 0 / 0 |
| [ThmS/Integrate.lean](../../../../Lean/SmcBvs/ThmS/Integrate.lean) | 0 / 0 | 0 / 0 | 3 / 24 |
| [ThmS/Proof.lean](../../../../Lean/SmcBvs/ThmS/Proof.lean) | 0 / 0 | 0 / 0 | 1 / 8 |
| [ThmS/Summaries.lean](../../../../Lean/SmcBvs/ThmS/Summaries.lean) | 0 / 0 | 0 / 0 | 9 / 106 |
| **Total** | **60 / 556** | **275 / 5,833** | **422 / 3,091** |

### Protected consumers and counting refs

| Caller key | Checked ref | Code protected |
|---|---|---|
| M | `origin/main@611a1545ef5a` | Cor 2 and Cor 2G source, including helpers reached from their public proofs. |
| P | `origin/lean/p1b-cor2g@58ff4bc87e44` | Active Cor 2G implementation and its branch-specific work. |
| F | `origin/lean/fix-main-cor2g@6207473ad584` | Active repair, including the four restored declarations and the import of `SmcBvs.Scale.Hellinger` in Part1/Bridge. |
| T4 | `origin/lean/thm4@c3cf430baa2d` | Active Thm 4 code under `Thm4/`. Its branch-specific Lean changes are in that directory. |
| T3 | `lean-thm3-original@afd0e99a6841` | HQ-designated live Thm 3 proof under `ThmM/`. The signed tag and `origin/lean/thm3` resolve to this same commit. The current main tree has no `ThmM/` directory. Only the result and its dependencies qualify here. |

Neither `origin/lean/cor3` nor `origin/lean/thm5` exists at this fetch. Main has their paper proofs and no corresponding live Lean directories. `Manuscript/jrssb_draft/appendix/A5_cor3.tex` lists its inputs at lines 9–23. It uses the conclusions of Thm 3 and Cor 2, conditional posterior and Hellinger facts, and the retained clauses of the design result. `Manuscript/jrssb_draft/appendix/A7_thm5.tex` lists four Thm 4 inputs at lines 144ff. Those source contracts are covered by the public results, the posterior/design API and the active T4 proof. A paper citation alone supplies no Lean `file:decl` edge. Recheck newly landed Cor 3 / Thm 5 Lean code at integration.

The reachability test starts with result-owned code on each ref and follows declaration references, including types and proof bodies. This protects helper declarations in those packages as well as direct calls from the signed roots. Calls into the six locked Thm 1/2 interfaces stop at those interfaces because R1/R2 replace the proof bodies. The inherited old Thm 1/2 source on active branches contributes no independent keep by itself. For T3 only `ThmM` supplies roots. The repair branch supplies additional roots for the restored helpers. The v1 import graph and branch-specific caller evidence were reused where source matched. Source on the changed repair branch, reserved calls, and the new frame’s intended users were checked separately. No Lean build was run.

### Five explicit keeps and the Pod 1 reservation

M/P/F below can name a call even when the old tip contains the use but lacks its definition. For the four restored names the line link is a Git source location on F. Keep the existing public name and repair-branch signature. A stale comment in `Cor2G/Part1/Bridge` still mentions Scale/Basic for `dH_affine` — the repaired import and the current definition both identify Scale/Hellinger.

| A · keep at this location | Definition | Code lines | Direct Cor 2G / Thm 3 caller or named reservation |
|---|---|---|---|
| `Design/LDes:wzs_eq` | F L611 | 1 | `Cor2G/Part1/SelInst:Cor2G.P1SelInst.floor_of` (M, F, P, M L535)<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.gramE2_of` (M, F, P, M L595)<br>`Cor2G/Part1/Tools:Cor2G.lemE3_ii_events` (M, F, P, M L407)<br>`Cor2G/Part1/Tools:Cor2G.unit_dir_lemB_hyps` (M, F, P, M L744)<br>`Cor2G/Part1/Tools:Cor2G.variance_wOf` (M, F, P, M L186)<br>`Cor2G/Part1/Tools:Cor2G.variance_zeta` (M, F, P, M L391) |
| `Posterior/Conjugacy:lem_IGint_lintegral` | F L45 | 11 | `Cor2G/Part1/PostResid:Cor2G.P1PostResid.ig_mgf` (M, F, P, M L493) |
| `Hellinger/Reduction:phi_nonneg` | F L33 | 1 | `ThmM/PopM0:ThmM.law_ident` (T3, T3 L1015) |
| `Posterior/ClosedForm:likG_nonneg` | F L188 | 2 | `ThmM/PostP:ThmM.joint_nonneg` (T3, T3 L393) |
| `Scale/Hellinger:dH_affine` | M L117 | 12 | `Cor2G/Part1/Bridge:Cor2G.P1Bridge.cor2g_part1_dist_impl_of_inst` (M, F, P, M L253) |
| `ThmS/FD/Chi:TS.chi_trunc` | M L74 | 55 | `Cor2G/Part1 proposal: LEAN_SKETCH_PART1.md §2.1` (lines 42, 173, Route A)<br>`ThmS/FD/SuperExp:TS.ups_expect` (R2) |

Thm 3 also directly uses `Dist/LemmaX/CondLaw:LX.slabG_mul_likG_eq` in `ThmM/PostP:ThmM.theta_lintegral_le` (T3, declaration L427). It remains A as ordered. The detailed A tables include its other protected dependencies, including `LX.modelMass` and `LX.postNum_eq_sum` under their current host `Dist/LemmaX/ModelMass`.¹

**Prior/Lemmas.** Keep 25 of the 27 declarations (277 code lines). `lem_prior_c_tail` still proves the shifted-window tail in R1/R2. Its proof uses `qPrior_le_pow` and `geo_Ico`. `lem_prior_a_sum` supplies the total layer mass and `wPrior_ge` bounds the reciprocal size weight. The old normalizer bound `lem_prior_a_WK` and the normalized lower bound `lem_prior_d` are B once their named old-route callers go. The latter is an inequality on `varpi`. The specialized size cutoff itself lives in `TS.msharp`, `TS.prior_tail_msharp` and `TS.sizeTail_msharp`. All three are B.

¹ If eligibility were read as literally requiring Thm 3 source on main, while keeping the five explicit reservations, only `LX.slabG_mul_likG_eq` changes in the decision set. That alternate count is A 59 / 521 and B 276 / 5,868. HQ directed the use of the signed Thm 3 consumer, so the operative B count is 275 / 5,833.

### Suggested deletion order for the Lean pod

**First switch the surviving callers.** Land the shared frame and the new fixed-design interfaces, then switch both mains. In particular, the old `lemmaX` / `dist1_good` bodies and `ldes_window` / `DesConclusions` still spell the old hypotheses. Replace their bodies, remove superseded entry points, or use the window-only counterparts and retire the old bodies before deleting their dependencies. The four Thm D / two Thm S headers stay fixed. R2 must rewire its class, thresholds, on-good comparisons, assembly and integration. The v1 rewrite entries remain separate from B line savings.

The following are all main-source callers outside B with a recorded edge into B. Resolve these edges before the first wave. In particular `Msmooth_posSemidef` and `Msmooth_le_proj` currently call `McSmooth_posSemidef` and `McSmooth_le_proj` at penalty one. Preserve the ordinary statements if retained, with proofs from the retained quadratic-form bounds and symmetry. Their remaining theorem-body users in main are the old `LX.good_Qc_sub` and `LX.Msmooth_dot_le_proj` respectively. Keep `McSmooth_one`, `dot_McSmooth_nonneg` and `dot_McSmooth_le` for Cor 2G. Removing the broad general-penalty block would break those users.

| Module | Callers to switch or retire before B |
|---|---|
| `Design/BR` | `DesConclusions`, `ldes_window` |
| `Dist/Dist1` | `dist1_good` |
| `Dist/LemmaX` | `lemmaX` |
| `LinAlg/SpectralCore` | `Msmooth_le_proj`, `Msmooth_posSemidef` |
| `ThmD/Proof` | `thm_th_dist_window` |
| `ThmS/Design` | `TS.PD.design_step` |
| `ThmS/FD/Assembly` | `TS.Zi_pointwise`, `TS.Ziv_pointwise`, `TS.a_superset_le`, `TS.a_under_le` |
| `ThmS/FD/Defs` | `TS.FDClass`, `TS.Ziv` |
| `ThmS/FD/Frame` | `TS.NCond`, `TS.cqF`, `TS.deltaN`, `TS.epsN`, `TS.qN`, `TS.tauJ` |
| `ThmS/FD/Good` | `TS.good_bad_le` |
| `ThmS/FD/GoodDefs` | `TS.G2`, `TS.Good`, `TS.measurableSet_good` |
| `ThmS/FD/GoodG12` | `TS.chi_thr_le`, `TS.g2_bad_le` |
| `ThmS/FD/Main` | `TS.Zi_expect`, `TS.Ziv_expect`, `TS.thmFD` |
| `ThmS/FD/OnGood` | `TS.N_one_sub_delta`, `TS.onGood_b` |
| `ThmS/FD/Super` | `TS.fd_upsN_ge_one`, `TS.superset_ratio`, `TS.superset_sum_le`, `TS.ups` |
| `ThmS/FD/SuperExp` | `TS.qN_le_rN`, `TS.ups_expect` |
| `ThmS/FD/Threshold` | `TS.m_eps_le`, `TS.m_ev_NCond`, `TS.m_ev_delta`, `TS.m_ev_eps`, `TS.m_ev_q` |
| `ThmS/FD/Under` | `TS.under_ratio_signal` |
| `ThmS/FD/UnderMass` | `TS.under_mass_le` |
| `ThmS/Integrate` | `TS.PD.FDConclusion`, `TS.PD.expectation_bound`, `TS.PD.lossIncl_le_Ziv` |

**Then remove leaves by incoming use.** Wave 1 has no remaining caller inside B once the preceding edits land. Each later wave becomes a leaf after the earlier ones go. Names within a wave can be removed together. The order uses the declaration graph on main. It does not mean deleting whole modules of the same name.

| Wave | B declarations / code lines | Declarations to remove, grouped by file |
|---|---|---|
| 1 | 17 / 550 | `Design/B2:W_of_Edes`<br>`Dist/LemmaX:LX.lemmaX_setting`<br>`ThmS/FD/Assembly:TS.a_sum_Jsamp, TS.postProb_split_msharp, TS.signal_kappa`<br>`ThmS/FD/Defs:TS.BM`<br>`ThmS/FD/Frame:TS.msharp_add_le`<br>`ThmS/FD/GoodG34:TS.g3_bad_le, TS.g4_bad_le`<br>`ThmS/FD/SizeTail:TS.sizeTail_msharp`<br>`ThmS/FD/Super:TS.fd_tdiff`<br>`ThmS/FD/Threshold:TS.m_CA_pos, TS.m_Cm_pos, TS.m_ev_delta2, TS.m_ev_floor, TS.m_ev_rho`<br>`ThmS/FD/Under:TS.under_ratio_good` |
| 2 | 20 / 824 | `Design/B2:ND_of_Edes, window_min_le`<br>`Dist/LemmaX:LX.postProb_bad_le`<br>`Dist/LemmaX/Moment:LX.mid_prob`<br>`Dist/LemmaX/Noise:LX.noise_prob`<br>`Dist/LemmaX/SizeTail:LX.F1_prob`<br>`ThmS/FD/Defs:TS.Jsamp`<br>`ThmS/FD/GoodDefs:TS.G3, TS.G4`<br>`ThmS/FD/GoodG34:TS.card_sdiff_le_filter, TS.g4_thr_le`<br>`ThmS/FD/OnGood:TS.onGood_En, TS.onGood_c, TS.onGood_d`<br>`ThmS/FD/SizeTail:TS.CT, TS.prior_tail_msharp, TS.sizeTail_general`<br>`ThmS/FD/Super:TS.fd_M_ge`<br>`ThmS/FD/Under:TS.signal_lower, TS.u_score` |
| 3 | 35 / 1,364 | `Design/B2:ND, mcut_mono, window_arith`<br>`Dist/LemmaX:LX.modelMass_model_event, LX.postProb_le_of_slices, LX.supSize_eq_card`<br>`Dist/LemmaX/Core:LX.tail_N3`<br>`Dist/LemmaX/Far:LX.far_det`<br>`Dist/LemmaX/Good:LX.good_cond`<br>`Dist/LemmaX/Moment:LX.BF_nonneg, LX.BF_pointwise, LX.F2ev, LX.Hfun_measurable, LX.Hfun_nonneg, LX.final_bound, LX.layer_total, LX.lintegral_Hfun, LX.mid_det, LX.rpow_sum_le_sum_rpow', LX.tau_sum`<br>`Dist/LemmaX/P1:LX.Nm_measurable`<br>`Dist/LemmaX/SizeTail:LX.sizeTail_det`<br>`ThmS/FD/Defs:TS.msharp`<br>`ThmS/FD/Frame:TS.En, TS.delta2N, TS.etaN, TS.rhoN`<br>`ThmS/FD/OnGood:TS.CAF_pos, TS.CmF_nonneg, TS.lambdaMin_sub`<br>`ThmS/FD/SizeDen:TS.cden_pos, TS.den_sign`<br>`ThmS/FD/SizeScale:TS.SG_bad_le, TS.SG_imp`<br>`ThmS/FD/SizeTail:TS.prior_tail_gen` |
| 4 | 46 / 1,134 | `Design/B2:sqrt_inv_pow`<br>`Dist/LemmaX:LX.postNum_le_univ`<br>`Dist/LemmaX/CondLaw:LX.cond_theta, LX.igMeasure_tail`<br>`Dist/LemmaX/Core:LX.lemDenRho`<br>`Dist/LemmaX/FarAux:LX.Qc_ge_far, LX.Setting.far_cond1, LX.Setting.far_cond2, LX.far_arith, LX.far_gap, LX.gain_arith, LX.sum_modelPrior_Omega`<br>`Dist/LemmaX/Good:LX.good_notbad, LX.meas_igDens'`<br>`Dist/LemmaX/Moment:LX.An_le, LX.B_nonneg, LX.Hfun_rpow, LX.Vsum_eq, LX.const_le, LX.ell_le_of_subset, LX.geom_tail, LX.l_bounds, LX.layer_sum, LX.lemV_upper, LX.lintegral_exp_Dp, LX.quad_eC_Mc, LX.real_rpow_add_le, LX.rho_le, LX.sy_nonneg_M`<br>`Dist/LemmaX/Noise:LX.noise_consequences`<br>`Dist/LemmaX/Retained:LX.card_le_capK_of_mem`<br>`Dist/LemmaX/SizeAux:LX.DS_le_pow, LX.lam_bound, LX.prior_tail_le, LX.tail_arith`<br>`Dist/LemmaX/SizeTail:LX.F1ev`<br>`Prior/Lemmas:lem_prior_d`<br>`ThmS/FD/Frame:TS.CAF, TS.CmF`<br>`ThmS/FD/SizeDen:TS.Aof_DX_eq, TS.cden, TS.den_win, TS.lambdaMin_gram_mul_le`<br>`ThmS/FD/SizeScale:TS.CB, TS.SG, TS.sy_sq_eq` |
| 5 | 43 / 983 | `Dist/LemmaX:LX.modelMass_mono`<br>`Dist/LemmaX/CondLaw:LX.gauss_tail_generic, LX.ig_gamma_pt`<br>`Dist/LemmaX/Core:LX.Par.C_pos, LX.Setting.suppF_mem_Omega, LX.den_analytic`<br>`Dist/LemmaX/FarAux:LX.Setting.supp_M0, LX.eC_dot_oneSub, LX.log_one_add_ge, LX.sum_Omega_card`<br>`Dist/LemmaX/Good:LX.card_le_five, LX.dot_add_le, LX.good_center, LX.good_v`<br>`Dist/LemmaX/Moment:LX.An, LX.Dp_psd, LX.Hfun, LX.McSmooth_one_vec, LX.Vsum, LX.dot2_add_ge, LX.dot2_add_le, LX.kap_nonneg, LX.lam_le_one, LX.lam_pos, LX.layer_exp_identity, LX.one_add_eps3_pos, LX.prior_part, LX.proj_sub_Dp_psd, LX.rpow_pow_eq, LX.sum_rpow_le_card_mul, LX.wPrior_pow_le`<br>`Dist/LemmaX/Noise:LX.noise_E2, LX.noise_E3, LX.noise_E4`<br>`Dist/LemmaX/P1Aux:LX.Qc_le_den`<br>`LinAlg/Proj:colProj_colSub_trace`<br>`Prior/Lemmas:lem_prior_a_WK`<br>`Probability/ChiSquare:gammaMeasure_lower, gammaMeasure_upper`<br>`ThmS/FD/SizeDen:TS.cIGw_le, TS.cIGw_pos, TS.rhoBar, TS.win_pt` |
| 6 | 32 / 433 | `Dist/LemmaX/CondLaw:LX.quad_H_ge`<br>`Dist/LemmaX/Constants:LX.Par.C`<br>`Dist/LemmaX/Core:LX.Par.lam, LX.Qscore_isEmpty, LX.cIG_le, LX.cIG_pos, LX.mn_add_le, LX.projSq_isEmpty, LX.window_ineq`<br>`Dist/LemmaX/DenAux:LX.lintegral_ig_gauss`<br>`Dist/LemmaX/FarAux:LX.Msmooth_mulVec_one, LX.sym_dot`<br>`Dist/LemmaX/Good:LX.Cv_ge, LX.Cv_sigma_le, LX.Msmooth_sq_le, LX.dot_sub_le, LX.fit_eq, LX.good_scale, LX.sy_pos_of`<br>`Dist/LemmaX/Moment:LX.Dp_symm, LX.dot_Dp, LX.kap`<br>`Dist/LemmaX/Noise:LX.Setting.nbounds, LX.noise_E1`<br>`LinAlg/SpectralCore:McSmooth_le_proj, McSmooth_posSemidef, QcScore_mono_c`<br>`Probability/ChiSquare:gamma_lower, gamma_upper, mgf_gammaMeasure`<br>`ThmS/FD/SizeDen:TS.cIGw_isLeast, TS.winLo` |
| 7 | 16 / 156 | `Dist/LemmaX/Core:LX.Msmooth_isEmpty, LX.Setting.log_p_le, LX.Zw_nonneg, LX.cIG_isLeast`<br>`Dist/LemmaX/Good:LX.Msmooth_mulVec_eq, LX.Par.CQ_nonneg, LX.good_Qc_sub, LX.sy_nonneg', LX.ystd_eq`<br>`Dist/LemmaX/Moment:LX.Dp`<br>`Dist/LemmaX/Noise:LX.abs_div_sub_one_le`<br>`Probability/ChiSquare:GammaMgf.integrable, gamma_mgf_bound_left, gamma_mgf_bound_right`<br>`ThmS/FD/SizeDen:TS.cIGw, TS.igDens_contW` |
| 8 | 13 / 98 | `Dist/LemmaX/Core:LX.Setting.omega_card, LX.igDens_cont, LX.le_mn`<br>`Dist/LemmaX/Good:LX.Lpop_nonneg, LX.Msmooth_dot_le_proj, LX.Par.CP_pos', LX.Par.Cx_pos', LX.Qscore_add, LX.eC_dot_centred, LX.sum_mulVec_centred`<br>`Dist/LemmaX/Noise:LX.NoiseCons, LX.NoiseEv`<br>`Probability/ChiSquare:GammaMgf` |
| 9 | 7 / 27 | `Dist/LemmaX/Core:LX.Lpop, LX.Setting.pret_eq, LX.Setting.t_ge, LX.mn_eq, LX.oneSub_sq_le, LX.xk`<br>`Dist/LemmaX/Good:LX.dot_M_comm` |
| 10 | 4 / 16 | `Dist/LemmaX/Core:LX.Setting.retained_eq, LX.Setting.t_ge_log, LX.Zw, LX.oneSub_apply` |
| 11 | 2 / 6 | `Dist/LemmaX/Core:LX.Par.M0_ge, LX.Setting.log_ge` |
| 12 | 1 / 4 | `Dist/LemmaX/Core:LX.Setting.nine_le` |
| 13 | 1 / 1 | `Dist/LemmaX/Core:LX.Setting.exp8_le` |
| 14 | 2 / 13 | `Dist/LemmaX/Core:LX.Par.n0_spec, LX.Setting` |
| 15 | 4 / 9 | `Design/B2:NDAvg`<br>`Dist/LemmaX/Constants:LX.Par.n0`<br>`Dist/LemmaX/Core:LX.Par.M0, LX.mn` |
| 16 | 3 / 109 | `Design/B2:mcut`<br>`Dist/LemmaX/Constants:LX.exists_n0`<br>`Dist/LemmaX/Core:LX.Par.C5` |
| 17 | 7 / 47 | `Dist/LemmaX/Asymp:LX.tendsto_inv_sqrt_nat, LX.tendsto_log_div_sqrt_nat, LX.tendsto_rpow_nat, LX.tendsto_rpow_neg_nat`<br>`Dist/LemmaX/Constants:LX.N0Cond, LX.Par.Lam_pos, LX.eps2_le` |
| 18 | 7 / 22 | `Dist/LemmaX/Asymp:LX.tendsto_sqrt_nat`<br>`Dist/LemmaX/Constants:LX.Par.CAp_pos, LX.Par.Cm_nonneg, LX.Par.Cv, LX.csharp, LX.eps1_le, LX.eps3` |
| 19 | 4 / 17 | `Dist/LemmaX/Asymp:LX.t_div_N_le`<br>`Dist/LemmaX/Constants:LX.Par.Cbeta, LX.cIG, LX.eps2` |
| 20 | 4 / 4 | `Dist/LemmaX/Constants:LX.Par.CQ, LX.Par.Cm, LX.Par.bbar, LX.eps1` |
| 21 | 1 / 1 | `Dist/LemmaX/Constants:LX.Par.Lam` |
| 22 | 3 / 3 | `Dist/LemmaX/Constants:LX.Par.B, LX.Par.CP, LX.Par.Cx` |
| 23 | 2 / 2 | `Dist/LemmaX/Constants:LX.Cd, LX.Par.CAp` |
| 24 | 1 / 10 | `Dist/LemmaX/Constants:LX.Par` |

After their last declaration is removed, these modules have no remaining authored declarations: `Dist/LemmaX/Asymp`, `Dist/LemmaX/DenAux`, `Dist/LemmaX/Far`, `Dist/LemmaX/FarAux`, `Dist/LemmaX/Good`, `Dist/LemmaX/Moment`, `Dist/LemmaX/Noise`, `Dist/LemmaX/SizeAux`, `Dist/LemmaX/SizeTail`, `ThmS/FD/GoodG34`, `ThmS/FD/SizeDen`, `ThmS/FD/SizeScale`. Use the retained v1 direct-import table to replace or prune their imports, including imports from aggregate modules. Keep mixed modules such as `Dist/LemmaX/CondLaw`, `Prior/Lemmas` and `LinAlg/SpectralCore` in place. Rebuild both mains and the live-result roots and run the statement guard after rewiring.

**Constant choice.** The B budget uses the clean witnesses in the paper, choice II in `draft/CSTAR.md`. If the Lean implementation exercises its option to keep the old `LX.Par.C` and `LX.Par.M0`, their definitions alone retain at least 14 of the listed B declarations / 23 code lines. Reclassify the selected witness dependencies before deleting. The R1 fallback reuses much more of Lemma X and is outside this count.

### A decision ledger

Each row gives the callee, its source line, and the direct users on qualifying paths. A shared library helper can therefore have another library declaration as its immediate user. M, P, F, T3 and T4 correspond to the ref table above. Replacement-proof labels identify a reservation in the frame or the selected R1/R2 sketches. The historical caller matrix remains below for checking older names and imports.

| Kept declaration | Definition line | Code lines | Direct users and source |
|---|---|---|---|
| `Design/BR:Xmat_mulVec_theta` | M 77 | 8 | **M, F, P** `Design/BR:BR_C_floor` |
| `Design/BR:BR_C_floor` | M 89 | 26 | **M, F, P** `Cor2G/Part1/Tools:Cor2G.lemE3_ii_consequences` |
| `Design/LDes:wzs_eq` | F 611 | 1 | **M, F, P** `Cor2G/Part1/SelInst:Cor2G.P1SelInst.floor_of`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.gramE2_of`<br>`Cor2G/Part1/Tools:Cor2G.lemE3_ii_events, Cor2G.unit_dir_lemB_hyps, Cor2G.variance_wOf, Cor2G.variance_zeta` |
| `Dist/LemmaX/CondLaw:LX.slabG_mul_likG_eq` | M 123 | 35 | **T3** `ThmM/PostP:ThmM.theta_lintegral_le` |
| `Hellinger/Reduction:phi_nonneg` | F 33 | 1 | **T3** `ThmM/PopM0:ThmM.law_ident` |
| `LinAlg/SpectralCore:penaltyC` | M 47 | 1 | **M, F, P, T3, T4, contrast/evidence, R0/R1/R2, design/score, R0/R1/R2, surviving FD algebra, R2** `LinAlg/SpectralCore:Hmat_inv_eq, Jc, Jc_eq, K_one_eq, McMin, McSmooth, posDef_K, posDef_penaltyC`<br>**M, F, P, T3, T4, contrast/evidence, R0/R1/R2, surviving FD algebra, R2** `LinAlg/SpectralCore:Jc_eq_QcScore_add` |
| `LinAlg/SpectralCore:McSmooth` | M 50 | 2 | **M, F, P, T3, T4, contrast/evidence, R0/R1/R2, design/score, R0/R1/R2, surviving FD algebra, R2** `LinAlg/SpectralCore:McSmooth_one, QcScore`<br>**M, F, P, T3, design/score, R0/R1/R2** `LinAlg/SpectralCore:McSmooth_symm`<br>**M, F, P** `LinAlg/SpectralCore:McSmooth_le_scaled_proj, dot_McSmooth, dot_McSmooth_le, dot_McSmooth_nonneg` |
| `LinAlg/SpectralCore:QcScore` | M 54 | 2 | **M, F, P, T3, T4, contrast/evidence, R0/R1/R2, design/score, R0/R1/R2, surviving FD algebra, R2** `LinAlg/SpectralCore:QcScore_eq_Jc_min, Qscore_eq_QcScore_one`<br>**M, F, P, T3, T4, contrast/evidence, R0/R1/R2, surviving FD algebra, R2** `LinAlg/SpectralCore:Jc_eq_QcScore_add, QcScore_nonneg`<br>**M, F, P, T3, design/score, R0/R1/R2, surviving FD algebra, R2** `LinAlg/SpectralCore:QcScore_le_Jc`<br>**M, F, P, T3, design/score, R0/R1/R2** `LinAlg/SpectralCore:QcScore_ge_proj, QcScore_ge_scaled, QcScore_le_split`<br>**M, F, P, design/score, R0/R1/R2, surviving FD algebra, R2** `LinAlg/SpectralCore:QcScore_antitone_cols, QcScore_le_submatrix`<br>**M, F, P** `LinAlg/SpectralCore:dot_McSmooth`<br>**T3, design/score, R0/R1/R2** `LinAlg/SpectralCore:one_sub_Msmooth_le_of_gram` |
| `LinAlg/SpectralCore:Jc` | M 58 | 2 | **M, F, P, T3, T4, contrast/evidence, R0/R1/R2, design/score, R0/R1/R2, surviving FD algebra, R2** `LinAlg/SpectralCore:Jc_eq, QcScore_eq_Jc_min`<br>**M, F, P, T3, T4, contrast/evidence, R0/R1/R2, surviving FD algebra, R2** `LinAlg/SpectralCore:Jc_eq_QcScore_add, Jc_nonneg`<br>**M, F, P, T3, design/score, R0/R1/R2, surviving FD algebra, R2** `LinAlg/SpectralCore:QcScore_le_Jc`<br>**M, F, P, design/score, R0/R1/R2, surviving FD algebra, R2** `LinAlg/SpectralCore:Jc_pad` |
| `LinAlg/SpectralCore:Jc_eq` | M 61 | 5 | **M, F, P, T3, T4, contrast/evidence, R0/R1/R2, surviving FD algebra, R2** `LinAlg/SpectralCore:J_eq_Qscore_add, Jc_nonneg`<br>**M, F, P, T3, design/score, R0/R1/R2** `LinAlg/SpectralCore:QcScore_ge_scaled, QcScore_le_split`<br>**M, F, P, design/score, R0/R1/R2, surviving FD algebra, R2** `LinAlg/SpectralCore:Jc_pad`<br>**M, F, P, design/score, R0/R1/R2** `LinAlg/SpectralCore:Qscore_eq_J_at_min`<br>**M, F, P** `LinAlg/SpectralCore:Qscore_le_J` |
| `LinAlg/SpectralCore:posDef_penaltyC` | M 67 | 4 | **M, F, P, T3, T4, contrast/evidence, R0/R1/R2, design/score, R0/R1/R2, surviving FD algebra, R2** `LinAlg/SpectralCore:posDef_K` |
| `LinAlg/SpectralCore:posDef_K` | M 72 | 3 | **M, F, P, T3, T4, contrast/evidence, R0/R1/R2, design/score, R0/R1/R2, surviving FD algebra, R2** `LinAlg/SpectralCore:QcScore_eq_Jc_min`<br>**M, F, P, T3, T4, contrast/evidence, R0/R1/R2, surviving FD algebra, R2** `LinAlg/SpectralCore:Jc_eq_QcScore_add`<br>**M, F, P, T3, design/score, R0/R1/R2, surviving FD algebra, R2** `LinAlg/SpectralCore:QcScore_le_Jc`<br>**M, F, P, T3, design/score, R0/R1/R2** `LinAlg/SpectralCore:McSmooth_symm`<br>**M, F, P** `LinAlg/SpectralCore:dot_McSmooth_nonneg` |
| `LinAlg/SpectralCore:Jc_nonneg` | M 82 | 10 | **M, F, P, T3, T4, contrast/evidence, R0/R1/R2, surviving FD algebra, R2** `LinAlg/SpectralCore:QcScore_nonneg` |
| `LinAlg/SpectralCore:McMin` | M 103 | 2 | **M, F, P, T3, T4, contrast/evidence, R0/R1/R2, design/score, R0/R1/R2, surviving FD algebra, R2** `LinAlg/SpectralCore:McMin_one, QcScore_eq_Jc_min`<br>**M, F, P, T3, T4, contrast/evidence, R0/R1/R2, surviving FD algebra, R2** `LinAlg/SpectralCore:Jc_eq_QcScore_add`<br>**M, F, P, T3, design/score, R0/R1/R2** `LinAlg/SpectralCore:QcScore_ge_scaled` |
| `LinAlg/SpectralCore:QcScore_eq_Jc_min` | M 107 | 3 | **M, F, P, T3, T4, contrast/evidence, R0/R1/R2, surviving FD algebra, R2** `LinAlg/SpectralCore:QcScore_nonneg`<br>**M, F, P, T3, design/score, R0/R1/R2** `LinAlg/SpectralCore:QcScore_ge_scaled`<br>**M, F, P, design/score, R0/R1/R2, surviving FD algebra, R2** `LinAlg/SpectralCore:QcScore_le_submatrix`<br>**M, F, P, design/score, R0/R1/R2** `LinAlg/SpectralCore:Qscore_eq_J_at_min` |
| `LinAlg/SpectralCore:QcScore_le_Jc` | M 112 | 3 | **M, F, P, T3, design/score, R0/R1/R2** `LinAlg/SpectralCore:QcScore_le_split`<br>**M, F, P, design/score, R0/R1/R2, surviving FD algebra, R2** `LinAlg/SpectralCore:QcScore_le_submatrix`<br>**M, F, P** `LinAlg/SpectralCore:Qscore_le_J` |
| `LinAlg/SpectralCore:QcScore_nonneg` | M 117 | 3 | **M, F, P, T3, T4, contrast/evidence, R0/R1/R2, surviving FD algebra, R2** `LinAlg/SpectralCore:Qscore_nonneg` |
| `LinAlg/SpectralCore:McSmooth_one` | M 146 | 3 | **M, F, P, T3, T4, contrast/evidence, R0/R1/R2, design/score, R0/R1/R2, surviving FD algebra, R2** `LinAlg/SpectralCore:Qscore_eq_QcScore_one`<br>**M, F, P, T3, design/score, R0/R1/R2** `LinAlg/SpectralCore:Msmooth_symm`<br>**M, F, P** `Cor2G/DetFacts:D1_upper`<br>`Cor2G/Part1/DistInst:Cor2G.P1Inst.eMeF_nonneg`<br>`LinAlg/SpectralCore:Msmooth_ge_proj_of_gram, Msmooth_le_scaled_proj`<br>**T3, design/score, R0/R1/R2** `LinAlg/SpectralCore:one_sub_Msmooth_le_of_gram` |
| `LinAlg/SpectralCore:Qscore_eq_QcScore_one` | M 156 | 3 | **M, F, P, T3, T4, contrast/evidence, R0/R1/R2, surviving FD algebra, R2** `LinAlg/SpectralCore:J_eq_Qscore_add, Qscore_nonneg`<br>**M, F, P, T3, design/score, R0/R1/R2** `LinAlg/SpectralCore:Qscore_ge_proj`<br>**M, F, P, design/score, R0/R1/R2, surviving FD algebra, R2** `LinAlg/SpectralCore:Qscore_antitone_cols`<br>**M, F, P, design/score, R0/R1/R2** `LinAlg/SpectralCore:Qscore_eq_J_at_min`<br>**M, F, P** `LinAlg/SpectralCore:Qscore_le_J` |
| `LinAlg/SpectralCore:McSmooth_symm` | M 210 | 3 | **M, F, P, T3, design/score, R0/R1/R2** `LinAlg/SpectralCore:Msmooth_symm`<br>**M, F, P** `LinAlg/SpectralCore:McSmooth_le_scaled_proj` |
| `LinAlg/SpectralCore:dot_McSmooth_nonneg` | M 217 | 3 | **M, F, P** `Cor2G/Part1/DistInst:Cor2G.P1Inst.eMeF_nonneg` |
| `LinAlg/SpectralCore:dot_McSmooth` | M 221 | 3 | **M, F, P** `LinAlg/SpectralCore:Msmooth_ge_proj_of_gram, dot_McSmooth_le` |
| `LinAlg/SpectralCore:real_aux` | M 225 | 9 | **M, F, P, T3, design/score, R0/R1/R2** `LinAlg/SpectralCore:QcScore_ge_scaled` |
| `LinAlg/SpectralCore:QcScore_ge_scaled` | M 237 | 21 | **M, F, P, T3, design/score, R0/R1/R2** `LinAlg/SpectralCore:QcScore_ge_proj`<br>**M, F, P** `LinAlg/SpectralCore:dot_McSmooth_le` |
| `LinAlg/SpectralCore:QcScore_ge_proj` | M 260 | 8 | **M, F, P, T3, design/score, R0/R1/R2** `LinAlg/SpectralCore:Qscore_ge_proj` |
| `LinAlg/SpectralCore:dot_McSmooth_le` | M 270 | 10 | **M, F, P** `Cor2G/DetFacts:D1_upper`<br>`LinAlg/SpectralCore:McSmooth_le_scaled_proj` |
| `LinAlg/SpectralCore:McSmooth_le_scaled_proj` | M 289 | 5 | **M, F, P** `LinAlg/SpectralCore:Msmooth_le_scaled_proj` |
| `LinAlg/SpectralCore:Jc_pad` | M 335 | 4 | **M, F, P, design/score, R0/R1/R2, surviving FD algebra, R2** `LinAlg/SpectralCore:QcScore_le_submatrix` |
| `LinAlg/SpectralCore:QcScore_le_submatrix` | M 342 | 5 | **M, F, P, design/score, R0/R1/R2, surviving FD algebra, R2** `LinAlg/SpectralCore:QcScore_antitone_cols` |
| `LinAlg/SpectralCore:QcScore_antitone_cols` | M 378 | 4 | **M, F, P, design/score, R0/R1/R2, surviving FD algebra, R2** `LinAlg/SpectralCore:Qscore_antitone_cols` |
| `Posterior/ClosedForm:likG_nonneg` | F 188 | 2 | **T3** `ThmM/PostP:ThmM.joint_nonneg` |
| `Posterior/Conjugacy:lem_IGint_lintegral` | F 45 | 11 | **M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.ig_mgf` |
| `Prior/Lemmas:qPrior` | M 23 | 1 | **M, F, P, T3, T4, contrast/evidence, R0/R1/R2, surviving FD algebra, R2, window prior tail, R1/R2** `Prior/Lemmas:qPrior_nonneg, qPrior_zero`<br>**M, F, P, T3, T4, contrast/evidence, R0/R1/R2, surviving FD algebra, R2** `Posterior/ClosedForm:WK_pos`<br>`Prior/Lemmas:WK`<br>**M, F, P, window prior tail, R1/R2** `Prior/Lemmas:lem_prior_a_sum, qPrior_partial, qPrior_succ_mul`<br>**M, F, P** `Cor2G/DetFacts:sum_wPrior_subsets_eq_one`<br>**window prior tail, R1/R2** `Prior/Lemmas:lem_prior_c_tail, qPrior_le_pow` |
| `Prior/Lemmas:WK` | M 26 | 1 | **M, F, P, T3, T4, contrast/evidence, R0/R1/R2, surviving FD algebra, R2** `Posterior/ClosedForm:WK_pos`<br>`Prior/Lemmas:varpi_eq`<br>**M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.ell_eq, Cor2G.P1PostResid.kappaF`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.D11_of, Cor2G.P1SelInst.ellr_eq, Cor2G.P1SelInst.ellr_ratio`<br>**T3** `ThmM/ScoreF1:ThmM.postModel_eq_ratio`<br>**surviving FD algebra, R2** `ThmS/FD/Frame:TS.modelPrior_noiseData` |
| `Prior/Lemmas:varpi_eq` | M 28 | 1 | **M, F, P, T3, T4, contrast/evidence, R0/R1/R2, surviving FD algebra, R2** `Posterior/ClosedForm:modelPrior_nonneg`<br>**M, F, P, T3, T4** `Posterior/ClosedForm:modelPrior_empty_pos`<br>**M, F, P** `Cor2G/CapPosterior:CapAux.modelPrior_pos`<br>`Cor2G/DetFacts:D11`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.ell_eq`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.D11_of, Cor2G.P1SelInst.ellr_eq`<br>**contrast/evidence, R0/R1/R2, surviving FD algebra, R2** `Dist/LemmaX/P1Aux:LX.modelPrior_pos_of_mem`<br>**T3** `ThmM/ScoreF1:ThmM.postModel_eq_ratio`<br>**T4** `Thm4/PosteriorOrderCore:Thm4.PosOrderCore.modelPrior_pos_of_mem_Omega`<br>**surviving FD algebra, R2** `ThmS/FD/Frame:TS.modelPrior_noiseData` |
| `Prior/Lemmas:wPrior_pos` | M 30 | 3 | **M, F, P, surviving FD algebra, R2, window prior tail, R1/R2** `Prior/Lemmas:wPrior_ne_zero, wPrior_ratio_le`<br>**M, F, P** `Cor2G/CapPosterior:CapAux.modelPrior_pos`<br>`Cor2G/DetFacts:D11, wPrior_div_le_pow`<br>`Cor2G/Part1/DistInst:Cor2G.P1Inst.wF_pos`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.wtp_pos`<br>**contrast/evidence, R0/R1/R2, surviving FD algebra, R2** `Dist/LemmaX/P1Aux:LX.modelPrior_pos_of_mem`<br>**T3** `ThmM/PartII:ThmM.wPrior_card_pos`<br>**T4** `Thm4/PosteriorOrderCore:Thm4.PosOrderCore.modelPrior_pos_of_mem_Omega`<br>**surviving FD algebra, R2** `ThmS/FD/Frame:TS.wPrior_card_pos`<br>`ThmS/FD/Under:TS.u_pd_le` |
| `Prior/Lemmas:wPrior_nonneg` | M 34 | 2 | **M, F, P, T3, T4, contrast/evidence, R0/R1/R2, surviving FD algebra, R2, window prior tail, R1/R2** `Prior/Lemmas:qPrior_nonneg`<br>**M, F, P, T3, T4, contrast/evidence, R0/R1/R2, surviving FD algebra, R2** `Posterior/ClosedForm:modelPrior_nonneg`<br>**M, F, P, surviving FD algebra, R2, window prior tail, R1/R2** `Prior/Lemmas:wPrior_ratio_le` |
| `Prior/Lemmas:qPrior_nonneg` | M 37 | 2 | **M, F, P, T3, T4, contrast/evidence, R0/R1/R2, surviving FD algebra, R2** `Posterior/ClosedForm:WK_pos`<br>**window prior tail, R1/R2** `Prior/Lemmas:qPrior_le_pow` |
| `Prior/Lemmas:wPrior_zero` | M 40 | 2 | **M, F, P, T3, T4, contrast/evidence, R0/R1/R2, surviving FD algebra, R2, window prior tail, R1/R2** `Prior/Lemmas:qPrior_zero`<br>**M, F, P, T3, T4** `Posterior/ClosedForm:modelPrior_empty_pos` |
| `Prior/Lemmas:qPrior_zero` | M 43 | 2 | **M, F, P, T3, T4, contrast/evidence, R0/R1/R2, surviving FD algebra, R2** `Posterior/ClosedForm:WK_pos`<br>**M, F, P, window prior tail, R1/R2** `Prior/Lemmas:qPrior_partial`<br>**window prior tail, R1/R2** `Prior/Lemmas:qPrior_le_pow` |
| `Prior/Lemmas:wPrior_ne_zero` | M 46 | 2 | **M, F, P, surviving FD algebra, R2, window prior tail, R1/R2** `Prior/Lemmas:RPrior_succ, RPrior_zero` |
| `Prior/Lemmas:wPrior_succ_mul` | M 50 | 19 | **M, F, P, surviving FD algebra, R2, window prior tail, R1/R2** `Prior/Lemmas:RPrior_succ, wPrior_ratio_le`<br>**M, F, P, window prior tail, R1/R2** `Prior/Lemmas:qPrior_succ_mul` |
| `Prior/Lemmas:qPrior_succ_mul` | M 70 | 17 | **M, F, P, window prior tail, R1/R2** `Prior/Lemmas:qPrior_partial`<br>**window prior tail, R1/R2** `Prior/Lemmas:qPrior_le_pow` |
| `Prior/Lemmas:capK_le` | M 88 | 1 | **M, F, P** `Cor2G/CapPosterior:CapAux.modelPrior_pos`<br>`Cor2G/DetFacts:D11`<br>**T4** `Thm4/PosteriorOrderCore:Thm4.PosOrderCore.modelPrior_pos_of_mem_Omega` |
| `Prior/Lemmas:qPrior_partial` | M 90 | 12 | **M, F, P, window prior tail, R1/R2** `Prior/Lemmas:lem_prior_a_sum` |
| `Prior/Lemmas:qPrior_le_pow` | M 103 | 29 | **window prior tail, R1/R2** `Prior/Lemmas:lem_prior_c_tail` |
| `Prior/Lemmas:geo_Ico` | M 133 | 12 | **window prior tail, R1/R2** `Prior/Lemmas:lem_prior_c_tail` |
| `Prior/Lemmas:lem_prior_a_sum` | M 147 | 8 | **M, F, P** `Cor2G/DetFacts:sum_wPrior_subsets_eq_one`<br>**R1/R2** `Replacement proof:window prior tail, R1/R2` |
| `Prior/Lemmas:lem_prior_c_tail` | M 170 | 15 | **R1/R2** `Replacement proof:window prior tail, R1/R2` |
| `Prior/Lemmas:wPrior_ge` | M 187 | 11 | **M, F, P** `Cor2G/Part1/DistInst:Cor2G.P1Inst.wF_D3c`<br>**R1/R2** `Replacement proof:window prior tail, R1/R2` |
| `Prior/Lemmas:RPrior` | M 220 | 1 | **M, F, P, surviving FD algebra, R2, window prior tail, R1/R2** `Prior/Lemmas:RPrior_le, RPrior_succ, RPrior_zero, lem_prior_e` |
| `Prior/Lemmas:RPrior_zero` | M 222 | 3 | **M, F, P, surviving FD algebra, R2, window prior tail, R1/R2** `Prior/Lemmas:RPrior_le` |
| `Prior/Lemmas:RPrior_succ` | M 226 | 27 | **M, F, P, surviving FD algebra, R2, window prior tail, R1/R2** `Prior/Lemmas:RPrior_le` |
| `Prior/Lemmas:RPrior_le` | M 254 | 62 | **M, F, P, surviving FD algebra, R2, window prior tail, R1/R2** `Prior/Lemmas:lem_prior_e` |
| `Prior/Lemmas:choose_add_le_pow` | M 317 | 19 | **M, F, P, surviving FD algebra, R2, window prior tail, R1/R2** `Prior/Lemmas:lem_prior_e` |
| `Prior/Lemmas:lem_prior_e` | M 339 | 15 | **M, F, P** `Cor2G/Part1/DistInst:Cor2G.P1Inst.wF_D3b`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.p1SelAtOfResid`<br>**R1/R2** `Replacement proof:window prior tail, R1/R2`<br>**surviving FD algebra, R2** `ThmS/FD/SuperExp:TS.fd_prior_count` |
| `Prior/Lemmas:wPrior_ratio_le` | M 356 | 10 | **M, F, P** `Cor2G/DetFacts:wPrior_le_pow_mul`<br>**R1/R2** `Replacement proof:window prior tail, R1/R2`<br>**surviving FD algebra, R2** `ThmS/FD/Under:TS.u_wPrior_iter` |
| `Probability/ChiSquare:ChiSqMgf.integrable` | M 182 | 7 | **M, F, P, noise/tail, R1/R2** `Probability/Gaussian:chiSqMgfLe_of_le_proj`<br>**noise/tail, R1/R2** `Probability/ChiSquare:laurentMassart_lower, laurentMassart_upper`<br>`ThmS/FD/Chi:TS.chi_upper` |
| `Scale/Hellinger:dH_affine` | M 117 | 12 | **M, F, P** `Cor2G/Part1/Bridge:Cor2G.P1Bridge.cor2g_part1_dist_impl_of_inst` |
| `ThmS/FD/Chi:TS.chi_trunc` | M 74 | 55 | **Pod 1** `Pod 1 sketch:§2.1, lines 42 and 173`<br>**R1/R2** `Replacement proof:noise/tail, R1/R2`<br>**R2** `ThmS/FD/SuperExp:TS.ups_expect` |

<details>
<summary>Other class A declarations used by live consumers (422 declarations outside the delta)</summary>

| Kept declaration | Definition line | Code lines | Direct users and source |
|---|---|---|---|
| `Assumptions/Basic:GaussianLinearModel` | M 24 | 3 | **M, F, P** `Cor2G/RefAndTransfer:CandidateProjection.toRefGL`<br>`Cor2G/Statement:IsThm1DistConst`<br>`ThmS/Statement:SelAssumptions`<br>**M** `Cor2/Counterexamples:Cor2CE.ce1_full_assumptions, Cor2CE.ce2_full_assumptions, cand_betaMin_not_implied, cand_sparsity_not_implied`<br>`Cor2/LemmaR:CandGaussianResidual.toGaussianLinearModel, CandGaussianResidual.toGaussianLinearModel_map` |
| `Assumptions/Basic:Sparsity` | M 29 | 2 | **M, F, P** `Cor2G/CapPosterior:Cor2G.sparsity_red`<br>`Cor2G/Part1/Bridge:Cor2G.P1Bridge.P1DistInstantiation, Cor2G.P1Bridge.P1SelInstantiation, Cor2G.P1Bridge.cor2g_part1_dist_impl_of_inst, Cor2G.P1Bridge.cor2g_part1_select_impl_of_inst`<br>`Cor2G/Part1/DistInst:Cor2G.P1Inst.P1DistPostResidual, Cor2G.P1Inst.cor2g_part1_dist_of_residual`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.cor2g_part1_dist_uncond`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.P1SelResidInstantiation`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.cor2g_part1_select_uncond, Cor2G.P1SelResid.selResid_at`<br>`Cor2G/Part1/Select:Cor2G.P1Sel.cor2g_part1_select_reduced`<br>`Cor2G/Part2/Bridge:Cor2G.P2Bridge.cor2g_part2_dist_fg0_uncond, Cor2G.P2Bridge.cor2g_part2_dist_fgh_uncond, Cor2G.P2Bridge.cor2g_part2_dist_fj_uncond, Cor2G.P2Bridge.cor2g_part2_select_fg0_uncond, Cor2G.P2Bridge.cor2g_part2_select_fgh_uncond, Cor2G.P2Bridge.cor2g_part2_select_fj_uncond`<br>`Cor2G/Proof:cor2g_part1_dist, cor2g_part1_select, cor2g_part2_dist_fg0, cor2g_part2_dist_fgh, cor2g_part2_dist_fj, cor2g_part2_select_fg0, cor2g_part2_select_fgh, cor2g_part2_select_fj`<br>`Cor2G/RefAndTransfer:CandidateProjection.toRefSel, transfer_part2_dist, transfer_part2_select`<br>`Cor2G/Statement:IsThm1DistConst`<br>`ThmS/Statement:SelAssumptions`<br>**M** `Cor2/Counterexamples:Cor2CE.ce1_full_assumptions, Cor2CE.ce2_full_assumptions, cand_betaMin_not_implied, cand_sparsity_not_implied`<br>`Cor2/LemmaR:CandGaussianResidual.toSelAssumptions`<br>`Cor2/NonVacuity:null_target_witness, omitted_predictor_witness`<br>`Cor2/Proof:Cor2.cor_many_dist_uncond, Cor2.cor_many_dist_window_uncond, Cor2.cor_many_select_uncond, cor_many_dist, cor_many_dist_window, cor_many_select` |
| `Assumptions/Basic:Dimension` | M 34 | 2 | **M, F, P** `Cor2G/CapPosterior:Cor2G.dimension_red`<br>`Cor2G/Part1/Bridge:Cor2G.P1Bridge.P1DistInstantiation, Cor2G.P1Bridge.P1SelInstantiation, Cor2G.P1Bridge.cor2g_part1_dist_impl_of_inst, Cor2G.P1Bridge.cor2g_part1_select_impl_of_inst`<br>`Cor2G/Part1/DistInst:Cor2G.P1Inst.P1DistPostResidual, Cor2G.P1Inst.cor2g_part1_dist_of_residual`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.cor2g_part1_dist_uncond`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.P1SelResidInstantiation`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.cor2g_part1_select_uncond, Cor2G.P1SelResid.selResid_at`<br>`Cor2G/Part1/Select:Cor2G.P1Sel.cor2g_part1_select_reduced`<br>`Cor2G/Part2/Bridge:Cor2G.P2Bridge.cor2g_part2_dist_fg0_uncond, Cor2G.P2Bridge.cor2g_part2_dist_fgh_uncond, Cor2G.P2Bridge.cor2g_part2_dist_fj_uncond, Cor2G.P2Bridge.cor2g_part2_select_fg0_uncond, Cor2G.P2Bridge.cor2g_part2_select_fgh_uncond, Cor2G.P2Bridge.cor2g_part2_select_fj_uncond`<br>`Cor2G/Proof:cor2g_part1_dist, cor2g_part1_select, cor2g_part2_dist_fg0, cor2g_part2_dist_fgh, cor2g_part2_dist_fj, cor2g_part2_select_fg0, cor2g_part2_select_fgh, cor2g_part2_select_fj`<br>`Cor2G/RefAndTransfer:CandidateProjection.toRefSel, transfer_part2_dist, transfer_part2_select`<br>`Cor2G/Statement:IsThm1DistConst`<br>`ThmS/Statement:SelAssumptions`<br>**M** `Cor2/Counterexamples:Cor2CE.ce1_full_assumptions, Cor2CE.ce2_full_assumptions, cand_betaMin_not_implied, cand_sparsity_not_implied`<br>`Cor2/LemmaR:CandGaussianResidual.toSelAssumptions`<br>`Cor2/NonVacuity:Cor2NV.dimension_gen, null_target_witness, omitted_predictor_witness`<br>`Cor2/Proof:Cor2.cor_many_dist_uncond, Cor2.cor_many_dist_window_uncond, Cor2.cor_many_select_uncond, cor_many_dist, cor_many_dist_window, cor_many_select`<br>`ThmD/NonVacuity:nv_dimension` |
| `Assumptions/Basic:SubGaussian` | M 41 | 7 | **M, F, P** `Cor2G/CapPosterior:Cor2G.subGaussian_red`<br>`Cor2G/Part1/Bridge:Cor2G.P1Bridge.P1DistInstantiation, Cor2G.P1Bridge.P1SelInstantiation, Cor2G.P1Bridge.cor2g_part1_dist_impl_of_inst, Cor2G.P1Bridge.cor2g_part1_select_impl_of_inst`<br>`Cor2G/Part1/DistInst:Cor2G.P1Inst.P1DistPostResidual, Cor2G.P1Inst.cor2g_part1_dist_of_residual, Cor2G.P1Inst.exists_nA, Cor2G.P1Inst.inputs_mkRed`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.cor2g_part1_dist_uncond`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.P1SelResidInstantiation, Cor2G.P1SelInst.floor_of`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.cor2g_part1_select_uncond, Cor2G.P1SelResid.coreIn_Xr, Cor2G.P1SelResid.selResid_at`<br>`Cor2G/Part2/Bridge:Cor2G.P2Bridge.cor2g_part2_dist_fg0_uncond, Cor2G.P2Bridge.cor2g_part2_dist_fgh_uncond, Cor2G.P2Bridge.cor2g_part2_dist_fj_uncond, Cor2G.P2Bridge.cor2g_part2_select_fg0_uncond, Cor2G.P2Bridge.cor2g_part2_select_fgh_uncond, Cor2G.P2Bridge.cor2g_part2_select_fj_uncond`<br>`Cor2G/Proof:cor2g_part1_dist, cor2g_part1_select, cor2g_part2_dist_fg0, cor2g_part2_dist_fgh, cor2g_part2_dist_fj, cor2g_part2_select_fg0, cor2g_part2_select_fgh, cor2g_part2_select_fj`<br>`Cor2G/RefAndTransfer:CandidateProjection.toRefSel, transfer_part2_dist, transfer_part2_select`<br>`Cor2G/Statement:IsThm1DistConst`<br>`ThmS/Statement:SelAssumptions`<br>**M** `Cor2/Counterexamples:Cor2CE.ce1_full_assumptions, Cor2CE.ce2_full_assumptions, Cor2CE.gd_subGaussian, cand_betaMin_not_implied, cand_sparsity_not_implied`<br>`Cor2/LemmaR:CandGaussianResidual.toSelAssumptions, Cor2.full_to_cand_subGaussian`<br>`Cor2/NonVacuity:Cor2NV.subGaussian_gen, null_target_witness, omitted_predictor_witness`<br>`Cor2/Proof:Cor2.cor_many_dist_uncond, Cor2.cor_many_select_uncond, cor_many_dist, cor_many_select`<br>`ThmD/NonVacuity:nv_subGaussian` |
| `Assumptions/Basic:corrMat` | M 50 | 2 | **M, F, P** `Assumptions/Basic:NoNearCollinearity`<br>`Cor2G/DetFacts:CandidateProjection.corrMat_posDef`<br>`Cor2G/Part1/Defs:Cor2G.IsWhitenedBlock`<br>`Cor2G/Part1/DistInst:Cor2G.P1Inst.exists_nA, Cor2G.P1Inst.inputs_mkRed`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.floor_of`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.selResid_at`<br>`Cor2G/Part1/Tools:Cor2G.CorrPosDefHyp, Cor2G.condRows, Cor2G.condRows_eq, Cor2G.corrMat_transpose, Cor2G.corr_mulVec_condRows, Cor2G.corr_mulVec_uCond_zero, Cor2G.eq_wOf_of_supp, Cor2G.isWhitened_reindex, Cor2G.isWhitened_reindex', Cor2G.isWhitened_reindex_gen, Cor2G.lemE3_ii_consequences, Cor2G.lemE3_prob, Cor2G.prMt_mul_prN, Cor2G.prN, Cor2G.stackBlock_whitened, Cor2G.uBlock, Cor2G.uBlock_whitened, Cor2G.uCondBlock, Cor2G.uCondBlock_whitened, Cor2G.variance_wOf, Cor2G.whitened_left_inv`<br>`Cor2G/Statement:SmallSetFloorKappa`<br>`ThmD/Companion:NoNearCollinearityAt`<br>`ThmS/Statement:SmallSetFloor`<br>**M** `Cor2/Counterexamples:Cor2CE.ce1_lambda, Cor2CE.ce2_lambda, Cor2CE.lambdaMin_ge, Cor2CE.noNearCollinearity_of_floor`<br>`Cor2/LemmaR:Cor2.lambdaMin_corrMat_candProj`<br>`Cor2/NonVacuity:Cor2NV.corrMat_gen, Cor2NV.one_le_lambdaMin_gen`<br>`ThmD/NonVacuity:nv_corrMat, nv_one_le_lambdaMin`<br>**P** `Cor2G/Part1/Tools:Cor2G.scoreSum_orth_eq` |
| `Assumptions/Basic:NoNearCollinearity` | M 56 | 3 | **M, F, P** `Cor2G/CapPosterior:Cor2G.noNearCollinearity_red`<br>`Cor2G/Part1/Bridge:Cor2G.P1Bridge.P1DistInstantiation, Cor2G.P1Bridge.P1SelInstantiation, Cor2G.P1Bridge.cor2g_part1_dist_impl_of_inst, Cor2G.P1Bridge.cor2g_part1_select_impl_of_inst`<br>`Cor2G/Part1/DistInst:Cor2G.P1Inst.P1DistPostResidual, Cor2G.P1Inst.cor2g_part1_dist_of_residual, Cor2G.P1Inst.exists_nA`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.cor2g_part1_dist_uncond`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.P1SelResidInstantiation`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.cor2g_part1_select_uncond`<br>`Cor2G/Part2/Bridge:Cor2G.P2Bridge.cor2g_part2_dist_fg0_uncond, Cor2G.P2Bridge.cor2g_part2_dist_fgh_uncond, Cor2G.P2Bridge.cor2g_part2_dist_fj_uncond, Cor2G.P2Bridge.cor2g_part2_select_fg0_uncond, Cor2G.P2Bridge.cor2g_part2_select_fgh_uncond, Cor2G.P2Bridge.cor2g_part2_select_fj_uncond`<br>`Cor2G/Proof:cor2g_part1_dist, cor2g_part1_select, cor2g_part2_dist_fg0, cor2g_part2_dist_fgh, cor2g_part2_dist_fj, cor2g_part2_select_fg0, cor2g_part2_select_fgh, cor2g_part2_select_fj`<br>`Cor2G/RefAndTransfer:CandidateProjection.toRefSel, transfer_part2_dist, transfer_part2_select`<br>`Cor2G/Statement:IsThm1DistConst`<br>`ThmS/Statement:SelAssumptions`<br>**M** `Cor2/Counterexamples:Cor2CE.ce1_full_assumptions, Cor2CE.ce2_full_assumptions, Cor2CE.noNearCollinearity_of_floor, cand_betaMin_not_implied, cand_sparsity_not_implied`<br>`Cor2/LemmaR:CandGaussianResidual.toSelAssumptions, Cor2.full_to_cand_noNearCollinearity`<br>`Cor2/NonVacuity:Cor2NV.noNearCollinearity_gen, null_target_witness, omitted_predictor_witness`<br>`Cor2/Proof:Cor2.cor_many_dist_uncond, Cor2.cor_many_select_uncond, cor_many_dist, cor_many_select`<br>`ThmD/NonVacuity:nv_noNearCollinearity` |
| `Assumptions/Basic:TruthSeq.signal` | M 61 | 1 | **M, F, P** `Cor2G/Part1/Tools:Cor2G.lemE3_ii_events`<br>**M** `Cor2/Counterexamples:Cor2CE.ts_signal`<br>`Cor2/LemmaR:Cor2.full_to_cand_boundedSNR_at` |
| `Assumptions/Basic:BoundedSNR` | M 66 | 2 | **M, F, P** `Cor2G/CapPosterior:Cor2G.boundedSNR_red`<br>`Cor2G/Part1/Bridge:Cor2G.P1Bridge.P1DistInstantiation, Cor2G.P1Bridge.P1SelInstantiation, Cor2G.P1Bridge.cor2g_part1_dist_impl_of_inst, Cor2G.P1Bridge.cor2g_part1_select_impl_of_inst`<br>`Cor2G/Part1/DistInst:Cor2G.P1Inst.P1DistPostResidual, Cor2G.P1Inst.cor2g_part1_dist_of_residual, Cor2G.P1Inst.inputs_mkRed`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.cor2g_part1_dist_uncond`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.P1SelResidInstantiation`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.cor2g_part1_select_uncond, Cor2G.P1SelResid.selResid_at`<br>`Cor2G/Part1/Tools:Cor2G.lemE3_ii_consequences`<br>`Cor2G/Part2/Bridge:Cor2G.P2Bridge.cor2g_part2_dist_fg0_uncond, Cor2G.P2Bridge.cor2g_part2_dist_fgh_uncond, Cor2G.P2Bridge.cor2g_part2_dist_fj_uncond, Cor2G.P2Bridge.cor2g_part2_select_fg0_uncond, Cor2G.P2Bridge.cor2g_part2_select_fgh_uncond, Cor2G.P2Bridge.cor2g_part2_select_fj_uncond`<br>`Cor2G/Proof:cor2g_part1_dist, cor2g_part1_select, cor2g_part2_dist_fg0, cor2g_part2_dist_fgh, cor2g_part2_dist_fj, cor2g_part2_select_fg0, cor2g_part2_select_fgh, cor2g_part2_select_fj`<br>`Cor2G/RefAndTransfer:CandidateProjection.toRefSel, transfer_part2_dist, transfer_part2_select`<br>`Cor2G/Statement:IsThm1DistConst`<br>`Design/BR:sigVar_le`<br>`ThmS/Statement:SelAssumptions`<br>**M** `Cor2/Counterexamples:Cor2CE.ce1_full_assumptions, Cor2CE.ce2_full_assumptions, Cor2CE.gd_boundedSNR, cand_betaMin_not_implied, cand_sparsity_not_implied`<br>`Cor2/LemmaR:CandGaussianResidual.toSelAssumptions, Cor2.full_to_cand_boundedSNR`<br>`Cor2/NonVacuity:Cor2NV.boundedSNR_gen, boundedSNR_OV, null_target_witness, omitted_predictor_witness`<br>`Cor2/Proof:Cor2.cor_many_dist_uncond, Cor2.cor_many_dist_window_uncond, Cor2.cor_many_select_uncond, cor_many_dist, cor_many_dist_window, cor_many_select` |
| `Design/B1:colVar` | M 36 | 1 | **M, F, P** `Cor2G/Part1/Tools:Cor2G.lemE3_ii_consequences`<br>`Design/B1:dcol_sq_div, integral_zstd_sq, sratio, zstd`<br>`Design/LDes:Gam, Gam_diag, memLp_zstd, mem_E1D_of_E1, zstd_mul` |
| `Design/B1:colMean` | M 39 | 1 | **M, F, P** `Design/B1:integral_zstd_sq, zstd`<br>`Design/LDes:Gam, integral_zstd, memLp_zstd, zstd_mul` |
| `Design/B1:zstd` | M 42 | 2 | **M, F, P** `Design/B1:integral_zstd_sq, measurable_zstd`<br>`Design/LDes:integrable_zstd, integrable_zstd_mul, integral_zstd, integral_zstd_mul, memLp_zstd, wzs, wzs_sq, zstd_mul` |
| `Design/B1:measurable_zstd` | M 45 | 3 | **M, F, P** `Design/LDes:variance_wzs` |
| `Design/B1:integral_zstd_sq` | M 49 | 11 | **M, F, P** `Design/LDes:Gam_diag` |
| `Design/B1:sratio` | M 62 | 2 | **M, F, P** `Design/B1:E1x, dcol_sq_div`<br>`Design/LDes:mem_E1D_of_E1` |
| `Design/B1:E1x` | M 94 | 2 | **M, F, P** `Design/B1:E1D` |
| `Design/B1:E1D` | M 213 | 1 | **M, F, P** `Cor2G/Part1/Tools:Cor2G.lemE3_ii_consequences`<br>`Design/B1:B1b_pret, B1b_retained, dcol_ne_zero_of_E1`<br>`Design/BR:BR_C_floor`<br>`Design/LDes:mem_E1D_of_E1` |
| `Design/B1:dcol_sq_div` | M 215 | 2 | **M, F, P** `Design/B1:dcol_ne_zero_of_E1` |
| `Design/B1:ssd_const` | M 218 | 12 | **M, F, P** `Design/B1:B1b_retained` |
| `Design/B1:dcol_ne_zero_of_E1` | M 232 | 7 | **M, F, P** `Design/B1:B1b_retained`<br>`Design/BR:BR_C_floor` |
| `Design/B1:B1b_retained` | M 241 | 6 | **M, F, P** `Design/B1:B1b_pret` |
| `Design/B1:B1b_pret` | M 249 | 2 | **M, F, P** `Cor2G/Part1/Tools:Cor2G.lemE3_ii_consequences` |
| `Design/B1:muVec` | M 265 | 2 | **M, F, P** `Cor2G/Part1/DistInst:Cor2G.P1Inst.D10F, Cor2G.P1Inst.D4F, Cor2G.P1Inst.QF_sup, Cor2G.P1Inst.mu2F, Cor2G.P1Inst.muc_eq, Cor2G.P1Inst.rV, Cor2G.P1Inst.sy2F_eq, Cor2G.P1Inst.ycV_eq`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.insample_le`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.D10_of, Cor2G.P1SelResid.D6_of, Cor2G.P1SelResid.DelF, Cor2G.P1SelResid.RS_le_of, Cor2G.P1SelResid.sqrtV_of, Cor2G.P1SelResid.yc_le_of`<br>`Cor2G/Part1/Tools:Cor2G.lemE3_ii_consequences`<br>`Design/BR:BR_C_floor, BR_E, Xmat_mulVec_theta, muVec_eq_sigU, sum_muVec_sq` |
| `Design/B1:thetaVec` | M 269 | 1 | **M, F, P** `Cor2G/Part1/DistInst:Cor2G.P1Inst.D4F, Cor2G.P1Inst.muc_eq, Cor2G.P1Inst.th0, Cor2G.P1Inst.th2F`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.D6_of, Cor2G.P1SelResid.selResid_at, Cor2G.P1SelResid.th2j`<br>`Cor2G/Part1/Tools:Cor2G.lemE3_ii_consequences`<br>`Design/BR:BR_C_floor, Xmat_mulVec_theta` |
| `Design/B2:Cq` | M 33 | 1 | **M, F, P** `ThmS/Statement:nWindow`<br>**M** `Cor2/Proof:Cor2.cor_many_dist_window_uncond, cor_many_dist_window` |
| `Design/B2:cD` | M 173 | 1 | **M, F, P** `Design/B2:DG, DG_of_Edes, cD_mul_eq` |
| `Design/B2:FW` | M 177 | 2 | **M, F, P** `Cor2G/Part1/DistInst:Cor2G.P1Inst.D10F`<br>`Cor2G/Part1/Tools:Cor2G.lemE3_ii_consequences`<br>`Design/B2:DG, FW_of_Edes`<br>`Design/BR:BR_C_floor` |
| `Design/B2:cD_mul_eq` | M 180 | 3 | **M, F, P** `Design/B2:DG` |
| `Design/B2:DG` | M 187 | 13 | **M, F, P** `Cor2G/Part1/Dist:Cor2G.DesFacts`<br>`Cor2G/Part1/DistInst:Cor2G.P1Inst.inputs_mkRed`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.SelResid, Cor2G.P1SelInst.p1SelAtOfResid`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.selResid_at`<br>`Cor2G/Part1/Select:Cor2G.P1Sel.P1SelAt`<br>`Design/B2:DG_of_Edes` |
| `Design/B2:Xmat` | M 269 | 1 | **M, F, P** `Cor2G/DetFacts:Aof_eq_colSub, DS_eq_Dfac_colSub, QS_antitone, QS_eq_Qscore_colSub, mS_le_pow_mul`<br>`Cor2G/Part1/DistInst:Cor2G.P1Inst.D10F, Cor2G.P1Inst.D4F, Cor2G.P1Inst.DdF, Cor2G.P1Inst.DdF_le_pow, Cor2G.P1Inst.DdF_ratio, Cor2G.P1Inst.N3F, Cor2G.P1Inst.PeF, Cor2G.P1Inst.PeF_empty, Cor2G.P1Inst.QF, Cor2G.P1Inst.QF_decomp, Cor2G.P1Inst.QF_mono, Cor2G.P1Inst.QF_sup, Cor2G.P1Inst.chi2F, Cor2G.P1Inst.eMeF, Cor2G.P1Inst.eMeF_le, Cor2G.P1Inst.eMeF_nonneg, Cor2G.P1Inst.muc_eq, Cor2G.P1Inst.penQ, Cor2G.P1Inst.rV`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.colSub_Xmat`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.D1Q_of, Cor2G.P1SelInst.D5_of, Cor2G.P1SelInst.PS, Cor2G.P1SelInst.VSr_nonneg, Cor2G.P1SelInst.p1SelAtOfResid, Cor2G.P1SelInst.resid_dot`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.D10_of, Cor2G.P1SelResid.D6_of, Cor2G.P1SelResid.DelF, Cor2G.P1SelResid.NSF, Cor2G.P1SelResid.RS_le_of, Cor2G.P1SelResid.RSr_eq, Cor2G.P1SelResid.VSr_eq, Cor2G.P1SelResid.gramE2_of, Cor2G.P1SelResid.selResid_at, Cor2G.P1SelResid.sqrtV_of`<br>`Cor2G/Part1/Tools:Cor2G.X_eq_blockB_mul, Cor2G.blockB_eq_X, Cor2G.lemE3_ii_consequences, Cor2G.lemPR, Cor2G.lemPR_full, Cor2G.zeta_sub_mean`<br>`Design/B2:DG_of_Edes, FW_of_Edes, gram_floor, gram_floor_one`<br>`Design/BR:BR_C_floor, Xmat_mulVec_theta` |
| `Design/B2:zrow` | M 273 | 2 | **M, F, P** `Cor2G/Part1/SelResid:Cor2G.P1SelResid.gramE2_of`<br>`Cor2G/Part1/Tools:Cor2G.lemE3_ii_events`<br>`Design/B2:E2, gram_floor_one, zrow_sub_mean` |
| `Design/B2:supSize` | M 277 | 1 | **M, F, P** `Cor2G/Part1/SelResid:Cor2G.P1SelResid.gramE2_of`<br>`Cor2G/Part1/Tools:Cor2G.lemE3_ii_consequences, Cor2G.lemE3_ii_events`<br>`Design/B2:E2, gram_floor_one`<br>`Design/BR:BR_C_floor` |
| `Design/B2:E1` | M 281 | 2 | **M, F, P** `Cor2G/Part1/SelInst:Cor2G.P1SelInst.SelResid, Cor2G.P1SelInst.p1SelAtOfResid`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.selResid_at`<br>`Cor2G/Part1/Select:Cor2G.P1Sel.P1SelAt`<br>`Cor2G/Part1/Tools:Cor2G.lemE3_ii, Cor2G.lemE3_ii_events`<br>`Cor2G/Part2/FGStepRep:Cor2G.FGS.tail_bound`<br>`Design/B2:Edes, gram_floor, gram_floor_one`<br>`Design/LDes:mem_E1D_of_E1` |
| `Design/B2:E2` | M 287 | 4 | **M, F, P** `Cor2G/Part1/Tools:Cor2G.lemE3_ii, Cor2G.lemE3_ii_events`<br>`Cor2G/Part2/FGStepRep:Cor2G.FGS.tail_bound`<br>`Design/B2:Edes, gram_floor, gram_floor_one` |
| `Design/B2:Edes` | M 293 | 2 | **M, F, P** `Cor2G/Part1/Tools:Cor2G.lemE3_ii_consequences`<br>`Design/B2:DG_of_Edes, FW_of_Edes`<br>`Design/BR:EdesPlus` |
| `Design/B2:pad_quad` | M 296 | 9 | **M, F, P** `Cor2G/Part1/SelInst:Cor2G.P1SelInst.floor_of`<br>`Cor2G/Part1/Tools:Cor2G.variance_wOf`<br>`Design/B2:rayleigh_supp` |
| `Design/B2:rayleigh_supp` | M 307 | 18 | **M, F, P** `Design/B2:gram_floor_one` |
| `Design/B2:zrow_sub_mean` | M 327 | 9 | **M, F, P** `Cor2G/Part1/SelResid:Cor2G.P1SelResid.gramE2_of`<br>`Design/B2:gram_floor_one` |
| `Design/B2:gram_floor_one` | M 342 | 93 | **M, F, P** `Design/B2:gram_floor` |
| `Design/B2:gram_floor` | M 439 | 8 | **M, F, P** `Design/B2:FW_of_Edes` |
| `Design/B2:c2` | M 645 | 1 | **M, F, P** `Cor2G/Part1/Dist:Cor2G.P1Par.exists_nI`<br>**P** `Cor2G/Part1/P1BThresholds:Cor2G.P1B.P1BPar.ev_CondI` |
| `Design/B2:FW_of_Edes` | M 783 | 9 | **M, F, P** `Cor2G/Part1/Tools:Cor2G.lemE3_ii_consequences`<br>`Design/B2:DG_of_Edes` |
| `Design/B2:DG_of_Edes` | M 795 | 9 | **M, F, P** `Cor2G/Part1/Tools:Cor2G.lemE3_ii_consequences` |
| `Design/BR:sigU` | M 37 | 1 | **M, F, P** `Cor2G/Part1/Tools:Cor2G.lemE3_ii_events`<br>`Design/BR:E0, muVec_eq_sigU, sum_muVec_sq` |
| `Design/BR:E0` | M 41 | 2 | **M, F, P** `Cor2G/Part1/Tools:Cor2G.lemE3_ii, Cor2G.lemE3_ii_events`<br>`Design/BR:BR_E, EdesPlus` |
| `Design/BR:muVec_eq_sigU` | M 45 | 9 | **M, F, P** `Design/BR:sum_muVec_sq` |
| `Design/BR:sum_muVec_sq` | M 56 | 3 | **M, F, P** `Design/BR:BR_E` |
| `Design/BR:BR_E` | M 62 | 13 | **M, F, P** `Cor2G/Part1/Tools:Cor2G.lemE3_ii_consequences` |
| `Design/BR:sigVar` | M 311 | 1 | **M, F, P** `Cor2G/Part1/Tools:Cor2G.lemE3_ii, Cor2G.lemE3_ii_events`<br>`Design/BR:EdesPlus, sigVar_le` |
| `Design/BR:EdesPlus` | M 314 | 2 | **M, F, P** `Cor2G/Part1/Tools:Cor2G.lemE3_ii_consequences, Cor2G.lemE3_subset_EdesPlus` |
| `Design/BR:sigVar_le` | M 331 | 10 | **M, F, P** `Cor2G/Part1/Tools:Cor2G.lemE3_ii_consequences` |
| `Design/LDes:Gam` | M 24 | 3 | **M, F, P** `Cor2G/Part1/Tools:Cor2G.variance_zeta`<br>`Design/LDes:Gam_diag, Gam_eq, Gam_posSemidef, Gam_symm, integral_wzs_sq, integral_zstd_mul, variance_wzs` |
| `Design/LDes:wzs` | M 29 | 1 | **M, F, P** `Cor2G/Part1/Tools:Cor2G.unit_dir_lemB_hyps`<br>`Design/LDes:integrable_wzs, integrable_wzs_sq, integral_wzs, integral_wzs_sq, variance_wzs, wzs_sq`<br>**F** `Design/LDes:wzs_eq` |
| `Design/LDes:memLp_zstd` | M 33 | 6 | **M, F, P** `Design/LDes:integrable_zstd, integrable_zstd_mul` |
| `Design/LDes:integrable_coord` | M 40 | 3 | **M, F, P** `Design/LDes:integral_zstd` |
| `Design/LDes:integral_zstd` | M 44 | 5 | **M, F, P** `Design/LDes:integral_wzs` |
| `Design/LDes:zstd_mul` | M 50 | 5 | **M, F, P** `Design/LDes:integral_zstd_mul` |
| `Design/LDes:integral_zstd_mul` | M 56 | 4 | **M, F, P** `Design/LDes:Gam_diag, integral_wzs_sq` |
| `Design/LDes:Gam_diag` | M 61 | 4 | **M, F, P** `Cor2G/Part1/Tools:Cor2G.variance_zeta` |
| `Design/LDes:Gam_symm` | M 66 | 2 | **M, F, P** `Design/LDes:Gam_posSemidef` |
| `Design/LDes:integrable_zstd_mul` | M 69 | 3 | **M, F, P** `Design/LDes:integrable_wzs_sq, integral_wzs_sq` |
| `Design/LDes:integrable_zstd` | M 73 | 2 | **M, F, P** `Design/LDes:integrable_wzs, integral_wzs` |
| `Design/LDes:integral_wzs` | M 76 | 6 | **M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.dH_sq_le_window`<br>`Design/LDes:variance_wzs` |
| `Design/LDes:wzs_sq` | M 83 | 5 | **M, F, P** `Design/LDes:integrable_wzs_sq, integral_wzs_sq` |
| `Design/LDes:integral_wzs_sq` | M 89 | 10 | **M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.dH_sq_le_window`<br>`Cor2G/Part1/Tools:Cor2G.unit_dir_lemB_hyps`<br>`Design/LDes:Gam_posSemidef, variance_wzs` |
| `Design/LDes:Gam_posSemidef` | M 101 | 8 | **M, F, P** `Cor2G/Part1/Tools:Cor2G.lemE3_ii_consequences` |
| `Design/LDes:variance_wzs` | M 110 | 5 | **M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.dH_sq_le_window`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.floor_of`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.gramE2_of`<br>`Cor2G/Part1/Tools:Cor2G.lemE3_ii_events, Cor2G.unit_dir_lemB_hyps, Cor2G.variance_wOf, Cor2G.variance_zeta` |
| `Design/LDes:integrable_wzs` | M 147 | 3 | **M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.dH_sq_le_window` |
| `Design/LDes:integrable_wzs_sq` | M 151 | 5 | **M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.dH_sq_le_window` |
| `Design/LDes:Gam_eq` | M 611 | 1 | **M, F, P** `Cor2G/Part1/SelInst:Cor2G.P1SelInst.floor_of`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.gramE2_of`<br>`Cor2G/Part1/Tools:Cor2G.lemE3_ii_consequences, Cor2G.lemE3_ii_events, Cor2G.variance_wOf` |
| `Design/LDes:mem_E1D_of_E1` | M 642 | 10 | **M, F, P** `Cor2G/Part1/Tools:Cor2G.lemE3_ii_consequences` |
| `Dist/Dist1/Meas:D1.meas_xcol` | M 24 | 2 | **M** `Dist/Dist1/Meas:D1.meas_Xstd, D1.meas_dcol, D1.meas_isConstVec, D1.meas_xbar` |
| `Dist/Dist1/Meas:D1.meas_yraw` | M 27 | 2 | **M** `Dist/Dist1/Meas:D1.meas_sy, D1.meas_ybar, D1.meas_ystd`<br>`ThmS/Integrate:TS.PD.meas_exceptional` |
| `Dist/Dist1/Meas:D1.meas_xbar` | M 30 | 3 | **M** `Dist/Dist1/Meas:D1.meas_Xstd, D1.meas_dcol` |
| `Dist/Dist1/Meas:D1.meas_ybar` | M 34 | 3 | **M** `Dist/Dist1/Meas:D1.meas_sy, D1.meas_ystd` |
| `Dist/Dist1/Meas:D1.meas_dcol` | M 38 | 5 | **M** `Dist/Dist1/Meas:D1.meas_Xstd` |
| `Dist/Dist1/Meas:D1.meas_sy` | M 44 | 5 | **M** `Dist/Dist1/Meas:D1.meas_ystd` |
| `Dist/Dist1/Meas:D1.meas_Xstd` | M 50 | 3 | **M** `Dist/Dist1/Meas:D1.meas_XSθ, D1.meas_gram` |
| `Dist/Dist1/Meas:D1.meas_ystd` | M 54 | 3 | **M** `Dist/Dist1/Meas:D1.meas_lik` |
| `Dist/Dist1/Meas:D1.meas_isConstVec` | M 58 | 5 | **M** `Dist/Dist1/Meas:D1.meas_mem_Omega, D1.meas_pret` |
| `Dist/Dist1/Meas:D1.meas_pret` | M 64 | 11 | **M** `Dist/Dist1/Meas:D1.meas_mem_Omega, D1.meas_modelPrior`<br>`ThmS/Integrate:TS.PD.meas_exceptional` |
| `Dist/Dist1/Meas:D1.meas_mem_Omega` | M 76 | 19 | **M** `Dist/Dist1/Meas:D1.meas_postNum` |
| `Dist/Dist1/Meas:D1.meas_det` | M 96 | 7 | **M** `Dist/Dist1/Meas:D1.meas_slabDens` |
| `Dist/Dist1/Meas:D1.meas_XSθ` | M 110 | 7 | **M** `Dist/Dist1/Meas:D1.meas_lik` |
| `Dist/Dist1/Meas:D1.meas_gram` | M 118 | 4 | **M** `Dist/Dist1/Meas:D1.meas_gram1` |
| `Dist/Dist1/Meas:D1.meas_gram1` | M 123 | 5 | **M** `Dist/Dist1/Meas:D1.meas_slabDens` |
| `Dist/Dist1/Meas:D1.meas_modelPrior` | M 129 | 3 | **M** `Dist/Dist1/Meas:D1.meas_joint` |
| `Dist/Dist1/Meas:D1.meas_slabDens` | M 133 | 29 | **M** `Dist/Dist1/Meas:D1.meas_joint` |
| `Dist/Dist1/Meas:D1.meas_igDens` | M 163 | 7 | **M** `Dist/Dist1/Meas:D1.meas_joint` |
| `Dist/Dist1/Meas:D1.meas_lik` | M 171 | 19 | **M** `Dist/Dist1/Meas:D1.meas_joint` |
| `Dist/Dist1/Meas:D1.meas_joint` | M 191 | 8 | **M** `Dist/Dist1/Meas:D1.meas_postNum` |
| `Dist/Dist1/Meas:D1.meas_postNum` | M 203 | 22 | **M** `ThmS/Integrate:TS.PD.meas_postProb_model` |
| `Dist/LemmaX/GaussDens:LX.stdGaussPi_eq_withDensity` | M 15 | 37 | **M, F, P** `Cor2G/Part2/FGStepRep:Cor2G.FGS.gauss_shift_le, Cor2G.FGS.refLaw_eq` |
| `Dist/LemmaX/GaussDens:LX.prod_gaussPDF` | M 53 | 21 | **M, F, P** `Cor2G/Part2/FGStepRep:Cor2G.FGS.gauss_shift_le, Cor2G.FGS.refLaw_eq` |
| `Dist/LemmaX/ModelMass:LX.modelMass` | M 22 | 2 | **T3** `Dist/LemmaX/CondLaw:LX.postNum_eq_sum`<br>`ThmM/PartI:ThmM.postProb_hellinger_le_split`<br>`ThmM/PostP:ThmM.postProb_slice_hellinger_le` |
| `Dist/LemmaX/ModelMass:LX.postNum_eq_sum` | M 25 | 2 | **T3** `ThmM/PartI:ThmM.postProb_hellinger_le_split`<br>`ThmM/PostP:ThmM.postProb_slice_hellinger_le` |
| `Hellinger/Basic:phi` | M 19 | 1 | **M, F, P, T3** `Hellinger/Basic:hellinger`<br>`Hellinger/Reduction:hellAff, hellAff_mem_Icc, lintegral_aff_eq, lintegral_sqrt_phi_mul, measurable_phi_comp, phi_eq, phi_of_nonpos, sqrt_phi_mul_phi`<br>**M, F, P** `Cor2G/RefAndTransfer:measurable_dHH, measurable_phi_param`<br>`Scale/Hellinger:hellinger_affine, phi_affine`<br>**F, T3** `Hellinger/Reduction:phi_nonneg`<br>**T3** `ThmM/PopM0:ThmM.continuous_phi, ThmM.integrable_logScore, ThmM.law_ident, ThmM.logScore_eq, ThmM.log_phi, ThmM.phi_at_mean, ThmM.phi_inj`<br>`ThmM/Statement:IsUniqueLogScoreMax, expectedLogScore, gaussLinearLaw` |
| `Hellinger/Basic:hellinger` | M 22 | 4 | **M, F, P, T3** `Hellinger/Reduction:hellinger_eq, hellinger_sq`<br>**M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.dH_le_one', Cor2G.P1PostResid.dH_sq_le_window`<br>`Cor2G/RefAndTransfer:dHH, measurable_dHH`<br>`Hellinger/Basic:dH`<br>`Scale/Hellinger:hellinger_affine`<br>**T3** `Hellinger/Reduction:hellinger_sq_le`<br>`ThmM/PostP:ThmM.draw_hell_sq_le, ThmM.lemma_H, ThmM.postProb_slice_hellinger_le`<br>`ThmM/Statement:dH_mis` |
| `Hellinger/Basic:dH` | M 28 | 2 | **M, F, P** `Cor2G/Part1/Bridge:Cor2G.P1Bridge.P1DistInstantiation, Cor2G.P1Bridge.cor2g_part1_dist_impl_of_inst`<br>`Cor2G/Part1/Dist:Cor2G.RedSetting`<br>`Cor2G/Part1/DistInst:Cor2G.P1Inst.P1DistPostResidual, Cor2G.P1Inst.cor2g_part1_dist_of_residual, Cor2G.P1Inst.mkRed`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.cor2g_part1_dist_uncond, Cor2G.P1PostResid.dH_le_dHdF, Cor2G.P1PostResid.dH_le_one', Cor2G.P1PostResid.dH_nonneg', Cor2G.P1PostResid.dH_sq_le_window, Cor2G.P1PostResid.domination`<br>`Cor2G/Part2/Bridge:Cor2G.P2Bridge.cor2g_part2_dist_fg0_uncond, Cor2G.P2Bridge.cor2g_part2_dist_fgh_uncond, Cor2G.P2Bridge.cor2g_part2_dist_fj_uncond`<br>`Cor2G/Proof:cor2g_part1_dist, cor2g_part2_dist_fg0, cor2g_part2_dist_fgh, cor2g_part2_dist_fj`<br>`Cor2G/RefAndTransfer:Psi1_event, Psi1_gramHn, dHH_gramHn, transfer_part2_dist`<br>`Cor2G/Statement:IsThm1DistConst`<br>`Scale/Hellinger:dH_affine`<br>**M** `Cor2/Proof:Cor2.cor_many_dist_uncond, Cor2.cor_many_dist_window_uncond, cor_many_dist, cor_many_dist_window` |
| `Hellinger/Basic:epsN` | M 32 | 1 | **M, F, P** `Cor2G/Part1/Bridge:Cor2G.P1Bridge.P1DistInstantiation, Cor2G.P1Bridge.cor2g_part1_dist_impl_of_inst`<br>`Cor2G/Part1/Dist:Cor2G.cor2g_part1_dist_reduced`<br>`Cor2G/Part1/DistInst:Cor2G.P1Inst.P1DistPostResidual, Cor2G.P1Inst.cor2g_part1_dist_of_residual`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.cor2g_part1_dist_uncond, Cor2G.P1PostResid.domination`<br>`Cor2G/Part2/Bridge:Cor2G.P2Bridge.cor2g_part2_dist_fg0_uncond, Cor2G.P2Bridge.cor2g_part2_dist_fgh_uncond, Cor2G.P2Bridge.cor2g_part2_dist_fj_uncond`<br>`Cor2G/Proof:cor2g_part1_dist, cor2g_part2_dist_fg0, cor2g_part2_dist_fgh, cor2g_part2_dist_fj`<br>`Cor2G/RefAndTransfer:Psi1, Psi1_event, Psi1_gramHn, measurable_Psi1, transfer_part2_dist`<br>`Cor2G/Statement:IsThm1DistConst`<br>**M** `Cor2/Proof:Cor2.cor_many_dist_uncond, Cor2.cor_many_dist_window_uncond, cor_many_dist, cor_many_dist_window` |
| `Hellinger/FitCent:centMean` | M 19 | 1 | **M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.dH_sq_le_window, Cor2G.P1PostResid.insample_le`<br>`Hellinger/Reduction:fitCent_eq` |
| `Hellinger/FitCent:fitCent` | M 22 | 1 | **M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.insample_le`<br>`Hellinger/Reduction:fitCent_eq` |
| `Hellinger/Reduction:phi_eq` | M 27 | 5 | **M, F, P, T3** `Hellinger/Reduction:sqrt_phi_mul_phi`<br>**M, F, P** `Scale/Hellinger:phi_affine`<br>**T3** `ThmM/PopM0:ThmM.continuous_phi, ThmM.log_phi, ThmM.phi_at_mean, ThmM.phi_inj` |
| `Hellinger/Reduction:phi_of_nonpos` | M 33 | 4 | **M, F, P, T3** `Hellinger/Reduction:hellAff_mem_Icc`<br>**M, F, P** `Scale/Hellinger:phi_affine` |
| `Hellinger/Reduction:sqrt_phi_mul_phi` | M 39 | 45 | **M, F, P, T3** `Hellinger/Reduction:lintegral_sqrt_phi_mul` |
| `Hellinger/Reduction:affA` | M 86 | 1 | **M, F, P, T3** `Hellinger/Reduction:affA_le_one, affA_pos, hellAff_eq_integral, hellAff_mem_Icc, lintegral_aff_eq, lintegral_sqrt_phi_mul, pointwise_bound`<br>**M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.dH_sq_le_window`<br>**T3** `Hellinger/Reduction:hellinger_sq_le` |
| `Hellinger/Reduction:affB` | M 89 | 1 | **M, F, P, T3** `Hellinger/Reduction:affB_le_one, affB_pos, hellAff_eq_integral, hellAff_mem_Icc, lintegral_aff_eq, lintegral_sqrt_phi_mul, pointwise_bound`<br>**M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.dH_sq_le_window`<br>**T3** `Hellinger/Reduction:hellinger_sq_le` |
| `Hellinger/Reduction:two_sqrt_le` | M 91 | 3 | **M, F, P, T3** `Hellinger/Reduction:affA_le_one, pointwise_bound` |
| `Hellinger/Reduction:affA_pos` | M 95 | 4 | **M, F, P, T3** `Hellinger/Reduction:hellAff_eq_integral, hellAff_mem_Icc, lintegral_sqrt_phi_mul, pointwise_bound`<br>**M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.dH_sq_le_window`<br>**T3** `Hellinger/Reduction:hellinger_sq_le` |
| `Hellinger/Reduction:affA_le_one` | M 100 | 5 | **M, F, P, T3** `Hellinger/Reduction:hellAff_mem_Icc, pointwise_bound`<br>**M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.dH_sq_le_window`<br>**T3** `Hellinger/Reduction:hellinger_sq_le` |
| `Hellinger/Reduction:affB_pos` | M 106 | 1 | **M, F, P, T3** `Hellinger/Reduction:hellAff_eq_integral, hellAff_mem_Icc, lintegral_sqrt_phi_mul, pointwise_bound`<br>**M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.dH_sq_le_window`<br>**T3** `Hellinger/Reduction:hellinger_sq_le` |
| `Hellinger/Reduction:affB_le_one` | M 108 | 6 | **M, F, P, T3** `Hellinger/Reduction:hellAff_mem_Icc, pointwise_bound`<br>**M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.dH_sq_le_window`<br>**T3** `Hellinger/Reduction:hellinger_sq_le` |
| `Hellinger/Reduction:lintegral_sqrt_phi_mul` | M 116 | 19 | **M, F, P, T3** `Hellinger/Reduction:lintegral_aff_eq` |
| `Hellinger/Reduction:pointwise_bound` | M 137 | 36 | **M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.dH_sq_le_window`<br>**T3** `Hellinger/Reduction:hellinger_sq_le` |
| `Hellinger/Reduction:measurable_phi_comp` | M 179 | 6 | **M, F, P, T3** `Hellinger/Reduction:lintegral_aff_eq`<br>**T3** `ThmM/PopM0:ThmM.law_ident` |
| `Hellinger/Reduction:hellAff` | M 187 | 4 | **M, F, P, T3** `Hellinger/Reduction:hellAff_eq_integral, hellAff_mem_Icc, hellinger_eq, hellinger_sq` |
| `Hellinger/Reduction:hellinger_eq` | M 192 | 3 | **M, F, P, T3** `Hellinger/Reduction:hellinger_sq` |
| `Hellinger/Reduction:lintegral_aff_eq` | M 197 | 12 | **M, F, P, T3** `Hellinger/Reduction:hellAff_eq_integral, hellAff_mem_Icc` |
| `Hellinger/Reduction:hellAff_eq_integral` | M 210 | 9 | **M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.dH_sq_le_window`<br>**T3** `Hellinger/Reduction:hellinger_sq_le` |
| `Hellinger/Reduction:hellAff_mem_Icc` | M 221 | 22 | **M, F, P, T3** `Hellinger/Reduction:hellinger_sq` |
| `Hellinger/Reduction:hellinger_sq` | M 244 | 4 | **M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.dH_sq_le_window`<br>**T3** `Hellinger/Reduction:hellinger_sq_le` |
| `Hellinger/Reduction:integrable_of_unit_bound` | M 249 | 5 | **M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.dH_sq_le_window`<br>**T3** `Hellinger/Reduction:hellinger_sq_le`<br>`ThmM/PostP:ThmM.lemma_H` |
| `Hellinger/Reduction:hellinger_sq_le` | M 258 | 24 | **T3** `ThmM/PostP:ThmM.lemma_H` |
| `Hellinger/Reduction:fitCent_eq` | M 288 | 9 | **M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.insample_le` |
| `Hellinger/Reduction:ybar_model` | M 313 | 12 | **M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.dH_sq_le_window` |
| `Hellinger/Reduction:measurable_fittedMean` | M 367 | 4 | **T3** `ThmM/PostP:ThmM.draw_hell_sq_le` |
| `Hellinger/Reduction:measurable_trueMean` | M 372 | 3 | **M, F, P** `Cor2G/RefAndTransfer:measurable_dHH`<br>**M** `Cor2/LemmaR:Cor2.measurable_candRes, Cor2.measurable_rowMap` |
| `LinAlg/LambdaMin:lambdaMin` | M 18 | 2 | **M, F, P, T3** `LinAlg/LambdaMinEig:lambdaMin_eq_min_eigenvalues, le_lambdaMin_iff`<br>**M, F, P** `Assumptions/Basic:NoNearCollinearity`<br>`Cor2G/DetFacts:D10, D1_lower, D1_lower_loewner, D2_det_ratio_ge, D5_lower, D5_upper`<br>`Cor2G/Part1/DistInst:Cor2G.P1Inst.D10F, Cor2G.P1Inst.exists_nA, Cor2G.P1Inst.inputs_mkRed`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.D1Q_of, Cor2G.P1SelInst.D5_of, Cor2G.P1SelInst.SelResid`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.D10_of, Cor2G.P1SelResid.D6_of, Cor2G.P1SelResid.selResid_at`<br>`Cor2G/Part1/Select:Cor2G.P1Sel.Flam, Cor2G.P1Sel.Flam_S0, Cor2G.P1Sel.Flam_union, Cor2G.P1Sel.P1SelAt, Cor2G.P1Sel.U2`<br>`Cor2G/Part1/Tools:Cor2G.lemE3_ii_consequences`<br>`Cor2G/Part2/Defs:Cor2G.FamilyFG`<br>`Cor2G/Part2/FGReductions:Cor2G.fg0_implies_fg, Cor2G.fgh_implies_fg, Cor2G.lambdaMin_ge_two, Cor2G.lambdaMin_one_ge`<br>`Cor2G/Part2/FGStepRep:Cor2G.FGS.box_of_good, Cor2G.FGS.le_rayleigh_of_le_lambdaMin, Cor2G.FGS.tail_bound`<br>`Cor2G/Statement:SmallSetFloorKappa`<br>`Design/B2:DG_of_Edes, FW, FW_of_Edes, gram_floor, gram_floor_one, rayleigh_supp`<br>`LinAlg/SpectralCore:Msmooth_ge_proj_of_lambdaMin`<br>`LinAlg/SpectralDet:Dfac_ratio_ge_lambdaMin, gapSupp_of_lambdaMin`<br>`ThmD/Companion:NoNearCollinearityAt`<br>`ThmS/Statement:SmallSetFloor`<br>**M** `Cor2/Counterexamples:Cor2CE.ce1_lambda, Cor2CE.ce2_lambda, Cor2CE.lambdaMin_ge, Cor2CE.noNearCollinearity_of_floor`<br>`Cor2/LemmaR:Cor2.lambdaMin_corrMat_candProj, Cor2.lambdaMin_submatrix_equiv`<br>`Cor2/NonVacuity:Cor2NV.one_le_lambdaMin_gen`<br>`ThmD/NonVacuity:nv_one_le_lambdaMin`<br>**T3** `ThmM/LimitsF2:ThmM.eventually_quad_ge, ThmM.le_lambdaMin_of_quad, ThmM.lemma_F2_a, ThmM.quad_ge_of_near`<br>`ThmM/PartI:ThmM.gN, ThmM.gram_quad_of_univ, ThmM.tendsto_spread`<br>`ThmM/PartII:ThmM.postModel_le_exp`<br>`ThmM/PartIII:ThmM.rssRaw_gain_le, ThmM.tendsto_postModel_zero_of_ssuperset`<br>`ThmM/PopM0:ThmM.lambdaMin_popCorrX_pos, ThmM.lambdaMin_popCorrX_pos_of_A8a, ThmM.lambdaMin_popCovX_pos, ThmM.lambdaMin_popCovX_pos_of_A8a, ThmM.lambdaMin_popGamma_pos, ThmM.lambdaMin_pos_of_posDef`<br>`ThmM/PostP:ThmM.gram_quad_of_le_lambdaMin`<br>`ThmM/ScoreF1:ThmM.gram_rayleigh, ThmM.lemma_F1_i, ThmM.lemma_F1_ii, ThmM.lemma_F1_ii_lower, ThmM.lemma_F1_iii` |
| `LinAlg/LambdaMinEig:dot_self_pos'` | M 22 | 4 | **M, F, P, T3** `LinAlg/LambdaMinEig:lambdaMin_eq_min_eigenvalues, le_eigenvalue_of_rayleigh`<br>**T3** `ThmM/LimitsF2:ThmM.le_lambdaMin_of_quad` |
| `LinAlg/LambdaMinEig:exists_eigenvector` | M 28 | 10 | **M, F, P, T3** `LinAlg/LambdaMinEig:rayleigh_eigenvalue` |
| `LinAlg/LambdaMinEig:rayleigh_eigenvalue` | M 39 | 4 | **M, F, P, T3** `LinAlg/LambdaMinEig:lambdaMin_eq_min_eigenvalues, le_eigenvalue_of_rayleigh` |
| `LinAlg/LambdaMinEig:le_eigenvalue_of_rayleigh` | M 45 | 6 | **M, F, P, T3** `LinAlg/LambdaMinEig:le_lambdaMin_iff`<br>**T3** `ThmM/ScoreF1:ThmM.lemma_F1_ii_lower` |
| `LinAlg/LambdaMinEig:rayleigh_ge_of_eigenvalues` | M 53 | 29 | **M, F, P, T3** `LinAlg/LambdaMinEig:lambdaMin_eq_min_eigenvalues, le_lambdaMin_iff` |
| `LinAlg/LambdaMinEig:lambdaMin_eq_min_eigenvalues` | M 84 | 20 | **M, F, P, T3** `LinAlg/LambdaMinEig:le_lambdaMin_iff`<br>**T3** `ThmM/PopM0:ThmM.lambdaMin_pos_of_posDef` |
| `LinAlg/LambdaMinEig:le_lambdaMin_iff` | M 106 | 10 | **M, F, P** `Cor2G/DetFacts:D10, D1_lower`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.floor_of`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.D6_of`<br>`Design/B2:gram_floor_one, rayleigh_supp`<br>`LinAlg/SpectralCore:Msmooth_ge_proj_of_lambdaMin`<br>`LinAlg/SpectralDet:gapSupp_of_lambdaMin`<br>**M** `Cor2/Counterexamples:Cor2CE.lambdaMin_ge`<br>`Cor2/NonVacuity:Cor2NV.one_le_lambdaMin_gen`<br>`ThmD/NonVacuity:nv_one_le_lambdaMin`<br>**T3** `ThmM/LimitsF2:ThmM.quad_ge_of_near`<br>`ThmM/PartI:ThmM.gram_quad_of_univ`<br>`ThmM/PartIII:ThmM.rssRaw_gain_le`<br>`ThmM/PostP:ThmM.gram_quad_of_le_lambdaMin`<br>`ThmM/ScoreF1:ThmM.gram_rayleigh, ThmM.lemma_F1_i` |
| `LinAlg/Proj:colSub` | M 26 | 1 | **M, F, P** `Cor2G/DetFacts:Aof_eq_colSub, D10, D1_lower, D1_lower_loewner, D1_lower_of_gram, D1_upper, D1_upper_loewner, D2_det_ratio_ge, D2_det_ratio_le, D5_lower, D5_upper, D5_upper_of_gram, DS_eq_Dfac_colSub, QS_eq_Qscore_colSub, colProj_colSub_mulVec_of_subset, colSub_mulVec_eq_pad, gram_floor_of_gapSupp, proj_nested_pyth`<br>`Cor2G/Part1/DistInst:Cor2G.P1Inst.D10F, Cor2G.P1Inst.D4F, Cor2G.P1Inst.DdF, Cor2G.P1Inst.DdF_le_pow, Cor2G.P1Inst.Msmooth_emptyCols, Cor2G.P1Inst.N3F, Cor2G.P1Inst.PeF, Cor2G.P1Inst.PeF_empty, Cor2G.P1Inst.QF, Cor2G.P1Inst.QF_decomp, Cor2G.P1Inst.QF_sup, Cor2G.P1Inst.chi2F, Cor2G.P1Inst.eMeF, Cor2G.P1Inst.eMeF_nonneg, Cor2G.P1Inst.muc_eq, Cor2G.P1Inst.penQ, Cor2G.P1Inst.rV`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.colSub_Xmat`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.D1Q_of, Cor2G.P1SelInst.D5_of, Cor2G.P1SelInst.PS, Cor2G.P1SelInst.VSr_nonneg, Cor2G.P1SelInst.resid_dot`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.D10_of, Cor2G.P1SelResid.D6_of, Cor2G.P1SelResid.DelF, Cor2G.P1SelResid.NSF, Cor2G.P1SelResid.RS_le_of, Cor2G.P1SelResid.RSr_eq, Cor2G.P1SelResid.VSr_eq, Cor2G.P1SelResid.gramE2_of, Cor2G.P1SelResid.selResid_at, Cor2G.P1SelResid.sqrtV_of`<br>`Cor2G/Part1/Tools:Cor2G.X_eq_blockB_mul, Cor2G.blockB_eq_X, Cor2G.lemE3_ii_consequences, Cor2G.lemPR, Cor2G.lemPR_full`<br>`Design/B2:DG, DG_of_Edes, FW, gram_floor, gram_floor_one`<br>`LinAlg/SpectralCore:QcScore_antitone_cols, Qscore_antitone_cols, colSub_eq_submatrix`<br>`LinAlg/SpectralDet:Dfac_ge_of_subset, Dfac_le_of_subset, Dfac_ratio_ge, Dfac_ratio_ge', Dfac_ratio_ge_lambdaMin, Dfac_ratio_le, Dset_insert_ge, Dset_insert_le, gapSupp_of_lambdaMin, gap_step, gram_colSub, gram_colSub_insert` |
| `LinAlg/Proj:exists_proj` | M 28 | 34 | **M, F, P, T3** `LinAlg/Proj:colProj, colProj_dot_symm, colProj_mulVec_mem, colProj_orth` |
| `LinAlg/Proj:colProj` | M 64 | 1 | **M, F, P, T3** `LinAlg/Proj:colProj_dot_symm, colProj_mulVec_col, colProj_mulVec_mem, colProj_orth, colProj_symm, dot_colProj, dot_self_split, dot_sub_col_eq`<br>`LinAlg/SpectralCore:QcScore_ge_proj, QcScore_ge_scaled, QcScore_le_split, Qscore_ge_proj`<br>**M, F, P** `Cor2G/DetFacts:D10, D1_lower, D1_lower_loewner, D1_lower_of_gram, D1_upper, D1_upper_loewner, D5_lower, D5_upper, D5_upper_of_gram, colProj_colSub_mulVec_of_subset, proj_nested_pyth`<br>`Cor2G/Part1/DistInst:Cor2G.P1Inst.N3F, Cor2G.P1Inst.PeF, Cor2G.P1Inst.QF_sup, Cor2G.P1Inst.chi2F`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.D1Q_of, Cor2G.P1SelInst.D5_of, Cor2G.P1SelInst.PS, Cor2G.P1SelInst.VSr_nonneg, Cor2G.P1SelInst.resid_dot`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.D6_of, Cor2G.P1SelResid.DelF, Cor2G.P1SelResid.NSF, Cor2G.P1SelResid.RS_le_of, Cor2G.P1SelResid.RSr_eq, Cor2G.P1SelResid.VSr_eq, Cor2G.P1SelResid.sqrtV_of`<br>`Cor2G/Part1/Tools:Cor2G.lemPR, Cor2G.lemPR_full`<br>`LinAlg/SpectralCore:McSmooth_le_scaled_proj, Msmooth_ge_proj_of_gram, Msmooth_ge_proj_of_lambdaMin, Msmooth_le_scaled_proj, dot_McSmooth_le`<br>**T3** `LinAlg/Proj:colProj_least_squares`<br>`LinAlg/SpectralCore:one_sub_Msmooth_le_of_gram`<br>`ThmM/LimitsF2:ThmM.rssRaw_eq_schur`<br>`ThmM/PartIII:ThmM.colProj_quad_le_div`<br>`ThmM/ScoreF1:ThmM.colProj_mulVec_eq_of_orth, ThmM.lemma_F1_iii, ThmM.rssRaw, ThmM.rssRaw_eq_proj_Zmat, ThmM.rssRaw_sub_le_proj_Zmat, ThmM.rssStd, ThmM.rssStd_eq` |
| `LinAlg/Proj:colProj_dot_symm` | M 66 | 3 | **M, F, P, T3** `LinAlg/Proj:colProj_symm`<br>**M, F, P** `Cor2G/Part1/DistInst:Cor2G.P1Inst.N3F` |
| `LinAlg/Proj:colProj_mulVec_mem` | M 71 | 2 | **M, F, P, T3** `LinAlg/Proj:colProj_mulVec_col, dot_colProj, dot_sub_col_eq`<br>`LinAlg/SpectralCore:QcScore_le_split`<br>**M, F, P** `Cor2G/DetFacts:D10, proj_nested_pyth`<br>`Cor2G/Part1/DistInst:Cor2G.P1Inst.PeF_empty`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.D1Q_of`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.D6_of`<br>`Cor2G/Part1/Tools:Cor2G.lemPR, Cor2G.lemPR_full`<br>**T3** `ThmM/PartIII:ThmM.colProj_quad_le_div`<br>`ThmM/ScoreF1:ThmM.colProj_mulVec_eq_of_orth, ThmM.rssRaw_antitone, ThmM.rssRaw_eq_proj_Zmat` |
| `LinAlg/Proj:colProj_orth` | M 75 | 3 | **M, F, P, T3** `LinAlg/Proj:colProj_mulVec_col, dot_colProj, dot_sub_col_eq`<br>**M, F, P** `Cor2G/DetFacts:proj_nested_pyth`<br>`Cor2G/Part1/Tools:Cor2G.lemPR`<br>**T3** `ThmM/PartIII:ThmM.colProj_quad_le_div`<br>`ThmM/ScoreF1:ThmM.colProj_mulVec_eq_of_orth, ThmM.rssRaw_eq_proj_Zmat` |
| `LinAlg/Proj:dot_self_nonneg'` | M 79 | 2 | **M, F, P** `ThmS/FD/Chi:TS.chi_trunc`<br>**T3** `LinAlg/Proj:colProj_least_squares`<br>`ThmM/PartIII:ThmM.colProj_quad_le_div`<br>`ThmM/ScoreF1:ThmM.lemma_F1_iii` |
| `LinAlg/Proj:dot_self_eq_zero_iff'` | M 82 | 1 | **M, F, P, T3** `LinAlg/Proj:colProj_mulVec_col`<br>**T3** `ThmM/ScoreF1:ThmM.colProj_mulVec_eq_of_orth` |
| `LinAlg/Proj:colProj_mulVec_col` | M 85 | 8 | **M, F, P** `Cor2G/DetFacts:D10, colProj_colSub_mulVec_of_subset`<br>**T3** `ThmM/ScoreF1:ThmM.rssRaw_sub_le_proj_Zmat` |
| `LinAlg/Proj:colProj_symm` | M 100 | 5 | **M, F, P** `LinAlg/SpectralCore:McSmooth_le_scaled_proj, Msmooth_ge_proj_of_gram`<br>**T3** `LinAlg/SpectralCore:one_sub_Msmooth_le_of_gram` |
| `LinAlg/Proj:dot_colProj` | M 107 | 6 | **M, F, P, T3** `LinAlg/Proj:dot_self_split`<br>**M, F, P** `Cor2G/DetFacts:D1_lower_of_gram, D1_upper`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.resid_dot`<br>`Cor2G/Part1/Tools:Cor2G.lemPR_full`<br>`LinAlg/SpectralCore:Msmooth_ge_proj_of_gram, dot_McSmooth_le`<br>**T3** `LinAlg/SpectralCore:one_sub_Msmooth_le_of_gram`<br>`ThmM/PartIII:ThmM.colProj_quad_le_div`<br>`ThmM/ScoreF1:ThmM.lemma_F1_iii, ThmM.rssRaw_sub_le_proj_Zmat` |
| `LinAlg/Proj:dot_self_split` | M 115 | 7 | **M, F, P** `Cor2G/DetFacts:D10`<br>`Cor2G/Part1/DistInst:Cor2G.P1Inst.QF_sup`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.RS_le_of, Cor2G.P1SelResid.VSr_eq`<br>`LinAlg/SpectralCore:Msmooth_ge_proj_of_gram, dot_McSmooth_le`<br>**T3** `LinAlg/SpectralCore:one_sub_Msmooth_le_of_gram`<br>`ThmM/ScoreF1:ThmM.lemma_F1_iii, ThmM.rssRaw_sub_le_proj_Zmat` |
| `LinAlg/Proj:dot_sub_col_eq` | M 124 | 13 | **M, F, P, T3** `LinAlg/SpectralCore:QcScore_ge_scaled, QcScore_le_split`<br>**T3** `LinAlg/Proj:colProj_least_squares` |
| `LinAlg/Proj:colProj_least_squares` | M 139 | 5 | **T3** `ThmM/ScoreF1:ThmM.rssRaw_antitone, ThmM.rssRaw_sub_le_proj_Zmat` |
| `LinAlg/Ridge:dot_mulVec_transpose` | M 24 | 3 | **M, F, P, T3, T4** `LinAlg/Ridge:dot_mulVec_comm, dot_mulVec_eq_transpose, quad_G1, ridgeObj_expand`<br>**M, F, P, T3** `LinAlg/Ridge:quad_G` |
| `LinAlg/Ridge:dot_mulVec_eq_transpose` | M 28 | 3 | **M, F, P, T3, T4** `LinAlg/Ridge:dot_ASAt, ridgeSmoother_form`<br>**M, F, P** `LinAlg/Ridge:ridgeSmoother_quad_nonneg` |
| `LinAlg/Ridge:dot_mulVec_comm` | M 32 | 4 | **M, F, P, T3, T4** `LinAlg/Ridge:ridgeObj_eq` |
| `LinAlg/Ridge:ridgeObj` | M 38 | 2 | **M, F, P, T3, T4** `LinAlg/Ridge:ridgeObj_eq, ridgeObj_expand, ridgeObj_min`<br>`LinAlg/SpectralCore:Jc, Jc_eq`<br>**M, F, P, T3** `LinAlg/Ridge:ridgeObj_ge`<br>**M, F, P** `LinAlg/SpectralDet:ridgeObj_scalar` |
| `LinAlg/Ridge:ridgeSmoother` | M 42 | 2 | **M, F, P, T3, T4** `LinAlg/Ridge:ridgeObj_eq, ridgeObj_min, ridgeSmoother_form`<br>**M, F, P, T3** `LinAlg/Ridge:ridgeObj_ge, ridgeSmoother_symm`<br>**M, F, P** `LinAlg/Ridge:ridgeSmoother_quad_nonneg`<br>`LinAlg/SpectralDet:inv_eq_one_sub_smoother, uVal_eq_ridge` |
| `LinAlg/Ridge:ridgeMin` | M 46 | 2 | **M, F, P, T3, T4** `LinAlg/Ridge:ridgeK_mulVec_min, ridgeObj_eq, ridgeObj_min, ridgeSmoother_form`<br>`LinAlg/SpectralCore:McMin, McMin_one`<br>**M, F, P, T3** `LinAlg/Ridge:ridgeObj_ge`<br>**M, F, P** `LinAlg/SpectralDet:uVal_exists` |
| `LinAlg/Ridge:ridgeObj_expand` | M 49 | 10 | **M, F, P, T3, T4** `LinAlg/Ridge:ridgeObj_eq` |
| `LinAlg/Ridge:ridgeK_symm` | M 64 | 2 | **M, F, P, T3, T4** `LinAlg/Ridge:ridgeObj_eq`<br>**M, F, P, T3** `LinAlg/Ridge:ridgeK_inv_symm` |
| `LinAlg/Ridge:ridgeK_mul_inv` | M 67 | 2 | **M, F, P, T3, T4** `LinAlg/Ridge:ridgeK_mulVec_min`<br>**M, F, P** `LinAlg/SpectralDet:inv_eq_one_sub_smoother` |
| `LinAlg/Ridge:ridgeK_inv_symm` | M 70 | 2 | **M, F, P, T3** `LinAlg/Ridge:ridgeSmoother_symm` |
| `LinAlg/Ridge:ridgeK_mulVec_min` | M 73 | 4 | **M, F, P, T3, T4** `LinAlg/Ridge:ridgeObj_eq` |
| `LinAlg/Ridge:ridgeSmoother_form` | M 78 | 6 | **M, F, P, T3, T4** `LinAlg/Ridge:ridgeObj_eq` |
| `LinAlg/Ridge:ridgeObj_eq` | M 86 | 8 | **M, F, P, T3, T4** `LinAlg/Ridge:ridgeObj_min`<br>`LinAlg/SpectralCore:Jc_eq_QcScore_add`<br>**M, F, P, T3** `LinAlg/Ridge:ridgeObj_ge` |
| `LinAlg/Ridge:ridgeObj_min` | M 95 | 3 | **M, F, P, T3, T4** `LinAlg/SpectralCore:QcScore_eq_Jc_min`<br>**M, F, P** `LinAlg/SpectralDet:uVal_exists` |
| `LinAlg/Ridge:ridgeObj_ge` | M 100 | 6 | **M, F, P, T3** `LinAlg/SpectralCore:QcScore_le_Jc`<br>**M, F, P** `LinAlg/SpectralDet:uVal_le` |
| `LinAlg/Ridge:ridgeSmoother_symm` | M 107 | 4 | **M, F, P, T3** `LinAlg/SpectralCore:McSmooth_symm` |
| `LinAlg/Ridge:ridgeSmoother_quad_nonneg` | M 113 | 9 | **M, F, P** `LinAlg/SpectralCore:dot_McSmooth_nonneg` |
| `LinAlg/Ridge:dot_ASAt` | M 125 | 3 | **M, F, P, T3, T4** `LinAlg/SpectralCore:Qscore_eq_dot` |
| `LinAlg/Ridge:quad_G1` | M 129 | 3 | **M, F, P, T3, T4** `LinAlg/SpectralCore:J_eq_Qscore_add, Jc_eq`<br>**M, F, P** `Cor2G/Part1/DistInst:Cor2G.P1Inst.D4F, Cor2G.P1Inst.penQ_nonneg`<br>`LinAlg/SpectralCore:Qscore_eq_J_at_min, Qscore_le_J` |
| `LinAlg/Ridge:quad_G` | M 133 | 3 | **M, F, P, T3** `LinAlg/SpectralCore:QcScore_le_split`<br>**M, F, P** `Cor2G/DetFacts:gram_floor_of_gapSupp`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.Hmat_quad`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.D6_of, Cor2G.P1SelResid.gramE2_of`<br>`Design/B2:gram_floor_one`<br>`LinAlg/SpectralDet:gapSupp_of_lambdaMin`<br>**T3** `ThmM/LimitsF2:ThmM.sampleGamma_quad`<br>`ThmM/PartI:ThmM.gram_quad_of_univ`<br>`ThmM/PartIII:ThmM.rssRaw_gain_le`<br>`ThmM/ScoreF1:ThmM.gram_rayleigh` |
| `LinAlg/Ridge:dot_self_nonneg''` | M 137 | 2 | **M, F, P, T3, T4** `LinAlg/SpectralCore:Jc_nonneg`<br>**M, F, P, T3** `LinAlg/SpectralCore:QcScore_ge_proj, QcScore_ge_scaled`<br>**M, F, P** `Cor2G/DetFacts:D10`<br>`Cor2G/Part1/Tools:Cor2G.dot_self_nonneg''`<br>`LinAlg/SpectralCore:Msmooth_ge_proj_of_gram`<br>`LinAlg/SpectralDet:DW_step_ge, DW_step_le, uVal_nonneg`<br>**T3** `LinAlg/SpectralCore:one_sub_Msmooth_le_of_gram` |
| `LinAlg/Ridge:posDef_ridge_of_posDef` | M 140 | 5 | **M, F, P, T3, T4** `LinAlg/SpectralCore:posDef_K`<br>**M, F, P** `LinAlg/SpectralDet:posDef_ridge_scalar` |
| `LinAlg/Ridge:posDef_G1` | M 147 | 4 | **M, F, P, T3, T4** `LinAlg/SpectralCore:posDef_penaltyC`<br>`Posterior/ClosedForm:DS_pos, lem_slab_lintegral` |
| `LinAlg/Ridge:loewner_of_forms` | M 154 | 9 | **M, F, P** `LinAlg/SpectralCore:McSmooth_le_scaled_proj, Msmooth_ge_proj_of_gram`<br>**T3** `LinAlg/SpectralCore:one_sub_Msmooth_le_of_gram` |
| `LinAlg/Ridge:forms_of_loewner` | M 164 | 5 | **M, F, P** `Cor2G/DetFacts:D1_lower_of_gram`<br>**T3** `ThmM/ScoreF1:ThmM.lemma_F1_iii` |
| `LinAlg/Ridge:padVec` | M 177 | 1 | **M, F, P, T3** `LinAlg/Ridge:padVec_apply, padVec_apply_of_notMem, pad_dot, pad_mulVec, sum_pad`<br>**M, F, P** `Cor2G/DetFacts:colSub_mulVec_eq_pad, gram_floor_of_gapSupp, proj_nested_pyth`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.pad_restrict`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.D6_of, Cor2G.P1SelResid.gramE2_of`<br>`Cor2G/Part1/Tools:Cor2G.condRows_eq, Cor2G.lemPR, Cor2G.padVec_dot, Cor2G.prMt_stack_col, Cor2G.stackBlock, Cor2G.stackBlock_left, Cor2G.stackBlock_right, Cor2G.stackBlock_whitened, Cor2G.wOf`<br>`Design/B2:gram_floor_one, pad_quad, rayleigh_supp`<br>`LinAlg/SpectralCore:Jc_pad`<br>`LinAlg/SpectralDet:gapSupp_of_lambdaMin, gap_step`<br>**T3** `ThmM/LimitsF2:ThmM.gram_univ_quad, ThmM.lemma_F2_a, ThmM.pad_quad, ThmM.sampleGamma_quad`<br>`ThmM/PartI:ThmM.gram_quad_of_univ`<br>`ThmM/ScoreF1:ThmM.gram_rayleigh, ThmM.rssRaw_antitone, ThmM.rssRaw_sub_le_proj_Zmat` |
| `LinAlg/Ridge:padVec_apply` | M 179 | 2 | **M, F, P, T3** `LinAlg/Ridge:sum_pad`<br>**M, F, P** `Cor2G/Part1/SelInst:Cor2G.P1SelInst.pad_restrict`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.D6_of`<br>`Cor2G/Part1/Tools:Cor2G.condRows_eq, Cor2G.eq_wOf_of_supp, Cor2G.prMt_stack_col`<br>`Design/B2:rayleigh_supp`<br>`LinAlg/SpectralDet:gapSupp_of_lambdaMin` |
| `LinAlg/Ridge:padVec_apply_of_notMem` | M 182 | 5 | **M, F, P, T3** `LinAlg/Ridge:sum_pad`<br>**M, F, P** `Cor2G/DetFacts:gram_floor_of_gapSupp`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.pad_restrict`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.D6_of, Cor2G.P1SelResid.gramE2_of`<br>`Cor2G/Part1/Tools:Cor2G.card_wOf_le, Cor2G.condRows_eq, Cor2G.eq_wOf_of_supp, Cor2G.prMt_stack_col`<br>`Design/B2:gram_floor_one, rayleigh_supp`<br>`LinAlg/SpectralDet:gapSupp_of_lambdaMin, gap_step` |
| `LinAlg/Ridge:sum_pad` | M 188 | 9 | **M, F, P, T3** `LinAlg/Ridge:pad_dot, pad_mulVec`<br>**M, F, P** `Cor2G/Part1/SelResid:Cor2G.P1SelResid.gramE2_of`<br>`Cor2G/Part1/Tools:Cor2G.padVec_dot, Cor2G.wz_wOf`<br>`Design/B2:gram_floor_one, pad_quad`<br>**T3** `ThmM/LimitsF2:ThmM.pad_quad` |
| `LinAlg/Ridge:pad_mulVec` | M 198 | 5 | **M, F, P** `Cor2G/DetFacts:colSub_mulVec_eq_pad, gram_floor_of_gapSupp`<br>`Cor2G/Part1/Tools:Cor2G.corr_mulVec_condRows, Cor2G.lemPR, Cor2G.stackBlock_whitened`<br>`Design/B2:pad_quad`<br>`LinAlg/SpectralCore:Jc_pad`<br>`LinAlg/SpectralDet:gapSupp_of_lambdaMin, gap_step`<br>**T3** `ThmM/LimitsF2:ThmM.pad_quad, ThmM.sampleGamma_quad`<br>`ThmM/PartI:ThmM.gram_quad_of_univ`<br>`ThmM/ScoreF1:ThmM.gram_rayleigh, ThmM.rssRaw_antitone, ThmM.rssRaw_sub_le_proj_Zmat` |
| `LinAlg/Ridge:pad_dot` | M 204 | 4 | **M, F, P** `Cor2G/DetFacts:gram_floor_of_gapSupp`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.floor_of`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.gramE2_of`<br>`Design/B2:gram_floor_one, rayleigh_supp`<br>`LinAlg/SpectralCore:Jc_pad`<br>`LinAlg/SpectralDet:gapSupp_of_lambdaMin, gap_step`<br>**T3** `ThmM/LimitsF2:ThmM.lemma_F2_a`<br>`ThmM/PartI:ThmM.gram_quad_of_univ`<br>`ThmM/ScoreF1:ThmM.gram_rayleigh` |
| `LinAlg/SpectralCore:Hmat` | M 34 | 1 | **M, F, P, T3, T4** `LinAlg/SpectralCore:Dfac, Hmat_inv_eq, J_eq_Qscore_add, K_one_eq, Msmooth, Qscore, posDef_Hmat, slabMean`<br>`Posterior/ClosedForm:lem_slab_lintegral`<br>**M, F, P, T3** `LinAlg/SpectralDet:Dfac_eq_prod`<br>**M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.Hmat_quad, Cor2G.P1PostResid.chi_weight, Cor2G.P1PostResid.qF`<br>`LinAlg/SpectralDet:det_Hmat_eq`<br>**T3** `Dist/LemmaX/CondLaw:LX.slabG_mul_likG_eq`<br>`ThmM/PostP:ThmM.Hmat_mulVec_slabMean, ThmM.KS_det_ne_zero, ThmM.KS_mulVec_div, ThmM.quad_Hmat_ge, ThmM.theta_lintegral_le` |
| `LinAlg/SpectralCore:Dfac` | M 37 | 1 | **M, F, P, T3, T4** `Posterior/ClosedForm:DS, lem_slab_lintegral`<br>**M, F, P, T3** `LinAlg/SpectralDet:Dfac_eq_prod, Dfac_le_pow_card`<br>**M, F, P** `Cor2G/DetFacts:D2_det_ratio_ge, D2_det_ratio_le, DS_eq_Dfac_colSub`<br>`Cor2G/Part1/DistInst:Cor2G.P1Inst.DdF`<br>`Cor2G/Part1/Tools:Cor2G.lemE3_ii_consequences`<br>`Design/B2:DG, DG_of_Edes`<br>`LinAlg/SpectralDet:Dfac_eq_DW, Dfac_ge_of_subset, Dfac_le_of_subset, Dfac_ratio_ge, Dfac_ratio_ge', Dfac_ratio_ge_lambdaMin, Dfac_ratio_le, Dset_insert_ge, Dset_insert_le, one_le_Dfac` |
| `LinAlg/SpectralCore:Qscore` | M 40 | 2 | **M, F, P, T3, T4** `LinAlg/SpectralCore:J_eq_Qscore_add, Qscore_eq_QcScore_one, Qscore_eq_dot, Qscore_nonneg`<br>`Posterior/ClosedForm:QS, lem_slab_lintegral`<br>**M, F, P, T3** `LinAlg/SpectralCore:Qscore_ge_proj`<br>**M, F, P** `Cor2G/DetFacts:D10, QS_eq_Qscore_colSub`<br>`Cor2G/Part1/DistInst:Cor2G.P1Inst.QF`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.Qscore_smul, Cor2G.P1PostResid.chi_weight`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.Qscore_smul`<br>`LinAlg/SpectralCore:Qscore_antitone_cols, Qscore_eq_J_at_min, Qscore_le_J`<br>**T3** `Dist/LemmaX/CondLaw:LX.slabG_mul_likG_eq` |
| `LinAlg/SpectralCore:Msmooth` | M 44 | 1 | **M, F, P, T3, T4** `LinAlg/SpectralCore:McSmooth_one, Qscore_eq_dot`<br>**M, F, P, T3** `LinAlg/SpectralCore:Msmooth_symm`<br>**M, F, P** `Cor2G/DetFacts:D10, D1_lower, D1_lower_loewner, D1_lower_of_gram, D1_upper, D1_upper_loewner, D5_lower, D5_upper, D5_upper_of_gram`<br>`Cor2G/Part1/DistInst:Cor2G.P1Inst.Msmooth_emptyCols, Cor2G.P1Inst.eMeF`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.D1Q_of, Cor2G.P1SelInst.D5_of`<br>`LinAlg/SpectralCore:Msmooth_ge_proj_of_gram, Msmooth_ge_proj_of_lambdaMin, Msmooth_le_scaled_proj`<br>**T3** `LinAlg/SpectralCore:one_sub_Msmooth_le_of_gram` |
| `LinAlg/SpectralCore:posDef_Hmat` | M 76 | 5 | **M, F, P, T3, T4** `LinAlg/SpectralCore:Hmat_inv_eq`<br>`Posterior/ClosedForm:DS_pos, lem_slab_lintegral`<br>**M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.chi_weight`<br>**T3** `ThmM/PostP:ThmM.Hmat_mulVec_slabMean, ThmM.KS_det_ne_zero, ThmM.theta_lintegral_le` |
| `LinAlg/SpectralCore:Jc_eq_QcScore_add` | M 122 | 4 | **M, F, P, T3, T4** `LinAlg/SpectralCore:J_eq_Qscore_add` |
| `LinAlg/SpectralCore:K_one_eq` | M 127 | 7 | **M, F, P, T3, T4** `LinAlg/SpectralCore:Hmat_inv_eq, J_eq_Qscore_add` |
| `LinAlg/SpectralCore:Hmat_inv_eq` | M 135 | 9 | **M, F, P, T3, T4** `LinAlg/SpectralCore:McMin_one, McSmooth_one` |
| `LinAlg/SpectralCore:Qscore_eq_dot` | M 151 | 4 | **M, F, P, T3, T4** `LinAlg/SpectralCore:Qscore_eq_QcScore_one`<br>**M, F, P** `Cor2G/DetFacts:D10`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.D1Q_of, Cor2G.P1SelInst.D5_of`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.Qscore_smul`<br>**T3** `ThmM/ScoreF1:ThmM.lemma_F1_iii` |
| `LinAlg/SpectralCore:slabMean` | M 161 | 2 | **M, F, P, T3, T4** `LinAlg/SpectralCore:J_eq_Qscore_add, McMin_one`<br>`Posterior/ClosedForm:lem_slab_lintegral`<br>**M, F, P** `Cor2G/Part1/DistInst:Cor2G.P1Inst.QF_decomp, Cor2G.P1Inst.penQ, Cor2G.P1Inst.rV`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.chi_weight, Cor2G.P1PostResid.mstd, Cor2G.P1PostResid.slabMean_smul`<br>`LinAlg/SpectralCore:Qscore_eq_J_at_min`<br>**T3** `Dist/LemmaX/CondLaw:LX.slabG_mul_likG_eq`<br>`ThmM/PostP:ThmM.Hmat_mulVec_slabMean, ThmM.KS_mulVec_betaBar, ThmM.betaBar, ThmM.betaBar_eq_betaOrig, ThmM.delta_sq_le, ThmM.draw_hell_sq_le, ThmM.postProb_slice_hellinger_le, ThmM.theta_lintegral_le` |
| `LinAlg/SpectralCore:McMin_one` | M 164 | 3 | **M, F, P, T3, T4** `LinAlg/SpectralCore:J_eq_Qscore_add`<br>**M, F, P** `LinAlg/SpectralCore:Qscore_eq_J_at_min` |
| `LinAlg/SpectralCore:Qscore_eq_J_at_min` | M 170 | 6 | **M, F, P** `Cor2G/Part1/DistInst:Cor2G.P1Inst.QF_decomp` |
| `LinAlg/SpectralCore:Qscore_le_J` | M 179 | 6 | **M, F, P** `Cor2G/Part1/DistInst:Cor2G.P1Inst.D4F`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.D1Q_of`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.selResid_at` |
| `LinAlg/SpectralCore:Qscore_nonneg` | M 187 | 2 | **M, F, P, T3, T4** `Posterior/ClosedForm:QS_nonneg`<br>**M, F, P** `Cor2G/Part1/DistInst:Cor2G.P1Inst.QF_nonneg` |
| `LinAlg/SpectralCore:J_eq_Qscore_add` | M 191 | 9 | **M, F, P, T3, T4** `Posterior/ClosedForm:lem_slab_lintegral`<br>**M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.chi_weight`<br>**T3** `Dist/LemmaX/CondLaw:LX.slabG_mul_likG_eq` |
| `LinAlg/SpectralCore:Msmooth_symm` | M 214 | 2 | **M, F, P** `LinAlg/SpectralCore:Msmooth_ge_proj_of_gram`<br>**T3** `LinAlg/SpectralCore:one_sub_Msmooth_le_of_gram` |
| `LinAlg/SpectralCore:Msmooth_le_scaled_proj` | M 311 | 3 | **M, F, P** `Cor2G/DetFacts:D1_upper_loewner` |
| `LinAlg/SpectralCore:Qscore_ge_proj` | M 321 | 3 | **M, F, P** `Cor2G/Part1/DistInst:Cor2G.P1Inst.QF_sup`<br>**T3** `ThmM/ScoreF1:ThmM.lemma_F1_iii` |
| `LinAlg/SpectralCore:inclSub` | M 368 | 1 | **M, F, P, T3** `LinAlg/SpectralCore:inclSub_injective`<br>**M, F, P** `Cor2G/DetFacts:colSub_mulVec_eq_pad, proj_nested_pyth`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.D6_of`<br>`Cor2G/Part1/Tools:Cor2G.condRows_eq, Cor2G.corr_mulVec_condRows, Cor2G.corr_mulVec_uCond_zero, Cor2G.lemPR, Cor2G.prMt_stack_col, Cor2G.stackBlock, Cor2G.stackBlock_left, Cor2G.stackBlock_right, Cor2G.stackBlock_whitened`<br>`LinAlg/SpectralCore:colSub_eq_submatrix`<br>**T3** `ThmM/PartI:ThmM.gram_quad_of_univ`<br>`ThmM/ScoreF1:ThmM.gram_rayleigh, ThmM.rssRaw_antitone, ThmM.rssRaw_sub_le_proj_Zmat` |
| `LinAlg/SpectralCore:inclSub_injective` | M 370 | 2 | **M, F, P** `Cor2G/DetFacts:colSub_mulVec_eq_pad`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.D6_of`<br>`Cor2G/Part1/Tools:Cor2G.condRows_eq, Cor2G.corr_mulVec_condRows, Cor2G.eval_stack_left, Cor2G.lemPR, Cor2G.prMt_stack_col, Cor2G.stackBlock_whitened`<br>`LinAlg/SpectralCore:QcScore_antitone_cols`<br>**T3** `ThmM/PartI:ThmM.gram_quad_of_univ`<br>`ThmM/ScoreF1:ThmM.gram_rayleigh, ThmM.rssRaw_antitone, ThmM.rssRaw_sub_le_proj_Zmat` |
| `LinAlg/SpectralCore:colSub_eq_submatrix` | M 373 | 2 | **M, F, P** `LinAlg/SpectralCore:QcScore_antitone_cols` |
| `LinAlg/SpectralCore:Qscore_antitone_cols` | M 384 | 4 | **M, F, P** `Cor2G/DetFacts:QS_antitone`<br>`Cor2G/Part1/DistInst:Cor2G.P1Inst.QF_mono` |
| `LinAlg/SpectralCore:split_arith` | M 397 | 7 | **M, F, P, T3** `LinAlg/SpectralCore:QcScore_le_split` |
| `LinAlg/SpectralCore:QcScore_le_split` | M 407 | 41 | **M, F, P** `LinAlg/SpectralCore:Msmooth_ge_proj_of_gram`<br>**T3** `LinAlg/SpectralCore:one_sub_Msmooth_le_of_gram` |
| `LinAlg/SpectralCore:isHermitian_gram` | M 449 | 3 | **M, F, P, T3** `LinAlg/SpectralDet:Dfac_eq_prod, Dfac_le_pow_card, eig_gram_nonneg`<br>**M, F, P** `Cor2G/DetFacts:D10, D1_lower`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.D6_of`<br>`Design/B2:gram_floor_one`<br>`LinAlg/SpectralCore:Msmooth_ge_proj_of_lambdaMin`<br>`LinAlg/SpectralDet:gapSupp_of_lambdaMin`<br>**T3** `ThmM/PartI:ThmM.gram_quad_of_univ`<br>`ThmM/PostP:ThmM.gram_quad_of_le_lambdaMin`<br>`ThmM/ScoreF1:ThmM.gram_rayleigh, ThmM.lemma_F1_i, ThmM.lemma_F1_ii_lower` |
| `LinAlg/SpectralCore:c1_arith` | M 453 | 8 | **M, F, P** `LinAlg/SpectralCore:Msmooth_ge_proj_of_gram` |
| `LinAlg/SpectralCore:Msmooth_ge_proj_of_gram` | M 464 | 27 | **M, F, P** `Cor2G/DetFacts:D1_lower_of_gram`<br>`LinAlg/SpectralCore:Msmooth_ge_proj_of_lambdaMin` |
| `LinAlg/SpectralCore:one_sub_Msmooth_le_of_gram` | M 494 | 26 | **T3** `ThmM/ScoreF1:ThmM.lemma_F1_iii` |
| `LinAlg/SpectralCore:Msmooth_ge_proj_of_lambdaMin` | M 522 | 4 | **M, F, P** `Cor2G/DetFacts:D1_lower_loewner` |
| `LinAlg/SpectralDet:DW` | M 31 | 2 | **M, F, P** `LinAlg/SpectralDet:DW_pos, DW_step, DW_step_ge, DW_step_le, Dfac_eq_DW` |
| `LinAlg/SpectralDet:det_Hmat_eq` | M 34 | 5 | **M, F, P** `LinAlg/SpectralDet:Dfac_eq_DW` |
| `LinAlg/SpectralDet:det_G1_eq` | M 40 | 2 | **M, F, P** `LinAlg/SpectralDet:Dfac_eq_DW` |
| `LinAlg/SpectralDet:Dfac_eq_DW` | M 43 | 3 | **M, F, P** `LinAlg/SpectralDet:Dset_insert_ge, Dset_insert_le` |
| `LinAlg/SpectralDet:det_add_vecMulVec` | M 48 | 12 | **M, F, P** `LinAlg/SpectralDet:DW_step` |
| `LinAlg/SpectralDet:isUnit_det_of_posDef` | M 61 | 2 | **M, F, P** `LinAlg/SpectralDet:DW_step` |
| `LinAlg/SpectralDet:posDef_smul_add_one` | M 64 | 3 | **M, F, P** `LinAlg/SpectralDet:DW_pos, DW_step` |
| `LinAlg/SpectralDet:uVal` | M 69 | 1 | **M, F, P** `LinAlg/SpectralDet:DW_step, DW_step_ge, DW_step_le, uVal_eq_ridge, uVal_exists, uVal_le, uVal_nonneg` |
| `LinAlg/SpectralDet:DW_pos` | M 71 | 4 | **M, F, P** `LinAlg/SpectralDet:DW_step_ge, DW_step_le` |
| `LinAlg/SpectralDet:DW_step` | M 77 | 16 | **M, F, P** `LinAlg/SpectralDet:DW_step_ge, DW_step_le` |
| `LinAlg/SpectralDet:posDef_ridge_scalar` | M 100 | 3 | **M, F, P** `LinAlg/SpectralDet:inv_eq_one_sub_smoother, uVal_exists, uVal_le` |
| `LinAlg/SpectralDet:inv_eq_one_sub_smoother` | M 104 | 23 | **M, F, P** `LinAlg/SpectralDet:uVal_eq_ridge` |
| `LinAlg/SpectralDet:ridgeObj_scalar` | M 128 | 5 | **M, F, P** `LinAlg/SpectralDet:uVal_exists, uVal_le` |
| `LinAlg/SpectralDet:uVal_eq_ridge` | M 134 | 3 | **M, F, P** `LinAlg/SpectralDet:uVal_exists, uVal_le` |
| `LinAlg/SpectralDet:uVal_le` | M 139 | 4 | **M, F, P** `LinAlg/SpectralDet:DW_step_ge, DW_step_le` |
| `LinAlg/SpectralDet:uVal_exists` | M 145 | 4 | **M, F, P** `LinAlg/SpectralDet:DW_step_ge, DW_step_le, uVal_nonneg` |
| `LinAlg/SpectralDet:uVal_nonneg` | M 150 | 8 | **M, F, P** `LinAlg/SpectralDet:DW_step_ge, DW_step_le` |
| `LinAlg/SpectralDet:posSemidef_gram'` | M 165 | 3 | **M, F, P** `LinAlg/SpectralDet:DW_step_ge, DW_step_le` |
| `LinAlg/SpectralDet:DW_step_le` | M 170 | 23 | **M, F, P** `LinAlg/SpectralDet:Dset_insert_le` |
| `LinAlg/SpectralDet:DW_step_ge` | M 195 | 30 | **M, F, P** `LinAlg/SpectralDet:Dset_insert_ge` |
| `LinAlg/SpectralDet:colVecM` | M 233 | 1 | **M, F, P** `LinAlg/SpectralDet:gap_step, gram_colSub, gram_colSub_insert` |
| `LinAlg/SpectralDet:gram_colSub` | M 235 | 6 | **M, F, P** `LinAlg/SpectralDet:gram_colSub_insert` |
| `LinAlg/SpectralDet:gram_colSub_insert` | M 242 | 4 | **M, F, P** `LinAlg/SpectralDet:Dset_insert_ge, Dset_insert_le` |
| `LinAlg/SpectralDet:GapSupp` | M 248 | 2 | **M, F, P** `Cor2G/DetFacts:gram_floor_of_gapSupp`<br>`LinAlg/SpectralDet:Dfac_ge_of_subset, Dfac_ratio_ge, Dfac_ratio_ge', Dset_insert_ge, gapSupp_of_lambdaMin, gap_step` |
| `LinAlg/SpectralDet:gap_step` | M 251 | 27 | **M, F, P** `LinAlg/SpectralDet:Dset_insert_ge` |
| `LinAlg/SpectralDet:Dset_insert_le` | M 279 | 4 | **M, F, P** `LinAlg/SpectralDet:Dfac_le_of_subset` |
| `LinAlg/SpectralDet:Dset_insert_ge` | M 284 | 5 | **M, F, P** `LinAlg/SpectralDet:Dfac_ge_of_subset` |
| `LinAlg/SpectralDet:Dfac_le_of_subset` | M 291 | 24 | **M, F, P** `LinAlg/SpectralDet:Dfac_ratio_le` |
| `LinAlg/SpectralDet:Dfac_ge_of_subset` | M 317 | 30 | **M, F, P** `LinAlg/SpectralDet:Dfac_ratio_ge` |
| `LinAlg/SpectralDet:det_smul_add_one_eq_prod` | M 355 | 26 | **M, F, P, T3** `LinAlg/SpectralDet:Dfac_eq_prod` |
| `LinAlg/SpectralDet:Dfac_eq_prod` | M 383 | 13 | **M, F, P, T3** `LinAlg/SpectralDet:Dfac_le_pow_card`<br>**M, F, P** `LinAlg/SpectralDet:one_le_Dfac`<br>**T3** `ThmM/ScoreF1:ThmM.lemma_F1_ii_lower` |
| `LinAlg/SpectralDet:eig_gram_nonneg` | M 403 | 5 | **M, F, P, T3** `LinAlg/SpectralDet:Dfac_le_pow_card`<br>**M, F, P** `LinAlg/SpectralDet:one_le_Dfac` |
| `LinAlg/SpectralDet:one_le_f` | M 409 | 4 | **M, F, P, T3** `LinAlg/SpectralDet:Dfac_le_pow_card`<br>**M, F, P** `LinAlg/SpectralDet:one_le_Dfac` |
| `LinAlg/SpectralDet:f_le` | M 414 | 3 | **M, F, P, T3** `LinAlg/SpectralDet:Dfac_le_pow_card` |
| `LinAlg/SpectralDet:one_le_Dfac` | M 419 | 3 | **M, F, P** `Cor2G/Part1/DistInst:Cor2G.P1Inst.DdF_ge_one`<br>`Design/B2:DG`<br>`LinAlg/SpectralDet:Dfac_ratio_ge, Dfac_ratio_le` |
| `LinAlg/SpectralDet:Dfac_le_pow_card` | M 424 | 13 | **M, F, P** `Cor2G/Part1/DistInst:Cor2G.P1Inst.DdF_le_pow`<br>**T3** `ThmM/ScoreF1:ThmM.lemma_F1_ii_upper` |
| `LinAlg/SpectralDet:gapSupp_of_lambdaMin` | M 438 | 18 | **M, F, P** `Cor2G/DetFacts:D5_upper`<br>`Design/BR:BR_C_floor`<br>`LinAlg/SpectralDet:Dfac_ratio_ge_lambdaMin` |
| `LinAlg/SpectralDet:Dfac_ratio_le` | M 458 | 5 | **M, F, P** `Cor2G/DetFacts:D2_det_ratio_le, mS_le_pow_mul` |
| `LinAlg/SpectralDet:Dfac_ratio_ge` | M 466 | 7 | **M, F, P** `LinAlg/SpectralDet:Dfac_ratio_ge'` |
| `LinAlg/SpectralDet:Dfac_ratio_ge'` | M 474 | 11 | **M, F, P** `LinAlg/SpectralDet:Dfac_ratio_ge_lambdaMin` |
| `LinAlg/SpectralDet:Dfac_ratio_ge_lambdaMin` | M 487 | 6 | **M, F, P** `Cor2G/DetFacts:D2_det_ratio_ge`<br>`Design/B2:DG` |
| `Model/Data:Data` | M 23 | 1 | **M, F, P, T3, T4** `Model/Data:Xstd, dcol, pret, retained, sy, xbar, xcol, ybar, yraw, ystd`<br>`Posterior/Basic:XSθ, joint, lik, postNum, postProb`<br>`Posterior/ClosedForm:Aof, DS, DS_pos, QS, QS_nonneg, XSθ_eq, bPost, bPost_pos, cond_law_integral, empty_mem_Omega, gram_eq_Aof, inner_u, joint_eq, joint_lintegral, lik_eq, mS, mS_eq, mS_pos, modelPrior_empty_pos, modelPrior_nonneg, postNum_univ_eq, postNum_univ_pos_lt_top, postProb_mem_Icc, slabDens_eq, slab_lik_lintegral, uInt`<br>`Prior/ModelPrior:Omega, modelPrior`<br>`Prior/Slab:gram, slabDens`<br>**M, F, P, T3** `Model/Data:Exceptional`<br>`Posterior/Basic:betaOrig, fittedMean, sigma2Orig`<br>`ThmS/Statement:IsHPM, mpm, pip, postModel`<br>`ThmS/Summaries:TS.hpm_mpm_of_half, TS.postNum_model, TS.postProb_model_add_le, TS.postProb_model_mono, TS.postProb_model_sub_le`<br>**M, F, P** `Assumptions/Basic:GaussianLinearModel`<br>`Cor2G/CapPosterior:CapAux.card_le_capK_of_mem, CapAux.modelPrior_pos, CapAux.postNum_congr_of_forall, CapAux.postNum_model_single, CapAux.postNum_mono, Cor2G.Pdred, Cor2G.Pdred_eq_map, Cor2G.Pdred_preimage_le, cor2g_part1_pip_det, exceptional_scaleY, hpmCap_mpmCap_of_half, isHPMCap_affineY, mpmCap_affineY, one_sub_pipCap_le, pipCap_affineY, postModelCap_affineY, postModelCap_le_ratio, postNum_cap_pos_lt_top, postProbCap_affineY, postProbCap_empty_incl, postProbCap_eq_div, postProbCap_eq_one_of_cap, postProbCap_eq_postProb_of_capK_le, postProbCap_mem_Icc, postProbCap_model_add_le, postProbCap_model_eq, postProbCap_model_mono, postProbCap_model_sub_le, postProbCap_mono, postProbCap_scaleY, postProbCap_true_eq_one`<br>`Cor2G/DetFacts:Aof_eq_colSub, D11, DS_eq_Dfac_colSub, QS_antitone, QS_eq_Qscore_colSub, mS_le_pow_mul`<br>`Cor2G/Part1/Bridge:Cor2G.P1Bridge.P1DistInstantiation, Cor2G.P1Bridge.P1SelInstantiation, Cor2G.P1Bridge.cor2g_part1_dist_impl_of_inst, Cor2G.P1Bridge.cor2g_part1_select_impl_of_inst, Cor2G.P1Bridge.corrPosDefHyp_of_cp, Cor2G.P1Bridge.selInputsOf`<br>`Cor2G/Part1/Defs:Cor2G.EventE3, Cor2G.scoreSum`<br>`Cor2G/Part1/DistInst:Cor2G.P1Inst.Bb_conc, Cor2G.P1Inst.D10F, Cor2G.P1Inst.D4F, Cor2G.P1Inst.DdF, Cor2G.P1Inst.DdF_ge_one, Cor2G.P1Inst.DdF_le_pow, Cor2G.P1Inst.DdF_ratio, Cor2G.P1Inst.E3_mono, Cor2G.P1Inst.LkF, Cor2G.P1Inst.LkF_empty, Cor2G.P1Inst.LkF_nonneg, Cor2G.P1Inst.N3F, Cor2G.P1Inst.P1DistPostResidual, Cor2G.P1Inst.PRJ_of, Cor2G.P1Inst.PRT_of, Cor2G.P1Inst.PeF, Cor2G.P1Inst.PeF_empty, Cor2G.P1Inst.PeF_nonneg, Cor2G.P1Inst.QF, Cor2G.P1Inst.QF_decomp, Cor2G.P1Inst.QF_mono, Cor2G.P1Inst.QF_nonneg, Cor2G.P1Inst.QF_sup, Cor2G.P1Inst.SCcJ_of, Cor2G.P1Inst.WJF, Cor2G.P1Inst.WJF_meas, Cor2G.P1Inst.WJF_nonneg, Cor2G.P1Inst.WTF, Cor2G.P1Inst.WTF_empty, Cor2G.P1Inst.WTF_nonneg, Cor2G.P1Inst.chi2F, Cor2G.P1Inst.chi2F_nonneg, Cor2G.P1Inst.cor2g_part1_dist_of_residual, Cor2G.P1Inst.crF, Cor2G.P1Inst.ctrF, Cor2G.P1Inst.ctrF_le, Cor2G.P1Inst.delta_nonneg_of_E3, Cor2G.P1Inst.e2F, Cor2G.P1Inst.e2F_eq, Cor2G.P1Inst.eMeF, Cor2G.P1Inst.eMeF_le, Cor2G.P1Inst.eMeF_nonneg, Cor2G.P1Inst.excF, Cor2G.P1Inst.inputs_mkRed, Cor2G.P1Inst.mkRed, Cor2G.P1Inst.mu2F, Cor2G.P1Inst.mu2F_nonneg, Cor2G.P1Inst.muc_eq, Cor2G.P1Inst.noexc_of, Cor2G.P1Inst.penQ, Cor2G.P1Inst.penQ_nonneg, Cor2G.P1Inst.rV, Cor2G.P1Inst.rV_le_LkF, Cor2G.P1Inst.sEF, Cor2G.P1Inst.sy2F, Cor2G.P1Inst.sy2F_eq, Cor2G.P1Inst.th0, Cor2G.P1Inst.th2F, Cor2G.P1Inst.th2F_nonneg, Cor2G.P1Inst.ycV, Cor2G.P1Inst.ycV_dot, Cor2G.P1Inst.ycV_eq`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.Fcap, Cor2G.P1PostResid.Fcap_eq, Cor2G.P1PostResid.Glo_aux, Cor2G.P1PostResid.Gup_aux, Cor2G.P1PostResid.QF_eq, Cor2G.P1PostResid.Zc, Cor2G.P1PostResid.Zc_eq, Cor2G.P1PostResid.Zc_lt_top, Cor2G.P1PostResid.Zc_pos, Cor2G.P1PostResid.chiDF, Cor2G.P1PostResid.chiDF_emb, Cor2G.P1PostResid.chiDF_nonneg, Cor2G.P1PostResid.chiM_aux, Cor2G.P1PostResid.chi_joint, Cor2G.P1PostResid.colSub_Xmat, Cor2G.P1PostResid.cor2g_part1_dist_uncond, Cor2G.P1PostResid.ctrF_nonneg, Cor2G.P1PostResid.dH_le_dHdF, Cor2G.P1PostResid.dH_le_one', Cor2G.P1PostResid.dH_nonneg', Cor2G.P1PostResid.dH_sq_le_window, Cor2G.P1PostResid.dHdF, Cor2G.P1PostResid.dHdF_nonneg, Cor2G.P1PostResid.dHdF_not, Cor2G.P1PostResid.dHdF_of, Cor2G.P1PostResid.dHdF_sq, Cor2G.P1PostResid.domination, Cor2G.P1PostResid.ellF, Cor2G.P1PostResid.ell_eq, Cor2G.P1PostResid.emb, Cor2G.P1PostResid.hret_of, Cor2G.P1PostResid.inner_joint, Cor2G.P1PostResid.insample_le, Cor2G.P1PostResid.kappaF, Cor2G.P1PostResid.kappaF_pos, Cor2G.P1PostResid.lintegral_postF, Cor2G.P1PostResid.mS_eq_K0n, Cor2G.P1PostResid.meas_fittedMean', Cor2G.P1PostResid.measurable_GS, Cor2G.P1PostResid.measurable_GS', Cor2G.P1PostResid.measurable_chiDF, Cor2G.P1PostResid.measurable_ctr, Cor2G.P1PostResid.measurable_dHdF, Cor2G.P1PostResid.measurable_emb, Cor2G.P1PostResid.measurable_joint', Cor2G.P1PostResid.measurable_lik', Cor2G.P1PostResid.measurable_muErrF, Cor2G.P1PostResid.measurable_qF, Cor2G.P1PostResid.measurable_slabDens', Cor2G.P1PostResid.mem_Fcap_iff, Cor2G.P1PostResid.mstd, Cor2G.P1PostResid.muErrF, Cor2G.P1PostResid.muErrF_emb, Cor2G.P1PostResid.muErrF_nonneg, Cor2G.P1PostResid.postF, Cor2G.P1PostResid.postF_model, Cor2G.P1PostResid.postF_out, Cor2G.P1PostResid.postF_slice, Cor2G.P1PostResid.postF_univ, Cor2G.P1PostResid.postFacts_holds, Cor2G.P1PostResid.postProbCap_le_postF, Cor2G.P1PostResid.qF, Cor2G.P1PostResid.qF_nonneg, Cor2G.P1PostResid.retained_univ, Cor2G.P1PostResid.rho, Cor2G.P1PostResid.setLIntegral_slice, Cor2G.P1PostResid.slice_ne_top, Cor2G.P1PostResid.slice_v, Cor2G.P1PostResid.sy_pos_of, Cor2G.P1PostResid.vDF_emb, Cor2G.P1PostResid.ycV_eq`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.D11_of, Cor2G.P1SelInst.D1Q_of, Cor2G.P1SelInst.D5_of, Cor2G.P1SelInst.P1SelResidInstantiation, Cor2G.P1SelInst.PS, Cor2G.P1SelInst.QSr, Cor2G.P1SelInst.QSr_mono, Cor2G.P1SelInst.QSr_nonneg, Cor2G.P1SelInst.RSr, Cor2G.P1SelInst.S0_mem_Omega, Cor2G.P1SelInst.SelResid, Cor2G.P1SelInst.VSr, Cor2G.P1SelInst.VSr_nonneg, Cor2G.P1SelInst.bbr, Cor2G.P1SelInst.bbr_eq_mul, Cor2G.P1SelInst.bbr_pos, Cor2G.P1SelInst.ellr, Cor2G.P1SelInst.ellr_eq, Cor2G.P1SelInst.ellr_pos, Cor2G.P1SelInst.ellr_ratio, Cor2G.P1SelInst.mS_eq_K0, Cor2G.P1SelInst.post_le_of, Cor2G.P1SelInst.pret_eq_of_allRet, Cor2G.P1SelInst.resid_dot, Cor2G.P1SelInst.retained_eq_univ, Cor2G.P1SelInst.sy_pos_of_not_exc, Cor2G.P1SelInst.sy_sq_eq, Cor2G.P1SelInst.sy_sq_ystd, Cor2G.P1SelInst.two_bbr_add, Cor2G.P1SelInst.yc2, Cor2G.P1SelInst.yc2_nonneg`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.D10_of, Cor2G.P1SelResid.D6_of, Cor2G.P1SelResid.DelF, Cor2G.P1SelResid.NSF, Cor2G.P1SelResid.QSr_eq_QF, Cor2G.P1SelResid.RS_le_of, Cor2G.P1SelResid.RSr_eq, Cor2G.P1SelResid.VSr_eq, Cor2G.P1SelResid.WGF, Cor2G.P1SelResid.WGF_nonneg, Cor2G.P1SelResid.Xr, Cor2G.P1SelResid.cor2g_part1_select_uncond, Cor2G.P1SelResid.coreIn_Xr, Cor2G.P1SelResid.gramE2_of, Cor2G.P1SelResid.nebF, Cor2G.P1SelResid.selResid_at, Cor2G.P1SelResid.sqrtV_of, Cor2G.P1SelResid.th2j, Cor2G.P1SelResid.ycV_eq_smul, Cor2G.P1SelResid.yc_le_of`<br>`Cor2G/Part1/Select:Cor2G.P1Sel.BF, Cor2G.P1Sel.Flam, Cor2G.P1Sel.Flam_S0, Cor2G.P1Sel.Flam_union, Cor2G.P1Sel.G4, Cor2G.P1Sel.Gn, Cor2G.P1Sel.Jsamp, Cor2G.P1Sel.P1SelAt, Cor2G.P1Sel.P1SelInputs, Cor2G.P1Sel.PR_add_le, Cor2G.P1Sel.S2c, Cor2G.P1Sel.S4, Cor2G.P1Sel.S5, Cor2G.P1Sel.S6, Cor2G.P1Sel.U2, Cor2G.P1Sel.U3, Cor2G.P1Sel.Ups, Cor2G.P1Sel.Ups_nonneg, Cor2G.P1Sel.Zn, Cor2G.P1Sel.cor2g_part1_select_reduced, Cor2G.P1Sel.eq3_1, Cor2G.P1Sel.good_bound, Cor2G.P1Sel.lem3_2, Cor2G.P1Sel.lem3_3a, Cor2G.P1Sel.lem3_5, Cor2G.P1Sel.super_bound, Cor2G.P1Sel.tailEv, Cor2G.P1Sel.under_bound, Cor2G.P1Sel.upsTerm, Cor2G.P1Sel.upsTerm_nonneg`<br>`Cor2G/Part1/Tools:Cor2G.E3_block_displays, Cor2G.X_eq_blockB_mul, Cor2G.blockB, Cor2G.blockB_eq_X, Cor2G.blockB_gram, Cor2G.blockB_tr_resC, Cor2G.blockGhat, Cor2G.blockMean, Cor2G.blockMean_eq, Cor2G.blockRow, Cor2G.blockRow_eq, Cor2G.blockSecond, Cor2G.lemE3_i, Cor2G.lemE3_ii, Cor2G.lemE3_ii_consequences, Cor2G.lemE3_ii_events, Cor2G.lemE3_prob, Cor2G.lemE3_subset_EdesPlus, Cor2G.lemPR, Cor2G.lemPR_full, Cor2G.lemSC_cumulant, Cor2G.lemSC_tail, Cor2G.lemSC_trunc_mgf, Cor2G.measurable_scoreSum, Cor2G.prMt, Cor2G.prMt_mul_prN, Cor2G.prMt_stack_col, Cor2G.prN, Cor2G.pr_block_bounds, Cor2G.quad_blockSecond_sub_one, Cor2G.resBar, Cor2G.resC, Cor2G.resVec, Cor2G.zeta_sub_mean`<br>`Cor2G/Part2/Bridge:Cor2G.P2Bridge.cor2g_part2_dist_fg0_uncond, Cor2G.P2Bridge.cor2g_part2_dist_fgh_uncond, Cor2G.P2Bridge.cor2g_part2_dist_fj_uncond, Cor2G.P2Bridge.cor2g_part2_select_fg0_uncond, Cor2G.P2Bridge.cor2g_part2_select_fgh_uncond, Cor2G.P2Bridge.cor2g_part2_select_fj_uncond, Cor2G.P2Bridge.transferIneqK_to_smcbvs`<br>`Cor2G/Part2/Defs:Cor2G.TransferIneqK, Cor2G.gramHn, Cor2G.rowAug`<br>`Cor2G/Part2/FGKernelStep:Cor2G.FGK.gramHn_rowMix, Cor2G.FGK.linData, Cor2G.FGK.measurable_gramHn, Cor2G.FGK.measurable_rowAug, Cor2G.FGK.rowAug_rowMix, Cor2G.FGK.rowLaw_eq_rowFn, Cor2G.FGK.rowMix, Cor2G.prop_family_fg_implies_K_of_rep, Cor2G.prop_family_fj_implies_K_uncond`<br>`Cor2G/Part2/FGReductions:Cor2G.blp_unique, Cor2G.core_reduction, Cor2G.fg0_implies_fg, Cor2G.fgh_implies_fg`<br>`Cor2G/Part2/FGStepRep:Cor2G.FGS.dataFG, Cor2G.FGS.repr_G_eq, Cor2G.FGS.repr_P_eq, Cor2G.FGS.rowLaw_eq_rowGF, Cor2G.fgStepRep_of_familyFG, Cor2G.prop_family_fg_implies_K`<br>`Cor2G/Part2/FamilyFG:Cor2G.FGStepRep, Cor2G.prop_family_fg_implies_K_of_steps`<br>`Cor2G/Part2/FamilyFJ:Cor2G.FJ.FJKernelLemma, Cor2G.FJ.FJKernelRep, Cor2G.FJ.prop_family_fj_implies_K, Cor2G.FJ.prop_family_fj_implies_K_of_dens`<br>`Cor2G/Proof:cor2g_part1_dist, cor2g_part1_select, cor2g_part2_dist_fg0, cor2g_part2_dist_fgh, cor2g_part2_dist_fj, cor2g_part2_select_fg0, cor2g_part2_select_fgh, cor2g_part2_select_fj`<br>`Cor2G/RefAndTransfer:CandidateProjection.toRefGL, CandidateProjection.toRefSel, ExcH_gramHn, OmegaH_gramHn, Psi1_event, Psi1_gramHn, Psi2_event, Psi2_gramHn, Psi3_event, Psi3_gramHn, PsiG_gramHn, TransferIneqK, augCol, augCol_I0, augCol_Ix, augCol_Iy, augRow, augRow_I0, augRow_Ix, augRow_Iy, cenH_gramHn, dHH_gramHn, dcolH_gramHn, gramHn, gramHn_I0, gramHn_I0_I0, gramHn_I0_Ix, gramHn_I0_Iy, gramHn_Ix_Ix, gramHn_Ix_Iy, gramHn_Iy_Iy, gramHn_apply, gramHn_eq_smul, gramHn_symm, gramSH_gramHn, jointH_gramHn, measurable_augRow, ne_zero_of_not_exc, postNum_eq_numH, retainedH_gramHn, rssH_gramHn, syH_gramHn, transfer_event, transfer_part2_dist, transfer_part2_select, xbarH_gramHn, xySH_gramHn, ybarH_gramHn, yyH_gramHn`<br>`Cor2G/Statement:CandidateProjection, IsHPMCap, IsThm1DistConst, mpmCap, pipCap, postModelCap, postProbCap`<br>`Design/B1:B1b_pret, B1b_retained, E1D, dcol_ne_zero_of_E1, dcol_sq_div, muVec, thetaVec`<br>`Design/B2:DG_of_Edes, E1, E2, Edes, FW_of_Edes, Xmat, gram_floor, gram_floor_one, zrow, zrow_sub_mean`<br>`Design/BR:BR_C_floor, BR_E, E0, EdesPlus, Xmat_mulVec_theta, muVec_eq_sigU, sigU, sum_muVec_sq`<br>`Design/LDes:mem_E1D_of_E1`<br>`Hellinger/Basic:dH`<br>`Hellinger/FitCent:centMean, fitCent`<br>`Hellinger/Reduction:fitCent_eq, ybar_model`<br>`Model/Truth:TruthSeq.iidLaw`<br>`Scale/Basic:affineY, affineY_scaleY, dcol_affineY, exceptional_affineY, isConstVec_affineY, joint_affineY, lik_affineY, postNum_affineY, pret_affineY, scaleY, sy_affineY, xbar_affineY, ybar_affineY, yraw_affineY, ystd_affineY`<br>`Scale/Hellinger:betaOrig_affineY, dH_affine, fittedMean_affineY, sigma2Orig_affineY`<br>`ThmS/Statement:SelAssumptions`<br>`ThmS/Summaries:TS.one_le_of_not_exceptional, TS.one_sub_pip_le`<br>**M** `Cor2/Counterexamples:Cor2CE.candGR_of_gram, Cor2CE.ce1_candGR, Cor2CE.ce2_candGR, cand_betaMin_not_implied, cand_sparsity_not_implied`<br>`Cor2/LemmaR:CandGaussianResidual.Pstar_prob, CandGaussianResidual.blp_unique, CandGaussianResidual.candLaw_eq, CandGaussianResidual.hpm_mpm_of_outerExpLE, CandGaussianResidual.integrable_lossExact, CandGaussianResidual.integral_lossExact_le_of_outerExpLE, CandGaussianResidual.map_DnC_eq_iidLaw, CandGaussianResidual.measure_preimage_eq_iidLaw, CandGaussianResidual.measure_preimage_le_iidLaw, CandGaussianResidual.memLp_candRes, CandGaussianResidual.memLp_y, CandGaussianResidual.outerExpLE_comp, CandGaussianResidual.px_memLp, CandGaussianResidual.res_mean_zero, CandGaussianResidual.res_orth, CandGaussianResidual.res_var_eq, CandGaussianResidual.rowLaw_eq, CandGaussianResidual.toCandidateProjection, CandGaussianResidual.toGaussianLinearModel, CandGaussianResidual.toGaussianLinearModel_map, CandGaussianResidual.toSelAssumptions, CandGaussianResidual.var_pos, Cor2.Px_eq_map_of_candGaussianResidual, Cor2.candProjectData_apply, Cor2.full_to_cand_boundedSNR, Cor2.lossExact_le_one, Cor2.lossExact_nonneg, Cor2.measurable_lossExact`<br>`Cor2/NonVacuity:Cor2NV.PstarGen, Cor2NV.residual_gen, PstarNull, PstarOV, null_candGaussianResidual, null_target_witness, omitted_predictor_witness, ov_candGaussianResidual`<br>`Cor2/Proof:Cor2.cor_many_dist_uncond, Cor2.cor_many_dist_window_uncond, Cor2.cor_many_select_uncond, Cor2.pstar_setOf_le, cor_many_dist, cor_many_dist_window, cor_many_select`<br>`Cor2/Statement:CandGaussianResidual, candProjectData`<br>`Dist/Dist1/Meas:D1.meas_XSθ, D1.meas_Xstd, D1.meas_dcol, D1.meas_gram, D1.meas_gram1, D1.meas_isConstVec, D1.meas_joint, D1.meas_lik, D1.meas_mem_Omega, D1.meas_modelPrior, D1.meas_postNum, D1.meas_pret, D1.meas_slabDens, D1.meas_sy, D1.meas_xbar, D1.meas_xcol, D1.meas_ybar, D1.meas_yraw, D1.meas_ystd`<br>`ThmS/Integrate:TS.PD.lossExact_le_one, TS.PD.meas_exceptional, TS.PD.meas_postProb_model`<br>`ThmS/Statement:lossExact`<br>**P** `Cor2G/Part1/Adapters:Cor2G.P1Bridge.corrPosDefHyp_of_cp`<br>`Cor2G/Part1/Tools:Cor2G.scoreSum_cond_sq_le_union, Cor2G.scoreSum_orth_eq, Cor2G.scoreSum_sq_eq_add_cond, Cor2G.scoreSum_union_sq_eq`<br>**T3** `Dist/LemmaX/CondLaw:LX.modelMass, LX.postNum_eq_sum`<br>`Hellinger/Reduction:measurable_fittedMean`<br>`ThmM/LimitsF2:ThmM.ZmatUniv, ThmM.Zmat_eq_submatrix, ThmM.dcol_eq_sqrt, ThmM.dcol_sq_eq, ThmM.gram_apply_eq, ThmM.gram_univ_quad, ThmM.rssRaw_empty, ThmM.rssRaw_eq_schur, ThmM.sampleCorrX, ThmM.sampleCovX, ThmM.sampleCovXS, ThmM.sampleCovXSy, ThmM.sampleCovXY, ThmM.sampleGamma, ThmM.sampleGammaUniv, ThmM.sampleGammaUniv_eq, ThmM.sampleGamma_quad, ThmM.sy_eq_sqrt`<br>`ThmM/PartI:ThmM.gram_quad_of_univ, ThmM.postNum_le_postNum_univ, ThmM.postProb_hellinger_le_split, ThmM.postProb_le_add_sum, ThmM.postProb_nonneg`<br>`ThmM/PartII:ThmM.log_scoreW, ThmM.postModel_le_exp, ThmM.postProb_model_eq_sum, ThmM.postProb_univ_eq_one, ThmM.scoreW_pos`<br>`ThmM/PostP:ThmM.BS, ThmM.KS, ThmM.KS_det_ne_zero, ThmM.KS_mulVec_betaBar, ThmM.KS_mulVec_div, ThmM.PsiV, ThmM.PsiV_eq, ThmM.PsiV_nonneg, ThmM.betaBar, ThmM.betaBar_eq, ThmM.betaBar_eq_betaOrig, ThmM.condMeanV, ThmM.condVarV, ThmM.delta_sq_le, ThmM.draw_hell_sq_le, ThmM.eN, ThmM.eN_nonneg, ThmM.ex_delta_sq_le, ThmM.gram_quad_empty, ThmM.gram_quad_of_le_lambdaMin, ThmM.hatCSy, ThmM.hatSigmaS, ThmM.hellMeanBound, ThmM.hellMeanBound_nonneg, ThmM.integrable_PsiV, ThmM.integral_PsiV, ThmM.joint_nonneg, ThmM.kappaN, ThmM.kappaN_nonneg, ThmM.lintegral_ig_PsiV, ThmM.lintegral_joint_theta, ThmM.meanErr, ThmM.meanErr_nonneg, ThmM.postProb_slice_hellinger_le, ThmM.quad_Hmat_ge, ThmM.sum_betaOrig_sub_sq, ThmM.theta_lintegral_le`<br>`ThmM/ScoreF1:ThmM.Aof_mulVec_apply, ThmM.IsRegular, ThmM.Zmat, ThmM.Zmat_mulVec, ThmM.Zmat_theta0, ThmM.dot_Zmat_eq_zero, ThmM.gram_rayleigh, ThmM.isRegular_Omega, ThmM.isRegular_capK, ThmM.isRegular_not_exceptional, ThmM.isRegular_pret, ThmM.isRegular_retained, ThmM.lemma_F1_i, ThmM.lemma_F1_ii, ThmM.lemma_F1_ii_lower, ThmM.lemma_F1_ii_upper, ThmM.lemma_F1_iii, ThmM.lemma_F1_o, ThmM.mS_eq_mConst, ThmM.postModel_eq_general, ThmM.postModel_eq_ratio, ThmM.postNum_model_eq, ThmM.rssRaw, ThmM.rssRaw_antitone, ThmM.rssRaw_eq_proj_Zmat, ThmM.rssRaw_eq_sy_sq_mul_rssStd, ThmM.rssRaw_sub_le_proj_Zmat, ThmM.rssStd, ThmM.rssStd_eq, ThmM.scoreW, ThmM.sum_Aof_mulVec, ThmM.sum_xstd, ThmM.sum_ycVec, ThmM.theta0, ThmM.ycVec, ThmM.ystd_dot_self, ThmM.ystd_eq_smul`<br>`ThmM/Statement:dH_mis, prefixData`<br>**T4** `Thm4/Positive:Thm4.Positive.Gbar_le_one_of_mem_Omega, Thm4.Positive.Gbar_pos, Thm4.Positive.Kc_eq, Thm4.Positive.Mn_eq_exp_dMax_div, Thm4.Positive.Z0bar_pos, Thm4.Positive.Zev_eq_mS_empty_mul_Z0bar_mul_pi0_exp_d, Thm4.Positive.Zev_pos, Thm4.Positive.existsUnique_isSuccMax_D, Thm4.Positive.exp_dFunc_eq, Thm4.Positive.gamma0_pos, Thm4.Positive.gammaPhi_one_eq, Thm4.Positive.gammaPhi_pos_of_mem_Omega, Thm4.Positive.gammaPhi_zero, Thm4.Positive.hpmPost_eq_of_mem_scored, Thm4.Positive.hpmPost_mem_Omega, Thm4.Positive.isSuccMax_hpmPost, Thm4.Positive.mS_pos_of_valid, Thm4.Positive.mem_mpmPost_iff, Thm4.Positive.modelGt_asymm, Thm4.Positive.modelGt_irrefl, Thm4.Positive.modelGt_trans, Thm4.Positive.modelGt_trichotomous, Thm4.Positive.modelPrior_pos_of_mem_Omega, Thm4.Positive.muT_eq_zero_of_not_mem, Thm4.Positive.muT_last_eq_piPost, Thm4.Positive.muT_mul_Gbar_eq, Thm4.Positive.muT_nonneg, Thm4.Positive.muT_pos_of_mem_Omega, Thm4.Positive.muT_sum_eq_one, Thm4.Positive.muT_zero_eq_pi0, Thm4.Positive.one_le_Mn, Thm4.Positive.one_le_n, Thm4.Positive.pi0_eq_zero_of_not_mem, Thm4.Positive.pi0_mul_exp_d_sub_dMax_sum, Thm4.Positive.pi0_nonneg, Thm4.Positive.pi0_pos_of_mem_Omega, Thm4.Positive.pi0_sum_eq_one, Thm4.Positive.piPost_div_pi0_eq, Thm4.Positive.piPost_div_pi0_le_Mn, Thm4.Positive.piPost_eq, Thm4.Positive.piPost_le_Mn_mul_pi0, Thm4.Positive.piPost_nonneg, Thm4.Positive.piPost_pos_of_mem_Omega, Thm4.Positive.piPost_sum_eq_one, Thm4.Positive.pipPost_eq_sum, Thm4.Positive.pipPost_mem_Icc, Thm4.Positive.pret_eq, Thm4.Positive.prod_Gbar_eq, Thm4.Positive.qPhi_one_eq_piPost, Thm4.Positive.qPhi_sum_eq_one, Thm4.Positive.qPhi_zero_eq_pi0, Thm4.Positive.rRatio_empty, Thm4.Positive.rRatio_pos, Thm4.Positive.retained_eq_univ, Thm4.Positive.succMax_eq_of_mem_subset, Thm4.Positive.sum_gammaPhi_pos`<br>`Thm4/PosteriorOrderCore:Thm4.PosOrderCore.Mn, Thm4.PosOrderCore.Mn_eq_exp_dMax_div, Thm4.PosOrderCore.Z0bar, Thm4.PosOrderCore.Z0bar_pos, Thm4.PosOrderCore.Zev, Thm4.PosOrderCore.Zev_eq_mS_empty_mul_Z0bar_mul_pi0_exp_d, Thm4.PosOrderCore.Zev_pos, Thm4.PosOrderCore.dFunc, Thm4.PosOrderCore.dMax, Thm4.PosOrderCore.exp_dFunc_eq, Thm4.PosOrderCore.gamma0, Thm4.PosOrderCore.gamma0_pos, Thm4.PosOrderCore.gammaPhi, Thm4.PosOrderCore.gammaPhi_one_eq, Thm4.PosOrderCore.gammaPhi_pos_of_mem_Omega, Thm4.PosOrderCore.gammaPhi_zero, Thm4.PosOrderCore.mS_pos_of_valid, Thm4.PosOrderCore.modelPrior_pos_of_mem_Omega, Thm4.PosOrderCore.one_le_Mn, Thm4.PosOrderCore.pi0, Thm4.PosOrderCore.pi0_eq_zero_of_not_mem, Thm4.PosOrderCore.pi0_nonneg, Thm4.PosOrderCore.pi0_pos_of_mem_Omega, Thm4.PosOrderCore.pi0_sum_eq_one, Thm4.PosOrderCore.piPost, Thm4.PosOrderCore.piPost_div_pi0_eq, Thm4.PosOrderCore.piPost_div_pi0_le_Mn, Thm4.PosOrderCore.piPost_le_Mn_mul_pi0, Thm4.PosOrderCore.pipPost, Thm4.PosOrderCore.pipPost_eq_sum, Thm4.PosOrderCore.pipPost_mem_Icc, Thm4.PosOrderCore.postNum_univ_toReal, Thm4.PosOrderCore.postProb_model_event, Thm4.PosOrderCore.postProb_singleton_eq, Thm4.PosOrderCore.postProb_singleton_pos, Thm4.PosOrderCore.postProb_sum_eq_one, Thm4.PosOrderCore.pret_eq, Thm4.PosOrderCore.qPhi, Thm4.PosOrderCore.qPhi_one_eq_piPost, Thm4.PosOrderCore.qPhi_sum_eq_one, Thm4.PosOrderCore.qPhi_zero_eq_pi0, Thm4.PosOrderCore.rRatio, Thm4.PosOrderCore.rRatio_empty, Thm4.PosOrderCore.rRatio_pos, Thm4.PosOrderCore.retained_eq_univ, Thm4.PosOrderCore.start_exp_mean_pos, Thm4.PosOrderCore.sum_gammaPhi_one, Thm4.PosOrderCore.sum_gammaPhi_one_start, Thm4.PosOrderCore.sum_gammaPhi_pos`<br>`Thm4/Proof:thm_smc_guarded, thm_smc_part1, thm_smc_part2, thm_smc_part3, thm_smc_part4, thm_smc_part5, thm_smc_random_calib_asymp, thm_smc_random_calib_fixedN`<br>`Thm4/Statement:AllErrLE, AnyErrGt, D0Table, FTable, GammaOp, GammaOpT, Gbar, GuardedSpec, Hback, IsSuccMax, KTker, Kc, Kker, Mn, Qop, QopT, Rker, ScoredSpec, ValidData, Vtil, VtilPool, Wpool, Wr, Z0bar, Zev, ZhatPool, condLawIsland, condLawPool, dFunc, dMax, drawBackward, drawBlockSizes, drawRound, drawStep, drawSubsets, eBlock, fVec, gamma0, gammaPhi, hRec, hpmPost, islandRun, iterBack, modelGt, mpmHat, mpmPost, muT, oProb, pi0, piBar, piPost, pipHatPool, pipHatR, pipPost, qPhi, rRatio, runSteps, sigmaMat, stageStep, stepProb, termStep, zetaT` |
| `Model/Data:xcol` | M 28 | 1 | **M, F, P, T3, T4** `Model/Data:Xstd, dcol, retained, xbar`<br>**M, F, P** `Cor2G/Part1/DistInst:Cor2G.P1Inst.muc_eq, Cor2G.P1Inst.ycV_eq`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.dH_sq_le_window`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.S0_mem_Omega, Cor2G.P1SelInst.SelResid, Cor2G.P1SelInst.pret_eq_of_allRet, Cor2G.P1SelInst.retained_eq_univ`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.gramE2_of`<br>`Cor2G/Part1/Tools:Cor2G.lemE3_ii_events`<br>`Cor2G/RefAndTransfer:augCol_Ix, gramHn_Ix_Ix, gramHn_Ix_Iy`<br>`Design/B1:muVec`<br>`Design/B2:gram_floor_one, zrow, zrow_sub_mean`<br>`Design/BR:muVec_eq_sigU`<br>`Hellinger/FitCent:centMean`<br>`Hellinger/Reduction:ybar_model`<br>**M** `Dist/Dist1/Meas:D1.meas_dcol, D1.meas_isConstVec, D1.meas_mem_Omega, D1.meas_pret, D1.meas_xcol`<br>**T3** `ThmM/LimitsF2:ThmM.dcol_eq_sqrt, ThmM.dcol_sq_eq, ThmM.gram_apply_eq, ThmM.rssRaw_eq_schur, ThmM.sampleCovX, ThmM.sampleCovXY`<br>`ThmM/PartIII:ThmM.yraw_eq_Zmat_S0C_add_uVec`<br>`ThmM/PostP:ThmM.hatCSy, ThmM.hatSigmaS`<br>`ThmM/ScoreF1:ThmM.Zmat, ThmM.Zmat_mulVec, ThmM.Zmat_theta0, ThmM.dot_Zmat_eq_zero, ThmM.isRegular_retained, ThmM.sum_xstd`<br>**T4** `Thm4/PosteriorOrderCore:Thm4.PosOrderCore.pret_eq, Thm4.PosOrderCore.retained_eq_univ`<br>`Thm4/Statement:ValidData` |
| `Model/Data:yraw` | M 31 | 1 | **M, F, P, T3, T4** `Model/Data:sy, ybar, ystd`<br>**M, F, P, T3** `Model/Data:Exceptional`<br>**M, F, P** `Cor2G/Part1/DistInst:Cor2G.P1Inst.ycV, Cor2G.P1Inst.ycV_dot, Cor2G.P1Inst.ycV_eq`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.dH_sq_le_window`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.sy_sq_eq, Cor2G.P1SelInst.sy_sq_ystd`<br>`Cor2G/RefAndTransfer:augCol_Iy, gramHn_Ix_Iy, gramHn_Iy_Iy`<br>`Hellinger/Reduction:ybar_model`<br>`Scale/Basic:isConstVec_affineY, yraw_affineY, ystd_affineY`<br>**M** `Dist/Dist1/Meas:D1.meas_sy, D1.meas_yraw`<br>`ThmS/Integrate:TS.PD.meas_exceptional`<br>**T3** `ThmM/LimitsF2:ThmM.rssRaw_eq_schur, ThmM.sampleCovXY, ThmM.sy_eq_sqrt`<br>`ThmM/PartIII:ThmM.yraw_eq_Zmat_S0C_add_uVec`<br>`ThmM/PostP:ThmM.hatCSy`<br>`ThmM/ScoreF1:ThmM.isRegular_not_exceptional, ThmM.rssRaw_antitone, ThmM.rssRaw_eq_proj_Zmat, ThmM.rssRaw_sub_le_proj_Zmat, ThmM.sum_ycVec, ThmM.ycVec, ThmM.ystd_dot_self`<br>**T4** `Thm4/Statement:ValidData` |
| `Model/Data:smean` | M 34 | 1 | **M, F, P, T3, T4** `Model/Data:ssd, xbar, ybar`<br>**M, F, P** `Cor2G/Part1/DistInst:Cor2G.P1Inst.eq_smean_of_ssd_zero, Cor2G.P1Inst.muc_eq, Cor2G.P1Inst.ssd_eq_zero_of_const, Cor2G.P1Inst.ycV_dot, Cor2G.P1Inst.ycV_eq`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.dH_sq_le_window, Cor2G.P1PostResid.ssd_pos''`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.ssd_pos'`<br>`Cor2G/Part1/Tools:Cor2G.lemE3_ii_events`<br>`Cor2G/RefAndTransfer:cenH_gramHn, gramHn_I0, gramHn_I0_I0, isConstVec_iff_sum, sum_centred_mul_eq, sum_eq_mul_smean`<br>`Design/B1:ssd_const`<br>`Design/B2:zrow_sub_mean`<br>`Design/BR:E0, muVec_eq_sigU, sum_muVec_sq`<br>`Hellinger/Reduction:ybar_model`<br>`Scale/Basic:smean_affine, ssd_affine`<br>**M** `Dist/Dist1/Meas:D1.meas_dcol, D1.meas_sy, D1.meas_xbar, D1.meas_ybar`<br>**T3** `ThmM/LimitsF2:ThmM.covCols, ThmM.covCols_eq, ThmM.lemma_F2_lim, ThmM.smean_prefix, ThmM.sum_eq_mul_smean, ThmM.tendsto_smean_mom, ThmM.tendsto_smean_rowExt`<br>`ThmM/ScoreF1:ThmM.not_isConstVec_of_ssd_pos, ThmM.sum_sub_smean, ThmM.ystd_dot_self` |
| `Model/Data:ssd` | M 37 | 1 | **M, F, P, T3, T4** `Model/Data:dcol, sy`<br>**M, F, P** `Cor2G/Part1/DistInst:Cor2G.P1Inst.eq_smean_of_ssd_zero, Cor2G.P1Inst.ssd_eq_zero_of_const, Cor2G.P1Inst.ycV_dot`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.ssd_pos''`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.ssd_pos', Cor2G.P1SelInst.sy_sq_eq`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.selResid_at`<br>`Cor2G/Part1/Tools:Cor2G.lemE3_ii_events`<br>`Cor2G/RefAndTransfer:dcolH_gramHn, syH_gramHn`<br>`Design/B1:sratio, ssd_const`<br>`Scale/Basic:ssd_affine`<br>**M** `Dist/Dist1/Meas:D1.meas_dcol, D1.meas_sy`<br>**T3** `ThmM/LimitsF2:ThmM.ssd_eq_sqrt_covCols`<br>`ThmM/ScoreF1:ThmM.not_isConstVec_of_ssd_pos, ThmM.ystd_dot_self` |
| `Model/Data:IsConstVec` | M 40 | 1 | **M, F, P, T3, T4** `Model/Data:retained`<br>**M, F, P, T3** `Model/Data:Exceptional`<br>**M, F, P** `Cor2G/Part1/DistInst:Cor2G.P1Inst.ssd_eq_zero_of_const`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.ssd_pos''`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.S0_mem_Omega, Cor2G.P1SelInst.SelResid, Cor2G.P1SelInst.pret_eq_of_allRet, Cor2G.P1SelInst.retained_eq_univ, Cor2G.P1SelInst.ssd_pos'`<br>`Cor2G/RefAndTransfer:isConstVec_iff_sum`<br>`Design/B1:ssd_const`<br>`Scale/Basic:isConstVec_affineY`<br>**M** `Dist/Dist1/Meas:D1.meas_isConstVec, D1.meas_mem_Omega, D1.meas_pret`<br>`ThmS/Integrate:TS.PD.meas_exceptional`<br>**T3** `ThmM/ScoreF1:ThmM.not_isConstVec_of_ssd_pos`<br>**T4** `Thm4/PosteriorOrderCore:Thm4.PosOrderCore.pret_eq, Thm4.PosOrderCore.retained_eq_univ`<br>`Thm4/Statement:ValidData` |
| `Model/Data:retained` | M 45 | 1 | **M, F, P, T3, T4** `Model/Data:pret`<br>`Prior/ModelPrior:Omega`<br>**M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.retained_univ`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.retained_eq_univ`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.selResid_at`<br>`Cor2G/RefAndTransfer:retainedH_gramHn`<br>`Design/B1:B1b_retained`<br>**M** `Dist/Dist1/Meas:D1.meas_mem_Omega, D1.meas_pret`<br>**T3** `ThmM/ScoreF1:ThmM.isRegular_retained`<br>**T4** `Thm4/Positive:Thm4.Positive.retained_eq_univ`<br>`Thm4/PosteriorOrderCore:Thm4.PosOrderCore.retained_eq_univ` |
| `Model/Data:pret` | M 48 | 1 | **M, F, P, T3, T4** `Prior/ModelPrior:Omega, modelPrior`<br>**M, F, P, T3** `Model/Data:Exceptional`<br>**M, F, P** `Cor2G/CapPosterior:CapAux.card_le_capK_of_mem, CapAux.modelPrior_pos, postProbCap_eq_postProb_of_capK_le`<br>`Cor2G/DetFacts:D11`<br>`Cor2G/Part1/DistInst:Cor2G.P1Inst.excF, Cor2G.P1Inst.noexc_of`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.Fcap_eq, Cor2G.P1PostResid.ell_eq, Cor2G.P1PostResid.hret_of, Cor2G.P1PostResid.mem_Fcap_iff, Cor2G.P1PostResid.postF_model, Cor2G.P1PostResid.postF_out, Cor2G.P1PostResid.retained_univ`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.D11_of, Cor2G.P1SelInst.ellr_eq, Cor2G.P1SelInst.ellr_ratio, Cor2G.P1SelInst.post_le_of, Cor2G.P1SelInst.pret_eq_of_allRet`<br>`Cor2G/Part1/Tools:Cor2G.lemE3_ii_consequences`<br>`Cor2G/RefAndTransfer:ExcH_gramHn, OmegaH_gramHn, jointH_gramHn`<br>`Design/B1:B1b_pret`<br>`Scale/Basic:pret_affineY`<br>**M** `Dist/Dist1/Meas:D1.meas_mem_Omega, D1.meas_pret`<br>`ThmS/Integrate:TS.PD.meas_exceptional`<br>**T3** `ThmM/ScoreF1:ThmM.isRegular_pret`<br>**T4** `Thm4/Positive:Thm4.Positive.pret_eq`<br>`Thm4/PosteriorOrderCore:Thm4.PosOrderCore.modelPrior_pos_of_mem_Omega, Thm4.PosOrderCore.pret_eq`<br>`Thm4/Statement:D0Table, Kc, drawBackward` |
| `Model/Data:Exceptional` | M 52 | 1 | **M, F, P, T3** `ThmS/Summaries:TS.hpm_mpm_of_half, TS.postProb_model_sub_le`<br>**M, F, P** `Cor2G/CapPosterior:cor2g_part1_pip_det, exceptional_scaleY, hpmCap_mpmCap_of_half, one_sub_pipCap_le, postProbCap_empty_incl`<br>`Cor2G/Part1/Bridge:Cor2G.P1Bridge.P1DistInstantiation, Cor2G.P1Bridge.cor2g_part1_dist_impl_of_inst, Cor2G.P1Bridge.cor2g_part1_select_impl_of_inst`<br>`Cor2G/Part1/DistInst:Cor2G.P1Inst.cor2g_part1_dist_of_residual, Cor2G.P1Inst.excF`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.cor2g_part1_dist_uncond`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.SelResid, Cor2G.P1SelInst.sy_pos_of_not_exc`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.cor2g_part1_select_uncond`<br>`Cor2G/Part1/Select:Cor2G.P1Sel.P1SelAt, Cor2G.P1Sel.P1SelInputs, Cor2G.P1Sel.cor2g_part1_select_reduced`<br>`Cor2G/Part2/Bridge:Cor2G.P2Bridge.cor2g_part2_dist_fg0_uncond, Cor2G.P2Bridge.cor2g_part2_dist_fgh_uncond, Cor2G.P2Bridge.cor2g_part2_dist_fj_uncond, Cor2G.P2Bridge.cor2g_part2_select_fg0_uncond, Cor2G.P2Bridge.cor2g_part2_select_fgh_uncond, Cor2G.P2Bridge.cor2g_part2_select_fj_uncond`<br>`Cor2G/Proof:cor2g_part1_dist, cor2g_part1_select, cor2g_part2_dist_fg0, cor2g_part2_dist_fgh, cor2g_part2_dist_fj, cor2g_part2_select_fg0, cor2g_part2_select_fgh, cor2g_part2_select_fj`<br>`Cor2G/RefAndTransfer:ExcH_gramHn, Psi1_event, Psi1_gramHn, Psi2_event, Psi2_gramHn, Psi3_event, Psi3_gramHn, PsiG_gramHn, ne_zero_of_not_exc, transfer_part2_dist, transfer_part2_select`<br>`Cor2G/Statement:IsThm1DistConst`<br>`Scale/Basic:exceptional_affineY`<br>`ThmS/Summaries:TS.one_le_of_not_exceptional, TS.one_sub_pip_le`<br>**M** `Cor2/LemmaR:CandGaussianResidual.hpm_mpm_of_outerExpLE`<br>`Cor2/Proof:Cor2.cor_many_dist_uncond, Cor2.cor_many_dist_window_uncond, Cor2.cor_many_select_uncond, cor_many_dist, cor_many_dist_window, cor_many_select`<br>`ThmS/Integrate:TS.PD.meas_exceptional`<br>`ThmS/Statement:lossExact`<br>**T3** `ThmM/PartII:ThmM.eventually_not_exceptional_of_mem_Omega0`<br>`ThmM/Proof:thm_mis`<br>`ThmM/ScoreF1:ThmM.isRegular_not_exceptional` |
| `Model/Data:xbar` | M 55 | 1 | **M, F, P, T3, T4** `Model/Data:Xstd`<br>**M, F, P, T3** `Posterior/Basic:fittedMean`<br>**M, F, P** `Cor2G/Part1/DistInst:Cor2G.P1Inst.muc_eq, Cor2G.P1Inst.ycV_eq`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.dH_sq_le_window`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.gramE2_of`<br>`Cor2G/Part1/Tools:Cor2G.zeta_sub_mean`<br>`Cor2G/RefAndTransfer:gramHn_I0_Ix, gramSH_gramHn, xbarH_gramHn, xySH_gramHn`<br>`Design/B1:muVec`<br>`Design/B2:gram_floor_one, zrow_sub_mean`<br>`Design/BR:muVec_eq_sigU`<br>`Hellinger/FitCent:centMean`<br>`Hellinger/Reduction:ybar_model`<br>`Scale/Basic:xbar_affineY`<br>**M** `Dist/Dist1/Meas:D1.meas_xbar`<br>**T3** `ThmM/LimitsF2:ThmM.gram_apply_eq, ThmM.lemma_F2_lim, ThmM.rssRaw_eq_schur, ThmM.sampleCovX, ThmM.sampleCovXY`<br>`ThmM/PartI:ThmM.tendsto_sumsq_xbar`<br>`ThmM/PostP:ThmM.eN, ThmM.eN_nonneg, ThmM.ex_delta_sq_le, ThmM.hatCSy, ThmM.hatSigmaS, ThmM.kappaN, ThmM.kappaN_nonneg`<br>`ThmM/ScoreF1:ThmM.Zmat_theta0, ThmM.dot_Zmat_eq_zero, ThmM.sum_xstd, ThmM.theta0` |
| `Model/Data:ybar` | M 58 | 1 | **M, F, P, T3, T4** `Model/Data:ystd`<br>**M, F, P, T3** `Posterior/Basic:fittedMean`<br>**M, F, P** `Cor2G/Part1/DistInst:Cor2G.P1Inst.ycV, Cor2G.P1Inst.ycV_dot, Cor2G.P1Inst.ycV_eq`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.sy_sq_eq, Cor2G.P1SelInst.sy_sq_ystd`<br>`Cor2G/RefAndTransfer:gramHn_I0_Iy, xySH_gramHn, ybarH_gramHn, yyH_gramHn`<br>`Hellinger/Reduction:ybar_model`<br>`Scale/Basic:ybar_affineY, ystd_affineY`<br>**M** `Dist/Dist1/Meas:D1.meas_ybar`<br>**T3** `ThmM/LimitsF2:ThmM.lemma_F2_lim, ThmM.rssRaw_eq_schur, ThmM.sampleCovXY`<br>`ThmM/PartI:ThmM.tendsto_eN`<br>`ThmM/PostP:ThmM.eN, ThmM.ex_delta_sq_le, ThmM.hatCSy`<br>`ThmM/ScoreF1:ThmM.Zmat_theta0, ThmM.theta0, ThmM.ycVec, ThmM.ystd_dot_self` |
| `Model/Data:dcol` | M 61 | 1 | **M, F, P, T3, T4** `Model/Data:Xstd`<br>**M, F, P, T3** `Posterior/Basic:betaOrig`<br>**M, F, P** `Cor2G/Part1/DistInst:Cor2G.P1Inst.muc_eq`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.gramE2_of`<br>`Cor2G/Part1/Tools:Cor2G.X_eq_blockB_mul, Cor2G.blockB_eq_X, Cor2G.lemE3_ii_consequences, Cor2G.lemE3_ii_events, Cor2G.lemPR, Cor2G.lemPR_full, Cor2G.prMt, Cor2G.prMt_mul_prN, Cor2G.prMt_stack_col, Cor2G.prN, Cor2G.zeta_sub_mean`<br>`Cor2G/RefAndTransfer:dcolH_gramHn`<br>`Design/B1:dcol_ne_zero_of_E1, dcol_sq_div, thetaVec`<br>`Design/B2:E1, gram_floor_one`<br>`Design/BR:BR_C_floor, Xmat_mulVec_theta`<br>`Design/LDes:mem_E1D_of_E1`<br>`Scale/Basic:dcol_affineY`<br>**M** `Dist/Dist1/Meas:D1.meas_dcol`<br>**T3** `ThmM/LimitsF2:ThmM.dcol_eq_sqrt, ThmM.dcol_sq_eq, ThmM.gram_apply_eq, ThmM.lemma_F2_a, ThmM.rssRaw_eq_schur, ThmM.sampleCorrX, ThmM.tendsto_dcol`<br>`ThmM/PartI:ThmM.tendsto_betaBar_S`<br>`ThmM/PostP:ThmM.KS, ThmM.KS_det_ne_zero, ThmM.KS_mulVec_betaBar, ThmM.KS_mulVec_div, ThmM.betaBar, ThmM.betaBar_eq, ThmM.delta_sq_le, ThmM.draw_hell_sq_le, ThmM.postProb_slice_hellinger_le, ThmM.sum_betaOrig_sub_sq`<br>`ThmM/ScoreF1:ThmM.IsRegular, ThmM.Zmat_theta0, ThmM.dot_Zmat_eq_zero, ThmM.rssRaw_antitone, ThmM.rssRaw_eq_proj_Zmat, ThmM.rssRaw_sub_le_proj_Zmat, ThmM.theta0` |
| `Model/Data:sy` | M 64 | 1 | **M, F, P, T3, T4** `Model/Data:ystd`<br>**M, F, P, T3** `Posterior/Basic:betaOrig, sigma2Orig`<br>**M, F, P** `Cor2G/Part1/DistInst:Cor2G.P1Inst.noexc_of, Cor2G.P1Inst.sy2F, Cor2G.P1Inst.ycV_dot`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.Glo_aux, Cor2G.P1PostResid.Gup_aux, Cor2G.P1PostResid.QF_eq, Cor2G.P1PostResid.chiDF, Cor2G.P1PostResid.chiDF_emb, Cor2G.P1PostResid.chiM_aux, Cor2G.P1PostResid.dH_le_dHdF, Cor2G.P1PostResid.dH_sq_le_window, Cor2G.P1PostResid.ell_eq, Cor2G.P1PostResid.emb, Cor2G.P1PostResid.insample_le, Cor2G.P1PostResid.kappaF, Cor2G.P1PostResid.kappaF_pos, Cor2G.P1PostResid.measurable_chiDF, Cor2G.P1PostResid.muErrF_emb, Cor2G.P1PostResid.postF_model, Cor2G.P1PostResid.sy_pos_of, Cor2G.P1PostResid.vDF_emb, Cor2G.P1PostResid.ycV_eq`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.D11_of, Cor2G.P1SelInst.D1Q_of, Cor2G.P1SelInst.D5_of, Cor2G.P1SelInst.QSr, Cor2G.P1SelInst.RSr, Cor2G.P1SelInst.VSr_nonneg, Cor2G.P1SelInst.bbr_eq_mul, Cor2G.P1SelInst.bbr_pos, Cor2G.P1SelInst.ellr_eq, Cor2G.P1SelInst.ellr_pos, Cor2G.P1SelInst.ellr_ratio, Cor2G.P1SelInst.post_le_of, Cor2G.P1SelInst.sy_pos_of_not_exc, Cor2G.P1SelInst.sy_sq_eq, Cor2G.P1SelInst.sy_sq_ystd, Cor2G.P1SelInst.two_bbr_add, Cor2G.P1SelInst.yc2`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.D10_of, Cor2G.P1SelResid.QSr_eq_QF, Cor2G.P1SelResid.RS_le_of, Cor2G.P1SelResid.RSr_eq, Cor2G.P1SelResid.VSr_eq, Cor2G.P1SelResid.selResid_at, Cor2G.P1SelResid.sqrtV_of, Cor2G.P1SelResid.ycV_eq_smul`<br>`Cor2G/RefAndTransfer:syH_gramHn`<br>`Hellinger/FitCent:fitCent`<br>`Scale/Basic:sy_affineY`<br>**M** `Dist/Dist1/Meas:D1.meas_sy`<br>**T3** `ThmM/LimitsF2:ThmM.lemma_F2_a, ThmM.lemma_F2_lim, ThmM.rssRaw_empty, ThmM.rssRaw_eq_schur, ThmM.sy_eq_sqrt`<br>`ThmM/PartI:ThmM.tendsto_condMeanV`<br>`ThmM/PartIII:ThmM.tendsto_postModel_zero_of_ssuperset`<br>`ThmM/PostP:ThmM.BS, ThmM.KS_mulVec_betaBar, ThmM.PsiV, ThmM.PsiV_eq, ThmM.betaBar, ThmM.betaBar_eq, ThmM.delta_sq_le, ThmM.draw_hell_sq_le, ThmM.integrable_PsiV, ThmM.integral_PsiV, ThmM.postProb_slice_hellinger_le, ThmM.sum_betaOrig_sub_sq`<br>`ThmM/ScoreF1:ThmM.IsRegular, ThmM.rssRaw_eq_sy_sq_mul_rssStd, ThmM.rssStd_eq, ThmM.ystd_dot_self, ThmM.ystd_eq_smul` |
| `Model/Data:Xstd` | M 67 | 1 | **M, F, P, T3, T4** `Posterior/Basic:XSθ`<br>`Posterior/ClosedForm:Aof`<br>`Prior/Slab:gram`<br>**M, F, P** `Cor2G/Part1/DistInst:Cor2G.P1Inst.muc_eq`<br>`Cor2G/RefAndTransfer:gramSH_gramHn, rssH_gramHn, xySH_gramHn`<br>`Design/B2:Xmat`<br>`Design/BR:Xmat_mulVec_theta`<br>`Hellinger/Reduction:fitCent_eq`<br>**M** `Dist/Dist1/Meas:D1.meas_XSθ, D1.meas_Xstd`<br>**T3** `ThmM/LimitsF2:ThmM.gram_apply_eq, ThmM.rssRaw_eq_schur`<br>`ThmM/PostP:ThmM.KS_mulVec_betaBar, ThmM.KS_mulVec_div`<br>`ThmM/ScoreF1:ThmM.Aof_mulVec_apply, ThmM.Zmat_theta0, ThmM.dot_Zmat_eq_zero, ThmM.sum_xstd` |
| `Model/Data:ystd` | M 70 | 1 | **M, F, P, T3, T4** `Posterior/Basic:lik`<br>`Posterior/ClosedForm:QS, lik_eq, slab_lik_lintegral`<br>**M, F, P** `Cor2G/DetFacts:QS_antitone, QS_eq_Qscore_colSub`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.chi_joint, Cor2G.P1PostResid.measurable_lik', Cor2G.P1PostResid.mstd, Cor2G.P1PostResid.ycV_eq`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.D1Q_of, Cor2G.P1SelInst.D5_of, Cor2G.P1SelInst.RSr, Cor2G.P1SelInst.VSr_nonneg, Cor2G.P1SelInst.sy_sq_ystd`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.ycV_eq_smul`<br>`Cor2G/RefAndTransfer:rssH_gramHn, xySH_gramHn, yyH_gramHn`<br>`Scale/Basic:ystd_affineY`<br>**M** `Dist/Dist1/Meas:D1.meas_lik, D1.meas_ystd`<br>**T3** `ThmM/PostP:ThmM.KS_mulVec_betaBar, ThmM.betaBar, ThmM.betaBar_eq_betaOrig, ThmM.delta_sq_le, ThmM.draw_hell_sq_le, ThmM.postProb_slice_hellinger_le, ThmM.theta_lintegral_le`<br>`ThmM/ScoreF1:ThmM.lemma_F1_iii, ThmM.rssStd, ThmM.rssStd_eq, ThmM.ystd_dot_self, ThmM.ystd_eq_smul` |
| `Model/Truth:TruthSeq` | M 20 | 7 | **M, F, P** `Assumptions/Basic:BoundedSNR, Dimension, GaussianLinearModel, NoNearCollinearity, Sparsity, SubGaussian, TruthSeq.signal, corrMat`<br>`Cor2G/CapPosterior:CapAux.measurable_candRes, CapAux.measurable_redRow, CapAux.measurable_stdRes, CapAux.measurable_trueMean, CapAux.measurable_wz, Cor2G.Jsel_red, Cor2G.Pdred, Cor2G.Pdred_def, Cor2G.Pdred_eq_map, Cor2G.Pdred_preimage_le, Cor2G.Qred, Cor2G.Qred_def, Cor2G.betaMinAt_red, Cor2G.boundedSNR_red, Cor2G.boundedScoreVar_red, Cor2G.candRes_trRed, Cor2G.candidateProjection_red, Cor2G.dimension_red, Cor2G.noNearCollinearity_red, Cor2G.smallSetFloorKappa_red, Cor2G.smallSetFloor_red, Cor2G.sparsity_red, Cor2G.stdRes_trRed, Cor2G.subGaussianResidual_red, Cor2G.subGaussian_red, Cor2G.trRed, Cor2G.trRed_S0, Cor2G.trRed_beff, Cor2G.trRed_α, Cor2G.trRed_σ, cor2g_part1_pip_det`<br>`Cor2G/DetFacts:CandidateProjection.blp_obj_eq, CandidateProjection.blp_unique, CandidateProjection.corrMat_posDef, CandidateProjection.integral_coord, CandidateProjection.integral_fst, CandidateProjection.lin_sq_integral_eq_zero, CandidateProjection.memLp_candRes, CandidateProjection.px_memLp, CandidateProjection.sd_pos, CandidateProjection.var_pos, covMat_comm, covMat_diag, covMat_isHermitian, covMat_posDef, covMat_posSemidef, covMat_quad`<br>`Cor2G/Part1/Bridge:Cor2G.P1Bridge.P1DistInstantiation, Cor2G.P1Bridge.P1SelInstantiation, Cor2G.P1Bridge.cor2g_part1_dist_impl_of_inst, Cor2G.P1Bridge.cor2g_part1_select_impl_of_inst, Cor2G.P1Bridge.corrPosDefHyp_of_cp, Cor2G.P1Bridge.selInputsOf`<br>`Cor2G/Part1/Defs:Cor2G.EventE3, Cor2G.IsWhitenedBlock, Cor2G.evalBlock, Cor2G.scoreSum`<br>`Cor2G/Part1/DistInst:Cor2G.P1Inst.Bb_conc, Cor2G.P1Inst.Bc_conc, Cor2G.P1Inst.D10F, Cor2G.P1Inst.D4F, Cor2G.P1Inst.E3_mono, Cor2G.P1Inst.N3F, Cor2G.P1Inst.P1DistPostResidual, Cor2G.P1Inst.PRJ_of, Cor2G.P1Inst.PRT_of, Cor2G.P1Inst.PeF, Cor2G.P1Inst.PeF_empty, Cor2G.P1Inst.QF_decomp, Cor2G.P1Inst.QF_sup, Cor2G.P1Inst.SCbJ_of, Cor2G.P1Inst.SCbT_of, Cor2G.P1Inst.SCcJ_of, Cor2G.P1Inst.WJF, Cor2G.P1Inst.WJF_meas, Cor2G.P1Inst.WTF, Cor2G.P1Inst.candRes_mgf, Cor2G.P1Inst.candRes_sq_int, Cor2G.P1Inst.chi2F, Cor2G.P1Inst.cor2g_part1_dist_of_residual, Cor2G.P1Inst.crF, Cor2G.P1Inst.delta_nonneg_of_E3, Cor2G.P1Inst.e2F, Cor2G.P1Inst.e2F_eq, Cor2G.P1Inst.eMeF, Cor2G.P1Inst.eMeF_le, Cor2G.P1Inst.eMeF_nonneg, Cor2G.P1Inst.exists_nA, Cor2G.P1Inst.inputs_mkRed, Cor2G.P1Inst.mkRed, Cor2G.P1Inst.p1DistInstantiation_of_residual, Cor2G.P1Inst.sEF, Cor2G.P1Inst.sy2F_eq, Cor2G.P1Inst.ycV_eq`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.Glo_aux, Cor2G.P1PostResid.Gup_aux, Cor2G.P1PostResid.QF_eq, Cor2G.P1PostResid.cor2g_part1_dist_uncond, Cor2G.P1PostResid.ctrF_nonneg, Cor2G.P1PostResid.dH_le_dHdF, Cor2G.P1PostResid.dH_le_one', Cor2G.P1PostResid.dH_nonneg', Cor2G.P1PostResid.dH_sq_le_window, Cor2G.P1PostResid.dHdF, Cor2G.P1PostResid.dHdF_nonneg, Cor2G.P1PostResid.dHdF_not, Cor2G.P1PostResid.dHdF_of, Cor2G.P1PostResid.dHdF_sq, Cor2G.P1PostResid.domination, Cor2G.P1PostResid.ellF, Cor2G.P1PostResid.ell_eq, Cor2G.P1PostResid.hret_of, Cor2G.P1PostResid.insample_le, Cor2G.P1PostResid.meas_trueMean', Cor2G.P1PostResid.measurable_GS, Cor2G.P1PostResid.measurable_GS', Cor2G.P1PostResid.measurable_ctr, Cor2G.P1PostResid.measurable_dHdF, Cor2G.P1PostResid.measurable_muErrF, Cor2G.P1PostResid.muErrF, Cor2G.P1PostResid.muErrF_emb, Cor2G.P1PostResid.muErrF_nonneg, Cor2G.P1PostResid.p1DistPostResidual_holds, Cor2G.P1PostResid.postF_model, Cor2G.P1PostResid.postFacts_holds, Cor2G.P1PostResid.sy_pos_of`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.P1SelResidInstantiation, Cor2G.P1SelInst.floor_of`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.D10_of, Cor2G.P1SelResid.NSF, Cor2G.P1SelResid.RS_le_of, Cor2G.P1SelResid.SCbG_of, Cor2G.P1SelResid.WGF, Cor2G.P1SelResid.Xr, Cor2G.P1SelResid.cor2g_part1_select_uncond, Cor2G.P1SelResid.coreIn_Xr, Cor2G.P1SelResid.gramE2_of, Cor2G.P1SelResid.nebF, Cor2G.P1SelResid.p1SelResidInstantiation_holds, Cor2G.P1SelResid.selResid_at, Cor2G.P1SelResid.sqrtV_of, Cor2G.P1SelResid.yc_le_of`<br>`Cor2G/Part1/Select:Cor2G.P1Sel.P1SelInputs, Cor2G.P1Sel.cor2g_part1_select_reduced`<br>`Cor2G/Part1/Tools:Cor2G.CorrPosDefHyp, Cor2G.E3_block_displays, Cor2G.ScoreVarWin, Cor2G.SubGaussianWin, Cor2G.X_eq_blockB_mul, Cor2G.blockB_tr_resC, Cor2G.blockRow, Cor2G.card_wOf_le, Cor2G.condRows, Cor2G.condRows_eq, Cor2G.condRows_vecMul_injective, Cor2G.corrMat_transpose, Cor2G.corr_mulVec_condRows, Cor2G.corr_mulVec_uCond_zero, Cor2G.eq_wOf_of_supp, Cor2G.eval_stack_left, Cor2G.eval_stack_right, Cor2G.integral_fst, Cor2G.integral_wz_candRes, Cor2G.isWhitened_reindex, Cor2G.isWhitened_reindex', Cor2G.isWhitened_reindex_gen, Cor2G.lemE3_i, Cor2G.lemE3_ii, Cor2G.lemE3_ii_consequences, Cor2G.lemE3_ii_events, Cor2G.lemE3_prob, Cor2G.lemE3_subset_EdesPlus, Cor2G.lemPR, Cor2G.lemPR_full, Cor2G.lemSC_cumulant, Cor2G.lemSC_tail, Cor2G.lemSC_trunc_mgf, Cor2G.lintegral_fst, Cor2G.measurable_candRes, Cor2G.measurable_evalBlock, Cor2G.measurable_scoreSum, Cor2G.memLp_candRes, Cor2G.memLp_wz_fst, Cor2G.prMt_mul_prN, Cor2G.prMt_stack_col, Cor2G.prN, Cor2G.pr_block_bounds, Cor2G.resVec, Cor2G.stackBlock, Cor2G.stackBlock_left, Cor2G.stackBlock_right, Cor2G.stackBlock_whitened, Cor2G.uBlock, Cor2G.uBlock_whitened, Cor2G.uCondBlock, Cor2G.uCondBlock_whitened, Cor2G.unit_dir_lemB_hyps, Cor2G.variance_wOf, Cor2G.vecMul_condRows_apply, Cor2G.whitened_left_inv, Cor2G.wz_wOf`<br>`Cor2G/Part2/Bridge:Cor2G.P2Bridge.cor2g_part2_dist_fg0_uncond, Cor2G.P2Bridge.cor2g_part2_dist_fgh_uncond, Cor2G.P2Bridge.cor2g_part2_dist_fj_uncond, Cor2G.P2Bridge.cor2g_part2_select_fg0_uncond, Cor2G.P2Bridge.cor2g_part2_select_fgh_uncond, Cor2G.P2Bridge.cor2g_part2_select_fj_uncond, Cor2G.P2Bridge.transferIneqK_to_smcbvs`<br>`Cor2G/Part2/Defs:Cor2G.FamilyFG, Cor2G.TransferIneqK`<br>`Cor2G/Part2/FGKernelStep:Cor2G.FGK.rowLaw_eq_rowFn, Cor2G.prop_family_fg_implies_K_of_rep, Cor2G.prop_family_fj_implies_K_uncond`<br>`Cor2G/Part2/FGReductions:Cor2G.blp_unique, Cor2G.core_reduction, Cor2G.fg0_implies_fg, Cor2G.fgh_implies_fg`<br>`Cor2G/Part2/FGStepRep:Cor2G.FGS.continuous_dataFG, Cor2G.FGS.continuous_trueMean, Cor2G.FGS.dataFG, Cor2G.FGS.fgKer, Cor2G.FGS.fgKerF, Cor2G.FGS.fgKer_apply, Cor2G.FGS.fgKer_isMarkov, Cor2G.FGS.measurable_fgKerF, Cor2G.FGS.measurable_rowGF, Cor2G.FGS.measurable_rowPF, Cor2G.FGS.repr_G_eq, Cor2G.FGS.repr_P_eq, Cor2G.FGS.rowGF, Cor2G.FGS.rowLaw_eq_rowGF, Cor2G.FGS.rowMix_dataFG, Cor2G.FGS.rowPF, Cor2G.FGS.slice_eq, Cor2G.fgStepRep_of_familyFG, Cor2G.prop_family_fg_implies_K`<br>`Cor2G/Part2/FamilyFG:Cor2G.FGStepRep, Cor2G.prop_family_fg_implies_K_of_steps`<br>`Cor2G/Part2/FamilyFJ:Cor2G.FJ.FJKernelLemma, Cor2G.FJ.FJKernelRep, Cor2G.FJ.prop_family_fj_implies_K, Cor2G.FJ.prop_family_fj_implies_K_of_dens`<br>`Cor2G/Proof:cor2g_part1_dist, cor2g_part1_select, cor2g_part2_dist_fg0, cor2g_part2_dist_fgh, cor2g_part2_dist_fj, cor2g_part2_select_fg0, cor2g_part2_select_fgh, cor2g_part2_select_fj`<br>`Cor2G/RefAndTransfer:CandidateProjection.toRefGL, CandidateProjection.toRefSel, Psi1, Psi1_event, Psi1_gramHn, Psi2, Psi2_event, Psi2_gramHn, Psi3, Psi3_event, Psi3_gramHn, TransferIneqK, dHH, dHH_gramHn, measurable_Psi1, measurable_Psi2, measurable_Psi3, measurable_dHH, transfer_event, transfer_part2_dist, transfer_part2_select`<br>`Cor2G/Statement:BoundedScoreVar, CandidateProjection, FamilyFG0, FamilyFGH, FamilyFJ, IsThm1DistConst, SmallSetFloorKappa, SubGaussianResidual, candRes, covMat, stdRes`<br>`Design/BR:EdesPlus, sigVar, sigVar_le`<br>`Hellinger/Basic:dH`<br>`Hellinger/Reduction:measurable_trueMean`<br>`Scale/Basic:TruthSeq.affine`<br>`Scale/Hellinger:dH_affine`<br>`ThmD/Companion:NoNearCollinearityAt, SubGaussianAt`<br>`ThmS/Statement:BetaMinAt, Jsel, SelAssumptions, SmallSetFloor, nWindow`<br>**M** `Cor2/Counterexamples:Cor2CE.CandSetup, Cor2CE.candGR_of_gram, Cor2CE.candRes_Phi, Cor2CE.ce1Cand, Cor2CE.ce1Full, Cor2CE.ce1_candGR, Cor2CE.ce1_cand_not_betaMin, Cor2CE.ce1_full_assumptions, Cor2CE.ce1_full_betaMin, Cor2CE.ce1_lambda, Cor2CE.ce2Cand, Cor2CE.ce2Full, Cor2CE.ce2_candGR, Cor2CE.ce2_full_assumptions, Cor2CE.ce2_full_betaMin, Cor2CE.ce2_lambda, Cor2CE.cs_Px_eq, Cor2CE.cs_covMat, Cor2CE.cs_indep, Cor2CE.cs_res_law, Cor2CE.gd_boundedSNR, Cor2CE.gd_subGaussian, Cor2CE.lambdaMin_ge, Cor2CE.measurable_candRes, Cor2CE.noNearCollinearity_of_floor, Cor2CE.rowLaw_cand`<br>`Cor2/LemmaR:CandGaussianResidual.Pstar_prob, CandGaussianResidual.blp_unique, CandGaussianResidual.candLaw_eq, CandGaussianResidual.hpm_mpm_of_outerExpLE, CandGaussianResidual.integrable_lossExact, CandGaussianResidual.integral_lossExact_le_of_outerExpLE, CandGaussianResidual.map_DnC_eq_iidLaw, CandGaussianResidual.measure_preimage_eq_iidLaw, CandGaussianResidual.measure_preimage_le_iidLaw, CandGaussianResidual.memLp_candRes, CandGaussianResidual.memLp_y, CandGaussianResidual.outerExpLE_comp, CandGaussianResidual.px_memLp, CandGaussianResidual.res_mean_zero, CandGaussianResidual.res_orth, CandGaussianResidual.res_var_eq, CandGaussianResidual.rowLaw_eq, CandGaussianResidual.toCandidateProjection, CandGaussianResidual.toGaussianLinearModel, CandGaussianResidual.toGaussianLinearModel_map, CandGaussianResidual.toSelAssumptions, CandGaussianResidual.var_pos, Cor2.Px_eq_map_of_candGaussianResidual, Cor2.Px_eq_map_of_rowLaw, Cor2.candSignal, Cor2.corr_candProj, Cor2.full_to_cand_boundedSNR, Cor2.full_to_cand_boundedSNR_at, Cor2.full_to_cand_noNearCollinearity, Cor2.full_to_cand_noNearCollinearityAt, Cor2.full_to_cand_subGaussian, Cor2.full_to_cand_subGaussianAt, Cor2.integral_candProj, Cor2.integral_rowLaw_candProjRow, Cor2.lambdaMin_corrMat_candProj, Cor2.lossExact_le_one, Cor2.lossExact_nonneg, Cor2.mean_candProj, Cor2.measurable_candRes, Cor2.measurable_lossExact, Cor2.measurable_rowMap, Cor2.measurable_signal, Cor2.measurable_wz, Cor2.memLp_coord_candProj, Cor2.projGap, Cor2.sd_candProj, Cor2.var_candProj, Cor2.variance_wz_candProj, Cor2.wz_candProj, Cor2.zeta_candProj`<br>`Cor2/NonVacuity:Cor2NV.trGen, trNull, trOV`<br>`Cor2/Proof:Cor2.cor_many_dist_uncond, Cor2.cor_many_dist_window_uncond, Cor2.cor_many_select_uncond, Cor2.pstar_setOf_le, cor_many_dist, cor_many_dist_window, cor_many_select`<br>`Cor2/Statement:CandGaussianResidual`<br>`ThmD/NonVacuity:nvTruth`<br>`ThmS/Integrate:TS.PD.lossExact_le_one`<br>`ThmS/Statement:lossExact`<br>**P** `Cor2G/Part1/Adapters:Cor2G.P1Bridge.corrPosDefHyp_of_cp`<br>`Cor2G/Part1/Tools:Cor2G.lemSC_crit_mgf, Cor2G.lemSC_net_tail, Cor2G.scoreSum_cond_sq_le_union, Cor2G.scoreSum_orth_eq, Cor2G.scoreSum_sq_eq_add_cond, Cor2G.scoreSum_union_sq_eq` |
| `Model/Truth:TruthSeq.S0` | M 41 | 1 | **M, F, P** `Cor2G/Part1/DistInst:Cor2G.P1Inst.muc_eq`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.dH_sq_le_window`<br>`Cor2G/Part1/Tools:Cor2G.lemE3_ii_consequences, Cor2G.lemE3_ii_events`<br>`Scale/Basic:S0_affine`<br>**M** `Cor2/Counterexamples:Cor2CE.ce1_S0_sub, Cor2CE.ce1_cand_not_betaMin, Cor2CE.ce1_full_betaMin, Cor2CE.ce1_zero_mem, Cor2CE.ce2_S0_sub, Cor2CE.ce2_cand_S0, Cor2CE.ce2_zero_mem` |
| `Model/Truth:TruthSeq.mean` | M 44 | 1 | **M, F, P** `Cor2G/DetFacts:covMat_diag`<br>**M** `Cor2/Counterexamples:Cor2CE.ts_mean` |
| `Model/Truth:TruthSeq.var` | M 47 | 1 | **M, F, P** `Cor2G/DetFacts:covMat_diag`<br>**M** `Cor2/Counterexamples:Cor2CE.ts_var`<br>`Cor2/LemmaR:Cor2.var_candProj`<br>`ThmD/NonVacuity:nv_var` |
| `Model/Truth:TruthSeq.sd` | M 50 | 1 | **M** `Cor2/Counterexamples:Cor2CE.ts_sd`<br>`Cor2/LemmaR:Cor2.sd_candProj`<br>`ThmD/NonVacuity:nv_sd` |
| `Model/Truth:TruthSeq.zeta` | M 53 | 1 | **M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.dH_sq_le_window`<br>`Cor2G/Part1/Tools:Cor2G.integral_wz_candRes, Cor2G.lemE3_ii_events, Cor2G.measurable_zeta, Cor2G.memLp_wz_fst`<br>**M** `Cor2/Counterexamples:Cor2CE.ts_zeta`<br>`Cor2/LemmaR:Cor2.zeta_candProj`<br>`ThmD/NonVacuity:nv_zeta` |
| `Model/Truth:TruthSeq.wz` | M 56 | 1 | **M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.dH_sq_le_window`<br>`Cor2G/Part1/Tools:Cor2G.integral_wz_candRes, Cor2G.lemE3_ii_events, Cor2G.measurable_wz, Cor2G.memLp_wz_fst, Cor2G.wz_single, Cor2G.wz_wOf`<br>**M** `Cor2/Counterexamples:Cor2CE.ts_wz`<br>`Cor2/LemmaR:Cor2.wz_candProj`<br>`ThmD/NonVacuity:nv_wz` |
| `Model/Truth:TruthSeq.corr` | M 59 | 2 | **M, F, P** `Cor2G/Part1/Tools:Cor2G.corr_symm`<br>**M** `Cor2/Counterexamples:Cor2CE.ts_corr`<br>`Cor2/LemmaR:Cor2.corr_candProj`<br>`Cor2/NonVacuity:Cor2NV.corr_gen`<br>`ThmD/NonVacuity:nv_corr` |
| `Model/Truth:TruthSeq.beff` | M 63 | 1 | **M, F, P** `Cor2G/Part1/SelResid:Cor2G.P1SelResid.selResid_at`<br>`Scale/Basic:beff_affine`<br>**M** `Cor2/Counterexamples:Cor2CE.ce1_cand_not_betaMin, Cor2CE.ce1_full_betaMin, Cor2CE.ce2_full_betaMin` |
| `Model/Truth:TruthSeq.trueMean` | M 66 | 1 | **M, F, P** `Cor2G/CapPosterior:CapAux.measurable_trueMean`<br>`Cor2G/DetFacts:CandidateProjection.blp_obj_eq, CandidateProjection.blp_unique`<br>`Cor2G/Part1/DistInst:Cor2G.P1Inst.ycV_eq`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.dH_sq_le_window, Cor2G.P1PostResid.meas_trueMean'`<br>`Cor2G/Part1/Tools:Cor2G.measurable_trueMean'`<br>`Cor2G/Part2/FGKernelStep:Cor2G.FGK.rowLaw_eq_rowFn`<br>`Cor2G/Part2/FGReductions:Cor2G.blp_unique, Cor2G.core_reduction`<br>`Cor2G/Part2/FGStepRep:Cor2G.FGS.rowMix_dataFG`<br>`Hellinger/Reduction:measurable_trueMean`<br>`Scale/Basic:trueMean_affine`<br>**M** `Cor2/Counterexamples:Cor2CE.candRes_Phi, Cor2CE.measurable_candRes, Cor2CE.rowLaw_cand`<br>`Cor2/LemmaR:CandGaussianResidual.memLp_y, Cor2.full_to_cand_boundedSNR_at` |
| `Model/Truth:TruthSeq.rowLaw` | M 70 | 2 | **M, F, P** `Cor2G/Part2/FGKernelStep:Cor2G.FGK.rowLaw_eq_rowFn`<br>`Cor2G/Part2/FGStepRep:Cor2G.FGS.rowLaw_eq_rowGF`<br>**M** `Cor2/Counterexamples:Cor2CE.rowLaw_cand`<br>`Cor2/LemmaR:Cor2.Px_eq_map_of_rowLaw, Cor2.integral_rowLaw_candProjRow` |
| `Model/Truth:TruthSeq.iidLaw` | M 74 | 1 | **M, F, P** `Cor2G/Part2/FGKernelStep:Cor2G.fjKernelLemma_holds`<br>`Cor2G/Part2/FGStepRep:Cor2G.FGS.repr_G_eq`<br>**M** `Cor2/LemmaR:CandGaussianResidual.candLaw_eq` |
| `Posterior/Basic:XSθ` | M 29 | 1 | **M, F, P, T3, T4** `Posterior/Basic:lik`<br>`Posterior/ClosedForm:XSθ_eq`<br>**M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.measurable_lik'`<br>`Cor2G/RefAndTransfer:rssH_gramHn`<br>`Hellinger/FitCent:fitCent`<br>`Hellinger/Reduction:fitCent_eq`<br>**M** `Dist/Dist1/Meas:D1.meas_XSθ, D1.meas_lik` |
| `Posterior/Basic:lik` | M 32 | 2 | **M, F, P, T3, T4** `Posterior/Basic:joint`<br>`Posterior/ClosedForm:inner_u, lik_eq, slab_lik_lintegral, uInt`<br>**M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.measurable_lik'`<br>`Cor2G/RefAndTransfer:jointH_gramHn`<br>`Scale/Basic:lik_affineY`<br>**M** `Dist/Dist1/Meas:D1.meas_lik` |
| `Posterior/Basic:joint` | M 36 | 2 | **M, F, P, T3, T4** `Posterior/Basic:postNum`<br>`Posterior/ClosedForm:cond_law_integral, joint_eq, joint_lintegral`<br>**M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.chiM_aux, Cor2G.P1PostResid.chi_joint, Cor2G.P1PostResid.inner_joint, Cor2G.P1PostResid.lintegral_postF, Cor2G.P1PostResid.measurable_joint', Cor2G.P1PostResid.rho, Cor2G.P1PostResid.setLIntegral_slice, Cor2G.P1PostResid.slice_v`<br>`Cor2G/RefAndTransfer:jointH_gramHn`<br>`Scale/Basic:joint_affineY`<br>**M** `Dist/Dist1/Meas:D1.meas_joint, D1.meas_postNum`<br>**T3** `Dist/LemmaX/CondLaw:LX.modelMass`<br>`ThmM/PostP:ThmM.joint_nonneg, ThmM.lintegral_joint_theta, ThmM.postProb_slice_hellinger_le, ThmM.theta_lintegral_le` |
| `Posterior/Basic:DrawEvent` | M 40 | 1 | **M, F, P, T3, T4** `Posterior/Basic:postNum, postProb`<br>`Posterior/ClosedForm:postProb_mem_Icc`<br>**M, F, P** `Cor2G/CapPosterior:CapAux.postNum_congr_of_forall, CapAux.postNum_mono, postProbCap_affineY, postProbCap_eq_div, postProbCap_eq_one_of_cap, postProbCap_eq_postProb_of_capK_le, postProbCap_mem_Icc, postProbCap_mono, postProbCap_scaleY`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.postProbCap_le_postF`<br>`Cor2G/RefAndTransfer:PsiG_gramHn, postNum_eq_numH`<br>`Cor2G/Statement:postProbCap`<br>`Scale/Basic:postNum_affineY`<br>**M** `Dist/Dist1/Meas:D1.meas_postNum`<br>**T3** `Dist/LemmaX/CondLaw:LX.modelMass, LX.postNum_eq_sum`<br>`ThmM/PartI:ThmM.postNum_le_postNum_univ, ThmM.postProb_le_add_sum, ThmM.postProb_nonneg` |
| `Posterior/Basic:postNum` | M 44 | 3 | **M, F, P, T3, T4** `Posterior/Basic:postProb`<br>`Posterior/ClosedForm:postNum_univ_eq, postNum_univ_pos_lt_top, postProb_mem_Icc`<br>**M, F, P, T3** `ThmS/Summaries:TS.postNum_model, TS.postProb_model_add_le, TS.postProb_model_mono`<br>**M, F, P** `Cor2G/CapPosterior:CapAux.postNum_congr_of_forall, CapAux.postNum_model_single, CapAux.postNum_mono, postModelCap_le_ratio, postNum_cap_pos_lt_top, postProbCap_eq_div, postProbCap_eq_one_of_cap, postProbCap_eq_postProb_of_capK_le, postProbCap_mem_Icc, postProbCap_model_add_le, postProbCap_model_eq, postProbCap_mono`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.Zc, Cor2G.P1PostResid.Zc_eq, Cor2G.P1PostResid.postProbCap_le_postF`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.post_le_of`<br>`Cor2G/RefAndTransfer:postNum_eq_numH`<br>`Cor2G/Statement:postProbCap`<br>`Scale/Basic:postNum_affineY`<br>**M** `Dist/Dist1/Meas:D1.meas_postNum`<br>**T3** `Dist/LemmaX/CondLaw:LX.postNum_eq_sum`<br>`ThmM/PartI:ThmM.postNum_le_postNum_univ, ThmM.postProb_hellinger_le_split, ThmM.postProb_le_add_sum`<br>`ThmM/PartII:ThmM.postProb_model_eq_sum`<br>`ThmM/PostP:ThmM.postProb_slice_hellinger_le`<br>`ThmM/ScoreF1:ThmM.postNum_model_eq`<br>**T4** `Thm4/PosteriorOrderCore:Thm4.PosOrderCore.postNum_univ_toReal, Thm4.PosOrderCore.postProb_model_event` |
| `Posterior/Basic:postProb` | M 49 | 2 | **M, F, P, T3, T4** `Posterior/ClosedForm:postProb_mem_Icc`<br>**M, F, P, T3** `ThmS/Statement:pip, postModel`<br>`ThmS/Summaries:TS.postProb_model_add_le, TS.postProb_model_mono, TS.postProb_model_sub_le`<br>**M, F, P** `Cor2G/CapPosterior:postProbCap_eq_div, postProbCap_eq_postProb_of_capK_le`<br>`Cor2G/Part2/Bridge:Cor2G.P2Bridge.cor2g_part2_dist_fg0_uncond, Cor2G.P2Bridge.cor2g_part2_dist_fgh_uncond, Cor2G.P2Bridge.cor2g_part2_dist_fj_uncond, Cor2G.P2Bridge.cor2g_part2_select_fg0_uncond, Cor2G.P2Bridge.cor2g_part2_select_fgh_uncond, Cor2G.P2Bridge.cor2g_part2_select_fj_uncond`<br>`Cor2G/Proof:cor2g_part2_dist_fg0, cor2g_part2_dist_fgh, cor2g_part2_dist_fj, cor2g_part2_select_fg0, cor2g_part2_select_fgh, cor2g_part2_select_fj`<br>`Cor2G/RefAndTransfer:Psi1_event, Psi1_gramHn, Psi2_event, Psi2_gramHn, PsiG_gramHn, transfer_part2_dist, transfer_part2_select`<br>`Cor2G/Statement:IsThm1DistConst`<br>`ThmS/Summaries:TS.one_sub_pip_le`<br>**M** `Cor2/Proof:Cor2.cor_many_dist_uncond, Cor2.cor_many_dist_window_uncond, Cor2.cor_many_select_uncond, cor_many_dist, cor_many_dist_window, cor_many_select`<br>`ThmS/Integrate:TS.PD.meas_postProb_model`<br>**T3** `ThmM/PartI:ThmM.postProb_hellinger_le_split, ThmM.postProb_le_add_sum, ThmM.postProb_nonneg, ThmM.tendsto_postProb_slice_hellinger_zero, ThmM.thm_mis_partI_of_partII`<br>`ThmM/PartII:ThmM.postProb_model_eq_sum, ThmM.postProb_univ_eq_one, ThmM.thm_mis_partII`<br>`ThmM/PostP:ThmM.postProb_slice_hellinger_le`<br>`ThmM/Proof:thm_mis`<br>`ThmM/ScoreF1:ThmM.postModel_eq_general`<br>**T4** `Thm4/PosteriorOrderCore:Thm4.PosOrderCore.piPost, Thm4.PosOrderCore.pipPost, Thm4.PosOrderCore.postProb_model_event`<br>`Thm4/Statement:piPost, pipPost` |
| `Posterior/Basic:betaOrig` | M 53 | 2 | **M, F, P, T3** `Posterior/Basic:fittedMean`<br>**M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.dH_sq_le_window, Cor2G.P1PostResid.insample_le`<br>`Cor2G/RefAndTransfer:dHH_gramHn`<br>`Hellinger/Reduction:fitCent_eq`<br>`Scale/Hellinger:betaOrig_affineY`<br>**T3** `ThmM/PostP:ThmM.betaBar_eq_betaOrig, ThmM.delta_sq_le, ThmM.ex_delta_sq_le, ThmM.sum_betaOrig_sub_sq` |
| `Posterior/Basic:sigma2Orig` | M 57 | 1 | **M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.dH_sq_le_window`<br>`Cor2G/RefAndTransfer:dHH_gramHn`<br>`Hellinger/Basic:dH`<br>`Scale/Hellinger:sigma2Orig_affineY`<br>**T3** `ThmM/PostP:ThmM.draw_hell_sq_le, ThmM.postProb_slice_hellinger_le`<br>`ThmM/Statement:dH_mis` |
| `Posterior/Basic:fittedMean` | M 60 | 2 | **M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.dH_sq_le_window, Cor2G.P1PostResid.meas_fittedMean'`<br>`Cor2G/RefAndTransfer:dHH_gramHn`<br>`Hellinger/Basic:dH`<br>`Scale/Hellinger:dH_affine, fittedMean_affineY`<br>**T3** `Hellinger/Reduction:measurable_fittedMean`<br>`ThmM/PostP:ThmM.draw_hell_sq_le, ThmM.ex_delta_sq_le, ThmM.postProb_slice_hellinger_le`<br>`ThmM/Statement:dH_mis` |
| `Posterior/ClosedForm:slabG` | M 36 | 4 | **M, F, P, T3, T4** `Posterior/ClosedForm:lem_slab_lintegral, slabDens_eq`<br>**M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.chi_joint, Cor2G.P1PostResid.chi_weight`<br>**T3** `Dist/LemmaX/CondLaw:LX.slabG_mul_likG_eq`<br>`Posterior/ClosedForm:slabG_nonneg`<br>`ThmM/PostP:ThmM.theta_lintegral_le` |
| `Posterior/ClosedForm:likG` | M 42 | 3 | **M, F, P, T3, T4** `Posterior/ClosedForm:lem_slab_lintegral, lik_eq`<br>**M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.chi_joint, Cor2G.P1PostResid.chi_weight`<br>**F, T3** `Posterior/ClosedForm:likG_nonneg`<br>**T3** `Dist/LemmaX/CondLaw:LX.slabG_mul_likG_eq`<br>`ThmM/PostP:ThmM.theta_lintegral_le` |
| `Posterior/ClosedForm:slab_const` | M 47 | 22 | **M, F, P, T3, T4** `Posterior/ClosedForm:lem_slab_lintegral` |
| `Posterior/ClosedForm:lem_slab_lintegral` | M 72 | 70 | **M, F, P, T3, T4** `Posterior/ClosedForm:slab_lik_lintegral` |
| `Posterior/ClosedForm:Aof` | M 154 | 1 | **M, F, P, T3, T4** `Posterior/ClosedForm:DS, DS_pos, QS, XSθ_eq, gram_eq_Aof, lik_eq, slabDens_eq, slab_lik_lintegral`<br>**M, F, P** `Cor2G/DetFacts:Aof_eq_colSub`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.chi_joint, Cor2G.P1PostResid.colSub_Xmat, Cor2G.P1PostResid.insample_le, Cor2G.P1PostResid.mstd, Cor2G.P1PostResid.qF`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.D1Q_of`<br>**T3** `ThmM/LimitsF2:ThmM.rssRaw_eq_schur`<br>`ThmM/PartI:ThmM.gram_quad_of_univ`<br>`ThmM/PostP:ThmM.KS_det_ne_zero, ThmM.KS_mulVec_betaBar, ThmM.KS_mulVec_div, ThmM.betaBar, ThmM.betaBar_eq_betaOrig, ThmM.delta_sq_le, ThmM.draw_hell_sq_le, ThmM.postProb_slice_hellinger_le, ThmM.quad_Hmat_ge, ThmM.theta_lintegral_le`<br>`ThmM/ScoreF1:ThmM.Aof_mulVec_apply, ThmM.Zmat_theta0, ThmM.dot_Zmat_eq_zero, ThmM.gram_rayleigh, ThmM.lemma_F1_ii_lower, ThmM.lemma_F1_ii_upper, ThmM.lemma_F1_iii, ThmM.rssRaw, ThmM.rssRaw_eq_proj_Zmat, ThmM.rssStd, ThmM.rssStd_eq, ThmM.sum_Aof_mulVec` |
| `Posterior/ClosedForm:DS` | M 157 | 1 | **M, F, P, T3, T4** `Posterior/ClosedForm:DS_pos, inner_u, mS, mS_eq, slab_lik_lintegral`<br>**M, F, P** `Cor2G/DetFacts:DS_eq_Dfac_colSub, mS_le_pow_mul`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.ell_eq, Cor2G.P1PostResid.mS_eq_K0n`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.SelResid, Cor2G.P1SelInst.ellr, Cor2G.P1SelInst.ellr_pos, Cor2G.P1SelInst.mS_eq_K0, Cor2G.P1SelInst.p1SelAtOfResid`<br>`Cor2G/Part1/Select:Cor2G.P1Sel.P1SelAt`<br>**T3** `ThmM/PartII:ThmM.log_scoreW, ThmM.postModel_le_exp, ThmM.scoreW_pos`<br>`ThmM/ScoreF1:ThmM.lemma_F1_ii, ThmM.lemma_F1_ii_lower, ThmM.lemma_F1_ii_upper, ThmM.mS_eq_mConst, ThmM.scoreW` |
| `Posterior/ClosedForm:QS` | M 160 | 1 | **M, F, P, T3, T4** `Posterior/ClosedForm:QS_nonneg, bPost, inner_u, mS, mS_eq, slab_lik_lintegral`<br>**M, F, P** `Cor2G/DetFacts:QS_antitone, QS_eq_Qscore_colSub`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.QF_eq, Cor2G.P1PostResid.ell_eq, Cor2G.P1PostResid.mS_eq_K0n`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.D1Q_of, Cor2G.P1SelInst.D5_of, Cor2G.P1SelInst.QSr, Cor2G.P1SelInst.ellr_eq, Cor2G.P1SelInst.ellr_pos, Cor2G.P1SelInst.mS_eq_K0, Cor2G.P1SelInst.p1SelAtOfResid, Cor2G.P1SelInst.two_bbr_add`<br>`Cor2G/Part1/Select:Cor2G.P1Sel.P1SelAt`<br>**T3** `ThmM/LimitsF2:ThmM.lemma_F2_b`<br>`ThmM/PartI:ThmM.tendsto_condMeanV`<br>`ThmM/PartII:ThmM.log_scoreW, ThmM.postModel_le_exp, ThmM.scoreW_pos, ThmM.tendsto_postModel_zero_of_not_superset`<br>`ThmM/PartIII:ThmM.tendsto_postModel_zero_of_ssuperset`<br>`ThmM/ScoreF1:ThmM.lemma_F1_iii, ThmM.mS_eq_mConst, ThmM.scoreW` |
| `Posterior/ClosedForm:gram_eq_Aof` | M 162 | 2 | **M, F, P, T3, T4** `Posterior/ClosedForm:slabDens_eq`<br>**M, F, P** `Cor2G/Part1/SelInst:Cor2G.P1SelInst.D1Q_of, Cor2G.P1SelInst.D5_of`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.D10_of, Cor2G.P1SelResid.D6_of, Cor2G.P1SelResid.gramE2_of`<br>**T3** `ThmM/PartI:ThmM.gram_quad_of_univ`<br>`ThmM/PostP:ThmM.gram_quad_of_le_lambdaMin, ThmM.quad_Hmat_ge`<br>`ThmM/ScoreF1:ThmM.gram_rayleigh, ThmM.lemma_F1_i, ThmM.lemma_F1_ii_lower, ThmM.lemma_F1_iii` |
| `Posterior/ClosedForm:XSθ_eq` | M 165 | 2 | **M, F, P, T3, T4** `Posterior/ClosedForm:lik_eq`<br>**M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.insample_le`<br>**T3** `ThmM/ScoreF1:ThmM.Aof_mulVec_apply` |
| `Posterior/ClosedForm:slabDens_eq` | M 169 | 5 | **M, F, P, T3, T4** `Posterior/ClosedForm:slab_lik_lintegral`<br>**M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.chi_joint`<br>**T3** `ThmM/PostP:ThmM.joint_nonneg, ThmM.theta_lintegral_le` |
| `Posterior/ClosedForm:lik_eq` | M 175 | 9 | **M, F, P, T3, T4** `Posterior/ClosedForm:slab_lik_lintegral`<br>**M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.chi_joint`<br>**T3** `ThmM/PostP:ThmM.joint_nonneg, ThmM.theta_lintegral_le` |
| `Posterior/ClosedForm:slabG_nonneg` | M 185 | 2 | **T3** `ThmM/PostP:ThmM.joint_nonneg` |
| `Posterior/ClosedForm:slab_lik_lintegral` | M 192 | 8 | **M, F, P, T3, T4** `Posterior/ClosedForm:inner_u` |
| `Posterior/ClosedForm:a0_pos` | M 210 | 1 | **M, F, P, T3, T4** `Posterior/ClosedForm:inner_u, mS_pos, nuPost_pos`<br>**M, F, P** `Cor2G/DetFacts:mS_le_pow_mul`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.K0n_pos, Cor2G.P1PostResid.chi_joint`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.K0_pos`<br>**T3** `ThmM/PartII:ThmM.postModel_le_exp`<br>`ThmM/PostP:ThmM.joint_nonneg, ThmM.nuPost_gt_two, ThmM.theta_lintegral_le`<br>`ThmM/ScoreF1:ThmM.mConst_pos` |
| `Posterior/ClosedForm:b0_pos` | M 211 | 1 | **M, F, P, T3, T4** `Posterior/ClosedForm:bPost_pos, inner_u, mS_eq, mS_pos`<br>**M, F, P** `Cor2G/DetFacts:mS_le_pow_mul`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.K0n_pos, Cor2G.P1PostResid.chi_joint, Cor2G.P1PostResid.ell_eq`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.K0_pos, Cor2G.P1SelInst.bbr_pos, Cor2G.P1SelInst.ellr_eq, Cor2G.P1SelInst.ellr_pos`<br>`Cor2G/Part1/Select:Cor2G.P1Sel.S2c`<br>**T3** `ThmM/PartII:ThmM.log_scoreW, ThmM.postModel_le_exp, ThmM.scoreW_pos`<br>`ThmM/PartIII:ThmM.tendsto_postModel_zero_of_ssuperset`<br>`ThmM/PostP:ThmM.joint_nonneg, ThmM.theta_lintegral_le`<br>`ThmM/ScoreF1:ThmM.mConst_pos` |
| `Posterior/ClosedForm:nuPost` | M 214 | 1 | **M, F, P, T3, T4** `Posterior/ClosedForm:cond_law_integral, inner_u, mS, mS_eq, nuPost_pos`<br>**M, F, P** `Cor2G/DetFacts:mS_le_pow_mul`<br>`Cor2G/Part1/Dist:Cor2G.RedSetting.lem2_2, Cor2G.RedSetting.nu, Cor2G.RedSetting.nu_eq`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.Glo_aux, Cor2G.P1PostResid.Gup_aux, Cor2G.P1PostResid.K0n, Cor2G.P1PostResid.ellF, Cor2G.P1PostResid.inner_joint, Cor2G.P1PostResid.kappaF, Cor2G.P1PostResid.mS_eq_K0n, Cor2G.P1PostResid.slice_v`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.K0, Cor2G.P1SelInst.ellr, Cor2G.P1SelInst.ellr_eq, Cor2G.P1SelInst.ellr_pos, Cor2G.P1SelInst.ellr_ratio, Cor2G.P1SelInst.mS_eq_K0`<br>`Cor2G/Part1/Select:Cor2G.P1Sel.P1SelAt, Cor2G.P1Sel.U2, Cor2G.P1Sel.eq3_1, Cor2G.P1Sel.lem3_2`<br>**T3** `ThmM/PartI:ThmM.tendsto_condMeanV, ThmM.tendsto_condVarV`<br>`ThmM/PartII:ThmM.log_scoreW, ThmM.postModel_le_exp, ThmM.scoreW_pos`<br>`ThmM/PartIII:ThmM.tendsto_postModel_zero_of_ssuperset`<br>`ThmM/PostP:ThmM.condMeanV, ThmM.condVarV, ThmM.integrable_PsiV, ThmM.integral_PsiV, ThmM.lintegral_ig_PsiV, ThmM.lintegral_joint_theta, ThmM.nuPost_gt_two, ThmM.postProb_slice_hellinger_le, ThmM.theta_lintegral_le`<br>`ThmM/ScoreF1:ThmM.mConst, ThmM.mS_eq_mConst, ThmM.scoreW` |
| `Posterior/ClosedForm:nuPost_pos` | M 216 | 2 | **M, F, P, T3, T4** `Posterior/ClosedForm:inner_u, joint_lintegral, mS_pos`<br>**M, F, P** `Cor2G/DetFacts:mS_le_pow_mul`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.Glo_aux, Cor2G.P1PostResid.Gup_aux, Cor2G.P1PostResid.K0n_pos`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.K0_pos`<br>`Cor2G/Part1/Select:Cor2G.P1Sel.U2, Cor2G.P1Sel.eq3_1, Cor2G.P1Sel.lem3_2`<br>**T3** `ThmM/PartIII:ThmM.tendsto_postModel_zero_of_ssuperset`<br>`ThmM/ScoreF1:ThmM.mConst_pos` |
| `Posterior/ClosedForm:bPost` | M 220 | 1 | **M, F, P, T3, T4** `Posterior/ClosedForm:bPost_pos, cond_law_integral, inner_u, mS_eq`<br>**M, F, P** `Cor2G/DetFacts:mS_le_pow_mul`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.Glo_aux, Cor2G.P1PostResid.Gup_aux, Cor2G.P1PostResid.inner_joint, Cor2G.P1PostResid.slice_v`<br>**T3** `ThmM/PartI:ThmM.tendsto_condMeanV`<br>`ThmM/PostP:ThmM.BS, ThmM.integrable_PsiV, ThmM.integral_PsiV, ThmM.lintegral_ig_PsiV, ThmM.lintegral_joint_theta, ThmM.postProb_slice_hellinger_le, ThmM.theta_lintegral_le` |
| `Posterior/ClosedForm:mS` | M 223 | 3 | **M, F, P, T3, T4** `Posterior/ClosedForm:cond_law_integral, inner_u, joint_lintegral, mS_eq, mS_pos, postNum_univ_eq, postNum_univ_pos_lt_top`<br>**M, F, P, T3** `ThmS/Summaries:TS.postNum_model`<br>**M, F, P** `Cor2G/CapPosterior:CapAux.postNum_model_single, postModelCap_le_ratio, postNum_cap_pos_lt_top`<br>`Cor2G/DetFacts:D11, mS_le_pow_mul`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.Zc_eq, Cor2G.P1PostResid.ell_eq, Cor2G.P1PostResid.inner_joint, Cor2G.P1PostResid.mS_eq_K0n, Cor2G.P1PostResid.postF_model, Cor2G.P1PostResid.postF_slice, Cor2G.P1PostResid.slice_ne_top, Cor2G.P1PostResid.slice_v`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.D11_of, Cor2G.P1SelInst.ellr_eq, Cor2G.P1SelInst.ellr_ratio, Cor2G.P1SelInst.mS_eq_K0, Cor2G.P1SelInst.post_le_of`<br>**T3** `ThmM/PartII:ThmM.postProb_model_eq_sum`<br>`ThmM/PostP:ThmM.lintegral_joint_theta, ThmM.postProb_slice_hellinger_le, ThmM.theta_lintegral_le`<br>`ThmM/ScoreF1:ThmM.mS_eq_mConst, ThmM.postModel_eq_general, ThmM.postModel_eq_ratio, ThmM.postNum_model_eq`<br>**T4** `Thm4/Positive:Thm4.Positive.Zev_eq_mS_empty_mul_Z0bar_mul_pi0_exp_d, Thm4.Positive.gammaPhi_one_eq, Thm4.Positive.mS_pos_of_valid, Thm4.Positive.piPost_eq`<br>`Thm4/PosteriorOrderCore:Thm4.PosOrderCore.Zev, Thm4.PosOrderCore.Zev_eq_mS_empty_mul_Z0bar_mul_pi0_exp_d, Thm4.PosOrderCore.gammaPhi_one_eq, Thm4.PosOrderCore.mS_pos_of_valid, Thm4.PosOrderCore.postProb_model_event, Thm4.PosOrderCore.postProb_singleton_eq, Thm4.PosOrderCore.postProb_sum_eq_one, Thm4.PosOrderCore.rRatio, Thm4.PosOrderCore.sum_gammaPhi_one`<br>`Thm4/Statement:Zev, islandRun, rRatio` |
| `Posterior/ClosedForm:DS_pos` | M 227 | 2 | **M, F, P, T3, T4** `Posterior/ClosedForm:mS_pos`<br>**M, F, P** `Cor2G/DetFacts:mS_le_pow_mul`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.ellr_pos, Cor2G.P1SelInst.p1SelAtOfResid`<br>`Cor2G/Part1/Select:Cor2G.P1Sel.P1SelAt`<br>**T3** `ThmM/PartII:ThmM.log_scoreW, ThmM.scoreW_pos`<br>`ThmM/ScoreF1:ThmM.lemma_F1_ii_upper` |
| `Posterior/ClosedForm:QS_nonneg` | M 230 | 2 | **M, F, P, T3, T4** `Posterior/ClosedForm:bPost_pos, mS_eq, mS_pos`<br>**M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.ell_eq`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.QSr_nonneg, Cor2G.P1SelInst.ellr_eq, Cor2G.P1SelInst.ellr_pos, Cor2G.P1SelInst.p1SelAtOfResid`<br>`Cor2G/Part1/Select:Cor2G.P1Sel.P1SelAt`<br>**T3** `ThmM/PartII:ThmM.log_scoreW, ThmM.postModel_le_exp, ThmM.scoreW_pos`<br>`ThmM/PartIII:ThmM.tendsto_postModel_zero_of_ssuperset` |
| `Posterior/ClosedForm:bPost_pos` | M 233 | 2 | **M, F, P, T3, T4** `Posterior/ClosedForm:inner_u, joint_lintegral`<br>**M, F, P** `Cor2G/DetFacts:mS_le_pow_mul`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.Glo_aux, Cor2G.P1PostResid.Gup_aux`<br>**T3** `ThmM/PostP:ThmM.hellMeanBound_nonneg, ThmM.integrable_PsiV, ThmM.integral_PsiV` |
| `Posterior/ClosedForm:mS_pos` | M 236 | 9 | **M, F, P, T3, T4** `Posterior/ClosedForm:inner_u, postNum_univ_pos_lt_top`<br>**M, F, P** `Cor2G/CapPosterior:postModelCap_le_ratio, postNum_cap_pos_lt_top`<br>`Cor2G/DetFacts:D11`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.postF_model`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.D11_of, Cor2G.P1SelInst.post_le_of`<br>**T3** `ThmM/PostP:ThmM.postProb_slice_hellinger_le`<br>`ThmM/ScoreF1:ThmM.postModel_eq_general`<br>**T4** `Thm4/PosteriorOrderCore:Thm4.PosOrderCore.mS_pos_of_valid` |
| `Posterior/ClosedForm:m_const` | M 247 | 21 | **M, F, P, T3, T4** `Posterior/ClosedForm:mS_eq` |
| `Posterior/ClosedForm:mS_eq` | M 269 | 7 | **M, F, P, T3, T4** `Posterior/ClosedForm:inner_u`<br>**M, F, P** `Cor2G/DetFacts:mS_le_pow_mul` |
| `Posterior/ClosedForm:igDens_nonneg` | M 277 | 5 | **M, F, P, T3, T4** `Posterior/ClosedForm:igMeasure_Ioi, inner_u`<br>**M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.chi_joint`<br>**T3** `ThmM/PostP:ThmM.ig_integral_eq, ThmM.joint_nonneg, ThmM.theta_lintegral_le` |
| `Posterior/ClosedForm:uInt` | M 284 | 2 | **M, F, P, T3, T4** `Posterior/ClosedForm:inner_u, joint_eq` |
| `Posterior/ClosedForm:joint_eq` | M 287 | 3 | **M, F, P, T3, T4** `Posterior/ClosedForm:cond_law_integral`<br>**M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.inner_joint`<br>**T3** `ThmM/PostP:ThmM.lintegral_joint_theta` |
| `Posterior/ClosedForm:inner_u` | M 292 | 44 | **M, F, P, T3, T4** `Posterior/ClosedForm:cond_law_integral`<br>**M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.inner_joint`<br>**T3** `ThmM/PostP:ThmM.lintegral_joint_theta` |
| `Posterior/ClosedForm:igMeasure` | M 338 | 1 | **M, F, P, T3, T4** `Posterior/ClosedForm:cond_law_integral, igMeasure_Ioi`<br>**T3** `ThmM/PostP:ThmM.igMeasure_Iic, ThmM.igMeasure_isProb, ThmM.igMeasure_univ, ThmM.ig_ae_pos, ThmM.ig_integrable_id, ThmM.ig_integrable_sq, ThmM.ig_integral_eq, ThmM.ig_moment_one, ThmM.ig_moment_two, ThmM.ig_variance, ThmM.integrable_PsiV, ThmM.integral_PsiV, ThmM.lintegral_ig_PsiV` |
| `Posterior/ClosedForm:igMeasure_Ioi` | M 340 | 8 | **M, F, P, T3, T4** `Posterior/ClosedForm:joint_lintegral`<br>**T3** `ThmM/PostP:ThmM.igMeasure_univ` |
| `Posterior/ClosedForm:WK_pos` | M 349 | 6 | **M, F, P, T3, T4** `Posterior/ClosedForm:modelPrior_empty_pos, modelPrior_nonneg`<br>**M, F, P** `Cor2G/CapPosterior:CapAux.modelPrior_pos`<br>`Cor2G/DetFacts:D11`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.ell_eq, Cor2G.P1PostResid.kappaF_pos`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.D11_of, Cor2G.P1SelInst.ellr_eq, Cor2G.P1SelInst.ellr_ratio`<br>**T3** `ThmM/ScoreF1:ThmM.postModel_eq_ratio`<br>**T4** `Thm4/PosteriorOrderCore:Thm4.PosOrderCore.modelPrior_pos_of_mem_Omega` |
| `Posterior/ClosedForm:modelPrior_nonneg` | M 356 | 3 | **M, F, P, T3, T4** `Posterior/ClosedForm:cond_law_integral`<br>**M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.chi_joint, Cor2G.P1PostResid.inner_joint, Cor2G.P1PostResid.postF_model`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.post_le_of`<br>**T3** `ThmM/PostP:ThmM.joint_nonneg, ThmM.lintegral_joint_theta, ThmM.postProb_slice_hellinger_le, ThmM.theta_lintegral_le`<br>`ThmM/ScoreF1:ThmM.postModel_eq_general`<br>**T4** `Thm4/PosteriorOrderCore:Thm4.PosOrderCore.postNum_univ_toReal, Thm4.PosOrderCore.postProb_model_event` |
| `Posterior/ClosedForm:modelPrior_empty_pos` | M 360 | 5 | **M, F, P, T3, T4** `Posterior/ClosedForm:postNum_univ_pos_lt_top`<br>**M, F, P** `Cor2G/CapPosterior:postNum_cap_pos_lt_top` |
| `Posterior/ClosedForm:cond_law_integral` | M 368 | 15 | **M, F, P, T3, T4** `Posterior/ClosedForm:joint_lintegral` |
| `Posterior/ClosedForm:joint_lintegral` | M 385 | 6 | **M, F, P, T3, T4** `Posterior/ClosedForm:postNum_univ_eq`<br>**M, F, P, T3** `ThmS/Summaries:TS.postNum_model`<br>**M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.Zc_eq, Cor2G.P1PostResid.chiM_aux, Cor2G.P1PostResid.postF_slice, Cor2G.P1PostResid.postF_univ`<br>**T3** `ThmM/ScoreF1:ThmM.postNum_model_eq`<br>**T4** `Thm4/PosteriorOrderCore:Thm4.PosOrderCore.postProb_model_event` |
| `Posterior/ClosedForm:postNum_univ_eq` | M 396 | 6 | **M, F, P, T3, T4** `Posterior/ClosedForm:postNum_univ_pos_lt_top`<br>**M, F, P, T3** `ThmS/Summaries:TS.postProb_model_add_le, TS.postProb_model_mono`<br>**T3** `ThmM/PostP:ThmM.postProb_slice_hellinger_le`<br>`ThmM/ScoreF1:ThmM.postModel_eq_general`<br>**T4** `Thm4/PosteriorOrderCore:Thm4.PosOrderCore.postNum_univ_toReal` |
| `Posterior/ClosedForm:empty_mem_Omega` | M 403 | 4 | **M, F, P, T3, T4** `Posterior/ClosedForm:postNum_univ_pos_lt_top`<br>**M, F, P** `Cor2G/CapPosterior:postNum_cap_pos_lt_top`<br>**T4** `Thm4/Positive:Thm4.Positive.existsUnique_isSuccMax_D`<br>`Thm4/PosteriorOrderCore:Thm4.PosOrderCore.Mn, Thm4.PosOrderCore.Mn_eq_exp_dMax_div, Thm4.PosOrderCore.Z0bar_pos, Thm4.PosOrderCore.dMax, Thm4.PosOrderCore.start_exp_mean_pos, Thm4.PosOrderCore.sum_gammaPhi_pos`<br>`Thm4/Statement:Mn, dMax` |
| `Posterior/ClosedForm:postNum_univ_pos_lt_top` | M 410 | 9 | **M, F, P, T3, T4** `Posterior/ClosedForm:postProb_mem_Icc`<br>**M, F, P, T3** `ThmS/Summaries:TS.postProb_model_add_le, TS.postProb_model_mono`<br>**M, F, P** `Cor2G/CapPosterior:postNum_cap_pos_lt_top, postProbCap_eq_div`<br>**T3** `ThmM/PartI:ThmM.postProb_le_add_sum`<br>`ThmM/PartII:ThmM.postProb_model_eq_sum, ThmM.postProb_univ_eq_one`<br>**T4** `Thm4/PosteriorOrderCore:Thm4.PosOrderCore.Zev_pos` |
| `Posterior/ClosedForm:postProb_mem_Icc` | M 421 | 14 | **M, F, P, T3** `ThmS/Summaries:TS.postProb_model_sub_le`<br>**M** `Cor2/LemmaR:Cor2.lossExact_nonneg`<br>`ThmS/Integrate:TS.PD.lossExact_le_one`<br>**T3** `ThmM/PartII:ThmM.tendsto_postModel_zero_of_not_superset`<br>`ThmM/PartIII:ThmM.tendsto_postModel_zero_of_ssuperset`<br>**T4** `Thm4/Positive:Thm4.Positive.piPost_nonneg`<br>`Thm4/PosteriorOrderCore:Thm4.PosOrderCore.pipPost_mem_Icc` |
| `Posterior/Conjugacy:lem_IGint` | M 23 | 21 | **M, F, P, T3, T4** `Posterior/Conjugacy:igDens_integral`<br>**F** `Posterior/Conjugacy:lem_IGint_lintegral`<br>**T3** `ThmM/PostP:ThmM.ig_moment_one, ThmM.ig_moment_two` |
| `Posterior/Conjugacy:igDens_integral` | M 45 | 12 | **M, F, P, T3, T4** `Posterior/ClosedForm:igMeasure_Ioi` |
| `Posterior/GaussInt:exists_orthDiag'` | M 25 | 16 | **M, F, P, T3, T4** `Posterior/GaussInt:lintegral_exp_neg_quad` |
| `Posterior/GaussInt:quad_orthDiag'` | M 42 | 6 | **M, F, P, T3, T4** `Posterior/GaussInt:lintegral_exp_neg_orthDiag, lintegral_exp_neg_quad` |
| `Posterior/GaussInt:lintegral_exp_neg_diag` | M 50 | 24 | **M, F, P, T3, T4** `Posterior/GaussInt:lintegral_exp_neg_orthDiag` |
| `Posterior/GaussInt:lintegral_exp_neg_orthDiag` | M 76 | 26 | **M, F, P, T3, T4** `Posterior/GaussInt:lintegral_exp_neg_quad` |
| `Posterior/GaussInt:lintegral_exp_neg_quad` | M 105 | 40 | **M, F, P, T3, T4** `Posterior/GaussInt:lintegral_exp_neg_quad_shift` |
| `Posterior/GaussInt:lintegral_exp_neg_quad_shift` | M 147 | 6 | **M, F, P, T3, T4** `Posterior/ClosedForm:lem_slab_lintegral`<br>**M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.chi_weight`<br>**T3** `ThmM/PostP:ThmM.lintegral_quad_gauss_le, ThmM.theta_lintegral_le` |
| `Prior/ModelPrior:wPrior` | M 20 | 1 | **M, F, P, T3, T4** `Prior/Lemmas:qPrior, varpi_eq, wPrior_nonneg, wPrior_pos, wPrior_zero`<br>`Prior/ModelPrior:varpi`<br>**M, F, P** `Cor2G/DetFacts:D11, sum_wPrior_subsets_eq_one, wPrior_div_le_pow, wPrior_le_pow_mul`<br>`Cor2G/Part1/DistInst:Cor2G.P1Inst.wF, Cor2G.P1Inst.wF_D3c, Cor2G.P1Inst.wF_of_le`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.ell_eq`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.D11_of, Cor2G.P1SelInst.ellr_eq, Cor2G.P1SelInst.wtp, Cor2G.P1SelInst.wtp_eq`<br>`Prior/Lemmas:RPrior, RPrior_succ, lem_prior_e, qPrior_succ_mul, wPrior_ge, wPrior_ne_zero, wPrior_ratio_le, wPrior_succ_mul`<br>**T3** `ThmM/PartII:ThmM.log_scoreW, ThmM.postModel_le_exp, ThmM.wPrior_card_pos`<br>`ThmM/PartIII:ThmM.tendsto_postModel_zero_of_ssuperset`<br>`ThmM/ScoreF1:ThmM.lemma_F1_o, ThmM.postModel_eq_ratio, ThmM.scoreW, ThmM.wPrior_ratio_le_choose, ThmM.wPrior_ratio_le_choose_nat`<br>**T4** `Thm4/Statement:D0Table, drawBackward` |
| `Prior/ModelPrior:capK` | M 23 | 1 | **M, F, P, T3, T4** `Posterior/ClosedForm:WK_pos`<br>`Prior/Lemmas:WK`<br>`Prior/ModelPrior:Omega, varpi`<br>**M, F, P, T4** `Prior/Lemmas:capK_le`<br>**M, F, P** `Cor2G/CapPosterior:CapAux.card_le_capK_of_mem, postProbCap_eq_postProb_of_capK_le`<br>`Cor2G/DetFacts:D11`<br>`Cor2G/Part1/Dist:Cor2G.RedSetting.Omw, Cor2G.RedSetting.lem2_2_tier1, Cor2G.RedSetting.mem_Omw`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.OmwF, Cor2G.P1PostResid.mem_Fcap_iff`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.S0_mem_Omega`<br>`Cor2G/RefAndTransfer:omegaOf`<br>**M** `Dist/Dist1/Meas:D1.meas_mem_Omega`<br>**T3** `ThmM/ScoreF1:ThmM.isRegular_capK`<br>**T4** `Thm4/Positive:Thm4.Positive.Kc_eq`<br>`Thm4/Statement:Kc` |
| `Prior/ModelPrior:varpi` | M 26 | 2 | **M, F, P, T3, T4** `Prior/Lemmas:varpi_eq`<br>`Prior/ModelPrior:modelPrior`<br>**M, F, P** `Cor2G/RefAndTransfer:jointH, measurable_jointH`<br>**M** `Dist/Dist1/Meas:D1.meas_modelPrior` |
| `Prior/ModelPrior:Omega` | M 34 | 2 | **M, F, P, T3, T4** `Posterior/Basic:postNum`<br>`Posterior/ClosedForm:empty_mem_Omega, postNum_univ_eq`<br>**M, F, P, T3** `ThmS/Summaries:TS.postNum_model`<br>**M, F, P** `Cor2G/CapPosterior:CapAux.card_le_capK_of_mem, CapAux.modelPrior_pos, CapAux.postNum_congr_of_forall, CapAux.postNum_model_single, postModelCap_le_ratio`<br>`Cor2G/DetFacts:D11`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.Fcap, Cor2G.P1PostResid.mem_Fcap_iff, Cor2G.P1PostResid.postProbCap_le_postF`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.S0_mem_Omega, Cor2G.P1SelInst.post_le_of`<br>`Cor2G/RefAndTransfer:OmegaH_gramHn`<br>**M** `Dist/Dist1/Meas:D1.meas_mem_Omega, D1.meas_postNum`<br>**T3** `Dist/LemmaX/CondLaw:LX.postNum_eq_sum`<br>`ThmM/PartI:ThmM.postProb_hellinger_le_split`<br>`ThmM/PartII:ThmM.postProb_model_eq_sum, ThmM.thm_mis_partII`<br>`ThmM/PostP:ThmM.postProb_slice_hellinger_le`<br>`ThmM/ScoreF1:ThmM.isRegular_Omega, ThmM.postModel_eq_general, ThmM.postModel_eq_ratio, ThmM.postNum_model_eq`<br>**T4** `Thm4/Positive:Thm4.Positive.Gbar_le_one_of_mem_Omega, Thm4.Positive.Mn_eq_exp_dMax_div, Thm4.Positive.Zev_eq_mS_empty_mul_Z0bar_mul_pi0_exp_d, Thm4.Positive.existsUnique_isSuccMax_D, Thm4.Positive.gamma0_pos, Thm4.Positive.gammaPhi_one_eq, Thm4.Positive.gammaPhi_pos_of_mem_Omega, Thm4.Positive.gammaPhi_zero, Thm4.Positive.hpmPost_mem_Omega, Thm4.Positive.modelPrior_pos_of_mem_Omega, Thm4.Positive.muT_eq_zero_of_not_mem, Thm4.Positive.muT_mul_Gbar_eq, Thm4.Positive.muT_nonneg, Thm4.Positive.muT_pos_of_mem_Omega, Thm4.Positive.muT_sum_eq_one, Thm4.Positive.pi0_eq_zero_of_not_mem, Thm4.Positive.pi0_mul_exp_d_sub_dMax_sum, Thm4.Positive.pi0_pos_of_mem_Omega, Thm4.Positive.pi0_sum_eq_one, Thm4.Positive.piPost_div_pi0_eq, Thm4.Positive.piPost_div_pi0_le_Mn, Thm4.Positive.piPost_eq, Thm4.Positive.piPost_le_Mn_mul_pi0, Thm4.Positive.piPost_pos_of_mem_Omega, Thm4.Positive.piPost_sum_eq_one, Thm4.Positive.pipPost_eq_sum, Thm4.Positive.qPhi_sum_eq_one, Thm4.Positive.succMax_eq_of_mem_subset, Thm4.Positive.sum_gammaPhi_pos`<br>`Thm4/PosteriorOrderCore:Thm4.PosOrderCore.Mn, Thm4.PosOrderCore.Mn_eq_exp_dMax_div, Thm4.PosOrderCore.Z0bar, Thm4.PosOrderCore.Zev, Thm4.PosOrderCore.Zev_eq_mS_empty_mul_Z0bar_mul_pi0_exp_d, Thm4.PosOrderCore.dMax, Thm4.PosOrderCore.gamma0_pos, Thm4.PosOrderCore.gammaPhi, Thm4.PosOrderCore.gammaPhi_one_eq, Thm4.PosOrderCore.gammaPhi_pos_of_mem_Omega, Thm4.PosOrderCore.gammaPhi_zero, Thm4.PosOrderCore.modelPrior_pos_of_mem_Omega, Thm4.PosOrderCore.one_le_Mn, Thm4.PosOrderCore.pi0, Thm4.PosOrderCore.pi0_eq_zero_of_not_mem, Thm4.PosOrderCore.pi0_nonneg, Thm4.PosOrderCore.pi0_pos_of_mem_Omega, Thm4.PosOrderCore.pi0_sum_eq_one, Thm4.PosOrderCore.piPost_div_pi0_eq, Thm4.PosOrderCore.piPost_div_pi0_le_Mn, Thm4.PosOrderCore.piPost_le_Mn_mul_pi0, Thm4.PosOrderCore.pipPost_eq_sum, Thm4.PosOrderCore.postProb_model_event, Thm4.PosOrderCore.postProb_singleton_eq, Thm4.PosOrderCore.postProb_singleton_pos, Thm4.PosOrderCore.postProb_sum_eq_one, Thm4.PosOrderCore.qPhi, Thm4.PosOrderCore.qPhi_one_eq_piPost, Thm4.PosOrderCore.qPhi_sum_eq_one, Thm4.PosOrderCore.qPhi_zero_eq_pi0, Thm4.PosOrderCore.start_exp_mean_pos, Thm4.PosOrderCore.sum_gammaPhi_one, Thm4.PosOrderCore.sum_gammaPhi_one_start, Thm4.PosOrderCore.sum_gammaPhi_pos`<br>`Thm4/Proof:thm_smc_guarded, thm_smc_part4, thm_smc_random_calib_fixedN`<br>`Thm4/Statement:IsSuccMax, Mn, ScoredSpec, Z0bar, Zev, dMax, gammaPhi, pi0, piBar, qPhi` |
| `Prior/ModelPrior:modelPrior` | M 38 | 1 | **M, F, P, T3, T4** `Posterior/Basic:joint`<br>`Posterior/ClosedForm:cond_law_integral, joint_eq, joint_lintegral, modelPrior_empty_pos, modelPrior_nonneg, postNum_univ_eq, postNum_univ_pos_lt_top`<br>**M, F, P, T3** `ThmS/Summaries:TS.postNum_model`<br>**M, F, P** `Cor2G/CapPosterior:CapAux.modelPrior_pos, CapAux.postNum_model_single, postModelCap_le_ratio, postNum_cap_pos_lt_top`<br>`Cor2G/DetFacts:D11`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.Zc_eq, Cor2G.P1PostResid.chi_joint, Cor2G.P1PostResid.ell_eq, Cor2G.P1PostResid.inner_joint, Cor2G.P1PostResid.postF_model, Cor2G.P1PostResid.postF_slice, Cor2G.P1PostResid.slice_ne_top, Cor2G.P1PostResid.slice_v`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.D11_of, Cor2G.P1SelInst.ellr_eq, Cor2G.P1SelInst.ellr_ratio, Cor2G.P1SelInst.post_le_of`<br>`Cor2G/RefAndTransfer:jointH_gramHn`<br>**M** `Dist/Dist1/Meas:D1.meas_joint, D1.meas_modelPrior`<br>**T3** `ThmM/PartII:ThmM.postProb_model_eq_sum`<br>`ThmM/PostP:ThmM.lintegral_joint_theta, ThmM.postProb_slice_hellinger_le, ThmM.theta_lintegral_le`<br>`ThmM/ScoreF1:ThmM.postModel_eq_general, ThmM.postModel_eq_ratio, ThmM.postNum_model_eq`<br>**T4** `Thm4/Positive:Thm4.Positive.gammaPhi_one_eq, Thm4.Positive.modelPrior_pos_of_mem_Omega, Thm4.Positive.piPost_eq`<br>`Thm4/PosteriorOrderCore:Thm4.PosOrderCore.Zev, Thm4.PosOrderCore.gamma0, Thm4.PosOrderCore.gammaPhi_one_eq, Thm4.PosOrderCore.modelPrior_pos_of_mem_Omega, Thm4.PosOrderCore.postProb_model_event, Thm4.PosOrderCore.postProb_singleton_eq, Thm4.PosOrderCore.postProb_sum_eq_one`<br>`Thm4/Statement:Zev, gamma0` |
| `Prior/Slab:a0` | M 24 | 1 | **M, F, P, T3, T4** `Posterior/Basic:joint`<br>`Posterior/ClosedForm:a0_pos, inner_u, mS, mS_eq, nuPost, uInt`<br>**M, F, P** `Cor2G/DetFacts:mS_le_pow_mul`<br>`Cor2G/Part1/Bridge:Cor2G.P1Bridge.sphereNetHyp_holds`<br>`Cor2G/Part1/Dist:Cor2G.RedSetting.lem2_2, Cor2G.RedSetting.nu_eq`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.K0n, Cor2G.P1PostResid.K0n_pos, Cor2G.P1PostResid.chi_joint, Cor2G.P1PostResid.measurable_joint'`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.K0, Cor2G.P1SelInst.K0_pos`<br>`Cor2G/Part1/Select:Cor2G.P1Sel.U2, Cor2G.P1Sel.eq3_1, Cor2G.P1Sel.lem3_2`<br>`Cor2G/Part2/Defs:Cor2G.FamilyFG`<br>`Cor2G/Part2/FGKernelStep:Cor2G.prop_family_fg_implies_K_of_rep`<br>`Cor2G/Part2/FGStepRep:Cor2G.FGS.pW_dens, Cor2G.fgStepRep_of_familyFG, Cor2G.prop_family_fg_implies_K`<br>`Cor2G/Part2/FamilyFG:Cor2G.FGStepRep, Cor2G.fgCK, Cor2G.fgCp, Cor2G.fgCp_nonneg, Cor2G.lemDens_const_le, Cor2G.prop_family_fg_implies_K_of_steps`<br>`Cor2G/RefAndTransfer:jointH, measurable_igDens_ab`<br>**M** `Dist/Dist1/Meas:D1.meas_igDens, D1.meas_joint`<br>**P** `Cor2G/Part1/Adapters:Cor2G.P1Bridge.sphereNetHyp_holds`<br>**T3** `ThmM/PartI:ThmM.tendsto_condMeanV, ThmM.tendsto_condVarV`<br>`ThmM/PartIII:ThmM.tendsto_postModel_zero_of_ssuperset`<br>`ThmM/PostP:ThmM.theta_lintegral_le`<br>`ThmM/ScoreF1:ThmM.mConst` |
| `Prior/Slab:b0` | M 26 | 1 | **M, F, P, T3, T4** `Posterior/Basic:joint`<br>`Posterior/ClosedForm:b0_pos, bPost, inner_u, mS, mS_eq, m_const, uInt`<br>**M, F, P** `Cor2G/DetFacts:mS_le_pow_mul`<br>`Cor2G/Part1/Dist:Cor2G.RedSetting.b, Cor2G.RedSetting.lem2_1, Cor2G.RedSetting.lem2_2`<br>`Cor2G/Part1/PostResid:Cor2G.P1PostResid.Glo_aux, Cor2G.P1PostResid.Gup_aux, Cor2G.P1PostResid.K0n, Cor2G.P1PostResid.K0n_pos, Cor2G.P1PostResid.chi_joint, Cor2G.P1PostResid.ellF, Cor2G.P1PostResid.ell_eq, Cor2G.P1PostResid.mS_eq_K0n, Cor2G.P1PostResid.measurable_GS, Cor2G.P1PostResid.measurable_GS', Cor2G.P1PostResid.measurable_joint'`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.K0, Cor2G.P1SelInst.K0_pos, Cor2G.P1SelInst.bbr, Cor2G.P1SelInst.bbr_eq_mul, Cor2G.P1SelInst.ellr_eq, Cor2G.P1SelInst.ellr_pos, Cor2G.P1SelInst.mS_eq_K0, Cor2G.P1SelInst.two_bbr_add`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.good_compl_le`<br>`Cor2G/Part1/Select:Cor2G.P1Sel.P1SelAt, Cor2G.P1Sel.S2c, Cor2G.P1Sel.U2, Cor2G.P1Sel.dpp, Cor2G.P1Sel.ev_NII`<br>`Cor2G/Part2/FGReductions:Cor2G.fg0_implies_fg`<br>`Cor2G/RefAndTransfer:jointH, measurable_igDens_ab`<br>`Cor2G/Statement:FamilyFG0`<br>**M** `Dist/Dist1/Meas:D1.meas_igDens, D1.meas_joint`<br>**T3** `ThmM/PartI:ThmM.tendsto_condMeanV`<br>`ThmM/PartII:ThmM.log_scoreW, ThmM.postModel_le_exp, ThmM.scoreW_pos, ThmM.tendsto_postModel_zero_of_not_superset`<br>`ThmM/PartIII:ThmM.tendsto_postModel_zero_of_ssuperset`<br>`ThmM/PostP:ThmM.theta_lintegral_le`<br>`ThmM/ScoreF1:ThmM.mConst, ThmM.mS_eq_mConst, ThmM.scoreW` |
| `Prior/Slab:gram` | M 29 | 2 | **M, F, P, T3, T4** `Posterior/ClosedForm:gram_eq_Aof`<br>`Prior/Slab:slabDens`<br>**M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.measurable_slabDens'`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.D1Q_of, Cor2G.P1SelInst.D5_of, Cor2G.P1SelInst.SelResid`<br>`Cor2G/Part1/SelResid:Cor2G.P1SelResid.D10_of, Cor2G.P1SelResid.D6_of, Cor2G.P1SelResid.gramE2_of`<br>`Cor2G/Part1/Select:Cor2G.P1Sel.Flam, Cor2G.P1Sel.Flam_S0, Cor2G.P1Sel.Flam_union, Cor2G.P1Sel.P1SelAt, Cor2G.P1Sel.U2`<br>`Cor2G/RefAndTransfer:gramSH_gramHn, rssH_gramHn`<br>**M** `Dist/Dist1/Meas:D1.meas_gram, D1.meas_gram1, D1.meas_slabDens`<br>**T3** `ThmM/LimitsF2:ThmM.gram_apply_eq, ThmM.gram_univ_quad, ThmM.lemma_F2_a`<br>`ThmM/PartI:ThmM.gram_quad_of_univ`<br>`ThmM/PartII:ThmM.postModel_le_exp`<br>`ThmM/PostP:ThmM.gram_quad_empty, ThmM.gram_quad_of_le_lambdaMin, ThmM.postProb_slice_hellinger_le, ThmM.quad_Hmat_ge, ThmM.theta_lintegral_le`<br>`ThmM/ScoreF1:ThmM.gram_rayleigh, ThmM.lemma_F1_i, ThmM.lemma_F1_ii, ThmM.lemma_F1_ii_lower, ThmM.lemma_F1_iii` |
| `Prior/Slab:slabDens` | M 33 | 4 | **M, F, P, T3, T4** `Posterior/Basic:joint`<br>`Posterior/ClosedForm:inner_u, slabDens_eq, slab_lik_lintegral, uInt`<br>**M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.measurable_slabDens'`<br>`Cor2G/RefAndTransfer:jointH_gramHn`<br>**M** `Dist/Dist1/Meas:D1.meas_slabDens` |
| `Prior/Slab:igDens` | M 39 | 2 | **M, F, P, T3, T4** `Posterior/Basic:joint`<br>`Posterior/ClosedForm:cond_law_integral, igDens_nonneg, igMeasure, igMeasure_Ioi, inner_u, uInt`<br>`Posterior/Conjugacy:igDens_integral`<br>**M, F, P** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.chi_joint, Cor2G.P1PostResid.ig_mgf, Cor2G.P1PostResid.inner_joint, Cor2G.P1PostResid.measurable_igDens', Cor2G.P1PostResid.measurable_joint', Cor2G.P1PostResid.slice_v`<br>`Cor2G/RefAndTransfer:jointH, measurable_igDens_ab`<br>**M** `Dist/Dist1/Meas:D1.meas_igDens, D1.meas_joint`<br>**T3** `ThmM/PostP:ThmM.igMeasure_Iic, ThmM.ig_integral_eq, ThmM.ig_moment_one, ThmM.ig_moment_two, ThmM.lintegral_ig_PsiV, ThmM.lintegral_joint_theta, ThmM.measurable_igDens, ThmM.postProb_slice_hellinger_le, ThmM.theta_lintegral_le` |
| `Probability/ChiSquare:neg_log_one_sub_le` | M 26 | 24 | **M, F, P** `Cor2G/Part2/FamilyFG:Cor2G.log_one_add_sub_ge_neg_sq`<br>`Probability/ChiSquare:chiSq_mgf_bound_right` |
| `Probability/ChiSquare:log_one_add_ge` | M 51 | 29 | **M, F, P** `Cor2G/Part1/Dist:Cor2G.P1D.log_one_add_ge`<br>`Cor2G/Part2/FamilyFG:Cor2G.log_one_add_sub_ge_neg_sq` |
| `Probability/ChiSquare:ChiSqMgf` | M 172 | 2 | **M, F, P** `Probability/ChiSquare:ChiSqMgf.integrable`<br>`Probability/Gaussian:chiSqMgf_dotProduct_self, chiSqMgf_proj` |
| `Probability/ChiSquare:ChiSqMgfLe` | M 177 | 4 | **M, F, P** `Probability/Gaussian:chiSqMgfLe_of_le_proj` |
| `Probability/ChiSquare:chiSq_mgf_bound_right` | M 222 | 15 | **M, F, P** `Cor2G/Part1/Tools:Cor2G.lm_arith` |
| `Probability/Gaussian:stdGaussPi` | M 24 | 1 | **M, F, P** `Cor2G/Part1/Tools:Cor2G.gauss_lintegral_exp_dot, Cor2G.gauss_sq_mgf, Cor2G.lemSC_trunc_mgf`<br>`Cor2G/Part2/ChiSquareDensity:Cor2G.lintegral_stdGaussPi_pair_sqNorm, Cor2G.stdGaussPi_map_pair, Cor2G.stdGaussPi_map_splitFin, Cor2G.stdGaussPi_map_sqNorm_eq_withDensity, Cor2G.stdGaussPi_map_sqNorm_mulVec, Cor2G.stdGaussPi_map_sqNorm_transpose_mulVec, Cor2G.stdGaussPi_map_transpose_mulVec`<br>`Cor2G/Part2/Defs:Cor2G.FamilyFG`<br>`Cor2G/Part2/FGKernelStep:Cor2G.FGK.fjKernel, Cor2G.FGK.fjKernel_apply, Cor2G.FGK.gaussMat_map_rotG, Cor2G.FGK.map_gram_eq_bind, Cor2G.FGK.map_sqNorm_affine_eq, Cor2G.FGK.map_vAff, Cor2G.FGK.pi_rowFn_law, Cor2G.FGK.rowLaw_eq_rowFn, Cor2G.FGK.tvLaw_gauss_eq, Cor2G.fjKernelLemma_holds`<br>`Cor2G/Part2/FGReductions:Cor2G.charFun_std_dot, Cor2G.core_reduction, Cor2G.fg0_implies_fg, Cor2G.fgh_implies_fg, Cor2G.schur_law, Cor2G.stdGauss_dot_integrable`<br>`Cor2G/Part2/FGStepRep:Cor2G.FGS.fgKer, Cor2G.FGS.fgKer_apply, Cor2G.FGS.gauss_shift_le, Cor2G.FGS.pWKer, Cor2G.FGS.pWKer_apply, Cor2G.FGS.pW_eq_prod, Cor2G.FGS.refLaw_eq, Cor2G.FGS.repr_G_eq, Cor2G.FGS.repr_P_eq, Cor2G.FGS.rowLaw_eq_rowGF, Cor2G.FGS.slice_eq, Cor2G.FGS.tail_lhs_eq, Cor2G.FGS.vpart_le, Cor2G.fgStepRep_of_familyFG`<br>`Cor2G/Statement:FamilyFG0, FamilyFGH, FamilyFJ`<br>`Dist/LemmaX/GaussDens:LX.stdGaussPi_eq_withDensity`<br>`Probability/Gaussian:chiSqMgfLe_of_le_proj, chiSqMgf_dotProduct_self, chiSqMgf_proj, lintegral_exp_diag, lintegral_exp_le_proj, lintegral_exp_orthDiag, stdGaussPi_eq_map, stdGaussPi_map_dotProduct, stdGaussPi_map_mulVec_of_mul_transpose, stdGaussPi_map_orth`<br>`ThmS/FD/Chi:TS.chi_trunc`<br>**M** `Cor2/Counterexamples:Cor2CE.cov_mu1, Cor2CE.cov_std, Cor2CE.cs_res_law, Cor2CE.gdes, Cor2CE.gdes_integral_comp, Cor2CE.integral_dot, Cor2CE.integral_dot_comp, Cor2CE.integral_dot_mul, Cor2CE.integral_dot_sq, Cor2CE.isGaussian_stdGaussPi, Cor2CE.lintegral_exp_dot, Cor2CE.memLp_dot, Cor2CE.mu1, Cor2CE.mu1_map_fst, Cor2CE.rowLaw_cand, Cor2CE.variance_dot`<br>`Cor2/NonVacuity:Cor2NV.QFull, Cor2NV.QGen, Cor2NV.boundedSNR_gen, Cor2NV.corr_gen, Cor2NV.covMat_gen, Cor2NV.indep_first2_lin, Cor2NV.map_first2, Cor2NV.map_fst_QGen, Cor2NV.memLp_coord, Cor2NV.trGen, trNull, trOV`<br>`ThmD/NonVacuity:integral_coord, integral_coord_mul, integral_coord_sq, integral_eval_stdGaussPi, nvTruth, nv_corr, nv_lintegral_mgf, nv_variance_wz`<br>**T4** `Thm4/Statement:normalLaw` |
| `Probability/Gaussian:dotProduct_self_nonneg'` | M 30 | 2 | **M, F, P** `Cor2G/Part1/Tools:Cor2G.gauss_lintegral_exp_dot`<br>`Cor2G/Part2/FGReductions:Cor2G.charFun_std_dot`<br>`Cor2G/Part2/FGStepRep:Cor2G.FGS.gauss_shift_le, Cor2G.FGS.hhMat_zero, Cor2G.FGS.le_rayleigh_of_le_lambdaMin, Cor2G.FGS.transpose_lower_bound, Cor2G.FGS.vpart_le`<br>`Probability/Gaussian:stdGaussPi_map_dotProduct`<br>**M** `Cor2/Counterexamples:Cor2CE.candGR_of_gram, Cor2CE.cs_res_law, Cor2CE.gd_subGaussian, Cor2CE.integral_dot_comp, Cor2CE.integral_dot_sq, Cor2CE.lintegral_exp_dot, Cor2CE.memLp_dot, Cor2CE.variance_dot`<br>`ThmD/NonVacuity:nv_lintegral_mgf, nv_subGaussian, nv_variance_wz` |
| `Probability/Gaussian:stdGaussPi_eq_map` | M 33 | 6 | **M, F, P** `Probability/Gaussian:stdGaussPi_map_orth`<br>**M** `Cor2/Counterexamples:Cor2CE.isGaussian_stdGaussPi` |
| `Probability/Gaussian:dotProduct_mulVec_mulVec_self` | M 40 | 3 | **M, F, P** `Cor2G/Part2/FGStepRep:Cor2G.FGS.box_of_good, Cor2G.FGS.t_bound, Cor2G.FGS.vpart_le`<br>`Probability/Gaussian:orthEquiv` |
| `Probability/Gaussian:orthLM` | M 45 | 5 | **M, F, P** `Probability/Gaussian:orthEquiv, orthLM_apply` |
| `Probability/Gaussian:orthLM_apply` | M 51 | 2 | **M, F, P** `Probability/Gaussian:orthEquiv` |
| `Probability/Gaussian:orthEquiv` | M 54 | 13 | **M, F, P** `Probability/Gaussian:stdGaussPi_map_orth` |
| `Probability/Gaussian:stdGaussPi_map_orth` | M 69 | 12 | **M, F, P** `Cor2G/Part2/FGKernelStep:Cor2G.FGK.gaussMat_map_rotG, Cor2G.FGK.tvLaw_gauss_eq`<br>`Cor2G/Part2/FGStepRep:Cor2G.FGS.pW_eq_prod, Cor2G.FGS.refLaw_eq, Cor2G.FGS.vpart_le`<br>`Probability/Gaussian:lintegral_exp_orthDiag` |
| `Probability/Gaussian:stdGaussPi_map_dotProduct` | M 84 | 33 | **M, F, P** `Cor2G/Part1/Tools:Cor2G.gauss_lintegral_exp_dot`<br>`Cor2G/Part2/FGReductions:Cor2G.charFun_std_dot, Cor2G.stdGauss_dot_integrable`<br>**M** `Cor2/Counterexamples:Cor2CE.cs_res_law, Cor2CE.integral_dot_comp, Cor2CE.lintegral_exp_dot, Cor2CE.memLp_dot, Cor2CE.variance_dot`<br>`Cor2/NonVacuity:Cor2NV.map_resC`<br>`ThmD/NonVacuity:nv_lintegral_mgf, nv_variance_wz` |
| `Probability/Gaussian:gaussianReal_abs_ge_le` | M 122 | 30 | **M, F, P** `Cor2G/Part2/FamilyFJ:Cor2G.FJ.gaussianReal_Ioo_ge` |
| `Probability/Gaussian:integral_gauss_exp_sq` | M 177 | 19 | **M, F, P** `Probability/Gaussian:gauss_exp_sq_lintegral` |
| `Probability/Gaussian:gauss_exp_sq_lintegral` | M 197 | 24 | **M, F, P** `Probability/Gaussian:integrable_gauss_exp_sq, integral_gauss_exp_sq'` |
| `Probability/Gaussian:quad_orthDiag` | M 227 | 5 | **M, F, P** `Probability/Gaussian:chiSqMgf_proj, lintegral_exp_orthDiag` |
| `Probability/Gaussian:integrable_gauss_exp_sq` | M 233 | 5 | **M, F, P** `Probability/Gaussian:lintegral_exp_diag` |
| `Probability/Gaussian:integral_gauss_exp_sq'` | M 239 | 4 | **M, F, P** `Probability/Gaussian:lintegral_exp_diag` |
| `Probability/Gaussian:lintegral_exp_diag` | M 245 | 14 | **M, F, P** `Cor2G/Part1/Tools:Cor2G.gauss_sq_mgf`<br>`Probability/Gaussian:lintegral_exp_orthDiag` |
| `Probability/Gaussian:lintegral_exp_orthDiag` | M 261 | 13 | **M, F, P** `Probability/Gaussian:chiSqMgf_proj` |
| `Probability/Gaussian:exists_orthDiag` | M 282 | 17 | **M, F, P** `Probability/Gaussian:orthDiag_idem` |
| `Probability/Gaussian:mulTranspose_eq_one` | M 300 | 2 | **M, F, P** `Cor2G/Part2/FGStepRep:Cor2G.FGS.slice_eq`<br>`Probability/Gaussian:orthDiag_idem` |
| `Probability/Gaussian:orthDiag_idem` | M 311 | 25 | **M, F, P** `Probability/Gaussian:chiSqMgf_proj` |
| `Probability/Gaussian:continuous_quad` | M 337 | 4 | **M, F, P** `Probability/Gaussian:chiSqMgfLe_of_le_proj, chiSqMgf_proj`<br>**T3** `ThmM/PostP:ThmM.continuous_quad` |
| `Probability/Gaussian:chiSqMgf_proj` | M 344 | 30 | **M, F, P** `Probability/Gaussian:chiSqMgfLe_of_le_proj, chiSqMgf_dotProduct_self` |
| `Probability/Gaussian:chiSqMgf_dotProduct_self` | M 375 | 4 | **M, F, P** `Cor2G/Part2/ChiSquareDensity:Cor2G.stdGaussPi_map_sqNorm_eq_withDensity` |
| `Probability/Gaussian:chiSqMgfLe_of_le_proj` | M 381 | 26 | **M, F, P** `Probability/Gaussian:lintegral_exp_le_proj` |
| `Probability/Gaussian:lintegral_exp_le_proj` | M 410 | 18 | **M, F, P** `ThmS/FD/Chi:TS.chi_trunc` |
| `Probability/Gaussian:stdGaussPi_map_mulVec_of_mul_transpose` | M 452 | 34 | **M, F, P** `Cor2G/Part2/ChiSquareDensity:Cor2G.stdGaussPi_map_pair, Cor2G.stdGaussPi_map_sqNorm_mulVec, Cor2G.stdGaussPi_map_transpose_mulVec` |
| `Probability/SubExp:chernoff_ge` | M 74 | 21 | **M, F, P** `Cor2G/Part1/Tools:Cor2G.lemSC_tail`<br>**P** `Cor2G/Part1/Tools:Cor2G.lemSC_net_tail` |
| `Probability/SubExp:pi_lintegral_exp_sum` | M 103 | 20 | **M, F, P** `Cor2G/Part1/Tools:Cor2G.lemSC_cumulant` |
| `Probability/SubExp:exp_neg_le_quad` | M 471 | 13 | **M, F, P** `Cor2G/Part1/Tools:Cor2G.exp_le_taylor3` |
| `Scale/Basic:affineY` | M 38 | 1 | **M, F, P** `Cor2G/CapPosterior:isHPMCap_affineY, mpmCap_affineY, pipCap_affineY, postModelCap_affineY, postProbCap_affineY`<br>`Cor2G/Part1/Bridge:Cor2G.P1Bridge.cor2g_part1_dist_impl_of_inst, Cor2G.P1Bridge.cor2g_part1_select_impl_of_inst`<br>`Scale/Basic:affineY_scaleY, dcol_affineY, exceptional_affineY, isConstVec_affineY, joint_affineY, lik_affineY, postNum_affineY, pret_affineY, sy_affineY, xbar_affineY, ybar_affineY, yraw_affineY, ystd_affineY`<br>`Scale/Hellinger:betaOrig_affineY, dH_affine, fittedMean_affineY, sigma2Orig_affineY` |
| `Scale/Basic:yraw_affineY` | M 41 | 2 | **M, F, P** `Scale/Basic:isConstVec_affineY, ystd_affineY` |
| `Scale/Basic:smean_affine` | M 44 | 7 | **M, F, P** `Scale/Basic:ssd_affine, ybar_affineY` |
| `Scale/Basic:ssd_affine` | M 52 | 7 | **M, F, P** `Scale/Basic:sy_affineY` |
| `Scale/Basic:xbar_affineY` | M 60 | 1 | **M, F, P** `Scale/Hellinger:fittedMean_affineY` |
| `Scale/Basic:dcol_affineY` | M 61 | 1 | **M, F, P** `Scale/Hellinger:betaOrig_affineY` |
| `Scale/Basic:pret_affineY` | M 65 | 1 | **M, F, P** `Scale/Basic:exceptional_affineY` |
| `Scale/Basic:ybar_affineY` | M 67 | 2 | **M, F, P** `Scale/Basic:ystd_affineY`<br>`Scale/Hellinger:fittedMean_affineY` |
| `Scale/Basic:sy_affineY` | M 70 | 2 | **M, F, P** `Scale/Basic:ystd_affineY`<br>`Scale/Hellinger:betaOrig_affineY, sigma2Orig_affineY` |
| `Scale/Basic:ystd_affineY` | M 75 | 7 | **M, F, P** `Scale/Basic:lik_affineY` |
| `Scale/Basic:isConstVec_affineY` | M 83 | 4 | **M, F, P** `Scale/Basic:exceptional_affineY` |
| `Scale/Basic:exceptional_affineY` | M 89 | 4 | **M, F, P** `Cor2G/CapPosterior:exceptional_scaleY`<br>`Cor2G/Part1/Bridge:Cor2G.P1Bridge.cor2g_part1_select_impl_of_inst` |
| `Scale/Basic:lik_affineY` | M 99 | 4 | **M, F, P** `Scale/Basic:joint_affineY` |
| `Scale/Basic:joint_affineY` | M 104 | 4 | **M, F, P** `Scale/Basic:postNum_affineY` |
| `Scale/Basic:postNum_affineY` | M 109 | 5 | **M, F, P** `Cor2G/CapPosterior:postProbCap_affineY` |
| `Scale/Basic:TruthSeq.affine` | M 130 | 5 | **M, F, P** `Scale/Basic:S0_affine, beff_affine, trueMean_affine`<br>`Scale/Hellinger:dH_affine` |
| `Scale/Basic:trueMean_affine` | M 138 | 9 | **M, F, P** `Cor2G/CapPosterior:Cor2G.candRes_trRed`<br>`Scale/Hellinger:dH_affine` |
| `Scale/Basic:scaleY` | M 149 | 1 | **M, F, P** `Cor2G/CapPosterior:exceptional_scaleY, postProbCap_scaleY`<br>`Cor2G/Part1/Bridge:Cor2G.P1Bridge.cor2g_part1_dist_impl_of_inst, Cor2G.P1Bridge.cor2g_part1_select_impl_of_inst`<br>`Scale/Basic:affineY_scaleY` |
| `Scale/Basic:affineY_scaleY` | M 151 | 5 | **M, F, P** `Cor2G/CapPosterior:exceptional_scaleY, postProbCap_scaleY`<br>`Cor2G/Part1/Bridge:Cor2G.P1Bridge.cor2g_part1_dist_impl_of_inst, Cor2G.P1Bridge.cor2g_part1_select_impl_of_inst` |
| `Scale/Basic:S0_affine` | M 158 | 4 | **M, F, P** `Cor2G/CapPosterior:Cor2G.trRed_S0` |
| `Scale/Basic:beff_affine` | M 164 | 5 | **M, F, P** `Cor2G/CapPosterior:Cor2G.trRed_beff` |
| `Scale/Hellinger:phi_affine` | M 21 | 12 | **M, F, P** `Scale/Hellinger:hellinger_affine` |
| `Scale/Hellinger:map_volume_affine` | M 34 | 7 | **M, F, P** `Scale/Hellinger:hellinger_affine` |
| `Scale/Hellinger:hellinger_affine` | M 43 | 38 | **M, F, P** `Scale/Hellinger:dH_affine` |
| `Scale/Hellinger:betaOrig_affineY` | M 86 | 5 | **M, F, P** `Scale/Hellinger:fittedMean_affineY` |
| `Scale/Hellinger:sigma2Orig_affineY` | M 92 | 4 | **M, F, P** `Scale/Hellinger:dH_affine` |
| `Scale/Hellinger:fittedMean_affineY` | M 99 | 10 | **M, F, P** `Scale/Hellinger:dH_affine` |
| `ThmD/Companion:SubGaussianAt` | M 34 | 4 | **M, F, P** `ThmS/Statement:nWindow`<br>**M** `Cor2/LemmaR:Cor2.full_to_cand_subGaussianAt`<br>`Cor2/Proof:Cor2.cor_many_dist_window_uncond, cor_many_dist_window` |
| `ThmD/Companion:NoNearCollinearityAt` | M 40 | 3 | **M, F, P** `ThmS/Statement:nWindow`<br>**M** `Cor2/LemmaR:Cor2.full_to_cand_noNearCollinearityAt`<br>`Cor2/Proof:Cor2.cor_many_dist_window_uncond, cor_many_dist_window` |
| `ThmS/Consts:TS.tendsto_logdiv` | M 81 | 3 | **M, F, P** `ThmS/Consts:TS.tendsto_rN` |
| `ThmS/Consts:TS.tendsto_rN` | M 85 | 3 | **M, F, P** `ThmS/Proof:TS.PD.exists_rate_index` |
| `ThmS/FD/Chi:TS.quad_eq_dot_proj` | M 30 | 8 | **M, F, P** `ThmS/FD/Chi:TS.chi_trunc` |
| `ThmS/Integrate:TS.PD.meas_exceptional` | M 70 | 8 | **M** `Cor2/LemmaR:Cor2.measurable_lossExact` |
| `ThmS/Integrate:TS.PD.meas_postProb_model` | M 79 | 8 | **M** `Cor2/LemmaR:Cor2.measurable_lossExact` |
| `ThmS/Integrate:TS.PD.lossExact_le_one` | M 111 | 8 | **M** `Cor2/LemmaR:Cor2.lossExact_le_one` |
| `ThmS/Proof:TS.PD.exists_rate_index` | M 38 | 8 | **M, F, P** `Cor2G/RefAndTransfer:transfer_part2_select` |
| `ThmS/Summaries:TS.one_le_of_not_exceptional` | M 27 | 4 | **M, F, P** `Cor2G/CapPosterior:cor2g_part1_pip_det, hpmCap_mpmCap_of_half, one_sub_pipCap_le, postProbCap_empty_incl`<br>`Cor2G/RefAndTransfer:transfer_part2_select`<br>**M** `Cor2/LemmaR:CandGaussianResidual.hpm_mpm_of_outerExpLE, Cor2.lossExact_nonneg`<br>`ThmS/Integrate:TS.PD.lossExact_le_one` |
| `ThmS/Summaries:TS.postNum_model` | M 34 | 9 | **M, F, P, T3** `ThmS/Summaries:TS.postProb_model_add_le, TS.postProb_model_mono`<br>**M, F, P** `Cor2G/CapPosterior:CapAux.postNum_model_single, postProbCap_model_add_le`<br>`Cor2G/Part1/SelInst:Cor2G.P1SelInst.post_le_of`<br>**T3** `ThmM/PartII:ThmM.postProb_model_eq_sum` |
| `ThmS/Summaries:TS.div_le_one_aux` | M 44 | 2 | **M, F, P, T3** `ThmS/Summaries:TS.postProb_model_add_le, TS.postProb_model_mono`<br>**M, F, P** `Cor2G/CapPosterior:postProbCap_mem_Icc, postProbCap_model_add_le, postProbCap_mono` |
| `ThmS/Summaries:TS.postProb_model_mono` | M 48 | 18 | **M, F, P, T3** `ThmS/Summaries:TS.postProb_model_sub_le`<br>**M, F, P** `ThmS/Summaries:TS.one_sub_pip_le` |
| `ThmS/Summaries:TS.postProb_model_add_le` | M 68 | 20 | **M, F, P, T3** `ThmS/Summaries:TS.hpm_mpm_of_half, TS.postProb_model_sub_le`<br>**T3** `ThmM/PartI:ThmM.postProb_hellinger_le_split`<br>`ThmM/PartIII:ThmM.thm_mis_partIII` |
| `ThmS/Summaries:TS.postProb_model_sub_le` | M 90 | 14 | **M, F, P, T3** `ThmS/Summaries:TS.hpm_mpm_of_half` |
| `ThmS/Summaries:TS.hpm_mpm_of_half` | M 129 | 24 | **M, F, P** `Cor2G/RefAndTransfer:transfer_part2_select`<br>**M** `Cor2/LemmaR:CandGaussianResidual.hpm_mpm_of_outerExpLE`<br>**T3** `ThmM/PartIII:ThmM.thm_mis_partIII` |
| `ThmS/Summaries:TS.one_sub_pip_le` | M 155 | 7 | **M, F, P** `Cor2G/RefAndTransfer:transfer_part2_select` |
| `ThmS/Summaries:TS.outer_markov` | M 164 | 8 | **M** `Cor2/LemmaR:CandGaussianResidual.hpm_mpm_of_outerExpLE` |

</details>

### Verification and historical evidence

Budgets count an authored declaration once, including its fields. Code lines exclude blanks and comments. Main supplies the counting text except for the four restorations on F. The census was checked against `Lean/scripts/lean_length.py`. Every B declaration appears in exactly one deletion wave. Every A declaration has a named user or explicit reservation. Both decisions refer to the pinned sources and the chosen replacement proofs. Project builds and verification of the replacement proof terms belong to the Lean pod.

<details>
<summary>V1 evidence archive — superseded policy, ref masks, original locations and historical caller lists</summary>

# Lean declaration inventory for R1, R2 and R3

**Decision. Keep the existing shared declarations and signatures.** Every proposed bypass in the A ledger has a named caller on a fetched Lean branch. The size-cutoff specialization can leave both new proofs. Several of its ingredients are also needed by the replacement window proof. The theorem statements and their companions stay locked.

| Disposition | Declarations / code lines / physical lines |
|---|---:|
| A · protected old-route declarations, including the requested prior library | 329 / 6,307 / 6,397 |
| B · candidate with no user on any audited ref after the two route changes | 0 / 0 / 0 |
| Within A · reachable from independent Cor 2G, Cor 2, Thm 3 or Thm 4 code with the six public theorem bodies cut | 50 / 411 / 411 |
| Within A · remaining entries with a branch caller | 279 / 5,896 / 5,986 |
| Within A · additional retained prior declarations reported at the manager’s request | 26 / 288 / 288 |

These counts measure existing declaration bodies. They are neither predicted savings nor an instruction to remove a module. The hard branch condition is literal. An unchanged caller on a frozen verification or shortening branch counts, including when that caller is itself part of the old proof. The independent-client subtotal answers a different question by stopping at the public theorem interfaces.

## Decisions for the Lean hand-off

- **Theorem 3.** In the frozen `ThmM/PostP:ThmM.theta_lintegral_le` proof, completing the conditional Gaussian square calls `LX.slabG_mul_likG_eq` from `Dist/LemmaX/CondLaw`. Keep that theorem at its existing path and type. The same module’s conditional tail proof and the conditional Gaussian identity have different users. Theorem 3 also uses `LX.modelMass` and `LX.postNum_eq_sum`. These names live in `Dist/LemmaX/ModelMass` on main and in `Dist/LemmaX/CondLaw` on older branches. The ledger follows the public names across that relocation.

- **Cor 2G.** `Cor2G/DetFacts:D1_upper` calls `dot_McSmooth_le` and `McSmooth_one`. `Cor2G/Part1/DistInst:Cor2G.P1Inst.eMeF_nonneg` calls `dot_McSmooth_nonneg` and `McSmooth_one`. Both specialize the penalty to one. The paper removes the comparison between penalties one-half and two. The ordinary Lean score API still reaches general-penalty code, for example `Qscore_antitone_cols → QcScore_antitone_cols` and `Msmooth_ge_proj_of_gram → QcScore_le_split`. Keep that implementation chain. `Cor2G/Part1/Tools:Cor2G.lemE3_ii_consequences` also uses `BR_C_floor`.

- **Design.** `Design/BR:DesConclusions` includes the averaged determinant at the cutoff. `Design/BR:ldes_window` constructs it through `ND_of_Edes` and `W_of_Edes`. The latter reaches `window_min_le`, `window_arith` and `mcut_mono`. Merely ignoring the old components at a call site leaves these dependencies in the existing proof term. Give the new mains a window-only design result if they need a smaller dependency closure. Preserve the bundled result and its users. The new Gram inequality can be exported beside `gram_floor_one` with its current interface intact.

- **Cor 2.** `Cor2/Proof:Cor2.cor_many_dist_uncond, Cor2.cor_many_dist_window_uncond, Cor2.cor_many_select_uncond` consume the public theorem interfaces. `Cor2/LemmaR:Cor2.measurable_lossExact` directly uses `TS.PD.meas_exceptional` and `TS.PD.meas_postProb_model`. `Cor2/LemmaR:Cor2.lossExact_le_one` uses `TS.PD.lossExact_le_one`. Preserve these integration helpers even when rebuilding `TS.PD.FDConclusion`.

- **A2:weights(d).** The old specialization runs through `TS.msharp → mcut`, `TS.prior_tail_msharp`, `TS.sizeTail_msharp` and `TS.msharp_add_le`. The new model set is `|S ∪ S₀| > q`. Its prior bound still uses `lem_prior_c_tail` at the shifted cutoff. The generic prior API also has independent users. Examples are `Cor2G/Part1/DistInst:Cor2G.P1Inst.wF_D3c → wPrior_ge`, `Cor2G/DetFacts:wPrior_le_pow_mul → wPrior_ratio_le` and `ThmM/ScoreF1:ThmM.postModel_eq_ratio → varpi_eq, WK`. All 27 declarations in `Prior/Lemmas.lean` are indexed with their branch callers. A · prior retained denotes a protected ingredient of the prior library. That label does not claim its mathematics disappears from the new proof.

- **Rebuilt interfaces.** Keep the old entry points required by open branches. In particular `lemmaX`, `dist1_good`, `TS.FDClass`, `TS.NCond`, `TS.FDHyp`, `TS.Ziv` and `TS.PD.FDConclusion` have callers in the ledger. Introduce siblings for the window, target set and signal hypothesis where the proposed type differs. The R1 fallback would reactivate much of Moment, Far and Good. The counts here assume the primary R1 route.

## Snapshot and evidence

The counting baseline is `origin/main@611a1545ef5a`. The two root imports cover 66 and 74 modules respectively, with 91 in their union. All 1231 authored declarations in those modules are indexed below, including the declarations in the unaffected parts of `Design/B2` and `LinAlg/SpectralCore`. This superset covers helpers brought in transitively, even when a tactic or a generated projection obscures the source-level edge.

Fetched origin and enumerated 27 remote `lean/*` refs. For each pinned Git tree the check used `git grep -I -l -w -F -f - <commit> -- Lean/` with the declaration names, then inspected the actual Lean blobs, direct imports and transitive import visibility. The caller index resolves qualified and open-namespace names, private names by file, common receiver notation and record-field owners. It also uses matching pre-existing Lean `.ilean` declaration-reference records where available. A grep match in an archive, doc comment, string, binder, unrelated namespace or import alone is insufficient. Archives have their own frozen source trees. All live project `.lean` files in each pinned `Lean/` tree were searched. BVSCert has a separate namespace. Pod 1’s and Pod 3’s theory tips are separate entries even when they share Lean blobs with another ref.

This is a read-only source audit of the old programs against a proposed implementation. No new fixed-design proof has been elaborated. The root column is positive source reachability, supplemented by compiled references where available. It can miss tactic synthesis, implicit coercions and field resolution on unbuilt variants. The import-inclusive scope covers those potential dependencies conservatively. The repository’s own `Lean/scripts/lean_length.py` declaration counter matched all 1,231 source locations and all A code-line budgets. The follow-up token check caught references to the cutoff inside `TS.g2_bad_le` and `TS.onGood_b`. A positive named branch caller suffices for each A decision. A missing root mark or direct caller supplies no deletion clearance.

**Pod 1’s prospective uses.** `Theory_work/Dept/p1b/cor2g/LEAN_SKETCH_PART1.md` on `origin/theory/p1b-cor2g@7e1dbf979d6b` reserves `SmcBvs.TS.chi_trunc` for Route A of its truncated-exponential bound (§2.1, lines 42 and 173). Its row setting uses the window floor `FW` (lines 55, 273, 278 and 435) and names `EdesPlus`, `pret` and `Xmat` in the design conjunction. The sketch’s `Jsamp`, `An_le`, `eps1/eps2/eps3` and `Qscore_smul` refer to Cor 2G’s own selection, density or transport code. Preserve the frozen callers until Pod 1 lands its changes. Pod 3’s `plan/CONTEXT.md` points to `lean-thm3-original` for the `ThmM` source. Its theory tip carries Cor 2 on main, while the Thm 3 source and verification tips supply the actual `ThmM` callers.

| Ref ID | Remote ref | Audited commit | Active Lean sources | Root import closure D / S |
|---:|---|---|---:|---:|
| 0 | `origin/main` | `611a1545ef5a` | 124 | 66 / 74 |
| 1 | `origin/theory/p1b-cor2g` | `7e1dbf979d6b` | 118 | 65 / 75 |
| 2 | `origin/lean/BVSCert` | `39a758c0d3c5` | 2 | 0 / 0 |
| 3 | `origin/lean/cand-thm3` | `ef59a9e9d81a` | 135 | 66 / 74 |
| 4 | `origin/lean/cor2` | `d9f6abcb5b3e` | 123 | 65 / 75 |
| 5 | `origin/lean/cor2-verify` | `bae6da0a8469` | 123 | 65 / 75 |
| 6 | `origin/lean/cor2g` | `b15a0370095c` | 118 | 65 / 75 |
| 7 | `origin/lean/cor2g-verify-fable` | `bac99916bfaf` | 118 | 65 / 75 |
| 8 | `origin/lean/cor2g-verify-neon` | `4cb0b974e61c` | 118 | 65 / 75 |
| 9 | `origin/lean/fix-main-cor2g` | `67beff6df908` | 124 | 66 / 74 |
| 10 | `origin/lean/p1b-cor2g` | `58ff4bc87e44` | 126 | 66 / 74 |
| 11 | `origin/lean/short-cleanup` | `75ff912376f2` | 100 | 71 / 74 |
| 12 | `origin/lean/short-cleanup-c1` | `30edd219bcbf` | 100 | 69 / 74 |
| 13 | `origin/lean/short-cleanup-c2` | `610cd95fa43a` | 94 | 65 / 75 |
| 14 | `origin/lean/short-cleanup-c3` | `96a478ea0d45` | 94 | 65 / 75 |
| 15 | `origin/lean/short-cleanup-w2a` | `c2b39a8d2e93` | 99 | 71 / 74 |
| 16 | `origin/lean/short-docs-map` | `e3c47b53564d` | 95 | 66 / 74 |
| 17 | `origin/lean/thm1` | `0b4a62d7ef0a` | 69 | 65 / 0 |
| 18 | `origin/lean/thm1-short` | `6537ab44bbc8` | 95 | 66 / 74 |
| 19 | `origin/lean/thm1-short-o1` | `84d9bdd73b0d` | 89 | 60 / 75 |
| 20 | `origin/lean/thm1-short-o1m` | `6537ab44bbc8` | 95 | 66 / 74 |
| 21 | `origin/lean/thm1-short-verify` | `021ce10960a1` | 95 | 66 / 74 |
| 22 | `origin/lean/thm2` | `888a416aef80` | 94 | 65 / 75 |
| 23 | `origin/lean/thm2-short` | `6537ab44bbc8` | 95 | 66 / 74 |
| 24 | `origin/lean/thm2-short-verify` | `5133dadf83c0` | 95 | 66 / 74 |
| 25 | `origin/lean/thm3` | `afd0e99a6841` | 129 | 65 / 75 |
| 26 | `origin/lean/thm3-verify` | `267e7dc2d79b` | 129 | 65 / 75 |
| 27 | `origin/lean/thm4` | `c3cf430baa2d` | 129 | 65 / 75 |
| 28 | `origin/lean/tools-desktop` | `1f844f2a770d` | 118 | 65 / 75 |
| 29 | `origin/theory/p1b-thm3-cor2` | `0b66d91e0c61` | 124 | 66 / 74 |

## Reading the ledger

A means a bypassed old component with a surviving caller, including the prior-library retention requested above. “Shared” marks reachability from independent downstream source after cutting the public theorem boundaries. “Branch” records a branch caller. B requires absence of a surviving user across every audited ref. C protects signed files or public headers. R marks an obligation carried forward with a rebuilt implementation or interface. K retains an API, helper, or imported declaration for which the route sketches do not establish a bypass. Only A and B enter the disposition totals. A · prior retained is a subset of A.

Counts are declarations / nonblank, noncomment code lines / physical lines from the authored declaration header through its last code line. Nested comments, blank separators, imports and standalone namespace commands are excluded from code counts. Physical spans include internal blank lines and comments. A structure and its authored fields count once. Generated constructors, recursors and projections have no separate source-line budget. Public theorem C applies to the header even when its proof body is in a counted module.

The root column uses 1 for `thm_th_dist` and 2 for `thm_th_select`. “import” means the module is visible but the declaration was not reached in the source walk. Names omit the common `SmcBvs.` prefix. File keys omit `Lean/SmcBvs/` and `.lean`. Within a caller cell, `file:a, b` identifies two declarations in that same file. Source line numbers and budgets use origin/main. The branch mask applies to the caller, even if that branch stored the public callee in an older module. Repeated masks expand in the final table.

## Per-module A and B budgets

| Module | A declarations / code / physical | B declarations / code / physical |
|---|---:|---:|
| [Design/B2.lean](../../../../Lean/SmcBvs/Design/B2.lean) | 9 / 181 / 185 | 0 / 0 / 0 |
| [Design/BR.lean](../../../../Lean/SmcBvs/Design/BR.lean) | 2 / 34 / 34 | 0 / 0 / 0 |
| [Dist/Dist1.lean](../../../../Lean/SmcBvs/Dist/Dist1.lean) | 0 / 0 / 0 | 0 / 0 / 0 |
| [Dist/LemmaX.lean](../../../../Lean/SmcBvs/Dist/LemmaX.lean) | 7 / 168 / 169 | 0 / 0 / 0 |
| [Dist/LemmaX/Asymp.lean](../../../../Lean/SmcBvs/Dist/LemmaX/Asymp.lean) | 6 / 29 / 29 | 0 / 0 / 0 |
| [Dist/LemmaX/CondLaw.lean](../../../../Lean/SmcBvs/Dist/LemmaX/CondLaw.lean) | 6 / 276 / 279 | 0 / 0 / 0 |
| [Dist/LemmaX/Constants.lean](../../../../Lean/SmcBvs/Dist/LemmaX/Constants.lean) | 26 / 184 / 184 | 0 / 0 / 0 |
| [Dist/LemmaX/Contrast.lean](../../../../Lean/SmcBvs/Dist/LemmaX/Contrast.lean) | 0 / 0 / 0 | 0 / 0 / 0 |
| [Dist/LemmaX/ContrastMarg.lean](../../../../Lean/SmcBvs/Dist/LemmaX/ContrastMarg.lean) | 0 / 0 / 0 | 0 / 0 / 0 |
| [Dist/LemmaX/Core.lean](../../../../Lean/SmcBvs/Dist/LemmaX/Core.lean) | 38 / 494 / 500 | 0 / 0 / 0 |
| [Dist/LemmaX/Defs.lean](../../../../Lean/SmcBvs/Dist/LemmaX/Defs.lean) | 0 / 0 / 0 | 0 / 0 / 0 |
| [Dist/LemmaX/DenAux.lean](../../../../Lean/SmcBvs/Dist/LemmaX/DenAux.lean) | 1 / 59 / 59 | 0 / 0 / 0 |
| [Dist/LemmaX/Ell.lean](../../../../Lean/SmcBvs/Dist/LemmaX/Ell.lean) | 0 / 0 / 0 | 0 / 0 / 0 |
| [Dist/LemmaX/Far.lean](../../../../Lean/SmcBvs/Dist/LemmaX/Far.lean) | 1 / 186 / 195 | 0 / 0 / 0 |
| [Dist/LemmaX/FarAux.lean](../../../../Lean/SmcBvs/Dist/LemmaX/FarAux.lean) | 13 / 235 / 235 | 0 / 0 / 0 |
| [Dist/LemmaX/GaussDens.lean](../../../../Lean/SmcBvs/Dist/LemmaX/GaussDens.lean) | 0 / 0 / 0 | 0 / 0 / 0 |
| [Dist/LemmaX/Good.lean](../../../../Lean/SmcBvs/Dist/LemmaX/Good.lean) | 27 / 529 / 533 | 0 / 0 / 0 |
| [Dist/LemmaX/ModelMass.lean](../../../../Lean/SmcBvs/Dist/LemmaX/ModelMass.lean) | 0 / 0 / 0 | 0 / 0 / 0 |
| [Dist/LemmaX/Moment.lean](../../../../Lean/SmcBvs/Dist/LemmaX/Moment.lean) | 48 / 1,189 / 1,216 | 0 / 0 / 0 |
| [Dist/LemmaX/Noise.lean](../../../../Lean/SmcBvs/Dist/LemmaX/Noise.lean) | 10 / 365 / 371 | 0 / 0 / 0 |
| [Dist/LemmaX/NoiseAux.lean](../../../../Lean/SmcBvs/Dist/LemmaX/NoiseAux.lean) | 0 / 0 / 0 | 0 / 0 / 0 |
| [Dist/LemmaX/NoiseAux2.lean](../../../../Lean/SmcBvs/Dist/LemmaX/NoiseAux2.lean) | 0 / 0 / 0 | 0 / 0 / 0 |
| [Dist/LemmaX/NumAux.lean](../../../../Lean/SmcBvs/Dist/LemmaX/NumAux.lean) | 0 / 0 / 0 | 0 / 0 / 0 |
| [Dist/LemmaX/P1.lean](../../../../Lean/SmcBvs/Dist/LemmaX/P1.lean) | 1 / 41 / 41 | 0 / 0 / 0 |
| [Dist/LemmaX/P1Aux.lean](../../../../Lean/SmcBvs/Dist/LemmaX/P1Aux.lean) | 1 / 28 / 28 | 0 / 0 / 0 |
| [Dist/LemmaX/Retained.lean](../../../../Lean/SmcBvs/Dist/LemmaX/Retained.lean) | 1 / 8 / 8 | 0 / 0 / 0 |
| [Dist/LemmaX/SizeAux.lean](../../../../Lean/SmcBvs/Dist/LemmaX/SizeAux.lean) | 4 / 153 / 153 | 0 / 0 / 0 |
| [Dist/LemmaX/SizeTail.lean](../../../../Lean/SmcBvs/Dist/LemmaX/SizeTail.lean) | 3 / 193 / 204 | 0 / 0 / 0 |
| [LinAlg/Proj.lean](../../../../Lean/SmcBvs/LinAlg/Proj.lean) | 1 / 4 / 4 | 0 / 0 / 0 |
| [LinAlg/SpectralCore.lean](../../../../Lean/SmcBvs/LinAlg/SpectralCore.lean) | 28 / 145 / 145 | 0 / 0 / 0 |
| [Prior/Lemmas.lean](../../../../Lean/SmcBvs/Prior/Lemmas.lean) | 27 / 306 / 306 | 0 / 0 / 0 |
| [Probability/ChiSquare.lean](../../../../Lean/SmcBvs/Probability/ChiSquare.lean) | 10 / 95 / 95 | 0 / 0 / 0 |
| [ThmS/Design.lean](../../../../Lean/SmcBvs/ThmS/Design.lean) | 0 / 0 / 0 | 0 / 0 / 0 |
| [ThmS/FD/Assembly.lean](../../../../Lean/SmcBvs/ThmS/FD/Assembly.lean) | 3 / 100 / 100 | 0 / 0 / 0 |
| [ThmS/FD/Chi.lean](../../../../Lean/SmcBvs/ThmS/FD/Chi.lean) | 0 / 0 / 0 | 0 / 0 / 0 |
| [ThmS/FD/Defs.lean](../../../../Lean/SmcBvs/ThmS/FD/Defs.lean) | 3 / 5 / 5 | 0 / 0 / 0 |
| [ThmS/FD/Frame.lean](../../../../Lean/SmcBvs/ThmS/FD/Frame.lean) | 7 / 63 / 63 | 0 / 0 / 0 |
| [ThmS/FD/Good.lean](../../../../Lean/SmcBvs/ThmS/FD/Good.lean) | 0 / 0 / 0 | 0 / 0 / 0 |
| [ThmS/FD/GoodDefs.lean](../../../../Lean/SmcBvs/ThmS/FD/GoodDefs.lean) | 2 / 6 / 6 | 0 / 0 / 0 |
| [ThmS/FD/GoodG12.lean](../../../../Lean/SmcBvs/ThmS/FD/GoodG12.lean) | 0 / 0 / 0 | 0 / 0 / 0 |
| [ThmS/FD/GoodG34.lean](../../../../Lean/SmcBvs/ThmS/FD/GoodG34.lean) | 4 / 153 / 157 | 0 / 0 / 0 |
| [ThmS/FD/Main.lean](../../../../Lean/SmcBvs/ThmS/FD/Main.lean) | 0 / 0 / 0 | 0 / 0 / 0 |
| [ThmS/FD/OnGood.lean](../../../../Lean/SmcBvs/ThmS/FD/OnGood.lean) | 6 / 139 / 141 | 0 / 0 / 0 |
| [ThmS/FD/SizeDen.lean](../../../../Lean/SmcBvs/ThmS/FD/SizeDen.lean) | 14 / 282 / 283 | 0 / 0 / 0 |
| [ThmS/FD/SizeScale.lean](../../../../Lean/SmcBvs/ThmS/FD/SizeScale.lean) | 5 / 135 / 140 | 0 / 0 / 0 |
| [ThmS/FD/SizeTail.lean](../../../../Lean/SmcBvs/ThmS/FD/SizeTail.lean) | 5 / 281 / 284 | 0 / 0 / 0 |
| [ThmS/FD/Super.lean](../../../../Lean/SmcBvs/ThmS/FD/Super.lean) | 2 / 27 / 27 | 0 / 0 / 0 |
| [ThmS/FD/SuperExp.lean](../../../../Lean/SmcBvs/ThmS/FD/SuperExp.lean) | 0 / 0 / 0 | 0 / 0 / 0 |
| [ThmS/FD/Threshold.lean](../../../../Lean/SmcBvs/ThmS/FD/Threshold.lean) | 5 / 46 / 46 | 0 / 0 / 0 |
| [ThmS/FD/Under.lean](../../../../Lean/SmcBvs/ThmS/FD/Under.lean) | 3 / 168 / 172 | 0 / 0 / 0 |
| [ThmS/FD/UnderMass.lean](../../../../Lean/SmcBvs/ThmS/FD/UnderMass.lean) | 0 / 0 / 0 | 0 / 0 / 0 |
| [ThmS/Integrate.lean](../../../../Lean/SmcBvs/ThmS/Integrate.lean) | 0 / 0 / 0 | 0 / 0 / 0 |
| **Total** | **329 / 6,307 / 6,397** | **0 / 0 / 0** |

All other modules in the import union have zero A and B lines. R and K retain their current code budget outside the two columns.

## Statement locks and branch-only statements

The strict files for this hand-off are `ThmD/Statement.lean` (imports and prose, zero authored declarations) and `ThmS/Statement.lean`. The six headers in `Lean/tasks/SHORT/guard/headers.txt` are protected at their proof locations. Their declaration bodies can change behind the same interfaces. The guarded definitions named by `Lean/tasks/SHORT/guard/files.sha256` also retain their elaborated meaning. The archive and the signed tags are reference material for the Lean pod’s statement check.

| Entire locked file | Present on refs | Authored declarations across these refs |
|---|---|---|
| `Cor2/Statement.lean` | g1 | `CandGaussianResidual`, `candProjectData` |
| `Cor2G/Statement.lean` | g2 | `BoundedScoreVar`, `CandidateProjection`, `FamilyFG0`, `FamilyFGH`, `FamilyFJ`, `IsFJResidualLaw`, `IsHPMCap`, `IsThm1DistConst`, `SmallSetFloorKappa`, `SubGaussianResidual`, `candRes`, `covMat`, `covUU2`, `fg0CellLaw`, `fg0Code`, `j0kappa`, `mpmCap`, `pipCap`, `postModelCap`, `postProbCap`, `rNKappa`, `stdRes`, `thetaKappa` |
| `Thm4/Statement.lean` | g3 | `AllErrLE`, `AnyErrGt`, `BlockPartition`, `BlockPartition.block`, `Calib`, `CondAbsMeanLE`, `CondMeanEq`, `CondMeanLE`, `CondProbLE`, `D0Table`, `E2bound`, `FTable`, `GammaOp`, `GammaOpT`, `Gbar`, `GridL`, `GridSpace`, `GuardedSpec`, `Hback`, `IsIIDUniformStream`, `IsSuccMax`, `IslandOut`, `IslandState`, `KTker`, `Kc`, `Kker`, `Mn`, `Npi0`, `Qop`, `QopT`, `Rker`, `RoundRecord`, `SamplerSettings`, `ScoredSpec`, `StepLabel`, `StreamInUnit`, `SymGraph`, `TerminalRecord`, `ValidData`, `Vbound`, `Vtil`, `VtilPool`, `WCHist`, `WorstCaseInstance`, `Wpool`, `Wr`, `Z0bar`, `Zev`, `ZhatPool`, `blockN`, `calL`, `calN`, `calOf`, `calT`, `catDraw`, `catIndex`, `condLawIsland`, `condLawPool`, `covFin`, `dFunc`, `dMax`, `dfltLabel`, `dfltRec`, `drawBackward`, `drawBlockSizes`, `drawOrder`, `drawRound`, `drawStep`, `drawSubsets`, `eBlock`, `ellA`, `endState`, `enterState`, `epsB`, `epsH`, `epsStar`, `fVec`, `gamma0`, `gammaPhi`, `gibbsPos`, `glGrid`, `glL`, `glT`, `gridAt`, `hRec`, `hpmPost`, `islandRun`, `iterBack`, `labelOf`, `lexLT`, `mStar`, `modelGt`, `mpmHat`, `mpmPost`, `muT`, `normalLaw`, `oProb`, `pi0`, `piBar`, `piPost`, `pipHatPool`, `pipHatR`, `pipPost`, `prevEnd`, `qPhi`, `rRatio`, `runSteps`, `seqMap`, `sigmaMat`, `stageStep`, `stepProb`, `termStep`, `wcG`, `wcM`, `wcMean`, `wcPmf`, `wcPop`, `wcProbAbsGt`, `wcProbLE`, `wcVar`, `wcW`, `wcq`, `zetaT` |
| `ThmD/Statement.lean` | g4 | No authored declarations. |
| `ThmM/Statement.lean` | g5 | `FixedCandA8a`, `FixedCandA8b`, `IsUniqueLogScoreMax`, `S0C`, `alphaC`, `betaC`, `dH_mis`, `epsC`, `expectedLogScore`, `gaussLinearLaw`, `popCovX`, `popCovXY`, `popMeanX`, `popMeanY`, `popRisk`, `popRiskInf`, `popVarY`, `prefixData`, `sigma2C` |
| `ThmS/Statement.lean` | g6 | `BetaMinAt`, `Csel`, `Cstar`, `IsHPM`, `Jsel`, `OuterExpLE`, `SelAssumptions`, `SmallSetFloor`, `c0sel`, `j0sel`, `lossExact`, `mpm`, `nStar`, `nWindow`, `pip`, `postModel`, `rN`, `tNp` |

## Direct imports of the affected modules

An importer must keep a resolvable module path even when it calls no declaration in that module. Each row gives the immediate source importers of the existing path. The declaration ledger below supplies the stronger evidence for signature compatibility.

| Imported module | Direct importers by branch group |
|---|---|
| `Design/B2` | **g4** `Design/LDes`, `Lean/SmcBvs.lean`, `ThmD/Companion`, `ThmD/Numeric`<br>**g6** `ThmS/Statement` |
| `Design/BR` | **g4** `Design/Basic`, `Lean/SmcBvs.lean`, `ThmD/Proof`<br>**g6** `ThmS/Design`<br>**g2** `Cor2G/Part1/Tools` |
| `Dist/Dist1` | **g4** `Lean/SmcBvs.lean`, `ThmD/Proof` |
| `Dist/LemmaX` | **g4** `Dist/Dist1`, `Lean/SmcBvs.lean` |
| `Dist/LemmaX/Asymp` | **g4** `Dist/LemmaX/Constants` |
| `Dist/LemmaX/CondLaw` | **g7** `Dist/LemmaX/P1`, `Dist/LemmaX/P1Aux`<br>**g8** `Dist/LemmaX/Good`<br>**g5** `ThmM/PostP` |
| `Dist/LemmaX/Constants` | **g4** `Dist/LemmaX/Contrast`, `Dist/LemmaX/DenAux` |
| `Dist/LemmaX/Contrast` | **g4** `Dist/LemmaX/NoiseAux` |
| `Dist/LemmaX/ContrastMarg` | **g4** `Dist/LemmaX/DenAux`, `Dist/LemmaX/NumAux` |
| `Dist/LemmaX/Core` | **g8** `Dist/LemmaX/Noise` |
| `Dist/LemmaX/Defs` | **g4** `Dist/Dist1/Meas`, `Dist/Dist1/Noise`, `Dist/Dist1/Numeric`, `Dist/Dist1/Prod`, `Dist/LemmaX`, `Dist/LemmaX/Asymp`, `Dist/LemmaX/Constants`<br>**g6** `ThmS/FD/Defs`<br>**g8** `Dist/LemmaX/Retained` |
| `Dist/LemmaX/DenAux` | **g4** `Dist/LemmaX/P1` |
| `Dist/LemmaX/Ell` | **g8** `Dist/LemmaX/Moment`, `ThmS/FD/Frame` |
| `Dist/LemmaX/Far` | **g4** `Dist/LemmaX/Good` |
| `Dist/LemmaX/FarAux` | **g4** `Dist/LemmaX/Far` |
| `Dist/LemmaX/GaussDens` | **g4** `Dist/LemmaX/NumAux`<br>**g2** `Cor2G/Part2/FGStepRep` |
| `Dist/LemmaX/Good` | **g4** `Dist/LemmaX` |
| `Dist/LemmaX/ModelMass` | **g8** `Dist/LemmaX/CondLaw`, `Dist/LemmaX/P1` |
| `Dist/LemmaX/Moment` | **g4** `Dist/LemmaX/SizeTail`<br>**g9** `ThmS/FD/Frame` |
| `Dist/LemmaX/Noise` | **g4** `Dist/LemmaX/CondLaw`, `Dist/LemmaX/SizeAux`<br>**g8** `Dist/LemmaX/Moment` |
| `Dist/LemmaX/NoiseAux` | **g4** `Dist/LemmaX/NoiseAux2`<br>**g9** `ThmS/FD/Frame` |
| `Dist/LemmaX/NoiseAux2` | **g4** `Dist/LemmaX/NumAux`<br>**g6** `ThmS/FD/Frame`<br>**g7** `Dist/LemmaX/Noise`<br>**g8** `Dist/LemmaX/P1Aux` |
| `Dist/LemmaX/NumAux` | **g4** `Dist/LemmaX/P1` |
| `Dist/LemmaX/P1` | **g4** `Dist/LemmaX/SizeAux`<br>**g7** `Dist/LemmaX/Moment`<br>**g8** `Dist/LemmaX/Core`, `Dist/LemmaX/Ell`, `ThmS/FD/Frame`<br>**g9** `ThmS/FD/Defs` |
| `Dist/LemmaX/P1Aux` | **g4** `Dist/LemmaX/P1` |
| `Dist/LemmaX/Retained` | **g8** `Dist/LemmaX/SizeAux`, `ThmS/FD/Frame` |
| `Dist/LemmaX/SizeAux` | **g4** `Dist/LemmaX/FarAux`, `Dist/LemmaX/SizeTail`<br>**g9** `ThmS/FD/Frame` |
| `Dist/LemmaX/SizeTail` | **g4** `Dist/LemmaX/Far` |
| `LinAlg/Proj` | **g4** `LinAlg/SpectralCore` |
| `LinAlg/SpectralCore` | **g4** `LinAlg/Spectral`, `LinAlg/SpectralDet` |
| `Prior/Lemmas` | **g4** `Dist/LemmaX/SizeAux`, `Lean/SmcBvs.lean`, `Posterior/ClosedForm`<br>**g6** `ThmS/FD/Frame`<br>**g2** `Cor2G/DetFacts`<br>**g8** `Dist/LemmaX/P1Aux`<br>**g5** `ThmM/ScoreF1` |
| `Probability/ChiSquare` | **g4** `Lean/SmcBvs.lean`, `Probability/Gaussian` |
| `ThmS/Design` | **g6** `ThmS/Integrate` |
| `ThmS/FD/Assembly` | **g6** `ThmS/FD/Main` |
| `ThmS/FD/Chi` | **g6** `ThmS/FD/GoodDefs` |
| `ThmS/FD/Defs` | **g6** `ThmS/Consts`, `ThmS/Design`, `ThmS/FD/Frame`, `ThmS/Summaries` |
| `ThmS/FD/Frame` | **g6** `ThmS/FD/Chi`, `ThmS/FD/SizeDen`, `ThmS/FD/SizeScale`, `ThmS/FD/Threshold` |
| `ThmS/FD/Good` | **g6** `ThmS/FD/Assembly` |
| `ThmS/FD/GoodDefs` | **g6** `ThmS/FD/GoodG12`, `ThmS/FD/OnGood` |
| `ThmS/FD/GoodG12` | **g6** `ThmS/FD/Good`, `ThmS/FD/GoodG34` |
| `ThmS/FD/GoodG34` | **g6** `ThmS/FD/Good` |
| `ThmS/FD/Main` | **g6** `ThmS/Proof` |
| `ThmS/FD/OnGood` | **g6** `ThmS/FD/Super` |
| `ThmS/FD/SizeDen` | **g6** `ThmS/FD/SizeTail` |
| `ThmS/FD/SizeScale` | **g6** `ThmS/FD/SizeTail` |
| `ThmS/FD/SizeTail` | **g6** `ThmS/FD/Assembly` |
| `ThmS/FD/Super` | **g6** `ThmS/FD/SuperExp`, `ThmS/FD/Under` |
| `ThmS/FD/SuperExp` | **g6** `ThmS/FD/UnderMass` |
| `ThmS/FD/Threshold` | **g6** `ThmS/FD/Main` |
| `ThmS/FD/Under` | **g6** `ThmS/FD/UnderMass` |
| `ThmS/FD/UnderMass` | **g6** `ThmS/FD/Assembly` |
| `ThmS/Integrate` | **g6** `ThmS/Proof` |

## Declaration ledger

The detailed tables cover every declaration of the requested modules, plus protected, changed and locked declarations outside them. For records, the indented field list in the declaration cell belongs to the same protected type. A reference through a known generated projection is charged to that type. Use the compact index at the end for other declarations visible to either main.

### Prior/Lemmas.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `qPrior` | 23 | 1 | 1, 2 | A · prior retained | **g4** `Dist/LemmaX/FarAux:LX.sum_modelPrior_Omega` · `Dist/LemmaX/SizeAux:LX.prior_tail_le` · `Posterior/ClosedForm:WK_pos` · `Prior/Lemmas:WK, lem_prior_a_WK, lem_prior_a_sum, lem_prior_c_tail, qPrior_le_pow, qPrior_nonneg, qPrior_partial, qPrior_succ_mul, qPrior_zero`<br>**g6** `ThmS/FD/SizeTail:TS.prior_tail_gen`<br>**g2** `Cor2G/DetFacts:sum_wPrior_subsets_eq_one`<br>**g10** `Prior/Lemmas:lem_prior_c` |
| `WK` | 26 | 1 | 1, 2 | A · prior retained | **g4** `Dist/LemmaX/FarAux:LX.sum_modelPrior_Omega` · `Dist/LemmaX/SizeAux:LX.prior_tail_le` · `Posterior/ClosedForm:WK_pos` · `Prior/Lemmas:lem_prior_a_WK, lem_prior_d, varpi_eq`<br>**g6** `ThmS/FD/Frame:TS.modelPrior_noiseData` · `ThmS/FD/SizeTail:TS.prior_tail_gen`<br>**g2** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.ell_eq, Cor2G.P1PostResid.kappaF` · `Cor2G/Part1/SelInst:Cor2G.P1SelInst.D11_of, Cor2G.P1SelInst.ellr_eq, Cor2G.P1SelInst.ellr_ratio`<br>**g10** `Prior/Lemmas:lem_prior_c`<br>**g5** `ThmM/ScoreF1:ThmM.postModel_eq_ratio` |
| `varpi_eq` | 28 | 1 | 1, 2 | A · prior retained | **g4** `Dist/LemmaX/FarAux:LX.sum_modelPrior_Omega` · `Dist/LemmaX/Moment:LX.BF_pointwise` · `Dist/LemmaX/P1Aux:LX.modelPrior_pos_of_mem` · `Dist/LemmaX/SizeAux:LX.prior_tail_le` · `Posterior/ClosedForm:modelPrior_empty_pos, modelPrior_nonneg` · `Prior/Lemmas:lem_prior_d`<br>**g6** `ThmS/FD/Frame:TS.modelPrior_noiseData` · `ThmS/FD/SizeTail:TS.prior_tail_gen`<br>**g2** `Cor2G/CapPosterior:CapAux.modelPrior_pos` · `Cor2G/DetFacts:D11` · `Cor2G/Part1/PostResid:Cor2G.P1PostResid.ell_eq` · `Cor2G/Part1/SelInst:Cor2G.P1SelInst.D11_of, Cor2G.P1SelInst.ellr_eq`<br>**g10** `Prior/Lemmas:lem_prior_c`<br>**g5** `ThmM/ScoreF1:ThmM.postModel_eq_ratio`<br>**g3** `Thm4/PosteriorOrderCore:Thm4.PosOrderCore.modelPrior_pos_of_mem_Omega` |
| `wPrior_pos` | 30 | 3 | 1, 2 | A · prior retained | **g4** `Dist/LemmaX/P1Aux:LX.modelPrior_pos_of_mem` · `Dist/LemmaX/SizeAux:LX.prior_tail_le` · `Prior/Lemmas:lem_prior_d, wPrior_ne_zero, wPrior_ratio_le`<br>**g6** `ThmS/FD/Frame:TS.wPrior_card_pos` · `ThmS/FD/Under:TS.u_pd_le`<br>**g2** `Cor2G/CapPosterior:CapAux.modelPrior_pos` · `Cor2G/DetFacts:D11, wPrior_div_le_pow` · `Cor2G/Part1/DistInst:Cor2G.P1Inst.wF_pos` · `Cor2G/Part1/SelInst:Cor2G.P1SelInst.wtp_pos`<br>**g5** `ThmM/PartII:ThmM.wPrior_card_pos`<br>**g3** `Thm4/PosteriorOrderCore:Thm4.PosOrderCore.modelPrior_pos_of_mem_Omega` |
| `wPrior_nonneg` | 34 | 2 | 1, 2 | A · prior retained | **g4** `Dist/LemmaX/Moment:LX.BF_pointwise, LX.ell_le_of_subset, LX.kap_nonneg, LX.layer_sum, LX.prior_part` · `Posterior/ClosedForm:modelPrior_nonneg` · `Prior/Lemmas:qPrior_nonneg, wPrior_ratio_le` |
| `qPrior_nonneg` | 37 | 2 | 1, 2 | A · prior retained | **g4** `Dist/LemmaX/SizeAux:LX.prior_tail_le` · `Posterior/ClosedForm:WK_pos` · `Prior/Lemmas:lem_prior_a_WK, qPrior_le_pow`<br>**g6** `ThmS/FD/SizeTail:TS.prior_tail_gen`<br>**g10** `Prior/Lemmas:lem_prior_c` |
| `wPrior_zero` | 40 | 2 | 1, 2 | A · prior retained | **g4** `Posterior/ClosedForm:modelPrior_empty_pos` · `Prior/Lemmas:lem_prior_a_WK, qPrior_zero` |
| `qPrior_zero` | 43 | 2 | 1, 2 | A · prior retained | **g4** `Posterior/ClosedForm:WK_pos` · `Prior/Lemmas:lem_prior_a_WK, qPrior_le_pow, qPrior_partial` |
| `wPrior_ne_zero` | 46 | 2 | 1, 2 | A · prior retained | **g4** `Prior/Lemmas:RPrior_succ, RPrior_zero` |
| `wPrior_succ_mul` | 50 | 19 | 1, 2 | A · prior retained | **g4** `Prior/Lemmas:RPrior_succ, qPrior_succ_mul, wPrior_ratio_le`<br>**g10** `Prior/Lemmas:lem_prior_b` |
| `qPrior_succ_mul` | 70 | 17 | 1, 2 | A · prior retained | **g4** `Prior/Lemmas:qPrior_le_pow, qPrior_partial` |
| `capK_le` | 88 | 1 | 1, 2 | A · prior retained | **g4** `Prior/Lemmas:lem_prior_a_WK, lem_prior_d`<br>**g2** `Cor2G/CapPosterior:CapAux.modelPrior_pos` · `Cor2G/DetFacts:D11`<br>**g10** `Prior/Lemmas:lem_prior_c`<br>**g3** `Thm4/PosteriorOrderCore:Thm4.PosOrderCore.modelPrior_pos_of_mem_Omega` |
| `qPrior_partial` | 90 | 12 | 1, 2 | A · prior retained | **g4** `Prior/Lemmas:lem_prior_a_sum` |
| `qPrior_le_pow` | 103 | 29 | 1, 2 | A · prior retained | **g4** `Prior/Lemmas:lem_prior_c_tail` |
| `geo_Ico` | 133 | 12 | 1, 2 | A · prior retained | **g4** `Prior/Lemmas:lem_prior_c_tail` |
| `lem_prior_a_sum` | 147 | 8 | 1, 2 | A · prior retained | **g4** `Prior/Lemmas:lem_prior_a_WK`<br>**g2** `Cor2G/DetFacts:sum_wPrior_subsets_eq_one` |
| `lem_prior_a_WK` | 157 | 11 | 1, 2 | A · prior retained | **g4** `Dist/LemmaX/FarAux:LX.sum_modelPrior_Omega` · `Dist/LemmaX/SizeAux:LX.prior_tail_le` · `Prior/Lemmas:lem_prior_d`<br>**g6** `ThmS/FD/SizeTail:TS.prior_tail_gen`<br>**g10** `Prior/Lemmas:lem_prior_c` |
| `lem_prior_c_tail` | 170 | 15 | 1, 2 | A · prior retained | **g4** `Dist/LemmaX/SizeAux:LX.prior_tail_le`<br>**g6** `ThmS/FD/SizeTail:TS.prior_tail_gen`<br>**g10** `Prior/Lemmas:lem_prior_c` |
| `wPrior_ge` | 187 | 11 | 1, 2 | A · prior retained | **g4** `Dist/LemmaX/SizeAux:LX.prior_tail_le`<br>**g6** `ThmS/FD/SizeTail:TS.prior_tail_gen`<br>**g2** `Cor2G/Part1/DistInst:Cor2G.P1Inst.wF_D3c` |
| `lem_prior_d` | 200 | 18 | 1 | A · branch | **g4** `Dist/LemmaX/Far:LX.far_det` |
| `RPrior` | 220 | 1 | 1, 2 | A · prior retained | **g4** `Prior/Lemmas:RPrior_le, RPrior_succ, RPrior_zero, lem_prior_e` |
| `RPrior_zero` | 222 | 3 | 1, 2 | A · prior retained | **g4** `Prior/Lemmas:RPrior_le` |
| `RPrior_succ` | 226 | 27 | 1, 2 | A · prior retained | **g4** `Prior/Lemmas:RPrior_le` |
| `RPrior_le` | 254 | 62 | 1, 2 | A · prior retained | **g4** `Prior/Lemmas:lem_prior_e` |
| `choose_add_le_pow` | 317 | 19 | 1, 2 | A · prior retained | **g4** `Prior/Lemmas:lem_prior_e` |
| `lem_prior_e` | 339 | 15 | 1, 2 | A · prior retained | **g4** `Dist/LemmaX/Moment:LX.prior_part`<br>**g6** `ThmS/FD/SuperExp:TS.fd_prior_count`<br>**g2** `Cor2G/Part1/DistInst:Cor2G.P1Inst.wF_D3b` · `Cor2G/Part1/SelInst:Cor2G.P1SelInst.p1SelAtOfResid` |
| `wPrior_ratio_le` | 356 | 10 | 1, 2 | A · prior retained | **g4** `Dist/LemmaX/Moment:LX.wPrior_pow_le`<br>**g6** `ThmS/FD/Under:TS.u_wPrior_iter`<br>**g2** `Cor2G/DetFacts:wPrior_le_pow_mul` |

### Design/B2.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `log_ge_one` | 21 | 6 | 1, 2 | K | **g4** `Design/BR:card_le_qwin` · `Design/LDes:qwin_le_log` · `Dist/Dist1:dist1_good` · `ThmD/Proof:thm_th_dist_window`<br>**g6** `ThmS/Integrate:TS.PD.exists_onset_rN`<br>**g11** `Dist/Dist1/Numeric:D1.etaSq_le`<br>**g12** `ThmS/FD/GoodG12:TS.chi_thr_le, TS.g1_bad_le, TS.g2_bad_le` · `ThmS/FD/GoodG34:TS.g3_bad_le, TS.g4_bad_le, TS.g4_thr_le` · `ThmS/FD/Main:TS.m_inv_sqrt_le_rN, TS.m_logtail` · `ThmS/FD/SuperExp:TS.ups_expect` · `ThmS/FD/Threshold:TS.m_eps_le, TS.m_ev_q`<br>**g13** `ThmD/E2Raw:supSize_le_qwin_O1` |
| `Cq` | 33 | 1 | 1, 2 | K | **g4** `Design/B2:Cq_pos, NBcond, exists_nB, qwin, window_arith, window_entropy_le, window_min_le` · `Design/BR:card_le_qwin, ldes_window` · `Design/LDes:qwin_le_log` · `ThmD/Proof:thm_th_dist, thm_th_dist_window, thm_th_dist_window_density`<br>**g6** `ThmS/Design:TS.PD.card_union_le_qwin, TS.PD.window_of_le` · `ThmS/Statement:nWindow`<br>**g14** `Design/BR:ldes_truth`<br>**g13** `ThmD/E2Raw:window_O1`<br>**g1** `Cor2/Proof:Cor2.cor_many_dist_window_uncond, cor_many_dist_window` |
| `qwin` | 36 | 1 | 1, 2 | K | **g4** `Design/B2:W_of_Edes, window_entropy_le, window_min_le` · `Design/BR:DesConclusions, card_le_qwin, ldes_window` · `Design/LDes:qwin_le_log, qwin_one_le` · `ThmD/Proof:thm_th_dist_window`<br>**g6** `ThmS/Design:TS.PD.Agood, TS.PD.card_union_le_qwin, TS.PD.design_step`<br>**g14** `Design/BR:ldes_truth`<br>**g13** `ThmD/E2Raw:supSize_le_qwin_O1` |
| `mcut` | 40 | 3 | 1, 2 | A · branch | **g4** `Design/B2:W_of_Edes, mcut_mono, window_arith, window_min_le` · `Design/BR:DesConclusions` · `Dist/Dist1:dist1_good` · `Dist/LemmaX:lemmaX` · `Dist/LemmaX/SizeTail:LX.sizeTail_det` · `ThmD/Proof:thm_th_dist_window`<br>**g6** `ThmS/FD/Defs:TS.msharp` · `ThmS/FD/Frame:TS.msharp_add_le` · `ThmS/FD/SizeTail:TS.prior_tail_msharp`<br>**g7** `Dist/LemmaX/Constants:LX.mn`<br>**g8** `Dist/LemmaX/Core:LX.mn` |
| `mcut_mono` | 44 | 5 | 1, 2 | A · branch | **g4** `Design/B2:window_min_le` |
| `window_arith` | 53 | 88 | 1, 2 | A · branch | **g4** `Design/B2:window_min_le` |
| `window_min_le` | 148 | 15 | 1, 2 | A · branch | **g4** `Design/B2:W_of_Edes`<br>**g6** `ThmS/Design:TS.PD.design_step` |
| `cD` | 173 | 1 | 1, 2 | K | **g4** `Design/B2:DG, DG_of_Edes, ND, ND_of_Edes, W_of_Edes, cD_mul_eq` · `Design/BR:DesConclusions` |
| `FW` | 177 | 2 | 1, 2 | K | **g4** `Design/B2:DG, FW_of_Edes, ND` · `Design/BR:BR_C_floor, DesConclusions, ldes_window`<br>**g2** `Cor2G/Part1/DistInst:Cor2G.P1Inst.D10F` · `Cor2G/Part1/Tools:Cor2G.lemE3_ii_consequences`<br>**Pod 1 sketch** L55, 273, 278, 435 |
| `cD_mul_eq` | 180 | 3 | 1, 2 | K | **g4** `Design/B2:DG` |
| `DG` | 187 | 13 | 1, 2 | K | **g4** `Design/B2:DG_of_Edes, ND`<br>**g2** `Cor2G/Part1/Dist:Cor2G.DesFacts` · `Cor2G/Part1/DistInst:Cor2G.P1Inst.inputs_mkRed` · `Cor2G/Part1/SelInst:Cor2G.P1SelInst.SelResid, Cor2G.P1SelInst.p1SelAtOfResid` · `Cor2G/Part1/SelResid:Cor2G.P1SelResid.selResid_at` · `Cor2G/Part1/Select:Cor2G.P1Sel.P1SelAt` |
| `NDAvg` | 204 | 6 | 1, 2 | A · branch | **g4** `Design/B2:ND, ND_of_Edes, W_of_Edes` · `Design/BR:DesConclusions` · `Dist/Dist1:dist1_good` · `Dist/LemmaX:lemmaX` · `ThmD/Proof:thm_th_dist_window`<br>**g7** `Dist/LemmaX/Constants:LX.Setting`<br>**g8** `Dist/LemmaX/Core:LX.Setting` |
| `sqrt_inv_pow` | 211 | 5 | 1, 2 | A · branch | **g4** `Design/B2:ND` |
| `ND` | 219 | 40 | 1, 2 | A · branch | **g4** `Design/B2:ND_of_Edes` |
| `Xmat` | 269 | 1 | 1, 2 | K | **g4** `Design/B2:DG_of_Edes, FW_of_Edes, ND_of_Edes, W_of_Edes, gram_floor` · `Design/BR:BR_C_floor, DesConclusions, Xmat_mulVec_theta, ldes_window` · `Dist/Dist1:dist1_good` · `Dist/LemmaX:lemmaX` · `Dist/LemmaX/Moment:LX.BF_pointwise, LX.Hfun, LX.Hfun_measurable, LX.Hfun_rpow, LX.ell_le_of_subset, LX.kap, LX.layer_sum, LX.layer_total, LX.lintegral_Hfun` · `ThmD/Proof:thm_th_dist_window`<br>**g6** `ThmS/Design:TS.PD.design_step` · `ThmS/FD/Chi:TS.NS_eq, TS.chiJ_eq` · `ThmS/FD/Defs:TS.gramT` · `ThmS/FD/Frame:TS.XT` · `ThmS/FD/GoodG34:TS.g3_bad_le, TS.g4_bad_le` · `ThmS/FD/OnGood:TS.lambdaMin_sub` · `ThmS/FD/Super:TS.fd_projdiff_sq, TS.superset_ratio` · `ThmS/FD/SuperExp:TS.ups_expect` · `ThmS/FD/Under:TS.signal_lower, TS.u_Qc_anti, TS.u_mu_eq, TS.u_pd_le`<br>**g2** `Cor2G/DetFacts:Aof_eq_colSub, DS_eq_Dfac_colSub, QS_antitone, QS_eq_Qscore_colSub, mS_le_pow_mul` · `Cor2G/Part1/DistInst:Cor2G.P1Inst.D10F, Cor2G.P1Inst.D4F, Cor2G.P1Inst.DdF, Cor2G.P1Inst.DdF_le_pow, Cor2G.P1Inst.DdF_ratio, Cor2G.P1Inst.N3F, Cor2G.P1Inst.PeF, Cor2G.P1Inst.PeF_empty, Cor2G.P1Inst.QF, Cor2G.P1Inst.QF_decomp, Cor2G.P1Inst.QF_mono, Cor2G.P1Inst.QF_sup, Cor2G.P1Inst.chi2F, Cor2G.P1Inst.eMeF, Cor2G.P1Inst.eMeF_le, Cor2G.P1Inst.eMeF_nonneg, Cor2G.P1Inst.muc_eq, Cor2G.P1Inst.penQ, Cor2G.P1Inst.rV` · `Cor2G/Part1/PostResid:Cor2G.P1PostResid.colSub_Xmat` · `Cor2G/Part1/SelInst:Cor2G.P1SelInst.D1Q_of, Cor2G.P1SelInst.D5_of, Cor2G.P1SelInst.PS, Cor2G.P1SelInst.VSr_nonneg, Cor2G.P1SelInst.p1SelAtOfResid, Cor2G.P1SelInst.resid_dot` · `Cor2G/Part1/SelResid:Cor2G.P1SelResid.D10_of, Cor2G.P1SelResid.D6_of, Cor2G.P1SelResid.DelF, Cor2G.P1SelResid.NSF, Cor2G.P1SelResid.RS_le_of, Cor2G.P1SelResid.RSr_eq, Cor2G.P1SelResid.VSr_eq, Cor2G.P1SelResid.gramE2_of, Cor2G.P1SelResid.selResid_at, Cor2G.P1SelResid.sqrtV_of` · `Cor2G/Part1/Tools:Cor2G.X_eq_blockB_mul, Cor2G.blockB_eq_X, Cor2G.lemE3_ii_consequences, Cor2G.lemPR, Cor2G.lemPR_full, Cor2G.zeta_sub_mean`<br>**g7** `Dist/LemmaX/Constants:LX.Setting`<br>**g8** `Dist/LemmaX/Core:LX.Setting`<br>**g12** `Design/B2:gram_floor_one`<br>**g15** `ThmS/Design:TS.PD.gram_floor_one`<br>**Pod 1 sketch** L273 |
| `zrow` | 273 | 2 | 1, 2 | K | **g4** `Design/B2:E2, E2_of_net, zrow_sub_mean` · `Design/LDes:Edes_prob_sample, Qemp_DX, hbd_prob, hnull_ae, tail_dir`<br>**g2** `Cor2G/Part1/SelResid:Cor2G.P1SelResid.gramE2_of` · `Cor2G/Part1/Tools:Cor2G.lemE3_ii_events`<br>**g14** `Design/B2:gram_floor` · `Design/LDes:zrow_DX`<br>**g12** `Design/B2:gram_floor_one`<br>**g15** `ThmS/Design:TS.PD.gram_floor_one`<br>**g13** `ThmD/E2Raw:E2_raw` |
| `supSize` | 277 | 1 | 1, 2 | K | **g4** `Design/B2:E2, E2_of_net` · `Design/BR:BR_C_floor, E0_prob_sample, EdesPlus_prob_sample, EdesPlus_prob_sample5, ldes_window, supSize_wSig_le` · `Design/LDes:SGq, SGq_of_mgf, supSize_eq_card, supSize_pad_le, supSize_single` · `Dist/Dist1:D1.not_size_of_not_badX, D1.supSize_eq_S0_card, dist1_good` · `Dist/Dist1/Pointwise:D1.dH_sq_good` · `Dist/LemmaX:LX.lemmaX_setting, LX.postProb_bad_le, LX.supSize_eq_card, lemmaX` · `Dist/LemmaX/Far:LX.far_det` · `Dist/LemmaX/Good:LX.card_le_five, LX.good_Qc_sub, LX.good_center, LX.good_cond, LX.good_notbad, LX.good_scale, LX.good_v` · `Dist/LemmaX/Moment:LX.BF_pointwise, LX.F2ev` · `Dist/LemmaX/Noise:LX.NoiseCons, LX.NoiseEv, LX.noise_E3, LX.noise_E4, LX.noise_prob` · `Dist/LemmaX/SizeTail:LX.sizeTail_det`<br>**g2** `Cor2G/Part1/SelResid:Cor2G.P1SelResid.gramE2_of` · `Cor2G/Part1/Tools:Cor2G.lemE3_ii_consequences, Cor2G.lemE3_ii_events`<br>**g14** `Design/B2:gram_floor`<br>**g7** `Dist/LemmaX/Constants:LX.Setting, LX.mn` · `Dist/LemmaX/NoiseAux2:LX.Zw_nonneg, LX.le_mn, LX.mn_add_le, LX.mn_eq`<br>**g8** `Dist/LemmaX/Core:LX.Setting, LX.Zw_nonneg, LX.mn, LX.mn_eq`<br>**g12** `Design/B2:gram_floor_one`<br>**g15** `ThmS/Design:TS.PD.gram_floor_one`<br>**g13** `ThmD/E2Raw:E2_raw, supSize_le_qwin_O1` · `ThmD/Proof:thm_th_dist_window` |
| `E1` | 281 | 2 | 1, 2 | K | **g4** `Design/B2:Edes, gram_floor` · `Design/BR:ldes_window` · `Design/LDes:E1_of_E1x, mem_E1D_of_E1`<br>**g6** `ThmS/Design:TS.PD.design_step`<br>**g2** `Cor2G/Part1/SelInst:Cor2G.P1SelInst.SelResid, Cor2G.P1SelInst.p1SelAtOfResid` · `Cor2G/Part1/SelResid:Cor2G.P1SelResid.selResid_at` · `Cor2G/Part1/Select:Cor2G.P1Sel.P1SelAt` · `Cor2G/Part1/Tools:Cor2G.lemE3_ii, Cor2G.lemE3_ii_events` · `Cor2G/Part2/FGStepRep:Cor2G.FGS.tail_bound`<br>**g12** `Design/B2:gram_floor_one`<br>**g15** `ThmS/Design:TS.PD.gram_floor_one` |
| `E2` | 287 | 4 | 1, 2 | K | **g4** `Design/B2:E2_of_net, Edes, gram_floor` · `Design/BR:DesConclusions`<br>**g2** `Cor2G/Part1/Tools:Cor2G.lemE3_ii, Cor2G.lemE3_ii_events` · `Cor2G/Part2/FGStepRep:Cor2G.FGS.tail_bound`<br>**g12** `Design/B2:gram_floor_one`<br>**g15** `ThmS/Design:TS.PD.gram_floor_one`<br>**g13** `ThmD/E2Raw:E2_raw` |
| `Edes` | 293 | 2 | 1, 2 | K | **g4** `Design/B2:DG_of_Edes, FW_of_Edes, ND_of_Edes, W_of_Edes` · `Design/BR:EdesPlus` · `Design/LDes:EdesX`<br>**g2** `Cor2G/Part1/Tools:Cor2G.lemE3_ii_consequences`<br>**g14** `Design/LDes:Edes_prob_data, Edes_truth_iff` |
| `pad_quad` | 296 | 9 | 1, 2 | K | **g4** `Design/B2:E2_of_net, rayleigh_supp` · `Design/LDes:Qpop_eq`<br>**g2** `Cor2G/Part1/SelInst:Cor2G.P1SelInst.floor_of` · `Cor2G/Part1/Tools:Cor2G.variance_wOf` |
| `rayleigh_supp` | 307 | 18 | 1, 2 | K | **g14** `Design/B2:gram_floor`<br>**g12** `Design/B2:gram_floor_one`<br>**g15** `ThmS/Design:TS.PD.gram_floor_one` |
| `zrow_sub_mean` | 327 | 9 | 1, 2 | K | **g2** `Cor2G/Part1/SelResid:Cor2G.P1SelResid.gramE2_of`<br>**g14** `Design/B2:gram_floor`<br>**g12** `Design/B2:gram_floor_one`<br>**g15** `ThmS/Design:TS.PD.gram_floor_one` |
| `gram_floor_one` | 342 | 93 | 1, 2 | K | **g12** `Design/B2:gram_floor` · `ThmS/Design:TS.PD.design_step` |
| `gram_floor` | 439 | 8 | 1, 2 | K | **g4** `Design/B2:FW_of_Edes` |
| `exists_factor` | 458 | 9 | 1, 2 | K | **g4** `Design/B2:Qemp_lower_of_net, exists_netQ` · `Design/LDes:null_ae` |
| `Fmap` | 469 | 7 | 1, 2 | K | **g4** `Design/B2:Qemp_lower_of_net, Qpop_nonneg_of_factor, exists_netQ, norm_Fmap_sq` · `Design/LDes:null_ae` |
| `norm_Fmap_sq` | 477 | 5 | 1, 2 | K | **g4** `Design/B2:Qpop_nonneg_of_factor` |
| `Qpop` | 484 | 2 | 1, 2 | K | **g4** `Design/B2:E2_of_net, Qemp_lower_of_net, Qpop_nonneg_of_factor, exists_netQ, netQ_cover, netQ_sphere` · `Design/LDes:Edes_prob_sample, Qpop_eq, hnull_ae, null_ae, tail_dir, zero_ae_of_Qpop` |
| `Qemp` | 488 | 2 | 1, 2 | K | **g4** `Design/B2:E2_of_net, Qemp_lower_of_net, norm_Amap_sq` · `Design/LDes:Edes_prob_sample, Qemp_DX, hbd_prob, hnull_ae, tail_dir` |
| `Qpop_nonneg_of_factor` | 491 | 4 | 1, 2 | K | **g4** `Design/B2:Qemp_lower_of_net, exists_netQ` · `Design/LDes:null_ae` |
| `Amap` | 497 | 9 | 1, 2 | K | **g4** `Design/B2:Qemp_lower_of_net, norm_Amap_sq` |
| `norm_Amap_sq` | 507 | 5 | 1, 2 | K | **g4** `Design/B2:Qemp_lower_of_net` |
| `exists_netQ` | 513 | 28 | 1, 2 | K | **g4** `Design/B2:netQ, netQ_card, netQ_cover, netQ_sphere` |
| `Qemp_lower_of_net` | 545 | 32 | 1, 2 | K | **g4** `Design/B2:E2_of_net` |
| `netQ` | 579 | 2 | 1, 2 | K | **g4** `Design/B2:E2_of_net, netQ_card, netQ_cover, netQ_sphere` · `Design/LDes:Edes_prob_sample, hbd_prob` |
| `netQ_card` | 582 | 3 | 1, 2 | K | **g4** `Design/LDes:hbd_prob` |
| `netQ_sphere` | 586 | 3 | 1, 2 | K | **g4** `Design/LDes:hbd_prob` |
| `netQ_cover` | 590 | 3 | 1, 2 | K | **g4** `Design/B2:E2_of_net` |
| `E2_of_net` | 598 | 39 | 1, 2 | K | **g4** `Design/LDes:Edes_prob_sample` |
| `c2` | 645 | 1 | 1, 2 | K | **g4** `Design/B2:NBcond, exists_nB, window_entropy_le` · `Design/BR:EdesPlus_prob_sample, EdesPlus_prob_sample5, ldes_window` · `Design/LDes:Edes_prob_sample, numeric_union` · `ThmD/Numeric:exists_onset_design` · `ThmD/Proof:thm_th_dist_window`<br>**g6** `ThmS/Design:TS.PD.design_step` · `ThmS/Integrate:TS.PD.exists_onset_rN`<br>**g2** `Cor2G/Part1/Dist:Cor2G.P1Par.exists_nI`<br>**g14** `Design/BR:ldes_truth` · `Design/LDes:Edes_prob_sample5`<br>**g16** `Cor2G/Part1/P1BThresholds:Cor2G.P1B.P1BPar.ev_CondI` |
| `Cq_pos` | 647 | 4 | 1, 2 | K | **g4** `Design/B2:exists_nB, window_entropy_le` · `Design/LDes:qwin_le_log, qwin_one_le` · `ThmD/Proof:thm_th_dist`<br>**g6** `ThmS/Design:TS.PD.window_of_le`<br>**g14** `Design/BR:ldes_truth`<br>**g13** `ThmD/E2Raw:window_O1` |
| `NBcond` | 654 | 2 | 1, 2 | K | **g4** `Design/B2:exists_nB, nB, nB_spec, window_entropy_le` |
| `exists_nB` | 658 | 46 | 1, 2 | K | **g4** `Design/B2:nB_spec` |
| `nB` | 708 | 2 | 1, 2 | K | **g4** `Design/B2:nB_spec, window_entropy_le` · `Design/BR:ldes_window` · `ThmD/Proof:thm_th_dist_window`<br>**g6** `ThmS/Design:TS.PD.design_step` · `ThmS/Integrate:TS.PD.expectation_bound`<br>**g14** `Design/BR:ldes_truth` |
| `nB_spec` | 711 | 9 | 1, 2 | K | **g4** `Design/B2:window_entropy_le` · `Design/BR:ldes_window` · `ThmD/Proof:thm_th_dist_window`<br>**g6** `ThmS/Design:TS.PD.design_step`<br>**g14** `Design/BR:ldes_truth` |
| `window_entropy_le` | 724 | 48 | 1, 2 | K | **g4** `Design/BR:ldes_window` |
| `FW_of_Edes` | 783 | 9 | 1, 2 | K | **g4** `Design/B2:DG_of_Edes, ND_of_Edes` · `Design/BR:ldes_window`<br>**g2** `Cor2G/Part1/Tools:Cor2G.lemE3_ii_consequences` |
| `DG_of_Edes` | 795 | 9 | 1, 2 | K | **g4** `Design/BR:ldes_window`<br>**g2** `Cor2G/Part1/Tools:Cor2G.lemE3_ii_consequences` |
| `ND_of_Edes` | 807 | 9 | 1, 2 | A · branch | **g4** `Design/B2:W_of_Edes` · `Design/BR:ldes_window` |
| `W_of_Edes` | 819 | 10 | 1, 2 | A · branch | **g4** `Design/BR:ldes_window` |

### Design/BR.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `Xmat_mulVec_theta` | 77 | 8 | 1, 2 | A · shared | **g4** `Design/BR:BR_C_floor` |
| `BR_C_floor` | 89 | 26 | 1, 2 | A · shared | **g4** `Design/BR:ldes_window`<br>**g2** `Cor2G/Part1/Tools:Cor2G.lemE3_ii_consequences` |
| `DesConclusions` | 377 | 18 | 1, 2 | R | **g4** `Design/BR:ldes_window`<br>**g14** `Design/BR:ldes_truth` |
| `ldes_window` | 407 | 89 | 1, 2 | R | **g4** `ThmD/Proof:thm_th_dist_window`<br>**g6** `ThmS/Design:TS.PD.design_step`<br>**g14** `Design/BR:ldes_truth` |

### Dist/Dist1.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `dist1_good` | 79 | 179 | 1 | R | **g4** `ThmD/Proof:thm_th_dist_window` |

### Dist/LemmaX.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `LX.modelMass_mono` | 48 | 8 | 1 | A · branch | **g4** `Dist/LemmaX:LX.postNum_le_univ, LX.postProb_bad_le` |
| `LX.modelMass_model_event` | 58 | 4 | 1 | A · branch | **g4** `Dist/LemmaX:LX.postProb_bad_le` |
| `LX.postNum_le_univ` | 63 | 4 | 1 | A · branch | **g4** `Dist/LemmaX:LX.postProb_le_of_slices` |
| `LX.postProb_le_of_slices` | 69 | 28 | 1 | A · branch | **g4** `Dist/LemmaX:LX.postProb_bad_le` |
| `LX.supSize_eq_card` | 98 | 1 | 1 | A · branch | **g4** `Dist/LemmaX:LX.postProb_bad_le` |
| `LX.postProb_bad_le` | 101 | 54 | 1 | A · branch | **g4** `Dist/LemmaX:LX.lemmaX_setting` |
| `LX.lemmaX_setting` | 157 | 69 | 1 | A · branch | **g4** `Dist/LemmaX:lemmaX` |
| `lemmaX` | 235 | 15 | 1 | R | **g4** `Dist/Dist1:dist1_good` |

### Dist/LemmaX/Asymp.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `LX.tendsto_sqrt_nat` | 12 | 2 | 1 | A · branch | **g4** `Dist/LemmaX/Asymp:LX.tendsto_inv_sqrt_nat` · `Dist/LemmaX/Constants:LX.exists_n0` |
| `LX.tendsto_inv_sqrt_nat` | 15 | 2 | 1 | A · branch | **g4** `Dist/LemmaX/Constants:LX.exists_n0` |
| `LX.tendsto_log_div_sqrt_nat` | 18 | 6 | 1 | A · branch | **g4** `Dist/LemmaX/Constants:LX.exists_n0` |
| `LX.tendsto_rpow_nat` | 25 | 3 | 1 | A · branch | **g4** `Dist/LemmaX/Constants:LX.exists_n0` |
| `LX.tendsto_rpow_neg_nat` | 29 | 3 | 1 | A · branch | **g4** `Dist/LemmaX/Constants:LX.exists_n0` |
| `LX.t_div_N_le` | 34 | 13 | 1 | A · branch | **g4** `Dist/LemmaX/Constants:LX.eps1_le, LX.eps2_le, LX.exists_n0` |

### Dist/LemmaX/CondLaw.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `LX.ig_gamma_pt` | 27 | 20 | 1 | A · branch | **g4** `Dist/LemmaX/CondLaw:LX.igMeasure_tail` |
| `LX.igMeasure_tail` | 51 | 65 | 1 | A · branch | **g4** `Dist/LemmaX/Good:LX.good_cond` |
| `LX.slabG_mul_likG_eq` | 123 | 35 | 1 | A · shared | **g4** `Dist/LemmaX/CondLaw:LX.gauss_tail_generic`<br>**g5** `ThmM/PostP:ThmM.theta_lintegral_le` |
| `LX.quad_H_ge` | 159 | 12 | 1 | A · branch | **g4** `Dist/LemmaX/CondLaw:LX.gauss_tail_generic` |
| `LX.gauss_tail_generic` | 175 | 108 | 1 | A · branch | **g4** `Dist/LemmaX/CondLaw:LX.cond_theta` |
| `LX.cond_theta` | 292 | 36 | 1 | A · branch | **g4** `Dist/LemmaX/Good:LX.good_cond` |

### Dist/LemmaX/Constants.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `LX.Par`<br>Fields `s`, `A`, `M`, `M'`, `cD`, `hA`, `hM`, `hM'`, `hcD` | 19 | 10 | 1 | A · branch | **g4** `Dist/LemmaX:LX.lemmaX_setting, LX.postProb_bad_le, lemmaX` · `Dist/LemmaX/Constants:LX.N0Cond, LX.Par.B, LX.Par.CAp, LX.Par.CAp_pos, LX.Par.Cm, LX.Par.Cm_nonneg, LX.Par.Cx, LX.Par.Lam_pos, LX.Par.bbar, LX.Par.n0, LX.eps2, LX.eps2_le, LX.eps3, LX.exists_n0` · `Dist/LemmaX/Far:LX.far_det` · `Dist/LemmaX/FarAux:LX.Setting.far_cond1, LX.Setting.far_cond2, LX.Setting.supp_M0, LX.sum_modelPrior_Omega` · `Dist/LemmaX/Good:LX.Cv_ge, LX.Cv_sigma_le, LX.Par.CP_pos', LX.Par.CQ_nonneg, LX.Par.Cx_pos', LX.card_le_five, LX.good_center, LX.good_cond, LX.good_scale` · `Dist/LemmaX/Moment:LX.An_le, LX.BF_nonneg, LX.BF_pointwise, LX.B_nonneg, LX.Hfun, LX.Hfun_measurable, LX.Hfun_nonneg, LX.Hfun_rpow, LX.const_le, LX.final_bound, LX.l_bounds, LX.lam_le_one, LX.lam_pos, LX.layer_exp_identity, LX.layer_sum, LX.layer_total, LX.lintegral_Hfun, LX.mid_prob, LX.one_add_eps3_pos, LX.rho_le, LX.tau_sum` · `Dist/LemmaX/Noise:LX.NoiseCons, LX.NoiseEv, LX.Setting.nbounds, LX.noise_E2, LX.noise_E4, LX.noise_consequences, LX.noise_prob` · `Dist/LemmaX/SizeAux:LX.prior_tail_le` · `Dist/LemmaX/SizeTail:LX.F1_prob, LX.sizeTail_det`<br>**g7** `Dist/LemmaX/Constants:LX.Par.C5, LX.Par.C_pos, LX.Par.M0, LX.Par.M0_ge, LX.Par.lam, LX.Par.n0_spec, LX.Setting, LX.Setting.suppF_mem_Omega` · `Dist/LemmaX/Moment:LX.one_sub_lam` · `Dist/LemmaX/NoiseAux:LX.Setting.log_p_le` · `Dist/LemmaX/NoiseAux2:LX.mn_add_le`<br>**g8** `Dist/LemmaX/Core:LX.Par.C5, LX.Par.C_pos, LX.Par.M0, LX.Par.M0_ge, LX.Par.lam, LX.Par.n0_spec, LX.Setting, LX.Setting.exp8_le, LX.Setting.log_ge, LX.Setting.log_p_le, LX.Setting.nine_le, LX.Setting.omega_card, LX.Setting.pret_eq, LX.Setting.retained_eq, LX.Setting.suppF_mem_Omega, LX.Setting.t_ge, LX.Setting.t_ge_log, LX.Zw_nonneg, LX.le_mn, LX.mn_add_le` |
| `LX.Cd` | 31 | 1 | 1 | A · branch | **g4** `Dist/LemmaX/Constants:LX.Par.C, LX.Par.CP, LX.Par.Cx` · `Dist/LemmaX/Far:LX.far_det` · `Dist/LemmaX/Good:LX.Par.CP_pos', LX.Par.Cx_pos', LX.good_notbad` · `Dist/LemmaX/Noise:LX.noise_E4`<br>**g7** `Dist/LemmaX/Constants:LX.Par.C_pos`<br>**g8** `Dist/LemmaX/Core:LX.Par.C_pos` |
| `LX.bminus` | 34 | 1 | 1, 2 | K | **g4** `Dist/LemmaX/Constants:LX.kappa` · `Dist/LemmaX/P1:LX.Bev, LX.Nm, LX.Nm_measurable, LX.lemNum, LX.thmTa` · `Dist/LemmaX/SizeTail:LX.sizeTail_det`<br>**g6** `ThmS/FD/SizeScale:TS.SG_imp` · `ThmS/FD/SizeTail:TS.sizeTail_general` |
| `LX.bplus` | 37 | 1 | 1, 2 | K | **g4** `Dist/LemmaX/Constants:LX.bplus_pos, LX.cIG, LX.kappa` · `Dist/LemmaX/P1:LX.Bev, LX.thmTa` · `Dist/LemmaX/SizeTail:LX.sizeTail_det`<br>**g6** `ThmS/FD/SizeDen:TS.cIGw, TS.cIGw_isLeast, TS.cIGw_le, TS.den_sign, TS.den_win, TS.igDens_contW` · `ThmS/FD/SizeScale:TS.SG_imp` · `ThmS/FD/SizeTail:TS.sizeTail_general`<br>**g7** `Dist/LemmaX/Constants:LX.cIG_isLeast, LX.cIG_le, LX.igDens_cont` · `Dist/LemmaX/DenAux:LX.den_analytic` · `Dist/LemmaX/P1:LX.lemDenRho`<br>**g8** `Dist/LemmaX/Core:LX.cIG_isLeast, LX.cIG_le, LX.den_analytic, LX.igDens_cont, LX.lemDenRho` |
| `LX.kappa` | 40 | 1 | 1, 2 | K | **g4** `Dist/LemmaX/Constants:LX.csharp` · `Dist/LemmaX/P1:LX.thmTa` · `Dist/LemmaX/SizeTail:LX.sizeTail_det`<br>**g6** `ThmS/FD/SizeTail:TS.CT, TS.sizeTail_general, TS.sizeTail_msharp` |
| `LX.cIG` | 43 | 1 | 1 | A · branch | **g4** `Dist/LemmaX/Constants:LX.csharp` · `Dist/LemmaX/SizeTail:LX.sizeTail_det`<br>**g7** `Dist/LemmaX/Constants:LX.cIG_isLeast, LX.cIG_le, LX.cIG_pos` · `Dist/LemmaX/DenAux:LX.den_analytic` · `Dist/LemmaX/P1:LX.lemDenRho`<br>**g8** `Dist/LemmaX/Core:LX.cIG_isLeast, LX.cIG_le, LX.cIG_pos, LX.den_analytic, LX.lemDenRho` |
| `LX.csharp` | 46 | 1 | 1 | A · branch | **g4** `Dist/LemmaX/Constants:LX.N0Cond, LX.exists_n0` |
| `LX.bplus_pos` | 48 | 2 | 1, 2 | K | **g4** `Dist/LemmaX/SizeTail:LX.sizeTail_det`<br>**g6** `ThmS/FD/SizeDen:TS.cIGw_pos, TS.den_win` · `ThmS/FD/SizeTail:TS.sizeTail_general`<br>**g7** `Dist/LemmaX/Constants:LX.cIG_pos` · `Dist/LemmaX/DenAux:LX.den_analytic`<br>**g8** `Dist/LemmaX/Core:LX.cIG_pos, LX.den_analytic` |
| `LX.Par.B` | 55 | 1 | 1 | A · branch | **g4** `Dist/LemmaX/Constants:LX.N0Cond, LX.Par.Lam, LX.exists_n0` · `Dist/LemmaX/Far:LX.far_det` · `Dist/LemmaX/Moment:LX.BF_pointwise, LX.B_nonneg, LX.Hfun, LX.Hfun_measurable, LX.Hfun_rpow, LX.const_le, LX.final_bound, LX.layer_total, LX.lintegral_Hfun, LX.mid_prob, LX.rho_le, LX.tau_sum` · `Dist/LemmaX/Noise:LX.Setting.nbounds` · `Dist/LemmaX/SizeTail:LX.sizeTail_det`<br>**g7** `Dist/LemmaX/Constants:LX.Par.C5`<br>**g8** `Dist/LemmaX/Core:LX.Par.C5` |
| `LX.Par.CAp` | 57 | 1 | 1 | A · branch | **g4** `Dist/LemmaX/Constants:LX.Par.CAp_pos, LX.Par.CP, LX.eps2, LX.eps2_le, LX.exists_n0` · `Dist/LemmaX/Noise:LX.NoiseEv, LX.noise_E3, LX.noise_E4, LX.noise_prob`<br>**g7** `Dist/LemmaX/Constants:LX.Par.C_pos`<br>**g8** `Dist/LemmaX/Core:LX.Par.C_pos` |
| `LX.Par.Cm` | 59 | 1 | 1 | A · branch | **g4** `Dist/LemmaX/Constants:LX.Par.Cm_nonneg, LX.eps2, LX.eps2_le, LX.exists_n0` · `Dist/LemmaX/Noise:LX.noise_E3`<br>**g7** `Dist/LemmaX/NoiseAux2:LX.mn_add_le`<br>**g8** `Dist/LemmaX/Core:LX.mn_add_le` |
| `LX.Par.Cx` | 61 | 1 | 1 | A · branch | **g4** `Dist/LemmaX/Constants:LX.Par.CQ, LX.Par.Lam` · `Dist/LemmaX/Far:LX.far_det` · `Dist/LemmaX/Good:LX.Par.Cx_pos', LX.good_Qc_sub` · `Dist/LemmaX/Noise:LX.NoiseCons, LX.noise_E4` |
| `LX.Par.CP` | 63 | 1 | 1 | A · branch | **g4** `Dist/LemmaX/Constants:LX.Par.C, LX.Par.CQ, LX.Par.Lam` · `Dist/LemmaX/Far:LX.far_det` · `Dist/LemmaX/Good:LX.Par.CP_pos', LX.good_Qc_sub, LX.good_center, LX.good_notbad` · `Dist/LemmaX/Noise:LX.NoiseCons, LX.noise_E4`<br>**g7** `Dist/LemmaX/Constants:LX.Par.C_pos`<br>**g8** `Dist/LemmaX/Core:LX.Par.C_pos` |
| `LX.Par.Lam` | 65 | 1 | 1 | A · branch | **g4** `Dist/LemmaX:LX.postProb_bad_le` · `Dist/LemmaX/Constants:LX.N0Cond, LX.Par.C, LX.Par.CQ, LX.Par.Lam_pos, LX.exists_n0` · `Dist/LemmaX/Far:LX.far_det` · `Dist/LemmaX/Good:LX.good_Qc_sub, LX.good_center, LX.good_cond, LX.good_notbad, LX.good_scale, LX.good_v` · `Dist/LemmaX/Noise:LX.Setting.nbounds`<br>**g7** `Dist/LemmaX/Constants:LX.Par.C_pos`<br>**g8** `Dist/LemmaX/Core:LX.Par.C_pos` |
| `LX.Par.CQ` | 67 | 1 | 1 | A · branch | **g4** `Dist/LemmaX/Constants:LX.Par.Cbeta` · `Dist/LemmaX/Good:LX.Par.CQ_nonneg, LX.good_Qc_sub, LX.good_scale` |
| `LX.Par.bbar` | 69 | 1 | 1 | A · branch | **g4** `Dist/LemmaX/Constants:LX.N0Cond, LX.Par.Cbeta, LX.exists_n0` · `Dist/LemmaX/Far:LX.far_det` · `Dist/LemmaX/Good:LX.Cv_ge, LX.Cv_sigma_le, LX.good_scale` · `Dist/LemmaX/Noise:LX.Setting.nbounds` |
| `LX.Par.Cbeta` | 71 | 1 | 1 | A · branch | **g4** `Dist/LemmaX/Constants:LX.Par.Cv` · `Dist/LemmaX/Good:LX.Cv_ge, LX.Cv_sigma_le, LX.good_scale, LX.good_v` |
| `LX.Par.Cv` | 73 | 1 | 1 | A · branch | **g4** `Dist/LemmaX/Constants:LX.N0Cond, LX.Par.C, LX.exists_n0` · `Dist/LemmaX/Good:LX.Cv_ge, LX.Cv_sigma_le, LX.good_notbad, LX.good_v` |
| `LX.Par.C` | 75 | 1 | 1 | A · branch | **g4** `Dist/LemmaX:LX.lemmaX_setting, LX.postProb_bad_le, lemmaX` · `Dist/LemmaX/Good:LX.good_cond, LX.good_notbad`<br>**g7** `Dist/LemmaX/Constants:LX.Par.C_pos`<br>**g8** `Dist/LemmaX/Core:LX.Par.C_pos` |
| `LX.eps1` | 79 | 1 | 1 | A · branch | **g4** `Dist/LemmaX/Constants:LX.N0Cond, LX.eps1_le, LX.eps2, LX.exists_n0` · `Dist/LemmaX/Far:LX.far_det` · `Dist/LemmaX/Noise:LX.NoiseCons, LX.Setting.nbounds, LX.noise_E1, LX.noise_E2, LX.noise_E3` · `Dist/LemmaX/SizeTail:LX.sizeTail_det` |
| `LX.eps2` | 82 | 2 | 1 | A · branch | **g4** `Dist/LemmaX/Constants:LX.N0Cond, LX.eps2_le, LX.eps3, LX.exists_n0` · `Dist/LemmaX/Moment:LX.one_add_eps3_pos` · `Dist/LemmaX/Noise:LX.Setting.nbounds, LX.noise_E3` |
| `LX.eps3` | 86 | 2 | 1 | A · branch | **g4** `Dist/LemmaX/Constants:LX.N0Cond, LX.exists_n0` · `Dist/LemmaX/Moment:LX.BF_pointwise, LX.Hfun, LX.Hfun_measurable, LX.Hfun_rpow, LX.l_bounds, LX.lintegral_Hfun, LX.one_add_eps3_pos` · `Dist/LemmaX/Noise:LX.NoiseCons, LX.Setting.nbounds, LX.noise_E3` |
| `LX.N0Cond` | 92 | 10 | 1 | A · branch | **g4** `Dist/LemmaX/Constants:LX.exists_n0`<br>**g7** `Dist/LemmaX/Constants:LX.Par.n0_spec`<br>**g8** `Dist/LemmaX/Core:LX.Par.n0_spec` |
| `LX.Par.CAp_pos` | 103 | 1 | 1 | A · branch | **g4** `Dist/LemmaX/Constants:LX.eps2_le, LX.exists_n0` · `Dist/LemmaX/Good:LX.Par.CP_pos'` · `Dist/LemmaX/Noise:LX.noise_E3, LX.noise_E4` |
| `LX.Par.Cm_nonneg` | 105 | 6 | 1 | A · branch | **g4** `Dist/LemmaX/Constants:LX.eps2_le, LX.exists_n0` · `Dist/LemmaX/Noise:LX.noise_E3` |
| `LX.Par.Lam_pos` | 112 | 5 | 1 | A · branch | **g4** `Dist/LemmaX/Constants:LX.exists_n0` · `Dist/LemmaX/Far:LX.far_det` · `Dist/LemmaX/Good:LX.Par.CQ_nonneg, LX.good_Qc_sub, LX.good_notbad` |
| `LX.eps1_le` | 118 | 9 | 1 | A · branch | **g4** `Dist/LemmaX/Constants:LX.eps2_le, LX.exists_n0` |
| `LX.eps2_le` | 128 | 18 | 1 | A · branch | **g4** `Dist/LemmaX/Constants:LX.exists_n0` |
| `LX.exists_n0` | 149 | 105 | 1 | A · branch | **g4** `Dist/LemmaX/Constants:LX.Par.n0`<br>**g7** `Dist/LemmaX/Constants:LX.Par.n0_spec`<br>**g8** `Dist/LemmaX/Core:LX.Par.n0_spec` |
| `LX.Par.n0` | 256 | 1 | 1 | A · branch | **g4** `Dist/LemmaX:lemmaX`<br>**g7** `Dist/LemmaX/Constants:LX.Par.n0_spec, LX.Setting`<br>**g8** `Dist/LemmaX/Core:LX.Par.n0_spec, LX.Setting` |

### Dist/LemmaX/Contrast.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `LX.ycen` | 25 | 1 | 1, 2 | K | **g4** `Dist/LemmaX/Contrast:LX.Qc_eq_Qscore, LX.sy_sq_eq, LX.ycen_eq_zero_of_sy, LX.ycen_noise` · `Dist/LemmaX/FarAux:LX.Qc_ge_far` · `Dist/LemmaX/Good:LX.fit_eq, LX.good_Qc_sub, LX.good_center, LX.ystd_eq` · `Dist/LemmaX/Moment:LX.BF_pointwise` · `Dist/LemmaX/Noise:LX.noise_E2, LX.noise_E3` · `Dist/LemmaX/NumAux:LX.lintegral_num_model` · `Dist/LemmaX/P1Aux:LX.Qc_le_den`<br>**g6** `ThmS/FD/Frame:TS.yc` · `ThmS/FD/SizeScale:TS.sy_sq_eq` |
| `LX.eC` | 28 | 1 | 1, 2 | K | **g4** `Dist/LemmaX/Contrast:LX.f0, LX.ycen_noise` · `Dist/LemmaX/Far:LX.far_det` · `Dist/LemmaX/FarAux:LX.Qc_ge_far, LX.eC_dot_oneSub` · `Dist/LemmaX/Good:LX.eC_dot_centred, LX.good_Qc_sub, LX.good_center` · `Dist/LemmaX/Moment:LX.BF_pointwise, LX.quad_eC_Mc` · `Dist/LemmaX/Noise:LX.NoiseCons, LX.NoiseEv, LX.noise_E1, LX.noise_E2, LX.noise_E3, LX.noise_prob` · `Dist/LemmaX/NoiseAux:LX.eC_dot_eq, LX.tail_N1` · `Dist/LemmaX/NoiseAux2:LX.colProj_eC` · `Dist/LemmaX/NumAux:LX.eC_eq_U` · `Dist/LemmaX/P1Aux:LX.Qc_le_den` · `Dist/LemmaX/SizeTail:LX.sizeTail_det`<br>**g6** `ThmS/FD/Chi:TS.PT_eC, TS.sqPT_eq` · `ThmS/FD/Frame:TS.En, TS.NS, TS.chiJ, TS.yc_eq` · `ThmS/FD/GoodDefs:TS.G1, TS.G2, TS.measurableSet_good` · `ThmS/FD/GoodG12:TS.g1_bad_le` · `ThmS/FD/OnGood:TS.g1_bounds, TS.onGood_a, TS.onGood_b, TS.onGood_c, TS.resid_eq` · `ThmS/FD/SizeDen:TS.den_sign` · `ThmS/FD/SizeScale:TS.SG, TS.SG_bad_le, TS.SG_imp, TS.sy_sq_eq` · `ThmS/FD/Super:TS.fd_chiJ_continuous, TS.fd_projdiff_yc` · `ThmS/FD/Under:TS.under_ratio_signal`<br>**g7** `Dist/LemmaX/NoiseAux2:LX.projSq_eC` · `Dist/LemmaX/P1:LX.lemDenRho`<br>**g8** `Dist/LemmaX/Core:LX.lemDenRho, LX.projSq_eC`<br>**g12** `ThmS/FD/OnGood:TS.fd_yc_add`<br>**g15** `ThmS/FD/OnGood:TS.yc_add` · `ThmS/FD/Super:TS.fd_yc_add` |
| `LX.Qc` | 31 | 1 | 1, 2 | K | **g4** `Dist/LemmaX/Contrast:LX.Qc_eq_Qscore` · `Dist/LemmaX/Far:LX.far_det` · `Dist/LemmaX/FarAux:LX.Qc_ge_far` · `Dist/LemmaX/Good:LX.good_Qc_sub, LX.good_scale, LX.good_v` · `Dist/LemmaX/Moment:LX.BF_pointwise, LX.ell_le_of_subset, LX.mid_det` · `Dist/LemmaX/Noise:LX.NoiseCons, LX.noise_E3` · `Dist/LemmaX/P1:LX.Nm_measurable, LX.ell, LX.lemNum, LX.mcB, LX.post_model_eq, LX.thmTa` · `Dist/LemmaX/P1Aux:LX.Qc_le_den, LX.rpow_scale, LX.twoB_Qc`<br>**g6** `ThmS/FD/Frame:TS.Qc_eq_sub, TS.lr_eq, TS.twob_add_Qc_pos` · `ThmS/FD/OnGood:TS.onGood_b, TS.onGood_c` · `ThmS/FD/SizeDen:TS.den_sign` · `ThmS/FD/SizeTail:TS.sizeTail_general` · `ThmS/FD/Super:TS.fd_Qc_nonneg, TS.superset_ratio` · `ThmS/FD/Under:TS.u_Qc_anti, TS.under_ratio_crude, TS.under_ratio_good`<br>**g7** `Dist/LemmaX/Moment:LX.ell_nonneg, LX.ell_ratio_eq` · `Dist/LemmaX/P1:LX.lemDenRho`<br>**g8** `Dist/LemmaX/Core:LX.lemDenRho` · `Dist/LemmaX/Ell:LX.ell_nonneg, LX.ell_ratio_eq`<br>**g12** `ThmS/FD/OnGood:TS.fd_Qc_eq`<br>**g15** `ThmS/FD/OnGood:TS.Qc_eq` · `ThmS/FD/Super:TS.fd_Qc_eq` |
| `LX.f0` | 35 | 2 | 1, 2 | K | **g4** `Dist/LemmaX/NumAux:LX.lintegral_num_model` · `Dist/LemmaX/P1:LX.Nm, LX.Nm_measurable, LX.lemNum` · `Dist/LemmaX/SizeTail:LX.sizeTail_det`<br>**g6** `ThmS/FD/SizeDen:TS.den_sign` · `ThmS/FD/SizeTail:TS.sizeTail_general`<br>**g7** `Dist/LemmaX/P1:LX.lemDenRho`<br>**g8** `Dist/LemmaX/Core:LX.lemDenRho` |
| `LX.ycen_noise` | 39 | 19 | 1, 2 | K | **g4** `Dist/LemmaX/FarAux:LX.Qc_ge_far` · `Dist/LemmaX/Good:LX.good_Qc_sub, LX.good_center` · `Dist/LemmaX/Moment:LX.BF_pointwise` · `Dist/LemmaX/Noise:LX.noise_E2, LX.noise_E3` · `Dist/LemmaX/NumAux:LX.lintegral_num_model` · `Dist/LemmaX/P1Aux:LX.Qc_le_den`<br>**g6** `ThmS/FD/Frame:TS.yc_eq` · `ThmS/FD/SizeScale:TS.sy_sq_eq` |
| `LX.Qscore_smul` | 60 | 7 | 1, 2 | K | **g4** `Dist/LemmaX/Contrast:LX.Qc_eq_Qscore` |
| `LX.sy_sq_eq` | 69 | 9 | 1, 2 | K | **g4** `Dist/LemmaX/Noise:LX.noise_E2`<br>**g6** `ThmS/FD/OnGood:TS.onGood_a`<br>**g12** `ThmS/FD/SizeScale:TS.sy_sq_eq` |
| `LX.ycen_eq_zero_of_sy` | 80 | 22 | 1, 2 | K | **g4** `Dist/LemmaX/Contrast:LX.Qc_eq_Qscore` |
| `LX.Qc_eq_Qscore` | 105 | 16 | 1, 2 | K | **g4** `Dist/LemmaX/FarAux:LX.Qc_ge_far` · `Dist/LemmaX/Good:LX.good_Qc_sub` · `Dist/LemmaX/Moment:LX.BF_pointwise` · `Dist/LemmaX/Noise:LX.noise_E3` · `Dist/LemmaX/P1:LX.Nm_measurable, LX.lemNum` · `Dist/LemmaX/P1Aux:LX.Qc_le_den`<br>**g6** `ThmS/FD/Frame:TS.Qc_eq_sub`<br>**g12** `ThmS/FD/OnGood:TS.fd_Qc_eq`<br>**g15** `ThmS/FD/OnGood:TS.Qc_eq` · `ThmS/FD/Super:TS.fd_Qc_eq` |
| `LX.exists_contrastBasis` | 125 | 54 | 1, 2 | K | **g4** `Dist/LemmaX/NoiseAux:LX.tail_N1` · `Dist/LemmaX/NumAux:LX.lintegral_num_model` |

### Dist/LemmaX/ContrastMarg.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `LX.mgen` | 22 | 3 | 1, 2 | K | **g4** `Dist/LemmaX/ContrastMarg:LX.inner_gen, LX.lintegral_mgen` · `Dist/LemmaX/NumAux:LX.lintegral_num_model, LX.measurable_mgen` |
| `LX.lintegral_likG` | 27 | 35 | 1, 2 | K | **g4** `Dist/LemmaX/ContrastMarg:LX.lintegral_mgen` |
| `LX.lintegral_slabG` | 64 | 31 | 1, 2 | K | **g4** `Dist/LemmaX/ContrastMarg:LX.lintegral_mgen` |
| `LX.inner_gen` | 97 | 67 | 1, 2 | K | **g4** `Dist/LemmaX/ContrastMarg:LX.lintegral_mgen` |
| `LX.measurable_integrand` | 165 | 14 | 1, 2 | K | **g4** `Dist/LemmaX/ContrastMarg:LX.lintegral_mgen` |
| `LX.lintegral_mgen` | 181 | 39 | 1, 2 | K | **g4** `Dist/LemmaX/NumAux:LX.lintegral_num_model` |

### Dist/LemmaX/Core.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `LX.igDens_cont` (private) | 21 | 13 | 1 | A · branch | **g8** `Dist/LemmaX/Core:LX.cIG_isLeast` |
| `LX.cIG_isLeast` | 36 | 9 | 1 | A · branch | **g7** `Dist/LemmaX/Constants:LX.cIG_le, LX.cIG_pos`<br>**g8** `Dist/LemmaX/Core:LX.cIG_le, LX.cIG_pos` |
| `LX.cIG_le` | 47 | 3 | 1 | A · branch | **g7** `Dist/LemmaX/DenAux:LX.den_analytic`<br>**g8** `Dist/LemmaX/Core:LX.den_analytic` |
| `LX.cIG_pos` | 52 | 9 | 1 | A · branch | **g4** `Dist/LemmaX/SizeTail:LX.sizeTail_det`<br>**g7** `Dist/LemmaX/DenAux:LX.den_analytic`<br>**g8** `Dist/LemmaX/Core:LX.den_analytic` |
| `LX.Par.lam` | 66 | 1 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.Hfun_rpow, LX.l_bounds, LX.lam_le_one, LX.lam_pos, LX.layer_exp_identity, LX.layer_sum, LX.layer_total, LX.lintegral_Hfun, LX.mid_prob`<br>**g7** `Dist/LemmaX/Moment:LX.one_sub_lam` |
| `LX.Par.C5` | 69 | 1 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.const_le`<br>**g7** `Dist/LemmaX/Constants:LX.Par.M0`<br>**g8** `Dist/LemmaX/Core:LX.Par.M0` |
| `LX.Par.M0` | 72 | 1 | 1 | A · branch | **g4** `Dist/LemmaX:lemmaX` · `Dist/LemmaX/FarAux:LX.Setting.far_cond2, LX.Setting.supp_M0` · `Dist/LemmaX/Good:LX.card_le_five` · `Dist/LemmaX/Moment:LX.An_le, LX.const_le` · `Dist/LemmaX/Noise:LX.noise_E4`<br>**g7** `Dist/LemmaX/Constants:LX.Par.M0_ge, LX.Setting`<br>**g8** `Dist/LemmaX/Core:LX.Par.M0_ge, LX.Setting` |
| `LX.Par.n0_spec` | 76 | 2 | 1 | A · branch | **g4** `Dist/LemmaX:LX.lemmaX_setting, LX.postProb_bad_le` · `Dist/LemmaX/Good:LX.Cv_sigma_le` · `Dist/LemmaX/Moment:LX.tau_sum` · `Dist/LemmaX/Noise:LX.Setting.nbounds` · `Dist/LemmaX/SizeTail:LX.sizeTail_det`<br>**g7** `Dist/LemmaX/Constants:LX.Setting.suppF_mem_Omega` · `Dist/LemmaX/NoiseAux:LX.Setting.exp8_le`<br>**g8** `Dist/LemmaX/Core:LX.Setting.exp8_le, LX.Setting.suppF_mem_Omega` |
| `LX.Par.C_pos` | 79 | 12 | 1 | A · branch | **g4** `Dist/LemmaX:lemmaX` · `Dist/LemmaX/Good:LX.good_notbad` |
| `LX.Par.M0_ge` | 92 | 2 | 1 | A · branch | **g4** `Dist/LemmaX:LX.lemmaX_setting, lemmaX` · `Dist/LemmaX/FarAux:LX.Setting.far_cond2` · `Dist/LemmaX/Good:LX.card_le_five` · `Dist/LemmaX/Noise:LX.noise_E4`<br>**g7** `Dist/LemmaX/NoiseAux:LX.Setting.t_ge_log`<br>**g8** `Dist/LemmaX/Core:LX.Setting.t_ge_log` |
| `LX.dt` | 96 | 1 | 1 | K | **g4** `Dist/LemmaX:LX.postProb_bad_le` · `Dist/LemmaX/Far:LX.far_det` · `Dist/LemmaX/Good:LX.card_le_five, LX.good_Qc_sub, LX.good_center, LX.good_cond, LX.good_notbad, LX.good_scale, LX.good_v` · `Dist/LemmaX/Noise:LX.NoiseCons, LX.noise_E4`<br>**g7** `Dist/LemmaX/NoiseAux2:LX.le_mn`<br>**g8** `Dist/LemmaX/Core:LX.le_mn` |
| `LX.mn` | 99 | 1 | 1 | A · branch | **g4** `Dist/LemmaX:LX.postProb_bad_le` · `Dist/LemmaX/Far:LX.far_det` · `Dist/LemmaX/Moment:LX.BF_pointwise, LX.F2ev, LX.layer_sum, LX.layer_total, LX.mid_prob` · `Dist/LemmaX/Noise:LX.NoiseCons, LX.NoiseEv, LX.noise_E3, LX.noise_E4, LX.noise_prob` · `Dist/LemmaX/SizeTail:LX.F1_prob, LX.F1ev, LX.sizeTail_det`<br>**g7** `Dist/LemmaX/Constants:LX.Setting` · `Dist/LemmaX/NoiseAux2:LX.le_mn, LX.mn_add_le, LX.mn_eq`<br>**g8** `Dist/LemmaX/Core:LX.Setting, LX.le_mn, LX.mn_add_le, LX.mn_eq` |
| `LX.Setting`<br>Fields `n0_le`, `t_lo`, `t_hi`, `two_le_p`, `p_le`, `supp_le`, `nonconst`, `mu_le`, `theta_le`, `nd` | 103 | 11 | 1 | A · branch | **g4** `Dist/LemmaX:LX.lemmaX_setting, LX.postProb_bad_le` · `Dist/LemmaX/Far:LX.far_det` · `Dist/LemmaX/FarAux:LX.Setting.far_cond1, LX.Setting.far_cond2, LX.Setting.supp_M0, LX.sum_modelPrior_Omega` · `Dist/LemmaX/Good:LX.Cv_sigma_le, LX.card_le_five, LX.good_Qc_sub, LX.good_center, LX.good_cond, LX.good_notbad, LX.good_scale, LX.good_v, LX.sy_pos_of` · `Dist/LemmaX/Moment:LX.An_le, LX.BF_nonneg, LX.BF_pointwise, LX.const_le, LX.final_bound, LX.l_bounds, LX.layer_sum, LX.layer_total, LX.lintegral_Hfun, LX.mid_prob, LX.one_add_eps3_pos, LX.rho_le, LX.tau_sum` · `Dist/LemmaX/Noise:LX.Setting.nbounds, LX.noise_E1, LX.noise_E2, LX.noise_E3, LX.noise_E4, LX.noise_consequences, LX.noise_prob` · `Dist/LemmaX/SizeAux:LX.prior_tail_le` · `Dist/LemmaX/SizeTail:LX.F1_prob, LX.sizeTail_det`<br>**g7** `Dist/LemmaX/Constants:LX.Setting.suppF_mem_Omega` · `Dist/LemmaX/NoiseAux:LX.Setting.exp8_le, LX.Setting.log_ge, LX.Setting.log_p_le, LX.Setting.nine_le, LX.Setting.t_ge, LX.Setting.t_ge_log` · `Dist/LemmaX/NoiseAux2:LX.Setting.omega_card, LX.Setting.pret_eq, LX.Setting.retained_eq, LX.Zw_nonneg, LX.le_mn, LX.mn_add_le`<br>**g8** `Dist/LemmaX/Core:LX.Setting.exp8_le, LX.Setting.log_ge, LX.Setting.log_p_le, LX.Setting.nine_le, LX.Setting.omega_card, LX.Setting.pret_eq, LX.Setting.retained_eq, LX.Setting.suppF_mem_Omega, LX.Setting.t_ge, LX.Setting.t_ge_log, LX.Zw_nonneg, LX.le_mn, LX.mn_add_le` |
| `LX.Setting.suppF_mem_Omega` | 118 | 48 | 1 | A · branch | **g4** `Dist/LemmaX:LX.postProb_bad_le` · `Dist/LemmaX/Far:LX.far_det` · `Dist/LemmaX/Moment:LX.BF_pointwise` · `Dist/LemmaX/SizeAux:LX.prior_tail_le` · `Dist/LemmaX/SizeTail:LX.sizeTail_det` |
| `LX.projSq` | 178 | 2 | 1 | K | **g4** `Dist/LemmaX/Far:LX.far_det` · `Dist/LemmaX/FarAux:LX.Qc_ge_far` · `Dist/LemmaX/Good:LX.good_Qc_sub, LX.good_center` · `Dist/LemmaX/Noise:LX.NoiseCons, LX.NoiseEv, LX.noise_E3, LX.noise_E4, LX.noise_prob`<br>**g7** `Dist/LemmaX/NoiseAux:LX.projSq_eq, LX.projSq_tail` · `Dist/LemmaX/NoiseAux2:LX.projSq_eC, LX.projSq_isEmpty`<br>**g8** `Dist/LemmaX/Core:LX.projSq_eC, LX.projSq_eq, LX.projSq_isEmpty, LX.projSq_tail` |
| `LX.Lpop` | 182 | 2 | 1 | A · branch | **g4** `Dist/LemmaX:LX.postProb_bad_le` · `Dist/LemmaX/Far:LX.far_det` · `Dist/LemmaX/FarAux:LX.Qc_ge_far` · `Dist/LemmaX/Good:LX.Lpop_nonneg, LX.good_Qc_sub, LX.good_center, LX.good_cond, LX.good_notbad, LX.good_scale, LX.good_v` · `Dist/LemmaX/Noise:LX.NoiseEv, LX.noise_E2, LX.noise_prob` |
| `LX.xk` | 186 | 1 | 1 | A · branch | **g4** `Dist/LemmaX/Far:LX.far_det` · `Dist/LemmaX/Good:LX.good_Qc_sub` · `Dist/LemmaX/Noise:LX.NoiseCons, LX.NoiseEv, LX.noise_E2, LX.noise_E4, LX.noise_prob` |
| `LX.projSq_eq` | 188 | 16 | 1 | K | **g4** `Dist/LemmaX/FarAux:LX.Qc_ge_far` · `Dist/LemmaX/Good:LX.good_Qc_sub, LX.good_center` · `Dist/LemmaX/Noise:LX.noise_E3`<br>**g7** `Dist/LemmaX/NoiseAux:LX.projSq_tail` · `Dist/LemmaX/NoiseAux2:LX.projSq_eC, LX.projSq_isEmpty`<br>**g8** `Dist/LemmaX/Core:LX.projSq_eC, LX.projSq_isEmpty, LX.projSq_tail` |
| `LX.projSq_tail` | 206 | 9 | 1 | K | **g4** `Dist/LemmaX/Noise:LX.noise_prob` |
| `LX.oneSub_apply` | 219 | 5 | 1 | A · branch | **g4** `Dist/LemmaX/Good:LX.Msmooth_mulVec_eq, LX.good_Qc_sub`<br>**g7** `Dist/LemmaX/NoiseAux:LX.oneSub_sq_le`<br>**g8** `Dist/LemmaX/Core:LX.oneSub_sq_le` |
| `LX.oneSub_sq_le` | 226 | 9 | 1 | A · branch | **g4** `Dist/LemmaX/Good:LX.Lpop_nonneg, LX.Msmooth_sq_le, LX.good_center`<br>**g7** `Dist/LemmaX/NoiseAux:LX.tail_N3`<br>**g8** `Dist/LemmaX/Core:LX.tail_N3` |
| `LX.tail_N3` | 237 | 30 | 1 | A · branch | **g4** `Dist/LemmaX/Noise:LX.noise_prob` |
| `LX.Setting.exp8_le` | 272 | 1 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.tau_sum`<br>**g7** `Dist/LemmaX/NoiseAux:LX.Setting.log_ge, LX.Setting.nine_le`<br>**g8** `Dist/LemmaX/Core:LX.Setting.log_ge, LX.Setting.nine_le` |
| `LX.Setting.nine_le` | 274 | 4 | 1 | A · branch | **g4** `Dist/LemmaX/Far:LX.far_det` · `Dist/LemmaX/Good:LX.Cv_sigma_le, LX.good_Qc_sub, LX.good_center, LX.good_cond, LX.good_notbad, LX.good_scale, LX.good_v` · `Dist/LemmaX/Moment:LX.An_le, LX.BF_nonneg, LX.BF_pointwise, LX.layer_sum, LX.lintegral_Hfun, LX.mid_prob, LX.one_add_eps3_pos, LX.rho_le, LX.tau_sum` · `Dist/LemmaX/Noise:LX.noise_E1, LX.noise_E2, LX.noise_E3, LX.noise_prob` · `Dist/LemmaX/SizeTail:LX.F1_prob, LX.sizeTail_det`<br>**g7** `Dist/LemmaX/NoiseAux:LX.Setting.log_ge, LX.Setting.log_p_le` · `Dist/LemmaX/NoiseAux2:LX.le_mn, LX.mn_add_le`<br>**g8** `Dist/LemmaX/Core:LX.Setting.log_ge, LX.Setting.log_p_le, LX.le_mn, LX.mn_add_le` |
| `LX.Setting.log_ge` | 279 | 4 | 1 | A · branch | **g4** `Dist/LemmaX/FarAux:LX.Setting.far_cond1, LX.Setting.far_cond2` · `Dist/LemmaX/Good:LX.card_le_five` · `Dist/LemmaX/Moment:LX.An_le, LX.const_le, LX.tau_sum` · `Dist/LemmaX/Noise:LX.noise_E3, LX.noise_E4, LX.noise_prob`<br>**g7** `Dist/LemmaX/NoiseAux:LX.Setting.t_ge, LX.Setting.t_ge_log` · `Dist/LemmaX/NoiseAux2:LX.le_mn, LX.mn_add_le`<br>**g8** `Dist/LemmaX/Core:LX.Setting.t_ge, LX.Setting.t_ge_log, LX.le_mn, LX.mn_add_le` |
| `LX.Setting.t_ge_log` | 284 | 4 | 1 | A · branch | **g7** `Dist/LemmaX/NoiseAux:LX.Setting.t_ge` · `Dist/LemmaX/NoiseAux2:LX.mn_add_le`<br>**g8** `Dist/LemmaX/Core:LX.Setting.t_ge, LX.mn_add_le` |
| `LX.Setting.t_ge` | 289 | 4 | 1 | A · branch | **g4** `Dist/LemmaX/Far:LX.far_det` · `Dist/LemmaX/Good:LX.Cv_sigma_le, LX.card_le_five, LX.good_Qc_sub, LX.good_cond, LX.good_notbad, LX.good_scale, LX.good_v` · `Dist/LemmaX/Moment:LX.mid_prob` · `Dist/LemmaX/Noise:LX.Setting.nbounds, LX.noise_E1, LX.noise_E2, LX.noise_E3, LX.noise_E4, LX.noise_prob` · `Dist/LemmaX/SizeTail:LX.sizeTail_det`<br>**g7** `Dist/LemmaX/NoiseAux2:LX.Zw_nonneg, LX.le_mn, LX.mn_add_le`<br>**g8** `Dist/LemmaX/Core:LX.Zw_nonneg, LX.le_mn, LX.mn_add_le` |
| `LX.Setting.log_p_le` | 294 | 5 | 1 | A · branch | **g4** `Dist/LemmaX/Far:LX.far_det` · `Dist/LemmaX/Noise:LX.noise_E4, LX.noise_prob`<br>**g7** `Dist/LemmaX/NoiseAux2:LX.mn_add_le`<br>**g8** `Dist/LemmaX/Core:LX.mn_add_le` |
| `LX.projSq_eC` | 311 | 4 | 1 | K | **g4** `Dist/LemmaX/FarAux:LX.Qc_ge_far` · `Dist/LemmaX/Good:LX.good_Qc_sub, LX.good_center` · `Dist/LemmaX/Noise:LX.noise_E3` |
| `LX.Msmooth_isEmpty` | 317 | 5 | 1 | A · branch | **g4** `Dist/LemmaX/Noise:LX.noise_E2`<br>**g7** `Dist/LemmaX/NoiseAux2:LX.Qscore_isEmpty`<br>**g8** `Dist/LemmaX/Core:LX.Qscore_isEmpty` |
| `LX.Qscore_isEmpty` | 323 | 3 | 1 | A · branch | **g4** `Dist/LemmaX/Noise:LX.noise_E2` |
| `LX.projSq_isEmpty` | 327 | 7 | 1 | A · branch | **g4** `Dist/LemmaX/Noise:LX.noise_E4` |
| `LX.Setting.retained_eq` | 338 | 5 | 1 | A · branch | **g7** `Dist/LemmaX/NoiseAux2:LX.Setting.pret_eq`<br>**g8** `Dist/LemmaX/Core:LX.Setting.pret_eq` |
| `LX.Setting.pret_eq` | 344 | 2 | 1 | A · branch | **g4** `Dist/LemmaX/Far:LX.far_det` · `Dist/LemmaX/Moment:LX.BF_pointwise`<br>**g7** `Dist/LemmaX/NoiseAux2:LX.Setting.omega_card`<br>**g8** `Dist/LemmaX/Core:LX.Setting.omega_card` |
| `LX.Setting.omega_card` | 347 | 5 | 1 | A · branch | **g4** `Dist/LemmaX/Far:LX.far_det` · `Dist/LemmaX/Good:LX.good_Qc_sub` · `Dist/LemmaX/Noise:LX.noise_E4` |
| `LX.Zw` | 356 | 2 | 1 | A · branch | **g7** `Dist/LemmaX/NoiseAux2:LX.Zw_nonneg, LX.le_mn, LX.mn_add_le, LX.mn_eq`<br>**g8** `Dist/LemmaX/Core:LX.Zw_nonneg, LX.le_mn, LX.mn_add_le, LX.mn_eq` |
| `LX.mn_eq` | 359 | 2 | 1 | A · branch | **g7** `Dist/LemmaX/NoiseAux2:LX.le_mn, LX.mn_add_le`<br>**g8** `Dist/LemmaX/Core:LX.le_mn, LX.mn_add_le` |
| `LX.Zw_nonneg` | 365 | 13 | 1 | A · branch | **g7** `Dist/LemmaX/NoiseAux2:LX.mn_add_le`<br>**g8** `Dist/LemmaX/Core:LX.mn_add_le` |
| `LX.mn_add_le` | 380 | 58 | 1 | A · branch | **g4** `Dist/LemmaX/Noise:LX.noise_E3` |
| `LX.le_mn` | 440 | 30 | 1 | A · branch | **g4** `Dist/LemmaX/Far:LX.far_det` · `Dist/LemmaX/Good:LX.good_Qc_sub` · `Dist/LemmaX/Noise:LX.noise_E4` |
| `LX.window_ineq` | 482 | 56 | 1 | A · branch | **g7** `Dist/LemmaX/DenAux:LX.den_analytic`<br>**g8** `Dist/LemmaX/Core:LX.den_analytic` |
| `LX.den_analytic` | 542 | 83 | 1 | A · branch | **g7** `Dist/LemmaX/P1:LX.lemDenRho`<br>**g8** `Dist/LemmaX/Core:LX.lemDenRho` |
| `LX.lemDenRho` | 642 | 41 | 1 | A · branch | **g4** `Dist/LemmaX/SizeTail:LX.sizeTail_det` |

### Dist/LemmaX/Defs.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `noiseData` | 23 | 2 | 1, 2 | K | **g4** `Dist/Dist1:dist1_good` · `Dist/Dist1/Noise:D1.const_y_null` · `Dist/Dist1/Pointwise:D1.dH_sq_good` · `Dist/Dist1/Prod:D1.iidLaw_eq_map, D1.noiseEquiv, D1.noiseEquiv_apply` · `Dist/LemmaX:LX.lemmaX_setting, LX.postProb_bad_le, lemmaX` · `Dist/LemmaX/Contrast:LX.ycen_noise` · `Dist/LemmaX/Far:LX.far_det` · `Dist/LemmaX/FarAux:LX.Qc_ge_far, LX.sum_Omega_card, LX.sum_modelPrior_Omega` · `Dist/LemmaX/Good:LX.good_Qc_sub, LX.good_center, LX.good_cond, LX.good_notbad, LX.good_scale, LX.good_v, LX.sy_pos_of` · `Dist/LemmaX/Moment:LX.BF_nonneg, LX.BF_pointwise, LX.F2ev, LX.mid_prob` · `Dist/LemmaX/Noise:LX.NoiseCons, LX.noise_E2, LX.noise_E3, LX.noise_E4` · `Dist/LemmaX/NoiseAux2:LX.Aof_noiseData` · `Dist/LemmaX/NumAux:LX.lintegral_num_model` · `Dist/LemmaX/P1:LX.Nm_measurable, LX.lemNum` · `Dist/LemmaX/P1Aux:LX.Qc_le_den` · `Dist/LemmaX/SizeAux:LX.prior_tail_le` · `Dist/LemmaX/SizeTail:LX.F1_prob, LX.F1ev, LX.sizeTail_det`<br>**g6** `ThmS/FD/Assembly:TS.Zi_pointwise, TS.Ziv_pointwise, TS.a_sum_Jsamp, TS.a_superset_le, TS.a_under_le, TS.signal_kappa` · `ThmS/FD/Defs:TS.Zi, TS.Ziv` · `ThmS/FD/Frame:TS.Aof_noiseData, TS.Omega_noiseData, TS.Qc_eq_sub, TS.bsc, TS.ell_pos, TS.lr, TS.lr_eq, TS.modelPrior_noiseData, TS.one_sub_postModel, TS.postProb_le_sum_lr, TS.postProb_mono, TS.postProb_union_le, TS.yc` · `ThmS/FD/Main:TS.m_ae_nonconst` · `ThmS/FD/OnGood:TS.onGood_a, TS.onGood_b, TS.onGood_c` · `ThmS/FD/SizeDen:TS.den_sign` · `ThmS/FD/SizeScale:TS.SG_imp, TS.sy_sq_eq` · `ThmS/FD/SizeTail:TS.S0_mem_Omega, TS.prior_tail_gen, TS.sizeTail_general, TS.sizeTail_msharp` · `ThmS/FD/Super:TS.fd_Qc_nonneg, TS.fd_bsc_pos, TS.fd_lr_mul, TS.fd_lr_nonneg, TS.fd_lr_self, TS.superset_ratio, TS.superset_sum_le` · `ThmS/FD/Under:TS.u_Qc_anti, TS.under_ratio_crude, TS.under_ratio_crude', TS.under_ratio_good, TS.under_ratio_signal` · `ThmS/FD/UnderMass:TS.under_mass_le` · `ThmS/Integrate:TS.PD.exceptional_noiseData_iff, TS.PD.expectation_bound, TS.PD.lintegral_le_good, TS.PD.lossExact_le_Zi, TS.PD.lossIncl_le_Ziv`<br>**g17** `ThmS/FD/Main:TS.Zi_expect, TS.Ziv_expect`<br>**g7** `Dist/LemmaX/Constants:LX.Setting.suppF_mem_Omega` · `Dist/LemmaX/NoiseAux2:LX.Setting.omega_card, LX.Setting.pret_eq, LX.Setting.retained_eq` · `Dist/LemmaX/P1:LX.lemDenRho` · `Dist/LemmaX/SizeAux:LX.card_le_capK_of_mem, LX.pret_eq_of_nonconst, LX.retained_eq_univ_of_nonconst, LX.sum_Omega_filter_card`<br>**g8** `Dist/LemmaX/Core:LX.Setting.omega_card, LX.Setting.pret_eq, LX.Setting.retained_eq, LX.Setting.suppF_mem_Omega, LX.lemDenRho` · `Dist/LemmaX/Retained:LX.card_le_capK_of_mem, LX.pret_eq_of_nonconst, LX.retained_eq_univ_of_nonconst, LX.sum_Omega_filter_card`<br>**g12** `ThmS/FD/Assembly:TS.postProb_split_msharp` · `ThmS/FD/OnGood:TS.fd_Qc_eq`<br>**g15** `ThmS/FD/OnGood:TS.Qc_eq` · `ThmS/FD/Super:TS.fd_Qc_eq`<br>**g18** `ThmS/FD/Main:TS.Z_expect` |
| `suppF` | 27 | 1 | 1, 2 | K | **g4** `Dist/LemmaX:LX.postProb_bad_le, LX.supSize_eq_card, lemmaX` · `Dist/LemmaX/Far:LX.far_det` · `Dist/LemmaX/FarAux:LX.Setting.far_cond1, LX.Setting.far_cond2, LX.Setting.supp_M0` · `Dist/LemmaX/Moment:LX.An_le, LX.BF_nonneg, LX.BF_pointwise, LX.F2ev, LX.Hfun, LX.Hfun_measurable, LX.Hfun_rpow, LX.const_le, LX.final_bound, LX.kap, LX.layer_sum, LX.layer_total, LX.lintegral_Hfun, LX.mid_prob, LX.rho_le, LX.tau_sum` · `Dist/LemmaX/Noise:LX.NoiseCons, LX.noise_E3` · `Dist/LemmaX/NoiseAux2:LX.muVec_mem` · `Dist/LemmaX/P1Aux:LX.Qc_le_den, LX.muVec_eq_theta` · `Dist/LemmaX/SizeAux:LX.prior_tail_le` · `Dist/LemmaX/SizeTail:LX.sizeTail_det`<br>**g6** `ThmS/Design:TS.PD.S0_eq_suppF` · `ThmS/FD/Assembly:TS.Zi_pointwise, TS.a_sum_Jsamp, TS.a_superset_le, TS.a_under_le, TS.signal_kappa` · `ThmS/FD/Chi:TS.NS_eq, TS.chiJ_eq` · `ThmS/FD/Defs:TS.BM, TS.FDClass, TS.Jsamp, TS.Zi` · `ThmS/FD/Frame:TS.NS, TS.VS, TS.chiJ` · `ThmS/FD/Good:TS.good_bad_le` · `ThmS/FD/GoodDefs:TS.G3, TS.G4` · `ThmS/FD/GoodG34:TS.g3_bad_le, TS.g4_bad_le` · `ThmS/FD/OnGood:TS.onGood_b, TS.onGood_c, TS.resid_eq` · `ThmS/FD/SizeDen:TS.den_sign` · `ThmS/FD/SizeTail:TS.S0_mem_Omega, TS.prior_tail_gen, TS.prior_tail_msharp, TS.sizeTail_general, TS.sizeTail_msharp` · `ThmS/FD/Super:TS.fd_projdiff_yc, TS.superset_ratio, TS.superset_sum_le, TS.ups` · `ThmS/FD/SuperExp:TS.ups_expect` · `ThmS/FD/Under:TS.signal_lower, TS.u_pd_le, TS.under_ratio_crude, TS.under_ratio_crude', TS.under_ratio_good, TS.under_ratio_signal` · `ThmS/FD/UnderMass:TS.under_mass_le`<br>**g7** `Dist/LemmaX/Constants:LX.Setting, LX.Setting.suppF_mem_Omega` · `Dist/LemmaX/P1:LX.lemDenRho`<br>**g8** `Dist/LemmaX/Core:LX.Setting, LX.Setting.suppF_mem_Omega, LX.lemDenRho`<br>**g12** `ThmS/FD/Assembly:TS.postProb_split_msharp` · `ThmS/FD/OnGood:TS.fd_proj_mu`<br>**g15** `ThmS/FD/Assembly:TS.Ziv_pointwise` · `ThmS/FD/OnGood:TS.proj_mu` · `ThmS/FD/Super:TS.fd_proj_mu` |
| `badX` | 31 | 4 | 1 | K | **g4** `Dist/Dist1:D1.not_size_of_not_badX, dist1_good` · `Dist/Dist1/Meas:D1.meas_badX, D1.meas_postProb_badX` · `Dist/Dist1/Pointwise:D1.dH_sq_good` · `Dist/LemmaX:LX.lemmaX_setting, LX.postProb_bad_le, lemmaX` · `Dist/LemmaX/Good:LX.good_cond, LX.good_notbad` |

### Dist/LemmaX/DenAux.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `LX.lintegral_ig_gauss` | 22 | 59 | 1, 2 | A · branch | **g6** `ThmS/FD/SizeDen:TS.den_win`<br>**g7** `Dist/LemmaX/DenAux:LX.den_analytic`<br>**g8** `Dist/LemmaX/Core:LX.den_analytic` |

### Dist/LemmaX/Ell.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `LX.ell_nonneg` | 18 | 9 | 1, 2 | K | **g4** `Dist/LemmaX/Moment:LX.BF_nonneg, LX.mid_det`<br>**g6** `ThmS/FD/Frame:TS.postProb_le_sum_lr, TS.postProb_mono, TS.postProb_union_le, TS.sum_ell_pos` |
| `LX.ell_ratio_eq` | 29 | 24 | 1, 2 | K | **g4** `Dist/LemmaX/Moment:LX.BF_pointwise`<br>**g6** `ThmS/FD/Frame:TS.lr_eq` |

### Dist/LemmaX/Far.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `LX.far_det` | 22 | 186 | 1 | A · branch | **g4** `Dist/LemmaX:LX.postProb_bad_le` |

### Dist/LemmaX/FarAux.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `LX.Msmooth_mulVec_one` | 18 | 9 | 1 | A · branch | **g4** `Dist/LemmaX/FarAux:LX.eC_dot_oneSub` |
| `LX.sym_dot` | 28 | 3 | 1 | A · branch | **g4** `Dist/LemmaX/FarAux:LX.Qc_ge_far, LX.eC_dot_oneSub` |
| `LX.eC_dot_oneSub` | 33 | 14 | 1 | A · branch | **g4** `Dist/LemmaX/FarAux:LX.Qc_ge_far` |
| `LX.Qc_ge_far` | 49 | 32 | 1 | A · branch | **g4** `Dist/LemmaX/Far:LX.far_det` |
| `LX.far_gap` | 84 | 28 | 1 | A · branch | **g4** `Dist/LemmaX/Far:LX.far_det` |
| `LX.log_one_add_ge` | 114 | 7 | 1 | A · branch | **g4** `Dist/LemmaX/FarAux:LX.gain_arith` |
| `LX.gain_arith` | 123 | 40 | 1 | A · branch | **g4** `Dist/LemmaX/Far:LX.far_det` |
| `LX.sum_Omega_card` | 166 | 28 | 1 | A · branch | **g4** `Dist/LemmaX/FarAux:LX.sum_modelPrior_Omega` |
| `LX.sum_modelPrior_Omega` | 196 | 16 | 1 | A · branch | **g4** `Dist/LemmaX/Far:LX.far_det` |
| `LX.far_arith` | 214 | 27 | 1 | A · branch | **g4** `Dist/LemmaX/Far:LX.far_det` |
| `LX.Setting.supp_M0` | 246 | 5 | 1 | A · branch | **g4** `Dist/LemmaX/FarAux:LX.Setting.far_cond1` |
| `LX.Setting.far_cond1` | 252 | 7 | 1 | A · branch | **g4** `Dist/LemmaX/Far:LX.far_det` |
| `LX.Setting.far_cond2` | 260 | 19 | 1 | A · branch | **g4** `Dist/LemmaX/Far:LX.far_det` |

### Dist/LemmaX/GaussDens.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `LX.stdGaussPi_eq_withDensity` | 15 | 37 | 1, 2 | K | **g4** `Dist/LemmaX/GaussDens:LX.lintegral_stdGaussPi`<br>**g2** `Cor2G/Part2/FGStepRep:Cor2G.FGS.gauss_shift_le, Cor2G.FGS.refLaw_eq` |
| `LX.prod_gaussPDF` | 53 | 21 | 1, 2 | K | **g4** `Dist/LemmaX/GaussDens:LX.lintegral_stdGaussPi`<br>**g2** `Cor2G/Part2/FGStepRep:Cor2G.FGS.gauss_shift_le, Cor2G.FGS.refLaw_eq` |
| `LX.lintegral_stdGaussPi` | 76 | 8 | 1, 2 | K | **g4** `Dist/LemmaX/NumAux:LX.lintegral_num_model` |

### Dist/LemmaX/Good.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `LX.Msmooth_mulVec_eq` | 32 | 5 | 1 | A · branch | **g4** `Dist/LemmaX/Good:LX.fit_eq` |
| `LX.Msmooth_sq_le` | 39 | 7 | 1 | A · branch | **g4** `Dist/LemmaX/Good:LX.good_center` |
| `LX.Msmooth_dot_le_proj` | 48 | 5 | 1 | A · branch | **g4** `Dist/LemmaX/Good:LX.good_Qc_sub, LX.good_center` |
| `LX.dot_sub_le` | 54 | 7 | 1 | A · branch | **g4** `Dist/LemmaX/Good:LX.dot_add_le, LX.good_center` |
| `LX.sy_nonneg'` | 68 | 1 | 1 | A · branch | **g4** `Dist/LemmaX/Good:LX.sy_pos_of` |
| `LX.sy_pos_of` | 70 | 7 | 1 | A · branch | **g4** `Dist/LemmaX/Good:LX.good_center` |
| `LX.ystd_eq` | 78 | 4 | 1 | A · branch | **g4** `Dist/LemmaX/Good:LX.fit_eq` |
| `LX.fit_eq` | 83 | 6 | 1 | A · branch | **g4** `Dist/LemmaX/Good:LX.good_center` |
| `LX.good_center` | 91 | 41 | 1 | A · branch | **g4** `Dist/LemmaX/Good:LX.good_notbad` |
| `LX.dot_M_comm` | 135 | 7 | 1 | A · branch | **g4** `Dist/LemmaX/Good:LX.Qscore_add` |
| `LX.Qscore_add` | 144 | 7 | 1 | A · branch | **g4** `Dist/LemmaX/Good:LX.good_Qc_sub` |
| `LX.sum_mulVec_centred` | 152 | 6 | 1 | A · branch | **g4** `Dist/LemmaX/Good:LX.good_Qc_sub` |
| `LX.eC_dot_centred` | 159 | 5 | 1 | A · branch | **g4** `Dist/LemmaX/Good:LX.good_Qc_sub` |
| `LX.Par.CP_pos'` | 165 | 2 | 1 | A · branch | **g4** `Dist/LemmaX/Good:LX.Par.CQ_nonneg, LX.good_notbad` |
| `LX.Par.Cx_pos'` | 168 | 2 | 1 | A · branch | **g4** `Dist/LemmaX/Good:LX.good_Qc_sub` |
| `LX.Par.CQ_nonneg` | 171 | 4 | 1 | A · branch | **g4** `Dist/LemmaX/Good:LX.Cv_ge, LX.Cv_sigma_le, LX.good_scale` |
| `LX.Lpop_nonneg` | 177 | 3 | 1 | A · branch | **g4** `Dist/LemmaX/Good:LX.good_Qc_sub` |
| `LX.good_Qc_sub` | 182 | 52 | 1 | A · branch | **g4** `Dist/LemmaX/Good:LX.good_scale` |
| `LX.good_scale` | 238 | 50 | 1 | A · branch | **g4** `Dist/LemmaX/Good:LX.good_v` |
| `LX.Cv_sigma_le` | 291 | 26 | 1 | A · branch | **g4** `Dist/LemmaX/Good:LX.good_v` |
| `LX.Cv_ge` | 318 | 5 | 1 | A · branch | **g4** `Dist/LemmaX/Good:LX.good_v` |
| `LX.good_v` | 325 | 92 | 1 | A · branch | **g4** `Dist/LemmaX/Good:LX.good_notbad` |
| `LX.dot_add_le` | 419 | 4 | 1 | A · branch | **g4** `Dist/LemmaX/Good:LX.good_notbad` |
| `LX.card_le_five` | 425 | 23 | 1 | A · branch | **g4** `Dist/LemmaX/Good:LX.good_notbad` |
| `LX.good_notbad` | 450 | 72 | 1 | A · branch | **g4** `Dist/LemmaX/Good:LX.good_cond` |
| `LX.meas_igDens'` | 523 | 7 | 1 | A · branch | **g4** `Dist/LemmaX/Good:LX.good_cond` |
| `LX.good_cond` | 534 | 79 | 1 | A · branch | **g4** `Dist/LemmaX:LX.postProb_bad_le` |

### Dist/LemmaX/ModelMass.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `LX.modelMass` | 22 | 2 | 1, 2 | K | **g4** `Dist/LemmaX:LX.modelMass_model_event, LX.modelMass_mono, LX.postProb_bad_le, LX.postProb_le_of_slices` · `Dist/LemmaX/Good:LX.good_cond` · `Dist/LemmaX/P1:LX.post_model_eq`<br>**g7** `Dist/LemmaX/CondLaw:LX.postNum_eq_sum`<br>**g8** `Dist/LemmaX/ModelMass:LX.postNum_eq_sum`<br>**g5** `ThmM/PartI:ThmM.postProb_hellinger_le_split` · `ThmM/PostP:ThmM.postProb_slice_hellinger_le` |
| `LX.postNum_eq_sum` | 25 | 2 | 1, 2 | K | **g4** `Dist/LemmaX:LX.postNum_le_univ, LX.postProb_le_of_slices` · `Dist/LemmaX/P1:LX.post_model_eq`<br>**g5** `ThmM/PartI:ThmM.postProb_hellinger_le_split` · `ThmM/PostP:ThmM.postProb_slice_hellinger_le` |

### Dist/LemmaX/Moment.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `LX.An` | 22 | 1 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.An_le, LX.F2ev, LX.final_bound, LX.mid_det, LX.mid_prob` |
| `LX.Vsum` | 25 | 3 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.F2ev, LX.Vsum_eq, LX.mid_det, LX.mid_prob` |
| `LX.F2ev` | 30 | 3 | 1 | A · branch | **g4** `Dist/LemmaX:LX.lemmaX_setting, LX.postProb_bad_le` · `Dist/LemmaX/Moment:LX.mid_prob` |
| `LX.wPrior_pow_le` | 34 | 14 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.ell_le_of_subset` |
| `LX.ell_le_of_subset` | 50 | 68 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.mid_det` |
| `LX.Vsum_eq` | 124 | 13 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.mid_det` |
| `LX.mid_det` | 142 | 125 | 1 | A · branch | **g4** `Dist/LemmaX:LX.postProb_bad_le` |
| `LX.dot2_add_le` | 271 | 7 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.lemV_upper` |
| `LX.dot2_add_ge` | 279 | 7 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.lemV_upper` |
| `LX.lemV_upper` | 289 | 59 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.BF_pointwise` |
| `LX.Dp` | 355 | 2 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.BF_pointwise, LX.Dp_psd, LX.Dp_symm, LX.Hfun, LX.Hfun_measurable, LX.Hfun_rpow, LX.dot_Dp, LX.lintegral_Hfun, LX.lintegral_exp_Dp, LX.proj_sub_Dp_psd` |
| `LX.Dp_symm` | 358 | 4 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.Dp_psd` |
| `LX.dot_Dp` | 363 | 4 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.BF_pointwise, LX.Dp_psd` |
| `LX.Dp_psd` | 368 | 9 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.lintegral_exp_Dp` |
| `LX.proj_sub_Dp_psd` | 378 | 9 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.lintegral_exp_Dp` |
| `LX.lintegral_exp_Dp` | 389 | 13 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.lintegral_Hfun` |
| `LX.McSmooth_one_vec` | 404 | 6 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.quad_eC_Mc` |
| `LX.quad_eC_Mc` | 411 | 13 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.BF_pointwise` |
| `LX.rho_le` | 427 | 22 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.BF_pointwise` |
| `LX.BF_pointwise` | 453 | 96 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.mid_prob` |
| `LX.real_rpow_add_le` | 554 | 5 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.rpow_sum_le_sum_rpow'` |
| `LX.rpow_sum_le_sum_rpow'` | 561 | 15 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.mid_prob` |
| `LX.sum_rpow_le_card_mul` | 579 | 31 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.layer_sum` |
| `LX.rpow_pow_eq` | 612 | 2 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.An_le, LX.layer_sum, LX.layer_total, LX.tau_sum` |
| `LX.prior_part` | 616 | 28 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.layer_sum` |
| `LX.lam_pos` | 645 | 2 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.l_bounds, LX.layer_sum, LX.mid_prob` |
| `LX.lam_le_one` | 648 | 3 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.layer_sum, LX.mid_prob` |
| `LX.layer_exp_identity` | 652 | 3 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.layer_sum` |
| `LX.layer_sum` | 657 | 107 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.layer_total` |
| `LX.kap` | 772 | 3 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.Hfun, LX.Hfun_measurable, LX.Hfun_rpow, LX.kap_nonneg, LX.layer_total, LX.lintegral_Hfun, LX.mid_prob` |
| `LX.kap_nonneg` | 776 | 2 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.Hfun_nonneg, LX.Hfun_rpow, LX.lintegral_Hfun, LX.mid_prob` |
| `LX.Hfun` | 780 | 4 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.Hfun_measurable, LX.Hfun_nonneg, LX.Hfun_rpow, LX.lintegral_Hfun, LX.mid_prob` |
| `LX.Hfun_nonneg` | 785 | 3 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.mid_prob` |
| `LX.one_add_eps3_pos` | 789 | 10 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.l_bounds` |
| `LX.l_bounds` | 801 | 14 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.lintegral_Hfun` |
| `LX.Hfun_rpow` | 816 | 12 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.lintegral_Hfun` |
| `LX.B_nonneg` | 830 | 1 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.lintegral_Hfun` |
| `LX.lintegral_Hfun` | 832 | 47 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.mid_prob` |
| `LX.layer_total` | 882 | 45 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.mid_prob` |
| `LX.geom_tail` | 928 | 11 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.tau_sum` |
| `LX.tau_sum` | 941 | 97 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.mid_prob` |
| `LX.An_le` | 1043 | 48 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.final_bound` |
| `LX.const_le` | 1093 | 32 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.final_bound` |
| `LX.final_bound` | 1126 | 22 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.mid_prob` |
| `LX.Hfun_measurable` | 1149 | 7 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.mid_prob` |
| `LX.sy_nonneg_M` | 1157 | 1 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.BF_nonneg` |
| `LX.BF_nonneg` | 1159 | 12 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.mid_prob` |
| `LX.mid_prob` | 1176 | 144 | 1 | A · branch | **g4** `Dist/LemmaX:LX.lemmaX_setting` |

### Dist/LemmaX/Noise.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `LX.NoiseEv`<br>Fields `N1`, `N2`, `N3` | 26 | 8 | 1 | A · branch | **g4** `Dist/LemmaX:LX.lemmaX_setting, LX.postProb_bad_le` · `Dist/LemmaX/Far:LX.far_det` · `Dist/LemmaX/Good:LX.good_Qc_sub, LX.good_center, LX.good_cond, LX.good_notbad, LX.good_scale, LX.good_v` · `Dist/LemmaX/Moment:LX.BF_nonneg, LX.BF_pointwise, LX.mid_prob` · `Dist/LemmaX/Noise:LX.noise_E1, LX.noise_E2, LX.noise_E3, LX.noise_E4, LX.noise_consequences, LX.noise_prob` · `Dist/LemmaX/SizeTail:LX.sizeTail_det` |
| `LX.noise_prob` | 38 | 114 | 1 | A · branch | **g4** `Dist/LemmaX:LX.lemmaX_setting` |
| `LX.NoiseCons`<br>Fields `E1`, `E2`, `E3`, `E4` | 162 | 10 | 1 | A · branch | **g4** `Dist/LemmaX:LX.postProb_bad_le` · `Dist/LemmaX/Far:LX.far_det` · `Dist/LemmaX/Good:LX.good_Qc_sub, LX.good_center, LX.good_cond, LX.good_notbad, LX.good_scale, LX.good_v, LX.sy_pos_of` · `Dist/LemmaX/Moment:LX.BF_nonneg, LX.BF_pointwise` · `Dist/LemmaX/Noise:LX.noise_consequences` · `Dist/LemmaX/SizeTail:LX.sizeTail_det` |
| `LX.Setting.nbounds` | 178 | 4 | 1 | A · branch | **g4** `Dist/LemmaX/Far:LX.far_det` · `Dist/LemmaX/Moment:LX.l_bounds, LX.one_add_eps3_pos` · `Dist/LemmaX/Noise:LX.noise_E2, LX.noise_E3` · `Dist/LemmaX/SizeTail:LX.sizeTail_det` |
| `LX.abs_div_sub_one_le` | 183 | 12 | 1 | A · branch | **g4** `Dist/LemmaX/Noise:LX.noise_E1` |
| `LX.noise_E1` | 196 | 7 | 1 | A · branch | **g4** `Dist/LemmaX/Noise:LX.noise_E2, LX.noise_E3, LX.noise_consequences` |
| `LX.noise_E2` | 205 | 83 | 1 | A · branch | **g4** `Dist/LemmaX/Noise:LX.noise_consequences` |
| `LX.noise_E3` | 293 | 67 | 1 | A · branch | **g4** `Dist/LemmaX/Noise:LX.noise_consequences` |
| `LX.noise_E4` | 362 | 56 | 1 | A · branch | **g4** `Dist/LemmaX/Noise:LX.noise_consequences` |
| `LX.noise_consequences` | 423 | 4 | 1 | A · branch | **g4** `Dist/LemmaX:LX.lemmaX_setting` · `Dist/LemmaX/Moment:LX.BF_nonneg, LX.BF_pointwise` |

### Dist/LemmaX/NoiseAux.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `LX.eC_dot_eq` | 22 | 11 | 1, 2 | K | **g4** `Dist/LemmaX/NoiseAux:LX.tail_N1` · `Dist/LemmaX/NumAux:LX.lintegral_num_model` |
| `LX.tail_N1` | 35 | 34 | 1, 2 | K | **g4** `Dist/LemmaX/Noise:LX.noise_prob`<br>**g6** `ThmS/FD/GoodG12:TS.g1_bad_le` · `ThmS/FD/SizeScale:TS.SG_bad_le` |
| `LX.choose_mul_exp_le` | 71 | 11 | 1, 2 | K | **g4** `Dist/LemmaX/NoiseAux:LX.sum_card_le` |
| `LX.sum_card_le` | 83 | 32 | 1, 2 | K | **g4** `Dist/LemmaX/Noise:LX.noise_prob`<br>**g6** `ThmS/FD/GoodG12:TS.union_chi_le` |

### Dist/LemmaX/NoiseAux2.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `LX.Aof_noiseData` | 19 | 2 | 1, 2 | K | **g4** `Dist/LemmaX/FarAux:LX.Qc_ge_far` · `Dist/LemmaX/Good:LX.good_Qc_sub` · `Dist/LemmaX/Noise:LX.noise_E3`<br>**g6** `ThmS/FD/SizeDen:TS.den_sign` · `ThmS/FD/SizeTail:TS.sizeTail_general` |
| `LX.ssd_pos_of_nonconst` | 23 | 12 | 1, 2 | K | **g4** `Dist/LemmaX/NoiseAux2:LX.muVec_mem` · `Dist/LemmaX/P1Aux:LX.muVec_eq_theta`<br>**g6** `ThmS/FD/Frame:TS.ell_pos, TS.lr_eq, TS.one_sub_postModel, TS.postProb_le_sum_lr, TS.postProb_mono, TS.postProb_union_le` · `ThmS/FD/Super:TS.fd_bsc_pos` · `ThmS/FD/Under:TS.u_mu_eq` |
| `LX.sum_Xstd` | 37 | 8 | 1, 2 | K | **g4** `Dist/LemmaX/NoiseAux2:LX.Aof_col_sum`<br>**g6** `ThmS/FD/Chi:TS.PT_eC` |
| `LX.colProj_one` | 47 | 12 | 1, 2 | K | **g4** `Dist/LemmaX/NoiseAux2:LX.colProj_eC` |
| `LX.colProj_eC` | 61 | 5 | 1, 2 | K | **g6** `ThmS/FD/Chi:TS.PT_eC`<br>**g7** `Dist/LemmaX/NoiseAux2:LX.projSq_eC`<br>**g8** `Dist/LemmaX/Core:LX.projSq_eC` |
| `LX.Aof_col_sum` | 68 | 2 | 1, 2 | K | **g4** `Dist/LemmaX/FarAux:LX.Qc_ge_far, LX.eC_dot_oneSub` · `Dist/LemmaX/Good:LX.good_Qc_sub, LX.good_center` · `Dist/LemmaX/Moment:LX.BF_pointwise` · `Dist/LemmaX/Noise:LX.noise_E3` · `Dist/LemmaX/NumAux:LX.lintegral_num_model` |
| `LX.muVec_sum` | 72 | 14 | 1, 2 | K | **g4** `Dist/LemmaX/FarAux:LX.eC_dot_oneSub` · `Dist/LemmaX/Good:LX.good_Qc_sub` · `Dist/LemmaX/Noise:LX.noise_E2` · `Dist/LemmaX/NumAux:LX.lintegral_num_model`<br>**g6** `ThmS/FD/SizeScale:TS.sy_sq_eq` |
| `LX.muVec_mem` | 88 | 21 | 1, 2 | K | **g4** `Dist/LemmaX/Noise:LX.noise_E3`<br>**g12** `ThmS/FD/OnGood:TS.fd_proj_mu`<br>**g15** `ThmS/FD/OnGood:TS.proj_mu` · `ThmS/FD/Super:TS.fd_proj_mu` |

### Dist/LemmaX/NumAux.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `LX.U_vec` | 26 | 8 | 1, 2 | K | **g4** `Dist/LemmaX/NumAux:LX.lintegral_num_model` |
| `LX.U_mat` | 35 | 11 | 1, 2 | K | **g4** `Dist/LemmaX/NumAux:LX.lintegral_num_model` |
| `LX.gram_contrast` | 47 | 5 | 1, 2 | K | **g4** `Dist/LemmaX/NumAux:LX.Qscore_contrast, LX.lintegral_num_model` |
| `LX.Qscore_contrast` | 53 | 9 | 1, 2 | K | **g4** `Dist/LemmaX/NumAux:LX.lintegral_num_model` |
| `LX.eC_eq_U` | 65 | 9 | 1, 2 | K | **g4** `Dist/LemmaX/NumAux:LX.lintegral_num_model` |
| `LX.measurable_mgen` | 75 | 5 | 1, 2 | K | **g4** `Dist/LemmaX/NumAux:LX.lintegral_num_model` |
| `LX.lintegral_num_model` | 82 | 66 | 1, 2 | K | **g4** `Dist/LemmaX/P1:LX.Nm_measurable, LX.lemNum` |

### Dist/LemmaX/P1.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `LX.ell` | 28 | 3 | 1, 2 | K | **g4** `Dist/LemmaX/Far:LX.far_det` · `Dist/LemmaX/Moment:LX.BF_nonneg, LX.BF_pointwise, LX.Vsum, LX.Vsum_eq, LX.ell_le_of_subset, LX.mid_det, LX.mid_prob` · `Dist/LemmaX/P1:LX.post_model_eq, LX.thmTa`<br>**g6** `ThmS/FD/Frame:TS.ell_pos, TS.ell_pos_of_mem, TS.lr, TS.postProb_le_sum_lr, TS.sum_ell_pos`<br>**g7** `Dist/LemmaX/Moment:LX.ell_nonneg, LX.ell_ratio_eq`<br>**g8** `Dist/LemmaX/Ell:LX.ell_nonneg, LX.ell_ratio_eq` |
| `LX.cmarg` | 33 | 3 | 1, 2 | K | **g4** `Dist/LemmaX/P1:LX.Nm_measurable, LX.lemNum, LX.mcB, LX.thmTa`<br>**g6** `ThmS/FD/SizeDen:TS.den_sign, TS.den_win` · `ThmS/FD/SizeTail:TS.sizeTail_general`<br>**g7** `Dist/LemmaX/P1:LX.lemDenRho`<br>**g8** `Dist/LemmaX/Core:LX.lemDenRho` |
| `LX.mcB` | 38 | 2 | 1, 2 | K | **g4** `Dist/LemmaX/P1:LX.Nm, LX.Nm_measurable, LX.lemNum, LX.thmTa` · `Dist/LemmaX/SizeTail:LX.sizeTail_det`<br>**g6** `ThmS/FD/SizeDen:TS.den_sign` · `ThmS/FD/SizeTail:TS.sizeTail_general`<br>**g7** `Dist/LemmaX/P1:LX.lemDenRho`<br>**g8** `Dist/LemmaX/Core:LX.lemDenRho` |
| `LX.Bev` | 42 | 1 | 1, 2 | K | **g4** `Dist/LemmaX/P1:LX.thmTa` · `Dist/LemmaX/SizeTail:LX.sizeTail_det`<br>**g6** `ThmS/FD/SizeScale:TS.SG_imp` |
| `LX.post_model_eq` | 48 | 56 | 1, 2 | K | **g4** `Dist/LemmaX/Far:LX.far_det` · `Dist/LemmaX/Moment:LX.mid_det` · `Dist/LemmaX/P1:LX.thmTa`<br>**g6** `ThmS/FD/Frame:TS.one_sub_postModel, TS.postProb_le_sum_lr, TS.postProb_mono, TS.postProb_union_le` |
| `LX.thmTa` | 109 | 94 | 1, 2 | K | **g4** `Dist/LemmaX/SizeTail:LX.sizeTail_det`<br>**g6** `ThmS/FD/SizeTail:TS.sizeTail_general` |
| `LX.Nm` | 209 | 2 | 1, 2 | K | **g4** `Dist/LemmaX/P1:LX.Nm_measurable, LX.lemNum` · `Dist/LemmaX/SizeTail:LX.F1_prob, LX.F1ev, LX.sizeTail_det`<br>**g6** `ThmS/FD/SizeTail:TS.sizeTail_general` |
| `LX.lemNum` | 216 | 44 | 1, 2 | K | **g4** `Dist/LemmaX/SizeTail:LX.F1_prob`<br>**g6** `ThmS/FD/SizeTail:TS.sizeTail_general` |
| `LX.Nm_measurable` | 263 | 41 | 1, 2 | A · branch | **g4** `Dist/LemmaX/SizeTail:LX.F1_prob`<br>**g6** `ThmS/FD/SizeTail:TS.sizeTail_general` |

### Dist/LemmaX/P1Aux.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `LX.twoB_Qc` | 16 | 3 | 1, 2 | K | **g4** `Dist/LemmaX/P1Aux:LX.rpow_scale` |
| `LX.rpow_scale` | 21 | 9 | 1, 2 | K | **g4** `Dist/LemmaX/P1:LX.post_model_eq` |
| `LX.card_le_pret_of_mem` | 32 | 5 | 1, 2 | K | **g4** `Dist/LemmaX/P1Aux:LX.modelPrior_pos_of_mem` |
| `LX.modelPrior_pos_of_mem` | 39 | 6 | 1, 2 | K | **g4** `Dist/LemmaX/Far:LX.far_det` · `Dist/LemmaX/Moment:LX.BF_pointwise, LX.mid_det` · `Dist/LemmaX/P1:LX.thmTa` · `Dist/LemmaX/SizeTail:LX.sizeTail_det`<br>**g6** `ThmS/FD/Frame:TS.ell_pos_of_mem` · `ThmS/FD/SizeTail:TS.sizeTail_general, TS.sizeTail_msharp` |
| `LX.muVec_eq_theta` | 47 | 21 | 1, 2 | K | **g4** `Dist/LemmaX/Moment:LX.BF_pointwise, LX.rho_le` · `Dist/LemmaX/P1Aux:LX.Qc_le_den`<br>**g6** `ThmS/FD/SizeDen:TS.den_sign` |
| `LX.Qc_le_den` | 70 | 28 | 1, 2 | A · branch | **g4** `Dist/LemmaX/Far:LX.far_det`<br>**g6** `ThmS/FD/SizeDen:TS.den_sign`<br>**g7** `Dist/LemmaX/P1:LX.lemDenRho`<br>**g8** `Dist/LemmaX/Core:LX.lemDenRho` |

### Dist/LemmaX/Retained.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `LX.retained_eq_univ_of_nonconst` | 18 | 6 | 1, 2 | K | **g4** `Dist/LemmaX/FarAux:LX.sum_Omega_card`<br>**g6** `ThmS/FD/SizeTail:TS.S0_mem_Omega`<br>**g7** `Dist/LemmaX/SizeAux:LX.pret_eq_of_nonconst, LX.sum_Omega_filter_card`<br>**g8** `Dist/LemmaX/Retained:LX.pret_eq_of_nonconst, LX.sum_Omega_filter_card` |
| `LX.pret_eq_of_nonconst` | 25 | 3 | 1, 2 | K | **g4** `Dist/LemmaX/FarAux:LX.sum_Omega_card, LX.sum_modelPrior_Omega` · `Dist/LemmaX/SizeAux:LX.prior_tail_le`<br>**g6** `ThmS/FD/Frame:TS.modelPrior_noiseData` · `ThmS/FD/SizeTail:TS.S0_mem_Omega, TS.prior_tail_gen`<br>**g7** `Dist/LemmaX/SizeAux:LX.card_le_capK_of_mem, LX.sum_Omega_filter_card`<br>**g8** `Dist/LemmaX/Retained:LX.card_le_capK_of_mem, LX.sum_Omega_filter_card` |
| `LX.card_le_capK_of_mem` | 29 | 8 | 1, 2 | A · branch | **g4** `Dist/LemmaX/SizeTail:LX.sizeTail_det`<br>**g6** `ThmS/FD/SizeTail:TS.prior_tail_msharp` |
| `LX.sum_Omega_filter_card` | 39 | 30 | 1, 2 | K | **g4** `Dist/LemmaX/SizeAux:LX.prior_tail_le`<br>**g6** `ThmS/FD/SizeTail:TS.prior_tail_gen` |

### Dist/LemmaX/SizeAux.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `LX.prior_tail_le` | 23 | 44 | 1 | A · branch | **g4** `Dist/LemmaX/SizeTail:LX.sizeTail_det` |
| `LX.DS_le_pow` | 69 | 3 | 1 | A · branch | **g4** `Dist/LemmaX/Far:LX.far_det` · `Dist/LemmaX/SizeTail:LX.sizeTail_det` |
| `LX.lam_bound` | 75 | 28 | 1 | A · branch | **g4** `Dist/LemmaX/SizeTail:LX.sizeTail_det` |
| `LX.tail_arith` | 108 | 78 | 1 | A · branch | **g4** `Dist/LemmaX/SizeTail:LX.sizeTail_det` |

### Dist/LemmaX/SizeTail.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `LX.F1ev` | 23 | 4 | 1 | A · branch | **g4** `Dist/LemmaX:LX.lemmaX_setting, LX.postProb_bad_le` · `Dist/LemmaX/SizeTail:LX.F1_prob, LX.sizeTail_det` |
| `LX.F1_prob` | 30 | 42 | 1 | A · branch | **g4** `Dist/LemmaX:LX.lemmaX_setting` |
| `LX.sizeTail_det` | 75 | 147 | 1 | A · branch | **g4** `Dist/LemmaX:LX.postProb_bad_le` |

### LinAlg/Proj.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `colProj_colSub_trace` | 180 | 4 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.lintegral_exp_Dp` |

### LinAlg/SpectralCore.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `Hmat` | 34 | 1 | 1, 2 | K | **g4** `Dist/LemmaX/CondLaw:LX.gauss_tail_generic, LX.quad_H_ge, LX.slabG_mul_likG_eq` · `Dist/LemmaX/NumAux:LX.Qscore_contrast, LX.lintegral_num_model` · `LinAlg/SpectralCore:Dfac, Hmat_inv_eq, J_eq_Qscore_add, K_one_eq, Msmooth, Qscore, posDef_Hmat, slabMean` · `LinAlg/SpectralDet:Dfac_eq_prod, det_Hmat_eq` · `Posterior/ClosedForm:lem_slab_lintegral`<br>**g2** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.Hmat_quad, Cor2G.P1PostResid.chi_weight, Cor2G.P1PostResid.qF`<br>**g10** `LinAlg/SpectralCore:Msmooth_eq_resolvent` · `LinAlg/SpectralDet:Dfac_empty`<br>**g5** `ThmM/PostP:ThmM.Hmat_mulVec_slabMean, ThmM.KS_det_ne_zero, ThmM.KS_mulVec_div, ThmM.quad_Hmat_ge, ThmM.theta_lintegral_le` |
| `Dfac` | 37 | 1 | 1, 2 | K | **g4** `Design/B2:DG, DG_of_Edes, ND, NDAvg` · `Design/BR:DesConclusions` · `Dist/LemmaX/ContrastMarg:LX.inner_gen, LX.mgen` · `Dist/LemmaX/Moment:LX.BF_pointwise, LX.kap, LX.layer_sum, LX.layer_total` · `Dist/LemmaX/NumAux:LX.lintegral_num_model` · `LinAlg/SpectralDet:Dfac_eq_DW, Dfac_eq_prod, Dfac_ge_of_subset, Dfac_le_of_subset, Dfac_le_pow_card, Dfac_ratio_ge, Dfac_ratio_ge', Dfac_ratio_ge_lambdaMin, Dfac_ratio_le, Dset_insert_ge, Dset_insert_le, one_le_Dfac` · `Posterior/ClosedForm:DS, lem_slab_lintegral`<br>**g6** `ThmS/FD/Frame:TS.lr_eq` · `ThmS/FD/SizeDen:TS.den_sign` · `ThmS/FD/SizeTail:TS.sizeTail_general, TS.sizeTail_msharp` · `ThmS/FD/Super:TS.superset_ratio` · `ThmS/FD/Under:TS.u_pd_le`<br>**g2** `Cor2G/DetFacts:D2_det_ratio_ge, D2_det_ratio_le, DS_eq_Dfac_colSub` · `Cor2G/Part1/DistInst:Cor2G.P1Inst.DdF` · `Cor2G/Part1/Tools:Cor2G.lemE3_ii_consequences`<br>**g10** `LinAlg/SpectralDet:Dfac_empty, Dfac_ge_one_sub` |
| `Qscore` | 40 | 2 | 1, 2 | K | **g4** `Dist/LemmaX/CondLaw:LX.gauss_tail_generic, LX.slabG_mul_likG_eq` · `Dist/LemmaX/Contrast:LX.Qc_eq_Qscore, LX.Qscore_smul` · `Dist/LemmaX/ContrastMarg:LX.inner_gen, LX.mgen` · `Dist/LemmaX/Good:LX.Qscore_add, LX.good_Qc_sub, LX.good_center` · `Dist/LemmaX/NumAux:LX.Qscore_contrast, LX.lintegral_num_model, LX.measurable_mgen` · `Dist/LemmaX/P1Aux:LX.Qc_le_den` · `LinAlg/SpectralCore:J_eq_Qscore_add, Qscore_antitone_cols, Qscore_eq_J_at_min, Qscore_eq_QcScore_one, Qscore_eq_dot, Qscore_ge_proj, Qscore_le_J, Qscore_nonneg` · `Posterior/ClosedForm:QS, lem_slab_lintegral`<br>**g2** `Cor2G/DetFacts:D10, QS_eq_Qscore_colSub` · `Cor2G/Part1/DistInst:Cor2G.P1Inst.QF` · `Cor2G/Part1/PostResid:Cor2G.P1PostResid.Qscore_smul, Cor2G.P1PostResid.chi_weight` · `Cor2G/Part1/SelResid:Cor2G.P1SelResid.Qscore_smul`<br>**g10** `LinAlg/SpectralCore:Qscore_ge_norm`<br>**g7** `Dist/LemmaX/NoiseAux:LX.Lpop, LX.oneSub_sq_le, LX.tail_N3` · `Dist/LemmaX/NoiseAux2:LX.Qscore_isEmpty`<br>**g8** `Dist/LemmaX/Core:LX.Lpop, LX.Qscore_isEmpty, LX.oneSub_sq_le, LX.tail_N3`<br>**g12** `ThmS/FD/OnGood:TS.fd_Qc_eq`<br>**g15** `ThmS/FD/OnGood:TS.Qc_eq` · `ThmS/FD/Super:TS.fd_Qc_eq` |
| `Msmooth` | 44 | 1 | 1, 2 | K | **g4** `Dist/LemmaX/Far:LX.far_det` · `Dist/LemmaX/FarAux:LX.Msmooth_mulVec_one, LX.Qc_ge_far, LX.eC_dot_oneSub` · `Dist/LemmaX/Good:LX.Msmooth_dot_le_proj, LX.Msmooth_mulVec_eq, LX.Msmooth_sq_le, LX.Qscore_add, LX.dot_M_comm, LX.fit_eq, LX.good_Qc_sub, LX.good_center` · `Dist/LemmaX/Noise:LX.NoiseEv, LX.noise_prob` · `LinAlg/SpectralCore:McSmooth_one, Msmooth_ge_proj_of_gram, Msmooth_ge_proj_of_lambdaMin, Msmooth_le_proj, Msmooth_le_scaled_proj, Msmooth_posSemidef, Msmooth_symm, Qscore_eq_dot, one_sub_Msmooth_le_of_gram, one_sub_Msmooth_le_of_lambdaMin`<br>**g6** `ThmS/FD/Frame:TS.tS` · `ThmS/FD/Super:TS.fd_M_ge, TS.fd_M_le, TS.fd_tdiff` · `ThmS/FD/Under:TS.under_ratio_good`<br>**g2** `Cor2G/DetFacts:D10, D1_lower, D1_lower_loewner, D1_lower_of_gram, D1_upper, D1_upper_loewner, D5_lower, D5_upper, D5_upper_of_gram` · `Cor2G/Part1/DistInst:Cor2G.P1Inst.Msmooth_emptyCols, Cor2G.P1Inst.eMeF` · `Cor2G/Part1/SelInst:Cor2G.P1SelInst.D1Q_of, Cor2G.P1SelInst.D5_of`<br>**g10** `LinAlg/SpectralCore:Msmooth_eq_resolvent, Msmooth_mono_cols, one_sub_Msmooth_ge_inv, one_sub_Msmooth_ge_one_sub_proj`<br>**g7** `Dist/LemmaX/NoiseAux:LX.oneSub_apply, LX.oneSub_sq_le, LX.tail_N3` · `Dist/LemmaX/NoiseAux2:LX.Msmooth_isEmpty`<br>**g8** `Dist/LemmaX/Core:LX.Msmooth_isEmpty, LX.oneSub_apply, LX.oneSub_sq_le, LX.tail_N3` |
| `penaltyC` | 47 | 1 | 1, 2 | A · shared | **g4** `LinAlg/SpectralCore:Hmat_inv_eq, Jc, Jc_eq, Jc_eq_QcScore_add, K_one_eq, McMin, McSmooth, posDef_K, posDef_penaltyC`<br>**g10** `LinAlg/SpectralCore:McSmooth_eq_ridge` |
| `McSmooth` | 50 | 2 | 1, 2 | A · shared | **g4** `Dist/LemmaX/Moment:LX.Dp, LX.McSmooth_one_vec, LX.proj_sub_Dp_psd, LX.quad_eC_Mc` · `LinAlg/SpectralCore:McSmooth_le_proj, McSmooth_le_scaled_proj, McSmooth_one, McSmooth_posSemidef, McSmooth_symm, QcScore, dot_McSmooth, dot_McSmooth_le, dot_McSmooth_nonneg`<br>**g10** `LinAlg/SpectralCore:McSmooth_anti_c, McSmooth_eigenvalues, McSmooth_eq_ridge, McSmooth_mono_cols, McSmooth_mono_submatrix, one_sub_McSmooth_ge` |
| `QcScore` | 54 | 2 | 1, 2 | A · shared | **g4** `Dist/LemmaX/Moment:LX.BF_pointwise, LX.dot_Dp, LX.lemV_upper` · `LinAlg/SpectralCore:Jc_eq_QcScore_add, QcScore_antitone_cols, QcScore_eq_Jc_min, QcScore_ge_proj, QcScore_ge_scaled, QcScore_le_Jc, QcScore_le_split, QcScore_le_submatrix, QcScore_mono_c, QcScore_nonneg, Qscore_eq_QcScore_one, dot_McSmooth, one_sub_Msmooth_le_of_gram` |
| `Jc` | 58 | 2 | 1, 2 | A · shared | **g4** `Dist/LemmaX/Moment:LX.lemV_upper` · `LinAlg/SpectralCore:Jc_eq, Jc_eq_QcScore_add, Jc_nonneg, Jc_pad, QcScore_eq_Jc_min, QcScore_le_Jc` |
| `Jc_eq` | 61 | 5 | 1, 2 | A · shared | **g4** `Dist/LemmaX/Moment:LX.lemV_upper` · `LinAlg/SpectralCore:J_eq_Qscore_add, Jc_nonneg, Jc_pad, QcScore_ge_scaled, QcScore_le_split, QcScore_mono_c, Qscore_eq_J_at_min, Qscore_le_J` |
| `posDef_penaltyC` | 67 | 4 | 1, 2 | A · shared | **g4** `LinAlg/SpectralCore:posDef_K` |
| `posDef_K` | 72 | 3 | 1, 2 | A · shared | **g4** `LinAlg/SpectralCore:Jc_eq_QcScore_add, McSmooth_symm, QcScore_eq_Jc_min, QcScore_le_Jc, dot_McSmooth_nonneg` |
| `posDef_Hmat` | 76 | 5 | 1, 2 | K | **g4** `Dist/LemmaX/CondLaw:LX.gauss_tail_generic` · `Dist/LemmaX/ContrastMarg:LX.inner_gen` · `LinAlg/SpectralCore:Hmat_inv_eq` · `Posterior/ClosedForm:DS_pos, lem_slab_lintegral`<br>**g2** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.chi_weight`<br>**g10** `LinAlg/SpectralCore:Msmooth_eq_resolvent`<br>**g5** `ThmM/PostP:ThmM.Hmat_mulVec_slabMean, ThmM.KS_det_ne_zero, ThmM.theta_lintegral_le` |
| `Jc_nonneg` | 82 | 10 | 1, 2 | A · shared | **g4** `LinAlg/SpectralCore:QcScore_nonneg` |
| `McMin` | 103 | 2 | 1, 2 | A · shared | **g4** `Dist/LemmaX/Moment:LX.lemV_upper` · `LinAlg/SpectralCore:Jc_eq_QcScore_add, McMin_one, QcScore_eq_Jc_min, QcScore_ge_scaled, QcScore_mono_c` |
| `QcScore_eq_Jc_min` | 107 | 3 | 1, 2 | A · shared | **g4** `Dist/LemmaX/Moment:LX.lemV_upper` · `LinAlg/SpectralCore:QcScore_ge_scaled, QcScore_le_submatrix, QcScore_mono_c, QcScore_nonneg, Qscore_eq_J_at_min` |
| `QcScore_le_Jc` | 112 | 3 | 1, 2 | A · shared | **g4** `Dist/LemmaX/Moment:LX.lemV_upper` · `LinAlg/SpectralCore:QcScore_le_split, QcScore_le_submatrix, QcScore_mono_c, Qscore_le_J` |
| `QcScore_nonneg` | 117 | 3 | 1, 2 | A · shared | **g4** `LinAlg/SpectralCore:Qscore_nonneg` |
| `Jc_eq_QcScore_add` | 122 | 4 | 1, 2 | K | **g4** `LinAlg/SpectralCore:J_eq_Qscore_add` |
| `K_one_eq` | 127 | 7 | 1, 2 | K | **g4** `LinAlg/SpectralCore:Hmat_inv_eq, J_eq_Qscore_add` |
| `Hmat_inv_eq` | 135 | 9 | 1, 2 | K | **g4** `LinAlg/SpectralCore:McMin_one, McSmooth_one` |
| `McSmooth_one` | 146 | 3 | 1, 2 | A · shared | **g4** `LinAlg/SpectralCore:Msmooth_ge_proj_of_gram, Msmooth_le_proj, Msmooth_le_scaled_proj, Msmooth_posSemidef, Msmooth_symm, Qscore_eq_QcScore_one, one_sub_Msmooth_le_of_gram`<br>**g2** `Cor2G/DetFacts:D1_upper` · `Cor2G/Part1/DistInst:Cor2G.P1Inst.eMeF_nonneg`<br>**g10** `LinAlg/SpectralCore:Msmooth_mono_cols, one_sub_Msmooth_ge_inv` |
| `Qscore_eq_dot` | 151 | 4 | 1, 2 | K | **g4** `Dist/LemmaX/FarAux:LX.Qc_ge_far` · `Dist/LemmaX/Good:LX.Msmooth_sq_le, LX.Qscore_add, LX.good_Qc_sub` · `LinAlg/SpectralCore:Qscore_eq_QcScore_one`<br>**g6** `ThmS/FD/Frame:TS.Qc_eq_sub` · `ThmS/FD/OnGood:TS.onGood_c`<br>**g2** `Cor2G/DetFacts:D10` · `Cor2G/Part1/SelInst:Cor2G.P1SelInst.D1Q_of, Cor2G.P1SelInst.D5_of` · `Cor2G/Part1/SelResid:Cor2G.P1SelResid.Qscore_smul`<br>**g7** `Dist/LemmaX/NoiseAux2:LX.Qscore_isEmpty`<br>**g8** `Dist/LemmaX/Core:LX.Qscore_isEmpty`<br>**g5** `ThmM/ScoreF1:ThmM.lemma_F1_iii` |
| `Qscore_eq_QcScore_one` | 156 | 3 | 1, 2 | A · shared | **g4** `Dist/LemmaX/Moment:LX.BF_pointwise` · `LinAlg/SpectralCore:J_eq_Qscore_add, Qscore_antitone_cols, Qscore_eq_J_at_min, Qscore_ge_proj, Qscore_le_J, Qscore_nonneg`<br>**g10** `LinAlg/SpectralCore:Qscore_ge_norm` |
| `slabMean` | 161 | 2 | 1, 2 | K | **g4** `Dist/LemmaX/CondLaw:LX.cond_theta, LX.gauss_tail_generic, LX.slabG_mul_likG_eq` · `Dist/LemmaX/Good:LX.Msmooth_mulVec_eq, LX.fit_eq, LX.good_center, LX.good_cond, LX.good_notbad` · `LinAlg/SpectralCore:J_eq_Qscore_add, McMin_one, Qscore_eq_J_at_min` · `Posterior/ClosedForm:lem_slab_lintegral`<br>**g2** `Cor2G/Part1/DistInst:Cor2G.P1Inst.QF_decomp, Cor2G.P1Inst.penQ, Cor2G.P1Inst.rV` · `Cor2G/Part1/PostResid:Cor2G.P1PostResid.chi_weight, Cor2G.P1PostResid.mstd, Cor2G.P1PostResid.slabMean_smul`<br>**g7** `Dist/LemmaX/Good:LX.slabMean_smul` · `Dist/LemmaX/NoiseAux:LX.oneSub_apply, LX.oneSub_sq_le`<br>**g8** `Dist/LemmaX/Core:LX.oneSub_apply, LX.oneSub_sq_le`<br>**g5** `ThmM/PostP:ThmM.Hmat_mulVec_slabMean, ThmM.KS_mulVec_betaBar, ThmM.betaBar, ThmM.betaBar_eq_betaOrig, ThmM.delta_sq_le, ThmM.draw_hell_sq_le, ThmM.postProb_slice_hellinger_le, ThmM.theta_lintegral_le` |
| `McMin_one` | 164 | 3 | 1, 2 | K | **g4** `LinAlg/SpectralCore:J_eq_Qscore_add, Qscore_eq_J_at_min` |
| `Qscore_eq_J_at_min` | 170 | 6 | 1 | K | **g2** `Cor2G/Part1/DistInst:Cor2G.P1Inst.QF_decomp`<br>**g7** `Dist/LemmaX/NoiseAux:LX.oneSub_sq_le`<br>**g8** `Dist/LemmaX/Core:LX.oneSub_sq_le` |
| `Qscore_le_J` | 179 | 6 | 1, 2 | K | **g4** `Dist/LemmaX/P1Aux:LX.Qc_le_den`<br>**g6** `ThmS/FD/OnGood:TS.onGood_c`<br>**g2** `Cor2G/Part1/DistInst:Cor2G.P1Inst.D4F` · `Cor2G/Part1/SelInst:Cor2G.P1SelInst.D1Q_of` · `Cor2G/Part1/SelResid:Cor2G.P1SelResid.selResid_at` |
| `Qscore_nonneg` | 187 | 2 | 1, 2 | K | **g4** `Dist/LemmaX/ContrastMarg:LX.inner_gen` · `Posterior/ClosedForm:QS_nonneg`<br>**g6** `ThmS/FD/Super:TS.fd_Qc_nonneg`<br>**g2** `Cor2G/Part1/DistInst:Cor2G.P1Inst.QF_nonneg` |
| `J_eq_Qscore_add` | 191 | 9 | 1, 2 | K | **g4** `Dist/LemmaX/CondLaw:LX.slabG_mul_likG_eq` · `Posterior/ClosedForm:lem_slab_lintegral`<br>**g2** `Cor2G/Part1/PostResid:Cor2G.P1PostResid.chi_weight` |
| `McSmooth_symm` | 210 | 3 | 1, 2 | A · shared | **g4** `Dist/LemmaX/Moment:LX.Dp_symm, LX.quad_eC_Mc` · `LinAlg/SpectralCore:McSmooth_le_proj, McSmooth_le_scaled_proj, McSmooth_posSemidef, Msmooth_symm`<br>**g10** `LinAlg/SpectralCore:McSmooth_anti_c, McSmooth_mono_submatrix, one_sub_McSmooth_ge` |
| `Msmooth_symm` | 214 | 2 | 1, 2 | K | **g4** `Dist/LemmaX/FarAux:LX.Qc_ge_far, LX.eC_dot_oneSub` · `Dist/LemmaX/Good:LX.dot_M_comm` · `LinAlg/SpectralCore:Msmooth_ge_proj_of_gram, one_sub_Msmooth_le_of_gram`<br>**g10** `LinAlg/SpectralCore:one_sub_Msmooth_ge_inv` |
| `dot_McSmooth_nonneg` | 217 | 3 | 1 | A · shared | **g4** `LinAlg/SpectralCore:McSmooth_posSemidef`<br>**g2** `Cor2G/Part1/DistInst:Cor2G.P1Inst.eMeF_nonneg`<br>**g10** `LinAlg/SpectralCore:McSmooth_eigenvalues` |
| `dot_McSmooth` | 221 | 3 | 1, 2 | A · shared | **g4** `Dist/LemmaX/Moment:LX.dot_Dp` · `LinAlg/SpectralCore:Msmooth_ge_proj_of_gram, dot_McSmooth_le`<br>**g10** `LinAlg/SpectralCore:McSmooth_anti_c, McSmooth_mono_submatrix` |
| `real_aux` (private) | 225 | 9 | 1, 2 | A · shared | **g4** `LinAlg/SpectralCore:QcScore_ge_scaled` |
| `QcScore_ge_scaled` | 237 | 21 | 1, 2 | A · shared | **g4** `LinAlg/SpectralCore:QcScore_ge_proj, dot_McSmooth_le`<br>**g10** `LinAlg/SpectralCore:Qscore_ge_norm` |
| `QcScore_ge_proj` | 260 | 8 | 1, 2 | A · shared | **g4** `LinAlg/SpectralCore:Qscore_ge_proj` |
| `dot_McSmooth_le` | 270 | 10 | 1, 2 | A · shared | **g4** `LinAlg/SpectralCore:McSmooth_le_proj, McSmooth_le_scaled_proj`<br>**g2** `Cor2G/DetFacts:D1_upper`<br>**g10** `LinAlg/SpectralCore:McSmooth_eigenvalues, one_sub_McSmooth_ge, one_sub_Msmooth_ge_inv` |
| `McSmooth_posSemidef` | 282 | 5 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.proj_sub_Dp_psd` · `LinAlg/SpectralCore:Msmooth_posSemidef` |
| `McSmooth_le_scaled_proj` | 289 | 5 | 2 | A · shared | **g4** `LinAlg/SpectralCore:Msmooth_le_scaled_proj` |
| `McSmooth_le_proj` | 295 | 8 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.proj_sub_Dp_psd` · `LinAlg/SpectralCore:Msmooth_le_proj` |
| `Msmooth_posSemidef` | 307 | 2 | 1 | K | **g4** `Dist/LemmaX/Good:LX.good_Qc_sub` |
| `Msmooth_le_scaled_proj` | 311 | 3 | 2 | K | **g6** `ThmS/FD/Super:TS.fd_M_le`<br>**g2** `Cor2G/DetFacts:D1_upper_loewner` |
| `Msmooth_le_proj` | 316 | 3 | 1 | K | **g4** `Dist/LemmaX/Good:LX.Msmooth_dot_le_proj`<br>**g10** `LinAlg/SpectralCore:one_sub_Msmooth_ge_one_sub_proj` |
| `Qscore_ge_proj` | 321 | 3 | 1, 2 | K | **g4** `Dist/LemmaX/FarAux:LX.Qc_ge_far` · `Dist/LemmaX/Noise:LX.noise_E3`<br>**g6** `ThmS/FD/OnGood:TS.onGood_b`<br>**g2** `Cor2G/Part1/DistInst:Cor2G.P1Inst.QF_sup`<br>**g5** `ThmM/ScoreF1:ThmM.lemma_F1_iii` |
| `Jc_pad` | 335 | 4 | 1, 2 | A · shared | **g4** `LinAlg/SpectralCore:QcScore_le_submatrix` |
| `QcScore_le_submatrix` | 342 | 5 | 1, 2 | A · shared | **g4** `LinAlg/SpectralCore:QcScore_antitone_cols`<br>**g10** `LinAlg/SpectralCore:McSmooth_mono_submatrix` |
| `QcScore_mono_c` | 349 | 11 | 1 | A · branch | **g4** `Dist/LemmaX/Moment:LX.Dp_psd`<br>**g10** `LinAlg/SpectralCore:McSmooth_anti_c` |
| `inclSub` | 368 | 1 | 1, 2 | K | **g4** `Dist/LemmaX/Moment:LX.BF_pointwise` · `LinAlg/SpectralCore:colSub_eq_submatrix, inclSub_injective`<br>**g2** `Cor2G/DetFacts:colSub_mulVec_eq_pad, proj_nested_pyth` · `Cor2G/Part1/SelResid:Cor2G.P1SelResid.D6_of` · `Cor2G/Part1/Tools:Cor2G.condRows_eq, Cor2G.corr_mulVec_condRows, Cor2G.corr_mulVec_uCond_zero, Cor2G.lemPR, Cor2G.prMt_stack_col, Cor2G.stackBlock, Cor2G.stackBlock_left, Cor2G.stackBlock_right, Cor2G.stackBlock_whitened`<br>**g5** `ThmM/PartI:ThmM.gram_quad_of_univ` · `ThmM/ScoreF1:ThmM.gram_rayleigh, ThmM.rssRaw_antitone, ThmM.rssRaw_sub_le_proj_Zmat` |
| `inclSub_injective` | 370 | 2 | 1, 2 | K | **g4** `Dist/LemmaX/Moment:LX.BF_pointwise` · `LinAlg/SpectralCore:QcScore_antitone_cols`<br>**g2** `Cor2G/DetFacts:colSub_mulVec_eq_pad` · `Cor2G/Part1/SelResid:Cor2G.P1SelResid.D6_of` · `Cor2G/Part1/Tools:Cor2G.condRows_eq, Cor2G.corr_mulVec_condRows, Cor2G.eval_stack_left, Cor2G.lemPR, Cor2G.prMt_stack_col, Cor2G.stackBlock_whitened`<br>**g10** `LinAlg/SpectralCore:McSmooth_mono_cols`<br>**g5** `ThmM/PartI:ThmM.gram_quad_of_univ` · `ThmM/ScoreF1:ThmM.gram_rayleigh, ThmM.rssRaw_antitone, ThmM.rssRaw_sub_le_proj_Zmat` |
| `colSub_eq_submatrix` | 373 | 2 | 1, 2 | K | **g4** `Dist/LemmaX/Moment:LX.BF_pointwise` · `LinAlg/SpectralCore:QcScore_antitone_cols`<br>**g10** `LinAlg/SpectralCore:McSmooth_mono_cols` |
| `QcScore_antitone_cols` | 378 | 4 | 1, 2 | A · shared | **g4** `Dist/LemmaX/Moment:LX.Dp_psd` · `LinAlg/SpectralCore:Qscore_antitone_cols` |
| `Qscore_antitone_cols` | 384 | 4 | 1, 2 | K | **g4** `Dist/LemmaX/Moment:LX.BF_pointwise, LX.ell_le_of_subset`<br>**g6** `ThmS/FD/Under:TS.u_Qc_anti`<br>**g2** `Cor2G/DetFacts:QS_antitone` · `Cor2G/Part1/DistInst:Cor2G.P1Inst.QF_mono` |
| `split_arith` (private) | 397 | 7 | 2 | K | **g4** `LinAlg/SpectralCore:QcScore_le_split` |
| `QcScore_le_split` | 407 | 41 | 2 | K | **g4** `LinAlg/SpectralCore:Msmooth_ge_proj_of_gram, one_sub_Msmooth_le_of_gram` |
| `isHermitian_gram` | 449 | 3 | 1, 2 | K | **g4** `LinAlg/SpectralCore:Msmooth_ge_proj_of_lambdaMin, one_sub_Msmooth_le_of_lambdaMin` · `LinAlg/SpectralDet:Dfac_eq_prod, Dfac_le_pow_card, eig_gram_nonneg, gapSupp_of_lambdaMin`<br>**g6** `ThmS/FD/OnGood:TS.lambdaMin_sub`<br>**g2** `Cor2G/DetFacts:D10, D1_lower` · `Cor2G/Part1/SelResid:Cor2G.P1SelResid.D6_of`<br>**g14** `Design/B2:gram_floor`<br>**g12** `Design/B2:gram_floor_one`<br>**g15** `ThmS/Design:TS.PD.gram_floor_one`<br>**g5** `ThmM/PartI:ThmM.gram_quad_of_univ` · `ThmM/PostP:ThmM.gram_quad_of_le_lambdaMin` · `ThmM/ScoreF1:ThmM.gram_rayleigh, ThmM.lemma_F1_i, ThmM.lemma_F1_ii_lower` |
| `c1_arith` (private) | 453 | 8 | 2 | K | **g4** `LinAlg/SpectralCore:Msmooth_ge_proj_of_gram` |
| `Msmooth_ge_proj_of_gram` | 464 | 27 | 2 | K | **g4** `LinAlg/SpectralCore:Msmooth_ge_proj_of_lambdaMin`<br>**g2** `Cor2G/DetFacts:D1_lower_of_gram` |
| `one_sub_Msmooth_le_of_gram` | 494 | 26 | 2 | K | **g4** `LinAlg/SpectralCore:one_sub_Msmooth_le_of_lambdaMin`<br>**g5** `ThmM/ScoreF1:ThmM.lemma_F1_iii` |
| `Msmooth_ge_proj_of_lambdaMin` | 522 | 4 | 2 | K | **g6** `ThmS/FD/Super:TS.fd_M_ge`<br>**g2** `Cor2G/DetFacts:D1_lower_loewner` |
| `one_sub_Msmooth_le_of_lambdaMin` | 528 | 5 | 2 | K | **g6** `ThmS/FD/OnGood:TS.onGood_c` |

### Probability/ChiSquare.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `ChiSqMgf.integrable` | 182 | 7 | 1, 2 | A · branch | **g4** `Probability/ChiSquare:ChiSqMgf.toLe, laurentMassart_lower, laurentMassart_upper` · `Probability/Gaussian:chiSqMgfLe_of_le_proj`<br>**g6** `ThmS/FD/Chi:TS.chi_upper` |
| `GammaMgf` | 287 | 2 | 1 | A · branch | **g4** `Probability/ChiSquare:GammaMgf.integrable, gamma_lower, gamma_upper`<br>**g10** `Probability/ChiSquare:GammaMgf.of_map` |
| `mgf_gammaMeasure` | 291 | 33 | 1 | A · branch | **g4** `Probability/ChiSquare:gammaMeasure_lower, gammaMeasure_upper`<br>**g10** `Probability/ChiSquare:GammaMgf.of_map` |
| `GammaMgf.integrable` | 325 | 7 | 1 | A · branch | **g4** `Probability/ChiSquare:gamma_lower, gamma_upper` |
| `gamma_mgf_bound_right` | 333 | 10 | 1 | A · branch | **g4** `Probability/ChiSquare:gamma_upper` |
| `gamma_mgf_bound_left` | 344 | 13 | 1 | A · branch | **g4** `Probability/ChiSquare:gamma_lower` |
| `gamma_upper` | 361 | 8 | 1 | A · branch | **g4** `Probability/ChiSquare:gammaMeasure_upper` |
| `gamma_lower` | 371 | 7 | 1 | A · branch | **g4** `Probability/ChiSquare:gammaMeasure_lower` |
| `gammaMeasure_upper` | 380 | 4 | 1 | A · branch | **g4** `Dist/LemmaX/CondLaw:LX.igMeasure_tail` |
| `gammaMeasure_lower` | 386 | 4 | 1 | A · branch | **g4** `Dist/LemmaX/CondLaw:LX.igMeasure_tail` |

### ThmD/Proof.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `thm_th_dist_window` | 45 | 209 | 1 | C | **g4** `ThmD/Proof:thm_th_dist, thm_th_dist_window_density`<br>**g1** `Cor2/Proof:Cor2.cor_many_dist_window_uncond` |
| `thm_th_dist` | 269 | 28 | 1 | C | **g4** `ThmD/Proof:thm_th_dist_density`<br>**g1** `Cor2/Proof:Cor2.cor_many_dist_uncond` |
| `thm_th_dist_window_density` | 310 | 17 | import | C | No direct source caller found. |
| `thm_th_dist_density` | 330 | 15 | import | C | **g2** `Cor2G/RefAndTransfer:exists_isThm1DistConst` |

### ThmS/Design.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `TS.PD.S0_eq_suppF` | 31 | 4 | 2 | K | **g6** `ThmS/Design:TS.PD.design_step` · `ThmS/Integrate:TS.PD.lossExact_le_Zi` |
| `TS.PD.log_le_sqrt_self` | 37 | 12 | 2 | K | **g6** `ThmS/Design:TS.PD.design_step` · `ThmS/Integrate:TS.PD.exists_onset_rN` |
| `TS.PD.card_union_le_qwin` | 51 | 28 | 2 | K | **g6** `ThmS/Design:TS.PD.design_step` |
| `TS.PD.window_of_le` | 81 | 10 | 2 | K | **g6** `ThmS/Design:TS.PD.design_step` |
| `TS.PD.Agood` | 93 | 2 | 2 | K | **g6** `ThmS/Design:TS.PD.design_step` · `ThmS/Integrate:TS.PD.expectation_bound` |
| `TS.PD.design_step` | 97 | 118 | 2 | R | **g6** `ThmS/Integrate:TS.PD.expectation_bound` |

### ThmS/FD/Assembly.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `TS.signal_kappa` | 26 | 44 | 2 | A · branch | **g6** `ThmS/FD/Assembly:TS.a_under_le` |
| `TS.underTerm` | 72 | 4 | 2 | R | **g6** `ThmS/FD/Assembly:TS.Zi_pointwise, TS.Ziv_pointwise, TS.a_sum_Jsamp, TS.a_underTerm_nonneg, TS.a_under_le` · `ThmS/FD/Main:TS.m_H_expect, TS.m_H_measurable`<br>**g17** `ThmS/FD/Main:TS.Zi_expect, TS.Ziv_expect`<br>**g18** `ThmS/FD/Main:TS.Z_expect` |
| `TS.a_underTerm_nonneg` | 78 | 7 | 2 | R | **g6** `ThmS/FD/Assembly:TS.Zi_pointwise, TS.Ziv_pointwise, TS.a_sum_Jsamp`<br>**g17** `ThmS/FD/Main:TS.Zi_expect, TS.Ziv_expect`<br>**g18** `ThmS/FD/Main:TS.Z_expect` |
| `TS.a_under_le` | 88 | 38 | 2 | R | **g6** `ThmS/FD/Assembly:TS.Zi_pointwise, TS.a_sum_Jsamp` |
| `TS.a_sum_Jsamp` | 128 | 33 | 2 | A · branch | **g6** `ThmS/FD/Assembly:TS.Ziv_pointwise` |
| `TS.a_superset_le` | 163 | 33 | 2 | R | **g6** `ThmS/FD/Assembly:TS.Zi_pointwise` |
| `TS.postProb_split_msharp` | 200 | 23 | 2 | A · branch | **g12** `ThmS/FD/Assembly:TS.Zi_pointwise, TS.Ziv_pointwise` |
| `TS.Ziv_pointwise` | 226 | 19 | 2 | R | **g17** `ThmS/FD/Main:TS.Ziv_expect`<br>**g18** `ThmS/FD/Main:TS.thmFD` |
| `TS.Zi_pointwise` | 248 | 36 | 2 | R | **g17** `ThmS/FD/Main:TS.Zi_expect`<br>**g18** `ThmS/FD/Main:TS.thmFD` |

### ThmS/FD/Chi.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `TS.quad_eq_dot_proj` | 30 | 8 | 2 | K | **g6** `ThmS/FD/Chi:TS.chi_trunc, TS.sq_proj_eq` |
| `TS.log_three_le` | 40 | 10 | 2 | K | **g6** `ThmS/FD/Chi:TS.chi_upper` |
| `TS.chi_upper` | 53 | 18 | 2 | K | **g6** `ThmS/FD/GoodG12:TS.union_chi_le` · `ThmS/FD/GoodG34:TS.g4_bad_le` |
| `TS.chi_trunc` | 74 | 55 | 2 | K | **g6** `ThmS/FD/SuperExp:TS.ups_expect`<br>**Pod 1 sketch** L42, 173 |
| `TS.colSub_mulVec_apply` | 137 | 4 | 2 | K | **g6** `ThmS/FD/Chi:TS.colSub_mulVec_split, TS.colSub_mulVec_subset` · `ThmS/FD/Under:TS.u_colSub_mulVec` |
| `TS.extZ` | 143 | 1 | 2 | K | **g6** `ThmS/FD/Chi:TS.colSub_mulVec_extZ, TS.colSub_mulVec_split, TS.colSub_mulVec_subset, TS.projDiff_trace` · `ThmS/FD/Under:TS.signal_lower, TS.u_colSub_mulVec` |
| `TS.colSub_mulVec_extZ` | 145 | 3 | 2 | K | **g6** `ThmS/FD/Chi:TS.colSub_mulVec_split, TS.colSub_mulVec_subset` · `ThmS/FD/Under:TS.u_colSub_mulVec` |
| `TS.colSub_mulVec_subset` | 150 | 8 | 2 | K | **g6** `ThmS/FD/Chi:TS.colProj_mul_of_subset` |
| `TS.colSub_mulVec_split` | 160 | 7 | 2 | K | **g6** `ThmS/FD/Chi:TS.projDiff_trace` |
| `TS.colProj_mul_of_subset` | 169 | 7 | 2 | K | **g6** `ThmS/FD/Chi:TS.colProj_mul_of_subset', TS.projDiff_idem`<br>**g12** `ThmS/FD/OnGood:TS.PT_PT_of_subset` |
| `TS.colProj_mul_of_subset'` | 178 | 4 | 2 | K | **g6** `ThmS/FD/Chi:TS.projDiff_idem, TS.projDiff_trace` |
| `TS.projDiff_isHermitian` | 184 | 3 | 2 | K | **g6** `ThmS/FD/Chi:TS.NS_eq, TS.chiJ_eq` · `ThmS/FD/GoodG34:TS.g3_bad_le, TS.g4_bad_le` · `ThmS/FD/Super:TS.fd_projdiff_sq` · `ThmS/FD/SuperExp:TS.ups_expect` |
| `TS.projDiff_idem` | 189 | 6 | 2 | K | **g6** `ThmS/FD/Chi:TS.NS_eq, TS.chiJ_eq, TS.projDiff_trace` · `ThmS/FD/GoodG34:TS.g3_bad_le, TS.g4_bad_le` · `ThmS/FD/Super:TS.fd_projdiff_sq` · `ThmS/FD/SuperExp:TS.ups_expect` |
| `TS.projDiff_trace` | 197 | 33 | 2 | K | **g6** `ThmS/FD/GoodG34:TS.g3_bad_le, TS.g4_bad_le` · `ThmS/FD/SuperExp:TS.ups_expect` |
| `TS.sq_proj_eq` | 234 | 4 | 2 | K | **g6** `ThmS/FD/Chi:TS.NS_eq, TS.chiJ_eq, TS.sqPT_eq` · `ThmS/FD/Super:TS.fd_projdiff_sq` |
| `TS.PT_eC` | 240 | 5 | 2 | K | **g6** `ThmS/FD/Chi:TS.NS_eq, TS.chiJ_eq, TS.sqPT_eq` |
| `TS.chiJ_eq` | 247 | 5 | 2 | K | **g6** `ThmS/FD/GoodG34:TS.g3_bad_le` · `ThmS/FD/SuperExp:TS.ups_expect` |
| `TS.NS_eq` | 254 | 5 | 2 | K | **g6** `ThmS/FD/GoodG34:TS.g4_bad_le` |
| `TS.sqPT_eq` | 261 | 4 | 2 | K | **g6** `ThmS/FD/GoodG12:TS.g2_bad_le` |

### ThmS/FD/Defs.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `TS.gramT` | 34 | 2 | 2 | K | **g6** `ThmS/FD/Defs:TS.FDClass` · `ThmS/FD/OnGood:TS.lambdaMin_sub` · `ThmS/FD/SizeDen:TS.den_sign` · `ThmS/FD/SizeTail:TS.sizeTail_general, TS.sizeTail_msharp` · `ThmS/FD/Super:TS.fd_M_ge, TS.fd_tdiff, TS.superset_ratio` · `ThmS/FD/Under:TS.under_ratio_good` |
| `TS.Lstar` | 38 | 1 | 2 | K | **g6** `ThmS/Consts:TS.Lstar_le_c0sel` · `ThmS/FD/Assembly:TS.signal_kappa` · `ThmS/FD/Frame:TS.FDHyp, TS.NCond` · `ThmS/FD/Main:TS.exists_n0FD, TS.thmFD` · `ThmS/FD/Threshold:TS.m_Lstar_pos, TS.m_ev_NCond, TS.m_ev_sig` · `ThmS/Integrate:TS.PD.expectation_bound` · `ThmS/Proof:thm_th_select`<br>**g17** `ThmS/FD/Main:TS.Zi_expect, TS.Ziv_expect` |
| `TS.msharp` | 41 | 1 | 2 | A · branch | **g6** `ThmS/Design:TS.PD.design_step` · `ThmS/FD/Assembly:TS.Zi_pointwise, TS.Ziv_pointwise, TS.a_sum_Jsamp, TS.a_superset_le, TS.a_under_le, TS.signal_kappa` · `ThmS/FD/Defs:TS.FDClass` · `ThmS/FD/Frame:TS.msharp_add_le` · `ThmS/FD/GoodDefs:TS.G2, TS.G3, TS.G4` · `ThmS/FD/GoodG12:TS.g2_bad_le` · `ThmS/FD/OnGood:TS.onGood_b, TS.onGood_c` · `ThmS/FD/SizeTail:TS.prior_tail_msharp, TS.sizeTail_msharp` · `ThmS/FD/Super:TS.superset_ratio, TS.superset_sum_le, TS.ups` · `ThmS/FD/SuperExp:TS.ups_expect` · `ThmS/FD/Under:TS.under_ratio_good, TS.under_ratio_signal` · `ThmS/FD/UnderMass:TS.under_mass_le`<br>**g17** `ThmS/FD/Main:TS.Zi_expect, TS.Ziv_expect`<br>**g12** `ThmS/FD/Assembly:TS.postProb_split_msharp`<br>**g18** `ThmS/FD/Main:TS.Z_expect` |
| `TS.FDClass`<br>Fields `nonconst`, `card_S0`, `S0_le_K`, `energy`, `floor_lam`, `floor_w` | 46 | 9 | 2 | R | **g6** `ThmS/Design:TS.PD.design_step` · `ThmS/FD/Assembly:TS.a_sum_Jsamp, TS.a_superset_le` · `ThmS/FD/Frame:TS.FDHyp` · `ThmS/FD/Main:TS.m_bad_le, TS.thmFD` · `ThmS/FD/SizeTail:TS.sizeTail_msharp` · `ThmS/FD/Super:TS.superset_ratio` · `ThmS/FD/Under:TS.signal_lower, TS.under_ratio_good, TS.under_ratio_signal` · `ThmS/FD/UnderMass:TS.under_mass_le` · `ThmS/Integrate:TS.PD.FDConclusion, TS.PD.expectation_bound`<br>**g15** `ThmS/FD/Assembly:TS.Zi_pointwise, TS.Ziv_pointwise` · `ThmS/FD/OnGood:TS.onGood_a, TS.onGood_b, TS.onGood_c` |
| `TS.Jsamp` | 60 | 2 | 2 | A · branch | **g6** `ThmS/Design:TS.PD.design_step` · `ThmS/FD/Assembly:TS.Zi_pointwise, TS.Ziv_pointwise, TS.a_sum_Jsamp, TS.a_under_le, TS.signal_kappa` · `ThmS/FD/Defs:TS.Ziv` · `ThmS/Integrate:TS.PD.lossIncl_le_Ziv` |
| `TS.BM` | 64 | 2 | 2 | A · branch | **g6** `ThmS/Design:TS.PD.design_step` · `ThmS/FD/Assembly:TS.Zi_pointwise` · `ThmS/FD/Main:TS.thmFD` · `ThmS/Integrate:TS.PD.FDConclusion, TS.PD.expectation_bound`<br>**g17** `ThmS/FD/Main:TS.Zi_expect` |
| `TS.Ziv` | 68 | 3 | 2 | R | **g6** `ThmS/FD/Assembly:TS.Ziv_pointwise` · `ThmS/FD/Main:TS.thmFD` · `ThmS/Integrate:TS.PD.FDConclusion, TS.PD.expectation_bound, TS.PD.lossIncl_le_Ziv`<br>**g17** `ThmS/FD/Main:TS.Ziv_expect` |
| `TS.Zi` | 73 | 3 | 2 | K | **g6** `ThmS/FD/Assembly:TS.Zi_pointwise` · `ThmS/FD/Main:TS.thmFD` · `ThmS/Integrate:TS.PD.FDConclusion, TS.PD.expectation_bound, TS.PD.lossExact_le_Zi`<br>**g17** `ThmS/FD/Main:TS.Zi_expect` |

### ThmS/FD/Frame.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `TS.sq` | 46 | 1 | 2 | K | **g6** `ThmS/FD/Chi:TS.sqPT_eq, TS.sq_proj_eq` · `ThmS/FD/Frame:TS.DeltaS, TS.En, TS.NS, TS.Qc_eq_sub, TS.VS, TS.chiJ` · `ThmS/FD/GoodDefs:TS.G1, TS.G2, TS.measurableSet_good` · `ThmS/FD/GoodG12:TS.g1_bad_le` · `ThmS/FD/OnGood:TS.g1_bounds, TS.onGood_En, TS.onGood_a, TS.onGood_b, TS.onGood_c, TS.onGood_d, TS.pyth_sub, TS.resid_le, TS.sq_add_le` · `ThmS/FD/SizeDen:TS.den_sign` · `ThmS/FD/SizeScale:TS.SG, TS.SG_imp, TS.sy_sq_eq` · `ThmS/FD/Super:TS.fd_chiJ_continuous, TS.fd_projdiff_sq, TS.fd_quad_le, TS.fd_tdiff, TS.superset_ratio` · `ThmS/FD/Under:TS.signal_lower, TS.u_sq_add_ge, TS.under_ratio_good`<br>**g12** `ThmS/FD/OnGood:TS.fd_sq_nonneg`<br>**g15** `ThmS/FD/OnGood:TS.sq_nn` · `ThmS/FD/Super:TS.fd_sq_nonneg` |
| `TS.XT` | 49 | 1 | 2 | K | **g6** `ThmS/FD/Chi:TS.PT_eC` · `ThmS/FD/Frame:TS.Aof_noiseData, TS.PT, TS.lr_eq, TS.tS` · `ThmS/FD/GoodG12:TS.g2_bad_le` · `ThmS/FD/OnGood:TS.PT_PT_of_subset, TS.PT_empty_mulVec, TS.onGood_b, TS.onGood_c, TS.pyth_sub, TS.resid_le` · `ThmS/FD/SizeDen:TS.Aof_DX_eq, TS.den_sign` · `ThmS/FD/SizeTail:TS.sizeTail_general, TS.sizeTail_msharp` · `ThmS/FD/Super:TS.fd_M_ge, TS.fd_M_le, TS.fd_quad_le, TS.fd_tdiff, TS.superset_ratio` · `ThmS/FD/Under:TS.signal_lower, TS.u_pd_le, TS.under_ratio_good`<br>**g12** `ThmS/FD/OnGood:TS.fd_Qc_eq, TS.fd_proj_mu`<br>**g15** `ThmS/FD/OnGood:TS.Qc_eq, TS.proj_mu` · `ThmS/FD/Super:TS.fd_Qc_eq, TS.fd_proj_mu` |
| `TS.PT` | 52 | 1 | 2 | K | **g6** `ThmS/FD/Chi:TS.NS_eq, TS.PT_eC, TS.chiJ_eq, TS.sqPT_eq` · `ThmS/FD/Frame:TS.DeltaS, TS.NS, TS.VS, TS.chiJ` · `ThmS/FD/GoodDefs:TS.G2` · `ThmS/FD/GoodG12:TS.g2_bad_le` · `ThmS/FD/GoodG34:TS.g3_bad_le, TS.g4_bad_le` · `ThmS/FD/OnGood:TS.PT_PT_of_subset, TS.PT_empty_mulVec, TS.onGood_b, TS.onGood_c, TS.pyth_sub, TS.resid_eq, TS.resid_le` · `ThmS/FD/Super:TS.fd_M_ge, TS.fd_M_le, TS.fd_projdiff_sq, TS.fd_projdiff_yc, TS.fd_quad_le, TS.fd_tdiff, TS.superset_ratio` · `ThmS/FD/Under:TS.signal_lower, TS.under_ratio_good, TS.under_ratio_signal`<br>**g12** `ThmS/FD/OnGood:TS.fd_proj_mu`<br>**g15** `ThmS/FD/OnGood:TS.proj_mu` · `ThmS/FD/Super:TS.fd_proj_mu` |
| `TS.yc` | 55 | 1 | 2 | K | **g6** `ThmS/FD/Frame:TS.En, TS.Qc_eq_sub, TS.VS, TS.tS, TS.yc_eq` · `ThmS/FD/OnGood:TS.onGood_En, TS.onGood_a, TS.onGood_b, TS.onGood_c, TS.onGood_d, TS.resid_eq` · `ThmS/FD/Super:TS.fd_projdiff_yc, TS.superset_ratio` · `ThmS/FD/Under:TS.under_ratio_good, TS.under_ratio_signal`<br>**g12** `ThmS/FD/OnGood:TS.fd_Qc_eq, TS.fd_yc_add`<br>**g15** `ThmS/FD/OnGood:TS.Qc_eq, TS.yc_add` · `ThmS/FD/Super:TS.fd_Qc_eq, TS.fd_yc_add` |
| `TS.bsc` | 58 | 1 | 2 | K | **g6** `ThmS/FD/Frame:TS.En, TS.lr_eq` · `ThmS/FD/OnGood:TS.onGood_En, TS.onGood_a, TS.onGood_c` · `ThmS/FD/Super:TS.fd_bsc_pos, TS.superset_ratio` · `ThmS/FD/Under:TS.under_ratio_crude, TS.under_ratio_good` |
| `TS.tS` | 61 | 2 | 2 | K | **g6** `ThmS/FD/Frame:TS.Qc_eq_sub` · `ThmS/FD/Super:TS.superset_ratio` · `ThmS/FD/Under:TS.under_ratio_good` |
| `TS.lr` | 65 | 2 | 2 | K | **g6** `ThmS/FD/Assembly:TS.Zi_pointwise, TS.a_sum_Jsamp, TS.a_superset_le, TS.a_under_le, TS.signal_kappa` · `ThmS/FD/Frame:TS.lr_eq, TS.postProb_le_sum_lr` · `ThmS/FD/Super:TS.fd_lr_mul, TS.fd_lr_nonneg, TS.fd_lr_self, TS.superset_ratio, TS.superset_sum_le` · `ThmS/FD/Under:TS.under_ratio_crude, TS.under_ratio_crude', TS.under_ratio_good, TS.under_ratio_signal` · `ThmS/FD/UnderMass:TS.under_mass_le`<br>**g12** `ThmS/FD/Assembly:TS.postProb_split_msharp` |
| `TS.chiJ` | 69 | 2 | 2 | K | **g6** `ThmS/FD/Chi:TS.chiJ_eq` · `ThmS/FD/GoodDefs:TS.G3, TS.measurableSet_good` · `ThmS/FD/Super:TS.fd_chiJ_continuous, TS.fd_trunc_measurable, TS.superset_ratio, TS.superset_sum_le, TS.ups, TS.ups_nonneg` · `ThmS/FD/SuperExp:TS.ups_expect` |
| `TS.NS` | 73 | 2 | 2 | K | **g6** `ThmS/FD/Chi:TS.NS_eq` · `ThmS/FD/GoodDefs:TS.G4, TS.measurableSet_good` · `ThmS/FD/Under:TS.under_ratio_signal` |
| `TS.VS` | 77 | 2 | 2 | K | **g6** `ThmS/FD/OnGood:TS.onGood_c` · `ThmS/FD/Under:TS.under_ratio_good, TS.under_ratio_signal` |
| `TS.DeltaS` | 81 | 2 | 2 | K | **g6** `ThmS/FD/Assembly:TS.signal_kappa` · `ThmS/FD/Under:TS.signal_lower, TS.under_ratio_signal` |
| `TS.En` | 85 | 2 | 2 | A · branch | **g6** `ThmS/FD/OnGood:TS.onGood_En, TS.onGood_c` · `ThmS/FD/Under:TS.under_ratio_good` |
| `TS.CAF` | 91 | 1 | 2 | A · branch | **g6** `ThmS/FD/Frame:TS.cqF, TS.deltaN, TS.epsN, TS.qN, TS.tauJ` · `ThmS/FD/GoodDefs:TS.G2` · `ThmS/FD/GoodG12:TS.chi_thr_le, TS.g2_bad_le` · `ThmS/FD/OnGood:TS.CAF_pos, TS.N_one_sub_delta, TS.onGood_En, TS.onGood_b` · `ThmS/FD/Super:TS.fd_upsN_ge_one` · `ThmS/FD/SuperExp:TS.qN_le_rN, TS.ups_expect` · `ThmS/FD/Threshold:TS.m_CA_pos, TS.m_eps_le, TS.m_ev_delta, TS.m_ev_eps, TS.m_ev_q` |
| `TS.tauJ` | 94 | 1 | 2 | R | **g6** `ThmS/FD/GoodDefs:TS.G3` · `ThmS/FD/GoodG34:TS.g3_bad_le` · `ThmS/FD/Super:TS.superset_sum_le, TS.ups, TS.ups_nonneg` · `ThmS/FD/SuperExp:TS.ups_expect` |
| `TS.CmF` | 97 | 1 | 2 | A · branch | **g6** `ThmS/FD/Frame:TS.deltaN, TS.msharp_add_le` · `ThmS/FD/OnGood:TS.CmF_nonneg, TS.N_one_sub_delta, TS.onGood_En, TS.onGood_b` · `ThmS/FD/Super:TS.fd_upsN_ge_one` · `ThmS/FD/Threshold:TS.m_Cm_pos, TS.m_eps_le, TS.m_ev_delta, TS.m_ev_eps` |
| `TS.etaN` | 100 | 1 | 2 | A · branch | **g6** `ThmS/FD/OnGood:TS.onGood_d` · `ThmS/FD/Super:TS.fd_M_ge, TS.fd_tdiff, TS.superset_ratio` · `ThmS/FD/Under:TS.under_ratio_good` |
| `TS.deltaN` | 103 | 2 | 2 | R | **g6** `ThmS/FD/Frame:TS.NCond, TS.upsN` · `ThmS/FD/OnGood:TS.N_one_sub_delta, TS.onGood_En, TS.onGood_b, TS.onGood_d` · `ThmS/FD/Super:TS.fd_upsN_ge_one, TS.superset_ratio` · `ThmS/FD/Threshold:TS.m_eps_le, TS.m_ev_delta` · `ThmS/FD/Under:TS.under_ratio_good` |
| `TS.delta2N` | 107 | 2 | 2 | A · branch | **g6** `ThmS/FD/Frame:TS.NCond` · `ThmS/FD/OnGood:TS.onGood_En` · `ThmS/FD/Threshold:TS.m_ev_delta2` · `ThmS/FD/Under:TS.under_ratio_good` |
| `TS.rhoN` | 111 | 1 | 2 | A · branch | **g6** `ThmS/FD/Assembly:TS.a_superset_le, TS.a_under_le, TS.signal_kappa` · `ThmS/FD/Frame:TS.NCond` · `ThmS/FD/OnGood:TS.onGood_d` · `ThmS/FD/Super:TS.superset_ratio, TS.superset_sum_le` · `ThmS/FD/Threshold:TS.m_ev_rho` · `ThmS/FD/Under:TS.under_ratio_good, TS.under_ratio_signal` · `ThmS/FD/UnderMass:TS.under_mass_le` |
| `TS.upsN` | 114 | 2 | 2 | R | **g6** `ThmS/FD/Frame:TS.epsN` · `ThmS/FD/Super:TS.fd_upsN_ge_one, TS.superset_ratio, TS.superset_sum_le` · `ThmS/FD/Threshold:TS.m_eps_le` |
| `TS.epsN` | 118 | 1 | 2 | R | **g6** `ThmS/FD/Frame:TS.NCond, TS.qN` · `ThmS/FD/Super:TS.fd_upsN_ge_one, TS.superset_sum_le, TS.ups` · `ThmS/FD/SuperExp:TS.ups_expect` · `ThmS/FD/Threshold:TS.m_eps_le, TS.m_ev_eps, TS.m_ev_q` |
| `TS.qN` | 121 | 3 | 2 | R | **g6** `ThmS/FD/Frame:TS.NCond` · `ThmS/FD/Main:TS.m_H_expect` · `ThmS/FD/SuperExp:TS.qN_le_rN, TS.ups_expect` · `ThmS/FD/Threshold:TS.m_ev_q` · `ThmS/FD/UnderMass:TS.under_tail_expect` |
| `TS.cqF` | 126 | 1 | 2 | K | **g6** `ThmS/FD/Main:TS.KH, TS.m_H_expect, TS.m_KH_nonneg, TS.m_cq_nonneg` · `ThmS/FD/SuperExp:TS.qN_le_rN` · `ThmS/FD/UnderMass:TS.under_tail_expect` |
| `TS.NCond`<br>Fields `n16`, `logN`, `sqrtLog`, `delta`, `floor1`, `delta2`, `rho`, `eps`, `q`, `sig`, `prior` | 132 | 12 | 2 | R | **g6** `ThmS/FD/Assembly:TS.a_sum_Jsamp, TS.a_superset_le, TS.a_under_le, TS.signal_kappa` · `ThmS/FD/Frame:TS.FDHyp` · `ThmS/FD/Main:TS.exists_n0FD, TS.m_H_expect, TS.m_bad_le` · `ThmS/FD/OnGood:TS.n_ge` · `ThmS/FD/Super:TS.fd_upsN_ge_one, TS.superset_ratio` · `ThmS/FD/SuperExp:TS.qN_le_rN` · `ThmS/FD/Threshold:TS.m_ev_NCond` · `ThmS/FD/Under:TS.u_pd_exp, TS.under_ratio_good, TS.under_ratio_signal` · `ThmS/FD/UnderMass:TS.u_C_le, TS.under_mass_le, TS.under_tail_expect`<br>**g17** `ThmS/FD/Main:TS.Zi_expect, TS.Ziv_expect`<br>**g15** `ThmS/FD/Assembly:TS.Zi_pointwise, TS.Ziv_pointwise` · `ThmS/FD/OnGood:TS.onGood_a, TS.onGood_b, TS.onGood_c, TS.onGood_d` |
| `TS.FDHyp`<br>Fields `hs0`, `hA`, `hM`, `hφ0`, `hφ1`, `hg0`, `hc`, `nc`, `hp`, `hpA`, `cl` | 149 | 12 | 2 | R | **g6** `ThmS/FD/Assembly:TS.Zi_pointwise, TS.Ziv_pointwise, TS.a_sum_Jsamp, TS.a_superset_le, TS.a_under_le, TS.signal_kappa` · `ThmS/FD/Main:TS.m_H_expect, TS.m_bad_le, TS.thmFD` · `ThmS/FD/OnGood:TS.g1_bounds, TS.n_ge, TS.onGood_En, TS.onGood_a, TS.onGood_b, TS.onGood_c, TS.onGood_d` · `ThmS/FD/Super:TS.superset_ratio, TS.superset_sum_le` · `ThmS/FD/SuperExp:TS.ups_expect` · `ThmS/FD/Under:TS.u_pd_exp, TS.under_ratio_good, TS.under_ratio_signal` · `ThmS/FD/UnderMass:TS.u_C_le, TS.under_mass_le, TS.under_tail_expect`<br>**g17** `ThmS/FD/Main:TS.Zi_expect, TS.Ziv_expect`<br>**g12** `ThmS/FD/Assembly:TS.postProb_split_msharp`<br>**g18** `ThmS/FD/Main:TS.Z_expect` |
| `TS.Aof_noiseData` | 165 | 3 | 2 | K | **g12** `ThmS/FD/OnGood:TS.fd_Qc_eq`<br>**g15** `ThmS/FD/OnGood:TS.Qc_eq` · `ThmS/FD/Super:TS.fd_Qc_eq` |
| `TS.Omega_noiseData` | 170 | 4 | 2 | K | **g6** `ThmS/FD/Frame:TS.postProb_le_sum_lr, TS.postProb_mono` |
| `TS.msharp_add_le` | 176 | 55 | 2 | A · branch | **g6** `ThmS/FD/OnGood:TS.onGood_b` |
| `TS.yc_eq` | 233 | 3 | 2 | K | **g12** `ThmS/FD/OnGood:TS.fd_yc_add`<br>**g15** `ThmS/FD/OnGood:TS.yc_add` · `ThmS/FD/Super:TS.fd_yc_add` |
| `TS.Qc_eq_sub` | 238 | 5 | 2 | K | **g6** `ThmS/FD/Super:TS.superset_ratio` · `ThmS/FD/Under:TS.under_ratio_good` |
| `TS.twob_add_Qc_pos` | 245 | 7 | 2 | K | **g6** `ThmS/FD/Frame:TS.ell_pos, TS.ell_pos_of_mem, TS.lr_eq` |
| `TS.ell_pos_of_mem` | 254 | 7 | 2 | K | **g6** `ThmS/FD/Frame:TS.postProb_le_sum_lr, TS.sum_ell_pos` |
| `TS.sum_ell_pos` | 263 | 4 | 2 | K | **g6** `ThmS/FD/Frame:TS.one_sub_postModel` |
| `TS.modelPrior_noiseData` | 269 | 4 | 2 | K | **g6** `ThmS/FD/Frame:TS.ell_pos, TS.lr_eq` |
| `TS.wPrior_card_pos` | 274 | 5 | 2 | K | **g6** `ThmS/FD/Frame:TS.ell_pos, TS.lr_eq` |
| `TS.lr_eq` | 282 | 14 | 2 | K | **g6** `ThmS/FD/Super:TS.superset_ratio` · `ThmS/FD/Under:TS.under_ratio_crude, TS.under_ratio_good` |
| `TS.ell_pos` | 298 | 11 | 2 | K | **g6** `ThmS/FD/Super:TS.fd_lr_mul, TS.fd_lr_nonneg, TS.fd_lr_self` |
| `TS.postProb_le_sum_lr` | 311 | 19 | 2 | K | **g12** `ThmS/FD/Assembly:TS.postProb_split_msharp`<br>**g15** `ThmS/FD/Assembly:TS.Zi_pointwise, TS.Ziv_pointwise` |
| `TS.one_sub_postModel` | 332 | 12 | 2 | K | **g6** `ThmS/FD/Assembly:TS.Zi_pointwise` |
| `TS.postProb_mono` | 346 | 15 | 2 | K | **g12** `ThmS/FD/Assembly:TS.postProb_split_msharp`<br>**g15** `ThmS/FD/Assembly:TS.Zi_pointwise, TS.Ziv_pointwise` |
| `TS.postProb_union_le` | 363 | 12 | 2 | K | **g12** `ThmS/FD/Assembly:TS.postProb_split_msharp`<br>**g15** `ThmS/FD/Assembly:TS.Zi_pointwise, TS.Ziv_pointwise` |

### ThmS/FD/Good.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `TS.good_bad_le` | 21 | 34 | 2 | R | **g6** `ThmS/FD/Main:TS.m_bad_le` |

### ThmS/FD/GoodDefs.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `TS.G1` | 25 | 2 | 2 | K | **g6** `ThmS/FD/Good:TS.good_bad_le` · `ThmS/FD/GoodDefs:TS.Good, TS.measurableSet_good` · `ThmS/FD/GoodG12:TS.g1_bad_le` · `ThmS/FD/OnGood:TS.g1_bounds, TS.onGood_a` |
| `TS.G2` | 29 | 3 | 2 | R | **g6** `ThmS/FD/Good:TS.good_bad_le` · `ThmS/FD/GoodDefs:TS.Good, TS.measurableSet_good` · `ThmS/FD/GoodG12:TS.g2_bad_le` |
| `TS.G3` | 34 | 3 | 2 | A · branch | **g6** `ThmS/FD/Good:TS.good_bad_le` · `ThmS/FD/GoodDefs:TS.Good, TS.measurableSet_good` · `ThmS/FD/GoodG34:TS.g3_bad_le` |
| `TS.G4` | 39 | 3 | 2 | A · branch | **g6** `ThmS/FD/Good:TS.good_bad_le` · `ThmS/FD/GoodDefs:TS.Good, TS.measurableSet_good` · `ThmS/FD/GoodG34:TS.g4_bad_le` |
| `TS.Good`<br>Fields `g1`, `g2`, `g3`, `g4` | 44 | 5 | 2 | R | **g6** `ThmS/FD/Assembly:TS.Zi_pointwise, TS.Ziv_pointwise, TS.a_sum_Jsamp, TS.a_superset_le, TS.a_under_le, TS.signal_kappa` · `ThmS/FD/Good:TS.good_bad_le` · `ThmS/FD/GoodDefs:TS.measurableSet_good` · `ThmS/FD/Main:TS.m_bad_le` · `ThmS/FD/OnGood:TS.onGood_En, TS.onGood_b, TS.onGood_c, TS.onGood_d` · `ThmS/FD/Super:TS.superset_ratio, TS.superset_sum_le` · `ThmS/FD/Under:TS.under_ratio_good, TS.under_ratio_signal` · `ThmS/FD/UnderMass:TS.under_mass_le`<br>**g17** `ThmS/FD/Main:TS.Zi_expect, TS.Ziv_expect`<br>**g18** `ThmS/FD/Main:TS.Z_expect` |
| `TS.measurableSet_good` | 51 | 36 | 2 | R | **g6** `ThmS/FD/Main:TS.m_bad_le`<br>**g17** `ThmS/FD/Main:TS.Zi_expect, TS.Ziv_expect`<br>**g18** `ThmS/FD/Main:TS.Z_expect` |

### ThmS/FD/GoodG12.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `TS.log_le_A_log` | 29 | 6 | 2 | K | **g6** `ThmS/FD/GoodG12:TS.chi_thr_le` · `ThmS/FD/GoodG34:TS.g4_thr_le` |
| `TS.chi_thr_le` | 37 | 10 | 2 | R | **g6** `ThmS/FD/GoodG12:TS.g2_bad_le` · `ThmS/FD/GoodG34:TS.g3_bad_le` |
| `TS.union_chi_le` | 53 | 66 | 2 | R | **g6** `ThmS/FD/GoodG12:TS.g2_bad_le` · `ThmS/FD/GoodG34:TS.g3_bad_le` |
| `TS.g1_bad_le` | 124 | 22 | 2 | R | **g6** `ThmS/FD/Good:TS.good_bad_le` |
| `TS.g2_bad_le` | 148 | 28 | 2 | R | **g6** `ThmS/FD/Good:TS.good_bad_le` |

### ThmS/FD/GoodG34.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `TS.g3_bad_le` | 26 | 30 | 2 | A · branch | **g6** `ThmS/FD/Good:TS.good_bad_le` |
| `TS.card_sdiff_le_filter` | 61 | 31 | 2 | A · branch | **g6** `ThmS/FD/GoodG34:TS.g4_bad_le` |
| `TS.g4_thr_le` | 95 | 17 | 2 | A · branch | **g6** `ThmS/FD/GoodG34:TS.g4_bad_le` |
| `TS.g4_bad_le` | 114 | 75 | 2 | A · branch | **g6** `ThmS/FD/Good:TS.good_bad_le` |

### ThmS/FD/Main.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `TS.m_inv_sqrt_le_rN` | 30 | 7 | 2 | K | **g6** `ThmS/FD/Main:TS.m_inv_le_rN`<br>**g17** `ThmS/FD/Main:TS.Zi_expect, TS.Ziv_expect`<br>**g18** `ThmS/FD/Main:TS.Z_expect` |
| `TS.m_inv_le_rN` | 38 | 4 | 2 | K | **g6** `ThmS/FD/Main:TS.m_inv_sq_le_rN`<br>**g17** `ThmS/FD/Main:TS.Zi_expect, TS.Ziv_expect`<br>**g18** `ThmS/FD/Main:TS.Z_expect` |
| `TS.m_inv_sq_le_rN` | 43 | 3 | 2 | K | **g6** `ThmS/FD/Main:TS.m_H_expect` |
| `TS.m_logtail` | 48 | 32 | 2 | K | **g6** `ThmS/FD/Main:TS.m_H_expect` |
| `TS.m_ae_nonconst` | 82 | 4 | 2 | K | **g17** `ThmS/FD/Main:TS.Zi_expect, TS.Ziv_expect`<br>**g18** `ThmS/FD/Main:TS.thmFD` |
| `TS.m_bad_le` | 89 | 11 | 2 | R | **g17** `ThmS/FD/Main:TS.Zi_expect, TS.Ziv_expect`<br>**g18** `ThmS/FD/Main:TS.Z_expect` |
| `TS.m_lin3` | 102 | 15 | 2 | R | **g6** `ThmS/FD/Main:TS.m_H_expect` |
| `TS.m_assemble` | 119 | 21 | 2 | R | **g17** `ThmS/FD/Main:TS.Zi_expect, TS.Ziv_expect`<br>**g18** `ThmS/FD/Main:TS.Z_expect` |
| `TS.KH` | 142 | 4 | 2 | R | **g6** `ThmS/FD/Main:TS.m_H_expect, TS.m_KH_nonneg`<br>**g17** `ThmS/FD/Main:TS.Zi_expect, TS.Ziv_expect`<br>**g18** `ThmS/FD/Main:TS.Z_expect, TS.thmFD` |
| `TS.m_cq_nonneg` | 147 | 1 | 2 | K | **g6** `ThmS/FD/Main:TS.m_H_expect, TS.m_KH_nonneg` |
| `TS.m_KH_nonneg` | 149 | 11 | 2 | R | **g17** `ThmS/FD/Main:TS.Zi_expect, TS.Ziv_expect`<br>**g18** `ThmS/FD/Main:TS.Z_expect` |
| `TS.m_H_measurable` | 161 | 6 | 2 | R | **g17** `ThmS/FD/Main:TS.Zi_expect, TS.Ziv_expect`<br>**g18** `ThmS/FD/Main:TS.Z_expect` |
| `TS.m_H_expect` | 169 | 87 | 2 | R | **g17** `ThmS/FD/Main:TS.Zi_expect, TS.Ziv_expect`<br>**g18** `ThmS/FD/Main:TS.Z_expect` |
| `TS.exists_n0FD` | 260 | 5 | 2 | R | **g6** `ThmS/FD/Main:TS.thmFD` |
| `TS.Ziv_expect` | 267 | 40 | 2 | R | **g17** `ThmS/FD/Main:TS.thmFD` |
| `TS.Zi_expect` | 309 | 41 | 2 | R | **g17** `ThmS/FD/Main:TS.thmFD` |
| `TS.thmFD` | 354 | 17 | 2 | R | **g6** `ThmS/Proof:thm_th_select` |

### ThmS/FD/OnGood.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `TS.fd_sq_nonneg` | 26 | 2 | 2 | K | **g6** `ThmS/FD/Super:TS.superset_ratio, TS.superset_sum_le` · `ThmS/FD/Under:TS.signal_lower, TS.u_sq_add_ge, TS.under_ratio_good`<br>**g12** `ThmS/FD/OnGood:TS.onGood_En, TS.onGood_c, TS.onGood_d` |
| `TS.mul_div_self'` (private) | 29 | 2 | 2 | K | **g6** `ThmS/FD/OnGood:TS.N_one_sub_delta, TS.onGood_En` |
| `TS.three_sqrt_eq` (private) | 33 | 5 | 2 | K | **g6** `ThmS/FD/OnGood:TS.g1_bounds` |
| `TS.n_ge` (private) | 39 | 2 | 2 | R | **g6** `ThmS/FD/OnGood:TS.g1_bounds, TS.onGood_En, TS.onGood_a, TS.onGood_b, TS.onGood_c, TS.onGood_d` |
| `TS.g1_bounds` (private) | 43 | 9 | 2 | R | **g6** `ThmS/FD/OnGood:TS.onGood_En, TS.onGood_a, TS.onGood_b` |
| `TS.sq_add_le` (private) | 53 | 6 | 2 | K | **g6** `ThmS/FD/OnGood:TS.onGood_a` |
| `TS.fd_yc_add` | 60 | 3 | 2 | K | **g6** `ThmS/FD/Super:TS.fd_projdiff_yc` · `ThmS/FD/Under:TS.under_ratio_signal`<br>**g12** `ThmS/FD/OnGood:TS.onGood_a, TS.resid_eq` |
| `TS.fd_Qc_eq` | 64 | 4 | 2 | K | **g6** `ThmS/FD/Super:TS.fd_Qc_nonneg` · `ThmS/FD/Under:TS.u_Qc_anti`<br>**g12** `ThmS/FD/OnGood:TS.onGood_b, TS.onGood_c` |
| `TS.fd_proj_mu` | 70 | 5 | 2 | K | **g6** `ThmS/FD/Super:TS.fd_projdiff_yc` · `ThmS/FD/Under:TS.under_ratio_signal`<br>**g12** `ThmS/FD/OnGood:TS.resid_eq` |
| `TS.resid_eq` (private) | 77 | 4 | 2 | K | **g6** `ThmS/FD/OnGood:TS.onGood_b, TS.onGood_c` |
| `TS.resid_le` (private) | 83 | 5 | 2 | K | **g6** `ThmS/FD/OnGood:TS.onGood_c` |
| `TS.PT_empty_mulVec` (private) | 90 | 4 | 2 | K | **g6** `ThmS/FD/OnGood:TS.onGood_c` |
| `TS.lambdaMin_sub` (private) | 96 | 16 | 2 | A · branch | **g6** `ThmS/FD/OnGood:TS.onGood_c` |
| `TS.PT_PT_of_subset` (private) | 114 | 4 | 2 | K | **g6** `ThmS/FD/OnGood:TS.pyth_sub` |
| `TS.pyth_sub` (private) | 120 | 16 | 2 | K | **g6** `ThmS/FD/OnGood:TS.onGood_c` |
| `TS.CmF_nonneg` (private) | 137 | 7 | 2 | A · branch | **g6** `ThmS/FD/OnGood:TS.onGood_En` |
| `TS.CAF_pos` (private) | 145 | 1 | 2 | A · branch | **g6** `ThmS/FD/OnGood:TS.onGood_En, TS.onGood_b` |
| `TS.N_one_sub_delta` (private) | 148 | 7 | 2 | K | **g6** `ThmS/FD/OnGood:TS.onGood_En, TS.onGood_b` |
| `TS.onGood_a` | 157 | 30 | 2 | R | **g6** `ThmS/FD/OnGood:TS.onGood_En, TS.onGood_d` |
| `TS.onGood_b` | 190 | 31 | 2 | R | **g6** `ThmS/FD/Super:TS.superset_ratio` |
| `TS.onGood_c` | 225 | 53 | 2 | A · branch | **g6** `ThmS/FD/Under:TS.under_ratio_good` |
| `TS.onGood_En` | 282 | 23 | 2 | A · branch | **g6** `ThmS/FD/Under:TS.under_ratio_good` |
| `TS.onGood_d` | 307 | 39 | 2 | A · branch | **g6** `ThmS/FD/Super:TS.superset_ratio` · `ThmS/FD/Under:TS.under_ratio_good` |

### ThmS/FD/SizeDen.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `TS.cIGw` | 29 | 1 | 2 | A · branch | **g6** `ThmS/FD/SizeDen:TS.cIGw_isLeast, TS.cIGw_le, TS.cIGw_pos, TS.cden, TS.den_sign, TS.den_win` |
| `TS.rhoBar` | 32 | 1 | 2 | A · branch | **g6** `ThmS/FD/SizeDen:TS.cden, TS.den_sign` |
| `TS.cden` | 35 | 1 | 2 | A · branch | **g6** `ThmS/FD/SizeDen:TS.cden_pos, TS.den_sign` · `ThmS/FD/SizeTail:TS.CT, TS.sizeTail_general, TS.sizeTail_msharp` |
| `TS.igDens_contW` (private) | 37 | 13 | 2 | A · branch | **g6** `ThmS/FD/SizeDen:TS.cIGw_isLeast` |
| `TS.cIGw_isLeast` | 52 | 9 | 2 | A · branch | **g6** `ThmS/FD/SizeDen:TS.cIGw_le, TS.cIGw_pos` |
| `TS.cIGw_le` | 63 | 3 | 2 | A · branch | **g6** `ThmS/FD/SizeDen:TS.den_win` |
| `TS.cIGw_pos` | 67 | 9 | 2 | A · branch | **g6** `ThmS/FD/SizeDen:TS.cden_pos, TS.den_win` |
| `TS.cden_pos` | 77 | 3 | 2 | A · branch | **g6** `ThmS/FD/SizeTail:TS.sizeTail_general, TS.sizeTail_msharp` |
| `TS.winLo` | 84 | 1 | 2 | A · branch | **g6** `ThmS/FD/SizeDen:TS.den_win, TS.win_pt` |
| `TS.win_pt` | 89 | 79 | 2 | A · branch | **g6** `ThmS/FD/SizeDen:TS.den_win` |
| `TS.den_win` | 172 | 81 | 2 | A · branch | **g6** `ThmS/FD/SizeDen:TS.den_sign` |
| `TS.lambdaMin_gram_mul_le` | 255 | 22 | 2 | A · branch | **g6** `ThmS/FD/SizeDen:TS.den_sign` |
| `TS.Aof_DX_eq` | 279 | 2 | 2 | A · branch | **g6** `ThmS/FD/SizeDen:TS.den_sign` · `ThmS/FD/SizeTail:TS.sizeTail_general` |
| `TS.den_sign` | 284 | 57 | 2 | A · branch | **g6** `ThmS/FD/SizeTail:TS.sizeTail_general` |

### ThmS/FD/SizeScale.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `TS.SG` | 28 | 2 | 2 | A · branch | **g6** `ThmS/FD/SizeScale:TS.SG_bad_le, TS.SG_imp` · `ThmS/FD/SizeTail:TS.sizeTail_general` |
| `TS.CB` | 32 | 1 | 2 | A · branch | **g6** `ThmS/FD/SizeScale:TS.SG_bad_le` · `ThmS/FD/SizeTail:TS.CT, TS.sizeTail_general, TS.sizeTail_msharp` |
| `TS.sy_sq_eq` | 35 | 18 | 2 | A · branch | **g6** `ThmS/FD/SizeScale:TS.SG_imp` |
| `TS.SG_imp` | 55 | 23 | 2 | A · branch | **g6** `ThmS/FD/SizeTail:TS.sizeTail_general` |
| `TS.SG_bad_le` | 80 | 91 | 2 | A · branch | **g6** `ThmS/FD/SizeTail:TS.sizeTail_general` |

### ThmS/FD/SizeTail.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `TS.CT` | 31 | 1 | 2 | A · branch | **g6** `ThmS/FD/SizeTail:TS.sizeTail_msharp`<br>**g17** `ThmS/FD/Main:TS.Zi_expect, TS.Ziv_expect`<br>**g18** `ThmS/FD/Main:TS.Z_expect, TS.thmFD` |
| `TS.S0_mem_Omega` | 34 | 8 | 2 | K | **g6** `ThmS/FD/SizeTail:TS.sizeTail_general, TS.sizeTail_msharp`<br>**g12** `ThmS/FD/Assembly:TS.postProb_split_msharp`<br>**g15** `ThmS/FD/Assembly:TS.Zi_pointwise, TS.Ziv_pointwise` |
| `TS.postProb_le_one'` | 44 | 10 | 2 | K | **g6** `ThmS/FD/Assembly:TS.Zi_pointwise, TS.Ziv_pointwise` · `ThmS/FD/SizeTail:TS.sizeTail_general` |
| `TS.prior_tail_gen` | 57 | 38 | 2 | A · branch | **g6** `ThmS/FD/SizeTail:TS.prior_tail_msharp` |
| `TS.prior_tail_msharp` | 98 | 51 | 2 | A · branch | **g6** `ThmS/FD/SizeTail:TS.sizeTail_msharp` |
| `TS.sizeTail_general` | 154 | 125 | 2 | A · branch | **g6** `ThmS/FD/SizeTail:TS.sizeTail_msharp` |
| `TS.sizeTail_msharp` | 282 | 66 | 2 | A · branch | **g17** `ThmS/FD/Main:TS.Zi_expect, TS.Ziv_expect`<br>**g18** `ThmS/FD/Main:TS.Z_expect` |

### ThmS/FD/Super.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `TS.ups` | 28 | 5 | 2 | R | **g6** `ThmS/FD/Assembly:TS.Zi_pointwise, TS.a_superset_le, TS.a_underTerm_nonneg, TS.a_under_le, TS.underTerm` · `ThmS/FD/Main:TS.m_H_expect, TS.m_H_measurable` · `ThmS/FD/Super:TS.superset_sum_le, TS.ups_measurable, TS.ups_nonneg` · `ThmS/FD/SuperExp:TS.ups_expect` · `ThmS/FD/UnderMass:TS.under_mass_le, TS.under_tail_expect`<br>**g17** `ThmS/FD/Main:TS.Zi_expect, TS.Ziv_expect`<br>**g18** `ThmS/FD/Main:TS.Z_expect` |
| `TS.fd_wP_nonneg` | 36 | 1 | 2 | K | **g6** `ThmS/FD/Super:TS.superset_ratio, TS.superset_sum_le, TS.ups_nonneg` · `ThmS/FD/SuperExp:TS.ups_expect` |
| `TS.fd_Qc_nonneg` | 38 | 3 | 2 | K | **g6** `ThmS/FD/Super:TS.superset_ratio` · `ThmS/FD/Under:TS.under_ratio_crude, TS.under_ratio_good` |
| `TS.fd_bsc_pos` | 42 | 5 | 2 | K | **g6** `ThmS/FD/Super:TS.superset_ratio` · `ThmS/FD/Under:TS.under_ratio_crude, TS.under_ratio_good` |
| `TS.fd_quad_le` | 49 | 8 | 2 | K | **g6** `ThmS/FD/Super:TS.fd_tdiff` · `ThmS/FD/Under:TS.under_ratio_good` |
| `TS.fd_M_le` | 59 | 5 | 2 | K | **g6** `ThmS/FD/Super:TS.fd_tdiff` · `ThmS/FD/Under:TS.under_ratio_good` |
| `TS.fd_M_ge` | 66 | 11 | 2 | A · branch | **g6** `ThmS/FD/Super:TS.fd_tdiff` · `ThmS/FD/Under:TS.under_ratio_good` |
| `TS.fd_projdiff_sq` | 79 | 5 | 2 | K | **g6** `ThmS/FD/Super:TS.superset_ratio` · `ThmS/FD/Under:TS.under_ratio_good` |
| `TS.fd_projdiff_yc` | 86 | 6 | 2 | K | **g6** `ThmS/FD/Super:TS.superset_ratio` |
| `TS.fd_lr_mul` | 94 | 7 | 2 | K | **g6** `ThmS/FD/UnderMass:TS.under_mass_le` |
| `TS.fd_lr_nonneg` | 102 | 3 | 2 | K | **g6** `ThmS/FD/Assembly:TS.a_sum_Jsamp, TS.a_superset_le` · `ThmS/FD/UnderMass:TS.under_mass_le` |
| `TS.fd_lr_self` | 106 | 3 | 2 | K | **g6** `ThmS/FD/UnderMass:TS.under_mass_le` |
| `TS.fd_rpow_half_sq` | 111 | 3 | 2 | K | **g6** `ThmS/FD/Super:TS.fd_det_part` · `ThmS/FD/Under:TS.u_pd_le` |
| `TS.fd_sq_rpow_half` | 116 | 3 | 2 | K | **g6** `ThmS/FD/SuperExp:TS.fd_weight_eq` · `ThmS/FD/Under:TS.u_pd_exp` · `ThmS/FD/UnderMass:TS.under_tail_expect` |
| `TS.fd_upsN_ge_one` | 121 | 29 | 2 | R | **g6** `ThmS/FD/Super:TS.superset_sum_le` |
| `TS.ups_nonneg` | 151 | 11 | 2 | K | **g6** `ThmS/FD/Assembly:TS.Zi_pointwise, TS.a_superset_le, TS.a_underTerm_nonneg, TS.a_under_le` · `ThmS/FD/Main:TS.m_H_expect`<br>**g17** `ThmS/FD/Main:TS.Zi_expect`<br>**g18** `ThmS/FD/Main:TS.Z_expect` |
| `TS.fd_chiJ_continuous` | 163 | 4 | 2 | K | **g6** `ThmS/FD/Super:TS.fd_trunc_measurable` |
| `TS.fd_trunc_measurable` | 169 | 6 | 2 | K | **g6** `ThmS/FD/Super:TS.ups_measurable` · `ThmS/FD/SuperExp:TS.ups_expect` |
| `TS.ups_measurable` | 177 | 4 | 2 | K | **g6** `ThmS/FD/Main:TS.m_H_expect, TS.m_H_measurable` · `ThmS/FD/UnderMass:TS.under_tail_expect` |
| `TS.fd_coef` | 183 | 12 | 2 | K | **g6** `ThmS/FD/Super:TS.superset_ratio` |
| `TS.fd_det_part` | 197 | 22 | 2 | K | **g6** `ThmS/FD/Super:TS.superset_ratio` |
| `TS.fd_score_part` | 221 | 22 | 2 | R | **g6** `ThmS/FD/Super:TS.superset_ratio` |
| `TS.fd_tdiff` | 245 | 16 | 2 | A · branch | **g6** `ThmS/FD/Super:TS.superset_ratio` |
| `TS.superset_ratio` | 264 | 68 | 2 | R | **g6** `ThmS/FD/Super:TS.superset_sum_le` |
| `TS.superset_sum_le` | 339 | 36 | 2 | R | **g6** `ThmS/FD/Assembly:TS.a_superset_le` · `ThmS/FD/UnderMass:TS.under_mass_le` |

### ThmS/FD/SuperExp.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `TS.KS` | 23 | 1 | 2 | R | **g6** `ThmS/FD/Main:TS.KH, TS.m_H_expect, TS.m_KH_nonneg` · `ThmS/FD/SuperExp:TS.KS_nonneg, TS.fd_prior_count, TS.ups_expect` · `ThmS/FD/UnderMass:TS.under_tail_expect` |
| `TS.KS_summable` | 25 | 14 | 2 | K | **g6** `ThmS/FD/SuperExp:TS.fd_prior_count` |
| `TS.KS_nonneg` | 40 | 2 | 2 | K | **g6** `ThmS/FD/Main:TS.m_H_expect, TS.m_KH_nonneg` · `ThmS/FD/UnderMass:TS.under_tail_expect` |
| `TS.qN_le_rN` | 44 | 21 | 2 | R | **g6** `ThmS/FD/Main:TS.m_H_expect` · `ThmS/FD/UnderMass:TS.under_tail_expect` |
| `TS.fd_weight_eq` | 67 | 14 | 2 | K | **g6** `ThmS/FD/SuperExp:TS.ups_expect` |
| `TS.fd_prior_count` | 85 | 70 | 2 | K | **g6** `ThmS/FD/SuperExp:TS.ups_expect` |
| `TS.ups_expect` | 157 | 88 | 2 | R | **g6** `ThmS/FD/Main:TS.m_H_expect` · `ThmS/FD/UnderMass:TS.under_tail_expect` |

### ThmS/FD/Threshold.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `TS.m_ev_pow` | 20 | 13 | 2 | K | **g6** `ThmS/FD/Threshold:TS.m_ev_NCond, TS.m_ev_delta, TS.m_ev_delta2, TS.m_ev_eps, TS.m_ev_floor, TS.m_ev_logN, TS.m_ev_prior, TS.m_ev_q, TS.m_ev_rho, TS.m_ev_sig, TS.m_ev_sqrt` |
| `TS.m_ev_sqrt` | 35 | 12 | 2 | K | **g6** `ThmS/FD/Threshold:TS.m_ev_NCond, TS.m_ev_delta, TS.m_ev_delta2` |
| `TS.m_CA_pos` | 48 | 1 | 2 | A · branch | **g6** `ThmS/FD/Threshold:TS.m_eps_le, TS.m_ev_delta, TS.m_ev_eps, TS.m_ev_q` |
| `TS.m_Cm_pos` | 50 | 6 | 2 | A · branch | **g6** `ThmS/FD/Threshold:TS.m_eps_le, TS.m_ev_delta, TS.m_ev_eps` |
| `TS.m_ev_logN` | 57 | 5 | 2 | K | **g6** `ThmS/FD/Threshold:TS.m_ev_NCond` |
| `TS.m_ev_delta` | 63 | 19 | 2 | R | **g6** `ThmS/FD/Threshold:TS.m_ev_NCond, TS.m_ev_eps` |
| `TS.m_ev_floor` | 83 | 5 | 2 | A · branch | **g6** `ThmS/FD/Threshold:TS.m_ev_NCond` |
| `TS.m_ev_delta2` | 89 | 20 | 2 | A · branch | **g6** `ThmS/FD/Threshold:TS.m_ev_NCond` |
| `TS.m_ev_rho` | 110 | 14 | 2 | A · branch | **g6** `ThmS/FD/Threshold:TS.m_ev_NCond` |
| `TS.m_Lstar_pos` | 125 | 6 | 2 | K | **g6** `ThmS/FD/Threshold:TS.m_ev_sig` |
| `TS.m_ev_sig` | 132 | 19 | 2 | K | **g6** `ThmS/FD/Threshold:TS.m_ev_NCond` |
| `TS.m_ev_prior` | 152 | 14 | 2 | K | **g6** `ThmS/FD/Threshold:TS.m_ev_NCond` |
| `TS.m_eps_le` | 168 | 70 | 2 | K | **g6** `ThmS/FD/Threshold:TS.m_ev_eps` |
| `TS.m_ev_eps` | 242 | 11 | 2 | R | **g6** `ThmS/FD/Threshold:TS.m_ev_NCond, TS.m_ev_q` |
| `TS.m_q_alg` | 255 | 8 | 2 | R | **g6** `ThmS/FD/Threshold:TS.m_ev_q` |
| `TS.m_ev_q` | 264 | 20 | 2 | R | **g6** `ThmS/FD/Threshold:TS.m_ev_NCond` |
| `TS.m_ev_NCond` | 286 | 6 | 2 | R | **g6** `ThmS/FD/Main:TS.exists_n0FD` |

### ThmS/FD/Under.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `TS.u_wPrior_iter` | 29 | 12 | 2 | K | **g6** `ThmS/FD/Under:TS.u_pd_le` |
| `TS.u_card_union` | 43 | 2 | 2 | K | **g6** `ThmS/FD/Under:TS.u_pd_le` |
| `TS.u_pd_le` | 47 | 18 | 2 | K | **g6** `ThmS/FD/Under:TS.under_ratio_crude, TS.under_ratio_good` |
| `TS.u_Qc_anti` | 67 | 4 | 2 | K | **g6** `ThmS/FD/Under:TS.under_ratio_crude, TS.under_ratio_good` |
| `TS.u_score` | 73 | 46 | 2 | A · branch | **g6** `ThmS/FD/Under:TS.under_ratio_good` |
| `TS.u_mu_eq` | 124 | 9 | 2 | K | **g6** `ThmS/FD/Under:TS.signal_lower` |
| `TS.u_colSub_mulVec` | 135 | 7 | 2 | K | **g6** `ThmS/FD/Under:TS.signal_lower` |
| `TS.u_sq_add_ge` | 144 | 6 | 2 | K | **g6** `ThmS/FD/Under:TS.under_ratio_signal` |
| `TS.u_pd_exp` | 152 | 26 | 2 | R | **g6** `ThmS/FD/Under:TS.under_ratio_signal` |
| `TS.under_ratio_crude` | 183 | 19 | 2 | K | **g6** `ThmS/FD/Under:TS.under_ratio_crude'` |
| `TS.under_ratio_crude'` | 204 | 18 | 2 | K | **g6** `ThmS/FD/UnderMass:TS.under_mass_le` |
| `TS.under_ratio_good` | 225 | 81 | 2 | A · branch | **g6** `ThmS/FD/Under:TS.under_ratio_signal` |
| `TS.signal_lower` | 311 | 41 | 2 | A · branch | **g6** `ThmS/FD/Assembly:TS.signal_kappa` |
| `TS.under_ratio_signal` | 355 | 37 | 2 | R | **g6** `ThmS/FD/Assembly:TS.signal_kappa` |

### ThmS/FD/UnderMass.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `TS.u_inter_union_sdiff` | 27 | 4 | 2 | K | **g6** `ThmS/FD/UnderMass:TS.u_fibre_card` |
| `TS.u_fibre_card` | 33 | 13 | 2 | K | **g6** `ThmS/FD/UnderMass:TS.under_mass_le` |
| `TS.under_mass_le` | 52 | 93 | 2 | R | **g6** `ThmS/FD/Assembly:TS.a_under_le` |
| `TS.u_C_le` | 149 | 21 | 2 | R | **g6** `ThmS/FD/UnderMass:TS.under_tail_expect` |
| `TS.under_tail_expect` | 173 | 54 | 2 | R | **g6** `ThmS/FD/Main:TS.m_H_expect` |

### ThmS/Integrate.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `TS.PD.lossIncl` | 37 | 2 | 2 | K | **g6** `ThmS/Integrate:TS.PD.expectation_bound, TS.PD.lossIncl_le_Ziv, TS.PD.lossIncl_le_one, TS.PD.meas_lossIncl` · `ThmS/Proof:thm_th_select` |
| `TS.PD.FDConclusion` | 41 | 6 | 2 | R | **g6** `ThmS/Integrate:TS.PD.expectation_bound` · `ThmS/Proof:thm_th_select` |
| `TS.PD.postProb_model_add_compl` | 52 | 17 | 2 | K | **g6** `ThmS/Integrate:TS.PD.lossIncl_le_Ziv` |
| `TS.PD.meas_exceptional` | 70 | 8 | 2 | K | **g6** `ThmS/Integrate:TS.PD.meas_lossExact, TS.PD.meas_lossIncl`<br>**g1** `Cor2/LemmaR:Cor2.measurable_lossExact` |
| `TS.PD.meas_postProb_model` | 79 | 8 | 2 | K | **g6** `ThmS/Integrate:TS.PD.meas_lossExact, TS.PD.meas_lossIncl`<br>**g1** `Cor2/LemmaR:Cor2.measurable_lossExact` |
| `TS.PD.meas_lossIncl` | 88 | 6 | 2 | K | **g6** `ThmS/Integrate:TS.PD.expectation_bound` |
| `TS.PD.meas_lossExact` | 95 | 6 | 2 | K | **g6** `ThmS/Integrate:TS.PD.expectation_bound` |
| `TS.PD.lossIncl_le_one` | 102 | 8 | 2 | K | **g6** `ThmS/Integrate:TS.PD.expectation_bound, TS.PD.lossIncl_le_Ziv` |
| `TS.PD.lossExact_le_one` | 111 | 8 | 2 | K | **g6** `ThmS/Integrate:TS.PD.expectation_bound, TS.PD.lossExact_le_Zi`<br>**g1** `Cor2/LemmaR:Cor2.lossExact_le_one` |
| `TS.PD.exceptional_noiseData_iff` | 122 | 14 | 2 | K | **g6** `ThmS/Integrate:TS.PD.lossExact_le_Zi, TS.PD.lossIncl_le_Ziv` |
| `TS.PD.lossIncl_le_Ziv` | 138 | 18 | 2 | R | **g6** `ThmS/Integrate:TS.PD.expectation_bound` |
| `TS.PD.lossExact_le_Zi` | 158 | 10 | 2 | K | **g6** `ThmS/Integrate:TS.PD.expectation_bound` |
| `TS.PD.lintegral_le_good` | 173 | 37 | 2 | K | **g6** `ThmS/Integrate:TS.PD.expectation_bound` |
| `TS.PD.exists_onset_rN` | 214 | 23 | 2 | K | **g6** `ThmS/Integrate:TS.PD.expectation_bound` |
| `TS.PD.expectation_bound` | 240 | 109 | 2 | R | **g6** `ThmS/Proof:thm_th_select` |

### ThmS/Proof.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `thm_th_select` | 64 | 111 | 2 | C | **g6** `ThmS/Proof:cor_fixed_effects`<br>**g2** `Cor2G/RefAndTransfer:transfer_part2_select`<br>**g1** `Cor2/Proof:Cor2.cor_many_select_uncond` |
| `cor_fixed_effects` | 189 | 30 | import | C | No direct source caller found. |

### ThmS/Statement.lean

| Declaration on main | Line | Code lines | Roots | Class | Direct callers and refs |
|---|---:|---:|---|---|---|
| `j0sel` | 33 | 1 | 2 | C | **g6** `ThmS/Design:TS.PD.card_union_le_qwin` · `ThmS/FD/Assembly:TS.a_underTerm_nonneg, TS.a_under_le, TS.signal_kappa, TS.underTerm` · `ThmS/FD/Defs:TS.FDClass` · `ThmS/FD/GoodDefs:TS.G4` · `ThmS/FD/Main:TS.KH, TS.m_H_expect, TS.m_H_measurable, TS.m_KH_nonneg` · `ThmS/FD/OnGood:TS.onGood_c` · `ThmS/FD/Under:TS.signal_lower, TS.under_ratio_good, TS.under_ratio_signal` · `ThmS/FD/UnderMass:TS.under_mass_le, TS.under_tail_expect` · `ThmS/Statement:Cstar, SmallSetFloor`<br>**g2** `Cor2G/Part1/Thresholds:Cor2G.j0kappa_at_one` |
| `Cstar` | 36 | 2 | 2 | C | **g6** `ThmS/FD/Assembly:TS.signal_kappa` · `ThmS/FD/Defs:TS.Lstar` · `ThmS/FD/GoodDefs:TS.G4` · `ThmS/FD/GoodG34:TS.g4_bad_le` · `ThmS/FD/Under:TS.under_ratio_signal` · `ThmS/Statement:c0sel` |
| `c0sel` | 41 | 2 | 2 | C | **g6** `ThmS/Consts:TS.Lstar_le_c0sel, TS.c0sel_lt_of_Csel_lt, TS.c0sel_nonneg` · `ThmS/Statement:Csel` |
| `Csel` | 45 | 1 | 2 | C | **g6** `ThmS/Consts:TS.c0sel_lt_of_Csel_lt, TS.cor_item1` · `ThmS/Integrate:TS.PD.expectation_bound` · `ThmS/Proof:cor_fixed_effects, thm_th_select` · `ThmS/Statement:nStar`<br>**g2** `Cor2G/Part2/Bridge:Cor2G.P2Bridge.cor2g_part2_select_fg0_uncond, Cor2G.P2Bridge.cor2g_part2_select_fgh_uncond, Cor2G.P2Bridge.cor2g_part2_select_fj_uncond` · `Cor2G/Proof:cor2g_part2_select_fg0, cor2g_part2_select_fgh, cor2g_part2_select_fj` · `Cor2G/RefAndTransfer:transfer_part2_select`<br>**g1** `Cor2/Proof:Cor2.cor_many_select_uncond, cor_many_select` |
| `rN` | 48 | 1 | 2 | C | **g6** `ThmS/Consts:TS.cor_item1, TS.rN_pos, TS.tendsto_rN` · `ThmS/FD/Main:TS.m_H_expect, TS.m_inv_le_rN, TS.m_inv_sq_le_rN, TS.m_inv_sqrt_le_rN, TS.m_logtail, TS.thmFD` · `ThmS/FD/SuperExp:TS.qN_le_rN` · `ThmS/FD/UnderMass:TS.under_tail_expect` · `ThmS/Integrate:TS.PD.FDConclusion, TS.PD.exists_onset_rN, TS.PD.expectation_bound` · `ThmS/Proof:TS.PD.exists_rate_index, cor_fixed_effects, thm_th_select`<br>**g17** `ThmS/FD/Main:TS.Zi_expect, TS.Ziv_expect`<br>**g2** `Cor2G/Part1/Thresholds:Cor2G.rNKappa_eq_rN_at_one` · `Cor2G/Part2/Bridge:Cor2G.P2Bridge.cor2g_part2_select_fg0_uncond, Cor2G.P2Bridge.cor2g_part2_select_fgh_uncond, Cor2G.P2Bridge.cor2g_part2_select_fj_uncond` · `Cor2G/Proof:cor2g_part2_select_fg0, cor2g_part2_select_fgh, cor2g_part2_select_fj` · `Cor2G/RefAndTransfer:transfer_part2_select`<br>**g15** `ThmS/Consts:TS.rN_antitone`<br>**g1** `Cor2/Proof:Cor2.cor_many_select_uncond, cor_many_select`<br>**g18** `ThmS/FD/Main:TS.Z_expect` |
| `tNp` | 51 | 1 | 2 | C | **g6** `ThmS/Consts:TS.cor_item1` · `ThmS/Design:TS.PD.design_step` · `ThmS/Reduce:TS.PD.mem_Jsel` · `ThmS/Statement:BetaMinAt, Jsel`<br>**g2** `Cor2G/CapPosterior:Cor2G.Jsel_red` · `Cor2G/Part1/Select:Cor2G.P1Sel.S6`<br>**g1** `Cor2/Counterexamples:Cor2CE.ce1_cand_not_betaMin, Cor2CE.ce1_full_betaMin, Cor2CE.ce2_full_betaMin, Cor2CE.tNp_le, Cor2CE.tNp_two_sq_ge` · `Cor2/NonVacuity:Cor2NV.tNp_two_small` |
| `nWindow` | 57 | 3 | 2 | C | **g6** `ThmS/Design:TS.PD.design_step, TS.PD.window_of_le` · `ThmS/Integrate:TS.PD.expectation_bound` · `ThmS/Proof:cor_fixed_effects, thm_th_select`<br>**g2** `Cor2G/Part2/Bridge:Cor2G.P2Bridge.cor2g_part2_select_fg0_uncond, Cor2G.P2Bridge.cor2g_part2_select_fgh_uncond, Cor2G.P2Bridge.cor2g_part2_select_fj_uncond` · `Cor2G/Proof:cor2g_part2_select_fg0, cor2g_part2_select_fgh, cor2g_part2_select_fj` · `Cor2G/RefAndTransfer:transfer_part2_select`<br>**g15** `ThmS/Reduce:TS.PD.red_nWindow`<br>**g1** `Cor2/Proof:Cor2.cor_many_select_uncond, cor_many_select` |
| `SmallSetFloor`<br>Fields `floor` | 66 | 3 | 2 | C | **g6** `ThmS/Reduce:TS.PD.selAssumptions_red` · `ThmS/Statement:SelAssumptions`<br>**g2** `Cor2G/CapPosterior:Cor2G.smallSetFloor_red` · `Cor2G/Part2/Bridge:Cor2G.P2Bridge.cor2g_part2_select_fg0_uncond, Cor2G.P2Bridge.cor2g_part2_select_fgh_uncond, Cor2G.P2Bridge.cor2g_part2_select_fj_uncond` · `Cor2G/Proof:cor2g_part2_select_fg0, cor2g_part2_select_fgh, cor2g_part2_select_fj` · `Cor2G/RefAndTransfer:CandidateProjection.toRefSel, transfer_part2_select`<br>**g15** `ThmS/Design:TS.PD.design_step`<br>**g1** `Cor2/Counterexamples:Cor2CE._root_.SmcBvs.cand_betaMin_not_implied, Cor2CE._root_.SmcBvs.cand_sparsity_not_implied, Cor2CE.ce1_full_assumptions, Cor2CE.ce2_full_assumptions` · `Cor2/LemmaR:CandGaussianResidual.toSelAssumptions` · `Cor2/NonVacuity:Cor2NV.smallSetFloor_gen, omitted_predictor_witness` · `Cor2/Proof:Cor2.cor_many_select_uncond, cor_many_select` |
| `BetaMinAt` | 72 | 2 | 2 | C | **g6** `ThmS/Consts:TS.cor_item1` · `ThmS/Design:TS.PD.design_step` · `ThmS/Integrate:TS.PD.expectation_bound` · `ThmS/Proof:cor_fixed_effects, thm_th_select` · `ThmS/Reduce:TS.PD.red_betaMin`<br>**g2** `Cor2G/CapPosterior:Cor2G.betaMinAt_red` · `Cor2G/Part1/Bridge:Cor2G.P1Bridge.cor2g_part1_select_impl_of_inst` · `Cor2G/Part1/SelResid:Cor2G.P1SelResid.cor2g_part1_select_uncond` · `Cor2G/Part1/Select:Cor2G.P1Sel.cor2g_part1_select_reduced` · `Cor2G/Part2/Bridge:Cor2G.P2Bridge.cor2g_part2_select_fg0_uncond, Cor2G.P2Bridge.cor2g_part2_select_fgh_uncond, Cor2G.P2Bridge.cor2g_part2_select_fj_uncond` · `Cor2G/Proof:cor2g_part1_select, cor2g_part2_select_fg0, cor2g_part2_select_fgh, cor2g_part2_select_fj` · `Cor2G/RefAndTransfer:transfer_part2_select`<br>**g1** `Cor2/Counterexamples:Cor2CE._root_.SmcBvs.cand_betaMin_not_implied, Cor2CE._root_.SmcBvs.cand_sparsity_not_implied, Cor2CE.ce1_cand_not_betaMin, Cor2CE.ce1_full_betaMin, Cor2CE.ce2_full_betaMin` · `Cor2/NonVacuity:Cor2NV.betaMinAt_gen, omitted_predictor_witness` · `Cor2/Proof:Cor2.cor_many_select_uncond, cor_many_select` |
| `Jsel` | 76 | 2 | 2 | C | **g6** `ThmS/Design:TS.PD.design_step` · `ThmS/Integrate:TS.PD.expectation_bound, TS.PD.lossIncl, TS.PD.lossIncl_le_Ziv, TS.PD.lossIncl_le_one` · `ThmS/Proof:thm_th_select` · `ThmS/Reduce:TS.PD.mem_Jsel, TS.PD.red_Jsel` · `ThmS/Summaries:TS.thm_item2`<br>**g2** `Cor2G/CapPosterior:Cor2G.Jsel_red` · `Cor2G/Part1/Bridge:Cor2G.P1Bridge.cor2g_part1_select_impl_of_inst` · `Cor2G/Part1/SelResid:Cor2G.P1SelResid.cor2g_part1_select_uncond` · `Cor2G/Part1/Select:Cor2G.P1Sel.cor2g_part1_select_reduced` · `Cor2G/Part2/Bridge:Cor2G.P2Bridge.cor2g_part2_select_fg0_uncond, Cor2G.P2Bridge.cor2g_part2_select_fgh_uncond, Cor2G.P2Bridge.cor2g_part2_select_fj_uncond` · `Cor2G/Proof:cor2g_part1_select, cor2g_part2_select_fg0, cor2g_part2_select_fgh, cor2g_part2_select_fj` · `Cor2G/RefAndTransfer:Psi2, Psi2_event, Psi2_gramHn, measurable_Psi2, transfer_part2_select`<br>**g1** `Cor2/Proof:Cor2.cor_many_select_uncond, cor_many_select` |
| `postModel` | 84 | 1 | 2 | C | **g6** `ThmS/FD/Defs:TS.Zi` · `ThmS/FD/Frame:TS.one_sub_postModel` · `ThmS/Integrate:TS.PD.lossExact_le_one` · `ThmS/Proof:cor_fixed_effects, thm_th_select` · `ThmS/Reduce:TS.PD.lossExact_red, TS.PD.postModel_scaleY` · `ThmS/Statement:IsHPM, lossExact` · `ThmS/Summaries:TS.hpm_mpm_of_half, TS.postProb_model_sub_le, TS.thm_item3`<br>**g2** `Cor2G/Part2/Bridge:Cor2G.P2Bridge.cor2g_part2_select_fg0_uncond, Cor2G.P2Bridge.cor2g_part2_select_fgh_uncond, Cor2G.P2Bridge.cor2g_part2_select_fj_uncond` · `Cor2G/Proof:cor2g_part2_select_fg0, cor2g_part2_select_fgh, cor2g_part2_select_fj` · `Cor2G/RefAndTransfer:Psi3_event, Psi3_gramHn, transfer_part2_select`<br>**g1** `Cor2/LemmaR:CandGaussianResidual.hpm_mpm_of_outerExpLE, Cor2.lossExact_nonneg` · `Cor2/Proof:Cor2.cor_many_select_uncond, cor_many_select`<br>**g5** `ThmM/PartII:ThmM.postModel_le_exp, ThmM.postProb_model_eq_sum, ThmM.tendsto_postModel_zero_of_not_superset, ThmM.thm_mis_partII` · `ThmM/PartIII:ThmM.tendsto_postModel_zero_of_ssuperset, ThmM.thm_mis_partIII` · `ThmM/Proof:thm_mis` · `ThmM/ScoreF1:ThmM.lemma_F1_o, ThmM.postModel_eq_general, ThmM.postModel_eq_ratio` |
| `pip` | 87 | 1 | 2 | C | **g6** `ThmS/Proof:cor_fixed_effects, thm_th_select` · `ThmS/Statement:mpm` · `ThmS/Summaries:TS.hpm_mpm_of_half, TS.one_sub_pip_le, TS.thm_item3`<br>**g2** `Cor2G/Part2/Bridge:Cor2G.P2Bridge.cor2g_part2_select_fg0_uncond, Cor2G.P2Bridge.cor2g_part2_select_fgh_uncond, Cor2G.P2Bridge.cor2g_part2_select_fj_uncond` · `Cor2G/Proof:cor2g_part2_select_fg0, cor2g_part2_select_fgh, cor2g_part2_select_fj` · `Cor2G/RefAndTransfer:transfer_part2_select`<br>**g15** `ThmS/Reduce:TS.PD.pip_scaleY`<br>**g1** `Cor2/Proof:Cor2.cor_many_select_uncond, cor_many_select` |
| `mpm` | 90 | 2 | 2 | C | **g6** `ThmS/Proof:cor_fixed_effects, thm_th_select` · `ThmS/Summaries:TS.hpm_mpm_of_half`<br>**g2** `Cor2G/Part2/Bridge:Cor2G.P2Bridge.cor2g_part2_select_fg0_uncond, Cor2G.P2Bridge.cor2g_part2_select_fgh_uncond, Cor2G.P2Bridge.cor2g_part2_select_fj_uncond` · `Cor2G/Proof:cor2g_part2_select_fg0, cor2g_part2_select_fgh, cor2g_part2_select_fj` · `Cor2G/RefAndTransfer:transfer_part2_select`<br>**g15** `ThmS/Reduce:TS.PD.mpm_scaleY`<br>**g1** `Cor2/LemmaR:CandGaussianResidual.hpm_mpm_of_outerExpLE` · `Cor2/Proof:Cor2.cor_many_select_uncond, cor_many_select`<br>**g5** `ThmM/PartIII:ThmM.thm_mis_partIII` · `ThmM/Proof:thm_mis` |
| `IsHPM` | 95 | 1 | 2 | C | **g6** `ThmS/Proof:cor_fixed_effects, thm_th_select` · `ThmS/Summaries:TS.hpm_mpm_of_half`<br>**g2** `Cor2G/Part2/Bridge:Cor2G.P2Bridge.cor2g_part2_select_fg0_uncond, Cor2G.P2Bridge.cor2g_part2_select_fgh_uncond, Cor2G.P2Bridge.cor2g_part2_select_fj_uncond` · `Cor2G/Proof:cor2g_part2_select_fg0, cor2g_part2_select_fgh, cor2g_part2_select_fj` · `Cor2G/RefAndTransfer:transfer_part2_select`<br>**g1** `Cor2/LemmaR:CandGaussianResidual.hpm_mpm_of_outerExpLE` · `Cor2/Proof:Cor2.cor_many_select_uncond, cor_many_select`<br>**g5** `ThmM/PartIII:ThmM.thm_mis_partIII` · `ThmM/Proof:thm_mis` |
| `OuterExpLE` | 98 | 2 | 2 | C | **g6** `ThmS/Integrate:TS.PD.expectation_bound` · `ThmS/Proof:TS.PD.markov_real, cor_fixed_effects, thm_th_select` · `ThmS/Reduce:TS.PD.outerExpLE_of_red` · `ThmS/Summaries:TS.outer_markov`<br>**g1** `Cor2/LemmaR:CandGaussianResidual.hpm_mpm_of_outerExpLE, CandGaussianResidual.integral_lossExact_le_of_outerExpLE, CandGaussianResidual.outerExpLE_comp` · `Cor2/Proof:Cor2.cor_many_select_uncond, cor_many_select` |
| `lossExact` | 102 | 2 | 2 | C | **g6** `ThmS/Integrate:TS.PD.expectation_bound, TS.PD.lossExact_le_Zi, TS.PD.lossExact_le_one, TS.PD.meas_lossExact` · `ThmS/Proof:cor_fixed_effects, thm_th_select` · `ThmS/Reduce:TS.PD.lossExact_red`<br>**g1** `Cor2/LemmaR:CandGaussianResidual.hpm_mpm_of_outerExpLE, CandGaussianResidual.integrable_lossExact, CandGaussianResidual.integral_lossExact_le_of_outerExpLE, Cor2.lossExact_le_one, Cor2.lossExact_nonneg, Cor2.measurable_lossExact` · `Cor2/Proof:Cor2.cor_many_select_uncond, cor_many_select` |
| `SelAssumptions`<br>Fields `gl`, `sparse`, `s0_pos`, `dim`, `subg`, `nec`, `snr`, `floor` | 108 | 10 | 2 | C | **g6** `ThmS/Design:TS.PD.design_step, TS.PD.window_of_le` · `ThmS/Integrate:TS.PD.expectation_bound` · `ThmS/Proof:cor_fixed_effects, thm_th_select` · `ThmS/Reduce:TS.PD.selAssumptions_red`<br>**g2** `Cor2G/RefAndTransfer:CandidateProjection.toRefSel`<br>**g1** `Cor2/LemmaR:CandGaussianResidual.toSelAssumptions` |
| `nStar` | 133 | 2 | import | C | **g6** `ThmS/Consts:TS.cor_item1` · `ThmS/Proof:cor_fixed_effects` |

## Other declarations in the two import closures

Every entry here is K. The integer after each name is its baseline declaration line. Grouping by module and old proof reachability makes the remainder of the 91-module import union searchable without assigning untouched library code to the delta.

| Module | Roots | Declaration and line |
|---|---|---|
| `Assumptions/Basic` | 1, 2 | `GaussianLinearModel` 24, `Sparsity` 29, `Dimension` 34, `SubGaussian` 41, `corrMat` 50, `NoNearCollinearity` 56, `TruthSeq.signal` 61, `BoundedSNR` 66 |
| `Design/B1` | 1, 2 | `colVar` 36, `colMean` 39, `zstd` 42, `measurable_zstd` 45, `integral_zstd_sq` 49, `sratio` 62, `ssd_sq_eq` 65, `sum_sq_centered` 72, `E1x` 94, `ratio_bounds` 99, `sratio_eq` 115, `B1a_col` 134, `B1a_prob` 188, `E1D` 213, `dcol_sq_div` 215, `ssd_const` 218, `dcol_ne_zero_of_E1` 232, `B1b_retained` 241, `B1b_pret` 249, `B1b_theta_ne_zero_iff` 253, `B1b_Dn` 259, `muVec` 265, `thetaVec` 269 |
| `Design/B1` | import | `B1a_one_le` 207 |
| `Design/BR` | 1, 2 | `sigU` 37, `E0` 41, `muVec_eq_sigU` 45, `sum_muVec_sq` 56, `BR_E` 62, `E0x` 125, `wSig` 129, `signal_eq_wzs` 133, `supSize_wSig_le` 143, `variance_signal` 152, `sum_sigU_centered_le` 164, `E0_prob_sample` 176, `EdesPlus_prob_sample` 250, `EdesPlus_prob_sample5` 277, `sigVar` 311, `EdesPlus` 314, `EdesPlus_prob_data` 318, `sigVar_le` 331, `card_le_qwin` 352 |
| `Design/LDes` | 1, 2 | `Gam` 24, `wzs` 29, `memLp_zstd` 33, `integrable_coord` 40, `integral_zstd` 44, `zstd_mul` 50, `integral_zstd_mul` 56, `Gam_diag` 61, `Gam_symm` 66, `integrable_zstd_mul` 69, `integrable_zstd` 73, `integral_wzs` 76, `wzs_sq` 83, `integral_wzs_sq` 89, `Gam_posSemidef` 101, `variance_wzs` 110, `SGq` 127, `supSize_single` 130, `SGq.single` 137, `integrable_wzs` 147, `integrable_wzs_sq` 151, `integral_shift_sq` 157, `integrable_shift_sq` 169, `Zv` 177, `Zv_eq` 180, `Qpop_eq` 186, `Zv_add` 191, `Zv_smul` 195, `zero_ae_of_Qpop` 200, `null_ae` 213, `DX` 260, `EdesX` 264, `Qemp_DX` 267, `supSize_pad_le` 275, `tail_dir` 286, `choose_le_exp` 349, `log_ep_ge_one` 365, `numeric_union` 378, `hbd_prob` 427, `hnull_ae` 475, `E1_of_E1x` 490, `Edes_prob_sample` 506, `TruthSeq.trueMean_measurable` 548, `TruthSeq.rowLaw_map_fst` 553, `TruthSeq.iidLaw_map_proj` 568, `TruthSeq.measurable_proj` 578, `qwin_one_le` 589, `qwin_le_log` 600, `Gam_eq` 611, `supSize_eq_card` 613, `SGq_of_mgf` 620, `mem_E1D_of_E1` 642 |
| `Design/LDes` | import | `TruthSeq.rowLaw_prob` 563 |
| `Dist/Dist1` | 1 | `D1.supSize_eq_S0_card` 52, `D1.not_size_of_not_badX` 59 |
| `Dist/Dist1/Meas` | 1 | `D1.meas_badX` 228, `D1.meas_postProb_badX` 261 |
| `Dist/Dist1/Meas` | 1, 2 | `D1.meas_xcol` 24, `D1.meas_yraw` 27, `D1.meas_xbar` 30, `D1.meas_ybar` 34, `D1.meas_dcol` 38, `D1.meas_sy` 44, `D1.meas_Xstd` 50, `D1.meas_ystd` 54, `D1.meas_isConstVec` 58, `D1.meas_pret` 64, `D1.meas_mem_Omega` 76, `D1.meas_det` 96, `D1.meas_XSθ` 110, `D1.meas_gram` 118, `D1.meas_gram1` 123, `D1.meas_modelPrior` 129, `D1.meas_slabDens` 133, `D1.meas_igDens` 163, `D1.meas_lik` 171, `D1.meas_joint` 191, `D1.meas_postNum` 203 |
| `Dist/Dist1/Noise` | 1 | `D1.noise_mean_tail` 22 |
| `Dist/Dist1/Noise` | 1, 2 | `D1.meas_dot` 17, `D1.const_y_null` 65 |
| `Dist/Dist1/Numeric` | 1 | `D1.ssd_pos_of_not_const` 19, `D1.postNum_mono` 32, `D1.postProb_mono` 42 |
| `Dist/Dist1/Pointwise` | 1 | `D1.muVec_eq_centMean` 21, `D1.diff_eq` 27, `D1.supp_card_le` 43, `D1.dH_sq_good` 60 |
| `Dist/Dist1/Prod` | 1, 2 | `D1.noiseEquiv` 22, `D1.noiseEquiv_apply` 48, `D1.iidLaw_eq_map` 52, `D1.iidLaw_apply` 83 |
| `Hellinger/Basic` | 1 | `phi` 19, `hellinger` 22, `dH` 28, `epsN` 32 |
| `Hellinger/FitCent` | 1 | `centMean` 19, `fitCent` 22 |
| `Hellinger/Reduction` | 1 | `phi_eq` 27, `phi_of_nonpos` 33, `sqrt_phi_mul_phi` 39, `affA` 86, `affB` 89, `two_sqrt_le` 91, `affA_pos` 95, `affA_le_one` 100, `affB_pos` 106, `affB_le_one` 108, `lintegral_sqrt_phi_mul` 116, `pointwise_bound` 137, `measurable_phi_comp` 179, `hellAff` 187, `hellinger_eq` 192, `lintegral_aff_eq` 197, `hellAff_eq_integral` 210, `hellAff_mem_Icc` 221, `hellinger_sq` 244, `integrable_of_unit_bound` 249, `hellinger_sq_le` 258, `fitCent_eq` 288, `sum_cent_eq_zero` 298, `ybar_model` 313, `H_id` 329, `measurable_fittedMean` 367, `measurable_trueMean` 372, `dH_sq_le` 380 |
| `LinAlg/LambdaMin` | 1, 2 | `lambdaMin` 18 |
| `LinAlg/LambdaMinEig` | 1, 2 | `dot_self_pos'` 22, `exists_eigenvector` 28, `rayleigh_eigenvalue` 39, `le_eigenvalue_of_rayleigh` 45, `rayleigh_ge_of_eigenvalues` 53, `lambdaMin_eq_min_eigenvalues` 84, `le_lambdaMin_iff` 106 |
| `LinAlg/Net` | 1, 2 | `card_separated_le` 29, `exists_net` 82, `net_lower` 131, `quad_lower_of_net` 186, `exists_net_linear` 246 |
| `LinAlg/Proj` | 1 | `colProj_least_squares` 139 |
| `LinAlg/Proj` | 1, 2 | `colSub` 26, `exists_proj` 28, `colProj` 64, `colProj_dot_symm` 66, `colProj_mulVec_mem` 71, `colProj_orth` 75, `dot_self_nonneg'` 79, `dot_self_eq_zero_iff'` 82, `colProj_mulVec_col` 85, `colProj_mul_self` 94, `colProj_symm` 100, `dot_colProj` 107, `dot_self_split` 115, `dot_sub_col_eq` 124, `colProj_isHermitian` 147, `colProj_idem` 151, `colProj_trace_eq_rank` 157 |
| `LinAlg/Ridge` | 1 | `ridgeSmoother_quad_nonneg` 113 |
| `LinAlg/Ridge` | 2 | `forms_of_loewner` 164 |
| `LinAlg/Ridge` | 1, 2 | `dot_mulVec_transpose` 24, `dot_mulVec_eq_transpose` 28, `dot_mulVec_comm` 32, `ridgeObj` 38, `ridgeSmoother` 42, `ridgeMin` 46, `ridgeObj_expand` 49, `ridgeK_symm` 64, `ridgeK_mul_inv` 67, `ridgeK_inv_symm` 70, `ridgeK_mulVec_min` 73, `ridgeSmoother_form` 78, `ridgeObj_eq` 86, `ridgeObj_min` 95, `ridgeObj_ge` 100, `ridgeSmoother_symm` 107, `dot_ASAt` 125, `quad_G1` 129, `quad_G` 133, `dot_self_nonneg''` 137, `posDef_ridge_of_posDef` 140, `posDef_G1` 147, `loewner_of_forms` 154, `padVec` 177, `padVec_apply` 179, `padVec_apply_of_notMem` 182, `sum_pad` 188, `pad_mulVec` 198, `pad_dot` 204 |
| `LinAlg/Spectral` | import | No authored declaration. |
| `LinAlg/SpectralDet` | 2 | `Dfac_ratio_le` 458 |
| `LinAlg/SpectralDet` | 1, 2 | `DW` 31, `det_Hmat_eq` 34, `det_G1_eq` 40, `Dfac_eq_DW` 43, `det_add_vecMulVec` 48, `isUnit_det_of_posDef` 61, `posDef_smul_add_one` 64, `uVal` 69, `DW_pos` 71, `DW_step` 77, `posDef_ridge_scalar` 100, `inv_eq_one_sub_smoother` 104, `ridgeObj_scalar` 128, `uVal_eq_ridge` 134, `uVal_le` 139, `uVal_exists` 145, `uVal_nonneg` 150, `posSemidef_gram'` 165, `DW_step_le` 170, `DW_step_ge` 195, `colVecM` 233, `gram_colSub` 235, `gram_colSub_insert` 242, `GapSupp` 248, `gap_step` 251, `Dset_insert_le` 279, `Dset_insert_ge` 284, `Dfac_le_of_subset` 291, `Dfac_ge_of_subset` 317, `det_smul_add_one_eq_prod` 355, `Dfac_eq_prod` 383, `eig_gram_nonneg` 403, `one_le_f` 409, `f_le` 414, `one_le_Dfac` 419, `Dfac_le_pow_card` 424, `gapSupp_of_lambdaMin` 438, `Dfac_ratio_ge` 466, `Dfac_ratio_ge'` 474, `Dfac_ratio_ge_lambdaMin` 487 |
| `Model/Data` | 1, 2 | `Data` 23, `xcol` 28, `yraw` 31, `smean` 34, `ssd` 37, `IsConstVec` 40, `retained` 45, `pret` 48, `Exceptional` 52, `xbar` 55, `ybar` 58, `dcol` 61, `sy` 64, `Xstd` 67, `ystd` 70 |
| `Model/Truth` | 2 | `TruthSeq.beff` 63 |
| `Model/Truth` | 1, 2 | `TruthSeq` 20, `TruthSeq.S0` 41, `TruthSeq.mean` 44, `TruthSeq.var` 47, `TruthSeq.sd` 50, `TruthSeq.zeta` 53, `TruthSeq.wz` 56, `TruthSeq.corr` 59, `TruthSeq.trueMean` 66, `TruthSeq.rowLaw` 70, `TruthSeq.iidLaw` 74 |
| `Posterior/Basic` | 1 | `betaOrig` 53, `sigma2Orig` 57, `fittedMean` 60 |
| `Posterior/Basic` | 1, 2 | `XSθ` 29, `lik` 32, `joint` 36, `DrawEvent` 40, `postNum` 44, `postProb` 49 |
| `Posterior/ClosedForm` | 2 | `postProb_mem_Icc` 421 |
| `Posterior/ClosedForm` | 1, 2 | `slabG` 36, `likG` 42, `slab_const` 47, `lem_slab_lintegral` 72, `Aof` 154, `DS` 157, `QS` 160, `gram_eq_Aof` 162, `XSθ_eq` 165, `slabDens_eq` 169, `lik_eq` 175, `slabG_nonneg` 185, `slab_lik_lintegral` 192, `a0_pos` 210, `b0_pos` 211, `nuPost` 214, `nuPost_pos` 216, `bPost` 220, `mS` 223, `DS_pos` 227, `QS_nonneg` 230, `bPost_pos` 233, `mS_pos` 236, `m_const` 247, `mS_eq` 269, `igDens_nonneg` 277, `uInt` 284, `joint_eq` 287, `inner_u` 292, `igMeasure` 338, `igMeasure_Ioi` 340, `WK_pos` 349, `modelPrior_nonneg` 356, `modelPrior_empty_pos` 360, `cond_law_integral` 368, `joint_lintegral` 385, `postNum_univ_eq` 396, `empty_mem_Omega` 403, `postNum_univ_pos_lt_top` 410 |
| `Posterior/Conjugacy` | 1, 2 | `lem_IGint` 23, `igDens_integral` 45 |
| `Posterior/GaussInt` | 1, 2 | `exists_orthDiag'` 25, `quad_orthDiag'` 42, `lintegral_exp_neg_diag` 50, `lintegral_exp_neg_orthDiag` 76, `lintegral_exp_neg_quad` 105, `lintegral_exp_neg_quad_shift` 147 |
| `Prior/ModelPrior` | 1, 2 | `wPrior` 20, `capK` 23, `varpi` 26, `Omega` 34, `modelPrior` 38 |
| `Prior/Slab` | 1, 2 | `a0` 24, `b0` 26, `gram` 29, `slabDens` 33, `igDens` 39 |
| `Probability/ChiSquare` | 1 | `lem_chi_a` 200 |
| `Probability/ChiSquare` | 1, 2 | `neg_log_one_sub_le` 26, `log_one_add_ge` 51, `measure_le_ofReal_of_real` 87, `subGamma_exp_ineq` 92, `subGamma_right` 109, `subGamma_left` 130, `subGamma_right_ennreal` 153, `subGamma_left_ennreal` 159, `ChiSqMgf` 172, `ChiSqMgfLe` 177, `chiSq_mgf_bound_right` 222, `chiSq_mgf_bound_left` 239, `sqrt_two_mul_two_mul` 254, `laurentMassart_upper` 261, `laurentMassart_lower` 272 |
| `Probability/ChiSquare` | import | `ChiSqMgf.toLe` 191 |
| `Probability/Gaussian` | 1, 2 | `stdGaussPi` 24, `dotProduct_self_nonneg'` 30, `stdGaussPi_eq_map` 33, `dotProduct_mulVec_mulVec_self` 40, `orthLM` 45, `orthLM_apply` 51, `orthEquiv` 54, `stdGaussPi_map_orth` 69, `stdGaussPi_map_dotProduct` 84, `gaussianReal_abs_ge_le` 122, `gaussianReal_abs_ge_le_sigma` 154, `gaussianReal_abs_gt_le_sigma` 168, `integral_gauss_exp_sq` 177, `gauss_exp_sq_lintegral` 197, `quad_orthDiag` 227, `integrable_gauss_exp_sq` 233, `integral_gauss_exp_sq'` 239, `lintegral_exp_diag` 245, `lintegral_exp_orthDiag` 261, `exists_orthDiag` 282, `mulTranspose_eq_one` 300, `orthDiag_idem` 311, `continuous_quad` 337, `chiSqMgf_proj` 344, `chiSqMgf_dotProduct_self` 375, `chiSqMgfLe_of_le_proj` 381, `lintegral_exp_le_proj` 410, `gaussianReal_abs_gt_le_sigma_of_nonneg` 434, `stdGaussPi_map_mulVec_of_mul_transpose` 452 |
| `Probability/Gaussian` | import | `anonymous@26` 26 |
| `Probability/SubExp` | 1, 2 | `two_add_sq_le_exp_add_exp_neg` 33, `SubG` 70, `chernoff_ge` 74, `pi_lintegral_exp_sum` 103, `pi_chernoff_ge` 125, `pi_chernoff_le` 134, `gauss_pow_integrand_eq` 147, `integrableOn_gauss_pow` 158, `integral_gauss_pow` 168, `SubG.neg` 188, `SubG.mono` 193, `SubG.tail_ge` 200, `SubG.tail_abs` 214, `lintegral_pow_le_of_tail` 239, `SubG.lintegral_pow_le_pos` 290, `SubG.lintegral_pow_le` 297, `SubG.lintegral_sq_le` 313, `lintegral_exp_mul_sq_eq` 386, `lintegral_exp_sq_le` 409, `exp_neg_le_quad` 471, `lintegral_exp_neg_sq_le` 488, `pi_sq_lower_tail_gen` 533, `pi_sq_upper_tail_gen` 548, `lintegral_sq_eq_one_of_integral` 571, `one_le_of_subG_sq` 580, `subG_moment_hyp` 588, `B1_1_upper` 597, `B1_1_lower` 613, `B1_lower_tail` 639, `B1_upper_tail` 655, `pi_sum_subG` 672, `B1_mean_tail` 684, `B2_lower_tail` 707, `B2_upper_tail` 723, `B2_shifted_moments` 747 |
| `Scale/Basic` | 1 | `xbar_affineY` 60, `dcol_affineY` 61 |
| `Scale/Basic` | 2 | `beff_affine` 164 |
| `Scale/Basic` | 1, 2 | `affineY` 38, `yraw_affineY` 41, `smean_affine` 44, `ssd_affine` 52, `pret_affineY` 65, `ybar_affineY` 67, `sy_affineY` 70, `ystd_affineY` 75, `isConstVec_affineY` 83, `exceptional_affineY` 89, `lik_affineY` 99, `joint_affineY` 104, `postNum_affineY` 109, `postProb_affineY` 119, `trueMean_affine` 138, `scaleY` 149, `affineY_scaleY` 151, `S0_affine` 158, `gaussianReal_map_inv_mul` 170, `rowLaw_affine` 182, `rowLaw_isProb` 211, `iidLaw_affine` 219 |
| `Scale/Basic` | import | `xcol_affineY` 40, `Xstd_affineY` 62, `retained_affineY` 64, `_root_.SmcBvs.TruthSeq.affine` 130 |
| `Scale/Hellinger` | 1 | `phi_affine` 21, `map_volume_affine` 34, `hellinger_affine` 43, `betaOrig_affineY` 86, `sigma2Orig_affineY` 92, `fittedMean_affineY` 99, `dH_affine` 117 |
| `ThmD/Companion` | 1, 2 | `SubGaussianAt` 34, `NoNearCollinearityAt` 40 |
| `ThmD/E2Raw` | 1 | `E2_raw` 20, `window_O1` 52, `supSize_le_qwin_O1` 78 |
| `ThmD/Numeric` | 1 | `log_le_four_rpow` 19, `exists_window_onset` 25, `exists_onset_six` 56 |
| `ThmD/Numeric` | 1, 2 | `exists_onset_design` 77 |
| `ThmD/Proof` | import | `density_failure_subset` 300 |
| `ThmD/Statement` | import | No authored declaration. |
| `ThmS/Consts` | 2 | `TS.Lstar_le_c0sel` 18, `TS.c0sel_nonneg` 25, `TS.c0sel_lt_of_Csel_lt` 32, `TS.half_log_le_log_p_sqrt` 55, `TS.rN_pos` 75, `TS.tendsto_logdiv` 81, `TS.tendsto_rN` 85 |
| `ThmS/Consts` | import | `TS.log_p_sqrt_le` 43, `TS.logdiv_antitone` 65, `TS.cor_item1` 90 |
| `ThmS/Proof` | 2 | `TS.PD.markov_real` 29, `TS.PD.exists_rate_index` 38 |
| `ThmS/Reduce` | 2 | `TS.PD.red` 26, `TS.PD.red_α` 28, `TS.PD.red_σ` 32, `TS.PD.red_S0` 36, `TS.PD.red_beff` 39, `TS.PD.mem_Jsel` 43, `TS.PD.red_Jsel` 49, `TS.PD.red_betaMin` 65, `TS.PD.selAssumptions_red` 78, `TS.PD.postProb_scaleY` 111, `TS.PD.exceptional_scaleY` 117, `TS.PD.postModel_scaleY` 123, `TS.PD.lossExact_red` 127, `TS.PD.measurable_scaleY` 139, `TS.PD.iidLaw_red_eq` 142, `TS.PD.outerExpLE_of_red` 147 |
| `ThmS/Summaries` | 2 | `TS.one_le_of_not_exceptional` 27, `TS.postNum_model` 34, `TS.div_le_one_aux` 44, `TS.postProb_model_mono` 48, `TS.postProb_model_add_le` 68, `TS.postProb_model_sub_le` 90, `TS.thm_item3` 106, `TS.thm_item2` 112, `TS.hpm_mpm_of_half` 129, `TS.one_sub_pip_le` 155, `TS.outer_markov` 164 |

## Additional names on older branch versions

These names occur in the requested modules on other refs and have no matching public declaration (or same-file private declaration) on the counting baseline. Their budget on main is zero. An A entry here remains protected at its branch location. A branch-only declaration with no located caller is already absent from main and supplies no deletion candidate there. In particular the older `lem_prior_b` and `lem_prior_c` are distinct from `lem_prior_c_tail`.

| Branch file and declaration | Presence | Disposition at that location | Direct callers |
|---|---|---|---|
| `Design/B2:corrMat_eq_submatrix` | g14 | Branch-only, no named caller found | No named caller in live source located. |
| `Dist/LemmaX/Constants:LX.igDens_cont` | g7 | A · branch | **g7** `Dist/LemmaX/Constants:LX.cIG_isLeast` |
| `Dist/LemmaX/Good:LX.slabMean_smul` | g7 | Branch-only, no named caller found | No named caller in live source located. |
| `Dist/LemmaX/Moment:LX.continuous_quad` | g7 | A · branch | **g7** `Dist/LemmaX/Moment:LX.Hfun_measurable` |
| `Dist/LemmaX/Moment:LX.one_sub_lam` | g7 | Branch-only, no named caller found | No named caller in live source located. |
| `LinAlg/SpectralCore:McSmooth_anti_c` | g10 | Branch-only, no named caller found | No named caller in live source located. |
| `LinAlg/SpectralCore:McSmooth_eigenvalues` | g10 | Branch-only, no named caller found | No named caller in live source located. |
| `LinAlg/SpectralCore:McSmooth_eq_ridge` | g10 | Branch-only, no named caller found | No named caller in live source located. |
| `LinAlg/SpectralCore:McSmooth_mono_cols` | g10 | A · branch | **g10** `LinAlg/SpectralCore:Msmooth_mono_cols` |
| `LinAlg/SpectralCore:McSmooth_mono_submatrix` | g10 | A · branch | **g10** `LinAlg/SpectralCore:McSmooth_mono_cols` |
| `LinAlg/SpectralCore:Msmooth_eq_resolvent` | g10 | Branch-only, no named caller found | No named caller in live source located. |
| `LinAlg/SpectralCore:Msmooth_mono_cols` | g10 | Branch-only, no named caller found | No named caller in live source located. |
| `LinAlg/SpectralCore:Qscore_ge_norm` | g10 | Branch-only, no named caller found | No named caller in live source located. |
| `LinAlg/SpectralCore:one_sub_McSmooth_ge` | g10 | Branch-only, no named caller found | No named caller in live source located. |
| `LinAlg/SpectralCore:one_sub_Msmooth_ge_inv` | g10 | Branch-only, no named caller found | No named caller in live source located. |
| `LinAlg/SpectralCore:one_sub_Msmooth_ge_one_sub_proj` | g10 | Branch-only, no named caller found | No named caller in live source located. |
| `LinAlg/SpectralCore:posDef_resolvent` | g10 | A · branch | **g10** `LinAlg/SpectralCore:Msmooth_eq_resolvent` |
| `Prior/Lemmas:lem_prior_b` | g10 | Branch-only, no named caller found | No named caller in live source located. |
| `Prior/Lemmas:lem_prior_c` | g10 | Branch-only, no named caller found | No named caller in live source located. |
| `ThmS/Design:TS.PD.gram_floor_one` | g15 | A · branch | **g15** `ThmS/Design:TS.PD.design_step` |
| `ThmS/FD/Chi:TS.lm_le_two_three` | g15 | Branch-only, no named caller found | No named caller in live source located. |
| `ThmS/FD/Frame:TS.mem_Omega_iff` | g9 | Branch-only, no named caller found | No named caller in live source located. |
| `ThmS/FD/GoodG12:TS.one_le_log_of_three_le` | g15 | A · branch | **g15** `ThmS/FD/GoodG12:TS.chi_thr_le, TS.g1_bad_le, TS.g2_bad_le` · `ThmS/FD/GoodG34:TS.g3_bad_le, TS.g4_bad_le, TS.g4_thr_le` |
| `ThmS/FD/Main:TS.Z_expect` | g18 | A · branch | **g18** `ThmS/FD/Main:TS.thmFD` |
| `ThmS/FD/OnGood:TS.Qc_eq` | g15 | A · branch | **g15** `ThmS/FD/OnGood:TS.onGood_b, TS.onGood_c` |
| `ThmS/FD/OnGood:TS.proj_mu` | g15 | A · branch | **g15** `ThmS/FD/OnGood:TS.resid_eq` |
| `ThmS/FD/OnGood:TS.sq_nn` | g15 | A · branch | **g15** `ThmS/FD/OnGood:TS.onGood_En, TS.onGood_c, TS.onGood_d` |
| `ThmS/FD/OnGood:TS.yc_add` | g15 | A · branch | **g15** `ThmS/FD/OnGood:TS.onGood_a, TS.resid_eq` |
| `ThmS/FD/Super:TS.fd_one_le_log` | g15 | A · branch | **g15** `ThmS/FD/Main:TS.m_inv_sqrt_le_rN, TS.m_logtail` · `ThmS/FD/SuperExp:TS.ups_expect` |
| `ThmS/FD/Threshold:TS.m_one_le_log` | g15 | A · branch | **g15** `ThmS/FD/Threshold:TS.m_eps_le, TS.m_ev_q` |

## Branch groups used in the tables

The numbers below are the ref IDs in the snapshot table. A range includes both endpoints. Each group identifies every ref on which that specific caller or import was found.

| Group | Ref IDs |
|---|---|
| g1 | 0, 3–5, 9–10, 29 |
| g2 | 0–1, 3–10, 25–29 |
| g3 | 27 |
| g4 | 0–1, 3–29 |
| g5 | 3, 25–26 |
| g6 | 0–1, 3–16, 18–29 |
| g7 | 1, 4–8, 13–14, 17, 19, 22, 25–28 |
| g8 | 0, 3, 9–12, 15–16, 18, 20–21, 23–24, 29 |
| g9 | 1, 4–8, 13–14, 19, 22, 25–28 |
| g10 | 1, 4–8, 12–13, 17, 19, 22, 25–28 |
| g11 | 1, 4–8, 11–15, 17, 22, 25–28 |
| g12 | 0, 3, 9–11, 13, 15–16, 18, 20–21, 23–24, 29 |
| g13 | 0, 3, 9–10, 16, 18–21, 23–24, 29 |
| g14 | 1, 4–8, 12, 14, 17, 19, 22, 25–28 |
| g15 | 1, 4–8, 12, 14, 19, 22, 25–28 |
| g16 | 10 |
| g17 | 0–1, 3–12, 14, 16, 18–29 |
| g18 | 13, 15 |

</details>
