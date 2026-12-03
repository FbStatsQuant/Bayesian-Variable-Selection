# SMC-PERF Standing SCOREBOARD

- **Built:** 2026-11-28 00:26:33 UTC (2.8 s)
- **Baseline dir:** `/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_runs/X1/records/smcbvs` (rule `R0`)
- **Candidate rules:** R1, R2 (same records)
- **Scope:** 2 settings, 40 target fits in universe

## HQ One-Line SCOREBOARD

```
SCOREBOARD R1 vs v3.1.1 (reps 141–160, 40 fits): S1 SNR≥2 exact 0/0 (n/a); S2 ν≥3.52 exact 0/0 (n/a); mean Hamming 4.650 vs 4.675 (-0.025); p=5000 wall med/q90 n/a, post-processing; billed 8.6 CPU-h (sacct; 0 extra, post-proc); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), R1 implied -11 (762/800)
SCOREBOARD R2 vs v3.1.1 (reps 141–160, 40 fits): S1 SNR≥2 exact 0/0 (n/a); S2 ν≥3.52 exact 0/0 (n/a); mean Hamming 4.675 vs 4.675 (+0.000); p=5000 wall med/q90 n/a, post-processing; billed 8.6 CPU-h (sacct; 0 extra, post-proc); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), R2 implied -13 (760/800)
```

## Candidate: R1 vs v3.1.1 (R0) (selection rule R1)

`SCOREBOARD R1 vs v3.1.1 (reps 141–160, 40 fits): S1 SNR≥2 exact 0/0 (n/a); S2 ν≥3.52 exact 0/0 (n/a); mean Hamming 4.650 vs 4.675 (-0.025); p=5000 wall med/q90 n/a, post-processing; billed 8.6 CPU-h (sacct; 0 extra, post-proc); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), R1 implied -11 (762/800)`

| Stratum | N paired | Exact (cand vs base) | dExact | W/T/L | McNemar p (2s) | Mean Hamming (cand vs base) | dHamming (SD) |
|---|---|---|---|---|---|---|---|
| S2 ν≤2.07 | 40 | 0/40 vs 0/40 | +0 | 0/40/0 | 1.000 | 4.650 vs 4.675 | -0.025 (0.42) |
| All paired | 40 | 0/40 vs 0/40 | +0 | 0/40/0 | 1.000 | 4.650 vs 4.675 | -0.025 (0.42) |

- **Failed fits (counted as empty selection):** cand 0, base 0.
- **p=5000 wall per fit (med / q90):** n/a, post-processing.
- **Billed CPU-h:** 8.6 CPU-h (sacct; 0 extra, post-proc).
- **S1 gap to ASI (archived reps 1–100, S1 SNR≥2):** v3.1.1 759/800 vs ASI 773/800 (gap -14; W/T/L 1/784/15); **R1 implied:** 762/800 vs ASI 773/800 (gap -11; W/T/L 0/789/11).
- **Missing / excluded from paired set:** 0 fits.

### By setting (paired fits)

| Setting | n | p | SNR/nu | N | Exact (c vs b) | W/T/L | McNemar p | Ham (c vs b, d) |
|---|---|---|---|---|---|---|---|---|
| S2_006 | 50 | 1000 | nu=0.71 | 20 | 0 vs 0 | 0/20/0 | 1.000 | 4.950 vs 4.950 (+0.000) |
| S2_056 | 50 | 1000 | nu=0.71 | 20 | 0 vs 0 | 0/20/0 | 1.000 | 4.350 vs 4.400 (-0.050) |

## Candidate: R2 vs v3.1.1 (R0) (selection rule R2)

`SCOREBOARD R2 vs v3.1.1 (reps 141–160, 40 fits): S1 SNR≥2 exact 0/0 (n/a); S2 ν≥3.52 exact 0/0 (n/a); mean Hamming 4.675 vs 4.675 (+0.000); p=5000 wall med/q90 n/a, post-processing; billed 8.6 CPU-h (sacct; 0 extra, post-proc); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), R2 implied -13 (760/800)`

| Stratum | N paired | Exact (cand vs base) | dExact | W/T/L | McNemar p (2s) | Mean Hamming (cand vs base) | dHamming (SD) |
|---|---|---|---|---|---|---|---|
| S2 ν≤2.07 | 40 | 0/40 vs 0/40 | +0 | 0/40/0 | 1.000 | 4.675 vs 4.675 | +0.000 (0.00) |
| All paired | 40 | 0/40 vs 0/40 | +0 | 0/40/0 | 1.000 | 4.675 vs 4.675 | +0.000 (0.00) |

- **Failed fits (counted as empty selection):** cand 0, base 0.
- **p=5000 wall per fit (med / q90):** n/a, post-processing.
- **Billed CPU-h:** 8.6 CPU-h (sacct; 0 extra, post-proc).
- **S1 gap to ASI (archived reps 1–100, S1 SNR≥2):** v3.1.1 759/800 vs ASI 773/800 (gap -14; W/T/L 1/784/15); **R2 implied:** 760/800 vs ASI 773/800 (gap -13; W/T/L 1/785/14).
- **Missing / excluded from paired set:** 0 fits.

### By setting (paired fits)

| Setting | n | p | SNR/nu | N | Exact (c vs b) | W/T/L | McNemar p | Ham (c vs b, d) |
|---|---|---|---|---|---|---|---|---|
| S2_006 | 50 | 1000 | nu=0.71 | 20 | 0 vs 0 | 0/20/0 | 1.000 | 4.950 vs 4.950 (+0.000) |
| S2_056 | 50 | 1000 | nu=0.71 | 20 | 0 vs 0 | 0/20/0 | 1.000 | 4.400 vs 4.400 (+0.000) |

