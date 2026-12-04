# Theorem 4 — Monte Carlo error of the SMC-BVS sampler

Round 3, DRAFT_F (Prover-F). Base text: `round2/DRAFT_A.md`. Fixes: J2-1 to J2-4 of `round2/JUDGE_RULINGS.md`. No settled mathematics is reopened; no displayed inequality of parts 1–4 changes.

## Round-3 changes

| Item | Revision | Location |
|---|---|---|
| J2-1 | (R1) is stated and proved to be sharp in the class the proof covers: finite targets with the same $M_n$, grids with $T$ steps, moves only assumed invariant. The proof (identity moves, first $T-1$ grid steps tending to zero, two-point weights; limiting variance $(M-1)(1-a)\{1-(1-1/N)^T\}$) replaces "a matching lower bound for $T>1$ is open". O3 is narrowed to the method's own moves on regression targets. | §4 check 3 (new statement and proof); §5 O3; one clause in (R1); row J1-5 of the round-2 table is unchanged |
| J2-2 | Remark 4.2: the sentence of `THM4.md` on exponential growth of $M_n$ under the hypotheses of Theorem 2(b) is restored, with its status (derived twice, not yet reviewed, not proved here). Recorded in C7. | §2 Remark 4.2 (last paragraph); §0 C7 |
| J2-3 | Independence of successive $\pi_0$ calls is stated within one island; across islands only when the islands are independent. | §1.5 (I3); §1.6, "Why the coded island is Definition 1" |
| J2-4 | Remark 4.1(a) displays the two-sided quantity $\lvert\hat Z/Z-1\rvert$, as (3.4) proves. (R2) holds "for every $v>0$". | §2 Remark 4.1(a), (R2) |

Nitpicks folded in at one line each (not required): CF2-1 (file names in the table row "fixed final grid"), CF2-2 (source of $L=9$; the value for $L=0$), CF2-3 (Chopin's $\tilde\pi_s$ named; one clause in §6), CF2-4 (reason restored in C1; the stored-run sentence labelled empirical), CF2-5 ((R1) values added to the table of check 6).

Boundary cases were re-read for every sentence added in this round: $N=1$, $T=1$, $M_n=1$ and ties at $1/2$. The additions use weak inequalities and state a supremum, not a strict comparison.

## Round-2 changes (kept for the record)

| Item | Revision | Location |
|---|---|---|
| J1-1 | Distinguished the model score $\gamma_\varphi$ from the scaled measures $\Gamma_s$. | Lemmas 5–6, §§3.2–3.7 |
| J1-2 | Defined delivery under the time guard and proved bounds on delivered errors and moments. | (I1), (I5), §2 conventions, §3.8 |
| J1-3 | Checked the start tables, graph, scorer, fixed-grid launch, fresh starts and island recording reset. | Lemma 0, (I3), §1.6, O1 |
| J1-4 | Restricted block scores and size profiles to feasible sizes. | §1.1, Lemma 0 |
| J1-5 | Retained the accumulated variance in the recursion and sharpened the finite-$N,T$ bound. | Part 2, (R1), §3.4, checks 3–4, O3 |
| J1-6 | Integrated the coordinate tails to obtain an order-$1/N$ bias bound. | (R3), §§3.3–3.5, check 5 |
| J1-7 | Extended the lower-tail bound to the pooled evidence, identified its sharpness class and corrected the empirical lower factors. | Remark 4.0, checks 2 and 7 |
| J1-8 | Distinguished the measured start mass from the fitted posterior mass and evaluated the rates conditionally. | C7, Remark 4.2 |
| J1-9 | Identified the inclusion covariance directly with Chopin's equations (9)–(10). | Remark 4.1(e), §3.7 |
| J1-10 | Verified the textbook theorem and lemma numbers and recorded the source checks. | §6 |

The implementation references are to `Scripts/SMC_BVS/core` at tag `method-v3.1.1-listpip` (commit `7100bb3b`). The reviewed round-1 proof supplies the base text and the numerical experiment in check 6.

## 0. Changes to the statement

The original four finite-particle inequalities remain valid. The following changes specify their scope and give stronger consequences of the same proof.

| # | Change | Reason |
|---|---|---|
| C1 | Moved the stored-run comparison to Remark 4.0 and check 7. | A theorem contains only what is proved: the comparison is empirical, the run records were not inspected (O4), and one of the two runs is from the 1M engine (O2). The list totals give empirical lower bounds for the two runs. |
| C2 | Part 2: adds the case of dependent islands, $\operatorname{Var}(\hat Z/Z)\le T(M_n-1)/N$. | Free, and the statement was silent on it. |
| C3 | Part 3: says explicitly that no independence between islands is used. | True, and it matters for the reader of "independent islands" in parts 2 and 4. |
| C4 | Part 4: "scored" and $\widehat{\mathrm{HPM}}$ are defined; the one-island exponent $N(T+L+5)$ is stated for dependent islands. | The statement used "scored" without a definition. |
| C5 | Remark 4.1: only $N$ varies; "almost surely" means on any coupling of the runs over $N$; the rate is in probability. The central limit theorem is now **proved**, with its covariance (Remark 4.1(e)), instead of cited as "not written out". | "Almost surely" is undefined without a joint probability space. The CLT costs one page with the tools already built. |
| C6 | Conventions: "every data set" reads "every valid data set" (§1.1); $T\ge1$; $p$ is the number of retained predictors. | Needed for $m>0$, $\pi_0>0$, $M_n<\infty$. |
| C7 | Restated Remark 4.2 with the occupancy estimate, the direction of the list bound and the implementation scope. The last sentence of the original remark (exponential growth of $M_n$ under the hypotheses of Theorem 2(b), equicorrelated example) is kept, now with its source and status: `DRAFT.md`, Remark 5.2; derived twice, not yet reviewed, not proved here. | The exact posterior mass in the overlap ratio is unknown. The example gives a reason for weak bounds that does not rest on a fitted posterior mass (departmental ruling CF-4a), but it lies outside this proof, so its status must be visible. |

The sharper variance bound (R1) applies to all three cases of part 2. The evidence-only tail (R2) and the bias bound (R3) are given separately.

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
- **(I3) Exact block sampling.** The production start and independence proposals use the same backward sampler. Its normalizer, probability tables and sampling loop agree with Lemma 0 under (I1), as checked in §1.6. With (I2), successive calls within one island draw independently from $\pi_0$; across islands they are independent only when the islands are.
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
| fixed final grid | `v3_run.R:77–82, 227` checks finite entries, length at least two, endpoints 0 and 1, and strict increase. In `cpp/v3_engine.h`, `:268–273` install this grid with `adaptive=false`, and `:306–308` read its successive entries, bypassing the pilot rule at `:309–314`. Hence $T\ge1$. |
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

*Why the coded island is Definition 1.* The code runs the operations of Definition 1 in the stated order (table above). Each operation computes its result from its input, which is a function of earlier results, and from the next unread variates; which operation comes next and how many variates it reads are determined by the values already read, the data and the calibration. So, for one island and its own stream, the index of the last variate read before an operation starts is a stopping time of that stream, and by Lemma 1(a),(b) the conditional law of the result given all earlier variates of that island's stream is the law obtained by feeding the operation iid uniforms. (Nothing is said here about conditioning on another island: with dependent streams, for instance two islands reading the same stream, an island's draws are functions of the other's.) Under (I1) and (I3) that law is the kernel of Definition 1: a categorical draw by inverse CDF has the stated probabilities; a comparison $u<a$ succeeds with probability $a$; Fisher–Yates yields a uniform order; the start routine yields $\pi_0$. The cache supplies exact scores under (I1) and the ledger tracks score events and the running best. Neither changes any transition, weight, evidence increment or Gibbs probability. The shared engine accumulates the current island's recorded Gibbs probabilities, resets the accumulator before measuring the next island and exports each island's own sum. Thus sharing the engine does not couple the island estimates under independent streams. Compare W1-N1 Lemma B (`Theory_work/Wave1/W1-N1/lemmas/L1_bridge.md`).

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
This bound is sharp among laws on $(0,M_n]$ with mean one. In the abstract one-stage example of check 2 the probability that an island estimate is at most $aZ$ can approach one when $N/M_n\to0$. For general grids the variance bound makes that probability small when $N\gg T(M_n-1)/(1-a)^2$. *Empirically (not part of the theorem; run records not inspected, O4):* in two stored runs the pooled estimate fell below the total exact weight of the stored models by a factor of at least 36 ($n=100$, $p=1{,}000$) and about 3 (the 1M engine, $p=10^6$). Check 7 derives these empirical comparisons.

**Remark 4.1 (many particles).** Fix the data, the grid, $L$ and $R$, and let $N\to\infty$.
- (a) *Rate.* $\lvert\hat Z/Z-1\rvert$ and $\max_j\lvert\widehat{\mathrm{PIP}}_j-\mathrm{PIP}_j\rvert$ are $O_P(N^{-1/2})$: for every $x>0$ and every $N$, the probability that either exceeds $x/\sqrt N$ is at most $2R(p+1)\exp\{-2x^2/(M_n^2(T+1))\}$.
- (b) *Almost sure convergence.* Let the runs for $N=1,2,\dots$ be defined on one probability space, in any way. Then $\hat Z/Z\to1$ and $\max_j\lvert\widehat{\mathrm{PIP}}_j-\mathrm{PIP}_j\rvert\to0$ almost surely.
- (c) *Best model.* On the same space, almost surely $\widehat{\mathrm{HPM}}=\mathrm{HPM}$ for all large $N$. (Part 4 only.)
- (d) *Median model.* If no $\mathrm{PIP}_j$ equals $1/2$, almost surely $\widehat{\mathrm{MPM}}=\mathrm{MPM}$ for all large $N$. (Part 3.)
- (e) *Central limit theorem.* For each island,
$$\sqrt N\Big(\frac{\hat Z_r}{Z}-1,\ \widehat{\mathrm{PIP}}_{r,1}-\mathrm{PIP}_1,\ \dots,\ \widehat{\mathrm{PIP}}_{r,p}-\mathrm{PIP}_p\Big)\ \Rightarrow\ \mathcal N_{p+1}(0,\Sigma),$$
possibly singular, with $\Sigma$ given in (3.12); for independent islands the pooled vector has limit $\mathcal N_{p+1}(0,\Sigma/R)$. For the inclusion coordinates the limit also follows from Chopin (2004, Theorem 1) by the reduction in §3.7.

**Refinements.**
- (R1) Put $V=(M_n-1)\{1-(1-1/N)^T\}$. Then $\operatorname{Var}(\hat Z_r/Z)\le V$, and $\operatorname{Var}(\hat Z/Z)\le V$ under arbitrary dependence or $\le V/R$ for independent islands. The island bound is sharp in the worst case over the class that the proof covers (check 3): for every $N$, $T$ and $M\ge1$, $V$ is the supremum of $\operatorname{Var}(\hat Z_r/Z)$ over finite targets with $M_n=M$, grids with $T$ steps and moves that are only assumed invariant.
- (R2) For the evidence alone, $T$ can replace $T+1$: for every $v>0$, $\mathbb P(\lvert\hat Z_r/Z-1\rvert\ge M_nv)\le2e^{-2Nv^2/T}$.
- (R3) The absolute bias of each primary inclusion estimate satisfies
  $$\big|\mathbb E\,\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j\big|
    \le\min\!\left\{\tfrac12\sqrt V,\ M_n\sqrt{\frac{(T+1)V}{N}}\right\}
    \le \frac{M_n\sqrt{T(T+1)(M_n-1)}}{N}.$$
  The same bias bound holds for the arithmetic island average.

**Remark 4.2 (numerical scale of the bounds).** $M_n$ is a maximum over all feasible models. The run alone generally supplies no value for it. To illustrate the arithmetic, take $N=2{,}500$, $R=16$, $p=10^6$, $T=60$ and $\alpha=0.05$. The first three settings are those of the million-column engine, whereas the source correspondence in §1.6 is for v3.1.1, which runs four islands (O2). In the ideal model at these settings, $\varepsilon=0.49737\ldots$. For independent islands part 2 gives the upper bound $\sqrt{60/40000}\sqrt{M_n-1}$ on the pooled relative standard deviation. The one-stage variance bound is $(M_n-1)/N$ per island, so these inequalities alone establish no improvement from tempering. Between-island spread measures variation within a run and can miss a shared error.

For the shuffled SNR 3 data, the measured $\log\pi_0(S_0)$ is $-23.038$. The fit estimated the posterior mass by occupancy, $\widehat\Pi_{\rm occ}(S_0\mid D_n)=e^{-1.385}$ to printed precision. The deterministic list calculation gives an **upper** bound of about $e^{-1.093}$ on the exact posterior mass. The plug-in ratio is $e^{-1.385+23.038}\approx2.53\times10^9$. The theorem gives $M_n\ge\pi(S_0)/\pi_0(S_0)$ with the exact numerator: if $\pi(S_0)$ is at least the occupancy value, this inequality would put $M_n$ at least at the plug-in scale. Substituting $M_n=2.53\times10^9$ gives a pooled standard-deviation bound of about $1.95\times10^3$ and a simultaneous error bound of about $1.26\times10^9$, exceeding the full PIP range. Larger $M_n$ makes both bounds looser. These figures describe a conditional evaluation of the upper bounds.

Part 4's first independent-island bound uses only the start mass. At $L=9$ (the v3.1.1 budget $\max(4,\lceil\log_2(n+1)\rceil)$ for $n=500$, `v3_preprocess.R:24`, used here for illustration; the value hardly depends on $L$: it is about $0.99974$ at $L=0$), the value of $(1-\pi_0(S_0))^{40000(60+9+5)}$ is about $0.99971$ without any occupancy assumption. This is an upper bound on missing $S_0$ for the ideal island law at these settings. The measured start mass on the same data in original column order was about $0.37$. The corresponding plug-in ratios are larger on the other three shuffled runs in the Engineering table. Reordering can change the partition and $\pi_0$ even though relabeling preserves the exact posterior. [Engineering report, §1](../../inputs/START_MASS_2026-12-01.md)

A large $M_n$ does not require a fitted posterior mass to be believed. In the equicorrelated example of Remark 5.2 of the departmental draft (`DRAFT.md`: $p=n$ jointly Gaussian predictors with a common correlation and one true predictor; **derived twice, not yet reviewed, not proved here**), every hypothesis of Theorem 2(b) holds and, with probability tending to one, $M_n\ge e^{cn}/\{2(p-1)\}$ for a constant $c>0$. So under the hypotheses of Theorem 2(b) themselves $M_n$ can grow exponentially in $n$. This sentence is carried over from `THM4.md` with the status it has there; nothing in Theorem 4 or its proof depends on it.

## 3. Proof

Throughout, one island is fixed; $M:=M_n$, $c:=1/M$. For a probability $\mu$ and a function $g$, $\mu(g)=\sum\mu(x)g(x)$; for a kernel $K$, $Kg(x)=\sum_yK(x,y)g(y)$ and $\mu K(y)=\sum_x\mu(x)K(x,y)$.

### 3.1 Structure of the island

Let $\mathcal F_{-1}$ be trivial and, for $0\le t\le T$, let $\mathcal F_t$ be generated by the results of all operations up to the end of the stage-$t$ rounds ($t<T$), and of all operations of the island ($t=T$). Let $K_t:=K_{\xi_t}$ for $t<T$.

**Lemma 2 (structure).**
- (P1) $X_0^1,\dots,X_0^N$ are iid $\pi_0$.
- (P2) For $1\le t\le T$, given $\mathcal F_{t-1}$ the variables $X_t^1,\dots,X_t^N$ are iid with law
$$\Phi_t:=\sum_{k=1}^N\frac{G_t(X_{t-1}^k)}{\sum_lG_t(X_{t-1}^l)}\,\mathsf K_t(X_{t-1}^k,\cdot),\qquad \mathsf K_t:=K_t\ (t<T),\quad \mathsf K_T:=\mathbf K_T .$$
- (P3) The $D=N(T+L+5)$ draws from $\pi_0$ of the island are iid $\pi_0$.

*Proof.* By Definition 1 the joint law of the results is the product, in execution order, of the kernels of the operations. (P1) is immediate.

(P2), $t<T$. The stage-$t$ operations are $A_t^1,\dots,A_t^N$ and then the rounds $\rho_t^1,\dots,\rho_t^N$; the round of slot $i$ has input $X_{t-1}^{A_t^i}$ only. With $w_k=G_t(X_{t-1}^k)/\sum_lG_t(X_{t-1}^l)$, their joint conditional law given $\mathcal F_{t-1}$ is
$$\prod_iw_{a_i}\cdot\prod_i\mathbf R_{\xi_t}(X_{t-1}^{a_i},\rho_i)=\prod_i\big[w_{a_i}\mathbf R_{\xi_t}(X_{t-1}^{a_i},\rho_i)\big],$$
a product over $i$ of one fixed ($\mathcal F_{t-1}$-measurable) law. So the pairs $(A_t^i,\rho_t^i)$ are conditionally iid, and $X_t^i$, the end state of $\rho_t^i$, has conditional law $\sum_kw_kK_t(X_{t-1}^k,\cdot)$.

(P2), $t=T$. The operations after $\mathcal F_{T-1}$ are $A_T^{1:N}$, then for $s=0,\dots,L+4$ the rounds $\rho_{T+s}^{1},\dots,\rho_{T+s}^{N}$. The round $\rho_{T+s}^i$ has as input the end state of $\rho_{T+s-1}^i$ (for $s=0$: $X_{T-1}^{A_T^i}$), which belongs to slot $i$ only. The joint conditional law is therefore $\prod_i\big[w_{a_i}\prod_{s=0}^{L+4}\mathbf R_1(\text{end}(\rho^i_{T+s-1}),\rho^i_{T+s})\big]$, again a product over $i$: the terminal records are conditionally iid with law $\sum_kw_k\mathbf K_T(X_{T-1}^k,\cdot)$. The interleaving of the particles in the execution order is irrelevant.

(P3). Order the $D$ draws by execution. Each is a start draw or the proposal of one round. Under $\mathbf R_\varphi(x,\cdot)$ the proposal has law $\pi_0$ for every $x$ and $\varphi$: given the order and the path up to the independence step it is a fresh $\pi_0$ draw. All earlier draws belong to earlier operations. So the $k$-th draw has law $\pi_0$ given the first $k-1$, and by induction $\mathbb P(\text{draws}=(s_1,\dots,s_D))=\prod_k\pi_0(s_k)$. $\square$

(P2) is where two engine properties enter: resampling is multinomial at every stage (iid ancestors), and each particle moves with its own fresh variates. With another resampling scheme the $N$ terms of a stage would not be conditionally independent, and §3.4–3.5 would not apply as written.

**Lemma 3 (the moves are reversible).** For every $\varphi\in[0,1]$, each elementary step is a Markov kernel on $\Omega$ that is reversible with respect to $q_\varphi$, hence leaves it invariant. Consequently $q_\varphi K_\varphi=q_\varphi$.

*Proof.* Write $\gamma=\gamma_\varphi$; $\gamma>0$ on $\Omega$.
*Gibbs $j$.* The kernel only connects $S^+$ and $S^-$. If $S^+\in\Omega$: $\gamma(S^+)\cdot\frac{\gamma(S^-)}{\gamma(S^+)+\gamma(S^-)}=\gamma(S^-)\cdot\frac{\gamma(S^+)}{\gamma(S^+)+\gamma(S^-)}$. If $S^+\notin\Omega$ the step stays at $S^-=S$.
*Metropolis–Hastings steps.* A step that proposes $S'\ne S$ with probability $\kappa(S,S')$ and accepts with probability $1\wedge\frac{\gamma(S')\kappa(S',S)}{\gamma(S)\kappa(S,S')}$ satisfies $\gamma(S)\kappa(S,S')\big[1\wedge\tfrac{\gamma(S')\kappa(S',S)}{\gamma(S)\kappa(S,S')}\big]=\gamma(S)\kappa(S,S')\wedge\gamma(S')\kappa(S',S)$, which is symmetric. It remains to identify $\kappa$ and the ratio. In both swaps $S'$ has the size of $S$, so $S'\in\Omega$, and the pair $(j,l)$ is determined by $(S,S')$: $j=S\setminus S'$, $l=S'\setminus S$.
- Uniform swap: $\kappa(S,S')=\frac1{k(p-k)}=\kappa(S',S)$, $k=\lvert S\rvert$. The ratio is $\gamma(S')/\gamma(S)$.
- Neighbour swap: $\kappa(S,S')=\frac1k\cdot\frac1{\lvert N(j)\setminus S\rvert}$ with $l\in N(j)\setminus S$. The reverse move from $S'$ picks $l$ (probability $1/k$) and then $j\in N(l)\setminus S'$; $j\in N(l)$ by symmetry of the graph and $j\notin S'$, so $\kappa(S',S)=\frac1k\cdot\frac1{\lvert N(l)\setminus S'\rvert}>0$. The ratio is $\frac{\gamma(S')}{\gamma(S)}\cdot\frac{\lvert N(j)\setminus S\rvert}{\lvert N(l)\setminus S'\rvert}$, as in §1.2.
- Independence: $\kappa(S,S')=\pi_0(S')$ and $\frac{\gamma(S')\pi_0(S)}{\gamma(S)\pi_0(S')}=e^{\varphi[d(S')-d(S)]}$.

Finally $K_\varphi=\frac1{m_\ast!}\sum_\sigma K_{\sigma(1)}\cdots K_{\sigma(m_\ast)}$ is a mixture of products of $q_\varphi$-invariant kernels. $\square$

**Lemma 4 (stationary rounds, and the recording).** Let $x_0\sim\pi$ and run a chain of $L+5$ rounds at $\varphi=1$ from $x_0$; call $\bar\pi:=\pi\mathbf K_T$ the law of its record on $\mathfrak P$. Then:
- (a) for every round, every label $\ell$ and the position $\kappa=\sigma^{-1}(\ell)-1$ of that round, the state $x_\kappa$ entering step $\ell$ has law $\pi$;
- (b) $\pi\big(o_j(\cdot,1)\big)=\mathrm{PIP}_j$ for every $j$;
- (c) $\bar\pi(h_j)=\mathrm{PIP}_j$ for every $j$.

*Proof.* (a) Consider the first round. Its order $\sigma$ is drawn uniformly whatever $x_0$ is, so $\sigma$ and $x_0$ are independent. Given $\sigma$, $x_0\sim\pi$ and $x_1,\dots,x_{m_\ast}$ is a Markov chain with the kernels of steps $\sigma(1),\dots,\sigma(m_\ast)$, each $\pi$-invariant at $\varphi=1$ (Lemma 3). So given $\sigma$ every $x_k$ has law $\pi$, in particular $x_{\kappa(\sigma)}$, where $\kappa(\sigma)$ is a function of $\sigma$ alone; averaging over $\sigma$ gives law $\pi$. The end state $x_{m_\ast}$ also has law $\pi$, and the order of the next round is drawn independently of everything before. Induction over the rounds gives (a).
(b) Group $\Omega$ by the pairs $\{S^+,S^-\}$ that differ in $j$ only. If $S^+\in\Omega$, both states have $o_j=\pi(S^+)/(\pi(S^+)+\pi(S^-))$, and the pair contributes $\pi(S^+)$. If $S^+\notin\Omega$, then $o_j(S^-)=0$ and the pair contributes $0$. Every $S\ni j$ in $\Omega$ is the $S^+$ of exactly one pair of the first kind. So $\pi(o_j)=\sum_{S\ni j}\pi(S)=\mathrm{PIP}_j$.
(c) By (a), each $y_{u,j}$ has law $\pi$ under $\bar\pi$; by (b), $\bar\pi(h_j)=\frac14\sum_u\pi(o_j)=\mathrm{PIP}_j$. $\square$

Lemma 4 is where three engine properties enter: each elementary step at $\xi=1$ preserves the posterior (not only the whole round); the order is drawn without looking at the state; the recording is made before the Gibbs draw.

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

### 3.3 Part 1

Take $s=T$. With $g=1$: $z_T\eta_T(1)=z_T$, and Lemma 6(a),(c) with Lemma 5 give $\mathbb E\,z_T=\Gamma_T(1)=c$; by (3.1), $\mathbb E\hat Z_r=Z$. With $g=h_j$: $z_T\eta_T(h_j)=z_T\widehat{\mathrm{PIP}}_{r,j}$ and $\mathbb E[z_T\widehat{\mathrm{PIP}}_{r,j}]=\Gamma_T(h_j)=c\,\mathrm{PIP}_j$; multiply by $Z/c$. Linearity gives $\mathbb E\hat Z=Z$ with no assumption on the dependence between islands. Since $\hat Z>0$, $Z=\mathbb E\hat Z\ge20Z\,\mathbb P(\hat Z>20Z)$, that is $\mathbb P(\hat Z/20>Z)\le0.05$. $\square$

The weighted identity gives $\mathbb E\,\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j=-\operatorname{Cov}(\hat Z_r,\widehat{\mathrm{PIP}}_{r,j})/Z$. Refinement (R3) bounds this bias by order $1/N$ for fixed data and grid.

### 3.4 Part 2

Take $s=T$, $g=1$, and write $W:=\hat Z_r/Z=z_T/c$. By (3.2), $0\le H_t\le1$. Since $H_T=1$, $U_T=z_T(\eta_T(1)-\Phi_T(1))=0$. By Lemma 6(a),(c),
$$\operatorname{Var}(z_T)=\sum_{t=0}^{T-1}\mathbb E\,U_t^2 .$$
For $t\le T-1$, using $0<z_t\le1$ and $0\le H_t\le1$ (so $z_t^2\le z_t$, $H_t^2\le H_t$) in Lemma 6(c),
$$N\,\mathbb E[U_t^2\mid\mathcal F_{t-1}]=z_t^2\Phi_t(H_t^2)-m_t^2\le z_t\Phi_t(H_t)-m_t^2=m_t-m_t^2 .$$
Put $A_t=\sum_{r<t}\mathbb E\,U_r^2$, where $A_0=0$. By Lemma 6(c),(d), $m_t=c+\sum_{r<t}U_r$, so orthogonality and centering give $\mathbb E m_t^2=c^2+A_t$. Taking expectations in the preceding display gives
$$N\,\mathbb E\,U_t^2\le c(1-c)-A_t,\qquad A_{t+1}\le(1-1/N)A_t+c(1-c)/N .\tag{3.3}$$
Induction gives $A_t\le c(1-c)\{1-(1-1/N)^t\}$ (at $t=0$ the zeroth power is one). Since $\operatorname{Var}(z_T)=A_T$, division by $c^2$ yields (R1) and part 2,
$$\operatorname{Var}(W)\le (M-1)\{1-(1-1/N)^T\}
 \le (M-1)\min\{1,T/N\}\le T(M-1)/N.$$
The brace is at most one and equals $N^{-1}\sum_{t=0}^{T-1}(1-1/N)^t\le T/N$.
*Pooled.* $\hat Z/Z$ is the average of $R$ variables with this variance bound. By the Cauchy–Schwarz inequality the standard deviation of an average is at most the largest standard deviation, which gives the bound without $R$. If the islands are independent (pairwise uncorrelated suffices) the variances add and the bound is divided by $R$. $\square$

For later use, (3.1) also gives $0<W\le M$ and hence $0<\hat Z/Z\le M$ on every run.


### 3.5 Part 3

**Lemma 7 (Hoeffding's lemma).** If $Y\in[l,u]$ a.s. then $\mathbb E\,e^{\lambda(Y-\mathbb EY)}\le e^{\lambda^2(u-l)^2/8}$ for all real $\lambda$.

*Proof* (Hoeffding 1963; Boucheron, Lugosi and Massart 2013, Lemma 2.2). Let $\psi(\lambda)=\log\mathbb E\,e^{\lambda(Y-\mathbb EY)}$. Then $\psi(0)=\psi'(0)=0$ and $\psi''(\lambda)$ is the variance of $Y$ under the law with density proportional to $e^{\lambda Y}$, a law on $[l,u]$; such a variance is at most $\mathbb E_\lambda[(Y-\tfrac{l+u}2)^2]\le(u-l)^2/4$. Here $\mathbb E_\lambda$ denotes the tilted expectation. Taylor's formula gives $\psi(\lambda)\le\lambda^2(u-l)^2/8$. $\square$

**Lemma 8 (tail).** Let $f:\mathfrak P\to[l,u]$ with $l\le0\le u$ and $u-l\le1$. Then for every $v>0$,
$$\mathbb P\big(z_T\eta_T(f)-\Gamma_T(f)\ge v\big)\le e^{-2Nv^2/(T+1)},\qquad \mathbb P\big(z_T\eta_T(f)-\Gamma_T(f)\le-v\big)\le e^{-2Nv^2/(T+1)} .$$
If moreover $U_T=0$ (as for $f=1$), $T+1$ can be replaced by $T$.

*Proof.* Take $s=T$, $g=f$. By (3.2), every $H_t$ takes values in $[l,u]$. Fix $\lambda>0$. By Lemma 6(b), given $\mathcal F_{t-1}$ the variable $\lambda U_t$ is a sum of $N$ independent centred terms, each equal to $\lambda z_t/N$ times a variable in an interval of length at most one. Lemma 7 and $z_t\le1$ give
$$\mathbb E\big[e^{\lambda U_t}\mid\mathcal F_{t-1}\big]\le\exp\Big\{N\cdot\frac{\lambda^2z_t^2}{8N^2}\Big\}\le e^{\lambda^2/(8N)} .$$
Since $U_0,\dots,U_{t-1}$ are $\mathcal F_{t-1}$-measurable, $\mathbb E\,e^{\lambda\sum_{r\le t}U_r}=\mathbb E\big[e^{\lambda\sum_{r<t}U_r}\,\mathbb E[e^{\lambda U_t}\mid\mathcal F_{t-1}]\big]\le e^{\lambda^2/(8N)}\,\mathbb E\,e^{\lambda\sum_{r<t}U_r}$, and by induction $\mathbb E\,e^{\lambda\sum_{t=0}^TU_t}\le e^{(T+1)\lambda^2/(8N)}$. By Lemma 6(a) and Markov's inequality,
$$\mathbb P\big(z_T\eta_T(f)-\Gamma_T(f)\ge v\big)\le\exp\Big\{-\lambda v+\frac{(T+1)\lambda^2}{8N}\Big\}=e^{-2Nv^2/(T+1)}\quad\text{at }\lambda=\frac{4Nv}{T+1}.$$
The lower tail is the upper tail of $-f$, which takes values in $[-u,-l]$ and has $H_t^{-f}=-H_t^f$. If $U_T=0$ there are $T$ factors. $\square$

The constant uses the *length* (at most one) of the interval that contains the $N$ terms of a stage; bounding the terms by $\pm1$ would lose a factor 4 in the exponent.

**Proof of part 3.** Fix an island and put $\beta:=e^{-2N\varepsilon^2/(T+1)}=\alpha/\{2R(p+1)\}$.

*Evidence.* $f=1$ takes values in $[0,1]$ and $\Gamma_T(1)=c$. By Lemma 8, $\mathbb P(z_T-c\ge\varepsilon)\le\beta$ and $\mathbb P(z_T-c\le-\varepsilon)\le\beta$. Off these two events, $\lvert\hat Z_r/Z-1\rvert=\lvert z_T-c\rvert/c<M\varepsilon$ by (3.1).

*Inclusion probability $j$, upper error.* Let $s:=M\varepsilon=\varepsilon/c$ and $a:=\mathrm{PIP}_j+s$. If $a\ge1$ the event $\{\widehat{\mathrm{PIP}}_{r,j}>a\}$ is empty, because $h_j\le1$. If $a<1$, then $a\in(0,1)$ and $f:=h_j-a$ takes values in $[-a,1-a]$, an interval of length one that contains zero; by Lemma 5, $\Gamma_T(f)=c(\mathrm{PIP}_j-a)=-cs=-\varepsilon$. Since $z_T>0$,
$$\{\widehat{\mathrm{PIP}}_{r,j}>a\}=\{\eta_T(f)>0\}=\{z_T\eta_T(f)>0\}\subseteq\{z_T\eta_T(f)-\Gamma_T(f)\ge\varepsilon\},$$
which has probability at most $\beta$ by Lemma 8. No division by the random $z_T$ occurs.

*Lower error.* Let $a:=\mathrm{PIP}_j-s$. If $a\le0$ the event $\{\widehat{\mathrm{PIP}}_{r,j}<a\}$ is empty. Otherwise $a\in(0,1)$, $f:=h_j-a\in[-a,1-a]$, $\Gamma_T(f)=cs=\varepsilon$, and $\{\widehat{\mathrm{PIP}}_{r,j}<a\}=\{z_T\eta_T(f)<0\}\subseteq\{z_T\eta_T(f)-\Gamma_T(f)\le-\varepsilon\}$, of probability at most $\beta$.

*Union.* For one island there are $2+2p$ events, each of probability at most $\beta$; over $R$ islands, $2R(p+1)\beta=\alpha$. The union bound needs no independence. Off the union, both displayed bounds hold for every $r$ and $j$.

*Pooled quantities and the median model.* $\hat Z/Z-1$ and $\widehat{\mathrm{PIP}}_j-\mathrm{PIP}_j$ are averages over $r$ of quantities bounded by $M\varepsilon$ in absolute value. If $M\varepsilon<\min_j\lvert\mathrm{PIP}_j-1/2\rvert$, then for every $j$ the numbers $\widehat{\mathrm{PIP}}_j$ and $\mathrm{PIP}_j$ lie strictly on the same side of $1/2$, so $\widehat{\mathrm{MPM}}=\mathrm{MPM}$. $\square$

*Refinement (R2)* is Lemma 8 with $U_T=0$ and (3.1).

*Refinement (R3).* Write $P=\widehat{\mathrm{PIP}}_{r,j}$, $\delta=P-\mathrm{PIP}_j$, $W=\hat Z_r/Z$. The signed tests in the proof apply at every $u>0$ and give $\mathbb P(|\delta|>u)\le2\exp\{-2Nu^2/[M^2(T+1)]\}$, before any union over coordinates. Integrating gives
$$
 \mathbb E\delta^2=\int_0^\infty 2u\,\mathbb P(|\delta|>u)\,du
 \le\int_0^\infty4u e^{-2Nu^2/[M^2(T+1)]}\,du
 =\frac{M^2(T+1)}{N}.
$$
Part 1 gives $\mathbb E(W\delta)=0$. Therefore $|\mathbb E\delta|=|\mathbb E[(1-W)\delta]|\le\sqrt{\operatorname{Var}(W)\mathbb E\delta^2}\le M\sqrt{(T+1)V/N}$. Also $|\mathbb E\delta|=|\operatorname{Cov}(W,P)|\le\tfrac12\sqrt V$, since $\operatorname{Var}(P)\le\mathbb E(P-\tfrac12)^2\le1/4$. Taking the minimum proves (R3). The explicit $1/N$ bound follows from $V\le T(M-1)/N$, and linearity gives the pooled bias bound.

### 3.6 Part 4

Let $S\in\Omega$. By §1.4, every draw from $\pi_0$ of every island is scored. So $\{S\notin\mathcal S\}\subseteq\{\text{no draw of island }r\text{ equals }S\}$ for each $r$, and by Lemma 2 (P3) the latter has probability exactly $\{1-\pi_0(S)\}^{N(T+L+5)}$. If the islands are independent, the events $\{\text{no draw of island }r\text{ equals }S\}$, $r\le R$, are independent and
$$\mathbb P(S\notin\mathcal S)\le\prod_{r=1}^R\{1-\pi_0(S)\}^{N(T+L+5)}=\{1-\pi_0(S)\}^{RN(T+L+5)}.$$
Next, $(1-x)^D\le e^{-Dx}$ for $x\in[0,1]$, and $\pi_0(S)\ge\Pi(S\mid D_n)/M_n$ by the definition of $M_n$; this gives the exponential bound.

*Best model.* $\widehat{\mathrm{HPM}}$ is the $\succ$-largest element of $\mathcal S\subseteq\Omega$ and $\mathrm{HPM}$ the $\succ$-largest element of $\Omega$. If $\mathrm{HPM}\in\mathcal S$ then $\mathrm{HPM}\succeq S'$ for every $S'\in\mathcal S$, so $\widehat{\mathrm{HPM}}=\mathrm{HPM}$. Hence $\{\widehat{\mathrm{HPM}}\ne\mathrm{HPM}\}\subseteq\{\mathrm{HPM}\notin\mathcal S\}$. $\square$

The bound is an equality for the mechanism "drawn from $\pi_0$" and conservative for "scored", since other mechanisms also score models. The same argument is W3-SAMP Theorem D (`Theory_work/Wave3/W3-SAMP/lemmas/D_theorem.md` §§1–3).

### 3.7 Remark 4.1

Fix the data, the grid, $L$ and $R$.

Let $A_N$ be the largest, over the islands, of $\lvert\hat Z_r/Z-1\rvert$ and of all $\lvert\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j\rvert$. The union bound in the proof of part 3, with $M\varepsilon$ replaced by any $\delta>0$ (each of the $2R(p+1)$ tails is then at most $e^{-2N\delta^2/\{M^2(T+1)\}}$), gives for every $N$
$$\mathbb P(A_N>\delta)\le2R(p+1)\,e^{-2N\delta^2/\{M^2(T+1)\}} ,\tag{3.4}$$
and the pooled errors $\lvert\hat Z/Z-1\rvert$, $\max_j\lvert\widehat{\mathrm{PIP}}_j-\mathrm{PIP}_j\rvert$ are at most $A_N$.

**(a)** Put $\delta=x/\sqrt N$ in (3.4): $\mathbb P(\sqrt N A_N>x)\le2R(p+1)e^{-2x^2/\{M^2(T+1)\}}$, which does not depend on $N$ and tends to zero as $x\to\infty$. So $\sqrt NA_N$ is bounded in probability.

**(b)** Fix $\delta>0$. The right side of (3.4) is summable in $N$. The left side depends only on the law of the run with $N$ particles, so on any common probability space the Borel–Cantelli lemma gives: almost surely the event in (3.4) occurs for finitely many $N$. Apply this to $\delta=1/k$, $k=1,2,\dots$.

**(c)** By part 4 (one-island form, no independence needed), $\mathbb P(\widehat{\mathrm{HPM}}\ne\mathrm{HPM})\le\{1-\pi_0(\mathrm{HPM})\}^{N(T+L+5)}$, summable in $N$ because $\pi_0(\mathrm{HPM})>0$. Borel–Cantelli.

**(d)** Let $\delta_0:=\min_j\lvert\mathrm{PIP}_j-1/2\rvert>0$. By the last step of part 3, $\{\widehat{\mathrm{MPM}}\ne\mathrm{MPM}\}\subseteq\{\max_j\lvert\widehat{\mathrm{PIP}}_j-\mathrm{PIP}_j\rvert\ge\delta_0\}$, whose probability is at most the right side of (3.4) with $\delta=\delta_0/2$. Borel–Cantelli. If some $\mathrm{PIP}_j=1/2$ the claim can fail: by (e), for one island (or independent islands) and $\Sigma_{jj}>0$, $\mathbb P(\widehat{\mathrm{PIP}}_j>1/2)\to1/2$, so $\mathbb P(\widehat{\mathrm{MPM}}=\mathrm{MPM})$ does not tend to one.

**(e) Central limit theorem.** For terminal functions $f,g:\mathfrak P\to\mathbb R$ let $H_t^f$ be the backward functions of $f$ (horizon $T$) and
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
the last term by Step 2 and bounded convergence. By induction on $t$, $\mathbb E\,e^{i\theta S_T}\to\exp\{-\tfrac{\theta^2}2\sum_{t=0}^Tv_t\}$ for every real $\theta$.

*Step 5 (vector and normalisation).* For $a\in\mathbb R^{p+1}$ let $f_a:=\sum_ka_kf_k$. By Lemma 5, $\Gamma_T(f_a)=a_0c$, so by Lemma 6(a)
$$\sqrt N\sum_{t=0}^TU_t(f_a)=a\cdot V_N,\qquad V_N:=\sqrt N\big(z_T-c,\ z_T(\widehat{\mathrm{PIP}}_{r,1}-\mathrm{PIP}_1),\dots,z_T(\widehat{\mathrm{PIP}}_{r,p}-\mathrm{PIP}_p)\big).$$
$H_t^{f_a}=\sum_ka_kH_t^{f_k}$ is linear in $a$, so $\sum_tv_t(f_a)=c^2\,a^\top\Sigma a$. Step 4 at $\theta=1$ gives $\mathbb E\,e^{ia\cdot V_N}\to e^{-c^2a^\top\Sigma a/2}$ for every $a$; by Lévy's continuity theorem in $\mathbb R^{p+1}$ (van der Vaart 1998, Theorem 2.13), $V_N\Rightarrow\mathcal N(0,c^2\Sigma)$. Finally $\hat Z_r/Z-1=(z_T-c)/c$ and $\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j=z_T(\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j)/z_T$ with $z_T\to c>0$ in probability, so Slutsky's lemma (van der Vaart 1998, Lemma 2.8) gives the limit $\mathcal N(0,\Sigma)$.

*Pooled.* For $R$ independent islands the pooled vector is the average of $R$ independent copies $W_N^{(r)}$ of the island vector, so its characteristic function at $a$ is $\prod_r\mathbb E\,e^{i(a/R)\cdot W_N^{(r)}}\to\{e^{-a^\top\Sigma a/(2R^2)}\}^R=e^{-a^\top(\Sigma/R)a/2}$; Lévy's theorem again. $\square$

*Cross-check against Chopin (2004), Theorem 1 and equations (9)–(10).* The paper uses mutation, correction and selection (IMS reprint, pp. 4–5). Use counting measure on each finite state or path space and index the paper's algorithm by $s=0,\ldots,T$.
- $s=0$: draw iid from $q_0=\pi_0$; correct towards $q_1$ with weights proportional to $\bar G_1$; select multinomially.
- $1\le s<T$: mutate with $K_s$. Under the exact target the mutated law is $q_sK_s=q_s$, so the correction towards $q_{s+1}$ has weight proportional to $\bar G_{s+1}$; select multinomially. These are exactly the engine's moves and resamplings.
- $s=T$: mutate with the path kernel $\mathbf K_T$. Mutated law and target are both $\bar\pi$, so the correction weight is one, and the *weighted* estimate of $h=(h_1,\dots,h_p)$ at this step is exactly $(\widehat{\mathrm{PIP}}_{r,j})_j$, before any further selection.

All the normalized weights are bounded on their proposal supports, so the unit function and bounded marks satisfy the recursive integrability condition (6). The first, weighted-estimator limit of Theorem 1 (reprint pp. 7–8) applies to the terminal mark, with centering $\bar\pi(h)=(\mathrm{PIP}_j)_j$ by Lemma 4.

To compare covariances, take any real linear combination $f$ of the centered marks $h_j-\mathrm{PIP}_j$. Since $\Gamma_t(H_t^f)=\Gamma_T(f)=0$ and $\zeta_t>0$, $\mu_t(H_t^f)=0$ at every stage. Let $w_t=q_t/q_{t-1}=(\zeta_{t-1}/\zeta_t)\bar G_t$ on models for $1\le t\le T$, and $\widetilde H_t=M\zeta_t H_t^f$. Then $\widetilde H_T=f$ and $\widetilde H_{t-1}=w_t\mathsf K_t\widetilde H_t$. Formula (3.12) becomes
$$
 \mathcal V(f,f)=\bar\pi(f^2)+
 \sum_{s=0}^{T-1}q_s\!\left(\{w_{s+1}\mathsf K_{s+1}\widetilde H_{s+1}\}^2\right).
$$
Chopin's $\tilde\pi_s$ (the law of the mutated particles at index $s$) is our $\mu_s$, the normalized correction is $\upsilon_s=w_{s+1}$ for $s<T$ and $\upsilon_T=1$. Equation (10) is $\mathcal E_s g=\mathsf K_s(\upsilon_s g)$ for $s\ge1$. Set $D_s=\upsilon_s\mathcal E_{s+1}\cdots\mathcal E_T f$ with the empty composition equal to the identity. Then $D_T=f$ and $D_s=w_{s+1}\mathsf K_{s+1}D_{s+1}$ for $s<T$, hence $D_s=\widetilde H_s$. For this centered scalar test, equation (9) is precisely $\sum_{s=0}^T\mu_s(D_s^2)$, which equals the last display term by term. Applying this identity to $f_j$, $f_k$ and $f_j+f_k$ identifies every entry of the inclusion block by polarization. The terminal path contributes $\bar\pi(f^2)$ because the estimator is read before selection. The evidence coordinate follows from the direct proof above. [Chopin (2004), equations (9)–(10), reprint p. 9](https://arxiv.org/pdf/math/0508594)

*Consistency with part 2.* $\Sigma_{00}=M^2\sum_{t<T}\zeta_t^2\operatorname{Var}_{q_t}(H_t^1)$, and $\zeta_t^2\operatorname{Var}_{q_t}(H_t^1)\le\zeta_t\Gamma_t(H_t^1)-c^2\le c-c^2$, so $\Sigma_{00}\le T(M-1)$. For $T=1$, $\Sigma_{00}=\operatorname{Var}_{\pi_0}(\Pi(\cdot\mid D_n)/\pi_0)$, the importance-sampling value.

### 3.8 The time-guarded ideal run and random calibration

Work on a space carrying the final uniform streams of (I2) and whatever drives the clock. Keep (I1)–(I4) in both experiments. Let $\mathcal O$ be the event that the guarded final call returns `status == "completed"` (`v3_core.cpp:413, 509`). The elapsed-time guard compares elapsed time plus the measured operation time with the allocation (`v3_runtime.h:18–27`). It checks after each bridge stage (`v3_engine.h:335–338`, propagated as `resource_limit` by `v3_core.cpp:451`), after the final local search (`v3_core.cpp:459`), and after the search from the start mode, LS0, when enabled (line 480). Either search checkpoint can withdraw delivery after every island has finished. The fourth coded stop route, `NumericalFailure` from the scorer (`v3_score.h:226–237`, caught at `v3_core.cpp:483–484`), is impossible under (I1) by §1.1. Memory preflight occurs before the final streams are read (`v3_fit.R:115–117, 144–150, 161–162`). On a noncompleted return, `v3_assemble_final` withdraws the primary estimates and marks the ledger HPM as incomplete (`v3_run.R:108–114, 141–149`). A partial archive provides no completed estimate.

Use the same uniforms, setup, inherited models and searches for the uninterrupted run. The three checkpoints inspect timing and decide only whether to stop. The checks themselves change no particle, weight, increment, recording or scored model. Thus on $\mathcal O$ the two trajectories and delivered outputs agree pathwise. For each error event $E$ of the theorem, $\mathcal O\cap E^{\rm guarded}\subseteq E^{\rm uninterrupted}$, so every probability upper bound transfers to the joint event of completion and error. The clock may depend on the trajectory.

Interpret a delivered quantity times $\mathbf1_{\mathcal O}$ as zero off $\mathcal O$. On $\mathcal O$ use its uninterrupted representative. Positivity and part 1 give
$$
 \mathbb E[\hat Z_r\mathbf1_{\mathcal O}]\le Z,\qquad
 \mathbb E[\hat Z\mathbf1_{\mathcal O}]\le Z,\qquad
 \mathbb E[\hat Z_r\widehat{\mathrm{PIP}}_{r,j}\mathbf1_{\mathcal O}]\le Z\,\mathrm{PIP}_j .
$$
The squared error is nonnegative, so restriction to $\mathcal O$ also gives
$$
 \mathbb E[(\hat Z_r/Z-1)^2\mathbf1_{\mathcal O}]\le
 \mathbb E_{\rm uninterrupted}[(\hat Z_r/Z-1)^2]
 =\operatorname{Var}_{\rm uninterrupted}(\hat Z_r/Z)\le V .
$$
The pooled version has upper bound $V$ or $V/R$ with independent island streams. The equality in the display uses unbiasedness *before* restriction. Neither these moments nor the event bounds condition on completion or on a final diagnostic. They compare two ideal runs. Finite-precision implementation error falls outside this coupling (O5).

*Random calibration.* If the calibration $\mathcal C$ is random, takes values in a countable or Polish space, and is independent of the final streams, then each bound of Theorem 4, written as $\mathbb E\,g(c,U)\le b(c)$ for fixed $c$, gives $\mathbb E[g(\mathcal C,U)\mid\mathcal C]\le b(\mathcal C)$ by Lemma 1(b). In v3.1.1 the blocks depend on the data only, so $M_n$ does not depend on $\mathcal C$, while $T$, $N$, $L$ do; if the blocks depended on $\mathcal C$, $M_n$ would be a function of $\mathcal C$ and the conditional bounds would hold unchanged.

## 4. Checks

1. **$M_n=1$.** Then $d$ is constant, every weight is constant, $\hat Z_r=Z$ surely; part 2 gives variance $0$. Consistent.
2. **One stage and the lower evidence tail.** At $T=1$ the relative island evidence averages $N$ iid weights $w(X)$, where $X\sim\pi_0$ and $w=\pi/\pi_0$. Their second moment is $\pi(w)$, so the variance of the average is $(\pi(w)-1)/N$. Consider abstract weights $a,M$ with $0<a<1<M$ and mean one. The probability of $a$ is $q=(M-1)/(M-a)$. Their variance is $(M-1)(1-a)$, approaching $M-1$ as $a\downarrow0$. This establishes worst-case sharpness of (R1) for $T=1$ among these laws.

   For either normalized evidence output $W$, the pointwise bound $W\le a\mathbf1_{\{W\le a\}}+M\mathbf1_{\{W>a\}}$ and $\mathbb EW=1$ prove Remark 4.0. The two-point law attains equality, and is realized by the abstract $N=T=1$ importance sampler. At $M=1$ the only mean-one law is the point mass at one and the bound is exactly zero. For arbitrary $N$ at $T=1$, the island average is at most $a$ exactly when every weight is $a$. Hence its lower-tail probability is $q^N\ge1-N(1-a)/(M-a)$, approaching one for fixed $a$ if $N/M\to0$. These are abstract positive weights. Conversely, for the ideal sampler at every $N,T$, put $d_a=1-a$. For any $b\ge0$ the event $W\le a$ implies $(1-W+b)^2\ge(d_a+b)^2$. For an island, its probability is therefore at most $(V+b^2)/(d_a+b)^2$. Setting $b=V/d_a$ gives Cantelli's bound $V/[V+(1-a)^2]$, small when $N\gg T(M-1)/(1-a)^2$. The same derivation applies with the respective pooled variance bound.
3. **Dependence on $T$: (R1) is sharp in the class the proof covers.** For every invariant move, (R1) proves an upper bound with factor $1-(1-1/N)^T$, approaching one for $T\gg N$. With identity moves and a very fine grid in that regime, repeated resampling can eliminate many initial lineages before much tempering occurs. This is why the variance need not retain its one-stage $1/N$ reduction. In general the surviving ancestor is selected through reweighting and need not have law $\pi_0$. Even for $X\sim\pi_0$, $\operatorname{Var}(w(X))=\pi(w)-1\le M-1$, approaching this upper limit only for unfavorable weights such as those in check 2.

   *The class.* The proofs of parts 1–3 use the moves only through invariance: $q_tK_t=q_t$ for $t<T$ (Lemma 5), and for the evidence nothing about the terminal rounds. So (R1) holds for every island of the form of Definition 1 on a finite space with a positive start law, in which the stage-$t$ round is replaced by an arbitrary $q_t$-invariant kernel. Call $\mathcal K(N,T,M)$ the class of such islands with $N$ particles, a grid of $T$ steps and $M_n=M$.

   *Statement.* For all $N,T\ge1$ and $M\ge1$,
   $$\sup_{\mathcal K(N,T,M)}\operatorname{Var}\big(\hat Z_r/Z\big)=(M-1)\Big\{1-\Big(1-\frac1N\Big)^T\Big\}=V .$$
   So no bound that depends on $(N,T,M_n)$ only and holds over this class can be smaller than (R1). The supremum need not be attained.

   *Proof.* The inequality $\le$ is (R1). If $M=1$ both sides are zero. Let $M>1$ and fix $0<a<1$. Take the two-point target of check 2: a space $\{x_a,x_M\}$ with $w=\pi/\pi_0$ equal to $a$ at $x_a$ and $M$ at $x_M$, and $\pi_0(x_a)=q=(M-1)/(M-a)$, so that $\pi_0(w)=1$, $M_n=M$ and $\operatorname{Var}_{\pi_0}(w)=(M-1)(1-a)$. Take identity moves, which are invariant for every law, and the grid $\xi_t=t\epsilon$ for $t<T$, $\xi_T=1$, with $0<\epsilon<1/T$ (for $T=1$ the grid is $(0,1)$ and there is nothing to let tend to zero). Since $w=e^{d}/\pi_0(e^d)$ and $\prod_te^{\Delta_td}=e^d$,
   $$W:=\frac{\hat Z_r}{Z}=\frac1{\pi_0(e^d)}\prod_{t=1}^T\frac1N\sum_{i=1}^Ne^{\Delta_td(X_{t-1}^i)},\qquad X_t^i=X_{t-1}^{A_t^i}\ \ (t<T).$$
   $W$ is a function of the finitely-valued vector $(X_0,A_1,\dots,A_{T-1})$; the stage-$T$ resampling comes after the last evidence factor and does not enter. For each of its finitely many values, both the probability of that value and the value of $W$ there are continuous functions of $\epsilon\in[0,1/T)$, where $\epsilon=0$ means weights identically one at stages $1,\dots,T-1$ (it is not a grid, only the limit point). Hence $\operatorname{Var}(W)$, a finite sum, converges as $\epsilon\downarrow0$ to its value at $\epsilon=0$. At $\epsilon=0$: the first $T-1$ evidence factors equal one; the resamplings $A_1,\dots,A_{T-1}$ are uniform on $\{1,\dots,N\}^N$, independent of each other and of $X_0$; and the last factor is $e^{d}/\pi_0(e^d)=w$ averaged over the population $X_{T-1}$. So
   $$W_0=\frac1N\sum_{i=1}^Nw\big(X_0^{B_i}\big),$$
   where $B_i$ is the start slot from which slot $i$ of $X_{T-1}$ descends, a function of $(A_1,\dots,A_{T-1})$ alone ($B_i=i$ if $T=1$). Given $(A_t)$, $\mathbb E[w(X_0^{B_i})w(X_0^{B_{i'}})]$ equals $1+(M-1)(1-a)$ if $B_i=B_{i'}$ and $1$ otherwise, because distinct start draws are independent with mean one. Therefore, with $I,I'$ independent and uniform on $\{1,\dots,N\}$,
   $$\operatorname{Var}(W_0)=(M-1)(1-a)\,\mathbb P\big(B_I=B_{I'}\big).$$
   The two lines of descent stay distinct only if $I\ne I'$ (probability $1-1/N$) and, at each of the $T-1$ uniform resamplings traced backwards, the two distinct slots choose different parents (probability $1-1/N$ each time, independently). So $\mathbb P(B_I\ne B_{I'})=(1-1/N)^T$ and
   $$\lim_{\epsilon\downarrow0}\operatorname{Var}(W)=(M-1)(1-a)\Big\{1-\Big(1-\frac1N\Big)^T\Big\}.$$
   Letting $a\downarrow0$ gives the supremum. $\square$

   *Consistency.* At $T=1$ the limit is the exact one-stage variance $(M-1)(1-a)/N$ of check 2. At $N=1$ the brace is one and the limit is $(M-1)(1-a)$, the variance of one weight. The two-point weights are abstract weights on a two-point space; no claim is made that a regression data set realises them, and identity moves are not the method's moves. What remains open is narrower (O3).
4. **Hoeffding constant at $T=1$.** The evidence uses only the initial draws, so (R2) recovers $2e^{-2Nv^2}$ on the scaled evidence. The PIP proof counts $T+1$ sampling terms, which at $T=1$ are the initial draw and the last offspring generation with its marks. This count supplies an upper bound and establishes no necessity for the factor $T+1$.
5. **Bias of raw PIPs.** The evidence-weighted identity allows bias in the primary PIP (T12 (iv.b) gives an example). The two bounds in (R3) are both valid. At fixed data and grid the second gives order $1/N$ bias although the random error has stochastic order $N^{-1/2}$.
6. **Monte Carlo check of the whole algorithm** (pure Python, appendix; about two minutes). $p=3$, $K=2$ (the cap is active; 7 models), random positive $\gamma_0$ and random $d$ with $d(\emptyset)=0$, graph $1-2-3$, $B=1$, all four move types in a random order, grid $(0,0.4,1)$, $N=3$, $L=1$, 4 measured rounds, $2\times10^5$ islands, two random targets.

| Quantity | Target 1 | Target 2 |
|---|---|---|
| $M_n$ | 2.341 | 1.660 |
| $\mathbb E[\hat Z_r/Z]$ (s.e.) | 1.0000 (0.0002) | 1.0002 (0.0005) |
| $z$-scores of $\mathbb E[(\hat Z_r/Z)\widehat{\mathrm{PIP}}_{r,j}]-\mathrm{PIP}_j$, $j=1,2,3$ | 1.15, −0.98, −1.06 | −0.18, 0.37, 0.99 |
| $\operatorname{Var}(\hat Z_r/Z)$; bound $T(M_n-1)/N$; bound (R1) | 0.012; 0.894; 0.745 | 0.059; 0.440; 0.366 |
| frequency "least likely model never drawn"; $\{1-\pi_0(S)\}^{N(T+L+5)}$ (s.e.) | 0.7776; 0.7770 (0.0009) | 0.5634; 0.5620 (0.0011) |
| violations of part 3 at $\alpha=0.05$ | 0 | 0 |

The estimates are consistent with the part 1 identities and the exact no-draw probability used in part 4. Parts 2 and 3 hold with a wide margin here; at this small $N$ part 3 is vacuous ($M_n\varepsilon>1$), so the simulation does not test its constant.

7. **The two stored runs of Remark 4.0**. For a set $\mathcal T$ of distinct stored models, $Z_{\mathcal T}:=\sum_{S\in\mathcal T}\varpi(S)m(S)\le Z$ on every run. For any reference model $S_\ast$, the two reported numbers $\log\{\varpi(S_\ast)m(S_\ast)/\hat Z\}$ and $\log\{\varpi(S_\ast)m(S_\ast)/Z_{\mathcal T}\}$ differ by $\log(Z_{\mathcal T}/\hat Z)$, and $Z/\hat Z\ge Z_{\mathcal T}/\hat Z$. The rounded values in `inputs/START_MASS_2026-12-01.md` §1 give $2.262-(-1.334)=3.596$ for S2_090 rep 2 ($n=100$, $p=1000$) and $-0.165-(-1.225)=1.060$ for the shuffled 1M run at SNR 1.5. With nearest rounding to three decimal places, each log difference can be smaller than its displayed value by at most $0.001$. Thus $Z/\hat Z\ge e^{3.595}>36.4$ and $Z/\hat Z\ge e^{1.059}>2.88$, respectively. The calculation uses the stored-list sum and the raw evidence. The underlying run records were not inspected (O4), and the second run used the separate 1M engine (O2).
8. **What must not be counted.** The last generation adds no evidence variance ($U_T=0$ for $f=1$) but does add noise to the inclusion estimates. The $4N$ recordings of an island are not $4N$ independent observations: the four recordings on one path are dependent, and paths share ancestors. The proof treats the mean of the four as one bounded mark per path and never uses independence within a path (Lemma 4 uses only the marginal law of each $y_{u,j}$).
9. **Ties.** A tied $\mathrm{HPM}$ is handled by the order $\succ$ (part 4 is for the tie winner). A $\mathrm{PIP}_j$ equal to $1/2$ leaves no margin and precludes the sufficient MPM margin in part 3 and Remark 4.1(d). The numerical error bound in part 3 still applies.

## 5. Open points

- **O1 (extent of the code review).** The production tables, graph and score formulas were checked in §1.6. The remaining scope qualification is (iv) of the original audit: §§1.6 and 3.8 rederive the code correspondences of W1-N1 Lemma B and W3-SAMP Lemma PC on the cited execution paths. The inspection of `v3_core.cpp` for this argument covers lines 389–518, the final-run entry point.
- **O2 (1M engine).** Definition 1 was matched to the v3.1.1 island only. Nothing here checks the 1M engine (different source, quantised recordings).
- **O3 (what tempering and mixing gain).** (R1), $(M_n-1)\{1-(1-1/N)^T\}$, is sharp in the class the proof covers: it is the supremum of the variance over finite targets with the same $M_n$, grids with $T$ steps and moves that are only assumed invariant (check 3). What is open is whether the method's own moves on regression targets do better, that is, a bound that uses mixing. The construction of check 3 (identity moves, abstract two-point weights) says nothing about that case. Likewise no lower bound is given for the factor $T+1$ of part 3 (check 4).
- **O4 (empirical sentence of Remark 4.0).** Taken from `inputs/START_MASS_2026-12-01.md`; both provers verified the arithmetic and the lower-bound argument (check 7), not the run records.
- **O5 (floating point).** Not covered: (I1).
- **O6 (covariance in (e)).** $\Sigma$ is explicit but not simplified or bounded beyond $\Sigma_{00}\le T(M_n-1)$; no claim that it is non-singular, and no estimator of it.

Parts 1–4 and Remark 4.1 hold for the ideal experiment of §1. O1–O6 delimit the implementation, numerical examples and sharpness claims.

## 6. Sources

**Used in the proof.**
- W. Hoeffding (1963), "Probability inequalities for sums of bounded random variables", *Journal of the American Statistical Association* 58(301), 13–30. DOI 10.1080/01621459.1963.10500830. Used: the moment-generating-function bound for a bounded variable (Lemma 7; proved in the text, so the citation is for attribution).
- S. Boucheron, G. Lugosi and P. Massart (2013), *Concentration Inequalities: A Nonasymptotic Theory of Independence*, Oxford University Press, Lemma 2.2 (Hoeffding's lemma). DOI 10.1093/acprof:oso/9780199535255.001.0001.
- A. W. van der Vaart (1998), *Asymptotic Statistics*, Cambridge University Press: Theorem 2.13 (Lévy's continuity theorem in $\mathbb R^k$) and Lemma 2.8 (Slutsky). DOI 10.1017/CBO9780511802256. Used only in Remark 4.1(e).
- The elementary probability steps use Fubini's theorem, Markov's and Cauchy–Schwarz inequalities and the first Borel–Cantelli lemma. Check 2 derives the one-sided variance inequality used in Remark 4.0.

**Cross-check and context (not used in the proof).**
- N. Chopin (2004), “Central limit theorem for sequential Monte Carlo methods and its application to Bayesian inference,” *The Annals of Statistics* 32(6), 2385–2411. DOI 10.1214/009053604000000698. The IMS reprint gives the algorithm on pp. 4–5, Theorem 1 on pp. 7–8, and equations (9)–(10) on p. 9. Section 3.7 verifies the identification for the centered inclusion marks. [IMS reprint](https://arxiv.org/pdf/math/0508594)
- P. Del Moral (2004), *Feynman–Kac Formulae: Genealogical and Interacting Particle Systems with Applications*, Springer. DOI 10.1007/978-1-4684-9393-1. Background on particle measures and their normalizing constants.

**Repository results cited.** T09 (i), (ii) (`Docs/Theory/proofs/T09_T7_kernel_validity/STATEMENT.md`); T12 (i), (ii), (iv.b) (`Docs/Theory/proofs/T12_T8_frozen_run_identities/STATEMENT.md`); W1-N1 Lemma B (`Theory_work/Wave1/W1-N1/lemmas/L1_bridge.md`); W3-SAMP Theorem D and Lemma PC (`Theory_work/Wave3/W3-SAMP/lemmas/`); erratum E1 (`Theory_work/Wave3/ERRATA_W3-SAMP.md`). Parts 1 and 4 re-prove T12 (i), (ii) and Theorem D for fixed calibration; they do not depend on those proofs.

**Source verification and unreachable sources.** Prover-A checked the numbered statements in van der Vaart (Theorem 2.13 and Lemma 2.8) and Boucheron–Lugosi–Massart (Lemma 2.2) in the text of each book. The judge also records confirmation for van der Vaart from CA, CF and CN, and for Boucheron–Lugosi–Massart from CA and CF. Prover-A checked the reprint of Chopin and its covariance formula directly; in round 2 Prover-F and CF each opened the reprint as well and confirmed the recursions (3)–(5), condition (6), Theorem 1 (pp. 7–8) and equations (9)–(10) (p. 9). The textbook numbers were checked in the books by Prover-A; CF's round-1 confirmation of them was from memory, and Prover-F did not open the books. All sources needed for imported results were accessible. The bounded-variable inequality attributed to Hoeffding is proved in Lemma 7. Del Moral is background only and its full text was not needed.

## Appendix: script of check 6

Pure Python 3, no packages. Usage: `python chk.py <seed> <number of islands>`; the table used seeds 1 and 7 with 200000 islands.

```python
import random, math, itertools, sys
rng = random.Random(int(sys.argv[1]) if len(sys.argv) > 1 else 1)
p, K = 3, 2
Om = [frozenset(s) for k in range(K + 1) for s in itertools.combinations(range(p), k)]
g0 = {S: math.exp(rng.gauss(0, 1.5)) for S in Om}
d = {S: rng.gauss(0, 2.0) for S in Om}; d[frozenset()] = 0.0
Z0 = sum(g0.values()); pi0 = {S: g0[S] / Z0 for S in Om}
g1 = {S: g0[S] * math.exp(d[S]) for S in Om}; Z1 = sum(g1.values()); pi = {S: g1[S] / Z1 for S in Om}
PIP = [sum(pi[S] for S in Om if j in S) for j in range(p)]
M = max(pi[S] / pi0[S] for S in Om); b = max(d.values()); c = sum(pi0[S] * math.exp(d[S] - b) for S in Om)
assert abs(c - 1 / M) < 1e-12
Nb = {0: [1], 1: [0, 2], 2: [1]}
Oml = list(Om); cum0 = list(itertools.accumulate(pi0[S] for S in Oml))
def draw0():
    u = rng.random()
    for S, cc in zip(Oml, cum0):
        if u < cc: return S
    return Oml[-1]
def lg(S, phi): return math.log(g0[S]) + phi * d[S]
drawn = None
def rnd(S, phi, rec=None):
    labs = list(range(p + 3)); rng.shuffle(labs)
    for lab in labs:
        if lab < p:                                    # Gibbs, recording before the draw
            j = lab; Sp = S | {j}; Sm = S - {j}
            o = 1 / (1 + math.exp(-(lg(Sp, phi) - lg(Sm, phi)))) if len(Sp) <= K else 0.0
            if rec is not None: rec[j] += o
            S = Sp if rng.random() < o else Sm
        elif lab == p:                                 # uniform swap
            k = len(S)
            if k == 0 or k == p: continue
            j = rng.choice(sorted(S)); l = rng.choice(sorted(set(range(p)) - S))
            S2 = (S - {j}) | {l}
            if rng.random() < math.exp(min(0, lg(S2, phi) - lg(S, phi))): S = S2
        elif lab == p + 1:                             # neighbour swap
            if len(S) == 0: continue
            j = rng.choice(sorted(S)); cand = [l for l in Nb[j] if l not in S]
            if not cand: continue
            l = rng.choice(cand); S2 = (S - {j}) | {l}
            back = len([x for x in Nb[l] if x not in S2])
            la = lg(S2, phi) - lg(S, phi) + math.log(len(cand)) - math.log(back)
            if rng.random() < math.exp(min(0, la)): S = S2
        else:                                          # independence proposal
            S2 = draw0(); drawn.add(S2)
            if rng.random() < math.exp(min(0, phi * (d[S2] - d[S]))): S = S2
    return S
grid = [0, 0.4, 1.0]; T = len(grid) - 1; N = 3; L = 1; Hm = 4
target = min(Om, key=lambda S: pi0[S])
def island():
    global drawn
    drawn = set()
    P = [draw0() for _ in range(N)]; drawn.update(P)
    z = 1.0
    for t in range(1, T + 1):
        w = [math.exp((grid[t] - grid[t - 1]) * (d[S] - b)) for S in P]
        z *= sum(w) / N
        P = rng.choices(P, weights=w, k=N)
        P = [rnd(S, grid[t]) for S in P]
    for _ in range(L): P = [rnd(S, 1.0) for S in P]
    rec = [0.0] * p
    for _ in range(Hm): P = [rnd(S, 1.0, rec) for S in P]
    return z / c, [r / (N * Hm) for r in rec], (target not in drawn)
n = int(sys.argv[2]) if len(sys.argv) > 2 else 200000
sW = sW2 = 0; sWP = [0] * p; sWP2 = [0] * p; miss = 0; viol = 0
alpha = 0.05; eps = math.sqrt((T + 1) * math.log(2 * (p + 1) / alpha) / (2 * N))
for _ in range(n):
    W, ph, ms = island()
    sW += W; sW2 += W * W; miss += ms
    for j in range(p): sWP[j] += W * ph[j]; sWP2[j] += (W * ph[j]) ** 2
    if abs(W - 1) > M * eps or max(abs(ph[j] - PIP[j]) for j in range(p)) > M * eps: viol += 1
mW = sW / n; vW = sW2 / n - mW * mW
print("M", M, "E[W]", mW, "se", math.sqrt(vW / n), "Var(W)", vW, "bound", T * (M - 1) / N)
for j in range(p):
    m = sWP[j] / n; se = math.sqrt((sWP2[j] / n - m * m) / n)
    print("j", j, "PIP", PIP[j], "E[W pip]", m, "z", (m - PIP[j]) / se)
D = N * (T + L + 5); ex = (1 - pi0[target]) ** D
print("miss", miss / n, "exact", ex, "se", math.sqrt(ex * (1 - ex) / n), "violations", viol / n)
```
