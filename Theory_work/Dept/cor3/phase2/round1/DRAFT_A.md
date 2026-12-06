# Corollary 3 (coefficient contraction under misspecification) · Phase 2, round 1 · Prover A

## 0. Headline

> **For $2\le|\mathcal C|\le n^A$ candidates fixed before the data are seen, under A9′, A10 and A4–A6 for the
> candidates, with no beta-min and no fixed eigenvalue floor,**
> $\Pi\big\{\operatorname{sd}\big(x_{\mathcal C}^\top(\beta-\beta^{\mathcal C})\big)>C\,\sigma_{\mathcal C}\sqrt{\log n/n}\ \big|\ D_n^{\mathcal C}\big\}\to0$
> **in probability:** the fitted linear predictor, with the fitted intercept, is within $C\sigma_{\mathcal C}\sqrt{\log n/n}$
> of the best linear predictor from the candidates.

Under A9′ the Gaussian linear model is correct for the candidates: in Part II the only misspecification is that
predictors may have been left out. A response law that no Gaussian linear model fits is covered by Part I only.

This is the "in particular" of (II-a).

**For the owner, one line each.**
- The headline consumes Lemma D⁺ (§3.4), a display from the proof of Theorem 1, which has not yet been through the
  12-05 protocol. The judge accepted it as a pinned checked lemma. If the owner declines, (II-a) is withdrawn and the
  headline is (II-b).
- A9′ is strong; removing it is B1, which Corollary 3 does not use.
- L-08 changed in wording only (a usage parenthesis deleted); Thm M is marked REVISIT for that wording only.
- The three White papers are unreachable and carry no row; nothing waits for them.

## 1. Statement

### 1.1 Setting and norms

The setting is that of [LS] §0. The posterior is the exact posterior of the working model on the centred,
sample-standardised candidate data: Gaussian likelihood, slope prior $N(0,n\sigma^2(X_S^\top X_S+I)^{-1})$ given the
model, $\sigma^2\sim\mathrm{IG}(0.01,0.01)$, and model prior proportional to $1/\binom{2p_{\rm ret}-1}{|S|}$ on
$|S|\le\min(p_{\rm ret},\lfloor n/2\rfloor)$ ([SC] (2)(a)). A posterior draw is $(S,\beta,\sigma^2)$, mapped to original units,
with $\beta_j=0$ off $S$ and on dropped columns. $(\alpha_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C})$, $S_0^{\mathcal C}$,
$f_0$ and $\Pi(\cdot\mid D_n^{\mathcal C})$ are those of [LS] §1 and Thm M. $r_n=\sqrt{\log n/n}$,
$\epsilon_n=\sqrt{M\log n/n}$. The posterior probability of a bad event is read as 1 on a data set with a constant
response or fewer than two retained predictors.

For $\delta\in\mathbb R^{\mathcal C}$:
$$\|\delta\|_{\rm pr}:=\big\{\delta^\top\operatorname{Var}(x_{\mathcal C})\,\delta\big\}^{1/2}=\operatorname{sd}\big(x_{\mathcal C}^\top\delta\big),\qquad
\|\delta\|_{\rm st}:=\Big\{\sum_{j\in\mathcal C}\operatorname{Var}(x_j)\,\delta_j^2\Big\}^{1/2}.$$
- $\|\beta-\beta^{\mathcal C}\|_{\rm pr}$ (**prediction norm**) is the root mean squared difference, at a new observation,
  between the fitted linear predictor and the best linear predictor, both centred.
- $\|\cdot\|_{\rm st}$ (**standardised coefficient norm**) is the Euclidean norm of the coefficients of the
  population-standardised predictors. In units of the residual standard deviation it is $\|\cdot\|_{\rm st}/\sigma_{\mathcal C}$.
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

- **(II-a) No signal condition (headline).** Let $c_H$, $M_0$ be the constants of Corollary 2(i) and $C_1$ the constant
  of Lemma D⁺ (§3.4), which depends only on $(s_{\mathcal C},A,c_\psi,\bar\kappa)$. There is a constant $C_L$ depending only
  on $L$ (one may take $C_L=162L^2$) such that, for every fixed $M\ge M_0$ and all $n\ge n_1(M)$,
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

*Part II.* Under A9′ the Gaussian linear model is correct for the candidates: in Part II the only misspecification is
that predictors may have been left out. A response law that no Gaussian linear model fits is covered by Part I only.
With many candidates that leave normal noise behind (A9′): (II-a) without asking any effect to be large and without a
fixed eigenvalue floor, the fitted linear predictor is within a constant times $\sigma_{\mathcal C}\sqrt{\log n/n}$ of the
best linear predictor, in root mean square at a new observation; the fitted variance is within the same relative
distance of $\sigma^2_{\mathcal C}$; and the fitted models have at most a fixed number of predictors beyond the target.
(II-b) If every nonzero projected effect is above the selection threshold, the posterior of the coefficients is, up to
probability $O(\sqrt{\log n/n})$, the posterior one would have had knowing the target support, and the standardised
coefficients are within any slowly growing multiple of $\sigma_{\mathcal C}/\sqrt n$ of their targets.

The target is $\beta^{\mathcal C}$, the best linear predictor from the candidates. It need not be the full-model
coefficient: under A1, $\beta^{\mathcal C}=\beta^*_{\mathcal C}+\gamma$, so an effect can carry the contribution of
left-out predictors ([LS], remark after A9′).

### 1.5 Notes that travel with the statement

1. **Why not raw units in Part II.** Let $x_1=z_1/\sqrt n$, $y=z_1+e$, with $z_1$, $e$ and the other candidates
   independent standard normals. Then $S_0^{\mathcal C}=\{1\}$, the candidate correlation matrix is the identity, the
   standardised effect and the noise scale are 1, and all hypotheses of (II-b) hold eventually. The raw coefficient is
   $\sqrt n$, and given the target model its posterior variance is
   $E[\sigma^2\mid S_0^{\mathcal C},D]/(n\hat s_1^2)\to1$ in probability. So $\|\beta-\beta^{\mathcal C}\|_2$ does not
   contract at all, while $\|\beta-\beta^{\mathcal C}\|_{\rm st}$ contracts at $n^{-1/2}$. With laws that change with $n$,
   the statement must be in scale-free units; no extra ledger row is needed for that.
2. **Individual coefficients in (II-a).** By (1.1), each $\operatorname{sd}(x_j)|\beta_j-\beta^{\mathcal C}_j|$ is at most
   $C_L\sigma_{\mathcal C}\epsilon_n/\sqrt{\phi_n(M)}$ on the same event. $\phi_n(M)$ is a property of the design, not an
   assumption. If it is bounded below by a fixed number, every standardised coefficient is recovered at the rate
   $\sigma_{\mathcal C}\sqrt{\log n/n}$. Under A5 alone it may be as small as $c_\psi/n$: two candidates with correlation
   $1-c_\psi/n$ can exchange a standardised effect $b$ at a cost $2b^2c_\psi/n$ in squared prediction norm, far below the
   rate. So without a floor only the prediction norm can contract, and the headline uses it.
3. **Rate in (II-a).** Expected to be unimprovable without a signal condition. In the two-candidate example of [LS]
   Cor M1(ii) (one effect $C_\beta\sqrt{\log(2\sqrt n)/n}$, $C_\beta<\sqrt2$), on every model that omits the active
   candidate $\|\beta-\beta^{\mathcal C}\|_{\rm pr}$ is at least that effect. The paper's Lemma `lem:B-aux-below` states that
   the true model loses its mass. A lower bound on the rate is claimed only once the posterior mass on the omitting
   models is shown; that is a short extension, to be written in phase 2 or the note dropped. Outside the statement.
4. **Rate in (I-b), (II-b).** $n^{-1/2}$ is the rate of least squares on a fixed set of predictors. The multiplier
   $M_n$ must diverge because the conditional posterior itself has spread of order $n^{-1/2}$. (I-b) is not claimed
   under A8(a) alone: A8(a) controls only first absolute moments of the score.
5. **Not claimed: calibrated uncertainty.** In Part I the posterior spread of $\beta$ has the model-based order
   $\sigma^2_{\mathcal C}\operatorname{Var}(x_S)^{-1}/n$, while the sampling variability of its centre has the sandwich form,
   and the two agree exactly when $E[\tilde x\tilde x^\top\varepsilon^2_{\mathcal C}]=\sigma^2_{\mathcal C}E[\tilde x\tilde x^\top]$, with
   $\tilde x$ the centred candidates. A constant $E(\varepsilon^2_{\mathcal C}\mid x_{\mathcal C})$ is sufficient for this, not
   necessary: three independent Rademacher candidates with $E(\varepsilon^2_{\mathcal C}\mid x_{\mathcal C})=1+\tfrac12x_1x_2x_3$
   give equal covariances. A finite sandwich covariance needs A8(b); A8(a) alone does not give it. The corollary
   gives location and rate, not coverage of credible sets ([LS] Thm M plain English says the same).
6. **Not claimed:** a general response law with many candidates (that is B1); the case $S_0^{\mathcal C}=\emptyset$ in
   (II-b) (outside its input; (II-a) covers it); anything about $\beta^*$ where it differs from $\beta^{\mathcal C}$; a
   bound uniform over laws at a single $n$ in (I-b), (II-b).
7. **Optional addendum to (I-b)** (not proposed for the statement): almost surely, for every $M_n\to\infty$,
   $\Pi\{\|\beta-\beta^{\mathcal C}\|_2>M_n\sqrt{\log\log n/n}\mid D_n^{\mathcal C}\}\to0$; same proof with [PM] Lemma L.
8. **Intercept.** In (I-a) and (II-a) the proofs bound
   $E_x\{(\hat a+x^\top\beta)-(\alpha_{\mathcal C}+x^\top\beta^{\mathcal C})\}^2$, with $\hat a=\bar y-\bar x^\top\beta$ the plug-in
   intercept; this is $\|\beta-\beta^{\mathcal C}\|_{\rm pr}^2$ plus the squared error of the fitted mean at
   $x=Ex_{\mathcal C}$. So the headline's plain English is true with the fitted intercept. The intercept term is left
   out of the display to keep it short.
9. **The signal hypothesis of (II-b).** Its hypothesis A7′(b) with $C_\beta>C_{\rm sel}(s_{\mathcal C},A)$ is that of
   Theorem 2; ledger Note 2 on L-07 applies: $C_{\rm sel}\ge45.25$ is a proof constant, and no simulated cell satisfies
   it. (II-a) has no such hypothesis.

### 1.6 The norm for many candidates

| Item | Norm in the statement | Why | Other norm |
|---|---|---|---|
| (II-a) | prediction norm $\|\cdot\|_{\rm pr}$ | No eigenvalue floor is assumed beyond A5, so coefficients of nearly collinear candidates are not separately identified at the rate (note 2); their linear combination is. | $\|\cdot\|_{\rm st}\le\|\cdot\|_{\rm pr}/\sqrt{\phi_n(M)}$ on the same event; informative only when $\phi_n(M)\gg\log n/n$ |
| (II-b) | standardised coefficients $\|\cdot\|_{\rm st}$ | A7′(a) gives the fixed floor $\varphi^2$ on the target support, where the posterior sits. | equivalent on $S=S_0^{\mathcal C}$: $\varphi\|\cdot\|_{\rm st}\le\|\cdot\|_{\rm pr}\le\sqrt{s_{\mathcal C}}\|\cdot\|_{\rm st}$ |
| Part I | raw Euclidean | fixed law; all norms equivalent | — |

The two many-candidate statements are not nested. (II-a) needs neither part of A7′ and is slower by $\sqrt{\log n}$;
(II-b) needs both parts and gives the oracle rate. Under the hypotheses of (II-b), (II-a) still holds and adds the
variance and size clauses with polynomially small exceptional probability. Raw Euclidean norm is not available in
Part II (note 1).

### 1.7 Is each item new beyond the selection result

The comparison is with the paper's own selection results for this posterior (Thm M(ii)–(iii), Cor M1(ii)), as the
brief asked.

| Item | Implied by selection? | Relation to the density result | Verdict |
|---|---|---|---|
| (I-a) | No. Selection says which coefficients are nonzero, not that their values converge. | Equivalent to Thm M(i) for a fixed law (Lemma ID and [HL]). | New as a statement; no new mathematics beyond Lemma ID. |
| (I-b) | No. | Not implied: Thm M has no rate. Uses inclusion (Thm M(ii)) and A8(b). | **New.** Extra ingredient: the explicit conditional posterior. |
| (II-a) | No. Cor M1(ii) needs A7′(a) and the beta-min A7′(b); (II-a) needs neither. | Lemma D⁺ read in coefficient units through Lemma HL. [LS] says of Cor M1(i): "it says nothing about … individual coefficients". With $\mathcal C$ the full predictor set it is also a corollary of Theorem 1. | **New as a statement and in one lemma:** population prediction contraction without beta-min, with a coefficient bound whose radius depends on $\phi_n(M)$ and need not vanish. Headline. |
| (II-b) | Follows in one page from exact selection, conjugacy and a design event. | Better than (II-a) by $\sqrt{\log n}$. | A corollary of selection. Content: magnitudes and signs, at the fixed-dimensional rate although the candidate list grows. May be a remark if the paper is tight. |

## 2. Assumptions

### 2.1 Tags

| Assumption | Tag | Used by | Own use in Corollary 3 (beyond the input theorem or Lemma D⁺) |
|---|---|---|---|
| A8(a) | uses L-08, part (a) (row text of main `761da5a9`) | (I-a), (I-b) | identifiability constant of Lemma ID; almost-sure limits in (I-b) |
| A8(b) | uses L-08, part (b) (row text of main `761da5a9`; round-1 tag CHANGES L-08, wording only, accepted) | (I-b) | finite variance of the score: the $\sqrt n$ scale of the posterior centre |
| A9′ | uses L-09 | (II-a), (II-b) | (II-a): none; through Lemma D⁺ only. (II-b): residual vector with mean 0, variance $\sigma^2_{\mathcal C}$, independent of the design |
| A10 | uses L-10 | (II-a), (II-b) | sets $U$ of bounded size; $|S_0^{\mathcal C}|\le s_{\mathcal C}$ in the constants |
| A3, candidate form | uses L-03 | (II-a), (II-b) | probability of the design event in (II-b) |
| A4, candidate form | uses L-04 | (II-a), (II-b) | (II-a): fourth-moment bound in Lemma HL; (II-b): design event $\mathcal E^+_{\rm des}(q_n(1))$ (A4 on single candidates and on sets of at most $q_n(1)$ candidates) |
| A5, candidate form | uses L-05 | (II-a), (II-b) | none; through Lemma D⁺ in (II-a) and Corollary 2(ii)(b) in (II-b) |
| A6, candidate form | uses L-06 | (II-a), (II-b) | (II-b): shrinkage bias and the size of $s_y^2$ |
| A7′(a), candidate form | uses L-07, part (a) | (II-b) | floor on $S_0^{\mathcal C}$ (the case $J=\emptyset$) |
| A7′(b), candidate form, $C_\beta>C_{\rm sel}(s_{\mathcal C},A)$ | uses L-07, part (b) | (II-b) | none; through Corollary 2(ii)(b) only |

"Candidate form" = the row with $(x_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C})$ in place of
$(x,\beta^*,\sigma_*^2)$, as in [LS] Cor M1. L-01 and L-02 enter only as "via A9′" and "via A10" ([LS] §1a). **No NEW
row.** $\phi_n(M)$, $M_n$ and the definition of the posterior are not assumptions on the law. $1\le|S_0^{\mathcal C}|$ in
(II-b) is a restriction on the target, inherited from Corollary 2(ii). An assumption that is a hypothesis of an input
or of Lemma D⁺, and is used only there, counts as used (judge, round 1): A5; A7′(b); A9′ in (II-a). L-28 onward are not
used. No Empirical route; no experiment.

### 2.2 Text of the rows (copied from `Theory_work/LEDGER.md` on main `761da5a9`)

- **L-01.** **A1 (Gaussian linear model).** The pairs $(x_i,y_i)$ are i.i.d. copies of $(x,y)$, and $y=\alpha^*+x^\top\beta^*+\varepsilon$ with $\varepsilon\sim N(0,\sigma_*^2)$ independent of $x$ and $\sigma_*^2>0$. The quantities $\alpha^*,\beta^*,\sigma_*$ and $P_x$ may depend on $n$.
- **L-02.** **A2 (Sparsity).** $s_0\le s$ for a fixed integer $s\ge0$. $s_0$ may vary with $n$ inside $\{0,\dots,s\}$; constants are maxima over this range.
- **L-03.** **A3 (Dimension).** $2\le p\le n^A$ for a fixed $A\ge1$.
- **L-04.** **A4 (Sub-Gaussian predictors).** Every predictor has positive finite variance. There is a fixed $L\ge1$ such that, for every fixed $c>0$, there is $n_c$ with $E\exp(t\,w^\top\zeta)\le\exp\{L^2t^2\operatorname{Var}(w^\top\zeta)/2\}$ for all $n\ge n_c$, every $t\in\mathbb R$ and every $w\in\mathbb R^p$ supported on a set of at most $c\log n$ predictors.
- **L-05.** **A5 (No near-exact collinearity).** There is a fixed $c_\psi>0$ such that, for every fixed $c>0$, there is $n_c$ with $n\,\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge c_\psi$ for all $n\ge n_c$ and every nonempty set $T$ of at most $c\log n$ predictors.
- **L-06.** **A6 (Bounded signal-to-noise ratio).** There is a fixed $\bar\kappa>0$ with $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\,\sigma_*^2$.
- **L-07.** **A7′ (Identifiability and signal), replaces A7.** Put $j_0:=\lceil(2A+1)s_0\rceil+1$. **(a) Small-set floor (anchored at the true model).** $\lambda_{\min}\{\operatorname{Corr}(x_{S_0\cup J})\}\ge\varphi^2$ for every set $J$ of at most $j_0$ predictors outside $S_0$, for a fixed $\varphi\in(0,1]$ (used with $s_0\ge1$, so $S_0\cup J\neq\emptyset$). Sets are subsets of $\{1,\dots,p\}$, so their size is automatically at most $\min\{p,s_0+j_0\}$. **(b) Beta-min.** $\varphi\,b_{\min}\ge C_\beta\sqrt{\log(p\sqrt n)/n}$ for a fixed constant $C_\beta$. The assumption only names $C_\beta$; the quantifier "$C_\beta>C_{\rm sel}(s,A)$" sits in the theorem (Fable memo 1.5). With $\varphi$ inside, $C_{\rm sel}$ depends only on $(s,A)$. The condition may hold only from some index on; $n_\beta$ is the least integer such that (b) holds at every $n\ge n_\beta$ ($n_\beta=1$ if it holds at every $n$; §0, Thm S note 5).
- **L-08.** **A8 (Fixed candidate dimension).** The pairs $(x_{\mathcal C,i},y_i)$, $i=1,2,\dots$, form **one** i.i.d. sequence of copies of $(x_{\mathcal C},y)$, whose joint law is fixed (it does not depend on $n$); $\mathcal C$ is a fixed set with $2\le|\mathcal C|<\infty$; **(a)** $Ey^2<\infty$, $E\|x_{\mathcal C}\|^2<\infty$, $\operatorname{Var}(x_{\mathcal C})$ is nonsingular and $\sigma^2_{\mathcal C}>0$; **(b)** $E(x_j^2\varepsilon^2_{\mathcal C})<\infty$ for every $j\in\mathcal C$. Results concern $n\ge2|\mathcal C|$. In this range $K=|\mathcal C|$ whenever all candidate columns are retained (v1.0.2, F17).
- **L-09.** **A9′ (Gaussian residual given the candidates), replaces A9.** For a candidate set $\mathcal C=\mathcal C_n$ that is fixed before the data are seen, the pairs $(x_{\mathcal C,i},y_i)$ are i.i.d., $\operatorname{Var}(x_{\mathcal C})$ is nonsingular, and the residual $\varepsilon_{\mathcal C}=y-\alpha_{\mathcal C}-x_{\mathcal C}^\top\beta^{\mathcal C}$ is $N(0,\sigma^2_{\mathcal C})$ and independent of the whole vector $x_{\mathcal C}$, with $\sigma^2_{\mathcal C}>0$.
- **L-10.** **A10 (Sparse pseudo-true model).** $|S_0^{\mathcal C}|\le s_{\mathcal C}$ for a fixed integer $s_{\mathcal C}\ge0$.

(L-01 and L-02 enter only through A9′ and A10. The ledger is a table, so it writes the bars of $|\mathcal C|$,
$\|x_{\mathcal C}\|$ and $|S_0^{\mathcal C}|$ with escapes; these are removed here and the text is otherwise character for
character.)

The preceding headline, statement, notes and assumption list reproduce the signed phase‑1 text. HQ accepted the pinned input. The ten exact assumption texts also agree with main at `7d19f9f4` after removing Markdown table escapes. Here [LS] denotes `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` v1.1. [PM], [PD], [SC], [DES], [HL] and [BR] denote the files identified under Citations used. Proofs and event conventions below apply to the exact posterior.

## 3. Proof

Write $x=x_{\mathcal C}$, $p=|\mathcal C|$, $T=S_0^{\mathcal C}$, $b_*=\beta^{\mathcal C}$, $s=\sigma_{\mathcal C}>0$, $\alpha=\alpha_{\mathcal C}$ and $\Sigma=\operatorname{Var}(x)$. All posterior probabilities and moments below are conditional on the data, denoted $D_n$ or $D$. $P^*,E^*$ refer to sampling; $E_x$ averages a fresh candidate vector with its population law, fixing the data and the posterior draw. In Part II these objects are row-specific. Put $D_x=\operatorname{diag}(\operatorname{sd}(x_j))$.

### 3.1 Population target, posterior identities and identification

Minimizing the expected squared error over the intercept first gives $\alpha=Ey-(Ex)^\top b_*$. The slope normal equations give $\Sigma b_*=\operatorname{Cov}(x,y)$, with unique solution. Thus $u=y-\alpha-x^\top b_*$ satisfies $Eu=0$, $E[(x-Ex)u]=0$, $Eu^2=s^2$ and $\operatorname{Var}(y)=s^2+b_*^\top\Sigma b_*$. On a superset $S\supseteq T$, the restricted target is the subvector $b_{*,S}$, with the same residual. Under A9′, $u$ is also independent Gaussian noise so $f_0=P_x(dx)\phi(y;\alpha+x^\top b_*,s^2)\,dy$ is the law of the measured data. Under A8(a) it is the unique best Gaussian working law for expected Gaussian log score, since for any linear predictor its optimal variance is its mean squared residual and the expected log score then decreases in that residual variance.

For a draw with raw slopes $b$, raw variance $v$, fitted intercept $\hat a=\bar y-\bar x^\top b$, put $\delta=b-b_*$ and $\Delta(x)=\hat a-\alpha+x^\top\delta$. With $R_U=\operatorname{Corr}(x_U)$, the identity $\delta^\top\Sigma\delta=(D_{x,U}\delta_U)^\top R_U(D_{x,U}\delta_U)$ and $\lambda_{\max}(R_U)\le\operatorname{tr}(R_U)=|U|$ give (1.1) on every nonempty supporting set $U$. For zero error both norm inequalities are immediate. Each $\operatorname{sd}(x_j)|\delta_j|$ is bounded by $\|D_x\delta\|_2$. Both norms are invariant under changes of predictor units and scale by the absolute response multiplier. In fixed dimension positive marginal variances and $\Sigma\succ0$ give the asserted norm equivalence.

**Conditional posterior calculation.** Put $C=I_n-\mathbf1\mathbf1^\top/n$, $Y_c=C(y_i)_{i=1}^n$, $s_y^2=\|Y_c\|^2/(n-1)$, $X_S=C(x_{i,S}^\top)_{i=1}^n\hat D_S^{-1}$ where $\hat D_S=\operatorname{diag}(\hat s_j:j\in S)$ contains the retained sample standard deviations. Define $G_S=X_S^\top X_S$, $H_S=(n+1)G_S+I$, $B_S=nH_S^{-1}$ and $Q_S^c=Y_c^\top(I-X_SB_S X_S^\top)Y_c$. In raw response units let $\theta=\hat D_S b_S$. For $a_0=b_0=0.01$, $\nu=n/2+a_0$ and $h_S=b_0s_y^2+Q_S^c/2$,
\[
 \theta\mid v,S,D\sim N(B_S X_S^\top Y_c,vB_S),\qquad
 v\mid S,D\sim{\rm IG}(\nu,h_S).                                      \tag{3.1}
\]
Indeed the standardized prior precision divided by inverse noise variance is $(G_S+I)/n$, so the posterior precision factor is $G_S+(G_S+I)/n=B_S^{-1}$. Completing the square leaves the residual form $Q_S^c$ after rescaling by $s_y$; the standardized variance prior rate $b_0$ becomes $b_0s_y^2$. The standardized likelihood uses all $n$ coordinates, so the shape increment is $n/2$. On each nonzero Gram eigendirection the smoothing eigenvalue is $n\lambda/((n+1)\lambda+1)\in[0,1)$; hence $0\le Q_S^c\le(n-1)s_y^2$. For $n\ge3$ the inverse-gamma mean is $h_S/(\nu-1)\le2s_y^2$. When $\nu>2$ its variance is $(h_S/(\nu-1))^2/(\nu-2)$; both identities follow by integrating powers after the substitution $h_S/v=t$. This derives the [SC] formulas used below, including their original-unit scaling.

**Lemma V.** The squared Hellinger distance uses one minus affinity. Completing the square in the product of square roots of the two univariate Gaussian densities and then integrating $x$ gives
\[
 1-d_H^2=A E_x B,\quad A=\left(\frac{2s\sqrt v}{v+s^2}\right)^{1/2},
 \quad B=\exp\!\left(-\frac{\Delta(x)^2}{4(v+s^2)}\right).
\]
This identity is valid for every $P_x$, including discrete laws. Both factors are at most one, so $1-A$ and $E_x(1-B)$ are at most $d_H^2$. If $d_H\le e\le1/4$, let $r=\sqrt v/s$. Then $(r-1)^2/(1+r^2)=1-A^2\le2e^2\le1/8$. Solving $7r^2-16r+7\le0$ gives $r\le(8+\sqrt{15})/7<1.7$. Consequently $v+s^2\le(1+1.7^2)s^2<4s^2$, while
\[
 |v/s^2-1|\le (1+1.7)\sqrt{2(1+1.7^2)}\,e<8e .
\]

**Lemma HL.** On an A4 supporting set $U$ for $\delta$, $d_H\le e\le1/(29L^2)$ implies $E_x\Delta^2\le(162L^2)^2s^2e^2$. Indeed set $W=\Delta/(4s)$. Lemma V gives $B\le \exp(-W^2)$, so $E(1-\exp(-W^2))\le e^2$. Concavity on $[0,1]$ and monotonicity afterward yield $E\min(1,W^2)\le e^2/(1-\exp(-1))<1.6e^2$ for $e>0$. Write $\Delta=a+Z$ with $a=\hat a-\alpha+(Ex)^\top\delta$ and $Z=(D_x\delta)^\top D_x^{-1}(x-Ex)$ of variance $t^2=\|\delta\|_{\rm pr}^2$. A4 and exponential Markov in both signs yield $P(|Z|>z)\le2\exp(-z^2/(2L^2t^2))$ for $t>0$. Integration of $4z^3P(|Z|>z)$ gives $EZ^4\le16L^4t^4$ (for $t=0$, $Z=0$ a.s.). Since $(a+Z)^4\le8(a^4+Z^4)$ and $L\ge1$, $EW^4\le128L^4(EW^2)^2$. If $m=EW^2>0$, Cauchy–Schwarz applied on $\{W^2>m/2\}$ gives $m/2\le(EW^4\,P(W^2>m/2))^{1/2}$. Thus $\min(1,m/2)\le512L^4E\min(1,W^2)\le819.2 L^4e^2\le819.2/841<1$. It follows that $16s^2m\le16(1638.4)L^4s^2e^2<(162L^2)^2s^2e^2$ for $e>0$. The case $m=0$ is immediate, and $e=0$ follows by taking positive radii down to zero. This also proves the intercept identity
\[
 E_x\Delta^2=\{\hat a-\alpha+(Ex)^\top\delta\}^2+\|\delta\|_{\rm pr}^2. \tag{3.2}
\]

**Lemma ID.** For fixed $P_x$ under A8(a), $d_H\to0$ forces $(a',b,v)\to(\alpha,b_*,s^2)$, uniformly in the sense of an inverse modulus at each fixed parameter tolerance. To see this with only second moments, let $Z=(1,x^\top)^\top$ and $\Gamma=EZZ^\top$. Its smallest eigenvalue $\lambda$ is positive because $E(h^\top Z)^2=0$ forces the slope part of $h$ to have zero variance under $\Sigma\succ0$, then its intercept to vanish. Choose $K>0$ with $E[\|Z\|^2\mathbf1_{\|Z\|>K}]<\lambda/4$. For every unit $h$, the integral of $(h^\top Z)^2$ over $\{\|Z\|\le K,\ |h^\top Z|\ge\sqrt{\lambda}/2\}$ is at least $\lambda-\lambda/4-\lambda/4=\lambda/2$. Therefore $P(|h^\top Z|\ge t_0)\ge p_0$ with $t_0=\sqrt\lambda/2$, $p_0=\lambda/(2K^2)>0$. Apply this to the direction of $(a'-\alpha,b-b_*)=:g$. When $d_H\le1/4$ and $\|g\|>\eta$, Lemma V and the affinity identity imply
\[
 d_H^2\ge E_x(1-B)\ge p_0\{1-\exp(-t_0^2\eta^2/(16s^2))\}.
\]
For any $\eta>0$, choose a positive Hellinger radius smaller than $1/4$, $\eta/(8s^2)$ and the square root of this last bound. Then inside that ball $\|g\|\le\eta$ and $|v-s^2|\le\eta$. This proof is independent of which intercept the posterior supplies.

### 3.2 Fixed candidates, (I-a)

Thm M(i), under A8(a), gives posterior concentration in every fixed Hellinger ball about $f_0$ on a single probability-one event. Apply Lemma ID at each tolerance on that same event. The slope/variance bad set in (I-a) is contained in the complement of the corresponding Hellinger ball; this proves the simultaneous assertion. Moreover $E_x\Delta^2=g^\top\Gamma g\le\|\Gamma\|_{\rm op}\|g\|^2$, so the proof also gives convergence at every fixed root-mean-square tolerance with the fitted intercept (note 8).

Conversely, on the strong-law event $\bar x\to Ex$, $\bar y\to Ey$, the plug-in intercept satisfies $\hat a-\alpha=(\bar y-Ey)-(\bar x-Ex)^\top b_*-\bar x^\top\delta$. Slope concentration in ordinary norm then gives intercept concentration. From the affinity identity, $1-AE_x B\le1-A+E_x\Delta^2/(4s^2)$; variance concentration drives $1-A$ to zero by continuity. This proves the equivalence with fixed-law density consistency stated in §1.7.

### 3.3 Fixed candidates, (I-b)

The strong law applied jointly to the finitely many $x_j,y,x_jx_l,x_jy,y^2$ gives convergence of all sample means and covariances. Consequently $s_y^2\to\operatorname{Var}(y)>0$, $\hat D_S\to D_{x,S}$ and $G_S/n\to R_S\succ0$ for every nonempty $S$. Almost surely all columns are eventually retained and all subsets admissible because $n\ge2p$ eventually. Work on this event. For $S\supseteq T$, write $\hat b_S=E_{\Pi}(b_S\mid S,D)$ and $\hat\Sigma_S,\hat c_{Sy},\hat c_{Su}$ for sample covariances with divisor $n-1$. On a nonempty $S$, (3.1) and $G_S=(n-1)\hat D_S^{-1}\hat\Sigma_S\hat D_S^{-1}$ give, with $E_n=\hat D_S^2/((n+1)(n-1))$ and $A_n=\hat\Sigma_S+E_n$,
\[
 \hat b_S=\tfrac n{n+1} A_n^{-1}\hat c_{Sy},\qquad
 \hat b_S-b_{*,S}=\tfrac n{n+1}A_n^{-1}\hat c_{Su}
 -\tfrac{1}{n+1}b_{*,S}-\tfrac n{n+1}A_n^{-1}E_n b_{*,S}.             \tag{3.3}
\]
The second identity follows from $Y_c=Cx_S b_{*,S}+Cu$ using the raw design in this last expression, so $\hat c_{Sy}=\hat\Sigma_S b_{*,S}+\hat c_{Su}$. Here $A_n^{-1}\to\Sigma_S^{-1}$, $\Sigma_S=\operatorname{Var}(x_S)$, and $E_n=O_{\rm a.s.}(n^{-2})$. The last two terms are $O_{\rm a.s.}(n^{-1})$. Write $\tilde x_S=x_S-Ex_S$. Then
\[
 (n-1)\hat c_{Su}=\sum_i\tilde x_{i,S}u_i-n(\bar x_S-Ex_S)\bar u.
\]
The first term is a sum of independent centered vectors with second moment $nE\|\tilde x_S u\|^2<\infty$, since $E[(x_j-Ex_j)^2u^2]\le2E[x_j^2u^2]+2(Ex_j)^2s^2$ by A8(b). The second is $O_P(1)$ by the finite marginal variances and Chebyshev; independence between these empirical means is unnecessary. Thus $\sqrt n\,\|\hat b_S-b_{*,S}\|=O_P(1)$. The conditional covariance is $E_\Pi(v\mid S,D)\hat D_S^{-1}B_S\hat D_S^{-1}$ because the mean is independent of $v$. Its trace is at most $2s_y^2 |S|\|\hat D_S^{-1}\|^2/\lambda_{\min}(G_S)=O_{\rm a.s.}(1/n)$. The conditional squared-error moment consequently is $O_P(1/n)$, identically zero when $S=T=\emptyset$.

Thm M(ii) gives $\Pi(S\not\supseteq T\mid D)\to0$ almost surely under A8(a). The full tail is at most this mass plus the sum, over finitely many $S\supseteq T$, of the conditional tails. For each such $S$, Markov's inequality bounds the latter by $n E_\Pi(\|b-b_*\|_2^2\mid S,D)/M_n^2=o_P(1)$. This proves (I-b). A8(b) enters the score bound, and no exclusion result is required.

### 3.4 Many candidates, (II-a)

**Lemma D⁺ (density and model size; a checked lemma of the proof of Theorem 1, not a conclusion of Corollary 2(i)).**
Under the hypotheses of Corollary 2(i), with its constants $c_H$, $M_0$ and threshold $n_0(M)$, and with
$C_1:=C'_\star/C_\star^2$ (a function of $(s_{\mathcal C},A,c_\psi,\bar\kappa)$): for every fixed $M\ge M_0$ and all $n\ge n_0(M)$,
$$P^*\big[\Pi\{d_H(f,f_0)>\epsilon_n\ \ \text{or}\ \ |S|>|S_0^{\mathcal C}|+C_1M\mid D_n^{\mathcal C}\}>n^{-c_HM}\big]\le n^{-c_HM}.$$
*Source.* `Dept/wave2/D/PROOF.md` v1.1 (commit `97b9b890`, sha256 `917441014785cc60`): §3.3 (constants), Lemma
D-3.1(a), (b), (c2), (c3), §6 Steps 0–5; with `Dept/wave2/M/PROOF.md` Lemma R-M1(a)–(d) (same commit, sha256
`92a063a7dd52b1b4`) for the candidate problem. The display used inside is W3-DIST:DIST-1@1.0.3 (1.1)
(`Wave3/W3-DIST/lemmas/DIST12.md` @ `111c31af7990b881`; registry `claims.tsv:484`).

We consume this display as the accepted input. Under A9′ the measured pairs have the specified Gaussian law with target $f_0$; A10 supplies bounded sparsity and candidate A3–A6 are precisely the remaining hypotheses. The posterior and exceptional-data convention are those of the pinned display.

Fix $M\ge M_0$ and $n\ge n_1(M)$. For every draw outside its joint bad event, $d_H\le\epsilon_n$ and $|S|\le |T|+C_1M$. Thus $\operatorname{supp}\delta\subseteq U=S\cup T$ and $|U|\le2s_{\mathcal C}+\lceil C_1M\rceil=m_M$. The threshold $n_1(M)$ places $U$ inside the candidate A4 window and gives $\epsilon_n\le1/(29L^2)$. Lemmas V and HL yield the two parameter bounds in (II-a), including the stronger $E_x\Delta^2$ bound for the plain-English headline. The size clause is already true on this event. If $U\ne\emptyset$ it is one of the sets defining $\phi_n(M)$, so (1.1) gives the standardised bound. If $U=\emptyset$, $\delta=0$ and that bound is automatic. The minimum defining $\phi_n(M)$ is positive at each $n$: the candidate covariance is positive definite, there are finitely many sets, and at least one is eligible (use $T$ when nonempty, a singleton otherwise; $C_1M>0$). No lower bound independent of $n$ is used.

Each of the two joint bad-event probabilities in (II-a) is therefore bounded by the bad-event probability of Lemma D⁺, also on excluded data where both are set to one. This gives the stated polynomial bound with exactly its threshold and exponent. At $M=M_0$, the fixed $C=C_L\sqrt{M_0}$ has the declared dependence; for any $\eta>0$ and all sufficiently large $n$, $n^{-c_HM_0}<\eta$. The probability that the posterior prediction tail exceeds $\eta$ is at most $n^{-c_HM_0}$. Equation (3.2) proves the same control for root mean squared error with the fitted intercept (note 8). The bound on $|S|$ concerns excess *model size* over $|T|$ and does not assert inclusion of $T$.

### 3.5 Many candidates, (II-b)

Let $k=|T|\in[1,s_{\mathcal C}]$, $D_T=D_{x,T}$, $\theta^\circ=\hat D_T b_{*,T}$ and $\delta_n=1-\Pi(T\mid D)$. Cor M1(ii)(b), under its signed candidate assumptions, gives $\delta_n=O_P(r_n)$, including excluded data as failures. Conditional model averaging gives, for any Borel set $B$ of full coefficient vectors with the zero extension, $\Pi(B\mid D)-\Pi(B\mid T,D)=\sum_{S\ne T}\Pi(S\mid D)\{\Pi(B\mid S,D)-\Pi(B\mid T,D)\}$. Taking absolute values proves the simultaneous total-variation bound. If $T$ has positive mass, define
\[
 R_n=\frac{n}{s^2}E_\Pi(\|b-b_*\|_{\rm st}^2\mid T,D).
\]
Use $R_n=0$ otherwise. Conditional Markov gives the stated tail inequality for all $M>0$ on all eligible data, even if the design is ill-conditioned. We prove tightness by restricting its expectation to a high-probability *design* event. All following tail and starting-index assertions are along the candidate $n_{C_q+1},n_\beta$ onsets of Cor M1(ii)(b); fixed further lower bounds on $n$ are absorbed into the constants-only starting index.

**Design bounds.** On the checked event $\mathcal E^+_{\rm des}(q_n(1))$ of [DES], $q_n(1)=\min(p,\lceil C_q\log n\rceil)$, all sample-to-population variance ratios are in $[1/2,2]$, and $\|\mu\|^2\le2(n-1)\bar\kappa s^2$ for $\mu=C(x_{i,T}^\top b_{*,T})_{i=1}^n$. The affine empirical Gram lower bound in [DES] (ii), minimized over its intercept, gives
\[
 n^{-1}\sum_i\{w^\top(\zeta_{i,T}-\bar\zeta_T)\}^2
 \ \ge\ \tfrac12 w^\top R_T w
\]
for every $w$. In fact its right side before dropping the nonnegative intercept square is $(w^\top R_Tw+(\bar\zeta_T^\top w)^2)/2$. Replacing $w$ by $D_T\hat D_T^{-1}h$ and using A7′(a) at $J=\emptyset$ yields $\lambda_{\min}(G_T)\ge n\varphi^2/4$. [DES] (P$^+$) bounds the failure probability by $5n^A\exp(-c_2n/L^4)$ eventually. For all large $n$, $k\le\lfloor n/2\rfloor$; all columns are retained on this event and the response is nonconstant almost surely by A9′.

Here is also a direct verification of the high-probability design bounds *needed in this proof*, so their use does not require a separate concentration theorem. Adjoin one deterministic candidate to $T$ if $k=1$, so the resulting set $J$ has dimension between 2 and $\max(2,s_{\mathcal C})$. Let $R=R_J$ and $z=R^{-1/2}\zeta_J$. The array vectors $z$ are centered and isotropic. Every unit projection has fourth moment at most $16L^4$ by A4 and the tail integration of Lemma HL, since $|J|$ is fixed-bounded. The entries of $zz^\top$ have bounded variances by Cauchy–Schwarz. Entrywise Chebyshev, bounded dimension and $E\|\bar z\|^2=|J|/n$ imply
\[
 \big\|n^{-1}\sum_i(z_i-\bar z)(z_i-\bar z)^\top-I\big\|_{\rm op}=o_P(1)
\]
uniformly in the allowed row laws from the A4 onset onward (bound the operator norm by the dimension times the maximum entry). On the event that this norm is at most $1/4$, the centered population-standardised Gram on $J$ divided by $n$ lies between $3R/4$ and $5R/4$. For large $n$ this gives the variance ratios $[1/2,2]$ on $J$, the stated eigenvalue bound on $T$, and $\|\mu\|^2\le(5n/4)\operatorname{Var}(x^\top b_*)\le2(n-1)\bar\kappa s^2$. The two columns in $J$ are retained and $T$ is admissible. Thus restricting to this smaller collection of required bounds also suffices for $O_P(1)$. In either argument call the good design event $E$.

**Conditional calculation.** Take $n\ge4/\varphi^2$, so that every eigenvalue of $G_T$ on $E$ is at least one. On $S=T$, $\|b-b_*\|_{\rm st}^2\le 2\|\theta-\theta^\circ\|^2$. From (3.1), $Y_c=X_T\theta^\circ+Cu$ and $X_T^\top C=X_T^\top$,
\[
 \bar\theta-\theta^\circ=B_TX_T^\top u-H_T^{-1}(G_T+I)\theta^\circ,\qquad
 E_\Pi\|\theta-\theta^\circ\|^2=\|\bar\theta-\theta^\circ\|^2+
 E_\Pi(v\mid T,D)\operatorname{tr} B_T,
\]
where this last posterior expectation conditions on $T,D$. Given the design, $E^*u=0$ and $\operatorname{Cov}^*(u)=s^2 I_n$ by A9′. The cross term between the centered noise term and the fixed shrinkage term has conditional expectation zero. If $g=\lambda_{\min}(G_T)$, spectral calculus gives
\[
 \operatorname{tr}(B_TG_TB_T)\le k/g,\qquad
 \operatorname{tr} B_T\le k/g,\qquad
 \|H_T^{-1}(G_T+I)\|_{\rm op}
 =\max_\lambda\frac{\lambda+1}{(n+1)\lambda+1}\le\frac{2}{n+1}.
\]
Further, $\varphi^2\|D_T b_{*,T}\|^2\le b_*^\top\Sigma b_*\le\bar\kappa s^2$ by A7′(a) and A6. On $E$, $\|\theta^\circ\|^2\le2\bar\kappa s^2/\varphi^2$. Finally
\[
 E^*(s_y^2\mid x_{1:n})=\|\mu\|^2/(n-1)+s^2\le(2\bar\kappa+1)s^2,
\]
since $Y_c=\mu+Cu$ and $\operatorname{tr}C=n-1$. Using $E_\Pi(v\mid T,D)\le2s_y^2$, the bounds above imply, on $E$,
\[
 E^*(R_n\mid x_{1:n})\le
 \frac{8k}{\varphi^2}+
 \frac{16n\bar\kappa}{(n+1)^2\varphi^2}+
 \frac{16k(2\bar\kappa+1)}{\varphi^2}
 \le C_R:=\frac{(24+32\bar\kappa)s_{\mathcal C}+16\bar\kappa}{\varphi^2}.
\]
Hence $P^*(R_n>K)\le P^*(E^c)+C_R/K$. Taking $M=M_n\to\infty$ in the full tail bound gives (II-b). For prediction, use the same decomposition: off $T$ pay $\delta_n$ once, and on $T$ apply (1.1) with factor $\sqrt{k}$ (the conditional squared-error bound is multiplied by at most $s_{\mathcal C}$). Neither the number of wrong supports nor their coefficient moments enter. On an eligible data set $\delta_n$ on its own bounds the discrepancy from the posterior with known support, as claimed in §1.4.

## 4. Consequences and proofs of the signed notes

**Fixed-support covariance and spread (notes 4 and 5).** First work under the fixed law with $S\supseteq T$, $S\ne\emptyset$. The least-squares residual sum of squares divided by $n$ tends to $s^2$ almost surely. Indeed after the intercept is fitted the centered response decomposes into design signal plus $Cu$. With $P_S$ the orthogonal projection onto the centered columns, the residual is $(I-P_S)Cu$, and
\[
 n^{-1}\|Cu\|^2\to s^2,\quad
 n^{-1}\|P_S Cu\|^2=
 (X_S^\top u/n)^\top(G_S/n)^{-1}(X_S^\top u/n)\to0
\]
by the strong law for $x_j u,u$ and the normal equations (their first moments exist under A8(a)). Along the good fixed-law path, the difference $Q_S^c-\|(I-P_S)Y_c\|^2$ is nonnegative and bounded by $\|Y_c\|^2\max_{\lambda>0}(\lambda+1)/((n+1)\lambda+1)=O_{\rm a.s.}(1)$ because $G_S/n\to R_S\succ0$. Hence $Q_S^c/n\to s^2$. For the empty model when $T=\emptyset$, $Q_\emptyset^c/(n-1)=s_y^2\to s^2$. The inverse-gamma moments in (3.1) now give $E_\Pi(v\mid S,D)\to s^2$ and $\operatorname{Var}_\Pi(v\mid S,D)=O_{\rm a.s.}(1/n)$ for every superset. In particular its variance posterior concentrates at $s^2$ conditionally.

Since $n B_S=[(1+1/n)G_S/n+I/n^2]^{-1}\to R_S^{-1}$, (3.1) yields
\[
 n\operatorname{Cov}_\Pi(b_S\mid S,D)\longrightarrow s^2 D_{x,S}^{-1} R_S^{-1}D_{x,S}^{-1}=s^2\Sigma_S^{-1}
 \quad\text{almost surely}.
\]
Under A8(b), the multivariate i.i.d. finite-variance central limit theorem applied to $\tilde x_Su$ and (3.3) give
\[
 \sqrt n(\hat b_S-b_{*,S})=
 \Sigma_S^{-1}n^{-1/2}\sum_i\tilde x_{i,S}u_i+o_P(1)
 \ \Rightarrow\ N(0,\Sigma_S^{-1}\Omega_S\Sigma_S^{-1}),\qquad
 \Omega_S=E[\tilde x_S\tilde x_S^\top u^2].
\]
This compares posterior covariance with the covariance of the limiting sampling law; it does not require convergence of unconditional finite-sample moments of inverse sample Gram matrices. Multiplying the two limiting slope covariance matrices on both sides by $\Sigma_S$ shows equality exactly when $\Omega_S=s^2\Sigma_S$. Taking $S=\mathcal C$ gives the full matrix identity in note 5; a particular submodel uses the corresponding submatrix. If $E(u^2\mid x)=s^2$, equality follows by conditioning. Conversely take independent balanced Rademacher coordinates $x_1,x_2,x_3$ and $u=\sqrt{1+x_1x_2x_3/2}\,\xi$ for an independent standard normal $\xi$, so $E(u\mid x)=0$ and $s^2=1$. For each $j,l$, $E[x_j x_l x_1x_2x_3]=0$: for $j=l$ the triple has mean zero, and for $j\ne l$ the product reduces to the remaining mean-zero coordinate. Thus $\Omega=I=\Sigma$ while the conditional second moment takes two different values. The diagonal entries of the full $\Omega$ are finite precisely when $E(x_j^2 u^2)<\infty$ for each $j$, since $Ex_j$ and $Eu^2$ are finite; the off-diagonal entries then exist by Cauchy–Schwarz. As a concrete A8(a) law without this property, let $x_1$ be centered with finite nonzero second and infinite fourth moment, $x_2$ an independent standard normal, and $y=x_1\xi$ for an independent Rademacher $\xi$. The projection of $y$ is zero, $s^2=Ex_1^2>0$, and $E(x_1^2u^2)=\infty$. This explains the finite-moment clause in note 5 and why the location and rate statements assert no coverage.

For a fixed nonempty regular support and direction with positive limiting slope variance, the posterior fluctuation scaled by $\sqrt n$ about its own center has a nondegenerate normal limit by (3.1) and conditional variance concentration. More explicitly, a univariate normal of standard deviation $d$ puts at most $2\Phi(K/d)-1$ in any interval of length $2K$. In a nonempty fixed Gaussian candidate example satisfying (II-b), $d$ for a scaled active slope stays bounded below with posterior probability tending to one. Thus no fixed $K$ can replace a diverging multiplier in the general vanishing-tail assertion, even allowing an arbitrary data-dependent displacement of the conditional mean. There are degenerate zero-slope cases; the example establishes the need in general.

**Raw-scale example (note 1).** Use the example as signed with $p=2$, or append independent standard normal candidates up to the candidate dimension bound. The true standardized signal is one and the target floor is one, so the fixed threshold condition holds eventually. Under $x_1=z_1/\sqrt n$ the centered standardized design column equals that obtained from $z_1$ exactly, the response is $z_1+e$, and the working posterior on that column on the standardized predictor scale is identical in both parameterizations. In the ordinary $(z_1,y)$ regression the preceding fixed-law variance argument gives concentration of $v$ at 1 and $E_\Pi(v\mid T,D)\to1$. Also $n\hat s_1^2=\hat s_{z_1}^2\to1$. Here $G_T=n-1$, $H_T=n^2$, so the raw coefficient normal given $v,T,D$ has variance $v/(n\hat s_1^2)$, yielding the claimed limiting posterior variance. To conclude failure of contraction directly, on data with $n\hat s_1^2\le2$ and draws with $v\ge1/2$ the conditional normal has standard deviation at least $1/2$, irrespective of its center. Every interval of radius $1/4$ then has probability at most $2\Phi(1/2)-1<1$. These data and variance draws have probability tending to one in their respective laws. Cor M1(ii)(b) puts mass tending to one on $T$, so even this fixed-radius raw tail fails to vanish. The standardised norm obeys (II-b).

**Weak eigenvalues (note 2).** The coordinatewise bound and the stated restriction involving $\phi_n(M)$ follow by (1.1). If two unit-variance candidates have correlation $1-c/n$, the correlation eigenvalue along $(1,-1)$ is $c/n$; swapping $(b,0)$ and $(0,b)$ costs $2b^2c/n$ in squared prediction norm. The impossibility of a general standardized coefficient guarantee also has a direct sampling check. Use Gaussian pairs with this covariance, unit independent Gaussian error, and the two indicated slopes with fixed $b\ne0$ and $c>0$. All hypotheses of (II-a) hold eventually with common constants. The one-pair affinity of the two sampling laws is $E\exp[-b^2(x_1-x_2)^2/8]=(1+b^2c/(2n))^{-1/2}$. Their $n$-sample affinity thus tends to $\exp(-b^2c/4)>0$. For densities $f,g$, Cauchy–Schwarz on $|\sqrt f-\sqrt g|(\sqrt f+\sqrt g)$ implies total variation at most $\sqrt{1-(\int\sqrt{fg})^2}$. The two sequences of laws therefore cannot be distinguished with both errors tending to zero. Contraction at every fixed small standardized radius around the correct one under *both* sequences would yield just such a test by comparing the posterior masses of two disjoint balls. This distinguishes the unconditional prediction conclusion from the design-dependent coefficient radius.

**Subthreshold example (note 3, O-5).** Fix $p=2$, independent $x_1,x_2\sim N(0,1)$, independent $u\sim N(0,1)$ and $y=\beta_n x_1+u$ with $\beta_n=C_\beta\sqrt{\log(2\sqrt n)/n}$, $0<C_\beta<\sqrt2$. Both columns are retained a.s., and all four models are admissible at $n\ge4$. The assumptions of (II-a) hold uniformly for large $n$. We show that the **sum** of posterior probabilities of the two models containing 1 tends to zero. For either such $S$, put $k=|S|\in\{1,2\}$ and $P_S$ the centered design projector. Integrating the Gaussian square completed in (3.1) and then integrating the variance gives the exact odds against $\emptyset$,
\[
 \frac{\Pi(S\mid D)}{\Pi(\emptyset\mid D)}
 =\frac{w(S)}{w(\emptyset)}
 \left\{\frac{\det((n+1)G_S+I)}{\det(G_S+I)}\right\}^{-1/2}
 \left(\frac{2b_0+n-1}{2b_0+Q_S^c/s_y^2}\right)^{\nu}.
\]
The determinant ratio follows by factoring the prior precision $(G_S+I)/n$ from the posterior precision. The model prior odds are fixed in this example. Since $G_S/n\to I_k$ in probability, each factor $((n+1)\lambda+1)/(\lambda+1)$ divided by $n$ tends to 1, hence the log determinant penalty divided by $\log n$ tends to $-k/2$.

Write $x_{1:n,1}$ for the raw first column. Because $1\in S$,
\[
 P_SY_c=\beta_n Cx_{1:n,1}+P_Su .
\]
Conditionally on $X$, $\|P_Su\|^2$ is $\chi_k^2$; it is $O_P(1)$, and $\|Cx_{1:n,1}\|^2/n\to1$. Thus
$\|P_SY_c\|^2/\log n\to C_\beta^2/2$ in probability: its cross term is $O_P(\sqrt{\log n})$, and $n\beta_n^2/\log n\to C_\beta^2/2$. Further $s_y^2\to1$ by the sample second moments of $x_1,u$ and $\beta_n\to0$. Let $t_S=\|P_SY_c\|^2/((n-1)s_y^2)=O_P(\log n/n)$. The ridge smoother is bounded above by $P_S$, so $Q_S^c/s_y^2\ge(n-1)(1-t_S)$. The log of the last odds factor is at most $\nu[-\log(1-t_S)]$, and $\nu t_S^2=o_P(1)$. Therefore for each $\eta>0$ the probability that the log odds divided by $\log n$ exceeds $-k/2+C_\beta^2/4+\eta$ tends to zero. Even for $k=1$ the leading bound is strictly negative. Each posterior model probability is at most its odds against $\emptyset$, so the asserted sum vanishes. On the complementary models the first slope is zero and, since $\Sigma=I$, the prediction error is at least $\beta_n$. It follows that for every nonnegative $h_n=o(\sqrt{\log n/n})$,
\[
 \Pi(\|b-b_*\|_{\rm pr}>h_n\mid D)\longrightarrow 1\quad\text{in }P^*\text{-probability}.
\]
For a purported rate $a_n=o(\sqrt{\log n/n})$ with $a_n>0$, one can also choose $M_n\to\infty$ slowly enough that $M_na_n=o(\sqrt{\log n/n})$. Thus the lower bound rules out this improvement in the diverging-multiplier convention as well. This settles O-5 for the specified posterior and class, including the model $\{1,2\}$ that losing the exact model alone does not exclude. It asserts no minimax bound for other procedures.

**Almost-sure optional rate (note 7).** The already checked score LIL, [PM] §4, Lemma L (4.1), bounds both $\sum_i u_i$ and all $\sum_i x_{ij}u_i$ by $O_{\rm a.s.}(\sqrt{n\log\log n})$ under A8(a,b). Explicitly, apply the classical i.i.d. finite-variance LIL to each centered coordinate of $(1,x^\top)^\top u$, including both signs; the finite intersection has probability one, and a coordinate of variance zero is a.s. zero. Since $\bar x$ converges, $\sum_i(x_{i,S}-\bar x_S)u_i$ has the same bound on one event for all $S$. In (3.3) this gives squared center error $O_{\rm a.s.}(\log\log n/n)$, while the conditional spread is $O_{\rm a.s.}(1/n)$. The finite-superset mixture proof of §3.3 now applies pathwise with squared radius $M_n^2\log\log n/n$. The pathwise bound is independent of $M_n$, proving the stated quantifiers. This proof concerns only the signed optional note.

**Projection with omitted predictors, scope and note 9.** In a larger Gaussian linear regression, the normal equations give $b_*=\beta^*_{\mathcal C}+\Sigma_{\mathcal C\mathcal C}^{-1}\Sigma_{\mathcal C O}\beta_O^*$ where $O$ contains the omitted active predictors. With jointly Gaussian predictors and nonsingular candidate covariance, each omitted signal minus its linear projection is Gaussian and independent of the candidates by zero covariance. Adding independent Gaussian model noise therefore gives A9′. Projection sparsity remains a separate condition. For unit-variance predictors with correlation $\rho^{|j-k|}$ and $|\rho|<1$, project an omitted coordinate on its nearest candidate on each available side. For any candidate $j$ to the left of the left neighbour $\ell$, its covariances with the omitted coordinate and the chosen neighbours are the corresponding covariances of $\ell$ multiplied by $\rho^{\ell-j}$. The normal equation at $\ell$ makes the residual orthogonal to $j$; the right side and one-sided case follow by the identical covariance factorization. Each omitted coordinate thus adds at most two indices. For independent blocks of size at most $b$, the candidate covariance inverse is block diagonal and the covariance vector for an omitted variable vanishes outside its block, adding at most $b-1$ indices. Adding these bounds over $O$ gives the two L-10 bounds in signed §2.3. For common positive correlation $\rho$ and one omitted coefficient $\beta_o^*$, the covariance vector is $\rho\mathbf1$, and $\Sigma_{\mathcal C\mathcal C}\mathbf1=(1+(p-1)\rho)\mathbf1$. Each projected coefficient receives $\beta_o^*\rho/(1+(p-1)\rho)$. If that was the only full-model signal, the target is dense and fails A10 as $p\to\infty$. The archived specifications in signed §2.3 establish the autoregressive covariance form for S1 and S2 only. The ledger's Note 2 to L-07 records the separate numerical comparison for note 9: the sufficient $C_{\rm sel}\ge45.25$ in the selection input was not met in a simulated cell. (II-a) never uses this threshold. Note 6 lists scope exclusions; none is used as a proof step.

## Lemma status

| Result | Status and use |
|---|---|
| Population projection, norm comparison and plug-in mean identity | Proved in §§3.1–3.2, including zero coefficient error. |
| Hellinger affinity, V, HL and ID | Gaussian integral, scalar inequalities, fourth-moment bound and fixed-law identification proved in §3.1. |
| Conditional Gaussian/inverse-gamma posterior, score and covariance | Derived in §3.1 and §4 from the specified posterior. The conditional score agrees with [SC] (1)(a), (2)(c). |
| Theorem 3(i), (ii) | Locked theorem conclusions. Part (i) gives the common probability-one event for (I-a). Part (ii) removes underfitting models for (I-b) and its optional note. |
| Lemma D⁺ | Accepted pinned lemma, quoted with source in §3.4. Only the combined density-and-size bound is consumed for (II-a). |
| Corollary 2(ii)(b) | Signed exact-selection conclusion under A9′ used in §3.5. Neither the inclusion-only statement nor an expectation-rate strengthening is required. |
| Design bounds for (II-b) | [DES] (P$^+$), (i), (ii), (iv)′ as recorded in the signed proposal. The bounds needed for tightness are also obtained directly in §3.5 by a bounded-dimensional second-moment argument. |
| Fixed-law sandwich, raw-scale and weak-eigenvalue examples, two-candidate sharpness, projection sparsity | Proved in §4. The sharpness calculation includes every support containing the active coordinate. |
| Optional score LIL | [PM] §4, Lemma L, (4.1), the accepted input explicitly named in signed note 7. Its application to sample-centered scores is proved in §4. |

The classical probability operations used are the i.i.d. strong law on integrable coordinates, the finite-variance i.i.d. CLT in the signed covariance note, Cauchy–Schwarz and Markov/Chebyshev. The fourth-moment and small-ball implications used for (II-a) were derived explicitly.

## Checks

| Boundary or convention | Verification |
|---|---|
| Two candidates | The posterior definition admits both when $n\ge4$ and both are retained. The finite-superset proof and the design bounds allow $p=2$. The sharpness proof treats the singleton and two-variable active models separately by their size. |
| Empty target, fixed candidates | Thm M(i) still applies. Every possible model contains the target, and the empty conditional draw has exactly zero slope. All nonempty supersets are covered in §3.3. |
| Empty target, many candidates | (II-a) includes it, even with $s_{\mathcal C}=0$. If $S$ is also empty use zero slope error directly; Lemma HL still bounds the fitted intercept, a constant across fresh $x$. If $S$ is nonempty use $U=S$. (II-b) explicitly requires a nonempty target. |
| Target at the sparsity bound | Every use of sparsity is non-strict: $k\le s_{\mathcal C}$, $|S\cup T|\le m_M$, and the constants include $k=s_{\mathcal C}$. The eventual model cap admits $T$, also when $T=\mathcal C$. |
| Constant response or fewer than two retained candidates | All posterior bad-event probabilities equal one by the signed convention. Under A8(a) the strong law gives only finitely many such samples almost surely. Lemma D⁺ counts them in its sampling bound for (II-a). In (II-b) their sampling probability tends to zero; on a good design there are two retained columns and a nonconstant response almost surely. The pointwise total-variation statement is confined to defined posteriors assigning positive mass to $T$. |
| Defined posterior with dropped target column or inadmissible $T$ | The restricted conditional distribution is only invoked at positive target mass. Otherwise $\delta_n=1$ already bounds the tail, and the extension of $R_n$ is zero. |
| General response law and intercept | Fixed candidates require the stated projection moments and rank. A9′ makes the candidate conditional model Gaussian in Part II. Identity (3.2) tracks the fitted intercept in both parts without a likelihood assumption on the true conditional law in Part I. |

## Open points

- **O-5 settled.** §4 proves the example-specific lower bound on the rate for this posterior under the hypotheses of (II-a).
- **O-6 settled for the proof.** §3.1 verifies $8$, $1/(29L^2)$ and $162L^2$; §3.5 verifies the threshold $n\ge4/\varphi^2$ and supplies an explicit admissible $C_R$. The constants $c_H,M_0,C_1,n_0(M)$ come from the accepted Lemma D⁺.
- **O-8 remains open.** The A10 design sentence covers S1 and S2. Its extension to the $p=10^6$ runs requires a separate check of their specification, as directed at sign-off.
- The frozen assertions and assumptions require no change. O-1 is covered by HQ's acceptance of the pin, O-2 by the ledger pass, O-3 and O-4 by the signed statement and O-7 remains outside it.

## Citations used

- **Statement and assumptions.** `Theory_work/Dept/cor3/phase1/PROPOSAL_FINAL.md` (HQ sign-off, including note 5 and O-8), `Theory_work/LEDGER.md` (L-01–L-10, plus Notes 2 and 4), and `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` v1.1 (Thm M(i),(ii), Cor M1(ii)(b) and the candidate thresholds). B1 is outside the proof.
- **Pinned input and checked in-project calculations.** The complete Lemma D⁺ pin is in §3.4. [PM] and [PD] denote the M and D proofs at that pin. [SC], [DES] and [HL] denote `Theory_work/Dept/wave2/shared/L-SCORE.md`, `L-DES.md` and `L-HELL.md`; [BR] denotes `Theory_work/Dept/a6_snr/BRIDGE.md`. The proof derives the posterior identities, affinity and active-support bounds it needs; [PM] §4 supplies the optional LIL. The accepted pin is subject to the signed REVISIT rule if either locked input or the pinned [PD] §3.3, §5, §6 or DIST-1 (1.1) changes.
- **Verified literature used for interpretation.** Buja et al. (2019), *Models as approximations I: consequences illustrated with linear regression*, *Statistical Science* 34, 523–544, DOI 10.1214/18-STS693, Proposition 7 and (16)–(18), arXiv:1404.1578v4 p. 15 (sandwich object). Bühlmann and van de Geer (2015), *High-dimensional inference in misspecified linear models*, *Electronic Journal of Statistics* 9, 1449–1473, DOI 10.1214/15-EJS1041, arXiv:1503.06426v1 (A2) p. 4 and (A5)(b) p. 5 (sufficient score-moment condition and projection sparsity). The verification records are `Theory_work/Dept/cor3/phase1/round1/CITE_VERIFY.md` and `phase1/round2/CITE_VERIFY.md` under the same corollary directory. The (A6) erratum applies: (A6) lower-bounds the adjusted variance; its finiteness follows from the cited paper's (A3) and (A7). The stronger bounded-covariate route for A8(b) uses (A2). No inaccessible White paper is used.
- **Examples.** The paper's `Docs/Writing/paper_smcbvs/sections/05g_proof_M.tex` at `0fd2cb7c` identifies the signed two-candidate example; §4 proves the extension directly. For the S1/S2 covariance structures the phase‑1 record identifies `Docs/Writing/paper_smcbvs/sections/02_simulations.tex` at `0fd2cb7c` and the generator and settings at `d97eecba`. The comparison in note 9 is the signed Theorem 2 and ledger record, not a new numerical experiment.
