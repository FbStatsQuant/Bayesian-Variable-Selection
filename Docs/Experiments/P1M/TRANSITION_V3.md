# Engineering v3 transition (Owls → owner's desktop)

Plan: `Docs/HQ/V3_TRANSITION.md` (main). SMC is PAUSED: no new work, nothing submitted on NOTS.

**Status: DONE (Phase 1 on 2026-12-02, Phase 2 on 2026-12-03).** Engineering holds completely; nothing runs and nothing is enabled.

- v3 thread: SMC - Engineering Department v3, desktop DESKTOP-955G53S (environment `1fde6176-4453-43b0-82cc-70fda5110037`),
  Claude Work, Opus 5.5 high.
- Worktree: `C:\Users\felip\BVS-wt\ENGINEERING`, branch `exp/P1M`.
- v2 thread (Owls, retired): `mcp:launch:81cb86a5dee3bab7b1224fda192e57da97f15ffbd65a7b15c351bf4bb92291c0`, worktree
  `/home/fb31/BVS-wt/P1M` (not `_wt/P1M`).

## Phase 2 (2026-12-03, Owls back)

- **Owls worktree vs GitHub:** clean, HEAD bdddcb3c, an ancestor of origin/exp/P1M. Nothing was unpushed.
- **Copies to the desktop.** All go to the git-ignored `_local/engineering/owls_import_20261203/`. Each is a tar stream plus a
  per-file sha256 manifest made on Owls, and every tar member was re-hashed on the desktop:
  | unit | source | files | result |
  |---|---|---|---|
  | `reports.tar` | `_local/engineering/reports/` | 1,948 | all match |
  | `local_rest.tar` | the rest of `_local/engineering` except the five below | 11,152 | all match |
  | `local_big.tar` (7.2 GB) | `envs/ runs/ records/ Rlib/ ext/` | 249,900 (incl. hard links) | all match |
  | `home_misc.tar` | `~/SMC_Engineering_Department` (riboflavin, 1M build), the Owls worktree's git-ignored files, and the Owls repo-root memory folders (`.claude`, `.claude-personal`, `.claude-third`) | 1,310 | all match |
- **Into the repo** (`exp/P1M`): 1,578 text records and small scripts not already in git, at
  `records/owls_local_engineering_20261203/` (07745abd, 4ad22dd4). They include LADDER_RESULTS, SNR3_REPORT, PROPOSAL_1M_S1,
  ADVISER_A/B, PIHAT_CHECK, START_MASS, THM5_DIAG_E1E2, THM5_DIAG_HELD_QUOTES, LABEL_AUDIT_20261201, the 1M record notes, and the
  S1/S2 final, SMC-PERF and TH-CHECKS reports. Also added: `records/v2_manager_notes_20261201.md`, the v2 manager's working note,
  which fills the LOG gap from 11-28 to the 12-01 pause. A scan for emails and keys found nothing. The memory folders stay in `_local` only.
- **v2 thread read:** in full detail from 12-01 07:57Z to the end; earlier history is covered by LOG.md and the manager note.
  Open items, all the owner's: the THM5 re-runs (E3/E4/item 7; quotes in THM5_DIAG_HELD_QUOTES; best decided before the
  ~12-14 NOTS purge), the 20-seed 1M phase, C1 scope and the external expected-size prior. Unsettled: the HYGIENE lead
  thread (under v2). Waiting on HQ: the idle Owls `s1s2-s2throttle` timer.
- **Scheduled tasks:**
  - Daily report recreated on the desktop, bound to v3, **DISABLED**: `scheduled-task:db22d409-87a6-425d-b0a4-cea1cd2dfe4f`.
  - The Owls copy `be4c26b5` is disabled. `67a48fbe` and `ba74bc20` were deleted on 11-28.
  - The HYGIENE passes `94beac66` (12-02) and `95114355` (12-11) are disabled.
  - Owls crontab not touched: the riboflavin @reboot line and HQ's snapshot lines remain.
- **v2 retirement message** sent on 12-03. HQ had already settled the thread.
- **Method notes:**
  - Windows ssh cannot multiplex, and the desktop has no rsync, so the copies used sequential single ssh connections, never concurrent.
  - One copy wrote a temporary file list to Owls `/dev/shm` and removed it at once.
  - Nothing was deleted or moved on Owls.

## Phase 1 checks (2026-12-02, about 18:00–18:50 UTC)

| check | result |
|---|---|
| `git fetch`; branch vs origin | `exp/P1M` = `origin/exp/P1M` = `bdddcb3c`; working tree clean |
| Read: POLICIES.md v2.0, HQ_NOW, HQ_DECISIONS (to the 12-01 pause), V3_TRANSITION, this folder's DECISIONS/LOG/HANDOFF_V3 | done |
| R | R 4.6.1 (ucrt), Rtools45, Rcpp, digest and jsonlite all present. Not installed: BAS, glmnet, ncvreg, susieR (competitors; only needed if benchmarks run on the desktop) |
| Engine smoke (frozen v3.1.1 core, `git archive method-v3.1.1-listpip`, Rcpp compile, in a temp folder) | **PASS**: compiled; tiny fit (n 100, p 50, S0 = {3, 17, 31}, seed 11) returns HPM = S0 with PIP 1.000 on S0 and ≤ 0.033 elsewhere; 52 s including the compile. A harmless warning appears: `/proc/self/status` (Linux memory probe) is absent on Windows |
| `Experiments/P1M_S1/tests/test_gen_equiv.R` | **PASS** (0 failures), including the streamed-md5 path |
| `Experiments/P1M_S1/tests/test_result.py` (Python 3.15.2) | **PASS** (0 failures) |
| `Experiments/P1M_S1/ops/test_rules.py` | 16/18 pass. The 2 failures come from `watch.py` importing `fcntl`, which is POSIX only; this is a platform limit, not a code fault. The watcher must run on a POSIX host (NOTS or Owls). There is no WSL distribution on the desktop |
| Not run | `run_tests.sh` / `run_tiny_pipeline.sh`: they need the Linux `smcbvs4` engine binary (engine_v4, built on NOTS) |
| `ssh nots` (one connection, read-only) | **OK** (loginx3). Commands run: `squeue`, `quota`, `crontab -l`, `ls`/`du` of the 1M run directory. Nothing was submitted or changed |
| NOTS squeue | 3 running jobs, all `bqtf-*`: the owner's other project, not SMC. No SMC jobs |
| NOTS home quota | **9,829 MB of 10,240 MB (96%)**, above the 8 GB guard. Reported only; no action while paused (rule: read-only) |
| NOTS crontab | none |
| 1M scratch inputs | `/scratch/fb31/SMC-BVS/runs/p1m_s1/`: 367 GB, 8 run dirs (L_p1e6_c901 snr3 and snr3_perm, c902 snr2_perm, c903 snr1p5_perm, c904 snr1_perm; R1a, R1b, R1c) plus the jsonl ledgers. Last touched 11-30/12-01. **Purge about 12-14; a decision on the SNR 1.5 re-run (903) is due about 12-08 (owner).** Left as is |
| Desktop records | `D:\SMC_Engineering_Department\records\p1m_s1\` holds all 8 run units (the same names as on NOTS) |
| Desktop Windows task "SMC Engineering offload pull" (hourly at :20, `D:\SMC_Engineering_Department\scripts\pull_desktop.ps1`) | Ready; last run 12-02 12:20 returned rc 4, presumably because Owls is down. Left enabled |
| Children spawned | none |

## NOTS home hygiene (HQ order 2026-12-02, after Phase 1)

- Offloaded all of NOTS `~/SMC-BVS/_local` (engineering and theory: 9,215 files, 448 MB, 15 symlinks) to the desktop unit
  `D:\SMC_Engineering_Department\records\hygiene_20261202_nots\home_local\`. Tar sha256 `f27b1abe…c573a3`. Every member
  was re-hashed against the per-file manifest made on NOTS: 9,215/9,215, 0 missing, 0 extra, 0 mismatches.
- Text records and diagnostic scripts not already in git (232 files): `records/nots_home_local_20261202/` (commit 1ce18192).
- Freed on NOTS after a second sha re-check there. Tombstones are in `_local/{engineering,theory}/OFFLOADED_20261202.txt`,
  plus an entry in NOTS `~/SMC-BVS/INDEX.md`. `_wt/` untouched.
- The first free attempt aborted on its own guard: my temp manifest was counted as a new file. Nothing was removed in that attempt.
- `_wt` has no branches with unpushed commits: `clone_e993ece2` has no refs (unborn master); `VN_e993ece2_code` is
  detached at e993ece2, which is on `origin/exp/P1M-engine`.
- Home quota went from 9,831M before to 9,899M after. `~/SMC-BVS` went from 962 MB to 514 MB. Meanwhile the owner's tooling
  grew: `.t3` 4,227 MB, `.vscode-server` 2,569, `.codex` 1,071, `.claude` 796.
- CORRECTION (HQ, 2026-12-02): HQ deleted the 7 old T3 runtime versions in parallel, with the owner's OK. Home quota is now 6,473 of 10,240 MB (63%): `~/.t3` 634 MB, `~/SMC-BVS` 514 MB.

## Text records that exist only on Owls (Phase 2: copy into the repo)

Source: `/home/fb31/Bayesian-Variable-Selection/_local/engineering/`. None of these is in git on any branch. They are
referenced from main, `dept/theory`, `dept/theory-thm5`, `dept/theory-smcthm` and `writing/main`.

1. `reports/LADDER_RESULTS.md`: 1M shuffled ladder results (cited by Writing for the advisor brief).
2. `reports/START_MASS_2026-12-01.md`: start mass $\log \pi_0(S_0)$ on the 25 datasets (cited by Theory THM5).
3. `reports/THM5_DIAG_E1E2.md`: THM5 diagnostics E1/E2.
4. `reports/THM5_DIAG_HELD_QUOTES*`: quotes for the held THM5 diagnostics (a) and (b).
5. `reports/LABEL_AUDIT_20261201.md`: label audit.
6. `reports/SNR3_REPORT*`: the 1M SNR 3 fit report.
7. `reports/P1M_1M/`: `PROPOSAL_1M_S1` (v1–v3), `ADVISER_A.md`, `ADVISER_B.md` (contract docs cited by `Experiments/P1M_S1/README.md`) and any per-fit `result.md` files.
8. `reports/S1S2/final/`: S1 and S2 FINAL six-method comparisons, `runtime_S{1,2}_smcbvs_asi.{md,tsv}`, `results_S2_asi*`,
   `perfit_precision_recall_S{1,2}.tsv` (data: the `.tsv` files go to `_local`), and `README.md`.
9. `reports/S1S2/perf/`: SMC-PERF `DECISION_MEMO.md` (sha 1b319090), `PROJECT_BRIEF.md`, `JOINT_PLAN_BRIEF.md`, the designer diagnoses and responses, committee reviews.
10. `reports/S1S2/theory_checks/P1.md`, `P2.md`: TH-CHECKS.
11. `reports/S1S2/scripts/` (for example `susie_check/`): diagnostic scripts.
12. `thm5_diag/` and `start_mass/`: scripts and notes for the THM5 and START-MASS diagnostics (data goes to `_local`).
13. `perf_engine/particle_export.patch` and `VERIFY.md`.
14. `scripts/p1m_s1/` (ops stage copies, if they differ from `Experiments/P1M_S1/ops`), `crews/offload/serve_pull.sh`, `crews/home_guard/`, `INDEX.md`, `records_manifests/` (SHA256SUMS).
15. **Department LOG/DECISIONS after 11-28.** The GitHub `LOG.md` stops at the 11-28 SMC-PERF close. The 1M ladder
    (11-30 to 12-01), START-MASS, THM5 diagnostics and the pause are not logged on GitHub. Check the Owls worktree for
    unpushed or uncommitted work.
16. Riboflavin: `runs/20261118-riboflavin/` (or `~/SMC_Engineering_Department/tmp/…`). Its outcome and the @reboot crontab line are unrecorded since 11-25.

These go to the git-ignored desktop `_local/engineering/` and never into the repo: data, `.tsv`/`.bin`/`.rds`, `envs/`, `Rlib/`, `ext/` (third-party code), and logs holding hostnames or emails.

## Scheduled tasks to recreate or retire (Phase 2)

- **Daily report**: `scheduled-task:be4c26b5-8dda-4aaa-af2b-e4048e98d2bd` (08:40 CT, bound to the v2 thread, Owls
  environment). HANDOFF_V3 says HQ disabled it on 11-25. Phase 2 confirms its state, recreates it bound to this v3
  thread (desktop) with the same title and prompt, and disables the Owls copy. Exactly one live daily task. While the
  pause lasts, recreate it disabled unless HQ says otherwise. The older `f9847b84` is already disabled.
- Lead-thread schedules on Owls: `ba74bc20` (hourly ASI check, obsolete: ASI is done) and `67a48fbe` (daily 04:30
  NOTS hygiene). Confirm both are disabled; do not recreate the ASI check. Recreating hygiene waits for HQ, because
  HYGIENE is postponed.
- Owls crontab: the riboflavin @reboot line and the HQ snapshot cron (`_local/hq/snap/snapshot_ticket.sh`, owned by
  HQ). Read and record them; change nothing that HQ owns.
- Desktop task "SMC Engineering offload pull": already on the desktop; keep.

## Phase 2 checklist

- [x] Read the whole v2 thread (environment `b18966a3-…`): open items, promises, schedules.
- [x] Owls worktree vs GitHub: push any unpushed `exp/P1M` work.
- [x] Copy the items listed above, sha256-verified: text into the repo, data into `_local/engineering/`. Delete nothing on Owls.
- [x] Scheduled tasks as above.
- [x] Send the v2 thread its retirement message.
- [x] Mark this file DONE; report to HQ.
