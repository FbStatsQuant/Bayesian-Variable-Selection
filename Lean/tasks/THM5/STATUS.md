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

## Gate state
- CP1: statement draft in progress. Cold CP1 `check.sh --allow-sorry` job to be submitted when the draft compiles
  in the warm job.
- Proof: wave 1 running (D1–D3). T(1)–T(3) depend on Thm 4's `Structure.lean` (API frozen per the THM4 lead,
  not yet compile-verified; discharges `Wave4.kernelStepHyp`, `Wave4.drawBackwardHyp` pending there).
- SORRY_LIST: see `SORRY_LIST.md`.

## Open decisions for HQ
- D-T5-1 (launch event on Thm 4's `ValidData`: every column non-constant). To be ruled at CP1.
