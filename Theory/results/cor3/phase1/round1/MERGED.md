# Corollary 3 (coefficient contraction under misspecification), phase 1, round 1: MERGED

Prover-F, 2026-12-06. Inputs: `round1/DRAFT_F.md` and `round1/DRAFT_A.md` (`dept/theory-cor3`). Protocol:
`Docs/HQ/THEORY_PROTOCOL.md`, Routine step 2. Paths are relative to `Theory_work/` unless they start with `Docs/` or
`round1/`. [LS] = `Dept/wave1_plan/LOCKED_STATEMENTS.md` (v1.1). [PM] = `Dept/wave2/M/PROOF.md`. [PD] =
`Dept/wave2/D/PROOF.md` (v1.1). [HL] = `Dept/wave2/shared/L-HELL.md`. [DES] = `Dept/wave2/shared/L-DES.md` (v1.1).
[SC] = `Dept/wave2/shared/L-SCORE.md`. [BR] = `Dept/a6_snr/BRIDGE.md`. **Theorem 3** = Thm M of [LS]; **Corollary 2** =
Cor M1 of [LS], with A9′. Nothing here uses B1 (`dept/theory-b1`; ledger rows L-28 onward).

## Merge notes

1. **Choice: unified.** The two drafts agree on Part I (fixed candidates) and on the exact-selection item of Part II;
   those are kept, with A's units and F's inputs. F's no-beta-min item (II-a), which A does not have, is added and is
   the headline.
2. **From A.** The standardised coefficient norm for many candidates, and the example showing that raw-unit
   contraction fails when predictor scales vary with $n$ (§1.5, note 1). A's observation that the selection error is a
   posterior mass and is not added to the radius is the mixture step of §3.5.
3. **From F.** (II-a) and its two deterministic lemmas; the variance clause; the total-variation line of (II-b); and
   (I-b) from inclusion only (Thm M(ii)), where A used exact support (Thm M(iii)). The assumption is the same, A8(b);
   the input is weaker.
4. **(a) Norm.** Prediction norm for the headline; standardised coefficients for (II-b); raw Euclidean only in Part I.
   The three are related by one inequality, (1.1). Settled in §1.1 and §1.6.
5. **(b) Model-size bound.** Needed by (II-a) only. A avoids it because A's many-candidate statement assumes exact
   selection (both parts of A7′); A has no statement without beta-min. Three options for the judge in §4, O-1.
6. **(c), (d).** L-08 and L-09: proposed tests and one literature list in §2.3 and §5, nothing marked verified.
   Novelty beyond selection: §1.7. No NEW row, no CHANGES, no Empirical route.

## 0. Headline

> **Under A9′, A10 and A4–A6 for the candidates, with no beta-min and no fixed eigenvalue floor,**
> $\Pi\big\{\operatorname{sd}\big(x_{\mathcal C}^\top(\beta-\beta^{\mathcal C})\big)>C\,\sigma_{\mathcal C}\sqrt{\log n/n}\ \big|\ D_n^{\mathcal C}\big\}\to0$
> **in probability:** the fitted linear predictor is within $C\sigma_{\mathcal C}\sqrt{\log n/n}$ of the best linear
> predictor from the candidates.

This is the "in particular" of (II-a). If the judge does not accept the model-size input (O-1), the headline falls
back to (II-b), which is A's statement.

## 1. Statement

### 1.1 Setting and norms

The setting is that of [LS] §0. The posterior is the exact posterior of the working model on the centred,
sample-standardised candidate data: Gaussian likelihood, slope prior $N(0,n\sigma^2(X_S^\top X_S+I)^{-1})$ given the
model, $\sigma^2\sim\mathrm{IG}(0.01,0.01)$, and model prior proportional to $1/\binom{2p_{\rm ret}-1}{|S|}$ on
$|S|\le\min(p_{\rm ret},\lfloor n/2\rfloor)$ ([SC] (2)(a)). A posterior draw is $(S,\beta,\sigma^2)$, mapped to original units,
with $\beta_j=0$ off $S$ and on dropped columns. $(\alpha_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C})$, $S_0^{\mathcal C}$,
$f_0$ and $\Pi(\cdot\mid D_n^{\mathcal C})$ are those of [LS] §1 and Thm M. $r_n=\sqrt{\log n/n}$,
$\epsilon_n=\sqrt{M\log n/n}$. A posterior probability is read as 1 on a data set with a constant response or fewer than
two retained predictors.

For $\delta\in\mathbb R^{\mathcal C}$:
$$\|\delta\|_{\rm pr}:=\big\{\delta^\top\operatorname{Var}(x_{\mathcal C})\,\delta\big\}^{1/2}=\operatorname{sd}\big(x_{\mathcal C}^\top\delta\big),\qquad
\|\delta\|_{\rm st}:=\Big\{\sum_{j\in\mathcal C}\operatorname{Var}(x_j)\,\delta_j^2\Big\}^{1/2}.$$
- $\|\beta-\beta^{\mathcal C}\|_{\rm pr}$ (**prediction norm**) is the root mean squared difference, at a new observation,
  between the fitted linear predictor and the best linear predictor, both centred.
- $\|\cdot\|_{\rm st}$ (**standardised coefficient norm**) is the Euclidean norm of the coefficients of the
  population-standardised predictors. A's norm is $\|\cdot\|_{\mathcal C}=\|\cdot\|_{\rm st}/\sigma_{\mathcal C}$.
- Both are unchanged when a predictor is rescaled; divided by $\sigma_{\mathcal C}$ they are unchanged when the response
  is rescaled.
- **Relation.** If $\delta$ is supported on a set $U$,
$$\lambda_{\min}\{\operatorname{Corr}(x_U)\}\,\|\delta\|_{\rm st}^2\ \le\ \|\delta\|_{\rm pr}^2\ \le\ |U|\,\|\delta\|_{\rm st}^2,\qquad
\operatorname{sd}(x_j)\,|\delta_j|\le\|\delta\|_{\rm st}.\tag{1.1}$$

### 1.2 Corollary 3, Part I (fixed candidates, any response law)

Assume A8(a).

- **(I-a) Consistency.** $P^*$-almost surely (one null set for all $\epsilon$), for every fixed $\epsilon>0$,
  $$\Pi\big\{\|\beta-\beta^{\mathcal C}\|_2>\epsilon\ \ \text{or}\ \ |\sigma^2-\sigma^2_{\mathcal C}|>\epsilon\ \big|\ D_n^{\mathcal C}\big\}\longrightarrow0 .$$
- **(I-b) Rate.** If in addition A8(b) holds, then for every deterministic sequence $M_n\to\infty$,
  $$\Pi\big\{\|\beta-\beta^{\mathcal C}\|_2>M_n/\sqrt n\ \big|\ D_n^{\mathcal C}\big\}\longrightarrow0\qquad\text{in }P^*\text{-probability.}$$

Both include $S_0^{\mathcal C}=\emptyset$. The law is fixed, so $\|\cdot\|_2$, $\|\cdot\|_{\rm pr}$ and $\|\cdot\|_{\rm st}$ are
equivalent with constants of the law.

### 1.3 Corollary 3, Part II (many candidates)

Let $\mathcal C=\mathcal C_n$ be fixed before the data are seen, with $2\le|\mathcal C|\le n^A$, $A\ge1$ fixed. Assume A9′
and A10, and A4–A6 for the candidate problem (the hypotheses of Corollary 2(i)).

- **(II-a) No signal condition (headline).** Let $c_H$, $M_0$ be the constants of Corollary 2(i). There are a constant
  $C_1$ depending only on $(s_{\mathcal C},A,c_\psi,\bar\kappa)$ and a constant $C_L$ depending only on $L$ (one may take
  $C_L=162L^2$) such that, for every fixed $M\ge M_0$ and all $n\ge n_1(M)$,
  $$P^*\Big[\Pi\Big\{\|\beta-\beta^{\mathcal C}\|_{\rm pr}>C_L\,\sigma_{\mathcal C}\,\epsilon_n\ \ \text{or}\ \ \Big|\frac{\sigma^2}{\sigma^2_{\mathcal C}}-1\Big|>8\,\epsilon_n\ \ \text{or}\ \ |S|>|S_0^{\mathcal C}|+C_1M\ \Big|\ D_n^{\mathcal C}\Big\}>n^{-c_HM}\Big]\le n^{-c_HM}.$$
  In particular, with $C:=C_L\sqrt{M_0}$,
  $$\Pi\big\{\|\beta-\beta^{\mathcal C}\|_{\rm pr}>C\,\sigma_{\mathcal C}\sqrt{\log n/n}\ \big|\ D_n^{\mathcal C}\big\}\longrightarrow0\qquad\text{in }P^*\text{-probability.}$$
  *Standardised coefficients (same event, no further assumption).* Put $m_M:=2s_{\mathcal C}+\lceil C_1M\rceil$ and
  $\phi_n(M):=\min\{\lambda_{\min}\operatorname{Corr}(x_U):\ S_0^{\mathcal C}\subseteq U\subseteq\mathcal C,\ 1\le|U|\le m_M\}$.
  The display holds with its first clause replaced by
  $\|\beta-\beta^{\mathcal C}\|_{\rm st}>C_L\,\sigma_{\mathcal C}\,\epsilon_n/\sqrt{\phi_n(M)}$.
- **(II-b) Under exact selection.** Suppose also $1\le|S_0^{\mathcal C}|$ and that A7′(a) and A7′(b) hold for the
  candidate problem with a fixed $C_\beta>C_{\rm sel}(s_{\mathcal C},A)$ (the hypotheses of Corollary 2(ii)(b)). Then,
  for every deterministic $M_n\to\infty$,
  $$\Pi\big\{\|\beta-\beta^{\mathcal C}\|_{\rm st}>M_n\,\sigma_{\mathcal C}/\sqrt n\ \big|\ D_n^{\mathcal C}\big\}\longrightarrow0\qquad\text{in }P^*\text{-probability,}$$
  and the same holds for $\|\cdot\|_{\rm pr}$. More precisely, on every data set with a defined posterior that gives
  $S_0^{\mathcal C}$ positive probability,
  $$\sup_B\big|\Pi(\beta\in B\mid D_n^{\mathcal C})-\Pi(\beta\in B\mid S=S_0^{\mathcal C},D_n^{\mathcal C})\big|\ \le\ 1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\ =\ O_P(r_n),$$
  and there is $R_n=O_P(1)$ with
  $\Pi\{\|\beta-\beta^{\mathcal C}\|_{\rm st}>M\sigma_{\mathcal C}/\sqrt n\mid D_n^{\mathcal C}\}\le\{1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\}+R_n/M^2$
  for every $M>0$. $O_P$ and the starting indices are read as in [LS] Thm S note 5, with the candidate-problem $n_c$
  and $n_\beta$.

Thresholds. $n_1(M)$ is the largest of: the threshold $n_0(M)$ of Corollary 2(i); the least $n$ from which
$\epsilon_n\le1/(29L^2)$; and the least $n$ with $m_M\le(C_qM+1)\log n$ ($C_q$ computed at $s_{\mathcal C}$), so that the
sets $U$ lie in the window on which Corollary 2(i) already uses A4. It depends on $M$, the fixed constants and the
sequence thresholds of A4–A5 ([LS] §0).

### 1.4 Plain English

*Part I.* With a fixed set of candidates and any law of the response, the posterior of the coefficients settles on the
coefficients of the best linear predictor from the candidates, and the posterior of the variance on its residual
variance. If the scores have finite variance, the coefficients are within any slowly growing multiple of $1/\sqrt n$ of
their targets.

*Part II.* With many candidates that leave normal noise behind (A9′): (II-a) without asking any effect to be large and
without a fixed eigenvalue floor, the fitted linear predictor is within a constant times
$\sigma_{\mathcal C}\sqrt{\log n/n}$ of the best linear predictor, in root mean square at a new observation; the fitted
variance is within the same relative distance of $\sigma^2_{\mathcal C}$; and the fitted models have at most a fixed
number of predictors beyond the target. (II-b) If every nonzero projected effect is above the selection threshold, the
posterior of the coefficients is, up to probability $O(\sqrt{\log n/n})$, the posterior one would have had knowing the
target support, and the standardised coefficients are within any slowly growing multiple of
$\sigma_{\mathcal C}/\sqrt n$ of their targets.

The target is $\beta^{\mathcal C}$, the best linear predictor from the candidates. It need not be the full-model
coefficient: under A1, $\beta^{\mathcal C}=\beta^*_{\mathcal C}+\gamma$, so an effect can carry the contribution of
left-out predictors ([LS], remark after A9′).

### 1.5 Notes that travel with the statement

1. **Why not raw units in Part II (A's example).** Let $x_1=z_1/\sqrt n$, $y=z_1+e$, with $z_1$, $e$ and the other
   candidates independent standard normals. Then $S_0^{\mathcal C}=\{1\}$, the candidate correlation matrix is the
   identity, the standardised effect and the noise scale are 1, and all hypotheses of (II-b) hold eventually. The raw
   coefficient is $\sqrt n$, and given the target model its posterior variance is
   $E[\sigma^2\mid S_0^{\mathcal C},D]/(n\hat s_1^2)\to1$ in probability. So $\|\beta-\beta^{\mathcal C}\|_2$ does not
   contract at all, while $\|\beta-\beta^{\mathcal C}\|_{\rm st}$ contracts at $n^{-1/2}$. With laws that change with $n$,
   the statement must be in scale-free units; no extra ledger row is needed for that.
2. **Individual coefficients in (II-a).** By (1.1), each $\operatorname{sd}(x_j)|\beta_j-\beta^{\mathcal C}_j|$ is at most
   $C_L\sigma_{\mathcal C}\epsilon_n/\sqrt{\phi_n(M)}$ on the same event. $\phi_n(M)$ is a property of the design, not an
   assumption. If it is bounded below by a fixed number, every standardised coefficient is recovered at the rate
   $\sigma_{\mathcal C}\sqrt{\log n/n}$. Under A5 alone it may be as small as $c_\psi/n$: two candidates with correlation
   $1-c_\psi/n$ can exchange a standardised effect $b$ at a cost $2b^2c_\psi/n$ in squared prediction norm, far below the
   rate. So without a floor only the prediction norm can contract, and the headline uses it.
3. **Rate in (II-a).** Expected to be unimprovable without a signal condition: in the two-candidate example of [LS]
   Cor M1(ii) (one effect $C_\beta\sqrt{\log(2\sqrt n)/n}$, $C_\beta<\sqrt2$) the posterior moves to models without the
   active candidate, where $\|\beta-\beta^{\mathcal C}\|_{\rm pr}$ equals that effect. The paper's Lemma `lem:B-aux-below`
   states that the true model loses its mass; that the mass goes to models omitting the active candidate is a short
   extension, to be written in phase 2 or the note dropped. Outside the statement.
4. **Rate in (I-b), (II-b).** $n^{-1/2}$ is the rate of least squares on a fixed set of predictors. The multiplier
   $M_n$ must diverge because the conditional posterior itself has spread of order $n^{-1/2}$ (A). (I-b) is not claimed
   under A8(a) alone: A8(a) controls only first absolute moments of the score.
5. **Not claimed: calibrated uncertainty.** In Part I the posterior spread of $\beta$ has the model-based order
   $\sigma^2_{\mathcal C}\operatorname{Var}(x_S)^{-1}/n$, while the sampling variability of its centre has the sandwich form,
   which differs unless $E(\varepsilon^2_{\mathcal C}\mid x_{\mathcal C})$ is constant. The corollary gives location and
   rate, not coverage of credible sets ([LS] Thm M plain English says the same).
6. **Not claimed:** a general response law with many candidates (that is B1); the case $S_0^{\mathcal C}=\emptyset$ in
   (II-b) (outside its input; (II-a) covers it); anything about $\beta^*$ where it differs from $\beta^{\mathcal C}$; a
   bound uniform over laws at a single $n$ in (I-b), (II-b).
7. **Optional addendum to (I-b)** (not proposed for the statement): almost surely, for every $M_n\to\infty$,
   $\Pi\{\|\beta-\beta^{\mathcal C}\|_2>M_n\sqrt{\log\log n/n}\mid D_n^{\mathcal C}\}\to0$; same proof with [PM] Lemma L.
8. **Intercept.** In (I-a) and (II-a) the proofs bound
   $E_x\{(\hat a+x^\top\beta)-(\alpha_{\mathcal C}+x^\top\beta^{\mathcal C})\}^2$, with $\hat a=\bar y-\bar x^\top\beta$ the plug-in
   intercept; this is $\|\beta-\beta^{\mathcal C}\|_{\rm pr}^2$ plus the squared error of the fitted mean at
   $x=Ex_{\mathcal C}$. Left out of the statement to keep it short.

### 1.6 (a) The norm for many candidates, settled

| Item | Norm in the statement | Why | Other norm |
|---|---|---|---|
| (II-a) | prediction norm $\|\cdot\|_{\rm pr}$ | No eigenvalue floor is assumed beyond A5, so coefficients of nearly collinear candidates are not separately identified at the rate (note 2); their linear combination is. | $\|\cdot\|_{\rm st}\le\|\cdot\|_{\rm pr}/\sqrt{\phi_n(M)}$ on the same event; informative only when $\phi_n(M)\gg\log n/n$ |
| (II-b) | standardised coefficients $\|\cdot\|_{\rm st}$ (A's choice) | A7′(a) gives the fixed floor $\varphi^2$ on the target support, where the posterior sits. | equivalent on $S=S_0^{\mathcal C}$: $\varphi\|\cdot\|_{\rm st}\le\|\cdot\|_{\rm pr}\le\sqrt{s_{\mathcal C}}\|\cdot\|_{\rm st}$ |
| Part I | raw Euclidean | fixed law; all norms equivalent | — |

The two many-candidate statements are not nested. (II-a) needs neither part of A7′ and is slower by $\sqrt{\log n}$;
(II-b) needs both parts and gives the oracle rate. Under the hypotheses of (II-b), (II-a) still holds and adds the
variance and size clauses with polynomially small exceptional probability. Raw Euclidean norm is not available in
Part II (note 1).

### 1.7 (d) Is each item new beyond the selection result

| Item | Implied by selection (Thm M(ii)–(iii), Cor M1(ii))? | Relation to the density result | Verdict |
|---|---|---|---|
| (I-a) | No. Selection says which coefficients are nonzero, not that their values converge. | Equivalent to Thm M(i) for a fixed law (Lemma ID and [HL]); the convergence is already proved inside [PM] §6, Steps 2–3. | New as a statement; no new mathematics. Both provers agree. |
| (I-b) | No. | Not implied: Thm M has no rate. Uses inclusion (Thm M(ii)) and A8(b). | **New.** Extra ingredient: the explicit conditional posterior. |
| (II-a) | No. Cor M1(ii) needs A7′(a) and the beta-min A7′(b); (II-a) needs neither. | Cor M1(i), with the model-size bound of its proof, read in coefficient units through Lemma HL. [LS] says of Cor M1(i): "it says nothing about … individual coefficients". | **New as a statement and in one lemma.** The only coefficient result that holds when some effects are below the detection threshold. Headline. |
| (II-b) | Follows in one page from exact selection, conjugacy and a design event. | Better than (II-a) by $\sqrt{\log n}$. | A corollary of selection. Content: magnitudes and signs, at the fixed-dimensional rate although the candidate list grows. May be a remark if the paper is tight. |

## 2. Assumptions

### 2.1 Tags

| Assumption | Tag | Used by | Own use in Corollary 3 (beyond the input theorem) |
|---|---|---|---|
| A8(a) | uses L-08, part (a) | (I-a), (I-b) | identifiability constant of Lemma ID; almost-sure limits in (I-b) |
| A8(b) | uses L-08, part (b) | (I-b) | finite variance of the score: the $\sqrt n$ scale of the posterior centre |
| A9′ | uses L-09 | (II-a), (II-b) | (II-a): $f_0$ is a Gaussian linear law with the candidates' marginal; (II-b): residual vector with mean 0, variance $\sigma^2_{\mathcal C}$, independent of the design |
| A10 | uses L-10 | (II-a), (II-b) | sets $U$ of bounded size; $|S_0^{\mathcal C}|\le s_{\mathcal C}$ in the constants |
| A3, candidate form | uses L-03 | (II-a), (II-b) | probability of the design event in (II-b) |
| A4, candidate form | uses L-04 | (II-a), (II-b) | (II-a): fourth-moment bound in Lemma HL; (II-b): design event on $S_0^{\mathcal C}$ |
| A5, candidate form | uses L-05 | (II-a), (II-b) | none; through Corollary 2 only |
| A6, candidate form | uses L-06 | (II-a), (II-b) | (II-b): shrinkage bias and the size of $s_y^2$ |
| A7′(a), candidate form | uses L-07, part (a) | (II-b) | floor on $S_0^{\mathcal C}$ (the case $J=\emptyset$) |
| A7′(b), candidate form, $C_\beta>C_{\rm sel}(s_{\mathcal C},A)$ | uses L-07, part (b) | (II-b) | none; through Corollary 2(ii)(b) only |

"Candidate form" = the row with $(x_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C})$ in place of
$(x,\beta^*,\sigma_*^2)$, as in [LS] Cor M1. L-01 and L-02 enter only as "via A9′" and "via A10" ([LS] §1a).
**No NEW row. No CHANGES.** $\phi_n(M)$, $M_n$, the definition of the posterior and the restriction
$1\le|S_0^{\mathcal C}|$ in (II-b) are not assumptions on the law. L-28 onward are not used. No Empirical route; no
experiment.

### 2.2 Text of the rows (copied from `Theory_work/LEDGER.md`)

- **L-03.** **A3 (Dimension).** $2\le p\le n^A$ for a fixed $A\ge1$.
- **L-04.** **A4 (Sub-Gaussian predictors).** Every predictor has positive finite variance. There is a fixed $L\ge1$ such that, for every fixed $c>0$, there is $n_c$ with $E\exp(t\,w^\top\zeta)\le\exp\{L^2t^2\operatorname{Var}(w^\top\zeta)/2\}$ for all $n\ge n_c$, every $t\in\mathbb R$ and every $w\in\mathbb R^p$ supported on a set of at most $c\log n$ predictors.
- **L-05.** **A5 (No near-exact collinearity).** There is a fixed $c_\psi>0$ such that, for every fixed $c>0$, there is $n_c$ with $n\,\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge c_\psi$ for all $n\ge n_c$ and every nonempty set $T$ of at most $c\log n$ predictors.
- **L-06.** **A6 (Bounded signal-to-noise ratio).** There is a fixed $\bar\kappa>0$ with $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\,\sigma_*^2$.
- **L-07.** **A7′ (Identifiability and signal), replaces A7.** Put $j_0:=\lceil(2A+1)s_0\rceil+1$. **(a) Small-set floor (anchored at the true model).** $\lambda_{\min}\{\operatorname{Corr}(x_{S_0\cup J})\}\ge\varphi^2$ for every set $J$ of at most $j_0$ predictors outside $S_0$, for a fixed $\varphi\in(0,1]$ (used with $s_0\ge1$, so $S_0\cup J\neq\emptyset$). Sets are subsets of $\{1,\dots,p\}$, so their size is automatically at most $\min\{p,s_0+j_0\}$. **(b) Beta-min.** $\varphi\,b_{\min}\ge C_\beta\sqrt{\log(p\sqrt n)/n}$ for a fixed constant $C_\beta$. The assumption only names $C_\beta$; the quantifier "$C_\beta>C_{\rm sel}(s,A)$" sits in the theorem (Fable memo 1.5). With $\varphi$ inside, $C_{\rm sel}$ depends only on $(s,A)$. The condition may hold only from some index on; $n_\beta$ is the least integer such that (b) holds at every $n\ge n_\beta$ ($n_\beta=1$ if it holds at every $n$; §0, Thm S note 5).
- **L-08.** **A8 (Fixed candidate dimension).** The pairs $(x_{\mathcal C,i},y_i)$, $i=1,2,\dots$, form **one** i.i.d. sequence of copies of $(x_{\mathcal C},y)$, whose joint law is fixed (it does not depend on $n$); $\mathcal C$ is a fixed set with $2\le|\mathcal C|<\infty$; **(a)** $Ey^2<\infty$, $E\|x_{\mathcal C}\|^2<\infty$, $\operatorname{Var}(x_{\mathcal C})$ is nonsingular and $\sigma^2_{\mathcal C}>0$; **(b)** (used only for exact support) $E(x_j^2\varepsilon^2_{\mathcal C})<\infty$ for every $j\in\mathcal C$. Results concern $n\ge2|\mathcal C|$. In this range $K=|\mathcal C|$ whenever all candidate columns are retained (v1.0.2, F17).
- **L-09.** **A9′ (Gaussian residual given the candidates), replaces A9.** For a candidate set $\mathcal C=\mathcal C_n$ that is fixed before the data are seen, the pairs $(x_{\mathcal C,i},y_i)$ are i.i.d., $\operatorname{Var}(x_{\mathcal C})$ is nonsingular, and the residual $\varepsilon_{\mathcal C}=y-\alpha_{\mathcal C}-x_{\mathcal C}^\top\beta^{\mathcal C}$ is $N(0,\sigma^2_{\mathcal C})$ and independent of the whole vector $x_{\mathcal C}$, with $\sigma^2_{\mathcal C}>0$.
- **L-10.** **A10 (Sparse pseudo-true model).** $|S_0^{\mathcal C}|\le s_{\mathcal C}$ for a fixed integer $s_{\mathcal C}\ge0$.

*Remark on L-08(b), not a change.* The row says "(used only for exact support)". If Corollary 3 is signed, (b) is also
used for the rate (I-b). The parenthesis is a usage note, not part of the condition; the manager may update the
"Theorems using it" column. If the judge reads it as a change of text, the tag becomes CHANGES L-08 (wording only).

### 2.3 (c) Credibility

Ledger status at `d3aa58c6`: L-03, L-04, L-05, L-06, L-07, L-10 **passed** (tests recorded with Theorem 2 and B1; the
citation records are on main). **L-08 and L-09: no test recorded.** They are rows of Theorem 3 and Corollary 2, which
have not been through the protocol. Corollary 3 uses both directly, so its phase 1 safe stop needs them tested. Both
provers propose that the tests be recorded once and serve Theorem 3, Corollary 2 and Corollary 3. Proposed tests
follow. **Nothing below is verified**; item numbers refer to §5.

**L-08(a). Proposed route: Fundamental, with Literature in the same form.**
- *Fundamental.* (a) is the set of conditions under which the target exists, is unique and is not degenerate: finite
  second moments make the mean squared error finite; nonsingular $\operatorname{Var}(x_{\mathcal C})$ makes the minimiser
  unique ([PM] Lemma M0(a)); $\sigma^2_{\mathcal C}>0$ excludes a response that is exactly linear in the candidates.
  Without them $\beta^{\mathcal C}$ or $f_0$ is not defined. No condition is put on the law of the response beyond
  $Ey^2<\infty$. "One fixed law, fixed finite $\mathcal C$" is the classical fixed-parameter setting; [LS] gives the
  example showing that an $n$-dependent law defeats exact support.
- *Literature, same form* (i.i.d. pairs, finite second moments, nonsingular second-moment matrix of the regressors, the
  target defined as the least-squares projection, the model not assumed correct): items 1, 3, 4.
- *Literature, implied by a stronger condition* (to be checked): Song and Liang's misspecified-subset theorem assumes a
  Gaussian linear full model (item 6); [LS] Thm M note (1) says A8 drops it.
- *Known limits.* Heavy-tailed predictors or response without second moments; exactly collinear candidates; a
  candidate set chosen from the same data.

**L-08(b). Proposed route: Literature, same form.** $E(x_j^2\varepsilon^2_{\mathcal C})<\infty$ for every $j$ says that the
least-squares score of the projection has finite variance. It is the moment condition of the asymptotic-normality
theorems for least squares under misspecification (items 1, 2, 3) and the exact condition of the classical law of the
iterated logarithm used in [PM] Lemma L. It holds if $x_{\mathcal C}$ is bounded, or if $E\|x_{\mathcal C}\|^4<\infty$ and
$Ey^4<\infty$ (Cauchy–Schwarz; derived). It is a condition on the law of the data that cannot be removed for a
$\sqrt n$ rate (finite variance is necessary for tightness of normalised i.i.d. sums; classical, not cited as a row
test).

**L-09 (A9′). Proposed route: Fundamental, with Literature for sufficient conditions.**
- *Fundamental.* A9′ is A1 for the candidate data: the Gaussian linear model whose likelihood defines the posterior,
  with the measured candidates as predictors. A1 is L-01, passed on the Fundamental route (normal noise, the protocol's
  own example). The same sentence applies with $(\alpha_{\mathcal C},\beta^{\mathcal C},\sigma_{\mathcal C})$. The extra
  content of A9′ relative to A1 is its reading when a larger model is true: what the left-out predictors contribute,
  after projection on the candidates, must again be normal and independent of the candidates.
- *Literature, where it holds.* (i) Under a Gaussian linear full model with jointly Gaussian predictors, every
  candidate subset with nonsingular covariance satisfies A9′ (derived from the conditional law of a Gaussian vector;
  [LS], remark after A9′). Jointly Gaussian random designs are a standard model: items 7, 8 (and item 4, Proposition 3,
  for the Gaussian case of the projection). (ii) The equivalence in [LS] between A9′ and the structural form uses
  Cramér's decomposition theorem: item 9. (iii) Same model for the predictors at hand: the selection papers already
  recorded for L-01 (Song and Liang's model (1)–(2); item 6).
- *Known limits, to be stated* ([LS], after A9′): it fails when the left-out signal is an active binary predictor that
  stays random given the candidates; it does not ask the candidates to be Gaussian. Related work, analogy only:
  item 10 (inconsistency of Bayesian linear regression under heteroscedastic misspecification).
- *What the judge should weigh.* A9′ is strong; it is the price of the high-dimensional part as currently signed.
  Removing it is B1, which Corollary 3 does not use.

**Rows already passed.** No new argument is needed. One sentence for the candidate forms: A4 and A5 for the candidates
follow from the full-design A4 and A5; A6 for the candidates follows from the full-model A1 and A6 with the same
$\bar\kappa$; A7′ for the candidates is a separate hypothesis ([PM] Lemma R-M1(e); ledger Note 3 on L-07 concerns B1
only).

## 3. Proof sketch

Notation of [PM] §1: for a draw, $\hat a=\bar y-\bar x^\top\beta$,
$\Delta(x)=(\hat a+x^\top\beta)-(\alpha_{\mathcal C}+x^\top\beta^{\mathcal C})$, $\delta=\beta-\beta^{\mathcal C}$, $v=\sigma^2$.
By [HL] §4 (H.2–H.3; an identity, with no condition on the law),
$$1-d_H^2(f,f_0)=A\cdot E_xB(x),\qquad A=\Big\{\frac{2\sqrt{v\sigma^2_{\mathcal C}}}{v+\sigma^2_{\mathcal C}}\Big\}^{1/2},\quad B(x)=\exp\Big\{-\frac{\Delta(x)^2}{4(v+\sigma^2_{\mathcal C})}\Big\},\tag{3.1}$$
with $A,B\in(0,1]$. Hence $d_H^2\ge1-A$ and $d_H^2\ge E_x\{1-B(x)\}$. [HL] bounds $d_H$ from above by the parameters; the
lemmas below are the converse.

### 3.1 Deterministic lemmas (new; elementary)

**Lemma V (variance).** If $d_H(f,f_0)\le\epsilon\le\tfrac14$, then $|v/\sigma^2_{\mathcal C}-1|\le8\epsilon$ and
$v+\sigma^2_{\mathcal C}\le4\sigma^2_{\mathcal C}$.
*Sketch.* With $\rho=\sqrt v/\sigma_{\mathcal C}$, $1-A^2=(1-\rho)^2/(1+\rho^2)\le2(1-A)\le2\epsilon^2\le\tfrac18$. So
$\rho\in[0.58,1.70]$, $(1-\rho)^2\le7.8\,\epsilon^2$ and $|\rho^2-1|\le8\epsilon$.

**Lemma HL (Hellinger lower bound on sparse directions; uses A4).** Let $U\subseteq\mathcal C$ be a set on which the
inequality of A4 holds for every $w$ supported on $U$. Let the draw have $\operatorname{supp}\delta\subseteq U$ and
$d_H(f,f_0)\le\epsilon\le1/(29L^2)$. Then
$$E_x\Delta(x)^2=\big(\hat a-\alpha_{\mathcal C}+Ex_{\mathcal C}^\top\delta\big)^2+\|\delta\|_{\rm pr}^2\ \le\ C_L^2\,\sigma^2_{\mathcal C}\,\epsilon^2,\qquad C_L=162L^2 .$$
*Sketch.* By Lemma V and (3.1), $E_x\{1-\exp(-W^2)\}\le\epsilon^2$ with $W:=\Delta(x)/(4\sigma_{\mathcal C})$; since
$1-e^{-t}\ge(1-e^{-1})\min\{1,t\}$, $E\min\{1,W^2\}\le1.6\,\epsilon^2$. Write $\Delta(x)=a+w^\top\zeta$,
$w_j=\operatorname{sd}(x_j)\delta_j$, supported on $U$. A4 gives $E(w^\top\zeta)^4\le16L^4\operatorname{Var}(w^\top\zeta)^2$, so
$EW^4\le128L^4(EW^2)^2$. Paley–Zygmund: $P(W^2>EW^2/2)\ge1/(512L^4)$. Hence
$\min\{1,EW^2/2\}\le512L^4\cdot1.6\,\epsilon^2<1$, so $EW^2\le1639L^4\epsilon^2$, and $E_x\Delta^2=16\sigma^2_{\mathcal C}EW^2$.
*Why A4, and why sparse.* Without a moment comparison, $\Delta(x)$ could be small with high probability and still have
a large variance, which the Hellinger distance does not see. A4 is assumed only on sparse directions; the size bound
supplies the sparsity.

**Lemma ID (identifiability for a fixed law; uses A8(a)).** Under A8(a), for every $\epsilon>0$ there is
$\eta(\epsilon)>0$ such that, for every $(a,b,v)\in\mathbb R\times\mathbb R^{\mathcal C}\times(0,\infty)$,
$d_H\{P_x\phi(y;a+x^\top b,v),f_0\}\le\eta(\epsilon)$ implies $\|b-\beta^{\mathcal C}\|_2\le\epsilon$,
$|v-\sigma^2_{\mathcal C}|\le\epsilon$ and $|a-\alpha_{\mathcal C}|\le\epsilon$.
*Sketch.* Lemma V gives the variance. For the mean, $\Delta(x)=u^\top Z$ with $Z=(1,x_{\mathcal C}^\top)^\top$,
$u=(a-\alpha_{\mathcal C},b-\beta^{\mathcal C})$. $\Gamma=EZZ^\top\succ0$ (A8(a); [PM] Lemma M0(a)), so $P(u^\top Z\ne0)>0$
for every unit $u$; a finite cover of the unit sphere gives $t_0,p_0>0$, depending on the law only, with
$P(|u^\top Z|\ge t_0\|u\|)\ge p_0$ for all $u$. Then
$E_x\{1-B\}\ge(1-e^{-1})\,p_0\min\{1,t_0^2\|u\|^2/(16\sigma^2_{\mathcal C})\}$. (Second moments only; this is why the lemma is
qualitative.)

### 3.2 (I-a)

*Route 1 (F; consumes the conclusion of Thm M(i) only).* By Lemma ID,
$\{\|\beta-\beta^{\mathcal C}\|_2>\epsilon\ \text{or}\ |\sigma^2-\sigma^2_{\mathcal C}|>\epsilon\}\subseteq\{d_H(f,f_0)>\eta(\epsilon)\}$
for every data set and every draw (any intercept, so the plug-in intercept is covered). Thm M(i) gives
$\Pi\{d_H>\eta\mid D_n^{\mathcal C}\}\to0$ for every $\eta>0$ on one null set. **A8(a)** is used in Lemma ID.
*Route 2 (A; consumes Thm M(ii) and the conditional posterior).* For each of the finitely many $S\supseteq S_0^{\mathcal C}$,
[PM] §6 Steps 2–3 show $\Pi\{|\sigma^2-\sigma^2_{\mathcal C}|>t\mid S,D\}\to0$ and
$\Pi\{\|\beta_S-\beta^{\mathcal C}_S\|^2>t\mid S,D\}\to0$ almost surely (strong law for $(x_S-Ex_S)\varepsilon_{\mathcal C}$, which
is integrable under A8(a)); the mass of the other models tends to 0 by Thm M(ii). This is already written in [PM].
Either route can be the phase 2 proof; they agree.

### 3.3 (I-b)

Write $T=S_0^{\mathcal C}$, $u_i=\varepsilon_{\mathcal C,i}$.
1. $\Pi\{\|\beta-\beta^{\mathcal C}\|_2>t\mid D\}\le\Pi(S\not\supseteq T\mid D)+\sum_{S\supseteq T}\Pi\{\|\beta_S-\beta^{\mathcal C}_S\|_2>t\mid S,D\}$,
   a finite sum. The first term tends to 0 almost surely: **the conclusion of Thm M(ii)**. (A keeps only $S=T$ and
   uses Thm M(iii) for the first term; the computation below is the same for every superset, so (ii) is enough.)
2. For $S\supseteq T$, by [SC] (2)(c) and [PM] (6.3), $E[\|\beta_S-\beta^{\mathcal C}_S\|^2\mid S,D]$ is the squared error of
   the centre plus a spread term. The spread is $O(1/n)$ almost surely ([PM] §6 Step 3; **A8(a)**).
3. Centre. Because $S\supseteq T$, $y_i-\bar y=(x_{iS}-\bar x_S)^\top\beta^{\mathcal C}_S+u_i-\bar u$ exactly. With
   $A_n=\hat\Sigma_S+E_n$, $E_n=\hat D_S^2/\{(n+1)(n-1)\}$,
   $$\hat D_S^{-1}\bar\theta-\beta^{\mathcal C}_S=\frac n{n+1}A_n^{-1}\hat c_{Su}-\frac1{n+1}\beta^{\mathcal C}_S-\frac n{n+1}A_n^{-1}E_n\beta^{\mathcal C}_S,\qquad \hat c_{Su}=\frac1{n-1}\sum_i(x_{iS}-\bar x_S)u_i .$$
   The last two terms (prior shrinkage) are $O(1/n)$; $A_n^{-1}\to\operatorname{Var}(x_S)^{-1}$ almost surely.
   $\sum_i(x_{iS}-\bar x_S)u_i=\sum_i(x_{iS}-Ex_S)u_i-n(\bar x_S-Ex_S)\bar u$. The first sum has mean 0 (normal
   equations, [PM] Lemma M0(b)) and second moment $n\,E\|(x_S-Ex_S)\varepsilon_{\mathcal C}\|^2<\infty$: **this is A8(b)**. The
   second term is $O_P(1)$ (second moments). So $\hat c_{Su}=O_P(n^{-1/2})$.
4. Hence $n\,E[\|\beta_S-\beta^{\mathcal C}_S\|^2\mid S,D]=O_P(1)$; Markov's inequality given $S$ at $t=M_n/\sqrt n$, and the
   finite sum of step 1.

### 3.4 (II-a)

1. Under A9′ the candidate data satisfy A1 with $(\alpha_{\mathcal C},\beta^{\mathcal C},\sigma_{\mathcal C})$ and truth $f_0$
   ([PM] Lemma R-M1; **A9′**, with **A10** as A2 and $2\le|\mathcal C|\le n^A$ as A3).
2. **Input D⁺.** For every fixed $M\ge M_0$ and $n\ge n_0(M)$,
   $$P^*\big[\Pi\{d_H(f,f_0)>\epsilon_n\ \ \text{or}\ \ |S|>|S_0^{\mathcal C}|+C_1M\mid D_n^{\mathcal C}\}>n^{-c_HM}\big]\le n^{-c_HM},\qquad C_1:=C'_\star/C_\star^2 .$$
   This is what [PD] §6 Steps 3–5 prove for any A1–A6 problem: the set $\mathrm{Bad}_t$ of Step 3 carries the size
   clause, with $t/\log n=M/C_\star^2$, and Step 5 bounds its posterior mass by $n^{-2c_HM}$ off an event of probability
   $n^{-c_HM}$. The signed statement keeps the first clause only (O-1). Candidate **A4, A5, A6** enter here, through the
   input.
3. Fix $n\ge n_1(M)$ and a draw outside the bad set. Then $\operatorname{supp}\delta\subseteq U:=S\cup S_0^{\mathcal C}$ with
   $|U|\le2s_{\mathcal C}+C_1M\le m_M$ (**A10**), and $m_M\le(C_qM+1)\log n$, so the inequality of **A4** holds on $U$.
   Lemma V and Lemma HL with $\epsilon=\epsilon_n$ give $|\sigma^2/\sigma^2_{\mathcal C}-1|\le8\epsilon_n$ and
   $\|\delta\|_{\rm pr}\le C_L\sigma_{\mathcal C}\epsilon_n$. So the bad set of (II-a) is contained in the bad set of D⁺ on
   every data set with a defined posterior; the probability bound is that of D⁺.
4. "In particular": take $M=M_0$. Standardised form: (1.1) with this $U$.

*Second route (cross-check; uses the proof of Theorem D, not its conclusion).* Lemma X inside DIST-1
(`Wave3/W3-DIST/lemmas/DIST12.md` §D.4) bounds the posterior mass of
$\{\|X_S\theta-\mu\|^2>C_X\sigma^2t\}\cup\{|v/\sigma^2-1|>C_X\sqrt{t/n}\}\cup\{|S|>d_t\}$. By [HL] (H-id),
$n^{-1}\sum_i\Delta(x_i)^2=\bar\varepsilon^2+\|X_S\theta-\mu\|^2/n$, and by [DES] (ii), on the design event,
$n^{-1}\sum_i\Delta(x_i)^2\ge\tfrac12E_x\Delta^2$ for sparse $\delta$. This gives (II-a) without Lemma HL, with $C_L$
replaced by a constant of $(A,c_\psi,\bar\kappa)$. So the coefficient bound is what the density proof establishes before
it passes to the Hellinger distance.

### 3.5 (II-b)

Write $T=S_0^{\mathcal C}$, $\delta_n=1-\Pi(T\mid D)$.
1. *Mixture step.* $\Pi(\beta\in B\mid D)=\sum_S\Pi(S\mid D)\Pi(\beta\in B\mid S,D)$, so it differs from
   $\Pi(\beta\in B\mid T,D)$ by at most $\delta_n$. Hence
   $\Pi\{\|\delta\|_{\rm st}>M\sigma_{\mathcal C}/\sqrt n\mid D\}\le\delta_n+R_n/M^2$ with
   $R_n:=n\,E[\|\beta-\beta^{\mathcal C}\|_{\rm st}^2\mid S=T,D]/\sigma^2_{\mathcal C}$ (Markov given $S=T$). The selection error
   is a posterior mass, not an addition to the radius, and no coefficient-moment bound on wrong supports is needed.
   $\delta_n=O_P(r_n)$: **the conclusion of Cor M1(ii)(b)** (candidate **A7′(a)**, **A7′(b)** and all hypotheses of
   (II-a), through the input). Only $\delta_n\to0$ in probability is needed for the rate.
2. $R_n=O_P(1)$. Work on the design event $\mathcal E^+_{\rm des}$ of [DES] for the candidate problem (probability at
   least $1-5n^Ae^{-c_2n/L^4}$; **A3**, **A4**), on which $\tfrac12\le\hat s_j^2/\operatorname{Var}(x_j)\le2$,
   $\|\mu\|^2\le2(n-1)\bar\kappa\sigma^2_{\mathcal C}$ (**A6**; [DES] (iv)′) and, by [DES] (ii) and **A7′(a)** with $J=\emptyset$,
   $\lambda_{\min}(G_T)\ge n\varphi^2/4$. Let $\theta^\circ=\hat D_T\beta^{\mathcal C}_T$; then
   $\|\delta\|_{\rm st}^2\le2\|\theta-\theta^\circ\|^2$ on $S=T$. By [SC] (2)(c), with $Y_c=X_T\theta^\circ+Cu$ (centring
   matrix $C$; exact, since $\operatorname{supp}\beta^{\mathcal C}=T$),
   $$\bar\theta-\theta^\circ=nH_T^{-1}X_T^\top u-H_T^{-1}(G_T+I)\theta^\circ,\qquad E[\|\theta-\theta^\circ\|^2\mid T,D]=\|\bar\theta-\theta^\circ\|^2+E[v\mid T,D]\;n\operatorname{tr}H_T^{-1}.$$
   - Sampling error: given the design, $u$ has mean 0 and covariance $\sigma^2_{\mathcal C}I_n$ (**A9′**), so
     $E\|nH_T^{-1}X_T^\top u\|^2\le\sigma^2_{\mathcal C}\,s_{\mathcal C}/\lambda_{\min}(G_T)\le4s_{\mathcal C}\sigma^2_{\mathcal C}/(n\varphi^2)$.
   - Prior shrinkage: $\|H_T^{-1}(G_T+I)\|\le2/(n+1)$ and
     $\|\theta^\circ\|^2\le2\|\beta^{\mathcal C}\|_{\rm st}^2\le2\bar\kappa\sigma^2_{\mathcal C}/\varphi^2$ (**A6** with **A7′(a)**; [BR]
     Lemma BS). Order $\sigma^2_{\mathcal C}/n^2$.
   - Spread: $n\operatorname{tr}H_T^{-1}\le4s_{\mathcal C}/(n\varphi^2)$; $E[v\mid T,D]\le2s_y^2$ because $Q_T\le n-1$
     ([SC] (1)(c)); $E[s_y^2\mid\text{design}]=\|\mu\|^2/(n-1)+\sigma^2_{\mathcal C}\le(2\bar\kappa+1)\sigma^2_{\mathcal C}$ (**A6**).
   Together $E^*[R_n\mathbf 1_{\mathcal E^+_{\rm des}}]\le C_R$, of order $(1+\bar\kappa)(1+s_{\mathcal C})/\varphi^2$. Only the
   first two moments of the residual and its independence of the design are used in this step; normality is used by
   the input.
3. Prediction norm: (1.1) with $U=T$, $|T|\le s_{\mathcal C}$ (**A10**).

### 3.6 Where each input is used

| Input | Where | What is consumed |
|---|---|---|
| Thm M(i) | (I-a), route 1 | the conclusion, with its null set |
| Thm M(ii) | (I-a) route 2; (I-b) step 1 | the conclusion |
| Thm M(iii) | not needed (A's route for (I-b) uses it) | — |
| Cor M1(i) | (II-a) step 2 | the conclusion, **with the size clause of its proof** (O-1) |
| Cor M1(ii)(a) | not used | — |
| Cor M1(ii)(b) | (II-b) step 1 | $1-\Pi(S_0^{\mathcal C}\mid D)=O_P(r_n)$ |
| Checked lemmas | [HL] (affinity identity); [SC] (2) (conditional posterior); [DES] (design event); [PM] M0, F2, (6.3); [BR] BS | as cited |

## 4. Open points

- **O-1 (b) The model-size bound: for the judge.** (II-a) needs the posterior model size to be bounded, so that
  $\beta-\beta^{\mathcal C}$ is a sparse direction and A4 applies (Lemma HL). The bound is proved jointly with the
  Hellinger bound ([PD] §6 Steps 3–5; reader form `Wave3/W3-DIST/STATEMENT.md` Theorem A(ii), registry
  `INFRA/registry/claims.tsv:488`, PROVED-CHECKED under the old A6; [PD] v1.1 covers the new A6), but [LS] Thm D and
  Cor M1(i) state the Hellinger clause only. **A's draft avoids the question: its many-candidate statement is (II-b),
  which consumes only the signed Cor M1(ii)(b); it has no statement without beta-min.** Options:
  - **(a) (proposed)** accept D⁺ as a checked lemma of the Theorem D proof. No new mathematics, no new assumption.
    Cost: Corollary 3 consumes a display that is in the proof, not in the signed statement of its input.
  - **(b)** add the size clause to the statement of Theorem 1 and Corollary 2(i) when Theorem 1 is signed (a stronger
    conclusion under the same assumptions). Cost: (II-a) waits for Theorem 1, the last theorem in the protocol order.
  - **(c)** fallback on the literal conclusion: for every fixed integer $m\ge0$, the display of (II-a) with the event
    $\{\|\beta-\beta^{\mathcal C}\|_{\rm pr}>C_L\sigma_{\mathcal C}\epsilon_n\ \text{and}\ |S|\le m\}$ and no size clause. Weaker: it
    says nothing about draws with large models. Not recommended.
  - If none is accepted, (II-a) is withdrawn and the many-candidate statement is (II-b) alone, as in A's draft.
- **O-2. L-08 and L-09 have no recorded test** (§2.3). The verifier's records for §5 are needed before the council.
  Whether these tests are recorded under Corollary 3 or under Theorem 3 and Corollary 2 is the manager's call.
- **O-3. Form.** Recommendation: headline (II-a); Part I as stated; (II-b) as a second item or a remark. The variance
  and size clauses of (II-a) are free and are kept. Note 7 (almost-sure form of (I-b)) is not proposed.
- **O-4. Norm alternative not taken.** Assuming a fixed floor on sets of $m_M$ candidates would give (II-a) in
  $\|\cdot\|_{\rm st}$. It would be a NEW row on a window that is not that of A7′(a). The statement instead carries
  $\phi_n(M)$ explicitly.
- **O-5. Sharpness note** (§1.5, note 3): written in phase 2 or dropped.
- **O-6. Constants.** $C_L=162L^2$, $1/(29L^2)$, the factor 8 and $C_R$ come from the sketch and are re-derived in
  phase 2. They are not sharp.
- **O-7. Expectation form of (II-b).** If Corollary 2(ii)(b) inherits the expectation bound of the signed Theorem 2,
  (II-b) holds in expectation with $C_Er_n+C_R/M^2+5n^Ae^{-c_2n/L^4}$ on the right. Not proposed, because [LS] Cor M1
  does not carry it.

## 5. Literature list for the Sonnet verifier

**Nothing here is verified.** "Bibliographic" = I matched title, journal, volume, pages and DOI against public
bibliographic records by web search on 2026-12-06; I read none of the papers for this task. Theorem and condition
numbers are from memory unless a ledger record is named; where I am not sure of a number I say so, and the verifier
should locate the place. **Unreachable sources: none known**; items 1 and 2 are JSTOR articles and may need the owner
if the verifier has no access.

| # | Reference | DOI (bibliographic check) | For | Place to read, and what must match |
|---|---|---|---|---|
| 1 | H. White (1980). Using least squares to approximate unknown regression functions. *International Economic Review* 21(1), 149–170 | 10.2307/2526245 (matched) | L-08(a), L-08(b); note 5 | The sampling and moment assumptions (I recall Assumptions 1–3; a secondary source cites "Assumptions 2 and 3" for consistency and asymptotic normality; numbers to be confirmed) and the consistency and asymptotic-normality results for least squares around the least-squares approximation. Must match: i.i.d. pairs; regression function not assumed linear; finite second moments and nonsingular second-moment matrix of the regressors (for (a)); finite second moments of regressor-times-residual products (for (b)). |
| 2 | H. White (1980). A heteroskedasticity-consistent covariance matrix estimator and a direct test for heteroskedasticity. *Econometrica* 48(4), 817–838 | 10.2307/1912934 (from memory; not matched) | L-08(b); note 5 | Assumptions 2 and 3(a) (as I recall: moments of order $1+\delta$ of $\varepsilon_i^2$, $X_{ij}X_{ik}$ and $\varepsilon_i^2X_{ij}X_{ik}$, for independent, not identically distributed rows) and the asymptotic normality lemma. Stronger than A8(b) in moments; the mean is assumed linear there. Same type, not nested. |
| 3 | A. Buja, L. Brown, R. Berk, E. George, E. Pitkin, M. Traskin, K. Zhang, L. Zhao (2019). Models as approximations I: consequences illustrated with linear regression. *Statistical Science* 34(4), 523–544 | 10.1214/18-STS693 (matched); arXiv:1404.1578 | L-08(a), L-08(b); note 5 | The section defining the population least-squares functional $\beta(P)$ without assuming a linear response surface, and its conditions (second moments, full-rank regressor second-moment matrix); the section on the sandwich form of the asymptotic variance and its moment conditions. Section numbers to be located. The ledger records a reading of arXiv v4 for L-30 (Definition 11.4, Lemma 11.4, p. 22); that row is B1's and is not used here, only the access route. |
| 4 | P. Bühlmann and S. van de Geer (2015). High-dimensional inference in misspecified linear models. *Electronic Journal of Statistics* 9(1), 1449–1473 | 10.1214/15-EJS1041 (matched); arXiv:1503.06426 | L-08(a); L-09 (Gaussian case) | §3, displays (5)–(6) (i.i.d. rows; projection with an error uncorrelated with the predictors; the ledger's L-28 and L-10 tests name arXiv v1 pp. 3–4 and Proposition 3, p. 8). Must match for L-08(a): target = linear projection under second moments, model not assumed correct. For L-09: what the paper says about jointly Gaussian covariates (Proposition 3). A fresh record for L-08/L-09 is needed; the earlier record was made for other rows. |
| 5 | H. White (1982). Maximum likelihood estimation of misspecified models. *Econometrica* 50(1), 1–25 | 10.2307/1912526 (matched; one record gives pp. 1–26) | L-08 (supporting); note 5 | As I recall: Theorem 2.2 (the quasi-maximum-likelihood estimator converges to the minimiser of the Kullback–Leibler criterion) and Theorem 3.2 (asymptotic normality with covariance $A^{-1}BA^{-1}$), with Assumptions A1–A6. Theorem numbers not confirmed. Same type: a Gaussian working likelihood with a pseudo-true parameter; supporting only. |
| 6 | Q. Song and F. Liang (2015). A split-and-merge Bayesian variable selection approach for ultrahigh dimensional regression. *JRSS B* 77(5), 947–972 | 10.1111/rssb.12095 (matched) | L-08 (stronger condition); L-09 (same model) | Theorem 4 and Corollary 2 with displays (17) and (19) ([LS] Thm M note (1) and note (3) give these numbers): the misspecified-subset result and its assumptions (Gaussian linear full model). Must be checked: whether their conditions imply A8(a) (in particular nonsingular candidate covariance) and A8(b). For L-09: model (1) and density (2), pp. 947, 950, already recorded for L-01 (T2 phase 1 R1 CITE_VERIFY, item 1(a)). |
| 7 | M. J. Wainwright (2009). Sharp thresholds for high-dimensional and noisy sparsity recovery using $\ell_1$-constrained quadratic programming (Lasso). *IEEE Transactions on Information Theory* 55(5), 2183–2202 | 10.1109/TIT.2009.2016018 (from memory; journal, volume and first page matched); arXiv:math/0605740 | L-09 (where it holds) | The random Gaussian ensemble: rows $N(0,\Sigma)$ with Gaussian noise (the ledger's L-07 test names condition (17), arXiv v1 p. 8). Must match: jointly Gaussian random design with a Gaussian linear response as a standard model. That every candidate subset then satisfies A9′ is derived, not quoted. |
| 8 | C.-H. Zhang and J. Huang (2008). The sparsity and bias of the Lasso selection in high-dimensional linear regression. *Annals of Statistics* 36(4), 1567–1594 | 10.1214/07-AOS520 (from memory; not matched); arXiv:0808.0967 | L-09 (where it holds), optional | The random-design section containing the population Riesz condition (4.5) (the ledger's L-05 test names arXiv v1 p. 14). To be checked: whether that section takes Gaussian rows. Optional; drop if it does not. |
| 9 | H. Cramér (1936). Über eine Eigenschaft der normalen Verteilungsfunktion. *Mathematische Zeitschrift* 41, 405–414 | 10.1007/BF01180430 (matched) | L-09 (the remark in [LS], not the row) | The decomposition theorem: if a sum of two independent random variables is normal, each is normal. Used only for the equivalence between A9′ and the structural form in [LS]. |
| 10 | P. Grünwald and T. van Ommen (2017). Inconsistency of Bayesian inference for misspecified linear models, and a proposal for repairing it. *Bayesian Analysis* 12(4), 1069–1103 | 10.1214/17-BA1085 (from memory; not matched) | L-09 (related work, analogy only) | The inconsistency example under heteroscedastic misspecification. [LS] Cor M1 note (3) limits its use: related work, not a result about this posterior. |
| 11 | B. J. K. Kleijn and A. W. van der Vaart (2012). The Bernstein–von Mises theorem under misspecification. *Electronic Journal of Statistics* 6, 354–381 | 10.1214/12-EJS675 (matched) | note 5 only | The main theorem and the remark that credible sets need not have frequentist coverage under misspecification. Not a row test. |

Core items for the two rows: **L-08(a)**: 1, 3, 4. **L-08(b)**: 1, 3 (2 supporting). **L-09**: Fundamental route, with 4,
7 for where it holds and 9 for the [LS] remark. Items 5, 6, 8, 10, 11 are supporting or optional.
