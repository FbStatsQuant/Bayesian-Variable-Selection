# X2 Decision Analysis Result

- **Records dir:** `/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/smcbvs` (detected format: `records`)
- **Reps requested:** `1-100` | **Tranches:** `a,b` | **Settings:** `(default)`
- **Fits loaded:** 1600 / 1600 expected (missing: 0) | **Terminal failures:** 0 (counted as empty selection for all rules)
- **Stratum counts:** S2 nu=6: 1200 | strong S1: 400 | S2 nu=3.52: 0
- **R3 (`pip_r`) availability:** 0 / 1600 fits

## Decision

**Recommendation:** Option 1b: recommend R2 (list-PIP MPM) via Hamming tie-break [NOTE: tranche c absent; G2 at S2 nu=3.52 is UNTESTED]

## Pre-declared Tests and Guards (JOINT_PLAN.md §3 X2)

| Check | Stratum (n) | R1 (HPM) vs R0 | R1 Status | R2 (list-PIP MPM) vs R0 | R2 Status |
|---|---|---|---|---|---|
| **P1** (exact 1-sided McNemar, Holm family 0.05) | S2 nu=6 (1200) | W=72, L=19, p_raw=9.836e-09, p_holm=9.836e-09 | **PASS** | W=60, L=6, p_raw=1.363e-12, p_holm=2.726e-12 | **PASS** |
| **P2** ((W-L)/N_primary >= 0.02) | S2 nu=6 (1200) | (W-L)/1200 = +0.0442 [n!=240] | **PASS** | (W-L)/1200 = +0.0450 [n!=240] | **PASS** |
| **G1** (exact(rule) >= exact(R0)) | strong S1 (400) | 380 vs R0=378 (+2) | **PASS** | 378 vs R0=378 (+0) | **PASS** |
| **G2a** (mean dHam <= +0.05) | S2 nu=6 (1200) | dHam = -0.2242 | **PASS** | dHam = -0.3517 | **PASS** |
| **G2b** (mean dHam <= +0.05) | strong S1 (400) | dHam = -0.0050 | **PASS** | dHam = +0.0000 | **PASS** |
| **G2c** (mean dHam <= +0.05) | S2 nu=3.52 (0) | dHam = NA | **UNTESTED** | dHam = NA | **UNTESTED** |
| **Overall Rule Pass** (P1 & P2 & G1 & G2) | — | — | **PASS** | — | **PASS** |

### Tie Rule

- Mean Hamming over all X2 S2 fits run (n = 1200): R1 = 2.0875, R2 = 1.9600, R2 - R1 = -0.1275 (threshold: < -0.05 favours R2; otherwise R1).
- Tie-break outcome (if both pass): **R2**.

## Summary by Stratum and Suite

| Group | n | Exact R0 / R1 / R2 (/ R3) | Ham R0 / R1 / R2 (/ R3) | F1 R0 / R1 / R2 | R1-R0 (W, L, dHam) | R2-R0 (W, L, dHam) | EV flag (%) |
|---|---|---|---|---|---|---|---|
| S2_nu6 | 1200 | 523 / 576 / 577 | 2.312 / 2.087 / 1.960 | 0.752 / 0.771 / 0.791 | 72, 19, -0.224 | 60, 6, -0.352 | 238 (19.8%) |
| S1_strong | 400 | 378 / 380 / 378 | 0.055 / 0.050 / 0.055 | 0.997 / 0.998 / 0.997 | 3, 1, -0.005 | 0, 0, +0.000 | 0 (0.0%) |
| S2_X2_pooled | 1200 | 523 / 576 / 577 | 2.312 / 2.087 / 1.960 | 0.752 / 0.771 / 0.791 | 72, 19, -0.224 | 60, 6, -0.352 | 238 (19.8%) |
| feasible_pooled | 1600 | 901 / 956 / 955 | 1.748 / 1.578 / 1.484 | 0.814 / 0.827 / 0.842 | 75, 20, -0.169 | 60, 6, -0.264 | 238 (14.9%) |
| S1_all | 400 | 378 / 380 / 378 | 0.055 / 0.050 / 0.055 | 0.997 / 0.998 / 0.997 | 3, 1, -0.005 | 0, 0, +0.000 | 0 (0.0%) |
| S2_all | 1200 | 523 / 576 / 577 | 2.312 / 2.087 / 1.960 | 0.752 / 0.771 / 0.791 | 72, 19, -0.224 | 60, 6, -0.352 | 238 (19.8%) |
| all | 1600 | 901 / 956 / 955 | 1.748 / 1.578 / 1.484 | 0.814 / 0.827 / 0.842 | 75, 20, -0.169 | 60, 6, -0.264 | 238 (14.9%) |

## Also Reported (No Decision)

### 1. Paired Within-Cell Bootstrap 95% Intervals (B = 10000, seed = 20261127)

| Group | Contrast | Metric | Estimate | 95% CI |
|---|---|---|---|---|
| S2_nu6 | R1-R0 | exact | +0.0442 | [+0.0300, +0.0592] |
| S2_nu6 | R2-R0 | exact | +0.0450 | [+0.0333, +0.0583] |
| S2_nu6 | R2-R1 | exact | +0.0008 | [-0.0100, +0.0117] |
| S2_nu6 | R1-R0 | hamming | -0.2242 | [-0.3233, -0.1341] |
| S2_nu6 | R2-R0 | hamming | -0.3517 | [-0.4492, -0.2642] |
| S2_nu6 | R2-R1 | hamming | -0.1275 | [-0.1750, -0.0842] |
| S1_strong | R1-R0 | exact | +0.0050 | [-0.0050, +0.0150] |
| S1_strong | R2-R0 | exact | +0.0000 | [+0.0000, +0.0000] |
| S1_strong | R2-R1 | exact | -0.0050 | [-0.0150, +0.0050] |
| S1_strong | R1-R0 | hamming | -0.0050 | [-0.0150, +0.0050] |
| S1_strong | R2-R0 | hamming | +0.0000 | [+0.0000, +0.0000] |
| S1_strong | R2-R1 | hamming | +0.0050 | [-0.0050, +0.0150] |
| S2_X2_pooled | R1-R0 | exact | +0.0442 | [+0.0300, +0.0592] |
| S2_X2_pooled | R2-R0 | exact | +0.0450 | [+0.0333, +0.0583] |
| S2_X2_pooled | R2-R1 | exact | +0.0008 | [-0.0100, +0.0117] |
| S2_X2_pooled | R1-R0 | hamming | -0.2242 | [-0.3233, -0.1341] |
| S2_X2_pooled | R2-R0 | hamming | -0.3517 | [-0.4492, -0.2642] |
| S2_X2_pooled | R2-R1 | hamming | -0.1275 | [-0.1750, -0.0842] |
| all | R1-R0 | exact | +0.0344 | [+0.0238, +0.0462] |
| all | R2-R0 | exact | +0.0338 | [+0.0250, +0.0437] |
| all | R2-R1 | exact | -0.0006 | [-0.0094, +0.0081] |
| all | R1-R0 | hamming | -0.1694 | [-0.2437, -0.1019] |
| all | R2-R0 | hamming | -0.2637 | [-0.3369, -0.1981] |
| all | R2-R1 | hamming | -0.0944 | [-0.1306, -0.0619] |

### 2. Evidence Flag Rate (raw gap `log_Z_list - log_Z > 1`) and Rules Inside Flagged Fits

| Group | Flagged / Total (Rate) | Exact R0 / R1 / R2 (/ R3) | Ham R0 / R1 / R2 | R1-R0 W, L | R2-R0 W, L |
|---|---|---|---|---|---|
| S2_nu6 | 238 / 1200 (19.83%) | 159 / 198 / 197 | 1.756 / 0.282 / 0.223 | 45, 6 | 41, 3 |
| all | 238 / 1600 (14.88%) | 159 / 198 / 197 | 1.756 / 0.282 / 0.223 | 45, 6 | 41, 3 |

### 3. R3 (Zhat-Weighted MPM Over Four Islands from `pip_r`)

- **Unavailable** (`extra$pip_r` is not present in these records; degrades gracefully).

### 4. Exact Recovery Given Theory E1 Predictor (`min t^2 > 2 * price`)

- Skipped (`--skip-e1` was set).

### 5. Strong-S1 `S0 + 1` Cases (ASI Gap of §1)

- Strong-S1 fits: 400 total; R0 non-exact: 22; of which `R0 = S0 + 1 null variable`: **21**.
- Among the 21 `S0 + 1` fits: R1 exact in **3**, R2 exact in **0**.

## Output Tables

- `x2_per_fit.tsv`: per-fit metrics for R0, R1, R2, R3, evidence gap, S0+1 indicator, E1 min t^2 / price.
- `x2_by_cell.tsv`: exact, Hamming, F1, TP, FP and paired comparisons by setting.
- `x2_by_stratum_suite.tsv`: aggregated by stratum and suite.
- `x2_bootstrap_ci.tsv`: paired within-cell bootstrap 95% intervals.
- `x2_evidence_flagged.tsv`: evidence flag rate and rule performance inside flagged/unflagged fits.
- `x2_strong_s1_s0plus1.tsv`: listing of strong-S1 fits where `R0 = S0 + 1`.

## Ambiguities for the Designers

1. **P2 denominator when `n(S2 nu=6) != 240`:** JOINT_PLAN §3 X2 writes `(W - L)/240 >= 0.02`. Here implemented as `(W - L) / N_primary >= 0.02` (identical when `N_primary = 240`), flagging when `N_primary != 240`.
2. **P1 boundary:** Holm-adjusted one-sided exact McNemar test is evaluated as `p_holm <= 0.05` (exact binomial probabilities are dyadic rationals so equality is unreachable).
3. **Tie-break S2 pool:** "all fresh S2 fits run" is implemented as the X2 S2 strata run (`S2 nu=6` plus `S2 nu=3.52` if tranche c is present), excluding tranche d (`S2_006, S2_056`, designated "X4 guard only" in §3 X1), and strict `< -0.05` (`mean(ham_R2 - ham_R1) < -0.05`) for "lower than R1's by more than 0.05".
4. **Bootstrap CI type:** JOINT_PLAN specifies 10,000 resamples within cell with seed 20261127 without naming percentile vs BCa; implemented as nonparametric percentile 95% CI `[q_0.025, q_0.975]` with shared within-cell resample indices across all contrasts.
5. **R3 island weighting & threshold:** Implemented with raw island `log_Z_r` (softmax-stabilized `w_r = exp(log_Z_r - max) / sum`), `pip_zhat = pip_r %*% w_r`, and strict threshold `pip_zhat > 0.5` (matching R0 and R2).
