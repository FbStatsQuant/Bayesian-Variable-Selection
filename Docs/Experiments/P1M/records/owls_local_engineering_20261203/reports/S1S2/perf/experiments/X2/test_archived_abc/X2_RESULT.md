# X2 Decision Analysis Result

- **Records dir:** `/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/smcbvs` (detected format: `records`)
- **Reps requested:** `1-100` | **Tranches:** `a,b,c` | **Settings:** `(default)`
- **Fits loaded:** 2800 / 2800 expected (missing: 0) | **Terminal failures:** 0 (counted as empty selection for all rules)
- **Stratum counts:** S2 nu=6: 1200 | strong S1: 400 | S2 nu=3.52: 1200
- **R3 (`pip_r`) availability:** 0 / 2800 fits

## Decision

**Recommendation:** Option 1b: recommend R2 (list-PIP MPM)

## Pre-declared Tests and Guards (JOINT_PLAN.md §3 X2)

| Check | Stratum (n) | R1 (HPM) vs R0 | R1 Status | R2 (list-PIP MPM) vs R0 | R2 Status |
|---|---|---|---|---|---|
| **P1** (exact 1-sided McNemar, Holm family 0.05) | S2 nu=6 (1200) | W=72, L=19, p_raw=9.836e-09, p_holm=9.836e-09 | **PASS** | W=60, L=6, p_raw=1.363e-12, p_holm=2.726e-12 | **PASS** |
| **P2** ((W-L)/N_primary >= 0.02) | S2 nu=6 (1200) | (W-L)/1200 = +0.0442 [n!=240] | **PASS** | (W-L)/1200 = +0.0450 [n!=240] | **PASS** |
| **G1** (exact(rule) >= exact(R0)) | strong S1 (400) | 380 vs R0=378 (+2) | **PASS** | 378 vs R0=378 (+0) | **PASS** |
| **G2a** (mean dHam <= +0.05) | S2 nu=6 (1200) | dHam = -0.2242 | **PASS** | dHam = -0.3517 | **PASS** |
| **G2b** (mean dHam <= +0.05) | strong S1 (400) | dHam = -0.0050 | **PASS** | dHam = +0.0000 | **PASS** |
| **G2c** (mean dHam <= +0.05) | S2 nu=3.52 (1200) | dHam = +0.1558 | **FAIL** | dHam = -0.0700 | **PASS** |
| **Overall Rule Pass** (P1 & P2 & G1 & G2) | — | — | **FAIL** | — | **PASS** |

### Tie Rule

- Mean Hamming over all X2 S2 fits run (n = 2400): R1 = 3.7071, R2 = 3.5304, R2 - R1 = -0.1767 (threshold: < -0.05 favours R2; otherwise R1).
- Tie-break outcome (if both pass): **R2**.

## Summary by Stratum and Suite

| Group | n | Exact R0 / R1 / R2 (/ R3) | Ham R0 / R1 / R2 (/ R3) | F1 R0 / R1 / R2 | R1-R0 (W, L, dHam) | R2-R0 (W, L, dHam) | EV flag (%) |
|---|---|---|---|---|---|---|---|
| S2_nu6 | 1200 | 523 / 576 / 577 | 2.312 / 2.087 / 1.960 | 0.752 / 0.771 / 0.791 | 72, 19, -0.224 | 60, 6, -0.352 | 238 (19.8%) |
| S1_strong | 400 | 378 / 380 / 378 | 0.055 / 0.050 / 0.055 | 0.997 / 0.998 / 0.997 | 3, 1, -0.005 | 0, 0, +0.000 | 0 (0.0%) |
| S2_nu3.52 | 1200 | 81 / 87 / 94 | 5.171 / 5.327 / 5.101 | 0.413 / 0.380 / 0.419 | 14, 8, +0.156 | 14, 1, -0.070 | 29 (2.4%) |
| S2_X2_pooled | 2400 | 604 / 663 / 671 | 3.741 / 3.707 / 3.530 | 0.583 / 0.575 / 0.605 | 86, 27, -0.034 | 74, 7, -0.211 | 267 (11.1%) |
| feasible_pooled | 2800 | 982 / 1043 / 1049 | 3.215 / 3.185 / 3.034 | 0.642 / 0.636 / 0.661 | 89, 28, -0.030 | 74, 7, -0.181 | 267 (9.5%) |
| S1_all | 400 | 378 / 380 / 378 | 0.055 / 0.050 / 0.055 | 0.997 / 0.998 / 0.997 | 3, 1, -0.005 | 0, 0, +0.000 | 0 (0.0%) |
| S2_all | 2400 | 604 / 663 / 671 | 3.741 / 3.707 / 3.530 | 0.583 / 0.575 / 0.605 | 86, 27, -0.034 | 74, 7, -0.211 | 267 (11.1%) |
| all | 2800 | 982 / 1043 / 1049 | 3.215 / 3.185 / 3.034 | 0.642 / 0.636 / 0.661 | 89, 28, -0.030 | 74, 7, -0.181 | 267 (9.5%) |

## Also Reported (No Decision)

### 1. Paired Within-Cell Bootstrap 95% Intervals (B = 10000, seed = 20261127)

| Group | Contrast | Metric | Estimate | 95% CI |
|---|---|---|---|---|
| S2_nu6 | R1-R0 | exact | +0.0442 | [+0.0292, +0.0592] |
| S2_nu6 | R2-R0 | exact | +0.0450 | [+0.0333, +0.0583] |
| S2_nu6 | R2-R1 | exact | +0.0008 | [-0.0100, +0.0117] |
| S2_nu6 | R1-R0 | hamming | -0.2242 | [-0.3208, -0.1308] |
| S2_nu6 | R2-R0 | hamming | -0.3517 | [-0.4475, -0.2625] |
| S2_nu6 | R2-R1 | hamming | -0.1275 | [-0.1758, -0.0833] |
| S1_strong | R1-R0 | exact | +0.0050 | [-0.0050, +0.0150] |
| S1_strong | R2-R0 | exact | +0.0000 | [+0.0000, +0.0000] |
| S1_strong | R2-R1 | exact | -0.0050 | [-0.0150, +0.0050] |
| S1_strong | R1-R0 | hamming | -0.0050 | [-0.0150, +0.0050] |
| S1_strong | R2-R0 | hamming | +0.0000 | [+0.0000, +0.0000] |
| S1_strong | R2-R1 | hamming | +0.0050 | [-0.0050, +0.0150] |
| S2_nu3.52 | R1-R0 | exact | +0.0050 | [-0.0025, +0.0125] |
| S2_nu3.52 | R2-R0 | exact | +0.0108 | [+0.0050, +0.0175] |
| S2_nu3.52 | R2-R1 | exact | +0.0058 | [-0.0017, +0.0133] |
| S2_nu3.52 | R1-R0 | hamming | +0.1558 | [+0.0892, +0.2233] |
| S2_nu3.52 | R2-R0 | hamming | -0.0700 | [-0.1283, -0.0167] |
| S2_nu3.52 | R2-R1 | hamming | -0.2258 | [-0.2883, -0.1700] |
| S2_X2_pooled | R1-R0 | exact | +0.0246 | [+0.0163, +0.0329] |
| S2_X2_pooled | R2-R0 | exact | +0.0279 | [+0.0213, +0.0350] |
| S2_X2_pooled | R2-R1 | exact | +0.0033 | [-0.0029, +0.0100] |
| S2_X2_pooled | R1-R0 | hamming | -0.0342 | [-0.0925, +0.0233] |
| S2_X2_pooled | R2-R0 | hamming | -0.2108 | [-0.2667, -0.1588] |
| S2_X2_pooled | R2-R1 | hamming | -0.1767 | [-0.2158, -0.1404] |
| all | R1-R0 | exact | +0.0218 | [+0.0146, +0.0293] |
| all | R2-R0 | exact | +0.0239 | [+0.0182, +0.0300] |
| all | R2-R1 | exact | +0.0021 | [-0.0036, +0.0079] |
| all | R1-R0 | hamming | -0.0300 | [-0.0804, +0.0193] |
| all | R2-R0 | hamming | -0.1807 | [-0.2286, -0.1361] |
| all | R2-R1 | hamming | -0.1507 | [-0.1846, -0.1196] |

### 2. Evidence Flag Rate (raw gap `log_Z_list - log_Z > 1`) and Rules Inside Flagged Fits

| Group | Flagged / Total (Rate) | Exact R0 / R1 / R2 (/ R3) | Ham R0 / R1 / R2 | R1-R0 W, L | R2-R0 W, L |
|---|---|---|---|---|---|
| S2_nu6 | 238 / 1200 (19.83%) | 159 / 198 / 197 | 1.756 / 0.282 / 0.223 | 45, 6 | 41, 3 |
| S2_nu3.52 | 29 / 1200 (2.42%) | 13 / 15 / 17 | 3.241 / 1.862 / 0.897 | 2, 0 | 4, 0 |
| all | 267 / 2800 (9.54%) | 172 / 213 / 214 | 1.918 / 0.453 / 0.296 | 47, 6 | 45, 3 |

### 3. R3 (Zhat-Weighted MPM Over Four Islands from `pip_r`)

- **Unavailable** (`extra$pip_r` is not present in these records; degrades gracefully).

### 4. Exact Recovery Given Theory E1 Predictor (`min t^2 > 2 * price`)

| Group | Predictor (`min t^2 > 2*price`) | n | Exact R0 (rate) | Exact R1 (rate) | Exact R2 (rate) | Exact R3 (rate) |
|---|---|---|---|---|---|---|
| all | YES | 1687 | 973 (0.577) | 1036 (0.614) | 1040 (0.616) | NA |
| all | NO | 1113 | 9 (0.008) | 7 (0.006) | 9 (0.008) | NA |
| S1_strong | YES | 399 | 378 (0.947) | 380 (0.952) | 378 (0.947) | NA |
| S1_strong | NO | 1 | 0 (0.000) | 0 (0.000) | 0 (0.000) | NA |
| S2_nu6 | YES | 819 | 521 (0.636) | 574 (0.701) | 575 (0.702) | NA |
| S2_nu6 | NO | 381 | 2 (0.005) | 2 (0.005) | 2 (0.005) | NA |
| S2_nu3.52 | YES | 469 | 74 (0.158) | 82 (0.175) | 87 (0.186) | NA |
| S2_nu3.52 | NO | 731 | 7 (0.010) | 5 (0.007) | 7 (0.010) | NA |
| S2_nu6_n50_bt1_or_rho0 | YES | 391 | 256 (0.655) | 261 (0.668) | 273 (0.698) | NA |
| S2_nu6_n50_bt1_or_rho0 | NO | 9 | 1 (0.111) | 1 (0.111) | 1 (0.111) | NA |
| S2_nu6_n100_bt1_or_rho0 | YES | 395 | 257 (0.651) | 307 (0.777) | 295 (0.747) | NA |
| S2_nu6_n100_bt1_or_rho0 | NO | 5 | 1 (0.200) | 1 (0.200) | 1 (0.200) | NA |
| S2_nu6_bt2_rho_gt0 | YES | 33 | 8 (0.242) | 6 (0.182) | 7 (0.212) | NA |
| S2_nu6_bt2_rho_gt0 | NO | 367 | 0 (0.000) | 0 (0.000) | 0 (0.000) | NA |
| S2_nu3.52_n50_bt1_or_rho0 | YES | 254 | 42 (0.165) | 42 (0.165) | 48 (0.189) | NA |
| S2_nu3.52_n50_bt1_or_rho0 | NO | 146 | 4 (0.027) | 3 (0.021) | 4 (0.027) | NA |
| S2_nu3.52_n100_bt1_or_rho0 | YES | 214 | 32 (0.150) | 40 (0.187) | 39 (0.182) | NA |
| S2_nu3.52_n100_bt1_or_rho0 | NO | 186 | 3 (0.016) | 2 (0.011) | 3 (0.016) | NA |
| S2_nu3.52_bt2_rho_gt0 | YES | 1 | 0 (0.000) | 0 (0.000) | 0 (0.000) | NA |
| S2_nu3.52_bt2_rho_gt0 | NO | 399 | 0 (0.000) | 0 (0.000) | 0 (0.000) | NA |

### 5. Strong-S1 `S0 + 1` Cases (ASI Gap of §1)

- Strong-S1 fits: 400 total; R0 non-exact: 22; of which `R0 = S0 + 1 null variable`: **21**.
- Among the 21 `S0 + 1` fits: R1 exact in **3**, R2 exact in **0**.

## Output Tables

- `x2_per_fit.tsv`: per-fit metrics for R0, R1, R2, R3, evidence gap, S0+1 indicator, E1 min t^2 / price.
- `x2_by_cell.tsv`: exact, Hamming, F1, TP, FP and paired comparisons by setting.
- `x2_by_stratum_suite.tsv`: aggregated by stratum and suite.
- `x2_bootstrap_ci.tsv`: paired within-cell bootstrap 95% intervals.
- `x2_evidence_flagged.tsv`: evidence flag rate and rule performance inside flagged/unflagged fits.
- `x2_e1_predictor.tsv`: exact recovery stratified by Theory's E1 predictor `min t^2 > 2 * price`.
- `x2_strong_s1_s0plus1.tsv`: listing of strong-S1 fits where `R0 = S0 + 1`.

## Ambiguities for the Designers

1. **P2 denominator when `n(S2 nu=6) != 240`:** JOINT_PLAN §3 X2 writes `(W - L)/240 >= 0.02`. Here implemented as `(W - L) / N_primary >= 0.02` (identical when `N_primary = 240`), flagging when `N_primary != 240`.
2. **P1 boundary:** Holm-adjusted one-sided exact McNemar test is evaluated as `p_holm <= 0.05` (exact binomial probabilities are dyadic rationals so equality is unreachable).
3. **Tie-break S2 pool:** "all fresh S2 fits run" is implemented as the X2 S2 strata run (`S2 nu=6` plus `S2 nu=3.52` if tranche c is present), excluding tranche d (`S2_006, S2_056`, designated "X4 guard only" in §3 X1), and strict `< -0.05` (`mean(ham_R2 - ham_R1) < -0.05`) for "lower than R1's by more than 0.05".
4. **Bootstrap CI type:** JOINT_PLAN specifies 10,000 resamples within cell with seed 20261127 without naming percentile vs BCa; implemented as nonparametric percentile 95% CI `[q_0.025, q_0.975]` with shared within-cell resample indices across all contrasts.
5. **R3 island weighting & threshold:** Implemented with raw island `log_Z_r` (softmax-stabilized `w_r = exp(log_Z_r - max) / sum`), `pip_zhat = pip_r %*% w_r`, and strict threshold `pip_zhat > 0.5` (matching R0 and R2).
