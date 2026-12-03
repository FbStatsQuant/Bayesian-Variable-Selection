# SMC-PERF Standing SCOREBOARD

- **Built:** 2026-11-28 00:51:58 UTC (1.2 s)
- **Baseline dir:** `/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_runs/X1/records/smcbvs` (rule `R1`)
- **Candidate dir:** `/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_runs/ASI_fresh/records/asi` (rule `R0`, `--missing-equals-base=FALSE`, `--strict-md5=TRUE`)
- **Scope:** 4 settings, 80 target fits in universe

## HQ One-Line SCOREBOARD

```
SCOREBOARD ASI vs v3.1.1 (reps 141–160, 80 fits): S1 SNR≥2 exact 80/80 vs 80/80 (0/80/0, p=1.000); S2 ν≥3.52 exact 0/0 (n/a); mean Hamming 0.000 vs 0.000 (+0.000); p=5000 wall med/q90 n/a, no p=5000 fit; billed 49.5 CPU-h est (base 6.3 est); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), ASI implied n/a (not run on archived reps 1–100)
```

## Candidate: ASI vs v3.1.1 (R1) (records dir: /home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_runs/ASI_fresh/records/asi)

`SCOREBOARD ASI vs v3.1.1 (reps 141–160, 80 fits): S1 SNR≥2 exact 80/80 vs 80/80 (0/80/0, p=1.000); S2 ν≥3.52 exact 0/0 (n/a); mean Hamming 0.000 vs 0.000 (+0.000); p=5000 wall med/q90 n/a, no p=5000 fit; billed 49.5 CPU-h est (base 6.3 est); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), ASI implied n/a (not run on archived reps 1–100)`

| Stratum | N paired | Exact (cand vs base) | dExact | W/T/L | McNemar p (2s) | Mean Hamming (cand vs base) | dHamming (SD) |
|---|---|---|---|---|---|---|---|
| S1 SNR≥2 | 80 | 80/80 vs 80/80 | +0 | 0/80/0 | 1.000 | 0.000 vs 0.000 | +0.000 (0.00) |
| Feasible (S1 SNR≥2 + S2 ν≥3.52) | 80 | 80/80 vs 80/80 | +0 | 0/80/0 | 1.000 | 0.000 vs 0.000 | +0.000 (0.00) |
| All paired | 80 | 80/80 vs 80/80 | +0 | 0/80/0 | 1.000 | 0.000 vs 0.000 | +0.000 (0.00) |

- **Failed fits (counted as empty selection):** cand 0, base 0.
- **p=5000 wall per fit (med / q90):** n/a, no p=5000 fit.
- **Billed CPU-h:** 49.5 CPU-h est (base 6.3 est).
- **S1 gap to ASI (archived reps 1–100, S1 SNR≥2):** v3.1.1 759/800 vs ASI 773/800 (gap -14; W/T/L 1/784/15); ASI implied: n/a (not run on archived reps 1–100).
- **Missing / excluded from paired set:** 0 fits.

### By setting (paired fits)

| Setting | n | p | SNR/nu | N | Exact (c vs b) | W/T/L | McNemar p | Ham (c vs b, d) |
|---|---|---|---|---|---|---|---|---|
| S1_03 |  500 | 500 | SNR=2 | 20 | 20 vs 20 | 0/20/0 | 1.000 | 0.000 vs 0.000 (+0.000) |
| S1_04 |  500 | 500 | SNR=3 | 20 | 20 vs 20 | 0/20/0 | 1.000 | 0.000 vs 0.000 (+0.000) |
| S1_11 | 1000 | 500 | SNR=2 | 20 | 20 vs 20 | 0/20/0 | 1.000 | 0.000 vs 0.000 (+0.000) |
| S1_12 | 1000 | 500 | SNR=3 | 20 | 20 vs 20 | 0/20/0 | 1.000 | 0.000 vs 0.000 (+0.000) |

