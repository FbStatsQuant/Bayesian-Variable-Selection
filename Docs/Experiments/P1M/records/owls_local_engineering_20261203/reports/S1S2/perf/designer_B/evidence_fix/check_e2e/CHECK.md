# check_e2e: B evidence-report candidate, first two end-to-end checks (S2_080 reps 48 and 80)

Run on Owls (R 4.6.0), `nice -n 19`, OPENBLAS/OMP/FLEXIBLAS_NUM_THREADS=1 set in the shell. No Slurm, no commits, no tracked files edited.
Frozen engine, `perf_engine/` and B's other files were not touched.

**Setup.**
- `driver.R` takes `run_one()` verbatim from `harness/run_one.R` (parsed out of the file).
- Data come from `gen_data` and the method seed from `method_seed_of(data_seed, "smcbvs")`. The seeds are identical across the variants and match the stored record.
- (i) frozen: campaign adapter `Experiments/S1S2/smc/fit_smcbvs.R`, `SMCBVS_CORE_DIR` = frozen `ext/smcbvs_core@7100bb3b`.
- (ii) candidate: B's `evidence_fix/fit_smcbvs.R`, `SMCBVS_CORE_DIR` = `work/core_copy`.
  - This is a copy of `evidence_fix/core`, so only `v3_run.R` differs from the frozen core.
  - I copied the frozen engine's existing `.cpp_cache` into it (same C++ sources and Makevars, so the same cache key). Nothing was recompiled, so the candidate runs the same binary as the frozen engine.
- Progress hooks were off (`SMCBVS_PROGRESS=0`; this only turns off stderr lines).
- Outputs are in `runs/{frozen,cand}/smcbvs/S2_080/rep_0{48,80}.{rds,json}`.
- Logs are in `logs/`.
- `compare.R` writes `comparison.tsv` (222 rows: rep, comparison, field, identical, note).

## Results (PASS/FAIL per item)

| # | Item | Result |
|---|------|--------|
| 1 | frozen (i) vs candidate (ii): **every pre-existing scientific field `identical()`**, both reps (HPM, MPM/selected, pip, pip_list, mpm_list, raw log_Z, log_Z_r, log_Z_list, log_Z_rel_m0, log_Z_lower95, hpm_F, top_models, flags incl. calibration_triggers, tier, v3_status, status, stage_table, ess, budgets, eflags, diag_post, ...) | **PASS** (150 of 150 non-excluded fields TRUE per `comparison.tsv`) |
| 1a | non-identical fields, all non-scientific | `extra$timings`, `timings_calibration`, `peak_memory_kb` (excluded counters); `extra$preflight` differs only in the measured `seconds_per_score` and `est_seconds` (every other preflight subfield identical); `extra$engine_tag` (candidate appends "+ evidence-report-v1", expected) |
| 2 | (i) vs STORED campaign record | **PASS on selection, FAIL on bitwise identity (platform).** See below. |
| 3 | `log_Z_report == max(log_Z, log_Z_list)` | **PASS**, `identical()`, both reps |
| 3a | raw gap vs archived | **PASS**: rep 48 gap = 1.25620204 (archived 1.26), rep 80 gap = 13.16288886 (archived 13.16) |
| 3b | `evidence_raw_gap == log_Z_list - log_Z`, `gap_gt1` TRUE, `log_Z_report_rel_m0`, `evidence_point_field == "log_Z_report"`, report >= log_Z_list | **PASS** both reps |
| 3c | JSON summary carries the new fields | **PASS** (`log_Z_report` equals the RDS value at rel tol 1e-14; the JSON is written with jsonlite `digits=NA`, 15-16 significant digits) |
| 4 | CPU | 1223 s of fit plus diagnostics in total, 0.34 CPU-h (one thread each). Budget 1.5 CPU-h: **PASS** |

**Projected points** (candidate):

| rep | raw log_Z | log_Z_list | reported | raw gap |
|---|---|---|---|---|
| 48 | -141.049378906 | -139.793176864 | -139.793176864 | 1.2562 |
| 80 | -147.476039196 | -134.313150340 | -134.313150340 | 13.1629 |

## Item 2: frozen (i) re-run on Owls vs the stored campaign record (platform difference, not an engine difference)
- Stored records were produced on NOTS nodes (bc12u27n3, bc11u15n2) with R 4.5.2. This re-run is on Owls with R 4.6.0.
- Discrete outputs are identical on both reps:
  - selected/MPM, hpm, top_models model strings, sizes and ranks, method_seed, tier, v3_status, flags.
- Continuous outputs are not bitwise identical:
  - log_Z, log_Z_r and log_Z_list differ by up to 2.8e-14, 5.7e-14 and 1.7e-13 respectively.
  - hpm_F differs by up to 1.4e-13 and top_models F by 3.1e-13.
  - pip differs by up to 3.2e-15 (rep 48) and 4e-16 (rep 80), and pip_list by up to 1.5e-14.
  - The `data_md5` of the regenerated (X, y) also differs from the stored one. So the regenerated data differ from NOTS at floating-point level (the AR(1) recursion and rnorm path, platform libm/R), which propagates to the ~1e-14 to 1e-13 differences above.
- The raw gaps reproduce the archived ones (1.2562 and 13.1629) to the printed digits.
- This platform difference is the same in (i) and (ii), so it does not bear on the candidate. Per README, a bitwise legacy comparison of the 269 fits needs same-platform controls. Replaying on NOTS, or paired same-build Owls controls, is required for the full tranche.

## Verdict
- **No non-identical scientific field between frozen and candidate.** The reported point is feasible and equals max(raw, list) on both fits.
- Both archived gaps are reproduced.

## Draft 5 repeat

The v2 records and repeated comparisons are in [v5](v5/check.txt). All 152 matched legacy comparisons and 18 reporting checks passed. Both projected lower limits equal the respective list sums in RDS and JSON. Four single-thread runs used 0.267 CPU-h. [Comparison rows](v5/comparison.tsv)
