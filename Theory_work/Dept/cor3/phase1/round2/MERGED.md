# Corollary 3 (coefficient contraction under misspecification), phase 1, round 2: MERGED

Prover-F, 2026-12-06. Inputs: `round2/DRAFT_F.md` and `round2/DRAFT_A.md` (`dept/theory-cor3` `2d3a8204`), both
revisions of `round1/MERGED.md`. Package: `round1/PACKAGE.md`; exact wording of the fixes:
`round1/JUDGE_RULINGS.md` (`dept/theory-cor3` `c16bc3da`). Ledger: `Theory_work/LEDGER.md` on main `96f38694`. Citation
records: `round1/CITE_VERIFY.md` (with its round-2 erratum on (A6)), `round2/CITE_VERIFY.md` (the (A2) addendum).
Protocol: `Docs/HQ/THEORY_PROTOCOL.md`. Paths are relative to `Theory_work/` unless they start with
`Docs/`, `round1/` or `round2/`. [LS] = `Dept/wave1_plan/LOCKED_STATEMENTS.md` (v1.1). [PM] = `Dept/wave2/M/PROOF.md`.
[PD] = `Dept/wave2/D/PROOF.md` (v1.1). [HL] = `Dept/wave2/shared/L-HELL.md`. [DES] = `Dept/wave2/shared/L-DES.md` (v1.1).
[SC] = `Dept/wave2/shared/L-SCORE.md`. [BR] = `Dept/a6_snr/BRIDGE.md`. **Theorem 3** = Thm M of [LS]; **Corollary 2** =
Cor M1 of [LS], with A9′. Nothing here uses B1's theorem or ledger rows L-28 onward.

**Inputs as locked at [LS] v1.1 (Theorem 3 = Thm M, Corollary 2 = Cor M1 with A9′) and Lemma D⁺ as pinned in §3.4. A
change to either statement, to `wave2/D/PROOF.md` §3.3, §5 or §6, or to DIST-1 (1.1), marks Corollary 3 REVISIT.**

## Merge notes

1. **Choice: unified.** The two round-2 drafts resolve J1-1 to J1-6 in the same way and do not disagree on any
   statement, assumption or proof step. The text is F's draft with A's additions.
2. **From A.** §2.2 also copies L-01 and L-02 (they enter through A9′ and A10), and L-10 character for character.
   §2.3 quotes ledger Note 4 verbatim before the derivations; the derivation for correlation $\rho^{|j-k|}$ uses
   covariances only; the equal-correlation case has an explicit instance with no cancellation; the simulation designs
   are also read in the paper's simulation section. The tighter raw-coordinate bound $(C_2+|Ex_j|)^2\sigma^2_{\mathcal C}$.
3. **From F.** The four pinned lines of Lemma D⁺ for phase 2; the explicit coefficients in the $\rho^{|j-k|}$ case; the
   design specification read in the harness itself; the all-$n$ form of the shrinkage bound; open point O-8.
4. **For the judge.** One item, at the end of §2.3: two wording corrections to the ruled Test text of L-08(b), with
   the exact replacement text. The ledger text is copied unchanged.

## Round-2 changes

| Item | Fix | Where |
|---|---|---|
| **J1-1** | "Input D⁺" is now **Lemma D⁺**, named and pinned, with the judge's text and record; the four pinned lines of its derivation are listed for phase 2. Theorem A(ii) is no longer a source. REVISIT line added to the header. §1.3 and §1.7 say "Lemma D⁺". | header; §1.3; §1.7; §3.4; §3.6; §4 O-1 |
| **J1-2** | §2.3: the paragraphs on L-08(a), L-08(b), L-09 are replaced by the ruled Test texts, verbatim, each with its status. Scope sentence added after the headline and as the first sentence on Part II in §1.4. §5: item 4 moved to "known limits" for L-09 and kept for L-08; items 2 and 5 marked unreachable, not used as a test; item 8 not used. | §0; §1.4; §2.3; §5 |
| **J1-3** | L-08(b) by a verified stronger condition: bounded covariates, Bühlmann and van de Geer (A2), now recorded (`round2/CITE_VERIFY.md`, V-A2, VERIFIED). The necessity sentence is deleted. Tag CHANGES L-08 (wording only), accepted; §2.2 carries the new row text from main; the remark under §2.2 is deleted. Two wording corrections to the ruled Test text are put to the judge with replacement text (centred covariates; the reading of (A6)). | §2.1; §2.2; §2.3 ("For the judge") |
| **J1-4** | New paragraph "A10 when predictors are left out": ledger Note 4 verbatim, then the three cases derived and checked by both provers (correlation $\rho^{|j-k|}$: holds; independent blocks: holds; equal correlation: fails, and no beta-min does not rescue it). Simulation specification read in two places: both designs have $\Sigma_{jk}=\rho^{|j-k|}$. Pointer wording for the passed rows corrected. | §2.3 |
| **J1-5** | Headline opens with "For $2\le|\mathcal C|\le n^A$ candidates fixed before the data are seen". New note on (II-b): the L-07 Note 2 sentence. | §0; §1.5 note 9 |
| **J1-6** | Part I from conclusions only. (I-a): route 1 is the proof; route 2 is a cross-check, marked as using the inside of [PM] §6. (I-b): the spread and the centre are derived from [SC], the strong law and A8(a); [PM] §6 Step 3, (6.3) and Lemma F2 are no longer cited. §3.6 lists Thm M(i), (ii) as conclusions and [PM] Lemma M0 only. | §3.2; §3.3; §3.6 |
| Nitpicks marked "Apply" | CF-8: A9′ own use in (II-a) is "none; through Lemma D⁺ only". CN-6(2): the design event is named $\mathcal E^+_{\rm des}(q_n(1))$. CN-6(3): $\sigma^2_{\mathcal C}$ throughout; $n\ge4/\varphi^2$ stated. | §2.1; §3.5 |
| Optional nitpicks, applied | "with the fitted intercept" in the headline gloss; "$1\le\lvert S_0^{\mathcal C}\rvert$ is a restriction on the target, inherited from Corollary 2(ii)"; "for this posterior" in §1.7; "at least the effect" in the sharpness note; one sentence that (II-a) is also a corollary of Theorem 1. | §0; §1.5 note 3; §1.7; §2.1 |

Nothing else of substance is changed from `round1/MERGED.md`.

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
| A8(a) | uses L-08, part (a) (row text of main `96f38694`) | (I-a), (I-b) | identifiability constant of Lemma ID; almost-sure limits in (I-b) |
| A8(b) | uses L-08, part (b) (row text of main `96f38694`; round-1 tag CHANGES L-08, wording only, accepted) | (I-b) | finite variance of the score: the $\sqrt n$ scale of the posterior centre |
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

### 2.2 Text of the rows (copied from `Theory_work/LEDGER.md` on main `96f38694`)

- **L-01.** **A1 (Gaussian linear model).** The pairs $(x_i,y_i)$ are i.i.d. copies of $(x,y)$, and $y=\alpha^*+x^\top\beta^*+\varepsilon$ with $\varepsilon\sim N(0,\sigma_*^2)$ independent of $x$ and $\sigma_*^2>0$. The quantities $\alpha^*,\beta^*,\sigma_*$ and $P_x$ may depend on $n$.
- **L-02.** **A2 (Sparsity).** $s_0\le s$ for a fixed integer $s\ge0$. $s_0$ may vary with $n$ inside $\{0,\dots,s\}$; constants are maxima over this range.
- **L-03.** **A3 (Dimension).** $2\le p\le n^A$ for a fixed $A\ge1$.
- **L-04.** **A4 (Sub-Gaussian predictors).** Every predictor has positive finite variance. There is a fixed $L\ge1$ such that, for every fixed $c>0$, there is $n_c$ with $E\exp(t\,w^\top\zeta)\le\exp\{L^2t^2\operatorname{Var}(w^\top\zeta)/2\}$ for all $n\ge n_c$, every $t\in\mathbb R$ and every $w\in\mathbb R^p$ supported on a set of at most $c\log n$ predictors.
- **L-05.** **A5 (No near-exact collinearity).** There is a fixed $c_\psi>0$ such that, for every fixed $c>0$, there is $n_c$ with $n\,\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge c_\psi$ for all $n\ge n_c$ and every nonempty set $T$ of at most $c\log n$ predictors.
- **L-06.** **A6 (Bounded signal-to-noise ratio).** There is a fixed $\bar\kappa>0$ with $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\,\sigma_*^2$.
- **L-07.** **A7′ (Identifiability and signal), replaces A7.** Put $j_0:=\lceil(2A+1)s_0\rceil+1$. **(a) Small-set floor (anchored at the true model).** $\lambda_{\min}\{\operatorname{Corr}(x_{S_0\cup J})\}\ge\varphi^2$ for every set $J$ of at most $j_0$ predictors outside $S_0$, for a fixed $\varphi\in(0,1]$ (used with $s_0\ge1$, so $S_0\cup J\neq\emptyset$). Sets are subsets of $\{1,\dots,p\}$, so their size is automatically at most $\min\{p,s_0+j_0\}$. **(b) Beta-min.** $\varphi\,b_{\min}\ge C_\beta\sqrt{\log(p\sqrt n)/n}$ for a fixed constant $C_\beta$. The assumption only names $C_\beta$; the quantifier "$C_\beta>C_{\rm sel}(s,A)$" sits in the theorem (Fable memo 1.5). With $\varphi$ inside, $C_{\rm sel}$ depends only on $(s,A)$. The condition may hold only from some index on; $n_\beta$ is the least integer such that (b) holds at every $n\ge n_\beta$ ($n_\beta=1$ if it holds at every $n$; §0, Thm S note 5).
- **L-08.** **A8 (Fixed candidate dimension).** The pairs $(x_{\mathcal C,i},y_i)$, $i=1,2,\dots$, form **one** i.i.d. sequence of copies of $(x_{\mathcal C},y)$, whose joint law is fixed (it does not depend on $n$); $\mathcal C$ is a fixed set with $2\le|\mathcal C|<\infty$; **(a)** $Ey^2<\infty$, $E\|x_{\mathcal C}\|^2<\infty$, $\operatorname{Var}(x_{\mathcal C})$ is nonsingular and $\sigma^2_{\mathcal C}>0$; **(b)** $E(x_j^2\varepsilon^2_{\mathcal C})<\infty$ for every $j\in\mathcal C$. Results concern $n\ge2|\mathcal C|$. In this range $K=|\mathcal C|$ whenever all candidate columns are retained (v1.0.2, F17).
- **L-09.** **A9′ (Gaussian residual given the candidates), replaces A9.** For a candidate set $\mathcal C=\mathcal C_n$ that is fixed before the data are seen, the pairs $(x_{\mathcal C,i},y_i)$ are i.i.d., $\operatorname{Var}(x_{\mathcal C})$ is nonsingular, and the residual $\varepsilon_{\mathcal C}=y-\alpha_{\mathcal C}-x_{\mathcal C}^\top\beta^{\mathcal C}$ is $N(0,\sigma^2_{\mathcal C})$ and independent of the whole vector $x_{\mathcal C}$, with $\sigma^2_{\mathcal C}>0$.
- **L-10.** **A10 (Sparse pseudo-true model).** |S_0^{\mathcal C}|\le s_{\mathcal C} for a fixed integer $s_{\mathcal C}\ge0$.

(L-01 and L-02 enter only through A9′ and A10. The ledger is a table, so it writes the bars of $|\mathcal C|$,
$\|x_{\mathcal C}\|$ and $|S_0^{\mathcal C}|$ with escapes; these are removed here and the text is otherwise character for
character. *For the manager, display only:* the ledger cell of L-10 has no math delimiters around its first formula,
which reads $|S_0^{\mathcal C}|\le s_{\mathcal C}$; it is copied as it stands.)

### 2.3 Credibility

Ledger status on main `96f38694`: L-03, L-04, L-05, L-06, L-07, L-10 **passed** (recorded in `Theory_work/LEDGER.md` on
main; citation records on `dept/theory-t2` and `dept/theory-b1`). L-08(a) **passed**. L-09 **passed**. L-08(b)
**accepted, pending Corollary 3 J1-3**: the pending item, the verifier's quote of (A2), is now recorded
(`round2/CITE_VERIFY.md`, V-A2, VERIFIED). The three Test texts ruled in round 1 follow, verbatim from the ledger.
(The L-08 Test is one ledger cell; it is shown in its two parts, wording unchanged, so that each carries its status.)

**L-08, Test, part (a).**
> **(a)** Route F (Fundamental): the sampling model (one i.i.d. sequence from one fixed law and a fixed finite candidate set, the classical fixed-dimension setting) with the conditions under which the target exists, is unique and is not degenerate. Finite second moments make the mean squared error finite. Nonsingular $\operatorname{Var}(x_{\mathcal C})$ makes the coefficient vector of the best linear predictor unique; with a singular covariance the predictor is still unique but its coefficients, and so $S_0^{\mathcal C}$, are not. $\sigma^2_{\mathcal C}>0$ keeps the target inside the working family, whose variance is positive; it excludes a response exactly linear in the candidates. Nothing is asked of the law of the response beyond $Ey^2<\infty$. Same ruling as L-28 (the array form). Literature, supporting, verified, same form for the moment and rank conditions: Buja et al. (2019), §3.1–§3.2 and (4), arXiv:1404.1578v4 p. 6 (square-integrable variables, full-rank $E[\vec X\vec X^\top]$, the target is the population least-squares functional and the response surface is not assumed linear; i.i.d. pairs, p. 11; an expository paper, 'stated without regularity conditions', p. 4); Bühlmann and van de Geer (2015), §3, (5)–(6), arXiv:1503.06426v1 p. 3 (i.i.d. rows, second moments, linear projection; stronger in the response law: additive noise independent of the covariates). Same type, not nested: Song and Liang (2015), Condition 4, Theorem 4 and Corollary 2, p. 957 (second moments of the subset; 'no exact multicollinearity' for the support result; a Gaussian linear full model). None of the three states $\sigma^2_{\mathcal C}>0$; that clause rests on Route F. Known limits: predictors or a response without second moments; exactly collinear candidates (a full set of dummy columns, compositional predictors); a candidate set chosen from the same data; a law that changes with $n$.

Status: **passed**.

**L-08, Test, part (b).**
> **(b)** Route L (Literature), implied by a verified stronger condition: under (a), bounded covariates (Bühlmann and van de Geer (2015), (A2), arXiv:1503.06426v1 p. 4) give $E(x_j^2\varepsilon^2_{\mathcal C})\le C_2^2\,\sigma^2_{\mathcal C}<\infty$ (derived). Same object, verified: the variance of the least-squares score of the projection is the middle matrix $E[\delta^2\vec X\vec X^\top]$ of the limit law in Buja et al. (2019), Proposition 7, (16)–(18), arXiv:1404.1578v4 p. 15, where the moment condition is left implicit; its finiteness is assumed for the adjusted regressor in Bühlmann and van de Geer (2015), (A6), p. 5. No source that could be read states $E(x_j^2\varepsilon^2_{\mathcal C})<\infty$ in these words. White (1980), International Economic Review 21(1), 149–170, is the expected place and is unreachable; the row does not depend on it. The condition also holds when $E\lVert x_{\mathcal C}\rVert^4<\infty$ and $Ey^4<\infty$ (Cauchy–Schwarz; derived). It is used as a sufficient condition; its necessity is not claimed. Known limit: candidates and a residual with second moments only.

Status: **accepted, pending Corollary 3 J1-3**. The pending record now exists: `round2/CITE_VERIFY.md`, V-A2: "(A2)
$\max_j\|X_j^{(0)}\|_\infty\le C_2<\infty$", p. 4, VERIFIED as an almost-sure bound on each covariate, stronger than A8(b).
The judge rules the pass.

**L-09, Test.**
> Route F (Fundamental): A9′ is A1 (L-01, passed on Route F) for the candidate data: the Gaussian linear model whose likelihood defines the posterior, stated for the predictors that are measured (`wave2/M/PROOF.md`, Lemma R-M1(a)). Under A9′ the working model is correct for the candidates; the only misspecification it allows is that predictors were left out. I.i.d. pairs and a candidate set fixed before the data are seen are the sampling design. Nonsingular $\operatorname{Var}(x_{\mathcal C})$ is not part of A1 and does not follow from the candidate A5, which bounds only sets of at most $c\log n$ candidates; it is the condition under which the coefficient target and its support are unique (the Fundamental ruling of L-08(a) and L-28). Route L (Literature), implied by a verified stronger condition, for the reading under a larger model: a Gaussian linear model with a jointly Gaussian random design (Wainwright (2009, Lasso), §3 and §3.1, arXiv:math/0605740v1 p. 8: 'each row $x_k$ is chosen as an i.i.d. Gaussian random vector with covariance matrix $\Sigma$', with independent $N(0,\sigma^2)$ noise) satisfies A9′ for every candidate subset with nonsingular covariance (derived from the conditional law of a Gaussian vector, LOCKED v1.1, remark after A9′; not a statement of the paper). Supporting, same model at the full predictor set: Song and Liang (2015), model (1) and density (2), pp. 947, 950. Joint Gaussianity is sufficient, not necessary: under A1, A9′ holds exactly when the left-out signal is affine in the candidates plus an independent centred normal term (the equivalence uses Cramér (1936), Satz 1, Math. Z. 41 p. 406). Known limits. A9′ fails whenever the residual is not normal or depends on the candidates: an active left-out binary predictor that stays random given the candidates; a nonlinear conditional mean, even with a jointly Gaussian design, since the projection error is then not mean-independent of the candidates (Bühlmann and van de Geer (2015), arXiv:1503.06426v1 p. 3: 'we typically have that $E[\varepsilon^{(0)}\mid X^{(0)}]\neq0$'); heteroscedastic noise. An exact linear dependence among the candidates violates the nonsingularity clause. Not support for the row: Bühlmann and van de Geer (2015), Proposition 3 (the support of the projection, not the law of its residual); Zhang and Huang (2008) (Gaussian covariates only). Related work, analogy only: Grünwald and van Ommen (2017) (arXiv:1412.3730v3 read, not the journal text).

Status: **passed**.

**A10 when predictors are left out.** The L-10 pass stands for Corollary 3 (judge, round 1). The same-object quote,
(A5)(b) of Bühlmann and van de Geer, is now also in this run's record (`round2/CITE_VERIFY.md`, V-A5b). The ledger
records the scope as follows (Note 4, verbatim).

> **Note 4 (L-10 with left-out predictors; Corollary 3 judge, phase 1 R1, dept/theory-cor3 c16bc3da).** The pass rests on the same-form and same-object legs of the Test, which do not depend on the law of the residual. Under A9′ the two sufficient routes of the Test say nothing new: $E[y\mid x_{\mathcal C}]$ is then linear in the candidates, so the set of variables in the conditional mean is $S_0^{\mathcal C}$ itself. With a sparse full model (A1, A2) and left-out predictors, $\beta^{\mathcal C}=\beta^*_{\mathcal C}+\gamma$, and A10 is a condition on $\gamma$, the coefficients of the projection of the left-out signal on the candidates; sparsity of the full model alone does not give it. For jointly Gaussian predictors (derived in the Corollary 3 file): with correlation $\rho^{\lvert j-k\rvert}$ each left-out active predictor projects on its nearest candidate on each side only, so $\lvert S_0^{\mathcal C}\rvert\le\lvert S_0\cap\mathcal C\rvert+2\lvert S_0\setminus\mathcal C\rvert$; with independent blocks of at most $b$ predictors, $\lvert S_0^{\mathcal C}\rvert\le\lvert S_0\cap\mathcal C\rvert+(b-1)\lvert S_0\setminus\mathcal C\rvert$; with equal correlation $\rho\in(0,1)$ and one left-out active predictor, $\gamma_j=\beta^*_O\rho/\{1+(\lvert\mathcal C\rvert-1)\rho\}$ for every candidate, so $S_0^{\mathcal C}$ is all of $\mathcal C$ unless a coefficient cancels, and A10 fails once $\lvert\mathcal C\rvert>s_{\mathcal C}$ although A9′, A4, A5 and A6 hold. Corollary 3(II-a) has no beta-min, but this case is excluded by A10.

*Derivations (both provers derived and checked the three cases independently).* Write $O=S_0\setminus\mathcal C$. From
the normal equations,
$\gamma=\operatorname{Var}(x_{\mathcal C})^{-1}\operatorname{Cov}(x_{\mathcal C},x_O)\,\beta^*_O=\sum_{k\in O}\beta^*_k\,g^{(k)}$,
where $g^{(k)}$ is the coefficient vector of the best linear predictor of $x_k$ from the candidates. The supports below
depend on the covariance only; joint Gaussianity is what makes A9′ hold for every candidate set with nonsingular
covariance. Predictors are taken with unit variance, which does not change supports.
- **Correlation $\rho^{|j-k|}$, $|\rho|<1$: A10 holds.** Let $\ell<k<r$ be the nearest candidates on each side of a
  left-out $k$, and regress $x_k$ on $(x_\ell,x_r)$. For a candidate $j\le\ell$, the covariances of $x_j$ with
  $(x_k,x_\ell,x_r)$ are $\rho^{\ell-j}$ times those of $x_\ell$, so the residual is orthogonal to $x_j$ by the normal
  equation at $\ell$; for $j\ge r$ use the normal equation at $r$. With one neighbour only, the same factorisation
  gives a one-candidate projection. So $g^{(k)}$ is supported on at most two candidates (with gaps $a$ and $b$ its
  entries are $\rho^a(1-\rho^{2b})/(1-\rho^{2(a+b)})$ and $\rho^b(1-\rho^{2a})/(1-\rho^{2(a+b)})$). Hence
  $|S_0^{\mathcal C}|\le|S_0\cap\mathcal C|+2|S_0\setminus\mathcal C|\le2s$, a fixed bound.
- **Independent blocks of at most $b$ predictors: A10 holds.** $\operatorname{Var}(x_{\mathcal C})^{-1}$ is block diagonal
  and $\operatorname{Cov}(x_{\mathcal C},x_k)$ vanishes outside the block of $k$, so $g^{(k)}$ is supported on the candidates
  in that block, at most $b-1$ of them. Hence $|S_0^{\mathcal C}|\le|S_0\cap\mathcal C|+(b-1)|S_0\setminus\mathcal C|$.
- **Equal correlation $\rho\in(0,1)$, unit variances, one left-out active predictor $k$: A10 fails.**
  $\operatorname{Var}(x_{\mathcal C})=(1-\rho)I+\rho\mathbf 1\mathbf 1^\top$ and $\operatorname{Cov}(x_{\mathcal C},x_k)=\rho\mathbf 1$, and
  $\operatorname{Var}(x_{\mathcal C})^{-1}\mathbf 1=\mathbf 1/\{1+(|\mathcal C|-1)\rho\}$, so
  $\gamma_j=\beta^*_k\rho/\{1+(|\mathcal C|-1)\rho\}$ for **every** candidate. $S_0^{\mathcal C}$ is all of $\mathcal C$ unless a
  coefficient cancels. An instance with no cancellation: the left-out coefficient is the only nonzero one in the full
  model; then $|S_0^{\mathcal C}|=|\mathcal C|$. A10 fails once $|\mathcal C|>s_{\mathcal C}$, although A9′ (Gaussian
  projection), A4 ($L=1$), A5 (floor $1-\rho$) and A6 (bounded full-model signal-to-noise ratio) hold. **No beta-min
  does not rescue this case.** (II-a) asks no effect to be large, but it asks the target to have
  a bounded number of nonzero coefficients; here the target is dense with entries of order $1/|\mathcal C|$, and the
  case is excluded by A10. Corollary 3 says nothing about it.
- **The paper's two simulation designs.** The specification was read in two places, which agree. (F) The harness:
  `Experiments/S1S2/harness/generate.R` (header l.4–22 and `gen_data`, l.50–63) and `Experiments/S1S2/specs/settings.tsv`,
  on branch `exp/P1M` (both last changed at `d97eecba`; they are not on main or on this branch). (A) The paper:
  `Docs/Writing/paper_smcbvs/sections/02_simulations.tex` at `0fd2cb7c` (l.18, l.28). Both suites draw rows from
  $N_p(0,\Sigma)$ with $\Sigma_{jk}=\rho^{|j-k|}$ and independent normal noise: S1 has $\rho=0.6$ (16 settings); S2 has
  $\rho\in\{0,0.35,0.7\}$ (40 settings each). So both designs are of the first type ($\rho=0$ is its trivial case,
  $\gamma=0$). Two limits of this sentence: it checks the design structure only, since the simulations fit all $p$
  predictors and are not themselves instances of the left-out case; and the specification of the $p=10^6$ runs was not
  read.

**Candidate forms of the passed rows.** A4 and A5 for the candidates follow from the full-design A4 and A5; A6 for the
candidates follows from the full-model A1 and A6 with the same $\bar\kappa$; A7′ for the candidates is a separate
hypothesis ([PM] Lemma R-M1(e)).

**For the judge: two wording corrections to the ruled Test text of L-08(b).** The text above is the ledger's,
unchanged. The verifier's round-2 records (`round2/CITE_VERIFY.md`, V-A2, precision 1; `round1/CITE_VERIFY.md`,
"Erratum (round 2)") show that two of its sentences are inaccurate. Neither touches the route (bounded covariates,
(A2)), the status asked for, or any statement of Corollary 3. Both provers raise them. Proposed exact replacements,
for the judge to rule and the manager to write:

1. *Centred covariates.* (A2) bounds the centred covariates $x_j-Ex_j$, so the constant in the derived bound is not
   $C_2^2$ for the raw $x_j$.
   - Ledger sentence: "under (a), bounded covariates (Bühlmann and van de Geer (2015), (A2), arXiv:1503.06426v1 p. 4) give $E(x_j^2\varepsilon^2_{\mathcal C})\le C_2^2\,\sigma^2_{\mathcal C}<\infty$ (derived)."
   - Proposed: "under (a), bounded centred covariates, $\lvert x_j-Ex_j\rvert\le C_2$ almost surely (Bühlmann and van de Geer (2015), (A2), arXiv:1503.06426v1 p. 4), give $E\{(x_j-Ex_j)^2\varepsilon^2_{\mathcal C}\}\le C_2^2\,\sigma^2_{\mathcal C}$ and $E(x_j^2\varepsilon^2_{\mathcal C})\le(C_2+\lvert Ex_j\rvert)^2\sigma^2_{\mathcal C}<\infty$ (derived)."
   - Check: $|x_j|\le C_2+|Ex_j|$ almost surely and $E\varepsilon^2_{\mathcal C}=\sigma^2_{\mathcal C}$. The proof of (I-b) uses the
     centred product $(x_S-Ex_S)\varepsilon_{\mathcal C}$, to which the first bound applies as it stands. (The verifier's
     form $2\{C_2^2+(Ex_j)^2\}\sigma^2_{\mathcal C}$ is also correct and slightly weaker.)
2. *The clause on (A6).* (A6), p. 5, is a **lower** bound on $E|\varepsilon^{(0)}Z_j^0|^2$; its finiteness is stated in
   the remark that follows it.
   - Ledger sentence: "its finiteness is assumed for the adjusted regressor in Bühlmann and van de Geer (2015), (A6), p. 5."
   - Proposed: "its finiteness for the adjusted regressor follows from (A3) and (A7) in Bühlmann and van de Geer (2015) (remark after (A6), p. 5: 'The existence of $\omega_{p;jj}<\infty$ is implied by (A3) and (A7)'); (A6) itself is a lower bound."
   - This is the "same object" sentence of the Test, not its route.

For completeness, the verifier also notes that (A2) excludes Gaussian covariates (their p. 8). This is not a conflict:
(A2) serves L-08(b) in Part I, and the Gaussian design serves L-09 in Part II; no item of the corollary uses both.

## 3. Proof sketch

Notation: for a draw, $\hat a=\bar y-\bar x^\top\beta$,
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
$EW^4\le128L^4(EW^2)^2$ (using $L\ge1$). Paley–Zygmund: $P(W^2>EW^2/2)\ge1/(512L^4)$. Hence
$\min\{1,EW^2/2\}\le512L^4\cdot1.6\,\epsilon^2<1$, so $EW^2\le1639L^4\epsilon^2$, and $E_x\Delta^2=16\sigma^2_{\mathcal C}EW^2$.
*Why A4, and why sparse.* Without a moment comparison, $\Delta(x)$ could be small with high probability and still have
a large variance, which the Hellinger distance does not see. A4 is assumed only on sparse directions; Lemma D⁺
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

**Proof (consumes the conclusion of Thm M(i) only).** By Lemma ID,
$\{\|\beta-\beta^{\mathcal C}\|_2>\epsilon\ \text{or}\ |\sigma^2-\sigma^2_{\mathcal C}|>\epsilon\}\subseteq\{d_H(f,f_0)>\eta(\epsilon)\}$
for every data set and every draw (Lemma ID allows any intercept, so the plug-in intercept is covered). Thm M(i)
gives $\Pi\{d_H>\eta\mid D_n^{\mathcal C}\}\to0$ for every $\eta>0$ on one null set, which is therefore the null set of
(I-a). **A8(a)** is used in Lemma ID. Nothing inside the proof of Thm M is used.

*Cross-check only; it uses the inside of [PM] §6 and is not the proof.* For each of the finitely many
$S\supseteq S_0^{\mathcal C}$, [PM] §6 Steps 2–3 show the same two convergences given $S$, and Thm M(ii) removes the other
models. The two routes agree.

### 3.3 (I-b)

Write $T=S_0^{\mathcal C}$, $u_i=\varepsilon_{\mathcal C,i}$, $k=|\mathcal C|$. Inputs: the conclusion of Thm M(ii); [SC]
(the conditional posterior); [PM] Lemma M0 (population facts); the strong law of large numbers.

0. *Almost-sure facts (strong law, **A8(a)**).* The variables $x_j$, $y$, $x_jx_l$, $y^2$ ($j,l\in\mathcal C$) are
   integrable. On the probability-one event where their sample means converge: $\hat s_j^2\to\operatorname{Var}(x_j)>0$,
   $s_y^2\to\operatorname{Var}(y)$ (which is $\ge\sigma^2_{\mathcal C}>0$), the sample covariance matrix tends to
   $\operatorname{Var}(x_{\mathcal C})$, and so, for every nonempty $S$, $G_S/n\to\operatorname{Corr}(x_S)$ and
   $\lambda_{\min}(G_S)/n\to\lambda_{\min}\{\operatorname{Corr}(x_S)\}\ge\lambda_{\min}\{\operatorname{Corr}(x_{\mathcal C})\}>0$
   (interlacing; nonsingular $\operatorname{Var}(x_{\mathcal C})$). In particular, for all large $n$ every candidate column is
   retained, the response is not constant, and (with $n\ge2k$) the model space is all subsets of $\mathcal C$.
1. *Mixture.* $\Pi\{\|\beta-\beta^{\mathcal C}\|_2>t\mid D\}\le\Pi(S\not\supseteq T\mid D)+\sum_{S\supseteq T}\Pi\{\|\beta_S-\beta^{\mathcal C}_S\|_2>t\mid S,D\}$,
   a finite sum. The first term tends to 0 almost surely: **the conclusion of Thm M(ii)**. If $S=\emptyset$ (possible
   only when $T=\emptyset$) the error is zero.
2. *Conditional posterior and spread.* For nonempty $S$, by [SC] (2)(c), $\theta\mid v,S,D\sim N(\bar\theta,nvH_S^{-1})$
   with $\bar\theta=nH_S^{-1}X_S^\top Y_c$, and $v\mid S,D\sim\mathrm{IG}(a_0+n/2,\ b_0s_y^2+Q^c_S/2)$; the raw coefficients are
   $\beta_S=\hat D_S^{-1}\theta$ ([LS] §0). Hence
   $$E\big[\|\beta_S-\beta^{\mathcal C}_S\|^2\mid S,D\big]=\|\hat D_S^{-1}\bar\theta-\beta^{\mathcal C}_S\|^2+E[v\mid S,D]\;n\operatorname{tr}\big(\hat D_S^{-1}H_S^{-1}\hat D_S^{-1}\big).$$
   $E[v\mid S,D]=(b_0s_y^2+Q^c_S/2)/(a_0+n/2-1)\le2s_y^2$ for $n\ge3$, because $Q^c_S=s_y^2Q_S\le s_y^2(n-1)$
   ([SC] (1)(c), $Q_\emptyset=n-1$). And $H_S\succeq(n+1)\lambda_{\min}(G_S)I$, so
   $n\operatorname{tr}(\hat D_S^{-1}H_S^{-1}\hat D_S^{-1})\le|S|/\{\lambda_{\min}(G_S)\min_j\hat s_j^2\}$. By step 0 the spread
   term is $O(1/n)$ almost surely. (This replaces the citation of [PM] §6 Step 3.)
3. *Centre.* From the definitions of the standardised design, $X_S^\top Y_c=(n-1)\hat D_S^{-1}\hat c_{Sy}$ and
   $G_S=(n-1)\hat D_S^{-1}\hat\Sigma_S\hat D_S^{-1}$, with $\hat\Sigma_S$, $\hat c_{Sy}$ the sample covariances. So
   $\hat D_S^{-1}\bar\theta=\tfrac n{n+1}A_n^{-1}\hat c_{Sy}$ with $A_n=\hat\Sigma_S+\hat D_S^2/\{(n+1)(n-1)\}$. Because
   $S\supseteq T$, $y_i-\bar y=(x_{iS}-\bar x_S)^\top\beta^{\mathcal C}_S+u_i-\bar u$ exactly, so
   $\hat c_{Sy}=\hat\Sigma_S\beta^{\mathcal C}_S+\hat c_{Su}$ and
   $$\hat D_S^{-1}\bar\theta-\beta^{\mathcal C}_S=\frac n{n+1}A_n^{-1}\hat c_{Su}-\frac1{n+1}\beta^{\mathcal C}_S-\frac n{n+1}A_n^{-1}\frac{\hat D_S^2}{(n+1)(n-1)}\beta^{\mathcal C}_S,\qquad \hat c_{Su}=\frac1{n-1}\sum_i(x_{iS}-\bar x_S)u_i .$$
   The last two terms (prior shrinkage) are $O(1/n)$, and $A_n^{-1}\to\operatorname{Var}(x_S)^{-1}$ almost surely (step 0).
   $\sum_i(x_{iS}-\bar x_S)u_i=\sum_i(x_{iS}-Ex_S)u_i-n(\bar x_S-Ex_S)\bar u$. The first sum has mean 0 (normal
   equations, [PM] Lemma M0(b)) and second moment $n\,E\|(x_S-Ex_S)\varepsilon_{\mathcal C}\|^2<\infty$: **this is A8(b)**.
   The second term is $O_P(1)$ (second moments, Chebyshev). So $\hat c_{Su}=O_P(n^{-1/2})$.
4. Hence $n\,E[\|\beta_S-\beta^{\mathcal C}_S\|^2\mid S,D]=O_P(1)$; Markov's inequality given $S$ at $t=M_n/\sqrt n$, and the
   finite sum of step 1.

### 3.4 (II-a)

1. Under A9′ the candidate data satisfy A1 with $(\alpha_{\mathcal C},\beta^{\mathcal C},\sigma_{\mathcal C})$ and truth $f_0$
   ([PM] Lemma R-M1; **A9′**, with **A10** as A2 and $2\le|\mathcal C|\le n^A$ as A3).
2. > **Lemma D⁺ (density and model size; a checked lemma of the proof of Theorem 1, not a conclusion of Corollary 2(i)).**
   > Under the hypotheses of Corollary 2(i), with its constants $c_H$, $M_0$ and threshold $n_0(M)$, and with
   > $C_1:=C'_\star/C_\star^2$ (a function of $(s_{\mathcal C},A,c_\psi,\bar\kappa)$): for every fixed $M\ge M_0$ and all $n\ge n_0(M)$,
   > $$P^*\big[\Pi\{d_H(f,f_0)>\epsilon_n\ \ \text{or}\ \ |S|>|S_0^{\mathcal C}|+C_1M\mid D_n^{\mathcal C}\}>n^{-c_HM}\big]\le n^{-c_HM}.$$
   > *Source.* `Dept/wave2/D/PROOF.md` v1.1 (commit `97b9b890`, sha256 `917441014785cc60`): §3.3 (constants), Lemma
   > D-3.1(a), (b), (c2), (c3), §6 Steps 0–5; with `Dept/wave2/M/PROOF.md` Lemma R-M1(a)–(d) (same commit, sha256
   > `92a063a7dd52b1b4`) for the candidate problem. The display used inside is W3-DIST:DIST-1@1.0.3 (1.1)
   > (`Wave3/W3-DIST/lemmas/DIST12.md` @ `111c31af7990b881`; registry `claims.tsv:484`).

   Candidate **A4, A5, A6** enter here. *Derivation, to be written out in phase 2 from the pinned lines (it does not
   reprove [PD]).* (i) [PM] Lemma R-M1(a)–(d): the candidate data are a literal A1–A3 problem with truth $f_0$ and the
   same posterior, so the whole proof of [PD] applies to it. (ii) [PD] Lemma D-3.1(c2): on
   $(\mathcal G\cap\mathcal E^+_{\rm des})\setminus\mathcal N$, $\Pi(\mathrm{Bad}_t\mid D_n)\le e^{-c_\star t}=n^{-2c_HM}$, where
   $\mathrm{Bad}_t$ ([PD] §6 Step 3) is $\{d_H>\epsilon_n\ \text{or}\ |S|>s_0+C'_\star t/\log n\}$ and $t/\log n=M/C_\star^2$.
   (iii) [PD] Lemma D-3.1(b), (c3) and §6 Steps 4–5: $P^*(\mathcal G^c\cup\mathcal E^{+c}_{\rm des}\cup\mathcal N)\le n^{-c_HM}$.
   (iv) [PD] §2.4: the size clause is dropped only at Step 3, so nothing after it is needed.
3. Fix $n\ge n_1(M)$ and a draw outside the bad set of Lemma D⁺. Then
   $\operatorname{supp}\delta\subseteq U:=S\cup S_0^{\mathcal C}$ with $|U|\le2s_{\mathcal C}+C_1M\le m_M$ (**A10**), and
   $m_M\le(C_qM+1)\log n$, so the inequality of **A4** holds on $U$. Lemma V and Lemma HL with $\epsilon=\epsilon_n$ give
   $|\sigma^2/\sigma^2_{\mathcal C}-1|\le8\epsilon_n$ and $\|\delta\|_{\rm pr}\le C_L\sigma_{\mathcal C}\epsilon_n$. So the bad set of
   (II-a) is contained in the bad set of Lemma D⁺ on every data set with a defined posterior; the probability bound is
   that of Lemma D⁺.
4. "In particular": take $M=M_0$. Standardised form: (1.1) with this $U$.

*Second route (cross-check only; it uses the inside of the proof of Theorem 1).* Lemma X inside DIST-1
(`Wave3/W3-DIST/lemmas/DIST12.md` §D.4) bounds the posterior mass of
$\{\|X_S\theta-\mu\|^2>C_X\sigma^2t\}\cup\{|v/\sigma^2-1|>C_X\sqrt{t/n}\}\cup\{|S|>d_t\}$. By [HL] (H-id),
$n^{-1}\sum_i\Delta(x_i)^2=\bar\varepsilon^2+\|X_S\theta-\mu\|^2/n$, and by [DES] (ii), on the design event,
$n^{-1}\sum_i\Delta(x_i)^2\ge\tfrac12E_x\Delta^2$ for sparse $\delta$. This gives (II-a) without Lemma HL, with $C_L$
replaced by a constant of $(A,c_\psi,\bar\kappa)$.

### 3.5 (II-b)

Write $T=S_0^{\mathcal C}$, $\delta_n=1-\Pi(T\mid D)$.
1. *Mixture step.* $\Pi(\beta\in B\mid D)=\sum_S\Pi(S\mid D)\Pi(\beta\in B\mid S,D)$, so it differs from
   $\Pi(\beta\in B\mid T,D)$ by at most $\delta_n$. Hence
   $\Pi\{\|\delta\|_{\rm st}>M\sigma_{\mathcal C}/\sqrt n\mid D\}\le\delta_n+R_n/M^2$ with
   $R_n:=n\,E[\|\beta-\beta^{\mathcal C}\|_{\rm st}^2\mid S=T,D]/\sigma^2_{\mathcal C}$ (Markov given $S=T$). The selection error
   is a posterior mass, not an addition to the radius, and no coefficient-moment bound on wrong supports is needed.
   $\delta_n=O_P(r_n)$: **the conclusion of Cor M1(ii)(b)** (candidate **A7′(a)**, **A7′(b)** and all hypotheses of
   (II-a), through the input). Only $\delta_n\to0$ in probability is needed for the rate.
2. $R_n=O_P(1)$. Work on the design event $\mathcal E^+_{\rm des}(q_n(1))$ of [DES] for the candidate problem,
   $q_n(1)=\min\{|\mathcal C|,\lceil C_q\log n\rceil\}$ with $C_q$ computed at $s_{\mathcal C}$ (the window of Corollary 2(ii);
   it uses **A4** on single candidates and on sets of at most $q_n(1)$ candidates, from the candidate onset
   $n_{C_q+1}$). Its probability is at least $1-5n^Ae^{-c_2n/L^4}$ (**A3**, **A4**; [DES] (P$^+$)). On it,
   $\tfrac12\le\hat s_j^2/\operatorname{Var}(x_j)\le2$, $\|\mu\|^2\le2(n-1)\bar\kappa\sigma^2_{\mathcal C}$ (**A6**; [DES] (iv)′) and, by
   [DES] (ii) and **A7′(a)** with $J=\emptyset$, $\lambda_{\min}(G_T)\ge n\varphi^2/4$. Take $n\ge4/\varphi^2$, so that
   $\lambda_{\min}(G_T)\ge1$. Let $\theta^\circ=\hat D_T\beta^{\mathcal C}_T$; then $\|\delta\|_{\rm st}^2\le2\|\theta-\theta^\circ\|^2$
   on $S=T$. By [SC] (2)(c), with $Y_c=X_T\theta^\circ+Cu$ (centring matrix $C$; exact, since
   $\operatorname{supp}\beta^{\mathcal C}=T$),
   $$\bar\theta-\theta^\circ=nH_T^{-1}X_T^\top u-H_T^{-1}(G_T+I)\theta^\circ,\qquad E[\|\theta-\theta^\circ\|^2\mid T,D]=\|\bar\theta-\theta^\circ\|^2+E[v\mid T,D]\;n\operatorname{tr}H_T^{-1}.$$
   - Sampling error: given the design, $u$ has mean 0 and covariance $\sigma^2_{\mathcal C}I_n$ (**A9′**), so
     $E\|nH_T^{-1}X_T^\top u\|^2\le\sigma^2_{\mathcal C}\,s_{\mathcal C}/\lambda_{\min}(G_T)\le4s_{\mathcal C}\sigma^2_{\mathcal C}/(n\varphi^2)$.
   - Prior shrinkage: $\|H_T^{-1}(G_T+I)\|\le2/(n+1)$ (for $n\ge4/\varphi^2$; for every $n$ the bound
     $1/(n+1)+4/(n\varphi^2)$ holds) and
     $\|\theta^\circ\|^2\le2\|\beta^{\mathcal C}\|_{\rm st}^2\le2\bar\kappa\sigma^2_{\mathcal C}/\varphi^2$ (**A6** with **A7′(a)**; [BR]
     Lemma BS). The squared bias is of order $\sigma^2_{\mathcal C}/n^2$.
   - Spread: $n\operatorname{tr}H_T^{-1}\le4s_{\mathcal C}/(n\varphi^2)$; $E[v\mid T,D]\le2s_y^2$ because $Q_T\le n-1$
     ([SC] (1)(c)); $E[s_y^2\mid\text{design}]=\|\mu\|^2/(n-1)+\sigma^2_{\mathcal C}\le(2\bar\kappa+1)\sigma^2_{\mathcal C}$ (**A6**).
   Together $E^*[R_n\mathbf 1_{\mathcal E^+_{\rm des}(q_n(1))}]\le C_R$, of order $(1+\bar\kappa)(1+s_{\mathcal C})/\varphi^2$. Only
   the first two moments of the residual and its independence of the design are used in this step; normality is used
   by the input.
3. Prediction norm: (1.1) with $U=T$, $|T|\le s_{\mathcal C}$ (**A10**).

### 3.6 Where each input is used

| Input | Where | What is consumed |
|---|---|---|
| Thm M(i) | (I-a) | the conclusion, with its null set |
| Thm M(ii) | (I-b) step 1 | the conclusion |
| Thm M(iii) | not used | — |
| Cor M1(i) | (II-a) step 2 | not the conclusion: Lemma D⁺, from its proof |
| Cor M1(ii)(a) | not used | — |
| Cor M1(ii)(b) | (II-b) step 1 | the conclusion $1-\Pi(S_0^{\mathcal C}\mid D)=O_P(r_n)$ |
| **Lemma D⁺** (checked lemma, pinned in §3.4) | (II-a) steps 2–3 | the display, with $c_H$, $M_0$, $n_0(M)$, $C_1$ |
| Checked lemmas, Part I | (I-a), (I-b) | [PM] Lemma M0 only ((a) for Lemma ID, (b) for the normal equations); [HL] §4 (affinity identity); [SC] (1)(c), (2)(c) |
| Checked lemmas, Part II | (II-a), (II-b) | [PM] Lemma R-M1; [HL] §4; [SC] (1)(c), (2)(c); [DES] (P$^+$), (i), (ii), (iv)′; [BR] Lemma BS |
| Classical | Part I | strong law of large numbers; Chebyshev's and Markov's inequalities; Paley–Zygmund (Lemma HL, Part II) |

Part I uses no step from inside the proof of Thm M.

## 4. Open points

- **O-1. Lemma D⁺: ruled (option (a)).** A named, pinned checked lemma (§3.4). Conditions set by the judge and not in
  the provers' hands: the manager tracks the dependence in `Dept/cor3/STATE.md`; the Theorem 1 brief asks for the size
  clause in the statements of Theorem 1 and Corollary 2(i), after which Lemma D⁺ becomes a signed conclusion;
  Corollary 3 does not wait. If the owner declines, (II-a) is withdrawn and the headline is (II-b). The reader form
  `Wave3/W3-DIST/STATEMENT.md` Theorem A(ii) is under the old A6 and is not used.
- **O-2. L-08(b).** The (A2) record is in. Two wording corrections to the ruled Test text are put to the judge with
  replacement text (§2.3, "For the judge"); the ledger text is not changed here. If the
  judge does not pass the row, (I-b) is held out and Part I is (I-a), which does not use A8(b); no other item uses it.
- **O-3. Form.** Recommendation unchanged: headline (II-a); Part I as stated; (II-b) as a second item or a remark.
- **O-4. Norm alternative not taken.** Assuming a fixed floor on sets of $m_M$ candidates would give (II-a) in
  $\|\cdot\|_{\rm st}$. It would be a NEW row. The statement carries $\phi_n(M)$ instead.
- **O-5. Sharpness note** (§1.5, note 3): written in phase 2 or dropped.
- **O-6. Constants.** $C_L=162L^2$, $1/(29L^2)$, the factor 8, $n\ge4/\varphi^2$ and $C_R$ come from the sketch and are
  re-derived in phase 2. They are not sharp.
- **O-7. Expectation form of (II-b).** Not proposed, because [LS] Cor M1 does not carry the expectation bound.
- **O-8 (new, small). The $p=10^6$ design.** The correlation type was confirmed for S1 and S2 only (§2.3). If the paper
  sentence on A10 is to cover the $p=10^6$ runs, their specification must be read.

## 5. Literature

Statuses are the verifier's (`round1/CITE_VERIFY.md` items 1–11, with its round-2 erratum on item 4(b);
`round2/CITE_VERIFY.md` V-A2, V-A5b). The provers verified nothing themselves.

| # | Reference | DOI | Used for | Verifier status |
|---|---|---|---|---|
| 1 | H. White (1980). Using least squares to approximate unknown regression functions. *International Economic Review* 21(1), 149–170 | 10.2307/2526245 | Named in the L-08(b) Test as the expected place; the row does not depend on it | UNREACHABLE (owner may fetch; nothing waits) |
| 2 | H. White (1980). A heteroskedasticity-consistent covariance matrix estimator and a direct test for heteroskedasticity. *Econometrica* 48(4), 817–838 | 10.2307/1912934 | — | unreachable, not used as a test |
| 3 | A. Buja, L. Brown, R. Berk, E. George, E. Pitkin, M. Traskin, K. Zhang, L. Zhao (2019). Models as approximations I. *Statistical Science* 34(4), 523–544; arXiv:1404.1578v4 | 10.1214/18-STS693 | L-08(a): same form (§3.1–§3.2, (4), p. 6). L-08(b): same object (Proposition 7, (16)–(18), p. 15) | VERIFIED for L-08(a); for L-08(b) the object only (moment condition implicit) |
| 4 | P. Bühlmann and S. van de Geer (2015). High-dimensional inference in misspecified linear models. *Electron. J. Stat.* 9(1), 1449–1473; arXiv:1503.06426v1 | 10.1214/15-EJS1041 | **L-08(a):** same form (§3, (5)–(6), p. 3). **L-08(b):** the stronger condition (A2), p. 4. **L-10:** same object, (A5)(b), p. 5. **L-09: known limits only** (p. 3 quote on the projection error); Proposition 3 is not support for L-09 | VERIFIED (round 1 item 4; round 2 V-A2, V-A5b; (A6) reading corrected in round 2) |
| 5 | H. White (1982). Maximum likelihood estimation of misspecified models. *Econometrica* 50(1), 1–25 (one record gives 1–26) | 10.2307/1912526 | — | unreachable, not used as a test |
| 6 | Q. Song and F. Liang (2015). A split-and-merge Bayesian variable selection approach for ultrahigh dimensional regression. *JRSS B* 77(5), 947–972 | 10.1111/rssb.12095 | L-08(a): same type, not nested (Condition 4, Theorem 4, Corollary 2, p. 957). L-09: supporting, same model at the full predictor set (model (1), density (2), pp. 947, 950) | VERIFIED |
| 7 | M. J. Wainwright (2009). Sharp thresholds for high-dimensional and noisy sparsity recovery using $\ell_1$-constrained quadratic programming (Lasso). *IEEE Trans. Inform. Theory* 55(5), 2183–2202; arXiv:math/0605740v1 | 10.1109/TIT.2009.2016018 | L-09, Route L: the jointly Gaussian random design (§3, §3.1, p. 8); "every candidate subset satisfies A9′" is derived | VERIFIED (model only) |
| 8 | C.-H. Zhang and J. Huang (2008). The sparsity and bias of the Lasso selection in high-dimensional linear regression. *Ann. Statist.* 36(4), 1567–1594; arXiv:0808.0967v1 | 10.1214/07-AOS520 | — | not used (named in the L-09 Test as "not support") |
| 9 | H. Cramér (1936). Über eine Eigenschaft der normalen Verteilungsfunktion. *Math. Z.* 41, 405–414 | 10.1007/BF01180430 | L-09: the equivalence sentence (Satz 1, p. 406); not a test of the row | VERIFIED |
| 10 | P. Grünwald and T. van Ommen (2017). Inconsistency of Bayesian inference for misspecified linear models, and a proposal for repairing it. *Bayesian Anal.* 12(4), 1069–1103; arXiv:1412.3730v3 | 10.1214/17-BA1085 | L-09: related work, analogy only | VERIFIED as related work |
| 11 | B. J. K. Kleijn and A. W. van der Vaart (2012). The Bernstein–von Mises theorem under misspecification. *Electron. J. Stat.* 6, 354–381 | 10.1214/12-EJS675 | §1.5 note 5 only (Theorem 2.1, p. 358; Example 2.1, p. 362); not a row test | VERIFIED |

**Unreachable sources:** items 1, 2 and 5 (JSTOR). No row and no statement depends on them.
