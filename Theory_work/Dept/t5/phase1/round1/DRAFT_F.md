# Theorem 5, phase 1, round 1: draft of Prover-F

Date 2026-12-05. Statement, assumptions, proof sketch, empirical properties. No full proof (phase 1).
Read: the brief; `Docs/HQ/THEORY_PROTOCOL.md`; `ASTRA_R2.md`, `FABLE_R2.md`; `THM4.md` (final, 7eda85a2);
`LOCKED_STATEMENTS.md` v1.1; the ledger (rows L-01 to L-21, seeded 12-05); the earlier attempt (`STATEMENT.tex` rev 3,
`PHASE1.md`, `PROOF_PLAN.md` §§1–3, 6, `PHASE1_EVIDENCE.md`); `START_MASS_2026-12-01.md`; `EXAMPLES.md`, `T5_CHECK.md`;
`Scripts/SMC_BVS/core` (`v3_engine.h`, `v3_preprocess.R`, `v3_run.R`); `Theory_work/Dept/t5/evidence/BRIEF_LEAD.md`.
Not read: any other file of `Theory_work/Dept/t5/phase1/`.

**In one sentence.** Once the posterior concentrates on one model $z_n$, the largest error of the reported inclusion
probabilities is at most the share $b_n$ of final particles that never reached $z_n$ during burn-in, plus a vanishing
term; if a fixed majority reached it, the reported median model and best model equal $z_n$.

---

## 1. Setting and notation

**The algorithm** is the one defined in Theorem 4 (`THM4.md` §1.1–1.4, Definition 1), under its idealisations and
conventions (ledger rows L-11 to L-21). Nothing is added to it. In short:
- valid data; capped model space $\Omega$; exact posterior $\pi(S)=\Pi(S\mid D_n)>0$ on $\Omega$; $\mathrm{PIP}_j$,
  $\mathrm{MPM}$, $\mathrm{HPM}$ (order $\succ$);
- $R$ islands of $N$ particles, $m:=RN$ final particles; a frozen grid ending at temperature one;
- after the last resampling each particle runs, on its own, one round at temperature one (the last bridge round),
  then $L\ge0$ burn-in rounds and four measured rounds. A round applies the $p+B+2$ elementary steps ($p$ Gibbs
  updates, one uniform swap, $B$ neighbour swaps, one independence step) in a fresh uniform order;
- the **mark** $o_j(S)$ is the conditional inclusion probability of $j$ given the rest of $S$ ($o_j(S)=0$ if adding
  $j$ is infeasible). It is recorded just before the Gibbs draw of $j$ in each measured round;
- reported: $\widehat{\mathrm{PIP}}_j$ = average of the $4m$ recorded marks of $j$; $\widehat{\mathrm{MPM}}=\{j:\widehat{\mathrm{PIP}}_j>1/2\}$;
  $\widehat{\mathrm{HPM}}$ = the $\succ$-largest scored model.

**Target.** $z_n$ is a model that may depend on the data but not on the random numbers of the final run (in the
applications, the true support $S_0$ or the pseudo-true support $S_0^{\mathcal C}$). $\pi_n(z_n):=\Pi(z_n\mid D_n)$,
and $\pi_n(z_n):=0$ if $z_n\notin\Omega$ or the data are not valid.
$$\rho_n:=\frac{1-\pi_n(z_n)}{\pi_n(z_n)},\qquad v_n:=\min\{1,\ (B_n+5)\,\rho_n\},\qquad D_n:=\max_{1\le j\le p}\bigl|\widehat{\mathrm{PIP}}_j-\mathbf 1\{j\in z_n\}\bigr| .$$

**Visit.** The *entry state* of a particle is its state when burn-in starts. The *check times* are the entry state
and the state after every elementary step of the $L$ burn-in rounds. A particle **visits** $z_n$ if it is at $z_n$ at
some check time; its *first-visit round* is $0$ (entry), or the burn-in round $1,\dots,L$ of the first such time.
$$b_n:=\text{share of the } m \text{ final particles that do not visit } z_n\ \in[0,1].$$
With $L=0$: $b_n$ is the share of entry states different from $z_n$.
*Coarser logging.* If only the entry state and the state at the end of each burn-in round are checked, the resulting
share $b_n^{\rm end}\ge b_n$. Every statement below holds with $b_n^{\rm end}$ in place of $b_n$ (same proof).

**Launch and probability.** $J_n$ := {valid data, sampler branch, calibration delivered}: the final sampler run is
launched. On $J_n$, all sampler quantities are those of the uninterrupted ideal run (L-15). $\mathbb E_0$, $\mathbb P_0$
are conditional on the data and the calibration (over the final streams only). $\mathbb P$ is the joint law of data,
calibration and final streams.

Notation clash to avoid: in `THM4.md`, $b$ is the largest discrepancy. Here that symbol is not used; $b_n$ is always the
non-visit share. $M_n=\max_S\pi(S)/\pi_0(S)$ as in Theorem 4.

---

## 2. Statement

### Theorem 5 (what the sampler reports once the posterior has found a model)

**(a) Any data.** For every valid data set, every frozen calibration and every model $z\in\Omega$,
$$D\ \le\ b+U,\qquad U\in[0,1],\qquad \mathbb E_0\,U\ \le\ (1-\mathbb E_0\,b)\cdot\min\Bigl\{1,\ (B+5)\frac{1-\pi(z)}{\pi(z)}\Bigr\}.$$
Here $U$ is the average, over the particles that visit $z$ and the measured rounds, of the largest mark error (defined
in §4, P2). Consequently, with $v=\min\{1,(B+5)\rho\}$, for all $\varepsilon,\delta>0$:
1. $\mathbb P_0(D>b+\varepsilon)\le v/\varepsilon$, and $\max_j|\widehat{\mathrm{PIP}}_j-\mathrm{PIP}_j|\le b+U+1-\pi(z)$;
2. $\mathbb P_0\bigl(b\le\tfrac12-\delta,\ \widehat{\mathrm{MPM}}\ne z\bigr)\le v/\delta$;
3. if $\pi(z)>1/2$: $\widehat{\mathrm{HPM}}=z$ exactly when $z$ was scored; and $z$ is scored whenever $b<1$.

No condition is placed on $N$, $R$, the grid, $L$, the start law, the speed of mixing, or dependence between islands.

**(b) Large samples.** Let $\Pi(z_n\mid D_n)\to1$ in probability, with $B_n\le16$ as in the method. Then
1. *Inclusion probabilities.* $D_n\le b_n+o_P(1)$: for every $\varepsilon>0$, $\mathbb P(J_n,\ D_n>b_n+\varepsilon)\to0$.
   The same holds for the distance to the exact values, $\max_j|\widehat{\mathrm{PIP}}_j-\mathrm{PIP}_j|$.
2. *Median model.* For every fixed $\delta>0$: $\mathbb P\bigl(J_n,\ b_n\le\tfrac12-\delta,\ \widehat{\mathrm{MPM}}\ne z_n\bigr)\to0$.
3. *Best model.* $\mathbb P\bigl(J_n,\ z_n\text{ scored},\ \widehat{\mathrm{HPM}}\ne z_n\bigr)\to0$; in particular
   $\mathbb P(J_n,\ b_n<1,\ \widehat{\mathrm{HPM}}\ne z_n)\to0$.
4. *Rate.* If $1-\Pi(z_n\mid D_n)=O_P(r_n)$, the $o_P(1)$ in 1 is $O_P(r_n)$, and 2 holds for margins $\delta_n$ with
   $\delta_n/r_n\to\infty$. (Theorem 2(b) gives $r_n=\sqrt{\log n/n}$.)

On the exact-enumeration branch the reported quantities are exact and satisfy the same conclusions with $b_n=0$.

### Corollary 5.1 (reported models)
Assume $\Pi(z_n\mid D_n)\to1$ in probability and **(V½)**. Then the probability that the method reports a median model
or a best model different from $z_n$ tends to zero:
$$\mathbb P\bigl(J_n,\ \widehat{\mathrm{MPM}}\ne z_n\ \text{or}\ \widehat{\mathrm{HPM}}\ne z_n\bigr)\to0 .$$
Also every reported inclusion probability is on the right side of one half with margin: with probability tending to
one on $J_n$, $\widehat{\mathrm{PIP}}_j\ge\tfrac12+\tfrac\delta2$ for $j\in z_n$ and $\le\tfrac12-\tfrac\delta2$ for $j\notin z_n$.

### Corollary 5.2 (reported inclusion probabilities)
Assume $\Pi(z_n\mid D_n)\to1$ in probability and **(V0)**. Then $\mathbb P(J_n,\ D_n>\varepsilon)\to0$ for every
$\varepsilon>0$: all $p$ reported inclusion probabilities converge, uniformly, to the indicators of $z_n$, and
$\max_j|\widehat{\mathrm{PIP}}_j-\mathrm{PIP}_j|\to0$ in the same sense. If $b_n=O_P(r_n)$ and
$1-\Pi(z_n\mid D_n)=O_P(r_n)$, then $D_n=O_P(r_n)$: the reported values have the rate of the exact ones.

**The two visiting conditions** (assumptions on the sampler; (V0) implies (V½)):
- **(V½) Visiting majority.** There is a fixed $\delta\in(0,\tfrac12]$ with $\mathbb P(J_n,\ b_n>\tfrac12-\delta)\to0$.
- **(V0) Discovery.** $\mathbb P(J_n,\ b_n>\varepsilon)\to0$ for every $\varepsilon>0$.

### Corollary 5.3 (true and pseudo-true model)
The premise $\Pi(z_n\mid D_n)\to1$ is supplied by:
- Theorem 2(b) and its fixed-effect corollary (lock: Thm S(b), Cor S1), with $z_n=S_0$ and $r_n=\sqrt{\log n/n}$;
- Theorem 3 (lock: Thm M(iii), almost surely; Cor M1(ii)(b)), with $z_n=S_0^{\mathcal C}$, the engine being run on the
  candidate data.
Corollaries 5.1 and 5.2 then hold with these targets. Their hypotheses are those theorems' own (rows L-01 to L-10);
Theorem 5 adds none of them.

### Proposition 5.4 (meaning of the visiting conditions; when they are proved)
Fix valid data and a frozen calibration. Let $\bar d:=\mathbb E_0\,b$, and let $\bar\mu$ be the average over the $m$
particles of the law (given data and calibration) of the particle's state at the end of burn-in.
1. *Total variation.*
$$\|\bar\mu-\pi\|_{\rm TV}-(1-\bar d)\,(1-\pi(z))\ \le\ \bar d\ \le\ \|\bar\mu-\pi\|_{\rm TV}+1-\pi(z).$$
   So, when $\Pi(z_n\mid D_n)\to1$, (V0) holds **if and only if** the particles' average law at the end of burn-in
   converges to the posterior in total variation (in probability, on $J_n$).
2. *Evidence.* For each island $r$, with $W_r=\hat Z_r/Z$ and $b_r$ its non-visit share:
   $\mathbb E_0[W_r\,b_r]\le1-\pi(z)$. Hence, for every $a\in(0,1]$,
$$\mathbb E_0\,b_r\ \le\ 1-\pi(z)+\mathbb E_0(1-W_r)^+,\qquad \mathbb E_0\,b_r\ \le\ \mathbb P_0(W_r<a)+\frac{1-\pi(z)}{a}.$$
   So, when $\Pi(z_n\mid D_n)\to1$, (V0) holds if the island evidence estimates do not collapse
   ($\lim_{a\downarrow0}\limsup_n\mathbb P(J_n,\ \hat Z_r/Z<a)=0$ for a uniformly chosen island).
3. *Many particles (Theorem 4).* $\mathbb E_0\,b\le1-\pi(z)+\tfrac12\sqrt{T(M_n-1)/N}$. So, when
   $\Pi(z_n\mid D_n)\to1$ and $T_n(M_n-1)/N_n\to0$ in probability on $J_n$, (V0) holds, and Corollaries 5.1 and 5.2
   hold with no assumption on the sampler.

### Remarks
- **R1 (sharpness; abstract targets; sketch).** For every $b^*\in(0,1)$ there is a sequence of finite targets with
  invariant moves of the method's types such that $\pi_n(z_n)\to1$, $b_n\to b^*$ and $D_n\to b^*$ in probability; for
  $b^*>1/2$ the reported median model is wrong with probability tending to one. (Two predictors, $z=\{1,2\}$,
  $\pi(\emptyset)\gg\pi(\{1\})=\pi(\{2\})$, one stage, start mass $\pi_0(z)=c/N_n$, $R_n\to\infty$ independent islands;
  then $b^*=e^{-c}$.) So the coefficient one of $b_n$ in (b)1 and the threshold one half in (b)2 cannot be improved
  without knowing where the non-visiting particles are, and concentration of the posterior alone does not make the
  reported quantities consistent. In the same example $T(M_n-1)/N_n\to1/c$: the condition of 5.4(3) cannot be relaxed
  to boundedness. The weights are abstract, not those of a regression; for regression posteriors under A1–A7′ the
  question is open (§6).
- **R2 (relation to Theorem 4).** Theorem 4 part 3 with Theorem 2(b) gives consistent inclusion probabilities when
  $M_n^2\,(T_n+1)\log p=o(N_n)$. Proposition 5.4(3) with Theorem 5 needs only $T_n(M_n-1)=o(N_n)$, without the square
  and without $\log p$. Theorem 5 itself needs neither.
- **R3 (what is not assumed).** No start-law condition, no column-order condition, no mixing time, no independence
  between particles or islands, no evidence accuracy, no condition on the design beyond those of the theorem that
  supplies the premise.
- **R4 (delivery).** Each limit is the probability of an answer that is reported and wrong. By L-20 a completed
  guarded run reports the quantities of the uninterrupted run, so the limits cover completed fits. No claim is made
  that a fit completes; the completion frequency is reported (§5).

---

## 3. Assumptions

Every assumption, its tag, its credibility route and where the sketch uses it (step labels of §4).

| # | Assumption (exact wording in the cited row) | Tag | Credibility route | Used in |
|---|---|---|---|---|
| IN | **Concentration on the target:** $\Pi(z_n\mid D_n)\to1$ in probability. | INPUT: conclusion of Theorem 2 or 3 (not a ledger row) | Taken as given (protocol); checked with those theorems. | P6, P7, P8, P10, P11 |
| S1 | (I1) Exact arithmetic. | uses L-11 (restated in L-19) | Fundamental: the standing convention of every Monte Carlo limit theorem; the marks and acceptance probabilities are defined as exact conditional probabilities. | P1, P4, P8 |
| S2 | (I2) Ideal random numbers; streams independent of the calibration. Independence **between** islands is not used. | uses L-12 (restated in L-19) | Fundamental: same convention. | P1, P3 |
| S3 | (I3) Exact block sampling (the independence proposals are exact draws from $\pi_0$). | uses L-13 | Fundamental: a property of the algorithm as defined; proved from I1–I2 in `THM4.md` Lemma 0. | P1 (reversibility of the independence step); P11 |
| S4 | (I4) Frozen calibration; the calibration is fixed before, and independent of, the final streams. | uses L-14, L-18 | Fundamental: a property of the algorithm as defined (separate streams; `THM4.md` §1.6). | P1, P5, P6 |
| S5 | (I5) Uninterrupted final experiment; a completed guarded run reports its quantities. | uses L-15, L-20 | Fundamental: definition of the object of the theorem; coupling in `THM4.md` §3.8. | P9 |
| S6 | (I6) Sampler branch; an enumerating run reports exact quantities. | uses L-16, L-21 | Fundamental: definition. | P9 |
| S7 | Valid data. | uses L-17 | Fundamental: definition of the domain. | P1 |
| N1 | **(V½) Visiting majority:** there is a fixed $\delta\in(0,\tfrac12]$ with $\mathbb P(J_n,\ b_n>\tfrac12-\delta)\to0$. | **NEW** | **Empirical:** property E1 (§5). Proved cases: Proposition 5.4(2),(3). | P10 (Corollary 5.1) |
| N2 | **(V0) Discovery:** $\mathbb P(J_n,\ b_n>\varepsilon)\to0$ for every $\varepsilon>0$. | **NEW** | **Empirical:** property E2 (§5). Proved cases: Proposition 5.4(2),(3). Meaning: Proposition 5.4(1). | P10 (Corollary 5.2) |

No ledger row is changed (no `CHANGES`). Rows L-01 to L-10 are not used by Theorem 5; they belong to the theorems
that supply IN.

**Facts of the method used (definitions and proved results of Theorem 4; inputs, not assumptions).**

| # | Fact | Source |
|---|---|---|
| M1 | Each elementary step at temperature one is a Markov kernel on $\Omega$, reversible for $\pi$; the order of a round is uniform and drawn without looking at the state. | `THM4.md` §1.2, Lemma 3; `v3_engine.h:113–200` |
| M2 | The mark is recorded before the Gibbs draw; $\widehat{\mathrm{PIP}}_j$ is the plain average of the $4m$ marks of $j$. | `THM4.md` §1.3–1.4; `v3_engine.h:128, 364`; `v3_run.R:150–163` |
| M3 | No resampling after the last bridge stage; each particle continues from its own state with fresh variates. | `THM4.md` Definition 1(3), Lemma 1(a); `v3_engine.h:342–360` |
| M4 | $B=\min(\lfloor\sqrt n\rfloor,\lfloor\sqrt p\rfloor,16)\le16$. | `THM4.md` §1.1; `v3_preprocess.R:22` |
| M5 | Every model occupied by a particle of the final run is scored (a start draw, or an accepted candidate; candidates and held states are offered to the ledger); $\widehat{\mathrm{HPM}}$ is the $\succ$-largest scored model. | `THM4.md` §1.4; `v3_engine.h:89–105, 118, 122, 153, 174, 186, 291` |
| M6 | $\mathbb E[(\hat Z_r/Z)\,N^{-1}\sum_ig(X_T^i)]=\bar\pi(g)$ for every function $g$ of the terminal record; $\operatorname{Var}(\hat Z_r/Z)\le T(M_n-1)/N$. | `THM4.md` Lemmas 4–6, (3.1), part 2 |

Why (V½) and (V0) are stated as assumptions. No published theorem gives them for this sampler at its shipped budgets
(the rapid-mixing theorem of Yang, Wainwright and Jordan concerns a different prior, cap and chain; context only, not
used as backing). They are proved here in the many-particle regime (5.4(3)), and Remark R1 shows they cannot simply be
dropped. They are measurable on every simulated fit: $b_n$ is a logged number.

---

## 4. Proof sketch (where each assumption is used)

**P1. Reduction to one particle's path.** [S1, S2, S3, S4, S7; M1, M3]
Fix valid data (S7) and a frozen calibration (S4); $z$ is then fixed. Under S1–S3 each elementary step at temperature
one is the kernel of `THM4.md` §1.2 and is $\pi$-reversible (M1; S3 is what makes the independence step reversible).
By M3 and S2, given the history $\mathcal H$ of the particle's island up to the start of burn-in, the particle's
burn-in and measured path is a chain of $L+4$ rounds started at its entry state. Only this single-path law is used.

**P2. Pathwise split.** [M2] For particle $i$ let $e_i:=\tfrac14\sum_{u=1}^4\max_j|o_j(y^i_{u,j})-\mathbf 1\{j\in z\}|\in[0,1]$,
with $y^i_{u,j}$ the state before the Gibbs draw of $j$ in measured round $u$, and $V_i$ the visit indicator. Since
$\widehat{\mathrm{PIP}}_j$ is the average of the marks, $D\le m^{-1}\sum_ie_i\le b+U$ with $U:=m^{-1}\sum_iV_ie_i$.
Deterministic; the maximum over all $p$ predictors is inside, so no $\log p$ appears.

**P3. First-visit domination.** [S2; M1] Condition also on the orders of the particle's rounds (independent of the
states). The path is then a Markov chain whose kernels all preserve $\pi$, and the first visit time is a stopping time
on a finite set of check times. At that time the state is $z$, and $\delta_z\le\pi/\pi(z)$ is preserved by every later
kernel. Summing over the first-visit times: at the start of each measured round, the part of the particle's law on
"visited" is at most $\mathbb P(\text{visit}\mid\mathcal H,\text{orders})\cdot\pi/\pi(z)$.

**P4. One measured round from a dominated law.** [S1; M1, M4] From $z$, the probability of leaving during one round is
at most $(B+3)\rho$: at most $\rho$ for all Gibbs steps together (the one-flip neighbours of $z$ are distinct), and
$\rho$ for each of the other $B+2$ steps (reversibility). At $z$, every mark is within $\rho$ of the right bit. So for a
start law $\le c\,\pi$ and any order, the expected largest mark error of the round is at most
$c\,[\,(1-\pi(z))+\pi(z)(B+4)\rho\,]=c\,\pi(z)(B+5)\rho$.

**P5. The bound on $U$.** [S4] P3 and P4 give $\mathbb E[V_ie_i\mid\mathcal H]\le\mathbb P(V_i=1\mid\mathcal H)\,v$
(the visit probability depends on the burn-in orders only; the round bound holds for every order). Averaging over
particles and taking $\mathbb E_0$: $\mathbb E_0U\le(1-\mathbb E_0b)\,v$. Linearity only: no independence between
particles or islands. This is part (a); (a)1 is Markov's inequality and
$|\mathrm{PIP}_j-\mathbf 1\{j\in z\}|\le1-\pi(z)$.

**P6. Part (b)1 and the rate.** [IN, S4; M4] $B_n\le16$ and IN give $v_n\to0$ in probability. Then
$\mathbb P(J_n,D_n>b_n+\varepsilon)\le\mathbb E[\mathbf 1_{J_n}\min\{1,v_n/\varepsilon\}]\to0$ (bounded convergence;
$J_n$ and $v_n$ are functions of data and calibration). Conditional Markov also gives $U_n=O_P(\rho_n)$: the rate.

**P7. Median model.** [IN] $\widehat{\mathrm{MPM}}\ne z$ forces $D\ge1/2$ (a member of $z$ at or below one half, or a
non-member above it). On $\{b\le\tfrac12-\delta\}$ this forces $U\ge\delta$: probability at most $v/\delta$. With IN:
(b)2.

**P8. Best model.** [IN, S1; M5] If $\pi(z)>1/2$, every other model has mass below one half, so $z$ is the
$\succ$-largest element of $\Omega$; then $\widehat{\mathrm{HPM}}=z$ exactly when $z$ is scored. A visiting particle
occupies $z$, so $z$ is scored when $b<1$ (M5). IN gives $\mathbb P(\pi_n(z_n)\le1/2)\to0$: (b)3.

**P9. Reported quantities.** [S5, S6] All of the above is for the uninterrupted run (S5); on completion the guarded run
reports the same quantities, so every bound is a bound on "completed and wrong". On the enumeration branch (S6) the
outputs are exact: $\max_j|\mathrm{PIP}_j-\mathbf 1\{j\in z\}|\le1-\pi(z)$ and $\mathrm{MPM}=\mathrm{HPM}=z$ when
$\pi(z)>1/2$.

**P10. Corollaries.** [N1, N2, IN] 5.1: split on $\{b_n\le\tfrac12-\delta\}$; its complement has vanishing
probability by N1; on it apply (b)2 and (b)3 ($b_n<1$). The margin claim is (b)1 with $\varepsilon=\delta/2$.
5.2: (b)1 with N2. 5.3: substitute the supplier of IN.

**P11. Proposition 5.4.** [S1–S4; M1, M3, M6; IN for the limits]
(1) Upper side: the end of burn-in is a check time, so a non-visiting particle is not at $z$ there:
$\bar d\le1-\bar\mu(z)\le1-\pi(z)+\|\bar\mu-\pi\|_{\rm TV}$. Lower side: by P3 the visited part $Q$ of a particle's law,
normalised, satisfies $\pi(z)Q\le\pi$, so it overlaps $\pi$ by at least $\pi(z)$; convexity of the distance.
$\mathbb E_0b=\bar d$ and $b\in[0,1]$ turn this into the equivalence with (V0).
(2) Take $g$ = "no visit" in M6: $N^{-1}\sum_ig=b_r$, and a stationary chain is at $z$ at the entry time with
probability $\pi(z)$, so $\bar\pi(g)\le1-\pi(z)$. Then $\mathbb E_0b_r\le\mathbb E_0[W_rb_r]+\mathbb E_0(1-W_r)^+$, and
$b_r\le\mathbf 1\{W_r<a\}+W_rb_r/a$. Per island; averaged over islands for the pooled $b$.
(3) $\mathbb E_0(1-W_r)^+=\tfrac12\mathbb E_0|W_r-1|\le\tfrac12\sqrt{T(M_n-1)/N}$ by $\mathbb E_0W_r=1$ and Theorem 4
part 2.

Every assumption of §3 is used: IN (P6–P8, P10, P11), S1–S7 (P1, P3–P6, P8, P9, P11), N1 and N2 (P10).

---

## 5. Empirical properties (fixed now, before any run)

Two properties need empirical support: N1 (V½) and N2 (V0). Grid: the owner's, unchanged (550 fits).

### 5.1 Quantities

**Logged by the instrumented v3 engine** (new; output-neutral), per final island $r$ and particle $i$:
`first_visit` $\in\{0,1,\dots,L\}$ or `NA`. Value 0 = at the target at entry to burn-in; `NA` = no visit.
- Target = $S_0$ in the engine's retained coordinates; exact support comparison (not a hash alone).
- Check schedule: preferred, after every elementary step that changes the state (and the entry state). Fallback: the
  entry state and the end of each burn-in round. The lead states which one was used. The fallback gives
  $b_n^{\rm end}\ge b_n$, so every threshold below is then harder to pass, never easier.
- All four islands. Visits during the bridge or the measured rounds are not counted.

**Per fit, from the log:** $b_n$ = share of `NA` among the $m=4N$ particles; $b_n(\ell)$ = share with no visit up to
round $\ell$ ($\ell=0,\dots,L$; $b_n(L)=b_n$); per-island shares $b_{n,r}$.

**Already reported by the engine or the harness:** status and branch; $N,L,T,B$; `pip_primary`; `mpm`; `hpm`, `hpm_F`;
per-island $\log\hat Z_r$; `log_Z`; `log_Z_list` and the top store; $F(S_0)$ by direct scoring of $S_0$ on the fit's
data (the harness's `logpost_S0`).

**Derived per fit.**
- $\pi^{\rm ub}_n:=\exp\{F(S_0)-\log(Z_{\rm list}+\mathbf 1\{S_0\notin\text{store}\}e^{F(S_0)})\}$. Since
  $Z\ge Z_{\rm list}$, this is a deterministic **upper** bound on $\Pi(S_0\mid D_n)$.
- **Regime certificate** $\mathcal R_n:=\{\pi^{\rm ub}_n\ge1/4\}$. A fit outside $\mathcal R_n$ is *proved* to have
  $\Pi(S_0\mid D_n)<1/4$: it is outside the premise IN by a certificate that does not depend on the sampler having
  succeeded. (If any scored model beats $S_0$, then $\pi^{\rm ub}_n<1/2$.) Under IN, $\mathbb P(\mathcal R_n^c)\to0$,
  so intersecting with $\mathcal R_n$ does not weaken N1 or N2 asymptotically.
- $D_n$, and the flags $\widehat{\mathrm{MPM}}=S_0$, $\widehat{\mathrm{HPM}}=S_0$.

**Per-cell bound (all properties).** A cell has 50 seeds; every attempted fit is in the denominator. For an event
with $x$ occurrences among $n_c$ fits, the bound is the Clopper–Pearson one-sided 95% upper limit $u(x,n_c)$:
$u(0,50)=0.058$, $u(1,50)=0.091$, $u(2,50)=0.121$, $u(3,50)=0.148$.
A fit that does not launch or does not complete counts as an occurrence of the event (with $b_n:=1$), unless it failed
for an infrastructure reason and is rerun with the same seed; such reruns are listed.

### 5.2 Properties and thresholds

**E1 (supports N1, visiting majority; $\delta=0.05$).**
- Event: $X_n=\mathcal R_n\cap\{b_n>0.45\}$.
- Cells: the 6 main cells and the 3 equicorrelated cells (9 cells).
- **Pass:** in every cell $u(x_c,50)\le0.10$, that is, at most 1 occurrence in 50.
- Informative only if at least 30 of the 50 fits of the cell are in $\mathcal R_n$; a cell below 30 is reported as not
  passed.

**E2 (supports N2, discovery).**
- Event: $Y_n=\mathcal R_n\cap\{b_n>0.05\}$.
- Cells: the 3 equicorrelated cells. This is the only arm inside the premise IN: Theorem 2(b) holds there at every
  tested $n$, so $\Pi(S_0\mid D_n)$ is near one. It is also outside every proved sufficient regime: there
  $\pi_0(S_0)\le(p-1)e^{-cn}$ and $M_n\ge e^{cn}/\{2(p-1)\}$ with probability tending to one (`EXAMPLES.md`; a
  line-checked derivation, not yet independently reviewed).
- **Pass:** (i) in every cell at most 1 occurrence in 50 ($u\le0.10$); (ii) no worsening with $n$: the cell mean
  $\bar b$ satisfies $\bar b(n=1000)\le\max\{\bar b(n=200),\,0.01\}$; (iii) the arm is in the regime: in every cell at
  least 45 of 50 fits have $\pi^{\rm ub}_n\ge1/2$.
- Main arm: the same event is **reported** (counts at $0.05$ and $0.10$, with bounds) but has **no pass threshold**.
  Along S1 the effects are a fixed multiple of $\sqrt{\log p/n}$, the posterior mass of $S_0$ stays well below one
  (0.06 to 0.6 in the stored fits), and N2 is a statement about the regime where that mass tends to one.

**C0 (instrument check; SNR 1 control; no assumption depends on it).**
- In control fits with $F(\widehat{\mathrm{HPM}})-F(S_0)\ge\log1000$ the target has posterior mass below $10^{-3}$, and
  particles should essentially never be at it.
- **Pass:** in each control cell, at most 1 such fit has $b_n<0.9$. A cell with fewer than 10 such fits is reported as
  not assessable. A failure means the logger over-reports visits (or the particles are grossly non-stationary); E1 and
  E2 are then not accepted until it is explained.

**Standing instrument rule (protocol).** All engine outputs bit-identical with logging on, logging off and the
unmodified engine, on test fits of all three arm shapes, including a fit with $L$ at its minimum and a fit where some
particle visits and leaves the target.

### 5.3 Reported without threshold (description, fixed in advance)
- Per cell: mean, median, 90th percentile and maximum of $b_n$; counts and bounds for $\{b_n>t\}$,
  $t\in\{0.05,0.10,0.45\}$, with and without $\mathcal R_n$; the number of fits in $\mathcal R_n$.
- The first-visit curve $\ell\mapsto$ cell mean of $b_n(\ell)$: what the bridge delivers ($\ell=0$) and what burn-in
  adds; and $b_n(L-2)-b_n(L)$, the share still arriving in the last two rounds.
- Per fit: $D_n$ against $b_n$; the two model flags against $\{b_n\le0.45\}$; $\pi^{\rm ub}_n$;
  $\log\hat Z_r-F(S_0)$ per island (the evidence quantity of Proposition 5.4(2)); completion status.
- Every attempted fit listed by cell and seed, failures included and explained; nothing selected.

### 5.4 Why these thresholds
- $0.45=\tfrac12-\delta$ with $\delta=0.05$ is the quantity (b)2 needs. $0.05$ is "a small share" for (V0). With 50
  seeds, one occurrence still gives a per-cell bound below 10%; two do not.
- The floor $1/4$ in $\mathcal R_n$: a small local check (pure Python, one minute; a product-form toy posterior with a
  **stationary** start, $L\in\{8,10\}$; not the engine and not evidence for N1 or N2) gives non-visit shares below
  $0.01$ when $\pi(z)\ge0.4$, at most $0.08$ at $\pi(z)=0.25$ with the coarse schedule, and $0.3$ to $0.6$ at
  $\pi(z)\le0.1$ with the coarse schedule. So below about one quarter even an exact sampler can miss a majority
  threshold, and such fits say nothing about N1. Above it the direct threshold $0.45$ is a fair test.
- Shipped budgets in the grid (from `v3_budgets`): $R=4$; at tier 0, $N=2{,}500$ for $p\le2{,}500$ and $N=10^4$ for
  $p=10^4$ (tier 1 multiplies $N$ by four; the lead reports the tier of each fit); $L=8,9,10$ for $n=200,500,1000$;
  $B=14$ at $n=200$ and $16$ otherwise.

---

## 6. Open points

1. **Status of N1 and N2 beyond the proved cases.** Whether A1–A7′ imply (V½) or (V0) at the shipped budgets is open.
   The theorem does not need them; the corollaries do, on empirical backing.
2. **N2 has one arm inside its premise.** The fixed grid contains a single design (equicorrelated, one true
   predictor) where $\Pi(S_0\mid D_n)$ is near one. E2 can only pass or fail there. The main arm supports N1 directly
   and N2 descriptively.
3. **Check schedule and entry state.** The statement uses every elementary step; the logger may use round ends. Both
   are covered (§1). The lead must confirm that the entry state (round 0) is logged, and what is logged when $L$ is at
   its minimum.
4. **Equicorrelated arm inputs to fix before the run** (not metrics): the value of $\rho$ and of the noise variance
   (`ASTRA_R2.md` §3 fixes neither), and the numerical value of the full $C_{\rm sel}(1,1)$, which needs the proof
   constant $C_*$ at $(s,A)=(1,1)$.
5. **Facts M1–M6** are definitions and proved results of Theorem 4, not ledger rows. If the judge wants M4
   ($B\le16$) or M5 (every occupied model is scored) as rows, they would be NEW, route Fundamental (definition of the
   method, code lines in §3). M5 is stated in `THM4.md` §1.4 only in a parenthesis; phase 2 must prove it from the code.
6. **Scope: the v3 engine.** Definition 1 was matched to v3.1.1 only (`THM4.md` O2). Nothing here covers the 1M engine.
7. **Sharpness for regression posteriors.** Remark R1 uses abstract weights. Constructions inside A1–A7′ exist in the
   earlier attempt's supplement (O1, O2); I did not re-derive them.
8. **Window.** The visit window could also include the last bridge round (it runs at temperature one after the last
   resampling); the proof is the same and $b_n$ can only decrease. Not adopted: the logger covers burn-in.
9. **Old start-law condition.** $\pi_0(z_n)\to1$ implies (V0) through an earlier departmental bound
   ($\mathbb E|W_r-1|\le2\max\{\cdot\}$, W3-SAMP C). Not included in 5.4: I did not re-verify that bound.
10. **Phase 2 obligations already visible:** the measurable handling of a random calibration and of $J_n$
    (`THM4.md` Lemma 1(b) pattern); a written proof of R1 or its removal; the constant $(B+5)$ is not optimised and
    does not matter for any limit.
11. **Wording for the paper.** The S1 arm is a threshold design below the sufficient constant of Theorem 2(b); it
    measures visiting at posterior masses below the theorem's regime. It must not be described as an instance of the
    premise IN.

## 7. Sources

**Used in the sketch.** Theorem 4 (`THM4.md`, final): Definition 1, Lemmas 1, 3–6, (3.1), part 2, §3.8. Elementary
facts only otherwise (Markov's inequality; reversibility; total variation as one minus overlap). No external theorem
is used for credibility, so there is no Literature item to verify.

**Context only (not backing).** Y. Yang, M. J. Wainwright and M. I. Jordan (2016), "On the computational complexity of
high-dimensional Bayesian variable selection", *The Annals of Statistics* 44(6), 2497–2532, DOI 10.1214/15-AOS1417. I
did not read it for this draft; the HQ advisers report that its rapid-mixing theorem does not transfer (different
prior, size cap and chain).

**Unreachable sources.** None needed.
