# SMC-PERF joint plan (Designers A and B)

2026-11-27. Draft 1, written by Designer A after the exchange of responses (`designer_A/RESPONSE.md`,
`designer_B/RESPONSE.md`). Designer B reviews and signs in the last section. Sources: `designer_A/out/NN_*` (cited [A-NN]),
`designer_B/DIAGNOSIS.md` and `CENSUS.md` [B], `experiments/E0_subset_enum/E0_REPORT.md` [E0], `../theory_checks/P1.md` [TH].
Theory classes are those of the sensitivity map (`Theory_work/Dept/prep/TH_PREP.md` §3, commit edd426a3).
All counts below are on the diagnosis seeds (reps 1–100) unless stated. Nothing here is a recommendation to change the
method yet: each proposal stops at "recommended for the fresh-seed test".

**Summary.** Keep the v3.1.1 posterior and sampler. Test one change, the reported model. A calibration change that only
saves compute is optional. Minimum package 190 billed CPU-h; recommended package 294; full package 613.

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
| 3 | **Option 2: calibration control C1** (compute only; optional) | no recovery gain. Projected fit time −39% (S1), −51% (S2) [A-07, A-08] | engine copy, one line | CHEAP (map row "N, islands, pooling weights, escalation tiers"): the calibration stays frozen before the final run, so exact unbiasedness is kept; wording of METHODOLOGY §6.9 | the escalations may protect the evidence estimate; the saving is a projection |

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

Options 1 and 2 are independent. In every version the fit also reports the **evidence flag** `log_Z_list − log_Z > 1`
(269 of 13,600 fits; a diagnostic only, it changes no PIP and no decision).

## 3. Experiments

Only two questions need runs: option 1 against option 0 (X1 + X2), and option 2 against option 0 (X3 + X4).

### X1. Shared baseline arm: frozen v3.1.1 on fresh seeds

One arm serves every comparison. Harness call as in the campaign, 1 CPU per task, 24 h limit, at most 100 slots.
core-h = campaign mean fit time of the same settings × fits (`designer_A/out/timing_per_fit.tsv`); billed = 2 × core-h.

| Tranche | Settings | Reps | Fits | core-h | Billed | Used by |
|---|---|---|---|---|---|---|
| a | S2 ν = 6, n = 50: S2_010, 020, 030, 040, 050, 060 | 141–160 | 120 | 31 | 63 | X2 primary |
| a | S1 p = 500, SNR 2 and 3: S1_03, 04, 11, 12 | 141–160 | 80 | 3 | 6 | X2 guard |
| b | S2 ν = 6, n = 100: S2_070, 080, 090, 100, 110, 120 | 141–160 | 120 | 61 | 121 | X2 primary |
| c | S2 ν = 3.52, both n: S2_009, 019, …, 119 (12 settings) | 141–160 | 240 | 52 | 104 | X2 guard |
| d | S1 p = 5,000, SNR 2 and 3: S1_07, 08, 15, 16 | 141–142 | 8 | 31 | 62 | X4 control only |
| d | Low-signal guard: S2_006, S2_056 (ν = 0.71) | 141–160 | 40 | 5 | 9 | X4 control only |

Order: a, b, c. Tranche d runs only if X4 is approved. S1 p = 5,000 estimates assume Xeon Platinum 8468 nodes; on
Gold 6230 nodes they can double [A-12].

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

### X3 and X4. Calibration control C1 (optional; compute only)

- **Purpose.** Decides option 2 against option 0. Evidence: 4,913 of 5,214 escalations had an unconverged tier-0 grid
  and no tier-0 E2, and cost 1,864 of 3,278 core-h [A-08]. This is an upper bound: the other tier-0 triggers are not in
  the stored records.
- **C1 definition** (engine copy, nothing else changes). In `v3_calibrate` (`v3_calib.R:154`):
  `fired <- any(unlist(a$triggers[setdiff(names(a$triggers), "grid_unconverged")]))`. `grid_unconverged` is still
  computed and reported. Every other trigger escalates as before.
- **X3, noise yardstick.** Baseline v3.1.1 with `method_seed + 5000000` on the 12 settings at ν = 6, reps 141–145:
  60 fits, 23 core-h, 46 billed. Gives r0 = share of identical HPMs between two baseline runs and d0 = median
  max_j |ΔPIP_j|.
- **X4, C1 arm.** C1 on all 608 data sets of X1 a–d, same method seeds. Projected 101 core-h (202 billed); 182 core-h
  (365 billed) if C1 saves nothing.
- **Criteria** (C1 against baseline, paired by fit).
  1. No computational failure that the baseline does not have.
  2. Exact recovery not worse: (wins − losses)/fits ≥ −0.02, pooled over the 568 fits of tranches a–c and S1 p = 5,000,
     and in each suite, for R0, R1 and R2.
  3. Same answer up to seed noise on the 60 X3 data sets: share of identical HPMs ≥ r0 − 0.10; median max_j |ΔPIP_j| ≤ 1.5·d0.
  4. The evidence-flag rate rises by at most 2 points.
  5. Total fit time at most 75% of the baseline on the same fits and the same node type.
  The low-signal guard (40 fits) is reported apart: failures, FP, flags, time.
- **Decision rule.** Recommend C1 only if all five hold; otherwise keep the v3.1.1 calibration.
- **Stop rule.** Run tranche a first. Stop X4 if criterion 1, 2 or 5 fails there.
- **Not in the plan:** C2 (fewer rebuilds), which shortens the rebuilds that V11 relies on.

### Packages

| Package | Contents | Fits | core-h | Billed | Decides |
|---|---|---|---|---|---|
| **Minimum** | X1 a + b, X2 | 320 | 95 | 190 | option 1 against option 0 on exact recovery |
| **Recommended** | Minimum + X1 c | 560 | 147 | 294 | the same, with the ν = 3.52 Hamming guard, so also 1a against 1b |
| **Full** | Recommended + X1 d + X3 + X4 | 1,276 | 306 | 613 | also option 2 against option 0 |

Worst case for the full package (C1 saves nothing): 388 core-h, 776 billed. All runs are 1-CPU tasks and fit within 100 concurrent slots. Any package
over 200 billed CPU-h goes to HQ before it runs. No 100-seed campaign is proposed.

## 4. Seeds

- Data: `data_seed = 500000000 + 1e6·suite + 1000·cell + rep`. **Reps 141–160** everywhere. They are disjoint from the
  campaign and diagnosis seeds (1–100), Designer A's Owls screen (101–140) and E0 (101–105).
- Method seed: `method_seed_of(data_seed, "smcbvs")`, the campaign rule. X3 adds 5,000,000 (no collision: methods
  differ by multiples of 10,000,000). X4 uses the baseline's method seed, so every comparison is paired by fit.
- One baseline arm (X1). No setting and rep is run twice with the same seed.

## 5. TH-CHECKS piggy-back (0 extra fits)

- The X1 records keep everything the campaign records have (`diag_data`, `diag_post`, the top-50 list, stage tables),
  so the TH-CHECKS scripts (`../theory_checks/scripts/`) run on them unchanged. This gives the E1 margin (min t²,
  price, residual margin), the E2 floors and the list-view E3 on 560 fresh fits in the feasible cells, including
  the strong-S1 fits at the beta-min boundary.
- The harness copy adds two fields the engine already returns: `pip_r` (`v3_run.R:160-162`; R3 needs it) and
  `flags$triggers_by_tier` (`v3_calib.R:182`; X4 needs it). **No engine edit** in the baseline arm.
- No particle export, no maximum-size log, no N-ladder (HQ ruling). E3 and E5 use the list-view quantities.
- The only engine copy is the C1 arm of X4, with the one-line change above.

## 6. Owner framing

- Feasible cells only: strong S1 and S2 at ν ≥ 3.52. No performance arm in S1 SNR ≤ 1 or S2 ν ≤ 2.07; the three rules
  give the same result there (table in §2). The only low-signal runs are the 40 guard fits per arm of X4, because
  2,196 of the 5,214 escalations are at n = 50, ν < 1.
- The one change proposed is simple: report a set the engine already returns. No constant is tuned to a benchmark.
- "Keep v3.1.1 as is" is the outcome if X2 is not clear. The plan stops after X2 (and X4 if approved).

## 7. Rejected, one line each

- **BB(1, p^u), u = 0.5, 1.5, 2 (A screen):** no value wins on both suites; u = 0.5 is S2 +12 to +69, S1 −23 [A-11], and it fails Theory's condition (1−u)A < ½ on S2 (needs u > 0.72); u > 1 is CHEAP but worsens under-selection (S2 665 → 51).
- **BB(1, p/4) (B; CHEAP):** 8 flips in 680 within-truth comparisons, none in the hard cases; S1 762 → 747 [E0, B].
- **BB(1, 1):** ROUTE-BREAKING for about log 2 per variable (Theory's note), and S1 −25 [A-06].
- **Bernoulli(10/p) (A, withdrawn):** hand-set constant, off the theory map; false positives ×8 at low signal; S1 −19.
- **Slab g = n/4, 4n (CHEAP), max(n, p²) (MODERATE) (A screen):** none wins on both suites; g = max(n, p²) gives 6 of 12,000 on S2 [A-11].
- **PIP > 0.25 (B's Q) and other thresholds:** strong S1 759 → 697 at 0.25; no asymmetric loss was asked for [A-15, B].
- **BFDR rules (A):** 7 of 800 exact in strong S1 at level 0.1.
- **HPM ∪ MPM (A's R4):** 566 of 1,200 at ν = 6, below R1 and R2, and not one rule.
- **Automatic list-PIP replacement in flagged fits (A's option 3):** the flag proves an evidence undershoot, not which PIP is right.
- **C2, fewer rebuilds (A):** theory cost on V11.
- **More particles, new kernels, sampler changes:** search misses 1 fit in 13,600.
- **Particle export, maximum-size log (B), N-ladders (Theory E7):** HQ ruling, no engine edit.
- **Share of the best-subset reference as an endpoint (A):** the reference is a local search, not a certified ceiling (B).
- **Reps 101–120 for the pilot (B):** overlap with A's screen and E0.
- **S1 p = 5,000 fits in the rule pilot (B):** 0.05 expected discordant pairs in 8 fits for 62 billed CPU-h; kept for X4 only.
- **A HPM-only pilot at ν = 6 only (B's first request):** cannot see the Hamming loss of the HPM at ν = 3.52.

## 8. Open points for B's review

The draft departs from B's stated position in three places; evidence is in `designer_A/RESPONSE.md`.

1. ν = 3.52 is in the recommended package as a guard stratum (B: full package only).
2. If both rules pass, the tie is settled by Hamming with a pre-declared margin (B: default to the HPM).
3. The S1 p = 5,000 fits are in X4 only (B: in the minimum).

## B sign-off

**B review, pending joint resolution of the evidence fix.** I agree with the three draft choices in §8. Under the later HQ ruling, use the approved export harness after bit-identity verification. I object to the flag-only evidence disposition. My candidate publishes the feasible point max(Ẑ, Z_list) while retaining raw Ẑ for the exact unbiasedness theorem and all Monte Carlo diagnostics. The adjusted point inherits any established consistency by pathwise error contraction but generally has positive finite-sample bias on the Z scale. The original Markov lower bound must use raw Ẑ. Output replay resolved all 269 severe gaps (526 total adjustments); actual same-seed reruns cost an estimated 342.65 billed CPU-h. Fresh validation shares X1 at no extra fits. Full sign-off awaits a joint choice and validation gates. [B implementation and evidence](designer_B/evidence_fix/README.md)
