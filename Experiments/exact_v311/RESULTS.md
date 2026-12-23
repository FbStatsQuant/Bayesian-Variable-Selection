# Results: version 3.1.1 against the exact posterior on small problems

Run on 2026-12-23. The plan is `PROTOCOL.md`, the two later changes are in `DEVIATIONS.md`, and all tables are in `tables/` (`TABLES.md` shows them together).

## Verdict, as the script prints it

> VERDICT: supportive
> - all rules of the supportive verdict hold

On these 200 small data sets the sampler gave the exact top model (HPM) in all 1,000 fits and the exact median model (MPM) in 999.

## Exact agreement

A data set counts as a disagreement if any of its 5 fits misses the exact answer. The interval is a two-sided 95% Clopper-Pearson interval.

| Outcome | Data sets | Disagreements | 95% interval | One-sided 95% upper limit |
|---|---|---|---|---|
| HPM, all | 200 | 0 | 0 to 1.83% | 1.49% |
| HPM, without D3 | 160 | 0 | 0 to 2.28% | 1.85% |
| MPM, all | 200 | 1 (0.5%) | 0.01% to 2.75% | 2.35% |
| MPM, without D3 | 160 | 0 | 0 to 2.28% | 1.85% |

**The one disagreement**

| Data set | Seed | Outcome | Sampled | Exact | Exact PIP of column 11 | Sampled PIP | Warning | Tier |
|---|---|---|---|---|---|---|---|---|
| `g3_p18_k09` (D3, p = 18) | s = 1 (910000891) | MPM | {3, 7} | {3, 7, 11} | 0.5009 | 0.4997 | none | 0 |

D3 was built to put a PIP close to one half. Here it lies 0.0009 above it, and a sampling error of 0.0012 changed the decision. The other four seeds gave the exact MPM.

## Agreement when wrong

Fits whose HPM equals their MPM, against the exact answers:

| | Fits | Equal to both exact answers | Equal to one | Equal to neither |
|---|---|---|---|---|
| All | 909 (182 data sets) | 909 | 0 | 0 |
| Without D3 | 775 (155 data sets) | 775 | 0 | 0 |

No data set had all 5 seeds on the same wrong answer.

**Agreement is not evidence for the true model.** Against the model that made the data (D3 is left out, by the protocol):

| Design | Fits with HPM = MPM | They miss the true model | Data sets | Exact HPM and MPM agree and miss it |
|---|---|---|---|---|
| D1 strong | 195 | 10 | 2 of 39 | 2 |
| D2 split mass | 200 | 60 | 12 of 40 | 12 |
| D4 weak | 180 | 180 | 36 of 36 | 36 |
| D5 null | 200 | 5 | 1 of 40 | 1 |

The last two columns are equal: in these cases the exact posterior itself points to another model. This is a property of the data and the prior, not an error of the sampler.

## Size of the errors

| Measure, 1,000 main fits | Median | 95% | 99% | Largest |
|---|---|---|---|---|
| Largest PIP error in a fit | 0.0004 | 0.0035 | 0.0061 | 0.0096 |
| Relative evidence error, absolute | 0.29% | 1.51% | 2.17% | 2.95% |
| Score lost by the sampled HPM | 0 | 0 | 0 | 0 |

- The limits of the supportive verdict are 0.02 for the PIP error and 5% for the evidence error. No fit reached them.
- `log_Z_lower95` was below the exact value in all 1,000 fits. As a 95% lower limit it is cautious here.

## Failures and warnings

- 1,000 of 1,000 main fits were delivered. None was undelivered, technically missing or run a second time.
- **No warning fired in any fit**, and no fit moved to a higher tier. So the study says nothing about whether the warnings catch errors. The one wrong MPM carried no warning.

How fits are counted:
- An R error inside the sampler, a crash of it, or a kill for memory counts as "not delivered", never as a technical failure. None happened.
- The adverse rules on a wrong HPM or a wrong MPM use delivered fits only. Fits not delivered have their own rule: more than 10 of the 1,000.

## Optional arms (not part of the verdict)

**Arm T, tier 1 forced, p = 20, 100 fits.** No wrong HPM or MPM, as in the main fits with the same seeds. The median of the largest PIP error was 0.0002 instead of 0.0004, and the maximum 0.0021 instead of 0.0096. The largest evidence error was 1.2% instead of 1.9%. This compares tiers, not numbers of particles alone.

**Arm P, more predictors than observations (n = 16, p = 20), 20 data sets, 100 fits.** No wrong HPM or MPM. With 20 data sets the one-sided 95% upper limit is 13.9%. Errors were larger than in the main study: PIP error at most 0.0154; evidence error at most 8.6%, and above 5% in 2 fits, without a warning. The exact posterior put at most 2.0% of its mass on models of size 8, so the size cap stays untested.

## The exact answers

- Two programs listed every model for all 220 data sets. The reference (Python) shares no code with the sampler. The second (C++) contains the sampler's scoring code and only checks the listing. They agreed on every HPM and MPM, and on all numbers within 7.2e-10 (tolerance 1e-8).
- The sampler's own scores matched the reference within 3.0e-13.
- No exact HPM needed the 80-digit tie rule, and no exact MPM was unresolved.
- D3: all 40 searches succeeded on the first candidates, in at most 7 steps, so no cell is short and deviation 2 had no effect.
- D2: 30 of the 40 data sets give both twin columns a PIP of at least 0.10.

## Limits

- This is one balanced mixture of ten small cells with 18 or 20 predictors. It is not a guarantee for larger problems, where the sampler sees a much smaller part of the model space.
- "No disagreement in 200 data sets" is compatible with a true rate of up to 1.49%. For a single cell of 20 the limit is 13.9%.
- The intervals treat the data sets as the independent unit. The 5 seeds of a data set are not independent evidence.

## Cost and versions

- 20.1 billed core-hours of the cap of 100, 81 of 150 tasks, 0.23 GB. No task failed.
- Sampler: tag `method-v3.1.1-listpip`, unmodified. The gate ran with the scripts of commit `46b4d5cd3`, everything after it with `3ad3ac388`. All scripts that make data, exact answers, fits or scores are identical in both.
- The headline counts and largest errors were computed a second time from the raw files, with separate code, and agree.
- Data and fits are not in the repository. `tables/datasets.csv` has one row for each data set.

## Added after the results were read

These three facts were not part of the plan. They come from the saved records, without new runs, and change neither the verdict nor any table above. They say how hard the test was.

**1. The sampler computed many scores compared with the number of models.** `code/count_scores.R` writes `tables/scores_computed.csv`. Shares are of all allowed models: 2^18 = 262,144, 2^20 = 1,048,576, and 263,950 in arm P (at most 8 predictors).

| Fits | Count | Median | 95% | Largest | Median share | 95% share | Largest share |
|---|---|---|---|---|---|---|---|
| Main, p = 18 (500) | final run | 16,593 | 75,283 | 221,640 | 6.3% | 28.7% | **84.6%** |
| | whole fit | 26,471 | 103,122 | 338,918 | 10.1% | 39.3% | **129.3%** |
| Main, p = 20 (500) | final run | 26,748 | 171,316 | 337,353 | 2.6% | 16.3% | **32.2%** |
| | whole fit | 39,057 | 230,743 | 433,493 | 3.7% | 22.0% | **41.3%** |
| Arm T, p = 20 (100) | final run | 94,054 | 558,676 | 1,237,940 | 9.0% | 53.3% | **118.1%** |
| | whole fit | 122,287 | 710,070 | 1,545,725 | 11.7% | 67.7% | **147.4%** |
| Arm P, p = 20 (100) | final run | 448,946 | 809,325 | 865,646 | 170% | 307% | **328%** |
| | whole fit | 574,935 | 1,017,535 | 1,215,855 | 218% | 386% | **461%** |

- *Final run* is the sum of `score_counts$fresh` in `fit.rds`. It leaves out the calibration. *Whole fit* is the sum of `chol`, `chol_refactor` and `qr` in `numerical_routes`: every score computed from start to end.
- Both counts leave out scores read from the cache, but they **include repeats**. The cache is emptied when it holds 500p models, and a model met again is then computed again. The whole fit also repeats some models because calibration and the final run have separate caches. So each share is an upper bound on the share of distinct models. The number of distinct models was not saved.
- In 5 main fits with p = 18, in 3 fits of arm T and in 95 of arm P, the whole fit computed more scores than there are models. Listing every model would have needed fewer scores there. This study checks that the answers are right; it does not show that the sampler saves work on problems this small.

**2. In 61 of the 200 main data sets the answer was easy.** Both exact models are the empty model in 39 data sets of D5 (null) and 22 of D4 (weak). Every fit scores the empty model at the start, so finding this HPM needs no search. That is 305 of the 1,000 fits.

**3. "909 of 909" is weak evidence for agreement as a check.** The exact HPM and MPM differ in only 18 of the 200 data sets (13 of D3, 4 of D4, 1 of D1). The sampled HPM was never wrong, so a fit with HPM = MPM could have been wrong only in those 18. In their 90 fits the sampled HPM and MPM never agreed.

Also, the two fits of arm P with an evidence error above 5% are two seeds (s = 2 and 3) of one data set, `g6_p20_k14`. They are not two independent cases. Both estimates were too low, by 8.6% and 8.1%.
