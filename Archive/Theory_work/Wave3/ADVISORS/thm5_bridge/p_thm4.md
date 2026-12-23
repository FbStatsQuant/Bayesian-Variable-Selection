# Theorem 4 — Monte Carlo error of the SMC-BVS sampler

**FINAL (2026-12-04).** Parts 1–4 and Remarks 4.0–4.2, proved. Produced by the owner's proof pipeline (records: `T4_PIPE/`, four rounds; the last open item, J4-1, resolved by Prover-F on the owner's order). The statement's changes relative to the paused 2026-12-01 version are listed in `T4_PIPE/FINAL.md` §0.

The implementation references are to `Scripts/SMC_BVS/core` at tag `method-v3.1.1-listpip` (commit `7100bb3b`).

## 1. Setting

### 1.1 Fixed objects

A **valid data set** has finite entries, $n\ge3$, at least one non-constant column and a non-constant response. After the method's standardisation, $p\ge1$ is the number of retained predictors, $K=\min(p,\lfloor n/2\rfloor)$ and
$$\Omega=\{S\subseteq[p]:\lvert S\rvert\le K\}.$$
For $S\in\Omega$ let $m(S)$ be the method's marginal likelihood. With the standardised $X_S$, $y$ (every squared norm $n-1$), $G=X_S^\top X_S$, $z=X_S^\top y$, $H=I+(n+1)G$, $a_0=b_0=0.01$ and $\nu=a_0+n/2$,
$$m(S)=\frac{(2b_0)^{a_0}\Gamma(\nu)}{\pi^{n/2}\Gamma(a_0)}\Big(\frac{\det(I+G)}{\det H}\Big)^{1/2}\big(2b_0+Q_S\big)^{-\nu},\qquad Q_S:=y^\top y-n\,z^\top H^{-1}z$$
(empty determinants are one, $Q_\emptyset=y^\top y$; in this display only, $\pi=3.14\ldots$). *Each $m(S)$ is positive and finite, also for a rank-deficient $X_S$:* $H$ and $I+G$ are positive definite, and completing the square gives $Q_S=\min_v\{\lVert y-X_Sv\rVert^2+(\lVert X_Sv\rVert^2+\lVert v\rVert^2)/n\}\ge0$, so $2b_0+Q_S>0$.

The capped size prior is $\varpi(S)=w(\lvert S\rvert)/\sum_{k\le K}\binom pkw(k)>0$ with $w(k)=\{2\binom{2p-1}{k}\}^{-1}$. Put $\mathrm{BF}(S)=m(S)/m(\emptyset)$, $Z=\sum_{\Omega}\varpi m$, and
$$\pi(S):=\Pi(S\mid D_n)=\varpi(S)m(S)/Z,\qquad \mathrm{PIP}_j=\pi(\{S:j\in S\}).$$
(Same formulas as T12 `STATEMENT.md` §0. The proof uses only that $\Omega$ is finite and $m,\varpi>0$.)

The following are deterministic functions of the data:
- blocks $C_1,\dots,C_J$ partitioning $[p]$, and tables $r_b(U)=\mathrm{BF}(U)>0$ for $U\subseteq C_b$ with $\lvert U\rvert\le K$;
- $\gamma_0(S)=\varpi(S)\prod_b r_b(S\cap C_b)$, $\bar Z_0=\sum_\Omega\gamma_0$, and the **start law** $\pi_0=\gamma_0/\bar Z_0$, so $\pi_0>0$ on $\Omega$;
- the **discrepancy** $d(S)=\log\mathrm{BF}(S)-\sum_b\log r_b(S\cap C_b)$; for $\varphi\in[0,1]$, $\gamma_\varphi=\gamma_0e^{\varphi d}$, $\bar Z_\varphi=\sum_\Omega\gamma_\varphi$, $q_\varphi=\gamma_\varphi/\bar Z_\varphi$;
- a symmetric neighbour graph $N(\cdot)$ on $[p]$ ($l\in N(j)\iff j\in N(l)$) and an integer $B\ge0$ (in the method, $B=\min(\lfloor\sqrt n\rfloor,\lfloor\sqrt p\rfloor,16)$; the proof allows any $B$).

Then $\gamma_1=\varpi\,\mathrm{BF}$, so $q_0=\pi_0$, $q_1=\pi$, $Z=m(\emptyset)\bar Z_1$, and
$$\frac{\pi(S)}{\pi_0(S)}=\frac{e^{d(S)}}{\pi_0(e^{d})},\qquad M_n:=\max_{S\in\Omega}\frac{\pi(S)}{\pi_0(S)}=\frac{e^{b}}{\pi_0(e^{d})},\quad b:=\max_\Omega d. \tag{1.1}$$
$M_n<\infty$ because $\pi_0>0$; $M_n\ge1$ because both laws sum to one, with equality iff $\pi=\pi_0$.

**Lemma 0 (the start sampler draws from $\pi_0$).** Let $e_b(j):=\sum_{U\subseteq C_b,\lvert U\rvert=j}r_b(U)$ for $0\le j\le\min(\lvert C_b\rvert,K)$ and $e_b(j)=0$ otherwise. Set $F_0(k):=\mathbf 1\{k=0\}$ and $F_b(k):=\sum_je_b(j)F_{b-1}(k-j)$ for $b=1,\dots,J$, $0\le k\le K$ (entries out of range are zero). The **backward sampler** (i) draws a size $k\in\{0,\dots,K\}$ with probability $w(k)F_J(k)/D_0$, $D_0:=\sum_{k\le K}w(k)F_J(k)$; (ii) sets $s_J=k$ and, for $b=J,\dots,1$, draws $j_b$ with probability $e_b(j_b)F_{b-1}(s_b-j_b)/F_b(s_b)$ and sets $s_{b-1}=s_b-j_b$; (iii) for each $b$ draws $U_b\subseteq C_b$ of size $j_b$ with probability $r_b(U_b)/e_b(j_b)$; and returns $S=\bigcup_bU_b$. Then every probability used has a positive denominator, $D_0/\sum_{k\le K}\binom pkw(k)=\bar Z_0$, and $\mathbb P(S=s)=\pi_0(s)$ for every $s\in\Omega$. Calls with fresh variates are independent.

*Proof.* By induction on $b$, $F_b(k)$ is the sum of $\prod_{b'\le b}r_{b'}(U_{b'})$ over all choices $U_{b'}\subseteq C_{b'}$ with total size $k$ (split on the size of the last block). Each such subset has size at most $k\le K$. So $F_J(k)=\sum_{\lvert S\rvert=k}\prod_br_b(S\cap C_b)$ and $D_0=\sum_\Omega w(\lvert S\rvert)\prod_br_b(S\cap C_b)$, which is $\bar Z_0$ times the normaliser of $\varpi$. All $r_b>0$, so $F_b(s_b)>0$ at every value $s_b$ that the sampler reaches with positive probability, and $e_b(j_b)>0$ for every $0\le j_b\le\min(\lvert C_b\rvert,K)$. The probability of the outcome $(k,(j_b),(U_b))$ is
$$\frac{w(k)F_J(k)}{D_0}\prod_{b=1}^J\frac{e_b(j_b)F_{b-1}(s_{b-1})}{F_b(s_b)}\prod_{b=1}^J\frac{r_b(U_b)}{e_b(j_b)}=\frac{w(k)\,F_0(s_0)\prod_br_b(U_b)}{D_0},$$
because the $F_b$ telescope and the $e_b$ cancel. $F_0(s_0)=1$ forces $\sum_bj_b=k$, and each $s\in\Omega$ arises from exactly one outcome. The right side is then $\gamma_0(s)/\bar Z_0=\pi_0(s)$. $\square$

The code skips two deterministic choices. At remaining size zero all unassigned sizes are zero. At block size $j_b=0$ the unique subset is $\emptyset$. These skips preserve the law (`v3_start.h:158–176`, especially lines 163 and 169). The feasible table domain is enforced at lines 92 and 107.

**Order on models.** $S\succ S'$ iff $\pi(S)>\pi(S')$, or $\pi(S)=\pi(S')$ and $\lvert S\rvert<\lvert S'\rvert$, or both are equal and $S$ precedes $S'$ lexicographically. This is a strict total order. $\mathrm{HPM}$ is the $\succ$-largest element of $\Omega$; $\mathrm{MPM}=\{j:\mathrm{PIP}_j>1/2\}$.

### 1.2 Moves

At temperature $\varphi$ there are $m_\ast=p+B+2$ labelled **elementary steps**, each a Markov kernel on $\Omega$. Put $\gamma_\varphi(S):=0$ for $S\notin\Omega$.
- **Gibbs $j$** ($j\in[p]$). With $S^+=S\cup\{j\}$, $S^-=S\setminus\{j\}$: move to $S^+$ with probability
$$o_j(S,\varphi):=\frac{\gamma_\varphi(S^+)}{\gamma_\varphi(S^+)+\gamma_\varphi(S^-)}$$
and to $S^-$ otherwise ($o_j=0$ if $S^+\notin\Omega$). The number $o_j(S,\varphi)$ is the step's **recording**; it is computed before the draw.
- **Uniform swap.** If $\lvert S\rvert\in\{0,p\}$, stay. Else draw $j$ uniform in $S$ and $l$ uniform in $[p]\setminus S$, propose $S'=S\setminus\{j\}\cup\{l\}$, accept with probability $1\wedge\gamma_\varphi(S')/\gamma_\varphi(S)$.
- **Neighbour swap** ($B$ labels). If $S=\emptyset$, stay. Else draw $j$ uniform in $S$; if $N(j)\setminus S=\emptyset$, stay; else draw $l$ uniform in $N(j)\setminus S$, propose $S'=S\setminus\{j\}\cup\{l\}$, accept with probability $1\wedge\dfrac{\gamma_\varphi(S')}{\gamma_\varphi(S)}\cdot\dfrac{\lvert N(j)\setminus S\rvert}{\lvert N(l)\setminus S'\rvert}$.
- **Independence.** Draw $\xi\sim\pi_0$, accept with probability $1\wedge e^{\varphi[d(\xi)-d(S)]}$.

**Round.** A round at $\varphi$ from $x$ draws an order $\sigma$ uniformly among the $m_\ast!$ bijections from positions to labels, whatever $x$ is; sets $x_0=x$; and for $k=1,\dots,m_\ast$ draws $x_k$ from the kernel of step $\sigma(k)$ at $x_{k-1}$. Its **record** is $\rho=(\sigma,x_0,\dots,x_{m_\ast},\xi)$, with $\xi$ the proposal of its independence step. $\mathbf R_\varphi(x,\cdot)$ is the law of $\rho$, and $K_\varphi(x,\cdot)$ the law of the end state $x_{m_\ast}$.

### 1.3 One island

A **frozen calibration** is a grid $0=\xi_0<\dots<\xi_T=1$ with $T\ge1$, and integers $N\ge1$, $L\ge0$. Write $\Delta_t=\xi_t-\xi_{t-1}$, $G_t=e^{\Delta_td}$, $q_t=q_{\xi_t}$.

**Definition 1 (island).** The island is a finite sequence of operations in the following fixed order. The result of each operation is drawn from the stated kernel given the results of all earlier operations.
1. *Start.* For $i=1,\dots,N$: $X_0^i\sim\pi_0$. Set $\hat Z_{(0)}=m(\emptyset)\bar Z_0$.
2. *Stage $t=1,\dots,T$.* (a) *Reweight:* $\hat Z_{(t)}=\hat Z_{(t-1)}\cdot N^{-1}\sum_iG_t(X_{t-1}^i)$. (b) *Resample (multinomial):* for $i=1,\dots,N$, $A_t^i=k$ with probability $G_t(X_{t-1}^k)/\sum_lG_t(X_{t-1}^l)$. (c) *Move:* for $i=1,\dots,N$, a round at $\xi_t$ from $X_{t-1}^{A_t^i}$, with record $\rho_t^i\sim\mathbf R_{\xi_t}(X_{t-1}^{A_t^i},\cdot)$; for $t<T$, $X_t^i$ is its end state.
3. *Burn-in and measured rounds.* For $s=1,\dots,L+4$, and within each $s$ for $i=1,\dots,N$: a round at $\varphi=1$ from the end state of particle $i$'s previous round, with record $\rho_{T+s}^i$. Rounds $s\le L$ are burn-in; rounds $s=L+u$, $u=1,\dots,4$, are measured. There is no resampling after stage $T$.

The **terminal record** of particle $i$ is $X_T^i:=(\rho_T^i,\rho_{T+1}^i,\dots,\rho_{T+L+4}^i)\in\mathfrak P$, a finite set. $\mathbf K_T(x,\cdot)$ denotes the law of a chain of $L+5$ rounds at $\varphi=1$ started at $x$.

**Reported by the island.**
$$\hat Z_r:=\hat Z_{(T)}=m(\emptyset)\bar Z_0\prod_{t=1}^T\frac1N\sum_{i=1}^NG_t(X_{t-1}^i),\qquad \widehat{\mathrm{PIP}}_{r,j}:=\frac1N\sum_{i=1}^Nh_j(X_T^i),\quad h_j:=\frac14\sum_{u=1}^4o_j(y_{u,j},1),$$
where $y_{u,j}$ is the state of the particle immediately before its Gibbs-$j$ step in measured round $u$ (position $\sigma^{-1}(\text{Gibbs }j)-1$ of that round's path). So $h_j:\mathfrak P\to[0,1]$.

**Draws from $\pi_0$.** The island makes $D:=N(T+L+5)$ draws from $\pi_0$: the $N$ start draws, and the proposal $\xi$ of each of the $N(T+L+4)$ rounds.

### 1.4 The run and what it reports

The run consists of $R\ge1$ islands with the same frozen calibration. It reports
$$\hat Z=\frac1R\sum_r\hat Z_r,\qquad \widehat{\mathrm{PIP}}_j=\frac1R\sum_r\widehat{\mathrm{PIP}}_{r,j},\qquad \widehat{\mathrm{MPM}}=\{j:\widehat{\mathrm{PIP}}_j>1/2\}.$$
A model is **scored** if its exact score has been offered to the run's best-model record, including when a stored score is reused. The set $\mathcal S$ of scored models satisfies $\mathcal S\subseteq\Omega$ and contains every draw from $\pi_0$ of every island, accepted or not (it also contains Gibbs and swap candidates, block-table models, models inherited from the calibration and local-search models). $\widehat{\mathrm{HPM}}$ is the $\succ$-largest element of $\mathcal S$. Scoring and storing models does not feed back into the particles.

The theorem concerns these primary outputs. The separately reported list quantities (inclusion probabilities renormalised on the stored models) are not covered.

### 1.5 Idealisations (all of them)

- **(I1) Exact arithmetic.** Scores, tables, $\bar Z_0$, weights, probabilities, cumulative sums and comparisons are exact. Section 1.1 gives positive definite $H,I+G$ and $2b_0+Q_S>0$, so the scorer succeeds in exact arithmetic.
- **(I2) Ideal random numbers.** Each island reads an iid $U[0,1)$ stream. The streams are independent of the calibration. "Independent islands" means that the $R$ streams are independent; it is assumed only where stated.
- **(I3) Exact block sampling.** The production start and independence proposals use the same backward sampler. Its normalizer, probability tables and sampling loop agree with Lemma 0 under (I1), as checked in §1.6. With (I2), successive calls within one island draw independently from $\pi_0$. Independence across islands is assumed only for conclusions that explicitly require independent streams.
- **(I4) Frozen calibration.** The grid, $N$, $L$ (and the blocks, tables and graph, which depend on the data only) are fixed before the final streams are read and are independent of them. All statements are for a fixed calibration. If the calibration $\mathcal C$ is random and independent of the final streams, they hold conditionally on $\mathcal C$ (Lemma 1(b)).
- **(I5) Uninterrupted final experiment.** Continue the ideal run through all bridge stages, terminal rounds and searches. Section 3.8 couples this experiment to the same run under (I1)–(I4) with its elapsed-time guard enabled. Memory preflight precedes launch.
- **(I6) Sampler branch.** A run that enumerates $\Omega$ reports exact quantities and is not the subject of the theorem.

Under (I1)–(I5) each island is exactly the object of Definition 1 (§1.6). Nothing else is idealised: no assumption on the data, on mixing, on $N$, $T$, $L$ or $R$.

### 1.6 Match to the code

Paths in the table are relative to `Scripts/SMC_BVS/core`. A bare line range refers to `cpp/v3_engine.h`. The following setup operations were checked in the same source.

- **Start tables.** `cpp/v3_start.h:76–98` scores precisely the feasible block subsets, with log-ratio zero for $\emptyset$. Lines 101–119 group by size up to $\min(\lvert C_b\rvert,K)$, fill `logprof` with $\log e_b(j)$ and `sub_cum` with the cumulative within-size law $r_b(U)/e_b(j)$. Lines 122–131 initialize $F_0(k)=\mathbf1\{k=0\}$ and compute $\log F_b(k)$ by truncated convolution. With the normalized per-model prior of `cpp/v3_score.h:68–70`, lines 133–138 of `cpp/v3_start.h` sum $\varpi(S_k)F_J(k)$ over sizes to obtain $\bar Z_0$ (any $S_k$ of size $k$), and normalize these terms for the size draw. Lines 140–150 normalize the terms $e_b(j)F_{b-1}(r-j)$ to form `cond_cum` at each reachable remainder $r$. These are the three conditional draws in Lemma 0.
- **Neighbor graph.** `cpp/v3_blocks.h:149–173` excludes the central vertex at line 159, adds each chosen edge in both directions at line 170, and sorts and removes duplicates at line 171. The graph is simple and symmetric, including the empty graph for $p=1$. Every proposed neighbor swap therefore has at least one reverse candidate, the deleted vertex.
- **Scores.** `cpp/v3_score.h:14, 39–70` defines $a_0,b_0,\nu$, the marginal likelihood constant, $m(\emptyset)$, $w(k)$ and the normalized prior of §1.1. Lines 174–201 form $H$ and $I+G$. Lines 203–223 compute their log determinants, solve for the quadratic $z^\top H^{-1}z$ and return $\log m(S)$ of §1.1. The equivalent nonnegative evaluation of $Q_S$ at lines 147–159 evaluates the quadratic minimum of §1.1 at its minimizer $nH^{-1}z$. Thus these code expressions give the stated scorer under (I1).


| Object of §1.2–1.4 | Code |
|---|---|
| start draws, scored | `:286–292` (`draw_start` → `draw_pi0`, `v3_start.h:158–176`; `eval` with a ledger event) |
| fresh starts in the final run | `v3_core.cpp:443–447` passes `nullptr` for `init_states`, so line 289 takes the exact start-draw branch. |
| fixed final grid | `v3_run.R:77–82, 227` checks finite entries, length at least two, endpoints 0 and 1, and strict increase. Lines 268–273 install this grid with `adaptive=false`. Lines 306–308 read its successive entries, bypassing the pilot rule at lines 309–314. Hence $T\ge1$. |
| $\hat Z_{(0)}=m(\emptyset)\bar Z_0$; weights $e^{\Delta_td}$; increment before resampling | `:299`, `:317`, `:318–322` |
| multinomial resampling at every stage: $N$ uniforms, inverse CDF of the normalised weights | `:324`, `:234–259` |
| one round per particle at $\xi_t$, particles in turn | `:331`, `:215–218`, `:202–214` |
| uniform order (Fisher–Yates), drawn before the steps, from variates only | `:195–200` |
| Gibbs $j$; recording added before the uniform is read | `:113–132` (recording `:128`, draw `:129–131`) |
| uniform swap; neighbour swap with ratio `cand.size()/back`; independence step | `:146–159`; `:162–180`; `:182–192` |
| $L$ burn-in rounds, then 4 measured rounds, no resampling | `:343–347`, `:351–360` |
| $\widehat{\mathrm{PIP}}_{r,j}=$ accumulated recordings$/(4N)$; $\hat Z_r$ | `:364`, `:365` |
| recording belongs to the current island | `v3_core.cpp:443–452` runs islands serially. Each island zeroes the engine member `rb_acc` at line 350, enables recording only during its measured rounds (354–356), and copies its own totals to the result (362–365). |
| pooled $\hat Z$ (log-sum-exp minus $\log R$), pooled PIP (row means), MPM (strict $>0.5$) | `v3_run.R:150–163` |
| every evaluated model is offered to the HPM at its first evaluation in the run; the cache and ledger are created inside the final run | `:89–101`; `v3_ledger.h:84–88, 104–113`; `v3_core.cpp:407–411` |
| order $\succ$ (`hpm_better`: larger $F$, then smaller size, then lexicographic), $F=\log\varpi+\log m$ | `v3_util.h`, `hpm_better` |
| one stream per island, `seed_stream(seed, 9 + r)` | `v3_core.cpp:443–446` |
| elapsed-time guard and final status | `v3_runtime.h:18–27`, `v3_engine.h:335–338` and `v3_core.cpp:451, 459, 480, 483–484, 509`. See §3.8. |

Three remarks on the match.
- The engine has no round at stage 0, and the stage-$t$ round is at the new temperature $\xi_t$ (`:308`, `:331`), as in Definition 1.
- Production uses $R=4$ (`v3_run.R:91`) and $N=N_e$, $L$ from the budgets. The theorem allows any $R,N\ge1$, $L\ge0$.
- The Hastings ratios of the two swaps in the code are those of §1.2 (Lemma 3 checks that they are the correct ones).

**Lemma 1 (fresh variates; freezing).**
(a) Let $U_1,U_2,\dots$ be iid $U[0,1)$, $\mathcal G_n=\sigma(U_1,\dots,U_n)$, and $\tau$ an a.s. finite stopping time of $(\mathcal G_n)$. Then $(U_{\tau+k})_{k\ge1}$ is iid $U[0,1)$ and independent of $\mathcal G_\tau$.
(b) Let $X,Y$ be independent random elements and $g\ge0$ or bounded, jointly measurable. Then $\mathbb E[g(X,Y)\mid X]=\bar g(X)$ a.s., with $\bar g(x):=\mathbb E\,g(x,Y)$.

*Proof.* (a) Let $A\in\mathcal G_\tau$ and $B\subseteq[0,1)^k$ Borel. Then $A\cap\{\tau=n\}\in\mathcal G_n$ is independent of $(U_{n+1},\dots,U_{n+k})$, so
$$\mathbb P\big(A\cap\{(U_{\tau+1},\dots,U_{\tau+k})\in B\}\big)=\sum_n\mathbb P(A\cap\{\tau=n\})\,\lambda^k(B)=\mathbb P(A)\lambda^k(B).$$
(b) For a measurable set $C$, Fubini's theorem on the product law gives $\mathbb E[g(X,Y)\mathbf 1_C(X)]=\int_C\int g(x,y)\,P_Y(dy)\,P_X(dx)=\mathbb E[\bar g(X)\mathbf 1_C(X)]$. $\square$

*Why the coded island is Definition 1.* The code runs the operations of Definition 1 in the stated order (table above). Each operation computes its result from its input, which is a function of earlier results, and from the next unread variates; which operation comes next and how many variates it reads are determined by the values already read, the data and the calibration. So the index of the last variate read before an operation starts is a stopping time, and by Lemma 1(a),(b) the conditional law of the result given all earlier variates of that island’s stream is the law obtained by feeding the operation iid uniforms. Under (I1) and (I3) that law is the kernel of Definition 1: a categorical draw by inverse CDF has the stated probabilities; a comparison $u<a$ succeeds with probability $a$; Fisher–Yates yields a uniform order; the start routine yields $\pi_0$. The cache supplies exact scores under (I1) and the ledger tracks score events and the running best. Neither changes any transition, weight, evidence increment or Gibbs probability. The shared engine accumulates the current island's recorded Gibbs probabilities, resets the accumulator before measuring the next island and exports each island's own sum. Thus sharing the engine does not couple the island estimates under independent streams. Compare W1-N1 Lemma B (`Theory_work/Wave1/W1-N1/lemmas/L1_bridge.md`).

## 2. Statement

**Notation.** $\Omega$ is the model space, $\Pi(\cdot\mid D_n)$ the exact posterior on it, $Z$ the exact evidence, $\mathrm{PIP}_j$ the exact inclusion probabilities, $\mathrm{MPM}$ and $\mathrm{HPM}$ the exact median and highest posterior models (ties in the $\mathrm{HPM}$ by the method's rule). $\pi_0$ is the block start law. The frozen grid is $0=\xi_0<\dots<\xi_T=1$, $T\ge1$. There are $R\ge1$ islands of $N\ge1$ particles, with $L\ge0$ burn-in rounds and four measured rounds at $\xi=1$. Island $r$ reports $\hat Z_r$ and $\widehat{\mathrm{PIP}}_{r,j}$; the run reports $\hat Z=R^{-1}\sum_r\hat Z_r$, $\widehat{\mathrm{PIP}}_j=R^{-1}\sum_r\widehat{\mathrm{PIP}}_{r,j}$, $\widehat{\mathrm{MPM}}=\{j:\widehat{\mathrm{PIP}}_j>1/2\}$, and $\widehat{\mathrm{HPM}}$, the best model among those it scored. Every model that an island draws from $\pi_0$ is scored: its $N$ start models and one proposal per particle in each of its $T+L+4$ rounds, accepted or not.

The largest factor by which the start law under-weights a model is
$$M_n:=\max_{S\in\Omega}\frac{\Pi(S\mid D_n)}{\pi_0(S)}\in[1,\infty),$$
with $M_n=1$ only if the start law is the posterior.

**Conventions.**
- The data are fixed and valid (finite, $n\ge3$, a non-constant response and at least one non-constant predictor; $p$ counts the retained predictors). The calibration is fixed: the blocks, the grid, $N$ and $L$ are chosen before the random numbers of the final run are drawn, and independently of them. $\mathbb P$ and $\mathbb E$ are over the final streams for the uninterrupted run. For a guarded run the probability space also carries the clock (§3.8).
- Arithmetic is exact and the random numbers are ideal.
- Parts 1–4 describe the uninterrupted ideal run. On the same (I1)–(I4) assumptions the time-guarded final run completes when it returns `status == "completed"`. A probability bound $b$ then bounds the joint probability of completion and error. The identities in part 1 and the variance in part 2 concern the uninterrupted run. For delivered estimates their one-sided moment forms are given in §3.8. The moment bounds concern joint delivery and accuracy under exact arithmetic. Finite-precision behavior is outside their scope.
- A run that enumerates the model space reports the exact quantities; the theorem concerns the sampler.

**Theorem 4 (Monte Carlo error, any data set).** For every valid data set, every frozen calibration and all $R,N\ge1$:

1. *Unbiasedness.* $\mathbb E\hat Z_r=\mathbb E\hat Z=Z$, and $\mathbb E\big[\hat Z_r\,\widehat{\mathrm{PIP}}_{r,j}\big]=Z\,\mathrm{PIP}_j$ for every $r$ and $j$. Hence $\mathbb P(\hat Z/20>Z)\le0.05$. This limits overestimation only (Remark 4.0).
2. *Evidence.*
$$\operatorname{Var}\big(\hat Z_r/Z\big)\le\frac{T\,(M_n-1)}{N},\qquad \operatorname{Var}\big(\hat Z/Z\big)\le\frac{T\,(M_n-1)}{N},\qquad\text{and, for independent islands,}\qquad \operatorname{Var}\big(\hat Z/Z\big)\le\frac{T\,(M_n-1)}{RN}.$$
   In all three bounds the factor $T/N$ can be replaced by $1-(1-1/N)^T\le\min\{1,T/N\}$, preserving the factor $1/R$ for independent islands. Thus the relative variance never exceeds $M_n-1$ (R1).
3. *All inclusion probabilities at once.* Let $\alpha\in(0,1)$ and $\varepsilon:=\sqrt{(T+1)\log\{2R(p+1)/\alpha\}/(2N)}$. With probability at least $1-\alpha$, for every island $r$ and every predictor $j$,
$$\Big\lvert\frac{\hat Z_r}{Z}-1\Big\rvert\le M_n\varepsilon\qquad\text{and}\qquad\big\lvert\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j\big\rvert\le M_n\varepsilon .$$
On the same event the two bounds hold for $\hat Z$ and $\widehat{\mathrm{PIP}}_j$, and $\widehat{\mathrm{MPM}}=\mathrm{MPM}$ if $M_n\varepsilon<\min_j\lvert\mathrm{PIP}_j-1/2\rvert$. The islands need not be independent.
4. *Best model.* For every model $S\in\Omega$,
$$\mathbb P(S\text{ is not scored})\le\{1-\pi_0(S)\}^{N(T+L+5)},$$
and for independent islands
$$\mathbb P(S\text{ is not scored})\le\{1-\pi_0(S)\}^{RN(T+L+5)}\le\exp\Big\{-RN(T+L+5)\,\frac{\Pi(S\mid D_n)}{M_n}\Big\}.$$
If the $\mathrm{HPM}$ is scored then $\widehat{\mathrm{HPM}}=\mathrm{HPM}$; so the bounds with $S=\mathrm{HPM}$ bound $\mathbb P(\widehat{\mathrm{HPM}}\ne\mathrm{HPM})$.

No assumption is made on the data, and none on how fast the moves mix.

**Remark 4.0 (lower tail of the evidence).** For $W=\hat Z_r/Z$ and for $W=\hat Z/Z$ with any dependence between islands, $0<W\le M_n$ and $\mathbb EW=1$. For every $0<a<1$,
$$\mathbb P(W\le a)\le\frac{M_n-1}{M_n-a}.$$
This bound is sharp among laws on $(0,M_n]$ with mean one. In the abstract one-stage example of check 2 the probability that an island estimate is at most $aZ$ can approach one when $N/M_n\to0$. For general grids the variance bound makes that probability small when $N\gg T(M_n-1)/(1-a)^2$. In two stored runs the pooled estimate fell below the total exact weight of the stored models by a factor of at least 36 ($n=100$, $p=1{,}000$) and about 3 (the 1M engine, $p=10^6$). Check 7 derives these empirical comparisons.

**Remark 4.1 (many particles).** Fix the data, the grid, $L$ and $R$, and let $N\to\infty$.
- (a) *Rate.* $\lvert\hat Z/Z-1\rvert$ and $\max_j\lvert\widehat{\mathrm{PIP}}_j-\mathrm{PIP}_j\rvert$ are $O_P(N^{-1/2})$: for every $x>0$ and every $N$, the probability that either exceeds $x/\sqrt N$ is at most $2R(p+1)\exp\{-2x^2/(M_n^2(T+1))\}$.
- (b) *Almost sure convergence.* Let the runs for $N=1,2,\dots$ be defined on one probability space, in any way. Then $\hat Z/Z\to1$ and $\max_j\lvert\widehat{\mathrm{PIP}}_j-\mathrm{PIP}_j\rvert\to0$ almost surely.
- (c) *Best model.* On the same space, almost surely $\widehat{\mathrm{HPM}}=\mathrm{HPM}$ for all large $N$. (Part 4 only.)
- (d) *Median model.* If no $\mathrm{PIP}_j$ equals $1/2$, almost surely $\widehat{\mathrm{MPM}}=\mathrm{MPM}$ for all large $N$. (Part 3.)
- (e) *Central limit theorem.* For each island,
$$\sqrt N\Big(\frac{\hat Z_r}{Z}-1,\ \widehat{\mathrm{PIP}}_{r,1}-\mathrm{PIP}_1,\ \dots,\ \widehat{\mathrm{PIP}}_{r,p}-\mathrm{PIP}_p\Big)\ \Rightarrow\ \mathcal N_{p+1}(0,\Sigma),$$
possibly singular, with $\Sigma$ given in (3.12); for independent islands the pooled vector has limit $\mathcal N_{p+1}(0,\Sigma/R)$. For the inclusion coordinates the limit also follows from Chopin (2004, Theorem 1) by the reduction in §3.7.

**Refinements.**
- (R1) Put $V=(M_n-1)\{1-(1-1/N)^T\}$. Then $\operatorname{Var}(\hat Z_r/Z)\le V$, and $\operatorname{Var}(\hat Z/Z)\le V$ under arbitrary dependence or $\le V/R$ for independent islands. Check 3 proves sharpness of the single-island bound over finite targets, invariant moves and admissible grids.
- (R2) For the evidence alone, for every $v>0$, $\mathbb P(\lvert\hat Z_r/Z-1\rvert\ge M_nv)\le2e^{-2Nv^2/T}$.
- (R3) The absolute bias of each primary inclusion estimate satisfies
  $$\big|\mathbb E\,\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j\big|
    \le\min\!\left\{\tfrac12\sqrt V,\ M_n\sqrt{\frac{(T+1)V}{N}}\right\}
    \le \frac{M_n\sqrt{T(T+1)(M_n-1)}}{N}.$$
  The same bias bound holds for the arithmetic island average.

**Remark 4.2 (numerical scale of the bounds).** $M_n$ is a maximum over all feasible models. The run alone generally supplies no value for it. To illustrate the arithmetic, take $N=2{,}500$, $R=16$, $p=10^6$, $T=60$ and $\alpha=0.05$. The first three settings are those of the million-column engine, whereas the source correspondence in §1.6 is for v3.1.1, which runs four islands (O2). In the ideal model at these settings, $\varepsilon=0.49737\ldots$. For independent islands part 2 gives the upper bound $\sqrt{60/40000}\sqrt{M_n-1}$ on the pooled relative standard deviation. The one-stage variance bound is $(M_n-1)/N$ per island, so these inequalities alone establish no improvement from tempering. Between-island spread measures variation within a run and can miss a shared error.

For the shuffled SNR 3 data, the measured $\log\pi_0(S_0)$ is $-23.038$. The fit estimated the posterior mass by occupancy, $\widehat\Pi_{\rm occ}(S_0\mid D_n)=e^{-1.385}$ to printed precision. The deterministic list calculation gives an **upper** bound of about $e^{-1.093}$ on the exact posterior mass. The plug-in ratio is $e^{-1.385+23.038}\approx2.53\times10^9$. The theorem gives $M_n\ge\pi(S_0)/\pi_0(S_0)$ with the exact numerator: if $\pi(S_0)$ is at least the occupancy value, this inequality would put $M_n$ at least at the plug-in scale. Substituting $M_n=2.53\times10^9$ gives a pooled standard-deviation bound of about $1.95\times10^3$ and a simultaneous error bound of about $1.26\times10^9$, exceeding the full PIP range. Larger $M_n$ makes both bounds looser. These figures describe a conditional evaluation of the upper bounds.

Part 4's first independent-island bound uses only the start mass. At $L=9$ (the budget $\max(4,\lceil\log_2(n+1)\rceil)$ for $n=500$), the value of $(1-\pi_0(S_0))^{40000(60+9+5)}$ is about $0.99971$ without any occupancy assumption. This is an upper bound on missing $S_0$ for the ideal island law at these settings. The measured start mass on the same data in original column order was about $0.37$. The corresponding plug-in ratios are larger on the other three shuffled runs in the Engineering table. Reordering can change the partition and $\pi_0$ even though relabeling preserves the exact posterior. [Engineering report, §1](inputs/START_MASS_2026-12-01.md)

The departmental draft gives an equicorrelated design with $p=n$ and one true predictor in which all hypotheses of Theorem 2(b) hold and, for some $c>0$, $M_n\ge e^{cn}/\{2(p-1)\}$ with probability tending to one. This gives exponential growth even under those hypotheses. The department records two derivations. The example awaits independent review and is cited here without proof. [Departmental draft, Remark 5.2 and status table](DRAFT.md)

