# Study 1 protocol: version 3.1.1 of the sampler against the exact posterior on small problems

**Frozen on 2026-12-23, before any job of this study ran.** The date and content are fixed by the commit that adds this file. Any later change is listed in `DEVIATIONS.md` with its reason; this file is not edited.

Approved by the owner on 2026-12-23 (`Docs/HQ/HQ_DECISIONS.md`): this study only, at most 100 billed core-hours on NOTS.

Labels: **[read]** = found in code or records; **[calc]** = arithmetic; **[est]** = an estimate. "Billed core-h" counts allocated hardware threads x elapsed time, as NOTS does (two threads per physical core).

HPM = the top model. MPM = the median model, the predictors with inclusion probability (PIP) strictly above 0.5. "Exact" always means exact for the sampler's own posterior, not the true model.

---

# 1. When the software samples

**[read]** `Sampler/core/v3_preprocess.R` (`v3_budgets`) and `Sampler/core/cpp/v3_core.cpp:72-85`: the software lists all models itself when the number of models of size at most K is at most (5 H0 + 4 N0) p. Here N0 = max(2500, n, p), H0 = ceil(512 N0/2500) and K = min(p, floor(n/2)). For the sizes used here the threshold is 12,560 p **[calc]**:

| n | Retained p | K | Models | Threshold | Branch |
|---|---|---|---|---|---|
| 100 | 17 | 17 | 131,072 | 213,520 | lists all models |
| 100 | 18 | 18 | 262,144 | 226,080 | samples |
| 100 | 20 | 20 | 1,048,576 | 251,200 | samples |
| 16 | 20 | 8 | 263,950 | 251,200 | samples |

- p counts columns after constant columns are dropped. The generator stops if any column is constant.
- `v3_fit` has no option to force sampling, so we force it by design and check `branch_run == "smc"` after every fit.

---

# 2. What the study covers

| Question | Covered? |
|---|---|
| Accuracy of version 3.1.1 on the small problems specified in 3.1 | yes |
| A score formula tested by a program that shares no code with the sampler | yes, at n = 100, on all data sets |
| Decisions that are nearly tied | yes, design D3 |
| Tier 1 at small p | only as a sensitivity check, if the budget allows (3.6) |
| p > n at small size | only if the budget allows (3.6) |
| Accuracy of large runs that escalate by themselves | **no** |
| Performance at p = 1,000 | **no**: listing all models is infeasible there. The exact posterior exists; we cannot compute it |
| The model-size cap | **no** (see 3.6) |
| Repeatability of the visit rule | **no** |

In these problems the posterior puts little or no mass on models at the size limit, so the study does not test that limit. The exact mass at the limit is reported for every data set.

---

# 3. The study

## 3.1. Data law

**Common to all main cells**
- n = 100; p = 18 and 20. 5 designs x 2 values of p x 20 data sets = **200 data sets**, each fitted with 5 sampler seeds: **1,000 fits**.
- Rows of X are independent N(0, Sigma), Sigma_ij = 0.5^|i-j|, except for the near copy in D2.
- y = X beta + e, with e independent N(0, 1). There is no intercept in the generator; the software centres and scales.
- **SNR = beta' Sigma beta / sigma^2**, a population value with sigma^2 = 1. So population R^2 = SNR/(1 + SNR).
- Positions: at p = 18, a = 3, b = 7, c = 11, d = 15. At p = 20, a = 3, b = 8, c = 13, d = 18.

| Design | Coefficients (all others are 0) | SNR [calc] | Purpose |
|---|---|---|---|
| D1 strong | a, b, c, d = +h, -h, +h, -h; h = 0.7412 (p = 18), 0.7239 (p = 20) | 2 | easy reference |
| D2 split mass | a, b, c = +0.7, -0.7, +0.5; column p is a near copy of c with coefficient 0 | 1.13 (p = 18), 1.18 (p = 20) | mass shared between models |
| D3 near one half | a, b = +0.7, -0.7; c = +t, with t found by the search below | reported for each data set | MPM on a knife edge |
| D4 weak | as D1 with h = 0.2621 (p = 18), 0.2559 (p = 20) | 0.25 | weak signal |
| D5 null | none | 0 | false inclusion |

- **Near copy.** x_p = 0.95 x_c + sqrt(1 - 0.95^2) z, with z independent N(0, 1). It replaces the ordinary column p. This is a valid covariance with unit variance and correlation 0.95.
- **Does D2 split the mass?** By rough arithmetic **[calc]**, swapping c for its copy costs about 1.2 log units on average, with a spread of about 1.6. So most data sets, not all, should share mass. The exact results decide: we report how many D2 data sets give both columns a PIP of at least 0.10. No data set is replaced for failing this.
- **"Weak" does not mean "diffuse".** For every data set we report the exact HPM probability, the score gap to the second model, the number of models holding 90% of the mass, and the distance of the nearest PIP from 0.5.

**Random numbers.** R 4.5.2, `RNGkind("Mersenne-Twister", "Inversion", "Rejection")`. Data seed = 1230000000 + 100000 g + 1000 p + r, for design g = 1..5 and data set r = 1..20; r = 21..40 are reserves for D3 only. Draw order: X by rows, then z (D2 only), then e. Sampler seed = 910000000 + 10 i + s, where i is the row of the data set in the frozen list and s = 1..5. X and y are written once as binary files with hashes, and every program reads those same bytes.

**Search for D3, bounded and recorded**
1. X and e stay fixed. f(t) is the exact PIP of column c when its coefficient is t, from the C++ enumerator.
2. Bracket: t in [0, 1]. It is valid if f(0) < 0.45 and f(1) > 0.55.
3. Bisect at the midpoint: move up if f < 0.45, down if f > 0.55. **Accept the first midpoint with 0.45 <= f <= 0.55.** At most 12 midpoints.
4. Failure = invalid bracket, or 12 midpoints without acceptance. Take the next reserve, in order. If the 20 reserves run out, the cell runs with the data sets it has.
5. The independent program must confirm the final PIP of c on the final data. If the two programs disagree, 3.2 applies.
6. Every value of t and f, every failure and every reserve used is stored and reported.

The search ends before any sampler fit. D3 is left out of every statement about recovering the truth. It is an artificial population, so pooled numbers are always also shown without D3.

## 3.2. The exact answer

1. **Reference: `Archive/Scripts/Exact/oracle_p20/oracle_score.py`.** **[read]** Python, written from the method document. It imports only standard numerical libraries, and has its own preparation of the data, its own score and prior formulas and its own listing. So it tests the score as well as the search. It covers p <= 20 and lists all models up to K.
2. **Second program: `Archive/Scripts/Campaigns/2026-10-28_New_Campaign/code/lowp/enum/` (C++).** It contains the sampler's own `v3_score.h`. It is used for the D3 search and to check the listing, and never as the reference.
3. **High precision: `mp_reference` (same Python file), 80 digits**, a third formula based on the n x n covariance. For every data set: the empty model, the exact HPM and its three closest competitors.

**The two programs are compared on every data set:** same retained columns, number of models, normalised log evidence, all PIPs, best score, HPM and score gap. Tolerance 1e-8 for numbers, identity for models. The Python program counts columns from zero, so its index j is column j + 1 in R; the mapping is tested first on a data set with a known answer.

**The sampler's score is tested directly:** its score for its own HPM, and its value for the empty model, must match the reference within 1e-8.

If a check fails, no sampler result is read until the cause is found and written down.

**Ambiguous exact decisions**
- **HPM:** if the gap to another model is below 1e-6, all models within 1e-6 of the best are rescored at 80 digits. If the scores are equal to 60 digits, the documented tie rule decides: higher score, then fewer predictors, then the lexicographically smaller set (`Sampler/core/cpp/v3_util.h`, `hpm_better`).
- **MPM:** if an exact PIP is within 1e-8 of 0.5, the decision is **unresolved**. Listing a million models at 80 digits is not affordable.
- Unresolved cases are listed by name. They are left out of the main count, and the count is also given with them taken as all right and as all wrong.

## 3.3. What is reported

**Primary: exact agreement**

| Outcome | A data set counts as a disagreement if |
|---|---|
| HPM | any of its 5 assigned fits does not return exactly the exact HPM |
| MPM | any of its 5 assigned fits does not return exactly the exact MPM |

- A fit that delivers no answer counts as a disagreement here. Agreement among delivered fits is shown next to it.
- **Every disagreement is listed**: data set, seed, both models, their exact scores, the exact and sampled PIPs concerned, warnings, tier.
- **Some MPM disagreements in D3 are expected [est].** Its PIPs lie between 0.45 and 0.55, and a sampling error of about 0.002 changes the decision when the PIP is that close to 0.5. That is about 2% of D3 fits, so a few of the 40 data sets. They are still counted and shown.

**Agreement when wrong.** Agreement between HPM and MPM *within one run* is often read as a sign that the answer is right, so this table comes first after the primary results. For all fits where the sampled HPM equals the sampled MPM:

| | equals the exact HPM and the exact MPM | equals only one | equals neither |
|---|---|---|---|
| Number of fits and data sets | | | |

- The same table is given against the **true** model, separately, for D1, D2, D4 and D5.
- For comparison: how often the *exact* HPM and MPM agree with each other and miss the truth. That part belongs to the posterior, not to the sampler.
- A different question, reported separately: how often all 5 seeds agree on a wrong answer.

**Secondary**

| Quantity | Measure |
|---|---|
| PIPs | largest and mean absolute error in each fit |
| MPM errors beyond the 0.02 margin | fits where a predictor on the wrong side of 0.5 has an exact PIP more than 0.02 from 0.5 |
| HPM regret | exact score of the exact HPM minus exact score of the sampled HPM |
| Evidence | signed and absolute relative error (Zhat/Z - 1), log error, and how often `log_Z_lower95` is below the exact value |
| Mass found | exact posterior mass of the stored model list |
| Warnings | errors in flagged and unflagged fits |
| Cost | time, memory, tier, escalation |

Continuous measures are shown as median, 90%, 95% and 99% quantiles, and maximum. PIP errors of a large size stay visible even when no decision changes.

**Uncertainty**
- The **data set** is the independent unit; the 5 seeds are nested in it. Seed-level percentages are descriptive and carry no interval of their own.
- Yes/no outcomes: number of data sets out of 200, with an exact binomial interval; also by design and by p. With no event, the one-sided 95% upper limit is **1.49%** for 200 data sets, 7.2% for 40 and 13.91% for one cell of 20 **[calc]**.
- Continuous measures: average or worst over the 5 seeds first, then a bootstrap over data sets within each cell.
- These limits describe this balanced mixture of ten small cells. **They are not a guarantee for larger problems.**

## 3.4. Failures: outcome or invalid test

| Event | Treatment |
|---|---|
| `status` other than `completed`, or the fit reaches its own time or memory limit | **outcome**: not delivered. Counts against all 1,000 assigned fits. No rerun |
| Node failure, preemption, lost or damaged file | **technical**: one rerun with the same seed; both attempts logged |
| Second technical failure | reported as technically missing; primary counts also given with it taken as wrong |
| `branch_run` is not `"smc"`, wrong code hash or wrong data hash | **invalid test**: stop, find the cause. Never counted as agreement |
| Exact programs disagree | stop (3.2) |

## 3.5. Verdict, fixed before the run

The result is the estimates and intervals of 3.3. The verdict is a short label and is decided **in this order**, so only one can apply.

1. **Adverse**, if any one of these holds, whatever else is true:
   - any delivered fit has a PIP error above 0.10 or a relative evidence error above 20%. We also say whether it carried a warning;
   - the HPM is wrong in at least one fit in 2 or more data sets. This includes every run where HPM and MPM agree and neither exact answer is reached;
   - the MPM is wrong beyond the 0.02 margin in at least one fit in 2 or more data sets;
   - more than 10 of the 1,000 assigned fits are not delivered.
2. **Supportive**, if nothing in 1 holds, no delivered fit has a wrong HPM, and in every cell at least 19 of 20 data sets have all 5 fits delivered with PIP error at most 0.02 and evidence error at most 5%.
3. **Mixed**, otherwise. Reported as it is, naming the cells concerned.

If a D3 cell has fewer than 20 data sets, at most one of them may fall short. No design is dropped afterwards, and nothing is re-tuned after a sampler result is seen.

## 3.6. Optional arms

They are never mixed with the 1,000 main fits and do not enter the verdict. **They are dropped before the main sample is touched, in this order: first arm P, then arm T.**

- **Arm T, tier sensitivity: 100 fits.** One seed on each of the 100 data sets with p = 20, forced to tier 1. **[read]** Tier 1 changes three things: 4 times the particles, 4 times the limit on steps, and a new calibration and temperature grid. So this compares *tiers*; it cannot say what the number of particles does alone. `v3_calibrate` accepts `tier` but `v3_fit` does not expose it, so a small harness is needed.
- **Arm P, p > n: 100 fits.** n = 16, p = 20, K = 8; 20 data sets x 5 seeds. X as in 3.1; coefficients +h, -h, +h, -h at a, b, c, d; h = 1.6187, SNR = 10; design code g = 6 in the seed rule. Same exact programs and measures.
  - **It is a p > n check, not a test of the size cap.** With only 16 observations the posterior cannot put much mass on 8 predictors. Using formulas for uncorrelated columns, with no noise at all and 1 to 8 equal effects, size 8 gets at most about 4% of the mass **[calc]**. An earlier attempt at n = 16 also stayed far from the cap: average exact size 2.4 and 2.6 (`Archive/Docs/Records/SMC_BVS_v3_deploy/NOTS_READINESS.md`, section 4). The exact mass at sizes 7 and 8 is reported. The cap stays untested.

## 3.7. Cost

**Basis [read].** Time per fit at p = 20: 6.8 s measured, 11 s conservative; memory 174-196 MiB; output 178-588 KiB; C++ enumeration 1.95 s on 4 threads, 2.44 s at the 90th percentile (`Archive/Scripts/Campaigns/2026-10-28_New_Campaign/ops/PROD_L_SIZING_20261030.md`).

**Exact program.** No direct timing exists. An earlier job listed 7.3 million models in about 11 minutes (`Archive/Scripts/Exact/tinyp_check/`), so about 1.6 minutes for 1,048,576 models **[calc]**. The table uses 1, 2 and 4 minutes; the gate measures it.

| Billed core-h | Low | Expected | High | How |
|---|---|---|---|---|
| 1,000 main fits | 3.8 | 6.1 | 15.9 | 6.8 s; 11 s; 11 s with 10% escalating at 17 times the cost **[est]** |
| Exact reference, 200 data sets | 4.2 | 8.3 | 16.7 | 1, 2 or 4 min at p = 20, a quarter of that at p = 18 |
| C++ enumeration and D3 search | 1 | 2 | 4 | about 560 enumerations expected, 1,320 at worst |
| High precision, 1,000 models | 1.1 | 2.8 | 8.3 | 2, 5 or 15 s per model **[est]** |
| Build, checks, reruns | 1 | 2 | 5 | **[est]** |
| **Main study** | **11** | **21** | **50** | |
| Arm T, 100 fits | 1.5 | 3.7 | 9.8 | 4, 6 or 16 times a normal fit **[est]** |
| Arm P, 100 fits and exact answers | 0.5 | 1.0 | 2.4 | **[est]** |
| **Total** | **13** | **26** | **62** | |

- About 120 tasks. Memory 2 GB per task, 4 GB for the exact program **[est]**. Disk 0.3-3 GB.
- **Time: one to two days**, including the queue, the gate and the checks between waves **[est]**. Computing alone is a few hours.
- Writing and reviewing the scripts comes on top.

## 3.8. Gate, cap and stop rules

**Hard cap: 100 billed core-h, 150 tasks, 5 GB.**

**Enforced before spending.** Before each submission:

> spent + reserved for tasks queued or running + 5 for reruns + reservation of the new wave <= 100

"Spent" is allocated threads x elapsed time from the Slurm accounts. "Reserved" is allocated threads x the *time limit*, not the expected time. If the sum is above 100, the wave is not submitted. So work goes out in waves, with tight time limits taken from the gate.

**Gate.** First, one data set from each of the 10 main cells (50 fits), complete: D3 search, both exact programs, high precision. Also 2 forced tier-1 fits and 1 data set of arm P with its 5 fits. Measured: time, memory, output, number of search steps. These fits count in the results. Only technical checks are looked at, not accuracy.

**After the gate**, the total is projected from the slowest times measured:
1. projection above 90: drop arm P;
2. still above 90: drop arm T;
3. still above 90: **stop and ask the owner.** The balanced main sample is never reduced silently.

**Other stops:** an invalid test (3.4), disagreement between the exact programs, or more than 5% of tasks failing for technical reasons. A sampler error is **not** a reason to stop or to change the design.

---

# 4. Exact rules for running and counting

These rules remove remaining choices. They were fixed with the rest of the protocol.

**Slots and seeds**
- Each cell (design g, p) has slots k = 1..20. The row index is i = 40 (g - 1) + 20 [p = 20] + k for the main cells, so i = 1..200, and i = 200 + k for arm P.
- For every design except D3, slot k holds data set r = k. For D3, slots are filled in order by the data sets r = 1, 2, ..., 40 whose search succeeds.
- Arm T uses sampler seed s = 1 of the same data set, so each forced fit has a main fit with the same seed.
- The gate uses slot 1 of each cell, with all 5 seeds; arm T for slot 1 of D1 and of D3 at p = 20; arm P for slot 1.

**What is identical, and to what**
- The sampler's fields are `hpm`, `mpm`, `pip_primary`, `log_Z`, `log_Z_lower95`. Models are compared as sets of original column numbers.
- The three closest competitors, and the list used for the number of models holding 90% of the mass, come from the C++ program's list of its best 10,000 models. Above that the count is given as "more than 10,000". Scores in the final comparison come from the Python program.
- The mass found by the sampler is the exact mass of the models in its stored list `top_store`, rescored by the Python program.

**Warnings.** A fit is "flagged" if `checks_passed_final` or `checks_passed_calibration` is not TRUE, or `local_limit` is TRUE. Each check is also tabulated alone.

**The score of a model** is F = log marginal likelihood + log prior: `hpm_F` in the sampler, `score` in the Python program. For the empty model the marginal likelihoods are compared (`log_m0`). Evidence is compared on the same full scale as `log_Z`.

**Intervals.** Yes/no outcomes: two-sided 95% Clopper-Pearson, plus the one-sided 95% upper limit. Continuous measures: 2,000 bootstrap resamples of data sets within cells, percentile 95% intervals, seed 20261223.

**Arm T.** The files of the sampler are not changed. After loading, the default of the argument `tier` in `v3_calibrate` is set to 1 in memory. Each such fit must record tier 1 in its frozen settings.

**Failures**
- Each fit runs in its own process, and results are written fit by fit.
- If Slurm's time limit stops a task, the fits that had not used their own limit (1 h, 2 GB) are *technical* failures and get the one rerun. A fit that reached its own limit is an *outcome*.
- A process killed for memory by a task limit above 2 GB is an outcome of the fit; the memory used is reported.

**Verdict in special cases**
- A fit that is technically missing after its rerun is not used against the sampler in the adverse rules, but its data set does not count as fully delivered in the supportive rule.
- An unresolved exact MPM is not used in the adverse rule on the MPM.
- Verdicts are given only when all main fits have been assigned and run. Before that the scripts return "incomplete".

**Projection after the gate.** For each part: number of units left x slowest elapsed time per unit of that kind x allocated threads, plus what was spent, plus 5 for reruns. If a process was held up by the machine (elapsed time more than 3 times its processor time), it is named and the projection is given with and without it.

# 5. Computing rules

- NOTS only. On other machines only builds and tiny tests on made-up data, outside the study's seeds.
- BQTF has priority. At most 50 tasks of this study at once, within the account limit of 600.
- The sampler is tag `method-v3.1.1-listpip`, unmodified: core tree `61b0a5822019b2737fe415ff15625e410f3227b2`. Its files are checked by hash in every job. So are the data, the exact programs and the study's scripts.
- No simulated data file and no fit file enters the repository. Summary tables do.
- After the gate, the work stops until the start of the main waves is approved.
