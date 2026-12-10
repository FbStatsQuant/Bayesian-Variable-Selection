# Theorem 4 (`thm:smc`) Lean Project — Status

> **Note (2026-12-09 post-freeze trim).** `AnalyticHelpers` (named below) is deleted; the concrete FK layer exists once (`Structure`), so `dynW_eq_of_flow_eq` named below no longer exists; the file-wide `maxHeartbeats` options named below are removed. Module sizes below are those at integration time, not current (current: `THEORY_HANDOFF.md` §2). See `Lean/tasks/TRIM/STATUS.md`.

Branch: `lean/thm4` (seeded at `9ed6ca0c`, merged `origin/main @ 1e29223c9` at `1a884ec6b`)
Last updated: 2026-12-09 18:25 CT (lead now Fable 5.2 on Claude Personal)

## Milestones

| Phase | Item | Status | Notes |
|---|---|---|---|
| Setup & NOTS | Checkout `lean/thm4`, merge `origin/main @ 1e29223c9` (`27` MAINS union in `check.sh`), NOTS `/scratch/fb31/smc_lean/thm4/` | **DONE** | `1a884ec6b` merged `origin/main @ 1e29223c9` (`18` MAINS green on NOTS `3165473`); Step A verified `9078 jobs` (`exit=0`) on NOTS Job `3165857` |
| CP1 | Split `Statement.lean` (0 `sorry`) + `Proof.lean` (9 `sorry` stubs) + `CP1_thm4.md` + `PLAN.md` | **FROZEN (`8b11d70b` / `main @ b3abd990`)** | Fable CP 5/5 PASS (`0` blockers); `Statement.lean` (751 lines, CRLF preserved) & 9 `Proof.lean` theorem headers locked byte-identical |
| Integrated (0 `sorry`) | `AnalyticHelpers` (614), `AbstractCltCore` (1,242), `RandomCalibCore` (256), `PosteriorOrderCore` (369), `WorstCaseCore` (1,063), `Positive` (336), `AbstractStreamCore` (616), `AbstractFeynmanKac` (2,512), `ReversibilityCore` (1,964), `ListCatCore` (760), `WorstCase` (1,334), `Invariance` (1,085), `Part123Bridge` (585), `RandomGuardBridge` (969), `Part5Bridge` (1,450), `StreamMachine` (1,400) | **INTEGRATED (16 modules, 16,555 LOC, 0 `sorry`)** | `Part123Bridge`, `RandomGuardBridge` (request `r01`, 18:09 CT) and `Part5Bridge` (request `r05`, 18:18 CT) built clean in warm NOTS job `3168043`; `Invariance` in `3165935`; `WorstCase` in `3165857`; `StreamMachine` built clean in request `r06` (18:21 CT); all 16 wired in `SmcBvs.lean` (+ 751 LOC frozen `Statement.lean`). `NormalBridge` also compiles but is redundant with `Part5Bridge` and is not integrated |
| Wave 3 compile-fix | `Structure` (2,783) | **IN PROGRESS (warm NOTS queue `thm4_iter2`, job `3168043`)** | `r01` 18:09 CT: `Structure` 22 errors (two Opus CP fixers on disjoint halves; first half done) |
| Wave 4 | `GlueBackward` (907), `GlueKernel` (260), `GlueStreams` (215), `GlueRuns` (152), `MainFixed` (194), `MainRandom` (250), `Proof.lean` 9 one-line bodies; then cold NOTS `check.sh` FINAL on merged tree (`27` MAINS) | **ALL WRITTEN, NOT YET COMPILED** | Blocked on the three Wave 3 modules above (imports). Map: `WAVE4_ASSEMBLY.md`. `Proof.lean` diff vs frozen = 3 imports + 9 body lines |

## RESUME STATE (written 2026-12-09 18:25 CT, before the lead's model switch)

Everything needed to resume after a restart of the lead.

**NOTS** (reach it with `ssh -J owls nots`; scp with `-o ProxyJump=owls`):
- Warm iteration job `3168043` (`smclean-thm4-iter`, node `bc12u31n2`, started 17:57, 4 h walltime, exits after 3600 s idle). Queue dir `/scratch/fb31/smc_lean/thm4_iter2/` (`req/`, `out/`, `done/`). Request = `req/<name>.tar` (only `SmcBvs/Thm4/<File>.lean` paths, no directory entries) then `req/<name>.req` with lines `SHA=` and `TARGETS=<lake targets>`; result `out/<name>.log`, `done/<name>.rc`. Requests served so far: `r01`–`r06`. The overlay in the warm tree is cumulative (it currently holds the latest staged version of every Thm4 draft, including a THROWAWAY STUB `GlueBackward.lean` if `r04` has been superseded: the real `GlueBackward.lean` from `r04` replaced it). Next request name: `r07`.
- Old warm job `3167764` (slow node `bc12u33n2`): has a STOP file in `/scratch/fb31/smc_lean/thm4_iter/`; it exits by itself and removes its own tree. Never `scancel` it.
- Cleanup job `3167979` (1 core, pinned to `bc12u33n4`, 45 min): removing the 11 GB tree `/tmp/smclean-thm4-diag-3166385`. Check `logs/thm4-clean-3167979.out` says `removed: yes`; if it timed out, resubmit `thm4_clean_job.sh 3166385` (pinned header on the NOTS copy).
- Job scripts (copies of record in `Lean/scripts/nots/`): `thm4_iter_job.sh` (args: `thm4 <sha> [idle_s] [queue_dir]`), `thm4_diag_job.sh` (cold, `<sha> <label>` with files in `thm4_wip/<label>/`), `thm4_clean_job.sh`. Submit only through `/scratch/fb31/smc_lean/nots_submit.sh`. The NOTS clone `/scratch/fb31/smc_lean/thm4` must `git fetch origin` before a job can check out a new SHA.

**Staged, not yet integrated files** (lead scratch dir `C:/Users/felip/AppData/Local/Temp/claude/da5adb56993cb2f1/04b48679-4bab-4609-a2fa-9e9955b292ff/scratchpad/`; every file is also a local commit in a worker worktree under `C:/Users/felip/.t3/worktrees/Bayesian-Variable-Selection/`):

| File | Latest commit (worktree) | State |
|---|---|---|
| `Structure.lean` | base `d329716f5` (`t3-e04ceac3-634a96e8855b1db9`); fix of lines 1-1600 = `5810bc4f3` (`t3-cb771296-99755cd2af0c4857`); fix of lines 1601-end = worker `CP Opus 3H-fix2b` still running | 22 errors at `d329716f5`; MERGE the two fix commits (`git merge`, disjoint hunks) then request a warm build |
| `GlueKernel.lean` | `b2a7bbaaf` (`t3-5770defa-789e4c284e742f73`) | written, uncompiled (needs `Structure`) |
| `GlueStreams.lean` | `7308651e5` (`t3-dc5a6b9a-0cfadf2bb505b217`) | 2 timeouts (lines 131, 140); fix requested from its author thread `CP Opus 4D` at 18:24 |
| `GlueBackward.lean` | `0a4c99d86` (`t3-32129e8d-a1c69e0557521f3a`) | written (907 lines), uncompiled (needs `Structure`) |
| `GlueRuns.lean`, `MainFixed.lean`, `MainRandom.lean`, `Proof.lean` (bodies) | `e49f4f06f` (`t3-15fe8f6a-b291396fcb92c0c1`) | written, uncompiled (need `Structure`, `GlueBackward`, `GlueKernel`, `GlueStreams`) |

**Order of remaining work:** (1) merge the two `Structure` fixes, warm-build `Structure`; fix rounds until clean (one Opus CP fixer per failing module, logs from `thm4_iter2/out/`); (2) warm-build `GlueKernel`, `GlueBackward`, `GlueStreams`, then `GlueRuns`, `MainFixed`, `MainRandom`, `Proof`; fix rounds; (3) integrate every clean file into `lean/thm4` (copy, add to `SmcBvs.lean`; `Proof.lean` diff vs frozen must stay = 3 imports + 9 body lines; `check.sh` MAINS already has the 9 `thm_smc_*`); message the THM5 lead (thread id in the manager's request) the SHA when `Structure` lands; (4) update `SORRY_LIST.md` to 0; cold FINAL = `Lean/scripts/check.sh` in final mode on NOTS on the pushed tree (with `origin/main` merged first if main moved), all 27 MAINS on `[propext, Classical.choice, Quot.sound]`; (5) report to the manager with branch + SHA + log and STOP (no tag, no archive). Refresh `THEORY_HANDOFF.md` at the freeze (line numbers after A6 l.773 shift once Theory Pod 4's commit A lands; reword the three PD-T4-3 mentions; drop the over-inclusive (G1)-(G4)/Steps A-E lock rows).

**Rules in force:** workers = Opus 5.5 (`claude-personal` or `claudeAgent_claude_third`) or Sonnet 5.5, effort high; no Astra/codex until 12-16; no antigravity; new Fable seats only on `claudeAgent_claude_third`; no desktop builds; work around the clock; every NOTS job ends before 08:00 CST 12-10.

**Update 18:35 CT (after the lead's switch to Fable CT):** both `Structure` fixers delivered (`5810bc4f3` lines 1-1600; `3e486059c`, worktree `t3-47b43485-80b6cdd317427315`, lines 1601-end, which also adds `island_empirical_general` and `islandFlowRun_estimate_general` for THM5). Merged with `git merge-file` (no conflict, 2,900 lines) into the lead scratch `w3_all/Structure.lean`. `GlueStreams` timeout fix = `503b5231e`. Request `r07` (queued 18:33) = merged `Structure` + `GlueStreams` + `GlueKernel` + real `GlueBackward` + `GlueRuns` + `MainFixed` + `MainRandom` + `Proof`. Next request name: `r08`. Cleanup `3167979` still running (tree still 11 GB at 18:28).

**Update 18:50 CT:** `r07` served: `GlueStreams` (`503b5231e`) built clean and is INTEGRATED (17 helper modules). Merged `Structure` down to 2 errors (l.1511 `No goals`, l.2166 `Nat.add_sub_cancel` binder form); both one-line fixes applied by the lead in scratch `w3_all/Structure.lean` (delete the dead `simp only`; `show … by omega`). Request `r08` (queued 18:45) = fixed `Structure` + `GlueKernel`, `GlueBackward`, `GlueRuns`, `MainFixed`, `MainRandom`, `Proof` targets. Next request name: `r09`.

**Update 18:42 CT (clock-corrected; the two notes above were stamped ~10 min late):** `r08` served 18:35: `Structure` (2,899 lines) and `GlueKernel` built clean and are INTEGRATED (19 helper modules). `GlueBackward` = 11 errors (lines 113-143 five failed `rw`, 273, 369 x2, 439, 466, 845), sent back to its author thread `CT Opus 4B`; log excerpt in lead scratch `logs/r08_GlueBackward.log`. `GlueRuns`, `MainFixed`, `MainRandom`, `Proof` still unreached (they import `GlueBackward`). Cleanup `3167979` TIMED OUT again at 45 min; resubmitted as `3168683` (3 h limit, no `du`, pinned `bc12u33n4`). Next request name: `r09`.

**Theory note (18:50 CT):** Pod 4 commits A `545ac9ba` and A-F1 `0710e3b5` (`origin/theory/p1b-thm4`) are merge-ready with HQ: A6 is 863 lines (was 1003), all labels/item letters/constants kept, `lemG`/`lemGauss` per F1 (Lévy cited as Durrett 2019 Thm 3.10.5). A6 line numbers shifted; the Theory manager will forward Pod 4's old→new line map. Use it at the freeze to refresh `CP1_thm4.md`, Lean docstrings and `THEORY_HANDOFF.md`. Request `r09` (18:41) = assembly files against the throwaway `GlueBackward` stub (diagnostic only; the real file must be re-sent in the next request). Next request name: `r10`.

**Update 18:55 CT:** `r10` served: `GlueBackward` (`ec3de7679`, 913 lines, author's fix of all 11 errors) built clean and is INTEGRATED (20 helper modules). `r09`/`r10`: `GlueRuns` has ONE error (l.133, `rw` with `dynW_eq_of_flow_eq` cannot match because the run is typed at `(calOf g k).1`, not `g`); fixed by the lead in scratch `w4/GlueRuns.lean` (`refine (… _).trans ?_` instead of the `rw` rule). Request `r11` (18:53) = fixed `GlueRuns` + `MainFixed`, `MainRandom`, `Proof`. Next request name: `r12`.

**Update 18:52 CT:** `r11` served 18:46: `GlueRuns` (with the lead's l.133 fix) and `MainFixed` built clean and are INTEGRATED (22 helper modules). `MainRandom`: one error, `(deterministic) timeout at whnf` on `random_asymp_main` (l.153, 200000 heartbeats, 20 s). Request `r12` (18:49) = `MainRandom` with `set_option maxHeartbeats 1600000 in` on that theorem (precedent: Cor2G mains, `GlueBackward`, `StreamMachine`) + `Proof` target. If it still times out: send to author thread `CP Opus 4E` (suspects: `hmVu`/`hmP` `.comp` forcing `Vtil` unfolding, as in the `GlueStreams` fix `503b5231e`; `hclt`; the final `exact`). Next request name: `r13`.

**Update 19:00 CT — ALL FILES COMPILE (warm).** `r12`: `maxHeartbeats 1600000` did NOT cure `random_asymp_main` (134 s, still timeout); reverted. `r13` (diagnostic bisection with `sorry` cuts, never committed) localized it to `hmVu`/`hmP` (`.comp` elaborated against `Vtil`). Fix by the lead: use the already verified `measurable_Vtil_fixed` / `measurable_VtilPool_fixed` of `GlueStreams` instead. `r14` (18:55): `MainRandom` (4.7 s) and `Proof` built clean, build exit 0. INTEGRATED: `MainRandom`, `Proof` bodies. Tree = 25 Thm4 modules, 22,523 LOC, source audit 0 forbidden tokens library-wide. `SORRY_LIST.md` = 0. Next: merge `origin/main` (no `Lean/` changes there), push, cold FINAL via `thm4_stage_job.sh <sha> final final` (add the `trap 'exit 143' TERM INT` line on the NOTS copy first), then report to the manager and STOP. After FINAL: put a STOP file in `thm4_iter2/` so warm job 3168043 exits and cleans up; confirm cleanup `3168683`.

## FINAL PASS (2026-12-09 19:11 CT)

- **Verified SHA:** `d4274727463b6adef4462ed8da154585858f623c` (`lean/thm4`; = `64b89d087` + merge of `origin/main f0b8f9178`, which has no `Lean/` changes). Any later commit on the branch is docs/scripts only (this file, the log copy, the script copy of record).
- **Job:** NOTS `3169017` (`smclean-thm4-chk`, `thm4_stage_job.sh <sha> final final`), node `bc12u31n2`, 12 min 26 s, cold build staged on node-local `/tmp` (staging 296 s, `check.sh` 6 min 18 s), Lean 4.35.0-rc2 (`11acb17ec6b0`), Mathlib up to date (no rebuild). Staging dir removed: yes.
- **Result:** `CHECK PASSED (final mode)`. Build completed successfully (9091 jobs). Source audit: `sorry` 0, `admit` 0, `native_decide` 0, `axiom` keyword 0. Axiom audit: all 27 MAINS (18 earlier + the 9 `thm_smc_*`) depend on exactly `[propext, Classical.choice, Quot.sound]`.
- **Log:** `/scratch/fb31/smc_lean/logs/thm4-final-3169017.out` (sha256 `53176e28fc8a276375970be156428531ca898a098be0f54577a1621d0ae487af`); copy in `Lean/tasks/THM4/FINAL_3169017_check_log.txt`.
- **SORRY_LIST = 0.**
- No tag, no archive (manager launches the fresh Fable verifier; HQ freezes and merges).

**Lead-made edits for the verifier's attention** (all compiler-directed): `Structure.lean` two one-liners (dead `simp only` removed in the `terminalPrefix` calc; `show … by omega` in `terminal_kernel_law`); `GlueRuns.runs5_W` (`rw` rule → `refine (… _).trans ?_`); `MainRandom.random_asymp_main` (`hmVu`/`hmP` now use `measurable_Vtil_fixed`/`measurable_VtilPool_fixed` from `GlueStreams`).

**HQ ruling (19:05 CT, via Theory manager):** A6 line numbers inside `.lean` docstrings are refreshed ONLY at the trim stage, after Pod 4's commit B; never between FINAL and the freeze. The `.md` refreshes (`CP1_thm4.md`, `THEORY_HANDOFF.md`) use `Theory_work/Dept/p1b/thm4/HANDOFF_STEPMAP.md` §1/§4 and may be done before the freeze; drop the (G2)/(G4)/Steps A-E lock rows and reword the three PD-T4-3 mentions and the two deleted audit sentences quoted in CP1 (S-2; l.155).

**NOTS housekeeping:** old warm job `3167764` exited by STOP file at 18:55, staging dir removed. Warm job `3168043`: STOP file placed 19:14 in `thm4_iter2/`. Cleanup `3168683` (11 GB tree `/tmp/smclean-thm4-diag-3166385` on `bc12u33n4`) still running at 19:14 (3 h limit). `NormalBridge.lean` compiled clean but was not integrated (redundant with `Part5Bridge`).

## NON-VACUITY TASK (branch `lean/thm4-nv`, started 2026-12-09 20:15 CT; manager order after the freeze)

Thm 4 is FROZEN: tag `lean-thm4-original` = `d4274727`, merged to main. This branch is additive: `Lean/SmcBvs/Thm4/NonVacuity.lean` (new), its import line in `SmcBvs.lean`, the cold script `Lean/scripts/nots/thm4nv_stage_job.sh` (new), and the docs pass (`CP1_thm4.md`, `THEORY_HANDOFF.md`). No existing `.lean` file changed; `check.sh` unchanged.

- **Docs pass DONE** (Sonnet CT worker, two rounds; integrated as `575d54db6` and `dd692fdca`): A6 line refs now in the 844-line numbering of main `febc8bdbc` (theory commits A, A-F1, B); `THEORY_HANDOFF.md` marked FINAL with the real 25-module table (22,523 raw / 18,940 code lines), `NormalBridge` removed.
- **Witness module** (Opus CP worker, thread "CP Opus NV", commit `e5ff1fd8a` on its branch `thm4-nv-w1`): 308 lines, 7 headline theorems `SmcBvs.thm4_nv_fixed`, `_scored`, `_part5`, `_random_fixedN`, `_random_asymp`, `_guarded`, `_worst_case`, each followed by an `example` applying the main(s). Built clean FIRST TRY in warm NOTS job `3170645` (request `n01`, 20:39 CT, `Build completed successfully (8973 jobs)`, linter warnings only: unused fallback tactics, 5 deprecated-name hints). Deviations from the CP1 §3 sketch: `Sc ω = Omega D3` (all models scored) instead of the run's draws; worst-case witness for every `T ≥ 1` (`GridSpace 0` is empty); grid written as `ξ_i = i/T`.
- **Cold gate:** `thm4nv_stage_job.sh <sha> <label> final` = `check.sh` FINAL (27 MAINS) + extra step (`#check` of the 9 mains, `#print axioms` of the 7 witnesses; fails unless all 7 report and every axiom is in {propext, Classical.choice, Quot.sound}). Log: `/scratch/fb31/smc_lean/logs/thm4nv-<label>-<job>.out`, last line `SUMMARY … check=PASS extra=PASS`.
- **After the cold PASS:** report to the manager (branch + SHA, log, axioms of the witnesses) and STOP. No tag. It merges after Thm 5 with its own merged-tree check and a fresh verifier. All NOTS jobs must end before 07:45 CST 12-10.

**RESUME STATE (20:42 CT, before the lead's switch to Fable on Claude Personal):**
- Witness module integrated: `lean/thm4-nv @ 983cdcac899d716c29edeb90b91fbf3492f1d739` (= the SHA under test; later commits on the branch are docs only).
- Cold FINAL submitted 20:41: NOTS job `3170908` (`smclean-thm4nv-chk`, `thm4nv_stage_job.sh 983cdcac… final final`), pending at submission. Result: `grep ^SUMMARY /scratch/fb31/smc_lean/logs/thm4nv-final-3170908.out` (expect `check=PASS extra=PASS`); expect about 12-25 min after start. NO poller is running: restart a 5-min poll after the switch (`ssh -J owls nots`).
- Warm job `3170645` (queue `thm4_iter3`): STOP file placed 20:41; it exits and removes its tree by itself. Confirm with `tail -2 logs/thm4-iter-3170645.out` (`staging dir removed: yes`).
- If the cold job fails: fix round through the worker thread "CP Opus NV" (Opus on Claude Personal), new warm job with a fresh queue name (`thm4_iter4`).
- On PASS: copy the log to `Lean/tasks/THM4/FINAL_NV_3170908_check_log.txt`, record it here, report to the manager (branch, SHA, log, witness axioms, deviations) and STOP. No tag.
- Note: `origin/main` moved once more after the merge at `ff2a42547` (HQ log file only, no `Lean/`); the merged-tree check is done at merge time by HQ.

## NON-VACUITY FINAL PASS (2026-12-09 20:59 CT)

- **Branch & verified code SHA:** `lean/thm4-nv`, verified code SHA `983cdcac899d716c29edeb90b91fbf3492f1d739` (subsequent commits are docs/log only; `git diff 983cdcac8 -- '*.lean'` is empty).
- **Job:** NOTS `3170908` (`smclean-thm4nv-chk`, `thm4nv_stage_job.sh 983cdcac899d716c29edeb90b91fbf3492f1d739 final final`), node `bc12u21n3`, 16 CPUs, elapsed `17m 48s` (`staging ok=1 in 576 s`, `check.sh` `7m 8.563s`), `ExitCode 0:0`, `staging dir removed: yes` (`end 2026-12-09T20:59:48-06:00`).
- **Exact SUMMARY line:** `SUMMARY final 983cdcac899d716c29edeb90b91fbf3492f1d739 mode=final check=PASS extra=PASS`.
- **`check.sh` FINAL:** `Build completed successfully (9106 jobs)`; source audit `sorry=0, admit=0, native_decide=0, axiom=0`; all **33 MAINS** (`18` prior + `6` `cor_coef_*` + `9` `thm_smc_*`) depend on `[propext, Classical.choice, Quot.sound]`.
- **Extra audit:** `#check` of the 9 mains and `#print axioms` of all 7 witnesses (`SmcBvs.thm4_nv_fixed`, `SmcBvs.thm4_nv_scored`, `SmcBvs.thm4_nv_part5`, `SmcBvs.thm4_nv_random_fixedN`, `SmcBvs.thm4_nv_random_asymp`, `SmcBvs.thm4_nv_guarded`, `SmcBvs.thm4_nv_worst_case`) all report `[propext, Classical.choice, Quot.sound]`.
- **Log:** `/scratch/fb31/smc_lean/logs/thm4nv-final-3170908.out` (SHA-256 `7bce0f227c931ced70db1c8acd4c35094a31d2b44b9acc462d138baf8078108d`), copied to `Lean/tasks/THM4/FINAL_NV_3170908_check_log.txt`.
- **NOTS housekeeping:** warm job `3170645` (`bc12u29n4`) confirmed `COMPLETED` at `20:42:14 CT` (`staging dir removed: yes`); cold FINAL `3170908` (`bc12u21n3`) `COMPLETED` (`staging dir removed: yes`). Zero THM4 jobs running.
- Final report sent to Manager; STOP (no tag, no archive).
