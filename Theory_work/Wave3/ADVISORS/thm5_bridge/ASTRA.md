# Three bridges from posterior selection to the reported models

All three results give simultaneous consistency of the primary Rao–Blackwell inclusion estimates and recovery of both reported models. The first works at the signal threshold of Theorem 2(b) for its entire design class. The second makes the search considerably cheaper under a population spectral condition. The third keeps the original resampling and moves, with a different choice of blocks. None requires a quantity measured on the production run.

Write \(a=S_0\), \(\delta=1-\pi(a)\), \(r_n=\sqrt{\log n/n}\), and \(u(S)=\varpi(S)m(S)=Z\pi(S)\). Probabilities in asymptotic statements include data and sampler randomness. Each result uses the ideal uninterrupted experiment of Theorem 4, with the modifications specified below. Exceptional data count as failures as in Theorem 2. On its selection event the truth is feasible and retained. Dropped coordinates can be assigned inclusion estimate zero. All computational costs below are additional to running the indicated sampler.

## 1. Replace the estimated mass of one model before final resampling

**Statement.** Assume Theorem 2(b). Before production, choose an exactly scored model \(A\) by the sparse search specified below. At the last reweighting, replace the unnormalised particle mass at \(A\) by its known value \(u(A)\), then resample from the corrected measure. For any frozen grid, any \(N,R\ge1\), any \(L\ge0\), and the coded \(B\le16\), the corrected sampler satisfies
\[
 \max_{j\le p}|\widehat{\mathrm{PIP}}_j-1_{\{j\in a\}}|=O_P(r_n),\qquad
 P(\widehat{\mathrm{MPM}}=\widehat{\mathrm{HPM}}=a)\longrightarrow1,\qquad
 |\hat Z^\dagger/Z-1|=O_P(r_n).
\]
The counts and grid may vary with \(n\). One particle and one island suffice for the statistical conclusion. For a pilot chosen independently of the final streams conditional on data and calibration, the corrected evidence and the corrected evidence times each island PIP retain their respective finite-data unbiasedness identities.

**Assumptions and cost.** The data assumptions are exactly A1–A6, \(1\le s_0\le s\), A7′(a,b) with \(C_\beta>C_{\rm sel}\), or the fixed-effects alternative of Corollary 1. These are fundamental inherited inputs. Theorem 4's arithmetic, streams, calibration, branch and completion conventions are algorithm idealisations. Independent islands are unnecessary.

- **Change 1, pilot search.** One unconditional choice is to score all models of size at most \(s\wedge K\), offer them to the best-model record, and take the best as \(A\). This uses a supplied upper bound on sparsity, never the support locations or \(s_0\). It takes \(\sum_{k\le s\wedge K}\binom pk=O_s(p^s)\) model scores and can stream the best. The bound is polynomial for fixed \(s\) and impractical at a million predictors for \(s=10\). If \(s_0=1\), the production block tables already score every singleton. Their best model suffices at zero additional model scores. The coded HPM itself therefore already recovers a singleton truth under Theorem 2(b), for every partition and budget. More generally, that HPM conclusion holds whenever the truth occurs among the initial block-table models. Candidate 2 supplies a cheaper, fully specified pilot for larger supports.
- **Change 2, final resampling and evidence.** Immediately before resampling at stage \(T\), form the finite measure on parent models
  \[
  H=\frac{\hat Z_{(T-1)}}{N}\sum_{i=1}^{N}G_T(X_{T-1}^i)\,\delta_{X_{T-1}^i},\qquad
  H^\dagger=u(A)\delta_A+H|_{\Omega\setminus\{A\}} .
  \]
  Here \(\delta_x\) is a point mass, and for \(T=1\) the prefactor uses the known initial normalizer. Skip **all** entries equal to \(A\) before inserting the exact mass once. Use \(H^\dagger(1)\) as island evidence and \(H^\dagger/H^\dagger(1)\) for its \(N\) parent draws. Then use the existing final round, burn-in, four measured rounds, coordinate recording and island averaging. This takes one comparison per parent, one extra resampling category and at most one new score if the pilot score is available for reuse. Evidence and \(u(A)\) must use the same units, including the prior normalizer. The earlier bridge can use the original block proposal even if it almost never draws \(A\).

**Proof.** Three elementary facts do the work.

1. **Unnormalised particle mass is unbiased on every fixed set.** For bounded \(f\), \(\mathbb E[H(f)\mid D_n,\mathcal C]=\sum_Su(S)f(S)\). At stage zero this is iid sampling with known mass. Reweighting multiplies the previous unnormalised measure by \(G_t\) in expectation. Conditional multinomial resampling gives the weighted parent mean, and the stage movement preserves \(q_t\). Induction through the last reweighting gives the identity before its resampling. In particular, conditionally on the data,
   \[
   \mathbb E[H(a^c)/Z]=\delta .
   \]
   The ratio \(H(a^c)/u(a)\) has mean \(\delta/(1-\delta)\), even when a single off-truth particle can carry a very large weight. On \(A=a\), this ratio bounds the conditional probability that a corrected parent differs from \(a\). Also \(H^\dagger(1)/Z=1-\delta+H(a^c)/Z\). These are first-moment statements. They give useful bounds without the second moment of any importance weight.
2. **A sweep leaves a dominant atom with a dimension-free probability bound.** Put \(h=\delta/(1-\delta)\). Starting a measured round at \(a\), until its first departure the Gibbs-\(j\) probability of a wrong bit is at most \(\pi(a\triangle\{j\})/\pi(a)\), with zero for infeasible flips. These are distinct neighbours, so their sum over a whole sweep is at most \(h\). For any one of the other \(\pi\)-invariant steps \(K'\), stationarity gives \(\pi(a)K'(a,a^c)\le\pi(a^c)\). There are \(B+2\) such steps. A first-departure union bound thus gives \((B+3)h\) per round, for any fixed order. At \(a\), each Gibbs recording has absolute bit error at most \(h\). For arbitrarily long burn-in from \(a\), the distribution at the start of measurement is dominated by \(\pi/\pi(a)\), because this is true at time zero and preserved by every invariant round. It is outside \(a\) with probability at most \(h\). Consequently one terminal path started from parent \(a\) has
   \[
   \mathbb E_a\max_j|h_j-1_{\{j\in a\}}|
     \le [\,2+4(B+3)\,]h .
   \]
   This proof uses the actual four within-sweep recordings. Having the right distribution at the *end* of a sweep alone would not establish the simultaneous bound.
3. **Combine.** In an auxiliary run using \(a\) as the inserted model, an incorrect parent costs at most one in the last display. Conditional expected maximum error after averaging is at most \([3+4(B+3)]h\), by convexity and step 1. Expected absolute relative evidence error is at most \(2\delta\). The auxiliary and implemented runs agree whenever \(A=a\), using the same streams. The sparse search includes \(a\), so \(A=a\) on \(\pi(a)>1/2\), an event of probability tending to one. A different pilot with a proved \(P(A=a)\to1\) works by the same coupling. Conditional Markov on \(\{\delta\le K r_n\}\), followed by Theorem 2(b), yields both \(O_P(r_n)\) statements without assuming \(\mathbb E^*\delta=O(r_n)\). Simultaneous bit error below \(1/2\) proves the MPM result, and the scored \(a\) is the unique HPM on this event of posterior dominance.

   For the exact finite-data identities, condition on the independent pilot as well. Replacing one unbiased component by its exact mass leaves \(\mathbb E H^\dagger=u\) as measures. Multiplication by \(H^\dagger(1)\) cancels the denominator of resampling. Integrating each terminal path recording over parent law \(\pi\) gives \(\mathrm{PIP}_j\) by invariance and the Gibbs conditional expectation. A best record chosen using the production particles would require a separate finite-data unbiasedness argument. The asymptotic coupling itself only needs a consistent anchor.

**Interpretation and risk.** O1–O3 concern access from poor starts, local trapping or wrong conditionals away from the truth. The inserted mass bounds the expected fraction exposed to these effects. No value of \(M_n\) or \(\pi_0(a)\) enters. An exact posterior mass of \(0.06\) gives \(h>15\), so the bound cannot explain the observed finite-sample success rates. The new step is to replace one *unnormalised* atom and use the expected mass of its entire complement. It also proves relative evidence consistency at fixed particle count. Allow **2–3 days** for formal proof and an implementation specification. The main implementation risk is mixing normalised weights or Bayes-factor units with absolute evidence units. Pilot search cost is the main statistical-computational tradeoff.

## 2. A branching residual screen supplies the model in near-linear search time

**Statement.** Assume Corollary 1 and that \(\Sigma=\operatorname{Corr}(x)\) satisfies \(\lambda_{\max}(\Sigma)\le\Lambda<\infty\). Starting at the empty model, expand every visited model \(T\) of size less than \(s\wedge K\) as follows. Regress the response on an intercept and \(X_T\). Rank unused, sample-standardised columns by absolute inner product with the residual. Explore one child for each of the top \(d_n\) columns, or all if fewer remain. Score the visited models with the method's exact scorer and retain the best \(A\). With
\[
 d_n=\min\{p,\max(1,\lceil\log\log(n+3)\rceil)\},
 \qquad P(A=S_0)\longrightarrow1 .
\]
Adding these models to the ledger alone gives consistent HPM. Combining with the final resampling in candidate 1 gives its full PIP, MPM, HPM and evidence conclusions. The same result holds at the rate \(b_{\min}\asymp\sqrt{\log(p\sqrt n)/n}\) if the fixed multiplier in A7′(b) is sufficiently large depending also on the design and SNR constants. The baseline constant \(C_{\rm sel}(s,A)\) alone is not asserted sufficient for this screen.

**Assumptions and cost.** Corollary 1 and the algorithm idealisations are fundamental inherited inputs. The only additional population design condition is the bounded-spectrum case \(\tau=0\) of J. Fan and J. Lv (2008), “Sure independence screening for ultrahigh dimensional feature space,” *JRSS B* 70, 849–911, **Condition 4** (literature, **unverified**). This refers to the population correlation after choice of units. Their screening theorem and its other conditions are not invoked. The threshold variant strengthens only the fixed constant of the inherited A7′(b). The design condition admits dense covariance, correlated nulls, and active variables with zero marginal correlation with the response. [Fan and Lv, published paper](https://doi.org/10.1111/j.1467-9868.2008.00674.x)

- **Change 1, pilot only.** Use the branching search in place of small-model enumeration. Take a supplied fixed sparsity upper bound \(s\). Depth-first traversal with least-squares updates and linear-time top-\(d_n\) selection uses \(O_s(np\sum_{k=0}^{s-1}d_n^k+n\sum_{k=0}^{s}d_n^k)\) operations, hence \(O_s(np(1+d_n)^{s-1})\) since \(d_n\le p\). This counts the extra candidate scores for fixed \(s\). A least-squares projection is defined even for a singular false node. If \(\Lambda,s,\varphi\) bounds are specified, a fixed width \(d>4s\Lambda/\varphi^2\) suffices, capped at \(p\). The slow-growing width avoids supplying the first and third constants. Its exponent in \(s\) matters in practice.
- **Change 2, primary PIPs.** Insert the chosen anchor by candidate 1's \(O(N)\) final correction per island. The HPM-only version needs no particle modification.

**Lower-cost pilot option, with no design constants to tune.** Take \(m_n\) independent paths of length \(s\wedge K\), with any deterministic \(m_n\to\infty\), however slowly. At each node with \(k\) unused predictors, draw a positive integer \(J\) with \(P(J=j)=1/[j(j+1)]\) and choose the residual-correlation rank \(\min(J,k)\). Score all prefixes and retain their best. An order statistic can be selected in linear time per scan without sorting the predictors. This gives the same theorem at \(O_s(np\,m_n)\) search work and \(O_s(m_n)\) scores, even with unknown \(\Lambda,\varphi\). For example \(m_n=\lceil\log\log(n+3)\rceil\) suffices. At moderate \(n\) the success constant below can be small; this option is an asymptotic work bound, not a calibration for the million-column run.

**Proof.** Work in population-standardised predictor and noise units, writing \(\theta_j=\beta_j^*\operatorname{sd}(x_j)/\sigma_*\). Fix any \(T\subsetneq a\) and put \(U=a\setminus T\). Let \(v\) be the centered noiseless signal after its population linear projection off \(X_T\), \(V=E v^2\), and \(c_j=E(\zeta_j v)\). With \(G=\Sigma_{UU}-\Sigma_{UT}\Sigma_{TT}^{-1}\Sigma_{TU}\) and the usual empty-\(T\) convention,
\[
 V=\theta_U^\top G\theta_U,\qquad c_U=G\theta_U,\qquad
 \max_{j\in U}|c_j|\ge m_T:=\varphi\sqrt{V/s},\qquad
 V\ge\varphi^2\|\theta_U\|_2^2 .
\]
Indeed \(G\succeq\varphi^2I\) by minimising the quadratic form of \(\Sigma_{aa}\) over the coefficients on \(T\), and \(G^2\succeq\varphi^2G\). Also
\[
 \|c\|_2^2=\sup_{\|w\|_2=1}\operatorname{Cov}(w^\top\zeta,v)^2\le\Lambda V.
\]
Thus at most \(4s\Lambda/\varphi^2\) predictors have \(|c_j|\ge m_T/2\). This count is for the *population*. The top eigenvalue of the sample Gram matrix can diverge when \(p>n\).

For the empirical ranking at true nodes, uniformly over all \(j\) and \(T\subseteq a\), \(\max|\hat c_j(T)-c_j(T)|\le C r_n\) with probability tending to one for a sufficiently large fixed \(C\). Define \(\hat c\) using empirical centering, unit-variance columns and response in noise units. Scaling the entire response by a positive number leaves each ranking unchanged. To see the bound, control the \(p(s+1)\) sample means and cross-moments involving a column and either an active column or the response, and the \(p\) sample variances. A4 on sparse directions, A1 and A6 make each required product uniformly sub-exponential in these units. Bernstein's inequality and \(p\le n^A\) give the claimed rate, including centering. Plug these moments into the partial covariance formula. Every true-node inverse has bounded norm by A7′(a) and the uniform sample perturbation, and the dimensions of the inverses are at most \(s\). This step never conditions statistical concentration on an adaptively chosen false node.

Under Corollary 1, \(m_T\ge\varphi^2 b_{\min}/\sqrt s\) is bounded away from zero. When the empirical error is below \(m_T/4\), any column outranking the best remaining active column has population magnitude at least \(m_T/2\). Thus at least one explored child is again a true subset, including with deterministic tie breaking. Induction gives a path to \(a\) by depth \(s_0\). Exact scoring and Theorem 2(b) select it. The proof also applies whenever \(\varphi^2 b_{\min}/\sqrt{s}>4Cr_n\) eventually. Since \(\log(p\sqrt n)\ge\frac12\log n\), this yields the stated stronger-constant A7′(b) version.

For the random-rank option, on the same data event there is a genuine child among the first \(d=\lceil4s\Lambda/\varphi^2\rceil+1\) at every true node. Each new path traces true subsets for its first \(s_0\) selections with probability at least \(q=[d(d+1)]^{-s}\), including if fewer than \(d\) candidates remain. The conditional miss probability is at most \((1-q)^{m_n}\). The statistical concentration event is shared across all paths and requires no union bound over \(m_n\). This argument explains how to trade deterministic branching for any diverging number of predictor scans without a measured success parameter.

**Interpretation and risk.** A single greedy path can commit to a correlated null. The rank argument only needs one genuine extension at each true node and permits false siblings to outrank it. Relative to assuming successful discovery in pilot runs, it proves discovery from a design condition even with masking, and gives an explicit bound on search cost. O1–O3 do not control this branching search. The AR(1) population spectrum at the stated \(\rho=0.6\) is bounded by \(1+2\sum_{k\ge1}0.6^k=4\). That checks one design condition only. Neither this result nor Corollary 1 proves recovery at the simulated threshold multipliers. Allow **3–5 days** for formal proof and review. The main risk for practical use is the number of branches for \(s=10\), especially if several nodes generate the same model. The proof permits deduplication and does not justify a fixed global beam that discards branches.

## 3. Prove start concentration for singleton blocks and follow the original sampler

**Statement.** Assume Theorem 2(b), independence of the inactive predictor vector and the active predictor vector, and
\[
 \min_{j\in a}|\operatorname{Corr}(x_j,y)|\ge c n^{-\kappa},
 \qquad c>0,\quad 0\le\kappa<1/2 .
\]
Choose singleton blocks. For the original Theorem 4 resampling, swaps, Gibbs moves, independence proposals and primary outputs, if \(RN(T+1)\log n/\sqrt n\to0\) and \(B\le16\), then for any \(L\ge0\)
\[
 1-\pi_0(a)=O_P(\log n/\sqrt n),\qquad
 \max_j|\widehat{\mathrm{PIP}}_j-1_{\{j\in a\}}|=O_P(r_n),\qquad
 P(\widehat{\mathrm{MPM}}=\widehat{\mathrm{HPM}}=a)\to1 .
\]
Fixed production counts satisfy the budget condition asymptotically. The same proof gives \(|\hat Z/Z-1|=O_P(\log n/\sqrt n)\). For random frozen counts it suffices for a deterministic budget envelope to satisfy the displayed condition with probability tending to one.

**Assumptions and cost.** Theorem 2(b), Theorem 4's idealisations and the budget are fundamental inherited or controlled choices. The two additional distributional hypotheses come from J. Fan and R. Song (2010), “Sure independence screening in generalized linear models with NP-dimensionality,” *Annals of Statistics* 38, 3567–3604, **Corollary 1** (partial orthogonality) and **Theorem 3** (minimum marginal covariance of a standardised active predictor with the conditional mean, here in standardised response units), literature, **unverified**. Independence across the null predictors is unnecessary. [Fan and Song, published paper](https://doi.org/10.1214/10-AOS798)

**Change, block calibration only.** Set the maximum start-block size to one, which makes the start law invariant to column order. The block score tables require the empty model and \(p\) singletons, using \(O(np)\) arithmetic for their marginal correlations. The existing size sampler and production algorithm then apply as specified in Theorem 4. Singleton calibration may discard valuable within-block information in correlated designs. No additional particles, pilot search, or change to the estimator is required.

**Proof.**

1. **Control the total null singleton weight.** Put \(F_j=\mathrm{BF}(\{j\})\), \(\hat\rho_j=\operatorname{Corr}_n(x_j,y)\), \(v_i=(y_i-Ey)/\operatorname{sd}(y)\), and \(U_j=n^{-1/2}\sum_i\zeta_{ij}v_i\). The singleton formula in Theorem 4 reduces exactly to
   \[
   F_j=n^{-1/2}(1-\ell_n\hat\rho_j^2)^{-\nu},
   \quad \ell_n=\frac{(n-1)^2}{n(n-1+2b_0)}=1-O(n^{-1}).
   \]
   In fact \(I+G=n,\ H=n^2\). For a null \(j\), \(\zeta_{ij}\) is independent of \(v_i\) by partial orthogonality and A1. Their product has mean zero, variance one and a uniform exponential moment near zero by A4, A6 and normal noise. Its log mgf is bounded by \(t^2/2+C|t|^3\) near zero, by Taylor expansion with the uniform exponential moment. In particular for fixed \(D>0\), uniformly over nulls and \(0\le x\le D\sqrt{\log n}\),
   \[
   P(|U_j|\ge x)\le 2\exp(-x^2/2+CD^3(\log n)^{3/2}/\sqrt n).
   \]
   Here the coefficient \(1/2\) matters. A generic sub-Gaussian bound with an unknown variance proxy can give the wrong power of \(p\).

   Take \(D^2/2>A+2\). By a union bound all nulls satisfy \(|U_j|\le H_n=D\sqrt{\log n}\) with probability tending to one. Uniform errors of the sample means and variances of \(\zeta_j,v\) are \(O_P(r_n)\) by Bernstein. In the formula for a centered, self-normalised correlation these give an additive \(O_P(\log n/\sqrt n)\) in \(\sqrt n\,\hat\rho_j-U_j\), uniformly over nulls. Thus \(n\hat\rho_j^2=U_j^2+o_P(1)\) uniformly, and the logarithm's quartic remainder is \(O_P((\log n)^2/n)\). On this event, \(F_j\le n^{-1/2}\exp(U_j^2/2+o_P(1))\) uniformly. For each null the preceding tail bound gives
   \[
   E\exp\{\min(U_j^2,H_n^2)/2\}
     =1+\int_0^{H_n} x e^{x^2/2}P(|U_j|>x)\,dx=O(\log n).
   \]
   By summing the *truncated* expectations and applying Markov,
   \[
     D_0:=p^{-1}\sum_{j\notin a}F_j=O_P(\log n/\sqrt n).
   \]
   No expectation for the untruncated exponential is needed. The sample variances are uniformly bounded away from zero in standardised units on the event used here, so the retained and raw predictor counts agree there.
2. **Sum all false model weights.** There are at most \(s\) active correlations. Their empirical deviations are \(O_P(n^{-1/2})\). The lower bound on their population magnitudes and the singleton formula give \(F_*:=\min_{j\in a} F_j\ge n^{-1/2}\exp(c' n^{1-2\kappa})\) with probability tending to one, for some \(c'>0\). For a true subset of size \(k\), adjoining \(l\) nulls multiplies the size-prior weight by at most \((k+l)!/(k!\,p^l)\), since \(w(t)/w(t-1)=t/(2p-t)\le t/p\) for \(t\le p\). The elementary symmetric sum of the \(l\) null Bayes-factor products is at most \((pD_0)^l/l!\). Deleting a true member costs at most \(2p/F_*\) in relative unnormalised start weight. Summing over the true subsets and numbers of nulls, dropping the cap only on the resulting positive scalar series, gives on \(D_0<1\)
   \[
   \pi_0(a)^{-1}
    \le (1+2p/F_*)^{s_0}(1-D_0)^{-(s_0+1)} .
   \]
   This proves the start bound, including for fixed \(p\). It controls all capped models collectively.
3. **Follow the same atom through tempering.** Let \(h_i=(1-q_i(a))/q_i(a)\) for the two endpoints \(q_0=\pi_0,\ q_1=\pi\), using endpoint rather than stage indices in this paragraph. The geometric bridge obeys
   \[
   \frac{1-q_\xi(a)}{q_\xi(a)}
    =\sum_{S\ne a}\left(\frac{\pi_0(S)}{\pi_0(a)}\right)^{1-\xi}
                    \left(\frac{\pi(S)}{\pi(a)}\right)^\xi
    \le h_0^{1-\xi}h_1^\xi\le h_*:=\max(h_0,h_1)
   \]
   by Hölder, with endpoints taken directly. If every parent equals \(a\), resampling preserves this. Candidate 1's per-round first-departure bound also holds at \(q_\xi\); the step kernels are invariant at their own temperature. Conditional probability of an initial miss by any particle or a first departure anywhere through stage \(T\) is at most \(RN\{1-\pi_0(a)+T(B+3)h_*\}\). This tends to zero in joint probability after capping the bound at one and averaging over data. On the all-\(a\) event the evidence product telescopes to \(\hat Z/Z=\pi(a)/\pi_0(a)\). After stage \(T\), each path can have any burn-in. Stationary domination from \(a\) bounds the probability of any incorrect state at the start of measurement, or departure over four measured rounds, by \(RN[1+4(B+3)]h_1\). This also vanishes. Every remaining recording has error at most \(h_1=O_P(r_n)\); \(a\) was scored at the start. This proves the stated claims.

**Interpretation and risk.** This gives a direct positive result for the original sampler with a specified calibration. Both the start-mass bound and the entire-temperature bound are deductions. O1 allows bad starting points even under independent Gaussian columns; those points carry vanishing probability in this experiment. O2–O3 concern particles already in other states. Partial orthogonality and the marginal-signal condition are substantive limitations: in particular the given AR(1) design generally correlates actives and nulls. The measured shuffled-block start masses concern a different calibration. Allow **3–5 days** for a formal proof. The most sensitive points are the variance-one moderate-deviation exponent and retaining the factorials of the size prior. The fixed-\(n\) observed recovery and the experiment's weaker beta-min remain outside all three theorems.

## Ten-line summary

1. The full-class bridge inserts one exact model weight before the final resampling.
2. Enumerating supports through the fixed sparsity bound supplies that model under Theorem 2(b), at \(O_s(p^s)\) scores.
3. For a singleton truth, the existing block tables already guarantee consistent reported HPM.
4. The corrected run recovers both models and attains simultaneous PIP error \(O_P(\sqrt{\log n/n})\), even with one particle.
5. Relative evidence error has the same rate, and an independent pilot preserves the finite-data unbiasedness identities.
6. The dimension-free proof sums distinct Gibbs-neighbour odds over a sweep and controls the unnormalised mass outside the truth.
7. Under bounded population spectrum and fixed effects, a branching residual screen finds a true path in near-linear search time for fixed sparsity.
8. That screen allows marginal masking; its threshold-scale version can require a larger beta-min multiplier.
9. With singleton blocks, partial orthogonality and detectable marginal signals, the original resampler also recovers both models at fixed budget.
10. All three results dispense with empirical run conditions; none establishes the reported finite-sample recovery percentages.
