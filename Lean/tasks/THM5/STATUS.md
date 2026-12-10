# THM5 status

| time (CT, 2026-12-09) | event |
|---|---|
| 17:00 | Lead started. `lean/thm5` at `lean/thm4 @ 8e1d9766e`. Ack sent to the manager. |
| 17:13 | `tasks/THM5/BRIEF.md` (CP1 statement design) pushed (`f9e3b13aa`). |
| 17:17 | Wave 0: statement drafter (Opus CT, own worktree, branch `lean/thm5-w-stmt`); reuse inventory (Astra, read-only; delivered 17:31, saved as `REUSE_INVENTORY.md`). |
| 17:21 | `THEORY_LOCKS.md` v0 pushed (`eaa0ff4bb`), sent to the Theory manager. |
| 17:27 | NOTS (via `-J owls`): checkout `/scratch/fb31/smc_lean/thm5`; warm iteration job `3167772 smclean-thm5-iter` (queue `thm5_iter`). |
| 17:32 | `PLAN.md`, `WORKER_RULES.md`, relay `scripts/nots/thm5_relay.sh` pushed (`30b92b230`); relay running on the desktop. |
| 17:34 | Wave 1 (C2 foundations): d1 `Design.lean` (Opus CP), d2 `ScoreInsert.lean` (Opus CT), d3 `Noise.lean` (Opus CP). |
| 17:40 | Codex/Astra out (usage limit, until 12-16): zero Codex in THM5. |
| 17:44–18:07 | Merged, sorry-free, NOTS-built: `SelectionInput` (a2), `ScoreInsert` (d2), `AbstractTransfer` (ta), `Design` (d1). Second warm job `3167842 smclean-thm5-iter2`. More workers: b1 `Round`, d4 `ImproveBounds`, a1 `Scoring`. |
| 18:10 | Statement files merged (`Statement.lean`, `Proof.lean`, `CP1_thm5.md`); 15 mains in `check.sh` MAINS, imports in `SmcBvs.lean` (`3f4cde391`). Cold CP1 job `3168274`. |
| 18:20 | NOTS `check.sh --allow-sorry` PASS (warm job, 42 MAINS). **CP1 sent to HQ, cc manager** (`00174ec80`). Independent fidelity read (Opus CP) running. Workers b2 `FirstVisit`, c2 `OneIsland` launched. |

## Gate state
- CP1: SUBMITTED to HQ 18:20 (rulings asked: D-T5-1, D-T5-8). Cold evidence job `3168274` running.
- Proof: merged 4 modules (2,538 lines, 0 sorry). Running: d3 `Noise`, d4 `ImproveBounds`, b1 `Round`, b2 `FirstVisit`,
  c1 `Measurable`(+`MeasurableRun`), c2 `OneIsland`, a1 `Scoring`. Not started: d5 `Improve`, `Weighted`/`TransferT`
  (need Thm 4's `Structure.lean`), `LargeSample`, `Certificate`, `Visit`.
- SORRY_LIST: 15 (the mains), see `SORRY_LIST.md`.

## Open decisions for HQ
- D-T5-1 (launch event on Thm 4's `ValidData`: every column non-constant) and D-T5-8 ((R-C) on the whole space).
