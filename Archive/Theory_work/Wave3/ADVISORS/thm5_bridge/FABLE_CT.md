# Bridge problem — answer of theorist FABLE_CT (2026-12-05)

Files read: `PACKET.md`, `p_setting.md`, `p_assump.md`, `p_thmS.md`, `p_thm4.md`, `p_algo.md`, `p_obstr.md` (this folder only), plus the published papers cited below. No forbidden path was opened, nothing was run on NOTS or Owls, and the repo was not edited.

Notation: $z:=S_0$, $\pi:=\Pi(\cdot\mid D_n)$, $\delta_n:=1-\pi(S_0)$, $r_n=\sqrt{\log n/n}$, $W_r:=\hat Z_r/Z$ (the **relative evidence** of island $r$). Theorem 2(b) gives $\delta_n=O_P(r_n)$ and $\mathrm{HPM}=\mathrm{MPM}=S_0$ with probability tending to one.

---

## 0. The idea in five lines

1. **Once a particle sits at $S_0$ it stays.** If $\pi(S_0)\ge1-\delta$, a whole round (all $p$ Gibbs steps, the swaps, the independence step) leaves $S_0$ with probability at most $(B+3)\delta/(1-\delta)$, and every recording made at $S_0$ is within $\delta$ of $\mathbf 1\{j\in S_0\}$. This uses only Theorem 2.
2. **Particles that are elsewhere cannot carry weight.** Theorem 4, part 1 (unbiasedness) with Markov's inequality gives: the evidence-weighted frequency of *any* event is at most its exact posterior probability divided by the relative evidence $\hat Z/Z$. No mixing, and no $M_n$.
3. So the whole bridge reduces to **one number being not too small: $\hat Z/Z$**.
4. **$\hat Z/Z\ge\tfrac12\,\pi(\hat S)$ as soon as the start law has an atom at a model $\hat S$** (one line, binomial). With $\hat S=S_0$ this is $\tfrac12(1-\delta_n)$.
5. **$\hat S=S_0$ is delivered by a deterministic search that only scores models** (orthogonal matching pursuit followed by one sort), under a sparse-eigenvalue floor of the same kind as A7′(a). The same search gives $\widehat{\mathrm{HPM}}=S_0$ with no change to the particles at all.

Nothing is measured on the run. Local moves are never asked to *find* $S_0$, which is what O1–O3 forbid.

---

## 1. Tools (all short; used by the three candidates)

**(U) Unbiasedness for every functional.** For an island as in Theorem 4 §1.3 and every $h:\mathfrak P\to[0,1]$, with $\hat h_r:=N^{-1}\sum_ih(X_T^i)$,
$$\mathbb E\big[\hat Z_r\,\hat h_r\big]=Z\cdot\pi\mathbf K_T(h),$$
where $\pi\mathbf K_T(h)$ is the mean of $h$ over a chain of $L+5$ rounds at $\varphi=1$ started from $\pi$. Theorem 4, part 1 states this for $h=1$ and $h=h_j$. It is the standard identity for unnormalised particle measures (Del Moral 2004, *Feynman–Kac Formulae*, Thm 7.4.2; unverified). **To check:** that the proof of Theorem 4 part 1 is written for general $h$.

**Lemma 1 (stickiness).** Let $q$ be any law on $\Omega$ with $q(z)>0$, and take one round of §1.2 whose steps are reversible for $q$ (independence proposal drawn from the island's own start law). Started at $z$, the round's path is constantly $z$ with probability at least $1-(B+3)\{1-q(z)\}/q(z)$.
*Proof.* Gibbs steps: $\sum_jq(z\triangle j)/\{q(z)+q(z\triangle j)\}\le\{1-q(z)\}/q(z)$, the models $z\triangle j$ being distinct. Each swap step and the independence step accept a move to $S'$ with probability at most (proposal probability)$\times q(S')/q(z)$ (for the neighbour swap the Hastings factor cancels the proposal factor; for the independence step $\pi_0(\xi)\cdot q(\xi)\pi_0(z)/\{q(z)\pi_0(\xi)\}$). Sum over $S'\ne z$. The first exit happens at some step from state $z$; add the $B+3$ bounds. $\square$

**Bad rounds.** For a terminal record let $h_{\rm bad}:=\tfrac14\sum_{u=1}^4\mathbf 1\{\text{measured round }u\text{ is not constantly }z\}$. Then, for every data set and every $z$:
- (a) $\max_j\lvert h_j-\mathbf 1\{j\in z\}\rvert\le h_{\rm bad}+1-\pi(z)$, because at state $z$, $o_j(z,1)\ge\pi(z)$ for $j\in z$ and $o_j(z,1)\le1-\pi(z)$ for $j\notin z$;
- (b) $\pi\mathbf K_T(h_{\rm bad})\le(B+4)\{1-\pi(z)\}$, by stationarity and Lemma 1.

**Lemma 2 (transfer inequality).** Let a run consist of $R$ islands that all target $\pi$ with the same $L$ (start laws and grids may differ; any dependence). Put $\hat h^{w}:=\sum_r\hat Z_r\hat h_r/\sum_r\hat Z_r$ and $\hat Z=R^{-1}\sum_r\hat Z_r$. For every $h:\mathfrak P\to[0,1]$, $a>0$, $\theta>0$,
$$\mathbb P\big(\hat h^{w}>\theta\big)\le\mathbb P\big(\hat Z<aZ\big)+\frac{\pi\mathbf K_T(h)}{a\,\theta}.$$
For one island: $\mathbb P(\hat h_r>\theta)\le\mathbb P(W_r<a)+\pi\mathbf K_T(h)/(a\theta)$; for the plain mean of $R$ islands the same bound holds with $\mathbb P(\min_rW_r<a)$.
*Proof.* On $\{\hat Z\ge aZ\}$, $\hat h^w>\theta$ forces $R^{-1}\sum_rW_r\hat h_r>a\theta$. By (U) the left side has mean $\pi\mathbf K_T(h)$. Markov. $\square$

**Lemma 3 (evidence floors).** Let an island have start law $\pi_0$ with $\alpha_0:=\pi_0(z)>0$, and write $\alpha_1:=\pi(z)$.
- **(a) One stage ($T=1$).** $W_r=N^{-1}\sum_i\pi(X_0^i)/\pi_0(X_0^i)\ge\{N_0/(N\alpha_0)\}\,\alpha_1$ with $N_0\sim\mathrm{Bin}(N,\alpha_0)$. Hence $\mathbb P(W_r<\alpha_1/2)\le e^{-N\alpha_0/8}$. *Any data set, any $z$.*
- **(b) Any grid, both ends concentrated.** If $\alpha_0\ge1-\eta$ and $\alpha_1\ge1-\delta$, put $\bar\delta=\max(\eta,\delta)$. Then
$$\mathbb P\big(W_r<(1-\delta)/2\big)\le2\eta+2(T-1)(B+5)\,\frac{\bar\delta}{1-\bar\delta}.$$
*Proof of (b).* By (1.1), $q_t\propto\pi_0^{1-\xi_t}\pi^{\xi_t}$, and Hölder gives $\sum_S\pi_0^{1-\xi}\pi^{\xi}\le1$, so $q_t(z)\ge\alpha_0^{1-\xi_t}\alpha_1^{\xi_t}\ge1-\bar\delta$ at every stage. With normalised weights $\tilde G_t=(\pi/\pi_0)^{\Delta_t}$, $W_r=\prod_tN^{-1}\sum_i\tilde G_t(X_{t-1}^i)\ge(\alpha_1/\alpha_0)\prod_{t<T}F_t$, where $F_t$ is the fraction of particles at $z$ after stage $t$. So $W_r\ge(1-\delta)(1-\sum_{t<T}D_t)$, $D_t:=1-F_t$. A particle is off $z$ after stage $t$ only if its ancestor was off $z$ or its round left $z$: $\mathbb E[D_t\mid\mathcal F_{t-1}]\le(1-p_t)+e_t$, with $e_t\le(B+3)\bar\delta/(1-\bar\delta)$ by Lemma 1 and $1-p_t$ the resampled weight off $z$. By (U) at stage $t$ the unnormalised weight off $z$ has mean at most $q_t(z^c)\le\bar\delta$; on $\{\sum_{s<t}D_s\le\tfrac12\}$ the normaliser is at least $(1-\delta)/2$. So $\mathbb E[D_t\mathbf 1\{\sum_{s<t}D_s\le\tfrac12\}]\le(B+5)\bar\delta/(1-\bar\delta)$ and $\mathbb ED_0\le\eta$. Markov on the stopped sum, then induction on $t$. $\square$

**Lemma 4 (tangent start law).** For an anchor $\hat S$ and the method's blocks $C_1,\dots,C_J$ define
$$\pi_0^{\hat S}(S)\ \propto\ \prod_{b=1}^J\Pi\big((\hat S\setminus C_b)\cup(S\cap C_b)\,\big|\,D_n\big),\qquad S\in\Omega .$$
(Block tables $r_b(U)=\varpi m\big((\hat S\setminus C_b)\cup U\big)$, size weights $\equiv1$; the backward sampler of Lemma 0 draws from it unchanged. Up to the size-prior bookkeeping the shipped start law is the case $\hat S=\emptyset$.) Then for every data set
$$\pi_0^{\hat S}(\hat S)\ \ge\ \exp\Big\{-\frac{1-\pi(\hat S)}{\pi(\hat S)}\Big\}.$$
*Proof.* $\pi_0^{\hat S}(S)/\pi_0^{\hat S}(\hat S)=\prod_{b:\,S\cap C_b\ne\hat S\cap C_b}\rho_b(S\cap C_b)$ with $\rho_b(U)=\pi((\hat S\setminus C_b)\cup U)/\pi(\hat S)$. Summing over $S$ gives at most $\prod_b(1+\epsilon_b)\le e^{\sum_b\epsilon_b}$, and $\sum_b\epsilon_b$ is the posterior mass of the single-block modifications of $\hat S$ divided by $\pi(\hat S)$. $\square$
So with $\hat S=S_0$ the start mass of the truth is at least $1-\delta_n/(1-\delta_n)$, against the measured $e^{-7}$ to $e^{-50}$.

**Proposition P (a search that scores $S_0$).** *PathSearch$(k_n)$*, on the method's standardised data: $F^{(0)}=\emptyset$, $r^{(0)}=y$; for $k=1,\dots,k_n$: add $j_k=\arg\max_{j\notin F^{(k-1)}}\lvert x_j^\top r^{(k-1)}\rvert$; refit least squares on $F^{(k)}$, giving the residual $r^{(k)}$ and the $t$-statistics $t^{(k)}_j$; order $F^{(k)}$ by decreasing $\lvert t^{(k)}_j\rvert$ and **score** the $k+1$ nested models made of its first $m$ elements, $m=0,\dots,k$. The **anchor** $\hat S$ is the $\succ$-best model scored.

Assume A1–A4, $1\le s_0\le s$, and
- **A7⁺(a):** the floor of A7′(a), $\lambda_{\min}\{\operatorname{Corr}(x_{S_0\cup J})\}\ge\varphi^2$, for every $J$ outside $S_0$ with $\lvert J\rvert\le k_1:=\max\{j_0,\lceil5s\varphi^{-2}\ln(25s\varphi^{-2})\rceil\}$;
- **A7′(b)** with $C_\beta>C_{\rm path}(s,\varphi):=5\sqrt{3(s+k_1)}/\varphi$;
- $k_n\ge k_1$ for large $n$ (e.g. $k_n=\lceil\log n\rceil^2\wedge K$; the search need not know $k_1$).

Then $P^*(S_0\text{ is scored by PathSearch})\to1$. With Theorem 2(b), $P^*(\hat S=S_0)\to1$.
*Proof sketch.* (P1) Design event: on the fixed window the sample correlation matrices have $\lambda_{\min}\ge\varphi^2/1.2$ and sample/population standard deviations have ratio $1+o(1)$ (A4; union over at most $p^{k_1}$ sets; deviation $O(\sqrt{k_1\log p/n})$). (P2) Noise event (A1): $\max_j\lvert x_j^\top\varepsilon\rvert\le\sigma\sqrt{2(n-1)\log(p\sqrt n)}$, and the noise part of every $t$-statistic over all pairs $(F,j)$ with $S_0\subseteq F$, $\lvert F\rvert\le k_1$ is at most $\sigma\sqrt{2(k_1+1)\log(p\sqrt n)}$. (P3) **Zhang (2011), Theorem II.1** with $\bar x=\theta^*$, $F^{(0)}=\emptyset$: after $k_Z=\lceil4s_0\lambda^{-1}\ln(20s_0/\lambda)\rceil\le k_1$ steps, $\lVert\hat\theta^{(k_Z)}-\theta^*\rVert_2\le\sqrt6\,\epsilon_s(\theta^*)/\rho_-(s)\le4\sqrt{3(s_0+k_Z)}\,\sigma\lambda^{-1}\sqrt{\log(p\sqrt n)/(n-1)}$. A missing true predictor would force the left side to be at least $b_{\min}\sigma(1-o(1))$; excluded by $C_\beta>C_{\rm path}$. So $F^{(k_Z)}\supseteq S_0$. (P4) On $F^{(k_Z)}$ the true $\lvert t_j\rvert\ge\sqrt n\,\varphi\,b_{\min}\sigma(1-o(1))-$noise exceed every null $\lvert t\rvert$, so the first $s_0$ ranked predictors are $S_0$, which is therefore scored. $\square$

*Remarks on Proposition P.*
- Zhang's theorem is stated with $\rho_-(s)$ over all $s$-sparse sets. Its proof (Lemmas A.2–A.5) applies $\rho_-$ only to vectors supported on $F^{(k)}\cup\bar F$, so the **anchored** floor A7⁺(a) is enough. I read this in the arXiv v2 text through a fetch tool; it must be verified line by line.
- The wider window is not an artefact: Somani, Gupta, Jain & Netrapalli (2018, Thms 4.2–4.3) give designs where OMP must select order $\tilde\kappa\,s^*$ predictors before it contains the support.
- A self-contained fallback (no Zhang): the one-step bound $\Delta_{k+1}\le(1-\lambda/s_0)\Delta_k$ for the excess residual sum of squares gives the superset after $\lceil s\lambda^{-1}\ln(12s^2D^2/\lambda)\rceil$ steps when $b_{\max}\le D\,b_{\min}$ (true in Cor. 1 with A6, and in S1 where $D=1.5$).
- **Modularity.** Everything below uses only the *search property* **(SP): $P^*(S_0\text{ is scored before the final streams are read})\to1$**. Any other deterministic search with a literature guarantee can replace PathSearch.
- *Small local check, my own code, not the department's S1 specification:* $n=500$, $p=5000$, AR(1) $\rho=0.6$, shuffled columns, $s_0=10$, the packet's coefficients, $k_n=40$, 30 replicates per cell, scores from the formulas of Theorem 4 §1.1. Signals on **adjacent** AR indices: $S_0$ scored in 0/30 ($u=1$), 10/30 ($u=1.5$), 30/30 ($u=2$), 30/30 ($u=3$). Signals 7 indices **apart**: 25/30, 30/30, 30/30, 30/30. The superset was reached at step 10–12 whenever $u\ge2$ (the worst-case $k_1$ at $s=10$, $\varphi^2=0.25$ is about 1,400). At $u\ge2$ the anchor equalled $S_0$ in 29/30; in the remaining replicate a path model scored above $S_0$, i.e. $S_0$ was not the HPM. Script: `C:\Users\felip\AppData\Local\Temp\claude\b6670484aa90e31a\75097796-96ba-490d-baf2-c9cc51deefb9\scratchpad\pathsearch_check.py`.

---

## 2. Candidate 1 (recommended headline) — the anchored bridge

### 2.1 Statement

**Anchored calibration.** (C1) PathSearch$(k_n)$ is run on the data and its models are scored; $\hat S$ is its best model. (C2) Every island draws its start models and its independence proposals from an **anchored start law**, in one of two forms:
- **(i) atom, one stage:** $\pi_0=\eta_a\,\delta_{\hat S}+(1-\eta_a)\,\pi_0^{\rm shipped}$ with a fixed $\eta_a\in(0,1]$, and the grid $\{0,1\}$ ($T=1$);
- **(ii) tangent, any grid:** $\pi_0=\pi_0^{\hat S}$ of Lemma 4 (or the atom form with $\eta_a=1-\eta_n$, $\eta_n\to0$), with the shipped grid.

Everything else is as in Theorem 4 §1: moves, $L$, four measured rounds, recordings, plain pooling over islands.

**Theorem A.** Assume A1–A6 with $1\le s_0\le s$, A7⁺(a), and A7′(b) with $C_\beta>\max\{C_{\rm sel}(s,A),C_{\rm path}(s,\varphi)\}$. Run the sampler with the anchored calibration, with any $R\ge1$, $L\ge0$, $B\le\bar B$, and
- in form (i): any $N$ (error term $R\,e^{-N\eta_a/8}$ below);
- in form (ii): any $N\ge1$ and any frozen grids with $R\,T_n\,r_n\to0$.

Then, in probability over the data and the sampler's random numbers,
$$P^*\big(\widehat{\mathrm{HPM}}=S_0\big)\to1,\qquad \max_{1\le j\le p}\big\lvert\widehat{\mathrm{PIP}}_j-\mathbf 1\{j\in S_0\}\big\rvert=O_P(r_n),\qquad P^*\big(\widehat{\mathrm{MPM}}=S_0\big)\to1 .$$
Explicitly, on a data event of probability tending to one, for every $\theta>0$,
$$\mathbb P\Big(\max_j\big\lvert\widehat{\mathrm{PIP}}_j-\mathbf 1\{j\in S_0\}\big\rvert>\theta+\delta_n\ \Big|\ D_n\Big)\ \le\ \underbrace{R\,e^{-N\eta_a/8}}_{\text{form (i)}}\ \text{or}\ \underbrace{2R\,T_n(\bar B+5)\frac{\delta_n}{1-2\delta_n}}_{\text{form (ii)}}\ +\ \frac{2(\bar B+4)\,\delta_n}{(1-\delta_n)\,\theta}.$$

**Plain English.** Find a good model by a cheap deterministic search, start the particles at it (or around it), and the sampler's best model, median model and inclusion probabilities are those of the exact posterior of Theorem 2, at the same rate $\sqrt{\log n/n}$. The number of particles plays no role in the limit.

**Modular form.** The theorem holds with "A7⁺(a) and $C_\beta>C_{\rm path}$" replaced by the search property (SP) for whatever search defines $\hat S$.

### 2.2 Assumptions and credibility routes

| Assumption | Route | Reference |
|---|---|---|
| A1–A6, A7′(a),(b) with $C_\beta>C_{\rm sel}$ | already accepted | Theorem 2 |
| A7⁺(a): the A7′(a) floor on the wider fixed window $k_1(s,\varphi)$ | **Literature** (ours is weaker: anchored at $S_0$, fixed size) | Zhang (2011), IEEE Trans. Inf. Theory 57(9), 6215–6221, Def. II.1 and Thm II.1 (floor on all sets of size $s=\bar k+k$); Song & Liang (2023), Sci. China Math. 66, 409–442, condition A1(3) (floor on every model of size at most $\bar p\succ s$); Yang, Wainwright & Jordan (2016), Ann. Statist. 44(6), 2497–2532, Assumption B, RE($s$). All **unverified**. Also implied for large $n$ by the fixed floor on the $5(A+1)(s_0+1)\log n$ window of the old Theorem 3.2 (note under Cor. 1). |
| $C_\beta>C_{\rm path}(s,\varphi)$ | **Literature**, same kind as A7′(b) | Zhang (2011) Thm II.1; Somani et al. (2018), NeurIPS, Thm 3.1, eq. (3.1). Unverified. |
| PathSearch, anchored start law, $T=1$ for form (i) | **Fundamental** (design choices we control) | — |
| Empirical | none | — |

### 2.3 Algorithm changes (flagged)

- **[CHANGE 1] PathSearch$(k_n)$, scoring only.** $k_n$ products $X^\top r$ ($O(k_n np)$) plus at most $k_n(k_n+1)/2$ scores. At $p=10^6$, $n=500$, $k_n=40$: about $2\times10^{10}$ flops and 820 scores. One Gibbs round of one particle already costs $p$ scores and the run has about $2.8\times10^6$ particle-rounds, so this is below $10^{-4}$ of the run.
- **[CHANGE 2(i)] Atom in the start law and in the independence proposal; one-stage islands.** No cost (the exact $\bar Z_0$ of Lemma 0 is already available to normalise the mixture); a one-stage island is cheaper than a tempered one. Theorem 4 must be restated for a general positive start law (its proof is said to use only positivity).
- **[CHANGE 2(ii)] Tangent block tables.** Same number of table entries as now; each entry scores a model of size up to $\lvert\hat S\rvert+16$ instead of 16. Lemma 0 with constant size weights. The shipped grid and budgets are kept.

### 2.4 Proof sketch

1. Proposition P and Theorem 2(b): with probability tending to one, $\hat S=S_0=\mathrm{HPM}$ and $\delta_n\le K_\varepsilon r_n$. Since $S_0$ is scored and is the $\succ$-largest model, $\widehat{\mathrm{HPM}}=S_0$. *(A1–A4, A7⁺, beta-min; A5–A6 only through Theorem 2.)*
2. Evidence floor on that event: form (i), Lemma 3(a) with $\alpha_0\ge\eta_a$; form (ii), Lemma 4 then Lemma 3(b) with $\eta\le\delta_n/(1-\delta_n)$. So every island has $W_r\ge(1-\delta_n)/2$.
3. Lemma 2 with $h=h_{\rm bad}$, $a=(1-\delta_n)/2$ and bound (b): the fraction of bad measured rounds exceeds $\theta$ with probability at most $2(\bar B+4)\delta_n/\{(1-\delta_n)\theta\}$.
4. Bound (a): $\max_j\lvert\widehat{\mathrm{PIP}}_j-\mathbf 1\{j\in S_0\}\rvert\le$ bad fraction $+\ \delta_n$. Take $\theta=Kr_n$ for the rate and $\theta=1/4$ for the median model.

### 2.5 Consistency with O1–O3 and the measured facts

- **O1, O3.** No statement is made about local moves from large models or about marks away from $S_0$. Only the marks *at* $S_0$ are used, and they are right by Theorem 2 (the band condition with $W=\{z\}$, which `p_obstr.md` says holds).
- **O2.** The trap $S_0\cup\{j,k\}$ has posterior mass at most $\delta_n$; no particle is asked to leave it. Its total weight is controlled by step 3. O2 concerns proposals fixed before the data; the anchored law is fitted to the data.
- **Start mass $e^{-7}$–$e^{-50}$.** Replaced by $\eta_a$ (form i) or by $\ge e^{-\delta_n/(1-\delta_n)}$ (form ii).
- **$M_n\approx2.5\times10^9$.** Not used anywhere.
- **$\Pi(S_0\mid D_n)\approx0.06$–$0.6$; beta-min multiplier under 6.** Theorem A is asymptotic, like Theorem 2. $C_{\rm path}$ is larger than $C_{\rm sel}$ (about 434 against 111 at $s=5$, $A=2$, $\varphi^2=0.25$) and $k_1=622$ there; both are worst-case constants, "not sharp" in the sense of Theorem 2 note 1. The small check in §1 shows the search working at $u\ge2$.
- **Settings.** At $N=2{,}500$, $\eta_a=1/2$: $e^{-N\eta_a/8}=e^{-156}$. For form (ii), $T\approx34$–$60$, $B\le16$ are fixed, so $RT_nr_n\to0$ holds; at $n=500$ the bound is not yet informative ($r_n=0.11$).

### 2.6 Difficulty, risk, novelty

- **Days:** Proposition P 5–7 (design event on fixed windows, anchored reading of Zhang, standardisation and intercept details, the $t$-sort union bound); Lemmas 1–4 and (U) 2–3; assembly and statement 1–2. **About 8–12 days** to a checked proof.
- **Main risk:** the anchored reading of Zhang's Theorem II.1 (fallback: the self-contained geometric bound under bounded dynamic range, or assume (SP)). Second risk: presentation. A referee may say the search does the finding and the sampler only confirms. That is true and deliberate: O1–O2 show that finding by local moves cannot be proved from A1–A7′.
- **New:** (1) the reduction of the bridge to one scored visit plus an evidence floor; (2) Lemma 3(b), "both ends of the bridge concentrated $\Rightarrow$ the whole tempered run stays", with no mixing input; (3) the tangent start law and its exact start-mass bound (Lemma 4); (4) an inclusion-probability rate $O_P(r_n)$ for the *reported* numbers that does not involve $N$.

### 2.7 What it buys over an empirical run condition

No quantity is measured on the run; the premise "the particles visited $S_0$" becomes a consequence of assumptions of the same type as Theorem 2's. The conclusion holds for every $N$ and is uniform over the $p$ inclusion probabilities at the posterior's own rate. If one prefers to keep an empirical element, the theorem also shows exactly how little is needed: **(SP), one scored visit during calibration**, instead of an occupancy condition on the final run.

---

## 3. Candidate 2 — the transfer principle (any data set; replaces $M_n$ by the posterior mass of the anchor)

### 3.1 Statement

**Theorem B.** Fix a valid data set. Let the run consist of $R$ islands in the sense of Theorem 4 §1.3, all targeting $\pi$ with the same $L$, with possibly different start laws and grids and any dependence. Suppose one of them is **one-stage with an atom**: $T=1$ and start law $\pi_0$ with $\pi_0(\hat S)\ge\eta_a>0$ for a model $\hat S$ fixed before the final streams. Report **evidence-weighted** averages $\hat h^{w}=\sum_r\hat Z_r\hat h_r/\sum_r\hat Z_r$ (so $\widehat{\mathrm{PIP}}^{w}_j=\sum_r\hat Z_r\widehat{\mathrm{PIP}}_{r,j}/\sum_r\hat Z_r$). Then for every $h:\mathfrak P\to[0,1]$ and $\theta>0$,
$$\mathbb P\big(\hat h^{w}>\theta\big)\ \le\ e^{-N\eta_a/8}+\frac{2R}{\Pi(\hat S\mid D_n)}\cdot\frac{\pi\mathbf K_T(h)}{\theta}.$$
In particular, for every predictor $j$,
$$\mathbb P\big(\widehat{\mathrm{PIP}}^{w}_j>\theta\big)\le e^{-N\eta_a/8}+\frac{2R\,\mathrm{PIP}_j}{\Pi(\hat S\mid D_n)\,\theta},\qquad
\mathbb P\big(1-\widehat{\mathrm{PIP}}^{w}_j>\theta\big)\le e^{-N\eta_a/8}+\frac{2R\,(1-\mathrm{PIP}_j)}{\Pi(\hat S\mid D_n)\,\theta},$$
and, simultaneously in $j$,
$$\mathbb P\Big(\max_j\big\lvert\widehat{\mathrm{PIP}}^{w}_j-\mathbf 1\{j\in\hat S\}\big\rvert>\theta+1-\Pi(\hat S\mid D_n)\Big)\le e^{-N\eta_a/8}+\frac{2R\,(B+4)\{1-\Pi(\hat S\mid D_n)\}}{\Pi(\hat S\mid D_n)\,\theta}.$$
If all $R$ islands are of that kind the factor $R$ disappears.

**Plain English.** Whatever is negligible under the exact posterior is negligible in the weighted report, with the constant $2R/\Pi(\hat S\mid D_n)$ in place of $M_n$. No assumption on the data, on mixing, or on $M_n$.

**Corollaries with the theorems on the exact posterior.**
- **With Theorem 2(b)** and (SP) for $\hat S$: $\max_j\lvert\widehat{\mathrm{PIP}}^{w}_j-\mathbf 1\{j\in S_0\}\rvert=O_P(R\,r_n)$ and $\widehat{\mathrm{MPM}}^{w}=S_0$ with probability tending to one, **while the shipped tempered islands stay in the pool untouched**.
- **With Theorem 2(a)** (strong predictors only, no beta-min on the others): $\max_{j\in J_n}(1-\widehat{\mathrm{PIP}}^{w}_j)=O_P\{R\,r_n/\Pi(\hat S\mid D_n)\}$. This tends to zero as soon as the anchor has posterior mass $\gg r_n$. **Open input:** a lower bound on the posterior mass of the best path model in the regime of Theorem 2(a); the attached statements do not give one.
- **A flag with a guarantee.** If (SP) holds, then on the data event $\gamma(\widehat{\mathrm{HPM}})=\gamma(S_0)$, so the **observable** ratio $\hat\rho_r:=\hat Z_r/\{\varpi(\widehat{\mathrm{HPM}})\,m(\widehat{\mathrm{HPM}})\}$ equals $W_r/\pi(S_0)$. Hence for every island, shipped or not, and any $a_n$ with $a_n/r_n\to\infty$: $P^*\big(\hat\rho_r\ge a_n\ \text{and}\ \max_j\lvert\widehat{\mathrm{PIP}}_{r,j}-\mathbf 1\{j\in S_0\}\rvert>\theta\big)\to0$.

### 3.2 Assumptions and routes

None on the data for the inequality itself. Design choices (Fundamental): the atom island, the weighted pooling. Supporting literature for weighting islands by their evidence estimates: Vergé, Dubarry, Del Moral & Moulines (2015), Stat. Comput. 25(2), 243–260; Andrieu, Doucet & Holenstein (2010), JRSS-B 72(3), 269–342 (unbiased $\hat Z$ as a weight). Unverified. The corollaries inherit the assumptions of Theorem 2 and (SP).

### 3.3 Algorithm changes (flagged)

- **[CHANGE 3] One extra island, one-stage, with an atom at $\hat S$.** Cost: at most one island's terminal rounds ($N(L+5)$ particle-rounds), i.e. below $1/R$ of the run.
- **[CHANGE 4] Evidence-weighted pooling of islands** instead of the plain mean. No compute cost. It changes the reported numbers; at finite $n$ the weights can be unequal (in the two stored runs of Remark 4.0 the pooled relative evidence $\hat Z/Z$ is at most about $1/3$ and $1/36$), so the pooled estimate may rest on few islands. The plain mean can still be reported next to it.
- [CHANGE 1] only for the corollaries.

### 3.4 Proof sketch

Lemma 2 with $a=\pi(\hat S)/(2R)$; Lemma 3(a) for the atom island gives $\hat Z\ge\hat Z_1/R\ge\pi(\hat S)Z/(2R)$ outside an event of probability $e^{-N\eta_a/8}$. The three displays take $h=h_j$, $h=1-h_j$ and $h=h_{\rm bad}$ (with bounds (a), (b) of §1 at $z=\hat S$). The flag: on the data event $W_r=\hat\rho_r\,\pi(S_0)$, then Lemma 2 for one island.

### 3.5 Consistency

O1–O3: untouched, for the same reason as in §2.5 (islands that are lost carry no evidence weight, or else they are not lost). Measured facts: with $\Pi(S_0\mid D_n)\approx0.06$–$0.6$ the constant is $2R/\pi\approx3$–$33$ per anchored island, against $M_n\approx2.5\times10^9$; the bound is informative for functionals whose exact posterior mean is well below $\pi(\hat S)/R$. The measured evidence shortfalls (factors 3 and 36, Remark 4.0) are small values of the relative evidence $\hat Z/Z$; the theorem says what they cost.

### 3.6 Difficulty, risk, novelty

- **Days:** 3–4 (mostly checking (U) for general $h$ inside the Theorem 4 proof, and islands with different start laws).
- **Risk:** low mathematically. The practical question is whether the owner wants the weighted pooling as the reported estimator.
- **New:** the inequality itself in this role (I do not know it in the SMC literature as a bridge from posterior concentration to reported estimates); the evidence floor $\hat Z/Z\ge\tfrac12\Pi(\hat S\mid D_n)$ from an atom; the observable relative evidence $\hat\rho_r$.

### 3.7 What it buys

One inequality serves every theorem about the exact posterior (Theorems 1–3 and their corollaries), not only Theorem 2(b). It is non-asymptotic and valid at the measured posterior masses. The shipped islands need no guarantee: they are either right or weightless.

---

## 4. Candidate 3 — nothing changed in the particles: search-certified best model and certified islands

### 4.1 Statement

**Theorem C.** Assume A1–A6 with $1\le s_0\le s$, A7⁺(a), A7′(b) with $C_\beta>\max\{C_{\rm sel},C_{\rm path}\}$. Run the sampler **as shipped** (start law, grid, moves, pooling), and in addition score the models of PathSearch$(k_n)$. Then:
1. $P^*(\widehat{\mathrm{HPM}}=S_0)\to1$, for every $N,R\ge1$, $T\ge1$, $L\ge0$.
2. Let $\hat\rho_r=\hat Z_r/\{\varpi(\widehat{\mathrm{HPM}})\,m(\widehat{\mathrm{HPM}})\}$ and call island $r$ **certified** if $\hat\rho_r\ge a_n$, for a chosen $a_n\to0$ with $a_n/r_n\to\infty$. Then for every fixed $\theta>0$
$$P^*\Big(\text{island }r\text{ is certified and }\max_j\big\lvert\widehat{\mathrm{PIP}}_{r,j}-\mathbf 1\{j\in S_0\}\big\rvert>\theta\Big)\to0 .$$
So the mean of the certified islands' inclusion probabilities, and its median model, are right with probability tending to one on the event that at least one island is certified.
3. *Not claimed:* that a shipped island is certified. That is the remaining visit-type question, and O1–O2 show it cannot follow from A1–A7′ by a local-move argument.

### 4.2–4.7 In brief

- **Assumptions/routes:** as Candidate 1. No empirical premise: the flag is an output of the run, and the theorem states that a raised flag is reliable.
- **Change (flagged):** [CHANGE 1] only (scoring; no effect on any particle, weight or recording), plus printing $\hat\rho_r$.
- **Proof:** Proposition P and Theorem 2(b) for part 1; the flag corollary of Theorem B for part 2.
- **Consistency:** O1–O3 untouched. Measured: the stored runs of Remark 4.0 have relative evidence $\hat Z/Z$ at most about $1/3$ ($p=10^6$) and $1/36$ ($n=100$, $p=1{,}000$); $\hat\rho_r$ is that ratio divided by the posterior mass of the best model, so it is larger but can still fall under a threshold. Shipped islands may often be *uncertified while correct*: their particles reach $S_0$ late, through moves the evidence estimate does not see. The flag is conservative.
- **Days:** 1–2 beyond Proposition P. **Risk:** the certificate may rarely fire on shipped runs. **New:** an observable, one-number certificate with a proved error rate.
- **Buys:** part 1 is an unconditional theorem for the best model with zero change to the sampler's law. Part 2 turns "an empirical condition assumed" into "a printed diagnostic that is provably not wrong".

---

## 5. Routes examined and set aside

- **Theorem 4 with $N\to\infty$.** Needs $N\gg M_n^2T\log p$; $M_n$ is exponential in $n$ in the packet's equicorrelated example and $2.5\times10^9$ in a stored run. Dead for the shipped start law. Lemma 2 is the replacement.
- **Rapid mixing of the local moves (Yang, Wainwright & Jordan 2016, Thm 2).** Their Assumption C needs a size penalty with $\kappa+\alpha\ge C_1(L+\tilde L)+2$ (prior $p^{-\kappa\lvert\gamma\rvert}$, $g\asymp p^{2\alpha}$), and a model-size cap $s_0$ with RE($s_0$) and the sparse projection condition SI($s_0$). In their units the method's prior has $\kappa\approx1$, $\alpha=\log n/(2\log p)\le1/2$ when $p\ge n$, so $\kappa+\alpha<2$: their theorem cannot be invoked. O2 is the reason, not a technicality. Their Appendix A.2 also has an example with posterior consistency and exponential mixing time.
- **Hitting by Gibbs sweeps from a simple start (e.g. $\emptyset$).** In an equicorrelated design with fixed effects, a heuristic count gives order $\sqrt{n/\log n}$ nulls added in one sweep before the true predictors are visited. The path leaves every window on which A4, A5, A7′ speak, and enters the region of O1 and O3. A proof would need eigenvalue control on sets of that size.
- **A "no-trap" design condition** (every null in every small superset of $S_0$ has a deletion-favouring mark). It is the band condition with a larger $W$; it fails in equicorrelated designs as soon as $p^{2\rho}>n$ (the O2 pair). Sufficient but far from necessary; not recommended.
- **Tempering the prior penalty** from a heavy penalty (unimodal by YWJ-type arguments) to the method's. Workable in principle, but it only reproduces by MCMC what PathSearch does deterministically, with a harder proof.
- **Shipped start law good by design.** If every true predictor is uncorrelated with all predictors outside its own block, the shipped $\pi_0$ concentrates on $S_0$ and Lemma 3 applies with no change at all. Design-specific and contradicted by the shuffled-column measurements; kept only as a remark.
- **Multi-stage grid with an atom of fixed mass** (e.g. $\tfrac12$): my lower bound on $W_r$ degrades like $\prod_tq_t(S_0)$ because exits from $S_0$ at low temperatures are not controlled without mixing. Hence form (i) uses $T=1$ and form (ii) uses a start law with mass near one. Open: a better bound here would let every shipped tempered island simply carry a half-weight atom.

## 6. What I did not verify

- The proof of Theorem 4 part 1 for general $h$ (I saw only the statement). Lemma 3(b) also uses the same identity at each intermediate stage $t$ (standard for Feynman–Kac particle systems, but not in the statement of Theorem 4).
- In form (ii) of Theorem A with the atom variant $\eta_a=1-\eta_n$, add $2R\eta_n$ to the displayed bound.
- Zhang (2011) and Song & Liang (2023) were read through a fetch tool (arXiv HTML), Yang–Wainwright–Jordan (2016) pp. 5–11 and Somani et al. (2018) pp. 1–7 directly from the PDFs. Del Moral (2004), Andrieu et al. (2010) and the content of Vergé et al. (2015) are cited from memory; only the bibliographic data of Vergé et al. was checked.
- The design event on fixed windows (step P1) is standard under A4 but I did not see the department's lemma L-DES.
- The constants $k_1$ and $C_{\rm path}$ are my bookkeeping of Zhang's bound with slack; they need a line check.
- The numeric check is 30 replicates per cell with my own code and my own choice of signal positions.

---

## 7. Ten-line summary

1. Theorem 2 makes $S_0$ sticky: a particle at $S_0$ leaves in a round with probability $\le(B+3)\delta_n/(1-\delta_n)$, and its recordings are within $\delta_n$ of the truth.
2. Theorem 4 part 1 plus Markov gives a **transfer inequality**: weighted frequency of any event $\le$ its posterior probability $/$ relative evidence $\hat Z/Z$. No mixing, no $M_n$.
3. An atom at a model $\hat S$ in the start law gives $\hat Z/Z\ge\tfrac12\Pi(\hat S\mid D_n)$ (one-stage island); a start law concentrated at $S_0$ keeps a whole tempered run there (Lemma 3(b)).
4. A deterministic, scoring-only search (OMP + one $t$-sort, cost $<10^{-4}$ of a run) scores $S_0$ under the A7′(a) floor on a wider fixed window and a larger beta-min constant (Zhang 2011, Thm II.1; unverified).
5. **Candidate 1 (Theorem A):** search + anchored start law $\Rightarrow$ $\widehat{\mathrm{HPM}}=\widehat{\mathrm{MPM}}=S_0$ w.p. $\to1$ and $\max_j\lvert\widehat{\mathrm{PIP}}_j-\mathbf 1\{j\in S_0\}\rvert=O_P(\sqrt{\log n/n})$, for every $N$. No empirical premise. About 8–12 days.
6. **Candidate 2 (Theorem B):** for any data set, with one atom island and evidence-weighted pooling, the constant $M_n$ is replaced by $2R/\Pi(\hat S\mid D_n)$; it serves Theorems 1–3 alike and keeps the shipped islands. 3–4 days.
7. **Candidate 3 (Theorem C):** sampler unchanged; the search gives $\widehat{\mathrm{HPM}}=S_0$, and the printed ratio $\hat\rho_r=\hat Z_r/\text{score}(\widehat{\mathrm{HPM}})$ certifies islands with a proved error rate. Conservative on shipped runs.
8. All three respect O1–O3: local moves are never asked to find $S_0$, only the marks at $S_0$ are used, and trapped particles are bounded by their posterior mass.
9. Costs to the owner: a wider eigenvalue window ($k_1=622$ at $s=5$, $\varphi^2=0.25$) and $C_{\rm path}\approx434$ versus $C_{\rm sel}\approx111$, both worst-case; Theorem A is asymptotic, like Theorem 2.
10. Main risks: the anchored reading of Zhang's proof; Theorem 4 part 1 for general functionals; and the framing that the search finds the model while the sampler quantifies it.
