# Theorem 5 · Two designs for the block start

Round 1 maker check, 1 December 2026. The equicorrelated example below is a line-checked maker derivation, pending the judge's review. The independent Gaussian example in the sample-standardized coefficient convention is registered PROVED-CHECKED. A short transfer to the fixed-raw-coefficient convention is given separately.

## Equicorrelation separates posterior and start concentration

**Statement.** Let $p=n$, take iid rows $x_i\sim N(0,(1-\rho)I+\rho\mathbf1\mathbf1^\top)$ with fixed $0<\rho<1$, and $y_i=\beta x_{i1}+e_i$ with fixed $\beta\ne0$ and iid independent $N(0,\sigma^2)$ noise, $0<\sigma<\infty$ fixed. Theorem 2(b) applies with truth $s=\{1\}$. Put $r=\rho\beta/\sqrt{\beta^2+\sigma^2}$. For every fixed $0<c<-\tfrac12\log(1-r^2)$,
$$P\big(\pi_0(s)\le(p-1)e^{-cn}\big)\longrightarrow 1.$$
The conclusion holds for any partition with block sizes at most 16, including the design-dependent partition.

**Check against Theorem 2(b).** The theorem invokes A1–A6 and A7′(a),(b), with $1\le s_0\le s_{\max}$ and $C_\beta>C_{\rm sel}$, in `Theory_work/Dept/wave2/S/PROOF.md:15–24`. The hypotheses are defined in `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md:49–97`.

| Hypothesis | Verification |
|---|---|
| A1 | The rows $(x_i,y_i)$ are iid and the conditional response noise has the specified independent Gaussian law. |
| A2 | One nonzero coefficient at column 1 for every $n$. |
| A3 | $p=n$ permits $A=1$. |
| A4 | All coordinate variances equal one. Every linear combination is Gaussian and its centered exponential moment equals the prescribed bound with $L=1$, even on the full set. |
| A5 | Each principal correlation matrix has smallest eigenvalue at least $1-\rho$. Thus $n\lambda_{\min}\ge1-\rho$ on every logarithmic window. |
| A6 | The only nonzero standardized effect is $|\beta|/\sigma$, fixed and finite. |
| A7′(a) | The same eigenvalue bound applies on each anchored set; take $\varphi=\sqrt{1-\rho}$. |
| A7′(b) | Fix any $C_\beta>C_{\rm sel}(1,1)$. The positive constant $\varphi|\beta|/\sigma$ eventually exceeds $C_\beta\sqrt{\log(p\sqrt n)/n}$. |

**Four steps in the start calculation.**

1. Eventually $p\ge17$, the size cap $K=\min(p,\lfloor n/2\rfloor)\ge2$, and Gaussian columns and response are nonconstant almost surely. The block containing column 1 can contain at most 15 of columns 2 through 17. All sixteen sample response correlations $\hat r_j$, $2\le j\le17$, converge jointly in probability to $r$. A union bound over this fixed set handles the choice of a measurable index $\ell$ outside column 1's block (for example the first such index).
2. For a singleton $\{j\}$ the tagged score formula gives $G=n-1$, $H=n^2$, determinant ratio $D_j=n$, $z=(n-1)\hat r_j$, and $Q_j=(n-1)[1-(1-1/n)\hat r_j^2]$. Thus
   $$\frac{1}{n}\log BF(\{j\})=-\frac{\log n}{2n}+\frac{0.01+n/2}{n}\log\frac{0.02+n-1}{0.02+Q_j}.$$
   Its limit is $-\frac12\log(1-r^2)>0$ simultaneously over these sixteen indices, including $\ell$. Therefore $BF(\{\ell\})\ge e^{cn}$ with probability tending to one.
3. In the start weight for $s\cup\{\ell\}$ the truth's block factor is unchanged and the other changed block contributes $BF(\{\ell\})/BF(\varnothing)=BF(\{\ell\})$. The capped per-model BB prior has $w(k)=1/[2\binom{2p-1}{k}]$, so $w(2)/w(1)=1/(p-1)$. The common cap normalizer cancels. Hence
   $$\frac{\pi_0(s\cup\{\ell\})}{\pi_0(s)}=\frac{BF(\{\ell\})}{p-1}.$$
   The numerator on the left is at most one, giving the asserted bound. Sources for these exact expressions are T12 `Docs/Theory/proofs/T12_T8_frozen_run_identities/STATEMENT.md:7–21` and W3-START `Theory_work/Wave3/W3-START/STATEMENT.md:53–63`.
4. Theorem 2(b) gives $\pi(s)\to1$, so $M\ge\pi(s)/\pi_0(s)\ge e^{cn}/[2(p-1)]$ with high probability. Neither start concentration nor the alternative $M(T+1)=o_P(N)$ is available here for polynomial $N$. This compares the available premises. It provides no lower bound on the production sampler's error.

## Independent Gaussian predictors

**What is already checked.** W3-START2-R `STATEMENT.md:199–207`, [EX] G-1, invokes [START-R] (T3⁺⁺)(b)(iii), lines 226–235. The exact example proof is `lemmas/R5_EX.md:58–65`, using BASE `W3-START/lemmas/L11_EXAMPLES.md:77–86` and `W3-START2-R/lemmas/R3_RATE.md:143–162`. Its registry entry is `Theory_work/INFRA/registry/claims.tsv:513`, **W3-START2-R:EX, PROVED-CHECKED, ACTIVE**.

The literal Setting R of `W3-START/STATEMENT.md:62–72` takes raw rows iid $N(m_n,I_p)$, $X$ sample-centered and standardized columnwise, $C=I-\mathbf1\mathbf1^\top/n$, and $Y=X\theta^*+Ce$ with iid $N(0,\sigma^2)$ errors independent of the design, fixed positive variance. Scoring scales $Y$ by its sample standard deviation. The coefficient vector **on the standardized columns** is deterministic, with fixed support size $1\le s_0<p\le n^A$ eventually, and magnitudes in a fixed $[\theta_{\rm lo},\theta_{\rm hi}]\subset(0,\infty)$ on the support. Its support locations may be deterministic and $n$-dependent. The partition is design-measurable with block size at most 16.

For this design every sparse population correlation matrix is identity. A truth's partial covariance with the signal given other predictors equals its coefficient, and the relevant null partial covariances all vanish. Thus visibility holds with constant $\theta_{\rm lo}$, and there is no leakage for $Q=s$. Taking $H_\ell=s\cup\{\ell\}$ gives the bounded reference-set size. G-1 concludes
$$o_0=\frac{1-\pi_0(s)}{\pi_0(s)}=O_P(\sqrt{\log n/n}),$$
so the required start mass tends to one, including for polynomial $p\gg n$. The adjacent G-2 row for block-diagonal designs controls mass on a collection of models that can also contain nulls (`R5_EX.md:67–74`).

**Transfer if the example is stated for Theorem 2(b)'s fixed raw coefficients.** This paragraph is a new maker derivation. Under $y^r=\alpha\mathbf1+X^r\beta+e$ with deterministic $\beta$ of the same support and bounds, $Cy^r=XD_x\beta+Ce$, with $D_x$ the diagonal of sample standard deviations. G-1 takes deterministic $\theta^*$, whereas $D_x\beta$ depends on the design. The transfer preserves G-1's rate:

- Compare to the reference law of $(X^r,Y)$ from G-1 with $\theta^*=\beta$. Both laws have exactly the same raw design law. Conditional on design, the centered responses have Gaussian distributions on $\mathbf1^\perp$ with covariance $\sigma^2 I$ there. Their mean difference is $v=X(D_x-I)\beta$.
- Each of the fixed number of active sample standard deviations is $1+O_P(n^{-1/2})$ (its squared value times $n-1$ is chi-squared with $n-1$ degrees of freedom). Since each column of $X$ has norm $\sqrt{n-1}$, the triangle inequality gives $\|v\|=O_P(1)$ uniformly along the sequence.
- On $\|v\|\le B$, the conditional likelihood ratio of the raw-coefficient response to the reference response has conditional second moment $\exp(\|v\|^2/\sigma^2)\le\exp(B^2/\sigma^2)$. This follows by integrating the Gaussian shift likelihood $\exp(v^\top(Y-X\beta)/\sigma^2-\|v\|^2/(2\sigma^2))$. For any event $A$ of the design and centered response,
  $$P_{\rm raw}(A)\le P(\|v\|>B)+\exp[B^2/(2\sigma^2)]\sqrt{P_{\rm ref}(A)}.$$
  Choose $B$ to make the first term small, then the rate multiplier in G-1 to make the second term small for $A=\{o_0>K\sqrt{\log n/n}\}$. The start statistic is the same measurable function of the observed design and response, including the final response rescaling. Thus the same rate holds for raw coefficients. Theorem 2(b)'s other premises hold directly by independence, unit population variance and fixed signals. This gives an example satisfying both hypotheses in the same experiment.

**Stored simulations.** At the round-1 check the requested Engineering report, `/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/START_MASS_2026-12-01.md`, was absent. These two theoretical examples therefore support no empirical conclusion about the S1/S2/1M datasets. Even exact start masses on individual datasets describe those inputs; an asymptotic claim requires a specified sequence.
