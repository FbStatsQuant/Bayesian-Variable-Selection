# SMC-PERF Standing SCOREBOARD

- **Built:** 2026-11-28 00:29:24 UTC (2.5 s)
- **Baseline dir:** `/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_runs/X1/records/smcbvs` (rule `R0`)
- **Candidate rules:** R1, R2 (same records)
- **Scope:** 4 settings, 80 target fits in universe

## HQ One-Line SCOREBOARD

```
SCOREBOARD R1 vs v3.1.1 (reps 141–160, 80 fits): S1 SNR≥2 exact 0/0 (n/a); S2 ν≥3.52 exact 0/0 (n/a); mean Hamming 8.588 vs 8.613 (-0.025); p=5000 wall med/q90 n/a, post-processing; billed 20.9 CPU-h (sacct; 0 extra, post-proc); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), R1 implied -11 (762/800)
SCOREBOARD R2 vs v3.1.1 (reps 141–160, 80 fits): S1 SNR≥2 exact 0/0 (n/a); S2 ν≥3.52 exact 0/0 (n/a); mean Hamming 8.625 vs 8.613 (+0.013); p=5000 wall med/q90 n/a, post-processing; billed 20.9 CPU-h (sacct; 0 extra, post-proc); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), R2 implied -13 (760/800)
```

## Candidate: R1 vs v3.1.1 (R0) (selection rule R1)

`SCOREBOARD R1 vs v3.1.1 (reps 141–160, 80 fits): S1 SNR≥2 exact 0/0 (n/a); S2 ν≥3.52 exact 0/0 (n/a); mean Hamming 8.588 vs 8.613 (-0.025); p=5000 wall med/q90 n/a, post-processing; billed 20.9 CPU-h (sacct; 0 extra, post-proc); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), R1 implied -11 (762/800)`

| Stratum | N paired | Exact (cand vs base) | dExact | W/T/L | McNemar p (2s) | Mean Hamming (cand vs base) | dHamming (SD) |
|---|---|---|---|---|---|---|---|
| S1 SNR≤1 | 80 | 0/80 vs 0/80 | +0 | 0/80/0 | 1.000 | 8.588 vs 8.613 | -0.025 (0.35) |
| All paired | 80 | 0/80 vs 0/80 | +0 | 0/80/0 | 1.000 | 8.588 vs 8.613 | -0.025 (0.35) |

- **Failed fits (counted as empty selection):** cand 0, base 0.
- **p=5000 wall per fit (med / q90):** n/a, post-processing.
- **Billed CPU-h:** 20.9 CPU-h (sacct; 0 extra, post-proc).
- **S1 gap to ASI (archived reps 1–100, S1 SNR≥2):** v3.1.1 759/800 vs ASI 773/800 (gap -14; W/T/L 1/784/15); **R1 implied:** 762/800 vs ASI 773/800 (gap -11; W/T/L 0/789/11).
- **Missing / excluded from paired set:** 0 fits.

### By setting (paired fits)

| Setting | n | p | SNR/nu | N | Exact (c vs b) | W/T/L | McNemar p | Ham (c vs b, d) |
|---|---|---|---|---|---|---|---|---|
| S1_01 |  500 | 500 | SNR=0.5 | 20 | 0 vs 0 | 0/20/0 | 1.000 | 9.900 vs 9.950 (-0.050) |
| S1_02 |  500 | 500 | SNR=1 | 20 | 0 vs 0 | 0/20/0 | 1.000 | 7.500 vs 7.650 (-0.150) |
| S1_09 | 1000 | 500 | SNR=0.5 | 20 | 0 vs 0 | 0/20/0 | 1.000 | 9.800 vs 9.750 (+0.050) |
| S1_10 | 1000 | 500 | SNR=1 | 20 | 0 vs 0 | 0/20/0 | 1.000 | 7.150 vs 7.100 (+0.050) |

## Candidate: R2 vs v3.1.1 (R0) (selection rule R2)

`SCOREBOARD R2 vs v3.1.1 (reps 141–160, 80 fits): S1 SNR≥2 exact 0/0 (n/a); S2 ν≥3.52 exact 0/0 (n/a); mean Hamming 8.625 vs 8.613 (+0.013); p=5000 wall med/q90 n/a, post-processing; billed 20.9 CPU-h (sacct; 0 extra, post-proc); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), R2 implied -13 (760/800)`

| Stratum | N paired | Exact (cand vs base) | dExact | W/T/L | McNemar p (2s) | Mean Hamming (cand vs base) | dHamming (SD) |
|---|---|---|---|---|---|---|---|
| S1 SNR≤1 | 80 | 0/80 vs 0/80 | +0 | 0/80/0 | 1.000 | 8.625 vs 8.613 | +0.013 (0.11) |
| All paired | 80 | 0/80 vs 0/80 | +0 | 0/80/0 | 1.000 | 8.625 vs 8.613 | +0.013 (0.11) |

- **Failed fits (counted as empty selection):** cand 0, base 0.
- **p=5000 wall per fit (med / q90):** n/a, post-processing.
- **Billed CPU-h:** 20.9 CPU-h (sacct; 0 extra, post-proc).
- **S1 gap to ASI (archived reps 1–100, S1 SNR≥2):** v3.1.1 759/800 vs ASI 773/800 (gap -14; W/T/L 1/784/15); **R2 implied:** 760/800 vs ASI 773/800 (gap -13; W/T/L 1/785/14).
- **Missing / excluded from paired set:** 0 fits.

### By setting (paired fits)

| Setting | n | p | SNR/nu | N | Exact (c vs b) | W/T/L | McNemar p | Ham (c vs b, d) |
|---|---|---|---|---|---|---|---|---|
| S1_01 |  500 | 500 | SNR=0.5 | 20 | 0 vs 0 | 0/20/0 | 1.000 | 9.950 vs 9.950 (+0.000) |
| S1_02 |  500 | 500 | SNR=1 | 20 | 0 vs 0 | 0/20/0 | 1.000 | 7.650 vs 7.650 (+0.000) |
| S1_09 | 1000 | 500 | SNR=0.5 | 20 | 0 vs 0 | 0/20/0 | 1.000 | 9.750 vs 9.750 (+0.000) |
| S1_10 | 1000 | 500 | SNR=1 | 20 | 0 vs 0 | 0/20/0 | 1.000 | 7.150 vs 7.100 (+0.050) |

