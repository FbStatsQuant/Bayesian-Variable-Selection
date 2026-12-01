# Theorem 5, phase 1: statement, assumptions, proof plan (for the owner's approval)

Date 2026-12-01, revision 2, after the independent mathematical check. Full statement: `STATEMENT.tex`. Full plan:
`PROOF_PLAN.md`. Changes from revision 1: `REVISION_R2.md`. The method and the prior are unchanged.

## What we learned

- **The start law does not explain recovery.** The sampler finds the true model even when the start law gives it
  probability 1e−18. That probability also changes with the column order, while the posterior does not.
- **What the reported inclusion probabilities are.** In the final rounds at full temperature, each particle records,
  for every predictor, its conditional inclusion probability given the rest of the particle's model. The reported
  inclusion probabilities are averages of these records.
- **So correctness depends on two things.**
  1. *A property of the posterior:* the records point the right way, with a margin, in the region where they are taken.
  2. *A property of the run:* the particles are in that region when the records are taken.
- **Theorem 2's assumptions do not by themselves guarantee the second property in general.** Three constructions,
  each satisfying every assumption of Theorem 2, show this:
  1. a set of null predictors that jointly fits the noise and traps single-variable moves;
  2. two correlated null predictors that hold each other in the model;
  3. a large model from which some null's record points the wrong way.
  These show that the run property is not implied by Theorem 2's assumptions in general. They do not show that no
  posterior condition could replace it, and for the method exactly as shipped the question is open.
- **Our own data.** In the SNR 1.5 million-column fit, local search from the start mode stops at a genuine local
  maximum 15 log units below the truth, with at least four true predictors missing. At that model some missing true
  predictor's record is at most one half, so it does not point the right way. The fit still recovered the truth, so there the particles must have been
  away from that model when the records were taken.

## (a) The statement

**Theorem 5 (the sampler's output inherits the selection consistency of Theorem 2).**

1. **Finite data, any run, no probability argument.**
   - *Assumption.* Take any set W of models. Suppose each predictor's record lies in a band of width ω_j throughout W.
     Let τ be the posterior mass outside W, and β_j the share of predictor j's records taken outside W.
   - *Conclusion.* Each reported inclusion probability is within ω_j + (1 − ω_j)·max(β_j, τ) of the exact one.
   - *Margin-free check.* If, after allowing for β_j and τ, every true predictor's band lies above one half and every
     null's below, then the reported median model equals the exact one, and both equal the true model.
2. **Finite data, from where the particles are at the end of the tempering path.**
   - *Assumption.* A share b of particles ends the tempering path outside "truth plus at most r others". The
     error u is computed from the band widths and τ.
   - *Conclusion.* With probability at least 1 − 2p·e^{−2Mt²}, every reported inclusion probability is within
     b + (1 − b)u + t of the exact one, where M is the number of particles.
3. **Large samples.**
   - *Assumptions.* Theorem 2(b)'s assumptions, for a sequence of sampler settings fixed before the final random
     numbers. The share of particles that never reach the truth during burn-in tends to 0.
   - *Conclusion.* The probability that a completed fit reports wrong inclusion probabilities, or a median or
     highest-probability model other than the truth, tends to 0. The exact-enumeration branch of the method gets the
     same conclusion directly from Theorem 2(b).

The theorem assumes that the scores are exact, the random numbers ideal, and the particles independent in the final
rounds. The million-column engine's batched kernel was checked against the reference only at p ≤ 300.

## (b) The assumptions, why they are justified, and the evidence

**The band condition** (parts 1–2). It uses the posterior only, and relabelling the columns does not change it. A
static scan of the posterior checks it, without running the sampler. A constructed example at n = 500, p = 10⁶, with
posterior mass 0.27 on the truth, gives an error below 4e−5. So the condition is attainable at our scale. Part 1 can be
used in two ways:

| use | posterior condition | run condition | status in our data |
|---|---|---|---|
| **A. Near the truth.** W = truth plus a few extra predictors | weak: records vary little near the truth | the records must be taken near the truth, so the particles must reach it | stored fits are compatible in 16 of 17 successes; not yet verified |
| **B. All partial models.** W = every subset of the truth, plus a few extra predictors | stronger: on every partial model, true predictors' records above one half and nulls' below | weaker: the records must be taken on sparse models; reaching the truth is not needed | **fails for the SNR 1.5 million-column fit** (its trap is such a partial model); for the other fits it depends on the static scan |

Using W = all models removes the run condition entirely. In high dimension, however, that version fails (construction 3).

**Plain answer to "is there a checkable posterior-only condition that plausibly holds in S1, S2 and the million-column
data?"**
- **Fully posterior-only (no run information): no.** It would need the records to point the right way at every model
  the sampler could visit. That fails in high dimension, and it fails in our SNR 1.5 fit.
- **Posterior-only plus a mild run condition (sparsity, not discovery): possibly yes**, via use B, for the fits whose
  partial models have no trap. The static scan settles it. For each data set, it should show, over all 2¹⁰ subsets of
  the truth:
  - the smallest record of any missing true predictor;
  - the largest record of the strongest nulls;
  - the same for one or two extra nulls.

  Use B holds there if all missing-truth records exceed ½ and all null records stay below ½, by a margin that covers
  the posterior mass outside the region.
- **SNR 1.5 million-column fit:** use B fails there already, from the stored record. Only use A can apply, and it
  needs the logged re-run.

**Evidence from the stored fits** (table in `fable/PHASE1_EVIDENCE.md`).
- **Successes.** In every success the reported median and highest-probability models equal the truth, although the
  truth has only 0.06–0.6 posterior mass. The rest of the mass is on supersets of the truth: at least 0.966 of the
  stored model list in 16 of 17 successes.
- **Island agreement.** On the million-column successes, the islands agree within 0.0084 on every inclusion
  probability. The smallest reported margin is 0.303.
- **One success the theorem would probably not certify.** S2, 100 observations, replicate 1: a true predictor at
  0.564, margin 0.064.
- **Failures.** All 11 failures are posterior failures: the reported model scores above the truth.
- **Large-sample part.** It needs the truth's mass near one, so it describes the limit, not these fits.

Neither condition is recorded in any stored fit, so neither is verified yet. The static scan has been approved and
is under way. The logged re-runs await a cost quote and the owner's word.

## (c) The proof plan in brief

- **Part 1** is elementary. An average of numbers in a band lies in the band, and the exact inclusion probability is
  the posterior average of the same records.
- **Part 2.**
  - Each move of the final rounds leaves the posterior unchanged. So a particle started at a model x is dominated by
    the posterior divided by its mass at x.
  - Given where the tempering path ended, the particles are independent, so Hoeffding (1963, Theorem 2) applies.
- **Part 3.** From the first visit to the truth onward, the particle's distribution is dominated by the posterior
  divided by the truth's mass. Theorem 2(b)'s rate then finishes the proof. Results are stated for the uninterrupted
  run and transferred to completed fits by an existing locked lemma.
- **Supplement.** The three constructions appear as propositions, with proof sketches.
- **Lean.** Part 1 is nearly elementary. Parts 2–3 need finite-state Markov kernels, composition in random order,
  domination of measures, and Hoeffding's inequality, which is reported to be in Mathlib. The constructions should
  stay in the paper only.
- **Citations.** An independent checker read every source in full; all are confirmed. Official copies of paywalled
  sources have been requested.

## Decisions for the owner

1. **Approve the form.** A band condition on the posterior plus an occupancy condition on the run replaces the old
   start assumption.
2. **Approve stating the run condition as a measured assumption about the run.** Theorem 2's assumptions do not imply
   it in general. For the method exactly as shipped, whether they imply it is an open question, and we say so in the
   paper.
3. **New: choose the emphasis after the static scan.** If the scan shows use B holds for most of our fits, the paper
   can lead with "a posterior condition on all partial models plus sparse runs". That is the weaker run condition. The
   SNR 1.5 fit would then be the documented exception. If the scan shows use B fails widely, the paper leads with use A,
   "the band near the truth plus reaching the truth", supported by the logged re-runs.
