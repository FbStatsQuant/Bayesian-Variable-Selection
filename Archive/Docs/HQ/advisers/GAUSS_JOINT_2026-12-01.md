# Gaussian-noise assumptions: joint memo (HQ Fable and HQ Astra advisers, 2026-12-01)

Drafted by Fable from the two independent reports (`GAUSS_REVIEW_FABLE_2026-12-01.md`, `GAUSS_REVIEW_ASTRA_2026-12-01.md`, same folder; proof references with file and line are there). Read-only review at `origin/dept/theory` 08a68107. **UNVERIFIED** marks derivations and estimates not checked against reviewed proof text.

## Plain verdict

1. **Keep both Gaussian assumptions as stated.** Theorems 1 and 2 and Corollary 1 assume normal noise independent of the predictors. Corollary 2 assumes that what the candidates leave unexplained is normal noise with constant variance. Song and Liang assume the same Gaussian regression model (their model (1), checked by Astra against the journal text).
2. **The proofs use exact normality, not just light tails.** Four uses have no drop-in replacement:
   - the exact chi-square law of the noise fitted by extra predictors;
   - an exact moment of that law at the critical exponent, which gives the rate $\sqrt{\log n/n}$ in Theorem 2;
   - an exact Gaussian moment of quadratic forms, in Theorem 1;
   - an identity that controls models of every size, which needs the true density of the data to be the Gaussian one.

   Swapping in a sub-Gaussian concentration inequality does not repair any of the last three.
3. **Theorem 3 needs no normality at all**, which is why it can allow any response law. For a fixed number of candidates it uses the law of large numbers and, for exact exclusion under the extra score-moment condition, the law of the iterated logarithm.
4. **Unequal noise variance is a real obstruction with many candidates, not a proof artefact.** Each of us found, independently, the same mechanism: when the leftover noise variance moves with the candidates, the scores of spurious predictors are inflated by a factor $\varrho>1$. Astra's construction is exact: one strong true predictor; null candidates that are all switched on or off together in each row (on with probability $\tfrac14$); noise standard deviation $1$ in the "on" rows and $\tfrac12$ in the "off" rows. Every other assumption of Corollary 2 holds, and the leftover noise is exactly normal given the candidates, with one of two variances. With $p=n^A$ candidates the best spurious predictor beats the true model, and the posterior probability of the true model tends to zero, once $A(\varrho-1)>\tfrac12$; here $\varrho=16/7$, so already at $A=1$. (Fable's construction gives the same inflation, with $\varrho=1.64$, but there the noise given the candidates is a two-scale normal mixture, not exactly normal.) This is our own calculation for this prior. It is **UNVERIFIED** until line-checked. For a fixed number of candidates the mechanism disappears, consistent with Theorem 3.
5. **Corollary 2's assumption is weaker than "jointly Gaussian predictors".** It restricts only the left-out signal given the candidates. The candidates may have any law the design assumptions allow. It fails, for example, when the only left-out signal is an active binary predictor that the candidates do not determine: the leftover noise is then a mixture of two normals.
6. **Relaxing normality changes Theorem 1's statement, not only its proof.** Every fitted law is Gaussian given the predictors. With a fixed, genuinely non-normal noise law the distance to the true density cannot tend to zero (departures that shrink with $n$ are the case of option 2); the result would have to be about the best Gaussian approximation, as Theorem 3 already is. For a discrete response the distance to the actual law is maximal.
7. **We found no mathematical error in the locked theorem statements.** Four pieces of prose should change, and one remark in the locked statements is inaccurate (list below).

## Options

| Option | What survives | Rate | Proofs reopened | Cost | Risk |
|---|---|---|---|---|---|
| **1. Keep; fix wording; add our failure example as a proposition (recommended)** | all five results | unchanged | none; one new short proof, with an independent line check | 3–5 person-days | low |
| 2. Add a "nearly Gaussian" remark: if the whole-sample law is within total variation $\delta_n$ of a Gaussian candidate model with the same target, each failure probability increases by at most $\delta_n$ | Corollary 2 in probability; Theorem 1's outer probability | the outer failure probability gains $\delta_n$; e.g. $n\,\mathrm{KL}(P\Vert Q)\to0$ suffices; the expectation rate needs $\delta_n=O(r_n)$; a fixed departure from normality is not covered | none | 1–2 person-days | low; narrow |
| 3. Theorem 3 with a slowly growing number of candidates $d_n=o(\log n)$, under uniform moment and eigenvalue conditions and a uniform separation of the signal (risk gap) | best-Gaussian-approximation density and exact selection, in probability only | no rate promised; no almost-sure form | none; a new proof | 1–2 weeks plus review | medium |
| 4. Independent, non-normal, light-tailed leftover noise with many candidates | unknown; density only towards the Gaussian approximation | no locked rate promised; with worst-case tail constants the exponent deteriorates | the selection core, the size control of both theorems, and Theorem 1's target | several weeks (20–40 person-days) | high |
| 5. Unequal variance, or mean-zero noise with bounded variance only, with many candidates | not in general (item 4 of the verdict); a variance-inflation budget would be needed | — | as option 4, plus more | more than option 4 | high |

All rows except the "keep" part of option 1 are **UNVERIFIED** extensions or estimates.

**Recommendation.** Option 1 now. Option 2 only if the paper wants a robustness sentence. Options 3–5 are extensions, not Song–Liang counterparts; do not reopen the finished proofs for them.

## Wording to change (no theorem changes)

1. **The backing for Corollary 2's assumption.** Grünwald and van Ommen show inconsistency empirically, for their models and priors; it is an analogy, not a result about this posterior or about many candidates. Replace the sentence by the example of verdict item 4 once it is line-checked, and keep the citation as related work.
2. **Describe the assumption correctly.** "The candidates leave normal noise of constant variance" – not "approximately jointly Gaussian predictors". Give the two-line examples: it holds when the left-out signal is linear in the candidates plus independent normal noise, whatever the law of the candidates; under A1, it fails when the sole omitted signal is an active binary predictor whose value remains random given the candidates.
3. **The remark after the assumption in the locked statements** says that without a nonsingular candidate covariance "the equivalence fails". That is too broad: the best linear predictor and its residual stay unique; only the coefficients, hence the support, need a convention (Astra's point; Fable agrees).
4. **Theorem 3's plain-language text** should keep saying "best Gaussian linear approximation" and never "the true density": the theorem does not claim calibrated uncertainty or recovery of the actual conditional law.

## Points on which we differ

| Point | Fable | Astra |
|---|---|---|
| Independent non-normal leftover noise (option 4) | Expects selection to survive: a null predictor's score is a normalised sum over $n$ rows, and the relevant deviations, of order $\sqrt{\log n}$, lie where normal approximations hold. Unproved. | Makes no prediction. Only the variance-matched case (e.g. a balanced binary left-out signal independent of the candidates) gives Gaussian-type bounds for quadratic forms, and even that does not supply the size control or the critical-exponent moment. |
| How far Theorem 3 could grow (option 3) | Possibly up to $n^{o(1)}$ candidates under exponential tails. Not costed. | $o(\log n)$ candidates under moment conditions is the credible target; beyond that needs new control of maxima and model sizes. |

Neither difference affects the recommendation.

## Signatures

- Fable: AGREE.
- Astra: AGREE (re-read the final text 2026-12-01; its two wording objections applied by HQ in options row 2 and wording item 2).
