# SMC-PERF decision memo for the owner

2026-11-28. Written by Designer A; Designer B's review (`designer_B/MEMO_REVIEW.md`) is applied. It reports the approved plan
`JOINT_PLAN_draft6.md` (sha256 d5b8694f…9b5e38; committee v6: 9 / 8 / 9, no blocker) and what was run under it.
Paths are relative to `reports/S1S2/perf/`. "Archive" means the diagnosis seeds, reps 1–100. "Fresh" means reps
141–160 (strong S1: 141–200), fresh to both designers at the X2 rule lock. The lead had already seen tranche a.

## Owner summary (one page; it can be read on its own)

**Recommendation: keep the SMC-BVS v3.1.1 posterior, sampler and reported model. Adopt the reporting fix E. Adopt
the compute change C1 within the scope of its evidence (S2-type data), with wider deployment left to your ruling.**

- **What limits performance.** The data and the price of the size prior. A best-subset reference that is told the
  true size recovers S0 in 2,216 of 13,600 data sets; SMC-BVS reports it in 1,365. The scored comparisons provided
  little evidence of missed modes: one known better model in 13,600 fits.
- **What we tested.** One accuracy change: reporting the HPM (R1) or the list-PIP MPM (R2) in place of the MPM. The
  decision rule was frozen and hashed before either designer saw a fresh result. It required a material observed
  S2 gain, a passing Holm test, strong-S1 non-inferiority and Hamming safeguards. It was read once, on 800 fresh
  fits.
- **Result: no rule passed.** R2 gained +2.1 points of exact recovery at S2 ν = 6 (6 wins, 1 loss in 240 fits;
  interval [0, +4.2]; adjusted p = 0.092, a test that assumes sign symmetry within cells) and passed the
  prespecified harm screens. Mean Hamming rose by 0.0292 at S2 ν = 3.52 and by 0.0125 in weak S1, both within the
  +0.05 allowance. In the pre-declared words: "A gain was not shown at this power … This is not evidence of no
  effect." The +4.5 points seen earlier were on the seeds that suggested the rule, so selection could have
  inflated them. R1 is rejected for harm: Hamming rose by 0.28 at ν = 3.52, and it lost 2 of 240 strong-S1
  fits. Testing R2 on more seeds would be a new plan that counts this look.
- **Fix E: adopt.** In 526 archived fits the reported evidence was below a bound the engine itself certifies. E
  reports the larger of the two and keeps the raw values. Output only; no recovery change.
- **C1: adopt, with a stated scope.** C1 stops one calibration warning from quadrupling the particles. All six
  locked criteria and the identity check pass. It used about 31% of the baseline fit time on the fits it changes:
  0.317 on 167 fresh S2 fits and 0.36 on 8 archived S1 p = 5,000 fits. It did not trigger the harm screen (R0 W/L
  1/2 against a re-seeded baseline on 53 fits). One number to see: under the current reported model the 168
  changed fits have +0.137 Hamming errors per fit against the same-seed baseline; the locked gate, averaged over
  all 560 fits, is +0.041 against +0.05 and passes. Its accuracy was screened on S2-type data and 1 fresh S1 fit.
- **Nothing else qualifies.** No other change had a reason independent of the two suites, no tuned constant and a
  gain on both. Keep g = n and BB(1, p). Every slab we screened either trades one suite for the other or loses both.
- **Standing.** SMC-BVS is first at S2 ν = 6 in the 100-rep archive comparison, which excludes ASI (523 of 1,200;
  BAS 455), and on the interim reps 1–25 with ASI (SMC-BVS 130, BAS 113, ASI 98 of 300). On fresh strong-S1 data
  with the same seeds it ties ASI: 80 of 80 each (p = 500).
- **Your rulings.** (2) May C1 be deployed everywhere, or only on S2-type data until S1 accuracy fits exist? (3) Is
  a prior expected model size, fixed on outside grounds, an admissible input? That is the one prior change that
  gained both mode screens, and we did not run it. Ruling (1) of the plan is moot.
- **Cost and review.** 507.6 billed CPU-h in total, 34% of the 1,500 cap. Committee scores over three rounds:
  7 / 7 / 8, then 8 / 7 / 9, then 9 / 8 / 9, with no open blocker.

Theory can start from v3.1.1 unchanged, plus the two reporting fields of fix E and, where C1 is adopted, its
one-line calibration control (CHEAP in Theory's map: the calibration stays frozen before the final run).

## (a) What limits SMC-BVS on S1 and S2

These are findings from the comparisons we ran, on the archive unless stated. They are not proofs.

- **The data.** A best-subset reference that is told the true size finds S0 in 2,216 of 13,600 data sets. SMC-BVS
  reports it in 1,365 (MPM) and holds it as its best model in 1,427 (HPM) [`designer_A/out/06_*`].
- **The price of the size prior.** Under BB(1, p) and g = n, in the population approximation the break-even ν
  against the empty model is 5.2 (n = 50) or 4.6 (n = 100); at ν = 3.52 some archived data sets already beat the
  empty model. For contiguous correlated signals a proper subset of S0 outscores S0 in 200 of 200 data sets (E0,
  reps 101–105) [`designer_A/out/14_*`, `experiments/E0_subset_enum/E0_REPORT.md`].
- **Little evidence of missed modes.** The scored comparisons, which compare known supports, found one better
  model in 13,600 fits, and none in the 200 S1 fits lost to ASI [`designer_A/out/11_*`, `experiments/S1_asi_gap/REPORT.md`].
- **Where the failures are** [`designer_A/out/23_*`]. In the feasible S2 cells, 1,597 of the 1,796 failures are
  lost by 1 nat or more under our own score. Among the S2 failures with a negative mode gap, the HPM only missed
  true variables in 1,506 and only added nulls in 71. Among the 37 such failures in strong S1, the HPM added only
  nulls in 36 (35 added one, one added two) and only missed a true variable in one.
- **The one loss on our side** was the reported model. On the archive at S2 ν = 6, R1 won 72 and lost 19 against
  R0, net +53; R2 won 60 and lost 6, net +54. R2 recovered nine fits with a negative truth-minus-HPM gap. A change
  of selected support alone does not establish a missed bridge weight. In whole-suite terms R2 was +67 of 12,000 S2
  fits; on the archived interim S2 slice (reps 1–25) R2 would move SMC-BVS from 154 to 173 of 3,000, alongside BAS
  142 and ASI 127. That is a hypothetical archive comparison, distinct from the fresh decision.
- **Standing.** S2 ν = 6, archive: 523 exact of 1,200 against BAS 455 (ASI not in that comparison). With ASI, on the
  interim reps 1–25: 130 / 113 / 98 of 300 for SMC-BVS / BAS / ASI. Strong S1, archive: 759 of 800 against ASI 773;
  the 15 losses are near-ties (S0 plus one null variable), consistent with the difference between the two full
  priors. **Fresh, same seeds: SMC-BVS 80 of 80 and ASI 80 of 80, gap 0** (S1 p = 500, SNR 2–3, reps 141–160)
  [`experiments/X1/scoreboards/scoreboard_ASIfresh_*`].

## (b) Options, ranked

| Rank | Option | Gain on the archive | Fresh evidence | Cost | Theory | Risk | Verdict |
|---|---|---|---|---|---|---|---|
| 1 | **Option 0: keep v3.1.1** | 0 | it is the baseline of every fresh comparison | none | none | none | **recommended** |
| 2 | Option 1b (R2): report the list-PIP MPM | S2 ν = 6: 523 → 577 of 1,200 (+4.5 points). Whole S2: +67 of 12,000. S1: +1 of 1,600 | S2 ν = 6: 119 against 114 of 240; W/L 6/1; +2.1 points [0, +4.2]. Fails gate P1; passes the other seven | none (an engine output) | CHEAP | passed all harm screens in the sampled cells | **not adopted** (test not passed) |
| 3 | Option 1a (R1): report the HPM | S2 ν = 6: 523 → 576. S1: +3 | S2 ν = 6: 121 against 114; W/L 10/3. Hamming +0.283 at ν = 3.52. Strong S1: 0 wins, 2 losses of 240 | none | CHEAP | harm shown | **rejected** |
| — | Option 2 (C1), compute only | none in accuracy; fit time −39% (S1), −51% (S2) projected | all six criteria and the identity check pass; time ratio 0.317 (S2), 0.36 (S1 p = 5,000); harm screen not triggered (table in §c) | engine copy, one line | CHEAP | accuracy screened on S2 and 1 fresh S1 fit; MPM Hamming near its gate | **recommended, scoped; owner ruling (2)** |
| fix | E: reported evidence point and limit | 526 reported points below the list bound become 0 (all 269 raw gaps above 1 nat among them) | 47 of 800 fresh fits have a raw gap above 1 nat (43 at S2 ν = 6, 4 at ν = 3.52, none in S1) | output routine | CHEAP (reporting) | none found | **recommended** |

Fresh intervals are descriptive percentile bootstrap intervals, computed after the decision.

**Spec blocks.**

- **Option 0.** `slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: unchanged (v3.1.1) | selection rule: unchanged (v3.1.1)`
- **Option 1a (R1).** `slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: unchanged (v3.1.1) | selection rule: reported model = HPM, the highest-F visited model as the engine returns it`
- **Option 1b (R2).** `slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: unchanged (v3.1.1) | selection rule: reported model = {j : pip_list_j > 1/2}, with pip_list from exp F(S) renormalised over the engine's stored model list; the v3.1.1 MPM if the engine flags the list`
- **Option 2 (C1).** `slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: kernel, tempering grid construction and final run unchanged (v3.1.1); calibration control only: grid_unconverged is reported as a flag and no longer triggers the escalation to tier 1 | selection rule: unchanged (v3.1.1)`
- **Fix E.** `slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: unchanged (v3.1.1) | selection rule: unchanged (v3.1.1)` (reporting only: `log_Z_report = max(log_Z, log_Z_list)` and `log_Z_lower95_report = max(log_Z_lower95, log_Z_list)`; raw values and the flag kept)

**Rejected, one line each** (mode screens are local modes of the g-prior score without the unit ridge, not refits;
counts are changes in "the mode is S0", strong S1 of 800 and feasible S2 of 2,400).
- **Slab (HQ's question Q2):** Fernández–Ley–Steel g = max(n, p²) +21 and −656; g = 9n, which approximates
  Griffin's independent slab 9I, +17 and −170; hyper-g −34 and −63; hyper-g/n −23 and −38; Zellner–Siow −18 and
  −30. Reps 101–140 repeat every sign. Keep g = n [`designer_A/Q2_SLAB.md`, `designer_B/Q2_SLAB.md`].
- **BB(1, p^u), u ≠ 1; BB(1, 1):** none of these screened choices improves both suites (u = 2 loses on both);
  BB(1, 1) also breaks the theory route.
- **Bernoulli(m/p), m = 2 or 5:** gains both mode screens. But m = 2 and 5 were assessed in suites with true sizes
  5 and 10, and no external justification selected m. False positives rise 2.7 and 6.8 times in the empty-start S2
  screen on reps 101–140. Not run. This is owner ruling (3).
- **σ² prior, unit ridge, truncation cap:** score changes under 0.2 nat on representative supports; the cap never
  binds in the stored lists.
- **Other PIP thresholds:** some archived thresholds slightly improve both R0 totals (⅔ gives 777 and 524 against
  759 and 523 in strong S1 and at ν = 6), but none matches R1 or R2 on both suites, and no outside loss ratio
  selected a different threshold.
- **A new kernel (fix M):** deferred. It could change particle weights and the models visited; the comparisons gave
  no sign that it would raise exact recovery in S1.

## (c) Recommendation

**X2: no rule passed; v3.1.1 keeps its reported model.** The rule, its lock and the reader were hashed before the
read (`experiments/X2/X2_RULE_v5.md` 5234161e…, `X2_RULE_v5_LOCK.md` 6f098a60…, `x2_rule_v5_official.R` aa9ce524…).
The reader ran once, at 01:21Z, on all 800 planned fits (`X2_RESULT_v5_fresh.txt`, sha256 305757d2…).

| Fresh stratum (fits) | Exact R0 / R1 / R2 | R1 against R0 | R2 against R0 |
|---|---|---|---|
| S2 ν = 6 (240) | 114 / 121 / 119 | W/L 10/3; +2.9 points [0, +5.8]; Hamming −0.138 | W/L 6/1; +2.1 points [0, +4.2]; Hamming −0.258 |
| S2 ν = 3.52 (240) | 17 / 20 / 20 | W/L 3/0; Hamming **+0.283** (gate G2c fails) | W/L 3/0; Hamming +0.0292 |
| Strong S1, p = 500 (240) | 233 / 231 / 233 | W/L **0/2**; upper limit on the loss rate 2.6% (G1 and NI fail) | W/L 0/0; upper limit 1.24% |
| Weak S1, p = 500 (80) | 0 / 0 / 0 | Hamming −0.025 | Hamming +0.0125 |

Gate P1 (one-sided exact McNemar at S2 ν = 6, Holm over the two rules; a test under conditional sign symmetry
within cells): adjusted p = 0.0923 for both rules. R2 passed the prespecified harm screens: its Hamming rises
(+0.0292 at ν = 3.52, +0.0125 in weak S1) are within the +0.05 allowance.

The pre-declared wording (rule §6), in full:

- **R2** failed only P1. *"A gain was not shown at this power. The design detects the archived gain of R2 with
  probability 0.88 and half of it with probability 0.43 (R1: 0.76 and 0.36). This is not evidence of no effect."*
  v3.1.1 keeps R0.
- **R1** failed P1 (the same sentence applies) and three more gates. *"Rejected for harm: mean Hamming rose by
  0.28 at ν = 3.52"* (G2c). On S1 it is not shown harmless: G1 fails (0 wins, 2 losses) and NI fails (upper limit
  2.6%, margin 2%).
- *"An extension on more seeds after a failed P1 would be a new plan version with its own error control, counting
  this look."*

How to read it:
- **Fresh against archive.** R2's fresh gain at S2 ν = 6 is **+2.1 points [0, +4.2]**. The **+4.5 points is
  archive-only**: it was measured on the seeds that suggested the rule, so selection could have inflated it
  (winner's curse). The
  fresh estimate is about half of it; at half the archived effect the frozen design adopted R2 with probability 41%.
- R2's unadjusted p is 0.0625, so the Holm correction is not what failed it.
- The stratified z-test (p = 0.029 for R2) and R2's Hamming interval at ν = 6 (−0.26 [−0.44, −0.10]) are
  descriptive. They do not override P1, and pooling archive and fresh data is not a ground for adoption.
- The plan's phrase "modest and real" for option 1 applies to the archive only.

**Fix E: recommended.** The cause is an estimator property, not a bug: the evidence estimator weights what the
particles hold, and the engine's list retains models the particles do not weight. Missed mass is the plausible
explanation; it is not traced. A completed SMC fit with finite list evidence uses both projections:
`log_Z_report = max(log_Z, log_Z_list)` and `log_Z_lower95_report = max(log_Z_lower95, log_Z_list)`. Exact
enumeration keeps its exact point and projects the lower limit when the bound is finite. Without the list bound
the raw values are returned. The raw `log_Z`, the island values, the raw limit and the flag are kept.
- **Archive checks.** A replay on all 13,600 outputs: 526 points and 13,598 limits rise; all 269 raw flags stay;
  every other field identical. Two end-to-end fits: 152 paired legacy comparisons pass, after timing, memory and
  tag exclusions [`designer_B/evidence_fix/README.md`].
- **Fresh X5c replay (B, verified).** It passed on all 800 X2 fits. Both reporting fields matched the specification
  and all legacy fields at the replayed routine matched the reference in 800 of 800. The point rose in 87 fits and
  the lower limit in 799. Both outputs met the certified bound on every fit, and no limit exceeded the reported
  point. All 47 raw flags remained visible (43 at ν = 6, four at ν = 3.52). The maximum raw gap was 12.1903 nats
  [`designer_B/x5c_fresh/`].
- **Theory**, for the potential uninterrupted final run conditional on the frozen calibration: the reported point
  is never farther from Z than the raw one and is biased upward on the Z scale; exact unbiasedness (T12) holds for
  the raw value only; the lower limit keeps its coverage because the list bound never exceeds Z. The reported
  limit equals the list bound in 13,598 of 13,600 archived fits: there it is a certified bound, not a 95% Monte
  Carlo interval.

**Terminal-particle readouts on the fresh fits (B; descriptive only, no decision authority).** Each entry is a
median over fits. Whole-list quantities exist for tranches c and d; elsewhere the exported top-50 weights give
bounds only. These describe terminal occupancy and cannot change X2.

| Stratum | Fits | Top-50 u | Whole-list u | Whole-list absent mass | Particle share on the HPM |
|---|---|---|---|---|---|
| S2 ν = 6 | 240 | 0.2914 | unavailable | bounded only | 0.1802 |
| S2 ν = 3.52 | 240 | 0.1469 | 0.2859 | 0.1369 | 0.2672 |
| Strong S1 | 240 | 0.0602 | unavailable | bounded only | 0.5287 |
| Weak S1 | 80 | 0.0132 | unavailable | bounded only | 0.6647 |
| S2 low-signal guard (d) | 40 | 0.0518 | 0.1137 | 0.0631 | 0.5762 |

Still outstanding among the reported-only items of rule §10: R3 (the Ẑ-weighted MPM), TP, FP and F1 by cell and
suite, and the conditional and flagged analyses. None can change X2.

**C1: recommended, scoped to its fresh evidence.** By the locked spec, "Recommend C1": criteria 1–6 and the
identity check (X4b) all pass. Source: `experiments/X4/FINAL_X4.md`, final (04:35Z, sha256 6a0bb91f…68704). Changed
fits: 168 in tranches a–c, 25 in d. The primary set, 53 fits, conditions on X1's calibration seed, which C1 shares
and X3 replaces. Criterion 2 is an operational harm screen on these 53 fits; W, L are against the re-seeded
baseline (X3).

| Criterion (locked) | Result | Numbers |
|---|---|---|
| 1. No new failure | pass | 0 failures under C1 on the 168 changed fits |
| 2. Harm screen | did not trigger the harm screen (R0 W/L 1/2) | W/L: R0 1/2 (sign p = 0.50), R1 0/0, R2 0/0. Exact C1 / X3 / X1: 16 / 17 / 18, 18 / 18 / 18, 19 / 19 / 19 of 53 |
| 3. Hamming, C1 − X1, over 560 fits ≤ +0.05 | pass | R0 +0.041, R1 0.000, R2 +0.002. Within the 168 changed fits: **R0 +0.137**, R1 0.000, R2 +0.006 |
| 4. Raw evidence gaps | pass | matched set: X1 6, C1 7, X3 4 fits above 1 nat. C1 uses its full allowance (7 = 4 + 3). Flag rate over a–c 8.39% → 8.93% (+0.54 points; limit 2) |
| 5. Time ≤ 0.50 of baseline | pass | S2: C1/X1 = 0.317 on 167 fits (ratio of median walls, cascadelake on both sides). S1 p = 5,000 (X4d): 0.382 and 0.305 by CPU family, 0.363 pooled (table below) |
| 6. Low-signal guard | pass | total false positives (X1 / C1): 0 / 0 for R0, 2 / 2 for R1, 0 / 0 for R2. Each mean Hamming difference is zero over 40 fits |
| Identity on unchanged fits (X4b) | pass | 20 of 20 equal to the baseline record in every tested non-volatile field; the added top store is excluded |

**X4d timing, S1 p = 5,000** (8 archived changed fits, campaign seeds). The comparator is the frozen campaign
record of the same fit, on the same CPU family. The locked statistic is the ratio of median walls.

| CPU family | Fits (setting/rep): C1 wall / stored wall | Ratio of median walls |
|---|---|---|
| sapphirerapids | S1_07/4: 0.398; S1_07/5: 0.569; S1_08/12: 0.198; S1_08/13: 0.287 | **0.382** |
| cascadelake | S1_15/2: 0.317; S1_16/1: 0.381; S1_06/3: 0.173; S1_14/1: 0.379 | **0.305** |
| all 8 | | 0.363 pooled |

A different statistic, not the locked one: the median of the eight per-fit ratios is 0.348. One fit of the eight
(S1_07 rep 5, 0.569) is above 0.50. Exact recovery is the same under C1 and in the stored record in all 8 fits (5
exact, 3 not); that is descriptive only.

**Measured saving** (wall time on the changed fits, 1 CPU per fit).

| Stratum | Changed fits | Baseline (core-h) | C1 (core-h) | Saved |
|---|---|---|---|---|
| Tranche a (S2 and 1 S1) | 42 | 14.72 | 4.60 | 68.7% |
| Tranche b (S2) | 11 | 6.65 | 1.94 | 70.8% |
| Tranche c (S2) | 115 | 31.36 | 9.88 | 68.5% |
| Tranche d (S2 low signal) | 25 | 3.81 | 1.23 | 67.6% |
| X4d (S1 p = 5,000, stored baseline) | 8 | 59.27 | 18.57 | 68.7% |

**PROJECTION, not measured:** about 202 core-h over the 3,000 archived fits of these 30 S2 and S1 p = 500
settings, which hold 1,003 changed fits. S1 p = 5,000 and the other campaign settings are not projected.

- **The weak point:** under the current reported model (R0) the changed fits have 23 more Hamming errors in 168
  fits than the same-seed baseline (+0.137 per changed fit). The locked gate averages over all 560 fits (+0.041
  against +0.05) and passes. Against the re-seeded baseline, exact recovery differs by one fit (16 against 17).
  The plan declared this dilution before the result; the owner should see both numbers.
- **Scope.** Criterion 2 is an operational screen, not a non-inferiority test: C1 "did not trigger the harm screen
  (R0 W/L 1/2)". The fresh accuracy evidence is S2-type: 52 S2 fits and **1 S1 fit** in the matched set, plus the
  S2 fits of tranches c and d against the baseline on a shared seed. The S1 p = 5,000 fits give timing only.
- **Owner ruling (2):** "C1's accuracy was screened on S2-type data only. Do you authorise
  C1 for every regime, S1-type included, on the validity argument and the S1 timing alone, or only where it was
  screened, with S1 accuracy fits required before wider use?"
- Until the ruling, the recommendation covers S2-type regimes only.

**Owner ruling (1) is moot.** It asked whether an S2 gain with S1 non-inferiority meets "holds on both suites".
No rule reached that point. It stands only as a precedent for a future accuracy arm.

**No new accuracy arm; keep g = n.** Beyond option 1 no change had a reason independent of the suites, no tuned
constant and a gain on both (plan §2, §8).

## (d) Committee

| Round | Draft | Opus | Sol | Neon | Outcome |
|---|---|---|---|---|---|
| v4 | 4 | 7 | 7 | 8 | below the bar of 8 |
| v5 | 5 | 8 | 7 | 9 | two blockers from Sol, both on C1 |
| v6 | 6 | 9 | 8 | 9 | bar met, no blocker |

- **Accepted** (dispositions: `committee/v4/RESPONSE.md`): operating characteristics in place of a p-value at
  expected counts; tranche c and a fresh S1 slice as conditions for any recommendation; a written cross-suite rule
  with non-inferiority on S1; "nothing material beyond option 1" argued slot by slot; fix E's code and text made to
  match; fix M removed from the plan; C1 tested against a re-seeded baseline and scoped as a harm screen; a declared
  execution record; claims bounded.
- **Not adopted, with reasons:** a cell-stratified test as the X2 gate (its simulated size reached 0.061 at 0.05; it
  is reported beside the gate); a gate on the fresh particle readouts (removed with fix M by the lead's ruling); a
  provenance field added mid-run (no harness change while runs were in progress).

## Execution record, disclosures and costs

**Plan text superseded by the X2 read.** The plan was approved after the read, but some of its text predates it:
"R2 was the pre-declared expected outcome" (§2), "and by option 1 if X2 passes" (§4), owner ruling (1) (§7), the
archive-only gains in §1, and "nothing here recommends a change yet" (header). This memo replaces them.

**X2 disclosure.** The rule was frozen designer-blind at 23:35Z: neither designer had seen a fresh record; the lead
had seen the tranche-a scoreboard. The lead's log then held the complete P1 inputs (00:12Z) and a mechanical read
of the S1 side (00:43Z) before the reader was locked (01:08Z). The rule and its lock were hashed earlier, the
reader's verification used no fresh data: 200 of 200 synthetic decision scenarios and the archive dry run
(`experiments/X2/VERIFY_26.md`). No action followed either look. The first complete decision was the read at
01:21Z.

**X4 (C1) execution record** (`LEAD_STATE.md`, `experiments/X1/STATUS.md`, `experiments/X4/INTERIM_CSa.md`).
- Count correction, not a deviation: the changed set of tranche a has 42 fits, not the spec text's 43. Changed
  fits: a 42, b 11, c 115, d 25.
- Cost deviation: X4b's stop was 3.75 billed by the spec (the worker's guard was set at 4). The overrun was seen at
  7.3; the lead raised the stop to 12 so that the identity check would finish, and reported it. Final about 11;
  identity 20 of 20.
- Sequencing deviation: everything below was released before the interim readout (evaluated 01:18:26Z; job states
  read at 01:19:02Z). X4b, X4a on tranches a + b and X3 on a + b, the tranche-b fits included (23:54Z); X4d
  (23:54Z, not last; 4 fits on each of two CPU families, as the spec's host rule requires); X4c (00:27Z); X4a on
  tranche c (01:18:19Z, 7 s before the evaluation).
- Interim result: no failure in any arm; C1/X1 median time 0.34; C1 against the re-seeded baseline, W/L 0/2, 0/0,
  0/0 for R0, R1, R2 (one-sided sign p = 0.25, 1, 1). The stop did not fire. Compute released before the readout is
  neither added to nor dropped from the final criteria selectively.
- Slots: the throttle exceeded the specified cap of 100 by six on its first cycle after the S1 slice was
  submitted. The implementation's limit is soft; the locked spec's cap is not.

**Two totals reconciled.** The decision package billed 329.4 CPU-h when the displayed, rounded arms are summed
(67.3 + 137.5 + 103.7 + 20.9); summing CPUTimeRAW first gives 329.5228. The plan's "330" and "about 329" are this
number. The SMC fits with C1 number 1,114 (800 + 40 + 168 + 53 + 20 + 25 + 8); the plan says "about 1,115".

**Costs, billed CPU-h, against the cap of 1,500** (sacct by job id, read at 04:35:18Z; `FINAL_X4.md`).

| Item | Estimate | Billed |
|---|---|---|
| X1 a, b, c and the S1 slice (decision package) | 312 | 329.4 (67.3 + 137.5 + 103.7 + 20.9) |
| X1 d | 9 | 8.6 |
| ASI on fresh seeds (HQ) | 51 | 49.7 |
| X4a (tranches a, b, c); X3; X4b; X4c; X4d | 110; 36; 3; 8; 40 | 33.3; 35.8; 10.8; 2.5; 37.2 (X4 total 119.8) |
| **Total** | | **507.6, 34% of the cap** |

Earlier interim figures (X1 c 82.1, X1 d 7.8, ASI about 37; totals of 460.1, 495 and 497.5) came from a
time-windowed query or from runs still in progress. The by-job-id readout replaces them.

**Claims this memo does not make.** No fresh-seed ranking against BAS, SuSiE, lasso or SCAD (they have reps 1–100
only). Fresh S1 statements cover p = 500 only. The fresh ASI comparison covers 80 fits (S1 p = 500, SNR 2–3).
