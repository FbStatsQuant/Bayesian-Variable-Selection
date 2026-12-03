# START-MASS: start-law mass of the true model S₀ (lead START-MASS, 2026-12-01)

**Question (HQ, via the Eng v2 manager).** How much start-law mass π₀(S₀) does the true model get? π₀ is the block start
law each island draws its stage-0 particles from. It is computed with the real engines' own start-law code.
**Engines.** S1/S2 use v3.1.1 = ext/smcbvs_core@7100bb3b (tag method-v3.1.1-listpip). 1M uses the frozen engine
p1m-freeze-F2 = e993ece2. Neither engine was edited, and every driver lives outside them (below).
**Data.** Read-only throughout. No new fits were run. S1/S2 datasets are not stored, so they were regenerated with the
harness generator and the recorded seed and verified (§3).

`SM` = /home/fb31/Bayesian-Variable-Selection/_local/engineering/start_mass; `REC` = /home/fb31/Bayesian-Variable-Selection/_local/engineering/records/p1m_s1;
`RUNS` = /home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/smcbvs.

## 1. Table (natural logs unless marked log₁₀)

| suite | dataset | n | p | log π₀(S₀) | log₁₀ π₀(S₀) | start mode: log π₀, size, misses/adds | blocks holding S₀ (size:k_b) | log Π(S₀\|D) [source] | MPM = S₀ | N·R′·π₀(S₀) |
|---|---|---|---|---|---|---|---|---|---|---|
| 1M | SNR 3 shuffled (901-perm) | 500 | 1000000 | -23.038 | -10.01 | -1.008, |S| 10, −1 / +1 | 3 (13:3, 12:3, 13:4) | -1.385 (≤ -1.093) | yes | 4e-06 |
| 1M | SNR 2 shuffled (902) | 500 | 1000000 | -51.625 | -22.42 | -0.535, |S| 5, −5 / +0 | 5 (14:3, 12:1, 14:1, 13:2, 13:3) | -1.025 (≤ -0.770) | yes | 1.5e-18 |
| 1M | SNR 1.5 shuffled (903) | 500 | 1000000 | -41.300 | -17.94 | -1.700, |S| 4, −6 / +0 | 4 (14:3, 14:2, 13:3, 14:2) | -1.549 (≤ -1.225); raw -0.165 not used (log Ẑ < log Z_T) | yes | 4.6e-14 |
| 1M | SNR 1 shuffled (904) | 500 | 1000000 | -75.565 | -32.82 | -0.225, |S| 1, −9 / +0 | 4 (12:2, 13:3, 14:3, 13:2) | -46.716 (≤ -46.686) | no | 6.1e-29 |
| 1M | SNR 3 index order (901) | 500 | 1000000 | -1.006 | -0.44 | -1.006, |S| 10, −0 / +0 | 1 (13:10) | -1.386 (≤ -1.093) | yes | 1.5e+04 |
| S1 | S1_02 rep 1 | 500 | 500 | -35.282 | -15.32 | -0.680, |S| 2, −8 / +0 | 2 (10:6, 11:4) | -33.250 (≤ -33.242) | no | 4.8e-12 |
| S1 | S1_02 rep 2 | 500 | 500 | -27.248 | -11.83 | -0.920, |S| 3, −7 / +0 | 1 (13:10) | -27.210 (≤ -27.200) | no | 1.5e-08 |
| S1 | S1_03 rep 1 | 500 | 500 | -8.933 | -3.88 | -1.226, |S| 6, −4 / +0 | 3 (8:3, 15:2, 11:5) | -0.597 (≤ -0.543) | yes | 1.3 |
| S1 | S1_03 rep 2 | 500 | 500 | -0.676 | -0.29 | -0.676, |S| 10, −0 / +0 | 1 (11:10) | -0.560 (≤ -0.514) | yes | 5.1e+03 |
| S1 | S1_04 rep 1 | 500 | 500 | -8.485 | -3.69 | -1.410, |S| 7, −3 / +0 | 3 (12:2, 10:4, 10:4) | -0.508 (≤ -0.480) | yes | 2.1 |
| S1 | S1_04 rep 2 | 500 | 500 | -3.868 | -1.68 | -1.397, |S| 10, −1 / +1 | 2 (16:4, 13:6) | -0.725 (≤ -0.641) | yes | 2.1e+02 |
| S1 | S1_06 rep 1 | 500 | 5000 | -29.638 | -12.87 | -0.513, |S| 2, −8 / +0 | 2 (15:8, 14:2) | -20.257 (≤ -20.235) | no | 2.7e-09 |
| S1 | S1_06 rep 2 | 500 | 5000 | -44.398 | -19.28 | -0.856, |S| 3, −8 / +1 | 3 (15:4, 15:4, 14:2) | -24.938 (≤ -24.931) | no | 1e-15 |
| S1 | S1_07 rep 1 | 500 | 5000 | -9.792 | -4.25 | -0.824, |S| 9, −1 / +0 | 3 (10:3, 9:4, 10:3) | -1.456 (≤ -1.294) | yes | 1.1 |
| S1 | S1_07 rep 2 | 500 | 5000 | -13.927 | -6.05 | -0.927, |S| 7, −3 / +0 | 3 (7:4, 11:3, 13:3) | -0.736 (≤ -0.620) | yes | 0.018 |
| S2 | S2_030 rep 1 | 50 | 1000 | -18.259 | -7.93 | -0.913, |S| 1, −4 / +0 | 5 (5:1, 4:1, 7:1, 6:1, 5:1) | -4.263 (≤ -3.837) | no | 0.00012 |
| S2 | S2_030 rep 2 | 50 | 1000 | -19.388 | -8.42 | -1.279, |S| 1, −4 / +0 | 5 (7:1, 4:1, 5:1, 7:1, 6:1) | -1.188 (≤ -0.814) | yes | 3.8e-05 |
| S2 | S2_070 rep 1 | 100 | 1000 | -32.835 | -14.26 | -2.304, |S| 4, −6 / +0 | 10 (6:1, 7:1, 9:1, 8:1, 8:1, 8:1, 8:1, 7:1, 5:1, 8:1) | -2.742 (≤ -2.033) | yes | 5.5e-11 |
| S2 | S2_070 rep 2 | 100 | 1000 | -27.881 | -12.11 | -1.809, |S| 4, −6 / +0 | 10 (7:1, 7:1, 7:1, 10:1, 8:1, 10:1, 8:1, 4:1, 7:1, 8:1) | -3.749 (≤ -2.744) | no | 7.8e-09 |
| S2 | S2_089 rep 1 | 100 | 1000 | -42.261 | -18.35 | -0.837, |S| 1, −9 / +0 | 10 (7:1, 7:1, 7:1, 7:1, 7:1, 6:1, 9:1, 9:1, 8:1, 8:1) | -15.371 (≤ -15.285) | no | 4.4e-15 |
| S2 | S2_089 rep 2 | 100 | 1000 | -41.402 | -17.98 | -0.978, |S| 0, −10 / +0 | 10 (7:1, 7:1, 7:1, 7:1, 8:1, 7:1, 10:1, 8:1, 7:1, 9:1) | -13.090 (≤ -13.001) | no | 1e-14 |
| S2 | S2_090 rep 1 | 100 | 1000 | -28.619 | -12.43 | -3.292, |S| 3, −8 / +1 | 10 (7:1, 5:1, 10:1, 10:1, 7:1, 9:1, 6:1, 7:1, 7:1, 7:1) | -1.323 (≤ -1.101) | yes | 3.7e-09 |
| S2 | S2_090 rep 2 | 100 | 1000 | -40.552 | -17.61 | -0.786, |S| 0, −10 / +0 | 10 (7:1, 10:1, 9:1, 9:1, 5:1, 7:1, 10:1, 8:1, 4:1, 5:1) | ≤ -1.334 (bound; raw 2.262 is below it, not used) | yes | 2.4e-14 |
| S2 | S2_120 rep 1 | 100 | 1000 | -34.786 | -15.11 | -1.328, |S| 4, −6 / +0 | 3 (8:3, 9:4, 7:3) | -35.475 (≤ -35.332) | no | 7.8e-12 |
| S2 | S2_120 rep 2 | 100 | 1000 | -31.232 | -13.56 | -1.688, |S| 6, −5 / +1 | 2 (9:9, 9:1) | -34.057 (≤ -33.921) | no | 2.7e-10 |

**Columns and sources (every number is in the listed file):**
- **log π₀(S₀)** is the engine's own value: log ϖ(|S₀|) + Σ_b log r_b(S₀∩C_b) − log Z̄₀.
  - 1M: `Start::log_gamma0 − logZbar0` (e993ece2 src/setup/start.cpp, include/v4/setup.h) on the stored setup.bin + data.bin.
  - S1/S2: `v3_start_logmass` (= `Start::log_pi0`, v3_start.h).
  - Files:
    - 1M: `SM/nots_out/<run>.start_mass.json` → `log_pi0_S0.routeA_log_gamma0_minus_logZbar0`.
    - S1/S2: `SM/out_v3/<setting>_rep<rrr>.json` → `log_pi0_S0.v3_start_logmass`.
- **Start mode** is argmax π₀.
  - 1M: the setup's stored mode (`mode_S`, scalar lg0 in setup.bin). Its log π₀ was recomputed by route A and equals lg0 − log Z̄₀ exactly.
  - S1/S2: the engine's `start_mode(st, 1e6, tie_dp = true)`, the LS0 call.
  - "−a / +b" = true predictors missed / null predictors added. Every mode is unique (ties = 1, not truncated).
  - Files: JSON → `mode` (S, misses_truth, adds_false).
- **Blocks holding S₀** = the number of partition blocks C_b that S₀ meets. In brackets, for each block: its size and the number of truths in it (k_b). Files: JSON → `S0_blocks` (members and truths listed).
- **log Π(S₀|D).** Exact enumeration is not available for any of these datasets (p ≥ 500; the fits ran the SMC branch, `b$exact_branch` = FALSE). The fit's estimate is used instead, labelled by source:
  - **1M** (manager's rule 2026-12-01, PIHAT_CHECK.md): the occupancy value F_S0 − logZ_occ.M1, with the deterministic bound ≤ F_S0 − logZ_T. The raw π̂ (F_S0 − log Ẑ) is never used where log Ẑ < log Z_T. Source: `REC/<run>/eval.bin.json` (`selection.F_S0`, `evidence.logZ_occ.M1`, `evidence.logZ_T`, `evidence.logZ`). These values equal LADDER_RESULTS.md: e^−1.385 = 0.250, e^−1.025 = 0.359, e^−1.549 = 0.213, e^−46.716 = 5.1e−21.
  - **S1/S2**: the fit's evidence estimate logpost_S0 − log_Z, with the list bound ≤ logpost_S0 − log_Z_list. log_Z_list = log Σ_store e^F is the deterministic lower bound on log Z, the analogue of log Z_T. Where log_Z < log_Z_list (only S2_090 rep 2), only the bound is reported. Source: `RUNS/<setting>/rep_<rrr>.rds` (`diag_post$logpost_S0`, `extra$log_Z`, `extra$log_Z_list`). These values are copied into the JSON's `fit` block.
- **MPM = S₀**:
  - 1M: `eval.bin.json selection.mpm_eq_S0`.
  - S1/S2: `success` in the rds.
- **N·R′·π₀(S₀)** = the expected number of S₀ copies among the final run's stage-0 particles. Every particle's initial state is one π₀ draw (e993ece2 src/island/island_run.h:678-681; v3 v3_engine.h:285-297).
  - 1M: N = 2,500, R′ = 16 (run_manifest.json).
  - S1/S2: tier 0, N = max(2500, n, p), R′ = 4 (v3_budgets).
  - This column is derived, not a measured count.

## 2. Self-check (independent routes through the same engine code)
- **Route B** recomputes log π₀(S₀) as the probability that the engine's sampler `draw_pi0` produces S₀: P(k) × Π_b P(k_b | r) × Π_b P(code_b | k_b).
  - B1 uses the sampler's factors in log space: size_logmass, logprof, logF, logr.
  - B2 uses differences of the cumulative rows the sampler actually draws from: size_cum, cond_cum / setup::cond_row, sub_cum / setup::sub_cum_of.
  - Agreement with route A over all 25 datasets: |A − B1| ≤ 5.1e−13 and |A − B2| ≤ 4.9e−9. The largest gaps are on 1M, where B2 sums about 76k cumulative-difference factors. Files: every JSON → `log_pi0_S0` (routeB1, routeB2, B2_underflows = 0). Summary: `SM/table_rows.md` (tail).
- **Route C** (Monte Carlo through the engine's own sampler) on S1_03 rep 1: 10⁶ iid draws from `v3_start_draw` (seed 20261201, stream 200).
  - S₀ was drawn 127 times; route A predicts 132.2 (π₀ = 1.32e−4), z = −0.43.
  - The start mode {4,5,6,7,8,10} was drawn 294,090 times; route A predicts 293,511 (π₀ = 0.2935), z = +1.27. It was also the most frequent draw.
  - File: `SM/out_v3/selfcheck_mc_S1_03_rep001.json`. Command: `Rscript SM/drv_v3/selfcheck_mc_v3.R S1_03 1 1000000 <out>`.
- **Verdict:** all three routes agree.

## 3. Data identity
- **1M.** The driver read the stored NOTS scratch files `/scratch/fb31/SMC-BVS/runs/p1m_s1/<run>/{data.bin,setup.bin}`. Their engine content hashes (JSON `data_bin_hash`, `setup_bin_hash`) equal `REC/<run>/setup.bin.json` (`inputs.data.bin`, `outputs`) for all 5 runs. No setup was rerun.
- **S1/S2.** The datasets were not stored, so they were regenerated with `Experiments/S1S2/harness/generate.R` (`gen_data`, recorded data_seed).
  - The md5 of list(X, y) does **not** equal the NOTS record's data_md5. The fits ran on NOTS R 4.5.2; Owls has R 4.6.0. The md5 is known to depend on the R build: harness/md5_index.R says "an Owls smoke record, R 4.6.0, would carry a different md5 for the same data". It did not match under any Owls BLAS backend or OpenBLAS core type either.
  - Identity was established two other ways:
    - (a) For S1_03 rep 1 and S1_07 rep 1, an Owls R 4.6.0 record of the same (setting, rep) exists under `runs/S1S2/_superseded/`. Its data_md5 equals the regenerated md5 exactly (JSON `owls_r460_md5_match` = true).
    - (b) For all 20 datasets, the engine re-scored F(S₀) and F(HPM) on the regenerated data (`v3_score`). They equal the NOTS record's `logpost_S0` and `hpm_F` to ≤ 4.5e−13 (JSON `data_check`).
  - The regenerated data are therefore the recorded datasets up to last-bit rounding of y (BLAS). That changes log π₀ by far less than the reported digits.

## 4. What the table shows (facts only)
- **Same data, different column order.** The SNR 3 index-order and shuffled fits are the same dataset (truth.json seed 501901001; the shuffled copy has its columns permuted, perm.json). The posterior is the same in both (log Π = −1.386 vs −1.385). The start law is not:
  - Index order: all 10 truths sit in one block of 13. log π₀(S₀) = −1.006, and the start mode **is** S₀.
  - Shuffled: the truths split over 3 blocks (13:3, 12:3, 13:4). log π₀(S₀) = −23.04 (π₀ ≈ 1e−10), and the mode misses 913185 and adds 431503.
  - The truncated partition, and so π₀, depends on column order.
- **Shuffled 1M rungs.** log π₀(S₀) is −23 / −52 / −41 / −76 at SNR 3 / 2 / 1.5 / 1, with S₀ split over 3–5 blocks. Even so, the fits recover S₀ exactly at SNR 3, 2 and 1.5 with Π(S₀|D) ≈ 0.21–0.36, although the expected number of S₀ copies among the 40,000 stage-0 particles is ≤ 4e−6. The start modes miss 1, 5, 6 and 9 truths respectively.
- **S1, n = 500.**
  - log π₀(S₀) runs from −0.68 (S1_03 rep 2: the 10 truths in one block of 11, mode = S₀) to −44.4 (S1_06 rep 2).
  - The successes (S1_03/04/07) have log π₀(S₀) between −14 and −0.7.
  - The SNR 1 failures (S1_02, S1_06) have log π₀(S₀) between −27 and −44, and log Π(S₀|D) is also low there (−20 to −33): the failure is statistical.
- **S2.**
  - Type-1 β (S2_030/070/089/090): every truth sits in its own block (5 or 10 blocks). log π₀(S₀) is between −18 and −42, and the start mode holds 0–4 truths.
  - Type-2 β at ρ = 0.7 (S2_120): the truths are adjacent and share 2–3 blocks. log π₀(S₀) is −35 / −31, and log Π(S₀|D) is ≈ −35, so S₀ is not the posterior mode there.
  - Successes still occur at π₀ ≈ 1e−8 to 1e−18 (S2_030 rep 2, S2_070 rep 1, S2_090 reps 1–2).

## 5. Provenance
**Drivers.** These are outside the frozen engines and not committed; everything is under `SM`, which is in `_local` (gitignored).
- `SM/drv_v4/start_mass_v4.cpp` (sha256 52ba7b8e…) and `SM/drv_v4/CMakeLists.txt`.
  - Links the e993ece2 engine_v4 library `v4_bit` and calls `prep::load_data`, `setup::read_setup_bin`, `Start::log_gamma0` / `comp`, `setup::cond_row`, `setup::sub_cum_of` and `codes_of_size`.
  - Engine source: a `git archive e993ece2` export in `SM/src_e993ece2`, copied to NOTS `/home/fb31/SMC-BVS/_local/engineering/start_mass/`.
- `SM/drv_v3/start_mass_v3.cpp` (sha256 45163cb9…).
  - `#include`s the frozen v3_core.cpp **verbatim** from `SM/src_7100bb3b` (a `git archive 7100bb3b` export; `diff -r` against ext/smcbvs_core@7100bb3b = identical). It adds thin wrappers (start_mode, sampler chain).
  - Compiled with the frozen Makevars.v3 flags.
- `SM/drv_v3/start_mass_v3.R` (sha256 bcf05acf…).
  - Runs the frozen R functions v3_preprocess / v3_budgets / v3_context / v3_setup / v3_start_logmass / v3_discrepancy on that module.
- `SM/drv_v3/selfcheck_mc_v3.R` and `SM/aggregate.py` (builds `SM/table.json` and `SM/table_rows.md`).

**1M run.**
- NOTS job 3020577: commons, 8 CPUs, 96 G, 1 node, nice/ionice; GCC 14.3.0, CMake 4.0.3, host bb3u20c1.
- Script: `SM/nots_job/start_mass_1m.sbatch`. Log: `SM/nots_out/start_mass_1m_3020577.out` (305–322 s per dataset, all COMPLETED).
- Driver binary sha256: ce36c639…. Outputs were copied to `SM/nots_out/` and also remain in `/scratch/fb31/SMC-BVS/start_mass/out/`.
- The first submission, 3020474, failed on a missing /usr/bin/time before any computation. It was fixed and resubmitted.

**S1/S2 run.**
- Owls, R 4.6.0, nice 19, 2 processes at a time: `SM/run_v3_all.sh` over `SM/jobs_v3.txt`. Per-dataset logs: `SM/out_v3/*.log`.
- S1_04 rep 1 first failed on a sourceCpp cache race between the two processes. It was rerun alone and completed.
- Command per dataset: `Rscript SM/drv_v3/start_mass_v3.R <setting> <rep> SM/out_v3/<setting>_rep<rrr>.json`.

**Datasets.**
- S1 (n = 500): S1_02 / S1_03 / S1_04 (p = 500, SNR 1 / 2 / 3) and S1_06 / S1_07 (p = 5000, SNR 1 / 2), reps 1–2.
- S2: S2_030 (n 50, s 5, ρ 0.7, ν 6, type 1), S2_070 (n 100, s 10, ρ 0, ν 6), S2_089 (ρ 0.7, ν 3.52), S2_090 (ρ 0.7, ν 6), S2_120 (ρ 0.7, ν 6, type 2), reps 1–2.
- The settings span easy to hard: success rates 0–100 % in specs/results_S1_smcbvs.md and specs/results_S2_smcbvs.md.
