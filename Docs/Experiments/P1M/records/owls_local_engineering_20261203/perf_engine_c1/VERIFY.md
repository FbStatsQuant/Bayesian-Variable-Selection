**VERDICT: PASS** — C1 engine copy (`perf_engine_c1/smcbvs_core_c1`) is verified and ready for X4 deployment on NOTS.

# VERIFY — C1 calibration-control copy of SMC-BVS v3.1.1 export engine (Owls, R 4.6.0, GCC 11.5.0, 2026-11-27)

## Summary checks

| # | Check | Result |
|---|---|---|
| 1 | Base source = `perf_engine/smcbvs_core_export` (particle-export copy, so X4 records carry identical fields to X1) | PASS |
| 2 | sha256 of every source file recorded (`verify/sha256_export_core.txt`, `verify/sha256_c1_core.txt`); **only 1 file differs** (`v3_calib.R`: `5c85c773...` → `442c0a04...`); 19/20 files byte-identical | PASS |
| 3 | Patch `c1.patch` = sources only, 12 lines (`v3_calib.R:154` only), applies cleanly with `patch -p1` to a fresh copy of `smcbvs_core_export` and reproduces `smcbvs_core_c1` byte-for-byte | PASS |
| 4 | Build of `smcbvs_core_c1` (`./build.sh`, pinned `cpp/Makevars.v3`, fresh `.cpp_cache/d05ce47c9fcdf58c/`) | PASS (14.8 s) |
| 5 | **Group (a) — non-escalated (4 fits) + escalated with non-`grid_unconverged` tier-0 trigger (4 fits: 2 `E1`, 2 `E2 + grid_unconverged`):** complete `v3_fit` object and pilot-adapter output `identical()` to `smcbvs_core_export` excluding volatile timing/resource/path fields | **PASS: 8/8, 0 non-identical scientific fields** |
| 6 | **Group (b) — changed set (8 fits with tier-0 trigger `{grid_unconverged}` only):** C1 does **not** escalate (`tier = 0`, `escalated = FALSE`) and still computes/reports `grid_unconverged = TRUE` | **PASS: 8/8 tier = 0, 8/8 `grid_unconverged = TRUE`** |
| 7 | Group (b) accuracy & wall time vs export baseline: `hpm` 8/8 identical, `selected` (MPM) 8/8 identical, `exact` 8/8 identical, `max|ΔPIP| ≤ 2.6e-3`; total wall time 1,847.3 s → 721.2 s (**0.390×**, **61.0% saving**) | PASS |
| 8 | Frozen engine (`ext/smcbvs_core@7100bb3b`) and export copy (`perf_engine/smcbvs_core_export`) unmodified after all runs (sha256 re-check) | PASS |

## Group (a): Identical-path verification (8 fits)

Every fit was run on Owls with regenerated campaign data (`gen_data`, `method_seed_of(data_seed, "smcbvs")`) through `perf_engine/harness_pilot/smc/fit_smcbvs.R` (`fit_smcbvs_inner` with `keep` hook), once with `SMCBVS_CORE_DIR = perf_engine/smcbvs_core_export` and once with `SMCBVS_CORE_DIR = perf_engine_c1/smcbvs_core_c1`.

| Subgroup | Setting | Rep | Tier-0 triggers (export = C1) | Export tier | C1 tier | Non-vol diffs (`fit`) | Non-vol diffs (`adapter`) | `identical()` (excl. volatile) | Export wall (s) | C1 wall (s) |
|---|---|---:|---|---:|---:|---:|---:|---|---:|---:|
| `a_nonesc` | `S1_03` | 42 | *(none)* | 0 | 0 | 0 | 0 | **TRUE** | 92.69 | 93.83 |
| `a_nonesc` | `S1_04` | 27 | *(none)* | 0 | 0 | 0 | 0 | **TRUE** | 81.76 | 85.08 |
| `a_nonesc` | `S2_020` | 68 | *(none)* | 0 | 0 | 0 | 0 | **TRUE** | 30.04 | 30.19 |
| `a_nonesc` | `S2_079` | 5 | *(none)* | 0 | 0 | 0 | 0 | **TRUE** | 29.75 | 30.45 |
| `a_esc_other` | `S2_100` | 23 | `E1` | 1 | 1 | 0 | 0 | **TRUE** | 278.41 | 279.33 |
| `a_esc_other` | `S2_080` | 80 | `E1` | 1 | 1 | 0 | 0 | **TRUE** | 518.67 | 513.80 |
| `a_esc_other` | `S2_030` | 5 | `E2,grid_unconverged` | 1 | 1 | 0 | 0 | **TRUE** | 875.68 | 895.29 |
| `a_esc_other` | `S2_020` | 42 | `E2,grid_unconverged` | 1 | 1 | 0 | 0 | **TRUE** | 740.33 | 730.42 |

`S2_030/5` and `S2_020/42` directly verify that when `grid_unconverged` co-occurs with another tier-0 trigger (`E2`), `fired <- any(unlist(a$triggers[setdiff(names(a$triggers), "grid_unconverged")]))` still escalates to tier 1 and reproduces the export engine identically.

**Volatile paths excluded** (same filter as `perf_engine/VERIFY.md`: `seconds|timings|peak_memory_kb|runtime_sec|total_sec|core_dir|wall_sec`): 27 timing/resource path patterns recorded in [volatile_paths_seen.txt](/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_engine_c1/verify/volatile_paths_seen.txt). Zero non-volatile paths differ in any of the 8 fits (no STOP condition).

## Group (b): Changed-set verification (8 fits)

Picked from campaign records' stage tables (`tier == 1`, tier-0 `unconv0 == TRUE`, tier-0 `E2_0 == FALSE`) across S1 `p=500`, S2 `n=50`/`100` (`ν = 3.52, 6`), and S2 low-signal (`S2_006`, `ν = 0.71`). Confirmed via the export run's `triggers_by_tier[[1]]` that all 8 had tier-0 trigger set `{grid_unconverged}` only.

| Setting | Rep | Export tier → C1 tier | C1 `grid_unconverged` | `hpm` (export / C1) | `selected` (export / C1) | `exact` HPM / MPM / list-MPM (export → C1) | `max|ΔPIP|` | Raw gap (export → C1, nats) | Export wall (s) | C1 wall (s) | C1 / Export |
|---|---:|---|---|---:|---:|---|---:|---|---:|---:|---:|
| `S1_01` | 80 | 1 → **0** | **TRUE** | `∅` / `∅` (same) | `∅` / `∅` (same) | F/F/F → F/F/F | 3.55e-4 | -0.0021 → -0.0034 | 100.28 | 35.77 | **0.357** |
| `S1_02` | 77 | 1 → **0** | **TRUE** | `{10}` / `{10}` (same) | `{10}` / `{10}` (same) | F/F/F → F/F/F | 2.57e-3 | -0.0081 → -0.0084 | 100.94 | 47.58 | **0.471** |
| `S1_12` | 81 | 1 → **0** | **TRUE** | `S0` / `S0` (same) | `S0` / `S0` (same) | T/T/T → T/T/T | 2.03e-5 | -0.0325 → -0.0301 | 373.63 | 172.43 | **0.461** |
| `S2_019` | 44 | 1 → **0** | **TRUE** | `∅` / `∅` (same) | `∅` / `∅` (same) | F/F/F → F/F/F | 3.45e-4 | -0.0199 → -0.0228 | 218.16 | 76.60 | **0.351** |
| `S2_010` | 75 | 1 → **0** | **TRUE** | `∅` / `∅` (same) | `∅` / `∅` (same) | F/F/F → F/F/F | 5.53e-4 | -0.0323 → -0.0263 | 314.69 | 104.96 | **0.334** |
| `S2_099` | 24 | 1 → **0** | **TRUE** | `∅` / `∅` (same) | `∅` / `∅` (same) | F/F/F → F/F/F | 4.00e-4 | -0.0133 → -0.0097 | 226.99 | 88.82 | **0.391** |
| `S2_070` | 29 | 1 → **0** | **TRUE** | `∅` / `∅` (same) | `∅` / `∅` (same) | F/F/F → F/F/F | 1.53e-3 | +0.1500 → +0.1317 | 326.36 | 115.03 | **0.352** |
| `S2_006` | 58 | 1 → **0** | **TRUE** | `∅` / `∅` (same) | `∅` / `∅` (same) | F/F/F → F/F/F | 2.96e-4 | -0.0190 → -0.0194 | 186.24 | 80.01 | **0.430** |
| **Total (8 fits)** | | **8/8 tier 0** | **8/8 TRUE** | **8/8 identical** | **8/8 identical** | **8/8 identical** | **max 2.57e-3** | | **1,847.29** | **721.20** | **0.390 (−61.0%)** |

## Files & Compute
- Files: [c1.patch](/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_engine_c1/c1.patch), [build.sh](/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_engine_c1/build.sh), [mkpatch.sh](/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_engine_c1/mkpatch.sh), [README.md](/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_engine_c1/README.md), [verify/verify.tsv](/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_engine_c1/verify/verify.tsv), [verify/cases.tsv](/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_engine_c1/verify/cases.tsv), [verify/driver.R](/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_engine_c1/verify/driver.R), [verify/compare.R](/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_engine_c1/verify/compare.R), [verify/run_all.sh](/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_engine_c1/verify/run_all.sh), [verify/sha256_export_core.txt](/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_engine_c1/verify/sha256_export_core.txt), [verify/sha256_c1_core.txt](/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_engine_c1/verify/sha256_c1_core.txt).
- CPU used on Owls: 32 fit runs = **2.188 CPU-h** (7,859.5 s user + 18.4 s sys; wall ~19 min at ≤ 8 processes, `nice -n 19`, single-thread BLAS) + ~0.01 CPU-h build/manifest ≈ **2.20 CPU-h** (within the 4 CPU-h cap).
