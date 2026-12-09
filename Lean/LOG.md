# Lean Department, Theorem 1 task: log

- 2026-11-30 — Task lead started (brief `Lean/BRIEF.md` @ 53163eca). Read POLICIES v2.0, paper §2–§3 (954a81f1), PROOF.md v1.0,
  shared L-SCALE, L-HELL, L-DES, W3-DIST STATEMENT §0–§3, DIST12, X.md §0–§1, T.md header, old LEAN_PLAN.
- 2026-11-30 — Lake project `Lean/` (SmcBvs) set up; Mathlib oleans unpacked from the shared cache (no download).
  Model, prior, posterior, Hellinger, assumptions and Theorem 1 statement written; build green with 1 expected `sorry`
  (commit 3bb3991f). `scripts/check.sh` written and tested (checkpoint mode passes; final mode fails as expected on the
  `sorry`; axiom-keyword regex tested on a sample).
- 2026-11-30 — Neon partner spawned (antigravity / gemini-4-neon, thought_level high) for the independent fidelity read.
  Sonnet 5.5 worker spawned for the Mathlib coverage survey (`.rc_tmp/workers/mathlib_survey.md`).
- 2026-11-30 — Survey back (`plan/MATHLIB_SURVEY.md`); gaps folded into CP1 §3. Neon read back: MATCH-WITH-LISTED-DEVIATIONS,
  9.5/10, 0 BLOCKING, 1 MINOR (n₀(M) uniformity remark, now scope item S1 / Q1), 3 NOTE; N2 adopted (`1 ≤ M0` in the
  statement). Report committed as `plan/NEON_CP1_READ.md`; CP1 §2 filled. Check (checkpoint mode) passes, 1 sorry.
  CP1 reported to the manager; waiting for HQ approval. Neon kept for reuse.
- 2026-11-30 — Owner GO on CP1 (via HQ, manager): statement frozen as approved (D1–D3, S1); 2 concurrent workers allowed;
  n₀(M) companion theorem is a CP3 deliverable. main had moved (5c12ce9f, HQ_DECISIONS); lean/thm1 rebased onto it
  (manager: "rebase OK"), check re-run (PASS, 1 sorry), cite step PASS (40/40) at HEAD c156e5fa, pushed
  `c156e5fa:main` fast-forward. **CP1 merged to main at c156e5fa.** `PAPER_DELTA.md` started (D1, D2, D3, S1).
- 2026-11-30 — [P1] T01 read by the lead (PROOF_v3.tex §1–§2, T01(i), T01(ii), T01(iii), thm:Ta, lem:num, lem:den) against
  X.md §0–§7. No step found false. Every [P1] item X.md uses is finite-dimensional or elementary. Two items were not in the
  CP1 plan: (1) the orthonormal contrast basis `U` (`UᵀU = I`, `UUᵀ = C`) and the density `f₀` of `y_c = Uᵀyʳ` on ℝ^{n−1},
  needed by lem:num / lem:den; (2) the T01(ii) envelope (short). Together about +3–5 agent-days on modules 2 and 12. This
  is not "much larger than planned", so there is no early alert to the manager. Recorded for CP2.
- 2026-11-30 — CP2 wave 1: lead fixed the `lem:prior` statements (`Prior/Lemmas.lean`, d718288c). Workers (Sonnet 5.5,
  high, 2 concurrent, cores 0-3 / 4-7, no git writes):
  - W1: `lem:prior` (a)–(e) proofs and `lem:IGint` (`Posterior/Conjugacy.lean`);
  - W2: `lem:spec` (a)–(e), the `M^{(c)}` / `Q^{(c)}` monotonicity of X.md §1, the column projection, and guard lemma G-c
    (`LinAlg/Spectral.lean`).
- 2026-11-30 — W1 done: `lem:prior` (a)–(e) proved (statements unchanged; (a) by a telescoping partial-sum identity, no Beta
  integral) and `lem:IGint` (Bochner + lintegral) + `igDens_integral`. 0 sorry, `#print axioms` standard. Committed.
- 2026-11-30 — W1: `Probability/ChiSquare.lean` proved (ChiSqMgf / ChiSqMgfLe, lem_chi_a, Laurent–Massart both tails with
  1 ≤ N, Gamma mgf from `gammaPDFReal`, Gamma tails, generic sub-gamma tails). 0 sorry, axioms standard. Next W1:
  `Probability/Gaussian.lean`.
- 2026-11-30 — W1: `Probability/Gaussian.lean` proved: `stdGaussPi`, rotation invariance, `aᵀz ~ N(0,‖a‖²)`, scaling, (F3)
  (non-strict, all σ), (F4) `lintegral_exp_quad` (Hermitian A, (1−A) PosDef), `chiSqMgf_proj` (P idempotent, trace r),
  `chiSqMgfLe_of_le_proj`, `lintegral_exp_le_proj` (X.md §3 Step 2 bound). 0 sorry, axioms standard.
- 2026-11-30 — W2: `LinAlg/` proved (1,700 lines, 0 sorry, axioms standard): ridge min-form of Q and Q^{(c)} (lem:slab
  deterministic part), lem:spec (a)–(e), X.md §1(ii) monotonicity in columns and c, `colProj` with its characterisation,
  G-c `lambdaMin_eq_min_eigenvalues`. Routes differ from [P1] (min-form instead of functional calculus; determinant
  ratios by one-column matrix-determinant-lemma updates instead of Cauchy interlacing). The statements are as in [P1]; no
  step was false. Full `check.sh --allow-sorry` PASS (1 sorry, main theorem).
- 2026-11-30 — Neon CP2a statement read (Prior, IGint, ChiSquare, Gaussian, LinAlg): MATCH-WITH-MINOR-GAPS, 9.3/10, 0
  BLOCKING, 2 MINOR, 4 NOTE (`plan/NEON_CP2a_STATEMENT_READ.md`). Both MINORs are missing bridges for wiring X.md, not
  wrong statements: M1 `colProj` trace = rank ≤ #columns (→ W2), M2 `s = 0` case of the N(0,s²) tail (→ W1). N2
  (`wPrior_ge` export) and N3 (rectangular isometry `Uᵀ`, the contrast map) are queued for the Lemma X wiring. N1 and N4
  need no action.
- 2026-11-30 — W2: `LinAlg/Net.lean` (volumetric net `(1+2/ε)^d` from `addHaar_ball_of_pos`; net-to-sphere with the source
  constants; ≤ 21^{dim V} in V-coordinates) and `Design/B2.lean` (B2(a)–(e); window `mcut`/`qwin`/`Cq`; `E2_of_net`, a
  deterministic implication from net events to E₂(q)). 0 sorry, axioms standard. The Moore–Penrose root of B2core is
  replaced by a CFC square-root factor (a different route, not a delta). Open obligations: the null event 𝓝_T (a.s.) and
  `Corr` PSD, to be discharged at the wiring step.
- 2026-11-30 — W1: `Probability/SubExp.lean` + `Design/B1.lean` proved (1,290 lines, 0 sorry, axioms standard): B1.0–B1.1,
  i.i.d. Chernoff tails, B1(a)–(c), and the B2core Step 2 tails (exp(−n/(6400L⁴)), exp(−n/(768L⁴))). PAPER_DELTA G1, G2
  (implicit cases of B1.md). L-DES now has every piece; the composition P(E_des(q)ᶜ) ≤ 5p e^{−c₂n/L⁴} (union over net
  points + E2_of_net) is the remaining wiring step.
- 2026-11-30 — W1 Neon follow-ups: M2 `gaussianReal_abs_gt_le_sigma_of_nonneg` (strict form only; the non-strict form
  fails at s = 0: δ₀{|x| ≥ 0} = 1 > 2e⁻¹); N3 `stdGaussPi_map_mulVec_of_mul_transpose` (rectangular isometry, via
  characteristic functions); N2 `wPrior_ge`. Additions only.
- 2026-11-30 — W2 Neon follow-up M1: `colProj_isHermitian`, `colProj_idem`, `colProj_trace_eq_rank`, `colProj_colSub_trace`; the lead checked that they discharge `chiSqMgf_proj`. All Neon CP2a follow-ups are closed.
- 2026-11-30 — W2: posterior closed forms proved (`Posterior/GaussInt.lean`, `ClosedForm.lean`; 625 lines, 0 sorry, axioms
  standard). k-dim Lebesgue Gaussian integral (a Mathlib gap), lem:slab integral (k = 0 included), `slabDens` = N_k(0,
  nv(G+I)⁻¹) exactly, so there is no constant mismatch. prop:closed eq. (m) (`mS` checked against [P1] l.159). Guard lemma
  G-a holds for n ≥ 1, with no non-exceptionality needed (∅ ∈ Ω, m(∅) > 0). The conditional law of v given S
  (IG(ν, b₀+Q_S/2)) holds for every measurable B.
- 2026-11-30 — W1: L-HELL (`Hellinger/Reduction.lean`) and L-SCALE (`Scale/Basic.lean`) proved (745 lines, 0 sorry, axioms
  standard). G-b proved. No step false. The old axiom G1 (normal affinity) is now a theorem. Clarifications, none of them
  deltas: H_id uses μ̂ = s_y·X_Sθ (θ is on the standardised scale); `ystd` invariance needs only n ≠ 0; `dH_affine` needs
  no v > 0.
- 2026-11-30 — Scope check: L-SIZE is not on Thm D's chain (`shared/L-SIZE.md` l.8–10, PROOF.md l.51: L-SIZE-S is a
  companion; X.md §4 re-derives the size-tail instance it uses). That instance (lem_prior_c_tail + R_m bound) will live
  with Lemma X (post-CP2). The CP2 shared lemmas are L-SCALE ✔, L-HELL ✔, L-DES (assembly with W2), plus guard lemmas
  G-a ✔, G-b ✔, G-c ✔, G-d (W1).
- 2026-11-30 — G-d proved (W1): `ThmD/NonVacuity.lean`, `nonvacuous_general` (all constant tuples; axioms standard;
  219 lines, 0 sorry). Guard lemmas G-a…G-d all proved. STATUS table rows re-ordered (stray rows moved into the table).
- 2026-11-30 — L-DES assembled (W2): `Design/LDes.lean` (819 lines, 0 sorry), `ldes_truth`, `Edes_prob_data`,
  `Gam_posSemidef`, `null_ae` — axioms standard. Extra hypotheses `1 ≤ L`, `0 < cψ`, `0 ≤ b̄`, `1 ≤ A` are all
  hypotheses of `thm_th_dist`; no missing assumption, no false step. `colVec` in SpectralDet renamed `colVecM` (clash
  with B1). Full `check.sh --allow-sorry` PASSED (1 sorry: main theorem). Shared lemmas L-SCALE, L-HELL, L-DES and
  guard lemmas G-a…G-d all proved.
- 2026-11-30 — Neon CP2b statement read (at 490b6492): MATCH, 9.5/10, 0 BLOCKING, 2 MINOR, 4 NOTE; no false source
  step. M2 (PAPER_DELTA G1/G2/D3 wording) fixed by lead; M1 (export θ | S, v, y law) and N3 (six structures under
  `TruthSeq.affine`) carried to CP3 in `CP2.md` §2. CP2 reached.
- 2026-11-30 — CP2 merged to main at 3f318abe (rebased on 99aa0f8f; check --allow-sorry PASSED, cite 40/40). GO for CP3.
- 2026-11-30 — Owner plan (via HQ/manager): Lean proofs of every theorem in 03_theory.tex, serially (Thm 1 →
  thm:th-select → cor:th-fixed → thm:th-mis → cor:th-many), each with CP1 sign-off, CP3 audit and a freeze
  (`lean-<thm>-original` tag + `Lean/archive/<thm>-original/`); no paper edits or minimisation until all pass CP3.
  Prep done: `check.sh` audits only `SmcBvs/` + `SmcBvs.lean` (archive/* excluded; tested with a probe), the axiom
  audit takes a list (`MAINS`, companion theorem to be added); lakefile comment (archive never imported/built).
  Owner correction (later relay): finish Thm 1 only; after CP3 + freeze, STOP (no later theorem, no estimate).
  CP3 report to add: `Lean/HANDOFF.md`.
- 2026-11-30 — CP3 interfaces fixed (DECISIONS L-9): `lemmaT`, `lemmaX`, `dist1_good`; Neon CP3a read MATCH 9.8/10,
  0 blocking (N1: Fubini on a measurable superset of G; N2: M0s ≥ 2s). Companion `thm_th_dist_window` stated
  (`ThmD/Companion.lean`): ∃ cH M0 N(·) before the law; bound at every n ≥ N(M) where a:th-subg/a:th-nec hold on the
  window c = C_q M + 1 (paper l.84–92, 241–244). W1: Lemma T; W2: Lemma X skeleton (X0).
- 2026-11-30 — Neon CP3b companion read: MATCH 9.9/10, 0 blocking; thm_th_dist follows with n₀ = max(N M, onsets).
- 2026-11-30 — Lemma T proved (W1; lead-verified: build, 0 sorry in 6 files, `#print axioms lemmaT` standard,
  lead-fixed statement unchanged). T1–T5, T-G, Prop. R, Steps 2–4; bound δ/2; outer-measure fallback not used.
- 2026-11-30 — Lemma X X0 skeleton (W2; lead-verified: full build, `lemmaX` statement and defs unchanged, defs moved
  verbatim to `LemmaX/Defs.lean`, 21 sub-lemma sorries, `lemmaX` itself sorry-free). W2 notes: WLOG c_D ≤ 1 not
  needed (dropped); S₀ ∈ Ω made explicit (`Setting.suppF_mem_Omega`); `cIG_pos` to be proved in P1 filling.
- 2026-11-30 — Neon CP3c Lemma X X0 read: MATCH 9.4/10, 0 blocking, 21/21 sub-lemma statements true; M1/M2 (restore
  WLOG c_D ≤ 1 as `min c_D 1` in N0Cond (d); fix suppF_mem_Omega docstring) assigned to W2 with tranche X1.
- 2026-11-30 — DIST-1 `dist1_good` proved (W1; lead-verified: build, statement unchanged, 0 sorry in 6 files, helper
  axioms standard, `sorryAx` only via `lemmaX`). Deviation from Neon N1: Tonelli on a measurable subset
  G₁ = (toMeasurable Gᶜ)ᶜ ⊆ G (same remainder) instead of a superset; Π(badX | D) proved Borel. C_T = 4(34(A+9)+2).
- 2026-11-30 — Lemma X tranche X1 (W2; lead-verified: build, statements unchanged, axioms standard): exists_n0,
  suppF_mem_Omega, Qc_eq_Qscore, sy_sq_eq, exists_contrastBasis, noise_prob, noise_consequences; cIG_pos/cIG_le.
  N0Cond (d) uses min c_D 1 (Neon M1, restores X.md WLOG). noise_prob sums from k = 0 (total ≤ 5 as X.md).
- 2026-11-30 — Theorem 1 and the n₀(M) companion proved in `ThmD/Proof.lean` modulo `lemmaX` (W1; lead-verified: full
  build, statements text-identical to e91b0c75 / Companion, `#print axioms` = standard + sorryAx via lemmaX only;
  `ldes_window`, Numeric onsets standard). Statements moved to Proof.lean (Lean states and proves in one file);
  Statement/Companion keep docstrings + window predicates. Deviation: n_M = ⌈(4 max M 1)⁴⌉+3 via log x ≤ 4x^{1/4}
  (D-1.2 not needed). check.sh MAINS now includes `thm_th_dist_window`.
- 2026-11-30 — Neon CP3d module reviews (`plan/NEON_CP3d_MODULE_REVIEW.md`): Lemma T 9.9, DIST-1 9.8, Thm 1 + companion
  9.9 (statements identical to e91b0c75 / 75dd7e8a), Lemma X X1 9.6; 0 blocking. Lead fixed M1 (stale "Sorry" tags in
  LemmaX/Noise), N4 (Dist1 docstring C′), N7 (empty namespace in Statement). N6 (PAPER_DELTA S1 wording) at CP3 close.
- 2026-11-30 — Lemma X tranche X2 (W2; lead-verified: build, statements unchanged, axioms standard): post_model_eq,
  lemNum, lemDenRho, thmTa, F1_prob, sizeTail_det, far_det, + helpers (P1Aux, GaussDens, ContrastMarg, NumAux,
  DenAux, SizeAux, FarAux). Uses lem:prior(c) tail form Σ_{k>m} q_k ≤ 2^{-m} (X.md exact).
- 2026-11-30 — Lemma X tranche X3 (W1; lead-verified): igMeasure_tail, cond_theta (Neon CP2b M1 conditional θ law),
  good_center, good_scale, good_cond, mid_det, mid_prob. Markov on a continuous majorant (noise event need not be
  measurable); power-mean in place of concavity; ND passed to min c_D 1. **0 sorry. check.sh final mode PASSES**;
  `#print axioms` thm_th_dist, thm_th_dist_window = propext, Classical.choice, Quot.sound. Stale CP1/CP2 "planned"
  docstrings updated (LambdaMin, Conjugacy, ChiSquare, Gaussian, Size/Tail, LemmaX, Dist1).
- 2026-11-30 — Neon CP3e final module review: MATCH 9.9/10, 0 blocking, 0 minor, 8 notes; independent check.sh final
  mode PASSED; 19 key declarations axioms standard; no new PAPER_DELTA/DECISIONS rows. CP3 reported to the manager.
- 2026-12-01 — LOCK v1.1 A6 (new lead, from cad9db01). `BoundedSNR` (evariance form) replaces `BoundedEffects`;
  `Design/BR.lean` proves Lemma BR (E₀, (1.1), P0 via B1_upper_tail with Z = wᵀζ/v*, v*² = 0 a.s. case, P with 4p+1 and
  5p, E, C via the FW floor at T = S₀, s₀ ≤ q_n) and holds the v1.1 L-DES assembly; `B1c` and the v1.0 assembly removed;
  Proof.lean M = 2κ̄, M′ = 16κ̄/c_ψ, affine truth keeps the ratio; NonVacuity on β* = 0. `CP1_v1.1.md`, DECISIONS L-10,
  PAPER_DELTA V1. No lock step false.
- 2026-12-01 — check.sh final PASSED at 1d8b96b8. Neon v1.1 read (`plan/NEON_CP1_v1.1_READ.md`): MATCH-WITH-LISTED-
  DEVIATIONS 9.4, 0 blocking; minors M1–M4 fixed (umbrella, docstrings, dead code, (L₀) comment).
- 2026-12-01 — HQ request: second non-vacuity instance with β* ≠ 0 (`nvTruthB`, `nonvacuous_signal`, `ThmD/NonVacuity.lean`):
  p = 2, Pₓ = N(0, I₂), β* = (√κ̄, 0), σ* = 1, s ≥ 1; all six assumptions and 0 < Var(xᵀβ*) = κ̄σ*². New declarations
  only; no statement, assumption or proved lemma touched.
- 2026-12-02 — v3 transition Phase 1 (desktop, Git Bash): elan 4.5.0, Lean v4.35.0-rc2, mathlib cache (8915 files, 755 s); check.sh final PASSED in 1941 s at 68738284 (no .lean change; check.sh Windows fallback: no taskset, UTF-8 locale). `TRANSITION_V3.md`. Phase 2 waits for Owls.
- 2026-12-03 — v3 transition Phase 2 DONE: main merged (5c02430a); Owls worktree clean, nothing unpushed; Owls scratch 125/125 and v2 transcripts 6/6 sha256-verified to `_local/lean/`; no scheduled tasks; v2 thread told it is retired. `TRANSITION_V3.md`. Holding (owner PAUSE).
- 2026-12-07 — THM1_SIZE (new lead, Opus 5.5 Claude Personal). Tag `lean-thm1-v1-presize` on 721cbf6f, snapshot `archive/thm1-v1-presize/` (20e0bc51). check.sh: Slurm-aware (c2b81add). Signed size clause: `dist1_good` predicate `Cs √(t/n) < d_H ∨ |S₀| + 33t/log n < |S|` (size half `D1.not_size_of_not_badX`, bridge `D1.supSize_eq_S0_card`); mains `∃ C1 > 0, ∀ L ≥ 1, ∃ cH … M0 …` with the joint event, `C1 = 33/Cs²`; Step 1 by pointwise rewrite (`postProb_affineY`, `dH_affine`, `S0_affine`); density forms `_density` by monotonicity. Desktop single-file checks clean; axioms standard. `CP1_thm1_size.md`, DECISIONS L-11. No step of the human proof false.
- 2026-12-07 — CP1 (THM1_SIZE) SIGNED by HQ under owner delegation at d8d681e3: joint event, C1 before L, cH/M0 after L, n0(M) per M, density-only companions approved; D1–D3, S1, V1 as signed, no new deviation. Fidelity reads Sol-1 9.5, Neon 9.8, 0 blocking.
- 2026-12-07 — THM1_SIZE: NOTS workspace set up (toolchain, shared Mathlib cache; env.sh sets CURL_CA_BUNDLE for the cache's static curl and loads the git module on compute nodes). check.sh final mode PASSED at 92625225 (Slurm jobs 3139889 timed out at 8993/9000, 3143042 resumed and passed): 0 sorry/admit/native_decide/axiom; axioms of all four MAINS standard. READY written for THM2. `CP3_thm1_size.md`.
- 2026-12-07 — CP3 (THM1_SIZE): Sol-1 PASS-WITH-MINORS 9.8, Neon PASS-WITH-MINORS 9.8, 0 blocking (`plan/SOL_CP3_SIZE_READ.md`, `plan/NEON_CP3_SIZE_READ.md`); statements identical to CP1-signed d8d681e3; minors (STATUS/LOG records) fixed. Frozen: tag `lean-thm1-original` on 92625225 (last .lean change), snapshot `archive/thm1-original/`.
- 2026-12-07 — THM2 opened (lead Opus 5.5). CP1 draft: `ThmS/Statement.lean` (Theorem 2 + Corollary 1, `sorry`), `CP1_thm2.md`, reuse survey `plan/THM2_REUSE.md` (Sonnet). Astra CP1 read: Thm 2 no mismatch; Corollary B1, B2, M1 fixed (605ead12, 2a79fa95); round-2 re-check spawned. Workers: W1 (Opus, Part C skeleton), W4 (Sonnet, A.6/constants), W5 (Opus, Part D).
- 2026-12-07 — **CP1 SIGNED by HQ** at 6d60bb7c (Q1 Cor 1 yes; D-S1, D-S2, R1–R4 approved; D-S3 allowed if needed). Full proof phase starts.
- 2026-12-07 — W4 done (34dae4bd: Summaries, Consts, 0 sorry). W1 Part C skeleton bdfed29a (62 sorries); proofs farmed to W1, W6–W9 (Opus). W5 on Part D (Design, Integrate committed). Active agents: 7 incl. lead.
- 2026-12-07 — Provider switch: W1/W6/W9 settled on CP after their current items; Part C remainder on CT (W10 Under/UnderMass, W11 Assembly/Main/Threshold). False unused skeleton header `upsN_ge_one` removed (T2-8). **Full proof complete in source** (0 sorry/admit/native_decide/axiom in `ThmS/**`). Desktop sequential rebuild of all 25 THM2 modules (one file at a time, under lock): all rc=0, no errors; `#print axioms` of `SmcBvs.thm_th_select` and `SmcBvs.cor_fixed_effects` = [propext, Classical.choice, Quot.sound]. NOTS `check.sh` final pending the READY marker.
- 2026-12-07 — **CP3 (THM2) at 70b61d4b:** Sol-2 PASS-WITH-NOTES 9.7, Astra PASS-WITH-NOTES 9.5, 0 blocking; both re-ran `#print axioms` (standard three). Notes fixed in 48f84d38 (Cor 1 "signed" wording, (iii) no onset; new `STATUS_thm2.md`, `PAPER_DELTA_thm2.md`), comments/records only. Freeze waits for NOTS `check.sh` final (READY absent) and the joint merge with `lean-thm1-original`.
- 2026-12-07 — THM2: merged `origin/lean/thm1` @ 0b4a62d7 (tag `lean-thm1-original` = 92625225) into `lean/thm2` (1675f24c; MAINS = 6 mains, records both sides, manager-approved). Delta re-check 70b61d4b→1675f24c: Sol-2 9.8, Astra 9.8, 0 blocking; docstring/records fix cbcc3a41 confirmed by both (record wording fixed in 04f3c599). **NOTS `check.sh` final PASSED on the combined tree at cbcc3a41** (Slurm 3143486, 16 cores, 1 h 42 min; `/scratch/fb31/smc_lean/logs/thm2-3143486.out`): build 9025 jobs OK; 0 sorry/admit/native_decide/axiom; `#print axioms` of all six mains = [propext, Classical.choice, Quot.sound]. **Freeze:** tag `lean-thm2-original` on cbcc3a41; snapshot `archive/thm2-original/` (identical to `SmcBvs/` at cbcc3a41).

## SHORT (2026-12-08/09)
- 12-08 22:45 Wave 1 launched: C1 (import pruning + core cleanup, Opus), C2 (ThmS + Design, Sonnet), C3 (foundations
  dead code, Sonnet), Step 3 sizing (Opus, read-only), O1a hedge (Opus), Neon coordinator.
- 12-08 23:30 Step 3 sized (≈ −50…−90 net, not −350); HQ approved option (ii).
- 12-09 00:00 Desktop builds suspended (HQ); all compilation moved to NOTS. Guard baseline copied from job 3157557.
- 12-09 00:13 Job 3157713 (cleanup 9c210fc0): FAIL, 3 errors in ThmS/FD/Main.lean (LN-6). 08:18 fix 33674e75 (revert).
- 12-09 08:19 NOTS toolchain purged (scratch purge); manager reinstalled at elan2; jobs resubmitted.
- 12-09 09:58 Switched to node-local staging (`short_stage_job.sh`). Jobs 3164098 (33674e75) PASS; 3164101 (O1a
  phase (a) ee1c5b26) check PASS; 3164335 (merged tip e65714b7) guard PASS + check FINAL PASS, axioms clean.
- 12-09 10:30 Both short branches moved to the e65714b7 tree (+ docs). No tags (verifier first).
