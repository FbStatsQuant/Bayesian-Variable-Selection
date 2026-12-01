# Theorem 5, phase 1: statement, assumptions, proof plan (for the owner's approval)

Date 2026-12-01. Full statement: `STATEMENT.tex`. Full plan: `PROOF_PLAN.md`. The method and the prior are unchanged.

## What we learned first

- **The start law does not explain recovery.** The sampler finds the true model even when the start law gives it
  probability 1e−18, and that probability changes with the column order while the posterior does not.
- **Where recovery happens.** Each particle gets a full sweep over all predictors in every round, at every temperature.
  The final rounds at full temperature then record each predictor's conditional inclusion probability. The reported
  inclusion probabilities are averages of these records.
- **No condition on the design and posterior alone can guarantee that the particles find the true model, whatever the
  bridge does.** We have three counterexamples. Each satisfies every assumption of Theorem 2.
  1. With independent Gaussian predictors and p = n^α (α > 1), some set of about n/log n null predictors jointly fits
     the noise. Single-variable moves cannot leave its neighbourhood in any realistic number of rounds.
  2. Two correlated null predictors can fit opposite extremes of the noise. Together they hold a particle at
     "truth plus these two" through the whole final phase.
  3. "Every conditional inclusion probability points the right way from every model" fails.
  Our own data show the same thing. In the SNR 1.5 million-column fit, local search from the start mode stops at a
  genuine local maximum 15 log units below the truth, yet the fit recovered the truth.
- **Finding the truth and reporting it correctly are separate.** Finding the true model is a property of the run; we
  measure it. Once the particles are near the truth, reporting correctly is a property of the posterior; that is
  where the assumption goes.

## (a) The statement

**Theorem 5 (the sampler's output inherits the selection consistency of Theorem 2).**

1. **Finite data, any run.** Take a neighbourhood W of the true model, e.g. the truth plus at most a few other
   predictors. Suppose that throughout W each predictor's conditional inclusion probability stays within a band of
   width ω_j. Let τ be the posterior mass outside W. If at most a share β_j of the states at which the sampler recorded
   predictor j lie outside W, then its reported inclusion probability is within ω_j + (1 − ω_j)·max(β_j, τ) of the exact
   one. If this is below the exact median model's margin at the truth, the reported median model is the true model.
   No probability argument is involved, and the posterior mass of the true model does not need to be large.
2. **Finite data, from the end of the tempering path.** Suppose a share b of particles ends the tempering path outside
   "truth plus at most r others". Then, with probability at least 1 − 2p·e^{−2Mt²} over the final rounds (M = number of
   particles), every reported inclusion probability is within b + (1 − b)u + t of the exact one. Here u is computed
   from the band widths and the posterior mass outside W, as in part 1.
3. **Large samples.** Under the assumptions of Theorem 2(b), suppose the share of particles that never visit the true
   model during burn-in tends to 0. Then the reported inclusion probabilities converge uniformly to the truth
   indicators, and the reported median and highest-probability models both equal the true model with probability
   tending to one. This holds for every start law, column order, tempering grid and number of particles and islands.

## (b) The assumptions, why they are justified, and the evidence

| assumption | type | why it is justified | evidence in our data |
|---|---|---|---|
| Theorem 2's assumptions | design and model | already locked | as for Theorem 2 |
| **Narrow band of conditional inclusion probabilities near the truth** (parts 1–2) | posterior only; unchanged by relabelling the columns | necessary in substance: the two-null example shows that without it a particle can sit near the truth with wrong records. It is checkable by a static scan of the posterior near the truth, with no sampler run. At our scale it is attainable: a constructed example at n = 500, p = 10⁶ with posterior mass 0.27 on the truth gives an error below 4e−5 | see `fable/PHASE1_EVIDENCE.md`; the static scan is requested from Engineering |
| **Particles reach the truth** (occupancy, or visits in the large-sample part) | property of the run, measured | cannot be replaced by a design condition (the three counterexamples). It does not depend on the start law or the column order. The logged re-run measures it directly | indirect so far (next paragraph); direct measurement requested |

**Honest status.** Neither condition is recorded in any stored fit, so neither is verified yet; the requested static
scan and logged re-run are what will verify them. The stored numbers are compatible with both in 16 of the 17 successes.
One success (second design, 100 observations, replicate 1: a true predictor at 0.564, margin 0.064) probably does not
meet the band condition; the theorem would not certify that fit. All 11 failures are posterior failures, outside the
theorem's claim. The large-sample part needs the truth's posterior mass near one and therefore describes the limit,
not these fits; parts 1–2 are the ones that apply at our sample sizes.

Indirect evidence from the stored fits (table in `fable/PHASE1_EVIDENCE.md`):
- In every success the reported median and highest-probability models equal the truth, although the truth has only
  0.06–0.6 posterior mass. The posterior mass sits on supersets of the truth (at least 0.966 of the stored model list
  in 16 of 17 successes).
- On the million-column successes the islands agree to within 0.0084 on every inclusion probability. The smallest
  reported margin, at SNR 1.5, is 0.303.
- Every failure is a posterior failure: the reported model scores above the truth. The sampler did not miss a better
  model.

## (c) The proof plan in brief

- **Part 1** is elementary. An average of numbers in a band lies in the band, and the exact inclusion probability is
  the posterior average of the same conditional probabilities.
- **Part 2** adds two steps. Each move of the final rounds leaves the posterior unchanged, so a particle started at a
  model x is dominated by the posterior divided by its mass at x. Given the end of the tempering path, the particles
  are independent, so Hoeffding's inequality (1963, Theorem 2) applies.
- **Part 3** uses a step at the first visit to the truth. From then on the particle's distribution is dominated by the
  posterior divided by the truth's mass, so no further mixing is needed. Theorem 2(b)'s rate then finishes the proof.
- **The three counterexamples** go in the supplement as propositions, with proof sketches.
- **Lean.** Part 1 is nearly elementary. Parts 2–3 need finite-state Markov kernels, composition in random order,
  domination of measures and Hoeffding's inequality (reported to be in Mathlib; to be confirmed by a compile check). We recommend keeping the counterexamples in
  the paper only. Formalization is phase 3.
- **Implementation conditions** stated in the theorem: exact scores; ideal random numbers; the million-column engine's
  batched kernel has the same path law as the reference (tested only at p ≤ 300 so far).
- **Citations.** Every source was read in full by an independent checker. All five are confirmed, two with
  corrections. Official copies of two paywalled books and papers are requested from the owner.

## Decisions for the owner

1. **Approve this form.** A posterior-only condition near the truth, plus measured discovery, replaces the old start
   assumption; we know of no design-only alternative that holds.
2. **Approve "particles reach the truth" as a measured hypothesis**, for which the logged re-run supplies the
   evidence. It is an assumption about the run, not about the design and posterior. The counterexamples show that this
   is unavoidable.
