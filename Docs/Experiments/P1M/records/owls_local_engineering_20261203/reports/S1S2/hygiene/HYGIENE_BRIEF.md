# NOTS hygiene — standing brief for Haiku workers (owner order 2026-11-27; supervised by the SMC Eng v2 manager)

Goal: keep NOTS home as light as possible and clean SMC scratch. **SMC files only.**

## Where you work
- **Owls:** you run here. NOTS is reached only as `ssh nots '<command>'`. Its ControlMaster is already set up; use ONE ssh at a time, never parallel streams.
- **NOTS SMC areas, the only paths you may list:** `/home/fb31/SMC-BVS/` and `/scratch/fb31/SMC-BVS/`.
- **Every NOTS command runs as** `nice -n 19 ionice -c3 <cmd>`. Keep the login node light:
  - no recursive `du` on all of scratch at once; go one level at a time (`du -sh --max-depth=1 <dir>`);
  - per-file listings only for directories you are about to classify;
  - `find ... -printf` with a `-maxdepth`.

## NEVER (a breach is a STOP; report it immediately)
- Never touch anything outside the two SMC areas above. That includes `/home/fb31/projects` (the SMC_BVS_v3 deploy folders), `/projects/ml75`, `~/.ssh`, credentials, and other projects' files: Large_Prior*, BNP-Lean, BQTF, lhv, e03, `/home/fb31/R`, `/home/fb31/lib`, archive*, etc.
- Never touch jobs: no scancel or scontrol.
- Never delete anything an in-flight job or a pending report still needs. In-flight right now (updated 2026-11-27 15:20Z): S2 ASI batch 2 (running) and batch 3 (waiting to be submitted by the deferred submitter); `runs/S1S2/asi/` is KEEP unless a unit passes the gate script; the SMC-PERF project and TH-CHECKS (Owls only). Check `squeue -u fb31 -h -r -o "%i %j"` before every deletion step.
- Never delete **`/scratch/fb31/SMC-BVS/envs/`** (the Octave 10.3 env used by every ASI job lives at `/scratch/fb31/SMC-BVS/envs/octave`, symlinked from home `envs/octave`; it is 1.7G and rebuilt only by `envs/octave_lock/build_octave.sbatch`), nor the home `envs/` (`Rlib_bench`, `octave_lock`) or `ext/` (the Griffin ASI code).
- Never delete these (always KEEP): the deploy tree `/home/fb31/SMC-BVS/_local/engineering/S1S2/deploy/`, `S1S2/ref/` (the md5 index check_bench reads), `S1S2/logs/` (check tables and sacct records, which watchers and reports read), `envs/` (the R/Octave environments jobs use), and `scripts/`.
- Never delete run records (json/rds) except through `free_nots_scratch.sh --go` (below).
- Never edit git-tracked files and never commit.
- **If in doubt, KEEP the item and list it.**

## What may go
1. **Run records already on the desktop.** A unit listed in `/home/fb31/Bayesian-Variable-Selection/_local/engineering/crews/offload/desktop_verified.txt` may have its NOTS scratch copy freed. This happens ONLY via:
   `/home/fb31/BVS-wt/P1M/Experiments/S1S2/slurm/free_nots_scratch.sh` (read its header).
   - It runs four sha gates: desktop-verified, the Owls copy re-hashed, the unit tars re-hashed, and the NOTS files re-hashed just before `rm`.
   - Call it with the unit's LATEST pull manifest, from `/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/_manifests/pull_<tag>_<ts>.sha256`.
   - For a batch with a rerun or an OOM pass, use the latest manifest and add `--also-unit` for the extra unit: e.g. smcbvs b1 + b1r, and bas_mc3 s2b<K> + its s2b<K>m pass (check whether a separate `m` unit exists; if not, the pass is inside the main unit's latest manifest).
   - Dry run first (no `--go`). `--go` only for units approved by the manager.
2. **Waste:**
   - temp/scratch leftovers (`/scratch/fb31/SMC-BVS/tmp/...`) older than 3 days and not used by any live job;
   - failed partial outputs (e.g. `*.tmp`, `*.partial`, half-written files, empty dirs from aborted runs) that no live job writes to;
   - build/compile caches inside the SMC tree (e.g. `*.o`, `*.so` build leftovers OUTSIDE `envs/` and `deploy/`, `__pycache__`, `.Rhistory`, core dumps).
3. **Stale Slurm logs** (`/scratch/fb31/SMC-BVS/slurm_out/`) of jobs that have ENDED, only after they are summarized:
   - a summary md (count per job/array, every non-empty `.err`, every non-zero exit or "error|killed|oom|timeout" line);
   - plus a tar.gz of the logs with its sha256, pulled to Owls (`rsync` + `sha256sum -c`) into `/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/_logs/slurm_out/`.
   - Only after the Owls sha verifies may the NOTS logs be deleted, and only those of ended jobs.

## Each pass
**Stage 1 — dry run (read-only on NOTS):**
- Write `/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/hygiene/pass_<YYYYMMDD>/DRYRUN.md` containing:
  - home usage before: `du -sh /home/fb31/SMC-BVS` and `quota -s`;
  - a table of every proposed deletion, by category: path or unit, size, file count, why it is safe (gate / not in use), and the exact command;
  - a KEEP list for anything you were unsure about;
  - the expected savings.
- Then STOP and end your turn with a 5-line summary. **Do not delete anything in Stage 1.**

**Stage 2 — execute (only when the manager's task says "Stage 2" and names the approved items):**
- Run exactly the approved commands.
- Write `EXECUTED.md`: each command, its result, and before/after usage.
- End with ONE line: `NOTS hygiene <date>: home <before> -> <after> (quota <used>/<limit>); scratch SMC freed <X>; items kept <n>`.

## Shared tooling on NOTS home (owner approval 2026-11-27, via HQ). The ONLY exception to "SMC areas only"
Allowed paths: `~/.vscode-server`, `~/.t3`, `~/.codex`, and nothing else outside the SMC areas.
- **`~/.vscode-server` (≈3.4G):** keep the newest server/CLI build and the newest version of each extension. Delete the older builds under `cli/` (and `bin/` if older server builds exist there) and the older extension versions.
- **`~/.t3` (≈2.1G, runtime ≈2.0G):** keep the runtime version in use (check running processes and the active symlink/config). Delete the older runtime versions only.
- **`~/.codex` (≈1.2G, packages ≈1.0G):** keep the version in use. Delete older package versions and `cache/`.
- **NEVER touch:** auth, config or session files (credentials, tokens, `auth.json`, settings, `history*`, `sessions/`, `log/` and `logs/` with live writers), `userdata/`, `data/` (the vscode-server user data), `machineid`, or anything a process holds open.
- **Live-session safety:**
  - NOTS has several login nodes sharing one home, and `ps` on one node cannot see processes on another. So, in addition to `ps -u fb31 -o pid,lstart,args` and `lsof +D <dir>` (niced, per directory) on the node you land on, ALSO keep any version that:
    - (a) is referenced by an active symlink, `lru.json`, `product.json` or a config file;
    - (b) is the newest;
    - (c) has any file with mtime or atime in the last 7 days.
  - Record the login node's hostname.
- **If in doubt, keep it.** Never `rm -rf` a parent directory; delete only the exact version directories listed and approved.
- The tooling dry run goes in the same DRYRUN or a separate `DRYRUN_tooling.md`: per tool, every version directory with its size, mtime/atime, why keep/delete, and the exact `rm -rf -- <path>` command. Report `quota -s` before.
