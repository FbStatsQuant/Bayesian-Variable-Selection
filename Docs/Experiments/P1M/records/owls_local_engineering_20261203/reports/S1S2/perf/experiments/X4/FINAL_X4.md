**FINAL**

# FINAL X4 readout (LOCKED X4_SPEC_v5, sha256 a0702ed64eb19a2f48aad212d50cfa367a975ce2e863eb9b60b107cd2f788e04; facts only)

Generated 2026-11-28T04:35:18Z UTC by `perf_engine/slurm/x4_final.R`. Records: X1 `perf_runs/X1/records`, C1 `perf_runs/X4/records/X4a` (+X4b, X4c, X4d), X3 `perf_runs/X4/records/X3`.

Sets: CS(a) = 42, CS(b) = 11, CS(c) = 115, CS(d) = 25; a-c total fits = 560.

## Completeness
Missing records among CS(a+b+c) = 168 fits: X1 0, C1 0, X3 0 (X3 is planned for CS(a+b) only: 0 of its 53 missing planned fits).

## Criterion 1: failures (status != ok)
| set | X1 | C1 | X3 |
|---|---|---|---|
| CS(a+b), 53 fits | 0 | 0 | 0 |
| CS(c), 115 fits | 0 | 0 | n/a |

C1 failures over CS(a+b+c) = 0; X1 on the same fits = 0. **Criterion 1: PASS**

## Criterion 2: accuracy against seed noise, CS(a+b)

Fits with all three records: 53. W = C1 exact and X3 not; L = X3 exact and C1 not; one-sided exact sign p = P(Bin(W+L, 0.5) >= L). FAIL if L-W >= 3 and p < 0.10.

| rule | exact C1 / X3 / X1 | W | L | L-W | sign p | verdict |
|---|---|---|---|---|---|---|
| R0 | 16 / 17 / 18 | 1 | 2 | 1 | 0.5000 | pass |
| R1 | 18 / 18 / 18 | 0 | 0 | 0 | 1.0000 | pass |
| R2 | 19 / 19 / 19 | 0 | 0 | 0 | 1.0000 | pass |

**Criterion 2: PASS**

Also reported (CS(a+b)): W/T/L against X1 (W = arm exact and X1 not), share of identical HPMs with X1, median max_j |dPIP_j| against X1
| rule | C1 vs X1 W/T/L | X3 vs X1 W/T/L |
|---|---|---|
| R0 | 0/51/2 | 1/50/2 |
| R1 | 0/53/0 | 0/53/0 |
| R2 | 0/53/0 | 0/53/0 |

| quantity | C1 vs X1 | X3 vs X1 |
|---|---|---|
| share identical HPM | 1.0000 | 1.0000 |
| median max_j abs(dPIP_j) | 0.01084 | 0.00751 |

## Criterion 3: paired Hamming difference C1 - X1 (unchanged fits are ties: identical path, X4b)
| rule | sum over CS(a+b+c) of (Ham C1 - Ham X1) | mean over the 560 fits of a-c | mean within CS(a+b+c), 168 fits | threshold | verdict |
|---|---|---|---|---|---|
| R0 | 23 | +0.0411 | +0.1369 | <= +0.05 | pass |
| R1 | 0 | +0.0000 | +0.0000 | <= +0.05 | pass |
| R2 | 1 | +0.0018 | +0.0060 | <= +0.05 | pass |

**Criterion 3: PASS**

## Criterion 4: evidence
CS(a+b), 53 fits, raw gap = log_Z_list - log_Z > 1: X1 6, C1 7, X3 4. Inequality (C1 - X1) <= (X3 - X1) + 3: (1) <= (-2) + 3 -> holds.
Over a-c (560 fits; unchanged fits carry the X1 value): raw-flag count X1 47 (8.39%), C1 50 (8.93%); change +0.54 points (threshold <= 2) -> holds.
Descriptive, CS(a+b) (53 fits), gap against the common bound max(log_Z_list_C1, log_Z_list_X1): X1 > 1 in 6, C1 > 1 in 7; median gap X1 -0.114, C1 -0.071.
Descriptive, CS(a+b+c) (168 fits), gap against the common bound max(log_Z_list_C1, log_Z_list_X1): X1 > 1 in 7, C1 > 1 in 10; median gap X1 -0.104, C1 -0.083.

**Criterion 4: PASS**

## Criterion 5: time (median wall = runtime_sec; S2 fits only, host family cascadelake `bc*` on both sides)
| set | S2 fits (cascadelake both) | median X1 (s) | median C1 (s) | C1 / X1 | sum C1 / sum X1 |
|---|---|---|---|---|---|
| CS(a+b) | 52 | 1250.3 | 408.1 | 0.3264 | 0.3052 |
| CS(c) | 115 | 758.9 | 262.7 | 0.3462 | 0.3149 |
| CS(a+b+c) | 167 | 887.7 | 281.1 | 0.3166 | 0.3110 |

S2 criterion value (CS(a+b+c), S2, cascadelake both sides): C1/X1 = 0.3166 against 0.50 -> holds.

X4d (S1 p=5000; C1 on archived changed fits, campaign seed; baseline = the stored campaign record)
| setting | rep | stored host (family) | stored wall (s) | C1 host (family) | C1 wall (s) | C1/stored | C1 status | C1 escalated | exact stored / C1 |
|---|---|---|---|---|---|---|---|---|---|
| S1_07 | 4 | bb7u19g1 (sapphirerapids) | 20612 | bb4u21c1 (sapphirerapids) | 8210 | 0.398 | ok | FALSE | TRUE / TRUE |
| S1_07 | 5 | bb7u19g1 (sapphirerapids) | 23756 | bb5u23c1 (sapphirerapids) | 13508 | 0.569 | ok | FALSE | FALSE / FALSE |
| S1_08 | 12 | bb4u14c1 (sapphirerapids) | 64833 | bb5u23c1 (sapphirerapids) | 12869 | 0.198 | ok | FALSE | TRUE / TRUE |
| S1_08 | 13 | bb3u20c1 (sapphirerapids) | 40144 | bb2u12c1 (sapphirerapids) | 11514 | 0.287 | ok | FALSE | TRUE / TRUE |
| S1_15 | 2 | bc12u19n4 (cascadelake) | 25752 | bc12u17n4 (cascadelake) | 8171 | 0.317 | ok | FALSE | TRUE / TRUE |
| S1_16 | 1 | bc12u25n2 (cascadelake) | 23573 | bc12u25n1 (cascadelake) | 8978 | 0.381 | ok | FALSE | TRUE / TRUE |
| S1_06 | 3 | bc12u31n2 (cascadelake) | 9605 | bc12u25n1 (cascadelake) | 1659 | 0.173 | ok | FALSE | FALSE / FALSE |
| S1_14 | 1 | bc12u13n3 (cascadelake) | 5112 | bc12u25n1 (cascadelake) | 1940 | 0.379 | ok | FALSE | FALSE / FALSE |

Per CPU family (stored family = C1 family only):
* sapphirerapids: 4 fits, median stored 31950 s, median C1 12191 s, ratio 0.3816 (threshold 0.50)
* cascadelake: 4 fits, median stored 16589 s, median C1 5055 s, ratio 0.3047 (threshold 0.50)
* all 8 fits with matching family: median ratio of walls 0.3632; sum C1 / sum stored = 0.3133

**Criterion 5: PASS**

## Criterion 6: low-signal guard, X4c on CS(d) (S2_006, S2_056; 40 fits, unchanged fits are ties)
CS(d) = 25 fits. Failures: C1 0, X1 0.

| rule | total FP X1 | total FP C1 | FP C1 - X1 (<= +2) | mean Hamming diff over 40 d fits (<= +0.05) | verdict |
|---|---|---|---|---|---|
| R0 | 0 | 0 | +0 | +0.0000 | pass |
| R1 | 2 | 2 | +0 | +0.0000 | pass |
| R2 | 0 | 0 | +0 | +0.0000 | pass |

**Criterion 6: PASS**

## X4b identity
`perf_engine/verify/x4b_identity.txt` (x4_ident.R, every non-volatile rds and json field vs the X1 record, `extra$top_store` ignored as the r2 addition): OVERALL: PASS  ( 20 fits)

## Interim readout
See `INTERIM_CSa.md` (2026-11-28T01:18:26Z): the interim stop did not fire.

## Measured saving (core-h = sum of baseline wall - sum of C1 wall on the same changed fits; 1 CPU per fit)
| stratum | changed fits (both records) | X1 wall (core-h) | C1 wall (core-h) | saving (core-h) | saving share |
|---|---|---|---|---|---|
| a (S2 + 1 S1) | 42 | 14.72 | 4.60 | 10.11 | 0.687 |
| b (S2) | 11 | 6.65 | 1.94 | 4.71 | 0.708 |
| c (S2) | 115 | 31.36 | 9.88 | 21.48 | 0.685 |
| d (S2_006, S2_056; X4c) | 25 | 3.81 | 1.23 | 2.58 | 0.676 |
| X4d (S1 p=5000, stored baseline, matching family) | 8 | 59.27 | 18.57 | 40.71 | 0.687 |

**PROJECTION (not measured)**: the 30 X1 settings x 100 archived reps contain 1003 changed fits (manifest `x4a_manifest.tsv`, tranches a-d). Multiplying each tranche's changed-fit count by its measured mean saving per changed fit gives about 202 core-h over those 3,000 fits (a 58, b 24, c 105, d 15). The S1 p=5,000 and the other campaign settings are not projected here.

## Billing (sacct CPUTimeRAW, final, CPU-h = billed)
| arm | billed | upper estimate | stop line |
|---|---|---|---|
| X4a (a+b+c) | 33.3 | 110 | 138 |
| X3 | 35.8 | 36 | 45 |
| X4b | 10.8 | 3 | 4 |
| X4c | 2.5 | 8 | 10 |
| X4d | 37.2 | 40 | 50 |
| (X3chk identity check) | 0.0 | - | - |

X4 arms total 119.8 billed. Other SMC-PERF arms: X1 a 67.3, X1 b 137.5, X1 c 103.7, X1 d 8.6, S1 slice 20.9, ASI_fresh 49.7. **Cumulative SMC-PERF billed (all arms above): 507.6 CPU-h.**

sacct pulled 2026-11-28T04:35:18Z (`-X -n -P -j <ids> --format=JobID,JobName,State,CPUTimeRAW`; CPUTimeRAW summed over ALL tasks of each job id, not a -S window). Per array (job id, name, tasks, billed CPU-h, states):
* 2961621 asifresh_s1: 80 tasks, 49.7 CPU-h, COMPLETED=80
* 2961449 x1a_s1: 80 tasks, 6.5 CPU-h, COMPLETED=80
* 2961448 x1a_s2: 120 tasks, 60.9 CPU-h, COMPLETED=120
* 2961651 x1b_s2: 120 tasks, 137.5 CPU-h, COMPLETED=120
* 2961758 x1c_s2: 240 tasks, 103.7 CPU-h, COMPLETED=240
* 2961759 x1d_s2: 40 tasks, 8.6 CPU-h, COMPLETED=40
* 2965280 x1s_s1: 240 tasks, 20.9 CPU-h, COMPLETED=240
* 2965328 x4a_s1: 1 tasks, 0.1 CPU-h, COMPLETED=1
* 2965327 x4a_s2: 52 tasks, 13.1 CPU-h, COMPLETED=52
* 2967111 x4ac_s2: 115 tasks, 20.1 CPU-h, COMPLETED=115
* 2965326 x4b_s2: 20 tasks, 10.8 CPU-h, COMPLETED=20
* 2966111 x4c_s2: 25 tasks, 2.5 CPU-h, COMPLETED=25
* 2965317 x4chk_s2: 1 tasks, 0.0 CPU-h, COMPLETED=1
* 2965330 x4x3_s1: 1 tasks, 0.2 CPU-h, COMPLETED=1
* 2965329 x4x3_s2: 52 tasks, 35.6 CPU-h, COMPLETED=52
* 2965346 x4zd_s1: 4 tasks, 25.6 CPU-h, COMPLETED=4
* 2965347 x4zdc_s1: 4 tasks, 11.6 CPU-h, COMPLETED=4

Note: a first pull (02:23Z) used `sacct -u -S 2026-11-27`; that window omits 32 tasks of job 2961758 and 2 of job 2961759 that completed before the 2026-11-27 board stop, which gave X1 c 82.1 and X1 d 7.8 (cumulative 460.1). The by-job-id figures above are complete (c 240/240 tasks, d 40/40).

## DECISION (by the spec: recommend C1 if criteria 1-6 and X4b hold, otherwise keep the v3.1.1 calibration)
| criterion | result |
|---|---|
| c1 | PASS |
| c2 | PASS |
| c3 | PASS |
| c4 | PASS |
| c5 | PASS |
| c6 | PASS |
| x4b | PASS |

**DECISION: Recommend C1**
