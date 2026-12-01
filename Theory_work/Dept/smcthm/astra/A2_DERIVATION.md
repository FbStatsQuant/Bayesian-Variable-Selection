# Theorem 4 · Fixed-data Monte Carlo bounds

Round 1 maker line check, 1 December 2026. All three inequalities in joint memo A2 hold. Two sharpenings follow from the same calculation. The evidence variance is at most $T(M-1)/N$. The simultaneous PIP error is at most $M\varepsilon$, including when the memo's denominator is nonpositive. These are new derivations for the judge. The start-draw argument in (c) is already checked in W3-SAMP D.

## Frozen experiment and target

Fix any valid input, a successful potential calibration and its finite algorithm settings. Write $\pi$ for the exact posterior on the capped model space $\Omega$, $\pi_0$ for the block start, $M=\max_x\pi(x)/\pi_0(x)$, $p$ for the retained predictor count, $R,N\ge1$ for islands and particles per island. The ideal experiment has exact operations, fresh randomness, iid exact starts, multinomial resampling, and fresh independent per-offspring moves with the frozen kernels. Conditioning always precedes the final streams. For the actual procedure a potential failure bound bounds the joint event of completion and error, via W3-SAMP erratum E1 and Lemma PC. Enumeration, when used, gives the exact summaries directly.

1. Write $d=\log(\gamma_1/\gamma_0)$, $b=\max d$, $D=b-\min d$. At bridge stage $t=1,\ldots,T$ put $G_t(x)=\exp[(\phi_t-\phi_{t-1})(d(x)-b)]\in(0,1]$. The stagewise scaling leaves all normalized ancestor probabilities unchanged. The exact scaled terminal mass is
   $$c=E_{\pi_0}e^{d-b}=1/M.$$
   Indeed $\pi(x)/\pi_0(x)=e^{d(x)}/E_{\pi_0}e^d$. For the empirical population $\eta_t$, let $z_0=1$ and $z_t=z_{t-1}\eta_{t-1}(G_t)$. Then $W=\hat Z_r/Z=z_T/c$ and $e^{-D}\le z_T,c\le1$. The bounds on $z_T$ follow by multiplying the stagewise extrema.
2. The last mutation samples an augmented path for each offspring: the stage-$T$ round, all $L$ burn-in rounds and all four measured rounds, without another resampling. Its mark $h_j$ is that particle's mean of the four probabilities recorded **before** its Gibbs-$j$ draw. Then $h_j\in[0,1]$ and $\eta_T h_j=\hat p_{rj}$. Under the exact terminal law its mean is $m_j=\mathrm{PIP}_j$: conditional on the independent label order each elementary prefix preserves $\pi$, and the stationary mean of the conditional inclusion probability is $m_j$. Averaging over the four rounds preserves this identity. The four recordings can be dependent.
3. Write $K_t$ for the mutation, including the augmentation at $T$, and $Q_tf=G_t K_tf$. For any terminal function $f$ set $H_T=f$, $H_{t-1}=Q_tH_t$. The exact scaled terminal integral is $\gamma(f)=\pi_0 H_0$. In particular $\gamma(1)=c$ and $\gamma(h_j-a)=c(m_j-a)$ for every fixed $a$. Each bridge mutation before augmentation preserves its target and the factor $G_t$ changes the previous target to that target up to its normalizer. This establishes the backward-recursion identities without a mixing-rate premise.
4. Given the history $\mathcal F_{t-1}$ just before the $N$ ancestor/offspring draws, $z_t$ is known and the $N$ outputs have common law $\Phi_t(f)=\eta_{t-1}(Q_tf)/\eta_{t-1}(G_t)$ independently. This conditional independence includes the paths marked at $T$, by multinomial ancestors and independent mutations. Initially $\mathcal F_{-1}$ is trivial in the frozen experiment and $\Phi_0=\pi_0$. Hence $z_t\Phi_tH_t=z_{t-1}\eta_{t-1}H_{t-1}$ for $t\ge1$, while $z_0\Phi_0H_0=\gamma(f)$. Define $U_t(f)=z_t(\eta_t-\Phi_t)H_t$. We obtain
   $$z_T\eta_T f-\gamma(f)=\sum_{t=0}^T U_t(f),\qquad E[U_t(f)\mid\mathcal F_{t-1}]=0.$$
   In particular $E[z_t\Phi_tH_t]=\gamma(f)$, and the increments are orthogonal in $L^2$. The $T+1$ terms count initialization and $T$ multinomial offspring generations. The final measured paths are part of the last generation. Terminal rounds supply neither an extra generation nor $4N$ independent observations.

At tag `method-v3.1.1-listpip`, see `Scripts/SMC_BVS/core/cpp/v3_engine.h:120–131,182–216,230–261,269–291,299–338,342–365` for marks, independence moves, multinomial draws, frozen grid, weights preceding mutation and four-round averaging. The mathematical stream/target contracts are T12 `STATEMENT.md` §§0–2, lines 7–50, and the pre-step identity is (i.c), (ii), lines 61–64. The constant four is the number of measured rounds in the method's final experiment (T12, line 35).

## (a) Relative evidence variance

Take $f=1$. Then $H_T=1$ and $U_T=0$, so the variance has at most $T$ terms. At each $t<T$ let $m_t=z_t\Phi_tH_t$. Since $0\le z_t,H_t\le1$ and $Em_t=c$,
$$
N E[U_t^2\mid\mathcal F_{t-1}]
=z_t^2\Phi_t(H_t^2)-m_t^2\le m_t-m_t^2.
$$
Taking expectations and using $E m_t^2\ge c^2$ gives $N E U_t^2\le c(1-c)$. Sum over $t<T$ and divide by $c^2$:
$$\operatorname{Var}(W)\le T(M-1)/N\le M(T+1)/N.$$
The claimed bound is per island. For independent islands given the calibration, the pooled relative variance has the extra factor $1/R$. Per-island analysis needs no between-island independence. Also $0<W\le M$ and $EW=1$ give the cap $\operatorname{Var}(W)\le M-1$.

**Constants.** The contribution of the final generation is exactly zero. At $M=1$ the evidence is exact for every $N,T$. At $T=1$ the variance is exactly $\operatorname{Var}_{\pi_0}(\pi/\pi_0)/N$. For fixed $M>1$ this approaches $(M-1)/N$ for abstract positive weights taking values $a,M$ with mean one as $a\downarrow0$ (the probability of $M$ is $(1-a)/(M-a)$). This checks sharpness for the generic one-stage weight inequality. It makes no extremal claim about the regression targets or the dependence on $T>1$.

## (b) Simultaneous evidence and PIP errors

If the terminal $f$ takes values in $[l,u]$ with $l\le0\le u$ and $u-l=1$, every $H_t$ stays in that interval (Markov averaging followed by multiplication by $G_t\le1$). For $f=1$ use $[0,1]$. Conditional Hoeffding's lemma on the $N$ independent offspring gives $E[\exp(\lambda U_t)\mid\mathcal F_{t-1}]\le \exp(\lambda^2 z_t^2/(8N))\le\exp(\lambda^2/(8N))$. Iterate, apply exponential Markov and minimize over $\lambda>0$. For $v>0$ each one-sided tail of $z_T\eta_T f-\gamma(f)$ is bounded by
$$\exp[-2Nv^2/(T+1)].$$
The constant uses the conditional **range width** of one, and would be lost by treating the absolute increment bound as a symmetric range of width two.

**Memo form.** Apply both tails at $v=\varepsilon=\sqrt{(T+1)\log(2R(p+1)/\alpha)/(2N)}$ to $f=1$ and $f=h_j-m_j$. A union bound gives, on an event of probability at least $1-\alpha$, for each island $|z_T-c|\le\varepsilon$ and $z_T|\hat p_{rj}-m_j|\le\varepsilon$ for all $j$. Dividing the first by $c=1/M$ gives the relative evidence bound $M\varepsilon$. In the second, $z_T\ge c-\varepsilon$ gives $M\varepsilon/(1-M\varepsilon)$ when $M\varepsilon<1$. Alternatively $z_T\ge e^{-D}$ gives $e^D\varepsilon$ unconditionally, with $M\le e^D$ for evidence. Taking arithmetic means preserves simultaneous bounds on primary PIPs and evidence. The algorithm averages island PIPs themselves.

**Stronger statement using the two PIP tails directly.** Fix $s>0$. For an upper error $\hat p_{rj}-m_j>s$, take $a=m_j+s$ whenever $a<1$ (otherwise the event is empty). The terminal function $h_j-a$ is in $[-a,1-a]$ of width one containing zero, and $\gamma(h_j-a)=-cs$. Since $z_T>0$, the upper error implies $z_T\eta_T(h_j-a)>0$, an upward deviation greater than $cs$ from its exact integral. For the lower error use $a=m_j-s$ when $a>0$, with exact integral $cs$ and a downward deviation greater than $cs$. Thus each possible tail has bound $\exp[-2N(s/M)^2/(T+1)]$. Set $s=M\varepsilon$ and take the union with both evidence tails at $v=\varepsilon$. With probability at least $1-\alpha$,
$$
\max_{r\le R}\max\!\left\{\left|\hat Z_r/Z-1\right|,\max_{j\le p}|\hat p_{rj}-m_j|\right\}\le M\varepsilon .
$$
The same bound holds after averaging. This proof gives the statement on its own simultaneous event. It does not require a deterministic lower bound on the sampled denominator. The log factor pays for protecting all islands and coordinates without any independence between tests. It can be conservative for the pooled quantities. Conditional independence *within* offspring generations remains essential to this proof. Sharp constants for the full algorithm are open here.

## (c) Discovery of the exact highest-posterior model

Fix the exact maximizing model $S^\dagger$ using the engine's deterministic tie rule. In each island there are $N$ iid initial start draws and one fresh $\pi_0$ independence proposal for each particle in each of the $T+L+4$ rounds. Every such proposal is evaluated before the acceptance decision. Hence, conditionally on calibration and with independent island streams, the probability of no hit **by these draws** is exactly $(1-\pi_0(S^\dagger))^{D_*}$, $D_*=RN(T+L+5)$. Rejections, other kernels and searches cannot remove a previously scored model. Thus
$$
P(S^\dagger\text{ never scored})\le(1-\pi_0(S^\dagger))^{D_*}
\le e^{-D_*\pi_0(S^\dagger)}
\le e^{-D_*\pi(S^\dagger)/M}.
$$
The last step uses the particular model's start mass lower bound. The first inequality may be strict, and $(1-a)^d\le e^{-da}$ is conservative for $a>0$. The count $D_*$ is exact for the prescribed independent start draws. The factor $R$ needs joint independence of these draws across islands (conditional independence of entire islands suffices). With dependent islands, the one-island exponent remains available. On delivery, the ledger selects $S^\dagger$ once it has been scored. Sources: W3-SAMP `lemmas/D_theorem.md` §§1–3, `PC_completed.md` (iii), T12 §1; tagged engine lines 182–192, 201–216 and 283–292.

## Short proof idea for readers

Fix the data and pilot so the remaining randomness comes from the final particles. Scale every incremental weight to at most one. At each stage, ask what the remaining algorithm will record from each current particle. The error in this prediction is a sum of conditionally centered sample averages, one for each generation. Their variances add for evidence, and boundedness controls the probability of a large error for every inclusion probability. The exact scaled evidence is $1/M$, which explains the overlap factor. For the best model it suffices to count the independent start proposals, including the rejected ones.

For the fixed-data, fixed-grid limit (fixed $R,p,L$), these exponential tails at every fixed positive tolerance are summable in $N$. Borel–Cantelli gives almost-sure convergence on any common coupling and eventual agreement of the MPM if all exact PIPs avoid $1/2$. The discovery bound gives eventual discovery of the tie-winning HPM. These arguments do not by themselves establish a central limit theorem.
