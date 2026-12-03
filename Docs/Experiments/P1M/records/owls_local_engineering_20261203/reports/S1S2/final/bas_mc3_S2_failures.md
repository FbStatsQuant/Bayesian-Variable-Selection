# S2 BAS (MC3) under author defaults — failure census and n = 50 method finding

Method finding, per the HQ ruling of 2026-11-27 (option A). BAS was run with the author's defaults: `bas.lm`, MC3, beta-binomial(1,1) model prior, 120,000 MC3 iterations, and BAS's default coefficient prior. No setting was changed.

**At n = 50, p = 1000 the MC3 chain can drift to near-saturated models (k ≈ 48, R² = 1).** There, either the marginal-likelihood root-finding breaks down (numeric error: "No positive roots / More than one positive root … R2=1"), or the stored model set grows without bound (memory). At n = 100 neither ever happens.

| class | fits | ok | memory-killed at 16G (one refit at 64G) | numeric error (BAS failure, no rerun) | computational (killed again at 64G) |
|---|---|---|---|---|---|
| n = 50 | 6,000 | 5,919 | 130 | 72 | 9 (0.15%) |
| n = 100 | 6,000 | 6,000 | 1 (it then fit at 64G) | 0 | 0 |
| **S2** | **12,000** | **11,919** | **131** | **72** | **9** |

- **Spread:** at n = 50 the failures are spread across ν, ρ and beta-type and are not tied to signal strength. Memory kills at 16G come to 4–24 per ν level and numeric errors to 2–13 per ν level, slightly more at low ν.
  This is consistent with drift driven by the model prior: beta-binomial(1,1) is uniform on model size, and with p ≫ n it puts most of its mass on large models.
- **Selected models among ok fits:** the median selected size is 0 at n = 50. The largest is 25 at n = 50 and 44 at n = 100.
- **The 2% guard was never reached:** computational failures were 3 per batch, against 1,500 / 2,100 / 2,400 n = 50 fits in batches 1 / 2 / 3 (at most 0.2%).
- **Billing:** 74.6 of the 112.5 CPU-h budget.

Per-setting counts for all 120 settings are in `bas_mc3_S2_failures.tsv` (columns `oom16`, `numeric_error`, `computational`, `khat_median`, `khat_max`). Built by `../scripts/bas_s2_failures.R`. A memory kill at 16G is counted from the rc=137 stubs that each batch's 64G pass replaced (`runs/S1S2/_superseded/`).

## Settings with any memory kill, numeric error or computational failure
| setting | n | ρ | ν | beta-type | records | ok | OOM at 16G (refit at 64G) | numeric error | computational (OOM at 64G) |
|---|---|---|---|---|---|---|---|---|---|
| S2_001 | 50 | 0 | 0.05 | 1 | 100 | 98 | 1 | 2 | 0 |
| S2_002 | 50 | 0 | 0.09 | 1 | 100 | 97 | 4 | 3 | 0 |
| S2_003 | 50 | 0 | 0.14 | 1 | 100 | 97 | 4 | 3 | 0 |
| S2_004 | 50 | 0 | 0.25 | 1 | 100 | 100 | 4 | 0 | 0 |
| S2_005 | 50 | 0 | 0.42 | 1 | 100 | 99 | 3 | 1 | 0 |
| S2_006 | 50 | 0 | 0.71 | 1 | 100 | 98 | 3 | 2 | 0 |
| S2_007 | 50 | 0 | 1.22 | 1 | 100 | 96 | 4 | 3 | 1 |
| S2_008 | 50 | 0 | 2.07 | 1 | 100 | 99 | 7 | 0 | 1 |
| S2_009 | 50 | 0 | 3.52 | 1 | 100 | 99 | 0 | 1 | 0 |
| S2_011 | 50 | 0.35 | 0.05 | 1 | 100 | 99 | 2 | 1 | 0 |
| S2_012 | 50 | 0.35 | 0.09 | 1 | 100 | 100 | 4 | 0 | 0 |
| S2_013 | 50 | 0.35 | 0.14 | 1 | 100 | 100 | 1 | 0 | 0 |
| S2_014 | 50 | 0.35 | 0.25 | 1 | 100 | 95 | 2 | 5 | 0 |
| S2_015 | 50 | 0.35 | 0.42 | 1 | 100 | 98 | 2 | 2 | 0 |
| S2_017 | 50 | 0.35 | 1.22 | 1 | 100 | 99 | 0 | 1 | 0 |
| S2_018 | 50 | 0.35 | 2.07 | 1 | 100 | 99 | 0 | 1 | 0 |
| S2_019 | 50 | 0.35 | 3.52 | 1 | 100 | 100 | 2 | 0 | 0 |
| S2_020 | 50 | 0.35 | 6 | 1 | 100 | 99 | 1 | 1 | 0 |
| S2_021 | 50 | 0.7 | 0.05 | 1 | 100 | 98 | 1 | 1 | 1 |
| S2_022 | 50 | 0.7 | 0.09 | 1 | 100 | 98 | 1 | 2 | 0 |
| S2_023 | 50 | 0.7 | 0.14 | 1 | 100 | 100 | 2 | 0 | 0 |
| S2_024 | 50 | 0.7 | 0.25 | 1 | 100 | 95 | 7 | 3 | 2 |
| S2_025 | 50 | 0.7 | 0.42 | 1 | 100 | 99 | 1 | 1 | 0 |
| S2_026 | 50 | 0.7 | 0.71 | 1 | 100 | 97 | 3 | 3 | 0 |
| S2_027 | 50 | 0.7 | 1.22 | 1 | 100 | 100 | 2 | 0 | 0 |
| S2_028 | 50 | 0.7 | 2.07 | 1 | 100 | 97 | 4 | 2 | 1 |
| S2_029 | 50 | 0.7 | 3.52 | 1 | 100 | 97 | 2 | 3 | 0 |
| S2_030 | 50 | 0.7 | 6 | 1 | 100 | 99 | 1 | 1 | 0 |
| S2_031 | 50 | 0 | 0.05 | 2 | 100 | 100 | 1 | 0 | 0 |
| S2_032 | 50 | 0 | 0.09 | 2 | 100 | 100 | 3 | 0 | 0 |
| S2_033 | 50 | 0 | 0.14 | 2 | 100 | 99 | 3 | 1 | 0 |
| S2_034 | 50 | 0 | 0.25 | 2 | 100 | 98 | 1 | 1 | 1 |
| S2_035 | 50 | 0 | 0.42 | 2 | 100 | 98 | 4 | 2 | 0 |
| S2_036 | 50 | 0 | 0.71 | 2 | 100 | 98 | 2 | 2 | 0 |
| S2_037 | 50 | 0 | 1.22 | 2 | 100 | 98 | 4 | 2 | 0 |
| S2_038 | 50 | 0 | 2.07 | 2 | 100 | 99 | 2 | 1 | 0 |
| S2_039 | 50 | 0 | 3.52 | 2 | 100 | 98 | 2 | 2 | 0 |
| S2_040 | 50 | 0 | 6 | 2 | 100 | 100 | 1 | 0 | 0 |
| S2_041 | 50 | 0.35 | 0.05 | 2 | 100 | 99 | 3 | 1 | 0 |
| S2_042 | 50 | 0.35 | 0.09 | 2 | 100 | 95 | 2 | 5 | 0 |
| S2_043 | 50 | 0.35 | 0.14 | 2 | 100 | 98 | 5 | 2 | 0 |
| S2_044 | 50 | 0.35 | 0.25 | 2 | 100 | 100 | 5 | 0 | 0 |
| S2_045 | 50 | 0.35 | 0.42 | 2 | 100 | 99 | 1 | 1 | 0 |
| S2_046 | 50 | 0.35 | 0.71 | 2 | 100 | 98 | 4 | 1 | 1 |
| S2_047 | 50 | 0.35 | 1.22 | 2 | 100 | 98 | 1 | 2 | 0 |
| S2_048 | 50 | 0.35 | 2.07 | 2 | 100 | 100 | 2 | 0 | 0 |
| S2_050 | 50 | 0.35 | 6 | 2 | 100 | 99 | 1 | 0 | 1 |
| S2_051 | 50 | 0.7 | 0.05 | 2 | 100 | 99 | 3 | 1 | 0 |
| S2_052 | 50 | 0.7 | 0.09 | 2 | 100 | 97 | 2 | 3 | 0 |
| S2_053 | 50 | 0.7 | 0.14 | 2 | 100 | 99 | 2 | 1 | 0 |
| S2_054 | 50 | 0.7 | 0.25 | 2 | 100 | 99 | 5 | 1 | 0 |
| S2_055 | 50 | 0.7 | 0.42 | 2 | 100 | 99 | 2 | 1 | 0 |
| S2_056 | 50 | 0.7 | 0.71 | 2 | 100 | 100 | 1 | 0 | 0 |
| S2_062 | 100 | 0 | 0.09 | 1 | 100 | 100 | 1 | 0 | 0 |
