# Theorem 5 unified proposal (T5U), round 3

Date 2026-12-05. Lead author: Fable 5.2 (pen). Co-author and verifier: Astra.
**Proposal stage only.** No formal proof; nothing is adopted until the owner decides. Base text: `round2/PROPOSAL.md`.
Round 2 applied the judge's fifteen required fixes (`round1/JUDGE_RULINGS.md`, J1-1 to J1-15). Round 3 applies the one
remaining required fix J2-1 and four wording nitpicks (`round2/JUDGE_RULINGS.md`), and nothing else. Theorem T, the
route A bounds and the Theorem 4 grades are unchanged. Literature verdicts are those of `round1/CITE_VERIFY.md` (§13).
Sign-off and disputed points: §14.

## Round-3 changes

| Item | What changed | Where |
|---|---|---|
| **J2-1** move-count sentence (finishes J1-2) | The claim that $(B_n+5)\rho_{z_n}=o_P(1)$ "ensures" consistency of the primary inclusion estimates is replaced by the judge's sentence: the condition replaces $B_n\le16$ and controls only the move-count term; consistency also needs the route's other term (evidence shortfall in T(1), or $b_n$ in T(3)). | §1 "Move count"; J1-2 row of the round-2 table below |
| CA2-2 (nitpick) | PathSearch runs at most $K$ steps and stops, keeping all scored prefixes, when no eligible column remains; before $S_0$ is covered the A7⁺(a) floor guarantees an eligible true column. | §3.1 (SP-1), §3.4 (cost) |
| CA2-3 (nitpick) | "The only way" and "needs an engine option" replaced by "the only route found … under Theorem 2(b)'s hypotheses and (SP$_{\rm pre}$), with no premise on start mass, budget or visits". | §0 (recommendation), §12 item 1 |
| CA2-4 (nitpick) | Visit-grid rows: (AG-M) and (EV) at the stored best model; (AG-P) only where it equals the simulation truth. | §3.5 |
| CF note (nitpick) | Literature item 4 covers every fixed window; item 2 backs the type (a fixed multiple of the true size). | §3.2, §4.2 |
| Record | Round-3 sign-off; the judge's acceptance of the qualified J1-14(iii). | §10.1 heading, §14, §15 |

## Round-2 changes

| Item | What changed | Where |
|---|---|---|
| J1-1 guarded delivery | Global "joint with completion" sentence deleted. All theorems are for the uninterrupted run; (SP), (SP$_{\rm pre}$) defined on that run. One shared Corollary G: error bounds hold jointly with completion, nothing conditional, no success probability for the guarded call. Position of the new searches relative to the checkpoints stated. | §1, §1.1, §3.4, §4.4 |
| J1-2 move count | $B_n\le16$ (NEW row N5-e) in every large-sample statement. For general $B_n$: $(B_n+5)\rho_{z_n}=o_P(1)$ replaces $B_n\le16$; it controls only the move-count term $(B_n+5)\delta_{z_n}$ and does not by itself give consistency of the primary inclusion estimates, which also needs the route's other term (evidence shortfall, or $b_n$). Where that term is $O_P(r_n)$ the rate is $O_P((B_n+5)r_n)$, and $(B_n+5)r_n\to0$ gives consistency. A-isl: $(B_n+5)(R+1)r_n\to0$. (Reworded in round 3, J2-1.) | §1, §2.1, §4.1, §5.1, §6 |
| J1-3 ledger rows | "No NEW row" replaced by five NEW Route-F rows N5-a to N5-e, used by Theorem 5 only, each with a conformance line. L-26 not edited. T(3), T(5), SP-0, §5.1 retagged. | §2.3, §2.1, §3.1, §5.1 |
| J1-4 what the certificate certifies | C1, C2, (EV) stated as joint false-pass bounds. Conditional corollary added; it needs $\liminf P^*(\text{pass})>0$, an empirical input. Which check covers what. C2's converse restated as a joint bound. Pass frequencies measured directly; $b_n$ explains passes. | §0, §4.1, §4.2, §5.4, §11, §12 |
| J1-5 stronger C2 | (H3) is now a search (subset closure), not a fail condition. C2 restated for the post-closure best model and for any add-stationary scored model of size at most $u$. (AG), (EV) use the post-closure best model. Implementation notes. | §4.1, §4.3, §4.4 |
| J1-6 SP-1 without dynamic range | One-pass contraction replaced by the peeling induction. "Bounded dynamic range" deleted as an assumption. The NEW window assumption stays and **widens** to $k'_1$. The $D$-version kept as a remark. | §3.1, §3.2, §3.3, §14 |
| J1-7 constants, path length, cost | Orders of $k_{\rm fix}$, $k'_{\rm fix}$, $C_{\rm path}$, $C_{\rm cert}/\varphi$ printed next to $C_{\rm sel}$. Noise event on the path window, $C_{\rm path}=C_{\rm path}(s,\varphi)$. $k_n=K$. Search recosted; the "below $10^{-4}$ of a run" claim deleted. C2 against S on constants. | §3.1–§3.4, §11, §12 |
| J1-8 credibility of the windows | Rows rewritten on the verified literature items 2 and 4 (stronger), 1 (form, stronger), 3 (not a match). "Fundamental: same type as L-07(a)" deleted. | §3.2, §4.2 |
| J1-9 citation record | SP-2(a), (b), (c), the §8 remark, A-isl and the route V interval method reworded to what the sources contain; arXiv versions cited; §13 carries the verdicts. | §3.1, §5.2, §6.4, §8, §13 |
| J1-10 what H1 proves | "Both selection routes covered" replaced. Stated: every unconditional statement rests on (SP) or (SP$_{\rm pre}$); under H1 the search proves the HPM and list statements, the particles do not; the PIP-based MPM route is conditional. | §0, §7, §12 |
| J1-11 "engine untouched" | Replaced by "SMC sampler untouched; additive deterministic scoring steps". Changed output fields listed. Guard placement, flag recomputation, archive requirements and the diff audit stated. | §0, §3.4, §3.5, §4.4, §4.5, §7, §10, §11, §12 |
| J1-12 data-only anchor | Anchor defined from deterministic, data-only routines before any calibration stream. Order: search → anchored tables → pilot and grid → final run. | §6, §10.1 |
| J1-13 A-tan details | Theorem 4 statement parts that change form; code traps; the table-time assumption; validation by enumeration; rerun compute. Grade stays local. | §6.1, §10.1, §10.3 |
| J1-14 engine options compared | A-mix audit list and cost; "needs" → "suffices"; A-ins finite-$n$ risk of collapse stated, with its two conditions (remaining mass far below $\pi(\hat A)$; weak terminal mixing); "statistically the crudest" replaced by the trade-off. No dominance claim. | §6.2, §6.3, §10.1, §11, §12 |
| J1-15 pseudo-true target | Exact inputs: Thm M(iii) under A8(a),(b), no rate; Cor M1(ii)(b) with its own hypotheses. | §2.1, §5.1 |
| Nitpicks (applied silently) | Units line for (EV); Lemma C details; A-isl hypotheses; the 0.18 figure labelled hypothetical; A-ins draw-list entries; T(1)→T(3) in §5.2; $b_r$ and occupancy timing; $O(p)$-memory search; $2^u$ and `move_limit`. | §1, §4, §5.2, §6, §9, §10.1 |

## 0. The proposal in one page

**One transfer theorem, four ways to use it.** Theorem T (§2) holds for every data set and for the sampler as shipped.
It says: when the exact posterior puts mass $1-\delta>1/2$ on a model $z$,
- the best scored model is $z$ as soon as $z$ is scored **once**;
- as soon as $z$ is scored once, the list inclusion probabilities are within $\delta$ of the indicators of $z$, the list
  median model is $z$, and the list evidence satisfies $1-\delta\le Z^{\rm list}/Z\le1$;
- **in expectation over the run**, the largest error of the primary inclusion estimates is at most $(B+5)\delta$ plus the
  **evidence shortfall** $\mathbb E(1-\hat Z_r/Z)^+$, and the shortfall is at most the larger of the start odds and the
  posterior odds against $z$, for every grid and $N$.

So two things must be supplied: **(i) $z$ is scored; (ii) the particles carry $z$.** The routes differ in how.

| Route | Supplies (i) by | Supplies (ii) by | Code | Proves, with no premise on the run | Does not prove |
|---|---|---|---|---|---|
| **S** search-only (§3) | a scoring-only search | not needed for the list outputs | SMC sampler untouched; additive scoring steps | $\widehat{\mathrm{HPM}}=S_0$; `pip_list` $\to\mathbf 1_{S_0}$ at rate $r_n$; `mpm_list` $=S_0$; list evidence. Proved by the search and exact scoring, not by the particles | primary $\widehat{\mathrm{PIP}}$, $\widehat{\mathrm{MPM}}$, $\hat Z$ |
| **C** certificate (§4) | S, or the check (H) with its subset closure | agreement checks on the outputs | SMC sampler untouched; additive scoring steps | joint false-pass bounds: $P^*(\text{pass and wrong})\to0$ for $\widehat{\mathrm{MPM}}$ (agreement), the primary PIPs ($\hat D\le t_n$), the evidence (EV), the best model (H) | that a run passes; "a passing run is right" (conditional) needs a pass frequency bounded below: **empirical** |
| **V** visit condition (§5) | a visit | the measured visit share $b_n$ | sampler untouched (logger) | $D_n\le b_n+o_P(1)$; majority $\Rightarrow$ models right | (V½), (V0) themselves: empirical |
| **A** anchored (§6), options A-tan, A-mix, A-ins | S, before any calibration stream | start law or last resampling tied to the anchor | **sampler changed** | all primary outputs and $\hat Z$, every $N,R,T,L$ | — (the fourth option, A-isl, proves less: §6.4) |

**What the baseline proves, plainly.** Every unconditional statement in this proposal stands or falls with the search
property (SP) or (SP$_{\rm pre}$). Under H1 = Theorem T + S + C the HPM route and the list outputs are proved by the search
and exact scoring, not by the particles: Theorem S would hold with the islands deleted, and `mpm_list` $=S_0$ follows from
$\widehat{\mathrm{HPM}}=S_0$. The PIP-based MPM route of the **primary** outputs is proved only conditionally (Theorem T's
bounds; the certificate's false-pass bound), or unconditionally with an engine option. The only sampler-specific results
under H1 are Theorem T and the certificate. A referee will read Theorem S as a property of the search wrapper.

**Recommendation (§12).** Adopt **H1** as the zero-rerun baseline, with that label. Keep **V** as the explanation of
passes; measure the pass frequencies of the checks directly. Hold **A** as a separate engine decision: it is the only
route found to unconditional recovery of the primary PIPs and median model under Theorem 2(b)'s hypotheses and
(SP$_{\rm pre}$), with no premise on start mass, budget or visits (§2.4, §8).

All results are asymptotic in $n$, like Theorem 2. At the measured $\Pi(S_0\mid D_n)\approx0.06$–$0.6$ no bound below
certifies a stored fit. The S1 design lies below Theorem 2(b)'s proved beta-min constant at every $n$ (multiplier under 6
against at least 106); that limit is inherited by every route, and route S needs a still larger constant (§3.2).

---

## 1. Setting, inputs, notation

**Sampler and idealisations.** The sampler of Theorem 4 (`Theory_work/Dept/t4/THM4.md` §1), under ledger rows L-11 to
L-15, L-17, L-22 to L-27, and the NEW rows N5-a to N5-e of §2.3. Independence between islands (optional clause of L-12)
is never used.
**The run.** Every theorem below is about the **uninterrupted ideal run** (L-15). $\mathcal S$ is that run's scored
set. Delivery by the guarded call is Corollary G (§1.1).
**Move count.** Large-sample statements assume $B_n\le16$, the shipped rule
$B=\min(\lfloor\sqrt n\rfloor,\lfloor\sqrt p\rfloor,16)$ (row N5-e). For a general $B_n$, the condition
$(B_n+5)\rho_{z_n}=o_P(1)$ replaces $B_n\le16$ in every large-sample statement. It controls only the move-count term
$(B_n+5)\delta_{z_n}$ of Theorem T; it does not by itself give consistency of the primary inclusion estimates, which also
needs the route's other term: the evidence shortfall $\mathbb E_0(1-W_r)^+$ in T(1) (controlled by T(2) or an anchored
option), or the non-visit share $b_n$ in T(3) ($D_n\le b_n+o_P(1)$, consistency if also $b_n=o_P(1)$). Where that term is
$O_P(r_n)$, the rate is $O_P((B_n+5)r_n)$ (plus $\eta_n$ for A-mix), not $O_P(r_n)$, and $(B_n+5)r_n\to0$ gives consistency.
The statements about the best model, the list outputs and the evidence do not involve $B$.
**Inputs taken as given.** Theorem 2(b) and Corollary 1 (lock: Thm S(b), Cor S1): under A1–A6 with $1\le s_0\le s$ and
A7′ with $C_\beta>C_{\rm sel}(s,A)$ (rows L-01 to L-07), $1-\Pi(S_0\mid D_n)=O_P(r_n)$, $r_n=\sqrt{\log n/n}$. Theorem 4,
in particular its Lemmas 3–6: every elementary step at temperature $\varphi$ is $q_\varphi$-reversible, and for every stage
$t\le T$ and every function $g$ on the stage-$t$ space
$$\mathbb E\big[W_{(t)}\,\eta_t(g)\big]=\mu_t(g),\tag{FK}$$
where $\eta_t$ is the empirical measure of the particles, $W_{(t)}$ the stage-$t$ evidence estimate divided by its exact
value ($W_{(T)}=W_r=\hat Z_r/Z$), $\mu_t=q_{\xi_t}$ for $t<T$, and $\mu_T=\bar\pi$, the law of the records of $L+5$
stationary rounds. (FK) is Lemma 5 with Lemma 6(a),(c); it needs no mixing and no bound on $M_n$.

**Notation.** $\gamma(S)=\varpi(S)m(S)$, $\pi=\gamma/Z$. For a model $z\in\Omega$:
$$\delta_z=1-\pi(z),\qquad \rho_z=\frac{\delta_z}{\pi(z)},\qquad o_0(z)=\frac{1-\pi_0(z)}{\pi_0(z)} .$$
$\mathcal T\subseteq\mathcal S$ is the returned top store (row N5-a), on which the list outputs are computed:
$\mathrm{PIP}^{\rm list}_j=\pi(j\in S\mid S\in\mathcal T)$, $Z^{\rm list}=\sum_{\mathcal T}\gamma$.
For particle $i$ of island $r$, $e_i=\tfrac14\sum_{u\le4}\max_j|o_j(y^i_{u,j},1)-\mathbf 1\{j\in z\}|$, $\bar e_r=N^{-1}\sum_ie_i$,
$$D_r=\max_j\big|\widehat{\mathrm{PIP}}_{r,j}-\mathbf 1\{j\in z\}\big|\le\bar e_r,\qquad D=\max_j\big|\widehat{\mathrm{PIP}}_j-\mathbf 1\{j\in z\}\big|\le\frac1R\sum_rD_r .$$
$b_r$ is the share of the final particles of island $r$ that never occupy $z$ from the end of the last bridge round
through burn-in, and $b=R^{-1}\sum_rb_r$ (as in `t5/phase1/round1/MERGED.md` §1). Occupancy is checked after every
elementary step of that window; checking at round ends only gives a larger share and the same bounds.
$\mathbb E_0,\mathbb P_0$: given the data and the frozen calibration. $P^*$: joint law of data and streams.

**Designs.** S1: AR(1), $\rho=0.6$, $s_0=10$, effects $u\sqrt{\log p/n}\,(2,-3,\dots)$. Equicorrelated arm: correlation
$\rho_X$, one true predictor. For both, $\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge\varphi^2$ for **every** set $T$:
$\varphi^2=(1-\rho)/(1+\rho)=0.25$ (S1), $\varphi^2=1-\rho_X$ (equicorrelated; $0.5$ at $\rho_X=0.5$).

### 1.1 Corollary G (guarded delivery; shared by every theorem below)
The engine's final call has a time guard (L-27). Take the guarded ideal call with the same inputs and streams as the
uninterrupted run, and let $C_n$ be the event that it returns with completed status. On $C_n$ it delivers the outputs
of the uninterrupted run. So, for every **error event** $E$ of the uninterrupted run that appears below (a report that
differs from $S_0$, an error above a stated bound, a false pass), and $E^{\rm g}$ the same event read on the delivered
outputs,
$$P^*\big(C_n\cap E^{\rm g}\big)\le P^*(E).$$
Hence every statement $P^*(E)\to0$, and every $O_P$ tail, holds **jointly with completion**. Nothing is claimed
conditionally on completion. No probability that the guarded call delivers a correct fit is claimed: that would need
$P^*(C_n)$, which no row controls. This mirrors "Guarded delivery" in `THM4.md` §1.2.

---

## 2. The core: Theorem T (transfer). Sampler untouched, any data set

### 2.1 Statement

**Theorem T.** For every valid data set, every frozen calibration, all $N,R\ge1$, $T\ge1$, $L\ge0$, every $B\ge0$, and
every model $z\in\Omega$ fixed before the final streams, in the uninterrupted run:

1. **Evidence form.** For each island, $\mathbb E_0[W_r\,\bar e_r]\le(B+5)\,\delta_z$. Hence
$$\mathbb E_0D_r\ \le\ (B+5)\,\delta_z+\mathbb E_0(1-W_r)^+,\qquad \mathbb P_0\big(D_r>\theta,\ W_r\ge a\big)\le\frac{(B+5)\,\delta_z}{a\,\theta}\quad(a,\theta>0),$$
and $\mathbb E_0D\le(B+5)\delta_z+R^{-1}\sum_r\mathbb E_0(1-W_r)^+$.
2. **Start form.** For every grid and every $N$,
$$\mathbb E_0(1-W_r)^+\ \le\ \pi(z)\,\max\{o_0(z),\,\rho_z\},\qquad\text{so}\qquad \mathbb E_0|W_r-1|\le2\,\pi(z)\max\{o_0(z),\rho_z\}.$$
3. **Visit form.** $D\le b+U$ with $U\in[0,1]$ and $\mathbb E_0U\le(1-\mathbb E_0b)\min\{1,(B+5)\rho_z\}$; and $\mathbb E_0[W_rb_r]\le\delta_z$.
4. **Best model.** If $\pi(z)>1/2$ then $\mathrm{HPM}=\mathrm{MPM}=z$, and $\widehat{\mathrm{HPM}}=z$ if and only if $z\in\mathcal S$.
5. **List outputs** (row N5-a). If $z\in\mathcal T$ then, for every $j$,
$$\big|\mathrm{PIP}^{\rm list}_j-\mathrm{PIP}_j\big|\le1-\pi(\mathcal T)\le\delta_z,\qquad \big|\mathrm{PIP}^{\rm list}_j-\mathbf 1\{j\in z\}\big|\le\delta_z,\qquad 1-\delta_z\le\frac{Z^{\rm list}}{Z}\le1,$$
and if also $\pi(z)>1/2$ then $\mathrm{MPM}^{\rm list}=z$. If $z$ is scored and $\pi(z)>1/2$, then $z\in\mathcal T$ (the store keeps the best scored model).

**Plain English.** (1) The reported inclusion probabilities can be far from the indicators of a dominant model only if
the island's evidence estimate is far too small. (2) That cannot happen when the start law already concentrates on the
model, whatever the grid and the number of particles. (3) The error is at most the share of particles that never reached
the model, plus a vanishing term. (4)–(5) The best model and the list outputs need one scoring of the model, nothing else.

**Large samples** ($B_n\le16$, row N5-e). With $z=S_0$ and Theorem 2(b), $\delta_{S_0}=O_P(r_n)$ and $P^*(\pi(S_0)>1/2)\to1$. Then:
- (4)–(5): $\widehat{\mathrm{HPM}}$ and the list outputs are consistent on the event $\{S_0\in\mathcal S\}$;
- (1): the primary inclusion estimates of island $r$ are consistent on $\{W_r\ge a\}$; the pooled ones, and
  $\widehat{\mathrm{MPM}}$, on $\{\min_rW_r\ge a\}$ (all islands). This says nothing about the accuracy of the evidence;
- (3): a visiting majority $\{b_n\le\tfrac12-\epsilon\}$ gives $\widehat{\mathrm{MPM}}=S_0$; it also gives
  $\widehat{\mathrm{HPM}}=S_0$, because a visited model is scored (row N5-c); $b_n\to0$ gives the inclusion estimates;
- (2): if $o_0(S_0)\to0$ in probability, everything is consistent, the evidence included, with no event to check.

**Pseudo-true target.** The theorem is target-agnostic; what transfers depends on the input.
- *Fixed candidates.* Thm M(iii) under A8(a) and A8(b): $\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\to1$ almost surely,
  with **no rate**. With $z=S_0^{\mathcal C}$ and the engine run on the candidate data, the consistency statements above
  transfer; the $O_P(r_n)$ statements do not.
- *Growing candidate sets.* Cor M1(ii)(b): a candidate sequence $\mathcal C_n$ fixed before the data are seen,
  $2\le|\mathcal C_n|\le n^A$, $1\le|S_0^{\mathcal C}|$, under A9′, A10, A4–A6 and A7′(a),(b) for the candidate problem with
  $C_\beta>C_{\rm sel}(s_{\mathcal C},A)$: the conclusion of Thm S(b) with $S_0^{\mathcal C}$, so the rate transfers as stated there.

### 2.2 Proof sketch (where each row is used)

- **Stay lemma** [L-13, L-24; THM4 Lemma 3]. A round at $\varphi$ started at $z$ has a path constantly equal to $z$ with
  probability at least $1-(B+3)\{1-q_\varphi(z)\}/q_\varphi(z)$. Each step $P$ is $q_\varphi$-reversible, so
  $q_\varphi(z)P(z,y)\le q_\varphi(y)$. The $p$ Gibbs steps move to the **distinct** models $z\triangle\{j\}$, so together
  they cost one unit $\{1-q_\varphi(z)\}/q_\varphi(z)$; each of the other $B+2$ steps costs at most one unit; first-exit union bound.
- **Marks at $z$** [L-11, L-25]. $|o_j(z,1)-\mathbf 1\{j\in z\}|\le\delta_z$ for every $j$.
- **(1)** [L-12, L-14, L-15, L-22, L-23; (FK)]. Under $\bar\pi$ the state entering each measured round has law $\pi$
  (THM4 Lemma 4(a)). It differs from $z$ with probability $\delta_z$; if it equals $z$ the round leaves with probability at
  most $(B+3)\rho_z$; otherwise every mark is within $\delta_z$. So $\bar\pi(e)\le\delta_z+\pi(z)(B+3)\rho_z+\delta_z=(B+5)\delta_z$.
  (FK) with $g=e$ gives $\mathbb E_0[W_r\bar e_r]=\bar\pi(e)$. Since $\bar e_r\in[0,1]$, $\bar e_r\le W_r\bar e_r+(1-W_r)^+$. Markov for the tail.
- **(2)** (the grid-free argument of the earlier departmental draft `smcthm/DRAFT.md` §2 at 7eda85a2, re-verified by both
  authors on the final Theorem 4). Put $a_t=q_{\xi_t}(z)$, $u_t(x)=q_{\xi_t}(x)/a_t$, $\mathsf D_t=W_{(t)}/a_t$. The evidence
  recursion gives $\mathsf D_{t+1}=\mathsf D_t\,\eta_t(h_{t+1})$ with $h_{t+1}(x)=e^{\Delta_{t+1}[d(x)-d(z)]}$, and
  $u_th_{t+1}=u_{t+1}$. By (FK), $\mathbb E_0(\mathsf D_t-\mathsf D_{t+1})^+\le\sum_x\{u_t(x)-u_{t+1}(x)\}^+$. For each $x$,
  $u_t(x)=u_0(x)^{1-\xi_t}u_T(x)^{\xi_t}$ is monotone in $t$, so the drops telescope:
  $\sum_t\mathbb E_0(\mathsf D_t-\mathsf D_{t+1})^+\le\sum_{x\ne z}\{u_0(x)-u_T(x)\}^+\le o_0(z)$. With $\mathsf D_0=1/a_0$:
  $\mathbb E_0(1-W_r)^+\le a_T\{(\rho_z-o_0)^++o_0\}=\pi(z)\max\{o_0,\rho_z\}$. No $T$, no $N$, no $M_n$.
- **(3)** as in `MERGED.md` P1–P5 (first-visit domination $\delta_z\le\pi/\pi(z)$, preserved by every later kernel); the
  second claim is (FK) with $g$ = "no visit".
- **(4)** [L-26]. $\pi(z)>1/2$ makes $z$ the $\succ$-largest model; $\widehat{\mathrm{HPM}}$ is the $\succ$-largest scored model.
- **(5)** [N5-a] Conditioning a probability on a set of mass $\pi(\mathcal T)$ moves it by at most $1-\pi(\mathcal T)$;
  $Z^{\rm list}=Z\,\pi(\mathcal T)$. Deterministic.

### 2.3 Assumptions of Theorem T and of its large-sample reading

| Item | Tag | Credibility |
|---|---|---|
| Valid data; exact arithmetic; ideal streams; exact block sampling; frozen calibration; uninterrupted run; guard (Corollary G only) | uses L-17, L-11, L-12, L-13, L-14, L-15, L-27 | passed rows (Theorem 4) |
| Multinomial resampling; independent moves; the moves; recording; scoring | uses L-22, L-23, L-24, L-25, L-26 | passed rows (Theorem 4) |
| $\Pi(z_n\mid D_n)\to1$ (only for the large-sample reading) | INPUT: conclusion of Theorem 2(b), Cor. 1, Thm M(iii) or Cor M1(ii)(b) | checked with those theorems |

**NEW rows, used by Theorem 5 only (Route F: properties of the code or design choices we control).** L-26 is not edited,
so Theorem 4 is not marked REVISIT.

| Row | Exact statement | Used in | Conformance (v3.1.1, to be re-read at the new tag) |
|---|---|---|---|
| **N5-a** top store and list outputs | The top store $\mathcal T\subseteq\mathcal S$ holds the top $40p+1$ distinct fresh-scored models in $\succ$-order, so $\widehat{\mathrm{HPM}}\in\mathcal T$. `pip_list`, `mpm_list`, `log_Z_list` are the exact renormalisation of $e^{F}$, $F=\log\varpi+\log m$, on $\mathcal T$. | T(5); Theorem S; (EV) | `v3_ledger.h` `TopStore`, `Ledger::top` (capacity $40p+1$, HPM order), `offer_stores`; `v3_run.R:233–268` |
| **N5-b** block tables scored | Every block submodel $U\subseteq C_b$ with $|U|\le K$ is scored in the final ledger. | SP-0 | `v3_core.cpp` `ingest_tables` (called in `cpp_final_run`); entries are skipped only for $|U|>K$ |
| **N5-c** occupied models scored | Every model a particle occupies, and every move candidate, is scored. | T(3) large-sample bullet; §5.1 ("visit $\Rightarrow$ scored") | `v3_engine.h` `eval` (one score event per evaluated model), start draws |
| **N5-d** searches | PathSearch and check (H) run after the islands, read no variate, and offer every model they score to the ledger and the stores. | Theorem S (SP-1); Theorem C2 | new code; design choice; conformance at the new tag |
| **N5-e** move count | $B_n\le16$. | every large-sample statement | `v3_preprocess.R` `v3_budgets` ($B=\min(\lfloor\sqrt n\rfloor,\lfloor\sqrt p\rfloor,16)$); `THM4.md` §1.3 |

No CHANGES to an existing row. Without N5-c the proved statement under a visiting majority would be
$\widehat{\mathrm{MPM}}=S_0$, and $\widehat{\mathrm{HPM}}=S_0$ on $\{S_0\in\mathcal S\}$.

### 2.4 What Theorem T leaves open
Whether $S_0$ is scored, and whether the shipped islands visit $S_0$. (An evidence estimate that stays away from zero
is *sufficient* for visits, not equivalent to them; the equivalent of a vanishing non-visit share is total-variation
accuracy of the particles' average law at the end of burn-in, `MERGED.md` Proposition 5.4(1).) The
shipped start law does not help in general: the measured $\pi_0(S_0)$ is $e^{-7}$ to $e^{-50}$ on shuffled columns, and
O1–O3 rule out an argument through local moves from A1–A7′ alone. The four routes address exactly these two gaps.

---

## 3. Route S: search-only (HPM route; list outputs)

### 3.1 Statement

**Search property (SP).** $P^*(S_0\in\mathcal S)\to1$, for the scored set $\mathcal S$ of the uninterrupted run.

**Theorem S.** Assume the hypotheses of Theorem 2(b) (rows L-01 to L-07, $1\le s_0\le s$, $C_\beta>C_{\rm sel}$), row N5-a
and (SP). For every calibration and all $N,R\ge1$, $T\ge1$, $L\ge0$, with probability tending to one in the uninterrupted run,
$$\widehat{\mathrm{HPM}}=S_0,\qquad \max_{j}\big|\mathrm{PIP}^{\rm list}_j-\mathbf 1\{j\in S_0\}\big|\le1-\Pi(S_0\mid D_n),\qquad \mathrm{MPM}^{\rm list}=S_0,\qquad \Pi(S_0\mid D_n)\le\frac{Z^{\rm list}}{Z}\le1 .$$
(The two numerical inequalities hold surely on $\{S_0\in\mathcal T\}$; the two model identities also use $\Pi(S_0\mid D_n)>1/2$.)
Hence the list inclusion errors and $|Z^{\rm list}/Z-1|$ are $O_P(r_n)$. Delivered version: Corollary G, i.e.
$P^*(C_n,\ \widehat{\mathrm{HPM}}\ne S_0)\to0$ and likewise for the list outputs.
**Covers:** $\widehat{\mathrm{HPM}}$, `pip_list`, `mpm_list`, `log_Z_list`, in the regime of Theorem 2(b).
**Does not cover** the primary $\widehat{\mathrm{PIP}}_j$, $\widehat{\mathrm{MPM}}$, $\hat Z$. The particles play no role in
this theorem: `mpm_list` $=S_0$ is the best-model statement relabelled, not the MPM route through the PIPs.

**When (SP) holds.**
- **SP-0 (shipped engine, no change; row N5-b).** If $S_0$ lies inside one block of the partition, in particular if
  $s_0=1$, then $S_0$ is a block-table model and is scored. So Theorem S already holds for the unmodified engine in that
  case, for every partition and budget. This covers the equicorrelated arm.
- **SP-1 (forward path; the proposed addition; row N5-d).** *PathSearch* is **forward least squares** (not
  correlation-ranked matching pursuit), on the standardised data, reading no random number: $F^{(0)}=\emptyset$; for
  $k=1,\dots,k_n$ add the predictor with the largest drop of the residual sum of squares (skip a predictor whose
  residualised column is zero); refit least squares on $F^{(k)}$; order $F^{(k)}$ by decreasing $|t|$-statistic and
  **score** its nested prefixes with the exact scorer. The path runs **at most** $k_n=K$ steps (the whole feasible path),
  which is what the proof uses; it stops, keeping all scored prefixes, when no eligible column remains. Before $S_0$ is
  covered, the A7⁺(a) floor guarantees an eligible true column.
  **Proposition SP-1.** Assume A1–A6, $1\le s_0\le s$, and
  - **A7⁺(a):** the floor of A7′(a) for every $J$ outside $S_0$ with $|J|\le k'_1:=\max\{j_0,\min(p,k'_{\rm fix})\}$, where
    $$k_{\rm stage}=\Big\lceil\frac{4s}{\varphi^2}\log\frac{4s^2}{\varphi^2}\Big\rceil,\qquad k'_{\rm fix}=s\,k_{\rm stage};$$
  - A7′(b) with $C_\beta>\max\{C_{\rm sel},C_{\rm path}(s,\varphi)\}$.
  Then (SP) holds. **No bound on the dynamic range $b_{\max}/b_{\min}$ is assumed**, so Theorem S holds in the full regime of
  Theorem 2(b), threshold-scale effects included, subject to the wider floor and the larger constant $C_\beta$ below. The price is the window: the NEW assumption A7⁺(a) remains and is **wider** than in round 1
  ($k'_{\rm fix}=s\,k_{\rm stage}$ nulls). The window $k'_1$ depends on $A$ only through $j_0$, the window Theorem 2(b) already
  uses; $C_{\rm path}$ does not depend on $A$ (§3.3).
  *Remark ($D$-version).* If $b_{\max}\le D\,b_{\min}$ for a known fixed $D$, the one-pass argument of round 1 gives the
  window $k_{\rm fix}=\lceil(4s/\varphi^2)\log(4s^2D^2/\varphi^2)\rceil$, which is smaller than $k'_{\rm fix}$ when $D$ is moderate
  (not for every $D$), with a smaller constant then. Under Corollary 1 (fixed
  standardised effects, $b_{\min}\ge\underline b$) this holds with $D=\sqrt{\bar\kappa}/(\varphi\underline b)$, by A6 and A7′(a).
- **SP-2 (variants; alternatives for the phase-1 provers, not on the recommended path).**
  (a) Orthogonal matching pursuit with Zhang (2011, Theorem 2.1). The theorem is an $\ell_2$ bound under a sparse
  eigenvalue floor over **all** supports of the stated size, with a ratio $\rho_+/\rho_-$. Support inclusion needs one more
  step, which is ours: $\sqrt6\,\epsilon_s/\rho_-(s)<\min_{j\in S_0}|\beta_j|$, with the scales matched to the unnormalised objective.
  (b) Square-root lasso ranking with nested prefixes, under the restricted eigenvalue condition RE$(s,\bar c)$,
  $\bar c=(c+1)/(c-1)$ for the penalty multiplier $c>1$ ($\bar c=3$ only at $c=2$) (Bickel–Ritov–Tsybakov 2009;
  Belloni–Chernozhukov–Wang 2011, Theorem 1). The nested-prefix ranking and the step from the population floor to the
  sample RE are ours. It needs a beta-min constant larger than $C_{\rm sel}$, so it certifies nothing at S1's multipliers.
  (c) A branching residual screen under a bounded population spectrum $\lambda_{\max}(\operatorname{Corr}x)\le\Lambda$. Fan–Lv
  (2008, Condition 4 with $\tau=0$) supports the **form** of the spectrum condition only; the paper has no theorem for a
  residual screen, so the proof is internal. It holds for S1 ($\Lambda\le4$) and **fails** for the equicorrelated arm
  ($\Lambda\to\infty$; there SP-0 applies).

### 3.2 Assumptions

| Assumption | Tag | Three tests | Our designs |
|---|---|---|---|
| A1–A6, A7′(a),(b) with $C_\beta>C_{\rm sel}$ | uses L-01 to L-07 (through Theorem 2(b)) | accepted for Theorem 2 | S1: every design row holds; the beta-min constant does **not** (multiplier $<6$) at any $n$. Equicorrelated arm: holds by construction. |
| A7⁺(a): the A7′(a) floor on the wider fixed window $k'_1$ | **NEW** (L-07 unchanged). A **population** floor, like L-07(a) | **Literature: passed** through `CITE_VERIFY.md` item 2 (Yang–Wainwright–Jordan 2016, Assumption B, RE$(Ks^*)$) and item 4 (Song–Liang 2023, A1(3)), both VERIFIED and **stronger**: a fixed floor on all supports up to a fixed multiple of the true size, respectively up to a growing size, not anchored at $S_0$. Item 1 (Zhang 2011): VERIFIED, form match, stronger. Item 3 (Narisetty–He, Condition 4.5): confirmed **not a match**. Item 4 covers every fixed window, hence ours on $k'_1$; item 2 backs the type (a fixed multiple of the true size). Song–Liang's floor is on the unstandardised Gram matrix of bounded columns: same type, not an equivalence. (The verifier points to Narisetty–He Condition 4.4 as a closer combined floor and beta-min match; not read line by line.) | Both designs have the floor on every window, with $\varphi^2=0.25$ and $1-\rho_X$. |
| $C_\beta>C_{\rm path}(s,\varphi)$ | uses L-07(b) (the row names only $C_\beta$; the quantifier is in the theorem) | same form as Theorem 2(b); a worst-case proof constant, **far larger** than $C_{\rm sel}$ (below) | S1 is below it, as it is below $C_{\rm sel}$. Fixed effects (Corollary 1): holds from some $n$ on, so the constant is immaterial only there. |
| Rows N5-a, N5-b, N5-d | **NEW**, Route F | properties of the code and of the added search | — |

**Orders of magnitude at S1's constants** ($s=10$, $\varphi^2=0.25$; sketch level, **not line-checked**).

| Quantity | Value | Compare |
|---|---|---|
| $C_{\rm sel}(s,A)$ (Theorem 2(b)) | about 106 ($A=1$) | S1's multiplier: under 6 |
| $C_{\rm cert}/\varphi$ (Theorem C2, $u=16$) | about 19 | below $C_{\rm sel}$: no strengthening |
| $k_{\rm fix}$ ($D$-version, $D=1.5$) | 1,311 nulls | $j_0=31$ ($A=1$) |
| $k'_{\rm fix}=s\,k_{\rm stage}$ (peeled, no $D$) | $10\times1{,}181=11{,}810$ nulls | $j_0=31$ |
| $C_{\rm path}$, $D$-version | about $4\times10^3$ | about 40 times $C_{\rm sel}$ |
| $C_{\rm path}$, peeled | about $1.3\times10^4$ | about 125 times $C_{\rm sel}$ |

Here $C_{\rm path}\approx4\sqrt s\,\sqrt{2(k+s+1)}\big/\{(1-2^{-1/2})\varphi\}$ with $k$ the path window. So under Theorem 2(b) at
the threshold scale, route S needs a beta-min constant two orders of magnitude above Theorem 2(b)'s own, while Theorem C2
needs none beyond it. The worst-case guarantee also needs the feasible path to be long enough, $K\ge\min(p,k'_{\rm fix})$,
that is $n\ge2k'_{\rm fix}$ when $p$ is large. These are statements about the limit, like Theorem 2's own constant.

### 3.3 Proof sketch of SP-1 (peeling)
*Events.* Design event (A4, A7⁺(a); union over at most $p^{k'_{\rm fix}}$ sets): sample correlation matrices of $S_0\cup J$,
$|J|\le\min(p,k'_{\rm fix})$, have $\lambda_{\min}\ge\varphi^2/2$. Noise event (A1), on the **path window**: every
single-addition noise amplitude $|h_j^\top\varepsilon|$ ($h_j$ the normalised residualised column) is at most $\tau\sigma_*$,
$\tau^2=2(k'_{\rm fix}+s+1)\log(p\sqrt n)$. So $C_{\rm path}$ depends on $(s,\varphi)$ only, not on $A$ or $D$.
*One step.* Let $r(F)=\|(I-P_F)\mu\|^2$, $\mu$ the centred signal. While $F\not\supseteq S_0$ inside the window: (a)
$r(F)\ge(\varphi^2/2)\,n\sigma_*^2b_j^2(1-o(1))$ for every missing true $j$ (floor); (b) some missing true predictor has
signal amplitude at least $\sqrt{\varphi^2r(F)/(2s)}$ (Schur complement and the floor); (c) the selected predictor, true or
not, has signal amplitude at least that minus $2\tau\sigma_*$, so it removes at least the fraction $\varphi^2/(4s)$ of
$r(F)$ once $C_{\rm path}$ is large enough (the lower bound in (a) with $b_j\ge b_{\min}$ dominates $\tau^2\sigma_*^2$).
*Peeling.* Order the true predictors $b_{j_1}\ge\dots\ge b_{j_{s_0}}$. Induction on $m$: $F^{(mk_{\rm stage})}\supseteq\{j_1,\dots,j_m\}$.
Once $\{j_1,\dots,j_m\}\subseteq F$, only smaller effects remain, so $r(F)\le s^2n\sigma_*^2b_{j_{m+1}}^2(1+o(1))$. While
$j_{m+1}\notin F$, (a) gives $r(F)\ge(\varphi^2/2)n\sigma_*^2b_{j_{m+1}}^2(1-o(1))$, and each step multiplies $r(F)$ by at most
$1-\varphi^2/(4s)$. After $k_{\rm stage}$ steps without $j_{m+1}$ the two bounds contradict each other. Hence
$F^{(k)}\supseteq S_0$ for some $k\le k'_{\rm fix}$ (for $p<k'_{\rm fix}$ the path runs through the whole feasible set).
*Ranking.* On that $F^{(k)}$ the true $|t|$-statistics (common residual scale) exceed every null one (beta-min against
$\tau$), so the prefix of length $s_0$ is $S_0$: scored. Only fixed-size windows are used; the selected predictor may be
any of the $p$, and the new set stays in the window. A5 enters only through Theorem 2. Theorem T(4),(5) then give
Theorem S. (Peeling induction checked step by step by the council seat CN and the judge; one-step sketch verified by
Astra; constants not line-checked.)

### 3.4 Code change and cost
**None to the SMC sampler:** `pip_primary`, `mpm`, `log_Z` are bit-identical, because the search reads no uniform and
alters no particle, weight, recording or evidence factor. It is an **additive deterministic scoring step**.
- *Fields that change* for a run that completes: `hpm`, `hpm_F`, the provenance of the best model, `near_ties`, the top
  store, the list fields, flag E1 and hence `checks_passed_final`, and `local_certified`.
- *Placement.* In the engine, PathSearch runs after the islands and **before** the final local search, so that the final
  local search starts from a best model that already includes the path models (LS0 always starts from the start mode,
  whatever the search finds). Like every search it is followed by a
  guard checkpoint (L-27). A run that would have completed can therefore stop at the new checkpoint and return no output,
  as already happens for LS0. Alternatively the search runs as unguarded post-processing of a completed fit; then the
  dependent fields and flags above are recomputed, and the augmented outputs are labelled as such. Both are covered by
  the theorem (uninterrupted run) and by Corollary G.
- *Cost.* At most $K$ steps (the path stops, keeping all scored prefixes, when no eligible column remains; the figures
  below are upper bounds). Each step needs one pass over the $n\times p$ matrix: with a running Gram–Schmidt vector $q_k$, one
  product $X^\top q_k$ updates the $p$ residual norms and residual correlations in $O(p)$ extra memory. Then $K$ refits and
  at most $K(K+1)/2$ new prefix scores of models of size up to $K$. At $p=10^6$, $n=500$: $K=250$ passes over a dense
  4 GB matrix (about 1 TB of memory traffic, about $2.5\times10^{11}$ flops) and up to 31,375 scores. At $n=1000$,
  $p=5000$: $K=500$, up to 125,250 scores. **The fraction of a run is not measured and is left open.**
- *Risk.* Low for correctness (a deterministic routine); the cost at $p=10^6$ and the guard interaction are open.

### 3.5 Ramifications
- **Theorem 4: none.** No row text changes; the NEW rows belong to Theorem 5. The new tag needs a **diff audit of every
  Theorem 4 row**, not only L-26 and L-27.
- **Theorems 1–3: none.**
- **Simulations.** The primary outputs of stored fits stand. The changed fields can be recomputed without a sampler rerun
  **only where the archive holds** the original top store, the column map and reproducible data and scorer for each fit.
  What the authors read:
  - *S1/S2.* The records keep the seeds, the primary `pip` and the **top 50** models of the store; the full store of
    $40p+1$ models is transient and never saved (Astra, in the Engineering S1/S2 fit writer). So an exact recomputation
    of the list fields needs a separate archive of full stores or a sampler replay whenever the truncation to 50 binds.
    (AG-M), (AG-P), (EV) with the **stored** best model use saved fields directly.
  - *Visit grid.* Full fit objects on scratch only. The committed rows give (AG-M) and (EV) at the stored best model, and
    (AG-P) only where it equals the simulation truth; otherwise (AG-P) needs the PIP vector of the scratch fit (or a saved
    HPM-relative maximum error). They do not hold the store.
  - *1M.* Not checked. A standalone search on stored 1M data is not a validated port.

---

## 4. Route C: certificate (checks on the outputs; SMC sampler unchanged)

### 4.1 Statements

All checks are read with the **post-closure** best model $\widehat{\mathrm{HPM}}$ (after check (H) below, when it is run).

**The checks, and what each one covers.**
- **(AG-M)** $\widehat{\mathrm{MPM}}=\widehat{\mathrm{HPM}}$. Covers the median model **only** (agreement of the models allows
  every inclusion estimate to sit near $1/2$).
- **(AG-P)** $\hat D:=\max_j|\widehat{\mathrm{PIP}}_j-\mathbf 1\{j\in\widehat{\mathrm{HPM}}\}|\le t_n$. Covers the primary inclusion
  estimates; consistency needs $t_n\to0$.
- **(EV)** $|\hat Z/\gamma(\widehat{\mathrm{HPM}})-1|\le t_n$. Covers the primary evidence. (`log_Z` and `hpm_F` are on the same
  scale: both use the normalised prior; council source check.)

**Theorem C1 (joint false-pass bounds).** Under the hypotheses of Theorem S, for every calibration, all $N,R,T,L$, and
every sequence $t_n\ge0$, in the uninterrupted run:
$$P^*\big(\text{(AG-M) passes},\ \widehat{\mathrm{MPM}}\ne S_0\big)\to0,\qquad P^*\Big(\text{(AG-P) passes},\ \max_j\big|\widehat{\mathrm{PIP}}_j-\mathbf 1\{j\in S_0\}\big|>t_n\Big)\to0,$$
$$P^*\Big(\text{(EV) passes},\ \big|\hat Z/Z-1\big|>t_n+1-\Pi(S_0\mid D_n)\Big)\to0 .$$
*Proof.* Each event is contained in $\{\widehat{\mathrm{HPM}}\ne S_0\}$: on $\{\widehat{\mathrm{HPM}}=S_0\}$ the first two are
empty, and $\hat Z/Z=\pi(S_0)\,\hat Z/\gamma(S_0)$ gives the third. $\square$ Delivered version: Corollary G.

**Corollary C1′ (conditional reading; needs an empirical input).** For each check,
$$P^*(\text{wrong}\mid\text{pass})\le\frac{P^*(\widehat{\mathrm{HPM}}\ne S_0)}{P^*(\text{pass})} .$$
So "a run that passes is right, with probability tending to one" holds **if** $\liminf_nP^*(\text{pass})>0$. That is not
proved for the shipped sampler. It is an empirical input of the same kind as route V's conditions: the pass frequency
must be measured. Theorem C1 itself is true for a check that rarely passes; it then says little.
For (EV) the tolerance $t_n+1-\Pi(S_0\mid D_n)$ is random; with a deterministic tolerance $t_n+Kr_n$ the numerator gains
$P^*(1-\Pi(S_0\mid D_n)>Kr_n)$. *Without (SP)* (Theorem C2 below) the unconditional accuracy of $\widehat{\mathrm{HPM}}$ is not
available, and the bound is
$$P^*\big(\text{wrong}\mid\text{(H) and the check pass}\big)\le\frac{P^*\big(\text{(H) passes},\ \widehat{\mathrm{HPM}}^{\rm after\ closure}\ne S_0\big)}{P^*\big(\text{(H) and the check pass}\big)} .$$

**Check (H): a certificate for the best model that needs no search theorem.** Fix a cap $u$ (e.g. 16). Take a scored
model $\hat S$: by default the best scored model after all searches, and the endpoints of the final local search and of
LS0. (H1) $|\hat S|\le u$. (H2) *Add-stationary:* $\gamma(\hat S\cup\{j\})\le\gamma(\hat S)$ for every feasible $j\notin\hat S$.
If (H1) and (H2) hold, run the **subset closure** (H3): score every subset of $\hat S$ and offer it to the ledger and the
stores (row N5-d). (H3) is a search, not a pass condition. The check **passes** when (H1) and (H2) hold at $\hat S$.

**Theorem C2.** Assume A1–A6, $1\le s_0\le s$, A7′(a) on the window $\max\{j_0,u\}$, A7′(b) with
$C_\beta>\max\{C_{\rm sel},C_{\rm cert}(s,u)/\varphi\}$ for a constant $C_{\rm cert}$ (the sketch gives any
$C_{\rm cert}>\sqrt{2(u+s+1)}+2$; not line-checked), and row N5-d. Then, with **no** search property assumed, for any
add-stationary scored model $\hat S$ of size at most $u$, in the uninterrupted run,
$$P^*\Big(\text{(H1), (H2) hold at }\hat S,\ \ \widehat{\mathrm{HPM}}^{\rm after\ closure}\ne S_0\Big)\to0 .$$
*Converse (joint form).* $P^*\big(\hat S=S_0,\ s_0\le u,\ \text{(H) fails}\big)\to0$.
Hence Theorem C1 and Corollary C1′ hold with "(H) passes and" added to each event, without (SP).
*Notes.* For $u<s_0$ a pass at the true model is impossible. The pair trap of O2, $S_0\cup\{j,k\}$, is now **repaired** by
the closure instead of being counted as a failure.

**Diagnostics that explain a pass (from Theorem T; reported, not assumed).** On $\{\widehat{\mathrm{HPM}}=S_0\}$ the
observable ratio $\hat\rho_r:=\hat Z_r/\gamma(\widehat{\mathrm{HPM}})$ equals $W_r/\pi(S_0)$. So, by T(1), for fixed $a,\theta>0$
and $B_n\le16$: $P^*(\widehat{\mathrm{HPM}}=S_0,\ \min_r\hat\rho_r\ge a,\ D>\theta)\to0$ (the conditional bound is
$(B+5)\delta/\{a(1-\delta)\theta\}$, with no independence between islands). By T(3),
$P^*(b_n\le\tfrac12-\epsilon,\ \widehat{\mathrm{MPM}}\neq S_0)\to0$. Evidence that does not collapse, or a visiting majority,
is a sufficient event for (AG-M) under concentration; it says nothing about (H) or (EV).
If $S_0$ was never scored, $\hat\rho_r$ says nothing: a run stuck in a local region can have $\hat Z_r\approx\gamma(\widehat{\mathrm{HPM}})\ll Z$.
That is why (i) "$S_0$ is scored" must come from the search or from (H), never from the evidence.
Statements about islands are for all islands of a run, or for a fixed number of them; picking one certified island
out of a growing number is not covered.

### 4.2 Assumptions

| Assumption | Tag | Three tests | Our designs |
|---|---|---|---|
| Theorem C1: those of Theorem S | as §3.2 | as §3.2 | as §3.2 |
| Theorem C2: A7′(a) on $\max\{j_0,u\}$ | **NEW** only if $u>j_0$; a population floor | **Literature: passed** as for A7⁺(a) (§3.2): item 4 covers every fixed window, hence $\max\{j_0,u\}$; item 2 backs the type (a fixed multiple of the true size) | hold on every window |
| Theorem C2: $C_\beta>C_{\rm cert}/\varphi$ | uses L-07(b) | same form; $C_{\rm cert}/\varphi<C_{\rm sel}$ whenever $\varphi\ge C_{\rm cert}/C_{\rm sel}$ (about $0.09$ at $u=16$, $s=10$), so **no constant beyond Theorem 2(b)'s** | S1 below $C_{\rm sel}$ in any case |
| Row N5-d | **NEW**, Route F | design of the added check | — |
| Corollary C1′: $\liminf_nP^*(\text{pass})>0$ | **NEW, Empirical**, only for the conditional reading | not proved; measured pass frequency per cell (§5.4) | to be measured |
| The checks themselves | observed on the run | not assumptions | — |

The joint statements (Theorems C1, C2) have no empirical premise. The conditional reading has one.

### 4.3 Proof sketch of Theorem C2
**Lemma C.** With probability tending to one, every $S$ with $|S\setminus S_0|\le u$ and $S\not\supseteq S_0$ has a
$j\in S_0\setminus S$ with $\gamma(S\cup\{j\})>\gamma(S)$ (uniformly over the window). With $G$ the residual Gram matrix
of the missing true columns $M=S_0\setminus S$, $\max_j|(G\beta)_j|\ge\lambda_{\min}(G)\|\beta_M\|_2/\sqrt{|M|}$; dividing by the
largest residual column norm, the best missing true predictor has signal amplitude at least
$(1-o(1))\varphi^2\sqrt n\,\sigma_*b_{\min}$ (hence the factor $\varphi^2b_{\min}$; no dynamic range is used). The noise
amplitude is at most $\sigma_*\sqrt{2(u+s+1)\log(p\sqrt n)}$, uniformly on the window. *Link to the exact score.* In
noise units the residual sum of squares of $S$ is at most $n+r(S)/\sigma_*^2+o(n)$ (A6 and Gaussian control of the
cross terms). If $r(S)\le n\sigma_*^2$ the gain of the **fit factor** $(2b_0+Q_S)^{-\nu}$, in logs, is at least
$\{\tfrac14(C_{\rm cert}-\sqrt{2(u+s+1)})^2-o(1)\}\log(p\sqrt n)$; if $r(S)>n\sigma_*^2$ the amplitude bound of order
$\sqrt{r(S)}$ of §3.3(b) makes it of order $n$. This is before the price of the addition is subtracted. The method's $Q_S$
differs from the least-squares residual by $O(1)$ on these windows (Gram eigenvalues of order $n$); the $2b_0$ term costs
$O_P(1)$ after conversion from the standardised response to noise units (A6); and
$\det(I+G_S)/\det H_S=(n+1)^{-|S|}(1+O(1/n))$. So the price of one addition is $\log(2p)+\tfrac12\log(n+1)+O(1)$. The margin
is positive for $C_{\rm cert}>\sqrt{2(u+s+1)}+2$ and large $n$.
*Then:* (H1)+(H2) and Lemma C give $\hat S\supseteq S_0$. The closure scores every subset of $\hat S$, so $S_0\in\mathcal S$.
With probability tending to one $S_0$ is the $\succ$-largest model (Theorem 2(b)), so the post-closure best model is $S_0$
(T(4)). *Converse:* at $\hat S=S_0$ with $s_0\le u$, (H1) holds, and (H2) holds when $\pi(S_0)>1/2$, since
$\gamma(S_0\cup\{j\})\le Z\delta_{S_0}<\gamma(S_0)$.

### 4.4 Code change and cost
**None to the SMC sampler** (primary outputs bit-identical). (AG-M), (AG-P), (EV) and $\hat\rho_r$ are computed from
existing outputs (`mpm`, `hpm`, `pip_primary`, $\log\hat Z_r$, the best score). Check (H) is an additive scoring step
(row N5-d):
- (H1) is tested **first**, before any subset is generated, so the $2^u$ cap also applies to calls that fail.
- (H2) is already known when the final local search or LS0 ended with `no_improvement` at $\hat S$: that scan scores
  every feasible addition (`v3_engine.h:394–414`), and the existing `local_certified` records it. Otherwise it costs $p$
  scores. Post-processing of a stored fit must re-check (H2) whenever the search ended at `move_limit`.
- (H3) costs $2^{|\hat S|}\le2^u$ scores per candidate ($65{,}536$ at $u=16$; the cost doubles with each unit of $u$).
- *Placement and fields.* As for PathSearch (§3.4): inside the guarded call each new search is followed by a checkpoint,
  and a completed run can become a no-output run; as post-processing, `hpm`, `hpm_F`, provenance, `near_ties`, the top
  store, the list fields, E1, `checks_passed_final` and `local_certified` are recomputed. `local_certified` keeps its shipped
  meaning: a complete scan of **flips and swaps** of the reported best model with no strict improvement
  (`v3_engine.h:370–419`, `v3_run.R:179–195`). So it is set to FALSE when no `no_improvement` scan of the final local
  search or of LS0 matches the **post-closure** best model; the (H2) result at the candidate $\hat S$ is stored in a
  separate field. No extra scan is needed.

### 4.5 Ramifications
Theorem 4: **none** (scoring only; reads no variate; diff audit of every Theorem 4 row at the new tag). Theorems 1–3:
none. Simulations: (AG-M), (AG-P), (EV) with the stored best model need only stored outputs; with the post-closure best
model, and for the list fields, the archive requirements of §3.5 apply.

---

## 5. Route V: visit condition (the round-1 proposal of `dept/theory-t5`, d529b1a8)

### 5.1 Statement
Theorem T(3),(4) is that proposal's Theorem 5(a),(b), for the uninterrupted run and $B_n\le16$: $D_n\le b_n+U_n$,
$U_n=o_P(1)$ under concentration; $P^*(b_n\le\tfrac12-\epsilon,\ \widehat{\mathrm{MPM}}\ne z_n)\to0$;
$P^*(z_n\text{ scored},\ \widehat{\mathrm{HPM}}\ne z_n)\to0$, and a visited model is scored (row N5-c).
Its corollaries add two conditions on the sampler at its shipped budgets:
- **(V½)** $P^*(C_n,\ b_n>\tfrac12-\epsilon)\to0$ for a fixed $\epsilon$ $\Rightarrow$ $P^*(C_n,\ \widehat{\mathrm{MPM}}\ne z_n\text{ or }\widehat{\mathrm{HPM}}\ne z_n)\to0$;
- **(V0)** $P^*(C_n,\ b_n>\varepsilon)\to0$ for every $\varepsilon$ $\Rightarrow$ $P^*(C_n,\ D_n>\varepsilon)\to0$.
**Covers** primary $\widehat{\mathrm{PIP}}$, $\widehat{\mathrm{MPM}}$, $\widehat{\mathrm{HPM}}$. Targets: $S_0$ (Theorem 2(b), with the
rate); $S_0^{\mathcal C}$ with fixed candidates (Thm M(iii) under A8(a),(b): consistency, **no rate**); $S_0^{\mathcal C}$ with
growing candidate sets (Cor M1(ii)(b) under its candidate-specific hypotheses, rate as stated there).
Both authors re-verified the statement and Proposition 5.4 (total variation; evidence; many particles). Corrections:
ledger tags must use the current rows (L-16, L-18 to L-21 were removed; independence is the optional clause of L-12);
in 5.4(2) "the evidence does not collapse" must mean a tight lower tail,
$\lim_{a\downarrow0}\limsup_nP^*(W_r<a)=0$; bounds on reported quantities are joint with completion (Corollary G), not conditional on it.

### 5.2 Assumptions
(V½), (V0): **NEW, Empirical** (gates E1, E2a, E2b of `MERGED.md` §5; 550 fits; batch A complete). No published theorem
gives them for this sampler. Proved sufficient conditions, from Theorem T: $o_0(z_n)\to0$ (T(2)); a tight lower tail of
$W_r$ (T(3), through $\mathbb E_0[W_rb_r]\le\delta_z$); $T_n(M_n-1)=o_P(N_n)$ (Theorem 4). Designs: the equicorrelated arm is
inside Theorem 2(b); S1 is below its constant. If (V½) or (V0) were adopted as assumed premises instead of
measurements, the protocol's hard stop applies: all 550 fits complete and every gate passed first.
The gates use the exact binomial interval "per Clopper–Pearson (1934), DOI 10.1093/biomet/26.4.404"; the verifier could
not reach the paper (sent to the owner, not yet read). Nothing headline rests on it.

### 5.3 Code change, ramifications
Sampler untouched; an output-neutral logger (built on `dept/theory-t5-exp`; its run log records the fixture test and the
bit-identity test passed for the $p=10^3$ cases and batch A complete; the other cases and the gates are still pending).
Theorem 4: none. Stored fits made without the logger have no $b_n$; they would need replays.

### 5.4 Position in the unified proposal
With S and C in place, (V½) and (V0) need not be assumptions of any theorem. But the visit share does **not** measure
the certificate: a visiting majority is a sufficient event for (AG-M) under concentration, so $b_n$ **explains** passes;
it does not count them, and it says nothing about (H) or (EV). The pass frequencies of (AG-M), (AG-P), (H) and (EV) are
measured directly, per cell, with completions and attempts both counted. If the owner prefers a corollary for the shipped
sampler whose conclusion carries no check on the run (still joint with completion, Corollary G), (V½) is the weakest
premise known, and it stays empirical.

---

## 6. Route A: anchored (engine options; each one separate)

**The anchor is a function of the data only.** $\hat A$ is the $\succ$-best model scored by deterministic, data-only
routines run **before any calibration stream is read**: PathSearch, and the shipped block tables if SP-0 is to be used.
Models inherited from pilot or diagnostic islands are excluded. The order of the calibration becomes
**search → anchored tables (A-tan) → pilot and grid → final run**: the whole calibration is redone under the new start
law, not only the tables. The anchor is kept in the final ledger. Then L-14's "data only" clause and `THM4.md` §3.12 hold
with $\hat A$ among the data-only objects.
**(SP$_{\rm pre}$):** $P^*(S_0\text{ is scored by these data-only routines})\to1$; SP-0, SP-1 or SP-2 give it when executed
there. (SP) for the run's whole scored set would not be enough. Under Theorem 2(b)'s hypotheses and
(SP$_{\rm pre}$), $P^*(\hat A=S_0)\to1$.
Options A-tan, A-mix (with $\eta_n\to0$) and A-ins then make all primary outputs and the evidence consistent, **for every
$N,R\ge1$, $T\ge1$, $L\ge0$ and every grid**, for the uninterrupted run and $B_n\le16$ (delivery: Corollary G). Option A-isl
proves less (§6.4). The Theorem 4 grading asked by the owner's addendum is in §10; no grade changed in round 2.

### 6.1 A-tan: tangent start law (anchored block tables)
**Change.** Replace the tables $r_b(U)=\mathrm{BF}(U)$ by $r^{\hat A}_b(U)=\gamma\big((\hat A\setminus C_b)\cup U\big)/\gamma(\hat A)$,
with size weights $\equiv1$: $\pi_0^{\hat A}(S)\propto\prod_br_b^{\hat A}(S\cap C_b)$, the product of the exact block
conditionals at the anchor. The backward sampler and the form of the moves are unchanged; $\gamma_0$, $d$, the initial
evidence scale and every temperature-dependent move probability are recomputed from the new tables.
**Feasibility (F):** $|\hat A|-|\hat A\cap C_b|+\min(|C_b|,K)\le K$ for every $b$ (positive start law on $\Omega$). With bounded
blocks and fixed $s$, (F) holds for all large $n$ on $\{\hat A=S_0\}$. If (F) fails the engine falls back to the shipped law,
and nothing below is claimed for that run.
**Lemma (tangent mass; any data, any partition, under (F)).** $\pi_0^{\hat A}(\hat A)\ge\exp(-\rho_{\hat A})$, so $o_0(\hat A)\le e^{\rho_{\hat A}}-1$.
*Proof.* The total weight relative to $\hat A$ is at most $\prod_b(1+\epsilon_b)\le e^{\sum_b\epsilon_b}$, and $\sum_b\epsilon_b$ is the
posterior mass of the single-block changes of $\hat A$ (distinct models) over $\pi(\hat A)$. $\square$
**Theorem A-tan.** For every valid data set and anchor with (F) and $\rho_{\hat A}\le1$:
$$\mathbb E_0D_r\le(B+5)\delta_{\hat A}+2\rho_{\hat A},\qquad \mathbb E_0|W_r-1|\le4\rho_{\hat A},\qquad \hat A\in\mathcal S .$$
Under Theorem 2(b)'s hypotheses and (SP$_{\rm pre}$): $\max_j|\widehat{\mathrm{PIP}}_j-\mathbf 1\{j\in S_0\}|=O_P(r_n)$, $|\hat Z/Z-1|=O_P(r_n)$,
$P^*(\widehat{\mathrm{MPM}}=\widehat{\mathrm{HPM}}=S_0)\to1$. *Proof:* Theorem T(1),(2) with the lemma.
**Theorem 4: the statement changes form** (grade local, §10.1): $\gamma_0$ no longer carries $\varpi$; the tables are
block-specific; the start evidence scale is $\gamma(\hat A)\bar Z_0^{\hat A}$ in place of $m(\emptyset)\bar Z_0$, so Definition 1's
start value, (3.1)–(3.2) and $\zeta_t$ of Lemma 5 are rewritten.
**Code traps.** (i) An anchored entry scores the model $(\hat A\setminus C_b)\cup U$; the existing `ingest_tables` would attach
that score to $U$, so anchored entries need their own scored-model identities. (ii) `Start::comp` and the mode routine
assume $\log r_b(\emptyset)=0$; renormalise each block by $r^{\hat A}_b(\emptyset)$ or change the code. If the blocks are
renormalised, the constant $c=\prod_br^{\hat A}_b(\emptyset)$ must be kept in the absolute evidence scale
($\gamma(\hat A)\,c\,\bar Z_0$ of the normalised tables), or $d$ shifted by the compensating constant; otherwise the evidence
units are wrong. (iii) `log_gamma0` adds
the size prior `D->logprior`, which A-tan removes. (iv) The frozen anchor must be in the final ledger.
**Cost.** Same number of table entries; each scores a model with up to $|\hat A|$ more predictors. The estimate "2–6
times the table time" (not measured) **assumes Schur-complement reuse** of the anchor's factorisation across blocks;
without it the cost grows cubically in $|\hat A|+|U|$. If SP-0 supplies the anchor, the shipped tables are built first and
are part of the cost. The pilot and the grid are recomputed under the new start law. Side effect: the **lower bound** on
the start mass of the anchor does not depend on the column order or the partition (for a hypothetical exact mass
$\pi(\hat A)=0.37$ it is $e^{-\rho}\approx0.18$; list-based masses of stored fits are upper estimates and do not give this
bound); the start law itself still depends on the partition. **Validation:** by enumeration on small problems, against
the exact joint store of models and scores, the normaliser and the final evidence, not only the start frequencies.
Risk: moderate.

### 6.2 A-mix: atom-dominant mixture start law
**Change.** $\pi_0'=(1-\eta_n)\,\delta_{\hat A}+\eta_n\,\pi_0$ with a small defensive weight $\eta_n\to0$ (e.g. $\eta_n=r_n$);
start draws and independence proposals from $\pi_0'$. The tables are unchanged, but $\log\gamma_0$, the discrepancy
$d'=\log(\gamma/\pi_0')+\text{const}$, the initial evidence scale, and every intermediate target and move probability
(Gibbs odds, swap ratios, independence acceptance) are recomputed with $\pi_0'$. Needs $0<\eta_n<1$ (full support).
**Theorem A-mix.** $o_0(\hat A)\le\eta_n/(1-\eta_n)$, so for every valid data set
$\mathbb E_0D_r\le(B+5)\delta_{\hat A}+\max\{\eta_n/(1-\eta_n),\rho_{\hat A}\}$ and $\mathbb E_0|W_r-1|\le2\max\{\cdot\}$; same
large-sample conclusions, at rate $\max\{\eta_n,r_n\}$. *Fixed weight variant* (constant atom weight $1-\eta$): with
$a_t=q_{\xi_t}(\hat A)$, $F_0$ the start share at $\hat A$ and $o_1=(1-a_1)/a_1$,
$\mathbb E_0(1-W_r)^+\le(1-a_T)+a_T\,\mathbb E_0(1-F_0/a_0)^++a_T\,o_1$ (drop the last term if $T=1$), and
$o_1\le o_0^{1-\xi_1}\rho_{\hat A}^{\xi_1}$ (Hölder). So $N\to\infty$ together with a first tempering step with
$\xi_1\log(1/r_n)\to\infty$ **suffices**, with no condition on the later stages; necessity is not shown.
**Cost.** Not "a few lines". The audit list: the calibration (pilot and grid under $\pi_0'$); the start mode used by LS0;
the leader store ordered by $\log\gamma_0$; the intermediate odds; every acceptance ratio against $\pi_0'$. Then the port,
the validation and the full rerun, as for A-tan without the table rebuild. A tuning sequence $\eta_n$.
**Finite $n$.** The population starts almost entirely at one model; the rare defensive particles carry very large weights.

### 6.3 A-ins: exact-weight insertion at the last resampling
**Change.** Start law, grid, stages $1,\dots,T-1$ and all moves as shipped. At stage $T$, before resampling, the
unnormalised particle measure $H=\hat Z_{(T-1)}N^{-1}\sum_iG_T(X^i_{T-1})\delta_{X^i_{T-1}}$ is replaced by
$H^\dagger=\gamma(\hat A)\,\delta_{\hat A}+H|_{\Omega\setminus\{\hat A\}}$: every particle at $\hat A$ is removed and the exact
mass of $\hat A$ is inserted once. The island reports $\hat Z^\dagger_r=H^\dagger(1)$ and draws its $N$ parents from $H^\dagger/H^\dagger(1)$.
**Theorem A-ins.** For every valid data set, every frozen calibration and data-only anchor, all $N,R,T,L$:
$\mathbb E_0\hat Z^\dagger_r=Z$, $\mathbb E_0[\hat Z^\dagger_r\widehat{\mathrm{PIP}}{}^\dagger_{r,j}]=Z\,\mathrm{PIP}_j$, $W^\dagger_r\ge\pi(\hat A)$ surely,
$$\mathbb E_0|W^\dagger_r-1|\le2\delta_{\hat A},\qquad \mathbb E_0D^\dagger_r\le(B+6)\,\delta_{\hat A},\qquad \mathbb E_0\big[\eta_T(g)\big]\le\frac{\bar\pi(g)}{\pi(\hat A)}\ \text{ for every }g\ge0 .$$
Under Theorem 2(b)'s hypotheses and (SP$_{\rm pre}$): the same large-sample conclusions as A-tan, **with one particle and one island if desired**.
*Proof.* $\mathbb E_0H=Z\pi$ as measures (FK at stage $T-1$ with the weight $G_T$), so $\mathbb E_0H^\dagger=Z\pi$ for a frozen
anchor; $W^\dagger_r=\pi(\hat A)+H(\hat A^c)/Z$ with $\mathbb E_0H(\hat A^c)/Z=\delta_{\hat A}$; the terminal rounds are
unchanged, so $\mathbb E_0[W^\dagger_r\bar e_r]=\bar\pi(e)\le(B+5)\delta_{\hat A}$, and $\bar e_r\le W^\dagger_r\bar e_r+(1-W^\dagger_r)^+$. $\square$
The last display is non-asymptotic: whatever is negligible under the posterior is negligible in the report, with constant
$1/\pi(\hat A)$ in place of $M_n$. **Cost.** One comparison per parent, one extra resampling category, one score; the
Theorem 4 update is substantial (§10.1).
**Finite-$n$ risk of collapse onto the anchor (decision-relevant).** The resampling share of the anchor is exactly
$\pi(\hat A)\big/\{\pi(\hat A)+H(\hat A^c)/Z\}$. It is near one when the particle estimate of the remaining mass,
$H(\hat A^c)/Z$, is far below $\pi(\hat A)$; the measured evidence shortfalls suggest that this estimate can fall far below
its mean $\delta_{\hat A}$. (Being small relative to $\delta_{\hat A}$ is not enough when $\pi(\hat A)$ itself is tiny.) Almost
all parents are then at $\hat A$. If, in addition, the terminal rounds mix weakly away from $\hat A$, the reported inclusion
probabilities approach $\mathbf 1\{j\in\hat A\}$: they understate the posterior uncertainty, and they are wrong if
$\hat A\ne S_0$. Parent collapse alone does not imply this (with $p=1$ one exact Gibbs scan returns the exact inclusion
probability from any parent). The bounds above hold in expectation and do not exclude the risk on a single run. We make
no claim that another option behaves better at finite $n$; that is unproved.
Other risk: units (absolute mass $\gamma(\hat A)$ against the Bayes-factor scale). *Extension:* insert a frozen list of
models (constant $1/\pi(\text{list})$), which is the list estimate completed by the particles.

### 6.4 A-isl: one extra atom island, evidence-weighted pooling
**Change.** Add one one-stage island (index $0$) whose start law is $\eta_a\delta_{\hat A}+(1-\eta_a)\pi_0$, $0<\eta_a<1$; pool
the $R+1$ islands with weights $\hat Z_r$. The shipped islands stay bit-identical.
**Bound (derived here).** For every functional $h\ge0$ of the terminal record common to the islands, and every $\theta>0$,
$$\mathbb P_0\big(\hat h^w>\theta\big)\le e^{-N\eta_a/8}+\frac{2\sum_{r=0}^{R}\pi\mathbf K^{(r)}_T(h)}{\pi(\hat A)\,\theta},\qquad \hat h^w=\frac{\sum_{r=0}^R\hat Z_r\hat h_r}{\sum_{r=0}^R\hat Z_r},$$
where $\pi\mathbf K_T^{(r)}$ is island $r$'s own stationary terminal law (islands with different proposals have different
laws). *Proof.* The atom island has $W_0\ge\pi(\hat A)F_0/a$, $a=\pi_{0,\rm atom}(\hat A)\ge\eta_a$, $NF_0\sim\mathrm{Bin}(N,a)$; on
$\{F_0\ge a/2\}$ the pooled denominator is at least $\pi(\hat A)/2$; Markov on the summed weighted numerators, by (FK). $\square$
With $h=e$: when $N\eta_a\to\infty$ and $(B_n+5)(R+1)r_n\to0$, the **evidence-weighted** inclusion estimates and their
median model are consistent; the search gives $\widehat{\mathrm{HPM}}$.
**Does not prove** consistency of the plain pooled $\widehat{\mathrm{PIP}}_j$, nor of the pooled evidence (a shipped island's
$W_r$ can still collapse). **Dominated** by A-ins in strength, and it changes the reported estimator.
Its one advantage: additive, no rerun of the shipped islands.
*Source.* The island model is that of Vergé et al. (2015). That paper has **no** end-of-run $\hat Z_r$-weighted pooling of
independent islands (the verifier's finding); the pooling and the bound are derived here.

### 6.5 Assumptions of route A
Those of Theorem 2(b) and (SP$_{\rm pre}$) (so that the anchor is $S_0$), and $B_n\le16$; nothing else on the data. The
option itself is a design choice (Route F: an algorithm we control) and changes the ledger rows listed in §10. No
empirical premise.

---

## 7. Hybrids

- **H1 = Theorem T + S + C (+ V as explanation). SMC sampler untouched** (`pip_primary`, `mpm`, `log_Z` bit-identical);
  additive deterministic scoring steps in the engine or in post-processing. The zero-rerun baseline, where the archive
  allows (§3.5). Theorem S for $\widehat{\mathrm{HPM}}$ and the list outputs (proved by the search); Theorem C1 as joint
  false-pass bounds for the primary outputs; Theorem C2 as the version with no search assumption.
- **H2 = S + one of A-tan, A-mix, A-ins.** Unconditional for every primary output and the evidence. Needs the Theorem 4
  update of §10 and new runs. (S + A-isl covers only the evidence-weighted inclusion estimates.)
- **Zero-change corner.** If $S_0$ lies in one block (e.g. $s_0=1$), Theorem S holds for the unmodified code (SP-0), and
  (AG-M), (AG-P), (EV) are read from existing outputs.

---

## 8. Examined and not proposed

- **NEON, Candidate 2 (mixing on a truncated space, new swap kernel).** Rejected. The drift lemmas fail under a
  random-order sweep (the best missing predictor changes before its label is visited; swaps and independence moves
  introduce new deletable coordinates; the $1/d!$ ordering argument ignores interleaved additions). It also changes the
  target (cap $K$), which would reopen Theorems 1–3.
- **NEON, Candidate 3 (shipped start law concentrates under small coherence).** Not proved; regime (ii) fails as stated.
  Astra's counterexample: independent Gaussian columns, singleton blocks, $p=n$, $S_0=\{1,2\}$, $\beta_1=H$ large and
  fixed, $\beta_2$ at the threshold scale: the marginal Bayes factor of predictor 2 uses the response variance $1+H^2$, and
  $\pi_0(\{1,2\})/\pi_0(\{1\})\to0$ although A6 and Theorem 2(b) hold. The start form T(2) is the correct general statement:
  if $o_0(S_0)\to0$ the shipped sampler is consistent. That holds only in restricted designs, not in S1. For the example
  of singleton blocks with actives independent of nulls and detectable marginal signals, Fan–Song (2010, Corollary 1 and
  Theorem 3) give the population facts about marginal coefficients (their partial orthogonality is independence); the
  step from there to the marginal Bayes factor and the start law is ours.
- **NEON, Candidate 1 (block $C_1$ from a screening rule, fixed-weight mixture).** Its Lemmas 1.2, 1.3 and (H) are
  correct; its screening step is not as cited. Subsumed by A-mix (fixed-weight variant) with the first-step condition stated there.
- **Enumerating all models of size at most $s$** ($O(p^s)$ scores): correct, impractical.
- **Theorem 4 with $N\to\infty$:** needs $N\gg M_n$; not our regime.

---

## 9. Consistency with O1–O3 and the measured facts
No route asks local moves to **find** $S_0$ (O1), or a particle to leave a trap (O2: trapped particles are counted
through the posterior mass of the trap; the certificate's closure scores all subsets, not single deletions), or uses
marks away from $S_0$ (O3). Start mass $e^{-7}$–$e^{-50}$ and the plug-in value $M_n\approx2.5\times10^9$: never used.
$\Pi(S_0\mid D_n)\approx0.06$–$0.6$ (occupancy estimates and list-based upper estimates, not exact masses): all bounds are
uninformative at these sizes, by design of an asymptotic statement. Recovery 92–98% at $u\ge2$ is the rate of exact
recovery of the true model; it is **not** a measured pass frequency of any check. Those frequencies have to be measured
directly (§5.4).

---

## 10. Ramifications

### 10.1 Theorem 4 update, graded (owner's addendum). No grade changed in round 2 or round 3

| Route | (a) Grade | (b) Parts, lemmas, rows affected | (c) Effort | (d) New or changed assumptions | (e) Code, validation, reruns |
|---|---|---|---|---|---|
| S, C, V | **none** | no Theorem 4 row text changes; the NEW rows N5-a to N5-e belong to Theorem 5; diff audit of **every** Theorem 4 row at the new tag | 0 rounds | none in Theorem 4 | SMC sampler untouched; additive scoring steps (search, check (H)), in the guarded call (new checkpoints) or as post-processing; changed fields recomputed (§3.4); no sampler rerun **where the archive holds** the top store, column map and reproducible data and scorer (§3.5), replays otherwise; 1M: a standalone search is not a validated port |
| A-tan | **local** | **Statement form:** §1.1 and §1.3 ($\gamma_0$ without $\varpi$, block-specific tables, $d$, $M_n$ at the anchor, size weights 1), start evidence scale $\gamma(\hat A)\bar Z_0^{\hat A}$ in Definition 1, (3.1)–(3.2), $\zeta_t$ of Lemma 5. §3.1 Lemma P (positivity needs (F)); §3.2 Lemma 0 (restated for the new tables); §2.2 (M2), (C4) re-read, not changed; §3.3 Lemma 1(c) and §3.4 Lemma 2 (P1)–(P3) re-read; §3.5 Lemma 3 unchanged in form; §3.12 holds with the data-only anchor. Parts 1–3 and 5 keep their wording with the new $\pi_0$; part 4 through (P3) and the scoring row. Rows: L-13 and L-14 texts CHANGE (anchor and anchored tables among the frozen data-only objects); L-24, L-26 unchanged; conformance re-confirmed | phase 1: 1 round; phase 2: 1–2 rounds; 4–6 days | none on the data; changed rows by Route F (design) | data-only search first, then anchored tables, then the **whole calibration** (pilot, grid) redone; code traps of §6.1; table time "2–6 times" assumes Schur-complement reuse; validation by enumeration against the exact joint store, normaliser and final evidence; **full rerun** of S1/S2 (§10.3); 1M: separate port and conformance |
| A-mix | **local** | §1.1 ($\pi_0'$, $d'$, $M_n'$; $M_n'\le M_n/\eta_n$ is the worst-case replacement in the formulas, not a uniform loss); §3.1 Lemma P; §3.2 Lemma 0 (one more draw: the atom branch); §2.2 (C4); Lemma 1(c), Lemma 2 (P1)–(P3) re-read; Lemma 3 same form; §3.12 with the data-only anchor. Rows: L-13, L-14 CHANGE | phase 1: 1 round; phase 2: 1 round; 2–4 days | none on the data; $\eta_n$ a frozen setting | audit list of §6.2 (calibration, LS0 start mode, leader store by $\log\gamma_0$, intermediate odds, acceptance ratios against $\pi_0'$); validation: mixture frequencies against enumeration, detailed balance at each $q_t$, evidence units at $T=1$; **full rerun** of S1/S2; 1M port and conformance |
| A-ins | **substantial** | Statement: sampler step 2 at $t=T$, definition of $\hat Z_r$. Part 1: mean identities survive, **$0<W\le M_n$ fails**. Part 2: $V$ is no longer a bound ($T=1$, $\pi_0=\pi$: $M_n=1$, $V=0$, but $\operatorname{Var}W^\dagger=\pi(\hat A)\{1-\pi(\hat A)\}/N$); all tails re-derived. Part 3 constants; part 5(a) rates and 5(d) covariance; worst-case paragraph. §2.2 (M2), (C3), (C4) for the $(N+1)$-category ancestor draw at $t=T$; Lemma 2 (P2 at $t=T$), Lemmas 5–6 at $s=T$, Lemmas 8–10, Lemma 11, Lemma 12 (§3.12), §3.13 moment forms. Part 4 survives. Rows: L-22 CHANGES (last-stage evidence factor and ancestor law); L-14 CHANGES (anchor among the frozen data-only objects) | phase 1: 1–2 rounds; phase 2: 2–3 rounds; 7–10 days | none on the data; changed rows by Route F | about 50 lines in the island loop; exactness test by enumerating small samplers; **full rerun** of S1/S2; 1M port |
| A-isl | **substantial** (pooled statements) | Island-level parts 1–3 hold island by island (the atom island is inside the class of §3.14, with its own $T=1$, start law and $M_n$). Everything pooled changes: the pooled bound $W\le M_n$ and variance of parts 1–2, the pooled bounds of part 3, the draw count of part 4 and the joint limit of part 5(d) are restated; the $\hat Z_r$-weighted inclusion estimate is a new ratio estimator. Rows: L-13, L-14 CHANGE for the extra island; the reported pooled estimate is redefined | phase 1: 1–2 rounds; phase 2: 2 rounds; 6–8 days | none on the data | extra island and pooling code; shipped islands bit-identical, so **no rerun** of shipped outputs; one atom island per stored fit; needs archived per-island $\hat Z_r$ and $\widehat{\mathrm{PIP}}_{r,j}$; validation on tiny problems with a known posterior |

Scope note for column (e): Theorem 4 is about the reference engine v3.1.1 and explicitly excludes the separate 1M
implementation. Any claim for a changed 1M sampler needs its own port and conformance.

### 10.2 Theorems 1–3
None for any proposed route: the posterior, the model space and rows L-01 to L-10 are untouched. The NEW items (A7⁺(a),
the window of C2, rows N5-a to N5-e, the empirical input of Corollary C1′) are assumptions of Theorem 5 only.

### 10.3 Simulations
- **S, C:** no sampler rerun where the archive holds what §3.5 lists; replays otherwise. The pass frequencies of (AG-M),
  (AG-P), (H), (EV) are new numbers to compute, per cell.
- **V:** the 550-fit grid as planned; fits stored without the logger cannot supply $b_n$ without replays.
- **A-tan, A-mix, A-ins:** every primary output changes, so S1/S2 are rerun. The size of one pass of the shipped sampler,
  **measured** in the Engineering records (`reports/S1S2/final/runtime_S1_smcbvs_asi.tsv`, `runtime_S2_smcbvs_asi.tsv`;
  read by Astra, not re-read by the lead): 13,600 fits, about 3,280 fit core-hours (1,931 for the 1,600 S1 fits, 1,351 for
  the 12,000 S2 fits), about 6,580 billed core-hours (S1 part estimated from a sample of the rows). The harness's pre-run
  estimate was about 4,700 core-hours. The cost multiplier of a changed engine is **not measured**: each complete rerun
  should be budgeted against these units, and A-tan adds its table factor. The 1M engine needs its own port and validation.
- **A-isl:** shipped outputs stand; one extra island per fit.

---

## 11. Gain versus cost

| Route | What it proves | Defensibility | Theory cost | Code cost | Simulation cost |
|---|---|---|---|---|---|
| Theorem T | the transfer inequalities, any data | NEW Route-F rows N5-a, N5-c, N5-e only | 3–4 days (visit form drafted; start form re-verified) | none | none |
| S | $\widehat{\mathrm{HPM}}$, list PIPs, list MPM, list evidence: unconditional, **by the search, not by the particles** | A7⁺(a) on a window of $k'_{\rm fix}\approx1.2\times10^4$ nulls at S1's constants ($k_{\rm fix}\approx1{,}311$ in the $D$-version, $D=1.5$): literature passed (stronger verified floors), holds in our designs. No dynamic-range assumption. Beta-min constant $C_{\rm path}\approx1.3\times10^4$, about 125 times $C_{\rm sel}\approx106$ ($\approx4\times10^3$, about 40 times, in the $D$-version); immaterial only under Corollary 1. Not line-checked | SP-1: 5–7 days | PathSearch with path length $K$; SMC sampler untouched; changed fields recomputed; guard checkpoint or post-processing | S1/S2 records keep only the top 50 models: exact list updates need full stores or replays. Cost of the search at $p=10^6$ open |
| C | **joint false-pass bounds** for $\widehat{\mathrm{MPM}}$ (AG-M), the primary PIPs (AG-P, $t_n\to0$), the evidence (EV); best model without (SP) via (H) with closure | joint statements: no empirical premise; C2 needs no constant beyond Theorem 2(b)'s ($C_{\rm cert}/\varphi\approx19$). The conditional reading "a passing run is right" needs a measured pass frequency bounded below: **empirical** | Lemma C: 4–6 days; C1: immediate | check (H): up to $p+2^u$ scores per candidate, scoring only | pass frequencies to be measured per cell |
| V | meaning of "the particles found the model"; explains passes | (V½), (V0) empirical | written (round 1) | logger (built) | grid running |
| A-tan | everything, unconditional; a start-mass lower bound free of the column order | design choice; data-only anchor | 2–3 days + Theorem 4 local (4–6 days) | moderate to large: tables, code traps, whole calibration redone | full rerun (one S1/S2 pass of the shipped sampler measured at about 3,280 fit core-hours; multiplier of the changed engine not measured) + 1M port |
| A-mix | everything, unconditional | design choice; a tuning sequence $\eta_n$; near-degenerate start at finite $n$ | 1–2 days + Theorem 4 local (2–4 days) | moderate: the audit list of §6.2 | full rerun + 1M port |
| A-ins | everything, unconditional, any budget; non-asymptotic constant $1/\pi(\hat A)$ | design choice; finite-$n$ risk of collapse onto the anchor (remaining mass underestimated and weak terminal mixing) | 2–3 days + Theorem 4 substantial (7–10 days) | small in the island loop | full rerun + 1M port |

---

## 12. Recommendation

1. **Adopt H1 = Theorem T + S + C as Theorem 5, labelled the zero-rerun baseline.** SMC sampler untouched; additive
   deterministic scoring steps; Theorem 4 untouched.
   - *What it proves.* Every unconditional statement stands or falls with (SP). Under Theorem 2(b)'s hypotheses and (SP),
     the reported best model is $S_0$ and the list inclusion probabilities, list median model and list evidence are
     consistent at rate $r_n$, for every $N,R,T,L$. This is proved by the search and exact scoring, not by the particles;
     `mpm_list` $=S_0$ follows from $\widehat{\mathrm{HPM}}=S_0$.
   - *What it does not prove.* The PIP-based MPM route of the primary outputs is proved only conditionally: Theorem T
     (error at most $(B+5)\delta$ plus the evidence shortfall; at most the non-visit share plus $o_P(1)$) and Theorem C1
     (joint false-pass bounds). An engine option is the only route found to unconditional recovery of the primary PIPs
     and median model under Theorem 2(b)'s hypotheses and (SP$_{\rm pre}$), with no premise on start mass, budget or
     visits (§2.4, §8).
   - *Sampler-specific content.* Only Theorem T and the certificate. A referee will read Theorem S as a property of the
     search wrapper.
   - *Constants.* Under Theorem 2(b) at the threshold scale, Theorem C2 needs no constant beyond $C_{\rm sel}$ for
     $\varphi\gtrsim0.09$, while Theorem S needs $C_{\rm path}\gg C_{\rm sel}$ (§3.2). Theorem S's constant is immaterial only
     under Corollary 1 (fixed effects). So: state SP-0 for one-block truths; prove SP-1 by peeling for the full regime,
     with its window and constant printed; present Theorem C2 as the version with Theorem 2(b)'s own constant.
2. **Keep V as explanation, and measure the checks directly.** Let the 550-fit grid finish. Report, per cell, the pass
   frequencies of (AG-M), (AG-P), (H) and (EV), with completions and attempts counted, next to $b_n$ and $\hat\rho_r$.
3. **Engine options: the owner's decision, not needed for 1–2.** The trade-off, with no dominance claimed:
   - A-tan: Theorem 4 update local; no tuning weight; largest rebuild (tables, code traps, whole calibration);
   - A-mix: Theorem 4 update local; a tuning sequence $\eta_n$; near-degenerate start at finite $n$; moderate rebuild;
   - A-ins: strongest statement (any budget, evidence included, non-asymptotic constant); Theorem 4 update substantial;
     smallest code change; a finite-$n$ risk of collapse onto the anchor, when the remaining mass is underestimated and
     the terminal rounds mix weakly;
   - A-isl: dominated in strength; additive.
   All four need a full S1/S2 rerun except A-isl, and a 1M port.
4. **Owner decisions needed:** (i) whether the list outputs may carry the unconditional MPM statement, knowing it is the
   best-model statement relabelled; (ii) whether PathSearch and check (H) may be added as scoring-only steps, in the
   guarded call or as post-processing; (iii) whether to open an engine option at all; (iv) whether the certificate's
   conditional reading, which rests on a measured pass frequency, is acceptable.

---

## 13. Literature record (verdicts of `round1/CITE_VERIFY.md`; versions read are the arXiv ones)

Journal page and item numbers ("p. 2506", "II.1", "pp. 1710–1711") were **not** checked by the verifier; only the arXiv
versions below were read. All ten DOIs resolve to the stated references.

| # | Item (arXiv version read) | Used for | Verdict | Note |
|---|---|---|---|---|
| 1 | T. Zhang (2011), *IEEE Trans. Inform. Theory* 57(9), 6215–6221, DOI 10.1109/TIT.2011.2162263; arXiv:1005.2249v2, Theorem 2.1, eq. (5) | SP-2(a); form of A7⁺(a) | VERIFIED | form match, **stronger** (all $s$-sparse supports, a $\rho_+/\rho_-$ ratio). An $\ell_2$ bound: the beta-min step to support inclusion is ours |
| 2 | Yang, Wainwright, Jordan (2016), *Ann. Statist.* 44(6), 2497–2532, DOI 10.1214/15-AOS1417; arXiv:1505.07925v1, Assumption B, condition (8) | credibility of A7⁺(a) and of C2's window; form of beta-min | VERIFIED | floor: form match, **stronger** (all models up to $Ks^*$, plus a second condition SI). Beta-min: same order, constants not comparable |
| 3 | Narisetty, He (2014), *Ann. Statist.* 42(2), 789–817, DOI 10.1214/14-AOS1207; arXiv:1405.6545v1, Condition 4.5 | context only | VERIFIED: **not a match** | minimum nonzero eigenvalue, may shrink. (Condition 4.4 is suggested by the verifier as a closer match; not read line by line) |
| 4 | Song, Liang (2023), *Sci. China Math.* 66(2), 409–442, DOI 10.1007/s11425-020-1912-6; arXiv:1712.08964v2, A1(3) | credibility of A7⁺(a) and of C2's window | VERIFIED | form match, **stronger** (all subsets up to a diverging size); unstandardised Gram of bounded columns: same type, not an equivalence |
| 5 | Bickel, Ritov, Tsybakov (2009), *Ann. Statist.* 37(4), 1705–1732, DOI 10.1214/08-AOS620; arXiv:0801.1095v3, Assumption RE$(s,c_0)$, §3 | SP-2(b) | VERIFIED | a cone condition over all supports; **different** from our anchored floor |
| 6 | Belloni, Chernozhukov, Wang (2011), *Biometrika* 98(4), 791–806, DOI 10.1093/biomet/asr043; arXiv:1009.5689v5, Theorem 1 | SP-2(b) | VERIFIED, with a correction | cone constant $\bar c=(c+1)/(c-1)$, equal to 3 only at $c=2$; the ranking step is ours |
| 7 | Fan, Lv (2008), *J. R. Stat. Soc. B* 70(5), 849–911, DOI 10.1111/j.1467-9868.2008.00674.x; arXiv:math/0612857v2, Condition 4 | SP-2(c) | VERIFIED for the **form** of Condition 4 only | no theorem for a residual screen; that proof is internal |
| 8 | Fan, Song (2010), *Ann. Statist.* 38(6), 3567–3604, DOI 10.1214/10-AOS798; arXiv:0903.5255v5, Corollary 1, Theorem 3 | remark of §8 | VERIFIED (statements as cited) | partial orthogonality is independence; the step to the Bayes factor and start law is ours |
| 9 | Vergé, Dubarry, Del Moral, Moulines (2015), *Stat. Comput.* 25(2), 243–260, DOI 10.1007/s11222-013-9429-x; arXiv:1306.3911v1 | A-isl (island model only) | **NOT VERIFIED** for the pooling | no end-of-run evidence-weighted pooling of independent islands; derived in §6.4 |
| 10 | Clopper, Pearson (1934), *Biometrika* 26(4), 404–413, DOI 10.1093/biomet/26.4.404 | interval method of route V's gates | **UNREACHABLE** | sent to the owner, not yet read; nothing headline rests on it |

**What stands or falls with what.** Theorem T, Theorems C1 and C2 (proofs), Lemma C, SP-1 (proof) and route A rest on
no literature item. The **credibility** of A7⁺(a) and of C2's wider window rests on items 2 and 4 (item 1: form). SP-2(a)
rests on item 1, SP-2(b) on items 5–6, SP-2(c) on item 7 for the form only; none is on the recommended path. Items 8, 9,
10 back a remark, a non-recommended option and a gate method.

---

## 14. Disputed points
**Round 3: none.** Co-author sign-off (Astra, 2026-12-05, on the round-3 file): "AGREE. The round-3 proposal applies J2-1
as ruled in §1 and the summary table. Primary PIP consistency requires control of the move-count term and either the
evidence shortfall in T(1) or the non-visit share in T(3). The four requested wording changes are present. I found no
other substantive changes." Confirmed in Astra's closing message: "ROUND 3: AGREE. I checked §1 against the judge's
replacement and the aligned J1-2 row. The move count controls only its own term; T(1)'s evidence shortfall and T(3)'s
non-visit share are both explicit, with the rate qualified as ruled. I compared the full manuscript with signed round 2;
the four specified wording changes are present and no other substantive change appears."
The judge accepted the qualified J1-14(iii) in round 2 (`round2/JUDGE_RULINGS.md`).

**Round 2: none, and no J1 item is disputed.** Co-author sign-off (Astra, 2026-12-05, on the final round-2 file): "AGREE. All 15
required fixes are verified in the round-2 proposal. No disputed points remain." Confirmed in Astra's closing message:
"AGREE. I verified all fifteen J1 fixes against the round-2 manuscript, including the final flips-and-swaps/local_certified
correction in §4.4. No disputed points."

One judge instruction was qualified rather than applied literally, with both authors agreeing: J1-14(iii) asked for the
A-ins collapse to be stated concretely; §6.3 states it as a finite-$n$ **risk** with its two conditions (remaining mass
far below $\pi(\hat A)$, not merely below $\delta_{\hat A}$; weak terminal mixing), because parent collapse alone does not
imply collapsed inclusion estimates.

Open items that both authors flag (not disputes): the constants $k_{\rm fix}$, $k'_{\rm fix}$, $C_{\rm path}$, $C_{\rm cert}$
are checked as arithmetic on the sketches, not line-checked; SP-1 and Lemma C are verified as sketches only; item 10 of
§13 is unread and item 9 does not contain the pooling; the pass frequencies of the checks are unmeasured; the cost of
PathSearch at $p=10^6$ and the cost multiplier of every engine option are unmeasured; the 1M archive was not checked.
This section and the sign-off rows of §15 were written by the lead after the AGREE.

## 15. Verification record

| Claim | Lead | Astra | Council / judge (round 1) |
|---|---|---|---|
| Stay lemma; marks at $z$; $\bar\pi(e)\le(B+5)\delta$; T(1)–(5) | checked | checked | re-derived by all three seats; accepted |
| Tangent mass lemma; A-tan constants; A-mix; A-ins and the counterexample; A-isl bound for $h\ge0$ | checked | checked / proposed | accepted |
| Theorem 4 grades | drafted | verified | **stand** (none; local; local; substantial; substantial) |
| SP-1 by peeling (J1-6) | re-derived in round 2 | verified (floors and slack survive each phase; no $D$) | induction checked step by step (CN, judge) |
| Theorem C2 with closure as a search (J1-5) | re-derived in round 2 | verified | verified (CF, judge) |
| Constants $k_{\rm fix}$, $k'_{\rm fix}$, $C_{\rm path}$, $C_{\rm cert}$ | arithmetic redone; **not line-checked** | same values obtained independently (1,181; 11,810; 1,311; 13,281; 4,441; 18.7); **not line-checked** | arithmetic checked by the judge at sketch level |
| Source facts of rows N5-a to N5-c, N5-e | read in `v3_ledger.h`, `v3_core.cpp`, `v3_engine.h`, `v3_preprocess.R` | conformance checked | verified in source by the seats and the judge |
| All fifteen J1 fixes | applied | **AGREE, no disputed points (2026-12-05)** | round-2 judge: 14 resolved, J1-2 one sentence open (J2-1); qualified J1-14(iii) accepted |
| J2-1 and the four round-3 nitpicks | applied | **AGREE, no other substantive change (2026-12-05)** | to be checked in round 3 (J2-1 only) |
| Archive contents (§3.5) | S1/S2 harness and visit-grid writers read; 1M not checked | S1/S2 fit writer read: top 50 models saved, full store never saved | — |
| S1/S2 rerun size (§10.3) | harness pre-run estimate read (about 4,700 core-hours) | measured runtime tables read in the Engineering records (about 3,280 fit core-hours, about 6,580 billed) | — |
| A-ins collapse wording (J1-14) | drafted | qualified: resampling share exact; terminal mixing needed; $p=1$ example | judge asked for the statement |
