# X3/X4 v5: calibration control C1, re-targeted (lead spec, frozen 2026-11-27 ~18:15Z, before any C1 or X3 outcome)

HQ instruction (about 18:05Z): re-target X3/X4 to the fits C1 changes, with a matched baseline as the committee asked, then go. The committee v5 round does not gate these runs.

Sources:
- committee v4: Opus 5, Opus 10, Sol 4, Neon 5;
- `committee/v4/REQUIRED_v5.md` §F;
- plan draft 4, §3 X3/X4.

The designers write this into draft 5, §3. Any change to it after the first C1/X3 record lands is a deviation, and it is reported as one.

## Why C1, independent of the suites
- The final SMC run's exact unbiasedness and its correctness hold given ANY calibration that is frozen before the run (THEORY T12). Whether the tempering grid converged during calibration affects efficiency, not validity.
- An unconverged grid on its own is therefore a quality warning, not a validity failure.
- C1 keeps the flag and stops it from triggering an escalation to 4× particles on its own. Every other trigger (E1, E2, E3, grid_failure, local_limit, forced_pilot_steps) escalates as before.
- The S1/S2 compute savings are the measurement, not the reason.
- If a fallback trigger "tier-0 estimate > 1 nat below the calibration list sum" is ever proposed, its 1 nat is the engine's existing evidence-flag convention (log_Z_list − log_Z > 1). It is not set from S1/S2.

## Changed set (exact, from the records)
`CS` = X1 fits with `summary$escalated == TRUE` and whose tier-0 fired triggers, `names(which(unlist(extra$triggers_by_tier[[1]])))`, are exactly `{grid_unconverged}`. C1 changes only these fits. On every other fit C1 takes the same path with the same random numbers. X4b checks this.
- **Tranche a:** 43 of 200 changed (42 S2 + 1 S1), from the X1 records pulled at 17:57Z.
- **Expected in b, c and d:** about 10, about 120 and about 28 (`X4_prep/x4a_manifest.tsv`). The exact counts come from the records.

## Arms
All arms use the same data seed as X1, on 1 CPU. S2 tasks use `--constraint=cascadelake`, exactly as X1 and the S2 campaign. S1 p=500 tasks are unpinned, as in X1. Harness: `harness_pilot_r2` (C1 uses `perf_engine_c1`, the baseline arms use `perf_engine/smcbvs_core_export`).

| Arm | Engine | Method seed | Fits | Est. core-h (upper) | Billed (upper) |
|---|---|---|---|---|---|
| **X4a** | C1 | X1's (paired) | CS of tranches a, b and c (≈ 175) | ≤ 55 (expected about 22) | ≤ 110 |
| **X3** (matched noise arm) | v3.1.1 export (frozen) | X1's + 5,000,000 | CS of tranches a and b (≈ 53, the ν = 6 decision stratum) | ≈ 18 | ≈ 36 |
| **X4b** (identity) | C1 | X1's | the first 20 NON-changed fits of a+b in task order | ≈ 1.5 | ≈ 3 |
| **X4c** (low-signal guard) | C1 | X1's | CS of tranche d (≈ 28) | ≤ 4 | ≤ 8 |
| **X4d** (S1 p=5000, timing) | C1 | archived campaign seed | 6 archived changed fits at S1 SNR 2–3 (S1_07, 08, 15, 16) plus 2 at SNR 1 (S1_06, S1_14), the first changed reps in `X4_prep` manifest order, reps 1–100 (diagnostic) | ≤ 20 | ≤ 40 |

Total upper ≈ 197 billed; expected ≈ 115. Cumulative with X1 a–d and ASI_fresh: ≤ 560 billed, inside the HQ-approved full package plus ASI. The 25% overrun stop applies per arm.

X4d runs on the CPU family of the stored campaign record (sapphirerapids for those S1 fits; check `host`). It is a diagnostic: its time ratio is decisive, and its accuracy is descriptive only.

## Criteria (frozen)
Primary set: CS(a+b), on which C1, X3 and the X1 baseline all exist. W/L are counted per fit for exact recovery under each rule R0 (MPM), R1 (HPM) and R2 (list-PIP MPM).
1. **Failures.** C1 has no computational failure that the X1 baseline and X3 lack.
2. **Accuracy against seed noise (CS(a+b)).** For each rule, compare C1 with X3. Both arms are alternative draws on the same data; C1 uses ¼ of the final-run particles on these fits. L = fits where X3 is exact and C1 is not; W = the reverse. FAIL if, for any rule, L − W ≥ 3 AND the one-sided exact sign test gives p < 0.10.
   - Also reported: C1 vs X1 and X3 vs X1 (W/T/L), the share of identical HPMs, and the median max_j |ΔPIP_j|, for C1-vs-X1 against X3-vs-X1.
   - This test only excludes large harm on about 53 fits. The memo says so.
3. **Hamming (all of a–c, unchanged fits = ties).** The mean paired Hamming difference C1 − X1 over the 560 fits is ≤ +0.05 for each rule.
4. **Evidence.**
   - On CS(a+b): (# raw gap > 1 under C1) − (# under X1) ≤ (# under X3) − (# under X1) + 3.
   - Over all of a–c: the raw-flag rate rises by ≤ 2 points.
   - Also reported, descriptive: raw gaps against the common list bound max(log_Z_list_C1, log_Z_list_X1).
5. **Time.** Median wall of C1 on CS ≤ 0.50 × the median wall of X1 on the same fits, for S2 (cascadelake on both sides) and for X4d (same CPU family as the stored record).
6. **Low-signal guard (d).** No new failure. Total FP over CS(d) under C1 ≤ X1 total + 2. Mean Hamming difference over d's 40 fits ≤ +0.05.

**Identity (X4b).** All 20 reproduce the X1 record in every non-volatile field. Any difference stops X4 and is reported as a bug.

**Interim stop, after CS(a) has finished in both C1 and X3 (≈ 43 fits).** Stop X4 if criterion 1 or 5 fails, or if, for any rule, C1 vs X3 has L − W ≥ 4 with one-sided sign p < 0.05. No stop on a single loss.

**Decision.** Recommend C1 if criteria 1–6 and X4b hold. Otherwise keep the v3.1.1 calibration. Report the measured core-h saving by stratum, and the campaign-wide projection labelled as a projection.

## Order and slots
1. X4b and X4a/X3 on CS(a) at once.
2. Then CS(b) when b lands, CS(c) when c lands, and CS(d) when d lands.
3. X4d last.

The priority follows the throttle (x4 jobs come after X1 and ASI). There are ≤ 100 slots in total across all SMC-PERF arrays.
