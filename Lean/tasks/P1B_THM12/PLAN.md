# Phase 1B Plan: Shared Frame (R0) + Theorem 2 Core (R2) (`lean/p1b-thm12`)

## Phase 1: R0 + R2 (`theory/p1b-thm12-core` @ `1e56f9ba`)

### Module Graph (R0 + R2)
- `SmcBvs/Design/B2.lean`: export `gram_quad_one` from step `hS` inside `gram_floor_one`; keep `gram_floor_one` statement unchanged.
- `SmcBvs/Frame/` (mutually independent except `Qlaw` -> `TestDraw`, strictly ZERO `SmcBvs.ThmS.*` imports so R1 and potentially Cor 3 / Thm 4 reuse cleanly):
  - `Frame/Comp.lean`: `cD`, `hRem`, `hBar`, `rhoBar`, `comp_a`..`comp_e` (`A0r:comp`).
  - `Frame/Noise.lean`: `N1`, `N2`, `NoiseEvent`, `measurableSet_noiseEvent`, `noiseEvent_bad_le`, `noiseEvent_scale` (`A0r:noise`).
  - `Frame/Test.lean`: `bplusF`, `kappaF`, `cdenF`, `Dn`, `gamma_lower`, `evidence_lower`, `Dn_le`, `testing_model_set`, `prior_tail_window` (`A0r:test`(a),(c) + Lemma 5).
- `SmcBvs/ThmS/FD/`:
  - **Kept untouched:** `FD/Chi.lean` (Pod 1 reservation `TS.chi_trunc`).
  - **Deleted (after `git fetch` + re-grepping CURRENT tips of `origin/main`, `origin/lean/cor3`, `origin/lean/thm4`, `origin/lean/p1b-cor2g` right before the Wave 2 deletion commit):** `FD/{GoodG34,GoodDefs,GoodG12,SizeScale,SizeDen,SizeTail}.lean`.
  - **Rewritten/Reworked:**
    - `FD/Defs.lean`: `FDClass` with window `q`, (W), (E), (F; g0, q), `J ⊆ S0`, (SIG); new `Ziv`; keep `gramT`, `Lstar`, `Zi`.
    - `FD/Frame.lean`: reduced `NCond` (5 conditions), `FDHyp`, new sequences (`BA`, `tauJ`, `cDF`, `hBar`, `deltaN`, `upsN`, `epsN`, `rhoN`, `cRho`); keeps `sq`, `XT`, `PT`, `yc`, `bsc`, `lr`, `lr_eq`, `postProb_le_sum_lr`, `chiJ`, `NS`, `VS`, `DeltaS`.
    - `FD/Good.lean`: wrapper around `Frame.NoiseEvent` (`≤ 3/n`).
    - `FD/Threshold.lean`: `exists_n0FD` for the 5 conditions.
    - `FD/OnGood.lean`: `A2:ongood` (a)–(c).
    - `FD/Super.lean` & `FD/SuperExp.lean`: `A2:supersums` (weak floor `g0` in `comp_c` + `comp_e`, `TS.chi_trunc` from `FD/Chi.lean`).
    - `FD/Under.lean`: `A2:sagainst` (`DeltaS_ge_of_sig` from `FDClass.sig`, `lr ≤ exp(2 hBar) n^{-2}`).
    - `FD/UnderMass.lean`, `FD/Assembly.lean`, `FD/Main.lean`: Sizes via `Frame.testing_model_set` + `Frame.prior_tail_window`, Underfitting, single assembly, `thmFD`.
- `SmcBvs/ThmS/Design.lean`: `design_step` returning new `FDClass` at `q = qwin n p s A 1`, `J = Jsel`, `(SIG)` from `gram_quad_one`.
- `SmcBvs/ThmS/Integrate.lean`: restated `FDConclusion`, `lossIncl_eq_Ziv`, `Cw := Cq s A + 1`.
- `SmcBvs/ThmS/Proof.lean`: update lines 95–98 (`hFD` + `expectation_bound`) only; headers byte-identical.
- **Untouched:** `ThmS/{Statement,Summaries,Reduce,Consts}.lean`, `Lean/SmcBvs.lean`, `Prior/Lemmas.lean`, `Dist/LemmaX/**`.

## Execution Waves
- **Wave 0 (Lead):** Checkout `lean/p1b-thm12` @ `6207473a`, capture baseline `lean_length.py`, write pod docs + `SIGNATURES_R0R2.md`, push, send Manager start note.
- **Wave 1 (Parallel, 3 workers):**
  - `W1-B2Comp` (Opus): `Design/B2.lean` (`gram_quad_one`) + `Frame/Comp.lean`.
  - `W1-Noise` (Astra): `Frame/Noise.lean`.
  - `W1-Test` (Opus): `Frame/Test.lean`.
- **Wave 2 (1 worker):** `W2-FDCore` (Opus): `FD/{Defs,Frame,Good,Threshold}.lean` + delete 6 dead `FD/*` files; keep `FD/Chi.lean` untouched.
- **Wave 3 (Parallel, 3 workers):**
  - `W3-Super` (Opus): `FD/{OnGood,Super,SuperExp}.lean`.
  - `W3-Under` (Astra/Opus): `FD/Under.lean`.
  - `W3-Design` (Opus): `ThmS/Design.lean`.
- **Wave 4 (Parallel, 2 workers):**
  - `W4-Assembly` (Opus): `FD/{UnderMass,Assembly,Main}.lean`.
  - `W4-Integrate` (Opus/Astra): `ThmS/Integrate.lean` + `ThmS/Proof.lean` (body lines 95–98 only).
- **Gate (Lead):** Text audits (`statement_guard.sh --text-only`, zero sorry/axiom, live-consumer check), merge `origin/main` if Manager signals Thm 3 ready, idle-slot NOTS `check.sh` FINAL + `statement_guard.sh`, report R2 result.

## Phase 2: R1 Core (`theory/p1b-thm12-core` @ `28311bf8`) & Cleanup
R1 runs in parallel with R2 Waves 2–4 on 100% disjoint files (`SIGNATURES_R1.md`); R2 still reports first upon gate pass.

### Module Graph (R1)
- **Reused from R0 `SmcBvs/Frame/` (built ONCE):** `Frame.gamma_lower`, `Frame.evidence_lower`, `Frame.NoiseEvent` (at level `2 * t`), `Frame.comp_e`, `Frame.cD`.
- `SmcBvs/Frame/Qlaw.lean`: `Qlaw` (conditional response draw measure) & `Qlaw_le_one`.
- `SmcBvs/Frame/TestDraw.lean`: `testing_draw_set` (`A0r:test`(b) via rescaling + contrast basis + Tonelli + `evidence_lower`).
- `SmcBvs/Dist/Tests/Size.lean`: `gamma_add_one_ge`, `test_size_ball` (`A1` Step 3(c) density × Euclidean ball volume).
- `SmcBvs/Dist/Tests/VarMean.lean`: `P1perp`, `QT`, `resid_window` (`A1:eq:WT`), `test_var` (Step 3(b)), `test_mean` (Step 3(d)).
- `SmcBvs/Dist/Tests/Main.lean`: `CX0`, `lemmaX_tests` (clean `C_X°(A)`, `M_X`, `n_X(C_w)` from `eq:B-aux-nX`).
- `SmcBvs/Dist/Dist1Tests.lean`: `dist1_good_tests` (quantifying `Cs, M0s` before `Cw`).
- `SmcBvs/ThmD/Proof.lean`: switch `thm_th_dist_window` body to `dist1_good_tests` at `Cw := Cq s A * Cs ^ 2 + 1` with `FW` from `ldes_window`; keep all 4 `thm_th_dist*` headers byte-identical.
- **Kept untouched:** `Dist/LemmaX.lean` (`lemmaX`), `Dist/Dist1.lean` (`dist1_good`), `ThmD/Statement.lean`, and `(C)`/`(ND)`/`(W)` in `Design/` (until R3).

### R1 Waves (Parallel with R2 Waves 2–4 after Wave 1 merges)
- **R1 Wave A (Parallel, 3 workers):**
  - `W1R-TestDraw` (Opus): `Frame/TestDraw.lean`.
  - `W1R-Size` (Opus): `Dist/Tests/Size.lean`.
  - `W1R-VarMean` (Astra / Opus): `Dist/Tests/VarMean.lean`.
- **R1 Wave B (1 worker):** `W2R-Assembly` (Opus): `Dist/Tests/Main.lean`, `Dist/Dist1Tests.lean`, `ThmD/Proof.lean` body.
- **R1 Gate & Post-R1/R2/R3 Cleanup:**
  - Verify R1 + R2 on NOTS (`check.sh` FINAL + `statement_guard.sh` guards 2 & 3).
  - Follow `LEAN_DELTA_INV.md` v2 (`origin/theory/p1b-thm12-core` @ `702a60ae1`):
    - Binding keep-list (A): 60 declarations / 556 code lines (including `wzs_eq`, `lem_IGint_lintegral`, `phi_nonneg`, `likG_nonneg`, `dH_affine`, `TS.chi_trunc`, `LX.slabG_mul_likG_eq`).
    - Also keep `lemmaX` and `dist1_good` (`W_C2B.md` §6) and `(C)`/`(ND)`/`(W)` until R3.
    - Deletable after R1/R2/R3 (B): 275 declarations / 5,833 code lines in the documented 24-wave leaves-first order, running `git fetch origin` and re-grepping CURRENT tips of `origin/main`, `origin/lean/cor3`, `origin/lean/thm4`, and `origin/lean/p1b-cor2g` right before each deletion wave.
    - Signed statements/headers (C): 24 declarations/headers untouched.
