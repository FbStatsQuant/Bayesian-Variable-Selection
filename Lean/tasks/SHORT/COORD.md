# SHORT Thm 1 / Thm 2: coordination (file ownership, build queue, merges)

Maintained by the Neon controller for the SHORT lead (opened by the lead 2026-12-08). Rule: two workers never edit
the same file at once. A worker edits ONLY the files its row owns; anything else is a request to the lead via this
table (append a line under "Requests").

## Branches
| branch | base | purpose | push owner |
|---|---|---|---|
| `lean/short-cleanup` | 854013f3 | workstream A (cleanup), shared by both theorems | each worker pushes its OWN sub-branch; the lead merges |
| `lean/short-cleanup-c1` / `-c2` / `-c3` | 854013f3 | cleanup worker sub-branches | that worker |
| `lean/thm1-short-o1` | 854013f3 (rebased on cleanup as it lands) | workstream B (O1a, approved by HQ) | O1 worker |
| `lean/thm1-short`, `lean/thm2-short` | 854013f3 | merge targets | the lead only |

## File ownership (wave 1)
| owner | files (under `Lean/SmcBvs/`) |
|---|---|
| C1 (Opus): import pruning LN-4 + core-tree cleanup | `Dist/LemmaX.lean`, `Dist/LemmaX/**`, `Hellinger/**`, `Scale/**`, `ThmS/FD/Frame.lean`, `ThmS/FD/Defs.lean`, new leaf files under `Dist/LemmaX/` |
| C2 (Sonnet): Thm 2-side cleanup + gram_floor_one | `ThmS/**` except `ThmS/FD/Frame.lean`, `ThmS/FD/Defs.lean`; `Design/**` |
| C3 (Sonnet): shared dead code, foundations | `LinAlg/**`, `Probability/**`, `Prior/**`, `Posterior/**`, `Model/**`, `Assumptions/**` |
| O1 (Opus): O1a hedge | `Dist/Dist1.lean`, `Dist/Dist1/**`, `Dist/Transfer.lean`, `Dist/Transfer/**`, new `ThmD/E2Raw.lean`, `ThmD/Proof.lean` l.141–153 only, `SmcBvs.lean` (root: Transfer import line only) |
| wave-2 ThmD (main line) | `ThmD/Proof.lean` except O1 lines, `ThmD/Numeric.lean`, `Size/**` |
| Step 3 sizing (Opus) | read-only |
| lead | `Lean/tasks/SHORT/{LEDGER,COORD}.md`, `Lean/{STATUS,LOG,DECISIONS,PAPER_DELTA}.md` |

Never edited by anyone: `Lean/scripts/check.sh` MAINS/check logic, `Lean/tasks/SHORT/guard/`, `Lean/archive/`, tags,
`main`.

## Build queue
- Desktop: `Lean/scripts/desktop_build.sh` (one build at a time, shared lock). Owls: `Lean/scripts/owls_build.sh`
  (one at a time). NOTS: lead only, `nots_submit.sh short_check_job.sh`, ≤ 2 jobs / 32 cores for this project.

## Requests / flags
(append: time, who, what)
- 2026-12-08 ~23:45, lead: OWLS IS UNUSABLE (a hold script kills every lean process); use the desktop wrapper + NOTS only.

## Item assignment (Neon)

Sources: T2 `origin/dept/theory-t2-short:Theory_work/Dept/short/t2/audit/O2_lean.md` (§2.1, §2.3 `LN-1`–`LN-19`); T1 `origin/dept/theory-t1-short:Theory_work/Dept/short/t1/CPA_PLAN.md` (§10) and `audit/{U_usage_ledger,ZA_assembly,ZB_core,ZC_design_transfer,N2_cross}.md`.
Rule: each actionable row is assigned to **one** worker by Wave 1 file ownership above; no two workers edit the same file concurrently. Flags: **(a)** item spans ≥2 owners (parallel split or sequenced Wave 1 → Wave 2); **(b)** listed in both audits (or two T1 reports) under different IDs; **(c)** no cleanup worker owns the file (O1 hedge owns `ThmD/**`, `Dist/Dist1/**`, `Dist/Transfer/**`, `Size/**`, `SmcBvs.lean`). Never edit any `def`/`structure` in `statement_guard.sh` protected files (`Assumptions/`, `ThmD/Statement.lean`, `ThmD/Companion.lean`, `ThmS/Statement.lean`, `Model/`, `Prior/ModelPrior.lean`, `Prior/Slab.lean`, `Posterior/Basic.lean`, `Hellinger/Basic.lean`, `LinAlg/LambdaMin.lean`).

| ID | T2 / T1 source | Files & declarations | Owner | Est. L | Flags & sequencing / notes |
|---|---|---|---|---:|---|
| I-01a | T2 `LN-1` (part) | `ThmS/FD/Frame.lean`: dead `TS.mem_Omega_iff` | C1 | 9 | **(a)** `LN-1` spans C1+C2; parallel (disjoint files) |
| I-01b | T2 `LN-1` (part); T1 `N2-X06a` (`lm_le_two_three`) | `ThmS/Consts.lean` (`half_log_le_log_p_sqrt`*, `rN_antitone`), `ThmS/FD/Chi.lean` (`lm_le_two_three`), `ThmS/Reduce.lean` (`red_nWindow`, `pip_scaleY`, `mpm_scaleY`, `prob_le_red`) | C2 | 38 | **(a)** `LN-1` spans C1+C2; **(b)** `lm_le_two_three` in both audits. *Keep `half_log_le_log_p_sqrt` if doing I-12 (`LN-12`) |
| I-02a | T2 `LN-2` (part); T1 `U §4.2`, `ZB-L6`, `ZC-18` | Dead decls in C1 files: `Dist/LemmaX/Moment.lean` (`LX.one_sub_lam`), `Dist/LemmaX/Good.lean` (`LX.slabMean_smul`, T1-only), `Scale/Basic.lean` (`postProb_dH_affine`), `Hellinger/Reduction.lean` (`phi_nonneg`) | C1 | ~19 | **(a)** `LN-2`/`U §4.2` spans C1+C2+C3 (+O1 in I-36/I-37); **(b)** same decls in T2 & T1. Keep `@[simp]` IMPLs (`xcol_affineY`, `Xstd_affineY`, `retained_affineY`) |
| I-02b | T2 `LN-2` (part); T1 `U §4.2`, `ZC-18` | Dead decls in C2 files: `Design/B1.lean` (`B1a_one_le`, `B1b_support`), `Design/B2.lean` (`corrMat_eq_submatrix`), `Design/BR.lean` (`ldes_truth`, paper-named), `Design/LDes.lean` (`zrow_DX`, `Edes_prob_sample5`, `Edes_truth_iff`, `Edes_prob_data`, `wzs_eq`) | C2 | ~67 | **(a)** `LN-2`/`U §4.2` spans C1+C2+C3; **(b)** same decls in T2 & T1. Keep IMPL `TruthSeq.rowLaw_prob` |
| I-02c | T2 `LN-2` (part); T1 `U §4.2`, `ZB-L6`, `ZC-18`, `N2-X06a` | Dead decls in C3 files: `LinAlg/{SpectralCore(12),SpectralDet(3),Proj(3+dot_self_eq_zero_iff'),LambdaMinEig(1),Ridge(1)}`, `Probability/{Gaussian(4+stdGaussPi_eq_map+chiSqMgfLe_of_le_proj+unused 1D),SubExp(2),ChiSquare(1)}`, `Prior/Lemmas(2)`, `Posterior/{ClosedForm(2),Conjugacy(1),GaussInt(1)}` | C3 | ~300 | **(a)** `LN-2`/`U §4.2` spans C1+C2+C3; **(b)** same decls in T2 & T1. Keep IMPL instance at `Gaussian:29`. *(33 T2 decls / −297 L done on `c3` @ `3cc9825f`; check remaining T1 candidates)* |
| I-03 | T2 `LN-3`; T1 `N2-X08a` | `Design/B2.lean:334` (`gram_floor`) vs `ThmS/Design.lean:29` (`gram_floor_one`) | C2 | ~90 | **(b)** verbatim copy in both audits; both files owned by C2 |
| I-04 | T2 `LN-4`; T1 `N2-X15` | Import pruning: extract used decls from `Dist/LemmaX/{Moment,CondLaw,P1}` into new leaves under `Dist/LemmaX/` (not `Posterior/`); drop `Hellinger/Reduction` from `LemmaX/Defs` & `Scale/Basic`; split `Scale/Model.lean` (no Hellinger, re-exported by `Scale/Basic.lean`); update `ThmS/FD/{Defs,Frame}.lean` | C1 | ~3,600–3,900 (metric) | **(a)** `Scale/Model` switch in `ThmS/Reduce.lean:2` spans C1+C2 — **seq: C1 first** (keep `Scale/Basic` re-exporting `Scale/Model` so unassigned `ThmD/Proof` stays intact), **then C2** switches `ThmS/Reduce.lean:2` to `Scale.Model`; **(b)** T2 `LN-4` = T1 `N2-X15` |
| I-05 | T2 `LN-5`; T1 `N2-X16` (ThmS helpers) | Duplicated Part C helpers: `FD/OnGood` vs `FD/Super` (`sq_nn`, `yc_add`, `Qc_eq`, `proj_mu`), `FD/Chi` (`PT_PT_of_subset`), 4× `1 ≤ log n` (`GoodG12`, `Super`, `Threshold`, `Design/LDes`) | C2 | ~40 | **(b)** overlaps T1 `N2-X16`. Consolidate in `ThmS/FD/Chi.lean` (C2), NOT `FD/Frame.lean` (C1) |
| I-06 | T2 `LN-6` | `ThmS/FD/Main.lean:267,309`: merge `Ziv_expect` and `Zi_expect` into `Z_expect` | C2 | ~35 | — |
| I-07 | T2 `LN-7` | `ThmS/FD/Assembly.lean:199,243`: extract `postProb_split_msharp` for `Ziv_pointwise`/`Zi_pointwise` | C2 | ~20 | — |
| I-08 | T2 `LN-8`; T1 `N2-X09` (tail part) | `Dist/LemmaX/SizeAux.lean:75` (`LX.prior_tail_le`) + `Dist/LemmaX/SizeTail.lean:158` vs `ThmS/FD/SizeTail.lean:57` (`prior_tail_gen`) | C1 | ~35–50 | **(a)** spans C1+C2 — **seq: C1 first** generalizes `LX.prior_tail_le` (no `Setting`) & updates `LemmaX/SizeTail`; **then C2** deletes `prior_tail_gen` in `ThmS/FD/SizeTail`; **(b)** T2 `LN-8` = T1 `N2-X09` |
| I-09 | T2 `LN-9`; T1 `N2-X16` (`postProb_mono`) | `postProb` model-event lemmas in `ThmS/{Summaries,Integrate,FD/SizeTail}` vs `ThmS/FD/Frame.lean:357,374` (and `Dist/Dist1/Numeric.lean:46`) | C2 | ~35 | **(a)** spans C2+C1 — **seq: C2 first** consolidates in `ThmS/Summaries.lean` (imports only `FD/Defs`, no cycle) & updates `Integrate`/`FD/SizeTail`; **then C1** imports `Summaries` in `FD/Frame.lean`; **(b)** `postProb_mono` in both audits; **(c)** `Dist1/Numeric:46` is `unassigned: Dist/Dist1` |
| I-10 | T2 `LN-10` | Rayleigh bound `λ_min(G)‖w‖² ≤ wᵀGw`: general lemma in `LinAlg/LambdaMinEig.lean` reused in `FD/SizeDen`, `FD/OnGood`, `Design/B2`, `FD/Under` | C3 | ~20 | **(a)** spans C3+C2 — **seq: C3 first** adds general lemma in `LinAlg/LambdaMinEig.lean` (no `Nonempty`), **then C2** replaces copies in `ThmS/FD/*` & `Design/B2` |
| I-11 | T2 `LN-11` | `ThmS/FD/SizeScale.lean:35` (`TS.sy_sq_eq`) → reuse existing `Dist/LemmaX/Contrast.lean:69` (`LX.sy_sq_eq`) | C2 | ~6 | `LX.sy_sq_eq` already exists and is imported; C2-only edit |
| I-12 | T2 `LN-12` | `ThmS/Design.lean:191` (`design_step`): use `TS.half_log_le_log_p_sqrt` (`ThmS/Consts.lean:55`) | C2 | ~6 | Coordinate with I-01b (both C2): keep `half_log_le_log_p_sqrt` |
| I-13 | T2 `LN-13` | `ThmS/FD/Threshold.lean`: `ev_le_of_tendsto` helper (keep `NCond` in `FD/Frame.lean` unchanged) | C2 | ~80–110 | C2-only (`FD/Frame.lean` untouched) |
| I-14 | T2 `LN-14`; T1 `N2-X05a` (`cIGw`) | `ThmS/FD/SizeDen.lean:29–80`: replace compactness min `cIGw` with explicit lower bound | C2 | ~20–50 | **(b)** overlaps T1 `N2-X05a` (`cIG`/`cIGw`); explicit bound in C2 avoids cross-owner coupling with C1 `Constants`/`DenAux` (`mcB` leaf stays in C1 under I-04) |
| I-15 | T2 `LN-15` | `ThmS/Proof.lean:64` (proof body only), `ThmS/Integrate.lean:240`: `max_le_iff` destructuring | C2 | ~15–20 | Never touch frozen statements of `thm_th_select`/`cor_fixed_effects` |
| I-16 | T2 `LN-16` | Inline small (≤10 L) single-use lemmas in `ThmS/**` | C2 | ~50–70 | **(a)** minor: C2 edits only C2-owned `ThmS/**`; any candidates in `FD/Frame.lean` belong to C1 (skip `FD/Defs.lean`) |
| I-17 | T2 `LN-17` | `ThmS/Design.lean:191` (`design_step`), `ThmS/Integrate.lean:240` (`expectation_bound`): `Finset.sup'` & index bookkeeping | C2 | ~20 | — |
| I-18 | T2 `LN-18` | `ThmS/Design.lean:131` (`log_le_sqrt_self`), `ThmS/FD/Chi.lean:39,49` (`quad_eq_dot_proj`, `log_three_le`) | C2 | 0–15 | Mathlib check only; low priority |
| I-19 | T1 `ZB-L2`, `N2-X14` | Unify spectral diagonalisation & quadratic Gaussian integrals: `Posterior/GaussInt.lean` (`exists_orthDiag'`, `quad_orthDiag'`, `lintegral_exp_neg_*`) vs `Probability/Gaussian.lean` (`exists_orthDiag`, `quad_orthDiag`, `lintegral_exp_*`) → `LinAlg/SpectralCore.lean` | C3 | ~60–70 | **(b)** `ZB-L2` = `N2-X14`; all 3 files owned by C3 |
| I-20 | T1 `ZB-L3`, `N2-X16` (`continuous_quad`) | `Dist/LemmaX/Moment.lean:1188` (`continuous_quad`) → delete & call existing `Probability/Gaussian.lean:400` | C1 | 5 | **(b)** `ZB-L3` = `N2-X16`; `Gaussian:400` already public, C1-only |
| I-21 | T1 `ZB-L4`, `N2-X06a` (ChiSquare) | `Probability/ChiSquare.lean`: derive `ChiSqMgf`/`laurentMassart_*` from `GammaMgf`/`gamma_*`; expose `chi_upper` (`2d+3x`) for `ThmS/FD/Chi.lean` | C3 | ~40–100 | **(a)** `chi_upper` reuse spans C3+C2 — **seq: C3 first** in `Probability/ChiSquare.lean`, **then C2** simplifies `ThmS/FD/Chi.lean:chi_upper`; **(b)** `ZB-L4` ↔ `N2-X06a`. Do NOT change `lem_chi_a` constants (I-40) |
| I-22 | T1 `ZB-L5`, `N2-X16` (`Moment:589–646`) | `Dist/LemmaX/Moment.lean:589–646`: replace rpow subadditivity/Jensen with Mathlib (`Real.add_rpow_le_rpow_add`, `ConcaveOn.map_sum_le`) | C1 | ~25 | **(b)** `ZB-L5` = `N2-X16` |
| I-23 | T1 `ZB-K2` | `Dist/LemmaX/Constants.lean`: value-neutral bookkeeping cleanup only | C1 | ~0–60 | Hold on coarsening constants per `CPA_PLAN` §6 R5 / Q1 (same-proof rule) |
| I-24 | T1 `ZC-5` | `Scale/Basic.lean`: internal inlining of `(b)/(d)/(f)` keeping public signatures | C1 | ~0–60 | Keep public signatures (`ThmD/Proof` is unassigned; `CPA_PLAN` §6 kept original scale lemma) |
| I-25 | T1 `ZC-8` | `Design/BR.lean` (`E0_prob_sample`) reuse `Design/B1.lean` (`B1a_col`) upper-tail proof | C2 | ~50 | Both files owned by C2 |
| I-26 | T1 `ZC-17` | `Design/B2.lean:443–628` (`exists_netQ`, `netQ_*`, `Qemp_lower_of_net`) → call `LinAlg/Net.lean` directly | C2 | ~40 | C2-only if `LinAlg/Net.lean` API suffices; if `Net.lean` needs a helper, **(a) seq: C3 first, then C2** |
| I-27 | T1 `N2-X04` | Expose `Dist/LemmaX/Moment.lean:59–120` (`ell_le_of_subset`) + `FarAux.lean:114–165` in a `Dist/LemmaX/` leaf; reuse in `ThmS/FD/Under.lean:47–122,183–221` (`u_pd_le`, `u_score`, `under_ratio_crude`) | C1 | ~85 | **(a)** spans C1+C2 — **seq: C1 first** exposes in `Dist/LemmaX/` leaf (with I-04), **then C2** simplifies `ThmS/FD/Under.lean` |
| I-28 | T1 `N2-X07` | Unify projection-max noise event: `Dist/LemmaX/{NoiseAux,Noise}` vs `ThmS/FD/{GoodG12,GoodG34}` (`union_chi_le`, `tail_N1`) | C1 | ~60–140 | **(a)** spans C1+C2 (or C3+C1+C2 if moved to `Probability/Gaussian.lean`) — **seq: C1 first** generalizes in `Dist/LemmaX/NoiseAux.lean` (imported by `FD/Frame`), **then C2** reuses in `GoodG12`/`GoodG34` |
| I-29 | T1 `N2-X09` (`wPrior_pow_le`) | Unify `Dist/LemmaX/Moment.lean:33–46` (`wPrior_pow_le`) vs `ThmS/FD/Under.lean:29–40` (`u_wPrior_iter`) → `Prior/Lemmas.lean` | C3 | ~15 | **(a)** spans C3+C1+C2 — **seq: C3 first** adds `wPrior_pow_le` to `Prior/Lemmas.lean`, **then C1 and C2** drop local copies in `Moment.lean` and `FD/Under.lean` |
| I-30 | T1 `N2-X10a` | `ThmS/FD/Frame.lean:187–242` (`msharp_add_le`) vs `Dist/LemmaX/NoiseAux2.lean:184–243` (`mn_add_le`) | C1 | ~55 | Both files owned by C1; keep `msharp_add_le` signature in `Frame.lean` so `FD/OnGood.lean` (C2) is untouched |
| I-31 | T1 `ZA-L1`, `ZA-L2`, `N2-X11` | Scale transfers (`BoundedSNR`/`TruthSeq.unitNoise`, `postProb_scaleY`, `exceptional_scaleY`) duplicated between `ThmS/Reduce.lean:26–125` and `ThmD/Proof.lean:94–243` → move to `Scale/Model.lean` | C1 | ~35–95 | **(a)** spans C1+C2 — **seq: C1 first** adds to `Scale/Model.lean` (with I-04), **then C2** simplifies `ThmS/Reduce.lean`; **(b)** `ZA-L1/L2` = `N2-X11`; **(c)** `ThmD/Proof.lean` caller is `unassigned: ThmD` |
| I-32a | T1 `N2-X16` (C1 micro-dups) | `Dist/LemmaX/{Good:67,Moment:1201}` (`sy_nonneg`), `NoiseAux2:19`/`FD/Frame:165` (`Aof_noiseData`), `Good:53,423`/`Moment:280` (`sq (u+v)`), `NoiseAux:226` (`1 ≤ log n`), `Asymp:12–32` | C1 | ~40 | **(a)** `N2-X16` spans C1+C2+C3 (+O1); parallel C1 slice. Keep `TS.Aof_noiseData` alias in `Frame.lean` for C2 callers (`OnGood`, `Super`) |
| I-32b | T1 `N2-X16` (C2 micro-dups); `N2-X13` (C2 part) | `ThmS/{Consts:86,Proof:29,Summaries:164,FD/GoodG12:36,FD/OnGood:53}`, `ThmS/Integrate.lean:214–236` (`exists_onset_rN`) | C2 | ~40 | **(a)** `N2-X16` spans C1+C2+C3; parallel C2 slice. Do NOT edit `Model/Data.lean` or `Posterior/Basic.lean` defs |
| I-32c | T1 `N2-X16` (C3 micro-dups) | `0 ≤ v ⬝ᵥ v` in `LinAlg/Proj:79`, `LinAlg/Ridge:140`, `Probability/Gaussian:33` → Mathlib `dotProduct_self_star_nonneg` | C3 | ~15 | **(a)** `N2-X16` spans C1+C2+C3; parallel C3 slice |
| I-33 | T1 `ZA-L3` | `ThmD/Statement.lean` (25 L doc-only), `ThmD/NonVacuity.lean` (308 L off-cone), `Size/Tail.lean` (9 L placeholder, imported by `SmcBvs.lean`) | unassigned: ThmD / Size | 9–34 | **(c)** O1 hedge owns `ThmD/**`, `Size/**`, `SmcBvs.lean`. **Keep `NonVacuity.lean`** (`WORKER_RULES.md`) and **never edit/delete `ThmD/Statement.lean`** (`STRICT` in `statement_guard.sh`) |
| I-34 | T1 `ZA-L4`, `N2-X13` (`ThmD`), `N2-X16` (`ThmD/Numeric:19`) | `ThmD/Numeric.lean`: inline `log_le_four_rpow`, fold `exists_onset_six` into `exists_onset_design`, Mathlib `isLittleO_log_rpow_atTop` | unassigned: ThmD | ~30 | **(b)** `ZA-L4` ↔ `N2-X13`/`N2-X16`; **(c)** O1 hedge owns `ThmD/**` |
| I-35 | T1 `ZA-L5` | `ThmD/Proof.lean:73–85`: `le_trans (le_max …)` ladder → `max_le_iff` | unassigned: ThmD | ~9 | **(c)** O1 hedge owns `ThmD/**` (proof body only; never touch frozen mains) |
| I-36 | T1 `U §4.2`, `ZC-18`, `N2-X16` (`Dist1`) | `Dist/Dist1/Meas.lean` (`D1.meas_igDens` — *actually used at line 197, NOT dead!*), `Dist/Dist1/Numeric.lean` (`ssd_pos_of_not_const`, `postProb_mono`), `Dist/Dist1.lean` (`supSize`) | unassigned: Dist/Dist1 | ~15–25 | **(b)** `U §4.2` ↔ `ZC-18`; **(c)** O1 hedge owns `Dist/Dist1/**` |
| I-37 | T1 `U §4.2`, `ZC-18` | `Dist/Transfer/Comb.lean`: dead `Transfer.mem_halfFam` | unassigned: Dist/Transfer | 4–6 | **(b)** `U §4.2` ↔ `ZC-18`; **(c)** O1 hedge owns `Dist/Transfer/**` |
| I-38 | T2 `LN-19` | Paper-only reuse (`THM2.md` citing Thm 1 for Parts A–C tools) | none (paper-only) | 0 | Paper team scope only |
| I-39 | T1 `ZB-L1`, `N2-X05b`, `CPA_PLAN` §10 | Step 3 denominator (`DenAux`, `P1`, `ThmS/FD/SizeDen`) → Stirling/Gamma-inequality route | none (route change) | ~50–90 net (`STEP3_NOTE.md`) | Deferred per `STEP3_NOTE.md` (recommendation (ii)); not Wave 1 cleanup |
| I-40 | T1 `N2-X06b` | Switch Lean Thm 1 `lem_chi_a` (`2d log 2 + 4x`) to `2d + 3x` | none (owner option) | ~30 | Withdrawn in `N2_cross.md` §0 (shifts constants; forbidden under `COMMON.md` §0) |

### Summary of flags (Neon)
- **Counts (45 rows):** C1 = 13 (`I-01a, 02a, 04, 08, 20, 22, 23, 24, 27, 28, 30, 31, 32a`), C2 = 18 (`I-01b, 02b, 03, 05, 06, 07, 09, 11, 12, 13, 14, 15, 16, 17, 18, 25, 26, 32b`), C3 = 6 (`I-02c, 10, 19, 21, 29, 32c`), unassigned (O1 hedge) = 5 (`I-33`–`I-37` + O1 call sites in `I-09`, `I-31`), out-of-scope = 3 (`I-38`–`I-40`).
- **(a) Sequencing required (9 coupled items; parallel splits in `I-01`, `I-02`, `I-16`, `I-32`):**
  - **C1 → C2:** `I-04` (`Scale/Model` import in `ThmS/Reduce`), `I-08` (`LX.prior_tail_le` → `ThmS/FD/SizeTail`), `I-27` (`ell_le_of_subset` → `ThmS/FD/Under`), `I-28` (`NoiseAux` projection-max → `GoodG12/34`), `I-31` (`Scale/Model` transfers → `ThmS/Reduce`).
  - **C2 → C1:** `I-09` (`ThmS/Summaries` model-event lemmas → `ThmS/FD/Frame`).
  - **C3 → C2:** `I-10` (`LinAlg/LambdaMinEig` Rayleigh → `FD/*` & `Design/B2`), `I-21` (`Probability/ChiSquare:chi_upper` → `FD/Chi`), plus `I-26` only if `LinAlg/Net` needs a helper.
  - **C3 → C1 & C2:** `I-29` (`Prior/Lemmas:wPrior_pow_le` → `Moment` & `FD/Under`).
- **(b) Cross-audit duplicates (16 items):** `I-01b` (`LN-1`/`N2-X06a`), `I-02a/b/c` (`LN-2`/`U §4.2`/`ZB-L6`/`ZC-18`/`N2-X06a`), `I-03` (`LN-3`/`N2-X08a`), `I-04` (`LN-4`/`N2-X15`), `I-05` (`LN-5`/`N2-X16`), `I-08` (`LN-8`/`N2-X09`), `I-09` (`LN-9`/`N2-X16`), `I-14` (`LN-14`/`N2-X05a`), `I-19` (`ZB-L2`/`N2-X14`), `I-20` (`ZB-L3`/`N2-X16`), `I-21` (`ZB-L4`/`N2-X06a`), `I-22` (`ZB-L5`/`N2-X16`), `I-31` (`ZA-L1,L2`/`N2-X11`), `I-34` (`ZA-L4`/`N2-X13,X16`), `I-36`/`I-37` (`U §4.2`/`ZC-18`).
- **(c) Unassigned (O1 hedge owns; no cleanup worker):** `I-33` (`unassigned: ThmD / Size`; note `ThmD/Statement.lean` is `STRICT` in `statement_guard.sh` and `NonVacuity.lean` must be kept), `I-34` (`unassigned: ThmD`), `I-35` (`unassigned: ThmD`), `I-36` (`unassigned: Dist/Dist1`; note `D1.meas_igDens` is used at line 197), `I-37` (`unassigned: Dist/Transfer`), plus O1 call sites in `I-09` (`Dist1/Numeric`) and `I-31` (`ThmD/Proof`).
