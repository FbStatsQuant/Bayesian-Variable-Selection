# Theorem 2 + Corollary 1, phase 1, round 1: DRAFT_F (Prover-F2)

Prover-F2, 2026-12-05. Brief: `BRIEF_PROVERS.md` (dept/theory-t2, 049ab8e3). Protocol: `Docs/HQ/THEORY_PROTOCOL.md`.
Paths are relative to `Theory_work/` unless they start with `Docs/`. [LS] = `Dept/wave1_plan/LOCKED_STATEMENTS.md` (v1.1).
[PF] = `Dept/wave2/S/PROOF.md` (PROOF@0.4, DEFINITIVE, with the LOCK v1.1 edit). [T03R] =
`Wave3/W3-T03ACC/sources/W1-T03R/PROOF.md`. [W3P] = `Wave3/W3-POST/STATEMENT.md`.
Nothing in this file is marked verified in the sense of the protocol: every literature item is for the Sonnet verifier.

## 0. Summary

- **Statement.** I keep Thm S and Cor S1 of [LS] v1.1. I propose two changes, both separable:
  **Δ1** (wording only) writes the proof constant $C_*$ explicitly, so that $C_{\rm sel}(s,A)$ can be computed from the
  statement; **Δ2** (a strengthening that is already proved) moves the expectation bound of [LS] note (7) into part (b) and
  replaces "$P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\to1$" by "$\ge1-O(r_n)$". Without Δ2 the statement is the locked one.
- **Assumptions.** Seven ledger rows, all tagged "uses": L-01 … L-06 and L-07 (a), (b). No NEW row. No CHANGES.
  So no other theorem is marked REVISIT.
- **Credibility.** L-01 and L-03: Fundamental (the protocol's own two examples). L-02, L-04, L-05, L-06, L-07(a),
  L-07(b): Literature, with the exact items in §6. No Empirical route is needed, and I propose no experiment.
- **Sketch.** Every assumption is used; the map is in §3 (file, step, line).
- **Beta-min.** Form and rate are standard (§4). The constant is not sharp: $C_{\rm sel}(s,A)\ge C_{\rm sel}(1,1)=4\sqrt{128}\approx45.3$,
  $C_{\rm sel}(10,1)\approx106.1$ (the brief's figure; it is the $s=10$ value), $C_{\rm sel}(5,2)\approx111.4$; the necessary side
  is $\sqrt2$. The S1 simulation signals are below the proved threshold by a factor of about 9 to 16 (§4.4).

## 1. Statement

### 1.1 Setting (definitions; [LS] §0, unchanged)

- Data: $(x_i,y_i)$, $i\le n$, i.i.d. copies of $(x,y)$, $x\in\mathbb R^p$ in original units. $p$ and the law of $(x,y)$ may
  depend on $n$. A constant is **fixed** if it does not depend on $n$.
- Truth (under A1): $y=\alpha^*+x^\top\beta^*+\varepsilon$, $S_0=\operatorname{supp}\beta^*$, $s_0=|S_0|$.
  $\zeta_j=(x_j-Ex_j)/\operatorname{sd}(x_j)$. Standardised effect $b_j:=|\beta^*_j|\operatorname{sd}(x_j)/\sigma_*$;
  $b_{\min}:=\min_{j\in S_0}b_j$.
- $\Pi(\cdot\mid D_n)$ is the **exact posterior of the method as coded** (engine v3.1.1): constant columns dropped, columns
  and response standardised, $g=n$ with unit ridge, truncated BB$(1,p)$ prior on models of size at most
  $K=\min(p_{\rm ret},\lfloor n/2\rfloor)$, $\sigma^2\sim\mathrm{IG}(0.01,0.01)$ (formulas: `Dept/wave2/shared/L-SCORE.md`, Setting and
  (1)(a)). $\mathrm{PIP}_j=\Pi(j\in S\mid D_n)$; $\mathrm{HPM}=\arg\max_S\Pi(S\mid D_n)$ (any tie rule);
  $\mathrm{MPM}=\{j:\mathrm{PIP}_j>1/2\}$. The theorem is about this posterior, not about any sampler.
- $r_n:=\sqrt{\log n/n}$. $P^*$, $E^*$: probability and expectation under the truth.
- Exceptional data sets (fewer than two non-constant columns, or constant $y$) count as failures in every probability,
  and the loss $1-\Pi(\cdot\mid D_n)$ is set to 1 on them in every expectation.
- Constants. $j_0(k):=\lceil(2A+1)k\rceil+1$ and
  $$C_*(k,A):=2k+3\big[A\,j_0(k)+k+\log(j_0(k)+1)+1\big],\qquad c_0(s,A):=\max_{1\le k\le s}\max\{4C_*(k,A),\ 32[k(A+1)+2]\},$$
  $$C_{\rm sel}(s,A):=4\sqrt{c_0(s,A)},\qquad C_q:=2(s(A+2)+4)/\log2 .$$

### 1.2 Theorem 2 (selection consistency)

Assume A1–A6 with $1\le s_0\le s$, and A7′(a). Fix a constant $C_\beta>C_{\rm sel}(s,A)$.

- **(a) Inclusion of strong predictors, with no lower bound on the other effects.** Let
  $J_n:=\{j\in S_0:\ \varphi\,b_j\ge C_\beta\sqrt{\log(p\sqrt n)/n}\}$, a deterministic set. Then
  $$\Pi(S\supseteq J_n\mid D_n)=1-O_P(r_n),\qquad\text{hence}\qquad\max_{j\in J_n}(1-\mathrm{PIP}_j)=O_P(r_n)$$
  (vacuous if $J_n=\emptyset$).
- **(b) Exact selection.** If also A7′(b) holds with this $C_\beta$ from its index $n_\beta$ on (so $J_n=S_0$ for
  $n\ge n_\beta$), then, along $n\ge n_\beta$,
  $$1-\Pi(S_0\mid D_n)=O_P(r_n),\qquad\max_{1\le j\le p}|\mathrm{PIP}_j-\mathbf 1\{j\in S_0\}|\le1-\Pi(S_0\mid D_n)\ \text{ for every data set},$$
  $$\textbf{[Δ2]}\qquad E^*\{1-\Pi(S_0\mid D_n)\}=O(r_n),\qquad P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\ \ge\ 1-2E^*\{1-\Pi(S_0\mid D_n)\}=1-O(r_n).$$

*Meaning of the $O$ symbols ([LS] note (5), kept).* Let $n_{C_q+1}$ be the A4–A5 threshold at the window $c=C_q+1$. For
every $\varepsilon>0$ there are $K_\varepsilon$, $n'_\varepsilon$, depending only on $\varepsilon$ and
$(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$, with
$P^*\{1-\Pi(S\supseteq J_n\mid D_n)\le K_\varepsilon r_n\}\ge1-\varepsilon$ for $n\ge\max\{n_{C_q+1},n'_\varepsilon\}$, and
$P^*\{1-\Pi(S_0\mid D_n)\le K_\varepsilon r_n\}\ge1-\varepsilon$ for $n\ge\max\{n_{C_q+1},n_\beta,n'_\varepsilon\}$. For Δ2: there
are $C_E$, $n_E$, depending only on $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$, with $E^*\{1-\Pi(S_0\mid D_n)\}\le C_Er_n$ for
every $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$.

*Plain English.* (a) Every true predictor whose standardised effect is above the threshold is included with posterior
probability close to one, however small the other true effects are. (b) If every true effect is above the threshold,
the posterior probability of the exact true model is $1-O(\sqrt{\log n/n})$, in probability and on average; every
inclusion probability is within that distance of 0 or 1; and the highest-probability model and the median-probability
model both equal the true model except on data sets of probability $O(\sqrt{\log n/n})$.

### 1.3 Corollary 1 (fixed effects)

Assume A1–A6 with $1\le s_0\le s$, and A7′(a). If $b_{\min}\ge\underline b$ for a fixed $\underline b>0$, the conclusions of
Theorem 2(b) hold, with $n_\beta\le n^*(\underline b,\varphi,A,s)$, the least $n\ge3$ with
$(C_{\rm sel}+1)\sqrt{(A+\tfrac12)\log n/n}\le\varphi\,\underline b$.

*Plain English.* If every true standardised effect is at least a fixed size, however small, the true model is recovered
exactly. **The constant $C_{\rm sel}$ does not appear in the hypothesis of the corollary; it only moves the index $n^*$
from which the conclusion is claimed.**

### 1.4 Notes that travel with the statement ([LS] notes, kept)

1. $C_{\rm sel}$ is a proof constant and is not sharp (§4). The inequality $C_\beta>C_{\rm sel}$ is strict.
2. $J_n$ is defined by population effects. $s_0=0$ is not claimed.
3. The rate cannot be improved by more than $\sqrt{\log n}$: if $1\le s_0<p$ and $s_0+1\le K$, then
   $1-\Pi(S_0\mid D_n)\ge1/(1+\sqrt{n+1})$ for every data set in the proof domain (Prop. LB,
   `INFRA/registry/claims.tsv:346`). With Δ2 this also bounds the expectation from below.
4. Some lower bound on $C_\beta$ is necessary for this posterior: with two independent standard normal predictors and one
   effect of size $C_\beta\sqrt{\log(2\sqrt n)/n}$, $C_\beta<\sqrt2$, the posterior probability of the true model tends to 0
   in probability ([LS] Cor M1(ii), parenthesis).

### 1.5 Exact changes against [LS] v1.1

| # | Change | Kind | Why | Source |
|---|---|---|---|---|
| Δ1 | "$C_*$ the T03 proof constant" becomes the formula for $C_*(k,A)$ in §1.1 | wording; no content | The statement is not readable on its own if its only constant points into an archived proof | `Wave3/W3-T03ACC/sources/P3/STATEMENT.md:21`; the values $775.55$ and $111.4$ of [LS] note (1) are this formula at $(5,2)$ |
| Δ2 | In (b): add $E^*\{1-\Pi(S_0\mid D_n)\}=O(r_n)$; "$P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\to1$" becomes "$\ge1-2E^*\{\cdot\}=1-O(r_n)$" | strengthening of the conclusion; no assumption changes | It is proved and council-passed ([PF] Step 6; [LS] note (7) called it the "target for DEFINITIVE"). It gives a rate for exact recovery, which "$\to1$" does not, and with note 3 it is two-sided up to $\sqrt{\log n}$ | [PF] Step 6 (l.188–217); $P(\delta_n\ge\tfrac12)\le2E\delta_n$ by Markov and L-POST 2 |
| — | Everything else, including all assumptions, part (a), Cor S1 and note (5) | unchanged | | |

Δ2 is not claimed for part (a). If HQ prefers a zero-change statement (then phase 2 is only a proof-matches check), drop
Δ2: nothing else in this draft depends on it. If Δ2 is kept, phase 2 has one extra item: [PF] Step 6 against the new
sentence, plus the one-line Markov step.

## 2. Assumptions

### 2.1 Tags

| Assumption | Tag | Used by | Proposed route |
|---|---|---|---|
| A1 Gaussian linear model | uses L-01 | (a), (b), Cor 1 | Fundamental |
| A2 Sparsity (with $1\le s_0$ in the statement) | uses L-02 | (a), (b), Cor 1 | Literature |
| A3 Dimension | uses L-03 | (a), (b), Cor 1 | Fundamental |
| A4 Sub-Gaussian predictors | uses L-04 | (a), (b), Cor 1 | Literature |
| A5 No near-exact collinearity | uses L-05 | (a), (b), Cor 1 | Literature |
| A6 Bounded signal-to-noise ratio | uses L-06 | (a), (b), Cor 1 | Literature (and Fundamental) |
| A7′(a) Small-set floor | uses L-07, part (a) | (a), (b), Cor 1 | Literature |
| A7′(b) Beta-min | uses L-07, part (b) | (b) only. In (a) it is not assumed; its threshold only defines $J_n$. In Cor 1 it is implied by $b_{\min}\ge\underline b$ from $n^*$ on | Literature (form and rate) |

No NEW assumption. No CHANGES to any row. The hypothesis of Cor 1, "$b_{\min}\ge\underline b$ for a fixed $\underline b>0$",
is A7′(b) in a stronger, simpler form (it implies L-07(b) with $C_\beta=C_{\rm sel}+1$ for $n\ge n^*$); I do not propose a
separate row for it. The restriction $1\le s_0$ and the quantifier $C_\beta>C_{\rm sel}(s,A)$ are parts of the statement,
not assumptions on the data-generating law (L-07 says so for $C_\beta$).

### 2.2 Text (copied from `Theory_work/LEDGER.md`, rows L-01 … L-07)

- **L-01.** **A1 (Gaussian linear model).** The pairs $(x_i,y_i)$ are i.i.d. copies of $(x,y)$, and $y=\alpha^*+x^\top\beta^*+\varepsilon$ with $\varepsilon\sim N(0,\sigma_*^2)$ independent of $x$ and $\sigma_*^2>0$. The quantities $\alpha^*,\beta^*,\sigma_*$ and $P_x$ may depend on $n$.
- **L-02.** **A2 (Sparsity).** $s_0\le s$ for a fixed integer $s\ge0$. $s_0$ may vary with $n$ inside $\{0,\dots,s\}$; constants are maxima over this range.
- **L-03.** **A3 (Dimension).** $2\le p\le n^A$ for a fixed $A\ge1$.
- **L-04.** **A4 (Sub-Gaussian predictors).** Every predictor has positive finite variance. There is a fixed $L\ge1$ such that, for every fixed $c>0$, there is $n_c$ with $E\exp(t\,w^\top\zeta)\le\exp\{L^2t^2\operatorname{Var}(w^\top\zeta)/2\}$ for all $n\ge n_c$, every $t\in\mathbb R$ and every $w\in\mathbb R^p$ supported on a set of at most $c\log n$ predictors.
- **L-05.** **A5 (No near-exact collinearity).** There is a fixed $c_\psi>0$ such that, for every fixed $c>0$, there is $n_c$ with $n\,\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge c_\psi$ for all $n\ge n_c$ and every nonempty set $T$ of at most $c\log n$ predictors.
- **L-06.** **A6 (Bounded signal-to-noise ratio).** There is a fixed $\bar\kappa>0$ with $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\,\sigma_*^2$.
- **L-07.** **A7′ (Identifiability and signal), replaces A7.** Put $j_0:=\lceil(2A+1)s_0\rceil+1$. **(a) Small-set floor (anchored at the true model).** $\lambda_{\min}\{\operatorname{Corr}(x_{S_0\cup J})\}\ge\varphi^2$ for every set $J$ of at most $j_0$ predictors outside $S_0$, for a fixed $\varphi\in(0,1]$ (used with $s_0\ge1$, so $S_0\cup J\neq\emptyset$). Sets are subsets of $\{1,\dots,p\}$, so their size is automatically at most $\min\{p,s_0+j_0\}$. **(b) Beta-min.** $\varphi\,b_{\min}\ge C_\beta\sqrt{\log(p\sqrt n)/n}$ for a fixed constant $C_\beta$. The assumption only names $C_\beta$; the quantifier "$C_\beta>C_{\rm sel}(s,A)$" sits in the theorem (Fable memo 1.5). With $\varphi$ inside, $C_{\rm sel}$ depends only on $(s,A)$. The condition may hold only from some index on; $n_\beta$ is the least integer such that (b) holds at every $n\ge n_\beta$ ($n_\beta=1$ if it holds at every $n$; §0, Thm S note 5).

### 2.3 Credibility, assumption by assumption

"Earlier check" below means a check recorded in the repo before this protocol (`Dept/writing_answers/PRECEDENTS_2026-11-17.md`
= P17, `Dept/song_assumptions/PRECEDENTS_NEW.md` = PN, `Dept/cite_audit/`). It does not count as the protocol's
verification. Full references are in §6.

**L-01 (A1). Route: Fundamental.** Normal noise is one of the protocol's two examples of a fundamental assumption. The
method's likelihood is the Gaussian linear model, so A1 says that the model the posterior is built on is correct. The
random design with i.i.d. pairs is the sampling model of the reference theorem. Supporting literature (optional for the
verifier): Song and Liang (2015), model (1), p. 947; Jiang (2007), i.i.d. pairs and Hellinger distance on joint
densities. Where the proof needs exact normality, not just a model: §3, rows 3, 9, 10.

**L-02 (A2), with $s_0\ge1$. Route: Literature.** (i) Song and Liang (2015), strict sparsity (4), p. 950: the number of
nonzero coefficients has a finite limit. (ii) Narisetty and He (2014), Condition 4.3: "the size of the true model $|t|$
is fixed". (iii) Johnson and Rossell (2012), §2, p. 651: "The dimension of the true model is regarded as fixed". Match:
same form and same strength (a fixed bound; ours lets $s_0$ move inside $\{1,\dots,s\}$). $s_0\ge1$ is a restriction of
the claim, not a condition to be believed: the null model is outside the theorem (open point O-3).

**L-03 (A3). Route: Fundamental.** $p\le n^A$ is the protocol's other example. Supporting literature (optional):
Shin, Bhattacharya and Johnson (2018), remark after their assumptions that the results hold when $p$ grows polynomially
(P17 B2); Song and Liang's own selection corollary (supplement, Cor S1, p. 16) has $P_n<n^{\kappa\log n}$.

**L-04 (A4). Route: Literature.** (i) Rudelson and Zhou (2013), Definition 1.5 and Theorem 1.6: rows $\Psi\Sigma^{1/2}$
with $\Psi$ isotropic and $\psi_2$ with constant $\alpha$ in every direction. (ii) Narisetty and He (2014), Lemma 6.1:
rows independent isotropic sub-Gaussian vectors, used to pass to sample eigenvalues. (iii) Song and Liang (2015),
Condition 1, p. 953: an exponential-moment condition on sparse directions, on an absolute scale. Match in form: the same
kind of condition (sub-Gaussian linear forms of the predictors, at the scale of their own standard deviation). Match in
strength: **ours is implied by (i)** for centred rows, with $L=\max\{1,C\alpha\}$ for an absolute constant $C$ (a centred
variable $Z$ with $\|Z\|_{\psi_2}\le\alpha\operatorname{sd}(Z)$ has $Ee^{tZ}\le\exp\{C^2\alpha^2t^2\operatorname{Var}(Z)/2\}$;
Vershynin 2018, Prop. 2.5.2). Ours asks it only along directions with $O(\log n)$ nonzero entries. Gaussian predictors
with any covariance satisfy A4 with $L=1$. Known limit, to be stated in the paper and not hidden: a binary predictor
with $P(x_j=1)\to0$ is not sub-Gaussian at its own scale with a fixed $L$ (`FOLLOW_UPS.md` §5).

**L-05 (A5). Route: Literature.** Same type: a floor on the smallest eigenvalue over moderate sets that may tend to
zero. (i) Bickel, Ritov and Tsybakov (2009), Assumption 2 and the paragraph after it: equivalent to
$\phi_{\min}(s\log n)>c/\log n$ when $\phi_{\max}$ is bounded. (ii) Shin, Bhattacharya and Johnson (2018), Assumption 4:
the smallest nonzero eigenvalue over $|k|\le q_n$ is $\succ\tau_{n,p}/n$, and "is allowed to decrease". (iii) Narisetty
and He (2014), Condition 4.5. (iv) Meinshausen and Yu (2009), §2.2.2: "Sparse eigenvalues can even converge slowly to
zero". (v) Song and Liang (2015), supplement, (22)–(23) and (26), with Cor S1 taking a vanishing $l_n$. Match in strength:
**A5 is implied by any fixed population floor**, for example the Riesz condition (4.5) of Zhang and Huang (2008,
Prop. 2), from $n\ge c_\psi/\rho$ on, where $\rho$ is the floor on the correlation scale; and its rate $c_\psi/n$ is below
(i) $c/\log n$ and (ii) $\succ\log p/n$. It is not weaker than every item in every respect: (ii) and (iii) use the smallest
*nonzero* eigenvalue of the *sample* Gram matrix, so they allow exact duplicates, which A5 excludes, and the floor of
(iii) can be below $c_\psi/n$ for large $p$ (P17 B6, "no blanket ordering"). In Theorem 2, A5 is used and is not shown to
be necessary; [LS] already says so.

**L-06 (A6). Route: Literature; also Fundamental.** (i) Fan and Lv (2008), Condition 3: $\operatorname{var}(Y)=O(1)$, with
noise $N(0,\sigma^2)$ (their Condition 2). With $\sigma$ fixed this is $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\sigma^2$,
the same form and strength. (ii) Song and Liang (2015), (3), p. 950, $\lim\sum_j|\beta^*_j|<\infty$, with $|x_j|\le1$
(Theorem 1, p. 952) and fixed $\sigma^*$: this implies A6. (iii) Yang, Wainwright and Jordan (2016), Assumption A (7a),
with the sentence that "some form of upper bound on the norm … is required in order to prove Bayesian model selection
consistency": same type; their bound grows with the hyperparameter $g$. Fundamental reading: A6 is "the population $R^2$
is at most $\bar\kappa/(1+\bar\kappa)<1$". It is scale-free and puts no lower bound on any effect.

**L-07(a) (A7′(a)). Route: Literature.** A fixed floor on the smallest eigenvalue of every set of a fixed multiple of
$s_0$ predictors is the standard identifiability condition. (i) Zhang and Huang (2008), sparse Riesz condition (2.13),
with Remark 5 ($10q+1\le q^*$). (ii) Castillo, Schmidt-Hieber and van der Vaart (2015), Definition 2.3 and the sentence
after it: sparse singular values "for $s$ equal to (a multiple of) the dimension of the true parameter vector are
bounded away from zero". (iii) Yang, Wainwright and Jordan (2016), Assumption B, RE($s$), used with $s=Ks^*$ in Theorem 1.
(iv) Wainwright (2009, Lasso), condition (17), $\Lambda_{\min}(\Sigma_{SS})\ge C_{\min}$: a **population** floor on the
support, which is A7′(a) at $J=\emptyset$. Match in form: same object (smallest sparse eigenvalue, fixed floor, sets of
size a fixed multiple of the sparsity); ours is on the population correlation matrix, (i)–(iii) are on the sample Gram
matrix of a fixed design. The proof consumes the sample form (F$_\lambda$) only (§3, row 6), which is the lower half of
(i) and is (iii) restricted to sets containing $S_0$. Match in strength: **ours is implied by the all-subsets form** on
sets of at most $(2A+2)s+2$ predictors ([LS], "sufficient form"), and is strictly weaker (it is anchored at $S_0$). It
places no upper bound on eigenvalues, unlike (i). Why some fixed floor is needed and A5 is not enough: two predictors
with correlation $1-c/n$ satisfy A5, but at the threshold scale the Kullback–Leibler divergence over $n$ observations
between "the effect is on $x_1$" and "the effect is on $x_2$" is $c\,b_{\min}^2\to0$ ([LS], after A7′; I re-derived it:
per observation it is $b^2(2-2\rho)/2=c\,b^2/n$ in noise units).

**L-07(b) (A7′(b)). Route: Literature, for the form and the rate.** See §4. In one line: a lower bound on every nonzero
standardised effect of order $\sqrt{\log(p\vee\sqrt n)/n}$, divided by a design eigenvalue factor, is the beta-min
condition of Yang, Wainwright and Jordan (2016, Theorem 1, (8)), Narisetty and He (2014, Condition 4.4 and Remark 5),
Castillo et al. (2015, Theorem 5 and Corollary 1) and Rossell (2022, (9)). The rate is necessary for Gaussian designs
(Wainwright 2009, information-theoretic paper, Theorem 2). The constant does not match the literature and is not sharp;
that is recorded in §4.3–4.4 and is not part of the credibility claim.

**Empirical route.** Not used. I name no property and no threshold, because no assumption above rests on simulation.
Two facts from existing documents, with no new run, show that the design assumptions are not empty on the study designs:
the six covariance scenarios of `Docs/Methodology/MASTER_Methodology_and_Plan/MASTER_Methodology_and_Plan.md` §II.4 have
smallest eigenvalue at least $0.10$ (so A5 and A7′(a) hold with $\varphi^2=0.10$, by interlacing), Gaussian rows (A4 with
$L=1$) and nominal SNR at most $24.64$ (§II.5; A6). A7′(b) is different: §4.4.

## 3. Sketch, and where each assumption is used

**Route** ([PF], "Route"): reduce to unit noise; build a design event $\mathcal A_n$ of probability
$\ge1-5n^Ae^{-c_2n/L^4}$ on which the standardised design satisfies the hypotheses (E), (F$_\lambda$), (F$_w$) and, for (b),
BM($c$) of the fixed-design theorem T03♯; condition on the design (the noise is independent of it); apply T03♯ uniformly
over the class of such designs (L-RAND(U)); integrate. Then the PIP, HPM and MPM claims are deterministic consequences.

| # | Step | File, place | What it does | Assumptions used |
|---|---|---|---|---|
| 1 | Reduction to $\alpha^*=0$, $\sigma_*=1$ | [PF] Step 0, l.85–97; `Dept/wave2/shared/L-SCORE.md` (1)(e), l.25–27 | The model marginal depends on the data only through the standardised $(X,y)$; all assumptions are invariant | **A1** (deterministic $\alpha^*,\sigma_*$); **A2** with $s_0\ge1$ |
| 2 | Window | `L-FLOOR.md` Step 0, l.88–94 | Sets of at most $q_n=\min\{p,\lceil C_q\log n\rceil\}$ predictors are sparse sets with $c=C_q+1$ | **A4**, **A5** (the "every fixed $c$" form, at one $c$) |
| 3 | $P(\mathcal A_n^c)\le5n^Ae^{-c_2n/L^4}$ | `L-FLOOR.md` Step 1, l.96–99; B1(a), B2-core of `Wave3/W3-DIST/work/E_bridges/` | Sample variances within a factor 2; lower isometry on $q_n$-sparse directions | **A4** (constant $L$); **A1** (i.i.d. rows); **A3** ($p\le n^A$) |
| 4 | Support and size: $p_{\rm ret}=p\ge2$, $\operatorname{supp}\theta^*=S_0$, $s_0\le K$ | `L-FLOOR.md` Step 2, l.101–102 | | **A3** ($p\ge2$); **A2** ($n\ge2s$) |
| 5 | Energy (E): $\|\mu\|^2\le nM_E$, $M_E=2s^2\bar\kappa/\varphi^2$ | `L-FLOOR.md` Step 2 (ii), l.103–110; `Dept/a6_snr/BRIDGE.md` Lemma BS, l.140–150 | $b_j\le\sqrt{\bar\kappa}/\varphi$ for every $j$, then the triangle inequality | **A6**; **A7′(a)** at $J=\emptyset$; **A2** |
| 6 | Strong window (F$_\lambda$): $\lambda_{\min}(G_{S_0\cup J}/(n-1))\ge\varphi^2/4$, $|J|\le j_0$ | `L-FLOOR.md` Step 3, l.114–127 | Population floor to sample floor on the event | **A7′(a)**; **A2**, **A3** (the set fits in the window) |
| 7 | Weak window (F$_w$): $\lambda_{\min}(G_{S_0\cup J})\ge c_\psi/8$, $|J|\le m^\sharp_n$ | `L-FLOOR.md` Step 4, l.129–139; [T03R] E2(ii) | $s_0+m^\sharp_n\le\lceil C_q\log n\rceil$, then B2(a) | **A5**; **A3** ($\log\binom p{s_0}\le s_0A\log n$); **A2** |
| 8 | Fixed beta-min constant: $J_n\subseteq J^{\rm samp}_n(c)$, $c=C_\beta^2/16>c_0(s,A)$; BM($c$) under A7′(b) | `L-FLOOR.md` Step 5, l.141–147 | Losses $2$ (sample sd), $4$ ($\varphi_0=\varphi/2$), $2$ ($\log(p\sqrt n)\ge\frac12\log n$) | **A7′(b)** for (b); for (a) only its threshold, coordinate by coordinate; **A3** ($p\ge2$) |
| 9 | The posterior on $\mathcal A_n$ is a fixed-design posterior with independent $N_n(0,I_n)$ noise | [PF] Step 2, l.117–131; `L-FLOOR.md` Step 6 | $\mathcal A_n$, $X$, $\theta^*$ are functions of the raw design only | **A1** (noise independent of $x$; normal) |
| 10 | Fixed-design core T03♯ (cited, PROVED-CHECKED, `claims.tsv:344`, `:477-481`) | `Dept/wave2/shared/L-T03sharp.md`; [T03R] §2, §5, §6 | see the next table | (E), (F$_\lambda$), (F$_w$), BM($c$), G, $p\le n^A$, fixed $s_0\ge1$ |
| 11 | Uniform transfer and integration | `Dept/wave2/shared/L-RAND.md` (U), Steps 1–3; [PF] Step 3, l.133–146 | Constants depend only on $(\eta,s_0,A,M_E,\varphi_0,g_0,c)$; maximum over $s_0\le s$ | **A2** (finitely many $s_0$); **A1** (independence, Fubini) |
| 12 | Assembly of (a) and (b) | [PF] Step 4, l.148–178; `Dept/wave2/shared/L-POST.md` 1, 2, 4 | Failure probability $\le P(\mathcal A_n^c)+\varepsilon/2$; PIP bound; HPM = MPM = $S_0$ when $\Pi(S_0\mid D_n)>\frac12$ | none new |
| 13 | Cor 1 | [PF] Step 5, l.180–186 | $\log(p\sqrt n)\le(A+\frac12)\log n$ | **A3** |
| 14 | Δ2: expectation bound | [PF] Step 6, l.188–217; `Wave3/W3-POST2/lemmas/C_expectation.md` case (i) (`claims.tsv:362`) | $E\delta_n\le C^\circ r_n+P(\mathcal A_n^c)$ | the same as (b) |

**Inside the fixed-design core (row 10): what each hypothesis does, and which paper assumption supplies it.**

| Core hypothesis | Supplied by | Used in [T03R] for |
|---|---|---|
| G (normal noise, independent of the design) | A1 | exact $\chi^2$ laws of the projected noise ((C2), Lemma B); the identity $E[m_b/f_0]=1$ with data-free $b$, which bounds the posterior size (T02(i♯), l.79–100); the union bounds of the good event |
| $2\le p\le n^A$; $s_0\ge1$ fixed | A3; A2 | $m^\sharp_n=O(\log n)$ (E2); the count $n^{As_0}$ of deletion patterns against $n^{-(j_0+1)/2}$ in (C8), which fixes $j_0=\lceil(2A+1)s_0\rceil+1$; the constant $C_*$ (union bound over at most $(j_0+1)p^{j_0}2^{s_0}$ rivals); the $2^{s_0}$ preimages |
| (E) $\|\mu\|^2\le nM$ | A6 with A7′(a), A2 | the response scale stays in a fixed range ($P(\mathcal B_n^c)\le(8+24M)/(n-1)$); the lower bound on the true model's marginal likelihood (Lemma den′, constant $C_\Lambda$) |
| (F$_\lambda$) fixed floor, $\|J\|\le j_0$ | A7′(a) with A4 | the signal bound $\Delta_S\ge(n-1)\varphi_0^2\min_j\theta^{*2}_j$ for a rival that misses a true predictor and adds at most $j_0$ nulls ((C7), (C10)); the ridge correction and the rank of deletions ((B2), (C3), (C6)(b)) |
| (F$_w$) floor $g_0$, $\|J\|\le m^\sharp_n$ | A5 with A4 | supersets: exact $\chi^2_{\|J\|}$ law and the Occam factor $(n+1)^{-\|J\|/2}(1+1/g_0)^{\|J\|/2}$ ((B1), (C4), (C5), T02(ii♯)); rivals with more than $j_0$ nulls are absorbed by the superset tail ((C8)) |
| BM($c$), $c>c_0$ | A7′(b) with A7′(a), A4 | $\Delta_S\ge c_0\log n$: the lost signal beats the noise ($4C_*$) and the prior and multiplicity cost ($32[s_0(A+1)+2]$) ((C10)) |

So every assumption is used, and A7′(b) is used only for (b) (and, coordinate by coordinate, to define $J_n$ in (a)).
A4 enters only through the probability of the design event (row 3); on the event the argument is deterministic in the
design. A5 and A7′(a) are used on two different windows and are not merged ([LS], "Two floors").

## 4. Beta-min, A7′(b)

### 4.1 Form
$\varphi\,b_{\min}\ge C_\beta\sqrt{\log(p\sqrt n)/n}$, i.e. in raw units
$$\min_{j\in S_0}|\beta^*_j|\operatorname{sd}(x_j)\ \ge\ \frac{C_\beta}{\varphi}\ \sigma_*\sqrt{\frac{\log p+\tfrac12\log n}{n}} .$$
A per-coefficient lower bound, in units of the noise standard deviation, divided by the eigenvalue factor of A7′(a).

### 4.2 Rate: standard (items for the verifier in §6)
- **Sufficient conditions of the same form.** Yang, Wainwright and Jordan (2016), Theorem 1, display (8):
  $C_\beta^2\ge c_0(L+\tilde L+\alpha+\kappa)\sigma_0^2\log p/n$, which they name "the $\beta_{\min}$-condition". Narisetty and He
  (2014), Condition 4.4: $\Delta_n(K)>5\sigma^2|t|(1+\delta)\log(\sqrt n\vee p_n)$, and Remark 5: it holds if
  $\|\beta_t\|_2^2/\sigma^2\ge c'\log(n\vee p_n)/n$ under an eigenvalue floor. Castillo, Schmidt-Hieber and van der Vaart
  (2015), Theorem 5 and Corollary 1: threshold $M\sqrt{\log p}/\|X\|$ under compatibility conditions. Rossell (2022),
  condition (9): $\min_j|\theta^*_j|^2/\phi^*\gtrsim[\log(\tau n)+(1+c)\log p]/n$. Ours is
  $b_{\min}^2\varphi^2\ge C_\beta^2[\log p+\frac12\log n]/n$.
- **The $\log p$ part is necessary** for exact support recovery by any method, for standard Gaussian designs and a
  uniformly random support: Wainwright (2009, information-theoretic limits), Theorem 2, $nM^2(\beta^*)<C'\log(p/s)$ is
  impossible. Caveat to keep when citing: Gaussian i.i.d. design, average over the support, unspecified constant.
- **The $\frac12\log n$ part is the price of the unit-information prior**, and some multiple of it is necessary for this
  posterior: §1.4 note 4 (the $\sqrt2$ example). The same term appears as $\log(\sqrt n\vee p_n)$ in Narisetty and He and
  as $\log(\tau n)$ in Rossell. When $p\ge n^a$ for a fixed $a>0$ the two parts have the same order and the threshold is
  $\asymp\sqrt{\log p/n}$.

### 4.3 The constant
$C_\beta>C_{\rm sel}(s,A)=4\sqrt{c_0(s,A)}$, with $c_0$ as in §1.1. The factor $4=\sqrt{16}$ is the product of the three
losses in §3 row 8. $c_0$ comes from the two requirements in the last row of the second table of §3. $C_{\rm sel}$ is
nondecreasing in $s$ and increasing in $A$. Values (computed from the formula; local check of seconds):

| $C_{\rm sel}(s,A)$ | $A=1$ | $A=1.5$ | $A=2$ | $A=3$ |
|---|---|---|---|---|
| $s=1$ | 45.3 | 48.0 | 56.5 | 74.4 |
| $s=5$ | 78.4 | 91.8 | 111.4 | 152.4 |
| $s=10$ | 106.1 | 126.2 | 154.1 | 212.4 |
| $s=14$ | 123.9 | 147.9 | 181.0 | 250.2 |

The brief's "$C_{\rm sel}\ge106$" is the row $s=10$ ($C_{\rm sel}(10,A)\ge C_{\rm sel}(10,1)=4\sqrt{704}\approx106.13$; $s_0=10$ is
the S1 suite). Over the whole range of the theorem the smallest value is $C_{\rm sel}(1,1)=4\sqrt{128}\approx45.25$.

### 4.4 Scope, recorded plainly
- **Not sharp.** The necessary side for this posterior is $\sqrt2$ (§1.4 note 4). The proved sufficient constant is at
  least $32$ times that. Every step of the argument that produces it is conservative ([LS] note (1)).
- **What the constant changes.** Theorem 2 is asymptotic by design. In Corollary 1 the hypothesis is "$b_{\min}\ge\underline b$,
  fixed"; the constant only sets the index $n^*$ from which the conclusion is claimed. For $\underline b=1$, $\varphi=1$:
  $n^*\approx3.2\times10^4$ at $(s,A)=(1,1)$ and $n^*\approx4.0\times10^5$ at $(5,2)$.
- **The S1 simulation signals lie below the proved threshold.** S1 suite (`Dept/song_assumptions/SIMULATION_DATA_ANALYSIS.md`,
  E0, E4): $n\in\{500,1000\}$, $p\in\{500,5000\}$, $s_0=10$, largest standardised effect about $1.17$. The right side
  of A7′(b), with $C_\beta=C_{\rm sel}(10,\max\{1,\log p/\log n\})$ and before dividing by $\varphi\le1$, is

  | $(n,p)$ | (500, 500) | (500, 5000) | (1000, 500) | (1000, 5000) |
  |---|---|---|---|---|
  | required $\varphi\,b_{\min}$ | 14.5 | 18.3 | 10.4 | 12.3 |

  So the hypothesis of Theorem 2(b) fails in every S1 cell by a factor of about 9 to 16 or more. In the same suite
  exact recovery is 92–98 out of 100 at SNR 2 and 3 (same file, E0). The simulations are therefore evidence about the
  method at signals the theorem does not cover; they are not instances of the theorem, and the paper must not present
  them as such.
- **$p=10^6$.** Required $\varphi\,b_{\min}$ at $s=5$ ($s=10$): $n=10^3$: 14.6 (20.3); $n=10^4$: 3.9 (5.4); $n=10^5$: 1.14 (1.55);
  $n=10^6$: 0.36 (0.48). The brief states that the 1M signals are below the threshold. I did not find the 1M design
  file in this worktree, so I give the requirement and not the comparison (open point O-5).
- **Wording for the paper** ([LS] §5 item 3, kept): "for every fixed $C_\beta$ larger than a constant $C_{\rm sel}(s,A)$, given
  explicitly in the supplement and not sharp". Add one sentence: the simulation signals are below this threshold.
- **Out of scope here:** sharpening the constant (a route to about $5.16(1+\eta)$ is an optional item, `FOLLOW_UPS.md` §4).

## 5. Open points

- **O-1 (decision).** Adopt Δ2 or not. I recommend adopting it: it is proved, it costs no assumption, and it turns
  "$\to1$" into a rate. Cost: a statement change, so phase 2 checks [PF] Step 6 against the new sentence.
- **O-2 (ledger).** The object of the theorem, the posterior of the method as coded (§1.1, third bullet), is a
  definition, not an assumption, and I give it no row. If the judge wants a row, as Theorem 4 has for its design
  choices, a candidate text is the third bullet of §1.1, route Fundamental (by construction), with the formulas of
  `L-SCORE.md`.
- **O-3 (scope).** $s_0=0$ is not claimed, so "consistency around the true model" excludes the null model. The fixed-design
  core assumes $s_0\ge1$. [LS] §3 lists the null model as an optional supplement item. Not proposed in this cycle.
- **O-4 (for the council's credibility ruling).** Two places where the literature match is "same type, not same
  strength": A5 (no blanket ordering against Narisetty–He and Shin et al., §2.3) and the constant of A7′(b) (§4.3). I
  claim the match only for the form and the rate.
- **O-5 (data).** The exact $(n,s_0,\text{signals})$ of the 1M simulations, to complete the last comparison of §4.4.
- **O-6 (wording, for Writing; no ledger text involved).** The plain-English text under A7′ in [LS] says that below
  $\sqrt{\log p/n}$ "no method can recover the support". The cited result is for Gaussian designs and a random support;
  the sentence should say so.
- **O-7 (not claimed).** A per-$n$ form uniform over laws ([PF], Remark 1 dropped), and any expectation bound for part (a).
- **O-8 (consumers).** No ledger row changes, so Theorem 3 (Cor M1(ii)) and Theorem 5 need no REVISIT. Δ2 only adds a
  conclusion they may use.

## 6. Literature items for the verifier, and unreachable sources

For each item the verifier records the quote, the page, the number, and whether it matches in form and strength. Page
numbers are those of the version named; DOIs are from memory and must be confirmed. "Earlier check" = P17 or PN, not the
protocol's verification.

| # | Supports | Reference and DOI | Place (version) | What to confirm | Earlier check |
|---|---|---|---|---|---|
| 1 | L-01, L-02, L-04, L-06 | Song, Q. and Liang, F. (2015). A split-and-merge Bayesian variable selection approach for ultrahigh dimensional regression. *JRSS-B* 77(5), 947–972. doi:10.1111/rssb.12095 | model (1), p. 947; (3), (4), p. 950; Theorem 1 ($\|x_j\|\le1$), p. 952; Condition 1, p. 953 | the four texts | PN §F; cite_audit |
| 2 | L-05, L-07(a) type; L-03 | same, online supplement | Theorem S with (22)–(23), p. 13; (26), p. 15; Cor S1, p. 16 | eigenvalue conditions; vanishing $l_n$; $P_n<n^{\kappa\log n}$; no beta-min is stated | PN §F, errata E2–E3 |
| 3 | L-02, L-04, L-05, L-07(b) | Narisetty, N. N. and He, X. (2014). Bayesian variable selection with shrinking and diffusing priors. *Ann. Statist.* 42(2), 789–817. doi:10.1214/14-AOS1207 | Conditions 4.3, 4.4, 4.5, p. 11; Remark 5 and Lemma 6.1, p. 16; p. 17 (arXiv:1405.6545v1, article pages) | "$\|t\|$ is fixed"; $\log(\sqrt n\vee p_n)$ in 4.4 (page image); 4.5 prints $\succeq$ and also bounds the largest eigenvalue | PN A2; P17 B6, B7b |
| 4 | L-06, L-07(a), L-07(b) | Yang, Y., Wainwright, M. J. and Jordan, M. I. (2016). On the computational complexity of high-dimensional Bayesian variable selection. *Ann. Statist.* 44(6), 2497–2532. doi:10.1214/15-AOS1417 | Assumption A (7a), p. 7; Assumption B, RE($s$), p. 8; Theorem 1 with (8), p. 9 (arXiv:1505.07925v1) | the three texts; "$s=Ks^*$"; the name "$\beta_{\min}$-condition"; journal numbering may differ | PN E17; P17 B4a, B4b, B5 |
| 5 | L-07(a), L-07(b) | Castillo, I., Schmidt-Hieber, J. and van der Vaart, A. (2015). Bayesian linear regression with sparse priors. *Ann. Statist.* 43(5), 1986–2018. doi:10.1214/15-AOS1334 | Definition 2.3 and next sentence, p. 7; Theorem 5 and Corollary 1, pp. 13–14 (arXiv:1403.0735v3) | the sentence on multiples of the true dimension; the thresholds of Theorem 5 and their extra conditions | PN C9; P17 B4a, B5 |
| 6 | L-07(b) | Rossell, D. (2022). Concentration of posterior model probabilities and normalized $L_0$ criteria. *Bayesian Anal.* 17(2), 565–591. doi:10.1214/21-BA1262 | condition (9) and the comparison paragraph, pp. 11–12 (arXiv:1806.04071v7) | $[\log(\tau n)+(1+c)\log p]/n$; the sentence citing Wainwright for necessity; journal labels not yet seen | PN A-extra, D13 |
| 7 | L-07(b), necessity of the rate | Wainwright, M. J. (2009). Information-theoretic limits on sparsity recovery in the high-dimensional and noisy setting. *IEEE Trans. Inf. Theory* 55(12), 5728–5741. doi:10.1109/TIT.2009.2032816 | Theorem 2, p. 4 (arXiv:math/0702301v2) | $n<[C'/(sM^2)]\,s\log(p/s)$; Gaussian ensemble; random support | PN B5 |
| 8 | L-07(a), population form | Wainwright, M. J. (2009). Sharp thresholds for high-dimensional and noisy sparsity recovery using $\ell_1$-constrained quadratic programming (Lasso). *IEEE Trans. Inf. Theory* 55(5), 2183–2202. doi:10.1109/TIT.2009.2016018 | condition (17), p. 8 (arXiv:math/0605740v1) | $\Lambda_{\min}(\Sigma_{SS})\ge C_{\min}$ | P17 B7a |
| 9 | L-07(a); L-05 (a fortiori) | Zhang, C.-H. and Huang, J. (2008). The sparsity and bias of the Lasso selection in high-dimensional linear regression. *Ann. Statist.* 36(4), 1567–1594. doi:10.1214/07-AOS520 | SRC (2.13), p. 6; Remark 5, p. 13; Proposition 2(i) with (4.5), p. 14 (arXiv:0808.0967v1) | the SRC; $10q+1\le q^*$; (4.5) is a two-sided population eigenvalue condition | P17 B5, B7a |
| 10 | L-04 | Rudelson, M. and Zhou, S. (2013). Reconstruction from anisotropic random measurements. *IEEE Trans. Inf. Theory* 59(6), 3434–3447. doi:10.1109/TIT.2013.2243201 | Definition 1.5, Theorem 1.6, pp. 5–6 (arXiv:1106.1151v1) | $\psi_2$ with constant $\alpha$ in every direction, isotropy; rows $\Psi A$ | P17 B7b |
| 11 | L-04 (the implication to the moment-generating form) | Vershynin, R. (2018). *High-Dimensional Probability*. Cambridge Univ. Press. doi:10.1017/9781108231596 | Proposition 2.5.2 | equivalence of the $\psi_2$ norm bound and the moment-generating bound for centred variables | none (number from memory) |
| 12 | L-05, L-03 | Shin, M., Bhattacharya, A. and Johnson, V. E. (2018). Scalable Bayesian variable selection using nonlocal prior densities in ultrahigh-dimensional settings. *Statist. Sinica* 28(2), 1053–1078. doi:10.5705/ss.202016.0167 | Assumption 4 and the text after it, p. 14 (arXiv:1507.07106v4) | $\nu_{k*}\succ\tau_{n,p}/n$; "allowed to decrease"; the remark on polynomial $p$ | P17 B2, B6; PN A3 |
| 13 | L-05 | Bickel, P. J., Ritov, Y. and Tsybakov, A. B. (2009). Simultaneous analysis of Lasso and Dantzig selector. *Ann. Statist.* 37(4), 1705–1732. doi:10.1214/08-AOS620 | Assumption 2 and next paragraph, pp. 8–9 (arXiv:0801.1095v3) | $\phi_{\min}(s\log n)>c/\log n$ | P17 B6 |
| 14 | L-05; L-07(b) | Meinshausen, N. and Yu, B. (2009). Lasso-type recovery of sparse representations for high-dimensional data. *Ann. Statist.* 37(1), 246–270. doi:10.1214/07-AOS582 | §2.2.2, p. 9; Corollary 2, p. 12 (arXiv:0806.0145v2) | "converge slowly to zero"; $\min\|\beta_k\|\gg\sigma t_n\sqrt{\log p_n/n}$ | P17 B4a, B6 |
| 15 | L-06 | Fan, J. and Lv, J. (2008). Sure independence screening for ultrahigh dimensional feature space. *JRSS-B* 70(5), 849–911. doi:10.1111/j.1467-9868.2008.00674.x | Conditions 2 and 3, p. 25 (arXiv:math/0612857v2) | $\operatorname{var}(Y)=O(1)$; $\varepsilon\sim N(0,\sigma^2)$ with $\sigma$ not depending on $n$ | PN E15 |
| 16 | L-02 | Johnson, V. E. and Rossell, D. (2012). Bayesian model selection in high-dimensional settings. *JASA* 107(498), 649–660. doi:10.1080/01621459.2012.682536 | §2 and Theorem 1, p. 651 | "The dimension of the true model is regarded as fixed" | PN E16 |
| 17 | L-01 (optional) | Jiang, W. (2007). Bayesian variable selection for high dimensional generalized linear models: convergence rates of the fitted densities. *Ann. Statist.* 35(4), 1487–1511. doi:10.1214/009053607000000019 | set-up, pp. 2–3, 6 (arXiv:0710.3458v1) | i.i.d. pairs, Hellinger distance on joint densities | PN C7 |

**Unreachable sources.** None of the items above is known to be unreachable: every one has an open arXiv version or a
copy listed in `Dept/cite_audit/PAPERS_MANIFEST.tsv` (the PDFs are outside the repo, as required). I could not open any
PDF from this worktree, so every quote above is taken from the earlier repo notes and is not re-read by me. Three
journal versions have never been read by the department, and their numbering may differ from the arXiv versions cited:
item 4 (Yang, Wainwright and Jordan, *Ann. Statist.* 44(6), doi:10.1214/15-AOS1417), item 6 (Rossell, *Bayesian Anal.*
17(2), doi:10.1214/21-BA1262) and item 12 (Shin, Bhattacharya and Johnson, *Statist. Sinica* 28(2),
doi:10.5705/ss.202016.0167). If the verifier cannot reach them, the owner may fetch them with these references. Item 11
is a book; if it is not available, the implication it supports is a two-line standard fact and can be proved in the
supplement instead of cited.
