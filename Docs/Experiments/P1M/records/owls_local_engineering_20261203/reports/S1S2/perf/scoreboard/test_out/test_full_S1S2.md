# SMC-PERF Standing SCOREBOARD

- **Built:** 2026-11-27 16:44:01 UTC (15.0 s)
- **Baseline dir:** `/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/smcbvs` (rule `R0`)
- **Candidate rules:** R1, R2 (same records)
- **Scope:** 136 settings, 13600 target fits in universe

## HQ One-Line SCOREBOARD

```
SCOREBOARD R1 vs v3.1.1 (reps 1–100, 13600 fits): S1 SNR≥2 exact 762/800 vs 759/800 (4/795/1, p=0.375); S2 ν≥3.52 exact 663/2400 vs 604/2400 (86/2287/27, p=2.34e-08); mean Hamming 6.319 vs 6.322 (-0.004); p=5000 wall med/q90 n/a, post-processing; billed 6565.0 CPU-h est (arm; 0 extra, post-proc); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), R1 implied -11 (762/800)
SCOREBOARD R2 vs v3.1.1 (reps 1–100, 13600 fits): S1 SNR≥2 exact 760/800 vs 759/800 (1/799/0, p=1.000); S2 ν≥3.52 exact 671/2400 vs 604/2400 (74/2319/7, p=3.17e-15); mean Hamming 6.288 vs 6.322 (-0.034); p=5000 wall med/q90 n/a, post-processing; billed 6565.0 CPU-h est (arm; 0 extra, post-proc); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), R2 implied -13 (760/800)
```

## Candidate: R1 vs v3.1.1 (R0) (selection rule R1)

`SCOREBOARD R1 vs v3.1.1 (reps 1–100, 13600 fits): S1 SNR≥2 exact 762/800 vs 759/800 (4/795/1, p=0.375); S2 ν≥3.52 exact 663/2400 vs 604/2400 (86/2287/27, p=2.34e-08); mean Hamming 6.319 vs 6.322 (-0.004); p=5000 wall med/q90 n/a, post-processing; billed 6565.0 CPU-h est (arm; 0 extra, post-proc); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), R1 implied -11 (762/800)`

| Stratum | N paired | Exact (cand vs base) | dExact | W/T/L | McNemar p (2s) | Mean Hamming (cand vs base) | dHamming (SD) |
|---|---|---|---|---|---|---|---|
| S1 SNR≥2 |   800 | 762/800 vs 759/800 | +3 | 4/795/1 | 0.375 | 0.049 vs 0.052 | -0.004 (0.08) |
| S2 ν≥3.52 |  2400 | 663/2400 vs 604/2400 | +59 | 86/2287/27 | 2.34e-08 | 3.707 vs 3.741 | -0.034 (1.50) |
| S2 ν=6 |  1200 | 576/1200 vs 523/1200 | +53 | 72/1109/19 | 1.97e-08 | 2.087 vs 2.312 | -0.224 (1.73) |
| S2 ν=3.52 |  1200 | 87/1200 vs 81/1200 | +6 | 14/1178/8 | 0.286 | 5.327 vs 5.171 | +0.156 (1.19) |
| S1 SNR≤1 |   800 | 0/800 vs 0/800 | +0 | 0/800/0 | 1.000 | 8.774 vs 8.750 | +0.024 (0.42) |
| S2 ν≤2.07 |  9600 | 2/9600 vs 2/9600 | +0 | 0/9600/0 | 1.000 | 7.290 vs 7.288 | +0.002 (0.28) |
| Feasible (S1 SNR≥2 + S2 ν≥3.52) |  3200 | 1425/3200 vs 1363/3200 | +62 | 90/3082/28 | 8.91e-09 | 2.792 vs 2.819 | -0.027 (1.30) |
| All paired | 13600 | 1427/13600 vs 1365/13600 | +62 | 90/13482/28 | 8.91e-09 | 6.319 vs 6.322 | -0.004 (0.68) |

- **Failed fits (counted as empty selection):** cand 0, base 0.
- **p=5000 wall per fit (med / q90):** n/a, post-processing.
- **Billed CPU-h:** 6565.0 CPU-h est (arm; 0 extra, post-proc).
- **S1 gap to ASI (archived reps 1–100, S1 SNR≥2):** v3.1.1 759/800 vs ASI 773/800 (gap -14; W/T/L 1/784/15); **R1 implied:** 762/800 vs ASI 773/800 (gap -11; W/T/L 0/789/11).
- **Missing / excluded from paired set:** 0 fits.

_Per-setting breakdown (136 settings) written to TSV._

## Candidate: R2 vs v3.1.1 (R0) (selection rule R2)

`SCOREBOARD R2 vs v3.1.1 (reps 1–100, 13600 fits): S1 SNR≥2 exact 760/800 vs 759/800 (1/799/0, p=1.000); S2 ν≥3.52 exact 671/2400 vs 604/2400 (74/2319/7, p=3.17e-15); mean Hamming 6.288 vs 6.322 (-0.034); p=5000 wall med/q90 n/a, post-processing; billed 6565.0 CPU-h est (arm; 0 extra, post-proc); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), R2 implied -13 (760/800)`

| Stratum | N paired | Exact (cand vs base) | dExact | W/T/L | McNemar p (2s) | Mean Hamming (cand vs base) | dHamming (SD) |
|---|---|---|---|---|---|---|---|
| S1 SNR≥2 |   800 | 760/800 vs 759/800 | +1 | 1/799/0 | 1.000 | 0.051 vs 0.052 | -0.001 (0.04) |
| S2 ν≥3.52 |  2400 | 671/2400 vs 604/2400 | +67 | 74/2319/7 | 3.17e-15 | 3.530 vs 3.741 | -0.211 (1.40) |
| S2 ν=6 |  1200 | 577/1200 vs 523/1200 | +54 | 60/1134/6 | 2.73e-12 | 1.960 vs 2.312 | -0.352 (1.70) |
| S2 ν=3.52 |  1200 | 94/1200 vs 81/1200 | +13 | 14/1185/1 | 0.0010 | 5.101 vs 5.171 | -0.070 (1.00) |
| S1 SNR≤1 |   800 | 0/800 vs 0/800 | +0 | 0/800/0 | 1.000 | 8.752 vs 8.750 | +0.003 (0.05) |
| S2 ν≤2.07 |  9600 | 2/9600 vs 2/9600 | +0 | 0/9600/0 | 1.000 | 7.292 vs 7.288 | +0.004 (0.14) |
| Feasible (S1 SNR≥2 + S2 ν≥3.52) |  3200 | 1431/3200 vs 1363/3200 | +68 | 75/3118/7 | 1.73e-15 | 2.661 vs 2.819 | -0.158 (1.22) |
| All paired | 13600 | 1433/13600 vs 1365/13600 | +68 | 75/13518/7 | 1.73e-15 | 6.288 vs 6.322 | -0.034 (0.61) |

- **Failed fits (counted as empty selection):** cand 0, base 0.
- **p=5000 wall per fit (med / q90):** n/a, post-processing.
- **Billed CPU-h:** 6565.0 CPU-h est (arm; 0 extra, post-proc).
- **S1 gap to ASI (archived reps 1–100, S1 SNR≥2):** v3.1.1 759/800 vs ASI 773/800 (gap -14; W/T/L 1/784/15); **R2 implied:** 760/800 vs ASI 773/800 (gap -13; W/T/L 1/785/14).
- **Missing / excluded from paired set:** 0 fits.

_Per-setting breakdown (136 settings) written to TSV._

