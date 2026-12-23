# B1, phase 1, round 3 — MERGED (Prover-F, from round-3 DRAFT_F and DRAFT_A)

**Item:** B1, Corollary 2 (Cor M1, many candidates, $p\le n^A$) without the Gaussian residual A9′.
**Owner's choice (2026-12-06): OPTION A, Parts I + II, with $\varkappa$ FIXED in (R2)** (rows L-30, L-31). No part is
dropped. Part II uses L-32 and L-33. The $\varkappa=1$ alternative is not used.
**Base:** `round2/MERGED.md`; package `round2/PACKAGE.md`; rulings `round2/JUDGE_RULINGS.md` (J2-1, J2-2, J2-3; N2-1 …
N2-4); ledger on main (L-28 … L-33, L-29, L-10, Note 3 on L-07). [LS] = `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` v1.1.
**Status.** A proposal with proof sketches at phase-1 level; the remaining line checks are listed in §6.4. No experiment
was run. Citations carry the verifier's records (`round1/CITE_VERIFY.md`, `round2/CITE_VERIFY.md`); this round adds no
citation.
**Marks.** "[Part I only]" on a heading means the section serves Part I only. Under Option A nothing is removed.

## Round-3 changes

| Ruling | Revision | Location |
|---|---|---|
| J2-1 | Part II assumes **(FG-0) or (FJ)**, with the judge's sentences word for word. (FG-0) is printed as ledger row L-32. The three cell probabilities and $C_0$ control the constants for (FG-0); the derivation "(FG-0) implies (FG)" states $a_0$, the bound on $V$ and $c_0$. The wider (FG), with E3 and unequal conditional variance, is only the definition behind the family proposition and the new Remark (5c). (FG-fixed) is deleted. The family routes are the passed ledger tests; the Theorem 2 records that were "to be confirmed" are not used as support. Plain English, case (1): the judge's text. | §§0, 1.2, 2.3–2.4, 3, 4.1, 5.2, 5.4, 6.1–6.2, 6.5 |
| J2-2 | The last plain-English sentence of Part II is the judge's exact text. | §3 |
| J2-3 | The sentence for the paper and E5b carry the premises of Lemma R1, in the judge's wording; the dense example passes the variance test and fails (R1). | §§2.2, 4.1 |
| N2-1 – N2-4 | The nesting claim and the fixed-law alternative are removed. The local-departure sentence and the reference case (E1) are added. In §3 the cap is written $\min\{p,\lfloor n/2\rfloor\}$ and $K$ is the constant of (R1). L-28 – L-33 are reproduced word for word in §§2.1–2.3, with the ledger pointer outside the row text. | §§2–4 |
| J2-1, point 7 (permitted, not required) | **A separable proposal, §7:** a third family (FG-H), jointly Gaussian candidates with an omitted factor independent of them. The corollary of §§0–6 does not contain it. §7 has its exact row text, derivation, route, and the exact substitutions to make if it is accepted. | §7 only |

## Merge notes

1. **Choice: a unified version on Prover-A's text.** The two round-3 drafts agree on every required fix. A's draft
   applies J2-1 … J2-3 and the nitpicks with the judge's sentences word for word and prints the six passed tests in
   §6.2; it is the text of §§0–6 here. From F's draft: the header, one (FG-0) instance in §4.1, the explicit lower bound
   $c_0\ge\operatorname{Var}(W)/2$ in §2.3, and §7.
2. **The one difference: (FG-H).** F submitted the optional second sub-family; A did not. It is kept **outside** the
   corollary, in §7. F's round-3 draft had it inside the statement with a reversion list; here the direction is
   reversed so that rejecting it requires no edit at all: §§0–6 are the statement without it, and §7.5 is the same
   list read the other way (the exact substitutions if it is accepted).
3. **Does A's text conflict with (FG-H)? No.** Every sentence of §§0–6 stays true if (FG-H) is accepted. Three of
   them would then be incomplete rather than wrong, and §7.5 replaces them: Remark (5c) ("only its sub-family (FG-0)
   has a credibility record … and the omitted binary predictor of E3"), the E3 cell of §4.1 ("as a remark"), and the
   "not covered by this row: … an omitted discrete factor" clause of L-32's test, which is about that row and stays.
   (FG-H) uses the same family proposition through "(FG-H) implies (FG)" with $k=0$, so no proof step of §5 changes.
4. **Earlier merge notes.** (a) is settled by the ruling: the row is (FG-0), (FG) is a remark. (b), (c) are in the
   ledger: L-29's test lists L-01, L-02, L-04, L-06, L-10.

Provenance (unchanged from round 1): Part II, its families and the bounded counterexample come from Prover-A's
drafts; (R1), (R2), Part I and the map of uses come from Prover-F's drafts.

---

## 0. Result in brief

1. A9′ is used in three ways (§1): tails and concentration; the exact constant of the null scores; and the identity
   $E[m_b(S)/f_0]=1$, which controls every model size up to $n/2$ with no design condition.
2. **Part I [Part I only].** Under (R1) and (R2), for any law of the response whose best linear predictor from the
   candidates is sparse (A10) and has a bounded signal-to-noise ratio (A6), and, for exact selection, strong
   coefficients, the **size-capped posterior** behaves as in Corollary 2, at the rate
   $r_{n,\varkappa}=p^{\varkappa-1}\sqrt{(\log n)^\varkappa/n}$ ($=r_n$ at $\varkappa=1$). The size-capped posterior is
   that of the same method run with a model-size cap $\bar m_n\le c_w\log n$. Part I does not cover the method's own
   inclusion probabilities, HPM or MPM.
3. **Part II.** For two families Corollary 2 holds for the method's posterior (rate $r_n$, same constants in (ii), polynomial bounds in (i)). In **(FG-0)** one three-level candidate allows a nonlinear response mean, with the remaining candidates and response jointly Gaussian given its level, common covariance, affine means for the remaining candidates, and the range bound in L-32. In **(FJ)** the candidates are jointly Gaussian and the independent standardised residual has a fixed bounded density and bounded support.
4. Open: the method's posterior for a general sub-Gaussian residual on a general design. The missing step is a bound
   on the model size without the Gaussian identity. No proof, no counterexample.
5. The owner selected Option A with fixed $\varkappa$ and the enlarged floor in L-31 (§6.1). A third family for Part II is proposed separately in §7; items 1–4 do not include it.

---

## 1. What the Gaussian residual does in the current proof

Cor M1 has no proof of its own: `wave2/M/PROOF.md` §8.1, Lemma R-M1(a) (l.381–382; proof l.395) makes the candidate
problem an A1 instance, and §8.2 (l.416–425) applies Thm D and Thm S verbatim. X = `Wave3/W3-DIST/lemmas/X.md`;
DIST12 = `…/DIST12.md`; P1, P3 = `Wave3/W3-T03ACC/sources/P1/PROOF_v3.tex`, `…/P3/PROOF_v2.tex`; T03R =
`…/W1-T03R/PROOF.md`. Lines marked [A] are Prover-A's references, not re-read by me. (The judge did not check these
line references.)

### 1.1 Every use, with location

| # | Gaussian fact | Where | Role |
|---|---|---|---|
| U1 | A9′ = A1 for the candidate data | M §8.1 l.381–382, 395 | the reduction |
| U2 | $\varepsilon\perp X$: the noise is $N(0,\sigma^2I)$ given the design | DIST12 l.13–15, 53–55, 95–96; S Step 2 l.129–131, Step 3 l.141–143; `shared/L-RAND.md` l.34, 79–84 | every noise event is computed given $X$; Fubini |
| U3 | **$E_0[m^c_b(S)/f_0(y_c)]=1$**: the data density is the Gaussian $f_0$ | P1 `lem:num` l.317–322; X §4 l.143; T03R T02(i♯) l.93; P1 `thm:T02i` l.367 | mass of all models with $|S|>m$ up to $K=\min(p,\lfloor n/2\rfloor)$, no design condition |
| U4 | $E\exp(z^\top Az/2)=\det(I-A)^{-1/2}$ | X (F4) l.30, §3 l.108–109; `W3-DIST/work/C_size/V.md` l.93–102 [A] | fractional moment of Bayes factors, sizes in $(d_t,m_n(t)]$ |
| U5 | exact $\chi^2_{|J|}$ law of $\|(P_{S_0\cup J}-P_{S_0})e\|^2/\sigma^2$; $E[e^{\chi^2_d/2}\mathbf 1\{\chi^2_d\le\tau\}]=(\tau/2)^{d/2}/\Gamma(d/2+1)$ | T03R (B1) l.139, (C2) l.174, (C5) l.183–185; P3 `lem:chi`(b) l.158, `prop:sup`(b) l.271–275; P1 l.139–150, 393–413, 435–459 [A] | superset sum; the rate $r_n$ |
| U6 | $\chi^2$ concentration of $\|e\|^2$, $\max_T\|P_Te\|^2$, $N_S$ | X (N1), (N2) l.83–84, 88–89; P3 (G1), (G2), (G4) l.176–179, 187–194 | good events; constants free |
| U7 | Gaussian linear forms given $X$ | X (F3), (N3) l.29, 85, 90 | cross term noise × unexplained signal |
| U8 | $\sqrt n\,\bar\varepsilon/\sigma\sim N(0,1)$ | DIST12 l.40 | intercept event |
| U9 | $E'\sim\chi^2_{n-1}$, its variance, symmetry of $\varepsilon$ | P1 `thm:T01iii` l.235–250; `lem:den` l.359 | scale event; mean of $\Lambda_n$ |
| U10 | the noise has a density, so $P(y\text{ constant})=0$ | D l.269–273; S l.124–125; `shared/L-SCALE.md` l.109 | proof domain |
| U11 | $\alpha_{\mathcal C}+x_{\mathcal C}^\top\beta^{\mathcal C}=E[y\mid x_{\mathcal C}]$ | M R-M1(e) l.402–405 | inheritance of the candidate A6 |

**Not uses of the truth's law:** the conditional laws of posterior draws (X §6 l.163–168); L-HELL (two working Gaussian
laws; `shared/L-HELL.md` l.37–60 [A]); (H-id); Lemma T; L-SCALE; L-DES; L-FLOOR; Lemma V(a); `lem:spec`; `lem:prior`;
the lower bound of `lem:den`. U11 is not needed: A6 is inherited by minimisation over nested linear spaces and
orthogonality.

### 1.2 The owner's five properties

| Property | Used through | Verdict |
|---|---|---|
| Independence from the candidates | U2, U3 | Not needed for the sparse statistics: the posterior sees the noise through $\|e\|^2$, $\bar\varepsilon$ and score sums $X_T^\top e$, and $E(\zeta_j\varepsilon_{\mathcal C})=0$ by projection (Part I). In Part II the reference has this independence. (FJ) assumes it, while (FG-0) allows the residual mean to depend on the three-level candidate |
| Linear conditional mean | U2/U7 only | Not needed: (N3) follows from (N2); family (FG-0) allows a nonlinear conditional mean. A10 then restricts the law (§4.3) |
| Equal variance | U4, U5: the scale of null scores is exactly $\sigma^2$ | Needed in a weak form. With many inflated null directions the bound is $A(\varkappa-1)<\frac12$; in the strict case $A(\varkappa-1)>\frac12$ exact selection fails (G-c; A's example). Inflation along a fixed number of directions is harmless in the wider family (FG), Remark (5c) |
| Exact $\chi^2$ and $F$ laws | U5 ($\chi^2$); $F$ never | Not needed: only an upper bound with the right leading constant (Lemma SC), or a transfer of the final events |
| Concentration of quadratic forms | U6 | Replaceable by rowwise Bernstein and Lemma SC. Hanson–Wright needs independent coordinates and a fixed matrix, so it applies only when the residual is independent of the candidates |
| Anything else | U3; U9; U10 | U9, U10: replaceable by events. **U3 is not replaced here; whether (R1)–(R2) control the model size of $\Pi$ is open (no proof, no counterexample).** Part II inherits U3 through the reference; Part I avoids it by capping the model size |

---

## 2. Mechanisms and assumptions

Notation of [LS] for $\mathcal C=\mathcal C_n$, $p=|\mathcal C|$: $(\alpha_{\mathcal C},\beta^{\mathcal C})$,
$\sigma^2_{\mathcal C}$, $\varepsilon_{\mathcal C}$, $S_0^{\mathcal C}$, $f_0$, $\zeta_j=(x_j-Ex_j)/\operatorname{sd}(x_j)$,
$U:=\varepsilon_{\mathcal C}/\sigma_{\mathcal C}$. $E\varepsilon_{\mathcal C}=0$ and $E(\zeta_j\varepsilon_{\mathcal C})=0$ hold by
definition.

### 2.1 A9″ — tag: NEW (ledger L-28, passed)

**A9″ (Candidate projection framework).** For a candidate set $\mathcal C=\mathcal C_n$ that is fixed before the data are seen, the pairs $(x_{\mathcal C,i},y_i)$ are i.i.d., $Ey^2<\infty$, $E\lVert x_{\mathcal C}\rVert^2<\infty$, $\operatorname{Var}(x_{\mathcal C})$ is nonsingular, and $\sigma^2_{\mathcal C}>0$.

L-09 (A9′) keeps its text; it is retired by a ruling when Corollary 2G is signed.

### 2.2 Primitive conditions of Part I — tags: NEW **[Part I only]**

Ledger L-29.

**(R1) Sub-Gaussian residual.** There is a fixed $K\ge1$ with $E\exp(t\,\varepsilon_{\mathcal C}/\sigma_{\mathcal C})\le\exp(K^2t^2/2)$ for every $t\in\mathbb R$.

*Plain English:* what the candidates leave unexplained has tails no heavier than a normal law, up to the factor $K$.

*Record.* Route L (Literature), same form: item 12 (Gao, van der Vaart and Zhou 2020, noise condition (6)), with the
verifier's differences (fixed design; known noise level; a prior constant above a threshold that depends on the
sub-Gaussianity number). Item 10 is with the owner and is supporting only. Items 9 and 11 are not support. No
Fundamental route is claimed.

**Lemma R1 (in the omitted-predictor setting (R1) is not an extra assumption).** Assume the full model A1, with A2, A4
and A6, and the candidate A10. Then, for $n$ beyond the A4 onset, (R1) holds with $K^2\le3(1+2L^2\bar\kappa)$.
*Proof.* Centred, $\varepsilon_{\mathcal C}=\varepsilon+(x-Ex)^\top\beta^*-(x_{\mathcal C}-Ex_{\mathcal C})^\top\beta^{\mathcal C}$.
The first term has $Ee^{t\varepsilon}=e^{\sigma_*^2t^2/2}$ (A1). The second is a combination of at most $s$ predictors
(A2), so by A4 its moment generating function is at most $\exp\{L^2t^2\operatorname{Var}(x^\top\beta^*)/2\}$, and
$\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\sigma_*^2$ (A6). The third is a combination of at most $s_{\mathcal C}$
candidates (A10), so A4 applies, and
$\operatorname{Var}(x_{\mathcal C}^\top\beta^{\mathcal C})=\operatorname{Var}(y)-\sigma^2_{\mathcal C}\le\operatorname{Var}(y)-\sigma_*^2=\operatorname{Var}(x^\top\beta^*)$
(orthogonality, and $\sigma^2_{\mathcal C}\ge\sigma_*^2$ by minimisation over nested linear spaces). Hölder's inequality
with three factors gives
$E\exp(t\varepsilon_{\mathcal C})\le\exp\{\tfrac{9t^2}{2}\cdot\tfrac13(\sigma_*^2+2L^2\bar\kappa\sigma_*^2)\}=\exp\{3(1+2L^2\bar\kappa)\sigma_*^2t^2/2\}$.
Replace $t$ by $t/\sigma_{\mathcal C}$ and use $\sigma_*\le\sigma_{\mathcal C}$. $\square$
*A2 cannot be left out* (Prover-A's example; a sketch). A4 covers only directions with at most $c\log n$ nonzero
entries, so the lemma needs the full signal to be such a direction, which A2 gives. Take $m=n^2$ omitted predictors
$x_j=Z_j+H_n/\sqrt m$, with $Z_j$ i.i.d. $N(0,1)$ and an independent $H_n=\pm\sqrt n$ with probability $1/(2n)$ each and
$0$ otherwise; all omitted slopes equal to $1/\sqrt m$; two independent normal candidates; independent $N(0,1)$ noise.
Then A1 holds, the signal is $N(0,1)+H_n$ with variance 2 (A6), the candidate projection is zero (A10 with
$s_{\mathcal C}=0$), and A4 holds: for $w$ with $d\le c\log n$ nonzero entries the common component of $w^\top x$ is
bounded by $\sqrt{nd/m}\,\lVert w\rVert=\sqrt{d/n}\,\lVert w\rVert$. But the signal has $n^2$ nonzero slopes, and the
standardised residual is of order $\sqrt n$ with probability of order $1/n$, so no fixed $K$ serves. Hence the test of
L-29 must list L-02 with L-01, L-04, L-06 and L-10.
*General form.* If $(y-Ey)/\operatorname{sd}(y)$ is sub-Gaussian with a fixed constant $K_y$, then under the candidate A4,
A6, A10, (R1) holds with $K^2\le2\{K_y^2(1+\bar\kappa)+L^2\bar\kappa\}$ (Hölder with two factors;
$\operatorname{Var}(y)\le(1+\bar\kappa)\sigma^2_{\mathcal C}$).
*Sentence for the paper:* in the omitted-predictor setting with a sparse full model (A1, A2, A4, A6) and a sparse projection (A10), (R1) is not an extra assumption. With a dense full signal it can fail (example above).

Ledger L-30, fixed $\varkappa$.

**(R2) Bounded score variance.** There is a fixed $\varkappa$ with $1\le\varkappa<1+1/(2A)$ such that, for every fixed $c>0$, there is $n_c$ with $E[(w^\top\zeta_{\mathcal C})^2\varepsilon_{\mathcal C}^2]\le\varkappa\,\sigma^2_{\mathcal C}\operatorname{Var}(w^\top\zeta_{\mathcal C})$ for all $n\ge n_c$ and every $w$ supported on at most $c\log n$ candidates.

*Plain English:* along every combination of a few candidates, the squared residual is on average at most $\varkappa$
times its overall mean, and $\varkappa$ must be below $1.5$ when $p\le n$, below $1.25$ when $p\le n^2$, and closer to 1
the more candidates there are. $\varkappa=1$ if the residual is independent of the candidates or
$E[\varepsilon_{\mathcal C}^2\mid x_{\mathcal C}]=\sigma^2_{\mathcal C}$. With a nonlinear conditional mean the squared lack of fit
is part of $\varepsilon_{\mathcal C}^2$ (item 5: $m^2=\sigma^2+\eta^2$), so nonlinearity and unequal variance spend the same
budget. Without the bound on $\varkappa$ the display says nothing: A4 and (R1) already give it with some
$\varkappa\le CL^2K^2$ (Cauchy–Schwarz). The assumption is the bound.

*Record.* Route L (Literature): item 5 (Buja et al. 2019, Definition 11.4 and Lemma 11.4: the ratio of asymptotic
variances for one adjusted coordinate, so weaker than (R2)) and item 11 (Rossell 2022, Proposition 7: the largest
eigenvalue of the variance-inflation matrix enters as the power $1/\bar\lambda_{tm}$; Gaussian errors, fixed design,
known covariance). Item 8 is supporting. Items 6, 7 are unreachable and not part of the route. No Fundamental route is
claimed. *Necessity:* the threshold is shown necessary for exact selection, part (ii)(b), only, and only in the strict
case $A(\varkappa-1)>\frac12$: G-c (`Dept/a6_snr/gauss/COUNTEREXAMPLE_CHECK.md`, line-checked) and A's example (a sketch,
§4.2). The boundary $A(\varkappa-1)=\frac12$, part (i), and individual designs are open.

Ledger L-31 (NEW, Part I(ii)).

**A7′$^\varkappa$(a) (Small-set floor on the enlarged window).** A7′(a) with $j_0$ replaced by $j_0^\varkappa:=\lceil(2A+1)s_0/\{1-2A(\varkappa-1)\}\rceil+1$.

### 2.3 Family hypotheses of Part II — tags: NEW

**(FG-0) Gaussian candidates and response given one three-level covariate.** One candidate $W$ takes the values $-1,0,1$ with fixed positive probabilities. The other candidates form a block $X_G$. Given $W$, $(X_G,y)$ is jointly Gaussian with a positive-definite covariance common to the three cells, $E[X_G\mid W]=b_0+b_1W$, and $E[y\mid W]=m(W)$ with $\{\max m-\min m\}/\tau\le C_0$ for a fixed $C_0$, where $\tau^2$ is the conditional variance of $y$ given $(W,X_G)$.

Ledger L-32 (E6).

**(FG) Gaussian-innovation candidates with a Gaussian-smoothed residual.** Definition for the family proposition and Remark (5c). There are a fixed integer $k\ge0$ and fixed constants $C_0<\infty$, $c_0>0$, $a_0\in(0,1]$, none depending on $n$, such that for every $n$ the rows $(W_i,V_i,z_i,e_i)$, $i\le n$, are i.i.d. and:
- *Design.* $x_{\mathcal C,i}=B_n^\top w_i+L_n^\top z_i$, where $w_i=(1,W_i^\top)^\top$, $W_i\in\mathbb R^k$ with
  $\lVert W_i\rVert\le C_0$ and $\lambda_{\min}E[ww^\top]\ge c_0$; $z_i$ has i.i.d. $N(0,1)$ entries and is independent of
  $(W_i,V_i,e_i)$; $B_n$, $L_n$ are deterministic matrices.
- *Residual.* $U_i=V_i+a_n\,e_i$, where $\lvert V_i\rvert\le C_0$ and $V_i$ may depend on $W_i$; $e_i\sim N(0,1)$ is
  independent of $(W_i,V_i,z_i)$; $a_n\ge a_0$; $E[wU]=0$ and $EU^2=1$.

The joint law of $(W,V)$ may change with $n$ within these bounds. The condition is on the **projection residual** $U$.
When a hidden factor shifts both the candidates and the response, independence of the response's Gaussian part from the candidates' innovation requires a separate check. V-E6, claim 1, covers the observed-cell Gaussian form only.

*(FG-0) implies (FG).* Write $\pi_t=P(W=t)>0$ for $t=-1,0,1$ and $\pi_{\min}=\min_t\pi_t$. Common Gaussian covariance in the three cells gives
$$X_G=b_0+b_1 W+LZ,\qquad y=m(W)+d^\top(X_G-b_0-b_1 W)+\tau e,$$
where $Z$ and $e$ are independent standard Gaussians independent of $W$. Indeed the within-cell regression coefficient $d$ and conditional variance $\tau^2$ depend only on the common covariance, and the whitened innovations have the same joint law in each cell. The candidate $W$ uses only the $w=(1,W)^\top$ block in (FG).

Let $h=m-\operatorname{proj}_{(1,W)}m$. Since $E[wh(W)]=0$ and $E[X_G\mid W]$ is affine, $h(W)$ is orthogonal to every candidate. Subtracting $h(W)+\tau e$ from $y$ leaves a linear combination of the intercept and the candidates. Thus $\varepsilon_{\mathcal C}=h(W)+\tau e$ and $\sigma_{\mathcal C}^2=\tau^2+Eh^2$. The conditional variance is $\tau^2$ and the conditional mean is $h(W)$, which is nonlinear unless $m$ is affine. In the affine case $h=0$.

Compare the projection with the constant halfway between $\min m$ and $\max m$. Then $Eh^2\le(\max m-\min m)^2/4\le C_0^2\tau^2/4$, and $\pi_{\min}\max_t |h(t)|^2\le Eh^2$. Consequently $a_n=\tau/\sigma_{\mathcal C}\ge a_0=(1+C_0^2/4)^{-1/2}$ and $|V|=|h(W)|/\sigma_{\mathcal C}\le C_0/(2\sqrt{\pi_{\min}})$. Take the common upper bound for $|W|,|V|$ in (FG) to be $\max\{1,C_0/(2\sqrt{\pi_{\min}})\}$. For the floor take $c_0=\lambda_{\min}(\sum_{t=-1}^1\pi_t(1,t)^\top(1,t))>0$, since the three positive cells span $\mathbb R^2$ (explicitly $c_0\ge\det/\operatorname{trace}\ge\operatorname{Var}(W)/2$). Finally $E[wU]=0$ and $EU^2=1$. The bounds depend only on the three probabilities and $C_0$, even if the admissible cell means and covariance vary with $n$.

*The wider family in Remark (5c):* the candidates are linear in a few bounded covariates plus independent normal variation; what the
candidates leave unexplained depends on them only through those few covariates (its mean, variance and shape may all
do so) and contains an independent normal part. Unequal variance driven by a Gaussian candidate is not covered.
$k=0$ is jointly Gaussian candidates with an independent residual "bounded plus normal". Under the full model A1 the
form is $a=\sigma_*/\sigma_{\mathcal C}$ and $V$ = the standardised part of the omitted signal that the candidates do not
explain linearly.

**(FJ) Jointly Gaussian candidates with an independent bounded residual.** The candidate rows are $N(m_n,\Sigma_n)$ with $\Sigma_n$ nonsingular. $\varepsilon_{\mathcal C}/\sigma_{\mathcal C}$ is independent of $x_{\mathcal C}$, and its law does not depend on $n$: it has mean 0, variance 1, a bounded density, bounded support, and a nonsingular covariance matrix of $(U,U^2)$, $U=\varepsilon_{\mathcal C}/\sigma_{\mathcal C}$.

Ledger L-33 (E7). Nonsingularity of the covariance of $(U,U^2)$ follows from the density and is used in §5.2.

*Plain English:* normal candidates with any admissible covariance; an unexplained part that is independent of them and
has a fixed bounded law with a density, for example uniform. No normal part is needed in it. A standardised $t_3$
residual has a bounded density and is **not** covered.

**Comparison inequality (K) — internal, no ledger row.** Let $G_n$ be the reference experiment: $x_i$ i.i.d. from
$P_{x_{\mathcal C}}$ and $y_i^G=\alpha_{\mathcal C}+x_i^\top\beta^{\mathcal C}+\sigma_{\mathcal C}g_i$, $g_i$ i.i.d. $N(0,1)$ independent
of the $x_i$. Let $H_n=n^{-1}[\mathbf 1,X,y]^\top[\mathbf 1,X,y]$, with law $P_n^H$ under the data and $G_n^H$ under $G_n$.
(K) holds if there are fixed $C_K,c_K>0$ and $\gamma\in(0,1]$ with
$$P_n^H(B)\le C_K\,G_n^H(B)^\gamma+C_K\,e^{-c_Kn}\qquad\text{for every measurable }B\text{ and all large }n .$$
- **Transfer lemma.** Under A9″, A10 and the candidate A3–A6 (and A7′ for (ii)), (K) implies Part II(i) in its
  polynomial form with any $\eta<\gamma$, and Part II(ii) (§5.1).
- **Family proposition.** (FG) and (FJ) each imply (K), with constants that depend only on $(k,C_0,c_0,a_0)$, or on
  the law of $U$ (§5.2).
- Round 1 used two conditions, a qualitative comparison and a polynomial one. The polynomial one does not imply the
  qualitative one (condition the reference law on a set of reference mass $1/\log n$, or mix it with that conditioned
  law). With the single inequality (K) the distinction disappears.

*Where (K) holds and fails.* It holds under (FG-0) and (FJ), in the wider (FG) of Remark (5c) and for the local departures of Remark (5a). It fails for jointly Gaussian candidates with a fixed independent lattice residual, and for independent sign designs with $p\ge 2n$ and a fixed independent standardised residual with $EU^4\ne3$ (§2.4). Elsewhere it is not known.

*Routes for the family rows* (§6.2, §6.5).

- **(FG-0), L-32.** Route L (Literature), same form, narrower: an instance, with one discrete variable, of the conditional Gaussian model of Lee and Hastie (2015), §2, eqs. (4)–(5), arXiv:1205.5012v3 p. 4 ('the continuous variables conditioned on the discrete are multivariate Gaussian with common covariance, but with means that depend on the value of the discrete variables'). Ours, not the paper's: the three levels entered as one numeric candidate, the fixed cell probabilities, the affine cell means of the other candidates, and the bound on the range of $m$ in units of $\tau$. The paper is about structure learning; it supports that the model class is standard, not any statement about posteriors. Derived in the theorem file (§2.3): the projection residual is $h(W)+\tau e$, with $e$ standard normal and independent of the candidates; its conditional variance is constant and its mean is nonlinear in $W$ unless $m$ is affine. Not covered by this row: unequal conditional variance, an omitted discrete factor, a covariate that is not a candidate.
- **(FJ), L-33.** Route L (Literature), implied by a verified stronger condition: the model of Yi and Neykov (2024) with a Gaussian design, arXiv:2108.07630v3 p. 1 ('$\varepsilon\sim U([-a,a])$ … we will additionally assume that $\varepsilon$ is independent of $x$') and Example 2.10, p. 9 ('Suppose $x\sim N(0,\Sigma)$, where $\Sigma$ has smallest eigenvalue $\lambda_{\min}>0$'), satisfies (FJ): for every $a$ the standardised residual is uniform on $[-\sqrt3,\sqrt3]$, with density $1/(2\sqrt3)$ and $\operatorname{Cov}(U,U^2)=\operatorname{diag}(1,\tfrac45)$ (derived). Supporting, same source, p. 2: their proofs extend to 'continuous, symmetric, bounded noise'. Differences: (FJ) asks a bounded density and no symmetry, and allows a mean vector and an intercept. The paper concerns a non-Bayesian estimator and gives no comparison of laws. Known limit: a bounded density without bounded support is not enough (standardised $t_3$; theorem file, §4.2).

The proofs of (K) in §5.2 are internal to this proposal.

### 2.4 How Part I and Part II relate (settled in round 1; examples corrected)

- **A comparison does not imply (R1).** In Remark (5b), relax bounded $V$ in the wider family of Remark (5c) to a fourth-moment bound (e.g.
  a fixed Student variable with five degrees of freedom, plus the independent Gaussian component and rescaled to unit variance). For this example the qualitative comparison holds and (R1) fails.
- **(K) does not imply the bound of (R2).** In the wider (FG) of Remark (5c), take $k=1$, $P(W=1)=P(W=-1)=q/2$, $P(W=0)=1-q$, one candidate equal
  to $W$, and $U=c\,\lvert W\rvert\,\xi+a\,e$ with $\xi$ an independent sign and $c^2q+a^2=1$. Then $EU=E[WU]=0$,
  $E[ww^\top]=\operatorname{diag}(1,q)$, and in the direction of $W$ the ratio of (R2) is $c^2+a^2=1+(1-a^2)(1-q)/q$:
  $2.5$ at $q=\frac14$, $a^2=\frac12$. (K) holds. There is no contradiction with G-c: here the inflated score is one
  shared variable of order one; in G-c and in A's counterexample the scores of the $p$ null candidates are inflated and
  conditionally independent given the shared row quantities.
- **(R1)–(R2) do not imply (K).** (1) A fixed independent lattice residual, even with jointly Gaussian candidates:
  the sum of the residuals lies in a countable set with probability one, and that set has reference probability zero;
  the sum is a function of $H_n$ and the fixed $(\alpha,\beta,\sigma)$. (For a Rademacher residual, also
  $\lVert U\rVert^2=n$ exactly.) These are failures of the transfer device; they do not show that the posterior
  misbehaves. (2) i.i.d. sign designs with $p\ge2n$ and an independent residual with a fixed law,
  $EU^4<\infty$, $EU^4\ne3$. Sketch: $H_n$ fixes $[\mathbf 1,X,y]$ up to a left orthogonal $Q$; if $QX$ is a sign
  matrix its rows are sign vectors in the row space of $X$, which with probability tending to one are $\pm$ the rows
  (item 14, verified); $Q\mathbf 1=\mathbf 1$ makes $Q$ a permutation; so the multiset $\{U_i\}$ is a function of $H_n$
  and $\{\lvert n^{-1}\sum U_i^4-3\rvert>\frac12\lvert EU^4-3\rvert\}$ separates the two laws. (If $EU^4=\infty$, use the
  threshold 1.)
- **(K) gives the size control** of §2.5. The reference satisfies A1, A10 and the candidate A3–A6, so (SZ) holds
  under it; the event is a function of $H_n$.
- **A's counterexample fits the threshold.** $p=n$, $x_j=2BZ_j$ ($j\ge2$), $B\sim$ Bernoulli$(\frac14)$, $u=h(B)e$,
  $h(1)=\sqrt3$, $h(0)=1/\sqrt3$, $e$ a sign: $E[x_j^2u^2]=3$, so $\varkappa=3$ and $A(\varkappa-1)=2>\frac12$. Predicted
  log odds of the best one-predictor overfit: $\{A(\varkappa-1)-\frac12\}\log n=\frac32\log n$; A obtains
  $n^{3/2+o_P(1)}$. A small $K$ does not help: the variance ratio decides.

### 2.5 Size control — bridge remarks, not assumptions **[Part I only]**

Two statements, two names.
- **(SZ).** There is a fixed $C_{\rm sz}\ge1$ such that, for every fixed $M\ge1$ and all $n\ge n_{\rm sz}(M)$,
  $P^*[\Pi\{\lvert S\rvert>C_{\rm sz}M\log n\mid D_n^{\mathcal C}\}>n^{-M}]\le n^{-M}$.
- **(SZ-P).** For every fixed $M\ge1$, $P^*[\Pi\{\lvert S\rvert>C_{\rm sz}M\log n\mid D_n^{\mathcal C}\}>n^{-M}]\to0$.

(SZ) holds under A9′ (X §4; T02(i♯)) and under (K), with $C_{\rm sz}/\eta$ in place of $C_{\rm sz}$ for any $\eta<\gamma$
(use the reference bound at $M/\eta$ and enlarge the cutoff from $n^{-M/\eta}$ to $n^{-M}$). (SZ-P) is all that a
qualitative comparison gives.

*Bridge.* For every event $B$, $\Pi(B)\le\Pi^w(B)+\Pi(\lvert S\rvert>\bar m_n)$. To use it one needs
$\bar m_n\ge C_{\rm sz}M'\log n$, hence $c_w\ge C_{\rm sz}M'$, with $M'$ set by the wanted exponent ($M'=\max\{1,c_HM\}$
in (i), $M'=1$ in (ii)). (SZ) carries I(i) and I(ii) to $\Pi$. (SZ-P) carries the $O_P$ statements and I(i) in
probability only. Neither is proposed as an assumption, and neither is known under (R1)–(R2) alone.

*Near A9′ (a remark; sketch).* Let $\varepsilon_{\mathcal C}=g+\eta$ with $g\sim N(0,\sigma_g^2)$ independent of
$(x_{\mathcal C},\eta)$, $\sigma_g^2/\sigma^2_{\mathcal C}\ge a_0^2>0$, $\eta/\operatorname{sd}(\eta)$ sub-Gaussian with a fixed
constant and $nE\eta^2\le C_\eta\sigma^2_{\mathcal C}$. Conditionally on $(X,\eta)$ the data are a fixed-design Gaussian
problem with mean $\mu+\eta$; Lemma S (`shared/L-SIZE.md` §3) then gives (SZ) once the normalised approximation cost
$B_T\approx M'+\lVert\eta\rVert^2/\sigma_g^2$ is bounded with the required probability. It overlaps (FG) and is not
contained in it ($\eta$ may depend on the whole candidate vector).

### 2.6 U3 is not replaced here: why it is hard (heuristics, not proofs) **[Part I only]**

Whether (R1)–(R2) control the model size of $\Pi$ is open: no proof and no counterexample. The four points below are
heuristics that explain why a tail condition does not obviously suffice. None is a theorem.
1. *Heuristic: no slack in the prior.* The prior mass of all models of size $k$ is about $2^{-k}$, i.e.
   $1/\binom{2p-1}k$ per model. A Gaussian null score gains up to $e^{\chi^2/2}$ with $\max\chi^2\approx2\log p$: the
   factor $p$ the prior charges. Inside the window the Occam factor $(n+1)^{-1/2}$ per predictor (A5) pays for
   constants; above it there is no design assumption. (Item 12, verified, absorbs the mismatch with a prior constant
   above a threshold; this engine's prior constants are fixed.)
2. *Heuristic: exact balance.* For a typical model of size $k=\delta N$ the fit gain is $(1-\delta)^{-N/2}$ and the prior
   mass of that size is $2^{-\delta N}$; the product, before any Occam factor, is
   $\exp\{-N(\delta\log2+\frac12\log(1-\delta))\}$, equal to 1 at the cap $\delta=\frac12$.
3. *Heuristic: what a substitute would need.* A small-ball bound for $\lVert(I-P_S)e\rVert^2$ jointly with $P_Se$, with
   constant 1 per dimension, uniformly over $\binom pk$ subspaces. Item 13 (verified) bounds the density of a
   rank-$d$ projection by $(CK)^d$ with an absolute $C>1$, for independent coordinates with bounded densities only
   (lattice residuals are excluded). The step "a bound that loses a constant $c>1$ per dimension fails" is the repo's
   own and is not proved.
4. *What does work.* If the design has independent Gaussian innovations, row rotations make the law of $H_n$ depend
   on the residual vector only through a fixed number of statistics (§5.2); this is Part II.

---

## 3. Statement: general Corollary 2

**Setting.** $\mathcal C=\mathcal C_n$, $2\le p=|\mathcal C|\le n^A$, fixed $A\ge1$. Target: the best linear predictor of
$y$ from the candidates, with coefficients $\beta^{\mathcal C}$, support $S_0^{\mathcal C}$, residual variance
$\sigma^2_{\mathcal C}$, and $f_0=P_{x_{\mathcal C}}(dx)\,\phi(y;\alpha_{\mathcal C}+x^\top\beta^{\mathcal C},\sigma^2_{\mathcal C})$,
the best Gaussian linear approximation (it is the law of the data only under A9′).
$\Pi(\cdot\mid D_n^{\mathcal C})$ is the method's posterior from $(y,X_{\mathcal C})$, with model-size cap
$\min\{p,\lfloor n/2\rfloor\}$; data sets with fewer than two retained columns or a constant response count as
failures. $\epsilon_n=\sqrt{M\log n/n}$, $r_n=\sqrt{\log n/n}$,
$b^{\mathcal C}_j=|\beta^{\mathcal C}_j|\operatorname{sd}(x_j)/\sigma_{\mathcal C}$.

*For Part I.* Fix $c_w>0$. $\bar m_n$ is a deterministic integer with $s_{\mathcal C}\le\bar m_n\le c_w\log n$ (for $n$
with $s_{\mathcal C}\le c_w\log n$). $\Pi^w(\cdot\mid D_n^{\mathcal C}):=\Pi(\cdot\mid\lvert S\rvert\le\bar m_n,D_n^{\mathcal C})$,
with $\mathrm{PIP}^w_j$, $\mathrm{HPM}^w$, $\mathrm{MPM}^w$. Put
$$\vartheta:=\tfrac12-A(\varkappa-1),\quad r_{n,\varkappa}:=p^{\varkappa-1}\sqrt{(\log n)^\varkappa/n}\le n^{-\vartheta}(\log n)^{\varkappa/2},\quad
j_0^\varkappa:=\Big\lceil\frac{(2A+1)s_0}{1-2A(\varkappa-1)}\Big\rceil+1 ,$$
with $s_0=|S_0^{\mathcal C}|$; so $r_{n,1}=r_n$ and $j_0^1=j_0$.

**Corollary 2G.** Assume A9″, A10, and A4–A6 for the candidate problem.

**Part I (primitive conditions; the size-capped posterior). [Part I only]**
Part I concerns $\Pi^w$, the posterior of the same method run with the model-size cap $\bar m_n$ in place of
$\min\{p,\lfloor n/2\rfloor\}$. It does not say that the method's posterior $\Pi$ puts its mass on models of at most
$\bar m_n$ predictors. Without a bound on $\Pi(\lvert S\rvert>\bar m_n\mid D_n^{\mathcal C})$, the method's inclusion
probabilities, HPM and MPM are not covered, and $\mathrm{PIP}^w_j$ can differ from $\mathrm{PIP}_j$.
Assume (R1) and (R2).
- **(i)** There are fixed $c_H>0$, $M_0$, depending only on $(s_{\mathcal C},A,L,c_\psi,\bar\kappa,K,\varkappa)$ and not on
  $c_w$, such that for every fixed $M\ge M_0$ and all $n\ge n_0(M)$,
  $P^*[\Pi^w\{d_H(f,f_0)>\epsilon_n\mid D_n^{\mathcal C}\}>n^{-c_HM}]\le n^{-c_HM}$. The threshold $n_0(M)$ depends on $c_w$.
- **(ii)** Suppose $|S_0^{\mathcal C}|\ge1$ and A7′$^\varkappa$(a) for the candidate problem (A7′(a) itself when
  $\varkappa=1$). There is a constant $C_{\rm sel}(s_{\mathcal C},A,\varkappa)$, not sharp and not depending on $c_w$, such
  that for every fixed $C_\beta>C_{\rm sel}$: **(a)** with
  $J_n=\{j\in S_0^{\mathcal C}:\varphi b^{\mathcal C}_j\ge C_\beta\sqrt{\log(p\sqrt n)/n}\}$,
  $\Pi^w(S\supseteq J_n\mid D_n^{\mathcal C})=1-O_P(r_{n,\varkappa})$; **(b)** if A7′(b) holds for the candidate problem
  with this $C_\beta$, then $1-\Pi^w(S_0^{\mathcal C}\mid D_n^{\mathcal C})=O_P(r_{n,\varkappa})$,
  $\max_j\lvert\mathrm{PIP}^w_j-\mathbf 1\{j\in S_0^{\mathcal C}\}\rvert\le1-\Pi^w(S_0^{\mathcal C}\mid D_n^{\mathcal C})$, and
  $P^*(\mathrm{HPM}^w=\mathrm{MPM}^w=S_0^{\mathcal C})\to1$. The onsets of (ii) depend on $c_w$.
- *What $\varkappa>1$ costs.* $j_0^\varkappa$ and $C_{\rm sel}(s,A,\varkappa)$ grow without bound as
  $\varkappa\uparrow1+1/(2A)$. At $s_0=5$, $A=2$, $\varkappa=1.24$: $j_0^\varkappa=626$ against $j_0=26$, and
  $\varkappa\,C_*$ is about $4.7\times10^3$ against about $240$ ($C_*$ of §5.3).

**Part II (two families of laws; the method's posterior).** Assume that the law of the candidate data satisfies (FG-0) or (FJ). Let $M_0$, $c_H^{\rm ref}$ be the constants of Thm D for $(s_{\mathcal C},A,L,c_\psi,\bar\kappa)$.
- **(i)** There is $\gamma\in(0,1]$, depending only on the three cell probabilities and $C_0$ in (FG-0), or on the law of $U$ in (FJ), such
  that for every fixed $\eta<\gamma$,
  every fixed $M\ge M_0$ and all large $n$,
  $P^*[\Pi\{d_H(f,f_0)>\epsilon_n\mid D_n^{\mathcal C}\}>n^{-c_HM}]\le n^{-c_HM}$, $c_H=\eta\,c_H^{\rm ref}$.
- **(ii)** Suppose $|S_0^{\mathcal C}|\ge1$ and A7′(a) for the candidate problem, and fix
  $C_\beta>C_{\rm sel}(s_{\mathcal C},A)$. Then the conclusions of Thm S(a) hold with $S_0^{\mathcal C}$, $b^{\mathcal C}_j$; and,
  under the candidate A7′(b), those of Thm S(b): $1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})=O_P(r_n)$, the PIP bound, and
  $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\to1$.
- *Limits of Part II.* Its proof compares the law of the sample means and cross-products with that of a Gaussian
  reference (inequality (K), §2.3). The comparison holds for (FG-0) and (FJ). It fails for jointly Gaussian candidates with a fixed independent lattice residual, and for i.i.d. sign designs with $p\ge2n$ and a fixed independent residual with $EU^4\ne3$. Elsewhere it is not known, and Part II claims nothing there.

**Remarks.**
1. Under A9′ the conclusions of Part II are Cor M1 ((K) holds with equality of the two laws).
2. **[Part I only]** If $\bar m_n\ge\min\{p,\lfloor n/2\rfloor\}$, then $\Pi^w=\Pi$; this choice is possible when
   $p\le c_w\log n$. Otherwise Part I reaches $\Pi$ only through the bridge of §2.5, which needs (SZ) or (SZ-P); these
   are known under A9′ and under (K) only.
3. **[Part I only]** *Window and thresholds.* A4, A5 and (R2) are used on the single window that contains every union
   $S\cup S_0^{\mathcal C}$ with $\lvert S\rvert\le\bar m_n$, i.e. sets of at most $(c_w+s_{\mathcal C})\log n$ candidates
   ($c=c_w+s_{\mathcal C}$). $n_0(M)$ and the onsets of (ii) depend on $c_w$ (through the onset $n_c$ at this $c$ and
   through $\delta_n\log n\to0$, §5.3), and on $n_\beta$ for (b). $c_H$, $M_0$ and $C_{\rm sel}$ do not depend on $c_w$.
4. In Part II the thresholds are those of the reference plus the onset of (K). For every $\varepsilon>0$ the
   constants of Thm S note 5 transfer with $\varepsilon$ replaced by $(\varepsilon/2C_K)^{1/\gamma}$. No expectation rate
   is claimed.
5. *Three remarks, not hypotheses.* (a) *Local departure (an array; the departure vanishes at rate $n^{-1/2}$):* if the
   standardised residual density given $x$ is $\phi(z)[1+n^{-1/2}h(x,z)]$ with $\lvert h\rvert\le\frac12$ and
   $\int\phi h=\int z\phi h=\int(z^2-1)\phi h=0$, then (K) holds with $\gamma=\frac12$ on any admissible design, and the
   conclusions of Part II follow. (b) *Fourth-moment variant of (FG):* with $\sup_nEU^4<\infty$ in place of bounded $V$
   (bounded $W$, the floor $c_0$ and $a_n\ge a_0$ kept), only a qualitative comparison holds; it gives II(ii) and II(i) in probability, not the
   polynomial bound.
   (c) *The wider family (FG) of §2.3* (a residual that may be random given a fixed number of bounded covariates, with bounds free of $n$): the family proposition gives (K), and the conclusions of Part II follow. (FG) is not a hypothesis of the corollary; only its sub-family (FG-0) has a credibility record. (FG) contains unequal conditional variance through the covariates, and the omitted binary predictor of E3.

**Plain English.**
*Part I.* For any law of the response whose best linear predictor from the candidates is sparse (A10) and has a
bounded signal-to-noise ratio (A6), and, for exact selection, strong coefficients: if what the candidates leave
unexplained has normal-like tails, and its squared size along any few candidates is at most $\varkappa$ times its
average with $\varkappa<1+1/(2A)$, then the size-capped posterior behaves as in Corollary 2. The fitted law is within
$\sqrt{M\log n/n}$ of the best Gaussian linear approximation, strong projected effects are included, and under the
beta-min condition the support of the best linear predictor is selected. The rate is $\sqrt{\log n/n}$ with no excess
variance and slower by the factor $p^{\varkappa-1}(\log n)^{(\varkappa-1)/2}$ with excess. This is a statement about the method run with a cap of order
$\log n$ on the model size; it says nothing about the inclusion probabilities, HPM or MPM that the method itself
reports.
*Part II.* For the method's own posterior, Corollary 2 holds exactly as stated in two cases. (1) One candidate takes three values, coded $-1$, $0$, $1$. Given it, the other candidates and the response are jointly normal with the same covariance in the three groups, and the group means of the other candidates are linear in the code. The mean of the response may differ between the groups in any way (for example an ordinal predictor entered as one number whose effect is not linear). The unexplained part then has a mean that is nonlinear in that candidate, and constant variance.
(2) The candidates are jointly normal, and the unexplained part is independent of them with a fixed law that has a bounded density and bounded support (for example uniform). Departures from a normal unexplained part that vanish at rate $n^{-1/2}$ are also covered, as a remark.
The comparison behind this proof is known to fail in two situations: jointly normal candidates with an independent unexplained part that has a fixed law on a lattice; and independent sign-valued candidates, at least twice as many as observations, with an independent unexplained part that has a fixed law whose fourth moment differs from the normal value. Elsewhere it is not known.

---

## 4. Examples and meaning

### 4.1 Laws covered

In the Part II column the law satisfies (FG-0) or (FJ), or the law is the reference itself (E1). Entries marked “as a remark” use Remark (5a) or (5c) as indicated. All conclusions require the common candidate assumptions and the conditions for the stated conclusion.

| # | Law | Part I | Part II |
|---|---|---|---|
| E1 | A9′ | yes ($K=\varkappa=1$) | yes (the reference itself) |
| E2 | Residual independent of the candidates, any admissible design, with one $K$ in (R1) for the whole array (Rademacher, uniform, fixed bounded laws, finite normal mixtures with bounded parameters) | yes, $\varkappa=1$ | (FJ) when its hypotheses hold; as a remark when (FG) holds, Remark (5c) |
| E3 | Full model A1 with an omitted binary predictor $x_O$ **independent of the candidates** (this adds independence to the failure example of A9′ in [LS], which only needs $x_O$ to stay random given the candidates) | yes, $\varkappa=1$, if one $K$ serves the array (e.g. $\lvert\beta^*_O\rvert/\sigma_*$ bounded, or $P(x_O=1)$ away from 0 and 1) | as a remark: (FG) with $k=0$, when the candidates are jointly Gaussian and $\lvert\beta^*_O\rvert/\sigma_*$ is bounded |
| E4 | $E[\varepsilon\mid x]=0$, $\operatorname{Var}(\varepsilon\mid x)=\sigma^2$, shape depending on $x$, **and (R1)** | yes, $\varkappa=1$ | not shown |
| E5 | $\varepsilon=s(x_{\mathcal C})e$, $e\perp x_{\mathcal C}$, $Ee=0$, $Ee^2=1$, $e$ sub-Gaussian with a fixed $K_e$, $s^2\le\varkappa Es^2$, $\varkappa<1+1/(2A)$. Then (R1) holds with $K=\sqrt\varkappa K_e$ | yes | not shown |
| E5b | Full model A1, $\varepsilon_{\mathcal C}=\varepsilon+r_O$, $r_O$ the part of the omitted signal that the candidates do not explain linearly, with ratio $\varkappa_O$ in (R2) for $r_O$ alone. Then $\varkappa-1\le(1-\sigma_*^2/\sigma^2_{\mathcal C})(\varkappa_O-1)$: (R2) holds when the omitted signal is a small share of the residual variance. (R1) is assumed, or follows from Lemma R1 under its premises (A2, A4, A6 for the full model, and A10) | yes if (R1) holds and the right side is below $1/(2A)$ | under (FG-0) when L-32 holds; for other instances of (FG), as a remark (5c) |
| E6 | **(FG-0)**, L-32, §2.3. The residual has conditional mean $h(W)$ and constant conditional variance. | yes if (R2) holds; (R1) follows from the bounded location plus independent normal form | **yes** |
| E6 (wider family) | **(FG)**, §2.3. Conditional mean, variance and shape may depend on $W$ within the uniform bounds. | only if (R2) holds; it can fail (§2.4) | as a remark, (5c) |
| E7 | **(FJ)**, §2.3: jointly Gaussian candidates; independent residual with a fixed law, bounded density, bounded support, mean 0, variance 1 | yes, $\varkappa=1$ | **yes** |
| E8 | **Local departure (an array; the departure vanishes at rate $n^{-1/2}$)**, Remark (5a), any admissible design | yes, $\varkappa=1$, $K=\sqrt2$ | yes, as a remark |

Instance of E6, (FG-0): $W$ uniform on $\{-1,0,1\}$, $X_1=W$, the other candidates independent standard normal,
$y=bX_2+c\,W^2+\tau e$ with fixed $b\ne0$, $c\ne0$, $\tau>0$. Then $E[y\mid W]=cW^2$ is not affine in $W$, the projected
slope of $W$ is zero ($\operatorname{Cov}(W,W^2)=0$), the target support is $\{2\}$, and the projection residual is
$c(W^2-\frac23)+\tau e$.
Instance of the wider E6 family (FG), Remark (5c) (from A): $W$ uniform on $\{-1,0,1\}$, $X_1=W$, other columns independent standard normal, $V$
proportional to $W^2-\frac23+(1+W/4)\xi$, $\xi$ a sign. The conditional mean contains $W^2-\frac23$, the conditional
variance depends on $W$, and with a fixed coefficient on $X_2$ the target support is $\{2\}$.
Derivations: E5, $E\exp(t\,se/\sigma)\le E\exp(K_e^2t^2s^2/2\sigma^2)\le\exp(\varkappa K_e^2t^2/2)$. E5b,
$E[(w^\top\zeta)^2\varepsilon_{\mathcal C}^2]=\sigma_*^2\operatorname{Var}(w^\top\zeta)+E[(w^\top\zeta)^2r_O^2]$ (the cross term
vanishes because $\varepsilon\perp x$), and $Er_O^2=\sigma^2_{\mathcal C}-\sigma_*^2$.
The dense example of §2.2 has $\varkappa_O=1$ and no fixed $K$, so the variance bound alone does not give Part I.

### 4.2 Laws excluded

- **G-c** (`COUNTEREXAMPLE_CHECK.md`, line-checked): all hypotheses of Cor M1(ii)(b) except equal variance;
  $\Pi(S_0^{\mathcal C}\mid D_n)\to0$ when $A(\varrho-1)>\frac12$. In (R2) terms $\varkappa=\varrho$ in every direction
  (council check).
- **A's example** (a sketch, not line-checked): $p=n$, bounded residual, $E(u\mid x)=0$, linear conditional mean,
  conditional variances in $[\frac13,3]$, identity correlation, $L=2$; $\varkappa=3$; some one-predictor overfit has
  posterior odds $n^{3/2+o_P(1)}$ against the target.
- **Why (FG) needs bounds free of $n$** (council CA-3). $D\sim$ Bernoulli$(1/n)$, $S$ an independent sign,
  $W=S\{D+(1-D)/(n-1)\}$, $V=cS(1-2D)$, $U=V+ae$, $c^2+a^2=1$; $x=(I-vv^\top)Z+vW$ with $v=\mathbf 1_p/\sqrt p$, $y=U$.
  Row by row, $W$ is bounded, $E[ww^\top]\succ0$ and $E[wU]=0$. The statistic $\sum W_iU_i/(\sum W_i^2)^{1/2}$ is a
  function of $H_n$; it is $N(0,1)$ under the reference and $c\sqrt n+aN(0,1)$ with probability tending to $e^{-1}$
  under the data. Here $\lambda_{\min}E[ww^\top]=1/(n-1)\to0$, which (FG) forbids. Fixing only the number of covariates
  is not enough.
- **Why E3 needs bounded $\lvert\beta^*_O\rvert/\sigma_*$ in Remark (5c)** (council CN-6). $x_{\mathcal C}\sim N(0,I_p)$,
  $x_O\sim$ Bernoulli$(n^{-1/2})$ independent, $\beta^*_O=n^{1/4}$, $\sigma_*=1$: $a\to1/\sqrt2$, yet
  $\sum(U_i^2-1)/\sqrt{2n}$ is of order $n^{1/4}$ under the data and $O_P(1)$ under the reference. $V$ is unbounded.
- **A bounded density is not enough for (FJ)** (council CA-4). A standardised $t_3$ residual has a bounded density;
  $\{\sum U_i^2>2n\}$ has exponentially small reference probability and actual probability of order $n^{-1/2}$, and
  $(\sum U_i^2-n)/\sqrt n$ is not tight. Both the polynomial and the qualitative comparison fail.
- Heavy tails violate (R1); Part I claims nothing for them.

### 4.3 What the target means when the residual is not independent of the candidates

- $\beta^{\mathcal C}$ is the coefficient of the best linear predictor (population least squares), unique under A9″.
  $S_0^{\mathcal C}$ is the set of candidates with a nonzero coefficient **in that linear predictor**.
- It is not the set of candidates on which the response depends. A candidate is outside $S_0^{\mathcal C}$ exactly when
  the response is uncorrelated with the part of that candidate that the other candidates do not explain linearly. A
  purely nonlinear effect can have a nonzero projected slope ($x$ uniform on $\{-1,0,2\}$, $y=x^2+e$: slope $8/7$) or a
  zero one (a symmetric candidate with an even effect, as in the instance of E6). The posterior is shown to exclude
  such a candidate only under the exact-selection hypotheses of (ii)(b).
- Under the full model A1, $\beta^{\mathcal C}=\beta^*_{\mathcal C}+\gamma$ with $\gamma$ the linear-projection coefficient
  of the omitted signal. The remarks of [LS] on stand-ins and cancelled effects apply unchanged.
- $f_0$ is the Gaussian law that maximises the expected log score. Part (i) claims neither recovery of the actual
  conditional law nor calibrated uncertainty.
- Unequal variance is where target and method part ways: the method reads a null candidate whose square moves with
  $\varepsilon^2$ as informative. (R2) limits this when many candidates do so.

**When A10 holds outside A9′.**
(a) *Sufficient.* Suppose $E[y\mid x_{\mathcal C}]$ depends on $x_T$ only, and for each $j\notin T$ either
$E[x_j\mid x_T]$ is affine in $x_T$ (jointly Gaussian or elliptical candidates) or $x_T$ is independent of the other
candidates. Then $S_0^{\mathcal C}\subseteq T$. (Proof: let $\rho$ be the residual of the best linear predictor of
$E[y\mid x_T]$ from $x_T$. It is a function of $x_T$, uncorrelated with $x_T$, and for $j\notin T$,
$E[x_j\rho]=E\{E[x_j\mid x_T]\rho\}=0$. So the normal equations hold with zero coefficients off $T$, and the solution
is unique.) *Verified counterparts (V-L10; Bühlmann and van de Geer 2015, arXiv:1503.06426v1).* Proposition 3, p. 8:
for jointly Gaussian covariates with positive definite covariance, "$S_0\subseteq S_{f^0}$", where $S_{f^0}$ is the set
of variables the regression function depends on; it is stated there for an error independent of the covariates, and
the candidate version is the proof just given. Corollary 1, p. 8: under block dependence with maximal block size
$b_{\max}$ (and their bounded-covariate condition), $\lVert\beta^0\rVert_0^0\le b_{\max}^2\lvert S_{f^0}\rvert$. With a
fixed $\lvert T\rvert$ (and a fixed block size) each route gives a fixed bound, i.e. A10. Neither gives the size of the
surviving coefficients; candidate beta-min is separate.
(b) *It can fail when the response depends on one candidate only* (council CF-2). $x_1$ uniform on
$[-\sqrt3,\sqrt3]$; $g=(x_1^2-1)/\operatorname{sd}(x_1^2)$; $x_j=\rho_jg+\sqrt{1-\rho_j^2}\,z_j$ for $j\ge2$, $z_j$ i.i.d.
$N(0,1)$, $0<\lvert\rho_j\rvert<1$; $y=x_1^2+\varepsilon$. A4 holds with a fixed $L$. Then
$\operatorname{Cov}(x_1,y)=\operatorname{Cov}(x_1,x_j)=0$, so $\beta^{\mathcal C}_1=0$, while
$\beta^{\mathcal C}_{2:p}=\operatorname{sd}(x_1^2)\,D^{-1}\rho/(1+\rho^\top D^{-1}\rho)$ with
$D=\operatorname{diag}(1-\rho_j^2)$: every entry is nonzero. So $\lvert S_0^{\mathcal C}\rvert=p-1$ and A10 fails; with small
$\rho_j$ (e.g. $p=n$, $\rho_j=2^{-j}$), A7′(b) fails too.
(c) With a nonlinear conditional mean and dependent non-Gaussian candidates, the projection is generically dense with
small entries. A10 and A7′(b) are then strong restrictions on the wider class of laws, not regularity conditions. The
same warning is in the verified source (V-L10, §3.2, p. 6): "even if the underlying true nonlinear regression function
depends only on a few covariables, the projected parameter $\beta^0$ in (6) is not necessarily sparse."

---

## 5. Proof sketches (where each assumption is used; what changes)

### 5.1 Transfer lemma: (K) implies Part II

1. *Reference.* A9″ defines the target. $G_n$ satisfies A1 with $(\alpha_{\mathcal C},\beta^{\mathcal C},\sigma_{\mathcal C})$
   and the same $P_{x_{\mathcal C}}$, so A10 gives A2, and the candidate A3–A6 (and A7′ for (ii)) hold for it. Thm D and
   Thm S apply to $G_n$ as stated, with $f^*=f_0$, $S_0=S_0^{\mathcal C}$, $b_j=b^{\mathcal C}_j$.
2. *Measurability.* The first row of $H_n$ gives the means; centring and rescaling give $G_S$, the response scale and
   the cross-products for every $S$. These determine the retained set, the scores, the conditional laws of draws and
   the plug-in intercept (M l.88–111). $d_H(f,f_0)$ is computed against the fixed $P_{x_{\mathcal C}}$ and
   $(\alpha,\beta,\sigma)$, common to both experiments. So every data event in the conclusions is a measurable function
   of $H_n$, including the failure convention.
3. *(i).* The bad event $B_n=\{\Pi(d_H>\epsilon_n\mid D)>n^{-c_H^{\rm ref}M}\}$ has $G_n^H(B_n)\le n^{-c_H^{\rm ref}M}$. By
   (K), $P_n^H(B_n)\le C_Kn^{-\gamma c_H^{\rm ref}M}+C_Ke^{-c_Kn}\le n^{-\eta c_H^{\rm ref}M}$ for $\eta<\gamma$ and large
   $n$. Since $n^{-\eta c_H^{\rm ref}M}\ge n^{-c_H^{\rm ref}M}$, the event with cutoff $n^{-c_HM}$, $c_H=\eta c_H^{\rm ref}$, is
   contained in $B_n$.
4. *(ii).* If $G_n^H(\text{loss}>K'r_n)\le\varepsilon'$ for $n\ge n'$, then
   $P_n^H(\text{loss}>K'r_n)\le C_K\varepsilon'^\gamma+C_Ke^{-c_Kn}$. Take $\varepsilon'=(\varepsilon/2C_K)^{1/\gamma}$.
   L-POST is deterministic.

Used: A9″, A10, cand. A3–A6, cand. A7′ (in (ii)), (K). The size tail (U3) is inherited from the reference.

### 5.2 Family proposition: (FG), hence (FG-0), and (FJ) imply (K)

*(FG).* Let $H_W$ be the $n\times(k+1)$ matrix with rows $w_i^\top$, $O$ an orthonormal basis of
$\operatorname{col}H_W$, $r$ its rank, $d=n-r$, $t=O^\top U$, $v=(\lVert(I-OO^\top)U\rVert^2-d)/\sqrt{2d}$.
1. *Common kernel.* If $U'=QU$ with $Q$ orthogonal and fixing $\operatorname{col}H_W$ pointwise, then
   $H_n(W,Z,U)=H_n(W,QZ,QU)$: a Gram matrix is invariant under a left rotation, and $QH_W=H_W$. $QZ$ has the law of $Z$
   given $(W,U)$, because $z$ is Gaussian and independent of $(W,U)$. So the law of $H_n$ given $(W,U)$ depends on $U$
   only through $(t,v)$, and the kernel is the same under the data and under the reference. No condition on $p/n$.
2. *Actual density.* Given $(W,V)$, $t\sim N(O^\top V,a^2I_r)$ and, independently, $\lVert(I-OO^\top)U\rVert^2/a^2$ is
   noncentral $\chi^2_d$, with density at most $C/\sqrt d$. So the density of $(t,v)$ given $W$ is at most a constant
   that depends on $a_0$ and $k$ only. **This uses $a_n\ge a_0$ and $r\le k+1$, both free of $n$.**
3. *Reference density.* $t\sim N_r(0,I)$, $\sqrt{2d}\,v+d\sim\chi^2_d$, independent: density at least $c\,e^{-CR^2}$ on
   $\{\lVert t\rVert\vee\lvert v\rvert\le R\}$, $1\le R\le c_0'\sqrt n$.
4. *Tails.* $H_W^\top H_W/n\succeq(c_0/2)I$ except with probability $Ce^{-cn}$ (bounded entries, fixed dimension).
   There $\lVert t\rVert\le C\lVert H_W^\top U\rVert/\sqrt n$, a sum of i.i.d. centred terms ($E[wU]=0$) with a
   sub-Gaussian constant depending on $C_0$ only ($a_n\le1$); and $\sum(U_i^2-1)$ is a sum of centred sub-exponential
   terms with a constant depending on $C_0$ only (Bernstein). So the actual probability outside the region of step 3 is
   at most $Ce^{-cR^2}+Ce^{-cn}$. **This uses $\lVert W\rVert,\lvert V\rvert\le C_0$, $\lambda_{\min}E[ww^\top]\ge c_0$,
   $E[wU]=0$ and $EU^2=1$, with constants free of $n$.** A fixed law of $(W,V)$ with bounded support, nonsingular
   $E[ww^\top]$ and a fixed $a>0$ is the simplest case. The array of §4.2 shows that the step fails without the
   eigenvalue floor.
5. *Comparison, with $R$ optimised.* Integrating the kernel:
   $P_n^H(B)\le Ce^{CR^2}g+Ce^{-cR^2}+Ce^{-cn}$, $g=G_n^H(B)$, for $1\le R\le c_0'\sqrt n$. Take
   $R^2=\log(1/g)/(C+c)$, clipped to $[1,c_0'^2n]$: both $R$-terms equal $g^{\gamma}$ with $\gamma=c/(C+c)$. If the
   lower clip binds, $g^\gamma\ge e^{-c}$ and the bound is trivial; if the upper clip binds, $g\le e^{-(C+c)c_0'^2n}$,
   the first term is at most $Cg^\gamma$ and the second is exponentially small in $n$. This is (K).

*(FJ).* Step 1 with $H_W=\mathbf 1$: the kernel depends on $T_n=\sum U_i/\sqrt n$ and $V_n=\sum(U_i^2-1)/\sqrt n$. Their
joint density is bounded for all large $n$: the law of $(U,U^2)$ has a characteristic function $\phi$ with
$\int\lvert\phi\rvert^{12}<\infty$ (bounded density with bounded support) and $\lvert\phi\rvert<1$ away from the origin;
split the inversion integral. Bounded support gives step 4 (Hoeffding). Steps 3 and 5 as above. **The fixed law is
used in the density bound; bounded support in the tails.**

Remark (5a): the full likelihood ratio has reference second moment at most $(1+\frac1{4n})^n\le e^{1/4}$;
Cauchy–Schwarz gives (K) with $\gamma=\frac12$. Not line-checked by anyone: steps 2–4 and the Fourier bound.

### 5.3 Part I: Lemma X and T03♯ re-run inside the window **[Part I only]**

No step conditions on $X$. All events are events of the joint law of the i.i.d. rows. Unit residual variance after
L-SCALE with $(\alpha_{\mathcal C},\sigma_{\mathcal C})$. $q:=\lfloor(c_w+s_{\mathcal C})\log n\rfloor$ is the window.

**Design events — A9″, A3, A4, A5, A6, A10.** L-DES at the window $q$: retained columns; the floor $g_0$ and the
pointwise determinant bound (DG) of L-DES(v) (A5); the energy events (E; $M_E$) and (C; $M_C$) of [DIST] (A6). New event $\mathcal E_3(q)$, from A4 alone, by the
provers' own net argument (rowwise Bernstein for $(a^\top u_i)^2-1$, a net of the sphere, a union over sets; no
matrix theorem is cited): for every set $T$ with $\lvert T\rvert\le q$, in population-whitened coordinates
$u_{i,T}=\Sigma_T^{-1/2}\zeta_{i,T}$ (isotropic; A4 gives the constant $L$ in every direction, also at the L-05 floor,
because A4 is stated relative to the variance),
$$\Big\lVert n^{-1}\sum_iu_{i,T}u_{i,T}^\top-I\Big\rVert\le\delta_n,\qquad\lVert\bar u_T\rVert\le m_n,\qquad
\delta_n,m_n:=C_3L^2\sqrt{\{q\log(ep)+t\}/n},$$
with probability at least $1-e^{-t}$. For the uses below, $\delta_n\log n\to0$.

**Lemma SC (score sums) — A9″, (R1), (R2), A4.** For $\lvert T\rvert=d\le q$ put
$W_T:=n^{-1/2}\sum_iu_{i,T}\varepsilon_i\in\mathbb R^d$; for a block $J$ given $S_0$ let $W_{J\mid S_0}$ be the same sum with
$u_{i,J\mid0}$, the whitened population residual of $\zeta_J$ on $\zeta_{S_0}$. Let $b:=4LK$.

*(a) Cumulant bound, proved here.* Fix a unit vector $a$ and put $\xi=(a^\top u_T)\,\varepsilon$.
- *Mean and variance.* $a^\top u_T=w^\top\zeta$ for a $w$ supported on $T$, with unit variance. So $E\xi=0$ (projection
  identity) and $E\xi^2\le\varkappa$ ((R2)).
- *Exponential moment.* With $\mathsf u=a^\top u_T$: $\lvert\mathsf u\varepsilon\rvert\le\frac{K}{2L}\mathsf u^2+\frac{L}{2K}\varepsilon^2$,
  so by Cauchy–Schwarz
  $E e^{\lvert\xi\rvert/b}\le\{Ee^{\mathsf u^2/(4L^2)}\}^{1/2}\{Ee^{\varepsilon^2/(4K^2)}\}^{1/2}$. For a variable with
  $Ee^{s\mathsf u}\le e^{L^2s^2/2}$, $Ee^{\lambda\mathsf u^2}=E_gEe^{\sqrt{2\lambda}g\mathsf u}\le E_ge^{\lambda L^2g^2}=(1-2\lambda L^2)^{-1/2}$
  ($g$ standard normal, independent). At $\lambda=1/(4L^2)$ this is $\sqrt2$; the same for $\varepsilon$ with $K$ ((R1)).
  Hence $Ee^{\lvert\xi\rvert/b}\le\sqrt2\le2$. (This is the content of Lemma 2.7.7 of item 2, with an explicit constant.)
- *Moments.* $E\lvert\xi\rvert^k\le k!\,b^k\,Ee^{\lvert\xi\rvert/b}\le2\,k!\,b^k$.
- *Expansion.* For $\lvert s\rvert\le1/(4b)$:
  $Ee^{s\xi}\le1+\frac{s^2}2E\xi^2+\sum_{k\ge3}\frac{\lvert s\rvert^kE\lvert\xi\rvert^k}{k!}\le1+\frac{\varkappa s^2}2+\frac{2(\lvert s\rvert b)^3}{1-\lvert s\rvert b}\le\exp\{\tfrac{\varkappa s^2}2+3b^3\lvert s\rvert^3\}$.
- *Sum.* The rows are i.i.d. (A9″). With $s=\lVert\theta\rVert/\sqrt n$ and $a=\theta/\lVert\theta\rVert$:
  $$\log E\exp(\theta^\top W_T)\le\frac\varkappa2\lVert\theta\rVert^2+\frac{3b^3\lVert\theta\rVert^3}{\sqrt n}\qquad\text{for }\lVert\theta\rVert\le\frac{\sqrt n}{4b}.$$
  The leading constant is the variance bound $\varkappa$. Only (R1), (R2), A4 and the projection identity are used.
  The same holds for $W_{J\mid S_0}$.

*(c) Exponential moment, with both radii.* Let $d\ge1$, $R_0\ge2\sqrt d$, $R_1:=4R_0\le\sqrt n/(4b)$,
$\eta_n:=6b^3R_1/(\varkappa\sqrt n)$, $\varkappa_n:=\varkappa(1+\eta_n)$, and $0<\lambda\le1$ with $\lambda\varkappa_n<1$. Then
$$E\big[e^{\lambda\lVert W_T\rVert^2/2}\mathbf 1\{\lVert W_T\rVert\le R_0\}\big]\le(1-\lambda\varkappa_n)^{-d/2}+e^{-2R_0^2}.$$
*Proof.* $e^{\lambda\lVert W\rVert^2/2}=E_ge^{\sqrt\lambda g^\top W}$, $g\sim N(0,I_d)$ independent. On
$\{\lVert g\rVert\le R_1\}$, (a) with $\theta=\sqrt\lambda g$ gives $E_We^{\sqrt\lambda g^\top W}\le e^{\lambda\varkappa_n\lVert g\rVert^2/2}$,
and $E_g[e^{\lambda\varkappa_n\lVert g\rVert^2/2}]=(1-\lambda\varkappa_n)^{-d/2}$. On $\{\lVert g\rVert>R_1\}$ the integrand is at
most $e^{\lVert g\rVert R_0}\le e^{\lVert g\rVert^2/4}$, and $E_g[e^{\lVert g\rVert^2/4};\lVert g\rVert>R_1]=2^{d/2}P(\chi^2_d>R_1^2/2)\le e^{-2R_0^2}$
for $R_0^2\ge4d$. $\square$
*Value used for the rate:* at $\lambda\varkappa_n=1-1/\log n$ the bound is $(\log n)^{d/2}+e^{-2R_0^2}$. A fixed gap
$1-\lambda\varkappa_n$ does not give the selection rate $r_{n,\varkappa}$; it loses a power of $n$.

*(b) Tail, on an explicit range.* Let $1\le d\le q$, $x>0$, $d+x\le\sqrt n$, and $n\ge n_{\rm SC}(L,K,\varkappa)$. Then
$$P\big\{\lVert W_T\rVert^2>\varkappa_n(d+2\sqrt{dx}+2x)\big\}\le3e^{-x},\qquad\varkappa_n=\varkappa\{1+C_2(LK)^3n^{-1/4}\}.$$
*Proof.* Take $R_0^2:=9\varkappa(2d+x)$. (1) Truncation: a $\frac12$-net of the sphere ($5^d$ points) and the Chernoff
bound from (a) in each direction give $P(\lVert W_T\rVert>R_0)\le e^{-x}$. (2) On $\{\lVert W_T\rVert\le R_0\}$: Markov with
(c), then the minimisation over $\lambda$ that proves the $\chi^2$ bound of P3 `lem:chi`(a), with scale $\varkappa_n$,
gives $2e^{-x}$. On the range, $R_1\le Cn^{1/4}$, so $\eta_n\le C_2(LK)^3n^{-1/4}$ and $\eta_n\log n\to0$. $\square$
The range covers every use ($x=O((\log n)^2+M\log n)$). (Prover-A's draft fixes the radii instead, $R_0=(\log n)^2$,
$R_1=8R_0$, on $x\le(\log n)^3$; the two choices are interchangeable.) Without a range the statement is false: for $d=1$ and a
standard normal predictor and residual, the moment generating function of $W_T$ is $(1-t^2/n)^{-n/2}$, infinite for
$\lvert t\rvert\ge\sqrt n$. Items 2 (Theorems 2.8.1, 4.6.1, 6.2.1) and 3 are templates for the shape, not support.

**Noise events — (R1), SC.** (N1′) $\lvert\lVert e\rVert^2-N\rvert\le CK^2(\sqrt{Nt}+t)$, rowwise Bernstein for
$\varepsilon_i^2-1$. Intercept event $\bar\varepsilon^2\le2K^2t/n$. Score event: for every $T$ with $\lvert T\rvert\le q$,
$\lVert W_T\rVert^2\le\varkappa_n(d+2\sqrt{dx_d}+2x_d)$ with $x_d=d\log(ep)+t$ (SC(b), union over $T$; A3), and the same
for every block $W_{J\mid S_0}$, $W_{S_0}$. The scale event, which also gives a non-constant response, follows.

**Sample projections on these events (the step that $\mathcal E_3$ alone does not give).** Fix $T=S_0\cup J$ and the
block whitening $u_i=(u_{i,0},u_{i,J\mid0})$. The column spaces of $X_{S_0}$ and $X_T$ are those of the centred whitened
matrices, so with $\widehat G=n^{-1}\sum(u_i-\bar u)(u_i-\bar u)^\top$ in blocks, $s_0=W_{S_0}-\sqrt n\,\bar u_0\bar\varepsilon$,
$s_J=W_{J\mid S_0}-\sqrt n\,\bar u_J\bar\varepsilon$,
$$\lVert(P_{S_0\cup J}-P_{S_0})e\rVert^2=\rho^\top\widehat G_{JJ\cdot0}^{-1}\rho,\qquad\rho:=s_J-\widehat G_{J0}\widehat G_{00}^{-1}s_0 .$$
The second term of $\rho$ can be nonzero when $s_J=0$. On $\mathcal E_3(q)$ and the noise events:
$\lVert\widehat G_{J0}\rVert\le2\delta_n$, $\widehat G_{00},\widehat G_{JJ\cdot0}\succeq(1-2\delta_n)I$,
$\sqrt n\lVert\bar u\rVert\lvert\bar\varepsilon\rvert\le m_nK\sqrt{2t}$, and $\lVert W_{S_0}\rVert^2\le C\varkappa(s_0+x_{s_0})$. Hence
$$\lVert(P_{S_0\cup J}-P_{S_0})e\rVert^2\le(1+5\delta_n)\big(\lVert W_{J\mid S_0}\rVert+\Delta_n\big)^2,\qquad
\Delta_n:=2m_nK\sqrt{2t}+5\delta_n\sqrt{C\varkappa(s_0+x_{s_0})}.$$
With $\lVert W_{J\mid S_0}\rVert\le R_0=O(\sqrt{j\log n+t})$, $j\le q$, $t=O(\log n)$: $R_0\Delta_n=O((\log n)^{5/2}/\sqrt n)=o(1/\log n)$.
So the additive error is explicit and $o(1/\log n)$. For the whole set, $\lVert P_Te\rVert^2\le(1+3\delta_n)(\lVert W_T\rVert+m_nK\sqrt{2t})^2$.
*Order of the steps in a moment bound:* on the design event, first bound the determinant ratio pointwise by (DG),
$[c_D(n+1)]^{-j}$; then replace the projection by $W_{J\mid S_0}$ as above; then take the unconditional expectation of
$e^{\lambda'\lVert W_{J\mid S_0}\rVert^2/2}\mathbf 1\{\lVert W_{J\mid S_0}\rVert\le R_0\}$ by SC(c).

**Density (i) — (R2), A5, A6, A10.** X1–X3 verbatim on these events. Sizes in $(d_t,\bar m_n]$: Lemma V(a)
(deterministic), (DG), SC(c) with $\lambda\in(\frac{2A}{2A+1},\frac1{\varkappa_n})$ in place of (F4); the ratio of the sum
over $J$ is $C\,n^{A(1-\lambda)-\lambda/2}$, with negative exponent iff $\lambda>\frac{2A}{2A+1}$, and such
$\lambda<1/\varkappa$ exists iff $\varkappa<1+\frac1{2A}$. Sizes above $\bar m_n$ are absent from $\Pi^w$; every bound is a
ratio $\ell(S)/\ell(S_0)$ or conditional on $S$, so it holds for $\Pi^w$. Then L-HELL, (H-id), Lemma T as in
`wave2/D/PROOF.md` §6. The constants do not involve $c_w$; the window does, through $n_c$ at $c=c_w+s_{\mathcal C}$ and
$\delta_n$.

**Selection (ii) — A7′$^\varkappa$(a), A7′(b).** (G1)–(G4) from the noise events. In (G4) the union is over
$\lvert J'(S)\rvert\le j_0^\varkappa$, so the constant is
$$C_*(s_0,A,j):=2s_0+3[Aj+s_0+\log(j+1)+1]\ \text{ at }j=j_0^\varkappa,\qquad
C_{\rm sel}(s,A,\varkappa):=4\Big\{\max_{1\le s_0\le s}\max\big\{4\varkappa\,C_*(s_0,A,j_0^\varkappa),\,32[s_0(A+1)+2]\big\}\Big\}^{1/2}.$$
At $\varkappa=1$ this is $C_{\rm sel}(s,A)$ (the strict inequality $C_\beta>C_{\rm sel}$ absorbs $\varkappa_n/\varkappa\to1$).
Supersets: `lem:onesup` deterministic; the projection step above; Markov at the power
$\lambda=\varkappa_n^{-1}(1-1/\log n)$ with SC(c): per-predictor factor
$q_n\le C\,p^{1-\lambda}n^{-\lambda/2}(\log n)^{1/2}$ and $\sum_J\mathrm{BF}_J=O_P(q_n^{1/\lambda})=O_P(r_{n,\varkappa})$.
Underfitting: `lem:SvsSp`, `lem:signal`, `lem:signalgain`, `lem:assemble` deterministic on the events; the tail beyond
the floor window must beat $(2p)^{s_0}(n+1)^{s_0/2}$, which needs $j\,\vartheta>(A+\frac12)s_0$, hence $j_0^\varkappa$.
L-POST deterministic. L-RAND is not used.

### 5.4 Every assumption is used

| Assumption | Part I | Part II |
|---|---|---|
| A9″ | target; i.i.d. rows in SC and all events | target; reference experiment |
| (R1) | SC(a) (exponential moment), (N1′), intercept and scale events | — |
| (R2) | SC(a) (variance); fractional moment; rate, $j_0^\varkappa$, $C_{\rm sel}$ | — |
| (FG-0) or (FJ) | — | (FG-0) implies (FG) by §2.3. Apply the family proposition to (FG) or (FJ) to obtain (K). |
| A10 | $s_0\le s_{\mathcal C}$; the window $c_w+s_{\mathcal C}$ | A2 of the reference |
| cand. A3 | union bounds; exponent $A(1-\lambda)$ | Thm D, S on the reference |
| cand. A4 | L-DES, $\mathcal E_3$, SC(a) | same |
| cand. A5 | weak floor, (DG) | same |
| cand. A6 | (E), (C; $M'$) | same |
| cand. A7′ | (ii)(b) beta-min; (a) at $\varkappa=1$ | (ii) |
| A7′$^\varkappa$(a) | (ii), when $\varkappa>1$ | — |

### 5.5 What changes from the current proof

| Current | Part I | Part II |
|---|---|---|
| R-M1(a): A9′ = A1, then Thm D, S | cores re-run with i.i.d.-row events | Thm D, S on the reference, then (K) |
| noise events given $X$ | Lemma SC, rowwise Bernstein | unchanged (reference) |
| (F4), `lem:chi`(b) | SC(c); Markov at power $\lambda<1/\varkappa_n$ | unchanged |
| `lem:num` for $\lvert S\rvert>m$ | not needed ($\Pi^w$) | unchanged |
| L-RAND (U), (Q) | not used | unchanged |
| $j_0$, $C_{\rm sel}(s,A)$, $r_n$ | $j_0^\varkappa$, $C_{\rm sel}(s,A,\varkappa)$, $r_{n,\varkappa}$ | unchanged |

Phase-2 size. Part II: small (the transfer is short; the work is the line check of §5.2 and of the counterexamples).
Part I: large (Lemma X and T03♯ re-run without conditioning on $X$, Lemma SC, $\mathcal E_3$).

---

## 6. Ramifications

### 6.1 Options (the owner selected A)

Options A and B share Part II for the method's own posterior. Part I adds a result for the size-capped posterior.

| Option | What it is | What it states and costs |
|---|---|---|
| **A** | Corollary 2G = Part I + Part II (this draft) | Two posteriors with different guarantees. For the method's posterior it covers what B covers and no more. Part I concerns the method with cap $\bar m_n\le c_w\log n$, on any admissible design. Cost: both cores re-run without conditioning on $X$ (Lemma X, T03♯, Lemma SC, the sparse design event); two mechanisms, two rates, two sets of constants in one statement. |
| **B** | Part II only, on the family hypotheses | The method's posterior, with the rate and selection constants of Corollary 2, for (FG-0) and (FJ). Remark (5) records local departures, the fourth-moment variant and the wider (FG), with their respective conclusions. The comparison fails for jointly Gaussian candidates with a fixed independent lattice residual and for independent sign designs with $p\ge2n$ and a fixed independent residual with $EU^4\ne3$. |
| **C** | Part I only | The size-capped posterior only, on any admissible design; nothing for the method's PIPs, HPM, MPM. Its assumptions, (R1) and (R2), are the ones that pass on standard literature. Cost: as Part I of A. Making it a result about the method would mean changing the method's cap, which is a method decision and is not proposed. |
| **0** | Keep Corollary 2 under A9′; record the findings as remarks | Nothing new is proved. The map U1–U11, the counterexamples, the examples and the open problem stand whatever is chosen. |

**Selected forms.** Part I uses fixed $\varkappa$ (L-30), rate $r_{n,\varkappa}$ and the enlarged floor L-31. The values $j_0^\varkappa$ and $C_{\rm sel}$ grow without bound near the threshold. The budget is small ($\varkappa<1.5$ at $A=1$, $<1.25$ at $A=2$), and nonlinearity spends it too. Necessity is shown for exact selection only and only in the strict case (G-c line-checked, A's example a sketch). The boundary and part (i) are open. Part II states the two family hypotheses. Inequality (K) is internal.

Not adopted (judge): the comparison conditions as assumptions; the size control as a hypothesis (round-1 items 15–17
do not support it: item 15 NOT VERIFIED, item 16's cap is not what gives consistency; the experiment P-SZ is
withdrawn); the near-A9′ case as an option (a remark of §2.5).

### 6.2 Ledger under Option A

The six rows below have passed on main. Their exact statements are printed in §§2.1–2.3. The proofs use the tests in the following roles.

| Row | Used by | Recorded test |
|---|---|---|
| L-28 A9″ | Parts I and II | Route F (Fundamental): the sampling model, with the conditions under which the target (the best linear predictor from the candidates, its support and its residual variance) exists, is unique and is not degenerate; A8(a) in array form. Literature, verified, same form: Bühlmann and van de Geer (2015), §3, (5)–(6), arXiv:1503.06426v1 pp. 3–4 (i.i.d. rows; linear projection with an error uncorrelated with, not independent of, the predictors; target support $\{j:\beta^0_j\ne0\}$). |
| L-29 (R1) | Part I | Route L (Literature), same form: Gao, van der Vaart and Zhou (2020), noise condition (6), arXiv:1506.02174v2 p. 7 (a sub-Gaussian bound with a fixed constant on the noise about its mean, under a Gaussian working likelihood; (R1) is that bound for one residual, in moment-generating-function form). Differences: there the design is fixed, the noise level is known, and the prior constant is taken above a threshold that depends on the sub-Gaussianity number. Here the residual may depend on the candidates; (R1) does not restrict that dependence, (R2) does. Not support: Bühlmann and van de Geer (2015) (a moment condition); Rossell (2022) (Gaussian errors). Under the full model with L-01, L-02, L-04, L-06 and L-10 it holds, for $n$ beyond the L-04 onset, with $K^2\le3(1+2L^2\bar\kappa)$ (derivation in the theorem file, §2.2). L-02 is needed: L-04 covers only directions with at most $c\log n$ nonzero entries, and with a dense full signal the implication fails (example in the theorem file). |
| L-30 (R2), fixed $\varkappa$ | Part I | Route L (Literature). Same form for one adjusted coordinate, so weaker: Buja et al. (2019), Definition 11.4 and Lemma 11.4, arXiv:1404.1578v4 p. 22 (the ratio of asymptotic variances; it equals 1 when the conditional mean squared error is constant or independent of the adjusted regressor). Same mechanism: Rossell (2022), Proposition 7, arXiv:1806.04071v7 pp. 17–18 (the largest eigenvalue of the variance-inflation matrix enters as the power $1/\bar\lambda_{tm}$ of the prior odds; Gaussian errors, fixed design, known covariance). Supporting: Lv and Liu (2014), Theorems 1–2, arXiv:1005.5483v2 pp. 6–7 (fixed model, no threshold). Under L-04 and (R1) the display holds with some $\varkappa\le CL^2K^2$, so the assumption is the bound $\varkappa<1+1/(2A)$. No cited source has this numerical bound; it belongs to this method. It is shown necessary for exact selection only, in the strict case $A(\varkappa-1)>\tfrac12$ (G-c, line-checked; one further example, a sketch); the boundary, the density part and individual designs are open. |
| L-31 A7′$^\varkappa$(a) | Part I(ii) | Route L (Literature), the route of L-07(a): implied by (4.5) of Zhang and Huang (2008), arXiv:0808.0967v1 p. 14, with $\varphi^2=\rho_*/\rho^*$; that condition bounds every set, so the larger window is covered. $j_0^\varkappa$ is a fixed integer for fixed $(s,A,\varkappa)$ and grows without bound as $\varkappa\uparrow1+1/(2A)$. |
| L-32 (FG-0) | Part II | Route L (Literature), same form, narrower: an instance, with one discrete variable, of the conditional Gaussian model of Lee and Hastie (2015), §2, eqs. (4)–(5), arXiv:1205.5012v3 p. 4 ('the continuous variables conditioned on the discrete are multivariate Gaussian with common covariance, but with means that depend on the value of the discrete variables'). Ours, not the paper's: the three levels entered as one numeric candidate, the fixed cell probabilities, the affine cell means of the other candidates, and the bound on the range of $m$ in units of $\tau$. The paper is about structure learning; it supports that the model class is standard, not any statement about posteriors. Derived in the theorem file (§2.3): the projection residual is $h(W)+\tau e$, with $e$ standard normal and independent of the candidates; its conditional variance is constant and its mean is nonlinear in $W$ unless $m$ is affine. Not covered by this row: unequal conditional variance, an omitted discrete factor, a covariate that is not a candidate. |
| L-33 (FJ) | Part II | Route L (Literature), implied by a verified stronger condition: the model of Yi and Neykov (2024) with a Gaussian design, arXiv:2108.07630v3 p. 1 ('$\varepsilon\sim U([-a,a])$ … we will additionally assume that $\varepsilon$ is independent of $x$') and Example 2.10, p. 9 ('Suppose $x\sim N(0,\Sigma)$, where $\Sigma$ has smallest eigenvalue $\lambda_{\min}>0$'), satisfies (FJ): for every $a$ the standardised residual is uniform on $[-\sqrt3,\sqrt3]$, with density $1/(2\sqrt3)$ and $\operatorname{Cov}(U,U^2)=\operatorname{diag}(1,\tfrac45)$ (derived). Supporting, same source, p. 2: their proofs extend to 'continuous, symmetric, bounded noise'. Differences: (FJ) asks a bounded density and no symmetry, and allows a mean vector and an intercept. The paper concerns a non-Bayesian estimator and gives no comparison of laws. Known limit: a bounded density without bounded support is not enough (standardised $t_3$; theorem file, §4.2). |

Remark (5c) uses (FG) without a ledger row. The family proposition and transfer lemma use (K) internally.

**Tests and notes for existing rows.**
- **L-10, passed Test:** "Route L (Literature). Same form and strength: a fixed bound on the number of nonzero
  coefficients of the target, as in the verified items of L-02 (Song and Liang (2015), strict sparsity (4), p. 950;
  Narisetty and He (2014), Condition 4.3, arXiv:1405.6545v1 p. 11; Johnson and Rossell (2012), §2, JASA p. 651). Here
  the target is the best linear predictor from the candidates. Same object: Bühlmann and van de Geer (2015),
  assumption (A5)(b), arXiv:1503.06426v1 p. 5, a sparsity condition on the projection itself,
  '$s_0=\lvert S_0\rvert=\lVert\beta^0\rVert_0^0=o(\sqrt n/\log(p))$' (growing sparsity allowed; a fixed bound is a
  special case). Two sufficient routes, same source: Corollary 1, p. 8 (block dependence:
  $\lVert\beta^0\rVert_0^0\le b_{\max}^2\lvert S_{f^0}\rvert$, with their bounded covariates); Proposition 3, p. 8
  (jointly Gaussian covariates: $S_0\subseteq S_{f^0}$). With a fixed number of variables in the conditional mean, and
  a fixed block size or Gaussian candidates, these give a fixed bound. The source does not show that the projection
  is sparse under a general law; it says the opposite (§3.2, p. 6: 'the projected parameter … is not necessarily
  sparse'), and it is not cited for that. With a nonlinear mean and dependent non-Gaussian candidates the projection
  can be dense with small entries (example in the theorem file, §4.3); A10 is then a strong restriction. The use of
  Proposition 3 for $E[y\mid x_{\mathcal C}]$ under a general law is derived in the theorem file, not quoted."
  Evidence: B1 R2 `CITE_VERIFY.md`, V-L10 (VERIFIED for the form and the two routes; NOT VERIFIED for sparsity under a
  general law); T2 R1 `CITE_VERIFY.md`, items 1(b), 3(a), 16.
- **L-07, Note 3:** "Candidate form under a general law (Corollary 2G): the effects are
  coefficients of the best linear predictor from the candidates, in units of the residual standard deviation
  $\sigma_{\mathcal C}$. A nonlinear conditional mean with dependent non-Gaussian candidates can give a dense vector with
  small nonzero effects; A7′(b) then fails, and candidate beta-min is a separate restriction (theorem file, §4.3)."
- **uses** L-03, L-04, L-05, L-06 (passed), L-07 (passed; Part II, and Part I at $\varkappa=1$), L-10 (test above),
  L-28. **L-01:** usage note only (A1 holds for the reference by construction). **L-09:** unchanged.
- No row: the size control (SZ), (SZ-P); the qualitative and polynomial comparison conditions of round 1 (rejected).

### 6.3 Effect on Theorems 1–5 and Corollary 1

- **Theorems 1, 2, Corollary 1:** unchanged (they keep A1). Their conclusions are inputs of Part II.
- **Theorem 3 (Thm M):** unchanged; consistent (for fixed $|\mathcal C|$ no bound on $\varkappa$ is needed). If
  $\bar m_n\ge\min\{p,\lfloor n/2\rfloor\}$, possible when $p\le c_w\log n$, Part I is a rate version for slowly growing
  candidate sets.
- **Theorems 4–5:** not touched. Theorem 5's bridge speaks about $\Pi$; Part I speaks about $\Pi^w$, which the engine
  does not compute.
- **Paper wording:** [LS] §3 "Not targeted: a general response law in growing dimension" would change under A, B or C.

### 6.4 Open points

1. The model size of $\Pi$ under (R1)–(R2) on a general design: no proof, no counterexample.
2. Lattice residuals with Gaussian-innovation designs: (K) fails, although the posterior may behave. An argument
   through the kernel of §5.2 instead of (K) might admit them (council remark; not attempted).
3. A version of (R2) that allows inflation along a bounded number of directions (true in (FG)).
4. Necessity of $A(\varkappa-1)<\frac12$ for part (i); the boundary $A(\varkappa-1)=\frac12$; individual designs.
5. (R1) with sub-exponential tails; with polynomial moments the bound $n^{-c_HM}$ for every $M$ cannot hold.
6. Not claimed: the expectation form; almost-sure statements.
7. To be line-checked in phase 2: §5.2 steps 2–4 and the Fourier bound; A's counterexample; the Part I cores.

### 6.5 Literature items

**Round-1 items, with the verifier's verdicts (`round1/CITE_VERIFY.md`) and their role now.**

| # | Reference | Verdict | Role in this draft |
|---|---|---|---|
| 1 | van der Vaart (1998), Lemma 6.4 | UNREACHABLE | none (carries no test) |
| 2 | Vershynin (2018): Lemma 2.7.7; Thms 2.8.1, 4.6.1, 6.2.1 | 2.7.7, 2.8.1, 6.2.1 verified as theorems; not support for the constant $\varkappa$ or for $\mathcal E_3$ | Lemma 2.7.7: the only citation of SC(a), and the step is also proved in the file. The three theorems: template, not support |
| 3 | Hsu, Kakade, Zhang (2012), Thm 1 (arXiv numbering) | verified as a statement | template for the shape of SC(b), not support |
| 4 | Laurent, Massart (2000), Lemma 1 | verified (preprint) | the Gaussian tail SC(b) is compared with |
| 5 | Buja et al. (2019), Def. 11.4, Lemma 11.4 | verified; weaker than (R2) | (R2), route |
| 6, 7 | White (1980), (1982) | UNREACHABLE | none |
| 8 | Lv, Liu (2014), Thms 1–2 | verified; no threshold | (R2), supporting |
| 9 | Bühlmann, van de Geer (2015) | verified for A9″; not for (R1) | A9″ (L-28). For the L-10 test see V-L10 below |
| 10 | Wainwright (2019), Thm 7.13 | UNREACHABLE (with the owner) | (R1), supporting only |
| 11 | Rossell (2022), Prop. 7 | verified for the (R2) analogue; not for (R1) | (R2), route |
| 12 | Gao, van der Vaart, Zhou (2020), (6), Thm 4.1 | verified, with differences | (R1), route; §2.6 point 1 |
| 13 | Rudelson, Vershynin (2015), Thm 1.1 | verified | §2.6 point 3, a heuristic |
| 14 | Odlyzko (1988) | verified | §2.4, failure of (K) for sign designs |
| 15–17 | Narisetty–He; Yang–Wainwright–Jordan; Castillo et al. | NOT VERIFIED; verified with a flag; verified | not adopted (they concerned the size control as a hypothesis) |

**Theorem 2 records used for existing assumptions.** Items 1(b), 3(a) and 16 support the fixed sparsity bound in L-10. Item 9(c) supports the enlarged floor L-31. The unconfirmed Theorem 2 design and noise matches are not used as support for either Part II family.

**Round-2 records (`round2/CITE_VERIFY.md`).**

| Record | Source and version read by the verifier | Verified | Not verified / limit | Used for |
|---|---|---|---|---|
| V-E6 | Lee and Hastie (2015), Learning the structure of mixed graphical models, *J. Comput. Graph. Statist.* 24(1), 230–253, DOI 10.1080/10618600.2014.900500; arXiv:1205.5012v3, §2, eqs. (3)–(5), pp. 4–5 | claim 1: given the discrete variables the continuous ones are Gaussian with a common covariance and cell-dependent, additive means; hence cell location plus Gaussian innovation (the last step is the verifier's one-line consequence) | claim 2 (a hidden-factor response with noise independent of the candidates' innovation): not in the paper; true only when the factor does not shift the candidates. The paper gives neither a fixed law of $W$ nor uniform bounds; it is about structure learning | (FG-0), L-32 (same form, narrower); §2.3, §6.2 |
| V-E7 | Yi and Neykov (2024), Non-asymptotic bounds for the $\ell_\infty$ estimator in linear regression with uniform noise, *Bernoulli* 30(1), 534–553, DOI 10.3150/23-BEJ1607; arXiv:2108.07630v3, p. 1 and Example 2.10, p. 9 | the model "Gaussian design, independent uniform error" is studied (an instance of (FJ)) | nothing about posteriors or about a comparison of laws; their extension remark needs symmetric bounded noise, (FJ) does not | (FJ), L-33 (implied by their stronger Gaussian-design uniform-noise model); §2.3, §6.2 |
| V-L10 | Bühlmann and van de Geer (2015), *Electron. J. Statist.* 9(1), 1449–1473, DOI 10.1214/15-EJS1041; arXiv:1503.06426v1: (A5) p. 5; Prop. 2(2) p. 7; Cor. 1 and Prop. 3 p. 8; §3.2 p. 6 | the form (sparsity of the projection is an assumption; growing sparsity allowed) and two sufficient routes (block dependence; Gaussian candidates, $S_0\subseteq S_{f^0}$) | sparsity of the projection under a general law (the paper says it need not hold, p. 6). Prop. 3 is stated for an error independent of the covariates; its use for $E[y\mid x_{\mathcal C}]$ is derived here | L-10 test; §4.3 |

No other new source is cited. Unreachable sources remain items 1, 6, 7, 10 (full references in
`round1/CITE_VERIFY.md`); only item 10 could still add support, for (R1).

### 6.6 Empirical items

None is proposed and none is needed under Options A, B, C or 0. No experiment was run. No experiment runs without HQ
approval.

---

## 7. Separable proposal (J2-1, point 7): a third family for Part II, (FG-H)

Submitted by Prover-F; Prover-A submitted no optional family. **Nothing in §§0–6 depends on this section.** If it is
rejected, delete §7, the last row of the Round-3 changes table, merge notes 2–3 and the pointer sentence at the end
of §0 item 5; the statement, the assumptions and the proofs need no edit. If it is accepted, make the
substitutions of §7.5. The council must re-derive §7.2. No new citation is used.

### 7.1 Exact proposed row text

**(FG-H) Gaussian candidates and response given an omitted factor.** The candidate rows are $N(m_n,\Sigma_n)$ with $\Sigma_n$ nonsingular. A factor $H$ with a fixed number of levels is independent of the candidates and is not a candidate. Given $H$ and the candidates, $y$ is normal with mean $c(H)+d^\top x_{\mathcal C}$ and variance $\tau^2$, and $\{\max c-\min c\}/\tau\le C_0$ for a fixed $C_0$.

Conventions (outside the row text): the maximum and minimum of $c$ are over the levels of positive probability; the
probabilities of the levels may change with $n$; $c$, $d$, $\tau$, $m_n$, $\Sigma_n$ may change with $n$.

*Plain English:* the candidates are jointly normal. An unobserved factor with a few levels, independent of the
candidates, shifts the mean of the response; given the factor and the candidates the response is normal with constant
variance, and the shifts are bounded in units of that standard deviation. The unexplained part is then a mixture of
normal laws, independent of the candidates. Example: the full model A1 with an omitted binary predictor $x_O$ that is
independent of jointly normal candidates, with $\lvert\beta^*_O\rvert/\sigma_*$ bounded (E3): $H=x_O$,
$c(H)=\beta^*_OH$, $d=\beta^*_{\mathcal C}$, $\tau=\sigma_*$.

### 7.2 Derivation: (FG-H) implies (FG), with constants that depend only on $C_0$

1. Write $y=c(H)+d^\top x_{\mathcal C}+\tau e$, with $e$ standard normal and independent of $(H,x_{\mathcal C})$.
2. $H$ is independent of the candidates, so $c(H)-Ec(H)$ is uncorrelated with them, and so is $e$. Hence the best
   linear predictor of $y$ from the candidates is $Ec(H)+d^\top x_{\mathcal C}$, and the projection residual is
   $\varepsilon_{\mathcal C}=h(H)+\tau e$, $h(H):=c(H)-Ec(H)$, with $\sigma^2_{\mathcal C}=\operatorname{Var}(c(H))+\tau^2$.
3. This is (FG) of §2.3 with $k=0$: $w\equiv1$ (so $E[ww^\top]=1$ and $c_0=1$); $x_{\mathcal C}=m_n+\Sigma_n^{1/2}z$ with
   $z$ standard normal; $V=h(H)/\sigma_{\mathcal C}$; $a_n=\tau/\sigma_{\mathcal C}$; $z$ is independent of $(V,e)$ because
   $H$ and $e$ are independent of the candidates; $E[wU]=EU=0$ and $EU^2=1$.
4. Constants. Put $R=\max c-\min c\le C_0\tau$. Then $\lvert h\rvert\le R$, so $\lvert V\rvert\le R/\sigma_{\mathcal C}\le C_0$;
   and $\operatorname{Var}(c(H))\le R^2/4$, so $\sigma^2_{\mathcal C}\le\tau^2(1+C_0^2/4)$ and
   $a_n\ge a_0:=(1+C_0^2/4)^{-1/2}$. No bound on the level probabilities and no eigenvalue floor is needed, because
   $k=0$.
5. By the family proposition (§5.2), (K) holds with constants that depend only on $C_0$, and the transfer lemma
   (§5.1) gives Part II.

The residual is independent of the candidates, so the ratio of (R2) is 1; the family adds no unequal conditional
variance. If the factor shifted the candidates as well, step 2 would fail: the projection coefficient would differ
from $d$ and the residual would contain a normal term correlated with $z$ (V-E6, flag 2). The bound on $R/\tau$ is
what excludes the council's example E3 with $\beta^*_O=n^{1/4}$, $\sigma_*=1$ (§4.2).

### 7.3 Proposed test (route)

"Route L (Literature), same form, narrower: an instance, with one discrete variable, of the conditional Gaussian model
of Lee and Hastie (2015), §2, eqs. (4)–(5), arXiv:1205.5012v3 p. 4 ('the continuous variables conditioned on the
discrete are multivariate Gaussian with common covariance, but with means that depend on the value of the discrete
variables'): given $H$ the vector $(x_{\mathcal C},y)$ is Gaussian with a common covariance, and only the mean of the
response depends on $H$. Ours, not the paper's: the factor is not observed and is not a candidate, it does not shift
the candidates (independence), and the bound on the range of $c$ in units of $\tau$. The paper is about structure
learning; it supports that the model class is standard, not any statement about posteriors. Derived in the theorem
file (§7.2): the projection residual is $c(H)-Ec(H)+\tau e$, with $e$ standard normal and independent of the
candidates and of $H$; it is independent of the candidates and is a finite mixture of normal laws. Not covered by
this row: a factor that shifts the candidates, unequal conditional variance."
Evidence: B1 phase 1 R2 `CITE_VERIFY.md`, V-E6 (claim 1; the verifier's flag 2 records the same derivation for a
factor that does not shift the candidates). This is the route the judge named for such a row (J2-1, point 7).

### 7.4 What it adds, and what it does not

- Adds to the hypotheses of Part II: the omitted discrete factor independent of jointly Gaussian candidates, which
  contains E3 (the omitted binary predictor; with independence added, the example of [LS] in which A9′ fails).
- Does not add: unequal conditional variance (still Remark (5c) only); a factor that depends on the candidates; a
  design that is not jointly Gaussian.
- Users: Corollary 2G Part II. No existing row text changes; no theorem is marked REVISIT.

### 7.5 If (FG-H) is accepted: the exact substitutions

1. §3, Part II, heading and first sentence: "**Part II (three families of laws; the method's posterior).** Assume that
   the law of the candidate data satisfies (FG-0), (FG-H) or (FJ)."
2. §3, Part II(i): "depending only on the three cell probabilities and $C_0$ in (FG-0), on $C_0$ in (FG-H), or on the
   law of $U$ in (FJ)".
3. §3, *Limits of Part II*: "The comparison holds for (FG-0), (FG-H) and (FJ)."
4. §3, Remark (5c), last two sentences: "(FG) is not a hypothesis of the corollary; only its sub-families (FG-0) and
   (FG-H) have a credibility record. (FG) contains unequal conditional variance through the covariates."
5. §3, plain English of Part II: "in three cases"; after case (1) insert "(2) The candidates are jointly normal, and
   an unobserved factor with a few levels, independent of the candidates, shifts the mean of the response by amounts
   that are bounded in units of the noise; given the factor and the candidates the response is normal with constant
   variance (for example an omitted binary predictor). The unexplained part is then a mixture of normal laws,
   independent of the candidates."; the present case (2) becomes (3).
6. §4.1: key, "(FG-0), (FG-H) or (FJ)"; row E3, Part II: "yes when the candidates are jointly Gaussian and
   $\lvert\beta^*_O\rvert/\sigma_*$ is bounded: (FG-H) with $H=x_O$, $c(H)=\beta^*_OH$, $\tau=\sigma_*$"; rows E2 and E5b,
   Part II: add "(FG-H) when its hypotheses hold".
7. §2.3: the row text of §7.1 (pointer "Ledger L-xx" once the manager assigns it), its plain English and the
   derivation of §7.2 are placed after (FJ); the family-proposition bullet and the heading of §5.2 read "(FG), hence
   (FG-0) and (FG-H), and (FJ)"; "Where (K) holds" adds (FG-H).
8. §0 item 3 ("three families", with the clause "**(FG-H)** jointly Gaussian candidates with an omitted factor
   independent of them"); §4.2, the E3 bullet title ("… in Part II"); §5.4, row "(FG-0), (FG-H) or (FJ)"; §6.1,
   Option B; §6.2, a row for (FG-H) with the test of §7.3.
9. Ledger: a NEW row with the text of §7.1 and the test of §7.3.
