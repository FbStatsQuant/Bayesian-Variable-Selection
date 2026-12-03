# SMC-PERF Standing SCOREBOARD

- **Built:** 2026-11-27 18:00:37 UTC (2.9 s)
- **Baseline dir:** `/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_runs/X1/records/smcbvs` (rule `R0`)
- **Candidate rules:** R1, R2 (same records)
- **Scope:** 10 settings, 200 target fits in universe

## HQ One-Line SCOREBOARD

```
SCOREBOARD R1 vs v3.1.1 (reps 141–160, 200 fits): S1 SNR≥2 exact 80/80 vs 80/80 (0/80/0, p=1.000); S2 ν≥3.52 exact 56/120 vs 54/120 (3/116/1, p=0.625); mean Hamming 0.980 vs 0.965 (+0.015); p=5000 wall med/q90 n/a, post-processing; billed 67.3 CPU-h (sacct; 0 extra, post-proc); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), R1 implied -11 (762/800)
SCOREBOARD R2 vs v3.1.1 (reps 141–160, 200 fits): S1 SNR≥2 exact 80/80 vs 80/80 (0/80/0, p=1.000); S2 ν≥3.52 exact 56/120 vs 54/120 (2/118/0, p=0.500); mean Hamming 0.900 vs 0.965 (-0.065); p=5000 wall med/q90 n/a, post-processing; billed 67.3 CPU-h (sacct; 0 extra, post-proc); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), R2 implied -13 (760/800)
```

## Candidate: R1 vs v3.1.1 (R0) (selection rule R1)

`SCOREBOARD R1 vs v3.1.1 (reps 141–160, 200 fits): S1 SNR≥2 exact 80/80 vs 80/80 (0/80/0, p=1.000); S2 ν≥3.52 exact 56/120 vs 54/120 (3/116/1, p=0.625); mean Hamming 0.980 vs 0.965 (+0.015); p=5000 wall med/q90 n/a, post-processing; billed 67.3 CPU-h (sacct; 0 extra, post-proc); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), R1 implied -11 (762/800)`

| Stratum | N paired | Exact (cand vs base) | dExact | W/T/L | McNemar p (2s) | Mean Hamming (cand vs base) | dHamming (SD) |
|---|---|---|---|---|---|---|---|
| S1 SNR≥2 |  80 | 80/80 vs 80/80 | +0 | 0/80/0 | 1.000 | 0.000 vs 0.000 | +0.000 (0.00) |
| S2 ν≥3.52 | 120 | 56/120 vs 54/120 | +2 | 3/116/1 | 0.625 | 1.633 vs 1.608 | +0.025 (0.75) |
| S2 ν=6 | 120 | 56/120 vs 54/120 | +2 | 3/116/1 | 0.625 | 1.633 vs 1.608 | +0.025 (0.75) |
| Feasible (S1 SNR≥2 + S2 ν≥3.52) | 200 | 136/200 vs 134/200 | +2 | 3/196/1 | 0.625 | 0.980 vs 0.965 | +0.015 (0.58) |
| All paired | 200 | 136/200 vs 134/200 | +2 | 3/196/1 | 0.625 | 0.980 vs 0.965 | +0.015 (0.58) |

- **Failed fits (counted as empty selection):** cand 0, base 0.
- **p=5000 wall per fit (med / q90):** n/a, post-processing.
- **Billed CPU-h:** 67.3 CPU-h (sacct; 0 extra, post-proc).
- **S1 gap to ASI (archived reps 1–100, S1 SNR≥2):** v3.1.1 759/800 vs ASI 773/800 (gap -14; W/T/L 1/784/15); **R1 implied:** 762/800 vs ASI 773/800 (gap -11; W/T/L 0/789/11).
- **Missing / excluded from paired set:** 0 fits.

### By setting (paired fits)

| Setting | n | p | SNR/nu | N | Exact (c vs b) | W/T/L | McNemar p | Ham (c vs b, d) |
|---|---|---|---|---|---|---|---|---|
| S1_03 |  500 |  500 | SNR=2 | 20 | 20 vs 20 | 0/20/0 | 1.000 | 0.000 vs 0.000 (+0.000) |
| S1_04 |  500 |  500 | SNR=3 | 20 | 20 vs 20 | 0/20/0 | 1.000 | 0.000 vs 0.000 (+0.000) |
| S1_11 | 1000 |  500 | SNR=2 | 20 | 20 vs 20 | 0/20/0 | 1.000 | 0.000 vs 0.000 (+0.000) |
| S1_12 | 1000 |  500 | SNR=3 | 20 | 20 vs 20 | 0/20/0 | 1.000 | 0.000 vs 0.000 (+0.000) |
| S2_010 |   50 | 1000 | nu=6 | 20 | 13 vs 13 | 0/20/0 | 1.000 | 0.950 vs 0.800 (+0.150) |
| S2_020 |   50 | 1000 | nu=6 | 20 | 16 vs 15 | 1/19/0 | 1.000 | 0.950 vs 1.050 (-0.100) |
| S2_030 |   50 | 1000 | nu=6 | 20 | 11 vs 10 | 2/17/1 | 1.000 | 1.600 vs 1.800 (-0.200) |
| S2_040 |   50 | 1000 | nu=6 | 20 | 14 vs 14 | 0/20/0 | 1.000 | 0.900 vs 1.000 (-0.100) |
| S2_050 |   50 | 1000 | nu=6 | 20 | 2 vs 2 | 0/20/0 | 1.000 | 2.300 vs 2.050 (+0.250) |
| S2_060 |   50 | 1000 | nu=6 | 20 | 0 vs 0 | 0/20/0 | 1.000 | 3.100 vs 2.950 (+0.150) |

## Candidate: R2 vs v3.1.1 (R0) (selection rule R2)

`SCOREBOARD R2 vs v3.1.1 (reps 141–160, 200 fits): S1 SNR≥2 exact 80/80 vs 80/80 (0/80/0, p=1.000); S2 ν≥3.52 exact 56/120 vs 54/120 (2/118/0, p=0.500); mean Hamming 0.900 vs 0.965 (-0.065); p=5000 wall med/q90 n/a, post-processing; billed 67.3 CPU-h (sacct; 0 extra, post-proc); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), R2 implied -13 (760/800)`

| Stratum | N paired | Exact (cand vs base) | dExact | W/T/L | McNemar p (2s) | Mean Hamming (cand vs base) | dHamming (SD) |
|---|---|---|---|---|---|---|---|
| S1 SNR≥2 |  80 | 80/80 vs 80/80 | +0 | 0/80/0 | 1.000 | 0.000 vs 0.000 | +0.000 (0.00) |
| S2 ν≥3.52 | 120 | 56/120 vs 54/120 | +2 | 2/118/0 | 0.500 | 1.500 vs 1.608 | -0.108 (0.70) |
| S2 ν=6 | 120 | 56/120 vs 54/120 | +2 | 2/118/0 | 0.500 | 1.500 vs 1.608 | -0.108 (0.70) |
| Feasible (S1 SNR≥2 + S2 ν≥3.52) | 200 | 136/200 vs 134/200 | +2 | 2/198/0 | 0.500 | 0.900 vs 0.965 | -0.065 (0.54) |
| All paired | 200 | 136/200 vs 134/200 | +2 | 2/198/0 | 0.500 | 0.900 vs 0.965 | -0.065 (0.54) |

- **Failed fits (counted as empty selection):** cand 0, base 0.
- **p=5000 wall per fit (med / q90):** n/a, post-processing.
- **Billed CPU-h:** 67.3 CPU-h (sacct; 0 extra, post-proc).
- **S1 gap to ASI (archived reps 1–100, S1 SNR≥2):** v3.1.1 759/800 vs ASI 773/800 (gap -14; W/T/L 1/784/15); **R2 implied:** 760/800 vs ASI 773/800 (gap -13; W/T/L 1/785/14).
- **Missing / excluded from paired set:** 0 fits.

### By setting (paired fits)

| Setting | n | p | SNR/nu | N | Exact (c vs b) | W/T/L | McNemar p | Ham (c vs b, d) |
|---|---|---|---|---|---|---|---|---|
| S1_03 |  500 |  500 | SNR=2 | 20 | 20 vs 20 | 0/20/0 | 1.000 | 0.000 vs 0.000 (+0.000) |
| S1_04 |  500 |  500 | SNR=3 | 20 | 20 vs 20 | 0/20/0 | 1.000 | 0.000 vs 0.000 (+0.000) |
| S1_11 | 1000 |  500 | SNR=2 | 20 | 20 vs 20 | 0/20/0 | 1.000 | 0.000 vs 0.000 (+0.000) |
| S1_12 | 1000 |  500 | SNR=3 | 20 | 20 vs 20 | 0/20/0 | 1.000 | 0.000 vs 0.000 (+0.000) |
| S2_010 |   50 | 1000 | nu=6 | 20 | 13 vs 13 | 0/20/0 | 1.000 | 0.850 vs 0.800 (+0.050) |
| S2_020 |   50 | 1000 | nu=6 | 20 | 16 vs 15 | 1/19/0 | 1.000 | 0.850 vs 1.050 (-0.200) |
| S2_030 |   50 | 1000 | nu=6 | 20 | 11 vs 10 | 1/19/0 | 1.000 | 1.550 vs 1.800 (-0.250) |
| S2_040 |   50 | 1000 | nu=6 | 20 | 14 vs 14 | 0/20/0 | 1.000 | 0.800 vs 1.000 (-0.200) |
| S2_050 |   50 | 1000 | nu=6 | 20 | 2 vs 2 | 0/20/0 | 1.000 | 2.050 vs 2.050 (+0.000) |
| S2_060 |   50 | 1000 | nu=6 | 20 | 0 vs 0 | 0/20/0 | 1.000 | 2.900 vs 2.950 (-0.050) |

