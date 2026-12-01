# SMC-THM · Theorems 4 and 5 (sampler guarantees) · DRAFT R1

Makers: Fable (draft, integration) and Astra (derivations and checks, in `astra/`). 2026-12-01.
Scope: statements, assumptions, proof ideas. No full proofs, no lock change, no paper edit.

**What is proved and what is new.**

| Part | Status | Source |
|---|---|---|
| Theorem 4 (i) | proved and checked | T12 (i)–(iii), T31 (i) |
| Theorem 4 (ii), (iii) | **new**; derived twice (Astra, Fable), not yet reviewed by a third party | `astra/A2_DERIVATION.md` |
| Theorem 4 (iv) | proved and checked | W3-SAMP Theorem D |
| Theorem 5 | proved and checked; new here: the reader's wording and any number of islands (by averaging) | W3-SAMP Theorem C with erratum E1; Theorem 2(b) |
| Proposition 5.1 (the assumption is necessary) | **new**; derived twice, not yet reviewed | `astra/T5_CHECK.md` |
| Remark 5.2, equicorrelated example | **new**; derived twice, not yet reviewed | `astra/EXAMPLES.md` |
| Remark 5.2, independent example | proved and checked for deterministic coefficients on the standardised predictors; the transfer to Theorem 2(b)'s fixed raw coefficients is **new** | W3-START2-R, examples table, row G-1; `astra/EXAMPLES.md` |
| Remark 5.3 (rate form) | **new**; follows from Theorem 4 (ii) and a checked bound | W3-SAMP LT♯ (b′) |

## 0. Setting and notation

$\Omega$ is the model space, $\Pi(\cdot\mid D_n)$ the exact posterior on it, $Z$ the exact evidence, $\mathrm{PIP}_j$ the exact inclusion probabilities, $\mathrm{MPM}$ and $\mathrm{HPM}$ the exact median and highest posterior models (ties in the $\mathrm{HPM}$ by the method's rule). $\pi_0$ is the block start law. The frozen grid is $0=\xi_0<\dots<\xi_T=1$. There are $R\ge1$ islands of $N\ge1$ particles, with $L\ge0$ burn-in rounds and four measured rounds at $\xi=1$. Island $r$ reports $\hat Z_r$ and $\widehat{\mathrm{PIP}}_{r,j}$; the run reports $\hat Z=R^{-1}\sum_r\hat Z_r$, $\widehat{\mathrm{PIP}}_j=R^{-1}\sum_r\widehat{\mathrm{PIP}}_{r,j}$, $\widehat{\mathrm{MPM}}=\{j:\widehat{\mathrm{PIP}}_j>1/2\}$ and the best model scored, $\widehat{\mathrm{HPM}}$.

The largest factor by which the start law under-weights a model is
$$M_n:=\max_{S\in\Omega}\frac{\Pi(S\mid D_n)}{\pi_0(S)}\ \ge1,$$
with equality only if the start law is the posterior.

**Conventions for both theorems.**
- In Theorem 4 and in the displayed inequalities of Theorem 5, the data are fixed, and so is the calibration: the blocks, the grid, $N$ and $L$ are chosen before the random numbers of the final run are drawn, and independently of them. $\mathbb P$ and $\mathbb E$ are over the random numbers of the final run only.
- The limits in Theorem 5, written with $P$ and "in probability", are under the joint law of the data, the calibration and the final run. If the calibration can fail to launch a final run, $P(\text{error})\to0$ reads $P(\text{a final run is launched and errs})\to0$.
- Arithmetic is exact and the random numbers are ideal.
- Statements are for the run that is not interrupted. The actual run can stop on its time or memory allocation. For it, a bound $\mathbb P(\text{error})\le b$ reads $\mathbb P(\text{the run completes and errs})\le b$. Nothing is claimed conditional on completion.
- A run that enumerates the model space reports the exact quantities; the theorems concern the sampler.

## 1. Theorem 4

**Theorem 4 (Monte Carlo error, any data set).** For every data set, every frozen calibration and all $R,N\ge1$:

1. *Unbiasedness.* $\mathbb E\hat Z_r=\mathbb E\hat Z=Z$, and $\mathbb E\big[\hat Z_r\,\widehat{\mathrm{PIP}}_{r,j}\big]=Z\,\mathrm{PIP}_j$ for every $j$. Hence $\mathbb P(\hat Z/20>Z)\le0.05$.
2. *Evidence.*
$$\operatorname{Var}\big(\hat Z_r/Z\big)\le\frac{T\,(M_n-1)}{N},\qquad\text{and, for independent islands,}\qquad \operatorname{Var}\big(\hat Z/Z\big)\le\frac{T\,(M_n-1)}{RN}.$$
3. *All inclusion probabilities at once.* Let $\alpha\in(0,1)$ and $\varepsilon:=\sqrt{(T+1)\log\{2R(p+1)/\alpha\}/(2N)}$. With probability at least $1-\alpha$, for every island $r$ and every predictor $j$,
$$\Big\lvert\frac{\hat Z_r}{Z}-1\Big\rvert\le M_n\varepsilon\qquad\text{and}\qquad\big\lvert\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j\big\rvert\le M_n\varepsilon .$$
The same bounds then hold for $\hat Z$ and $\widehat{\mathrm{PIP}}_j$, and $\widehat{\mathrm{MPM}}=\mathrm{MPM}$ if $M_n\varepsilon<\min_j\lvert\mathrm{PIP}_j-1/2\rvert$.
4. *Best model.* For every model $S\in\Omega$ and independent islands,
$$\mathbb P(S\text{ is not scored})\le\{1-\pi_0(S)\}^{RN(T+L+5)}\le\exp\Big\{-RN(T+L+5)\,\frac{\Pi(S\mid D_n)}{M_n}\Big\}.$$
With $S=\mathrm{HPM}$ this bounds $\mathbb P(\widehat{\mathrm{HPM}}\ne\mathrm{HPM})$.

No assumption is made on the data, and none on how fast the moves mix.

**Remark 4.1 (many particles).** Fix the data and the calibration and let $N\to\infty$. By part 3, $\hat Z/Z\to1$ and $\max_j\lvert\widehat{\mathrm{PIP}}_j-\mathrm{PIP}_j\rvert\to0$ in probability, at the rate $N^{-1/2}$, and almost surely. By parts 3 and 4, $\widehat{\mathrm{HPM}}=\mathrm{HPM}$ for all large $N$, and $\widehat{\mathrm{MPM}}=\mathrm{MPM}$ for all large $N$ if no $\mathrm{PIP}_j$ equals $1/2$. A central limit theorem for the inclusion estimates is classical for particle systems with multinomial resampling (Chopin 2004, Theorem 1; see `CITATIONS.md`). We have not written out the reduction and do not use it.

**Remark 4.2 (rates, not error bars).** $M_n$ is a maximum over all models and cannot be computed from a run. With $N=2{,}500$, $R=16$, $T=60$, $p=10^6$ and $\alpha=0.05$, $\varepsilon=0.50$: part 3 is then close to empty even if $M_n=1$, since an inclusion probability lies in $[0,1]$. Part 2 gives a standard deviation of at most $0.039\sqrt{M_n-1}$ for $\hat Z/Z$. Plain importance sampling from $\pi_0$ with $N$ draws has variance at most $(M_n-1)/N$, so the theorem does not show what tempering gains. The spread of the island estimates remains a diagnostic of Monte Carlo noise; it cannot see an error common to all islands.

### Main proof idea

*Sketch.* With the data and the calibration fixed, the algorithm is a particle system on a finite space with bounded weights. Divide every weight by its largest possible value, so that all weights are at most one; the exact evidence on this scale is exactly $1/M_n$. At each step, ask what the rest of the algorithm will record, on average, from each current particle. The error of the final estimate is the sum of $T+1$ sampling errors, one for the start draws and one for each resampling, and each has mean zero given the past.

*Steps.*
1. Part 1 is the known unbiasedness of the weighted particle estimate (checked for this engine).
2. *Decomposition.* Each of the $T+1$ sampling errors is an average of $N$ terms that are independent given the past, and each term lies in an interval of length one.
3. *Part 2.* The errors are uncorrelated, so their variances add. The last one is zero for the evidence, because the evidence does not depend on the last resampling. Each of the other $T$ is at most $(1/M_n)(1-1/M_n)/N$. Dividing by the squared exact value $1/M_n^2$ gives $T(M_n-1)/N$.
4. *Part 3.* Hoeffding's inequality, applied step by step, gives the tail $\exp\{-2Nv^2/(T+1)\}$ for each error on the rescaled scale. For the evidence, take $v=\varepsilon$ and multiply by $M_n$. For an inclusion estimate, the event "the estimate exceeds $\mathrm{PIP}_j+u$" is the event that a rescaled sum whose exact value is $-u/M_n$ is positive, so no division by a random denominator is needed. A union bound over $R$ islands, $p$ predictors and the evidence, two tails each, gives the logarithm.
5. *Part 4.* A model is scored whenever it is drawn from $\pi_0$. Each island makes $N(T+L+5)$ independent draws from $\pi_0$: its start, and one proposal per particle in each of its $T+L+4$ rounds, scored even when rejected. Then $\pi_0(S)\ge\Pi(S\mid D_n)/M_n$.

*What each ingredient is used for.*
- *Frozen calibration:* the weights and the moves are fixed functions before the final run draws its random numbers. This gives the mean-zero structure of step 2. No theory of adaptive samplers is needed.
- *Multinomial resampling at every step, and separate moves for each particle:* the $N$ terms of a step are independent given the past (steps 2–4).
- *Moves that leave each tempered law invariant:* the average the algorithm would record under exact sampling is $\mathrm{PIP}_j$ (steps 1 and 4). No rate of mixing is used.
- *Finite model space:* the weights are bounded, so they can be rescaled, and $M_n$ is finite.
- *Independent islands:* only for the factor $R$ in parts 2 and 4.

## 2. Theorem 5

Write $o_{0,n}:=\{1-\pi_0(S_0)\}/\pi_0(S_0)$ and $o_{1,n}:=\{1-\Pi(S_0\mid D_n)\}/\Pi(S_0\mid D_n)$ for the odds against the true model under the start law and under the posterior, and $a_n:=\max(o_{0,n},o_{1,n})$.

**Theorem 5 (the output inherits Theorem 2(b)).** Assume the hypotheses of Theorem 2(b). Assume also that the block start law concentrates on the true model:
$$\pi_0(S_0)\to1\quad\text{in probability.}\tag{SC}$$
Then, for any number of islands $R\ge1$, any number of particles $N\ge1$ and any frozen grid (all may depend on $n$ and on the calibration),
$$\max_{1\le j\le p}\big\lvert\widehat{\mathrm{PIP}}_j-\mathbf 1\{j\in S_0\}\big\rvert\to0\quad\text{and}\quad\frac{\hat Z}{Z}\to1\quad\text{in probability},\qquad P\big(\widehat{\mathrm{MPM}}=S_0\text{ and }\widehat{\mathrm{HPM}}=S_0\big)\to1 .$$
More precisely, for every $n$, every data set and every frozen calibration,
$$\mathbb E\max_j\big\lvert\widehat{\mathrm{PIP}}_j-\mathbf 1\{j\in S_0\}\big\rvert\le22\,a_n,\qquad \mathbb E\Big\lvert\frac{\hat Z}{Z}-1\Big\rvert\le2\,a_n,\qquad \mathbb P\big(\widehat{\mathrm{MPM}}\ne S_0\big)\le44\,a_n,\qquad \mathbb P(S_0\text{ is not scored})\le a_n .$$
So the errors in the inclusion probabilities and in the evidence are $O_P(\sqrt{\log n/n}+o_{0,n})$. For the actual run: for every $\epsilon>0$, the probability that it completes and violates one of the conclusions at tolerance $\epsilon$ tends to zero.

The four inequalities need no assumption: they hold for every data set and with every model of $\Omega$ in the place of $S_0$. The two assumptions only make $a_n\to0$.

**Remark 5.1 (what the theorem says).** (SC) describes the regime in which the start law has already found the model. The theorem says that the run preserves a correct start, in the inclusion probabilities, the selected model and the evidence, for any number of particles. It does not explain how tempering repairs a poor start.

**Proposition 5.1 ((SC) cannot be weakened in this form).** Take one island, one particle and the one-step grid $(0,1)$. Then $\hat Z/Z=\Pi(X\mid D_n)/\pi_0(X)$ with $X\sim\pi_0$, and
$$\mathbb E\Big(1-\frac{\hat Z}{Z}\Big)^{+}=\big\lVert\Pi(\cdot\mid D_n)-\pi_0\big\rVert_{\mathrm{TV}}\ \ge\ \Pi(S_0\mid D_n)-\pi_0(S_0).$$
So if $\Pi(S_0\mid D_n)\to1$ and $\hat Z/Z\to1$ in probability for this run, then (SC) holds. Under the hypotheses of Theorem 2(b), (SC) is therefore necessary and sufficient for the evidence conclusion to hold for every $N$ and every frozen grid. The same holds for every fixed $N$ on the one-step grid. It is not necessary for the inclusion probabilities and the selected model alone, nor for a given growing $N$ (Remark 5.3).

**Remark 5.2 ((SC) does not follow from Theorem 2's assumptions).**
- *Where it holds.* Independent Gaussian predictors, a fixed number $s_0\ge1$ of nonzero effects whose standardised sizes stay in a fixed interval $[\theta_{\rm lo},\theta_{\rm hi}]\subset(0,\infty)$, and $s_0<p\le n^A$: then $o_{0,n}=O_P(\sqrt{\log n/n})$, also when $p\gg n$. (Status in the table above.)
- *Where it fails.* $p=n$ jointly Gaussian predictors with unit variances and a common correlation $\rho\in(0,1)$, and $y=\beta x_1+\text{noise}$ with $\beta\ne0$ fixed. Every hypothesis of Theorem 2(b) holds. A block has at most 16 predictors, so one of $x_2,\dots,x_{17}$ lies outside the block of $x_1$. It is correlated with the response, and its own block scores it as a strong signal. Hence, for a constant $c>0$, $\pi_0(S_0)\le(p-1)e^{-cn}$ with probability tending to one, and $M_n\ge e^{cn}/\{2(p-1)\}$.
- The example bounds the start mass only. It does not show that the sampler fails there.
- *Our simulations.* **Open until Engineering's measurement of $\log\pi_0(S_0)$ on stored data lands** (not available at this draft). Until then the paper should not suggest that its simulations rely on (SC). A re-implementation of the start law by HQ, not checked against the engine, gave $\log\pi_0(S_0)$ between $-7$ and $-50$ on a few S1- and S2-like data sets with the true predictors in several blocks. A finite sample does not refute a limit statement.

**Remark 5.3 (many particles instead of a concentrated start).** The conclusions of Theorem 5 also hold if (SC) is replaced by
$$T_n\,(M_n-1)=o_P(N_n),\qquad\text{in particular if } M_n(T_n+1)=o_P(N_n).$$
In finite form, for each island,
$$\mathbb E\max_j\big\lvert\widehat{\mathrm{PIP}}_{r,j}-\mathbf 1\{j\in S_0\}\big\rvert\le21\,o_{1,n}+\tfrac12\sqrt{T(M_n-1)/N},\qquad \mathbb E\Big\lvert\frac{\hat Z_r}{Z}-1\Big\rvert\le\sqrt{T(M_n-1)/N}.$$
Neither condition implies the other: (SC) allows any $N$, and the rate condition allows a small $\pi_0(S_0)$ when $N$ is large. $M_n$ cannot be computed. In the equicorrelated example it grows exponentially, so this condition fails there too for polynomial $N$.

### Main proof idea

*Sketch.* Measure everything relative to the true model. If the start law and the posterior are both nearly point masses at $S_0$, almost all particles start at $S_0$, their weights are equal, and the moves rarely leave $S_0$.

*Steps.*
1. *Evidence.* Follow the evidence estimate along the grid, relative to the weight of a particle that sits at $S_0$. It can fall at a step only through particles away from $S_0$. By unbiasedness, the expected fall at a step is at most an exact sum over models, and these sums telescope along the grid: the total expected fall is at most $1-\pi_0(S_0)$, whatever the number of steps. Since $\mathbb E\hat Z_r=Z$, the deviations above and below balance, and $\mathbb E\lvert\hat Z_r/Z-1\rvert\le2a_n$.
2. *Inclusion probabilities, weighted by the evidence.* The weighted identity of Theorem 4, part 1, also holds for the fraction of particles away from $S_0$ at the start of a measured round: its weighted mean is $1-\Pi(S_0\mid D_n)$. A particle at $S_0$ leaves it during a round with probability at most $19\,o_{1,n}$: a move that leaves the posterior invariant leaves $S_0$ with probability at most $o_{1,n}$; this holds for the $p$ inclusion updates taken together and for each of the other moves of the round, of which there are at most 18. A particle that stays at $S_0$ records a probability within $o_{1,n}$ of $\mathbf 1\{j\in S_0\}$, for all $j$ at once. So $\mathbb E\big[(\hat Z_r/Z)\max_j\lvert\widehat{\mathrm{PIP}}_{r,j}-\mathbf 1\{j\in S_0\}\rvert\big]\le21\,o_{1,n}$. There is no union over $j$.
3. *Removing the weight.* The error is at most one, so its mean is at most the weighted mean plus $\mathbb E(1-\hat Z_r/Z)^+\le a_n$ (step 1). This gives $22\,a_n$.
4. *Pooling and the two models.* The pooled quantities are averages over islands; no independence is needed. $\widehat{\mathrm{MPM}}\ne S_0$ forces an error of at least $1/2$, hence $44\,a_n$. A start draw equals $S_0$ with probability $\pi_0(S_0)$, and when $\Pi(S_0\mid D_n)>1/2$ the model $S_0$ has the highest score, so it is the best model scored.
5. *Limit.* The bounds, cut at one, are integrated over the data.

*What each assumption is used for.*
- *The hypotheses of Theorem 2(b):* only through its conclusion $1-\Pi(S_0\mid D_n)=O_P(\sqrt{\log n/n})$, that is $o_{1,n}\to0$. It is used in step 2 (particles stay at $S_0$ and record the right value), in step 1 (the part of the evidence error above $Z$) and in step 4 ($S_0$ has the highest score).
- *(SC):* that is $o_{0,n}\to0$. It is used in step 1, to bound how far the evidence estimate can fall, and from there in step 3; and in step 4, so that $S_0$ is drawn.
- Not used: any condition on $N$, on the grid, or on how fast the moves mix.

### Why this assumption

**Needed by the proof.** Step 2 controls the errors only after weighting by $\hat Z_r/Z$. Runs whose evidence estimate has collapsed carry little weight, and the identity says nothing about them. (SC) is what bounds the probability of such runs (step 1) without using $N$ or the moves.

**The weakest that works.**
- It asks for no rate, and for nothing that links the start law to $N$ or to the grid.
- By Proposition 5.1 it is necessary: a theorem that covers the evidence for every $N$ and every frozen grid must assume it. The moves cannot help there: on the one-step grid the evidence estimate is computed before any move. A weaker assumption must therefore give something up: restrict $N$ (Remark 5.3), restrict the grid, or drop the evidence from the conclusion. The last two would have to use the moves, which is open (Section 3).

**Natural and checkable.**
- It is a statement about one explicit distribution, of the same kind as the conclusion of Theorem 2(b): there the posterior concentrates on $S_0$, here the start law does. In words: the block-by-block analysis already identifies the model.
- $\pi_0(S)$ can be computed exactly for any model, before any particle is drawn. In a simulation, evaluate $\log\pi_0(S_0)$. With real data, the mass of the start mode is an upper bound for $\pi_0(S_0)$: a small value speaks against (SC) on that data set; a large one proves nothing, because the start law can favour a wrong model.
- It is the kind of condition that guarantees of this type need. A one-step run is importance sampling from $\pi_0$. For importance sampling, Chatterjee and Diaconis (2018, Theorem 1.1) bound the error with $e^{L+t}$ draws and show that the estimate of the normalising constant fails with $e^{L-t}$ draws, where $L$ is the Kullback–Leibler divergence between the target and the proposal. Here $L\ge-\Pi(S_0\mid D_n)\log\pi_0(S_0)-\log2$ (our calculation), so a start mass that tends to zero calls for a number of draws that grows without bound. A published finite-sample bound for samplers of this kind (Marion, Mathews and Schmidler 2023, Theorem 1) requires instead that the moves be run, at every temperature, for at least their mixing time. Our sampler makes one round per temperature and we have no bound on its mixing time. (Both citations are in `CITATIONS.md` and await the checker.)

## 3. What is not covered

- **Designs in which the start law does not concentrate**, such as predictors correlated across blocks, with a polynomial number of particles. Theorem 2(b)'s conclusions for the output under Theorem 2(b)'s assumptions alone would need control of the moves along the path. This is open and is a research project.
- **Theorem 2(a) alone.** Theorem 5 needs the posterior to concentrate on one model.
- **Theorem 1.** The algorithm reports no density.
- **Theorem 3** needs no sampler theorem: with a fixed candidate set the production run enumerates the model space for all large $n$, and its output is exact.
- **The 1M engine.** The mathematics does not depend on $N$, on $R$, or on how the blocks and the grid were chosen, as long as they are fixed before the final run. No source-level check ties that engine to these proofs.
- Floating-point error, and anything conditional on the run completing or on a diagnostic.
