# Corollary 3 (coefficient contraction under misspecification), phase 1, round 1: DRAFT_F

Prover-F, 2026-12-06. Base: `dept/theory-cor3` `d3aa58c6`. Protocol: `Docs/HQ/THEORY_PROTOCOL.md`. I did not open any
other file of `Theory_work/Dept/cor3/phase1/`. Paths are relative to `Theory_work/` unless they start with `Docs/`.
[LS] = `Dept/wave1_plan/LOCKED_STATEMENTS.md` (v1.1). [PM] = `Dept/wave2/M/PROOF.md` (v1.2 with the LOCK v1.1 edit).
[PD] = `Dept/wave2/D/PROOF.md` (v1.1). [HL] = `Dept/wave2/shared/L-HELL.md`. [DES] = `Dept/wave2/shared/L-DES.md` (v1.1).
[SC] = `Dept/wave2/shared/L-SCORE.md`. [BR] = `Dept/a6_snr/BRIDGE.md`. **Theorem 3** = Thm M of [LS]; **Corollary 2** =
Cor M1 of [LS], with A9′. Nothing here uses B1 (`dept/theory-b1`, ledger rows L-28 onward).

## 0. Summary

- **Statement.** Two parts, each with two items.
  - **Part I, fixed candidates, any response law (input: Theorem 3).** (I-a) Under A8(a) the posterior of the
    coefficients and of the variance concentrates at $(\beta^{\mathcal C},\sigma^2_{\mathcal C})$, almost surely.
    (I-b) Under A8(a) and A8(b) the coefficients contract at the rate $n^{-1/2}$, in probability.
  - **Part II, many candidates, $|\mathcal C|\le n^A$ (input: Corollary 2, with A9′).** (II-a) Under the hypotheses of
    Corollary 2(i), with **no beta-min and no fixed eigenvalue floor**, the coefficients contract at the rate
    $\sigma_{\mathcal C}\sqrt{\log n/n}$ in the **prediction norm** $\operatorname{sd}\{x_{\mathcal C}^\top(\beta-\beta^{\mathcal C})\}$,
    and $\sigma^2/\sigma^2_{\mathcal C}$ contracts at the same rate. (II-b) Under the hypotheses of Corollary 2(ii)(b)
    (exact selection), the posterior of $\beta$ is the posterior of the oracle model up to $O_P(\sqrt{\log n/n})$ in
    total variation, and the coefficients contract at the rate $\sigma_{\mathcal C}/\sqrt n$ in the standardised
    Euclidean norm.
- **New beyond the selection result?** (I-a) and (II-a) do not follow from selection; they are the density results
  (Theorem 3(i), Corollary 2(i)) read in coefficient units, through one new deterministic lemma. (I-b) is new: Theorem 3
  has no rate. (II-b) is a short consequence of exact selection and conjugacy; its content is the rate without the
  logarithm. Details in §1.6.
- **Assumptions.** All "uses": L-08 (Part I); L-09, L-10 and the candidate forms of L-03 … L-06 (II-a); in addition the
  candidate form of L-07 (II-b). **No NEW row, no CHANGES.** No Empirical route, no experiment.
- **One open point matters** (§4, O-1): (II-a) uses the bound on the posterior model size that the proof of Theorem D
  establishes together with the Hellinger bound ([PD] §6 Steps 3–5) but that the signed statement of Corollary 2(i)
  does not display. A fallback that uses the literal conclusion only is given.

## 1. Statement

### 1.1 Setting and norms

The setting is that of [LS] §0. A posterior draw is $(S,\beta,\sigma^2)$, in original units, with $\beta_j=0$ for
$j\notin S$. The pseudo-true objects $(\alpha_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C})$, $S_0^{\mathcal C}$,
$f_0$ and the posterior $\Pi(\cdot\mid D_n^{\mathcal C})$ computed from the candidate data are those of [LS] §1 and
Thm M. $r_n=\sqrt{\log n/n}$, $\epsilon_n=\sqrt{M\log n/n}$. Data sets outside the proof domain count as failures.

For $\delta\in\mathbb R^{\mathcal C}$:
$$\|\delta\|_{\rm pr}:=\big\{\delta^\top\operatorname{Var}(x_{\mathcal C})\,\delta\big\}^{1/2}=\operatorname{sd}\big(x_{\mathcal C}^\top\delta\big),\qquad
\|\delta\|_{\rm st}:=\Big\{\sum_{j\in\mathcal C}\operatorname{Var}(x_j)\,\delta_j^2\Big\}^{1/2}.$$
$\|\beta-\beta^{\mathcal C}\|_{\rm pr}$ is the root mean squared difference, at a new observation, between the fitted
linear predictor and the best linear predictor (centred). $\|\cdot\|_{\rm st}$ is the Euclidean norm of the
coefficients of the standardised predictors. Both are unchanged when a predictor is rescaled; divided by
$\sigma_{\mathcal C}$ they are also unchanged when the response is rescaled. If $\delta$ is supported on a set $U$,
$$\lambda_{\min}\{\operatorname{Corr}(x_U)\}\,\|\delta\|_{\rm st}^2\ \le\ \|\delta\|_{\rm pr}^2\ \le\ |U|\,\|\delta\|_{\rm st}^2,\qquad
\operatorname{sd}(x_j)\,|\delta_j|\le\|\delta\|_{\rm st}.\tag{1.1}$$

### 1.2 Corollary 3, Part I (fixed candidates, any response law)

Assume A8(a).

- **(I-a) Consistency.** $P^*$-almost surely (one null set for all $\epsilon$; it is the null set of Theorem 3(i)),
  for every fixed $\epsilon>0$,
  $$\Pi\big\{\|\beta-\beta^{\mathcal C}\|_2>\epsilon\ \ \text{or}\ \ |\sigma^2-\sigma^2_{\mathcal C}|>\epsilon\ \big|\ D_n^{\mathcal C}\big\}\longrightarrow0 .$$
- **(I-b) Rate.** If in addition A8(b) holds, then for every sequence $M_n\to\infty$,
  $$\Pi\big\{\|\beta-\beta^{\mathcal C}\|_2>M_n/\sqrt n\ \big|\ D_n^{\mathcal C}\big\}\longrightarrow0\qquad\text{in }P^*\text{-probability.}$$

The law is fixed, so $\|\cdot\|_2$, $\|\cdot\|_{\rm pr}$ and $\|\cdot\|_{\rm st}$ are equivalent and either may be used.

### 1.3 Corollary 3, Part II (many candidates)

Let $\mathcal C=\mathcal C_n$ be fixed before the data are seen, with $2\le|\mathcal C|\le n^A$, $A\ge1$ fixed. Assume A9′
and A10, and A4–A6 for the candidate problem (the hypotheses of Corollary 2(i)).

- **(II-a) No signal condition.** Let $c_H$, $M_0$ be the constants of Corollary 2(i). There are a constant $C_1$,
  depending only on $(s_{\mathcal C},A,c_\psi,\bar\kappa)$, and a constant $C_L$ depending only on $L$ (one may take
  $C_L=162L^2$), such that, for every fixed $M\ge M_0$ and all $n\ge n_1(M)$,
  $$P^*\Big[\Pi\Big\{\|\beta-\beta^{\mathcal C}\|_{\rm pr}>C_L\,\sigma_{\mathcal C}\,\epsilon_n\ \ \text{or}\ \ \Big|\frac{\sigma^2}{\sigma^2_{\mathcal C}}-1\Big|>8\,\epsilon_n\ \ \text{or}\ \ |S|>|S_0^{\mathcal C}|+C_1M\ \Big|\ D_n^{\mathcal C}\Big\}>n^{-c_HM}\Big]\le n^{-c_HM}.$$
  In particular, with $C:=C_L\sqrt{M_0}$,
  $$\Pi\big\{\|\beta-\beta^{\mathcal C}\|_{\rm pr}>C\,\sigma_{\mathcal C}\sqrt{\log n/n}\ \big|\ D_n^{\mathcal C}\big\}\longrightarrow0\qquad\text{in }P^*\text{-probability.}$$
  *Euclidean form (same event, no further assumption).* Put $m_M:=2s_{\mathcal C}+\lceil C_1M\rceil$ and
  $\phi_n(M):=\min\{\lambda_{\min}\operatorname{Corr}(x_U):\ S_0^{\mathcal C}\subseteq U\subseteq\mathcal C,\ 1\le|U|\le m_M\}$.
  The display holds with its first clause replaced by
  $\|\beta-\beta^{\mathcal C}\|_{\rm st}>C_L\,\sigma_{\mathcal C}\,\epsilon_n/\sqrt{\phi_n(M)}$.
- **(II-b) Under exact selection.** Suppose also $1\le|S_0^{\mathcal C}|$ and that A7′(a) and A7′(b) hold for the
  candidate problem with a fixed $C_\beta>C_{\rm sel}(s_{\mathcal C},A)$ (the hypotheses of Corollary 2(ii)(b)). Then,
  for every data set with a defined posterior that gives $S_0^{\mathcal C}$ positive probability,
  $$\sup_B\big|\Pi(\beta\in B\mid D_n^{\mathcal C})-\Pi(\beta\in B\mid S=S_0^{\mathcal C},D_n^{\mathcal C})\big|\ \le\ 1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\ =\ O_P(r_n),$$
  and there is $R_n=O_P(1)$ such that, for every $M>0$,
  $$\Pi\big\{\|\beta-\beta^{\mathcal C}\|_{\rm st}>M\,\sigma_{\mathcal C}/\sqrt n\ \big|\ D_n^{\mathcal C}\big\}\ \le\ \big\{1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\big\}+R_n/M^2 .$$
  Hence, for every $M_n\to\infty$,
  $\Pi\{\|\beta-\beta^{\mathcal C}\|_{\rm st}>M_n\sigma_{\mathcal C}/\sqrt n\mid D_n^{\mathcal C}\}\to0$ in $P^*$-probability.
  The same holds for $\|\cdot\|_{\rm pr}$ (on $S=S_0^{\mathcal C}$, $\|\cdot\|_{\rm pr}\le\sqrt{s_{\mathcal C}}\,\|\cdot\|_{\rm st}$).
  $O_P$ and the starting indices are read as in [LS] Thm S note 5, with the candidate-problem $n_c$ and $n_\beta$.

Thresholds. $n_1(M)$ is the largest of: the threshold $n_0(M)$ of Corollary 2(i); the least $n$ from which
$\epsilon_n\le1/(29L^2)$; and the least $n$ with $m_M\le(C_qM+1)\log n$ ($C_q$ computed at $s_{\mathcal C}$), so that the
sets $U$ lie in the window on which Corollary 2(i) already uses A4. It depends on $M$, the fixed constants and the
sequence thresholds of A4–A5, as in [LS] §0.

### 1.4 Plain English

*Part I.* With a fixed set of candidates and any law of the response, the posterior of the coefficients settles on the
coefficients of the best linear predictor from the candidates, and the posterior of the variance on its residual
variance. If the scores have finite variance, the coefficients are within any slowly growing multiple of $1/\sqrt n$ of
their targets.

*Part II.* With many candidates that leave normal noise behind (A9′): (II-a) without asking any effect to be large, and
without a fixed eigenvalue floor, the fitted linear predictor is within a constant times
$\sigma_{\mathcal C}\sqrt{\log n/n}$ of the best linear predictor, in root mean square at a new observation; the fitted
variance is within the same relative distance of $\sigma^2_{\mathcal C}$; and the fitted models have at most a fixed
number of predictors beyond the target. (II-b) If every nonzero projected effect is above the selection threshold, the
posterior of the coefficients is, up to probability $O(\sqrt{\log n/n})$, the posterior one would have had knowing the
target support, and the coefficients are within any slowly growing multiple of $\sigma_{\mathcal C}/\sqrt n$ of their
targets.

In both parts the target is $\beta^{\mathcal C}$, the best linear predictor from the candidates. It need not be the
full-model coefficient: under A1, $\beta^{\mathcal C}=\beta^*_{\mathcal C}+\gamma$ ([LS], remark after A9′).

### 1.5 Notes that travel with the statement

1. **Individual coefficients in (II-a).** By (1.1), each standardised coefficient error
   $\operatorname{sd}(x_j)|\beta_j-\beta^{\mathcal C}_j|$ is at most $C_L\sigma_{\mathcal C}\epsilon_n/\sqrt{\phi_n(M)}$ on the
   same event. $\phi_n(M)$ is a property of the design, not an assumption. If it is bounded below by a fixed number
   (for instance under the population Riesz condition used as the stronger condition in the tests of L-05 and L-07(a)),
   every coefficient is recovered at the rate $\sigma_{\mathcal C}\sqrt{\log n/n}$. Under A5 alone it may be as small as
   $c_\psi/n$, and then (II-a) says nothing about individual coefficients: two candidates with correlation
   $1-c_\psi/n$ can exchange a standardised effect $b$ at a cost $2b^2c_\psi/n$ in squared prediction norm, far below the
   rate. This is why the main form uses the prediction norm.
2. **Rate in (II-a).** Expected to be unimprovable without a signal condition: in the two-candidate example of [LS]
   Cor M1(ii) (one effect $C_\beta\sqrt{\log(2\sqrt n)/n}$, $C_\beta<\sqrt2$) the posterior moves to models without the
   active candidate, where $\|\beta-\beta^{\mathcal C}\|_{\rm pr}$ equals that effect. The paper's Lemma
   `lem:B-aux-below` states that the true model loses its mass; that the mass goes to models omitting the active
   candidate is a short extension, to be written in phase 2. A remark outside the statement.
3. **Rate in (I-b) and (II-b).** $n^{-1/2}$ is the rate of the least-squares estimator on a fixed set of predictors.
   (I-b) is not claimed under A8(a) alone: without finite score variance the least-squares estimator itself need not be
   $\sqrt n$-consistent.
4. **Not claimed: calibrated uncertainty.** In Part I the posterior spread of $\beta$ is of the model-based order
   $\sigma^2_{\mathcal C}\operatorname{Var}(x_{S})^{-1}/n$, while the sampling variability of its centre has the sandwich
   form, which differs unless $E(\varepsilon^2_{\mathcal C}\mid x_{\mathcal C})$ is constant. The corollary gives the
   location and the rate, not the coverage of credible sets ([LS] Thm M plain English says the same).
5. **Not claimed:** a general response law with many candidates (that is B1); a sup-norm bound without $\phi_n$;
   anything about $\beta^*$ when it differs from $\beta^{\mathcal C}$; a bound uniform over laws at a single $n$ in
   (I-b), (II-b).
6. **Optional addendum to (I-b)** (merge decision): almost surely, for every $M_n\to\infty$,
   $\Pi\{\|\beta-\beta^{\mathcal C}\|_2>M_n\sqrt{\log\log n/n}\mid D_n^{\mathcal C}\}\to0$. Same proof with [PM] Lemma L in
   place of Chebyshev's inequality.
7. **Intercept.** In (I-a) and (II-a) the plug-in intercept $\bar y-\bar x^\top\beta$ is controlled as well: the proofs
   bound $E_x\{(\hat a+x^\top\beta)-(\alpha_{\mathcal C}+x^\top\beta^{\mathcal C})\}^2$, which is
   $\|\beta-\beta^{\mathcal C}\|_{\rm pr}^2$ plus the squared error of the fitted mean at $x=Ex_{\mathcal C}$. It is left out of
   the statement to keep it short.

### 1.6 Is it new beyond the selection result, and why state it

| Item | Implied by the selection result (Thm M(ii)–(iii), Cor M1(ii))? | Relation to the density result | Why state it |
|---|---|---|---|
| (I-a) | No. Selection says which coefficients are nonzero, not that their values converge. | Equivalent to Thm M(i) for a fixed law (Lemma ID below and [HL]). The convergence is already proved inside [PM] §6, Step 3. New as a statement; no new mathematics. | Users read coefficients, not Hellinger distances. |
| (I-b) | No. | Not implied: Thm M has no rate in any part. Uses inclusion (Thm M(ii)), not exact support, and the moment condition A8(b) that Thm M(iii) already has. | Gives Part I a rate; shows A8(b) buys the $n^{-1/2}$ rate as well as exclusion. |
| (II-a) | No. Cor M1(ii) needs A7′(a) and the beta-min A7′(b); (II-a) needs neither. | It is Cor M1(i), with the model-size bound of its proof, read in coefficient units through Lemma HL below. [LS] says of Cor M1(i): "it says nothing about … individual coefficients". (II-a) fills that gap: always for the linear predictor, and for single coefficients through $\phi_n$. | The only coefficient statement that holds when some effects are below the detection threshold. I recommend it as the headline. |
| (II-b) | Yes, in one page: exact selection, the conjugate posterior given the model ([SC] (2)), and a design event. | Rate $n^{-1/2}$, better than (II-a) by $\sqrt{\log n}$. | The oracle property in one line. It can be a remark if the paper is tight. |

## 2. Assumptions

### 2.1 Tags

| Assumption | Tag | Used by | Own use in Corollary 3 (beyond the input theorem) |
|---|---|---|---|
| A8(a) fixed candidates, second moments, nonsingular $\operatorname{Var}(x_{\mathcal C})$, $\sigma^2_{\mathcal C}>0$ | uses L-08, part (a) | (I-a), (I-b) | identifiability constant of Lemma ID; almost-sure limits in (I-b) |
| A8(b) $E(x_j^2\varepsilon^2_{\mathcal C})<\infty$ | uses L-08, part (b) | (I-b) | the $\sqrt n$ scale of the posterior centre |
| A9′ Gaussian residual given the candidates | uses L-09 | (II-a), (II-b) | (II-a): $f_0$ is a Gaussian linear law with the candidates' marginal; (II-b): residual vector with mean 0, variance $\sigma^2_{\mathcal C}$, independent of the design |
| A10 sparse pseudo-true model | uses L-10 | (II-a), (II-b) | sets $U$ of bounded size; $|S_0^{\mathcal C}|\le s_{\mathcal C}$ in the constants |
| A3, candidate form ($2\le|\mathcal C|\le n^A$) | uses L-03 | (II-a), (II-b) | probability of the design event in (II-b) |
| A4, candidate form | uses L-04 | (II-a), (II-b) | (II-a): fourth-moment bound in Lemma HL; (II-b): design event on $S_0^{\mathcal C}$ |
| A5, candidate form | uses L-05 | (II-a), (II-b) | none; through Corollary 2 only |
| A6, candidate form | uses L-06 | (II-a), (II-b) | (II-b): shrinkage bias and the size of $s_y^2$ |
| A7′(a), candidate form | uses L-07, part (a) | (II-b) | floor on $S_0^{\mathcal C}$ (the case $J=\emptyset$) |
| A7′(b), candidate form, $C_\beta>C_{\rm sel}(s_{\mathcal C},A)$ | uses L-07, part (b) | (II-b) | none; through Corollary 2(ii)(b) only |

L-01 and L-02 enter only as "via A9′" and "via A10", as in [LS] §1a. **No NEW row. No CHANGES.** $\phi_n(M)$, $M_n$,
and the restriction $1\le|S_0^{\mathcal C}|$ in (II-b) are not assumptions on the law. L-28 onward are not used.

### 2.2 Credibility

All rows are existing rows; no new credibility route is needed for Corollary 3 itself. Status in
`Theory_work/LEDGER.md` at `d3aa58c6`: L-03, L-04, L-05, L-06, L-07, L-10 passed; **L-08 and L-09 "not yet
verified"** (no test recorded). Their tests belong to Theorem 3 and Corollary 2; Corollary 3 cannot reach a phase 1
safe stop before they are recorded (§4, O-5, with pointers). No Empirical route is proposed and no experiment is needed.

## 3. Proof sketch

Notation of [PM] §1: for a draw, $\hat a=\bar y-\bar x^\top\beta$,
$\Delta(x)=(\hat a+x^\top\beta)-(\alpha_{\mathcal C}+x^\top\beta^{\mathcal C})$, $\delta=\beta-\beta^{\mathcal C}$, $v=\sigma^2$.
By [HL] §4 (H.2–H.3; a pure identity, no condition on the law),
$$1-d_H^2(f,f_0)=A\cdot E_xB(x),\qquad A=\Big\{\frac{2\sqrt{v\sigma^2_{\mathcal C}}}{v+\sigma^2_{\mathcal C}}\Big\}^{1/2},\quad B(x)=\exp\Big\{-\frac{\Delta(x)^2}{4(v+\sigma^2_{\mathcal C})}\Big\},\tag{3.1}$$
with $A,B\in(0,1]$. Hence $d_H^2\ge1-A$ and $d_H^2\ge E_x\{1-B(x)\}$. [HL] bounds $d_H$ from above by the parameters;
the two lemmas below are the converse.

### 3.1 Two deterministic lemmas (new; both elementary)

**Lemma V (variance).** If $d_H(f,f_0)\le\epsilon\le\tfrac14$, then $|v/\sigma^2_{\mathcal C}-1|\le8\epsilon$ and
$v+\sigma^2_{\mathcal C}\le4\sigma^2_{\mathcal C}$.
*Sketch.* With $\rho=\sqrt v/\sigma_{\mathcal C}$, $1-A^2=(1-\rho)^2/(1+\rho^2)\le2(1-A)\le2\epsilon^2\le\tfrac18$. So
$\rho\in[0.58,1.70]$, $(1-\rho)^2\le7.8\,\epsilon^2$ and $|\rho^2-1|\le8\epsilon$.

**Lemma HL (Hellinger lower bound on sparse directions; uses A4).** Let $U\subseteq\mathcal C$ be a set on which the
inequality of A4 holds for every $w$ supported on $U$. Let the draw have $\operatorname{supp}\delta\subseteq U$ and
$d_H(f,f_0)\le\epsilon\le1/(29L^2)$. Then
$$E_x\Delta(x)^2=\big(\hat a-\alpha_{\mathcal C}+Ex_{\mathcal C}^\top\delta\big)^2+\|\delta\|_{\rm pr}^2\ \le\ C_L^2\,\sigma^2_{\mathcal C}\,\epsilon^2,\qquad C_L=162L^2 .$$
*Sketch.* By Lemma V and (3.1), $E_x\{1-\exp(-W^2)\}\le\epsilon^2$ with $W:=\Delta(x)/(4\sigma_{\mathcal C})$; since
$1-e^{-t}\ge(1-e^{-1})\min\{1,t\}$, $E\min\{1,W^2\}\le1.6\,\epsilon^2$. Write $\Delta(x)=a+w^\top\zeta$, $w_j=\operatorname{sd}(x_j)\delta_j$,
supported on $U$. A4 gives $E(w^\top\zeta)^4\le16L^4\operatorname{Var}(w^\top\zeta)^2$, so
$EW^4\le128L^4(EW^2)^2$. Paley–Zygmund: $P(W^2>EW^2/2)\ge1/(512L^4)$. Hence
$\min\{1,EW^2/2\}\le512L^4\cdot1.6\,\epsilon^2<1$, so $EW^2\le1639L^4\epsilon^2$, and $E_x\Delta^2=16\sigma^2_{\mathcal C}EW^2$.
*Why A4 is needed here.* Without a moment comparison, $\Delta(x)$ could be small with high probability and still have a
large variance; the Hellinger distance does not see that. Why only sparse directions: A4 is assumed only there; the
size bound supplies the sparsity.

**Lemma ID (identifiability for a fixed law; uses A8(a)).** Under A8(a), for every $\epsilon>0$ there is
$\eta(\epsilon)>0$ such that, for every $(a,b,v)\in\mathbb R\times\mathbb R^{\mathcal C}\times(0,\infty)$,
$d_H\{P_x\phi(y;a+x^\top b,v),f_0\}\le\eta(\epsilon)$ implies
$\|b-\beta^{\mathcal C}\|_2\le\epsilon$, $|v-\sigma^2_{\mathcal C}|\le\epsilon$ and $|a-\alpha_{\mathcal C}|\le\epsilon$.
*Sketch.* Lemma V gives the variance. For the mean, $\Delta(x)=u^\top Z$ with $Z=(1,x_{\mathcal C}^\top)^\top$,
$u=(a-\alpha_{\mathcal C},b-\beta^{\mathcal C})$. $\Gamma=EZZ^\top\succ0$ (A8(a); [PM] Lemma M0(a)), so $P(u^\top Z\ne0)>0$
for every unit $u$; a finite cover of the unit sphere gives $t_0,p_0>0$, depending on the law only, with
$P(|u^\top Z|\ge t_0\|u\|)\ge p_0$ for all $u$. Then $E_x\{1-B\}\ge(1-e^{-1})\,p_0\min\{1,t_0^2\|u\|^2/(16\sigma^2_{\mathcal C})\}$.
(Second moments only; no fourth moment is available under A8(a), which is why this lemma is qualitative.)

### 3.2 (I-a): from the conclusion of Theorem 3(i)

By Lemma ID, $\{\|\beta-\beta^{\mathcal C}\|_2>\epsilon\ \text{or}\ |\sigma^2-\sigma^2_{\mathcal C}|>\epsilon\}\subseteq\{d_H(f,f_0)>\eta(\epsilon)\}$
for every data set and every draw (Lemma ID holds for any intercept, so the plug-in intercept is covered). Theorem 3(i)
gives $\Pi\{d_H>\eta\mid D_n^{\mathcal C}\}\to0$ for every $\eta>0$ on one null set. **Input used: the conclusion of
Thm M(i) only.** A8(a) is used in Lemma ID.

### 3.3 (I-b): inclusion plus the conjugate posterior

Write $T=S_0^{\mathcal C}$, $u_i=\varepsilon_{\mathcal C,i}$.
1. $\Pi\{\|\beta-\beta^{\mathcal C}\|_2>t\mid D\}\le\Pi(S\not\supseteq T\mid D)+\sum_{S\supseteq T}\Pi\{\|\beta_S-\beta^{\mathcal C}_S\|_2>t\mid S,D\}$,
   a finite sum. The first term tends to 0 almost surely: **the conclusion of Thm M(ii)**.
2. For $S\supseteq T$, by [SC] (2)(c) and [PM] (6.3), $E[\|\beta_S-\beta^{\mathcal C}_S\|^2\mid S,D]$ is the squared error of
   the centre plus a spread term. The spread is $O(1/n)$ almost surely ([PM] §6 Step 3; A8(a)).
3. Centre. Because $S\supseteq T$, $y_i-\bar y=(x_{iS}-\bar x_S)^\top\beta^{\mathcal C}_S+u_i-\bar u$ exactly. With
   $A_n=\hat\Sigma_S+E_n$, $E_n=\hat D_S^2/\{(n+1)(n-1)\}$, [PM] §6 Step 3 gives
   $$\hat D_S^{-1}\bar\theta-\beta^{\mathcal C}_S=\frac n{n+1}A_n^{-1}\hat c_{Su}-\frac1{n+1}\beta^{\mathcal C}_S-\frac n{n+1}A_n^{-1}E_n\beta^{\mathcal C}_S,\qquad \hat c_{Su}=\frac1{n-1}\sum_i(x_{iS}-\bar x_S)u_i .$$
   $A_n^{-1}\to\operatorname{Var}(x_S)^{-1}$ almost surely (A8(a)), and the last two terms are $O(1/n)$.
   $\sum_i(x_{iS}-\bar x_S)u_i=\sum_i(x_{iS}-Ex_S)u_i-n(\bar x_S-Ex_S)\bar u$. The first sum has mean 0 (normal
   equations, [PM] Lemma M0(b)) and second moment $n\,E\|(x_S-Ex_S)\varepsilon_{\mathcal C}\|^2<\infty$: **this is A8(b)**.
   The second term is $n\cdot O_P(n^{-1/2})\cdot O_P(n^{-1/2})$ (second moments, A8(a)). So $\hat c_{Su}=O_P(n^{-1/2})$.
4. Hence $n\,E[\|\beta_S-\beta^{\mathcal C}_S\|^2\mid S,D]=O_P(1)$; Markov's inequality given $S$ at $t=M_n/\sqrt n$, and the
   finite sum of step 1.

### 3.4 (II-a): from Corollary 2(i) with its model-size clause

1. Under A9′ the candidate data satisfy A1 with $(\alpha_{\mathcal C},\beta^{\mathcal C},\sigma_{\mathcal C})$ and truth
   $f_0$ ([PM] Lemma R-M1; **A9′**, with **A10** as A2 and $2\le|\mathcal C|\le n^A$ as A3).
2. **Input D⁺.** For every fixed $M\ge M_0$ and $n\ge n_0(M)$,
   $$P^*\big[\Pi\{d_H(f,f_0)>\epsilon_n\ \ \text{or}\ \ |S|>|S_0^{\mathcal C}|+C_1M\mid D_n^{\mathcal C}\}>n^{-c_HM}\big]\le n^{-c_HM},\qquad C_1:=C'_\star/C_\star^2 .$$
   This is what [PD] §6 Steps 3–5 prove for any A1–A6 problem: the set $\mathrm{Bad}_t$ of Step 3 carries the size
   clause, with $t/\log n=M/C_\star^2$, and Step 5 bounds its posterior mass by $n^{-2c_HM}$ off an event of probability
   $n^{-c_HM}$. The signed statement keeps the first clause only (see O-1). Candidate **A4, A5, A6** enter here, through
   the input.
3. Fix $n\ge n_1(M)$ and a draw outside the bad set. Then $\operatorname{supp}\delta\subseteq U:=S\cup S_0^{\mathcal C}$
   with $|U|\le2s_{\mathcal C}+C_1M\le m_M$ (**A10**), and $m_M\le(C_qM+1)\log n$, so the inequality of **A4** holds on $U$.
   Lemma V and Lemma HL with $\epsilon=\epsilon_n\le1/(29L^2)$ give $|\sigma^2/\sigma^2_{\mathcal C}-1|\le8\epsilon_n$ and
   $\|\delta\|_{\rm pr}\le C_L\sigma_{\mathcal C}\epsilon_n$. So the bad set of (II-a) is contained in the bad set of D⁺, for
   every data set with a defined posterior; the probability bound is that of D⁺.
4. The "in particular": take $M=M_0$. The Euclidean form: (1.1) with this $U$.

*Second route (cross-check; uses the proof of Theorem D, not its conclusion).* Lemma X inside DIST-1
(`Wave3/W3-DIST/lemmas/DIST12.md` §D.4) bounds the posterior mass of
$\{\|X_S\theta-\mu\|^2>C_X\sigma^2t\}\cup\{|v/\sigma^2-1|>C_X\sqrt{t/n}\}\cup\{|S|>d_t\}$, and on the intercept event
$\bar\varepsilon^2\le2\sigma^2t/n$. By [HL] (H-id), $n^{-1}\sum_i\Delta(x_i)^2=\bar\varepsilon^2+\|X_S\theta-\mu\|^2/n$, and by
[DES] (ii), on the design event, $n^{-1}\sum_i\Delta(x_i)^2\ge\tfrac12E_x\Delta^2$ for sparse $\delta$. This gives (II-a)
with $C_L$ replaced by a constant of $(A,c_\psi,\bar\kappa)$, without Lemma HL. So the coefficient bound is what the
density proof establishes before it passes to the Hellinger distance. I propose the first route because it consumes
the theorem and not its internals; either can be the phase 2 proof.

### 3.5 (II-b): exact selection plus the conjugate posterior

Write $T=S_0^{\mathcal C}$, $\delta_n=1-\Pi(T\mid D)$.
1. Total variation. $\Pi(\beta\in B\mid D)=\sum_S\Pi(S\mid D)\Pi(\beta\in B\mid S,D)$, so the difference from
   $\Pi(\beta\in B\mid T,D)$ is at most $\delta_n$ in absolute value. $\delta_n=O_P(r_n)$: **the conclusion of Cor M1(ii)(b)**
   (candidate **A7′(a)**, **A7′(b)**, and all the hypotheses of (II-a), through the input).
2. So $\Pi\{\|\delta\|_{\rm st}>M\sigma_{\mathcal C}/\sqrt n\mid D\}\le\delta_n+R_n/M^2$ with
   $R_n:=n\,E[\|\beta-\beta^{\mathcal C}\|_{\rm st}^2\mid S=T,D]/\sigma^2_{\mathcal C}$ (Markov given $S=T$).
3. $R_n=O_P(1)$. Work on the design event $\mathcal E^+_{\rm des}$ of [DES] for the candidate problem (probability at
   least $1-5n^Ae^{-c_2n/L^4}$; **A3**, **A4**), on which $\tfrac12\le\hat s_j^2/\operatorname{Var}(x_j)\le2$, the signal energy
   satisfies $\|\mu\|^2\le2(n-1)\bar\kappa\sigma^2_{\mathcal C}$ (**A6**; [DES] (iv)′), and, by [DES] (ii) and **A7′(a)** with
   $J=\emptyset$, $\lambda_{\min}(G_T)\ge n\varphi^2/4$. Let $\theta^\circ=\hat D_T\beta^{\mathcal C}_T$; then
   $\|\delta\|_{\rm st}^2\le2\|\theta-\theta^\circ\|^2$ on $S=T$. By [SC] (2)(c), with $Y_c=X_T\theta^\circ+Cu$ (centring
   matrix $C$; exact, since $\operatorname{supp}\beta^{\mathcal C}=T$),
   $$\bar\theta-\theta^\circ=nH_T^{-1}X_T^\top u-H_T^{-1}(G_T+I)\theta^\circ,\qquad E[\|\theta-\theta^\circ\|^2\mid T,D]=\|\bar\theta-\theta^\circ\|^2+E[v\mid T,D]\;n\operatorname{tr}H_T^{-1}.$$
   - Noise term: given the design, $u$ has mean 0 and covariance $\sigma^2_{\mathcal C}I_n$ (**A9′**), so
     $E\|nH_T^{-1}X_T^\top u\|^2\le\sigma^2_{\mathcal C}\,s_{\mathcal C}/\lambda_{\min}(G_T)\le4s_{\mathcal C}\sigma^2_{\mathcal C}/(n\varphi^2)$.
   - Shrinkage bias: $\|H_T^{-1}(G_T+I)\|\le2/(n+1)$ and
     $\|\theta^\circ\|^2\le2\|\beta^{\mathcal C}\|_{\rm st}^2\le2\bar\kappa\sigma^2_{\mathcal C}/\varphi^2$ (**A6** with **A7′(a)**; [BR] Lemma BS).
     Order $\sigma^2_{\mathcal C}/n^2$.
   - Spread: $n\operatorname{tr}H_T^{-1}\le4s_{\mathcal C}/(n\varphi^2)$; $E[v\mid T,D]\le2s_y^2$ because $Q_T\le n-1$
     ([SC] (1)(c)); and $E[s_y^2\mid\text{design}]=\|\mu\|^2/(n-1)+\sigma^2_{\mathcal C}\le(2\bar\kappa+1)\sigma^2_{\mathcal C}$ (**A6**).
   Together $E^*[R_n\mathbf 1_{\mathcal E^+_{\rm des}}]\le C_R$ with $C_R$ of order $(1+\bar\kappa)(1+s_{\mathcal C})/\varphi^2$,
   so $R_n=O_P(1)$. Only the first two moments of the residual are used in this step; normality is used by the input.
4. The prediction norm: (1.1) with $U=T$, $|T|\le s_{\mathcal C}$ (**A10**).

### 3.6 Where each input is used

| Input | Where | What is consumed |
|---|---|---|
| Thm M(i) | (I-a) | the conclusion, with its null set |
| Thm M(ii) | (I-b), step 1 | the conclusion |
| Thm M(iii) | not used | — |
| Cor M1(i) | (II-a), step 2 | the conclusion, **with the size clause of its proof** (O-1) |
| Cor M1(ii)(a) | not used | — |
| Cor M1(ii)(b) | (II-b), step 1 | the conclusion $1-\Pi(S_0^{\mathcal C}\mid D)=O_P(r_n)$ |
| Checked lemmas | [HL] (affinity identity); [SC] (2) (conditional posterior); [DES] (design event); [PM] M0, F2, (6.3); [BR] BS | as cited above |

## 4. Open points

- **O-1 (the one that matters). The size clause.** (II-a) needs the posterior model size to be bounded, so that
  $\beta-\beta^{\mathcal C}$ is a sparse direction and A4 applies. The bound is proved jointly with the Hellinger bound
  ([PD] §6 Steps 3–5; reader form `Wave3/W3-DIST/STATEMENT.md` Theorem A(ii), registry `claims.tsv:488`,
  PROVED-CHECKED under the old A6; [PD] v1.1 covers the new A6), but [LS] Thm D and Cor M1(i) state the first clause
  only. Three ways, for the judge:
  (a) accept D⁺ as a checked lemma of the Theorem D proof (my proposal; no new mathematics);
  (b) add the size clause to the statement of Theorem 1 and Corollary 2(i) when Theorem 1 is signed (a strengthening of
  a conclusion, no assumption changes); Corollary 3 would then be marked as waiting on it;
  (c) fallback that uses the literal conclusion only: for every fixed integer $m\ge0$, the display of (II-a) holds
  with the event $\{\|\beta-\beta^{\mathcal C}\|_{\rm pr}>C_L\sigma_{\mathcal C}\epsilon_n\ \text{and}\ |S|\le m\}$ and no size
  clause. It is weaker (it says nothing about draws with large models) and I do not recommend it.
- **O-2. Form.** Which items go in the paper. My recommendation: headline (II-a) and (I-a)+(I-b); (II-b) as a remark.
  Whether the variance clause and the size clause stay in the display of (II-a) (they are free). Whether note 6 (the
  almost-sure form of (I-b)) is added.
- **O-3. Norm.** Main form in $\|\cdot\|_{\rm pr}$; Euclidean form through $\phi_n(M)$, with no assumption. An
  alternative is to assume a fixed floor on sets of $m_M$ candidates and state (II-a) in $\|\cdot\|_{\rm st}$; that would
  be a NEW row (the Riesz route of L-05 and L-07(a) would cover it), on a window that is not the one of A7′(a). I do
  not propose it.
- **O-4. Sharpness of $\sqrt{\log n/n}$ in (II-a)** (note 2): the extension of `lem:B-aux-below` is to be written in
  phase 2, or the note dropped.
- **O-5. L-08 and L-09 have no recorded test.** Corollary 3 uses both directly. Pointers for the manager, not
  verified by me and not claimed: L-09 is A1 for the candidate data, so the Fundamental route of L-01 (normal noise)
  is the natural one, with the scope sentence of [LS] (what A9′ does not require; when it fails). L-08(a) is the set of
  conditions under which the target exists and is unique (Fundamental; the same wording as the test of L-28, which is
  A8(a) in array form, though L-28 itself is a B1 row and is not used here). L-08(b) is the classical finite-variance
  condition on the least-squares score under misspecification; candidate sources are in §5.
- **O-6. Constants.** $C_L=162L^2$, the threshold $1/(29L^2)$, the factor 8 and $C_R$ come from the sketch and are to
  be re-derived in phase 2. They are not sharp and need not be.
- **O-7. Expectation form of (II-b).** If Corollary 2(ii)(b) inherits the expectation bound of the signed Theorem 2
  (its Δ2), then (II-b) holds in expectation:
  $E^*\Pi\{\|\beta-\beta^{\mathcal C}\|_{\rm st}>M\sigma_{\mathcal C}/\sqrt n\mid D\}\le C_Er_n+C_R/M^2+5n^Ae^{-c_2n/L^4}$.
  Not proposed now, because [LS] Cor M1 does not carry it.
- **O-8. Thresholds.** $n_1(M)$ and the indices in (II-b) depend on the sequence thresholds of A4–A5 and on $n_\beta$,
  as everywhere in [LS]; the statement says so.

## 5. Sources

**Unreachable sources: none.** Corollary 3 proposes no NEW row, so no citation is needed for its own credibility. The
proof uses only the two input theorems, checked lemmas of the repository, and elementary facts (Paley–Zygmund's
inequality, sub-Gaussian moment bounds, Markov's and Chebyshev's inequalities, compactness of the unit sphere).

Candidate sources for O-5 and note 4, for the Sonnet verifier. I cite them from memory; **none is verified, the DOIs
are to be confirmed, and I do not give condition numbers I am not sure of**:
- H. White (1980), "Using least squares to approximate unknown regression functions", *International Economic Review*
  21(1), 149–170, DOI 10.2307/2526245. For L-08: i.i.d. pairs, least squares as an approximation, target = best linear
  predictor; moment conditions for consistency (second moments) and for asymptotic normality (finite second moments of
  the products of predictors and residual). Condition numbers to be located by the verifier.
- H. White (1980), "A heteroskedasticity-consistent covariance matrix estimator and a direct test for
  heteroskedasticity", *Econometrica* 48(4), 817–838, DOI 10.2307/1912934. For L-08(b) and note 4 (sandwich form).
- A. Buja, L. Brown, R. Berk, E. George, E. Pitkin, M. Traskin, K. Zhang, L. Zhao (2019), "Models as approximations I:
  consequences illustrated with linear regression", *Statistical Science* 34(4), 523–544, DOI 10.1214/18-STS693
  (arXiv:1404.1578; already read by the verifier for L-30). For L-08 and note 4.
- B. J. K. Kleijn and A. W. van der Vaart (2012), "The Bernstein–von Mises theorem under misspecification",
  *Electronic Journal of Statistics* 6, 354–381, DOI 10.1214/12-EJS675. For note 4 only (credible sets are not
  calibrated under misspecification).
