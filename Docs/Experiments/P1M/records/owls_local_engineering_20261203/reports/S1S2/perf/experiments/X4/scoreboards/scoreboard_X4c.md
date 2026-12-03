# SMC-PERF Standing SCOREBOARD

- **Built:** 2026-11-28 00:52:17 UTC (1.3 s)
- **Baseline dir:** `/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_runs/X1/records/smcbvs` (rule `R0`)
- **Candidate dir:** `/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_runs/X4/records/X4c/smcbvs` (rule `R0`, `--missing-equals-base=TRUE`, `--strict-md5=TRUE`)
- **Scope:** 2 settings, 40 target fits in universe

## HQ One-Line SCOREBOARD

```
SCOREBOARD C1_X4c vs v3.1.1 (reps 141–160, 40 fits, 15 eq-base): S1 SNR≥2 exact 0/0 (n/a); S2 ν≥3.52 exact 0/0 (n/a); mean Hamming 4.675 vs 4.675 (+0.000); p=5000 wall med/q90 n/a, no p=5000 fit; billed 2.5 CPU-h est (cand runs; base 8.4 est); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), C1_X4c implied n/a (not run on archived reps 1–100)
```

## Candidate: C1_X4c vs v3.1.1 (R0) (records dir: /home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_runs/X4/records/X4c/smcbvs)

`SCOREBOARD C1_X4c vs v3.1.1 (reps 141–160, 40 fits, 15 eq-base): S1 SNR≥2 exact 0/0 (n/a); S2 ν≥3.52 exact 0/0 (n/a); mean Hamming 4.675 vs 4.675 (+0.000); p=5000 wall med/q90 n/a, no p=5000 fit; billed 2.5 CPU-h est (cand runs; base 8.4 est); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), C1_X4c implied n/a (not run on archived reps 1–100)`

| Stratum | N paired | Exact (cand vs base) | dExact | W/T/L | McNemar p (2s) | Mean Hamming (cand vs base) | dHamming (SD) |
|---|---|---|---|---|---|---|---|
| S2 ν≤2.07 | 40 | 0/40 vs 0/40 | +0 | 0/40/0 | 1.000 | 4.675 vs 4.675 | +0.000 (0.00) |
| All paired | 40 | 0/40 vs 0/40 | +0 | 0/40/0 | 1.000 | 4.675 vs 4.675 | +0.000 (0.00) |

- **Failed fits (counted as empty selection):** cand 0, base 0.
- **p=5000 wall per fit (med / q90):** n/a, no p=5000 fit.
- **Billed CPU-h:** 2.5 CPU-h est (cand runs; base 8.4 est).
- **S1 gap to ASI (archived reps 1–100, S1 SNR≥2):** v3.1.1 759/800 vs ASI 773/800 (gap -14; W/T/L 1/784/15); C1_X4c implied: n/a (not run on archived reps 1–100).
- **Inherited from baseline (`--missing-equals-base`):** 15 fits.
- **Missing / excluded from paired set:** 0 fits.

### By setting (paired fits)

| Setting | n | p | SNR/nu | N | Exact (c vs b) | W/T/L | McNemar p | Ham (c vs b, d) |
|---|---|---|---|---|---|---|---|---|
| S2_006 | 50 | 1000 | nu=0.71 | 20 | 0 vs 0 | 0/20/0 | 1.000 | 4.950 vs 4.950 (+0.000) |
| S2_056 | 50 | 1000 | nu=0.71 | 20 | 0 vs 0 | 0/20/0 | 1.000 | 4.400 vs 4.400 (+0.000) |

