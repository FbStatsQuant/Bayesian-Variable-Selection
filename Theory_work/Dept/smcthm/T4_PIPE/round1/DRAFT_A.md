# Theorem 4. Monte Carlo error of the SMC-BVS sampler

## Changes to the statement

All four finite-particle conclusions and their constants hold as written. “Any data set” means any valid input to the method, conditional on a successful frozen calibration. In Remark 4.1 only the final particle count varies. The root-$N$ rate is in probability, and the almost-sure conclusions hold on every common coupling of the runs. The reduction to the classical inclusion-probability central limit theorem is given below. The two stored-run observations accompanying part 1 appear under Checks, where their evidence lower bound is derived.

## Setting

**Target and start.** Fix finite raw data with $n\ge3$, a nonconstant response and $p\ge1$ retained nonconstant columns. Center and scale each retained column and the response to squared norm $n-1$. Put $K=\min(p,\lfloor n/2\rfloor)$ and $\Omega=\{S\subseteq[p]:|S|\le K\}$. Write $m(S)$ for the method's marginal likelihood. Explicitly, with $G=X_S^\top X_S$, $z=X_S^\top y$, $H=I+(n+1)G$, $a=b=0.01$ and $\nu=a+n/2$, it is
$$
m(S)=\frac{(2b)^a\Gamma(\nu)}{\pi^{n/2}\Gamma(a)}
 \left(\frac{\det(I+G)}{\det H}\right)^{1/2}
 (2b+y^\top y-nz^\top H^{-1}z)^{-\nu}.
$$
Empty determinants equal one and the empty quadratic correction is zero. The residual quadratic is the minimum over $v$ of $\|y-X_Sv\|^2+(\|X_Sv\|^2+\|v\|^2)/n$, by completing the square. Thus each $m(S)$ is positive and finite even for a rank-deficient design. Put $w(k)=[2\binom{2p-1}{k}]^{-1}$ and $\varpi(S)=w(|S|)/\sum_{k=0}^K\binom pk w(k)$. The exact evidence and posterior are $Z=\sum_\Omega\varpi(S)m(S)$ and $\pi(S)=\varpi(S)m(S)/Z$. Write $m_j=\sum_{S\ni j}\pi(S)$ for the exact inclusion probability.

Fix the block partition $C_1,\ldots,C_J$, the symmetric neighbor graph $\mathcal N$, and $B=\min(\lfloor\sqrt n\rfloor,\lfloor\sqrt p\rfloor,16)$. For $U\subseteq C_b$ use the table $r_b(U)=m(U)/m(\varnothing)$. With $\mathrm{BF}(S)=m(S)/m(\varnothing)$ set
$$
\gamma_0(S)=\varpi(S)\prod_b r_b(S\cap C_b),\qquad
d(S)=\log\mathrm{BF}(S)-\sum_b\log r_b(S\cap C_b),\qquad
\gamma_\xi(S)=\gamma_0(S)e^{\xi d(S)} .
$$
Let $\bar Z_\xi=\sum_\Omega\gamma_\xi$, $q_\xi=\gamma_\xi/\bar Z_\xi$, and extend $\gamma_\xi$ by zero off $\Omega$. Then $\pi_0=q_0$ has full support, $q_1=\pi$, and $m(\varnothing)\bar Z_1=Z$.

The block sampler draws exactly from $\pi_0$. Indeed put $e_b(j)=\sum_{|U|=j,\,U\subseteq C_b}r_b(U)$ and $F_0(k)=\mathbf1\{k=0\}$. Recursively $F_b(k)=\sum_j e_b(j)F_{b-1}(k-j)$ for $0\le k\le K$, with out-of-range entries zero. The sum counts products of table entries for all size-$k$ configurations of the first $b$ blocks, by splitting on the last block size. Therefore $D_0=\sum_{k=0}^K w(k)F_J(k)$ divided by the prior normalizer is $\bar Z_0$. Draw $k$ with probabilities $w(k)F_J(k)/D_0$. Starting with $s_J=k$, choose $j_b$ backwards with probability $e_b(j_b)F_{b-1}(s_b-j_b)/F_b(s_b)$ and put $s_{b-1}=s_b-j_b$. Every reachable denominator is positive. Draw each block subset of the chosen size with probabilities $r_b(U_b)/e_b(j_b)$. Multiplication cancels the successive $F_b$'s and the $e_b$'s, leaving $w(k)\prod_b r_b(U_b)/D_0=\pi_0(\bigcup_bU_b)$. Fresh uniforms make repeated calls independent.

**One move round.** Each particle draws a fresh state-independent uniform permutation of $p+B+2$ labels and executes each once at its current temperature $\xi$.

- Gibbs label $j$ sets the inclusion bit to a Bernoulli draw with probability
  $o_j(S,\xi)=\gamma_\xi(S\cup\{j\})/[\gamma_\xi(S\cup\{j\})+\gamma_\xi(S\setminus\{j\})]$. An infeasible addition has probability zero.
- The uniform swap chooses $i$ uniformly in $S$ and $\ell$ uniformly outside $S$, proposing $S'=(S\setminus\{i\})\cup\{\ell\}$. At size zero or $p$ it stays. Otherwise it accepts with probability $\min(1,\gamma_\xi(S')/\gamma_\xi(S))$.
- Each of the $B$ neighbor-swap labels chooses $i$ uniformly in $S$ and $\ell$ uniformly in $\mathcal N(i)\setminus S$. If either selection is empty it stays. Otherwise the preceding swap acceptance ratio is multiplied by $|\mathcal N(i)\setminus S|/|\mathcal N(\ell)\setminus S'|$ before taking the minimum with one.
- The independence label draws a fresh $S'\sim\pi_0$, scores it, and accepts with probability $\min(1,e^{\xi[d(S')-d(S)]})$. Rejection at any Metropolis step keeps the old state.

**Invariance.** Grouping models by $S\setminus\{j\}$, the Gibbs step preserves the mass of each group and draws exactly its conditional bit under $q_\xi$. For any of the three Metropolis moves with proposal $P$, the off-diagonal accepted flow from $S$ to $S'$ equals $\min\{q_\xi(S)P(S,S'),q_\xi(S')P(S',S)\}$: the uniform swap is symmetric, the neighbor-swap forward and reverse probabilities are $1/(|S|\,|\mathcal N(i)\setminus S|)$ and $1/(|S|\,|\mathcal N(\ell)\setminus S'|)$, and the independence move has proposal ratio $\pi_0(S)/\pi_0(S')$. The neighbor reverse candidate set contains $i$ by symmetry. Thus the stated acceptance formulas give symmetric flow, including self-loops on the diagonal. Summing over starting states proves invariance. Every fixed permutation and every fixed prefix therefore preserve $q_\xi$, by successive application. Averaging over independent permutations gives invariance for the full round.

**Final run.** Fix a successful calibration, including the partition, graph, launch tier, grid $0=\xi_0<\cdots<\xi_T=1$, integers $N,R\ge1$ and $L\ge0$, and any inherited search information. It is chosen before and independently of final randomness. The probability space uses exact arithmetic for scores, start tables, weights, probabilities, marks and comparisons, fresh ideal uniforms for each operation, and a potential run continued through all its rounds. This idealizes the program's floating-point calculations and serial pseudorandom streams. Conditional on their entering states, particles use separate fresh move randomness. If islands are called independent, this is conditional on the frozen calibration.

1. Draw and score $N$ independent particles from $\pi_0$. Initialize the island evidence to $m(\varnothing)\bar Z_0$. There is no stage-zero move.
2. At stage $t=1,\ldots,T$ assign $w_i=\exp[(\xi_t-\xi_{t-1})d(S_i)]$ to the current particles. First multiply the evidence by $\sum_iw_i/N$. Then draw $N$ independent ancestors with replacement, each with probabilities $w_i/\sum_k w_k$. Move each offspring for one round at $\xi_t$.
3. After the stage-$T$ move, perform $L$ further burn-in rounds and four measured rounds at temperature one, without further weighting or resampling. In measured round $u$ record $o_j(Y^i_{uj},1)$ immediately before particle $i$ draws its Gibbs-$j$ bit. The island outputs are the final evidence $\hat Z_r$ and $\hat p_{rj}=(4N)^{-1}\sum_{i,u}o_j(Y^i_{uj},1)$.
4. The reported $\hat Z$ and $\hat p_j$ are the arithmetic means of the respective island outputs. The engine stores the logarithm of the pooled evidence. The primary median model is $\widehat{\mathrm{MPM}}=\{j:\hat p_j>1/2\}$ with exact counterpart $\mathrm{MPM}=\{j:m_j>1/2\}$. The reported $\widehat{\mathrm{HPM}}$ maximizes $\log[\varpi(S)m(S)]$ over models scored, including cached scores, rejected independence proposals, and models supplied by other search steps. Exact ties favor smaller size and then lexicographically smaller original-index lists. Define $\mathrm{HPM}$ by the same order over $\Omega$. Search and score storage do not feed back into particle transitions. The bounds concern the primary PIPs. The separately reported list PIPs use a posterior renormalized on the retained store.

**Implementation references.** Production tag `method-v3.1.1-listpip` (`7100bb3b`) uses four final islands and four measured rounds. $R$ and $N$ here allow repetitions and particle counts for the same island law. In `Scripts/SMC_BVS/core/`, see `cpp/v3_score.h` (`Scorer`), `cpp/v3_start.h` (`draw_pi0`), `cpp/v3_engine.h` (`eval`, `step_gibbs`, `step_uswap`, `step_nswap`, `step_indep`, `one_round`, `resample`, `run_island_s`), `cpp/v3_core.cpp` (`cpp_final_run` supplies fresh starts), `cpp/v3_ledger.h` (`Ledger::event`), and `v3_run.R` (`v3_run_settings`, `v3_assemble_final`). The exact-enumeration branch computes the target sums directly. For resource guards, couple the potential and guarded experiments using the same final uniforms. On every path delivering complete output, the values agree step by step under the same arithmetic idealization. Hence a potential-run failure probability $b$ bounds the joint probability of delivery and failure. Conditioning on delivery or a final diagnostic can select trajectories.

## Theorem 4

For every fixed valid data set and frozen calibration above, let
$$
M=M_n=\max_{S\in\Omega}\frac{\pi(S)}{\pi_0(S)}.
$$
It is finite. Its value is at least one since the ratio has $\pi_0$-mean one, with equality only when the two laws agree at every model.

1. **Unbiasedness and coverage.** $\mathbb E\hat Z_r=\mathbb E\hat Z=Z$ and $\mathbb E[\hat Z_r\hat p_{rj}]=Zm_j$ for every $r,j$. In particular $\mathbb P(\hat Z/20>Z)\le0.05$. This one-sided guarantee permits substantial underestimation.
2. **Evidence variance.** $\operatorname{Var}(\hat Z_r/Z)\le T(M-1)/N$. For independent islands, $\operatorname{Var}(\hat Z/Z)\le T(M-1)/(RN)$.
3. **Simultaneous errors.** For $0<\alpha<1$, put $\varepsilon=\sqrt{(T+1)\log(2R(p+1)/\alpha)/(2N)}$. With probability at least $1-\alpha$, every $r,j$ satisfies $|\hat Z_r/Z-1|\le M\varepsilon$ and $|\hat p_{rj}-m_j|\le M\varepsilon$. On this event the same bounds hold for the pooled estimates. If $M\varepsilon<\min_j|m_j-1/2|$, the two median models agree on this event.
4. **Scored models.** For independent islands, $D=RN(T+L+5)$ and each $S\in\Omega$,
   $$
   \mathbb P(S\text{ is never scored})\le(1-\pi_0(S))^D
      \le \exp\{-D\,\pi(S)/M\}.
   $$
   Taking $S=\mathrm{HPM}$ bounds $\mathbb P(\widehat{\mathrm{HPM}}\ne\mathrm{HPM})$.

**Remark 4.1.** Hold the data, the grid, $R,L$, and all calibration and kernel settings other than the final $N$ fixed. As $N\to\infty$, the pooled relative evidence error and maximum absolute primary PIP error are $O_{\mathbb P}(N^{-1/2})$ and converge to zero almost surely on any common coupling. Almost surely the reported HPM equals the exact tie-winning HPM for all sufficiently large $N$. The same holds for the MPM if every $m_j\ne1/2$. For a single island the vector $\sqrt N(\hat p_{rj}-m_j)_{j=1}^p$ has a centered Gaussian limit, possibly singular. With independent islands the pooled vector has the corresponding Gaussian limit with covariance divided by $R$.

## Proof

### Scaled evidence and the terminal observation

Write $\Delta_t=\xi_t-\xi_{t-1}$, $b_*=\max_\Omega d$ and $G_t(S)=\exp[\Delta_t(d(S)-b_*)]$. Then $0<G_t\le1$, and scaling all weights of one stage by the same constant preserves ancestor probabilities. With $\eta_t$ the empirical law after generation $t$ (augmented at $T$ below), set $z_0=1$ and $z_t=z_{t-1}\eta_{t-1}(G_t)$. All $z_t\in(0,1]$. The sample and exact terminal masses on this scale are
$$
z_T=\frac{\hat Z_r}{m(\varnothing)\bar Z_0 e^{b_*}},\qquad
c=\pi_0(e^{d-b_*})=\frac{\bar Z_1}{\bar Z_0 e^{b_*}}=\frac1M,
\qquad \frac{\hat Z_r}{Z}=\frac{z_T}{c}.
$$
Indeed the removed factors multiply to $e^{b_*}$ as $\sum_t\Delta_t=1$, and $\pi(S)/\pi_0(S)=e^{d(S)}\bar Z_0/\bar Z_1$.

Write $K_t$ for one round at $\xi_t$ for $t<T$. Define $K_T(x,\cdot)$ on the finite space of paths obtained by applying the last bridge round, $L$ burn-in rounds and all four measured rounds from ancestor state $x$. A path retains the label orders and states, so its coordinate mark $h_j$ is the mean of its four recorded values. For its empirical law $\eta_T$, $\eta_T h_j=\hat p_{rj}$. Set $\rho=\pi K_T$. Given a path's orders, an entering state of law $\pi$ still has law $\pi$ immediately before each measured label, by the prefix invariance proved above and independence of the orders. For $Y\sim\pi$, $o_j(Y,1)$ is the posterior inclusion probability conditional on $Y\setminus\{j\}$. Summing over these groups gives $\pi(o_j)=m_j$, including groups with infeasible additions. Consequently $0\le h_j\le1$ and $\rho h_j=m_j$. No independence of recordings on the same path is used.

### Conditional sampling decomposition

For a terminal function $f$ set $H_T=f$ and $H_{t-1}=Q_tH_t$, where $(Q_tg)(x)=G_t(x)\int K_t(x,dy)g(y)$. Write $q_t=q_{\xi_t}$ in this proof. Directly from the bridge definition,
$$
q_{t-1}(dx)G_t(x)=a_t q_t(dx),\qquad
a_t=e^{-b_*\Delta_t}\bar Z_{\xi_t}/\bar Z_{\xi_{t-1}} .
$$
For $t<T$, $q_tK_t=q_t$. At $t=T$, $q_TK_T=\rho$. Iterating the preceding identities gives
$$
\Gamma(f):=\pi_0H_0=\Big(\prod_{t=1}^T a_t\Big)\rho(f)=c\rho(f).
\tag{1}
$$

Let $\mathcal F_t$ be the history through generation $t$ of this island, including its terminal paths at $T$, with $\mathcal F_{-1}$ trivial after fixing the calibration. Put $\Phi_0=\pi_0$. Conditional on $\mathcal F_{t-1}$ at stage $t\ge1$, the $N$ offspring are independent with common law
$$
\Phi_t(g)=\frac{\eta_{t-1}(Q_tg)}{\eta_{t-1}(G_t)} .
$$
In fact each independently chooses an ancestor from the same weighted list and then applies its own mutation randomness. Even repeated choices of the same ancestor give independent conditional draws by this construction. The $T$th draw includes the entire subsequent path. At $0$ the claim is the iid start law.

For $0\le t\le T$ put $U_t=z_t(\eta_t-\Phi_t)H_t$. The multiplier $z_t$ is known before generation $t$. Hence $\mathbb E[U_t\mid\mathcal F_{t-1}]=0$. Also $z_t\Phi_t H_t=z_{t-1}\eta_{t-1}H_{t-1}$ at $t\ge1$, and $z_0\Phi_0H_0=\Gamma(f)$. Summing the differences gives, at every $s\le T$,
$$
 z_s\eta_s H_s-\Gamma(f)=\sum_{t=0}^s U_t.
\tag{2}
$$
Thus $\mathbb E[z_s\eta_sH_s]=\Gamma(f)=\mathbb E[z_s\Phi_sH_s]$. All variables are bounded for fixed $f$, and for $t<u$ the equality $\mathbb E[U_tU_u]=\mathbb E[U_t\mathbb E(U_u\mid\mathcal F_{u-1})]=0$ proves orthogonality.

**Part 1.** Take $s=T$ in (2), first with $f=1$, then with $f=h_j$. Equation (1) gives $\mathbb E z_T=c$ and $\mathbb E[z_T\hat p_{rj}]=c m_j$. Multiply by $Z/c$ to recover the evidence units. Linearity yields the pooled evidence identity for every $R$. Since $\hat Z$ is nonnegative, $Z=\mathbb E\hat Z\ge20Z\,\mathbb P(\hat Z>20Z)$. This proves the coverage claim. In particular, the weighted identity implies $\mathbb E\hat p_{rj}-m_j=-\operatorname{Cov}(\hat Z_r,\hat p_{rj})/Z$, which permits bias in the primary PIP.

**Part 2.** For $f=1$, $0\le H_t\le1$ by backward induction and $U_T=0$ identically. For $0\le t<T$ write $v_t=z_t\Phi_tH_t$. Conditional independence and centering give
$$
 N\mathbb E[U_t^2\mid\mathcal F_{t-1}]
  =z_t^2\Phi_t(H_t^2)-v_t^2\le v_t-v_t^2 .
$$
Here $z_t^2H_t^2\le z_tH_t$ pointwise. By (2), $\mathbb E v_t=c$, so $\mathbb E(v_t^2)\ge c^2$ by nonnegative variance. Orthogonality in (2) now gives $\operatorname{Var}(z_T)\le T c(1-c)/N$. Divide by $c^2$ to obtain $T(M-1)/N$. For independent islands variances of their sum add, and division by $R^2$ gives the second bound.

**Part 3.** Suppose $f$ lies in $[l,l+1]$ with $l\le0\le l+1$. Each $H_t$ lies there too: $K_t$ averages over the interval, and $G_t\in(0,1]$ multiplies toward zero. We give the conditional exponential bound explicitly. For a bounded variable $X$ in an interval of length $w$, let $\psi(\lambda)=\log\mathbb E e^{\lambda(X-\mathbb EX)}$. Its second derivative is the variance under the probability law tilted by $e^{\lambda X}$, by twice differentiating the finite sum. This variance is at most the tilted mean squared distance from the interval midpoint, at most $w^2/4$. Since $\psi(0)=\psi'(0)=0$, integration yields $\psi(\lambda)\le\lambda^2w^2/8$ for every real $\lambda$. The same proof applies to each fixed conditional law.

Given $\mathcal F_{t-1}$, $U_t$ is the sum of $N$ independent centered variables each of range width at most $z_t/N$. Multiplying their exponential bounds gives $\mathbb E[e^{\lambda U_t}\mid\mathcal F_{t-1}]\le e^{\lambda^2/(8N)}$. Iterating conditional expectations in (2) bounds the moment generating function of $E_f=z_T\eta_Tf-\Gamma(f)$ by $e^{(T+1)\lambda^2/(8N)}$. For $v>0$, on $\{E_f\ge v\}$, $e^{\lambda E_f}\ge e^{\lambda v}$ for $\lambda>0$. Taking expectations and choosing $\lambda=4Nv/(T+1)$ therefore gives
$$
 \mathbb P(E_f\ge v)\le e^{-2Nv^2/(T+1)},\qquad
 \mathbb P(E_f\le-v)\le e^{-2Nv^2/(T+1)} .
\tag{3}
$$
The second inequality follows by applying the first to $-f$.

For $f=1$, each relative evidence tail at tolerance $u>0$ is bounded by (3) at $v=cu$. For the upper PIP error take $a=m_j+u$. If $a\ge1$, $\hat p_{rj}>a$ is impossible. Otherwise $f=h_j-a$ lies in $[-a,1-a]$ containing zero, and $\Gamma(f)=-cu$. Since $z_T>0$, $\hat p_{rj}>a$ implies $z_T\eta_Tf>0$, hence $E_f>cu$. For the lower error take $a=m_j-u$. If $a\le0$, $\hat p_{rj}<a$ is impossible. Otherwise the same interval applies and $\Gamma(f)=cu$, so $\hat p_{rj}<a$ implies $E_f<-cu$. This proves the bound on each PIP tail without replacing a random denominator by its mean.

Let $A_N$ be the maximum over islands of the relative absolute evidence error and all absolute PIP errors. Adding the $2R(p+1)$ tail probabilities gives
$$
\mathbb P(A_N>u)\le 2R(p+1)\exp\!\left\{-\frac{2Nu^2}{M^2(T+1)}\right\}.
\tag{4}
$$
At $u=M\varepsilon$ the right side is $\alpha$. The absolute error of an arithmetic average is at most the largest absolute error of its summands. If all errors are strictly smaller than the minimum distance to $1/2$, each pooled and exact PIP lies on the same side of the threshold, proving the MPM assertion.

**Part 4.** For each island particle there is one start draw and exactly one independence proposal in each of $T$ bridge rounds, $L$ burn-in rounds and four measured rounds, including the stage-$T$ round in $T$ only. Their total over all islands is $D$. Conditional on all earlier draws, each candidate has the fixed law $\pi_0$ and is scored even if its move is rejected. With independent islands, iterating the no-hit probability thus gives $(1-\pi_0(S))^D$ for missing $S$ in these draws. A miss by all score sources implies this miss. Also $1-x\le e^{-x}$ for $x\ge0$ (the difference has value zero at zero and derivative $1-e^{-x}\ge0$), and $\pi_0(S)\ge\pi(S)/M$. This proves the two inequalities. Once the global tie winner has been scored, the running best equals it, since no feasible model precedes it in the score order.

### Proof of Remark 4.1

With $u=x/\sqrt N$, (4) gives a bound that tends to zero as $x\to\infty$, uniformly in $N$. This proves the stated stochastic rate. At each fixed $u>0$, (4) is summable over $N$. On any coupling, the probability of a violation at some $N\ge k$ is at most the sum of the tail probabilities over $N\ge k$, which tends to zero with $k$. Apply this at $u=1/m$ for all positive integers $m$ and intersect the resulting probability-one events. This gives $A_N\to0$ almost surely, hence convergence of the pooled quantities. A strictly positive MPM margin is eventually larger than $A_N$. For the HPM, the no-hit bound of part 4 is also summable because $\pi_0(\mathrm{HPM})>0$. Even if islands are dependent the one-island bound suffices, since the run scores every model scored by its first island. The same tail-sum argument gives eventual HPM agreement.

For the PIP central limit theorem, use the mutation, correction, selection order in Nicolas Chopin (2004), “Central limit theorem for sequential Monte Carlo methods and its application to Bayesian inference,” *Annals of Statistics* 32, 2385–2411, DOI 10.1214/009053604000000698, §§2.1–2.3, algorithm on pp. 4–5 and Theorem 1 on pp. 7–8 of the IMS electronic reprint. The relevant conclusion is the first, weighted estimate in Theorem 1. [Full text](https://arxiv.org/pdf/math/0508594)

Index that algorithm by $s=0,\ldots,T$. At $s=0$, draw iid from $q_0$, correct to $q_1$ with weights proportional to $G_1$, and select multinomially. At $1\le s<T$, mutate with $K_s$. Its proposal law under the preceding exact target is $q_sK_s=q_s$, so the correction to $q_{s+1}$ has density $G_{s+1}/a_{s+1}$. Then select multinomially again. This gives exactly the engine's selections and intervening moves. At $s=T$, take the mutation to be the augmented $K_T$; its proposal and target both equal $\rho$. Its correction weight is one, so its weighted estimate of $h=(h_1,\ldots,h_p)$ is exactly the reported island vector before any further selection. The paper's final selection may be appended for its theorem without affecting this estimate. Every normalized density ratio is bounded on its finite support, including the constant terminal ratio. Multiplication by such a ratio and conditional expectation preserve boundedness, hence the unit function and $h$ satisfy the recursive moment conditions in (6) of the cited theorem. Its Gaussian centering is $\rho h=(m_1,\ldots,m_p)$. Denote its covariance by $V$. For independent islands the joint law converges to that of $R$ independent copies of this Gaussian: on each product of Gaussian continuity rectangles the probabilities factor for every $N$ and converge to the product of their limits. These rectangles suffice, since on a large box any bounded continuous test of the mean can be uniformly approximated by a step function on a fine rectangle grid, and the marginal convergence bounds the probability outside the box by a sum of arbitrarily small tails. Grid faces can be chosen to avoid marginal atoms, also for singular $V$. The mean of the limiting independent Gaussians is centered Gaussian with covariance $V/R$.

## Checks

- With $T=1$, $\hat Z_r/Z=N^{-1}\sum_i\pi(S_i)/\pi_0(S_i)$ exactly, before any resampling. Its variance is $\operatorname{Var}_{\pi_0}(\pi/\pi_0)/N$. If $M=1$, all incremental weights are constant on $\Omega$ and the evidence is exact at every $N,T$, agreeing with the zero variance bound.
- An elementary one-step example shows what unbiasedness permits. On a two-state space let the first state have start mass $\delta$ and posterior mass $1-\delta$, with $0<\delta<1/2$. For $R=N=T=1$, the relative evidence equals $\delta/(1-\delta)$ with probability $1-\delta$ and $(1-\delta)/\delta$ with probability $\delta$. Its expectation is exactly one. This checks the interpretation of a one-sided guarantee for positive importance weights.
- For a stored set $\mathcal T$ of distinct models, $Z_{\mathcal T}=\sum_{S\in\mathcal T}\varpi(S)m(S)\le Z$ on every run. For any reference model $S_*$ the difference between the logs of $\varpi(S_*)m(S_*)/\hat Z$ and $\varpi(S_*)m(S_*)/Z_{\mathcal T}$ equals $\log(Z_{\mathcal T}/\hat Z)$. The rounded logs in the Engineering start-mass report give $2.262-(-1.334)=3.596$ for S2_090 replicate 2 ($n=100$, $p=1000$), and $-0.165-(-1.225)=1.060$ for the shuffled million-column SNR 1.5 run. Thus $Z/\hat Z$ was at least about $36.45$ and $2.89$, respectively, on the recorded score scale. These comparisons use the list lower bound and the raw evidence, independently of any posterior-mass estimate. [Engineering report, §1](../../inputs/START_MASS_2026-12-01.md)
- The last generation adds zero evidence variance but contributes a random PIP mark. Counting $4N$ conditionally independent PIP observations would discard the dependence between rounds on one path. For discovery, the hit count includes every independence candidate even on rejection. Additional scores can only reduce the actual miss probability. In particular, a data set with a tied HPM requires following the ledger's specified tie order, while a PIP tied at one half has no positive threshold margin.

## Open points

All four claims and Remark 4.1 are proved for the stated ideal experiment. The production correspondence above is for v3.1.1. The million-column run is an empirical illustration from a separate engine. A finite-precision theorem, including the latter engine's quantized PIP recordings, would require a separate error analysis. The present bounds require no mixing estimate.

## Unreachable sources

None. The sole external theorem used for the sampler is available in the linked full text. The finite-particle bounds and almost-sure limits were derived above.
