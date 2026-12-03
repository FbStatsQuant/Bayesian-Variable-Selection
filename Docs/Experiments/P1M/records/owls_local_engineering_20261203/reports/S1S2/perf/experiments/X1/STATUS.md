# X1 / ASI_fresh / X4 — STATUS (SMC-PERF pilot on NOTS)

Last update: 2026-11-27 ~10:58 CST (16:58Z). Implementation sub-agent (manager-run). NOTS = `ssh nots`, one stream, nice/ionice.

## State at this update
| arm | state |
|---|---|
| NOTS same-platform check (3 fits) | **PASS**, bit-identical (below) |
| X1 a (200 fits: S2_010..060 + S1_03/04/11/12, reps 141–160) | submitted 16:53Z, running (100 slots) |
| X1 b (120 fits: S2_070..120, reps 141–160) | submitted 16:57Z, queued (slots shared by priority) |
| ASI_fresh (80 ASI fits on S1_03/04/11/12, reps 141–160) | submitted 16:56Z, queued (slots shared by priority) |
| X1 c (240 fits, S2 ν=3.52) | submitted 17:03Z (job 2961758), queued behind a, b, ASI by the throttle priority; runs on harness r2 |
| X1 d (40 fits, S2_006, S2_056) | submitted 17:03Z (job 2961759), lowest priority (after c); runs on harness r2 |
| X4 (C1 arm) | waits for `perf_engine_c1/VERIFY.md` = PASS |

## 1. Harness copy (output only) and deployed code, sha256
Frozen engine untouched; campaign records read-only; no git commit, no tracked file edited (everything lives under `_local/`, which is git-ignored).

* **Step 1 (triggers_by_tier).** `harness_pilot/smc/fit_smcbvs.R` did not keep the calibration triggers: the final fit's `flags` carries only the last tier's triggers (`calibration_triggers`). One line added to the adapter `extra`: `triggers_by_tier = fit$calibration$flags$triggers_by_tier` (= `v3_calib.R:182`; one list per tier). Diff: `perf_engine/harness_pilot/step1_triggers_edit.diff`; check on S2_081/93 before/after: `harness_pilot/step1_triggers_check.txt` — json keys identical (top level and `summary`), rds top-level names identical, `extra` gains only `triggers_by_tier`, 0 non-volatile differences in every other field (only `diag_sec`, a timing, differs). The json cannot change: `extra` is written to the rds only.
* **Engine copy** `perf_engine/smcbvs_core_export` (the HQ-approved output-only copy, 20 source files, `.cpp_cache` excluded): sha256 of every file identical Owls vs NOTS and identical to `VERIFY.md` list. Aggregate (sha256 of the sorted `find|sha256sum` list): `140c88ce617fd7d16b8da4f3da10782cbaeb2a378fc14ba59e10e14a34de0c58`; list in `perf_engine/verify/sha256_deploy_core_owls_nots.txt`.
* **Harness copy** `harness_pilot` (10 files, no `runs/`): identical Owls vs NOTS, aggregate `ec37f5bd6c1cabd393af04f41b9c5aa250e0b2b23462bd74f016194a15d9d89d` (`verify/sha256_deploy_harness_pilot.txt`). **Used by X1 a and b.**
* **Harness r2** `harness_pilot_r2` (HQ addition for c, d, X4 only): `harness_pilot` + one change in `harness/run_one.R`: the in-memory `.top_store` is also saved in the rds as `extra$top_store` (all models in original column indices, F, capacity, `full`, `reduced`, `compressed_bytes_full`); if its gzip size exceeded 5 MB it would keep only model strings, `F` and `weight_list`. Diff: `harness_pilot_r2/r2_vs_pilot.diff`; check (S2_081/93, 1 fit, vs the current harness_pilot record): `harness_pilot_r2/r2_check_S2_081_93.txt` — json keys identical and 0 non-volatile json differences; rds top-level names identical; `extra` gains only `top_store`; 0 non-volatile differences in all other fields. Size on that fit: 40,001 models, 0.40 MB gzip (rds 61 KB -> 460 KB), well under 5 MB. Aggregate `c1783fa4b8e275a01168e5ffd8692df941bca9fc8a9bc22e8a395155e1290e41`; identical Owls vs NOTS. Escalated fit (S2_066/40, tier 1, N = 10,000): 40,001 models, 0.41 MB gzip (rds 490 KB): the store capacity is fixed at 40,000, so the 5 MB guard is never expected to trigger. **a and b ran/run on `harness_pilot` (no top store); c, d, X4 run on `harness_pilot_r2`.**
* Compiled on NOTS inside the copy with the campaign module env (`envs/S1S2/env.sh`: GCC 14.3.0, R 4.5.2): cache key `d05ce47c9fcdf58c` (the same key as the Owls build of the same sources).
* NOTS location: `/home/fb31/SMC-BVS/_local/engineering/perf_engine/{smcbvs_core_export,harness_pilot,harness_pilot_r2,slurm,logs}`.
* Submit/sbatch scripts (Owls copies = NOTS copies): `perf_engine/slurm/` — `x1_array.sbatch` (mirror of the campaign `s1_smcbvs_array.sbatch`: same env.sh, idempotent skip, wall guard time−300 s, failed-stub json; only engine/harness copy and output root differ; a was submitted before the `X1_HARNESS` switch was added, whose default is the same `harness_pilot`), `x1_submit.sh`, `asi_fresh_array.sbatch` (campaign `bench_array.sbatch`, 2 lines changed), `asi_fresh_submit.sh`, `x1_throttle.sh`, `x1_throttle_loop.sh`, `x1_pull.sh`, `x1_samecheck.R`, `x1_sanity.R`, task lists.

## 2. NOTS same-platform check (before any array)
Jobs 2961087 (S1_03/42, sapphirerapids, node bb2u15c1) and 2961088 (S2_081/93 and S2_010/5, cascadelake, bc12u13n2), commons, 3 tasks; the stored records were produced on the same CPU family (bb4u13c1 sapphirerapids; bc11u19n1, bc11u17n2 cascadelake), R 4.5.2. Compared with the STORED campaign records `runs/S1S2/smcbvs/<setting>/rep_RRR.rds` (Owls) by `x1_samecheck.R`; full output `perf_runs/X1/samecheck/samecheck_result.txt`.

| fit | data_md5 | hpm | selected | pip | log_Z | log_Z_list | top_models | other rds/json fields except timing/host/resource | json keys |
|---|---|---|---|---|---|---|---|---|---|
| S1_03/42 | identical | identical | identical | identical | identical | identical | identical | 0 differences (21 volatile paths differ: host, started/finished, runtime, timings, peak memory, core_dir, diag_sec) | equal |
| S2_081/93 | identical | identical | identical | identical | identical | identical | identical | 0 (21 volatile) | equal |
| S2_010/5 (tier-1 escalated, 19 min) | identical | identical | identical | identical | identical | identical | identical | 0 (22 volatile) | equal |

**Result: bit-identical on all three; no STOP.** The new rds fields (`pip_r`, `final_models`, `max_size_visited`, `triggers_by_tier`) are present.

## 3. Fresh seeds
Checked before submission: no record for reps 141–160 exists anywhere — Owls `_local/` (`find rep_14[1-9]*, rep_15?, rep_160`), NOTS `/scratch/fb31/SMC-BVS` and `/home/fb31/SMC-BVS/_local` (same find), and `x1_submit.sh` / `asi_fresh_submit.sh` refuse to submit if any record of the tranche exists. Seeds are the campaign rules (unchanged `generate.R`, sha256 identical to the campaign's).

## 4. Jobs, partitions, throttle
All tasks: partition **commons**, 1 CPU, `--time=24:00:00` (X1; owner order) with the harness wall guard 86,100 s. S2 tasks 1G + `--constraint=cascadelake` (as the S2 campaign); S1 p=500 tasks 2G, unpinned (as the S1 campaign). Output root `/scratch/fb31/SMC-BVS/perf/X1/{records,logs}`; submission log `…/perf_engine/logs/submissions.tsv`.

| arm | job id(s) | tasks | notes |
|---|---|---|---|
| check | 2961087 (S1_03/42), 2961088 (S2_081/93, S2_010/5) | 3 | root `perf/X1/check/` |
| X1 a, S2 part | 2961448 (`x1a_s2`) | 120 (task ids 1–120) | S2_010..060 × 141–160 |
| X1 a, S1 part | 2961449 (`x1a_s1`) | 80 (ids 121–200) | S1_03/04/11/12 × 141–160 |
| X1 b | 2961651 (`x1b_s2`) | 120 | S2_070..120 × 141–160 |
| X1 c | 2961758 (`x1c_s2`) | 240 | S2_009,019,…,119 × 141–160; harness r2 |
| X1 d | 2961759 (`x1d_s2`) | 40 | S2_006, S2_056 × 141–160; harness r2 |
| ASI_fresh | 2961621 (`asifresh_s1`) | 80 (1 rep per task) | `perf/ASI_fresh/{records,logs}`; as `s1bm_asi_b1_P500*`: commons, 2G, 02:10:00, cascadelake, S1S2_SUITE=1 S1S2_METHOD=asi, fit limit 7200 s |

**Throttle (≤ 100 running in total over all my tasks).** `x1_throttle.sh --apply` (NOTS, read-only squeue + `scontrol update ArrayTaskThrottle` on my own arrays only) sets each array's throttle to `running + min(pending, share of free slots)` in priority order (x1a, x1b, asifresh, x1c, x1d, x4), the S1 part capped at 20; so the sum of running tasks never exceeds 100. It is driven by an Owls background loop (`x1_throttle_loop.sh`, one ssh every 4 min, log `perf_engine/slurm/throttle.log`, ends after 3 idle cycles or when `perf_engine/slurm/THROTTLE_STOP` exists). Queued count: about 520 tasks of mine (a rest, b 120, ASI 80, c 240, d 40; at most 100 running) to leave room for the deferred S2 ASI b3 submitter.

## 5. Cost guard
HQ rule: stop and report if an arm's billed CPU-h (sacct CPUTimeRAW, 2 per task) exceeds its estimate by more than 25 %: a 69 → 86; b 121 → 151; ASI_fresh 51 → 64; c 104 → 130; d 9 → 11; X4 per its estimate. Checked at every poll; none reached so far. After 8 min, a's first 58 records: 58/58 sane (json keys equal to the campaign's, new rds fields present), MaxRSS 0.26 GB of the 1 GB requested.

## 6. How to collect (Owls)
```
cd /home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_engine/slurm
./x1_pull.sh --arm X1            # list; add --go to pull: manifest sha256 on NOTS -> rsync -> sha256sum -c on Owls
./x1_pull.sh --arm ASI_fresh --go
```
Target `_local/engineering/perf_runs/<arm>/{records,logs,MANIFEST_<stamp>.sha256}`; NOTS scratch is never deleted (14-day purge: pull before 2026-12-11). Sanity of a record set: `Rscript --vanilla x1_sanity.R <records_root> <runs/S1S2>`.

## Lead rulings (2026-11-27)
* X1 d (job 2961759) put on HOLD with `scontrol hold` (not cancelled); 5 d tasks had already completed and 1 was running before the hold, 34 pending are held. Release with `scontrol release 2961759` only on the lead's order. X4 and X3 are NOT submitted (lead ruling, awaiting draft 5). X1 a/b/ASI_fresh/c continue.

---
# Update 2026-11-27 ~00:00Z (resume worker, Sonnet 5.5; T1–T3 submitted)

## T1. X1 b pulled and scoreboarded
`x1_pull.sh --arm X1 --go` (records sha256-verified on Owls; 24 running-task log files of x1c changed during the pull, so their manifest sums differ: logs only, no record). `x1_sanity.R`: 464/464 sane. sacct b: 137.5 billed (est 121, stop 151); a+b 204.8. Scoreboards: `experiments/X1/scoreboards/scoreboard_X1b*`, `scoreboard_X1ab*` (sacct inputs converted to tab in `scoreboards/sacct/`).
* X1b R1: S2 ν=6 exact 65/120 vs 60/120 (W/T/L 7/111/2, p=0.180), Ham 2.283 vs 2.583. R2: 63/120 vs 60/120 (4/115/1, p=0.375), Ham 2.175 vs 2.583.
* X1ab R1: S1 80/80 vs 80/80; S2 121/240 vs 114/240 (10/227/3, p=0.092), Ham 1.469 vs 1.572. R2: 119/240 vs 114/240 (6/233/1, p=0.125), Ham 1.378 vs 1.572.

## T2. S1 slice (X2_RULE_v5 §1), job 2965280 (`x1s_s1`)
240 tasks (`slurm/tasks_X1s.tsv`: S1_03/04/11/12 × 161–200, then S1_01/02/09/10 × 141–160), harness `harness_pilot`, engine `smcbvs_core_export`, 2G unpinned, 24 h, as X1 a S1; records `perf/X1/records`. Fresh-seed proof before submission: Owls `_local` (find per pair) 0 records; NOTS `/scratch/fb31/SMC-BVS` and `/home/fb31/SMC-BVS/_local` 0 records for the 240 pairs. Submitted with `x1_submit.sh --tranche s --throttle 20` (script extended to tranche `s`). Estimate ≈ 18 billed, stop 25. Note: the S1 array was submitted at %20, so the 4-min throttle loop saw 106/100 on its first cycle (CAP is soft by the other arrays' minimum of 1).

## T3. X3 / X4 (X4_SPEC_v5, locked)
* **CS counts (exact, from the records, `slurm/x4_cs.R`): CS(a) = 42 (41 S2 + 1 S1_12), not 43** (the spec's "42 S2 + 1 S1" is a miscount; the recomputation from the a records equals `X4/CS_a.tsv` row by row). CS(b) = 11 (S2_080 3, S2_090 3, S2_100 4, S2_120 1) → `X4/CS_b.tsv`. Escalated: a 55, b 55.
* **Engines/harnesses (sha256 re-verified Owls = NOTS, 0 mismatches):** C1 `perf_engine_c1/smcbvs_core_c1` (VERIFY PASS, compiled key d05ce47c9fcdf58c on NOTS), export core, `harness_pilot_r2`, **`harness_pilot_r2_rs`** = r2 + one line in `run_one.R` (`method_seed + as.numeric(Sys.getenv("X3_METHOD_SEED_OFFSET","0"))`; diff `harness_pilot_r2_rs/r2rs_vs_r2.diff`; engine untouched).
* **Offset-0 identity (job 2965317, S2_009/160, export engine, cascadelake, vs the X1 c record):** every non-volatile rds and json field identical, including `top_store`, `method_seed`, `data_md5` (`perf_engine/verify/x3_seedoff0_identity.txt`).
* **Seed collision check** (`x3_seedcheck.R` → `verify/x3_seed_collision_check.txt`): X3 seed = X1 smcbvs seed + 5,000,000; 0 of 8,160 X3 seeds equal any method seed of any setting × reps 1–300 × any method (codes 1–6) or any data seed; max 517,120,200 < 2^31−1.
* **Scripts:** `slurm/x4_array.sbatch`, `x4_submit.sh` (arms X4a|X3|X3chk|X4b|X4c|X4d; records `/scratch/fb31/SMC-BVS/perf/X4/records/<arm>/smcbvs/<setting>/`, logs `…/X4/logs/<arm>/`), `x4_ident.R`, task lists `tasks_X4a_ab.tsv` (= `tasks_X3_ab.tsv`; CS(a) first then CS(b); S2 then S1), `tasks_X4b.tsv`, `tasks_X4d_{sr,cl}.tsv`. S2 tasks 1G cascadelake, S1 2G unpinned (X4d: 8G, constraint of the stored host), 24 h, commons, 1 CPU.
* **Submitted (throttle manages all, initial %1):**

| arm | job id(s) | tasks | engine / harness / seed | upper est. → stop |
|---|---|---|---|---|
| X4b | 2965326 (`x4b_s2`) | 20 (first 20 non-changed of a+b: S2_010 ×12, S2_020 ×8) | C1 / r2 / X1 seed | 3 → 4 |
| X4a (CS a+b) | 2965327 (`x4a_s2`, 52), 2965328 (`x4a_s1`, 1) | 53 | C1 / r2 / X1 seed | 110 → 138 (whole arm incl. CS(c)) |
| X3 (CS a+b) | 2965329 (`x4x3_s2`, 52), 2965330 (`x4x3_s1`, 1) | 53 | export / r2_rs / X1 seed + 5,000,000 | 36 → 45 |
| X4d | 2965346 (`x4zd_s1`, sapphirerapids), 2965347 (`x4zdc_s1`, cascadelake) | 8 (S1_07/4, S1_07/5, S1_08/12, S1_08/13 on sapphirerapids; S1_15/2, S1_16/1, S1_06/3, S1_14/1 on cascadelake) | C1 / r2 / archived campaign seed (reps 1–100) | 40 → 50 |

X4d selection: changed = escalated ∧ tier-0 grid_unconverged ∧ ¬E2 (designer_A `tier0_triggers.tsv`), first changed rep of S1_07, 08, 15, 16, then the next for S1_07 and S1_08 (6 at SNR 2–3), first changed rep of S1_06 and S1_14 (SNR 1). Job names `x4zd*` sort after `x4x3` in the throttle, so X4d takes slots last. **Cost flag:** the stored baseline wall of these 8 fits sums to 59.3 core-h; at the 0.39× ratio seen on S2/p=500 C1 would bill ≈ 46 CPU-h, above the 40 upper estimate and below the 50 stop line.
* X4c (CS(d)), X4a CS(c): submitted when d / c complete (`x4_cs.R <root> c|d`).
* **Poll:** `slurm/x4_poll.sh` (events in `slurm/poll/targets.tsv`, guards in `poll/guards.tsv`, state in `poll/`); X3chk records at `perf_runs/X4/records/X3chk` are the identity check only and are not part of any scoreboard.

## Event log (resume worker)
* 00:22Z: **X4b cost-guard hit (reported to lead).** 20 fits are the first 20 non-changed fits of a+b, which include tier-1 escalated fits (other triggers), so each C1 fit takes about 10 min (11 done: mean 582 s), not the 1.5 core-h / 3 billed assumed. Billed 7.3 at 00:22Z with 9 tasks still running; projected final about 8–9 billed (stop line 4). All 20 tasks were already submitted and are running; not cancelled (identity result needs them). Poll guard for X4b raised to 12 after the report.
* 00:22Z: X4a CS(a) complete (42/42 records). X3 CS(a) still running.
* 00:22Z: S1 slice projected ≈ 23.5 billed (187 tasks done, mean 176 s per fit) against the 18 estimate, under the 25 stop line.
* 00:25Z: **X1 d complete** (40/40, billed 8.6 vs est 9). Pulled (records sha-verified; only running-task logs differ), sanity 815/815 (`x1_sanity.R` rep range widened to 141–200 for the S1 slice). Scoreboard `scoreboards/scoreboard_X1d*`: R1 Ham 4.650 vs 4.675, R2 4.675 vs 4.675 (no S1/S2 ν≥3.52 exact rows). CS(d) = 25 (S2_006 13, S2_056 12) → `X4/CS_d.tsv`, `tasks_X4c.tsv`. **X4c submitted: job 2966111 (`x4c_s2`), 25 tasks**, C1/r2/X1 seed, est ≤ 8 billed, stop 10.
* 00:30Z: **S1 slice complete** (job 2965280, 240/240 COMPLETED, billed 20.9 vs est 18, stop 25). Pulled (3350 files; 0 non-log sha mismatches), sanity 835/835. Scoreboards `scoreboards/scoreboard_S1strong_141_200*` (S1_03/04/11/12, 60 fits each = 80 from X1 a + 160 slice) and `scoreboard_S1weak_141_160*` (S1_01/02/09/10, 80 fits). Strong: R1 exact 231/240 vs R0 233/240 (W/T/L 0/238/2), Ham 0.037 vs 0.029; R2 233/240 vs 233/240 (0/240/0), Ham 0.029 vs 0.029. Weak: Ham R1 8.588 vs 8.613 (−0.025), R2 8.625 vs 8.613 (+0.013).
* 00:52Z: **ASI_fresh complete** (80/80, billed ≈ 37 vs est 51; pulled, 320 files sha-verified). Same-seed S1 gap: ASI exact 80/80 vs SMC-BVS R0, R1 and R2 each 80/80 (W/T/L 0/80/0; Hamming 0 vs 0) on S1_03/04/11/12 reps 141–160 → gap 0 on fresh seeds. Files `scoreboards/scoreboard_ASIfresh_vs_smcbvsR{0,1,2}*`.
* 00:52Z: **X4b complete, identity PASS 20/20**: `perf_engine/verify/x4b_identity.txt` (`x4_ident.R`, every non-volatile rds and json field identical to the X1 a/b record, incl. selected, hpm, log_Z, method_seed, data_md5; only `extra$top_store` added by harness r2). Billed ≈ 11 (est 3, stop 4; lead raised hard stop to 12; no cancel).
* 00:52Z: **X4a CS(a) 42/42 and CS(b) 11/11 complete; X4c 25/25 complete** (billed 2.5 vs est 8). X4c (criterion 6, descriptive readout): no failures; FP total 0 (C1) vs 0 (X1) on CS(d); FN 118 vs 118; mean Hamming difference over d's 40 fits 0.000; median wall C1/X1 on CS(d) = 123 s / 430 s = 0.29. `X4/scoreboards/scoreboard_X4c*`.
* 01:19Z: **X1 c complete** (240/240; pulled, 3360 files sha-verified, sanity 840/840). CS(c) = 115 (`X4/CS_c.tsv`, escalated 126). **X4a CS(c) submitted: job 2967111 (`x4ac_s2`), 115 tasks** at 01:18:19Z. **X3 CS(a) complete; interim readout `experiments/X4/INTERIM_CSa.md`** (stop does not fire: C1−X3 L−W = 2/0/0 for R0/R1/R2; criterion 1: 0 failures in all arms; criterion 5: median C1/X1 = 0.338 on CS(a) S2).
* 01:25Z: X1 c scoreboards `scoreboards/scoreboard_X1c*`, `scoreboard_X1abc*` (c billed 103.7 vs est 104; abc 308.6). X1c R1 Ham 5.367 vs 5.083, R2 5.112 vs 5.083, both 20/240 vs 17/240 exact; X1abc R1 S2 141/480 vs 131 (13/464/3), Ham +0.062; R2 139 vs 131 (9/470/1), Ham −0.098.
* 04:40Z: **X4d complete (8/8); X4 pulled (1100 files, sha-verified, 0 mismatches). `experiments/X4/FINAL_X4.md` FINAL: Recommend C1 (criteria 1–6 and X4b all pass).** Billed by job id (sacct pull 04:35:18Z): X4a 33.3, X3 35.8, X4b 10.8 (est 3, stop 4; lead hard stop 12), X4c 2.5, X4d 37.2; X4 total 119.8; cumulative SMC-PERF 507.6 CPU-h. No SMC-PERF jobs remain; `slurm/THROTTLE_STOP` created and `smcperf-throttle` stopped; poll stopped. The earlier cumulative 460.1 was a -S window undercount (see FINAL_X4.md).
