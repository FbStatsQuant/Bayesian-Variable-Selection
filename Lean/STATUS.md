# STATUS — Theorem 1 Lean proof

**Note (2026-12-22).** Dated record of the Theorem 1 task. The library now has 50 audited mains (list: `MAINS` in
`scripts/check.sh`); their current state is in `REVISION_2026-12.md`. Files named below that no longer exist (`Dist/Transfer.lean`,
`Dist/LemmaX.lean`, `Dist/Dist1.lean`) were removed or replaced in the shortening of 2026-12-09.

**Phase: THM1_SIZE (owner order 2026-12-07): Theorem 1 at the signed statement (size clause `d_H > ε ∨ |S| > s₀ + C₁M`, `C₁ = 33/Cs²` bound before `L`; `THM1.md` L-Δ1…L-Δ10). Baseline 721cbf6f tagged `lean-thm1-v1-presize`, provenance in `Lean/ARCHIVE_TAGS.md`. Statements + full proof written (`dist1_good` size clause restored; `thm_th_dist`, `thm_th_dist_window` signed forms; `thm_th_dist_density`, `thm_th_dist_window_density` = the 721cbf6f statements); desktop single-file checks clean, axioms standard. `CP1_thm1_size.md`; CP1 signed by HQ at d8d681e3 (L-11). check.sh final mode PASSED on NOTS at 92625225 (Slurm job 3143042; `CP3_thm1_size.md`). CP3: Sol-1 PASS-WITH-MINORS 9.8, Neon PASS-WITH-MINORS 9.8, 0 blocking (`plan/SOL_CP3_SIZE_READ.md`, `plan/NEON_CP3_SIZE_READ.md`); doc minors fixed. Frozen: tag `lean-thm1-original` (provenance in `Lean/ARCHIVE_TAGS.md`). HQ reruns check.sh at the joint Thm 1 + Thm 2 merge.**


| Item | State |
|---|---|
| Lake project, toolchain, Mathlib pin | done (`lakefile.toml`, v4.35.0-rc2, Mathlib 065356127b1d) |
| Model, prior, posterior, Hellinger definitions | done, compiling |
| Assumptions `a:th-gl` … `a:th-bs` | done, compiling (`Assumptions/Basic.lean`) |
| Theorem 1 `SmcBvs.thm_th_dist` | **proved at the signed statement** (THM1_SIZE 2026-12-07: size clause, `∃ C1 > 0` before `∀ L`; `CP1_thm1_size.md`; Sol-1 9.5, Neon 9.8, 0 blocking). Pre-size statement (e91b0c75 + v1.1 `bbar→κbar`, `BoundedEffects→BoundedSNR`) kept as `thm_th_dist_density`; stated and proved in `ThmD/Proof.lean` |
| `scripts/check.sh` | done; MAINS = `thm_th_dist`, `thm_th_dist_window`, `thm_th_dist_density`, `thm_th_dist_window_density` (THM1_SIZE); Slurm-aware (no taskset in a job) |
| Fidelity table + Neon read + proof plan | `CP1.md` (Neon: MATCH-WITH-LISTED-DEVIATIONS, 9.5/10, 0 blocking) |
| [P1] T01 read (top risk, Lemma X) | done 11-30: no false step; +3–5 agent-days (contrast basis U / density f₀, T01(ii) envelope) |
| `Prior/Lemmas.lean` lem:prior (a)–(e) | **proved** (0 sorry; axioms standard) |
| `Posterior/` Conjugacy + GaussInt + ClosedForm: lem:IGint; k-dim Gaussian integral; lem:slab integral; prop:closed eq. (m) `marginal_lik_lintegral`; **G-a** `postNum_univ_pos_lt_top` (n ≥ 1), `postProb_mem_Icc`; conditional law of v `cond_law_integral` | **proved** |
| `Probability/ChiSquare.lean` (F1) Gamma tails, (F2)=lem:chi(a), Laurent–Massart, Gamma mgf (mgf-characterised, L-8) | **proved** |
| `LinAlg/` (Spectral umbrella; Ridge, Proj, LambdaMinEig, SpectralCore, SpectralDet): lem:slab min-form, lem:spec (a)–(e), X.md §1 monotonicity, colProj, G-c | **proved** (det ratios by rank-one updates, not interlacing) |
| `Probability/Gaussian.lean` (F3), (F4), rotation invariance, linear functionals, `ChiSqMgf` for projections, `ChiSqMgfLe` under a projection | **proved** |
| `Hellinger/Reduction.lean` L-HELL: normal affinity closed form, **G-b** affinity ∈ [0,1], (H-pop) general target `hellinger_sq_le` / `dH_sq_le`, (H-id) `H_id` | **proved** |
| `Scale/Basic.lean` L-SCALE: `ystd` invariance, posterior unchanged, draw-wise `dH_affine`, reduced truth `TruthSeq.affine`, law of reduced data | **proved** |
| `LinAlg/Net.lean` (volumetric 1/10-net, net-to-sphere) + `Design/B2.lean` (B2(a) Gram floor, (b) DG, (c) ND, (d) window, (e) n_B; `E2_of_net` deterministic B2-core) | **proved** |
| `Probability/SubExp.lean` + `Design/B1.lean`: B1.0, B1.1, i.i.d. Chernoff tails, B1(a) P(E₁ᶜ) ≤ 4p e^{−n/(576L⁴)}, B1(b) (B1(c) removed at v1.1); B2core Step 2 tails | **proved** |
| `Design/LDes.lean` L-DES assembly: (L1) null event 𝓝_T a.s. `null_ae`; (L2) `Gam_posSemidef`, `Gam_diag`; (L3) `Edes_prob_sample5` P(E_desᶜ) ≤ 5p e^{−c₂n/K⁴}, `Edes_prob_data` (outer measure under `iidLaw`); (L4) `ldes_truth` (v1.1: moved to `Design/BR.lean`, on 𝓔⁺_des): n₀ = max(n_B, n_c), for n ≥ n₀ and M ≤ √n/log n the tail bound and `DesConclusions` (L-DES §3 (i)–(v)) | **proved** |
| `ThmD/NonVacuity.lean` **G-d**: `nonvacuous_general` — the law N(0, I₂), p = 2, β* = 0, σ* = 1 satisfies all six assumptions for every constant tuple (s, A ≥ 1, L ≥ 1, cψ > 0, κ̄ > 0) (v1.1: `BoundedSNR`, Var(xᵀβ*) = 0); `nonvacuous_signal` — same law with β* = (√κ̄, 0), s ≥ 1: all six hold and 0 < Var(xᵀβ*) = κ̄σ*² (A6 with content) | **proved** |
| CP2 summary, remaining gaps, revised estimate | `CP2.md`; Neon CP2b read MATCH 9.5/10, 0 blocking (`plan/NEON_CP2b_STATEMENT_READ.md`) |
| CP3 interfaces (lead-fixed, DECISIONS L-9, L-11): `lemmaT`, `lemmaX`, `dist1_good` | **proved** (were stated with sorry at CP3a; Neon CP3a read MATCH 9.8/10, `plan/NEON_CP3a_INTERFACE_READ.md`); `dist1_good` carries the size clause since THM1_SIZE |
| `ThmD/Companion.lean` `thm_th_dist_window` (n₀(M) companion, Q1): `N(M)` before the law; window hypotheses at `c = C_q M + 1` at each `n` | **proved** (Neon CP3b read MATCH 9.9/10, `plan/NEON_CP3b_COMPANION_READ.md`); size clause since THM1_SIZE; pre-size form `thm_th_dist_window_density` |
| `Dist/Transfer.lean` Lemma T (W1) + `Dist/Transfer/{Comb,Rad,Ghost,PropR,Extend}` | **proved** (0 sorry; axioms standard); Neon CP3d MATCH 9.9. Proved bound δ/2 ≤ δ; outer-measure fallback **not used** (bad set ⊆ measurable countable union, `measure_mono`) |
| `Dist/LemmaX.lean` Lemma X (W2): X0 skeleton `Dist/LemmaX/{Defs,Constants,Contrast,Noise,CondLaw,P1,Moment,SizeTail,Far,Good}` | **proved** (0 sorry; axioms standard): X0 skeleton (W2; Neon CP3c 9.4), X1 Constants/Contrast/Noise (W2; CP3d 9.6), X2 P1/SizeTail/Far (W2), X3 CondLaw/Good/Moment (W1); Neon CP3e MATCH 9.9 (`plan/NEON_CP3e_FINAL_MODULE_REVIEW.md`) |
| `Dist/Dist1.lean` DIST-1 good-event form (W1) + `Dist/Dist1/{Prod,Meas,Noise,Numeric,Pointwise}` | **proved** (0 sorry; axioms standard); Neon CP3d MATCH 9.8. Cs = √(C_X²+C_X/2+1+C_T), C_T = 4(34(A+9)+2), M0s = max M0 2s. THM1_SIZE: size clause `|S₀| + 33t/log n < |S|` restored (`D1.not_size_of_not_badX`, bridge `D1.supSize_eq_S0_card`) |
| `Design/BR.lean` (v1.1) Lemma BR: E₀, (1.1) `muVec_eq_sigU`, (P0) `E0_prob_sample` P(E₀ᶜ) ≤ e^{−n/(576L⁴)}, (P) `EdesPlus_prob_sample5` ≤ 5p e^{−c₂n/L⁴}, (E) `BR_E`, (C) `BR_C_floor`, `card_le_qwin` (s₀ ≤ q_n); v1.1 `DesConclusions`, `ldes_window`, `ldes_truth` on 𝓔⁺_des | **proved** |
| `ThmD/Proof.lean` Thm 1 + n₀(M) companion (W1) + `ThmD/Numeric.lean`, `ldes_window` (`Design/BR.lean` at v1.1) | **proved** (0 sorry; axioms standard; statements identical to e91b0c75 / CP3b until THM1_SIZE; now the signed size-clause forms + `_density` forms); Neon CP3d MATCH 9.9. cH = 1/(4Cs²), M0 = max 1 (Cs² M0s), N(M) = max(n0s, nB, ⌈6^{1/cH}⌉, n_R, n_M), n_M = ⌈(4 max M 1)⁴⌉+3; C1 = 33/Cs² (THM1_SIZE) |
| `PAPER_DELTA.md` | D1, D2, D3, S1 (companion proved), G1, G2; v1.1: V1 (A6 with extended variance), G2 note |
| `HANDOFF.md` | written (module map, conventions, gotchas) |

`sorry` count: **0**. Axioms of all four `MAINS` (`thm_th_dist`, `thm_th_dist_window`, `thm_th_dist_density`, `thm_th_dist_window_density`): `propext, Classical.choice, Quot.sound` (desktop single-file check 2026-12-07; NOTS check.sh final mode PASSED at 92625225, Slurm job 3143042).

**Open obligations for wiring:** none (𝓝_T a.s. and Corr PSD closed in `Design/LDes.lean`).

**Neon CP2a follow-ups:** all closed (M1 W2; M2, N2, N3 W1).

## SHORT status (2026-12-09)
- `lean/thm1-short` = `lean/thm2-short` = one tree, Lean at **e65714b7** (cleanup + O1a); later commits docs only.
- NOTS job 3164335: `statement_guard.sh` PASS, `check.sh` FINAL PASS, `#print axioms` of all six mains =
  [propext, Classical.choice, Quot.sound].
- Length (code lines, import-closure metric): Thm 1 14,298 → 12,827 (−10.3%); Thm 2 16,104 → 12,605 (−21.7%).
- Next: fresh Fable verifier per theorem (manager), then tags `lean-thm1-short` / `lean-thm2-short`.
- Read first: `tasks/SHORT/LEDGER.md`, `tasks/SHORT/HANDOFF_MAP.md`, `tasks/SHORT/STEP3_NOTE.md`,
  `tasks/SHORT/O1/O1_REPORT.md`, `PAPER_DELTA.md` § SHORT, `tasks/SHORT/COMMON.md`.
