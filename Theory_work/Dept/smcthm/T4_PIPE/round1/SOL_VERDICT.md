Verdict: NOT DIVERGENT

## Part-by-part comparison

### Setting and algorithm model

The drafts analyze the same exact-arithmetic v3.1.1 final sampler with valid fixed data, frozen calibration and ideal random numbers. Both use the capped model space, the same full-support block start law and geometric bridge, multinomial resampling at each stage before moving, and a state-independent random order of invariant elementary moves. Both average the pre-Gibbs inclusion probabilities from four measured rounds after the terminal bridge move and $L$ burn-in rounds. A proves the block sampler's law by cancellation in the backward recursion. F invokes T09(i) for that same law and gives a more explicit account of the fresh variates and the terminal records. F's generic neighbor-swap count includes the production count specified by A. Both use the same posterior-score order and tie rule for the HPM. [Draft A](C:/Users/felip/BVS-wt/T4/Theory_work/Dept/smcthm/T4_PIPE/round1/DRAFT_A.md), [Draft F](C:/Users/felip/BVS-wt/T4/Theory_work/Dept/smcthm/T4_PIPE/round1/DRAFT_F.md)

### Part 1 — Unbiasedness

Both rescale the evidence to exact mass $c=1/M_n$ and use the same telescoping sum of conditionally centered sampling errors. Elementary-kernel invariance and independence of the random order give the stationary mean of each terminal path mark as $\mathrm{PIP}_j$. The proofs give the same evidence and evidence-weighted PIP identities and the same $0.05$ Markov bound for overestimation. F's additional underestimation bound follows from $\mathbb E W=1$ and $0<W\le M_n$ for $W=\hat Z_r/Z$. Its sharpness example concerns abstract two-point weights and is compatible with A's two-point illustration.

### Part 2 — Evidence variance

The two proofs use orthogonality of the sampling errors and the same bound $c(1-c)/N$ on the mean conditional variance of each contributing error on the rescaled scale. The final error is zero for the constant terminal function $1$, leaving $T$ terms. Both obtain $T(M_n-1)/N$ per island and $T(M_n-1)/(RN)$ for the independent-island average. F also bounds the dependent-island average by the per-island variance bound via Cauchy–Schwarz. Its variance cap $M_n-1$ and PIP bias bound are compatible consequences.

### Part 3 — Simultaneous errors

Both propagate a length-one interval containing zero through the backward operators and apply conditional Hoeffding bounds across $T+1$ generations. The signed test $h_j-a$ at each PIP threshold uses positivity of the rescaled evidence and yields the same $M_n\varepsilon$ tolerance and the same $2R(p+1)$ union factor. Both arguments work with dependent islands and give the same strict MPM margin. F also records that $T$ suffices for the evidence-only tail because the last error vanishes.

### Part 4 — Best model

Both count exactly $N(T+L+5)$ independent start-law draws per island, including every independence proposal even on rejection. Missing $S$ among all scored models implies a miss among these draws. Both obtain the same independent-island exponent $RN(T+L+5)$ and exponential relaxation, with an HPM error requiring a miss of the exact tie winner. F states explicitly the one-island bound valid under arbitrary dependence, which A also uses in Remark 4.1. The engine scores the start draws and independence proposals and preserves the best score through the final ledger. [Island engine](C:/Users/felip/BVS-wt/T4/Scripts/SMC_BVS/core/cpp/v3_engine.h), [Score ledger](C:/Users/felip/BVS-wt/T4/Scripts/SMC_BVS/core/cpp/v3_ledger.h)

### Remark 4.1 — Many particles

Both fix the sampler settings other than $N$, get the same $O_{\mathbb P}(N^{-1/2})$ rates, and use summable marginal tails for almost-sure convergence and eventual HPM and positive-margin MPM agreement on any coupling across $N$. A's indexing matches Chopin's mutation–correction–selection order, with the last sequence of moves represented by a path kernel and unit correction weight. The pre-selection weighted estimate in Chopin's theorem is therefore the reported PIP average. F instead obtains a joint evidence–PIP Gaussian limit through stagewise characteristic functions and normalization by $z_T\to c$. For the shared PIP coordinates the covariance in F's (3.12) agrees with Chopin's equation (9). The centered backward functions have mean zero under the corresponding exact generation laws, and the normalized weight factors in (9) supply F's multipliers $\zeta_t/c$. [Chopin (2004), Theorem 1 and equation (9)](https://arxiv.org/pdf/math/0508594)

### Statement changes

Both retain the original finite-particle inequalities and clarify the valid-input scope and the coupling in Remark 4.1. Both retain the two stored-run examples outside the theorem, in A's Checks and F's Remark 4.0. F adds dependent-island guarantees, the sharp abstract underestimation bound, and an explicit covariance for a larger Gaussian vector. Those additions also hold under the common hypotheses. [Original statement](C:/Users/felip/BVS-wt/T4/Theory_work/Dept/smcthm/THM4.md)

## Reasons for the verdict

The two drafts establish the same four finite-particle conclusions for the same ideal sampler. Their different central limit theorem proofs agree on the shared PIP limit, including the covariance. F's additional bounds and evidence coordinate extend the common results without requiring a choice between the drafts.
