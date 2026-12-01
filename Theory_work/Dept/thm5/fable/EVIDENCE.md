# THM5 F2 — Evidence table: 28 data sets (THM5-Fable, 2026-12-01)

Scope: one row per data set. Rows 1–25 are the 25 data sets of START_MASS §1 (five 1M runs, ten S1, ten S2). Rows 26–28
are R1a, R1b and R1c from `records/p1m_s1/`. No fit was run for this file. Everything is read from stored records, or
computed from regenerated data whose identity with the recorded data was checked (§9).

Labels. Every number in the tables is CHECKED-ON-DATA: it is a recorded value or a static computation on recorded
data. §8 lists the observations; each one carries its own label. Nothing here is a proof.

This file is generated: `python3 tools/evidence_md.py` fills the tables and §8.1 from `data/*.tsv` and `data/*.json`.
The text is in `tools/EVIDENCE.template.md`. Edit the template, not this file.

Notation. S₀ = true model, s₀ = |S₀|. PIP = the engine's reported inclusion probability (Rao–Blackwell, equal-weight
pooling over the R′ final islands, ENGINE_MAP §4). MPM = {j : PIP_j > 1/2}. HPM = the best-scoring model among all
scored models (ENGINE_MAP §5). F = log posterior score, so Π(S|D) = e^{F(S)}/Z. "Success" = MPM = S₀.
Engines: v3.1.1 for S1/S2 (rows 6–25), v4 `e993ece2` mode V for rows 1–5 and 26–28.

## 1. Data, design and budgets

| # | data set | engine | success (MPM = S₀) | n | p | s₀ | design | K | B | N | R′ | tier | T | L | Hm | ℓ |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | 1M SNR 3 shuffled (901-perm) | v4 mode V | yes | 500 | 1000000 | 10 | AR(1) rho=0.6, truths = first 10 generated columns, SNR 3.0; columns shuffled | 250 | 16 | 2500 | 16 | V | 34 | 9 | 4 | 20 |
| 2 | 1M SNR 2 shuffled (902) | v4 mode V | yes | 500 | 1000000 | 10 | AR(1) rho=0.6, truths = first 10 generated columns, SNR 2.0; columns shuffled | 250 | 16 | 2500 | 16 | V | 29 | 9 | 4 | 20 |
| 3 | 1M SNR 1.5 shuffled (903) | v4 mode V | yes | 500 | 1000000 | 10 | AR(1) rho=0.6, truths = first 10 generated columns, SNR 1.5; columns shuffled | 250 | 16 | 2500 | 16 | V | 29 | 9 | 4 | 20 |
| 4 | 1M SNR 1 shuffled (904) | v4 mode V | no | 500 | 1000000 | 10 | AR(1) rho=0.6, truths = first 10 generated columns, SNR 1.0; columns shuffled | 250 | 16 | 2500 | 16 | V | 6 | 9 | 4 | 20 |
| 5 | 1M SNR 3 index order (901) | v4 mode V | yes | 500 | 1000000 | 10 | AR(1) rho=0.6, truths = first 10 generated columns, SNR 3.0; index order | 250 | 16 | 2500 | 16 | V | 12 | 9 | 4 | 20 |
| 6 | S1_02 rep 1 | v3.1.1 | no | 500 | 500 | 10 | AR(1) rho=0.6; truths 1..10, SNR 1 | 250 | 16 | 2500 | 4 | 0 | 3 | 9 | 4 | 10 |
| 7 | S1_02 rep 2 | v3.1.1 | no | 500 | 500 | 10 | AR(1) rho=0.6; truths 1..10, SNR 1 | 250 | 16 | 2500 | 4 | 0 | 1 | 9 | 4 | 10 |
| 8 | S1_03 rep 1 | v3.1.1 | yes | 500 | 500 | 10 | AR(1) rho=0.6; truths 1..10, SNR 2 | 250 | 16 | 2500 | 4 | 0 | 22 | 9 | 4 | 10 |
| 9 | S1_03 rep 2 | v3.1.1 | yes | 500 | 500 | 10 | AR(1) rho=0.6; truths 1..10, SNR 2 | 250 | 16 | 2500 | 4 | 0 | 3 | 9 | 4 | 10 |
| 10 | S1_04 rep 1 | v3.1.1 | yes | 500 | 500 | 10 | AR(1) rho=0.6; truths 1..10, SNR 3 | 250 | 16 | 2500 | 4 | 0 | 26 | 9 | 4 | 10 |
| 11 | S1_04 rep 2 | v3.1.1 | yes | 500 | 500 | 10 | AR(1) rho=0.6; truths 1..10, SNR 3 | 250 | 16 | 2500 | 4 | 0 | 16 | 9 | 4 | 10 |
| 12 | S1_06 rep 1 | v3.1.1 | no | 500 | 5000 | 10 | AR(1) rho=0.6; truths 1..10, SNR 1 | 250 | 16 | 5000 | 4 | 0 | 13 | 9 | 4 | 13 |
| 13 | S1_06 rep 2 | v3.1.1 | no | 500 | 5000 | 10 | AR(1) rho=0.6; truths 1..10, SNR 1 | 250 | 16 | 5000 | 4 | 0 | 20 | 9 | 4 | 13 |
| 14 | S1_07 rep 1 | v3.1.1 | yes | 500 | 5000 | 10 | AR(1) rho=0.6; truths 1..10, SNR 2 | 250 | 16 | 5000 | 4 | 0 | 21 | 9 | 4 | 13 |
| 15 | S1_07 rep 2 | v3.1.1 | yes | 500 | 5000 | 10 | AR(1) rho=0.6; truths 1..10, SNR 2 | 250 | 16 | 5000 | 4 | 0 | 30 | 9 | 4 | 13 |
| 16 | S2_030 rep 1 | v3.1.1 | no | 50 | 1000 | 5 | AR(1) rho=0.7; beta-type 1, nu 6 | 25 | 7 | 2500 | 4 | 0 | 12 | 6 | 4 | 11 |
| 17 | S2_030 rep 2 | v3.1.1 | yes | 50 | 1000 | 5 | AR(1) rho=0.7; beta-type 1, nu 6 | 25 | 7 | 10000 | 4 | 1 (escalated) | 20 | 6 | 4 | 11 |
| 18 | S2_070 rep 1 | v3.1.1 | yes | 100 | 1000 | 10 | AR(1) rho=0; beta-type 1, nu 6 | 50 | 10 | 2500 | 4 | 0 | 25 | 7 | 4 | 11 |
| 19 | S2_070 rep 2 | v3.1.1 | no | 100 | 1000 | 10 | AR(1) rho=0; beta-type 1, nu 6 | 50 | 10 | 10000 | 4 | 1 (escalated) | 24 | 7 | 4 | 11 |
| 20 | S2_089 rep 1 | v3.1.1 | no | 100 | 1000 | 10 | AR(1) rho=0.7; beta-type 1, nu 3.52 | 50 | 10 | 10000 | 4 | 1 (escalated) | 5 | 7 | 4 | 11 |
| 21 | S2_089 rep 2 | v3.1.1 | no | 100 | 1000 | 10 | AR(1) rho=0.7; beta-type 1, nu 3.52 | 50 | 10 | 10000 | 4 | 1 (escalated) | 5 | 7 | 4 | 11 |
| 22 | S2_090 rep 1 | v3.1.1 | yes | 100 | 1000 | 10 | AR(1) rho=0.7; beta-type 1, nu 6 | 50 | 10 | 2500 | 4 | 0 | 26 | 7 | 4 | 11 |
| 23 | S2_090 rep 2 | v3.1.1 | yes | 100 | 1000 | 10 | AR(1) rho=0.7; beta-type 1, nu 6 | 50 | 10 | 10000 | 4 | 1 (escalated) | 25 | 7 | 4 | 11 |
| 24 | S2_120 rep 1 | v3.1.1 | no | 100 | 1000 | 10 | AR(1) rho=0.7; beta-type 2, nu 6 | 50 | 10 | 2500 | 4 | 0 | 16 | 7 | 4 | 11 |
| 25 | S2_120 rep 2 | v3.1.1 | no | 100 | 1000 | 10 | AR(1) rho=0.7; beta-type 2, nu 6 | 50 | 10 | 2500 | 4 | 0 | 14 | 7 | 4 | 11 |
| 26 | R1a p=5000 (S1_07 rep 1 data) | v4 mode V | yes | 500 | 5000 | 10 | AR(1) rho=0.6, truths = first 10 generated columns, SNR 2.0; index order | 250 | 16 | 2500 | 16 | V | 12 | 9 | 4 | 13 |
| 27 | R1b p=1e5 index order (907) | v4 mode V | yes | 500 | 100000 | 10 | AR(1) rho=0.6, truths = first 10 generated columns, SNR 2.0; index order | 250 | 16 | 2500 | 16 | V | 7 | 9 | 4 | 17 |
| 28 | R1c p=1e5 shuffled (907) | v4 mode V | yes | 500 | 100000 | 10 | AR(1) rho=0.6, truths = first 10 generated columns, SNR 2.0; columns shuffled | 250 | 16 | 2500 | 16 | V | 24 | 9 | 4 | 17 |

Sources.
- Rows 6–25: `runs/S1S2/smcbvs/<setting>/rep_<rrr>.rds`. `success`, `n`, `p`, `support` (S₀); `extra$budgets` (K, B, L,
  ℓ); `extra$N_particles` (N); `extra$islands` (R′); `extra$tier`, `extra$escalated`; T = the last stage of the final
  bridge in `extra$stage_table` (the same for all islands of a fit). Hm = 4 is the engine constant (ENGINE_MAP §6), not a
  stored field. Design: `settings.tsv` of the harness (origin/exp/P1M, `Experiments/S1S2/specs/settings.tsv`).
- Rows 1–5, 26–28: `records/p1m_s1/<run>/`. `truth.json` (S₀, `generator_info`: ρ, SNR, permutation); `calib.bin.json`
  (K, B, tier ℓ); `island_<r>.bin.json` (N, T, L, Hm); number of island files (R′); `eval.bin.json` (`selection.mpm_eq_S0`).
- Designs. S1 and rows 1–5, 26–28: the simulation of Griffin, Łatuszyński and Steel (2021), rows of X i.i.d. N(0, Σ)
  with Σ_jk = 0.6^|j−k|, truths in the first 10 generated columns, β = SNR·√(log p / n)·(2, −3, 2, 2, −3, 3, −2, 3, −2, 3),
  σ² = 1. S2: the simulation of Hastie, Tibshirani and Tibshirani (2020), Σ_jk = ρ^|j−k|, s nonzero coefficients equal
  to 1, equally spaced (beta-type 1) or the first s (beta-type 2), σ² = β′Σβ/ν. References in CITATIONS.md (C7, C8).
- "Shuffled" = the same data with the columns permuted (seed 20261130, `perm.json`). Rows 1 and 5 are the same data
  set in two column orders; so are rows 27 and 28. Row 26 is the data of row 14 fitted with v4.
- **Generating design of rows 1–5 and 26–28 (CHECKED-ON-DATA).** The rows of X are drawn from the AR(1) design with
  ρ = 0.6 (`truth.json`: `generator_info.rho_generating = 0.6`), with the truths in the first 10 generated columns.
  In the "shuffled" rows the columns are then permuted. A shuffled data set is therefore an AR(1) design in a
  permuted column order. It is **not** an independent design. The table states the generating design.
- The top-level fields `design: "IND"` and `rho: 0.0` in `truth.json` of these records are a label error. The Lead
  verified it on 2026-12-01 and passed it to the Manager for Engineering. Nothing in this file uses those two fields.

## 2. Posterior mass at S₀, PIPs, MPM and HPM

| # | data set | log π₀(S₀) | log Π(S₀\|D) estimate | log Π(S₀\|D) upper bound | min true PIP | max null PIP | MPM vs S₀ (missed / added) | HPM vs S₀ (missed / added) | F(HPM) − F(S₀) |
|---|---|---|---|---|---|---|---|---|---|
| 1 | SNR 3 shuffled (901-perm) | -23.038 | -1.385 | -1.093 | 1.000 | 0.222 | −0 / +0 | −0 / +0 | 0 |
| 2 | SNR 2 shuffled (902) | -51.625 | -1.025 | -0.770 | 1.000 | 0.026 | −0 / +0 | −0 / +0 | 2.3e-13 |
| 3 | SNR 1.5 shuffled (903) | -41.300 | -1.549 | -1.225 | 0.997 | 0.197 | −0 / +0 | −0 / +0 | 0 |
| 4 | SNR 1 shuffled (904) | -75.565 | -46.716 | -46.686 | 1.2e-07 | 0.006 | −9 / +0 | −9 / +0 | 46.36 |
| 5 | SNR 3 index order (901) | -1.006 | -1.386 | -1.093 | 1.000 | 0.221 | −0 / +0 | −0 / +0 | 0 |
| 6 | S1_02 rep 1 | -35.282 | -33.250 | -33.242 | 2.1e-04 | 0.008 | −9 / +0 | −9 / +0 | 32.68 |
| 7 | S1_02 rep 2 | -27.248 | -27.210 | -27.200 | 3.9e-04 | 0.005 | −7 / +0 | −7 / +0 | 26.33 |
| 8 | S1_03 rep 1 | -8.933 | -0.597 | -0.543 | 1.000 | 0.040 | −0 / +0 | −0 / +0 | 0 |
| 9 | S1_03 rep 2 | -0.676 | -0.560 | -0.514 | 0.976 | 0.021 | −0 / +0 | −0 / +0 | 0 |
| 10 | S1_04 rep 1 | -8.485 | -0.508 | -0.480 | 1.000 | 0.049 | −0 / +0 | −0 / +0 | 0 |
| 11 | S1_04 rep 2 | -3.868 | -0.725 | -0.641 | 1.000 | 0.095 | −0 / +0 | −0 / +0 | 0 |
| 12 | S1_06 rep 1 | -29.638 | -20.257 | -20.235 | 6.7e-05 | 0.051 | −8 / +0 | −8 / +0 | 19.66 |
| 13 | S1_06 rep 2 | -44.398 | -24.938 | -24.931 | 5.1e-05 | 0.022 | −9 / +0 | −9 / +0 | 24.60 |
| 14 | S1_07 rep 1 | -9.792 | -1.456 | -1.294 | 1.000 | 0.301 | −0 / +0 | −0 / +0 | 0 |
| 15 | S1_07 rep 2 | -13.927 | -0.736 | -0.620 | 1.000 | 0.034 | −0 / +0 | −0 / +0 | 0 |
| 16 | S2_030 rep 1 | -18.259 | -4.263 | -3.837 | 0.189 | 0.452 | −4 / +0 | −4 / +0 | 1.78 |
| 17 | S2_030 rep 2 | -19.388 | -1.188 | -0.814 | 0.999 | 0.065 | −0 / +0 | −0 / +0 | 0 |
| 18 | S2_070 rep 1 | -32.835 | -2.742 | -2.033 | 0.564 | 0.150 | −0 / +0 | −0 / +0 | 0 |
| 19 | S2_070 rep 2 | -27.881 | -3.749 | -2.744 | 1.000 | 0.647 | −0 / +1 | −0 / +1 | 1.03 |
| 20 | S2_089 rep 1 | -42.261 | -15.371 | -15.285 | 2.7e-04 | 0.109 | −9 / +0 | −9 / +0 | 14.42 |
| 21 | S2_089 rep 2 | -41.402 | -13.090 | -13.001 | 7.9e-04 | 0.079 | −10 / +0 | −10 / +0 | 12.06 |
| 22 | S2_090 rep 1 | -28.619 | -1.323 | -1.101 | 0.971 | 0.070 | −0 / +0 | −0 / +0 | 0 |
| 23 | S2_090 rep 2 | -40.552 | not usable (raw 2.262 > bound) | -1.334 | 1.000 | 0.153 | −0 / +0 | −0 / +0 | 0 |
| 24 | S2_120 rep 1 | -34.786 | -35.475 | -35.332 | 0.014 | 0.030 | −7 / +0 | −7 / +0 | 33.74 |
| 25 | S2_120 rep 2 | -31.232 | -34.057 | -33.921 | 0.015 | 0.045 | −6 / +0 | −6 / +0 | 33.00 |
| 26 | R1a p=5000 | not computed | -1.470 | -1.294 | 1.000 | 0.301 | −0 / +0 | −0 / +0 | 0 |
| 27 | R1b p=1e5 index order (907) | not computed | -0.936 | -0.739 | 1.000 | 0.033 | −0 / +0 | −0 / +0 | 2.3e-13 |
| 28 | R1c p=1e5 shuffled (907) | not computed | -0.937 | -0.739 | 1.000 | 0.033 | −0 / +0 | −0 / +0 | 1.1e-13 |

Sources and definitions.
- log π₀(S₀): copied from START_MASS_2026-12-01.md §1 (Engineering). It is listed for reference only. It is not an
  assumption of the theorem. START_MASS has no value for rows 26–28.
- log Π(S₀|D) estimate. Rows 6–25: `diag_post$logpost_S0 − extra$log_Z` (the fit's evidence estimate). Rows 1–5, 26–28:
  `selection.F_S0 − evidence.logZ_occ.M1` in `eval.bin.json` (the occupancy value, the one START_MASS uses). When S₀ is
  the most visited terminal model this is the log of the terminal occupancy of S₀.
- log Π(S₀|D) upper bound: F(S₀) − log Σ_{S in the stored list} e^{F(S)} (`extra$log_Z_list` for S1/S2, `evidence.logZ_T`
  for v4). The list sum is at most Z, so this is an upper bound on log Π(S₀|D) whenever the stored scores are exact.
  PROVED-SKETCH (one line: a sum over distinct models of positive terms). In row 23 the evidence estimate is below
  the list sum, so only the bound is usable (as in START_MASS).
- min true PIP, max null PIP. Rows 6–25: `pip` of the rds (checked against `diag_post$min_true_pip` and
  `diag_post$max_null_pip`; largest difference 0). Rows 1–5, 26–28: `pip.eq.min_true`, `pip.eq.sup_null`.
- MPM and HPM against S₀: `selected` and `extra$hpm` (S1/S2); `selection.mpm_fn`, `mpm_fp`, `hpm_fn`, `hpm_fp` (v4).
  "missed" = truths not selected, "added" = nulls selected.
- F(HPM) − F(S₀): `extra$hpm_F − diag_post$logpost_S0` (S1/S2); `selection.F_hpm_minus_F_S0` (v4).

## 3. Island agreement and sampler state

| # | data set | island PIP: max range over all columns | island PIP: max SD over all columns | SD of log Ẑ_r | range of log Ẑ_r | R_eff | min ESS/N (final bridge) | min distinct/N after the last stage | flags E1/E2/E3 |
|---|---|---|---|---|---|---|---|---|---|
| 1 | SNR 3 shuffled (901-perm) | 0.0073 | 0.0024 | 0.043 | 0.171 | 15.97 | 0.241 | not stored | no/no/no |
| 2 | SNR 2 shuffled (902) | 1.0e-03 | 2.9e-04 | 0.224 | 0.998 | 14.93 | 0.311 | not stored | no/no/no |
| 3 | SNR 1.5 shuffled (903) | 0.0084 | 0.0026 | 0.838 | 2.990 | 7.81 | 0.625 | not stored | no/no/no |
| 4 | SNR 1 shuffled (904) | 0.1197 | 0.0326 | 0.059 | 0.197 | 15.95 | 0.804 | not stored | no/no/no |
| 5 | SNR 3 index order (901) | 0.0081 | 0.0025 | 0.021 | 0.077 | 15.99 | not stored | not stored | no/no/no |
| 6 | S1_02 rep 1 | not stored | not stored | 0.017 | 0.040 | not stored | 0.900 | 0.096 | no/no/no |
| 7 | S1_02 rep 2 | not stored | not stored | 0.006 | 0.012 | not stored | 0.883 | 0.120 | no/no/no |
| 8 | S1_03 rep 1 | not stored | not stored | 0.016 | 0.039 | not stored | 0.887 | 0.245 | no/no/no |
| 9 | S1_03 rep 2 | not stored | not stored | 0.004 | 0.010 | not stored | 0.892 | 0.236 | no/no/no |
| 10 | S1_04 rep 1 | not stored | not stored | 0.021 | 0.045 | not stored | 0.873 | 0.235 | no/no/no |
| 11 | S1_04 rep 2 | not stored | not stored | 0.017 | 0.037 | not stored | 0.872 | 0.267 | no/no/no |
| 12 | S1_06 rep 1 | not stored | not stored | 0.013 | 0.029 | not stored | 0.893 | 0.130 | no/no/no |
| 13 | S1_06 rep 2 | not stored | not stored | 0.019 | 0.045 | not stored | 0.895 | 0.109 | no/no/no |
| 14 | S1_07 rep 1 | not stored | not stored | 0.031 | 0.063 | not stored | 0.854 | 0.456 | no/no/no |
| 15 | S1_07 rep 2 | not stored | not stored | 0.018 | 0.043 | not stored | 0.876 | 0.379 | no/no/no |
| 16 | S2_030 rep 1 | not stored | not stored | 0.116 | 0.273 | not stored | 0.785 | 0.584 | no/no/no |
| 17 | S2_030 rep 2 | not stored | not stored | 0.294 | 0.637 | not stored | 0.841 | 0.385 | no/no/no |
| 18 | S2_070 rep 1 | not stored | not stored | 0.581 | 1.369 | not stored | 0.808 | 0.782 | no/no/no |
| 19 | S2_070 rep 2 | not stored | not stored | 1.327 | 2.828 | not stored | 0.645 | 0.697 | no/yes/no |
| 20 | S2_089 rep 1 | not stored | not stored | 0.005 | 0.010 | not stored | 0.860 | 0.237 | no/no/no |
| 21 | S2_089 rep 2 | not stored | not stored | 0.020 | 0.048 | not stored | 0.877 | 0.234 | no/no/no |
| 22 | S2_090 rep 1 | not stored | not stored | 0.197 | 0.461 | not stored | 0.758 | 0.610 | no/no/no |
| 23 | S2_090 rep 2 | not stored | not stored | 1.074 | 2.540 | not stored | 0.384 | 0.581 | no/yes/no |
| 24 | S2_120 rep 1 | not stored | not stored | 0.023 | 0.052 | not stored | 0.851 | 0.392 | no/no/no |
| 25 | S2_120 rep 2 | not stored | not stored | 0.022 | 0.045 | not stored | 0.865 | 0.395 | no/no/no |
| 26 | R1a p=5000 | 0.0035 | 8.8e-04 | 0.022 | 0.076 | 15.99 | not stored | not stored | no/no/no |
| 27 | R1b p=1e5 index order (907) | 0.0011 | 3.1e-04 | 0.014 | 0.062 | 16.00 | not stored | not stored | no/no/no |
| 28 | R1c p=1e5 shuffled (907) | 0.0010 | 2.6e-04 | 0.028 | 0.099 | 15.99 | not stored | not stored | no/no/no |

Sources and limits.
- Island PIP spread (v4 only): `pip.island_spread.max_range` and `max_sd` in `eval.bin.json`. For each column the
  range (or SD) of its 16 per-island PIPs is taken, then the maximum over **all** p columns. So it bounds the spread
  for every truth and every null at once. The per-island PIP vectors themselves are not in the local records.
- S1/S2: the rds stores only the pooled PIP. Per-island PIPs are **not stored**. The only stored island-level
  quantities are log Ẑ_r (`extra$log_Z_r`) and the stage table.
- SD and range of log Ẑ_r over the R′ islands: `extra$log_Z_r` (S1/S2); `island_<r>.bin.json: logZ` (v4).
  R_eff: `evidence.R_eff` (v4).
- min ESS/N: minimum over islands and stages of the final bridge. S1/S2: `extra$stage_table$ess_over_N`.
  v4: `collect/island_logZ.json`, present only for rows 1–4.
- min distinct/N: `distinct_moved` at the last stage of each island, divided by N (S1/S2 stage table).
- Flags E1/E2/E3: `extra$flags` (S1/S2), `fit.meta.flags` (v4).

## 4. Where the HPM came from; local search; LS0

| # | data set | where the HPM was first scored | final local search (from the HPM) | LS0 (from the start mode) |
|---|---|---|---|---|
| 1 | SNR 3 shuffled (901-perm) | pilot at φ = 0.1105, gibbs_flip | 0 moves, no_improvement | start mode size 10; moves made: 1 (allowed 30); no_improvement; F(returned) − F(HPM) = 0; changed the HPM: no |
| 2 | SNR 2 shuffled (902) | final_bridge at φ = 0.2427, gibbs_flip | 0 moves, no_improvement | start mode size 5; moves made: 5 (allowed 25); no_improvement; F(returned) − F(HPM) = -2.3e-13; changed the HPM: no |
| 3 | SNR 1.5 shuffled (903) | pilot at φ = 0.8179, gibbs_flip | 0 moves, no_improvement | start mode size 4; moves made: 2 (allowed 24); no_improvement; F(returned) − F(HPM) = -15.17; changed the HPM: no |
| 4 | SNR 1 shuffled (904) | block tables of the start law | 0 moves, no_improvement | start mode size 1; moves made: 0 (allowed 21); no_improvement; F(returned) − F(HPM) = 0; changed the HPM: no |
| 5 | SNR 3 index order (901) | block tables of the start law | 0 moves, no_improvement | start mode size 10; moves made: 0 (allowed 30); no_improvement; F(returned) − F(HPM) = 0; changed the HPM: no |
| 6 | S1_02 rep 1 | not stored | limit hit: no; certified local max: yes | improved: no; changed the HPM: no; limit hit: no (move counts not stored) |
| 7 | S1_02 rep 2 | not stored | limit hit: no; certified local max: yes | improved: no; changed the HPM: no; limit hit: no (move counts not stored) |
| 8 | S1_03 rep 1 | not stored | limit hit: no; certified local max: yes | improved: no; changed the HPM: no; limit hit: no (move counts not stored) |
| 9 | S1_03 rep 2 | not stored | limit hit: no; certified local max: yes | improved: no; changed the HPM: no; limit hit: no (move counts not stored) |
| 10 | S1_04 rep 1 | not stored | limit hit: no; certified local max: yes | improved: no; changed the HPM: no; limit hit: no (move counts not stored) |
| 11 | S1_04 rep 2 | not stored | limit hit: no; certified local max: yes | improved: no; changed the HPM: no; limit hit: no (move counts not stored) |
| 12 | S1_06 rep 1 | not stored | limit hit: no; certified local max: yes | improved: no; changed the HPM: no; limit hit: no (move counts not stored) |
| 13 | S1_06 rep 2 | not stored | limit hit: no; certified local max: yes | improved: no; changed the HPM: no; limit hit: no (move counts not stored) |
| 14 | S1_07 rep 1 | not stored | limit hit: no; certified local max: yes | improved: no; changed the HPM: no; limit hit: no (move counts not stored) |
| 15 | S1_07 rep 2 | not stored | limit hit: no; certified local max: yes | improved: no; changed the HPM: no; limit hit: no (move counts not stored) |
| 16 | S2_030 rep 1 | not stored | limit hit: no; certified local max: yes | improved: no; changed the HPM: no; limit hit: no (move counts not stored) |
| 17 | S2_030 rep 2 | not stored | limit hit: no; certified local max: yes | improved: no; changed the HPM: no; limit hit: no (move counts not stored) |
| 18 | S2_070 rep 1 | not stored | limit hit: no; certified local max: yes | improved: no; changed the HPM: no; limit hit: no (move counts not stored) |
| 19 | S2_070 rep 2 | not stored | limit hit: no; certified local max: yes | improved: no; changed the HPM: no; limit hit: no (move counts not stored) |
| 20 | S2_089 rep 1 | not stored | limit hit: no; certified local max: yes | improved: no; changed the HPM: no; limit hit: no (move counts not stored) |
| 21 | S2_089 rep 2 | not stored | limit hit: no; certified local max: yes | improved: no; changed the HPM: no; limit hit: no (move counts not stored) |
| 22 | S2_090 rep 1 | not stored | limit hit: no; certified local max: yes | improved: no; changed the HPM: no; limit hit: no (move counts not stored) |
| 23 | S2_090 rep 2 | not stored | limit hit: no; certified local max: yes | improved: no; changed the HPM: no; limit hit: no (move counts not stored) |
| 24 | S2_120 rep 1 | not stored | limit hit: no; certified local max: yes | improved: no; changed the HPM: no; limit hit: no (move counts not stored) |
| 25 | S2_120 rep 2 | not stored | limit hit: no; certified local max: yes | improved: no; changed the HPM: no; limit hit: no (move counts not stored) |
| 26 | R1a p=5000 | block tables of the start law | 0 moves, no_improvement | start mode size 10; moves made: 0 (allowed 23); no_improvement; F(returned) − F(HPM) = 0; changed the HPM: no |
| 27 | R1b p=1e5 index order (907) | final_bridge at φ = 0.9092, gibbs_flip | 0 moves, no_improvement | start mode size 10; moves made: 0 (allowed 27); no_improvement; F(returned) − F(HPM) = -2.3e-13; changed the HPM: no |
| 28 | R1c p=1e5 shuffled (907) | final_bridge at φ = 0.1075, gibbs_flip | 0 moves, no_improvement | start mode size 8; moves made: 2 (allowed 25); no_improvement; F(returned) − F(HPM) = -1.1e-13; changed the HPM: no |

Sources and limits.
- v4: `eval.bin.json: fit.meta` (`hpm_phase`, `hpm_mech`, `hpm_phi`, `ls`, `ls0`, `mode_size`, `ls0_cap`, `flags`).
  "First scored" is the phase in which the model that became the HPM first entered the ledger.
- S1/S2: the rds stores flags only (`extra$flags$final_local_limit`, `ls0_improved`, `ls0_hpm_changed`,
  `ls0_local_limit`; `extra$local_certified`). Move counts, the LS0 path and the HPM phase are **not stored**.
- "certified local max" = the final local search stopped because no single flip or swap improves the score.

## 5. Stored top-model list

| # | data set | list size | list share at S₀ | list share of supersets of S₀: [lower, upper] bound | top-50 share of the list | top-50 share that is a superset of S₀ | rank of S₀ in the list | terminal occupancy of the most visited model |
|---|---|---|---|---|---|---|---|---|
| 1 | SNR 3 shuffled (901-perm) | 40000001 | 0.335 | [1.0000, 1.0000] | not stored | not stored | 1 | 0.250 (top model = S₀) |
| 2 | SNR 2 shuffled (902) | 40000001 | 0.463 | [1.0000, 1.0000] | not stored | not stored | 1 | 0.359 (top model = S₀) |
| 3 | SNR 1.5 shuffled (903) | 40000001 | 0.294 | [0.9744, 0.9974] | not stored | not stored | 1 | 0.212 (top model = S₀) |
| 4 | SNR 1 shuffled (904) | 40000001 | 0 (S₀ not in the list) | [0, 9.3e-08] | not stored | not stored | — | 0.699 (top model ≠ S₀) |
| 5 | SNR 3 index order (901) | 40000001 | 0.335 | [1.0000, 1.0000] | not stored | not stored | 1 | 0.250 (top model = S₀) |
| 6 | S1_02 rep 1 | 20001 | S₀ not in the top 50; ≤ 3.7e-15 | [0, 1.8e-04] | 0.914 | 0 | — | not stored |
| 7 | S1_02 rep 2 | 20001 | S₀ not in the top 50; ≤ 1.5e-12 | [0, 3.4e-04] | 0.890 | 0 | — | not stored |
| 8 | S1_03 rep 1 | 20001 | 0.581 | [1.000, 1.000] | 0.737 | 0.737 | 1 | not stored |
| 9 | S1_03 rep 2 | 20001 | 0.598 | [0.966, 0.977] | 0.740 | 0.717 | 1 | not stored |
| 10 | S1_04 rep 1 | 20001 | 0.619 | [1.000, 1.000] | 0.752 | 0.752 | 1 | not stored |
| 11 | S1_04 rep 2 | 20001 | 0.527 | [1.000, 1.000] | 0.716 | 0.716 | 1 | not stored |
| 12 | S1_06 rep 1 | 200001 | S₀ not in the top 50; ≤ 1.6e-09 | [0, 7.9e-05] | 0.868 | 0 | — | not stored |
| 13 | S1_06 rep 2 | 200001 | S₀ not in the top 50; ≤ 1.5e-11 | [0, 4.4e-05] | 0.894 | 0 | — | not stored |
| 14 | S1_07 rep 1 | 200001 | 0.274 | [1.000, 1.000] | 0.595 | 0.595 | 1 | not stored |
| 15 | S1_07 rep 2 | 200001 | 0.538 | [1.000, 1.000] | 0.653 | 0.653 | 1 | not stored |
| 16 | S2_030 rep 1 | 40001 | 0.022 | [0, 0.158] | 0.547 | 0.049 | 7 | not stored |
| 17 | S2_030 rep 2 | 40001 | 0.443 | [0.997, 0.999] | 0.588 | 0.588 | 1 | not stored |
| 18 | S2_070 rep 1 | 40001 | 0.131 | [0.583, 0.592] | 0.407 | 0.248 | 1 | not stored |
| 19 | S2_070 rep 2 | 40001 | 0.064 | [1.000, 1.000] | 0.423 | 0.423 | 2 | not stored |
| 20 | S2_089 rep 1 | 40001 | S₀ not in the top 50; ≤ 2.3e-07 | [0, 1.2e-04] | 0.757 | 0 | — | not stored |
| 21 | S2_089 rep 2 | 40001 | S₀ not in the top 50; ≤ 2.3e-06 | [0, 2.8e-04] | 0.773 | 0 | — | not stored |
| 22 | S2_090 rep 1 | 40001 | 0.333 | [0.971, 0.972] | 0.511 | 0.497 | 1 | not stored |
| 23 | S2_090 rep 2 | 40001 | 0.263 | [1.000, 1.000] | 0.474 | 0.474 | 1 | not stored |
| 24 | S2_120 rep 1 | 40001 | S₀ not in the top 50; ≤ 4.5e-16 | [0, 0.011] | 0.665 | 0 | — | not stored |
| 25 | S2_120 rep 2 | 40001 | S₀ not in the top 50; ≤ 1.9e-15 | [0, 0.011] | 0.655 | 0 | — | not stored |
| 26 | R1a p=5000 | 200001 | 0.274 | [1.0000, 1.0000] | not stored | not stored | 1 | 0.230 (top model = S₀) |
| 27 | R1b p=1e5 index order (907) | 4000001 | 0.477 | [0.9999, 1.0000] | not stored | not stored | 1 | 0.392 (top model = S₀) |
| 28 | R1c p=1e5 shuffled (907) | 4000001 | 0.477 | [0.9999, 1.0000] | not stored | not stored | 1 | 0.392 (top model = S₀) |

Definitions, sources and limits.
- The list is the engine's store of scored models. Its weights are w(S) = e^{F(S)} / Σ_{list} e^{F}. They are weights
  **by score**, not visit frequencies.
- List share at S₀ = w(S₀). S1/S2: `extra$top_models$weight_list` at S₀ if S₀ is among the 50 stored rows, otherwise at
  most e^{bound of §2}. v4: e^{F(S₀) − logZ_T} if `selection.S0_in_store`.
- **The full list is not in the local records.** S1/S2 store the top 50 models (`extra$top_models`). v4 stores none
  locally. So the list share of supersets of S₀ is given as an interval, computed from the list PIPs
  q_j = Σ_{S ∋ j} w(S) (`extra$pip_list` for S1/S2; `pip.T.min_true` for v4):
  1 − Σ_{j∈S₀}(1 − q_j) ≤ share of supersets of S₀ ≤ min_{j∈S₀} q_j.
  PROVED-SKETCH (union bound for the lower side, monotonicity for the upper side). For v4 only min_j q_j is stored, so
  the lower side uses 1 − s₀(1 − min_j q_j), which is weaker.
- Top-50 columns (S1/S2 only): total list weight of the 50 stored models, and the part of it on supersets of S₀.
  The second is a lower bound on the superset share of the whole list.
- Terminal occupancy (v4): `fit.meta.occ`, M = 1: the fraction of terminal measured states at the most visited model.
  This is a visit frequency.

## 6. Small-window design floors

λ(·) = the smallest eigenvalue of the **sample correlation matrix** of the listed columns (columns centred and scaled;
the value is invariant under relabelling the columns). J_y = the 20 nulls with the largest |cor(x_j, y)|. J_t = the 20
nulls with the largest max over truths of |cor(x_j, x_t)|. J_p = the 20 nulls with the largest fitted PIP.

| # | data set | λ(S₀) | λ(S₀ ∪ J_y) | λ(S₀ ∪ J_t) | λ(S₀ ∪ J_p) | λ(S₀ ∪ all J) | max \|cor\| null–truth | max \|cor\| null–y | min true \|z\| | max null \|z\| | β-min ratio |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | SNR 3 shuffled (901-perm) | 0.250 | 0.154 | 0.212 | not computed | 0.145 (J_y ∪ J_t only) | 0.591 | 0.311 | 0.18 | 6.95 | 6 |
| 2 | SNR 2 shuffled (902) | 0.263 | 0.188 | 0.233 | not computed | 0.176 (J_y ∪ J_t only) | 0.591 | 0.235 | 1.18 | 5.25 | 4 |
| 3 | SNR 1.5 shuffled (903) | 0.239 | 0.195 | 0.216 | not computed | 0.184 (J_y ∪ J_t only) | 0.554 | 0.225 | 0.13 | 5.02 | 3 |
| 4 | SNR 1 shuffled (904) | 0.237 | 0.205 | 0.211 | not computed | 0.186 (J_y ∪ J_t only) | 0.603 | 0.218 | 0.14 | 4.87 | 2 |
| 5 | SNR 3 index order (901) | 0.250 | 0.154 | 0.212 | not computed | 0.145 (J_y ∪ J_t only) | 0.591 | 0.311 | 0.18 | 6.95 | 6 |
| 6 | S1_02 rep 1 | 0.218 | 0.210 | 0.211 | 0.208 | 0.195 | 0.596 | 0.158 | — | — | — |
| 7 | S1_02 rep 2 | 0.221 | 0.204 | 0.205 | 0.211 | 0.182 | 0.615 | 0.197 | — | — | — |
| 8 | S1_03 rep 1 | 0.241 | 0.205 | 0.222 | 0.209 | 0.171 | 0.621 | 0.202 | — | — | — |
| 9 | S1_03 rep 2 | 0.242 | 0.222 | 0.221 | 0.229 | 0.195 | 0.548 | 0.255 | — | — | — |
| 10 | S1_04 rep 1 | 0.236 | 0.215 | 0.208 | 0.223 | 0.181 | 0.612 | 0.235 | — | — | — |
| 11 | S1_04 rep 2 | 0.251 | 0.212 | 0.227 | 0.219 | 0.176 | 0.614 | 0.274 | — | — | — |
| 12 | S1_06 rep 1 | 0.226 | 0.213 | 0.203 | 0.214 | 0.185 | 0.589 | 0.168 | — | — | — |
| 13 | S1_06 rep 2 | 0.247 | 0.221 | 0.206 | 0.223 | 0.189 | 0.588 | 0.220 | — | — | — |
| 14 | S1_07 rep 1 | 0.231 | 0.210 | 0.220 | 0.218 | 0.189 | 0.613 | 0.301 | — | — | — |
| 15 | S1_07 rep 2 | 0.228 | 0.208 | 0.209 | 0.216 | 0.189 | 0.576 | 0.262 | — | — | — |
| 16 | S2_030 rep 1 | 0.564 | 0.060 | 0.038 | 0.049 | 0 (more columns than n − 1) | 0.754 | 0.628 | — | — | — |
| 17 | S2_030 rep 2 | 0.535 | 0.046 | 0.024 | 0.057 | 0 (more columns than n − 1) | 0.775 | 0.500 | — | — | — |
| 18 | S2_070 rep 1 | 0.550 | 0.236 | 0.186 | 0.203 | 0.038 | 0.397 | 0.382 | — | — | — |
| 19 | S2_070 rep 2 | 0.526 | 0.192 | 0.159 | 0.186 | 0.038 | 0.394 | 0.366 | — | — | — |
| 20 | S2_089 rep 1 | 0.596 | 0.087 | 0.075 | 0.099 | 0.034 | 0.790 | 0.341 | — | — | — |
| 21 | S2_089 rep 2 | 0.550 | 0.095 | 0.077 | 0.101 | 0.053 | 0.774 | 0.377 | — | — | — |
| 22 | S2_090 rep 1 | 0.551 | 0.072 | 0.070 | 0.120 | 0.019 | 0.805 | 0.412 | — | — | — |
| 23 | S2_090 rep 2 | 0.531 | 0.094 | 0.072 | 0.148 | 0.019 | 0.797 | 0.367 | — | — | — |
| 24 | S2_120 rep 1 | 0.167 | 0.113 | 0.084 | 0.090 | 0.020 | 0.740 | 0.300 | — | — | — |
| 25 | S2_120 rep 2 | 0.129 | 0.072 | 0.060 | 0.058 | 0.026 | 0.770 | 0.418 | — | — | — |
| 26 | R1a p=5000 | 0.231 | 0.210 | 0.220 | see row 14 | 0.201 (J_y ∪ J_t only) | 0.613 | 0.301 | 0.41 | 6.73 | 4 |
| 27 | R1b p=1e5 index order (907) | 0.227 | 0.195 | 0.204 | not computed | 0.179 (J_y ∪ J_t only) | 0.541 | 0.268 | 0.04 | 5.99 | 4 |
| 28 | R1c p=1e5 shuffled (907) | 0.227 | 0.195 | 0.204 | not computed | 0.179 (J_y ∪ J_t only) | 0.541 | 0.268 | 0.04 | 5.99 | 4 |

Sources and limits.
- Rows 6–25: data regenerated with the harness generator `gen_data` and the recorded seed (`tools/evidence_s1s2.R`).
  "all J" = J_y ∪ J_t ∪ J_p.
- Rows 1–5, 26–28: data regenerated in column chunks with the same law and random-number stream
  (`tools/floors_v4.R`); values in `data/floors_cell*.json`. Rows that share a data set share the values.
  J_p is **not computed** for the 1M and p = 10⁵ records: the PIP vectors and the permutation are not in the local
  records. "all J" is J_y ∪ J_t for these rows.
- min true |z|, max null |z|, β-min ratio: `diag.json` of the record. z_j = √(n−1)·cor(x_j, y).
  β-min ratio = min|β_{S₀}| / (σ√(log p / n)). Not stored for S1/S2 rows.
- For n = 50 (rows 16–17) the windows S₀ ∪ J have 25 columns, half of n. The union of all J has more than n − 1
  columns, so its correlation matrix is singular.

### 6.1 Windows of the cap size K (extra, four data sets)

The Lead's candidate condition (ASTRA brief, route R-T) is a floor on windows of size up to K + s₀. This is a cheap
check of what such a floor looks like at the cap size. Windows contain S₀ and K − s₀ nulls: the nulls most correlated
with y (y-window), the nulls most correlated with a truth (t-window), or nulls drawn uniformly (200 draws, fixed seed).

| data set | n | p | K | λ, y-window | λ, t-window | λ, random windows: min | median | max |
|---|---|---|---|---|---|---|---|---|
| S1_03 rep 1 | 500 | 500 | 250 | 0.042 | 0.047 | 0.035 | 0.047 | 0.054 |
| S1_07 rep 1 | 500 | 5000 | 250 | 0.058 | 0.059 | 0.060 | 0.073 | 0.083 |
| S2_070 rep 1 | 100 | 1000 | 50 | 0.089 | 0.074 | 0.060 | 0.101 | 0.137 |
| S2_090 rep 1 | 100 | 1000 | 50 | 0.036 | 0.027 | 0.048 | 0.079 | 0.128 |

Source: `tools/cap_window.R`, `data/cap_window.tsv`. These are a few windows, not a minimum over all windows of size K.
The minimum over all windows can only be smaller.

## 7. What is not stored

Status after the Lead's answers of 2026-12-01. ENG_REQUEST E2 (origin/dept/theory-thm5,
`Theory_work/Dept/thm5/ENG_REQUEST.md`) already asks Engineering for items 1, 3 and 4. Nothing new is requested here.

1. **Per-island PIPs of the truths and of the top nulls.** S1/S2: not stored at all. v4: only the maximum over all
   columns of the range and the SD (§3). Requested in E2(c).
2. **Full top-model list.** S1/S2: top 50 only. v4: none locally. The intervals of §5 have width at most 0.023 in 27 of
   28 rows (row 16: 0.158). Not requested: the theorem does not use the list.
3. **LS0 move counts and paths for S1/S2.** Only flags are stored. Requested in E2(a).
4. **HPM phase for S1/S2** (where the HPM was first scored). Not stored. Requested in E2(b).
5. **J_p floors for the 1M and p = 10⁵ records.** Not computed (the PIP vector and `perm.json` are on NOTS).
   **Dropped**: not needed for the theorem (Lead).
6. **min ESS/N for rows 5, 26, 27, 28.** `collect/island_logZ.json` is missing for these records.
   **Dropped**: not needed for the theorem (Lead).
7. **log π₀(S₀) for R1a, R1b, R1c.** Not in START_MASS. Not needed: π₀(S₀) is not in the theorem.
8. **The `truth.json` label** (§1): passed by the Lead to the Manager for Engineering.

## 8. Observations

### 8.1 Summary numbers (computed by the script from the tables)

- Counts: 28 data sets, 17 successes, 11 failures.
- Successes with HPM = S₀: 17 of 17. Failures with F(HPM) − F(S₀) > 0: 11 of 11 (smallest 1.03, largest 46.36).
- Upper bound on log Π(S₀|D): successes from -2.033 to -0.480 (mass at most 0.131 to 0.619); failures from -46.686 to -2.744.
- log π₀(S₀) (START_MASS): successes from -51.625 to -0.676; failures from -75.565 to -18.259.
- Smallest min true PIP among successes: 0.564 (S2_070 rep 1), then 0.971 (S2_090 rep 1). Largest max null PIP among successes: 0.301 (S1_07 rep 1).
- List share of supersets of S₀, lower bound: successes, three smallest 0.583 (S2_070 rep 1); 0.966 (S1_03 rep 2); 0.971 (S2_090 rep 1); number of successes with lower bound ≥ 0.95: 16 of 17. Failures, upper bound: at most 0.158, except 1.000 (S2_070 rep 2).
- λ(S₀): successes from 0.227 to 0.551; failures from 0.129 to 0.596.
- λ(S₀ ∪ J_y): successes from 0.046 to 0.236; failures from 0.060 to 0.221.
- λ(S₀ ∪ J_t): successes from 0.024 to 0.233; failures from 0.038 to 0.211.
- v4 island agreement: largest range of a per-island PIP over all columns, successes: 0.0084; failure (904): 0.1197.

### 8.2 What the table shows

Each item is CHECKED-ON-DATA on these 28 data sets only. None is a general claim.

1. **Every failure is a failure of the posterior, not of the search.** In all 11 failures the returned HPM has a
   strictly higher score than S₀ (by 1.03 to 46.4). So S₀ is not the posterior mode on those data sets, and no
   algorithm that reports the posterior correctly could return S₀ as the HPM. In all 17 successes the HPM equals S₀.
   Limit: this says the HPM beats S₀. It does not prove that the exact MPM differs from S₀ on those data sets.
2. **Success does not need a large posterior mass at S₀.** In the successes Π(S₀|D) is at most 0.13 to 0.62 (upper
   bounds). It is never near 1. What is near 1 is the share of the supersets of S₀: the list share is at least 0.966
   in 16 of 17 successes. The exception is row 18 (S2_070 rep 1): superset share 0.58 to 0.59, min true PIP 0.564,
   still a success. So on these data the output is right because the mass sits on S₀ plus a few nulls, with each null
   PIP below 1/2. A finite-n statement in terms of Π(S₀|D) close to 1 would not describe any of these data sets.
3. **Start mass does not separate successes from failures.** Successes occur with log π₀(S₀) from −51.6 to −0.7.
   Failures occur from −75.6 to −18.3. Row 2 (902) succeeds at log π₀(S₀) = −51.6. (START_MASS §4 says the same.)
4. **Island agreement at 1M is tight when the run succeeds.** For rows 1, 2, 3, 5, 26, 27, 28 no column's PIP differs
   between islands by more than 0.0084. In the failure (row 4) the largest range is 0.12.
5. **PIP agreement does not need evidence agreement.** Row 3 (903): SD of log Ẑ_r is 0.84 and R_eff is 7.8 of 16, yet
   the island PIPs agree within 0.0084. Rows 19 and 23 (S2, flag E2) have SD above 1; row 23 is a success.
6. **S₀ was found before the terminal phase in every v4 success.** It was first scored in the block tables (rows 5,
   26), in the pilot (rows 1, 3), or in the final bridge (rows 2, 27, 28), always by a Gibbs flip or a table. The final
   local search made 0 moves in all 8 records.
7. **LS0 alone is not reliable.** From the start mode it reaches S₀ in rows 1, 2, 5, 26, 27, 28. In row 3 (903) it
   stops after 2 moves at a certified local maximum 15.17 below F(S₀). S₀ was found by the pilot instead.
8. **Small-window floors do not separate successes from failures.** λ(S₀) is 0.13 to 0.26 when the truths are adjacent
   columns of an AR(1) design (S1, 1M, R1, S2_120) and 0.53 to 0.60 when they are spread (S2 beta-type 1). With 20
   nulls added the floor is 0.15 to 0.23 for n = 500, 0.06 to 0.24 for n = 100 and 0.02 to 0.06 for n = 50. Failures
   and successes have the same floors (row 4 against rows 1–3; S1_02 against S1_03). What separates them is the signal:
   β-min ratio 2 in row 4 against 3 to 6 in rows 1–3; SNR 1 against 2 to 3 in S1.
9. **Marginal correlations do not identify the truths.** In the 1M and R1 data the smallest true |z| is 0.04 to 1.2
   while the largest null |z| is 4.9 to 7.0. A condition based on marginal screening would fail on our data.
10. **At the cap size the floor is small for dimensional reasons.** Windows of K = n/2 columns have λ between 0.03 and
    0.14 on the four data sets checked, including random windows of an independent design (S2_070, ρ = 0: median 0.10).
    A floor "on all windows of size up to K + s₀" would have to hold with a constant below these values, and the
    minimum over all such windows is smaller still.
    CONJECTURE: for p ≥ n that minimum is not bounded away from zero at the rate a proof would need. Not checked.

### 8.3 How the data relate to the statement of Theorem 5 (STATEMENT.tex rev 2, 2026-12-01)

The statement has three parts (`../PROOF_PLAN.md` §4–§6): (a) a deterministic band certificate, (b) a bound from the
occupancy at one time, (c) the asymptotic statement under Thm 2(b) and (H-visit).
"S₀ is the posterior mode with a margin" is **not** an assumption of the theorem: it is what Thm 2(b) concludes.

- **Part (c) is an asymptotic tool, not a description of the simulations.** Its bound uses
  ρ = (1 − Π(S₀|D))/Π(S₀|D). In the 17 successes Π(S₀|D) is at most 0.13 to 0.62 (item 2), so ρ ≥ 0.6 and
  (B + 5)ρ > 1: the bound b + (1 − b)·min{1, (B+5)ρ} equals 1 on every stored data set. CHECKED-ON-DATA.
  The bound is informative only when Π(S₀|D) is close to 1, which is Thm 2(b)'s regime.
- **Parts (a) and (b) are the ones that can fit the stored successes**: the MPM equals S₀ although Π(S₀|D) is far
  from 1, because the mass sits on supersets of S₀ (item 2). They compare the output with the exact PIPs and need
  the recorded states to lie mostly in a set of models on which the marks vary little.
- **No input of (a) or (b) is stored for any fit**: not the mark ranges on a shell, not the posterior mass outside
  it, not the share of recorded states outside it, not the occupancy at a round boundary. PROOF_PLAN.md §8 lists
  what the static scan and the logged re-run must deliver.
- **What the stored numbers do say.** The empirical margin (distance of the measured PIPs from 1/2) is the room a
  certificate has: 0.28 to 0.47 on the 1M successes, 0.20 to 0.48 on the S1 successes, and 0.064 to 0.435 on the S2
  successes (§2). S2_070 rep 1 has margin 0.064 and at most 59% of its list weight on supersets of S₀ (§5): a shell
  around S₀ cannot certify that fit if the list weights are close to the posterior.
- **All 11 failures are posterior failures** (item 1): the HPM scores above S₀ in every one. They are outside
  Thm 2(b)'s conclusion, so part (c) says nothing about them, and they say nothing against it.
- **903 (row 3).** It is a success: MPM = HPM = S₀ and the island PIPs agree within 0.0084 (items 4, 5). Yet LS0
  from the start mode stops at a certified local maximum 15.17 below F(S₀) (item 7). So a condition that asks the
  terminal rounds to repair every capped state fails on this data set while the run succeeds. Parts (a) and (b)
  attribute the success to where the particles were when the marks were read. That is not stored.
  The same local maximum rules out one way of using part (a) on this data set: the set "any subset of the truth plus
  at most R extra predictors" with R ≥ 2 contains that model (it has at most 6 columns; at most 2 are nulls, by the
  start mode's content in START_MASS), and there the conditional inclusion probability of a missing truth is at most
  1/2. Details and qualifications: `../PROOF_PLAN.md` §8.3.
- **Design floors** (items 8 and 10) are not in the statement. They are kept as a record of why a floor up to the
  cap size was not chosen.
- **(H-visit) is not checked on any stored data set.** Whether a particle was at S₀ at some time before the measured
  rounds is not stored for any fit. What is stored: the share of terminal states at S₀ (§5, last column; 0.212 for
  903), which is a different quantity, and the phase in which S₀ was first **scored** (item 6), which bears on the
  HPM clause only. The logged re-run records a visit flag per particle (ENG_REQUEST, Addendum A).

## 9. Data identity and reproduction

- S1/S2: `gen_data(setting, rep)` reproduces the recorded `data_seed` and S₀. The two stored design diagnostics
  (`diag_data$lambda_min_S0`, `diag_data$max_abs_corr_null_true`, computed on NOTS at fit time) are recomputed from the
  regenerated data: largest absolute difference 1.0e−15 over the 20 data sets (columns `id_*` of `data/evidence_s1s2.tsv`).
- 1M, p = 10⁵, p = 5000: the chunked generator is identical to `gen_data` in a self-test (cell 7, p = 5000: X and y
  identical; chunk sizes 1700 and 20000 give the same result). For every record the |z| of the ten truths and of the
  five largest nulls computed from the regenerated data equal `diag.json` of the record within 5e−14 (cells 901, 902,
  903, 904, 907 and S1_07 rep 1).
- Commands, from the worktree root, with `export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1`:
  - harness files: `git show origin/exp/P1M:Experiments/S1S2/harness/generate.R > .rc_tmp/harness/generate.R`; the same
    for `Experiments/S1S2/specs/settings.tsv`.
  - `Rscript Theory_work/Dept/thm5/fable/tools/evidence_s1s2.R .rc_tmp/harness Theory_work/Dept/thm5/fable/data`
  - `python3 Theory_work/Dept/thm5/fable/tools/evidence_v4.py Theory_work/Dept/thm5/fable/data`
  - `Rscript Theory_work/Dept/thm5/fable/tools/floors_v4.R <cell> <p> <snr> <out.json>` for (7, 5000, 2), (907, 1e5, 2),
    (901, 1e6, 3), (902, 1e6, 2), (903, 1e6, 1.5), (904, 1e6, 1). About 100 s and 0.5 GB per 1M cell.
  - `Rscript Theory_work/Dept/thm5/fable/tools/cap_window.R .rc_tmp/harness Theory_work/Dept/thm5/fable/data/cap_window.tsv`
  - `python3 Theory_work/Dept/thm5/fable/tools/evidence_md.py`
- The records and the S1/S2 fits were read only. Scratch files are under `.rc_tmp/` of the worktree.
