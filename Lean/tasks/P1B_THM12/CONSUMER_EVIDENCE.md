# Live-consumer evidence for the old-route deletions (`lean/p1b-thm12`)

Scope: the declarations present at the verified pre-deletion checkpoint `c95875ee0` and absent at `0452d4495` (after DEL-A `a163a5963`, DEL-B `7c20925eb` + `66d31b113` + `18f27e225`, and the merge of `origin/main`). Measured with `Lean/scripts/lean_length.py --decls` at both commits: **219 declarations, 4,588 code lines** (0 added). The retired entry points `lemmaX` and `dist1_good` are among them (manager approval 12-09).

## 1. Test for consumers on `origin/main`: the full library build

`check.sh` FINAL builds the whole `SmcBvs` library, so every consumer on main (Cor 2, Cor 2G, Thm 3 `ThmM/`, `Size/`, …) is compiled against the trimmed tree. Warm run `lead-check-02` at `0452d4495`: `CHECK PASSED (final mode)`, 9059 jobs, 18 mains on [propext, Classical.choice, Quot.sound]. The cold gate run is recorded in STATUS.md.

## 2. Live branches: uses in each branch's OWN new code

For each live branch, every Lean file that differs from its merge-base with `origin/main` (outside the files this pod owns) was scanned, comments stripped, for a use of any deleted name: qualified uses must match the deleted qualified name; bare uses are ignored when the file defines its own declaration of that name. Re-run: `python Lean/scripts/consumer_precise.py c95875ee0 0452d4495` after `git fetch origin`.

```
origin/main 7719eae4139d: consumers on main are tested by the full library build (check.sh), not by grep.
origin/lean/thm4 9f43a8b0f8c3 (merge-base b8cf10e53bdc): 26 branch-specific Lean files outside pod-owned paths; candidate hits: 0
origin/lean/cor3 f67c9f81b582 (merge-base 8701b9401fb1): 11 branch-specific Lean files outside pod-owned paths; candidate hits: 0
origin/lean/cand-cor3 37d1518ba4e7 (merge-base 153ad7c0dc5f): 11 branch-specific Lean files outside pod-owned paths; candidate hits: 0
origin/lean/thm5 1b96a2d05f26 (merge-base b8cf10e53bdc): 38 branch-specific Lean files outside pod-owned paths; candidate hits: 0
origin/lean/p1b-cor2g 43efa33c6ee9 (merge-base 1e29223c9af4): 14 branch-specific Lean files outside pod-owned paths; candidate hits: 0
origin/lean/p1b-thm3-cor2 0f67e3bea8c0 (merge-base 0f67e3bea8c0): 0 branch-specific Lean files outside pod-owned paths; candidate hits: 0
origin/lean/fix-main-cor2g 6207473ad584 (merge-base 6207473ad584): 0 branch-specific Lean files outside pod-owned paths; candidate hits: 0
origin/lean/cand-thm3 57dad08bd91d (merge-base 57dad08bd91d): 0 branch-specific Lean files outside pod-owned paths; candidate hits: 0
```

Also checked: none of these branches changes a file this pod trims (`Dist/`, `ThmD/`, `ThmS/`, `Design/B2.lean`, `Design/BR.lean`, `LinAlg/SpectralCore.lean`, `LinAlg/Proj.lean`, `Probability/ChiSquare.lean`) relative to its merge-base with main; they only add import lines to `Lean/SmcBvs.lean`. Kept because a branch uses it: `LX.tendsto_rpow_neg_nat` (`Cor3/PartIIa.lean` on `origin/lean/cor3`, which imports `Dist.LemmaX.Asymp`).

## 3. All `origin/lean/*` branches: whole-word grep of every deleted bare name

`Lean/scripts/live_consumer_grep.sh --no-fetch <219 bare names>` (refs checked (2026-12-09T19:17:49-06:00):), 32 refs:

```
origin/main 7719eae4139d
origin/lean/BVSCert 39a758c0d3c5
origin/lean/cand-cor3 37d1518ba4e7
origin/lean/cand-thm3 57dad08bd91d
origin/lean/cor2 d9f6abcb5b3e
origin/lean/cor2-verify bae6da0a8469
origin/lean/cor2g b15a0370095c
origin/lean/cor2g-verify-fable bac99916bfaf
origin/lean/cor2g-verify-neon 4cb0b974e61c
origin/lean/cor3 f67c9f81b582
origin/lean/fix-main-cor2g 6207473ad584
origin/lean/p1b-cor2g 43efa33c6ee9
origin/lean/p1b-thm3-cor2 0f67e3bea8c0
origin/lean/short-cleanup 75ff912376f2
origin/lean/short-cleanup-c1 30edd219bcbf
origin/lean/short-cleanup-c2 610cd95fa43a
origin/lean/short-cleanup-c3 96a478ea0d45
origin/lean/short-cleanup-w2a c2b39a8d2e93
origin/lean/short-docs-map e3c47b53564d
origin/lean/thm1 0b4a62d7ef0a
origin/lean/thm1-short 6537ab44bbc8
origin/lean/thm1-short-o1 84d9bdd73b0d
origin/lean/thm1-short-o1m 6537ab44bbc8
origin/lean/thm1-short-verify 021ce10960a1
origin/lean/thm2 888a416aef80
origin/lean/thm2-short 6537ab44bbc8
origin/lean/thm2-short-verify 5133dadf83c0
origin/lean/thm3 afd0e99a6841
origin/lean/thm3-verify 267e7dc2d79b
origin/lean/thm4 9f43a8b0f8c3
origin/lean/thm5 a092769d5ef7
origin/lean/tools-desktop 1f844f2a770d
```

Result: 167 names with no mention at all outside pod-owned files, 4 doc-only, 48 flagged `CODE HIT`. The flagged names are short generic identifiers (`An`, `B`, `C`, `CP`, `Cd`, `Lam`, `M0`, `eps1`, `kap`, `mn`, `n0`, `ND`, `Setting`, `integrable`, …). Each flagged line was classified (DEL-A / DEL-B reports and section 2): (a) another declaration with the same bare name defined in the consumer's own namespace (`Cor2G.P1Par.Cd/CP/Lam/eps1`, `Cor2G.CapAux.card_le_capK_of_mem`, `Thm4 Positive.pret_eq/kap`, `Thm5 sum_mulVec_centred`, `LDes supSize_eq_card`, …), (b) local binders (`obtain ⟨ND, hND⟩` in `Cor3/PartIIb.lean`), (c) the old copies of `LinAlg/SpectralCore.lean` / `Probability/ChiSquare.lean` that every branch carries until it merges main, (d) doc comments. No flagged line is a use of a deleted declaration: outside pod-owned files no file opens or enters namespace `LX`, every `LX.`-qualified reference on every tip is to a kept name, and section 1 compiles all of main.

Flagged names: An An_le B C C5 CP CQ Cd Cv Cv_ge Cx GammaMgf Lam Lam_pos M0 McSmooth_le_proj McSmooth_posSemidef ND QcScore_mono_c Setting bbar card_le_capK_of_mem eps1 eps2 eps3 gammaMeasure_lower gammaMeasure_upper gamma_lower gamma_mgf_bound_left gamma_mgf_bound_right gamma_upper integrable kap kap_nonneg lam lam_le_one lam_pos log_one_add_ge log_p_le mgf_gammaMeasure mn n0 one_add_eps3_pos pret_eq rho_le sum_mulVec_centred supSize_eq_card sy_pos_of

## 4. Class-B declarations kept (still used)

`LX.tendsto_sqrt_nat`, `LX.tendsto_log_div_sqrt_nat` (`Dist/Tests/Main.lean`); `LX.tendsto_rpow_neg_nat` (Cor 3 branch); `LX.Nm_measurable` (`Frame/Test.lean`); `LX.Qc_le_den` (`Frame/Comp.lean`, `Frame/Test.lean`); `colProj_colSub_trace` (`Dist/Tests/VarMean.lean`, `Frame/Noise.lean`). Not class B and left in place although currently unused: `LX.dt`, `LX.projSq`, `LX.projSq_eq`, `LX.projSq_tail`, `LX.projSq_eC` in `Dist/LemmaX/Core.lean` (they keep `ChiSqMgf.toLe`, `lem_chi_a` alive; about 45 code lines; deletion needs an inventory decision).

## 5. Deleted declarations by module at `c95875ee0`

- `Design.B2` (9): `ND`, `NDAvg`, `ND_of_Edes`, `W_of_Edes`, `mcut`, `mcut_mono`, `sqrt_inv_pow`, `window_arith`, `window_min_le`
- `Dist.Dist1` (3): `D1.not_size_of_not_badX`, `D1.supSize_eq_S0_card`, `dist1_good`
- `Dist.LemmaX` (8): `LX.lemmaX_setting`, `LX.modelMass_model_event`, `LX.modelMass_mono`, `LX.postNum_le_univ`, `LX.postProb_bad_le`, `LX.postProb_le_of_slices`, `LX.supSize_eq_card`, `lemmaX`
- `Dist.LemmaX.Asymp` (3): `LX.t_div_N_le`, `LX.tendsto_inv_sqrt_nat`, `LX.tendsto_rpow_nat`
- `Dist.LemmaX.CondLaw` (5): `LX.cond_theta`, `LX.gauss_tail_generic`, `LX.igMeasure_tail`, `LX.ig_gamma_pt`, `LX.quad_H_ge`
- `Dist.LemmaX.Constants` (26): `LX.Cd`, `LX.N0Cond`, `LX.Par`, `LX.Par.B`, `LX.Par.C`, `LX.Par.CAp`, `LX.Par.CAp_pos`, `LX.Par.CP`, `LX.Par.CQ`, `LX.Par.Cbeta`, `LX.Par.Cm`, `LX.Par.Cm_nonneg`, `LX.Par.Cv`, `LX.Par.Cx`, `LX.Par.Lam`, `LX.Par.Lam_pos`, `LX.Par.bbar`, `LX.Par.n0`, `LX.cIG`, `LX.csharp`, `LX.eps1`, `LX.eps1_le`, `LX.eps2`, `LX.eps2_le`, `LX.eps3`, `LX.exists_n0`
- `Dist.LemmaX.Core` (38): `LX.Lpop`, `LX.Msmooth_isEmpty`, `LX.Par.C5`, `LX.Par.C_pos`, `LX.Par.M0`, `LX.Par.M0_ge`, `LX.Par.lam`, `LX.Par.n0_spec`, `LX.Qscore_isEmpty`, `LX.Setting`, `LX.Setting.exp8_le`, `LX.Setting.log_ge`, `LX.Setting.log_p_le`, `LX.Setting.nine_le`, `LX.Setting.omega_card`, `LX.Setting.pret_eq`, `LX.Setting.retained_eq`, `LX.Setting.suppF_mem_Omega`, `LX.Setting.t_ge`, `LX.Setting.t_ge_log`, `LX.Zw`, `LX.Zw_nonneg`, `LX.cIG_isLeast`, `LX.cIG_le`, `LX.cIG_pos`, `LX.den_analytic`, `LX.igDens_cont`, `LX.le_mn`, `LX.lemDenRho`, `LX.mn`, `LX.mn_add_le`, `LX.mn_eq`, `LX.oneSub_apply`, `LX.oneSub_sq_le`, `LX.projSq_isEmpty`, `LX.tail_N3`, `LX.window_ineq`, `LX.xk`
- `Dist.LemmaX.DenAux` (1): `LX.lintegral_ig_gauss`
- `Dist.LemmaX.Far` (1): `LX.far_det`
- `Dist.LemmaX.FarAux` (13): `LX.Msmooth_mulVec_one`, `LX.Qc_ge_far`, `LX.Setting.far_cond1`, `LX.Setting.far_cond2`, `LX.Setting.supp_M0`, `LX.eC_dot_oneSub`, `LX.far_arith`, `LX.far_gap`, `LX.gain_arith`, `LX.log_one_add_ge`, `LX.sum_Omega_card`, `LX.sum_modelPrior_Omega`, `LX.sym_dot`
- `Dist.LemmaX.Good` (27): `LX.Cv_ge`, `LX.Cv_sigma_le`, `LX.Lpop_nonneg`, `LX.Msmooth_dot_le_proj`, `LX.Msmooth_mulVec_eq`, `LX.Msmooth_sq_le`, `LX.Par.CP_pos'`, `LX.Par.CQ_nonneg`, `LX.Par.Cx_pos'`, `LX.Qscore_add`, `LX.card_le_five`, `LX.dot_M_comm`, `LX.dot_add_le`, `LX.dot_sub_le`, `LX.eC_dot_centred`, `LX.fit_eq`, `LX.good_Qc_sub`, `LX.good_center`, `LX.good_cond`, `LX.good_notbad`, `LX.good_scale`, `LX.good_v`, `LX.meas_igDens'`, `LX.sum_mulVec_centred`, `LX.sy_nonneg'`, `LX.sy_pos_of`, `LX.ystd_eq`
- `Dist.LemmaX.Moment` (48): `LX.An`, `LX.An_le`, `LX.BF_nonneg`, `LX.BF_pointwise`, `LX.B_nonneg`, `LX.Dp`, `LX.Dp_psd`, `LX.Dp_symm`, `LX.F2ev`, `LX.Hfun`, `LX.Hfun_measurable`, `LX.Hfun_nonneg`, `LX.Hfun_rpow`, `LX.McSmooth_one_vec`, `LX.Vsum`, `LX.Vsum_eq`, `LX.const_le`, `LX.dot2_add_ge`, `LX.dot2_add_le`, `LX.dot_Dp`, `LX.ell_le_of_subset`, `LX.final_bound`, `LX.geom_tail`, `LX.kap`, `LX.kap_nonneg`, `LX.l_bounds`, `LX.lam_le_one`, `LX.lam_pos`, `LX.layer_exp_identity`, `LX.layer_sum`, `LX.layer_total`, `LX.lemV_upper`, `LX.lintegral_Hfun`, `LX.lintegral_exp_Dp`, `LX.mid_det`, `LX.mid_prob`, `LX.one_add_eps3_pos`, `LX.prior_part`, `LX.proj_sub_Dp_psd`, `LX.quad_eC_Mc`, `LX.real_rpow_add_le`, `LX.rho_le`, `LX.rpow_pow_eq`, `LX.rpow_sum_le_sum_rpow'`, `LX.sum_rpow_le_card_mul`, `LX.sy_nonneg_M`, `LX.tau_sum`, `LX.wPrior_pow_le`
- `Dist.LemmaX.Noise` (10): `LX.NoiseCons`, `LX.NoiseEv`, `LX.Setting.nbounds`, `LX.abs_div_sub_one_le`, `LX.noise_E1`, `LX.noise_E2`, `LX.noise_E3`, `LX.noise_E4`, `LX.noise_consequences`, `LX.noise_prob`
- `Dist.LemmaX.Retained` (1): `LX.card_le_capK_of_mem`
- `Dist.LemmaX.SizeAux` (4): `LX.DS_le_pow`, `LX.lam_bound`, `LX.prior_tail_le`, `LX.tail_arith`
- `Dist.LemmaX.SizeTail` (3): `LX.F1_prob`, `LX.F1ev`, `LX.sizeTail_det`
- `LinAlg.SpectralCore` (3): `McSmooth_le_proj`, `McSmooth_posSemidef`, `QcScore_mono_c`
- `Probability.ChiSquare` (9): `GammaMgf`, `GammaMgf.integrable`, `gammaMeasure_lower`, `gammaMeasure_upper`, `gamma_lower`, `gamma_mgf_bound_left`, `gamma_mgf_bound_right`, `gamma_upper`, `mgf_gammaMeasure`
- `ThmS.FD.Assembly` (1): `TS.a_sum_filter_le`
- `ThmS.FD.Frame` (1): `TS.hBar_nonneg`
- `ThmS.FD.OnGood` (2): `TS.onGood_c1`, `TS.onGood_yc`
- `ThmS.FD.Super` (2): `TS.fd_M_le`, `TS.fd_projdiff_yc`
- `ThmS.FD.SuperExp` (1): `TS.superset_expect_le`

## 6. Post-`FIX-DS` + Thm 5 merge scan (`e0c823749`, all 6 consumer suites on `HEAD`)

After merging `origin/main` `e385f83ce` (Cor 2G, Cor 3, Thm 4, Thm 5; `22c28ce11` docs-only since) and integrating `FIX-DS` at `e0c823749` (restoring `TS.PD.design_step` as a wrapper over `design_step_fd`, old `TS.FDClass`, `msharp`, `Jsamp`, `BM`, `card_union_le_qwin`, and the 4 `Design.B2` cutoff declarations `mcut`, `mcut_mono`, `window_arith`, `window_min_le`), `Lean/scripts/statement_diff_scan.py origin/main e0c823749` scanned `HEAD:{Cor3,Cor2G,Cor2,ThmM,Thm4,Thm5}` (`MISSING: []` for all `Thm5/` imports):

- `SUMMARY DELETED: 311 (38 with consumer hits)  MOVED: 0 (0 with consumer hits)  CHANGED: 78 (4 with consumer hits)  MEANING: 1 (0 with consumer hits)`
- `TS.PD.design_step` and `TS.FDClass` no longer appear in `DELETED` or `CHANGED`.
- All 42 remaining consumer-hit blocks across `Cor3`, `Cor2G`, `Cor2`, `ThmM`, `Thm4`, and `Thm5` are false-positive generic/local/consumer-own name collisions (`integrable`, `An`, `Cd`, `Cv_ge`, `NoiseCons`, `NoiseEv`, `Par.*`, `Setting.*`, `card_le_capK_of_mem`, `eps1`, `eps2`, `kap`, `mn`, `sum_mulVec_centred`, `ND`, `TS.FDHyp`, `TS.G4`, `TS.KS`, `TS.NCond`, `TS.epsN`, `TS.sy_sq_eq`, `gamma_lower`, `gamma_upper`).
- Full confirmation: NOTS cold gate `3171160` (`check.sh` FINAL, 9118 jobs) compiled all 6 consumer suites on `e0c823749` with 50/50 mains on `[propext, Classical.choice, Quot.sound]`.
- Note on §5 (`Design.B2`): following `FIX-DS`, `mcut`, `mcut_mono`, `window_arith`, and `window_min_le` are restored verbatim for `Cor3`; the 5 net deleted `Design.B2` declarations are `NDAvg`, `ND`, `ND_of_Edes`, `W_of_Edes`, `sqrt_inv_pow`.
