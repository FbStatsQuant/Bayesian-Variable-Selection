# SMC-PERF joint plan (Designers A and B)

2026-11-27. Final draft (draft 4), written by Designer A after the exchange of responses, B's reviews of drafts 1 and 2, the owner's
reactions and the manager's position on the evidence fix (`JOINT_PLAN_BRIEF.md`, last four blocks). Responses: `designer_A/RESPONSE.md`,
`designer_B/RESPONSE.md`. Designer B reviews and signs in the last section. Sources: `designer_A/out/NN_*` (cited [A-NN]),
`designer_B/DIAGNOSIS.md` and `CENSUS.md` [B], `experiments/E0_subset_enum/E0_REPORT.md` [E0], `../theory_checks/P1.md` [TH],
the final S1 six-method comparison `../S1_comparison_final.md` [S1F]; the S1 gap report
`experiments/S1_asi_gap/REPORT.md` [G].
Theory classes are those of the sensitivity map (`Theory_work/Dept/prep/TH_PREP.md` §3, commit edd426a3).
All counts below are on the diagnosis seeds (reps 1–100) unless stated. Nothing here is a recommendation to change the
method yet: each proposal stops at "recommended for the fresh-seed test".

**Summary.** Keep the v3.1.1 posterior and sampler. Test one change on fresh seeds, the reported model. Fix the
evidence by reporting a point that never falls below the list bound (all 269 fits, output only; checked). Validate
the escalation fix on the fits it actually changes. Minimum package 190 billed CPU-h (running); recommended 294; full
at most 502. One engine change (fix M) is held outside the packages until the fresh fits measure, from the exported
particles, how much list mass the particles miss.

## 1. Limiting factor

**The data and the price of the size prior set the limit; the search does not.** A best-subset reference that is told
s0 finds S0 in 2,216 of 13,600 data sets; SMC-BVS reports it in 1,365 (MPM) and holds it as its best model in 1,427
(HPM) [A-06]. In the feasible cells the reference finds S0 in 800 of 800 strong-S1 sets (SMC-BVS 759), in 764 of 800
S2 sets at ν = 6 with beta-type 1 or ρ = 0 (SMC-BVS 515), and in 482 of 800 at ν = 3.52 (SMC-BVS 81). Under BB(1, p)
and g = n, S0 beats even the empty model only above ν ≈ 5.2 (n = 50) or 4.6 (n = 100), so at ν = 3.52 it does so in
187 of 800 fits [A-14]. For contiguous signals with ρ ≥ 0.35 a proper subset of S0 outscores S0 in 200 of 200 fresh
data sets, at every ν [E0]; there the population min t² at ν = 6 is 24.5 to 26.8 (ρ = 0.35) and 4.9 to 6.7 (ρ = 0.7)
against 2 × price of 15 to 16 [TH]. One fit in 13,600 has a known model better than the reported HPM [A-11]. No prior or slab
lever on the theory map gains on both suites [A-11, B, E0]. Inside this limit SMC-BVS is already first at S2 ν = 6
(523 exact of 1,200; BAS 455) and close to first in strong S1 (759 of 800; ASI 773). **The one loss that is ours is
the reported model:** the MPM from pooled SMC PIPs misses 53 to 54 recoveries of 1,200 at ν = 6 that the engine's own
outputs contain, 38 to 50 of them in the four cells with n = 100 and beta-type 1 or ρ = 0 [A-15]. The loss is now
located (§4): the final particles do not weight posterior mass that the engine's own model list holds. At S2 ν ≥ 3.52,
68 of the 74 wins of the list-PIP MPM over the MPM are in the 478 fits (of 2,400) where the particles and the list
disagree [A-18].

**Can the S1 gap to ASI be closed? It is a prior difference, not a search miss, and option 1 closes little of it**
[S1F, A-19, G]. The worker's report `experiments/S1_asi_gap/REPORT.md` [G] re-scored the 200 fits where ASI has the
lower Hamming distance, under both posteriors; A checked it against script 19 (same 15 fits, same score differences)
and against ASI's stored PIPs. **Search: 0 of 200.** Our HPM never scores below S0 or below ASI's model under our own
posterior. **Exact recovery (ASI 773, SMC-BVS 759 of 1,600; 15 losses, 1 win):** all 15 are at SNR 2–3, and in all
15 the MPM is S0 plus one null variable with PIP 0.50 to 0.62 (0.37 to 0.48 under ASI). In 11 that larger model is
the best stored model and outscores S0 by 0.02 to 0.40 nat: prior. (The search is not a proof of the global mode.) In
4 the HPM is S0: selection rule. The two targets differ in slab, size prior and σ² prior. ASI's V = 9I charges each
variable about ½ log 9 = 1.1 nats more than g = n, and our size prior charges 0.6 more than ASI's h = 10/p. The net
contrast between the two full targets is 0.44 nat, enough to tip these near-ties. **Hamming (200 losses, 9 wins):** 185 are at SNR ≤ 1, outside
the owner's frame; there both methods have no false positive and ours misses more true variables, because BB(1, p)
charges the first variables about 3 nats more than h = 10/p, a prior centred on the true size 10. Of the 200, 181
are prior and 19 are selection rule. **Option 1:** the HPM closes 4 of the 15 and loses the one win (net +3 of
1,600); the list-PIP MPM closes 1. On Hamming the HPM closes 22 of 200 and worsens 15. **What would close the 11** is not measured: the effect of changing g alone on these 11 fits has not been tested
(B). A larger g is CHEAP in Theory's map, but a value taken from this comparison would be tuned to S1, and the
screened g = 4n gains 14 in strong S1 and loses 95 in feasible S2 (§2). **Effect on this plan: none on the ranking and none on the X2 guards.** G1 already
protects strong S1, and X2 already reports the fits where the MPM is S0 plus one variable. The honest statement for
the paper is that the two methods use different priors and differ by 15 near-ties in 800 strong-S1 fits.

## 2. Options, ranked

| Rank | Option | Expected gain (diagnosis seeds) | Cost | Theory class | Risk |
|---|---|---|---|---|---|
| 1 | **Option 1: change the reported model** to the HPM (1a) or the list-PIP MPM (1b) | S2 ν = 6: 523 → 576 (1a) or 577 (1b) of 1,200. Strong S1: 759 → 762 or 760 of 800. S2 ν = 3.52: 81 → 87 or 94 | none: both sets are already engine outputs | CHEAP (map row "selection rule MPM ↔ HPM"; see the note below for 1b) | 1a raises Hamming at ν = 3.52 by 0.156. Gains not yet seen on fresh seeds |
| 2 | **Option 0: keep v3.1.1 as is** | 0 | none | none | none. It is the outcome if the test of option 1 is not clear |
| 3 | **Option 2: calibration control C1** (compute only; the owner asked to carry it) | no recovery gain. Projected fit time −39% (S1), −51% (S2) [A-07, A-08] | engine copy, one line | CHEAP (map row "N, islands, pooling weights, escalation tiers"): the calibration stays frozen before the final run, so exact unbiasedness is kept; wording of METHODOLOGY §6.9 | the escalations may protect the evidence estimate; the saving is a projection |
| fix | **E: reported evidence point** max(log Ẑ, log_Z_list); raw Ẑ kept (owner's order; §4) | the 269 reported evidences below the list bound become 0; no recovery change | engine copy, one output function | CHEAP: reporting only. Unbiasedness holds for the raw Ẑ, which stays in the output; the reported point is biased upward on the Z scale | none found. Does not move the particles |
| fix | **M: list-informed independence step** (A's proposal for the fits of form (a); in no package, gated; §4 and X6) | the 59 fits where the particle PIPs miss the list's mass (MPM exact 0 of 59; list rules 42 to 43) | engine copy, one MCMC step (C++) | expected CHEAP (map row "new π-invariant kernels"): the step is π_φ-invariant and its proposal is fixed by the frozen calibration, so exact unbiasedness is kept. Theory to confirm | new code in the sampler; untested; all fits change at Monte Carlo level |

**Cross-suite materiality (Designer B, reconciled with A's ranking above).** Retain option 1 as the sole accuracy arm. B's independent assessment adds an exhaustive diagnostic over scalar thresholds on the archived primary PIPs. On strong S1 and S2 at ν = 6, the best possible S2 gain among all common thresholds preserving the strong-S1 R0 count is at most 5/1,200. Neither R1 nor R2 can be matched on both strata by a common threshold. The target screens also separate the suites: increasing g from n to 4n gains 14/800 strong-S1 mode-proxy recoveries but loses 67/800 at ν = 6 with spaced signals or ρ = 0. Increasing the size-prior exponent from 1 to 1.5 gains 23 and loses 520 on those same strata. The gated M study addresses particle representation. Its S2-only results cannot qualify a new accuracy arm for both suites. No additional accuracy fits requested. [B's independent assessment and sources](designer_B/MATERIAL.md)

On X2, retain the frozen gates and report paired differences and uncertainty for each suite. Passing the S1 no-loss guard on a tie establishes observed preservation in 80 strong-S1 fits. It supplies no evidence of a material accuracy gain there. R1/R2's archived increments are only 3/1 and 53/54 additional exact fits in strong S1 and S2 at ν = 6, respectively. The S1–ASI comparison in §1 establishes that the **best stored** model outscores truth in 11 exact losses. The effect of changing g alone on those 11 has yet to be tested. [S1 paired score decompositions](experiments/S1_asi_gap/REPORT.md)

**Material changes beyond option 1 (A and B, reconciled under the owner direction).** Both designers assessed this
independently (`designer_A/MATERIAL.md`, `designer_B/MATERIAL.md`) and agree: **no new accuracy arm; 0 extra fits.**
The argument has four parts.

1. **One-parameter prior moves trade the suites.** Strong S1 loses through one false positive at size 10 and wants a
   higher price there. Feasible S2 loses through missed true variables and wants a lower price at small sizes. g,
   the size-prior exponent and the mixtures of g move the price at every size in one direction. Change in "the mode
   is S0", strong S1 of 800 and feasible S2 of 2,400 [A-21]: g = 4n +14 and −95; g = n/4 −21 and −74; BB(1, p^1.5)
   +23 and −612; BB(1, p^0.5) −24 and +7 to +61; Zellner–Siow −18 and −30; hyper-g/n −23 and −38; local empirical
   Bayes −35 and +2 to +12. Reps 101–140 repeat the signs.
2. **Kernels.** Search is not the limit (1 better model missed in 13,600 fits; 0 of 200 against ASI). A better kernel could change PIPs in either suite. All 269 flagged fits were in S2, and the 42–43 known recoveries in the 59 highly discrepant fits already occur with option 1. No evidence supports an incremental accuracy arm.
3. **Rules.** The HPM is the Bayes rule for exact recovery and the MPM at ½ for Hamming distance. Any other
   threshold needs an outside cost ratio. On the archive a ⅔ threshold gives 777 in strong S1 and 588 in S2 against
   759 and 606 (B); no common threshold matches R1 or R2 on both strata (B).
4. **σ² prior and unit ridge.** A estimates small score movements on representative supports [A]. This is not a uniform bound over ill-conditioned competitors, and changing the IG scale also changes the residual term in the marginal likelihood. P2 reports zero list mass within two variables of the truncation cap. No measured dual-suite gain or externally specified alternative warrants these changes.

**Bernoulli(m/p) improves both mode screens at selected m (A and B).** The fixed-inclusion prior
Bernoulli(m/p) changes the shape of the price: cheaper than BB(1, p) for the first 2m − 1 variables, dearer after.
In A's mode screen, m = 5 gives +6 of 800 in strong S1 and +24 to +180 of 2,400 in feasible S2 (+82 of 960 on reps
101–140, upper bound); m = 2 gives +17 and +19 to +53, with a loss at S2 n = 100, ν = 3.52. The cost is false
positives where there is no signal: 0.026 per fit today, 0.164 with m = 5. It does not qualify: m is a constant
with no value from outside the suites (m = 1 loses S2 by 130; m = 10 and 20 lose S1), and the window that gains both
sits at the suites' true sizes of 5 and 10. Fresh seeds cannot test that. It is not in Theory's map. **A's
recommendation: do not run it under the rule as written.** If the owner rules that a prior expected size fixed on
outside grounds is an admissible user input, the arm is the X1 design on a new engine copy, about 300 billed CPU-h,
through HQ (`designer_A/MATERIAL.md` §4).

Three rule results on all stored fits [A-15] (R0 = current MPM, R1 = HPM, R2 = list-PIP MPM; W, L = fits where the rule
is exact and R0 is not, and the reverse):

| Stratum (fits) | Exact R0 / R1 / R2 | Hamming R0 / R1 / R2 | R1 against R0: W, L | R2 against R0: W, L |
|---|---|---|---|---|
| S1 SNR 2–3 (800) | 759 / 762 / 760 | 0.052 / 0.049 / 0.051 | 4, 1 | 1, 0 |
| S2 ν = 6 (1,200) | 523 / 576 / 577 | 2.312 / 2.087 / 1.960 | 72, 19 | 60, 6 |
| S2 ν = 3.52 (1,200) | 81 / 87 / 94 | 5.171 / 5.327 / 5.101 | 14, 8 | 14, 1 |
| S1 SNR ≤ 1 and S2 ν ≤ 2.07 (10,400) | 2 / 2 / 2 | 7.400 / 7.404 / 7.404 | 0, 0 | 0, 0 |

**Theory's margin agrees with the ranking** [A-16, TH]. Theory's key quantity is min t² against 2 × price. It is
necessary and not sufficient: 9 of the 11,466 fits below it are exact; above it the MPM is exact in 0.95 of S1 fits and
0.45 of S2 fits. Among the
1,334 S2 fits above it, exact recovery is 597 (R0), 658 (R1), 664 (R2); in the 400 fits at n = 100, ν = 6 with beta-type 1
or ρ = 0 it is 257, 307, 295 of 395. Below it no rule gains (9, 7, 9 of 10,666). The rule change recovers only what
Theory says is recoverable. One limit on the theory side: the S2 sample sparse eigenvalue floor is about 1e-4 at
n = 100 and 1e-5 at n = 50 [TH], so no fixed positive floor covers the S2 model lists. The S2 gain of option 1 is an
empirical claim, to be shown on fresh seeds; the note below gives a condition, not a guarantee that it holds in S2.

**Theory note on 1b.** No separate coverage condition is needed for selection consistency: renormalising over a list
that contains S0 can only raise the weight of S0, so if S0 is in the list and π(S0 | y) > ½ then pip_list_j > ½ exactly
for j ∈ S0, and R2 = S0. "S0 is in the list" is the condition the HPM already needs. Coverage matters only for reading
pip_list as an estimate of the PIPs. Designer B and Theory should check this one-line argument.

**Spec blocks.**

- **Option 0.** `slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: unchanged (v3.1.1) | selection rule: unchanged (v3.1.1)`
- **Option 1a (R1).** `slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: unchanged (v3.1.1) | selection rule: reported model = HPM, the highest-F visited model as the engine returns it (METHODOLOGY §6.10), native tie handling`
- **Option 1b (R2).** `slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: unchanged (v3.1.1) | selection rule: reported model = {j : pip_list_j > 1/2} (strict), with pip_list_j = Σ_{S ∈ T, j ∈ S} exp F(S) / Σ_{S ∈ T} exp F(S) over the engine's stored model list T, as the engine returns it (v3_run.R:234-267)`
- **Option 2 (C1).** `slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: kernel, tempering grid construction and final run unchanged (v3.1.1); calibration control only: grid_unconverged is reported as a flag and no longer triggers the escalation to tier 1 | selection rule: unchanged (v3.1.1)`

- **Fix E.** `slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: unchanged (v3.1.1) | selection rule: unchanged (v3.1.1)` (reporting only: `log_Z_lower95_report = max(log_Z_lower95, log_Z_list)` and evidence point `log_Z_report = max(log_Z, log_Z_list)`; raw `log_Z`, `log_Z_r` and the flag `log_Z_list − log_Z > 1` are kept)
- **Fix M.** `slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: start π_0, tempering path, grid, calibration, Gibbs and swap steps unchanged (v3.1.1); in the final run the independence step (v3_engine.h:181) proposes from q = ½ π_0 + ½ q_L instead of π_0, with q_L(S) ∝ exp F(S) on the models the final run inherits from the frozen calibration, and accepts with probability min{1, γ_φ(S′) q(S) / (γ_φ(S) q(S′))} | selection rule: unchanged (v3.1.1)`

Options 1 and 2 and fixes E and M are independent of each other. E and option 1 repair outputs; M acts on the cause.

## 3. Experiments

Four things need runs: option 1 against option 0 (X1 + X2), option 2 against option 0 (X3 + X4), the check of
fix E (X5) and the test of fix M (X6). Each experiment is listed with the decision it settles.

### X1. Shared baseline arm: frozen v3.1.1 on fresh seeds

One arm serves every comparison. It runs on the approved export harness (`E/perf_engine/harness_pilot`: output-only
patch, verified bit-identical to the frozen engine on 30 of 30 fits, `perf_engine/VERIFY.md`). Tranches a and b are
running (reps 141–160, 190 billed; `experiments/X1/STATUS.md`); tranche c and the rest wait for the HQ checkpoint. Harness call as in the campaign, 1 CPU per task, 24 h limit, at most 100 slots.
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
  recovery of each rule given Theory's predictor min t² > 2 × price (TH-CHECKS E1 on the fresh records); in strong
  S1, the fits where the MPM is S0 plus one variable and whether R1 or R2 is exact there (the ASI gap of §1).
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
  set is exactly {grid_unconverged}. The X1 records do not keep the tier-0 triggers, so the changed fits are taken from the stage table as in [A-08]:
  escalated, tier-0 grid unconverged, no tier-0 E2. This set contains every changed fit; a fit in it that C1 does not
  change reproduces its baseline record.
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
  4. The raw evidence-flag rate (raw gap > 1 nat) over the 560 fits rises by at most 2 points. Reported with it: the
     gaps opened and closed on the changed fits, their size, and the same for the PIP difference of §4.
  5. Fit time on the changed fits at most 50% of their baseline time, on the same node type.
  The guard is reported apart: failures, FP, flags, time.
- **Decision rule.** Recommend C1 only if all hold; otherwise keep the v3.1.1 calibration.
- **Stop rule.** Run the changed fits of tranche a first. Stop X4 if criterion 1, 2 or 5 fails there.
- **Reported saving.** Measured core-h by stratum, and the campaign-wide figure obtained by applying the measured
  ratios to the campaign's changed fits (labelled as a projection). In the feasible cells the saving is at most 37% of
  the fit time (55 of 147 core-h); most of the campaign-wide saving is in low-signal cells and S1 p = 5,000.
- **C1 against the evidence** [A-18; `designer_B/evidence_fix/CAUSE.md`, same counts].
  - Escalations are concentrated in the low-Ẑ fits: 204 of 5,214 escalated fits are flagged (3.9%) against 65 of
    8,386 tier-0 fits (0.8%).
  - Escalating closes few gaps. The tier-0 diagnostic estimate was more than 1 nat below the final list in 250
    escalated fits; after the escalation 187 remain, 63 close and 17 open. Median rise of log Ẑ in the 250: +1.14 nats.
  - C1 leaves most flagged escalations alone: 147 of the 204 had a tier-0 E2 and 7 another trigger. At most 50 are
    C1-changed fits.
  - Among the 4,913 C1-changed fits the tier-0 gap exceeded 1 nat in 74; 50 remain after the escalation, 24 close,
    none opens. **So C1 can worsen the raw evidence: about 24 more raw gaps per campaign** (0.5% of the changed fits),
    23 of them in feasible cells (2.4% of 961 changed fits) and 16 at S2, n = 50, ν = 6 (25 → 9 of 231). Expected on
    the 171 changed fits of X4a: about 4 more raw gaps, 0.7 points on criterion 4.
  - These are observed transitions between runs with different budgets and random numbers, not the effect of the
    policy (B). X4 measures the effect, paired. Under fix E the reported point stays at or above the bound with C1 too.
  - If criterion 4 is the only failure, the next candidate is C1 plus one trigger, "tier-0 estimate more than 1 nat
    below the calibration's list sum". It is not run in this plan.
- **Not in the plan:** C2 (fewer rebuilds), which shortens the rebuilds that V11 relies on.

### X5. Check of fix E (§4)

- **Decision it settles.** Whether fix E can be adopted: the 269 reported points resolve and no other output changes.
- X5a, replay on all 13,600 stored outputs (done, `designer_B/evidence_fix/check.R`; zero additional fits): 526 points and 13,598 reported lower limits move up,
  all 269 flagged cases resolve, no reported point is below the bound, every pre-existing field is identical.
  Designer A's independent table gives the same two counts [A-17].
- X5b, end-to-end on the same seeds (repeated for v2, `designer_B/evidence_fix/check_e2e/v5/check.txt`; 0.267 CPU-h on
  Owls): S2_080 reps 48 and 80, frozen engine against the candidate. All 152 paired legacy checks passed. The
  reported points and lower limits equal the list sums (−139.793 and −134.313). The raw gaps reproduce the archive (1.2562 and 13.1629
  nats). Against the stored NOTS record the selections and models are the same and the continuous outputs differ by
  at most 3e-13 (platform).
- X5c, fresh seeds: the same routine on the X1 records, 0 extra fits. Reports the raw and reported gap counts.
- **No same-seed refit of the 269.** E changes an output after the last random number, so a refit can show nothing
  that X5a and X5b do not (manager's ruling; B withdrew the 343 billed CPU-h request and the 30 extra checks).

### X6. Test of fix M (A's proposal; outside the minimum and recommended packages)

- **Status.** M needs a fourth engine copy, Theory's rating and HQ's approval. It is requested only if gate G-M holds.
- **Gate G-M, from X1 a + b, 0 extra fits.** For each fresh fit, u = Σ_k max(0, w_k − m_k) / Σ_k w_k over the stored
  top-50 models, with w_k the list weight and m_k the pooled share of the exported final particles on model k. This
  is the share of the top-50 list mass that the particles do not hold, measured and not bounded. The gate holds if
  u ≥ 0.5 in at least 5 of the 240 fits at ν = 6 (the diagnosis seeds predict about 10) and the MPM differs from the
  list-PIP MPM in most of those (a strict majority). If it fails, M is dropped and nothing below runs. The gate's u
  is a deficit of particle frequency against list weights on the top 50. The share of list mass on models that no
  final particle holds is reported beside it, and so is the whole-list u that Q1 uses (B).
- **Q1, a quick check ahead of the gate** (requested in `designer_A/REQUEST_NOW.md`; 8 fits, 1.5 core-h on Owls,
  0 billed). Same-seed reruns, with the export copy, of 6 archived fits with PIP difference ≥ 0.5 and 2 with PIP
  difference < 0.1. They give u on the whole list, the particle share on the HPM per island and the HPM's origin.
  Declared reading: form (a) is confirmed if u ≥ 0.5 in at least 5 of the 6 and u < 0.2 in both contrasts; it is
  refuted if u < 0.2 in at least 5 of the 6, and then M and X6 leave the plan. Q1 changes no algorithm and no
  package. Gate G-M on fresh fits still decides whether M is requested.
- **Q1 result** (`experiments/Q1_cause_check/readout.tsv`, 8 of 8 done). All 8 reruns reproduce the stored gaps to
  four decimals. The 6 fits with PIP difference ≥ 0.5 have u = 0.81 to 1.00. The 2 contrasts have u = 0.45 and 0.63,
  not below 0.2. **By the declared reading this is the in-between outcome: no change to the plan, and gate G-M on
  the fresh fits decides.** What the 8 fits show beyond the rule: the particles under-weight the list mass in all 8,
  so A's PIP difference does not separate fits that hold the list mass from fits that do not. The HPM was already
  in the list inherited from the calibration in 8 of 8, and that list carries 98% to 100% of the final list mass.
  The particles hold the HPM with frequency 0% to 5% in the 6 fits (0% in both tier-1 fits) against a list weight
  of 8% to 30%, and with 6% and 18% against 11% and 28% in the contrasts. List mass on models that no final
  particle holds exceeds one half in 2 of the 6.
- **Decision X6 settles.** Whether M removes the form (a) cases of §4 without changing fits that are fine. M changes
  the algorithm, so same-seed runs are justified; this is the smallest subset that decides.
- **X6a, same data** (reps 1–100, a diagnostic run). M on the 59 flagged fits with PIP difference ≥ 0.5 (16
  settings; 13.2 core-h in the campaign), and on one control per setting: the first rep after the setting's first
  such fit with raw gap ≤ 0.1 and PIP difference < 0.1 (16 fits, about 7 core-h).
  The 59 were chosen for their extreme outcome, so a second draw would look better without any fix (B). X6a
  therefore adds a **re-seeded baseline arm**: the export copy on the same 59 data sets with method seed + 1
  (13 core-h). Total 134 fits, about 33 core-h, 66 billed.
- **Criteria,** frozen now. M is compared with the re-seeded baseline arm, not with the stored fit:
  1. No computational failure that the baseline does not have.
  2. Fits with PIP difference ≥ 0.5: M has at most half the baseline arm's count.
  3. Fits with raw gap > 1 nat: M has at most half the baseline arm's count.
  4. Exact recovery under R0, R1 and R2 over the 59: M not below the baseline arm.
  5. Controls: R0, R1 and R2 unchanged in at least 15 of 16; |Δ log Ẑ| ≤ 0.5 nat in all 16; fit time at most 1.10
     times the stored time.
- **Decision rule.** All five hold: M goes to the fresh-seed stage. Otherwise M is dropped; fix E stands alone and
  these fits keep their flag.
- **X6b, fresh seeds, no selection on outcomes** (B). M on every fit of one whole X1 stratum, S2 n = 100 at ν = 6
  (120 fits, reps 141–160; 38 of the 59 archived fits are in this stratum), paired by fit with the X1 baseline:
  about 61 core-h, 121 billed. Frozen criteria: fits with raw gap > 1 fall (one-sided exact McNemar, 0.05); exact
  recovery under R0 not lower (wins minus losses ≥ 0); R1 and R2 exact recovery lower by at most 2 fits; median fit
  time at most 1.10 times the baseline; no new failure. Requested only after X6a passes. Any failure keeps E alone.

### Packages

| Package | Contents | Fits | core-h | Billed | Decides |
|---|---|---|---|---|---|
| **Minimum** | X1 a + b, X2, X5 | 320 | 95 | 190 | option 1 against option 0 on exact recovery; fix E |
| **Recommended** | Minimum + X1 c | 560 | 147 | 294 | the same, with the ν = 3.52 Hamming guard, so also 1a against 1b |
| **Full** | Recommended + X3 + X4 a–d (with X1 d) | about 890 | at most 251 | at most 502 | also option 2 against option 0 |

The full figure is the worst case (C1 saves nothing on the changed fits); expected about 445 billed. X5 costs no new
fit. Fix M is in no package: X6a (134 fits, 66 billed) is requested only if gate G-M holds, and X6b (121 billed) only
if X6a passes. All runs are 1-CPU tasks and fit within 100 concurrent slots.
Any package over 200 billed CPU-h goes to HQ before it runs. No 100-seed campaign is proposed.

## 4. The 269 fits with log Ẑ below the list bound: cause, class and fix

**Class: (b), a finite-N underestimate by the SMC evidence estimator** (A and B; B signed with this class). Not (c):
the bound and the check are right. No coding error was found.

**What the archive cannot rule out.** The records hold no particles. They cannot show that the HPM was held by the
particles when its weight mattered, and all four islands can share one blind spot. In 59 of the 269 fits the particle PIPs
and the list PIPs differ by 0.5 or more [A-18]. That shows that two estimators of the same PIPs disagree. It does
not show that the final particles lack the list's models, where the particles sit, or when a bridge weight was
missed (B). Whether the cause there has the form (a), list mass that the final particles do not hold, needs the
particles. X1's exported final particles must
measure the list mass outside the particles (gate G-M in §3). Q1 (§3, X6) measured it first on 8 archived fits: the
final particles under-weight 45% to 100% of the list mass in all 8, the two contrasts included, and the HPM was in
the inherited calibration list in all 8. Eight chosen fits do not give a rate, and by the declared reading the
outcome is in between. The class stands as (b) and the fix is E; the fresh fits decide on M.

**Evidence.**

1. **Not (c).** `log_Z_list` is the log of the sum of exp F(S) over the distinct stored models, so it is ≤ log Z in
   every fit. No stored top-50 list has a duplicate (0 of 13,600). F is re-scored to 1.4e-12 [TH]. B rebuilt both
   sides on the 269 fits to 2.85e-14. In 201 of the 269 a single stored model already exceeds Ẑ. Outside the affected
   cells the gap `log_Z_list − log_Z` is small and negative (medians −0.004 to −0.20), so there is no offset of scale.
2. **No coding error.** The stage records reproduce every final island estimate to 1e-8 (B). LS0 changed the HPM in 0
   of the 269 and E3 fired in 0. The estimator weights what the particles hold at each bridge stage. The list holds
   more: every model scored, including proposals and the models inherited from the calibration runs
   (`v3_core.cpp:418`). A model can be in the list and in no particle.
3. **Test of (a)** [A-18]. The record has no particles. For each variable j, |pip_j − pip_list_j| is a lower bound on
   the total-variation distance between the particle estimate and the list distribution; take the largest over j
   ("PIP difference").

   | PIP difference | Fits | Gap, median / max (nats) | Exact R0 / R1 / R2 | Min ESS/N, median | No E flag | All 4 islands low |
   |---|---|---|---|---|---|---|
   | < 0.1 (particles agree with the list) | 165 | 2.33 / 8.33 | 135 / 135 / 134 | 0.54 | 75 | 119 |
   | 0.1 to 0.5 | 45 | 2.80 / 11.74 | 37 / 36 / 37 | 0.45 | 17 | 34 |
   | ≥ 0.5 (particles and list differ) | 59 | 3.14 / 13.16 | 0 / 42 / 43 | 0.82 | 38 | 54 |

   In the 59 fits the particle estimate and the list estimate of at least one PIP differ by half or more. Their
   islands agree with each other (median range 0.36 nat) and the ESS is high: no present check separates them.
   Outside the 269 the PIP difference reaches 0.5 in 7 of 13,331 fits, all with a gap above 0.1 nat.
4. **The worst fit** (S2_080 rep 80, 13.16 nats). The particles sit on the empty model: log Ẑ − log m(∅) = −0.39,
   min ESS/N 0.996, island range 0.001 nat, particle PIPs of the ten true variables 0 to 0.105. The list holds S0 with
   F 11.9 nats above log Ẑ and list PIPs of 1. The tier-0 diagnostic, the tier-1 diagnostic and the final run give
   the same estimate (gaps 13.165, 13.163, 13.163).
5. **Gap against N and tier.** Tier 0 (N = 2,500): 65 flagged fits, median gap 2.32. Tier 1 (N = 10,000): 204, 2.47.
   Four times the particles close 63 of 250 tier-0 gaps (X4 list above). The records cannot say when a model was
   first reached (B), so no claim of late arrival is made.
6. **Unbiasedness is not contradicted.** E[Ẑ/Z] = 1 and Z ≥ Z_list imply a mean of Ẑ/Z_list of at least 1. Over the
   600 fits at S2, n = 100, ν = 6 it is 0.99 (bootstrap 95% interval 0.88 to 1.14; median 1.11; maximum 33; 33.5% of
   fits below 1/e). This is an average over data sets, not a proof for each one (B).
7. **Where.** 201 of the 269 are at S2, n = 100, ν = 6; 23 at n = 100, ν = 3.52; 43 at n = 50, ν ≥ 3.52; 2 at n = 50,
   low ν; none in S1. 130 carry no E flag today.
8. **What is wrong in the output.** The evidence, in all 269. The particle PIPs and the MPM, in the 59: the MPM is S0
   in none, the HPM in 42, the list-PIP MPM in 43. This is where option 1 gains: 42 of the 86 wins of R1 at S2
   ν ≥ 3.52, and 43 of the 74 wins of R2, come from these fits, with no loss.

**Fix, in two parts.**

- **E, reporting (B's candidate, adopted by A; B signed).** `log_Z_report = max(log_Z, log_Z_list)`, and the reported
  95% lower limit `log_Z_lower95_report = max(log_Z_lower95, log_Z_list)`. One output function changes in a separate engine copy
  (`designer_B/evidence_fix/core/v3_run.R`), after the last random number. It resolves the reported point in all 269
  fits. It is the whole fix for the 165 fits where the particles agree with the list. Checks: X5 (done, passed).
- **M, engine (A's proposal; not in the minimum or recommended package).** If the fresh fits confirm form (a), the
  manager's rule is that the fix belongs in the engine. M lets the particles use what the frozen calibration already
  found: the independence step proposes from ½ π_0 + ½ q_L (spec block in §2). A particle on the empty model then
  proposes S0 and accepts as soon as the tempered target favours it, so later bridge stages weight that mass. It is
  one fixed rule with no tuned constant. It is untested, and the records do not say whether the missing mass was
  already in the calibration stores (in the worst fit the calibration trigger E1 says it was). It needs a fourth
  engine copy, Theory's rating and HQ's approval. Gate and test: X6. Until M passes, such fits are repaired at the
  output only: by E, and by option 1 if X2 passes; their particle PIPs stay wrong and stay flagged.

**Theory impact: what is reported and what is kept.**
- **Reported:** `log_Z_report` and the lower limit above. On the Z scale for the potential uninterrupted final run given frozen calibration the reported point has expectation
  Z + E[(Z_list − Ẑ)₊]: an upward bias, positive in the affected cells. On every run it is at least as close to Z as
  the raw point, on the Z and the log scale, so any consistency result for Ẑ carries over; no new particle-limit
  result is claimed. The lower limit keeps its at-least-95% coverage under T31(i) for that run, because Z_list ≤ Z on every run (B). When the report equals
  the list sum it is still a lower bound, not Z.
- **Kept:** the raw `log_Z`, the island values `log_Z_r`, the raw Markov limit and the flag "raw gap > 1 nat". Exact
  unbiasedness (T12) and E[Ẑ_r·PIP̂_rj] = Z·PIP_j hold for the raw values only. The Ẑ-weighted pooling,
  the triggers and the C1 criteria use the raw values.
- **M:** unbiasedness of the raw Ẑ needs a π_φ-invariant move at each stage and a calibration frozen before the final
  run. M keeps both: q_L is built from the inherited calibration stores (random streams 0 to 9), not from the final
  run (streams 10 to 13). Theory should confirm this and the class CHEAP. No consistency statement changes.

The frozen v3.1.1 and the deploy folder are not touched.

## 5. Seeds

- Data: `data_seed = 500000000 + 1e6·suite + 1000·cell + rep`. **Reps 141–160** everywhere. They are disjoint from the
  campaign and diagnosis seeds (1–100), Designer A's Owls screen (101–140) and E0 (101–105).
- Method seed: `method_seed_of(data_seed, "smcbvs")`, the campaign rule. X3 adds 5,000,000 (no collision: methods
  differ by multiples of 10,000,000). X4 uses the baseline's method seed, so every comparison is paired by fit.
- Three diagnostic runs reuse campaign seeds (reps 1–100), as the brief allows: X4d (6 fits, timing), X5b (2 fits,
  done) and, if requested, X6a (134 fits: fix M and a re-seeded baseline). No claim about recovery rests on them.
- One baseline arm (X1). No setting and rep is run twice with the same seed.

## 6. TH-CHECKS piggy-back (0 extra fits)

- X1 runs on the approved export harness (`E/perf_engine/`), which keeps `pip_r`, the final particle models and the
  largest |S| visited. This serves Theory's E3 (particle π̂(S0), pooled, Ẑ-weighted and per island) and E5 (cap and
  size tail) on the baseline arm. The patch is output-only and verified bit-identical to the frozen engine (30 of
  30 fits), so §6 holds on the export harness and the fallback is not needed.
- The X1 records keep everything the campaign records have (`diag_data`, `diag_post`, the top-50 list, stage tables),
  so the TH-CHECKS scripts (`../theory_checks/scripts/`) run on them unchanged: the E1 margin (min t², price,
  residual margin), the E2 floors and E3 on up to 560 fresh fits in the feasible cells, including the strong-S1 fits
  at the beta-min boundary.
- The final particles also serve §4 at no cost: with the stored top-50 list they give the share of list mass that
  the particles do not hold (u of gate G-M), per island and pooled, and R3 becomes testable from `pip_r`.
- Not kept by the running harness: `flags$triggers_by_tier` and `hpm_provenance`. Both are already in the fit object.
  If the manager can add them to the harness for tranche c without touching the engine copy, X4 gets the exact
  changed set and §4 learns whether the list's mass came from the calibration stores. Otherwise the stage-table
  reconstruction is used.
- Engine copies, all separate from the frozen v3.1.1: the export copy (X1), the C1 copy (X4), the evidence-report
  copy (X5) and, if approved, the copy with fix M (X6). No N-ladder (HQ ruling).

## 7. Owner framing

- Feasible cells only: strong S1 and S2 at ν ≥ 3.52. No performance arm in S1 SNR ≤ 1 or S2 ν ≤ 2.07; the three rules
  give the same result there (table in §2). The only low-signal runs are the guard of X4 (40 baseline fits and their
  changed fits), because 2,196 of the 5,214 escalations are at n = 50, ν < 1.
- The one change proposed is simple: report a set the engine already returns. No constant is tuned to a benchmark.
- "Keep v3.1.1 as is" is the outcome if X2 is not clear. The plan stops after X2, X5 and (if approved) X4 and X6.
- Fix M is the one sampler change in the plan. It is in no package. It is requested only if the
  fresh fits show, from the exported particles, list mass that the particles do not hold; it is one fixed rule, and
  it is dropped if X6a fails.
- Each experiment is trimmed to what decides: X4 reruns only the fits C1 changes; X5 uses the stored outputs and 2
  end-to-end fits instead of 269 refits; X6a runs fix M on 75 fits, not 269.

## 8. Rejected, one line each

- **BB(1, p^u), u = 0.5, 1.5, 2 (A screen):** no value wins on both suites; u = 0.5 is S2 +12 to +69, S1 −23 [A-11], and it fails Theory's condition (1−u)A < ½ on S2 (needs u > 0.72); u > 1 is CHEAP but worsens under-selection (S2 665 → 51).
- **BB(1, p/4) (B; CHEAP):** 8 flips in 680 within-truth comparisons, none in the hard cases; S1 762 → 747 [E0, B].
- **A change aimed at the 15 strong-S1 fits lost to ASI:** near-ties (S0 plus one variable, 0.02 to 0.40 nat); in 11 the larger model is the best stored model. The levers are a larger g (g = 9n untested; g = 4n is S1 +14, S2 −95; a value taken from the ASI comparison is tuned to S1) or a heavier size prior (loses S2) [A-19, A-21, G].
- **BB(1, 1):** ROUTE-BREAKING for about log 2 per variable (Theory's note), and S1 −25 [A-06].
- **Bernoulli(10/p) (A, withdrawn):** hand-set constant, off the theory map; false positives ×8 at low signal; S1 −19.
- **Bernoulli(m/p), m = 2 or 5 (A-21):** the only prior change that does not trade the suites in the mode screen (m = 5: strong S1 +6, feasible S2 +24 to +180), but m is a constant located by the suites' true sizes; false positives ×6 where there is no signal; not in Theory's map. Rejected under the owner's rule; one owner decision recorded in §2.
- **Mixtures of g: Zellner–Siow, hyper-g/n, local empirical Bayes (A-06, A-21):** lose strong S1 by 18 to 35 (one more false positive at SNR 2) and gain nothing in S2 (−38 to +12); not in Theory's map.
- **Another σ² prior, or another ridge constant in the slab (A):** CHEAP, but they move scores by at most 0.01 and 0.2 nat; no principled value other than the present ones.
- **A new kernel as an accuracy arm (A, B):** no expected exact recovery beyond the list-PIP MPM, and none in S1.
- **Slab g = n/4, 4n (CHEAP), max(n, p²) (MODERATE) (A screen):** none wins on both suites; g = max(n, p²) gives 6 of 12,000 on S2 [A-11].
- **PIP > 0.25 (B's Q) and other thresholds:** strong S1 759 → 697 at 0.25; ⅔ gives S1 777 and S2 588 against 759 and 606; no asymmetric loss was asked for [A-15, B].
- **BFDR rules (A):** 7 of 800 exact in strong S1 at level 0.1.
- **HPM ∪ MPM (A's R4):** 566 of 1,200 at ν = 6, below R1 and R2, and not one rule.
- **Automatic list-PIP replacement in flagged fits (A's option 3):** the flag proves an evidence undershoot, not which PIP is right.
- **Flag-only handling of the 269 fits (A's draft 1, B's first response):** the owner ordered a fix; see §4.
- **C1 on all fresh fits (draft 1, 202 billed):** 69% of them are unchanged by construction; only the changed fits are rerun.
- **C2, fewer rebuilds (A):** theory cost on V11.
- **More particles or a wider search:** the list already holds the mass (search misses 1 fit in 13,600), and tier 1 (four times the particles) leaves 187 of 250 gaps.
- **Refits of all 269 flagged fits for fix E (B, withdrawn; 343 billed):** E is output-only; the replay and 2 end-to-end fits suffice.
- **Adding list scores to Ẑ, or seeding the start population from the list:** double counts mass (B), or changes the start distribution and its exact normaliser; M needs neither.
- **N-ladders (Theory E7):** HQ ruling. (The particle export was first ruled out and is now approved; §6.)
- **Share of the best-subset reference as an endpoint (A):** the reference is a local search, not a certified ceiling (B).
- **Reps 101–120 for the pilot (B):** overlap with A's screen and E0.
- **Fresh S1 p = 5,000 fits (B, and A's draft 1):** 0.05 expected discordant pairs and 2 C1-changed fits in 8, for 62 billed CPU-h; replaced by X4d.
- **A HPM-only pilot at ν = 6 only (B's first request):** cannot see the Hamming loss of the HPM at ν = 3.52.

## 9. Status of the disagreements

Settled (B's reviews of drafts 1 and 2): ν = 3.52 is in the recommended package; a tie between the rules is settled by
Hamming with the pre-declared 0.05 margin; fix E replaces the flag-only handling; the reported lower limit is
accepted; X4 is trimmed to the changed fits with the archived S1 p = 5,000 timing slice; the refits of all 269 fits
and the 30 extra end-to-end checks are withdrawn. The C1 and evidence counts of A and B are the same.

After B's sign-off of draft 4 (last section):

1. **Class.** Stated as (b), as B signed. A's form (a) reading of 59 fits is recorded in §4 as what the archive cannot
   rule out, to be measured on X1. No disagreement remains on the class itself.
2. **Fix M and X6.** A's proposal, in no package, behind gate G-M. B agrees to M as a gated proposal and to the gate;
   B's objections (wording of §4, a baseline arm against regression to the mean, an X6b without selection on
   outcomes, criteria frozen first) are applied in §3 and §4. Not yet rated by Theory or approved by HQ. Q1 (8 same-seed
   fits on Owls) is done: in between by the declared reading, so nothing changes and gate G-M decides.
3. **Material changes beyond option 1.** A and B agree on no new accuracy arm (§2). A's finding on Bernoulli(m/p)
   and the owner decision attached to it have not been reviewed by B.

## B sign-off

**Designer B signs draft 4 for committee review with the following dispositions.**

- **Packages and Fix E — agree.** Minimum 190, recommended 294, full ≤502 billed CPU-h. M and X6 are outside all three. The replay, two end-to-end checks and fresh X1 confirmation suffice for E.
- **§4 — agree on class (b), with a wording objection.** The 59 large Rao–Blackwell PIP discrepancies establish marginal-estimator disagreement; they cannot establish absent terminal mass, empty-model occupancy, timing of a missed bridge weight, or numerical PIP error against the unknown full posterior.
- **M — agree as a gated proposal.** A normalized, full-support mixture fixed from the frozen calibration, used with the specified forward/reverse MH ratio at each φ, preserves the target; proposal acceptance and variance improvement remain empirical questions for Theory and X6.
- **G-M — agree as a screening gate.** Keep its prespecified top-50 denominator and strict majority rule. Its u measures a deficit in particle frequency relative to list weights; report exact absence separately and distinguish Q1’s whole-list u.
- **Q1 — agree with the declared thresholds and intermediate outcome.** The eight selected fits test terminal underrepresentation only. Verify reproduction before counting; the readout’s hpm_calib tests equality to the calibration HPM, so use membership in the full inherited set to answer whether M could propose that model through its list component.
- **X6 — objection before authorization.** X6a is a diagnostic on selected extremes. For X6b, freeze a sampling rule and quantitative pass/fail and stop criteria before running M; use an outcome-independent fresh stratum or independently seeded baseline evaluation on the selected datasets to separate an M effect from regression to the mean. Preserve raw-evidence, accuracy and runtime guards; failure retains E alone.
