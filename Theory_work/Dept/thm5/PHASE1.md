# Theorem 5, phase 1: statement, assumptions, proof plan (for the owner's approval)

Date 2026-12-01, revision 4 (revisions 2–3 follow the independent mathematical checks, revision 4 the static scan;
changes: `REVISION_R2.md`, `REVISION_R3.md`, `REVISION_R4.md`). Full statement: `STATEMENT.tex`. Full plan:
`PROOF_PLAN.md`. The method and the prior are unchanged.

## What we learned

- **The start law does not explain recovery.** The sampler finds the true model even when the start law gives it
  probability 1e−18. That probability also changes with the column order, while the posterior does not.
- **What the reported inclusion probabilities are.** In the final rounds at full temperature, each particle records,
  for every predictor, its conditional inclusion probability given the rest of the particle's model. The reported
  inclusion probabilities are averages of these records.
- **So correctness depends on two things.**
  1. *A property of the posterior:* the records point the right way, with a margin, in the region where they are taken.
  2. *A property of the run:* the particles are in that region when the records are taken.
- **Theorem 2's assumptions do not by themselves guarantee either property in general.** Three constructions,
  each satisfying every assumption of Theorem 2, show this:
  1. a set of null predictors that jointly fits the noise and traps single-variable moves (the run property);
  2. two correlated null predictors that hold each other in the model (the run property);
  3. a large model at which some null's record points the wrong way (the posterior property, taken over all models).
  These show non-implication from Theorem 2's assumptions in particular designs. They do not show that no posterior
  condition could replace the run property, and for the method exactly as shipped the question is open.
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
     error u is computed from the band widths, τ, and a bound ℓ on how often a particle started near the truth is
     outside W when a record is taken.
   - *Conclusion.* With probability at least 1 − 2p·e^{−2Mt²}, every reported inclusion probability is within
     b + (1 − b)u + t of the exact one, where M is the number of particles.
3. **Large samples.**
   - *Assumptions.* Theorem 2(b)'s assumptions, for a sequence of sampler settings fixed before the final random
     numbers, with a bounded number of neighbour moves per round. The share of particles that never reach the truth
     during burn-in tends to 0.
   - *Conclusion.* The joint probability that the fit completes and reports wrong inclusion probabilities, or a
     median or highest-probability model other than the truth, tends to 0. The exact-enumeration branch of the method gets the
     same conclusion directly from Theorem 2(b).

The theorem assumes that the scores are exact, the random numbers ideal, and the particles independent in the final
rounds. The million-column engine's batched kernel was checked against the reference only at p ≤ 300.

## (b) The assumptions, why they are justified, and the evidence

**The band condition** (parts 1–2). The band widths and τ use the posterior only, and relabelling the columns does
not change them. A static scan of the posterior can refute the condition; certifying it needs further bounds (below).
In part 2 the bound ℓ is posterior-only in one simple form, but that form is expected to be uninformative at
p = 10⁶ on real data; the usable forms depend on the run settings. A constructed example at n = 500, p = 10⁶, with
posterior mass 0.27 on the truth, gives an error below 4e−5, so the condition can hold at our scale; that example is
constructed, not one of our data sets. Part 1 can be
used in two ways:

| use | posterior condition | run condition | status in our data |
|---|---|---|---|
| **A. Near the truth.** W = truth plus a few extra predictors | weak: records vary little near the truth | the records must be taken near the truth, so the particles must reach it | stored fits are compatible in 16 of 17 successes; not yet verified |
| **B. All partial models.** W = every subset of the truth, plus a few extra predictors | stronger: on every partial model, true predictors' records above one half and nulls' below | weaker: the records must be taken on sparse models; reaching the truth is not needed | **refuted on all 28 fits, at every R, by the static scan** (on every truth lattice some true predictor's record is below one half on some partial model) |

Using W = all models removes the run condition when the size cap is at least the number of predictors; our method's
cap is 250, so for us it only nearly removes it. Theorem 2's assumptions do not imply that version; it fails in the
design of construction 3.

**Plain answer to "is there a checkable posterior-only condition that plausibly holds in S1, S2 and the million-column
data?"**
- **Fully posterior-only (no run information), through part 1: no for our SNR 1.5 fit.** It would need the records
  to point the right way at every model the sampler could visit, and the SNR 1.5 fit's trap model violates that. For
  the other fits it is unchecked; it is not implied by Theorem 2's assumptions (construction 3). Whether some other
  posterior condition could do the job remains open.
- **Posterior-only plus a mild run condition (sparsity, not discovery): possibly**, via use B, for the fits whose
  partial models have no trap. **The static scan can refute use B, or leave it compatible; it cannot confirm it.**
  For each data set it gives, over the subsets of the truth: the smallest record of any missing true predictor and
  the largest record of the strongest nulls. A violation there refutes use B. To certify use B one would also need
  (i) bounds on the records at partial models with one or more extra nulls, for all nulls, and on the posterior mass
  outside the region; these have not been requested, and the screening bounds they need do not exist yet; and
  (ii) the logged re-run, to show that the records are taken on sparse models.
- **SNR 1.5 million-column fit:** use B fails there for R ≥ 2 already (stored record plus the start-mass report).
  What is shown is that any region containing the trap model is excluded; use A remains available and needs the
  logged re-run.
- **Outcome of the static scan (added in revision 4):** use B is refuted on every fit (S1, S2 and million-column),
  because correlated true predictors mask each other on partial models. Use A is not refuted; details in
  `fable/PHASE1_EVIDENCE.md`.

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
  run and transferred to completed fits by an existing locked lemma for the S1/S2 engine; for the million-column
  engine the same transfer rests on reading the code and is stated as an assumption.
- **Supplement.** The three constructions appear as propositions, with proof sketches.
- **Lean.** Part 1 is nearly elementary. Parts 2–3 need finite-state Markov kernels, composition in random order,
  domination of measures, and Hoeffding's inequality, which is reported to be in Mathlib. The constructions should
  stay in the paper only.
- **Citations.** An independent checker read every cited source. All the claims we use were confirmed, some with
  corrections. The concentration book's theorem number was checked only in a pre-publication draft, and a few standard
  Gaussian facts in the constructions still need a source. Official copies of paywalled sources have been requested.

## Decisions for the owner

1. **Approve the form.** A band condition on the posterior plus an occupancy condition on the run replaces the old
   start assumption.
2. **Approve stating the run condition as a measured assumption about the run.** Theorem 2's assumptions do not imply
   it in general. For the method exactly as shipped, whether they imply it is an open question, and we say so in the
   paper.
3. **New: choose the emphasis after the static scan.** The scan can only refute use B or leave it compatible.
   - If it does not refute use B on most of our fits, use B ("a posterior condition on all partial models plus sparse
     runs", the weaker run condition) becomes the candidate lead route. It still needs the partial-model and mass
     bounds and the logged re-run before it can be certified. The SNR 1.5 fit would be the documented exception.
   - Otherwise the paper leads with use A ("the band near the truth plus reaching the truth"), supported by the logged
     re-runs.
   - **Outcome (revision 4):** the scan refutes use B on all 28 fits, so use A is the lead route. Still pending for
     use A: a static extension of the scan (posterior mass and records on models with two or three extra nulls; no
     sampler run), which decides whether use A can be certified at our sample sizes; and the logged re-run for the
     occupancy side. The million-column inputs are purged around 2026-12-14, so any million-column re-run must be
     approved early enough to finish before then, or its inputs rebuilt.
