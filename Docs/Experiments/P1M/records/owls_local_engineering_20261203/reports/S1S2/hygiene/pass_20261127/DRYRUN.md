# NOTS hygiene — pass 1, Stage 1 dry run (2026-11-27)

Read-only on NOTS. **Nothing was deleted.** Every gate command was a dry run (no `--go`).
Scope: `/home/fb31/SMC-BVS/` and `/scratch/fb31/SMC-BVS/` only.

## 1. Home usage before

| Item | Value |
|---|---|
| `du -sh /home/fb31/SMC-BVS` | **915M** (`_wt` 514M, `_local` 402M) |
| `quota -s`, home (`nfs1:/export/nots/home`) | **8898M used of 10240M** (110k files, limit 10240M) |
| Scratch `/scratch/fb31/SMC-BVS` | 3.5G (`runs` 1.6G, `envs` 1.7G, `tmp` 260M, `slurm_out` 9.4M, `archive` 0) |

**Important:** the verified run records below live on **scratch**, not on the home filesystem. Freeing them relieves scratch, not the home quota. The SMC home tree holds no junk in the brief's categories, so this pass cannot relieve the home quota (8.9G of 10G). The large home items (`_wt`, `_local`) are listed under KEEP for a manager decision.

## 2. In-flight check (`squeue -u fb31 -h -r`)

| Job name | Running | Pending |
|---|---|---|
| `s2bm_asi_b2_S2N50P1000` | 231 | 1724 |
| `s2bm_asi_b2_S2N100P1000` | 229 | 1743 |

**Discrepancy:** the manager's brief lists S1 ASI batch 3 and S2 ASI batches 1–3 as in flight. Only **S2 ASI batch 2** appears in the queue. S1 ASI b3, S2 ASI b1 and b3 are not queued (possibly finished, not yet submitted, or the list is stale). Every `runs/S1S2/asi/` file is KEEP regardless.

## 3. Gate dry runs — desktop-verified units

Script: `/home/fb31/BVS-wt/P1M/Experiments/S1S2/slurm/free_nots_scratch.sh` (dry run, no `--go`).
Manifests: latest pull manifest per unit, from `/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/_manifests/`.
Manifest choice: where a unit has several pulls, the newest timestamp was used. For bas_mc3 s2bK the `…s2bKm` manifest is the newest and includes the m pass (no separate `m` unit exists in `records/`).

**Result: all 29 invocations returned RC=0. All four gates passed (G1 desktop verified, G2 Owls copies re-hash, G3 tars re-hash, G4 NOTS files present and matching). Every manifest's files were present on NOTS in full (N of N).**

`S1S2_smcbvs_b1r` is not a separate invocation: `--batch 1` with `--also-unit S1S2_smcbvs_b1r` covers b1 and b1r together.

Units passing all gates: **30 of 33**. The 3 blocked units are listed in section 5.

Dry-run commands (run from any directory; `G` is the script, `M` the manifest folder):

```
G=/home/fb31/BVS-wt/P1M/Experiments/S1S2/slurm/free_nots_scratch.sh
M=/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/_manifests
```

| # | Unit(s) | Command (dry run) | Files on NOTS | Size |
|---|---|---|---|---|
| 1 | S1S2_smcbvs_b1 + S1S2_smcbvs_b1r | `bash $G --batch 1 --manifest $M/pull_b1r_20261127T073336Z.sha256 --also-unit S1S2_smcbvs_b1r` | 800 / 800 | 34.34 MB |
| 2 | S1S2_smcbvs_b2 | `bash $G --batch 2 --manifest $M/pull_b2_20261127T083836Z.sha256` | 800 / 800 | 34.41 MB |
| 3 | S1S2_smcbvs_b3 | `bash $G --batch 3 --manifest $M/pull_b3_20261127T045829Z.sha256` | 800 / 800 | 33.97 MB |
| 4 | S1S2_smcbvs_b4 | `bash $G --batch 4 --manifest $M/pull_b4_20261127T062025Z.sha256` | 800 / 800 | 34.39 MB |
| 5 | S1S2_asi_s1b1 | `bash $G --method asi --suite 1 --batch 1 --manifest $M/pull_asi_s1b1_20261127T084846Z.sha256` | 800 / 800 | 24.11 MB |
| 6 | S1S2_bas_mc3_s1b1 | `bash $G --method bas_mc3 --suite 1 --batch 1 --manifest $M/pull_bas_mc3_s1b1_20261127T023213Z.sha256` | 800 / 800 | 6.46 MB |
| 7 | S1S2_bas_mc3_s1b2 | `bash $G --method bas_mc3 --suite 1 --batch 2 --manifest $M/pull_bas_mc3_s1b2_20261127T025815Z.sha256` | 1120 / 1120 | 9.04 MB |
| 8 | S1S2_bas_mc3_s1b3 | `bash $G --method bas_mc3 --suite 1 --batch 3 --manifest $M/pull_bas_mc3_s1b3_20261127T033006Z.sha256` | 1280 / 1280 | 10.37 MB |
| 9 | S1S2_bas_mc3_s2b1 | `bash $G --method bas_mc3 --suite 2 --batch 1 --manifest $M/pull_bas_mc3_s2b1m_20261127T045335Z.sha256` | 5997 / 5997 | 44.98 MB |
| 10 | S1S2_bas_mc3_s2b2 | `bash $G --method bas_mc3 --suite 2 --batch 2 --manifest $M/pull_bas_mc3_s2b2m_20261127T051515Z.sha256` | 8397 / 8397 | 63.12 MB |
| 11 | S1S2_bas_mc3_s2b3 | `bash $G --method bas_mc3 --suite 2 --batch 3 --manifest $M/pull_bas_mc3_s2b3m_20261127T053526Z.sha256` | 9597 / 9597 | 71.99 MB |
| 12 | S1S2_lasso_cv_s1b1 | `bash $G --method lasso_cv --suite 1 --batch 1 --manifest $M/pull_lasso_cv_s1b1_20261127T023212Z.sha256` | 800 / 800 | 3.31 MB |
| 13 | S1S2_lasso_cv_s1b2 | `bash $G --method lasso_cv --suite 1 --batch 2 --manifest $M/pull_lasso_cv_s1b2_20261127T025815Z.sha256` | 1120 / 1120 | 4.64 MB |
| 14 | S1S2_lasso_cv_s1b3 | `bash $G --method lasso_cv --suite 1 --batch 3 --manifest $M/pull_lasso_cv_s1b3_20261127T033006Z.sha256` | 1280 / 1280 | 5.30 MB |
| 15 | S1S2_lasso_cv_s2b1 | `bash $G --method lasso_cv --suite 2 --batch 1 --manifest $M/pull_lasso_cv_s2b1_20261127T033125Z.sha256` | 6000 / 6000 | 24.06 MB |
| 16 | S1S2_lasso_cv_s2b2 | `bash $G --method lasso_cv --suite 2 --batch 2 --manifest $M/pull_lasso_cv_s2b2_20261127T040557Z.sha256` | 8400 / 8400 | 33.70 MB |
| 17 | S1S2_lasso_cv_s2b3 | `bash $G --method lasso_cv --suite 2 --batch 3 --manifest $M/pull_lasso_cv_s2b3_20261127T042029Z.sha256` | 9600 / 9600 | 38.51 MB |
| 18 | S1S2_scad_s1b1 | `bash $G --method scad --suite 1 --batch 1 --manifest $M/pull_scad_s1b1_20261127T025231Z.sha256` | 800 / 800 | 2.54 MB |
| 19 | S1S2_scad_s1b2 | `bash $G --method scad --suite 1 --batch 2 --manifest $M/pull_scad_s1b2_20261127T032401Z.sha256` | 1120 / 1120 | 3.56 MB |
| 20 | S1S2_scad_s1b3 | `bash $G --method scad --suite 1 --batch 3 --manifest $M/pull_scad_s1b3_20261127T035640Z.sha256` | 1280 / 1280 | 4.06 MB |
| 21 | S1S2_scad_s2b1 | `bash $G --method scad --suite 2 --batch 1 --manifest $M/pull_scad_s2b1_20261127T033125Z.sha256` | 6000 / 6000 | 18.74 MB |
| 22 | S1S2_scad_s2b2 | `bash $G --method scad --suite 2 --batch 2 --manifest $M/pull_scad_s2b2_20261127T040558Z.sha256` | 8400 / 8400 | 26.24 MB |
| 23 | S1S2_scad_s2b3 | `bash $G --method scad --suite 2 --batch 3 --manifest $M/pull_scad_s2b3_20261127T042027Z.sha256` | 9600 / 9600 | 29.98 MB |
| 24 | S1S2_susie_s1b1 | `bash $G --method susie --suite 1 --batch 1 --manifest $M/pull_susie_s1b1_20261127T023212Z.sha256` | 800 / 800 | 8.44 MB |
| 25 | S1S2_susie_s1b2 | `bash $G --method susie --suite 1 --batch 2 --manifest $M/pull_susie_s1b2_20261127T025815Z.sha256` | 1120 / 1120 | 11.99 MB |
| 26 | S1S2_susie_s1b3 | `bash $G --method susie --suite 1 --batch 3 --manifest $M/pull_susie_s1b3_20261127T033521Z.sha256` | 1280 / 1280 | 13.55 MB |
| 27 | S1S2_susie_s2b1 | `bash $G --method susie --suite 2 --batch 1 --manifest $M/pull_susie_s2b1_20261127T033126Z.sha256` | 6000 / 6000 | 44.74 MB |
| 28 | S1S2_susie_s2b2 | `bash $G --method susie --suite 2 --batch 2 --manifest $M/pull_susie_s2b2_20261127T040558Z.sha256` | 8400 / 8400 | 62.88 MB |
| 29 | S1S2_susie_s2b3 | `bash $G --method susie --suite 2 --batch 3 --manifest $M/pull_susie_s2b3_20261127T042030Z.sha256` | 9600 / 9600 | 71.87 MB |

Sizes are the sum of the manifest's files as present on NOTS (`stat -c %s`), measured read-only.

### Proposed savings by category (scratch run records, via the gate script only)

| Category | Units | Files | Size |
|---|---|---|---|
| smcbvs S1 | b1+b1r, b2, b3, b4 | 3200 | 137.12 MB |
| asi S1 | s1b1 | 800 | 24.11 MB |
| bas_mc3 S1 | s1b1–b3 | 3200 | 25.87 MB |
| bas_mc3 S2 | s2b1–b3 | 23991 | 180.09 MB |
| lasso_cv S1 | s1b1–b3 | 3200 | 13.25 MB |
| lasso_cv S2 | s2b1–b3 | 24000 | 96.27 MB |
| scad S1 | s1b1–b3 | 3200 | 10.16 MB |
| scad S2 | s2b1–b3 | 24000 | 74.96 MB |
| susie S1 | s1b1–b3 | 3200 | 33.98 MB |
| susie S2 | s2b1–b3 | 24000 | 179.49 MB |
| **Total (30 units)** | | **112,791** | **775.30 MB** |

Stage 2 (not run): each `--go` must be approved by the manager and run with the same nice/ionice wrapping.

## 4. Other proposed waste (Stage 2 candidates)

| Item | Path | Size | Why it looks safe | Stage 2 action |
|---|---|---|---|---|
| Benchtest Slurm logs | `/scratch/fb31/SMC-BVS/slurm_out/benchtest/` | 9.4M, 39 files | Dated Nov 26 19:51–20:14. None reference live job 2958410. Zero non-empty `.err` files. Not in the queue. | Summary md first, then tar.gz + sha256, pulled to Owls and `sha256sum -c` verified, then delete. |
| Benchtest run outputs | `/scratch/fb31/SMC-BVS/runs/S1S2_benchtest/` | 509K (asi 301K, bas_mc3 75K, susie 72K, lasso_cv 34K, scad 28K) | Named by the manager as old test outputs, jobs ended. Not in the queue. | Delete only after the manager approves. Not a gate-script item. |
| Empty benchtest temp dir | `/scratch/fb31/SMC-BVS/tmp/benchtest/` | 0 bytes | Empty dir from an aborted run (Nov 26). No live job writes here. | `rmdir`. |

No home junk found: no `__pycache__`, `.Rhistory`, `*.o`, core dumps or `*.partial` in the SMC home tree outside `envs/`, `ext/` and `deploy/`. The `.so` hits are R libraries inside `_local/engineering/envs/` (KEEP). `_wt/…/numerics/core.py` is source code, not a core dump.

## 5. Blocked: 3 units the gate script cannot take

| Unit | Manifest | Files | Size | Why blocked |
|---|---|---|---|---|
| S1S2_smcbvs_s2b1 | `pull_s2b1_20261126T185712Z.sha256` | 6000 | 142.68 MB | `--method smcbvs` is S1 only (script: `--suite` must be 1), and the batch argument must be an integer. |
| S1S2_smcbvs_s2b2 | `pull_s2b2_20261126T222131Z.sha256` | 8400 | 200.32 MB | Same. |
| S1S2_smcbvs_s2b3 | `pull_s2b3_20261127T005648Z.sha256` | 9600 | 227.66 MB | Same. |

These 3 units are **not dry-run**, and no gates were checked for them by hand. They total **570.7 MB** and stay KEEP until the gate script supports smcbvs S2 (or the manager decides another route).

## 6. Expected savings (summary)

- Gate-approved, ready for `--go` on manager approval: **775.3 MB** (30 units, 112,791 files, scratch).
- Other waste, Stage 2 candidates: about **9.9 MB** (benchtest logs 9.4M + runs/S1S2_benchtest 0.5M), plus one empty dir.
- Blocked pending script change: **570.7 MB** (3 smcbvs S2 units).
- Home quota: **0 MB** relieved by this pass.

## 7. KEEP list

| # | Item | Why |
|---|---|---|
| K1 | `/home/fb31/SMC-BVS/_local/engineering/S1S2/deploy/` | Deploy tree (brief: always KEEP). |
| K2 | `S1S2/ref/` (md5 index check_bench reads) | Brief: always KEEP. |
| K3 | `S1S2/logs/` (scratch 71M; plus home) | Check tables and sacct records read by watchers and reports. |
| K4 | `envs/` on scratch (1.7G, Octave env used by every ASI job), home `envs/` (`Rlib_bench`, `octave_lock`, `octave` symlink), home `ext/` (Griffin ASI code) | Manager rule 2026-11-27. |
| K5 | `scripts/` | Brief: always KEEP. |
| K6 | `runs/S1S2/asi/`, including S2 ASI b1–b3, S1 ASI b2/b3 (not verified), and the live `s2bm_asi_b2` jobs | In flight or unverified. |
| K7 | `/scratch/fb31/SMC-BVS/tmp/S1S2/` (270M) | Live job 2958410's Rtmp and Octave dirs; dated today, not older than 3 days. |
| K8 | `runs/S1S2/smcbvs/S2_*` (the 3 blocked units, 570.7 MB) | Script cannot take them (section 5). |
| K9 | `/home/fb31/SMC-BVS/_wt/clone_e993ece2` (153M) and `_wt/VN_e993ece2_code` (362M) | Code clones, not in the brief's categories. Unknown whether they hold unpushed work. Manager decision. |
| K10 | `/home/fb31/SMC-BVS/_local/engineering/` (402M) excluding `envs/` and `deploy/` | Not inspected further. Contents unknown, so kept. |
| K11 | `runs/S1S2/_toy/` (86K) | Test outputs, not clearly waste. Kept. |

KEEP entries: **11** (listed above).

## 8. Notes on method

- All NOTS calls in the gate script run as plain `ssh nots`, not wrapped in `nice -n 19 ionice -c3`. To honour the brief, the dry runs went through a local `ssh` shim (in the scratchpad) that wraps the remote command in `nice -n 19 ionice -c3`. The gate script itself is unchanged.
- Sizing and junk scans were read-only (`du`, `find`, `stat`, `xargs stat`), one ssh at a time, with `nice`/`ionice` applied.
- Stage 2 has not been started. `EXECUTED.md` is not written.
