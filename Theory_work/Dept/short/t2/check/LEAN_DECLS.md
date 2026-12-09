# Lean declarations for every main step of the signed proof of Theorem 2 + Corollary 1

Author: Opus seat W2-B, Team T2, 2026-12-08. Companion of `../LEAN_HANDOFF.md` (its §2 is the same mapping, with
the action for the short Lean). Keyed by the step of the **signed** proof `Theory_work/Dept/t2/THM2.md` §4, so that
the lead can add it as a column to the old ↔ new correspondence table.

**Source read.** `Lean/SmcBvs/**` of this checkout (branch `dept/theory-t2-short`), which is byte-identical to the
frozen tag `lean-thm2-original` (cbcc3a41) for `Lean/SmcBvs/` (checked with `git diff --quiet`); `origin/lean/thm2-short`
(854013f3) has the same `Lean/SmcBvs/`. Line numbers are declaration lines; "code" is the number of code lines of the
declaration (comments and blank lines removed), from the Lean Dept's own counter `Lean/scripts/lean_length.py --decls`
(taken from `origin/lean/thm2-short`, run on a scratch copy; no Lean was built or run). Paths are relative to
`Lean/SmcBvs/`. A step maps to the declaration(s) that carry its content; helpers are not listed.

| signed step (THM2.md) | Lean declaration(s): name, file:line (code lines) |
|---|---|
| §1 signed statement, Thm 2 | `SmcBvs.thm_th_select`, `ThmS/Proof.lean:64` (111; 29 statement lines are frozen) |
| §1 signed statement, Cor 1 | `SmcBvs.cor_fixed_effects`, `ThmS/Proof.lean:189` (30) |
| §1 constants $j_0,C_*,c_0,C_{\rm sel}$; $C_q$; $n_{C_q+1}$ | `j0sel` `ThmS/Statement.lean:33`, `Cstar` :36, `c0sel` :41, `Csel` :45, `nWindow` :57; `Cq` `Design/B2.lean:25` |
| A.1 slab integral (identity and minimum) | `lem_slab_lintegral` `Posterior/ClosedForm.lean:73` (70); `lem_IGint` `Posterior/Conjugacy.lean:24` (21); Gaussian integrals `Posterior/GaussInt.lean` (`lintegral_exp_neg_quad` :117) |
| A.2 closed form (Δ0) | `LX.post_model_eq` `Dist/LemmaX/P1.lean:48` (56); `joint_lintegral` `Posterior/ClosedForm.lean:404` (6) |
| identity of the two descriptions of the prior (after A.2) | **no Lean counterpart**: Lean defines the prior directly by the weights (`wPrior`, `varpi`, `modelPrior`, `Prior/ModelPrior.lean:20,26,38`; CP1 row 6) |
| A.3 invariance (i) response, (ii) design scaling | `postProb_affineY` `Scale/Basic.lean:181` (4), `iidLaw_affine` `Scale/Basic.lean:336` (10); used by Step 1 (`ThmS/Reduce.lean`) |
| A.4(a) $\mathsf M=h(\mathsf A\mathsf A^\top)$, $Q=Y^\top(I-\mathsf M)Y$ | `Qscore` `LinAlg/SpectralCore.lean:40`, `Qscore_eq_J_at_min` :173 (6); the $h(\mathsf A\mathsf A^\top)$ form `Msmooth_eq_resolvent` :223 (15) exists but nothing uses it |
| A.4(b) $\mathsf M\preceq\frac n{n+1}P_{\mathsf A}$ | `Msmooth_le_scaled_proj` `LinAlg/SpectralCore.lean:358` (3) |
| A.4(c) lower bound under $\lambda_{\min}(G)\ge g$ | `Msmooth_ge_proj_of_lambdaMin` `LinAlg/SpectralCore.lean:662` (4), `Msmooth_ge_proj_of_gram` :604 (27) |
| A.4(d) monotone in columns, $Q_{\mathsf A'}\le Q_{\mathsf A}$ | `Qscore_antitone_cols` `LinAlg/SpectralCore.lean:518` (4) |
| A.4(e) determinant ratio: product form, $1\le D\le(n+1)^k$, $D'/D\le(n+1)^j$, $D'/D\ge f(g)^j$, $D_T/D_S\ge1$ | `Dfac_eq_prod` `LinAlg/SpectralDet.lean:392` (13), `Dfac_le_pow_card` :433 (13), `Dfac_ratio_le` :470 (5), `Dfac_ratio_ge_lambdaMin` :499 (6), `Dfac_ge_of_subset` :326 (30); interlacing replaced by rank-one updates (`DW_step_le` :170, `DW_step_ge` :195; route R3) |
| A.5 weight ratio; (a) | `wPrior_ratio_le` `Prior/Lemmas.lean:381` (10) |
| A.5(b) $q_{k+1}/q_k\le\frac12$ | `qPrior_succ_mul` `Prior/Lemmas.lean:70` (17), `qPrior_le_pow` :103 (29) |
| A.5(c) superset count | `lem_prior_e` `Prior/Lemmas.lean:364` (15) |
| A.5(d) cutoff $m^\sharp_n$ and its bound | Thm 1's cutoff at $t=0$ (route R4): `mcut` `Design/B2.lean:32`, `msharp` `ThmS/FD/Defs.lean:42`; $R_m\le n^{-(s_0+2)/2}$: `prior_tail_msharp` `ThmS/FD/SizeTail.lean:98` (51); $m^\sharp_n+s_0\le C_m\log n$: `msharp_add_le` `ThmS/FD/Frame.lean:187` (55); window: `window_min_le` `Design/B2.lean:140` (15) |
| A.6 summaries (1), (2), (3) | (1) `postProb_model_sub_le` `ThmS/Summaries.lean:90` (14); (2) `hpm_mpm_of_half` :129 (24); (3) `one_sub_pip_le` :155 (7); outer Markov `outer_markov` :164 (8) |
| A.7 rate lower bound | **no Lean counterpart** (used only by note 3, which is not a clause of the signed Lean statement; CP1 S1) |
| B.1 (i) tail | `tail_ge` `Probability/SubExp.lean:200` (11), `tail_abs` :214 (16) |
| B.1 (ii) moments | `lintegral_pow_le` `Probability/SubExp.lean:297` (14) |
| B.1 (iii) $EY^2\le\kappa^2$, hence $K\ge1$ | `one_le_of_subG_sq` `Probability/SubExp.lean:580` (7); `B1a_one_le` `Design/B1.lean:207` (3) states $K\ge1$ but nothing uses it |
| B.1 (iv) mgf of $Z^2-1$ | `B1_1_upper` `Probability/SubExp.lean:597` (14), `B1_1_lower` :613 (14); the centred forms `B1_1_upper_centered` :629, `B1_1_lower_centered` :644 exist but nothing uses them |
| B.2 sample variances, event $\mathcal E_1$, $c_1=1/576$ | `B1a_col` `Design/B1.lean:134` (51), `B1a_prob` `Design/B1.lean:188` (17); event `E1` `Design/B2.lean:273` |
| B.3 lower isometry, event $\mathcal E_2$, $c_2=10^{-5}$, window 2, degenerate directions | `E2_of_net` `Design/B2.lean:583` (39), `Qemp_lower_of_net` :530 (32), `exists_netQ` :498 (28); nets `LinAlg/Net.lean` (`exists_net` :82, `net_lower` :131, `quad_lower_of_net` :186); tails `B2_lower_tail`, `B2_upper_tail`, `B2_shifted_moments` `Probability/SubExp.lean:736,752,776`; probability `Edes_prob_sample` `Design/LDes.lean:509` (31) |
| B.4 SNR and floor on $S_0$ | **no Lean counterpart**: bypassed (route R1): (E) comes from Thm 1's event $\mathcal E_0$, `BR_E` `Design/BR.lean:62` (13), with $M_E=2\bar\kappa$ |
| identity (B.1) (inside the proof of B.5 (iii), (iv)) | inside `gram_floor` `Design/B2.lean:334` (96) and its copy `PD.gram_floor_one` `ThmS/Design.lean:29` (93) |
| B.5 (o) probability of $\mathcal A_n$ | `ldes_window` `Design/BR.lean:408` (89), `EdesPlus_prob_sample5` `Design/BR.lean:277` (25), onset `exists_onset_design` `ThmD/Numeric.lean:77` (51) |
| B.5 (i) support, $p_{\rm ret}=p$, cap | `B1b_retained`, `B1b_pret`, `B1b_theta_ne_zero_iff` `Design/B1.lean:241,249,253`; `card_le_qwin` `Design/BR.lean:352` (21); `PD.card_union_le_qwin` `ThmS/Design.lean:145` (28) |
| B.5 (ii) energy (E) | `BR_E` `Design/BR.lean:62` (13) (route R1, $M_E=2\bar\kappa$) |
| B.5 (iii) floor (F$_\lambda$) from A7′(a) | `PD.gram_floor_one` `ThmS/Design.lean:29` (93) |
| B.5 (iv) floor (F$_w$) from A5 | `gram_floor` `Design/B2.lean:334` (96) via `ND_of_Edes` `Design/B2.lean:792` (9) |
| B.5 (v) $\theta^{*2}_j\ge b_j^2/2$; (vi) $c=C_\beta^2/16$, $J_n\subseteq J^{\rm samp}$, BM | `PD.design_step` `ThmS/Design.lean:191` (123); $c_0<C_\beta^2/16$: `c0sel_lt_of_Csel_lt` `ThmS/Consts.lean:32` (9) |
| B.5 (vii) design measurability | **no Lean counterpart**: not needed (Step 4 uses a measurable subset of the good set; O2 §2.4 P3) |
| Part C setting, classes, losses | `FDClass` `ThmS/FD/Defs.lean:47` (9), `Jsamp` :61, `BM` :65, `Ziv` :69, `Zi` :74, `Lstar` :39 |
| Theorem FD (statement) | `thmFD` `ThmS/FD/Main.lean:354` (17); its conclusion as a black box `PD.FDConclusion` `ThmS/Integrate.lean:41` (6) |
| contrast coordinates; score ratio (C.1), also outside $\Omega$ | frame `ThmS/FD/Frame.lean:46–126` (definitions); `lr_eq` :293 (14), `postProb_le_sum_lr` :322 (19); `LX.ell_ratio_eq` `Dist/LemmaX/Moment.lean:460` (24) |
| C.1(a) chi-square tails $2d+3x$ | `chi_upper` `ThmS/FD/Chi.lean:62` (18), from `laurentMassart_upper` `Probability/ChiSquare.lean:261` (9) (trace form, route G-C1) |
| C.1(b) truncated moment | `chi_trunc` `ThmS/FD/Chi.lean:83` (55) |
| C.2 size tail in expectation (six steps; scale event; denominator window) | `sizeTail_msharp` `ThmS/FD/SizeTail.lean:282` (66), `sizeTail_general` :154 (125), `prior_tail_msharp` :98 (51), `prior_tail_gen` :57 (38); denominator `den_sign` `ThmS/FD/SizeDen.lean:284` (57), `den_win` :172 (81), `win_pt` :89 (79); scale event `SG_bad_le` `ThmS/FD/SizeScale.lean:82` (91), `SG_imp` :57 (23) (route R2: exponential tails, not Chebyshev); envelope `LX.thmTa` `Dist/LemmaX/P1.lean:109` (94); numerator `LX.lemNum` :216 (44) |
| good event (G1)–(G4) | `G1`, `G2`, `G3`, `G4`, `Good` `ThmS/FD/GoodDefs.lean:25,29,34,39,44`; `measurableSet_good` :51 (36) |
| C.3 $P_e(\mathcal G_n^c)\le5/n$ | `good_bad_le` `ThmS/FD/Good.lean:21` (34); `g1_bad_le` `ThmS/FD/GoodG12.lean:131` (22), `g2_bad_le` :155 (28), `union_chi_le` :60 (66); `g3_bad_le` `ThmS/FD/GoodG34.lean:26` (30), `g4_bad_le` :114 (75) |
| C.4 (a), (b), (c), (d) | `onGood_a` `ThmS/FD/OnGood.lean:163` (30), `onGood_b` :196 (31), `onGood_c` :231 (53), `onGood_En` :288 (23), `onGood_d` :313 (39) |
| C.5 one superset | `superset_ratio` `ThmS/FD/Super.lean:288` (68), with `fd_det_part` :221, `fd_score_part` :245, `fd_tdiff` :269 |
| C.6 (a) superset sums on $\mathcal G_n$; (b) expectation, $q_n$ | (a) `superset_sum_le` `ThmS/FD/Super.lean:363` (36); (b) `ups_expect` `ThmS/FD/SuperExp.lean:157` (88), `qN_le_rN` :44 (21), `fd_prior_count` :85 (70); `qN` `ThmS/FD/Frame.lean:121` |
| C.7 (a) crude ratio | `under_ratio_crude` `ThmS/FD/Under.lean:183` (19), `under_ratio_crude'` :204 (18) |
| C.7 (b) ratio on $\mathcal G_n$ | `under_ratio_good` `ThmS/FD/Under.lean:225` (81), `u_score` :73 (46) |
| C.8 (a) signal; (b) | (a) `signal_lower` `ThmS/FD/Under.lean:311` (41); (b) `under_ratio_signal` :355 (37) |
| signal bound (C.5) in the proof of FD | `signal_kappa` `ThmS/FD/Assembly.lean:26` (44) |
| C.9 assembly of the underfitting mass | `under_mass_le` `ThmS/FD/UnderMass.lean:52` (93) (already for a family $\mathcal U$ with any bound $\kappa$), `under_tail_expect` :173 (54) |
| threshold $n_0$ | `NCond` `ThmS/FD/Frame.lean:132` (12), `FDHyp` :149 (12); `ThmS/FD/Threshold.lean` (whole file, 261 code), `m_ev_NCond` :291; `exists_n0FD` `ThmS/FD/Main.lean:260` (5) |
| proof of Theorem FD | `Ziv_pointwise` `ThmS/FD/Assembly.lean:199` (41), `Zi_pointwise` :243 (51), `a_under_le` :88, `a_sum_Jsamp` :128, `a_superset_le` :163; `m_H_expect` `ThmS/FD/Main.lean:169` (87), `Ziv_expect` :267 (40), `Zi_expect` :309 (41) |
| Step 1 unit noise | `PD.selAssumptions_red` `ThmS/Reduce.lean:81` (30), `PD.outerExpLE_of_red` :172 (15), `PD.lossExact_red` :142 (11), `PD.iidLaw_red_eq` :157 (3) |
| Step 2 design event | `PD.design_step` `ThmS/Design.lean:191` (123) |
| Step 3 posterior on $\mathcal A_n$ = fixed-design posterior | `PD.lossIncl_le_Ziv` `ThmS/Integrate.lean:138` (18), `PD.lossExact_le_Zi` :158 (10), `PD.exceptional_noiseData_iff` :122 (14) |
| Step 4 integration over the design, (D.1) | `PD.lintegral_le_good` `ThmS/Integrate.lean:173` (37), `PD.expectation_bound` :240 (117), `PD.exists_onset_rN` :214 (23) |
| Step 5 (a); Step 6 (b) | inside `thm_th_select` `ThmS/Proof.lean:64`, with `outer_markov` `ThmS/Summaries.lean:164`, `PD.markov_real` `ThmS/Proof.lean:29` (7), `PD.exists_rate_index` :38 (8), `one_sub_pip_le`, `hpm_mpm_of_half`; deterministic items `thm_item2` `ThmS/Summaries.lean:112`, `thm_item3` :106; $L_*\le c_0$ `Lstar_le_c0sel` `ThmS/Consts.lean:18` |
| Step 7 Corollary 1 | `cor_fixed_effects` `ThmS/Proof.lean:189`; (i) `cor_item1` `ThmS/Consts.lean:95` (43), `log_p_sqrt_le` :43, `logdiv_antitone` :65 |
| Step 8 note 3 | **no Lean counterpart** (note not encoded; CP1 S1) |
| Step 8 note 5 | **no Lean counterpart** (note not encoded; CP1 S1) |
| Step 8 note 7 | no separate declaration: it is how item 1 of `thm_th_select` is proved ($K_\varepsilon=C_E/\varepsilon$, `PD.exists_rate_index`) |
| Step 8 note 8 | no separate declaration: it is the quantifier order of `cor_fixed_effects` ($C_E,n_E$ before $\underline b$ and the law) |
