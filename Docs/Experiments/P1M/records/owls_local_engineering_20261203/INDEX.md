# SMC Engineering Department (Owls) — INDEX  (lives at /home/fb31/Bayesian-Variable-Selection/_local/engineering since 2026-11-25 REORG; see ROOT/LAYOUT.md)

Owner: SMC - Engineering Department (manager: Opus 5.5 thread "Experiment p = 1M"). Created by the owner on 2026-11-15
(POLICIES.md §12 rules 8–9). **Every Engineering file on Owls lives here**, except the git worktree(s) for repo code under
`ROOT/_wt/` (P1M: `/home/fb31/BVS-wt/P1M` until HQ moves it) and the department's docs in the repo (`Docs/Experiments/P1M/`).

| path | what | owner / provenance | cleaned by |
|---|---|---|---|
| `INDEX.md` | this index; update it on every add, move or remove | Engineering manager | — |
| `tmp/` | TMPDIR for all Engineering jobs and helpers: `tmp/<YYYYMMDD>-<ticket>-<what>/`; removed when the job ends | job owner | daily crew (reports entries older than 7 days) |
| `bench/` | local micro-benchmarks (source, logs, small binaries) | per subfolder | — |
| `crews/` | crew scripts and their logs (cleaning, organisation, transfer) | Engineering crews | — |
| `logs/` | logs of local runs that are not crews | per run | rotate monthly |
| `records/` | interim copies of records of record from NOTS scratch (14-day purge), checksummed; until the laptop route exists | Engineering | never cleaned without the owner |
| `staging/` | heavy data staged for transfer to the owner's laptop, checksummed (empty until HQ sets the route) | transfer crew | after a verified transfer |

Conventions:
- `export TMPDIR=/home/fb31/Bayesian-Variable-Selection/_local/tmp/<job>` in every script and helper.
- `nice -n 19`; at most 16 cores in total without HQ's OK.
- Never anything in `/tmp` or loose in `/home/fb31`.

## Entries
- 2026-11-15 — skeleton created (tmp, bench, crews, logs, staging).
- 2026-11-15 — `tmp/20261115-g0-dryrun/` — TMPDIR of the G0 Owls dry runs (Opus helper, BRIEF_opus_g0_scripts); removed by the helper when the dry runs end.
- 2026-11-15 — `tmp/20261115-g0-dryrun/` removed (dry runs done). Added `bench/20261115-g0-kernel/`: Owls build + dry-run log of the G0 kernel benchmark `g0_bench` (Opus helper; repo copy of the log in Docs/Experiments/P1M/g0/kernel/).
- 2026-11-15 20:45 CST — `records/W3-SCALE/w3scale/`: rsync **copy** of NOTS `/scratch/fb31/w3scale/` (B3 census, profiles, bit-ID records, frozen code v32dev_6866f57). 1,553 files, 454,447,202 bytes; `SHA256SUMS_nots.txt` (computed on NOTS) verified on Owls with 0 mismatches (`verify.txt`). NOTS copy left in place. HQ approval 11-15.
- 2026-11-15 20:45 CST — single transfer for the Theory Department (HQ approval 11-15): NOTS `/scratch/fb31/theory_w2/` (5,957 files) and `theory_w3/` (1,858 files) copied to `/home/fb31/SMC_Theory_Department/records/`, checksums verified (0 mismatches). That folder is Theory's; Engineering wrote only `records/`.
- 2026-11-15 — `tmp/` holds the root-fs watcher's helper files only while it runs; `crews/rootfs_watch/` holds the watcher (HQ crew job).
- 2026-11-15 20:54 CST — `bench/20261115-P1M-feas-bench/`: moved from `/home/fb31/p1m_feas_bench` (the Fable feasibility benchmark: feas_bench.cpp, core_copy/, run logs; cited in FEASIBILITY_fable.md §4). 9 files.
- 2026-11-15 20:59 CST — Laptop route (owner's laptop Felipe_Bedoya): C:\Users\felip\Documents\SMC_Engineering_Department\{incoming,logs,scripts}; scripts\pull.ps1 (-Remote, -Name, -SshHost nots-transfer|owls, -DestRoot, -DeleteSourceAfterVerify off by default); key laptop-bvs-transfer; alias nots-transfer (ProxyJump owls,nots-gateway). Test file on NOTS: ~/SMC_Engineering_Department/crews/laptop_route/test/hello.txt. Setup agent settled.
- 2026-11-15 21:05 CST — `bench/20261115-P1M-g0-dryrun/`: moved from `/home/fb31/p1m_g0_dryrun` (G0 helper's Owls dry runs: revD copy, p = 1,000 stage dry run, kernel sizing). 38 files.
- 2026-11-18 — `staging/overlap1e4/` — W0 staging of the 10⁴ overlap rung (Sonnet ops): `tools/` (make_waves, deploy, monitor, collect), `wt_21f6e2b5/` (detached worktree of the freeze builder's head, provisional), `prov_21f6e2b5/` (provisional plans + driver dry runs), `current` symlink. Nothing submitted; remove after the rung is offloaded. Log: Docs/Experiments/P1M/results/overlap1e4/OPS_W0.md.
- 2026-11-22 — `envs/ci-py313/` (329 MB): Python 3.13 venv (uv-built, system site-packages off) used by the run_ci cite step (per memory note "cite step uses envs/ci-py313"). Owner: Engineering ops. Proposed action: **keep** (in use by the cite step).
- 2026-11-22 — `Rlib/` (107 MB): R library with glmnet (56 MB), RcppEigen (38 MB), Rcpp (11 MB), shape, linprog, foreach, iterators. No script found that sets R_LIBS or .libPaths to it (the riboflavin scripts use the default library); no running job uses it; owner not recorded. Proposed action: **keep** until the owner names its user, then keep or delete-candidate.
- 2026-11-22 — `scripts/` (436 KB): per-run Owls copies of the NOTS submit scripts for F1M_pilot, P7_pilot_1e6, T5_1e5 and T6_1e5 (the monitors' runbook paths). No running job uses it, and the records hold the results. Proposed action: **keep** (small; it is the provenance of the P7/T5/T6/F1M runs). Indexed per HQ a5e1ddc8.
- 2026-11-22 — `records/hygiene_20261122_nots/probe_out/`: the 21 NOTS scratch `probe_out_*` files (the G-C wave monitor probes: D, P, R1–R3, W1, W2 as .txt, .txt.err and .txt.sh), with SHA256SUMS (Owls = NOTS); deleted on NOTS after the desktop verify (HQ a5e1ddc8).
- 2026-11-25 (owner order, executed by HQ on Owls) — DELETED `staging/` (2.5 GB: overlap1e4, precision1e4, vn_minileg, gc1m, rerun2400, old engine tgz). Lines above about staging/ are history.
- 2026-11-30 — p1m_s1 ops (Sonnet ops, Phase 1; the 1M S1 test): code in the repo worktree `Experiments/P1M_S1/ops/` (exp/P1M, the lead commits). Owls `ROOT/_local/tmp/20261130-p1m-s1-ops/` = TMPDIR of that layer (built trees `tree_*`, `phase1_outputs/` = the Phase 1 dry-run outputs, `watch/` = the watcher's log, state.json, alerts, pid; removed when the test ends). `logs/p1m_s1/deploy.log` = one line per deploy. NOTS: nothing deployed yet (home 9,936 MB > the 7,900 guard); scratch temp dirs of the dry runs were removed. Paths per LAYOUT.md (the old `~/SMC_Engineering_Department` no longer exists on NOTS).
