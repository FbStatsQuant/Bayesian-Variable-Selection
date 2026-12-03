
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

