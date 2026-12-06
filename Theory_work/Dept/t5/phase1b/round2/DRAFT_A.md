# Theorem 5 · Phase 1 restart, round 2 · Prover A

## Round-2 changes

| Ruling | Revision |
|---|---|
| J1-1 | §§1–3 distinguish the shipped and augmented methods. L-37 and L-38 define the additions. The implementation checks are in release gate RG-5 (§6.1). |
| J1-2 | §2 fixes the candidate list before scoring, the feasible path cap, exact eligibility, a ranking that remains defined on perfect fits, and every prefix length. |
| J1-3 | C2 separates simultaneous containment, its implication for shipped local-search endpoints, and the best model after closure of a tested candidate. |
| J1-4 | T(1) and Corollary S bound joint error events under the launch convention; the list rates are stated as probability bounds. |
| J1-5 | The example shows failure of Lemma C below $\sqrt2/\varphi$. The necessity of the $\sqrt{2u}$ term remains open. |

Based on the merged round-1 proposal and the judge's rulings in package `779bf92f`. Ledger IDs, test texts and statuses in §3 are from main `94038817`. The statistical input, finite-data inequalities and fixed-window proof sketches are carried forward.

## 0. Constants and scope

**(a) The constant of Lemma C and C2.** Reconciled line by line (table in §4.5). The two proofs are the same up to two
steps, and both of A's steps are valid but not tight.

- *Noise level.* A bounds every noise amplitude by $\sqrt{2(u+s+1)\ell_n}$ (a union bound with a polynomially small
  failure probability). The count of pairs is at most $s2^s(u+1)p^u$, so $\sqrt{(2u+o(1))\ell_n}$ is enough, with a
  failure probability $2/\log n$. This replaces $\sqrt{2(u+s+1)}$ by $\sqrt{2u}$.
- *Denominator.* A splits at $r(S)\le n$, where the residual scale is at most $2n$, which halves the gain and gives
  the "$+2$". Splitting at $r(S)\le(\log n)^2$ keeps the scale at $n(1+o(1))$ and gives "$+\sqrt2$"; above the split
  the second signal bound makes the gain of order $(\log n)^2$, far above the price.
- **Final constant: $C_{\rm cert}(u)=\sqrt{2u}+\sqrt2$** ($7.07$ at $u=16$). A's $\sqrt{2(u+s+1)}+2$ ($9.35$ at
  $u=16,s=10$, hence $18.70$ after division by $\varphi=\tfrac12$) is a valid, weaker sufficient constant. Lemma C fails when $\varphi\,C_\beta<\sqrt2$ (counterexample, §5). Whether the term $\sqrt{2u}$ is needed is open.
- **Final condition for C2(ii).** Theorem C2(ii) assumes $C_\beta>C_{\rm sel}(s,A)$ and $\varphi\,C_\beta>\sqrt{2u}+\sqrt2$. This is
  Theorem 2's own constant exactly when $\varphi\,C_{\rm sel}(s,A)\ge\sqrt{2u}+\sqrt2$. At $u=16$: $\varphi\ge5/32$ at
  $(s,A)=(1,1)$, $\varphi\ge0.067$ at $(10,1)$. It holds for S1 (AR(1), $\rho=0.6$: $\varphi=0.5$) and for the
  equicorrelated arm ($\rho_X=0.5$: $\varphi=0.707$). It does not hold for every $\varphi\in(0,1]$ (§5).
- "40 without Lemma D" is what the constant becomes if only Theorem 2's checked design event is used; both drafts
  use the sharp step, so 40 is a fallback, not a competing value.

**(b) Lemma D.** Its fixed-window design bound uses A1 (i.i.d. rows), A2, A3 and the one-predictor part of A4. The six literature items for the windows and this lemma were checked in the round-1 verifier record (§7).

**(c) Method definitions.** L-37 defines check (H) and subset closure. L-38 defines PathSearch. Their implementation status is recorded separately in §3.2 and §6.1.

**(d) Owner choices.** D-1, the cap, placement and whether to retain PathSearch are open (§6.2).

---

## 1. Setting, inputs, notation

**Sampler.** The sampler of Theorem 4 (`THM4.md` §1.1, §1.3, Definition 1), under rows L-11 to L-15, L-17, L-22 to
L-27 as passed, with the additional Theorem 5 rows where indicated. Independence between islands (optional clause of L-12) is never used.
Theorem 4 is not changed and no row of it is edited.

**The run.** The *shipped method* is the uninterrupted final run of v3.1.1 (L-15). The *augmented method* adds check (H) with its subset closure (L-37, N5-d1) after that run and, where stated, PathSearch (L-38, N5-d2) after the islands. When both additions are used, (H) fixes its candidates after the applicable searches and before its own first score. Section 6.2 records the placement options. In each case $\mathcal S$ is the final scored set of the method under discussion and $\widehat{\mathrm{HPM}}$ is its $\succ$-largest member (L-26). Corollary G governs guarded delivery.

Theorem T, C1, C2(i), C2(i′), Corollary G, Corollary S in case SP-0, and Corollary V hold for the shipped method and also for the augmented method. C2(ii) concerns the augmented method with N5-d1. Corollary S in case SP-1 concerns the augmented method with N5-d2.

**Launch convention.** $J_n$ = {valid data, the method takes the sampler branch, the calibration is delivered}. A run
event $E$ is defined on $J_n$, and $P^*(E)$ means $P^*(J_n\cap E)$. Off $J_n$ either no report exists, or the method
enumerates $\Omega$ and reports exact quantities, for which the conclusions follow from Theorem 2(b) directly.
$\mathbb E_0,\mathbb P_0$: given the data and the frozen calibration (over the final streams). $P^*$: joint law of
data, calibration and streams. Every probability statement of this file bounds an error event intersected with $J_n$. No statement says that a launched run succeeds with probability tending to one: no row controls $P^*(J_n)$. The data-only hypotheses, input theorems and good events below retain their data-law meaning; intersecting their error events with $J_n$ can only reduce their probability.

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

---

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
  $D\le(aR)^{-1}\sum_rW_r\bar e_r$, whose conditional mean is at most $(B+5)\delta_z/a$. Hence $P^*\big(\min_rW_r\ge a,\ \widehat{\mathrm{MPM}}\ne z_n\big)\to0$.
- (3): $P^*(D>b+\varepsilon)\to0$ for every $\varepsilon>0$; $P^*(b\le\tfrac12-\epsilon,\ \widehat{\mathrm{MPM}}\ne z_n)\to0$ for
  every fixed $\epsilon>0$.
- (2): if $o_0(z_n)\to0$ in probability, then $W_r\to1$ and $D\to0$ in probability, with no event to check.
- For a general $B_n$, "$B_n\le16$" is replaced by $(B_n+5)\rho_{z_n}=o_P(1)$. This controls only the move-count term;
  consistency of the primary inclusion estimates also needs the other term (the evidence shortfall in (1), or $b_n$
  in (3)).
- The theorem is target-agnostic. Only the supplier Theorem 2(b)/Corollary 1 ($z_n=S_0$) is used here.

### 2.2 Theorem 5, part C (certificate). Sampler untouched

All checks are read on the outputs of the uninterrupted run, with $\hat H:=\widehat{\mathrm{HPM}}$ the best scored model
**after** every search and closure. $t\ge0$ is a tolerance.
- **(AG-M)** $\widehat{\mathrm{MPM}}=\hat H$.
- **(AG-P)$_t$** $\hat D:=\max_j|\widehat{\mathrm{PIP}}_j-\mathbf 1\{j\in\hat H\}|\le t$.
- **(EV)$_t$** $|\hat Z/\gamma(\hat H)-1|\le t$.
**Check (H)**, for a fixed cap $u\ge1$. A model $S\in\Omega$ is *add-stationary* when
$\gamma(S\cup\{j\})\le\gamma(S)$ for every $j\notin S$ with $S\cup\{j\}\in\Omega$. The method tests a finite list
$\mathcal C_H\subseteq\Omega$ of candidates, chosen from the data and the run before any score of check (H) is
made (row N5-d1). **(H) passes at $\hat S\in\mathcal C_H$** when (H1) $|\hat S|\le u$ and (H2) $\hat S$ is
add-stationary. The **subset closure** then scores every subset of every passing candidate. The closure is a
search, not a pass condition. The list consists of the best scored model at that time, the returned model of the final local search, and the returned model of LS0 when it ran. Duplicate entries represent the same candidate. The test never adds a newly scored model to that list.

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

**(ii) Best model (augmented method; row N5-d1).**

**Statement about the augmented method. No released engine implements it (`method-v3.1.1-listpip` does not). It certifies no fit until release gate RG-5 passes.**

Assume the hypotheses of Theorem 2(b), the floor of A7′(a)
on the window $\max\{j_0,u\}$ (row A7′$^u$(a)), and A7′(b) with a fixed
$C_\beta>\max\{C_{\rm sel}(s,A),\,C_{\rm cert}(u)/\varphi\}$. Then, for every calibration and all $N,R,T,L$, in the
uninterrupted run of the augmented method,
$$P^*\big(\text{(H) passes at some }\hat S\in\mathcal C_H,\ \ \hat H\ne S_0\big)\to0 .$$
Hence the three bounds of C1(b) hold with "(H) passes at some $\hat S\in\mathcal C_H$" in place of
"$S_0\in\mathcal S$" and $o(1)$ in place of $2C_Er_n$.
*Converse (joint form).* $P^*\big(S_0\in\mathcal C_H,\ s_0\le u,\ \text{(H) fails at }S_0\big)\le2C_Er_n$.

*Notes on (ii).*

(i) **At Theorem 2's own constant.** The maximum in (ii) equals $C_{\rm sel}(s,A)$ exactly when
$\varphi\,C_{\rm sel}(s,A)\ge\sqrt{2u}+\sqrt2$. On that domain the hypothesis on the signal is the one of Theorem
2(b) and nothing more. This is a comparison of two sufficient proof constants, at the present value of
$C_{\rm sel}$, which is not sharp. Outside the domain the theorem asks more than Theorem 2(b). Some extra
condition is needed for a check based on add-stationarity: when $\varphi\,C_\beta<\sqrt2$ there is a design
satisfying every hypothesis of Theorem 2(b) in which a wrong model is add-stationary with probability tending
to one (§5). For $\sqrt2\le\varphi\,C_\beta\le\sqrt{2u}+\sqrt2$ nothing is proved either way. The example
concerns add-stationarity; it does not show that the conclusion of (ii) fails.

(iii) A trapped model $S_0\cup\{j,k\}$ of size at most $u$ is repaired by the closure. (iv) The
closure is performed at every passing candidate, also when one of its subsets scores above it; the same guarantee
holds when several candidates are tested, because the event of Lemma C is simultaneous over the whole window.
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

### 2.4 Corollary S (SEARCH COROLLARY: PathSearch, scoring only)

The guarantee follows from scoring and exact posterior ordering. In SP-0 the block tables supply the score; in SP-1 the forward search supplies it. The list median-model guarantee follows from retention of the best scored model.

**Search property (SP).** $P^*(S_0\notin\mathcal S)\to0$.

**Corollary S.** Assume the hypotheses of Theorem 2(b), row N5-a and (SP). Then, for every calibration and all $N,R,T,L$, in the uninterrupted run,
$$P^*\Big(\widehat{\mathrm{HPM}}\ne S_0\ \text{ or }\ \mathrm{MPM}^{\rm list}\ne S_0\ \text{ or }\ \max_j\big|\mathrm{PIP}^{\rm list}_j-\mathbf 1\{j\in S_0\}\big|>1-\Pi(S_0\mid D_n)\ \text{ or }\ \frac{Z^{\rm list}}{Z}<\Pi(S_0\mid D_n)\Big)\to0 .$$
So for every $\varepsilon>0$ there is $K_\varepsilon$ with
$P^*\big(\max_j|\mathrm{PIP}^{\rm list}_j-\mathbf 1\{j\in S_0\}|>K_\varepsilon r_n\big)\le\varepsilon$ and
$P^*\big(|Z^{\rm list}/Z-1|>K_\varepsilon r_n\big)\le\varepsilon$ for all large $n$.
Theorem C1(b) then holds without the event $\{S_0\in\mathcal S\}$, with $o(1)$ in place of $2C_Er_n$. Corollary S concerns the best scored model and list reports.

**When (SP) holds.**

- **SP-0 (shipped engine; L-35, N5-b).** On the event that $S_0$ lies inside one block (which needs $s_0\le16$), $S_0\in\mathcal S$. For $s_0=1$ this event is the retention of one column, so (SP) holds. No containment frequency is assumed for multi-predictor truths.
- **SP-1 (PathSearch; L-38, N5-d2).**

  **Statement about the augmented method. No released engine implements it (`method-v3.1.1-listpip` does not). It certifies no fit until release gate RG-5 passes.**

  PathSearch is forward least squares on the standardised data. Start at $F^{(0)}=\emptyset$. Make at most $K=\min(p,\lfloor n/2\rfloor)$ additions, the cap of $\Omega$ with $p$ retained predictors. At step $k$, write $F=F^{(k-1)}$. An outside column is eligible exactly when $(I-P_F)x_j\ne0$ under (I1). Stop if none is eligible. Otherwise add the column maximizing $\{x_j^\top(I-P_F)y\}^2/\|(I-P_F)x_j\|^2$, ties to the smallest index, and refit. Rank members of the new $F=F^{(k)}$ by decreasing
  $$\tau_j(F):=\frac{\lvert x_j^\top(I-P_{F\setminus\{j\}})\,y\rvert}{\lVert(I-P_{F\setminus\{j\}})\,x_j\rVert}=\frac{\lvert\hat\beta_j\rvert}{\sqrt{(G_F^{-1})_{jj}}}.$$
  Ties go to the smallest index. Eligibility gives $G_F=X_F^\top X_F$ positive definite. This gives the order of absolute $t$-statistics when the residual sum of squares is positive and is defined also on a perfect fit. Score the nested prefixes of lengths $1,\dots,k$, each with the exact scorer. Keep every score, at most $K(K+1)/2$ in total.
  Assume A1–A6, $1\le s_0\le s$, and, **printed**:
  - **window (row A7⁺(a)):** the floor of A7′(a) for every $J$ outside $S_0$ with $|J|\le k'_1:=\max\{j_0,k'_{\rm fix}\}$,
    $$k_{\rm stage}=\Big\lceil\frac{4s}{\varphi^2}\log\frac{4s^2}{\varphi^2}\Big\rceil,\qquad k'_{\rm fix}=s\,k_{\rm stage};$$
  - **constant:** A7′(b) with $C_\beta>\max\{C_{\rm sel}(s,A),\,C_{\rm path}(s,\varphi)\}$,
    $$C_{\rm path}(s,\varphi)=\frac{4\sqrt s\,\sqrt{2(k'_{\rm fix}+s+1)}}{(1-2^{-1/2})\,\varphi}.$$
  Then (SP) holds. No bound on $b_{\max}/b_{\min}$ is assumed.
  *Sizes at $s=10$, $\varphi^2=0.25$:* $k_{\rm stage}=1{,}181$, $k'_{\rm fix}=11{,}810$ nulls (against $j_0=31$ at $A=1$);
  $C_{\rm path}\approx1.3\times10^4$, about 125 times $C_{\rm sel}(10,1)$. The guarantee also needs the feasible path to
  be that long: $K\ge\min(p,k'_{\rm fix})$. Under Corollary 1 (fixed standardised effects) the constant is immaterial:
  the condition holds from some $n$ on.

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
frequency of visits, of completion or of passes. **Sufficient conditions, not assumed:** $o_0(z_n)\to0$ (T(2)); a tight lower tail of $W_r$, $\lim_{a\downarrow0}\limsup_nP^*(W_r<a)=0$ (from $\mathbb E_0[W_rb_r]\le\delta_z$); or $T_n(M_n-1)=o_P(N_n)$ (Theorem 4).

---

## 3. Assumptions

### 3.1 Existing rows and the input (used as given)

| Item | Tag | Used by | Where (§4) |
|---|---|---|---|
| Valid data | uses L-17 | fixed-data sampler setting | P0 |
| Exact arithmetic | uses L-11 | sampler marks, transitions, scores and order; eligible-column comparisons in the augmented definition | P0, T4, SP-1 |
| Ideal random numbers | uses L-12 (not its independence clause) | T(1)–(3) | P0, T1–T3 |
| Exact block sampling | uses L-13 | T(1)–(3) (independence step reversible; start draws in (FK)) | P0, T2 |
| Frozen calibration | uses L-14 | all conditional statements | P0 |
| Uninterrupted final experiment | uses L-15 | run statements | P0 |
| Multinomial resampling at every stage; no resampling after the last stage | uses L-22 | T(1), T(2), both claims of T(3) (terminal paths and (FK)) | T1–T3 |
| Independent moves | uses L-23 | T(3) (single-path law); (FK) | T3 |
| The moves | uses L-24 | T(1)–(3) (reversibility, stay lemma) | P1 |
| Recording before the draw | uses L-25 | T(1), T(3); (AG-P) | P1, T1, T3 |
| Scoring | uses L-26 | T(4); C1; C2(ii); S | T4, §4.6(ii), §4.7 |
| Time guard | uses L-27 | Corollary G only | G |
| (IN), conclusion of Theorem 2(b) / Corollary 1 | INPUT (no new row); rests on L-01 to L-07 | large-sample readings; C1(b); C2(ii); S; V at the true support | T∞, C1, §4.6(ii), §4.7 |
| A1–A4, A6 and A7′ (on the stated window) | uses L-01 to L-04, L-06, L-07 | Lemma C and C2(i) directly; SP-1 directly uses A1–A4 and the path form of A7′ | §§4.4–4.7 |
| A5 | uses L-05 | only through (IN) | §§4.6(ii), 4.7 |

C2(i′) also uses L-40 (N5-f). C2(ii) adds L-37 (N5-d1), and SP-1 adds L-38 (N5-d2).

No row is changed. Theorem 4 is not marked REVISIT.

### 3.2 NEW Route-F rows for Theorem 5

The row texts, tests and statuses below are reproduced from the ledger at `94038817`. File and line references are relative to `Scripts/SMC_BVS/core` at the tag identified in the tests. L-37 and L-38 are NEW Route-F **definitions of the augmented method**.

| Definition | Conformance |
|---|---|
| NEW L-37 (N5-d1) | No: not implemented at `method-v3.1.1-listpip`. |
| NEW L-38 (N5-d2) | No: not implemented at `method-v3.1.1-listpip`. |

| ID | Source | Exact statement | Used in | Test | Evidence | Ledger status |
|---|---|---|---|---|---|---|
| L-34 | T5 R1 N5-a | **N5-a (Top store and list outputs).** The store $\mathcal T$ holds the $\min\{\|\mathcal S\|,40p+1\}$ $\succ$-largest models of the scored set $\mathcal S$; in particular $\widehat{\mathrm{HPM}}\in\mathcal T$. The list outputs are the exact renormalisation of $\gamma=\varpi m$ on $\mathcal T$: $\mathrm{PIP}^{\rm list}_j=\sum_{S\in\mathcal T,S\ni j}\gamma(S)/\sum_{S\in\mathcal T}\gamma(S)$, $\mathrm{MPM}^{\rm list}=\{j:\mathrm{PIP}^{\rm list}_j>1/2\}$, $Z^{\rm list}=\sum_{S\in\mathcal T}\gamma(S)$. | Theorem 5 (phase 1, proposed): T(5); Corollary S | Route F (Fundamental): definition of the list outputs; design fixed in the code. v3 conformance at tag method-v3.1.1-listpip: Yes, given I1, for a completed fit; read by the three council seats and the judge. `cpp/v3_ledger.h:35–57` (order; the store keeps the capacity-best of everything offered), `:78` (capacity $40p+1$, HPM order), `:89–94` and `:104–113` (every fresh score is offered to the best-model record and to the store); `cpp/v3_util.h:121–126` (the same order as the best-model rule); `cpp/v3_core.cpp:407–409` (ledger and cache are created inside the final run), `:427` (inherited models are offered to the record and the store through `offer_stores`; they do not enter the cache), `:358–362, 366, 510` (the store is returned); `v3_run.R:210, 220, 245–268`; `v3_fit.R:176` (list fields only on a completed fit). Two exceptions, neither on a completed fit's path to the store: `cpp/v3_core.cpp:502` offers to the best-model record alone, in the numerical-failure branch; the centre of the final local search enters the cache without a score event (`cpp/v3_engine.h:382`, called at `cpp/v3_core.cpp:456`), and it is the current best model, already offered. | T5 phase 1b R1 JUDGE_RULINGS.md (dept/theory-t5 7f7f7897) | passed |
| L-35 | T5 R1 N5-b | **N5-b (Block tables scored).** Every block submodel $U\subseteq C_b$ with $\|U\|\le K$ belongs to the scored set of the final run. | Theorem 5 (phase 1, proposed): Corollary S, case SP-0 only | Route F (Fundamental): design fixed in the code. v3 conformance at tag method-v3.1.1-listpip: Yes, given I1; read by the three council seats and the judge. `cpp/v3_start.h:76–98` (every $U\subseteq C_b$ with $\|U\|\le K$ is scored; larger ones are left NaN); `cpp/v3_core.cpp:372–387` (every non-NaN table entry is a fresh score event), `:408` (called in the final run, before the islands). | T5 phase 1b R1 JUDGE_RULINGS.md (dept/theory-t5 7f7f7897) | passed |
| L-36 | T5 R1 N5-c | **N5-c (Occupied models scored).** Every model occupied by a particle of a final island at any time, and every feasible candidate actually formed by a final move, accepted or not, belongs to the scored set. (An infeasible Gibbs addition and a neighbour step with no candidate form no candidate.) | Theorem 5 (phase 1, proposed): Corollary V only ("visited implies scored") | Route F (Fundamental): design fixed in the code. v3 conformance at tag method-v3.1.1-listpip: Yes, given I1; read by the three council seats and the judge. `cpp/v3_engine.h:89–101` (`eval` emits one score event per evaluated model), `:286–292` (every start state is evaluated). A candidate is evaluated before it can become the state: Gibbs `:120–122`, then `:131`; uniform swap `:152–153`, then `:158`; neighbour swap `:172–174`, then `:179`; independence `:184–186`, then `:191`. Resampling copies evaluated states (`:324–327`). | T5 phase 1b R1 JUDGE_RULINGS.md (dept/theory-t5 7f7f7897) | passed |
| L-37 | T5 R1 N5-d1 | **N5-d1 (Check (H) and subset closure; definition of the augmented method).** After the final run the augmented method applies check (H), with the fixed cap $u$, to exactly these candidates, fixed before any score of check (H) is made: the best scored model at that time; the returned model of the final local search; the returned model of LS0, when LS0 is run. A candidate $\hat S$ passes when $\|\hat S\|\le u$ and $\gamma(\hat S\cup\{j\})\le\gamma(\hat S)$ for every $j\notin\hat S$ with $\hat S\cup\{j\}\in\Omega$. Every subset of every passing candidate joins the scored set. Check (H) is a deterministic function of the data and of the run's outputs at the time it runs; it reads no variate and changes no particle, weight, evidence factor or recording. $\widehat{\mathrm{HPM}}$, the store $\mathcal T$ and the list outputs are those of the enlarged scored set. | Theorem 5 (phase 1, proposed): C2(ii) | Route F (Fundamental): definition of the augmented method, by construction. Conformance at tag method-v3.1.1-listpip: **No, not implemented**; stated plainly in the theorem file with C2(ii). The row says that the method is well defined, not that an engine performs it. Implementation is checked at release gate RG-5, which is not a ledger status. | T5 phase 1b R1 JUDGE_RULINGS.md (dept/theory-t5 7f7f7897) | accepted, pending J1-1, J1-2 and owner decision D-1 |
| L-38 | T5 R1 N5-d2 | **N5-d2 (PathSearch; definition of the augmented method).** After the islands the augmented method runs PathSearch on the standardised data. $F^{(0)}=\emptyset$. For $k=1,\dots,K$, with $K=\min(p,\lfloor n/2\rfloor)$: a column $j\notin F^{(k-1)}$ is eligible when $(I-P_{F^{(k-1)}})x_j\ne0$; if none is eligible the path stops; otherwise $F^{(k)}$ adds the eligible column with the largest $\{x_j^\top(I-P_{F^{(k-1)}})y\}^2/\lVert(I-P_{F^{(k-1)}})x_j\rVert^2$, ties to the smallest index. The members of $F^{(k)}$ are ordered by decreasing $\tau_j=\lvert x_j^\top(I-P_{F^{(k)}\setminus\{j\}})y\rvert/\lVert(I-P_{F^{(k)}\setminus\{j\}})x_j\rVert$, ties to the smallest index, and the nested prefixes of lengths $1,\dots,k$ are scored with the exact scorer. At most $K(K+1)/2$ models are scored; each lies in $\Omega$ and joins the scored set. PathSearch reads no variate and changes no particle, weight, evidence factor or recording. $\widehat{\mathrm{HPM}}$, the store $\mathcal T$ and the list outputs are read after it. | Theorem 5 (phase 1, proposed): Corollary S, case SP-1 only | Route F (Fundamental): definition of the augmented method, by construction. Conformance at tag method-v3.1.1-listpip: **No, not implemented**; stated plainly in the theorem file with Corollary S, case SP-1. The row says that the method is well defined, not that an engine performs it. Implementation is checked at release gate RG-5, which is not a ledger status. | T5 phase 1b R1 JUDGE_RULINGS.md (dept/theory-t5 7f7f7897) | accepted, pending J1-1, J1-2 and owner decision D-1; removed if the owner drops PathSearch |
| L-39 | T5 R1 N5-e | **N5-e (Move count).** $B_n=\min(\lfloor\sqrt n\rfloor,\lfloor\sqrt p\rfloor,16)\le16$. | Theorem 5 (phase 1, proposed): Every large-sample statement about the primary inclusion estimates (T(1), T(3), Corollary V) | Route F (Fundamental): design fixed in the code. v3 conformance at tag method-v3.1.1-listpip: Yes; read by the three council seats and the judge. `v3_preprocess.R:22` (the rule, on the retained $p$); `v3_setup.R:66–70` (the production setup uses this single $B$); `cpp/v3_core.cpp:410` (the engine receives it); `cpp/v3_core.cpp:145–146, 274` (the engine rejects every $B$ outside $1..16$, so $B\le16$ holds for every setup). | T5 phase 1b R1 JUDGE_RULINGS.md (dept/theory-t5 7f7f7897) | passed |
| L-40 | T5 R1 N5-f | **N5-f (Certified endpoints are add-stationary).** A local search of the final run (the final local search; LS0, when it is run) that terminates with `no_improvement` at a model $C$ has scored every $C\cup\{j\}$, $j\notin C$, when $\|C\|<K$, and none of them has $\gamma(C\cup\{j\})>\gamma(C)$. So (H2) holds at $C$. | Theorem 5 (phase 1, proposed): C2(i′); the reuse of a completed scan for (H2) in the release gate | Route F (Fundamental): design fixed in the code. v3 conformance at tag method-v3.1.1-listpip: Yes, given I1; read by Council-Fable and the judge, the other two seats to confirm in round 2. `cpp/v3_engine.h:394–399` (every flip is scanned; an addition is skipped only when $\|C\|\ge K$), `:407–415` (`no_improvement` only when no scanned neighbour has $F>F(C)$), `:97` ($F=\log\varpi+\log m$); `cpp/v3_core.cpp:456, 476` (the two searches). | T5 phase 1b R1 JUDGE_RULINGS.md (dept/theory-t5 7f7f7897) | accepted, pending J1-3 |

### 3.3 NEW Route-L rows for Theorem 5

| ID | Source | Exact statement | Used in | Test | Evidence | Ledger status |
|---|---|---|---|---|---|---|
| L-41 | T5 R1 A7′$^u$(a) | **A7′$^u$(a) (Small-set floor on the certificate window).** A7′(a) with $j_0$ replaced by $\max\{j_0,u\}$, for the fixed cap $u$ of check (H). | Theorem 5 (phase 1, proposed): C2 (Lemma C on the window $u$; C2(ii) with Theorem 2(b)). New only when $u>j_0$ | Route L (Literature), the route of L-07(a) and L-31: implied by a verified stronger condition, (4.5) of Zhang and Huang (2008), arXiv:0808.0967v1 p. 14, for centred predictors (zero mean is assumed in their Proposition 2, not printed with (4.5)), with $\varphi^2=\rho_*/\rho^*$ (derived); that condition bounds every finite set, so the window is covered. Same type, not a match: Yang, Wainwright and Jordan (2016), Assumption B, RE$(s)$ with $s=Ks^*$, arXiv:1505.07925v1 pp. 8–9 (a fixed floor on an uncentred normalised sample Gram matrix over all supports up to a fixed multiple of the true size; it backs the type of window, and the paper's own $K$ is not claimed to cover ours); Song and Liang (2023), A1(3), arXiv:1712.08964v2 p. 4 (a fixed floor on an uncentred, unstandardised sample Gram matrix of bounded columns over all subsets up to a diverging size; no floor and no value of $\varphi$ transfers). It holds on every window for correlation $\rho^{\|j-k\|}$ with $\varphi^2=(1-\|\rho\|)/(1+\|\rho\|)$ and for equicorrelation $\rho\in[0,1)$ with $\varphi^2=1-\rho$ (derived, as in L-07). The passage from the population floor to the sample Gram matrix is Lemma D of the theorem file, not a claim of a cited paper. | T5 phase 1b R1 JUDGE_RULINGS.md (dept/theory-t5 7f7f7897); T5 phase 1b R1 `CITE_VERIFY.md`, items W-1, W-2, W-3; T2 phase 1 R1 `CITE_VERIFY.md`, item 9(c). | passed |
| L-42 | T5 R1 A7⁺(a) | **A7⁺(a) (Small-set floor on the path window).** A7′(a) with $j_0$ replaced by $k'_1:=\max\{j_0,k'_{\rm fix}\}$, $k'_{\rm fix}=s\,\lceil(4s/\varphi^2)\log(4s^2/\varphi^2)\rceil$. | Theorem 5 (phase 1, proposed): Corollary S, case SP-1 only | Route L (Literature), the route of L-07(a) and L-31: implied by (4.5) of Zhang and Huang (2008), arXiv:0808.0967v1 p. 14, for centred predictors, with $\varphi^2=\rho_*/\rho^*$ (derived); that condition bounds every finite set, so this window is covered. Same type, not a match: Song and Liang (2023), A1(3), arXiv:1712.08964v2 p. 4 (uncentred, unstandardised; its size bound diverges, so every fixed window is eventually inside it); Yang, Wainwright and Jordan (2016), Assumption B, arXiv:1505.07925v1 pp. 8–9 (backs the type only). Narisetty and He (2014), Condition 4.5, is not a match and is not cited. $k'_1$ is a fixed integer for fixed $(s,A,\varphi)$: 11,810 at $s=10$, $\varphi^2=0.25$. When $p-s_0\le k'_1$ the row is the floor on the correlation matrix of all predictors. It holds on every window for correlation $\rho^{\|j-k\|}$ and for equicorrelation $\rho\in[0,1)$ (derived, as in L-07). | T5 phase 1b R1 JUDGE_RULINGS.md (dept/theory-t5 7f7f7897); As for A7′$^u$(a). | passed; removed if the owner drops PathSearch |

**Not rows.** The quantifiers $C_\beta>C_{\rm cert}(u)/\varphi$ and $C_\beta>C_{\rm path}(s,\varphi)$ sit in the statements, as
$C_\beta>C_{\rm sel}$ does in Theorem 2 (L-07 names only $C_\beta$). The search property (SP), (V½) and (V0) are
hypotheses of corollaries, not assumptions. The checks are observed on the run.

---

## 4. Proof sketch (where each assumption is used)

### 4.1 Common facts

- **P0 (reduction).** [L-11 to L-15, L-17] Fix valid data and a frozen calibration. The island is the object of
  `THM4.md` Definition 1; $z$ is fixed.
- **P1 (stay lemma; marks).** [L-24, L-13; `THM4.md` Lemma 3] Each step $P$ is $q_\varphi$-reversible, so
  $q_\varphi(z)P(z,y)\le q_\varphi(y)$. The $p$ Gibbs steps move to the distinct models $z\triangle\{j\}$ and cost one
  unit $\{1-q_\varphi(z)\}/q_\varphi(z)$ together; each of the other $B+2$ steps costs at most one unit. So a round
  started at $z$ stays at $z$ throughout with probability at least $1-(B+3)\{1-q_\varphi(z)\}/q_\varphi(z)$. [L-25, L-11]
  At $z$: $|o_j(z,1)-\mathbf 1\{j\in z\}|=\pi(z\triangle\{j\})/\{\pi(z)+\pi(z\triangle\{j\})\}\le\delta_z$.

### 4.2 Theorem T

- **T1 (part 1).** [L-12, L-22, L-23; (FK)] Under $\bar\pi$ the state entering each measured round has law $\pi$
  (`THM4.md` Lemma 4(a)). It differs from $z$ with probability $\delta_z$; if it equals $z$ the round leaves with
  probability at most $(B+3)\rho_z$ (P1); otherwise every mark is within $\delta_z$. So
  $\bar\pi(e)\le\delta_z+\pi(z)(B+3)\rho_z+\delta_z=(B+5)\delta_z$. (FK) with $g=e$: $\mathbb E_0[W_r\bar e_r]=\bar\pi(e)$.
  Since $\bar e_r\in[0,1]$: $\bar e_r\le W_r\bar e_r+(1-W_r)^+$. Markov for the tail.
- **T2 (part 2).** [L-22, L-13, L-24; (FK)] Put $a_t=q_{\xi_t}(z)$, $u_t(x)=q_{\xi_t}(x)/a_t$, $\mathsf D_t=W_{(t)}/a_t$. The
  evidence recursion gives $\mathsf D_{t+1}=\mathsf D_t\,\eta_t(h_{t+1})$, $h_{t+1}(x)=e^{\Delta_{t+1}[d(x)-d(z)]}$, and
  $u_th_{t+1}=u_{t+1}$. So $(\mathsf D_t-\mathsf D_{t+1})^+\le\mathsf D_t\,\eta_t\{(1-h_{t+1})^+\}$, and by (FK) its mean is at
  most $\sum_{x\ne z}\{u_t(x)-u_{t+1}(x)\}^+$. For each $x$, $u_t(x)=u_0(x)e^{\xi_t[d(x)-d(z)]}$ is monotone in $t$, so the
  drops telescope: $\sum_t\mathbb E_0(\mathsf D_t-\mathsf D_{t+1})^+\le\sum_{x\ne z}\{u_0(x)-u_T(x)\}^+\le o_0(z)$. With
  $\mathsf D_0=1/\pi_0(z)$, $\mathsf D_T=W_r/\pi(z)$ and $1/\pi(z)-1/\pi_0(z)=\rho_z-o_0(z)$:
  $\mathbb E_0(1-W_r)^+\le\pi(z)\{(\rho_z-o_0)^++o_0\}=\pi(z)\max\{o_0,\rho_z\}$. No $T$, $N$ or $M_n$. (Re-derived here.)
- **T3 (part 3).** [L-23, L-24, L-25; L-22 for both claims: no terminal resampling and (FK)] As in `phase1/round1/MERGED.md` P1–P5: given the
  island's history up to burn-in, a particle's remaining path is a chain of $L+4$ rounds from its entry state; at its
  first visit the state is $z$, and the point mass at $z$ is dominated by $\pi/\pi(z)$ is preserved by every later kernel; one measured round from a
  law $\le c\pi$ has expected largest mark error at most $c\,\pi(z)(B+5)\rho_z$. Linearity over particles and islands.
  Second claim: (FK) with $g$ = "no visit", and a stationary chain is at $z$ at the entry time with probability $\pi(z)$.
- **T4 (part 4).** [L-26, L-11] $\pi(z)>1/2$ makes $z$ the $\succ$-largest model of $\Omega$ and puts every
  $\mathrm{PIP}_j$ on $z$'s side of one half; $\widehat{\mathrm{HPM}}$ is the $\succ$-largest scored model.
- **T5 (part 5).** [N5-a] Conditioning a probability on a set of mass $\pi(\mathcal T)$ moves it by at most
  $1-\pi(\mathcal T)$; $1-\pi(z\mid\mathcal T)\le\delta_z$; $Z^{\rm list}=Z\pi(\mathcal T)$; the store keeps the best scored model.
- **T∞ (large samples).** [(IN), N5-e] $\delta_{z_n}\to0$ in probability; bounded convergence on the capped conditional
  bounds; $P^*(\pi(S_0)\le\tfrac12)\le2E^*\delta_{S_0}\le2C_Er_n$.

### 4.3 Theorem C1 and Corollary G

- **C1(a).** On $\{\hat H=z\}$ the first two are identities of events. $\hat Z/Z=\pi(z)\,\hat Z/\gamma(z)$ gives the third:
  $1-\pi(z)(1-t)\le\delta_z+t$ and $\pi(z)(1+t)-1\le t$.
- **C1(b).** [(IN), L-26] By (a), each false-pass event intersected with $\{S_0\in\mathcal S\}$ lies in
  $\{S_0\in\mathcal S,\ \hat H\ne S_0\}\subseteq\{\Pi(S_0\mid D_n)\le\tfrac12\}$ (T(4)), of probability at most $2C_Er_n$.
- **G.** [L-27] On $C_n$ the guarded call executed every operation of the uninterrupted run with the same variates,
  and delivers its outputs; so $C_n\cap E^{\rm g}\subseteq E$. Under placement (i) each added search has a checkpoint of the kind in L-27; under placement (ii) deterministic post-processing is applied to a completed record.

### 4.4 Lemma D (design on fixed windows; a lemma of this theorem, to be proved in phase 2)
**Lemma D.** Assume A1 (i.i.d. rows), A2 ($|S_0|\le s$), A3, A4 for single predictors, and the population floor $\varphi^2$ on the windows
$S_0\cup J$, $|J|\le w$, for a fixed $w$. There is a fixed $C_D$ such that, with
$\epsilon_n:=C_DL^2\sqrt{\log(pn)/n}\to0$ and probability tending to one:
(i) $|\hat s_j^2/\operatorname{Var}(x_j)-1|\le\epsilon_n$ for every $j\le p$ (so every column is retained, including every column of $S_0$);
(ii) every entry of the sample correlation matrix is within $\epsilon_n$ of the population one;
(iii) $\lambda_{\min}\{G_T/(n-1)\}\ge\varphi^2-(s+w)\epsilon_n$ for every $T=S_0\cup J$ with $|J|\le w$.
*Sketch, step by step.* [L-01, L-02, L-03, L-04, and the stated population floor]
1. A4 with one predictor ($w=e_j$, valid once $c\log n\ge1$) says that $\zeta_j$ is centred with
   $E e^{t\zeta_j}\le e^{L^2t^2/2}$: sub-Gaussian, norm at most a multiple of $L$ (citation V-1).
2. A product $\zeta_j\zeta_k$ of two sub-Gaussian variables is sub-exponential, with norm at most the product of the
   norms (V-2). For $E\exp(|X|/t)\le2$, $E|X|\le t$, hence $|EX|\le\|X\|_{\psi_1}$. Since $\|c\|_{\psi_1}=|c|/\log2$ for constants, the triangle inequality gives $\|X-EX\|_{\psi_1}\le(1+1/\log2)\|X\|_{\psi_1}$ (verifier V-2, derived centring step).
3. Bernstein's inequality for the mean of $n$ independent centred sub-exponential variables (V-3), at level
   $t=C L^2\sqrt{\log(pn)/n}$, and a union bound over the $p^2$ pairs: $\max_{j,k}|n^{-1}\sum_i\zeta_{ij}\zeta_{ik}-\operatorname{Corr}(x_j,x_k)|\le t$.
   The same for the $p$ means: $\max_j|\bar\zeta_j|\le L\sqrt{2\log(pn)/n}$.
4. The sample covariance of standardised population coordinates is $\frac{n}{n-1}\{n^{-1}\sum_i\zeta_{ij}\zeta_{ik}-\bar\zeta_j\bar\zeta_k\}$. Taking $j=k$ gives (i); dividing by the two sample standard deviations gives (ii), with absolute factors absorbed in $C_D$.
5. $G_T/(n-1)$ is the sample correlation matrix of $T$. On a set of $s+w$ predictors an entrywise error $\epsilon$ is an
   operator-norm error at most $(s+w)\epsilon$; Weyl's inequality gives (iii). $\log p\le A\log n$ (A3) gives $\epsilon_n\to0$.
*Soundness.* Each step is standard and the window is of fixed size, so no net or chaining is needed. Prover-A's proof
uses the same step ("L-03/04 imply … a union bound over $p^2$ entries … fixed window size turns entrywise error into
$o_P(1)$ in operator norm"). The two provers agree on it.
*Why it matters.* Theorem 2's checked design event ([FL]: variances within a factor 2, lower isometry with factor
$\tfrac12$) gives only $\lambda_{\min}\ge\varphi^2/4$ and $\hat s_j^2\ge\operatorname{Var}(x_j)/2$. Lemma C then holds with
$C_{\rm cert}$ multiplied by $4\sqrt2$ (§5). Lemma D uses the full declared floor to first order.

### 4.5 Lemma C, line by line

**Lemma C.** Assume A1, A2 with $1\le s_0\le s$, A3, A4, A6, the floor of A7′(a) on the window $u$, and A7′(b) with a
fixed $C_\beta$ such that $\varphi\,C_\beta>C_{\rm cert}(u)=\sqrt{2u}+\sqrt2$. Then, with probability tending to one,
**every** $S\in\Omega$ with $|S\setminus S_0|\le u$ and $S\not\supseteq S_0$ has a $j\in S_0\setminus S$ with
$S\cup\{j\}\in\Omega$ and $\gamma(S\cup\{j\})>\gamma(S)$.

Notation: $x_j$ the standardised columns ($\|x_j\|^2=n-1$), $y$ the standardised response, $\nu=0.01+n/2$,
$\varepsilon_0=1/(n+1)$. For $S\in\Omega$, $j\notin S$, $S^+=S\cup\{j\}$, $k=|S|$:
$$B_S:=I-X_S(G_S+\varepsilon_0I)^{-1}X_S^\top,\qquad c_j:=x_j^\top B_Sx_j,\qquad a_j:=x_j^\top\{I-X_S(G_S+I)^{-1}X_S^\top\}x_j .$$

**(C.1) Exact one-addition identity** (any data; from `THM4.md` §1.3; exact posterior identity).
$$\log\frac{\gamma(S^+)}{\gamma(S)}=-\underbrace{\Big[\log\frac{2p-1-k}{k+1}+\frac12\log\frac{1+(n+1)c_j}{1+a_j}\Big]}_{\text{price}}+\underbrace{\nu\log\frac{2b_0+Q_S}{2b_0+Q_S-\Delta_j}}_{\text{fit gain}},\qquad\Delta_j:=\frac{(x_j^\top B_Sy)^2}{(1+\frac1n)c_j+\frac1n}.$$
- Prior: $w(k+1)/w(k)=\binom{2p-1}{k}/\binom{2p-1}{k+1}=(k+1)/(2p-1-k)$.
- Determinants (Schur complements): $\det(I+G_{S^+})=\det(I+G_S)(1+a_j)$ and $\det H_{S^+}=\det H_S\{1+(n+1)c_j\}$.
- Fit: $Q_S=\min_v\{\|y-X_Sv\|^2+(\|X_Sv\|^2+\|v\|^2)/n\}$ is the residual sum of squares of an augmented least-squares
  problem with response $(y;0;0)$ and columns $(x_l;\,x_l/\sqrt n;\,e_l/\sqrt n)$. Adding one column lowers it by the
  squared residual inner product over the squared residual norm, which is $\Delta_j$.
- *Check.* Verified numerically against a direct evaluation of the score: 200 random cases
  ($n\in\{20,50,200\}$, $p\in\{6,12\}$, $k\le4$), largest discrepancy $2\times10^{-12}$ (R, one second; not committed).

**(C.2) Price bound** (any data). $(G_S+\varepsilon_0I)^{-1}\succeq(G_S+I)^{-1}$ gives $c_j\le a_j$, and
$(1+c)/(1+(n+1)c)\ge1/(n+1)$ for $c\ge0$. So
$$\text{price}\ \le\ \log(2p)+\tfrac12\log(n+1)\ =\ \ell_n+\log2+\tfrac12\log(1+\tfrac1n).$$
No remainder and no assumption. (In the numerical check the smallest slack was $0.045$.)

**(C.3) Noise units** [A1: L-01]. $\hat s_y\,y=X_{S_0}\theta+C\varepsilon$ with $\theta_j=\hat s_j\beta^*_j$ and $C$ the
centring. Put $\kappa=\hat s_y/\sigma_*$, $\tilde y=\kappa y=\mu+\eta$, $\mu=X_{S_0}t$, $t_j=\theta_j/\sigma_*$,
$\eta=C\varepsilon/\sigma_*$. Then $Q_S=\tilde Q_S/\kappa^2$, $\Delta_j=\tilde\Delta_j/\kappa^2$, and with $\beta_0:=2b_0\kappa^2$,
$$\text{fit gain}=\nu\log\frac{\beta_0+\tilde Q_S}{\beta_0+\tilde Q_S-\tilde\Delta_j}\ \ge\ \frac n2\cdot\frac{\tilde\Delta_j}{\beta_0+\tilde Q_S}\qquad(\log\tfrac1{1-x}\ge x,\ \nu\ge n/2).$$
Given the design, $\eta$ is a standard Gaussian vector on $\mathbf 1^\perp$.

**(C.4) Good event** $\mathcal G_n$, of probability tending to one.
- (a) [Lemma D with $w=u$: L-01 to L-04, L-41, A7′$^u$(a)] $\lambda_n:=\min_T\lambda_{\min}\{G_T/(n-1)\}\ge\varphi^2(1-o(1))$ over
  the windows $T=S_0\cup J$, $|J|\le u$; and $|t_j|\ge b_j(1-o(1))$.
- (b) [A6 with A7′(a) at $J=\emptyset$: L-06, L-07] $b_j\le\sqrt{\bar\kappa}/\varphi$, so $\|\mu\|^2\le(1+o(1))s^2\bar\kappa\,n/\varphi^2$.
- (c) [A1] $\|\eta\|^2\le n+\sqrt{n\log n}$.
- (d) [A1, A2, A3] Let $\mathcal W$ be the set of pairs $(S,j)$ with $S=A\cup J$, $A\subsetneq S_0$, $J\cap S_0=\emptyset$,
  $|J|\le u$, $j\in S_0\setminus A$; $|\mathcal W|\le s2^s(u+1)p^u$. For such a pair let
  $h_{S,j}=(I-P_S)x_j/\|(I-P_S)x_j\|$ and $g_S=(I-P_S)\mu/\|(I-P_S)\mu\|$. Given the design, $h_{S,j}^\top\eta$ and
  $g_S^\top\eta$ are $N(0,1)$. With $\tau_n^2:=2\log(2|\mathcal W|)+2\log\log n$, a union bound gives
  $\max_{\mathcal W}\{|h_{S,j}^\top\eta|,|g_S^\top\eta|\}\le\tau_n$ off an event of probability at most $2/\log n$. Since
  $\log p\le\ell_n$ and $\ell_n\ge\tfrac12\log n\to\infty$: $\ \tau_n^2\le(2u+o(1))\,\ell_n$.

On $\mathcal G_n$, fix $S$ as in the lemma, $M:=S_0\setminus S\ne\emptyset$, $r(S):=\|(I-P_S)\mu\|^2$. All sets below lie in
a window ($S\cup S_0=S_0\cup J$), and $|S|+1\le\min(p,s+u)\le K$ for $n\ge2(s+u)$.

**(C.5) Denominator.** $\tilde Q_S\le\|(I-P_S)\tilde y\|^2+\{\|P_S\tilde y\|^2+\|\hat v\|^2\}/n$ (evaluate the minimum at the
least-squares coefficient $\hat v$), and $\|\hat v\|^2\le\|\tilde y\|^2/\{(n-1)\lambda_n\}$. By (b), (c):
$\|\tilde y\|^2=O(n)$, so the bracket is $O(1)$, and $\beta_0=0.02\,\|\tilde y\|^2/(n-1)=O(1)$. Also
$\|(I-P_S)\tilde y\|^2\le r(S)+2\sqrt{r(S)}\,\tau_n+\|\eta\|^2$. Hence, uniformly in $S$,
$$\beta_0+\tilde Q_S\le(1+o(1))\{n+r(S)\}.$$

**(C.6) Numerator.** With $d_j^2:=\|(I-P_S)x_j\|^2\ge(n-1)\lambda_n$ (interlacing on the window) and
$B_S=(I-P_S)+R_S$, $0\preceq R_S$, $\|R_S\|\le\varepsilon_0/\{(n-1)\lambda_n\}$:
$$x_j^\top B_S\tilde y=d_j\,(\alpha_j+h_{S,j}^\top\eta)+O(1/n),\qquad\alpha_j:=h_{S,j}^\top\mu,\qquad(1+\tfrac1n)c_j+\tfrac1n=d_j^2\{1+O(1/n)\}.$$
So $\tilde\Delta_j\ge(1-o(1))\,(|\alpha_j|-\tau_n-o(1))_+^2$.

**(C.7) A missing true predictor with a large signal amplitude** [A7′$^u$(a), A7′(b): L-07; A2]. Let
$\tilde G:=X_M^\top(I-P_S)X_M$, a Schur complement of $G_{S\cup S_0}$, so $\lambda_{\min}(\tilde G)\ge(n-1)\lambda_n$. Then
$(I-P_S)\mu=(I-P_S)X_Mt_M$, $r(S)=t_M^\top\tilde Gt_M$, and $d_j\alpha_j=(\tilde Gt_M)_j$ for $j\in M$. Two bounds for
$j^*:=\arg\max_{j\in M}|(\tilde Gt_M)_j|$, using $d_j\le\sqrt{n-1}$:
$$|\alpha_{j^*}|\ \ge\ \frac{\|\tilde Gt_M\|_2}{\sqrt{|M|(n-1)}}\ \ge\ \sqrt{n-1}\,\lambda_n\min_{j\in M}|t_j|\ \ge\ (1-o(1))\,\varphi^2b_{\min}\sqrt n\ \ge\ (1-o(1))\,\varphi\,C_\beta\sqrt{\ell_n},\tag{A1}$$
$$|\alpha_{j^*}|\ \ge\ \frac{r(S)}{\|t_M\|_1\sqrt{n-1}}\ \ge\ \sqrt{\frac{\lambda_n\,r(S)}{s}}\qquad\big(\|t_M\|_1\le\sqrt s\,\|t_M\|_2,\ \ r(S)\ge(n-1)\lambda_n\|t_M\|_2^2\big).\tag{A2}$$
In (A1) the factor is $\varphi^2b_{\min}$, that is $\varphi$ times the beta-min quantity $\varphi\,b_{\min}$. No bound on
$b_{\max}/b_{\min}$ is used.

**(C.8) Case $r(S)\le(\log n)^2$.** By (C.5), $\beta_0+\tilde Q_S\le(1+o(1))n$. By (C.3), (C.6), (A1) and (C.4)(d):
$$\text{fit gain}\ \ge\ \frac{1-o(1)}2\big(\varphi C_\beta-\sqrt{2u}-o(1)\big)^2\,\ell_n .$$
With (C.2): $\log\{\gamma(S^+)/\gamma(S)\}\ge\big[\tfrac12(\varphi C_\beta-\sqrt{2u})^2-1-o(1)\big]\ell_n$, positive for large $n$
because $\varphi C_\beta-\sqrt{2u}>\sqrt2$ and $\ell_n\to\infty$.

**(C.9) Case $r(S)>(\log n)^2$.** By (A2), $\alpha_{j^*}^2\ge\lambda_nr(S)/s\gg\tau_n^2=O(\log n)$, so
$\tilde\Delta_{j^*}\ge(1-o(1))\lambda_nr(S)/s$ and
$$\text{fit gain}\ \ge\ (1-o(1))\,\frac{\lambda_n}{2s}\cdot\frac{n\,r(S)}{n+r(S)}\ \ge\ (1-o(1))\,\frac{\varphi^2}{4s}(\log n)^2\ \gg\ \ell_n\ \ge\ \text{price}-O(1)$$
(A3: $\ell_n\le(A+\tfrac12)\log n$).

**(C.10) Conclusion.** All $o(1)$ terms are uniform over the window on $\mathcal G_n$. So on $\mathcal G_n$, for large $n$,
every $S$ of the lemma has $\gamma(S\cup\{j^*\})>\gamma(S)$. $\square$ (sketch)

**Reconciliation with Prover-A's proof of the same lemma, line by line.**

| Step | Prover-A | Prover-F | Merged |
|---|---|---|---|
| Units | columns scaled by population standard deviations; response in noise units | sample-standardised columns; $\tilde y=\kappa y$ | same object (the projections agree); F's notation |
| Sample floor | entrywise concentration, fixed window, $\lambda_{\min}\ge n(\varphi^2-o_P(1))$ | Lemma D | identical; named Lemma D (§4.4) |
| Signal, bound 1 | $\ge(1-o_P(1))\varphi^2\sqrt n\,b_{\min}$ | (A1) | identical |
| Signal, bound 2 | $\ge(1-o_P(1))\varphi\sqrt{r/s}$ | (A2) | identical |
| Noise level | $\sqrt{2(u+s+1)\,\ell_n}$; failure probability polynomially small | $\tau_n\le\sqrt{(2u+o(1))\,\ell_n}$; failure probability $2/\log n$ | **F's**: the count of pairs is at most $s2^s(u+1)p^u$, so $2u\log p$ plus lower-order terms is enough |
| Residual scale | $\mathrm{RSS}_S\le n+r+o_P(n)$ | (C.5), the same | identical |
| Ridge correction | $0\le d_y^2Q_S-\mathrm{RSS}_S=O_P(1)$ | exact identity (C.1), then (C.6) | F's exact form; A's bound is its consequence |
| Case split | $r\le n$: scale $\le2n$, gain $\ge\tfrac14(\cdot)^2\ell_n$; $r>n$: gain of order $n$ | $r\le(\log n)^2$: scale $n(1+o(1))$, gain $\ge\tfrac12(\cdot)^2\ell_n$; above: gain $\gtrsim(\log n)^2$ | **F's**: no factor 2 is lost |
| Price | $\le\ell_n+O(1)$ on the floor event | $\le\ell_n+\log2+\tfrac12\log(1+\tfrac1n)$ for every data set | F's (exact) |
| Constant | $\varphi\,C_\beta>\sqrt{2(u+s+1)}+2$ | $\varphi\,C_\beta>\sqrt{2u}+\sqrt2$ | **$\sqrt{2u}+\sqrt2$**; A's condition implies it |
| Limit of the lemma | two-predictor counterexample when $\varphi\,C_\beta<\sqrt2$ | population remark only | **A's** counterexample (§5); it shows Lemma C fails below $\sqrt2/\varphi$ |

No step of either proof contradicts the other. Both differences are in bookkeeping, and in both the sharper line was
checked against the other draft's argument.

**Rows used in Lemma C:** L-01 (C.3, C.4(c),(d)), L-02 (counts, $\sqrt s$), L-03 (C.4(a),(d), C.9), L-04 (Lemma D),
L-06 (C.4(b), C.5), L-07(a) and L-41 on the window $u$ (C.4(a), C.6, C.7), L-07(b) (A1). (C.1) is an identity for the mathematical posterior. Lemma C uses neither A5, (IN), $C_{\rm sel}$ nor any engine row.

### 4.6 Theorem C2
- **(i) Containment.** [Lemma C] On $\mathcal G_n$, every $S$ of size at most $u$ missing any element of $S_0$ has a feasible improving addition. Thus the posterior event in (i) is contained in $\mathcal G_n^c$. The same implication holds for every tested list, including a random list. For $u<s_0$, every candidate satisfying (H1) misses truth.
- **(i′) Shipped local searches.** [C2(i), L-40 / N5-f] A final local search or LS0 endpoint returned with `no_improvement` is add-stationary by L-40. The event of an underfitted such endpoint of size at most $u$ is contained in the error event of (i). When $|C|=K$ there are no feasible additions; a `move_limit` termination supplies no certificate of add-stationarity.
- **(ii) Post-closure best model.** [C2(i), L-37 / N5-d1, (IN), L-26, T(4)] On $\mathcal G_n$, a pass at some $\hat S\in\mathcal C_H$ implies $S_0\subseteq\hat S$. Closure at that tested candidate puts $S_0\in\mathcal S$. On $\{\pi(S_0)>1/2\}$ the final best is then $S_0$. The joint false-pass probability is bounded by $P^*(\mathcal G_n^c)+2C_Er_n$. The same inclusion, followed by C1(a), gives the three C1(b) conclusions intersected with a tested pass.
- **Converse.** If $S_0\in\mathcal C_H$, $s_0\le u$ and $\pi(S_0)>1/2$, (H1) holds at $S_0$ and every feasible addition has $\gamma(S_0\cup\{j\})<\gamma(S_0)$, giving (H2). Thus the joint failure probability is at most $2C_Er_n$.

### 4.7 Corollary S

- **Statement.** [T(4), T(5), (IN), N5-a] On $\{S_0\in\mathcal S\}\cap\{\Pi(S_0\mid D_n)>\tfrac12\}$: $\hat H=S_0$, $S_0\in\mathcal T$,
  and T(5) gives the list statements. The union error in §2.4 is bounded by $P^*(J_n,S_0\notin\mathcal S)+2C_Er_n$. Each numerical tail is at most that bound plus $P^*(\delta_{S_0}>K_\varepsilon r_n)$; use (IN) and choose $K_\varepsilon$ for the stated tails.
- **SP-0.** [L-35 / N5-b] A feasible model inside one block is scored by its block table. For a singleton truth, retention suffices and Lemma D gives the needed retention probability.
- **SP-1 (peeling; sketch as adopted, not line-checked).** [L-01 to L-04, L-07, L-42 / A7⁺(a), L-38 / N5-d2]
  *Events:* sample floor $\lambda_{\min}\ge\varphi^2/2$ on the windows $S_0\cup J$, $|J|\le k'_{\rm fix}$; every single-addition
  noise amplitude on the path window at most $\tau$, $\tau^2=2(k'_{\rm fix}+s+1)\ell_n$.
  *One step:* while $F\not\supseteq S_0$, some missing true predictor has signal amplitude at least
  $\sqrt{\varphi^2r(F)/(2s)}$ (bound (A2) with $\lambda_n=\varphi^2/2$); the selected predictor, true or not, has amplitude at
  least that minus $2\tau$; so it removes at least the fraction $\varphi^2/(4s)$ of $r(F)$ once
  $2\tau\le(1-2^{-1/2})\sqrt{\varphi^2r(F)/(2s)}$, which the constant $C_{\rm path}$ ensures through
  $r(F)\ge(\varphi^2/2)\,n\,b_j^2(1-o(1))$ for every missing true $j$.
  *Peeling:* order the true effects $b_{j_1}\ge\dots\ge b_{j_{s_0}}$. Once $j_1,\dots,j_m\in F$, $r(F)\le s^2n\,b_{j_{m+1}}^2(1+o(1))$;
  while $j_{m+1}\notin F$, $r(F)\ge(\varphi^2/2)n\,b_{j_{m+1}}^2(1-o(1))$; each step multiplies $r(F)$ by at most
  $1-\varphi^2/(4s)$; after $k_{\rm stage}$ steps the bounds contradict each other. So $F^{(k)}\supseteq S_0$ for some
  $k\le k'_{\rm fix}$. *Ranking:* in a covering fit $F$ the leave-one-out residual direction for predictor $j$ has noise amplitude at most $\tau$. In noise units a null's ranking score is at most $\tau$; a true variable's score is at least $(1-o(1))\,\varphi\sqrt{n/2}\,b_{\min}-\tau>\tau$. Scaling the response multiplies all the scores $\tau_j(F)$ by the same positive factor. Hence the prefix of length $s_0$ is $S_0$ and is scored by L-38.

### 4.8 Corollary V
[T(3), T(4), N5-c, N5-e, (IN) or its analogue; L-27 through G] $U_n=O_P(\rho_{z_n})$ by conditional Markov.
$\widehat{\mathrm{MPM}}\ne z_n$ forces $D_n\ge\tfrac12$, hence $U_n\ge\epsilon$ on $\{b_n\le\tfrac12-\epsilon\}$. $b_n<1$ means a
particle occupied $z_n$, so $z_n\in\mathcal S$ (N5-c) and T(4) applies. Intersect with $C_n$ and remove
$\{b_n>\tfrac12-\epsilon\}$ by (V½), or $\{b_n>\varepsilon\}$ by (V0).

**Use map.** L-11 to L-15 and L-17 define the fixed-data experiment. L-22 to L-26 enter T(1)–(4), L-34 enters T(5), and L-27 enters G. L-39 bounds the move count in T∞ and V. L-36 gives the visited-model implication in V. (IN) enters T∞, C1(b), C2(ii), S and V at $S_0$. Lemma C and C2(i) use L-01 to L-04, L-06, L-07 and the stated window of L-41, with no A5, (IN) or engine row. C2(i′) adds L-40; C2(ii) uses L-37, (IN) and L-26. SP-0 uses L-35. SP-1 directly uses L-01 to L-04, L-07, L-42 and L-38; A5 and A6 enter Corollary S via (IN).

---

## 5. Does $C_{\rm cert}/\varphi<C_{\rm sel}$ hold?

The strict inequality $C_{\rm cert}/\varphi<C_{\rm sel}$ holds exactly when $\varphi>\varphi_{\rm cert}:=C_{\rm cert}(u)/C_{\rm sel}(s,A)$. The maximum in C2(ii) equals $C_{\rm sel}$ also at equality: $\varphi\ge\varphi_{\rm cert}$ suffices, since $C_\beta>C_{\rm sel}$ is strict.

| $(s,A)$ | $C_{\rm sel}$ | $\varphi_{\rm cert}$ at $u=16$, with Lemma D ($C_{\rm cert}=7.07$) | $\varphi_{\rm cert}$ at $u=16$, with Theorem 2's design event only ($C_{\rm cert}=40$) |
|---|---|---|---|
| $(1,1)$ | 45.25 | $5/32=0.15625$ | 0.884 |
| $(10,1)$ | 106.1 | 0.067 | 0.377 |
| $(5,2)$ | 111.4 | 0.064 | 0.359 |

- *General bound.* $C_{\rm sel}(s,A)\ge32\sqrt{s+1}$, so $\varphi\ge(\sqrt{2u}+\sqrt2)/(32\sqrt{s+1})$ suffices; with the
  smallest useful cap $u=s$ this is $\varphi\ge1/16$.
- *Prover-A's value.* With $\sqrt{2(u+s+1)}+2$ in place of $\sqrt{2u}+\sqrt2$ the same table reads $0.177$, $0.088$,
  $0.078$ (rows $(1,1)$, $(10,1)$, $(5,2)$): a valid but smaller domain.
- *Our designs.* S1: $\varphi=0.5$, $C_{\rm cert}/\varphi=14.1<106.1$. Equicorrelated arm at $\rho_X=0.5$: $\varphi=0.707$,
  $C_{\rm cert}/\varphi=10.0<45.25$. With the fallback constant 40 the equicorrelated arm would give $56.6>45.25$: there
  the claim depends on Lemma D.
- *Where each number comes from.* $\sqrt{2u}$: the largest of the noise amplitudes over the window of $u$ nulls (C.4(d)).
  $\sqrt2$: the price $\ell_n$ against the gain $\tfrac12\alpha^2$ (C.2, C.8). The factor $1/\varphi$: (A1). The fallback
  multiplies by $4\sqrt2$: a factor 4 from $\lambda_{\min}\ge\varphi^2/4$ and $\sqrt2$ from $\hat s_j^2\ge\operatorname{Var}(x_j)/2$.

**Why the comparison needs a domain (Prover-A's counterexample; re-derived with the identities of §4.5).** A7′ allows
an arbitrarily small fixed $\varphi$. Fix $p\ge2$ and $s=s_0=2$. Take Gaussian variance-one predictors, the first two
with correlation $1-\varphi^2$ and the others independent; unit noise variance; coefficients $(b,-b,0,\dots)$ with
$b=C_\beta\sqrt{\ell_n/n}/\varphi$ and $C_\beta>C_{\rm sel}(2,1)\approx55.4$; and a fixed $\varphi<\sqrt2/C_\beta$ (so
$\varphi<0.026$).
- Every population window has the floor $\varphi^2$; the signal variance is $2\varphi^2b^2\to0$; $\varphi\,b_{\min}=C_\beta\sqrt{\ell_n/n}$.
  All hypotheses of Theorem 2(b) hold, so the posterior mass of the true pair tends to one.
- At $S=\emptyset$ each true predictor has signal amplitude $\varphi^2b\sqrt n\,(1+o_P(1))=\varphi\,C_\beta\sqrt{\ell_n}\,(1+o_P(1))$ and
  noise amplitude $O_P(1)$; $r(\emptyset)=O_P(\log n)$, so the residual scale is $n(1+o_P(1))$. By (C.1)–(C.3),
  $$\frac{\log\gamma(\{j\})-\log\gamma(\emptyset)}{\ell_n}\ \longrightarrow\ \tfrac12(\varphi\,C_\beta)^2-1<0\quad(j=1,2),$$
  and the limit is $-1$ for each null predictor.
- So the empty model is add-stationary with probability tending to one, while it is wrong. Lemma C fails there.
The level $\sqrt2/\varphi$ is necessary for Lemma C. The term $\sqrt{2u}$ is not shown to be needed: for $p\le n^A$ the same proof gives $\sqrt{4Au/(2A+1)}$ in its place (remark, not claimed in the statement). Indeed $\log p\le\{2A/(2A+1)\}\ell_n$ in (C.4)(d). The counterexample concerns add-stationarity alone; other mechanisms can score the pair.

**Final statement of the comparison.** The maximum in C2(ii) equals Theorem 2's own constant on the domain $\varphi\,C_{\rm sel}(s,A)\ge\sqrt{2u}+\sqrt2$. With $u=16$, $\varphi\ge5/32$ suffices for every $(s,A)$; larger $s$ or $A$ may allow a smaller floor.
It holds for S1 (AR(1), $\rho=0.6$, $\varphi=0.5$, any $A\ge1$) and for the equicorrelated arm
($\rho_X=0.5$, $\varphi=0.707$). This is a statement about constants: the S1 signal multipliers themselves are below
$C_{\rm sel}$ (L-07, Note 2), so C2 certifies no stored S1 fit.

---

## 6. Open points

### 6.1 Release gate RG-5

RG-5 is a release gate outside the assumption ledger. It has no ledger status. The tagged driver (`cpp/v3_core.cpp:443–480`) runs the islands, final local search and optional LS0. Its flips-and-swaps scan (`cpp/v3_engine.h:379–419`) supplies evidence for L-40. The tag has neither augmented search. Until the following gate passes, no fit is certified by (H) and no released-engine claim uses PathSearch.

**Implementation requirements at the proposed release tag**

1. **Variates and state.** Each added procedure is deterministic in the data and the run's outputs at the time it runs. It calls no random-number routine and changes no particles, weights, evidence factors or recordings.
2. **PathSearch, if included.** Start at the empty set on the standardised data. At most $K=\min(p,\lfloor n/2\rfloor)$ times, maximize the normalized squared residual inner product of SP-1 over eligible outside columns. In exact arithmetic, eligibility means $(I-P_F)x_j\ne0$. Stop if none is eligible. At each resulting fit $F^{(k)}$, rank by decreasing $\tau_j(F^{(k)})=|\hat\beta_j|/\sqrt{(G_{F^{(k)}}^{-1})_{jj}}$; break both selection and ranking ties by smallest index. Offer the nested prefixes of lengths $1,\ldots,k$ to the exact scorer, keeping every score, at most $K(K+1)/2$ in all.
3. **Check (H) and closure.** Before any score for (H), fix $\mathcal C_H$ to the then-best scored model, returned final local-search model and returned LS0 model when LS0 ran. H1 is tested first. For a candidate of size at most $u$, H2 compares every feasible addition to that candidate. Reuse only a completed `no_improvement` scan at exactly that model (L-40), never a `move_limit` result. Score all $2^{|\hat S|}$ subsets of every passing candidate, even if a subset improves upon it.
4. **Offers.** Every score in the added procedures goes to the same best-model record and top store as the existing offers at `cpp/v3_ledger.h:89–94`. Reused scores must have equivalent offers.
5. **Final fields.** Read `hpm`, `hpm_F`, provenance, `near_ties`, the top store, list fields and dependent flags after all added scoring. Recompute `local_certified` under its shipped definition: a complete scan of flips **and swaps** at the returned best model with no strict improvement. Record H2 separately. Under placement (i) with PathSearch before the final local search, `local_search`, `hpm_before_local`, E3 and the LS0 fields may also change.
6. **Placement and guards.** Under (i) each added search is followed by a checkpoint. A fit that completed with searches off may stop at a new checkpoint with searches on. Under (ii), post-process the completed fit, label the augmented outputs and recompute every dependent field.

**Four conformance checks**

1. Record the file:line read for all six requirements at the release tag, including the exact numerical rule the implementation uses for eligibility and its relation to the ideal comparison of (I1).
2. With searches on versus off, require bit-identity of `pip_primary`, `pip_r`, `mpm`, `log_Z`, `log_Z_r` **and the stream positions**, on fixtures of every design shape in use. Under (ii) compare every completed fit. Under (i) compare runs completing under both settings, and record stops at new checkpoints.
3. On small enumerable fixtures compare H2 and the subsets of each passing candidate with brute force, and all forward steps, ranking orders and prefixes with an independent reference. Include a perfect fit $y=x_1$ with a later eligible column whose fitted coefficient is zero. Under (ii), re-scoring **every** stored model must reproduce its stored $F$ bit for bit.
4. At the new tag audit the diff against every active Theorem 4 row. Under (i) re-read the Route-F evidence for L-13, L-22 through L-27, and N5-a, N5-b, N5-c, N5-e and N5-f (L-34–36, L-39–40). The texts of the existing rows stand; this is a conformance read with no REVISIT.

### 6.2 Choices for the owner

**D-1, pending at the phase-1 signature.** (a) Sign C2(ii) and SP-1 as augmented-method statements with their labels and RG-5. (b) Sign only the shipped-method results listed in §1; C2(ii), SP-1 and their dedicated rows L-37, L-38 and L-42 can return through phase 1 when implemented. (c) Keep phase 1 open while the searches are written, then read their code at the new tag. The judge recommends (a). The proposal leaves the decision to the owner.

**Choice 1: the cap $u$ of check (H).** It enters the signed statement in three places: the window row (A7′(a) on
$\max\{j_0,u\}$), the constant $C_{\rm cert}(u)=\sqrt{2u}+\sqrt2$, and the cost of the closure.

| $u$ | scores per closure, at most | $C_{\rm cert}(u)$ | smallest $\varphi$ with Theorem 2's own constant, worst case $(s,A)=(1,1)$ | window row new when |
|---|---|---|---|---|
| 12 | 4,096 | 6.31 | 0.140 | $j_0<12$ |
| **16 (proposed)** | 65,536 | 7.07 | $5/32$ | $j_0<16$ |
| 20 | 1,048,576 | 7.74 | 0.171 | $j_0<20$ |

A pass at the true model needs $u\ge s_0$, so $u$ must be at least the largest true size the paper wants covered
($s_0=10$ in S1). A larger $u$ lets (H) pass at larger add-stationary models and repairs larger traps, at a cost that
doubles with each unit. The judge recommends 16. The choice remains with the owner.

**Choice 2: where the added searches run.**
- **(i) Inside the guarded final call**, after the islands (PathSearch before the final local search, so that it
  starts from a best model that includes the path models), each followed by a checkpoint. The outputs include the
  searches natively. A run that would have completed can stop at a new checkpoint and return no output, as already
  happens for LS0. New engine tag; new fits for every reported field that changes.
- **(ii) As post-processing of a completed fit.** The sampler outputs are untouched and bit-identical. The augmented
  outputs are labelled as such, and `hpm`, `hpm_F`, provenance, `near_ties`, the top store, the list fields and the
  dependent flags are recomputed. This needs the archive of each fit to hold the full top store, the column map and
  reproducible data; the S1/S2 records keep only the top 50 models (T5U §3.5), so exact list updates there need full
  stores or replays.
- Both placements are covered by the mathematical statements and the delivery coupling. The judge recommends post-processing; the owner has not selected a placement.

**Choice 3: whether to retain PathSearch.**
C2(ii) uses only closure. SP-0 remains a shipped-method result. If the owner drops PathSearch, SP-1, L-38 and L-42 leave the proposal. The $u$ alternatives and both placements above remain available for check (H).

### 6.3 Other open points
1. **Lemma D** is a lemma of this theorem, to be proved in phase 2. The value $C_{\rm cert}=\sqrt{2u}+\sqrt2$ and the
   comparison for the equicorrelated arm rest on it. Its V-1 to V-3 source checks are complete; the centring step is derived in §4.4.
2. **Constants of Corollary S** ($k_{\rm stage}$, $k'_{\rm fix}$, $C_{\rm path}$) are printed as adopted, and both drafts
   print the same values; SP-1 is a sketch and is not line-checked. The bookkeeping of Lemma C would lower them
   (roughly: window 4,800 nulls and constant about 4,200 at S1's values, by my arithmetic); not proposed in this round.
3. **Inherited from Theorem 2:** the S1 design lies below $C_{\rm sel}$ at every $n$ (L-07, Note 2). No statement here
   certifies a stored fit, by design of an asymptotic result.
4. **Pseudo-true targets.** Theorem T is target-agnostic, but the only signed supplier is Theorem 2(b)/Corollary 1.
   C2 and SP-1 concern $S_0$ only. C2(i) uses the assumptions printed there, while C2(ii) also uses (IN).
5. **Tested candidates.** Containment in C2(i) is simultaneous. C2(ii) uses exactly the fixed list in L-37.
6. **Scope.** The v3.1.1 engine. The 1M engine is outside Theorem 4 and outside this theorem. The list outputs are
   outside Theorem 4's claim and are covered here only through N5-a.
7. Pass frequencies of the checks and the grid's $b_n$ belong in a later remark. The visit corollary asserts neither visit hypothesis.

## 7. Sources

**Inputs from the repository.** Theorem 4 (`Theory_work/Dept/t4/THM4.md`): §1.1, §1.3, Definition 1, Lemmas 3–6,
"Guarded delivery". Theorem 2(b) and Corollary 1 (`t2/phase1/PROPOSAL_FINAL.md` §1). T5U `PROPOSAL.md` (the adopted
form). `phase1/round1/MERGED.md` (visit form).

### Round-1 literature verification

The Sonnet verifier recorded all six items W-1–W-3 and V-1–V-3 in `phase1b/round1/CITE_VERIFY.md`. The two window rows reproduce the ruled comparisons in §3.3.

**A. Credibility of the two window rows.**

| # | Reference | Item to read | What we claim | Earlier record |
|---|---|---|---|---|
| W-1 | C.-H. Zhang and J. Huang (2008), "The sparsity and bias of the Lasso selection in high-dimensional linear regression", *Ann. Statist.* 36(4), 1567–1594, DOI 10.1214/07-AOS520 (arXiv:0808.0967) | condition (4.5) | for centred predictors (zero mean in Proposition 2), population variances of all unit directions between fixed $\rho_*,\rho^*$; implies $\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge\rho_*/\rho^*$ for **every** $T$, hence on both windows; stronger than ours | T2 phase 1 R1 `CITE_VERIFY.md`, item 9(c); the test of the passed row L-31 uses it for an enlarged window |
| W-2 | Y. Yang, M. J. Wainwright and M. I. Jordan (2016), "On the computational complexity of high-dimensional Bayesian variable selection", *Ann. Statist.* 44(6), 2497–2532, DOI 10.1214/15-AOS1417 (arXiv:1505.07925v1) | Assumption B, RE$(s)$, as used with $s=Ks^*$ in Theorem 1 | a fixed floor on the normalised sample Gram matrix over all supports up to a fixed multiple of the true size; uncentred sample Gram; same type only, with an additional SI condition; its own $K$ need not cover our window | T5U `round1/CITE_VERIFY.md`, item 2; T2 item 4(b) |
| W-3 | Q. Song and F. Liang (2023), "Nearly optimal Bayesian shrinkage for high-dimensional regression", *Sci. China Math.* 66(2), 409–442, DOI 10.1007/s11425-020-1912-6 (arXiv:1712.08964v2) | condition A1(3) | a fixed floor on the unstandardised sample Gram matrix of bounded columns over all supports up to a diverging size; covers every fixed window; same type, not an equivalence (different normalisation; no value of $\varphi$ is imported) | T5U `round1/CITE_VERIFY.md`, item 4 |

Not cited as support: Narisetty and He (2014), Condition 4.5 (a minimum nonzero eigenvalue that may shrink; recorded
as not a match in T5U `CITE_VERIFY.md`, item 3).

**B. Proof citations for Lemma D.** The verifier read the first-edition author draft of 20 May 2024. The independent centring argument is in §4.4, step 2.

| # | Reference | Item to read | Used for |
|---|---|---|---|
| V-1 | R. Vershynin (2018), *High-Dimensional Probability: An Introduction with Applications in Data Science*, Cambridge University Press, DOI 10.1017/9781108231596 | Proposition 2.5.2 (equivalent sub-Gaussian properties: a centred variable with $Ee^{t\zeta}\le e^{L^2t^2/2}$ has sub-Gaussian norm at most a constant times $L$) | step 1 of Lemma D. Earlier record: T2 `CITE_VERIFY.md`, item 11 (author's draft of 20 May 2024) |
| V-2 | same book | Lemma 2.7.7 (the product of two sub-Gaussian variables is sub-exponential, with $\|XY\|_{\psi_1}\le\|X\|_{\psi_2}\|Y\|_{\psi_2}$), with centring derived in the verifier's V-2 record and §4.4 | step 2 |
| V-3 | same book | Theorem 2.8.1 (Bernstein's inequality for sums of independent centred sub-exponential variables) or its form for averages, Corollary 2.8.3 | step 3 |

**C. Sources used only through other theorems.** The literature behind L-01 to L-07 and L-11 to L-27 is in the
records of Theorems 2 and 4 and is not re-listed.

**Unreachable sources.** None needed. Clopper and Pearson (1934), DOI 10.1093/biomet/26.4.404, is not used in this
form (no gates); Prover-A notes that a readable copy now exists for a later grid remark.
