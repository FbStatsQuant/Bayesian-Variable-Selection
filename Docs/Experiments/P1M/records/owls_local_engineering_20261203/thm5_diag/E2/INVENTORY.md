# E2 inventory: what is already stored, per data set (read-only; no runs)

Lead: THM5-DIAG. Request: `git show b16f41ad:Theory_work/Dept/thm5/ENG_REQUEST.md` §2 E2 (S1/S2 rds part and 1M JSON part; binary `.bin` left to the lead on NOTS).
All F are natural-log posterior scores F(S) = log γ₁(S). Nothing was run (no fit, engine, NOTS) and no record was edited.
Every per-dataset number below is repeated with its `source` (file + field) inside `E2/<dataset_id>/*.json` (each value is `{"value":…, "source":…}`); the tables here are generated from those files by `_scripts/build_inventory.py`.

**Dataset ids.** S1/S2: `<setting>_rep<r>` (rds `runs/S1S2/smcbvs/<setting>/rep_00<r>.rds`). 1M family (records under `records/p1m_s1/`): `901_perm`=L_p1e6_c901_snr3_perm_r01, `901_idx`=L_p1e6_c901_snr3_r01 (index order), `902_perm`=L_p1e6_c902_snr2_perm_r01, `903_perm`=L_p1e6_c903_snr1p5_perm_r01, `904_perm`=L_p1e6_c904_snr1_perm_r01, `R1a`=R1a_p5000_S1_07_r01, `R1b`=R1b_p1e5_c907_snr2_r01, `R1c`=R1c_p1e5_c907_snr2_perm_r01.
**Design.** truth.json's top-level `design`/`rho` was NOT used or reported. All 8 records are AR(1) ρ = 0.6 (original column order), from `truth.json:generator_info.rho_generating = 0.6` / `generator_info.data_generator`; the 5 `_perm` records are column-shuffled copies (`generator_info.permuted`, `perm.json`). 1M columns are 1-based file-index space (permuted for `_perm`); `eval.bin.json` `pip.*.argmin_true/argsup_null` are 0-based (result.json's are 1-based).

## Files per dataset directory
`ls0.json` (a), `provenance.json` (b), `pip_stored.json` + `pip_stored.csv` (c; 1M also `pip_true.csv`; S1/S2 also `per_island_logZ_minESS.csv`), S1/S2: `stage_table.csv`, `ess_per_stage.csv`, `meta_budgets.json` (d).

## Summary of what is and is not stored

| item | S1/S2 rds (20) | 1M-family JSON (8) |
|---|---|---|
| LS0 moves / termination / centre F / returned F / n_evaluated / cap | **not stored** (only 3 flags + LS0 seconds + a preflight worst-case estimate) | **stored**: `eval.bin.json fit.meta.ls0.{moves,termination,centre_F,returned_F,n_evaluated,local_certified,local_limit}`, `fit.meta.ls0_cap`, `fit.meta.mode_size` |
| LS0 path (move type, variables), start-mode members, returned-model members | **not stored** | **not stored** (only `mode_size` and the two F values) |
| HPM provenance phase/stage/round/φ/mechanism/island/particle | **not stored** | **stored**: `eval.bin.json selection.prov_hpm_ev` (= `fit.meta.hpm_ev`), `prov_hpm_phase/phi/mech` |
| HPM, hpm_F, F(S0), hpm==S0, MPM==S0 | stored (`extra$hpm`, `extra$hpm_F`, `diag_post$logpost_S0`, `extra$mpm_list`, `support`) | stored (`selection.hpm`, `F_hpm`, `F_S0`, `hpm_eq_S0`, `mpm_eq_S0`) |
| per-round (measured round) PIP | **not stored** | **not stored** in JSON |
| per-island PIP vector | **not stored** | **not stored** in JSON; only the across-island spread summary `eval.bin.json pip.island_spread` (max sd / max range over all columns) |
| per-island MPM | **not stored** | **not stored** in JSON |
| per-island log Z | stored `extra$log_Z_r` (4 values) | stored `island_<i>.bin.json:logZ` (16), = `eval.bin.json evidence.logZ_r`; `collect/island_logZ.json` for 901_perm, 902_perm, 903, 904 only |
| per-island min ESS | derivable from `extra$ess_per_stage` (all islands, all bridge stages); global min in `extra$ess_min` | stored `result/result.json ess.per_island[].min_ess/min_ess_over_N/stage_of_min` (16); per-stage ESS vectors only in `collect/ess_flagged.json` (901_perm, 902_perm: flagged islands) and `collect/island16.json` (903, 904: island 16) |
| per-stage table | `extra$stage_table` (30 cols) written verbatim; covers pilot + diag rounds + final_bridge only, **not** burn-in or measured rounds | none in JSON |
| merged PIP | `pip` (primary) and `extra$pip_list` (top-store list; differs from `pip` by up to 0.108 abs, see below) | `result/result.json pip.true_pip` (10 true), `eval.bin.json pip.{T,Z,eq}` summaries (min_true, sup_null, …) |

## Main table (one row per dataset)

Column sources. **S1/S2:** LS0 flags `extra$flags$ls0_improved/ls0_hpm_changed/ls0_local_limit`; hpm=S0: derived `setequal(extra$hpm, support)`; MPM=S0: derived `setequal(extra$mpm_list, support)`; F(S0) `diag_post$logpost_S0`; [hpm_F] `extra$hpm_F`; stage_table rows `nrow(extra$stage_table)` with (pilot+diag+final_bridge) = row counts by `phase`; n_stages_final `summary$n_stages_final`; per-island `extra$ess_min$n_stages_per_island` (= final_bridge rows per island, checked); N `extra$N_particles`; islands `extra$islands`; L, H0, ell `extra$budgets$L/H0/ell` (`Hm` is not stored in the rds; only `H0`).
**1M:** `eval.bin.json fit.meta.ls0.*`; `fit.meta.ls0_cap`; `fit.meta.mode_size`; flags `fit.meta.flags.ls0_*`; HPM provenance `selection.prov_hpm_ev.{phase,island,stage,round,phi,mechanism,particle}`; `selection.hpm_eq_S0`, `mpm_eq_S0`, `F_S0`; min ESS `result/result.json ess.per_island[].min_ess`; "flagged" = `result/result.json ess.low_ESS_by_files`.

### A. S1/S2 (20 rds records; all values from the rds named in `provenance.json`/`ls0.json`)

| dataset | LS0 moves / termination / centre F / returned F | LS0 flags improved / hpm_changed / local_limit | HPM provenance (phase/stage/phi/mech) | hpm = S0 ? / MPM = S0 ? | F(S0) [hpm_F] | per-island PIP | per-round PIP | stage_table rows (pilot+diag+bridge) | n_stages_final / per-island | N, islands, L, H0, ell |
|---|---|---|---|---|---|---|---|---|---|---|
| S1_02_rep1 | not stored | False / False / False | not stored | False / False | -737.7515 [-705.0691] | not stored | not stored | 27 (3+12+12) | 12 / 3 | 2500, 4, 9, 512, 10 |
| S1_02_rep2 | not stored | False / False / False | not stored | False / False | -721.0867 [-694.7588] | not stored | not stored | 9 (1+4+4) | 4 / 1 | 2500, 4, 9, 512, 10 |
| S1_03_rep1 | not stored | False / False / False | not stored | True / True | -609.2258 [-609.2258] | not stored | not stored | 366 (14+264+88) | 88 / 22 | 2500, 4, 9, 512, 10 |
| S1_03_rep2 | not stored | False / False / False | not stored | True / True | -600.5048 [-600.5048] | not stored | not stored | 27 (3+12+12) | 12 / 3 | 2500, 4, 9, 512, 10 |
| S1_04_rep1 | not stored | False / False / False | not stored | True / True | -450.2078 [-450.2078] | not stored | not stored | 432 (16+312+104) | 104 / 26 | 2500, 4, 9, 512, 10 |
| S1_04_rep2 | not stored | False / False / False | not stored | True / True | -488.6406 [-488.6406] | not stored | not stored | 268 (12+192+64) | 64 / 16 | 2500, 4, 9, 512, 10 |
| S1_06_rep1 | not stored | False / False / False | not stored | False / False | -724.3998 [-704.7411] | not stored | not stored | 581 (9+520+52) | 52 / 13 | 5000, 4, 9, 1024, 13 |
| S1_06_rep2 | not stored | False / False / False | not stored | False / False | -726.3103 [-701.7055] | not stored | not stored | 813 (13+720+80) | 80 / 20 | 5000, 4, 9, 1024, 13 |
| S1_07_rep1 | not stored | False / False / False | not stored | True / True | -525.3065 [-525.3065] | not stored | not stored | 1107 (15+1008+84) | 84 / 21 | 5000, 4, 9, 1024, 13 |
| S1_07_rep2 | not stored | False / False / False | not stored | True / True | -556.0344 [-556.0344] | not stored | not stored | 859 (19+720+120) | 120 / 30 | 5000, 4, 9, 1024, 13 |
| S2_030_rep1 | not stored | False / False / False | not stored | False / False | -74.6793 [-72.8995] | not stored | not stored | 537 (9+480+48) | 48 / 12 | 2500, 4, 6, 512, 11 |
| S2_030_rep2 | not stored | False / False / False | not stored | True / True | -64.8117 [-64.8117] | not stored | not stored | 1192 (28+1084+80) | 80 / 20 | 10000, 4, 6, 512, 11 |
| S2_070_rep1 | not stored | False / False / False | not stored | True / True | -127.8658 [-127.8658] | not stored | not stored | 713 (17+596+100) | 100 / 25 | 2500, 4, 7, 512, 11 |
| S2_070_rep2 | not stored | False / False / False | not stored | False / False | -118.4322 [-117.4015] | not stored | not stored | 750 (38+616+96) | 96 / 24 | 10000, 4, 7, 512, 11 |
| S2_089_rep1 | not stored | False / False / False | not stored | False / False | -160.9890 [-146.5663] | not stored | not stored | 327 (7+300+20) | 20 / 5 | 10000, 4, 7, 512, 11 |
| S2_089_rep2 | not stored | False / False / False | not stored | False / False | -159.8325 [-147.7755] | not stored | not stored | 398 (10+368+20) | 20 / 5 | 10000, 4, 7, 512, 11 |
| S2_090_rep1 | not stored | False / False / False | not stored | True / True | -116.4327 [-116.4327] | not stored | not stored | 955 (19+832+104) | 104 / 26 | 2500, 4, 7, 512, 11 |
| S2_090_rep2 | not stored | False / False / False | not stored | True / True | -123.0122 [-123.0122] | not stored | not stored | 1264 (28+1136+100) | 100 / 25 | 10000, 4, 7, 512, 11 |
| S2_120_rep1 | not stored | False / False / False | not stored | False / False | -131.6310 [-97.8940] | not stored | not stored | 716 (12+640+64) | 64 / 16 | 2500, 4, 7, 512, 11 |
| S2_120_rep2 | not stored | False / False / False | not stored | False / False | -124.8521 [-91.8508] | not stored | not stored | 460 (12+392+56) | 56 / 14 | 2500, 4, 7, 512, 11 |

### B. 1M / p=1e5 / p=5000 (8 records; JSON only)

| dataset | LS0 moves / termination / centre F / returned F / n_evaluated | ls0_cap, mode_size | LS0 flags improved / hpm_changed / local_limit | HPM provenance (phase / island / stage / round / phi / mechanism / particle) | hpm = S0 ? / MPM = S0 ? | F(S0) | per-island PIP | per-round PIP | per-island logZ / min ESS |
|---|---|---|---|---|---|---|---|---|---|
| 901_perm | 1 / no_improvement / -478.7452 / -358.3768 / 21999800 | 30, 10 | False / False / False | pilot / 0 / 1 / 1 / 0.1105 / gibbs_flip / 2 | True / True | -358.3768 | not stored (only spread summary) | not stored | 16 stored / min 602, flagged: True |
| 901_idx | 0 / no_improvement / -358.3768 / -358.3768 / 10999900 | 30, 10 | False / False / False | table / 0 / 1 / 0 / 0.0000 / table / 0 | True / True | -358.3768 | not stored (only spread summary) | not stored | 16 stored / min 2051, flagged: False |
| 902_perm | 5 / no_improvement / -656.0811 / -532.4998 / 50999645 | 25, 5 | False / False / False | final_bridge / 1 / 6 / 6 / 0.2427 / gibbs_flip / 430 | True / True | -532.4998 | not stored (only spread summary) | not stored | 16 stored / min 776, flagged: True |
| 903_perm | 2 / no_improvement / -713.4908 / -696.5970 / 15999943 | 24, 4 | False / False / False | pilot / 0 / 9 / 9 / 0.8179 / gibbs_flip / 424 | True / True | -681.4305 | not stored (only spread summary) | not stored | 16 stored / min 1563, flagged: False |
| 904_perm | 0 / no_improvement / -697.9817 / -697.9817 / 1999999 | 21, 1 | False / False / False | table / 0 / 60248 / 0 / 0.0000 / table / 0 | False / False | -744.3397 | not stored (only spread summary) | not stored | 16 stored / min 2010, flagged: False |
| R1a | 0 / no_improvement / -525.3065 / -525.3065 / 54900 | 23, 10 | False / False / False | table / 0 / 1 / 0 / 0.0000 / table / 0 | True / True | -525.3065 | not stored (only spread summary) | not stored | 16 stored / min 2048, flagged: False |
| R1b | 0 / no_improvement / -538.2601 / -538.2601 / 1099900 | 27, 10 | False / False / False | final_bridge / 11 / 6 / 6 / 0.9092 / gibbs_flip / 1252 | True / True | -538.2601 | not stored (only spread summary) | not stored | 16 stored / min 2090, flagged: False |
| R1c | 2 / no_improvement / -574.9887 / -538.2601 / 2999755 | 25, 8 | False / False / False | final_bridge / 1 / 1 / 1 / 0.1075 / gibbs_flip / 413 | True / True | -538.2601 | not stored (only spread summary) | not stored | 16 stored / min 1858, flagged: False |

### C. 1M-family LS0 vs F(S0) (derived from the stored fields; each dataset's `ls0.json` carries value + source for every number)

| dataset | start-mode size | centre F (start mode) | returned F | F(S0) | centre - F(S0) | returned - F(S0) | hpm_F - F(S0) | returned == F(S0)? | centre == F(S0)? | fit.meta.ls (2nd summary): moves / termination |
|---|---|---|---|---|---|---|---|---|---|---|
| 901_perm | 10 | -478.7452 | -358.3768 | -358.3768 | -120.3684 | 0.0000 | 0.0000 | True | False | 0 / no_improvement |
| 901_idx | 10 | -358.3768 | -358.3768 | -358.3768 | 0.0000 | 0.0000 | 0.0000 | True | True | 0 / no_improvement |
| 902_perm | 5 | -656.0811 | -532.4998 | -532.4998 | -123.5813 | 0.0000 | 0.0000 | True | False | 0 / no_improvement |
| 903_perm | 4 | -713.4908 | -696.5970 | -681.4305 | -32.0603 | -15.1665 | 0.0000 | False | False | 0 / no_improvement |
| 904_perm | 1 | -697.9817 | -697.9817 | -744.3397 | 46.3579 | 46.3579 | 46.3579 | False | False | 0 / no_improvement |
| R1a | 10 | -525.3065 | -525.3065 | -525.3065 | 0.0000 | 0.0000 | 0.0000 | True | True | 0 / no_improvement |
| R1b | 10 | -538.2601 | -538.2601 | -538.2601 | 0.0000 | 0.0000 | 0.0000 | True | True | 0 / no_improvement |
| R1c | 8 | -574.9887 | -538.2601 | -538.2601 | -36.7285 | 0.0000 | 0.0000 | True | False | 0 / no_improvement |

### D. S1/S2 records where HPM != S0 (derived from rds extra$hpm vs support; F from extra$hpm_F, diag_post$logpost_S0)

| dataset | hpm miss / add | hpm_F - F(S0) | pi_S0 (diag_post$pi_S0) | best_rival (diag_post$best_rival) |
|---|---|---|---|---|
| S1_02_rep1 | 9 / 0 | 32.6824 | 0.0000 | 10 |
| S1_02_rep2 | 7 / 0 | 26.3280 | 0.0000 | 2,3,10 |
| S1_06_rep1 | 8 / 0 | 19.6586 | 0.0000 | 4,10 |
| S1_06_rep2 | 9 / 0 | 24.6048 | 0.0000 | 10 |
| S2_030_rep1 | 4 / 0 | 1.7799 | 0.0216 | 1000 |
| S2_070_rep2 | 0 / 1 | 1.0308 | 0.0643 | 1,112,223,334,445,556,667,778,845,889,1000 |
| S2_089_rep1 | 9 / 0 | 14.4228 | 0.0000 | 1 |
| S2_089_rep2 | 10 / 0 | 12.0570 | 0.0000 | (empty model) |
| S2_120_rep1 | 7 / 0 | 33.7370 | 0.0000 | 2,5,8 |
| S2_120_rep2 | 6 / 0 | 33.0013 | 0.0000 | 1,3,6,9 |

## Reading notes on the tables

* **S1/S2 LS0.** All 20 records have `ls0_improved = ls0_hpm_changed = ls0_local_limit = FALSE`. Nothing else about LS0 is stored, so the H-C question "does an increasing single-move path from the start mode to S₀ exist on S1/S2" cannot be answered from these files; it needs the LS0 re-run (deterministic from the start mode) or E1.
* **1M LS0 vs F(S0)** (table C). From the start mode, steepest ascent ends at F(S₀) (returned F = F(S0) to 1e-8) in 901_perm (1 move), 902_perm (5 moves), R1c (2 moves); the start mode already scores F(S0) with 0 moves in 901_idx, R1a, R1b; it stops 15.1665 **below** F(S0) in 903_perm (2 moves, `no_improvement`: the certified local maximum of the request); in 904_perm the start mode (size 1, F −697.98, 0 moves) scores 46.3579 **above** F(S0), so HPM ≠ S0 and S0 is not the posterior mode there. The stored F values do not say whether the returned model *is* S₀ or only an F-tie with it; its members are not stored.
* **`ls0_improved` semantics.** It is FALSE in 901_perm/902_perm/R1c although LS0 climbs 120.4/123.6/36.7 in F: the flag compares against the SMC HPM found before LS0 (`fit.meta.hpm_before_ls0_F` = F(S0) there), not against the start mode.
* **HPM provenance (1M).** `selection.prov_hpm_ev` is the event at which the stored HPM was recorded (as stored; the engine definition of "first" vs "best" was not verified here). 901_perm and 903_perm: `phase = pilot`, `island = 0` (the calibration pilot, not one of the 16 final islands), φ = 0.1105 and 0.8179; 902_perm island 1 stage 6 φ = 0.2427, R1b island 11 stage 6 φ = 0.9092, R1c island 1 stage 1 φ = 0.1075 (all `final_bridge`, `gibbs_flip`); 901_idx, R1a, 904_perm: `phase = table`, `mechanism = table`, `island 0` (the start-mode table entry, i.e. the HPM is the start mode itself; for 904_perm that start mode is the wrong mode). `seg/sub/unit/xph/position/tier/iter` are reported verbatim in `provenance.json:hpm_ev_full`, not interpreted.
* **S1/S2 HPM provenance** is not stored at all (no phase/stage/round/φ/mechanism/island/particle). `extra$stage_table` has no per-stage best F or best model, and its `stage_fields_missing` states "mean model size and a resample flag per stage are not recorded by the engine".
* **S1/S2 stage_table** has three phases: `pilot` (island 0), `diag` (calibration rounds on islands 1..4, `grid_label` preliminary/rebuild_k) and `final_bridge` (islands 1..4, `n_stages_per_island` rows each; `summary$n_stages_final` = islands × per-island, checked for all 20). The L burn-in and the measured rounds are not rows. S1_02_rep2 has a one-stage bridge (φ = 1 only; `extra$ess_min$n_stages_per_island` = 1).
* **Two PIP vectors in the rds.** `pip` (primary; the MPM rule uses it) and `extra$pip_list` differ: max |pip − pip_list| ranges from 0.0006 (S1_02_rep1) to 0.1077 (S2_030_rep1); see `pip_stored.json:stored_pip_objects.pip_vs_pip_list_max_abs_diff`. `pip_stored.csv` lists both for the 10 truths and the 20 largest nulls by `pip`.
* **1M island ESS.** Min ESS/N per island is 0.2407 on the lowest island of 901_perm (`collect/ess_flagged.json global_min`: island 16, stage 1) and low-ESS flagged in 901_perm and 902_perm; 903_perm min 0.6254 (island 1, stage 18).
* **904_perm island agreement.** `eval.bin.json pip.island_spread`: `max_sd` 0.0326, `max_range` 0.1197, `n_sd_over_target` 2 (target 0.005), `target_met` False (column 656950, 0-based). All other 7 records meet the target (max_sd ≤ 0.0027).

## Not stored (explicit list)

1. S1/S2 rds: LS0 moves, termination, centre F, returned F, n_evaluated, ls0_cap, path (move types/variables), start mode (searched all 281 distinct nested paths of the 20 rds: `_scripts/rds_all_paths_counts.csv`; only the 3 `ls0_*` flags, `timings$final_detail$ls0`, `preflight$ls0_worst_case` (an operational pre-run estimate: scans, requests, est_seconds) and `budgets`).
2. S1/S2 rds: HPM phase/stage/round/φ/mechanism/island/particle; `Hm` (only `H0`); per-round PIP (`rb_round` absent); per-island PIP; per-island MPM; burn-in/measured-round rows.
3. 1M JSON: LS0 path and move types/variables; start-mode and returned-model members (mode_size and F only); per-round PIP; per-island PIP vectors; per-island MPM. `fit.bin.json` has no LS0 field beyond `hpm_F` and `timings.ls0_seconds`; `island_<i>.bin.json` holds only logZ, hashes, timings, T/L/Hm/N/B (no PIP, no ESS). These are in the island/fit/setup `.bin` files on NOTS (lead).
4. 1M `collect/island_logZ.json` is absent for 901_idx, R1a, R1b, R1c (per-island logZ is still in `island_<i>.bin.json:logZ` and `eval.bin.json evidence.logZ_r`); per-stage ESS vectors exist only for the islands in `ess_flagged.json` (901_perm, 902_perm) and `island16.json` (903_perm, 904_perm).
5. `R1a_p5000_S1_07_r01/rescore/` (R0/HPM/MPM/S0/random models, `models.json`) exists but was outside this request and was not read.

## Commands and scripts run (all under `E2/_scripts/`, niced, read-only on the records)

```
cd /home/fb31/Bayesian-Variable-Selection/_local/engineering
git show b16f41ad:Theory_work/Dept/thm5/ENG_REQUEST.md                       # in /home/fb31/Bayesian-Variable-Selection
nice -n 19 Rscript thm5_diag/E2/_scripts/str1.R runs/S1S2/smcbvs/S2_090/rep_001.rds   # structure of one rds
nice -n 19 Rscript thm5_diag/E2/_scripts/names_all.R      # all nested names of the 20 rds -> rds_all_paths_counts.csv
nice -n 19 Rscript thm5_diag/E2/_scripts/peek_stage.R     # stage_table phases / budgets for two rds
nice -n 19 Rscript thm5_diag/E2/_scripts/e2_s1s2.R        # writes the 20 S1/S2 dataset dirs (needs jsonlite)
nice -n 19 python3 -I thm5_diag/E2/_scripts/e2_1m.py      # writes the 8 1M-family dirs (stdlib only)
nice -n 19 python3 -I thm5_diag/E2/_scripts/build_inventory.py   # tables -> _inventory_tables.md
cat _inventory_head.md _inventory_tables.md _inventory_tail.md > INVENTORY.md
```
Script sha256: see `_scripts/SHA256SUMS`. R 4.5.2 (system `Rscript`, jsonlite) and python3 (stdlib), on Owls. No engine, no NOTS, no git commit.

