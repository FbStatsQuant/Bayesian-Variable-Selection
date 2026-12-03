# perf_engine -- SMC-BVS v3.1.1 with an OUTPUT-ONLY particle export (SMC-PERF / TH-CHECKS)

Everything lives under `_local/engineering/perf_engine/`. The frozen engine (`ext/smcbvs_core@7100bb3b`, `BVS-wt/P1M/Scripts/SMC_BVS/core`, NOTS) was not touched
(its source sha256 list `verify/sha256_original_core.txt` was re-checked after all runs: unchanged; its `.cpp_cache` still has only the original key 9413042ffd4db2b7).

## Contents
- `smcbvs_core_export/` -- `cp -a` of the deployed v3.1.1 copy, then patched (3 files). Its stale compiled cache was removed before the patch.
- `particle_export.patch` -- `diff -ruN` original vs copy, sources only (122 lines; `a/` = original, `b/` = copy; `cd <copy of original>; patch -p1 < particle_export.patch`; round trip checked). `mkpatch.sh` regenerates it.
- `build.sh` -- build command (below). `verify/` -- driver, cases, per-fit tables, logs, stored fits. `harness_pilot/` -- pilot copy of the S1/S2 harness. `VERIFY.md` -- PASS/FAIL per check.

## Source identity (step 1)
The original `ext/smcbvs_core@7100bb3b` source (all 19 files outside `.cpp_cache`) is byte-identical to `git archive method-v3.1.1-listpip Scripts/SMC_BVS/core` (checked with `diff -r`; no differences).
Only the compiled cache `.cpp_cache/` is extra, and it is not source. `source_manifest.json` and `README.md` of the core are unchanged, so the manifest hashes of `v3_core.cpp`, `v3_engine.h`, `v3_run.R` are now stale for the copy (it is a manifest of the frozen sources).

## What was changed (3 files)
1. `cpp/v3_engine.h`: `IslandResult` gets `max_size_visited`, `final_max_size`, `final_models`, `final_counts`. `Engine` gets two members `int max_sz`, `bool export_final`.
   - `max_sz = 0` at the start of `run_island_s`; `if (size > max_sz) max_sz = size` after each initial draw, and after an ACCEPTED state change in `step_gibbs` (the only place where a Gibbs move changes |S|) and `step_indep` (independence proposal). Uniform swap and neighbour swap keep |S| fixed; resampling only copies existing particles. So `max_size_visited` = largest |S| any particle held at any time (init, bridge, burn-in, measured).
   - at the very end of `run_island_s` (after `res.logZ = logZ`, after all accumulators): if `export_final`, one read-only pass over the final population `P` builds unique models (by Zobrist hash + exact vector compare, first-occurrence order) with multiplicities and `final_max_size`.
2. `cpp/v3_core.cpp` (final run only): `E.export_final = true;` and, if `status == "completed"`, an extra list element `particle_export` appended to the returned list (after all existing elements; models mapped to original column indices, sorted). Calibration pilot/diagnostic islands never export; no existing list is touched.
3. `v3_run.R` `v3_assemble_final`: on a completed run, adds `final_models` (per island: `models` = list of sorted original-index vectors, `counts`, `final_max_size`) and `max_size_visited` (integer per island).

Particle weights: after the last bridge stage the population is multinomially resampled (equal weights) and the burn-in and measured rounds are MCMC moves that keep weights equal, so the final population is equally weighted; no log weights exist or are exported (multiplicities are the weights).
Interpretation: `final_models[[r]]` is the population after the last measured round of island r (r = 1..4), N particles, `sum(counts) == N`.

## Why this cannot change the algorithm
- No random number is drawn, no loop is reordered, no existing accumulator is read-modified: the new code only reads `P[i].S`/`P[i].h` after all sampling of the island is finished, or compares/assigns a plain `int` after a state change that has already happened (never in a branch condition of the algorithm).
- The export is not an input to anything: it is appended to the output list/fit after all existing fields (the existing fields keep their order).
- It is checked empirically in `VERIFY.md`: 30 fits (6 escalated) with `identical()` on the complete fit object and on the adapter output, original vs patched, same seeds, same machine/R/compiler.

## Build command
```
cd /home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_engine
./build.sh      # = nice -n 19 Rscript -e 'Sys.setenv(V3_CORE_DIR=d); source(file.path(d,"v3.R"))' with d = smcbvs_core_export
```
`v3.R` compiles with `Rcpp::sourceCpp` and the pinned `cpp/Makevars.v3` (`-O2 -fno-math-errno -ffp-contract=off -march=x86-64-v2`) into `smcbvs_core_export/.cpp_cache/<key>/` (key d05ce47c9fcdf58c for the patched sources; ~18 s). Owls: R 4.6.0, GCC 11.5.0.
Use: `Sys.setenv(SMCBVS_CORE_DIR = ".../smcbvs_core_export")` before sourcing the adapter, or `source(".../smcbvs_core_export/v3.R")`.

## sha256 of every file of the copy (`verify/sha256_export_core.txt`; originals in `verify/sha256_original_core.txt`)
```
    61984bf960fd53481d14bb35182910eef72b54ab243759fcc84fe1f075c12894  ./cpp/Makevars.v3
    ca8aeb341b6031fe9f3e80f49697efb2d8a1a1ed79fdc6023c0bc5df1ed7abc0  ./cpp/v3_blocks.h
    e9ad470bfe82548bdcdef11c57ec4bbff48401ba57d82468ca294c41c4ec2c7e  ./cpp/v3_calib.h
    4c8e79df9b8ef0db500ce79cd37197cab864249bb96853d1079ffd1fc4523ed4  ./cpp/v3_core.cpp
    e08988ae0b43cb2fd8d5ececfe1661931fbbda199c7f5b22408a074cda49f039  ./cpp/v3_engine.h
    1f83b80e2203a102b175713a3d1c4834da298997b3a1e187a4d7376e138d4f27  ./cpp/v3_holder.h
    129ee8aebc3796b96a8f4185de8f9566e7ebfed3be261f5d85880b4cee1ece98  ./cpp/v3_ledger.h
    94ae5abfddcd0c0b9073061be9742b1b1d29cc92aa44c31c9c290ed5e0f2f75c  ./cpp/v3_runtime.h
    41173ac1460e180e7a30da98260e1e338efb4a685a5052a6cd815aa7cbe26df7  ./cpp/v3_score.h
    e9b3817ea3160e789d11871d89a7e2eea989b0b8ff07c44cc3ee5b90c8dcfe2f  ./cpp/v3_start.h
    1841122ef2ad6d963b1e0f1d622e1bc154f23fd9e5d347e2b7e02890334d2e15  ./cpp/v3_util.h
    40a0b191aeb6e3d7a8f300a774bf18872eded1d4369e8fdc9991956ac1299010  ./README.md
    addfae035781bbfbf503d1b2fbd8f4d9fc5d92795276a83f28777fdb51b7de2b  ./source_manifest.json
    5c85c773b58f69b28eab04e7eb0a46560c59870695b03dc21a642bed7dda3ef3  ./v3_calib.R
    18e29edea8d0df176a878d0f28a8662a50c80bfb4e567fb7a4bfde9648ff8ec8  ./v3_exact.R
    7068890ed9cf9ee6fae3e5488e52d7e48d0adbf4cd11add4ffb4b4410c3221f2  ./v3_fit.R
    758d97e0f02c01e6b4f6ca824805ee1e9fda55a8214f668d8947b9e1a0e929be  ./v3_preprocess.R
    951ffb3476c38e24de8b532827e83590a40d02fe0d0525beb1d025fb33b4eaed  ./v3.R
    9aeaf5823ffe917226a30a0656dd5e1ea4bc3b9e64c425e91c063ba5df637ad5  ./v3_run.R
    1f8425e77f59c73eca9e67d6294ca3a0d52828d3f079420bf916eab55396215a  ./v3_setup.R
```
Changed vs original: `cpp/v3_core.cpp` (aa3b11f0.. -> 4c8e79df..), `cpp/v3_engine.h` (ff00892a.. -> e08988ae..), `v3_run.R` (ac8b8b57.. -> 9aeaf582..). The other 16 files are byte-identical.

## harness_pilot/
Copy of `Experiments/S1S2/harness/{run_one,generate,methods,diagnostics}.R`, `smc/fit_smcbvs.R`, `specs/settings.tsv` (layout kept so `BASE` resolves). `pilot_harness.diff` is the complete diff vs the tracked originals:
(i) `SMCBVS_CORE_DIR` default = `smcbvs_core_export` (env var still overrides); (ii) the adapter's `extra` also holds `pip_r` (p x 4), `final_models`, `max_size_visited` (so they are in the rds, not in the json); (iii) json/rds otherwise unchanged;
plus one SAFETY change: the default `--out` is `harness_pilot/runs` (not the campaign `runs/S1S2`), so a pilot cannot overwrite campaign records. Run: `nice -n 19 Rscript harness_pilot/harness/run_one.R --method smcbvs --setting S2_081 --rep 93`.
