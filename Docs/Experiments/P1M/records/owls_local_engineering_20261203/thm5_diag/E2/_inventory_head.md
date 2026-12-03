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

