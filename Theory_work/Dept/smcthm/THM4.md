# Theorem 4: Monte Carlo error of the sampler, for any data set

**PAUSED (owner order, 2026-12-01). Open items: none of the four R1 fixes is outstanding (CF-4a, CF-4b, CF-8, CN-3 applied at abe4b0d6). Not yet done: the council's R2 fix-only check of this file.**

Makers: Fable and Astra. 2026-12-01. Sections 3 to 5 are DRAFT.md §0–§1 at 2f9c39c6 without the convention lines that concern only Theorem 5, with the four R1 rulings applied (RULINGS.md: CF-4a, CF-4b, CF-8, CN-3).

## 1. Plain description

Fix the data and the calibration. The only randomness left is that of the final run: $R$ islands of $N$ particles, $T$ temperature steps, $p$ predictors. Theorem 4 bounds the error this randomness causes in what the sampler reports, against the exact posterior quantities.

- **Already proved.** Each island's evidence estimate is unbiased, and the reported evidence divided by 20 is a 95% lower limit for the exact evidence. This limits overestimation only. The estimate can still be far too low with high probability: in two stored runs it fell below a guaranteed lower bound for the exact evidence, by factors of at least 36 and about 3.
- **New: error bounds.** Let $M$ be the largest factor by which the start distribution under-weights any model relative to the posterior. The relative variance of an island's evidence estimate is at most $T(M-1)/N$. With probability at least $1-\alpha$, the relative error of the evidence and the error of every inclusion probability are at most $M\sqrt{(T+1)\log\{2R(p+1)/\alpha\}/(2N)}$. A given model fails to be scored with probability at most $\{1-\pi_0(S)\}^{RN(T+L+5)}$, where $\pi_0(S)$ is its start probability and $L$ the number of burn-in rounds.
- **Consequence.** As $N$ grows, the reported evidence and inclusion probabilities converge to the exact ones, and the reported best model is the exact one for all large $N$.

These are worst-case rates, not error bars: $M$ cannot be computed from a run, and at our settings the bounds give no information; $M$ is at least about $10^9$ in our large runs with shuffled columns. The theorem says nothing about whether the exact posterior finds the true model; that is Theorem 2.

**Status.** The unbiasedness and the best-model bound were proved and checked earlier. The variance and simultaneous bounds are new: derived independently by the two makers and confirmed by one independent line check.

## 2. Assumptions

None on the data. The computation is idealised: exact arithmetic, no interruption, and a calibration frozen before the final run.

## 3. Statement

**Notation.** $\Omega$ is the model space, $\Pi(\cdot\mid D_n)$ the exact posterior on it, $Z$ the exact evidence, $\mathrm{PIP}_j$ the exact inclusion probabilities, $\mathrm{MPM}$ and $\mathrm{HPM}$ the exact median and highest posterior models (ties in the $\mathrm{HPM}$ by the method's rule). $\pi_0$ is the block start law. The frozen grid is $0=\xi_0<\dots<\xi_T=1$. There are $R\ge1$ islands of $N\ge1$ particles, with $L\ge0$ burn-in rounds and four measured rounds at $\xi=1$. Island $r$ reports $\hat Z_r$ and $\widehat{\mathrm{PIP}}_{r,j}$; the run reports $\hat Z=R^{-1}\sum_r\hat Z_r$, $\widehat{\mathrm{PIP}}_j=R^{-1}\sum_r\widehat{\mathrm{PIP}}_{r,j}$, $\widehat{\mathrm{MPM}}=\{j:\widehat{\mathrm{PIP}}_j>1/2\}$ and the best model scored, $\widehat{\mathrm{HPM}}$.

The largest factor by which the start law under-weights a model is
$$M_n:=\max_{S\in\Omega}\frac{\Pi(S\mid D_n)}{\pi_0(S)}\ \ge1,$$
with equality only if the start law is the posterior.

**Conventions.**
- The data are fixed, and so is the calibration: the blocks, the grid, $N$ and $L$ are chosen before the random numbers of the final run are drawn, and independently of them. $\mathbb P$ and $\mathbb E$ are over the random numbers of the final run only.
- Arithmetic is exact and the random numbers are ideal.
- Statements are for the run that is not interrupted. The actual run can stop on its time or memory allocation. For it, a bound $\mathbb P(\text{error})\le b$ reads $\mathbb P(\text{the run completes and errs})\le b$. Nothing is claimed conditional on completion.
- A run that enumerates the model space reports the exact quantities; the theorem concerns the sampler.

**Theorem 4 (Monte Carlo error, any data set).** For every data set, every frozen calibration and all $R,N\ge1$:

1. *Unbiasedness.* $\mathbb E\hat Z_r=\mathbb E\hat Z=Z$, and $\mathbb E\big[\hat Z_r\,\widehat{\mathrm{PIP}}_{r,j}\big]=Z\,\mathrm{PIP}_j$ for every $j$. Hence $\mathbb P(\hat Z/20>Z)\le0.05$. Unbiasedness limits overestimation only: it does not prevent $\hat Z$ from being far below $Z$ with high probability. In two stored runs $\hat Z$ fell below a deterministic lower bound for $Z$ (the total exact weight of the models the run stored): by a factor of at least 36 in one run with $n=100$, $p=1{,}000$, and by a factor of about 3 in one run with $p=10^6$.
2. *Evidence.*
$$\operatorname{Var}\big(\hat Z_r/Z\big)\le\frac{T\,(M_n-1)}{N},\qquad\text{and, for independent islands,}\qquad \operatorname{Var}\big(\hat Z/Z\big)\le\frac{T\,(M_n-1)}{RN}.$$
3. *All inclusion probabilities at once.* Let $\alpha\in(0,1)$ and $\varepsilon:=\sqrt{(T+1)\log\{2R(p+1)/\alpha\}/(2N)}$. With probability at least $1-\alpha$, for every island $r$ and every predictor $j$,
$$\Big\lvert\frac{\hat Z_r}{Z}-1\Big\rvert\le M_n\varepsilon\qquad\text{and}\qquad\big\lvert\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j\big\rvert\le M_n\varepsilon .$$
The same bounds then hold for $\hat Z$ and $\widehat{\mathrm{PIP}}_j$, and $\widehat{\mathrm{MPM}}=\mathrm{MPM}$ if $M_n\varepsilon<\min_j\lvert\mathrm{PIP}_j-1/2\rvert$.
4. *Best model.* For every model $S\in\Omega$ and independent islands,
$$\mathbb P(S\text{ is not scored})\le\{1-\pi_0(S)\}^{RN(T+L+5)}\le\exp\Big\{-RN(T+L+5)\,\frac{\Pi(S\mid D_n)}{M_n}\Big\}.$$
With $S=\mathrm{HPM}$ this bounds $\mathbb P(\widehat{\mathrm{HPM}}\ne\mathrm{HPM})$.

No assumption is made on the data, and none on how fast the moves mix.

## 4. Remarks

**Remark 4.1 (many particles).** Fix the data and the calibration and let $N\to\infty$. By part 3, $\hat Z/Z\to1$ and $\max_j\lvert\widehat{\mathrm{PIP}}_j-\mathrm{PIP}_j\rvert\to0$ in probability, at the rate $N^{-1/2}$, and almost surely. By parts 3 and 4, $\widehat{\mathrm{HPM}}=\mathrm{HPM}$ for all large $N$, and $\widehat{\mathrm{MPM}}=\mathrm{MPM}$ for all large $N$ if no $\mathrm{PIP}_j$ equals $1/2$. A central limit theorem for the inclusion estimates is classical for particle systems with multinomial resampling (Chopin 2004, Theorem 1; see `CITATIONS.md`). We have not written out the reduction and do not use it.

**Remark 4.2 (rates, not error bars).** $M_n$ is a maximum over all models and cannot be computed from a run. With $N=2{,}500$, $R=16$, $T=60$, $p=10^6$ and $\alpha=0.05$, $\varepsilon=0.50$: part 3 is then close to empty even if $M_n=1$, since an inclusion probability lies in $[0,1]$. Part 2 gives a standard deviation of at most $0.039\sqrt{M_n-1}$ for $\hat Z/Z$. Plain importance sampling from $\pi_0$ with $N$ draws has variance at most $(M_n-1)/N$, so the theorem does not show what tempering gains. The spread of the island estimates remains a diagnostic of Monte Carlo noise; it cannot see an error common to all islands.

At our settings parts 2 to 4 give no information. On the run with $p=10^6$, signal-to-noise ratio 3 and shuffled columns, the measured start mass and the fit's estimate of the posterior mass of the true model give $M_n\ge\hat\Pi(S_0\mid D_n)/\pi_0(S_0)\approx2.5\times10^{9}$; the same ratio is larger on the other three runs with shuffled columns. With this value the bound on the standard deviation of $\hat Z/Z$ is about $2{,}000$, part 3 exceeds one, and the part-4 bound for $S_0$ is about $1$. $M_n$ depends on the block partition, and so on the order of the columns: on the same data in index order, $\pi_0(S_0)=0.37$ instead of about $10^{-10}$. Under the hypotheses of Theorem 2(b) themselves, $M_n$ can grow exponentially in $n$ (equally correlated predictors with one true predictor).

## 5. Main proof idea

*Sketch.* With the data and the calibration fixed, the algorithm is a particle system on a finite space with bounded weights. Divide every weight by its largest possible value, so that all weights are at most one; the exact evidence on this scale is exactly $1/M_n$. At each step, ask what the rest of the algorithm will record, on average, from each current particle. The error of the final estimate is the sum of $T+1$ sampling errors, one for the start draws and one for each resampling, and each has mean zero given the past.

*Steps.*
1. Part 1 is the known unbiasedness of the weighted particle estimate (checked for this engine).
2. *Decomposition.* Each of the $T+1$ sampling errors is an average of $N$ terms that are independent given the past, and each term lies in an interval of length one.
3. *Part 2.* The errors are uncorrelated, so their variances add. The last one is zero for the evidence, because the evidence does not depend on the last resampling. Each of the other $T$ is at most $(1/M_n)(1-1/M_n)/N$. Dividing by the squared exact value $1/M_n^2$ gives $T(M_n-1)/N$.
4. *Part 3.* Hoeffding's inequality, applied step by step, gives the tail $\exp\{-2Nv^2/(T+1)\}$ for the total error of each estimate (the evidence, or one inclusion probability) on the rescaled scale. For the evidence, take $v=\varepsilon$ and multiply by $M_n$. For an inclusion estimate, the event "the estimate exceeds $\mathrm{PIP}_j+u$" is the event that a rescaled sum whose exact value is $-u/M_n$ is positive, so no division by a random denominator is needed. A union bound over $R$ islands, $p$ predictors and the evidence, two tails each, gives the logarithm.
5. *Part 4.* A model is scored whenever it is drawn from $\pi_0$. Each island makes $N(T+L+5)$ independent draws from $\pi_0$: its start, and one proposal per particle in each of its $T+L+4$ rounds, scored even when rejected. Then $\pi_0(S)\ge\Pi(S\mid D_n)/M_n$.

*What each ingredient is used for.*
- *Frozen calibration:* the weights and the moves are fixed functions before the final run draws its random numbers. This gives the mean-zero structure of step 2. No theory of adaptive samplers is needed.
- *Multinomial resampling at every step, and separate moves for each particle:* the $N$ terms of a step are independent given the past (steps 2–4).
- *Invariance of the moves.* Each round at an intermediate temperature leaves its tempered law invariant. This is what makes the backward calculation (what the rest of the algorithm records, on average, from each current particle) return the exact values, $1/M_n$ for the rescaled evidence; it is used for unbiasedness and for both bounds (steps 1–4). At $\xi=1$ each elementary move, not only the whole round, leaves the posterior invariant; so the probability recorded just before an inclusion update averages to $\mathrm{PIP}_j$ under exact sampling (steps 1 and 4). No rate of mixing is used.
- *Finite model space:* the weights are bounded, so they can be rescaled, and $M_n$ is finite.
- *Independent islands:* only for the factor $R$ in parts 2 and 4.
