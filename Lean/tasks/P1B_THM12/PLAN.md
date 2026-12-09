# Phase 1B Plan: Shared Frame (R0) + Theorem 2 Core (R2) (`lean/p1b-thm12`)

## Phase 1: R0 + R2 (`theory/p1b-thm12-core` @ `1e56f9ba`)

### Module Graph (R0 + R2)
- `SmcBvs/Design/B2.lean`: export `gram_quad_one` from step `hS` inside `gram_floor_one`; keep `gram_floor_one` statement unchanged.
- `SmcBvs/Frame/` (mutually independent, ZERO `ThmS` imports so R1 reuses cleanly):
  - `Frame/Comp.lean`: `cD`, `hRem`, `hBar`, `rhoBar`, `comp_a`..`comp_e` (`A0r:comp`).
  - `Frame/Noise.lean`: `N1`, `N2`, `NoiseEvent`, `measurableSet_noiseEvent`, `noiseEvent_bad_le`, `noiseEvent_scale` (`A0r:noise`).
  - `Frame/Test.lean`: `bplusF`, `kappaF`, `cdenF`, `Dn`, `gamma_lower`, `evidence_lower`, `Dn_le`, `testing_model_set`, `prior_tail_window` (`A0r:test`(a),(c) + Lemma 5).
- `SmcBvs/ThmS/FD/`:
  - **Kept untouched:** `FD/Chi.lean` (Pod 1 reservation `TS.chi_trunc`).
  - **Deleted (after multi-branch consumer grep):** `FD/{GoodG34,GoodDefs,GoodG12,SizeScale,SizeDen,SizeTail}.lean`.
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

## Phase 2: R1 (Pending R1 Hand-off from Manager)
- Awaits Theory Pod 2's R1 hand-off after R2 completion.
