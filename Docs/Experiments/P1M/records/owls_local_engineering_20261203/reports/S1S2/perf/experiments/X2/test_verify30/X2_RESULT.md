# X2 Decision Analysis Result

- **Records dir:** `/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_engine/verify/fits/patched` (detected format: `verify`)
- **Reps requested:** `all` | **Tranches:** `(none)` | **Settings:** `all`
- **Fits loaded:** 30 | **Terminal failures:** 0 (counted as empty selection for all rules)
- **Stratum counts:** S2 nu=6: 0 | strong S1: 4 | S2 nu=3.52: 4 | S1 weak: 3 | S2 low nu: 19
- **R3 (`pip_r`) availability:** 30 / 30 fits

## Decision

**Recommendation:** INCOMPLETE (primary S2 nu=6 and/or guard strong-S1 stratum absent; decision rule cannot fire)

## Pre-declared Tests and Guards (JOINT_PLAN.md §3 X2)

| Check | Stratum (n) | R1 (HPM) vs R0 | R1 Status | R2 (list-PIP MPM) vs R0 | R2 Status |
|---|---|---|---|---|---|
| **P1** (exact 1-sided McNemar, Holm family 0.05) | S2 nu=6 (0) | W=NA, L=NA, p_raw=NA, p_holm=NA | **UNTESTED** | W=NA, L=NA, p_raw=NA, p_holm=NA | **UNTESTED** |
| **P2** ((W-L)/N_primary >= 0.02) | S2 nu=6 (0) | (W-L)/0 = NA | **UNTESTED** | (W-L)/0 = NA | **UNTESTED** |
| **G1** (exact(rule) >= exact(R0)) | strong S1 (4) | 4 vs R0=4 (+0) | **PASS** | 4 vs R0=4 (+0) | **PASS** |
| **G2a** (mean dHam <= +0.05) | S2 nu=6 (0) | dHam = NA | **UNTESTED** | dHam = NA | **UNTESTED** |
| **G2b** (mean dHam <= +0.05) | strong S1 (4) | dHam = +0.0000 | **PASS** | dHam = +0.0000 | **PASS** |
| **G2c** (mean dHam <= +0.05) | S2 nu=3.52 (4) | dHam = +0.0000 | **PASS** | dHam = +0.0000 | **PASS** |
| **Overall Rule Pass** (P1 & P2 & G1 & G2) | — | — | **UNTESTED** | — | **UNTESTED** |

### Tie Rule

- Mean Hamming over all X2 S2 fits run (n = 4): R1 = 7.5000, R2 = 7.5000, R2 - R1 = +0.0000 (threshold: < -0.05 favours R2; otherwise R1).
- Tie-break outcome (if both pass): **R1**.

## Summary by Stratum and Suite

| Group | n | Exact R0 / R1 / R2 (/ R3) | Ham R0 / R1 / R2 (/ R3) | F1 R0 / R1 / R2 | R1-R0 (W, L, dHam) | R2-R0 (W, L, dHam) | EV flag (%) |
|---|---|---|---|---|---|---|---|
| S1_strong | 4 | 4 / 4 / 4 / 4 | 0.000 / 0.000 / 0.000 / 0.000 | 1.000 / 1.000 / 1.000 | 0, 0, +0.000 | 0, 0, +0.000 | 0 (0.0%) |
| S2_nu3.52 | 4 | 0 / 0 / 0 / 0 | 7.500 / 7.500 / 7.500 / 7.500 | 0.000 / 0.000 / 0.000 | 0, 0, +0.000 | 0, 0, +0.000 | 0 (0.0%) |
| S2_X2_pooled | 4 | 0 / 0 / 0 / 0 | 7.500 / 7.500 / 7.500 / 7.500 | 0.000 / 0.000 / 0.000 | 0, 0, +0.000 | 0, 0, +0.000 | 0 (0.0%) |
| feasible_pooled | 8 | 4 / 4 / 4 / 4 | 3.750 / 3.750 / 3.750 / 3.750 | 0.500 / 0.500 / 0.500 | 0, 0, +0.000 | 0, 0, +0.000 | 0 (0.0%) |
| S1_all | 7 | 4 / 4 / 4 / 4 | 4.000 / 4.000 / 4.000 / 4.000 | 0.623 / 0.623 / 0.623 | 0, 0, +0.000 | 0, 0, +0.000 | 0 (0.0%) |
| S2_all | 23 | 0 / 0 / 0 / 0 | 7.826 / 7.826 / 7.826 / 7.826 | 0.000 / 0.000 / 0.000 | 0, 0, +0.000 | 0, 0, +0.000 | 0 (0.0%) |
| all | 30 | 4 / 4 / 4 / 4 | 6.933 / 6.933 / 6.933 / 6.933 | 0.145 / 0.145 / 0.145 | 0, 0, +0.000 | 0, 0, +0.000 | 0 (0.0%) |
| S1_weak | 3 | 0 / 0 / 0 / 0 | 9.333 / 9.333 / 9.333 / 9.333 | 0.121 / 0.121 / 0.121 | 0, 0, +0.000 | 0, 0, +0.000 | 0 (0.0%) |
| S2_low_nu | 19 | 0 / 0 / 0 / 0 | 7.895 / 7.895 / 7.895 / 7.895 | 0.000 / 0.000 / 0.000 | 0, 0, +0.000 | 0, 0, +0.000 | 0 (0.0%) |

## Also Reported (No Decision)

### 1. Paired Within-Cell Bootstrap 95% Intervals (B = 10000, seed = 20261127)

| Group | Contrast | Metric | Estimate | 95% CI |
|---|---|---|---|---|
| S1_strong | R1-R0 | exact | +0.0000 | [+0.0000, +0.0000] |
| S1_strong | R2-R0 | exact | +0.0000 | [+0.0000, +0.0000] |
| S1_strong | R2-R1 | exact | +0.0000 | [+0.0000, +0.0000] |
| S1_strong | R1-R0 | hamming | +0.0000 | [+0.0000, +0.0000] |
| S1_strong | R2-R0 | hamming | +0.0000 | [+0.0000, +0.0000] |
| S1_strong | R2-R1 | hamming | +0.0000 | [+0.0000, +0.0000] |
| S1_strong | R3-R0 | exact | +0.0000 | [+0.0000, +0.0000] |
| S1_strong | R3-R0 | hamming | +0.0000 | [+0.0000, +0.0000] |
| S2_nu3.52 | R1-R0 | exact | +0.0000 | [+0.0000, +0.0000] |
| S2_nu3.52 | R2-R0 | exact | +0.0000 | [+0.0000, +0.0000] |
| S2_nu3.52 | R2-R1 | exact | +0.0000 | [+0.0000, +0.0000] |
| S2_nu3.52 | R1-R0 | hamming | +0.0000 | [+0.0000, +0.0000] |
| S2_nu3.52 | R2-R0 | hamming | +0.0000 | [+0.0000, +0.0000] |
| S2_nu3.52 | R2-R1 | hamming | +0.0000 | [+0.0000, +0.0000] |
| S2_nu3.52 | R3-R0 | exact | +0.0000 | [+0.0000, +0.0000] |
| S2_nu3.52 | R3-R0 | hamming | +0.0000 | [+0.0000, +0.0000] |
| S2_X2_pooled | R1-R0 | exact | +0.0000 | [+0.0000, +0.0000] |
| S2_X2_pooled | R2-R0 | exact | +0.0000 | [+0.0000, +0.0000] |
| S2_X2_pooled | R2-R1 | exact | +0.0000 | [+0.0000, +0.0000] |
| S2_X2_pooled | R1-R0 | hamming | +0.0000 | [+0.0000, +0.0000] |
| S2_X2_pooled | R2-R0 | hamming | +0.0000 | [+0.0000, +0.0000] |
| S2_X2_pooled | R2-R1 | hamming | +0.0000 | [+0.0000, +0.0000] |
| S2_X2_pooled | R3-R0 | exact | +0.0000 | [+0.0000, +0.0000] |
| S2_X2_pooled | R3-R0 | hamming | +0.0000 | [+0.0000, +0.0000] |
| all | R1-R0 | exact | +0.0000 | [+0.0000, +0.0000] |
| all | R2-R0 | exact | +0.0000 | [+0.0000, +0.0000] |
| all | R2-R1 | exact | +0.0000 | [+0.0000, +0.0000] |
| all | R1-R0 | hamming | +0.0000 | [+0.0000, +0.0000] |
| all | R2-R0 | hamming | +0.0000 | [+0.0000, +0.0000] |
| all | R2-R1 | hamming | +0.0000 | [+0.0000, +0.0000] |
| all | R3-R0 | exact | +0.0000 | [+0.0000, +0.0000] |
| all | R3-R0 | hamming | +0.0000 | [+0.0000, +0.0000] |

### 2. Evidence Flag Rate (raw gap `log_Z_list - log_Z > 1`) and Rules Inside Flagged Fits

- 0 evidence-flagged fits (`raw_gap > 1`) across all loaded records.

### 3. R3 (Zhat-Weighted MPM Over Four Islands from `pip_r`)

- Available on 30 / 30 fits. R3 differs from R0 in 0 fits (0.00%).
- Overall on R3-available fits: exact R0=4, R3=4 (R3 vs R0: W=0, L=0), R1=4, R2=4; mean Hamming R0=6.933, R3=6.933 (dHam=+0.0000), R1=6.933, R2=6.933.

### 4. Exact Recovery Given Theory E1 Predictor (`min t^2 > 2 * price`)

| Group | Predictor (`min t^2 > 2*price`) | n | Exact R0 (rate) | Exact R1 (rate) | Exact R2 (rate) | Exact R3 (rate) |
|---|---|---|---|---|---|---|
| all | YES | 8 | 4 (0.500) | 4 (0.500) | 4 (0.500) | 4 (0.500) |
| all | NO | 22 | 0 (0.000) | 0 (0.000) | 0 (0.000) | 0 (0.000) |
| S1_strong | YES | 4 | 4 (1.000) | 4 (1.000) | 4 (1.000) | 4 (1.000) |
| S1_strong | NO | 0 | 0 (NA) | 0 (NA) | 0 (NA) | NA |
| S2_nu3.52 | YES | 4 | 0 (0.000) | 0 (0.000) | 0 (0.000) | 0 (0.000) |
| S2_nu3.52 | NO | 0 | 0 (NA) | 0 (NA) | 0 (NA) | NA |
| S2_nu3.52_n50_bt1_or_rho0 | YES | 2 | 0 (0.000) | 0 (0.000) | 0 (0.000) | 0 (0.000) |
| S2_nu3.52_n50_bt1_or_rho0 | NO | 0 | 0 (NA) | 0 (NA) | 0 (NA) | NA |
| S2_nu3.52_n100_bt1_or_rho0 | YES | 2 | 0 (0.000) | 0 (0.000) | 0 (0.000) | 0 (0.000) |
| S2_nu3.52_n100_bt1_or_rho0 | NO | 0 | 0 (NA) | 0 (NA) | 0 (NA) | NA |

### 5. Strong-S1 `S0 + 1` Cases (ASI Gap of §1)

- Strong-S1 fits: 4 total; R0 non-exact: 0; of which `R0 = S0 + 1 null variable`: **0**.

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
