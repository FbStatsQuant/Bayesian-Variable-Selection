# Theorem 4, phase 2, round 2: MERGED (Prover-F4, from the round-2 DRAFT_F and DRAFT_A)

Complete proof of parts 1–5 of the statement approved in phase 1 (`phase1/round2/MERGED.md`, ledger on main `ae50b15d`). Base: `phase2/round1/MERGED.md`, revised under `phase2/round1/PACKAGE.md` and `phase2/round1/JUDGE_RULINGS.md`. Citations follow `phase2/round1/CITE_VERIFY.md` (V1) and `phase2/round2/CITE_VERIFY.md` (V2, V3). Every cited result is marked VERIFIED in one of these two records; everything else is proved in the file.

- §1.2 (the theorem) is the approved text, word for word. §2.1 gives the twelve ledger rows, word for word.
- §1.1 is the approved setting with two pointers replaced: "(formulas: THM4.md §1.1, unchanged)" is "(formulas: §1.3)", and "(THM4.md §1.1; the label is kept)" is "(§1.3)". The judge ruled both editorial (phase 2, round 1).
- §1.3 gives the explicit formulas and definitions. It adds no assumption and changes no claim.

## Round-2 changes

| Item | What changed | Where |
|---|---|---|
| J2P-1 | (3.9) is stated for every $j\ge0$ and $0\le u<2/j$, with the induction on that range. Lemma 9(b) uses $j=T+1$, Lemma 9(c) uses $j=T$ and $u<2/T$, so the upper evidence tail is proved for every $\delta>0$. The checks row is reworded (N1). | Lemma 9; §4 |
| J2P-2 | (M2) now says how a draw is made: one fresh entry compared with the cumulative sums of the stated probabilities; the number of entries read depends on the kind and the input only. The law, the Borel property and the dependence on the grid (the former (M4)) are derived statements (C1)–(C4). The opening sentence of §2.2 is the judge's. Lemma 12 and Lemma 1(c) are proved from these. | §2.2; Lemma 1(c); Lemma 12 |
| J2P-3 | V1 is recorded as verified with the right edition and pages. Lemma 1(b) is for bounded $g$. The product law of the independent pair is obtained from the uniqueness in Durrett's Theorem 1.7.1 (V2, verified in round 2), on general measurable spaces, so the sequence space of the streams is covered. | Lemma 1(b); §3.12; §5; §6 |
| J2P-4 | Route A. The characteristic function of the standard normal law is cited (V3, verified in round 2). The Fourier formula for the normal density, the characteristic function and second moment of $\Gamma^{1/2}G$, and the density of the smoothed limit are proved in the file (Lemma G), each exchange of integrals by V1. The sentence "$Y+\sigma G'\sim\mathcal N_d(0,\Gamma+\sigma^2I)$" and the diagonalisation are deleted. | §3.11, Lemma G and Lemma 11; §6 |
| Nitpicks made in the same pass | N1 (checks row), N2 (first sentence of "Parts 1–4"; the bias bound as $\pm\mathbb Eg\le\beta$; "of an island"), N3 (last paragraph of §3.14), N4 (a call of the backward sampler makes at most $1+2J$ draws), N5 (the number of draws is padded to a fixed bound), N6 ($M=1$ in Claim 2). | §3.12; §3.14; §2.2; Lemma 1(c) |

Nothing else of substance changes.

## Merge notes

**Choice.** A unified version on the text of DRAFT_F. The two round-2 drafts resolve J2P-1…J2P-4 by the same routes: the same range for (3.9); categorical draws with the entry count fixed by the kind and the input; the product law from Durrett's Theorem 1.7.1 (V2) and bounded $g$ in Lemma 1(b); and Route A for the normal-law facts, with the one-dimensional characteristic function (V3) and Fubini (V1).

**From A4.** Two clarifications in (M2): the list of outcomes of a draw is fixed by its kind and input and may contain outcomes of probability zero; so the entry count is fixed before the draw, also where a probability reaches zero or one as the grid varies. The scaling remark of the V3 record is noted in §6.

| Point | F4 | A4 | Resolution |
|---|---|---|---|
| Normal-law facts | Explicit integrals against $\phi_d$ (Lemma G); only V1 and V3 are used. | Expectations over the law of $Y$, with V2 for the pair $(Y,G')$; also identifies $u_\sigma$ as the $\mathcal N_d(0,\Gamma+\sigma^2I)$ density. | F4's. It needs one citation fewer in that lemma, and the judge asked for the $\mathcal N_d(0,\Gamma+\sigma^2I)$ sentence to go; Lemma 11 does not use it. |
| Derived measurability | Items (C1)–(C4) after (M3); Lemma 12 on finitely many entries, then the product $\sigma$-field. | One item, still labelled (M4), "derived from M2"; Lemma 12 on $[0,1)^{\mathbb N}$. | F4's layout: the judge ruled that the former (M4) is a derived statement, not a reading, so it no longer carries an (M) label. Same content. |
| Opening sentence of §2.2 | The judge's replacement, word for word. | The same, lightly reworded. | The judge's wording. |
| Nitpicks N1–N6 | All six made and listed. | Its changes table lists the four required items only; I did not check each nitpick in its text. | F4's six edits are kept. |


## 1. Statement

### 1.1 Setting

Fix a finite data matrix and response with $n\ge3$, a non-constant response and $p\ge1$ retained non-constant predictors. Let $K=\min(p,\lfloor n/2\rfloor)$ and $\Omega=\{S\subseteq[p]:\lvert S\rvert\le K\}$. On $\Omega$ let $m(S)>0$ be the method's marginal likelihood and $\varpi(S)>0$ its normalised size prior (formulas: §1.3). The exact quantities are
$$Z=\sum_{S\in\Omega}\varpi(S)m(S),\qquad \pi(S)=\Pi(S\mid D_n)=\frac{\varpi(S)m(S)}{Z},\qquad \mathrm{PIP}_j=\sum_{S\ni j}\pi(S),$$
$\mathrm{MPM}=\{j:\mathrm{PIP}_j>1/2\}$, and $\mathrm{HPM}$, the model that maximises $\pi$ (ties: smaller size, then lexicographic order; the resulting total order is $\succ$).

For the method's block partition $(C_b)$ of $[p]$ put $r(U)=m(U)/m(\emptyset)$,
$$\gamma_0(S)=\varpi(S)\prod_br(S\cap C_b),\qquad \bar Z_0=\sum_{S\in\Omega}\gamma_0(S),\qquad \pi_0=\gamma_0/\bar Z_0,\qquad d(S)=\log r(S)-\sum_b\log r(S\cap C_b),$$
and $q_\varphi\propto\gamma_0e^{\varphi d}$ for $\varphi\in[0,1]$. Then $q_0=\pi_0$, $q_1=\pi$, $Z=m(\emptyset)\bar Z_0\,\pi_0(e^d)$, and
$$M_n:=\max_{S\in\Omega}\frac{\pi(S)}{\pi_0(S)}=\frac{e^{\max d}}{\pi_0(e^d)}\in[1,\infty).$$
$M_n$ is the largest factor by which the start law under-weights a model. $\mu(f)$ is the mean of $f$ under $\mu$. Exact draws from $\pi_0$ are made by the backward sampler of Lemma 0 (§1.3).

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

### 1.3 Explicit formulas and definitions

**Standardised data.** Each retained predictor column and the response are centred and divided by their sample standard deviation (divisor $n-1$). So every retained column $x_j$ and the response $y$ have mean zero and squared norm $n-1$. For $S\in\Omega$, $X_S$ is the $n\times\lvert S\rvert$ matrix of the columns in $S$.

**Score.** Let $a_0=b_0=0.01$ and $\nu=a_0+n/2$. For $S\in\Omega$ put $G_S=X_S^\top X_S$, $z_S=X_S^\top y$, $H_S=I+(n+1)G_S$, and
$$m(S)=\frac{(2b_0)^{a_0}\,\Gamma(\nu)}{\pi^{n/2}\,\Gamma(a_0)}\Big(\frac{\det(I+G_S)}{\det H_S}\Big)^{1/2}\big(2b_0+Q_S\big)^{-\nu},\qquad Q_S:=y^\top y-n\,z_S^\top H_S^{-1}z_S .$$
In this display only, $\pi=3.14\ldots$. For $S=\emptyset$ the determinants are one and $Q_\emptyset=y^\top y$.

**Prior.** With $w(k)=\{2\binom{2p-1}{k}\}^{-1}$,
$$\varpi(S)=\frac{w(\lvert S\rvert)}{\sum_{k=0}^{K}\binom pk\,w(k)},\qquad S\in\Omega .$$

**Blocks, graph, $B$.** The blocks $C_1,\dots,C_J$ partition $[p]$. The neighbourhoods $N(\cdot)$ form a symmetric graph on $[p]$: $l\in N(j)$ if and only if $j\in N(l)$, and $j\notin N(j)$. $B\ge0$ is an integer. All three are functions of the data only. In the method $B=\min(\lfloor\sqrt n\rfloor,\lfloor\sqrt p\rfloor,16)$; the proof allows any $B$, any partition and any symmetric graph.

**Lemma 0 (the backward sampler draws from $\pi_0$).** For each block let $e_b(j):=\sum_{U\subseteq C_b,\lvert U\rvert=j}r(U)$ for $0\le j\le\min(\lvert C_b\rvert,K)$ and $e_b(j):=0$ otherwise. Let $F_0(k):=\mathbf 1\{k=0\}$ and $F_b(k):=\sum_je_b(j)F_{b-1}(k-j)$ for $b=1,\dots,J$ and $0\le k\le K$, with entries out of range equal to zero. The **backward sampler**
- (i) draws a size $k\in\{0,\dots,K\}$ with probability $w(k)F_J(k)/D_0$, where $D_0:=\sum_{k\le K}w(k)F_J(k)$;
- (ii) sets $s_J=k$ and, for $b=J,\dots,1$, draws $j_b$ with probability $e_b(j_b)F_{b-1}(s_b-j_b)/F_b(s_b)$ and sets $s_{b-1}=s_b-j_b$;
- (iii) for each $b$ draws $U_b\subseteq C_b$ of size $j_b$ with probability $r(U_b)/e_b(j_b)$;

and returns $S=\bigcup_bU_b$. Then every probability used has a positive denominator, $D_0/\sum_{k\le K}\binom pkw(k)=\bar Z_0$, and $\mathbb P(S=s)=\pi_0(s)$ for every $s\in\Omega$. (Proof in §3.2.)

**Rounds and records.** The $m_\ast:=p+B+2$ steps of a round carry the labels Gibbs $1,\dots,$ Gibbs $p$, uniform swap, neighbour swap $1,\dots,B$, independence. A round at temperature $\varphi$ from $x\in\Omega$ draws an order $\sigma$, a bijection from positions $1,\dots,m_\ast$ to labels, uniformly among the $m_\ast!$ orders whatever $x$ is; sets $x_0=x$; and for $k=1,\dots,m_\ast$ draws $x_k$ from the kernel of step $\sigma(k)$ at $x_{k-1}$. Its **record** is $\rho=(\sigma,x_0,\dots,x_{m_\ast},\xi)$, where $\xi$ is the model proposed by its independence step. $\mathbf R_\varphi(x,\cdot)$ is the law of the record and $K_\varphi(x,\cdot)$ the law of the end state $x_{m_\ast}$.

**Definition 1 (island).** With the calibration fixed, the island performs the following operations in this order.
1. *Start.* For $i=1,\dots,N$: draw $X_0^i$ from $\pi_0$.
2. *Stage $t=1,\dots,T$.* (a) Evidence factor $N^{-1}\sum_lG_t(X_{t-1}^l)$. (b) For $i=1,\dots,N$: draw the ancestor $A_t^i$, equal to $k$ with probability $G_t(X_{t-1}^k)/\sum_lG_t(X_{t-1}^l)$. (c) For $i=1,\dots,N$: a round at $\xi_t$ from $X_{t-1}^{A_t^i}$, with record $\rho_t^i$. For $t<T$, $X_t^i$ is the end state of $\rho_t^i$.
3. *Terminal rounds.* For $s=1,\dots,L+4$, and within each $s$ for $i=1,\dots,N$: a round at temperature one from the end state of particle $i$'s previous round, with record $\rho_{T+s}^i$. Rounds $s\le L$ are burn-in; rounds $s=L+u$, $u=1,\dots,4$, are measured.

The **terminal record** of particle $i$ is $X_T^i:=(\rho_T^i,\rho_{T+1}^i,\dots,\rho_{T+L+4}^i)$, an element of a finite set $\mathfrak P$. $\mathbf K_T(x,\cdot)$ is the law on $\mathfrak P$ of the records of $L+5$ successive rounds at temperature one started at $x$. For a terminal record, $y_{u,j}$ is the state that enters the Gibbs-$j$ step of measured round $u$ (the entry at position $\sigma^{-1}(\text{Gibbs }j)-1$ of that round's path), and
$$h_j:=\frac14\sum_{u=1}^4o_j(y_{u,j},1),\qquad h_j:\mathfrak P\to[0,1].$$
Then
$$\hat Z_r=m(\emptyset)\bar Z_0\prod_{t=1}^T\frac1N\sum_{i=1}^NG_t(X_{t-1}^i),\qquad \widehat{\mathrm{PIP}}_{r,j}=\frac1N\sum_{i=1}^Nh_j(X_T^i).$$
The island makes $D=N(T+L+5)$ draws from $\pi_0$: the $N$ start draws and the proposal of each of its $N(T+L+4)$ rounds. The **scored set** $\mathcal S$ of the run is the set of models offered to its best-model record.

## 2. Assumptions

### 2.1 The twelve assumptions (ledger rows, verbatim, main `ae50b15d`)

| Row | Label | Exact text |
|---|---|---|
| L-11 | I1 | **(I1) Exact arithmetic.** Scores, tables, $\bar Z_0$, weights, probabilities, cumulative sums and comparisons are exact. |
| L-12 | I2 | **(I2) Ideal random numbers.** Each island reads an iid $U[0,1)$ stream. The streams are independent of the calibration. "Independent islands" means that the $R$ streams are independent; it is assumed only where stated. |
| L-13 | I3 | **(I3) Exact block sampling.** Every start draw and every independence proposal is one call of the backward sampler of Lemma 0, with fresh variates of its island's stream. Under (I1) and (I2) each call returns a model with law $\pi_0$, and successive calls within one island are independent. |
| L-14 | I4 | **(I4) Frozen calibration.** The grid, $N$, $L$ (and the blocks, tables and graph, which depend on the data only) are fixed before the final streams are read and are independent of them. |
| L-15 | I5 | **(I5) Uninterrupted final experiment.** The ideal run is continued through all bridge stages, terminal rounds and searches; no operation is skipped. |
| L-17 | D | The data are fixed and valid (finite, $n\ge3$, a non-constant response and at least one non-constant predictor; $p$ counts the retained predictors). |
| L-22 | S1 | **(S1) Multinomial resampling at every stage.** At every stage $t=1,\dots,T$, including the last, the evidence factor $N^{-1}\sum_lG_t(X_{t-1}^l)$ is computed first; then the $N$ ancestors are drawn independently with replacement, each equal to $k$ with probability $G_t(X_{t-1}^k)/\sum_lG_t(X_{t-1}^l)$. There is no resampling after stage $T$. |
| L-23 | S2 | **(S2) Independent moves.** Given the ancestors and the previous population, each slot is moved with fresh variates of its island's stream, by a kernel that depends only on that slot's own state and on the frozen settings. |
| L-24 | S3 | **(S3) The moves.** Let $\gamma_\varphi=\gamma_0e^{\varphi d}$ on $\Omega$ and $\gamma_\varphi=0$ outside. A round at temperature $\varphi$ applies the following $p+B+2$ steps, each once, in an order drawn uniformly among all orders without looking at the state. (i) Gibbs $j$, for each $j\in[p]$: move to $S\cup\{j\}$ with probability $o_j(S,\varphi)=\gamma_\varphi(S\cup\{j\})/\{\gamma_\varphi(S\cup\{j\})+\gamma_\varphi(S\setminus\{j\})\}$ and to $S\setminus\{j\}$ otherwise. (ii) Uniform swap: if $\lvert S\rvert\in\{0,p\}$ stay; otherwise draw $j$ uniformly in $S$ and $l$ uniformly outside $S$, propose $S'=S\setminus\{j\}\cup\{l\}$ and accept with probability $1\wedge\gamma_\varphi(S')/\gamma_\varphi(S)$. (iii) Neighbour swap, $B$ times, on a symmetric graph with neighbourhoods $N(\cdot)$: if $S=\emptyset$ stay; otherwise draw $j$ uniformly in $S$; if $N(j)\setminus S=\emptyset$ stay; otherwise draw $l$ uniformly in $N(j)\setminus S$, propose $S'=S\setminus\{j\}\cup\{l\}$ and accept with probability $1\wedge\dfrac{\gamma_\varphi(S')}{\gamma_\varphi(S)}\cdot\dfrac{\lvert N(j)\setminus S\rvert}{\lvert N(l)\setminus S'\rvert}$. (iv) Independence proposal: draw $S'$ from $\pi_0$ (I3) and accept with probability $1\wedge e^{\varphi[d(S')-d(S)]}$. |
| L-25 | S4 | **(S4) Recording before the draw.** In each of the four measured rounds, the Gibbs step of predictor $j$ records the conditional inclusion probability $o_j(\cdot,1)$ at the state it enters, before its draw. $\widehat{\mathrm{PIP}}_{r,j}$ is the mean of the $4N$ recordings of island $r$. |
| L-26 | S5 | **(S5) Scoring.** Every start draw and every independence proposal enters the scored set, also when the proposal is rejected or its score is reused. Every scored model lies in $\Omega$; the scored set may contain other models (block-table models, models inherited from the calibration, move candidates, search models). $\widehat{\mathrm{HPM}}$ is the $\succ$-largest scored model. |
| L-27 | S6 | **(S6) Time guard.** The guarded final call differs from the uninterrupted run only in that it may stop at a checkpoint. Checkpoints come after each bridge stage of each island and after each search. A checkpoint reads the clock and decides only whether to stop: it reads no variate and changes no particle, weight, evidence factor, recording or scored model. Under (I1), a call that returns with completed status was stopped at no checkpoint and has executed every operation of the uninterrupted run, with the same variates. |

Labels: D is row L-17. "Independent islands" is the last clause of (I2).

### 2.2 How the assumptions are read in the proof

A proof needs the assumptions as mathematical statements. The reading below is used throughout. It adds no condition on the data, on the laws of the algorithm or on the randomness. (M1) and (M3) restate rows. (M2) fixes how a draw with stated probabilities is made from the stream, in the terms of I1 (cumulative sums and comparisons) and I2 (the stream). The rows leave this implicit, and the paragraph 'Random calibration' presupposes it. The judge ruled it a reading (phase 2, round 1).

- **(M1) Streams.** On a probability space, island $r$ has a stream $U^r=(U^r_1,U^r_2,\dots)$ of iid $U[0,1)$ variables (I2). Nothing is assumed about the joint law of the $R$ streams unless "independent islands" is stated; then the $R$ streams are independent.
- **(M2) Operations and draws.** With the calibration $c$ fixed (I4), island $r$ performs the operations of Definition 1 in the stated order and skips none (I5). Each operation is a sequence of **elementary draws**, of the following kinds.
  - A call of the backward sampler (I3) makes at most $1+2J$ draws: the size draw, the block-size draws and the subset draws of Lemma 0.
  - An ancestor draw (S1).
  - The order of a round is drawn by $m_\ast-1$ draws, each uniform among the labels not yet placed (S3).
  - An elementary step (S3): one draw for a Gibbs step; for a swap, the draw of $j$, the draw of $l$ and the acceptance draw; for the independence step, a call of the backward sampler and the acceptance draw. A step that stays without a choice (S3 (ii), (iii)) makes no further draw.

  A draw has a kind and an input $x$. Both are functions of the results of the earlier draws of the same island, and so is the decision which draw comes next. The kind and the input fix a finite list of outcomes, taken in a fixed order $y=1,\dots,m$, and their stated probabilities $p_y(x,c)$ (Lemma 0, S1, S3), with cumulative sums $C_y(x,c):=p_1(x,c)+\dots+p_y(x,c)$, $C_0=0$, $C_m=1$. Every elementary draw is categorical. It reads one entry $u$ of $U^r$, the first unread one, and returns the outcome $y$ with $C_{y-1}(x,c)\le u<C_y(x,c)$ (I1, I2; "fresh variates of its island's stream": I3, S2). A draw with one possible outcome reads no entry. The list is fixed by the kind and the input; it may contain outcomes whose probability is zero at some calibrations, and it does not change with the calibration. So:
  - (i) the number of entries a draw reads, one or none, is a function of its kind and its input only, not of the calibration or of the values read; it is fixed before the draw, also where a probability reaches zero or one as the grid varies;
  - (ii) the result is obtained by comparing the entry read with the cumulative sums of the stated probabilities.
- **(M3) Nothing else enters.** The results of the draws of island $r$ depend on nothing but $U^r$, the data and the calibration: not on other islands, the scored set or a clock (S2: the kernel "depends only on that slot's own state and on the frozen settings"; S6).

**Consequences of (M2).** These are derived, not read.
- **(C1) Law.** If $u$ is $U[0,1)$, the draw returns $y$ with probability $C_y-C_{y-1}=p_y(x,c)$, the stated probability.
- **(C2) Fixed calibration.** For a fixed kind, input and calibration, the result is constant on each interval $[C_{y-1},C_y)$ of values of the entry read, so it is a Borel function of that entry.
- **(C3) Dependence on the grid.** Fix the number of stages $T$, a kind and an input $x$, and let the grid $\xi$ vary in $\mathsf G_T$ (§3.12). Each $C_y(x,\xi)$ is a continuous function of $\xi$. Indeed the probabilities of S1 are $e^{\Delta_td(x_k)}/\sum_le^{\Delta_td(x_l)}$, with a positive denominator; those of S3 are $o_j(S,\xi_t)$ and acceptance probabilities $1\wedge(\text{ratio})$, built from the positive continuous functions $\varphi\mapsto\gamma_\varphi(S)$ on $\Omega$; and those of Lemma 0 and of the order of a round do not depend on the grid. Hence $\{(\xi,u):C_{y-1}(x,\xi)\le u<C_y(x,\xi)\}$ is a Borel subset of $\mathsf G_T\times[0,1)$, and the result is a Borel function of $(\xi,u)$. This is the former (M4). It is used only in §3.12.
- **(C4) A bound on the number of draws.** For fixed $(T,N,L)$ the island makes at most $\bar\kappa=\bar\kappa(T,N,L)$ draws: at most $1+2J$ per call of the backward sampler, $N$ ancestor draws per stage, and at most $(m_\ast-1)+p+3+3B+(2+2J)$ per round, for $N$ start draws and $N(T+L+4)$ rounds. So it reads at most $\bar\kappa$ entries of its stream.

The recording (S4) and the scoring (S5) are deterministic functions of the results. The time guard (S6) is used only in §3.13.

## 3. Proof

**Conventions.** $M:=M_n$ and $c:=1/M$. Until §3.12 the data and the calibration are fixed. For a probability $\mu$ on a finite set and a function $g$, $\mu(g)=\sum_x\mu(x)g(x)$. For a kernel $P$, $Pg(x)=\sum_yP(x,y)g(y)$ and $\mu P(y)=\sum_x\mu(x)P(x,y)$. $\lVert g\rVert_\infty=\max\lvert g\rvert$. All results of one island at a fixed calibration take values in finite sets, so conditional expectations given their history are finite sums.

The elementary inequalities used without further comment are: Markov's inequality $\mathbb P(Y\ge a)\le\mathbb EY/a$ for $Y\ge0$, $a>0$ (from $a\mathbf 1\{Y\ge a\}\le Y$); the Cauchy–Schwarz inequality; the union bound; $1+w\le e^w$; and $(1-x)^D\le e^{-Dx}$ for $x\in[0,1]$.

### 3.1 Positive weights (from D)

**Lemma P.** For every $S\in\Omega$: $I+G_S$ and $H_S$ are positive definite, $Q_S\ge0$, and $0<m(S)<\infty$. Also $\varpi>0$, $\gamma_0>0$ and $\pi_0>0$ on $\Omega$, $\Omega$ is finite, and $1\le M_n<\infty$, with $M_n=1$ only if $\pi=\pi_0$.

*Proof.* $G_S$ is positive semidefinite, so $I+G_S$ and $H_S=I+(n+1)G_S$ are positive definite, also when $X_S$ is rank deficient. For $v\in\mathbb R^{\lvert S\rvert}$,
$$\lVert y-X_Sv\rVert^2+\frac{\lVert X_Sv\rVert^2+\lVert v\rVert^2}{n}=y^\top y-2v^\top z_S+\frac1n\,v^\top H_Sv ,$$
because $v^\top G_Sv+(v^\top G_Sv+v^\top v)/n=v^\top\{(n+1)G_S+I\}v/n$. The right side is minimal at $v=nH_S^{-1}z_S$, where it equals $y^\top y-n\,z_S^\top H_S^{-1}z_S=Q_S$. The left side is nonnegative, so $Q_S\ge0$ and $2b_0+Q_S>0$. The determinants are positive and finite, so $0<m(S)<\infty$. Valid data (D) make the standardisation and these formulas well defined. $w(k)>0$ gives $\varpi>0$; $r(U)=m(U)/m(\emptyset)>0$ gives $\gamma_0>0$ and $\pi_0>0$. $\Omega$ is a set of subsets of $[p]$. $M_n<\infty$ because $\pi_0>0$ on a finite set; $M_n\ge1$ because $\pi$ and $\pi_0$ both sum to one, with equality only if they coincide. $\square$

The identities of §1.1 follow: $\gamma_0e^{d}=\varpi\,r$, so $q_1=\pi$, $\sum_\Omega\gamma_0e^d=Z/m(\emptyset)$, hence $Z=m(\emptyset)\bar Z_0\pi_0(e^d)$ and
$$\frac{\pi(S)}{\pi_0(S)}=\frac{e^{d(S)}}{\pi_0(e^d)},\qquad M_n=\frac{e^{b}}{\pi_0(e^d)},\qquad b:=\max_\Omega d. \tag{3.1}$$

### 3.2 Proof of Lemma 0

By induction on $b$, $F_b(k)$ is the sum of $\prod_{b'\le b}r(U_{b'})$ over all choices $U_{b'}\subseteq C_{b'}$, $b'\le b$, with total size $k$: split on the size $j$ of the last block, which gives $e_b(j)F_{b-1}(k-j)$. Each such subset has size at most $k\le K$. So $F_J(k)=\sum_{\lvert S\rvert=k}\prod_br(S\cap C_b)$ and
$$D_0=\sum_{S\in\Omega}w(\lvert S\rvert)\prod_br(S\cap C_b)=\bar Z_0\sum_{k\le K}\binom pkw(k).$$
All $r>0$ (Lemma P). So $D_0>0$; $e_b(j)>0$ for $0\le j\le\min(\lvert C_b\rvert,K)$; and $F_b(s_b)>0$ at every value $s_b$ that the sampler reaches with positive probability, because a value drawn with positive probability has a positive numerator $w(k)F_J(k)$ or $e_{b+1}(j)F_b(s_b)$. The probability of the outcome $(k,(j_b),(U_b))$ is
$$\frac{w(k)F_J(k)}{D_0}\prod_{b=1}^J\frac{e_b(j_b)F_{b-1}(s_{b-1})}{F_b(s_b)}\prod_{b=1}^J\frac{r(U_b)}{e_b(j_b)}=\frac{w(k)\,F_0(s_0)\prod_br(U_b)}{D_0},$$
because the $F_b$ telescope ($s_J=k$) and the $e_b$ cancel. $F_0(s_0)=\mathbf 1\{s_0=0\}$ forces $\sum_bj_b=k$. Each $s\in\Omega$ arises from exactly one outcome, namely $k=\lvert s\rvert$, $U_b=s\cap C_b$, $j_b=\lvert U_b\rvert$. For it the right side is $w(\lvert s\rvert)\prod_br(s\cap C_b)/D_0=\gamma_0(s)/\bar Z_0=\pi_0(s)$. $\square$

### 3.3 Fresh variates, freezing, product structure

Let $U_1,U_2,\dots$ be iid $U[0,1)$ and $\mathcal G_n=\sigma(U_1,\dots,U_n)$, $\mathcal G_0$ trivial. A **stopping index** is a random variable $\tau$ with values in $\{0,1,2,\dots\}$ such that $\{\tau=n\}\in\mathcal G_n$ for every $n$; $\mathcal G_\tau$ is the collection of events $A$ with $A\cap\{\tau=n\}\in\mathcal G_n$ for every $n$.

**Lemma 1.**
- (a) *Fresh variates.* If $\tau$ is a stopping index, then for every $k\ge1$ the variables $U_{\tau+1},\dots,U_{\tau+k}$ are iid $U[0,1)$ and independent of $\mathcal G_\tau$.
- (b) *Freezing.* Let $X$ and $Y$ be independent random elements of measurable spaces, and let $g$ be a bounded function of $(x,y)$, measurable for the product $\sigma$-field. Then $\bar g(x):=\mathbb E\,g(x,Y)$ is measurable, and $\mathbb E[g(X,Y)\mathbf 1_C(X)]=\mathbb E[\bar g(X)\mathbf 1_C(X)]$ for every measurable set $C$. That is, $\mathbb E[g(X,Y)\mid X]=\bar g(X)$ almost surely.
- (c) *Product structure.* Under (M1)–(M2) let $Y_1,Y_2,\dots,Y_{\bar\kappa}$ be the results of the elementary draws of one island in the order of execution, padded to the fixed number $\bar\kappa$ of (C4): a draw that is not made has a fixed result and reads no entry. Let $x_i$ be the input of draw $i$. For every $i$ and every outcome $y$, given the results of draws $1,\dots,i-1$ the probability that $Y_i=y$ is the probability stated for that draw at input $x_i$. Consequently the joint law of the results of the operations of Definition 1 is the product, in the order of execution, of their kernels: $\pi_0$ for a start draw, the probabilities of step 2(b) for an ancestor, and $\mathbf R_\varphi(x,\cdot)$ for a round at $\varphi$ from $x$.

*Proof.* (a) Let $A\in\mathcal G_\tau$ and $E\subseteq[0,1)^k$ Borel. $A\cap\{\tau=n\}\in\mathcal G_n$ is independent of $(U_{n+1},\dots,U_{n+k})$, so
$$\mathbb P\big(A\cap\{(U_{\tau+1},\dots,U_{\tau+k})\in E\}\big)=\sum_n\mathbb P(A\cap\{\tau=n\})\,\lambda^k(E)=\mathbb P(A)\,\lambda^k(E),$$
with $\lambda^k$ Lebesgue measure on $[0,1)^k$.

(b) Let $P_X$ and $P_Y$ be the laws of $X$ and $Y$. By independence $\mathbb P(X\in A,Y\in B)=P_X(A)P_Y(B)$ for measurable $A,B$; so the law of $(X,Y)$ on the product $\sigma$-field is the product measure, by the uniqueness in Durrett's Theorem 1.7.1 (p. 38) (citation V2, §6). The function $g(x,y)\mathbf 1_C(x)$ is bounded, hence integrable for this probability measure. Fubini's theorem (citation V1, §6) gives that $\bar g$ is measurable and
$$\mathbb E[g(X,Y)\mathbf 1_C(X)]=\int_C\int g(x,y)\,P_Y(dy)\,P_X(dx)=\mathbb E[\bar g(X)\mathbf 1_C(X)].$$
This is the defining property of the conditional expectation. Durrett's Example 4.1.7 states the same conclusion.

(c) Let $\tau_i$ be the number of entries of the stream read before draw $i$ ($\tau_1=0$). By induction $\tau_i$ is a stopping index and $Y_1,\dots,Y_{i-1}$ are $\mathcal G_{\tau_i}$-measurable. Indeed the kind and the input $x_{i-1}$ of draw $i-1$ are functions of $Y_1,\dots,Y_{i-2}$; the number of entries it reads, one or none, is a function of them ((M2)(i)); and if it reads one, $Y_{i-1}$ is a Borel function of $U_{\tau_{i-1}+1}$ on each event where the kind and the input are fixed (C2). So $\{\tau_i=n\}$ and the value of $Y_{i-1}$ on it are decided by $U_1,\dots,U_n$. Now take draw $i$. Its kind and its input $x_i$ are $\mathcal G_{\tau_i}$-measurable with finitely many values. If it reads no entry, its result is the single outcome, of stated probability one. If it reads one, then for $A\in\mathcal G_{\tau_i}$, summing over the values $(k,x)$ of the kind and the input and using (a) with one entry and the Borel set $[C_{y-1}(x,c),C_y(x,c))$,
$$\mathbb P(A\cap\{Y_i=y\})=\sum_{(k,x)}\mathbb P\big(A\cap\{\text{kind}_i=k,\ x_i=x\}\big)\,\big\{C_y(x,c)-C_{y-1}(x,c)\big\},$$
and the last factor is the stated probability (C1). This is the first claim. Multiplying the conditional probabilities gives the joint law of $(Y_1,\dots,Y_{\bar\kappa})$ as the product of the stated probabilities. Grouping the draws of one call of the backward sampler gives $\pi_0$ (Lemma 0, with Lemma P for the positive denominators). Grouping the draws of the order and of the $m_\ast$ steps of one round gives $\mathbf R_\varphi(x,\cdot)$ by its definition in §1.3: the $m_\ast-1$ draws of the order give each of the $m_\ast!$ orders the probability $1/m_\ast!$, and the independence step contains one call of the backward sampler (S3 (iv), I3). $\square$

### 3.4 Structure of one island

One island is fixed in §§3.4–3.8, with the calibration fixed. Let $\mathcal F_{-1}$ be trivial. For $0\le t<T$ let $\mathcal F_t$ be generated by the results of all operations of this island up to the end of the stage-$t$ rounds (for $t=0$: the start draws), and let $\mathcal F_T$ be generated by all its operations. Put $\mathsf K_t:=K_{\xi_t}$ for $t<T$ and $\mathsf K_T:=\mathbf K_T$.

**Lemma 2 (structure).**
- (P1) $X_0^1,\dots,X_0^N$ are iid $\pi_0$.
- (P2) For $1\le t\le T$, given $\mathcal F_{t-1}$ the variables $X_t^1,\dots,X_t^N$ are iid with law
$$\Phi_t:=\sum_{k=1}^N\frac{G_t(X_{t-1}^k)}{\sum_lG_t(X_{t-1}^l)}\,\mathsf K_t(X_{t-1}^k,\cdot).$$
- (P3) The $D=N(T+L+5)$ draws from $\pi_0$ of the island are iid $\pi_0$.

*Proof.* By Lemma 1(c) the joint law of the results is the product, in the order of execution, of the kernels of the operations. (P1) is the product of the $N$ start kernels (I3).

(P2), $t<T$. The stage-$t$ operations are $A_t^1,\dots,A_t^N$ (S1) and then the rounds $\rho_t^1,\dots,\rho_t^N$; the round of slot $i$ has input $X_{t-1}^{A_t^i}$ only (S2). With $w_k=G_t(X_{t-1}^k)/\sum_lG_t(X_{t-1}^l)$, the joint conditional probability of $(a_i,\rho_i)_{i\le N}$ given $\mathcal F_{t-1}$ is
$$\prod_iw_{a_i}\cdot\prod_i\mathbf R_{\xi_t}(X_{t-1}^{a_i},\rho_i)=\prod_i\big[w_{a_i}\mathbf R_{\xi_t}(X_{t-1}^{a_i},\rho_i)\big],$$
a product over $i$ of one $\mathcal F_{t-1}$-measurable law. So the pairs $(A_t^i,\rho_t^i)$ are conditionally iid, and $X_t^i$, the end state of $\rho_t^i$, has conditional law $\sum_kw_kK_{\xi_t}(X_{t-1}^k,\cdot)$.

(P2), $t=T$. The operations after $\mathcal F_{T-1}$ are $A_T^{1:N}$ and then, for $s=0,\dots,L+4$ and $i=1,\dots,N$, the round $\rho_{T+s}^i$, whose input is the end state of $\rho_{T+s-1}^i$ (for $s=0$: $X_{T-1}^{A_T^i}$), a quantity of slot $i$ only. The joint conditional probability is the product of all these kernels; regrouped by slot it is $\prod_i\big[w_{a_i}\prod_{s=0}^{L+4}\mathbf R_1(\mathrm{end}(\rho^i_{T+s-1}),\rho^i_{T+s})\big]$. The bracket summed over $a_i$ is $\sum_kw_k\mathbf K_T(X_{T-1}^k,\cdot)$. So the terminal records are conditionally iid with law $\Phi_T$. The interleaving of the particles in the order of execution does not matter.

(P3) Order the $D$ calls of the backward sampler by execution. The $k$-th call belongs to a fixed operation (a start draw or a fixed round), each round containing exactly one call (S3 (iv)). By Lemma 1(c), given the results of all earlier elementary draws, which include the earlier calls, its result has law $\pi_0$. So $\mathbb P(\text{draws}=(s_1,\dots,s_D))=\prod_k\pi_0(s_k)$. $\square$

### 3.5 Invariance and the recording

**Lemma 3 (the moves are reversible).** For every $\varphi\in[0,1]$, each elementary step of S3 is a Markov kernel on $\Omega$ that is reversible with respect to $q_\varphi$. Hence it leaves $q_\varphi$ invariant, and $q_\varphi K_\varphi=q_\varphi$.

*Proof.* Write $\gamma=\gamma_\varphi$; $\gamma>0$ on $\Omega$ (Lemma P) and $q_\varphi=\gamma/\sum_\Omega\gamma$. A kernel $P$ is reversible if $\gamma(S)P(S,S')=\gamma(S')P(S',S)$ for all $S\ne S'$; summing over $S$ then gives $q_\varphi P=q_\varphi$.

*Gibbs $j$.* Let $S^+=S\cup\{j\}$ and $S^-=S\setminus\{j\}$. $S^-\in\Omega$, so the denominator of $o_j$ is positive. If $S^+\notin\Omega$ then $\gamma(S^+)=0$, $o_j=0$ and the step stays at $S^-=S$. If $S^+\in\Omega$, the step connects only $S^+$ and $S^-$, and $\gamma(S^+)\cdot\frac{\gamma(S^-)}{\gamma(S^+)+\gamma(S^-)}=\gamma(S^-)\cdot\frac{\gamma(S^+)}{\gamma(S^+)+\gamma(S^-)}$.

*Metropolis–Hastings steps.* Suppose a step proposes $S'\ne S$ with probability $\kappa(S,S')$, with $\kappa(S,S')>0$ if and only if $\kappa(S',S)>0$, and accepts with probability $1\wedge\frac{\gamma(S')\kappa(S',S)}{\gamma(S)\kappa(S,S')}$. Then $\gamma(S)P(S,S')=\gamma(S)\kappa(S,S')\wedge\gamma(S')\kappa(S',S)$, which is symmetric. In both swaps $S'$ has the size of $S$, so $S'\in\Omega$, and the pair $(j,l)$ is determined by $(S,S')$: $\{j\}=S\setminus S'$, $\{l\}=S'\setminus S$.
- Uniform swap. If $\lvert S\rvert=k\notin\{0,p\}$: $\kappa(S,S')=\frac1{k(p-k)}=\kappa(S',S)$, and the ratio is $\gamma(S')/\gamma(S)$, as in S3 (ii).
- Neighbour swap. $\kappa(S,S')=\frac1k\cdot\frac1{\lvert N(j)\setminus S\rvert}$ if $l\in N(j)$, and $0$ otherwise. The reverse move from $S'$ picks $l$ with probability $1/k$ and then $j$ in $N(l)\setminus S'$. If $l\in N(j)$ then $j\in N(l)$ by symmetry of the graph, and $j\notin S'$, so $\kappa(S',S)=\frac1k\cdot\frac1{\lvert N(l)\setminus S'\rvert}>0$. If $l\notin N(j)$ then $j\notin N(l)$ and both are zero. The ratio is $\frac{\gamma(S')}{\gamma(S)}\cdot\frac{\lvert N(j)\setminus S\rvert}{\lvert N(l)\setminus S'\rvert}$, as in S3 (iii).
- Independence. $\kappa(S,S')=\pi_0(S')>0$ (I3), and $\frac{\gamma(S')\pi_0(S)}{\gamma(S)\pi_0(S')}=e^{\varphi[d(S')-d(S)]}$ because $\gamma=\gamma_0e^{\varphi d}$ and $\pi_0\propto\gamma_0$, as in S3 (iv).

Finally $K_\varphi=\frac1{m_\ast!}\sum_\sigma P_{\sigma(1)}\cdots P_{\sigma(m_\ast)}$, a mixture of products of $q_\varphi$-invariant kernels. $\square$

**Lemma 4 (stationary rounds and the recording).** Let $x_0\sim\pi$, run $L+5$ rounds at temperature one from $x_0$, and let $\bar\pi:=\pi\mathbf K_T$ be the law of their records on $\mathfrak P$. Then:
- (a) for every round and every label, the state that enters the step with that label has law $\pi$;
- (b) $\pi\big(o_j(\cdot,1)\big)=\mathrm{PIP}_j$ for every $j$;
- (c) $\bar\pi(h_j)=\mathrm{PIP}_j$ for every $j$.

*Proof.* (a) In the first round the order $\sigma$ is drawn uniformly whatever $x_0$ is (S3), so $\sigma$ and $x_0$ are independent. Given $\sigma$, $x_0\sim\pi$ and $x_1,\dots,x_{m_\ast}$ is a Markov chain with the kernels of steps $\sigma(1),\dots,\sigma(m_\ast)$, each $\pi$-invariant at $\varphi=1$ (Lemma 3, $q_1=\pi$). So given $\sigma$ every $x_k$ has law $\pi$, in particular the one at position $\sigma^{-1}(\ell)-1$, which is a function of $\sigma$; averaging over $\sigma$ keeps the law $\pi$. The end state has law $\pi$ too, and the order of the next round is drawn independently of everything before. Induction over the rounds.

(b) Group $\Omega$ into the pairs $\{S^+,S^-\}$ that differ in $j$ only, $S^-\not\ni j$. If $S^+\in\Omega$, both states have $o_j(\cdot,1)=\pi(S^+)/\{\pi(S^+)+\pi(S^-)\}$ and the pair contributes $\pi(S^+)$ to $\pi(o_j)$. If $S^+\notin\Omega$, then $o_j(S^-,1)=0$ and the pair contributes $0$. Every $S\ni j$ in $\Omega$ is the $S^+$ of exactly one pair of the first kind. So $\pi(o_j)=\sum_{S\ni j}\pi(S)=\mathrm{PIP}_j$.

(c) By (a), each $y_{u,j}$ has law $\pi$ under $\bar\pi$ (S4 places the recording at the state that enters the step). By (b), $\bar\pi(h_j)=\frac14\sum_u\pi(o_j)=\mathrm{PIP}_j$. $\square$

### 3.6 Rescaling, exact values, martingale decomposition

Put $\Delta_t=\xi_t-\xi_{t-1}$, so $\sum_t\Delta_t=1$, and $\bar G_t:=e^{\Delta_t(d-b)}=e^{-\Delta_tb}G_t\in(0,1]$. Let $\eta_t:=N^{-1}\sum_i\delta_{X_t^i}$ for $0\le t\le T$, and
$$z_0:=1,\qquad z_t:=\prod_{s=1}^t\eta_{s-1}(\bar G_s)\in(0,1].$$
Then $\hat Z_r=m(\emptyset)\bar Z_0\,e^b\,z_T$, and with $Z=m(\emptyset)\bar Z_0\pi_0(e^d)$ and (3.1),
$$W_r=\frac{\hat Z_r}{Z}=\frac{e^bz_T}{\pi_0(e^d)}=M\,z_T=\frac{z_T}{c}. \tag{3.2}$$
The ancestor probabilities are unchanged if $G_t$ is replaced by $\bar G_t$. Let $E_t:=\Omega$ for $t<T$ and $E_T:=\mathfrak P$. For $1\le t\le T$ and $g:E_t\to\mathbb R$ let
$$Q_tg:=\bar G_t\cdot\mathsf K_tg,$$
a function on $\Omega$. For $0\le s\le T$ and $g:E_s\to\mathbb R$ put $\Gamma_s(g):=\pi_0Q_1\cdots Q_s\,g$ ($\Gamma_0=\pi_0$) and $\zeta_s:=\Gamma_s(1)$. By (P2), for $t\ge1$,
$$\Phi_t(g)=\frac{\eta_{t-1}(Q_tg)}{\eta_{t-1}(\bar G_t)};\qquad\text{put also }\Phi_0:=\pi_0. \tag{3.3}$$

**Lemma 5 (exact values).** Let $\mu_t:=q_{\xi_t}$ for $t<T$ and $\mu_T:=\bar\pi$. For every $0\le t\le T$ and $g:E_t\to\mathbb R$,
$$\Gamma_t(g)=\zeta_t\,\mu_t(g),\qquad \zeta_t=e^{-\xi_tb}\,\frac{\sum_\Omega\gamma_{\xi_t}}{\bar Z_0}\in(0,1],\qquad \zeta_T=c .$$
In particular $\Gamma_T(1)=c$ and $\Gamma_T(h_j)=c\,\mathrm{PIP}_j$.

*Proof.* Induction on $t$. For $t=0$: $\Gamma_0=\pi_0=q_0$, $\zeta_0=1$. For $t\ge1$ and $x\in\Omega$, with $\bar Z_\varphi:=\sum_\Omega\gamma_\varphi$,
$$q_{\xi_{t-1}}(x)\bar G_t(x)=\frac{\gamma_0(x)e^{\xi_{t-1}d(x)}e^{\Delta_t(d(x)-b)}}{\bar Z_{\xi_{t-1}}}=\frac{e^{-\Delta_tb}\bar Z_{\xi_t}}{\bar Z_{\xi_{t-1}}}\,q_{\xi_t}(x).$$
Hence $\Gamma_t(g)=\Gamma_{t-1}(\bar G_t\mathsf K_tg)=\zeta_{t-1}q_{\xi_{t-1}}(\bar G_t\mathsf K_tg)=\zeta_{t-1}\frac{e^{-\Delta_tb}\bar Z_{\xi_t}}{\bar Z_{\xi_{t-1}}}\,(q_{\xi_t}\mathsf K_t)(g)$. For $t<T$, $q_{\xi_t}K_{\xi_t}=q_{\xi_t}$ (Lemma 3). For $t=T$, $q_1\mathbf K_T=\pi\mathbf K_T=\bar\pi$. This gives the formula for $\zeta_t$ and $\Gamma_t=\zeta_t\mu_t$. At $t=T$: $\zeta_T=e^{-b}\bar Z_1/\bar Z_0=e^{-b}\pi_0(e^d)=1/M$ by (3.1). $\zeta_t\le1$ because $\bar G\le1$. The last claim is Lemma 4(c). $\square$

No rate of mixing is used: only that the round at $\xi_t$ preserves $q_{\xi_t}$ and that the grid is fixed (I4).

**Backward functions.** Fix a horizon $0\le s\le T$ and $g:E_s\to\mathbb R$. Put $H_s:=g$ and $H_{t-1}:=Q_tH_t$ for $t=s,\dots,1$. Then $H_t$ is a function on $E_t$ and $\Gamma_t(H_t)=\Gamma_s(g)$ for all $t\le s$. Since $\mathsf K_t$ averages and $\bar G_t\in(0,1]$ multiplies,
$$\lVert H_t\rVert_\infty\le\lVert g\rVert_\infty;\qquad\text{if }l\le g\le u\text{ with }l\le0\le u,\text{ then }l\le H_t\le u\text{ for all }t\le s. \tag{3.4}$$
(For $v\in[l,u]$ and $a\in(0,1]$: $av\in[0,v]$ if $v\ge0$ and $av\in[v,0]$ if $v<0$.) $H_t$ is linear in $g$. When several functions are in play the dependence is written $H_t^g$.

**Lemma 6 (decomposition).** For every horizon $s$ and $g:E_s\to\mathbb R$, with $H_t$ as above and
$$U_t:=z_t\,(\eta_t-\Phi_t)(H_t)=\frac{z_t}N\sum_{i=1}^N\big\{H_t(X_t^i)-\Phi_t(H_t)\big\},\qquad 0\le t\le s,$$
- (a) $z_s\eta_s(g)-\Gamma_s(g)=\sum_{t=0}^sU_t$;
- (b) $z_t$ and $\Phi_t$ are $\mathcal F_{t-1}$-measurable, $U_t$ is $\mathcal F_t$-measurable, and given $\mathcal F_{t-1}$ the $N$ terms $H_t(X_t^i)-\Phi_t(H_t)$ are iid with mean zero;
- (c) $\mathbb E[U_t\mid\mathcal F_{t-1}]=0$, $\mathbb E[U_tU_{t'}]=0$ for $t\ne t'$, and $\mathbb E[U_t^2\mid\mathcal F_{t-1}]=\dfrac{z_t^2}N\big\{\Phi_t(H_t^2)-\Phi_t(H_t)^2\big\}$;
- (d) $m_t:=z_t\Phi_t(H_t)$ satisfies $m_0=\Gamma_s(g)$ and $m_t=z_{t-1}\eta_{t-1}(H_{t-1})=\Gamma_s(g)+\sum_{r<t}U_r$ for $1\le t\le s$.

*Proof.* For $t\ge1$, by (3.3),
$$z_t\Phi_t(H_t)=z_{t-1}\eta_{t-1}(\bar G_t)\cdot\frac{\eta_{t-1}(Q_tH_t)}{\eta_{t-1}(\bar G_t)}=z_{t-1}\eta_{t-1}(H_{t-1}), \tag{3.5}$$
and $z_0\Phi_0(H_0)=\pi_0(H_0)=\Gamma_s(g)$. So $\sum_{t=0}^sU_t=\sum_{t=0}^s\{z_t\eta_t(H_t)-z_t\Phi_t(H_t)\}$ telescopes to $z_s\eta_s(H_s)-\Gamma_s(g)$. This is (a), and (d) is the same sum stopped at $t-1$. (b) is Lemma 2 (P1), (P2): $z_t$ and $\Phi_t$ are functions of $X_0,\dots,X_{t-1}$. (c) follows from (b); for $t'<t$, $\mathbb E[U_{t'}U_t]=\mathbb E\big[U_{t'}\mathbb E[U_t\mid\mathcal F_{t-1}]\big]=0$. $\square$

### 3.7 Part 1

Take $s=T$. With $g=1$: $z_T\eta_T(1)=z_T$, and Lemma 6(a), (c) with Lemma 5 give $\mathbb E\,z_T=\Gamma_T(1)=c$; by (3.2), $\mathbb EW_r=1$. With $g=h_j$: $z_T\eta_T(h_j)=z_T\widehat{\mathrm{PIP}}_{r,j}$ and $\mathbb E[z_T\widehat{\mathrm{PIP}}_{r,j}]=\Gamma_T(h_j)=c\,\mathrm{PIP}_j$; divide by $c$. These expectations are over the complete run of the island (I5). Linearity gives $\mathbb EW=1$ with any dependence between islands. Since $\hat Z>0$, Markov's inequality gives $\mathbb P(a\hat Z>Z)=\mathbb P(W>1/a)\le a\,\mathbb EW=a$. By (3.2) and $0<z_T\le1$, $0<W_r\le M$, and $W$ is a mean of such variables. $\square$

### 3.8 Part 2

**Variance.** Take $s=T$, $g=1$. By (3.4), $0\le H_t\le1$. Since $H_T=1$, $U_T=0$. By Lemma 6(a), (c), $\operatorname{Var}(z_T)=\sum_{t=0}^{T-1}\mathbb E\,U_t^2$. For $t\le T-1$, using $0<z_t\le1$ and $0\le H_t\le1$ (so $z_t^2H_t^2\le z_tH_t$) in Lemma 6(c),
$$N\,\mathbb E[U_t^2\mid\mathcal F_{t-1}]=z_t^2\Phi_t(H_t^2)-m_t^2\le z_t\Phi_t(H_t)-m_t^2=m_t-m_t^2 .$$
Put $A_t:=\sum_{r<t}\mathbb E\,U_r^2$, $A_0=0$. By Lemma 6(d) and Lemma 5, $m_t=c+\sum_{r<t}U_r$, so $\mathbb Em_t=c$ and $\mathbb Em_t^2=c^2+A_t$. Taking expectations,
$$N\,\mathbb E\,U_t^2\le c(1-c)-A_t,\qquad A_{t+1}\le(1-1/N)A_t+c(1-c)/N .$$
By induction $A_t\le c(1-c)\{1-(1-1/N)^t\}$. Since $\operatorname{Var}(z_T)=A_T$, division by $c^2$ gives
$$\operatorname{Var}(W_r)\le(M-1)\{1-(1-1/N)^T\}=V,$$
and $1-(1-1/N)^T=N^{-1}\sum_{t=0}^{T-1}(1-1/N)^t\le\min\{1,T/N\}$. *Pooled.* $W$ is the mean of $R$ variables with variance at most $V$; by the Cauchy–Schwarz inequality the standard deviation of a mean is at most the largest standard deviation, so $\operatorname{Var}(W)\le V$. For independent islands, each $W_r$ is a function of the stream of its island (M3), the $W_r$ are independent, and the variances add: $\operatorname{Var}(W)\le V/R$.

**Lemma 7 (Hoeffding's lemma).** Let $Y$ take finitely many values, all in $[l,u]$. Then $\mathbb E\,e^{\lambda(Y-\mathbb EY)}\le e^{\lambda^2(u-l)^2/8}$ for all real $\lambda$.

*Proof.* Let $\psi(\lambda)=\log\mathbb E\,e^{\lambda(Y-\mathbb EY)}$, a smooth function. $\psi(0)=\psi'(0)=0$, and $\psi''(\lambda)$ is the variance of $Y$ under the law with weights proportional to $e^{\lambda y}\,\mathbb P(Y=y)$, a law on $[l,u]$. A variance is at most the mean square distance from $\frac{l+u}2$, which is at most $(u-l)^2/4$. Taylor's formula with remainder gives $\psi(\lambda)\le\lambda^2(u-l)^2/8$. $\square$

**Lemma 8 (Hoeffding tails).** Let $f:\mathfrak P\to[l,u]$ with $l\le0\le u$ and $u-l\le1$. Then for every real $\lambda$ and every $v>0$,
$$\mathbb E\,e^{\lambda\{z_T\eta_T(f)-\Gamma_T(f)\}}\le e^{(T+1)\lambda^2/(8N)},\qquad \mathbb P\big(\pm\{z_T\eta_T(f)-\Gamma_T(f)\}\ge v\big)\le e^{-2Nv^2/(T+1)} .$$
If $U_T=0$, as for $f=1$, then $T+1$ can be replaced by $T$.

*Proof.* Take $s=T$, $g=f$. By (3.4) every $H_t$ has values in $[l,u]$. By Lemma 6(b), given $\mathcal F_{t-1}$ the variable $\lambda U_t$ is a sum of $N$ independent centred terms, each equal to $\lambda z_t/N$ times a variable with values in an interval of length at most one. Lemma 7 and $z_t\le1$ give
$$\mathbb E\big[e^{\lambda U_t}\mid\mathcal F_{t-1}\big]\le\exp\Big\{N\cdot\frac{\lambda^2z_t^2}{8N^2}\Big\}\le e^{\lambda^2/(8N)} .$$
Since $U_0,\dots,U_{t-1}$ are $\mathcal F_{t-1}$-measurable, $\mathbb E\,e^{\lambda\sum_{r\le t}U_r}\le e^{\lambda^2/(8N)}\,\mathbb E\,e^{\lambda\sum_{r<t}U_r}$, and by induction $\mathbb E\,e^{\lambda\sum_{t=0}^TU_t}\le e^{(T+1)\lambda^2/(8N)}$, with $T$ factors if $U_T=0$. Lemma 6(a) gives the first claim. For $\lambda>0$, Markov's inequality gives $\mathbb P(\sum_tU_t\ge v)\le\exp\{-\lambda v+(T+1)\lambda^2/(8N)\}$, which is $e^{-2Nv^2/(T+1)}$ at $\lambda=4Nv/(T+1)$. The lower tail is the same computation with $-\lambda$. $\square$

**First tail of part 2.** With $f=1$: $z_T\eta_T(1)-\Gamma_T(1)=z_T-c$ and $U_T=0$, so $\mathbb P(\lvert z_T-c\rvert\ge v)\le2e^{-2Nv^2/T}$. By (3.2), $\lvert W_r-1\rvert=\lvert z_T-c\rvert M$, which gives $\mathbb P(\lvert W_r-1\rvert\ge Mv)\le2e^{-2Nv^2/T}$.

*Pooled, independent islands.* Let $z_T^{(r)}$ be the value of island $r$ and $\bar z:=R^{-1}\sum_rz_T^{(r)}$, so $W-1=M(\bar z-c)$. The $z_T^{(r)}$ are independent, and by Lemma 8 with $f=1$ each satisfies $\mathbb E\,e^{\lambda(z_T^{(r)}-c)}\le e^{T\lambda^2/(8N)}$ for every real $\lambda$. Hence
$$\mathbb E\,e^{\lambda(\bar z-c)}=\prod_{r=1}^R\mathbb E\,e^{(\lambda/R)(z_T^{(r)}-c)}\le e^{T\lambda^2/(8RN)},$$
and Markov's inequality at $\lambda=\pm4RNv/T$ gives $\mathbb P(\lvert\bar z-c\rvert\ge v)\le2e^{-2RNv^2/T}$, that is $\mathbb P(\lvert W-1\rvert\ge Mv)\le2e^{-2RNv^2/T}$.

**Lemma 9 (exponential moments).** Let $h:\mathfrak P\to[0,1]$, $P:=\bar\pi(h)\in[0,1]$, and for $0\le t\le T$
$$A_t:=z_t\eta_t(H_t^{h}),\qquad B_t:=z_t\eta_t(H_t^{1-h}),\qquad A_{-1}:=cP,\quad B_{-1}:=c(1-P).$$
- (a) For all $u,v\ge0$ and $0\le t\le T$,
$$\mathbb E\big[e^{N(uA_t-vB_t)}\mid\mathcal F_{t-1}\big]\le\exp\big\{N\big[(e^u-1)A_{t-1}-(1-e^{-v})B_{t-1}\big]\big\}. \tag{3.6}$$
- (b) With $k:=T+1$, for all $0\le u<2/k$ and $v\ge0$,
$$\mathbb E\,e^{N(uA_T-vB_T)}\le\exp\Big\{Nc\Big[\frac{Pu}{1-ku/2}-\frac{(1-P)v}{1+kv}\Big]\Big\}. \tag{3.7}$$
- (c) For all $0\le u<2/T$ and $v\ge0$,
$$\mathbb E\,e^{Nuz_T}\le\exp\Big\{\frac{Ncu}{1-Tu/2}\Big\},\qquad \mathbb E\,e^{-Nvz_T}\le\exp\Big\{-\frac{Ncv}{1+Tv}\Big\}. \tag{3.8}$$

*Proof.* (a) Write $x:=H_t^h$ and $y:=H_t^{1-h}$, functions on $E_t$. By (3.4) both are nonnegative, and by linearity $x+y=H_t^1\le1$. So at every point $(x,y)$ lies in the triangle $\Delta$ with vertices $(0,0),(1,0),(0,1)$, and $(x,y)=(1-x-y)(0,0)+x(1,0)+y(0,1)$. Fix $z\in(0,1]$. The function $(x,y)\mapsto e^{z(ux-vy)}$ is convex, so on $\Delta$
$$e^{z(ux-vy)}\le(1-x-y)+x\,e^{zu}+y\,e^{-zv}=1+x(e^{zu}-1)-y(1-e^{-zv})\le1+z\big[x(e^u-1)-y(1-e^{-v})\big].$$
The last step uses $e^{zu}\le(1-z)+ze^u$ and $e^{-zv}\le(1-z)+ze^{-v}$, the convexity of the exponential on the segment from $0$ to $u$ and from $0$ to $-v$. By Lemma 6(b) and (P1), (P2), given $\mathcal F_{t-1}$ the particles $X_t^i$ are iid $\Phi_t$ and $z_t$ is fixed. Since $N(uA_t-vB_t)=\sum_iz_t\{u\,x(X_t^i)-v\,y(X_t^i)\}$,
$$\mathbb E\big[e^{N(uA_t-vB_t)}\mid\mathcal F_{t-1}\big]=\big\{\Phi_t\big(e^{z_t(ux-vy)}\big)\big\}^N\le\big\{1+(e^u-1)\,z_t\Phi_t(x)-(1-e^{-v})\,z_t\Phi_t(y)\big\}^N .$$
The brace on the right is at least the positive number $\Phi_t(e^{z_t(ux-vy)})$, so raising to the power $N$ keeps the inequality. By (3.5), $z_t\Phi_t(H_t^h)=z_{t-1}\eta_{t-1}(H_{t-1}^h)=A_{t-1}$ for $t\ge1$, and for $t=0$ it is $\pi_0(H_0^h)=\Gamma_T(h)=c\,\bar\pi(h)=A_{-1}$ (Lemma 5); likewise for $y$ and $B_{t-1}$, with $\Gamma_T(1-h)=c(1-P)$. Finally $1+w\le e^w$.

(b) Let $\psi_+(u):=e^u-1$ and $\psi_-(v):=1-e^{-v}$, both increasing and nonnegative on $[0,\infty)$. Put $u_T:=u$, $v_T:=v$, $u_{t-1}:=\psi_+(u_t)$, $v_{t-1}:=\psi_-(v_t)$. $A_{t-1}$ and $B_{t-1}$ are $\mathcal F_{t-1}$-measurable, so taking expectations in (3.6) with $(u_t,v_t)$ gives $\mathbb E\,e^{N(u_tA_t-v_tB_t)}\le\mathbb E\,e^{N(u_{t-1}A_{t-1}-v_{t-1}B_{t-1})}$ for $t=T,\dots,0$. The last right side is the constant $e^{Nc[Pu_{-1}-(1-P)v_{-1}]}$, with $u_{-1}=\psi_+^{(k)}(u)$ and $v_{-1}=\psi_-^{(k)}(v)$, the $k$-fold iterates. It remains to show, for every integer $j\ge0$,
$$\psi_+^{(j)}(u)\le\frac{u}{1-ju/2}\quad\text{for all }0\le u<2/j\ (\text{all }u\ge0\text{ if }j=0),\qquad \psi_-^{(j)}(v)\ge\frac{v}{1+jv}\quad\text{for all }v\ge0. \tag{3.9}$$
First, $e^u\le(2+u)/(2-u)$ on $[0,2)$: the function $\log(2+u)-\log(2-u)-u$ vanishes at $0$ and has derivative $4/(4-u^2)-1\ge0$. So $\psi_+(u)\le2u/(2-u)=u/(1-u/2)$ on $[0,2)$. Second, $e^v\ge1+v$ gives $\psi_-(v)\ge1-1/(1+v)=v/(1+v)$. Now induct on $j$; the case $j=0$ is trivial, and so are $u=0$ and $v=0$. Suppose the first bound holds at level $j$ and let $0<u<2/(j+1)$. Then $u<2/j$, so $\psi_+^{(j)}(u)\le w:=u/(1-ju/2)$, and $w<2$ because $(j+1)u<2$. Since $\psi_+$ is increasing, $\psi_+^{(j+1)}(u)\le\psi_+(w)\le w/(1-w/2)$, and $1/\{w/(1-w/2)\}=1/w-1/2=1/u-(j+1)/2$, that is $\psi_+^{(j+1)}(u)\le u/(1-(j+1)u/2)$. (The argument of each application of $\psi_+$ is below 2; the last iterate itself may exceed 2.) If $\psi_-^{(j)}(v)\ge w:=v/(1+jv)$, then $\psi_-^{(j+1)}(v)\ge\psi_-(w)\ge w/(1+w)$, and $1/\{w/(1+w)\}=1/w+1=1/v+j+1$. Since $P\ge0$ and $1-P\ge0$, (3.9) with $j=k=T+1$ and $u<2/(T+1)$ gives (3.7).

(c) Take $h\equiv1$. Then $P=1$, $H_t^{1-h}=0$, $B_t=0$, and $A_t=z_t\eta_t(H_t^1)$. Because $H_T^1=1$, $A_T=z_T$ and, by (3.5), $A_{T-1}=z_T\Phi_T(1)=z_T$ as well. So $z_T=A_{T-1}$, and the argument of (b) applied for $t=T-1,\dots,0$ only (that is, $T$ steps) gives $\mathbb E\,e^{Nuz_T}\le e^{Nc\,\psi_+^{(T)}(u)}$ for every $u\ge0$. Now (3.9) with $j=T$ and $0\le u<2/T$ gives the first bound of (3.8) on its whole range. Take $h\equiv0$. Then $P=0$, $A_t=0$, $B_t=z_t\eta_t(H_t^1)$, $z_T=B_{T-1}$, and the same $T$ steps give $\mathbb E\,e^{-Nvz_T}\le e^{-Nc\,\psi_-^{(T)}(v)}$; (3.9) with $j=T$ gives the second bound for every $v\ge0$. $\square$

**Second and third tails of part 2.** *Upper.* Let $\delta>0$ and $0<u<2/T$. By (3.8) and Markov's inequality,
$$\mathbb P(W_r\ge1+\delta)=\mathbb P\big(z_T\ge c(1+\delta)\big)\le e^{-Nuc(1+\delta)}\,\mathbb E\,e^{Nuz_T}\le\exp\Big\{-\frac{2Nc}{T}\Big[\sigma(1+\delta)-\frac{\sigma}{1-\sigma}\Big]\Big\},\qquad \sigma:=\frac{Tu}2\in(0,1).$$
Take $\sigma=1-1/\beta$ with $\beta:=\sqrt{1+\delta}>1$. Then $\sigma(1+\delta)-\sigma/(1-\sigma)=(1-1/\beta)(\beta^2-\beta)=(\beta-1)^2$. This is the second bound of part 2.

*Lower.* Let $a\in(0,1)$ and $v>0$. By (3.8), $\mathbb P(W_r\le a)=\mathbb P(z_T\le ca)\le e^{Nvca}\,\mathbb E\,e^{-Nvz_T}\le\exp\{-Nc[v/(1+Tv)-va]\}$. Take $v$ with $1+Tv=a^{-1/2}$. Then $v/(1+Tv)-va=v\sqrt a(1-\sqrt a)=(1-\sqrt a)^2/T$. This is the third bound.

*Pooled, independent islands.* Let $S_z:=\sum_rz_T^{(r)}$, so $W=S_z/(Rc)$. By independence and (3.8), $\mathbb E\,e^{NuS_z}\le\exp\{RNcu/(1-Tu/2)\}$ and $\mathbb E\,e^{-NvS_z}\le\exp\{-RNcv/(1+Tv)\}$. The two computations above with $S_z$ and $Rc$ in place of $z_T$ and $c$ give the same bounds with $RN$ in place of $N$.

*Any dependence.* For $W_\ast\in\{W_r,W\}$: $0<W_\ast\le M$ and $\mathbb EW_\ast=1$ (part 1). So $1=\mathbb EW_\ast\le a\,\mathbb P(W_\ast\le a)+M\,\mathbb P(W_\ast>a)=M-(M-a)\mathbb P(W_\ast\le a)$, that is $\mathbb P(W_\ast\le a)\le(M-1)/(M-a)$. $\square$

### 3.9 Part 3

**Lemma 10 (one-sided tails of one island).** Fix an island $r$, a predictor $j$ and $s>0$. Consider the four events
$$\{W_r-1\ge s\},\qquad\{W_r-1\le-s\},\qquad\{\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j>s\},\qquad\{\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j<-s\}.$$
- (H) Each has probability at most $\exp\{-2Ns^2/(M^2(T+1))\}$.
- (B) The two inclusion events have probability at most $\exp\{-Ns^2/(4(T+1)M)\}$. If $s\le1$ the two evidence events do too.

*Proof.* (H), evidence. By Lemma 8 with $f=1$ and $v=cs$, each evidence event has probability at most $e^{-2Nc^2s^2/T}\le e^{-2Ns^2/(M^2(T+1))}$.

(H), inclusion, upper. Let $a:=\mathrm{PIP}_j+s$. If $a\ge1$ the event is empty, because $h_j\le1$. If $a<1$, then $a\in(0,1)$ and $f:=h_j-a$ has values in $[-a,1-a]$, an interval of length one that contains zero; by Lemma 5, $\Gamma_T(f)=c(\mathrm{PIP}_j-a)=-cs$. Since $z_T>0$,
$$\{\widehat{\mathrm{PIP}}_{r,j}>a\}=\{\eta_T(f)>0\}=\{z_T\eta_T(f)>0\}\subseteq\{z_T\eta_T(f)-\Gamma_T(f)\ge cs\},$$
of probability at most $e^{-2Nc^2s^2/(T+1)}$ by Lemma 8. No division by the random $z_T$ occurs. Lower: let $a:=\mathrm{PIP}_j-s$. If $a\le0$ the event is empty. Otherwise $f:=h_j-a\in[-a,1-a]$, $\Gamma_T(f)=cs$, and $\{\widehat{\mathrm{PIP}}_{r,j}<a\}=\{z_T\eta_T(f)<0\}\subseteq\{z_T\eta_T(f)-\Gamma_T(f)\le-cs\}$.

(B), inclusion, upper. Let $a:=\mathrm{PIP}_j+s$; if $a\ge1$ the event is empty, so let $a\in(0,1)$, hence $s<1$. Apply Lemma 9 with $h=h_j$, so $P=\mathrm{PIP}_j$ (Lemma 4(c)), $A_T=z_T\eta_T(h_j)$, $B_T=z_T\eta_T(1-h_j)$, $A_T+B_T=z_T$. Then
$$\{\widehat{\mathrm{PIP}}_{r,j}>a\}=\{\eta_T(h_j)>a\,\eta_T(1)\}=\{(1-a)A_T-aB_T>0\}.$$
Let $k=T+1$, $\lambda:=s/(2k)$, $u:=\lambda(1-a)$, $v:=\lambda a$. Then $ku=s(1-a)/2<1/2$, so $u<2/k$. By Markov's inequality and (3.7),
$$\mathbb P(\widehat{\mathrm{PIP}}_{r,j}>a)\le\mathbb E\,e^{N\lambda\{(1-a)A_T-aB_T\}}\le\exp\Big\{Nc\Big[\frac{Pu}{1-ku/2}-\frac{(1-P)v}{1+kv}\Big]\Big\}.$$
Since $1/(1-x/2)\le1+x$ for $x\in[0,1]$ and $1/(1+x)\ge1-x$ for $x\ge0$, the bracket is at most
$$P(u+ku^2)-(1-P)(v-kv^2)=\lambda\{P(1-a)-(1-P)a\}+k\lambda^2\kappa=-\lambda s+k\lambda^2\kappa,\qquad \kappa:=P(1-a)^2+(1-P)a^2\le1 .$$
At $\lambda=s/(2k)$ this is $-s^2/(2k)+\kappa s^2/(4k)\le-s^2/(4k)$. So the probability is at most $e^{-Ncs^2/(4k)}$. Lower: the event $\{\widehat{\mathrm{PIP}}_{r,j}<\mathrm{PIP}_j-s\}$ is $\{\eta_T(1-h_j)>(1-\mathrm{PIP}_j)+s\}$, and the same argument applies to $h=1-h_j$, for which $P=1-\mathrm{PIP}_j$.

(B), evidence, $s\le1$. By the second bound of part 2, $\mathbb P(W_r\ge1+s)\le\exp\{-(2N/(TM))(\sqrt{1+s}-1)^2\}$, and $\sqrt{1+s}-1=s/(\sqrt{1+s}+1)\ge s/(1+\sqrt2)$, so the exponent is at most $-2Ns^2/\{(1+\sqrt2)^2TM\}\le-Ns^2/(4(T+1)M)$, because $(1+\sqrt2)^2<8$. If $s=1$ the event $\{W_r\le0\}$ is empty. If $s<1$, the third bound of part 2 with $a=1-s$ gives $\mathbb P(W_r\le1-s)\le\exp\{-(N/(TM))(1-\sqrt{1-s})^2\}$, and $1-\sqrt{1-s}=s/(1+\sqrt{1-s})\ge s/2$, so the exponent is at most $-Ns^2/(4TM)\le-Ns^2/(4(T+1)M)$. $\square$

**Proof of part 3.** Let $\beta:=\alpha/\{2R(p+1)\}=e^{-\ell}$. If $\varepsilon_\ast=\varepsilon_H$, apply Lemma 10 (H) with $s=\varepsilon_H$: $2N\varepsilon_H^2/(M^2(T+1))=\ell$, so each of the four events has probability at most $\beta$. If $\varepsilon_\ast=\varepsilon_B$, then $\varepsilon_B\le1$ by the definition of $\varepsilon_\ast$; apply Lemma 10 (B) with $s=\varepsilon_B$: $N\varepsilon_B^2/(4(T+1)M)=\ell$, so each event has probability at most $\beta$. Which case holds is determined by $\alpha,R,p,T,N,M$, not by the run. For one island there are $2+2p$ events; over the $R$ islands, $2R(p+1)$. By the union bound, which needs no independence, with probability at least $1-\alpha$ none occurs, and then $\lvert W_r-1\rvert<\varepsilon_\ast$ and $\lvert\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j\rvert\le\varepsilon_\ast$ for all $r$ and $j$. $W-1$ and $\widehat{\mathrm{PIP}}_j-\mathrm{PIP}_j$ are means over $r$ of these errors, so they are bounded by $\varepsilon_\ast$ on the same event. If moreover $\varepsilon_\ast<\min_j\lvert\mathrm{PIP}_j-1/2\rvert$, then for every $j$ the numbers $\widehat{\mathrm{PIP}}_j$ and $\mathrm{PIP}_j$ lie strictly on the same side of $1/2$, so $\widehat{\mathrm{MPM}}=\mathrm{MPM}$.

*Mean-square error.* Let $\delta:=\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j$, a variable with finitely many values. For every real $x$, $x^2=\int_0^\infty2s\,\mathbf 1\{\lvert x\rvert>s\}\,ds$; taking the expectation, a finite sum, $\mathbb E\delta^2=\int_0^\infty2s\,\mathbb P(\lvert\delta\rvert>s)\,ds$. By Lemma 10, $\mathbb P(\lvert\delta\rvert>s)\le2e^{-2Ns^2/(M^2(T+1))}$ and $\mathbb P(\lvert\delta\rvert>s)\le2e^{-Ns^2/(4(T+1)M)}$ for every $s>0$. Since $\int_0^\infty4s\,e^{-s^2/\theta}\,ds=2\theta$,
$$\mathbb E\delta^2\le\min\Big\{\frac{M^2(T+1)}{N},\ \frac{8(T+1)M}{N}\Big\}=E_2 .$$
*Bias.* Part 1 gives $\mathbb E[W_r\delta]=\mathbb E[W_r\widehat{\mathrm{PIP}}_{r,j}]-\mathrm{PIP}_j\,\mathbb EW_r=0$. So $\mathbb E\delta=\mathbb E[(1-W_r)\delta]$ and, by the Cauchy–Schwarz inequality and part 2, $\lvert\mathbb E\delta\rvert\le\sqrt{\operatorname{Var}(W_r)\,\mathbb E\delta^2}\le\sqrt{VE_2}$. Also $\mathbb E\delta=-\operatorname{Cov}(W_r,\widehat{\mathrm{PIP}}_{r,j})$, and $\operatorname{Var}(\widehat{\mathrm{PIP}}_{r,j})\le1/4$ because the variable lies in $[0,1]$, so $\lvert\mathbb E\delta\rvert\le\frac12\sqrt V$. Finally, with $V\le T(M-1)/N$ and $E_2\le8(T+1)M/N$,
$$\sqrt{VE_2}\le\frac{\sqrt{8T(T+1)M(M-1)}}{N}\le\frac{\sqrt8\,(T+1)M}{N}\le\frac{3(T+1)M}{N}.$$
*Pooled.* $\bar\delta:=\widehat{\mathrm{PIP}}_j-\mathrm{PIP}_j$ is the mean of the $R$ island errors $\delta_r$. So $\bar\delta^2\le R^{-1}\sum_r\delta_r^2$ and $\mathbb E\bar\delta^2\le E_2$; and $\lvert\mathbb E\bar\delta\rvert\le R^{-1}\sum_r\lvert\mathbb E\delta_r\rvert$ satisfies the same bias bounds. $\square$

### 3.10 Part 4

Let $S\in\Omega$. By S5 every start draw and every independence proposal of every island enters the scored set $\mathcal S$. So for each island $r$, $\{S\notin\mathcal S\}\subseteq\{\text{no draw from }\pi_0\text{ of island }r\text{ equals }S\}$. By I5 and S3 (iv) the island makes exactly $D$ such draws, and by Lemma 2 (P3) they are iid $\pi_0$, so the event on the right has probability exactly $\{1-\pi_0(S)\}^{D}$. For independent islands these $R$ events are functions of different independent streams (M3), so
$$\mathbb P(S\notin\mathcal S)\le\prod_{r=1}^R\{1-\pi_0(S)\}^{D}=\{1-\pi_0(S)\}^{RD}\le e^{-RD\pi_0(S)}\le\exp\{-RD\,\pi(S)/M\},$$
using $\pi_0(S)\ge\pi(S)/M$, the definition of $M$.

*Best model.* By S5 every scored model lies in $\Omega$, and $\widehat{\mathrm{HPM}}$ is the $\succ$-largest element of $\mathcal S$. $\succ$ is a strict total order on $\Omega$ (larger $\pi$; then smaller size; then lexicographic order), and $\mathrm{HPM}$ is its largest element; with exact scores and comparisons (I1) the record uses this order. If $\mathrm{HPM}\in\mathcal S$, then $\mathrm{HPM}\succ S'$ for every other $S'\in\mathcal S\subseteq\Omega$, so $\widehat{\mathrm{HPM}}=\mathrm{HPM}$, also when several models share the largest posterior mass. Hence $\{\widehat{\mathrm{HPM}}\ne\mathrm{HPM}\}\subseteq\{\mathrm{HPM}\notin\mathcal S\}$. $\square$

### 3.11 Part 5, fixed calibration

Fix the data, the blocks, the grid, $L$ and $R$. For the run with $N$ particles let $\mathcal A_N$ be the largest of all island errors $\lvert W_r-1\rvert$, $\lvert\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j\rvert$. The pooled errors are at most $\mathcal A_N$. By Lemma 10 and the union bound over the $2R(p+1)$ one-sided events, for every $s>0$ and every $N$,
$$\mathbb P(\mathcal A_N>s)\le2R(p+1)\,e^{-2Ns^2/(M^2(T+1))},\qquad\text{and, if }s\le1,\qquad \mathbb P(\mathcal A_N>s)\le2R(p+1)\,e^{-Ns^2/(4(T+1)M)} . \tag{3.10}$$

**(a)** *Rate.* Put $s=x/\sqrt N$ in (3.10): the two bounds become $2R(p+1)e^{-2x^2/(M^2(T+1))}$ and, when $x\le\sqrt N$, $2R(p+1)e^{-x^2/(4(T+1)M)}$. The first does not depend on $N$ and tends to zero as $x\to\infty$, so $\sqrt N\mathcal A_N=O_P(1)$. *Almost sure convergence.* Fix $s>0$ and let $F_N:=\{\mathcal A_N>s\}$, an event of the common probability space. By (3.10), $\sum_N\mathbb P(F_N)<\infty$, whatever the joint law of the runs. So $\mathbb P(\bigcap_n\bigcup_{N\ge n}F_N)\le\sum_{N\ge n}\mathbb P(F_N)\to0$ as $n\to\infty$: almost surely $\mathcal A_N\le s$ for all large $N$. Apply this to $s=1/i$, $i=1,2,\dots$, and intersect the countably many events of probability one: $\mathcal A_N\to0$ almost surely.

**(b)** By part 4 (one island, no independence), $\mathbb P(\widehat{\mathrm{HPM}}\ne\mathrm{HPM})\le\{1-\pi_0(\mathrm{HPM})\}^{N(T+L+5)}$, summable in $N$ because $\pi_0(\mathrm{HPM})>0$ (Lemma P). The argument of (a) gives: almost surely $\widehat{\mathrm{HPM}}=\mathrm{HPM}$ for all large $N$.

**(c)** Let $\delta_0:=\min_j\lvert\mathrm{PIP}_j-1/2\rvert>0$. If $\mathcal A_N<\delta_0$ then $\widehat{\mathrm{MPM}}=\mathrm{MPM}$ (last step of part 3). By (a), almost surely $\mathcal A_N<\delta_0$ for all large $N$.

**(d) Central limit theorem.** Let $f_0:=1$ and $f_j:=h_j-\mathrm{PIP}_j$ for $j=1,\dots,p$, functions on $\mathfrak P$ with $\lVert f_k\rVert_\infty\le1$, let $H_t^k:=H_t^{f_k}$ (horizon $T$), and
$$\Sigma_{kl}:=M^2\sum_{t=0}^T\zeta_t^2\,\operatorname{Cov}_{\mu_t}\big(H_t^k,H_t^l\big),\qquad k,l\in\{0,\dots,p\}, \tag{3.11}$$
with $\zeta_t,\mu_t$ as in Lemma 5. $\Sigma$ is symmetric and positive semidefinite, as a sum of covariance matrices with nonnegative factors. It depends on the data, the grid and $L$, not on $N$.

*Step 1 (consistency in mean square).* For every horizon $s\le T$ and $g:E_s\to\mathbb R$, by Lemma 6(a), (c) and (3.4),
$$\mathbb E\big[\{z_s\eta_s(g)-\Gamma_s(g)\}^2\big]=\sum_{t=0}^s\mathbb E\,U_t^2\le\sum_{t=0}^s\frac{\mathbb E[z_t^2\Phi_t(H_t^2)]}N\le\frac{(s+1)\lVert g\rVert_\infty^2}N. \tag{3.12}$$
Consequences as $N\to\infty$, for $1\le t\le T$ and $g:E_t\to\mathbb R$, both in probability: $z_t=z_{t-1}\eta_{t-1}(\bar G_t)\to\Gamma_{t-1}(\bar G_t)=\Gamma_{t-1}(Q_t1)=\zeta_t$, and, by (3.5) applied to the function $g$ at horizon $t$, $z_t\Phi_t(g)=z_{t-1}\eta_{t-1}(Q_tg)\to\Gamma_{t-1}(Q_tg)=\Gamma_t(g)=\zeta_t\mu_t(g)$. In particular $z_T\to c$.

*Step 2 (conditional variances).* Fix a terminal $f$ with $\lVert f\rVert_\infty\le\kappa/2$, write $H_t=H_t^f$, and
$$v_t^N:=z_t^2\{\Phi_t(H_t^2)-\Phi_t(H_t)^2\}=z_t\cdot z_t\Phi_t(H_t^2)-\{z_t\Phi_t(H_t)\}^2,\qquad v_t:=\zeta_t^2\operatorname{Var}_{\mu_t}(H_t).$$
By Step 1, sums and products of bounded sequences that converge in probability converge, so $v_t^N\to\zeta_t\cdot\zeta_t\mu_t(H_t^2)-\zeta_t^2\mu_t(H_t)^2=v_t$ in probability for $t\ge1$; $v_0^N=v_0$ exactly. Also $0\le v_t^N\le\kappa^2$.

*Step 3 (one stage).* Three elementary inequalities: $\lvert e^{ix}-1-ix+x^2/2\rvert\le\lvert x\rvert^3/6$ for real $x$ (the integral form of Taylor's remainder); $\lvert e^{-y}-1+y\rvert\le y^2/2$ for $y\ge0$; and $\lvert a^N-b^N\rvert\le N\lvert a-b\rvert$ for complex $a,b$ of modulus at most one. Let $Y$ be centred with $\lvert Y\rvert\le\kappa$ and variance $\sigma^2\le\kappa^2$, and $w$ real. The first two give $\lvert\mathbb E\,e^{iwY}-e^{-w^2\sigma^2/2}\rvert\le\lvert w\rvert^3\kappa^3/6+w^4\kappa^4/8$. Given $\mathcal F_{t-1}$, $\theta\sqrt N\,U_t=\sum_iwY_i$ with $w=\theta z_t/\sqrt N$ and $Y_i=H_t(X_t^i)-\Phi_t(H_t)$ iid, centred, $\lvert Y_i\rvert\le\kappa$, of variance $\Phi_t(H_t^2)-\Phi_t(H_t)^2$ (Lemma 6(b)). With the third inequality and $z_t\le1$,
$$\Big\lvert\mathbb E\big[e^{i\theta\sqrt NU_t}\mid\mathcal F_{t-1}\big]-e^{-\theta^2v_t^N/2}\Big\rvert\le\varrho_N(\theta):=\frac{\lvert\theta\rvert^3\kappa^3}{6\sqrt N}+\frac{\theta^4\kappa^4}{8N}. \tag{3.13}$$

*Step 4 (induction over stages).* Let $S_t:=\sqrt N\sum_{r\le t}U_r$, $S_{-1}:=0$. Since $S_{t-1}$ is $\mathcal F_{t-1}$-measurable, (3.13) gives
$$\Big\lvert\mathbb E\,e^{i\theta S_t}-e^{-\theta^2v_t/2}\,\mathbb E\,e^{i\theta S_{t-1}}\Big\rvert\le\varrho_N(\theta)+\mathbb E\big\lvert e^{-\theta^2v_t^N/2}-e^{-\theta^2v_t/2}\big\rvert .$$
For every $\eta>0$ the last expectation is at most $\theta^2\eta/2+\mathbb P(\lvert v_t^N-v_t\rvert>\eta)$, because $\lvert e^{-x}-e^{-y}\rvert\le\min\{1,\lvert x-y\rvert\}$ for $x,y\ge0$; by Step 2 it tends to zero. By induction on $t$, $\mathbb E\,e^{i\theta S_T}\to\exp\{-\frac{\theta^2}2\sum_{t=0}^Tv_t\}$ for every real $\theta$.

*Step 5 (vector and normalisation).* For $a\in\mathbb R^{p+1}$ let $f_a:=\sum_ka_kf_k$. By Lemma 5, $\Gamma_T(f_a)=a_0c$, so by Lemma 6(a)
$$\sqrt N\sum_{t=0}^TU_t^{f_a}=a\cdot V_N,\qquad V_N:=\sqrt N\big(z_T-c,\ z_T(\widehat{\mathrm{PIP}}_{r,1}-\mathrm{PIP}_1),\dots,z_T(\widehat{\mathrm{PIP}}_{r,p}-\mathrm{PIP}_p)\big).$$
$H_t^{f_a}=\sum_ka_kH_t^k$, so $\sum_tv_t(f_a)=c^2\,a^\top\Sigma a$. Step 4 at $\theta=1$ gives $\mathbb E\,e^{ia\cdot V_N}\to e^{-c^2a^\top\Sigma a/2}$ for every $a$. The vector of the theorem is
$$\tilde V_N:=\sqrt N\big(W_r-1,\ \widehat{\mathrm{PIP}}_{r,1}-\mathrm{PIP}_1,\dots\big)=\Big(\frac{V_{N,0}}c,\frac{V_{N,1}}{z_T},\dots,\frac{V_{N,p}}{z_T}\Big).$$
So $\lvert a\cdot\tilde V_N-a\cdot V_N/c\rvert\le\lvert a\rvert\,\lvert1/z_T-1/c\rvert\,\lvert V_N\rvert$. By (3.12) applied to each $f_k$, $\mathbb E\lvert V_N\rvert^2\le(p+1)(T+1)$. By Step 1, $z_T\to c>0$ in probability, hence $1/z_T\to1/c$ in probability. Since $\lvert e^{ix}-e^{iy}\rvert\le\min\{2,\lvert x-y\rvert\}$, for every $\eta>0$
$$\big\lvert\mathbb E\,e^{ia\cdot\tilde V_N}-\mathbb E\,e^{ia\cdot V_N/c}\big\rvert\le2\,\mathbb P\big(\lvert1/z_T-1/c\rvert>\eta\big)+\lvert a\rvert\,\eta\,\sqrt{(p+1)(T+1)} ,$$
which tends to zero as $N\to\infty$ and then $\eta\to0$. Hence $\mathbb E\,e^{ia\cdot\tilde V_N}\to e^{-a^\top\Sigma a/2}$ for every $a\in\mathbb R^{p+1}$, the characteristic function of $\mathcal N_{p+1}(0,\Sigma)$. At a fixed $N$ the vector $\tilde V_N$ has finitely many values, and by parts 2 and 3, $\mathbb E\lvert\tilde V_N\rvert^2=N\operatorname{Var}(W_r)+N\sum_j\mathbb E(\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j)^2\le T(M-1)+8p(T+1)M$ for every $N$. By Lemma 11 below, $\tilde V_N\Rightarrow\mathcal N_{p+1}(0,\Sigma)$.

*Pooled.* For independent islands the pooled vector is the mean of $R$ independent copies $\tilde V_N^{(r)}$ of the island vector, so its characteristic function at $a$ is $\prod_r\mathbb E\,e^{i(a/R)\cdot\tilde V_N^{(r)}}\to\{e^{-a^\top\Sigma a/(2R^2)}\}^R=e^{-a^\top(\Sigma/R)a/2}$. The mean has finitely many values and its second moment is at most that of one copy. Lemma 11 with $\Gamma=\Sigma/R$ gives the pooled limit. $\square$

**Weak convergence and normal laws.** For random vectors in $\mathbb R^{d}$, $Y_N\Rightarrow Y$ means $\mathbb E\,F(Y_N)\to\mathbb E\,F(Y)$ for every bounded continuous $F:\mathbb R^d\to\mathbb R$. Let $\phi_d(x):=(2\pi)^{-d/2}e^{-\lvert x\rvert^2/2}$, the density of a vector $G$ of $d$ independent standard normal variables; $\int\phi_d=1$, $\int x_k\phi_d(x)\,dx=0$ and $\int x_kx_l\phi_d(x)\,dx=\mathbf 1\{k=l\}$. For a symmetric positive semidefinite $d\times d$ matrix $\Gamma$, with $\Gamma^{1/2}$ its symmetric positive semidefinite square root, $\mathcal N_d(0,\Gamma)$ is the law of $\Gamma^{1/2}G$: for $Y\sim\mathcal N_d(0,\Gamma)$ and a bounded Borel $F$, $\mathbb E\,F(Y)=\int F(\Gamma^{1/2}g)\phi_d(g)\,dg$. This definition covers a singular $\Gamma$. Integrals over $\mathbb R^d$ are with respect to Lebesgue measure.

**Lemma G (normal laws).** Let $\Gamma$ be symmetric positive semidefinite and $\sigma>0$.
- (G1) For real $t$: $\int_{\mathbb R}e^{itx}\phi_1(x)\,dx=e^{-t^2/2}$.
- (G2) For $x\in\mathbb R^d$: $\sigma^{-d}\phi_d(x/\sigma)=(2\pi)^{-d}\int_{\mathbb R^d}e^{-it\cdot x}e^{-\sigma^2\lvert t\rvert^2/2}\,dt$.
- (G3) $\chi(t):=\int e^{it\cdot\Gamma^{1/2}g}\phi_d(g)\,dg=e^{-t^\top\Gamma t/2}$; $\int\lvert\Gamma^{1/2}g\rvert^2\phi_d(g)\,dg=\operatorname{tr}\Gamma$; and $\lvert\chi(t)-\chi(t')\rvert\le\lvert t-t'\rvert\sqrt{\operatorname{tr}\Gamma}$.
- (G4) Let $u_\sigma(y):=\int\sigma^{-d}\phi_d\big((y-\Gamma^{1/2}g)/\sigma\big)\phi_d(g)\,dg$. For every bounded Borel $F$,
$$\int F(y)\,u_\sigma(y)\,dy=\int\!\!\int F(\Gamma^{1/2}g+\sigma g')\,\phi_d(g)\phi_d(g')\,dg'\,dg ,$$
so $u_\sigma$ is the density of $Y+\sigma G'$ for $Y\sim\mathcal N_d(0,\Gamma)$ and an independent standard normal vector $G'$; and $u_\sigma(y)=(2\pi)^{-d}\int e^{-it\cdot y}\chi(t)e^{-\sigma^2\lvert t\rvert^2/2}\,dt$.

*Proof.* (G1) is the characteristic function of the standard normal law (citation V3, §6).

(G2) For $d=1$ substitute $t=s/\sigma$: $\int e^{-itx}e^{-\sigma^2t^2/2}\,dt=\sigma^{-1}\sqrt{2\pi}\int e^{-is(x/\sigma)}\phi_1(s)\,ds=\sigma^{-1}\sqrt{2\pi}\,e^{-x^2/(2\sigma^2)}$ by (G1) at the point $-x/\sigma$. This is $2\pi\,\sigma^{-1}\phi_1(x/\sigma)$. For general $d$ the integrand is a product of integrable functions of the single coordinates, so by Fubini's theorem (V1) the integral is the product of the $d$ one-dimensional integrals, and $\phi_d$ is the product of the $\phi_1$.

(G3) Let $s:=\Gamma^{1/2}t$, so $t\cdot\Gamma^{1/2}g=s\cdot g$ because $\Gamma^{1/2}$ is symmetric. The integrand $\prod_ke^{is_kg_k}\phi_1(g_k)$ is a product of integrable functions of the single coordinates, so by V1 and (G1) the integral is $\prod_ke^{-s_k^2/2}=e^{-\lvert s\rvert^2/2}=e^{-t^\top\Gamma t/2}$. Next, $\lvert\Gamma^{1/2}g\rvert^2=\sum_{k,l}\Gamma_{kl}g_kg_l$ integrates to $\sum_k\Gamma_{kk}=\operatorname{tr}\Gamma$. Last, $\lvert e^{ia}-e^{ib}\rvert\le\lvert a-b\rvert$ and the Cauchy–Schwarz inequality give $\lvert\chi(t)-\chi(t')\rvert\le\int\lvert(t-t')\cdot\Gamma^{1/2}g\rvert\phi_d(g)\,dg\le\lvert t-t'\rvert\big(\int\lvert\Gamma^{1/2}g\rvert^2\phi_d\big)^{1/2}$.

(G4) For fixed $g$ substitute $y=\Gamma^{1/2}g+\sigma g'$: $\int F(y)\,\sigma^{-d}\phi_d\big((y-\Gamma^{1/2}g)/\sigma\big)\,dy=\int F(\Gamma^{1/2}g+\sigma g')\phi_d(g')\,dg'$. Multiply by $\phi_d(g)$ and integrate over $g$. On the left the order of the $y$- and $g$-integrals can be exchanged by V1: the integrand is bounded in absolute value by $\lVert F\rVert_\infty\,\sigma^{-d}\phi_d\big((y-\Gamma^{1/2}g)/\sigma\big)\phi_d(g)$, whose integral over $\mathbb R^d\times\mathbb R^d$ is one. This gives the first formula. For the second, insert (G2) at the point $y-\Gamma^{1/2}g$ in the definition of $u_\sigma$:
$$u_\sigma(y)=\int(2\pi)^{-d}\int e^{-it\cdot(y-\Gamma^{1/2}g)}e^{-\sigma^2\lvert t\rvert^2/2}\,dt\ \phi_d(g)\,dg .$$
The integrand has modulus $e^{-\sigma^2\lvert t\rvert^2/2}\phi_d(g)$, integrable on $\mathbb R^d\times\mathbb R^d$. By V1, applied to its real and imaginary parts, the order can be exchanged, and the inner $g$-integral is $e^{-it\cdot y}\chi(t)$ by the definition of $\chi$. $\square$

**Lemma 11 (Gaussian limit from characteristic functions).** Let $\Gamma$ be a symmetric positive semidefinite $d\times d$ matrix and $Y\sim\mathcal N_d(0,\Gamma)$. Let $Y_N$, $N\ge1$, be random vectors in $\mathbb R^d$, each with finitely many values, with $\sup_N\mathbb E\lvert Y_N\rvert^2\le C_2<\infty$ and $\chi_N(t):=\mathbb E\,e^{it\cdot Y_N}\to\chi(t)=e^{-t^\top\Gamma t/2}$ for every $t\in\mathbb R^d$. Then $Y_N\Rightarrow Y$.

*Proof.* Let $F$ be continuous with $\lvert F\rvert\le1$, and $\sigma>0$. Write $B_A:=\{\lvert x\rvert\le A\}$, and $u_\sigma$, $\chi$ as in Lemma G.

*Step A (smoothed laws).* Put $u_{N,\sigma}(y):=\sum_v\mathbb P(Y_N=v)\,\sigma^{-d}\phi_d((y-v)/\sigma)$. For a bounded Borel $F_0$, the substitution $y=v+\sigma g'$ in each term of the finite sum gives $\int F_0(y)\,u_{N,\sigma}(y)\,dy=\sum_v\mathbb P(Y_N=v)\int F_0(v+\sigma g')\phi_d(g')\,dg'$. So $u_{N,\sigma}$ is the density of $Y_N+\sigma G'$, with $G'$ standard normal and independent of $Y_N$, and this integral is written $\mathbb E\,F_0(Y_N+\sigma G')$. By (G2), the sum being finite, $u_{N,\sigma}(y)=(2\pi)^{-d}\int e^{-it\cdot y}\chi_N(t)e^{-\sigma^2\lvert t\rvert^2/2}\,dt$.

*Step B (uniform convergence on balls).* $\lvert\chi_N(t)-\chi_N(t')\rvert\le\mathbb E\lvert(t-t')\cdot Y_N\rvert\le\lvert t-t'\rvert\sqrt{C_2}$, and $\lvert\chi(t)-\chi(t')\rvert\le\lvert t-t'\rvert\sqrt{\operatorname{tr}\Gamma}$ by (G3). Fix $A>0$ and $\eta>0$ and cover $B_A$ by finitely many balls of radius $\eta$. The convergence at their centres gives $\limsup_N\sup_{B_A}\lvert\chi_N-\chi\rvert\le\eta(\sqrt{C_2}+\sqrt{\operatorname{tr}\Gamma})$. So $\sup_{B_A}\lvert\chi_N-\chi\rvert\to0$.

*Step C (densities).* By Step A and (G4), for every $y$,
$$\lvert u_{N,\sigma}(y)-u_\sigma(y)\rvert\le(2\pi)^{-d}\Big\{\operatorname{vol}(B_A)\sup_{B_A}\lvert\chi_N-\chi\rvert+2\int_{\lvert t\rvert>A}e^{-\sigma^2\lvert t\rvert^2/2}\,dt\Big\}.$$
Let $N\to\infty$ and then $A\to\infty$: $\sup_y\lvert u_{N,\sigma}(y)-u_\sigma(y)\rvert\to0$.

*Step D (smoothed expectations).* Apply Step A to $F_0=\mathbf 1\{\lvert y\rvert>A'\}\le\lvert y\rvert^2/A'^2$: $\int_{\lvert y\rvert>A'}u_{N,\sigma}\le A'^{-2}\sum_v\mathbb P(Y_N=v)\int\lvert v+\sigma g'\rvert^2\phi_d(g')\,dg'=(\mathbb E\lvert Y_N\rvert^2+\sigma^2d)/A'^2$, the cross term having integral zero. In the same way (G4) and (G3) give $\int_{\lvert y\rvert>A'}u_\sigma\le(\operatorname{tr}\Gamma+\sigma^2d)/A'^2$. Hence
$$\Big\lvert\int F\,(u_{N,\sigma}-u_\sigma)\Big\rvert\le\operatorname{vol}(B_{A'})\sup_y\lvert u_{N,\sigma}-u_\sigma\rvert+\frac{C_2+\operatorname{tr}\Gamma+2\sigma^2d}{A'^2}.$$
Let $N\to\infty$ (Step C) and then $A'\to\infty$: $\mathbb E\,F(Y_N+\sigma G')\to\mathbb E\,F(Y+\sigma G')$, the latter being $\int F\,u_\sigma$ by (G4).

*Step E (removing the smoothing).* Let $\eta>0$ and choose $A''$ with $(C_2+\operatorname{tr}\Gamma)/A''^2\le\eta$. By Markov's inequality on the squared norm, $\mathbb P(\lvert Y_N\rvert>A'')\le\eta$ for every $N$, and $\mathbb P(\lvert Y\rvert>A'')=\int\mathbf 1\{\lvert\Gamma^{1/2}g\rvert>A''\}\phi_d(g)\,dg\le\eta$ by (G3). For $0<\delta<1$ let $\omega(\delta):=\sup\{\lvert F(x)-F(x')\rvert:\lvert x\rvert\le A'',\ \lvert x-x'\rvert\le\delta\}$, which tends to zero with $\delta$ because $F$ is uniformly continuous on $B_{A''+1}$. By Step A, $\mathbb E\,F(Y_N+\sigma G')-\mathbb E\,F(Y_N)=\sum_v\mathbb P(Y_N=v)\int\{F(v+\sigma g')-F(v)\}\phi_d(g')\,dg'$. Split according to $\lvert v\rvert\le A''$ and $\sigma\lvert g'\rvert\le\delta$, and use $\int\mathbf 1\{\sigma\lvert g'\rvert>\delta\}\phi_d(g')\,dg'\le\sigma^2d/\delta^2$:
$$\big\lvert\mathbb E\,F(Y_N+\sigma G')-\mathbb E\,F(Y_N)\big\rvert\le\omega(\delta)+2\eta+2\,\frac{\sigma^2d}{\delta^2}\qquad\text{for every }N.$$
By (G4), $\mathbb E\,F(Y+\sigma G')-\mathbb E\,F(Y)=\int\!\!\int\{F(\Gamma^{1/2}g+\sigma g')-F(\Gamma^{1/2}g)\}\phi_d(g)\phi_d(g')\,dg'\,dg$, and the same split, on $\lvert\Gamma^{1/2}g\rvert\le A''$ and $\sigma\lvert g'\rvert\le\delta$, gives the same bound for $Y$. With Step D, $\limsup_N\lvert\mathbb E\,F(Y_N)-\mathbb E\,F(Y)\rvert\le2\omega(\delta)+4\eta+4\sigma^2d/\delta^2$. Let $\sigma\to0$, then $\delta\to0$, then $\eta\to0$. $\square$

### 3.12 Random calibration

**Spaces.** A grid with $T$ stages is a point of $\mathsf G_T:=\{\xi\in\mathbb R^{T+1}:0=\xi_0<\dots<\xi_T=1\}$, a Borel set. A calibration is a point $c=(\xi,N,L)$ of the countable disjoint union $\mathfrak C:=\bigcup_{T\ge1,N\ge1,L\ge0}\mathsf G_T\times\{N\}\times\{L\}$, with its Borel sets. A stream is a point of $[0,1)^{\mathbb N}$ with the product $\sigma$-field, and the $R$ streams together are a point of $([0,1)^{\mathbb N})^R$.

**Lemma 12 (measurability).** Fix $(T,N,L)$ and let $\bar\kappa$ be the bound of (C4). The vector of the results of all draws of one island is a Borel function of $(\xi,U_1,\dots,U_{\bar\kappa})\in\mathsf G_T\times[0,1)^{\bar\kappa}$, where $U$ is the stream of the island. Hence every quantity of §§3.4–3.11 that is computed from the results of the islands and from the grid by Borel operations is a measurable function of the calibration and the streams, on $\mathfrak C\times([0,1)^{\mathbb N})^R$ with the product $\sigma$-field. Among these quantities are $W_r$, $\widehat{\mathrm{PIP}}_{r,j}$, their pooled versions, $\mathcal A_N$, $\tilde V_N$, and the indicator that no draw from $\pi_0$ of an island equals a given model.

*Proof.* Pad the draws to $Y_1,\dots,Y_{\bar\kappa}$ as in Lemma 1(c), and let $\tau_i$ be the number of entries read before draw $i$. By induction on $i$, $(Y_1,\dots,Y_{i-1},\tau_i)$ is a Borel function of $(\xi,U_1,\dots,U_{\bar\kappa})$ with finitely many values. On each of the finitely many Borel sets where it is constant, the kind of draw $i$, its input $x$ and the value $\tau_i=n$ are fixed. The number of entries draw $i$ reads is then fixed too ((M2)(i)). If it reads none, $Y_i$ is constant there. If it reads one, $Y_i=y$ exactly when $C_{y-1}(x,\xi)\le U_{n+1}<C_y(x,\xi)$, a Borel condition on $(\xi,U_{n+1})$ by (C3). So $(Y_1,\dots,Y_i,\tau_{i+1})$ is Borel with finitely many values. On each of the countably many sets $\mathsf G_T\times\{N\}\times\{L\}$ the quantities named are therefore Borel functions of the grid and of finitely many coordinates of the streams, hence measurable for the product $\sigma$-field. $M$, $\mathrm{PIP}_j$, $Z$, $\pi_0$ and $\mathrm{HPM}$ depend on the data only (I4: blocks, tables and graph depend on the data only). $\square$

**Parts 1–4.** Let the calibration $\mathcal C$ be a random element of $\mathfrak C$, independent of the final streams $U=(U^1,\dots,U^R)$ (I2, I4); for the statements with independent islands, the $R$ streams are moreover independent of each other. Apart from the event of part 4, which is treated at the end, every statement of parts 1–4 at a fixed calibration $c$ has one of the forms
$$\mathbb E\,g(c,U)=\beta(c),\qquad \mathbb E\,g(c,U)\le\beta(c),\qquad \pm\,\mathbb E\,g(c,U)\le\beta(c)\ \text{(the bias bound of part 3)},$$
with $g$ bounded and measurable (Lemma 12) and $\beta$ a function of $(T,N,L)$ and the data. Every integrand is bounded: $M_n$ depends on the data only, $0<W_\ast\le M_n$ and $0\le\widehat{\mathrm{PIP}}\le1$, so the indicators, $W_\ast$, $W_r\widehat{\mathrm{PIP}}_{r,j}$, $(W_\ast-1)^2$, $\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j$ and its square are bounded by constants that depend on the data only. A probability is the mean of an indicator, and a variance bound $\operatorname{Var}(W_\ast)\le V$ is $\mathbb E(W_\ast-1)^2\le V$ together with $\mathbb EW_\ast=1$. By Lemma 1(b), $\mathbb E[g(\mathcal C,U)\mid\mathcal C]=\bar g(\mathcal C)$ almost surely, with $\bar g(c)=\mathbb E\,g(c,U)$, and the fixed-calibration statement gives the relation between $\bar g(c)$ and $\beta(c)$ for every $c$. So each statement holds almost surely with conditional expectations, probabilities and variances given $\mathcal C$, and with $T,N,L$ replaced by those of $\mathcal C$.

*The event of part 4.* The scored set can contain models inherited from the calibration (S5), so $\{S\notin\mathcal S\}$ need not be a function of $(\mathcal C,U)$. Let $B_S^r$ be the event that no draw from $\pi_0$ of island $r$ equals $S$; it is a measurable function of $(\mathcal C,U)$ by Lemma 12. By S5, $\{S\notin\mathcal S\}\subseteq B_S^r$ for every $r$. So $\mathbb P(S\notin\mathcal S\mid\mathcal C)\le\mathbb P(B_S^1\mid\mathcal C)=\{1-\pi_0(S)\}^{D}$ almost surely, by the above applied to the indicator of $B_S^1$, the event of an island. For independent islands the same argument applied to $\bigcap_rB_S^r$, the event of every island, gives $\{1-\pi_0(S)\}^{RD}$. The implication "if the $\mathrm{HPM}$ is scored then $\widehat{\mathrm{HPM}}=\mathrm{HPM}$" holds on every outcome (§3.10). $\square$

**Part 5.** Let $N=1,2,\dots$ be a deterministic index. Let $\mathcal G=(\xi,L)$, the grid and the number of burn-in rounds, be a random element of $\bigcup_{T,L}\mathsf G_T\times\{L\}$, the same for every $N$. For each $N$ let $U^{(N)}$ be the final streams of the run with $N$ particles, independent of $\mathcal G$. The joint law of the $U^{(N)}$ for different $N$ is arbitrary. Write $T(\mathcal G)$ and $L(\mathcal G)$ for the number of stages and of burn-in rounds, and $\Sigma(\mathcal G)$ for the matrix (3.11) at the grid and $L$ of $\mathcal G$. For each $N$ the calibration of the run with $N$ particles is $(\mathcal G,N)$, independent of $U^{(N)}$, so the paragraph "Parts 1–4" applies to that run.

*(a)–(c).* Fix $s>0$ and let $F_N:=\{\mathcal A_N>s\}$, where $\mathcal A_N$ is computed from $(\mathcal G,N)$ and $U^{(N)}$; it is an event by Lemma 12. Fix an integer $\tau\ge1$. By Lemma 1(b) and (3.10) at each fixed calibration with $\tau$ stages,
$$\mathbb P\big(F_N\cap\{T(\mathcal G)=\tau\}\big)=\mathbb E\big[\mathbf 1\{T(\mathcal G)=\tau\}\,\mathbb P(F_N\mid\mathcal G)\big]\le\mathbb P\big(T(\mathcal G)=\tau\big)\cdot2R(p+1)\,e^{-2Ns^2/(M^2(\tau+1))} .$$
The right side is summable in $N$. So $\mathbb P(\{T(\mathcal G)=\tau\}\cap\bigcap_n\bigcup_{N\ge n}F_N)\le\sum_{N\ge n}\mathbb P(F_N\cap\{T(\mathcal G)=\tau\})\to0$ as $n\to\infty$. Summing over the countably many values $\tau$, $\mathbb P(\bigcap_n\bigcup_{N\ge n}F_N)=0$. With $s=1/i$, $i=1,2,\dots$: $\mathcal A_N\to0$ almost surely, which is (a). The two rate bounds of (a) hold conditionally on $\mathcal G$ at each $N$, with $T=T(\mathcal G)$, by the paragraph "Parts 1–4". For (b), let $B_N$ be the event that no draw from $\pi_0$ of the first island of the run with $N$ particles equals $\mathrm{HPM}$. It contains $\{\widehat{\mathrm{HPM}}\ne\mathrm{HPM}\}$ for that run, and $\mathbb P(B_N\mid\mathcal G)=\{1-\pi_0(\mathrm{HPM})\}^{N(T+L+5)}\le\{1-\pi_0(\mathrm{HPM})\}^{N}$ almost surely. So $\mathbb P(B_N)\le\{1-\pi_0(\mathrm{HPM})\}^N$, which is summable, and almost surely only finitely many $B_N$ occur: $\widehat{\mathrm{HPM}}=\mathrm{HPM}$ for all large $N$. (c) follows from (a) as in §3.11, because $\delta_0$ depends on the data only. An event has probability one if and only if its conditional probability given $\mathcal G$ is one almost surely, so (a)–(c) hold conditionally on $\mathcal G$ as well.

*(d).* For each $g$ in the range of $\mathcal G$ let $Q_N^{g}$ be the law of $\tilde V_N$ computed from the calibration $(g,N)$ and a family of streams with the law of $U^{(N)}$. By Lemma 12 and Lemma 1(b), applied to the bounded function $\mathbf 1_E(\tilde V_N)$, for every Borel set $E$ the map $g\mapsto Q_N^g(E)$ is measurable and $\mathbb P(\tilde V_N\in E\mid\mathcal G)=Q_N^{\mathcal G}(E)$ almost surely. So $Q_N^{\mathcal G}$ is the conditional law of $\tilde V_N$ given $\mathcal G$. For every fixed $g$, §3.11(d) gives $Q_N^g\Rightarrow\mathcal N_{p+1}(0,\Sigma(g))$. Hence the conditional laws converge to $\mathcal N_{p+1}(0,\Sigma(\mathcal G))$ at every realised value of $\mathcal G$. For the pooled vector with independent islands (for each $N$ the $R$ streams independent of each other and of $\mathcal G$) the same argument gives the limit $\mathcal N_{p+1}(0,\Sigma(\mathcal G)/R)$. $\square$

### 3.13 Guarded delivery

Work on a probability space that carries the final streams and whatever drives the clock; the clock may depend on the streams and on the history of the run. Fix $N$ and the calibration. The uninterrupted run is the run of §§3.4–3.11 (I5). The guarded ideal call uses the same inputs and the same streams, under (I1)–(I4), and differs from it only in that it may stop at a checkpoint (S6). Let $C$ be the event that it returns with completed status.

By Lemma P every score is a finite positive number, so under I1 the uninterrupted run is well defined. By S6 a checkpoint reads no variate and changes no particle, weight, evidence factor, recording or scored model, and on $C$ the call was stopped at no checkpoint and has executed every operation of the uninterrupted run with the same variates. The outputs are functions of these operations. So on $C$ the guarded call delivers the outputs $\hat Z_r,\hat Z,\widehat{\mathrm{PIP}}_{r,j},\widehat{\mathrm{PIP}}_j,\widehat{\mathrm{MPM}},\widehat{\mathrm{HPM}}$ of the uninterrupted run.

Let $E$ be an error event of parts 1–4 or of the two bounds of part 5(a), defined from the outputs of the uninterrupted run, and $E^{\rm g}$ the same event defined from the delivered outputs. Then $C\cap E^{\rm g}=C\cap E\subseteq E$, so $\mathbb P(C\cap E^{\rm g})\le\mathbb P(E)$, and every bound on $\mathbb P(E)$ bounds the joint probability of $C$ and the error. For the moments, the variables $W_\ast$, $W_r\widehat{\mathrm{PIP}}_{r,j}$ and $(W_\ast-1)^2$ of the uninterrupted run are nonnegative, and on $C$ they equal the delivered ones. So
$$\mathbb E[\mathbf 1_CW_\ast]\le\mathbb EW_\ast=1,\qquad \mathbb E[\mathbf 1_CW_r\widehat{\mathrm{PIP}}_{r,j}]\le\mathrm{PIP}_j,\qquad \mathbb E[\mathbf 1_C(W_\ast-1)^2]\le\operatorname{Var}(W_\ast)\le V,$$
with $V/R$ for $W$ and independent islands (parts 1 and 2). The equalities used are those of the uninterrupted run, before restriction to $C$. Nothing here conditions on $C$. $\square$

### 3.14 The worst-case paragraph

The paragraph "Worst case" of §1.2 makes two claims about a class larger than the method's sampler. **The class.** A finite set $E$; a probability $\pi_0>0$ on $E$ and a function $d$ on $E$; $q_\varphi\propto\pi_0e^{\varphi d}$, $\pi:=q_1$, $M:=\max\pi/\pi_0$; a grid; kernels $\mathsf K_1,\dots,\mathsf K_T$ on $E$ with $q_{\xi_t}\mathsf K_t=q_{\xi_t}$; an island that starts from $N$ iid draws from $\pi_0$ and at each stage takes the evidence factor $N^{-1}\sum_le^{\Delta_td(X_{t-1}^l)}$, resamples multinomially with these weights and moves each resampled particle independently by $\mathsf K_t$; and $W:=\prod_tN^{-1}\sum_le^{\Delta_td(X_{t-1}^l)}/\pi_0(e^d)$. For this class (P1) and (P2) hold by definition, and Lemma 5 for $g=1$, Lemma 6 and the variance argument of §3.8 use nothing else. So $\mathbb EW=1$ and $\operatorname{Var}(W)\le V$ throughout the class.

**Claim 1: for given $M>1$, $N$, $T$, the supremum of $\operatorname{Var}(W)$ over the class is $V$.** Fix $0<a<1$. Let $E=\{e_1,e_2\}$, $w(e_1)=a$, $w(e_2)=M$, $\pi_0(e_1)=q:=(M-1)/(M-a)$, $\pi_0(e_2)=1-q$, so $\pi_0(w)=1$. Let $d:=\log w$, so $\pi=w\pi_0$ and $\max\pi/\pi_0=M$. Let every $\mathsf K_t$ be the identity, which preserves every law. For $0<\epsilon<1/T$ take the grid $\xi_t=t\epsilon$ ($t<T$), $\xi_T=1$. With identity moves $X_t^i=X_{t-1}^{A_t^i}$, and $W_\epsilon=\prod_{t=1}^TN^{-1}\sum_iw(X_{t-1}^i)^{\Delta_t}$.

A history is a value of $(X_0^{1:N},A_1^{1:N},\dots,A_{T-1}^{1:N})$; there are finitely many. The probability of each history and the value of $W_\epsilon$ on it are continuous functions of $\epsilon\in[0,1/T)$, the ancestor probabilities having positive denominators. At $\epsilon=0$ the first $T-1$ weights are one: the first $T-1$ resamplings are uniform and independent of the start, and $W_0=N^{-1}\sum_iw(X_0^{\mathsf A(i)})$, where $\mathsf A(i)$ is the start slot from which slot $i$ of the population after $T-1$ resamplings descends. So $\mathbb EW_\epsilon^2\to\mathbb EW_0^2$ as $\epsilon\downarrow0$, and $\mathbb EW_\epsilon=1$ for every $\epsilon$.

Let $I,J$ be independent uniform slots, independent of everything else. Then $\mathbb EW_0^2=\mathbb E[w(X_0^{\mathsf A(I)})w(X_0^{\mathsf A(J)})]$. Trace the two lineages back. They start in different slots with probability $1-1/N$. At each of the $T-1$ uniform resamplings, the parents of two different slots are independent uniform slots, so they are different with probability $1-1/N$, independently of the later resamplings; once the lineages meet they stay together. Hence $\mathbb P(\mathsf A(I)\ne\mathsf A(J))=(1-1/N)^T$. The genealogy is independent of the iid start. Given different start slots the product has mean $\pi_0(w)^2=1$; given the same start slot it has mean $\pi_0(w^2)=qa^2+(1-q)M^2=M+a-aM$. So
$$\lim_{\epsilon\downarrow0}\operatorname{Var}(W_\epsilon)=\{\pi_0(w^2)-1\}\{1-(1-1/N)^T\}=(M-1)(1-a)\{1-(1-1/N)^T\}.$$
Letting $a\downarrow0$, the supremum is at least $V$, and it is at most $V$ by the bound above. For $M=1$ the variance is zero and $V=0$. $\square$

**Claim 2: at $T=1$ there are positive weights with the given $M>1$ for which $\mathbb P(W\le a)\ge1-N(1-a)/(M-a)$.** In the example above with $T=1$ (grid $(0,1)$), $W=N^{-1}\sum_iw(X_0^i)$ with iid weights in $\{a,M\}$. $W\le a$ exactly when every weight equals $a$, an event of probability $q^N\ge1-N(1-q)=1-N(1-a)/(M-a)$. For $M=1$ the right side is $1-N\le0$ and the inequality holds for any weights. $\square$

The last two sentences of the paragraph are consequences. If $N\le(M-a)/\{2(1-a)\}$, the example has $\mathbb P(W\le a)\ge1/2$: over the class, $N$ of order $M$ is needed. If $N\ge4(T+1)M\ell/s^2$ with $0<s\le1$, then $\varepsilon_B\le s$, and part 3 gives all errors of the method's sampler at most $s$ with probability at least $1-\alpha$. For the evidence the same holds over the class, because the evidence tails (Lemma 9(c) and Lemma 10) use only (P1), (P2) and invariance. The sentence "$M_n$ can be very large and the run does not supply it" is a comment and is not used.

## 4. Checks

Boundary cases, each checked against the statement and the proof.

| Case | What happens | Verdict |
|---|---|---|
| $M_n=1$ | Then $\pi=\pi_0$, $d$ is constant, every weight is constant and $W_r=1$ surely. $V=0$: correct. The evidence tails bound probabilities that are zero, and the evidence coordinate of $\Sigma$ is zero. $(M_n-1)/(M_n-a)=0$ and indeed $W_\ast=1>a$. The bias bound is $\min\{0,\cdot\}=0$, and indeed $\mathbb E\,\widehat{\mathrm{PIP}}_{r,j}=\mathbb E[W_r\widehat{\mathrm{PIP}}_{r,j}]=\mathrm{PIP}_j$. $\varepsilon_H$ and $E_2$ stay positive: the inclusion estimates still have Monte Carlo error. In §3.14 the construction needs $M>1$; for $M=1$ the claim is trivial. | holds |
| $N=1$ | $(1-1/N)^T=0$, so $V=M_n-1$. This is the bound for any variable in $(0,M_n]$ with mean one ($\mathbb EW^2\le M_n\mathbb EW$), so it is correct and not improvable in general. Resampling returns the single particle. The recursion of §3.8 reads $A_{t+1}\le c(1-c)$. All tails hold but are weak. | holds |
| $T=1$ | $W_r$ is the mean of $N$ iid weights $\pi/\pi_0$ of the start draws; its variance is $\{\pi(\pi/\pi_0)-1\}/N\le(M_n-1)/N=V$. Lemma 9(c) has one step and is the bound for a mean of iid variables in $(0,1]$ with mean $c$. The inclusion bounds use $T+1=2$ stages: the start draws and the last generation with its marks. | holds |
| $R=1$ | $W=W_1$, the pooled estimates are the island estimates, "independent islands" is empty, and $V/R=V$. | holds |
| $p=1$ | $K=1$, $\Omega=\{\emptyset,\{1\}\}$. There is one block, so $\gamma_0=\varpi\,r=\varpi\,\mathrm{BF}$, $d\equiv0$, $\pi_0=\pi$ and $M_n=1$. The graph is empty: the neighbour swaps stay; the uniform swap stays because $\lvert S\rvert\in\{0,p\}$ always. $o_1(\cdot,1)=\pi(\{1\})$ at both states, so $\widehat{\mathrm{PIP}}_{r,1}=\mathrm{PIP}_1$ surely. All bounds hold trivially. | holds |
| $\varepsilon_B=1$ | Allowed ($\varepsilon_B\le1$). The lower evidence event at $s=1$ is $\{W_r\le0\}$, empty. | holds |
| $\varepsilon_\ast\ge1$ | The inclusion bounds say nothing but are true; the evidence bound is $\varepsilon_H$ unless $\varepsilon_B\le1$. | holds |
| $\mathrm{PIP}_j\pm s\notin(0,1)$ | The event is empty (Lemma 10). | holds |
| $S\cup\{j\}\notin\Omega$ | $\gamma_\varphi=0$ there, $o_j=0$, the Gibbs step stays and the pair contributes $0$ in Lemma 4(b). | holds |
| $L=0$ | $\mathbf K_T$ has five rounds; nothing changes. | holds |
| $u<2/k$ in Lemma 9 | Needed so that the argument of each application of $\psi_+$ is below 2 (the last iterate itself may exceed 2). In Lemma 10 (B) $ku<1/2$; in the upper evidence tail $u<2/T$ with $j=T$. | holds |
| A tie for the largest posterior mass | $\mathrm{HPM}$ is defined by the total order $\succ$, and part 4 is for that model. | holds |
| Some $\mathrm{PIP}_j=1/2$ | Part 5(c) excludes it; the margin condition of part 3 cannot hold; the error bounds still hold. | holds |

Exact numerical check of Lemma 9 and of the new tails: the script in the Appendix of `phase1/round2/MERGED.md` enumerates every history of small samplers ($N\le4$, $T\le4$, two or three states, identity or Metropolis moves) and finds the largest ratio of a left side to its bound equal to $0.99999$. Prover-A4 reran it independently and obtained the same output, `0.9999892349365658`. It checks the inequalities at small sizes only, in floating point, and is not part of the proof.

## 5. Open points

- **O1 (reading of the assumptions): ruled.** The judge ruled (phase 2, round 1) that the way a draw is made is a reading of rows I1–I2, not a new assumption, on condition J2P-2. §2.2 now states it as (M2), and the former (M4) is the derived statement (C3). Nothing goes back to phase 1. The reading stays in §2.2, in plain view, for the owner's signature.
- **O2 (no change to the statement was needed).** Every clause of §1.2 is proved as approved, including the worst-case paragraph (§3.14).
- **O3 (the setting): ruled editorial.** §1.1 differs from the approved text only by the two pointers.
- **O4 (citations): closed.** V1, V2 and V3 are verified (§6). No citation is pending.
- **O5 (standard facts): closed.** The normal-law facts are now cited (G1) or proved (G2)–(G4). §6 lists the elementary facts that the judge ruled need no citation.
- **O6 (scope).** The exact check covers the inequalities of Lemma 9 at small sizes; the engine and the 1M engine are outside phase 2. Sharpness for the method's own moves on regression targets, and finite-precision error, are outside the conclusions.
- **O7 (where the citations now enter).** V1 (Fubini) was used only for a random calibration in round 1. It is now also used in Lemma G, hence in part 5(d) at a fixed calibration, together with V3. Parts 1–4, part 5(a)–(c) at a fixed calibration, guarded delivery and the worst-case paragraph use no citation.

## 6. Citations used

**Verified citations.** All three are from R. Durrett (2019), *Probability: Theory and Examples*, 5th edition, Cambridge University Press, DOI 10.1017/9781108591034. Read by the verifier: the author's Version 5 of 11 January 2019 (its page numbers; the Cambridge pagination was not checked).
- **V1.** Fubini's theorem. R. Durrett (2019), *Probability: Theory and Examples*, 5th edition, Cambridge University Press, DOI 10.1017/9781108591034. Read: the author's Version 5 of 11 January 2019 (its page numbers; the Cambridge pagination was not checked). Theorem 1.7.2, statement p. 38, proof pp. 39–40. Example 4.1.7, pp. 209–210, for the form of Lemma 1(b). VERIFIED (`phase2/round1/CITE_VERIFY.md`). Used in Lemma 1(b) and in Lemma G.
- **V2.** Existence and uniqueness of the product measure. Theorem 1.7.1, p. 38: "There is a unique measure $\mu$ on $\mathcal F$ with $\mu(A\times B)=\mu_1(A)\mu_2(B)$", for two $\sigma$-finite measure spaces. VERIFIED (`phase2/round2/CITE_VERIFY.md`). Used in Lemma 1(b), for the law of an independent pair; the spaces are general, so the sequence space of the streams is covered. The law of a stream is given by (I2) and is not constructed here.
- **V3.** Characteristic function of the standard normal law. Example 3.3.5, p. 126: density $(2\pi)^{-1/2}\exp(-x^2/2)$, characteristic function $\exp(-t^2/2)$. VERIFIED (`phase2/round2/CITE_VERIFY.md`). Used for (G1) only. The record also has the scaling remark on p. 127 with Theorem 3.3.1(e); (G2) is obtained here by a substitution and does not need it. The verifier also recorded the multivariate formula (Theorem 3.10.7, p. 200, and the construction on pp. 201–202); it agrees with (G3), which is proved here and does not rely on it.

**Citations to verify.** None.

**Not used in the proof.** Lit-1 (Chopin 2004) and Lit-2 (Marion, Mathews and Schmidler, arXiv:1803.09365v3), verified in `phase1/round1/CITE_VERIFY.md`, support rows S1 and S2 only.

**Proved here, named for attribution only.** Lemma 7 is Hoeffding's lemma: W. Hoeffding (1963), "Probability inequalities for sums of bounded random variables", *Journal of the American Statistical Association* 58(301), 13–30, DOI 10.1080/01621459.1963.10500830. Lemma 11 is the tight case of Lévy's continuity theorem for a normal limit. The first Borel–Cantelli lemma and Slutsky's lemma are written out in §3.11(a) and §3.11(d) Step 5. None of these is used as a citation.

**Inputs from other theorems.** None.

**Standard facts used without citation** (ruled by the judge, phase 2, round 1). $\int\phi_d=1$ and $\int\lvert x\rvert^2\phi_d=d$; Markov's and the Cauchy–Schwarz inequality; the union bound; Taylor's formula; convexity of the exponential; and the definition of conditional expectation.
