# X4 Prep — C1 Calibration-Control Engine & Expected X4a/X4c Manifest

## 1. C1 Engine Copy (`perf_engine_c1/`)
- **Status:** **VERIFIED PASS** — see [perf_engine_c1/VERIFY.md](/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_engine_c1/VERIFY.md) and [perf_engine_c1/README.md](/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_engine_c1/README.md).
- **Location:** `/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_engine_c1/smcbvs_core_c1` (copy of `perf_engine/smcbvs_core_export` so X4 records carry identical particle-export fields to X1).
- **Patch:** [perf_engine_c1/c1.patch](/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_engine_c1/c1.patch) — 1-line edit in `v3_calib.R:154`:
  ```r
  fired <- any(unlist(a$triggers[setdiff(names(a$triggers), "grid_unconverged")]))
  ```
  `grid_unconverged` is still computed and reported; all other 19 source files are byte-identical to `smcbvs_core_export`.
- **Owls verification (16 fits, 32 runs, 2.19 CPU-h):**
  - Group (a) — 4 non-escalated fits + 4 escalated fits with non-`grid_unconverged` tier-0 triggers (2 `E1`, 2 `E2 + grid_unconverged`): **8/8 `identical()`** to export engine (0 non-volatile diffs in `fit` or `adapter`).
  - Group (b) — 8 changed-set fits (`{grid_unconverged}` only at tier 0): **8/8 stayed at tier 0**, **8/8 preserved `grid_unconverged = TRUE`**, 8/8 identical `hpm`/`selected`/`exact`, wall time **0.390× baseline (−61.0%)**.
- **Usage with X1/X4 pilot harness:** set `SMCBVS_CORE_DIR` to the deployed `smcbvs_core_c1` directory (and use `harness_pilot_r2`, matching X1 tranches c and d in `X1/STATUS.md`).

## 2. X4a / X4c Manifest (Expected Changed-Set Share per X1 Setting)

File: [x4a_manifest.tsv](/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/experiments/X4_prep/x4a_manifest.tsv).

Computed directly from the 3,000 stored campaign RDS stage tables (`runs/S1S2/smcbvs/<setting>/rep_001..100.rds`, read-only) using the `JOINT_PLAN.md` X4 / `[A-08]` reconstruction:
- `escalated`: `extra$tier >= 1`
- `unconv0`: `max(stage_table[phase == "diag" & tier == 0, "iter"]) == budgets$ell`
- `E2_0`: `sd(last_stage_cum_log_Z_per_island_at_last_tier0_diag_iter) > 1`
- `changed` (upper bound on C1-changed fits from campaign records): `escalated & unconv0 & !E2_0`

Cross-check against `designer_A/out/tier0_triggers.tsv`: **0 mismatches** across all 30 X1 settings (3,000 fits).

### Summary by Tranche (reps 141–160, 20 fresh fits per setting)

| Tranche | X4 role | Settings | X1 fits | Campaign changed | Share changed | Expected X1 changed fits | Upper-bound core-h (at baseline time) | Upper-bound billed CPU-h (2×) |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| **a** | X4a (stop-rule slice first) | 10 | 200 | 240 / 1,000 | 24.0% | 48.0 | 17.51 | 35.03 |
| **b** | X4a | 6 | 120 | 57 / 600 | 9.5% | 11.4 | 6.19 | 12.38 |
| **c** | X4a | 12 | 240 | 564 / 1,200 | 47.0% | 112.8 | 30.85 | 61.69 |
| **a–c total (X4a)** | **X4a** | **28** | **560** | **861 / 2,800** | **30.75%** | **172.2** | **54.55** | **109.10** |
| **d** | **X4c (low-signal guard)** | **2** | **40** | **142 / 200** | **71.0%** | **28.4** | **4.11** | **8.21** |

Matches `JOINT_PLAN.md` §3 ("X4a: expected ~171 of 560, at most 55 core-h / 110 billed; X4c: expected 28 of 40, at most 4 core-h / 8 billed"). Actual C1 runtime on changed fits is expected to be ~40–50% of the upper bound (0.39× observed in Owls verification).

### Per-Setting Breakdown (`x4a_manifest.tsv`)

| Tranche | Setting | n | ν / SNR | Camp. esc. | Camp. `E2_0` | Camp. changed (/100) | Share changed | Exp. X1 changed (/20) | Upper core-h | Upper billed |
|---|---|---:|---|---:|---:|---:|---:|---:|---:|---:|
| a | `S2_010` | 50 | ν=6.00 | 60 | 14 | 46 | 0.46 | 9.2 | 3.834 | 7.668 |
| a | `S2_020` | 50 | ν=6.00 | 66 | 22 | 44 | 0.44 | 8.8 | 3.523 | 7.046 |
| a | `S2_030` | 50 | ν=6.00 | 53 | 16 | 37 | 0.37 | 7.4 | 3.288 | 6.575 |
| a | `S2_040` | 50 | ν=6.00 | 58 | 14 | 44 | 0.44 | 8.8 | 3.311 | 6.622 |
| a | `S2_050` | 50 | ν=6.00 | 36 | 0 | 36 | 0.36 | 7.2 | 2.254 | 4.508 |
| a | `S2_060` | 50 | ν=6.00 | 24 | 0 | 24 | 0.24 | 4.8 | 1.108 | 2.215 |
| a | `S1_03` | 500 | SNR=2 | 2 | 0 | 2 | 0.02 | 0.4 | 0.060 | 0.120 |
| a | `S1_04` | 500 | SNR=3 | 1 | 0 | 1 | 0.01 | 0.2 | 0.034 | 0.068 |
| a | `S1_11` | 1000 | SNR=2 | 1 | 0 | 1 | 0.01 | 0.2 | 0.031 | 0.063 |
| a | `S1_12` | 1000 | SNR=3 | 5 | 0 | 5 | 0.05 | 1.0 | 0.071 | 0.142 |
| b | `S2_070` | 100 | ν=6.00 | 62 | 47 | 13 | 0.13 | 2.6 | 1.011 | 2.022 |
| b | `S2_080` | 100 | ν=6.00 | 66 | 48 | 16 | 0.16 | 3.2 | 1.834 | 3.667 |
| b | `S2_090` | 100 | ν=6.00 | 59 | 48 | 11 | 0.11 | 2.2 | 1.817 | 3.634 |
| b | `S2_100` | 100 | ν=6.00 | 57 | 43 | 12 | 0.12 | 2.4 | 1.163 | 2.326 |
| b | `S2_110` | 100 | ν=6.00 | 0 | 0 | 0 | 0.00 | 0.0 | 0.000 | 0.000 |
| b | `S2_120` | 100 | ν=6.00 | 5 | 0 | 5 | 0.05 | 1.0 | 0.365 | 0.730 |
| c | `S2_009` | 50 | ν=3.52 | 68 | 4 | 64 | 0.64 | 12.8 | 3.185 | 6.370 |
| c | `S2_019` | 50 | ν=3.52 | 76 | 1 | 75 | 0.75 | 15.0 | 3.696 | 7.392 |
| c | `S2_029` | 50 | ν=3.52 | 71 | 4 | 67 | 0.67 | 13.4 | 4.065 | 8.131 |
| c | `S2_039` | 50 | ν=3.52 | 72 | 2 | 70 | 0.70 | 14.0 | 3.267 | 6.534 |
| c | `S2_049` | 50 | ν=3.52 | 43 | 0 | 43 | 0.43 | 8.6 | 2.311 | 4.622 |
| c | `S2_059` | 50 | ν=3.52 | 36 | 0 | 36 | 0.36 | 7.2 | 1.749 | 3.498 |
| c | `S2_069` | 100 | ν=3.52 | 50 | 7 | 43 | 0.43 | 8.6 | 2.693 | 5.386 |
| c | `S2_079` | 100 | ν=3.52 | 48 | 5 | 43 | 0.43 | 8.6 | 2.318 | 4.636 |
| c | `S2_089` | 100 | ν=3.52 | 68 | 5 | 62 | 0.62 | 12.4 | 4.272 | 8.544 |
| c | `S2_099` | 100 | ν=3.52 | 60 | 11 | 49 | 0.49 | 9.8 | 2.582 | 5.165 |
| c | `S2_109` | 100 | ν=3.52 | 5 | 0 | 5 | 0.05 | 1.0 | 0.309 | 0.618 |
| c | `S2_119` | 100 | ν=3.52 | 7 | 0 | 7 | 0.07 | 1.4 | 0.398 | 0.797 |
| d | `S2_006` | 50 | ν=0.71 | 76 | 0 | 76 | 0.76 | 15.2 | 1.868 | 3.736 |
| d | `S2_056` | 50 | ν=0.71 | 66 | 0 | 66 | 0.66 | 13.2 | 2.238 | 4.476 |

### Building the Real X4 Task Lists Once X1 Records Land
Because `perf_engine/harness_pilot` (and `harness_pilot_r2`) now records `extra$triggers_by_tier` in every X1 `.rds` (`X1/STATUS.md` §1), the actual X4a (tranches a–c) and X4c (tranche d) task lists can be extracted **exactly** from the pulled X1 records as:
```r
tr0 <- rec$extra$triggers_by_tier[[1]]
is_changed <- isTRUE(rec$extra$tier >= 1) && setequal(names(tr0)[unlist(tr0)], "grid_unconverged")
```
(Fallback if `triggers_by_tier` were absent: the same stage-table reconstruction `escalated & unconv0 & !E2_0` used above.) Per `JOINT_PLAN.md` §3, run the changed fits of **tranche a** first and check stop-rule criteria 1, 2, and 5 before launching tranches b–c.
