# S1 (Griffin et al. 2021) — SMC-BVS deliverable: INTERIM — not final

Changelog: 2026-11-27 02:00Z added Hamming/TP/FP/F1 columns (HQ request).

**INTERIM — not final.** Snapshot **2026-11-27 01:47 UTC** (squeue read 01:47:08Z; rsync 01:47:14–01:47:44Z; squeue re-read 01:47:49Z, same 19 running tasks).
**1,581 of 1,600 fits finished; 19 still running on NOTS** (all p = 5000, SNR ≥ 2; list in section e). Cells marked † are not final; their rates use finished reps as the denominator and will change.

Built 2026-11-26 19:50 CST by Opus-H with a scratchpad script (`s1_interim.R`, copy kept in the staging dir) that reuses `harness/diagnostics.R` (`wilson`, `failure_type_of`) and the per-record logic of `harness/aggregate.R`. Data are a read-only staging copy. This report is outside git.

## f. Run provenance

| item | value |
|---|---|
| engine | `ext/smcbvs_core@7100bb3b`, method **v3.1.1-listpip** (tag `method-v3.1.1-listpip`, commit 15a6d841, core tree 61b0a582). All 1,581 finished records carry this tag and core dir. |
| harness commit | analysis at **f4778774** (worktree HEAD; `aggregate.R`, `diagnostics.R`, `methods.R`, `generate.R` byte-identical to the copies used) |
| NOTS deploys | c49b510b (p = 5000 time 24 h, Sapphire Rapids constraint for p = 5000); abd031d9 (computational failure category) |
| data units | S1 batch 1 (reps 1–25, jobs 2902187–90) plus its 10-task rerun `b1r`; batches `b2`, `b3`, `b4` (reps 26–100; job names `s1smc_b<k>_P<p>N<n>`) |
| billed compute | not read for this interim (Slurm accounting; batch 1 was 1,172 billed CPU-h per LOG). The 1,581 finished records sum to **1,694 core-h** of harness wall time (fit plus diagnostics), of which p = 5000 is 1,675. |
| records | 1,581 finished: 1,581 ok, 0 failed. 19 pending (2 of them have a superseded batch-1 timeout json, see section e). 0 missing. |
| success rule | exact recovery: the median probability model (MPM, PIP > 0.5) equals S0 exactly (json field `success`). **Interim denominator = finished reps of the cell**; at the final, the denominator is always 100 tasks and missing or failed records count as non-success. |
| preprocessing | X scaled, y centred (`v3_preprocess`, `dup_components = FALSE`); prior IG(a0 = b0 = 0.01) |
| design | Griffin, Łatuszyński & Steel (2021) Sec 4.1 / Table 1: (n, p) ∈ {(500, 500), (500, 5000), (1000, 500), (1000, 5000)}; SNR ∈ {0.5, 1, 2, 3}; s0 = 10; x_i ~ N(0, Σ), Σ_jk = 0.6^\|j−k\|; σ² = 1; β*_{1:10} = SNR·sqrt(σ² log p / n)·(2, −3, 2, 2, −3, 3, −2, 3, −2, 3). ν_pop = β'Σβ / σ² (population SNR, from `specs/settings.tsv`). |
| intervals | Wilson 95% over the finished reps of the cell (interim) |
| particles | tier 0: N = 2,500 (772 fits) or 5,000 (588); escalated to tier 1: N = 10,000 (28) or 20,000 (193) |

**Ops deviations (recorded in Docs/Experiments/P1M/LOG.md):**

1. **p = 5000 time limit 12 h → 24 h** (HQ GO 2026-11-26 ~07:40 CST, LOG line 771; implemented in c49b510b). S1 batch 1 hit 10 harness wall timeouts at 42,900 s, all p = 5000 (S1_16 ×7, S1_08 ×2, S1_15 ×1). The new harness limit is ≈ 85,800 s. Only those 10 tasks were rerun (`b1r`). p = 500 stays at 2 h.
2. **Timeouts are computational failures, never dropped** (HQ ruling 2026-11-26). A fit past 24 h will count as a computational failure against its 100 tasks. In this interim a timeout json whose task is still running is **pending**, not a failure (applies to S1_08 reps 12 and 17).
3. **Batch overlap** (HQ 2026-11-26 ~09:20 CST, LOG line 772): batch k+1 released once batch k's p = 500 fits check clean and its finished p = 5000 fits pass the STOP rules; ≤ 600 concurrent tasks. **S1 E-flag STOP rule unchanged** (5% of ok fits, overall or in any class; the S2 deviation does not apply to S1).

## Headline (interim)

- **740 / 1,581 exact recoveries among finished fits** (46.8%). Failures (841) split: statistical 837, search 4, computational 0, other 0.
- E-flags 7 / 1,581 (0.44%). By type: E1 0, E2 1, E3 0, low ESS 6. Escalated to tier 1: 221 (14.0%); escalation is not an E-flag.
- **Where recovery happens:**
  - **SNR ≤ 1: 0 / 800** in every (n, p). All 8 of these cells are final.
  - **SNR ≥ 2: 740 / 781** (94.8%). By (n, p): (500, 500) 187 / 200; (1000, 500) 191 / 200; (500, 5000) 177 / 188 †; (1000, 5000) 185 / 193 †.
- **Final cells: 12 of 16.** Not final: S1_07 (97/100), S1_08 (91/100), S1_15 (99/100), S1_16 (94/100).
- Companion files in this directory: `S1_smcbvs_interim_settings.tsv` (section a, all columns), `S1_smcbvs_success_vs_snr.png` (section b), and the unmodified `aggregate.R` output on the same staging copy, `results_S1_smcbvs_INTERIM_aggregateR.{tsv,md}` (denominator 100; see section g).

## Selection quality: Hamming / TP / FP / F1 (added 2026-11-27 02:00Z; interim, finished fits)

- SNR ≤ 1 (0 / 800 exact, all 8 cells final): mean Hamming is 8.75 of s0 = 10, almost all FN (mean FP 0.009; FP = 0 in 99.1% of fits). At SNR = 0.5 the MPM is empty in 82–85% of fits (mean TP 0.15–0.18, mean F1 0.03); at SNR = 1 it holds 2.15–2.52 true covariates on average (mean F1 0.33–0.38).
- SNR ≥ 2 (740 / 781 exact): mean Hamming 0.05 †, mean F1 0.997 †. Of the 41 non-exact fits, 39 have exactly one false positive and all 10 true covariates, 1 has two false positives, and 1 misses one true covariate (S1_11). TP = 10 in 780 of 781 fits.
- *Reading (OURS, not tested):* above the SNR threshold the failures are near misses (one spurious variable), and below it the method is conservative: it keeps a few true covariates and almost never adds false ones.

## a. Exact recovery for all 16 settings

† = not final. "range at 100" = successes / 100 if every pending rep fails … if every pending rep succeeds. The four failure columns sum to finished − successes. E-flag columns count ok fits; "E-flags" = `checks_passed_final == FALSE` (verified equal to the json `eflag_any` in every fit). min ESS/N = `summary$min_ess_over_N`: median over fits [minimum over fits].

**Selection-quality columns (added 2026-11-27 02:00Z, HQ request; same snapshot 01:47Z).** Ŝ is the record's `selected` set (the MPM). Per fit: Hamming = |Ŝ Δ S0| = FP + FN, TP, FP, and F1 = 2TP / (2TP + FP + FN); s0 = 10. A failed or missing record counts as Ŝ = ∅ (TP = 0, FP = 0, FN = 10, F1 = 0); no finished record is failed. **Interim denominator = finished reps**, as for success: the 19 pending tasks are excluded, including the 2 superseded S1_08 timeout jsons (reps 12, 17), which are pending, not failures. Values of † cells are not final and will change. Checks that hold in every row: mean Hamming = mean FP + mean FN, mean TP + mean FN = 10, F1 = 1 exactly on every exact recovery. Per-setting values, with mean FN and mean |Ŝ|: `S1_smcbvs_interim_selection_metrics.tsv`. Here: means over the finished fits of the setting.

| setting | (n, p, SNR) | ν_pop | finished | successes | success % of finished | Wilson 95% | mean Hamming | mean TP | mean FP | mean F1 | final? | range at 100 | stat / search / computational / other | E-flags | E1 / E2 / E3 / lowESS / esc | π̂(S0) median | min ESS/N median [min] | runtime median (s) |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| S1_01 | (500, 500, 0.5) | 0.080 | 100 | 0 | 0.0 | [0.000, 0.037] | 9.82 | 0.18 | 0.00 | 0.033 | YES | – | 100 / 0 / 0 / 0 | 0 | 0 / 0 / 0 / 0 / 2 | 0.000 | 0.996 [0.791] | 10 |
| S1_02 | (500, 500, 1) | 0.319 | 100 | 0 | 0.0 | [0.000, 0.037] | 7.85 | 2.15 | 0.00 | 0.331 | YES | – | 100 / 0 / 0 / 0 | 0 | 0 / 0 / 0 / 0 / 7 | 0.000 | 0.891 [0.788] | 41 |
| S1_03 | (500, 500, 2) | 1.277 | 100 | 92 | 92.0 | [0.850, 0.959] | 0.08 | 10.00 | 0.08 | 0.996 | YES | – | 7 / 1 / 0 / 0 | 0 | 0 / 0 / 0 / 0 / 2 | 0.516 | 0.876 [0.784] | 162 |
| S1_04 | (500, 500, 3) | 2.874 | 100 | 95 | 95.0 | [0.888, 0.978] | 0.05 | 10.00 | 0.05 | 0.998 | YES | – | 4 / 1 / 0 / 0 | 0 | 0 / 0 / 0 / 0 / 1 | 0.528 | 0.873 [0.674] | 145 |
| S1_05 | (500, 5000, 0.5) | 0.109 | 100 | 0 | 0.0 | [0.000, 0.037] | 9.84 | 0.16 | 0.00 | 0.029 | YES | – | 100 / 0 / 0 / 0 | 0 | 0 / 0 / 0 / 0 / 2 | 0.000 | 0.995 [0.895] | 405 |
| S1_06 | (500, 5000, 1) | 0.438 | 100 | 0 | 0.0 | [0.000, 0.037] | 7.72 | 2.31 | 0.03 | 0.352 | YES | – | 100 / 0 / 0 / 0 | 1 | 0 / 1 / 0 / 0 / 59 | 0.000 | 0.895 [0.726] | 5,719 |
| S1_07 † | (500, 5000, 2) | 1.750 | **97/100 finished** | 91 | 93.8 | [0.872, 0.971] | 0.06 † | 10.00 † | 0.06 † | 0.997 † | no † | 91–94 | 6 / 0 / 0 / 0 | 1 | 0 / 0 / 0 / 1 / 20 | 0.473 | 0.876 [0.453] | 10,742 |
| S1_08 † | (500, 5000, 3) | 3.938 | **91/100 finished** | 86 | 94.5 | [0.878, 0.976] | 0.05 † | 10.00 † | 0.05 † | 0.997 † | no † | 86–95 | 5 / 0 / 0 / 0 | 1 | 0 / 0 / 0 / 1 / 11 | 0.476 | 0.866 [0.151] | 9,162 |
| S1_09 | (1000, 500, 0.5) | 0.040 | 100 | 0 | 0.0 | [0.000, 0.037] | 9.85 | 0.15 | 0.00 | 0.027 | YES | – | 100 / 0 / 0 / 0 | 0 | 0 / 0 / 0 / 0 / 2 | 0.000 | 0.999 [0.899] | 13 |
| S1_10 | (1000, 500, 1) | 0.160 | 100 | 0 | 0.0 | [0.000, 0.037] | 7.60 | 2.43 | 0.03 | 0.369 | YES | – | 100 / 0 / 0 / 0 | 1 | 0 / 0 / 0 / 1 / 8 | 0.000 | 0.893 [0.335] | 50 |
| S1_11 | (1000, 500, 2) | 0.639 | 100 | 96 | 96.0 | [0.902, 0.984] | 0.04 | 9.99 | 0.03 | 0.998 | YES | – | 4 / 0 / 0 / 0 | 0 | 0 / 0 / 0 / 0 / 1 | 0.611 | 0.882 [0.705] | 111 |
| S1_12 | (1000, 500, 3) | 1.437 | 100 | 95 | 95.0 | [0.888, 0.978] | 0.05 | 10.00 | 0.05 | 0.998 | YES | – | 4 / 1 / 0 / 0 | 0 | 0 / 0 / 0 / 0 / 5 | 0.618 | 0.878 [0.529] | 107 |
| S1_13 | (1000, 5000, 0.5) | 0.055 | 100 | 0 | 0.0 | [0.000, 0.037] | 9.84 | 0.17 | 0.01 | 0.031 | YES | – | 100 / 0 / 0 / 0 | 0 | 0 / 0 / 0 / 0 / 3 | 0.000 | 0.999 [0.894] | 296 |
| S1_14 | (1000, 5000, 1) | 0.219 | 100 | 0 | 0.0 | [0.000, 0.037] | 7.48 | 2.52 | 0.00 | 0.377 | YES | – | 100 / 0 / 0 / 0 | 1 | 0 / 0 / 0 / 1 / 48 | 0.000 | 0.895 [0.329] | 4,171 |
| S1_15 † | (1000, 5000, 2) | 0.875 | **99/100 finished** | 93 | 93.9 | [0.874, 0.972] | 0.07 † | 10.00 † | 0.07 † | 0.997 † | no † | 93–94 | 5 / 1 / 0 / 0 | 1 | 0 / 0 / 0 / 1 / 23 | 0.574 | 0.876 [0.061] | 8,631 |
| S1_16 † | (1000, 5000, 3) | 1.969 | **94/100 finished** | 92 | 97.9 | [0.926, 0.994] | 0.02 † | 10.00 † | 0.02 † | 0.999 † | no † | 92–98 | 2 / 0 / 0 / 0 | 1 | 0 / 0 / 0 / 1 / 27 | 0.581 | 0.863 [0.161] | 7,737 |

π̂(S0) at SNR ≤ 1 is 0.000 to three decimals in every cell. Runtime medians of † cells are over finished fits only; the pending fits are the slowest (section e), so these medians are biased low.

## b. Exact recovery vs SNR, one panel per (n, p)

![success vs SNR](S1_smcbvs_success_vs_snr.png)

Filled points are final (100 / 100 reps); hollow points are not final and are labelled "k/100 finished". Bars are Wilson 95% over the finished reps. Backing data: `S1_smcbvs_interim_settings.tsv`.

Added 2026-11-27 02:00Z: after the success cell, each cell also gives mean Hamming (H), mean TP, mean FP and mean F1 over the finished fits of that setting (interim denominator; † = not final, values will change); conventions as in section a.

| (n, p) | SNR = 0.5 | SNR = 1 | SNR = 2 | SNR = 3 |
|---|---|---|---|---|
| (500, 500) | 0/100 [0–4] · H 9.82 TP 0.18 FP 0.00 F1 0.033 | 0/100 [0–4] · H 7.85 TP 2.15 FP 0.00 F1 0.331 | 92/100 [85–96] · H 0.08 TP 10.00 FP 0.08 F1 0.996 | 95/100 [89–98] · H 0.05 TP 10.00 FP 0.05 F1 0.998 |
| (500, 5000) | 0/100 [0–4] · H 9.84 TP 0.16 FP 0.00 F1 0.029 | 0/100 [0–4] · H 7.72 TP 2.31 FP 0.03 F1 0.352 | 91/97 † [87–97] · H 0.06 TP 10.00 FP 0.06 F1 0.997 † | 86/91 † [88–98] · H 0.05 TP 10.00 FP 0.05 F1 0.997 † |
| (1000, 500) | 0/100 [0–4] · H 9.85 TP 0.15 FP 0.00 F1 0.027 | 0/100 [0–4] · H 7.60 TP 2.43 FP 0.03 F1 0.369 | 96/100 [90–98] · H 0.04 TP 9.99 FP 0.03 F1 0.998 | 95/100 [89–98] · H 0.05 TP 10.00 FP 0.05 F1 0.998 |
| (1000, 5000) | 0/100 [0–4] · H 9.84 TP 0.17 FP 0.01 F1 0.031 | 0/100 [0–4] · H 7.48 TP 2.52 FP 0.00 F1 0.377 | 93/99 † [87–97] · H 0.07 TP 10.00 FP 0.07 F1 0.997 † | 92/94 † [93–99] · H 0.02 TP 10.00 FP 0.02 F1 0.999 † |

(Wilson 95% in %, over finished reps.)

## c. Failure split

Definitions (harness/diagnostics.R `failure_type_of`), using the engine's own log posterior F:
- **statistical**: the fit is ok but not exact, and F(S0) ≤ F(MPM). The posterior itself prefers a wrong model.
- **search**: F(S0) > F(MPM). The sampler would have selected S0 had it found it.
- **computational**: wall-time timeout (counted, never dropped).
- **other**: any other failure, or no score available.

Per setting: section a. Pooled over finished fits:

Mean Hamming / TP / FP / F1 (added 2026-11-27 02:00Z): means over the finished fits of the group; † = the group contains a not-final cell (S1_07, S1_08, S1_15, S1_16), so the value will change; conventions as in section a.

| group | finished | successes | mean Hamming | mean TP | mean FP | mean F1 | failures | statistical | search | computational | other | E-flags (E1 / E2 / E3 / lowESS) | escalated |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| all S1 | 1581 | 740 | 4.45 † | 5.58 † | 0.03 † | 0.591 † | 841 | 837 | 4 | 0 | 0 | 7 (0 / 1 / 0 / 6) | 221 |
| p = 500 | 800 | 378 | 4.42 | 5.61 | 0.03 | 0.594 | 422 | 419 | 3 | 0 | 0 | 1 (0 / 0 / 0 / 1) | 28 |
| p = 5000 | 781 | 362 | 4.49 † | 5.54 † | 0.03 † | 0.588 † | 419 | 418 | 1 | 0 | 0 | 6 (0 / 1 / 0 / 5) | 193 |
| SNR ≤ 1 | 800 | 0 | 8.75 | 1.26 | 0.01 | 0.194 | 800 | 800 | 0 | 0 | 0 | 3 (0 / 1 / 0 / 2) | 131 |
| SNR ≥ 2 | 781 | 740 | 0.05 † | 10.00 † | 0.05 † | 0.997 † | 41 | 37 | 4 | 0 | 0 | 4 (0 / 0 / 0 / 4) | 90 |

The 4 search failures: S1_03 rep 79, S1_04 rep 33, S1_12 rep 48, S1_15 rep 36.

## d. E-flags

Flag definitions (engine `ext/smcbvs_core@7100bb3b/v3_run.R:182-203`): **low ESS** = some stage of the engine stage table has empirical ESS < N/2; **E2** = sd of the island log-evidence estimates log Z_r > 1; **E1** = an island's best F is more than 1 below the HPM F; **E3** = the final local search raised the best F. E-flag = `checks_passed_final == FALSE` = any of the four.

Hamming / TP / FP / F1 (added 2026-11-27 02:00Z): per fit, not means; definitions as in section a.

| setting | rep | type | min ESS/N | exact? | Hamming | TP | FP | F1 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| S1_06 | 28 | E2 | 0.726 | no | 6 | 4 | 0 | 0.571 |
| S1_07 | 23 | low ESS | 0.453 | yes | 0 | 10 | 0 | 1.000 |
| S1_08 | 92 | low ESS | 0.151 | yes | 0 | 10 | 0 | 1.000 |
| S1_10 | 54 | low ESS | 0.335 | no (SNR 1) | 9 | 1 | 0 | 0.182 |
| S1_14 | 51 | low ESS | 0.329 | no (SNR 1) | 7 | 3 | 0 | 0.462 |
| S1_15 | 5 | low ESS | 0.061 | yes | 0 | 10 | 0 | 1.000 |
| S1_16 | 4 | low ESS | 0.161 | yes | 0 | 10 | 0 | 1.000 |

7 / 1,581 = 0.44% overall; no cell above 1 / 100. Well under the S1 STOP line of 5%.

## e. Still running (pending) at the snapshot

19 tasks, all `RUNNING`; task id = (cell − 1)·100 + rep, mapped through `slurm/tasks_S1_smcbvs.tsv`. Elapsed is Slurm elapsed at 01:47Z; the harness limit for p = 5000 is ≈ 85,800 s (23.8 h).

| setting | (n, p, SNR) | rep | task | job | elapsed |
|---|---|---|---|---|---|
| S1_07 | (500, 5000, 2) | 62 | 662 | s1smc_b3_P5000N500 | 10:21:16 |
| S1_07 | (500, 5000, 2) | 77 | 677 | s1smc_b4_P5000N500 | 8:44:01 |
| S1_07 | (500, 5000, 2) | 99 | 699 | s1smc_b4_P5000N500 | 8:42:17 |
| S1_08 | (500, 5000, 3) | 12 | 712 | s1smc_b1r_P5000N500 | 12:14:51 |
| S1_08 | (500, 5000, 3) | 17 | 717 | s1smc_b1r_P5000N500 | 12:14:51 |
| S1_08 | (500, 5000, 3) | 27 | 727 | s1smc_b2_P5000N500 | 10:44:12 |
| S1_08 | (500, 5000, 3) | 46 | 746 | s1smc_b2_P5000N500 | 10:44:12 |
| S1_08 | (500, 5000, 3) | 51 | 751 | s1smc_b3_P5000N500 | 10:07:38 |
| S1_08 | (500, 5000, 3) | 65 | 765 | s1smc_b3_P5000N500 | 10:04:43 |
| S1_08 | (500, 5000, 3) | 69 | 769 | s1smc_b3_P5000N500 | 10:04:07 |
| S1_08 | (500, 5000, 3) | 71 | 771 | s1smc_b3_P5000N500 | 10:02:18 |
| S1_08 | (500, 5000, 3) | 77 | 777 | s1smc_b4_P5000N500 | 8:42:17 |
| S1_15 | (1000, 5000, 2) | 72 | 1472 | s1smc_b3_P5000N1000 | 10:38:18 |
| S1_16 | (1000, 5000, 3) | 45 | 1545 | s1smc_b2_P5000N1000 | 11:01:25 |
| S1_16 | (1000, 5000, 3) | 53 | 1553 | s1smc_b3_P5000N1000 | 10:36:35 |
| S1_16 | (1000, 5000, 3) | 62 | 1562 | s1smc_b3_P5000N1000 | 10:11:19 |
| S1_16 | (1000, 5000, 3) | 76 | 1576 | s1smc_b4_P5000N1000 | 9:18:06 |
| S1_16 | (1000, 5000, 3) | 86 | 1586 | s1smc_b4_P5000N1000 | 8:51:00 |
| S1_16 | (1000, 5000, 3) | 95 | 1595 | s1smc_b4_P5000N1000 | 8:51:00 |

S1_08 reps 12 and 17 are the 2 of the 10 batch-1 timeouts whose `b1r` reruns are still running; their batch-1 json (`failed: harness wall timeout 42900s`) is in staging but is superseded and **counted as pending**, not as a computational failure. The other 8 `b1r` reruns have finished: all 8 are exact recoveries, with runtimes 28,668–38,739 s.

## What we see

- Facts: recovery is 0 / 800 at SNR ≤ 1 and 740 / 781 (94.8%) at SNR ≥ 2, in all four (n, p) panels. π̂(S0) is ≈ 0 at SNR ≤ 1 and has medians 0.47–0.62 at SNR ≥ 2. 837 of 841 failures are statistical; there are no computational or other failures among finished fits. E-flags are rare (7, mostly low ESS). pooled over n, p = 5000 fits are about 30–100× slower than p = 500 at the same SNR (median runtime 327 vs 12 s at SNR 0.5, 4,826 vs 46 s at SNR 1, 9,548 vs 134 s at SNR 2, 8,807 vs 131 s at SNR 3), and escalation to tier 1 concentrates at p = 5000 (193 of 221), most at SNR = 1 (107 / 200).
- Facts on the slow tail: 58 finished fits ran > 6 h, all at p = 5000; 52 of them are exact. The 6 non-exact: 4 at SNR = 1 (S1_06 ×3, S1_14 ×1) and 2 at SNR ≥ 2. At p = 5000, SNR ≥ 2, fits > 6 h are exact 52 / 54 vs 310 / 327 for faster fits. All 19 pending fits have already run > 8.7 h.
- *Reading (OURS, not tested):* because long-running fits so far recover S0 at least as often as fast ones, the 19 pending fits are unlikely to lower the † cells much; the honest bounds are the "range at 100" column. The batch-1 timeouts look like a time-limit effect, not a failing regime: the reruns all finished under the old 42,900 s and all recovered S0. A pending fit that passes ≈ 85,800 s would still count as a computational failure.

## g. Data manifest and cross-checks

| item | value |
|---|---|
| staging path | `/home/fb31/Bayesian-Variable-Selection/_local/engineering/staging/S1_interim_20261127T014708Z/smcbvs/` (made read-only after the pull) |
| source | `nots:/scratch/fb31/SMC-BVS/runs/S1S2/smcbvs/S1_XX/rep_RRR.{json,rds}`, one `rsync -a` stream, `nice -n 19 ionice -c3` on Owls; include filter `S1_??/rep_???.{json,rds}` (no `*.tmp`) |
| files | **3,164** (1,583 json + 1,581 rds; 133,247,168 bytes). The 2 json without rds are the superseded S1_08 rep 12 / 17 timeouts. |
| manifest | `MANIFEST.sha256` in the staging root: `sha256sum` of every file, paths relative to the staging root, `LC_ALL=C` sorted by path |
| sha256 of the manifest | **`d870e824fc42665de65c11870b9a32690c2715feb84c8694856d594400360a10`** |
| also in staging root | `s1_interim.R` (script), `squeue_pre.txt` (snapshot), `pending.tsv`, `per_record.tsv` (one row per task), `pooled.tsv` |

**Cross-check, batch 1 (reps 1–25) staging vs the Owls runs copy** (`/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/smcbvs/`, sha256 of every file):
- Owls 790 files, staging 798. **782 files are byte-identical.**
- All 16 differences are `b1r` reruns, as expected: S1_15 rep 14 and S1_16 reps 5, 9, 11, 12, 13, 14, 17. For each, the Owls json is the batch-1 timeout and has no rds; staging holds the rerun's ok json and its rds (8 json differ, 8 rds new).
- S1_08 reps 12 and 17 (reruns still running): Owls and staging hold the same timeout json.
- **No other difference.**

**Cross-check against the unmodified `aggregate.R`:** run from a scratchpad copy of `harness/` + `specs/settings.tsv` (byte-identical to f4778774) with `--out <staging root> --method smcbvs --suite 1`; output copied here as `results_S1_smcbvs_INTERIM_aggregateR.{tsv,md}`. Per-setting successes, failure splits and E-flag counts agree with section a, with two intended differences: `aggregate.R` divides by 100 (pending = missing = non-success), and it counts the 2 superseded S1_08 timeout jsons as computational failures (S1_08 there: 86/100, 91 ok / 2 failed / 7 missing). The runs dir on Owls was not written to.
