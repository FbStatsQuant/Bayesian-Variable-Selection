# ops/ — NOTS/Owls operations layer for the p = 10⁶ S1 test (batch `p1m_s1`)

Code only (no data, outputs, logs). Engine frozen at tag `p1m-freeze-F2` (e993ece2); binary `da0cf85b…231a` is **COPYBINed** from `VN_ID_1/bin`, never built.
Data code is deployed from **one commit** (`--s1-commit`, default 02346e60) by `git archive`, with sha256 per file in the tree's `SHA256SUMS` and `INDEX.md`.
Paths follow the REORG layout (LAYOUT.md, 2026-11-25): NOTS scripts `~/SMC-BVS/_local/engineering/scripts/p1m_s1/`, runs `/scratch/fb31/SMC-BVS/runs/p1m_s1/<run_id>/`;
Owls tmp `ROOT/_local/tmp/20261130-p1m-s1-ops/` (ROOT = /home/fb31/Bayesian-Variable-Selection), log `ROOT/_local/engineering/logs/p1m_s1/deploy.log`.

| file | job |
|---|---|
| `fits.json` | the fit table (R1a/b/c, the 1M ladder, the permuted 1M), per-fit resource profiles, data seeds by the S1 formula |
| `build_tree.py` | runs the **frozen driver** (from the tag, `git archive`) per group of ≤ 7 fits, applies the OPS transforms (paths, run id as `$1`, setup without `gen`, exit log), adds the OPS stages, the data code, `INDEX.md`, `SHA256SUMS` |
| `templates/` | `stage_datagen`, `stage_evalonly`, `stage_r0score`, `env_r.sh`, `submit_fit.sh`, `fit_ctl.sh`, `fit_profile.py`, `peak.py` (wall + peak RSS per step) |
| `deploy.sh [--dry-run]` | Owls → NOTS: tree, COPYBIN + `version` check, core copy, GPU node list, `SHA256SUMS.deploy`; refuses above the home guard; **never submits** |
| `dryrun_nots.sh` | `sbatch --test-only` of every stage/profile through one ssh stream (tree in scratch tmp, removed after) |
| `render.py` | no-submit render of a fit's manifests, engine command lines, and the arm invariants |
| `probe.py` / `rules.py` / `watch.py` / `watch.sh` | the watcher: one ssh per 5 min → K1, T gate, K2, K3 (see `rules.py`); `systemd-run --user`, never cron |
| `timing.py` | TIMING.md rows and the stage breakdown from one probe json |
| `test_rules.py`, `tests/` | rule tests (10), `demo_fake_watch.py` (fake probes through `watch.py --fake-probe`), `test_local_pipeline.sh` (the real stage scripts end to end at n 50, p 200 on a local F2 build) |

Submit (Phase 2, lead's GO only), on NOTS: `cd ~/SMC-BVS/_local/engineering/scripts/p1m_s1 && CONFIRM=yes bash submit_fit.sh <run_id>` — datagen → setup → calibrate → islands (HELD, `1-16%8`) → merge → eval.
The watcher releases the island array when the T gate passes (`fit_ctl.sh release <run_id>` by hand otherwise).
