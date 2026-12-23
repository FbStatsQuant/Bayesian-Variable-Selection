# O2: Lean length ledger and Lean redundancy / logic-chain audit, Theorem 2 + Corollary 1

Author: O2 (Opus 5.5, Team T2), CP-A phase, 2026-12-08. Branch `dept/theory-t2-short` at 8685d29b (tree identical to
tag `lean-thm2-original` for `Lean/SmcBvs/`). **Read-only audit: no Lean was built or run.** Every claim below comes
from reading the source and from a static name-reference analysis (method in §0). Anything that would need a build
to confirm is marked **UNVERIFIED**. "Code lines" means non-blank, non-comment lines (block and line comments and
docstrings removed), counted the same way as `scripts/check.sh` strips comments.

## 0. Method

- **Mains** (from `Lean/scripts/check.sh`, `MAINS`): Thm 2 = `SmcBvs.thm_th_select` (`ThmS/Proof.lean:64`) and
  Cor 1 = `SmcBvs.cor_fixed_effects` (`ThmS/Proof.lean:189`). Both are stated **and** proved in `ThmS/Proof.lean`.
  `ThmS/Statement.lean` keeps only the definitions; the headers were moved verbatim. Thm 1 mains: `thm_th_dist`,
  `thm_th_dist_window`, `thm_th_dist_density`, `thm_th_dist_window_density` (all in `ThmD/Proof.lean`).
- **File closure** = transitive `import SmcBvs.*` closure of `ThmS/Proof.lean`, which is the module of the mains.
  This is the BRIEF §2 "Lean length".
- **Declaration closure**: every `theorem/lemma/def/abbrev/structure/instance` in the union of both closures was
  extracted (1,219 declarations in the Thm 2 files). Each one was given the set of declarations whose
  short name or qualified suffix occurs in its body, and I took reachability from the mains. The name matching
  is **over-inclusive** (two declarations with the same short name are both counted as used), so "reachable" is an
  upper bound and "dead" is a lower bound: anything called dead below is really unreferenced. I checked every
  dead candidate with `git grep -w` over `Lean/SmcBvs/**`. In each case the only hits were the declaration itself,
  docstrings or comments, or other dead declarations. `@[simp]` lemmas and instances are marked **IMPL** ("possibly
  implicit use") and are not counted as dead.
- Scripts and raw output are in my scratchpad (not committed): `closure.py`, `decls2.py`, `ledger.py`.

## 1. Ledger

### 1.1 Headline numbers

| Measure | Files | Total lines | Code lines |
|---|---:|---:|---:|
| **Thm 2 file closure (BRIEF §2 "Lean length")** | **75** | **20,122** | **16,104** |
| of which Thm 2-only (`ThmS/**`, 25 files) | 25 | 6,292 | 5,095 |
| of which shared with the Thm 1 closure (50 files, **all** non-`ThmS` files) | 50 | 13,830 | 11,009 |
| Thm 1 file closure (for comparison) | 65 | 17,694 | 14,298 |
| **Declarations reachable from the Thm 2 mains** (upper bound) | — | — | **≈11,581** |
| of which in `ThmS/**` | — | — | ≈4,770 |
| of which in shared files | — | — | ≈6,811 |
| In Thm 2 closure files but reachable only from Thm 1 mains | — | — | 3,215 (177 decls) |
| In Thm 2 closure files, reachable from no main (dead; §2.1) | — | — | 434 (58 decls; 8 lines IMPL) |

**Reading.** About 4,500 total lines (3,649 code lines) of the BRIEF-defined Lean length of Thm 2 are code that the
Thm 2 proof never uses. They are in the closure only because whole Thm 1 files are imported for a few declarations
(item T1). The real proof content is ≈11.6k code lines, and ≈4.8k of those are Thm 2-specific.

The two frozen headers (`thm_th_select` 29 statement lines and `cor_fixed_effects` ≈30, `ThmS/Proof.lean`) and
the 48 code lines of `ThmS/Statement.lean` are signed text. They cannot be shortened.

Files outside both closures: `Design/Basic.lean` (23, docs only), `Size/Tail.lean` (9, docs only),
`ThmD/NonVacuity.lean` (308, a Thm 1 companion). None of them counts toward the Thm 2 length.

### 1.2 Files of the Thm 2 closure

`S` = also in the Thm 1 closure (a shared tool: changing it needs manager coordination). "reach" = code lines of the
declarations reachable from the Thm 2 mains.

| File | total | code | reach | shared |
|---|---:|---:|---:|:-:|
| `Assumptions/Basic.lean` | 69 | 29 | 22 | S |
| `Design/B1.lean` | 282 | 203 | 186 | S |
| `Design/B2.lean` | 823 | 660 | 629 | S |
| `Design/BR.lean` | 526 | 409 | 374 | S |
| `Design/LDes.lean` | 711 | 573 | 499 | S |
| `Dist/Dist1/Meas.lean` | 270 | 224 | 172 | S |
| `Dist/Dist1/Noise.lean` | 113 | 97 | 49 | S |
| `Dist/Dist1/Prod.lean` | 90 | 70 | 61 | S |
| `Dist/LemmaX/Asymp.lean` | 48 | 34 | 29 | S |
| `Dist/LemmaX/CondLaw.lean` | 337 | 295 | **4** | S |
| `Dist/LemmaX/Constants.lean` | 398 | 313 | 189 | S |
| `Dist/LemmaX/Contrast.lean` | 180 | 139 | 132 | S |
| `Dist/LemmaX/ContrastMarg.lean` | 221 | 197 | 189 | S |
| `Dist/LemmaX/Defs.lean` | 36 | 17 | 3 | S |
| `Dist/LemmaX/DenAux.lean` | 230 | 206 | 59 | S |
| `Dist/LemmaX/GaussDens.lean` | 85 | 72 | 66 | S |
| `Dist/LemmaX/Moment.lean` | 1,369 | 1,236 | **37** | S |
| `Dist/LemmaX/Noise.lean` | 428 | 375 | **0** | S |
| `Dist/LemmaX/NoiseAux.lean` | 249 | 197 | 88 | S |
| `Dist/LemmaX/NoiseAux2.lean` | 277 | 225 | 76 | S |
| `Dist/LemmaX/NumAux.lean` | 149 | 126 | 113 | S |
| `Dist/LemmaX/P1.lean` | 351 | 302 | 246 | S |
| `Dist/LemmaX/P1Aux.lean` | 98 | 81 | 72 | S |
| `Dist/LemmaX/SizeAux.lean` | 239 | 209 | 47 | S |
| `Hellinger/Basic.lean` | 34 | 15 | 8 | S |
| `Hellinger/Reduction.lean` | 397 | 317 | **0** | S |
| `LinAlg/LambdaMin.lean` | 21 | 7 | 2 | S |
| `LinAlg/LambdaMinEig.lean` | 125 | 96 | 83 | S |
| `LinAlg/Net.lean` | 272 | 228 | 215 | S |
| `LinAlg/Proj.lean` | 217 | 159 | 115 | S |
| `LinAlg/Ridge.lean` | 216 | 149 | 123 | S |
| `LinAlg/Spectral.lean` | 35 | 3 | 0 | S |
| `LinAlg/SpectralCore.lean` | 676 | 494 | 312 | S |
| `LinAlg/SpectralDet.lean` | 508 | 406 | 373 | S |
| `Model/Data.lean` | 72 | 23 | 15 | S |
| `Model/Truth.lean` | 78 | 30 | 20 | S |
| `Posterior/Basic.lean` | 63 | 25 | 16 | S |
| `Posterior/ClosedForm.lean` | 457 | 349 | 313 | S |
| `Posterior/Conjugacy.lean` | 71 | 50 | 33 | S |
| `Posterior/GaussInt.lean` | 168 | 137 | 118 | S |
| `Prior/Lemmas.lean` | 392 | 332 | 288 | S |
| `Prior/ModelPrior.lean` | 40 | 15 | 7 | S |
| `Prior/Slab.lean` | 42 | 17 | 10 | S |
| `Probability/ChiSquare.lean` | 400 | 319 | 193 | S |
| `Probability/Gaussian.lean` | 552 | 454 | 381 | S |
| `Probability/SubExp.lean` | 867 | 714 | 651 | S |
| `Scale/Basic.lean` | 349 | 255 | 135 | S |
| `ThmD/Companion.lean` | 44 | 14 | 7 | S |
| `ThmD/Numeric.lean` | 130 | 110 | 51 | S |
| `ThmD/Statement.lean` | 25 | 2 | 0 | S |
| `ThmS/Consts.lean` | 140 | 112 | 93 | |
| `ThmS/Design.lean` | 320 | 284 | 272 | |
| `ThmS/FD/Assembly.lean` | 296 | 264 | 251 | |
| `ThmS/FD/Chi.lean` | 276 | 209 | 190 | |
| `ThmS/FD/Defs.lean` | 79 | 34 | 23 | |
| `ThmS/FD/Frame.lean` | 388 | 265 | 239 | |
| `ThmS/FD/Good.lean` | 57 | 44 | 34 | |
| `ThmS/FD/GoodDefs.lean` | 89 | 62 | 52 | |
| `ThmS/FD/GoodG12.lean` | 185 | 147 | 137 | |
| `ThmS/FD/GoodG34.lean` | 195 | 163 | 153 | |
| `ThmS/FD/Main.lean` | 373 | 322 | 309 | |
| `ThmS/FD/OnGood.lean` | 354 | 294 | 284 | |
| `ThmS/FD/SizeDen.lean` | 344 | 292 | 282 | |
| `ThmS/FD/SizeScale.lean` | 180 | 147 | 137 | |
| `ThmS/FD/SizeTail.lean` | 352 | 312 | 299 | |
| `ThmS/FD/Super.lean` | 401 | 328 | 316 | |
| `ThmS/FD/SuperExp.lean` | 248 | 220 | 210 | |
| `ThmS/FD/Threshold.lean` | 299 | 261 | 253 | |
| `ThmS/FD/Under.lean` | 396 | 336 | 326 | |
| `ThmS/FD/UnderMass.lean` | 232 | 195 | 185 | |
| `ThmS/Integrate.lean` | 363 | 306 | 288 | |
| `ThmS/Proof.lean` | 224 | 167 | 156 | |
| `ThmS/Reduce.lean` | 190 | 148 | 117 | |
| `ThmS/Statement.lean` | 137 | 48 | 39 | |
| `ThmS/Summaries.lean` | 174 | 135 | 125 | |
| **Total (75)** | **20,122** | **16,104** | **≈11,581** | 50 S |

### 1.3 Lean per paper step (`THM2.md` §4)

The mapping uses the module docstrings, which cite THM2 lemma labels, and works at file granularity. THM2 line
ranges are given for orientation (heading to heading; they include the statements).

| Paper step (THM2.md lines) | Lean files | code (file) | reach | of which ThmS-only |
|---|---|---:|---:|---:|
| §1–§2 definitions, signed statement | `Model/*`, `Prior/{ModelPrior,Slab}`, `Posterior/Basic`, `Assumptions/Basic`, `Hellinger/Basic`, `LinAlg/LambdaMin`, `ThmD/{Statement,Companion}`, `ThmS/Statement` | 225 | 146 | 48 |
| A.1–A.2 slab integral, closed form (173–200) | `Posterior/{Conjugacy,GaussInt,ClosedForm}` (Thm 1) | 536 | 464 | 0 |
| A.3 invariance (202–208) | `Scale/Basic` (+ `Hellinger/Reduction`, imported, 0 used) | 572 | 135 | 0 |
| A.4 smoother, determinant (210–236) | `LinAlg/{Ridge,Proj,SpectralCore,SpectralDet,LambdaMinEig,Spectral}` (Thm 1) | 1,307 | 1,006 | 0 |
| A.5 prior weights, cutoff (238–255) | `Prior/Lemmas` (Thm 1); cutoff = Thm 1's `mcut` (R4) | 332 | 288 | 0 |
| A.6 summaries (257–269) + outer Markov | `ThmS/Summaries` | 135 | 125 | 135 |
| A.7 rate lower bound (271–279) | **none** (only for note 3, not encoded) | 0 | 0 | 0 |
| B.1–B.2 (287–311) | `Design/B1`, `Probability/SubExp` (Thm 1 L-DES) | 917 | 837 | 0 |
| B.3 (313–352) | `LinAlg/Net`, `Design/B2` (Thm 1 L-DES) | 888 | 844 | 0 |
| B.4 (354–360) | **none**: bypassed by R1 (Thm 1's event $\mathcal E_0$, `BR_E`, $M_E=2\bar\kappa$) | 0 | 0 | 0 |
| B.5 (o), (ii): design event $\mathcal E^+_{\rm des}$ | `Design/{LDes,BR}` (Thm 1, at window $M=1$) | 982 | 873 | 0 |
| B.5 (i)–(vi) + Step 2 (362–431, 705–711) | `ThmS/Design` | 284 | 272 | 284 |
| Part C setting, contrast coordinates, (C.1), $n_0$ definitions (434–470) | `ThmS/FD/{Defs,Frame}` | 299 | 262 | 299 |
| Part C ingredients reused from Thm 1 (contrast marginals (C.2), envelope (C.3), numerator, $\chi^2$ mgf, Gaussian tails) | `Dist/LemmaX/*` (16 files), `Probability/{Gaussian,ChiSquare}`, `Dist/Dist1/Noise` | **4,894** | 1,973 | 0 |
| C.1 $\chi^2$ facts + projection differences (472–483) | `ThmS/FD/Chi` | 209 | 190 | 209 |
| C.2 size tail (485–525) | `ThmS/FD/{SizeDen,SizeScale,SizeTail}` | 751 | 718 | 751 |
| Good event + C.3 (527–549) | `ThmS/FD/{GoodDefs,GoodG12,GoodG34,Good}` | 416 | 376 | 416 |
| C.4 (551–573) | `ThmS/FD/OnGood` | 294 | 284 | 294 |
| C.5–C.6(a) (575–598) | `ThmS/FD/Super` | 328 | 316 | 328 |
| C.6(b) (599–602) | `ThmS/FD/SuperExp` | 220 | 210 | 220 |
| C.7–C.8 (604–631) | `ThmS/FD/Under` | 336 | 326 | 336 |
| C.9 (633–648) | `ThmS/FD/UnderMass` | 195 | 185 | 195 |
| threshold $n_0$ (650–654) | `ThmS/FD/Threshold` (+ `exists_n0FD`) | 261 | 253 | 261 |
| Proof of Theorem FD (656–687) | `ThmS/FD/{Assembly,Main}` | 586 | 560 | 586 |
| D Step 1 (693–703) | `ThmS/Reduce` | 148 | 117 | 148 |
| D Steps 3–4, (D.1) (713–735) | `ThmS/Integrate` + Thm 1 `Dist/Dist1/{Prod,Meas}`, `ThmD/Numeric` | 710 | 572 | 306 |
| D Steps 5–7, constants $\Delta1$, Cor (i) (737–766) | `ThmS/{Proof,Consts}` | 279 | 249 | 279 |
| D Step 8 (notes 3, 5) (768–782) | **none** (notes not encoded, CP1 S1) | 0 | 0 | 0 |
| **Total** | | **16,104** | **≈11,581** | **5,095** |

**Ten largest blocks (by reachable code lines).**

| # | Block | reach | file code |
|---|---|---:|---:|
| 1 | Part C ingredients reused from Thm 1 (`LemmaX`, Gaussian, $\chi^2$) | 1,973 | 4,894 |
| 2 | A.4 smoother and determinant (`LinAlg/*`) | 1,006 | 1,307 |
| 3 | B.5 (o), (ii) design event (`LDes`, `BR`) | 873 | 982 |
| 4 | B.3 (`Net`, `B2`) | 844 | 888 |
| 5 | B.1–B.2 (`B1`, `SubExp`) | 837 | 917 |
| 6 | C.2 size tail | 718 | 751 |
| 7 | D Steps 3–4 (D.1) | 572 | 710 |
| 8 | Proof of Theorem FD | 560 | 586 |
| 9 | A.1–A.2 closed form | 464 | 536 |
| 10 | C.3 good event | 376 | 416 |

Blocks 1–5 and 9 are Thm 1 Lean, reused unchanged. The largest Thm 2-specific blocks are C.2 (751), the FD proof
(586), C.3 (416), C.7–C.8 (336), C.5–C.6(a) (328), Steps 3–4 (306), the Part C frame (299), C.4 (294), B.5 (284),
Steps 5–7 (279) and the threshold (261).

Largest single `ThmS` declarations (code lines): `sizeTail_general` 125 (`FD/SizeTail.lean:154`),
`design_step` 123 (`Design.lean:191`), `expectation_bound` 117 (`Integrate.lean:240`), `thm_th_select` 111
(`Proof.lean:64`, 29 of them frozen statement), `gram_floor_one` 93 (`Design.lean:29`), `under_mass_le` 93
(`FD/UnderMass.lean:52`), `SG_bad_le` 91 (`FD/SizeScale.lean:82`), `ups_expect` 88 (`FD/SuperExp.lean:157`),
`m_H_expect` 87 (`FD/Main.lean:169`), `den_win` 81 and `win_pt` 79 (`FD/SizeDen.lean:172,89`),
`under_ratio_good` 81 (`FD/Under.lean:225`).

### 1.4 What the Lean proof covers (this decides what "Lean lines" means per step)

- **Signed Lean statement** (CP1 signed 6d60bb7c, `CP1_thm2.md` §0, `ThmS/Proof.lean:64,189`):
  `thm_th_select` = Thm 2 items 1–4. Item 1 is (a) and (b) in the $O_P$ form, with $K_\varepsilon,n'_\varepsilon$
  chosen before the law. Item 2 is $J_n=\emptyset\Rightarrow\Pi=1$. Item 3 is the PIP inequality on every defined
  posterior. Item 4 is $E^*\{1-\Pi(S_0\mid D_n)\}\le C_Er_n$ and $P^*$(HPM $=$ MPM $=S_0$) $\ge1-2C_Er_n$ for every
  tie rule. `cor_fixed_effects` = Cor 1 (i)–(iv). The hypotheses are the **random-design** A1–A6, $1\le s_0\le s$,
  A7′(a), and A7′(b) from any $n_\beta$, with $P^*$ and $E^*$ outer (D-S1) and HPM over every tie rule (D-S2).
- **It is the full theorem, not a fixed-design core.** Every Part has a Lean counterpart:
  - Part A: A.1–A.4 are Thm 1 Lean; A.5 is `Prior/Lemmas` plus Thm 1's cutoff `mcut`; A.6 is `ThmS/Summaries`.
  - Part B: B.1–B.3 are Thm 1's L-DES at window $M=1$. B.5 is all items; (vii) is replaced by the outer-measure
    route described under P3.
  - Part C: all of it, as Theorem FD `TS.thmFD`.
  - Part D: Steps 1–7.
- **No Lean counterpart:** Lemma A.7 and Step 8 notes 3 and 5. They are not clauses of the signed statement
  (CP1 S1). Note 7 is how item 1 is built, and note 8 is the quantifier order of `cor_fixed_effects`. Lemma B.4 is
  also absent, because R1 bypasses it. So the Lean length is 0 for A.7, B.4 and Step 8.
- Measured per step: **~59% of the reachable Lean (≈6.8k of 11.6k) is Thm 1 Lean reused unchanged** (Parts A, B
  and the Part C ingredients). Thm 2's own Lean (≈4.8k) is Part C (≈3.6k), Part D (≈0.75k), B.5 (≈0.27k) and A.6
  (≈0.13k).

## 2. Audit

### 2.1 Dead declarations (unreferenced from all six mains; confirmed by `git grep -w`)

**Thm 2-only (`ThmS/**`), 47 code lines:**

| Declaration | file:line | code |
|---|---|---:|
| `TS.half_log_le_log_p_sqrt` | `ThmS/Consts.lean:55` | 8 |
| `TS.rN_antitone` | `ThmS/Consts.lean:75` | 4 |
| `TS.lm_le_two_three` | `ThmS/FD/Chi.lean:30` (the docstring of `chi_upper` names it, but the proof takes the G-C1 route through `log_three_le`) | 7 |
| `TS.mem_Omega_iff` | `ThmS/FD/Frame.lean:176` | 9 |
| `TS.PD.red_nWindow` | `ThmS/Reduce.lean:43` | 2 |
| `TS.PD.pip_scaleY` | `ThmS/Reduce.lean:130` (used only by the dead `mpm_scaleY`) | 3 |
| `TS.PD.mpm_scaleY` | `ThmS/Reduce.lean:134` | 7 |
| `TS.PD.prob_le_red` | `ThmS/Reduce.lean:163` (the docstring names it; the proof uses `outerExpLE_of_red`) | 7 |

**Shared files, also unreachable from the Thm 1 mains, 387 code lines.** Deleting them cannot break Thm 1, but the
files are shared tools (coordinate):

| File | Declarations (line, code) | code |
|---|---|---:|
| `LinAlg/SpectralCore.lean` | `McSmooth_eq_ridge`:61 (2), `posDef_resolvent`:213 (6), `Msmooth_eq_resolvent`:223 (15), `McSmooth_eigenvalues`:334 (16), `one_sub_Msmooth_ge_one_sub_proj`:368 (5), `one_sub_Msmooth_ge_inv`:375 (18), `Qscore_ge_norm`:400 (15), `one_sub_McSmooth_ge`:418 (17), `McSmooth_mono_submatrix`:460 (6), `McSmooth_anti_c`:481 (6), `McSmooth_mono_cols`:511 (5), `Msmooth_mono_cols`:524 (4; named in the `FD/Super.lean` docstring but not used) | 115 |
| `Probability/Gaussian.lean` | `stdGaussPi_map_smul`:87 (10), `gaussianReal_one_abs_ge_le`:170 (6), `gaussianReal_one_abs_gt_le`:177 (4), `lintegral_exp_quad`:334 (31); instance:29 (1, IMPL) | 51 + 1 IMPL |
| `Design/LDes.lean` | `zrow_DX`:267 (2), `Edes_prob_sample5`:542 (23), `Edes_truth_iff`:612 (3), `Edes_prob_data`:617 (9), `wzs_eq`:662 (1); instance `TruthSeq.rowLaw_prob`:591 (3, IMPL) | 38 + 3 IMPL |
| `LinAlg/Proj.lean` | `colProj_unique`:85 (17), `colProj_mul_A`:119 (4), `colProj_posSemidef`:169 (7) | 28 |
| `Probability/SubExp.lean` | `B1_1_upper_centered`:629 (13), `B1_1_lower_centered`:644 (12) | 25 |
| `Prior/Lemmas.lean` | `lem_prior_b`:170 (3), `lem_prior_c`:193 (17) | 20 |
| `Design/BR.lean` | `ldes_truth`:505 (18) | 18 |
| `Posterior/ClosedForm.lean` | `likG_nonneg`:189 (2), `marginal_lik_lintegral`:354 (13) | 15 |
| `Scale/Basic.lean` | `postProb_dH_affine`:253 (11); `@[simp]` `xcol_affineY`:102, `Xstd_affineY`:124, `retained_affineY`:126 (4, IMPL) | 11 + 4 IMPL |
| `Posterior/Conjugacy.lean` | `lem_IGint_lintegral`:46 (11) | 11 |
| `Posterior/GaussInt.lean` | `lintegral_exp_neg_sq`:50 (10) | 10 |
| `LinAlg/SpectralDet.lean` | `gapSupp_zero`:251 (3), `Dfac_empty`:294 (4), `Dfac_ge_one_sub`:466 (2) | 9 |
| `Design/B1.lean` | `B1a_one_le`:207 (3), `B1b_support`:259 (5) | 8 |
| `LinAlg/LambdaMinEig.lean` | `eigenvalue_le_of_rayleigh`:45 (6; used only by the dead `McSmooth_eigenvalues`) | 6 |
| `Probability/ChiSquare.lean` | `GammaMgf.of_map`:334 (5) | 5 |
| `Design/B2.lean` | `corrMat_eq_submatrix`:817 (3) | 3 |
| `Dist/LemmaX/Moment.lean` | `LX.one_sub_lam`:687 (3) | 3 |
| `LinAlg/Ridge.lean` | `ridgeK_inv_mul`:70 (2) | 2 |
| `Hellinger/Reduction.lean` | `phi_nonneg`:33 (1) | 1 |

Several of these are statements a paper lemma names (`lem_prior_b`, `lem_prior_c`, `marginal_lik_lintegral`,
`ldes_truth`, `lem_IGint_lintegral`, `lintegral_exp_quad`). The proofs do not need them, but they may serve as
documentation of a paper statement. Keep or delete: the Lean Dept decides.

### 2.2 Single-use declarations (inlining candidates)

- In `ThmS/**`, 130 of the 241 reachable theorem/lemma declarations have exactly one user. Together they are
  3,339 code lines, of which 428 are statement lines. Inlining a long single-use lemma saves only its statement
  (it becomes a `have`) and costs build granularity. **Recommended: inline only the small ones.** There are 51
  single-use lemmas of at most 10 lines (298 code lines, 94 statement lines). Estimated net saving ≈ 50–70 lines
  (UNVERIFIED).
- The large single-use ones are natural units, and inlining them would not shorten anything. Examples:
  `sizeTail_general`→`sizeTail_msharp`, `design_step`→`expectation_bound`, `gram_floor_one`→`design_step` (see
  R1), `under_mass_le`→`a_under_le`, `SG_bad_le`→`sizeTail_general`, `den_win`→`den_sign`,
  `win_pt`→`den_win`, `m_eps_le`→`m_ev_eps` (see L1).
- Shared files: 225 single-use declarations reachable from Thm 2, 3,358 code lines. These are Thm 1 structure and
  out of T2's scope.

### 2.3 Audit table (estimated saving in Lean code lines; "ThmS" = Thm 2-only files, "shared" needs coordination)

| id | tag | location | what | proposal | est. saving | risk / what must be re-checked |
|---|---|---|---|---|---:|---|
| LN-1 | D | `ThmS/{Consts,FD/Chi,FD/Frame,Reduce}` (§2.1) | 8 unreferenced Thm 2 declarations | delete | 47 (ThmS) | none; one build |
| LN-2 | D | 19 shared files (§2.1) | 50 declarations unreferenced by all six mains | delete, or move to an `archive` doc file | ≈380 (shared) | Thm 1 owners must agree; IMPL items stay; Lean Dept build |
| LN-3 | R | `ThmS/Design.lean:29` `gram_floor_one` vs `Design/B2.lean:334` `gram_floor` | **verbatim copy** (diff: hypothesis A5 for one set $T$ instead of all $\lvert T\rvert\le q$; one comment) | state the single-set form once in `B2.lean`; `gram_floor` becomes `fun T hT hTq => gram_floor_one … (hA5 T hT hTq)` | ≈90 (shared B2) | B2 is Thm 1 L-DES; only call site `B2.lean:775`; T1 coordination |
| LN-4 | T | import graph: `FD/Frame` imports `LemmaX.Moment` (1,236 code, 37 used: `ell_nonneg`, `ell_ratio_eq`, `continuous_quad`); `FD/Defs` imports `LemmaX.P1`→`CondLaw` (295, 4 used)→`Noise` (375, 0 used); `LemmaX/Defs` and `Scale/Basic` import `Hellinger/Reduction` (317, 0 used) | **3,649 code lines (≈4,500 total) in the Thm 2 file closure are never used by Thm 2** | move the few used declarations into small leaf files (e.g. `LemmaX/Ell.lean`, the `postNum_eq_sum`/`modelMass` pair out of `CondLaw`), and drop the `Hellinger.Reduction` import from the files on Thm 2's path | **file-level Lean length −3,600 code / ≈−4,500 total**; 0 at declaration level | pure restructuring of shared Thm 1 files; no proof changes, but the Thm 1 import graph changes; manager + Lean Dept. This is the single largest reduction of the BRIEF §2 metric |
| LN-5 | R | `FD/OnGood.lean:26–124` vs `FD/Super.lean:36–70`, `FD/Chi.lean:178`, `FD/GoodG12.lean:29`, `FD/Threshold.lean:34`, `Design/LDes.lean:643` | duplicated helpers: `sq_nn`=`fd_sq_nonneg`, `yc_add`=`fd_yc_add`, `Qc_eq`=`fd_Qc_eq`, `proj_mu`=`fd_proj_mu` (OnGood private copies of Super's public ones), `PT_PT_of_subset` = `colProj_mul_of_subset` in mulVec form; **four** proofs of $1\le\log n$ (`one_le_log_of_three_le`, `fd_one_le_log`, `m_one_le_log`, shared `log_ge_one`) | one copy in `FD/Frame` or `FD/Chi`, which every Part C file imports; use `log_ge_one` | ≈40 (ThmS) | none |
| LN-6 | R | `FD/Main.lean:267` `Ziv_expect` (40) and `:309` `Zi_expect` (41) | two near-identical proofs. They differ only in the coefficients $(a,b)=(s_0,0)$ vs $(1,e)$ of `underTerm`/`ups`, and `m_H_expect` is already parametric in $(a,b)$ | one lemma `Z_expect` over any $Z$ with a pointwise bound $P+G+aU+b\Upsilon$; `thmFD` instantiates it twice | ≈35 (ThmS) | none |
| LN-7 | R | `FD/Assembly.lean:199` `Ziv_pointwise`, `:243` `Zi_pointwise` | the same split $\{\lvert S\rvert>m^\sharp\}\cup\{\lvert S\rvert\le m^\sharp,\ldots\}$ + `postProb_mono` + `postProb_union_le` + `postProb_le_sum_lr` (≈25 lines each) | helper `postProb_split_msharp` (event $B$ ↦ bound); paper analogue: Z^(i) is Z^(iv)'s bound plus the superset term (see P5) | ≈20 (ThmS) | none |
| LN-8 | R | `FD/SizeTail.lean:57` `prior_tail_gen` (38) vs `Dist/LemmaX/SizeAux.lean:75` `LX.prior_tail_le` | re-proof "without `Setting`" (the docstring says so); same statement and same proof | weaken `LX.prior_tail_le`'s hypothesis from `Setting P n p X β t` to `(hnc, |S₀| ≤ K, 1 ≤ p)`; Thm 1's call (`LemmaX/SizeTail.lean:158`) passes `h.nonconst` etc. | ≈35 (shared SizeAux) | Thm 1 call site; T1 coordination |
| LN-9 | R | `Summaries.lean:48,68`, `FD/Frame.lean:357,374`, `Integrate.lean:52`, `FD/SizeTail.lean:44` | model-event lemmas for `postProb` proved three times: monotonicity (`postProb_model_mono` 18 / `postProb_mono` 15), union (`postProb_model_add_le` 20 / `postProb_union_le` 12), complement (`postProb_model_add_compl` 17), $\le1$ (`postProb_le_one'` 10) | one set in `Summaries` (which imports only `FD/Defs`; `Frame` can import it); the Frame versions are specialised to `noiseData` | ≈35 (ThmS) | **UNVERIFIED**: the Frame versions carry `hy`/`hn3` hypotheses, so the statement shapes must be matched |
| LN-10 | R | `FD/SizeDen.lean:255` `lambdaMin_gram_mul_le` (22), `FD/OnGood.lean:96` `lambdaMin_sub` (16), `Design/B2.lean` `rayleigh_supp`, `FD/Under` C.8(a) via `GapSupp` | "$\lambda_{\min}(G)\lVert w\rVert^2\le w^\top Gw$" re-derived from the `ciInf` definition in several places | one general lemma in `LinAlg/LambdaMinEig.lean` (no `Nonempty`; $w=0$ trivial), used everywhere | ≈20 (ThmS + shared) | small |
| LN-11 | R | `FD/SizeScale.lean:35` `TS.sy_sq_eq` (20) vs `Dist/LemmaX/Contrast.lean:69` `LX.sy_sq_eq` | the first step re-derives $(n-1)s_y^2=\lVert y_c\rVert^2$ | start from `LX.sy_sq_eq` | ≈6 (ThmS) | none |
| LN-12 | R | `Design.lean:191` `design_step` (proof of $J_n\subseteq J^{\rm samp}$) | re-derives $\log(p\sqrt n)=\log p+\tfrac12\log n\ge\tfrac12\log n$ inline (`hlp`, `hlogp`, `hT0`) although `Consts.half_log_le_log_p_sqrt` (dead) proves it | use the lemma (it then stops being dead) | ≈6 (ThmS) | none |
| LN-13 | L | `FD/Threshold.lean` (261) + `FD/Frame.lean:132` `NCond` | each `m_ev_*` (`delta`, `delta2`, `rho`, `floor`, `logN`, `sig`, `prior`, `q`) re-runs "$K(\log m)^k/(m-1)\le r$ eventually" by `calc`/`field_simp` from `m_ev_pow`; `m_eps_le` (70) bounds $\epsilon_n$ by three explicit inequalities | one helper `ev_le_of_tendsto` (if $f\to0$ then eventually $f\le r$), with the sequences proved $\to0$ by `Tendsto` algebra ($\delta_n\log n\to0$, $(\upsilon_n-1)\log n\to0$) | ≈80–110 (ThmS) | **UNVERIFIED** (needs a prototype); `NCond` fields unchanged, so nothing downstream changes |
| LN-14 | L | `FD/SizeDen.lean:29–80` `cIGw`, `igDens_contW`, `cIGw_isLeast`, `cIGw_le`, `cIGw_pos` (≈34) | $c'_{\rm IG}$ defined as a minimum over $[1/2,2]$ (compactness, continuity, attainment) | define it as the explicit lower bound $b_+^{0.51}\Gamma(0.51)^{-1}2^{-1.51}e^{-2b_+}$ ($v^{-1.51}\ge2^{-1.51}$, $e^{-b_+/v}\ge e^{-2b_+}$ on $[1/2,2]$); same in the paper (C.2) | ≈20 (ThmS); paper ≈0 | $c_{\rm den}$, $C_T$ are existence constants (not frozen) |
| LN-15 | L | `Proof.lean:64` (items 1, 4), `Integrate.lean:240` (`hnW`, `hnE`, `hn2s`, `hnB`, `hnN0`, `hnNR`) | index bookkeeping by chains of `le_max_left/right` | `simp only [max_le_iff] at hn` once, then `obtain` | ≈15–20 (ThmS) | none |
| LN-16 | L | 51 single-use `ThmS` lemmas of at most 10 lines (§2.2) | single-use intermediates | inline as `have` | ≈50–70 (ThmS) | **UNVERIFIED** net; readability |
| LN-17 | L | `Design.lean:191` `design_step` (123), `Integrate.lean:240` `expectation_bound` (117) | constant and index bookkeeping (`choose Cf Nf`, sums over $s_0'\le s$ as bounds for maxima, repeated `n ≥ …` facts) | `Finset.sup'` for $C^\circ$, $n^\circ$ (the paper's maxima); bundle the index facts in one `structure` | ≈20 (ThmS) | **UNVERIFIED** |
| LN-18 | T | `Design.lean:131` `log_le_sqrt_self` (12), `FD/Chi.lean:49` `log_three_le` (10), `FD/Chi.lean:39` `quad_eq_dot_proj` (8) | elementary facts that may have Mathlib forms | `Real.log_le_rpow_div` gives only $\log x\le2\sqrt x$, enough only if the call sites accept $M=1/2$ (they do not as written); no confident Mathlib name for the other two | 0–15 | **UNVERIFIED**; no Mathlib name claimed |
| LN-19 | R (paper) | Lean reuse: B.1–B.3 and B.5 (o), (ii) are Thm 1's L-DES (`Design/{B1,B2,LDes,BR}`, window $M=1$); A.1–A.4 are Thm 1's; C.2's contrast marginals, envelope (C.3) and numerator are Thm 1's Lemma X (`ContrastMarg`, `thmTa`, `lemNum`) | THM2.md re-proves all of these ("Every lemma is proved here", l.159); in Lean there is one copy | paper: cite §A.1 / §A.2 for B.1–B.3, the (o)/(ii) bounds, A.1–A.4 and the C.2 envelope/numerator | Lean 0; paper: large (for the paper auditors to size) | the citation must match the Thm 1 statement exactly (window $M=1$, same $C_q$, $c_1$, $c_2$, $n_B$; CP1_thm2 §3.2 says so) |

**Totals (estimates).**
- **Declaration-level** (proof content), `ThmS`: LN-1, 5, 6, 7, 9, 11, 12, 13, 14, 15, 16, 17 give ≈390–470 code
  lines, about 8–10% of ≈4,770.
- **Declaration-level**, shared: LN-2, 3, 8, 10 give ≈520.
- **File-level metric:** LN-4 removes another ≈3,600 code lines (≈4,500 total) from the BRIEF §2 Lean length
  without touching any proof.
- **Combined:** Thm 2 Lean length about 16.1k → ≈11.5k code lines (20.1k → ≈14.6k total lines). Over 75% of this
  comes from LN-4, which only re-organises imports.

### 2.4 Lean route vs paper route ("Lean to paper" candidates)

Start from `PAPER_DELTA_thm2.md`, plus what the reading above found. "Shorter in Lean" means a candidate for the
paper.

| id | THM2 place | Lean route | shorter where | paper candidate? |
|---|---|---|---|---|
| P1 (=R1) | Lemma B.4 and B.5(ii): (E) with $M_E=2s^2\bar\kappa/\varphi^2$ (l.354–360, 394–396) | Thm 1's event $\mathcal E_0$ (`BR_E`), $M_E=2\bar\kappa$; Lemma B.4 not needed; the extra $e^{-n/(576L^4)}$ is already inside $5pe^{-c_2n/L^4}$ (`EdesPlus_prob_sample5`) | Lean (0 new lines) | **yes**: drop Lemma B.4 and the (ii) proof, cite Thm 1's (E) bound; paper −10 lines; $M_E$ is not a frozen constant |
| P2 (=R4) | A.5(d) cutoff $m^\sharp_n$ | Thm 1's `mcut` at $t=0$ | Lean (reuse) | **yes**: cite Thm 1's cutoff, keep only the two properties used ($R_m\le n^{-(s_0+2)/2}$, $m\le s_0+C\log n$) |
| P3 | B.5(vii) (Borel functions of $X^r$) and the Part C Borel remark (l.425–427, 449–450); Step 3 "$\{Cy^r=0\}$ is null" (l.716) | Step 4 uses Tonelli with the measurable good set $G_1=(\mathrm{toMeasurable}\,G^c)^c\subseteq G$; the design event needs **no** measurability; Step 3 needs no "a.s." because both losses are 1 on a constant response (`Integrate.lean` docstring) | Lean | **yes, partly**: B.5(vii) and the Step 3 null-event sentence can go; noise-side joint measurability of the losses is still used (`meas_lossIncl`, `meas_lossExact`, `Dist1/Meas`). Paper ≈−5 lines. Check the paper's $E^*$ reading matches D-S1 |
| P4 (G-C1 + Chi docstring) | C.1(a) "exact $\chi^2_{\lvert J\rvert}$ by full column rank (F$_w$)" (l.528–529) and the monotonicity in $d$ | quadratic forms $z^\top Pz$ with $P$ symmetric idempotent and $\operatorname{tr}P\le d$; one Chernoff bound; no rank argument | Lean | **yes**: (G2)–(G4) and C.6(b) need only "trace $\le d$"; drop the full-rank/exact-law sentence and the "$d\le d'$" clause; paper ≈−3 lines. (F$_w$) is still used for the determinant factor of C.5 |
| P5 | "Bound for $Z^{(i)}$" re-runs the $Z^{(iv)}$ argument (l.675–681) | Lean also duplicates it (LN-6, LN-7) | neither | **yes**: under BM($c$), $J^{\rm samp}=S_0$, so $\{S\ne S_0\}\subseteq\{S\not\supseteq S_0\}\cup\{\text{supersets}\}$ and $Z^{(i)}\le Z^{(iv)}+\pi(\text{supersets},\lvert S\rvert\le m^\sharp)$; paper ≈−4 lines, Lean ≈−50 (LN-6 + LN-7) |
| P6 (=G-C2) | C.2 Taylor bound on the window | $\log v\le v-1$ and elementary bounds on $1/v$ | equal | no |
| P7 (=R2) | C.2 scale event by Chebyshev ($E\Delta^2$) | two exponential tails (`SG_bad_le`, 91 lines), because the repo has no Gaussian 4th moments | **paper** (Chebyshev ≈4 lines) | no; Lean cost only |
| P8 (=R3) | interlacing (C.4(c), C.8(a)) | rank-one updates, Rayleigh bound on $S_0\cup J'(S)$ | paper (one word) | no |
| P9 | C.1(b) via the $\chi^2$ density | truncated mgf from the projection mgf (`chi_trunc`, 55 lines) | paper | no |
| P10 | threshold $n_0$ (l.650–654) | `Threshold.lean` (261) | paper | no; see LN-13 for the Lean side |
| P11 (=K-C9, K-FD) | $2^{s_0}-1$ per fibre; explicit $C_{\rm FD}$ pieces | $2^{s_0}$; existence constants | equal | no |
| P12 | Lemma A.7, Step 8 notes 3 and 5 | not in Lean (not clauses of the signed statement) | — | **owner option only.** The notes travel with the signed statement, so their proofs stay unless the owner drops the notes (paper −25 lines: A.7 ≈9, note 3 ≈7, note 5 ≈4) |

## 3. Summary for the lead

- **Lean length (BRIEF §2)** of Thm 2 + Cor 1: 75 files, **20,122 lines / 16,104 code lines**. 50 of the files
  (13,830 / 11,009) are shared with the Thm 1 closure; the 25 `ThmS` files are 6,292 / 5,095.
- **Declarations actually used** by the two mains: ≈11.6k code lines (≈4.8k Thm 2-specific). **3,649 code lines
  of the closure are never used by Thm 2** (434 of them by no main at all).
- The **Lean proof covers the full random-design theorem** (Parts A–D, Steps 1–7). Lemmas A.7 and B.4 and Step 8
  have no Lean counterpart.
- **Biggest Lean levers.**
  - LN-4 (import pruning; ≈−3.6k code lines of the metric, no proof change).
  - LN-2 and LN-1 (dead code; ≈−430).
  - LN-3 (`gram_floor_one` is a verbatim copy; −90).
  - LN-13 (threshold bookkeeping; ≈−100, UNVERIFIED).
  - LN-6 and LN-7 (merge the $Z^{(i)}$ and $Z^{(iv)}$ proofs; −55).
- **Lean-to-paper.** P1 (drop Lemma B.4), P2 (Thm 1's cutoff), P3 (no design measurability), P4 (trace bound
  instead of the exact $\chi^2$ law), P5 ($Z^{(i)}$ via $Z^{(iv)}$), and LN-19 (cite Thm 1 for B.1–B.3, A.1–A.4 and
  the C.2 envelope/numerator: the paper re-proves what Lean shares).
