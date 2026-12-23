# B1, phase 1, round 1 — MERGED (Prover-F, from DRAFT_F and DRAFT_A)

**Item:** B1, Corollary 2 (Cor M1, many candidates, $p\le n^A$) without the Gaussian residual A9′.
**Base:** `dept/theory-b1`; DRAFT_A at `a96120b6`; [LS] = `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` v1.1.
**Status of everything below:** a proposal and proof sketches. Nothing is line-checked. No literature source was opened
by me; every citation is for the Sonnet verifier and none is marked verified. No experiment and no numerical check was
run. Where a step comes from DRAFT_A and I re-derived it, I say so; where I did not, I say that too.

## Merge notes

**Choice: a unified version.** The two drafts found two different mechanisms. Neither contains the other, and each
covers what the other cannot. The merged corollary has two parts, one per mechanism.

**From A (kept).**
- The comparison mechanism: every data event in Thm D and Thm S is a function of the empirical moment matrix
  $H_n=n^{-1}[\mathbf 1,X,y]^\top[\mathbf 1,X,y]$, so the conclusions transfer from a Gaussian reference experiment to
  any law whose $H_n$ is one-sidedly contiguous to the reference's (C), with the polynomial version (R). This gives the
  **method's own posterior**, all model sizes included. It is Part II below.
- The three proved families (§4.1, §5.2): Gaussian-innovation designs with a residual that depends on a fixed number
  of bounded covariates; jointly Gaussian candidates with an independent bounded-density residual; $n^{-1/2}$
  departures on any design. I re-derived the row-rotation step and the density comparison and found them sound as
  sketches.
- The bounded, conditionally centred counterexample at $p=n$ (§4.2).
- The population part of L-09 with finite second moments; the reading of the target; three literature items; extra
  line references in §1.

**From F (kept).** The primitive conditions (R1) sub-Gaussian residual and (R2) score-variance ratio $\varkappa$ with
$2A(\varkappa-1)<1$; the window form (Part I); the finding that the size tail rests on the identity
$E[m_b(S)/f_0]=1$; the list of uses with file and line.

**Conflicts and resolution.**

| Point | A | F | Resolution |
|---|---|---|---|
| Kind of assumption | high-level comparison of laws of $H_n$ | primitive tail and second-moment conditions | both, as Parts II and I |
| Models above $c\log n$ | covered, by transfer | needed the size hypothesis (SZ) | (C) or (R) implies (SZ) (§2.5). (SZ) is no longer proposed as an assumption; it is a bridge remark |
| Rate and constants | those of Cor 2 ($r_n$, $C_{\rm sel}(s,A)$, $j_0$) | $r_{n,\varkappa}$, $C_{\rm sel}(s,A,\varkappa)$, $j_0^\varkappa$ | each is right in its own part; they agree at $\varkappa=1$ |
| Unequal variance | false with an unrestricted scale factor (counterexample) | allowed up to $2A(\varkappa-1)<1$ | consistent: A's example has $\varkappa=3$ at $A=1$ (§2.4) |
| Tails of the residual | finite fourth moment suffices in one family, in probability only | (R1) required | no conflict: different parts |
| Lattice residual (e.g. Rademacher) | excluded: (C) fails | covered, window form | no conflict |

**How the two mechanisms relate** (details and sketches in §2.4):
- (C) does **not** imply (R1)–(R2): A's Student residual satisfies (C) and not (R1); a gated-variance member of A's
  first family satisfies (C) and (R) with $\varkappa=2.5$, beyond $1+1/(2A)$ for every $A\ge1$.
- (R1)–(R2) do **not** imply (C): a Rademacher residual independent of Gaussian candidates has $\|U\|^2=n$ exactly,
  an event of reference probability zero. For i.i.d. sign designs with $p\ge2n$, (C) fails for every independent
  residual with $EU^4\ne3$.
- A's counterexample is **consistent** with the threshold and unrelated to (SZ): in the terms of (R2) it has
  $\varkappa=3$, $A=1$, and the threshold analysis predicts posterior odds against the target of order
  $n^{A(\varkappa-1)-1/2}=n^{3/2}$, which is A's own figure. The failing model has two predictors, inside the window.
- A's first family shows that the supremum in (R2) is **not necessary**: inflation along a fixed number of directions
  is harmless there. (R2) stays as a sufficient condition; the refinement is an open point.

**Dropped.** From A: nothing mathematical; the empirical diagnostic is listed as optional only (§6.6). From F: (SZ) as
a proposed assumption.

---

## 0. Result in brief

1. A9′ is used in three ways (§1): tails and concentration; the exact constant of the null scores; and the identity
   $E[m_b(S)/f_0]=1$, which controls every model size up to $n/2$ with no design condition.
2. **Part I (primitive conditions, any admissible design).** With (R1) and (R2), $2A(\varkappa-1)<1$, Corollary 2 (i)
   and (ii) hold for the posterior restricted to models of at most $c\log n$ predictors, at the rate
   $r_{n,\varkappa}=p^{\varkappa-1}\sqrt{(\log n)^\varkappa/n}$ ($=r_n$ at $\varkappa=1$). No independence, no linear
   conditional mean, no equal variance.
3. **Part II (method's posterior, comparison condition).** With (C), Corollary 2 holds as it stands (rate $r_n$, same
   constants; (i) in probability), and with (R) part (i) keeps its polynomial bounds. (C) and (R) are proved for three
   families of laws.
4. What stays open: the method's posterior for a fixed non-Gaussian residual on a design without Gaussian
   innovations (e.g. sign designs with $p\ge2n$), where Part I gives only the window form and (C) fails.
5. Recommendation (§6.1): state the corollary as Parts I and II, with fixed $\varkappa$. No posterior-level hypothesis
   and no experiment are then needed.

---

## 1. What the Gaussian residual does in the current proof

Cor M1 has no proof of its own: `wave2/M/PROOF.md` §8.1, Lemma R-M1(a) (l.381–382; proof l.395) makes the candidate
problem an A1 instance, and §8.2 (l.416–425) applies Thm D and Thm S verbatim. So each use of A9′ is a use of A1 in
those proofs and their cores. X = `Wave3/W3-DIST/lemmas/X.md`; DIST12 = `…/DIST12.md`; P1, P3 =
`Wave3/W3-T03ACC/sources/P1/PROOF_v3.tex`, `…/P3/PROOF_v2.tex`; T03R = `…/W1-T03R/PROOF.md`. Lines marked [A] are A's
references, not re-read by me.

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
orthogonality (both drafts).

### 1.2 The owner's five properties

| Property | Used through | Verdict |
|---|---|---|
| Independence from the candidates | U2, U3 | Not needed for the sparse statistics: the posterior sees the noise through $\|e\|^2$, $\bar\varepsilon$ and score sums $X_T^\top e$, and $E(\zeta_j\varepsilon_{\mathcal C})=0$ by projection (Part I). Alternatively, only the reference experiment needs it (Part II) |
| Linear conditional mean | U2/U7 only | Not needed. (N3) follows from (N2); Part II allows a nonlinear conditional mean in its families |
| Equal variance | U4, U5: the scale of null scores is exactly $\sigma^2$ | Needed in a weak form. With many inflated null directions the bound is $A(\varkappa-1)<\frac12$, and beyond it exact selection fails (G-c; A's example). Inflation along a fixed number of directions is harmless in A's first family |
| Exact $\chi^2$ and $F$ laws | U5 ($\chi^2$); $F$ never | Not needed: only an upper bound with the right leading constant (Lemma SC), or a transfer of the final events |
| Concentration of quadratic forms | U6 | Replaceable by Bernstein and Hanson–Wright-type bounds |
| Anything else | U3; U9; U10 | U9, U10: replaceable by events. **U3 is not replaceable by a tail condition** (§2.6). Part II inherits it through the reference; Part I avoids it by restricting sizes |

---

## 2. Mechanisms and assumptions

Notation of [LS] for $\mathcal C=\mathcal C_n$, $p=|\mathcal C|$: $(\alpha_{\mathcal C},\beta^{\mathcal C})$,
$\sigma^2_{\mathcal C}$, $\varepsilon_{\mathcal C}$, $S_0^{\mathcal C}$, $f_0$, $\zeta_j=(x_j-Ex_j)/\operatorname{sd}(x_j)$.
$E\varepsilon_{\mathcal C}=0$ and $E(\zeta_j\varepsilon_{\mathcal C})=0$ hold by definition.

### 2.1 (R0) Framework — tag: CHANGES L-09 (population part; text from A)

$\mathcal C=\mathcal C_n$ is fixed before the data are seen; within each row of the array the pairs
$(x_{\mathcal C,i},y_i)$ are i.i.d.; $Ey^2<\infty$, $E\|x_{\mathcal C}\|^2<\infty$; $\operatorname{Var}(x_{\mathcal C})$ is
nonsingular; $\sigma^2_{\mathcal C}>0$.
*Credibility:* fundamental (it defines a unique non-degenerate target, as A8(a) does for Thm M).

### 2.2 Primitive conditions (Part I) — tags: NEW

**(R1) Sub-Gaussian residual.** There is a fixed $K\ge1$ with
$E\exp(t\,\varepsilon_{\mathcal C}/\sigma_{\mathcal C})\le\exp(K^2t^2/2)$ for every $t\in\mathbb R$.
*Plain English:* what the candidates leave unexplained has tails no heavier than a normal law, up to the factor $K$.

**(R2) Bounded score variance.** There is a fixed $\varkappa\ge1$ such that, for every fixed $c>0$, there is $n_c$ with
$$E\big[(w^\top\zeta_{\mathcal C})^2\varepsilon_{\mathcal C}^2\big]\le\varkappa\,\sigma^2_{\mathcal C}\operatorname{Var}(w^\top\zeta_{\mathcal C})$$
for all $n\ge n_c$ and every $w$ supported on at most $c\log n$ candidates. The theorem requires $2A(\varkappa-1)<1$.
*Plain English:* along every combination of a few candidates, the squared residual is on average at most $\varkappa$
times its overall mean. $\varkappa=1$ if the residual is independent of the candidates or
$E[\varepsilon_{\mathcal C}^2\mid x_{\mathcal C}]=\sigma^2_{\mathcal C}$. Sufficient:
$E[\varepsilon_{\mathcal C}^2\mid x_{\mathcal C}]\le\varkappa\sigma^2_{\mathcal C}$ almost surely.

$K$ and $L$ enter constants and thresholds only; the exponent depends on $\varkappa$ alone (§5.3).

*Credibility of (R1).* Fundamental: contains A9′ ($K=1$) and every bounded residual; same form as A4. Literature:
items 9–12 of §6.5. Empirical: not proposed.
*Credibility of (R2).* Fundamental: holds with $\varkappa=1$ under A9′. Literature: items 5–8 (the ratio of asymptotic
variances; the sandwich). Necessity of the threshold: the in-repo line-checked family G-c
(`Dept/a6_snr/gauss/COUNTEREXAMPLE_CHECK.md`, verdict TRUE) and A's example (§4.2). In G-c's notation
$\varrho=1/\{q+(1-q)\delta^2\}$; by my computation (to be re-checked) it satisfies (R1), A4 and (R2) with
$\varkappa=\varrho$, and the true model's posterior tends to 0 when $A(\varrho-1)>\frac12$. Since $\varrho$ ranges over
$(1,\infty)$, the threshold cannot be raised beyond its boundary under (R2) alone.

### 2.3 Comparison conditions (Part II) — tags: NEW (text from A)

**Reference experiment $G_n$.** Keep the actual $P_{x_{\mathcal C}}$, $\alpha_{\mathcal C}$, $\beta^{\mathcal C}$,
$\sigma_{\mathcal C}$; draw $x_i$ i.i.d. from $P_{x_{\mathcal C}}$ and $y_i^G=\alpha_{\mathcal C}+x_i^\top\beta^{\mathcal C}+\sigma_{\mathcal C}g_i$
with $g_i$ i.i.d. $N(0,1)$ independent of the $x_i$. Let $H_n=n^{-1}[\mathbf 1,X,y]^\top[\mathbf 1,X,y]$, with laws
$P_n^H$ (data) and $G_n^H$ (reference).

**(C) Comparison, qualitative.** For every sequence of measurable sets $B_n$: $G_n^H(B_n)\to0$ implies
$P_n^H(B_n)\to0$.

**(R) Comparison at polynomial scales.** There is a fixed $0<\eta\le1$ such that, for each fixed $b>0$ and all large
$n$, $\ \sup\{P_n^H(B):G_n^H(B)\le n^{-b}\}\le n^{-\eta b}$.

*Plain English:* events that are rare for the sample means and cross-products under the Gaussian reference are also
rare under the actual law. Only the reference has a Gaussian residual. The conditions mention no posterior, prior,
Bayes factor or support.
A single inequality $P_n^H(B)\le C\,G_n^H(B)^\gamma+e^{-cn}$ implies both, with any $\eta<\min(\gamma,1)$.

*Credibility of (C), (R).* Fundamental: A9′ gives $P_n^H=G_n^H$. Literature: contiguity as the device that transfers
vanishing-probability events (item 1); the literature supports the device, not its validity for $H_n$ in a given
design. The substantive support is analytical: the three families of §4.1, proved in §5.2. Empirical: an optional
diagnostic exists (§6.6); not required. The honest limit: (C) depends on the design (§2.4, last bullet).

### 2.4 How the two mechanisms relate (settled)

Write $U=\varepsilon_{\mathcal C}/\sigma_{\mathcal C}$.

- **(C) does not imply (R1).** A's first family with $V$ a Student variable with five degrees of freedom: (C) holds
  (in probability only), (R1) fails.
- **(C) and (R) do not imply $2A(\varkappa-1)<1$.** In A's first family take one covariate $W\in\{-1,0,1\}$ with
  $P(|W|=1)=q$, one candidate equal to $W$, and $U=c\,|W|\,\xi+a\,e$ with $\xi$ an independent sign, $e$ standard
  normal, $c^2q+a^2=1$. Then $E(U)=E(WU)=0$, and in the direction of $W$ the ratio of (R2) is
  $c^2+a^2=1+(1-a^2)(1-q)/q$: for $q=\frac14$, $a^2=\frac12$ it is $2.5$. A's argument gives (C) and (R) for this law.
  There is no contradiction with G-c: here the inflated score is a single shared variable, of order one; in G-c and in
  A's counterexample all $p$ null candidates carry independent inflated scores.
- **(R1)–(R2) do not imply (C).** (1) Jointly Gaussian candidates and an independent Rademacher residual:
  $\|U\|^2=n$ exactly; under the reference $\|g\|^2$ has a density; $\|U\|^2$ is a function of $H_n$ and the fixed
  $(\alpha,\beta,\sigma)$. So (C) fails, while (R1)–(R2) hold with $\varkappa=1$. (2) i.i.d. sign designs with $p\ge2n$
  and an independent residual with $EU^4\ne3$ (e.g. uniform). Sketch: $H_n$ determines $[\mathbf 1,X,y]$ up to a left
  orthogonal matrix $Q$. If $QX$ is again a sign matrix, its rows are sign vectors in the row space of $X$; with
  probability tending to one the only such vectors are $\pm$ the rows (Odlyzko, item 14), and $Q\mathbf 1=\mathbf 1$
  fixes the signs, so $Q$ is a permutation. Hence the multiset $\{U_i\}$ is a function of $H_n$, and
  $\{|n^{-1}\sum U_i^4-3|>\frac12|EU^4-3|\}$ has reference probability tending to 0 and actual probability tending to 1.
- **(C) or (R) implies the size control (SZ)** of §2.5 (the event is a function of $H_n$ and holds under the
  reference): in probability under (C), and with $C_{\rm sz}/\eta$ in place of $C_{\rm sz}$ under (R).
- **A's counterexample fits the threshold.** $p=n$, $x_j=2BZ_j$ ($j\ge2$), $B\sim$ Bernoulli$(\frac14)$,
  $u=h(B)e$, $h(1)=\sqrt3$, $h(0)=1/\sqrt3$, $e$ a sign. Then $E[x_j^2u^2]=4\cdot\frac14\cdot3=3$, so $\varkappa=3$ and
  $A(\varkappa-1)=2>\frac12$. Predicted log odds of the best one-predictor overfit:
  $\{A(\varkappa-1)-\frac12\}\log n=\frac32\log n$; A obtains $n^{3/2+o_P(1)}$. It is the G-c gating with a bounded
  residual ($q=\frac14$, $\delta=\frac13$), and it shows that a small $K$ does not help: the variance ratio decides.
- **Where each part applies.** Part II is broad when the candidates contain independent Gaussian innovations, because
  row rotations then hide the direction of the residual vector; for sign designs with $p\ge2n$ it reduces to
  departures that the whole residual sample cannot detect. Part I applies to every admissible design, for models of
  at most $c\log n$ predictors.

### 2.5 (SZ) Size control — a bridge remark, not a proposed assumption

**(SZ).** There is a fixed $C_{\rm sz}\ge1$ such that, for every fixed $M\ge1$ and all $n\ge n_{\rm sz}(M)$,
$P^*[\Pi\{|S|>C_{\rm sz}M\log n\mid D_n^{\mathcal C}\}>n^{-M}]\le n^{-M}$.

For every event $B$ and cutoff $\bar m_n$, $\Pi(B)\le\Pi(B\mid|S|\le\bar m_n)+\Pi(|S|>\bar m_n)$. So Part I plus (SZ)
gives Part I's conclusions for the method's posterior. (SZ) holds: under A9′ (X §4; T02(i♯)); under (R), and in
probability under (C); when $|\mathcal C|\le C_{\rm sz}\log n$ (void); and, by a sketch from Lemma S
(`shared/L-SIZE.md` §3, PROVED-CHECKED), when $\varepsilon_{\mathcal C}=g+\eta$ with $g$ Gaussian independent of
$(x_{\mathcal C},\eta)$, $\eta/\operatorname{sd}(\eta)$ sub-Gaussian and $nE\eta^2\le C_\eta\sigma^2_{\mathcal C}$. Outside
these cases it is open.

### 2.6 Why tail conditions cannot replace the identity U3

1. *No slack in the prior.* The prior mass of all models of size $k$ is about $2^{-k}$, i.e. $1/\binom{2p-1}k$ per
   model. A Gaussian null score gains up to $e^{\chi^2/2}$ with $\max\chi^2\approx2\log p$: exactly the factor $p$ the
   prior charges. Inside the window the Occam factor $(n+1)^{-1/2}$ per predictor (A5, through (ND)) pays for
   constants. Above the window there is no design assumption, hence no Occam factor.
2. *Exact balance at the exponential scale.* For a typical model of size $k=\delta N$ the fit gain is
   $(1-\delta)^{-N/2}$ and the prior mass of that size is $2^{-\delta N}$; the product (before any Occam factor) is
   $\exp\{-N(\delta\log2+\frac12\log(1-\delta))\}$, equal to 1 at the cap $\delta=\frac12$. The identity carries this
   balance exactly for every design; a bound that loses a constant $c>1$ per dimension fails.
3. *What a substitute needs.* When $\|P_Se\|^2$ is a non-negligible fraction of $\|e\|^2$, a bound needs the small-ball
   probability of $\|(I-P_S)e\|^2$ jointly with $P_Se$, with constant 1 per dimension, uniformly over $\binom pk$
   subspaces. Known small-ball bounds for projections of product measures lose a constant per dimension (item 13).
4. *What does work.* A's observation: if the design has independent Gaussian innovations, row rotations make the law
   of $H_n$ depend on the residual vector only through a fixed number of statistics, so the Gaussian identity is
   inherited from the reference. Otherwise: laws near A9′ (§2.5).

---

## 3. Statement: general Corollary 2

**Setting.** $\mathcal C=\mathcal C_n$, $2\le p=|\mathcal C|\le n^A$, fixed $A\ge1$. Target: the best linear predictor of
$y$ from the candidates, with coefficients $\beta^{\mathcal C}$, support $S_0^{\mathcal C}$, residual variance
$\sigma^2_{\mathcal C}$, and $f_0=P_{x_{\mathcal C}}(dx)\,\phi(y;\alpha_{\mathcal C}+x^\top\beta^{\mathcal C},\sigma^2_{\mathcal C})$,
the best Gaussian linear approximation (it is the law of the data only under A9′).
$\Pi(\cdot\mid D_n^{\mathcal C})$ is the method's posterior from $(y,X_{\mathcal C})$; data sets with fewer than two
retained columns or a constant response count as failures. $\epsilon_n=\sqrt{M\log n/n}$, $r_n=\sqrt{\log n/n}$,
$b^{\mathcal C}_j=|\beta^{\mathcal C}_j|\operatorname{sd}(x_j)/\sigma_{\mathcal C}$. For a deterministic cutoff $\bar m_n$
with $s_{\mathcal C}\le\bar m_n\le c_w\log n$, the **window posterior** is
$\Pi^w(\cdot\mid D_n^{\mathcal C}):=\Pi(\cdot\mid|S|\le\bar m_n,D_n^{\mathcal C})$, with $\mathrm{PIP}^w_j$,
$\mathrm{HPM}^w$, $\mathrm{MPM}^w$. Put
$$\vartheta:=\tfrac12-A(\varkappa-1),\quad r_{n,\varkappa}:=p^{\varkappa-1}\sqrt{(\log n)^\varkappa/n}\le n^{-\vartheta}(\log n)^{\varkappa/2},\quad
j_0^\varkappa:=\Big\lceil\frac{(2A+1)s_0}{1-2A(\varkappa-1)}\Big\rceil+1 ,$$
with $s_0=|S_0^{\mathcal C}|$; so $r_{n,1}=r_n$ and $j_0^1=j_0$.

**Corollary 2G.** Assume (R0), A10, and A4–A6 for the candidate problem.

**Part I (primitive conditions; models of at most $c_w\log n$ predictors).** Assume (R1) and (R2) with
$2A(\varkappa-1)<1$.
- **(i)** There are fixed $c_H>0$, $M_0$, depending only on $(s_{\mathcal C},A,L,c_\psi,\bar\kappa,K,\varkappa)$, such
  that for every fixed $M\ge M_0$ and all $n\ge n_0(M)$,
  $P^*[\Pi^w\{d_H(f,f_0)>\epsilon_n\mid D_n^{\mathcal C}\}>n^{-c_HM}]\le n^{-c_HM}$.
- **(ii)** Suppose $|S_0^{\mathcal C}|\ge1$ and A7′(a) for the candidate problem with $j_0^\varkappa$ in place of $j_0$.
  There is a constant $C_{\rm sel}(s_{\mathcal C},A,\varkappa)$, not sharp, such that for every fixed
  $C_\beta>C_{\rm sel}$: **(a)** with $J_n=\{j\in S_0^{\mathcal C}:\varphi b^{\mathcal C}_j\ge C_\beta\sqrt{\log(p\sqrt n)/n}\}$,
  $\Pi^w(S\supseteq J_n\mid D_n^{\mathcal C})=1-O_P(r_{n,\varkappa})$; **(b)** if A7′(b) holds for the candidate problem
  with this $C_\beta$, then $1-\Pi^w(S_0^{\mathcal C}\mid D_n^{\mathcal C})=O_P(r_{n,\varkappa})$,
  $\max_j|\mathrm{PIP}^w_j-\mathbf 1\{j\in S_0^{\mathcal C}\}|\le1-\Pi^w(S_0^{\mathcal C}\mid D_n^{\mathcal C})$, and
  $P^*(\mathrm{HPM}^w=\mathrm{MPM}^w=S_0^{\mathcal C})\to1$.

**Part II (comparison condition; the method's posterior).** Assume (C).
- **(i)** With $M_0$, $c_D$ the constants of Thm D for $(s_{\mathcal C},A,L,c_\psi,\bar\kappa)$: for each fixed
  $M\ge M_0$, $P^*[\Pi\{d_H(f,f_0)>\epsilon_n\mid D_n^{\mathcal C}\}>n^{-c_DM}]\to0$. If (R) holds (it suffices
  alone), then for all large $n$ the probability is at most $n^{-c_HM}$ with the cutoff $n^{-c_HM}$, $c_H=\eta c_D$.
- **(ii)** Suppose $|S_0^{\mathcal C}|\ge1$ and A7′(a) for the candidate problem (with $j_0$), and fix
  $C_\beta>C_{\rm sel}(s_{\mathcal C},A)$. Then the conclusions of Thm S(a) hold with $S_0^{\mathcal C}$,
  $b^{\mathcal C}_j$; and, under the candidate A7′(b), those of Thm S(b): $1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})=O_P(r_n)$,
  the PIP bound, and $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\to1$.

**Remarks.** (1) Under A9′, Part II is Cor M1. (2) Part I with (SZ) gives Part I's conclusions for $\Pi$ itself
(§2.5); if $|\mathcal C|\le c_w\log n$, $\Pi^w=\Pi$. (3) Thresholds: Part I as in Thm D note 2 and Thm S note 5, with
the candidate onsets of A4, A5, (R2) at the one window used and $n_\beta$ for (b). Part II keeps the reference
thresholds, and the comparison adds an onset that depends on the law sequence; (C) alone gives no uniform
finite-sample onset and no expectation rate. (4) With $\varkappa=1$ (e.g. a residual independent of the candidates,
with any sub-Gaussian law), Part I has the rate $r_n$ and A7′ exactly as in Cor M1.

**Plain English.** *Part I:* whatever the law of the response, if what the candidates leave unexplained has
normal-like tails and its squared size along any few candidates is at most $\varkappa$ times its average, with
$\varkappa<1+1/(2A)$, then among models with at most a multiple of $\log n$ predictors the posterior behaves as in
Corollary 2: the fitted law is within $\sqrt{M\log n/n}$ of the best Gaussian linear approximation, strong projected
effects are included, and under the beta-min condition the support of the best linear predictor is selected. The
rate is $\sqrt{\log n/n}$ with no excess variance and slower by $p^{\varkappa-1}$ with excess. More candidates leave
less room for unequal variance. *Part II:* if the sample means and cross-products of the data cannot produce events
that are rare under the Gaussian reference, Corollary 2 holds for the method's posterior exactly as stated. This is
the case, for example, when the candidates are jointly Gaussian and the residual is any bounded-density law
independent of them.

---

## 4. Examples and meaning

### 4.1 Laws covered

| # | Law | Part I | Part II | Source |
|---|---|---|---|---|
| E1 | A9′ | yes ($K=\varkappa=1$) | yes ($P_n^H=G_n^H$) | both |
| E2 | Residual independent of the candidates, any sub-Gaussian law (Rademacher, uniform, bounded, finite normal mixtures), any admissible design | yes, $\varkappa=1$ | only with further structure (E6, E7) | F |
| E3 | Full model A1 with an omitted binary predictor independent of the candidates (two-point normal mixture; the failure example of A9′ in [LS]) | yes, $\varkappa=1$; $K$ fixed if $P(x_O=1)$ stays away from 0, 1 or $\beta^{*2}_O/\sigma_*^2$ is bounded | yes on a Gaussian-innovation design, e.g. jointly Gaussian candidates (E6 with $V=\beta^*_O(x_O-Ex_O)/\sigma_{\mathcal C}$, $a=\sigma_*/\sigma_{\mathcal C}$ bounded below) | F; A |
| E4 | $E[\varepsilon\mid x]=0$, $\operatorname{Var}(\varepsilon\mid x)=\sigma^2$, shape depending on $x$ | yes, $\varkappa=1$ | not shown | F |
| E5 | Mild unequal variance: $\varepsilon=s(x_{\mathcal C})e$, $e\perp x_{\mathcal C}$, $s^2\le\varkappa Es^2$, $\varkappa<1+1/(2A)$ | yes | not shown | F |
| E6 | **Gaussian-innovation design:** $X=[\mathbf 1,W]B_n+ZL_n$, $W$ a fixed number of bounded covariates with $E[ww^\top]\succ0$, $Z$ i.i.d. $N(0,1)$ independent of $(W,u)$, $B_n,L_n$ deterministic. Residual $U=V+ae$: $V$ bounded, may depend on $W$ (nonlinear mean, unequal variance, shape); $e$ standard normal independent of $(W,V,Z)$; fixed $a>0$; $E[wU]=0$ | only if (R2) holds; it can fail (§2.4) | **yes: (C) and (R)**. With $EU^4<\infty$ in place of bounded $V$: (C) only | A |
| E7 | **Jointly Gaussian candidates**, residual independent of them with a fixed bounded density, mean 0, variance 1, bounded support, nondegenerate covariance of $(U,U^2)$ (e.g. uniform). No Gaussian part in the residual | yes, $\varkappa=1$ | **yes: (C) and (R)** | A |
| E8 | **Local departure, any admissible design:** standardised residual density given $x$ equal to $\phi(z)[1+n^{-1/2}h(x,z)]$, $|h|\le\frac12$, $\int\phi h=\int z\phi h=\int(z^2-1)\phi h=0$ | yes, $\varkappa=1$ | **yes: (C) and (R)** | A |

A's concrete instance of E6: $W$ uniform on $\{-1,0,1\}$, $X_1=W$, other columns independent standard normal, $V$
proportional to $W^2-\frac23+(1+W/4)\xi$, $\xi$ a sign. The conditional mean contains $W^2-\frac23$, the conditional
variance depends on $W$, and with a fixed coefficient on $X_2$ the target support is $\{2\}$ although $X_1$ enters
both conditional moments.
(E5 and the hand computations of $\varkappa$ are to be re-derived in phase 2.)

### 4.2 Laws excluded

- **G-c** (`COUNTEREXAMPLE_CHECK.md`, line-checked): all hypotheses of Cor M1(ii)(b) except equal variance; the
  residual is normal given the candidates with one of two variances; $\Pi(S_0^{\mathcal C}\mid D_n)\to0$ when
  $A(\varrho-1)>\frac12$.
- **A's example** (DRAFT_A §5; a sketch, to be line-checked): $p=n$, bounded residual, $E(u\mid x)=0$, linear
  conditional mean, conditional variances in $[\frac13,3]$, identity correlation, $L=2$; some one-predictor overfit has
  posterior odds $n^{3/2+o_P(1)}$ against the target. In (R2) terms $\varkappa=3$.
- Heavy tails violate (R1); Part I claims nothing for them.

### 4.3 What the target means when the residual is not independent of the candidates

- $\beta^{\mathcal C}$ is the coefficient of the best linear predictor (population least squares), unique under (R0).
  $S_0^{\mathcal C}$ is the set of candidates with a nonzero coefficient **in that linear predictor**.
- It is not the set of candidates on which the response depends. A candidate that acts only nonlinearly, or only on
  the variance, has zero projected slope and is outside $S_0^{\mathcal C}$; the corollary then says the posterior
  excludes it. In A's instance of E6, $X_1$ is excluded although it drives both conditional moments.
- Under the full model A1, $\beta^{\mathcal C}=\beta^*_{\mathcal C}+\gamma$ with $\gamma$ the linear-projection coefficient
  of the omitted signal. The remarks of [LS] on stand-ins and cancelled effects apply unchanged.
- $f_0$ is the Gaussian law that maximises the expected log score. Part (i) claims neither recovery of the actual
  conditional law nor calibrated uncertainty.
- Unequal variance is where target and method part ways: the method reads a null candidate whose square moves with
  $\varepsilon^2$ as informative. (R2) limits this when many candidates do so.

---

## 5. Proof sketches (where each assumption is used; what changes)

### 5.1 Part II (from A; short)

1. *Reference.* (R0) defines the target. $G_n$ satisfies A1 with $(\alpha_{\mathcal C},\beta^{\mathcal C},\sigma_{\mathcal C})$
   and the same $P_{x_{\mathcal C}}$, so A10 gives A2, and the candidate A3–A6 (and A7′ for (ii)) hold for it. Thm D and
   Thm S apply to $G_n$ as stated, with $f^*=f_0$, $S_0=S_0^{\mathcal C}$, $b_j=b^{\mathcal C}_j$.
2. *Measurability.* The first row of $H_n$ gives the means; centring and rescaling give $G_S$, the response scale and
   the cross-products for every $S$. These determine the retained set, the scores, the conditional laws of draws and
   the plug-in intercept (M l.88–111). The distance $d_H(f,f_0)$ is computed against the fixed $P_{x_{\mathcal C}}$ and
   $(\alpha,\beta,\sigma)$, common to both experiments. So every data event in the conclusions is a measurable function
   of $H_n$, including the failure convention.
3. *Transfer.* (i): the bad event has reference probability at most $n^{-c_DM}$; apply (C), or (R) at $b=c_DM$ and
   enlarge the cutoff to $n^{-\eta c_DM}$. (ii): for every $K_n\to\infty$ the reference probability of
   $\{\text{loss}>K_nr_n\}$ tends to 0, hence so does the actual one; this is tightness. L-POST is deterministic.

Used: (R0), A10, cand. A3–A6, cand. A7′ (in (ii)), (C) or (R). The size tail (U3) is inherited from the reference.

### 5.2 The families satisfy (C) and (R) (from A; I re-derived steps 1 and 5)

*E6.* Let $H_W=[\mathbf 1,W]$, $O$ an orthonormal basis of $\operatorname{col}H_W$, $r$ its rank, $d=n-r$,
$t=O^\top U$, $v=(\|(I-OO^\top)U\|^2-d)/\sqrt{2d}$.
1. *Common kernel.* If $U'=QU$ with $Q$ orthogonal and fixing $\operatorname{col}H_W$ pointwise, then
   $H_n(W,Z,U)=H_n(W,QZ,QU)$, because a Gram matrix is invariant under a left rotation and $Q[\mathbf 1,W]=[\mathbf 1,W]$.
   $QZ$ has the law of $Z$ given $(W,U)$. So the law of $H_n$ given $(W,U)$ depends on $U$ only through $(t,v)$, and
   the kernel is the same in both experiments. No condition on $p/n$.
2. *Actual density.* Given $(W,V)$, $t\sim N(O^\top V,a^2I_r)$ and, independently, $\|(I-OO^\top)U\|^2/a^2$ is
   noncentral $\chi^2_d$, with density at most $C/\sqrt d$. So the density of $(t,v)$ given $W$ is bounded by a constant.
3. *Reference density.* $t\sim N_r(0,I)$, $\sqrt{2d}\,v+d\sim\chi^2_d$, independent: density at least $c\,e^{-CR^2}$ on
   $\{\|t\|\vee|v|\le R\}$, $1\le R\le c_0\sqrt n$.
4. *Tails.* Outside that region the actual probability is at most $Ce^{-cR^2}+Ce^{-cn}$ (bounded $W,V$; Bernstein).
5. *Comparison.* Integrating the kernel: $P_n^H(B)\le Ce^{CR^2}G_n^H(B)+Ce^{-cR^2}+Ce^{-cn}$. Fixed $R\to\infty$ gives
   (C); $R^2=\delta b\log n$ with $C\delta<\frac12$ gives (R).
*E7.* Step 1 with $H_W=\mathbf 1$: the kernel depends on $T_n=\sum U_i/\sqrt n$ and $V_n=\sum(U_i^2-1)/\sqrt n$. Their
joint density is bounded for large $n$ (Fourier inversion; $\int|\phi|^{12}<\infty$, $|\phi|<1$ away from 0). Then steps
3–5. *E8.* The full likelihood ratio has reference second moment at most $(1+\frac1{4n})^n$; Cauchy–Schwarz.
Steps 2–4 and the Fourier bound are A's; I checked their logic, not their constants.

### 5.3 Part I (from F): Lemma X and T03♯ re-run inside the window

*Reduction and design events — (R0), A3, A4, A5, A6, A10.* L-SCALE with $(\alpha_{\mathcal C},\sigma_{\mathcal C})$. L-DES
at the window $q$: retained columns, the floor $g_0$ and (ND) (A5), (E), (C) (A6). New design event $\mathcal E_3(q)$
from A4 alone: $|n^{-1}\sum_i(w^\top\tilde\zeta_i)^2/\operatorname{Var}(w^\top\zeta)-1|\le\delta_n$ on $q$-sparse $w$, with
$\delta_n\log n\to0$ (Bernstein plus net); it turns sample projections, and Schur complements, into
population-normalised score sums up to $1\pm\delta_n$.

*Lemma SC (score sums) — (R1), (R2), A4.* For $|T|=d\le q$ let
$W_T=n^{-1/2}\Sigma_T^{-1/2}\sum_i\zeta_{i,T}\varepsilon_i$, $\Sigma_T=\operatorname{Corr}(x_T)$ (unit residual variance).
- (a) For a unit vector $a$, $\xi=a^\top\Sigma_T^{-1/2}\zeta_T\varepsilon$ has mean 0 (projection), variance at most
  $\varkappa$ ((R2)), and $\|\xi\|_{\psi_1}\le C_0LK$ (A4, (R1)). Hence, for $\|\theta\|\le c\sqrt n/(LK)$,
  $\log E\exp(\theta^\top W_T)\le\frac\varkappa2\|\theta\|^2\{1+C_1(LK)^3\|\theta\|/\sqrt n\}$.
- (b) $P\{\|W_T\|^2>\varkappa_n(d+2\sqrt{dx}+2x)\}\le e^{-x}$, $\varkappa_n=\varkappa(1+o(1/\log n))$.
- (c) With $e^{\lambda\|W\|^2/2}=E_ge^{\sqrt\lambda g^\top W}$, $g\sim N(0,I_d)$, (a) on $\{\|g\|\le R_1\}$ and the truncation
  $\|W\|\le R_0$ elsewhere: for $\lambda\varkappa_n<1$,
  $E[e^{\lambda\|W_T\|^2/2}\mathbf 1\{\|W_T\|\le R_0\}]\le2(1-\lambda\varkappa_n)^{-d/2}$. Range $t\le n^{1/4}$.
(c) replaces U4 and U5. The exponent carries the score variance $\varkappa$; $K$, $L$ enter lower-order terms, because
the relevant deviations are of order $\sqrt{\log n}$.

*Noise events — (R1), SC.* Joint events of the rows, no conditioning on $X$: (N1′) Bernstein for
$\varepsilon_i^2-1$; (N2′) $\|P_Te\|^2\le(1+\delta_n)\|W_T\|^2+o(1)$ and SC(b), union over $T$ (A3); (N3′) by
Cauchy–Schwarz and (N2′); the intercept event; the scale event, which also gives a non-constant response.

*Density (i) — $2A(\varkappa-1)<1$, A5, A6, A10.* X1–X3 verbatim on these events. Sizes in $(d_t,\bar m_n]$: Lemma V(a)
(deterministic), (ND) bounds the determinant ratio, SC(c) with $\lambda\in(\frac{2A}{2A+1},\frac1\varkappa)$ replaces (F4);
the ratio of the sum over $J$ is $C\,n^{A(1-\lambda)-\lambda/2}$, negative exponent iff $\lambda>\frac{2A}{2A+1}$, and
such $\lambda<1/\varkappa$ exists iff $\varkappa<1+\frac1{2A}$. Sizes above $\bar m_n$ are absent from $\Pi^w$; every bound
is a ratio $\ell(S)/\ell(S_0)$ or conditional on $S$, so it holds for $\Pi^w$. Then L-HELL, (H-id), Lemma T as in
`wave2/D/PROOF.md` §6.

*Selection (ii) — A7′(a) with $j_0^\varkappa$, A7′(b).* (G1)–(G4) from the noise events, with $C_*$ replaced by
$\varkappa C_*$; $C_{\rm sel}(s,A,\varkappa)=4\sqrt{\max\{4\varkappa C_*,32[s_0(A+1)+2]\}}$ maximised over $s_0\le s$
(expected equal to $C_{\rm sel}(s,A)$ at $\varkappa=1$). Supersets: `lem:onesup` deterministic;
$\|(P_{S_0\cup J}-P_{S_0})e\|^2\le(1+\delta_n)\|W_{J\mid S_0}\|^2+o(1/\log n)$; Markov at the power
$\lambda=\varkappa_n^{-1}(1-1/\log n)$ with SC(c): per-predictor factor
$q_n\le C\,p^{1-\lambda}n^{-\lambda/2}(1-\lambda\varkappa_n)^{-1/2}$ and $\sum_J\mathrm{BF}_J=O_P(q_n^{1/\lambda})=O_P(r_{n,\varkappa})$.
Underfitting: `lem:SvsSp`, `lem:signal`, `lem:signalgain`, `lem:assemble` deterministic on the events; the tail beyond
$j_0$ must beat $(2p)^{s_0}(n+1)^{s_0/2}$, which needs $j_0\vartheta>(A+\frac12)s_0$, hence $j_0^\varkappa$. L-POST
deterministic. L-RAND is not used.

### 5.4 Every assumption is used

| Assumption | Part I | Part II |
|---|---|---|
| (R0) | target; i.i.d. rows in SC and all events | target; reference experiment |
| (R1) | SC(a), (N1′), intercept and scale events | — |
| (R2), $2A(\varkappa-1)<1$ | SC(a); fractional moment; rate, $j_0^\varkappa$, $C_{\rm sel}$ | — |
| (C) / (R) | — | transfer of the final events ((R): polynomial form of (i)) |
| A10 | $s_0\le s_{\mathcal C}$ | A2 of the reference |
| cand. A3 | union bounds; exponent $A(1-\lambda)$ | Thm D, S on the reference |
| cand. A4 | L-DES, $\mathcal E_3$, SC(a) | same |
| cand. A5 | weak floor, (ND) | same |
| cand. A6 | (E), (C; $M'$) | same |
| cand. A7′ | (ii), with $j_0^\varkappa$ | (ii), with $j_0$ |

### 5.5 What changes from the current proof

| Current | Part I | Part II |
|---|---|---|
| R-M1(a): A9′ = A1, then Thm D, S | cores re-run with i.i.d.-row events | Thm D, S applied to the reference, then transfer |
| noise events given $X$ | Lemma SC, Bernstein | unchanged (reference) |
| (F4), `lem:chi`(b) | SC(c); Markov at power $\lambda<1/\varkappa$ | unchanged |
| `lem:num` for $|S|>m$ | not needed ($\Pi^w$) | unchanged |
| L-RAND (U), (Q) | not used | unchanged |
| $j_0$, $C_{\rm sel}(s,A)$, $r_n$ | $j_0^\varkappa$, $C_{\rm sel}(s,A,\varkappa)$, $r_{n,\varkappa}$ | unchanged |
| uniform constants of note 5 | from the Markov bounds | lost under (C) (sequence-specific onset) |

Phase-2 exposure. Part II: small (the transfer is three lines; the work is the line check of §5.2 and of A's
counterexample). Part I: large (both cores are re-run); the most exposed steps are SC(c) with the sample-versus-
population normalisation at accuracy $o(1/\log n)$ on near-collinear sets, and the power-$\lambda$ Markov step through
`lem:assemble`.

---

## 6. Ramifications

### 6.1 Options for the judge and the owner

**Statement.**
- **Option 1 (recommended): Corollary 2G = Part I + Part II.** Assumptions on the law only. No posterior-level
  hypothesis, no experiment. The method's posterior is covered where (C) holds; the window form is covered for every
  admissible design. Cost: two mechanisms in one statement; Part I is a large phase-2 proof.
- **Option 2: Part II only (A's form).** Shortest proof, exact Cor 2 conclusions. Cost: for designs without Gaussian
  innovations it covers only departures that vanish with $n$ (§2.4), and (C) is a high-level condition.
- **Option 3: Part I only (F's window form).** Primitive conditions, any admissible design. Cost: it is not literally
  about the posterior the engine targets.
- **Option 4: Option 1 plus (SZ) as a named hypothesis** for the method's posterior under (R1)–(R2) on any design.
  (SZ) is a posterior-level statement; its only credibility route is empirical (property P-SZ, §6.6), which needs HQ
  approval and cannot reach the regime $p\ge n$ with sizes near $n/2$. Not recommended.
- **Option 5: keep a Gaussian part** (the "near A9′" case of §2.5 only). Law-level but narrow. Superseded by E6 for
  Gaussian-innovation designs; of use only on other designs.

**Sub-choices.**
- *Fixed $\varkappa$ or $\varkappa=1$ in Part I.* Fixed $\varkappa<1+1/(2A)$ is the weakest condition I can support
  and both counterexamples make it tight; it changes the rate and the A7′(a) window. With $\varkappa=1$ the statement
  is shorter and L-07 is unchanged. Recommendation: fixed $\varkappa$, with the $\varkappa=1$ case displayed as a
  remark.
- *How to headline Part II* (A's open decision). Print (C) and (R) as the assumptions and E6–E8 as proved cases, or
  headline the family E6 and give (C) as its generalisation. Recommendation: (C), (R) as assumptions (design-agnostic),
  with E6–E8 stated as a proposition in the supplement; (C) and (R) should be judged separately.

### 6.2 Ledger proposal (exact proposed texts; IDs for the manager to assign)

| Row | Tag | Exact proposed text | Theorems using it | REVISIT |
|---|---|---|---|---|
| L-09 | **CHANGES** | **A9″ (Candidate projection framework).** For a candidate set $\mathcal C=\mathcal C_n$ that is fixed before the data are seen, the pairs $(x_{\mathcal C,i},y_i)$ are i.i.d., $Ey^2<\infty$, $E\|x_{\mathcal C}\|^2<\infty$, $\operatorname{Var}(x_{\mathcal C})$ is nonsingular, and $\sigma^2_{\mathcal C}>0$. | Cor 2G (both parts) | Cor M1 |
| new-1 | **NEW** (R1) | **(R1) Sub-Gaussian residual.** There is a fixed $K\ge1$ with $E\exp(t\,\varepsilon_{\mathcal C}/\sigma_{\mathcal C})\le\exp(K^2t^2/2)$ for every $t\in\mathbb R$. | Cor 2G Part I | — |
| new-2 | **NEW** (R2) | **(R2) Bounded score variance.** There is a fixed $\varkappa\ge1$ such that, for every fixed $c>0$, there is $n_c$ with $E[(w^\top\zeta_{\mathcal C})^2\varepsilon_{\mathcal C}^2]\le\varkappa\,\sigma^2_{\mathcal C}\operatorname{Var}(w^\top\zeta_{\mathcal C})$ for all $n\ge n_c$ and every $w$ supported on at most $c\log n$ candidates. (The theorem requires $2A(\varkappa-1)<1$.) | Cor 2G Part I | — |
| new-3 | **NEW** (C) | **(C) Moment-matrix comparison.** Let $G_n$ be the Gaussian reference experiment: $x_i$ i.i.d. from $P_{x_{\mathcal C}}$ and $y_i^G=\alpha_{\mathcal C}+x_i^\top\beta^{\mathcal C}+\sigma_{\mathcal C}g_i$, with $g_i$ i.i.d. $N(0,1)$ independent of the $x_i$. Let $H_n=n^{-1}[\mathbf 1,X,y]^\top[\mathbf 1,X,y]$, with law $P_n^H$ under the data and $G_n^H$ under $G_n$. For every sequence of measurable sets $B_n$, $G_n^H(B_n)\to0$ implies $P_n^H(B_n)\to0$. | Cor 2G Part II | — |
| new-4 | **NEW** (R) | **(R) Moment-matrix comparison at polynomial scales.** With $P_n^H$, $G_n^H$ as in (C), there is a fixed $0<\eta\le1$ such that, for each fixed $b>0$ and all sufficiently large $n$, $\sup\{P_n^H(B):G_n^H(B)\le n^{-b}\}\le n^{-\eta b}$. | Cor 2G Part II (i), polynomial form | — |
| L-07 | **CHANGES, in Part I only and only when $\varkappa>1$** | A7′(a) is used for the candidate problem with $j_0^\varkappa=\lceil(2A+1)s_0/\{1-2A(\varkappa-1)\}\rceil+1$ in place of $j_0$. Part II uses L-07 as it stands. | Cor 2G Part I (ii) | none of Thm S, Cor S1 |
| L-03, L-04, L-05, L-06, L-10 | uses | no text change (candidate problem; L-10 supplies L-02 of the reference) | Cor 2G | — |
| L-01 | usage note only | A1 is satisfied by the constructed reference in Part II; text unchanged | — | — |
| (SZ) | not proposed | row needed only under Option 4; text in §2.5 | — | — |

Tests to record with the new rows: (R1), (R2): Fundamental + Literature (pending verification). (C), (R):
Fundamental (contains A9′) + analytical families (phase-2 line check) + Literature item 1 for the device.

### 6.3 Effect on Theorems 1–5 and Corollary 1

- **Theorems 1, 2, Corollary 1:** unchanged (they keep A1). Their conclusions are inputs of Part II. With
  $\mathcal C$ = all predictors, both parts would extend them beyond normal noise; not proposed here.
- **Theorem 3 (Thm M):** unchanged; consistent (for fixed $|\mathcal C|$ no bound on $\varkappa$ is needed). Part I with
  $|\mathcal C|\le c_w\log n$ is a rate version for slowly growing candidate sets.
- **Theorems 4–5:** not touched. If Part I is published, Theorem 5's bridge speaks about $\Pi$ while Part I speaks
  about $\Pi^w$; note it there.
- **Paper wording:** [LS] §3 "Not targeted: a general response law in growing dimension" would change. The 12-01 memo's
  sentence that a sub-Gaussian swap does not repair three uses stays true for a direct proof on the full posterior.

### 6.4 Open points

1. The method's posterior for a fixed non-Gaussian residual on a design without Gaussian innovations: (C) fails or is
   unknown, and (SZ) is unproved. No counterexample.
2. Lattice residuals with Gaussian-innovation designs: (C) fails formally, although the posterior may behave.
3. A version of (R2) that allows inflation along a bounded number of directions (true in E6; not attempted in general).
4. Whether $A(\varkappa-1)<\frac12$ is necessary for part (i); the boundary $A(\varkappa-1)=\frac12$.
5. (R1) with sub-exponential tails; with polynomial moments the bound $n^{-c_HM}$ for every $M$ cannot hold.
6. Constants: $C_{\rm sel}(s,A,1)=C_{\rm sel}(s,A)$; dependence of $c_H$, $M_0$ on $(K,\varkappa)$.
7. Not claimed in either part: the expectation form; almost-sure statements; under (C), a polynomial rate in (i) or
   uniform onsets.
8. To be line-checked in phase 2: §5.2 steps 2–4 and the Fourier bound; A's counterexample; my computations of
   $\varkappa$ (G-c, A's example, the gated member of E6, E5); the Odlyzko sketch of §2.4.

### 6.5 Literature items for the Sonnet verifier (one list; nothing verified)

None of these was opened by me. Numbers marked (m) are from memory and must be located.

| # | Reference | Theorem / condition | DOI | Confirm | Used for |
|---|---|---|---|---|---|
| 1 | van der Vaart (1998), *Asymptotic Statistics*, Cambridge UP, Ch. 6, §6.2, pp. 87–88 | Lemma 6.4 (Le Cam's first lemma) | 10.1017/CBO9780511802256 | the statement; the direction "actual contiguous to reference"; the convergence-in-probability characterisation | (C) |
| 2 | Vershynin (2018), *High-Dimensional Probability*, Cambridge UP, first edition | Lemma 2.7.7; Theorem 2.8.1; Theorem 4.6.1 (m); Theorem 6.2.1 (m) | 10.1017/9781108231596 | product of sub-Gaussians is sub-exponential; Bernstein; two-sided bound for sub-Gaussian matrices; Hanson–Wright | SC(a), $\mathcal E_3$, §5.2 step 4 |
| 3 | Hsu, Kakade, Zhang (2012), *Electron. Commun. Probab.* 17(52), 1–6 | Theorem 2.1, condition (2.1) | 10.1214/ECP.v17-2079 | the quadratic-form tail and the form of its sub-Gaussian condition (stated for all $\theta$; we use a bounded range) | SC(b) |
| 4 | Laurent, Massart (2000), *Ann. Statist.* 28(5), 1302–1338 | Lemma 1 | 10.1214/aos/1015957395 | $\chi^2$ tails as quoted in X (F1) | comparison with SC(b) |
| 5 | Buja, Brown, Berk, George, Pitkin, Traskin, Zhang, Zhao (2019), *Statist. Sci.* 34(4), 523–544 | definition of the ratio of asymptotic variances (RAV) (m: section number) | 10.1214/18-STS693 | the RAV formula; that it ranges over $(0,\infty)$; whether it matches the ratio in (R2) for one coordinate adjusted for the others | (R2) |
| 6 | White (1980), *Econometrica* 48(4), 817–838 | the heteroskedasticity-consistent covariance (m: theorem number) | 10.2307/1912934 | that the score covariance is $E[xx^\top\varepsilon^2]$ and differs from $\sigma^2E[xx^\top]$ | (R2) |
| 7 | White (1982), *Econometrica* 50(1), 1–25 | failure of the information matrix equality (m: theorem number) | 10.2307/1912526 | pseudo-true parameter; sandwich form | (R2); target |
| 8 | Lv, Liu (2014), *JRSS B* 76(1), 141–167 | the covariance contrast matrix in the misspecified criteria (m) | 10.1111/rssb.12023 | that model selection under misspecification depends on $A^{-1}B$ | (R2) |
| 9 | Bühlmann, van de Geer (2015), *Electron. J. Statist.* 9(1), 1449–1473 | their conditions on the projection error under random design (m) | 10.1214/15-EJS1041 | error uncorrelated with, not independent of, $x$; tail condition used | (R0), (R1) |
| 10 | Wainwright (2019), *High-Dimensional Statistics*, Cambridge UP, Ch. 7 | Theorem 7.13 and its noise condition (m) | 10.1017/9781108627771 | sub-Gaussian noise in the moment-generating-function form | (R1) |
| 11 | Rossell (2022), *Bayesian Analysis* 17(2), 565–591 | the conditions for sub-Gaussian errors and misspecification (m) | 10.1214/21-BA1262 | form of the condition; whether the ratio of dispersion to variance enters the rates; any model-size restriction | (R1), (R2) |
| 12 | Gao, van der Vaart, Zhou (2020), *Ann. Statist.* 48(5), 2848–2878 | noise assumption of the general theorem (m) | 10.1214/19-AOS1909 | sub-Gaussian noise under a Gaussian working likelihood; the role of a large prior constant | (R1); §2.6 point 1 |
| 13 | Rudelson, Vershynin (2015), *Int. Math. Res. Not.* 2015(19), 9594–9617 | Theorem 1.1 (m) | 10.1093/imrn/rnu243 | density of a rank-$d$ projection of a product measure bounded by $(CK)^d$ with an absolute $C>1$ | §2.6 point 3 |
| 14 | Odlyzko (1988), *J. Combin. Theory Ser. A* 47(1), 124–133 | main theorem (m) | 10.1016/0097-3165(88)90046-5 | for $n\le p-10p/\log p$ random sign vectors in $\mathbb R^p$, the span contains no other sign vector with probability tending to one | §2.4, failure of (C) for sign designs |
| 15 | Narisetty, He (2014), *Ann. Statist.* 42(2), 789–817 | the model-size restriction (m) | 10.1214/14-AOS1207 | that the model space is capped at a size $m_n$ | analogy for (SZ); Option 4 only |
| 16 | Yang, Wainwright, Jordan (2016), *Ann. Statist.* 44(6), 2497–2532 | the sparsity cap $s_{\max}$ in the prior (m) | 10.1214/15-AOS1417 | the cap and the penalty exponent | analogy for (SZ); Option 4 only |
| 17 | Castillo, Schmidt-Hieber, van der Vaart (2015), *Ann. Statist.* 43(5), 1986–2018 | Theorem 1 (dimension) (m) | 10.1214/15-AOS1334 | Gaussian noise assumed; prior constants required | context for (SZ); Option 4 only |

In-repo inputs (not literature): `Dept/a6_snr/gauss/COUNTEREXAMPLE_CHECK.md` (G-c); `shared/L-SIZE.md` §3 (Lemma S);
Thm D, Thm S as stated in [LS].

### 6.6 Empirical items (none run; none needed under Option 1)

- *Optional, from A, for (C):* on E6 and E7 at $n\in\{128,256,512\}$, $p=n$: upper-tail exceedance of the largest
  normalised one-predictor RSS gain and of the centred residual energy, at reference levels $0.10$, $0.05$, $0.01$;
  pass if the simultaneous 95% upper bound of the actual probability is at most $2\sqrt{q_L}$, $q_L$ the simultaneous
  lower bound of the reference probability (details in DRAFT_A §6). A diagnostic, not a proof of contiguity.
- *Only under Option 4, P-SZ:* exact enumeration at $p\le24$, $n\in\{30,60,120\}$, residual laws satisfying (R1)–(R2)
  and not A9′; pass if, in at least 95% of replicates and for every $m$, $\Pi(|S|>s_0+m\mid D)$ is at most 4 times its
  median under the Gaussian residual with the same design, $\sigma^2_{\mathcal C}$ and $\beta^{\mathcal C}$.

No experiment runs without HQ approval.
