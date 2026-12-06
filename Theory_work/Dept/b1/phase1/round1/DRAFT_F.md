# B1, phase 1, round 1 — DRAFT_F (Prover-F)

**Item:** B1, Corollary 2 (Cor M1, many candidates, $p\le n^A$) without the Gaussian residual A9′.
**Base:** branch `dept/theory-b1` at `794f13a1`; [LS] = `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` v1.1.
**Read:** the brief; [LS]; `Theory_work/LEDGER.md`; `Docs/HQ/THEORY_PROTOCOL.md`, `THEORY_BACKLOG.md`;
`wave2/M/PROOF.md`, `wave2/D/PROOF.md`, `wave2/S/PROOF.md`, `wave2/shared/` (L-RAND, L-T03sharp, L-DES, L-SIZE §3);
the cited cores `Wave3/W3-DIST/lemmas/X.md`, `DIST12.md`, `Wave3/W3-T03ACC/sources/W1-T03R/PROOF.md`,
`…/P1/PROOF_v3.tex`, `…/P3/PROOF_v2.tex`; the 12-01 notes `Dept/a6_snr/gauss/` (joint memo, counterexample check G-c).
**Status of everything below:** a proposal and a proof sketch. Nothing here is line-checked. No literature source was
opened in this session: every citation is from memory and is for the Sonnet verifier (none is marked verified). No
experiment and no numerical check was run.

## 0. Result in brief

1. The Gaussian residual is used in three different ways, and they do not generalise equally.
   - **Tails and concentration** ($\chi^2$ bounds, Gaussian linear forms): replaceable by sub-Gaussian tails.
   - **The exact constant of the null scores** (exact $\chi^2$ laws, the exact Gaussian moment of a quadratic form): what
     matters is the **variance of the scores** $\zeta_j\varepsilon_{\mathcal C}$, not their law. The prior pays exactly
     $1/(2p)$ per extra predictor, which matches the Gaussian extreme $2\log p$ with no slack; the only slack is the Occam
     factor $n^{-1/2}$. So the score variance may exceed its homoskedastic value by a factor $\varkappa$ only if
     $A(\varkappa-1)<\tfrac12$. The threshold cannot be raised: for every $\varkappa$ with $A(\varkappa-1)>\tfrac12$ the
     department's line-checked family G-c contains a law with that ratio for which exact selection fails.
   - **The identity $E[m_b(S)/f_0]=1$** (the data density is the Gaussian $f_0$): it controls every model size up to
     $n/2$ with no design condition. I found no substitute for it outside a neighbourhood of the Gaussian law, and I
     explain in §2.4 why tail conditions cannot give one with this prior.
2. Proposed mechanism: **(R1)** sub-Gaussian residual, **(R2)** bounded score-variance ratio $\varkappa$ on sparse
   directions. No independence, no linear conditional mean, no homoskedasticity. These two give Corollary 2 in full for
   the posterior **restricted to models of at most $c\log n$ predictors** (window form). For the unrestricted posterior
   one more input is needed, the **size control (SZ)**, which is a theorem under A9′ and near it, is void when
   $|\mathcal C|\le c\log n$, and is otherwise open.
3. The decision this draft puts to the manager and the owner is in §6.1: publish the window form (law-level assumptions
   only), or carry (SZ) as a named hypothesis with an empirical test.

---

## 1. What the Gaussian residual does in the current proof

Cor M1 has no proof of its own. `wave2/M/PROOF.md` §8.1, Lemma R-M1(a) (l.381–382; proof l.395, "A9′ verbatim") says the
candidate problem is an A1 instance, and §8.2 (l.416–425) applies Thm D and Thm S verbatim. So every use of the
Gaussian residual is a use of A1 inside those two proofs and the cores they cite.

### 1.1 Every use, with location

| # | Gaussian fact used | Where (file, step, line) | Role |
|---|---|---|---|
| U1 | A9′ = A1 for the candidate data | `wave2/M/PROOF.md` §8.1 R-M1(a), l.381–382, 395 | the reduction itself |
| U2 | $\varepsilon\perp X$, so the noise law given the design is $N(0,\sigma^2I)$ (fixed-design route, Fubini) | `DIST12.md` D.0 l.13–15, D.4 Step 1 l.53–55, D.7 l.95–96; `wave2/S/PROOF.md` Step 2 l.129–131, Step 3 l.141–143; `shared/L-RAND.md` l.34, Step 3 l.79–84 | all noise events are computed given $X$; uniform transfer (U), (Q) |
| U3 | **$E_0[m^c_b(S)/f_0(y_c)]=1$**: the density of the data is the Gaussian $f_0$ | [P1] `lem:num`, `PROOF_v3.tex` l.317–322; used in `X.md` §4 l.143 (density), [T03R] T02(i♯) l.93 (selection), `thm:T02i` l.367 | mass of all models with $|S|>m$, up to $K=\min(p,\lfloor n/2\rfloor)$, no design condition |
| U4 | exact Gaussian moment $E\exp(z^\top Az/2)=\det(I-A)^{-1/2}$ | `X.md` (F4) l.30, §3 Step 2 l.108–109 | fractional moment of Bayes factors, sizes in $(d_t,m_n(t)]$ |
| U5 | exact $\chi^2_{|J|}$ law of $\|(P_{S_0\cup J}-P_{S_0})e\|^2/\sigma^2$ and the truncated moment $E[e^{\chi^2_d/2}\mathbf 1\{\chi^2_d\le\tau\}]=(\tau/2)^{d/2}/\Gamma(d/2+1)$ | [T03R] (B1) l.139, (C2) l.174; [P3] `lem:chi`(b) `PROOF_v2.tex` l.158, 165–166; `prop:sup`(b) l.271–275 | superset sum; gives the rate $r_n$ |
| U6 | $\chi^2$ concentration: $\|e\|^2$; $\max_T\|P_Te\|^2$; underfitting noise $N_S$ | `X.md` (F1), (F2), (N1), (N2) l.27–28, 83–84, 88–89; [P3] (G1), (G2), (G4) l.176–179, `lem:Gprob` l.187–194 | good events; constants not sharp |
| U7 | Gaussian linear forms $e^\top(I-M_S)\mu_c\sim N(0,\sigma^2\|\cdot\|^2)$ given $X$ | `X.md` (F3), (N3) l.29, 85, 90 | cross term noise × unexplained signal |
| U8 | $\sqrt n\,\bar\varepsilon/\sigma\sim N(0,1)$ | `DIST12.md` D.2 l.40 | intercept event $\mathcal I_t$ |
| U9 | $E'\sim\chi^2_{n-1}$, variance of $E'$, and symmetry $\varepsilon\mapsto-\varepsilon$ | [P1] `thm:T01iii` l.235–250 (symmetry l.248); `lem:den` l.359 | scale event $\mathcal B_n$; mean of $\Lambda_n$ |
| U10 | the noise has a density, so $P(y\text{ constant})=0$ | `wave2/D/PROOF.md` D-3.1(b) l.269–273; `wave2/S/PROOF.md` Step 2 l.124–125; `shared/L-SCALE.md` l.109 | proof domain |
| U11 | $\alpha_{\mathcal C}+x_{\mathcal C}^\top\beta^{\mathcal C}=E[y\mid x_{\mathcal C}]$ | `wave2/M/PROOF.md` R-M1(e), l.402–405 | inheritance of the candidate A6 |

**Not uses of the truth's law** (they stay as they are): the conditional laws $v\mid S,y\sim$ IG and
$\theta\mid v,S,y\sim N$ (`X.md` §6 l.166–167; these are facts about the working posterior); L-HELL (H.2–H.5) (two
working Gaussian laws); (H-id) (algebra with $\varepsilon:=\varepsilon_{\mathcal C}$); Lemma T (design only);
L-SCALE (deterministic); L-DES, L-FLOOR (design only); Lemma V(a), `lem:spec`, `lem:prior`, `lem:den`'s lower bound
(deterministic). U11 is not needed: $\sigma^2_{\mathcal C}\ge\sigma_*^2$ and
$\operatorname{Var}(y)=\operatorname{Var}(x_{\mathcal C}^\top\beta^{\mathcal C})+\sigma^2_{\mathcal C}$ hold for any
projection residual, so the candidate A6 is inherited from the full-model A1 and A6 without any Gaussian assumption on
the residual.

### 1.2 The owner's five candidate properties

| Property | Used? | Through | Verdict |
|---|---|---|---|
| Independence of the residual from the candidates | yes | U2: every noise functional is given an exact law *given $X$* | **Not needed inside the window.** The posterior sees the noise only through $\|e\|^2$, $\bar\varepsilon$ and the score sums $X_T^\top e$, $|T|\lesssim\log n$. These are sums of i.i.d. rows; $E(\zeta_j\varepsilon_{\mathcal C})=0$ holds by the definition of the projection. Needed today for U3 |
| Conditional mean linear in the candidates | only through U2/U7 (mean zero of $a^\top e$ given $X$) | (N3) | **Not needed.** (N3) follows from (N2) because $(I-M_S)\mu_c\in\operatorname{col}X_{S\cup S_0}$ |
| Homoskedasticity | yes, at the level of constants | U4, U5: the scale of the null scores is exactly $\sigma^2$ | **Needed in a weak form.** The quantity that matters is $\varkappa=\sup_w E[(w^\top\zeta)^2\varepsilon^2]/\{\sigma^2\operatorname{Var}(w^\top\zeta)\}$ over sparse $w$. The proof route needs $A(\varkappa-1)<\frac12$, and exact selection is false when $A(\varkappa-1)>\frac12$ (G-c) |
| Exact $\chi^2$ and $F$ laws | $\chi^2$: yes (U5). $F$: never | the truncated moment at the critical exponent | **Not needed.** Only an upper bound with the correct leading constant is used; it follows from a Bernstein-type cumulant bound and Gaussian linearisation (Lemma SC, §5.2) |
| Concentration of quadratic forms | yes (U6) | good events | **Replaceable** by Bernstein and Hanson–Wright-type bounds; constants are free there |
| Anything else | U3 (density identity); U10 (density exists); U9 (symmetry) | — | U9, U10: replaceable by events. **U3: not replaceable by a tail condition** (§2.4) |

---

## 2. The mechanism: assumptions that replace A9′

Notation as in [LS] §0–§1 for a candidate set $\mathcal C=\mathcal C_n$: $(\alpha_{\mathcal C},\beta^{\mathcal C})$,
$\sigma^2_{\mathcal C}$, $\varepsilon_{\mathcal C}$, $S_0^{\mathcal C}$, $f_0$, $\zeta_j=(x_j-Ex_j)/\operatorname{sd}(x_j)$.
By construction $E\varepsilon_{\mathcal C}=0$ and $E(\zeta_j\varepsilon_{\mathcal C})=0$ for every $j\in\mathcal C$; these
are not assumptions.

### 2.1 A9″ (general residual), replaces A9′ — tag: **CHANGES L-09**

**(R0) Framework (kept from A9′).** $\mathcal C=\mathcal C_n$ is fixed before the data are seen; the pairs
$(x_{\mathcal C,i},y_i)$ are i.i.d.; $\operatorname{Var}(x_{\mathcal C})$ is nonsingular; $\sigma^2_{\mathcal C}>0$.

**(R1) Sub-Gaussian residual — NEW.** There is a fixed $K\ge1$ with
$$E\exp(t\,\varepsilon_{\mathcal C}/\sigma_{\mathcal C})\le\exp(K^2t^2/2)\qquad\text{for every }t\in\mathbb R .$$
*Plain English:* what the candidates leave unexplained has tails no heavier than a normal law, up to the factor $K$. It
need not be normal, symmetric, continuous or independent of the candidates.

**(R2) Bounded score variance — NEW.** There is a fixed $\varkappa\ge1$ such that, for every fixed $c>0$, there is $n_c$
with
$$E\big[(w^\top\zeta_{\mathcal C})^2\,\varepsilon_{\mathcal C}^2\big]\ \le\ \varkappa\,\sigma^2_{\mathcal C}\,\operatorname{Var}(w^\top\zeta_{\mathcal C})$$
for all $n\ge n_c$ and every $w$ supported on at most $c\log n$ candidates.
*Plain English:* along every combination of a few candidates, the squared residual is at most $\varkappa$ times as
large, on average, as it is overall. $\varkappa=1$ when the residual is independent of the candidates, or when
$E[\varepsilon_{\mathcal C}^2\mid x_{\mathcal C}]=\sigma^2_{\mathcal C}$. A sufficient condition that is easy to read:
$E[\varepsilon_{\mathcal C}^2\mid x_{\mathcal C}]\le\varkappa\,\sigma^2_{\mathcal C}$ almost surely.
The theorem requires $2A(\varkappa-1)<1$ (the quantifier sits in the theorem, as for $C_\beta>C_{\rm sel}$).

(R2) covers a nonlinear conditional mean and unequal variance at once, since
$E[\varepsilon^2\mid x]=\{E(\varepsilon\mid x)\}^2+\operatorname{Var}(\varepsilon\mid x)$. $K$ and the constant $L$ of A4 enter
only constants and thresholds. The exponent of the result depends on $\varkappa$ alone: the relevant deviations of the
score sums are of order $\sqrt{\log n}$, where their tails are governed by the variance (§5.2).

**Credibility of (R1).**
- *Fundamental:* it contains the accepted case (A9′ gives $K=1$) and every bounded residual. It is the residual
  counterpart of A4 (L-04), in the same form.
- *Literature (for the verifier; not verified):* sub-Gaussian errors are the standard noise condition in
  high-dimensional regression: Wainwright (2019), Ch. 7 (e.g. the Lasso bounds, Thm 7.13 and its noise condition);
  Bühlmann and van de Geer (2015), which treats the projection residual of a misspecified linear model with random
  design, not independent of $x$; Gao, van der Vaart and Zhou (2020) and Rossell (2022) for Bayesian model selection
  with sub-Gaussian errors under a Gaussian working likelihood. The verifier should record whether each condition is in
  the moment-generating-function form above and whether independence from the design is assumed. I do not have the
  condition numbers of these sources; where a number is given in §6.5 it is from memory.
- *Empirical:* not proposed.

**Credibility of (R2).**
- *Fundamental:* with $\varkappa=1$ it holds whenever A9′ holds, so the new corollary contains the old one.
- *Necessity (in the repo, line-checked):* `Dept/a6_snr/gauss/COUNTEREXAMPLE_CHECK.md` (G-c, verdict TRUE). All
  hypotheses of Cor M1(ii)(b) hold except that the residual has two variances. In the notation of that note the
  construction has parameters $q,\delta\in(0,1)$ and $\varrho=1/\{q+(1-q)\delta^2\}$. By my computation (to be re-checked)
  it satisfies (R1) with $K^2=\varrho$, A4 with $L^2=1/q$, and (R2) with $\varkappa=\varrho$ exactly (so $\varkappa=16/7$
  at $q=\frac14$, $\delta=\frac12$), and $\Pi(S_0^{\mathcal C}\mid D_n)\to0$ in probability when $A(\varrho-1)>\frac12$.
  Since $\varrho$ ranges over $(1,\infty)$, the threshold in the theorem cannot be raised beyond its boundary.
- *Literature (not verified):* $\varkappa$ is the largest "ratio of asymptotic variances" (RAV) of Buja et al. (2019,
  Part I), restricted to sparse directions; equivalently the sandwich bound $E[\zeta_T\zeta_T^\top\varepsilon^2]\preceq
  \varkappa\sigma^2E[\zeta_T\zeta_T^\top]$ of White (1980, 1982). Lv and Liu (2014) show that model selection under
  misspecification depends on this covariance contrast. The verifier should confirm the RAV definition and that it
  ranges over $(0,\infty)$.
- *Empirical:* not needed.

### 2.2 The other assumptions — tags

uses **L-10** (A10); uses **L-03, L-04, L-05, L-06** for the candidate problem (as in Cor M1; L-06 in the form
$\operatorname{Var}(x_{\mathcal C}^\top\beta^{\mathcal C})\le\bar\kappa\sigma^2_{\mathcal C}$); for selection, uses
**L-07** for the candidate problem, **with one change when $\varkappa>1$**: the number of extra predictors in A7′(a) is
$$j_0^{\varkappa}:=\Big\lceil\frac{(2A+1)s_0}{1-2A(\varkappa-1)}\Big\rceil+1\qquad(=j_0\text{ when }\varkappa=1),$$
with $s_0=|S_0^{\mathcal C}|$. Tag: **CHANGES L-07 (window size only, and only when $\varkappa>1$)**.

### 2.3 (SZ) Size control — NEW; needed only for the unrestricted posterior

**(SZ).** There is a fixed $C_{\rm sz}\ge1$ such that, for every fixed $M\ge1$ and all $n\ge n_{\rm sz}(M)$,
$$P^*\big[\Pi\{|S|>C_{\rm sz}M\log n\mid D_n^{\mathcal C}\}>n^{-M}\big]\le n^{-M}.$$
*Plain English:* the posterior gives negligible probability to models with more than a multiple of $\log n$ predictors.

This is a statement about the posterior, not about the law of the data. Its status:
- **Theorem under A9′.** With A9′, A10 and the candidate A3–A6, (SZ) is `X.md` §4 (or T02(i♯), [T03R] l.79–97). So the
  corollary of §3 with (SZ) contains Cor M1.
- **Theorem near A9′.** If $\varepsilon_{\mathcal C}=g+\eta$ with $g\sim N(0,\sigma_g^2)$ independent of
  $(x_{\mathcal C},\eta)$, $\eta/\operatorname{sd}(\eta)$ sub-Gaussian and $n\,E\eta^2\le C_\eta\sigma^2_{\mathcal C}$, then,
  given $(X,\eta)$, the data are a
  fixed-design Gaussian problem with mean $\mu+\eta$, and Lemma S (`shared/L-SIZE.md` §3, PROVED-CHECKED, noise G′ with
  arbitrary fixed mean $f$) gives (SZ) with reference $T=S_0$, $\vartheta=\theta^*$ and approximation budget
  $B\approx M'+\|\eta\|^2/\sigma^2$. (Sketch; the budget enters $C_S$ linearly, so a remainder with total energy of
  order $n\sigma^2$ is not covered.)
- **Void** when $|\mathcal C|\le C_{\rm sz}\log n$: there are no larger models.
- **Open otherwise** (§2.4).

**Credibility of (SZ)** if it is carried as a hypothesis: *Fundamental* and *Literature* do not apply to a
posterior-level statement (the literature imposes a size cap in the prior, e.g. Narisetty and He 2014, Yang, Wainwright
and Jordan 2016; this engine has the fixed cap $\lfloor n/2\rfloor$, so those are analogies only). *Empirical* is the
only route. Property **P-SZ**: on designs fixed in advance, with residual laws satisfying (R1)–(R2) and not A9′
(Rademacher; uniform; two-point normal mixture from an omitted independent binary predictor; two-scale residual with
$\varkappa\in\{1.1,1.25\}$), by exact enumeration at $p\le24$ with $n\in\{30,60,120\}$ (so that $K=\min(p,\lfloor
n/2\rfloor)$ reaches sizes near $n/2$): the exact $\Pi(|S|>s_0+m\mid D)$, $m=1,\dots,K-s_0$. *Pass threshold:* in at
least 95% of replicates and for every $m$, it is at most 4 times its median under the Gaussian residual with the same
design, $\sigma^2_{\mathcal C}$ and $\beta^{\mathcal C}$. No run without HQ approval. I state plainly that such a test
cannot reach $p\ge n$ with sizes near $n/2$, which is where the difficulty lies.

### 2.4 Why tail conditions cannot replace the identity U3 (the honest boundary)

1. *No slack in the prior.* The prior mass of all models of size $k$ is about $2^{-k}$; per model it is
   $1/\binom{2p-1}k$. A Gaussian null score gains up to $e^{\chi^2/2}$ with $\max\chi^2\approx2\log p$, i.e. exactly the
   factor $p$ that the prior charges. Inside the window the Occam factor $(n+1)^{-1/2}$ per predictor (from A5, through
   (ND)) pays for constants. Above the window there is no design assumption, hence no Occam factor.
2. *The balance is exact at the exponential scale.* For a typical model of size $k=\delta N$ the fit gain is
   $(1-\delta)^{-N/2}$ and the prior mass of that size is $2^{-\delta N}$; the product is
   $\exp\{-N(\delta\log2+\tfrac12\log(1-\delta))\}$ (before any Occam factor), which equals 1 at $\delta=\tfrac12$, the
   cap. Under the Gaussian
   law the identity $E[m_b(S)/f_0]=1$ carries this balance exactly, for every design. A bound that loses a constant
   $c>1$ per dimension fails.
3. *What a substitute would need.* The upper tail of $\|P_Se\|^2$ can be dominated by the Gaussian one for special
   laws (variance proxy equal to the variance), but when $\|P_Se\|^2$ is a non-negligible fraction of $\|e\|^2$ the
   bound also needs the **small-ball** probability of $\|(I-P_S)e\|^2$, jointly with $P_Se$, at accuracy $e^{-cN\log n}$
   and with constant 1 per dimension, uniformly over $\binom pk$ subspaces. Known small-ball bounds for projections of
   product measures (Rudelson and Vershynin 2015) lose a constant per dimension.
4. *What is available.* Any law whose $n$-fold likelihood ratio against the Gaussian candidate model is $O_P(1)$
   (option 2 of the 12-01 memo), and the case of §2.3 "near A9′". Beyond that I have no proof and no counterexample.
   A counting heuristic for binary designs and responses suggests that the size tail stays negligible, but it is not
   a proof and I do not rely on it.

So inside the window the Gaussian law can be dropped altogether; above the window it is, today, the only tool.

---

## 3. Statement: general Corollary 2

**Setting.** $\mathcal C=\mathcal C_n$ with $2\le|\mathcal C|\le n^A$ for a fixed $A\ge1$; $p:=|\mathcal C|$. The
target is the best linear predictor of $y$ from the candidates: coefficients $\beta^{\mathcal C}$, support
$S_0^{\mathcal C}$, residual variance $\sigma^2_{\mathcal C}$, and the Gaussian linear law
$f_0=P_{x_{\mathcal C}}(dx)\,\phi(y;\alpha_{\mathcal C}+x^\top\beta^{\mathcal C},\sigma^2_{\mathcal C})$. $f_0$ is the best
Gaussian linear approximation; it is the law of the data only under A9′.
$\Pi(\cdot\mid D_n^{\mathcal C})$ is the method's posterior computed from $(y,X_{\mathcal C})$. For a deterministic cutoff
$\bar m_n$ with $s_{\mathcal C}\le\bar m_n\le c_w\log n$ ($c_w$ fixed), the **window posterior** is
$$\Pi^{w}(\cdot\mid D_n^{\mathcal C}):=\Pi(\,\cdot\mid|S|\le\bar m_n,\ D_n^{\mathcal C}),$$
with its own $\mathrm{PIP}^w_j$, $\mathrm{HPM}^w$, $\mathrm{MPM}^w$. Put
$$\vartheta:=\tfrac12-A(\varkappa-1),\qquad r_{n,\varkappa}:=p^{\varkappa-1}\sqrt{(\log n)^{\varkappa}/n}\ \le\ n^{-\vartheta}(\log n)^{\varkappa/2},$$
so $r_{n,1}=r_n=\sqrt{\log n/n}$.

**Corollary 2G.** Assume A9″ = (R0), (R1), (R2) with $2A(\varkappa-1)<1$ (i.e. $\vartheta>0$), A10, and A4–A6 for the
candidate problem.

**Part I (window form; no further assumption).**
- **(i) Density.** There are fixed $c_H>0$ and $M_0$, depending only on
  $(s_{\mathcal C},A,L,c_\psi,\bar\kappa,K,\varkappa)$, such that for every fixed $M\ge M_0$ and all $n\ge n_0(M)$ (the
  threshold $n_0(M)$ depends also on $c_w$),
  $$P^*\big[\Pi^{w}\{d_H(f,f_0)>\epsilon_n\mid D_n^{\mathcal C}\}>n^{-c_HM}\big]\le n^{-c_HM},\qquad\epsilon_n=\sqrt{M\log n/n}.$$
- **(ii) Selection.** Suppose also $|S_0^{\mathcal C}|\ge1$, and A7′(a) for the candidate problem with $j_0^\varkappa$
  in place of $j_0$. Write $b^{\mathcal C}_j=|\beta^{\mathcal C}_j|\operatorname{sd}(x_j)/\sigma_{\mathcal C}$. There is
  a constant $C_{\rm sel}(s_{\mathcal C},A,\varkappa)$, not sharp, such that for every fixed $C_\beta>C_{\rm sel}$:
  - **(a)** with $J_n:=\{j\in S_0^{\mathcal C}:\varphi\,b^{\mathcal C}_j\ge C_\beta\sqrt{\log(p\sqrt n)/n}\}$,
    $\ \Pi^{w}(S\supseteq J_n\mid D_n^{\mathcal C})=1-O_P(r_{n,\varkappa})$;
  - **(b)** if A7′(b) holds for the candidate problem with this $C_\beta$, then
    $$1-\Pi^{w}(S_0^{\mathcal C}\mid D_n^{\mathcal C})=O_P(r_{n,\varkappa}),\qquad\max_j|\mathrm{PIP}^w_j-\mathbf 1\{j\in S_0^{\mathcal C}\}|\le1-\Pi^{w}(S_0^{\mathcal C}\mid D_n^{\mathcal C}),$$
    and $P^*(\mathrm{HPM}^w=\mathrm{MPM}^w=S_0^{\mathcal C})\to1$.

**Part II (the method's posterior).** If in addition (SZ) holds, then (i) and (ii) hold with $\Pi$, $\mathrm{PIP}_j$,
$\mathrm{HPM}$, $\mathrm{MPM}$ in place of $\Pi^w$, $\mathrm{PIP}^w_j$, $\mathrm{HPM}^w$, $\mathrm{MPM}^w$ (with a smaller
$c_H$, and thresholds that depend also on $C_{\rm sz}$). Proof: $\Pi(B)\le\Pi^w(B)+\Pi(|S|>\bar m_n)$ for every event
$B$, with $\bar m_n=\lceil C_{\rm sz}M'\log n\rceil$, $M'=\max\{1,c_HM\}$ in (i) and $M'=1$ in (ii).

**Special cases.** (1) Under A9′: $K=\varkappa=1$, (SZ) is a theorem, $j_0^\varkappa=j_0$, $r_{n,\varkappa}=r_n$; Part II
is Cor M1. (2) If the residual is independent of the candidates, or
$E[\varepsilon_{\mathcal C}^2\mid x_{\mathcal C}]=\sigma^2_{\mathcal C}$, then $\varkappa=1$: the window form holds with
the rate $r_n$ and the assumption A7′ of Cor M1 unchanged, for any sub-Gaussian residual law. (3) If
$|\mathcal C|\le c_w\log n$, Part I is about the method's posterior itself.

**Thresholds.** As in Thm D note 2 and Thm S note 5, with the candidate-problem onsets $n_c$ of A4, A5 and (R2) at the
one window used, and $n_\beta$ for (b). The window is $c=C'_qM+1$ with a constant $C'_q$ that depends on
$(s_{\mathcal C},A,\varkappa,c_w)$.

**Plain English.** Whatever the law of the response, if what the candidates leave unexplained has normal-like tails,
and its squared size along any few candidates is at most $\varkappa$ times its average with $\varkappa<1+1/(2A)$, then
among all models with at most a multiple of $\log n$ predictors the posterior behaves as in Corollary 2: the fitted
law is within $\sqrt{M\log n/n}$ of the best Gaussian linear approximation, strong projected effects are included,
and under the beta-min condition the support of the best linear predictor is selected exactly. With no excess
($\varkappa=1$) the rate is $\sqrt{\log n/n}$; with excess it is slower by the factor $p^{\varkappa-1}$. The same holds
for the full posterior whenever it gives negligible mass to larger models. More candidates (larger $A$) leave less
room for unequal variance.

---

## 4. Examples and meaning

### 4.1 Laws that satisfy (R1)–(R2)

| # | Residual | $K$ | $\varkappa$ | A9′? |
|---|---|---|---|---|
| E1 | $N(0,\sigma^2)$ independent of $x_{\mathcal C}$ | 1 | 1 | yes |
| E2 | Any sub-Gaussian law independent of $x_{\mathcal C}$: Rademacher, uniform, bounded, finite normal mixtures | fixed | 1 | no |
| E3 | Full model A1 with an omitted **binary** predictor $x_O$ independent of the candidates: $\varepsilon_{\mathcal C}=\beta^*_O(x_O-Ex_O)+\varepsilon$ (a two-point normal mixture). This is the failure example of A9′ in [LS] | fixed if $P(x_O=1)$ stays away from 0 and 1, or if $\beta^{*2}_O/\sigma_*^2$ is bounded | 1 | no |
| E4 | $E[\varepsilon_{\mathcal C}\mid x_{\mathcal C}]=0$, $\operatorname{Var}(\varepsilon_{\mathcal C}\mid x_{\mathcal C})=\sigma^2$, shape (skewness, support) depending on $x_{\mathcal C}$ | fixed | 1 | no |
| E5 | Binary response with linear success probability $\pi(x)=\alpha+x^\top\beta\in[\delta,1-\delta]$: $\operatorname{Var}(\varepsilon\mid x)=\pi(1-\pi)$. If $\operatorname{Cov}\{(w^\top\zeta)^2,(x^\top\beta-E x^\top\beta)^2\}\ge0$ for sparse $w$, and either $E\pi=\frac12$ or the candidates are symmetric about their mean, the ratio in (R2) is at most 1 | fixed | 1 | no |
| E6 | Mild unequal variance: $\varepsilon=s(x_{\mathcal C})e$, $e\perp x_{\mathcal C}$, with $s^2\le\varkappa\,Es^2$ and $\varkappa<1+1/(2A)$ | fixed | $\varkappa$ | no |
| E7 | Common random scale: $x=\rho\,g$, $\varepsilon=\rho\,e$, $\rho$ bounded: $\varkappa=E\rho^4/(E\rho^2)^2$ | fixed | as shown | no |

(E5 and E7 are computed by hand here and are to be re-derived in phase 2.)

**Outside the mechanism.** G-c (`COUNTEREXAMPLE_CHECK.md`): $\varkappa=16/7$, exact selection fails for every $A\ge1$.
Heavy tails (Student, log-normal) violate (R1); nothing is claimed for them.

### 4.2 What the target means when the residual is not independent of the candidates

- $\beta^{\mathcal C}$ is the coefficient of the best linear predictor (least squares in the population). It is unique
  under (R0). $S_0^{\mathcal C}$ is the set of candidates with a nonzero coefficient **in that linear predictor**.
- It is not the set of candidates on which the response depends. A candidate that acts only nonlinearly
  ($y=x_1^2+e$, $x_1$ symmetric: $\beta^{\mathcal C}_1=0$) or only on the variance is outside $S_0^{\mathcal C}$. The
  corollary then says that the posterior **excludes** it, at the stated rate. That is a property of the target.
- Under the full model A1, $\beta^{\mathcal C}=\beta^*_{\mathcal C}+\gamma$, where $\gamma$ is now defined as the
  linear-projection coefficient of the omitted signal on the candidates (no Gaussian assumption). The remarks of [LS]
  on stand-ins ($\beta^*_j=0$, $\gamma_j\ne0$) and cancelled effects ($\beta^*_j+\gamma_j=0$) apply unchanged.
- $f_0$ is the best Gaussian linear approximation. When the residual is not $N(0,\sigma^2_{\mathcal C})$ independent of
  the candidates, $f_0$ is **not** the law of the data, and part (i) claims neither recovery of that law nor calibrated
  uncertainty (as in Thm M; 12-01 memo, verdict item 6).
- Unequal variance is where the target and the method part ways: the method treats a null candidate whose square
  moves with $\varepsilon^2$ as informative. (R2) limits this; G-c shows what happens beyond the limit.

---

## 5. Proof sketch (where each assumption is used; what changes)

The route no longer passes through "the candidate problem is an A1 instance". It re-runs the two cited cores, Lemma X
(density) and T03♯ (selection), with the noise events and the two moment steps proved for i.i.d. rows instead of for a
Gaussian vector given $X$. Deterministic parts are kept verbatim.

### 5.1 Reduction and design events — uses (R0), A3, A4, A5, A6, A10

- Scale: L-SCALE with $(a,\sigma)=(\alpha_{\mathcal C},\sigma_{\mathcal C})$; deterministic. From here $\sigma_{\mathcal C}=1$.
- A10 gives $s_0\le s_{\mathcal C}$ (A2 of the cores). A3 enters every count ($p\le n^A$).
- L-DES at the window $q=q_n$ (A4, A5): $p_{\rm ret}=p$; the floor $\lambda_{\min}(G_T)\ge g_0$ and (ND) (A5); (E), (C)
  (A6 with A4, A5; BRIDGE Lemma BR). Unchanged, design only.
- **New design event $\mathcal E_3(q)$ (from A4 only; no new assumption).** Two-sided ratio isometry on $q$-sparse
  directions: $|n^{-1}\sum_i(w^\top\tilde\zeta_i)^2/\operatorname{Var}(w^\top\zeta)-1|\le\delta_n$ with
  $\delta_n=C L^2\sqrt{(q\log(ep/q)+t)/n}$, so $\delta_n\log n\to0$ ($\tilde\zeta$: sample-centred). Standard Bernstein
  plus net (the argument of B2-core with the constant made explicit). It makes sample projections equal to
  population-normalised score sums up to $1\pm\delta_n$, including Schur complements.

### 5.2 Lemma SC (score sums) — uses (R1), (R2), A4. This is the replacement of U4–U8

For $T$ with $|T|=d\le q$ let $\Sigma_T=\operatorname{Corr}(x_T)$ and
$W_T:=n^{-1/2}\Sigma_T^{-1/2}\sum_{i\le n}\zeta_{i,T}\,\varepsilon_i\in\mathbb R^d$. For the block $J$ given $S_0$ define
$W_{J\mid S_0}$ in the same way from the population residuals of $\zeta_J$ on $\zeta_{S_0}$.

- **(a) Cumulant bound.** For a unit vector $a$, $\xi=a^\top\Sigma_T^{-1/2}\zeta_T\,\varepsilon$ has mean $0$
  (projection), variance $\le\varkappa$ ((R2), since $a^\top\Sigma_T^{-1/2}\zeta_T=w^\top\zeta$ with sparse $w$ and unit
  variance), and $\|\xi\|_{\psi_1}\le C_0LK$ (product of two sub-Gaussian variables: A4 and (R1)). A Taylor expansion
  gives $\log Ee^{s\xi}\le\varkappa s^2/2+C(LK)^3|s|^3$ for $|s|LK\le c$. Hence, for $\|\theta\|\le c\sqrt n/(LK)$,
  $$\log E\exp(\theta^\top W_T)\le\frac{\varkappa}2\|\theta\|^2\Big(1+\frac{C_1(LK)^3\|\theta\|}{\sqrt n}\Big).$$
- **(b) Tails.** From (a) and a Chernoff argument for quadratic forms (the form of Hsu, Kakade and Zhang 2012, used at
  $\|\theta\|=O(\sqrt x)$): $P\{\|W_T\|^2>\varkappa_n(d+2\sqrt{dx}+2x)\}\le e^{-x}$ for $x\le n^{1/3}$, with
  $\varkappa_n=\varkappa(1+o(1/\log n))$. This is Laurent–Massart with $\sigma^2$ replaced by $\varkappa_n\sigma^2$.
- **(c) Exponential moment (replaces (F4) and `lem:chi`(b)).** Write $e^{\lambda\|W\|^2/2}=E_g\,e^{\sqrt\lambda g^\top W}$,
  $g\sim N(0,I_d)$ independent. On $\{\|g\|\le R_1\}$ apply (a); on $\{\|g\|>R_1\}$ use the truncation
  $\|W\|\le R_0$, $R_1=4R_0$. For $\lambda\varkappa_n<1$:
  $$E\big[e^{\lambda\|W_T\|^2/2}\mathbf 1\{\|W_T\|\le R_0\}\big]\le2\,(1-\lambda\varkappa_n)^{-d/2}.$$
  Here $R_0^2\asymp d\log n+t$ and the correction in (a) is $O(R_0/\sqrt n)$, which is why the range is $t\le n^{1/4}$
  (enough: the theorems use $t\asymp M\log n$).

The owner's "Hanson–Wright or moment conditions" is (b). The new point is (c): the constant in the exponent is the
score variance $\varkappa$, and $K$, $L$ appear only in lower-order terms.

### 5.3 Noise events — uses (R1), Lemma SC

All events are events of the joint law of the rows (no conditioning on $X$; U2 is dropped).
- (N1′) $|\|e\|^2-N|\le C K^2(\sqrt{Nt}+t)$: Bernstein for $\varepsilon_i^2-1$ ((R1)).
- (N2′) $\|P_Te\|^2\le(1+\delta_n)\|W_T\|^2+o(1)\le C_A'(|T|\log n+t)$ for all $|T|\le q$: $\mathcal E_3$ and SC(b), union
  over $T$ (A3). The centring term $n\bar\zeta\bar\varepsilon$ is of lower order.
- (N3′) $|e^\top(I-M_S)\mu_c|\le\|(I-M_S)\mu_c\|\,\|P_{S\cup S_0}e\|$, then (N2′). No conditional-mean assumption.
- $\mathcal I_t'$: $\bar\varepsilon^2\le2K^2t/n$ ((R1)). $\mathcal B_n'$: $s_y^2\in[\tfrac12,2(M+1)]$ from (N1′), (N3′);
  this also gives "y not constant", so U10 is not needed (the exceptional set is charged to the event).

### 5.4 Density, part (i) — Lemma X inside the window; uses $2A(\varkappa-1)<1$, A5, A6, A10

- X1 (noise event), X3 (small far models), X2 (good models; conditional laws of the working posterior): verbatim on
  the events of §5.3, with new constants.
- X4(b),(c), sizes in $(d_t,\bar m_n]$: Lemma V(a) is deterministic; on the events,
  $\mathrm{BF}_J\le\frac{w(s_0+j)}{w(s_0)}\big(\frac{D_{S_0}}{D_{S_J}}\big)^{1/2}\exp\{(1+\epsilon_3)(1+\delta_n)\|W_{S_J}\|^2/2+3\rho'/2\}$.
  (ND) bounds the determinant ratio pointwise by $[c_D(n+1)]^{-j}$ (A5). SC(c) with $\lambda\in(\frac{2A}{2A+1},\frac1\varkappa)$
  replaces (F4). The sum over $J$ has ratio
  $q=C\,n^{A(1-\lambda)-\lambda/2}$, and $A(1-\lambda)-\lambda/2<0$ iff $\lambda>\frac{2A}{2A+1}$. Such a $\lambda$ exists
  below $1/\varkappa$ **iff $\varkappa<1+\frac1{2A}$**. This is the only place where the threshold enters part (i).
  (C; $M'$) enters through $\rho'\le B$ (A6).
- X4(a), sizes above the cutoff: **not available** (U3). In the window form these sizes are not in the model space of
  $\Pi^w$, and every bound of Lemma X is a ratio $\ell(S)/\ell(S_0)$ or a conditional bound given $S$, so it holds for
  $\Pi^w$ (note $S_0\in\{|S|\le\bar m_n\}$). In Part II, (SZ) is used here and only here:
  $\Pi(B)\le\Pi^w(B)+\Pi(|S|>\bar m_n)$.
- Transfer to the population distance: L-HELL (H-pop), (H-id) with $\varepsilon=\varepsilon_{\mathcal C}$, Lemma T,
  $\mathcal I_t'$; assembly as in `wave2/D/PROOF.md` §6 with one union bound. Unchanged.

### 5.5 Selection, part (ii) — T03♯ inside the window; uses A7′(a) with $j_0^\varkappa$, A7′(b), $\varkappa$

- Events (G1)–(G4): from §5.3; (G4) $N_S\le\varkappa_nC_*\log n$ by SC(b), so $C_*$ becomes $\varkappa C_*$ (with
  $j_0^\varkappa$ in it) and $C_{\rm sel}(s,A,\varkappa)=4\sqrt{\max\{4\varkappa C_*,32[s_0(A+1)+2]\}}$, maximised over
  $s_0\le s$. Expected (to confirm in phase 2): equal to $C_{\rm sel}(s,A)$ at $\varkappa=1$.
- Supersets, `lem:onesup` (deterministic on the events) and `prop:sup`: the exact $\chi^2_j$ law (U5) is replaced by
  $\|(P_{S_0\cup J}-P_{S_0})e\|^2\le(1+\delta_n)\|W_{J\mid S_0}\|^2+o(1/\log n)$ ($\mathcal E_3$; rank $j$, which keeps the
  rate free of $s_0$) and SC(c). Markov's inequality is applied at the power $\lambda=\varkappa_n^{-1}(1-1/\log n)$
  instead of the first moment. The per-predictor factor of the $\lambda$-th moment sum is
  $q_n\le C\,p^{\,1-\lambda}n^{-\lambda/2}(1-\lambda\varkappa_n)^{-1/2}$, and Markov gives
  $\sum_J\mathrm{BF}_J=O_P(q_n^{1/\lambda})=O_P(r_{n,\varkappa})$. At $\varkappa=1$ this is $O_P(\sqrt{\log n/n})$, the rate
  of Thm S.
- Underfitting models: `lem:SvsSp`, `lem:signal`, `lem:signalgain`, `lem:assemble` are deterministic on the events.
  The tail $\Upsilon^{>j_0}$ must beat the prefactor $(2p)^{s_0}(n+1)^{s_0/2}$: this needs
  $j_0\vartheta>(A+\tfrac12)s_0$, hence $j_0^\varkappa$. The strong floor A7′(a) is used on $S_0\cup J$,
  $|J|\le j_0^\varkappa$; A7′(b) gives $\Delta_S\ge L_*\log n$.
- Size tail (Step 0, (C9)): (SZ) at $M=1$ in Part II; absent in Part I.
- L-POST items 1, 2, 4: deterministic. The transfer L-RAND (U), (Q) (conditioning on the design) is not used; the
  constants $K_\varepsilon$, $n'_\varepsilon$ of note 5 now come directly from the Markov bounds.

### 5.6 Every assumption is used

| Assumption | Used in |
|---|---|
| (R0) | definition of the target; i.i.d. rows in SC and all events |
| (R1) | SC(a) ($\psi_1$ norm of the scores), (N1′), $\mathcal I_t'$, $\mathcal B_n'$ |
| (R2), $2A(\varkappa-1)<1$ | SC(a) (variance $\le\varkappa$); the fractional moment in §5.4; the rate, $j_0^\varkappa$ and $C_{\rm sel}$ in §5.5 |
| A10 (L-10) | $s_0\le s_{\mathcal C}$: constants, window, counts |
| cand. A3 (L-03) | all union bounds and the exponent $A(1-\lambda)$ |
| cand. A4 (L-04) | L-DES, $\mathcal E_3$, SC(a) |
| cand. A5 (L-05) | weak floor and (ND): the Occam factor |
| cand. A6 (L-06) | (E), (C): $\rho'\le B$, $\mathcal B_n'$, far models |
| cand. A7′ (L-07, with $j_0^\varkappa$) | §5.5 only |
| (SZ) | Part II only: sizes above $\bar m_n$ |

### 5.7 What changes from the current proof

| Current | Proposed |
|---|---|
| R-M1(a): A9′ = A1, then Thm D and Thm S verbatim | no reduction to A1; Lemma X and T03♯ re-run with i.i.d.-row events |
| noise events given $X$ ($\chi^2$, Gaussian) | joint events from Lemma SC and Bernstein |
| (F4), `lem:chi`(b): exact Gaussian moments | SC(c): Gaussian linearisation + cumulant bound |
| first-moment Markov in `prop:sup` | Markov at power $\lambda<1/\varkappa$ |
| L-RAND (U), (Q) | not used |
| `lem:num` identity for $|S|>m$ | window posterior (Part I) or (SZ) (Part II) |
| $j_0$, $C_{\rm sel}(s,A)$, rate $r_n$ | $j_0^\varkappa$, $C_{\rm sel}(s,A,\varkappa)$, rate $r_{n,\varkappa}$; identical at $\varkappa=1$ |
| range $t\le\sqrt n$ in DIST-1 | $t\le n^{1/4}$ (the statement needs only $t\asymp M\log n$) |

Steps I regard as most exposed in phase 2: SC(c) with the sample-versus-population normalisation at accuracy
$o(1/\log n)$ on the weak window (near-collinear sets, where everything must be in ratio form); the bookkeeping of the
power-$\lambda$ Markov step through `lem:assemble`.

---

## 6. Ramifications

### 6.1 Decision needed (manager, then owner)

Corollary 2 for the **method's posterior** with a non-Gaussian residual needs (SZ), and (SZ) is not derivable from tail
conditions with today's tools (§2.4). Three ways to state the result:
- **(a) Window form as the general Corollary 2** (Part I). Law-level assumptions only; no experiment. Cost: it is a
  statement about models of at most $c\log n$ predictors, not literally about the posterior the engine targets. Part II
  with A9′ stays as the present Corollary 2. *My recommendation.*
- **(b) Part II with (SZ) as a named hypothesis**, credible by the empirical test P-SZ (must be complete before the
  council; HQ approval needed). Cost: a posterior-level hypothesis, and a test that cannot reach the hard regime.
- **(c) Keep a Gaussian part** for the size tail ("near A9′", §2.3): law-level, but narrow.

A second, smaller choice: state the corollary for a fixed $\varkappa<1+1/(2A)$ (as above), or only for $\varkappa=1$
(then L-07 and the rate are unchanged and the statement is shorter). The fixed-$\varkappa$ form is the weakest
mechanism I can support, and G-c makes it tight.

### 6.2 Ledger

| Row | Change | REVISIT |
|---|---|---|
| L-09 (A9′) | CHANGES: split into (R0) kept; Gaussian + independence removed; (R1), (R2) added | Cor M1 |
| NEW (R1) | sub-Gaussian residual | Cor 2G |
| NEW (R2) | bounded score variance, with $2A(\varkappa-1)<1$ in the theorem | Cor 2G |
| NEW (SZ) | size control; only if option (b) is taken | Cor 2G Part II |
| L-07 (A7′) | for the candidate problem of Cor 2G only: $j_0\to j_0^\varkappa$; no change when $\varkappa=1$ | none of Thm S, Cor S1 |
| L-03, L-04, L-05, L-06, L-10 | used as they are (candidate problem) | — |

No new assumption on the design: $\mathcal E_3$ is derived from A4.

### 6.3 Effect on Theorems 1–3 and Corollary 1

- **Theorems 1, 2 and Corollary 1:** statements and proofs unchanged; they keep A1. Applied with $\mathcal C$ = all
  predictors, Part I would give window forms of Theorems 1 and 2 for sub-Gaussian noise with $\varkappa<1+1/(2A)$,
  with the target $f_0$ in place of $f^*$. Not proposed here; it would reopen the scope of B3.
- **Theorem 3 (Thm M):** unchanged. Consistent with it: for fixed $|\mathcal C|$ no condition on $\varkappa$ is needed
  ($A(\varkappa-1)<\frac12$ is a constraint only when $p$ grows polynomially). Part I with $|\mathcal C|\le c_w\log n$
  is a rate version of Thm M for slowly growing candidate sets (option 3 of the 12-01 memo), under stronger moment
  conditions.
- **Theorems 4–5:** not touched (posterior-side work). If option (a) is taken, Theorem 5's bridge would speak about
  $\Pi$, while Cor 2G speaks about $\Pi^w$; this should be noted there.
- **Paper:** [LS] says "Not targeted: a general response law in growing dimension" (§3) and the remark that the
  sub-Gaussian swap "does not repair" three uses (12-01 memo). Both stay true for the full posterior; Part I refines
  them.

### 6.4 Open points

1. (SZ) for a residual that is not near-Gaussian: no proof, no counterexample (§2.4).
2. Whether $A(\varkappa-1)<\frac12$ is necessary for part (i). Heuristically yes at the stated rate (the posterior would
   keep about $p\,n^{-1/(2(\varkappa-1))}$ spurious predictors); G-c proves necessity for (ii)(b) only.
3. The boundary $A(\varkappa-1)=\frac12$ is not covered on either side.
4. (R2) takes a supremum over all sparse directions. The failure mechanism needs many inflated directions; a version
   that allows a bounded number of them is plausible and not attempted.
5. (R1) with sub-exponential or moment conditions. With polynomial moments the bound $n^{-c_HM}$ for every $M$ in (i)
   cannot hold; sub-exponential tails look feasible and are not claimed.
6. Constants: equality $C_{\rm sel}(s,A,1)=C_{\rm sel}(s,A)$; the dependence of $c_H$, $M_0$ on $(K,\varkappa)$.
7. The expectation form ([LS] Cor M1 note 2) is not claimed.
8. Examples E5 and E7 are hand computations.

### 6.5 Sources (none opened in this session; none verified)

I could not consult any of these here. Full references for the verifier, and for the owner if a text is unreachable.

1. Buja, Brown, Berk, George, Pitkin, Traskin, Zhang, Zhao (2019). Models as approximations I: consequences
   illustrated with linear regression. *Statistical Science* 34(4), 523–544. DOI 10.1214/18-STS693. [RAV; (R2)]
2. White (1980). A heteroskedasticity-consistent covariance matrix estimator and a direct test for heteroskedasticity.
   *Econometrica* 48(4), 817–838. DOI 10.2307/1912934. [(R2)]
3. White (1982). Maximum likelihood estimation of misspecified models. *Econometrica* 50(1), 1–25.
   DOI 10.2307/1912526. [(R2); meaning of the target]
4. Lv, Liu (2014). Model selection principles in misspecified models. *JRSS B* 76(1), 141–167.
   DOI 10.1111/rssb.12023. [(R2)]
5. Bühlmann, van de Geer (2015). High-dimensional inference in misspecified linear models. *Electronic Journal of
   Statistics* 9(1), 1449–1473. DOI 10.1214/15-EJS1041. [(R1); target under random design]
6. Wainwright (2019). *High-Dimensional Statistics*. Cambridge University Press. DOI 10.1017/9781108627771. [(R1)]
7. Vershynin (2018). *High-Dimensional Probability*. Cambridge University Press. DOI 10.1017/9781108231596.
   [Lemma 2.7.7 (products), Thm 2.8.1 (Bernstein), Thm 6.2.1 (Hanson–Wright): numbers from memory]
8. Hsu, Kakade, Zhang (2012). A tail inequality for quadratic forms of subgaussian random vectors. *Electronic
   Communications in Probability* 17(52), 1–6. DOI 10.1214/ECP.v17-2079. [SC(b)]
9. Rudelson, Vershynin (2013). Hanson–Wright inequality and sub-gaussian concentration. *Electronic Communications in
   Probability* 18(82), 1–9. DOI 10.1214/ECP.v18-2865.
10. Rudelson, Vershynin (2015). Small ball probabilities for linear images of high-dimensional distributions.
    *International Mathematics Research Notices* 2015(19), 9594–9617. DOI 10.1093/imrn/rnu243. [§2.4]
11. Rossell (2022). Concentration of posterior model probabilities and normalized $L_0$ criteria. *Bayesian Analysis*
    17(2), 565–591. DOI 10.1214/21-BA1262. [(R1); sub-Gaussian errors, misspecification]
12. Gao, van der Vaart, Zhou (2020). A general framework for Bayes structured linear models. *Annals of Statistics*
    48(5), 2848–2878. DOI 10.1214/19-AOS1909. [(R1)]
13. Narisetty, He (2014). Bayesian variable selection with shrinking and diffusing priors. *Annals of Statistics*
    42(2), 789–817. DOI 10.1214/14-AOS1207. [size cap, analogy for (SZ)]
14. Yang, Wainwright, Jordan (2016). On the computational complexity of high-dimensional Bayesian variable selection.
    *Annals of Statistics* 44(6), 2497–2532. DOI 10.1214/15-AOS1417. [size cap, analogy for (SZ)]
15. Castillo, Schmidt-Hieber, van der Vaart (2015). Bayesian linear regression with sparse priors. *Annals of
    Statistics* 43(5), 1986–2018. DOI 10.1214/15-AOS1334. [dimension theorem under Gaussian noise]
16. Grünwald, van Ommen (2017). Inconsistency of Bayesian inference for misspecified linear models, and a proposal for
    repairing it. *Bayesian Analysis* 12(4), 1069–1103. DOI 10.1214/17-BA1085. [related work, unequal variance]
17. Laurent, Massart (2000). Adaptive estimation of a quadratic functional by model selection. *Annals of Statistics*
    28(5), 1302–1338. DOI 10.1214/aos/1015957395. [already used in `X.md` (F1)]
