# Theorems 4 and 5: what the sampler guarantees

Draft R1, 2026-12-01. "New" marks results not yet reviewed by a third party.

## (a) The two theorems

**Theorem 4: Monte Carlo error, for any data set.** Fix the data and the calibration; the only randomness left is that of the final run ($R$ islands of $N$ particles, $T$ temperature steps, $p$ predictors).
- *Already proved.* Each island's evidence estimate is unbiased, and the reported evidence divided by 20 is a 95% lower limit for the exact evidence.
- *New: error bounds.* Let $M$ be the largest factor by which the start distribution under-weights any model relative to the posterior. The relative variance of an island's evidence estimate is at most $T(M-1)/N$. With probability at least $1-\alpha$, the relative error of the evidence and the error of every inclusion probability are at most $M\sqrt{(T+1)\log\{2R(p+1)/\alpha\}/(2N)}$. So the output converges to the exact quantities as $N$ grows. These are worst-case rates, not error bars: $M$ cannot be computed from a run, and at our settings the bounds cannot confirm a selection.

**Theorem 5: the output inherits Theorem 2(b).** Under the assumptions of Theorem 2(b) and one more, the reported inclusion probabilities tend to one for true predictors and to zero for the others, the reported model is the true one with probability tending to one, and the reported evidence is exact up to a factor tending to one. This holds for any number of particles, even one, and any frozen grid.

## (b) The new assumption

Theorem 4 assumes nothing about the data; it idealises only the computation (exact arithmetic, no interruption). Theorem 5 adds one assumption to those of Theorem 2(b): **the start distribution puts probability tending to one on the true model.** That is, the block-by-block distribution from which the particles are first drawn already identifies the model. The theorem shows that the run preserves a correct start; it does not explain how tempering repairs a poor one.

## (c) Why we may assume it, and where we may not

In its favour:
1. **Such a theorem needs it.** With one particle and a one-step grid, the evidence estimate is accurate only if the start distribution is close to the posterior. So a theorem for any number of particles and any grid must assume it. (New.)
2. **It holds in a standard design:** independent Gaussian predictors with a fixed number of effects of fixed size. (Proved and checked up to a coefficient convention; that step is new.)
3. **It can be computed.** The start probability of any model is available exactly: with known truth the assumption can be checked, with real data it can only be refuted.
4. **Guarantees of this kind need a condition of this kind.** A one-step run is plain importance sampling, which needs about $e^{L}$ draws, $L$ the Kullback–Leibler divergence between target and proposal (Chatterjee and Diaconis 2018, Theorem 1.1). A published bound for samplers like ours runs the moves for their mixing time at every temperature (Marion, Mathews and Schmidler 2023, Theorem 1). (Citations await the checker.)

Against it, to be said in the paper:
- **It does not follow from Theorem 2's assumptions.** With as many predictors as observations, all equally correlated, and one true predictor, Theorem 2(b) applies but the start probability of the true model decays exponentially. The sampler may still work there. (New.)
- **Our simulations may not satisfy it.** Engineering is measuring the start probability of the true model on stored data; no result yet. Unofficial numbers put it between $e^{-7}$ and $e^{-50}$ on a few similar data sets. Until measured, the paper should not claim it for its simulations.

## (d) Main proof ideas

**Theorem 4.** The error is a sum of $T+1$ sampling errors, one for the start draws and one for each resampling. Each has mean zero given the past and averages $N$ independent bounded terms. Their variances add, and Hoeffding's inequality gives the second bound. With the weights rescaled to at most one, the exact evidence is $1/M$; this is where $M$ enters.

**Theorem 5.** If the start distribution and the posterior both concentrate on the true model, almost all particles start there and rarely leave. The expected total fall of the evidence estimate is controlled by the start probability of the other models, whatever the number of steps; the new assumption is used here. Weighted by the evidence, the fraction of particles away from the true model averages the posterior probability of the other models, which Theorem 2(b) makes small.
