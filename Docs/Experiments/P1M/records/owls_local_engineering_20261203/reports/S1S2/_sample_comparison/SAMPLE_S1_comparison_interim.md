# S1 comparison: SMC-BVS vs Lasso (CV), SCAD, BAS (MC3), SuSiE

**INTERIM — reps 1–25, 0–1 (total 4) shared reps per cell**

- Snapshot: 2026-11-27T02:09:07Z (build time, UTC).
- SMC-BVS records: `/home/fb31/Bayesian-Variable-Selection/_local/engineering/staging/S1_interim_20261127T014708Z/smcbvs`
- Benchmark records: `/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/<method>/S1_XX/rep_RRR.json`
- Pending list (SMC-BVS reps being rerun): `/home/fb31/Bayesian-Variable-Selection/_local/engineering/staging/S1_interim_20261127T014708Z/pending.tsv` (2 reps in range: S1_08 rep 12, S1_08 rep 17)
- Newest record per method: SMC-BVS 2026-11-27 00:18Z; Lasso (CV) 2026-11-25 20:04Z; SCAD 2026-11-25 20:05Z; BAS (MC3) 2026-11-25 22:48Z; SuSiE 2026-11-25 22:47Z
- md5 rule: **--no-strict-md5 — PLUMBING TEST ONLY**: md5 mismatches are admitted (and listed); numbers are NOT a valid comparison.
- Record self-consistency: 414 of 414 finished records have TP/FP/FN/success fields that agree with `selected` vs `support`.

## Counting rules

- **Per-method tables and all four figures:** every rep in range with a record. A *failed or timeout* record counts as a failure with Ŝ = ∅ (TP = FP = 0, FN = s0, F1 = 0, not exact). Missing and pending reps are left out, so the denominator `n` can differ by method.
- **Paired tables:** SHARED reps only — a rep enters only if *every* method has a *finished* (status ok) record for it and all benchmark data_md5 equal the SMC-BVS md5. Failed records never enter the paired tables.
- Exact recovery = Ŝ == S0 (MPM for SMC-BVS). Hamming = |Ŝ Δ S0| = FP + FN. F1 = 2TP/(2TP+FP+FN) per fit. Precision and recall in the PR figure are pooled over the reps of a cell (ΣTP/Σ|Ŝ|, ΣTP/Σs0).
- Wins/ties/losses are from SMC-BVS's side. McNemar = exact two-sided binomial test on the discordant pairs (wins vs losses); the Hamming sign test is the same test on Hamming wins vs losses. — = no discordant pairs. Pooled rows sum over the settings in the group (reps are independent across settings).

## Coverage per setting

Cells: records counted in the per-method tables (of 25 reps in range).

| setting | SMC-BVS | Lasso (CV) | SCAD | BAS (MC3) | SuSiE | n_shared |
|---|---|---|---|---|---|---|
| S1_01 | 25 (0 failed) | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 |
| S1_02 | 25 (0 failed) | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 |
| S1_03 | 25 (0 failed) | 1 (0 failed), 24 missing, 1 md5≠ | 1 (0 failed), 24 missing, 1 md5≠ | 1 (0 failed), 24 missing, 1 md5≠ | 1 (0 failed), 24 missing, 1 md5≠ | 1 |
| S1_04 | 25 (0 failed) | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 |
| S1_05 | 25 (0 failed) | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 |
| S1_06 | 25 (0 failed) | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 |
| S1_07 | 25 (0 failed) | 1 (0 failed), 24 missing, 1 md5≠ | 1 (0 failed), 24 missing, 1 md5≠ | 1 (0 failed), 24 missing, 1 md5≠ | 1 (0 failed), 24 missing, 1 md5≠ | 1 |
| S1_08 | 23 (0 failed), 2 pending | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 |
| S1_09 | 25 (0 failed) | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 |
| S1_10 | 25 (0 failed) | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 |
| S1_11 | 25 (0 failed) | 1 (0 failed), 24 missing, 1 md5≠ | 1 (0 failed), 24 missing, 1 md5≠ | 1 (0 failed), 24 missing, 1 md5≠ | 1 (0 failed), 24 missing, 1 md5≠ | 1 |
| S1_12 | 25 (0 failed) | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 |
| S1_13 | 25 (0 failed) | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 |
| S1_14 | 25 (0 failed) | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 |
| S1_15 | 25 (0 failed) | 1 (0 failed), 24 missing, 1 md5≠ | 1 (0 failed), 24 missing, 1 md5≠ | 1 (0 failed), 24 missing, 1 md5≠ | 1 (0 failed), 24 missing, 1 md5≠ | 1 |
| S1_16 | 25 (0 failed) | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 (0 failed), 25 missing | 0 |

## Per-method results (failed = Ŝ = ∅)

### Exact recovery: successes / n (per 100) [Wilson 95%]

| Setting | SMC-BVS | Lasso (CV) | SCAD | BAS (MC3) | SuSiE |
|---|---|---|---|---|---|
| S1_01 (n=500, p=500, SNR=0.5) | 0/25 (0) [0, 13] | — | — | — | — |
| S1_02 (n=500, p=500, SNR=1) | 0/25 (0) [0, 13] | — | — | — | — |
| S1_03 (n=500, p=500, SNR=2) | 23/25 (92) [75, 98] | 0/1 (0) [0, 79] | 0/1 (0) [0, 79] | 1/1 (100) [21, 100] | 0/1 (0) [0, 79] |
| S1_04 (n=500, p=500, SNR=3) | 24/25 (96) [80, 99] | — | — | — | — |
| S1_05 (n=500, p=5000, SNR=0.5) | 0/25 (0) [0, 13] | — | — | — | — |
| S1_06 (n=500, p=5000, SNR=1) | 0/25 (0) [0, 13] | — | — | — | — |
| S1_07 (n=500, p=5000, SNR=2) | 23/25 (92) [75, 98] | 0/1 (0) [0, 79] | 0/1 (0) [0, 79] | 0/1 (0) [0, 79] | 1/1 (100) [21, 100] |
| S1_08 (n=500, p=5000, SNR=3) | 21/23 (91) [73, 98] | — | — | — | — |
| S1_09 (n=1000, p=500, SNR=0.5) | 0/25 (0) [0, 13] | — | — | — | — |
| S1_10 (n=1000, p=500, SNR=1) | 0/25 (0) [0, 13] | — | — | — | — |
| S1_11 (n=1000, p=500, SNR=2) | 25/25 (100) [87, 100] | 0/1 (0) [0, 79] | 0/1 (0) [0, 79] | 1/1 (100) [21, 100] | 0/1 (0) [0, 79] |
| S1_12 (n=1000, p=500, SNR=3) | 24/25 (96) [80, 99] | — | — | — | — |
| S1_13 (n=1000, p=5000, SNR=0.5) | 0/25 (0) [0, 13] | — | — | — | — |
| S1_14 (n=1000, p=5000, SNR=1) | 0/25 (0) [0, 13] | — | — | — | — |
| S1_15 (n=1000, p=5000, SNR=2) | 24/25 (96) [80, 99] | 0/1 (0) [0, 79] | 0/1 (0) [0, 79] | 1/1 (100) [21, 100] | 0/1 (0) [0, 79] |
| S1_16 (n=1000, p=5000, SNR=3) | 25/25 (100) [87, 100] | — | — | — | — |
| **SNR = 0.5** | 0/100 (0) [0, 4] | — | — | — | — |
| **SNR = 1** | 0/100 (0) [0, 4] | — | — | — | — |
| **SNR = 2** | 95/100 (95) [89, 98] | 0/4 (0) [0, 49] | 0/4 (0) [0, 49] | 3/4 (75) [30, 95] | 1/4 (25) [5, 70] |
| **SNR = 3** | 94/98 (96) [90, 98] | — | — | — | — |
| **n = 500, p = 500** | 47/100 (47) [38, 57] | 0/1 (0) [0, 79] | 0/1 (0) [0, 79] | 1/1 (100) [21, 100] | 0/1 (0) [0, 79] |
| **n = 500, p = 5000** | 44/98 (45) [35, 55] | 0/1 (0) [0, 79] | 0/1 (0) [0, 79] | 0/1 (0) [0, 79] | 1/1 (100) [21, 100] |
| **n = 1000, p = 500** | 49/100 (49) [39, 59] | 0/1 (0) [0, 79] | 0/1 (0) [0, 79] | 1/1 (100) [21, 100] | 0/1 (0) [0, 79] |
| **n = 1000, p = 5000** | 49/100 (49) [39, 59] | 0/1 (0) [0, 79] | 0/1 (0) [0, 79] | 1/1 (100) [21, 100] | 0/1 (0) [0, 79] |
| **all S1** | 189/398 (47) [43, 52] | 0/4 (0) [0, 49] | 0/4 (0) [0, 49] | 3/4 (75) [30, 95] | 1/4 (25) [5, 70] |

### Mean F1 (± SE)

| Setting | SMC-BVS | Lasso (CV) | SCAD | BAS (MC3) | SuSiE |
|---|---|---|---|---|---|
| S1_01 (n=500, p=500, SNR=0.5) | 0.051 ± 0.017 | — | — | — | — |
| S1_02 (n=500, p=500, SNR=1) | 0.295 ± 0.031 | — | — | — | — |
| S1_03 (n=500, p=500, SNR=2) | 0.996 ± 0.003 | 0.435 ± — | 0.800 ± — | 1.000 ± — | 0.333 ± — |
| S1_04 (n=500, p=500, SNR=3) | 0.998 ± 0.002 | — | — | — | — |
| S1_05 (n=500, p=5000, SNR=0.5) | 0.007 ± 0.007 | — | — | — | — |
| S1_06 (n=500, p=5000, SNR=1) | 0.302 ± 0.035 | — | — | — | — |
| S1_07 (n=500, p=5000, SNR=2) | 0.996 ± 0.003 | 0.172 ± — | 0.408 ± — | 0.952 ± — | 1.000 ± — |
| S1_08 (n=500, p=5000, SNR=3) | 0.996 ± 0.003 | — | — | — | — |
| S1_09 (n=1000, p=500, SNR=0.5) | 0.029 ± 0.014 | — | — | — | — |
| S1_10 (n=1000, p=500, SNR=1) | 0.379 ± 0.038 | — | — | — | — |
| S1_11 (n=1000, p=500, SNR=2) | 1.000 ± 0.000 | 0.600 ± — | 0.769 ± — | 1.000 ± — | 0.824 ± — |
| S1_12 (n=1000, p=500, SNR=3) | 0.998 ± 0.002 | — | — | — | — |
| S1_13 (n=1000, p=5000, SNR=0.5) | 0.022 ± 0.012 | — | — | — | — |
| S1_14 (n=1000, p=5000, SNR=1) | 0.367 ± 0.040 | — | — | — | — |
| S1_15 (n=1000, p=5000, SNR=2) | 0.996 ± 0.004 | 0.364 ± — | 0.148 ± — | 1.000 ± — | 0.889 ± — |
| S1_16 (n=1000, p=5000, SNR=3) | 1.000 ± 0.000 | — | — | — | — |
| **SNR = 0.5** | 0.027 ± 0.007 | — | — | — | — |
| **SNR = 1** | 0.336 ± 0.018 | — | — | — | — |
| **SNR = 2** | 0.997 ± 0.001 | 0.393 ± 0.089 | 0.531 ± 0.156 | 0.988 ± 0.012 | 0.761 ± 0.147 |
| **SNR = 3** | 0.998 ± 0.001 | — | — | — | — |
| **n = 500, p = 500** | 0.585 ± 0.043 | 0.435 ± — | 0.800 ± — | 1.000 ± — | 0.333 ± — |
| **n = 500, p = 5000** | 0.567 ± 0.045 | 0.172 ± — | 0.408 ± — | 0.952 ± — | 1.000 ± — |
| **n = 1000, p = 500** | 0.601 ± 0.043 | 0.600 ± — | 0.769 ± — | 1.000 ± — | 0.824 ± — |
| **n = 1000, p = 5000** | 0.596 ± 0.043 | 0.364 ± — | 0.148 ± — | 1.000 ± — | 0.889 ± — |
| **all S1** | 0.587 ± 0.022 | 0.393 ± 0.089 | 0.531 ± 0.156 | 0.988 ± 0.012 | 0.761 ± 0.147 |

### Mean FP (± SE)

| Setting | SMC-BVS | Lasso (CV) | SCAD | BAS (MC3) | SuSiE |
|---|---|---|---|---|---|
| S1_01 (n=500, p=500, SNR=0.5) | 0.00 ± 0.00 | — | — | — | — |
| S1_02 (n=500, p=500, SNR=1) | 0.00 ± 0.00 | — | — | — | — |
| S1_03 (n=500, p=500, SNR=2) | 0.08 ± 0.06 | 26.00 ± — | 5.00 ± — | 0.00 ± — | 0.00 ± — |
| S1_04 (n=500, p=500, SNR=3) | 0.04 ± 0.04 | — | — | — | — |
| S1_05 (n=500, p=5000, SNR=0.5) | 0.00 ± 0.00 | — | — | — | — |
| S1_06 (n=500, p=5000, SNR=1) | 0.00 ± 0.00 | — | — | — | — |
| S1_07 (n=500, p=5000, SNR=2) | 0.08 ± 0.06 | 75.00 ± — | 29.00 ± — | 1.00 ± — | 0.00 ± — |
| S1_08 (n=500, p=5000, SNR=3) | 0.09 ± 0.06 | — | — | — | — |
| S1_09 (n=1000, p=500, SNR=0.5) | 0.00 ± 0.00 | — | — | — | — |
| S1_10 (n=1000, p=500, SNR=1) | 0.08 ± 0.06 | — | — | — | — |
| S1_11 (n=1000, p=500, SNR=2) | 0.00 ± 0.00 | 11.00 ± — | 6.00 ± — | 0.00 ± — | 0.00 ± — |
| S1_12 (n=1000, p=500, SNR=3) | 0.04 ± 0.04 | — | — | — | — |
| S1_13 (n=1000, p=5000, SNR=0.5) | 0.04 ± 0.04 | — | — | — | — |
| S1_14 (n=1000, p=5000, SNR=1) | 0.00 ± 0.00 | — | — | — | — |
| S1_15 (n=1000, p=5000, SNR=2) | 0.08 ± 0.08 | 26.00 ± — | 115.00 ± — | 0.00 ± — | 0.00 ± — |
| S1_16 (n=1000, p=5000, SNR=3) | 0.00 ± 0.00 | — | — | — | — |
| **SNR = 0.5** | 0.01 ± 0.01 | — | — | — | — |
| **SNR = 1** | 0.02 ± 0.01 | — | — | — | — |
| **SNR = 2** | 0.06 ± 0.03 | 34.50 ± 13.96 | 38.75 ± 26.01 | 0.25 ± 0.25 | 0.00 ± 0.00 |
| **SNR = 3** | 0.04 ± 0.02 | — | — | — | — |
| **n = 500, p = 500** | 0.03 ± 0.02 | 26.00 ± — | 5.00 ± — | 0.00 ± — | 0.00 ± — |
| **n = 500, p = 5000** | 0.04 ± 0.02 | 75.00 ± — | 29.00 ± — | 1.00 ± — | 0.00 ± — |
| **n = 1000, p = 500** | 0.03 ± 0.02 | 11.00 ± — | 6.00 ± — | 0.00 ± — | 0.00 ± — |
| **n = 1000, p = 5000** | 0.03 ± 0.02 | 26.00 ± — | 115.00 ± — | 0.00 ± — | 0.00 ± — |
| **all S1** | 0.03 ± 0.01 | 34.50 ± 13.96 | 38.75 ± 26.01 | 0.25 ± 0.25 | 0.00 ± 0.00 |

### Mean FN (± SE)

| Setting | SMC-BVS | Lasso (CV) | SCAD | BAS (MC3) | SuSiE |
|---|---|---|---|---|---|
| S1_01 (n=500, p=500, SNR=0.5) | 9.72 ± 0.09 | — | — | — | — |
| S1_02 (n=500, p=500, SNR=1) | 8.16 ± 0.25 | — | — | — | — |
| S1_03 (n=500, p=500, SNR=2) | 0.00 ± 0.00 | 0.00 ± — | 0.00 ± — | 0.00 ± — | 8.00 ± — |
| S1_04 (n=500, p=500, SNR=3) | 0.00 ± 0.00 | — | — | — | — |
| S1_05 (n=500, p=5000, SNR=0.5) | 9.96 ± 0.04 | — | — | — | — |
| S1_06 (n=500, p=5000, SNR=1) | 8.08 ± 0.29 | — | — | — | — |
| S1_07 (n=500, p=5000, SNR=2) | 0.00 ± 0.00 | 2.00 ± — | 0.00 ± — | 0.00 ± — | 0.00 ± — |
| S1_08 (n=500, p=5000, SNR=3) | 0.00 ± 0.00 | — | — | — | — |
| S1_09 (n=1000, p=500, SNR=0.5) | 9.84 ± 0.07 | — | — | — | — |
| S1_10 (n=1000, p=500, SNR=1) | 7.44 ± 0.36 | — | — | — | — |
| S1_11 (n=1000, p=500, SNR=2) | 0.00 ± 0.00 | 1.00 ± — | 0.00 ± — | 0.00 ± — | 3.00 ± — |
| S1_12 (n=1000, p=500, SNR=3) | 0.00 ± 0.00 | — | — | — | — |
| S1_13 (n=1000, p=5000, SNR=0.5) | 9.88 ± 0.07 | — | — | — | — |
| S1_14 (n=1000, p=5000, SNR=1) | 7.56 ± 0.34 | — | — | — | — |
| S1_15 (n=1000, p=5000, SNR=2) | 0.00 ± 0.00 | 2.00 ± — | 0.00 ± — | 0.00 ± — | 2.00 ± — |
| S1_16 (n=1000, p=5000, SNR=3) | 0.00 ± 0.00 | — | — | — | — |
| **SNR = 0.5** | 9.85 ± 0.04 | — | — | — | — |
| **SNR = 1** | 7.81 ± 0.16 | — | — | — | — |
| **SNR = 2** | 0.00 ± 0.00 | 1.25 ± 0.48 | 0.00 ± 0.00 | 0.00 ± 0.00 | 3.25 ± 1.70 |
| **SNR = 3** | 0.00 ± 0.00 | — | — | — | — |
| **n = 500, p = 500** | 4.47 ± 0.46 | 0.00 ± — | 0.00 ± — | 0.00 ± — | 8.00 ± — |
| **n = 500, p = 5000** | 4.60 ± 0.47 | 2.00 ± — | 0.00 ± — | 0.00 ± — | 0.00 ± — |
| **n = 1000, p = 500** | 4.32 ± 0.45 | 1.00 ± — | 0.00 ± — | 0.00 ± — | 3.00 ± — |
| **n = 1000, p = 5000** | 4.36 ± 0.45 | 2.00 ± — | 0.00 ± — | 0.00 ± — | 2.00 ± — |
| **all S1** | 4.44 ± 0.23 | 1.25 ± 0.48 | 0.00 ± 0.00 | 0.00 ± 0.00 | 3.25 ± 1.70 |

## Paired comparison on shared reps (SMC-BVS vs each method)

Exact W/T/L: W = SMC-BVS exact and the other not. Hamming W/T/L: W = SMC-BVS has the smaller |Ŝ Δ S0|.

### SMC-BVS vs Lasso (CV)

| Setting | n_shared | exact (SMC / other) | exact W/T/L | McNemar p | Hamming W/T/L | sign p | mean Hamming SMC | mean Hamming other |
|---|---|---|---|---|---|---|---|---|
| S1_01 (n=500, p=500, SNR=0.5) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_02 (n=500, p=500, SNR=1) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_03 (n=500, p=500, SNR=2) | 1 | 1 / 0 | 1/0/0 | 1.000 | 1/0/0 | 1.000 | 0.00 | 26.00 |
| S1_04 (n=500, p=500, SNR=3) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_05 (n=500, p=5000, SNR=0.5) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_06 (n=500, p=5000, SNR=1) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_07 (n=500, p=5000, SNR=2) | 1 | 1 / 0 | 1/0/0 | 1.000 | 1/0/0 | 1.000 | 0.00 | 77.00 |
| S1_08 (n=500, p=5000, SNR=3) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_09 (n=1000, p=500, SNR=0.5) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_10 (n=1000, p=500, SNR=1) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_11 (n=1000, p=500, SNR=2) | 1 | 1 / 0 | 1/0/0 | 1.000 | 1/0/0 | 1.000 | 0.00 | 12.00 |
| S1_12 (n=1000, p=500, SNR=3) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_13 (n=1000, p=5000, SNR=0.5) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_14 (n=1000, p=5000, SNR=1) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_15 (n=1000, p=5000, SNR=2) | 1 | 1 / 0 | 1/0/0 | 1.000 | 1/0/0 | 1.000 | 0.00 | 28.00 |
| S1_16 (n=1000, p=5000, SNR=3) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| **SNR = 0.5** | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| **SNR = 1** | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| **SNR = 2** | 4 | 4 / 0 | 4/0/0 | 0.125 | 4/0/0 | 0.125 | 0.00 | 35.75 |
| **SNR = 3** | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| **n = 500, p = 500** | 1 | 1 / 0 | 1/0/0 | 1.000 | 1/0/0 | 1.000 | 0.00 | 26.00 |
| **n = 500, p = 5000** | 1 | 1 / 0 | 1/0/0 | 1.000 | 1/0/0 | 1.000 | 0.00 | 77.00 |
| **n = 1000, p = 500** | 1 | 1 / 0 | 1/0/0 | 1.000 | 1/0/0 | 1.000 | 0.00 | 12.00 |
| **n = 1000, p = 5000** | 1 | 1 / 0 | 1/0/0 | 1.000 | 1/0/0 | 1.000 | 0.00 | 28.00 |
| **all S1** | 4 | 4 / 0 | 4/0/0 | 0.125 | 4/0/0 | 0.125 | 0.00 | 35.75 |

### SMC-BVS vs SCAD

| Setting | n_shared | exact (SMC / other) | exact W/T/L | McNemar p | Hamming W/T/L | sign p | mean Hamming SMC | mean Hamming other |
|---|---|---|---|---|---|---|---|---|
| S1_01 (n=500, p=500, SNR=0.5) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_02 (n=500, p=500, SNR=1) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_03 (n=500, p=500, SNR=2) | 1 | 1 / 0 | 1/0/0 | 1.000 | 1/0/0 | 1.000 | 0.00 | 5.00 |
| S1_04 (n=500, p=500, SNR=3) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_05 (n=500, p=5000, SNR=0.5) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_06 (n=500, p=5000, SNR=1) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_07 (n=500, p=5000, SNR=2) | 1 | 1 / 0 | 1/0/0 | 1.000 | 1/0/0 | 1.000 | 0.00 | 29.00 |
| S1_08 (n=500, p=5000, SNR=3) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_09 (n=1000, p=500, SNR=0.5) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_10 (n=1000, p=500, SNR=1) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_11 (n=1000, p=500, SNR=2) | 1 | 1 / 0 | 1/0/0 | 1.000 | 1/0/0 | 1.000 | 0.00 | 6.00 |
| S1_12 (n=1000, p=500, SNR=3) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_13 (n=1000, p=5000, SNR=0.5) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_14 (n=1000, p=5000, SNR=1) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_15 (n=1000, p=5000, SNR=2) | 1 | 1 / 0 | 1/0/0 | 1.000 | 1/0/0 | 1.000 | 0.00 | 115.00 |
| S1_16 (n=1000, p=5000, SNR=3) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| **SNR = 0.5** | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| **SNR = 1** | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| **SNR = 2** | 4 | 4 / 0 | 4/0/0 | 0.125 | 4/0/0 | 0.125 | 0.00 | 38.75 |
| **SNR = 3** | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| **n = 500, p = 500** | 1 | 1 / 0 | 1/0/0 | 1.000 | 1/0/0 | 1.000 | 0.00 | 5.00 |
| **n = 500, p = 5000** | 1 | 1 / 0 | 1/0/0 | 1.000 | 1/0/0 | 1.000 | 0.00 | 29.00 |
| **n = 1000, p = 500** | 1 | 1 / 0 | 1/0/0 | 1.000 | 1/0/0 | 1.000 | 0.00 | 6.00 |
| **n = 1000, p = 5000** | 1 | 1 / 0 | 1/0/0 | 1.000 | 1/0/0 | 1.000 | 0.00 | 115.00 |
| **all S1** | 4 | 4 / 0 | 4/0/0 | 0.125 | 4/0/0 | 0.125 | 0.00 | 38.75 |

### SMC-BVS vs BAS (MC3)

| Setting | n_shared | exact (SMC / other) | exact W/T/L | McNemar p | Hamming W/T/L | sign p | mean Hamming SMC | mean Hamming other |
|---|---|---|---|---|---|---|---|---|
| S1_01 (n=500, p=500, SNR=0.5) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_02 (n=500, p=500, SNR=1) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_03 (n=500, p=500, SNR=2) | 1 | 1 / 1 | 0/1/0 | — | 0/1/0 | — | 0.00 | 0.00 |
| S1_04 (n=500, p=500, SNR=3) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_05 (n=500, p=5000, SNR=0.5) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_06 (n=500, p=5000, SNR=1) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_07 (n=500, p=5000, SNR=2) | 1 | 1 / 0 | 1/0/0 | 1.000 | 1/0/0 | 1.000 | 0.00 | 1.00 |
| S1_08 (n=500, p=5000, SNR=3) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_09 (n=1000, p=500, SNR=0.5) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_10 (n=1000, p=500, SNR=1) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_11 (n=1000, p=500, SNR=2) | 1 | 1 / 1 | 0/1/0 | — | 0/1/0 | — | 0.00 | 0.00 |
| S1_12 (n=1000, p=500, SNR=3) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_13 (n=1000, p=5000, SNR=0.5) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_14 (n=1000, p=5000, SNR=1) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_15 (n=1000, p=5000, SNR=2) | 1 | 1 / 1 | 0/1/0 | — | 0/1/0 | — | 0.00 | 0.00 |
| S1_16 (n=1000, p=5000, SNR=3) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| **SNR = 0.5** | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| **SNR = 1** | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| **SNR = 2** | 4 | 4 / 3 | 1/3/0 | 1.000 | 1/3/0 | 1.000 | 0.00 | 0.25 |
| **SNR = 3** | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| **n = 500, p = 500** | 1 | 1 / 1 | 0/1/0 | — | 0/1/0 | — | 0.00 | 0.00 |
| **n = 500, p = 5000** | 1 | 1 / 0 | 1/0/0 | 1.000 | 1/0/0 | 1.000 | 0.00 | 1.00 |
| **n = 1000, p = 500** | 1 | 1 / 1 | 0/1/0 | — | 0/1/0 | — | 0.00 | 0.00 |
| **n = 1000, p = 5000** | 1 | 1 / 1 | 0/1/0 | — | 0/1/0 | — | 0.00 | 0.00 |
| **all S1** | 4 | 4 / 3 | 1/3/0 | 1.000 | 1/3/0 | 1.000 | 0.00 | 0.25 |

### SMC-BVS vs SuSiE

| Setting | n_shared | exact (SMC / other) | exact W/T/L | McNemar p | Hamming W/T/L | sign p | mean Hamming SMC | mean Hamming other |
|---|---|---|---|---|---|---|---|---|
| S1_01 (n=500, p=500, SNR=0.5) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_02 (n=500, p=500, SNR=1) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_03 (n=500, p=500, SNR=2) | 1 | 1 / 0 | 1/0/0 | 1.000 | 1/0/0 | 1.000 | 0.00 | 8.00 |
| S1_04 (n=500, p=500, SNR=3) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_05 (n=500, p=5000, SNR=0.5) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_06 (n=500, p=5000, SNR=1) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_07 (n=500, p=5000, SNR=2) | 1 | 1 / 1 | 0/1/0 | — | 0/1/0 | — | 0.00 | 0.00 |
| S1_08 (n=500, p=5000, SNR=3) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_09 (n=1000, p=500, SNR=0.5) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_10 (n=1000, p=500, SNR=1) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_11 (n=1000, p=500, SNR=2) | 1 | 1 / 0 | 1/0/0 | 1.000 | 1/0/0 | 1.000 | 0.00 | 3.00 |
| S1_12 (n=1000, p=500, SNR=3) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_13 (n=1000, p=5000, SNR=0.5) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_14 (n=1000, p=5000, SNR=1) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| S1_15 (n=1000, p=5000, SNR=2) | 1 | 1 / 0 | 1/0/0 | 1.000 | 1/0/0 | 1.000 | 0.00 | 2.00 |
| S1_16 (n=1000, p=5000, SNR=3) | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| **SNR = 0.5** | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| **SNR = 1** | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| **SNR = 2** | 4 | 4 / 1 | 3/1/0 | 0.250 | 3/1/0 | 0.250 | 0.00 | 3.25 |
| **SNR = 3** | 0 | 0 / 0 | 0/0/0 | — | 0/0/0 | — | — | — |
| **n = 500, p = 500** | 1 | 1 / 0 | 1/0/0 | 1.000 | 1/0/0 | 1.000 | 0.00 | 8.00 |
| **n = 500, p = 5000** | 1 | 1 / 1 | 0/1/0 | — | 0/1/0 | — | 0.00 | 0.00 |
| **n = 1000, p = 500** | 1 | 1 / 0 | 1/0/0 | 1.000 | 1/0/0 | 1.000 | 0.00 | 3.00 |
| **n = 1000, p = 5000** | 1 | 1 / 0 | 1/0/0 | 1.000 | 1/0/0 | 1.000 | 0.00 | 2.00 |
| **all S1** | 4 | 4 / 1 | 3/1/0 | 0.250 | 3/1/0 | 0.250 | 0.00 | 3.25 |

## Excluded / flagged reps

396 (setting, rep) pairs in range are not shared (excluded from the paired tables); 4 further shared reps carry a flag. Full list: `SAMPLE_S1_comparison_excluded.tsv`.

| setting | reps | status | reason |
|---|---|---|---|
| S1_01 | 1–25 | excluded | lasso_cv: missing; scad: missing; bas_mc3: missing; susie: missing |
| S1_02 | 1–25 | excluded | lasso_cv: missing; scad: missing; bas_mc3: missing; susie: missing |
| S1_03 | 1 | shared (flag) | lasso_cv: md5 mismatch (admitted: --no-strict-md5); scad: md5 mismatch (admitted: --no-strict-md5); bas_mc3: md5 mismatch (admitted: --no-strict-md5); susie: md5 mismatch (admitted: --no-strict-md5) |
| S1_03 | 2–25 | excluded | lasso_cv: missing; scad: missing; bas_mc3: missing; susie: missing |
| S1_04 | 1–25 | excluded | lasso_cv: missing; scad: missing; bas_mc3: missing; susie: missing |
| S1_05 | 1–25 | excluded | lasso_cv: missing; scad: missing; bas_mc3: missing; susie: missing |
| S1_06 | 1–25 | excluded | lasso_cv: missing; scad: missing; bas_mc3: missing; susie: missing |
| S1_07 | 1 | shared (flag) | lasso_cv: md5 mismatch (admitted: --no-strict-md5); scad: md5 mismatch (admitted: --no-strict-md5); bas_mc3: md5 mismatch (admitted: --no-strict-md5); susie: md5 mismatch (admitted: --no-strict-md5) |
| S1_07 | 2–25 | excluded | lasso_cv: missing; scad: missing; bas_mc3: missing; susie: missing |
| S1_08 | 1–11,13–16,18–25 | excluded | lasso_cv: missing; scad: missing; bas_mc3: missing; susie: missing |
| S1_08 | 12,17 | excluded | smcbvs: pending; lasso_cv: missing; scad: missing; bas_mc3: missing; susie: missing |
| S1_09 | 1–25 | excluded | lasso_cv: missing; scad: missing; bas_mc3: missing; susie: missing |
| S1_10 | 1–25 | excluded | lasso_cv: missing; scad: missing; bas_mc3: missing; susie: missing |
| S1_11 | 1 | shared (flag) | lasso_cv: md5 mismatch (admitted: --no-strict-md5); scad: md5 mismatch (admitted: --no-strict-md5); bas_mc3: md5 mismatch (admitted: --no-strict-md5); susie: md5 mismatch (admitted: --no-strict-md5) |
| S1_11 | 2–25 | excluded | lasso_cv: missing; scad: missing; bas_mc3: missing; susie: missing |
| S1_12 | 1–25 | excluded | lasso_cv: missing; scad: missing; bas_mc3: missing; susie: missing |
| S1_13 | 1–25 | excluded | lasso_cv: missing; scad: missing; bas_mc3: missing; susie: missing |
| S1_14 | 1–25 | excluded | lasso_cv: missing; scad: missing; bas_mc3: missing; susie: missing |
| S1_15 | 1 | shared (flag) | lasso_cv: md5 mismatch (admitted: --no-strict-md5); scad: md5 mismatch (admitted: --no-strict-md5); bas_mc3: md5 mismatch (admitted: --no-strict-md5); susie: md5 mismatch (admitted: --no-strict-md5) |
| S1_15 | 2–25 | excluded | lasso_cv: missing; scad: missing; bas_mc3: missing; susie: missing |
| S1_16 | 1–25 | excluded | lasso_cv: missing; scad: missing; bas_mc3: missing; susie: missing |

## Files

- `SAMPLE_S1_comparison_success.png`
- `SAMPLE_S1_comparison_F1.png`
- `SAMPLE_S1_comparison_FPFN.png`
- `SAMPLE_S1_comparison_PR.png`
- `SAMPLE_S1_comparison_paired.tsv`
- `SAMPLE_S1_comparison_permethod.tsv`
- `SAMPLE_S1_comparison_excluded.tsv`
- `SAMPLE_S1_comparison_records.tsv`

Built by `reports/S1S2/scripts/build_S1_comparison.R` in 7.7 s.
