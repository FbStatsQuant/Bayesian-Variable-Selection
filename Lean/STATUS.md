# STATUS — Theorem 1 Lean proof

**Phase: CP2 accepted by HQ and merged to main at 3f318abe (11-30). Now working toward CP3 (check.sh final mode: no sorry; `#print axioms` standard for Thm 1 and the n₀(M) companion; Neon module reviews).** Statement frozen at e91b0c75. After CP3 + freeze (tag `lean-thm1-original`, `Lean/archive/thm1-original/`): stop (owner).

| Item | State |
|---|---|
| Lake project, toolchain, Mathlib pin | done (`lakefile.toml`, v4.35.0-rc2, Mathlib 065356127b1d) |
| Model, prior, posterior, Hellinger definitions | done, compiling |
| Assumptions `a:th-gl` … `a:th-bs` | done, compiling (`Assumptions/Basic.lean`) |
| Theorem 1 statement `SmcBvs.thm_th_dist` | done, proof `sorry` |
| `scripts/check.sh` | done; MAINS = `thm_th_dist`, `thm_th_dist_window`; final mode fails until the 14 Lemma X sorries close |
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
| `Probability/SubExp.lean` + `Design/B1.lean`: B1.0, B1.1, i.i.d. Chernoff tails, B1(a) P(E₁ᶜ) ≤ 4p e^{−n/(576L⁴)}, B1(b), B1(c); B2core Step 2 tails | **proved** |
| `Design/LDes.lean` L-DES assembly: (L1) null event 𝓝_T a.s. `null_ae`; (L2) `Gam_posSemidef`, `Gam_diag`; (L3) `Edes_prob_sample5` P(E_desᶜ) ≤ 5p e^{−c₂n/K⁴}, `Edes_prob_data` (outer measure under `iidLaw`); (L4) `ldes_truth`: n₀ = max(n_B, n_c), for n ≥ n₀ and M ≤ √n/log n the tail bound and `DesConclusions` (L-DES §3 (i)–(v)) | **proved** |
| `ThmD/NonVacuity.lean` **G-d**: `nonvacuous_general` — the law N(0, I₂), p = 2, β* = 0, σ* = 1 satisfies all six assumptions for every constant tuple (s, A ≥ 1, L ≥ 1, cψ > 0, b̄ > 0) | **proved** |
| CP2 summary, remaining gaps, revised estimate | `CP2.md`; Neon CP2b read MATCH 9.5/10, 0 blocking (`plan/NEON_CP2b_STATEMENT_READ.md`) |
| CP3 interfaces (lead-fixed, DECISIONS L-9): `lemmaT`, `lemmaX`, `dist1_good` | stated (sorry); Neon CP3a read MATCH 9.8/10, 0 blocking (`plan/NEON_CP3a_INTERFACE_READ.md`) |
| `ThmD/Companion.lean` `thm_th_dist_window` (n₀(M) companion, Q1): `N(M)` before the law; window hypotheses at `c = C_q M + 1` at each `n` | stated (sorry); Neon CP3b read MATCH 9.9/10, 0 blocking (`plan/NEON_CP3b_COMPANION_READ.md`) |
| `Dist/Transfer.lean` Lemma T (W1) + `Dist/Transfer/{Comb,Rad,Ghost,PropR,Extend}` | **proved** (0 sorry; axioms standard); Neon CP3d MATCH 9.9. Proved bound δ/2 ≤ δ; outer-measure fallback **not used** (bad set ⊆ measurable countable union, `measure_mono`) |
| `Dist/LemmaX.lean` Lemma X (W2): X0 skeleton `Dist/LemmaX/{Defs,Constants,Contrast,Noise,CondLaw,P1,Moment,SizeTail,Far,Good}` | `lemmaX` **assembled** (§7, 0 own sorry) from 21 sorry'd sub-lemmas; Neon CP3c X0 read MATCH 9.4/10, 21/21 sub-lemmas true, 0 blocking (`plan/NEON_CP3c_LEMMAX_X0_READ.md`). X1 done: Constants, Contrast, Noise proved (7 closed, M1/M2/N1/N2 applied; Neon CP3d 9.6); **14 left** (CondLaw 2, P1 4, Moment 2, SizeTail 2, Far 1, Good 3); X2 (P1, SizeTail, Far) W2 in progress |
| `Dist/Dist1.lean` DIST-1 good-event form (W1) + `Dist/Dist1/{Prod,Meas,Noise,Numeric,Pointwise}` | **proved** modulo `lemmaX` (0 own sorry; helpers axioms standard; `dist1_good` carries `sorryAx` only via `lemmaX`); Neon CP3d MATCH 9.8. Cs = √(C_X²+C_X/2+1+C_T), C_T = 4(34(A+9)+2), M0s = max M0 2s |
| `ThmD/Proof.lean` Thm 1 + n₀(M) companion (W1) + `ThmD/Numeric.lean`, `ldes_window` (`Design/LDes.lean`) | **proved** modulo `lemmaX` (0 own sorry; statements identical to e91b0c75 / CP3b; `sorryAx` only via `lemmaX`); Neon CP3d MATCH 9.9. cH = 1/(4Cs²), M0 = max 1 (Cs² M0s), N(M) = max(n0s, nB, ⌈6^{1/cH}⌉, n_R, n_M), n_M = ⌈(4 max M 1)⁴⌉+3 |
| `PAPER_DELTA.md` | running: D1, D2, D3, S1, G1, G2 |

`sorry` count (committed): 14 (Lemma X sub-lemmas only; Thm 1 and the companion are proved modulo them). Axioms of the main theorem: `propext, sorryAx, Classical.choice, Quot.sound`.

**Open obligations for wiring:** none (𝓝_T a.s. and Corr PSD closed in `Design/LDes.lean`).

**Neon CP2a follow-ups:** all closed (M1 W2; M2, N2, N3 W1).
