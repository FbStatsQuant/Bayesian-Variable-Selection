# SMC-PERF Standing SCOREBOARD

- **Built:** 2026-11-27 23:44:42 UTC (4.4 s)
- **Baseline dir:** `/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_runs/X1/records/smcbvs` (rule `R0`)
- **Candidate rules:** R1, R2 (same records)
- **Scope:** 6 settings, 120 target fits in universe

## HQ One-Line SCOREBOARD

```
SCOREBOARD R1 vs v3.1.1 (reps 141–160, 120 fits): S1 SNR≥2 exact 0/0 (n/a); S2 ν≥3.52 exact 65/120 vs 60/120 (7/111/2, p=0.180); mean Hamming 2.283 vs 2.583 (-0.300); p=5000 wall med/q90 n/a, post-processing; billed 137.5 CPU-h (sacct; 0 extra, post-proc); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), R1 implied -11 (762/800)
SCOREBOARD R2 vs v3.1.1 (reps 141–160, 120 fits): S1 SNR≥2 exact 0/0 (n/a); S2 ν≥3.52 exact 63/120 vs 60/120 (4/115/1, p=0.375); mean Hamming 2.175 vs 2.583 (-0.408); p=5000 wall med/q90 n/a, post-processing; billed 137.5 CPU-h (sacct; 0 extra, post-proc); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), R2 implied -13 (760/800)
```

## Candidate: R1 vs v3.1.1 (R0) (selection rule R1)

`SCOREBOARD R1 vs v3.1.1 (reps 141–160, 120 fits): S1 SNR≥2 exact 0/0 (n/a); S2 ν≥3.52 exact 65/120 vs 60/120 (7/111/2, p=0.180); mean Hamming 2.283 vs 2.583 (-0.300); p=5000 wall med/q90 n/a, post-processing; billed 137.5 CPU-h (sacct; 0 extra, post-proc); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), R1 implied -11 (762/800)`

| Stratum | N paired | Exact (cand vs base) | dExact | W/T/L | McNemar p (2s) | Mean Hamming (cand vs base) | dHamming (SD) |
|---|---|---|---|---|---|---|---|
| S2 ν≥3.52 | 120 | 65/120 vs 60/120 | +5 | 7/111/2 | 0.180 | 2.283 vs 2.583 | -0.300 (1.78) |
| S2 ν=6 | 120 | 65/120 vs 60/120 | +5 | 7/111/2 | 0.180 | 2.283 vs 2.583 | -0.300 (1.78) |
| Feasible (S1 SNR≥2 + S2 ν≥3.52) | 120 | 65/120 vs 60/120 | +5 | 7/111/2 | 0.180 | 2.283 vs 2.583 | -0.300 (1.78) |
| All paired | 120 | 65/120 vs 60/120 | +5 | 7/111/2 | 0.180 | 2.283 vs 2.583 | -0.300 (1.78) |

- **Failed fits (counted as empty selection):** cand 0, base 0.
- **p=5000 wall per fit (med / q90):** n/a, post-processing.
- **Billed CPU-h:** 137.5 CPU-h (sacct; 0 extra, post-proc).
- **S1 gap to ASI (archived reps 1–100, S1 SNR≥2):** v3.1.1 759/800 vs ASI 773/800 (gap -14; W/T/L 1/784/15); **R1 implied:** 762/800 vs ASI 773/800 (gap -11; W/T/L 0/789/11).
- **Missing / excluded from paired set:** 0 fits.

### By setting (paired fits)

| Setting | n | p | SNR/nu | N | Exact (c vs b) | W/T/L | McNemar p | Ham (c vs b, d) |
|---|---|---|---|---|---|---|---|---|
| S2_070 | 100 | 1000 | nu=6 | 20 | 15 vs 14 | 1/19/0 | 1.000 | 0.500 vs 0.550 (-0.050) |
| S2_080 | 100 | 1000 | nu=6 | 20 | 15 vs 13 | 3/16/1 | 0.625 | 0.400 vs 0.850 (-0.450) |
| S2_090 | 100 | 1000 | nu=6 | 20 | 17 vs 15 | 2/18/0 | 0.500 | 0.700 vs 1.950 (-1.250) |
| S2_100 | 100 | 1000 | nu=6 | 20 | 16 vs 16 | 1/18/1 | 1.000 | 1.000 vs 1.350 (-0.350) |
| S2_110 | 100 | 1000 | nu=6 | 20 | 2 vs 2 | 0/20/0 | 1.000 | 4.500 vs 4.100 (+0.400) |
| S2_120 | 100 | 1000 | nu=6 | 20 | 0 vs 0 | 0/20/0 | 1.000 | 6.600 vs 6.700 (-0.100) |

## Candidate: R2 vs v3.1.1 (R0) (selection rule R2)

`SCOREBOARD R2 vs v3.1.1 (reps 141–160, 120 fits): S1 SNR≥2 exact 0/0 (n/a); S2 ν≥3.52 exact 63/120 vs 60/120 (4/115/1, p=0.375); mean Hamming 2.175 vs 2.583 (-0.408); p=5000 wall med/q90 n/a, post-processing; billed 137.5 CPU-h (sacct; 0 extra, post-proc); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), R2 implied -13 (760/800)`

| Stratum | N paired | Exact (cand vs base) | dExact | W/T/L | McNemar p (2s) | Mean Hamming (cand vs base) | dHamming (SD) |
|---|---|---|---|---|---|---|---|
| S2 ν≥3.52 | 120 | 63/120 vs 60/120 | +3 | 4/115/1 | 0.375 | 2.175 vs 2.583 | -0.408 (1.88) |
| S2 ν=6 | 120 | 63/120 vs 60/120 | +3 | 4/115/1 | 0.375 | 2.175 vs 2.583 | -0.408 (1.88) |
| Feasible (S1 SNR≥2 + S2 ν≥3.52) | 120 | 63/120 vs 60/120 | +3 | 4/115/1 | 0.375 | 2.175 vs 2.583 | -0.408 (1.88) |
| All paired | 120 | 63/120 vs 60/120 | +3 | 4/115/1 | 0.375 | 2.175 vs 2.583 | -0.408 (1.88) |

- **Failed fits (counted as empty selection):** cand 0, base 0.
- **p=5000 wall per fit (med / q90):** n/a, post-processing.
- **Billed CPU-h:** 137.5 CPU-h (sacct; 0 extra, post-proc).
- **S1 gap to ASI (archived reps 1–100, S1 SNR≥2):** v3.1.1 759/800 vs ASI 773/800 (gap -14; W/T/L 1/784/15); **R2 implied:** 760/800 vs ASI 773/800 (gap -13; W/T/L 1/785/14).
- **Missing / excluded from paired set:** 0 fits.

### By setting (paired fits)

| Setting | n | p | SNR/nu | N | Exact (c vs b) | W/T/L | McNemar p | Ham (c vs b, d) |
|---|---|---|---|---|---|---|---|---|
| S2_070 | 100 | 1000 | nu=6 | 20 | 14 vs 14 | 0/20/0 | 1.000 | 0.550 vs 0.550 (+0.000) |
| S2_080 | 100 | 1000 | nu=6 | 20 | 13 vs 13 | 1/18/1 | 1.000 | 0.400 vs 0.850 (-0.450) |
| S2_090 | 100 | 1000 | nu=6 | 20 | 17 vs 15 | 2/18/0 | 0.500 | 0.250 vs 1.950 (-1.700) |
| S2_100 | 100 | 1000 | nu=6 | 20 | 17 vs 16 | 1/19/0 | 1.000 | 0.900 vs 1.350 (-0.450) |
| S2_110 | 100 | 1000 | nu=6 | 20 | 2 vs 2 | 0/20/0 | 1.000 | 4.200 vs 4.100 (+0.100) |
| S2_120 | 100 | 1000 | nu=6 | 20 | 0 vs 0 | 0/20/0 | 1.000 | 6.750 vs 6.700 (+0.050) |

