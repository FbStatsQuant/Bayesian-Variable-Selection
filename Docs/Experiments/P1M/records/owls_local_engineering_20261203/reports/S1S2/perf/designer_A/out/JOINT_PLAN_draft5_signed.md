# SMC-PERF joint plan (Designers A and B)

2026-11-27. **Draft 5**, written by Designer A from draft 4 (`JOINT_PLAN_draft4.md`, read-only) and committee v4
(scores 7 / 7 / 8; `committee/v4/REQUIRED_v5.md`). Point-by-point dispositions: `committee/v4/RESPONSE.md`. Designer B
owns fix E, reviews and signs in the last section. Sources: `designer_A/out/NN_*` (cited [A-NN]),
`designer_B/DIAGNOSIS.md`, `MATERIAL.md` and `evidence_fix/` [B], `experiments/E0_subset_enum/E0_REPORT.md` [E0],
`../theory_checks/P1.md` and `P2.md` [TH], `../S1_comparison_final.md` [S1F], `experiments/S1_asi_gap/REPORT.md` [G].
Theory classes are those of the sensitivity map (`Theory_work/Dept/prep/TH_PREP.md` §3, commit edd426a3). Detail moved
out of the plan is in `designer_A/APPENDIX_v5.md` [App]. Counts are on the diagnosis seeds (reps 1–100) unless stated.
Nothing here recommends a change to the method yet: each proposal stops at "recommended for the fresh-seed test".

**Summary.** Keep the v3.1.1 posterior and sampler. Test one change on fresh seeds, the reported model (option 1),
under a decision rule that was frozen and hashed before any fresh outcome was seen. Report an evidence point that
never falls below the list bound (fix E; output only; checked). Validate the escalation change C1 on the fits it
changes, against a re-seeded baseline. We argue in §2 that no other accuracy change qualifies under the owner
direction. Decision package about 318 billed CPU-h; with C1 at most about 534; cap 1,500.

**Changes from draft 4** (letters are those of `REQUIRED_v5.md`).
- A. X2 is the locked rule: operating characteristics, tranche c and a fresh S1 slice in the decision package,
  non-inferiority on S1, a tie-break on both suites (§3).
- B. "Nothing material beyond option 1" is argued in one place: failure decomposition, opposite directions, the six
  spec slots (§2); HQ's slab question Q2, with a new screen (§8).
- C. §4: both bounds side by side, the class wording, the final Q1 readout.
- D. Fix E text matches B's verified code (§2, §3 X5, §4).
- E. Fix M, X6 and gate G-M are removed (appendix at the end; [App] A1).
- F. X3/X4 is the locked re-targeted spec (§3).
- G. Claims are bounded (§7).

## 1. Limiting factor

**The data and the price of the size prior set the limit; the search does not.** A best-subset reference that is told
s0 finds S0 in 2,216 of 13,600 data sets; SMC-BVS reports it in 1,365 (MPM) and holds it as its best model in 1,427
(HPM) [A-06]. In the feasible cells the reference finds S0 in 800 of 800 strong-S1 sets (SMC-BVS 759), in 764 of 800
S2 sets at ν = 6 with beta-type 1 or ρ = 0 (SMC-BVS 515), and in 482 of 800 at ν = 3.52 (SMC-BVS 81). Under BB(1, p)
and g = n, S0 beats even the empty model only above ν ≈ 5.2 (n = 50) or 4.6 (n = 100) [A-14]. For contiguous signals
with ρ ≥ 0.35 a proper subset of S0 outscores S0 in 200 of 200 fresh data sets, at every ν [E0].

**Two things must be kept apart.**
- *Mode discovery* (the ledger of scored models): 1 fit in 13,600 has a known model better than the stored HPM
  [A-11], and 0 of the 200 S1 fits lost to ASI [G]. The search is not a limit.
- *Final-particle occupancy and weighting*: the final particles under-weight posterior mass that the engine's own
  list holds (§4). This is where the one loss that is ours sits. At S2 ν ≥ 3.52, 68 of the 74 wins of the list-PIP
  MPM over the MPM are in the 478 fits (of 2,400) with a raw gap above 0.1 nat or a PIP difference of at least 0.1
  [A-18].

**Standing.** In the 100-rep comparison SMC-BVS is first at S2 ν = 6 (523 exact of 1,200; BAS 455). ASI is not in
that comparison; on HQ's interim build with ASI (reps 1–25) the counts at ν = 6 are 130 / 113 / 98 of 300 for
SMC-BVS / BAS / ASI, and 154 / 142 / 127 of 3,000 over all of S2. In strong S1 it is close to first (759 of 800; ASI 773).

**What option 1 is worth.** The MPM from pooled SMC PIPs misses 53 to 54 recoveries of 1,200 at S2 ν = 6 that the
engine's own outputs contain (523 → 576 or 577), 38 to 50 of them in the four cells with n = 100 and beta-type 1 or
ρ = 0 [A-15]. It gains nothing material in S1 (759 → 762 or 760; the gap to ASI's 773 remains).

**The S1 gap to ASI is a prior difference** [S1F, A-19, G]. Search: 0 of 200. All 15 exact losses (1 win) are at
SNR 2–3, and in all 15 the MPM is S0 plus one null variable with PIP 0.50 to 0.62. In 11 that larger model is the
**best stored model** and outscores S0 by 0.02 to 0.40 nat (prior; a stored-list statement, not a proof of the global
mode). In 4 the HPM is S0 (selection rule). The 0.44 nat is the contrast between the two full targets (slab, size
prior and σ² prior together). The effect of g alone is now measured, in the mode screen only: with g = 4n or 9n and
nothing else changed, S0 is the mode in all 15 fits; the same change loses 92 or 170 of 2,400 in feasible S2 [A-24].
So the gap cannot be closed without trading the suites. Option 1 closes 4 of the 15 (HPM, net +3) or 1 (list-PIP
MPM). The 185 Hamming losses at SNR ≤ 1 are outside the owner's frame. The honest statement for the paper: the two
methods use different priors and differ by 15 near-ties in 800 strong-S1 fits.

## 2. Options, ranked

| Rank | Option | Expected gain (diagnosis seeds) | Cost | Theory class | Risk |
|---|---|---|---|---|---|
| 1 | **Option 1: change the reported model** to the HPM (1a, R1) or the list-PIP MPM (1b, R2) | S2 ν = 6: 523 → 576 (1a) or 577 (1b) of 1,200. Strong S1: 759 → 762 or 760 of 800. S2 ν = 3.52: 81 → 87 or 94 | none: both are engine outputs | CHEAP (map row "selection rule MPM ↔ HPM"; note on 1b below) | 1a raises Hamming at ν = 3.52 by 0.156. Gains not yet shown on fresh seeds. **R2 is the expected outcome of X2** |
| 2 | **Option 0: keep v3.1.1** | 0 | none | none | none. It is the outcome if X2 is not clear |
| 3 | **Option 2: calibration control C1** (compute only) | no recovery gain. Projected fit time −39% (S1), −51% (S2) [A-07, A-08] | engine copy, one line | CHEAP (map row "escalation tiers"): the calibration stays frozen before the final run | the escalations may protect the raw evidence; the saving is a projection until X4 |
| fix | **E: reported evidence point and lower limit** (owner's order; §4) | the 269 reported points below the list bound become 0; no recovery change | engine copy, output routine | CHEAP: reporting only; the raw Ẑ stays in the output | none found. Does not move the particles |

### Nothing material beyond option 1: the argument

Both designers assessed this independently (`designer_A/MATERIAL.md`, `designer_B/MATERIAL.md`) and agree: **no other
accuracy arm; 0 extra fits.**

**(i) Where the remaining failures are** [A-23; Opus's count, reproduced]. d = F(S0) − F(HPM) in the failed fits.

| Stratum | Fits | R0 exact | d ≥ 0 (rule or weighting) | −1 < d < 0 (near-tie) | d ≤ −1 (posterior prefers another model) |
|---|---|---|---|---|---|
| S2 ν = 6, beta-type 1 | 600 | 383 | 56 (n = 50: 11; n = 100: 45) | 57 | 104 |
| S2 ν = 6, beta-type 2 | 600 | 140 | 17 | 19 | 424 (380 at d ≤ −3) |
| S2 ν = 3.52 | 1,200 | 81 | 14 | 36 | 1,069 |
| Strong S1 | 800 | 759 | 4 | 19 | 18 |

Option 1 addresses the d ≥ 0 column: 73 fits at ν = 6, of which it recovers 53 to 54 net. Of the 1,709 other S2
failures, 1,597 are lost by 1 nat or more. Only a change of the posterior can move those.

**(ii) The near-ties point in opposite directions.** Among the S2 failures with d < 0 the HPM only misses true
variables in 1,506 and only adds false ones in 71. Among the 37 in strong S1 it only adds in 36 and only misses in 1
[A-23]. S2 under-selects and S1 over-selects, so no monotone change in the price of a variable helps both. That is
the owner's rejection criterion.

**(iii) The six spec slots, one by one** (the unit ridge, part of the slab slot, is listed apart as item 5).

1. **Slab.** Fixed g trades the suites; mixtures of g lose both. Paragraph Q2 in §8.
2. **Model prior.** BB(1, p^u) moves the price at every size in one direction: u = 1.5 is +23 in strong S1 and −612
   in feasible S2; u = 0.5 is −24 and +7 to +61 [A-21]. BB(1, 1) is ROUTE-BREAKING for about log 2 per variable.
   **Bernoulli(m/p) with m = 2 or 5 is the exception and we reject it on stated grounds.** It changes the shape of
   the price (cheaper for the first 2m − 1 variables, dearer after) and beats BB(1, p) on "the mode is S0" in both
   suites: m = 2, S1 779 against 762 and S2 721 against 666; m = 5, 769 and 859; on reps 101–140, m = 2 gives 314
   against 311 and 315 against 293, m = 5 gives 311 and 381 [A-06, A-21]. Grounds: (a) m is a hand-set constant with
   no value from outside the suites. The natural default m = 1 loses S2 by 130, m = 10 and 20 lose S1, and the
   window that gains both sits at the suites' true sizes, 5 and 10; it does not adapt to an unknown size, and fresh
   seeds cannot test that. (b) False positives: on reps 101–140 in S2, 126 → 341 (2.7×) for m = 2 and 853 (6.8×) for
   m = 5 in the search from the empty model (1.9× and 5.1× with a start at S0); with m = 5 a data set with no
   recoverable signal gets a false variable about once in 6 fits, against once in 40 [A-21]. (c) It is not in
   Theory's map. A recommends not running it. If the owner rules that a prior expected size fixed on outside grounds
   is an admissible user input, the arm is specified in `designer_A/MATERIAL.md` §4 (about 300 billed, through HQ).
3. **Truncation.** The cap never binds: the store mass at |S| ≥ K − 2 is 0 in all 13,600 fits; the largest stored
   size is 6.8% of K in S1 and 52% in S2 [TH P2, E5].
4. **σ² prior, IG(0.01, 0.01).** E[σ² | y]/σ² is 0.98 in strong S1 and up to 2.8 at S2 ν ≈ 2 to 3.5 [TH P2, E6]:
   missed signal is absorbed into σ². That is a symptom of under-selection, not a prior effect. The principled
   alternative, the Jeffreys limit, differs by a0 = 0.01 and moves score differences by under 0.01 nat on
   representative supports (A's arithmetic; not a uniform bound over ill-conditioned models, B). An informative IG
   is a tuned constant and breaks scale invariance.
5. **Unit ridge.** Not tested in fits. Removing it moves F(S0) by at most 0.2 nat in the worst cell and the price of
   a variable by 0.01 to 0.03 nat (A's arithmetic, same caveat); it keeps m(S) defined for singular models (T01).
6. **Tempering and MCMC kernel.** Search is not the limit (§1). A kernel can only correct the particle weights; the
   42 to 43 known recoveries in the 59 most discrepant fits already come with option 1, and all 269 flagged fits are
   in S2, so S1 would not change. Deferred (appendix).
7. **Selection rule.** The HPM is the Bayes rule for exact recovery and the MPM at ½ for Hamming distance. Any other
   threshold needs a cost ratio from outside. On the archive a ⅔ threshold gives 777 and 588 against 759 and 606,
   and no common threshold preserving the strong-S1 count gains more than 5 of 1,200 at ν = 6 (B).

**(iv) Conclusion.** Beyond option 1 no change has a suite-independent reason, no tuned constant and a gain on both
suites. Option 1 is modest and real in feasible S2, and neutral in S1.

**Rule results on all stored fits** [A-15] (R0 = MPM, R1 = HPM, R2 = list-PIP MPM; W, L = fits where the rule is exact
and R0 is not, and the reverse):

| Stratum (fits) | Exact R0 / R1 / R2 | Hamming R0 / R1 / R2 | R1 against R0: W, L | R2 against R0: W, L |
|---|---|---|---|---|
| S1 SNR 2–3 (800) | 759 / 762 / 760 | 0.052 / 0.049 / 0.051 | 4, 1 | 1, 0 |
| S2 ν = 6 (1,200) | 523 / 576 / 577 | 2.312 / 2.087 / 1.960 | 72, 19 | 60, 6 |
| S2 ν = 3.52 (1,200) | 81 / 87 / 94 | 5.171 / 5.327 / 5.101 | 14, 8 | 14, 1 |
| S1 SNR ≤ 1 and S2 ν ≤ 2.07 (10,400) | 2 / 2 / 2 | 7.400 / 7.404 / 7.404 | 0, 0 | 0, 0 |

**Theory's margin agrees** [A-16, TH]. min t² > 2 × price is necessary and not sufficient: 9 of the 11,466 fits below
it are exact; among the 1,334 S2 fits above it, exact recovery is 597 (R0), 658 (R1), 664 (R2). The rule change
recovers only what Theory says is recoverable. The S2 sample sparse-eigenvalue floor is about 1e-4 (n = 100) and 1e-5
(n = 50) [TH], so the S2 gain is an empirical claim, to be shown on fresh seeds.

**Theory note on 1b.** Renormalising over a list that contains S0 can only raise the weight of S0. So if S0 is in the
list and π(S0 | y) > ½, then pip_list_j > ½ exactly for j ∈ S0, and R2 = S0. "S0 is in the list" is the condition the
HPM already needs. Coverage matters only for reading pip_list as an estimate of the PIPs.

**Spec blocks.**

- **Option 0.** `slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: unchanged (v3.1.1) | selection rule: unchanged (v3.1.1)`
- **Option 1a (R1).** `slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: unchanged (v3.1.1) | selection rule: reported model = HPM, the highest-F visited model as the engine returns it (METHODOLOGY §6.10), native tie handling`
- **Option 1b (R2).** `slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: unchanged (v3.1.1) | selection rule: reported model = {j : pip_list_j > 1/2} (strict), with pip_list_j = Σ_{S ∈ T, j ∈ S} exp F(S) / Σ_{S ∈ T} exp F(S) over the engine's stored model list T, as the engine returns it (v3_run.R:234-267); if the engine flags the list (NA), the reported model is the v3.1.1 MPM`
- **Option 2 (C1).** `slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: kernel, tempering grid construction and final run unchanged (v3.1.1); calibration control only: grid_unconverged is reported as a flag and no longer triggers the escalation to tier 1 | selection rule: unchanged (v3.1.1)`
- **Fix E.** `slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: unchanged (v3.1.1) | selection rule: unchanged (v3.1.1)` (reporting only, on completed SMC fits with finite list evidence: `log_Z_report = max(log_Z, log_Z_list)` and `log_Z_lower95_report = max(log_Z_lower95, log_Z_list)`; raw `log_Z`, `log_Z_r`, the raw limit and the flag `log_Z_list − log_Z > 1` are kept; without list evidence the raw point and raw limit are returned; exact enumeration keeps its exact point; when estimates are unavailable GUARD-W masks the reported point, its null-relative value and the reported lower limit)

Options 1 and 2 and fix E are independent of each other.

## 3. Experiments

Three things need runs: option 1 against option 0 (X1 + X2), option 2 against option 0 (X3 + X4), and the check of
fix E (X5). HQ ruled that X1 d and X3/X4 are not gated on the wording of this draft.

### X1. Shared baseline arm: frozen v3.1.1 on fresh seeds

One arm serves every comparison. It runs on the approved export harness (`E/perf_engine/harness_pilot`: output-only
patch, bit-identical to the frozen engine on 30 of 30 fits and on 3 of 3 on NOTS; `perf_engine/VERIFY.md`,
`experiments/X1/STATUS.md`). 1 CPU per task, at most 100 slots. billed = 2 × core-h.

| Tranche | Settings | Reps | Fits | Billed (estimate) | Used by | Status, 23:50Z |
|---|---|---|---|---|---|---|
| a | S2 ν = 6, n = 50 (S2_010 … 060); S1 p = 500, SNR 2 and 3 (S1_03, 04, 11, 12) | 141–160 | 200 | 69 (used 67.3) | X2 | complete |
| b | S2 ν = 6, n = 100 (S2_070 … 120) | 141–160 | 120 | 121 | X2 | complete |
| c | S2 ν = 3.52, both n (S2_009, 019, …, 119) | 141–160 | 240 | 104 | X2 | 59 of 240 |
| S1 slice | S1 p = 500: SNR 2 and 3, reps 161–200 (160 fits); SNR 0.5 and 1 (S1_01, 02, 09, 10), reps 141–160 (80 fits) | see left | 240 | 18 (projected 23.5) | X2 | running (HQ pre-approved, cap 25) |
| d | Low-signal guard: S2_006, S2_056 (ν = 0.71) | 141–160 | 40 | 9 | X4 only | 8 of 40 |

HQ also runs ASI on the 80 strong-S1 fits of tranche a (ASI_fresh; about 51 billed; 24 of 80). No fresh S1 p = 5,000
fit is planned: 8 fits (62 billed) would hold 0.05 expected discordant pairs. The designers read the tranche-a
scoreboard after the lock; nothing in the rule or in this plan changed after it, and it is not a result: X2 is read
once, on the complete package.

### X2. Reported model: R1 and R2 against R0 (post-processing of X1, no fits). FROZEN

**The rule is `experiments/X2/X2_RULE_v5.md`, sha256 `5234161eb8d82572a9c5b9ec4610c664f673f7f85c05db0c7cbadf53f46eaef1`,**
with the lead's five interpretations in `X2_RULE_v5_LOCK.md`, sha256
`6f098a60a78826bbe84cff364b0c2ba048f74351915741fea949641b1af48c07`. A wrote it blind; B reviewed it blind and
reproduced the simulation; the lead locked both at 23:35Z, before either designer saw a fresh record. The text below
is a summary. The locked files govern.

- **Fits.** S2 ν = 6 (240; primary). S2 ν = 3.52 (240). Strong S1, p = 500 (240). Weak S1, p = 500 (80).
- **Definitions.** R0 = `selected`; R1 = `extra$hpm`; R2 = `extra$mpm_list`. If `mpm_list` is NA (the engine flagged
  the list; no archived fit has one), R2 reports R0's model and the fit is a tie; an empty `mpm_list` is the empty
  model. A terminal failure is an empty selection for all three. A stratum is read only when every planned fit has
  a record. W, L = fits where the rule is exact and R0 is not, and the reverse. Gain = equal-weight average over
  cells of (W_c − L_c)/n_c. dHam = mean Hamming(rule) − Hamming(R0).

| Side | Gate | Stratum | Condition |
|---|---|---|---|
| S2: a material gain, no harm | P1 | ν = 6 | one-sided exact McNemar on pooled W, L; Holm over the two rules at 0.05 |
| | P2 | ν = 6 | Gain ≥ 0.02 |
| | G2a, G2c | ν = 6; ν = 3.52 | dHam ≤ +0.05 |
| S1: demonstrated non-inferiority | G1 | strong S1 | W ≥ L |
| | NI | strong S1 | one-sided 95% Clopper–Pearson upper limit on L/n below 0.02 (L ≤ 1 of 240) |
| | G2b, G2d | strong S1; weak S1 | dHam ≤ +0.05 |

- **What "holds on BOTH suites on fresh seeds" means here:** a material gain on S2 with no Hamming harm, plus
  demonstrated non-inferiority on S1. It does not mean a material gain on S1: R0 already recovers 759 of 800 there,
  and neither candidate gains more than 3. Whether this reading meets owner condition 4 is the owner's call, and the
  memo says so in these words.
- **Decision.** A rule passes if all eight gates hold. None passes: keep v3.1.1. One passes: recommend it. Both pass:
  with D = mean Hamming(R2) − Hamming(R1) over the 480 S2 fits and over the 320 S1 fits, recommend R2 if D < −0.05
  in one suite and D ≤ +0.05 in the other; otherwise R1. Without tranche c or without the S1 slice there is no
  recommendation. Fixed sample; no interim look; no threshold changes after the freeze. Tranche d is not used.
- **G1 and the G2 gates are point checks, not tests.** With 80 strong-S1 fits NI could not pass (zero losses give an
  upper limit of 3.7%); hence the slice.
- **Thresholds.** 0.02 (one fit in 50) and 0.05 Hamming (one variable in 20 fits) are practical indifference zones of
  this test, the same for a gain and for a loss. They are not method constants. They were chosen after the diagnosis
  effects were known, and neither separates R1 from R2 on the archive (rule §5).
- **Operating characteristics** (20,000 resamples of the archive within cell [A-22]; the draft-4 rows of the rule
  reproduce the reviewers' figures):

| Scenario | P(R2) | P(R1) | P(R0 kept) | P1 passes, R1 / R2 | G2c passes, R1 / R2 |
|---|---|---|---|---|---|
| Archived effects | 86.7% | 0.1% | 13.2% | 75.7% / 88.2% | 8.6% / 98.4% |
| Half the effects | 40.7% | 3.2% | 56.0% | 35.5% / 43.4% | 31.3% / 99.1% |
| No effect | 1.0% | 0.6% | 98.4% | 1.7% / 1.6% | 74.9% / 79.5% |

  The archive holds no R2 loss in strong S1 p = 500, so the resampling gives R2 a 100% pass on the S1 side; against
  a true loss rate of 1% the S1 side passes with probability 0.09 to 0.24 (rule §7). **Winner's curse:** the gain
  reported after a pass is biased upward (+7% at the archived effect, +40% at half of it), and the archived effect
  may itself shrink. The memo reports the fresh estimate with its interval, not the archived gain.
- **Test calibration.** The pooled exact test is kept. With equal cell sizes and independent fits, different cell
  effects with a zero average make it conservative in the simulations (size 0.012 to 0.032 at 0.05); the nominal
  exact level assumes within-cell sign symmetry. The cell-stratified z-test is reported beside it (rule §8).
- **Pre-declared wording.** If P1 or P2 fails: "a gain was not shown at this power", with the power figures, not
  "no effect". If the S2 side passes and the S1 side fails: "not adopted: it helps S2 and is not shown harmless on
  S1". S1 claims are bound to p = 500 (rule §6).
- **Reported, no decision:** exact, Hamming, F1, TP, FP by cell and suite; the 95% percentile bootstrap interval
  (10,000 resamples within cell, seed 20261127); the count of NA lists; each rule inside flagged fits; R3, the
  Ẑ-weighted MPM over the islands; exact recovery given min t² > 2 × price; the strong-S1 fits where the MPM is S0
  plus one variable. **Particle readouts, descriptive only** (lead ruling E): per fit, the top-50 u, the whole-list
  u, the list mass no final particle holds, `raw_gap > 0`, and the particle share on the HPM ([App] A1).
- **Analysis code.** `experiments/X2/x2_analysis.R` still implements the draft-4 gates, and A may not write there.
  The frozen gates and decision are coded in `designer_A/scripts/26_x2_rule_v5.R`. It refuses to read an incomplete
  stratum. A dry run on archived records agrees with [A-15] on all 800 fits (`out/26_x2_rule_v5_dry_archive.txt`;
  a code test, not a result). The lead decides which file is official; the "reported" items stay with
  `x2_analysis.R`.
- **Cost.** 0.

### X3 and X4. Calibration control C1. FROZEN

**The spec is `experiments/X4/X4_SPEC_v5.md`, sha256 `a0702ed64eb19a2f48aad212d50cfa367a975ce2e863eb9b60b107cd2f788e04`,**
frozen by the lead before any C1 or X3 outcome. Summary below; any deviation is reported as one.

- **Why C1, independent of the suites.** The exactness of the final run holds given any calibration frozen before it
  (T12). Whether the tempering grid converged during calibration affects efficiency, not validity. So an unconverged
  grid alone is a quality warning, not a validity failure. C1 keeps the flag and stops it from triggering, on its
  own, the escalation to four times the particles; every other trigger escalates as before. The S1/S2 savings are
  the measurement, not the reason.
- **Definition** (a separate engine copy). In `v3_calibrate` (`v3_calib.R:154`):
  `fired <- any(unlist(a$triggers[setdiff(names(a$triggers), "grid_unconverged")]))`.
- **Changed set, exact.** CS = X1 fits with `summary$escalated == TRUE` whose tier-0 fired triggers
  (`extra$triggers_by_tier[[1]]`, exported by the harness in every tranche) are exactly {grid_unconverged}. On every
  other fit C1 takes the same path with the same random numbers. Counts from the records: tranche a 42 of 200 (41 S2
  and S1_12 rep 157), b 11 of 120, d 25 of 40; c about 120 expected. **Count correction:** the spec text says 43 for
  tranche a; that was a tally error (`experiments/X4/CS_a.tsv`, computed before the lock, has 42). The definition
  is unchanged, so this is not a deviation. The primary set CS(a + b) has 53 fits.

| Arm | Engine | Method seed | Fits | Billed (upper) |
|---|---|---|---|---|
| X4a | C1 | X1's (paired) | CS of tranches a, b, c (53 + about 120) | 110 |
| X3, matched noise arm | frozen v3.1.1 export | X1's + 5,000,000 | CS of a and b (53) | 36 |
| X4b, identity | C1 | X1's | the first 20 non-changed fits of a + b | 3 (used 7.3) |
| X4c, low-signal guard | C1 | X1's | CS of tranche d (25) | 8 |
| X4d, S1 p = 5,000, timing | C1 | archived campaign seed | 6 archived changed fits at SNR 2–3 (S1_07, 08, 15, 16) and 2 at SNR 1 (S1_06, S1_14) | 40 (expected about 46) |

- **Criteria** (primary set CS(a + b), where C1, X3 and X1 all exist; W, L per rule R0, R1, R2).
  1. No computational failure that X1 and X3 lack.
  2. Accuracy against seed noise: compare C1 with X3 on the same fits. FAIL if, for any rule, L − W ≥ 3 and the
     one-sided exact sign test gives p < 0.10. This excludes only large harm on 53 fits; the memo says so.
  3. Mean paired Hamming difference C1 − X1 over the 560 fits of a–c at most +0.05, for each rule.
  4. Evidence: on CS(a + b), (raw gaps > 1 under C1) − (under X1) ≤ (under X3) − (under X1) + 3; over a–c the
     raw-flag rate rises by at most 2 points. Raw gaps against the common list bound are reported.
  5. Time: median wall of C1 on CS at most 0.50 of X1's on the same fits, on the same CPU family (S2: cascadelake on
     both sides; X4d: the family of the stored record).
  6. Low-signal guard (d): no new failure; total false positives over CS(d) at most X1's + 2; mean Hamming
     difference over d's 40 fits at most +0.05.
- **Identity (X4b).** All 20 reproduce the X1 record in every non-volatile field; any difference stops X4.
- **Interim stop,** after CS(a) has finished in C1 and X3: stop if criterion 1 or 5 fails, or if for any rule
  L − W ≥ 4 with one-sided sign p < 0.05. No stop on a single loss.
- **Decision.** Recommend C1 if criteria 1–6 and X4b hold; otherwise keep the v3.1.1 calibration. Report the
  measured saving by stratum, and the campaign-wide figure labelled as a projection.
- **S1 limit, stated.** CS(a) holds 1 S1 fit, so accuracy under C1 is not tested on fresh S1. X4d gives timing on 8
  archived S1 p = 5,000 fits; its accuracy is descriptive.
- **Cost against the spec's estimates** (lead's log, 00:35Z). X4d: the stored baselines sum to 59 core-h, so C1 is
  expected to bill about 46 against the upper estimate of 40 (+15%, inside the 25% stop at 50). X4b: 7.3 against 3
  (its non-changed fits include tier-1 fits; hard stop 12).
- What the archive says about C1 and the evidence, and the fallback trigger (1 nat = the engine's existing flag
  convention): [App] A2. Not in the plan: C2 (fewer rebuilds).

### X5. Check of fix E (§4)

- X5a, replay on all 13,600 stored outputs (done; `designer_B/evidence_fix/check.R`, 0 fits): the reported point
  rises in 526 fits and the reported lower limit in 13,598; all 269 raw flags stay visible; no output is below the
  list bound; no lower limit exceeds the point; every pre-existing field is identical. A's table gives the same
  counts [A-17].
- X5b, end to end (done; `check_e2e/v5/`; four runs, 0.267 CPU-h on Owls): S2_080 reps 48 and 80, frozen engine
  against the candidate, same platform and seeds. All 152 paired legacy comparisons pass, after exclusions for
  timing, memory and the variant tag (the timing-stripped preflight field included). The reported points and limits
  equal the list sums (−139.793 and −134.313); the raw gaps reproduce the archive (1.2562 and 13.1629 nats).
- X5c, fresh seeds: a replay on the X1 records that reads the candidate's returned lower limit; 0 extra fits. Its
  status is reported apart from X5a and X5b.
- No same-seed refit of the 269: E acts after the last random number (manager's ruling).

### Packages

| Package | Contents | SMC fits | Billed | Decides |
|---|---|---|---|---|
| **Decision** | X1 a + b + c, S1 slice, X2, X5 | 800 | 312 estimated; about 318 projected | option 1 against option 0, on both suites; fix E |
| **With C1** | Decision + X1 d + X3 + X4 a–d | about 1,120 | at most 518 by the estimates; about 534 with the three cost updates | also option 2 against option 0 |

Cost updates (lead's log, 00:35Z): the S1 slice is projected at 23.5 against 18 (HQ cap 25), X4b used 7.3 against 3,
and X4d is expected at about 46 against 40. ASI_fresh (HQ) adds about 51. Everything is inside the 1,500 cap. No 100-seed campaign is proposed. There is no
smaller package that can recommend a rule (X2 decision).

## 4. The 269 fits with log Ẑ below the list bound: cause, class and fix

**Class: (b), an estimator property: pre-asymptotic missed mass, not reduced by 4× N.** The SMC evidence estimator
weights what the particles hold at each bridge stage. The list retains models that the particles do not weight, and
that makes the shortfall visible. It does not fade with N at the budgets used: the median gap is 2.32 nats at tier 0
(N = 2,500) and 2.47 at tier 1 (N = 10,000); four times the particles close 63 of 250 tier-0 gaps; the worst fit
gives 13.165 / 13.163 / 13.163 at the tier-0 diagnostic, the tier-1 diagnostic and the final run. Not (c): the bound
and the check are right. No coding error was found.

**Why fix E still meets the manager's rule "if (a), fix the engine".** The rule's (a) is a bug. There is none: the
stage records reproduce every island estimate to 1e-8, LS0 changed the HPM in 0 of the 269, and the estimator is the
exactly unbiased one of T12. What the data show is a correct estimator that has not reached its asymptotic regime.
An engine remedy would be a new method component, not a repair; it is deferred as its own plan version (appendix).
Until then the outputs are repaired by E, and by option 1 if X2 passes; the raw flag stays on these fits.

**The two bounds, side by side** [A-18]. The particle PIPs and the list PIPs differ by at least 0.5 in **59** of the
269 fits. The second bound, D50 (from the top-50 list weights), exceeds 0.5 in **2** of the 269 and is at most 0.05
in 236. The PIP difference uses the engine's Rao–Blackwellised PIP estimator, not the particle frequencies, so it is
not a strict bound on the distance between particle occupancy and the list (B). Together the bounds establish
marginal disagreement in 59 fits. They do not show which models the final particles hold, or when a bridge weight
was missed.

**Q1, final** (`experiments/Q1_cause_check/readout.tsv`; 8 same-seed reruns with the export copy; [App] A1). The
declared outcome is **in between**: whole-list u is 0.81 to 1.00 in 6 of the 6 discrepant fits, but the two contrasts
have u = 0.447 and 0.627, not below 0.2. List mass on models that no final particle holds exceeds one half in only 2
of the 6. The HPM is in the inherited calibration list in 8 of 8, and that list carries 98.2% to 100% of the final
list mass. So in these 8 fits the modes were discovered (ledger) and under-occupied at the end (particles): the two
things §1 keeps apart. Eight chosen fits give no rate; the fresh X1 exports give the descriptive readouts of X2.

**Evidence.**

1. **Not (c).** `log_Z_list` is the log of the sum of exp F(S) over the distinct stored models, so it is ≤ log Z in
   every fit. No stored top-50 list has a duplicate (0 of 13,600). F is re-scored to 1.4e-12 [TH]. B rebuilt both
   sides on the 269 fits to 2.85e-14. In 201 of the 269 a single stored model already exceeds Ẑ.
2. **Where and how the PIPs differ** [A-18].

   | PIP difference | Fits | Gap, median / max (nats) | Exact R0 / R1 / R2 | Min ESS/N, median | No E flag |
   |---|---|---|---|---|---|
   | < 0.1 | 165 | 2.33 / 8.33 | 135 / 135 / 134 | 0.54 | 75 |
   | 0.1 to 0.5 | 45 | 2.80 / 11.74 | 37 / 36 / 37 | 0.45 | 17 |
   | ≥ 0.5 | 59 | 3.14 / 13.16 | 0 / 42 / 43 | 0.82 | 38 |

   In the 59 the islands agree with each other (median range 0.36 nat) and the ESS is high: no present check
   separates them. This is where option 1 gains: 42 of the 86 wins of R1 at S2 ν ≥ 3.52 and 43 of the 74 wins of R2
   come from these fits, with no loss.
3. **The worst fit** (S2_080 rep 80, 13.16 nats). The particle PIPs of the ten true variables are 0 to 0.105; the
   list holds S0 with F 11.9 nats above log Ẑ and list PIPs of 1; min ESS/N 0.996, island range 0.001 nat.
4. **Unbiasedness is not contradicted.** E[Ẑ/Z] = 1 and Z ≥ Z_list imply a mean of Ẑ/Z_list of at least 1. Over the
   600 fits at S2, n = 100, ν = 6 it is 0.99 (median 1.11; maximum 33). The bootstrap interval of a mean of ratios
   with a maximum of 33 (0.88 to 1.14) is descriptive only. This is an average over data sets, not a proof for each.
5. **Where.** 201 of the 269 are at S2, n = 100, ν = 6; 23 at n = 100, ν = 3.52; 43 at n = 50, ν ≥ 3.52; 2 at n = 50,
   low ν; none in S1. 130 carry no E flag today.

**Fix E, reporting (B's candidate, adopted by A; implemented and verified by B in evidence-report-v2).** On completed
SMC fits with finite list evidence the copy returns `log_Z_report = max(log_Z, log_Z_list)` and
`log_Z_lower95_report = max(log_Z_lower95, log_Z_list)`, in the JSON and the RDS. Without list evidence it returns
the raw point and the raw limit; exact enumeration keeps its exact point. When estimates are unavailable, GUARD-W
masks the reported point, its null-relative value and the reported lower limit together with their raw
counterparts. The original Markov limit and the gap flag stay available on completed fits, and all 269 raw flags
survive. The change covers the output assembly (after the last random number), the unavailable-estimate field list
and the adapter's serialisation (`designer_B/evidence_fix/core/v3_run.R`, `fit_smcbvs.R`, `README.md` "Draft 5 lower
limit and guard"). In the 165 flagged fits with small marginal PIP differences, as in the other 104, the reported
point **becomes the certified list lower bound**; joint occupancy and the remaining distance to the total evidence
are unknown. Completed checks: X5a and X5b passed; X5c is pending.

**Theory impact: what is reported and what is kept.** All statements are for the potential uninterrupted final run
given its frozen calibration.
- **Reported.** On the Z scale the reported point has expectation Z + E[(Z_list − Ẑ)₊]: an upward bias, positive in
  the affected cells. On every run it is at least as close to Z as the raw point, so any consistency result for Ẑ
  carries over; no new particle-limit result is claimed. The reported lower limit keeps at-least-95% coverage under
  T31(i), because Z_list ≤ Z on every run: max(0.05·Ẑ, Z_list) > Z exactly when 0.05·Ẑ > Z (B).
- **Kept.** The raw `log_Z`, the island values `log_Z_r`, the raw Markov limit and the flag "raw gap > 1 nat". Exact
  unbiasedness on the Z scale (T12) and E[Ẑ_r·PIP̂_rj] = Z·PIP_j hold for the raw values only, not for the projected
  point. The Ẑ-weighted pooling, the triggers
  and the C1 criteria use the raw values.

The frozen v3.1.1 and the deploy folder are not touched.

## 5. Seeds

- Data: `data_seed = 500000000 + 1e6·suite + 1000·cell + rep`. **Reps 141–160** everywhere, and **161–200** for the
  strong-S1 part of the slice. They are disjoint from the campaign and diagnosis seeds (1–100), A's Owls screens
  (101–140) and E0 (101–105). The lead confirms that reps 161–200 are untouched before the slice launches.
- Method seed: `method_seed_of(data_seed, "smcbvs")`, the campaign rule. X3 adds 5,000,000 (no collision: methods
  differ by multiples of 10,000,000). X4 uses X1's method seed, so C1 is paired by fit.
- Diagnostic runs that reuse campaign seeds (reps 1–100), as the brief allows: X4d (8 fits, timing), X5b (2 fits,
  done) and Q1 (8 fits, done). No claim about recovery rests on them.
- One baseline arm (X1). No setting and rep is run twice with the same seed.

## 6. TH-CHECKS piggy-back (0 extra fits)

- The X1 harness keeps `pip_r`, the final particle models, the largest |S| visited and `triggers_by_tier`; tranches
  c and d also keep the top store. This serves Theory's E3 (particle π̂(S0)) and E5 (cap and size tail).
- The X1 records keep everything the campaign records have, so the TH-CHECKS scripts run on them unchanged: the E1
  margin, the E2 floors and E3 on the fresh X1 fits.
- `hpm_provenance` is not in the harness and is not added mid-run (Neon's suggestion, declined: no harness change
  while tranches are running).
- Engine copies, all separate from the frozen v3.1.1: the export copy (X1, X3), the C1 copy (X4) and the
  evidence-report copy (X5). No N-ladder (HQ ruling).

## 7. Owner framing, owner direction and claims

- **Feasible cells only:** strong S1 and S2 at ν ≥ 3.52. The low-signal runs are guards: X1 d for C1, and the 80
  weak-S1 fits of the slice as a Hamming harm check.
- **Owner direction.** The one accuracy change proposed has a suite-independent reason (the Bayes rule for each
  loss, applied to the engine's own scored list), no constant tuned on S1 or S2, a rule frozen before any fresh
  outcome, and a test on both suites on fresh seeds. C1's reason is the validity argument of §3; fix E has no
  constant. "Keep v3.1.1" is the outcome if X2 is not clear.
- **Claims the memo will not make.** No fresh-seed ranking against BAS, SuSiE, lasso or SCAD: they have reps 1–100
  only. ASI on fresh seeds covers only S1 p = 500, SNR 2–3, reps 141–160 (80 fits). Fresh strong-S1 claims are bound
  to p = 500. "First at S2 ν = 6" is the 100-rep claim without ASI; with ASI it rests on the interim reps 1–25
  (130 / 113 / 98 of 300) until the official S2 build. Archived and interim counts keep their own denominators.
- The plan stops after X2, X5 and X4.

## 8. Rejected

**The slab (Q2; A and B independently, reconciled).** Both conclude: keep g = n; no slab arm; 0 fits
(`designer_A/Q2_SLAB.md`, `designer_B/Q2_SLAB.md`). Change in "the mode is S0" against g = n, for strong S1 (of 800)
and feasible S2 at ν ≥ 3.52 (of 2,400), then on reps 101–140 (of 320 and 960) [A-24]: Fernández–Ley–Steel
g = max(n, p²) (MODERATE) +21 and −656, then +4 and −290; g = 9n +17 and −170, then +3 and −69; g = 4n +14 and −92;
g = n/4 −19 and −71; hyper-g with a = 3 −34 and −63, then −20 and −18 (a = 4 is worse); hyper-g/n −23 and −38, then
−16 and −6; Zellner–Siow −18 and −30, then −8 and −4. Every sign repeats on reps 101–140, and on B's narrower
stratum (S2 ν = 6, spaced signals or ρ = 0); there plain hyper-g, which B had left open, is −38 of 800. The reason
does not depend on the suites' seeds: the slab acts on both near-tie boundaries through one quantity, the Occam
factor. Strong S1 fails by adding one null variable and wants it larger; feasible S2 fails by missing true variables
and does not. A mixture gives each model an effective g near its F statistic, which is 0.08 to 0.34 of n in strong
S1, so the eleventh variable gets cheaper there. c = 1 is itself the published unit-information value; the one other
published value we found, c = 9, is the independent slab of the paper S1 comes from, and it trades the suites. The
mixtures are outside Theory's fixed-g map and would need a new score function in the engine.

One line each (items of drafts 1–4 not repeated here: `JOINT_PLAN_draft4.md` §8):

- **BB(1, p^u), u = 0.5, 1.5, 2:** no value wins on both suites; u = 0.5 also fails Theory's condition
  (1 − u)A < ½ on S2; u > 1 is CHEAP and worsens under-selection (S2 665 → 51) [A-11].
- **BB(1, p/4) (B; CHEAP):** 8 flips in 680 within-truth comparisons, none in the hard cases; S1 762 → 747 [E0, B].
- **BB(1, 1):** ROUTE-BREAKING for about log 2 per variable, and S1 −25 [A-06].
- **Bernoulli(m/p), m = 2 or 5:** gains both mode screens, rejected on the grounds of §2 (iii) 2; m = 10 (ASI's) and
  20 lose S1, m = 1 loses S2.
- **A change aimed at the 15 strong-S1 fits lost to ASI:** a larger g closes them in the mode and loses S2 (§1).
- **Local empirical-Bayes g, g = √n [A-06, A-21]:** S1 −35 and −40; not in Theory's map.
- **Another σ² prior, ridge constant or cap:** §2 (iii) 3–5.
- **PIP > 0.25 and other thresholds, BFDR rules, HPM ∪ MPM:** strong S1 759 → 697 at 0.25; BFDR 7 of 800; the union
  gives 566 of 1,200 at ν = 6, below R1 and R2 [A-15, B].
- **A new kernel as an accuracy arm; fix M now:** §2 (iii) 6 and the appendix.
- **More particles or a wider search:** the list already holds the mass, and tier 1 leaves 187 of 250 gaps.
- **Adding list scores to Ẑ, or seeding the start population from the list:** double counts mass (B), or changes the
  start distribution and its exact normaliser.
- **Flag-only handling of the 269 fits; refits of all 269 (343 billed):** the owner ordered a fix; E is output-only.
- **A package without tranche c or without the S1 slice:** cannot recommend a rule (X2).
- **A cell-stratified z-test as the X2 gate:** its size reaches 0.061 at 0.05 with skewed cell effects; reported only.
- **Fresh S1 p = 5,000 fits:** 0.05 expected discordant pairs in 8 fits for 62 billed; X4d gives the timing.
- **C2 (fewer rebuilds), N-ladders, the best-subset share as an endpoint, reps 101–120 for the pilot:** as in draft 4.

## 9. Status of the disagreements

Settled before draft 5: ν = 3.52 is in the decision package; fix E replaces the flag-only handling; X4 is trimmed to
the changed fits; the refits of all 269 fits are withdrawn; the C1 and evidence counts of A and B are the same.

Draft 5:

1. **Class.** (b), with the wording of §4. B's wording objection to draft 4 (the 59 fits establish marginal
   disagreement only) is applied; both bounds are reported.
2. **Fix E.** Code and text now match: B's candidate exports the separately named projected lower limit to the JSON
   and the RDS and keeps the raw limit for inference; X5a and X5b were re-run on it. B's wording corrections
   (`designer_B/D5_FIXE_NOTES.md`) are applied in §2, §3 X5 and §4.
3. **Fix M and X6.** Removed by the lead's ruling. B's objections to X6 (a control against regression to the mean,
   an outcome-independent test, frozen criteria) are conditions for any return.
4. **X2.** B reviewed the frozen rule blind; B's three points are the lead's lock interpretations.
5. **Material changes and Q2.** A and B agree: no other accuracy arm, no slab arm. A's finding on Bernoulli(m/p) and
   the owner question attached to it (§2 (iii) 2) are for B's review in the sign-off.

## Appendix. Deferred: list-informed kernel

Fix M (an independence step that proposes from ½ π_0 + ½ q_L, with q_L built from the list the final run inherits
from the frozen calibration), its tests X6a and X6b and gate G-M are **not in this plan and in no package** (lead
ruling: Opus asked for removal, Neon blocked, Sol called it a mechanism study, Q1 is in between, and the owner said
to stop digging). What stays is descriptive: the particle readouts listed under X2, with no gate and no decision. If
the fresh data show the form (a) broadly, M returns as its own plan version with: a re-seeded v3.1.1 control; an
outcome-independent dual-suite test (S2 n = 100 at ν = 6 plus strong S1); normalised proposal densities; and the
theory notes T11(iii) and T09. Spec block, Q1 detail and the former gate: [App] A1.

## B sign-off

**Signed by Designer B for committee v5.** I verified the locked X2 and X4 specifications, the 42 + 11 changed fits, and the evidence-report-v2 implementation and checks. I agree to retain g = n, decline a Bernoulli(m/p) default without an externally justified expected size, and request zero additional accuracy arms. The fresh X2 decision requires the complete package and verified v5 reader. Detailed review and scope: [Designer B review](designer_B/D5_REVIEW.md).
