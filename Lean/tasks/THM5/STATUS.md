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
| 18:21 | Merged `Noise` (d3; 840 lines, 0 sorry) → `13d4a13ba`. `Round` (b1) done on its branch, being rebased onto `Statement.lean` (merge after its report). `Measurable`+`MeasurableRun` (c1) compile with 0 sorry on its branch (report pending). |
| 18:23 | Manager order: lead thread to be switched from Fable CP to Fable CT. Relay stopped for the switch (restart below). |

## Gate state
- CP1: SUBMITTED to HQ 18:20 (rulings asked: D-T5-1, D-T5-8). Cold evidence job `3168274` running; append its result
  to `Lean/CP1_thm5.md` §4. Independent fidelity read (Opus CP) running; forward its findings to HQ.
- Proof: merged 5 modules, 0 sorry: `SelectionInput`, `ScoreInsert`, `AbstractTransfer`, `Design`, `Noise` (3,378 lines).
- SORRY_LIST: 15 (the mains), see `SORRY_LIST.md`.

## Open decisions for HQ
- D-T5-1 (launch event on Thm 4's `ValidData`: every column non-constant) and D-T5-8 ((R-C) on the whole space).

## Operational state (for a restart of the lead)
- Lead worktree: `C:/Users/felip/.t3/worktrees/Bayesian-Variable-Selection/t3-66cef199-a96dd776bac0867a`, branch
  `lean/thm5`. Worker branches `lean/thm5-w-<id>` live in the same repo (not pushed); merge by SHA
  (`git merge --no-edit <sha>`), add the module to `Lean/SmcBvs.lean`, push.
- NOTS (always `ssh -J owls nots`): checkout `/scratch/fb31/smc_lean/thm5`; warm jobs `3167772 smclean-thm5-iter`
  (queue `/scratch/fb31/smc_lean/thm5_iter`) and `3167842 smclean-thm5-iter2` (queue `thm5_iter2`), both submitted
  ~17:30–17:40 with 4 h walltime and 3600 s idle exit: RESUBMIT before ~21:15 with
  `nots_submit.sh /scratch/fb31/smc_lean/thm5_iter_job.sh thm5 <sha> 3600` (and `thm5_iter2_job.sh`); cold job
  `3168274 smclean-thm5-chk` (`thm5_stage_job.sh <sha> <label> checkpoint|final`, log
  `/scratch/fb31/smc_lean/logs/thm5-<label>-<job>.out`). After every push that workers must build on: on NOTS
  `cd thm5 && git fetch -q origin lean/thm5 && git checkout -q -f <sha>` (detached with `setsid nohup`, the scratch FS
  is slow), then write `<sha>` to the local `BASE_SHA`.
- Desktop relay (the only ssh client; workers drop requests): local queue `Lean/.lake/thm5q` (`BASE_SHA`, `ROUTES`,
  `req/`, `sent/`, `out/`, `relay.log`). START: `cd Lean && rm -f .lake/thm5q/STOP && cp scripts/nots/thm5_relay.sh
  .lake/thm5q/relay_run.sh && bash .lake/thm5q/relay_run.sh "$(pwd)/.lake/thm5q" >> .lake/thm5q/relay.log 2>&1` as a
  background command (2 h limit: restart when it exits). STOP: `touch Lean/.lake/thm5q/STOP`. Current `BASE_SHA`
  = `3f4cde391` (next: `13d4a13ba` after the NOTS fetch). `ROUTES`: d1–d5 → `thm5_iter2`, everything else → `thm5_iter`.
- Workers running at 18:23 (completion notifications come to the lead thread): d4 `ImproveBounds` (Opus CT),
  b1 `Round` follow-up (Opus CT), b2 `FirstVisit` (Opus CT), c1 `Measurable`/`MeasurableRun` (Opus CP),
  c2 `OneIsland` (Opus CP), a1 `Scoring` (Opus CP), CP1 fidelity reader (Opus CP, read-only).
- Next to launch: d5 `Improve` ((C.8)–(C.10), probability of the good event, C2(i)) when d4 reports;
  `Certificate` (`thm_bridge_S0`, `C2i_search`, `C2ii`, `guarded`) and `Visit` (`rem_search`, `cor_visit`) when a1
  reports; `LargeSample` when c2 reports; `Weighted`/`TransferT` (concrete T(1)–T(3)) when Thm 4's `Structure.lean`
  lands on `lean/thm4` (the THM4 lead sends the SHA; API names frozen: `islandFlowRun`, `concreteDynamics`,
  `terminalArray`, `interiorArray`, `stageState`, `islandFlowRun_evidence`, `island_inclusion`,
  `Wave4.kernelStepHyp`, `Wave4.drawBackwardHyp`).
- Theory Pod 6 (branch `theory/p1b-thm5`): Q1, Q2, Q3 answered YES at 17:55; B2 (polarisation) provisional there;
  owes them lock list v1 after HQ's CP1 ruling.
