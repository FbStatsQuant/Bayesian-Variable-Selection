# SMC-PERF Standing SCOREBOARD

- **Built:** 2026-11-28 00:29:20 UTC (3.6 s)
- **Baseline dir:** `/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_runs/X1/records/smcbvs` (rule `R0`)
- **Candidate rules:** R1, R2 (same records)
- **Scope:** 4 settings, 240 target fits in universe

## HQ One-Line SCOREBOARD

```
SCOREBOARD R1 vs v3.1.1 (reps 141–200, 240 fits): S1 SNR≥2 exact 231/240 vs 233/240 (0/238/2, p=0.500); S2 ν≥3.52 exact 0/0 (n/a); mean Hamming 0.037 vs 0.029 (+0.008); p=5000 wall med/q90 n/a, post-processing; billed 20.9 CPU-h (sacct; 0 extra, post-proc); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), R1 implied -11 (762/800)
SCOREBOARD R2 vs v3.1.1 (reps 141–200, 240 fits): S1 SNR≥2 exact 233/240 vs 233/240 (0/240/0, p=1.000); S2 ν≥3.52 exact 0/0 (n/a); mean Hamming 0.029 vs 0.029 (+0.000); p=5000 wall med/q90 n/a, post-processing; billed 20.9 CPU-h (sacct; 0 extra, post-proc); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), R2 implied -13 (760/800)
```

## Candidate: R1 vs v3.1.1 (R0) (selection rule R1)

`SCOREBOARD R1 vs v3.1.1 (reps 141–200, 240 fits): S1 SNR≥2 exact 231/240 vs 233/240 (0/238/2, p=0.500); S2 ν≥3.52 exact 0/0 (n/a); mean Hamming 0.037 vs 0.029 (+0.008); p=5000 wall med/q90 n/a, post-processing; billed 20.9 CPU-h (sacct; 0 extra, post-proc); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), R1 implied -11 (762/800)`

| Stratum | N paired | Exact (cand vs base) | dExact | W/T/L | McNemar p (2s) | Mean Hamming (cand vs base) | dHamming (SD) |
|---|---|---|---|---|---|---|---|
| S1 SNR≥2 | 240 | 231/240 vs 233/240 | -2 | 0/238/2 | 0.500 | 0.037 vs 0.029 | +0.008 (0.09) |
| Feasible (S1 SNR≥2 + S2 ν≥3.52) | 240 | 231/240 vs 233/240 | -2 | 0/238/2 | 0.500 | 0.037 vs 0.029 | +0.008 (0.09) |
| All paired | 240 | 231/240 vs 233/240 | -2 | 0/238/2 | 0.500 | 0.037 vs 0.029 | +0.008 (0.09) |

- **Failed fits (counted as empty selection):** cand 0, base 0.
- **p=5000 wall per fit (med / q90):** n/a, post-processing.
- **Billed CPU-h:** 20.9 CPU-h (sacct; 0 extra, post-proc).
- **S1 gap to ASI (archived reps 1–100, S1 SNR≥2):** v3.1.1 759/800 vs ASI 773/800 (gap -14; W/T/L 1/784/15); **R1 implied:** 762/800 vs ASI 773/800 (gap -11; W/T/L 0/789/11).
- **Missing / excluded from paired set:** 0 fits.

### By setting (paired fits)

| Setting | n | p | SNR/nu | N | Exact (c vs b) | W/T/L | McNemar p | Ham (c vs b, d) |
|---|---|---|---|---|---|---|---|---|
| S1_03 |  500 | 500 | SNR=2 | 60 | 55 vs 56 | 0/59/1 | 1.000 | 0.083 vs 0.067 (+0.017) |
| S1_04 |  500 | 500 | SNR=3 | 60 | 58 vs 59 | 0/59/1 | 1.000 | 0.033 vs 0.017 (+0.017) |
| S1_11 | 1000 | 500 | SNR=2 | 60 | 59 vs 59 | 0/60/0 | 1.000 | 0.017 vs 0.017 (+0.000) |
| S1_12 | 1000 | 500 | SNR=3 | 60 | 59 vs 59 | 0/60/0 | 1.000 | 0.017 vs 0.017 (+0.000) |

## Candidate: R2 vs v3.1.1 (R0) (selection rule R2)

`SCOREBOARD R2 vs v3.1.1 (reps 141–200, 240 fits): S1 SNR≥2 exact 233/240 vs 233/240 (0/240/0, p=1.000); S2 ν≥3.52 exact 0/0 (n/a); mean Hamming 0.029 vs 0.029 (+0.000); p=5000 wall med/q90 n/a, post-processing; billed 20.9 CPU-h (sacct; 0 extra, post-proc); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), R2 implied -13 (760/800)`

| Stratum | N paired | Exact (cand vs base) | dExact | W/T/L | McNemar p (2s) | Mean Hamming (cand vs base) | dHamming (SD) |
|---|---|---|---|---|---|---|---|
| S1 SNR≥2 | 240 | 233/240 vs 233/240 | +0 | 0/240/0 | 1.000 | 0.029 vs 0.029 | +0.000 (0.00) |
| Feasible (S1 SNR≥2 + S2 ν≥3.52) | 240 | 233/240 vs 233/240 | +0 | 0/240/0 | 1.000 | 0.029 vs 0.029 | +0.000 (0.00) |
| All paired | 240 | 233/240 vs 233/240 | +0 | 0/240/0 | 1.000 | 0.029 vs 0.029 | +0.000 (0.00) |

- **Failed fits (counted as empty selection):** cand 0, base 0.
- **p=5000 wall per fit (med / q90):** n/a, post-processing.
- **Billed CPU-h:** 20.9 CPU-h (sacct; 0 extra, post-proc).
- **S1 gap to ASI (archived reps 1–100, S1 SNR≥2):** v3.1.1 759/800 vs ASI 773/800 (gap -14; W/T/L 1/784/15); **R2 implied:** 760/800 vs ASI 773/800 (gap -13; W/T/L 1/785/14).
- **Missing / excluded from paired set:** 0 fits.

### By setting (paired fits)

| Setting | n | p | SNR/nu | N | Exact (c vs b) | W/T/L | McNemar p | Ham (c vs b, d) |
|---|---|---|---|---|---|---|---|---|
| S1_03 |  500 | 500 | SNR=2 | 60 | 56 vs 56 | 0/60/0 | 1.000 | 0.067 vs 0.067 (+0.000) |
| S1_04 |  500 | 500 | SNR=3 | 60 | 59 vs 59 | 0/60/0 | 1.000 | 0.017 vs 0.017 (+0.000) |
| S1_11 | 1000 | 500 | SNR=2 | 60 | 59 vs 59 | 0/60/0 | 1.000 | 0.017 vs 0.017 (+0.000) |
| S1_12 | 1000 | 500 | SNR=3 | 60 | 59 vs 59 | 0/60/0 | 1.000 | 0.017 vs 0.017 (+0.000) |

