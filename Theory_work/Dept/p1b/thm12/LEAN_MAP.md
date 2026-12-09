# Paper-to-Lean map for Theorems 1 and 2

The six signed mains reach **91 Lean files**. Thm 1 alone accounts for **5,981 / 5,124** raw/code lines, Thm 2 alone for **6,080 / 4,902**, and their intersection for **10,047 / 7,703**. Cor 2G is an independent import overlay. A line can belong to its closure and either theorem.

Lean source tree `d83b433c513f`. Tags `lean-thm1-short` (6537ab44bbc8) and `lean-thm2-short` (6537ab44bbc8) agree on the two proofs. Since those tags, the working tree added the Cor2G directory and changed one documentation line in each of ThmD/Companion, ThmS/Proof and ThmS/Statement. The proof declarations, source line numbers and line totals for the two theorems agree with the tags.

## Statement locks

The guard is `Lean/scripts/statement_guard.sh`. Its strict files are `lean-toolchain`, `lakefile.toml`, `lake-manifest.json`, `SmcBvs/ThmD/Statement.lean` and `SmcBvs/ThmS/Statement.lean` under `Lean/`. The six locked theorem headers live in `ThmD/Proof.lean` and `ThmS/Proof.lean`. The definitions in their elaborated types are covered as well. Baselines are `Lean/tasks/SHORT/guard/{BASELINE_INFO,files.sha256,headers.txt,elab.txt}`. Definition hosts listed in files.sha256 include Assumptions/Basic, Design/B2, Hellinger/Basic, LinAlg/LambdaMin, Model/Data, Model/Truth, Posterior/Basic, Prior/ModelPrior, Prior/Slab and ThmD/Companion.

Stored strict hashes compared with LF Git blobs at this snapshot. Differing strict files: `SmcBvs/ThmS/Statement.lean`. The ThmS statement edit updates a paper label in a doc comment. The guard checks the entire file. The two `Lean/verify/THM{1,2}_SHORT_FABLE.md` reports record the short-tag verification. This inventory did not rebuild Lean or rerun the elaborated guard.

## Import budgets

Each cell gives raw / code lines. The repository counter removes blank lines and nested comments for code lines. The proof roots are `SmcBvs.ThmD.Proof`, `SmcBvs.ThmS.Proof` and `SmcBvs.Cor2G.Proof`. Each closure follows transitive project imports once per file. It excludes Mathlib, build outputs and archives. File reachability does not measure which declarations a theorem uses.

| Directory under SmcBvs | All | Thm 1 only | Thm 2 only | Both | Neither theorem | Cor 2G overlay |
|---|---|---|---|---|---|---|
| ThmD | 950 / 717 | 443 / 362 | 0 / 0 | 199 / 126 | 308 / 229 | 642 / 488 |
| ThmS | 6,080 / 4,902 | 0 / 0 | 6,080 / 4,902 | 0 / 0 | 0 / 0 | 6,080 / 4,902 |
| Dist | 7,329 / 6,215 | 5,016 / 4,345 | 0 / 0 | 2,313 / 1,870 | 0 / 0 | 7,329 / 6,215 |
| Design | 2,288 / 1,788 | 0 / 0 | 0 / 0 | 2,266 / 1,786 | 22 / 2 | 2,266 / 1,786 |
| Probability | 1,720 / 1,406 | 0 / 0 | 0 / 0 | 1,720 / 1,406 | 0 / 0 | 1,720 / 1,406 |
| LinAlg | 1,874 / 1,382 | 0 / 0 | 0 / 0 | 1,874 / 1,382 | 0 / 0 | 1,874 / 1,382 |
| Hellinger | 449 / 340 | 389 / 314 | 0 / 0 | 60 / 26 | 0 / 0 | 449 / 340 |
| Posterior | 715 / 525 | 0 / 0 | 0 / 0 | 715 / 525 | 0 / 0 | 715 / 525 |
| Prior | 449 / 344 | 0 / 0 | 0 / 0 | 449 / 344 | 0 / 0 | 449 / 344 |
| Scale | 365 / 259 | 133 / 103 | 0 / 0 | 232 / 156 | 0 / 0 | 365 / 259 |
| Size | 9 / 0 | 0 / 0 | 0 / 0 | 0 / 0 | 9 / 0 | 0 / 0 |
| **Requested directories** | 22,228 / 17,878 | 5,981 / 5,124 | 6,080 / 4,902 | 9,828 / 7,621 | 339 / 231 | 21,889 / 17,647 |
| Model | 150 / 53 | 0 / 0 | 0 / 0 | 150 / 53 | 0 / 0 | 150 / 53 |
| Assumptions | 69 / 29 | 0 / 0 | 0 / 0 | 69 / 29 | 0 / 0 | 69 / 29 |
| Cor2G | 26,263 / 21,989 | 0 / 0 | 0 / 0 | 0 / 0 | 26,263 / 21,989 | 26,263 / 21,989 |
| **All project directories** | 48,710 / 39,949 | 5,981 / 5,124 | 6,080 / 4,902 | 10,047 / 7,703 | 26,602 / 22,220 | 48,371 / 39,718 |

Thm 1 total: 66 files, 16,028 / 12,827. Thm 2 total: 74 files, 16,127 / 12,605. The union is 91 files, 22,108 / 17,729. Cor 2G reaches 115 files, 48,371 / 39,718, including 88 files, 21,889 / 17,647 from the requested directories. The standalone aggregate import file `Lean/SmcBvs.lean` is outside these directories.

## Paper blocks and their declarations

Paths in these tables are relative to `Lean/SmcBvs/`. L is the declaration’s current source line, followed by its code-line count in parentheses. Each row identifies declarations carrying that paper argument. A declaration can serve several rows. The mappings use the verified short handoff and the live declaration inventory. Paper lines refer to the current appendix files, so old working-proof numbers such as B.5 are unnecessary for locating a result.

### §A.1 · Setting, notation and shared tools

| Paper lines and block | Lean file, declaration, line (code lines) | Correspondence |
|---|---|---|
| A0_preliminaries 27–42 · section guide | — | Section guide and inputs. |
| A0a 7–30 · truth, law, support, standardised effects | `Model/Truth.lean` — `TruthSeq` L20 (7), `TruthSeq.trueMean` L66 (1), `TruthSeq.rowLaw` L70 (2), `TruthSeq.iidLaw` L74 (1), `TruthSeq.S0` L41 (1), `TruthSeq.zeta` L53 (1), `TruthSeq.beff` L63 (1) | Direct counterpart. |
| A0a 31–56 · posterior, fitted density, summaries and rates | `Posterior/Basic.lean` — `postProb` L49 (2), `betaOrig` L53 (2), `sigma2Orig` L57 (1), `fittedMean` L60 (2)<br>`ThmS/Statement.lean` — `postModel` L84 (1), `pip` L87 (1), `IsHPM` L95 (1), `mpm` L90 (2), `rN` L48 (1)<br>`Hellinger/Basic.lean` — `phi` L19 (1), `hellinger` L22 (4), `dH` L28 (2), `epsN` L32 (1) | Direct counterpart. |
| A0a 57–68 · windows, exceptional data | `ThmD/Companion.lean` — `SubGaussianAt` L34 (4), `NoNearCollinearityAt` L40 (3)<br>`ThmS/Statement.lean` — `nWindow` L57 (3)<br>`Model/Data.lean` — `Exceptional` L52 (1) | Direct counterpart. |
| A0b 3–121 · notation tables 9–12 | `Model/Data.lean` — `Data` L23 (1), `retained` L45 (1), `pret` L48 (1), `Xstd` L67 (1), `ystd` L70 (1)<br>`Prior/ModelPrior.lean` — `wPrior` L20 (1), `varpi` L26 (2), `modelPrior` L38 (1)<br>`LinAlg/SpectralCore.lean` — `Hmat` L34 (1), `Dfac` L37 (1), `Msmooth` L44 (1), `Qscore` L40 (2)<br>`Design/B2.lean` — `E1` L281 (2), `E2` L287 (4), `mcut` L40 (3) | Index of definitions. The detailed rows below locate the associated lemmas. |
| A0b 122–156 and A0t 6–20 · three scales, domain, thresholds, standing notation | `Posterior/Basic.lean` — `betaOrig` L53 (2), `sigma2Orig` L57 (1)<br>`Model/Data.lean` — `sy` L64 (1), `dcol` L61 (1), `Exceptional` L52 (1)<br>`ThmS/Statement.lean` — `nWindow` L57 (3)<br>`Design/B2.lean` — `qwin` L36 (1) | Direct counterpart. |
| A0t 22–41 · A2:slab, completed square | `Posterior/ClosedForm.lean` — `lem_slab_lintegral` L72 (70)<br>`Posterior/Conjugacy.lean` — `lem_IGint` L23 (21)<br>`Posterior/GaussInt.lean` — `lintegral_exp_neg_quad` L105 (40)<br>`LinAlg/SpectralCore.lean` — `J_eq_Qscore_add` L191 (9) | Direct counterpart. |
| A0t 42–63 · A2:closedform, prior normalisation | `Dist/LemmaX/P1.lean` — `LX.post_model_eq` L48 (56)<br>`Posterior/ClosedForm.lean` — `joint_lintegral` L385 (6)<br>`Prior/ModelPrior.lean` — `wPrior` L20 (1), `varpi` L26 (2), `modelPrior` L38 (1) | Lean takes the finite model weights directly. |
| A0t 64–77 · A2:invariance | `Scale/Basic.lean` — `postProb_affineY` L119 (4), `iidLaw_affine` L219 (10)<br>`Model/Data.lean` — `Xstd` L67 (1) | Response reduction is explicit. Design standardisation is built into the data definition. |
| A0t 78–112 · A2:smoother (a)–(e) | `LinAlg/SpectralCore.lean` — `Msmooth` L44 (1), `Qscore` L40 (2), `Qscore_eq_dot` L151 (4), `Qscore_eq_J_at_min` L170 (6), `Msmooth_le_scaled_proj` L311 (3), `Msmooth_ge_proj_of_lambdaMin` L522 (4), `Msmooth_ge_proj_of_gram` L464 (27), `Qscore_antitone_cols` L384 (4)<br>`LinAlg/SpectralDet.lean` — `Dfac_eq_prod` L383 (13), `Dfac_le_pow_card` L424 (13), `Dfac_ratio_le` L458 (5), `Dfac_ratio_ge_lambdaMin` L487 (6), `Dfac_ge_of_subset` L317 (30), `DW_step_le` L170 (23), `DW_step_ge` L195 (30) | The literal resolvent helper was removed. The determinant comparison uses rank-one updates (R3). |
| A0t 113–143 · A0t:condlaw, both scales | `Posterior/ClosedForm.lean` — `inner_u` L292 (44), `cond_law_integral` L368 (15), `igMeasure` L338 (1)<br>`Dist/LemmaX/CondLaw.lean` — `LX.slabG_mul_likG_eq` L123 (35), `LX.cond_theta` L292 (36)<br>`Dist/LemmaX/P1Aux.lean` — `LX.twoB_Qc` L16 (3) | Integral and per-model forms of the Gaussian and inverse-gamma calculations. |
| A0t 144–156 · A0t:ridgefit | `LinAlg/SpectralCore.lean` — `Qscore_eq_dot` L151 (4), `Qscore_ge_proj` L321 (3), `one_sub_Msmooth_le_of_lambdaMin` L528 (5) | Direct counterpart. |
| A0t 157–180 · A0t:det | `LinAlg/SpectralCore.lean` — `Msmooth_symm` L214 (2), `Qscore_eq_dot` L151 (4)<br>`LinAlg/SpectralDet.lean` — `Dfac_eq_prod` L383 (13)<br>`ThmS/FD/Under.lean` — `TS.signal_lower` L311 (41) | Related spectral identities and the projected-signal application of (b). No standalone match located for the full inverse/determinant/ones-vector identity in (a). |
| A0t 181–208 · A0t:mix | `Dist/LemmaX/ContrastMarg.lean` — `LX.mgen` L22 (3), `LX.inner_gen` L97 (67), `LX.lintegral_mgen` L181 (39)<br>`Dist/LemmaX/P1.lean` — `LX.lemNum` L216 (44) | Contrast marginal, unit integral and its expectation application. |
| A0t 209–238 · A2:weights (a)–(d) | `Prior/Lemmas.lean` — `wPrior_ratio_le` L356 (10), `qPrior_succ_mul` L70 (17), `qPrior_le_pow` L103 (29), `lem_prior_e` L339 (15)<br>`Design/B2.lean` — `mcut` L40 (3), `window_min_le` L148 (15)<br>`ThmS/FD/Defs.lean` — `TS.msharp` L41 (1)<br>`ThmS/FD/SizeTail.lean` — `TS.prior_tail_msharp` L98 (51)<br>`ThmS/FD/Frame.lean` — `TS.msharp_add_le` L176 (55) | Lean uses the Thm 1 cutoff at t = 0 (R4). |
| A0t 239–254 · A0t:weights | `Prior/Lemmas.lean` — `qPrior_le_pow` L103 (29), `lem_prior_c_tail` L170 (15), `wPrior_ge` L187 (11), `lem_prior_d` L200 (18) | Direct counterpart. |
| A0t 255–272 · A2:summaries (1)–(3) | `ThmS/Summaries.lean` — `TS.postProb_model_sub_le` L90 (14), `TS.hpm_mpm_of_half` L129 (24), `TS.one_sub_pip_le` L155 (7), `TS.outer_markov` L164 (8) | Direct counterpart. |
| A0t 273–289 · A2:chisq (a),(b) | `ThmS/FD/Chi.lean` — `TS.chi_upper` L53 (18), `TS.chi_trunc` L74 (55)<br>`Probability/ChiSquare.lean` — `laurentMassart_upper` L261 (9) | Tail and truncated-moment forms. |
| A0t 290–313 · A2:scalar (i)–(iv) | `Probability/SubExp.lean` — `SubG.tail_ge` L200 (11), `SubG.tail_abs` L214 (16), `SubG.lintegral_pow_le` L297 (14), `one_le_of_subG_sq` L580 (7), `B1_1_upper` L597 (14), `B1_1_lower` L613 (14)<br>`Design/B1.lean` — `B1a_one_le` L207 (3) | Direct counterpart. |
| A0t 314–332 · A2:sampvar | `Design/B1.lean` — `B1a_col` L134 (51), `B1a_prob` L188 (17)<br>`Design/B2.lean` — `E1` L281 (2) | Direct counterpart. |
| A0t 333–378 · A2:isometry | `Design/B2.lean` — `E2_of_net` L598 (39), `Qemp_lower_of_net` L545 (32), `exists_netQ` L513 (28)<br>`LinAlg/Net.lean` — `exists_net` L82 (37), `net_lower` L131 (50), `quad_lower_of_net` L186 (55)<br>`Probability/SubExp.lean` — `B2_lower_tail` L707 (13), `B2_upper_tail` L723 (20), `B2_shifted_moments` L747 (87)<br>`Design/LDes.lean` — `Edes_prob_sample` L506 (31) | Direct counterpart. |
| A0c 11–15 · lem:B-post | `ThmS/Summaries.lean` — `TS.postProb_model_sub_le` L90 (14), `TS.hpm_mpm_of_half` L129 (24), `TS.one_sub_pip_le` L155 (7), `TS.outer_markov` L164 (8) | Crosswalk to A2:summaries. |
| A0c 17–28 · lem:B-score | `Dist/LemmaX/P1.lean` — `LX.post_model_eq` L48 (56)<br>`Posterior/ClosedForm.lean` — `joint_lintegral` L385 (6), `cond_law_integral` L368 (15)<br>`LinAlg/SpectralCore.lean` — `Qscore_antitone_cols` L384 (4), `one_sub_Msmooth_le_of_lambdaMin` L528 (5)<br>`LinAlg/SpectralDet.lean` — `Dfac_eq_prod` L383 (13), `Dfac_le_pow_card` L424 (13), `Dfac_ratio_le` L458 (5), `Dfac_ratio_ge_lambdaMin` L487 (6), `Dfac_ge_of_subset` L317 (30), `DW_step_le` L170 (23), `DW_step_ge` L195 (30)<br>`Scale/Basic.lean` — `postProb_affineY` L119 (4), `iidLaw_affine` L219 (10) | Crosswalk to the closed form, spectral, affine and conditional-law rows. |
| A0c 30–93 · lem:B-scale (a)–(f) | `Scale/Basic.lean` — `_root_.SmcBvs.TruthSeq.affine` L130 (5), `affineY_scaleY` L151 (5), `postProb_affineY` L119 (4), `exceptional_affineY` L89 (4), `iidLaw_affine` L219 (10), `S0_affine` L158 (4)<br>`Scale/Hellinger.lean` — `dH_affine` L117 (12), `hellinger_affine` L43 (38) | Direct counterpart. |
| A0c 95–155 · lem:B-hell | `Hellinger/Basic.lean` — `hellinger` L22 (4), `dH` L28 (2)<br>`Hellinger/Reduction.lean` — `phi_eq` L27 (5), `hellinger_sq_le` L258 (24), `H_id` L329 (32), `dH_sq_le` L380 (6)<br>`Hellinger/FitCent.lean` — `fitCent` L22 (1), `centMean` L19 (1)<br>`Dist/Dist1/Pointwise.lean` — `D1.dH_sq_good` L60 (73), `D1.diff_eq` L27 (15), `D1.supp_card_le` L43 (16), `D1.muVec_eq_centMean` L21 (4) | Direct counterpart. |
| A0e 6–26 and 55–211 · lem:B-des = prop:B-conc | `Design/B2.lean` — `E1` L281 (2), `E2` L287 (4), `E2_of_net` L598 (39), `Qemp_lower_of_net` L545 (32), `exists_netQ` L513 (28), `gram_floor_one` L342 (93), `gram_floor` L439 (8), `ND_of_Edes` L807 (9), `Edes` L293 (2)<br>`Design/B1.lean` — `B1a_col` L134 (51), `B1a_prob` L188 (17), `B1a_one_le` L207 (3)<br>`Probability/SubExp.lean` — `SubG.tail_ge` L200 (11), `SubG.tail_abs` L214 (16), `SubG.lintegral_pow_le` L297 (14), `one_le_of_subG_sq` L580 (7), `B1_1_upper` L597 (14), `B1_1_lower` L613 (14), `B2_lower_tail` L707 (13), `B2_upper_tail` L723 (20), `B2_shifted_moments` L747 (87)<br>`LinAlg/Net.lean` — `exists_net` L82 (37), `net_lower` L131 (50), `quad_lower_of_net` L186 (55)<br>`Design/LDes.lean` — `Edes_prob_sample` L506 (31)<br>`Design/BR.lean` — `BR_E` L62 (13), `EdesPlus` L314 (2), `EdesPlus_prob_sample5` L277 (25), `ldes_window` L407 (89), `DesConclusions` L377 (18) | Variance, isometry, signal energy, Gram floors, window, determinant and ND conclusions. |
| A0e 27–31 · lem:B-aux-subg | `Probability/SubExp.lean` — `SubG.tail_ge` L200 (11), `SubG.tail_abs` L214 (16), `SubG.lintegral_pow_le` L297 (14), `one_le_of_subG_sq` L580 (7), `B1_1_upper` L597 (14), `B1_1_lower` L613 (14)<br>`Design/B1.lean` — `B1a_one_le` L207 (3) | Crosswalk to A2:scalar. |
| A0e 33–53 and 213–215 · lem:B-window and level M = 1 | `Design/B2.lean` — `Cq` L33 (1), `qwin` L36 (1), `mcut` L40 (3), `window_min_le` L148 (15)<br>`ThmD/Numeric.lean` — `exists_window_onset` L25 (30), `exists_onset_six` L56 (20), `log_le_four_rpow` L19 (5)<br>`ThmD/Companion.lean` — `SubGaussianAt` L34 (4), `NoNearCollinearityAt` L40 (3) | Direct counterpart. |
| A0i 10–14 · lem:B-aux-det | `LinAlg/SpectralDet.lean` — `Dfac_eq_prod` L383 (13), `Dfac_le_pow_card` L424 (13), `Dfac_ratio_le` L458 (5), `Dfac_ratio_ge_lambdaMin` L487 (6), `Dfac_ge_of_subset` L317 (30), `DW_step_le` L170 (23), `DW_step_ge` L195 (30)<br>`ThmS/FD/Under.lean` — `TS.signal_lower` L311 (41) | Crosswalk to A0t:det (see limitation above) and A2:smoother(e). |
| A0i 16–18 · lem:B-aux-chi | `ThmS/FD/Chi.lean` — `TS.chi_upper` L53 (18), `TS.chi_trunc` L74 (55)<br>`Probability/ChiSquare.lean` — `laurentMassart_upper` L261 (9) | Crosswalk to A2:chisq. |
| A0i 20–23 · lem:B-aux-prior | `Prior/Lemmas.lean` — `wPrior_ratio_le` L356 (10), `wPrior_succ_mul` L50 (19) | Crosswalk to weight ratios. |
| A0i 25–28 · lem:B-aux-tail | `Prior/Lemmas.lean` — `qPrior_le_pow` L103 (29), `lem_prior_c_tail` L170 (15), `wPrior_ge` L187 (11), `lem_prior_e` L339 (15) | Crosswalk to the weight sum, tail and superset count. |
| A0i 30–32 · lem:B-aux-mix | `Dist/LemmaX/ContrastMarg.lean` — `LX.mgen` L22 (3), `LX.lintegral_mgen` L181 (39) | Crosswalk to A0t:mix. |

### §A.2 · A1_thm1.tex

| Paper lines and block | Lean file, declaration, line (code lines) | Correspondence |
|---|---|---|
| 10–38 · conventions and model | `Model/Data.lean` — `Exceptional` L52 (1)<br>`Posterior/Basic.lean` — `postProb` L49 (2)<br>`Hellinger/Basic.lean` — `dH` L28 (2)<br>`ThmD/Companion.lean` — `SubGaussianAt` L34 (4), `NoNearCollinearityAt` L40 (3) | Direct counterpart. |
| 39–66 · fixed design, E/C/ND and cutoff | `Dist/LemmaX/Core.lean` — `LX.Setting` L103 (11)<br>`Design/B2.lean` — `mcut` L40 (3)<br>`Dist/LemmaX/Constants.lean` — `LX.Par` L19 (10) | Direct counterpart. |
| 67–87 · ridge quadratic forms | `LinAlg/SpectralCore.lean` — `McSmooth_one` L146 (3), `QcScore_eq_Jc_min` L107 (3), `McSmooth_posSemidef` L282 (5), `McSmooth_le_proj` L295 (8), `QcScore_mono_c` L349 (11), `QcScore_antitone_cols` L378 (4) | Direct counterpart. |
| 89–118 · constants, onset and sandwich | `Dist/LemmaX/Constants.lean` — `LX.Par.C` L75 (1), `LX.exists_n0` L149 (105) | Existential witnesses differ. The handoff records C_X at A = 1 as 10,344 on paper and 12,672 in Lean. |
| 119–145 · fixed-design lemma and proof setup | `Dist/LemmaX.lean` — `lemmaX` L235 (15)<br>`Dist/LemmaX/Core.lean` — `LX.Setting` L103 (11)<br>`Dist/LemmaX/Constants.lean` — `LX.Par` L19 (10), `LX.exists_n0` L149 (105)<br>`LinAlg/SpectralCore.lean` — `Qscore` L40 (2) | Direct counterpart. |
| 146–161 · core step 1, signal and noise | `Dist/LemmaX/Noise.lean` — `LX.noise_consequences` L423 (4), `LX.NoiseCons` L162 (10)<br>`Dist/LemmaX/Contrast.lean` — `LX.sy_sq_eq` L69 (9), `LX.exists_contrastBasis` L125 (54) | Direct counterpart. |
| 162–199 · core step 2, noise event | `Dist/LemmaX/Noise.lean` — `LX.NoiseEv` L26 (8), `LX.noise_prob` L38 (114)<br>`Dist/LemmaX/NoiseAux.lean` — `LX.tail_N1` L35 (34)<br>`Probability/ChiSquare.lean` — `lem_chi_a` L200 (20), `laurentMassart_upper` L261 (9) | Direct counterpart. |
| 200–227 · core step 3, models above m | `Dist/LemmaX/SizeTail.lean` — `LX.F1ev` L23 (4), `LX.F1_prob` L30 (42), `LX.sizeTail_det` L75 (147)<br>`Dist/LemmaX/P1.lean` — `LX.lemNum` L216 (44), `LX.thmTa` L109 (94)<br>`Dist/LemmaX/Core.lean` — `LX.lemDenRho` L642 (41), `LX.den_analytic` L542 (83), `LX.window_ineq` L482 (56)<br>`Dist/LemmaX/SizeAux.lean` — `LX.prior_tail_le` L23 (44) | Lean obtains the true-model denominator by a window integral. The paper uses the Gamma bound. |
| 228–272 · core step 4, intermediate sizes | `Dist/LemmaX/Moment.lean` — `LX.mid_det` L142 (125), `LX.mid_prob` L1176 (144), `LX.BF_pointwise` L453 (96), `LX.layer_sum` L657 (107), `LX.tau_sum` L941 (97), `LX.F2ev` L30 (3), `LX.Vsum` L25 (3) | Direct counterpart. |
| 273–295 · core step 5, small models losing signal | `Dist/LemmaX/Far.lean` — `LX.far_det` L22 (186)<br>`Dist/LemmaX/FarAux.lean` — `LX.gain_arith` L123 (40), `LX.Qc_ge_far` L49 (32) | Direct counterpart. |
| 296–330 · core step 6, remaining models | `Dist/LemmaX/Good.lean` — `LX.good_center` L91 (41), `LX.good_scale` L238 (50), `LX.good_v` L325 (92), `LX.good_cond` L534 (79), `LX.good_notbad` L450 (72)<br>`Dist/LemmaX/CondLaw.lean` — `LX.igMeasure_tail` L51 (65), `LX.cond_theta` L292 (36) | Direct counterpart. |
| 331–336 · core step 7, conclusion | `Dist/LemmaX.lean` — `lemmaX` L235 (15), `LX.lemmaX_setting` L157 (69), `LX.postProb_bad_le` L101 (54), `LX.postProb_le_of_slices` L69 (28) | Direct counterpart. |
| 338–397 · contraction, constants, conditioning on the design | `Dist/Dist1.lean` — `dist1_good` L79 (179), `D1.supSize_eq_S0_card` L52 (4), `D1.not_size_of_not_badX` L59 (17)<br>`Dist/Dist1/Noise.lean` — `D1.noise_mean_tail` L22 (40), `D1.const_y_null` L65 (46)<br>`Dist/LemmaX.lean` — `lemmaX` L235 (15) | Direct counterpart. |
| 398–410 · measurability and Fubini | `Dist/Dist1/Prod.lean` — `D1.noiseEquiv` L22 (25), `D1.iidLaw_eq_map` L52 (29)<br>`Dist/Dist1/Meas.lean` — `D1.meas_badX` L228 (31), `D1.meas_postProb_badX` L261 (7)<br>`Dist/Dist1/Numeric.lean` — `D1.postProb_mono` L42 (10) | Direct counterpart. |
| 411–429 · pointwise transfer to the population | `ThmD/E2Raw.lean` — `E2_raw` L20 (29), `window_O1` L52 (23), `supSize_le_qwin_O1` L78 (18)<br>`Hellinger/Basic.lean` — `hellinger` L22 (4), `dH` L28 (2)<br>`Hellinger/Reduction.lean` — `phi_eq` L27 (5), `hellinger_sq_le` L258 (24), `H_id` L329 (32), `dH_sq_le` L380 (6)<br>`Hellinger/FitCent.lean` — `fitCent` L22 (1), `centMean` L19 (1)<br>`Dist/Dist1/Pointwise.lean` — `D1.dH_sq_good` L60 (73), `D1.diff_eq` L27 (15), `D1.supp_card_le` L43 (16), `D1.muVec_eq_centMean` L21 (4) | Current paper and Lean both use the design isometry. The old standalone transfer lemma is absent. |
| 430–442 · posterior and probability bounds | `Dist/Dist1.lean` — `dist1_good` L79 (179), `D1.supSize_eq_S0_card` L52 (4), `D1.not_size_of_not_badX` L59 (17)<br>`Dist/Dist1/Noise.lean` — `D1.noise_mean_tail` L22 (40), `D1.const_y_null` L65 (46) | Direct counterpart. |
| 444–454 · second-moment remark | `ThmD/E2Raw.lean` — `E2_raw` L20 (29), `window_O1` L52 (23), `supSize_le_qwin_O1` L78 (18)<br>`Dist/Dist1/Pointwise.lean` — `D1.dH_sq_good` L60 (73) | These prove the inequality and its window on the chosen proof route. The alternate sufficient hypothesis is a paper remark. |
| 456–494 · constants, dependence and arithmetic | `ThmD/Proof.lean` — `thm_th_dist_window` L45 (209), `thm_th_dist` L269 (28)<br>`ThmD/Numeric.lean` — `exists_onset_design` L77 (51)<br>`Dist/LemmaX/Constants.lean` — `LX.Par.C` L75 (1), `LX.exists_n0` L149 (105) | Direct counterpart. |
| 500–503 · step 0, window | `ThmD/Proof.lean` — `thm_th_dist_window` L45 (209)<br>`Design/B2.lean` — `Cq` L33 (1), `qwin` L36 (1), `mcut` L40 (3), `window_min_le` L148 (15)<br>`ThmD/Numeric.lean` — `exists_window_onset` L25 (30), `exists_onset_six` L56 (20), `log_le_four_rpow` L19 (5)<br>`ThmD/Companion.lean` — `SubGaussianAt` L34 (4), `NoNearCollinearityAt` L40 (3) | Inside ThmD/Proof.lean L61–92. |
| 504–513 · step 1, affine reduction | `ThmD/Proof.lean` — `thm_th_dist_window` L45 (209)<br>`Scale/Basic.lean` — `_root_.SmcBvs.TruthSeq.affine` L130 (5), `affineY_scaleY` L151 (5), `postProb_affineY` L119 (4), `exceptional_affineY` L89 (4), `iidLaw_affine` L219 (10), `S0_affine` L158 (4)<br>`Scale/Hellinger.lean` — `dH_affine` L117 (12), `hellinger_affine` L43 (38) | Inside ThmD/Proof.lean L93–120 and 179–245. |
| 514–521 · step 2, level | `ThmD/Proof.lean` — `thm_th_dist_window` L45 (209)<br>`Dist/Dist1.lean` — `dist1_good` L79 (179) | Inside ThmD/Proof.lean L125–156. |
| 522–525 · step 3, bad event | `ThmD/Proof.lean` — `thm_th_dist_window` L45 (209)<br>`Dist/Dist1.lean` — `dist1_good` L79 (179) | Inside ThmD/Proof.lean L157–178. |
| 526–537 · step 4, design | `ThmD/Proof.lean` — `thm_th_dist_window` L45 (209)<br>`Design/BR.lean` — `ldes_window` L407 (89) | Inside ThmD/Proof.lean L122–124 and 136–156. |
| 538–570 · step 5, union and numerical absorption | `ThmD/Proof.lean` — `thm_th_dist_window` L45 (209)<br>`ThmD/Numeric.lean` — `exists_onset_design` L77 (51) | Inside ThmD/Proof.lean L247–267. |
| 572–583 · each clause alone | `ThmD/Proof.lean` — `density_failure_subset` L300 (7), `thm_th_dist_window_density` L310 (17), `thm_th_dist_density` L330 (15) | The named corollaries give the density projection. The size-only projection is event monotonicity. |
| 585–605 · uniqueness of the sparse triple | — | Paper complement, outside the six locked mains. |
| 607–613 · almost-sure form | — | Paper complement via Borel–Cantelli. |
| 615–628 · Corollary 2(i), candidate restriction | `ThmD/Proof.lean` — `thm_th_dist` L269 (28) | Application after restriction in the paper. The short Lean release has no standalone proof of this corollary. |

### §A.3 · A2_thm2.tex

| Paper lines and block | Lean file, declaration, line (code lines) | Correspondence |
|---|---|---|
| 3–30 · statement, constants and plan | `ThmS/Proof.lean` — `thm_th_select` L64 (111), `cor_fixed_effects` L189 (30)<br>`ThmS/Statement.lean` — `j0sel` L33 (1), `Cstar` L36 (2), `c0sel` L41 (2), `Csel` L45 (1), `nWindow` L57 (3)<br>`Design/B2.lean` — `Cq` L33 (1) | Direct counterpart. |
| 31–107 · A2:design (o),(i) | `Design/BR.lean` — `ldes_window` L407 (89), `EdesPlus_prob_sample5` L277 (25), `card_le_qwin` L352 (21)<br>`ThmD/Numeric.lean` — `exists_onset_design` L77 (51)<br>`Design/B1.lean` — `B1b_retained` L241 (6), `B1b_pret` L249 (2), `B1b_theta_ne_zero_iff` L253 (4)<br>`ThmS/Design.lean` — `TS.PD.card_union_le_qwin` L51 (28) | Direct counterpart. |
| A2:design (ii), A2:snr at 73–78 | `Design/BR.lean` — `BR_E` L62 (13) | Lean uses the signal-energy event with M_E = 2κ̄ (R1). The paper’s SNR subargument is bypassed. |
| A2:design (iii),(iv), identity B.1 and size check at 80–100 | `Design/B2.lean` — `gram_floor_one` L342 (93), `gram_floor` L439 (8), `ND_of_Edes` L807 (9), `mcut` L40 (3), `window_min_le` L148 (15)<br>`ThmS/FD/Defs.lean` — `TS.msharp` L41 (1)<br>`ThmS/FD/SizeTail.lean` — `TS.prior_tail_msharp` L98 (51)<br>`ThmS/FD/Frame.lean` — `TS.msharp_add_le` L176 (55) | Direct counterpart. |
| A2:design (vi), (vii) | `ThmS/Design.lean` — `TS.PD.design_step` L97 (118)<br>`ThmS/Consts.lean` — `TS.c0sel_lt_of_Csel_lt` L32 (9) | The paper combines the coordinate and beta-min conclusions under (vi). There is no (v). Lean uses a measurable subset at integration and does not require the full (vii) assertion. |
| 108–140 · fixed-design assumptions, losses, proposition A2:FD | `ThmS/FD/Defs.lean` — `TS.FDClass` L46 (9), `TS.Jsamp` L60 (2), `TS.BM` L64 (2), `TS.Ziv` L68 (3), `TS.Zi` L73 (3), `TS.Lstar` L38 (1)<br>`ThmS/FD/Main.lean` — `TS.thmFD` L354 (17)<br>`ThmS/Integrate.lean` — `TS.PD.FDConclusion` L41 (6) | Direct counterpart. |
| 141–154 · contrast coordinates and C.1 | `ThmS/FD/Frame.lean` — `TS.lr_eq` L282 (14), `TS.postProb_le_sum_lr` L311 (19)<br>`Dist/LemmaX/Ell.lean` — `LX.ell_ratio_eq` L29 (24)<br>`Dist/LemmaX/Contrast.lean` — `LX.exists_contrastBasis` L125 (54) | Direct counterpart. |
| 155–173 · A2:sizetail, contrast marginals and C.2 | `ThmS/FD/SizeTail.lean` — `TS.sizeTail_msharp` L282 (66)<br>`Dist/LemmaX/ContrastMarg.lean` — `LX.mgen` L22 (3), `LX.inner_gen` L97 (67), `LX.lintegral_mgen` L181 (39) | Direct counterpart. |
| 174–177 · envelope C.3 | `Dist/LemmaX/P1.lean` — `LX.thmTa` L109 (94) | Direct counterpart. |
| 178–182 · scale event | `ThmS/FD/SizeScale.lean` — `TS.SG_bad_le` L80 (91), `TS.SG_imp` L55 (23) | Lean uses exponential tails for this step (R2). |
| 183–185 · numerator | `Dist/LemmaX/P1.lean` — `LX.lemNum` L216 (44) | Direct counterpart. |
| 186–195 · denominator C.4 | `ThmS/FD/SizeDen.lean` — `TS.den_sign` L284 (57), `TS.den_win` L172 (81), `TS.win_pt` L89 (79) | Direct counterpart. |
| 196–204 · size-tail assembly | `ThmS/FD/SizeTail.lean` — `TS.prior_tail_msharp` L98 (51), `TS.sizeTail_general` L154 (125), `TS.sizeTail_msharp` L282 (66) | Direct counterpart. |
| 206–234 · G1–G4 and A2:goodprob | `ThmS/FD/GoodDefs.lean` — `TS.G1` L25 (2), `TS.G2` L29 (3), `TS.G3` L34 (3), `TS.G4` L39 (3), `TS.Good` L44 (5), `TS.measurableSet_good` L51 (36)<br>`ThmS/FD/Good.lean` — `TS.good_bad_le` L21 (34)<br>`ThmS/FD/GoodG12.lean` — `TS.g1_bad_le` L124 (22), `TS.g2_bad_le` L148 (28), `TS.union_chi_le` L53 (66)<br>`ThmS/FD/GoodG34.lean` — `TS.g3_bad_le` L26 (30), `TS.g4_bad_le` L114 (75) | Direct counterpart. |
| 236–264 · A2:ongood (a)–(d) | `ThmS/FD/OnGood.lean` — `TS.onGood_a` L157 (30), `TS.onGood_b` L190 (31), `TS.onGood_c` L225 (53), `TS.onGood_En` L282 (23), `TS.onGood_d` L307 (39) | Direct counterpart. |
| 266–299 · A2:supersums, including A2:superset | `ThmS/FD/Super.lean` — `TS.superset_ratio` L264 (68), `TS.fd_det_part` L197 (22), `TS.fd_score_part` L221 (22), `TS.fd_tdiff` L245 (16), `TS.superset_sum_le` L339 (36)<br>`ThmS/FD/SuperExp.lean` — `TS.ups_expect` L157 (88), `TS.qN_le_rN` L44 (21), `TS.fd_prior_count` L85 (70)<br>`ThmS/FD/Frame.lean` — `TS.qN` L121 (3) | Direct counterpart. |
| 301–335 · A2:sagainst (a),(b), C.5 and A2:signal | `ThmS/FD/Under.lean` — `TS.under_ratio_crude` L183 (19), `TS.under_ratio_crude'` L204 (18), `TS.under_ratio_good` L225 (81), `TS.u_score` L73 (46), `TS.signal_lower` L311 (41), `TS.under_ratio_signal` L355 (37)<br>`ThmS/FD/Assembly.lean` — `TS.signal_kappa` L26 (44) | The fit, signal, noise and final ratio are split across declarations. |
| 337–342 · threshold | `ThmS/FD/Frame.lean` — `TS.NCond` L132 (12), `TS.FDHyp` L149 (12)<br>`ThmS/FD/Threshold.lean` — `TS.m_ev_NCond` L286 (6)<br>`ThmS/FD/Main.lean` — `TS.exists_n0FD` L260 (5) | Direct counterpart. |
| 343–355 · A2:assemble, C.6 and C.7 | `ThmS/FD/UnderMass.lean` — `TS.under_mass_le` L52 (93), `TS.under_tail_expect` L173 (54) | Direct counterpart. |
| 357–374 · the two losses, then expectations | `ThmS/FD/Assembly.lean` — `TS.Ziv_pointwise` L226 (19), `TS.Zi_pointwise` L248 (36), `TS.postProb_split_msharp` L200 (23), `TS.a_under_le` L88 (38), `TS.a_sum_Jsamp` L128 (33), `TS.a_superset_le` L163 (33)<br>`ThmS/FD/Main.lean` — `TS.m_H_expect` L169 (87), `TS.Ziv_expect` L267 (40), `TS.Zi_expect` L309 (41) | The two named expectations share a splitting lemma. |
| 378–394 · step 1, scale and losses | `ThmS/Reduce.lean` — `TS.PD.selAssumptions_red` L78 (30), `TS.PD.outerExpLE_of_red` L147 (15), `TS.PD.lossExact_red` L127 (11), `TS.PD.iidLaw_red_eq` L142 (3) | Direct counterpart. |
| 395–410 · steps 2–3, design and conditional posterior | `ThmS/Design.lean` — `TS.PD.design_step` L97 (118)<br>`ThmS/Integrate.lean` — `TS.PD.lossIncl_le_Ziv` L138 (18), `TS.PD.lossExact_le_Zi` L158 (10), `TS.PD.exceptional_noiseData_iff` L122 (14) | Direct counterpart. |
| 411–424 · step 4, integration and D.1 | `ThmS/Integrate.lean` — `TS.PD.lintegral_le_good` L173 (37), `TS.PD.expectation_bound` L240 (109), `TS.PD.exists_onset_rN` L214 (23) | Direct counterpart. |
| 425–432 · (M), outer Markov to Oₚ | `ThmS/Summaries.lean` — `TS.outer_markov` L164 (8)<br>`ThmS/Proof.lean` — `TS.PD.markov_real` L29 (7), `TS.PD.exists_rate_index` L38 (8) | Direct counterpart. |
| 433–452 · steps 5–6, (a) and (b), PIP/HPM/MPM | `ThmS/Summaries.lean` — `TS.outer_markov` L164 (8), `TS.thm_item2` L112 (15), `TS.thm_item3` L106 (4)<br>`ThmS/Proof.lean` — `TS.PD.markov_real` L29 (7), `TS.PD.exists_rate_index` L38 (8), `thm_th_select` L64 (111)<br>`ThmS/Consts.lean` — `TS.Lstar_le_c0sel` L18 (6) | Direct counterpart. |
| 453–458 · step 7, Corollary 1 | `ThmS/Proof.lean` — `cor_fixed_effects` L189 (30)<br>`ThmS/Consts.lean` — `TS.cor_item1` L90 (43), `TS.log_p_sqrt_le` L43 (10), `TS.logdiv_antitone` L65 (9) | Direct counterpart. |
| 460–486 · step 8, A2:ratelb | — | Paper-only lower rate bound; outside the signed selection statement. |
| 487–491 · fixed PIP threshold | `ThmS/Summaries.lean` — `TS.postProb_model_sub_le` L90 (14) | Summary inequality is available. The explicit arbitrary-q guarantee is a paper complement. |
| 492–497 · probability and constant-dependence complements | `ThmS/Proof.lean` — `thm_th_select` L64 (111), `TS.PD.exists_rate_index` L38 (8), `cor_fixed_effects` L189 (30) | These follow from the proof and the order of quantification. |
| 498–500 · elementary inputs | `ThmS/FD/Chi.lean` — `TS.chi_upper` L53 (18)<br>`Probability/ChiSquare.lean` — `laurentMassart_upper` L261 (9)<br>`Design/B2.lean` — `E2_of_net` L598 (39), `Qemp_lower_of_net` L545 (32), `exists_netQ` L513 (28)<br>`LinAlg/Net.lean` — `exists_net` L82 (37), `net_lower` L131 (50), `quad_lower_of_net` L186 (55)<br>`Probability/SubExp.lean` — `B2_lower_tail` L707 (13), `B2_upper_tail` L723 (20), `B2_shifted_moments` L747 (87)<br>`Design/LDes.lean` — `Edes_prob_sample` L506 (31) | Bibliographic inventory; the two local entry points are the chi-square tails and the net argument. |

## Per-file import membership

One row per module in the eleven requested directories. C2G records transitive imports from the Cor 2G proof, even when it consumes only a small portion of a file. Files outside both theorem closures remain visible.

| Module under Lean/SmcBvs | Raw | Code | Thm 1 / Thm 2 | C2G |
|---|---|---|---|---|
| `Design/B1.lean` | 275 | 198 | Both | Yes |
| `Design/B2.lean` | 832 | 668 | Both | Yes |
| `Design/BR.lean` | 501 | 391 | Both | Yes |
| `Design/Basic.lean` | 22 | 2 | Neither | — |
| `Design/LDes.lean` | 658 | 529 | Both | Yes |
| `Dist/Dist1.lean` | 266 | 212 | Thm 1 only | Yes |
| `Dist/Dist1/Meas.lean` | 270 | 224 | Both | Yes |
| `Dist/Dist1/Noise.lean` | 113 | 97 | Both | Yes |
| `Dist/Dist1/Numeric.lean` | 54 | 40 | Thm 1 only | Yes |
| `Dist/Dist1/Pointwise.lean` | 139 | 118 | Thm 1 only | Yes |
| `Dist/Dist1/Prod.lean` | 90 | 70 | Both | Yes |
| `Dist/LemmaX.lean` | 251 | 195 | Thm 1 only | Yes |
| `Dist/LemmaX/Asymp.lean` | 48 | 34 | Both | Yes |
| `Dist/LemmaX/CondLaw.lean` | 329 | 291 | Thm 1 only | Yes |
| `Dist/LemmaX/Constants.lean` | 258 | 199 | Both | Yes |
| `Dist/LemmaX/Contrast.lean` | 180 | 139 | Both | Yes |
| `Dist/LemmaX/ContrastMarg.lean` | 221 | 197 | Both | Yes |
| `Dist/LemmaX/Core.lean` | 686 | 569 | Thm 1 only | Yes |
| `Dist/LemmaX/Defs.lean` | 36 | 17 | Both | Yes |
| `Dist/LemmaX/DenAux.lean` | 82 | 67 | Both | Yes |
| `Dist/LemmaX/Ell.lean` | 54 | 40 | Both | Yes |
| `Dist/LemmaX/Far.lean` | 218 | 194 | Thm 1 only | Yes |
| `Dist/LemmaX/FarAux.lean` | 282 | 245 | Thm 1 only | Yes |
| `Dist/LemmaX/GaussDens.lean` | 85 | 72 | Both | Yes |
| `Dist/LemmaX/Good.lean` | 617 | 544 | Thm 1 only | Yes |
| `Dist/LemmaX/ModelMass.lean` | 28 | 13 | Both | Yes |
| `Dist/LemmaX/Moment.lean` | 1325 | 1197 | Thm 1 only | Yes |
| `Dist/LemmaX/Noise.lean` | 428 | 375 | Thm 1 only | Yes |
| `Dist/LemmaX/NoiseAux.lean` | 115 | 95 | Both | Yes |
| `Dist/LemmaX/NoiseAux2.lean` | 110 | 83 | Both | Yes |
| `Dist/LemmaX/NumAux.lean` | 149 | 126 | Both | Yes |
| `Dist/LemmaX/P1.lean` | 305 | 261 | Both | Yes |
| `Dist/LemmaX/P1Aux.lean` | 99 | 82 | Both | Yes |
| `Dist/LemmaX/Retained.lean` | 70 | 54 | Both | Yes |
| `Dist/LemmaX/SizeAux.lean` | 187 | 163 | Thm 1 only | Yes |
| `Dist/LemmaX/SizeTail.lean` | 234 | 202 | Thm 1 only | Yes |
| `Hellinger/Basic.lean` | 34 | 15 | Both | Yes |
| `Hellinger/FitCent.lean` | 26 | 11 | Both | Yes |
| `Hellinger/Reduction.lean` | 389 | 314 | Thm 1 only | Yes |
| `LinAlg/LambdaMin.lean` | 21 | 7 | Both | Yes |
| `LinAlg/LambdaMinEig.lean` | 117 | 90 | Both | Yes |
| `LinAlg/Net.lean` | 272 | 228 | Both | Yes |
| `LinAlg/Proj.lean` | 185 | 131 | Both | Yes |
| `LinAlg/Ridge.lean` | 213 | 147 | Both | Yes |
| `LinAlg/Spectral.lean` | 34 | 3 | Both | Yes |
| `LinAlg/SpectralCore.lean` | 536 | 379 | Both | Yes |
| `LinAlg/SpectralDet.lean` | 496 | 397 | Both | Yes |
| `Posterior/Basic.lean` | 63 | 25 | Both | Yes |
| `Posterior/ClosedForm.lean` | 438 | 334 | Both | Yes |
| `Posterior/Conjugacy.lean` | 58 | 39 | Both | Yes |
| `Posterior/GaussInt.lean` | 156 | 127 | Both | Yes |
| `Prior/Lemmas.lean` | 367 | 312 | Both | Yes |
| `Prior/ModelPrior.lean` | 40 | 15 | Both | Yes |
| `Prior/Slab.lean` | 42 | 17 | Both | Yes |
| `Probability/ChiSquare.lean` | 393 | 314 | Both | Yes |
| `Probability/Gaussian.lean` | 489 | 403 | Both | Yes |
| `Probability/SubExp.lean` | 838 | 689 | Both | Yes |
| `Scale/Basic.lean` | 232 | 156 | Both | Yes |
| `Scale/Hellinger.lean` | 133 | 103 | Thm 1 only | Yes |
| `Size/Tail.lean` | 9 | 0 | Neither | — |
| `ThmD/Companion.lean` | 44 | 14 | Both | Yes |
| `ThmD/E2Raw.lean` | 97 | 75 | Thm 1 only | Yes |
| `ThmD/NonVacuity.lean` | 308 | 229 | Neither | — |
| `ThmD/Numeric.lean` | 130 | 110 | Both | Yes |
| `ThmD/Proof.lean` | 346 | 287 | Thm 1 only | Yes |
| `ThmD/Statement.lean` | 25 | 2 | Both | Yes |
| `ThmS/Consts.lean` | 135 | 108 | Thm 2 only | Yes |
| `ThmS/Design.lean` | 221 | 187 | Thm 2 only | Yes |
| `ThmS/FD/Assembly.lean` | 286 | 251 | Thm 2 only | Yes |
| `ThmS/FD/Chi.lean` | 267 | 202 | Thm 2 only | Yes |
| `ThmS/FD/Defs.lean` | 78 | 33 | Thm 2 only | Yes |
| `ThmS/FD/Frame.lean` | 377 | 256 | Thm 2 only | Yes |
| `ThmS/FD/Good.lean` | 57 | 44 | Thm 2 only | Yes |
| `ThmS/FD/GoodDefs.lean` | 89 | 62 | Thm 2 only | Yes |
| `ThmS/FD/GoodG12.lean` | 178 | 142 | Thm 2 only | Yes |
| `ThmS/FD/GoodG34.lean` | 195 | 163 | Thm 2 only | Yes |
| `ThmS/FD/Main.lean` | 373 | 322 | Thm 2 only | Yes |
| `ThmS/FD/OnGood.lean` | 348 | 288 | Thm 2 only | Yes |
| `ThmS/FD/SizeDen.lean` | 344 | 292 | Thm 2 only | Yes |
| `ThmS/FD/SizeScale.lean` | 178 | 145 | Thm 2 only | Yes |
| `ThmS/FD/SizeTail.lean` | 352 | 312 | Thm 2 only | Yes |
| `ThmS/FD/Super.lean` | 377 | 310 | Thm 2 only | Yes |
| `ThmS/FD/SuperExp.lean` | 248 | 220 | Thm 2 only | Yes |
| `ThmS/FD/Threshold.lean` | 294 | 257 | Thm 2 only | Yes |
| `ThmS/FD/Under.lean` | 396 | 336 | Thm 2 only | Yes |
| `ThmS/FD/UnderMass.lean` | 232 | 195 | Thm 2 only | Yes |
| `ThmS/Integrate.lean` | 355 | 298 | Thm 2 only | Yes |
| `ThmS/Proof.lean` | 224 | 167 | Thm 2 only | Yes |
| `ThmS/Reduce.lean` | 165 | 129 | Thm 2 only | Yes |
| `ThmS/Statement.lean` | 137 | 48 | Thm 2 only | Yes |
| `ThmS/Summaries.lean` | 174 | 135 | Thm 2 only | Yes |

Source cross-checks include `Lean/tasks/SHORT/HANDOFF_MAP.md`, `Lean/PAPER_DELTA{,_thm2}.md`, `Theory_work/Dept/short/{t1,t2}/LEAN_HANDOFF.md` and `short/t2/check/LEAN_DECLS.md`. The last file refers to the original tag. The declaration lines and counts above come from the current sources using `Lean/scripts/lean_length.py`.
