# Theorem 5, phase 2, round 2. Complete proof, Prover-A

Revised from the round-1 merged proof under the round-2 package at `bb360216`. The signed statement is in §§1–2, the verbatim ledger statements in §3, and the proof in §§4–5.

## Round-2 changes

| Item | Location and revision |
|---|---|
| J5-1 | §4.0, Lemma M, its proof and use audit; §§4.2, 4.8 and §9.1. Conditioning and measurability for one island, extension to nonnegative or data-bounded integrands, and pooling by pointwise bounds. |
| J5-2 | §4.5, Lemma C, (C.4)–(C.10), and §9.6. Both probabilistic and deterministic conclusions start at the displayed index. All numerical tests use deterministic envelopes. |
| N5-1 | §4.0, launch event and inherited scores. C1, C2, S and G use event inclusions. |
| N5-2 | §4.0, Target, and §8.15. Conventions and probability bound for a target outside the feasible space. |
| N5-3 | §5, Proposition X and the singleton calculation; §9.3. The case $s=1$ is recorded as an open sharpening. |
| N5-4 | §4.9 (E7), §§4.2 and 4.8, (C.6)–(C.7), and §5, sample correlations. Capped convergence, residual bounds and uniform fourth moments. |
| N5-5 | §4.4, Step 4, and (C.2). Single definition of $\epsilon_n$ and identification of the retained dimension. |
| N5-6 | §4.2, large-sample reading (2), and §4.8(a)–(c). Markov scaling and the pooled visit bound, including the order of limits. |
| N5-7 | §4.7, SP-0. Feasibility follows from the one-block hypothesis and A2. |
| N5-8 | §4.9 (E2). The pointwise quadratic inequality precedes minimisation. |
| N5-9 | §5, final paragraph, and §8.9. The strict threshold and the slack at equality. |
| N5-10 | §4.1, Lemma 4.2, §4.2, part 3, and §8.6. Point-mass notation and the empty-target cases. |

**Deletions and substitutions made to the signed text (owner's choices of 2026-12-06), and nothing else.**
1. Corollary S, case SP-1 (PathSearch), is deleted, with its label, its window and its constant.
2. Every use of rows L-38 (N5-d2) and L-42 (A7⁺(a)) is deleted: in §1 ("the run; two methods", "which result is
   about which"), in the row list and in the use maps.
3. The cap is $u=16$: check (H) reads "with the cap $u=16$". The symbol $u$ is kept in the formulas; everywhere
   $u=16$, so $C_{\rm cert}(u)=\sqrt{32}+\sqrt2=5\sqrt2\approx7.07$.
4. Placement: check (H) and its closure are post-processing of the completed fit; the sampler outputs are unchanged.
No other statement or assumption is changed. Section numbers of the statement are kept, so "(§5)" in note (i) of
Theorem C2 still points to the counterexample.

---

## 1. Setting, inputs, notation

**Sampler.** The sampler of Theorem 4 (`THM4.md` §1.1, §1.3, Definition 1), under rows L-11 to L-15, L-17, L-22 to
L-27 as passed, and the Theorem 5 rows L-34 to L-37 and L-39 to L-41 (§3). Independence between islands
(optional clause of L-12) is never used. Theorem 4 is not changed and no row of it is edited.

**The run; two methods.** Every statement is about an **uninterrupted ideal run** (L-15).
- *Shipped method:* the uninterrupted final run of v3.1.1.
- *Augmented method:* the shipped run followed by check (H) with its closure (N5-d1), applied as post-processing
  of the completed fit (the sampler outputs are unchanged). Check (H) fixes its candidates before its own first
  score.

$\mathcal S$ is the scored set of the method in question at the end of its run; $\widehat{\mathrm{HPM}}$ is the
$\succ$-largest element of $\mathcal S$ (L-26). Delivery by the guarded call is Corollary G.
*Which result is about which.* Theorem T, C1, C2(i), C2(i′), Corollary G, Corollary S in case SP-0 and Corollary V
hold for the shipped method (and for the augmented one). C2(ii) is about the augmented method with N5-d1.

**Launch convention.** $J_n$ = {valid data, the method takes the sampler branch, the calibration is delivered}. A run
event $E$ is defined on $J_n$, and $P^*(E)$ means $P^*(J_n\cap E)$. Every probability statement of this file bounds an
error event intersected with $J_n$. No statement says that a launched run succeeds with probability tending to
one: no row controls $P^*(J_n)$. The data-only hypotheses, the input theorems and the good events of §4 keep their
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
- **Check (H)**, with the cap $u=16$. A model $S\in\Omega$ is *add-stationary* when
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
(Note (ii) of round 1 is deleted; it is now the last sentence of part (i). The next three notes attach to part (ii).)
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

---

## 3. Assumptions (ledger rows, verbatim)

Rows are copied from `Theory_work/LEDGER.md` on main e6f6ef91. Rows L-38 (N5-d2) and L-42 (A7⁺(a)) are withdrawn by
the owner's choice and are not used. (IN), the search property (SP), (V½) and (V0) are an input and hypotheses of
corollaries, not rows. The quantifiers on $C_\beta$ sit in the statements. No row is changed; Theorem 4 is not marked
REVISIT. "Every statement about a run" excludes Lemma D, Lemma C, C2(i) and Proposition X, which are statements
about the data and the posterior and use no Theorem 4 row.

| ID | Exact statement (ledger, verbatim) | Ledger status | Used in |
|---|---|---|---|
| L-01 | **A1 (Gaussian linear model).** The pairs $(x_i,y_i)$ are i.i.d. copies of $(x,y)$, and $y=\alpha^*+x^\top\beta^*+\varepsilon$ with $\varepsilon\sim N(0,\sigma_*^2)$ independent of $x$ and $\sigma_*^2>0$. The quantities $\alpha^*,\beta^*,\sigma_*$ and $P_x$ may depend on $n$. | passed | Lemma D; Lemma C (C.3, C.4); Prop. X; through (IN) |
| L-02 | **A2 (Sparsity).** $s_0\le s$ for a fixed integer $s\ge0$. $s_0$ may vary with $n$ inside $\{0,\dots,s\}$; constants are maxima over this range. | passed | Lemma D (window size); Lemma C (counts); through (IN) |
| L-03 | **A3 (Dimension).** $2\le p\le n^A$ for a fixed $A\ge1$. | passed | Lemma D; Lemma C (C.4(d), C.9); through (IN) |
| L-04 | **A4 (Sub-Gaussian predictors).** Every predictor has positive finite variance. There is a fixed $L\ge1$ such that, for every fixed $c>0$, there is $n_c$ with $E\exp(t\,w^\top\zeta)\le\exp\{L^2t^2\operatorname{Var}(w^\top\zeta)/2\}$ for all $n\ge n_c$, every $t\in\mathbb R$ and every $w\in\mathbb R^p$ supported on a set of at most $c\log n$ predictors. | passed | Lemma D; through (IN) |
| L-05 | **A5 (No near-exact collinearity).** There is a fixed $c_\psi>0$ such that, for every fixed $c>0$, there is $n_c$ with $n\,\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge c_\psi$ for all $n\ge n_c$ and every nonempty set $T$ of at most $c\log n$ predictors. | passed | only through (IN) |
| L-06 | **A6 (Bounded signal-to-noise ratio).** There is a fixed $\bar\kappa>0$ with $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\,\sigma_*^2$. | passed | Lemma C (C.4(b), C.5); through (IN) |
| L-07 | **A7′ (Identifiability and signal), replaces A7.** Put $j_0:=\lceil(2A+1)s_0\rceil+1$. **(a) Small-set floor (anchored at the true model).** $\lambda_{\min}\{\operatorname{Corr}(x_{S_0\cup J})\}\ge\varphi^2$ for every set $J$ of at most $j_0$ predictors outside $S_0$, for a fixed $\varphi\in(0,1]$ (used with $s_0\ge1$, so $S_0\cup J\neq\emptyset$). Sets are subsets of $\{1,\dots,p\}$, so their size is automatically at most $\min\{p,s_0+j_0\}$. **(b) Beta-min.** $\varphi\,b_{\min}\ge C_\beta\sqrt{\log(p\sqrt n)/n}$ for a fixed constant $C_\beta$. The assumption only names $C_\beta$; the quantifier "$C_\beta>C_{\rm sel}(s,A)$" sits in the theorem (Fable memo 1.5). With $\varphi$ inside, $C_{\rm sel}$ depends only on $(s,A)$. The condition may hold only from some index on; $n_\beta$ is the least integer such that (b) holds at every $n\ge n_\beta$ ($n_\beta=1$ if it holds at every $n$; §0, Thm S note 5). | passed | (a): Lemma D, Lemma C on the window u; (b): Lemma C (A1); both through (IN) |
| L-11 | **(I1) Exact arithmetic.** Scores, tables, $\bar Z_0$, weights, probabilities, cumulative sums and comparisons are exact. | passed | every statement about a run (marks, kernels, scores, order); row N5-f; check (H) |
| L-12 | **(I2) Ideal random numbers.** Each island reads an iid $U[0,1)$ stream. The streams are independent of the calibration. "Independent islands" means that the $R$ streams are independent; it is assumed only where stated. | passed | T(1)-(3) (not its independence clause); Lemma M |
| L-13 | **(I3) Exact block sampling.** Every start draw and every independence proposal is one call of the backward sampler of Lemma 0, with fresh variates of its island's stream. Under (I1) and (I2) each call returns a model with law $\pi_0$, and successive calls within one island are independent. | passed | T(1)-(3) (independence step reversible; start draws in (FK)) |
| L-14 | **(I4) Frozen calibration.** The grid, $N$, $L$ (and the blocks, tables and graph, which depend on the data only) are fixed before the final streams are read and are independent of them. | passed | Lemma M; all conditional statements |
| L-15 | **(I5) Uninterrupted final experiment.** The ideal run is continued through all bridge stages, terminal rounds and searches; no operation is skipped. | passed | every statement about a run |
| L-17 | The data are fixed and valid (finite, $n\ge3$, a non-constant response and at least one non-constant predictor; $p$ counts the retained predictors). | passed | every statement about a run |
| L-22 | **(S1) Multinomial resampling at every stage.** At every stage $t=1,\dots,T$, including the last, the evidence factor $N^{-1}\sum_lG_t(X_{t-1}^l)$ is computed first; then the $N$ ancestors are drawn independently with replacement, each equal to $k$ with probability $G_t(X_{t-1}^k)/\sum_lG_t(X_{t-1}^l)$. There is no resampling after stage $T$. | passed | T(1), T(2), both claims of T(3) |
| L-23 | **(S2) Independent moves.** Given the ancestors and the previous population, each slot is moved with fresh variates of its island's stream, by a kernel that depends only on that slot's own state and on the frozen settings. | passed | T(3) (single-path law); (FK) |
| L-24 | **(S3) The moves.** Let $\gamma_\varphi=\gamma_0e^{\varphi d}$ on $\Omega$ and $\gamma_\varphi=0$ outside. A round at temperature $\varphi$ applies the following $p+B+2$ steps, each once, in an order drawn uniformly among all orders without looking at the state. (i) Gibbs $j$, for each $j\in[p]$: move to $S\cup\{j\}$ with probability $o_j(S,\varphi)=\gamma_\varphi(S\cup\{j\})/\{\gamma_\varphi(S\cup\{j\})+\gamma_\varphi(S\setminus\{j\})\}$ and to $S\setminus\{j\}$ otherwise. (ii) Uniform swap: if $\lvert S\rvert\in\{0,p\}$ stay; otherwise draw $j$ uniformly in $S$ and $l$ uniformly outside $S$, propose $S'=S\setminus\{j\}\cup\{l\}$ and accept with probability $1\wedge\gamma_\varphi(S')/\gamma_\varphi(S)$. (iii) Neighbour swap, $B$ times, on a symmetric graph with neighbourhoods $N(\cdot)$: if $S=\emptyset$ stay; otherwise draw $j$ uniformly in $S$; if $N(j)\setminus S=\emptyset$ stay; otherwise draw $l$ uniformly in $N(j)\setminus S$, propose $S'=S\setminus\{j\}\cup\{l\}$ and accept with probability $1\wedge\dfrac{\gamma_\varphi(S')}{\gamma_\varphi(S)}\cdot\dfrac{\lvert N(j)\setminus S\rvert}{\lvert N(l)\setminus S'\rvert}$. (iv) Independence proposal: draw $S'$ from $\pi_0$ (I3) and accept with probability $1\wedge e^{\varphi[d(S')-d(S)]}$. | passed | T(1)-(3) (reversibility; Lemma 4.1) |
| L-25 | **(S4) Recording before the draw.** In each of the four measured rounds, the Gibbs step of predictor $j$ records the conditional inclusion probability $o_j(\cdot,1)$ at the state it enters, before its draw. $\widehat{\mathrm{PIP}}_{r,j}$ is the mean of the $4N$ recordings of island $r$. | passed | T(1), T(3); (AG-P) |
| L-26 | **(S5) Scoring.** Every start draw and every independence proposal enters the scored set, also when the proposal is rejected or its score is reused. Every scored model lies in $\Omega$; the scored set may contain other models (block-table models, models inherited from the calibration, move candidates, search models). $\widehat{\mathrm{HPM}}$ is the $\succ$-largest scored model. | passed | T(4); C1; C2(ii); Corollary S |
| L-27 | **(S6) Time guard.** The guarded final call differs from the uninterrupted run only in that it may stop at a checkpoint. Checkpoints come after each bridge stage of each island and after each search. A checkpoint reads the clock and decides only whether to stop: it reads no variate and changes no particle, weight, evidence factor, recording or scored model. Under (I1), a call that returns with completed status was stopped at no checkpoint and has executed every operation of the uninterrupted run, with the same variates. | passed | Corollary G only |
| L-34 | **N5-a (Top store and list outputs).** The store $\mathcal T$ holds the $\min\{\|\mathcal S\|,40p+1\}$ $\succ$-largest models of the scored set $\mathcal S$; in particular $\widehat{\mathrm{HPM}}\in\mathcal T$. The list outputs are the exact renormalisation of $\gamma=\varpi m$ on $\mathcal T$: $\mathrm{PIP}^{\rm list}_j=\sum_{S\in\mathcal T,S\ni j}\gamma(S)/\sum_{S\in\mathcal T}\gamma(S)$, $\mathrm{MPM}^{\rm list}=\{j:\mathrm{PIP}^{\rm list}_j>1/2\}$, $Z^{\rm list}=\sum_{S\in\mathcal T}\gamma(S)$. | passed | T(5); Corollary S |
| L-35 | **N5-b (Block tables scored).** Every block submodel $U\subseteq C_b$ with $\|U\|\le K$ belongs to the scored set of the final run. | passed | Corollary S, case SP-0 only |
| L-36 | **N5-c (Occupied models scored).** Every model occupied by a particle of a final island at any time, and every feasible candidate actually formed by a final move, accepted or not, belongs to the scored set. (An infeasible Gibbs addition and a neighbour step with no candidate form no candidate.) | passed | Corollary V only |
| L-37 | **N5-d1 (Check (H) and subset closure; definition of the augmented method).** After the final run the augmented method applies check (H), with the fixed cap $u$, to exactly these candidates, fixed before any score of check (H) is made: the best scored model at that time; the returned model of the final local search; the returned model of LS0, when LS0 is run. A candidate $\hat S$ passes when $\|\hat S\|\le u$ and $\gamma(\hat S\cup\{j\})\le\gamma(\hat S)$ for every $j\notin\hat S$ with $\hat S\cup\{j\}\in\Omega$. Every subset of every passing candidate joins the scored set. Check (H) is a deterministic function of the data and of the run's outputs at the time it runs; it reads no variate and changes no particle, weight, evidence factor or recording. $\widehat{\mathrm{HPM}}$, the store $\mathcal T$ and the list outputs are those of the enlarged scored set. | passed as a definition; conformance at tag method-v3.1.1-listpip: No, not implemented; kept by owner decision D-1(a), 2026-12-06 (check (H) and closure as post-processing, cap u = 16; implementation checked at release gate RG-5) | C2(ii) |
| L-39 | **N5-e (Move count).** $B_n=\min(\lfloor\sqrt n\rfloor,\lfloor\sqrt p\rfloor,16)\le16$. | passed | large-sample readings of T(1), T(3); Corollary V |
| L-40 | **N5-f (Certified endpoints are add-stationary).** A local search of the final run (the final local search; LS0, when it is run) that terminates with `no_improvement` at a model $C$ has scored every $C\cup\{j\}$, $j\notin C$, when $\|C\|<K$, and none of them has $\gamma(C\cup\{j\})>\gamma(C)$. So (H2) holds at $C$. | passed | C2(i') |
| L-41 | **A7′$^u$(a) (Small-set floor on the certificate window).** A7′(a) with $j_0$ replaced by $\max\{j_0,u\}$, for the fixed cap $u$ of check (H). | passed | Lemma C and C2(i), (i') on the window u; C2(ii) with Theorem 2(b) |

---

## 4. Proof

### 4.0 Conventions

**Fixed data and calibration.** §4.1–§4.3 work at fixed valid data (L-17) and a fixed frozen calibration (L-14), in
the uninterrupted run (L-15), under exact arithmetic (L-11) and ideal streams (L-12). There $\mathbb E$, $\mathbb P$
are over the final streams, and one island $r$ is fixed unless stated. The objects are those of `THM4.md` §1.1, §1.3
and Definition 1: the records $\rho_t^i$, the terminal record $X_T^i=(\rho_T^i,\dots,\rho_{T+L+4}^i)\in\mathfrak P$, the
kernels $\mathbf R_\varphi$, $K_\varphi$, $\mathbf K_T$, and $\eta_t=N^{-1}\sum_i\delta_{X_t^i}$.
For a terminal record, **round 0** is $\rho_T$ (the last bridge round, at temperature one), rounds $1,\dots,L$ are
burn-in, rounds $L+1,\dots,L+4$ are measured. Its *entry state* is the end state of round 0.

**Readings of the signed statement (phase 2, round-1 ruling).** (R-B) The partition, the graph and the calibration stage are Borel functions of the data and of the calibration streams (the partition and graph use only the data). (R-C) Rows L-11 to L-27 are stated at fixed valid data (L-17) and read at each valid data set. The calibration outcome $c$ takes values in $\mathfrak C\cup\{\partial\}$, with $\partial$ denoting failure to deliver a calibration. Given the data and that outcome, each island's final stream is an iid $U[0,1)$ sequence (L-12, L-14). The joint law of the $R$ streams is left free and may depend on the data.

**Lemma M (one island).** Write $X=(d,c)$ for the data and calibration outcome, $\lambda$ for the law of an iid $U[0,1)$ sequence, and $U^r$ for island $r$'s final stream. For a measurable $g(d,c,y)$ that is nonnegative or satisfies $|g(d,c,y)|\le k(d)$ with $k$ measurable and finite on valid data, put
$$\bar g(d,c)=\int g(d,c,y)\,\lambda(dy).$$
Then $\bar g$ is measurable and $\mathbb E_0[g(X,U^r)]=\bar g(X)$ almost surely on valid data. Run quantities may be extended by zero where a run is undefined.
(a) A pointwise bound $\bar g(d,c)\le h(d,c)$ for every valid $d$ and delivered $c$ gives $\mathbb E_0g\le h$ on $J_n$, hence $E^*[\mathbf1_{J_n}g]\le E^*[\mathbf1_{J_n}h]$ for nonnegative integrands (and for signed expectations when defined).
(b) For several islands, bound the quantity pointwise by a sum of single-island terms and apply conditional linearity and monotonicity. No common coupling across data sets is required.

*Proof.* Work on valid data, or equivalently restrict its law to that measurable set. By (R-C), for measurable sets $A$ of one stream, $B$ of calibration outcomes and $C$ of data,
$$P^*(U^r\in A,\ c\in B,\ d\in C)
 =E^*[\mathbf1_{\{c\in B,d\in C\}}P^*(U^r\in A\mid d,c)]
 =\lambda(A)P^*(c\in B,\ d\in C).$$
Rectangles $C\times B$ generate the pair's sigma-field, so $U^r$ is independent of $X$ under this law. For bounded measurable $g$, Theorem 4, Lemma 1(b), with this pair $X$ and $Y=U^r$, gives measurability of $\bar g$ and the stated conditional mean. For $g\ge0$, apply the bounded result to $g\wedge m$ and let $m\uparrow\infty$. Monotone convergence for the $\lambda$-integrals and for the conditional means yields the identity, allowing $+\infty$. For data-bounded signed $g$, apply the result separately to $g^+$ and $g^-$: both conditional means are finite at valid $d$. Equivalently, localise on $\{k(d)\le m\}$ and exhaust the valid data by these sets. This defines the signed conditional mean even if $k$ has no global first moment. Every use below can take nonnegative integrands.

Validity and the sampler-branch decision are functions of $d$, and delivery is $\{c\ne\partial\}$. Thus $\mathbf1_{J_n}$ is measurable with respect to $X$. Multiplying the conditional bound by this indicator and integrating proves (a), with the same localisation available for signed integrands. For (b), if $0\le H\le\sum_r h_r(X,U^r)$, then $\mathbb E_0 H\le\sum_r\bar h_r(X)$ for nonnegative $h_r$. Coefficients fixed by $X$, such as $1/R$ and $1/N$, can be included in the summands. This argument uses only the stated marginal of each stream. $\square$

*Joint measurability used here.* By (R-B), split the valid data and delivered calibrations into countably many Borel pieces with fixed retained column set, partition, graph, integer settings $(T,N,L)$ and move count $B$ (and fixed dimensions). On each piece the grid $\xi$ and valid raw entries $d$ can vary. Standardisation divides by positive sample deviations. Ridge determinants and inverses have positive denominators; the scores, their finite block sums and their normalisations are continuous in the data there. For each discrete draw history and kind, the feasible labels are fixed. The probabilities for resampling, a Gibbs draw, a swap, a backward-sampler draw on a feasible history, and an acceptance or an order draw are built from these scores by finite sums, products, positive-denominator ratios, exponentiation and minimum with one, or are constant. Consequently each cumulative threshold $C_y(x,d,\xi)$ is continuous in $(d,\xi)$ on that piece for fixed input $x$.

Use the finite padded draw bound $\bar\kappa$ of Theorem 4, (M2)(C4), on each such piece. Induct as in its Lemma 12, now in $(d,\xi,U^r_1,\ldots,U^r_{\bar\kappa})$. Where the previous discrete outcomes and consumed count $k$ are fixed, a draw reads no coordinate and has a fixed outcome, or selects $y$ on the Borel set $\{C_{y-1}(x,d,\xi)\le U^r_{k+1}<C_y(x,d,\xi)\}$. The updated history and count are therefore Borel. Finite induction, then countable union of the pieces, proves joint measurability of the particle records and of scores, marks, weights and visit indicators computed from them. Ties in comparisons are Borel as well.

*Where Lemma M is used.* The target is fixed by $X$ throughout.

- T(1) uses $W_r\bar e_r$ and $(1-W_r)^+$. Pointwise $\mathbf1_{\{D_r>\theta,W_r\ge a\}}\le W_r\bar e_r/(a\theta)$ and $\mathbf1_{\{D>\theta,\min_rW_r\ge a\}}\le(aR\theta)^{-1}\sum_r W_r\bar e_r$. Apply (a) separately to each summand and (b) to the pooled bound.
- T(2) uses $(1-W_r)^+$ and $|W_r-1|$. T(3) uses $V_ie_i$, $V_i$ particle by particle in each island, and $W_rb_r$. Summing these conditional means gives the bounds for $U$ and $b$.
- Corollary V uses $b_r$, $W_rb_r$ and $(W_r-1)^2$ for its sufficient conditions. Theorem 4 part 1 gives $0<W_r\le M_n(d)<\infty$ on valid data. Thus all the named integrands are nonnegative and finite at fixed data even if their uniform bound depends on $d$.
- $\mathcal S$ can contain models inherited from the calibration. No application of Lemma M treats $\mathcal S$, $\mathcal T$, $\hat H$ or any check as a function of $(X,U^r)$. T(4)–(5), C1, C2, the scoring implication in V, Corollary S and guarded delivery use pointwise inclusions of events, as in Theorem 4 §3.12, “The event of part 4.”

**Target.** At fixed valid data and delivered calibration, $z\in\Omega$ in Theorem T is fixed before the final streams. In a large-sample application $z_n$ is a measurable target specified by the data and calibration, including a deterministic truth. If $z\notin\Omega$, put $\pi(z)=0$, $\delta_z=1$, $\rho_z=\infty$, $e\equiv1$, $b\equiv1$ (also $b_r=1$), $U\equiv0$. The capped bounds of parts 1 and 3 then hold trivially ($D,D_r\le1$, $\mathbb E_0W_r=1$), and the antecedents of parts 4 and 5 are empty. The event $\{z_n\notin\Omega\}$ lies in $\{\Pi(z_n\mid D_n)\le1/2\}$, of vanishing probability under concentration. Apply part 2 on feasibility and charge its complement to this exceptional event; no start odds need be evaluated outside $\Omega$. The $2C_Er_n$ scored-truth bounds already require $S_0\in\mathcal S$, and the converse at a tested truth similarly requires $S_0\in\mathcal C_H\subseteq\Omega$.

### 4.1 Inputs from Theorem 4 and three elementary lemmas

**(In-1) Reversibility** (`THM4.md` Lemma 3; rows L-13, L-24). Each elementary step at temperature $\varphi$ is a
Markov kernel on $\Omega$, reversible for $q_\varphi$. At $\varphi=1$: reversible for $\pi$, hence $\pi$-invariant.

**(In-2) Stationary rounds** (`THM4.md` Lemma 4(a)). Under $\bar\pi=\pi\mathbf K_T$ (rounds started from $x_0\sim\pi$),
the state entering every step of every round has law $\pi$; in particular every round starts from law $\pi$.

**(In-3) Structure** (`THM4.md` Lemma 2 (P2), Lemma 1(c); rows L-22, L-23). Given $\mathcal F_{T-1}$, the terminal
records $X_T^1,\dots,X_T^N$ are iid with law $\Phi_T=\sum_kw_k\mathbf K_T(X_{T-1}^k,\cdot)$. Under $\mathbf K_T(x,\cdot)$
the $L+5$ rounds are successive rounds at temperature one: the joint law of their orders and paths is the product of
the uniform law of each order and of the kernels of the steps in that order (definition of $\mathbf R_1$, §1.3 of
`THM4.md`). So the orders are iid uniform, and given all the orders the path is a Markov chain whose transition at
each elementary time is the kernel of the step scheduled there.

**(In-4) The weighted identity (FK)** (`THM4.md` Lemma 5 and Lemma 6(a),(c); rows L-12, L-13, L-22, L-23, L-24). With
$z_t=\prod_{s\le t}\eta_{s-1}(\bar G_s)$, $\zeta_t$ and $\mu_t$ as there, Lemma 6(a),(c) give
$\mathbb E[z_s\eta_s(g)]=\Gamma_s(g)$ for every horizon $s\le T$ and every $g:E_s\to\mathbb R$, and Lemma 5 gives
$\Gamma_s(g)=\zeta_s\mu_s(g)$. Put $W_{(t)}:=z_t/\zeta_t$. Then
$$\mathbb E\big[W_{(t)}\,\eta_t(g)\big]=\mu_t(g)\qquad(0\le t\le T),\tag{FK}$$
with $\mu_t=q_{\xi_t}$ on $\Omega$ for $t<T$ and $\mu_T=\bar\pi$ on $\mathfrak P$. By (3.2) of `THM4.md`,
$W_{(T)}=z_T/c=W_r$; and $W_{(0)}=1$. Also $\mathbb EW_r=1$ and $W_r>0$ (`THM4.md` part 1).

**Lemma 4.1 (stay; marks).** Let $z\in\Omega$.
(a) For every fixed order, a round at temperature one started at $z$ has all its states equal to $z$ with
probability at least $1-(B+3)\rho_z$.
(b) $|o_j(z,1)-\mathbf 1\{j\in z\}|\le\delta_z$ for every $j$.
*Proof.* (a) Let $P_1,\dots,P_{m_*}$ be the kernels in the given order. The path leaves $z$ at some step only if
some step $k$ moves from $z$; so the probability is at most $\sum_kP_k(z,\Omega\setminus\{z\})$, a sum over the
$p+B+2$ labels. *Gibbs $j$.* From $z$ it can only move to $z\triangle\{j\}$, with probability
$\pi(z\triangle\{j\})/\{\pi(z)+\pi(z\triangle\{j\})\}\le\pi(z\triangle\{j\})/\pi(z)$ (for $j\in z$ this is $1-o_j(z,1)$, for
$j\notin z$ it is $o_j(z,1)$, and it is zero when $z\cup\{j\}\notin\Omega$; S3(i) with $\gamma_1\propto\pi$). The models
$z\triangle\{j\}$, $j\le p$, are distinct and differ from $z$, so the sum over $j$ is at most
$\{1-\pi(z)\}/\pi(z)=\rho_z$. *Each other label $P$* (uniform swap, a neighbour swap, independence): by (In-1),
$\pi(z)P(z,y)=\pi(y)P(y,z)\le\pi(y)$, so $P(z,\Omega\setminus\{z\})\le\rho_z$. There are $B+2$ such labels.
(b) The left side is $x/\{\pi(z)+x\}$ with $x=\pi(z\triangle\{j\})\le1-\pi(z)$ (or zero); it is increasing in $x$, so at
most $\{1-\pi(z)\}/1=\delta_z$. $\square$

**Lemma 4.2 (domination).** If $\nu$ is a measure on $\Omega$ with $\nu\le c\,\pi$ pointwise and $P$ is a $\pi$-invariant
kernel, then $\nu P\le c\,\pi$. In particular $\operatorname{Dirac}(z)P_1\cdots P_k\le\pi/\pi(z)$ for $\pi$-invariant $P_1,\dots,P_k$.
*Proof.* $\nu P(y)=\sum_x\nu(x)P(x,y)\le c\sum_x\pi(x)P(x,y)=c\,\pi(y)$; and $\operatorname{Dirac}(z)\le\pi/\pi(z)$. $\square$

**Lemma 4.3 (one measured round).** For a round at temperature one with path $x_0,\dots,x_{m_*}$ and order $\sigma$ let
$m:=\max_j|o_j(y_j,1)-\mathbf 1\{j\in z\}|\in[0,1]$, $y_j$ the state entering Gibbs $j$. Let $G_\sigma(x)$ be the mean
of $m$ for the round started at $x$ with order $\sigma$. Then $G_\sigma\le1$, and $G_\sigma(z)\le(B+3)\rho_z+\delta_z$.
*Proof.* If the path stays at $z$, every $y_j=z$ and $m\le\delta_z$ by Lemma 4.1(b); otherwise $m\le1$; Lemma
4.1(a). $\square$

### 4.2 Theorem T

Recall $e=\tfrac14\sum_{u=1}^4m_u$ on $\mathfrak P$, with $m_u$ the quantity $m$ of measured round $u$; $e_i=e(X_T^i)$.

**Step 0 (deterministic inequalities).** $\widehat{\mathrm{PIP}}_{r,j}-\mathbf 1\{j\in z\}=N^{-1}\sum_i\tfrac14\sum_u\{o_j(y^i_{u,j},1)-\mathbf 1\{j\in z\}\}$
(L-25), so $D_r\le N^{-1}\sum_ie_i=\bar e_r\in[0,1]$. The pooled estimate is the equal average over islands, so
$D\le R^{-1}\sum_rD_r\le(RN)^{-1}\sum_{r,i}e_i$.

**Part 1.** Under $\bar\pi$, measured round $u$ starts from a state $x_0$ of law $\pi$ (In-2), and given $x_0$ it is a
round from $x_0$ with a fresh uniform order (In-3). By Lemma 4.3,
$$\bar\pi(m_u)\le\pi(\Omega\setminus\{z\})+\pi(z)\{(B+3)\rho_z+\delta_z\}=\delta_z+(B+3)\delta_z+\pi(z)\delta_z\le(B+5)\delta_z .$$
So $\bar\pi(e)\le(B+5)\delta_z$. (FK) at $t=T$ with $g=e$: $\mathbb E[W_r\bar e_r]=\bar\pi(e)\le(B+5)\delta_z$.
Since $0\le\bar e_r\le1$ and $W_r>0$: $\bar e_r=W_r\bar e_r+(1-W_r)\bar e_r\le W_r\bar e_r+(1-W_r)^+$. With Step 0,
$\mathbb ED_r\le(B+5)\delta_z+\mathbb E(1-W_r)^+$, and averaging over $r$ gives the bound on $\mathbb ED$.
On $\{D_r>\theta,W_r\ge a\}$: $W_r\bar e_r>a\theta$; Markov's inequality gives the tail bound.
*Pooled form (used in the large-sample reading).* On $\{\min_rW_r\ge a\}$:
$D\le R^{-1}\sum_r\bar e_r\le(aR)^{-1}\sum_rW_r\bar e_r$, of mean at most $(B+5)\delta_z/a$; so
$\mathbb P(D>\theta,\min_rW_r\ge a)\le(B+5)\delta_z/(a\theta)$, for every $R$ and any dependence between islands. $\square$

**Part 2.** Write $q_t=q_{\xi_t}$, $a_t:=q_t(z)>0$, $u_t(x):=q_t(x)/a_t=\{\gamma_0(x)/\gamma_0(z)\}e^{\xi_t[d(x)-d(z)]}$, and
$\mathsf D_t:=W_{(t)}/a_t$, $0\le t\le T$.
*Recursion.* $z_{t+1}=z_t\eta_t(\bar G_{t+1})$ and, by Lemma 5 of `THM4.md`,
$\zeta_{t+1}/\zeta_t=e^{-\Delta_{t+1}b}\bar Z_{\xi_{t+1}}/\bar Z_{\xi_t}=q_t(\bar G_{t+1})$. Also
$a_{t+1}=a_t\bar G_{t+1}(z)/q_t(\bar G_{t+1})$. Hence, for $0\le t\le T-1$,
$$\mathsf D_{t+1}=\mathsf D_t\,\eta_t(h_{t+1}),\qquad h_{t+1}(x):=\frac{\bar G_{t+1}(x)}{\bar G_{t+1}(z)}=e^{\Delta_{t+1}[d(x)-d(z)]},\qquad u_th_{t+1}=u_{t+1}.$$
(Here $\eta_t$ is a measure on $\Omega$, since $t\le T-1$.)
*One stage.* $(\mathsf D_t-\mathsf D_{t+1})^+=\mathsf D_t\{\eta_t(1-h_{t+1})\}^+\le\mathsf D_t\,\eta_t\{(1-h_{t+1})^+\}$. By (FK) at stage $t$,
$$\mathbb E(\mathsf D_t-\mathsf D_{t+1})^+\le\frac{q_t\{(1-h_{t+1})^+\}}{a_t}=\sum_{x}u_t(x)\{1-h_{t+1}(x)\}^+=\sum_{x\ne z}\{u_t(x)-u_{t+1}(x)\}^+ .$$
*Telescoping.* For each $x$, $t\mapsto u_t(x)$ is monotone (its exponent $\xi_t[d(x)-d(z)]$ is monotone in $t$). So
$\sum_{t=0}^{T-1}\{u_t(x)-u_{t+1}(x)\}^+=\{u_0(x)-u_T(x)\}^+\le u_0(x)$, and
$\sum_{x\ne z}u_0(x)=\{1-\pi_0(z)\}/\pi_0(z)=o_0(z)$. Hence $\sum_{t<T}\mathbb E(\mathsf D_t-\mathsf D_{t+1})^+\le o_0(z)$.
*Conclusion.* $\mathsf D_0=1/\pi_0(z)=1+o_0(z)$, $\mathsf D_T=W_r/\pi(z)$ and $1/\pi(z)=1+\rho_z$. So
$$\frac1{\pi(z)}-\mathsf D_T=\{\rho_z-o_0(z)\}+\sum_{t<T}(\mathsf D_t-\mathsf D_{t+1})\le\{\rho_z-o_0(z)\}^++\sum_{t<T}(\mathsf D_t-\mathsf D_{t+1})^+ ,$$
and $(1-W_r)^+=\pi(z)\{1/\pi(z)-\mathsf D_T\}^+$. Taking means:
$\mathbb E(1-W_r)^+\le\pi(z)[\{\rho_z-o_0\}^++o_0]=\pi(z)\max\{o_0(z),\rho_z\}$. Finally $\mathbb EW_r=1$ gives
$\mathbb E(W_r-1)^+=\mathbb E(1-W_r)^+$, so $\mathbb E|W_r-1|=2\mathbb E(1-W_r)^+$. $\square$

**Part 3.** *Visit.* For a terminal record let the elementary times of rounds $1,\dots,L+4$ be numbered
$1,\dots,(L+4)m_*$, time 0 being the entry state; $X_t$ is the state at time $t$. The burn-in window is
$\mathcal W=\{0,1,\dots,Lm_*\}$. Let $V:=\mathbf 1\{X_t=z\text{ for some }t\in\mathcal W\}$, a function on $\mathfrak P$,
and $V_i=V(X_T^i)$. Then $b_r=N^{-1}\sum_i(1-V_i)$, and by Step 0
$$D\le\frac1{RN}\sum_{r,i}\{(1-V_i)+V_ie_i\}=b+U,\qquad U:=\frac1{RN}\sum_{r,i}V_ie_i\in[0,1].$$
*Claim.* For every $x\in\Omega$, with $v:=\min\{1,(B+5)\rho_z\}$:
$\ \mathbf K_T(x,Ve)\le v\cdot\mathbf K_T(x,V)$.
*Proof of the claim.* Work under $\mathbf K_T(x,\cdot)$ and condition on all the orders $\omega$ of the $L+5$ rounds
(In-3): the path $(X_t)$ is then a Markov chain with $\pi$-invariant transitions (In-1). Let
$\tau:=\min\{t\in\mathcal W:X_t=z\}$ ($\infty$ if there is none); $\{\tau=s\}$ is determined by $X_0,\dots,X_s$, and
$X_s=z$ on it. Fix a measured round $u$; it starts at time $t_u=(L+u-1)m_*\ge Lm_*\ge s$ for every $s\in\mathcal W$,
with order $\sigma_u$ (part of $\omega$). By the Markov property at the fixed time $s$,
$$\mathbb E[\mathbf 1\{\tau=s\}\,m_u\mid\omega]=\mathbb P(\tau=s\mid\omega)\sum_y\big(\operatorname{Dirac}(z)P_{s+1}\cdots P_{t_u}\big)(y)\,G_{\sigma_u}(y)\le\mathbb P(\tau=s\mid\omega)\,\frac{\pi(G_{\sigma_u})}{\pi(z)},$$
by Lemma 4.2 ($P_{s+1},\dots,P_{t_u}$ are the scheduled kernels; the product is empty if $t_u=s$). By Lemma 4.3,
$\pi(G_{\sigma_u})\le\{1-\pi(z)\}+\pi(z)\{(B+3)\rho_z+\delta_z\}$, so
$\pi(G_{\sigma_u})/\pi(z)\le\rho_z+(B+3)\rho_z+\delta_z\le(B+5)\rho_z$. Also $m_u\le1$. Summing over $s\in\mathcal W$:
$\mathbb E[Vm_u\mid\omega]\le v\,\mathbb P(V=1\mid\omega)$. Average over $u$ and then over $\omega$. $\square$
*Bound on $U$.* By (In-3), $\mathbb E[V_ie_i\mid\mathcal F_{T-1}]=\Phi_T(Ve)\le v\,\Phi_T(V)=v\,\mathbb E[V_i\mid\mathcal F_{T-1}]$,
by the claim and linearity in the mixture. Taking means and averaging over the $RN$ particles (linearity only; no
independence between particles or islands): $\mathbb EU\le v\,\mathbb E[(RN)^{-1}\sum V_i]=v(1-\mathbb Eb)$.
This is where "no resampling after stage $T$" (L-22) and the independent moves (L-23) enter: they give (In-3).
*Second claim.* $1-V$ is a function on $\mathfrak P$ and $\eta_T(1-V)=b_r$. By (FK),
$\mathbb E[W_rb_r]=\bar\pi(1-V)\le\bar\pi(X_0\ne z)=1-\pi(z)$, because under $\bar\pi$ the entry state has law $\pi$
(In-2) and a path with $V=0$ has $X_0\ne z$. $\square$

**Part 4.** Let $\pi(z)>1/2$. Every $S\ne z$ has $\pi(S)\le1-\pi(z)<1/2<\pi(z)$, so $z$ is the unique maximiser of
$\pi$ and therefore the $\succ$-largest element of $\Omega$: $\mathrm{HPM}=z$. For $j\in z$,
$\mathrm{PIP}_j\ge\pi(z)>1/2$; for $j\notin z$, $\mathrm{PIP}_j\le1-\pi(z)<1/2$: $\mathrm{MPM}=z$. By L-26,
$\widehat{\mathrm{HPM}}$ is the $\succ$-largest element of $\mathcal S\subseteq\Omega$: it is $z$ if $z\in\mathcal S$, and it is
not $z$ otherwise. $\square$

**Part 5.** Let $z\in\mathcal T$, and $A_j:=\{S:j\in S\}$. For any set $A$ of models,
$\pi(A\mid\mathcal T)-\pi(A)\le\pi(A\cap\mathcal T)\{1/\pi(\mathcal T)-1\}\le1-\pi(\mathcal T)$ and
$\pi(A)-\pi(A\mid\mathcal T)\le\pi(A)-\pi(A\cap\mathcal T)\le1-\pi(\mathcal T)$. With $A=A_j$ and
$\pi(\mathcal T)\ge\pi(z)$ this is the first display (N5-a: the list quantities are $\pi(\cdot\mid\mathcal T)$).
Next $\pi(z\mid\mathcal T)=\pi(z)/\pi(\mathcal T)\ge\pi(z)$; for $j\in z$, $1-\mathrm{PIP}^{\rm list}_j\le1-\pi(z\mid\mathcal T)\le\delta_z$,
and for $j\notin z$, $\mathrm{PIP}^{\rm list}_j\le1-\pi(z\mid\mathcal T)\le\delta_z$. $Z^{\rm list}/Z=\pi(\mathcal T)\in[\pi(z),1]$.
If $\pi(z)>1/2$ then $\pi(z\mid\mathcal T)>1/2$ and the list inclusion probabilities are on $z$'s side of one half:
$\mathrm{MPM}^{\rm list}=z$. Last claim: if $z\in\mathcal S$ and $\pi(z)>1/2$, $z$ is the $\succ$-largest element of
$\mathcal S$ (part 4), and by N5-a the store holds the $\min\{|\mathcal S|,40p+1\}\ge1$ $\succ$-largest models of
$\mathcal S$; so $z\in\mathcal T$. $\square$

**Large-sample readings.** Let $\Pi(z_n\mid D_n)\to1$ in probability and $B_n\le16$ (N5-e). For T(1)–(3) apply Lemma M(a) to the single-island terms listed in §4.0 and Lemma M(b) to their pointwise pooled bounds. Multiply by $\mathbf1_{J_n}$ before integrating, and use (E7) of §4.9 for capped limits. The scored-set conclusions in (4)–(5) use event inclusions.
- *(4), (5).* On $\{\pi(z_n)>\tfrac12\}$ parts 4 and 5 hold surely. So
  $P^*(z_n\in\mathcal S,\widehat{\mathrm{HPM}}\ne z_n)\le P^*(\Pi(z_n\mid D_n)\le\tfrac12)\to0$; on $\{z_n\in\mathcal T\}$ the list
  bounds are part 5. For $z_n=S_0$, (IN) gives $P^*(\Pi(S_0\mid D_n)\le\tfrac12)\le2E^*\delta_{S_0}\le2C_Er_n$ (Markov).
- *(1).* $P^*(D_r>\theta,W_r\ge a)\le E^*[\mathbf 1_{J_n}\min\{1,21\,\delta_{z_n}/(a\theta)\}]\to0$ by (E7);
  the same with the pooled form. With $\theta=\tfrac12$: $\widehat{\mathrm{MPM}}\ne z_n$ forces $D\ge\tfrac12$ (a member
  of $z_n$ with estimate at most one half, or a non-member above it), so
  $P^*(\min_rW_r\ge a,\widehat{\mathrm{MPM}}\ne z_n)\le E^*[\mathbf 1_{J_n}\min\{1,21\,\delta_{z_n}/(a\theta')\}]\to0$ for any
  $\theta'<\tfrac12$.
- *(3).* $v_n=\min\{1,21\rho_{z_n}\}\to0$ in probability. $P^*(D>b+\varepsilon)\le P^*(U>\varepsilon)\le E^*[\mathbf 1_{J_n}\min\{1,v_n/\varepsilon\}]\to0$.
  On $\{b\le\tfrac12-\epsilon\}$, $\widehat{\mathrm{MPM}}\ne z_n$ forces $U\ge D-b\ge\epsilon$: probability
  $\le E^*[\mathbf 1_{J_n}\min\{1,v_n/\epsilon\}]\to0$.
- *(2).* If $o_0(z_n)\to0$ in probability, on $\{z_n\in\Omega\}$ the conditional Markov bound is $\min\{1,\mathbb E_0|W_r-1|/\varepsilon\}$. Its launched mean tends to zero by part 2 and (E7), and the infeasible-target event has vanishing probability. Thus $P^*(|W_r-1|>\varepsilon)\to0$. For $D$, use part 1 and average the single-island shortfall bounds from part 2 before applying Markov and (E7).
- *General $B_n$.* The same proofs with $(B_n+5)\rho_{z_n}=o_P(1)$ in place of $21\rho_{z_n}$. $\square$

### 4.3 Theorem C1 and Corollary G

**C1(a).** On $\{\hat H=z\}$: (AG-M) reads $\widehat{\mathrm{MPM}}=z$, and (AG-P)$_t$ reads $D\le t$. For (EV)$_t$:
$\hat Z/Z=\{\gamma(z)/Z\}\cdot\hat Z/\gamma(z)=\pi(z)\,\hat Z/\gamma(z)\in[\pi(z)(1-t),\pi(z)(1+t)]$; and
$1-\pi(z)(1-t)=\delta_z+\pi(z)t\le\delta_z+t$, $\pi(z)(1+t)-1\le t$. $\square$

**C1(b).** Under the hypotheses of Theorem 2(b), take $z=S_0$. By (a), each of the three events is contained in
$\{S_0\in\mathcal S,\hat H\ne S_0\}$; by T(4) this lies in $\{\Pi(S_0\mid D_n)\le\tfrac12\}$ (data sets without a defined
posterior included, by the convention of (IN)), of probability at most $2C_Er_n$. $\square$

**Corollary G.** By L-27, the guarded call differs from the uninterrupted run only in that it may stop at a
checkpoint, and a call that returns with completed status was stopped at none and has executed every operation of
the uninterrupted run with the same variates. So on $C_n$ every output of the shipped method equals that of the
uninterrupted run. The augmented method adds check (H) and its closure as post-processing: by N5-d1 they are a
deterministic function of the data and of the run's outputs, so on $C_n$ the augmented outputs coincide too. Hence
$C_n\cap E^{\rm g}\subseteq E$ for every event $E$ defined from the outputs, and $P^*(C_n\cap E^{\rm g})\le P^*(E)$.
Nothing here bounds $P^*(C_n)$. $\square$

### 4.4 Lemma D (design on fixed windows)

**Lemma D.** Assume A1 (i.i.d. rows), A2 ($|S_0|\le s$), A3, A4 for single predictors, and the population floor
$\varphi^2$ on the windows $S_0\cup J$, $|J|\le w$, for a fixed $w$. There is a fixed $C_D$ such that, with
$\epsilon_n:=C_DL^2\sqrt{\log(pn)/n}\to0$ and probability tending to one:
(i) $|\hat s_j^2/\operatorname{Var}(x_j)-1|\le\epsilon_n$ for every $j\le p$; so every column is retained, in particular
every column of $S_0$;
(ii) every entry of the sample correlation matrix is within $\epsilon_n$ of the population one;
(iii) $\lambda_{\min}\{G_T/(n-1)\}\ge\varphi^2-(s+w)\epsilon_n$ for every $T=S_0\cup J$ with $|J|\le w$.
More precisely the event $\mathcal E_n$ of (i)–(iii) has probability at least $1-4/n$ for $n\ge n_D$, with $n_D$
depending on $(A,L)$ and on the onset $n_1$ of A4 at $c=1$.

*Proof.* Let $\zeta_{ij}$ be the population-standardised entries, $\rho_{jk}=\operatorname{Corr}(x_j,x_k)$,
$m_{jk}:=n^{-1}\sum_i\zeta_{ij}\zeta_{ik}$, $\bar\zeta_j:=n^{-1}\sum_i\zeta_{ij}$. Rows are i.i.d. (A1). Let $n\ge\max\{3,n_1\}$.

*Step 1.* A4 with $w=e_j$ (one predictor; allowed since $\log n\ge1$) and $\operatorname{Var}(\zeta_j)=1$:
$E e^{t\zeta_j}\le e^{L^2t^2/2}$ for all real $t$; $\zeta_j$ is centred. By [V-1] (Proposition 2.5.2, (v)$\Rightarrow$(iv),
with its absolute constant) $\|\zeta_j\|_{\psi_2}\le C_0L$, $C_0$ absolute.

*Step 2.* By [V-2] (Lemma 2.7.7), $\|\zeta_j\zeta_k\|_{\psi_1}\le C_0^2L^2$. Centring, proved here: for a variable $X$
with $E e^{|X|/t}\le2$, $E|X|/t\le E(e^{|X|/t}-1)\le1$, so $|EX|\le\|X\|_{\psi_1}$; a constant $c$ has
$\|c\|_{\psi_1}=|c|/\ln2$; and $\|\cdot\|_{\psi_1}$ satisfies the triangle inequality (for $a>\|X\|_{\psi_1}$,
$b>\|Y\|_{\psi_1}$, convexity of the exponential gives
$E e^{|X+Y|/(a+b)}\le\tfrac a{a+b}E e^{|X|/a}+\tfrac b{a+b}E e^{|Y|/b}\le2$). Hence
$Y_{i}:=\zeta_{ij}\zeta_{ik}-\rho_{jk}$ has $\|Y_i\|_{\psi_1}\le K_1:=(1+1/\ln2)C_0^2L^2$.

*Step 3.* For fixed $(j,k)$ the $Y_i$ are independent, centred, with $\psi_1$-norm at most $K_1$. By [V-3]
(Corollary 2.8.3), $P(|m_{jk}-\rho_{jk}|\ge t)\le2\exp[-c_Bn\min(t^2/K_1^2,t/K_1)]$, $c_B$ absolute. Take
$t_n:=K_1a\sqrt{\log(pn)/n}$ with $a:=\sqrt{3/c_B}$. For $n$ with $a\sqrt{\log(pn)/n}\le1$ (true for $n\ge n_D$, since
$\log p\le A\log n$ by A3) the minimum is $t_n^2/K_1^2$ and the bound is $2(pn)^{-3}$. A union bound over the at most
$p^2$ pairs: $\max_{j,k}|m_{jk}-\rho_{jk}|\le t_n$ off an event of probability at most $2/n$.
Means: by independence and Step 1, $E e^{\lambda n\bar\zeta_j}\le e^{nL^2\lambda^2/2}$, so (Chernoff)
$P(|\bar\zeta_j|\ge x)\le2e^{-nx^2/(2L^2)}$. With $x_n:=2L\sqrt{\log(pn)/n}$ this is $2(pn)^{-2}$; the union over $p$
predictors has probability at most $2/n$.

*Step 4.* On the intersection of the two events: the sample covariance (divisor $n-1$) of $(\zeta_j,\zeta_k)$ is
$c_{jk}=\tfrac n{n-1}(m_{jk}-\bar\zeta_j\bar\zeta_k)$, so
$|c_{jk}-\rho_{jk}|\le\tfrac n{n-1}(t_n+x_n^2)+\tfrac1{n-1}\le2(t_n+x_n^2)+\tfrac2n=:\epsilon'_n$. Since
$\hat s_j^2/\operatorname{Var}(x_j)=c_{jj}$ (sample variances are equivariant under affine maps), $|\hat s_j^2/\operatorname{Var}(x_j)-1|\le\epsilon'_n$.
For $\epsilon'_n\le\tfrac12$ (true for $n\ge n_D$) every $\hat s_j>0$, so every column is retained, and the sample
correlation $\hat r_{jk}=c_{jk}/\sqrt{c_{jj}c_{kk}}$ (also unchanged by the affine maps) satisfies
$$|\hat r_{jk}-\rho_{jk}|\le\frac{|c_{jk}-\rho_{jk}|}{\sqrt{c_{jj}c_{kk}}}+|\rho_{jk}|\Big|\frac1{\sqrt{c_{jj}c_{kk}}}-1\Big|\le\frac{\epsilon'_n}{1-\epsilon'_n}+\frac{\epsilon'_n}{1-\epsilon'_n}\le4\epsilon'_n .$$
Since $L\ge1$, $x_n^2\le4L^2\sqrt{\log(pn)/n}$ and $2/n\le2L^2\sqrt{\log(pn)/n}$ when $\log(pn)\le n$. Hence
$$4\epsilon'_n\le C_DL^2\sqrt{\log(pn)/n}=\epsilon_n,\qquad C_D:=4\{2(1+1/\ln2)C_0^2a+8+2\}.$$
This is the $\epsilon_n$ of the statement, which tends to zero by A3. Parts (i)–(iii) hold with this larger value: (i) and (ii) follow from Step 4, and (iii) follows in Step 5.

*Step 5.* With all columns retained, the standardised columns of $T$ are centred with squared norm $n-1$, so
$G_T/(n-1)$ is the sample correlation matrix of $T$. For $T=S_0\cup J$, $|J|\le w$: $|T|\le s+w$ (A2), both matrices
have unit diagonal, and a symmetric matrix of order at most $s+w$ with entries bounded by $\epsilon_n$ has operator
norm at most $(s+w)\epsilon_n$ (its norm is at most its largest absolute row sum). Weyl's inequality for the smallest
eigenvalue of a symmetric perturbation gives (iii) from the population floor. $\square$

### 4.5 Lemma C (improving addition), at $C_{\rm cert}(u)=\sqrt{2u}+\sqrt2$

**Lemma C.** Assume A1, A2 with $1\le s_0\le s$, A3, A4, A6, the floor of A7′(a) on the window $u$, and A7′(b) with a
fixed $C_\beta$ such that $\varphi\,C_\beta>C_{\rm cert}(u)=\sqrt{2u}+\sqrt2$. There are an event $\mathcal G_n$ and a deterministic $n_C\ge\max\{n_D,n_\beta,2(s+u)\}$ such that for every $n\ge n_C$,
$P(\mathcal G_n^c)\le4/n+2/\log^2n+2/\log n$ and, on $\mathcal G_n$, **every**
$S\in\Omega$ with $|S\setminus S_0|\le u$ and $S\not\supseteq S_0$ has a $j\in S_0\setminus S$ with $S\cup\{j\}\in\Omega$ and
$\gamma(S\cup\{j\})>\gamma(S)$. ($u=16$ in the theorem; the proof is for any fixed integer $u\ge1$.)

Notation: $x_j$ the standardised columns ($\|x_j\|^2=n-1$, centred), $y$ the standardised response ($\|y\|^2=n-1$),
$\nu=0.01+n/2$, $b_0=0.01$, $\varepsilon_0=1/(n+1)$, $p$ the number of retained predictors. For $S\in\Omega$,
$j\notin S$ with $S^+:=S\cup\{j\}\in\Omega$, $k=|S|$:
$$B_S:=I-X_S(G_S+\varepsilon_0I)^{-1}X_S^\top,\qquad c_j:=x_j^\top B_Sx_j,\qquad a_j:=x_j^\top\{I-X_S(G_S+I)^{-1}X_S^\top\}x_j$$
($B_\emptyset=I$).

**(C.1) Exact one-addition identity** (any valid data; algebra on the score formula of `THM4.md` §1.3; no row).
$$\log\frac{\gamma(S^+)}{\gamma(S)}=-\underbrace{\Big[\log\frac{2p-1-k}{k+1}+\frac12\log\frac{1+(n+1)c_j}{1+a_j}\Big]}_{\text{price}}+\underbrace{\nu\log\frac{2b_0+Q_S}{2b_0+Q_S-\Delta_j}}_{\text{fit gain}},\qquad\Delta_j:=\frac{(x_j^\top B_Sy)^2}{(1+\frac1n)c_j+\frac1n}.$$
*Proof.* $\gamma=\varpi m$.
*Prior.* $\varpi(S^+)/\varpi(S)=w(k+1)/w(k)=\binom{2p-1}{k}/\binom{2p-1}{k+1}=(k+1)/(2p-1-k)$ ($k+1\le p$).
*Determinants.* $I+G_{S^+}$ has the blocks $I+G_S$, $X_S^\top x_j$ and $1+\|x_j\|^2$; its Schur complement gives
$\det(I+G_{S^+})=\det(I+G_S)(1+a_j)$. $H_{S^+}=I+(n+1)G_{S^+}$ has the blocks $H_S$, $(n+1)X_S^\top x_j$,
$1+(n+1)\|x_j\|^2$, and $(n+1)H_S^{-1}=(G_S+\varepsilon_0I)^{-1}$, so
$\det H_{S^+}=\det H_S\{1+(n+1)\|x_j\|^2-(n+1)^2x_j^\top X_SH_S^{-1}X_S^\top x_j\}=\det H_S\{1+(n+1)c_j\}$.
*Fit.* For $v\in\mathbb R^{|S|}$ let $f_S(v)=\|y-X_Sv\|^2+(\|X_Sv\|^2+\|v\|^2)/n$. Its minimiser solves
$\{(n+1)G_S+I\}v=n\,z_S$, i.e. $v=nH_S^{-1}z_S$, and the minimum is $y^\top y-z_S^\top v=Q_S$. Now $f_S(v)=\|\tilde y-\tilde X_Sv\|^2$
with $\tilde y=(y;0;0)\in\mathbb R^{n+n+p}$ and columns $\tilde x_l=(x_l;\,x_l/\sqrt n;\,e_l/\sqrt n)$, which are linearly
independent. So $Q_S=\|(I-\tilde P_S)\tilde y\|^2$, and adding the column $\tilde x_j$ lowers it by
$\{\tilde x_j^\top(I-\tilde P_S)\tilde y\}^2/\|(I-\tilde P_S)\tilde x_j\|^2$ (the denominator is positive). With
$\tilde X_S^\top\tilde X_S=(1+\tfrac1n)(G_S+\varepsilon_0I)$, $\tilde X_S^\top\tilde y=z_S$, $\tilde X_S^\top\tilde x_j=(1+\tfrac1n)X_S^\top x_j$,
$\tilde x_j^\top\tilde y=x_j^\top y$, $\|\tilde x_j\|^2=(1+\tfrac1n)\|x_j\|^2+\tfrac1n$: the numerator is $(x_j^\top B_Sy)^2$ and
the denominator is $(1+\tfrac1n)c_j+\tfrac1n$. So $Q_{S^+}=Q_S-\Delta_j$. Insert the three ratios in
$m(S^+)/m(S)$. $\square$
*Numerical check* (not part of the proof): against a direct evaluation of the score, 200 random cases
($n\in\{20,50,200\}$, $p\in\{6,12\}$, $k\le4$), largest discrepancy $2\times10^{-12}$.

**(C.2) Price bound** (any valid data). $\log\{(2p-1-k)/(k+1)\}\le\log(2p)$. Since $\varepsilon_0\le1$,
$(G_S+\varepsilon_0I)^{-1}\succeq(G_S+I)^{-1}$, so $0\le c_j\le a_j$ ($c_j\ge\|(I-P_S)x_j\|^2\ge0$), and
$\{1+(n+1)c_j\}/(1+a_j)\le\{1+(n+1)c_j\}/(1+c_j)\le n+1$. Hence
$$\text{price}\le\log(2p)+\tfrac12\log(n+1)=\ell_n+\log2+\tfrac12\log(1+\tfrac1n)\le\ell_n+1 .$$
Here the bound uses the retained $p$. On $\mathcal E_n$ every column is retained, so this is the $p$ of A3 and A7′(b) in all later uses of (C.2).

**(C.3) Noise units** [L-01]. Under A1 the centred response is $\sum_{j\in S_0}\beta^*_jCx^{\rm raw}_j+C\varepsilon$, $C$ the
centring projection. With all columns retained, $Cx^{\rm raw}_j=\hat s_jx_j$ and $Cy^{\rm raw}=\hat s_yy$; the response is
non-constant almost surely (Gaussian noise). Put $\theta_j=\hat s_j\beta^*_j$, $t_j=\theta_j/\sigma_*$,
$\kappa=\hat s_y/\sigma_*$, $\tilde y:=\kappa y=\mu+\eta$ with $\mu:=X_{S_0}t$ and $\eta:=C\varepsilon/\sigma_*$. Then
$t_j^2=b_j^2\,\hat s_j^2/\operatorname{Var}(x_j)$, $\|\tilde y\|^2=\kappa^2(n-1)$, and, with tildes for the quantities computed
from $\tilde y$: $Q_S=\tilde Q_S/\kappa^2$, $\Delta_j=\tilde\Delta_j/\kappa^2$. With $\beta_0:=2b_0\kappa^2$,
$$\text{fit gain}=\nu\log\frac{\beta_0+\tilde Q_S}{\beta_0+\tilde Q_S-\tilde\Delta_j}\ \ge\ \frac n2\cdot\frac{\tilde\Delta_j}{\beta_0+\tilde Q_S}\qquad\big(\log\tfrac1{1-x}\ge x\text{ on }[0,1),\ \nu\ge\tfrac n2\big).$$
Given the design, $\varepsilon/\sigma_*$ is a standard Gaussian vector independent of it (A1). So for every unit vector
$h\perp\mathbf 1$ that is a function of the design, $h^\top\eta=h^\top\varepsilon/\sigma_*\sim N(0,1)$, and $\|\eta\|^2\sim\chi^2_{n-1}$.

**(C.4) The good event $\mathcal G_n$.** It is the intersection of:
- (a) [Lemma D with $w=u$; L-01 to L-04, L-07(a) on the window $u$] the event $\mathcal E_n$. On it
  $\lambda_n:=\min_T\lambda_{\min}\{G_T/(n-1)\}\ge\varphi^2-(s+u)\epsilon_n$ over the windows $T=S_0\cup J$, $|J|\le u$, and
  $t_j^2\ge b_j^2(1-\epsilon_n)$, $t_j^2\le b_j^2(1+\epsilon_n)$.
- (c) [L-01] $\|\eta\|^2\le n+\sqrt n\log n$. The mean of $\chi^2_{n-1}$ is $n-1$ and its variance $2(n-1)$; by
  Chebyshev the complement has probability at most $2/\log^2n$.
- (d) [L-01, L-02, L-03] Let $\mathcal W$ be the set of pairs $(S,j)$ with $S=A\cup J$, $A\subsetneq S_0$, $J\cap S_0=\emptyset$,
  $|J|\le u$, $j\in S_0\setminus A$. Then $|\mathcal W|\le s\,2^s(u+1)p^u$. On $\mathcal E_n$ define
  $h_{S,j}:=(I-P_S)x_j/\|(I-P_S)x_j\|$ when $\|(I-P_S)x_j\|>0$, and $g_S:=(I-P_S)\mu/\|(I-P_S)\mu\|$ when $\|(I-P_S)\mu\|>0$. Omit each vector with zero denominator. The remaining at most $2|\mathcal W|$ vectors are design-measurable centred unit vectors. With
  $\tau_n^2:=2\log(2|\mathcal W|)+2\log\log n$ and $P(|N(0,1)|>\tau)\le2e^{-\tau^2/2}$, a union bound given the design
  shows that all $|h_{S,j}^\top\eta|$, $|g_S^\top\eta|$ are at most $\tau_n$ off an event of probability at most $2/\log n$.
  Since $\log p\le\ell_n-\tfrac12\log n$: $\tau_n^2\le2u\,\ell_n-u\log n+2\log(2s2^s(u+1))+2\log\log n\le2u\,\ell_n$ for
  $n\ge n_C$.
Consequences on $\mathcal G_n$, for $n\ge n_C$:
- (b) [L-06 with L-07(a) at $J=\emptyset$] With $w_j=\beta^*_j\operatorname{sd}(x_j)$:
  $\bar\kappa\sigma_*^2\ge\operatorname{Var}(x^\top\beta^*)=w^\top\operatorname{Corr}(x_{S_0})w\ge\varphi^2\|w\|^2$, so $\sum_{S_0}b_j^2\le\bar\kappa/\varphi^2$.
  Then $\|\mu\|\le\sum_{S_0}|t_j|\,\|x_j\|\le\sqrt{(n-1)(1+\epsilon_n)}\sqrt{s\bar\kappa}/\varphi$, so $\|\mu\|^2\le2s\bar\kappa\,n/\varphi^2$.
- (e) $\|\tilde y\|^2\le2\|\mu\|^2+2\|\eta\|^2\le c_yn$, with $c_y:=4s\bar\kappa/\varphi^2+4$; hence
  $\beta_0=0.02\|\tilde y\|^2/(n-1)\le0.04c_y$.
- (f) $\lambda_n\ge\varphi^2/2$.

On $\mathcal G_n$, $n\ge n_C$, fix $S$ as in the lemma. Then $S=A\cup J$ with $A=S\cap S_0\subsetneq S_0$ and
$|J|\le u$; $M:=S_0\setminus S\ne\emptyset$; $r(S):=\|(I-P_S)\mu\|^2$. All sets below lie in a window
($S\cup S_0=S_0\cup J$), and $|S|+1\le\min(p,s+u)\le K$ for $n\ge2(s+u)$, so every $S\cup\{j\}$, $j\in M$, is in $\Omega$.
Every principal submatrix of $G_{S\cup S_0}$ has smallest eigenvalue at least $(n-1)\lambda_n$ (interlacing).

**(C.5) Denominator.** $\tilde Q_S=\min_v\tilde f_S(v)\le\tilde f_S(\hat v)$ at the least-squares coefficient $\hat v$ of
$\tilde y$ on $X_S$: $\tilde Q_S\le\|(I-P_S)\tilde y\|^2+\{\|P_S\tilde y\|^2+\|\hat v\|^2\}/n$, with
$\|\hat v\|^2\le\|P_S\tilde y\|^2/\lambda_{\min}(G_S)\le\|\tilde y\|^2/\{(n-1)\lambda_n\}$ (for $S=\emptyset$ the bracket is zero).
So the bracket over $n$ is at most $2c_y$, using $(n-1)\lambda_n\ge1$ for $n\ge n_C$ by (f) and $(n-1)\varphi^2/2\ge1$. Next
$\|(I-P_S)\tilde y\|^2=r(S)+2\mu^\top(I-P_S)\eta+\|(I-P_S)\eta\|^2\le r(S)+2\sqrt{r(S)}\,\tau_n+n+\sqrt n\log n$. Hence
$$\beta_0+\tilde Q_S\le n+r(S)+\sqrt n\log n+2\sqrt{r(S)}\,\tau_n+3c_y .\tag{C.5}$$

**(C.6) Numerator.** For $j\in M$: $d_j^2:=\|(I-P_S)x_j\|^2=1/\{(G_{S\cup\{j\}}^{-1})_{jj}\}\ge(n-1)\lambda_n$, by (E2) applied to the singleton $\{j\}$, and
$d_j\le\sqrt{n-1}$. Write $B_S=(I-P_S)+R_S$ with $R_S=X_S\{G_S^{-1}-(G_S+\varepsilon_0I)^{-1}\}X_S^\top\succeq0$; on the left singular vector of $X_S$ corresponding to a positive Gram eigenvalue $g$ it acts as $\varepsilon_0/(g+\varepsilon_0)$, so
$\|R_S\|\le\varepsilon_0/\{(n-1)\lambda_n\}$ ($R_\emptyset=0$). Then, with $\alpha_j:=h_{S,j}^\top\mu$,
$$x_j^\top B_S\tilde y=d_j\{\alpha_j+h_{S,j}^\top\eta\}+x_j^\top R_S\tilde y,\qquad|x_j^\top R_S\tilde y|\le\frac{\sqrt{n-1}\sqrt{c_yn}}{(n+1)(n-1)\lambda_n}\le\frac{\sqrt{c_y}}{\lambda_n\sqrt{n-1}},$$
$$(1+\tfrac1n)c_j+\tfrac1n\le(1+\tfrac1n)\Big(d_j^2+\frac1{(n+1)\lambda_n}\Big)+\frac1n\le d_j^2(1+\epsilon_d),\qquad\epsilon_d:=\frac4{n\lambda_n^2}$$
(using $d_j^2\ge(n-1)\lambda_n$, $\lambda_n\le1$, $n\ge3$). So, with $\varrho_n:=\sqrt{c_y}/\{\lambda_n^{3/2}(n-1)\}$,
$$\tilde\Delta_j\ge\frac{(|\alpha_j|-\tau_n-\varrho_n)_+^2}{1+\epsilon_d}.\tag{C.6}$$
For $n\ge n_C$, (f) bounds these two remainders on $\mathcal G_n$ by deterministic sequences:
$$\epsilon_d\le d_n^*:=\frac{16}{n\varphi^4},\qquad \varrho_n\le q_n^*:=\frac{2^{3/2}\sqrt{c_y}}{\varphi^3(n-1)}.$$

**(C.7) A missing true predictor with a large signal amplitude** [L-07(a) on the window $u$, L-07(b), L-02]. Let
$\tilde G:=X_M^\top(I-P_S)X_M$. Its inverse is a principal block of $G_{S\cup S_0}^{-1}$ (Schur complement), so
$\lambda_{\min}(\tilde G)\ge\lambda_{\min}(G_{S\cup S_0})\ge(n-1)\lambda_n$ by (E2) applied to every unit vector on $M$. Since $(I-P_S)x_l=0$ for $l\in S$:
$(I-P_S)\mu=(I-P_S)X_Mt_M$, $r(S)=t_M^\top\tilde Gt_M$, and $d_j\alpha_j=(\tilde Gt_M)_j$ for $j\in M$. Let
$j^*:=\arg\max_{j\in M}|(\tilde Gt_M)_j|$. Then
$$|\alpha_{j^*}|\ \ge\ \frac{\|\tilde Gt_M\|_2}{\sqrt{|M|}\sqrt{n-1}}\ \ge\ \frac{(n-1)\lambda_n\|t_M\|_2}{\sqrt{|M|}\sqrt{n-1}}\ \ge\ \sqrt{n-1}\,\lambda_n\min_{j\in M}|t_j|\ \ge\ (1-\epsilon_1)\,\varphi\,C_\beta\sqrt{\ell_n},\tag{A1}$$
where the last step uses $\lambda_n\ge\varphi^2-(s+u)\epsilon_n$, $|t_j|\ge b_{\min}\sqrt{1-\epsilon_n}$, and $\varphi\,b_{\min}\ge C_\beta\sqrt{\ell_n/n}$ **for $n\ge n_\beta$ (L-07(b))**. Here
$1-\epsilon_1:=\{1-(s+u)\epsilon_n/\varphi^2\}\sqrt{1-\epsilon_n}\sqrt{(n-1)/n}\to1$.
Also $r(S)=\sum_{j\in M}t_j(\tilde Gt_M)_j\le\|t_M\|_1\,|(\tilde Gt_M)_{j^*}|$, $\|t_M\|_1\le\sqrt s\|t_M\|_2$ and
$r(S)\ge(n-1)\lambda_n\|t_M\|_2^2$, so
$$|\alpha_{j^*}|\ \ge\ \frac{r(S)}{\sqrt s\,\|t_M\|_2\sqrt{n-1}}\ \ge\ \sqrt{\frac{\lambda_n\,r(S)}{s}} .\tag{A2}$$
No bound on $b_{\max}/b_{\min}$ is used. Put $\eta_0:=\varphi\,C_\beta-\sqrt{2u}-\sqrt2>0$, a fixed number.

**(C.8) Case $r(S)\le(\log n)^2$.** By (C.5) and $\tau_n\le\sqrt{2u\ell_n}$: $\beta_0+\tilde Q_S\le n(1+\epsilon_2)$ with
$\epsilon_2:=\{(\log n)^2+\sqrt n\log n+2\log n\sqrt{2u\ell_n}+3c_y\}/n\to0$. By (A1) and (C.6), for $n\ge n_C$,
$|\alpha_{j^*}|-\tau_n-\varrho_n\ge\sqrt{\ell_n}\{\varphi C_\beta(1-\epsilon_1)-\sqrt{2u}-\varrho_n\}\ge\sqrt{\ell_n}(\sqrt2+\tfrac12\eta_0)$ (using $\ell_n\ge1$). So, by (C.3),
$$\text{fit gain}\ \ge\ \frac{(\sqrt2+\tfrac12\eta_0)^2}{2(1+\epsilon_d)(1+\epsilon_2)}\,\ell_n\ \ge\ \frac{1+\eta_0/\sqrt2}{(1+\epsilon_d)(1+\epsilon_2)}\,\ell_n\ \ge\ \Big(1+\frac{\eta_0}{2\sqrt2}\Big)\ell_n$$
for $n\ge n_C$. With (C.2): $\log\{\gamma(S^+)/\gamma(S)\}\ge\{\eta_0/(2\sqrt2)\}\ell_n-1>0$ for $n\ge n_C$, because
$\ell_n\ge\tfrac12\log n\to\infty$.

**(C.9) Case $r(S)>(\log n)^2$.** By (A2) and (f), $\alpha_{j^*}^2\ge\lambda_nr(S)/s\ge\varphi^2(\log n)^2/(2s)$, while
$\tau_n+\varrho_n\le\sqrt{2u(A+\tfrac12)\log n}+1$ (A3: $\ell_n\le(A+\tfrac12)\log n$). So for $n\ge n_C$,
$\tau_n+\varrho_n\le\tfrac12|\alpha_{j^*}|$ and $\tilde\Delta_{j^*}\ge\lambda_nr(S)/\{4s(1+\epsilon_d)\}\ge\varphi^2r(S)/(16s)$.
In (C.5), $2\sqrt{r(S)}\tau_n\le r(S)\cdot2\tau_n/\log n\le r(S)$ and $\sqrt n\log n+3c_y\le n$ for $n\ge n_C$, so
$\beta_0+\tilde Q_S\le2\{n+r(S)\}$. Hence
$$\text{fit gain}\ \ge\ \frac n2\cdot\frac{\varphi^2r(S)}{16s\cdot2\{n+r(S)\}}\ \ge\ \frac{\varphi^2}{128\,s}\min\{n,r(S)\}\ \ge\ \frac{\varphi^2}{128\,s}(\log n)^2,$$
using $nr/(n+r)\ge\tfrac12\min\{n,r\}$ and $(\log n)^2\le n$. The price is at most $\ell_n+1\le(A+\tfrac12)\log n+1$. So
$\log\{\gamma(S^+)/\gamma(S)\}>0$ for $n\ge n_C$.
*Remark (the two constants).* The constant $1/128$ is crude: it comes from $\tau_n+\varrho_n\le\tfrac12|\alpha_{j^*}|$,
$1+\epsilon_d\le2$, $\lambda_n\ge\varphi^2/2$ and the factor 2 in the denominator. Keeping the remainders instead gives
Prover-A's form, fit gain $\ge(1-o(1))\varphi^2(\log n)^2/(4s)$, uniformly on $\mathcal G_n$; it is correct and
asymptotically sharper. The proof needs only a gain of larger order than $\log n$, so either form closes the case.

**(C.10) Conclusion and deterministic index.** $n_C$ is the least index with $n_C\ge\max\{n_D,n_\beta,2(s+u)\}$ from which the finitely many numerical inequalities marked “for $n\ge n_C$” hold, using the deterministic tests below. They involve only $n$, the fixed constants $(s,u,A,L,\varphi,\bar\kappa,C_\beta)$, the onset $n_1$ of A4 (through $n_D$), and the onset $n_\beta$ of A7′(b) (L-07). In particular the choice is uniform in $S$ and in the data.

For clarity, let $l_n^-=\frac12\log n$, $l_n^+=(A+\frac12)\log n$, $E_n^*=C_DL^2\sqrt{(A+1)\log n/n}$ and $t_n^*=\sqrt{2u l_n^+}$. A3 gives $l_n^-\le\ell_n\le l_n^+$ and $\epsilon_n\le E_n^*$. Use $d_n^*,q_n^*$ from (C.6), and write
$$a_n^*=1-\{1-(s+u)E_n^*/\varphi^2\}\sqrt{1-E_n^*}\sqrt{(n-1)/n},\qquad
 b_n^*=\{(\log n)^2+\sqrt n\log n+2\log n\,t_n^*+3c_y\}/n.$$
On the range specified below, $0\le\epsilon_1\le a_n^*$ and $\epsilon_2\le b_n^*$. The list of numerical tests for $n\ge n_C$ is as follows.

1. For (C.4)–(C.7), take $n\ge3$, $E_n^*\le1/2$, $(s+u)E_n^*\le\varphi^2/2$, $(n-1)\varphi^2/2\ge1$, $\log n\le\sqrt n$, and $2\log(2s2^s(u+1))+2\log\log n\le u\log n$. These give (b), (e), (f), the least-squares bound in (C.5), and $\tau_n^2\le2u\ell_n\le(t_n^*)^2$. The onsets $n_D$, $n_\beta$ and $2(s+u)$ cover the design event, the last inequality in (A1) and addition feasibility, respectively.
2. For (C.8), take $l_n^-\ge1$, $\varphi C_\beta a_n^*+q_n^*\le\eta_0/2$, $(1+d_n^*)(1+b_n^*)\le (1+\eta_0/\sqrt2)/(1+\eta_0/(2\sqrt2))$, and $\eta_0 l_n^-/(2\sqrt2)>1$. These ensure the amplitude gap, gain factor and strict score improvement in that order.
3. For (C.9), take $d_n^*\le1$, $q_n^*\le1$, $t_n^*+1\le\varphi\log n/(2\sqrt{2s})$, $2t_n^*\le\log n$, $\sqrt n\log n+3c_y\le n$, $(\log n)^2\le n$ and $\varphi^2(\log n)^2/(128s)>l_n^++1$. These give the half-amplitude bound, control the cross term and bound the price uniformly.

Every test holds eventually: $E_n^*,d_n^*,q_n^*,a_n^*,b_n^*\to0$, $t_n^*=O(\sqrt{\log n})$, and $\eta_0>0$ is fixed. Thus $n_C$ exists without imposing any onset derived from a realised eigenvalue, $p$ or model. For $n\ge n_C$ every indicated $S$ on $\mathcal G_n$ admits the feasible, strictly improving $j^*$. Lemma D from $n_D$ and the two noise bounds of (C.4) give $P(\mathcal G_n^c)\le4/n+2/\log^2n+2/\log n$. $\square$

**Rows used in Lemma C:** L-01 (C.3, C.4(c),(d)), L-02 (counts, $\sqrt s$), L-03 (C.4(d), C.9, Lemma D), L-04 (Lemma D),
L-06 (C.4(b), C.5), L-07(a) on the window $u$ (C.4(a), C.6, C.7), L-07(b) (A1). A5 is not used. (C.1) and (C.2) are
identities of the score formula and use no row.
**Not used:** Theorem 2, $C_{\rm sel}$, any Theorem 4 row (L-11 to L-27), any property of the sampler.

### 4.6 Theorem C2

**(i) Containment.** Under the assumptions of (i), Lemma C applies (the floor on the window $u$ is part of row
A7′$^u$(a), which gives it on $\max\{j_0,u\}$). Let $S\in\Omega$ with $|S|\le u$ and $S\not\supseteq S_0$. Then
$|S\setminus S_0|\le u$, so for $n\ge n_C$ on $\mathcal G_n$ there is a feasible $j$ with $\gamma(S\cup\{j\})>\gamma(S)$: $S$ is
not add-stationary. Hence the event of (i) is contained in $\mathcal G_n^c$ for $n\ge n_C$, and its probability is at
most $4/n+2/\log^2n+2/\log n\to0$. The event is simultaneous over all such $S$; so, for every list $\mathcal C_H$ chosen
in any way from the data and the run, "(H) passes at some $\hat S\in\mathcal C_H$ with $\hat S\not\supseteq S_0$" is
contained in it. For $u<s_0$ no model of size at most $u$ contains $S_0$, so "(H) passes at some $\hat S$" is itself
contained in it. No A5, no (IN), no engine row. $\square$

**(i′) Shipped engine.** By N5-f (L-40), a local search of the final run that terminates with `no_improvement` at $C$
has $\gamma(C\cup\{j\})\le\gamma(C)$ for every $j\notin C$ when $|C|<K$; when $|C|=K$ no $C\cup\{j\}$ is in $\Omega$. So $C$ is
add-stationary. If also $|C|\le u$ and $C\not\supseteq S_0$, the event of (i) occurs. The probability in (i′) is
therefore at most that in (i). $\square$

**(ii) Best model, augmented method.** The hypotheses of (ii) contain those of (i) (A1–A6, the floor on
$\max\{j_0,u\}\ge u$, $C_\beta>C_{\rm cert}(u)/\varphi$) and those of Theorem 2(b) (the floor on $j_0$,
$C_\beta>C_{\rm sel}$). Let $F_n$ be the event that (H) passes at some $\hat S\in\mathcal C_H$ and $\hat H\ne S_0$.
On $F_n\cap\mathcal G_n$, $n\ge n_C$: by (i), $\hat S\supseteq S_0$. By N5-d1 (L-37) every subset of the passing
candidate $\hat S$ joins the scored set, so $S_0\in\mathcal S$, and $\hat H$ is the $\succ$-largest element of the
enlarged scored set (N5-d1 with L-26). If $\Pi(S_0\mid D_n)>\tfrac12$, T(4) gives $\hat H=S_0$, a contradiction. So
$F_n\cap\mathcal G_n\subseteq\{\Pi(S_0\mid D_n)\le\tfrac12\}$ and
$$P^*(F_n)\le P(\mathcal G_n^c)+2C_Er_n\to0$$
by (IN). The three bounds of C1(b) with "(H) passes at some $\hat S\in\mathcal C_H$": by C1(a) each false-pass event is
contained in $\{\hat H\ne S_0\}$, hence in $F_n$.
*Converse.* On $\{S_0\in\mathcal C_H,\ s_0\le u\}$, (H1) holds at $S_0$. If $\Pi(S_0\mid D_n)>\tfrac12$, then for every
$j\notin S_0$ with $S_0\cup\{j\}\in\Omega$: $\gamma(S_0\cup\{j\})\le Z\delta_{S_0}<Z\pi(S_0)=\gamma(S_0)$, so (H2) holds. The
event of the converse is contained in $\{\Pi(S_0\mid D_n)\le\tfrac12\}$, of probability at most $2C_Er_n$. $\square$
*Notes (iii)–(v).* (iii): $S_0\cup\{j,k\}$ of size at most $u$ contains $S_0$; if (H) passes at it the closure scores
$S_0$. (iv): the closure is applied to every passing candidate by N5-d1, and the event of (i) covers all candidates
at once. (v): on $\{\hat H=S_0\}$, (AG-M) asserts only $\widehat{\mathrm{MPM}}=S_0$, which holds as soon as every estimate is
on the right side of one half.

### 4.7 Corollary S (case SP-0)

**Statement.** Let $F_n$ be the event of the display. On $\{S_0\in\mathcal S\}\cap\{\Pi(S_0\mid D_n)>\tfrac12\}$:
$\widehat{\mathrm{HPM}}=S_0$ (T(4)); $S_0\in\mathcal T$ and $\mathrm{MPM}^{\rm list}=S_0$,
$\max_j|\mathrm{PIP}^{\rm list}_j-\mathbf 1\{j\in S_0\}|\le\delta_{S_0}=1-\Pi(S_0\mid D_n)$, $Z^{\rm list}/Z\ge1-\delta_{S_0}=\Pi(S_0\mid D_n)$
(T(5), N5-a). So $F_n\subseteq\{S_0\notin\mathcal S\}\cup\{\Pi(S_0\mid D_n)\le\tfrac12\}$ and
$P^*(F_n)\le P^*(S_0\notin\mathcal S)+2C_Er_n\to0$ by (SP) and (IN).
*The $K_\varepsilon r_n$ form.* By (IN), for $\varepsilon>0$ there is $K_\varepsilon$ with $P^*(\delta_{S_0}>K_\varepsilon r_n)\le\varepsilon/2$
for large $n$. Then $P^*(\max_j|\mathrm{PIP}^{\rm list}_j-\mathbf 1\{j\in S_0\}|>K_\varepsilon r_n)\le P^*(F_n)+\varepsilon/2\le\varepsilon$ for large
$n$; and, since $Z^{\rm list}\le Z$ always, $|Z^{\rm list}/Z-1|=1-Z^{\rm list}/Z\le\delta_{S_0}$ off $F_n$, which gives the
second bound. C1(b) without the event $\{S_0\in\mathcal S\}$: add $P^*(S_0\notin\mathcal S)=o(1)$ to each bound. $\square$

**SP-0.** Suppose $S_0\subseteq C_b$ for one of the blocks. Then $C_b\subseteq[p]$ in retained coordinates, so all true columns are retained and $s_0\le p$. By A2, for $n\ge2s$ one has $s_0\le s\le\lfloor n/2\rfloor$. Thus $s_0\le K$, $S_0\in\Omega$, and N5-b (L-35) scores this block submodel. The shipped code caps each block at 16 predictors (`cpp/v3_core.cpp:145–148`). This describes when the event can occur; the implication uses only feasibility and L-35.
For $s_0=1$: if the true column is retained, $S_0=\{j\}$ lies in the block that contains $j$ and $1\le K$; so
$\{S_0\notin\mathcal S\}$ is contained in the event that the true column is not retained, which has probability at most
$P(\mathcal E_n^c)\le4/n$ (Lemma D(i), under A1, A3, A4). Hence (SP). For $s_0\ge2$ no probability is claimed for the
event. $\square$

### 4.8 Corollary V

Let $\Pi(z_n\mid D_n)\to1$ in probability, $B_n\le16$. By T(3), $D_n\le b_n+U_n$ and
$\mathbb E_0U_n\le v_n=\min\{1,21\rho_{z_n}\}$; conditional Markov gives $P^*(U_n>K\rho_{z_n})\le21/K$ on
$\{\rho_{z_n}<\infty\}$, whose complement has vanishing probability: $U_n=O_P(\rho_{z_n})$. By the large-sample reading
of (3), $P^*(b_n\le\tfrac12-\epsilon,\widehat{\mathrm{MPM}}\ne z_n)\to0$. If $b_n<1$ some final particle occupies $z_n$ at a
time of its burn-in window, so $z_n\in\mathcal S$ by N5-c (L-36); with T(4),
$P^*(b_n<1,\widehat{\mathrm{HPM}}\ne z_n)\le P^*(\Pi(z_n\mid D_n)\le\tfrac12)\to0$. This is the display.
*(V½).* $\{C_n,\ \widehat{\mathrm{MPM}}\ne z_n\text{ or }\widehat{\mathrm{HPM}}\ne z_n\}\subseteq\{C_n,b_n>\tfrac12-\epsilon\}\cup\{b_n\le\tfrac12-\epsilon,\ \widehat{\mathrm{MPM}}\ne z_n\text{ or }\widehat{\mathrm{HPM}}\ne z_n\}$;
both have vanishing probability (on $C_n$ the delivered quantities are those of the uninterrupted run, Corollary G).
*(V0).* $\{C_n,D_n>\varepsilon\}\subseteq\{C_n,b_n>\varepsilon/2\}\cup\{U_n>\varepsilon/2\}$. The same proofs work with the whole
experiment in place of $C_n$.
*Sufficient conditions.* Each island has the same conditional marginal given the data and calibration outcome by (R-C), since the map from one stream to its particle records is the same for every island. By Lemma M(a) for $b_r$ and linearity in (b),
$$\mathbb E_0 b_n=R^{-1}\sum_r\mathbb E_0 b_r=\mathbb E_0 b_1=\mathbb E_0 b_r\quad\text{for each }r.$$
This identity holds for any number of islands and any allowed dependence.

(a) On feasibility, if $o_0(z_n)\to0$, T(3) and T(2) give $\mathbb E_0b_r\le\mathbb E_0[W_rb_r]+\mathbb E_0(1-W_r)^+\le\delta_z+\pi(z)\max\{o_0,\rho_z\}\to0$ in probability. On infeasibility use $b_r=1$ and §4.0. Conditional Markov followed by (E7) gives $P^*(b_n>\varepsilon)\le E^*[\mathbf1_{J_n}\min\{1,\mathbb E_0 b_n/\varepsilon\}]\to0$.

(b) For fixed $0<a<1$, $b_1\le\mathbf1_{\{W_1<a\}}+W_1 b_1/a$. By the common conditional mean and T(3), integrating on launch gives
$$E^*[\mathbf1_{J_n}b_n]\le P^*(W_1<a)+a^{-1}E^*[\mathbf1_{J_n}\delta_{z_n}].$$
Here $P^*(W_1<a)$ includes launch by convention. Take $\limsup_n$ first: $0\le\delta_{z_n}\le1$ and concentration give $E^*[\mathbf1_{J_n}\delta_{z_n}]\to0$ by (E7). Then take $a\downarrow0$ and use the assumed tight lower tail to get $E^*[\mathbf1_{J_n}b_n]\to0$. Markov gives the same visit conclusion as in (a).

(c) If $T_n(M_n-1)=o_P(N_n)$, apply Lemma M to $|W_r-1|$ and $(W_r-1)^2$. By Theorem 4 parts 1–2,
$\mathbb E_0(1-W_r)^+=\frac12\mathbb E_0|W_r-1|\le\frac12\sqrt{\operatorname{Var}_0W_r}\le\frac12\sqrt{T_n(M_n-1)/N_n}$. Thus $\mathbb E_0 b_n=\mathbb E_0b_r\le\delta_z+\mathbb E_0(1-W_r)^+\to0$ in probability, and the capped Markov step of (a) applies. In every case the uninterrupted visit bound implies (V0) jointly with completion and (V½) for any $0<\epsilon<1/2$. $\square$

### 4.9 Elementary facts used above (proved here; no citation)

- **(E1) Rayleigh bounds.** For a symmetric positive semidefinite $A$ and a principal submatrix $A_{TT}$:
  $\lambda_{\min}(A_{TT})\ge\lambda_{\min}(A)$ (take vectors supported on $T$ in the Rayleigh quotient). Used as
  "interlacing".
- **(E2) Residual norms and Schur complements.** For index sets $S,M$ disjoint and $t\in\mathbb R^{M}$:
  For every $v$, $\|X_Mt-X_Sv\|^2\ge\lambda_{\min}(G_{S\cup M})(\|t\|^2+\|v\|^2)\ge\lambda_{\min}(G_{S\cup M})\|t\|^2$. Minimise over $v$: $t^\top X_M^\top(I-P_S)X_Mt=\min_v\|X_Mt-X_Sv\|^2\ge\lambda_{\min}(G_{S\cup M})\|t\|^2$.
  With $M=\{j\}$: $\|(I-P_S)x_j\|^2\ge\lambda_{\min}(G_{S\cup\{j\}})$.
- **(E3) Perturbation of the smallest eigenvalue.** For symmetric $A,E$ and a unit vector $u$:
  $u^\top(A+E)u\ge\lambda_{\min}(A)-\|E\|$, so $\lambda_{\min}(A+E)\ge\lambda_{\min}(A)-\|E\|$ (used as "Weyl's inequality" in
  Lemma D). And
  $|u^\top Eu|\le\sum_{a,b}|E_{ab}||u_a||u_b|\le\tfrac12\sum_{a,b}|E_{ab}|(u_a^2+u_b^2)\le\max_a\sum_b|E_{ab}|$.
- **(E4) One more column in least squares.** If $r:=(I-P)x\ne0$ for the projection $P$ on a column space, the
  projection on the space enlarged by $x$ is $P+rr^\top/\|r\|^2$, so the residual sum of squares of $y$ drops by
  $(r^\top y)^2/\|r\|^2=\{x^\top(I-P)y\}^2/\|(I-P)x\|^2$.
- **(E5) Gaussian facts.** For $N\sim N(0,1)$ and $\tau>0$: $P(N>\tau)\le e^{-\lambda\tau}Ee^{\lambda N}=e^{-\lambda\tau+\lambda^2/2}$,
  which is $e^{-\tau^2/2}$ at $\lambda=\tau$; so $P(|N|>\tau)\le2e^{-\tau^2/2}$. If $\varepsilon\sim N_n(0,I)$ and $C$ is the centring
  projection, $\|C\varepsilon\|^2$ is the sum of the squares of $n-1$ independent standard normal coordinates (in an
  orthonormal basis of $\mathbf 1^\perp$): mean $n-1$, variance $2(n-1)$.
- **(E6)** Markov's and Chebyshev's inequalities; $\log\{1/(1-x)\}\ge x$ on $[0,1)$; for $n,r>0$,
  $nr/(n+r)\ge\tfrac12\min\{n,r\}$.
- **(E7) Capped convergence in probability.** If $X_n\ge0$ and $X_n\to0$ in probability, splitting at $0<\varepsilon<1$ gives $E\min\{1,X_n\}\le\varepsilon+P(X_n>\varepsilon)$. Take $\limsup_n$ and then $\varepsilon\downarrow0$. The same upper bound applies with a launch indicator multiplying the capped variable.

---

## 5. The constant comparison and the counterexample of note (i)

**Comparison.** $\max\{C_{\rm sel}(s,A),C_{\rm cert}(u)/\varphi\}=C_{\rm sel}(s,A)$ if and only if
$\varphi\,C_{\rm sel}(s,A)\ge\sqrt{2u}+\sqrt2$. With $u=16$: $C_{\rm cert}=5\sqrt2$, and $C_{\rm sel}(s,A)\ge C_{\rm sel}(1,1)=32\sqrt2$
($c_0(s,A)$ is non-decreasing in $s$ and $A$, and $c_0(1,1)=\max\{4C_*(1,1),128\}=128$ since $4C_*(1,1)=99.3$), so
$\varphi\ge5/32$ suffices for every $(s,A)$. S1 has $\varphi=0.5$ and the equicorrelated arm $\varphi=0.707$: on both
$C_{\rm cert}/\varphi\le14.2<45.25\le C_{\rm sel}$. This is a comparison of two sufficient proof constants.

**Proposition X (the design of note (i)).** For every $s\ge2$, $A\ge1$ and $C_\beta>C_{\rm sel}(s,A)$, fix an integer $p\ge2$ and $\varphi\in(0,1)$ with
$\varphi\,C_\beta<\sqrt2$. Let the rows be i.i.d. Gaussian with unit variances, $\operatorname{Corr}(x_1,x_2)=1-\varphi^2$, all other
correlations zero; $y=b(x_1-x_2)+\varepsilon$, $\varepsilon\sim N(0,1)$ independent, $b=b_n:=C_\beta\sqrt{\ell_n/n}/\varphi$. Then
every hypothesis of Theorem 2(b) holds for the specified $(s,A)$, with $s_0=2\le s$ and $p\le n^A$ for $n\ge p$, and
$$P\big(\gamma(\{j\})<\gamma(\emptyset)\text{ for every }j\le p\big)\to1 :$$
the empty model, which is wrong, is add-stationary with probability tending to one.
*Proof.* *Hypotheses.* A1 holds; $S_0=\{1,2\}$; $2\le p\le n$; Gaussian predictors satisfy A4 with $L=1$; the
correlation matrix has eigenvalues $\varphi^2$, $2-\varphi^2$ and $1$, so every principal submatrix has smallest
eigenvalue at least $\varphi^2$ (A5, A7′(a) on every window); $\operatorname{Var}(x^\top\beta^*)=2b^2\varphi^2\to0$ (A6);
$\varphi\,b_{\min}=C_\beta\sqrt{\ell_n/n}$ (A7′(b), with $C_\beta>C_{\rm sel}(s,A)$).
*The score at $\emptyset$.* By (C.1) with $S=\emptyset$: $c_j=a_j=n-1$, so the price is exactly
$\log(2p-1)+\tfrac12\log n$ and $\Delta_j=(x_j^\top y)^2/n$; $Q_\emptyset=n-1$. With $\hat r_j=x_j^\top y/(n-1)$ the sample
correlation of $x_j$ and $y$,
$$\log\frac{\gamma(\{j\})}{\gamma(\emptyset)}=-\log(2p-1)-\tfrac12\log n-\nu\log\Big(1-\hat r_j^2\,\frac{(n-1)^2}{n(n-0.98)}\Big).$$
*Sample correlations.* $(x_j,y)$ is bivariate Gaussian with population correlation
$\rho_j=\operatorname{Cov}(x_j,y)/\sqrt{\operatorname{Var}y}$: $\rho_1=-\rho_2=b\varphi^2/\sqrt{1+2b^2\varphi^2}$ and $\rho_j=0$ for $j\ge3$. The fourth centred moments are uniformly bounded in $n$ (Gaussian coordinates of variances $1$ and $1+2b^2\varphi^2$), so the centred product moments of order two are uniformly bounded by Cauchy–Schwarz. Chebyshev applied to the empirical first and second moments gives $O_P(n^{-1/2})$ errors in the sample covariance and both sample variances. Both population variances are at least one, so with probability tending to one the sample variances exceed $1/2$; division by their geometric mean preserves this rate uniformly in $n$. Thus $\sqrt n(\hat r_j-\rho_j)=O_P(1)$ for each of the finitely many $j$. Since $\sqrt n\,\rho_1=\varphi C_\beta\sqrt{\ell_n}\,(1+o(1))$ and $\ell_n\to\infty$:
$n\hat r_j^2/\ell_n\to(\varphi C_\beta)^2$ in probability for $j=1,2$, and $n\hat r_j^2=O_P(1)$ for $j\ge3$.
*Conclusion.* $\hat r_j^2\to0$, so $-\nu\log(1-\hat r_j^2(1+o(1)))=\tfrac12n\hat r_j^2(1+o_P(1))$. With
$\ell_n=\log p+\tfrac12\log n$ and $p$ fixed,
$$\frac1{\ell_n}\log\frac{\gamma(\{j\})}{\gamma(\emptyset)}\ \to\ \tfrac12(\varphi C_\beta)^2-1<0\quad(j=1,2),\qquad\to-1\quad(j\ge3),$$
in probability. There are finitely many $j$. $\square$
For every class $s\ge2$, this example shows that an improving addition can fail below $\varphi C_\beta=\sqrt2$. It establishes neither necessity of the $\sqrt{2u}$ term nor failure of the augmented best-model conclusion.

**Singleton sharpening (CF-3).** In the class $s=1$ there is no such counterexample under the signed hypotheses of Theorem 2(b). For a model missing the one true predictor $j$, $M=\{j\}$ and $\alpha_j=d_jt_j$. By (E2), $d_j\ge\sqrt{(n-1)\lambda_n}$, so Lemma D and beta-min give
$$|\alpha_j|\ge(1-o(1))\varphi b_{\min}\sqrt n\ge(1-o(1))C_\beta\sqrt{\ell_n}.$$
The factor in (A1) is thus $\varphi b_{\min}$ in place of $\varphi^2b_{\min}$. In (C.8) the margin becomes $C_\beta-\sqrt{2u}-\sqrt2$; (C.9) is unchanged. Lemma C for $s=1$ follows whenever $C_\beta>\sqrt{2u}+\sqrt2$, in particular at $C_\beta>C_{\rm sel}(1,A)$ for $u=16$. C2(ii) is true in this class and asks more than it needs. Dropping $C_{\rm cert}/\varphi$ there is an open sharpening of the signed statement.

For the general window the displayed argument is for the strict inequality, which is the signed hypothesis. At equality the bound of (C.4)(d) still leaves slack under A3; this is not claimed as an extension. Note (i) of C2 stands as signed.

---

## 6. Release gate RG-5 (checklist; not a proof step, not a ledger row)

RG-5 is what an implementation of row N5-d1 must satisfy before any fit is called certified by (H), with the
owner's choices: cap $u=16$, post-processing of a completed fit. No released engine implements it
(`method-v3.1.1-listpip` does not). Nothing in §4 depends on it.

**What the implementation must do.**
- [ ] 1. *No variate, no side effect.* The code calls no random-number routine and writes to no particle, weight,
  evidence factor or recording. It runs on a completed fit only.
- [ ] 2. *Candidates.* The list $\mathcal C_H$ is fixed before any score of check (H) is made: the best scored model
  at that time; the returned model of the final local search; the returned model of LS0, when LS0 is run.
  Duplicates are one candidate. No newly scored model is added to the list.
- [ ] 3. *Check (H).* (H1) $|\hat S|\le16$ is tested first, before any subset is generated. (H2) is decided by the
  exact scores of every feasible addition to $\hat S$; it may be reused from a completed `no_improvement` scan at
  exactly that model (row N5-f), never from a scan that stopped at its move limit.
- [ ] 4. *Closure.* Every subset of every passing candidate is scored, the empty set and the candidate itself
  included (at most $2^{16}=65{,}536$ per candidate), also when one of them scores above the candidate.
- [ ] 5. *Offers.* Every score of items 3 and 4 goes to the best-model record and to the top store, by the same
  offer as every other score (`cpp/v3_ledger.h:89–94`); a reused score must have had an equivalent offer.
- [ ] 6. *Order of reading and labels.* `hpm`, `hpm_F`, its provenance, `near_ties`, the top store, the list fields
  and the flags that depend on them are recomputed after the closure, and the augmented outputs are labelled as
  such. `local_certified` keeps its shipped meaning (a complete scan of flips and swaps at the returned best model
  with no strict improvement); the result of (H2) is stored in a separate field and cannot set it.

**Conformance checks.**
- [ ] A file:line read of items 1–6 at the tag that adds the code.
- [ ] Bit-identity of `pip_primary`, `pip_r`, `mpm`, `log_Z`, `log_Z_r` and of the stream positions, with the
  post-processing on against off, on every completed fit used.
- [ ] The list of outputs that may change: `hpm`, `hpm_F`, provenance, `near_ties`, top store, list fields, flags.
- [ ] Re-scoring every stored model reproduces its stored $F$ bit for bit.
- [ ] A fixture with small $p$ where all subsets can be enumerated: the closure's scored set against the full list
  of subsets; the (H2) decision against brute force; a case with $|\hat S|>16$ (no subset generated); a case where a
  subset beats the candidate.
- [ ] The archive of each fit holds what the post-processing needs: the full top store, the column map, and
  reproducible data and scorer (the S1/S2 records keep the top 50 models; those need replays).
- [ ] The diff audit of every Theorem 4 row (L-11 to L-27) at the new tag. Post-processing leaves the sampler
  untouched, so no Route-F evidence of Theorem 4 or of N5-a, N5-b, N5-c, N5-e, N5-f is re-read unless the audit
  finds a change. The signed placement adds no checkpoint to the sampler itself.

---

## 7. Lemma status

| Item | Statement | Status |
|---|---|---|
| (In-0) | every start draw and independence proposal has law $\pi_0$ (used inside (In-4)) | input: Theorem 4, `THM4.md` Lemma 0, through row L-13 |
| (In-1) | steps reversible | input: Theorem 4, `THM4.md` Lemma 3 |
| (In-2) | stationary rounds | input: Theorem 4, `THM4.md` Lemma 4(a) |
| (In-3) | law of the terminal records; rounds as a Markov chain given the orders | input: Theorem 4, `THM4.md` Lemma 2 (P2), Lemma 1(c), definition of $\mathbf R_1$ |
| (In-4) | (FK); $\mathbb EW_r=1$, $W_r>0$; $\operatorname{Var}W_r\le T(M_n-1)/N$ (used in §4.8(c) only) | input: Theorem 4, `THM4.md` Lemmas 5, 6(a),(c), parts 1–2 |
| (IN) | $\delta_{S_0}=O_P(r_n)$, $E^*\delta_{S_0}\le C_Er_n$ | input: Theorem 2(b) / Corollary 1 as signed |
| Lemma M | from fixed data to $\mathbb E_0$, $P^*$ | proved (§4.0), with `THM4.md` Lemma 1(b), Lemma 12 as inputs |
| Lemmas 4.1, 4.2, 4.3 | stay; marks; domination; one round | proved (§4.1) |
| Theorem T, parts 1–5 and large-sample readings | | proved (§4.2) |
| Theorem C1 (a), (b) | | proved (§4.3) |
| Corollary G | | proved (§4.3), from row L-27 and row N5-d1 |
| Lemma D | | proved (§4.4); citations V-1, V-2 (Lemma 2.7.7), V-3, verified |
| Lemma C, (C.1)–(C.10) | | proved (§4.5) |
| Theorem C2 (i), (i′), (ii), converse | | proved (§4.6) |
| Corollary S, case SP-0 | | proved (§4.7) |
| Corollary V, with the three sufficient conditions | | proved (§4.8) |
| (E1)–(E7) | elementary facts | proved (§4.9) |
| Proposition X (design of note (i)) | | proved (§5) |

Nothing is left as a sketch. No new citation is used.

## 8. Checks (boundary cases)

1. **$N=1$.** (FK) holds for every $N\ge1$ (`THM4.md`, "for all $R,N\ge1$"). T(1)–(3) use only (FK), (In-3) and
   linearity. With one particle per island, $b_r\in\{0,1\}$; nothing changes.
2. **$R=1$.** $D=D_1$, $b=b_1$. No step uses more than one island; independence between islands is never used.
3. **$T=1$.** Round 0 is the only bridge round. In T(2) the sum has the single term $t=0$:
   $\mathsf D_1=\mathsf D_0\eta_0(h_1)$, and the bound reads $\mathbb E(\mathsf D_0-\mathsf D_1)^+\le\sum_{x\ne z}\{u_0(x)-u_1(x)\}^+$.
   Direct check at $N=1$: $W_r=\pi(X_0)/\pi_0(X_0)$ with $X_0\sim\pi_0$, so
   $\mathbb E(1-W_r)^+=\sum_x\{\pi_0(x)-\pi(x)\}^+$, the total-variation distance. If $\pi_0(z)\le\pi(z)$ it is at
   most $\sum_{x\ne z}\pi_0(x)=1-\pi_0(z)\le\pi(z)\,o_0(z)$. If $\pi_0(z)>\pi(z)$ it equals $\sum_x\{\pi(x)-\pi_0(x)\}^+\le1-\pi(z)=\pi(z)\rho_z$.
   Both agree with T(2).
4. **$L=0$.** The window is $\mathcal W=\{0\}$: a visit is "the entry state is $z$". The claim of T(3) holds with
   $t_u\ge0=s$.
5. **$z=\emptyset$ or $|z|=K$** (Theorem T, any data). Lemma 4.1 holds: from $\emptyset$ the swaps stay; at $|z|=K$ the
   Gibbs step of $j\notin z$ has $o_j=0$, the right bit.
6. **Empty truth.** $s_0=0$ is outside the hypotheses of Theorem 2(b), Lemma C and C2. Theorem T and Corollary V allow $z_n=\emptyset$ as a target, with the stated concentration and visit hypotheses where applicable.
7. **One-block truths.** SP-0: $s_0=1$ gives (SP); for $2\le s_0\le16$ inside one block the scoring holds on that
   event, with no probability claimed; $s_0>16$ cannot lie in one block.
8. **$u$ against the model size.** $u=16<s_0$: by C2(i), (H) passes with vanishing probability, and (ii) is then
   true and empty. $|\hat S|>16$: (H1) fails, no claim. $|S|=K$ in the definition of add-stationarity: no feasible
   addition, the condition holds trivially; in Lemma C this case cannot occur for $n\ge2(s+u)$, since
   $|S|+1\le\min(p,s+u)\le K$. Small $p$: if $p-s_0\le u$ the window row is the floor on the whole correlation
   matrix, and the count $|\mathcal W|\le s2^s(u+1)p^u$ still holds.
9. **$\varphi C_\beta$ at the boundary.** The displayed argument is for the strict inequality, which is the signed hypothesis. At equality the bound of (C.4)(d) still leaves slack under A3; this is not claimed.
10. **Numerical check of (C.1), (C.2)** against the score formula: agreement to $2\times10^{-12}$; smallest slack of
    the price bound $0.045$ (R, one second, not committed).
11. **$B=0$** (from Prover-A). Lemma 4.1 then counts the Gibbs labels and the two other labels: the stay bound is
    $1-3\rho_z$ and T(1) reads $5\delta_z$. Nothing else changes.
12. **$s_0$ against 16** (from Prover-A). $s_0>16$: a pass has vanishing probability. $s_0=16$: on $\mathcal G_n$ a
    passing candidate contains $S_0$ and has at most 16 members, so it equals $S_0$. $s_0<16$: the closure scores
    $S_0$ also when the passing candidate is a strict superset.
13. **$K=p$** (from Prover-A). Feasibility always uses $K$. If $K=p$ and $|S|=K$, then $S=[p]\supseteq S_0$; Lemma C
    is not concerned.
14. **Equalities** (from Prover-A). At $\pi(z)=\tfrac12$ no strict-majority statement applies (T(4), T(5) assume
    $\pi(z)>\tfrac12$). Equal neighbouring scores satisfy (H2), whose inequality is not strict; Lemma C proves a
    strict improvement, so the two do not meet. A false pass is bounded jointly with launch and, through Corollary
    G, with completion; a rare pass or an empty list of size-eligible candidates licenses no conditioning.
15. **Target outside $\Omega$.** Use the §4.0 extension $\pi(z)=0$, $\delta_z=1$, $\rho_z=\infty$, $e\equiv1$, $b\equiv1$ and $U\equiv0$. The capped T(1), T(3) bounds hold, and the antecedents of T(4), T(5) are empty. Under concentration $\{z_n\notin\Omega\}\subseteq\{\Pi(z_n\mid D_n)\le1/2\}$ has vanishing probability. A scored or tested true model is feasible, so extending the notation leaves the $2C_Er_n$ bounds intact.

## 9. Open points

1. **Two readings of the signed statement (Lemma M, §4.0).** (R-B) The partition, graph and calibration stage are Borel functions of the data and calibration streams, with the first two depending only on the data. (R-C) The fixed-valid-data rows are read at every valid data set: given the data and the calibration outcome (including $\partial$), each island's final stream is iid $U[0,1)$. As ruled, the joint law of the $R$ streams is left free and may depend on the data. These are readings used in the proof.
2. **Internal proof constants.** In (C.4)(b) the energy bound is $2s\bar\kappa n/\varphi^2$ (the phase-1 sketch had $s^2$); in (C.9) the gain is at least $\varphi^2(\log n)^2/(128s)$
   (the sketch had $4s$). Both are internal to Lemma C.
3. **Open sharpenings.** Whether $\sqrt{2u}$ is needed in general remains open. Proposition X covers classes $s\ge2$. For $s=1$ there is no such design: the factor $\varphi b_{\min}$ in (A1) suffices, and Lemma C holds at $C_\beta>\sqrt{2u}+\sqrt2$. C2(ii) is true at $s=1$ and asks more than it needs. Dropping $C_{\rm cert}/\varphi$ from its maximum there would change the signed statement and remains an open sharpening (§5).
4. **RG-5** is not started. C2(ii) certifies no fit until it passes.
5. **Scope.** The v3.1.1 engine; the 1M engine and the list outputs beyond row N5-a are outside. Only the supplier
   Theorem 2(b)/Corollary 1 is used; Theorem T is target-agnostic.
6. **Thresholds.** The three lower bounds are $n_C\ge\max\{n_D,n_\beta,2(s+u)\}$: Lemma D from $n_D$ (including the onset $n_1$ of A4), beta-min from $n_\beta$ (L-07(b)), and feasibility from $2(s+u)$. The further deterministic tests in (C.10) define $n_C$. The separate Theorem 2(b) bound $2C_Er_n$ keeps its signed onset $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$.

## 10. Citations used

**Inputs from other theorems.**
- Theorem 4, final (`Theory_work/Dept/t4/THM4.md`): §1.1, §1.3, Definition 1; Lemma 1(b),(c); Lemma 2 (P2); Lemma 3;
  Lemma 4(a); Lemma 5; Lemma 6(a),(c); parts 1–2; Lemma 12; the paragraph "Guarded delivery" (through row L-27).
- Theorem 2(b) and Corollary 1, as signed in phase 1 (`Theory_work/Dept/t2/phase1/PROPOSAL_FINAL.md` §1.2–1.3), used
  only as (IN).

**Literature (all verified by the Sonnet verifier, `phase1b/round1/CITE_VERIFY.md`).** R. Vershynin (2018),
*High-Dimensional Probability: An Introduction with Applications in Data Science*, Cambridge University Press,
DOI 10.1017/9781108231596; first edition, author's draft of 20 May 2024.
- **V-1.** Proposition 2.5.2, (v)$\Rightarrow$(iv), p. 24. Used in Lemma D, step 1.
- **V-2.** Lemma 2.7.7, p. 33. Used in Lemma D, step 2. (Centring is proved in the file; Exercise 2.7.10 is not used.)
- **V-3.** Corollary 2.8.3, p. 37 (with Theorem 2.8.1, p. 36). Used in Lemma D, step 3.

**Credibility of the rows** (not proof steps): the literature of rows L-41 and L-01 to L-07 is in the ledger and in
the records of phase 1; it is not used in §4.

**New citations.** None.
