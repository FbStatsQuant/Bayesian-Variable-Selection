# SMC-PERF joint plan (Designers A and B)

2026-11-27. Draft 2, written by Designer A after the exchange of responses, B's review of draft 1 and the owner's
reactions (`JOINT_PLAN_BRIEF.md`, last three blocks). Responses: `designer_A/RESPONSE.md`,
`designer_B/RESPONSE.md`. Designer B reviews and signs in the last section. Sources: `designer_A/out/NN_*` (cited [A-NN]),
`designer_B/DIAGNOSIS.md` and `CENSUS.md` [B], `experiments/E0_subset_enum/E0_REPORT.md` [E0], `../theory_checks/P1.md` [TH].
Theory classes are those of the sensitivity map (`Theory_work/Dept/prep/TH_PREP.md` §3, commit edd426a3).
All counts below are on the diagnosis seeds (reps 1–100) unless stated. Nothing here is a recommendation to change the
method yet: each proposal stops at "recommended for the fresh-seed test".

**Summary.** Keep the v3.1.1 posterior and sampler. Test one change on fresh seeds, the reported model. Fix the
reported evidence point so that it never falls below the certified list bound (the 269 fits). Validate the escalation
fix on the fits it actually changes. Minimum package 219 billed CPU-h; recommended 323; full at most 530.

## 1. Limiting factor

**The data and the price of the size prior set the limit; the search does not.** A best-subset reference that is told
s0 finds S0 in 2,216 of 13,600 data sets; SMC-BVS reports it in 1,365 (MPM) and holds it as its best model in 1,427
(HPM) [A-06]. In the feasible cells the reference finds S0 in 800 of 800 strong-S1 sets (SMC-BVS 759), in 764 of 800
S2 sets at ν = 6 with beta-type 1 or ρ = 0 (SMC-BVS 515), and in 482 of 800 at ν = 3.52 (SMC-BVS 81). Under BB(1, p)
and g = n, S0 beats even the empty model only above ν ≈ 5.2 (n = 50) or 4.6 (n = 100), so at ν = 3.52 it does so in
187 of 800 fits [A-14]. For contiguous signals with ρ ≥ 0.35 a proper subset of S0 outscores S0 in 200 of 200 fresh
data sets, at every ν [E0]. One fit in 13,600 has a known model better than the reported HPM [A-11]. No prior or slab
lever on the theory map gains on both suites [A-11, B, E0]. Inside this limit SMC-BVS is already first at S2 ν = 6
(523 exact of 1,200; BAS 455) and close to first in strong S1 (759 of 800; ASI 773). **The one loss that is ours is
the reported model:** the MPM from pooled SMC PIPs misses 53 to 54 recoveries of 1,200 at ν = 6 that the engine's own
outputs contain, 38 to 50 of them in the four cells with n = 100 and beta-type 1 or ρ = 0 [A-15].

## 2. Options, ranked

| Rank | Option | Expected gain (diagnosis seeds) | Cost | Theory class | Risk |
|---|---|---|---|---|---|
| 1 | **Option 1: change the reported model** to the HPM (1a) or the list-PIP MPM (1b) | S2 ν = 6: 523 → 576 (1a) or 577 (1b) of 1,200. Strong S1: 759 → 762 or 760 of 800. S2 ν = 3.52: 81 → 87 or 94 | none: both sets are already engine outputs | CHEAP (map row "selection rule MPM ↔ HPM"; see the note below for 1b) | 1a raises Hamming at ν = 3.52 by 0.156. Gains not yet seen on fresh seeds |
| 2 | **Option 0: keep v3.1.1 as is** | 0 | none | none | none. It is the outcome if the test of option 1 is not clear |
| 3 | **Option 2: calibration control C1** (compute only; the owner asked to carry it) | no recovery gain. Projected fit time −39% (S1), −51% (S2) [A-07, A-08] | engine copy, one line | CHEAP (map row "N, islands, pooling weights, escalation tiers"): the calibration stays frozen before the final run, so exact unbiasedness is kept; wording of METHODOLOGY §6.9 | the escalations may protect the evidence estimate; the saving is a projection |
| fix | **Evidence point E:** report max(log Ẑ, log_Z_list); raw Ẑ kept (ordered by the owner; §4) | the 269 reported evidences below the certified bound become 0; no recovery change | engine copy, one output function | CHEAP: reporting only. The unbiasedness theorem applies to the raw Ẑ, which stays in the output; the reported point is biased upward on the Z scale | none found; the cause (variance of Ẑ) is not removed |

Three rule results on all stored fits [A-15] (R0 = current MPM, R1 = HPM, R2 = list-PIP MPM; W, L = fits where the rule
is exact and R0 is not, and the reverse):

| Stratum (fits) | Exact R0 / R1 / R2 | Hamming R0 / R1 / R2 | R1 against R0: W, L | R2 against R0: W, L |
|---|---|---|---|---|
| S1 SNR 2–3 (800) | 759 / 762 / 760 | 0.052 / 0.049 / 0.051 | 4, 1 | 1, 0 |
| S2 ν = 6 (1,200) | 523 / 576 / 577 | 2.312 / 2.087 / 1.960 | 72, 19 | 60, 6 |
| S2 ν = 3.52 (1,200) | 81 / 87 / 94 | 5.171 / 5.327 / 5.101 | 14, 8 | 14, 1 |
| S1 SNR ≤ 1 and S2 ν ≤ 2.07 (10,400) | 2 / 2 / 2 | 7.400 / 7.404 / 7.404 | 0, 0 | 0, 0 |

**Theory's margin agrees with the ranking** [A-16, TH]. Theory's key quantity is min t² against 2 × price. Among the
1,334 S2 fits above it, exact recovery is 597 (R0), 658 (R1), 664 (R2); in the 400 fits at n = 100, ν = 6 with beta-type 1
or ρ = 0 it is 257, 307, 295 of 395. Below it no rule gains (9, 7, 9 of 10,666). The rule change recovers only what
Theory says is recoverable.

**Theory note on 1b.** No separate coverage condition is needed for selection consistency: renormalising over a list
that contains S0 can only raise the weight of S0, so if S0 is in the list and π(S0 | y) > ½ then pip_list_j > ½ exactly
for j ∈ S0, and R2 = S0. "S0 is in the list" is the condition the HPM already needs. Coverage matters only for reading
pip_list as an estimate of the PIPs. Designer B and Theory should check this one-line argument.

**Spec blocks.**

- **Option 0.** `slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: unchanged (v3.1.1) | selection rule: unchanged (v3.1.1)`
- **Option 1a (R1).** `slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: unchanged (v3.1.1) | selection rule: reported model = HPM, the highest-F visited model as the engine returns it (METHODOLOGY §6.10), native tie handling`
- **Option 1b (R2).** `slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: unchanged (v3.1.1) | selection rule: reported model = {j : pip_list_j > 1/2} (strict), with pip_list_j = Σ_{S ∈ T, j ∈ S} exp F(S) / Σ_{S ∈ T} exp F(S) over the engine's stored model list T, as the engine returns it (v3_run.R:234-267)`
- **Option 2 (C1).** `slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: kernel, tempering grid construction and final run unchanged (v3.1.1); calibration control only: grid_unconverged is reported as a flag and no longer triggers the escalation to tier 1 | selection rule: unchanged (v3.1.1)`

- **Fix E.** `slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: unchanged (v3.1.1) | selection rule: unchanged (v3.1.1)` (reporting only: evidence point `log_Z_report = max(log_Z, log_Z_list)`; raw `log_Z`, `log_Z_r` and the flag `log_Z_list − log_Z > 1` are kept)

Options 1 and 2 and fix E are independent of each other.

## 3. Experiments

Three things need runs: option 1 against option 0 (X1 + X2), option 2 against option 0 (X3 + X4), and the check of
fix E (X5). Each experiment is listed with the decision it settles.

### X1. Shared baseline arm: frozen v3.1.1 on fresh seeds

One arm serves every comparison. It runs on the approved export harness (`E/perf_engine/`: output-only patch, used
only after it is verified bit-identical to the frozen engine; if the verification fails, on the frozen engine with
`pip_r` only). Harness call as in the campaign, 1 CPU per task, 24 h limit, at most 100 slots.
core-h = campaign mean fit time of the same settings × fits (`designer_A/out/timing_per_fit.tsv`); billed = 2 × core-h.

| Tranche | Settings | Reps | Fits | core-h | Billed | Used by |
|---|---|---|---|---|---|---|
| a | S2 ν = 6, n = 50: S2_010, 020, 030, 040, 050, 060 | 141–160 | 120 | 31 | 63 | X2 primary |
| a | S1 p = 500, SNR 2 and 3: S1_03, 04, 11, 12 | 141–160 | 80 | 3 | 6 | X2 guard |
| b | S2 ν = 6, n = 100: S2_070, 080, 090, 100, 110, 120 | 141–160 | 120 | 61 | 121 | X2 primary |
| c | S2 ν = 3.52, both n: S2_009, 019, …, 119 (12 settings) | 141–160 | 240 | 52 | 104 | X2 guard |
| d | Low-signal guard: S2_006, S2_056 (ν = 0.71) | 141–160 | 40 | 5 | 9 | X4 guard only |

Order: a, b, c. Tranche d runs only if X4 is approved. No fresh S1 p = 5,000 fit is in the plan: 8 fits (62 billed
CPU-h) would hold 0.05 expected discordant pairs for the rule and 2 fits changed by C1.

### X2. Reported model: R1 and R2 against R0 (post-processing of X1, no fits)

- **Purpose.** Decides option 1 (1a or 1b) against option 0.
- **Definitions,** all read from the stored record: R0 = `selected`; R1 = `extra$hpm`; R2 = `extra$mpm_list`.
  A fit with a terminal failure counts as an empty selection for all three.
- **Primary endpoint.** Exact recovery on the 240 fits of tranches a and b at ν = 6. For each rule, W and L against R0.
  - P1: one-sided exact McNemar test (binomial upper tail at W with W + L trials; p = 1 with no discordant fit), Holm
    over the two rules at family level 0.05.
  - P2: (W − L)/240 ≥ 0.02.
- **Guards.**
  - G1: in the 80 strong-S1 fits, the rule's exact count is not below R0's.
  - G2: mean paired Hamming difference (rule − R0) ≤ +0.05 in each stratum run: S2 ν = 6, strong S1, S2 ν = 3.52.
- **Decision rule.** A rule passes if P1, P2, G1 and G2 hold.
  - No rule passes: keep v3.1.1 (option 0).
  - One passes: recommend it.
  - Both pass: recommend R2 if its mean Hamming over all fresh S2 fits run is lower than R1's by more than 0.05;
    otherwise R1, which is the method's own decision (§6.10) and needs no list-coverage statement.
  - If tranche c is not run, G2 at ν = 3.52 is untested and the recommendation says so.
- **Stop rule.** Fixed sample; no interim look changes the design. No tolerance is changed after the runs.
- **Power, from the diagnosis seeds.** Expected on 240 fits: R1 14 to 4 (p = 0.015), R2 12 to 1 (p = 0.002); both
  clear Holm. G2 at ν = 3.52: R1 expected +0.156 (standard error 0.077), R2 expected −0.070 (0.065). Tie rule:
  R2 − R1 expected −0.177 on 480 fits (0.043).
- **Also reported, no decision:** exact, Hamming, F1, TP, FP by cell and by suite; a paired bootstrap 95% interval
  (10,000 resamples within cell, RNG seed 20261127); the evidence flag rate and each rule inside flagged fits; R3, the
  Ẑ-weighted MPM over the four islands (needs `pip_r`), to show whether the loss of R0 is island weighting; exact
  recovery of each rule given Theory's predictor min t² > 2 × price (TH-CHECKS E1 on the fresh records).
- **Cost.** 0.

### X3 and X4. Calibration control C1 (the escalation fix)

- **Decision it settles.** Option 2 against option 0: is accuracy unchanged, and what is the real saving.
- **Why compute matters here.** The owner asked to carry this fix and to measure its saving. It does not move
  recovery, so it does not decide the performance question. It decides what every later run costs: up to 1,864 of the
  campaign's 3,278 core-h went to escalations with an unconverged tier-0 grid and no tier-0 E2 [A-08], which is
  3,728 billed CPU-h, 2.5 times this project's cap. The count is an upper bound, because the other tier-0 triggers
  are not in the stored records.
- **C1 definition** (a third engine copy; nothing else changes). In `v3_calibrate` (`v3_calib.R:154`):
  `fired <- any(unlist(a$triggers[setdiff(names(a$triggers), "grid_unconverged")]))`. `grid_unconverged` is still
  computed and reported. Every other trigger escalates as before.
- **Trimmed design.** C1 and the baseline take the same path with the same random numbers unless the tier-0 trigger
  set is exactly {grid_unconverged}. The X1 records keep the triggers of every tier, so the changed fits are known.
  X4 reruns only those.
  - X4a: the changed fits of tranches a–c. Expected 171 of 560 (31%) [A-08]. Cost at most their baseline time,
    55 core-h (110 billed); expected about half.
  - X4b: identity check. 20 unchanged fits rerun under C1 must reproduce the baseline record exactly. 2 core-h, 4 billed.
  - X4c: low-signal guard. Baseline on S2_006 and S2_056 (X1 d, 9 billed) and C1 on their changed fits (expected 28
    of 40; at most 4 core-h, 8 billed). 2,196 of the 5,214 escalations are at n = 50, ν < 1.
  - X4d: S1 p = 5,000, timing only. C1 on 6 campaign fits known to be changed (S1_07, 08, 15, 16; seeds 1–100, a
    diagnostic run), on the node type of the stored record. About 15 core-h, 30 billed. S1 p = 5,000 holds 816 core-h
    of these escalations, and fresh fits there cost 4 h each.
- **X3, noise yardstick.** Baseline v3.1.1 with `method_seed + 5000000` on the 12 settings at ν = 6, reps 141–145:
  60 fits, 23 core-h, 46 billed. Gives r0 = share of identical HPMs between two baseline runs and d0 = median
  max_j |ΔPIP_j|. It also shows how much log Ẑ moves between seeds on the same data (§4). If X3 is cut, criterion 3 is dropped.
- **Criteria** (C1 against baseline, paired by fit; unchanged fits count as ties).
  1. No computational failure that the baseline does not have.
  2. Exact recovery not worse: (wins − losses)/changed fits ≥ −0.02 for each of R0, R1, R2; mean paired Hamming
     difference over the 560 fits at most +0.05.
  3. Same answer up to seed noise on the changed fits among the 60 X3 data sets: share of identical HPMs ≥ r0 − 0.10;
     median max_j |ΔPIP_j| ≤ 1.5·d0.
  4. The raw evidence-flag rate over the 560 fits rises by at most 2 points.
  5. Fit time on the changed fits at most 50% of their baseline time, on the same node type.
  The guard is reported apart: failures, FP, flags, time.
- **Decision rule.** Recommend C1 only if all hold; otherwise keep the v3.1.1 calibration.
- **Stop rule.** Run the changed fits of tranche a first. Stop X4 if criterion 1, 2 or 5 fails there.
- **Reported saving.** Measured core-h by stratum, and the campaign-wide figure obtained by applying the measured
  ratios to the campaign's changed fits (labelled as a projection). In the feasible cells the saving is at most 37% of
  the fit time (55 of 147 core-h); most of the campaign-wide saving is in low-signal cells and S1 p = 5,000.
- **Not in the plan:** C2 (fewer rebuilds), which shortens the rebuilds that V11 relies on.

### X5. Check of the evidence fix E (§4)

- **Decision it settles.** Whether fix E can be adopted: the 269 cases resolve and nothing else changes.
- X5a, replay on all 13,600 stored outputs (done, `designer_B/evidence_fix/check.R`; 0 CPU-h): 526 points move up,
  all 269 flagged cases resolve, no reported point is below the bound, every pre-existing field is identical.
  Designer A's independent table gives the same two counts [A-17].
- X5b, same-seed end-to-end runs (seeds 1–100, a diagnostic run). The change sits after the last random number, so a
  refit reproduces the raw outputs and X5a is already the same-seed test of the fix. End-to-end runs check the
  plumbing only: first S2_080 reps 48 and 80 (0.3 billed), then 30 fits (20 of the 269 over all strata, both tiers and
  the largest gap; 10 unflagged). About 14 core-h, 29 billed in all. Gate: HPM, MPM, PIPs, `log_Z_r`, `log_Z`, the list
  sum, triggers, tier and status equal the stored record on the same software and node type; any mismatch stops the rollout.
- X5c, fresh seeds: the same routine applied to the X1 records, 0 extra fits. Reports the raw and corrected gap counts.
- X5d, **not in a package:** refits of all 269 flagged fits, 171 core-h, 343 billed (cap 380). Designer B requests
  it if HQ authorises; Designer A does not, because it can show nothing that X5a and X5b do not. HQ's call.

### Packages

| Package | Contents | Fits | core-h | Billed | Decides |
|---|---|---|---|---|---|
| **Minimum** | X1 a + b, X2, X5 a–c | 352 | 109 | 219 | option 1 against option 0 on exact recovery; fix E |
| **Recommended** | Minimum + X1 c | 592 | 161 | 323 | the same, with the ν = 3.52 Hamming guard, so also 1a against 1b |
| **Full** | Recommended + X3 + X4 a–d (with X1 d) | about 920 | at most 265 | at most 530 | also option 2 against option 0 |

The full figure is the worst case (C1 saves nothing on the changed fits); expected about 470 billed. X5d would add
343. All runs are 1-CPU tasks and fit within 100 concurrent slots. Any package
over 200 billed CPU-h goes to HQ before it runs. No 100-seed campaign is proposed.

## 4. The 269 fits with log Ẑ below the list bound: joint conclusion and fix

**Conclusion (A and B, reached independently): a property of the estimator. Not a code bug, and not an artifact of
the bound.** The SMC evidence is unbiased but strongly right-skewed in these cells: most runs fall below Z, a few
far above. Evidence [A-17, `designer_B/RESPONSE.md` item 3]:

1. **The bound is exact.** `log_Z_list` is the log of the sum of exp F(S) over the distinct stored models, so it is
   ≤ log Z in every fit. No stored top-50 list has a duplicate (0 of 13,600). F is re-scored to 1.4e-12 [TH]. B
   rebuilt both sides on the 269 fits to 2.85e-14. In 201 of the 269 fits a single stored model already exceeds Ẑ.
2. **Both sides are on the same scale.** Outside the affected cells the gap `log_Z_list − log_Z` is small and negative
   (medians −0.004 to −0.20): the list holds most of the estimated mass, as it should. There is no constant offset.
3. **The data agree with unbiasedness.** E[Ẑ/Z] = 1 and Z ≥ Z_list imply that the mean of Ẑ/Z_list is at least 1.
   At S2, n = 100, ν = 6 (600 fits) the mean is 0.99 (bootstrap 95% interval 0.88 to 1.14), the median 1.11, the
   maximum 33, and 33.5% of fits are below 1/e. At n = 100, ν = 3.52 the mean is 1.52 and the maximum 183. In every
   other stratum the mean is between 1.01 and 1.27. The undershoots are paid for by rare large overshoots.
4. **Where and why.** 201 of the 269 are at S2, n = 100, ν = 6; 23 at n = 100, ν = 3.52; 43 at n = 50, ν ≥ 3.52;
   none in S1. All four islands are below the bound by more than 1 nat in 207 of them. In the worst stratum the HPM is
   S0 in 82% of the flagged fits and 37% of the others: the gap appears when the posterior has a sharp mode on a
   10-variable model that the particles reach late in the tempering path. They do reach it (the local search changed
   no HPM in these fits), but the evidence sum has by then missed weight. 204 of the 269 ran at tier 1, so the
   escalation does not cure it. 130 of the 269 carry no E flag today.
5. **Effect on selection.** In the 269 fits S0 is recovered by R0 in 172, by R1 in 213 and by R2 in 214. Option 1 covers this.

**Fix E (B's candidate, adopted by A).** The reported evidence point becomes `log_Z_report = max(log_Z, log_Z_list)`.
One output function changes in a separate engine copy (`designer_B/evidence_fix/core/v3_run.R`), after the last random
number. The raw `log_Z`, the island values `log_Z_r`, the Markov lower limit and the flag "raw gap > 1 nat" are all
kept. A proposes one addition for B and Theory to accept or drop: a reported lower limit
max(log 0.05 + log Ẑ, log_Z_list), which is still valid at 95% because Z ≥ Z_list always.

**Theory impact.**
- Exact unbiasedness (`prop:unbiased`) and the identity E[Ẑ_r·PIP̂_rj] = Z·PIP_j hold for the **raw** Ẑ only. The raw
  value stays in the output and is what the Markov bound, the Ẑ-weighted pooling and the C1 criteria use.
- The reported point has expectation Z + E[(Z_list − Ẑ)₊] on the Z scale: an upward bias, positive in the affected cells.
- On every run the reported point is at least as close to Z as the raw one, on the Z and the log scale. Any
  consistency result for Ẑ therefore carries over; no new particle-limit result is claimed.
- When the report equals the list sum it is still a lower bound, not Z: mass outside the list is unmeasured.
- **Not fixed:** the variance of Ẑ itself. Reducing it means a sampler or tempering change, which is not simple and
  which the tier-1 budget does not achieve. We do not propose one. The raw-gap flag marks the fits concerned.

**Checks:** X5 in §3. The frozen v3.1.1 and the deploy folder are not touched.

## 5. Seeds

- Data: `data_seed = 500000000 + 1e6·suite + 1000·cell + rep`. **Reps 141–160** everywhere. They are disjoint from the
  campaign and diagnosis seeds (1–100), Designer A's Owls screen (101–140) and E0 (101–105).
- Method seed: `method_seed_of(data_seed, "smcbvs")`, the campaign rule. X3 adds 5,000,000 (no collision: methods
  differ by multiples of 10,000,000). X4 uses the baseline's method seed, so every comparison is paired by fit.
- Two diagnostic runs reuse campaign seeds (reps 1–100), as the brief allows: X4d (6 fits, timing) and X5b (32 fits,
  plumbing). No claim about recovery rests on them.
- One baseline arm (X1). No setting and rep is run twice with the same seed.

## 6. TH-CHECKS piggy-back (0 extra fits)

- X1 runs on the approved export harness (`E/perf_engine/`), which keeps `pip_r`, the final particle models and the
  largest |S| visited. This serves Theory's E3 (particle π̂(S0), pooled, Ẑ-weighted and per island) and E5 (cap and
  size tail) on the baseline arm. The patch is output-only and is used only after it is verified bit-identical to
  the frozen engine. If the verification fails, X1 runs on the frozen engine with `pip_r` only and E3/E5 fall back
  to the list view.
- The X1 records keep everything the campaign records have (`diag_data`, `diag_post`, the top-50 list, stage tables),
  so the TH-CHECKS scripts (`../theory_checks/scripts/`) run on them unchanged: the E1 margin (min t², price,
  residual margin), the E2 floors and E3 on up to 560 fresh fits in the feasible cells, including the strong-S1 fits
  at the beta-min boundary.
- The harness copy also keeps `flags$triggers_by_tier` (`v3_calib.R:182`), which X4 needs to know the changed fits.
- The final particles also serve §4 at no cost: in fresh flagged fits, the particle mass on the HPM per island
  against its list weight shows directly whether the particles hold the mode that the evidence sum missed.
- Engine copies, all separate from the frozen v3.1.1: the export copy (X1), the C1 copy (X4), the evidence-fix copy
  (X5). No N-ladder (HQ ruling).

## 7. Owner framing

- Feasible cells only: strong S1 and S2 at ν ≥ 3.52. No performance arm in S1 SNR ≤ 1 or S2 ν ≤ 2.07; the three rules
  give the same result there (table in §2). The only low-signal runs are the guard of X4 (40 baseline fits and their
  changed fits), because 2,196 of the 5,214 escalations are at n = 50, ν < 1.
- The one change proposed is simple: report a set the engine already returns. No constant is tuned to a benchmark.
- "Keep v3.1.1 as is" is the outcome if X2 is not clear. The plan stops after X2, X5 and (if approved) X4.
- Each experiment is trimmed to what decides: X4 reruns only the fits C1 changes; X5 uses the stored outputs and 32
  end-to-end fits instead of 269 refits.

## 8. Rejected, one line each

- **BB(1, p^u), u = 0.5, 1.5, 2 (A screen):** no value wins on both suites; u = 0.5 is S2 +12 to +69, S1 −23 [A-11], and it fails Theory's condition (1−u)A < ½ on S2 (needs u > 0.72); u > 1 is CHEAP but worsens under-selection (S2 665 → 51).
- **BB(1, p/4) (B; CHEAP):** 8 flips in 680 within-truth comparisons, none in the hard cases; S1 762 → 747 [E0, B].
- **BB(1, 1):** ROUTE-BREAKING for about log 2 per variable (Theory's note), and S1 −25 [A-06].
- **Bernoulli(10/p) (A, withdrawn):** hand-set constant, off the theory map; false positives ×8 at low signal; S1 −19.
- **Slab g = n/4, 4n (CHEAP), max(n, p²) (MODERATE) (A screen):** none wins on both suites; g = max(n, p²) gives 6 of 12,000 on S2 [A-11].
- **PIP > 0.25 (B's Q) and other thresholds:** strong S1 759 → 697 at 0.25; no asymmetric loss was asked for [A-15, B].
- **BFDR rules (A):** 7 of 800 exact in strong S1 at level 0.1.
- **HPM ∪ MPM (A's R4):** 566 of 1,200 at ν = 6, below R1 and R2, and not one rule.
- **Automatic list-PIP replacement in flagged fits (A's option 3):** the flag proves an evidence undershoot, not which PIP is right.
- **Flag-only handling of the 269 fits (A's draft 1, B's first response):** the owner ordered a fix; see §4.
- **A sampler change to cut the variance of Ẑ:** not simple; tier 1 does not cure it; fix E removes the violation at no cost.
- **C1 on all fresh fits (draft 1, 202 billed):** 69% of them are unchanged by construction; only the changed fits are rerun.
- **C2, fewer rebuilds (A):** theory cost on V11.
- **More particles, new kernels, sampler changes:** search misses 1 fit in 13,600.
- **N-ladders (Theory E7):** HQ ruling. (The particle export was first ruled out and is now approved; §6.)
- **Share of the best-subset reference as an endpoint (A):** the reference is a local search, not a certified ceiling (B).
- **Reps 101–120 for the pilot (B):** overlap with A's screen and E0.
- **Fresh S1 p = 5,000 fits (B, and A's draft 1):** 0.05 expected discordant pairs and 2 C1-changed fits in 8, for 62 billed CPU-h; replaced by X4d.
- **A HPM-only pilot at ν = 6 only (B's first request):** cannot see the Hamming loss of the HPM at ν = 3.52.

## 9. Status of the disagreements

Settled in B's review of draft 1: ν = 3.52 is in the recommended package; a tie between the rules is settled by
Hamming with the pre-declared 0.05 margin; fix E replaces the flag-only handling.

Open, for B's review of draft 2 and then for HQ:

1. **Refits of all 269 flagged fits (X5d, 343 billed).** B: run them if HQ authorises. A: X5a and X5b suffice, because
   the change is after the last random number.
2. **A's reported lower limit** max(log 0.05 + log Ẑ, log_Z_list): B and Theory to accept or drop.
3. **X4 trimmed to the changed fits, and no fresh S1 p = 5,000 fit.** New in draft 2; B asked for C1 on the full package
   and for S1 p = 5,000 fits, and has not seen this version.

## B sign-off

**Designer B signs the proposed fresh decision tests and Fix E, subject to the following binding dispositions.** Accept the ν=3.52 guard, Hamming tie-break, C1 changed-fit design and archived p=5,000 timing slice. Accept the optional reported 95% lower limit max(0.05·Ẑ, Z_list) on the Z scale: since Z_list≤Z pathwise, the event that this lower limit exceeds Z is exactly the original Markov-limit failure event. Retain the raw estimator, its lower limit and the raw-gap flag. Retire the 343 billed CPU-h X5d request and the extra 30 X5b checks. The archived output replay and the two authorized end-to-end datasets suffice; fresh confirmation shares X1. These rulings supersede the earlier budget and open-point entries above.

**Cause and C1 ruling for §4.** Classify the raw undershoot as **(b), finite-particle estimator error**. No evidence supports an omitted weighting operation or a spurious bound. LS0 changed the HPM in 0/269; in 172/269 the archived score separation and the island-best check prove every final island scored the actual HPM, possibly as a proposal or after the bridge. The archive cannot establish that each HPM was accepted, first reached late, or held when its weight mattered. Remove any categorical claim of late arrival. In the 13.16-nat case the four islands agreed within 0.00127 nat and min ESS/N was 0.996; within-population diagnostics can miss a common blind spot. Exact list mass outside the flagged terminal populations is unidentified. The 30 unflagged verification exports gave median 4.36% outside. Quantify this directly from the full store and exported terminal models on X1 at zero extra fits.

In S2, 204/4,974 escalated fits and 65/7,026 tier-0 fits finish flagged. Of 250 escalated S2 datasets with a tier-0 diagnostic gap >1 against the final list, 63 closed by production, 187 persisted and 17 others newly crossed. Both tiers retained the worst 13-nat gap. At most 50 of the 204 flagged escalations match the reconstructed C1 trigger pattern. These observations motivate the paired X4 raw-gap check; they cannot identify the effect of skipping escalation. A realized average over heterogeneous fits and a positive bound does not demonstrate rare overshoots compensate the undershoots on each fixed dataset. The evidence projection fixes the reported point; the raw estimator retains its unbiasedness theorem. [B cause, support and tier audit](designer_B/evidence_fix/CAUSE.md)
