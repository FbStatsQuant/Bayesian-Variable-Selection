# Theorem 5. Transfer from posterior concentration to reported SMC outputs

Phase 2, round 1. Independent proof A of the statement signed on 2026-12-06. The owner selected D-1(a), fixed $u=16$, and placed check (H) and subset closure in deterministic post-processing of a completed sampler run.

**Deletions at signature**

- PathSearch and its SP-1 route in Corollary S were dropped. SP-0 remains.
- L-38 and L-42 were withdrawn. Their algorithm, window, constants and implementation tests have no role below.

## 1. Setting, inputs, notation

Use the sampler of Theorem 4, §§1.1, 1.3 and Definition 1. The shipped method is its uninterrupted v3.1.1 final run. The augmented method runs check (H) and closure after that run. The primary sampler outputs and stream positions are bit-identical under this placement. In the augmented method the best model, top store and list outputs refer to the enlarged set of scored models. T, C1, C2(i), C2(i′), G, S (SP-0) and V apply to the shipped method and to this augmentation. C2(ii) uses L-37.

On valid sampler data, $p$ counts the retained predictors, $K=\min(p,\lfloor n/2\rfloor)$ and $\Omega=\{S\subseteq[p]:|S|\le K\}$. All scores $\gamma=\varpi m$ are positive there. The total order $\succ$ ranks larger $\gamma$ first, breaking ties by smaller size and then lexicographically. $\mathcal S$ is the set offered to the best-model record. The posterior $\pi=\gamma/Z$ has $Z=\sum_{\Omega}\gamma$. Exact and primary median models use a strict inclusion-probability threshold $1/2$. The primary PIPs and evidence are equal averages of the island estimates.


**Launch convention.** $J_n$ = {valid data, the method takes the sampler branch, the calibration is delivered}. A run
event $E$ is defined on $J_n$, and $P^*(E)$ means $P^*(J_n\cap E)$. Every probability statement of this file bounds an
error event intersected with $J_n$. No statement says that a launched run succeeds with probability tending to
one: no row controls $P^*(J_n)$. The data-only hypotheses, the input theorems and the good events of the proof keep their
data-law meaning; intersecting their error events with $J_n$ can only reduce their probability. Off $J_n$ either no report exists, or the method
enumerates $\Omega$ and reports exact quantities, for which the conclusions follow from Theorem 2(b) directly.
$\mathbb E_0,\mathbb P_0$: given the data and the frozen calibration (over the final streams). $P^*$: joint law of
data, calibration and streams.

**Inputs taken as given.**
- *Theorem 2(b) and Corollary 1*, as signed in phase 1 (`t2/phase1/PROPOSAL_FINAL.md` §1.2–1.3): under A1–A6 with
  $1\le s_0\le s$, A7′(a), and A7′(b) with a fixed $C_\beta>C_{\rm sel}(s,A)$,
  $$1-\Pi(S_0\mid D_n)=O_P(r_n),\qquad E^*\{1-\Pi(S_0\mid D_n)\}\le C_Er_n,\qquad P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\ge1-2C_Er_n,$$
  $r_n=\sqrt{\log n/n}$, with the loss set to one on data sets without a defined posterior. I use it only as
  **(IN)**: $\delta_{S_0}=O_P(r_n)$ and $P^*(\Pi(S_0\mid D_n)\le\tfrac12)\le2C_Er_n$ (Markov). Every bound "$\le2C_Er_n$"
  below is for $n$ beyond the indices of that statement ($n\ge\max\{n_{C_q+1},n_\beta,n_E\}$).
- *Theorem 4*, in particular Lemmas 3–6: every elementary step at temperature $\varphi$ is $q_\varphi$-reversible, and
  for every stage $t\le T$ and every function $g$ on the stage-$t$ space
  $$\mathbb E_0\big[W_{(t)}\,\eta_t(g)\big]=\mu_t(g),\tag{FK}$$
  with $\eta_t$ the empirical measure of the island's particles, $W_{(t)}$ the stage-$t$ evidence estimate over its
  exact value ($W_{(T)}=W_r=\hat Z_r/Z$), $\mu_t=q_{\xi_t}$ for $t<T$, and $\mu_T=\bar\pi$, the law of the records of
  $L+5$ stationary rounds. (FK) is Lemma 5 with Lemma 6(a),(c). It needs no mixing and no bound on $M_n$.

**Notation.** $\gamma(S)=\varpi(S)m(S)$, $\pi=\gamma/Z$. For $z\in\Omega$:
$$\delta_z=1-\pi(z),\qquad\rho_z=\delta_z/\pi(z),\qquad o_0(z)=\{1-\pi_0(z)\}/\pi_0(z).$$
- $\mathcal T\subseteq\mathcal S$: the returned top store (N5-a). $\mathrm{PIP}^{\rm list}_j=\pi(j\in S\mid S\in\mathcal T)$,
  $Z^{\rm list}=\sum_{\mathcal T}\gamma$, $\mathrm{MPM}^{\rm list}=\{j:\mathrm{PIP}^{\rm list}_j>\tfrac12\}$.
- For particle $i$ of island $r$: $e_i=\tfrac14\sum_{u\le4}\max_j|o_j(y^i_{u,j},1)-\mathbf 1\{j\in z\}|$,
  $\bar e_r=N^{-1}\sum_ie_i$. Then $D_r:=\max_j|\widehat{\mathrm{PIP}}_{r,j}-\mathbf 1\{j\in z\}|\le\bar e_r$ and
  $D:=\max_j|\widehat{\mathrm{PIP}}_j-\mathbf 1\{j\in z\}|\le R^{-1}\sum_rD_r$.
- $b_r$: share of the final particles of island $r$ that never occupy $z$ from the end of the last bridge round
  through burn-in (checked after every elementary step); $b=R^{-1}\sum_rb_r$.
- $\ell_n:=\log(p\sqrt n)$. The beta-min of A7′(b) reads $\varphi\,b_{\min}\ge C_\beta\sqrt{\ell_n/n}$.
- Constants of Theorem 2: $j_0=\lceil(2A+1)s_0\rceil+1$; $C_{\rm sel}(s,A)=4\sqrt{c_0(s,A)}\ge32\sqrt{s+1}$, with
  $C_{\rm sel}(1,1)\approx45.25$, $C_{\rm sel}(10,1)\approx106.1$, $C_{\rm sel}(5,2)\approx111.4$.


For the data-law statements, $p$ in A3 and $\ell_n$ is the raw dimension, $S_0=\operatorname{supp}\beta^*$, $s_0=|S_0|$, $\zeta_j=(x_j^{\rm raw}-Ex_j^{\rm raw})/\operatorname{sd}(x_j^{\rm raw})$, and $b_j=|\beta_j^*|\operatorname{sd}(x_j^{\rm raw})/\sigma_*$. Here $b_{\min}$ is the minimum over $j\in S_0$. Dropped true predictors have posterior inclusion probability zero. Theorem 2 charges loss one for a constant response or fewer than two retained predictors. Lemma D ensures raw and retained dimensions agree with probability tending to one under the design assumptions. Corollary 1 supplies (IN) under A1–A6, A7′(a), $1\le s_0\le s$, and a fixed positive lower bound for $b_{\min}$.

For clarity, the signed constant uses $j_0(k)=\lceil(2A+1)k\rceil+1$, $C_*(k,A)=2k+3[Aj_0(k)+k+\log(j_0(k)+1)+1]$, and $c_0(s,A)=\max_{1\le k\le s}\max\{4C_*(k,A),32[k(A+1)+2]\}$. The symbol $\varphi$ in A7′ is the population floor parameter. We write $\xi$ for a bridge temperature in the proof.

## 2. Statements

### 2.1 Theorem 5, part T (transfer). Sampler untouched; any data set

**Theorem T.** For every valid data set, every frozen calibration, all $N,R\ge1$, $T\ge1$, $L\ge0$, every $B\ge0$ and
every model $z\in\Omega$ fixed before the final streams, in the uninterrupted run:

1. **Evidence form.** For each island, $\mathbb E_0[W_r\,\bar e_r]\le(B+5)\,\delta_z$. Hence, for all $a,\theta>0$,
$$\mathbb E_0D_r\le(B+5)\,\delta_z+\mathbb E_0(1-W_r)^+,\qquad\mathbb P_0\big(D_r>\theta,\ W_r\ge a\big)\le\frac{(B+5)\,\delta_z}{a\,\theta},$$
   and $\mathbb E_0D\le(B+5)\delta_z+R^{-1}\sum_r\mathbb E_0(1-W_r)^+$.
2. **Start form.** For every grid and every $N$:
   $\ \mathbb E_0(1-W_r)^+\le\pi(z)\max\{o_0(z),\rho_z\}$, so $\mathbb E_0|W_r-1|\le2\,\pi(z)\max\{o_0(z),\rho_z\}$.
3. **Visit form.** $D\le b+U$ with $U\in[0,1]$ and $\mathbb E_0U\le(1-\mathbb E_0b)\min\{1,(B+5)\rho_z\}$; and
   $\mathbb E_0[W_rb_r]\le\delta_z$.
4. **Best model.** If $\pi(z)>1/2$ then $\mathrm{HPM}=\mathrm{MPM}=z$, and $\widehat{\mathrm{HPM}}=z$ if and only if
   $z\in\mathcal S$.
5. **List outputs** (row N5-a). If $z\in\mathcal T$ then, for every $j$,
$$\big|\mathrm{PIP}^{\rm list}_j-\mathrm{PIP}_j\big|\le1-\pi(\mathcal T)\le\delta_z,\qquad\big|\mathrm{PIP}^{\rm list}_j-\mathbf 1\{j\in z\}\big|\le\delta_z,\qquad1-\delta_z\le\frac{Z^{\rm list}}{Z}\le1,$$
   and if also $\pi(z)>1/2$ then $\mathrm{MPM}^{\rm list}=z$. If $z\in\mathcal S$ and $\pi(z)>1/2$, then $z\in\mathcal T$.

*In words.* (1) The reported inclusion probabilities can be far from the indicators of a dominant model only if the
island's evidence estimate is far too small. (2) That cannot happen when the start law concentrates on the model,
whatever the grid and $N$. (3) The error is at most the share of particles that never reached the model, plus a term
of order $(B+5)\rho_z$. (4)–(5) The best model and the list outputs need one scoring of the model and nothing else.

**Large samples** ($B_n\le16$, row N5-e; target $z_n$ with $\Pi(z_n\mid D_n)\to1$ in probability; for $z_n=S_0$ this is
(IN), with $\delta_{S_0}=O_P(r_n)$).
- (4), (5): $P^*(z_n\in\mathcal S,\ \widehat{\mathrm{HPM}}\ne z_n)\to0$; on $\{z_n\in\mathcal T\}$ the list errors and
  $|Z^{\rm list}/Z-1|$ are at most $\delta_{z_n}$. For $z_n=S_0$: $P^*(S_0\in\mathcal S,\ \widehat{\mathrm{HPM}}\ne S_0)\le2C_Er_n$.
- (1): for fixed $a,\theta>0$, $P^*(D_r>\theta,\ W_r\ge a)\to0$, and for the pooled estimate
  $P^*(D>\theta,\ \min_rW_r\ge a)\to0$, also for a growing number of islands: on $\{\min_rW_r\ge a\}$,
  $D\le(aR)^{-1}\sum_rW_r\bar e_r$, whose conditional mean is at most $(B+5)\delta_z/a$. Hence
  $P^*\big(\min_rW_r\ge a,\ \widehat{\mathrm{MPM}}\ne z_n\big)\to0$. Nothing is said about the accuracy of the evidence.
- (3): $P^*(D>b+\varepsilon)\to0$ for every $\varepsilon>0$; $P^*(b\le\tfrac12-\epsilon,\ \widehat{\mathrm{MPM}}\ne z_n)\to0$ for
  every fixed $\epsilon>0$.
- (2): if $o_0(z_n)\to0$ in probability, then $P^*(|W_r-1|>\varepsilon)\to0$ and $P^*(D>\varepsilon)\to0$ for every
  $\varepsilon>0$, with no event of the run to check.
- For a general $B_n$, "$B_n\le16$" is replaced by $(B_n+5)\rho_{z_n}=o_P(1)$. This controls only the move-count term;
  consistency of the primary inclusion estimates also needs the other term (the evidence shortfall in (1), or $b_n$
  in (3)).
- The theorem is target-agnostic. Only the supplier Theorem 2(b)/Corollary 1 ($z_n=S_0$) is used here.

### 2.2 Theorem 5, part C (certificate). Sampler untouched

All checks are read on the outputs of the uninterrupted run of the method in question, with
$\hat H:=\widehat{\mathrm{HPM}}$ its best scored model (in the augmented method: **after** every search and closure).
$t\ge0$ is a tolerance.
- **(AG-M)** $\widehat{\mathrm{MPM}}=\hat H$.
- **(AG-P)$_t$** $\hat D:=\max_j|\widehat{\mathrm{PIP}}_j-\mathbf 1\{j\in\hat H\}|\le t$.
- **(EV)$_t$** $|\hat Z/\gamma(\hat H)-1|\le t$.
- **Check (H)**, for the fixed cap $u=16$. A model $S\in\Omega$ is *add-stationary* when
  $\gamma(S\cup\{j\})\le\gamma(S)$ for every $j\notin S$ with $S\cup\{j\}\in\Omega$. The method tests a finite list
  $\mathcal C_H\subseteq\Omega$ of candidates, chosen from the data and the run before any score of check (H) is
  made (row N5-d1). **(H) passes at $\hat S\in\mathcal C_H$** when (H1) $|\hat S|\le u$ and (H2) $\hat S$ is
  add-stationary. The **subset closure** then scores every subset of every passing candidate. The closure is a
  search, not a pass condition.
  In the augmented method $\mathcal C_H$ is the list of row N5-d1: the best scored model at that time; the returned
  model of the final local search; the returned model of LS0, when LS0 is run. Duplicate entries are one candidate.
  The test never adds a newly scored model to the list.

**Theorem C1 (joint false-pass bounds).**
(a) *Any data.* For every valid data set, calibration, $N,R,T,L$ and $z\in\Omega$: on $\{\hat H=z\}$,
(AG-M) gives $\widehat{\mathrm{MPM}}=z$; (AG-P)$_t$ gives $D\le t$; (EV)$_t$ gives
$\pi(z)(1-t)\le\hat Z/Z\le\pi(z)(1+t)$, hence $|\hat Z/Z-1|\le t+\delta_z$.
(b) *Large samples.* Under the hypotheses of Theorem 2(b), for every calibration, all $N,R,T,L$ and every sequence
$t_n\ge0$:
$$P^*\big(S_0\in\mathcal S,\ \text{(AG-M) passes},\ \widehat{\mathrm{MPM}}\ne S_0\big)\le2C_Er_n,\qquad P^*\big(S_0\in\mathcal S,\ \text{(AG-P)}_{t_n}\text{ passes},\ D>t_n\big)\le2C_Er_n,$$
$$P^*\Big(S_0\in\mathcal S,\ \text{(EV)}_{t_n}\text{ passes},\ \big|\hat Z/Z-1\big|>t_n+1-\Pi(S_0\mid D_n)\Big)\le2C_Er_n .$$
($D$ is taken at $z=S_0$.) So a check can pass on a wrong output only if $S_0$ was never scored, up to probability
$2C_Er_n$. Consistency of the primary inclusion estimates through (AG-P) needs $t_n\to0$.

**Theorem C2.** Let $C_{\rm cert}(u):=\sqrt{2u}+\sqrt2$.

**(i) Containment (a property of the posterior).** Assume A1 to A4 and A6 with $1\le s_0\le s$, the floor of
A7′(a) on the window $u$ (row A7′$^u$(a)), and A7′(b) with a fixed $C_\beta>C_{\rm cert}(u)/\varphi$. Then
$$P^*\big(\text{some }S\in\Omega\text{ with }|S|\le u\text{ and }S\not\supseteq S_0\text{ is add-stationary}\big)\to0 .$$
Hence, for every list of candidates, $P^*\big(\text{(H) passes at some }\hat S\in\mathcal C_H\text{ with }\hat S\not\supseteq S_0\big)\to0$.
For $u<s_0$: (H) passes with vanishing probability.

**(i′) Shipped engine (row N5-f; no code change).** Under the assumptions of (i),
$$P^*\big(\text{a local search of the final run ends with `no\_improvement` at a model }C,\ |C|\le u,\ C\not\supseteq S_0\big)\to0 .$$

**(ii) Best model (augmented method; row N5-d1).** Assume the hypotheses of Theorem 2(b), the floor of A7′(a)
on the window $\max\{j_0,u\}$ (row A7′$^u$(a)), and A7′(b) with a fixed
$C_\beta>\max\{C_{\rm sel}(s,A),\,C_{\rm cert}(u)/\varphi\}$. Then, for every calibration and all $N,R,T,L$, in the
uninterrupted run of the augmented method,
$$P^*\big(\text{(H) passes at some }\hat S\in\mathcal C_H,\ \ \hat H\ne S_0\big)\to0 .$$
Hence the three bounds of C1(b) hold with "(H) passes at some $\hat S\in\mathcal C_H$" in place of
"$S_0\in\mathcal S$" and $o(1)$ in place of $2C_Er_n$.
*Converse (joint form).* $P^*\big(S_0\in\mathcal C_H,\ s_0\le u,\ \text{(H) fails at }S_0\big)\le2C_Er_n$.

**Statement about the augmented method. No released engine implements it (`method-v3.1.1-listpip` does not). It certifies no fit until release gate RG-5 passes.**
(This label belongs to (ii). Parts (i) and (i′) carry no label and use no N5-d row.)

*Notes.*
(i) **At Theorem 2's own constant.** The maximum in (ii) equals $C_{\rm sel}(s,A)$ exactly when
$\varphi\,C_{\rm sel}(s,A)\ge\sqrt{2u}+\sqrt2$. On that domain the hypothesis on the signal is the one of Theorem
2(b) and nothing more. This is a comparison of two sufficient proof constants, at the present value of
$C_{\rm sel}$, which is not sharp. Outside the domain the theorem asks more than Theorem 2(b). Some extra
condition is needed for a check based on add-stationarity: when $\varphi\,C_\beta<\sqrt2$ there is a design
satisfying every hypothesis of Theorem 2(b) in which a wrong model is add-stationary with probability tending
to one (§5). For $\sqrt2\le\varphi\,C_\beta\le\sqrt{2u}+\sqrt2$ nothing is proved either way. The example
concerns add-stationarity; it does not show that the conclusion of (ii) fails.
(iii) A trapped model $S_0\cup\{j,k\}$ of size at most $u$ is repaired by the closure.
(iv) The closure is performed at every passing candidate, also when one of its subsets scores above it. The guarantee
covers the whole list $\mathcal C_H$, because the event of part (i) is simultaneous over all models of size at most $u$.
(v) Agreement of the models, (AG-M), allows individual inclusion estimates arbitrarily close to one half; only
(AG-P) with $t_n\to0$ covers the inclusion estimates.

**What Theorem C does not say.** The bounds are joint. "A run that passes is right" is a conditional statement; it
would need the pass frequency to stay bounded below, which is neither assumed nor claimed here. The measured pass
frequencies belong in a later remark.

### 2.3 Corollary G (guarded delivery; shared by every statement above and below)
The engine's final call has a time guard (L-27). Take the guarded ideal call with the same inputs and streams as the
uninterrupted run, and let $C_n$ be the event that it returns with completed status. On $C_n$ it delivers the outputs
of the uninterrupted run. So, for every **error event** $E$ of the uninterrupted run that appears in this file (a
report that differs from $S_0$, an error above a stated bound, a false pass), and $E^{\rm g}$ the same event read on the
delivered outputs,
$$P^*\big(C_n\cap E^{\rm g}\big)\le P^*(E).$$
Hence every statement $P^*(E)\to0$, and every $O_P$ tail, holds **jointly with completion**. Nothing is claimed
conditionally on completion. No probability that the guarded call delivers a correct fit is claimed: that would need
$P^*(C_n)$, which no row controls.

### 2.4 Corollary S (SEARCH COROLLARY: scoring only)

*Label, to travel with the statement.* This corollary is proved by exact scoring of a model that a deterministic
search has reached, not by the particles. It would hold with the islands deleted. Its median-model statement is the
best-model statement relabelled.

**Search property (SP).** $P^*(S_0\notin\mathcal S)\to0$.

**Corollary S.** Assume the hypotheses of Theorem 2(b), row N5-a and (SP).
Then, for every calibration and all $N,R,T,L$, in the uninterrupted run,
$$P^*\Big(\widehat{\mathrm{HPM}}\ne S_0\ \text{ or }\ \mathrm{MPM}^{\rm list}\ne S_0\ \text{ or }\ \max_j\big|\mathrm{PIP}^{\rm list}_j-\mathbf 1\{j\in S_0\}\big|>1-\Pi(S_0\mid D_n)\ \text{ or }\ \frac{Z^{\rm list}}{Z}<\Pi(S_0\mid D_n)\Big)\to0 .$$
So for every $\varepsilon>0$ there is $K_\varepsilon$ with
$P^*\big(\max_j|\mathrm{PIP}^{\rm list}_j-\mathbf 1\{j\in S_0\}|>K_\varepsilon r_n\big)\le\varepsilon$ and
$P^*\big(|Z^{\rm list}/Z-1|>K_\varepsilon r_n\big)\le\varepsilon$ for all large $n$.
Also Theorem C1(b) holds without the event $\{S_0\in\mathcal S\}$, with $o(1)$ in place of $2C_Er_n$.
**Not covered:** the primary $\widehat{\mathrm{PIP}}_j$, $\widehat{\mathrm{MPM}}$, $\hat Z$.

**When (SP) holds.**
- **SP-0 (shipped engine; row N5-b; no code change).** On the event that $S_0$ lies inside one block (which needs
  $s_0\le16$), $S_0\in\mathcal S$. For $s_0=1$ this event is the retention of one column, so (SP) holds. No
  probability is claimed for the event when $s_0\ge2$.

### 2.5 Corollary V (visit corollary; conditional)

Let $\Pi(z_n\mid D_n)\to1$ in probability and $B_n\le16$ (N5-e). By Theorem T(3),(4) and row N5-c (a visited model is
scored): $D_n\le b_n+U_n$ with $U_n=O_P(\rho_{z_n})$, and for every fixed $\epsilon>0$
$$P^*\big(b_n\le\tfrac12-\epsilon,\ \widehat{\mathrm{MPM}}\ne z_n\text{ or }\widehat{\mathrm{HPM}}\ne z_n\big)\to0 .$$
Therefore:
- **under (V½)**, that is, if $P^*(C_n,\ b_n>\tfrac12-\epsilon)\to0$ for some fixed $\epsilon>0$, then
  $P^*(C_n,\ \widehat{\mathrm{MPM}}\ne z_n\text{ or }\widehat{\mathrm{HPM}}\ne z_n)\to0$;
- **under (V0)**, that is, if $P^*(C_n,\ b_n>\varepsilon)\to0$ for every $\varepsilon>0$, then
  $P^*(C_n,\ D_n>\varepsilon)\to0$ for every $\varepsilon>0$.

In both implications $C_n$ may be replaced by the whole uninterrupted experiment. (V½) and (V0) are **hypotheses of
this corollary**. They are not assumed to hold, have no ledger row and no empirical gate here; phase 1 assumes no
frequency of visits, of completion or of passes.
**Sufficient conditions, not assumed** (from Theorem T and Theorem 4): $o_0(z_n)\to0$ in probability (T(2)); a tight
lower tail of $W_r$, $\lim_{a\downarrow0}\limsup_nP^*(W_r<a)=0$ (from $\mathbb E_0[W_rb_r]\le\delta_z$);
$T_n(M_n-1)=o_P(N_n)$.

## 3. Assumptions and their uses

The exact statement column below is transcribed from the main ledger at commit `00f2f796`. The signed cap in L-37 and L-41 is $u=16$. Letter $L$ denotes the sub-Gaussian parameter in A4 and the burn-in length in the sampler, according to context.

| Ledger ID | Exact statement |
|---|---|
| L-01 | **A1 (Gaussian linear model).** The pairs $(x_i,y_i)$ are i.i.d. copies of $(x,y)$, and $y=\alpha^*+x^\top\beta^*+\varepsilon$ with $\varepsilon\sim N(0,\sigma_*^2)$ independent of $x$ and $\sigma_*^2>0$. The quantities $\alpha^*,\beta^*,\sigma_*$ and $P_x$ may depend on $n$. |
| L-02 | **A2 (Sparsity).** $s_0\le s$ for a fixed integer $s\ge0$. $s_0$ may vary with $n$ inside $\{0,\dots,s\}$; constants are maxima over this range. |
| L-03 | **A3 (Dimension).** $2\le p\le n^A$ for a fixed $A\ge1$. |
| L-04 | **A4 (Sub-Gaussian predictors).** Every predictor has positive finite variance. There is a fixed $L\ge1$ such that, for every fixed $c>0$, there is $n_c$ with $E\exp(t\,w^\top\zeta)\le\exp\{L^2t^2\operatorname{Var}(w^\top\zeta)/2\}$ for all $n\ge n_c$, every $t\in\mathbb R$ and every $w\in\mathbb R^p$ supported on a set of at most $c\log n$ predictors. |
| L-05 | **A5 (No near-exact collinearity).** There is a fixed $c_\psi>0$ such that, for every fixed $c>0$, there is $n_c$ with $n\,\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge c_\psi$ for all $n\ge n_c$ and every nonempty set $T$ of at most $c\log n$ predictors. |
| L-06 | **A6 (Bounded signal-to-noise ratio).** There is a fixed $\bar\kappa>0$ with $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\,\sigma_*^2$. |
| L-07 | **A7′ (Identifiability and signal), replaces A7.** Put $j_0:=\lceil(2A+1)s_0\rceil+1$. **(a) Small-set floor (anchored at the true model).** $\lambda_{\min}\{\operatorname{Corr}(x_{S_0\cup J})\}\ge\varphi^2$ for every set $J$ of at most $j_0$ predictors outside $S_0$, for a fixed $\varphi\in(0,1]$ (used with $s_0\ge1$, so $S_0\cup J\neq\emptyset$). Sets are subsets of $\{1,\dots,p\}$, so their size is automatically at most $\min\{p,s_0+j_0\}$. **(b) Beta-min.** $\varphi\,b_{\min}\ge C_\beta\sqrt{\log(p\sqrt n)/n}$ for a fixed constant $C_\beta$. The assumption only names $C_\beta$; the quantifier "$C_\beta>C_{\rm sel}(s,A)$" sits in the theorem (Fable memo 1.5). With $\varphi$ inside, $C_{\rm sel}$ depends only on $(s,A)$. The condition may hold only from some index on; $n_\beta$ is the least integer such that (b) holds at every $n\ge n_\beta$ ($n_\beta=1$ if it holds at every $n$; §0, Thm S note 5). |
| L-11 | **(I1) Exact arithmetic.** Scores, tables, $\bar Z_0$, weights, probabilities, cumulative sums and comparisons are exact. |
| L-12 | **(I2) Ideal random numbers.** Each island reads an iid $U[0,1)$ stream. The streams are independent of the calibration. "Independent islands" means that the $R$ streams are independent; it is assumed only where stated. |
| L-13 | **(I3) Exact block sampling.** Every start draw and every independence proposal is one call of the backward sampler of Lemma 0, with fresh variates of its island's stream. Under (I1) and (I2) each call returns a model with law $\pi_0$, and successive calls within one island are independent. |
| L-14 | **(I4) Frozen calibration.** The grid, $N$, $L$ (and the blocks, tables and graph, which depend on the data only) are fixed before the final streams are read and are independent of them. |
| L-15 | **(I5) Uninterrupted final experiment.** The ideal run is continued through all bridge stages, terminal rounds and searches; no operation is skipped. |
| L-17 | The data are fixed and valid (finite, $n\ge3$, a non-constant response and at least one non-constant predictor; $p$ counts the retained predictors). |
| L-22 | **(S1) Multinomial resampling at every stage.** At every stage $t=1,\dots,T$, including the last, the evidence factor $N^{-1}\sum_lG_t(X_{t-1}^l)$ is computed first; then the $N$ ancestors are drawn independently with replacement, each equal to $k$ with probability $G_t(X_{t-1}^k)/\sum_lG_t(X_{t-1}^l)$. There is no resampling after stage $T$. |
| L-23 | **(S2) Independent moves.** Given the ancestors and the previous population, each slot is moved with fresh variates of its island's stream, by a kernel that depends only on that slot's own state and on the frozen settings. |
| L-24 | **(S3) The moves.** Let $\gamma_\varphi=\gamma_0e^{\varphi d}$ on $\Omega$ and $\gamma_\varphi=0$ outside. A round at temperature $\varphi$ applies the following $p+B+2$ steps, each once, in an order drawn uniformly among all orders without looking at the state. (i) Gibbs $j$, for each $j\in[p]$: move to $S\cup\{j\}$ with probability $o_j(S,\varphi)=\gamma_\varphi(S\cup\{j\})/\{\gamma_\varphi(S\cup\{j\})+\gamma_\varphi(S\setminus\{j\})\}$ and to $S\setminus\{j\}$ otherwise. (ii) Uniform swap: if $\lvert S\rvert\in\{0,p\}$ stay; otherwise draw $j$ uniformly in $S$ and $l$ uniformly outside $S$, propose $S'=S\setminus\{j\}\cup\{l\}$ and accept with probability $1\wedge\gamma_\varphi(S')/\gamma_\varphi(S)$. (iii) Neighbour swap, $B$ times, on a symmetric graph with neighbourhoods $N(\cdot)$: if $S=\emptyset$ stay; otherwise draw $j$ uniformly in $S$; if $N(j)\setminus S=\emptyset$ stay; otherwise draw $l$ uniformly in $N(j)\setminus S$, propose $S'=S\setminus\{j\}\cup\{l\}$ and accept with probability $1\wedge\dfrac{\gamma_\varphi(S')}{\gamma_\varphi(S)}\cdot\dfrac{\lvert N(j)\setminus S\rvert}{\lvert N(l)\setminus S'\rvert}$. (iv) Independence proposal: draw $S'$ from $\pi_0$ (I3) and accept with probability $1\wedge e^{\varphi[d(S')-d(S)]}$. |
| L-25 | **(S4) Recording before the draw.** In each of the four measured rounds, the Gibbs step of predictor $j$ records the conditional inclusion probability $o_j(\cdot,1)$ at the state it enters, before its draw. $\widehat{\mathrm{PIP}}_{r,j}$ is the mean of the $4N$ recordings of island $r$. |
| L-26 | **(S5) Scoring.** Every start draw and every independence proposal enters the scored set, also when the proposal is rejected or its score is reused. Every scored model lies in $\Omega$; the scored set may contain other models (block-table models, models inherited from the calibration, move candidates, search models). $\widehat{\mathrm{HPM}}$ is the $\succ$-largest scored model. |
| L-27 | **(S6) Time guard.** The guarded final call differs from the uninterrupted run only in that it may stop at a checkpoint. Checkpoints come after each bridge stage of each island and after each search. A checkpoint reads the clock and decides only whether to stop: it reads no variate and changes no particle, weight, evidence factor, recording or scored model. Under (I1), a call that returns with completed status was stopped at no checkpoint and has executed every operation of the uninterrupted run, with the same variates. |
| L-34 | **N5-a (Top store and list outputs).** The store $\mathcal T$ holds the $\min\{\|\mathcal S\|,40p+1\}$ $\succ$-largest models of the scored set $\mathcal S$; in particular $\widehat{\mathrm{HPM}}\in\mathcal T$. The list outputs are the exact renormalisation of $\gamma=\varpi m$ on $\mathcal T$: $\mathrm{PIP}^{\rm list}_j=\sum_{S\in\mathcal T,S\ni j}\gamma(S)/\sum_{S\in\mathcal T}\gamma(S)$, $\mathrm{MPM}^{\rm list}=\{j:\mathrm{PIP}^{\rm list}_j>1/2\}$, $Z^{\rm list}=\sum_{S\in\mathcal T}\gamma(S)$. |
| L-35 | **N5-b (Block tables scored).** Every block submodel $U\subseteq C_b$ with $\|U\|\le K$ belongs to the scored set of the final run. |
| L-36 | **N5-c (Occupied models scored).** Every model occupied by a particle of a final island at any time, and every feasible candidate actually formed by a final move, accepted or not, belongs to the scored set. (An infeasible Gibbs addition and a neighbour step with no candidate form no candidate.) |
| L-37 | **N5-d1 (Check (H) and subset closure; definition of the augmented method).** After the final run the augmented method applies check (H), with the fixed cap $u$, to exactly these candidates, fixed before any score of check (H) is made: the best scored model at that time; the returned model of the final local search; the returned model of LS0, when LS0 is run. A candidate $\hat S$ passes when $\|\hat S\|\le u$ and $\gamma(\hat S\cup\{j\})\le\gamma(\hat S)$ for every $j\notin\hat S$ with $\hat S\cup\{j\}\in\Omega$. Every subset of every passing candidate joins the scored set. Check (H) is a deterministic function of the data and of the run's outputs at the time it runs; it reads no variate and changes no particle, weight, evidence factor or recording. $\widehat{\mathrm{HPM}}$, the store $\mathcal T$ and the list outputs are those of the enlarged scored set. |
| L-39 | **N5-e (Move count).** $B_n=\min(\lfloor\sqrt n\rfloor,\lfloor\sqrt p\rfloor,16)\le16$. |
| L-40 | **N5-f (Certified endpoints are add-stationary).** A local search of the final run (the final local search; LS0, when it is run) that terminates with `no_improvement` at a model $C$ has scored every $C\cup\{j\}$, $j\notin C$, when $\|C\|<K$, and none of them has $\gamma(C\cup\{j\})>\gamma(C)$. So (H2) holds at $C$. |
| L-41 | **A7′$^u$(a) (Small-set floor on the certificate window).** A7′(a) with $j_0$ replaced by $\max\{j_0,u\}$, for the fixed cap $u$ of check (H). |

- L-01–L-07 supply Theorem 2(b) and Corollary 1. For Lemma D we use independent rows, bounded truth size, polynomial dimension, one-coordinate A4, and the stated population floor. Lemma C adds the Gaussian noise model, A6 and beta-min. C2(i) needs the floor on the $u$ window. C2(ii) uses the full $\max\{j_0,u\}$ window and both signal thresholds. A5 enters solely through (IN).
- L-11–L-15, L-17 and L-22–L-25 identify the experiment, its reversible steps, its records and the weighted expectation. L-26 identifies the reported best model. L-27 applies to delivery. The optional independence of islands in L-12 is unused.
- L-34 supplies the top store and list quantities, L-35 the block-table route, L-36 the implication from an occupied state to a scored state, and L-39 the move-count bound for large-sample statements about primary PIPs. L-40 identifies which shipped local-search stops imply (H2). L-37 is passed as a definition of the augmented method. Its conformance at the shipped tag is recorded as “No, not implemented.” L-41 supplies the enlarged population window when needed.
- (SP), (V½) and (V0) are hypotheses of the respective implications. The data, calibration and run assumptions impose no positive lower bound on launch, completion, coverage by a block, or a pass of (H).

## 4. Proof

### 4.1. The conditional experiment and a measured round

Fix data and calibration on $J_n$, an island $r$, and a target $z$ fixed before the final streams. Use the block partition $(C_b)$, set $r(U)=m(U)/m(\emptyset)$ in the following start-law formula, and write
$$
 \gamma_0(S)=\varpi(S)\prod_b r(S\cap C_b),\quad
 d(S)=\log r(S)-\sum_b\log r(S\cap C_b),\quad
 q_\xi(S)=\frac{\gamma_0(S)e^{\xi d(S)}}{\sum_x\gamma_0(x)e^{\xi d(x)}} .
$$
Thus $q_0=\pi_0$, $q_1=\pi$, and $M_n=\max_x\pi(x)/\pi_0(x)$. Increments on the frozen grid are $G_{t+1}=\exp((\xi_{t+1}-\xi_t)d)$. Theorem 4, Definition 1 and Lemmas 3, 4(a), 5 and 6(a),(c) give elementary-step reversibility, stationarity at each round of a stationary path, and (FK) above. The terminal stage is a record of the last bridge round, $L$ burn-in rounds and four measured rounds. At stage zero, (FK) is just the identity for the empirical mean of the exact start draws. In particular $\mathbb E_0 W_r=1$ (use $g=1$). We use the terminal record law for both a recording and a visit indicator.

**Round bound.** Fix an entire order of the elementary steps. Let $P_k$ be the kernel in position $k$ at temperature one. For $x\ne z$,
$\pi(z)P_k(z,x)=\pi(x)P_k(x,z)\le\pi(x)$. Starting at $z$, the probability of a first departure in position $k$ is at most $P_k(z,\Omega\setminus\{z\})$. For Gibbs $j$ the only possible other state is $z\triangle\{j\}$, and its contribution is zero if infeasible. These states are distinct as $j$ varies. Therefore the sum of the Gibbs departure bounds is at most $\rho_z$. Each of the remaining $B+2$ kernels has departure probability at most $\rho_z$. The chance of any departure during a round started at $z$ is at most $(B+3)\rho_z$ for every order.

Extend $\pi$ by zero outside $\Omega$. At $z$ each Gibbs recording at temperature one has absolute error
$$
 \frac{\pi(z\triangle\{j\})}{\pi(z)+\pi(z\triangle\{j\})}
 \le \frac{1-\pi(z)}{\pi(z)+1-\pi(z)}=\delta_z
$$
relative to $\mathbf1_{\{j\in z\}}$, by monotonicity in the other model's mass. In a measured round let $e^{(1)}$ be the largest absolute recording error over its $p$ coordinates. If the round starts at $z$ and stays there, $e^{(1)}\le\delta_z$. In all cases $e^{(1)}\le1$. Starting in stationarity and fixing any order independently of the entry state therefore gives
$$
 E_\pi e^{(1)}
 \le\delta_z+\pi(z)(B+3)\rho_z+\delta_z=(B+5)\delta_z. \tag{1}
$$
A full record has $e$ equal to the average of four such round errors. The coordinate-wise triangle inequality, followed by the maximum, gives $D_r\le\bar e_r$ and $D\le R^{-1}\sum_r D_r$ for every realised run.

### 4.2. Theorem T

**(1) Evidence.** Every measured round of the stationary record starts with law $\pi$. Integrate (1) and average the four bounds. Terminal (FK) gives $\mathbb E_0(W_r\bar e_r)=\bar\pi(e)\le(B+5)\delta_z$. Pointwise $\bar e_r=W_r\bar e_r+(1-W_r)\bar e_r\le W_r\bar e_r+(1-W_r)^+$. Expectation and averaging over $r$ give both mean bounds. On $\{D_r>\theta,W_r\ge a\}$ one has $W_r\bar e_r>a\theta$; Markov's inequality yields the claimed tail.

**(2) Start.** Write $a_t=q_{\xi_t}(z)>0$, $v_t(x)=q_{\xi_t}(x)/a_t$ and $Y_t=W_{(t)}/a_t$. Here $a_T=\pi(z)$ refers to the marginal state target, while (FK) at $T$ concerns the full record. By the sampling recursion, $W_{(t+1)}/W_{(t)}=\eta_t(G_{t+1})/q_{\xi_t}(G_{t+1})$ and $a_{t+1}/a_t=G_{t+1}(z)/q_{\xi_t}(G_{t+1})$. Hence
$$
 Y_{t+1}=Y_t\,\eta_t(h_{t+1}),\qquad h_{t+1}(x)=G_{t+1}(x)/G_{t+1}(z),
 \qquad v_{t+1}=v_t h_{t+1}.
$$
For $0\le t<T$, convexity of the positive part and (FK) on the state space yield
$$
 \mathbb E_0[(Y_t-Y_{t+1})^+]
 \le E_0[Y_t\,\eta_t((1-h_{t+1})^+)]
 =\sum_{x\ne z}(v_t(x)-v_{t+1}(x))^+ .
$$
For each fixed $x$, $v_t(x)=v_0(x)\exp(\xi_t[d(x)-d(z)])$ is monotone in $t$. Its positive drops sum to $(v_0(x)-v_T(x))^+$, which is at most $v_0(x)$. Summing over $x\ne z$ and using subadditivity gives $\mathbb E_0[(Y_0-Y_T)^+]\le o_0(z)$. Now $Y_0=1/\pi_0(z)$, $Y_T=W_r/\pi(z)$, and $1/\pi(z)-1/\pi_0(z)=\rho_z-o_0(z)$. Thus
$$
 \mathbb E_0[(1-W_r)^+]\le\pi(z)\big[(\rho_z-o_0(z))^++o_0(z)\big]
 =\pi(z)\max\{o_0(z),\rho_z\}.
$$
Since $E_0W_r=1$, the positive and negative parts of $W_r-1$ have the same expectation. This proves the absolute-error bound.

**(3) Visits.** For each final particle let $H_i$ be the event that it first hits $z$ at the entry to burn-in (the end of the last bridge round) or at an elementary-step endpoint during burn-in. We include both endpoints of this interval. Then $b_r=N^{-1}\sum_i\mathbf1_{H_i^c}$. After the last bridge resampling, no particle changes ancestor or is resampled. In an island, given the entry state, future moves of a slot use its own state and fresh random draws. One may generate all its future round orders in advance independently of that slot's transition draws, since each order is state-independent. Condition on the entry history and these orders, then reveal the slot's states up to its first hit. On each possible first-hit time and past, its current state is $z$. Even within a partly used order, every remaining elementary kernel preserves $\pi$. The point mass at $z$ is dominated as a measure by $\pi/\pi(z)$. If $\mu\le c\pi$ and $\pi P=\pi$, then $\mu P(A)\le c\pi P(A)=c\pi(A)$ for every $A$. Iteration therefore dominates the law at the start of **each** measured round, given this first-hit history and the orders, by $\pi/\pi(z)$. This argument conditions on the first hit only, with no restriction on later states.

The expected error in a measured round is the integral of a nonnegative function of its entry state, namely the mean of the round error for its fixed order. By domination and (1) it is at most $(B+5)\delta_z/\pi(z)$ after a hit, and also at most one. This holds for every measured round and first-hit time, including the end of the final burn-in round. With $q=\min\{1,(B+5)\rho_z\}$, summing the disjoint first-hit histories gives $\mathbb E_0[\mathbf1_{H_i}e_i]\le q\mathbb P_0(H_i)$. Set
$$
 U=\frac1{RN}\sum_{r,i}\mathbf1_{H_{ri}}e_{ri}.
$$
The complementary contribution to the mean error is at most $b$. Thus $0\le U\le1$, $D\le b+U$, and $\mathbb E_0U\le(1-\mathbb E_0b)q$. For the second assertion take $g$ in terminal (FK) to be the indicator of no hit on the specified interval. Under $\bar\pi$ the state at its left endpoint has law $\pi$. A record with no hit must be outside $z$ at this endpoint. Hence $\mathbb E_0(W_rb_r)=\bar\pi(g)\le\delta_z$.

**(4) Best model.** Under $\pi(z)>1/2$, every rival has mass at most $\delta_z<\pi(z)$. For $j\in z$ the exact PIP is at least $\pi(z)$, and for $j\notin z$ it is at most $\delta_z$. This gives the exact models. By L-26 the best scored model equals $z$ precisely when $z$ belongs to the scored set.

**(5) List outputs.** Write $m_{\mathcal T}=\pi(\mathcal T)>0$. For an inclusion event $A_j$, the decomposition of $\pi(A_j)$ by membership in $\mathcal T$ shows $|\pi(A_j\mid\mathcal T)-\pi(A_j)|\le1-m_{\mathcal T}$, with equality of the two probabilities when $m_{\mathcal T}=1$. If $z\in\mathcal T$ then $m_{\mathcal T}\ge\pi(z)$, and the error of the conditional PIP from the indicator is at most $1-\pi(z)/m_{\mathcal T}\le\delta_z$. L-34 gives $Z^{\rm list}/Z=m_{\mathcal T}$. Strict majority for $z$ implies strict majority under this conditioning, giving the asserted list MPM. L-34 keeps at least one model and keeps the best, so scoring a strict majority model puts it in the store.

**Large-sample conclusions.** For a bounded conditional error-probability bound $0\le H_n\le1$ on $J_n$, the joint error probability is at most $E^*(\mathbf1_{J_n}H_n)$. If the bound tends to zero in probability there, this expectation tends to zero: split at a fixed positive tolerance and then send the tolerance down to zero. In particular one can cap Markov bounds at one before integrating. Under posterior concentration $\delta_z\to0$ and $\rho_z\to0$ in probability. For the true target, the bad-data event (including the input's failure convention) where strict majority is unavailable has probability at most $2C_Er_n$ by Markov applied to the loss in (IN). These facts and (4)–(5) give the claimed joint best-model and list statements.

For the island intersection in (1) take the conditional bound $(B+5)\delta_z/(a\theta)$. For the pooled intersection, on $\{\min_r W_r\ge a\}$ one has $D\le (aR)^{-1}\sum_r W_r\bar e_r$. Its right side has conditional mean at most $(B+5)\delta_z/a$ for every $R$, so the same tail bound applies. A wrong thresholded model entails $D\ge1/2$; for strict tails take any $\theta<1/2$. By (3) the event $D>b+\varepsilon$ implies $U>\varepsilon$. On $\{b\le1/2-\epsilon\}$ a wrong MPM implies $U\ge\epsilon$. Markov and the bound $q$ prove both conclusions. If $o_0(z)\to0$, (2) bounds the evidence tail after capping. In (1), the conditional mean bound on pooled $D$ is at most $(B+5)\delta_z+\pi(z)\max\{o_0(z),\rho_z\}$, which also tends to zero in probability. These deductions use $B_n\le16$ or, in the signed generalisation, $(B_n+5)\rho_z=o_P(1)$, since $\delta_z\le\rho_z$. All averages use linearity and remain valid under arbitrary dependence between islands.

### 4.3. Theorem C1 and Corollary G

On $\{\hat H=z\}$, agreement gives $\widehat{\mathrm{MPM}}=z$, and the maximum error in (AG-P) is exactly $D$. The identity $\hat Z/Z=\pi(z)\hat Z/\gamma(z)$ converts the (EV) interval into the stated two-sided interval. In particular $|\hat Z/Z-1|\le\delta_z+\pi(z)t\le\delta_z+t$, also for $t\ge1$. Thus each false-pass event in C1(b) is contained in $\{S_0\in\mathcal S,\hat H\ne S_0\}$ and hence, by T(4), in the bad-data event of (IN). This gives all three joint bounds simultaneously as separate inequalities, uniformly in the settings and tolerance.

For G, couple both ideal final calls with the same data, calibration and streams. L-27 implies that on $C_n$ the guarded call has executed all operations and returned the same sampler outputs. In the augmented method the same deterministic post-processing applied to these identical completed outputs, with the same data and scores, gives the same augmented quantities. Hence $J_n\cap C_n\cap E^{\rm g}\subseteq J_n\cap E$. This inclusion also applies at each threshold in a probabilistic order bound. It requires no lower bound on $\mathbb P^*(C_n)$.

### 4.4. Lemma D. Retention and the sample correlation floor

Assume independent design rows as in A1, $s_0\le s$, A3, the one-coordinate bounds of A4, and the anchored population floor $\varphi^2$ on $S_0\cup J$ for $|J|\le w$, with fixed $w$. For some fixed $C_D$, set $\epsilon_n=C_D L^2\sqrt{\log(pn)/n}$. With probability tending to one:

1. $|\hat s_j^2/\operatorname{Var}(x_j^{\rm raw})-1|\le\epsilon_n$ simultaneously for every raw predictor. All are retained.
2. Every entry of the sample correlation matrix differs from its population value by at most $\epsilon_n$.
3. For every nonempty $T=S_0\cup J$ in the indicated window, $\lambda_{\min}(G_T/(n-1))\ge\varphi^2-(s+w)\epsilon_n$, where the columns used in $G_T$ are sample-standardised.

**Proof.** A3 implies $\log(pn)/n\to0$. In A4 choose a unit coordinate vector, admissible for all sufficiently large $n$. Its centred population-standardised coordinate $\zeta_j$ has variance one and satisfies $Ee^{t\zeta_j}\le e^{L^2t^2/2}$. The verified implication (V-1) gives $\|\zeta_j\|_{\psi_2}\le c_0L$. Here $\|X\|_{\psi_a}=\inf\{t>0:E\exp(|X|^a/t^a)\le2\}$. By (V-2), $\|\zeta_j\zeta_k\|_{\psi_1}\le c_0^2 L^2$, also for dependent coordinates or $j=k$. For $X=\zeta_j\zeta_k$, $E|X|\le\|X\|_{\psi_1}$ by $1+v\le e^v$, and the $\psi_1$ norm of a constant $m$ is $|m|/\log2$. The norm triangle inequality gives $\|X-EX\|_{\psi_1}\le (1+1/\log2)c_0^2L^2=:K_1$.

Write $R_{jk}=E(\zeta_j\zeta_k)$. Apply Bernstein's inequality (V-3) to the independent centred products across rows. The probability of
$\left|n^{-1}\sum_i\zeta_{ij}\zeta_{ik}-R_{jk}\right|>aK_1\sqrt{\log(pn)/n}$
is at most $2\exp[-cn\min\{a^2\log(pn)/n,a\sqrt{\log(pn)/n}\}]$. For fixed $a$ with $ca^2>3$, the quadratic term is smaller eventually. A union bound gives failure probability at most $2p^2(pn)^{-ca^2}=o(1)$. By independence across rows the moment-generating function of each $\bar\zeta_j$ is bounded by $e^{t^2L^2/(2n)}$. Optimising the exponential Markov bound at $t=nv/L^2$ gives $P(|\bar\zeta_j|>v)\le2e^{-nv^2/(2L^2)}$. Taking $v=L\sqrt{2\log(pn)/n}$ gives failure probability at most $2/n$ over all sample means.

On this common event let $\hat C_{jk}=n(n-1)^{-1}(n^{-1}\sum_i\zeta_{ij}\zeta_{ik}-\bar\zeta_j\bar\zeta_k)$. The product of means is at most $v^2$. Since $|R_{jk}|\le1$, all differences $|\hat C_{jk}-R_{jk}|$ are at most $h_n=c_1 L^2\sqrt{\log(pn)/n}$ with a fixed $c_1$. Diagonally $\hat C_{jj}=\hat s_j^2/\operatorname{Var}(x_j^{\rm raw})$ and $R_{jj}=1$, so all variances are positive once $h_n<1$. For the correlation, $d_{jk}=\sqrt{\hat C_{jj}\hat C_{kk}}\in[1-h_n,1+h_n]$. Thus $|\hat C_{jk}/d_{jk}-R_{jk}|\le2h_n/(1-h_n)\le4h_n$ eventually. Choose $C_D\ge4c_1$. Finally for a unit vector supported on $T$, the absolute difference of the sample and population quadratic forms is bounded by $\epsilon_n\|v\|_1^2\le |T|\epsilon_n$. Minimising the sample form gives (3). This proves all three assertions on the same event. $\square$

### 4.5. Lemma C. A strictly improving true addition

Assume A1–A4, A6, $1\le s_0\le s$, the anchored floor on the $u=16$ window and A7′(b) with $\varphi C_\beta>\sqrt{32}+\sqrt2=5\sqrt2$. With probability tending to one, **simultaneously** for every $S\in\Omega$ with $|S\setminus S_0|\le u$ and $S_0\setminus S\ne\emptyset$, some $j\in S_0\setminus S$ gives a feasible addition with $\gamma(S\cup\{j\})>\gamma(S)$.

**The exact increment.** For sample-standardised columns and response let $G_S=X_S^\top X_S$, $z_S=X_S^\top y$, $H_S=I+(n+1)G_S$, $a_0=b_0=0.01$, $\nu=a_0+n/2$. By Theorem 4 §1.3 the score, up to a positive factor common to all models, is
$$
 \gamma(S)\ \propto\ \binom{2p-1}{|S|}^{-1}
 \left(\frac{\det(I+G_S)}{\det H_S}\right)^{1/2}
 (2b_0+Q_S)^{-\nu},\qquad Q_S=\|y\|^2-n z_S^\top H_S^{-1}z_S .
$$
Here and in this scoring identity $p$ is retained dimension. Write $h=1+1/n$, $\epsilon_0=1/(n+1)$, $B_S=I-X_S(G_S+\epsilon_0 I)^{-1}X_S^\top$, and
$$
 c_j=x_j^\top B_Sx_j,\qquad
 a_j=x_j^\top[I-X_S(G_S+I)^{-1}X_S^\top]x_j .
$$
For any feasible addition $S^+=S\cup\{j\}$, $k=|S|$, the determinant ratios for $I+G$ and $H$ are respectively $1+a_j$ and $1+(n+1)c_j$, by taking the Schur complement of the old block. Completing the square gives
$$
 Q_S=\min_v\{\|y-X_Sv\|^2+(\|X_Sv\|^2+\|v\|^2)/n\},
$$
since the Hessian matrix of the quadratic form up to the factor two is $A_S=h(G_S+\epsilon_0 I)=H_S/n$ and the linear coefficient is $-2z_S$. After including $x_j$ with coefficient $b$, first minimise in $v$ with the old Hessian. The resulting constant is $Q_S$, the linear coefficient in $b$ is $-2(x_j^\top y-h x_j^\top X_S A_S^{-1}z_S)=-2x_j^\top B_S y$, and its quadratic coefficient is $h\|x_j\|^2+1/n-h^2 x_j^\top X_S A_S^{-1}X_S^\top x_j=h c_j+1/n>0$. Minimising in $b$ gives $Q_{S^+}=Q_S-\Delta_j$ with $\Delta_j=(x_j^\top B_S y)^2/(h c_j+1/n)$. Empty matrices have determinant one and fitted projection zero. Combining this with the binomial quotient yields
$$
 \log\frac{\gamma(S^+)}{\gamma(S)}
 =-\underbrace{\left[\log\frac{2p-1-k}{k+1}
      +\frac12\log\frac{1+(n+1)c_j}{1+a_j}\right]}_{\text{price}}
   +\underbrace{\nu\log\frac{2b_0+Q_S}{2b_0+Q_S-\Delta_j}}_{\text{fit gain}} . \tag{C.1}
$$
All ridge matrices here are invertible even for linearly dependent columns. The residual matrices are positive semidefinite by diagonalising $X_S^\top X_S$ on its positive eigenspaces. Inverse ordering gives $0\le c_j\le a_j$, whence the determinant ratio in the price is at most $n+1$. The prior term is at most $\log(2p)$, giving
$$
 \mathrm{price}\le\ell_n+\log2+\tfrac12\log(1+1/n). \tag{C.2}
$$

**Response in noise units.** Let $C=I-\mathbf1\mathbf1^\top/n$, $\kappa=\hat s_y/\sigma_*$, $\tilde y=\kappa y=\mu+\eta$, $\mu=X_{S_0}t$ with $t_j=\hat s_j\beta^*_j/\sigma_*$, and $\eta=C\varepsilon/\sigma_*$. On the retention event this follows from centring A1, including the intercept. The conditional noise law given the design is standard Gaussian on $\mathbf1^\perp$, so the response has positive sample variance almost surely. Let $\tilde Q_S,\tilde\Delta_j$ denote the same quadratic expressions evaluated at $\tilde y$. They are $\kappa^2 Q_S,\kappa^2\Delta_j$. Write $\beta_0=2b_0\kappa^2$. Since $Q_{S^+}\ge0$ and $b_0>0$, $0\le x:=\tilde\Delta_j/(\beta_0+\tilde Q_S)<1$. We have
$$
 \mathrm{fit\ gain}=\nu[-\log(1-x)]\ge\frac n2\,\frac{\tilde\Delta_j}{\beta_0+\tilde Q_S}. \tag{C.3}
$$

**A common event.** Apply Lemma D with $w=u$. Its conclusion gives a deterministic lower bound $\lambda_n=\varphi^2-(s+u)\epsilon_n>0$ eventually for every window eigenvalue in units $n-1$. It also gives $b_j\sqrt{1-\epsilon_n}\le |t_j|\le b_j\sqrt{1+\epsilon_n}$. The empty-null window in A7′(a) and A6 imply $\varphi^2\sum_{j\in S_0} b_j^2\le\operatorname{Var}(x^\top\beta^*)/\sigma_*^2\le\bar\kappa$ by using the signed population-standardised coefficients in the correlation quadratic form. Thus, for a fixed constant, $\|\mu\|\le\sqrt{n-1}\sum_{j\in S_0}|t_j|=O(\sqrt n)$. Conditional on the design, $\|\eta\|^2$ is a sum of $n-1$ independent squared standard normals, with mean $n-1$ and variance $2(n-1)$. Chebyshev gives $\|\eta\|^2\le n+\sqrt{n\log n}$ except with probability $O(1/\log n)$.

Write $P_S$ for the orthogonal projection onto $X_S$. Consider pairs $(S,j)$ with $S=A\cup J$, $A\subsetneq S_0$, $J\cap S_0=\emptyset$, $|J|\le u$ and $j\in S_0\setminus A$. Their number $m$ is at most $s2^s(u+1)p^u$. On the design event all their columns in $S\cup S_0$ are linearly independent. For each such pair $d_j=\|(I-P_S)x_j\|>0$ and $r(S)=\|(I-P_S)\mu\|^2>0$, since the missing true coefficients are nonzero. Thus $h_{S,j}=(I-P_S)x_j/d_j$ and $g_S=(I-P_S)\mu/\sqrt{r(S)}$ are centred unit vectors fixed given the design. Each inner product with $\eta$ is $N(0,1)$. With $\tau_n^2=2\log(2m)+2\log\log n$, the union bound and $P(|N(0,1)|>t)\le2e^{-t^2/2}$ give
$$
 \max_{(S,j)}\big\{|h_{S,j}^\top\eta|,\ |g_S^\top\eta|\big\}\le\tau_n,\qquad
 \tau_n^2\le(2u+o(1))\ell_n=O(\log n) \tag{C.4}
$$
except with conditional probability at most $4m e^{-\tau_n^2/2}=2/\log n$. The last bound uses $\log p\le\ell_n$, $\ell_n\ge\tfrac12\log n$ and A3. Intersect these design and noise events to obtain $\mathcal G_n$ with probability tending to one. The remaining estimates hold there with deterministic uniform constants and remainders. Every missing true addition is feasible for large $n$: $|S|+1\le \min(p,s+u)\le K$ for $n\ge 2(s+u)$.

**Fit denominator.** Uniformly $\|\tilde y\|\le\|\mu\|+\|\eta\|=O(\sqrt n)$, and $\beta_0=2b_0\|\tilde y\|^2/(n-1)=O(1)$. At the least-squares coefficient $\hat v$ for $\tilde y$ on $S$, $\|X_S\hat v\|\le\|\tilde y\|$ and $\|\hat v\|^2\le\|\tilde y\|^2/[(n-1)\lambda_n]$ by the eigenvalue bound. These also hold at the empty set. Evaluating the minimum in (C.1) there gives $\tilde Q_S\le\|(I-P_S)\tilde y\|^2+O(1)$. The residual square is at most $r(S)+2\sqrt{r(S)}\tau_n+\|\eta\|^2$. Since $2\sqrt r/(n+r)\le n^{-1/2}$, the cross term relative to $n+r$ is $o(1)$. Consequently
$$
 \beta_0+\tilde Q_S\le(1+o(1))(n+r(S)). \tag{C.5}
$$

**Fit numerator.** Minimising $\|x_j-X_Sv\|^2$ in the anchored window gives $d_j^2\ge(n-1)\lambda_n$, since the vector of coefficients for this difference has a coordinate one. On the range of $X_S$ the difference $R_S=B_S-(I-P_S)$ has eigenvalues $\epsilon_0/(\lambda+\epsilon_0)$ for positive Gram eigenvalues $\lambda\ge(n-1)\lambda_n$; it is zero on the orthogonal complement. Hence $\|R_S\|=O(n^{-2})$. Put $\alpha_j=h_{S,j}^\top\mu$. Then
$$
 x_j^\top B_S\tilde y=d_j(\alpha_j+h_{S,j}^\top\eta)+O(n^{-1}),\qquad
 h c_j+1/n=d_j^2(1+O(1/n)).
$$
Indeed both $|x_j^\top R_S\tilde y|$ and $|x_j^\top R_Sx_j|$ are $O(n^{-1})$ by the norm bounds. Taking absolute values before squaring gives
$$
 \tilde\Delta_j\ge(1-o(1))(|\alpha_j|-\tau_n-o(1))_+^2. \tag{C.6}
$$

**Choice of addition.** Put $M=S_0\setminus S$ and $\tilde G=X_M^\top(I-P_S)X_M$. For any $v$, $v^\top\tilde Gv=\min_w\|X_Mv-X_Sw\|^2\ge(n-1)\lambda_n\|v\|^2$ by the same window. We have $r=t_M^\top\tilde Gt_M$ and $d_j\alpha_j=(\tilde Gt_M)_j$. Choose one $j^*$ maximising $|(\tilde Gt_M)_j|$ over $M$. Since $d_j\le\sqrt{n-1}$, this **same** $j^*$ satisfies
$$
 \begin{aligned}
 |\alpha_{j^*}|&\ge\frac{\|\tilde Gt_M\|_2}{\sqrt{|M|(n-1)}}
 \ge\sqrt{n-1}\lambda_n\min_{j\in M}|t_j|
 \ge(1-o(1))\varphi^2 b_{\min}\sqrt n
 \ge(1-o(1))\varphi C_\beta\sqrt{\ell_n},\\
 |\alpha_{j^*}|&\ge\frac{r}{\|t_M\|_1\sqrt{n-1}}
 \ge\sqrt{\lambda_n r/s}.
 \end{aligned} \tag{C.7}
$$
For the second line use $r\le\|t_M\|_1\|\tilde Gt_M\|_\infty$ and $\|t_M\|_1^2\le s r/[(n-1)\lambda_n]$. The first line uses $\lambda_n=\varphi^2(1-o(1))$ with fixed $\varphi>0$.

**Two ranges of residual signal.** If $r\le(\log n)^2$, (C.5) is at most $n(1+o(1))$. Combining (C.2)–(C.7) gives
$$
 \log\frac{\gamma(S\cup\{j^*\})}{\gamma(S)}
 \ge\big[\tfrac12(\varphi C_\beta-\sqrt{2u})^2-1-o(1)\big]\ell_n . \tag{C.8}
$$
The difference inside the square is strictly greater than $\sqrt2$, so the positive part in (C.6) has the stated positive lower bound for large $n$. The positive fixed margin in (C.8) absorbs the bounded additive price.

If $r>(\log n)^2$, the second line of (C.7) dominates $\tau_n$ uniformly, since $\tau_n=O(\sqrt{\log n})$. Thus $\tilde\Delta_{j^*}\ge(1-o(1))\lambda_n r/s$. Equations (C.3) and (C.5) give
$$
 \mathrm{fit\ gain}\ge(1-o(1))\frac{\lambda_n}{2s}\frac{nr}{n+r}
 \ge(1-o(1))\frac{\varphi^2}{4s}(\log n)^2 . \tag{C.9}
$$
Here $nr/(n+r)\ge\min(n,r)/2$. This exceeds (C.2), which is $O(\log n)$ by A3. Both cases give the required strict improvement for every $S$ on $\mathcal G_n$ once $n$ is large. Taking the probability of its complement proves the lemma. $\square$

### 4.6. Theorem C2

**(i)** On $\mathcal G_n$, every model of size at most $u$ that misses a true variable has at most $u$ null variables. Lemma C supplies a strictly better feasible addition. Therefore the existence of even one such add-stationary model has probability at most $P^*(\mathcal G_n^c)=o(1)$. This is a data-only statement, simultaneous over the whole window, so it bounds a failure for a list selected using any data or run outputs. If $u<s_0$, every size-eligible candidate misses a true variable and any pass is included in this exceptional event.

**(i′)** By L-40, a shipped final local search or LS0 returning with the stop reason `no_improvement` has (H2) at its endpoint. For size $K$ there are no feasible additions, and otherwise the completed scan has compared all of them. The event of (i′) is contained in the event of (i). A move-limit termination has no such implication.

**(ii)** If at least one frozen candidate passes (H), then on $\mathcal G_n$ it contains $S_0$. By L-37 every subset of that candidate is scored, including $S_0$ itself. A subset with a higher score than the candidate still enters the enlarged scored set. On the additional event $\pi(S_0)>1/2$, T(4) selects $S_0$ as the final best model. This repairs a passing superset $S_0\cup\{j,k\}$ of size at most 16. The joint false-pass probability is at most $P^*(\mathcal G_n^c)+2C_Er_n$. Containment uses the $u$ window, and (IN) uses the $j_0$ window, A5 and $C_\beta>C_{\rm sel}$. The two thresholds and the larger of the windows are exactly those in (ii). C1(a) at $\hat H=S_0$ gives all three substituted certificate bounds. Conversely, when $S_0$ belongs to the **tested list** and $s_0\le u$, it satisfies (H1). On $\{\pi(S_0)>1/2\}$ every feasible addition has smaller score, so it satisfies (H2). Failure at this tested true model has joint probability at most $2C_Er_n$.

### 4.7. Corollary S and the one-block route

On $\{S_0\in\mathcal S,\pi(S_0)>1/2\}$, T(4) identifies $\hat H$ and L-34 puts $S_0$ in the store. By T(5) the list MPM is $S_0$, the maximum list error from its indicators is at most $\delta_{S_0}$, and $1-Z^{\rm list}/Z\le\delta_{S_0}$. The probability of the union of errors displayed in S is at most $P^*(J_n\cap\{S_0\notin\mathcal S\})+2C_Er_n=o(1)$. For each specified tail with tolerance $\varepsilon$, take $K_\varepsilon$ making $P^*(\delta_{S_0}>K_\varepsilon r_n)\le\varepsilon/2$ for large $n$ by (IN), and take $n$ large enough that the preceding exceptional-event bound is at most $\varepsilon/2$. This gives each claimed tail. In each C1(b) false pass without the scoring restriction, split according to whether $S_0$ was scored. The same sum bounds its probability. These conclusions concern the search outputs and the three joint checks.

For SP-0, L-35 scores all feasible subsets of each block before island outcomes matter. Thus on the one-block event the feasible truth is already scored, for every realisation of the streams. Shipped blocks have at most 16 predictors. For fixed $s$, feasibility holds on retention for $n\ge2s$. For a singleton truth the retained true column is in one block of the partition. Lemma D gives retention with probability tending to one, giving (SP). For a larger truth the deterministic implication still holds on its one-block event, with no bound asserted for its frequency.

### 4.8. Corollary V and its sufficient conditions

With $z=z_n$, conditional Markov applied to T(3) gives, for $M>0$,
$$
 P^*(J_n,\ U_n>M\rho_z)\le(16+5)/M .
$$
At $\rho_z=0$ the conditional mean bound forces $U_n=0$. This proves the signed random-scale order, as well as $U_n=o_P(1)$ under concentration. On $\{b\le1/2-\epsilon\}$ a wrong primary MPM forces $U\ge\epsilon$. Also $b<1$ ensures at least one occupied state was $z$, so L-36 and T(4) give $\hat H=z$ whenever $\pi(z)>1/2$. Taking the union of the two error events proves the first display of V. On completion split the best- or median-model error by $\{b>1/2-\epsilon\}$. The complement has vanishing joint error by that display and G, and (V½) controls the first part. For the inclusion errors use
$$
 P^*(C_n,D>\varepsilon)\le P^*(C_n,b>\varepsilon/2)+P^*(U>\varepsilon/2).
$$
The terms tend to zero by (V0) and T(3). Removing $C_n$ from the split and the hypotheses gives the uninterrupted forms.

For the signed sufficient conditions, take $0<a<1$. Since $0\le b_r\le1$, T(3) gives
$$
 E^*[\mathbf1_{J_n}b_r]\le P^*(J_n,W_r<a)+a^{-1}E^*[\mathbf1_{J_n}\delta_z].
$$
The second term tends to zero for fixed $a$ by boundedness and posterior concentration. Under L-12–L-14 the island marginals given data and calibration agree even for dependent streams. The bound for the mean of $b$ is therefore the same, including growing $R$. Take $\limsup_n$ and then $a\downarrow0$. A tight lower tail gives $E^*(\mathbf1_{J_n}b)\to0$, hence (V0) by Markov and (V½) by any $0<\epsilon<1/2$. T(2) gives this tight lower tail if $o_0(z_n)\to0$. For the last sufficient condition Theorem 4 part 2 gives $\operatorname{Var}_0(W_r)\le(M_n-1)\min\{1,T_n/N_n\}$ and part 1 gives $\mathbb E_0W_r=1$. Chebyshev bounds the conditional lower tail at fixed $a<1$ by $\min\{1,T_n(M_n-1)/(N_n(1-a)^2)\}$. Under the stated order this bound tends to zero in probability and therefore in mean on $J_n$. Completion can only reduce the resulting visit-error probabilities.

## 5. The signal-constant comparison

At $u=16$, $C_{\rm cert}=\sqrt{32}+\sqrt2=5\sqrt2$. Thus $\max(C_{\rm sel},5\sqrt2/\varphi)=C_{\rm sel}$ if and only if $\varphi C_{\rm sel}\ge5\sqrt2$, with equality included. The lower bound $C_{\rm sel}(s,A)\ge32\sqrt{s+1}$ follows by taking $k=s$ in the displayed definition and using $A\ge1$. At $(s,A)=(1,1)$ that definition gives $32\sqrt2$, so $\varphi\ge5/32$ suffices over the whole parameter range. For any fixed positive lower bound on $b_{\min}$ the beta-min inequalities with either fixed proof constant hold eventually since $\ell_n/n\to0$.

**The example in the signed note to C2.** Take fixed $p\ge2$, $s=s_0=2$, $A=1$, $\sigma_*=1$, and iid centred variance-one Gaussian predictor rows. Only the first pair has nonzero correlation, $1-\varphi^2$. Give these coordinates signed coefficients $(b,-b)$ with $b=C_\beta\sqrt{\ell_n/n}/\varphi$, where $C_\beta>C_{\rm sel}(2,1)$ and $0<\varphi<\sqrt2/C_\beta$ is fixed. A1 uses independent standard Gaussian noise. A2 and A3 hold eventually. Gaussian linear forms give A4 with $L=1$; every population window has smallest eigenvalue at least $\varphi^2$, giving A5 and the anchored floor. The signal variance is $2\varphi^2 b^2\to0$, giving A6, and A7′(b) holds with equality. Theorem 2(b) therefore gives concentration at the pair.

For the empty candidate $B_\emptyset=I$ and $c_j=a_j=n-1$. The price in (C.1) is exactly $\log(2p-1)+\frac12\log n=\ell_n+O(1)$. In noise units $\mu=bC(x^{\rm raw}_1-x^{\rm raw}_2)$, where each raw column here is the $n$-vector of observations. For $h_j=x_j/\sqrt{n-1}$, $h_j^\top\mu/[b\sqrt{n-1}]$ is the difference of the two sample covariances of raw column $j$ with raw columns 1 and 2, divided by $\hat s_j$. This converges in probability to $\varphi^2,-\varphi^2,0$ for $j=1,2,j>2$, respectively: each sample product average converges to its mean by Chebyshev (finite fourth moments), sample means converge to zero, and sample SDs tend to one. Also $h_j^\top\eta=O_P(1)$ for each $j$ and $\|\mu\|^2=O_P(nb^2)=O_P(\ell_n)$. Hence $\|\tilde y\|^2/n\to1$ using $\|\eta\|^2/n\to1$ and Cauchy–Schwarz. At the empty set $\beta_0+\tilde Q_\emptyset=n(1+o_P(1))$ and $h c_j+1/n=n$. In particular $\tilde\Delta_j/\ell_n\to(\varphi C_\beta)^2$ for $j=1,2$ and tends to zero for each other $j$. In (C.3) the ratio $x=O_P(\ell_n/n)$ tends to zero, so $-\log(1-x)=x(1+o_P(1))$, with the continuous ratio at zero. It follows that
$$
 \ell_n^{-1}\log\{\gamma(\{j\})/\gamma(\emptyset)\}
 \ \longrightarrow\
 \begin{cases}
  \tfrac12(\varphi C_\beta)^2-1,&j=1,2,\\
  -1,&j>2
 \end{cases}
 \quad\text{in probability}.
$$
All limits are strictly negative. A finite union shows the empty model is add-stationary with probability tending to one despite its missing true variables. This establishes the signed limitation below $\sqrt2$. The example concerns the posterior property of a candidate and makes no assertion that the engine returns it or that C2(ii) fails.

## 6. Lemma status

| Result | Status in this draft | Use |
|---|---|---|
| Posterior concentration, strict-majority failure bound | Input, Theorem 2(b), with Corollary 1 for fixed effects. Markov supplies the majority bound from the mean loss. | T, C1, C2(ii), S and V at the true target |
| Exact start sampling, elementary reversibility, stationary record, weighted empirical identity | Inputs, Theorem 4 Lemma 0, Lemmas 3, 4(a), 5 and 6(a),(c) | T(1)–(3) |
| Single-round recording bound and first-hit domination | Proved in §§4.1–4.2 | T(1), T(3), V |
| Bridge ratio telescoping | Proved in §4.2 | T(2) |
| Best-model and top-store relations | Proved in §4.2 under L-26, L-34 | T(4)–(5), C1, C2(ii), S |
| Post-completion identity | Theorem 4, Guarded delivery, and determinism of L-37, §4.3 | G |
| Lemma D | Proved in §4.4 using verified V-1–V-3 | Sample retention and full first-order floor |
| Lemma C | Proved in §4.5, including the exact ridge increment and both residual-signal ranges | C2(i), C2(i′), C2(ii) |
| Containment, closure and converse | Proved in §4.6 | C2, including substituted C1 bounds |
| One-block scoring and visit implications | Proved in §§4.7–4.8. The last sufficient condition uses Theorem 4 parts 1–2. | S (SP-0), V |

## 7. Checks

| Boundary | Consequence in the proof |
|---|---|
| $N=1$ | The evidence factor is a single positive weight, multinomial resampling picks the only slot, and (FK) still includes the weight. A visit is checked along that one slot. |
| $R=1$ | The pooled estimates, $D$ and $b$ reduce to their island quantities. No proof divides by $R-1$ or assumes island independence. |
| $T=1$ | There is one positive grid increment, so the sum of positive drops has one term at the start empirical measure. The terminal record still contains one bridge round followed by burn-in and four measured rounds. |
| $L=0$ or $B=0$ | For $L=0$ the visit interval consists of the end state of the last bridge round. For $B=0$ the two non-Gibbs steps still contribute to (1). |
| Empty target or empty truth | The empty model is a feasible subset in every block table and subset closure. T and the deterministic statements apply to $z=\emptyset$; concentration at it may be supplied as a hypothesis in target-agnostic statements. The signed true-model supplier and Lemma C require $s_0\ge1$. No beta-min for an empty support is used. |
| One-block truth | A feasible truth contained in a single block is scored by L-35. Singleton retention has probability tending to one under the signed assumptions. With two or more true columns the probability of common-block membership is unspecified. |
| $u$ versus $s_0$ | If $s_0>16$, a pass has vanishing probability. If $s_0=16$, containment and the size cap force a passing candidate on the good event to equal $S_0$. If $s_0<16$, closure includes the true subset even for a strict superset. A candidate larger than 16 fails (H1). |
| $u$ versus $K$ | Feasibility always uses $K$. At $\lvert S\rvert=K$, (H2) is vacuous. With a missing true variable in Lemma C, $\lvert S\rvert+1\le\min(p,s+16)\le K$ eventually, including $K=p$. When $K=p$ the full model already contains every retained true variable. |
| Equalities and pass events | At $\pi(z)=1/2$ no strict-majority assertion applies. Equality of neighbouring scores satisfies (H2); Lemma C proves a strict improvement. A false pass is bounded jointly with launch and, for G, completion. Neither an empty candidate list after filtering nor a rare pass licenses conditioning. |

## 8. Release gate RG-5

This is an implementation checklist for the tag that introduces the signed post-processing. Its checks are pending. RG-5 is outside the proof and has no ledger status.

- [ ] Document file and line evidence at the new tag for every gate item. Run only on completed sampler outputs, with data, exact scoring context, the necessary candidate records and the full original top store available. For archives retaining only a truncated store, recover the complete required records by replay before using the augmentation.
- [ ] Freeze the distinct candidates once, before any check score: the then-best scored model, the returned final local-search model, and the LS0 returned model if LS0 ran. Verify that subsequent offers cannot alter this list.
- [ ] Check (H1) first with $u=16$. Decide (H2) against every feasible addition using the exact-score comparison. Reuse an existing scan only for the identical candidate and a complete `no_improvement` scan; a move-limit stop does not establish (H2).
- [ ] Enumerate every subset of **every** passing candidate, including the empty set and the candidate itself. Each closure contains at most $2^{16}=65{,}536$ distinct subsets. A higher-scoring subset never terminates enumeration.
- [ ] Offer every check and closure score to the best-model record and top store in the prescribed order relation, including an equivalent prior offer for a reused score. Read the augmented best and store after all offers. Label the augmented outputs and recompute `hpm`, `hpm_F`, provenance, `near_ties`, the top store, list outputs and dependent flags. Preserve the meaning of `local_certified` as a complete flip-and-swap scan at the returned best model without strict improvement. Store the (H2) result separately.
- [ ] Verify from the code that post-processing reads no variate and changes no particle, weight, evidence factor or recording. On every completed fit compare on/off `pip_primary`, `pip_r`, `mpm`, `log_Z`, `log_Z_r` and the stream positions bit for bit. Check that changes are confined to the permitted augmented best-model, store, list, provenance and flag outputs.
- [ ] Re-score each stored model and reproduce its stored log score $F$ bit for bit. On a small fully enumerable fixture, compare the complete closure sets and every (H2) decision with independent brute force.
- [ ] Record the diff audit for every applicable Theorem 4 engine row L-11–L-15, L-17 and L-22–L-27 at the implementing tag. The signed placement adds no checkpoint to the sampler itself.

## 9. Open points

The proof uses the signed statement and assumptions as adopted. The interval $\sqrt2\le\varphi C_\beta\le5\sqrt2$ remains open as to a general guarantee of an improving true addition. The necessity of the $\sqrt{32}$ noise term is unresolved. The hypotheses do not determine the frequencies of visits, passes, launch or completion. C2(ii) remains a theorem about the augmented method pending RG-5. Phase 2 review, the ledger check and the owner's signature are subsequent protocol steps.

## 10. Citations used

- **Signed statements and ledger.** Theorem 5 phase 1, `Theory_work/Dept/t5/phase1b/PROPOSAL_FINAL.md`, as adopted in the phase 2 brief at `40f6d90d`. Verbatim assumption texts come from `Theory_work/LEDGER.md` on main at `00f2f796`.
- **Statistical input.** Theorem 2(b) and Corollary 1, `dept/theory-t2:Theory_work/Dept/t2/phase1/PROPOSAL_FINAL.md`, §§1.1–1.3. This proof uses that signed statement as an input.
- **SMC input.** `Theory_work/Dept/t4/THM4.md`, §§1.1–1.3, Definition 1, Lemmas 0, 3, 4(a), 5, 6(a),(c), Theorem 4 parts 1–2 and “Guarded delivery.”
- **Proof of Lemma D.** R. Vershynin, *High-Dimensional Probability* (first edition, author's draft dated 20 May 2024, DOI 10.1017/9781108231596). Proposition 2.5.2 (v) to (iv), p. 24, gives the one-coordinate norm. Lemma 2.7.7, p. 33, gives the product bound. Theorem 2.8.1, p. 36, and Corollary 2.8.3, p. 37, give Bernstein's inequality. The centring argument is proved in §4.4. Sonnet record `Theory_work/Dept/t5/phase1b/round1/CITE_VERIFY.md`, V-1–V-3.
- **Credibility of L-41.** The same Sonnet record, W-1, verifies Zhang and Huang (2008), (4.5) and Proposition 2, arXiv:0808.0967v1 p. 14, DOI 10.1214/07-AOS520. For centred predictors the two-sided second-moment bound implies a correlation floor $\rho_*/\rho^*$ by scaling each coefficient by the inverse predictor SD and using the variance upper bound $\rho^*$. W-2, Yang, Wainwright and Jordan (2016), Assumption B, arXiv:1505.07925v1 pp. 8–9, DOI 10.1214/15-AOS1417, and W-3, Song and Liang (2023), A1(3), arXiv:1712.08964v2 p. 4, DOI 10.1007/s11425-020-1912-6, support the type of window only. Their sample conditions do not supply our centred population floor. Earlier verification records are `dept/theory-t5u:Theory_work/Dept/t5u/round1/CITE_VERIFY.md` and `dept/theory-t2:Theory_work/Dept/t2/phase1/round1/CITE_VERIFY.md`. No additional external result is required.
