# LOCKED STATEMENTS: final assumptions A1–A10 and final theorem list (Wave 1 Lead-A, v1.0.1 LOCKED, 2026-11-28)

**Status: LOCKED v1.0.1 (2026-11-28; v1.0 = 13ff8109 plus the post-lock erratum in `council/R3_TRIAGE.md`).** Plan Council PASSED at R3 (Opus 8.9/8.8, Sol 8.8/8.7, Neon 9.4/9.2; 0 open blocking;
bars 8.5 statements / 8.0 plan, Handbook rule 9). The Theory Manager ruled on every finding of R1–R3 (`council/RESPONSE_R1.md`,
`council/RESPONSE_R2.md`, `council/R3_TRIAGE.md`). Any change to A1–A10 or to a theorem statement now needs a new council review.
Sources: HQ curated packet `Theory_work/Wave3/HQ_ADVISORS_2026-11-28/CURATED_PACKET.md` (= "the packet"; §n = its
sections) and its five supporting files. Current draft: Writing `sections/03_theory.tex` at writing/main `df9da1e6`
(the "draft"; copy at `.rc_tmp/leadA/03_theory_df9da1e6.tex`, untracked). Proof sources: listed per theorem in
`MASTER_PROOF_PLAN.md`.
Engine locked: v3.1.1, $g=n$, truncated BB$(1,p)$, $\sigma^2\sim$ IG$(a_0,b_0)$ with $a_0=b_0=0.01$ fixed (all cited proofs use these values), MPM. Terminology: "high-dimensional", $p\le n^A$; never "ultrahigh".

Numbering. A1–A10 keep the draft's numbers. A7 is replaced by **A7′**, A9 by **A9′**. The theorem labels below
(Thm D, Thm S, Cor S1, Thm M, Cor M1) are working labels; Writing assigns the paper numbers (3.x).

---

## 0. Setting and notation (unchanged from the draft §3.1, restated so the statements below are self-contained)

- The observations $(x_i,y_i)$, $i\le n$, are i.i.d. copies of $(x,y)$, with $x\in\mathbb R^p$ in original units.
  $p$ is the raw dimension. It and the law of $(x,y)$ may depend on $n$. A constant is **fixed** if it does not depend
  on $n$.
- Truth (when A1 holds): $y=\alpha^*+x^\top\beta^*+\varepsilon$, $\varepsilon\sim N(0,\sigma_*^2)$, $S_0=\operatorname{supp}\beta^*$,
  $s_0=|S_0|$. $\zeta_j=(x_j-Ex_j)/\operatorname{sd}(x_j)$.
- **Standardised effect** of predictor $j$: $b_j:=|\beta^*_j|\operatorname{sd}(x_j)/\sigma_*$; $b_{\min}:=\min_{j\in S_0}b_j$.
- $\Pi(\cdot\mid D_n)$: the exact posterior of $(S,\beta,\sigma^2)$ of the method as coded, mapped to original units. Its
  model marginal is $\Pi(S\mid D_n)$, with $\mathrm{PIP}_j=\Pi(j\in S\mid D_n)$, $\mathrm{HPM}=\arg\max_S\Pi(S\mid D_n)$
  (any tie rule) and $\mathrm{MPM}=\{j:\mathrm{PIP}_j>1/2\}$.
- A draw defines $f(x,y)=P_x(dx)\,\phi(y;\bar y+(x-\bar x)^\top\beta,\sigma^2)$.
  $d_H(f,g)=(1-\iint\sqrt{fg})^{1/2}$, which is Song & Liang's (SL's) distance divided by $\sqrt2$.
- $r_n:=\sqrt{\log n/n}$; $\epsilon_n:=\sqrt{M\log n/n}$ for a level $M\ge1$.
- **Sparse set:** a set of at most $c\log n$ predictors. A4 and A5 are required in this form: **for every fixed $c>0$
  there is $n_c$ such that, for $n\ge n_c$, they hold for all sets of at most $c\log n$ predictors**, with constants
  $L$, $c_\psi$ that do not depend on $c$. This replaces the draft's ambiguous "for all sufficiently large $n$"
  (l.74–75); $n_c$ is a property of the sequence of laws (Fable memo 1.3). The supplement states each theorem per
  $n$, with the explicit window $q_n(M)=\min\{p,\lceil C_qM\log n\rceil\}$. Each theorem uses only one window
  $c$; see `MASTER_PROOF_PLAN.md` §1, shared lemma L-DES.
- Exceptional data sets. The proofs work on data sets with at least two non-constant columns ($p_{\rm ret}\ge2$) and
  non-constant $y$. (The engine does run with a single retained column; that case is outside the proof domain.) Every
  probability statement counts the other data sets as failures (the draft's convention, §3.1).
- **Threshold convention.** Every "for $n\ge n_0$" below is a threshold that may depend on the fixed constants **and**
  on the sequence thresholds $n_c$ of A4–A5 at the one window $c$ the theorem uses (and on the index $n_\beta$ from which A7′(b) holds, if it holds only eventually; $n_\beta$ enters Thm S(b), Cor S1
  and Cor M1(ii)(b) only, and is displayed in Thm S note 5). No threshold depends on the constants alone, since a law sequence may violate
  A4–A5 for all $n<N$ with $N$ arbitrary (Plan Council R1: OPUS-1, NEON-1, SOL-4).

## 1. Final assumptions

Each assumption is given as **(math)**, **(plain English)** and **(change vs draft)**.

**A1 (Gaussian linear model).** The pairs $(x_i,y_i)$ are i.i.d. copies of $(x,y)$, and
$y=\alpha^*+x^\top\beta^*+\varepsilon$ with $\varepsilon\sim N(0,\sigma_*^2)$ independent of $x$ and $\sigma_*^2>0$. The
quantities $\alpha^*,\beta^*,\sigma_*$ and $P_x$ may depend on $n$.
*Plain English:* the response is a linear function of the predictors plus independent normal noise; the design is
random.
*Change:* none.

**A2 (Sparsity).** $s_0\le s$ for a fixed integer $s\ge0$.
*Plain English:* only a few predictors matter, however many there are.
$s_0$ may vary with $n$ inside $\{0,\dots,s\}$; constants are maxima over this range.
*Change:* that sentence added. (The selection results add $s_0\ge1$ in their own statements.)

**A3 (Dimension).** $2\le p\le n^A$ for a fixed $A\ge1$.
*Plain English:* the number of predictors may grow like any fixed power of $n$ (the high-dimensional regime, by
deliberate choice).
*Change:* none (owner ruling, draft l.63–72).

**A4 (Sub-Gaussian predictors).** Every predictor has positive finite variance. There is a fixed $L\ge1$ such that,
for every fixed $c>0$, there is $n_c$ with
$E\exp(t\,w^\top\zeta)\le\exp\{L^2t^2\operatorname{Var}(w^\top\zeta)/2\}$ for all $n\ge n_c$, every $t\in\mathbb R$ and every
$w\in\mathbb R^p$ supported on a set of at most $c\log n$ predictors.
*Plain English:* every combination of a few standardised predictors has tails no heavier than a Gaussian with the same
variance, up to the factor $L$.
*Change:* none.

**A5 (No near-exact collinearity).** There is a fixed $c_\psi>0$ such that, for every fixed $c>0$, there is $n_c$ with
$n\,\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge c_\psi$ for all $n\ge n_c$ and every nonempty set $T$ of at most $c\log n$
predictors.
*Plain English:* no predictor is an almost exact linear combination of a few others: on every small group, each
predictor keeps a residual variance (given the others) of at least order $1/n$ of its own. Correlations may approach 1,
but no faster than $1-c_\psi/n$.
*Change:* none.

**A6 (Bounded effects).** There is a fixed $\bar b>0$ with $b_j=|\beta^*_j|\operatorname{sd}(x_j)/\sigma_*\le\bar b$ for every $j$.
*Plain English:* no standardised effect is more than a fixed multiple of the noise level. This bounds the signal
**relative** to the noise ($\sigma_*$ itself may tend to 0), and excludes the noiseless limit.
*Change:* none. The bounded-SNR variant A6′ appears at most as a supplement remark (packet §1, §5).

**A7′ (Identifiability and signal), replaces A7.** Put $j_0:=\lceil(2A+1)s_0\rceil+1$.
- **(a) Small-set floor (anchored at the true model).** $\lambda_{\min}\{\operatorname{Corr}(x_{S_0\cup J})\}\ge\varphi^2$
  for every set $J$ of at most $j_0$ predictors outside $S_0$, for a fixed $\varphi\in(0,1]$ (used with $s_0\ge1$, so
  $S_0\cup J\neq\emptyset$). Sets are subsets of
  $\{1,\dots,p\}$, so their size is automatically at most $\min\{p,s_0+j_0\}$.
- **(b) Beta-min.** $\varphi\,b_{\min}\ge C_\beta\sqrt{\log(p\sqrt n)/n}$ for a fixed constant $C_\beta$. The
  assumption only names $C_\beta$; the quantifier "$C_\beta>C_{\rm sel}(s,A)$" sits in the theorem (Fable memo 1.5). With
  $\varphi$ inside, $C_{\rm sel}$ depends only on $(s,A)$. The condition may hold only from some index on; $n_\beta$ is the
  least integer such that (b) holds at every $n\ge n_\beta$ ($n_\beta=1$ if it holds at every $n$; §0, Thm S note 5).

*Plain English:* (a) the true predictors, together with any small group of other predictors (about $(2A+1)$ times the
size of the true model), are not nearly collinear: none of them is strongly explained by the rest. (b) Every true effect exceeds
$\sqrt{\log(p\sqrt n)/n}$ by a large enough fixed factor. This is a **sufficient** threshold for this posterior, not a
limit for all methods. Its $\sqrt{\log p/n}$ part is the order below which no method can recover the support uniformly over
the unknown support locations, when $p$ grows polynomially; the extra $\tfrac12\log n$ inside the root is the price of the unit-information ($g=n$) prior.
(For fixed $p$ other methods can do better; Plan Council R1: SOL-1, OPUS-3.)
*Why (a) is needed, and why A5 alone is not enough (packet §1, Astra's example; it goes in the paper).* Take two
predictors with correlation $1-c/n$. They satisfy A5. At the threshold scale, the Kullback–Leibler divergence over $n$
observations between "the effect is on $x_1$" and "the effect is on $x_2$" is $c\,b_{\min}^2\to0$. So no posterior can
tell the two apart, and a beta-min condition with A5 alone cannot give selection.
*Two floors, on two windows that must not be merged (Fable memo 1.4).* A7′(a) is a fixed floor on the **strong window**
$S_0\cup J$, $|J|\le j_0$, used only for the signal bound, the ridge correction and the rank of deletions. A5 (with A4)
gives $\lambda_{\min}(G_T)\ge g_0$ on the **weak window** $S_0\cup J$, $|J|\le m^\sharp_n$, so $|T|\le\min(p,s_0+m^\sharp_n)$.
That gives exact $\chi^2_{|J|}$ laws and the Occam factor for supersets, and absorbs rivals with more than $j_0$ nulls.
A5 is used in the selection proof but not shown necessary there; the paper claims A5's necessity only for density
(Prop. NEC, fixed-design core).
*Sufficient form (simpler to read, stronger):* A7′(a) holds if $\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge\varphi^2$ for
every set $T$ of at most $(2A+2)s+2$ predictors (since $s_0+j_0\le(2A+2)s+2$). The anchored form is the one the proof
uses (`W3-POST/STATEMENT.md:68-70`, $(F_\lambda)$). It is strictly weaker: Astra's example of $j_0+1$ equicorrelated
nulls, with correlation $(-1+1/n)/j_0$, satisfies A5 and the anchored form but fails the all-subsets form
(adviser memo, item 3). By interlacing, the anchored form still gives the floor on every set of at most $j_0$
predictors, so it excludes duplicated columns.
*Change:* the draft's selection margin A7 (accounting set $Q_n$, leakage, $h$, $\bar u_d$) and Conjecture 3.3 move to
the supplement as a conjecture. The draft's Remark `rem:th-margin` (a beta-min sufficient for A7) is deleted from the
main text, because A7 has no proof.

**Pseudo-true objects (any candidate set $\mathcal C$).** $(\alpha_{\mathcal C},\beta^{\mathcal C})=\arg\min_{\alpha,\beta}E(y-\alpha-x_{\mathcal C}^\top\beta)^2$
(unique when $\operatorname{Var}(x_{\mathcal C})$ is nonsingular), $\sigma^2_{\mathcal C}=E(y-\alpha_{\mathcal C}-x_{\mathcal C}^\top\beta^{\mathcal C})^2$,
$\varepsilon_{\mathcal C}=y-\alpha_{\mathcal C}-x_{\mathcal C}^\top\beta^{\mathcal C}$, $S_0^{\mathcal C}=\operatorname{supp}\beta^{\mathcal C}$,
$s^{\mathcal C}_0=|S_0^{\mathcal C}|$, and $f_0(x_{\mathcal C},y)=P_{x_{\mathcal C}}(dx_{\mathcal C})\,\phi(y;\alpha_{\mathcal C}+x_{\mathcal C}^\top\beta^{\mathcal C},\sigma^2_{\mathcal C})$.

**A8 (Fixed candidate dimension).** The pairs $(x_{\mathcal C,i},y_i)$, $i=1,2,\dots$, form **one** i.i.d. sequence of
copies of $(x_{\mathcal C},y)$, whose joint law is fixed (it does not depend on $n$); $\mathcal C$ is a fixed set with
$2\le|\mathcal C|<\infty$; **(a)** $Ey^2<\infty$, $E\|x_{\mathcal C}\|^2<\infty$,
$\operatorname{Var}(x_{\mathcal C})$ is nonsingular and $\sigma^2_{\mathcal C}>0$; **(b)** (used only for exact
support) $E(x_j^2\varepsilon^2_{\mathcal C})<\infty$ for every $j\in\mathcal C$. Results concern $n\ge2|\mathcal C|$,
where the cap is $K=|\mathcal C|$.
*Plain English:* a fixed set of candidate predictors is used, with any joint law of the candidates and the response
that has finite second moments, non-degenerate candidates and a response not exactly linear in them. The response may be discrete, heteroscedastic or nonlinear.
*Why one fixed law:* with an $n$-dependent law, e.g. $y=n^{-1}x_1+\varepsilon$, the projected support is $\{1\}$ for
every $n$, yet the KL divergence from the null over $n$ observations is $1/(2n)$, so no rule that consistently excludes $x_1$ under the null
can consistently include it here (adviser memo, item 2). The case $|\mathcal C|=1$ is outside the proof domain of §0 (the engine runs with a single retained column, but the proofs assume at least two).
*Change:* wording made explicit (one sequence, finite $|\mathcal C|$); content as in the draft, l.312–316. The pseudo-true
objects are defined above (as in the draft, l.263–281).

**A9′ (Gaussian residual given the candidates), replaces A9.** For a candidate set $\mathcal C=\mathcal C_n$ that is fixed
before the data are seen, the pairs $(x_{\mathcal C,i},y_i)$ are i.i.d.,
$\operatorname{Var}(x_{\mathcal C})$ is nonsingular, and the
residual $\varepsilon_{\mathcal C}=y-\alpha_{\mathcal C}-x_{\mathcal C}^\top\beta^{\mathcal C}$ is $N(0,\sigma^2_{\mathcal C})$
and independent of the whole vector $x_{\mathcal C}$, with $\sigma^2_{\mathcal C}>0$.
*Why this form:* it is exactly A1 for the candidate data, which is what this proof route uses: the Gaussian likelihood
exactly (the identity $E[m_b(S)/f_0]=1$, exact $\chi^2$ laws, the truncated moment). It is sufficient; necessity is not
claimed. Full rank of $\operatorname{Var}(x_{\mathcal C})$ makes $\beta^{\mathcal C}$ the unique projection coefficient;
it is part of the definition of the target, not a need of the D/S proofs (which use only A4–A5 for the candidate
problem).
*Remark (data-split candidates; not part of the theorem).* If $\mathcal C$ is chosen on data independent of the
analysis sample, Cor M1 applies conditionally on $\mathcal C$, provided its hypotheses and constants (including the
$n_c$) hold uniformly over the admissible realisations of $\mathcal C$.
*Plain English:* given the measured candidates, the response is still Gaussian and linear. Only the coefficients and
the noise variance change.
*Remark that replaces the old structural wording (paper).* Assume A1 and that $\operatorname{Var}(x_{\mathcal C})$ is
nonsingular. Then A9′ is equivalent to the structural form: the
left-out signal is $x_O^\top\beta^*_O=\alpha_O+x_{\mathcal C}^\top\gamma+\varepsilon_O$, with
$\varepsilon_O\sim N(0,\tau^2)$, $\tau^2\ge0$ ($\tau^2=0$: $\varepsilon_O\equiv0$), independent of $x_{\mathcal C}$. Then $\beta^{\mathcal C}=\beta^*_{\mathcal C}+\gamma$ and
$\sigma^2_{\mathcal C}=\sigma_*^2+\tau^2$ (Cramér's decomposition theorem). This holds whenever $(x_{\mathcal C},x_O)$ is
jointly Gaussian with $\operatorname{Var}(x_{\mathcal C})$ nonsingular. (Without nonsingularity, $\beta^{\mathcal C}$ is not
unique and the equivalence fails: Plan Council R1, NEON-2.) A9′ itself does not need A1.
*Change:* the candidate versions of A3–A7′ move out of the assumption and are listed in Cor M1.

**A10 (Sparse pseudo-true model).** $|S_0^{\mathcal C}|\le s_{\mathcal C}$ for a fixed integer $s_{\mathcal C}\ge0$.
*Plain English:* the best linear predictor from the candidates uses only a few of them.
*Change:* none. The paragraph on when A10 holds (draft l.344–352) is kept.

### 1a. Which theorem uses which assumption

| | A1 | A2 | A3 | A4 | A5 | A6 | A7′(a) | A7′(b) | A8 | A9′ | A10 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| Thm D (density) | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | | | | | |
| Thm S(a) (inclusion) | ✓ | ✓ ($s_0\ge1$) | ✓ | ✓ | ✓ | ✓ | ✓ | per strong $j$ | | | |
| Thm S(b), Cor S1 | ✓ | ✓ ($s_0\ge1$) | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | | | |
| Thm M (any law) | | | | | | | | | ✓ | | |
| Cor M1 (many candidates) | via A9′ | via A10 | cand. | cand. | cand. | cand. | cand. (selection) | cand. (selection) | | ✓ | ✓ |

"cand." = the assumption for the candidate problem $(x_{\mathcal C},y;\beta^{\mathcal C},\sigma^2_{\mathcal C})$.

## 2. Final theorem statements

### Thm D — Consistency of the fitted density (SL Thms 1–2, Cor 1). Statement unchanged from the draft (Thm 3.1)

**(math)** Assume A1–A6. There are fixed constants $c_H>0$ and $M_0$, depending only on $s,A,L,c_\psi,\bar b$ (with $a_0=b_0=0.01$ fixed), such that, for every fixed $M\ge M_0$ and all
$n\ge n_0(M)$,
$$P^*\big[\Pi\{d_H(f,f^*)>\epsilon_n\mid D_n\}>n^{-c_HM}\big]\le n^{-c_HM},\qquad \epsilon_n=\sqrt{M\log n/n}.$$
**(plain English)** Except on data sets of probability at most $n^{-c_HM}$, the posterior gives at most that much
probability to joint laws of $(x,y)$ farther than $\sqrt{M\log n/n}$ from the truth. No beta-min condition and no fixed
eigenvalue floor are needed.
**Notes.** (1) The quantifier order is "for each fixed $M\ge M_0$, for $n\ge n_0(M)$" (packet §4). The source
(W3-DIST Theorem A(i)) is stronger, with one $n_0$ for all $M\le\sqrt n/\log n$; the paper does not claim that.
(2) For level $M$ the proof uses A4–A5 on the single window $q_n=\min\{p,\lceil C_qM\log n\rceil\}$,
$C_q=2(s(A+2)+4)/\log2$, which is a sparse set with $c=C_qM+1$ (since $\lceil C_qM\log n\rceil\le(C_qM+1)\log n$ for
$n\ge3$). Hence $n_0(M)$ depends on $M$, the constants above, and the threshold $n_c$ of A4–A5 at $c=C_qM+1$; it also
enforces $\sqrt n/\log n\ge M$ (the range of [DIST] Theorem A) and $n\ge3$.
(3) Optional corollary (supplement): $\Pi\{d_H>\epsilon_n\mid D_n\}\to0$ almost surely when $c_HM>1$ (Borel–Cantelli).

### Thm S — Selection consistency, headline (SL Thm 3; SL Thm S and Cor S1)

Let $c_0(s,A):=\max_{1\le s_0\le s}\max\{4C_*,\,32[s_0(A+1)+2]\}$, with $C_*$ the T03 proof constant, and
$C_{\rm sel}(s,A):=4\sqrt{c_0(s,A)}$.

**(math)** Assume A1–A6 with $1\le s_0\le s$, and A7′(a). Fix a constant $C_\beta>C_{\rm sel}$.
- **(a) Inclusion of strong predictors, with no lower bound on the other effects.** Let
  $J_n:=\{j\in S_0:\ \varphi\,b_j\ge C_\beta\sqrt{\log(p\sqrt n)/n}\}$, a deterministic set. Then
  $\Pi(S\supseteq J_n\mid D_n)=1-O_P(r_n)$. Hence $\max_{j\in J_n}(1-\mathrm{PIP}_j)=O_P(r_n)$ (vacuous if $J_n=\emptyset$).
- **(b) Exact selection.** If also A7′(b) holds with this $C_\beta$ (from its index $n_\beta$ on), so that $J_n=S_0$ for $n\ge n_\beta$, then
  $$1-\Pi(S_0\mid D_n)=O_P(r_n),\qquad \max_{1\le j\le p}|\mathrm{PIP}_j-\mathbf 1\{j\in S_0\}|\le1-\Pi(S_0\mid D_n),$$
  and $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\to1$.

**(plain English)** (a) Every true predictor whose standardised effect clears the threshold by the factor $C_\beta/\varphi$ is
included with posterior probability close to one, however small the other effects are (A6 still applies). (b) If every true effect clears it,
the posterior concentrates on the exact true model at the rate $\sqrt{\log n/n}$. Every inclusion probability is then
near 1 for true predictors and near 0 for the others, and, with probability tending to one, the highest-probability
model and the median-probability model both equal the true model.
**Notes.** (1) $C_{\rm sel}$ is a proof constant and is labelled *not sharp*. Its value goes in the supplement.
At $s=5$, $A=2$ we have $c_0=775.55$ and $C_{\rm sel}=4\sqrt{c_0}\approx111.4$, uniformly over
$2\le p\le n^A$. At $p=n^2$ the requirement is asymptotically only $\sqrt{8c_0/2.5}\approx49.8$, because
$\log(p\sqrt n)=2.5\log n$ there. The packet's "about 49.8" is this $p=n^2$ value (`ASTRA_PHASE2.md` §2). Both
are in the units of A7′(b); they are two sufficient multipliers from the same conservative argument, in different
dimension regimes ($111.4$ for all $2\le p\le n^A$; $49.8$ only when $p=n^2$). In the main text, write "for every fixed $C_\beta$
larger than a constant $C_{\rm sel}(s,A)$ given in the supplement". (2) The inequality $C_\beta>C_{\rm sel}$ is strict;
the strictness is what gives a fixed $c>c_0$ uniformly in $p\ge2$ (`MASTER_PROOF_PLAN.md` S-2). (3) $J_n$ is defined
by **population** effects. The proof shows $J_n\subseteq J^{\rm sample}_n(c)$ on the design event. (4) $s_0=0$ is not
claimed (packet §5). (5) Meaning of $O_P$, with every starting index displayed. Let $n_{C_q+1}$ be the A4–A5 threshold at $c=C_q+1$. Let
$n_\beta$ be the least integer such that A7′(b) holds with this $C_\beta$ at every $n\ge n_\beta$ ($n_\beta=1$ if it
holds for all $n$); like $n_c$, it is a property of the sequence of laws. For every $\varepsilon>0$ there are
$K_\varepsilon$ and $n'_\varepsilon$, depending only on $\varepsilon$ and $(s,A,L,c_\psi,\bar b,\varphi,C_\beta)$
($n'_\varepsilon$ through $C_\beta$ also via $n\ge c/(c-c_0)$, [T03R] (C10)), such that:
part (a): $P^*\{1-\Pi(S\supseteq J_n\mid D_n)\le K_\varepsilon r_n\}\ge1-\varepsilon$ for every
$n\ge n^{(a)}_\varepsilon:=\max\{n_{C_q+1},\,n'_\varepsilon\}$ ($n_\beta$ does not enter: $J_n$ is defined row by row
and may be empty);
part (b): $P^*\{1-\Pi(S_0\mid D_n)\le K_\varepsilon r_n\}\ge1-\varepsilon$ for every
$n\ge n^{(b)}_\varepsilon:=\max\{n_{C_q+1},\,n_\beta,\,n'_\varepsilon\}$.
At a row $n<n_\beta$ with a true effect below the threshold, (b) claims nothing, and (a) still applies to
$J_n\subsetneq S_0$. The limit $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\to1$ is along $n\ge n_\beta$.
A per-$n$ form (uniform over all laws satisfying the window condition at that $n$) is stated in the supplement only if
Lead-S proves the optional route S-4alt (`MASTER_PROOF_PLAN.md`). (6) One sentence in the paper: when $1\le s_0<p$ and $s_0+1\le K$, the rate cannot be improved by more than a
factor $\sqrt{\log n}$, since then $1-\Pi(S_0)\ge1/(1+\sqrt{n+1})$ for every data set in the proof domain (Prop. LB,
registry `claims.tsv:346`, PROVED-CHECKED; source `W3-POST/STATEMENT.md:101-104`). For $s_0=p$ or $s_0=K$ there is no
superset of $S_0$ in the model space and the bound does not apply. (7) Target for DEFINITIVE, not for Criterion 2: the
expectation form $E^*\{1-\Pi(S_0\mid D_n)\}=O(r_n)$ in (b), via `W3-POST2/lemmas/C_expectation.md` case (i) and the
per-$n$ bound $E\delta_n\le Cr_n+P(\mathcal A_n^c)$. It needs its own line check (Fable memo 4.3). It is not claimed for (a).

### Cor S1 — Fixed effects

**(math)** Assume A1–A6 with $1\le s_0\le s$, and A7′(a). If $b_{\min}\ge\underline b$ for a fixed $\underline b>0$ (a
**standardised** lower bound; a fixed raw effect with $\operatorname{sd}(x_j)\to0$ can be undetectable), the conclusions of
Thm S(b) hold. (Apply Thm S(b) with $C_\beta:=C_{\rm sel}+1$. Since $\log(p\sqrt n)\le(A+\tfrac12)\log n$, A7′(b) then holds at
every $n\ge3$ with $C_\beta\sqrt{(A+\tfrac12)\log n/n}\le\varphi\,\underline b$, so here $n_\beta\le n^*(\underline b,\varphi,A,s)$.)
**(plain English)** If every true standardised effect is at least a fixed size, the true model is recovered exactly.
**Note (nesting).** Cor S1 replaces the draft's Thm 3.2, but its hypotheses do not contain the old ones. The old
theorem assumed a fixed floor on one prescribed window of $5(A+1)(s_0+1)\log n$ predictors. Cor S1 assumes A4–A5 in
the "every fixed $c$" form, i.e. on **every** logarithmic window, while the old fixed floor gives A5 only for
$c\le5(A+1)(s_0+1)$. (The proof window $C_q\log n$ is not in general wider than the old one: at $s=s_0=5$, $A=2$ it is
$69.2\log n$ against $90\log n$.) This is a deliberate simplification (packet §2 drops the old form); no claim is made
that Cor S1 generalises the old theorem. *Supplement remark:* in the per-$n$ form with the single window $q_n(1)$, the old **design-window** conditions
(sub-Gaussian directions and the fixed floor on sets of at most $5(A+1)(s_0+1)\log n$ predictors) imply the new ones
(A4 and A5 on sets of at most $q_n(1)$, the latter with $c_\psi=\varphi^2$, and A7′(a)) at every $n\ge3$ with
$\min\{p,\lceil C_q\log n\rceil\}\le5(A+1)(s_0+1)\log n$, where $C_q$ is computed at $s$. A sufficient condition is
$C_q+1/\log n\le5(A+1)(s_0+1)$. It holds for $s=s_0\ge2$ and every $A\ge1$, and for $s=s_0=1$ when $A\ge1.1$ and $n\ge8$
(at $A=1.03$, for example, when $\log n\ge64$); it fails at every $n$ for $s=s_0=1$ with $A\le1.027$ (when $p>\lceil C_q\log n\rceil$), and it can fail when $s>s_0$. The effect conditions need no
comparison: both statements assume the same standardised conditions, A6 and $b_{\min}\ge\underline b$ (draft `03_theory.tex`
l.103–105, 142–144). So this remark concerns the design conditions only.

### Thm M — Misspecification: fixed candidates, any response law (SL Thm 4, Cor 2)

**(math)** Assume A8(a). Then, $P^*$-almost surely (one null set for all $\epsilon$):
- **(i) Density.** $\Pi\{d_H(f,f_0)>\epsilon\mid D_n^{\mathcal C}\}\to0$ for every fixed $\epsilon>0$.
- **(ii) Inclusion.** $\Pi(S\supseteq S_0^{\mathcal C}\mid D_n^{\mathcal C})\to1$.
- **(iii) Exact support.** If in addition A8(b) holds, i.e. $E(x_j^2\varepsilon_{\mathcal C}^2)<\infty$ for every $j\in\mathcal C$, then
  $\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\to1$, and $\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C}$ for all large $n$.

Here $f_0(x_{\mathcal C},y)=P_{x_{\mathcal C}}(dx_{\mathcal C})\,\phi(y;\alpha_{\mathcal C}+x_{\mathcal C}^\top\beta^{\mathcal C},\sigma^2_{\mathcal C})$
is **defined** as the Gaussian linear law that maximises the expected Gaussian log score
$E\log\phi(y;\alpha+x_{\mathcal C}^\top\beta,\sigma^2)$, uniquely by A8(a), and $d_H(f,f_0)$ compares two Gaussian
conditional laws of $y$ averaged over the same $P_{x_{\mathcal C}}$, whatever the law of $y$,
and $\Pi(\cdot\mid D_n^{\mathcal C})$ is the posterior computed from $(y,X_{\mathcal C})$ with $p$ replaced by $|\mathcal C|$.
All statements hold along one i.i.d. sequence from the fixed law. $S_0^{\mathcal C}=\emptyset$ is covered.
**(plain English)** Whatever the true law of the response, with a fixed set of candidates the posterior settles on the
best Gaussian linear approximation built from them. Almost surely, the posterior probability of keeping every candidate
that this approximation uses tends to one.
If the scores have finite variance, it selects exactly those candidates.
**Notes.** (1) SL Thm 4 assumes a Gaussian linear full model; A8 drops it. SL Cor 2 is inclusion in probability;
(ii) is almost sure; (iii) adds exclusion, which SL do not prove. (2) The moment condition in (iii) is used only for
exclusion, through the LIL. (3) $f_0$ is called the KL projection (SL (17); $\beta^{\mathcal C}$ is their (19)) only when some Gaussian working law
has finite KL divergence from the truth (draft l.276–280). Example where it has none: $x_{\mathcal C}$ two independent
$N(0,1)$ and $y\sim$ Bernoulli$(1/2)$ independent of them. Every Gaussian law has infinite KL divergence from the
truth, yet the log-score maximiser $N(1/2,1/4)$ is unique (adviser memo, item 1).

### Cor M1 — Many candidates (omitted predictors, high dimension)

**(math)** Let $\mathcal C=\mathcal C_n$ be fixed before the data are seen, with $2\le|\mathcal C|\le n^A$ for a fixed
$A\ge1$. Assume A9′ and A10, and assume A4–A6 for the candidate problem (A4 and A5 are inherited from the full-design A4,
A5 when those hold; A6 and A7′ are not, since $\beta^{\mathcal C}=\beta^*_{\mathcal C}+\gamma$ in units of $\sigma_{\mathcal C}$), i.e. with
$(x_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C})$ in place of $(x,\beta^*,\sigma_*^2)$.
- **(i)** The conclusion of Thm D holds for $\Pi(\cdot\mid D_n^{\mathcal C})$ with $f_0$ in place of $f^*$, and with
  $s_{\mathcal C}$ in place of $s$ in the constants.
- **(ii)** Suppose also $1\le|S_0^{\mathcal C}|$ (so $s_{\mathcal C}\ge1$), and write
  $b^{\mathcal C}_j=|\beta^{\mathcal C}_j|\operatorname{sd}(x_j)/\sigma_{\mathcal C}$ (units of $\sigma_{\mathcal C}$, not $\sigma_*$).
  Fix $C_\beta>C_{\rm sel}(s_{\mathcal C},A)$. **(a)** If A7′(a) holds for the candidate problem, the conclusion of
  Thm S(a) holds with $S_0^{\mathcal C}$, $b^{\mathcal C}_j$ in place of $S_0$, $b_j$. **(b)** If, in addition, A7′(b) holds for
  the candidate problem with this $C_\beta$, the conclusion of Thm S(b) holds with $S_0^{\mathcal C}$ in place of $S_0$.
  (The explicit threshold is needed: with $|\mathcal C|=2$ and one signal of size $C_\beta\sqrt{\log(2\sqrt n)/n}$,
  $C_\beta<\sqrt2$, the true model's posterior tends to 0; Plan Council R1, SOL-3.)
  Thresholds are as in Thm S note 5, with the candidate-problem $n_c$ and, for (b), the candidate-problem $n_\beta$.

**(plain English)** If the measured candidates leave Gaussian noise behind, the candidate problem is itself a Gaussian
linear model, with coefficients $\beta^{\mathcal C}$ and noise variance $\sigma^2_{\mathcal C}$. So Thm D and Thm S
apply to it, each under its own hypotheses, and nothing more is claimed.
(i) Under A10 and the candidate A3–A6, the posterior concentrates on joint laws of $(x_{\mathcal C},y)$ within
$\sqrt{M\log n/n}$ of $f_0$, the law built from the best linear predictor from the candidates. This concerns the fitted
law only: it says nothing about which candidates are selected, or about individual coefficients.
(ii)(a) Under the candidate small-set floor A7′(a), every candidate whose projected effect $b^{\mathcal C}_j$ clears the
threshold is included with posterior probability close to one. Nothing is claimed about excluding the other candidates.
(ii)(b) If, in addition, every nonzero projected effect clears the threshold (candidate A7′(b)), the posterior
concentrates on the target support $S_0^{\mathcal C}$ exactly.
*What the target is (a property of $S_0^{\mathcal C}$, not of the method).* When the full model A1 also holds,
$\beta^{\mathcal C}=\beta^*_{\mathcal C}+\gamma$ (remark after A9′). So $S_0^{\mathcal C}$ can contain a candidate with
no effect of its own that stands in for a left-out predictor ($\beta^*_j=0$, $\gamma_j\ne0$), and it can omit a true
predictor whose effect is cancelled ($\beta^*_j\ne0$, $\beta^*_j+\gamma_j=0$). The method is shown to keep a stand-in
only when its projected effect is strong, under (ii)(a), and to drop a cancelled predictor only when exact selection
holds, under (ii)(b). Without the selection hypotheses of (ii), we make no claim that the posterior recovers these
features of the target support.
**Notes.** (1) Under A9′ the candidate data satisfy A1 with $(\alpha_{\mathcal C},\beta^{\mathcal C},\sigma_{\mathcal C})$,
and $f_0$ is their true joint density. So Cor M1 is Thm D and Thm S applied to the candidate problem (one paragraph).
(2) Optional sentence (supplement): the expectation form $E^*\{1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\}=O(r_n)$
follows from W3-POST2 Claim C case (i) (`W3-POST2/lemmas/C_expectation.md:8-16`). It is not part of Criterion 2. The rate needs the per-$n$ inequality $E\delta_n\le Cr_n+P(\mathcal A_n^c)$ with
B3's exponentially small design-failure bound, preprocessing failures included under a bounded loss convention; mere
$P(\mathcal A_n^c)=o(1)$ would lose the rate (adviser memo, item 8).
(3) The Grünwald–van Ommen sentence (why the high-dimensional result needs A9′ and Thm M does not) stays between Thm M
and A9′.

## 3. Dropped and moved (packet §2, §5)

- **Dropped from the main text:** draft Thm 3.5 (`thm:th-omitted`, Gaussian predictors; covered by Cor M1), Conjecture 3.3
  (selection under A7), Conjecture 3.6 (misspecification).
- **Moved to the supplement:** A7 (margin form) and its conjecture; A6′ (bounded SNR), at most as a remark; the
  sharpened constant $\approx5.16(1+\eta)$ (optional, separately reviewed; it gives $O_P(r_n+n^{-\gamma})$); the null
  model $s_0=0$ (optional).
- **Not targeted:** a general response law in growing dimension.

## 4. Song & Liang map (replaces draft Table 1)

| SL result | Here | Statement |
|---|---|---|
| Thms 1–2, Cor 1 (density) | Thm D | fixed prior, no tuning sequences; $p\le n^A$ |
| Thm 3 (inclusion of identifiable predictors) | Thm S(a) | each strong predictor, no lower bound on the others |
| Thm S, Cor S1 (MAP) | Thm S(b), Cor S1 | exact model, rate $r_n$, HPM = MPM = $S_0$ |
| Thm 4 (misspecified subset) | Thm M(i) | any response law, second moments |
| Cor 2 (pseudo-true support) | Thm M(ii)–(iii); Cor M1 | inclusion a.s.; exact support under score moments; high-dimensional under A9′ |

## 5. Council-resolved items (Plan Council R1, all three seats agree; Manager: ADOPT)

1. A7′(a) stays in the anchored form; the all-subsets form on $(2A+2)s+2$ predictors is the checkable sufficient
   condition (remark). Plain sentence for the paper: "the true predictors together with any $(2A+1)s_0+1$ others are
   not nearly collinear".
2. Cor S1 does not nest the old Thm 3.2. Accepted, with the corrected reason (note under Cor S1).
3. Main text: "for every fixed $C_\beta$ larger than a constant $C_{\rm sel}(s,A)$, given explicitly in the supplement and
   not sharp". Supplement: $4\sqrt{c_0}$, the definitions of $c_0$ and $C_*$, and the values $111.4$ (uniform in $p$) and
   $49.8$ ($p=n^2$).
