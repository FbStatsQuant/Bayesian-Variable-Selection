# VERIFY -- particle-export patch of the v3.1.1 engine (Owls, R 4.6.0, GCC 11.5.0, 2026-11-27)

| # | Check | Result |
|---|---|---|
| 1 | Source of `ext/smcbvs_core@7100bb3b` == `git archive method-v3.1.1-listpip Scripts/SMC_BVS/core` (outside `.cpp_cache`) | PASS (`diff -r`: no differences) |
| 2 | sha256 of every source file of original and copy recorded; only 3 files differ (v3_core.cpp, v3_engine.h, v3_run.R) | PASS (`verify/sha256_*.txt`) |
| 3 | Patch = sources only, 122 lines, applies with `patch -p1` to a fresh original and reproduces the copy | PASS |
| 4 | Frozen engine unmodified after all runs (sha256 re-check; its `.cpp_cache` untouched; no git changes) | PASS |
| 5 | Build of the copy | PASS (18 s) |
| 6 | Complete fit object `identical()` original vs patched (the 2 new fields dropped), 30 fits, 6 escalated (tier 1, N = 10000: S1_01/80, S1_02/77, S1_02/92, S2_066/40, S2_082/41, S2_113/43), 4 S1 p=500 SNR>=2 (S1_03/42, S1_04/27, S1_11/47, S1_12/80), 20 S2 n=50/100 (nu 0.05..3.52, both beta types) | PASS: 30/30, **0 non-identical non-timing paths** (see note) |
| 7 | Only additions are the new fields (`final_models`, `max_size_visited`); nothing removed; order of existing fields identical | PASS 30/30 |
| 8 | Adapter output (`fit_smcbvs_inner`, the record's `extra`/`pip`/`selected`) identical except timing paths | PASS 30/30 |
| 9 | Reproduce the STORED NOTS campaign record (pip, hpm, log_Z, top_models) | **PARTIAL (platform)**: hpm 30/30 identical, selected 30/30, same model lists/sizes in top_models 30/30. pip, log_Z, top_models$F/weights are NOT bit-identical: max abs pip diff 5.6e-15, max abs log_Z diff 7.4e-13 (exactly 0 for 21/30), max abs F diff 9.1e-13. Cause: the regenerated DATA differs from NOTS's at rounding level (`data_md5` differs for 30/30: R 4.6.0 here vs R 4.5.2 on NOTS, `verify/data_md5_check.tsv`; data_seed and support match 30/30). The engine itself is deterministic given its input; original and patched agree with each other exactly. |
| 10 | new field: `sum(counts) == N` per island | PASS (30 fits x 4 islands) |
| 11 | new field: variable frequency in `final_models` vs `pip_r` | PASS (close): max gap 0.0171, median of per-fit max 0.0037, mean gap 9e-5..5.3e-4 (pip_r is a Rao-Blackwellised mean over measured rounds, so not equal) |
| 12 | new field: `max_size_visited` >= max size in the final population; `final_max_size` == max size of the listed models; models sorted, unique | PASS 30/30 |
| 13 | Pilot harness: end to end on 2 fits (S2_081/93, S2_003/100); json keys == campaign json keys, rds top-level names == campaign; `extra` gains only `pip_r`, `final_models`, `max_size_visited` (rds only); json has none of them | PASS (`harness_pilot/check_pilot.log`; values differ from the campaign only at the platform/data level of #9) |

**Note on "identical"** `identical(fit_original, fit_patched)` is FALSE on the raw objects in every pair, only because of wall-clock/resource fields (`seconds*`, `timings`, `runtime_guard` elapsed, `peak_memory_kb`, `preflight$..seconds`, `software$core_dir`; 27 distinct path patterns, `verify/volatile_paths_seen.txt`).
Control: running the ORIGINAL engine twice (3 fits, `verify/control_original_vs_original2.tsv`) gives the same 74 differing timing paths and also strict `identical() = FALSE`. After excluding paths whose name contains seconds/timings/peak_memory_kb/runtime_sec/total_sec/core_dir/wall_sec, all 30 pairs have 0 differences
(stage_table, ess, log_Z, pip, rb_round, ledger, streams, hashes, local search, flags, ... are identical). No STOP condition occurred.

Files: `verify/verify.tsv` (per-fit table: identical flags, campaign comparison, new-field sanity), `verify/cases.tsv`, `driver.R`, `compare.R`, `difftool.R`, `run_all.sh`, `logs/` (per-job logs with time), `fits/{original,patched,original2}/*.rds`.

CPU: 63 fit jobs = 1.02 CPU-h (logged user+sys; wall 3716 s over <= 14 processes) + build, 2 pilot fits, checks ~0.1 h; the first launch of the 63 jobs was killed by the session limit and re-run (unlogged, upper bound 3.7 CPU-h). Total <= ~5 CPU-h of the 10 CPU-h budget, all nice 19, 1 BLAS thread, <= 15 processes.
