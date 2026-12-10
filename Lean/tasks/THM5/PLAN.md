# THM5 proof plan (v0, 2026-12-09; lead)

Reuse map with exact declaration names: `REUSE_INVENTORY.md` (read the section of your module before writing).
Statement design: `BRIEF.md`. Worker protocol: `WORKER_RULES.md`. Paper proof: `Manuscript/jrssb_draft/appendix/A7_thm5.tex`.

## Module graph (`Lean/SmcBvs/Thm5/`), one owner per file

| id | module | paper content | imports (beyond `Thm5.Statement`) | est. LOC | grade | wave |
|---|---|---|---|---:|---|---|
| S | `Statement.lean`, `Proof.lean` | statements (CP1) | Thm4.Statement, ThmS.Statement | 900 | M | 0 |
| A1 | `Scoring.lean` | T(4), T(5), C1(a), converse of C2(ii) (finite sets of models) | Thm4.Positive, Thm4.PosteriorOrderCore | 350 | M | 1 |
| A2 | `SelectionInput.lean` | (IN): transport of Thm 2's `OuterExpLE` along `Dat`, Markov at ½, `O_P(r_n)` | ThmS.Proof, Cor2.LemmaR (pattern) | 150 | E | 1 |
| B1 | `Round.lean` | `A7:stay`, `A7:dom`, `A7:round` at the concrete kernels | Thm4.Invariance, Thm4.ReversibilityCore, Thm4.Positive | 450 | H | 1 |
| B2 | `FirstVisit.lean` | T(3) claim `K_T(x, V e) ≤ v K_T(x, V)`; `π̄(e) ≤ (B+5)δ_z`; `π̄(1−V) ≤ δ_z` | B1, Thm4.Invariance | 600 | H | 1–2 |
| B3 | `Tempering.lean` | T(2) algebra: `u_t`, `h_{t+1}`, one-stage bound, telescoping (kernel-free part) | Thm4.Positive | 300 | M | 1 |
| C1 | `Measurable.lean` | joint measurability of the run in (data, calibration, stream) | Thm4.ListCatCore, AbstractStreamCore, Dist.Dist1.Meas | 1,200 | VH | 1–2 |
| C2 | `OneIsland.lean` | `A7:lemM` (a), (b); (E7) capped integration | C1, Thm4.RandomCalibCore | 300 | M | 2 |
| D1 | `Design.lean` | `A7:design` (i)–(iii) with the sharp `ε_n` | Design.B1/B2/LDes, Probability.SubExp, LinAlg.LambdaMinEig | 700 | H | 1 |
| D2 | `ScoreInsert.lean` | (C.1) exact one-addition identity, (C.2) price | Posterior.ClosedForm, LinAlg.SpectralDet, Prior.Lemmas | 400 | H | 1 |
| D3 | `Noise.lean` | (C.3) noise units, (C.4)(c),(d) | Dist.Dist1.Prod, Dist.LemmaX.Contrast/NoiseAux, Probability.Gaussian | 600 | H | 1 |
| D4 | `ImproveBounds.lean` | (C.4)(b),(e)–(g), (C.5), (C.6), (C.7) | D1, D2, D3, LinAlg.SpectralCore | 800 | H | 2 |
| D5 | `Improve.lean` | (C.8)–(C.10), `A7:improve`, C2(i) | D4 | 500 | H | 2–3 |
| T1 | `Weighted.lean` | (In-3), (In-4) for arbitrary tests on `islandTerms` and stage populations | **Thm4.Structure (WIP at Thm 4)** | 300 | M | 2 (blocked) |
| T2 | `TransferT.lean` | T(1), T(2), T(3) at fixed data | T1, B2, B3 | 500 | H | 3 |
| Z1 | `LargeSample.lean` | large-sample readings of T; `thm_bridge_S0` | C2, T2, A1, A2 | 450 | M | 3 |
| Z2 | `Certificate.lean` | C1(b), C2(i′), C2(ii), guarded delivery | A1, A2, D5 | 300 | M | 3 |
| Z3 | `Visit.lean` | `cor_visit`, `rem_search` | Z1, A1 | 250 | M | 3 |

Critical paths: (D1, D2, D3) → D4 → D5 (C2) and C1 → C2 → Z1; T1 waits for Thm 4's `Structure.lean`.

## External dependency
`Thm4/Structure.lean` (Thm 4 wave 3, not yet on `lean/thm4`): `islandFlowRun`, `concreteDynamics`,
`terminalRows`, `terminalArray`, `interiorArray`, `stageState`, `islandFlowRun_evidence`, `islandFlowRun_estimate`,
`island_inclusion`, hypotheses `DrawBackwardHyp`, `KernelStepHyp`. Until it lands, T1 is written against that API
with its interface lemmas isolated in `Weighted.lean`.

## Waves and staffing (serial waves; never dozens at once)
- **Wave 0 (running):** statement drafter (Opus CT).
- **Wave 1 (start as soon as their inputs exist):** D1, D2, D3 (need no Thm 5 definition beyond `gammaPost`,
  `AddStationary`): 3 Opus. After `Statement.lean` is merged: A1 (Sonnet), A2 (Sonnet), B1 (Opus), B3 (Sonnet),
  C1 (Opus).
- **Wave 2:** B2, C2, D4, D5, T1.
- **Wave 3:** T2, Z1, Z2, Z3, `Proof.lean` bodies; build-fix workers split by module when errors outnumber hands.
- **Final:** merge `origin/main` (with Thm 4) on the manager's order, mains into `check.sh` MAINS, imports into
  `SmcBvs.lean`, cold NOTS `check.sh` FINAL.

## Builds
- Warm iteration job `smclean-thm5-iter` (queue `/scratch/fb31/smc_lean/thm5_iter`), fed by the lead's relay
  (`Lean/scripts/nots/thm5_relay.sh`); workers drop requests in the local queue (see `WORKER_RULES.md`).
- Cold staged jobs only for CP1 and FINAL evidence.
