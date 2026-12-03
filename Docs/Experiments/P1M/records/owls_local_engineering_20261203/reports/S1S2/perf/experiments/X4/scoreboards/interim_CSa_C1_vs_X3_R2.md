# SMC-PERF Standing SCOREBOARD

- **Built:** 2026-11-28 01:18:43 UTC (1.7 s)
- **Baseline dir:** `/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_runs/X4/records/X3/smcbvs` (rule `R2`)
- **Candidate dir:** `/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_runs/X4/records/X4a/smcbvs` (rule `R2`, `--missing-equals-base=FALSE`, `--strict-md5=TRUE`)
- **Scope:** 7 settings, 42 target fits in universe

## HQ One-Line SCOREBOARD

```
SCOREBOARD C1 vs v3.1.1 (reps 141–142,144–160, 42 fits): S1 SNR≥2 exact 1/1 vs 1/1 (0/1/0, p=1.000); S2 ν≥3.52 exact 12/41 vs 12/41 (0/41/0, p=1.000); mean Hamming 2.429 vs 2.429 (+0.000); p=5000 wall med/q90 n/a, no p=5000 fit; billed 9.2 CPU-h est (base 23.5 est); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), C1 implied n/a (not run on archived reps 1–100)
```

## Candidate: C1 vs v3.1.1 (R2) (records dir: /home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_runs/X4/records/X4a/smcbvs)

`SCOREBOARD C1 vs v3.1.1 (reps 141–142,144–160, 42 fits): S1 SNR≥2 exact 1/1 vs 1/1 (0/1/0, p=1.000); S2 ν≥3.52 exact 12/41 vs 12/41 (0/41/0, p=1.000); mean Hamming 2.429 vs 2.429 (+0.000); p=5000 wall med/q90 n/a, no p=5000 fit; billed 9.2 CPU-h est (base 23.5 est); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), C1 implied n/a (not run on archived reps 1–100)`

| Stratum | N paired | Exact (cand vs base) | dExact | W/T/L | McNemar p (2s) | Mean Hamming (cand vs base) | dHamming (SD) |
|---|---|---|---|---|---|---|---|
| S1 SNR≥2 |  1 | 1/1 vs 1/1 | +0 | 0/1/0 | 1.000 | 0.000 vs 0.000 | +0.000 (n/a) |
| S2 ν≥3.52 | 41 | 12/41 vs 12/41 | +0 | 0/41/0 | 1.000 | 2.488 vs 2.488 | +0.000 (0.00) |
| S2 ν=6 | 41 | 12/41 vs 12/41 | +0 | 0/41/0 | 1.000 | 2.488 vs 2.488 | +0.000 (0.00) |
| Feasible (S1 SNR≥2 + S2 ν≥3.52) | 42 | 13/42 vs 13/42 | +0 | 0/42/0 | 1.000 | 2.429 vs 2.429 | +0.000 (0.00) |
| All paired | 42 | 13/42 vs 13/42 | +0 | 0/42/0 | 1.000 | 2.429 vs 2.429 | +0.000 (0.00) |

- **Failed fits (counted as empty selection):** cand 0, base 0.
- **p=5000 wall per fit (med / q90):** n/a, no p=5000 fit.
- **Billed CPU-h:** 9.2 CPU-h est (base 23.5 est).
- **S1 gap to ASI (archived reps 1–100, S1 SNR≥2):** v3.1.1 759/800 vs ASI 773/800 (gap -14; W/T/L 1/784/15); C1 implied: n/a (not run on archived reps 1–100).
- **Missing / excluded from paired set:** 0 fits.

### By setting (paired fits)

| Setting | n | p | SNR/nu | N | Exact (c vs b) | W/T/L | McNemar p | Ham (c vs b, d) |
|---|---|---|---|---|---|---|---|---|
| S1_12 | 1000 |  500 | SNR=3 | 1 | 1 vs 1 | 0/1/0 | 1.000 | 0.000 vs 0.000 (+0.000) |
| S2_010 |   50 | 1000 | nu=6 | 8 | 3 vs 3 | 0/8/0 | 1.000 | 1.875 vs 1.875 (+0.000) |
| S2_020 |   50 | 1000 | nu=6 | 8 | 4 vs 4 | 0/8/0 | 1.000 | 2.125 vs 2.125 (+0.000) |
| S2_030 |   50 | 1000 | nu=6 | 7 | 1 vs 1 | 0/7/0 | 1.000 | 3.857 vs 3.857 (+0.000) |
| S2_040 |   50 | 1000 | nu=6 | 7 | 4 vs 4 | 0/7/0 | 1.000 | 1.571 vs 1.571 (+0.000) |
| S2_050 |   50 | 1000 | nu=6 | 6 | 0 vs 0 | 0/6/0 | 1.000 | 2.667 vs 2.667 (+0.000) |
| S2_060 |   50 | 1000 | nu=6 | 5 | 0 vs 0 | 0/5/0 | 1.000 | 3.200 vs 3.200 (+0.000) |

