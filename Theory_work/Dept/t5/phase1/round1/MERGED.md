# Theorem 5, phase 1, round 1: merged proposal (Prover-F, from DRAFT_F and DRAFT_A)

Date 2026-12-05. Unified version. Statement, assumptions, proof sketch, empirical properties (final), open points.

## 0. Merge notes

**Choice.** A unified version. The two drafts agree on the theorem, on the assumption list (same eleven ledger rows,
same two NEW conditions, no CHANGES) and on the proof. The base text is DRAFT_F; the items below come from DRAFT_A.

| Item | From | In the merge |
|---|---|---|
| Transfer bound $D_n\le b_n+o_P(1)$; majority for the models; one scoring for the best model | both | Theorem 5 |
| Any-data form (a) with explicit constants; rate; sharpness remark; evidence form of the sufficient condition | F | Theorem 5(a), (b)4; Proposition 5.4(2); Remark R1 |
| Visiting conditions stated on **completed** fits $C_n$ (weaker than on launched runs) | A | (V½), (V0); Corollaries 5.1, 5.2 |
| Sharper budget bound with the factor $1-(1-1/N)^T$, capped at one | A | Proposition 5.4(3) |
| Right-sign finite-data certificate | A | Remark R5 (supplement; not measured by this grid) |
| Value of $C_{\rm sel}(1,1)$ and of the equicorrelated effect | A (checked by F against T03) | §5.1 |
| Observer validation against a reference trace | A | §5.2 |
| Regime certificate $\pi^{\rm ub}$; instrument check on the control; first-visit curve | F | §5.3–5.5 |
| One exceedance at most per cell, exact binomial bound, every attempt in the denominator | both | §5.4 |

**Conflicts and how they were resolved.**
1. *Which fits can count against a gate.* A applies the $0.45$ and $0.05$ gates to every fit of every cell. F counts a
   fit only if the target is not *proved* to hold less than a fixed share of the posterior. **Resolved for F's
   certificate.** Reason: the two conditions are assumed only where the posterior concentrates. A fit in which a scored
   model beats $S_0$ fails A's gate whatever the sampler does (all 11 stored failures are of this kind), and a few such
   fits per cell would fail a gate for a statistical reason. The certificate is deterministic and can only remove fits
   that are provably outside the premise; it never removes a fit because the sampler failed. The unconditional counts
   of A are still reported.
2. *Where the $0.05$ gate applies.* A: every cell. F: the equicorrelated arm only. **Resolved:** a gate in the
   equicorrelated arm (inside the premise) and a gate in the main arm restricted to fits whose target may hold at
   least half the posterior mass (E2b). This keeps A's wish for evidence at the main design without testing discovery
   where even an exact sampler cannot show it.
3. *Control arm.* A: report, no direction. F: an instrument check with a pass rule. **Resolved:** F's check (C0); it
   guards the logger and no assumption depends on it.
4. *Launched or completed.* F stated (V½), (V0) on launched runs; A stated (V½) on completed fits. **Resolved for A:**
   both on completed fits, which is weaker and is what the log observes.
5. *Check schedule.* F allowed round-end logging as a fallback. A requires every accepted state change.
   **Resolved for A:** one schedule, every accepted change, so that the numbers are comparable across cells.

---

## 1. Setting and notation

**The algorithm** is the one defined in Theorem 4 (`THM4.md` §1.1–1.4, Definition 1; v3.1.1), under its idealisations
and conventions (ledger rows L-11 to L-21). Nothing is added to it.
- Valid data; capped model space $\Omega$ on the retained predictors; exact posterior $\pi(S)=\Pi(S\mid D_n)>0$ on
  $\Omega$; exact $\mathrm{PIP}_j$, $\mathrm{MPM}$, $\mathrm{HPM}$ (order $\succ$).
- $R$ islands of $N$ particles; $m:=RN$ final particles; a frozen grid ending at temperature one.
- After the last resampling each particle runs, on its own, the last bridge round (at temperature one), then $L\ge0$
  burn-in rounds and four measured rounds. A round applies the $p+B+2$ elementary steps ($p$ Gibbs updates, one
  uniform swap, $B$ neighbour swaps, one independence step) in a fresh uniform order.
- The **mark** $o_j(S)$ is the conditional inclusion probability of $j$ given the rest of $S$ ($0$ if adding $j$ is
  infeasible). It is recorded just before the Gibbs draw of $j$ in each measured round.
- Reported: $\widehat{\mathrm{PIP}}_j$ = average of the $4m$ recorded marks of $j$ (the primary inclusion
  probabilities); $\widehat{\mathrm{MPM}}=\{j:\widehat{\mathrm{PIP}}_j>1/2\}$; $\widehat{\mathrm{HPM}}$ = the
  $\succ$-largest scored model.

**Target.** $z_n$ is a model fixed by the data-generating problem or by the data, before the final random numbers (in
the applications: the true support $S_0$, or the pseudo-true support $S_0^{\mathcal C}$). $\pi_n(z_n):=\Pi(z_n\mid D_n)$,
and $:=0$ if $z_n\notin\Omega$ or the data are not valid.
$$\rho_n:=\frac{1-\pi_n(z_n)}{\pi_n(z_n)},\qquad v_n:=\min\{1,(B_n+5)\rho_n\},\qquad D_n:=\max_{j}\bigl|\widehat{\mathrm{PIP}}_j-\mathbf 1\{j\in z_n\}\bigr| .$$

**Visit.** A particle **visits** $z_n$ if it *occupies* $z_n$ at the end of its last bridge round (round 0, the entry
to burn-in) or after some elementary step of burn-in rounds $1,\dots,L$. Its *first-visit round* is the round of the
first such time. A rejected proposal of $z_n$ scores it but is not a visit. Visits by ancestors, and visits during the
measured rounds, do not count.
$$b_n:=\text{share of the } m \text{ final particles that do not visit } z_n\ \in[0,1].$$
With $L=0$, $b_n$ is the share of entry states different from $z_n$.

**Events and probability.** $J_n$ = {valid data, sampler branch, calibration delivered}: the final run is launched.
On $J_n$ all sampler quantities are those of the uninterrupted ideal run (L-15). $C_n\subseteq J_n$ = {the guarded run
completes}; on $C_n$ the reported quantities and $b_n$ are those of the uninterrupted run (L-20). $\mathbb E_0$,
$\mathbb P_0$ are conditional on the data and the calibration. $\mathbb P$ is the joint law.
In `THM4.md`, $b$ denotes the largest discrepancy; here that symbol is not used. $M_n=\max_S\pi(S)/\pi_0(S)$ as there.

---

## 2. Statement

**In words.** When the exact posterior concentrates on a model, the largest error of the reported inclusion
probabilities is at most the share of particles that never reached that model through burn-in, plus a term that
vanishes. If a fixed majority reached it, the reported median model and best model are that model. For the best model
alone, scoring the model once is enough.

### Theorem 5

**(a) Any data.** For every valid data set, every frozen calibration and every $z\in\Omega$:
$$D\ \le\ b+U,\qquad U\in[0,1],\qquad \mathbb E_0U\ \le\ (1-\mathbb E_0b)\cdot\min\Bigl\{1,(B+5)\frac{1-\pi(z)}{\pi(z)}\Bigr\},$$
where $U$ is the average, over the visiting particles and the measured rounds, of the largest mark error (§4, P2).
Hence, with $v=\min\{1,(B+5)\rho\}$ and all $\varepsilon,\delta>0$:
1. $\mathbb P_0(D>b+\varepsilon)\le v/\varepsilon$, and $\max_j|\widehat{\mathrm{PIP}}_j-\mathrm{PIP}_j|\le b+U+1-\pi(z)$;
2. $\mathbb P_0(b\le\tfrac12-\delta,\ \widehat{\mathrm{MPM}}\ne z)\le v/\delta$;
3. if $\pi(z)>1/2$: $\mathrm{MPM}=\mathrm{HPM}=z$, and $\widehat{\mathrm{HPM}}=z$ **if and only if** $z$ was scored
   during the fit; $z$ is scored whenever $b<1$.

No condition on $N$, $R$, the grid, $L$, the start law, the speed of mixing, or dependence between islands.

**(b) Large samples.** Let $\Pi(z_n\mid D_n)\to1$ in probability ($B_n\le16$ as in the method). Then:
1. *Inclusion probabilities.* For every $\varepsilon>0$: $\mathbb P(J_n,\ D_n>b_n+\varepsilon)\to0$. The same holds for
   the distance to the exact values, $\max_j|\widehat{\mathrm{PIP}}_j-\mathrm{PIP}_j|$.
2. *Median model.* For every fixed $\delta\in(0,\tfrac12)$: $\mathbb P(J_n,\ b_n\le\tfrac12-\delta,\ \widehat{\mathrm{MPM}}\ne z_n)\to0$.
3. *Best model.* $\mathbb P(J_n,\ z_n\text{ scored},\ \widehat{\mathrm{HPM}}\ne z_n)\to0$; in particular
   $\mathbb P(J_n,\ b_n<1,\ \widehat{\mathrm{HPM}}\ne z_n)\to0$.
4. *Rate.* If $1-\Pi(z_n\mid D_n)=O_P(r_n)$, the vanishing term in 1 is $O_P(r_n)$ and 2 holds for margins $\delta_n$
   with $\delta_n/r_n\to\infty$. (Theorem 2(b): $r_n=\sqrt{\log n/n}$.)
5. *Reported results.* Every bound holds jointly with completion $C_n$ for the reported quantities. An enumerating run
   reports exact quantities, which satisfy 1–3 with $b_n=0$. A statement about the share of attempts that deliver a
   correct answer needs, in addition, the delivery probability.

### The two visiting conditions (assumptions on the sampler at its actual budgets)
- **(V½) Visiting majority.** There is a fixed $\delta\in(0,\tfrac12)$ with $\mathbb P(C_n,\ b_n>\tfrac12-\delta)\to0$.
- **(V0) Discovery.** $\mathbb P(C_n,\ b_n>\varepsilon)\to0$ for every $\varepsilon>0$. It implies (V½).

### Corollary 5.1 (reported models)
If $\Pi(z_n\mid D_n)\to1$ in probability and (V½) holds, then
$\mathbb P(C_n,\ \widehat{\mathrm{MPM}}\ne z_n\ \text{or}\ \widehat{\mathrm{HPM}}\ne z_n)\to0$: the probability that the
method reports a median or best model other than $z_n$ tends to zero. Moreover, with the same probability, every
reported inclusion probability is on the right side of one half by at least $\delta/2$.

### Corollary 5.2 (reported inclusion probabilities)
If $\Pi(z_n\mid D_n)\to1$ in probability and (V0) holds, then $\mathbb P(C_n,\ D_n>\varepsilon)\to0$ for every
$\varepsilon>0$: all reported inclusion probabilities converge, uniformly over the $p$ predictors, to the indicators of
$z_n$, and to the exact inclusion probabilities. If also $b_n=O_P(r_n)$ and $1-\Pi(z_n\mid D_n)=O_P(r_n)$, then
$D_n=O_P(r_n)$ on completed fits.

### Corollary 5.3 (true and pseudo-true model)
The premise is supplied by Theorem 2(b) and its fixed-effect corollary (lock: Thm S(b), Cor S1) with $z_n=S_0$, and by
Theorem 3 (lock: Thm M(iii); Cor M1(ii)(b)) with $z_n=S_0^{\mathcal C}$, the engine being run on the candidate data.
The visiting conditions always refer to the same target as the premise.

### Proposition 5.4 (meaning of the conditions; when they are proved)
Fix valid data and a frozen calibration; $\bar d:=\mathbb E_0b$; $\bar\mu$ := the law, given data and calibration, of
the end-of-burn-in state of a uniformly chosen final particle.
1. *Total variation.*
   $\ \|\bar\mu-\pi\|_{\rm TV}-(1-\bar d)(1-\pi(z))\ \le\ \bar d\ \le\ \|\bar\mu-\pi\|_{\rm TV}+1-\pi(z)$.
   So when $\Pi(z_n\mid D_n)\to1$: $b_n\to0$ in probability on launched runs **if and only if** the particles' average
   law at the end of burn-in converges to the posterior in total variation. (This launched-run form implies (V0).)
2. *Evidence.* For each island $r$, with $W_r=\hat Z_r/Z$: $\ \mathbb E_0[W_rb_r]\le1-\pi(z)$. Hence, for $a\in(0,1]$,
   $$\mathbb E_0b_r\le1-\pi(z)+\mathbb E_0(1-W_r)^+,\qquad \mathbb E_0b_r\le\mathbb P_0(W_r<a)+\frac{1-\pi(z)}{a}.$$
   So under concentration (V0) holds whenever the island evidence estimates do not collapse to zero in probability.
3. *Many particles (Theorem 4).*
   $$\mathbb E_0b\ \le\ \min\Bigl\{1,\ 1-\pi(z)+\tfrac12\sqrt{(M_n-1)\{1-(1-1/N)^T\}}\Bigr\}\ \le\ 1-\pi(z)+\tfrac12\sqrt{T(M_n-1)/N}.$$
   So if $\Pi(z_n\mid D_n)\to1$ and $T_n(M_n-1)/N_n\to0$ in probability on $J_n$, then (V0) holds and Corollaries 5.1,
   5.2 need no assumption on the sampler.

### Remarks
- **R1 (sharpness; abstract targets; sketch).** For every $b^*\in(0,1)$ there are finite targets, with moves of the
  method's types, such that $\pi_n(z_n)\to1$, $b_n\to b^*$ and $D_n\to b^*$ in probability; for $b^*>1/2$ the reported
  median model is wrong with probability tending to one. (Two predictors, $z=\{1,2\}$,
  $\pi(\emptyset)\gg\pi(\{1\})=\pi(\{2\})$, one stage, $\pi_0(z)=c/N_n$, $R_n\to\infty$ independent islands;
  $b^*=e^{-c}$.) So the coefficient one of $b_n$ and the threshold one half cannot be improved without knowing where
  the non-visiting particles are; concentration alone does not make the reported quantities consistent; and, since
  there $T(M_n-1)/N_n\to1/c$, the budget condition of 5.4(3) cannot be relaxed to boundedness. The weights are
  abstract, not those of a regression.
- **R2 (relation to Theorem 4).** Theorem 4 part 3 with Theorem 2(b) needs $M_n^2(T_n+1)\log p=o(N_n)$. Proposition
  5.4(3) with Theorem 5 needs $T_n(M_n-1)=o(N_n)$: no square, no $\log p$.
- **R3 (not assumed).** No start-law or column-order condition, no mixing time, no independence between particles or
  islands, no evidence accuracy, no design condition beyond those of the theorem that supplies the premise.
- **R4 (scope).** The theorem is about the primary inclusion probabilities. The list-renormalised quantities, island
  agreement and the best score cannot replace the visit share.
- **R5 (finite-data companion; supplement).** For a predictor $j$ and $\eta\in(0,\tfrac12)$, let $\beta_j$ be the share
  of $j$'s recorded marks that are not on the target side of one half by at least $\eta$. If
  $\beta_j<2\eta/(1+2\eta)$ for every $j$, then $\widehat{\mathrm{MPM}}=z$; the same bound on the corresponding
  posterior mass gives $\mathrm{MPM}=z$. Deterministic, no assumption. The visit log does not supply $\beta_j$.

---

## 3. Assumptions

| # | Assumption (exact wording in the cited row) | Tag | Credibility route | Used in (§4) |
|---|---|---|---|---|
| IN | **Concentration on the target:** $\Pi(z_n\mid D_n)\to1$ in probability. | INPUT: conclusion of Theorem 2 or 3; no ledger row | Taken as given (protocol); checked with those theorems. | P6, P7, P8, P10, P11 |
| S1 | (I1) Exact arithmetic. | uses L-11, uses L-19 | Fundamental: shared ideal experiment; marks, acceptance probabilities and scores are exact. | P1, P4, P8 |
| S2 | (I2) Ideal random numbers, independent of the calibration. Independence between islands is **not** used. | uses L-12, uses L-19 | Fundamental: shared ideal stream. | P1, P3 |
| S3 | (I3) Exact block sampling. | uses L-13 | Fundamental: sampler definition; identity proved in `THM4.md` Lemma 0. | P1 (independence step reversible); P11 |
| S4 | (I4) Frozen calibration, fixed before and independent of the final streams. | uses L-14, uses L-18 | Fundamental: shared conditional experiment. | P1, P5, P6 |
| S5 | (I5) Uninterrupted final experiment; a completed guarded run reports its quantities. | uses L-15, uses L-20 | Fundamental: shared experiment; coupling in `THM4.md` §3.8. | P9 |
| S6 | (I6) Sampler branch; an enumerating run reports exact quantities. | uses L-16, uses L-21 | Fundamental: branch definition. | P9 |
| S7 | Valid data. | uses L-17 | Fundamental: shared domain. | P1 |
| N1 | **(V½)** There is a fixed $\delta\in(0,\tfrac12)$ with $\mathbb P(C_n,\ b_n>\tfrac12-\delta)\to0$. | **NEW** | **Empirical:** E1 (§5). Proved cases: Proposition 5.4(2),(3). | P10 (Cor. 5.1) |
| N2 | **(V0)** $\mathbb P(C_n,\ b_n>\varepsilon)\to0$ for every $\varepsilon>0$. | **NEW** | **Empirical:** E2a, E2b (§5). Proved cases: 5.4(2),(3). Meaning: 5.4(1). | P10 (Cor. 5.2) |

Eleven existing rows, two NEW, no CHANGES. Rows L-01 to L-10 belong to the theorems that supply IN.

**Facts of the method used** (specifications and proved results of Theorem 4; inputs, not assumptions):

| # | Fact | Source |
|---|---|---|
| M1 | Each elementary step at temperature one is a kernel on $\Omega$ reversible for $\pi$; the round order is uniform and state-independent. | `THM4.md` §1.2, Lemma 3; `v3_engine.h:113–200` |
| M2 | The mark is recorded before the Gibbs draw; $\widehat{\mathrm{PIP}}_j$ is the plain average of the $4m$ marks. | `THM4.md` §1.3–1.4; `v3_engine.h:128, 364` |
| M3 | No resampling after the last bridge stage; each particle continues from its own state with fresh variates. | `THM4.md` Definition 1(3), Lemma 1(a) |
| M4 | $B=\min(\lfloor\sqrt n\rfloor,\lfloor\sqrt p\rfloor,16)\le16$. | `THM4.md` §1.1; `v3_preprocess.R:22` |
| M5 | Every model occupied by a final particle is scored; $\widehat{\mathrm{HPM}}$ is the $\succ$-largest scored model. | `THM4.md` §1.4; `v3_engine.h:89–105, 118, 122, 291` |
| M6 | $\mathbb E[(\hat Z_r/Z)N^{-1}\sum_ig(X_T^i)]=\bar\pi(g)$ for functions $g$ of the terminal record; $\operatorname{Var}(\hat Z_r/Z)\le(M_n-1)\{1-(1-1/N)^T\}$. | `THM4.md` Lemmas 4–6, (3.1), part 2, (R1) |

No published theorem gives (V½) or (V0) for this sampler at its shipped budgets; none is cited as backing.

---

## 4. Proof sketch (where each assumption is used)

**P1. One particle's path.** [S1, S2, S3, S4, S7; M1, M3] Fix valid data and a frozen calibration; $z$ is then fixed.
Each elementary step at temperature one is the kernel of `THM4.md` §1.2 and is $\pi$-reversible (S3 makes the
independence step so). Given the history $\mathcal H$ of the particle's island up to the entry to burn-in, the rest of
its path is a chain of $L+4$ rounds from its entry state. Only this single-path law is used.

**P2. Pathwise split.** [M2] $e_i:=\tfrac14\sum_{u=1}^4\max_j|o_j(y^i_{u,j})-\mathbf 1\{j\in z\}|\in[0,1]$, with
$y^i_{u,j}$ the state before the Gibbs draw of $j$ in measured round $u$; $V_i$ the visit indicator. Then
$D\le m^{-1}\sum_ie_i\le b+U$, $U:=m^{-1}\sum_iV_ie_i$. The maximum over predictors is inside: no $\log p$.

**P3. First-visit domination.** [S2; M1] Condition also on the particle's round orders. The path is a Markov chain
with $\pi$-preserving kernels. At the first visit the state is $z$, and $\delta_z\le\pi/\pi(z)$ is preserved by every
later kernel. Summing over first-visit times: at the start of each measured round the part of the law on "visited" is
at most $\mathbb P(\text{visit}\mid\mathcal H,\text{orders})\cdot\pi/\pi(z)$. This covers $L=0$ and visits lost before
a round ends.

**P4. One measured round.** [S1; M1, M4] From $z$, the probability of leaving during a round is at most $(B+3)\rho$
($\rho$ for all Gibbs steps together, since the one-flip neighbours are distinct; $\rho$ for each other step, by
reversibility). At $z$ every mark is within $\rho$ of the right bit. So for a start law $\le c\,\pi$ and any order, the
expected largest mark error is at most $c\,[(1-\pi(z))+\pi(z)(B+4)\rho]=c\,\pi(z)(B+5)\rho$.

**P5. Bound on $U$.** [S4] P3, P4: $\mathbb E[V_ie_i\mid\mathcal H]\le\mathbb P(V_i=1\mid\mathcal H)\,v$. Average over
particles and take $\mathbb E_0$: $\mathbb E_0U\le(1-\mathbb E_0b)v$. Linearity only. Part (a)1 follows by Markov and
$|\mathrm{PIP}_j-\mathbf 1\{j\in z\}|\le1-\pi(z)$.

**P6. (b)1 and (b)4.** [IN, S4; M4] $v_n\to0$ in probability; $\mathbb P(J_n,D_n>b_n+\varepsilon)\le\mathbb E[\mathbf 1_{J_n}\min\{1,v_n/\varepsilon\}]\to0$.
Conditional Markov gives $U_n=O_P(\rho_n)$.

**P7. Median model.** [IN] $\widehat{\mathrm{MPM}}\ne z$ forces $D\ge1/2$; on $\{b\le\tfrac12-\delta\}$ this forces
$U\ge\delta$.

**P8. Best model.** [IN, S1; M5] If $\pi(z)>1/2$, $z$ is the $\succ$-largest element of $\Omega$ and every
$\mathrm{PIP}_j$ is on $z$'s side of one half; then $\widehat{\mathrm{HPM}}=z$ iff $z$ is scored. A visitor occupies
$z$, so $z$ is scored when $b<1$. $\mathbb P(\pi_n(z_n)\le1/2)\to0$.

**P9. Reported quantities.** [S5, S6] The bounds are for the uninterrupted run; on $C_n$ the guarded run reports the
same quantities, so each bound holds jointly with $C_n$. Enumeration: exact outputs, $b_n=0$.

**P10. Corollaries.** [N1, N2, IN] 5.1: on $C_n$, split on $\{b_n\le\tfrac12-\delta\}$; N1 removes the complement;
apply (b)2, (b)3 and (b)1 with $\varepsilon=\delta/2$. 5.2: (b)1 with N2. 5.3: substitution.

**P11. Proposition 5.4.** [S1–S4; M1, M3, M6; IN for the limits] (1) A non-visitor is not at $z$ at the end of
burn-in: $\bar d\le1-\bar\mu(z)$. By P3 the visited part, normalised to $Q$, has $\pi(z)Q\le\pi$, so
$\|Q-\pi\|_{\rm TV}\le1-\pi(z)$; convexity. (2) M6 with $g$ = "no visit": a stationary chain is at $z$ at the entry
time with probability $\pi(z)$, so $\bar\pi(g)\le1-\pi(z)$; then split on $W_r$. (3)
$\mathbb E_0(1-W_r)^+=\tfrac12\mathbb E_0|W_r-1|\le\tfrac12\operatorname{sd}_0(W_r)$ and M6. Island by island, then
averaged.

Every assumption is used: IN (P6–P8, P10, P11); S1–S7 (P1, P3–P6, P8, P9, P11); N1, N2 (P10).

---

## 5. Empirical properties (FINAL; to the experiment lead)

Properties needing empirical support: N1 (V½) and N2 (V0). The grid is the owner's, unchanged: 11 cells, 50 seeds
each, 550 fits.

### 5.1 Arms and settings (completing what the grid leaves open; no cell added)

| Arm | Cells (50 seeds each) | Role |
|---|---|---|
| main | S1 (AR(1), 0.6, ten signals), signal setting 2; $p\in\{10^3,10^4\}\times n\in\{200,500,1000\}$: 6 cells | E1, E2b |
| control | S1, signal setting 1; $n=500$, $p\in\{10^3,10^4\}$: 2 cells | C0 |
| equicorrelated | $p=n\in\{200,500,1000\}$, one true predictor: 3 cells | E1, E2a |

**Equicorrelated arm, exact specification.** Rows i.i.d. $N_p(0,(1-\rho_X)I+\rho_X\mathbf 1\mathbf 1^\top)$ with
$\rho_X=0.5$; $y=\beta x_1+e$, $e\sim N(0,1)$ independent, no intercept; true model $\{1\}$.
- Lock constants at $(s,A)=(1,1)$: $j_0=4$; $C_*=2s_0+3[Aj_0+s_0+\log(j_0+1)+1]=2+3(6+\log5)\approx24.83$
  (T03 statement, l.21); $c_0=\max\{4C_*,128\}=128$; $C_{\rm sel}(1,1)=4\sqrt{128}\approx45.2548$.
- $\varphi=\sqrt{1-\rho_X}$; effect fixed **once**, at the first size $n_*=200$, and kept for $n=500,1000$:
  $$\beta=b_*=\frac{(4\sqrt{128}+1)\sqrt{\tfrac32\log(200)/200}}{\sqrt{1-\rho_X}}=\frac{9.22055}{\sqrt{0.5}}\approx13.0398 .$$
- Then $Q_\beta:=\varphi\,b_*\sqrt{n/\log(p\sqrt n)}\approx46.3,\ 67.5,\ 90.6$ at $n=200,500,1000$: at least
  $C_{\rm sel}+1$ in every cell.
- $\rho_X=0.5$ and unit noise variance are my choices; `ASTRA_R2.md` §3 fixes neither. They are settings of the arm,
  not metrics. The manager confirms them before the run.

**Main and control arms.** The repo's S1 generator, unchanged. There $Q_\beta<2u\le4$: these cells lie below the
locked sufficient constant. Record $Q_\beta$ per cell.

**Engine.** Frozen v3.1.1 defaults. From `v3_budgets`: $R=4$; tier 0 has $N=\max(2500,n,p)$ (tier 1: four times);
$L=8,9,10$ at $n=200,500,1000$; $B=14$ at $n=200$, else $16$.

### 5.2 What the logger must record

Per fit (one file):
1. cell, arm, seed index $k\in\{1,\dots,50\}$, data seed, sampler seed, $n$, $p$;
2. the target $S_0$ in original labels and in retained labels, and the original-to-retained map;
3. branch, final `status`, tier, $R$, $N$, $L$, $T$, $B$, $K$;
4. for each final island $r=1,\dots,R$ and particle $i=1,\dots,N$: `first_visit` $\in\{0,1,\dots,L\}$, or $-1$ for no
   visit; and a flag that the whole window of that island was observed.

Rules for item 4:
- round 0: the particle occupies the target when burn-in starts (after the last bridge round);
- rounds $1,\dots,L$: checked after **every accepted elementary state change**; the value is the burn-in round of the
  first time the particle occupies the target;
- comparison by exact support (all bits), not by hash alone;
- not counted: proposals that are rejected, ancestors' visits, any visit in the measured rounds, pilot or calibration
  islands.

Already produced by the engine or the harness, and needed: `pip_primary`; `mpm`; `hpm`, `hpm_F`; per-island
$\log\hat Z_r$; `log_Z`; `log_Z_list` and the top store (models and scores); $F(S_0)$, the engine's exact score of
$S_0$ on the fit's data.

**Validation before any grid fit** (local; outside the 550 fits).
- All existing outputs bit-identical with logging on, logging off and the unmodified engine, for identical inputs and
  seeds, on fits of all three arm shapes (elapsed times and the new fields excluded).
- `first_visit` equal, particle by particle, to a reference trace on a small fixture that contains: a visit that is
  later lost, a rejected proposal of the target, an entry-state visit, and a run with $L$ at its minimum.

### 5.3 Per-fit quantities

For attempt $k$ of cell $c$ (a **completed sampler fit with a complete log**):
- $b_{ck}:=\dfrac1{RN}\#\{(r,i):\texttt{first\_visit}=-1\}$; also $b_{ck}(\ell):=$ share with no visit up to round
  $\ell$, $\ell=0,\dots,L$.
- $\pi^{\rm ub}_{ck}:=\exp\bigl\{F(S_0)-\log\bigl(e^{\texttt{log\_Z\_list}}+\mathbf 1\{S_0\notin\text{store}\}\,e^{F(S_0)}\bigr)\bigr\}$.
  Because the list sum is a lower bound on $Z$, this is a deterministic **upper** bound on $\Pi(S_0\mid D)$. A fit
  with $\pi^{\rm ub}<\tau$ is proved to have posterior mass below $\tau$ on the target. Under IN,
  $\mathbb P(\pi^{\rm ub}_n<\tau)\to0$ for every $\tau<1$, so restricting an event to $\{\pi^{\rm ub}\ge\tau\}$ does not
  weaken N1 or N2 in the limit.
- $g_{ck}:=\texttt{hpm\_F}-F(S_0)\ \ge0$ when $S_0$ is not the best scored model.
- $D_{ck}$ from `pip_primary`; flags $\widehat{\mathrm{MPM}}=S_0$, $\widehat{\mathrm{HPM}}=S_0$ (original labels).

**Attempts.** The attempts of a cell are its 50 planned (data seed, sampler seed) pairs, fixed before the run. Each
counts once; the denominator is always 50; no seed is replaced.
- An attempt that is not a completed sampler fit with a complete log (engine status other than `completed`, another
  branch, missing or partial log) is **non-delivered**: it is charged $b_{ck}:=1$, $\pi^{\rm ub}_{ck}:=1$, and counts as
  an occurrence of every gated event of its cell.
- Only exception: a failure external to the engine (node loss, preemption, file system) may be rerun **once with
  identical inputs and seeds**; the rerun replaces the attempt and is listed. An engine status other than `completed`
  is never rerun.

### 5.4 Properties, cells and pass rules

**Interval method (all gates).** For $x$ occurrences among the 50 attempts of a cell, the one-sided exact
(Clopper–Pearson) 95% upper bound $U_{50}(x)$ solves $\sum_{j\le x}\binom{50}{j}U^j(1-U)^{50-j}=0.05$:
$U_{50}(0)=0.0582$, $U_{50}(1)=0.0914$, $U_{50}(2)=0.1206$, $U_{50}(3)=0.1478$. Every gate requires
$U_{50}(x)\le0.10$, that is, **at most one occurrence per cell**. Bounds are per cell; no pooling.

| Property | Cells | Per-fit quantity (occurrence) | Pass rule (every listed cell) |
|---|---|---|---|
| **E1** visiting majority (N1), $\delta=0.05$ | 6 main + 3 equicorrelated | $X_{ck}=\mathbf 1\{\pi^{\rm ub}_{ck}\ge\tfrac14\ \text{and}\ b_{ck}>0.45\}$ | $\sum_kX_{ck}\le1$; and at least 30 attempts with $\pi^{\rm ub}_{ck}\ge\tfrac14$ |
| **E2a** discovery inside the premise (N2) | 3 equicorrelated | $Y_{ck}=\mathbf 1\{\pi^{\rm ub}_{ck}\ge\tfrac14\ \text{and}\ b_{ck}>0.05\}$ | $\sum_kY_{ck}\le1$; and at least 45 attempts with $\pi^{\rm ub}_{ck}\ge\tfrac12$; and, with $\bar b_c$ the mean of $b_{ck}$ over the 50 attempts, $\bar b_{n=1000}\le\max\{\bar b_{n=200},\,0.01\}$ |
| **E2b** discovery at the main design (N2) | 6 main | $Y'_{ck}=\mathbf 1\{\pi^{\rm ub}_{ck}\ge\tfrac12\ \text{and}\ b_{ck}>0.05\}$ | $\sum_kY'_{ck}\le1$. A cell with fewer than 10 attempts having $\pi^{\rm ub}_{ck}\ge\tfrac12$ is recorded "not assessable" (neither pass nor fail) |
| **C0** instrument check (no assumption) | 2 control | among attempts with $g_{ck}\ge\log1000$: $\mathbf 1\{b_{ck}<0.9\}$ | at most 1 such attempt per cell; fewer than 10 attempts with $g_{ck}\ge\log1000$: "not assessable" |

Dispositions.
- N1 has passed when E1 passes in all 9 cells. N2 has passed when E2a passes in all 3 cells and E2b passes in every
  assessable main cell. Any failed rule is reported to HQ under the protocol.
- C0 failing means the logger over-reports visits, or particles sit on a model of posterior mass below $10^{-3}$; E1
  and E2 are then not accepted until that is explained.

Why these numbers.
- $0.45=\tfrac12-\delta$ with $\delta=0.05$ is what Theorem 5(b)2 needs. $0.05$ is the fixed screen for "a small
  share"; a finite grid cannot show the limit for every $\varepsilon$.
- Floors $\tfrac14$ and $\tfrac12$: a small local check (pure Python, one minute; a product-form toy posterior with a
  stationary start and 8 or 10 sweeps; not the engine, not evidence for N1 or N2) gave non-visit shares below $0.01$
  at target mass $\ge0.4$ and about $0.01$ at $0.25$ with every state change checked, but $0.05$ to $0.25$ at mass
  $\le0.1$. So below a quarter of the mass even an exact sampler can fail a visit gate, and such fits say nothing
  about the sampler.
- Along S1 the effects are a fixed multiple of $\sqrt{\log p/n}$ and the mass on $S_0$ stays well below one (0.06 to
  0.6 in the stored successes). The equicorrelated arm is the one arm inside the premise; it is also outside every
  proved sufficient regime ($\pi_0(S_0)\le(p-1)e^{-cn}$ there with probability tending to one, by the department's
  line-checked example, not yet independently reviewed).

### 5.5 Reported without a pass rule (fixed now)
- Per cell: mean, median, 90th percentile and maximum of $b_{ck}$; counts and bounds $U_{50}$ for $\{b_{ck}>t\}$,
  $t\in\{0.05,0.10,0.45\}$, **unconditionally** and with each floor; the bound $t+(1-t)U_{50}(x)$ on the mean missed
  share, non-delivered attempts charged one; the numbers of attempts with $\pi^{\rm ub}\ge\tfrac14$ and $\ge\tfrac12$.
- The first-visit curve: cell mean of $b_{ck}(\ell)$, $\ell=0,\dots,L$ (what the bridge delivers at $\ell=0$, what
  burn-in adds), and $b_{ck}(L-2)-b_{ck}(L)$.
- Per attempt, every one of the 550: cell, seeds, status, branch, tier, $N$, $L$, $T$; $b_{ck}$, $b_{ck}(0)$;
  $\pi^{\rm ub}_{ck}$, $g_{ck}$; $D_{ck}$; the two model flags, separately and jointly; $\log\hat Z_r-F(S_0)$ per island;
  whether it was rerun and why. Control cells: the same quantities.
- $Q_\beta$ per cell; completion counts per cell.

---

## 6. Open points

1. Whether A1–A7′ imply (V½) or (V0) at the shipped budgets is open. The theorem does not need them; the corollaries
   do, on empirical backing.
2. N2 has one arm inside its premise (one true predictor). E2b adds the main design only for fits where the target
   may hold half the mass; it may be "not assessable" in some cells.
3. The grid supports claims about its known true supports. A claim that the sampler discovers a pseudo-true support
   needs its own evidence.
4. $\rho_X=0.5$ and unit noise variance in the equicorrelated arm are to be confirmed by the manager (§5.1). The
   exact posterior mass on any single data set remains unknown; $\pi^{\rm ub}$ is an upper bound only.
5. Facts M1–M6 are specifications and proved results of Theorem 4, not ledger rows. If the judge wants M4 or M5 as
   rows, they are NEW, route Fundamental. M5 stands in `THM4.md` §1.4 in a parenthesis; phase 2 proves it from the code.
6. Scope: the v3.1.1 engine. The 1M engine is not covered (`THM4.md` O2).
7. Remark R1 is a sketch on abstract weights; phase 2 writes it out or removes it. For regression posteriors under
   A1–A7′ sharpness is open.
8. The visit window could include the last bridge round (same proof, smaller $b_n$). Not adopted: one window, the one
   the logger records.
9. Not included: "$\pi_0(z_n)\to1$ implies (V0)" through the earlier departmental evidence bound; not re-verified.
10. The constant $B+5$ is not optimised; it affects no limit.

## 7. Sources

**Used.** Theorem 4 (`THM4.md`, final, 7eda85a2): Definition 1, Lemmas 0, 1, 3–6, (3.1), part 2, (R1), §3.8. The lock
(`LOCKED_STATEMENTS.md` v1.1) for the suppliers of IN; T03 statement (`Docs/Theory/proofs/T03_A2_selection_consistency/STATEMENT.md`
l.21) for $C_*$. Otherwise elementary facts (Markov's inequality, reversibility, total variation as one minus
overlap). No external theorem is used for credibility: there is no Literature item to verify.

**For the interval method.** C. J. Clopper and E. S. Pearson (1934), "The use of confidence or fiducial limits
illustrated in the case of the binomial", *Biometrika* 26(4), 404–413, DOI 10.1093/biomet/26.4.404. Not read for this
draft; the bound is defined above by its equation, and the four values were recomputed.

**Unreachable sources.** None needed.
