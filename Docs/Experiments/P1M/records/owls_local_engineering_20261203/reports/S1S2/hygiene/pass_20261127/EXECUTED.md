# NOTS hygiene — pass 1, Stage 2 execution record (2026-11-27)

Executor: Haiku sub-agent on Owls. All NOTS commands ran as `ssh nots '<cmd>'` through a local ssh shim that wraps the remote command in `nice -n 19 ionice -c3 bash -c ...` (one ssh at a time). No `ssh owls`. No tracked file edited, nothing committed, nothing under ~/.ssh, /home/fb31/projects, /projects/ml75, or other projects touched. No scancel/scontrol.

## 0. Resume state (established before any further step, per the manager's resume order)

The first Stage 2 session was interrupted in the middle of A1, then resumed. Checks run on resume:

| Check | Result |
|---|---|
| A1: 29 gate invocations, NOTS manifest files still present | **0 of the 112,791 manifest files present** on NOTS (all 29 manifests: present=0). The deletions have completed for all 30 units. |
| A2 Owls destination `…/runs/S1S2/_logs/slurm_out/` | does not exist (not yet started) |
| A3 Owls destination `…/runs/S1S2/_logs/benchtest_runs/` | does not exist (not yet started) |
| NOTS `/scratch/fb31/SMC-BVS/slurm_out/benchtest/` | present, 39 entries (not yet deleted) |
| NOTS `/scratch/fb31/SMC-BVS/runs/S1S2_benchtest/` | present, 5 entries (not yet deleted) |
| NOTS `/scratch/fb31/SMC-BVS/tmp/benchtest/` | present, 0 entries (A4 not yet run) |
| In-flight jobs (`squeue -u fb31 -h -r`, checked before each A1 step) | only `s2bm_asi_b2_S2N50P1000` and `s2bm_asi_b2_S2N100P1000` (2958410); workdir `/scratch/fb31/SMC-BVS/runs/S1S2/logs`; no job name or path matched any deletion path, so no STOP fired |

A1 rerun note: the first driver run was killed during row 23 (scad S2 b3) after its G1–G3 checks, during G4. The killed run had already removed all 9600 manifest files. The rerun from row 23 printed `G4 FAIL: NOTS files differ; nothing deleted` only because `sha256sum --ignore-missing` finds no file to verify when every file is already gone. That rc=1 is an artefact of the re-run and not a failure to delete: the state check confirms 0 of 9600 scad S2 b3 files remain. The killed run's own G4 log line was lost, so its G4 pass is inferred from the completed deletion, not seen in the log.

## 1. A1 — gate-script invocations (`free_nots_scratch.sh … --go`), DRYRUN §3 rows 1–29

Each step: `squeue -u fb31 -h -r -o "%i %j %Z %o"` on NOTS, then the gate with `--go`. Rows 1–22 and 24–29 returned rc=0 on the first pass, except row 23 (see §0). No STOP fired. Logs: `logs/a1/row<n>.log` in the scratchpad.

| # | Unit(s) | Command (with `--go`) | RC | Result |
|---|---|---|---|---|
| 1 | S1S2_smcbvs_b1 + b1r | `bash G --batch 1 --manifest M/pull_b1r_20261127T073336Z.sha256 --also-unit S1S2_smcbvs_b1r --go` | 0 | G1–G4 ok; 800 files removed |
| 2 | S1S2_smcbvs_b2 | `bash G --batch 2 --manifest M/pull_b2_20261127T083836Z.sha256 --go` | 0 | 800 removed |
| 3 | S1S2_smcbvs_b3 | `bash G --batch 3 --manifest M/pull_b3_20261127T045829Z.sha256 --go` | 0 | 800 removed |
| 4 | S1S2_smcbvs_b4 | `bash G --batch 4 --manifest M/pull_b4_20261127T062025Z.sha256 --go` | 0 | 800 removed |
| 5 | S1S2_asi_s1b1 | `bash G --method asi --suite 1 --batch 1 --manifest M/pull_asi_s1b1_20261127T084846Z.sha256 --go` | 0 | 800 removed |
| 6 | S1S2_bas_mc3_s1b1 | `… --method bas_mc3 --suite 1 --batch 1 … pull_bas_mc3_s1b1_20261127T023213Z.sha256 --go` | 0 | 800 removed |
| 7 | S1S2_bas_mc3_s1b2 | `… --method bas_mc3 --suite 1 --batch 2 … pull_bas_mc3_s1b2_20261127T025815Z.sha256 --go` | 0 | 1120 removed |
| 8 | S1S2_bas_mc3_s1b3 | `… --method bas_mc3 --suite 1 --batch 3 … pull_bas_mc3_s1b3_20261127T033006Z.sha256 --go` | 0 | 1280 removed |
| 9 | S1S2_bas_mc3_s2b1 | `… --method bas_mc3 --suite 2 --batch 1 … pull_bas_mc3_s2b1m_20261127T045335Z.sha256 --go` | 0 | 5997 removed |
| 10 | S1S2_bas_mc3_s2b2 | `… --method bas_mc3 --suite 2 --batch 2 … pull_bas_mc3_s2b2m_20261127T051515Z.sha256 --go` | 0 | 8397 removed |
| 11 | S1S2_bas_mc3_s2b3 | `… --method bas_mc3 --suite 2 --batch 3 … pull_bas_mc3_s2b3m_20261127T053526Z.sha256 --go` | 0 | 9597 removed |
| 12 | S1S2_lasso_cv_s1b1 | `… --method lasso_cv --suite 1 --batch 1 … pull_lasso_cv_s1b1_20261127T023212Z.sha256 --go` | 0 | 800 removed |
| 13 | S1S2_lasso_cv_s1b2 | `… --method lasso_cv --suite 1 --batch 2 … pull_lasso_cv_s1b2_20261127T025815Z.sha256 --go` | 0 | 1120 removed |
| 14 | S1S2_lasso_cv_s1b3 | `… --method lasso_cv --suite 1 --batch 3 … pull_lasso_cv_s1b3_20261127T033006Z.sha256 --go` | 0 | 1280 removed |
| 15 | S1S2_lasso_cv_s2b1 | `… --method lasso_cv --suite 2 --batch 1 … pull_lasso_cv_s2b1_20261127T033125Z.sha256 --go` | 0 | 6000 removed |
| 16 | S1S2_lasso_cv_s2b2 | `… --method lasso_cv --suite 2 --batch 2 … pull_lasso_cv_s2b2_20261127T040557Z.sha256 --go` | 0 | 8400 removed |
| 17 | S1S2_lasso_cv_s2b3 | `… --method lasso_cv --suite 2 --batch 3 … pull_lasso_cv_s2b3_20261127T042029Z.sha256 --go` | 0 | 9600 removed |
| 18 | S1S2_scad_s1b1 | `… --method scad --suite 1 --batch 1 … pull_scad_s1b1_20261127T025231Z.sha256 --go` | 0 | 800 removed |
| 19 | S1S2_scad_s1b2 | `… --method scad --suite 1 --batch 2 … pull_scad_s1b2_20261127T032401Z.sha256 --go` | 0 | 1120 removed |
| 20 | S1S2_scad_s1b3 | `… --method scad --suite 1 --batch 3 … pull_scad_s1b3_20261127T035640Z.sha256 --go` | 0 | 1280 removed |
| 21 | S1S2_scad_s2b1 | `… --method scad --suite 2 --batch 1 … pull_scad_s2b1_20261127T033125Z.sha256 --go` | 0 | 6000 removed |
| 22 | S1S2_scad_s2b2 | `… --method scad --suite 2 --batch 2 … pull_scad_s2b2_20261127T040558Z.sha256 --go` | 0 | 8400 removed |
| 23 | S1S2_scad_s2b3 | `… --method scad --suite 2 --batch 3 … pull_scad_s2b3_20261127T042027Z.sha256 --go` | first run: killed during G4 (deletion completed, log lost); rerun: **rc=1** (G4 "no file verified", see §0) | 9600 gone (state check: 0 present) |
| 24 | S1S2_susie_s1b1 | `… --method susie --suite 1 --batch 1 … pull_susie_s1b1_20261127T023212Z.sha256 --go` | 0 | 800 removed |
| 25 | S1S2_susie_s1b2 | `… --method susie --suite 1 --batch 2 … pull_susie_s1b2_20261127T025815Z.sha256 --go` | 0 | 1120 removed |
| 26 | S1S2_susie_s1b3 | `… --method susie --suite 1 --batch 3 … pull_susie_s1b3_20261127T033521Z.sha256 --go` | 0 | 1280 removed |
| 27 | S1S2_susie_s2b1 | `… --method susie --suite 2 --batch 1 … pull_susie_s2b1_20261127T033126Z.sha256 --go` | 0 | 6000 removed |
| 28 | S1S2_susie_s2b2 | `… --method susie --suite 2 --batch 2 … pull_susie_s2b2_20261127T040558Z.sha256 --go` | 0 | 8400 removed |
| 29 | S1S2_susie_s2b3 | `… --method susie --suite 2 --batch 3 … pull_susie_s2b3_20261127T042030Z.sha256 --go` | 0 | 9600 removed |

`G` = `/home/fb31/BVS-wt/P1M/Experiments/S1S2/slurm/free_nots_scratch.sh`; `M` = `/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/_manifests`.

Totals: 30 units, 112,791 manifest files. Every unit passed G1 (desktop-verified), G2 (Owls copies re-hash), G3 (tars re-hash). Not run: the 3 blocked smcbvs S2 units (DRYRUN §5), as briefed.

## 2. A2 — benchtest Slurm logs (`/scratch/fb31/SMC-BVS/slurm_out/benchtest/`, 39 files)

| Step | Command (abridged) | RC | Result |
|---|---|---|---|
| A2.1 | `ssh nots 'squeue …'` before the step | 0 | only `s2bm_asi_b2_S2N50P1000` (1320 entries) and `s2bm_asi_b2_S2N100P1000` (1314); no reference to `slurm_out/benchtest` |
| A2.2 | inspect: `ls`, `stat`, `find -size +0 -name '*.err'`, `grep -ciE 'error\|killed\|oom\|timeout'` per file | 0 | 39 files, 9.82 MB by `stat`; **0 `.err` files**; error-pattern hits in 3 files only (see summary) |
| A2.3 | write `SUMMARY_benchtest_slurm_out_20261127.md` (Owls, `_logs/slurm_out/`) | — | summary with counts per array, error lines, and the 14 start failures (`/usr/bin/time: No such file`) |
| A2.4 | `tar -czf` 39 `.out` files into `tmp/hygiene_20261127_A2/`, `sha256sum` | 0 | `benchtest_slurm_out_20261127.tar.gz` (396,885 B); 39 entries; `sha256sum -c` OK on NOTS |
| A2.5 | `rsync -a -e <shim>/ssh nots:…tar.gz{,.sha256} _logs/slurm_out/` | 0 | copied to Owls |
| A2.6 | `sha256sum -c` in `_logs/slurm_out/` on Owls | 0 | `benchtest_slurm_out_20261127.tar.gz: OK` |
| A2.7 | `ssh nots 'squeue …'` before deletion | 0 | same as A2.1 |
| A2.8 | delete the 39 `.out` files and the staged tar + sha | 0 | `listed 39 .out files`; `left in benchtest: 0`; staging dir removed |

Note on A2.8: the script created a temporary list file `/tmp/.a2_list_<pid>` on the NOTS login node (outside the SMC areas). It was removed in the same command. It held file names only.

## 3. A3 — `/scratch/fb31/SMC-BVS/runs/S1S2_benchtest/` (44 files, 509 KB)

| Step | Command (abridged) | RC | Result |
|---|---|---|---|
| A3.1 | `squeue` check, then `find`/`du` listing | 0 | no job references `S1S2_benchtest`; 44 files, five method dirs (asi, bas_mc3, lasso_cv, scad, susie), all dated 2026-11-26 |
| A3.2 | `tar -czf` of the dir into `tmp/hygiene_20261127_A3/`, `sha256sum` | 0 | `S1S2_benchtest_20261127.tar.gz` (397,696 B); 44 `rep_001` entries; `sha256sum -c` OK on NOTS |
| A3.3 | `rsync` to Owls `_logs/benchtest_runs/`, then `sha256sum -c` there | 0 / 0 | `S1S2_benchtest_20261127.tar.gz: OK` on Owls |
| A3.4 | `squeue` check, then `rm -r -- /scratch/fb31/SMC-BVS/runs/S1S2_benchtest` and remove the staged tar + sha | 0 | `removing S1S2_benchtest (44 files)`; `runs/S1S2` now has 8 entries |

Policy note: the brief's general rule is that run records (json/rds) are deleted only through the gate script. A3 is a separate, explicitly approved item from the manager's order (benchtest outputs, jobs ended), and it was done only after the Owls sha verified. It is recorded here as such.

## 4. A4 — empty benchtest temp dir

`ssh nots 'squeue …'` (0 references to `tmp/benchtest`), then `rmdir -- /scratch/fb31/SMC-BVS/tmp/benchtest` → **rc=0**. `tmp/` now contains only `S1S2/` (kept, K7).

## 5. A5 — K9 home clones (REPORT ONLY, nothing deleted)

Commands: `du -sh`; newest mtime (`find -printf '%T+'`, `.git` pruned); `git -C <dir> status --short | head -20`; `git -C <dir> remote -v`; `git -C <dir> log --branches --not --remotes --oneline | head`; `git stash list | wc -l`; `ps -u fb31` for any process naming either clone; `grep -l` over `S1S2/deploy` and `_local/engineering/scripts` with `-maxdepth 4`.

Note: `S1S2/scripts` does not exist. The brief's `scripts/` was checked at `_local/engineering/scripts`, which exists, and at `S1S2/scripts`, which does not.

| Item | `clone_e993ece2` (`_wt/clone_e993ece2`) | `VN_e993ece2_code` (`_wt/VN_e993ece2_code`) |
|---|---|---|
| Size | 153 M (`.git` only: 0 tracked files, 1 entry) | 362 M (13 entries, 11,203 tracked files) |
| Newest mtime | `.git/worktrees` 2026-11-19 11:46; no working files | `Theory_work/Wave3/tools/manifest.py` 2026-11-19 11:55; `.git` (worktree admin) 2026-11-25 12:53 |
| `git status --short` | clean (no output) | clean (no output, `--ignored` count 0) |
| `git remote -v` | none | none |
| Unpushed (`log --branches --not --remotes`) | 0 (no commits on any branch; `master` has no commits) | 0 (detached HEAD `e993ece`, no branch; with no remote, git cannot show "pushed" at all) |
| Stashes | 0 | 0 |
| Process / path references | none in `ps`; none in `deploy/` or `_local/engineering/scripts` | none in `ps`; none in `deploy/` or `_local/engineering/scripts` |
| Structural link | **git object store** for the VN worktree (`git worktree list` shows `VN_e993ece2_code` at `e993ece (detached HEAD)`; its gitdir is `clone_e993ece2/.git/worktrees/VN_e993ece2_code`) | linked worktree of `clone_e993ece2`; its `.git` is a file |
| Verdict | **KEEP, manager decision.** Deleting it would remove the object store that the VN worktree depends on. | **KEEP, manager decision.** Its only commit `e993ece` (`Merge pull request #88 from FbStatsQuant/exp/P1M-VN`) is reachable only from the detached HEAD. Whether it is also on GitHub cannot be checked from here (no remote configured). |

Why these are not safe to delete on this evidence: the two dirs are one git repository, and the VN worktree's HEAD is a detached commit with no branch or remote. The merge commit is on GitHub only if the PR was pushed from elsewhere, and this report cannot verify that. The manager should confirm the PR is pushed upstream, then decide whether to remove the worktree through git (`git worktree remove`) or keep it.

## 6. Before / after

| Measure | Before (start of Stage 2) | After | Change |
|---|---|---|---|
| `du -sh /home/fb31/SMC-BVS` | 915M | 915M | 0 (no home-side deletions) |
| `quota -s`, nfs1 home | 8828M of 10240M (106k files) | 8830M of 10240M (106k files) | +2M (not from this pass; the pass deleted nothing on home. Recorded as observed.) |
| `du -h -d1 /scratch/fb31/SMC-BVS` | archive 0; envs 1.7G; runs 1.6G; slurm_out 9.4M; tmp 272M; total 3.5G | archive 0; envs 1.7G; runs 834M; slurm_out 0; tmp 273M; total 2.8G | runs −~0.77G; slurm_out −9.4M; tmp +1M (live `tmp/S1S2/`, K7, not touched by this pass) |

Scratch SMC freed: about **0.79 GB** (the 775.30 MB from the 29 gate-script invocations, plus 9.4 MB of benchtest logs, plus 0.5 MB of benchtest run records).

## 7. Units kept

11 items kept, per the DRYRUN §7 KEEP list (K1–K11). K8 covers the 3 blocked smcbvs S2 units (570.7 MB), which were not run. K9 covers the two clones (A5). The 2 live s2bm_asi_b2 jobs are not touched.

## 8. Summary line

`NOTS hygiene 2026-11-27: home 915M -> 915M (quota 8830M/10240M, was 8828M); scratch SMC freed ~0.79 GB (3.5G -> 2.8G); items kept 11`

## Tooling stage 2

Scope: one approved item, `~/.codex` 0.167.2 release on NOTS. Run from Owls over `ssh nots`, one stream, every command under `nice -n 19 ionice -c3`. Nothing else was deleted. `~/.codex/cache/` and all VS Code and T3 items were not touched.

### Pre-delete checks (run on NOTS)

| Check | Command (abridged) | Output | Result |
|---|---|---|---|
| (a) current release | `readlink -f ~/.codex/packages/standalone/current` | `/home/fb31/.codex/packages/standalone/releases/0.172.0-x86_64-unknown-linux-musl` | PASS (not 0.167.2) |
| (b) fb31 processes on 0.167.2 | `ps -u fb31 -o pid,args \| grep -E "0[.]167[.]2"` | no lines (`grep_rc=1`); run twice, once before and once just before deletion | PASS. The pattern `0[.]167[.]2` is written so the check's own command line cannot match it. |
| (c) open files in dir | `lsof +D <dir> 2>/dev/null \| wc -l` | `0` | PASS. `lsof` confirmed present at `/usr/bin/lsof`. |
| (d) recent access | `find <dir> -atime -7 \| head` | (no output) | PASS |

Target size before deletion: `du -sh` = 516M. Directory mtime 2026-11-12, release `0.167.2-x86_64-unknown-linux-musl` (the 0.172.0 release is 2026-11-24).

### Command executed (on NOTS, after the gates)

The gated script re-ran (a), (c) and (d), with abort on any failure, then ran:

```
rm -rf -- /home/fb31/.codex/packages/standalone/releases/0.167.2-x86_64-unknown-linux-musl
```

Output: `rm_rc=0`, `removed: verified absent`. Afterwards `readlink -f ~/.codex/packages/standalone/current` still reports 0.172.0, and `releases/` lists only `0.172.0-x86_64-unknown-linux-musl`.

### Quota (`quota -s`, home line `nfs1:/export/nots/home`)

| Measure | Before | After | Change |
|---|---|---|---|
| Space | 8830M of 10240M | 8620M of 10240M | −210M as reported by quota |
| Files | 106k | 106k | 0 |

Note: `du -sh` reported 516M for the directory, but quota dropped by 210M. The quota figure is the NFS accounting value and may lag or count blocks differently, so the two numbers are not expected to match exactly. Quota after is the figure to use.

### Kept (not touched)

- `~/.codex/cache/`: held for a later pass (live app-server writes to it).
- All VS Code and T3 items.

## Early home pass: T3 runtimes (owner waived the 12-02 age hold; manager approval 2026-11-28 ~00:20Z)
Run by the CAMPAIGN-OPS lead on loginx3 at 2026-11-28T00:24Z, niced. Each rm ran only if all of these held: `lsof +D` showed 0 open files, no `ssh-launch/*/run-t3.sh` referenced the version, `pgrep` found 0 processes, and the version was not the newest (newest = 0.1.14-…5359).
| Command | Result |
|---|---|
| `rm -rf -- /home/fb31/.t3/runtime/versions/0.1.13-nightly.20261125.5245` | 495M, rc=0 |
| `rm -rf -- /home/fb31/.t3/runtime/versions/0.1.13-nightly.20261125.5258` | 493M, rc=0 |
| `rm -rf -- /home/fb31/.t3/runtime/versions/0.1.14-nightly.20261127.5319` | 493M, rc=0 |

- Quota: 9661M -> 8181M of 10240M (files 115k -> 103k).
- `du ~/.t3`: 3.1G -> 1.7G; runtime 3.0G -> 1.5G.
- Kept: 0.1.12-…5209 (loginx2 not yet checked), 0.1.14-…5345 (referenced by a launcher), 0.1.14-…5359 (active).
- Untouched: userdata/, ssh-launch/, caches/, .codex, .vscode-server.
