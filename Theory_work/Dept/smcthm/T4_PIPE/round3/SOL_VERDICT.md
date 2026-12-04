Verdict: DIVERGENT

## Comparison against the Round 2 base and the judge's package

### J2-1 — Sharpness of (R1) and scope of O3

A and F prove the same supremum at fixed $N,T,M_n=M$ over finite targets, admissible grids, and arbitrary invariant moves. Both use the abstract two-point weights $a,M$ with mean one and variance $(M-1)(1-a)$, identity moves, and $\xi_t=t\epsilon$ for $t<T$ with $\xi_T=1$. For fixed $a>0$, the probability of each finite ancestor history and its evidence value are continuous as $\epsilon\downarrow0$. The first $T-1$ resamplings become uniform and independent of the initial weights. Two uniformly selected final slots have distinct start ancestors with probability $(1-1/N)^T$. One factor comes from selecting distinct slots, and the other $T-1$ come from staying distinct at each resampling. Only a shared start slot contributes covariance, so both obtain
$$
\lim_{\epsilon\downarrow0}\operatorname{Var}(\hat Z_r/Z)
=(M-1)(1-a)\{1-(1-1/N)^T\}.
$$
Taking $a\downarrow0$ establishes sharpness as a supremum. Both handle $N=1$, $T=1$, and $M=1$. Both narrow O3 to possible improvements using the prescribed moves on regression targets. F's broader introductory sentence about invariance in Parts 1–3 should be read in light of the terminal recording argument in Lemma 4. The generalized class in Check 3 is used for the evidence variance, and the PIP conclusions still rely on the terminal mark's correct posterior mean. [A Check 3](C:/Users/felip/BVS-wt/T4/Theory_work/Dept/smcthm/T4_PIPE/round3/DRAFT_A.md:476), [F Check 3](C:/Users/felip/BVS-wt/T4/Theory_work/Dept/smcthm/T4_PIPE/round3/DRAFT_F.md:482)

### J2-2 — Remark 4.2

Both restore the equicorrelated $p=n$ example with one true predictor and record it in C7. The lower bound $M_n\ge e^{cn}/\{2(p-1)\}$ with probability tending to one matches the departmental example and implies exponential growth since $p=n$. Both identify its status as derived twice, awaiting review, and outside the proof of Theorem 4. [Departmental draft, Remark 5.2](C:/Users/felip/BVS-wt/T4/Theory_work/Dept/smcthm/DRAFT.md:92)

### J2-3 — Scope of independence

Both establish independent successive $\pi_0$ draws within one island and condition on that island's own stream in §1.6. A limits the cross-island independence assumption to results stated for independent streams. F follows the judge's wording that the $\pi_0$ draws across islands are independent “only when the islands are.” Under the shared definition in (I2), this makes independence of the underlying streams a necessary condition for independence of the draws. That converse is false.

For fixed calibration, let $I_k$ be the inverse-CDF interval for the total size $k$ in the first start draw, and write $I_k=[b_k,b_k+p_k)$. Choose the two islands' sizes $K_1,K_2$ independently with probabilities $(p_k)$. Use a common independent $V\sim U[0,1)$ and take the first variate in island $r$ to be $b_{K_r}+p_{K_r}V$. Each first variate is uniform, and the two variates are dependent because each determines the same within-interval coordinate $V$. The sampler uses this variate only to select $K_r$. Take all remaining variates mutually independent and independent of $(K_1,K_2,V)$. Each stream is iid marginally, and all $\pi_0$ draws across the islands are independent because they depend only on the two independent sizes and the independent subsequent variates. This is an allowed coupling under A's convention and contradicts the necessity stated in F's. Part 4 uses only the valid sufficient direction in both proofs. [A (I2)–(I3)](C:/Users/felip/BVS-wt/T4/Theory_work/Dept/smcthm/T4_PIPE/round3/DRAFT_A.md:119), [F (I2)–(I3)](C:/Users/felip/BVS-wt/T4/Theory_work/Dept/smcthm/T4_PIPE/round3/DRAFT_F.md:125), [First size draw in the engine](C:/Users/felip/BVS-wt/T4/Scripts/SMC_BVS/core/cpp/v3_start.h:158), [J2-3 ruling](C:/Users/felip/BVS-wt/T4/Theory_work/Dept/smcthm/T4_PIPE/round2/JUDGE_RULINGS.md:60)

### J2-4 — Remark 4.1(a) and (R2)

Both give the same two-sided tail for $|\hat Z/Z-1|$ in Remark 4.1(a), with the same threshold $x/\sqrt N$ and the same constants from (3.4). Both give the same evidence-only inequality in (R2) for every $v>0$. F retains the explanation that $T$ replaces $T+1$ for evidence.

### F's five optional edits

- **CF2-1.** Naming the engine file in the fixed-grid row identifies the same non-adaptive launch already described by A.
- **CF2-2.** F cites the v3.1.1 budget used for the illustration and adds the $L=0$ comparison. The miss-bound values round to $0.99974$ at $L=0$ and $0.99971$ at $L=9$.
- **CF2-3.** F explicitly identifies Chopin's $\tilde\pi_s$ as the post-mutation proposal law, keeps the valid scalar-to-vector argument by polarization, and adds the source-check record. The covariance identification is the same. [Chopin (2004), §2.1 and equations (9)–(10)](https://arxiv.org/pdf/math/0508594)
- **CF2-4.** F makes the empirical status and inspection limits of the two stored-run comparisons explicit. Both drafts retain the same numerical comparisons in Remark 4.0.
- **CF2-5.** F adds the (R1) values to Check 6. For $N=3,T=2$ the multiplier of $M_n-1$ is $5/9$. The added values $0.745$ and $0.366$ are consistent with the simulation targets.

The numbered Parts 1–4, the constants in (R1)–(R3), and the limiting and Gaussian conclusions of Remark 4.1 agree. The remaining edits to the base are change records and explanatory wording.

## Reasons for the verdict

The sharpness proofs and numerical bounds agree. The substantive difference is F's additional necessity claim in the formal sampler conventions. Independence of the full streams suffices for independent start-law draws, and the coupled first-variates example shows why the reverse implication fails. The common Part 4 proof does not rely on that reverse implication.
