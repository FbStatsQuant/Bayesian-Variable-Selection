# Designer A — REQUEST_NOW (2026-11-27)

## Q1. Quick same-seed cause check on Owls (new, 10:45; answers the manager's offer in the FIX order)

**Decision it settles.** Whether the 269 fits contain cases of form (a): list mass that the final particles do not
hold. The archive can only bound this from PIPs (59 fits, script 18); the records keep no particles. Eight reruns
with the verified export copy **measure** it, hours before X1's fresh fits can (gate G-M of `../JOINT_PLAN.md`, X6).
It changes no algorithm and no package. It decides only whether fix M is worth sending to Theory and HQ.

**What to run.** Same data and method seeds as the campaign (reps 1–100, a diagnostic run). Engine: the verified
export copy, `perf_engine/smcbvs_core_export`, through `perf_engine/verify/driver.R` (it saves the full fit object:
final particles, the whole list, HPM provenance, triggers by tier). Output to a new folder, not to `verify/fits`.

| group | setting | rep | tier | raw gap (nats) | PIP difference | stored time (s) |
|---|---|---|---|---|---|---|
| differ | S2_080 | 80 | 1 | 13.16 | 1.00 | 474 |
| differ | S2_070 | 94 | 0 | 12.43 | 0.76 | 403 |
| differ | S2_090 | 10 | 0 | 12.30 | 0.84 | 221 |
| differ | S2_100 | 64 | 0 | 11.66 | 0.75 | 303 |
| differ | S2_070 | 4 | 1 | 10.79 | 1.00 | 669 |
| differ | S2_080 | 6 | 0 | 9.59 | 0.51 | 564 |
| agree | S2_070 | 98 | 0 | 7.24 | 0.03 | 1,105 |
| agree | S2_100 | 8 | 1 | 8.33 | 0.02 | 1,711 |

**Cost.** 8 fits, stored time 5,450 s = **1.5 core-h on Owls, 0 billed on NOTS**. Eight parallel processes: about
30 minutes of wall time.

```bash
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1
E=/home/fb31/Bayesian-Variable-Selection/_local/engineering
OUT=$E/reports/S1S2/perf/experiments/Q1_cause_check; mkdir -p $OUT/logs
cd $E/perf_engine/verify
printf '%s\n' "S2_080 80" "S2_070 94" "S2_090 10" "S2_100 64" "S2_070 4" "S2_080 6" "S2_070 98" "S2_100 8" |
  xargs -P 8 -L 1 bash -c 'nice -n 19 Rscript driver.R '$E'/perf_engine/smcbvs_core_export q1 $0 $1 '$OUT' > '$OUT'/logs/$0_rep$1.log 2>&1'
# read-out (30 s; tested on the 30 verification fits, out/20_readout_selftest_verify30.tsv):
Rscript $E/reports/S1S2/perf/designer_A/scripts/20_quick_cause_readout.R $OUT/q1 $OUT/readout.tsv
```

**Read-out, declared before the run** (`scripts/20_quick_cause_readout.R`; per fit, on the whole stored list):

- `u`: share of the list mass that the pooled final particles under-weight; `absent`: share on models that no final
  particle holds; `hpm_m`, `hpm_isl`: particle share on the HPM, pooled and per island.
- `hpm_calib`: was the HPM already in the calibration list (so the final run inherited it and still did not hold it)?
- `t0_trig`: tier-0 triggers, which the campaign records do not keep.

**How I will read it.**

1. Check first that each rerun reproduces the stored `log_Z` and `log_Z_list` (same seeds; Owls and NOTS may differ
   in the last digits). A fit that does not reproduce is reported and not used.
2. **Form (a) is confirmed** if u ≥ 0.5 in at least 5 of the 6 "differ" fits and u < 0.2 in both "agree" fits. Then
   §4 of the plan states form (a) as measured in the archive, and I ask for Theory's rating of fix M.
3. **Form (a) is not confirmed** if u < 0.2 in at least 5 of the 6 "differ" fits. Then the PIP difference has another
   cause, fix M is dropped, and X6 leaves the plan.
4. Anything between: no change to the plan; gate G-M on X1 decides.

In every case the class in the plan stays (b) and fix E stays the adopted fix. No package changes.

---

## X1 baseline (09:39; launched by the manager, tranches a + b)

One run, safe to start before my revised diagnosis: it is the **frozen v3.1.1 baseline on fresh seeds**, so nothing I
find later can change its definition. It decides the selection-rule option (MPM vs HPM vs list-PIP MPM) and is the
control arm of every variant. Full spec: `../JOINT_PLAN.md`, X1 (it replaces `EXPERIMENTS_REQUESTED.md`, E1).

## What to run

- **Engine:** v3.1.1, frozen, no change. Harness call as in the campaign:
  `Rscript harness/run_one.R --method smcbvs --setting ID --reps LO-HI`, 1 CPU per task, 24 h limit.
- **Seeds:** campaign rules (`data_seed = 500000000 + 1e6·suite + 1000·cell + rep`;
  `method_seed_of(data_seed, "smcbvs")`). **Reps 141–160.** (My Owls screen already read reps 101–140.)
- **Harness copy, output only (no engine change):** keep in the rds
  1. `pip_r` (per-island PIPs of the final run; the engine returns it, `v3_run.R:160-162`);
  2. the calibration triggers of every tier (`flags$triggers_by_tier`, built at `Scripts/SMC_BVS/core/v3_calib.R:182`).
  The final particles are no longer requested (the engine does not return them; no engine edit).
- **Output tree:** separate from the campaign records.

## Tranches (same as X1 a, b, c of `../JOINT_PLAN.md`)

| Tranche | Settings | Reps | Fits | core-h | billed |
|---|---|---|---|---|---|
| a | S2, n = 50, ν = 6: S2_010, 020, 030, 040, 050, 060 | 141–160 | 120 | 31 | 63 |
| a | S1, p = 500, SNR 2 and 3: S1_03, S1_04, S1_11, S1_12 | 141–160 | 80 | 3 | 6 |
| b | S2, n = 100, ν = 6: S2_070, 080, 090, 100, 110, 120 | 141–160 | 120 | 61 | 121 |
| c | S2, ν = 3.52, both n: S2_009, 019, 029, 039, 049, 059, 069, 079, 089, 099, 109, 119 | 141–160 | 240 | 52 | 104 |
| | **Total** | | **560** | **147** | **294** |

Cost estimates are the mean fit times of the same settings in the campaign (`out/timing_per_fit.tsv`).
Tranches a and b (190 billed CPU-h) are the minimum package of the joint plan; c is the ν = 3.52 guard stratum.
The tranches do not depend on each other.

Not in this request: the S1 p = 5,000 fits and the 40-fit low-signal guard slice (both are control arms for the
calibration variant only, joint plan X4), and every variant arm. All settings here are feasible cells
(S1 SNR ≥ 2, S2 ν ≥ 3.52), as the owner framing asks.
