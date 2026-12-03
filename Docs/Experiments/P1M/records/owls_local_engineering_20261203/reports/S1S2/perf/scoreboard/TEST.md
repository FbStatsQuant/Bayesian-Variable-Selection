# SCOREBOARD Builder Test & Cross-Check (`scoreboard.R`)

- **Date:** 2026-11-27
- **Script:** `/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/scoreboard/scoreboard.R`
- **Inputs tested (read-only):** `/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/smcbvs` (13,600 archived campaign records, reps 1–100), `reports/S1S2/S1_comparison_final_paired.tsv` + `_records.tsv`, `runs/S1S2/_logs/sacct/sacct_b1r.tsv`, `/home/fb31/BVS-wt/P1M/Experiments/S1S2/specs/settings.tsv`.
- **Environment:** Owls (Linux), R under `nice -n 19` with `OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1`, ≤ 8 cores. Total wall time across all tests: ~25 s (< 0.05 CPU-h).
- **Overall Result:** **PASS** (0 mismatches against Designer A's diagnosis numbers; all functional paths verified).

---

## Ready-to-Run Commands for Pilot X1 & Candidate Arms

```bash
# Pilot X1 tranches a+b (rules R1 = HPM, R2 = mpm_list vs frozen v3.1.1 R0 = selected):
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 nice -n 19 Rscript \
  /home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/scoreboard/scoreboard.R \
  --base-dir /home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_runs/X1 \
  --rules R1,R2 --reps 141-160 \
  --sacct /path/to/sacct_X1a.tsv,/path/to/sacct_X1b.tsv \
  --out-dir /home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/experiments/X1 \
  --prefix scoreboard_X1ab --cores 4

# Separate engine arm (e.g. X4 C1 on changed fits only, where unchanged fits provably equal baseline):
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 nice -n 19 Rscript \
  /home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/scoreboard/scoreboard.R \
  --base-dir /home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_runs/X1 \
  --cand-dir /home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_runs/X4_C1 \
  --cand-name C1 --cand-rule R0 --missing-equals-base \
  --sacct /path/to/sacct_X4.tsv \
  --out-dir /home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/experiments/X4 \
  --prefix scoreboard_C1 --cores 4
```

(Omit `--missing-equals-base` whenever missing fits are not provably equal to baseline; missing fits are then excluded from the paired set and listed in the report and `*_missing.tsv`. Omit `--sacct` to use `2 × sum(wall_sec_harness)/3600`, marked `est`.)

---

## Test 1: Archived Campaign Records Restricted to `S2 ν=6 + S1 SNR≥2` (reps 1–100, 2,000 fits)

Command:
```bash
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 nice -n 19 Rscript \
  /home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/scoreboard/scoreboard.R \
  --base-dir /home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/smcbvs \
  --rules R1,R2 --settings S2_nu6+S1_strong --reps 1-100 \
  --out-dir /home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/scoreboard/test_out \
  --prefix test_nu6_s1strong --cores 8 --quiet
```

Runtime: 3.5 s. Outputs: `test_out/test_nu6_s1strong.md`, `test_out/test_nu6_s1strong.tsv` (56 rows × 57 cols), `test_out/test_nu6_s1strong_headline.txt`.

### HQ One-Line SCOREBOARD

```
SCOREBOARD R1 vs v3.1.1 (reps 1–100, 2000 fits): S1 SNR≥2 exact 762/800 vs 759/800 (4/795/1, p=0.375); S2 ν≥3.52 exact 576/1200 vs 523/1200 (72/1109/19, p=1.97e-08); mean Hamming 1.272 vs 1.408 (-0.136); p=5000 wall med/q90 n/a, post-processing; billed 4030.6 CPU-h est (arm; 0 extra, post-proc); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), R1 implied -11 (762/800)
SCOREBOARD R2 vs v3.1.1 (reps 1–100, 2000 fits): S1 SNR≥2 exact 760/800 vs 759/800 (1/799/0, p=1.000); S2 ν≥3.52 exact 577/1200 vs 523/1200 (60/1134/6, p=2.73e-12); mean Hamming 1.196 vs 1.408 (-0.211); p=5000 wall med/q90 n/a, post-processing; billed 4030.6 CPU-h est (arm; 0 extra, post-proc); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), R2 implied -13 (760/800)
```

### Summary by Stratum

**R1 (HPM) vs v3.1.1 (R0):**

| Stratum | N paired | Exact (cand vs base) | dExact | W/T/L | McNemar p (2s) | Mean Hamming (cand vs base) | dHamming (SD) |
|---|---|---|---|---|---|---|---|
| S1 SNR≥2 | 800 | 762/800 vs 759/800 | +3 | 4/795/1 | 0.375 | 0.049 vs 0.052 | -0.004 (0.08) |
| S2 ν≥3.52 (= ν=6 here) | 1200 | 576/1200 vs 523/1200 | +53 | 72/1109/19 | 1.97e-08 | 2.087 vs 2.312 | -0.224 (1.73) |
| All paired | 2000 | 1338/2000 vs 1282/2000 | +56 | 76/1904/20 | 7.32e-09 | 1.272 vs 1.408 | -0.136 (1.35) |

**R2 (`mpm_list`) vs v3.1.1 (R0):**

| Stratum | N paired | Exact (cand vs base) | dExact | W/T/L | McNemar p (2s) | Mean Hamming (cand vs base) | dHamming (SD) |
|---|---|---|---|---|---|---|---|
| S1 SNR≥2 | 800 | 760/800 vs 759/800 | +1 | 1/799/0 | 1.000 | 0.051 vs 0.052 | -0.001 (0.04) |
| S2 ν≥3.52 (= ν=6 here) | 1200 | 577/1200 vs 523/1200 | +54 | 60/1134/6 | 2.73e-12 | 1.960 vs 2.312 | -0.352 (1.70) |
| All paired | 2000 | 1337/2000 vs 1282/2000 | +55 | 61/1933/6 | 1.49e-12 | 1.196 vs 1.408 | -0.211 (1.33) |

---

## Test 2: Archived Campaign Records, Full S1/S2 (reps 1–100, 13,600 fits)

Command:
```bash
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 nice -n 19 Rscript \
  /home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/scoreboard/scoreboard.R \
  --base-dir /home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/smcbvs \
  --rules R1,R2 --reps 1-100 \
  --out-dir /home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/scoreboard/test_out \
  --prefix test_full_S1S2 --cores 8 --quiet
```

Runtime: 15.0 s. Outputs: `test_out/test_full_S1S2.md`, `test_out/test_full_S1S2.tsv` (288 rows × 57 cols, including all 136 settings × 2 rules + 8 strata × 2 rules), `test_out/test_full_S1S2_headline.txt`.

### HQ One-Line SCOREBOARD

```
SCOREBOARD R1 vs v3.1.1 (reps 1–100, 13600 fits): S1 SNR≥2 exact 762/800 vs 759/800 (4/795/1, p=0.375); S2 ν≥3.52 exact 663/2400 vs 604/2400 (86/2287/27, p=2.34e-08); mean Hamming 6.319 vs 6.322 (-0.004); p=5000 wall med/q90 n/a, post-processing; billed 6565.0 CPU-h est (arm; 0 extra, post-proc); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), R1 implied -11 (762/800)
SCOREBOARD R2 vs v3.1.1 (reps 1–100, 13600 fits): S1 SNR≥2 exact 760/800 vs 759/800 (1/799/0, p=1.000); S2 ν≥3.52 exact 671/2400 vs 604/2400 (74/2319/7, p=3.17e-15); mean Hamming 6.288 vs 6.322 (-0.034); p=5000 wall med/q90 n/a, post-processing; billed 6565.0 CPU-h est (arm; 0 extra, post-proc); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), R2 implied -13 (760/800)
```

### Summary by Stratum

**R1 (HPM) vs v3.1.1 (R0):**

| Stratum | N paired | Exact (cand vs base) | dExact | W/T/L | McNemar p (2s) | Mean Hamming (cand vs base) | dHamming (SD) |
|---|---|---|---|---|---|---|---|
| S1 SNR≥2 | 800 | 762/800 vs 759/800 | +3 | 4/795/1 | 0.375 | 0.049 vs 0.052 | -0.004 (0.08) |
| S2 ν≥3.52 | 2400 | 663/2400 vs 604/2400 | +59 | 86/2287/27 | 2.34e-08 | 3.707 vs 3.741 | -0.034 (1.50) |
| S2 ν=6 | 1200 | 576/1200 vs 523/1200 | +53 | 72/1109/19 | 1.97e-08 | 2.087 vs 2.312 | -0.224 (1.73) |
| S2 ν=3.52 | 1200 | 87/1200 vs 81/1200 | +6 | 14/1178/8 | 0.286 | 5.327 vs 5.171 | +0.156 (1.19) |
| S1 SNR≤1 | 800 | 0/800 vs 0/800 | +0 | 0/800/0 | 1.000 | 8.774 vs 8.750 | +0.024 (0.42) |
| S2 ν≤2.07 | 9600 | 2/9600 vs 2/9600 | +0 | 0/9600/0 | 1.000 | 7.290 vs 7.288 | +0.002 (0.28) |
| Feasible (S1 SNR≥2 + S2 ν≥3.52) | 3200 | 1425/3200 vs 1363/3200 | +62 | 90/3082/28 | 8.91e-09 | 2.792 vs 2.819 | -0.027 (1.30) |
| All paired | 13600 | 1427/13600 vs 1365/13600 | +62 | 90/13482/28 | 8.91e-09 | 6.319 vs 6.322 | -0.004 (0.68) |

**R2 (`mpm_list`) vs v3.1.1 (R0):**

| Stratum | N paired | Exact (cand vs base) | dExact | W/T/L | McNemar p (2s) | Mean Hamming (cand vs base) | dHamming (SD) |
|---|---|---|---|---|---|---|---|
| S1 SNR≥2 | 800 | 760/800 vs 759/800 | +1 | 1/799/0 | 1.000 | 0.051 vs 0.052 | -0.001 (0.04) |
| S2 ν≥3.52 | 2400 | 671/2400 vs 604/2400 | +67 | 74/2319/7 | 3.17e-15 | 3.530 vs 3.741 | -0.211 (1.40) |
| S2 ν=6 | 1200 | 577/1200 vs 523/1200 | +54 | 60/1134/6 | 2.73e-12 | 1.960 vs 2.312 | -0.352 (1.70) |
| S2 ν=3.52 | 1200 | 94/1200 vs 81/1200 | +13 | 14/1185/1 | 0.0010 | 5.101 vs 5.171 | -0.070 (1.00) |
| S1 SNR≤1 | 800 | 0/800 vs 0/800 | +0 | 0/800/0 | 1.000 | 8.752 vs 8.750 | +0.003 (0.05) |
| S2 ν≤2.07 | 9600 | 2/9600 vs 2/9600 | +0 | 0/9600/0 | 1.000 | 7.292 vs 7.288 | +0.004 (0.14) |
| Feasible (S1 SNR≥2 + S2 ν≥3.52) | 3200 | 1431/3200 vs 1363/3200 | +68 | 75/3118/7 | 1.73e-15 | 2.661 vs 2.819 | -0.158 (1.22) |
| All paired | 13600 | 1433/13600 vs 1365/13600 | +68 | 75/13518/7 | 1.73e-15 | 6.288 vs 6.322 | -0.034 (0.61) |

---

## Cross-Check vs Designer A (`JOINT_PLAN.md` §2, `designer_A/out/15_rules_all_strata.txt`, `19_s1_vs_asi.txt`)

| Metric / Stratum | Designer A reference | `scoreboard.R` | Match? |
|---|---|---|---|
| S2 ν=6 exact (R0 / R1 / R2) | 523 / 576 / 577 (of 1,200) | 523 / 576 / 577 (of 1,200) | **PASS** |
| S2 ν=6 W, L vs R0 (R1; R2) | 72, 19; 60, 6 | 72, 19; 60, 6 | **PASS** |
| S2 ν=6 mean Hamming (R0 / R1 / R2) | 2.312 / 2.087 / 1.960 | 2.312 / 2.087 / 1.960 | **PASS** |
| S2 ν=6 paired ΔHam (R1; R2) | -0.224 (sd 1.73); -0.352 (sd 1.70) | -0.224 (sd 1.73); -0.352 (sd 1.70) | **PASS** |
| Strong S1 (SNR≥2) exact (R0 / R1 / R2) | 759 / 762 / 760 (of 800) | 759 / 762 / 760 (of 800) | **PASS** |
| Strong S1 W, L vs R0 (R1; R2) | 4, 1; 1, 0 | 4, 1; 1, 0 | **PASS** |
| Strong S1 mean Hamming (R0 / R1 / R2) | 0.052 / 0.049 / 0.051 | 0.052 / 0.049 / 0.051 | **PASS** |
| S2 ν=3.52 exact (R0 / R1 / R2) | 81 / 87 / 94 (of 1,200) | 81 / 87 / 94 (of 1,200) | **PASS** |
| S2 ν=3.52 W, L vs R0 (R1; R2) | 14, 8; 14, 1 | 14, 8; 14, 1 | **PASS** |
| S2 ν=3.52 mean Hamming (R0 / R1 / R2) | 5.171 / 5.327 / 5.101 | 5.171 / 5.327 / 5.101 | **PASS** |
| S2 ν=3.52 paired ΔHam (R1; R2) | +0.156 (sd 1.19); -0.070 (sd 1.00) | +0.156 (sd 1.19); -0.070 (sd 1.00) | **PASS** |
| S2 ν≥3.52 combined exact (R0 / R1 / R2) | 604 / 663 / 671 (R1 W/L 86/27; R2 W/L 74/7) | 604 / 663 / 671 (R1 W/L 86/27; R2 W/L 74/7) | **PASS** |
| All 13,600 exact (R0 / R1 / R2) | 1365 / 1427 / 1433 | 1365 / 1427 / 1433 | **PASS** |
| All 13,600 mean Hamming (R0 / R1 / R2) | 6.322 / 6.319 / 6.288 | 6.322 / 6.319 / 6.288 | **PASS** |
| S1 gap to ASI (archived reps 1–100, S1 SNR≥2) | v3.1.1 759 vs 773 (-14; W/T/L 1/784/15); R1 762 (-11; 0/789/11); R2 760 (-13; 1/785/14) | v3.1.1 759 vs 773 (-14; W/T/L 1/784/15); R1 762 (-11; 0/789/11); R2 760 (-13; 1/785/14) | **PASS** |

**Cross-check verdict: PASS** — zero discrepancies across all counts, W/T/L, McNemar p-values, Hamming means/diffs/SDs, and ASI gaps.

---

## Additional Functional Tests (Type (ii) Candidate Dir, Missing Fits, Failed Stub, `--sacct`, `p=5000` Wall, `X1ab` Preset)

Tested on temporary symlinked subsets (20 base fits: `S1_07` reps 1–10 at p=5000 + `S2_010` reps 1–10; cand dir missing 3 fits and containing 1 JSON-only timeout stub `status: "failed: harness wall timeout 86100s"` at `S2_010/rep_009`):

1. **Test 3a (`--cand-dir`, no `--missing-equals-base`, with `--sacct sacct_b1r.tsv`):**
   - `SCOREBOARD C_test vs v3.1.1 (reps 1–9, 17 fits, 3 missing): S1 SNR≥2 exact 7/8 vs 7/8 (0/8/0, p=1.000); S2 ν≥3.52 exact 6/9 vs 7/9 (0/8/1, p=1.000); mean Hamming 0.941 vs 0.588 (+0.353); p=5000 wall med/q90 3.71 h/6.66 h vs 3.71 h/6.66 h (n=8); billed 214.2 CPU-h (sacct, 10 tasks); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), C_test implied n/a (not run on archived reps 1–100)`
   - Verified: 3 missing fits excluded and listed; failed JSON-only stub counted as empty selection (loss on `S2_010/rep_009`, Hamming +5); `p=5000` med/q90 wall computed on `S1_07` (`n=8`); `sacct` CPUTimeRAW/3600 = `214.2 CPU-h`. **PASS.**
2. **Test 3b (`--cand-dir`, WITH `--missing-equals-base`, no `--sacct`):**
   - `SCOREBOARD C_test vs v3.1.1 (reps 1–10, 20 fits, 3 eq-base): S1 SNR≥2 exact 9/10 vs 9/10 (0/10/0, p=1.000); S2 ν≥3.52 exact 7/10 vs 8/10 (0/9/1, p=1.000); mean Hamming 0.800 vs 0.500 (+0.300); p=5000 wall med/q90 3.06 h/6.62 h vs 3.06 h/6.62 h (n=10); billed 69.4 CPU-h est (cand runs; base 81.0 est); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), C_test implied n/a (not run on archived reps 1–100)`
   - Verified: 3 missing fits inherited from baseline (`3 eq-base`); billed `est` sums only non-inherited cand runs (`69.4 CPU-h est`) alongside full base (`81.0 est`). **PASS.**
3. **Test 4 (`--settings X1ab --reps 1-20` simulating X1 tranche a+b slice):**
   - `SCOREBOARD R1 vs v3.1.1 (reps 1–20, 320 fits): S1 SNR≥2 exact 77/80 vs 77/80 (0/80/0, p=1.000); S2 ν≥3.52 exact 116/240 vs 105/240 (14/223/3, p=0.013); mean Hamming 1.578 vs 1.800 (-0.222); p=5000 wall med/q90 n/a, post-processing; billed 180.6 CPU-h est (arm; 0 extra, post-proc); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), R1 implied -11 (762/800)`
   - `SCOREBOARD R2 vs v3.1.1 (reps 1–20, 320 fits): S1 SNR≥2 exact 77/80 vs 77/80 (0/80/0, p=1.000); S2 ν≥3.52 exact 117/240 vs 105/240 (12/228/0, p=0.0005); mean Hamming 1.466 vs 1.800 (-0.334); p=5000 wall med/q90 n/a, post-processing; billed 180.6 CPU-h est (arm; 0 extra, post-proc); S1 gap to ASI archived reps 1–100 S1 SNR≥2: v3.1.1 -14 (759 vs 773/800), R2 implied -13 (760/800)`
   - Verified: when evaluated on a different slice/rep range (no p=5000 fits, 320 fits), archived S1 gap to ASI and rule-implied gaps (`-11` for R1, `-13` for R2) are still computed accurately from the archived reps 1–100 records. **PASS.**
