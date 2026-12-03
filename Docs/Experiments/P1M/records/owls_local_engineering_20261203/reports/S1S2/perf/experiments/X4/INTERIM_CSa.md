# X4 interim readout on CS(a) (facts only)

## (a) Evaluation time
* Data pulled and evaluated 2026-11-28T01:18:26Z (X4 manifest `perf_runs/X4/MANIFEST_20261128T011826Z.sha256`, 624 files, sha256 verified on Owls). Job states in (e) read 2026-11-28T01:19:02Z.
* Set: CS(a) = 42 fits (41 S2 + 1 S1 (S1_12); `X4/CS_a.tsv`, `tasks_X4a_a.tsv`), reps 141–160. Records: X1 `perf_runs/X1/records`, C1 `perf_runs/X4/records/X4a`, X3 `perf_runs/X4/records/X3`. X3 seed = X1 method seed + 5,000,000 on all 42 fits; C1 seed = X1 seed on all 42.

## (b) Criterion 1, failures (status != ok)
| arm | fits | failures |
|---|---|---|
| X1 baseline | 42 | 0 |
| C1 (X4a) | 42 | 0 |
| X3 | 42 | 0 |

## (c) Criterion 5, median wall (`runtime_sec`) on CS(a) S2 (41 fits; host prefix `bc` = cascadelake in all three arms)
| arm | median wall (s) |
|---|---|
| X1 | 1114.4 |
| C1 | 376.9 |
| X3 | 870.3 |

C1 / X1 median = 0.3382. X3 / X1 median = 0.7810. (Sum of wall, C1 / X1 = 0.3111.)

## (d) C1 vs X3 per rule (scoreboard.R `--cand-dir` = X4a (C1), `--base-dir` = X3, `--tasks tasks_X4a_a.tsv`; files `scoreboards/interim_CSa_C1_vs_X3_R{0,1,2}.md`)
W = C1 exact and X3 not; L = X3 exact and C1 not. One-sided exact sign p = P(Binomial(W+L, 0.5) ≥ L).
| rule | exact C1 / X3 (of 42) | W | L | L − W | one-sided sign p | interim stop (L − W ≥ 4 and p < 0.05) |
|---|---|---|---|---|---|---|
| R0 (MPM) | 12 / 14 | 0 | 2 | 2 | 0.25 | does not fire |
| R1 (HPM) | 12 / 12 | 0 | 0 | 0 | 1 (W+L = 0) | does not fire |
| R2 (list-PIP MPM) | 13 / 13 | 0 | 0 | 0 | 1 (W+L = 0) | does not fire |

Criterion 1 holds (b); criterion 5 value is 0.3382 against the 0.50 threshold (c). Mean Hamming C1 vs X3: R0 2.619 vs 2.429; R1 2.738 vs 2.738; R2 2.429 vs 2.429.

## (e) Job submission times (UTC) and state at 2026-11-28T01:19:02Z
| job id | name | tasks | submitted (UTC) | state |
|---|---|---|---|---|
| 2965317 | x4chk_s2 (offset-0 identity check) | 1 | 2026-11-27T23:52:15 | COMPLETED |
| 2965326 | x4b_s2 | 20 | 2026-11-27T23:54:25 | COMPLETED 20 |
| 2965327 | x4a_s2 | 52 | 2026-11-27T23:54:25 | COMPLETED 52 |
| 2965328 | x4a_s1 | 1 | 2026-11-27T23:54:25 | COMPLETED 1 |
| 2965329 | x4x3_s2 | 52 | 2026-11-27T23:54:26 | COMPLETED 50, RUNNING 2 |
| 2965330 | x4x3_s1 | 1 | 2026-11-27T23:54:26 | COMPLETED 1 |
| 2965346 | x4zd_s1 (X4d, sapphirerapids) | 4 | 2026-11-27T23:54:47 | RUNNING 4 |
| 2965347 | x4zdc_s1 (X4d, cascadelake) | 4 | 2026-11-27T23:54:47 | COMPLETED 2, RUNNING 2 |
| 2966111 | x4c_s2 (X4c) | 25 | 2026-11-28T00:26:37 | COMPLETED 25 |
| 2967111 | x4ac_s2 (X4a CS(c), 115 tasks) | 115 | 2026-11-28T01:18:19 | PENDING/RUNNING (2 tasks listed: 1 RUNNING, 1 PENDING; remainder queued behind the throttle) |

Also: X1 c complete (240/240, CS(c) = 115 changed, `X4/CS_c.tsv`, `tasks_X4a_c.tsv`); X3 CS(b) (11 fits) still running.
