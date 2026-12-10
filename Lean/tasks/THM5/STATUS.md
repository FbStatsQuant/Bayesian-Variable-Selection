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
| 18:25–18:28 | Merged `Measurable`+`MeasurableRun` (c1) and `Round` (b1). Relay restarted 18:28 (manager: do not stall workers). |
| 18:27–18:35 | HQ: **CP1 FROZEN WITH CHANGES** (D-T5-1, D-T5-8 accepted). Applied R1+R2 (`4eb51d473`): `hP1` local, launch docstring, new mains `thm_bridge_retained`, `rem_search_SP` (17 mains), P3 guard, generic guarded delivery (the last two from the independent fidelity read, reported to HQ for confirmation). NOTS `check.sh --allow-sorry` PASS on `4eb51d473` (warm); cold `3168274` PASS on `3f4cde391`; cold `3168548` on the frozen commit running. THEORY_LOCKS v1 sent. |
| 18:36 | Launched: nv `NonVacuity` (Opus CT; HQ requirement for FINAL), d1 follow-up (`T5.const_column_prob` for `thm_bridge_retained`), c1 follow-up (lemmas restated for `islandTerms`). |

| 18:36–18:46 | Proved mains wired in `Proof.lean`: `thm_bridge_retained` (d1), `thm_bridge_T4`, `T5`, `C1a`, `rem_search_P2` (a1 `Scoring`). Merged `FirstVisit` (b2) and the c1 follow-up. **Merged `origin/lean/thm4 @ 0171c2339`** (Thm 4 `Structure.lean`, `GlueKernel.lean`; warm-build verified at Thm 4) into `lean/thm5` (`c61311627`) on the THM4 lead's note; relay base = `c61311627`; full warm rebuild running on both queues. Launched t2 `TransferT` (Opus CT), z2a `CertS0` (Opus CP), z2b `CertC2` (Opus CP). SORRY_LIST = 12. |

| 18:46–19:15 | Relay stopped for the lead switch (workers' requests queued locally ~29 min). Merged `origin/lean/thm4 @ 96e1b9b6b` (`GlueBackward`: `Wave4.drawBackwardHyp`). |
| 19:15–19:25 | Relay restarted. Merged `origin/lean/thm4 @ d42747274` (Thm 4 cold FINAL PASS there, includes `origin/main f0b8f9178`) → `2a94c3d65`; relay base = `2a94c3d65`; full warm rebuild on both queues. Cold job `3168548` on the frozen CP1 commit: PASS (recorded in `CP1_thm5.md` §4). t2 told to discharge `H`. Launched d5 `Improve` (Opus CT). |

| 19:25–19:35 | Merged and wired: `CertS0` (z2a: `thm_bridge_S0`, `guarded`, `rem_search`, `rem_search_SP`), `NonVacuity` (nv), `ImproveBounds` (d4), `CertC2` (z2b: `C2i_search`, `C2ii` modulo the C2(i) display), `TransferT` (t2: `thm_bridge_T1`–`T3`, no extra hypothesis). `Proof.lean` builds with **3** `sorry` (`thm_bridge_T_large`, `thm_bridge_C2i`, `cor_visit`). Launched z1 `LargeSample` (Opus CP). Running: d5 `Improve`, c2 `OneIsland`, z1. |

| 19:26 | Relay restarted DETACHED from the lead session (manager order, so the lead can be switched to Fable CT). Manager: merge `origin/main` when HQ merges Thm 4 (main also has B3 `Cor2/LemmaR.lean`, soon Cor 3); FINAL on the branch merged with the then-current main. |

| 19:38–19:47 | Merged `OneIsland` (c2) and `LargeSample` (z1); `thm_bridge_T_large` and `cor_visit` wired. `Proof.lean` builds with **1** `sorry` (`thm_bridge_C2i`; d5 `Improve` running). HQ notice: the Thm 1/2 Phase 1B rework (`lean/p1b-thm12`) merges to main before us and deletes 219 declarations; workers told; trial merge of `origin/lean/p1b-thm12 @ 5699e7e96` into `4804255d0` built cold on NOTS as job `3170083` (label `trialp1b`, commit 107afd02c, only in the NOTS scratch repo). |

| 19:50–19:53 | Merged `Improve` (d5), wired `thm_bridge_C2i`. **All 17 mains proved, 0 sorry** (`a62adb884`). NOTS `check.sh` FINAL mode PASS in the warm job (request `lead-017`: build 9111 jobs; sorry/admit/native_decide/axiom 0; 44 MAINS all `[propext, Classical.choice, Quot.sound]`). Cold FINAL job `3170210` (label `prefinal`) on the same commit running. Trial merge with `origin/lean/p1b-thm12` (job `3170083`): `check.sh --allow-sorry` PASS. Frozen-header check: `Statement.lean` byte-identical to `4eb51d473`, the 17 main headers (docstring + statement) identical. |

| 19:55–20:25 | Manager: all 17 proved; do NOT merge main; merge order Cor 2G → Cor 3 → Thm 4 → Thm12 → Thm 5; manager's candidate `lean/cand-all12-thm5` (6fa4385f, MAINS 50) is the gate build (jobs 3170256/3170257); fresh Fable CT verifier on `a62adb884`. Warm jobs `3167772`, `3167842` released (STOP files, COMPLETED); desktop relay stopped 19:56. **Cold FINAL PASS** on `a62adb884` (job `3170210`, label `prefinal`: 9111 jobs; sorry/admit/native_decide/axiom 0; 44/44 MAINS standard axioms). **Cold FINAL PASS** on the trial merge `9d41e6d83` = `a62adb884` + `origin/main` + `origin/lean/p1b-thm12` (job `3170246`, label `trialmain`: 9104 jobs, same audit; ref only in the NOTS scratch repo; preview, not the gate). Theory manager (HQ rulings on Pod 6's correspondence check, 0 MISMATCH on 93 steps): F1 OK given in writing (paper (C.7a) aligned to `jstar_generic`, endpoints unchanged, zero Lean); F3, F5, F8 accepted as documented differences, F8 line added to `CP1_thm5.md` §1.5; F6, F7 queued for the trim/doc pass (below). Lead STOPPED, waiting for the manager. |

## Gate state
- CP1: FROZEN WITH CHANGES by HQ at `4eb51d473` (17 mains). HQ has not yet answered on the two reviewer-driven
  changes inside that commit (P3 guard, generic guarded delivery).
- **Proof: COMPLETE on `lean/thm5 @ a62adb884` (0 sorry; warm FINAL PASS).** 19 Thm 5 modules, about 12,900 lines.
- **Gate FINAL still to run:** `check.sh` FINAL on NOTS on `lean/thm5` merged with the then-current `origin/main`
  (which must contain Thm 4 and the Thm 1/2 Phase 1B rework). Merge `origin/main` when the manager says Thm 4 has
  landed; then cold `thm5_stage_job.sh <sha> final final`; then report to the manager and STOP (no tag, no archive).
- `Thm5/NonVacuity.lean` (HQ requirement for FINAL): merged.

## Queued for the Thm 5 trim/doc pass (HQ ruling 2026-12-09: do NOT refresh at merge; verified tree stays as tagged)
- F6: "(E4)" in `ScoreInsert.lean` l.9/26, `ImproveBounds.lean` l.13 and CP1 PD-T5-6; mark PD-T5-6 superseded.
- F7: the pre-B5 (C.10) description in `Improve.lean` / `ImproveBounds.lean`.
- After paper B′ lands: PD-T5-10's (C.7a) clause and PD-T5-12 (`A7:lemM`, single Tonelli step) become SAME; update CP1 §7.

## Open decisions for HQ
- Confirmation of the P3 guard and of the generic guarded delivery (in the frozen commit; reported 18:36).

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
  `req/`, `sent/`, `out/`, `relay.log`, `relay.pid`). Since 19:26 it runs DETACHED from the lead's session (manager
  order; no 2 h limit): started with PowerShell
  `Start-Process -FilePath "C:\Program Files\Gitinash.exe" -ArgumentList '-l','<worktree>/Lean/.lake/thm5q/relay_detached.sh' -WindowStyle Hidden`
  (Windows PID 17768; `relay_detached.sh` writes `relay.pid` and execs `relay_run.sh`, a private copy of
  `Lean/scripts/nots/thm5_relay.sh`). STOP: `touch Lean/.lake/thm5q/STOP` (remove the file before a restart). Check
  it is alive: `tail Lean/.lake/thm5q/relay.log`. `ROUTES`: d1–d5, lead2 → `thm5_iter2`; everything else →
  `thm5_iter`. Current `BASE_SHA` = `28f78a1bc`.
- Workers running at 18:36 (completion notifications come to the lead thread): d4 `ImproveBounds` (Opus CT),
  b2 `FirstVisit` (Opus CT), c2 `OneIsland` (Opus CP), a1 `Scoring` (Opus CP), nv `NonVacuity` (Opus CT),
  d1 follow-up `T5.const_column_prob` (Opus CP), c1 follow-up `islandTerms` restatements (Opus CP).
- Cold job `3168548 smclean-thm5-chk` (label `cp1frozen`, commit `4eb51d473`): append its result to `CP1_thm5.md` §4.
- Next to launch: d5 `Improve` ((C.8)–(C.10), probability of the good event, C2(i)) when d4 reports;
  `Certificate` (`thm_bridge_S0`, `C2i_search`, `C2ii`, `guarded`) and `Visit` (`rem_search`, `cor_visit`) when a1
  reports; `LargeSample` when c2 reports; `Weighted`/`TransferT` (concrete T(1)–T(3)) when Thm 4's `Structure.lean`
  lands on `lean/thm4` (the THM4 lead sends the SHA; API names frozen: `islandFlowRun`, `concreteDynamics`,
  `terminalArray`, `interiorArray`, `stageState`, `islandFlowRun_evidence`, `island_inclusion`,
  `Wave4.kernelStepHyp`, `Wave4.drawBackwardHyp`).
- Theory Pod 6 (branch `theory/p1b-thm5`): Q1, Q2, Q3 answered YES at 17:55; B2 (polarisation) provisional there;
  owes them lock list v1 after HQ's CP1 ruling.
