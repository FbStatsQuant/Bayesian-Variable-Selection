# SMC-PERF Standing SCOREBOARD

- **Built:** 2026-11-28 01:19:25 UTC (4.9 s)
- **Baseline dir:** `/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_runs/X1/records/smcbvs` (rule `R0`)
- **Candidate rules:** R1, R2 (same records)
- **Scope:** 12 settings, 240 target fits in universe

## HQ One-Line SCOREBOARD

```
SCOREBOARD R1 vs v3.1.1 (reps 141–160, 240 fits): S1 SNR≥2 exact 0/0 (n/a); S2 ν≥3.52 exact 20/240 vs 17/240 (3/237/0, p=0.250); mean Hamming 5.367 vs 5.083 (+0.283); p=5000 wall med/q90 n/a, post-processing; billed 103.7 CPU-h (sacct; 0 extra, post-proc); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), R1 implied -11 (762/800)
SCOREBOARD R2 vs v3.1.1 (reps 141–160, 240 fits): S1 SNR≥2 exact 0/0 (n/a); S2 ν≥3.52 exact 20/240 vs 17/240 (3/237/0, p=0.250); mean Hamming 5.112 vs 5.083 (+0.029); p=5000 wall med/q90 n/a, post-processing; billed 103.7 CPU-h (sacct; 0 extra, post-proc); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), R2 implied -13 (760/800)
```

## Candidate: R1 vs v3.1.1 (R0) (selection rule R1)

`SCOREBOARD R1 vs v3.1.1 (reps 141–160, 240 fits): S1 SNR≥2 exact 0/0 (n/a); S2 ν≥3.52 exact 20/240 vs 17/240 (3/237/0, p=0.250); mean Hamming 5.367 vs 5.083 (+0.283); p=5000 wall med/q90 n/a, post-processing; billed 103.7 CPU-h (sacct; 0 extra, post-proc); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), R1 implied -11 (762/800)`

| Stratum | N paired | Exact (cand vs base) | dExact | W/T/L | McNemar p (2s) | Mean Hamming (cand vs base) | dHamming (SD) |
|---|---|---|---|---|---|---|---|
| S2 ν≥3.52 | 240 | 20/240 vs 17/240 | +3 | 3/237/0 | 0.250 | 5.367 vs 5.083 | +0.283 (1.26) |
| S2 ν=3.52 | 240 | 20/240 vs 17/240 | +3 | 3/237/0 | 0.250 | 5.367 vs 5.083 | +0.283 (1.26) |
| Feasible (S1 SNR≥2 + S2 ν≥3.52) | 240 | 20/240 vs 17/240 | +3 | 3/237/0 | 0.250 | 5.367 vs 5.083 | +0.283 (1.26) |
| All paired | 240 | 20/240 vs 17/240 | +3 | 3/237/0 | 0.250 | 5.367 vs 5.083 | +0.283 (1.26) |

- **Failed fits (counted as empty selection):** cand 0, base 0.
- **p=5000 wall per fit (med / q90):** n/a, post-processing.
- **Billed CPU-h:** 103.7 CPU-h (sacct; 0 extra, post-proc).
- **S1 gap to ASI (archived reps 1–100, S1 SNR≥2):** v3.1.1 759/800 vs ASI 773/800 (gap -14; W/T/L 1/784/15); **R1 implied:** 762/800 vs ASI 773/800 (gap -11; W/T/L 0/789/11).
- **Missing / excluded from paired set:** 0 fits.

### By setting (paired fits)

| Setting | n | p | SNR/nu | N | Exact (c vs b) | W/T/L | McNemar p | Ham (c vs b, d) |
|---|---|---|---|---|---|---|---|---|
| S2_009 |  50 | 1000 | nu=3.52 | 20 | 2 vs 2 | 0/20/0 | 1.000 | 3.800 vs 3.650 (+0.150) |
| S2_019 |  50 | 1000 | nu=3.52 | 20 | 4 vs 3 | 1/19/0 | 1.000 | 3.400 vs 3.400 (+0.000) |
| S2_029 |  50 | 1000 | nu=3.52 | 20 | 1 vs 0 | 1/19/0 | 1.000 | 4.350 vs 3.850 (+0.500) |
| S2_039 |  50 | 1000 | nu=3.52 | 20 | 3 vs 3 | 0/20/0 | 1.000 | 3.850 vs 3.200 (+0.650) |
| S2_049 |  50 | 1000 | nu=3.52 | 20 | 0 vs 0 | 0/20/0 | 1.000 | 3.350 vs 3.200 (+0.150) |
| S2_059 |  50 | 1000 | nu=3.52 | 20 | 0 vs 0 | 0/20/0 | 1.000 | 3.600 vs 3.750 (-0.150) |
| S2_069 | 100 | 1000 | nu=3.52 | 20 | 2 vs 2 | 0/20/0 | 1.000 | 7.200 vs 6.300 (+0.900) |
| S2_079 | 100 | 1000 | nu=3.52 | 20 | 2 vs 2 | 0/20/0 | 1.000 | 7.700 vs 7.000 (+0.700) |
| S2_089 | 100 | 1000 | nu=3.52 | 20 | 3 vs 3 | 0/20/0 | 1.000 | 7.900 vs 7.300 (+0.600) |
| S2_099 | 100 | 1000 | nu=3.52 | 20 | 3 vs 2 | 1/19/0 | 1.000 | 5.600 vs 5.700 (-0.100) |
| S2_109 | 100 | 1000 | nu=3.52 | 20 | 0 vs 0 | 0/20/0 | 1.000 | 6.400 vs 6.300 (+0.100) |
| S2_119 | 100 | 1000 | nu=3.52 | 20 | 0 vs 0 | 0/20/0 | 1.000 | 7.250 vs 7.350 (-0.100) |

## Candidate: R2 vs v3.1.1 (R0) (selection rule R2)

`SCOREBOARD R2 vs v3.1.1 (reps 141–160, 240 fits): S1 SNR≥2 exact 0/0 (n/a); S2 ν≥3.52 exact 20/240 vs 17/240 (3/237/0, p=0.250); mean Hamming 5.112 vs 5.083 (+0.029); p=5000 wall med/q90 n/a, post-processing; billed 103.7 CPU-h (sacct; 0 extra, post-proc); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), R2 implied -13 (760/800)`

| Stratum | N paired | Exact (cand vs base) | dExact | W/T/L | McNemar p (2s) | Mean Hamming (cand vs base) | dHamming (SD) |
|---|---|---|---|---|---|---|---|
| S2 ν≥3.52 | 240 | 20/240 vs 17/240 | +3 | 3/237/0 | 0.250 | 5.112 vs 5.083 | +0.029 (0.89) |
| S2 ν=3.52 | 240 | 20/240 vs 17/240 | +3 | 3/237/0 | 0.250 | 5.112 vs 5.083 | +0.029 (0.89) |
| Feasible (S1 SNR≥2 + S2 ν≥3.52) | 240 | 20/240 vs 17/240 | +3 | 3/237/0 | 0.250 | 5.112 vs 5.083 | +0.029 (0.89) |
| All paired | 240 | 20/240 vs 17/240 | +3 | 3/237/0 | 0.250 | 5.112 vs 5.083 | +0.029 (0.89) |

- **Failed fits (counted as empty selection):** cand 0, base 0.
- **p=5000 wall per fit (med / q90):** n/a, post-processing.
- **Billed CPU-h:** 103.7 CPU-h (sacct; 0 extra, post-proc).
- **S1 gap to ASI (archived reps 1–100, S1 SNR≥2):** v3.1.1 759/800 vs ASI 773/800 (gap -14; W/T/L 1/784/15); **R2 implied:** 760/800 vs ASI 773/800 (gap -13; W/T/L 1/785/14).
- **Missing / excluded from paired set:** 0 fits.

### By setting (paired fits)

| Setting | n | p | SNR/nu | N | Exact (c vs b) | W/T/L | McNemar p | Ham (c vs b, d) |
|---|---|---|---|---|---|---|---|---|
| S2_009 |  50 | 1000 | nu=3.52 | 20 | 2 vs 2 | 0/20/0 | 1.000 | 3.600 vs 3.650 (-0.050) |
| S2_019 |  50 | 1000 | nu=3.52 | 20 | 4 vs 3 | 1/19/0 | 1.000 | 3.400 vs 3.400 (+0.000) |
| S2_029 |  50 | 1000 | nu=3.52 | 20 | 1 vs 0 | 1/19/0 | 1.000 | 4.150 vs 3.850 (+0.300) |
| S2_039 |  50 | 1000 | nu=3.52 | 20 | 3 vs 3 | 0/20/0 | 1.000 | 3.450 vs 3.200 (+0.250) |
| S2_049 |  50 | 1000 | nu=3.52 | 20 | 0 vs 0 | 0/20/0 | 1.000 | 3.200 vs 3.200 (+0.000) |
| S2_059 |  50 | 1000 | nu=3.52 | 20 | 0 vs 0 | 0/20/0 | 1.000 | 3.750 vs 3.750 (+0.000) |
| S2_069 | 100 | 1000 | nu=3.52 | 20 | 2 vs 2 | 0/20/0 | 1.000 | 6.400 vs 6.300 (+0.100) |
| S2_079 | 100 | 1000 | nu=3.52 | 20 | 2 vs 2 | 0/20/0 | 1.000 | 7.100 vs 7.000 (+0.100) |
| S2_089 | 100 | 1000 | nu=3.52 | 20 | 3 vs 3 | 0/20/0 | 1.000 | 7.350 vs 7.300 (+0.050) |
| S2_099 | 100 | 1000 | nu=3.52 | 20 | 3 vs 2 | 1/19/0 | 1.000 | 5.350 vs 5.700 (-0.350) |
| S2_109 | 100 | 1000 | nu=3.52 | 20 | 0 vs 0 | 0/20/0 | 1.000 | 6.250 vs 6.300 (-0.050) |
| S2_119 | 100 | 1000 | nu=3.52 | 20 | 0 vs 0 | 0/20/0 | 1.000 | 7.350 vs 7.350 (+0.000) |

