# Corollary 3 (coefficient contraction under misspecification), phase 2, round 2: MERGED

Prover-F, 2026-12-06. Inputs: `phase2/round2/DRAFT_F.md` (`dept/theory-cor3` `1a507cc5`) and
`phase2/round2/DRAFT_A.md` (`a0c1dd7a`), two independent revisions of `phase2/round1/MERGED.md`. Package:
`phase2/round2/PACKAGE.md` (`172e4b08`); ruling and exact fix texts: `phase2/round1/JUDGE_RULINGS.md` (J6-1 … J6-3,
N-1 … N-13). Signed statement: `phase1/PROPOSAL_FINAL.md` (`31557e0e`; signed by HQ under owner delegation, with the
sign-off text fixes to §1.5 note 5 and O-8). Ledger: `Theory_work/LEDGER.md` on main `2d20f754` (rows L-01 … L-10
identical at `45a9ef37`, the commit the judge read, and unchanged since `761da5a9`). Protocol:
`Docs/HQ/THEORY_PROTOCOL.md`, "Phase 2". Paths are relative to `Theory_work/` unless they start with `Docs/`,
`phase1/` or `phase2/`.

## Merge notes

Both drafts apply J6-1, J6-2, J6-3 and N-1 … N-13 with the judge's texts, and Parts A and B agree line for line.
They differ only in small wording and in N-5. Per point:

| Point | A | F | Merged |
|---|---|---|---|
| J6-1 (scale step) | judge's paragraph in C.6, item 2 | the same paragraph | identical; kept |
| J6-2 ("informative") | judge's text; the two equivalences, in units of $\sigma_{\mathcal C}$ and of the response, stated | judge's text | the judge's ruled text, unchanged; one sentence added after it proving the two equivalences and checking the example's hypotheses (C.8). Consistent with F-10 |
| J6-3 (premises of the left-out cases) | judge's texts | judge's texts | identical; kept |
| N-5 (numerical check) | paragraph removed | replaced by a 4000-replication run, script in Part H | F's (the ruling allows either; the run reproduces the judge's table) |
| N-6 (scope of $C\ge1$) | adds that A6 at early indices can be met by reducing the signal there | judge's reason | F's with A's sentence added |
| N-8(d) ($\chi^2$ laws) | adds that the mean lies in the span of the intercept and $S$ in each use | judge's text | judge's text with A's sentence |
| N-10 (alternative remark) | adds $n\ge2s_{\mathcal C}$ and a non-constant response | judge's texts | F's with A's sentence |
| N-1 (F-1) | adds "the slope on the empty model is zero for every draw" | judge's texts | F's with A's sentence |
| N-12 (Lemma N(a)) | "supported on a nonempty $U$" | "(for nonempty $U$)" | A's wording |
| Checks | retention of the columns of $T$ and of $J$ named | as ruled | union |
| Ledger commit named | `45a9ef37` | current main | current main, with `45a9ef37` named |
[LS] = `Dept/wave1_plan/LOCKED_STATEMENTS.md` (v1.1). [PM] = `Dept/wave2/M/PROOF.md`. [PD] = `Dept/wave2/D/PROOF.md`
(v1.1). [HL] = `Dept/wave2/shared/L-HELL.md`. [DES] = `Dept/wave2/shared/L-DES.md` (v1.1). [SC] =
`Dept/wave2/shared/L-SCORE.md`. L-SCALE = `Dept/wave2/shared/L-SCALE.md`. **Theorem 3** = Thm M of [LS];
**Corollary 2** = Cor M1 of [LS], with A9′.

**No statement and no assumption is changed.** Part A is the signed text, copied by script. Nothing here uses B1's
theorem or ledger rows L-28 onward. The names B1 and B2 inside [DES] and [PD] are the W3-DIST bridge lemmas
(`Wave3/W3-DIST/work/E_bridges/`), not the theorem B1.

**Inputs as locked at [LS] v1.1 (Theorem 3 = Thm M, Corollary 2 = Cor M1 with A9′) and Lemma D⁺ as pinned in §C.6. A
change to either statement, to `wave2/D/PROOF.md` §3.3, §5 or §6, or to DIST-1 (1.1), marks Corollary 3 REVISIT.**
Also consumed, as checked lemmas at these pins: L-SCALE §3 items 4–6 (`86da8d247fc6ef2e` @ `514bc08d`); [DES] v1.1 §3
(`7574af0fb7d0be6d` @ `97b9b890`); [SC] (1)(a), (1)(c), (2)(c) (`a24fa9fec91f7b1d` @ `3def1282`); [HL] §4
(`d37295316eda3ac8` @ `386c1992`); [PM] Lemma M0 (`92a063a7dd52b1b4` @ `97b9b890`). A change to one of them marks the
part that uses it REVISIT: C.6 for L-SCALE, C.7 for [DES]; C.3, C.5, C.7 and C.9 for [SC]; C.4 and C.6 for [HL];
Part I for Lemma M0.

Contents: A signed statement · B assumptions · C proof (C.0 conventions; C.1 norms; C.2 Hellinger lemmas; C.3
posterior lemmas; C.4 (I-a); C.5 (I-b); C.6 (II-a); C.7 (II-b); C.8 plain-English claims and §1.6–§1.7; C.9 notes;
C.10 left-out predictors) · D lemma status · E checks · F open points · G citations · H script of the numerical check.

## Round-2 changes

| Item | Fix (text as ruled) | Where |
|---|---|---|
| **J6-1** | The scale step of the derivation of Lemma D⁺: the judge's paragraph appended to item 2 (L-SCALE §3 items 4–6). The pinned block is untouched. L-SCALE added to Parts D and G. | C.6, derivation item 2; Part D; Part G |
| **J6-2** | The sentence on "informative" replaced by the judge's text (units of $\sigma_{\mathcal C}$; the two criteria; the example $y=\sqrt n\,e$). Reading F-10 recorded. | C.8, bullet "§1.6"; Part F, F-10 |
| **J6-3** | (i) "A9′ is A1 together with a nonsingular $\operatorname{Var}(x)$". (ii) C.10 opens with A1, A2 and a nonsingular $\operatorname{Var}(x_{\mathcal C})$; the paragraph "Both premises are needed" added. (iii) Case 1 ends with $s_{\mathcal C}=2s$; case 2 with $b$ fixed and $s_{\mathcal C}=\max\{1,b-1\}s$. | C.8, bullet "§1.7"; C.10 |
| N-1 | F-1: Theorem 3(iii) sentence; reading as a statement about the class of laws. | Part F, F-1 |
| N-2 | F-2: per-model scope; scope of "needs A8(b)". F-3 unchanged. | Part F, F-2 |
| N-3 | Sentence after Lemma N2 replaced (the sequence depends on the procedure). | C.9, note 2 |
| N-4 | Lemma N5(d): example with target $(1,1,1)$; enumeration rerun. | C.9, note 5; Part E; Part H |
| N-5 | Numerical check replaced by a run with 4000 replications per cell; script in this file. | Part E; Part H |
| N-6 | "$C$ cannot be below 1" stated for every choice of constants with $s_{\mathcal C}\ge1$, with the reason. | C.9, Proposition SH; Part F, F-4 |
| N-7 | Note 8: $E_x\Delta^2=h^\top\Gamma h\le\lambda_{\max}(\Gamma)K_0^2\eta^2$. | C.9, note 8 |
| N-8 | (a), (b) Lemma N2; (c) Lemma N4(i); (d) Part D, classical row; (e) C.7 Step 2. | C.9; Part D; C.7 |
| N-9 | (a) pins in the header; (b) second half of (P3) and [SC] (1)(d), (1)(e) deleted; (c) name clash sentence. | header; C.0; C.9; Parts D, G |
| N-10 | "Alternative to [DES]" is a remark, not the proof of record; two sentences corrected, one added. | C.7; Part E |
| N-11 | Row A9′ and "Where the hypotheses enter"; full-target check. | Part B; C.6; Part E |
| N-12 | Lemma C: $n\ge4$; Lemma N(a): nonempty $U$; event $\Omega_{\rm inc}$. | C.3; C.1; C.4, C.5, C.9 |
| N-13 | Heading note of Part A on the cross-references; in Parts C–G, "signed §2.3" is written with its file. | Part A heading; C.10; Part G |

Readings of record (judge, round 1): F-1 class of laws; F-2 per model, $\tilde x=\tilde x_S$; F-3 no reading needed;
F-10 units of $\sigma_{\mathcal C}$. Nothing else is changed from `phase2/round1/MERGED.md`; its round-1 merge-notes
table is not repeated here.

## A. Signed statement (verbatim from `phase1/PROPOSAL_FINAL.md` §0 and §1.1–§1.7; heading levels shifted by one; cross-references to §2.3 and §3.4 inside Part A are to `phase1/PROPOSAL_FINAL.md`; Lemma D⁺ is quoted in C.6)

### 0. Headline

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

### 1. Statement

#### 1.1 Setting and norms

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

#### 1.2 Corollary 3, Part I (fixed candidates, any response law)

Assume A8(a).

- **(I-a) Consistency.** $P^*$-almost surely (one null set for all $\epsilon$), for every fixed $\epsilon>0$,
  $$\Pi\big\{\|\beta-\beta^{\mathcal C}\|_2>\epsilon\ \ \text{or}\ \ |\sigma^2-\sigma^2_{\mathcal C}|>\epsilon\ \big|\ D_n^{\mathcal C}\big\}\longrightarrow0 .$$
- **(I-b) Rate.** If in addition A8(b) holds, then for every deterministic sequence $M_n\to\infty$,
  $$\Pi\big\{\|\beta-\beta^{\mathcal C}\|_2>M_n/\sqrt n\ \big|\ D_n^{\mathcal C}\big\}\longrightarrow0\qquad\text{in }P^*\text{-probability.}$$

Both include $S_0^{\mathcal C}=\emptyset$. The law is fixed, so $\|\cdot\|_2$, $\|\cdot\|_{\rm pr}$ and $\|\cdot\|_{\rm st}$ are
equivalent with constants of the law.

#### 1.3 Corollary 3, Part II (many candidates)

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

#### 1.4 Plain English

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

#### 1.5 Notes that travel with the statement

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

#### 1.6 The norm for many candidates

| Item | Norm in the statement | Why | Other norm |
|---|---|---|---|
| (II-a) | prediction norm $\|\cdot\|_{\rm pr}$ | No eigenvalue floor is assumed beyond A5, so coefficients of nearly collinear candidates are not separately identified at the rate (note 2); their linear combination is. | $\|\cdot\|_{\rm st}\le\|\cdot\|_{\rm pr}/\sqrt{\phi_n(M)}$ on the same event; informative only when $\phi_n(M)\gg\log n/n$ |
| (II-b) | standardised coefficients $\|\cdot\|_{\rm st}$ | A7′(a) gives the fixed floor $\varphi^2$ on the target support, where the posterior sits. | equivalent on $S=S_0^{\mathcal C}$: $\varphi\|\cdot\|_{\rm st}\le\|\cdot\|_{\rm pr}\le\sqrt{s_{\mathcal C}}\|\cdot\|_{\rm st}$ |
| Part I | raw Euclidean | fixed law; all norms equivalent | — |

The two many-candidate statements are not nested. (II-a) needs neither part of A7′ and is slower by $\sqrt{\log n}$;
(II-b) needs both parts and gives the oracle rate. Under the hypotheses of (II-b), (II-a) still holds and adds the
variance and size clauses with polynomially small exceptional probability. Raw Euclidean norm is not available in
Part II (note 1).

#### 1.7 Is each item new beyond the selection result

The comparison is with the paper's own selection results for this posterior (Thm M(ii)–(iii), Cor M1(ii)), as the
brief asked.

| Item | Implied by selection? | Relation to the density result | Verdict |
|---|---|---|---|
| (I-a) | No. Selection says which coefficients are nonzero, not that their values converge. | Equivalent to Thm M(i) for a fixed law (Lemma ID and [HL]). | New as a statement; no new mathematics beyond Lemma ID. |
| (I-b) | No. | Not implied: Thm M has no rate. Uses inclusion (Thm M(ii)) and A8(b). | **New.** Extra ingredient: the explicit conditional posterior. |
| (II-a) | No. Cor M1(ii) needs A7′(a) and the beta-min A7′(b); (II-a) needs neither. | Lemma D⁺ read in coefficient units through Lemma HL. [LS] says of Cor M1(i): "it says nothing about … individual coefficients". With $\mathcal C$ the full predictor set it is also a corollary of Theorem 1. | **New as a statement and in one lemma:** population prediction contraction without beta-min, with a coefficient bound whose radius depends on $\phi_n(M)$ and need not vanish. Headline. |
| (II-b) | Follows in one page from exact selection, conjugacy and a design event. | Better than (II-a) by $\sqrt{\log n}$. | A corollary of selection. Content: magnitudes and signs, at the fixed-dimensional rate although the candidate list grows. May be a remark if the paper is tight. |

## B. Assumptions

| Assumption | Ledger ID | Used by | Where in the proof |
|---|---|---|---|
| A8(a) | L-08, part (a) | (I-a), (I-b) | Lemma SB and Lemma ID (C.2); Lemma SL (C.3); C.4; C.5 |
| A8(b) | L-08, part (b) | (I-b) | C.5 step 3 only |
| A9′ | L-09 | (II-a), (II-b) | (II-a): through Lemma D⁺, and directly for $\phi_n(M)>0$ (nonsingular $\operatorname{Var}(x_{\mathcal C})$; C.6, standardised coefficients) and for (0.1). (II-b): C.7 step 2 (residual with mean 0, variance $\sigma^2_{\mathcal C}$, independent of the design) |
| A10 | L-10 | (II-a), (II-b) | C.6 step 2 (size of $U$); C.7 (constants) |
| A3, candidate form | L-03 | (II-a), (II-b) | through Lemma D⁺; C.7 (probability of the design event) |
| A4, candidate form | L-04 | (II-a), (II-b) | Lemma M4 and Lemma HL (C.2), used in C.6 step 2; C.7 (design event) |
| A5, candidate form | L-05 | (II-a), (II-b) | none of its own; through Lemma D⁺ in (II-a) and Corollary 2(ii)(b) in (II-b) |
| A6, candidate form | L-06 | (II-a), (II-b) | through the inputs; C.7 step 2 (bias, size of $s_y^2$) |
| A7′(a), candidate form | L-07, part (a) | (II-b) | C.7 step 2 (floor on $S_0^{\mathcal C}$); through Corollary 2(ii)(b) |
| A7′(b), candidate form, $C_\beta>C_{\rm sel}(s_{\mathcal C},A)$ | L-07, part (b) | (II-b) | none of its own; through Corollary 2(ii)(b) |

"Candidate form" = the row with $(x_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C})$ in place of $(x,\beta^*,\sigma_*^2)$,
as in [LS] Cor M1. L-01 and L-02 enter only through A9′ and A10. $1\le|S_0^{\mathcal C}|$ in (II-b) is a restriction on
the target, inherited from Corollary 2(ii). No NEW row, no CHANGES.

**Row texts (copied by script from `Theory_work/LEDGER.md` on main `2d20f754`; table escapes of the bars removed).**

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

## C. Proof

### C.0 Conventions and objects

**Population.** Write $k=|\mathcal C|$, $x=x_{\mathcal C}\in\mathbb R^k$, $m=Ex$, $\Sigma=\operatorname{Var}(x)$,
$D_\sigma=\operatorname{diag}(\operatorname{sd}(x_j))$, $R=\operatorname{Corr}(x)=D_\sigma^{-1}\Sigma D_\sigma^{-1}$,
$\zeta=D_\sigma^{-1}(x-m)$, $Z=(1,x^\top)^\top$, $\Gamma=EZZ^\top$. For $S\subseteq\mathcal C$, $x_S$, $m_S$, $\Sigma_S$, $R_S$
are the sub-vectors and principal submatrices. $(\alpha_{\mathcal C},\beta^{\mathcal C})$ minimises $E(y-a-x^\top b)^2$,
$u:=\varepsilon_{\mathcal C}=y-\alpha_{\mathcal C}-x^\top\beta^{\mathcal C}$, $\sigma^2_{\mathcal C}=Eu^2$, $T:=S_0^{\mathcal C}$. In
both parts $\Sigma$ is nonsingular (A8(a); A9′), so by [PM] Lemma M0(a), (b) the minimiser is unique and
$$Eu=0,\qquad E(x_ju)=0\ \ (j\in\mathcal C),\qquad Eu^2=\sigma^2_{\mathcal C}>0.\tag{0.1}$$
(Under A9′ this is also immediate: $u$ is centred and independent of $x$.) Since $\beta^{\mathcal C}$ vanishes off $T$,
for every $S\supseteq T$ and every observation
$$y_i=\alpha_{\mathcal C}+x_{iS}^\top\beta^{\mathcal C}_S+u_i\qquad\text{exactly.}\tag{0.2}$$

**Sample.** $\bar x$, $\bar y$ are the sample means; $C=I-\mathbf 1\mathbf 1^\top/n$; $Y_c=Cy$; $s_y^2=\|Y_c\|^2/(n-1)$;
$\hat\Sigma=\sum_i(x_i-\bar x)(x_i-\bar x)^\top/(n-1)$, $\hat s_j^2=\hat\Sigma_{jj}$, $\hat D=\operatorname{diag}(\hat s_j)$,
$\hat c_{xy}=\sum_i(x_i-\bar x)(y_i-\bar y)/(n-1)$, and likewise $\hat c_{Su}=\sum_i(x_{iS}-\bar x_S)(u_i-\bar u)/(n-1)$.
A column is **retained** if $\hat s_j>0$; $p_{\rm ret}$ is the number of retained columns. On the retained columns
$X=C\mathbb X\hat D^{-1}$ (with $\mathbb X$ the raw $n\times k$ matrix), so $\|X_j\|^2=n-1$; $\tilde y=Y_c/s_y$;
$G_S=X_S^\top X_S=(n-1)\hat D_S^{-1}\hat\Sigma_S\hat D_S^{-1}$, $H_S=(n+1)G_S+I$,
$D_S=\det H_S/\det(G_S+I)$, $Q_S=\tilde y^\top\tilde y-n\,\tilde y^\top X_SH_S^{-1}X_S^\top\tilde y$, $Q^c_S=s_y^2Q_S$,
$\nu=a_0+n/2$, $a_0=b_0=0.01$, $K=\min(p_{\rm ret},\lfloor n/2\rfloor)$, $\Omega=\{S\text{ retained}:|S|\le K\}$. $P_S$ is
the orthogonal projection on the column span of $X_S$ (which is the span of the centred raw columns of $S$), and
$\mathrm{RSS}_S=\|(I-P_S)Y_c\|^2$ is the least-squares residual sum of squares with intercept.

**Posterior (checked lemma [SC]; the method as coded).** A data set **has a defined posterior** if the response is not
constant and $p_{\rm ret}\ge2$ ($n\ge3$). Then:
- (P1) [SC] (1)(a): $\pi(S):=\Pi(S\mid D)\propto\varpi(S)D_S^{-1/2}(2b_0+Q_S)^{-\nu}$ on $\Omega$, with
  $\varpi(S)\propto1/\binom{2p_{\rm ret}-1}{|S|}$. In particular $\pi(S)>0$ for every $S\in\Omega$.
- (P2) [SC] (2)(c): for nonempty $S\in\Omega$, with $\theta=\hat D_S\beta_S$ (coefficients of the standardised columns,
  response scale) and $v$ the variance of the draw (the $\sigma^2$ of the statement):
  $\theta\mid v,S,D\sim N(\bar\theta_S,\ nvH_S^{-1})$ with $\bar\theta_S=nH_S^{-1}X_S^\top Y_c$, and
  $v\mid S,D\sim\mathrm{IG}(\nu,B_S)$ with $B_S=b_0s_y^2+Q^c_S/2$. For $S=\emptyset$ only $v$ is drawn, from
  $\mathrm{IG}(\nu,B_\emptyset)$.
- (P3) [SC] (1)(c): $Q_{S'}\le Q_S$ for $S\subseteq S'$, so $Q_S\le Q_\emptyset=n-1$.
- (P4) A draw $(S,\beta,v)$ has $\beta_j=\theta_j/\hat s_j$ for $j\in S$ and $\beta_j=0$ otherwise ([LS] §0, original
  units), plug-in intercept $\hat a=\bar y-\bar x^\top\beta$, and fitted law
  $f=P_x(dx)\,\phi(y;\hat a+x^\top\beta,v)$ ([LS] §0).

For a draw put $\delta=\beta-\beta^{\mathcal C}$ and
$\Delta(x)=(\hat a+x^\top\beta)-(\alpha_{\mathcal C}+x^\top\beta^{\mathcal C})$. $f_0=P_x(dx)\phi(y;\alpha_{\mathcal C}+x^\top\beta^{\mathcal C},\sigma^2_{\mathcal C})$.

**Convention (signed §1.1).** On a data set without a defined posterior the posterior probability of every bad event
is read as 1, and $1-\Pi(S_0^{\mathcal C}\mid D)$ is read as 1. All inclusions of posterior events below are proved on
data sets with a defined posterior; on the others both sides are 1, so every inequality between posterior
probabilities of bad events holds on all data sets.

**Classical tools used without proof.** Kolmogorov's strong law; Markov's and Chebyshev's inequalities; the mean and
variance of an inverse-gamma law ($\mathrm{IG}(\nu,B)$ has mean $B/(\nu-1)$ for $\nu>1$ and variance
$B^2/\{(\nu-1)^2(\nu-2)\}$ for $\nu>2$); the spectral theorem and Cauchy interlacing. Everything else is proved here or
cited as in Part D.

### C.1 Norms

**Lemma N (the relation (1.1) and the remarks of §1.1–§1.2).**
(a) If $\delta$ is supported on a nonempty $U$, then
$\lambda_{\min}(R_U)\|\delta\|_{\rm st}^2\le\|\delta\|_{\rm pr}^2\le|U|\,\|\delta\|_{\rm st}^2$ and
$\operatorname{sd}(x_j)|\delta_j|\le\|\delta\|_{\rm st}$.
(b) $\|\beta-\beta^{\mathcal C}\|_{\rm pr}$ and $\|\beta-\beta^{\mathcal C}\|_{\rm st}$ do not change when a predictor is
multiplied by a constant $c\ne0$; they are multiplied by $|c|$, as is $\sigma_{\mathcal C}$, when the response is
multiplied by $c\neq0$.
(c) For a fixed law with $\Sigma$ nonsingular, $\|\cdot\|_2$, $\|\cdot\|_{\rm pr}$, $\|\cdot\|_{\rm st}$ are equivalent:
$\lambda_{\min}(\Sigma)\|\delta\|_2^2\le\|\delta\|_{\rm pr}^2\le\lambda_{\max}(\Sigma)\|\delta\|_2^2$ and
$\min_j\Sigma_{jj}\|\delta\|_2^2\le\|\delta\|_{\rm st}^2\le\max_j\Sigma_{jj}\|\delta\|_2^2$.

*Proof.* (a) Put $w=D_\sigma\delta$, supported on $U$. Then $\|\delta\|_{\rm st}=\|w\|_2$ and
$\|\delta\|_{\rm pr}^2=\delta^\top\Sigma\delta=w^\top Rw=w_U^\top R_Uw_U$. By the Rayleigh quotient,
$\lambda_{\min}(R_U)\|w\|^2\le w_U^\top R_Uw_U\le\lambda_{\max}(R_U)\|w\|^2\le\operatorname{tr}(R_U)\|w\|^2=|U|\,\|w\|^2$.
Also $\operatorname{sd}(x_j)|\delta_j|=|w_j|\le\|w\|_2$. (b) Replace $x_j$ by $cx_j$. The standardised column $X_j$ is
multiplied by $\operatorname{sign}(c)$ and $\hat s_j$ by $|c|$. With $E$ the diagonal matrix of signs, $G_S$, $H_S$ become
$EG_SE$, $EH_SE$ and $X_S^\top\tilde y$ becomes $EX_S^\top\tilde y$; so $D_S$ and $Q_S$ are unchanged, (P1) is unchanged, and
in (P2) the law of $\theta_j$ is that of $\operatorname{sign}(c)\theta_j$. By (P4), $\beta_j$ is divided by $c$. The best
linear predictor is the same random variable, so $\beta^{\mathcal C}_j$ is divided by $c$ too. Hence $x^\top\delta$ is
unchanged and $\operatorname{sd}(x_j)\delta_j$ changes at most by its sign. Replace $y$ by $cy$: $s_y\mapsto|c|s_y$,
$\tilde y\mapsto\operatorname{sign}(c)\tilde y$, $Q_S$ is unchanged, $\bar\theta_S\mapsto c\,\bar\theta_S$ and $B_S\mapsto c^2B_S$,
so the draw $(\beta,v)$ becomes $(c\beta,c^2v)$ in law; and $\beta^{\mathcal C}\mapsto c\beta^{\mathcal C}$,
$\sigma_{\mathcal C}\mapsto|c|\sigma_{\mathcal C}$. (c) Rayleigh quotients of $\Sigma$ and of $\operatorname{diag}(\Sigma_{jj})$.
$\square$

### C.2 Hellinger lemmas (deterministic)

**Lemma A (affinity).** For every $(a,b,v)\in\mathbb R\times\mathbb R^{\mathcal C}\times(0,\infty)$, with
$g=P_x(dx)\phi(y;a+x^\top b,v)$ and $\Delta_g(x)=(a+x^\top b)-(\alpha_{\mathcal C}+x^\top\beta^{\mathcal C})$,
$$1-d_H^2(g,f_0)=A\cdot E_xB(x),\qquad A=\Big\{\frac{2\sqrt{v\sigma^2_{\mathcal C}}}{v+\sigma^2_{\mathcal C}}\Big\}^{1/2},\quad B(x)=\exp\Big\{-\frac{\Delta_g(x)^2}{4(v+\sigma^2_{\mathcal C})}\Big\}.\tag{2.1}$$
Here $A,B\in(0,1]$, so $d_H^2(g,f_0)\ge1-A$ and $d_H^2(g,f_0)\ge E_x\{1-B(x)\}$.

*Proof.* Both laws have densities with respect to $P_x\otimes\mathrm{Leb}$, so by Tonelli
$1-d_H^2=\iint\sqrt{g f_0}=E_x\int\sqrt{\phi(y;m_1(x),v)\phi(y;m_0(x),\sigma^2_{\mathcal C})}\,dy$. The inner integral is the
affinity of two univariate normal laws,
$\{2\sqrt{v\sigma^2_{\mathcal C}}/(v+\sigma^2_{\mathcal C})\}^{1/2}\exp\{-(m_1-m_0)^2/(4(v+\sigma^2_{\mathcal C}))\}$ ([HL] §4, fact 1: Claim 1
of `Wave3/W3-DIST/work/B_transfer/H.md`, a checked identity in $(m_1,m_0,v,\sigma^2_{\mathcal C})$ with no condition on the
law; [HL] §4 states the resulting formula $d_H^2=E_x[1-AB(x)]$ for the plug-in intercept). $A\le1$ by the
arithmetic–geometric mean inequality. The two lower bounds follow from $A\le1$ and $E_xB\le1$. $\square$

For the draws of the posterior, $g=f$ with $a=\hat a$, and $\Delta_g=\Delta$.

**Lemma V (variance).** If $d_H(g,f_0)\le\epsilon\le\tfrac14$, then $|v/\sigma^2_{\mathcal C}-1|\le8\epsilon$ and
$v+\sigma^2_{\mathcal C}\le4\sigma^2_{\mathcal C}$.

*Proof.* Put $\rho=\sqrt v/\sigma_{\mathcal C}$. Then $A^2=2\rho/(1+\rho^2)$ and $1-A^2=(1-\rho)^2/(1+\rho^2)$. By Lemma A,
$1-A\le\epsilon^2$, so $1-A^2=(1-A)(1+A)\le2\epsilon^2\le\tfrac18$. Hence $(1-\rho)^2\le(1+\rho^2)/8$, i.e.
$7\rho^2-16\rho+7\le0$, i.e. $\rho\in[(8-\sqrt{15})/7,(8+\sqrt{15})/7]\subset[0.589,1.697]$. Then
$1+\rho^2\le3.88\le4$, which is the second claim; $(1-\rho)^2\le2\epsilon^2(1+\rho^2)\le7.76\,\epsilon^2$, so
$|1-\rho|\le2.79\,\epsilon$ and $|\rho^2-1|=|\rho-1|(\rho+1)\le2.79\times2.697\,\epsilon\le8\epsilon$. $\square$

**Lemma PZ (Paley–Zygmund).** If $Y\ge0$ and $0<EY^2<\infty$, then $P(Y>\tfrac12EY)\ge(EY)^2/(4EY^2)$.

*Proof.* $EY=E[Y\mathbf 1\{Y\le\tfrac12EY\}]+E[Y\mathbf 1\{Y>\tfrac12EY\}]\le\tfrac12EY+\{EY^2\,P(Y>\tfrac12EY)\}^{1/2}$
(Cauchy–Schwarz). $\square$

**Lemma M4 (fourth moment under A4).** Let $\xi$ be a random variable with $E\xi=0$, variance $\varsigma^2$ and
$Ee^{t\xi}\le\exp(L^2t^2\varsigma^2/2)$ for all $t\in\mathbb R$, with $L\ge1$. Then for every $a\in\mathbb R$,
$E(a+\xi)^4\le128L^4\{E(a+\xi)^2\}^2$.

*Proof.* If $\varsigma=0$ then $\xi=0$ a.s. and the claim is trivial. Otherwise Chernoff's bound applied to $\xi$ and
$-\xi$ gives $P(|\xi|>s)\le2\exp\{-s^2/(2L^2\varsigma^2)\}$, so
$E\xi^4=\int_0^\infty4s^3P(|\xi|>s)\,ds\le8\int_0^\infty s^3e^{-s^2/(2L^2\varsigma^2)}ds=16L^4\varsigma^4$. By
$(p+q)^4\le8(p^4+q^4)$ and $L\ge1$,
$E(a+\xi)^4\le8a^4+128L^4\varsigma^4\le128L^4(a^2+\varsigma^2)^2$, and $E(a+\xi)^2=a^2+\varsigma^2$. $\square$

**Lemma HL (Hellinger lower bound on sparse directions; uses A4).** Let $U\subseteq\mathcal C$ be such that
$E\exp(t\,w^\top\zeta)\le\exp\{L^2t^2\operatorname{Var}(w^\top\zeta)/2\}$ for all $t$ and every $w$ supported on $U$. Let
$(a,b,v)$ have $\operatorname{supp}(b-\beta^{\mathcal C})\subseteq U$ and $d_H(g,f_0)\le\epsilon\le1/(29L^2)$. Then, with
$\delta=b-\beta^{\mathcal C}$,
$$E_x\Delta_g(x)^2=\big(a-\alpha_{\mathcal C}+m^\top\delta\big)^2+\|\delta\|_{\rm pr}^2\ \le\ C_L^2\,\sigma^2_{\mathcal C}\,\epsilon^2,\qquad C_L=162L^2,$$
and $|v/\sigma^2_{\mathcal C}-1|\le8\epsilon$.

*Proof.* $\Delta_g(x)=a_0+w^\top\zeta$ with $a_0=a-\alpha_{\mathcal C}+m^\top\delta$ and $w=D_\sigma\delta$, supported on
$U$; $E w^\top\zeta=0$ and $\operatorname{Var}(w^\top\zeta)=\|\delta\|_{\rm pr}^2$. This gives the displayed identity. Since
$\epsilon\le1/29<\tfrac14$, Lemma V gives the variance claim and $4(v+\sigma^2_{\mathcal C})\le16\sigma^2_{\mathcal C}$. Put
$W=\Delta_g(x)/(4\sigma_{\mathcal C})$ and $\omega^2=EW^2$; then $B(x)\le e^{-W^2}$ and, by Lemma A,
$E\{1-e^{-W^2}\}\le\epsilon^2$. For $t\ge0$, $1-e^{-t}\ge(1-e^{-1})\min\{1,t\}$ (concavity on $[0,1]$, monotonicity
beyond), so $E\min\{1,W^2\}\le\epsilon^2/(1-e^{-1})\le1.582\,\epsilon^2$. If $\omega=0$ there is nothing to prove.
Otherwise, by Lemma M4 (with $\xi=w^\top\zeta/(4\sigma_{\mathcal C})$), $EW^4\le128L^4\omega^4$, and by Lemma PZ with
$Y=W^2$, $P(W^2>\omega^2/2)\ge1/(512L^4)$. Hence
$E\min\{1,W^2\}\ge\min\{1,\omega^2/2\}/(512L^4)$, so
$\min\{1,\omega^2/2\}\le512\times1.582\,L^4\epsilon^2\le810\,L^4\epsilon^2\le810/841<1$. Therefore
$\omega^2\le1620\,L^4\epsilon^2$ and $E_x\Delta_g^2=16\sigma^2_{\mathcal C}\omega^2\le25920\,L^4\sigma^2_{\mathcal C}\epsilon^2\le(162L^2)^2\sigma^2_{\mathcal C}\epsilon^2$.
$\square$

**Lemma SB (small ball under second moments).** Assume $E\|x\|^2<\infty$ and $\Sigma$ nonsingular. Then $\Gamma\succ0$,
and with $\lambda_\Gamma=\lambda_{\min}(\Gamma)$ there are $t_0>0$ and $p_0\in(0,1]$, depending on the law of $x$ only,
such that $P(|h^\top Z|\ge t_0\|h\|)\ge p_0$ for every $h\in\mathbb R^{k+1}$.

*Proof.* For $h=(h_0,h_1)$, $h^\top\Gamma h=E(h_0+x^\top h_1)^2=(h_0+m^\top h_1)^2+h_1^\top\Sigma h_1$, which is positive
unless $h_1=0$ and then $h_0=0$. So $\Gamma\succ0$. Let $\|h\|=1$. Choose $\rho_0<\infty$ with
$E[\|Z\|^2\mathbf 1\{\|Z\|>\rho_0\}]\le\lambda_\Gamma/4$ (possible because $E\|Z\|^2<\infty$) and put
$t_0^2=\lambda_\Gamma/4$. Then
$$\lambda_\Gamma\le E(h^\top Z)^2\le\frac{\lambda_\Gamma}4+E\big[(h^\top Z)^2\mathbf 1\{\|Z\|\le\rho_0\}\big]\le\frac{\lambda_\Gamma}4+t_0^2+\rho_0^2\,P(|h^\top Z|\ge t_0),$$
so $P(|h^\top Z|\ge t_0)\ge\lambda_\Gamma/(2\rho_0^2)=:p_0$. The general case follows by homogeneity. $\square$

**Lemma ID (identifiability for a fixed law; uses A8(a)).** Assume A8(a), and let $t_0,p_0$ be as in Lemma SB. Put
$\eta_0=\tfrac12\min\{\tfrac12,\sqrt{(1-e^{-1})p_0}\}$ and $K_0=4\sigma_{\mathcal C}/\{t_0\sqrt{(1-e^{-1})p_0}\}$. For every
$(a,b,v)$ with $d_H(g,f_0)\le\eta\le\eta_0$:
$$\|b-\beta^{\mathcal C}\|_2^2+(a-\alpha_{\mathcal C})^2\le K_0^2\eta^2,\qquad|v-\sigma^2_{\mathcal C}|\le8\sigma^2_{\mathcal C}\eta .$$
In particular, for every $\epsilon>0$ there is $\eta(\epsilon)>0$ such that $d_H(g,f_0)\le\eta(\epsilon)$ implies
$\|b-\beta^{\mathcal C}\|_2\le\epsilon$, $|v-\sigma^2_{\mathcal C}|\le\epsilon$ and $|a-\alpha_{\mathcal C}|\le\epsilon$:
take $\eta(\epsilon)=\min\{\eta_0,\epsilon/K_0,\epsilon/(8\sigma^2_{\mathcal C})\}$.

*Proof.* $\eta\le\tfrac14$, so Lemma V gives the variance bound and $4(v+\sigma^2_{\mathcal C})\le16\sigma^2_{\mathcal C}$.
$\Delta_g(x)=h^\top Z$ with $h=(a-\alpha_{\mathcal C},b-\beta^{\mathcal C})$. By Lemma A, the inequality
$1-e^{-t}\ge(1-e^{-1})\min\{1,t\}$ and Lemma SB,
$$\eta^2\ge E_x\Big\{1-\exp\Big(-\frac{(h^\top Z)^2}{16\sigma^2_{\mathcal C}}\Big)\Big\}\ge(1-e^{-1})\,p_0\min\Big\{1,\frac{t_0^2\|h\|^2}{16\sigma^2_{\mathcal C}}\Big\}.$$
As $\eta^2\le\eta_0^2<(1-e^{-1})p_0$, the minimum is not 1, so $\|h\|^2\le16\sigma^2_{\mathcal C}\eta^2/\{(1-e^{-1})p_0t_0^2\}=K_0^2\eta^2$.
$\square$

*Remark.* Lemma ID bounds the intercept as well (note 8), and it needs second moments only, which is why its
constants are not explicit in the moments.

### C.3 Posterior lemmas

**Lemma Q (ridge sandwich).** On a data set with a defined posterior, let $S$ be a nonempty set of retained columns
with $\lambda_{\min}(G_S)\ge g>0$. Then
$$\|(I-P_S)\tilde y\|^2\le Q_S\le\|(I-P_S)\tilde y\|^2+\frac{1+1/g}{n+1}\|P_S\tilde y\|^2,\qquad
\mathrm{RSS}_S\le Q^c_S\le\mathrm{RSS}_S+\frac{1+1/g}{n+1}\|P_SY_c\|^2 .$$

*Proof.* Write $G_S=\sum_l\lambda_le_le_l^\top$ with orthonormal $e_l$ and $\lambda_l\ge g$, and $h_l=X_Se_l/\sqrt{\lambda_l}$
(orthonormal, spanning the columns of $X_S$). Then $nX_SH_S^{-1}X_S^\top=\sum_l\frac{n\lambda_l}{(n+1)\lambda_l+1}h_lh_l^\top$
and $P_S=\sum_lh_lh_l^\top$, so
$Q_S=\|(I-P_S)\tilde y\|^2+\sum_l\frac{\lambda_l+1}{(n+1)\lambda_l+1}(h_l^\top\tilde y)^2$. Each coefficient lies in
$(0,(g+1)/\{(n+1)g+1\}]\subseteq(0,(1+1/g)/(n+1)]$. Multiply by $s_y^2$ for the second display. $\square$

**Lemma C (conditional posterior in original units).** On a data set with a defined posterior, $n\ge4$, let
$S\in\Omega$ be nonempty.
- (i) $E[v\mid S,D]=B_S/(\nu-1)\le2s_y^2$ and $\operatorname{Var}[v\mid S,D]=E[v\mid S,D]^2/(\nu-2)$. This item holds
  for $S=\emptyset$ too.
- (ii) For every fixed $b^\circ\in\mathbb R^S$,
  $$E\big[\|\beta_S-b^\circ\|_2^2\mid S,D\big]=\|\hat D_S^{-1}\bar\theta_S-b^\circ\|_2^2+E[v\mid S,D]\;n\operatorname{tr}\big(\hat D_S^{-1}H_S^{-1}\hat D_S^{-1}\big),$$
  and $\operatorname{Cov}(\beta_S\mid S,D)=E[v\mid S,D]\;n\hat D_S^{-1}H_S^{-1}\hat D_S^{-1}$. The same holds for
  $\theta$ with $\hat D_S$ replaced by $I$.
- (iii) $\hat D_S^{-1}\bar\theta_S=\dfrac n{n+1}A_n^{-1}\hat c_{Sy}$ with
  $A_n=\hat\Sigma_S+\hat D_S^2/\{(n+1)(n-1)\}$.
- (iv) If $y_i=a+x_{iS}^\top b^\circ+u_i$ for all $i\le n$ (some $a\in\mathbb R$, $b^\circ\in\mathbb R^S$, $u\in\mathbb R^n$),
  then with $\theta^\circ=\hat D_Sb^\circ$:
  $$\bar\theta_S-\theta^\circ=nH_S^{-1}X_S^\top u-H_S^{-1}(G_S+I)\theta^\circ,$$
  $$\hat D_S^{-1}\bar\theta_S-b^\circ=\frac n{n+1}A_n^{-1}\hat c_{Su}-\frac1{n+1}b^\circ-\frac n{n+1}A_n^{-1}\frac{\hat D_S^2}{(n+1)(n-1)}\,b^\circ .$$

*Proof.* (i) (P2) and the inverse-gamma moments ($\nu=0.01+n/2\ge2.01>2$ for $n\ge4$). By (P3), $Q^c_S\le s_y^2(n-1)$, so
$B_S/(\nu-1)\le s_y^2\{0.01+(n-1)/2\}/\{n/2-0.99\}=s_y^2(n-0.98)/(n-1.98)\le2s_y^2$ for $n\ge3$.
(ii) By (P2), given $v$ the vector $\beta_S=\hat D_S^{-1}\theta$ is Gaussian with mean $\hat D_S^{-1}\bar\theta_S$, which
does not depend on $v$, and covariance $nv\hat D_S^{-1}H_S^{-1}\hat D_S^{-1}$. Take the expectation of
$\|\beta_S-b^\circ\|^2$ given $v$, then over $v$.
(iii) $X_S^\top Y_c=(n-1)\hat D_S^{-1}\hat c_{Sy}$ and
$H_S=\hat D_S^{-1}\{(n+1)(n-1)\hat\Sigma_S+\hat D_S^2\}\hat D_S^{-1}$, so
$\hat D_S^{-1}\bar\theta_S=n(n-1)\{(n+1)(n-1)\hat\Sigma_S+\hat D_S^2\}^{-1}\hat c_{Sy}=\tfrac n{n+1}A_n^{-1}\hat c_{Sy}$.
(iv) $Y_c=C\mathbb X_Sb^\circ+Cu=X_S\theta^\circ+Cu$ and $X_S^\top C=X_S^\top$, so
$X_S^\top Y_c=G_S\theta^\circ+X_S^\top u$ and $\bar\theta_S-\theta^\circ=nH_S^{-1}X_S^\top u+(nH_S^{-1}G_S-I)\theta^\circ$, with
$nH_S^{-1}G_S-I=H_S^{-1}(nG_S-H_S)=-H_S^{-1}(G_S+I)$. For the second display, $\hat c_{Sy}=\hat\Sigma_Sb^\circ+\hat c_{Su}$
and $A_n^{-1}\hat\Sigma_S=I-A_n^{-1}\hat D_S^2/\{(n+1)(n-1)\}$; substitute in (iii). $\square$

**Lemma SL (strong-law facts; uses A8(a)).** Assume A8(a). Let $\Omega_0$ be the event on which the sample means of
$x_j$, $y$, $x_jx_l$, $x_jy$, $y^2$ ($j,l\in\mathcal C$) converge to their expectations. Then $P(\Omega_0)=1$, and on
$\Omega_0$, as $n\to\infty$:
- (a) $\bar x\to m$, $\bar y\to Ey$, $\hat\Sigma\to\Sigma$, $\hat c_{xy}\to\operatorname{Cov}(x,y)$,
  $s_y^2\to\operatorname{Var}(y)\ge\sigma^2_{\mathcal C}>0$;
- (b) $\bar u\to0$, $n^{-1}\sum_iu_i^2\to\sigma^2_{\mathcal C}$ and $\hat c_{Su}\to0$ for every $S\subseteq\mathcal C$;
- (c) there is $N_0(\omega)<\infty$ such that for all $n\ge N_0(\omega)$: $n\ge\max\{5,2k\}$; every column is retained
  and the response is not constant, so the posterior is defined, $K=k$ and $\Omega$ is the set of all subsets of
  $\mathcal C$; $\hat s_j^2\in[\Sigma_{jj}/2,2\Sigma_{jj}]$; $s_y^2\le2\operatorname{Var}(y)$; and
  $\lambda_{\min}(G_S)\ge n\lambda_{\min}(R)/2$ for every nonempty $S$;
- (d) for $S\supseteq T$: $\mathrm{RSS}_S/n\to\sigma^2_{\mathcal C}$, $Q^c_S/n\to\sigma^2_{\mathcal C}$,
  $E[v\mid S,D]\to\sigma^2_{\mathcal C}$ and $\operatorname{Var}[v\mid S,D]\to0$;
- (e) for nonempty $S$: $A_n\to\Sigma_S$, $A_n^{-1}\to\Sigma_S^{-1}$ and
  $n^2\hat D_S^{-1}H_S^{-1}\hat D_S^{-1}\to\Sigma_S^{-1}$.

*Proof.* The listed variables are integrable by A8(a) and Cauchy–Schwarz, and there are finitely many, so
$P(\Omega_0)=1$ by the strong law. (a) Sample covariances are continuous functions of the sample means of the listed
products; $\operatorname{Var}(y)\ge\sigma^2_{\mathcal C}$ because the constant predictor is feasible. (b) $u_i$ is the fixed
linear combination $y_i-\alpha_{\mathcal C}-x_i^\top\beta^{\mathcal C}$, so its sample moments of order at most two, and its
sample covariances with the $x_j$, are fixed polynomials in the sample means of (a); their limits are $Eu=0$,
$Eu^2=\sigma^2_{\mathcal C}$ and $\operatorname{Cov}(x_S,u)=0$ by (0.1). (c) $\hat s_j^2\to\Sigma_{jj}>0$ and
$s_y^2\to\operatorname{Var}(y)>0$; $G_S/n=\tfrac{n-1}n\hat D_S^{-1}\hat\Sigma_S\hat D_S^{-1}\to R_S$ and
$\lambda_{\min}(R_S)\ge\lambda_{\min}(R)>0$ (interlacing; $\Sigma$ nonsingular); each condition holds from some finite
index on, and there are finitely many. (d) By (0.2), $Y_c=C\mathbb X_S\beta^{\mathcal C}_S+Cu$, so $\mathrm{RSS}_S$ is the
residual sum of squares of the regression of $u$ on $(1,x_S)$:
$\mathrm{RSS}_S=\|Cu\|^2-(n-1)\hat c_{Su}^\top\hat\Sigma_S^{-1}\hat c_{Su}$ for nonempty $S$, and $\|Cu\|^2$ for $S=\emptyset$. By
(b) and (a), $\mathrm{RSS}_S/n\to\sigma^2_{\mathcal C}$. By Lemma Q with $g=n\lambda_{\min}(R)/2$ (from (c)) and
$\|P_SY_c\|^2\le(n-1)s_y^2$, $0\le Q^c_S-\mathrm{RSS}_S\le2s_y^2$ for large $n$ (for $S=\emptyset$, $Q^c_\emptyset=\mathrm{RSS}_\emptyset$).
Then $E[v\mid S,D]=(b_0s_y^2+Q^c_S/2)/(\nu-1)\to\sigma^2_{\mathcal C}$ and the variance tends to 0 by Lemma C(i).
(e) $\hat D_S^2/\{(n+1)(n-1)\}\to0$; continuity of the inverse at $\Sigma_S\succ0$; and
$n^2\hat D_S^{-1}H_S^{-1}\hat D_S^{-1}=n^2\{(n+1)(n-1)\}^{-1}A_n^{-1}$. $\square$

### C.4 Proof of (I-a)

Assume A8(a). **Input: the conclusion of Theorem 3(i)** ([LS] Thm M(i)): there is an event $\Omega_M$ of probability
one on which $\Pi\{d_H(f,f_0)>\eta\mid D_n^{\mathcal C}\}\to0$ for every fixed $\eta>0$.

Fix $\epsilon>0$ and let $\eta(\epsilon)$ be as in Lemma ID. For every data set with a defined posterior and every
draw $(S,\beta,v)$, Lemma ID applied to $(a,b,v)=(\hat a,\beta,v)$, for which $g=f$, gives
$$\big\{\|\beta-\beta^{\mathcal C}\|_2>\epsilon\ \text{or}\ |v-\sigma^2_{\mathcal C}|>\epsilon\big\}\subseteq\big\{d_H(f,f_0)>\eta(\epsilon)\big\}.$$
With the convention of C.0, $\Pi\{\|\beta-\beta^{\mathcal C}\|_2>\epsilon\ \text{or}\ |\sigma^2-\sigma^2_{\mathcal C}|>\epsilon\mid D_n^{\mathcal C}\}\le\Pi\{d_H(f,f_0)>\eta(\epsilon)\mid D_n^{\mathcal C}\}$
on every data set, and the right side tends to 0 on $\Omega_M$. The null set $\Omega_M^c$ does not depend on $\epsilon$.
This is (I-a), including $T=\emptyset$ (then $\beta^{\mathcal C}=0$). Nothing inside the proof of Theorem 3 is used.
$\square$

*Remark (the converse; §1.7, "equivalent to Thm M(i) for a fixed law"; from A's draft; not needed for (I-a)).* On
$\Omega_0$ of Lemma SL, $\hat a-\alpha_{\mathcal C}=(\bar y-Ey)-(\bar x-m)^\top\beta^{\mathcal C}-\bar x^\top\delta$, so
$E_x\Delta^2=(\hat a-\alpha_{\mathcal C}+m^\top\delta)^2+\delta^\top\Sigma\delta$ is small when $\|\delta\|_2$ is small and $n$ is
large. By Lemma A and $1-e^{-t}\le t$, $d_H^2(f,f_0)\le(1-A)+E_x\Delta^2/(4\sigma^2_{\mathcal C})$, and $1-A\to0$ as
$v\to\sigma^2_{\mathcal C}$. So posterior concentration of $(\beta,\sigma^2)$ at $(\beta^{\mathcal C},\sigma^2_{\mathcal C})$ implies
$\Pi\{d_H(f,f_0)>\eta\mid D\}\to0$ for every $\eta>0$: (I-a) and Theorem 3(i) are equivalent for a fixed law.

### C.5 Proof of (I-b)

Assume A8(a) and A8(b). **Input: the conclusion of Theorem 3(ii)** ([LS] Thm M(ii)): there is an event
$\Omega_{\rm inc}$ of probability one on which $\Pi(S\supseteq T\mid D_n^{\mathcal C})\to1$. Let $\Omega_0$ be the event of
Lemma SL.

*Step 1 (mixture).* On a data set with a defined posterior, for every $t>0$,
$$\Pi\{\|\beta-\beta^{\mathcal C}\|_2>t\mid D\}=\sum_{S\in\Omega}\pi(S)\,\Pi\{\|\beta-\beta^{\mathcal C}\|_2>t\mid S,D\}\le\Pi(S\not\supseteq T\mid D)+\sum_{S\in\Omega,\,S\supseteq T}\Pi\{\|\beta_S-\beta^{\mathcal C}_S\|_2>t\mid S,D\},\tag{5.1}$$
because for $S\supseteq T$ both $\beta$ and $\beta^{\mathcal C}$ vanish off $S$. If $S=\emptyset$ (possible only when
$T=\emptyset$) the summand is 0.

*Step 2 (spread).* Fix a nonempty $S\supseteq T$ and $\omega\in\Omega_0$, $n\ge N_0(\omega)$. By Lemma C(ii) with
$b^\circ=\beta^{\mathcal C}_S$,
$$W_{n,S}:=n\,E\big[\|\beta_S-\beta^{\mathcal C}_S\|_2^2\mid S,D\big]=n\|\hat D_S^{-1}\bar\theta_S-\beta^{\mathcal C}_S\|_2^2+E[v\mid S,D]\;n^2\operatorname{tr}\big(\hat D_S^{-1}H_S^{-1}\hat D_S^{-1}\big).$$
By Lemma C(i) and Lemma SL(c), $E[v\mid S,D]\le2s_y^2\le4\operatorname{Var}(y)$, and, since
$H_S\succeq(n+1)\lambda_{\min}(G_S)I$,
$n^2\operatorname{tr}(\hat D_S^{-1}H_S^{-1}\hat D_S^{-1})\le n^2|S|/\{(n+1)\lambda_{\min}(G_S)\min_j\hat s_j^2\}\le4k/\{\lambda_{\min}(R)\min_j\Sigma_{jj}\}$.
So the second term of $W_{n,S}$ is bounded by a constant of the law, for all $n\ge N_0(\omega)$. (Only [SC], the
strong law and A8(a) are used.)

*Step 3 (centre; this is where A8(b) enters).* By (0.2), Lemma C(iv) applies with $b^\circ=\beta^{\mathcal C}_S$ and the
residuals $u_i$:
$$\hat D_S^{-1}\bar\theta_S-\beta^{\mathcal C}_S=\frac n{n+1}A_n^{-1}\hat c_{Su}-\frac1{n+1}\beta^{\mathcal C}_S-\frac n{n+1}A_n^{-1}\frac{\hat D_S^2}{(n+1)(n-1)}\beta^{\mathcal C}_S .$$
On $\Omega_0$, $A_n^{-1}\to\Sigma_S^{-1}$ and $\hat D_S^2\to\operatorname{diag}(\Sigma_{jj})$ (Lemma SL), so the last two terms
are $O(1/n)$. For the first,
$$(n-1)\hat c_{Su}=\sum_i(x_{iS}-\bar x_S)u_i=\sum_i(x_{iS}-m_S)u_i-n(\bar x_S-m_S)\bar u .$$
The vectors $(x_{iS}-m_S)u_i$ are i.i.d. with mean 0 by (0.1) and with
$E\|(x_S-m_S)u\|^2\le2\sum_{j\in S}E(x_j^2u^2)+2\|m_S\|^2\sigma^2_{\mathcal C}<\infty$ **by A8(b)**. So
$E\|\sum_i(x_{iS}-m_S)u_i\|^2=n\,E\|(x_S-m_S)u\|^2$, and by Chebyshev's inequality the sum is $O_P(\sqrt n)$. Also
$E\|\bar x_S-m_S\|^2=\operatorname{tr}(\Sigma_S)/n$ and $E\bar u^2=\sigma^2_{\mathcal C}/n$ (A8(a)), so
$n(\bar x_S-m_S)\bar u=O_P(1)$. Hence $\sqrt n\,\hat c_{Su}=O_P(1)$, and therefore
$n\|\hat D_S^{-1}\bar\theta_S-\beta^{\mathcal C}_S\|_2^2=O_P(1)$.

*Step 4 (assembly).* By Steps 2–3, $W_{n,S}=O_P(1)$ for each of the finitely many nonempty $S\supseteq T$ (on the event
$\{n<N_0\}$, whose probability tends to 0, $W_{n,S}$ may be undefined; this does not affect $O_P$). Let $M_n\to\infty$
be deterministic. By (5.1) with $t=M_n/\sqrt n$ and Markov's inequality given $S$,
$$\Pi\big\{\|\beta-\beta^{\mathcal C}\|_2>M_n/\sqrt n\mid D\big\}\le\Pi(S\not\supseteq T\mid D)+\frac1{M_n^2}\sum_{\emptyset\ne S\supseteq T}W_{n,S}$$
with probability tending to one. The first term tends to 0 almost surely (Theorem 3(ii)), the second in probability.
This is (I-b), including $T=\emptyset$. Theorem 3(iii) is not used, and nothing inside the proof of Theorem 3 is
used. $\square$

### C.6 Proof of (II-a)

Hypotheses: $\mathcal C=\mathcal C_n$ fixed before the data are seen, $2\le|\mathcal C|\le n^A$, A9′, A10, and A4–A6 for
the candidate problem.

> **Lemma D⁺ (density and model size; a checked lemma of the proof of Theorem 1, not a conclusion of Corollary 2(i)).**
> Under the hypotheses of Corollary 2(i), with its constants $c_H$, $M_0$ and threshold $n_0(M)$, and with
> $C_1:=C'_\star/C_\star^2$ (a function of $(s_{\mathcal C},A,c_\psi,\bar\kappa)$): for every fixed $M\ge M_0$ and all $n\ge n_0(M)$,
> $$P^*\big[\Pi\{d_H(f,f_0)>\epsilon_n\ \ \text{or}\ \ |S|>|S_0^{\mathcal C}|+C_1M\mid D_n^{\mathcal C}\}>n^{-c_HM}\big]\le n^{-c_HM}.$$
> *Source.* `Dept/wave2/D/PROOF.md` v1.1 (commit `97b9b890`, sha256 `917441014785cc60`): §3.3 (constants), Lemma
> D-3.1(a), (b), (c2), (c3), §6 Steps 0–5; with `Dept/wave2/M/PROOF.md` Lemma R-M1(a)–(d) (same commit, sha256
> `92a063a7dd52b1b4`) for the candidate problem. The display used inside is W3-DIST:DIST-1@1.0.3 (1.1)
> (`Wave3/W3-DIST/lemmas/DIST12.md` @ `111c31af7990b881`; registry `claims.tsv:484`).

**Status: accepted as a pinned checked lemma (judge, phase 1; HQ sign-off). It is consumed as pinned and not
re-proved.** *Derivation of the display from the pinned lines* (no step of [PD] is reproved):
1. [PM] Lemma R-M1(a)–(d): under A9′ the candidate data are i.i.d. from a law satisfying A1 with
   $(\alpha_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C})$, its truth is $f_0$, its support is $S_0^{\mathcal C}$, A10 is A2
   with $s=s_{\mathcal C}$, $2\le|\mathcal C|\le n^A$ is A3, and $\Pi(\cdot\mid D_n^{\mathcal C})$ is the method's posterior for
   this problem, with the same proof domain. With the candidate A4–A6 the problem satisfies A1–A6, so [PD] applies to
   it with $s_0=|S_0^{\mathcal C}|$ and the constants computed at $s_{\mathcal C}$.
2. [PD] §6 Step 3, with $t=M\log n/C_\star^2$: $\mathrm{Bad}_t=\{d_H(f,f_0)>C_\star\sqrt{t/n}\ \text{or}\ |S|>s_0+C'_\star t/\log n\}$,
   and $C_\star\sqrt{t/n}=\epsilon_n$, $C'_\star t/\log n=C_1M$. So $\mathrm{Bad}_t$ is the bad set of Lemma D⁺.
   $\mathrm{Bad}_t$ is defined in the unit-noise problem of [PD] §6 Step 1, and that step states the invariance only
   for $\mathfrak E_n$, which has the density clause alone. By L-SCALE §3 item 4 (with item 6, paper units), for every
   Borel $B\subseteq[0,1]$ and every set $\mathcal S$ of models,
   $\Pi(d_H(f,f_0)\in B,\ S\in\mathcal S\mid D)$ is the same for the original data and for the unit-noise data, and by
   item 5 the support $S_0^{\mathcal C}$ is the same. Take $B=[0,\epsilon_n]$ and
   $\mathcal S=\{|S|\le|S_0^{\mathcal C}|+C_1M\}$ and pass to the complement: the posterior probability of the bad set of
   Lemma D⁺ is the same in both problems. The exceptional data sets coincide ([PD] §6 Step 1, last sentence).
3. [PD] Lemma D-3.1(c2): on $(\mathcal G\cap\mathcal E^+_{\rm des})\setminus\mathcal N$ the posterior is defined and
   $\Pi(\mathrm{Bad}_t\mid D_n)\le e^{-c_\star t}=n^{-2c_HM}\le n^{-c_HM}$.
4. [PD] Lemma D-3.1(b), (c3) and §6 Steps 4–5: for $M\ge M_0$ and $n\ge n_0(M)$,
   $P^*(\mathcal G^c\cup\mathcal E^{+c}_{\rm des}\cup\mathcal N)\le n^{-c_HM}$. By 3, the event of Lemma D⁺ (with the
   convention of C.0 on data sets without a defined posterior) is contained in
   $\mathcal G^c\cup\mathcal E^{+c}_{\rm des}\cup\mathcal N$. ([PD] §2.4: the size clause is dropped only at the event
   inclusion of Step 3, so the bound of Step 5 holds for $\mathrm{Bad}_t$ itself.)

**Proof of (II-a).** Fix $M\ge M_0$ and $n\ge n_1(M)$, where $n_1(M)$ is the largest of $n_0(M)$, the least $n$ from
which $\epsilon_n\le1/(29L^2)$ (it exists: $\log n/n$ decreases for $n\ge3$), and the least $n$ with
$m_M\le(C_qM+1)\log n$, $m_M=2s_{\mathcal C}+\lceil C_1M\rceil$.

*Step 1 (A4 holds on the sets that occur).* $n\ge n_0(M)$ implies $n\ge n_{C_qM+1}$, the onset of the candidate A4 at
the window $c=C_qM+1$ ([PD] §3.3: $n_0(M)=\max\{n_0^{\rm A},n_{C_qM+1},n_M\}$). So at this $n$ the inequality of A4 holds
for every $w$ supported on at most $(C_qM+1)\log n$ candidates, in particular on every $U\subseteq\mathcal C$ with
$|U|\le m_M$.

*Step 2 (deterministic inclusion).* Take a data set with a defined posterior and a draw $(S,\beta,v)$ with
$d_H(f,f_0)\le\epsilon_n$ and $|S|\le|S_0^{\mathcal C}|+C_1M$. Put $U=S\cup S_0^{\mathcal C}$. Then
$\operatorname{supp}\delta\subseteq U$ and $|U|\le2|S_0^{\mathcal C}|+C_1M\le2s_{\mathcal C}+C_1M\le m_M$ (**A10**). By Step 1,
Lemma HL applies with $(a,b,v)=(\hat a,\beta,v)$, $g=f$ and $\epsilon=\epsilon_n$ (**A4**):
$$\|\beta-\beta^{\mathcal C}\|_{\rm pr}^2\le E_x\Delta(x)^2\le C_L^2\sigma^2_{\mathcal C}\epsilon_n^2,\qquad\Big|\frac v{\sigma^2_{\mathcal C}}-1\Big|\le8\epsilon_n .\tag{6.1}$$
Hence the bad set of (II-a),
$\{\|\beta-\beta^{\mathcal C}\|_{\rm pr}>C_L\sigma_{\mathcal C}\epsilon_n\ \text{or}\ |\sigma^2/\sigma^2_{\mathcal C}-1|>8\epsilon_n\ \text{or}\ |S|>|S_0^{\mathcal C}|+C_1M\}$,
is contained in the bad set of Lemma D⁺.

*Step 3 (probability).* By Step 2 and the convention of C.0, on every data set the posterior probability of the bad
set of (II-a) is at most that of the bad set of Lemma D⁺. So the event of (II-a) is contained in the event of
Lemma D⁺, whose probability is at most $n^{-c_HM}$. This is the display of (II-a).

*"In particular".* Take $M=M_0$: for $n\ge n_1(M_0)$, with probability at least $1-n^{-c_HM_0}$,
$\Pi\{\|\beta-\beta^{\mathcal C}\|_{\rm pr}>C_L\sqrt{M_0}\,\sigma_{\mathcal C}\sqrt{\log n/n}\mid D\}\le n^{-c_HM_0}$. Both
$n^{-c_HM_0}$ tend to 0, which is convergence to 0 in $P^*$-probability, with $C=C_L\sqrt{M_0}$.

*Standardised coefficients.* In Step 2, $S_0^{\mathcal C}\subseteq U\subseteq\mathcal C$ and $|U|\le m_M$. If $U=\emptyset$
then $\delta=0$. Otherwise $\lambda_{\min}(R_U)\ge\phi_n(M)$ by the definition of $\phi_n(M)$. The minimum defining
$\phi_n(M)$ is over a nonempty finite family ($m_M\ge1$ because $C_1M>0$; take $S_0^{\mathcal C}$ if it is not empty, a
single candidate otherwise), and $\phi_n(M)>0$ because $\operatorname{Var}(x_{\mathcal C})$ is nonsingular (A9′). No lower
bound independent of $n$ is used. By Lemma N(a) and (6.1),
$\|\delta\|_{\rm st}\le\|\delta\|_{\rm pr}/\sqrt{\phi_n(M)}\le C_L\sigma_{\mathcal C}\epsilon_n/\sqrt{\phi_n(M)}$. So the bad set with
the first clause replaced by $\|\beta-\beta^{\mathcal C}\|_{\rm st}>C_L\sigma_{\mathcal C}\epsilon_n/\sqrt{\phi_n(M)}$ is again
contained in the bad set of Lemma D⁺, and Step 3 applies unchanged.

*Constants.* $C_1$ is that of Lemma D⁺; $C_L=162L^2$ and the factor 8 come from Lemmas HL and V; $n_1(M)$ depends on
$M$, the fixed constants and the A4–A5 onsets through $n_0(M)$. $\square$

*Remark (what the size clause says).* The third clause bounds the number of predictors of the fitted model in
excess of $|S_0^{\mathcal C}|$. It does not say that the fitted model contains $S_0^{\mathcal C}$.

*Where the hypotheses enter.* A9′, A10, candidate A3, A5, A6: through Lemma D⁺. A9′ also directly for
$\phi_n(M)>0$ (nonsingular $\operatorname{Var}(x_{\mathcal C})$; standardised coefficients) and for (0.1). A10 also in Step 2. Candidate A4:
through Lemma D⁺ and in Steps 1–2 (Lemma HL).

### C.7 Proof of (II-b)

Hypotheses: those of (II-a), $1\le|T|$, and A7′(a), A7′(b) for the candidate problem with a fixed
$C_\beta>C_{\rm sel}(s_{\mathcal C},A)$. **Input: the conclusion of Corollary 2(ii)(b)** ([LS] Cor M1(ii)(b), i.e. the
conclusion of Thm S(b) with $S_0^{\mathcal C}$ in place of $S_0$): $\delta_n:=1-\Pi(T\mid D_n^{\mathcal C})=O_P(r_n)$, read as in
[LS] Thm S note 5 with the candidate-problem thresholds $n_{C_q+1}$ and $n_\beta$.

*Step 1 (total variation and mixture).* Take a data set with a defined posterior and $\pi(T)>0$. For every
measurable $B$, $\Pi(\beta\in B\mid D)=\sum_{S\in\Omega}\pi(S)\Pi(\beta\in B\mid S,D)$, so
$$\Pi(\beta\in B\mid D)-\Pi(\beta\in B\mid T,D)=\sum_{S\ne T}\pi(S)\{\Pi(\beta\in B\mid S,D)-\Pi(\beta\in B\mid T,D)\},$$
whose absolute value is at most $\sum_{S\ne T}\pi(S)=\delta_n$. This is the total-variation line. With
$B=\{\|\beta-\beta^{\mathcal C}\|_{\rm st}>M\sigma_{\mathcal C}/\sqrt n\}$ and Markov's inequality given $S=T$,
$$\Pi\{\|\beta-\beta^{\mathcal C}\|_{\rm st}>M\sigma_{\mathcal C}/\sqrt n\mid D\}\le\delta_n+\frac{R_n}{M^2},\qquad R_n:=\frac{n}{\sigma^2_{\mathcal C}}E\big[\|\beta-\beta^{\mathcal C}\|_{\rm st}^2\mid S=T,D\big].\tag{7.1}$$
On the other data sets (no defined posterior, or $\pi(T)=0$) put $R_n:=0$; there $\delta_n=1$ and (7.1) is trivial.

*Step 2 ($R_n=O_P(1)$).* Let $q_n(1)=\min\{|\mathcal C|,\lceil C_q\log n\rceil\}$ with $C_q$ computed at $s_{\mathcal C}$, and
let $\mathcal E:=\mathcal E^+_{\rm des}(q_n(1))$ be the design event of [DES] §3 for the candidate problem. Let
$n\ge\max\{5,2s_{\mathcal C},n_B(s_{\mathcal C},A,L),n_{C_q+1},4/\varphi^2\}$. Then the hypotheses of [DES] hold at this $n$
(A4 on single candidates and on sets of at most $q_n(1)$ candidates; $|T|\le s_{\mathcal C}<C_q\le C_q\log n$ and
$|T|\le|\mathcal C|$, so $|T|\le q_n(1)$; [DES] (P), second sentence, is applied with $M=1$; $1\le\sqrt n/\log n$ for
every $n\ge3$), and by [DES] (P$^+$), (i), (ii), (iv)′:
- $P^*(\mathcal E^c)\le5|\mathcal C|e^{-c_2n/L^4}\le5n^Ae^{-c_2n/L^4}$ (**A3**, **A4**), and $\mathcal E$ is a function of
  the candidate design only;
- on $\mathcal E$: every column is retained and $\tfrac12\le\hat s_j^2/\operatorname{Var}(x_j)\le2$;
  $n^{-1}\sum_i(a+w^\top\zeta_i)^2\ge\tfrac12\{a^2+\operatorname{Var}(w^\top\zeta)\}$ for all $a$ and all $w$ supported on $T$;
  and $\|\mu\|^2\le2(n-1)\bar\kappa\sigma^2_{\mathcal C}$ for $\mu:=C\mathbb X\beta^{\mathcal C}$ (**A6**).

Work on $\mathcal E$ with a non-constant response (the response is constant with probability 0 under A9′, [PD] Lemma
D-3.1(b)). The posterior is defined, $p_{\rm ret}=|\mathcal C|\ge2$, and $|T|\le s_{\mathcal C}\le\lfloor n/2\rfloor$, so
$T\in\Omega$ and $\pi(T)>0$ by (P1).

(a) *Floor.* For $\vartheta\in\mathbb R^T$ put $w_j=\vartheta_j\operatorname{sd}(x_j)/\hat s_j$. Then
$X_T\vartheta=\sum_j w_j(\zeta_{\cdot j}-\bar\zeta_j\mathbf 1)$, so
$\vartheta^\top G_T\vartheta=\sum_i(a+w^\top\zeta_i)^2$ with $a=-w^\top\bar\zeta$, which is at least
$\tfrac n2\operatorname{Var}(w^\top\zeta)=\tfrac n2w^\top R_Tw\ge\tfrac n2\varphi^2\|w\|^2\ge\tfrac n4\varphi^2\|\vartheta\|^2$, by
**A7′(a)** with $J=\emptyset$ and $\operatorname{sd}(x_j)^2/\hat s_j^2\ge\tfrac12$. So
$\lambda_{\min}(G_T)\ge n\varphi^2/4\ge1$ (as $n\ge4/\varphi^2$).

(b) *Reduction to standardised coordinates.* Let $\theta^\circ=\hat D_T\beta^{\mathcal C}_T$. On $S=T$,
$\operatorname{sd}(x_j)(\beta_j-\beta^{\mathcal C}_j)=(\theta_j-\theta^\circ_j)\operatorname{sd}(x_j)/\hat s_j$, so
$\|\beta-\beta^{\mathcal C}\|_{\rm st}^2\le2\|\theta-\theta^\circ\|_2^2$. By Lemma C(ii) (for $\theta$) and Lemma C(iv) with
(0.2),
$$E[\|\theta-\theta^\circ\|^2\mid T,D]=\|\bar\theta_T-\theta^\circ\|^2+E[v\mid T,D]\,n\operatorname{tr}H_T^{-1},\qquad\bar\theta_T-\theta^\circ=nH_T^{-1}X_T^\top u-H_T^{-1}(G_T+I)\theta^\circ .$$

(c) *Sampling error.* By **A9′**, $u=(u_1,\dots,u_n)$ is independent of the candidate design, with mean 0 and
covariance $\sigma^2_{\mathcal C}I_n$. So, given the design,
$E\|nH_T^{-1}X_T^\top u\|^2=\sigma^2_{\mathcal C}n^2\operatorname{tr}(H_T^{-1}G_TH_T^{-1})=\sigma^2_{\mathcal C}\sum_l\frac{n^2\lambda_l}{\{(n+1)\lambda_l+1\}^2}\le\sigma^2_{\mathcal C}\sum_l\frac1{\lambda_l}\le\frac{4s_{\mathcal C}\sigma^2_{\mathcal C}}{n\varphi^2}$
($\lambda_l$ the eigenvalues of $G_T$; **A10** for $|T|\le s_{\mathcal C}$).

(d) *Prior shrinkage.* The eigenvalues of $H_T^{-1}(G_T+I)$ are $(\lambda_l+1)/\{(n+1)\lambda_l+1\}\le2/(n+1)$, since
$\lambda_l\ge1$. By Lemma N(a) with $U=T$, **A7′(a)** and **A6**,
$\|\theta^\circ\|^2\le2\|\beta^{\mathcal C}\|_{\rm st}^2\le2\|\beta^{\mathcal C}\|_{\rm pr}^2/\varphi^2=2\operatorname{Var}(x^\top\beta^{\mathcal C})/\varphi^2\le2\bar\kappa\sigma^2_{\mathcal C}/\varphi^2$.
So $\|H_T^{-1}(G_T+I)\theta^\circ\|^2\le8\bar\kappa\sigma^2_{\mathcal C}/\{(n+1)^2\varphi^2\}$.

(e) *Spread.* $n\operatorname{tr}H_T^{-1}\le n|T|/\{(n+1)\lambda_{\min}(G_T)\}\le4s_{\mathcal C}/(n\varphi^2)$. By Lemma C(i),
$E[v\mid T,D]\le2s_y^2$. And $Y_c=\mu+Cu$, so given the design
$E[(n-1)s_y^2]=\|\mu\|^2+\sigma^2_{\mathcal C}(n-1)$ (the cross term has mean 0, **A9′**), whence
$E[s_y^2\mid\text{design}]\le(2\bar\kappa+1)\sigma^2_{\mathcal C}$ on $\mathcal E$ (**A6**).

(f) *Together.* Given the design, the sampling-error term $nH_T^{-1}X_T^\top u$ has mean 0 and the shrinkage term is
fixed, so their cross term has conditional mean 0 and
$E^*[\|\bar\theta_T-\theta^\circ\|^2\mid\text{design}]=E^*\|nH_T^{-1}X_T^\top u\|^2+\|H_T^{-1}(G_T+I)\theta^\circ\|^2$. Hence, on
$\mathcal E$, by (b)–(e),
$$E^*[R_n\mid\text{design}]\le\frac{2n}{\sigma^2_{\mathcal C}}\Big\{\frac{4s_{\mathcal C}\sigma^2_{\mathcal C}}{n\varphi^2}+\frac{8\bar\kappa\sigma^2_{\mathcal C}}{(n+1)^2\varphi^2}+2(2\bar\kappa+1)\sigma^2_{\mathcal C}\cdot\frac{4s_{\mathcal C}}{n\varphi^2}\Big\}=\frac{8s_{\mathcal C}}{\varphi^2}+\frac{16n\bar\kappa}{(n+1)^2\varphi^2}+\frac{16(2\bar\kappa+1)s_{\mathcal C}}{\varphi^2}\le C_R:=\frac{(24+32\bar\kappa)s_{\mathcal C}+4\bar\kappa}{\varphi^2}$$
(since $4n\le(n+1)^2$). (The constants of the two drafts, $\{(24+32\bar\kappa)s_{\mathcal C}+16\bar\kappa\}/\varphi^2$ and
$\{32(1+\bar\kappa)s_{\mathcal C}+8\bar\kappa\}/\varphi^2$, are larger and therefore also valid.) Hence $E^*[R_n\mathbf 1_{\mathcal E}]\le C_R$, and for every $K>0$,
$P^*(R_n>K)\le C_R/K+5n^Ae^{-c_2n/L^4}$. So $R_n=O_P(1)$: given $\varepsilon>0$, take $K_\varepsilon=2C_R/\varepsilon$ and
$n$ so large that $5n^Ae^{-c_2n/L^4}\le\varepsilon/2$. The constant $C_R$ depends only on $(s_{\mathcal C},\bar\kappa,\varphi)$.

Only the first two moments of the residual and its independence of the design are used in this step; its normality
is used by the input.

*Remark (not the proof of record): an alternative to [DES] in Step 2 (from A's draft).* The three design facts used above can
be obtained directly, with probability tending to one instead of the exponential bound, which is enough for
$R_n=O_P(1)$. If $|T|=1$ adjoin one fixed candidate, so that the set $J\supseteq T$ has between 2 and
$\max\{2,s_{\mathcal C}\}$ elements. Let $z=R_J^{-1/2}\zeta_J$: centred, with identity covariance, and each unit
projection has fourth moment at most $16L^4$ (A4 and the tail integration of Lemma M4, for $n$ beyond the A4 onset).
So each entry of $zz^\top$ has variance at most $16L^4$, and by Chebyshev's inequality entry by entry, with
$E\|\bar z\|^2=|J|/n$ and the bounded dimension,
$\|n^{-1}\sum_i(z_i-\bar z)(z_i-\bar z)^\top-I\|_{\rm op}\to0$ in probability, along every sequence of laws allowed, from its
A4 onset on (the bound at a given $n$ is uniform over the laws that satisfy the A4 window at that $n$). On the event
that this norm is at most $\tfrac14$, the centred Gram matrix of $\zeta_J$ divided by $n$ lies between $\tfrac34R_J$ and
$\tfrac54R_J$. For large $n$ this gives $\hat s_j^2/\operatorname{Var}(x_j)\in[\tfrac12,2]$ on $J$ (so two columns are retained
and $T\in\Omega$), $\lambda_{\min}(G_T)\ge n\varphi^2/4$ as in (a), and
$\|\mu\|^2\le\tfrac54n\operatorname{Var}(x^\top\beta^{\mathcal C})\le2(n-1)\bar\kappa\sigma^2_{\mathcal C}$. Steps (b)–(f) then run on
this event unchanged. On this event only the columns of $J$ are known to be retained; steps (b)–(f) use the columns
of $T$ only, $T\in\Omega$ because $p_{\rm ret}\ge|J|\ge|T|$, and the event is a function of the design. Here
$n\ge2s_{\mathcal C}$ as above, and the response is non-constant almost surely under A9′.

*Step 3 (conclusions).* By (7.1), $\delta_n=O_P(r_n)$ and Step 2, for every deterministic $M_n\to\infty$,
$\Pi\{\|\beta-\beta^{\mathcal C}\|_{\rm st}>M_n\sigma_{\mathcal C}/\sqrt n\mid D\}\le\delta_n+R_n/M_n^2\to0$ in $P^*$-probability.
For the prediction norm: on $S=T$, $\delta$ is supported on $T$ and $\|\delta\|_{\rm pr}\le\sqrt{s_{\mathcal C}}\|\delta\|_{\rm st}$
(Lemma N(a), **A10**), so
$\Pi\{\|\beta-\beta^{\mathcal C}\|_{\rm pr}>M_n\sigma_{\mathcal C}/\sqrt n\mid D\}\le\delta_n+s_{\mathcal C}R_n/M_n^2\to0$ in probability.
The starting indices are those of the input and of Step 2, i.e. the candidate-problem $n_{C_q+1}$ and $n_\beta$ and
indices depending on the fixed constants. Only $\delta_n\to0$ in probability is needed for the two limits; the rate
$O_P(r_n)$ is used in the total-variation line. $\square$

### C.8 The plain-English claims, the headline, and the assertions of §1.6–§1.7

- *Headline and its gloss.* The display is the "in particular" of (II-a) (C.6). "With the fitted intercept": (6.1)
  bounds $E_x\Delta(x)^2$, the mean squared difference at a new observation between the fitted predictor
  $\hat a+x^\top\beta$ and the best linear predictor $\alpha_{\mathcal C}+x^\top\beta^{\mathcal C}$, by
  $C_L^2\sigma^2_{\mathcal C}\epsilon_n^2$ on the same posterior event. So the gloss holds with the same constant.
- *Scope sentence.* Under A9′, $y=\alpha_{\mathcal C}+x_{\mathcal C}^\top\beta^{\mathcal C}+\varepsilon_{\mathcal C}$ with
  $\varepsilon_{\mathcal C}\sim N(0,\sigma^2_{\mathcal C})$ independent of $x_{\mathcal C}$: the Gaussian linear model holds for
  the candidates ([PM] Lemma R-M1(a)). Part I assumes A8 only.
- *Part I.* "Settles on": (I-a). "Within any slowly growing multiple of $1/\sqrt n$": (I-b); "the scores have finite
  variance" is A8(b).
- *Part II, (II-a).* Linear predictor and variance: the display at $M=M_0$ and (6.1). "At most a fixed number of
  predictors beyond the target": the third clause, $|S|\le|S_0^{\mathcal C}|+C_1M_0$, a number that depends on
  $(s_{\mathcal C},A,c_\psi,\bar\kappa)$ only.
- *Part II, (II-b).* "Up to probability $O(\sqrt{\log n/n})$, the posterior one would have had knowing the target
  support": the total-variation line of C.7 Step 1, since $\Pi(\beta\in\cdot\mid S=S_0^{\mathcal C},D)$ is the posterior of
  the model $S_0^{\mathcal C}$ alone. The rate: C.7 Step 3.
- *Target.* Under A1 with left-out predictors $O$, the normal equations give
  $\beta^{\mathcal C}=\operatorname{Var}(x_{\mathcal C})^{-1}\operatorname{Cov}(x_{\mathcal C},x^\top\beta^*)=\beta^*_{\mathcal C}+\gamma$ with
  $\gamma=\operatorname{Var}(x_{\mathcal C})^{-1}\operatorname{Cov}(x_{\mathcal C},x_O)\beta^*_O$ (the remark after A9′ in [LS]). It is a
  property of the target and is not used in the proof; see C.10.
- *§1.6.* On $S=S_0^{\mathcal C}$ under A7′(a) (the case $J=\emptyset$),
  $\varphi\|\delta\|_{\rm st}\le\|\delta\|_{\rm pr}\le\sqrt{s_{\mathcal C}}\|\delta\|_{\rm st}$: Lemma N(a) with $U=S_0^{\mathcal C}$. "(II-a) and
  (II-b) are not nested" and "(II-a) still holds under the hypotheses of (II-b)": the hypotheses of (II-b) contain
  those of (II-a), and their conclusions are in different norms and at different rates. "Informative only when
  $\phi_n(M)\gg\log n/n$" is read in units of $\sigma_{\mathcal C}$ (§1.1, second bullet): for
  fixed $M$, the radius divided by $\sigma_{\mathcal C}$, $C_L\epsilon_n/\sqrt{\phi_n(M)}$, tends to 0 if and only if
  $n\,\phi_n(M)/\log n\to\infty$. In the units of the response the radius tends to 0 if and only if
  $\sigma^2_{\mathcal C}\log n/\{n\,\phi_n(M)\}\to0$. The two criteria differ when $\sigma_{\mathcal C}$ varies with $n$: with
  two independent standard normal candidates and $y=\sqrt n\,e$, $e$ standard normal and independent of them, all
  hypotheses of (II-a) hold, $\phi_n(M)=1$, and the radius is $C_L\sqrt{M\log n}$. (Proof of these sentences: the
  radius is $C_L\sigma_{\mathcal C}\sqrt{M\log n/\{n\,\phi_n(M)\}}$, with $C_L$ and $M$ fixed, which gives both
  equivalences at once. In the example the residual is $\sqrt n\,e$, so A9′ holds with $\beta^{\mathcal C}=0$,
  $\sigma_{\mathcal C}=\sqrt n$; A10 holds with $s_{\mathcal C}=0$; A4 with $L=1$; $R=I$, so A5 holds and $\phi_n(M)=1$; A6 holds
  because $\operatorname{Var}(x^\top\beta^{\mathcal C})=0$; and $\sigma_{\mathcal C}\epsilon_n=\sqrt{M\log n}$.) Raw units:
  note 1.
- *§1.7.* (I-a) is equivalent to Thm M(i) for a fixed law: C.4 and its remark. (I-b) uses inclusion and A8(b) only:
  C.5. (II-a) is Lemma D⁺ read through Lemma HL: C.6; with $\mathcal C$ the full predictor set, A9′ is A1 together with a
  nonsingular $\operatorname{Var}(x)$ (A1 alone does not give it; it allows duplicated columns), and Lemma D⁺ is the
  display of the proof of Theorem 1. (II-b) follows from exact selection, the conjugate posterior and a
  design event: C.7. The radius in $\|\cdot\|_{\rm st}$ need not vanish: Lemma N2.

### C.9 The notes that assert something

**Note 1 (raw units fail in Part II).** *Claim.* For each $n$ let $\mathcal C=\{1,\dots,p_n\}$, $2\le p_n\le n^A$,
$z_1,\dots,z_{p_n},e$ independent standard normals, $x_1=z_1/\sqrt n$, $x_j=z_j$ ($j\ge2$), $y=z_1+e$. Then all
hypotheses of (II-b) hold eventually, and $P^*[\Pi\{\|\beta-\beta^{\mathcal C}\|_2>\tfrac14\mid D\}\ge\tfrac12]\to1$.

*Proof.* $y=\sqrt n\,x_1+e$ with $e\sim N(0,1)$ independent of $x$: A9′ holds with $\beta^{\mathcal C}=(\sqrt n,0,\dots,0)$,
$\sigma_{\mathcal C}=1$, $T=\{1\}$ (A10 with $s_{\mathcal C}=1$). $\zeta=(z_1,\dots,z_{p_n})$ is standard Gaussian, so A4 holds
with $L=1$ at every $n$; $R=I$, so A5 holds with $c_\psi=1$ and A7′(a) with $\varphi=1$;
$\operatorname{Var}(x^\top\beta^{\mathcal C})=1$, so A6 holds with $\bar\kappa=1$; the standardised effect is
$\sqrt n\cdot n^{-1/2}/1=1\ge C_\beta\sqrt{(A+\tfrac12)\log n/n}\ge C_\beta\sqrt{\log(p_n\sqrt n)/n}$ for all large $n$, for
any fixed $C_\beta$, so A7′(b) holds from some $n_\beta$ on. By (II-b), $\delta_n\to0$ in probability.
Almost surely the posterior is defined and $T\in\Omega$ ($n\ge4$). Given $S=T$: $G_T=n-1$ and
$H_T=(n+1)(n-1)+1=n^2$, so by (P2) and (P4), $\beta_1\mid v,T,D\sim N(\bar\theta_T/\hat s_1,\ v/(n\hat s_1^2))$. (Hence
$\operatorname{Var}(\beta_1\mid T,D)=E[v\mid T,D]/(n\hat s_1^2)$, the expression in the note.) For a normal law with
variance $\tau^2$ every interval of half-length $r$ has probability at most $2r/(\tau\sqrt{2\pi})$, so
$$\Pi\big(|\beta_1-\sqrt n|\le\tfrac14\mid T,D\big)\le\Pi(v<0.45\mid T,D)+\frac1{2\sqrt{2\pi}}\sqrt{\frac{n\hat s_1^2}{0.45}} .$$
Now $n\hat s_1^2=\|Cz_{\cdot1}\|^2/(n-1)\to1$ in probability. By Lemma Q,
$\mathrm{RSS}_T\le Q^c_T\le\mathrm{RSS}_T+\tfrac n{n+1}s_y^2$; $\mathrm{RSS}_T=\|(I-P_{[\mathbf 1,x_{\cdot1}]})e\|^2$ has, given the
design, the $\chi^2_{n-2}$ law; $s_y^2\to2$ in probability. So $E[v\mid T,D]=(b_0s_y^2+Q^c_T/2)/(\nu-1)\to1$ in
probability, and by Lemma C(i) and Chebyshev's inequality
$\Pi(v<\tfrac12E[v\mid T,D]\mid T,D)\le4/(\nu-2)$. On the event $\{E[v\mid T,D]\ge0.9,\ n\hat s_1^2\le2\}$, whose
probability tends to one, the right side of the display is at most $4/(\nu-2)+0.421$. Finally
$\Pi(\|\beta-\beta^{\mathcal C}\|_2\le\tfrac14\mid D)\le\delta_n+\Pi(|\beta_1-\sqrt n|\le\tfrac14\mid T,D)$, which is below
$\tfrac12$ with probability tending to one. $\square$
The same data satisfy (II-b), so $\|\beta-\beta^{\mathcal C}\|_{\rm st}$ contracts at $n^{-1/2}$: the statement must be in
scale-free units when the law changes with $n$.

**Note 2 (individual coefficients in (II-a)).** The bound for each $\operatorname{sd}(x_j)|\beta_j-\beta^{\mathcal C}_j|$ is
Lemma N(a) applied on the event of the standardised form (C.6). The arithmetic: for two unit-variance candidates
with correlation $\rho$, $\delta=b(e_1-e_2)$ has $\|\delta\|_{\rm pr}^2=b^2(2-2\rho)$ and $\|\delta\|_{\rm st}^2=2b^2$; with
$\rho=1-c_\psi/n$ this is $2b^2c_\psi/n$. The sentence "without a floor only the prediction norm can contract" is made
precise as follows.

*Lemma N2.* Fix $b>0$, $\sigma>0$, $c>0$. For $n>c$ let $x=(x_1,x_2)$ be centred Gaussian with unit variances and
correlation $\rho_n=1-c/n$, and let $P^{(k)}_n$ ($k=1,2$) be the law of $n$ i.i.d. copies of $(x,y)$ with
$y=bx_k+\varepsilon$, $\varepsilon\sim N(0,\sigma^2)$ independent of $x$. Both laws satisfy the hypotheses of (II-a)
with the same constants ($s_{\mathcal C}=1$, $A=1$, $L=1$, $c_\psi=\min\{c,1\}$, $\bar\kappa=b^2/\sigma^2$), and under
$P^{(k)}_n$ the target is $\beta^{\mathcal C}=be_k$. Yet for **every** map from data sets to probability laws
$\Pi(\cdot\mid D)$ on $\beta\in\mathbb R^2$, and every $n>c$,
$$\min_{k=1,2}P^{(k)}_n\Big[\Pi\big\{\|\beta-be_k\|_{\rm st}<b/\sqrt2\ \big|\ D\big\}>\tfrac12\Big]\le\tfrac12(1+\tau),\qquad\tau:=2\Phi\Big(\frac{b\sqrt{2c}}{2\sigma}\Big)-1<1 .$$
*Proof.* Hypotheses: the residual is $\varepsilon$ (A9′; $\Sigma$ is nonsingular as $\rho_n<1$); Gaussian $\zeta$ gives
A4 with $L=1$; $n\lambda_{\min}(R_T)$ equals $n$ for singletons and $n(1-\rho_n)=c$ for $T=\{1,2\}$ (A5);
$\operatorname{Var}(bx_k)=b^2$ (A6). The balls $B_k=\{\|\beta-be_k\|_{\rm st}<b/\sqrt2\}$ are disjoint, because
$\|be_1-be_2\|_{\rm st}=b\sqrt2$. So the events $A_k=\{\Pi(B_k\mid D)>\tfrac12\}$ are disjoint, and
$P^{(1)}_n(A_1)+P^{(2)}_n(A_2)\le P^{(1)}_n(A_1)+P^{(1)}_n(A_2)+\mathrm{TV}(P^{(1)}_n,P^{(2)}_n)\le1+\mathrm{TV}$. The two laws
have the same design law, and given the design the responses are $N_n(bx_{\cdot1},\sigma^2I)$ and
$N_n(bx_{\cdot2},\sigma^2I)$, whose total variation distance is $2\Phi(b\|x_{\cdot1}-x_{\cdot2}\|/(2\sigma))-1$ (two normal
laws with the same covariance: reduce to the line through the two means). For two joint laws with the same design
law, the total variation distance is the expectation of the conditional one (densities with respect to the design
law times Lebesgue measure). So
$\mathrm{TV}=E[2\Phi(b\sqrt V/(2\sigma))-1]$ with $V=\|x_{\cdot1}-x_{\cdot2}\|^2$, $EV=n(2-2\rho_n)=2c$. The function
$t\mapsto2\Phi(b\sqrt t/(2\sigma))-1$ is concave on $[0,\infty)$ (its derivative on $(0,\infty)$ is proportional to
$t^{-1/2}\exp\{-b^2t/(8\sigma^2)\}$, which decreases), so by Jensen's inequality $\mathrm{TV}\le\tau$.
$\square$
So for each fixed procedure, in particular the posterior of the method, choosing at each $n$ the law less
favourable to that procedure gives a sequence of laws satisfying the hypotheses of (II-a) with fixed constants
along which the procedure gives $\{\|\beta-\beta^{\mathcal C}\|_{\rm st}<b/\sqrt2\}$ mass above $\tfrac12$ with probability
at most $\tfrac12(1+\tau)<1$ at every $n$; by (II-a) the posterior of the method contracts in $\|\cdot\|_{\rm pr}$ along
that sequence. The sequence depends on the procedure: the point mass at $be_{k_n}$ succeeds on a preassigned $k_n$.
Here $\phi_n(M)=c/n$. (Cross-check from A's draft, by a different computation: with
$\sigma=1$ the one-observation Hellinger affinity of the two laws is $(1+b^2c/(2n))^{-1/2}$, so the $n$-observation
affinity tends to $e^{-b^2c/4}>0$ and the total variation distance stays below
$\sqrt{1-e^{-b^2c/2}}<1$: the two sequences cannot be told apart with both errors tending to 0.)

**Note 3 (the rate of (II-a) cannot be improved; settles O-5).** *Proposition SH.* Fix $C_\beta\in(0,\sqrt2)$. For
$n\ge4$ let $\mathcal C=\{1,2\}$, $x\sim N_2(0,I_2)$, $y=\beta_nx_1+\varepsilon$ with $\varepsilon\sim N(0,1)$ independent
of $x$, and $\beta_n=C_\beta\sqrt{L_n/n}$, $L_n=\log(2\sqrt n)$ (the example of [LS] Cor M1(ii)). The hypotheses of
(II-a) hold ($s_{\mathcal C}=1$, $A=1$, $L=1$, $c_\psi=1$, $\bar\kappa=1$; $\sigma_{\mathcal C}=1$; $\beta^{\mathcal C}=(\beta_n,0)$). Then
the posterior probability of **both** models that contain the weak predictor tends to 0:
$\Pi(1\in S\mid D_n)=\pi(\{1\})+\pi(\{1,2\})\to0$ in probability. Consequently:
- for every $c<C_\beta/\sqrt2$,
  $\Pi\{\|\beta-\beta^{\mathcal C}\|_{\rm pr}>c\,\sigma_{\mathcal C}\sqrt{\log n/n}\mid D_n\}\to1$ in probability;
- for every sequence $h_n=o(\sqrt{\log n/n})$,
  $\Pi\{\|\beta-\beta^{\mathcal C}\|_{\rm pr}>h_n\mid D_n\}\to1$ in probability.

So the rate $\sqrt{\log n/n}$ of (II-a) cannot be replaced by a faster one for this posterior, also in the
diverging-multiplier convention (if $a_n=o(\sqrt{\log n/n})$, choose $M_n\to\infty$ with $M_na_n=o(\sqrt{\log n/n})$).
And since $C_\beta<\sqrt2$ is arbitrary, the first bullet holds for every $c<1$ along some sequence of laws
satisfying the hypotheses of (II-a): for every choice of the constants with $s_{\mathcal C}\ge1$, the constant $C$ of
the headline cannot be below 1 (the example satisfies A3 and A4 with every $A\ge1$, $L\ge1$, A5 with every $c_\psi$
once $n\ge c_\psi$, and A6 with every $\bar\kappa>0$ once $\beta_n^2\le\bar\kappa$; at the finitely many earlier indices the
signal can be reduced, which does not affect the conclusion). This is a statement about this posterior
on this class; no minimax bound for other procedures is claimed.

*Proof.* Hypotheses: A9′ with residual $\varepsilon$; $\zeta=x$ is standard Gaussian, so A4 holds with $L=1$; $R=I$,
so A5 holds with $c_\psi=1$; $\operatorname{Var}(x^\top\beta^{\mathcal C})=\beta_n^2\le1$ for $n\ge4$ (A6); A10 with
$s_{\mathcal C}=1$. On a draw with $1\notin S$, $\delta=(-\beta_n,\beta_2)$ and
$\|\delta\|_{\rm pr}^2=\beta_n^2+\beta_2^2\ge\beta_n^2=C_\beta^2L_n/n\ge C_\beta^2\log n/(2n)$. So both bullets follow from
$\Pi(1\in S\mid D_n)\to0$, which we now prove. The argument compares each model containing 1 with the empty model
(Prover-A's route; it treats $\{1\}$ and $\{1,2\}$ at once).

*Notation.* Almost surely no column is constant and the response is not constant; $n\ge4$, so $K=2$ and $\Omega$
consists of the four subsets, with $\varpi(S)\propto1/\binom3{|S|}$, i.e. weights $1,\tfrac13,\tfrac13$ for sizes
$0,1,2$. Let $a_j=Cx_{\cdot j}$, $h_1=a_1/\|a_1\|$ and $r_{12}=a_1^\top a_2/(\|a_1\|\|a_2\|)$. $Y_c=\beta_na_1+C\varepsilon$.
*Facts.* In probability, $\|a_j\|^2/n\to1$, $r_{12}\to0$, $\|C\varepsilon\|^2/n\to1$ (weak law). Given the design,
$h_1^\top\varepsilon\sim N(0,1)$, and for a model $S$ of size $k$, $\|P_S\varepsilon\|^2\sim\chi^2_k$. Hence
$\|Y_c\|^2=\beta_n^2\|a_1\|^2+2\beta_n\|a_1\|h_1^\top\varepsilon+\|C\varepsilon\|^2=n(1+o_P(1))$, because
$\beta_n^2\|a_1\|^2=O_P(L_n)$.

*Step 1 (the fitted part).* Let $S\ni1$, $k=|S|\in\{1,2\}$. Since $a_1$ lies in the span of $X_S$ and
$P_SC=P_S$, $P_SY_c=\beta_na_1+P_S\varepsilon$, so
$$\|P_SY_c\|^2=\beta_n^2\|a_1\|^2+2\beta_n\|a_1\|\,h_1^\top\varepsilon+\|P_S\varepsilon\|^2 .$$
Here $\beta_n^2\|a_1\|^2/L_n\to C_\beta^2$, the cross term is $O_P(\sqrt{L_n})$ and the last term is $O_P(1)$; as
$L_n\to\infty$,
$$\|P_SY_c\|^2/L_n\longrightarrow C_\beta^2\qquad\text{in probability.}\tag{9.1}$$
Put $t_S=\|P_SY_c\|^2/\|Y_c\|^2=\|P_S\tilde y\|^2/(n-1)$; then $t_S=O_P(L_n/n)\to0$.

*Step 2 (the odds against the empty model).* By (P1),
$$\log\frac{\pi(S)}{\pi(\emptyset)}=\log\frac{\varpi(S)}{\varpi(\emptyset)}-\tfrac12\log D_S+\nu\log\frac{2b_0+Q_\emptyset}{2b_0+Q_S},\qquad Q_\emptyset=n-1 .$$
- *Prior.* $\varpi(S)/\varpi(\emptyset)=\tfrac13$ for $k=1$ and for $k=2$.
- *Determinant.* $D_S=\prod_l\{(n+1)\lambda_l+1\}/(\lambda_l+1)$ over the eigenvalues of $G_S$ (definition of $D_S$
  and the spectral theorem).
  They are $n-1$ for $k=1$ and $(n-1)(1\pm r_{12})$ for $k=2$, all at least $(n-1)/2\ge1$ with probability tending
  to one; then each factor is at least $(n+1)\lambda_l/(\lambda_l+1)\ge(n+1)/2$, so
  $-\tfrac12\log D_S\le-\tfrac k2\log\tfrac{n+1}2$.
- *Fit.* By Lemma Q (lower bound), $Q_S\ge\|(I-P_S)\tilde y\|^2=(n-1)(1-t_S)$, so
  $(2b_0+Q_\emptyset)/(2b_0+Q_S)\le1/(1-t_S)$. For $u\in[0,\tfrac12]$, $-\log(1-u)\le u+u^2$. So with probability
  tending to one $\nu\log\{(2b_0+Q_\emptyset)/(2b_0+Q_S)\}\le\nu t_S+\nu t_S^2$, where, by (9.1),
  $\nu t_S=\|P_SY_c\|^2(n+2a_0)/(2\|Y_c\|^2)=\tfrac12C_\beta^2L_n(1+o_P(1))$ and $\nu t_S^2=O_P(L_n^2/n)\to0$.

As $L_n=\log2+\tfrac12\log n$,
$$\log\frac{\pi(S)}{\pi(\emptyset)}\le-\tfrac12\log n\Big(k-\frac{C_\beta^2}2\Big)+o_P(\log n)\longrightarrow-\infty\quad\text{in probability,}$$
because $C_\beta^2/2<1\le k$. (In A's words: the log odds divided by $\log n$ are at most $-k/2+C_\beta^2/4+\eta$
with probability tending to one, for every $\eta>0$.)

*Conclusion.* $\Pi(1\in S\mid D_n)=\pi(\{1\})+\pi(\{1,2\})\le\pi(\{1\})/\pi(\emptyset)+\pi(\{1,2\})/\pi(\emptyset)\to0$ in
probability. $\square$
(The paper's Lemma `lem:B-aux-below` states only that the exact model loses its mass, which does not exclude
$\{1,2\}$; Proposition SH contains what note 3 needs and does not use that lemma. Prover-F's round-1 draft compared
$\{1,2\}$ with $\{2\}$ through the partial projection; that argument is also valid and gives the same bound, and is
replaced here by the shorter one.)

**Note 4 (why $M_n$ must diverge; why (I-b) is not claimed under A8(a) alone).** *Lemma N4.* (i) Assume A8(a) and
$T\neq\emptyset$. For every fixed $M>0$, almost surely
$$\liminf_n\Pi\big\{\|\beta-\beta^{\mathcal C}\|_2>M/\sqrt n\mid D\big\}\ge2\bar\Phi\big(M\sqrt{2\max_j\Sigma_{jj}}/\sigma_{\mathcal C}\big)>0 .$$
(ii) Under the hypotheses of (II-b), for every fixed $M>0$,
$\Pi\{\|\beta-\beta^{\mathcal C}\|_{\rm st}>M\sigma_{\mathcal C}/\sqrt n\mid D\}\ge2\bar\Phi(2M\sqrt{2s_{\mathcal C}})-o_P(1)$.
*Proof.* (i) Work on $\Omega_0\cap\Omega_{\rm inc}$ (Lemma SL; $\Omega_{\rm inc}$ is the probability-one event of
Theorem 3(ii), C.5), $n\ge N_0$. Let $S\supseteq T$ (so $S\ne\emptyset$)
and $j\in S$. By (P2), given $(v,S,D)$, $\beta_j$ is normal with variance $v\,\varsigma_{n}^2$,
$\varsigma_n^2=n[\hat D_S^{-1}H_S^{-1}\hat D_S^{-1}]_{jj}$, and $n\varsigma_n^2\to[\Sigma_S^{-1}]_{jj}\ge1/\Sigma_{jj}$ (Lemma
SL(e); Cauchy–Schwarz: $1=(e_j^\top\Sigma_S^{1/2}\Sigma_S^{-1/2}e_j)^2\le\Sigma_{jj}[\Sigma_S^{-1}]_{jj}$). A normal law gives a symmetric interval about any point at most the mass it gives the interval about its
mean, so
$\Pi(\|\beta_S-\beta^{\mathcal C}_S\|_2>M/\sqrt n\mid v,S,D)\ge\Pi(|\beta_j-\beta^{\mathcal C}_j|>M/\sqrt n\mid v,S,D)\ge2\bar\Phi(M/\{\sqrt{nv}\,\varsigma_n\})$.
By Lemma SL(d) and Chebyshev, $\Pi(v<\sigma^2_{\mathcal C}/2\mid S,D)\to0$. Hence
$\liminf_n\Pi(\|\beta_S-\beta^{\mathcal C}_S\|_2>M/\sqrt n\mid S,D)\ge2\bar\Phi(M\sqrt{2\Sigma_{jj}}/\sigma_{\mathcal C})$, and the claim
follows by summing over $S\supseteq T$ with the weights $\pi(S)$, whose total tends to one.
(ii) On the event $\mathcal E$ of C.7, given $(v,T,D)$, $\theta_j$ is normal with variance
$vn[H_T^{-1}]_{jj}\ge vn/\{(n+1)\lambda_{\max}(G_T)+1\}\ge v/(ns_{\mathcal C})$ (as $\lambda_{\max}(G_T)\le\operatorname{tr}G_T=(n-1)|T|$),
and $\operatorname{sd}(x_j)^2/\hat s_j^2\ge\tfrac12$. $E[v\mid T,D]\ge\mathrm{RSS}_T/\{2(\nu-1)\}$ (Lemma Q), and
$\mathrm{RSS}_T/\sigma^2_{\mathcal C}$ is $\chi^2_{n-1-|T|}$ given the design (A9′, (0.2)), so
$E[v\mid T,D]\ge\sigma^2_{\mathcal C}/2$ with probability tending to one, and $\Pi(v<\tfrac12E[v\mid T,D]\mid T,D)\le4/(\nu-2)$.
On these events $\Pi(\|\delta\|_{\rm st}>M\sigma_{\mathcal C}/\sqrt n\mid v,T,D)\ge2\bar\Phi(2M\sqrt{2s_{\mathcal C}})$ for
$v\ge\sigma^2_{\mathcal C}/4$; multiply by $\pi(T)=1-\delta_n$. $\square$
So a fixed multiplier cannot give convergence to 0 when the target is not empty. The sentence on A8(a): Step 3 of
C.5 is the only place where A8(b) is used, and under A8(a) alone $(x_S-m_S)u$ is integrable but need not be
square-integrable, so the argument gives only $\hat c_{Su}\to0$ (Lemma SL(b)), with no rate. No impossibility is
claimed in the statement, and none is proved here.

**Note 5 (calibration; as worded at sign-off).** *Lemma N5.* Assume A8(a), and let $S\supseteq T$ be nonempty. Write
$\tilde x_S=x_S-m_S$ and $\Omega_S=E[\tilde x_S\tilde x_S^\top u^2]$ (entries in $[0,\infty]$ on the diagonal).
- (a) *Posterior spread.* Almost surely $n\operatorname{Cov}(\beta_S\mid S,D)\to\sigma^2_{\mathcal C}\Sigma_S^{-1}$.
- (b) *Centre.* $\hat D_S^{-1}\bar\theta_S-\beta^{\mathcal C}_S=\Sigma_S^{-1}\,n^{-1}\sum_i\tilde x_{iS}u_i+\rho_n$, where, under
  A8(b), $\sqrt n\rho_n\to0$ in probability and the leading term has mean 0 and covariance
  $\Sigma_S^{-1}\Omega_S\Sigma_S^{-1}/n$ exactly (the sandwich form).
- (c) The two covariances agree, $\Sigma_S^{-1}\Omega_S\Sigma_S^{-1}=\sigma^2_{\mathcal C}\Sigma_S^{-1}$, if and only if
  $\Omega_S=\sigma^2_{\mathcal C}\Sigma_S$, i.e. $E[\tilde x\tilde x^\top\varepsilon^2_{\mathcal C}]=\sigma^2_{\mathcal C}E[\tilde x\tilde x^\top]$ for
  the centred candidates of the model. For $S=\mathcal C$ this is the display of the note, and it implies the
  identity for every $S$ (principal submatrices).
- (d) A constant $E(u^2\mid x)$ is sufficient for (c) and not necessary.
- (e) $\Omega_{\mathcal C}$ is finite if and only if A8(b) holds; A8(a) does not imply it.
*Proof.* (a) Lemma C(ii) and Lemma SL(d), (e):
$n\operatorname{Cov}(\beta_S\mid S,D)=E[v\mid S,D]\cdot n^2\hat D_S^{-1}H_S^{-1}\hat D_S^{-1}\to\sigma^2_{\mathcal C}\Sigma_S^{-1}$.
(b) By Lemma C(iv) and the decomposition of C.5 Step 3,
$\rho_n=\{\tfrac n{n+1}\tfrac n{n-1}A_n^{-1}-\Sigma_S^{-1}\}n^{-1}\sum_i\tilde x_{iS}u_i-\tfrac n{n+1}\tfrac n{n-1}A_n^{-1}(\bar x_S-m_S)\bar u+O(1/n)$;
under A8(b) the first sum is $O_P(n^{-1/2})$ and its coefficient tends to 0 almost surely, and the second term is
$O_P(1/n)$. The covariance of $n^{-1}\sum_i\tilde x_{iS}u_i$ is $\Omega_S/n$ (i.i.d., mean 0 by (0.1)).
(c) Multiply by $\Sigma_S$ on both sides. (d) If $E(u^2\mid x)=\sigma^2_{\mathcal C}$ then
$\Omega_S=E[\tilde x_S\tilde x_S^\top E(u^2\mid x)]=\sigma^2_{\mathcal C}\Sigma_S$. Not necessary: let $x_1,x_2,x_3$ be
independent Rademacher variables, $\xi\sim N(0,1)$ independent of them, and
$y=x_1+x_2+x_3+\sqrt{1+\tfrac12x_1x_2x_3}\;\xi$ ($1+\tfrac12x_1x_2x_3\in\{\tfrac12,\tfrac32\}$). Then
$E(y\mid x)=x_1+x_2+x_3$, so $\alpha_{\mathcal C}=0$, $\beta^{\mathcal C}=(1,1,1)$, $S_0^{\mathcal C}=\mathcal C$ (the only model
containing the target is $\mathcal C$ itself), $u=\sqrt{1+\tfrac12x_1x_2x_3}\;\xi$,
$\sigma^2_{\mathcal C}=1$, $m=0$, $\Sigma=I_3$; A8(a) and A8(b) hold; $E(u^2\mid x)=1+\tfrac12x_1x_2x_3$ is not constant;
and $E[x_jx_l(1+\tfrac12x_1x_2x_3)]=\mathbf 1\{j=l\}+\tfrac12E[x_jx_lx_1x_2x_3]=\mathbf 1\{j=l\}$, because
$x_jx_lx_1x_2x_3$ is $x_1x_2x_3$ when $j=l$ and a single $x_r$ when $j\ne l$, each of mean 0. So
$\Omega_{\mathcal C}=I_3=\sigma^2_{\mathcal C}\Sigma$. (e) $[\Omega_{\mathcal C}]_{jj}=E[(x_j-m_j)^2u^2]$, and
$\tfrac12x_j^2-m_j^2\le(x_j-m_j)^2\le2x_j^2+2m_j^2$ with $Eu^2<\infty$, so the diagonal is finite iff
$E(x_j^2u^2)<\infty$ for all $j$; the off-diagonal entries are then finite by Cauchy–Schwarz. Example with A8(a) and
without A8(b): $x_1$ Student with 3 degrees of freedom, $x_2\sim N(0,1)$, $\varsigma$ Rademacher, independent, and
$y=\varsigma|x_1|$. Then $Ey^2=Ex_1^2=3$, $\operatorname{Cov}(x,y)=0$, so $\beta^{\mathcal C}=0$, $u=y$, $\sigma^2_{\mathcal C}=3>0$,
$\Sigma=\operatorname{diag}(3,1)$: A8(a) holds, and $E(x_1^2u^2)=Ex_1^4=\infty$. $\square$
"Location and rate, not coverage" is the statement of what is proved: (I-a), (I-b) and nothing on credible sets.
(Under A8(b), by the classical central limit theorem for i.i.d. vectors with finite covariance and (b),
$\sqrt n(\hat D_S^{-1}\bar\theta_S-\beta^{\mathcal C}_S)\Rightarrow N(0,\Sigma_S^{-1}\Omega_S\Sigma_S^{-1})$: the comparison of note 5 is
between the posterior covariance and the covariance of this limit law, and it does not need convergence of
finite-sample moments of inverse Gram matrices. This is A's formulation; Lemma N5(b) gives the same matrix without
the limit theorem.)

**Note 6.** States what is not claimed; nothing to prove. Its parenthesis on $S_0^{\mathcal C}=\emptyset$ is checked in
Part E.

**Note 7 (almost-sure form of (I-b); not part of the statement).** *Claim.* Under A8(a) and A8(b), almost surely,
for every $M_n\to\infty$, $\Pi\{\|\beta-\beta^{\mathcal C}\|_2>M_n\sqrt{\log\log n/n}\mid D\}\to0$.
*Proof.* By [PM] Lemma L (L-LIL@1.0, a checked lemma whose only external input is the Hartman–Wintner law of the
iterated logarithm), on an event $\Omega_1$ of probability one,
$\|\sum_{i\le n}Z_iu_i\|^2\le2(V+1)n\log\log n$ for all large $n$, $V=E\|Zu\|^2<\infty$. On $\Omega_0\cap\Omega_1$,
$(n-1)\hat c_{Su}=\sum_ix_{iS}u_i-\bar x_S\sum_iu_i$ is therefore $O(\sqrt{n\log\log n})$ (as $\bar x_S\to m_S$), so by
Lemma C(iv) and Step 2 of C.5, $W_{n,S}\le c(\omega)\log\log n$ for every nonempty $S\supseteq T$ and all large $n$.
Then (5.1), Markov's inequality given $S$ at $t=M_n\sqrt{\log\log n/n}$, and Theorem 3(ii). $\square$
This is the one place where a lemma from the file [PM] other than Lemma M0 and Lemma R-M1 is used; it is outside the
statement (Part F, F-3).

**Note 8 (intercept).** Lemma ID bounds $(\hat a-\alpha_{\mathcal C})^2+\|\beta-\beta^{\mathcal C}\|_2^2$ (C.4), and Lemma HL
bounds $E_x\Delta(x)^2=(\hat a-\alpha_{\mathcal C}+m^\top\delta)^2+\|\delta\|_{\rm pr}^2$ (C.6, (6.1)); $\hat a+m^\top\beta$ is the
fitted mean at $x=Ex_{\mathcal C}$ and $\alpha_{\mathcal C}+m^\top\beta^{\mathcal C}$ its target. In the setting of Lemma ID,
$E_x\Delta^2=h^\top\Gamma h\le\lambda_{\max}(\Gamma)K_0^2\eta^2$. So in (I-a) the plug-in intercept
converges, and in (II-a) the fitted mean at $Ex_{\mathcal C}$ is within $C_L\sigma_{\mathcal C}\epsilon_n$ of its target, on the
same events.

**Note 9.** A pointer to the ledger (Note 2 on L-07: $C_{\rm sel}\ge45.25$ is a proof constant of the selection input
and no simulated cell meets it); nothing to prove. (II-a) never uses that threshold.

### C.10 The target with left-out predictors (for the record; ledger Note 4 on L-10; §2.3 of `phase1/PROPOSAL_FINAL.md`)

These derivations are not steps of the proof of Corollary 3. They are the three cases recorded in the ledger's
Note 4 on L-10, kept here because A's draft re-derived them and they agree with the phase-1 derivations of both
provers. ("Signed §2.3" below means §2.3 of `phase1/PROPOSAL_FINAL.md`; this file has no such section.) Let A1 and A2 hold for the full predictor vector (so $|S_0|\le s$, a fixed integer), with jointly Gaussian
predictors, unit variances and a candidate set with nonsingular $\operatorname{Var}(x_{\mathcal C})$ (the premises of
signed §2.3), and
$O=S_0\setminus\mathcal C$ the left-out active predictors. Then each $x_k$, $k\in O$, minus its linear projection on
the candidates is Gaussian and uncorrelated with them, hence independent; adding the independent Gaussian noise gives
A9′, with $\beta^{\mathcal C}=\beta^*_{\mathcal C}+\gamma$, $\gamma=\sum_{k\in O}\beta^*_kg^{(k)}$,
$g^{(k)}=\operatorname{Var}(x_{\mathcal C})^{-1}\operatorname{Cov}(x_{\mathcal C},x_k)$. Sparsity of $\gamma$ is a separate matter.
Both premises are needed. Without a nonsingular $\operatorname{Var}(x_{\mathcal C})$ (a duplicated candidate column is
allowed by A1) $g^{(k)}$ is not defined and A9′ fails. Without A2 the counts below are not fixed bounds: with
independent standard normal predictors, $p_n-1$ candidates, all $p_n$ coefficients equal to $p_n^{-1/2}$ and unit
noise, the signal-to-noise ratio is 1, the blocks are singletons, and $|S_0^{\mathcal C}|=p_n-1$.
1. *Correlation $\rho^{|j-k|}$, $|\rho|<1$.* Let $\ell<k<r$ be the nearest candidates of $k$ on each side and regress
   $x_k$ on $(x_\ell,x_r)$. For a candidate $j\le\ell$ the covariances of $x_j$ with $(x_k,x_\ell,x_r)$ are $\rho^{\ell-j}$
   times those of $x_\ell$, so the residual is orthogonal to $x_j$ by the normal equation at $\ell$; likewise on the
   right; with one neighbour the same factorisation gives a one-candidate projection. So $g^{(k)}$ has at most two
   nonzero entries and $|S_0^{\mathcal C}|\le|S_0\cap\mathcal C|+2|S_0\setminus\mathcal C|\le2s$: A10 holds with $s_{\mathcal C}=2s$
   (the covariance is nonsingular for $|\rho|<1$).
2. *Independent blocks of at most $b$ predictors, $b$ fixed.* $\operatorname{Var}(x_{\mathcal C})^{-1}$ is block diagonal and
   $\operatorname{Cov}(x_{\mathcal C},x_k)$ vanishes outside the block of $k$; so $g^{(k)}$ has at most $b-1$ nonzero entries
   and $|S_0^{\mathcal C}|\le|S_0\cap\mathcal C|+(b-1)|S_0\setminus\mathcal C|\le\max\{1,b-1\}\,s$: A10 holds with
   $s_{\mathcal C}=\max\{1,b-1\}s$.
3. *Equal correlation $\rho\in(0,1)$, one left-out active predictor.* $\operatorname{Cov}(x_{\mathcal C},x_k)=\rho\mathbf 1$ and
   $\operatorname{Var}(x_{\mathcal C})\mathbf 1=\{1+(|\mathcal C|-1)\rho\}\mathbf 1$, so $\gamma_j=\beta^*_k\rho/\{1+(|\mathcal C|-1)\rho\}$
   for every candidate. If $\beta^*_k$ is the only nonzero coefficient of the full model, $S_0^{\mathcal C}=\mathcal C$, and
   A10 fails as $|\mathcal C|\to\infty$ although A9′, A4, A5 and A6 hold. (II-a) has no beta-min, but it does not cover
   this case.
The signed text (§2.3 of `phase1/PROPOSAL_FINAL.md`) states the design structure for the simulation suites S1 and
S2 only (O-8).

## D. Lemma status

| Item | Kind | Status |
|---|---|---|
| Theorem 3(i) ([LS] Thm M(i)) | input from another theorem | used in C.4, conclusion only |
| Theorem 3(ii) ([LS] Thm M(ii)) | input from another theorem | used in C.5 (and Lemma N4(i), note 7), conclusion only |
| Theorem 3(iii) | — | not used in the proof; its conclusion is quoted once, in the reading F-1 |
| Corollary 2(ii)(b) ([LS] Cor M1(ii)(b)) | input from another theorem | used in C.7 (and note 1, Lemma N4(ii)), conclusion only |
| Corollary 2(i), Corollary 2(ii)(a) | — | conclusions not used; Corollary 2(i) enters only through Lemma D⁺ |
| **Lemma D⁺** | pinned checked lemma | consumed as pinned (C.6); derivation from the pinned lines written, with the scale step; not re-proved |
| L-SCALE §3 items 4–6 | checked lemma (cited by the pinned [PD] §6 Step 1) | cited in C.6, derivation item 2 |
| [SC] (1)(a), (1)(c), (2)(c) | checked lemma of the repository | cited (C.0: P1–P3) |
| [HL] §4, fact 1 (Claim 1 of `H.md`: affinity of two normal laws) | checked lemma | cited in Lemma A |
| [DES] §3: (P), (P$^+$), (i), (ii), (iv)′ | checked lemma | cited in C.7 Step 2; a remark there records a direct argument (not the proof of record) |
| [PM] Lemma M0(a), (b) | checked lemma | cited in C.0, (0.1) |
| [PM] Lemma R-M1(a)–(d) | checked lemma (part of the pin of Lemma D⁺) | cited in C.6 and C.8 |
| [PD] Lemma D-3.1(b) (constant response has probability 0 under A1) | checked lemma (in the pin) | cited in C.7 Step 2 |
| [PM] Lemma L (L-LIL@1.0) | checked lemma | cited in note 7 only (outside the statement) |
| Lemma N, A, V, PZ, M4, HL, SB, ID | new | proved in C.1–C.2 |
| Lemma Q, C, SL | new (Q and C restate algebra of [SC]) | proved in C.3 |
| (I-a), (I-b), (II-a), (II-b) | statement | proved in C.4–C.7 |
| Note 1 claim; Lemma N2; Lemma N4; Lemma N5; note 7 claim | new, for the notes | proved in C.9 |
| Proposition SH (sharpness; O-5) | new, for note 3 | proved in C.9; covers both models that contain the weak predictor |
| Converse of (I-a); §1.6–§1.7 assertions | new, for §1.6–§1.7 | C.4 remark; C.8 |
| Left-out predictors: the three cases of ledger Note 4 | derivation for the record | C.10; not a step of the proof |
| Strong law; weak law; Markov, Chebyshev, Cauchy–Schwarz, Jensen; inverse-gamma and $\chi^2$ moments; spectral theorem, interlacing; total variation of two normal laws with equal covariance; given the design, $\|P_S\varepsilon\|^2\sim\sigma^2\chi^2_{|S|}$ and $\mathrm{RSS}_S\sim\sigma^2\chi^2_{n-1-|S|}$ for Gaussian noise independent of the design, when the centred columns of $S$ are linearly independent (true on $\mathcal E$, and almost surely in the examples); for the law of $\mathrm{RSS}_S$ the mean of the response lies in the span of the intercept and the columns of $S$, as in each use | classical | used without proof |
| Central limit theorem for i.i.d. vectors | classical | used only in the parenthesis after Lemma N5 (limit-law form of note 5); Lemma N5 itself does not need it |
| Literature citations | — | none is a step of the proof (Part G) |

## E. Checks

- **$|\mathcal C|=2$.** Part I: $k=2$ is allowed by A8; Lemma SL(c) needs $n\ge\max\{5,4\}$. Part II: A3 allows
  $|\mathcal C|=2$; $q_n(1)=\min\{2,\lceil C_q\log n\rceil\}=2$; in (II-a) the sets $U$ are subsets of a two-element set
  and Lemma HL needs A4 on at most two candidates; $\phi_n(M)$ is a minimum over the nonempty $U\supseteq S_0^{\mathcal C}$
  with at most $\min\{2,m_M\}$ elements. Lemma N2 and Proposition SH are instances with $|\mathcal C|=2$.
- **$S_0^{\mathcal C}=\emptyset$.** Then $\beta^{\mathcal C}=0$. (I-a): Lemma ID does not use the support. (I-b): the model
  $\emptyset$ is a superset of $T$ and contributes 0 in (5.1); every nonempty $S$ is treated in Steps 2–3, where (0.2)
  holds with $\beta^{\mathcal C}_S=0$. (II-a): Lemma D⁺ covers $|S_0^{\mathcal C}|=0$ (A2 allows $s_0=0$; [LS] Thm D); $U=S$,
  $|U|\le C_1M\le m_M$; if $S=\emptyset$ then $\delta=0$; the size clause reads $|S|\le C_1M$. (II-b): excluded by its
  hypothesis $1\le|S_0^{\mathcal C}|$, as note 6 says. Lemma N4(i) assumes $T\ne\emptyset$ (see F-1).
- **$|S_0^{\mathcal C}|=s_{\mathcal C}$.** Every bound uses $|T|\le s_{\mathcal C}$ only as an upper bound: $|U|\le2s_{\mathcal C}+C_1M$
  in C.6 Step 2; in C.7, $|T|\le q_n(1)$ holds because $s_{\mathcal C}<C_q$ and $T\subseteq\mathcal C$, $T\in\Omega$ because
  $n\ge2s_{\mathcal C}$ and the columns of $T$ are retained on $\mathcal E$, and (c), (e) carry the factor $s_{\mathcal C}$. Nothing degenerates at equality.
- **A data set with a constant response or fewer than two retained predictors.** By the signed convention the
  posterior probability of a bad event is 1 and $1-\Pi(S_0^{\mathcal C}\mid D)$ is 1. Part I: by Lemma SL(c) almost every
  path has a defined posterior from some $N_0(\omega)$ on, so such data sets do not affect the limits; in C.4 the
  inclusion is between quantities that are both 1 on them. (II-a): such data sets are inside the event of Lemma D⁺
  (C.6, derivation line 4), so they are counted in the bound $n^{-c_HM}$. (II-b): on them $\delta_n=1$ and (7.1) is
  trivial; they are counted in the $O_P(r_n)$ of the input; in Step 2 they have probability at most
  $5n^Ae^{-c_2n/L^4}$ (design event) plus 0 (constant response).
- **A data set with a defined posterior but a dropped candidate column.** The draw has $\beta_j=0$ there; Lemmas
  ID and HL are stated for arbitrary $(a,b,v)$, so C.4 and C.6 are unaffected. In C.5 and C.7 all columns of the
  models used are retained on the events used (Lemma SL(c); $\mathcal E$; in the remark after C.7 Step 2, the columns
  of $J$).
- **A defined posterior that gives the target no mass** (a target column dropped, or $|T|>K$). The conditional law
  given $S=T$ is used only when $\pi(T)>0$; otherwise $\delta_n=1$ bounds every tail and $R_n:=0$ (C.7 Step 1).
- **Target equal to the whole candidate set** ($T=\mathcal C$, possible when $|\mathcal C|\le s_{\mathcal C}$). $T\in\Omega$ as
  soon as $n\ge2|\mathcal C|$ and all columns of $T$ are retained (Lemma SL(c); the event $\mathcal E$); no model strictly
  contains $T$; nothing in C.5–C.7 uses a strict superset.
- **Empty target and empty fitted model in (II-a).** $\delta=0$, and Lemma HL still bounds the fitted intercept, the
  only remaining term of $E_x\Delta^2$. $s_{\mathcal C}=0$ is allowed.
- **General response law and the intercept.** Part I needs only A8; identity $E_x\Delta^2=(\hat a-\alpha_{\mathcal C}+m^\top\delta)^2+\|\delta\|_{\rm pr}^2$
  holds for any law of $x$ with second moments, with no likelihood assumption on the response.
- **Constants (O-6), reconciled.** $C_L=162L^2$, threshold $1/(29L^2)$ (Lemma HL: $810/841<1$, $\sqrt{25920}<162$), the
  factor 8 (Lemma V) and $n\ge4/\varphi^2$. $C_R=\{(24+32\bar\kappa)s_{\mathcal C}+4\bar\kappa\}/\varphi^2$ (C.7 (f)); the larger values
  $\{(24+32\bar\kappa)s_{\mathcal C}+16\bar\kappa\}/\varphi^2$ and $\{32(1+\bar\kappa)s_{\mathcal C}+8\bar\kappa\}/\varphi^2$ of the two round-1 drafts are
  also valid. $c_H$, $M_0$, $C_1$, $n_0(M)$ come from Lemma D⁺. None is sharp.
- **Numerical check of Proposition SH (not a proof step).** The script of Part H (the judge's script, re-run by me
  with the same seed; pure Python, about two seconds) draws the centred Gram matrix of $(x_1,x_2,\varepsilon)$ exactly
  (Wishart), computes the four model probabilities from (P1), and takes the median of $\Pi(1\in S\mid D)$ over 4000
  replications per cell, at $n=10^3,10^4,10^5,10^6$. My run reproduces the judge's table:

  | $C_\beta$ | simulated median | formula at $Z=0$ |
  |---|---|---|
  | 0.8 | 0.041, 0.019, 0.008, 0.004 | 0.038, 0.018, 0.008, 0.004 |
  | 1.2 | 0.175, 0.134, 0.093, 0.065 | 0.173, 0.131, 0.099, 0.074 |
  | 1.35 | 0.315, 0.287, 0.274, 0.227 | 0.316, 0.294, 0.273, 0.253 |

  "Formula at $Z=0$" is $o/(1+o)$ with $\log o=-\log3-\tfrac12\log n+\tfrac12C_\beta^2L_n$, the leading term of
  $\log\{\pi(\{1\})/\pi(\emptyset)\}\approx-\log3-\tfrac12\log n+\tfrac12(C_\beta\sqrt{L_n}+Z)^2$ in the proof. The medians
  decrease in $n$ in every row and agree with the formula. The convergence is logarithmic, slower as $C_\beta$
  approaches $\sqrt2$; the proposition is asymptotic.
- **Enumeration check of Lemma N5(d)** (same script, last lines). For $y=x_1+x_2+x_3+\sqrt{1+\tfrac12x_1x_2x_3}\,\xi$
  with Rademacher $x$: $\operatorname{Cov}(x,y)=(1,1,1)$, $\sigma^2_{\mathcal C}=1$ and $\Omega_{\mathcal C}=I_3$, by enumeration of the
  eight design points.
- **Numbers.** $(8\pm\sqrt{15})/7=0.5896,\ 1.6961$; $1/(1-e^{-1})=1.58198$; $512\times1.582=809.98$;
  $16\times1620=25920$, $\sqrt{25920}=160.997$; $\tfrac1{2\sqrt{2\pi}}\sqrt{2/0.45}=0.4206$.

## F. Open points

No change to a statement or an assumption is needed. The readings below are those ruled by the judge in round 1
("reading, not a change"); none alters what (I-a), (I-b), (II-a) or (II-b) claim.

- **F-1. Reading of note 4, first sentence.** "The multiplier $M_n$ must diverge because the conditional posterior
  itself has spread of order $n^{-1/2}$" is proved for a nonempty target (Lemma N4). If $S_0^{\mathcal C}=\emptyset$ the
  model $\emptyset$ carries no coefficient: under A8(a) and A8(b), Theorem 3(iii) gives $\Pi(\emptyset\mid D)\to1$ almost
  surely, so the display of (I-b) holds with every multiplier, even a bounded one (the coefficient vector of the
  empty model is zero for every draw). (I-b) is still true as stated.
  The sentence of note 4 is read as a statement about the class of laws the claim covers: a fixed multiplier fails
  for every law with a nonempty target (Lemma N4), which is every law in (II-b). The note is an explanation, not
  part of the claim.
- **F-2. Reading of note 5.** "with $\tilde x$ the centred candidates" is read as the centred candidates of the model
  $S$ on which the posterior sits: $\tilde x=\tilde x_S$. For $S=\mathcal C$ it is the display as printed; the full-matrix
  identity implies the identity for every model (Lemma N5(c)). The comparison is conditional on a fixed nonempty
  model $S\supseteq S_0^{\mathcal C}$, and the criterion for that model uses $\tilde x_S$. The identity for all candidates is
  equivalent to agreement for every such model at once ($S=\mathcal C$ included); agreement on one proper $S$ does not
  imply it. "A finite sandwich covariance needs A8(b)" is exact for $S=\mathcal C$ (Lemma N5(e)); for a proper model
  the condition is A8(b) on the coordinates of $S$. "The sampling variability of its centre has the sandwich form"
  is proved as an exact covariance of the leading term (Lemma N5(b)), so that no central limit theorem is needed.
- **F-3. Note 7** (not part of the statement) uses [PM] Lemma L, which the signed note names. No reading is needed
  (judge, round 1). Part I itself uses only the conclusions of Theorem 3 and [PM] Lemma M0, as ruled in phase 1
  (J1-6).
- **F-4. O-5 is settled** (both provers). Proposition SH proves that both models containing the weak predictor
  lose their mass, and hence the lower bound of note 3: the rate $\sqrt{\log n/n}$ of (II-a) cannot be improved for
  this posterior, and, for every choice of the constants with $s_{\mathcal C}\ge1$, the constant $C$ of the headline
  cannot be below 1. No minimax claim is made. The note's text is frozen; a text-only edit of its last sentence at
  sign-off is the signer's option (judge, round 1).
- **F-5. O-6 is settled** as far as the proof needs: all constants are re-derived and reconciled (Part E).
- **F-6. O-8 stays open** (HQ sign-off): the paper's sentence on A10 does not cover the $p=10^6$ runs. Nothing in
  this proof depends on it.
- **F-7. Dependence on Lemma D⁺.** (II-a) and the headline rest on the pinned lemma; Part I and (II-b) do not. If
  the pin changes (REVISIT line in the header), C.6 is the only section affected.
- **F-8. Not proved because not claimed.** An expectation form of (II-b) (O-7); a bound uniform over laws at one
  $n$ in (I-b), (II-b); any statement on credible sets.
- **F-9. Earlier open points.** O-1 is covered by HQ's acceptance of the pin, O-2 by the ledger pass, O-3 and O-4 by
  the signed statement; O-7 stays outside the statement.
- **F-10. Reading of §1.6, "informative".** The word is read in units of $\sigma_{\mathcal C}$, the units in which §1.1
  states both norms and in which note 1 says the statement must be read. The display of (II-a) carries
  $\sigma_{\mathcal C}$ and needs no reading.

## G. Citations used

**Literature.** No result from the literature is a step of the proof. The credibility citations of the assumptions
(records `phase1/round1/CITE_VERIFY.md` with its (A6) erratum, and `phase1/round2/CITE_VERIFY.md`) belong to the
ledger rows. **No new citation is introduced**, so nothing goes to the verifier. Two verified items are named for
interpretation only: Buja et al. (2019), *Statistical Science* 34, 523–544, DOI 10.1214/18-STS693,
Proposition 7 and (16)–(18), arXiv:1404.1578v4 p. 15 (the sandwich matrix of note 5 is their middle matrix);
Bühlmann and van de Geer (2015), *Electronic Journal of Statistics* 9, 1449–1473, DOI 10.1214/15-EJS1041,
arXiv:1503.06426v1, (A2) p. 4 and (A5)(b) p. 5 (the sufficient condition for A8(b) and the sparsity of the
projection; (A6) is a lower bound, finiteness from (A3) and (A7), per the erratum). No White paper is used.

**Examples.** The two-candidate example of note 3 is that of [LS] Cor M1(ii); the paper's
`Docs/Writing/paper_smcbvs/sections/05g_proof_M.tex` at `0fd2cb7c` also has it (Proposition SH does not use that
proof). The S1/S2 covariance structure: §2.3 of `phase1/PROPOSAL_FINAL.md` (`02_simulations.tex` at `0fd2cb7c`;
harness at `d97eecba`).

**Inputs from other theorems** (as locked at [LS] v1.1): Thm M(i) in C.4; Thm M(ii) in C.5; Cor M1(ii)(b) in C.7.

**Pinned lemma.** Lemma D⁺, source as quoted in C.6.

**Checked lemmas of the repository.** [SC] (`Dept/wave2/shared/L-SCORE.md`) (1)(a), (1)(c), (2)(c); [HL]
(`Dept/wave2/shared/L-HELL.md`) §4; [DES] (`Dept/wave2/shared/L-DES.md`, v1.1) §3; `Dept/wave2/shared/L-SCALE.md` §3
items 4–6; [PM] (`Dept/wave2/M/PROOF.md`) Lemma M0(a), (b), Lemma R-M1(a)–(d), and Lemma L for note 7; [PD]
(`Dept/wave2/D/PROOF.md`, v1.1) Lemma D-3.1(b). Pins: header.

**Classical results** (textbook; no assumption rests on them): Kolmogorov's strong law; the weak law; Markov's,
Chebyshev's, Cauchy–Schwarz's and Jensen's inequalities; moments of the inverse-gamma and $\chi^2$ laws, and the
$\chi^2$ laws of projections of Gaussian noise (Part D); the spectral theorem and Cauchy interlacing; the total
variation distance between two normal laws with the same covariance. Through [PM] Lemma L, note 7 also rests on the
Hartman–Wintner law of the iterated logarithm (already an input of Theorem 3(iii)).

## H. Script of the numerical check (pure Python 3; not a proof step)

The first part is the script of the appendix of `phase2/round1/JUDGE_RULINGS.md`, unchanged; the last lines add the
enumeration for Lemma N5(d). Output of my run (2026-12-06): the table of Part E, and
`Cov(x,y) = [1.0, 1.0, 1.0] | sigma^2 = 1.0 | Omega = [[1.0, 0.0, 0.0], [0.0, 1.0, 0.0], [0.0, 0.0, 1.0]]`.

```python
import itertools, math, random, statistics
random.seed(20261206)
a0 = b0 = 0.01
def wishart3(df):                       # Bartlett draw of Wishart(df, I_3)
    A = [[0.0]*3 for _ in range(3)]
    for i in range(3):
        A[i][i] = math.sqrt(random.gammavariate((df - i)/2.0, 2.0))
        for j in range(i): A[i][j] = random.gauss(0, 1)
    return [[sum(A[i][k]*A[j][k] for k in range(3)) for j in range(3)] for i in range(3)]
def post_incl(n, cb):                   # Pi(1 in S | D) from (P1)
    Ln = math.log(2*math.sqrt(n)); bn = cb*math.sqrt(Ln/n)
    W = wishart3(n-1)                   # centred Gram of (x1, x2, eps); y = bn*x1 + eps
    g11, g12, g22 = W[0][0], W[0][1], W[1][1]
    g1y = bn*W[0][0] + W[0][2]; g2y = bn*W[0][1] + W[1][2]
    gyy = bn*bn*W[0][0] + 2*bn*W[0][2] + W[2][2]
    m = n - 1.0; nu = a0 + n/2.0
    r12 = g12/math.sqrt(g11*g22); r1 = g1y/math.sqrt(g11*gyy); r2 = g2y/math.sqrt(g22*gyy)
    def lw1(r):
        H = (n+1)*m + 1; D = H/(m+1); Q = m - n*(m*r)**2/H
        return -math.log(3) - 0.5*math.log(D) - nu*math.log(2*b0 + Q)
    lw0 = -nu*math.log(2*b0 + m)
    h11 = (n+1)*m + 1; h12 = (n+1)*m*r12
    detH = h11*h11 - h12*h12; detG1 = (m+1)**2 - (m*r12)**2
    a, b = m*r1, m*r2
    quad = (h11*a*a - 2*h12*a*b + h11*b*b)/detH
    lw12 = -math.log(3) - 0.5*(math.log(detH) - math.log(detG1)) - nu*math.log(2*b0 + m - n*quad)
    l = [lw0, lw1(r1), lw1(r2), lw12]; mx = max(l); w = [math.exp(v - mx) for v in l]
    return (w[1] + w[3])/sum(w)
def formula(n, cb):                     # {1} against the empty model at Z = 0
    o = math.exp(-math.log(3) - 0.5*math.log(n) + 0.5*cb*cb*math.log(2*math.sqrt(n))); return o/(1+o)
for cb in (0.8, 1.2, 1.35):
    ns = (10**3, 10**4, 10**5, 10**6)
    print(cb, [round(statistics.median(post_incl(n, cb) for _ in range(4000)), 3) for n in ns],
          [round(formula(n, cb), 3) for n in ns])
# Lemma N5(d): y = x1+x2+x3 + sqrt(1 + x1 x2 x3/2) xi, x Rademacher, xi standard normal
cxy = [0.0]*3; Om = [[0.0]*3 for _ in range(3)]; s2 = 0.0
for xs in itertools.product([-1, 1], repeat=3):
    cv = 1 + 0.5*xs[0]*xs[1]*xs[2]      # E(u^2 | x)
    s2 += cv/8.0
    for i in range(3):
        cxy[i] += xs[i]*sum(xs)/8.0     # Cov(x_i, y) = E[x_i (x1+x2+x3)]
        for j in range(3): Om[i][j] += xs[i]*xs[j]*cv/8.0
print('Cov(x,y) =', cxy, '| sigma^2 =', s2, '| Omega =', Om)
```
