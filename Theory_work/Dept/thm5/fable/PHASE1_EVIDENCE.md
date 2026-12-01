# Theorem 5: does the assumption hold in our data? (2026-12-01)

28 stored fits: 17 successes (reported median model = true model; the best-scoring model is also the true model in all
17) and 11 failures. All numbers below are read from the stored records; details and sources are in `EVIDENCE.md`.

**What the theorem needs.** (1) *A condition on the posterior:* on the models "truth plus a few extra predictors",
each predictor's conditional inclusion probability varies little, and almost all posterior mass is on those models.
(2) *A condition on the run:* when the probabilities are recorded, almost all particles are on those models.

**Short answer.** Neither condition is stored for any fit, so neither is verified yet. The stored numbers are
compatible with both in most successes, and they show how much room a check would have.

| group | fits | success | posterior mass of the true model (upper bound) | smallest true / largest null inclusion probability | distance from 1/2 | agreement between islands | share of the stored model list on models that contain every true predictor |
|---|---|---|---|---|---|---|---|
| p = 1,000,000, shuffled columns | 3 | 3 of 3 | 0.29 to 0.46 | 0.997 to 1.000 / 0.03 to 0.22 | 0.28 to 0.47 | within 0.001 to 0.008 | at least 0.974 |
| p = 1,000,000, original column order | 1 | 1 of 1 | 0.34 | 1.000 / 0.22 | 0.28 | within 0.008 | 1.000 |
| p = 1,000,000, weakest signal | 1 | 0 of 1 | 5·10⁻²¹ | 10⁻⁷ / 0.006 | wrong side: 9 true predictors missed | within 0.12 | below 10⁻⁷ |
| first design (p = 500 and 5,000), successes | 6 | 6 | 0.27 to 0.62 | 0.976 to 1.000 / 0.02 to 0.30 | 0.20 to 0.48 | not stored | at least 0.966 |
| first design, failures | 4 | 0 | 4·10⁻¹⁵ to 2·10⁻⁹ | at most 4·10⁻⁴ / at most 0.05 | wrong side: 7 to 9 missed | not stored | below 0.001 |
| second design (p = 1,000), successes | 4 | 4 | 0.13 to 0.44 | 0.564 to 1.000 / 0.07 to 0.15 | 0.064, 0.35, 0.43, 0.44 | not stored | 0.58, 0.97, 0.997, 1.000 |
| second design, failures | 6 | 0 | 5·10⁻¹⁶ to 0.06 | five fits miss 4 to 10 true predictors; one keeps all and adds one null (0.65) | wrong side | not stored | below 0.16 in five; 1.000 in the one that adds a null |
| other large fits (p = 5,000 and 100,000; data also fitted above or in two column orders) | 3 | 3 of 3 | 0.27 to 0.48 | 1.000 / 0.03 to 0.30 | 0.20 to 0.47 | within 0.001 to 0.004 | at least 0.9999 |

How to read it.
- **The true model's posterior mass is far from one** (at most 0.62; below 0.5 in 12 of the 17 successes). The
  rest of the mass is on "truth plus extras". So the theorem's finite-sample parts must work through those models; the limit statement,
  which needs the true model's mass near one, does not describe these fits.
- **Distance from 1/2** is the room available: a check has to show that the reported probabilities are within this
  distance of the exact ones. It is 0.199 or more in 16 of 17 successes.
- **One success is fragile:** in the second design (100 observations, uncorrelated predictors, replicate 1) a true
  predictor has probability 0.564, and at most 59% of the stored list weight is on models containing every true
  predictor. The condition on the posterior probably fails there, although the fit succeeds.
- **All 11 failures are failures of the posterior, not of the sampler:** in each, the sampler found a model that
  scores higher than the true model. They are outside the theorem's claim.
- **Island agreement** (stored only for the large fits): independent islands give the same probabilities within
  0.0084 in every success, and differ by 0.12 in the one large failure.
- Limits: the stored list is a list of scored models, not the whole posterior; "upper bound" assumes exact scores.

**Still pending from Engineering.**
- *For the condition on the posterior (no new run):* scores of the models around the truth: each strong null
  predictor alone and in pairs, and each true predictor's removal. This can show a violation (two nulls that hold
  each other in the model) or give plausible values. It cannot yet prove the condition, because it covers the
  200 strongest nulls only and gives no bound on the posterior mass outside "truth plus a few extras".
- *For the condition on the run (one logged re-run per fit):* for each particle, whether it holds every true
  predictor and how many extras, at the end of the tempering path and after each warm-up round; and whether it was at
  the true model at any time before recording starts. Two things are not yet requested and are needed: the same
  information *inside* the recording rounds, and for all islands, not only the first.
