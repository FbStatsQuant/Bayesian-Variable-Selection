# NOTS hygiene — pass 2, Stage 1 dry run (2026-11-28)

Read-only on NOTS. **Nothing was deleted.** No `--go` was run. Every gate call was a dry run.
Scope: `/home/fb31/SMC-BVS/` and `/scratch/fb31/SMC-BVS/` only. Shared tooling (`~/.t3`, `~/.codex`, `~/.vscode-server`) is in `DRYRUN_tooling.md`.
Login node: **loginx3.nots.rice.edu** (all `ps`/`lsof` checks ran here; processes on other login nodes are not visible).
Brief: `HYGIENE_BRIEF.md`; open items: `OPEN_ITEMS.md` (updated 2026-11-27 23:45Z and 2026-11-28 00:24Z). Format from `pass_20261127/`.

## Method

- One ssh at a time. Every NOTS command ran through a local shim that wraps the remote command in `nice -n 19 ionice -c3`:

  ```
  #!/usr/bin/env bash
  host="$1"; shift
  cmd="$*"
  exec /usr/bin/ssh "$host" "nice -n 19 ionice -c3 bash -c $(printf '%q' "$cmd")"
  ```

  The gate script calls `ssh nots` itself, so it was run with this shim first on `PATH` (the shim is a session scratch file, not kept in the repo). The gate's Owls-side checks (G2, G3) run locally.
- Sizes: `du -h --max-depth=1` one level at a time. Find with `-maxdepth` where used. No recursive `du` on scratch.
- Per-unit sizes are the sizes of the manifest files in the Owls copies under `runs/S1S2/` (G2 has already hashed those copies to the manifest, so they are byte-identical to the NOTS files). NOTS presence was checked by G4 (dry run) per file.

## 1. Before

| Item | Value |
|---|---|
| `du -sh /home/fb31/SMC-BVS` | **921M** (`_wt` 514M, `_local` 408M) |
| `quota -s`, home (`nfs1:/export/nots/home`) | **8187M used of 10240M** (103k files; no file quota). Pass 1 ended at 8181M. |
| Login node | `loginx3.nots.rice.edu` (was `loginx2` in pass 1) |
| `squeue -u fb31 -h -r -o "%i %j %T"` | **0 tasks** in the queue at 10:33Z, 10:48Z and 10:57Z. No per-array counts to report. S2 ASI b2 and b3 (in flight on Nov 27) have finished. |

Scratch one level (`du -h --max-depth=1`):

| Path | Size | Note |
|---|---|---|
| `/scratch/fb31/SMC-BVS` total | 2.6G | |
| `…/envs` | 1.7G | Octave 10.3 env (`envs/octave`). KEEP. |
| `…/perf` | 408M | SMC-PERF outputs (X1 236M, X4 171M, ASI_fresh 1.8M). KEEP, see §4. |
| `…/runs` | 517M | = `runs/S1S2` only |
| `…/tmp` | 0 | `tmp/S1S2`, `tmp/X1`, `tmp/X4` are all empty directories |
| `…/slurm_out` | 0 | one empty dir, `slurm_out/benchtest` |
| `…/archive` | 0 | empty |

`runs/S1S2` one level:

| Path | Size | Files | Note |
|---|---|---|---|
| `runs/S1S2/asi` | 442M | 26,400 | the 5 units in §2 (only these remain) |
| `runs/S1S2/logs` | 75M | 66,804 (33,402 `.out` + 33,402 `.err`) | ended S2 job logs; see §3, decision needed |
| `runs/S1S2/_toy` | 86K | 9 | KEEP |
| `runs/S1S2/{bas_mc3,lasso_cv,scad,smcbvs,susie}` | 0 | 0 | empty parent dirs (136 empty setting dirs each); all their units were freed |
| `runs/S1S2_benchtest` | — | — | absent (removed in pass 1, A3) |

## 2. Run-record units (`crews/offload/desktop_verified.txt`, S1S2 lines 682–719, 38 units)

**Already freed on NOTS (33 units, 0 files present):** all units freed in pass 1 (30 units: smcbvs S1 b1, b1r, b2, b3, b4; asi s1b1; bas_mc3 s1b1–3 and s2b1–3; lasso_cv s1b1–3 and s2b1–3; scad s1b1–3 and s2b1–3; susie s1b1–3 and s2b1–3) and the three smcbvs S2 units (s2b1, s2b2, s2b3; OPEN_ITEMS (a)). Confirmed today: `find runs/S1S2/<method> -type f` = 0 for bas_mc3, lasso_cv, scad, smcbvs and susie.

**Still present, all five pass G1–G4 (dry run):**

| Unit (desktop_verified line) | Manifest (absolute) | Files | Size (Owls copies) | G1 desktop | G2 Owls hash | G3 tars | G4 NOTS present |
|---|---|---|---|---|---|---|---|
| S1S2_asi_s1b2 (683) | `/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/_manifests/pull_asi_s1b2_20261127T142558Z.sha256` | 1,120 | 33.77 MB | ok | ok | ok | 1120 / 1120 |
| S1S2_asi_s1b3 (684) | `…/_manifests/pull_asi_s1b3_20261127T143646Z.sha256` | 1,280 | 38.59 MB | ok | ok | ok | 1280 / 1280 |
| S1S2_asi_s2b1 (685) | `…/_manifests/pull_asi_s2b1_20261127T143746Z.sha256` | 6,000 | 95.76 MB | ok | ok | ok | 6000 / 6000 |
| S1S2_asi_s2b2 (686) | `…/_manifests/pull_asi_s2b2_20261128T042921Z.sha256` | 8,400 | 134.08 MB | ok | ok | ok | 8400 / 8400 |
| S1S2_asi_s2b3 (687) | `…/_manifests/pull_asi_s2b3_20261128T063437Z.sha256` | 9,600 | 153.22 MB | ok | ok | ok | 9600 / 9600 |
| **Total** | | **26,400** | **455.4 MB** (434 MiB) | | | | |

Desktop verification: all five ASI units are listed in `crews/offload/desktop_verified.txt` (lines 683–687; file last modified 2026-11-28 04:20 local time).

Dry-run output is saved next to this file: `dryrun_asi_s1b2.txt`, `dryrun_asi_s1b3.txt`, `dryrun_asi_s2b1.txt`, `dryrun_asi_s2b2.txt`, `dryrun_asi_s2b3.txt`.

Dry-run commands (run from any directory, with the shim on `PATH`; `G` = gate script, `M` = manifest folder):

```
G=/home/fb31/BVS-wt/P1M/Experiments/S1S2/slurm/free_nots_scratch.sh
M=/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/_manifests
bash $G --method asi --suite 1 --batch 2 --manifest $M/pull_asi_s1b2_20261127T142558Z.sha256
bash $G --method asi --suite 1 --batch 3 --manifest $M/pull_asi_s1b3_20261127T143646Z.sha256
bash $G --method asi --suite 2 --batch 1 --manifest $M/pull_asi_s2b1_20261127T143746Z.sha256
bash $G --method asi --suite 2 --batch 2 --manifest $M/pull_asi_s2b2_20261128T042921Z.sha256
bash $G --method asi --suite 2 --batch 3 --manifest $M/pull_asi_s2b3_20261128T063437Z.sha256
```

The `--go` form of each line is in §7. Run it only after the manager approves. Each `--go` deletes only the files in its manifest, one file at a time, after its own G1–G4 checks.

## 3. Waste (Stage 2 candidates, all proposals only)

| # | Item | Path | Size / files | Why it looks safe | Proposed action |
|---|---|---|---|---|---|
| W1 | Run records, ASI | the five units in §2 | 455.4 MB / 26,400 files | verified (G1–G4). Queue empty, so no job writes here. | gate `--go` (§7), manager approval |
| W2 | Empty Slurm log dir | `/scratch/fb31/SMC-BVS/slurm_out/benchtest` | 0 B / 0 entries | the 39 `.out` files were deleted in pass 1 after the Owls tar verified (see below) | `rmdir --` (optional, no savings) |
| W3 | Rcpp build caches in home SMC | `/home/fb31/SMC-BVS/_local/engineering/perf_engine/smcbvs_core_export/.cpp_cache` and `/home/fb31/SMC-BVS/_local/engineering/perf_engine_c1/smcbvs_core_c1/.cpp_cache` | 1.6 MB + 1.6 MB / 7 + 7 files (includes both `sourceCpp_2.so`) | a build cache, outside `envs/`, `ext/` and `deploy/`. It is regenerated when the code runs. No queued job. | **optional, KEEP by default** (value is tiny; "if in doubt, keep") |

Checks for other waste, all empty:
- `tmp/`: no file older than 3 days (`find -mtime +3`), and no file at all. The three directories are empty.
- Partials and build leftovers: none found in scratch (excluding `envs/`) for `*.tmp`, `*.partial`, `.Rhistory`, `__pycache__`, `*.o`, core dumps. In home SMC (excluding `envs/`, `ext/`, `deploy/`) none for the same names. The `core` hits are source directories (`Scripts/SMC_BVS/core`) and `numerics/core.py`, not dumps. The `*.so` hits are the two files in W3 only.
- Slurm logs under `slurm_out/`: **0 files** now. The benchtest archive is on Owls: `runs/S1S2/_logs/slurm_out/benchtest_slurm_out_20261127.tar.gz` (396,885 B, 39 entries) and its `.sha256`, and `sha256sum -c` returned OK today. The NOTS copies were deleted in pass 1.

**Decision needed (not proposed today): `runs/S1S2/logs`, 66,804 files, 75 MB, outside `slurm_out/`.**
- 33,402 `.out` and 33,402 `.err` files, mtime 2026-11-25 to 2026-11-28, from ended jobs (the queue is empty).
- Name prefixes: `s2smc_b1/b2/b3_S2N50P1000` and `…S2N100P1000` (smcbvs S2), `s2bm_asi_b1/b2/b3` (ASI S2), `s2bm_bas_mc3_b1/b3` (bas_mc3 S2).
- Pass 1 notes say the S2 ASI jobs used this directory as their workdir. It is not in the brief's delete list, and the brief always keeps `S1S2/logs/`, so I left it alone.
- To delete it later, the procedure would be the brief's item 3: a summary per job (count of non-empty `.err`, error/killed/oom/timeout lines), a tar and sha256 pulled to Owls, `sha256sum -c`, and only then delete. Those summary counts are not done yet.

## 4. SMC-PERF on scratch (KEEP)

| Path | Size | Files | Note |
|---|---|---|---|
| `/scratch/fb31/SMC-BVS/perf/X1` | 236M | 3,377 | SMC-PERF X1 outputs |
| `/scratch/fb31/SMC-BVS/perf/X4` | 171M | 1,104 | SMC-PERF X4 outputs |
| `/scratch/fb31/SMC-BVS/perf/ASI_fresh` | 1.8M | 321 | |
| `tmp/X1`, `tmp/X4` | 0 | 0 | empty |

Manager's purge date is **2026-12-11** (OPEN_ITEMS (f)); hand back in the CAMPAIGN-OPS final report. Not touched in this pass (brief: SMC-PERF is KEEP).

## 5. OPEN_ITEMS re-check (2026-11-28, ~10:33–11:01Z)

| Item | Status now |
|---|---|
| (a) smcbvs S2 b1–b3 `--go` | **Confirmed done.** `runs/S1S2/smcbvs` holds 0 files. Log: `free_nots_scratch_suite2_go_20261127.txt`. |
| (a, history) | the `free_nots_scratch.sh` suite-2 change is committed (`ce8779b2`); the `--method smcbvs --suite 2` dry runs work. |
| (b) `~/.codex/cache/` (105M) | **HOLD, still blocked.** A live codex app-server is on this node: PID 3448037 (since Nov 23 12:36, parent 1). Its binary is the 0.167.2 release (see tooling dry run). The cache's `codex_apps_*` were written 2026-11-27 09:56 CST, under 24 h before 15:56Z (the 24-hour rule clears after 2026-11-28 15:56Z). The app-server PID 4058944 from pass 1 is not visible on this node, so it may be on another login node. Partials: `remote_plugin_catalog` (94M, newest atime Nov 23 12:37, fails the 7-day atime test until Nov 30) and `codex_app_directory` (7.5M, newest atime Nov 22 15:10, passes the 7-day test from Nov 29). Both are blocked by the live app-server. |
| (c) VS Code / T3 older builds | **Re-checked, nothing deletable today.** See `DRYRUN_tooling.md` §3 and §4b for the dated candidates. |
| (d) scad s2b3 rc | `runs/S1S2/scad` holds 0 files. The "done, rc inferred" record stands. Record it in the next EXECUTED.md. |
| (e) T3 versions | 0.1.13-5245, 0.1.13-5258 and 0.1.14-5319 are **confirmed gone**. Remaining: 0.1.12-5209 (494M), 0.1.14-5345 (518M), and a new **0.1.14-5359** (519M, mtime 2026-11-27 16:31, the newest) that the open item does not mention. See tooling. Quota 8187M (was 8181M after the 00:24Z deletions). |
| (f) SMC-PERF X1/X4 | **Still on scratch**: perf/X1 236M, perf/X4 171M, ASI_fresh 1.8M. Purge date 2026-12-11. Not touched. |

New since pass 1: the codex 0.167.2 release directory has disappeared from `~/.codex/packages/standalone/releases/` (see tooling). Pass 1's record of 0.167.2 is out of date.

## 6. KEEP list (Stage 1)

| # | Item | Why |
|---|---|---|
| K1 | `/home/fb31/SMC-BVS/_local/engineering/S1S2/deploy/` | brief: always KEEP (not inspected) |
| K2 | `S1S2/ref/` (md5 index that check_bench reads) | brief: always KEEP |
| K3 | `S1S2/logs/` (home) and the scratch `runs/S1S2/logs` (66,804 files, §3) | brief: `S1S2/logs/` always KEEP; the scratch copy needs a manager decision |
| K4 | `envs/` on scratch (1.7G, Octave env used by ASI jobs), home `envs/` (`Rlib_bench`, `octave_lock`), home `ext/` (Griffin ASI code) | brief: always KEEP |
| K5 | `scripts/` | brief: always KEEP |
| K6 | `/scratch/fb31/SMC-BVS/perf/` (SMC-PERF, 408M) | not the brief's categories; purge 2026-12-11 (manager) |
| K7 | `/home/fb31/SMC-BVS/_wt/` (514M): `clone_e993ece2` (153M) and `VN_e993ece2_code` (362M) | code clones; unknown whether they hold unpushed work. Manager decision (as pass 1 K9). Not inspected. |
| K8 | `/home/fb31/SMC-BVS/_local/engineering/` (408M) excluding W3 | not inspected further; contents unknown |
| K9 | `runs/S1S2/_toy` (9 files, 86K) | test outputs, not clearly waste |
| K10 | `tmp/S1S2`, `tmp/X1`, `tmp/X4` (empty) | job and SMC-PERF scratch roots; keep the directories |
| K11 | `runs/S1S2/{bas_mc3,lasso_cv,scad,smcbvs,susie}` and `runs/S1S2/asi` setting dirs (empty after §7) | parent directories; the gate leaves empty setting dirs in place |
| K12 | `slurm_out/` (the empty `benchtest` dir, W2) | optional `rmdir`, no savings |
| K13 | `W3` (`.cpp_cache`, 3.2 MB total) | KEEP by default (see §3) |

## 7. Proposed commands and expected savings

**Stage 2, needs manager approval, the five ASI units** (run with the nice shim on `PATH`; check `squeue -u fb31 -h -r` is still empty before each line):

```
G=/home/fb31/BVS-wt/P1M/Experiments/S1S2/slurm/free_nots_scratch.sh
M=/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/_manifests
bash $G --method asi --suite 1 --batch 2 --manifest $M/pull_asi_s1b2_20261127T142558Z.sha256 --go
bash $G --method asi --suite 1 --batch 3 --manifest $M/pull_asi_s1b3_20261127T143646Z.sha256 --go
bash $G --method asi --suite 2 --batch 1 --manifest $M/pull_asi_s2b1_20261127T143746Z.sha256 --go
bash $G --method asi --suite 2 --batch 2 --manifest $M/pull_asi_s2b2_20261128T042921Z.sha256 --go
bash $G --method asi --suite 2 --batch 3 --manifest $M/pull_asi_s2b3_20261128T063437Z.sha256 --go
```

**Optional, tiny (manager's call, KEEP by default):**

```
rmdir -- /scratch/fb31/SMC-BVS/slurm_out/benchtest
rm -rf -- /home/fb31/SMC-BVS/_local/engineering/perf_engine/smcbvs_core_export/.cpp_cache /home/fb31/SMC-BVS/_local/engineering/perf_engine_c1/smcbvs_core_c1/.cpp_cache
```

**Expected savings**

| Item | Scratch | Home quota |
|---|---|---|
| Stage 2 ASI (5 units) | **455.4 MB, 26,400 files** | 0 (scratch, not home) |
| Optional W2 / W3 | 0 | 3.2 MB (W3 only) |
| Tooling | none today; see `DRYRUN_tooling.md` | none today |

Home quota stays at about 8.19G of 10.24G after this pass. The large home items are shared tooling (VS Code 3.4G, T3 1.7G, codex 0.7G) and they are protected by today's keep rules. Their dated candidates are in the tooling doc.

## 8. Decisions needed from the manager

1. Approve the five `--go` lines in §7 (455.4 MB scratch).
2. `runs/S1S2/logs` (66,804 files, 75 MB): do the summary and Owls-tar procedure now, or keep until the CAMPAIGN-OPS final report?
3. W3 (`.cpp_cache`, 3.2 MB) and W2 (`rmdir`): take them or leave them?
4. SMC-PERF `perf/` (408 MB): purge on 2026-12-11 as planned, or sooner?
5. `_wt` clones (514 MB, K7): does anyone need them? They are the biggest home item that is not tooling.
6. The codex 0.167.2 binary is still mapped by live PID 3448037. Quota may not drop until that process exits. This is informational only: do not kill or restart the process for hygiene.

Stage 2 not run. No `EXECUTED.md` written.
