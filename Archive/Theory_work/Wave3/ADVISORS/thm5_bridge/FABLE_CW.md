# Bridge problem — answer of theorist FABLE_CW (2026-12-05)

Sources read: `PACKET.md`, `p_setting.md`, `p_assump.md`, `p_thmS.md`, `p_thm4.md`. No forbidden path was opened. No repo edit, no cluster compute. One local toy simulation (plain Python, 64 states) is reported in §0.5.
Every literature pointer below is **unverified** (written from memory; a verifier must read the paper).

Notation. $\gamma(S):=\varpi(S)m(S)$, $\pi(S)=\Pi(S\mid D_n)=\gamma(S)/Z$. For a model $\hat A$: $\delta_{\hat A}:=1-\pi(\hat A)$. $\delta:=\delta_{S_0}$, so $\delta=O_P(r_n)$ by Theorem 2(b). $W_r:=\hat Z_r/Z$. $B$ is the number of neighbour-swap labels ($B\le16$).

---

## 0. Four deterministic lemmas (any valid data set; they carry all three theorems)

These use no assumption on the data, on $N,R,T,L$, or on mixing.

### 0.1 Lemma L (list). 
Let $\mathcal S$ be the scored set and $\mathrm{PIP}^{\rm list}_j:=\sum_{S\in\mathcal S,\,j\in S}\gamma(S)\big/\sum_{S\in\mathcal S}\gamma(S)$. Then
$$\max_j\big|\mathrm{PIP}^{\rm list}_j-\mathrm{PIP}_j\big|\le1-\pi(\mathcal S).$$
If $S_0\in\mathcal S$ and $\mathrm{HPM}=S_0$, then $\widehat{\mathrm{HPM}}=S_0$ and $\max_j|\mathrm{PIP}^{\rm list}_j-\mathbf 1\{j\in S_0\}|\le 2\delta$.
*Proof.* $\mathrm{PIP}^{\rm list}_j=\pi(j\in S\mid S\in\mathcal S)$; conditioning on a set of mass $\pi(\mathcal S)$ moves any probability by at most $1-\pi(\mathcal S)$. $\square$

So the best model and the list quantities need only **one hit**: the truth must be scored once. This is a search statement, not a mixing statement.

### 0.2 Lemma S (stay).
Let $\hat A\in\Omega$ and let the target at temperature $\varphi$ be $q_\varphi$. A particle at $\hat A$ before a round at $\varphi$ is at $\hat A$ before **every** step of that round with probability at least
$$1-(B+3)\,\frac{1-q_\varphi(\hat A)}{q_\varphi(\hat A)} .$$
*Proof.* Each elementary step $P_\ell$ is $q_\varphi$-reversible, so $q_\varphi(\hat A)P_\ell(\hat A,\hat A^c)=\sum_{y\ne\hat A}q_\varphi(y)P_\ell(y,\hat A)$. For Gibbs $j$ only $y=\hat A\triangle\{j\}$ contributes, and these $y$ are distinct, so the $p$ Gibbs labels **together** contribute at most $1-q_\varphi(\hat A)$. Each of the $B+1$ swap labels and the independence label contributes at most $1-q_\varphi(\hat A)$. Union bound over the steps, in any order. $\square$

The point: the $p$ Gibbs steps cost one unit in total, not $p$ units.

### 0.3 Lemma U (evidence-weighted transfer).
For an island $r$ let $h_{\rm bad}(\text{terminal record}):=\mathbf 1\{$some state $y_{u,j}$, $u\le4$, $j\le p$, differs from $\hat A\}$ and $\mathsf B_r:=N^{-1}\sum_ih_{\rm bad}(X_T^i)$ (the fraction of particles whose measured recordings are not all taken at $\hat A$). Then
$$\max_j\big|\widehat{\mathrm{PIP}}_{r,j}-\mathbf 1\{j\in\hat A\}\big|\le\mathsf B_r+\frac{\delta_{\hat A}}{1-\delta_{\hat A}},\qquad \mathbb E\big[W_r\,\mathsf B_r\big]\le c_B\,\frac{\delta_{\hat A}}{1-\delta_{\hat A}},\quad c_B:=4B+13 .$$
Hence for all $a,t>0$: $\ \mathbb P\big(\mathsf B_r>t,\ \hat Z_r\ge aZ\big)\le c_B\delta_{\hat A}/\{(1-\delta_{\hat A})\,a\,t\}$.
*Proof.* On a good path every recording is $o_j(\hat A,1)$, and $|o_j(\hat A,1)-\mathbf 1\{j\in\hat A\}|\le\pi(\hat A\triangle\{j\})/\pi(\hat A)\le\delta_{\hat A}/(1-\delta_{\hat A})$. The identity $\mathbb E[\hat Z_r\,N^{-1}\sum_ih(X_T^i)]=Z\,\pi\mathbf K_T(h)$ holds for every $h:\mathfrak P\to[0,1]$ (the unbiasedness of the unnormalised particle measure; Theorem 4 part 1 is the case $h=h_j$; Del Moral 2004, *Feynman–Kac Formulae*, Thm 7.4.2, unverified). Under $\pi\mathbf K_T$ the state before measured round 1 has law $\pi$ (invariance), so it differs from $\hat A$ with probability $\delta_{\hat A}$; Lemma S at $\varphi=1$ bounds leaving in four rounds by $4(B+3)\delta_{\hat A}/(1-\delta_{\hat A})$. Markov's inequality gives the last display. $\square$

The point: **the only thing that can make the inclusion estimates wrong is an evidence estimate that is far too small.** Neither $N$ nor $M_n$ appears.

### 0.4 Lemma A (anchor: mass and evidence floor).
Fix $\hat A\in\Omega$ with $|\hat A|+\max_b|C_b|\le K$. Define the **anchored tables** and the **anchored start law**
$$r_b^{\hat A}(U):=\frac{\gamma\big((\hat A\setminus C_b)\cup U\big)}{\gamma(\hat A)}\quad(U\subseteq C_b),\qquad \pi_0^{\hat A}(S)\ \propto\ \prod_{b}r_b^{\hat A}(S\cap C_b)\quad\text{on }\Omega .$$
(Each table entry is the exact posterior odds of changing block $b$ only. The law is the product of the block conditionals at the anchor. Lemma 0's backward sampler draws from it with size weights $w\equiv1$.) Then:
- (i) $\pi_0^{\hat A}(\hat A)\ \ge\ \exp\{-\delta_{\hat A}/(1-\delta_{\hat A})\}\ \ge\ 1-\delta_{\hat A}/(1-\delta_{\hat A})$, for **every** partition into blocks.
- (ii) Along the tempering path, $q_\varphi(\hat A)\ge\pi_0^{\hat A}(\hat A)^{1-\varphi}\,\pi(\hat A)^{\varphi}$ for all $\varphi\in[0,1]$.
- (iii) With $f_u$ the fraction of particles at $\hat A$ after stage $u$ ($f_0$: at the start), for every $t\le T$,
$$\frac{\hat Z_{(t)}}{Z_t}\ \ge\ \frac{q_t(\hat A)}{q_0(\hat A)}\prod_{u=0}^{t-1}f_u .$$
*Proof.* (i) $\pi_0^{\hat A}(\hat A)\ge\prod_b(1+\epsilon_b)^{-1}$ with $\epsilon_b=\sum_{U\ne\hat A\cap C_b}\pi((\hat A\setminus C_b)\cup U)/\pi(\hat A)$; the models in these sums are distinct, so $\sum_b\epsilon_b\le\delta_{\hat A}/(1-\delta_{\hat A})$. (Restricting the product law to $\Omega$ only raises the mass.) (ii) $q_\varphi\propto(\pi_0^{\hat A})^{1-\varphi}\pi^{\varphi}$ and the normaliser is at most one by Hölder. (iii) $\hat Z_{(t)}/Z_t=\prod_{u\le t}\eta^N_{u-1}(G_u)/q_{u-1}(G_u)$, $\eta^N_{u-1}(G_u)\ge f_{u-1}G_u(\hat A)$, and $G_u(\hat A)/q_{u-1}(G_u)=q_u(\hat A)/q_{u-1}(\hat A)$ telescopes. $\square$

### 0.5 Numeric sanity check (toy, not evidence for the theorems)
$p=6$, random rough landscape with one dominant model, singleton blocks, anchored start, Gibbs + independence steps, $(N,T)\in\{(1,5),(4,20),(25,8)\}$, 8 landscapes, 400 runs each. The mean bad fraction was below the bound of Theorem I(a) in all 24 cases, while $M_n$ ranged from $10^{17}$ to $10^{29}$. The bound was loose (as expected from a worst-case argument).

---

## Candidate 1 (rank 1). Anchored SMC-BVS: all three reports are consistent, for every $N$

### 1.1 Statement

**Algorithm changes (two, both in the frozen calibration; the island code is untouched).**
- **(P) Stepwise pilot.** Start at $\emptyset$. *Forward:* add the predictor that most increases $\gamma$; stop when no addition increases it. *Backward:* from the stopped model delete, one at a time, the predictor whose deletion gives the largest $\gamma$, down to $\emptyset$. Score every model on the path. $\hat A:=$ the $\succ$-best model scored so far (pilot path, and the calibration run if any).
- **(A) Anchored start law.** Replace the tables $r_b(U)=\mathrm{BF}(U)$ by $r_b^{\hat A}(U)$ of Lemma A, with size weights $w\equiv1$. Start draws and independence proposals use $\pi_0^{\hat A}$; $d:=\log\gamma-\log\gamma(\hat A)-\sum_b\log r^{\hat A}_b$. Nothing else changes.

**Extra assumptions (for the unconditional part (b) only).**
- **A8 (floor on logarithmic windows).** For every fixed $c>0$ there is $n_c$ such that A7′(a) holds for every set $J$ of at most $c\log n$ predictors outside $S_0$, for $n\ge n_c$ (same $\varphi$).
- **A9 (effects slightly above the threshold).** $\sqrt n\,b_{\min}\big/\sqrt{\log n\,\log p}\to\infty$. (Every fixed standardised effect, i.e. the regime of Corollary 1, satisfies A9.)

**Theorem I.**
**(a) Any data, any anchor.** For every valid data set, every frozen calibration using $\pi_0^{\hat A}$ with $\delta_{\hat A}<1/2$, and all $N,R\ge1$, $L\ge0$, $T\ge1$:
$$\mathbb E\Big[\max_{1\le j\le p}\big|\widehat{\mathrm{PIP}}_j-\mathbf 1\{j\in\hat A\}\big|\Big]\ \le\ (T+4B+14)\,\frac{\delta_{\hat A}}{(1-2\delta_{\hat A})^{2}},$$
so $\mathbb P(\widehat{\mathrm{MPM}}\ne\hat A)\le2(T+4B+14)\delta_{\hat A}/(1-2\delta_{\hat A})^2$. Also $\hat A$ is scored, and $\mathbb P(\hat Z_r<Z/2)\le 2T\delta_{\hat A}/(1-2\delta_{\hat A})^2$ for each island.
**(b) Consistency with no premise on the run.** Assume A1–A6 with $1\le s_0\le s$, A7′ with $C_\beta>C_{\rm sel}$, A8 and A9. Let the number of tempering steps satisfy $T=o(\sqrt{n/\log n})$; $N,R,L$ and the grid are otherwise arbitrary (they may depend on the data through the calibration). Then
$$P^*(\hat A=S_0)\to1,\qquad \max_{1\le j\le p}\big|\widehat{\mathrm{PIP}}_j-\mathbf 1\{j\in S_0\}\big|=O_P(T\,r_n)\to0,\qquad P\big(\widehat{\mathrm{MPM}}=\widehat{\mathrm{HPM}}=S_0\big)\to1,$$
with probability over the data and the streams.
**(c) Soundness without A8–A9.** Under the assumptions of Theorem II below, (b) holds on the event that the anchor passes the check (C1)–(C2) of Theorem II, whatever search produced the anchor: $P(\text{check passes and a report is wrong})\to0$.

*Plain English.* Find a candidate model by ordinary stepwise search. Build the start law from the exact posterior odds of changing one block at a time around that candidate. If the candidate holds posterior mass $1-\delta$, every reported inclusion probability is within about $T\delta$ of the candidate's indicator, for any number of particles. Theorem 2 makes $\delta$ of order $\sqrt{\log n/n}$ at the truth.

### 1.2 Assumptions and credibility routes
| Assumption | Route |
|---|---|
| A1–A7′ | given (locked). |
| A8 | **Literature (unverified).** Fixed eigenvalue floor on all models up to a growing size: Song & Liang (2023), *Nearly optimal Bayesian shrinkage for high-dimensional regression*, Sci. China Math. 66:409–442, condition A1(3) ($\lambda_{\min}(X_\xi^\top X_\xi)\ge n\lambda_0$ for $|\xi|\le\bar p$, $\bar p\succ s$); Narisetty & He (2014), Ann. Statist. 42:789–817, Condition 4.5; Yang, Wainwright & Jordan (2016), Ann. Statist. 44:2497–2532, Assumption B; Zhang (2011), IEEE Trans. Inform. Theory 57:4689–4708 (sparse eigenvalue condition for forward–backward greedy). It is also the project's own earlier design condition (draft Thm 3.2: fixed floor on a window of $5(A+1)(s_0+1)\log n$; see the note to Cor S1). A8 is weaker than these: it is anchored at $S_0$. |
| A9 | **Fundamental/literature.** Contains Corollary 1's fixed effects. Literature for greedy screening uses stronger polynomial rates: Wang (2009), JASA 104:1512–1524, condition (C3) $\beta_{\min}\ge\nu_\beta n^{-\xi_{\min}}$ (unverified). |
| $T=o(\sqrt{n/\log n})$ | **Fundamental**: a cap on the number of tempering steps, which we control. |
| (P), (A) | design choices we control. |

A9 can be traded. (i) If $b_{\max}\le C_r b_{\min}$ (comparable effects, as in design S1), the pilot covers $S_0$ in a **fixed** number of steps, A8 is needed only on windows of a fixed size, and A9 becomes $\varphi^2b_{\min}\ge C\sqrt{\log p/n}$ with a constant $C(s,\varphi,C_r)$: the threshold order of Theorem 2(b). (ii) Under (c) neither A8 nor A9 is used.

### 1.3 Algorithm changes and cost (flagged)
1. **Pilot (P).** $\hat k\cdot p$ rank-one score updates for the forward part ($\hat k=O(\log n)$ steps in theory, about $s_0$ in practice) and $\hat k^2/2$ for the backward part. This is the cost of about $\hat k$ single-particle sweeps, against $RN(T+L+4)\approx3\times10^6$ sweeps in the $p=10^6$ setting. Negligible.
2. **Anchored tables (A).** Same number of table entries as now. Each entry scores a model with $|\hat A|$ more predictors, with the anchor's factorisation reused. My estimate is 2–6 times the current table-building time and the same memory. **Not measured.**
3. **Theorem 4 must be re-read with the new tables.** Its proof is stated to use only $\Omega$ finite, $m,\varpi>0$ and exact draws from a positive start law; the anchored law is positive on $\Omega$ and Lemma 0 holds for any positive size weights. I expect Theorem 4 to hold verbatim with $M_n$ replaced by $M_n^{\hat A}=\max\pi/\pi_0^{\hat A}$. This is a line check, not done here.
4. **Optional (defensive islands).** Keep some islands on the old start law and pool islands with weights $\hat Z_r$ instead of $1/R$ (see Theorem II, C3′). Part (b) survives if at least a fixed fraction of islands is anchored. With equal-weight pooling it does not survive. Cost: none. Risk: evidence-weighted pooling can be dominated by one island (Vergé, Dubarry, Del Moral & Moulines 2015, Stat. Comput. 25:243–260, unverified).

### 1.4 Proof sketch
**(a)** Write $\bar\delta:=\max\{1-\pi_0^{\hat A}(\hat A),\,\delta_{\hat A}\}\le\delta_{\hat A}/(1-\delta_{\hat A})$ (Lemma A(i)); then $q_t(\hat A)\ge1-\bar\delta$ for all $t$ (Lemma A(ii)). Put $g_t:=\prod_{u\le t}f_u$ and $W_t:=\hat Z_{(t)}/Z_t$. Lemma A(iii) gives $W_t\ge g_{t-1}(1-\bar\delta)$. Unbiasedness at stage $t$ and invariance of the round give $\mathbb E[W_t(1-f_t)]=1-q_t(\hat A)\le\bar\delta$. Therefore
$$1-g_t=(1-g_{t-1})+g_{t-1}(1-f_t)\le(1-g_{t-1})+\frac{W_t(1-f_t)}{1-\bar\delta},\qquad\text{so}\qquad\mathbb E[1-g_{T-1}]\le\frac{T\bar\delta}{1-\bar\delta}.$$
At the last stage $W_T\ge g_{T-1}(1-\delta_{\hat A})$ and Lemma U gives $\mathbb E[g_{T-1}\mathsf B_r]\le c_B\delta_{\hat A}/(1-\delta_{\hat A})^2$. Since $\mathsf B_r\le g_{T-1}\mathsf B_r+(1-g_{T-1})$, $\mathbb E\mathsf B_r\le(T+c_B)\delta_{\hat A}/(1-2\delta_{\hat A})^2$. Add the recording error $\delta_{\hat A}/(1-\delta_{\hat A})$ and average over islands (no independence needed). The evidence claim is $W_T\ge g_{T-1}(1-\delta_{\hat A})$ with Markov. Each step is exact; there is no particle-number asymptotics.
**(b)** needs $\hat A=S_0$ with probability tending to one; then $\delta_{\hat A}=\delta=O_P(r_n)$ and $\mathrm{HPM}=S_0$ by Theorem 2(b). Pilot lemmas, on the design event of Theorem 2 extended to logarithmic windows (sample floors from A4+A8, as in the shared lemma L-DES):
- *P1 (forward progress).* While $M=S_0\setminus S\neq\emptyset$ and $|S\setminus S_0|\le c\log n$: $r(S):=\lVert(I-P_S)\mu\rVert^2\ge\varphi^2n\sigma_*^2b_{\min}^2(1-o(1))$ and some $j\in M$ has signal gain at least $\varphi^2r(S)/|M|$ (Cauchy–Schwarz plus the floor; A8). The noise part of any single gain is at most $\sigma_*^2\,2(|S|+s+1)\log p\,(1+o(1))$ uniformly over the window (A1, union bound). By A9 the signal gain dominates, the selected predictor (true or not) removes at least the fraction $\varphi^2/(4s)$ of $r(S)$, and since $r(\emptyset)\le\bar\kappa\sigma_*^2n(1+o(1))$ (A6) the path contains $S_0$ after at most $k^*=\lceil(4s/\varphi^2)\log n\rceil$ steps.
- *P2 (automatic stop).* After $S\supseteq S_0$ each further addition must pay $\log(2p)+\tfrac12\log n-O(\log\log n)$ in log score, while $m$ additions gain at most $\tfrac12\max_{|T|\le k^*+m}\chi^2$-type noise $\le(k^*+m)\log p\,(1+o(1))$ (exact $\chi^2$ laws on the weak window, A5). So $m\le2Ak^*(1+o(1))$: the stopped model has $O(\log n)$ predictors and contains $S_0$.
- *P3 (backward path passes through $S_0$).* On a superset $S\supseteq S_0$ in the window, deleting a true predictor costs at least $(\sqrt n\sigma_*b_{\min}\varphi-\sigma_*\tau)^2$ in residual sum of squares and deleting a null costs at most $\sigma_*^2\tau^2$, $\tau^2=2(|S|+1)\log p(1+o(1))$. By A9 nulls are deleted first, so the path visits $S_0$. This path does not ask a deletion to be favourable, so the pairs of O2 do not stop it.
- *P4.* $S_0$ is scored and $\mathrm{HPM}=S_0$, so $\hat A=S_0$.
The ridge and determinant terms of $m(S)$ change log scores by $O(1)$ per step on these windows (A6 bounds $\lVert y\rVert^2$); they do not affect P1–P3.
**(c)** is Theorem II(i).

### 1.5 Consistency with O1–O3 and the measured facts
- **O1.** No claim is uniform over starting points. The trap of size $n/\log n$ is never used: all control is on windows of $O(\log n)$ predictors around $S_0$. O1's design (independent columns) satisfies A8, and the pilot succeeds there.
- **O2.** Particles held at $S_0\cup\{j,k\}$ are counted as bad; their expected weighted fraction is at most $O(T\delta)$. Part (a) is a bound on the fraction, not on every particle. The pilot's backward path is by smallest loss, not by favourable single deletions.
- **O3.** Sets of size $n^{2/3}$ never enter the argument.
- **Start mass and column order.** Lemma A(i) is free of the partition: $\pi_0^{\hat A}(S_0)\ge\exp\{-(1-\Pi)/\Pi\}$ with $\Pi=\Pi(S_0\mid D_n)$, e.g. at least $0.18$ at $\Pi=0.37$, for every column order (measured now: $e^{-7}$ to $e^{-50}$ shuffled).
- **$M_n\approx2.5\times10^9$.** Not used. $M_n^{\hat A}$ can still be huge (far models); the proof never needs it.
- **$\Pi(S_0\mid D_n)\approx0.06$–$0.6$ and $T\approx34$–$60$.** At these sizes the bound in (a) exceeds one. **Theorem I is an asymptotic statement; at the measured sample sizes it certifies nothing**, exactly like Theorem 2 with its beta-min constant. Finite-sample accuracy stays with Theorem 4.
- **Recovery 92–98 %, failure at $u=1$.** Consistent: the pilot needs detectable effects.

### 1.6 Difficulty, main risk, what is new
- **Days.** (a): 2–3 (short, exact). Theorem 4 re-read with anchored tables: 1–2. Pilot lemmas P1–P3 with the method's exact score: 6–9. Total about 10–14.
- **Main risk.** P2 (the stopping bound) is the least routine step; if it fails, cap the forward path at $\lceil c\log n\rceil$ steps (a tuning constant enters). Second risk: a referee may say the pilot does the work. Reply: (a) is a statement about the sampler for any anchor, and (c) removes the pilot's assumptions.
- **New.** (1) The evidence-weighted transfer (Lemma U) with the telescoping evidence floor (Lemma A(iii)): an SMC error bound with **no $N$ and no $M_n$**, linear in $T\delta$. (2) The anchored block law and its partition-free mass bound. (3) The observation that $p$ Gibbs steps cost one unit in Lemma S.

### 1.7 What it buys against an empirical run condition
No measured quantity enters. The premise "the run found and kept the mode" is replaced by a construction that provably does so. It also removes the measured dependence of the start mass on the column order.

---

## Candidate 2 (rank 2). A sound certificate for the unchanged sampler

The sampler is not modified. After the run, three checks are computed. The theorem says that a run which passes them cannot be wrong, except with probability tending to zero. Nothing is assumed about the run.

### 2.1 Statement

Fix a cap $u$ (e.g. $u=16$, the block-size cap) and a level $a\in(0,1]$ (e.g. $a=1/2$). Let $\hat S:=\widehat{\mathrm{HPM}}$.
- **(C1) Add-stationary and small.** $|\hat S|\le u$ and $\gamma(\hat S\cup\{j\})\le\gamma(\hat S)$ for every $j\notin\hat S$. ($p$ scores.)
- **(C2) Best of its subsets.** No subset of $\hat S$ is $\succ$-better than $\hat S$. ($2^{|\hat S|}$ scores.)
- **(C3) Evidence ratio.** $\min_r\hat Z_r\ \ge\ a\,\gamma(\hat S)$. (Free.)
  **(C3′)** variant, if islands are pooled with weights $\hat Z_r$: $\hat Z\ge a\,\gamma(\hat S)$.

**Assumption A7⁺ (replaces A7′ in this theorem).** (a) A7′(a) for sets $J$ of at most $\max\{j_0,u\}$ predictors. (b) A7′(b) with $C_\beta>C_{\rm sel}$, and in addition $\varphi^2b_{\min}\ge C_{\rm cert}\sqrt{\log(p\sqrt n)/n}$ for a fixed $C_{\rm cert}>\sqrt{2(u+s+1)}+2$ (constant not optimised, not line-checked).

**Theorem II.** Assume A1–A6 with $1\le s_0\le s$, and A7⁺. Consider any run of the sampler under (I1)–(I5): any calibration, grid, $N$, $R$, $L$, $T$.
- **(i) Best model and list quantities.** $P\big(\text{C1, C2 hold and }\hat S\ne S_0\big)\to0$. On $\{\text{C1, C2}\}$, except on an event of probability tending to zero, $\widehat{\mathrm{HPM}}=S_0$ and $\max_j|\mathrm{PIP}^{\rm list}_j-\mathrm{PIP}_j|\le1-\Pi(S_0\mid D_n)=O_P(r_n)$.
- **(ii) Primary inclusion estimates.** For every sequence $t_n$ with $r_n/t_n\to0$,
$$P\Big(\text{C1, C2, C3 hold and }\max_{1\le j\le p}\big|\widehat{\mathrm{PIP}}_j-\mathbf 1\{j\in S_0\}\big|>t_n\Big)\to0,\qquad P\big(\text{C1, C2, C3 hold and }\widehat{\mathrm{MPM}}\ne S_0\big)\to0 .$$
  The same holds with C3′ for the evidence-weighted pooled estimate.
- **(iii) The check is not vacuous.** If $\widehat{\mathrm{HPM}}=S_0$ then C1 and C2 hold with probability tending to one. For the anchored sampler of Theorem I, C3 with $a=1/2$ holds with probability tending to one.

The limits in (i)–(ii) are uniform over the run configuration: the bound is $P^*(\text{data event fails})+c_B\,\delta/\{(1-\delta)^2a\,t_n\}$, and no property of the run enters.

*Plain English.* (C1)–(C2): the best model found is small, no single predictor can be added with profit, and none of its subsets is better. Then it is the true model. (C3): each island's evidence estimate is at least a fixed fraction of the weight of that one model. Then the reported inclusion probabilities are right. A sampler that failed to find or to hold the truth fails the check.

### 2.2 Assumptions and credibility routes
| Assumption | Route |
|---|---|
| A1–A6, A7′ | given. |
| A7⁺(a) with $u>j_0$ | same type as A7′(a) (a fixed-size anchored window); literature as for A8 (unverified). With $u\le j_0$ nothing is added. |
| A7⁺(b), the factor $\varphi^2$ | same type as A7′(b) with a larger constant when $\varphi<1$. Holds under Corollary 1's fixed effects. The extra $\varphi$ is needed: two true predictors with correlation $1-\varphi^2$ and opposite effects each have single-addition gain $n b^2\varphi^4$, not $nb^2\varphi^2$. |
| checks C1–C3 | computed on the run; they are observed, not assumed. |

### 2.3 Algorithm change and cost (flagged)
None to the sampler. A post-run check: $p+2^{|\hat S|}$ scores (for $|\hat S|\le16$: at most $p+65{,}536$), less than one particle-sweep. Optional: evidence-weighted pooling (C3′), cost zero, so that one collapsed island does not fail the check.

### 2.4 Proof sketch
- **Lemma C (add-stationary small models contain $S_0$).** With probability tending to one, every $S$ with $|S\setminus S_0|\le u$ and $S\not\supseteq S_0$ has some $j\in S_0\setminus S$ with $\gamma(S\cup\{j\})>\gamma(S)$. *Sketch.* On the window $S\cup S_0$ (A7⁺(a), A4): $r(S)\ge\varphi^2n\sigma_*^2\sum_{M}b_j^2$ and the best missing true predictor has signal gain at least $\varphi^2r(S)/|M|\ge\varphi^4n\sigma_*^2b_{\min}^2\ge\sigma_*^2C_{\rm cert}^2\log(p\sqrt n)$ (A7⁺(b)). The noise part of a single gain is at most $\sigma_*^2\,2(u+s+1)\log p(1+o(1))$ uniformly over the at most $p^{u+s+1}$ directions (A1). If $r(S)\le n\sigma_*^2$ the log-score gain is at least $\tfrac14(C_{\rm cert}-\sqrt{2(u+s+1)})^2\log(p\sqrt n)(1-o(1))$, which exceeds the price $\log(2p)+\tfrac12\log(n+1)$; if $r(S)>n\sigma_*^2$ the gain is of order $n$. (A6 bounds $\lVert y\rVert^2$ for the ridge terms.)
- **(i).** If C1 holds, Lemma C gives $\hat S\supseteq S_0$. By Theorem 2(b) $S_0=\mathrm{HPM}$ is the $\succ$-largest model, and it is a subset of $\hat S$; C2 then forces $\hat S=S_0$. The list claim is Lemma L.
- **(ii).** On the data event, C1–C2 give $\gamma(\hat S)=\gamma(S_0)\ge(1-\delta)Z$, so C3 gives $W_r\ge a(1-\delta)$ for every island. Lemma U with $\hat A=S_0$: $P(\text{mean}_r\mathsf B_r>t,\ \min_rW_r\ge a(1-\delta)\mid D_n)\le c_B\delta/\{(1-\delta)^2at\}$. Then $\max_j|\widehat{\mathrm{PIP}}_j-\mathbf 1\{j\in S_0\}|\le\text{mean}_r\mathsf B_r+\delta/(1-\delta)$. For C3′ replace the mean by the $\hat Z_r$-weighted mean; the same Markov step applies to $R^{-1}\sum_rW_r\mathsf B_r$.
- **(iii).** At $S_0$: $\gamma(S_0\cup\{j\})\le Z\delta<\gamma(S_0)$ once $\delta<1/2$, and $S_0$ is the global maximiser. For the anchored sampler, Theorem I(a) gives $\hat Z_r\ge Z/2\ge\gamma(S_0)/2$.

Why C2 uses all subsets: at $S_0\cup\{j,k\}$ of O2 no single deletion need be favourable, so a single-deletion check would pass a wrong model.
Why C1–C2 are needed before C3: if the truth was never scored, $\gamma(\hat S)\ll Z$ and C3 could pass on a run stuck in a local region. An upper bound on $Z$ cannot come from the run alone ($\mathbb E\hat Z=Z$ limits over-estimation only, Remark 4.0); it comes from Theorem 2 through $Z\le\gamma(S_0)/(1-\delta)$.

### 2.5 Consistency with O1–O3 and the measured facts
- **O1–O3.** The theorem makes no claim that a run passes. A run trapped as in O1 or holding O2 pairs fails C1/C2 or C3. O3's large sets fail $|\hat S|\le u$.
- **Evidence shortfalls measured (Remark 4.0): factor $\ge36$ at $n=100$, about 3 at $p=10^6$.** These are C3-type statistics. With $a=1/2$ the first run fails; the second passes only if $\Pi(S_0\mid D_n)\le2/3$, since $\hat Z_r/\gamma(\hat S)\approx(1/3)/\Pi(S_0\mid D_n)$. This matches the diagnostic direction.
- **$\Pi(S_0\mid D_n)\approx0.06$–$0.6$.** The guarantee is asymptotic ($\delta\to0$); at these values the bound $c_B\delta/(at)$ is not small. Stated plainly: the certificate is proved sound only in the limit.
- **$M_n$, start mass.** Not used.

### 2.6 Difficulty, main risk, what is new
- **Days.** Lemma C with the exact score: 4–6. Lemma U and assembly: 1–2. Total about 6–8.
- **Main risk.** The unknown window: soundness needs $|\hat S\setminus S_0|\le u$ with the floor on that window; I impose it through the cap $u$ in A7⁺(a). The constant $C_{\rm cert}$ grows like $\sqrt u$.
- **New.** A *verified* condition instead of an *assumed* one: the probability of "passes and wrong" tends to zero for every run. The mechanism for the primary estimates (Lemma U: only an evidence shortfall can hurt, and Theorem 2 turns the unknown $Z$ into the observable $\gamma(\hat S)$) is, to my knowledge, not in the SMC literature in this form.

### 2.7 What it buys against an empirical run condition
An empirical premise says "we measured that runs behave". Theorem II says "this run was checked, and a checked run is right". The premise disappears from the theorem; what remains empirical is only how often runs pass, which is reported, not assumed. It needs no change to the sampler and no assumption beyond a constant in the beta-min.

---

## Candidate 3 (rank 3). Search only: best model and list quantities, at almost no cost

### 3.1 Statement
**Algorithm change.** Add the stepwise pilot (P) of Candidate 1 and score its path. The start law, the islands and all estimates stay as they are.

**Theorem III.** Assume A1–A6 with $1\le s_0\le s$, A7′ with $C_\beta>C_{\rm sel}$, A8 and A9. For every calibration and all $N,R\ge1$, $L\ge0$, $T\ge1$:
$$P\big(\widehat{\mathrm{HPM}}=S_0\big)\to1,\qquad \max_{1\le j\le p}\big|\mathrm{PIP}^{\rm list}_j-\mathrm{PIP}_j\big|\le1-\Pi(S_0\mid D_n)=O_P(r_n),\qquad P\big(\mathrm{MPM}^{\rm list}=S_0\big)\to1 .$$
The middle bound holds for every data set on which $S_0$ is scored.

*Plain English.* With a stepwise path added to the models the run scores, the best scored model is the true one, and the inclusion probabilities renormalised on the scored models agree with the exact ones up to the posterior mass outside the true model.

### 3.2 Assumptions and routes
A8, A9 as in §1.2 (same trade-offs). No assumption on the run.

### 3.3 Change and cost (flagged)
The pilot only: about $\hat k$ particle-sweeps. If the engine's existing local search already contains a forward–backward path from $\emptyset$, there is no change at all (I did not read the code).

### 3.4 Proof sketch
P1–P4 of §1.4 give $S_0\in\mathcal S$ with probability tending to one. Lemma L and Theorem 2(b) finish.

### 3.5 Consistency
As in §1.5. The primary estimates $\widehat{\mathrm{PIP}}_j$ and $\widehat{\mathrm{MPM}}$ are **not** covered: with the old start law, particles need not be near $S_0$ (start mass $e^{-7}$ to $e^{-50}$).

### 3.6 Difficulty, risk, new
6–9 days (the pilot lemmas). Risk: P2. New: little; it is the classical forward–backward argument on anchored windows, joined to Lemma L. Its value is the cost.

### 3.7 What it buys
The best-model report and the list quantities become premise-free for the price of a few sweeps. It is the first step of Candidate 1 and can ship alone.

---

## Routes tried and dropped (for the record)
1. **Control $M_n$ or $\pi_0(S_0)$ for the present start law.** The block tables are marginal Bayes factors, so predictors correlated with the signal in other blocks are each included and the product counts the signal many times. With one such proxy and a fixed effect, $\pi_0(S_0)\le e^{-cn}$. This agrees with the measured $e^{-7}$–$e^{-50}$ and with the department's $M_n\ge e^{cn}/\{2(p-1)\}$ example. No premise-free theorem can go through the present start law; this is why Candidates 1 and 3 change the calibration.
2. **Drift of the Gibbs sweeps from typical start models.** In a design where many nulls correlate with the signal, one sweep adds proxies until none is favourable; the count can reach order $\sqrt{n/\log p}$ before a true predictor is visited. That leaves every window on which A1–A7′ (or A8) say anything, and O1 and O3 live there. I could not prove progress per sweep either: the true predictor with a large gain changes with the state.
3. **A point mass at the pilot model mixed into the old start law.** With a fixed mixing weight the intermediate targets keep a constant mass off the anchor and the evidence floor of Lemma A(iii) degrades like $\prod_tq_t(\hat A)$. The anchored block law has mass $1-O(\delta)$ at the anchor without a tuning weight.
4. **Certificates by favourable single deletions.** Defeated by O2. Replaced by "best of its subsets".
5. **Double limit.** Theorem 4 with Theorem 2 gives, with no new assumption, $P^*(\lim_{N\to\infty}\widehat{\mathrm{MPM}}=S_0)\to1$. True but it needs $N\gg M_n^2T\log p$; kept only as a baseline sentence.

---

## Summary (10 lines)
1. Three deterministic lemmas do the bridging: one scored hit of $S_0$ fixes $\widehat{\mathrm{HPM}}$ and the list quantities; a particle at the dominant model stays there for a whole round at total cost $(B+3)\delta$; and $\mathbb E[(\hat Z_r/Z)\cdot\text{bad fraction}]\le c_B\delta$, so only an evidence shortfall can spoil $\widehat{\mathrm{PIP}}$.
2. **Candidate 1 (anchored sampler).** Stepwise pilot $\to$ anchor $\hat A$; start law = product of the exact block odds at $\hat A$. For any data: $\mathbb E\max_j|\widehat{\mathrm{PIP}}_j-\mathbf 1\{j\in\hat A\}|\le(T+4B+14)\delta_{\hat A}/(1-2\delta_{\hat A})^2$, for every $N$, with no $M_n$.
3. With A1–A7′, a floor on logarithmic windows (A8, literature) and effects $\gg\sqrt{\log n\log p/n}$ (A9, contains fixed effects): $\widehat{\mathrm{PIP}}_j\to\mathbf 1\{j\in S_0\}$ at rate $T r_n$ and $\widehat{\mathrm{MPM}}=\widehat{\mathrm{HPM}}=S_0$ w.p. $\to1$. No empirical premise.
4. Cost of Candidate 1: pilot $\approx$ a few particle-sweeps; anchored tables $\approx$ 2–6× the present table build (my estimate, not measured); Theorem 4 needs a re-read with the new tables.
5. **Candidate 2 (certificate, sampler unchanged).** Checks: best model small and add-stationary, best of its own subsets, and $\hat Z_r\ge a\,\gamma(\widehat{\mathrm{HPM}})$. Then $P(\text{passes and any report wrong})\to0$ for every run, under A1–A7′ with a larger beta-min constant ($\varphi^2b_{\min}$). Cost $p+2^{|\hat S|}$ scores.
6. **Candidate 3 (search only).** Add the pilot path to the scored models: $\widehat{\mathrm{HPM}}=S_0$ and list inclusion probabilities within $1-\Pi(S_0\mid D_n)$ of the exact ones. Primary estimates not covered.
7. All three are consistent with O1–O3: no claim is uniform over starts, O2 pairs are handled by fractions and by subset checks, and nothing leaves windows of $O(\log n)$ predictors.
8. Honest limits: the results are asymptotic. At the measured $\Pi(S_0\mid D_n)\approx0.06$–$0.6$ and $T\approx34$–$60$ the bounds exceed one. The pilot needs effects a factor $\sqrt{\log n}$ above Theorem 2's order unless effects are comparable. Constants are not line-checked.
9. Why the present sampler cannot get a premise-free theorem: its start law has $\pi_0(S_0)\le e^{-cn}$ when a null in another block correlates with a fixed-size signal; the anchored law has $\pi_0^{\hat A}(S_0)\ge\exp\{-(1-\Pi)/\Pi\}$ for every column order.
10. Recommended package: ship 3 now, prove 1(a)+2 next (about 8–10 days, short exact arguments), then the pilot lemmas (6–9 days). Main risk: the stopping bound of the pilot (P2) and the Theorem 4 re-read.

