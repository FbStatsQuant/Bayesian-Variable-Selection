# SMC-PERF Standing SCOREBOARD

- **Built:** 2026-11-28 01:18:40 UTC (1.5 s)
- **Baseline dir:** `/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_runs/X4/records/X3/smcbvs` (rule `R0`)
- **Candidate dir:** `/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_runs/X4/records/X4a/smcbvs` (rule `R0`, `--missing-equals-base=FALSE`, `--strict-md5=TRUE`)
- **Scope:** 7 settings, 42 target fits in universe

## HQ One-Line SCOREBOARD

```
SCOREBOARD C1 vs v3.1.1 (reps 141–142,144–160, 42 fits): S1 SNR≥2 exact 1/1 vs 1/1 (0/1/0, p=1.000); S2 ν≥3.52 exact 11/41 vs 13/41 (0/39/2, p=0.500); mean Hamming 2.619 vs 2.429 (+0.190); p=5000 wall med/q90 n/a, no p=5000 fit; billed 9.2 CPU-h est (base 23.5 est); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), C1 implied n/a (not run on archived reps 1–100)
```

## Candidate: C1 vs v3.1.1 (R0) (records dir: /home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_runs/X4/records/X4a/smcbvs)

`SCOREBOARD C1 vs v3.1.1 (reps 141–142,144–160, 42 fits): S1 SNR≥2 exact 1/1 vs 1/1 (0/1/0, p=1.000); S2 ν≥3.52 exact 11/41 vs 13/41 (0/39/2, p=0.500); mean Hamming 2.619 vs 2.429 (+0.190); p=5000 wall med/q90 n/a, no p=5000 fit; billed 9.2 CPU-h est (base 23.5 est); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), C1 implied n/a (not run on archived reps 1–100)`

| Stratum | N paired | Exact (cand vs base) | dExact | W/T/L | McNemar p (2s) | Mean Hamming (cand vs base) | dHamming (SD) |
|---|---|---|---|---|---|---|---|
| S1 SNR≥2 |  1 | 1/1 vs 1/1 | +0 | 0/1/0 | 1.000 | 0.000 vs 0.000 | +0.000 (n/a) |
| S2 ν≥3.52 | 41 | 11/41 vs 13/41 | -2 | 0/39/2 | 0.500 | 2.683 vs 2.488 | +0.195 (0.87) |
| S2 ν=6 | 41 | 11/41 vs 13/41 | -2 | 0/39/2 | 0.500 | 2.683 vs 2.488 | +0.195 (0.87) |
| Feasible (S1 SNR≥2 + S2 ν≥3.52) | 42 | 12/42 vs 14/42 | -2 | 0/40/2 | 0.500 | 2.619 vs 2.429 | +0.190 (0.86) |
| All paired | 42 | 12/42 vs 14/42 | -2 | 0/40/2 | 0.500 | 2.619 vs 2.429 | +0.190 (0.86) |

- **Failed fits (counted as empty selection):** cand 0, base 0.
- **p=5000 wall per fit (med / q90):** n/a, no p=5000 fit.
- **Billed CPU-h:** 9.2 CPU-h est (base 23.5 est).
- **S1 gap to ASI (archived reps 1–100, S1 SNR≥2):** v3.1.1 759/800 vs ASI 773/800 (gap -14; W/T/L 1/784/15); C1 implied: n/a (not run on archived reps 1–100).
- **Missing / excluded from paired set:** 0 fits.

### By setting (paired fits)

| Setting | n | p | SNR/nu | N | Exact (c vs b) | W/T/L | McNemar p | Ham (c vs b, d) |
|---|---|---|---|---|---|---|---|---|
| S1_12 | 1000 |  500 | SNR=3 | 1 | 1 vs 1 | 0/1/0 | 1.000 | 0.000 vs 0.000 (+0.000) |
| S2_010 |   50 | 1000 | nu=6 | 8 | 3 vs 3 | 0/8/0 | 1.000 | 1.750 vs 1.750 (+0.000) |
| S2_020 |   50 | 1000 | nu=6 | 8 | 4 vs 5 | 0/7/1 | 1.000 | 2.250 vs 1.750 (+0.500) |
| S2_030 |   50 | 1000 | nu=6 | 7 | 0 vs 1 | 0/6/1 | 1.000 | 4.429 vs 3.857 (+0.571) |
| S2_040 |   50 | 1000 | nu=6 | 7 | 4 vs 4 | 0/7/0 | 1.000 | 2.143 vs 2.143 (+0.000) |
| S2_050 |   50 | 1000 | nu=6 | 6 | 0 vs 0 | 0/6/0 | 1.000 | 2.667 vs 2.667 (+0.000) |
| S2_060 |   50 | 1000 | nu=6 | 5 | 0 vs 0 | 0/5/0 | 1.000 | 3.200 vs 3.200 (+0.000) |

