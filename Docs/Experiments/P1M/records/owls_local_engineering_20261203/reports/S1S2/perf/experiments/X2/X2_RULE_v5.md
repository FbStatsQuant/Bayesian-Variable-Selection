# X2 decision rule, draft 5 (frozen)

Designer A, 2026-11-27. This file is the complete decision rule for X2: option 1 (R1 or R2) against option 0 (R0).
It replaces JOINT_PLAN draft 4 §3 X2. After the lead records its sha256, nothing in §§1–6 changes.

**Blind.** Written before I opened any `perf_runs/X1` record or any fresh-seed scoreboard. Inputs: the archived
per-fit rule table (reps 1–100, `designer_A/out/15_rules_per_fit.tsv`), the three committee reviews of draft 4, and
`committee/v4/REQUIRED_v5.md`. The simulation is `designer_A/scripts/22_x2_oc.R`, output `designer_A/out/22_x2_oc.txt`.

## 1. Fits

| Stratum | Settings | Reps | Fits | Source |
|---|---|---|---|---|
| S2 ν = 6 (primary) | S2_010, 020, …, 120 (12 cells) | 141–160 | 240 | X1 a, b |
| S2 ν = 3.52 (guard) | S2_009, 019, …, 119 (12 cells) | 141–160 | 240 | X1 c |
| Strong S1 (guard) | S1_03, 04, 11, 12 (p = 500, SNR 2 and 3) | 141–200 | 240 | X1 a (80) + S1 slice (160) |
| Weak S1 (Hamming guard) | S1_01, 02, 09, 10 (p = 500, SNR 0.5 and 1) | 141–160 | 80 | S1 slice |

- The S1 slice is new: 240 fits, about 9 core-h, 18 billed CPU-h. It needs HQ approval. It runs with the X1 harness,
  the same engine copy and the same seed rule. Reps 161–200 must be untouched; the lead confirms this before launch.
- Tranche d (S2_006, S2_056) is not part of X2.
- The decision package is all four strata. A smaller package cannot recommend a rule (§4).

## 2. Definitions

- R0 = `selected` (particle MPM). R1 = `extra$hpm`. R2 = `extra$mpm_list`.
- **Missing `mpm_list`.** The engine returns NA when it flags the list. Then R2 reports R0's model for that fit, as a
  deployed option 1b would. The fit is a tie on every measure. The number of such fits is reported by stratum.
- **Terminal failure.** The fit counts as an empty selection for all three rules.
- **Missing record.** A stratum is read only when every planned fit has a record or a terminal failure.
- Exact = the reported model equals S0. Hamming = missed true variables + false positives.
- For a rule against R0 in a stratum: W = fits where the rule is exact and R0 is not; L = the reverse.
  Gain = equal-weight average over the cells of (W_c − L_c)/n_c. With 20 fits per cell this is (W − L)/240.
- dHam = mean over the stratum's fits of Hamming(rule) − Hamming(R0).

## 3. Gates

**S2 side: a material gain, and no harm.**

| Gate | Stratum | Condition |
|---|---|---|
| P1 | S2 ν = 6 | One-sided exact McNemar test on pooled W, L (binomial upper tail at W with W + L trials; p = 1 if W + L = 0). Holm over the two rules, family level 0.05. |
| P2 | S2 ν = 6 | Gain ≥ 0.02. |
| G2a | S2 ν = 6 | dHam ≤ +0.05. |
| G2c | S2 ν = 3.52 | dHam ≤ +0.05. |

**S1 side: demonstrated non-inferiority.**

| Gate | Stratum | Condition |
|---|---|---|
| G1 | Strong S1 | W ≥ L (the rule's exact count is not below R0's). |
| NI | Strong S1 | One-sided 95% Clopper–Pearson upper limit on the loss rate L/n is below 0.02: `qbeta(0.95, L + 1, n − L) < 0.02`. With n = 240 this means L ≤ 1. |
| G2b | Strong S1 | dHam ≤ +0.05. |
| G2d | Weak S1 | dHam ≤ +0.05. |

- NI ignores wins, so it is conservative for the net loss. With 80 strong-S1 fits it cannot pass: zero losses give an
  upper limit of 3.7%. This is why the slice is needed.
- G1 and the G2 gates are point checks, not tests. G1 is strict on purpose: a rule whose fresh S1 count is below
  R0's is not adopted, whatever the bound says.

## 4. Decision

**What "holds on BOTH suites on fresh seeds" means here:** a material gain on S2 (P1, P2) with no Hamming harm
(G2a, G2c), plus demonstrated non-inferiority on S1 (G1, NI, G2b, G2d). It does not mean a material gain on S1.
R0 already recovers 759 of 800 archived strong-S1 fits, and no rule gains more than 3 there. Whether this reading
meets owner condition 4 is the owner's call; the memo says so in these words.

- A rule **passes** if all eight gates hold.
- No rule passes: keep v3.1.1 (option 0).
- One rule passes: recommend it.
- Both pass: tie-break on Hamming in both suites. D_S2 = mean of Hamming(R2) − Hamming(R1) over the 480 S2 fits
  (ν = 6 and ν = 3.52). D_S1 = the same over the 320 S1 fits. Recommend R2 if it is lower by more than 0.05 in one
  suite and not higher by more than 0.05 in the other: (D_S2 < −0.05 and D_S1 ≤ +0.05) or (D_S1 < −0.05 and
  D_S2 ≤ +0.05). Otherwise recommend R1, the posterior mode among stored models, which needs no list-coverage statement.
- **Incomplete packages.**
  - No tranche c: no recommendation. G2c is untested, and R1 is expected to fail it (archived dHam +0.156).
  - No S1 slice: no recommendation. The result is "S2 side passed (or failed); S1 side not demonstrated".
- **Expected outcome: R2.** R1 is expected to fail G2c.
- Fixed sample. No interim look changes the design. No threshold changes after the freeze.

## 5. Thresholds

The numbers 0.02, 0.05 and 0.05 (test level) are thresholds of this test. They are not method constants: no fit,
PIP or reported model depends on them. They were chosen **after** the diagnosis effects were known (archived gains
at S2 ν = 6: +4.4 and +4.5 points; strong S1: +0.4 and +0.1 points; dHam at ν = 3.52: +0.156 and −0.070).

| Threshold | Used in | Meaning | Reason, independent of which rule wins |
|---|---|---|---|
| 0.02 exact recovery | P2 (S2 gain), NI (S1 loss) | one fit in 50 | The same zone for a gain and for a loss. In a full campaign stratum (1,200 fits) the standard error of a paired difference is about 0.8 points, so 2 points is about 2.5 standard errors; much smaller effects cannot be confirmed even there. `designer_A/MATERIAL.md` §2 uses the same zone. |
| 0.05 Hamming | G2a–G2d, tie-break | one variable in 20 fits | The smallest non-zero change a 20-fit cell can show. |

Neither threshold separates R1 from R2 on the archive. Any gain threshold up to 0.044 passes both rules. Any Hamming
margin from 0 to +0.15 fails R1 and passes R2 at ν = 3.52.

## 6. Pre-declared wording

| Outcome | The memo says |
|---|---|
| A rule passes | "On fresh seeds, R_k raised exact recovery at S2 ν = 6 by x points and did not lower it on S1 with p = 500 (L losses in 240; 95% upper limit y%)." It adds the winner's-curse note of §7. S1 claims are bound to p = 500. |
| S2 side fails on P1 or P2 | "A gain was not shown at this power. The design detects the archived gain of R2 with probability 0.88 and half of it with probability 0.43 (R1: 0.76 and 0.36). This is not evidence of no effect." v3.1.1 keeps R0. |
| S2 side fails on G2a or G2c | "Rejected for harm: mean Hamming rose by x at ν = …" |
| S2 side passes, S1 side fails | "Not adopted: it helps S2 and is not shown harmless on S1." The failed gate is named. |
| Incomplete package | No recommendation; the missing stratum is named. |

An extension on more seeds after a failed P1 would be a new plan version with its own error control, counting this look.

## 7. Operating characteristics

20,000 draws. Each draw resamples the archived fits within cell at the design's cell sizes. "Half" keeps each fit's
difference from R0 with probability ½. "Null" gives each difference a random sign. Monte-Carlo error is about ±0.3 points.

**Decision probabilities (%).**

| Gates | Package | Scenario | R2 | R1 | R0 kept (no rule passes) |
|---|---|---|---|---|---|
| Draft 4 | minimum (a + b) | archived | 83.5 | 5.7 | 10.8 |
| Draft 4 | recommended (a + b + c) | archived | 86.7 | 0.1 | 13.2 |
| Draft 5 | a + b + c + S1 slice | archived | 86.7 | 0.1 | 13.2 |
| Draft 5 | a + b + c + S1 slice | half | 40.7 | 3.2 | 56.0 |
| Draft 5 | a + b + c + S1 slice | null | 1.0 | 0.6 | 98.4 |
| Draft 5 | a + b + c, no slice | any | 0 | 0 | 100 (S1 not demonstrated) |
| Draft 5 | a + b, no tranche c | any | 0 | 0 | 100 (G2c untested) |

The draft-4 rows reproduce the reviewers: Neon 82.5 / 6.0 / 11.5 and 85.7 / 0.1 / 14.1; Sol 86 and 14.

**Pass probability by gate (%), R1 / R2.**

| Gate | Archived | Half | Null |
|---|---|---|---|
| P1 (Holm) | 75.7 / 88.2 | 35.5 / 43.4 | 1.7 / 1.6 |
| P2 | 93.5 / 97.1 | 60.3 / 62.6 | 14.7 / 10.8 |
| G2a | 99.8 / 100 | 99.2 / 100 | 67.8 / 67.9 |
| G2c | 8.6 / 98.4 | 31.3 / 99.1 | 74.9 / 79.5 |
| G1 (240 fits) | 87.9 / 100 | 88.2 / 100 | 63.6 / 100 |
| NI (240 fits) | 87.7 / 100 | 96.4 / 100 | 66.0 / 100 |
| G2d | 87.7 / 100 | 96.1 / 100 | 90.6 / 100 |
| S2 side | 6.6 / 86.7 | 11.2 / 43.0 | 1.3 / 1.3 |
| S1 side | 72.1 / 100 | 84.0 / 100 | 49.9 / 100 |
| All gates | 4.9 / 86.7 | 9.5 / 43.0 | 0.6 / 1.3 |

- P1 reproduces Opus (0.75 and 0.89), Sol (75% and 88%) and Neon (75.4% and 87.2%).
- The archive holds no R2 loss in the eight S1 p = 500 cells, so resampling gives R2 a 100% pass on the S1 side.
  That is an archive fact, not a guarantee. The table below gives the S1 side for a rule that truly loses.

**S1 side against a true loss (exact, n = 240, win rate 0 / 0.5%).**

| True loss rate on strong S1 | P(NI passes) | P(G1 and NI pass) |
|---|---|---|
| 0.25% | 0.88 | 0.55 / 0.78 |
| 0.5% | 0.66 | 0.30 / 0.55 |
| 1% | 0.31 | 0.09 / 0.24 |
| 2% (the margin) | 0.046 | 0.008 / 0.035 |

**Winner's curse.** The gain reported after a pass is biased upwards. Mean estimated gain of R2 given a pass:
0.048 when the truth is 0.045 (archived effect, +7%); 0.032 when the truth is 0.022 (half, +40%); 0.037 when the
truth is 0. The archived effect is itself a diagnosis-seed estimate and may shrink. The memo reports the fresh
estimate with its interval and this note, and it does not quote the archived gain as confirmed.

## 8. Why the pooled exact test is kept (Sol, change 2)

The committee asked for a test stratified by cell, or a justification of the pooled test when cell effects differ
(archived R1: 20 wins and 0 losses in S2_080; 1 and 4 in S2_030). I keep the pooled exact test and report the
stratified one beside it.

- **Argument.** With equal cell sizes, "the equal-weight average gain is zero" means E[W − L] = 0. The fits are
  independent. Var(W − L) = Σ_i [(a_i + b_i) − (a_i − b_i)²] ≤ E[W + L], where a_i and b_i are fit i's win and loss
  probabilities. The McNemar test scales W − L by W + L. So different cell effects make it conservative, not liberal.
- **Size by simulation** (one rule, 12 cells × 20 fits, average gain zero, 20,000 draws):

| Null | Pooled exact, at 0.05 / 0.025 | Stratified z, at 0.05 / 0.025 |
|---|---|---|
| Same in all cells, win = loss = 3.8% | 0.032 / 0.015 | 0.051 / 0.025 |
| Same in all cells, win = loss = 1% | 0.012 / 0.004 | 0.057 / 0.024 |
| 6 cells win 7.6%, 6 cells lose 7.6% | 0.026 / 0.011 | 0.052 / 0.025 |
| 2 cells +25 points, 10 cells −5 points | 0.024 / 0.009 | 0.061 / 0.034 |
| 1 cell −30 points, 11 cells +2.7 points | 0.018 / 0.008 | 0.043 / 0.018 |
| 2 cells win = loss = 20%, 10 cells none | 0.030 / 0.014 | 0.050 / 0.028 |

- The stratified z-test (statistic: cell-average gain; variance: Σ_c s_c²/n_c over 12², with s_c² the within-cell
  variance of the paired differences) has more power (R2: 93.8% against 88.2%). Its size reaches 0.061 at 0.05 and
  0.034 at 0.025 with about 20 discordant fits and skewed cell effects. I do not use it as the gate.
- In the simulations the pooled test never passed without the stratified test passing (identical counts in the
  size table), so requiring both would change nothing.
- Cost of this choice: about 6 points of power for R2 at the archived effect, and 23 points at half of it.

## 9. Frozen details

- P1 is read as Holm-adjusted p ≤ 0.05. P2, the G2 gates and the tie-break use the stated inequalities exactly.
- The tie-break excludes tranche d.
- The bootstrap interval is the 95% percentile interval: 10,000 resamples within cell, RNG seed 20261127. It is
  descriptive and enters no gate.
- If a stratum has fewer fits than planned because of missing records, the rule waits (§2).

## 10. Reported, no decision

Exact, Hamming, F1, TP and FP by cell and by suite, with the bootstrap interval; the stratified z p-value; W and L
by cell; the number of fits with a missing `mpm_list`; the evidence flag rate and each rule inside flagged fits; R3;
exact recovery given Theory's predictor min t² > 2 × price; the strong-S1 fits where the MPM is S0 plus one variable.
