# Theorem 4 · Phase 2, round 1 · Prover A

## Score and prior formulas

Let $X_S$ contain the retained standardized columns in $S$, and let $y$ be the standardized response. Each column and the response have squared norm $n-1$. For $G=X_S^\top X_S$, $z=X_S^\top y$, $H=I+(n+1)G$, $a_0=b_0=0.01$ and $\nu=a_0+n/2$, set
$$
m(S)=\frac{(2b_0)^{a_0}\Gamma(\nu)}{\pi^{n/2}\Gamma(a_0)}
\left(\frac{\det(I+G)}{\det H}\right)^{1/2}(2b_0+Q_S)^{-\nu},
\qquad Q_S=y^\top y-nz^\top H^{-1}z .
$$
Here $\pi$ in the numeric prefactor is the circle constant. Empty determinants equal one and $Q_\emptyset=y^\top y$. For $K=\min(p,\lfloor n/2\rfloor)$ the normalized prior assigns each feasible model the weight
$$
w(k)=\frac{1}{2\binom{2p-1}{k}},\qquad
C_K=\sum_{k=0}^K\binom pk w(k),\qquad
\varpi(S)=\frac{w(|S|)}{C_K}.
$$
The data give the blocks and symmetric neighbour graph. The method uses $B=\min(\lfloor\sqrt n\rfloor,\lfloor\sqrt p\rfloor,16)$. The following setting and theorem reproduce the approved text. The formulas above and Lemma 0 below supply the details referenced in that text.

## 1. Statement

### 1.1 Setting

Fix a finite data matrix and response with $n\ge3$, a non-constant response and $p\ge1$ retained non-constant predictors. Let $K=\min(p,\lfloor n/2\rfloor)$ and $\Omega=\{S\subseteq[p]:\lvert S\rvert\le K\}$. On $\Omega$ let $m(S)>0$ be the method's marginal likelihood and $\varpi(S)>0$ its normalised size prior (formulas: THM4.md §1.1, unchanged). The exact quantities are
$$Z=\sum_{S\in\Omega}\varpi(S)m(S),\qquad \pi(S)=\Pi(S\mid D_n)=\frac{\varpi(S)m(S)}{Z},\qquad \mathrm{PIP}_j=\sum_{S\ni j}\pi(S),$$
$\mathrm{MPM}=\{j:\mathrm{PIP}_j>1/2\}$, and $\mathrm{HPM}$, the model that maximises $\pi$ (ties: smaller size, then lexicographic order; the resulting total order is $\succ$).

For the method's block partition $(C_b)$ of $[p]$ put $r(U)=m(U)/m(\emptyset)$,
$$\gamma_0(S)=\varpi(S)\prod_br(S\cap C_b),\qquad \bar Z_0=\sum_{S\in\Omega}\gamma_0(S),\qquad \pi_0=\gamma_0/\bar Z_0,\qquad d(S)=\log r(S)-\sum_b\log r(S\cap C_b),$$
and $q_\varphi\propto\gamma_0e^{\varphi d}$ for $\varphi\in[0,1]$. Then $q_0=\pi_0$, $q_1=\pi$, $Z=m(\emptyset)\bar Z_0\,\pi_0(e^d)$, and
$$M_n:=\max_{S\in\Omega}\frac{\pi(S)}{\pi_0(S)}=\frac{e^{\max d}}{\pi_0(e^d)}\in[1,\infty).$$
$M_n$ is the largest factor by which the start law under-weights a model. $\mu(f)$ is the mean of $f$ under $\mu$. Exact draws from $\pi_0$ are made by the backward sampler of Lemma 0 (THM4.md §1.1; the label is kept).

**The sampler.** A frozen calibration is a grid $0=\xi_0<\dots<\xi_T=1$ with $T\ge1$, and integers $N\ge1$, $L\ge0$. Put $G_t=e^{(\xi_t-\xi_{t-1})d}$. There are $R\ge1$ islands. Each island:
1. starts with $N$ draws $X_0^1,\dots,X_0^N$ from $\pi_0$ and the evidence value $m(\emptyset)\bar Z_0$;
2. at stage $t=1,\dots,T$ multiplies its evidence by $N^{-1}\sum_lG_t(X_{t-1}^l)$, draws $N$ ancestors multinomially with probabilities proportional to $G_t(X_{t-1}^k)$, and moves each resampled particle by one round at temperature $\xi_t$, which gives $X_t^1,\dots,X_t^N$;
3. then makes $L$ burn-in rounds and four measured rounds at temperature one, with no resampling.

**The moves.** Let $\gamma_\varphi=\gamma_0e^{\varphi d}$ on $\Omega$ and $\gamma_\varphi=0$ outside. A round at temperature $\varphi$ applies the following $p+B+2$ steps, each once, in an order drawn uniformly among all orders without looking at the state.
- (i) *Gibbs $j$*, for each $j\in[p]$: move to $S\cup\{j\}$ with probability $o_j(S,\varphi)=\gamma_\varphi(S\cup\{j\})/\{\gamma_\varphi(S\cup\{j\})+\gamma_\varphi(S\setminus\{j\})\}$ and to $S\setminus\{j\}$ otherwise.
- (ii) *Uniform swap*: if $\lvert S\rvert\in\{0,p\}$ stay; otherwise draw $j$ uniformly in $S$ and $l$ uniformly outside $S$, propose $S'=S\setminus\{j\}\cup\{l\}$ and accept with probability $1\wedge\gamma_\varphi(S')/\gamma_\varphi(S)$.
- (iii) *Neighbour swap*, $B$ times, on a symmetric graph with neighbourhoods $N(\cdot)$: if $S=\emptyset$ stay; otherwise draw $j$ uniformly in $S$; if $N(j)\setminus S=\emptyset$ stay; otherwise draw $l$ uniformly in $N(j)\setminus S$, propose $S'=S\setminus\{j\}\cup\{l\}$ and accept with probability $1\wedge\dfrac{\gamma_\varphi(S')}{\gamma_\varphi(S)}\cdot\dfrac{\lvert N(j)\setminus S\rvert}{\lvert N(l)\setminus S'\rvert}$.
- (iv) *Independence proposal*: draw $S'$ from $\pi_0$ and accept with probability $1\wedge e^{\varphi[d(S')-d(S)]}$.

In each measured round the Gibbs step of predictor $j$ records $o_j(\cdot,1)$ at the state it enters, before its draw. For each particle $h_j$ is the mean of its four recordings.

**Reported.** Island $r$ reports $\hat Z_r$ and $\widehat{\mathrm{PIP}}_{r,j}$, the mean of $h_j$ over its particles. The run reports the equal averages $\hat Z$ and $\widehat{\mathrm{PIP}}_j$ over the islands, $\widehat{\mathrm{MPM}}=\{j:\widehat{\mathrm{PIP}}_j>1/2\}$, and $\widehat{\mathrm{HPM}}$, the $\succ$-largest scored model; every scored model lies in $\Omega$. Every start draw and every independence proposal is scored. Write $W_r=\hat Z_r/Z$ and $W=\hat Z/Z$, and $W_\ast$ for either.

### 1.2 Theorem

**Theorem 4 (the SMC estimates are consistent as $N$ grows, with explicit Monte Carlo error).** Assume valid data (D), the idealisations (I1)–(I5) and the algorithm properties (S1)–(S5) of §2. The time guard (S6) is used only in the paragraph "Guarded delivery". Probabilities refer to the random numbers of the final run, at fixed data and calibration. Unless independence is stated, the island streams may have any dependence. For all $R,N\ge1$:

1. **Unbiased evidence.** $\mathbb EW_r=\mathbb EW=1$ and $\mathbb E\big[W_r\,\widehat{\mathrm{PIP}}_{r,j}\big]=\mathrm{PIP}_j$ for every $r$ and $j$. Hence $\mathbb P(a\hat Z>Z)\le a$ for every $a\in(0,1)$; the run reports the case $a=0.05$. Also $0<W_\ast\le M_n$.

2. **Evidence error.** Let $V:=(M_n-1)\{1-(1-1/N)^T\}\le(M_n-1)\min\{1,T/N\}$. Then
$$\operatorname{Var}(W_r)\le V,\qquad \operatorname{Var}(W)\le V,\qquad\text{and for independent islands}\quad \operatorname{Var}(W)\le V/R .$$
For every $v>0$, $\delta>0$ and $a\in(0,1)$,
$$\mathbb P(\lvert W_r-1\rvert\ge M_nv)\le2e^{-2Nv^2/T},\qquad \mathbb P(W_r\ge1+\delta)\le\exp\Big\{-\frac{2N}{TM_n}\big(\sqrt{1+\delta}-1\big)^2\Big\},\qquad \mathbb P(W_r\le a)\le\exp\Big\{-\frac{N}{TM_n}\big(1-\sqrt a\big)^2\Big\}.$$
For independent islands the three bounds hold for $W$ with $RN$ in place of $N$. With any dependence, $\mathbb P(W_\ast\le a)\le(M_n-1)/(M_n-a)$.

3. **All estimates at once.** Let $\alpha\in(0,1)$, $\ell:=\log\{2R(p+1)/\alpha\}$,
$$\varepsilon_H:=M_n\sqrt{\frac{(T+1)\ell}{2N}},\qquad \varepsilon_B:=2\sqrt{\frac{(T+1)M_n\ell}{N}},$$
and $\varepsilon_\ast:=\min\{\varepsilon_H,\varepsilon_B\}$ if $\varepsilon_B\le1$, $\varepsilon_\ast:=\varepsilon_H$ otherwise. With probability at least $1-\alpha$, all the errors $\lvert W_r-1\rvert$, $\lvert W-1\rvert$, $\lvert\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j\rvert$ and $\lvert\widehat{\mathrm{PIP}}_j-\mathrm{PIP}_j\rvert$ are at most $\varepsilon_\ast$. On this event $\widehat{\mathrm{MPM}}=\mathrm{MPM}$ if $\varepsilon_\ast<\min_j\lvert\mathrm{PIP}_j-1/2\rvert$. For each island and for the pooled estimate, with $E_2:=(T+1)\min\{M_n^2,8M_n\}/N$,
$$\mathbb E\big(\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j\big)^2\le E_2,\qquad \big\lvert\mathbb E\,\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j\big\rvert\le\min\big\{\tfrac12\sqrt V,\ \sqrt{V E_2}\big\}\le\frac{3(T+1)M_n}{N}.$$

4. **Best model.** Put $D=N(T+L+5)$. For every $S\in\Omega$, $\mathbb P(S\text{ is not scored})\le\{1-\pi_0(S)\}^{D}$, and for independent islands
$$\mathbb P(S\text{ is not scored})\le\{1-\pi_0(S)\}^{RD}\le\exp\{-RD\,\pi(S)/M_n\}.$$
If the $\mathrm{HPM}$ is scored then $\widehat{\mathrm{HPM}}=\mathrm{HPM}$, also when several models have the same posterior mass. So these bounds with $S=\mathrm{HPM}$ bound $\mathbb P(\widehat{\mathrm{HPM}}\ne\mathrm{HPM})$.

5. **Consistency as $N\to\infty$.** Fix the data, the blocks, the grid, $L$ and $R$, and let the runs for $N=1,2,\dots$ be defined on one probability space in any way.
   - (a) $W\to1$ and $\max_j\lvert\widehat{\mathrm{PIP}}_j-\mathrm{PIP}_j\rvert\to0$ almost surely, and so do the island errors. All these errors are $O_P(N^{-1/2})$: for every $x>0$ and every $N$ the probability that any of them exceeds $x/\sqrt N$ is at most $2R(p+1)\exp\{-2x^2/(M_n^2(T+1))\}$, and also at most $2R(p+1)\exp\{-x^2/(4(T+1)M_n)\}$ when $x\le\sqrt N$.
   - (b) Almost surely $\widehat{\mathrm{HPM}}=\mathrm{HPM}$ for all large $N$.
   - (c) If no $\mathrm{PIP}_j$ equals $1/2$, almost surely $\widehat{\mathrm{MPM}}=\mathrm{MPM}$ for all large $N$.
   - (d) For each island, $\sqrt N\big(W_r-1,\ \widehat{\mathrm{PIP}}_{r,1}-\mathrm{PIP}_1,\dots,\widehat{\mathrm{PIP}}_{r,p}-\mathrm{PIP}_p\big)\Rightarrow\mathcal N_{p+1}(0,\Sigma)$, with $\Sigma$ as in §3, possibly singular. For independent islands the pooled vector has limit $\mathcal N_{p+1}(0,\Sigma/R)$.

**Random calibration.** If the calibration (grid, $N$, $L$) is random and independent of the final streams, parts 1–4 hold conditionally on it. In part 5, $N$ is a deterministic index. If the grid and $L$ are random and the same for every $N$, and for each $N$ the final streams of the run with $N$ particles are independent of them, then part 5 holds conditionally on the grid and $L$: (a)–(c) hold almost surely, and in (d) the conditional laws converge to $\mathcal N_{p+1}(0,\Sigma)$ ($\Sigma/R$ for the pooled vector with independent islands), with $\Sigma$ computed at the realised grid and $L$.

**Guarded delivery.** The engine's final call has a time guard (S6). Take the guarded ideal call: the same call under (I1)–(I4), with the same inputs and streams as the uninterrupted run. Let $C$ be the event that it returns with completed status. On $C$ the two runs deliver the same output (S6). So every probability bound above for an error event at a fixed $N$ (parts 1–4 and the two bounds of part 5(a)) bounds the joint probability of $C$ and that error. With delivered quantities counted as zero off $C$: $\mathbb E[\mathbf 1_CW_\ast]\le1$, $\mathbb E[\mathbf 1_CW_r\widehat{\mathrm{PIP}}_{r,j}]\le\mathrm{PIP}_j$ and $\mathbb E[\mathbf 1_C(W_\ast-1)^2]\le V$ ($V/R$ for the pooled estimate with independent islands). Nothing is claimed conditionally on completion, and nothing for a stopped call: it returns no evidence or inclusion estimate, and its best model is flagged incomplete. Both runs are ideal; finite-precision behaviour is outside these statements.

**Worst case.** $V$ cannot be improved for given $M_n,N,T$ over finite targets with arbitrary invariant moves, and at $T=1$ there are positive weights with the given $M_n$ for which $\mathbb P(W_r\le a)\ge1-N(1-a)/(M_n-a)$. Over this class, a number of particles of order $M_n$ is needed in the worst case, and by part 3 a number of order $(T+1)M_n\ell$ is enough. $M_n$ can be very large and the run does not supply it.

**Scope.** The theorem concerns the primary estimates of the v3 sampler. A run that enumerates $\Omega$, the list-renormalised inclusion probabilities and the 1M engine are outside the claim.

## 2. Approved assumptions

| Row | Label | Tag (round-1 ruling) | Exact text | Use |
|---|---|---|---|---|
| L-11 | I1 | CHANGES L-11 | **(I1) Exact arithmetic.** Scores, tables, $\bar Z_0$, weights, probabilities, cumulative sums and comparisons are exact. | Exact scores, probabilities and comparisons. |
| L-12 | I2 | uses L-12 | **(I2) Ideal random numbers.** Each island reads an iid $U[0,1)$ stream. The streams are independent of the calibration. "Independent islands" means that the $R$ streams are independent; it is assumed only where stated. | Fresh variates and, where stated, independent islands. |
| L-13 | I3 | CHANGES L-13 | **(I3) Exact block sampling.** Every start draw and every independence proposal is one call of the backward sampler of Lemma 0, with fresh variates of its island's stream. Under (I1) and (I2) each call returns a model with law $\pi_0$, and successive calls within one island are independent. | Law of the start draws and of the independence proposals (Lemma 0). |
| L-14 | I4 | CHANGES L-14 | **(I4) Frozen calibration.** The grid, $N$, $L$ (and the blocks, tables and graph, which depend on the data only) are fixed before the final streams are read and are independent of them. | Fixed grid, $N$, $L$; independence from the final streams. |
| L-15 | I5 | CHANGES L-15 | **(I5) Uninterrupted final experiment.** The ideal run is continued through all bridge stages, terminal rounds and searches; no operation is skipped. | Full history and fixed number of proposals. |
| L-17 | D | uses L-17 | The data are fixed and valid (finite, $n\ge3$, a non-constant response and at least one non-constant predictor; $p$ counts the retained predictors). | Valid input; finite positive weights. |
| L-22 | S1 | NEW L-22 | **(S1) Multinomial resampling at every stage.** At every stage $t=1,\dots,T$, including the last, the evidence factor $N^{-1}\sum_lG_t(X_{t-1}^l)$ is computed first; then the $N$ ancestors are drawn independently with replacement, each equal to $k$ with probability $G_t(X_{t-1}^k)/\sum_lG_t(X_{t-1}^l)$. There is no resampling after stage $T$. | Conditional law of the offspring; evidence factors. |
| L-23 | S2 | NEW L-23 | **(S2) Independent moves.** Given the ancestors and the previous population, each slot is moved with fresh variates of its island's stream, by a kernel that depends only on that slot's own state and on the frozen settings. | Conditional independence of the particle paths. |
| L-24 | S3 | NEW L-24 | **(S3) The moves.** Let $\gamma_\varphi=\gamma_0e^{\varphi d}$ on $\Omega$ and $\gamma_\varphi=0$ outside. A round at temperature $\varphi$ applies the following $p+B+2$ steps, each once, in an order drawn uniformly among all orders without looking at the state. (i) Gibbs $j$, for each $j\in[p]$: move to $S\cup\{j\}$ with probability $o_j(S,\varphi)=\gamma_\varphi(S\cup\{j\})/\{\gamma_\varphi(S\cup\{j\})+\gamma_\varphi(S\setminus\{j\})\}$ and to $S\setminus\{j\}$ otherwise. (ii) Uniform swap: if $\lvert S\rvert\in\{0,p\}$ stay; otherwise draw $j$ uniformly in $S$ and $l$ uniformly outside $S$, propose $S'=S\setminus\{j\}\cup\{l\}$ and accept with probability $1\wedge\gamma_\varphi(S')/\gamma_\varphi(S)$. (iii) Neighbour swap, $B$ times, on a symmetric graph with neighbourhoods $N(\cdot)$: if $S=\emptyset$ stay; otherwise draw $j$ uniformly in $S$; if $N(j)\setminus S=\emptyset$ stay; otherwise draw $l$ uniformly in $N(j)\setminus S$, propose $S'=S\setminus\{j\}\cup\{l\}$ and accept with probability $1\wedge\dfrac{\gamma_\varphi(S')}{\gamma_\varphi(S)}\cdot\dfrac{\lvert N(j)\setminus S\rvert}{\lvert N(l)\setminus S'\rvert}$. (iv) Independence proposal: draw $S'$ from $\pi_0$ (I3) and accept with probability $1\wedge e^{\varphi[d(S')-d(S)]}$. | The kernels of Lemma 3; one independence proposal per round. |
| L-25 | S4 | NEW L-25 | **(S4) Recording before the draw.** In each of the four measured rounds, the Gibbs step of predictor $j$ records the conditional inclusion probability $o_j(\cdot,1)$ at the state it enters, before its draw. $\widehat{\mathrm{PIP}}_{r,j}$ is the mean of the $4N$ recordings of island $r$. | The inclusion estimate; Lemma 4. |
| L-26 | S5 | NEW L-26 | **(S5) Scoring.** Every start draw and every independence proposal enters the scored set, also when the proposal is rejected or its score is reused. Every scored model lies in $\Omega$; the scored set may contain other models (block-table models, models inherited from the calibration, move candidates, search models). $\widehat{\mathrm{HPM}}$ is the $\succ$-largest scored model. | Part 4: discovery and the feasible comparison set. |
| L-27 | S6 | NEW L-27 | **(S6) Time guard.** The guarded final call differs from the uninterrupted run only in that it may stop at a checkpoint. Checkpoints come after each bridge stage of each island and after each search. A checkpoint reads the clock and decides only whether to stop: it reads no variate and changes no particle, weight, evidence factor, recording or scored model. Under (I1), a call that returns with completed status was stopped at no checkpoint and has executed every operation of the uninterrupted run, with the same variates. | Guarded delivery. |

## 3. Full proof

### 3.1 Target, start sampler and path law

All probability calculations up to §3.8 fix the data and calibration. Use $\mathrm{BF}(S)=m(S)/m(\emptyset)$ and set $r_b(U)=r(U)$ for subsets of block $b$. For every nonzero $v$, $v^\top Gv=\|X_Sv\|^2\ge0$, so both $I+G$ and $H$ are positive definite. Expanding the following objective gives its unique minimizer $v_*=nH^{-1}z$ and its minimum
$$
\min_v\left\{\|y-X_Sv\|^2+\frac{\|X_Sv\|^2+\|v\|^2}{n}\right\}
=y^\top y-nz^\top H^{-1}z=Q_S\ge0.
$$
Thus every score and prior weight is finite and positive, even under collinearity. The denominator $C_K$ counts each size-$k$ model once per weight. Write $\bar Z_\varphi=\sum_\Omega\gamma_\varphi$, $b=\max_\Omega d$, $M=M_n$ and $c=1/M$. By cancellation of the block factors $\gamma_1=\varpi\,\mathrm{BF}$ and $\bar Z_1/\bar Z_0=\pi_0(e^d)$. Consequently
$$
\pi/\pi_0=e^d/\pi_0(e^d),\qquad M=e^b/\pi_0(e^d),\qquad 0<c\le1 .\tag{1.1}
$$
These are identities in the arithmetic of I1 on the finite space given by D.

**Lemma 0 (the start sampler draws from $\pi_0$).** Let $e_b(j):=\sum_{U\subseteq C_b,\lvert U\rvert=j}r_b(U)$ for $0\le j\le\min(\lvert C_b\rvert,K)$ and $e_b(j)=0$ otherwise. Set $F_0(k):=\mathbf 1\{k=0\}$ and $F_b(k):=\sum_je_b(j)F_{b-1}(k-j)$ for $b=1,\dots,J$, $0\le k\le K$ (entries out of range are zero). The **backward sampler** (i) draws a size $k\in\{0,\dots,K\}$ with probability $w(k)F_J(k)/D_0$, $D_0:=\sum_{k\le K}w(k)F_J(k)$; (ii) sets $s_J=k$ and, for $b=J,\dots,1$, draws $j_b$ with probability $e_b(j_b)F_{b-1}(s_b-j_b)/F_b(s_b)$ and sets $s_{b-1}=s_b-j_b$; (iii) for each $b$ draws $U_b\subseteq C_b$ of size $j_b$ with probability $r_b(U_b)/e_b(j_b)$; and returns $S=\bigcup_bU_b$. Then every probability used has a positive denominator, $D_0/\sum_{k\le K}\binom pkw(k)=\bar Z_0$, and $\mathbb P(S=s)=\pi_0(s)$ for every $s\in\Omega$. Calls with fresh variates are independent.

*Proof.* By induction on $b$, $F_b(k)$ is the sum of $\prod_{b'\le b}r_{b'}(U_{b'})$ over all choices $U_{b'}\subseteq C_{b'}$ with total size $k$ (split on the size of the last block). Each such subset has size at most $k\le K$. So $F_J(k)=\sum_{\lvert S\rvert=k}\prod_br_b(S\cap C_b)$ and $D_0=\sum_\Omega w(\lvert S\rvert)\prod_br_b(S\cap C_b)$, which is $\bar Z_0$ times the normaliser of $\varpi$. All $r_b>0$, so $F_b(s_b)>0$ at every value $s_b$ that the sampler reaches with positive probability, and $e_b(j_b)>0$ for every $0\le j_b\le\min(\lvert C_b\rvert,K)$. The probability of the outcome $(k,(j_b),(U_b))$ is
$$\frac{w(k)F_J(k)}{D_0}\prod_{b=1}^J\frac{e_b(j_b)F_{b-1}(s_{b-1})}{F_b(s_b)}\prod_{b=1}^J\frac{r_b(U_b)}{e_b(j_b)}=\frac{w(k)\,F_0(s_0)\prod_br_b(U_b)}{D_0},$$
because the $F_b$ telescope and the $e_b$ cancel. $F_0(s_0)=1$ forces $\sum_bj_b=k$, and each $s\in\Omega$ arises from exactly one outcome. The right side is then $\gamma_0(s)/\bar Z_0=\pi_0(s)$. $\square$

**Lemma 1 (fresh variates; freezing).**
(a) Let $U_1,U_2,\dots$ be iid $U[0,1)$, $\mathcal G_n=\sigma(U_1,\dots,U_n)$, and $\tau$ an a.s. finite stopping time of $(\mathcal G_n)$. Then $(U_{\tau+k})_{k\ge1}$ is iid $U[0,1)$ and independent of $\mathcal G_\tau$.
(b) Let $X,Y$ be independent random elements and $g\ge0$ or bounded, jointly measurable. Then $\mathbb E[g(X,Y)\mid X]=\bar g(X)$ a.s., with $\bar g(x):=\mathbb E\,g(x,Y)$.

*Proof.* (a) Let $A\in\mathcal G_\tau$ and $B\subseteq[0,1)^k$ Borel. Then $A\cap\{\tau=n\}\in\mathcal G_n$ is independent of $(U_{n+1},\dots,U_{n+k})$, so
$$\mathbb P\big(A\cap\{(U_{\tau+1},\dots,U_{\tau+k})\in B\}\big)=\sum_n\mathbb P(A\cap\{\tau=n\})\,\lambda^k(B)=\mathbb P(A)\lambda^k(B).$$
The finite cylinder events generate the product stream sigma-field, giving (a) for the whole tail.
(b) For a measurable set $C$, Fubini's theorem on the product law gives $\mathbb E[g(X,Y)\mathbf 1_C(X)]=\int_C\int g(x,y)\,P_Y(dy)\,P_X(dx)=\mathbb E[\bar g(X)\mathbf 1_C(X)]$. $\square$

Use the filtration of one island's stream when applying Lemma 1(a). A fresh operation starts after a stopping index because all indices and branches used so far are determined by the variates already read. All the operation loops at fixed $N,T,L,p$ consume finitely many such variates. An inverse-CDF categorical draw with a fresh uniform has the prescribed law, as each category corresponds to an interval of its assigned length. The endpoint convention changes only a null set. I1–I5 and S1–S4 therefore describe a finite product of successive conditional kernels within the island. Given the frozen settings, its evidence, inclusion estimates and sequence of start draws and independence proposals are functions of that island's own stream. Consequently these quantities are independent across islands whenever the corresponding clause of I2 holds. The HPM is a run-wide comparison and its discovery bound below only requires independence of the draw sequences for the product version.

Write $\Delta_t=\xi_t-\xi_{t-1}$, $q_t=q_{\xi_t}$ for integer stage subscripts (in particular $q_T=\pi$). At the last stage we represent the particle by its entire terminal path, retaining its state after the bridge round as a component. The distinction between this terminal observation and the state at the last bridge step affects only notation. Write $m_*=p+B+2$ and $S^+=S\cup\{j\}$, $S^-=S\setminus\{j\}$ in a Gibbs update.

**Round.** A round at $\varphi$ from $x$ draws an order $\sigma$ uniformly among the $m_\ast!$ bijections from positions to labels, whatever $x$ is; sets $x_0=x$; and for $k=1,\dots,m_\ast$ draws $x_k$ from the kernel of step $\sigma(k)$ at $x_{k-1}$. Its **record** is $\rho=(\sigma,x_0,\dots,x_{m_\ast},\xi)$, with $\xi$ the proposal of its independence step. $\mathbf R_\varphi(x,\cdot)$ is the law of $\rho$, and $K_\varphi(x,\cdot)$ the law of the end state $x_{m_\ast}$.

The **terminal record** of particle $i$ is $X_T^i:=(\rho_T^i,\rho_{T+1}^i,\dots,\rho_{T+L+4}^i)\in\mathfrak P$, a finite set. $\mathbf K_T(x,\cdot)$ denotes the law of a chain of $L+5$ rounds at $\varphi=1$ started at $x$.

**Reported by the island.**
$$\hat Z_r:=\hat Z_{(T)}=m(\emptyset)\bar Z_0\prod_{t=1}^T\frac1N\sum_{i=1}^NG_t(X_{t-1}^i),\qquad \widehat{\mathrm{PIP}}_{r,j}:=\frac1N\sum_{i=1}^Nh_j(X_T^i),\quad h_j:=\frac14\sum_{u=1}^4o_j(y_{u,j},1),$$
where $y_{u,j}$ is the state of the particle immediately before its Gibbs-$j$ step in measured round $u$ (position $\sigma^{-1}(\text{Gibbs }j)-1$ of that round's path). So $h_j:\mathfrak P\to[0,1]$.

**Draws from $\pi_0$.** The island makes $D:=N(T+L+5)$ draws from $\pi_0$: the $N$ start draws, and the proposal $\xi$ of each of the $N(T+L+4)$ rounds.

Throughout, one island is fixed; $M:=M_n$, $c:=1/M$. For a probability $\mu$ and a function $g$, $\mu(g)=\sum\mu(x)g(x)$; for a kernel $K$, $Kg(x)=\sum_yK(x,y)g(y)$ and $\mu K(y)=\sum_x\mu(x)K(x,y)$.

Let $\mathcal F_{-1}$ be trivial and, for $0\le t\le T$, let $\mathcal F_t$ be generated by the results of all operations up to the end of the stage-$t$ rounds ($t<T$), and of all operations of the island ($t=T$). Let $K_t:=K_{\xi_t}$ for $t<T$.

**Lemma 2 (structure).**
- (P1) $X_0^1,\dots,X_0^N$ are iid $\pi_0$.
- (P2) For $1\le t\le T$, given $\mathcal F_{t-1}$ the variables $X_t^1,\dots,X_t^N$ are iid with law
$$\Phi_t:=\sum_{k=1}^N\frac{G_t(X_{t-1}^k)}{\sum_lG_t(X_{t-1}^l)}\,\mathsf K_t(X_{t-1}^k,\cdot),\qquad \mathsf K_t:=K_t\ (t<T),\quad \mathsf K_T:=\mathbf K_T .$$
- (P3) The $D=N(T+L+5)$ draws from $\pi_0$ of the island are iid $\pi_0$.

*Proof.* By S1, S2, Lemma 1 and the island definition, the joint law of the results is the product, in execution order, of the kernels of the operations. (P1) is immediate.

(P2), $t<T$. The stage-$t$ operations are $A_t^1,\dots,A_t^N$ and then the rounds $\rho_t^1,\dots,\rho_t^N$; the round of slot $i$ has input $X_{t-1}^{A_t^i}$ only. With $w_k=G_t(X_{t-1}^k)/\sum_lG_t(X_{t-1}^l)$, their joint conditional law given $\mathcal F_{t-1}$ is
$$\prod_iw_{a_i}\cdot\prod_i\mathbf R_{\xi_t}(X_{t-1}^{a_i},\rho_i)=\prod_i\big[w_{a_i}\mathbf R_{\xi_t}(X_{t-1}^{a_i},\rho_i)\big],$$
a product over $i$ of one fixed ($\mathcal F_{t-1}$-measurable) law. So the pairs $(A_t^i,\rho_t^i)$ are conditionally iid, and $X_t^i$, the end state of $\rho_t^i$, has conditional law $\sum_kw_kK_t(X_{t-1}^k,\cdot)$.

(P2), $t=T$. The operations after $\mathcal F_{T-1}$ are $A_T^{1:N}$, then for $s=0,\dots,L+4$ the rounds $\rho_{T+s}^{1},\dots,\rho_{T+s}^{N}$. The round $\rho_{T+s}^i$ has as input the end state of $\rho_{T+s-1}^i$ (for $s=0$: $X_{T-1}^{A_T^i}$), which belongs to slot $i$ only. The joint conditional law is therefore $\prod_i\big[w_{a_i}\prod_{s=0}^{L+4}\mathbf R_1(\text{end}(\rho^i_{T+s-1}),\rho^i_{T+s})\big]$, again a product over $i$: the terminal records are conditionally iid with law $\sum_kw_k\mathbf K_T(X_{T-1}^k,\cdot)$. The interleaving of the particles in the execution order is irrelevant.

(P3). Order the $D$ draws by execution. Each is a start draw or the proposal of one round. Under $\mathbf R_\varphi(x,\cdot)$ the proposal has law $\pi_0$ for every $x$ and $\varphi$: given the order and the path up to the independence step it is a fresh $\pi_0$ draw. All earlier draws belong to earlier operations. So the $k$-th draw has law $\pi_0$ given the first $k-1$, and by induction $\mathbb P(\text{draws}=(s_1,\dots,s_D))=\prod_k\pi_0(s_k)$. $\square$

**Lemma 3 (the moves are reversible).** For every $\varphi\in[0,1]$, each elementary step is a Markov kernel on $\Omega$ that is reversible with respect to $q_\varphi$, hence leaves it invariant. Consequently $q_\varphi K_\varphi=q_\varphi$.

*Proof.* Write $\gamma=\gamma_\varphi$; $\gamma>0$ on $\Omega$.
*Gibbs $j$.* The kernel only connects $S^+$ and $S^-$. If $S^+\in\Omega$: $\gamma(S^+)\cdot\frac{\gamma(S^-)}{\gamma(S^+)+\gamma(S^-)}=\gamma(S^-)\cdot\frac{\gamma(S^+)}{\gamma(S^+)+\gamma(S^-)}$. If $S^+\notin\Omega$ the step stays at $S^-=S$.
*Metropolis–Hastings steps.* A step that proposes $S'\ne S$ with probability $\kappa(S,S')$ and accepts with probability $1\wedge\frac{\gamma(S')\kappa(S',S)}{\gamma(S)\kappa(S,S')}$ satisfies $\gamma(S)\kappa(S,S')\big[1\wedge\tfrac{\gamma(S')\kappa(S',S)}{\gamma(S)\kappa(S,S')}\big]=\gamma(S)\kappa(S,S')\wedge\gamma(S')\kappa(S',S)$, which is symmetric. It remains to identify $\kappa$ and the ratio. In both swaps $S'$ has the size of $S$, so $S'\in\Omega$, and the pair $(j,l)$ is determined by $(S,S')$: $j=S\setminus S'$, $l=S'\setminus S$.
- Uniform swap: $\kappa(S,S')=\frac1{k(p-k)}=\kappa(S',S)$, $k=\lvert S\rvert$. The ratio is $\gamma(S')/\gamma(S)$.
- Neighbour swap: $\kappa(S,S')=\frac1k\cdot\frac1{\lvert N(j)\setminus S\rvert}$ with $l\in N(j)\setminus S$. The reverse move from $S'$ picks $l$ (probability $1/k$) and then $j\in N(l)\setminus S'$; $j\in N(l)$ by symmetry of the graph and $j\notin S'$, so $\kappa(S',S)=\frac1k\cdot\frac1{\lvert N(l)\setminus S'\rvert}>0$. The ratio is $\frac{\gamma(S')}{\gamma(S)}\cdot\frac{\lvert N(j)\setminus S\rvert}{\lvert N(l)\setminus S'\rvert}$, as in S3.
- Independence: $\kappa(S,S')=\pi_0(S')$ and $\frac{\gamma(S')\pi_0(S)}{\gamma(S)\pi_0(S')}=e^{\varphi[d(S')-d(S)]}$.

Finally $K_\varphi=\frac1{m_\ast!}\sum_\sigma K_{\sigma(1)}\cdots K_{\sigma(m_\ast)}$ is a mixture of products of $q_\varphi$-invariant kernels. $\square$

**Lemma 4 (stationary rounds, and the recording).** Let $x_0\sim\pi$ and run a chain of $L+5$ rounds at $\varphi=1$ from $x_0$; call $\bar\pi:=\pi\mathbf K_T$ the law of its record on $\mathfrak P$. Then:
- (a) for every round, every label $\ell$ and the position $\kappa=\sigma^{-1}(\ell)-1$ of that round, the state $x_\kappa$ entering step $\ell$ has law $\pi$;
- (b) $\pi\big(o_j(\cdot,1)\big)=\mathrm{PIP}_j$ for every $j$;
- (c) $\bar\pi(h_j)=\mathrm{PIP}_j$ for every $j$.

*Proof.* (a) Consider the first round. Its order $\sigma$ is drawn uniformly whatever $x_0$ is, so $\sigma$ and $x_0$ are independent. Given $\sigma$, $x_0\sim\pi$ and $x_1,\dots,x_{m_\ast}$ is a Markov chain with the kernels of steps $\sigma(1),\dots,\sigma(m_\ast)$, each $\pi$-invariant at $\varphi=1$ (Lemma 3). So given $\sigma$ every $x_k$ has law $\pi$, in particular $x_{\kappa(\sigma)}$, where $\kappa(\sigma)$ is a function of $\sigma$ alone; averaging over $\sigma$ gives law $\pi$. The end state $x_{m_\ast}$ also has law $\pi$, and the order of the next round is drawn independently of everything before. Induction over the rounds gives (a).
(b) Group $\Omega$ by the pairs $\{S^+,S^-\}$ that differ in $j$ only. If $S^+\in\Omega$, both states have $o_j=\pi(S^+)/(\pi(S^+)+\pi(S^-))$, and the pair contributes $\pi(S^+)$. If $S^+\notin\Omega$, then $o_j(S^-)=0$ and the pair contributes $0$. Every $S\ni j$ in $\Omega$ is the $S^+$ of exactly one pair of the first kind. So $\pi(o_j)=\sum_{S\ni j}\pi(S)=\mathrm{PIP}_j$.
(c) By (a), each $y_{u,j}$ has law $\pi$ under $\bar\pi$; by (b), $\bar\pi(h_j)=\frac14\sum_u\pi(o_j)=\mathrm{PIP}_j$. $\square$

### 3.2 Rescaling and the backward functions

Put $\bar G_t:=e^{\Delta_t(d-b)}\in(0,1]$. Since $\sum_t\Delta_t=1$,
$$\hat Z_r=m(\emptyset)\bar Z_0\,e^{b}\,z_T,\qquad z_0:=1,\quad z_t:=\prod_{s=1}^t\eta_{s-1}(\bar G_s),\qquad \eta_s:=\frac1N\sum_{i=1}^N\delta_{X_s^i}.$$
With $Z=m(\emptyset)\bar Z_1=m(\emptyset)\bar Z_0\pi_0(e^d)$ and (1.1),
$$\frac{\hat Z_r}{Z}=\frac{e^bz_T}{\pi_0(e^d)}=M\,z_T=\frac{z_T}{c},\qquad 0<z_t\le1. \tag{3.1}$$
The resampling probabilities are unchanged if $G_t$ is replaced by $\bar G_t$. Define the operators
$$Q_tg:=\bar G_t\cdot\mathsf K_tg\quad(1\le t\le T),$$
acting on functions on $E_t$, where $E_t:=\Omega$ for $t<T$ and $E_T:=\mathfrak P$; $Q_tg$ is a function on $\Omega$. For $0\le s\le T$ and $g:E_s\to\mathbb R$ put
$$\Gamma_s(g):=\pi_0Q_1\cdots Q_s\,g\qquad(\Gamma_0=\pi_0),\qquad \zeta_s:=\Gamma_s(1).$$

**Lemma 5 (exact values).** Let $\mu_t:=q_t$ for $t<T$ and $\mu_T:=\bar\pi$. For every $0\le t\le T$ and $g:E_t\to\mathbb R$,
$$\Gamma_t(g)=\zeta_t\,\mu_t(g),\qquad \zeta_t=e^{-\xi_tb}\,\bar Z_{\xi_t}/\bar Z_0\in(0,1],\qquad \zeta_T=c=1/M .$$
In particular $\Gamma_T(1)=c$ and $\Gamma_T(h_j-a)=c\,(\mathrm{PIP}_j-a)$ for every real $a$.

*Proof.* Induction on $t$; $t=0$ holds since $\Gamma_0=\pi_0=q_0$, $\zeta_0=1$. For $t\ge1$ and $x\in\Omega$,
$$q_{t-1}(x)\bar G_t(x)=\frac{\gamma_0(x)e^{\xi_{t-1}d(x)}e^{\Delta_t(d(x)-b)}}{\bar Z_{\xi_{t-1}}}=\frac{e^{-\Delta_tb}\bar Z_{\xi_t}}{\bar Z_{\xi_{t-1}}}\,q_t(x).$$
Hence $\Gamma_t(g)=\Gamma_{t-1}(\bar G_t\mathsf K_tg)=\zeta_{t-1}q_{t-1}(\bar G_t\mathsf K_tg)=\zeta_{t-1}\frac{e^{-\Delta_tb}\bar Z_{\xi_t}}{\bar Z_{\xi_{t-1}}}\,(q_t\mathsf K_t)(g)$. For $t<T$, $q_tK_t=q_t$ (Lemma 3); for $t=T$, $q_T\mathbf K_T=\pi\mathbf K_T=\bar\pi$ by definition. This gives the formula for $\zeta_t$ and $\Gamma_t=\zeta_t\mu_t$. At $t=T$: $\zeta_T=e^{-b}\bar Z_1/\bar Z_0=e^{-b}\pi_0(e^d)=1/M$ by (1.1). $\zeta_t\le1$ because $\bar G\le1$. The last claim is Lemma 4(c). $\square$

Lemma 5 is where invariance of each round at each intermediate temperature enters. No rate of mixing is used.

**Backward functions.** Fix a horizon $0\le s\le T$ and $g:E_s\to\mathbb R$. Put $H_s:=g$ and $H_{t-1}:=Q_tH_t$ for $t=s,\dots,1$; so $H_t$ is a function on $E_t$ and $\Gamma_t(H_t)=\Gamma_s(g)$ for all $t\le s$. Two facts, by induction from $t=s$ downwards ($\mathsf K_t$ averages, then $\bar G_t\in(0,1]$ multiplies):
$$\lVert H_t\rVert_\infty\le\lVert g\rVert_\infty;\qquad\text{if }l\le g\le u\text{ with }l\le0\le u,\text{ then }l\le H_t\le u\text{ for all }t\le s. \tag{3.2}$$
(For $v\in[l,u]$ and $a\in(0,1]$: $av\in[0,v]$ if $v\ge0$ and $av\in[v,0]$ if $v<0$.)

**Lemma 6 (decomposition).** Let $\Phi_0:=\pi_0$ and $\Phi_t$ as in (P2); then $\Phi_t(g)=\eta_{t-1}(Q_tg)/\eta_{t-1}(\bar G_t)$ for $t\ge1$. For every horizon $s$ and $g:E_s\to\mathbb R$, with $H_t$ as above and
$$U_t:=z_t\,(\eta_t-\Phi_t)(H_t)=\frac{z_t}N\sum_{i=1}^N\big\{H_t(X_t^i)-\Phi_t(H_t)\big\},\qquad 0\le t\le s,$$
- (a) $z_s\eta_s(g)-\Gamma_s(g)=\sum_{t=0}^sU_t$;
- (b) $z_t$ and $\Phi_t$ are $\mathcal F_{t-1}$-measurable, $U_t$ is $\mathcal F_t$-measurable, and given $\mathcal F_{t-1}$ the $N$ terms $H_t(X_t^i)-\Phi_t(H_t)$ are iid with mean zero;
- (c) $\mathbb E[U_t\mid\mathcal F_{t-1}]=0$, $\ \mathbb E[U_tU_{t'}]=0$ for $t\ne t'$, and $\ \mathbb E[U_t^2\mid\mathcal F_{t-1}]=\dfrac{z_t^2}N\big\{\Phi_t(H_t^2)-\Phi_t(H_t)^2\big\}$;
- (d) $m_t:=z_t\Phi_t(H_t)$ satisfies $m_0=\Gamma_s(g)$, $m_t=z_{t-1}\eta_{t-1}(H_{t-1})=\Gamma_s(g)+\sum_{r<t}U_r$ for $t\ge1$, and $\mathbb E\,m_t=\Gamma_s(g)$.

*Proof.* The formula for $\Phi_t$ is (P2) with $G_t\propto\bar G_t$. For $t\ge1$,
$$z_t\Phi_t(H_t)=z_{t-1}\eta_{t-1}(\bar G_t)\cdot\frac{\eta_{t-1}(Q_tH_t)}{\eta_{t-1}(\bar G_t)}=z_{t-1}\eta_{t-1}(H_{t-1}),$$
and $z_0\Phi_0(H_0)=\pi_0(H_0)=\Gamma_s(g)$. So $\sum_{t=0}^sU_t=\sum_{t=0}^s\{z_t\eta_t(H_t)-z_t\Phi_t(H_t)\}$ telescopes to $z_s\eta_s(H_s)-\Gamma_s(g)$: (a), and (d) by the same telescoping stopped at $t-1$. (b) is Lemma 2 (P1), (P2): $z_t$ and $\Phi_t$ are functions of $X_0,\dots,X_{t-1}$. (c) follows from (b); orthogonality: for $t'<t$, $\mathbb E[U_{t'}U_t]=\mathbb E\big[U_{t'}\mathbb E[U_t\mid\mathcal F_{t-1}]\big]=0$. $\mathbb E\,m_t=\Gamma_s(g)$ from (d) and (c). $\square$

### 3.3 Parts 1 and 2 · Identities and variance

Lemma 6 gives $\mathbb E[z_T\eta_T(f)]=\Gamma_T(f)$. For $f=1,h_j$, Lemma 5 gives respectively $c,c\,\mathrm{PIP}_j$. Dividing by $c$ proves $\mathbb EW_r=1$ and $\mathbb E(W_r\widehat{\mathrm{PIP}}_{r,j})=\mathrm{PIP}_j$. Linearity gives $\mathbb EW=1$. All $W_r=z_T/c$ lie in $(0,M]$, as does their mean $W$. For $0<a<1$, $1=\mathbb E W\ge a^{-1}\mathbb P(W>1/a)$, which gives part 1. For either $W_*$,
$$
1=\mathbb EW_*\le a\,\mathbb P(W_*\le a)+M[1-\mathbb P(W_*\le a)].
$$
Since $M-a>0$, this gives the lower-tail bound valid under any dependence.

Take $s=T$, $g=1$, and write $W_r:=\hat Z_r/Z=z_T/c$. By (3.2), $0\le H_t\le1$. Since $H_T=1$, $U_T=z_T(\eta_T(1)-\Phi_T(1))=0$. By Lemma 6(a),(c),
$$\operatorname{Var}(z_T)=\sum_{t=0}^{T-1}\mathbb E\,U_t^2 .$$
For $t\le T-1$, using $0<z_t\le1$ and $0\le H_t\le1$ (so $z_t^2\le z_t$, $H_t^2\le H_t$) in Lemma 6(c),
$$N\,\mathbb E[U_t^2\mid\mathcal F_{t-1}]=z_t^2\Phi_t(H_t^2)-m_t^2\le z_t\Phi_t(H_t)-m_t^2=m_t-m_t^2 .$$
Put $A_t=\sum_{r<t}\mathbb E\,U_r^2$, where $A_0=0$. By Lemma 6(c),(d), $m_t=c+\sum_{r<t}U_r$, so orthogonality and centering give $\mathbb E m_t^2=c^2+A_t$. Taking expectations in the preceding display gives
$$N\,\mathbb E\,U_t^2\le c(1-c)-A_t,\qquad A_{t+1}\le(1-1/N)A_t+c(1-c)/N .\tag{3.3}$$
Induction gives $A_t\le c(1-c)\{1-(1-1/N)^t\}$ (at $t=0$ the zeroth power is one). Since $\operatorname{Var}(z_T)=A_T$, division by $c^2$ yields the variance bound of part 2,
$$\operatorname{Var}(W_r)\le (M-1)\{1-(1-1/N)^T\}
 \le (M-1)\min\{1,T/N\}\le T(M-1)/N.$$
The brace is at most one and equals $N^{-1}\sum_{t=0}^{T-1}(1-1/N)^t\le T/N$.
*Pooled.* $\hat Z/Z$ is the average of $R$ variables with this variance bound. By the Cauchy–Schwarz inequality the standard deviation of an average is at most the largest standard deviation, which gives the bound without $R$. If the islands are independent (pairwise uncorrelated suffices) the variances add and the bound is divided by $R$. $\square$

### 3.4 Exponential bounds for parts 2 and 3

**Lemma 7 (Hoeffding's lemma).** If $Y\in[l,u]$ a.s. then $\mathbb E\,e^{\lambda(Y-\mathbb EY)}\le e^{\lambda^2(u-l)^2/8}$ for all real $\lambda$.

*Proof.* Let $\psi(\lambda)=\log\mathbb E\,e^{\lambda(Y-\mathbb EY)}$. Then $\psi(0)=\psi'(0)=0$ and $\psi''(\lambda)$ is the variance of $Y$ under the law with density proportional to $e^{\lambda Y}$, a law on $[l,u]$; such a variance is at most $\mathbb E_\lambda[(Y-\tfrac{l+u}2)^2]\le(u-l)^2/4$. Here $\mathbb E_\lambda$ denotes the tilted expectation. Taylor's formula gives $\psi(\lambda)\le\lambda^2(u-l)^2/8$. $\square$

**Lemma 8 (tail).** Let $f:\mathfrak P\to[l,u]$ with $l\le0\le u$ and $u-l\le1$. Then for every $v>0$,
$$\mathbb P\big(z_T\eta_T(f)-\Gamma_T(f)\ge v\big)\le e^{-2Nv^2/(T+1)},\qquad \mathbb P\big(z_T\eta_T(f)-\Gamma_T(f)\le-v\big)\le e^{-2Nv^2/(T+1)} .$$
If moreover $U_T=0$ (as for $f=1$), $T+1$ can be replaced by $T$.

*Proof.* Take $s=T$, $g=f$. By (3.2), every $H_t$ takes values in $[l,u]$. Fix $\lambda>0$. By Lemma 6(b), given $\mathcal F_{t-1}$ the variable $\lambda U_t$ is a sum of $N$ independent centred terms, each equal to $\lambda z_t/N$ times a variable in an interval of length at most one. Lemma 7 and $z_t\le1$ give
$$\mathbb E\big[e^{\lambda U_t}\mid\mathcal F_{t-1}\big]\le\exp\Big\{N\cdot\frac{\lambda^2z_t^2}{8N^2}\Big\}\le e^{\lambda^2/(8N)} .$$
Since $U_0,\dots,U_{t-1}$ are $\mathcal F_{t-1}$-measurable, $\mathbb E\,e^{\lambda\sum_{r\le t}U_r}=\mathbb E\big[e^{\lambda\sum_{r<t}U_r}\,\mathbb E[e^{\lambda U_t}\mid\mathcal F_{t-1}]\big]\le e^{\lambda^2/(8N)}\,\mathbb E\,e^{\lambda\sum_{r<t}U_r}$, and by induction $\mathbb E\,e^{\lambda\sum_{t=0}^TU_t}\le e^{(T+1)\lambda^2/(8N)}$. By Lemma 6(a) and Markov's inequality,
$$\mathbb P\big(z_T\eta_T(f)-\Gamma_T(f)\ge v\big)\le\exp\Big\{-\lambda v+\frac{(T+1)\lambda^2}{8N}\Big\}=e^{-2Nv^2/(T+1)}\quad\text{at }\lambda=\frac{4Nv}{T+1}.$$
The lower tail is the upper tail of $-f$, which takes values in $[-u,-l]$ and has $H_t^{-f}=-H_t^f$. If $U_T=0$ there are $T$ factors. $\square$

Writing $z_{T,r}$ for island $r$'s product and $\bar z=R^{-1}\sum_r z_{T,r}$, Lemma 8's proof for $f=1$ gives $\mathbb E e^{\lambda(z_{T,r}-c)}\le e^{T\lambda^2/(8N)}$ for every real $\lambda$. For independent islands,
$$
\mathbb E e^{\lambda(\bar z-c)}
=\prod_{r=1}^R\mathbb E e^{(\lambda/R)(z_{T,r}-c)}
\le e^{T\lambda^2/(8RN)} .
$$
For the upper tail at $v>0$, Markov's inequality and $\lambda=4RNv/T$ give $e^{-2RNv^2/T}$, and replacing $\lambda$ by $-\lambda$ gives the same lower tail. Since $W=M\bar z$, summation gives the pooled two-sided bound. The same argument with one island gives the first tail of part 2.

For a single inclusion coordinate let $P=\mathrm{PIP}_j$, $\hat P=\eta_T(h_j)$. Fix $s>0$. If $a=P+s<1$, then $f=h_j-a$ takes values in $[-a,1-a]$, $\Gamma_T f=-cs$ and
$$
\{\hat P>P+s\}=\{z_T\eta_T(f)>0\}
\subseteq\{z_T\eta_T(f)-\Gamma_T f\ge cs\}.
$$
If $P+s\ge1$, the strict error event is empty. The same argument with $1-h_j$ and mean $1-P$ gives the lower tail. Lemma 8 therefore bounds each one-sided inclusion error at $s$ by $\exp[-2Ns^2/(M^2(T+1))]$. The same weaker one-sided bound holds for evidence by the preceding calculation.

**Lemma 9 (paired exponential moments).** Let $h:\mathfrak P\to[0,1]$ be a terminal function, $P:=\Gamma_T(h)/c$, and
$$A_t:=z_t\eta_t(H_t^{h}),\qquad B_t:=z_t\eta_t(H_t^{1-h}),\qquad A_{-1}:=cP,\quad B_{-1}:=c(1-P).$$
Then for all $u,v\ge0$ and $0\le t\le T$,
$$\mathbb E\big[e^{N(uA_t-vB_t)}\mid\mathcal F_{t-1}\big]\le\exp\big\{N\big[(e^u-1)A_{t-1}-(1-e^{-v})B_{t-1}\big]\big\}. \tag{9.1}$$
*Proof.* Write $x=H_t^h$, $y=H_t^{1-h}$. Both are nonnegative and $x+y=H_t^1\le1$ (Lemma 6 and (3.2)), so $(x,y)$ lies in the triangle with vertices $(0,0),(1,0),(0,1)$. Given $\mathcal F_{t-1}$ the particles are iid $\Phi_t$ and $z=z_t\in(0,1]$ is fixed, so the left side is $\{\Phi_t(e^{z(ux-vy)})\}^N$. The function $(x,y)\mapsto e^{z(ux-vy)}$ is convex, so on the triangle it is at most its interpolation from the vertices:
$$e^{z(ux-vy)}\le1+x(e^{zu}-1)-y(1-e^{-zv})\le1+z\big[x(e^u-1)-y(1-e^{-v})\big].$$
The second inequality uses $e^{zu}-1\le z(e^u-1)$ and $1-e^{-zv}\ge z(1-e^{-v})$ for $z\in[0,1]$, again by convexity. Integrate against $\Phi_t$, use $z_t\Phi_t(H_t^h)=A_{t-1}$ and $z_t\Phi_t(H_t^{1-h})=B_{t-1}$ (Lemma 6 and (3.2)), and $1+w\le e^w$. $\square$

*Iteration.* Let $\psi_+(u)=e^u-1$ and $\psi_-(v)=1-e^{-v}$, both increasing and nonnegative on $[0,\infty)$. Apply (9.1) for $t=T,T-1,\dots,0$, each time with the coefficients produced by the previous step. With $k=T+1$ and $\psi^{(k)}$ the $k$-fold iterate,
$$\mathbb E\,e^{N(uA_T-vB_T)}\le\exp\big\{Nc\big[P\,\psi_+^{(k)}(u)-(1-P)\,\psi_-^{(k)}(v)\big]\big\}. \tag{9.2}$$
Two elementary bounds: $\psi_+(u)\le u/(1-u/2)$ on $[0,2)$ (that is, $e^u\le(2+u)/(2-u)$) and $\psi_-(v)\ge v/(1+v)$ (that is, $e^v\ge1+v$). For the first comparison, $\log[(2+u)/(2-u)]-u$ vanishes at zero and has derivative $u^2/(4-u^2)\ge0$. Since $1/\{u/(1-u/2)\}=1/u-1/2$ and $1/\{v/(1+v)\}=1/v+1$, induction gives
$$\psi_+^{(k)}(u)\le\frac{u}{1-ku/2}\quad(0\le u<2/k),\qquad \psi_-^{(k)}(v)\ge\frac{v}{1+kv}\quad(v\ge0). \tag{9.3}$$
For the evidence the last step is trivial, because $z_T$ is $\mathcal F_{T-1}$-measurable, so $k=T$: $z_T=z_{T-1}\eta_{T-1}(\bar G_T)$ is already the corresponding backward statistic at $T-1$. The upper bound is the case $h\equiv1$ ($A_T=z_T$, $B_T=0$, $P=1$) and the lower bound is the case $h\equiv0$ ($A_T=0$, $B_T=z_T$, $P=0$):
$$\mathbb E\,e^{Nuz_T}\le\exp\Big\{\frac{Ncu}{1-Tu/2}\Big\},\qquad \mathbb E\,e^{-Nvz_T}\le\exp\Big\{-\frac{Ncv}{1+Tv}\Big\}\quad(0\le u<2/T,\ v\ge0).\tag{9.4}$$

**One-sided evidence tails, including the pool.** Let $m=1$ for one island or $m=R$ for independent islands. For the average $Z_m^\circ$ of the $m$ scaled products $z_{T,r}$, factorization in (9.4) gives
$$
\mathbb E e^{mNu Z_m^\circ}\le e^{mNc\,u/(1-Tu/2)},\qquad
\mathbb E e^{-mNv Z_m^\circ}\le e^{-mNc\,v/(1+Tv)}.
$$
For the event $Z_m^\circ\ge c(1+\delta)$ the exponential bound has log at most $-mNc[u(1+\delta)-u/(1-Tu/2)]$. Set $u=(2/T)(1-1/\sqrt{1+\delta})$, which belongs to $(0,2/T)$. The bracket equals $(2/T)(\sqrt{1+\delta}-1)^2$. For $Z_m^\circ\le ca$, $0<a<1$, the log bound is $-mNc[v/(1+Tv)-va]$; setting $v=(a^{-1/2}-1)/T$ gives $(1-\sqrt a)^2/T$ in brackets. Dividing $Z_m^\circ$ by $c$ yields both claimed tails for $W_r$ or $W$.

### 3.5 Simultaneous estimates

**Inclusion tail from Lemma 9.** Keep $P=\mathrm{PIP}_j$, $h=h_j$ and $k=T+1$. For $a=P+s<1$ and $s>0$, (9.1) uses $A_T=z_T\hat P$, $B_T=z_T(1-\hat P)$. Thus $\{\hat P>a\}=\{(1-a)A_T-aB_T>0\}$. With $\lambda=s/(2k)$ set $u=\lambda(1-a)$ and $v=\lambda a$. Then $ku\le1/2$ as $s<1$. On this event $e^{N(uA_T-vB_T)}>1$. Using (9.2)–(9.3) and the elementary inequalities $1/(1-x/2)\le1+x$ for $0\le x\le1$, $1/(1+y)\ge1-y$ for $y\ge0$, we obtain
$$
\begin{aligned}
\log\mathbb P(\hat P>a)
&\le Nc\{P(u+ku^2)-(1-P)(v-kv^2)\}\\
&=Nc\{-\lambda s+k\lambda^2[P(1-a)^2+(1-P)a^2]\}\\
&\le -Ncs^2/(4k).
\end{aligned}
$$
Here the square bracket is at most one. If $a\ge1$ the strict event is empty. Replace $h$ by $1-h$ for the lower tail, so each one-sided inclusion tail has bound $\exp[-Ns^2/(4kM)]$ for all $s>0$.

**Joint bounds and the median model.** For $0<s\le1$, the evidence tails just proved have the same one-sided bound since
$$
\frac{2}{T}(\sqrt{1+s}-1)^2
 =\frac{2s^2}{T(1+\sqrt{1+s})^2}\ge\frac{s^2}{4k},
\qquad
\frac{(1-\sqrt{1-s})^2}{T}\ge\frac{s^2}{4k}.
$$
The first inequality uses $(1+\sqrt2)^2<8$. At $s=1$ the lower error event is empty since $W_r>0$. Let $D_N$ be the largest of the island absolute evidence and inclusion errors. The pooled errors are at most $D_N$ by the triangle inequality. Union over the $2R(p+1)$ one-sided island events gives
$$
\begin{aligned}
\mathbb P(D_N>s)&\le2R(p+1)e^{-2Ns^2/(M^2 k)} && (s>0),\\
\mathbb P(D_N>s)&\le2R(p+1)e^{-Ns^2/(4kM)} && (0<s\le1).
\end{aligned}\tag{3.4}
$$
The first inequality at $\varepsilon_H$ gives $\alpha$, and the second at $\varepsilon_B$ gives $\alpha$ whenever $\varepsilon_B\le1$. Choose the inequality for the deterministically smaller admissible radius. This is a single event at the prescribed level. If this radius is strictly below $\min_j|P_j-1/2|$, with $P_j=\mathrm{PIP}_j$, each estimate and its target fall on the same side of $1/2$, proving the median-model claim.

**Mean-square error and bias.** Let $\delta_j=\hat P-P$. The two single-coordinate bounds above give $\mathbb P(|\delta_j|>s)\le 2e^{-d s^2}$ for each $d\in\{2N/(M^2k),N/(4kM)\}$ and all $s>0$. Integrating the identity $\delta_j^2=\int_0^\infty 2s\mathbf1_{\{|\delta_j|>s\}}\,ds$ gives $\mathbb E\delta_j^2\le2/d$ in each case, hence $\mathbb E\delta_j^2\le E_2$. From part 1, $\mathbb E(W_r\delta_j)=0$. Consequently
$$
|\mathbb E\delta_j|=|\mathbb E[(1-W_r)\delta_j]|\le\sqrt{VE_2},\qquad
|\mathbb E\delta_j|=|\operatorname{Cov}(W_r,\hat P)|\le\tfrac12\sqrt V ,
$$
using $\operatorname{Var}(\hat P)\le\mathbb E(\hat P-1/2)^2\le1/4$. Finally $V\le T(M-1)/N$ and $E_2\le8kM/N$ give $\sqrt{VE_2}\le\sqrt{8TkM(M-1)}/N\le3kM/N$. For the pool, the squared mean error is at most the mean of the squared errors pointwise, and the bias averages linearly. This proves part 3 in full.

### 3.6 Part 4

Let $S\in\Omega$. Let $\mathcal S$ denote the scored set of the uninterrupted run. By S5, every draw from $\pi_0$ of every island is scored. So $\{S\notin\mathcal S\}\subseteq\{\text{no draw of island }r\text{ equals }S\}$ for each $r$, and by Lemma 2 (P3) the latter has probability exactly $\{1-\pi_0(S)\}^{N(T+L+5)}$. If the islands are independent, the events $\{\text{no draw of island }r\text{ equals }S\}$, $r\le R$, are independent and
$$\mathbb P(S\notin\mathcal S)\le\prod_{r=1}^R\{1-\pi_0(S)\}^{N(T+L+5)}=\{1-\pi_0(S)\}^{RN(T+L+5)}.$$
Next, $(1-x)^D\le e^{-Dx}$ for $x\in[0,1]$, and $\pi_0(S)\ge\Pi(S\mid D_n)/M_n$ by the definition of $M_n$; this gives the exponential bound.

*Best model.* $\widehat{\mathrm{HPM}}$ is the $\succ$-largest element of $\mathcal S\subseteq\Omega$ and $\mathrm{HPM}$ the $\succ$-largest element of $\Omega$. If $\mathrm{HPM}\in\mathcal S$ then $\mathrm{HPM}\succeq S'$ for every $S'\in\mathcal S$, so $\widehat{\mathrm{HPM}}=\mathrm{HPM}$. Hence $\{\widehat{\mathrm{HPM}}\ne\mathrm{HPM}\}\subseteq\{\mathrm{HPM}\notin\mathcal S\}$. $\square$

### 3.7 Part 5 at a fixed design

Fix the data, blocks, grid, $L$ and $R$. Substituting $s=x/\sqrt N$ in (3.4) gives both finite-$N$ bounds of 5(a), the second when $x\le\sqrt N$. The first tends to zero as $x\to\infty$ uniformly in $N$, giving the rate. For any fixed $s>0$, its bound is summable in $N$. On any common coupling,
$$
\mathbb P(D_N>s\ \text{infinitely often})
\le \lim_{n_0\to\infty}\sum_{N\ge n_0}\mathbb P(D_N>s)=0 .
$$
Intersect the probability-one events for $s=1,1/2,\ldots$ to obtain $D_N\to0$ almost surely. This proves 5(a) for every island and the pool. Part 4 at the HPM gives a summable geometric bound because $\pi_0(\mathrm{HPM})>0$. The same argument proves eventual HPM recovery, 5(b). With no exact tie at $1/2$, the finite set of coordinates has positive minimum margin. Almost surely the maximum pooled error is eventually smaller than this margin, which proves 5(c).

**5(d). Gaussian approximation.**

For terminal functions $f,g:\mathfrak P\to\mathbb R$ let $H_t^f$ be the backward functions of $f$ (horizon $T$) and
$$\mathcal V(f,g):=M^2\sum_{t=0}^T\zeta_t^2\,\operatorname{Cov}_{\mu_t}\big(H_t^f,H_t^g\big),\qquad \Sigma_{kl}:=\mathcal V(f_k,f_l),\quad f_0:=1,\ f_j:=h_j-\mathrm{PIP}_j, \tag{3.12}$$
with $\zeta_t,\mu_t$ as in Lemma 5 ($k,l\in\{0,\dots,p\}$; the $t=T$ term vanishes when $f$ or $g$ is constant).

*Step 1 (consistency in $L^2$).* For every horizon $s\le T$ and $g:E_s\to\mathbb R$, by Lemma 6(a),(c) and (3.2),
$$\mathbb E\big[\{z_s\eta_s(g)-\Gamma_s(g)\}^2\big]=\sum_{t=0}^s\mathbb E\,U_t^2\le\sum_{t=0}^s\frac{\mathbb E[z_t^2\Phi_t(H_t^2)]}N\le\frac{(s+1)\lVert g\rVert_\infty^2}N. \tag{3.5}$$
Consequences, as $N\to\infty$, for $1\le t\le T$ and $g:E_t\to\mathbb R$: $z_t=z_{t-1}\eta_{t-1}(\bar G_t)\to\Gamma_{t-1}(\bar G_t)=\zeta_t$ and $z_t\Phi_t(g)=z_{t-1}\eta_{t-1}(Q_tg)\to\Gamma_{t-1}(Q_tg)=\Gamma_t(g)=\zeta_t\mu_t(g)$, both in probability; also $z_T\to c$.

*Step 2 (conditional variances).* Fix a terminal $f$, write $H_t=H_t^f$, $\kappa:=2\lVert f\rVert_\infty$, and
$$v_t^N:=z_t^2\{\Phi_t(H_t^2)-\Phi_t(H_t)^2\}=z_t\cdot z_t\Phi_t(H_t^2)-\{z_t\Phi_t(H_t)\}^2,\qquad v_t:=\zeta_t^2\operatorname{Var}_{\mu_t}(H_t).$$
By Step 1, $v_t^N\to\zeta_t\cdot\zeta_t\mu_t(H_t^2)-\zeta_t^2\mu_t(H_t)^2=v_t$ in probability for $t\ge1$; $v_0^N=v_0$ exactly. Also $0\le v_t^N\le\kappa^2$.

*Step 3 (one stage).* Three elementary inequalities: $\lvert e^{ix}-1-ix+x^2/2\rvert\le\lvert x\rvert^3/6$ for real $x$; $\lvert e^{-y}-1+y\rvert\le y^2/2$ for $y\ge0$; $\lvert a^N-b^N\rvert\le N\lvert a-b\rvert$ for complex $a,b$ of modulus at most one. Let $Y$ be centred with $\lvert Y\rvert\le\kappa$ and variance $\sigma^2\le\kappa^2$, and $w$ real. The first two give $\lvert\mathbb E\,e^{iwY}-e^{-w^2\sigma^2/2}\rvert\le\lvert w\rvert^3\kappa^3/6+w^4\kappa^4/8$. Given $\mathcal F_{t-1}$, $\theta\sqrt N\,U_t=\sum_iwY_i$ with $w=\theta z_t/\sqrt N$ and $Y_i=H_t(X_t^i)-\Phi_t(H_t)$ iid, centred, $\lvert Y_i\rvert\le\kappa$, variance $\Phi_t(H_t^2)-\Phi_t(H_t)^2$ (Lemma 6(b)). With the third inequality and $z_t\le1$,
$$\Big\lvert\mathbb E\big[e^{i\theta\sqrt NU_t}\mid\mathcal F_{t-1}\big]-e^{-\theta^2v_t^N/2}\Big\rvert\le\varrho_N(\theta):=\frac{\lvert\theta\rvert^3\kappa^3}{6\sqrt N}+\frac{\theta^4\kappa^4}{8N}. \tag{3.6}$$

*Step 4 (induction over stages).* Let $S_t:=\sqrt N\sum_{r\le t}U_r$, $S_{-1}:=0$. Since $S_{t-1}$ is $\mathcal F_{t-1}$-measurable, (3.6) gives
$$\Big\lvert\mathbb E\,e^{i\theta S_t}-e^{-\theta^2v_t/2}\,\mathbb E\,e^{i\theta S_{t-1}}\Big\rvert\le\varrho_N(\theta)+\mathbb E\big\lvert e^{-\theta^2v_t^N/2}-e^{-\theta^2v_t/2}\big\rvert\ \longrightarrow\ 0,$$
the last term because its integrand is bounded by two and tends to zero in probability (split according to whether it exceeds any fixed positive threshold). By induction on $t$, $\mathbb E\,e^{i\theta S_T}\to\exp\{-\tfrac{\theta^2}2\sum_{t=0}^Tv_t\}$ for every real $\theta$.

*Step 5 (vector and normalisation).* For $a\in\mathbb R^{p+1}$ let $f_a:=\sum_ka_kf_k$. By Lemma 5, $\Gamma_T(f_a)=a_0c$, so by Lemma 6(a)
$$\sqrt N\sum_{t=0}^TU_t(f_a)=a\cdot V_N,\qquad V_N:=\sqrt N\big(z_T-c,\ z_T(\widehat{\mathrm{PIP}}_{r,1}-\mathrm{PIP}_1),\dots,z_T(\widehat{\mathrm{PIP}}_{r,p}-\mathrm{PIP}_p)\big).$$

By linearity of the backward functions in $f$, $\sum_t v_t(f_a)=c^2a^\top\Sigma a$. The matrix in (3.12) is a positive semidefinite sum of covariance matrices. Step 4 at $\theta=1$ therefore gives the pointwise limit $\mathbb E e^{ia\cdot V_N}\to e^{-c^2a^\top\Sigma a/2}$, the characteristic function of $Y=c\Sigma^{1/2}G$, $G$ a vector of independent standard normal coordinates. This construction includes singular $\Sigma$.

Here are the weak-convergence and normalization details. In dimension $d_*=p+1$, suppose tight random vectors $Y_N$ have characteristic functions $\chi_N$ tending pointwise to the characteristic function $\chi$ of $Y$. Add an independent $\sigma G$ to each vector with $\sigma>0$. The densities of the resulting laws have the formula
$$
u_{N,\sigma}(y)=(2\pi)^{-d_*}\int_{\mathbb R^{d_*}}
e^{-it\cdot y}\chi_N(t)e^{-\sigma^2\|t\|^2/2}\,dt .
$$
Indeed this is the expectation of the translated Gaussian density. The one-dimensional Gaussian transform follows by differentiating the standard normal integral against $e^{itx}$ and integrating by parts to get $F'(t)=-tF(t)$, $F(0)=1$. Rescaling and multiplying that identity over coordinates gives the displayed integral for a translated density, and the Gaussian factor is integrable, permitting interchange with expectation. Dominated convergence gives pointwise density convergence to $u_\sigma$, the density for $Y+\sigma G$. Both densities integrate to one, so their $L^1$ distance $2-2\int\min(u_{N,\sigma},u_\sigma)$ tends to zero by domination by $u_\sigma$. Thus all bounded continuous tests converge for the smoothed vectors. For a bounded continuous test $F$, tightness allows restriction of $Y_N$ and $Y$ to a sufficiently large ball with arbitrarily small exceptional probability. On the ball enlarged by one, $F$ is uniformly continuous. Splitting according to $\|\sigma G\|\le\delta<1$ and sending $\sigma\downarrow0$ makes the error from smoothing arbitrarily small uniformly in $N$. This proves weak convergence of $Y_N$ itself.

Apply this argument to $V_N$, which is tight because (3.5) with $s=T$ and $f=f_k$ gives $\mathbb E|(V_N)_k|^2\le(T+1)\|f_k\|_\infty^2$ uniformly in $N$. Thus $V_N\Rightarrow Y$. The desired vector is obtained by dividing the first coordinate of $V_N$ by $c$ and its remaining coordinates by $z_T$. Since $z_T\to c>0$ in probability and $V_N$ is tight, the resulting vector differs from $V_N/c$ by a vector tending to zero in probability: restrict to $\|V_N\|\le K_0$, then bound that difference by $K_0|1/z_T-1/c|$. For a bounded continuous test, uniform continuity on an enlarged ball and the exceptional-probability bound just used show that this perturbation preserves the weak limit. This proves the island limit $\mathcal N_{p+1}(0,\Sigma)$.

For independent islands, the characteristic function of their averaged normalized vectors is the product of their characteristic functions at $a/R$. Its limit is $\{e^{-a^\top\Sigma a/(2R^2)}\}^{R}=e^{-a^\top\Sigma a/(2R)}$. The averages are tight since $R$ is fixed and every summand is tight. The same smoothing argument yields the stated pooled Gaussian limit.

### 3.8 Random calibration and guarded delivery

**Measurable dependence on the design.** With fixed data, parameterize grids of length $T$ by their $T-1$ free coordinates in $\mathcal G_T=\{0<\xi_1<\cdots<\xi_{T-1}<1\}$, with $\mathcal G_1$ a singleton. The design space for parts 1–4 is the countable disjoint union over $N,T,L$ of these Borel sets. For part 5 omit $N$ from this space. A vector $U_N$ of $R$ final streams lies in the product Borel space $([0,1)^{\mathbb N})^R$. Denote its marginal law by $\nu_N$ when $N$ is a deterministic index. Where islands are assumed independent, this is their product law. An arbitrary coupling across particle counts need not make the entire sequence of streams independent of the common design.

On a fixed $(N,T,L)$ stratum, all particles, labels, ancestors, kernel proposals and model comparisons have finite ranges. For a fixed state or history the weights and tempered scores are continuous functions of the grid, and their normalizations have positive denominators on reachable histories. Categorical inversion, shuffle indices and acceptance tests are Borel comparisons of these functions and the uniforms. Even the adaptive index of the next uniform is measurable: selection of coordinate $U_i$ at a countable integer index is Borel on each branch $\{i=k\}$. The number of operations on each stratum is finite. Induction over them makes every recorded state, proposal, evidence factor and terminal mark jointly Borel in the design and the streams. Finite model comparisons with the prescribed tie order, including deterministic searches given their initial or inherited models, are Borel as well. If the frozen fit supplies additional scored models, the discovery argument can be made just on the event of no direct draw of the target, independent of which additional models are offered. In particular, no distributional assumption on additional offers is needed. Countable gluing gives measurability on the full design space.

For a terminal mark on a fixed $(T,L)$ stratum, the exact transition and path probabilities are finite sums of products of Borel functions of the grid. Thus $\mu_t,\zeta_t$ and all backward functions are Borel there, as are $M$, the bounds of parts 1–4, and every entry of $\Sigma$ in (3.12). A Borel square root of this finite-dimensional positive semidefinite matrix is available from its unique nonnegative square root: on $\|\Sigma\|\le m$ approximate $x^{1/2}$ uniformly on $[0,m]$ by polynomials, and apply them to the matrix using its orthogonal diagonalization. Hence $d\mapsto\mathcal N(0,\Sigma(d))$ is a probability kernel (push the fixed standard Gaussian law forward by $\Sigma(d)^{1/2}$), also when its rank changes. The same holds for $\Sigma(d)/R$.

**Finite-$N$ conditional statements.** If $\mathcal C=(\mathrm{grid},N,L)$ is independent of the final streams $U$, then for each output $F(d,u)$ just constructed the kernel
$$
K(d,A)=\int\mathbf1_A(F(d,u))\,\mathbb P_U(du)
$$
is measurable in $d$ for Borel $A$ and is a version of its conditional law given $\mathcal C=d$. Indeed Lemma 1(b), applied to the indicator and multiplied by any bounded function of $\mathcal C$, verifies the defining integral identity. Measurability of the integral follows first for rectangles and then by nonnegative simple approximation and monotone limits for product-measurable integrands. Analogously one can integrate the moment functions. Fixing $d$ inside this kernel gives the same island experiment as in §§3.1–3.6. Thus the identities and bounds of parts 1–4 hold conditionally, using the parameters at that value. For the discovery bound it suffices to integrate the indicator of no direct draw, which dominates the indicator of failing to score the target for every possible set of other offers.

**Conditional limit with $N$ deterministic.** Now $\mathcal D=(\mathrm{grid},L)$ is common to every run. For each $N$ the law of the primary evidence/PIP vector given $\mathcal D=d$ has the explicit version $K_N(d,\cdot)$ obtained as above with stream law $\nu_N$. These kernels are simultaneously defined for all $N$ and all admissible $d$. Intersecting the countably many probability-one events for their fixed-$N$ consequences introduces no exceptional dependence between particle counts. At each $d$, (3.4) for $s=1/j$, $j\ge1$, and the HPM miss bound are summable in $N$. More explicitly, for the relevant error events $E_N$ and any $m$,
$$
\mathbb P(\limsup_N E_N\mid\mathcal D)
\le \mathbb P\!\left(\bigcup_{N\ge m}E_N\ \middle|\ \mathcal D\right)
\le\sum_{N\ge m}\mathbb P(E_N\mid\mathcal D).
$$
The tail of the series tends to zero at each admissible design for the chosen conditional bounds. Use the direct-draw miss event for the HPM. Intersection over $j$, and the positive margin when required, give 5(a)–(c) with conditional probability one, hence also almost surely. Substituting $x/\sqrt N$ in the two conditional finite-$N$ bounds gives exactly the two rates in 5(a) at the realized $T$.

For the scaled vector in 5(d), $K_N(d,\cdot)$ is the law for the deterministic design $d$ at that $N$. The proof in §3.7 gives, for **every** such $d$, weak convergence of this sequence of measures to $\mathcal N_{p+1}(0,\Sigma(d))$, and to $\mathcal N_{p+1}(0,\Sigma(d)/R)$ for the independent pool. Evaluating the measurable kernels at $\mathcal D$ gives the asserted conditional convergence almost surely. This argument uses only the joint law of $(\mathcal D,U_N)$ separately for each $N$.

**Guard.** Couple the guarded ideal call to the uninterrupted ideal run with the same data, calibration, inherited models and final streams. Include whatever drives the clock on this space. By S6 a checkpoint changes no quantity used by the sampler and reads no variate. Induction over operations gives identical outputs on the completed-status event $C$ under I1–I4. Every fixed-$N$ error event $E$ for a completed call therefore satisfies $C\cap E_{\rm guarded}\subseteq E_{\rm uninterrupted}$. No independence from the clock is needed. For the nonnegative integrands $W_*$, $W_r\widehat{\mathrm{PIP}}_{r,j}$ and $(W_*-1)^2$, the delivered contribution counted as zero off $C$ is at most the uninterrupted integrand pointwise. Part 1 gives the first two moment bounds. For the last, the unrestricted second moment is the variance by part 1, bounded by $V$ or, for the independent pool, $V/R$ by part 2. This proves the exact-arithmetic guarded-delivery paragraph including its finite-$N$ part 5(a) bounds.

### 3.9 Worst case

Work in the approved comparison class of finite targets with arbitrary invariant moves. Fix $M>1$, $0<a<1$ and choose two states with importance weights $w=a,M$, with $\pi_0(w=a)=q=(M-1)/(M-a)$ and $\pi_0(w=M)=1-q$. Then $\pi_0(w)=1$, $\pi=w\pi_0$ has maximum density ratio exactly $M$, and $\operatorname{Var}_{\pi_0}(w)=(M-1)(1-a)$. For $T=1$, $W_r$ is the mean of $N$ iid initial weights. It is at most $a$ exactly when all are $a$, so
$$
\mathbb P(W_r\le a)=q^N=(1-(1-a)/(M-a))^N\ge1-N(1-a)/(M-a).
$$
The last inequality is the union bound on drawing the high-weight state. For $M=1$ the right hand side is $1-N\le0$ and the assertion holds for unit weights.

For general fixed $N,T$ take identity move kernels and discrepancy $d=\log w$. For $t<T$ let $\xi_t=t\epsilon$, with $0<\epsilon<1/T$, and let $\xi_T=1$. As $\epsilon\downarrow0$ the first $T-1$ weights tend to one. At the limiting grid these stages are uniform, state-independent multinomial resamplings. The relative evidence is the average of the final weights inherited from the initial population. Each possible history and its probability have a continuous evidence value and probability in this limit: all denominators are positive and only finitely many initial-state and ancestor arrays occur. Thus the first and second moments converge to those of the limiting experiment even though the grid with repeated zeros is used only for this calculation.

Draw two slots independently and uniformly with replacement immediately before the final weighting. Their product of weights, averaged conditionally on that population, is its squared mean. The slots start distinct with probability $1-1/N$ and, while distinct, their parents remain distinct with the same probability at each of the $T-1$ backward resamplings. Once merged they cannot separate backwards. The probability they have the same initial slot is therefore $1-(1-1/N)^T$. The genealogy is independent of the initial iid states. Given distinct initial slots the expected product is one, and given a common initial slot it is $\pi_0(w^2)$. The limiting variance is consequently $(M-1)(1-a)[1-(1-1/N)^T]$. Letting $a\downarrow0$ proves that the supremum reaches $V$ as a limit of strictly positive weights and admissible grids. For $M=1$ the upper bound and every variance are zero.

At fixed $a<1$ the one-stage example has lower-tail probability tending to one if $M\to\infty$ and $N/M\to0$. Conversely for any fixed accuracy $s\in(0,1]$, $N\ge4(T+1)M\ell/s^2$ makes $\varepsilon_B\le s$. This gives the asserted particle orders for fixed accuracy in the comparison class. In this example the start mass of the high-weight state may be arbitrarily small. The reported particle quantities do not in general evaluate the maximum over all feasible models that defines $M_n$.

## Checks

| Case | Direct check |
|---|---|
| $N=1$ | There is just one ancestor. The variance recursion gives $V=M-1$ for every $T\ge1$, consistent with $0<W_r\le M$ and $\mathbb EW_r=1$. Each round still contributes one proposal. |
| $T=1$ | $W_r=N^{-1}\sum_i(\pi/\pi_0)(X_0^i)$ and $\operatorname{Var}(W_r)=\operatorname{Var}_{\pi_0}(\pi/\pi_0)/N\le(M-1)/N=V$, since $(\pi/\pi_0)^2\le M(\pi/\pi_0)$. Evidence uses only the initial generation, whereas PIP estimation can also fluctuate at the terminal generation. |
| $R=1$ | Each pooled quantity equals its island quantity. The variance bound, all three evidence tails and the covariance reduce to their one-island forms. |
| $M_n=1$ | The positive ratio $\pi/\pi_0$ has mean and maximum one, so it equals one throughout. All incremental weights are deterministic constants in the state. Thus $W_r=1$, $V=0$ and the evidence coordinate of $\Sigma$ is zero. |
| $p=1$ | The single block is the full predictor set, so $\pi_0=\pi$. The sole Gibbs conditional inclusion probability is the constant $\pi(\{1\})$ since the other-coordinate configuration is empty. Every primary PIP is exact, even for $N=1$ and $L=0$; the Gaussian limit may have zero covariance. |

The approved phase‑1 finite-history check of (9.2), (9.4) and the tails was rerun locally. Its maximum ratio of an enumerated value to its bound was $0.9999892349365658$ on that finite grid. Enumeration here uses floating-point evaluation; the inequalities above are proved analytically.

## Open points

No change to the approved statement or to a ledger assumption is needed. The variance sharpness construction uses arbitrary invariant moves. Sharpness for the particular regression moves and numerical error under finite precision remain outside the conclusions.

## Citations used

The probabilistic estimates, stationary-record identity, Gaussian limit, conditional-law argument and sharpness construction are proved above. No other theorem of this cycle is used as an input. The following are the verified supporting records for the algorithm assumptions in phase 1.

- **Verified for S1.** N. Chopin (2004), “Central limit theorem for sequential Monte Carlo methods and its application to Bayesian inference,” *The Annals of Statistics* 32(6), 2385–2411, DOI 10.1214/009053604000000698. In the IMS reprint, §2.1, pp. 4–5, and Theorem 1, p. 7, specify multinomial selection. The proof of Lemma A.3, p. 19, identifies conditionally independent weighted offspring. This record supports the ancestor law. [IMS reprint, arXiv:math/0508594v1](https://arxiv.org/abs/math/0508594v1)
- **Verified for S1 and S2.** J. Marion, J. Mathews and S. C. Schmidler, “Finite-sample complexity of sequential Monte Carlo estimators,” arXiv:1803.09365v3, §2.2(ii)–(iii), p. 3, and §2.3, p. 4. The submitted manuscript gives the resampling and independent move laws. Published in *The Annals of Statistics* 51(3), 1357–1375 (2023), DOI 10.1214/23-AOS2295. The verifier read the arXiv version. [Manuscript, version 3](https://arxiv.org/abs/1803.09365v3)
- **To verify.** None required for this proof. The scope and page-level quotations of the completed checks are in the [phase‑1 citation record](../../phase1/round1/CITE_VERIFY.md).
