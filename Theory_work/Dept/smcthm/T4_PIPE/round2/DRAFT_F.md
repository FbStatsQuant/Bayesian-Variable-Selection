# Theorem 4 — round 2, DRAFT_F (Prover-F)

2026-12-04. Revision of `round1/UNIFIED.md` after the council's reviews and the judge's rulings (`round1/JUDGE_RULINGS.md`, fixes J1-1 to J1-10). Engine: `Scripts/SMC_BVS/core` at worktree HEAD 28d38176; that folder is identical to tag `method-v3.1.1-listpip`; `cpp/v3_engine.h` is blob 53c88e0d.

Result: parts 1–4 and Remarks 4.0–4.2 are proved or restated below, self-contained. No displayed inequality of `THM4.md` changes.

## Round-2 changes

No settled mathematics was reopened. Two bounds were sharpened as the judge required (J1-5, J1-6); both follow from the round-1 proof by two lines.

| J-item | What changed | Where |
|---|---|---|
| J1-1 | The measures $\pi_0Q_1\cdots Q_s$ are now $\Gamma_s$, with $\Gamma_0=\pi_0$ and $\zeta_s=\Gamma_s(1)$. $\gamma_\varphi$, $\gamma_0(x)$ keep their §1.1 meaning only. No formula changed. | §3.2 (definition, Lemma 5 and proof, backward functions, Lemma 6), §3.3, §3.5 (Lemma 8, part 3), §3.7 (Steps 1, 5, consistency) |
| J1-2 | "The actual run" is replaced by the **guarded run** under (I1)–(I4). "Completes" is defined. The four stop routes are listed with code lines; "memory" is removed (the memory preflight acts before the final streams). $\mathcal O$ is defined on a space that carries the clock; the inclusion is pathwise. One-sided forms of parts 1 and 2 for the guarded run are stated and proved. | §2 conventions (third bullet); §1.5 (I1), (I5); §3.8 |
| J1-3 | O1 (i)–(iii) are closed: the start tables, the neighbour graph and the scorer were re-read and matched, with line ranges. (I3) is now a checked fact. Three rows added to the match table (no supplied start states; fixed grid and $T\ge1$; the recording accumulator). The sentence on shared objects now covers the recording. Second skip of the coded sampler ($j_b=0$) added after Lemma 0. "Lemma 2 checks" → "Lemma 3 checks". | §1.1 (after Lemma 0), §1.5 (I3), §1.6, §5 (O1) |
| J1-4 | Tables $r_b(U)$ are defined for $\lvert U\rvert\le K$ only; $e_b(j)$ for $0\le j\le\min(\lvert C_b\rvert,K)$, zero otherwise; proof of Lemma 0 adjusted. | §1.1 (first bullet, Lemma 0) |
| J1-5 | The proof of part 2 keeps the term it used to drop and gives $\operatorname{Var}(\hat Z_r/Z)\le(M_n-1)\{1-(1-1/N)^T\}$. This is the new (R1); part 2 points to it; the three displays of part 2 stay. O3 and checks 3–4 reworded (an upper bound of the heuristic form is proved; only a lower bound is open; "$T+1$ is needed" removed). | §2 (part 2, R1), §3.4, §4 (checks 3, 4), §5 (O3) |
| J1-6 | (R3) is now $\min\{\tfrac12\sqrt V,\ M_n\sqrt{(T+1)V/N}\}$, hence a bias of order $1/N$: at most $M_n\sqrt{T(T+1)(M_n-1)}/N$. The second-moment bound $\mathbb E(\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j)^2\le M_n^2(T+1)/N$ is proved. | §2 (R3), §3.3 (last sentence), §3.5 (end), §4 (check 5) |
| J1-7 | Remark 4.0: the bound is stated for $\hat Z_r$ and for the pooled $\hat Z$; "all that unbiasedness gives" → sharp among laws on $(0,M_n]$ with mean one; the "close to one" sentence now carries $N$, with both halves proved in check 2. Check 7 rounds lower bounds down: $e^{3.595}>36.4$, $e^{1.059}>2.88$. | §2 (Remark 4.0), §4 (checks 2, 7) |
| J1-8 | Remark 4.2 is restated in full (change C7): arithmetic at the 1M configuration with the engine caveat; $2.5\times10^9$ is a plug-in ratio with an occupancy estimate in the numerator; its three consequences are conditional; the part-4 value for $S_0$ is unconditional. | §0 (C7), §2 (Remark 4.2), §4 (check 10), §5 (O2, O9) |
| J1-9 | The sentence citing `SOL_VERDICT.md` is deleted. The covariance identification is proved in the text against Chopin (2004), equations (9)–(10), which I opened (arXiv:math/0508594) and read; page numbers and equation labels confirmed from the PDF. Remark 4.1(e) now claims only what is shown. O8 closed. | §2 (Remark 4.1(e)), §3.7 (cross-check), §5, §6 |
| J1-10 | O7 deleted. §6 says who verified which textbook number. Boucheron–Lugosi–Massart is cited as Lemma 2.2 by number only. "Unreachable sources" rewritten. | §3.5 (Lemma 7), §3.7 (Step 5), §5, §6 |

Also done, not required: the nitpick CN-5 (2)–(4) wording ($\mathcal G_0$ trivial; $\mathcal F_0$; "bounded convergence" under convergence in probability).

## Unification notes (round 1, kept for the record)

The two round-1 drafts prove the same four inequalities for the same idealised sampler, by the same decomposition. There was no mathematical conflict. Choices made:

| Topic | Taken from | Why |
|---|---|---|
| Skeleton: island as a product of kernels (Definition 1), fresh-variates lemma, structure lemma with the interleaved terminal rounds, line-by-line code table | F | A states the conditional independence of offspring in two sentences; F proves it, including that interleaving the particles after stage $T$ does not matter. |
| Positivity and finiteness of $m(S)$, also for rank-deficient designs | A | F imported it from T12. A's completing-the-square argument is two lines and removes the import. |
| The start sampler draws exactly from $\pi_0$ | A | F imported T09 (i). A proves it by cancellation in the backward recursion (Lemma 0). In round 2 the coded tables were matched to the lemma line by line (§1.1), so nothing is imported. |
| Parts 1–3 | both (identical); F's lemma layout | Same rescaling, same $c=1/M_n$, same interval argument, same signed test $h_j-a$. A's one-line form of the coverage bound is used. |
| Part 2 for dependent islands; part 4 one-island form; the underestimation bound of Remark 4.0; refinements (R1)–(R3) | F | Additions that hold under the common hypotheses (Sol: "compatible consequences"). A uses the one-island bound itself in Remark 4.1. |
| Remark 4.1, rate | A | A's tightness argument ($u=x/\sqrt N$ in the tail bound) is the correct proof of $O_P(N^{-1/2})$; F only read part 3 at fixed $\alpha$. |
| Remark 4.1, central limit theorem | F's direct proof; A's reduction to Chopin (2004) kept as a cross-check | **The one real difference.** A reduces the inclusion estimates to Chopin's Theorem 1 by re-indexing. F proves a joint limit for the evidence and the inclusion estimates by stagewise characteristic functions. F's route is kept as the proof because it needs no external theorem beyond Lévy's continuity theorem, covers the evidence coordinate, and gives the covariance explicitly. A's reduction is kept (§3.7, "Cross-check") because it ties the result to the literature; in round 2 the two covariances are shown equal on the inclusion coordinates, against the paper (J1-9). |
| Pooled limit for independent islands | F-style (characteristic functions) | Replaces A's rectangle-approximation argument by one line. |
| Stored-run observations | Remark 4.0 points to them (F); their derivation is A's (check 7) | A derives why $Z_{\mathcal T}\le Z$ makes the two factors lower bounds for $Z/\hat Z$; F only quoted the arithmetic. |
| Checks | both | F: Monte Carlo of the whole algorithm, sharpness for $T=1$, the heuristic on the factor $T$. A: the two-state example, the stored-run derivation, the warning against counting $4N$ independent recordings. |
| Notation | F ($\mathrm{PIP}_j$, $\widehat{\mathrm{PIP}}_{r,j}$) | Matches `THM4.md`. A writes $m_j$, $\hat p_{rj}$. |

## 0. Changes to the statement

No inequality changes. Seven changes of wording or scope (C1–C6 from round 1; C7 new in round 2):

| # | Change | Reason |
|---|---|---|
| C1 | Part 1: the sentence on the two stored runs leaves the theorem. Remark 4.0 keeps the provable half as a sharp bound, $\mathbb P(\hat Z_r/Z\le a)\le(M_n-1)/(M_n-a)$, and points to the two runs as an empirical illustration, derived in check 7. | A theorem can contain only what is proved. The run records are not verified here, and one of the two runs is from the 1M engine, which this setting does not cover. Both drafts moved the sentence out. |
| C2 | Part 2: adds the case of dependent islands, $\operatorname{Var}(\hat Z/Z)\le T(M_n-1)/N$. | Free, and the statement was silent on it. |
| C3 | Part 3: says explicitly that no independence between islands is used. | True, and it matters for the reader of "independent islands" in parts 2 and 4. |
| C4 | Part 4: "scored" and $\widehat{\mathrm{HPM}}$ are defined; the one-island exponent $N(T+L+5)$ is stated for dependent islands. | The statement used "scored" without a definition. |
| C5 | Remark 4.1: only $N$ varies; "almost surely" means on any coupling of the runs over $N$; the rate is in probability. The central limit theorem is now **proved**, with its covariance (Remark 4.1(e)), instead of cited as "not written out". | "Almost surely" is undefined without a joint probability space. The CLT costs one page with the tools already built. |
| C6 | Conventions: "every data set" reads "every valid data set" (§1.1); $T\ge1$; $p$ is the number of retained predictors. The third convention speaks of the guarded run under exact arithmetic, defines "completes", and gives the one-sided reading of parts 1 and 2 (J1-2). | Needed for $m>0$, $\pi_0>0$, $M_n<\infty$. The old wording ("the actual run", "time or memory") claimed more than §3.8 proves and named a stop route that does not exist in the final run. |
| C7 | Remark 4.2 is restated. Its arithmetic is unchanged. It now says that the configuration is the 1M engine's, for which the theorem is not established; that $2.5\times10^9$ is a plug-in ratio whose numerator is an occupancy estimate; and that the three consequences drawn from it are conditional. Part 2 gains one sentence pointing to (R1). | The old text presented an estimate as a lower bound for $M_n$ and evaluated the theorem at an engine it does not cover (J1-8). |

Three refinements are proved but kept out of the numbered parts (§2, "Refinements"); part 2 now points to the first.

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

*Checked in the code* (`v3_score.h`, re-read for round 2): $a_0=b_0=0.01$ (`:14`); the constant, $m(\emptyset)$, $w(k)$ and the normalised prior (`:59–70`); $H=(n+1)G_S+I$ and $A=G_S+I$ (`:176–188`); the two log-determinants, $Q_S=y^\top y-n\,z^\top H^{-1}z$ and $\log m(S)=\log C_n-\tfrac12(\log\det H-\log\det A)-\nu\log(2b_0+Q_S)$ (`:204–223`). When $Q_S$ is small the code recomputes it as $\lVert y-X_S\beta\rVert^2+(\lVert X_S\beta\rVert^2+\lVert\beta\rVert^2)/n$ with $\beta=nH^{-1}z$ (`:147–160`, called at `:219`); this is the minimum displayed above, the same number in exact arithmetic. So under (I1) the scorer returns the $m(S)$ of this section.

The following are deterministic functions of the data:
- blocks $C_1,\dots,C_J$ partitioning $[p]$, and tables $r_b(U)=\mathrm{BF}(U)>0$ for $U\subseteq C_b$ with $\lvert U\rvert\le K$ (larger sub-models are outside $\Omega$, where $\mathrm{BF}$ is not defined; they are not scored, `v3_start.h:92`). For $S\in\Omega$ every $S\cap C_b$ has at most $K$ elements, so the next line is well defined. In production $\lvert C_b\rvert\le B\le K$ and the restriction is empty;
- $\gamma_0(S)=\varpi(S)\prod_b r_b(S\cap C_b)$, $\bar Z_0=\sum_\Omega\gamma_0$, and the **start law** $\pi_0=\gamma_0/\bar Z_0$, so $\pi_0>0$ on $\Omega$;
- the **discrepancy** $d(S)=\log\mathrm{BF}(S)-\sum_b\log r_b(S\cap C_b)$; for $\varphi\in[0,1]$, $\gamma_\varphi=\gamma_0e^{\varphi d}$, $\bar Z_\varphi=\sum_\Omega\gamma_\varphi$, $q_\varphi=\gamma_\varphi/\bar Z_\varphi$;
- a symmetric neighbour graph $N(\cdot)$ on $[p]$ ($l\in N(j)\iff j\in N(l)$) and an integer $B\ge0$ (in the method, $B=\min(\lfloor\sqrt n\rfloor,\lfloor\sqrt p\rfloor,16)$; the proof allows any $B$). *Checked in the code* (`v3_blocks.h:149–173`): candidates satisfy $l\ne j$ (`:159`); each chosen pair is inserted in both directions (`:170`); the lists are sorted and de-duplicated (`:171`). So $N(\cdot)$ is a symmetric simple graph.

Then $\gamma_1=\varpi\,\mathrm{BF}$, so $q_0=\pi_0$, $q_1=\pi$, $Z=m(\emptyset)\bar Z_1$, and
$$\frac{\pi(S)}{\pi_0(S)}=\frac{e^{d(S)}}{\pi_0(e^{d})},\qquad M_n:=\max_{S\in\Omega}\frac{\pi(S)}{\pi_0(S)}=\frac{e^{b}}{\pi_0(e^{d})},\quad b:=\max_\Omega d. \tag{1.1}$$
$M_n<\infty$ because $\pi_0>0$; $M_n\ge1$ because both laws sum to one, with equality iff $\pi=\pi_0$.

**Lemma 0 (the start sampler draws from $\pi_0$).** Let $e_b(j):=\sum_{U\subseteq C_b,\lvert U\rvert=j}r_b(U)$ for $0\le j\le\min(\lvert C_b\rvert,K)$ and $e_b(j):=0$ otherwise, $F_0(k):=\mathbf 1\{k=0\}$ and $F_b(k):=\sum_je_b(j)F_{b-1}(k-j)$ for $b=1,\dots,J$, $0\le k\le K$ (entries out of range are zero). The **backward sampler** (i) draws a size $k\in\{0,\dots,K\}$ with probability $w(k)F_J(k)/D_0$, $D_0:=\sum_{k\le K}w(k)F_J(k)$; (ii) sets $s_J=k$ and, for $b=J,\dots,1$, draws $j_b$ with probability $e_b(j_b)F_{b-1}(s_b-j_b)/F_b(s_b)$ and sets $s_{b-1}=s_b-j_b$; (iii) for each $b$ draws $U_b\subseteq C_b$ of size $j_b$ with probability $r_b(U_b)/e_b(j_b)$; and returns $S=\bigcup_bU_b$. Then every probability used has a positive denominator, $D_0/\sum_{k\le K}\binom pkw(k)=\bar Z_0$, and $\mathbb P(S=s)=\pi_0(s)$ for every $s\in\Omega$. Calls with fresh variates are independent.

*Proof.* By induction on $b$, $F_b(k)$ is the sum of $\prod_{b'\le b}r_{b'}(U_{b'})$ over all choices $U_{b'}\subseteq C_{b'}$ with total size $k$ (split on the size of the last block; every $U_{b'}$ in these sums has $\lvert U_{b'}\rvert\le k\le K$, so only defined table entries occur). So $F_J(k)=\sum_{\lvert S\rvert=k}\prod_br_b(S\cap C_b)$ and $D_0=\sum_\Omega w(\lvert S\rvert)\prod_br_b(S\cap C_b)$, which is $\bar Z_0$ times the normaliser of $\varpi$. All $r_b>0$, so $F_b(s_b)>0$ at every value $s_b$ that the sampler reaches with positive probability, and $e_b(j_b)>0$ for every $j_b\le\min(\lvert C_b\rvert,K)$; a value $j_b$ outside this range has probability zero in step (ii). The probability of the outcome $(k,(j_b),(U_b))$ is
$$\frac{w(k)F_J(k)}{D_0}\prod_{b=1}^J\frac{e_b(j_b)F_{b-1}(s_{b-1})}{F_b(s_b)}\prod_{b=1}^J\frac{r_b(U_b)}{e_b(j_b)}=\frac{w(k)\,F_0(s_0)\prod_br_b(U_b)}{D_0},$$
because the $F_b$ telescope and the $e_b$ cancel. $F_0(s_0)=1$ forces $\sum_bj_b=k$, and each $s\in\Omega$ arises from exactly one outcome. The right side is then $\gamma_0(s)/\bar Z_0=\pi_0(s)$. $\square$

*The coded sampler is this sampler* (`v3_start.h`, re-read for round 2).
- `build_tables` (`:76–98`) fills $\log r_b(U)$ for $\lvert U\rvert\le K$ only (`:92`), with $r_b(\emptyset)=1$.
- `build_start` (`:101–151`): `logprof[b][j]` $=\log e_b(j)$ for $j\le\min(\lvert C_b\rvert,K)$ (`:107`, `:113–119`); `sub_cum[b][j]` is the cumulative law proportional to $r_b(U)$ within size $j$ (`:118`); `logF` is the convolution $F_b(k)=\sum_je_b(j)F_{b-1}(k-j)$ truncated at $K$, from $F_0=\mathbf 1\{k=0\}$ (`:122–131`); the size law is proportional to $\varpi(k)F_J(k)$ and `logZbar0` $=\log\sum_{k\le K}\varpi(k)F_J(k)$ (`:133–138`), with the normalised prior $\varpi(k)=w(k)/\sum_{k'\le K}\binom p{k'}w(k')$ of `v3_score.h:61–70`; `cond_cum[b][r]` is proportional to $e_b(j)F_{b-1}(r-j)$ over $j\le\min(\lvert C_b\rvert,K,r)$ (`:140–150`).
- `draw_pi0` (`:158–176`) performs steps (i)–(iii) with one inverse-CDF draw each. It has two shortcuts, both with the same law: it stops step (ii) when the remaining size is zero (`:163`; $s_b=0$ forces $j_b=0$), and it makes no draw in step (iii) for a block with $j_b=0$ (`:169`; the only subset of size zero is $\emptyset$).

Since $\varpi(k)\propto w(k)$, the coded size law is that of step (i), and `logZbar0` is $\log\{D_0/\sum_{k\le K}\binom pkw(k)\}=\log\bar Z_0$.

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
A model is **scored** if the final run computes its score and offers it to the best-model record. The set $\mathcal S$ of scored models satisfies $\mathcal S\subseteq\Omega$ and contains every draw from $\pi_0$ of every island, accepted or not (it also contains Gibbs and swap candidates, block-table models, models inherited from the calibration and local-search models). $\widehat{\mathrm{HPM}}$ is the $\succ$-largest element of $\mathcal S$. Scoring and storing models does not feed back into the particles.

The theorem concerns these primary outputs. The separately reported list quantities (inclusion probabilities renormalised on the stored models) are not covered.

### 1.5 Idealisations (all of them)

- **(I1) Exact arithmetic.** Scores, tables, $\bar Z_0$, weights, probabilities, cumulative sums and comparisons are exact. In particular the scorer never fails: its failure route (`NumericalFailure`, `v3_score.h:237`) is taken only if both Cholesky factorisations and the QR fallback fail or return a non-finite $\log m$, which cannot happen in exact arithmetic because $H$ and $I+G$ are positive definite and $2b_0+Q_S>0$ (§1.1).
- **(I2) Ideal random numbers.** Each island reads an iid $U[0,1)$ stream. The streams are independent of the calibration. "Independent islands" means that the $R$ streams are independent; it is assumed only where stated.
- **(I3) Exact start draws: a consequence, not an idealisation.** The coded start routine is the backward sampler of Lemma 0: its tables are the $e_b$, $F_b$ of the lemma and its reported $\bar Z_0$ is $D_0$ divided by the prior normaliser (checked line by line after Lemma 0). So, by Lemma 0 and (I1)–(I2), it returns exact independent $\pi_0$ draws. This agrees with T09 (i) (`Docs/Theory/proofs/T09_T7_kernel_validity/STATEMENT.md`). The label (I3) is kept because later sections refer to it.
- **(I4) Frozen calibration.** The grid, $N$, $L$ (and the blocks, tables and graph, which depend on the data only) are fixed before the final streams are read and are independent of them. All statements are for a fixed calibration. If the calibration $\mathcal C$ is random and independent of the final streams, they hold conditionally on $\mathcal C$ (Lemma 1(b)).
- **(I5) No interruption.** The statements are for the **uninterrupted run**: the final run with its time guard removed. The **guarded run** is the same program with the guard on, still under (I1)–(I4). It **completes** if the final run returns `status == "completed"` (`v3_core.cpp:413, 509`); otherwise every estimate is withdrawn (`v3_run.R:143–149`, the branch `raw$status != "completed"` of `v3_assemble_final`). What Theorem 4 says about the guarded run is in §3.8. Nothing is claimed for the floating-point executable (O5).
- **(I6) Sampler branch.** A run that enumerates $\Omega$ reports exact quantities and is not the subject of the theorem.

Under (I1)–(I5) each island is exactly the object of Definition 1 (§1.6). Nothing else is idealised: no assumption on the data, on mixing, on $N$, $T$, $L$ or $R$.

### 1.6 Match to the code

Line numbers are those of `Scripts/SMC_BVS/core/cpp/v3_engine.h` unless a file is named (table from draft F, read line by line; draft A lists the same functions by name: `eval`, `step_gibbs`, `step_uswap`, `step_nswap`, `step_indep`, `one_round`, `resample`, `run_island_s`, `draw_pi0`, `Ledger::event`, `cpp_final_run`, `v3_run_settings`, `v3_assemble_final`).

| Object of §1.2–1.4 | Code |
|---|---|
| start draws, scored | `:286–292` (`draw_start` → `draw_pi0`, `v3_start.h:158–176`; `eval` with a ledger event) |
| the start is drawn, never supplied | `run_island_s` takes start states from an argument when one is given (`:289`); the final run passes `nullptr` (`v3_core.cpp:446`), so every start state is a $\pi_0$ draw |
| fixed grid, $T\ge1$ | the final run calls `run_island` (`:269–273`), which sets the non-adaptive schedule, so the pilot branch (`:309–314`) is not taken and $T$ is the grid length minus one (`:280`); `v3_check_grid` (`v3_run.R:77–82`, called at `:227`) enforces $\xi_0=0$, $\xi_T=1$, strict increase and length at least two |
| $\hat Z_{(0)}=m(\emptyset)\bar Z_0$; weights $e^{\Delta_td}$; increment before resampling | `:299`, `:317`, `:318–322` |
| multinomial resampling at every stage: $N$ uniforms, inverse CDF of the normalised weights | `:324`, `:234–259` |
| one round per particle at $\xi_t$, particles in turn | `:331`, `:215–218`, `:202–214` |
| uniform order (Fisher–Yates), drawn before the steps, from variates only | `:195–200` |
| Gibbs $j$; recording added before the uniform is read | `:113–132` (recording `:128`, draw `:129–131`) |
| uniform swap; neighbour swap with ratio `cand.size()/back`; independence step | `:146–159`; `:162–180`; `:182–192` |
| $L$ burn-in rounds, then 4 measured rounds, no resampling | `:343–347`, `:351–360` |
| $\widehat{\mathrm{PIP}}_{r,j}=$ accumulated recordings$/(4N)$; $\hat Z_r$ | `:364`, `:365` |
| the recording accumulator belongs to one island at a time | `rb_acc` is a member of the engine object shared by the islands (`:66`) and it feeds $\widehat{\mathrm{PIP}}_{r,j}$; it is reset at the start of each island's measured rounds (`:350`) and the islands run one after another (`v3_core.cpp:443–452`), so nothing carries over |
| pooled $\hat Z$ (log-sum-exp minus $\log R$), pooled PIP (row means), MPM (strict $>0.5$) | `v3_run.R:150–163` |
| every evaluated model is offered to the HPM at its first evaluation in the run; the cache and ledger are created inside the final run | `:89–101`; `v3_ledger.h:84–88, 104–113`; `v3_core.cpp:407–411` |
| order $\succ$ (`hpm_better`: larger $F$, then smaller size, then lexicographic), $F=\log\varpi+\log m$ | `v3_util.h`, `hpm_better` |
| one stream per island, `seed_stream(seed, 9 + r)` | `v3_core.cpp:443–446` |
| guard: reads elapsed time only; three checkpoints; only decides whether to stop | `v3_runtime.h:21–27`; `:335–338` with `v3_core.cpp:451`, `v3_core.cpp:459`, `v3_core.cpp:480` (details in §3.8) |

Three remarks on the match.
- The engine has no round at stage 0, and the stage-$t$ round is at the new temperature $\xi_t$ (`:308`, `:331`), as in Definition 1.
- Production uses $R=4$ (`v3_run.R:91`) and $N=N_e$, $L$ from the budgets. The theorem allows any $R,N\ge1$, $L\ge0$.
- The Hastings ratios of the two swaps in the code are those of §1.2 (Lemma 3 checks that they are the correct ones). In the neighbour swap the code divides by `back` $=\lvert N(l)\setminus S'\rvert$, which is at least one because the graph is symmetric (§1.1), so $j\in N(l)\setminus S'$.

**Lemma 1 (fresh variates; freezing).**
(a) Let $U_1,U_2,\dots$ be iid $U[0,1)$, $\mathcal G_n=\sigma(U_1,\dots,U_n)$ for $n\ge0$ ($\mathcal G_0$ trivial), and $\tau\ge0$ an a.s. finite stopping time of $(\mathcal G_n)$. Then $(U_{\tau+k})_{k\ge1}$ is iid $U[0,1)$ and independent of $\mathcal G_\tau$.
(b) Let $X,Y$ be independent random elements and $g\ge0$ or bounded, jointly measurable. Then $\mathbb E[g(X,Y)\mid X]=\bar g(X)$ a.s., with $\bar g(x):=\mathbb E\,g(x,Y)$.

*Proof.* (a) Let $A\in\mathcal G_\tau$ and $B\subseteq[0,1)^k$ Borel. Then $A\cap\{\tau=n\}\in\mathcal G_n$ is independent of $(U_{n+1},\dots,U_{n+k})$, so
$$\mathbb P\big(A\cap\{(U_{\tau+1},\dots,U_{\tau+k})\in B\}\big)=\sum_n\mathbb P(A\cap\{\tau=n\})\,\lambda^k(B)=\mathbb P(A)\lambda^k(B).$$
(b) For a measurable set $C$, Fubini's theorem on the product law gives $\mathbb E[g(X,Y)\mathbf 1_C(X)]=\int_C\int g(x,y)\,P_Y(dy)\,P_X(dx)=\mathbb E[\bar g(X)\mathbf 1_C(X)]$. $\square$

*Why the coded island is Definition 1.* The code runs the operations of Definition 1 in the stated order (table above). Each operation computes its result from its input, which is a function of earlier results, and from the next unread variates; which operation comes next and how many variates it reads are determined by the values already read, the data and the calibration. So the index of the last variate read before an operation starts is a stopping time, and by Lemma 1(a),(b) the conditional law of the result given all earlier variates is the law obtained by feeding the operation iid uniforms. Under (I1) and (I3) that law is the kernel of Definition 1: a categorical draw by inverse CDF has the stated probabilities; a comparison $u<a$ succeeds with probability $a$; Fisher–Yates yields a uniform order; the start routine yields $\pi_0$. The islands share a score cache, a ledger and the engine object. Under (I1) the cache returns exact scores and the ledger only records; neither feeds a transition, a weight, an increment or a recording. The one shared member that does feed an output, the recording accumulator, is reset for each island (table above). The same statement, for the same island code, is W1-N1 Lemma B (`Theory_work/Wave1/W1-N1/lemmas/L1_bridge.md`), cited here as the checked code bridge.

## 2. Statement

**Notation.** $\Omega$ is the model space, $\Pi(\cdot\mid D_n)$ the exact posterior on it, $Z$ the exact evidence, $\mathrm{PIP}_j$ the exact inclusion probabilities, $\mathrm{MPM}$ and $\mathrm{HPM}$ the exact median and highest posterior models (ties in the $\mathrm{HPM}$ by the method's rule). $\pi_0$ is the block start law. The frozen grid is $0=\xi_0<\dots<\xi_T=1$, $T\ge1$. There are $R\ge1$ islands of $N\ge1$ particles, with $L\ge0$ burn-in rounds and four measured rounds at $\xi=1$. Island $r$ reports $\hat Z_r$ and $\widehat{\mathrm{PIP}}_{r,j}$; the run reports $\hat Z=R^{-1}\sum_r\hat Z_r$, $\widehat{\mathrm{PIP}}_j=R^{-1}\sum_r\widehat{\mathrm{PIP}}_{r,j}$, $\widehat{\mathrm{MPM}}=\{j:\widehat{\mathrm{PIP}}_j>1/2\}$, and $\widehat{\mathrm{HPM}}$, the best model among those it scored. Every model that an island draws from $\pi_0$ is scored: its $N$ start models and one proposal per particle in each of its $T+L+4$ rounds, accepted or not.

The largest factor by which the start law under-weights a model is
$$M_n:=\max_{S\in\Omega}\frac{\Pi(S\mid D_n)}{\pi_0(S)}\in[1,\infty),$$
with $M_n=1$ only if the start law is the posterior.

**Conventions.**
- The data are fixed and valid (finite, $n\ge3$, a non-constant response and at least one non-constant predictor; $p$ counts the retained predictors). The calibration is fixed: the blocks, the grid, $N$ and $L$ are chosen before the random numbers of the final run are drawn, and independently of them. $\mathbb P$ and $\mathbb E$ are over the random numbers of the final run only.
- Arithmetic is exact and the random numbers are ideal.
- Statements are for the **uninterrupted run**: the final run with its time guard removed. The engine's final run has a time guard and can stop. For this **guarded run**, still with exact arithmetic and ideal random numbers, "completes" means that the final run returns its full output (status `completed`; otherwise every estimate is withdrawn). For it:
  - a bound $\mathbb P(\text{error})\le b$ reads $\mathbb P(\text{the run completes and errs})\le b$;
  - the equality of part 1 and the variance bound of part 2 hold only in the one-sided forms $\mathbb E[\hat Z_r;\ \text{completes}]\le Z$ and $\mathbb E[(\hat Z_r/Z-1)^2;\ \text{completes}]\le$ the bound of part 2 (§3.8).

  Nothing is claimed conditional on completion, and nothing for the floating-point executable.
- A run that enumerates the model space reports the exact quantities; the theorem concerns the sampler.

**Theorem 4 (Monte Carlo error, any data set).** For every valid data set, every frozen calibration and all $R,N\ge1$:

1. *Unbiasedness.* $\mathbb E\hat Z_r=\mathbb E\hat Z=Z$, and $\mathbb E\big[\hat Z_r\,\widehat{\mathrm{PIP}}_{r,j}\big]=Z\,\mathrm{PIP}_j$ for every $r$ and $j$. Hence $\mathbb P(\hat Z/20>Z)\le0.05$. This limits overestimation only (Remark 4.0).
2. *Evidence.*
$$\operatorname{Var}\big(\hat Z_r/Z\big)\le\frac{T\,(M_n-1)}{N},\qquad \operatorname{Var}\big(\hat Z/Z\big)\le\frac{T\,(M_n-1)}{N},\qquad\text{and, for independent islands,}\qquad \operatorname{Var}\big(\hat Z/Z\big)\le\frac{T\,(M_n-1)}{RN}.$$
In all three bounds $T/N$ can be replaced by $1-(1-1/N)^T\le\min\{1,T/N\}$; so the variance never exceeds $M_n-1$, whatever $N$ and $T$ (R1).
3. *All inclusion probabilities at once.* Let $\alpha\in(0,1)$ and $\varepsilon:=\sqrt{(T+1)\log\{2R(p+1)/\alpha\}/(2N)}$. With probability at least $1-\alpha$, for every island $r$ and every predictor $j$,
$$\Big\lvert\frac{\hat Z_r}{Z}-1\Big\rvert\le M_n\varepsilon\qquad\text{and}\qquad\big\lvert\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j\big\rvert\le M_n\varepsilon .$$
On the same event the two bounds hold for $\hat Z$ and $\widehat{\mathrm{PIP}}_j$, and $\widehat{\mathrm{MPM}}=\mathrm{MPM}$ if $M_n\varepsilon<\min_j\lvert\mathrm{PIP}_j-1/2\rvert$. The islands need not be independent.
4. *Best model.* For every model $S\in\Omega$,
$$\mathbb P(S\text{ is not scored})\le\{1-\pi_0(S)\}^{N(T+L+5)},$$
and for independent islands
$$\mathbb P(S\text{ is not scored})\le\{1-\pi_0(S)\}^{RN(T+L+5)}\le\exp\Big\{-RN(T+L+5)\,\frac{\Pi(S\mid D_n)}{M_n}\Big\}.$$
If the $\mathrm{HPM}$ is scored then $\widehat{\mathrm{HPM}}=\mathrm{HPM}$; so the bounds with $S=\mathrm{HPM}$ bound $\mathbb P(\widehat{\mathrm{HPM}}\ne\mathrm{HPM})$.

No assumption is made on the data, and none on how fast the moves mix.

**Remark 4.0 (unbiased does not mean accurate).** Part 1 does not prevent $\hat Z$ from being far below $Z$ with high probability. *Proved.* Let $W$ be $\hat Z_r/Z$, or the pooled $\hat Z/Z$ with any dependence between the islands. Then $0<W\le M_n$ and $\mathbb EW=1$, and for every $a\in(0,1)$ and all $N,T,R$,
$$\mathbb P\big(W\le a\big)\le\frac{M_n-1}{M_n-a}.$$
This is all that $\mathbb EW=1$ and $W\le M_n$ give: the bound is sharp among laws on $(0,M_n]$ with mean one. How much of it a run can realise depends on $N$ against $M_n$ (both proved in §4, check 2):
- *few particles.* For $T=1$, $N$ particles and two-point weights with values $a$ and $M_n$, $\mathbb P(\hat Z_r/Z\le a)=\{(M_n-1)/(M_n-a)\}^N\ge1-N(1-a)/(M_n-a)$, which is close to one when $N\ll M_n$;
- *many particles.* For every $N$ and $T$, $\mathbb P(\hat Z_r/Z\le a)\le V/\{V+(1-a)^2\}$ with $V:=(M_n-1)\{1-(1-1/N)^T\}\le T(M_n-1)/N$, which is small when $N\gg T(M_n-1)/(1-a)^2$.

The two-point weights are abstract weights on a two-point space; no claim is made that a regression data set realises them. *Empirical, not part of the theorem:* in two stored runs $\hat Z$ fell below a deterministic lower bound for $Z$ (the total exact weight of the models the run stored), by a factor of at least 36 in one run with $n=100$, $p=1{,}000$, and by a factor of about 3 in one run of the 1M engine with $p=10^6$ (derivation and source: §4, check 7).

**Remark 4.1 (many particles).** Fix the data, the grid, $L$ and $R$, and let $N\to\infty$.
- (a) *Rate.* $\hat Z/Z-1$ and $\max_j\lvert\widehat{\mathrm{PIP}}_j-\mathrm{PIP}_j\rvert$ are $O_P(N^{-1/2})$: for every $x>0$ and every $N$, the probability that either exceeds $x/\sqrt N$ is at most $2R(p+1)\exp\{-2x^2/(M_n^2(T+1))\}$.
- (b) *Almost sure convergence.* Let the runs for $N=1,2,\dots$ be defined on one probability space, in any way. Then $\hat Z/Z\to1$ and $\max_j\lvert\widehat{\mathrm{PIP}}_j-\mathrm{PIP}_j\rvert\to0$ almost surely.
- (c) *Best model.* On the same space, almost surely $\widehat{\mathrm{HPM}}=\mathrm{HPM}$ for all large $N$. (Part 4 only.)
- (d) *Median model.* If no $\mathrm{PIP}_j$ equals $1/2$, almost surely $\widehat{\mathrm{MPM}}=\mathrm{MPM}$ for all large $N$. (Part 3.)
- (e) *Central limit theorem.* For each island,
$$\sqrt N\Big(\frac{\hat Z_r}{Z}-1,\ \widehat{\mathrm{PIP}}_{r,1}-\mathrm{PIP}_1,\ \dots,\ \widehat{\mathrm{PIP}}_{r,p}-\mathrm{PIP}_p\Big)\ \Rightarrow\ \mathcal N_{p+1}(0,\Sigma),$$
possibly singular, with $\Sigma$ given in (3.12); for independent islands the pooled vector has limit $\mathcal N_{p+1}(0,\Sigma/R)$. The limit is proved here directly for this algorithm. For the inclusion coordinates it also follows from Chopin (2004, Theorem 1) by the reduction of §3.7, where the inclusion block of $\Sigma$ is shown to equal Chopin's covariance (his equation (9)). Nothing in Theorem 4 uses the central limit theorem.

**Remark 4.2 (rates, not error bars).** $M_n$ is a maximum over all models and cannot be computed from a run.

*Size of the bounds.* The numbers in this paragraph are arithmetic. They evaluate the formulas of Theorem 4 at $N=2{,}500$, $R=16$, $T=60$, $p=10^6$, $\alpha=0.05$, the configuration of the 1M runs. That configuration belongs to the 1M engine, for which Theorem 4 is not established: the theorem is established for the v3.1.1 engine only, whose production runs have $R=4$ (O2). So they show how large the bounds are, and say nothing about those runs.
- $\varepsilon=0.50$. Part 3 is then close to empty even if $M_n=1$, since an inclusion probability lies in $[0,1]$. (With $R=4$, $p=1{,}000$ and the same $N$ and $T$: $\varepsilon=0.38$.)
- Part 2 gives a standard deviation of at most $0.039\sqrt{M_n-1}$ for $\hat Z/Z$ (independent islands).
- Plain importance sampling from $\pi_0$ with $N$ draws has variance at most $(M_n-1)/N$ (the case $T=1$), so the theorem does not show what tempering gains.
- The spread of the island estimates remains a diagnostic of Monte Carlo noise; it cannot see an error common to all islands.

*How large is $M_n$?* By definition $M_n\ge\Pi(S\mid D_n)/\pi_0(S)$ for every model $S$, with the **exact** posterior mass. On the 1M run with signal-to-noise ratio 3 and shuffled columns, the start mass of the true model is computed exactly: $\log\pi_0(S_0)=-23.04$. Its posterior mass is not known. The fit gives an occupancy estimate, $\hat\Pi(S_0\mid D_n)=e^{-1.385}=0.25$, and the only certified statement about the exact mass is the upper bound $\Pi(S_0\mid D_n)\le e^{-1.093}=0.34$, from the stored list. The **plug-in ratio** is
$$\hat\Pi(S_0\mid D_n)/\pi_0(S_0)=e^{21.65}\approx2.5\times10^{9}.$$
It is an estimate, not a lower bound for $M_n$: an overestimated mass can put a plug-in ratio above $M_n$. It is larger still on the other three runs with shuffled columns ($e^{50.6}$, $e^{39.8}$, $e^{28.8}$).
- *Conditionally.* If $\Pi(S_0\mid D_n)$ is of the order of its estimate, then $M_n\gtrsim2.5\times10^9$, and at the configuration above: the bound of part 2 on the standard deviation of $\hat Z/Z$ is about $2{,}000$, and the bound of part 3 exceeds one. Parts 2 and 3 then give no information.
- *Unconditionally.* The part-4 bound for $S_0$ depends on $\pi_0(S_0)$ only. With $\pi_0(S_0)\approx10^{-10}$, $RN(T+L+5)\pi_0(S_0)<10^{-3}$ for every $L\le100$, so the bound is above $0.999$: part 4 gives no information about $S_0$.
- $M_n$ depends on the block partition, and so on the order of the columns: on the same data in index order, $\pi_0(S_0)=0.37$ instead of about $10^{-10}$.
- Under the hypotheses of Theorem 2(b) themselves, $M_n$ can grow exponentially in $n$ (equally correlated predictors with one true predictor). This is taken from the Theorem 5 material and is not re-proved here (O9).

**Refinements (proved in §3; not among the numbered parts).** Let $V:=(M_n-1)\{1-(1-1/N)^T\}$.
- (R1) $\operatorname{Var}(\hat Z_r/Z)\le V\le(M_n-1)\min\{1,T/N\}\le T(M_n-1)/N$. The same bound holds for the pooled $\hat Z/Z$ under any dependence between islands, and $V/R$ for independent islands.
- (R2) For the evidence alone, $T$ can replace $T+1$: $\mathbb P(\lvert\hat Z_r/Z-1\rvert\ge M_nv)\le2e^{-2Nv^2/T}$.
- (R3) Reported inclusion estimate: $\mathbb E\big(\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j\big)^2\le M_n^2(T+1)/N$, and its bias satisfies
$$\big\lvert\mathbb E\,\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j\big\rvert\le\min\Big\{\tfrac12\sqrt V,\ M_n\sqrt{(T+1)V/N}\Big\}\le\frac{M_n\sqrt{T(T+1)(M_n-1)}}N .$$
So the bias is of order $1/N$, while the error itself is of order $N^{-1/2}$.

## 3. Proof

Throughout, one island is fixed; $M:=M_n$, $c:=1/M$. For a probability $\mu$ and a function $g$, $\mu(g)=\sum\mu(x)g(x)$; for a kernel $K$, $Kg(x)=\sum_yK(x,y)g(y)$ and $\mu K(y)=\sum_x\mu(x)K(x,y)$.

### 3.1 Structure of the island

Let $\mathcal F_{-1}$ be trivial, $\mathcal F_0:=\sigma(X_0^1,\dots,X_0^N)$ (stage 0 has no rounds), and for $1\le t\le T$ let $\mathcal F_t$ be generated by the results of all operations up to the end of the stage-$t$ rounds ($t<T$), and of all operations of the island ($t=T$). Let $K_t:=K_{\xi_t}$ for $t<T$.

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
($\Gamma_s$ is a measure on $E_s$ of total mass $\zeta_s$. It is not the unnormalised bridge weight $\gamma_\varphi$ of §1.1, a function on $\Omega$ of total mass $\bar Z_\varphi$.)

**Lemma 5 (exact values).** Let $\mu_t:=q_t$ for $t<T$ and $\mu_T:=\bar\pi$. For every $0\le t\le T$ and $g:E_t\to\mathbb R$,
$$\Gamma_t(g)=\zeta_t\,\mu_t(g),\qquad \zeta_t=e^{-\xi_tb}\,\bar Z_{\xi_t}/\bar Z_0\in(0,1],\qquad \zeta_T=c=1/M .$$
In particular $\Gamma_T(1)=c$ and $\Gamma_T(h_j-a)=c\,(\mathrm{PIP}_j-a)$ for every real $a$.

*Proof.* Induction on $t$; $t=0$ holds since $\Gamma_0=\pi_0=q_0$, $\zeta_0=1$. For $t\ge1$ and $x\in\Omega$, with $\gamma_0(x)=\varpi(x)\prod_br_b(x\cap C_b)$ the weight of §1.1 and $q_{t-1}=\gamma_0e^{\xi_{t-1}d}/\bar Z_{\xi_{t-1}}$,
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

The weighted identity does not make the reported estimate unbiased: $\mathbb E\,\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j=-\operatorname{Cov}(\hat Z_r,\widehat{\mathrm{PIP}}_{r,j})/Z$. This bias is of order $1/N$; it is bounded in (R3), proved at the end of §3.5.

### 3.4 Part 2

Take $s=T$, $g=1$, and write $W:=\hat Z_r/Z=z_T/c$. By (3.2), $0\le H_t\le1$. Since $H_T=1$, $U_T=z_T(\eta_T(1)-\Phi_T(1))=0$. By Lemma 6(a),(c),
$$\operatorname{Var}(z_T)=\sum_{t=0}^{T-1}\mathbb E\,U_t^2 .$$
For $t\le T-1$, using $0<z_t\le1$ and $0\le H_t\le1$ (so $z_t^2\le z_t$, $H_t^2\le H_t$) in Lemma 6(c),
$$N\,\mathbb E[U_t^2\mid\mathcal F_{t-1}]=z_t^2\Phi_t(H_t^2)-m_t^2\le z_t\Phi_t(H_t)-m_t^2=m_t-m_t^2 .$$
Let $A_t:=\sum_{r<t}\mathbb E\,U_r^2$ ($A_0=0$). By Lemma 6(d), $m_t=c+\sum_{r<t}U_r$, and by Lemma 6(c) the $U_r$ are centred and orthogonal, so
$$\mathbb E\,m_t=c,\qquad \mathbb E\,m_t^2=c^2+A_t .$$
Taking expectations in the previous display,
$$N\,\mathbb E\,U_t^2\le c-c^2-A_t,\qquad\text{that is}\qquad A_{t+1}=A_t+\mathbb E\,U_t^2\le\Big(1-\frac1N\Big)A_t+\frac{c(1-c)}N,\qquad 0\le t\le T-1. \tag{3.3}$$
By induction on $t$ (the factor $1-1/N$ is non-negative), $A_t\le c(1-c)\{1-(1-1/N)^t\}$: if this holds at $t$, then $A_{t+1}\le c(1-c)\{(1-\tfrac1N)-(1-\tfrac1N)^{t+1}+\tfrac1N\}$. Since $\operatorname{Var}(z_T)=A_T$, dividing by $c^2$ and using $(1-c)/c=M-1$ and Bernoulli's inequality $(1-1/N)^T\ge1-T/N$,
$$\operatorname{Var}(W)\le(M-1)\Big\{1-\Big(1-\frac1N\Big)^T\Big\}\le(M-1)\min\{1,T/N\}\le\frac{T(M-1)}N .$$
The first bound is (R1); the last is the display of part 2.

*Pooled.* $\hat Z/Z$ is the average of $R$ variables with this variance bound. By the Cauchy–Schwarz inequality the standard deviation of an average is at most the largest standard deviation, which gives the same bound without $R$, under any dependence. If the islands are independent (pairwise uncorrelated suffices) the variances add and the bound is divided by $R$. $\square$

*Remark.* The round-1 proof used $\mathbb E\,m_t^2\ge c^2$ and so dropped $A_t$; keeping it costs nothing. At $T=1$ the bound is $(M-1)/N$, sharp (check 2). It is strictly below $(M-1)\min\{1,T/N\}$ for every $T\ge2$.

*Cross-check of the cap.* $0<W\le M$ by (3.1) and $\mathbb EW=1$ give $\operatorname{Var}(W)=\mathbb EW^2-1\le M\,\mathbb EW-1=M-1$ directly, in agreement with the limit of (R1) as $T/N\to\infty$.

### 3.5 Part 3

**Lemma 7 (Hoeffding's lemma).** If $Y\in[l,u]$ a.s. then $\mathbb E\,e^{\lambda(Y-\mathbb EY)}\le e^{\lambda^2(u-l)^2/8}$ for all real $\lambda$.

*Proof* (attribution: Hoeffding 1963; Boucheron, Lugosi and Massart 2013, Lemma 2.2; the proof is complete here). Let $\psi(\lambda)=\log\mathbb E\,e^{\lambda(Y-\mathbb EY)}$. Then $\psi(0)=\psi'(0)=0$ and $\psi''(\lambda)$ is the variance of $Y$ under the law with density proportional to $e^{\lambda Y}$, a law on $[l,u]$; such a variance is at most $\mathbb E(Y-\frac{l+u}2)^2\le(u-l)^2/4$. Taylor's formula gives $\psi(\lambda)\le\lambda^2(u-l)^2/8$. $\square$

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

*Refinement (R3).* Write $P:=\widehat{\mathrm{PIP}}_{r,j}$, $p_j:=\mathrm{PIP}_j$, $W:=\hat Z_r/Z$.
- *Second moment.* The two inclusion tails above hold at every level, not only at $s=M\varepsilon$: for every $s>0$, the same argument with $a=p_j\pm s$ and $\Gamma_T(f)=\mp cs$ gives $\mathbb P(P-p_j>s)\le e^{-2N(cs)^2/(T+1)}$ and $\mathbb P(P-p_j<-s)\le e^{-2N(cs)^2/(T+1)}$ (the empty-event cases included). Hence, with $\int_0^\infty s\,e^{-\kappa s^2}ds=1/(2\kappa)$ and $\kappa=2N/\{M^2(T+1)\}$,
$$\mathbb E(P-p_j)^2=\int_0^\infty2s\,\mathbb P(\lvert P-p_j\rvert>s)\,ds\le\int_0^\infty4s\,e^{-\kappa s^2}ds=\frac2\kappa=\frac{M^2(T+1)}N .$$
- *Bias.* Part 1 gives $\mathbb E[W(P-p_j)]=0$ and $\mathbb EW=1$, so
$$\mathbb E\,P-p_j=-\mathbb E\big[(W-1)(P-p_j)\big]=-\operatorname{Cov}(W,P).$$
By the Cauchy–Schwarz inequality the left side is at most $\sqrt{\operatorname{Var}(W)}\sqrt{\mathbb E(P-p_j)^2}$ in absolute value, and also at most $\sqrt{\operatorname{Var}(W)}\sqrt{\operatorname{Var}(P)}\le\tfrac12\sqrt{\operatorname{Var}(W)}$, since a variable in $[0,1]$ has standard deviation at most $1/2$. With $\operatorname{Var}(W)\le V$ from (R1):
$$\lvert\mathbb E\,P-p_j\rvert\le\min\Big\{\tfrac12\sqrt V,\ M\sqrt{(T+1)V/N}\Big\},\qquad V=(M-1)\{1-(1-1/N)^T\}\le\frac{T(M-1)}N,$$
and the second term is at most $M\sqrt{T(T+1)(M-1)}/N$. The first term is the smaller one at modest $N$ (when $N<4M^2(T+1)$). The pooled $\widehat{\mathrm{PIP}}_j$ is an average of island estimates, so its bias obeys the same bound.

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
the last term because the integrand is at most $2$ and tends to zero in probability (Step 2), which is enough for the bounded convergence theorem. By induction on $t$, $\mathbb E\,e^{i\theta S_T}\to\exp\{-\tfrac{\theta^2}2\sum_{t=0}^Tv_t\}$ for every real $\theta$.

*Step 5 (vector and normalisation).* For $a\in\mathbb R^{p+1}$ let $f_a:=\sum_ka_kf_k$. By Lemma 5, $\Gamma_T(f_a)=a_0c$, so by Lemma 6(a)
$$\sqrt N\sum_{t=0}^TU_t(f_a)=a\cdot V_N,\qquad V_N:=\sqrt N\big(z_T-c,\ z_T(\widehat{\mathrm{PIP}}_{r,1}-\mathrm{PIP}_1),\dots,z_T(\widehat{\mathrm{PIP}}_{r,p}-\mathrm{PIP}_p)\big).$$
$H_t^{f_a}=\sum_ka_kH_t^{f_k}$ is linear in $a$, so $\sum_tv_t(f_a)=c^2\,a^\top\Sigma a$. Step 4 at $\theta=1$ gives $\mathbb E\,e^{ia\cdot V_N}\to e^{-c^2a^\top\Sigma a/2}$ for every $a$; by Lévy's continuity theorem in $\mathbb R^{p+1}$ (van der Vaart 1998, Theorem 2.13), $V_N\Rightarrow\mathcal N(0,c^2\Sigma)$. Finally $\hat Z_r/Z-1=(z_T-c)/c$ and $\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j=z_T(\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j)/z_T$ with $z_T\to c>0$ in probability, so Slutsky's lemma (van der Vaart 1998, Lemma 2.8) gives the limit $\mathcal N(0,\Sigma)$.

*Pooled.* For $R$ independent islands the pooled vector is the average of $R$ independent copies $W_N^{(r)}$ of the island vector, so its characteristic function at $a$ is $\prod_r\mathbb E\,e^{i(a/R)\cdot W_N^{(r)}}\to\{e^{-a^\top\Sigma a/(2R^2)}\}^R=e^{-a^\top(\Sigma/R)a/2}$; Lévy's theorem again. $\square$

*Cross-check: reduction to Chopin (2004), Theorem 1, and equality of the covariances (not used in the proof).* The reduction is from draft A. For round 2 I opened the paper (arXiv:math/0508594, the IMS reprint) and checked the following against it.

*What the paper says.* Its particle filter (§2.1, pp. 4–5) iterates, for $t=0,1,\dots$: a **mutation** $\theta_t\sim k_t(\hat\theta_{t-1},\cdot)$, with $k_t$ a kernel from $\Theta_{t-1}$ to $\Theta_t$, so that the mutated particles target $\tilde\pi_t=\pi_{t-1}k_t$; a **correction** by the weight function $\upsilon_t=\pi_t/\tilde\pi_t$; a **selection**. At $t=0$ the particles are iid from $\tilde\pi_0$. Theorem 1 (pp. 7–8): if the selection is multinomial and the unit function belongs to $\Phi_t^{(1)}$ for every $t$, then for $\varphi\in\Phi_t^{(d)}$ the *weighted* estimate satisfies $H^{1/2}\{\sum_jw_t^{(j)}\varphi(\theta_t^{(j)})/\sum_jw_t^{(j)}-\mathbb E_{\pi_t}\varphi\}\Rightarrow\mathcal N\{0,V_t(\varphi)\}$, $H$ the number of particles. Page 8: the condition holds whenever each $\upsilon_t$ is bounded above, and then $\Phi_t^{(d)}$ contains all bounded functions. Equations (9)–(10), p. 9: in the multinomial case,
$$V_t(\varphi)=\sum_{k=0}^t\mathbb E_{\tilde\pi_k}\big[\upsilon_k^2\,\mathcal E_{k+1:t}\{\varphi-\mathbb E_{\pi_t}\varphi\}\,\mathcal E_{k+1:t}\{\varphi-\mathbb E_{\pi_t}\varphi\}'\big],\qquad \mathcal E_t(\varphi):\theta_{t-1}\mapsto\mathbb E_{k_t(\theta_{t-1},\cdot)}\{\upsilon_t\varphi\},$$
with $\mathcal E_{k+1:t}=\mathcal E_{k+1}\circ\dots\circ\mathcal E_t$ and $\mathcal E_{t+1:t}(\varphi)=\varphi$.

*Dictionary.* Run Chopin's index over $k=0,\dots,T$ and put $w_t:=q_t/q_{t-1}=(\zeta_{t-1}/\zeta_t)\,\bar G_t$ for $1\le t\le T$ (the second form is the first display in the proof of Lemma 5).

| Chopin | Here |
|---|---|
| $\Theta_k$ | $E_k$ ($\Omega$ for $k<T$, the path space $\mathfrak P$ for $k=T$) |
| $\tilde\pi_0$ | $\pi_0=\mu_0$ |
| $k_k$, $1\le k\le T$ | $\mathsf K_k$ (one round at $\xi_k$; for $k=T$ the path kernel $\mathbf K_T$) |
| target $\pi_k$, $k<T$ | $q_{k+1}$ |
| $\tilde\pi_k=\pi_{k-1}k_k$, $k\ge1$ | $q_k\mathsf K_k=\mu_k$ (Lemma 3 for $k<T$; the definition of $\bar\pi$ for $k=T$) |
| $\upsilon_k=\pi_k/\tilde\pi_k$, $k<T$ | $w_{k+1}$, proportional to the engine's weight $G_{k+1}$ |
| $\pi_T$, $\upsilon_T$ | $\bar\pi$, $1$ |
| $H$ | $N$ |

So Chopin's algorithm with these choices is the island: iid start from $\pi_0$; for $k<T$ reweight by $G_{k+1}$, resample multinomially, move by $\mathsf K_{k+1}$. At $k=T$ the weight is constant, so the weighted estimate of $h=(h_1,\dots,h_p)$ is the plain average $(\widehat{\mathrm{PIP}}_{r,j})_j$, before any further selection. All spaces are finite, so every $\upsilon_k$ is bounded and $h$ is bounded: Theorem 1 applies and gives $\sqrt N(\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j)_j\Rightarrow\mathcal N\{0,V_T(h)\}$, centred at $\mathbb E_{\bar\pi}h=(\mathrm{PIP}_j)_j$ (Lemma 4). (The paper writes densities with respect to Lebesgue measure "in most applications" but formulates the filter for general spaces $\Theta_t$; here the reference measure is the counting measure.) The theorem does not cover the evidence coordinate.

*The two covariances are equal.* Let $f:=h-\bar\pi(h)=(f_1,\dots,f_p)$, which is Chopin's $\varphi-\mathbb E_{\pi_T}\varphi$, and let $H_k^f$ be its backward functions. Claim: for $0\le k\le T$,
$$\upsilon_k\cdot\mathcal E_{k+1:T}(f)=M\zeta_k\,H_k^f\qquad\text{on }E_k .\tag{3.7}$$
At $k=T$: $\upsilon_T=1$, $\mathcal E_{T+1:T}(f)=f=H_T^f$ and $M\zeta_T=1$. If (3.7) holds at some $k\ge1$, then by (10), $\mathcal E_{k:T}(f)=\mathcal E_k(\mathcal E_{k+1:T}f)=\mathsf K_k(\upsilon_k\mathcal E_{k+1:T}f)=M\zeta_k\,\mathsf K_kH_k^f$, and multiplying by $\upsilon_{k-1}=w_k=(\zeta_{k-1}/\zeta_k)\bar G_k$ gives $M\zeta_{k-1}\,\bar G_k\mathsf K_kH_k^f=M\zeta_{k-1}H_{k-1}^f$. This proves (3.7). Substituting (3.7) and $\tilde\pi_k=\mu_k$ in (9),
$$V_T(h)_{jl}=M^2\sum_{k=0}^T\zeta_k^2\,\mu_k\big(H_k^{f_j}H_k^{f_l}\big)=M^2\sum_{k=0}^T\zeta_k^2\operatorname{Cov}_{\mu_k}\big(H_k^{f_j},H_k^{f_l}\big)=\Sigma_{jl},\qquad 1\le j,l\le p,$$
because $\mu_k(H_k^{f_j})=\Gamma_k(H_k^{f_j})/\zeta_k=\Gamma_T(f_j)/\zeta_k=0$ (Lemma 5, $f_j$ centred under $\bar\pi$). So Chopin's covariance is the inclusion block of (3.12). In the recursive form: with $\tilde H_t:=M\zeta_tH_t^f$ one has $\tilde H_T=f$, $\tilde H_{t-1}=w_t\mathsf K_t\tilde H_t$, and for scalar $f$, $\mathcal V(f,f)=\bar\pi(f^2)+\sum_{t=0}^{T-1}q_t\big(\{w_{t+1}\mathsf K_{t+1}\tilde H_{t+1}\}^2\big)$. For $T=1$ both sides read $\pi_0\big(w^2(\mathbf K_Tf)^2\big)+\bar\pi(f^2)$ with $w=\Pi(\cdot\mid D_n)/\pi_0$.

*Consistency with part 2.* $\Sigma_{00}=M^2\sum_{t<T}\zeta_t^2\operatorname{Var}_{q_t}(H_t^1)$, and $\zeta_t^2\operatorname{Var}_{q_t}(H_t^1)\le\zeta_t\Gamma_t(H_t^1)-c^2\le c-c^2$, so $\Sigma_{00}\le T(M-1)$. This agrees with (R1): $N(M-1)\{1-(1-1/N)^T\}\to T(M-1)$. For $T=1$, $\Sigma_{00}=\operatorname{Var}_{\pi_0}(\Pi(\cdot\mid D_n)/\pi_0)$, the importance-sampling value.

### 3.8 The guarded run, and a random calibration

**The guarded run.** It is the final run as coded, with its time guard on, still under (I1)–(I4): exact arithmetic and ideal streams on both sides of the comparison below. A completed floating-point run need not return the values of the idealised run, and nothing here concerns it (O5).

*Stop routes of the final run* (`cpp_final_run`, `v3_core.cpp:389–518`, re-read for round 2).
1. *The guard reads elapsed time only.* `RuntimeGuard::check` returns true iff the elapsed time plus the duration of the operation just finished exceeds the allocation (`v3_runtime.h:21–27`). One clock covers the whole fit, calibration included.
2. *It is consulted at three checkpoints.* (a) After each bridge stage of each island (`v3_engine.h:335–338`); a stop returns a partial island, and the final run then sets `status = "resource_limit"` and leaves the island loop (`v3_core.cpp:451`). (b) After the final local search (`v3_core.cpp:459`). (c) After the search from the start mode, LS0 (`v3_core.cpp:480`). Stops at (b) and (c) withdraw every estimate although all islands finished.
3. *Scorer failure.* `NumericalFailure` (`v3_score.h:237`, caught at `v3_core.cpp:483`) sets `status = "numerical_failure"`. It cannot occur under (I1).
4. *No memory check in the final run.* The memory preflight (`v3_preflight`, called at `v3_fit.R:115` and, for an escalated tier, at `:145` inside the calibration) acts before the final streams are read; if it fails, no final run is launched. It is part of what fixes the calibration, not a stop route of the final run.
5. Argument checks (`stop(...)` at `v3_core.cpp:393, 425, 474`) depend on the inputs only; if one fires there is no output.

The run **completes** when it returns `status == "completed"` (`v3_core.cpp:413, 509`): none of routes 2, 3, 5 was taken. Otherwise `v3_assemble_final` withdraws every estimate (`v3_run.R:143–149`).

*Probability space and the inclusion.* Let the probability space carry the final streams $U=(U^{(1)},\dots,U^{(R)})$ and a random element $\Theta$ that stands for whatever else drives the clock (machine load, the time already spent in the calibration), with any joint law. The uninterrupted run is a function of $U$. The guarded run performs the same operations on the same variates until a checkpoint stops it. No checkpoint alters a particle, a weight, an increment, a recording or the set of scored models: a checkpoint reads the clock, appends a guard record and sets a status. Let $\mathcal O:=\{\text{the guarded run completes}\}$, an event of $\sigma(U,\Theta)$. On $\mathcal O$ no checkpoint fired, so every island, the final local search and LS0 ran to their ends and **every reported quantity equals that of the uninterrupted run, path by path**. Hence, for every error event $E$ defined through reported quantities,
$$\mathcal O\cap E^{\text{guarded}}=\mathcal O\cap E^{\text{uninterrupted}}\subseteq E^{\text{uninterrupted}} .\tag{3.8}$$
(The same statement, for the island records, is W3-SAMP Lemma PC.)

*Consequences.* Write $\hat Z_r^{\circ}$ for the island evidence of the uninterrupted run.
- *Probability bounds* (parts 3, 4, the coverage of part 1, Remarks 4.0, 4.1(a)): $\mathbb P(\text{completes and errs})\le\mathbb P(E^{\text{uninterrupted}})\le b$. For instance $\mathbb P(\mathcal O,\ \hat Z/20>Z)\le0.05$.
- *Part 1, one-sided.* $\hat Z_r=\hat Z_r^{\circ}$ on $\mathcal O$ and $\hat Z_r^{\circ}>0$, so
$$\mathbb E\big[\hat Z_r\mathbf 1_{\mathcal O}\big]=\mathbb E\big[\hat Z_r^{\circ}\mathbf 1_{\mathcal O}\big]\le\mathbb E\,\hat Z_r^{\circ}=Z,\qquad\text{and likewise}\qquad \mathbb E\big[\hat Z_r\,\widehat{\mathrm{PIP}}_{r,j}\mathbf 1_{\mathcal O}\big]\le Z\,\mathrm{PIP}_j .$$
Equality holds for the uninterrupted run only. In particular the guarded run is not claimed to be unbiased among completed runs.
- *Part 2, one-sided.* By the same inclusion and positivity of the square,
$$\mathbb E\big[(\hat Z_r/Z-1)^2\mathbf 1_{\mathcal O}\big]\le\mathbb E\big[(\hat Z_r^{\circ}/Z-1)^2\big]=\operatorname{Var}(\hat Z_r^{\circ}/Z)\le V\le\frac{T(M-1)}N,$$
and the same with the pooled bounds of part 2 for $\hat Z$. This bounds the mean squared relative error carried by the completed runs; it is not a variance of the guarded estimate.
- *Nothing conditional.* Nothing follows for $\mathbb P(\text{errs}\mid\text{completes})$ or $\mathbb E[\hat Z_r\mid\text{completes}]$ (erratum E1): conditioning on completion, or on a final diagnostic, selects trajectories and can change the law.

*Random calibration.* If the calibration $\mathcal C$ is random, takes values in a countable or Polish space, and is independent of the final streams, then each bound of Theorem 4, written as $\mathbb E\,g(c,U)\le b(c)$ for fixed $c$, gives $\mathbb E[g(\mathcal C,U)\mid\mathcal C]\le b(\mathcal C)$ by Lemma 1(b). In v3.1.1 the blocks depend on the data only, so $M_n$ does not depend on $\mathcal C$, while $T$, $N$, $L$ do; if the blocks depended on $\mathcal C$, $M_n$ would be a function of $\mathcal C$ and the conditional bounds would hold unchanged.

## 4. Checks

1. **$M_n=1$.** Then $d$ is constant, every weight is constant, $\hat Z_r=Z$ surely; part 2 gives variance $0$. Consistent.
2. **One stage ($T=1$).** $\hat Z_r/Z=N^{-1}\sum_iw(X_0^i)$ with $w=\Pi(\cdot\mid D_n)/\pi_0$, so $\operatorname{Var}=\{\Pi(w)-1\}/N$ exactly, and part 2 replaces $\Pi(w)$ by its maximum $M_n$. For abstract weights with values $a$ and $M$ and mean one, the variance tends to $(M-1)/N$ as $a\downarrow0$: the factor $M_n-1$ cannot be improved for $T=1$ in terms of $M_n$ alone. *Remark 4.0, the bound.* Let $W$ be $\hat Z_r/Z$ or the pooled $\hat Z/Z$. By (3.1), $0<\hat Z_r/Z\le M$ for every island, so also $0<\hat Z/Z\le M$, whatever the dependence; and $\mathbb EW=1$ (part 1). Then $1=\mathbb EW\le a\,\mathbb P(W\le a)+M\{1-\mathbb P(W\le a)\}$, so $\mathbb P(W\le a)\le(M-1)/(M-a)$, for all $N,T,R$. *Sharpness among laws on $(0,M]$ with mean one:* the law with atoms $a$ and $M$ and mean one has $\mathbb P(W=a)=(M-1)/(M-a)$; it is the law of $\hat Z_r/Z$ when $N=T=1$ and the weights $\Pi(\cdot\mid D_n)/\pi_0$ take the two values $a$ and $M$. *Few particles.* Same two-point weights, $T=1$, $N$ particles: $\hat Z_r/Z$ is the mean of $N$ iid weights, each at least $a$, so $\hat Z_r/Z\le a$ iff all $N$ draws have weight $a$; hence $\mathbb P(\hat Z_r/Z\le a)=\{(M-1)/(M-a)\}^N=\{1-(1-a)/(M-a)\}^N\ge1-N(1-a)/(M-a)$ (Bernoulli's inequality). *Many particles.* Cantelli's inequality, $\mathbb P(W-\mathbb EW\le-\lambda)\le\sigma^2/(\sigma^2+\lambda^2)$ for $\lambda>0$, with $\lambda=1-a$ and $\sigma^2=\operatorname{Var}(\hat Z_r/Z)\le V$ (R1; the right side increases with $\sigma^2$): $\mathbb P(\hat Z_r/Z\le a)\le V/\{V+(1-a)^2\}$, for every $N,T$. (Cantelli's inequality in one line: for $u\ge0$, $\mathbb P(W-1\le-\lambda)\le\mathbb E(W-1-u)^2/(\lambda+u)^2=(\sigma^2+u^2)/(\lambda+u)^2$; take $u=\sigma^2/\lambda$.) The two-point weights are abstract weights on a two-point space; no claim that a regression data set realises them. *Concrete instance (draft A):* two states, the first with start mass $\delta<1/2$ and posterior mass $1-\delta$, and $R=N=T=1$. Then $W=\delta/(1-\delta)$ with probability $1-\delta$ and $W=(1-\delta)/\delta$ with probability $\delta$; $\mathbb EW=1$, yet $W$ is far below one with probability $1-\delta$.
3. **Is the growth with $T$ real?** *Proved:* an upper bound that loses a factor $1-1/N$ per stage and saturates at $M_n-1$, namely (R1), $\operatorname{Var}(\hat Z_r/Z)\le(M_n-1)\{1-(1-1/N)^T\}$. *Not proved:* a matching lower bound for $T>1$ (O3). *Heuristic for why such a shape is natural.* The proof uses invariance only, so it covers moves that do nothing. Take identity moves and a grid so fine that $T\gg N$ and every stage weight is close to one. Then resampling is nearly neutral, the population fixes on a single start draw $X^\ast$ after a number of stages of order $N$, with $X^\ast$ approximately distributed as $\pi_0$, and $\hat Z_r/Z\approx w(X^\ast)$, $w=\Pi(\cdot\mid D_n)/\pi_0$. Its variance is then about $\Pi(w)-1$, which no longer decreases with $N$. Here $\Pi(w)-1\le M_n-1$, with equality approached only for unfavourable weights such as the two-point weights of check 2; for other weights $\Pi(w)-1$ can be far below $M_n-1$. This paragraph is a heuristic in a special regime, not a proof and not a statement about the engine's moves.
4. **Hoeffding constant at $T=1$.** For the evidence, (R2) gives $2e^{-2Nv^2}$, the classical Hoeffding bound for a mean of $N$ iid variables in $[0,1]$. For the inclusion estimates the proof counts $T+1$ terms, because at $T=1$ they have two sources of noise (the start draws, and the last resampling with its moves). No lower bound shows that $T+1$ is necessary.
5. **Unweighted inclusion estimates are biased** (T12 (iv.b)). Part 3 is a deviation bound and does not claim $\mathbb E\,\widehat{\mathrm{PIP}}_{r,j}=\mathrm{PIP}_j$. (R3) bounds the bias by $\min\{\tfrac12\sqrt V,M_n\sqrt{(T+1)V/N}\}$, of order $1/N$ for fixed data and grid, against an error of order $N^{-1/2}$. In the simulation of check 6 (Target 2, $N=3$) the observed biases are below $0.001$ in absolute value ($-0.0006$, $0.0004$, $0.0008$, each within two standard errors of zero) and the bound is $0.30$: consistent, not tight.
6. **Monte Carlo check of the whole algorithm** (pure Python, appendix; about two minutes). $p=3$, $K=2$ (the cap is active; 7 models), random positive $\gamma_0$ and random $d$ with $d(\emptyset)=0$, graph $1-2-3$, $B=1$, all four move types in a random order, grid $(0,0.4,1)$, $N=3$, $L=1$, 4 measured rounds, $2\times10^5$ islands, two random targets.

| Quantity | Target 1 | Target 2 |
|---|---|---|
| $M_n$ | 2.341 | 1.660 |
| $\mathbb E[\hat Z_r/Z]$ (s.e.) | 1.0000 (0.0002) | 1.0002 (0.0005) |
| $z$-scores of $\mathbb E[(\hat Z_r/Z)\widehat{\mathrm{PIP}}_{r,j}]-\mathrm{PIP}_j$, $j=1,2,3$ | 1.15, −0.98, −1.06 | −0.18, 0.37, 0.99 |
| $\operatorname{Var}(\hat Z_r/Z)$; bound $T(M_n-1)/N$ | 0.012; 0.894 | 0.059; 0.440 |
| frequency "least likely model never drawn"; $\{1-\pi_0(S)\}^{N(T+L+5)}$ (s.e.) | 0.7776; 0.7770 (0.0009) | 0.5634; 0.5620 (0.0011) |
| violations of part 3 at $\alpha=0.05$ | 0 | 0 |

Parts 1 and 4 are confirmed as identities. Parts 2 and 3 hold with a wide margin here; at this small $N$ part 3 is vacuous ($M_n\varepsilon>1$), so the simulation does not test its constant.

7. **The two stored runs of Remark 4.0** (derivation from draft A). For a set $\mathcal T$ of distinct stored models, $Z_{\mathcal T}:=\sum_{S\in\mathcal T}\varpi(S)m(S)\le Z$ on every run. For any reference model $S_\ast$, the two reported numbers $\log\{\varpi(S_\ast)m(S_\ast)/\hat Z\}$ and $\log\{\varpi(S_\ast)m(S_\ast)/Z_{\mathcal T}\}$ differ by $\log(Z_{\mathcal T}/\hat Z)$, and $Z/\hat Z\ge Z_{\mathcal T}/\hat Z$. The values printed in `inputs/START_MASS_2026-12-01.md` §1 give $2.262-(-1.334)=3.596$ for S2_090 rep 2 ($n=100$, $p=1000$) and $-0.165-(-1.225)=1.060$ for the shuffled 1M run at SNR 1.5. The printed logs are rounded to three decimals (assuming rounding to nearest), so the true differences are at least $3.595$ and $1.059$. Lower bounds are rounded down: $Z/\hat Z\ge e^{3.595}>36.4$ and $Z/\hat Z\ge e^{1.059}>2.88$ in those runs. ("At least 36" and "about 3" in Remark 4.0.) The comparison uses the list bound and the raw evidence only, not an estimate of posterior mass. The run records themselves were not inspected (O4); the second run is from the 1M engine (O2).
8. **What must not be counted.** The last generation adds no evidence variance ($U_T=0$ for $f=1$) but does add noise to the inclusion estimates. The $4N$ recordings of an island are not $4N$ independent observations: the four recordings on one path are dependent, and paths share ancestors. The proof treats the mean of the four as one bounded mark per path and never uses independence within a path (Lemma 4 uses only the marginal law of each $y_{u,j}$).
9. **Ties.** A tied $\mathrm{HPM}$ is handled by the order $\succ$ (part 4 is for the tie winner). A $\mathrm{PIP}_j$ equal to $1/2$ leaves no margin and is excluded in part 3 and in Remark 4.1(d).
10. **Arithmetic of Remark 4.2** (inputs: $T=60$ from `THM4.md`; the logs of `inputs/START_MASS_2026-12-01.md` §1, rows "1M").
    - $\varepsilon$ at $N=2{,}500$, $R=16$, $T=60$, $p=10^6$, $\alpha=0.05$: $\log(2\cdot16\cdot(10^6+1)/0.05)=20.28$, $\varepsilon=\sqrt{61\times20.28/5000}=0.497$. With $R=4$, $p=1{,}000$: $\log(160{,}160)=11.98$, $\varepsilon=0.382$.
    - Part 2, independent islands: $\sqrt{T/(RN)}=\sqrt{60/40{,}000}=0.0387$; with (R1), $\sqrt{\{1-(1-1/2500)^{60}\}/16}=0.0385$.
    - SNR 3, shuffled: $\log\pi_0(S_0)=-23.038$, so $\pi_0(S_0)=9.9\times10^{-11}$; occupancy estimate $e^{-1.385}=0.250$; certified upper bound $e^{-1.093}=0.335$; plug-in log ratio $-1.385+23.038=21.653$, $e^{21.653}=2.53\times10^{9}$. Then $0.0387\times\sqrt{2.5\times10^{9}}=1.9\times10^{3}$.
    - Other shuffled runs, plug-in log ratios: SNR 2: $-1.025+51.625=50.60$; SNR 1.5: $-1.549+41.300=39.75$; SNR 1: $-46.716+75.565=28.85$.
    - Part 4 for $S_0$: $RN(T+L+5)\,\pi_0(S_0)\le4\times10^4\times165\times9.9\times10^{-11}=6.5\times10^{-4}$ for $L\le100$, and $(1-x)^D\ge1-Dx$.
    - Index order: $\pi_0(S_0)=e^{-1.006}=0.366$.

## 5. Open points

- **O1 (code bridge; what is left).** Closed in round 2, each re-read by me in the code and matched in §1.1: (i) the start tables are those of Lemma 0 (`v3_start.h:76–151`); (ii) the neighbour graph is symmetric and simple (`v3_blocks.h:149–173`); (iii) the scorer computes the $m(S)$ of §1.1 (`v3_score.h:14, 59–70, 147–160, 176–223`). Still a premise: (iv) the code bridge W1-N1 Lemma B and Lemma PC. Their statements were read and the argument was re-derived in §1.6 and §3.8 from the island code and from `cpp_final_run`; the proofs of those two lemmas were not audited, and of `v3_core.cpp` only lines 389–518 were read. The block construction (`v3_blocks.h` before line 146) was not read; the theorem needs only that the blocks partition $[p]$, which the tables and Lemma 0 use and `build_tables` (`:79–80`) relies on.
- **O2 (1M engine).** Definition 1 was matched to the v3.1.1 island only. Nothing here checks the 1M engine (different source, quantised recordings). Remark 4.2 evaluates the formulas at the 1M configuration and says so; the second run of Remark 4.0 is from that engine.
- **O3 (sharpness).** An upper bound that grows with $T/N$ and saturates at $M_n-1$ is now proved (R1). What is open is a matching lower bound for $T>1$: whether, for some invariant moves, the variance really reaches the order of (R1). Check 3 gives a heuristic in one regime only. The bounds do not show what tempering gains: with $T=1$ they are the importance-sampling bounds. Likewise no lower bound shows that the $T+1$ of part 3 is necessary.
- **O4 (empirical sentence of Remark 4.0).** Taken from `inputs/START_MASS_2026-12-01.md`; both provers verified the arithmetic and the lower-bound argument (check 7), not the run records.
- **O5 (floating point).** Not covered: (I1).
- **O6 (covariance in (e)).** $\Sigma$ is explicit but not simplified or bounded beyond $\Sigma_{00}\le T(M_n-1)$; no claim that it is non-singular, and no estimator of it.
- **O7, O8: closed.** O7 (textbook numbering): see §6. O8 (Chopin's covariance): the identification is now proved in §3.7 against the paper's equations (9)–(10).
- **O9 (inputs of Remark 4.2 not verified here).** (a) $T=60$ and the configuration $N=2{,}500$, $R=16$ of the 1M runs are taken from `THM4.md` and `inputs/START_MASS_2026-12-01.md`, not from run records. (b) The logs used (start mass, occupancy estimate, list bound) are those printed in `START_MASS` §1; their provenance is described there and was not re-checked. (c) The sentence that $M_n$ can grow exponentially under the hypotheses of Theorem 2(b) comes from the Theorem 5 material (`DRAFT.md` Remark 5.2; derivations in `inputs/SMCTHM_REVIEW_FABLE_2026-12-01.md` §F2 and `inputs/SMCTHM_REVIEW_ASTRA_2026-12-01.md`); it is a statement in probability about random data and is not re-proved in this pipeline.

Nothing in parts 1–4 or Remarks 4.0–4.1 is left unproved, given (I1)–(I5) and the premise O1 (iv). Remark 4.2 is arithmetic on the inputs listed in O9.

## 6. Sources

**Used in the proof.**
- W. Hoeffding (1963), "Probability inequalities for sums of bounded random variables", *Journal of the American Statistical Association* 58(301), 13–30. DOI 10.1080/01621459.1963.10500830. Used: the moment-generating-function bound for a bounded variable (Lemma 7; proved in the text, so the citation is for attribution).
- S. Boucheron, G. Lugosi and P. Massart (2013), *Concentration Inequalities: A Nonasymptotic Theory of Independence*, Oxford University Press, Lemma 2.2 (Hoeffding's lemma). DOI 10.1093/acprof:oso/9780199535255.001.0001. Cited by lemma number only, for attribution; no section or page is given, because the reviewers disagree on it.
- A. W. van der Vaart (1998), *Asymptotic Statistics*, Cambridge University Press: Theorem 2.13 (Lévy's continuity theorem for random vectors) and Lemma 2.8 (Slutsky). DOI 10.1017/CBO9780511802256. Used only in Remark 4.1(e).
- Everything else is proved in the text: Fubini's theorem, Markov's inequality, the Cauchy–Schwarz inequality, Bernoulli's inequality and the Borel–Cantelli lemma are used without reference; Cantelli's inequality is proved in check 2.

**Cross-check and context (not used in the proof).**
- N. Chopin (2004), "Central limit theorem for sequential Monte Carlo methods and its application to Bayesian inference", *The Annals of Statistics* 32(6), 2385–2411. DOI 10.1214/009053604000000698; open full text arXiv:math/0508594. Used for the cross-check in §3.7 only. Locations in the arXiv version (IMS reprint), which I opened and read for round 2: description of the filter pp. 4–5; recursions (3)–(5), condition (6) and Theorem 1 on p. 7, continued on p. 8; the remark on bounded weight functions p. 8; equations (9) and (10) p. 9. Journal page numbers were not checked.
- P. Del Moral (2004), *Feynman–Kac Formulae: Genealogical and Interacting Particle Systems with Applications*, Springer. DOI 10.1007/978-1-4684-9393-1. Background only: the decomposition of Lemma 6 and the unbiasedness of part 1 are classical in that literature. No theorem number is given.

**Who verified which number.**

| Citation | Verified by | How |
|---|---|---|
| Chopin (2004): Theorem 1, equations (9)–(10), page numbers of the arXiv reprint | Prover-F (this draft); earlier the department's checker for Theorem 1 (`RULINGS.md`, row C3) | PDF opened and read |
| van der Vaart (1998), Theorem 2.13 and Lemma 2.8 | council: CA (against a copy of Chapter 2), CN (web check), CF (from memory); accepted by the judge (J1-10) | not opened by me; one web search of mine did not show the numbering |
| Boucheron, Lugosi and Massart (2013), Lemma 2.2 | council: CA and CF; not confirmed by CN | not opened by me |
| Hoeffding (1963): journal, volume, pages, DOI | council: CA, CF, CN | not opened by me; no equation number is cited |

**Repository results cited.** T09 (i), (ii) (`Docs/Theory/proofs/T09_T7_kernel_validity/STATEMENT.md`); T12 (i), (ii), (iv.b) (`Docs/Theory/proofs/T12_T8_frozen_run_identities/STATEMENT.md`); W1-N1 Lemma B (`Theory_work/Wave1/W1-N1/lemmas/L1_bridge.md`); W3-SAMP Theorem D and Lemma PC (`Theory_work/Wave3/W3-SAMP/lemmas/`); erratum E1 (`Theory_work/Wave3/ERRATA_W3-SAMP.md`). Parts 1 and 4 re-prove T12 (i), (ii) and Theorem D for fixed calibration; they do not depend on those proofs.

**Unreachable sources.** Not opened by this prover: Hoeffding (1963), DOI 10.1080/01621459.1963.10500830; Boucheron, Lugosi and Massart (2013), DOI 10.1093/acprof:oso/9780199535255.001.0001; van der Vaart (1998), DOI 10.1017/CBO9780511802256; Del Moral (2004), DOI 10.1007/978-1-4684-9393-1. Their numbering rests on the council's verification recorded in the table above. What depends on them:
- parts 1–4 and Remark 4.0: nothing (Lemma 7 is proved in the text; the two Hoeffding references are attribution);
- Remark 4.1(e): Lévy's continuity theorem and Slutsky's lemma, two standard results, cited from van der Vaart (1998);
- Del Moral (2004): nothing; background.

Chopin (2004) is reachable and was read (arXiv:math/0508594).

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
