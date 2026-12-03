# SMC-PERF joint plan (Designers A and B)

2026-11-28. **Draft 6**, written by Designer A from draft 5 (`JOINT_PLAN_draft5.md`, read-only, signed by B) and
committee v5 (scores 8 / 7 / 9, two blockers on C1; `committee/v5/REQUIRED_v6.md`). Dispositions:
`committee/v4/RESPONSE.md`, section "Committee v5". Designer B owns fix E, reviews and signs in the last section.
Sources: `designer_A/out/NN_*` [A-NN], `designer_B/` [B], `experiments/E0_subset_enum/` [E0], `../theory_checks/`
[TH], `../S1_comparison_final.md` [S1F], `experiments/S1_asi_gap/REPORT.md` [G]. Theory classes: `TH_PREP.md` §3
(commit edd426a3). Detail moved out of the plan: `designer_A/APPENDIX_v5.md` [App]. Counts are on the diagnosis
seeds (reps 1–100) unless stated. Nothing here recommends a change to the method yet: each proposal stops at
"recommended for the fresh-seed test".

**Summary.** Keep the v3.1.1 posterior and sampler. Test one change on fresh seeds, the reported model (option 1),
under a decision rule frozen and hashed before either designer saw a fresh outcome. That test was read once at
01:21Z: no rule passed, so option 0 stands (§3 X2, "Executed"). Report an evidence point that
never falls below the list bound (fix E; output only; checked). Screen the escalation change C1 for harm on the fits
it changes, against a re-seeded baseline; its fresh evidence covers S2, so its deployment scope is an owner ruling.
We argue in §2 that no other accuracy change qualifies under the owner direction. Decision package 330 billed
CPU-h; with C1 about 476; cap 1,500.

**Changes from draft 5.** No locked rule changes. C1 is scoped as an operational harm screen, with an owner-ruling
question on deployment and an execution record that declares the deviations (§3 X3/X4, §7). The official X2 reader
is named by hash, the freeze is called designer-blind, and what was seen before signing is stated (§3). Costs are
the billed ones, and the X2 read is recorded. The limits of the diagnostic claims and of the Q2 screen are stated
(§1, §2, §4, §8).

## 1. Limiting factor

**The data and the price of the size prior set the limit; the search does not.** A best-subset reference that is told
s0 finds S0 in 2,216 of 13,600 data sets; SMC-BVS reports it in 1,365 (MPM) and holds it as its best model in 1,427
(HPM) [A-06]. In the feasible cells the reference finds S0 in 800 of 800 strong-S1 sets (SMC-BVS 759), in 764 of 800
S2 sets at ν = 6 with beta-type 1 or ρ = 0 (515), and in 482 of 800 at ν = 3.52 (81). Under BB(1, p) and g = n, S0
beats even the empty model only above ν ≈ 5.2 (n = 50) or 4.6 (n = 100) [A-14]. For contiguous signals with
ρ ≥ 0.35 a proper subset of S0 outscores S0 in 200 of 200 fresh data sets [E0].

**Two things must be kept apart.**
- *Mode discovery* (the ledger of scored models): 1 fit in 13,600 has a known model better than the stored HPM
  [A-11], and 0 of the 200 S1 fits lost to ASI [G]. The search is not a limit.
- *Final-particle occupancy and weighting*: the particle PIPs disagree with the engine's own list (a marginal
  disagreement; in the 8 chosen Q1 fits the list's models are under-occupied at the end; §4). This is where the one
  loss that is ours sits. At S2 ν ≥ 3.52, 68 of the 74 wins of the list-PIP MPM over the MPM are in the 478 fits
  (of 2,400) with a raw gap above 0.1 nat or a PIP difference of at least 0.1 [A-18].

**Standing.** In the 100-rep comparison SMC-BVS is first at S2 ν = 6 (523 exact of 1,200; BAS 455). ASI is not in
that comparison; on HQ's interim build with ASI (reps 1–25) the counts at ν = 6 are 130 / 113 / 98 of 300 for
SMC-BVS / BAS / ASI, and 154 / 142 / 127 of 3,000 over S2. In strong S1 it is close to first (759 of 800; ASI 773).

**What option 1 is worth.** The MPM from pooled SMC PIPs misses 53 to 54 recoveries of 1,200 at S2 ν = 6 that the
engine's own outputs contain (523 → 576 or 577), 38 to 50 of them in the four cells with n = 100 and beta-type 1 or
ρ = 0 [A-15]. It gains nothing material in S1 (759 → 762 or 760; the gap to ASI's 773 remains). **In whole-suite
terms** the list-PIP MPM is +67 of 12,000 S2 fits (606 → 673, 0.6 points; the HPM +59) and +1 of 1,600 in S1 (the
HPM +3). On the interim reps 1–25 it would move SMC-BVS from 154 to 173 of 3,000 (BAS 142, ASI 127). The owner
judges "material" from these numbers, not from the test threshold alone.

**The S1 gap to ASI is a prior difference** [S1F, A-19, G]. Search: 0 of 200. All 15 exact losses (1 win) are at
SNR 2–3, and in all 15 the MPM is S0 plus one null variable with PIP 0.50 to 0.62. In 11 that larger model is the
**best stored model** and outscores S0 by 0.02 to 0.40 nat (a stored-list statement, not a proof of the global mode);
in 4 the HPM is S0. The 0.44 nat is the contrast between the two full targets (slab, size prior and σ² prior). The
effect of g alone is measured in the mode screen only (local modes of the g-prior score without the unit ridge; no
refit): with g = 4n or 9n and nothing else changed, S0 is the mode in all 15 fits, and the same change loses 92 or
170 of 2,400 in feasible S2 [A-24]. So the gap cannot be closed without trading the suites. Option 1 closes 4 of
the 15 (HPM, net +3) or 1 (list-PIP MPM). The 185 Hamming losses at SNR ≤ 1 are outside the owner's frame.

## 2. Options, ranked

| Rank | Option | Expected gain (diagnosis seeds) | Cost | Theory class | Risk |
|---|---|---|---|---|---|
| 1 | **Option 1: change the reported model** to the HPM (1a, R1) or the list-PIP MPM (1b, R2) | S2 ν = 6: 523 → 576 (1a) or 577 (1b) of 1,200. Strong S1: 759 → 762 or 760 of 800. S2 ν = 3.52: 81 → 87 or 94 | none: both are engine outputs | CHEAP (map row "selection rule MPM ↔ HPM"; note on 1b below) | 1a raises Hamming at ν = 3.52 by 0.156. **R2 was the pre-declared expected outcome of X2** |
| 2 | **Option 0: keep v3.1.1** | 0 | none | none | none. It is the outcome if X2 is not clear |
| 3 | **Option 2: calibration control C1** (compute only) | no recovery gain. Projected fit time −39% (S1), −51% (S2) [A-07, A-08] | engine copy, one line | CHEAP (map row "escalation tiers"): the calibration stays frozen before the final run | the escalations may protect the raw evidence; the saving is a projection until X4 |
| fix | **E: reported evidence point and lower limit** (owner's order; §4) | the 526 reported points below the list bound (including all 269 raw gaps > 1 nat) become 0; no recovery change | engine copy, output routine | CHEAP: reporting only; the raw Ẑ stays in the output | none found. Does not move the particles |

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

Option 1 gains mostly in the d ≥ 0 column (73 fits at ν = 6). All 72 wins of R1 at ν = 6 are there. Of the 60 wins
of R2, 51 are there and 9 have d < 0 (4 at d ≤ −1): a negative mode gap rules out an exact R1 on that fit, not an
exact R2 [A-15 joined with A-23]. Of the 1,709 other S2 failures, 1,597 are lost by 1 nat or more; no rule based on
the mode can recover those.

**(ii) The near-ties point in opposite directions.** Among the S2 failures with d < 0 the HPM only misses true
variables in 1,506 and only adds false ones in 71. Among the 37 in strong S1 it only adds in 36 and only misses in 1
[A-23]. S2 under-selects and S1 over-selects. This is a pattern seen in the stored fits and the screens, not a
theorem; on it, no monotone change in the price of a variable helps both, which is the owner's rejection criterion.

**(iii) The six spec slots, one by one** (the unit ridge, part of the slab slot, is listed apart as item 5).

1. **Slab.** Fixed g trades the suites; mixtures of g lose both. Paragraph Q2 in §8.
2. **Model prior.** BB(1, p^u) moves the price at every size in one direction: u = 1.5 is +23 in strong S1 and −612
   in feasible S2; u = 0.5 is −24 and +7 to +61 [A-21]. BB(1, 1) is ROUTE-BREAKING for about log 2 per variable.
   **Bernoulli(m/p) with m = 2 or 5 is the exception and we reject it on stated grounds.** It changes the shape of
   the price (cheaper for the first 2m − 1 variables, dearer after) and beats BB(1, p) on "the mode is S0" in both
   suites: m = 2, S1 779 against 762 and S2 721 against 666; m = 5, 769 and 859; reps 101–140 agree [A-06, A-21].
   Grounds: (a) m is a hand-set constant with no value from outside the suites. The natural default m = 1 loses S2
   by 130, m = 10 and 20 lose S1, and the window that gains both sits at the suites' true sizes, 5 and 10; fresh
   seeds cannot test that. (b) False positives: on reps 101–140 in S2, 126 → 341 (2.7×) for m = 2 and 853 (6.8×)
   for m = 5 in the search from the empty model. (c) It is not in Theory's map. A and B recommend not running it;
   the arm, should the owner admit an outside expected size, is in `designer_A/MATERIAL.md` §4 (about 300 billed).
3. **Truncation.** The cap never binds: the store mass at |S| ≥ K − 2 is 0 in all 13,600 fits [TH P2, E5].
4. **σ² prior, IG(0.01, 0.01).** E[σ² | y]/σ² is 0.98 in strong S1 and up to 2.8 at S2 ν ≈ 2 to 3.5 [TH P2, E6]:
   missed signal is absorbed into σ², a symptom of under-selection, not a prior effect. The Jeffreys limit differs
   by a0 = 0.01 and moves score differences by under 0.01 nat on representative supports (A's arithmetic; not a
   uniform bound, B). An informative IG is a tuned constant.
5. **Unit ridge.** Not tested in fits. Removing it moves F(S0) by at most 0.2 nat in the worst cell (A's
   arithmetic, same caveat); it keeps m(S) defined for singular models (T01).
6. **Tempering and MCMC kernel.** Search is not the limit (§1). A kernel can only correct the particle weights; the
   42 to 43 known recoveries in the 59 most discrepant fits already come with option 1, and all 269 flagged fits are
   in S2. Deferred (appendix).
7. **Selection rule.** The HPM is the Bayes rule for exact recovery and the MPM at ½ for Hamming distance. Any other
   threshold needs a cost ratio from outside. On the archive a ⅔ threshold gives 777 and 588 against 759 and 606,
   and no common threshold preserving the strong-S1 count gains more than 5 of 1,200 at ν = 6 (B).

**(iv) Conclusion.** Beyond option 1 no change has a suite-independent reason, no tuned constant and a gain on both
suites. Option 1 is modest and real in feasible S2, and neutral in S1.

**Rule results on the stored fits** [A-15] (R0 = MPM, R1 = HPM, R2 = list-PIP MPM; W, L = fits where the rule is exact
and R0 is not, and the reverse). R1 against R0: 4, 1 in strong S1; 72, 19 at S2 ν = 6; 14, 8 at ν = 3.52. R2 against
R0: 1, 0; 60, 6; 14, 1. Mean Hamming R0 / R1 / R2: 2.312 / 2.087 / 1.960 at ν = 6 and 5.171 / 5.327 / 5.101 at
ν = 3.52. In the 10,400 low-signal fits the three rules give 2 exact each.

**Theory's margin agrees** [A-16, TH]. The necessary-condition statement belongs to Theory's target; the observed
rule min t² > 2 × price and the sparse-eigenvalue search are empirical proxies of it. Of the 11,466 fits below the
proxy 9 are exact; among the 1,334 S2 fits above it, exact recovery is 597 (R0), 658 (R1), 664 (R2). The S2 gain is
an empirical claim, to be shown on fresh seeds.

**Theory note on 1b.** Renormalising over a list that contains S0 can only raise the weight of S0. So if S0 is in the
list and π(S0 | y) > ½, then R2 = S0. Coverage matters only for reading pip_list as an estimate of the PIPs.

**Spec blocks.**

- **Option 0.** `slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: unchanged (v3.1.1) | selection rule: unchanged (v3.1.1)`
- **Option 1a (R1).** `slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: unchanged (v3.1.1) | selection rule: reported model = HPM, the highest-F visited model as the engine returns it (METHODOLOGY §6.10), native tie handling`
- **Option 1b (R2).** `slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: unchanged (v3.1.1) | selection rule: reported model = {j : pip_list_j > 1/2} (strict), with pip_list_j = Σ_{S ∈ T, j ∈ S} exp F(S) / Σ_{S ∈ T} exp F(S) over the engine's stored model list T, as the engine returns it (v3_run.R:234-267); if the engine flags the list (NA), the reported model is the v3.1.1 MPM`
- **Option 2 (C1).** `slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: kernel, tempering grid construction and final run unchanged (v3.1.1); calibration control only: grid_unconverged is reported as a flag and no longer triggers the escalation to tier 1 | selection rule: unchanged (v3.1.1)`
- **Fix E.** `slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: unchanged (v3.1.1) | selection rule: unchanged (v3.1.1)` (reporting only: `log_Z_report = max(log_Z, log_Z_list)` and `log_Z_lower95_report = max(log_Z_lower95, log_Z_list)`; the raw values and the flag `log_Z_list − log_Z > 1` are kept; conditions, fallbacks and GUARD-W masking in §4)

Options 1 and 2 and fix E are independent of each other.

## 3. Experiments

Three things need runs: option 1 against option 0 (X1 + X2), option 2 against option 0 (X3 + X4), and the check of
fix E (X5). HQ ruled that X1 d and X3/X4 are not gated on the wording of the plan.

### X1. Shared baseline arm: frozen v3.1.1 on fresh seeds

One arm serves every comparison, on the approved export harness (output-only patch, bit-identical to the frozen
engine on 30 of 30 fits and on 3 of 3 on NOTS; `perf_engine/VERIFY.md`, `experiments/X1/STATUS.md`). 1 CPU per
task; billed = 2 × core-h.

| Tranche | Settings | Reps | Fits | Billed: estimate → actual | Used by | Status, 01:20Z |
|---|---|---|---|---|---|---|
| a | S2 ν = 6, n = 50 (S2_010 … 060); S1 p = 500, SNR 2 and 3 (S1_03, 04, 11, 12) | 141–160 | 200 | 69 → 67.3 | X2 | complete |
| b | S2 ν = 6, n = 100 (S2_070 … 120) | 141–160 | 120 | 121 → 137.5 | X2 | complete |
| c | S2 ν = 3.52, both n (S2_009, 019, …, 119) | 141–160 | 240 | 104 → 103.7 | X2 | complete |
| S1 slice | S1 p = 500: SNR 2 and 3, reps 161–200 (160 fits); SNR 0.5 and 1 (S1_01, 02, 09, 10), reps 141–160 (80 fits) | see left | 240 | 18 → 20.9 (HQ cap 25) | X2 | complete |
| d | Low-signal guard: S2_006, S2_056 (ν = 0.71) | 141–160 | 40 | 9 → 8.6 | X4 only | complete |

HQ's ASI_fresh (ASI on the 80 strong-S1 fits of tranche a) is complete, about 37 billed against 51. No fresh S1
p = 5,000 fit is planned: 8 fits (62 billed) would hold 0.05 expected discordant pairs.

**What was seen, and when.** The X2 rule was locked at 23:35Z. Scoreboards existed for tranche a before the lock
(the lead had seen its line; the designers had not), then for a + b (00:12Z), d (00:40Z) and the S1 slice (00:43Z).
A had read only the tranche-a scoreboard when draft 5 was written (da08095c). B signed draft 5 at 00:54Z and states
in the sign-off below what B had read by then. While writing draft 6, A read the a + b, d and slice headline counts
in the lead's log and, after the X2 text of draft 6 was written, the X2 result (the "Executed" lines were added
then). The edits made after the lock are: the X4 count correction (from the trigger records), the cost lines, the
fix-E wording, and draft 6's scope, disclosure and execution text. None depends on a fresh outcome and no gate
changed.

### X2. Reported model: R1 and R2 against R0 (post-processing of X1, no fits). FROZEN

**The rule is `experiments/X2/X2_RULE_v5.md`, sha256 `5234161eb8d82572a9c5b9ec4610c664f673f7f85c05db0c7cbadf53f46eaef1`,**
with the lead's five interpretations in `X2_RULE_v5_LOCK.md`, sha256
`6f098a60a78826bbe84cff364b0c2ba048f74351915741fea949641b1af48c07`. The freeze is **designer-blind**: A wrote the
rule and B reviewed it and reproduced the simulation without seeing a fresh record; the lead, who recorded the lock
at 23:35Z, had seen the tranche-a scoreboard line. The text below is a summary. The locked files govern.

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
- **How to read the gates.** P1 is a test under conditional sign symmetry (within a cell, W and L exchangeable given
  discordance); the cell-stratified z is reported as sensitivity. Six simulated average-zero nulls with unequal
  cell effects gave sizes 0.012 to 0.032 at 0.05, which supports the pooled test but is not a proof of its level
  under every such null (rule §8, lock item 3). P2 is an observed threshold. G1 and the G2 gates are point screens.
  NI is the test on the S1 side; with 80 strong-S1 fits it could not pass (zero losses give 3.7%), hence the slice.
  The bootstrap interval is descriptive and computed after selection.
- **Thresholds.** 0.02 (one fit in 50) and 0.05 Hamming (one variable in 20 fits) are indifference zones of this
  test, the same for a gain and a loss, not method constants. They were chosen after the diagnosis effects were
  known, and neither separates R1 from R2 on the archive (rule §5).
- **Operating characteristics** (20,000 resamples of the archive within cell [A-22]):

| Scenario | P(R2) | P(R1) | P(R0 kept) | P1 passes, R1 / R2 | G2c passes, R1 / R2 |
|---|---|---|---|---|---|
| Archived effects | 86.7% | 0.1% | 13.2% | 75.7% / 88.2% | 8.6% / 98.4% |
| Half the effects | 40.7% | 3.2% | 56.0% | 35.5% / 43.4% | 31.3% / 99.1% |
| No effect | 1.0% | 0.6% | 98.4% | 1.7% / 1.6% | 74.9% / 79.5% |

  The archive holds no R2 loss in strong S1 p = 500, so the resampling gives R2 a 100% pass on the S1 side; the
  honest figure is the true-loss table: at a true loss rate of 1% the S1 side passes with probability 0.09 to 0.24
  (rule §7). **Winner's curse:** the gain reported after a pass is biased upward (+7% at the archived effect, +40%
  at half of it). The memo reports the fresh estimate with its interval, not the archived gain.
- **Pre-declared wording.** If P1 or P2 fails: "a gain was not shown at this power", not "no effect". If the S2
  side passes and the S1 side fails: "not adopted: it helps S2 and is not shown harmless on S1" (rule §6).
- **Reported, no decision:** the items of rule §10 and the bootstrap of §9; the gain against whole-suite
  denominators (§1); and the particle readouts, descriptive only: per fit, the top-50 u, the whole-list u, the list
  mass no final particle holds, `raw_gap > 0`, and the particle share on the HPM ([App] A1).
- **Official reader.** `experiments/X2/x2_rule_v5_official.R`, sha256
  `aa9ce524e8511a9866231fc82a12a51da7fc680e007300d5508cf8dc97ef37f2`, read-only. It is A's script 26 (fb971590…)
  plus the verifier's `26_fix.diff`, which adds the bootstrap of rule §9 and W, L by cell and changes no gate or
  decision line. `VERIFY_26.md`: the decision logic matches the rule in 200 of 200 synthetic scenarios and on the
  archive dry run. The reader takes one records root, so the records of X1 a–c and of the S1 slice are merged into
  one root before the read; it refuses an incomplete stratum. The other items of rule §10 come from the companion
  scripts (`x2_analysis.R`, `x5c_evidence.R`) as reported-only output; the draft-4 gates inside `x2_analysis.R` are
  never printed as a decision.
- **Executed.** The official reader ran once on the four complete strata at 01:21Z
  (`experiments/X2/X2_RESULT_v5_fresh.txt`, sha256 305757d2…7e1e6eb4). **Decision: no rule passes; keep v3.1.1
  (option 0).** R2 failed only P1 (W/L 6/1, Holm-adjusted p 0.0923, Gain +0.0208); R1 failed P1, G2c, G1 and NI.
  Pre-declared wording (rule §6): "A gain was not shown at this power … This is not evidence of no effect." The
  memo carries the full result. Cost: 0.

### X3 and X4. Calibration control C1. FROZEN

**The spec is `experiments/X4/X4_SPEC_v5.md`, sha256 `a0702ed64eb19a2f48aad212d50cfa367a975ce2e863eb9b60b107cd2f788e04`,**
frozen by the lead before any C1 or X3 outcome. Summary below. The execution record at the end declares the
deviations.

- **Why C1, independent of the suites.** The exactness of the final run holds given any calibration frozen before it
  (T12). Whether the tempering grid converged affects efficiency, not validity. C1 keeps the flag and stops it from
  triggering, on its own, the escalation to four times the particles; every other trigger escalates as before. The
  S1/S2 savings are the measurement, not the reason.
- **Definition** (a separate engine copy). In `v3_calibrate` (`v3_calib.R:154`):
  `fired <- any(unlist(a$triggers[setdiff(names(a$triggers), "grid_unconverged")]))`.
- **Changed set, exact.** CS = X1 fits with `summary$escalated == TRUE` whose tier-0 fired triggers
  (`extra$triggers_by_tier[[1]]`, exported by the harness in every tranche) are exactly {grid_unconverged}. On every
  other fit C1 takes the same path with the same random numbers. Counts from the records: tranche a 42 of 200 (41 S2
  and S1_12 rep 157), b 11 of 120, c 115 of 240, d 25 of 40. The primary set CS(a + b) has 53 fits: 52 S2 and 1 S1.

| Arm | Engine | Method seed | Fits | Billed: upper → actual |
|---|---|---|---|---|
| X4a | C1 | X1's (paired) | CS of tranches a, b, c (53 + 115) | 110 → 13.2 on CS(a + b); about 43 projected |
| X3, matched noise arm | frozen v3.1.1 export | X1's + 5,000,000 | CS of a and b (53) | 36 → about 35 projected |
| X4b, identity | C1 | X1's | the first 20 non-changed fits of a + b | 3 → about 11 |
| X4c, low-signal guard | C1 | X1's | CS of tranche d (25) | 8 → 2.5 |
| X4d, S1 p = 5,000, timing | C1 | archived campaign seed | 6 archived changed fits at SNR 2–3 (S1_07, 08, 15, 16) and 2 at SNR 1 (S1_06, S1_14) | 40 → about 46 projected |

- **Criteria** (locked arithmetic; primary set CS(a + b), where C1, X3 and X1 all exist; W, L per rule R0, R1, R2).
  1. No computational failure that X1 and X3 lack.
  2. Compare C1 with X3 on the same fits. FAIL if, for any rule, L − W ≥ 3 and the one-sided exact sign test gives
     p < 0.10. **This is an operational harm screen, not a non-inferiority test.** It can pass with large observed
     harm: 7 wins and 13 losses pass at p = 0.132. Changed-set membership is defined by X1's calibration seed, which
     C1 shares and X3 replaces, so sign exchangeability of the two arms on CS is not established. The readout
     states W and L for each rule. On a pass the memo says "did not trigger the harm screen (W/L = …)", not
     "excludes harm".
  3. Mean paired Hamming difference C1 − X1 over the 560 fits of a–c at most +0.05, for each rule. Unchanged fits
     are ties, so the gate allows about +0.17 per changed fit; the mean within CS(a + b + c) is reported beside it.
  4. Evidence: on CS(a + b), (raw gaps > 1 under C1) − (under X1) ≤ (under X3) − (under X1) + 3, that is, C1's count
     at most X3's + 3; over a–c the raw-flag rate rises by at most 2 points. Raw gaps against the common list bound
     are reported.
  5. Time: median wall of C1 on CS at most 0.50 of X1's on the same fits, on the same CPU family (S2: cascadelake on
     both sides; X4d: the family of the stored record). The final readout applies this to both S2 and X4d.
  6. Low-signal guard (d): no new failure; total false positives over CS(d) at most X1's + 2; mean Hamming
     difference over d's 40 fits at most +0.05 (diluted like criterion 3: 25 changed of 40).
- **Identity (X4b).** All 20 reproduce the X1 record in every non-volatile field; any difference stops X4.
- **Interim stop,** after CS(a) has finished in C1 and X3: stop if criterion 1 or 5 fails, or if for any rule
  L − W ≥ 4 with one-sided sign p < 0.05. No stop on a single loss.
- **Decision.** Recommend C1, with the scope below, if criteria 1–6 and X4b hold; otherwise keep the v3.1.1
  calibration. Report the measured saving by stratum, and the campaign-wide figure labelled as a projection.
- **Scope of a C1 recommendation.** The fresh accuracy evidence covers S2: 52 S2 fits in CS(a + b), plus CS(c) and
  CS(d), and 1 fresh S1 fit. X4d is timing on 8 archived S1 p = 5,000 fits; its accuracy is descriptive. A pass
  therefore supports C1 for S2-type regimes. **OWNER RULING (memo item):** "C1's accuracy was screened on S2-type
  data only. Do you authorise C1 for every regime, S1-type included, on the validity argument and the S1 timing
  alone, or only where it was screened, with S1 accuracy fits required before wider use?"
- What the archive says about C1 and the evidence, and the fallback trigger (1 nat = the engine's existing flag
  convention): [App] A2. Not in the plan: C2 (fewer rebuilds).

**Execution record (declared deviations from the locked spec; `LEAD_STATE.md`, `experiments/X1/STATUS.md`).**
1. *Count correction, not a deviation.* CS(a) is 42, not the spec text's 43: a tally error
   (`experiments/X4/CS_a.tsv`, computed before the lock, has 42). The definition is unchanged. CS(b) = 11, CS(d) = 25.
2. *Cost deviation, X4b.* Upper estimate 3 billed; 25% stop 3.75. The overrun was seen at 7.3, after all 20 tasks
   were submitted and 11 were done. The lead raised the hard stop to 12 so that the identity check would complete,
   and reported it to the manager at once. Final about 11; identity PASS, 20 of 20. Cause: an estimate error (the
   non-changed fits include tier-1 escalations).
3. *Sequencing deviation.* Spec order: X4b and X4a/X3 on CS(a) first; then b, c, d as they land; X4d last. Actual:
   X4a and X3 were submitted on CS(a + b) together (b had landed); X4d was submitted at the same time, not last;
   X4c when d completed. All of this was before the CS(a) interim readout. **Consequence:** if the interim stop
   fires, X4 stops and C1 is not recommended; the compute already released (X4a on CS(b), X4c, X4d) is a sunk cost
   that is reported and is not used to rescue C1.
4. *Interim-stop evaluation* (`experiments/X4/INTERIM_CSa.md`; 01:18:26Z; CS(a), 42 fits). Criterion 1: 0 failures in
   X1, C1 and X3. Criterion 5: median wall C1 / X1 = 377 s / 1,114 s = 0.34 on the 41 S2 fits (cascadelake in every
   arm). C1 against X3, W / L: R0 0 / 2 (L − W = 2, sign p = 0.25); R1 0 / 0; R2 0 / 0. **The stop does not fire.**
   Released before this readout: X4b, X4a and X3 on CS(a + b), and X4d (all 23:54Z); X4c (00:27Z); X4a on CS(c)
   (01:18:19Z, 7 s before the evaluation). At the readout X4b, X4a on CS(a + b) and X4c were complete; 6 of the 8
   X4d fits and X3 on CS(b) were running.
5. *S1 slice cost.* Estimate 18; final 20.9; HQ cap 25.

### X5. Check of fix E (§4)

- X5a, replay on all 13,600 stored outputs (done; `designer_B/evidence_fix/check.R`, 0 fits): the reported point
  rises in 526 fits and the reported lower limit in 13,598; all 269 raw flags stay visible; no output is below the
  list bound; no lower limit exceeds the point; every pre-existing field is identical [A-17, same counts].
- X5b, end to end (done; `check_e2e/v5/`; 0.267 CPU-h on Owls): S2_080 reps 48 and 80, frozen engine against the
  candidate, same platform and seeds. All 152 paired legacy comparisons pass (timing, memory and the variant tag
  excluded). The reported points and limits equal the list sums; the raw gaps reproduce the archive.
- X5c, fresh seeds: a replay on the X1 records, 0 extra fits; its status is reported apart from X5a and X5b.
- No same-seed refit of the 269: E acts after the last random number (manager's ruling).

### Packages

| Package | Contents | SMC fits | Billed (actual where complete) | Decides |
|---|---|---|---|---|
| **Decision** | X1 a + b + c, S1 slice, X2, X5 | 800 | about 329 (67.3 + 137.5 + 103.7 + 20.9); the estimate was 312 | option 1 against option 0, on both suites; fix E |
| **With C1** | Decision + X1 d + X3 + X4 a–d | about 1,115 | about 476 (adds 8.6, 2.5 and about 11 billed; about 43, 35 and 46 projected); the estimate was at most 518 | also option 2 against option 0 |

ASI_fresh (HQ) adds about 37. Everything is inside the 1,500 cap. No 100-seed campaign is proposed. No smaller
package can recommend a rule (X2 decision).

## 4. The 269 fits with log Ẑ below the list bound: cause, class and fix

**Class: (b), an estimator property.** The SMC evidence estimator weights what the particles hold at each bridge
stage, and the list retains models that the particles do not weight. Pre-asymptotic missed mass is the plausible
explanation; it is not traced stage by stage. The gap does not shrink at the larger budget: the median is 2.32 nats
at tier 0 (N = 2,500) and 2.47 at tier 1 (N = 10,000); 63 of 250 tier-0 gaps close after the escalation; the worst
fit gives 13.165 / 13.163 / 13.163 at the tier-0 diagnostic, the tier-1 diagnostic and the final run. A tier change
alters more than N (the calibration is rebuilt), so this is not a clean comparison in N. Not (c): the bound and the
check are right. No coding error was found.

**Why fix E still meets the manager's rule "if (a), fix the engine".** The rule's (a) is a bug. None was found: the
stage records reproduce every island estimate to 1e-8, LS0 changed the HPM in 0 of the 269, and the estimator is the
exactly unbiased one of T12. An engine remedy would be a new method component, not a repair; it is deferred
(appendix). Until then the outputs are repaired by E, and by option 1 if X2 passes; the raw flag stays.

**The two bounds, side by side** [A-18]. The particle PIPs and the list PIPs differ by at least 0.5 in **59** of the
269 fits. The second bound, D50 (from the top-50 list weights), exceeds 0.5 in **2** and is at most 0.05 in 236. The
PIP difference uses the engine's Rao–Blackwellised estimator, not the particle frequencies, so it does not bound
the distance between particle occupancy and the list (B). The bounds establish marginal disagreement in 59 fits,
not which models the final particles hold or when a bridge weight was missed.

**Q1, final** (`experiments/Q1_cause_check/readout.tsv`; 8 same-seed reruns with the export copy; [App] A1). Q1
measures terminal occupancy only. The declared outcome is **in between**: whole-list u is 0.81 to 1.00 in the 6
discrepant fits, but the two contrasts have u = 0.447 and 0.627, not below 0.2. List mass on models that no final
particle holds exceeds one half in 2 of the 6. The HPM is in the inherited calibration list in 8 of 8, and that
list carries 98.2% to 100% of the final list mass: the modes were discovered and are under-occupied at the end.
Eight chosen fits give no rate; the fresh X1 exports give the descriptive readouts of X2.

**Evidence.**

1. **Not (c).** `log_Z_list` is the log of the sum of exp F(S) over the distinct stored models, so it is ≤ log Z in
   every fit. No stored top-50 list has a duplicate. F is re-scored to 1.4e-12 [TH]; B rebuilt both sides on the 269
   fits to 2.85e-14. In 201 of the 269 a single stored model already exceeds Ẑ.
2. **Where and how the PIPs differ** [A-18].

   | PIP difference | Fits | Gap, median / max (nats) | Exact R0 / R1 / R2 | Min ESS/N, median | No E flag |
   |---|---|---|---|---|---|
   | < 0.1 | 165 | 2.33 / 8.33 | 135 / 135 / 134 | 0.54 | 75 |
   | 0.1 to 0.5 | 45 | 2.80 / 11.74 | 37 / 36 / 37 | 0.45 | 17 |
   | ≥ 0.5 | 59 | 3.14 / 13.16 | 0 / 42 / 43 | 0.82 | 38 |

   In the 59 the islands agree with each other (median range 0.36 nat) and the ESS is high: no present check
   separates them. This is where option 1 gains: 42 of the 86 wins of R1 at S2 ν ≥ 3.52 and 43 of the 74 wins of R2
   come from these fits, with no loss.
3. **Unbiasedness is not contradicted.** The mean of Ẑ/Z_list should be at least 1; over the 600 fits at S2,
   n = 100, ν = 6 it is 0.99 (median 1.11; maximum 33): an average over data sets, descriptive only.
4. **Where.** 201 of the 269 are at S2, n = 100, ν = 6; 66 at other S2 cells with ν ≥ 3.52; 2 at n = 50, low ν; none
   in S1. 130 carry no E flag today.

**Fix E, reporting (B's candidate, adopted by A; implemented and verified by B in evidence-report-v2).** The copy
returns `log_Z_report = max(log_Z, log_Z_list)` on completed SMC fits with finite list evidence, and
`log_Z_lower95_report = max(log_Z_lower95, log_Z_list)` whenever the list bound is finite; that includes the
exact-enumeration branch, where it is harmless because log_Z_list ≤ log_Z, and the exact point is kept. Without
list evidence the raw point and raw limit are returned. When estimates are unavailable, GUARD-W masks the reported
point, its null-relative value and the reported lower limit with their raw counterparts. The raw Markov limit and
the gap flag stay, and all 269 raw flags survive. The change covers the output assembly (after the last random
number), the unavailable-estimate field list and the adapter's serialisation (`designer_B/evidence_fix/`). The
reported point rises in 526 fits; in the 269 flagged ones, the 165 with small marginal PIP differences included, it
**becomes the certified list lower bound**, and joint occupancy and the remaining distance to the total evidence
are unknown. The reported lower limit equals the list bound in 13,598 of 13,600 archived fits: there it is a
certified bound, not a 95% Monte Carlo interval, and the memo does not present it as one. X5a and X5b passed; X5c
is pending.

**Theory impact: what is reported and what is kept.** All statements are for the potential uninterrupted final run
given its frozen calibration.
- **Reported.** On the Z scale the reported point has expectation Z + E[(Z_list − Ẑ)₊]: an upward bias, positive in
  the affected cells. On every run it is at least as close to Z as the raw point, so any consistency result for Ẑ
  carries over; no new particle-limit result is claimed. The reported lower limit keeps at-least-95% coverage under
  T31(i), because Z_list ≤ Z on every run: max(0.05·Ẑ, Z_list) > Z exactly when 0.05·Ẑ > Z (B).
- **Kept.** The raw `log_Z`, the island values `log_Z_r`, the raw Markov limit and the flag "raw gap > 1 nat". Exact
  unbiasedness on the Z scale (T12) and E[Ẑ_r·PIP̂_rj] = Z·PIP_j hold for the raw values only, not for the projected
  point. The Ẑ-weighted pooling, the triggers and the C1 criteria use the raw values.

The frozen v3.1.1 and the deploy folder are not touched.

## 5. Seeds

- Data: `data_seed = 500000000 + 1e6·suite + 1000·cell + rep`. **Reps 141–160** everywhere, and **161–200** for the
  strong-S1 part of the slice. They are disjoint from the campaign and diagnosis seeds (1–100), A's Owls screens
  (101–140) and E0 (101–105). No record for reps 161–200 existed before the slice was submitted (STATUS).
- Method seed: the campaign rule. X3 adds 5,000,000 (no collision). X4 uses X1's method seed (paired by fit).
- Diagnostic runs on campaign seeds (reps 1–100), as the brief allows: X4d (8 fits), X5b (2) and Q1 (8). No claim
  about recovery rests on them.
- One baseline arm (X1); no baseline fit is duplicated. The C1 arms reuse X1's seeds by design (paired).

## 6. TH-CHECKS piggy-back (0 extra fits)

- The X1 harness keeps `pip_r`, the final particle models, the largest |S| visited and `triggers_by_tier` (c and d
  also the top store), so Theory's E1–E3 and E5 scripts run on the X1 records unchanged. `hpm_provenance` is not
  added mid-run (declined). Engine copies, all separate from the frozen v3.1.1: export (X1, X3), C1 (X4),
  evidence-report (X5). No N-ladder (HQ ruling).

## 7. Owner framing, owner direction and claims

- **Feasible cells only:** strong S1 and S2 at ν ≥ 3.52. The low-signal runs (X1 d, the 80 weak-S1 fits) are guards.
- **Owner direction.** The one accuracy change tested has a suite-independent reason (the Bayes rule for each loss,
  applied to the engine's own scored list), no constant tuned on S1 or S2, a rule frozen before the designers saw a
  fresh outcome, and a test on both suites. C1's reason is the validity argument of §3; fix E has no constant.
- **Owner rulings the memo asks for.** (1) Whether a material S2 gain with demonstrated S1 non-inferiority meets
  condition 4 (X2). (2) The deployment scope of C1: its accuracy screen covers S2-type data and one fresh S1 fit
  (question in §3). (3) Whether a prior expected size fixed on outside grounds is an admissible input (§2 (iii) 2).
- **Claims the memo will not make.** No fresh-seed ranking against BAS, SuSiE, lasso or SCAD (reps 1–100 only). ASI
  on fresh seeds covers only S1 p = 500, SNR 2–3, reps 141–160 (80 fits). Fresh strong-S1 claims are bound to
  p = 500. "First at S2 ν = 6" is the 100-rep claim without ASI; with ASI it rests on the interim reps 1–25 until
  the official S2 build. A C1 pass is reported as "did not trigger the harm screen", with its scope.

## 8. Rejected

**The slab (Q2; A and B independently, reconciled).** Both conclude: keep g = n; no slab arm; 0 fits
(`designer_A/Q2_SLAB.md`, `designer_B/Q2_SLAB.md`). The evidence is a mode screen: local modes of the pure g-prior
score without the unit ridge, not SMC PIPs and not refits. Change in "the mode is S0" against g = n, for strong S1
(of 800) and feasible S2 at ν ≥ 3.52 (of 2,400) [A-24]: Fernández–Ley–Steel g = max(n, p²) (MODERATE) +21 and −656;
g = 9n +17 and −170; g = 4n +14 and −92; g = n/4 −19 and −71; hyper-g with a = 3 −34 and −63 (a = 4 is worse);
hyper-g/n −23 and −38; Zellner–Siow −18 and −30. Every sign repeats on reps 101–140 and on B's narrower stratum,
where plain hyper-g, which B had left open, is −38 of 800. The reason does not depend on the seeds: the slab acts on
both near-tie boundaries through one quantity, the Occam factor. Strong S1 fails by adding one null variable and
wants it larger; feasible S2 fails by missing true variables and does not. A mixture gives each model an effective
g near its F statistic, 0.08 to 0.34 of n in strong S1, so the eleventh variable gets cheaper there. c = 1 is the
published unit-information value. c = 9 is a proxy, inside the g-prior family, for the independent slab V = 9I of
Griffin et al. (the paper S1 comes from), a different slab. The mixtures are outside Theory's fixed-g map and need
a new score function. The recovery and PIPs of a refitted alternative are unmeasured.

One line each (Bernoulli(m/p), the σ² prior, the ridge, the cap and the kernel: §2 (iii); other items of drafts
1–5: `JOINT_PLAN_draft5.md` §8):

- **BB(1, p^u), u ≠ 1; BB(1, p/4); BB(1, 1):** no value wins on both suites; u > 1 worsens under-selection (S2
  665 → 51); p/4 flips 8 of 680 comparisons and costs S1 15; BB(1, 1) is ROUTE-BREAKING and S1 −25 [A-06, A-11, E0].
- **Local empirical-Bayes g, g = √n:** S1 −35 and −40; not in Theory's map [A-21].
- **Other PIP thresholds, BFDR rules, HPM ∪ MPM:** strong S1 759 → 697 at 0.25; BFDR 7 of 800; the union is below
  R1 and R2 at ν = 6 [A-15, B].
- **More particles:** tier 1 leaves 187 of 250 gaps.
- **Flag-only handling of the 269 fits, or refits of all 269:** the owner ordered a fix; E is output-only.
- **A cell-stratified z-test as the X2 gate:** its size reaches 0.061 at 0.05 with skewed cell effects; reported only.

## 9. Status of the disagreements

Settled through draft 5 (signed by B): the class (b) and its wording; fix E, code and text matching; M and X6
removed by the lead's ruling; the frozen X2 rule; no other accuracy arm and no slab arm; a Bernoulli(m/p) default
declined without an outside expected size (B agrees).

Draft 6, for B's review: the scope of C1 and the owner question; the execution record; the reading of the X2 gates
and the "Executed" line; the limits stated for the decomposition, the theory proxy, Q1 and the Q2 screen. A knows of
no open disagreement.

## Appendix. Deferred: list-informed kernel

Fix M (an independence step proposing from ½ π_0 + ½ q_L, with q_L built from the list inherited from the frozen
calibration), its tests X6a and X6b and gate G-M are **not in this plan and in no package** (lead ruling). The
particle readouts under X2 stay, with no gate and no decision. If the fresh data show the form (a) broadly, M
returns as its own plan version with a re-seeded v3.1.1 control, an outcome-independent dual-suite test, normalised
proposal densities and the theory notes T11(iii) and T09 ([App] A1).

## B sign-off

**Signed by Designer B for committee v6.** At draft-5 sign-off I had opened no fresh scoreboard files. I had seen the lead’s summaries for a+b, d and the S1 slice and knew a was complete. None of my draft-5 edits depended on fresh outcomes. Both C1 blockers are resolved. Broader deployment requires the owner’s ruling. [Review](designer_B/D6_REVIEW.md)
