# Theorem 4 (`thm:smc`) Lean Project — Status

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
