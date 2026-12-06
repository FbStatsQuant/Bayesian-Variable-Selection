# LOCKED STATEMENTS: final assumptions A1–A10 and final theorem list (Wave 1 Lead-A, v1.0.1 LOCKED, 2026-11-28; **v1.1, 2026-12-01**; **v1.2, 2026-12-06**; **v1.3, 2026-12-07**)

**Status: LOCK v1.3 (2026-12-07): Thm M and Cor M1 aligned with the signed Theorem 3 + Corollary 2 (`Theory_work/Dept/t3/THM3.md`); Thm S aligned with the signed Theorem 2 (`Theory_work/Dept/t2/THM2.md`); lock change approved by HQ under owner delegation. No other change.**

*Record of the v1.2 lock.* LOCK v1.2 (2026-12-06): Thm D and Cor M1(i) gain the model-size clause, aligned with the signed Theorem 1 / Corollary 2(i) (`Theory_work/Dept/t1/THM1.md`, main `330e884d`); lock change approved by HQ under owner delegation. No other change.

*Record of the v1.1 lock.* LOCK v1.1 (2026-12-01): A6 is now the bounded signal-to-noise ratio, and the wording around A9′ and Thm M is corrected (two owner decisions, 2026-12-01). Check record: council PASS at R2, 2026-12-01 (R1 Opus 8.6, Sol 8.4, Neon 8.3; R2 Opus 9.1, Sol 9.6, Neon 9.4; reviews in `Theory_work/Dept/a6_snr/COUNCIL_R1/`, `COUNCIL_R2/`).

**Change history.**
- **v1.0** = `13ff8109`. **v1.0.1** = `f47c99eb` (2026-11-28): v1.0 plus the post-lock erratum in `council/R3_TRIAGE.md`.
- **v1.0.2** = v1.0.1 + **F16** (§0: $b_{\min}:=+\infty$ when $S_0=\emptyset$) + **F17** (A8: "$K=|\mathcal C|$ whenever all candidate
  columns are retained"). HQ-approved and integrated in the paper's Section 3 (writing/main, `Docs/Writing/LOG.md`, entry
  2026-11-28 21:00). Fragments: `Theory_work/Dept/proofs_fix/tex/fragments/LOCK_03_F16_empty_truth.tex`, `LOCK_03_F17_cap.tex`.
- **v1.0.3** = v1.0.2 + **G1(a)**, **G1(b)** (the two cap sentences of the paper's Section 3; paper wording only, no
  counterpart in this file) + **G2** (Cor M1(ii): "some lower bound on $C_\beta$ is needed"). HQ-approved and integrated
  (same log, entry 2026-11-28 22:10). Fragments: `Theory_work/Dept/proofs_fix2/tex/fragments/LOCK_03_G1_cap_comparison.tex`,
  `LOCK_03_G1_cap_prior.tex`, `LOCK_03_G2_lower_bound.tex`.
  v1.0.2 and v1.0.3 are recorded here as already approved; this file had not been updated for them, and the F16, F17 and
  G2 wordings are now entered below.
- **v1.1** (2026-12-01) = v1.0.3 + **new A6**. Old A6 ("Bounded effects": a fixed $\bar b$ with $b_j\le\bar b$ for every
  $j$) is replaced by "Bounded signal-to-noise ratio": a fixed $\bar\kappa$ with
  $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\,\sigma_*^2$. Owner decision of 2026-12-01, relayed by HQ; basis
  `Theory_work/Dept/a6_snr/A6_REVIEW_2026-12-01.md`; proof bridge `Theory_work/Dept/a6_snr/BRIDGE.md`. Edits in this
  file: §1 A6; §1a (A6 column and note); the constant lists of Thm D and Thm S note 5 ($\bar b\to\bar\kappa$); the
  Cor S1 nesting note (effect conditions); the Cor M1 parenthetical on inherited assumptions (the new A6 is inherited);
  §3 (A6′ is no longer a supplement remark). No other assumption and no conclusion of any theorem changes. A7′(b),
  $b_{\min}$, $C_{\rm sel}$ and A2 are unchanged.
  **Also in v1.1: wording of the Gaussian assumptions** (second owner order of 2026-12-01, relayed by HQ; basis
  `Theory_work/Dept/a6_snr/gauss/GAUSS_JOINT_2026-12-01.md`). A1 and A9′ are kept exactly as stated; no statement and no
  proof changes. **G-a:** the remark after A9′ no longer says that "the equivalence fails" without a nonsingular
  candidate covariance. **G-b:** the plain-English text of A9′ (what it does and does not require), the plain-English
  text of Thm M (the limit is the best Gaussian linear approximation and may differ from the true conditional law), and Cor M1 note (3) (the
  Grünwald–van Ommen citation is related work, an analogy only).
- **v1.2 (2026-12-06):** Thm D and Cor M1(i) gain the model-size clause, aligned with the signed Theorem 1 / Corollary 2(i) (THM1.md, main 330e884d); lock change approved by HQ under owner delegation. No other change.
  Edits in this file: the heading, (math) and (plain English) of Thm D; item (i) of Cor M1 and item (i) of its plain
  English. Old and new texts, with the check against the signed text: `Theory_work/Dept/t1/LS_V12_DIFF.md`.
- **v1.3 (2026-12-07):** Thm M and Cor M1 aligned with the signed Theorem 3 + Corollary 2 (THM3.md); Thm S aligned with the signed Theorem 2 (THM2.md); lock change approved by HQ under owner delegation. No other change.
  Edits in this file: A8 (the parenthesis in (b), so that the text is ledger row L-08, as the signed Theorem 3 quotes
  it); Thm S (conventions, (math), (plain English), notes (5) and (7)); Thm M (heading, the sentence on "Assume
  A8(a)", (plain English), notes); Cor M1 (conventions, the hypotheses, item (ii), (plain English) other than item
  (i), notes). Cor M1 item (i) and its plain English are those of v1.2, unchanged. Old and new texts, with the check
  against the signed texts and the list of pointers into this file: `Theory_work/Dept/t3/LS_V13_DIFF.md`.

*Record of the v1.0.1 lock.* LOCKED v1.0.1 (2026-11-28; v1.0 = 13ff8109 plus the post-lock erratum in `council/R3_TRIAGE.md`). Plan Council PASSED at R3 (Opus 8.9/8.8, Sol 8.8/8.7, Neon 9.4/9.2; 0 open blocking;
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
- **Standardised effect** of predictor $j$: $b_j:=|\beta^*_j|\operatorname{sd}(x_j)/\sigma_*$; $b_{\min}:=\min_{j\in S_0}b_j$ ($\min\emptyset:=+\infty$; v1.0.2, F16).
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

**A6 (Bounded signal-to-noise ratio).** There is a fixed $\bar\kappa>0$ with $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\,\sigma_*^2$.
*Plain English:* the variance of the signal is at most a fixed multiple of the noise variance. Equivalently, the
population $R^2=\operatorname{Var}(x^\top\beta^*)/\operatorname{Var}(y)$ is at most $\bar\kappa/(1+\bar\kappa)<1$. This bounds the signal
**relative** to the noise ($\sigma_*$ itself may tend to 0), and keeps $R^2$ uniformly below one. It places no lower bound
on any effect.
*Relation to bounded effects.* Under A2, the old condition "$b_j\le\bar b$ for every $j$" implies A6 with
$\bar\kappa=s^2\bar b^2$ (with any $\bar\kappa>0$ if $s=0$). Conversely, when $s_0\ge1$ and A7′(a) holds, A6 gives $\sum_{j\in S_0}b_j^2\le\bar\kappa/\varphi^2$, hence
$b_j\le\sqrt{\bar\kappa}/\varphi$ for every $j$. Without such a floor A6 bounds no single effect: under A5 two
predictors with correlation $1-c_\psi/n$ and opposite effects may have $b_j^2$ of order $n$
(`Theory_work/Dept/a6_snr/BRIDGE.md` Lemma BS and §2.3 (4)).
*Change (v1.1, 2026-12-01; owner decision):* replaces "A6 (Bounded effects): there is a fixed $\bar b>0$ with
$b_j=|\beta^*_j|\operatorname{sd}(x_j)/\sigma_*\le\bar b$ for every $j$" of v1.0–v1.0.3, in which the bounded-SNR form was the
variant A6′, at most a supplement remark (packet §1, §5). The proofs use A6 only to bound the signal energy
$\|\mu\|^2$ and the coefficient cost $\|\theta^*\|^2$ (`Theory_work/Dept/a6_snr/BRIDGE.md`).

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
$\operatorname{Var}(x_{\mathcal C})$ is nonsingular and $\sigma^2_{\mathcal C}>0$; **(b)**
$E(x_j^2\varepsilon^2_{\mathcal C})<\infty$ for every $j\in\mathcal C$. Results concern $n\ge2|\mathcal C|$.
In this range $K=|\mathcal C|$ whenever all candidate columns are retained (v1.0.2, F17).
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
*Plain English:* the candidates leave normal noise of constant variance. Given the measured candidates, the response
is a linear function of them plus normal noise whose variance does not depend on them. Compared with A1, only the
coefficients and the noise variance change.
*What it does and does not require (v1.1, G-b).* The Gaussian part of A9′ restricts only what the candidates leave unexplained. It does
**not** ask the predictors to be jointly Gaussian, exactly or approximately: the candidates may have any law that the
design assumptions allow. Under A1, if $\operatorname{Var}(x_{\mathcal C})$ is nonsingular, A9′ holds whenever the left-out
signal is affine in the candidates plus a centred normal term independent of them, possibly identically zero; no other
condition on the law of the candidates is needed. Under A1 it fails when the only left-out signal is an active binary
predictor whose value stays random given the candidates (both values have positive conditional probability on a set of
candidate values of positive probability): what the candidates leave is then, on that set, a mixture of two normal
laws with different means, not a normal law.
*Remark that replaces the old structural wording (paper).* Assume A1 and that $\operatorname{Var}(x_{\mathcal C})$ is
nonsingular. Then A9′ is equivalent to the structural form: the
left-out signal is $x_O^\top\beta^*_O=\alpha_O+x_{\mathcal C}^\top\gamma+\varepsilon_O$, with
$\varepsilon_O\sim N(0,\tau^2)$, $\tau^2\ge0$ ($\tau^2=0$: $\varepsilon_O\equiv0$), independent of $x_{\mathcal C}$. Then $\beta^{\mathcal C}=\beta^*_{\mathcal C}+\gamma$ and
$\sigma^2_{\mathcal C}=\sigma_*^2+\tau^2$ (Cramér's decomposition theorem). This holds whenever $(x_{\mathcal C},x_O)$ is
jointly Gaussian with $\operatorname{Var}(x_{\mathcal C})$ nonsingular; joint Gaussianity is sufficient, not necessary. (Without
nonsingularity the best linear predictor from the candidates and its residual are still unique as random variables.
The coefficient vector $(\alpha_{\mathcal C},\beta^{\mathcal C})$ is not unique, so specifying the support $S_0^{\mathcal C}$
requires a convention. Plan Council R1, NEON-2; wording corrected at v1.1, G-a: the earlier text said "the equivalence fails",
which was too broad.) A9′ itself does not need A1.
*Change:* the candidate versions of A3–A7′ move out of the assumption and are listed in Cor M1.

**A10 (Sparse pseudo-true model).** $|S_0^{\mathcal C}|\le s_{\mathcal C}$ for a fixed integer $s_{\mathcal C}\ge0$.
*Plain English:* the best linear predictor from the candidates uses only a few of them.
*Change:* none. The paragraph on when A10 holds (draft l.344–352) is kept.

### 1a. Which theorem uses which assumption

| | A1 | A2 | A3 | A4 | A5 | A6 | A7′(a) | A7′(b) | A8 | A9′ | A10 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| Thm D (density) | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ (with A4, A5) | | | | | |
| Thm S(a) (inclusion) | ✓ | ✓ ($s_0\ge1$) | ✓ | ✓ | ✓ | ✓ (with A7′(a)) | ✓ | per strong $j$ | | | |
| Thm S(b), Cor S1 | ✓ | ✓ ($s_0\ge1$) | ✓ | ✓ | ✓ | ✓ (with A7′(a)) | ✓ | ✓ | | | |
| Thm M (any law) | | | | | | | | | ✓ | | |
| Cor M1 (many candidates) | via A9′ | via A10 | cand. | cand. | cand. | cand. | cand. (selection) | cand. (selection) | | ✓ | ✓ |

"cand." = the assumption for the candidate problem $(x_{\mathcal C},y;\beta^{\mathcal C},\sigma^2_{\mathcal C})$.
*A6 column (v1.1).* A6 is the bounded signal-to-noise ratio. Thm D uses it with A4 and A5: on a design event of
probability at least $1-5p\,e^{-c_2n/L^4}$, $\|\mu\|^2\le2\bar\kappa\sigma_*^2n$ and $\|\theta^*\|^2\le(16\bar\kappa/c_\psi)\sigma_*^2n$
(`Theory_work/Dept/a6_snr/BRIDGE.md` Lemma BR). Thm S and Cor S1 use it with A7′(a), through $b_j\le\sqrt{\bar\kappa}/\varphi$
(Lemma BS there). Cor M1 uses the candidate-problem A6, $\operatorname{Var}(x_{\mathcal C}^\top\beta^{\mathcal C})\le\bar\kappa\,\sigma^2_{\mathcal C}$,
in the same two ways. Thm M does not use A6.

## 2. Final theorem statements

### Thm D — Consistency of the fitted density, with the model size (SL Thms 1–2, Cor 1). The draft's statement (Thm 3.1) with the model-size clause added (v1.2)

**(math)** Assume A1–A6. There are fixed constants $c_H>0$, $M_0\ge1$ and $C_1>0$, depending only on $(s,A,L,c_\psi,\bar\kappa)$
(with $a_0=b_0=0.01$ fixed), such that, for every fixed $M\ge M_0$ and all $n\ge n_0(M)$,
$$P^*\Big[\,\Pi\big\{d_H(f,f^*)>\epsilon_n\ \ \text{or}\ \ |S|>s_0+C_1M\ \big|\ D_n\big\}>n^{-c_HM}\Big]\ \le\ n^{-c_HM},\qquad\epsilon_n=\sqrt{M\log n/n}.$$
The constant $C_1$ can be taken to depend on $(s,A,c_\psi,\bar\kappa)$ only.
Here $n_0(M)$ depends only on $M$, on the constants, and on the index $n_{C_qM+1}$ from which A4 and A5 hold on sets of
at most $(C_qM+1)\log n$ predictors.
**(plain English)** Except on data sets of total probability at most $n^{-c_HM}$, the posterior gives at most that much
probability to (a) joint laws of $(x,y)$ farther than $\sqrt{M\log n/n}$ from the truth and (b) models with more than
$C_1M$ predictors beyond the number of true ones. So posterior mass at least $1-n^{-c_HM}$ is on draws that meet both
bounds: the posterior contracts at the rate $\sqrt{\log n/n}$, and the models it supports exceed the true model size by
at most a fixed number of predictors, however many predictors there are. Part (b) bounds how many predictors are
selected; it does not say that they are the true ones (Thm S treats their identities). No beta-min condition and
no fixed eigenvalue floor are needed; what is asked is that no predictor is an exact or near-exact linear combination
of a few others (A5). $s_0=0$ and arbitrarily small effects are covered.
**Notes.** (1) The quantifier order is "for each fixed $M\ge M_0$, for $n\ge n_0(M)$" (packet §4). The source
(W3-DIST Theorem A(i)) has one $n_0$ for all $M\le\sqrt n/\log n$, on the bounded-effects sub-class for which it is
stated (old A6; v1.1); the paper does not claim that.
(2) For level $M$ the proof uses A4–A5 on the single window $q_n=\min\{p,\lceil C_qM\log n\rceil\}$,
$C_q=2(s(A+2)+4)/\log2$, which is a sparse set with $c=C_qM+1$ (since $\lceil C_qM\log n\rceil\le(C_qM+1)\log n$ for
$n\ge3$). Hence $n_0(M)$ depends on $M$, the constants above, and the threshold $n_c$ of A4–A5 at $c=C_qM+1$; it also
enforces $\sqrt n/\log n\ge M$ (the range of [DIST] Theorem A) and $n\ge3$.
(3) Optional corollary (supplement): $\Pi\{d_H>\epsilon_n\mid D_n\}\to0$ almost surely when $c_HM>1$ (Borel–Cantelli).

### Thm S — Selection consistency, headline (SL Thm 3; SL Thm S and Cor S1)

*Conventions (v1.3; from §1.1 of the signed Theorem 2: the items that §0 does not state. The tag [Δ1] in the display is that file's mark for the explicit $C_*$; it is kept because the text is copied word for word).*
- $r_n:=\sqrt{\log n/n}$; $t_{n,p}:=\sqrt{\log(p\sqrt n)/n}$. $P^*$, $E^*$: probability and expectation under the truth.
- **Other data sets** (constant response, or fewer than two non-constant predictors) count as failures in every
  probability, and the loss $1-\Pi(\cdot\mid D_n)$ is set to 1 on them in every expectation. A data set **has a
  defined posterior** if its response is non-constant and it has at least two non-constant predictors.
- **Constants.** $j_0(k):=\lceil(2A+1)k\rceil+1$,
  $$\textbf{[Δ1]}\quad C_*(k,A):=2k+3\big[A\,j_0(k)+k+\log(j_0(k)+1)+1\big],\qquad c_0(s,A):=\max_{1\le k\le s}\max\{4C_*(k,A),\ 32[k(A+1)+2]\},$$
  $$C_{\rm sel}(s,A):=4\sqrt{c_0(s,A)},\qquad C_q:=2(s(A+2)+4)/\log2 .$$
  $n_{C_q+1}$ is the index from which A4 and A5 hold on sets of at most $(C_q+1)\log n$ predictors.

**(math)** Assume A1–A6 with $1\le s_0\le s$, and A7′(a). Fix a constant $C_\beta>C_{\rm sel}(s,A)$.

- **(a) Inclusion of strong predictors, with no lower bound on the other effects.** Let
  $J_n:=\{j\in S_0:\ \varphi\,b_j\ge C_\beta\,t_{n,p}\}$, a deterministic set. Then
  $$\Pi(S\supseteq J_n\mid D_n)=1-O_P(r_n),\qquad\text{hence}\qquad\max_{j\in J_n}(1-\mathrm{PIP}_j)=O_P(r_n).$$
  If $J_n=\emptyset$, then $\Pi(S\supseteq J_n\mid D_n)=1$ on every data set with a defined posterior.
- **(b) Exact selection.** Suppose also that A7′(b) holds with this $C_\beta$ from its index $n_\beta$ on (so $J_n=S_0$
  for $n\ge n_\beta$). Then, along $n\ge n_\beta$,
  $$1-\Pi(S_0\mid D_n)=O_P(r_n),$$
  and on every data set with a defined posterior
  $\max_{1\le j\le p}\lvert\mathrm{PIP}_j-\mathbf 1\{j\in S_0\}\rvert\le1-\Pi(S_0\mid D_n)$. Moreover, there are $C_E$ and
  $n_E$, depending only on $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$, such that for every
  $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$
  $$E^*\{1-\Pi(S_0\mid D_n)\}\le C_E\,r_n\qquad\text{and}\qquad P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\ge1-2C_E\,r_n .$$

**(plain English)** (a) Every true predictor whose standardised effect is above the threshold is included with posterior
probability close to one, however small the other true effects are. (b) If every true effect is above the threshold,
the posterior probability of the exact true model is $1-O(\sqrt{\log n/n})$, in probability and on average; every
inclusion probability is within that distance of 0 or 1; and the highest-probability model and the median-probability
model both equal the true model except on data sets of total probability $O(\sqrt{\log n/n})$.
**Notes.** (1) $C_{\rm sel}$ is a proof constant and is labelled *not sharp*. Its value goes in the supplement.
At $s=5$, $A=2$ we have $c_0=775.55$ and $C_{\rm sel}=4\sqrt{c_0}\approx111.4$, uniformly over
$2\le p\le n^A$. At $p=n^2$ the requirement is asymptotically only $\sqrt{8c_0/2.5}\approx49.8$, because
$\log(p\sqrt n)=2.5\log n$ there. The packet's "about 49.8" is this $p=n^2$ value (`ASTRA_PHASE2.md` §2). Both
are in the units of A7′(b); they are two sufficient multipliers from the same conservative argument, in different
dimension regimes ($111.4$ for all $2\le p\le n^A$; $49.8$ only when $p=n^2$). In the main text, write "for every fixed $C_\beta$
larger than a constant $C_{\rm sel}(s,A)$ given in the supplement". (2) The inequality $C_\beta>C_{\rm sel}$ is strict;
the strictness is what gives a fixed $c>c_0$ uniformly in $p\ge2$ (`MASTER_PROOF_PLAN.md` S-2). (3) $J_n$ is defined
by **population** effects. The proof shows $J_n\subseteq J^{\rm sample}_n(c)$ on the design event. (4) $s_0=0$ is not
claimed (packet §5).
(5) *Meaning of $O_P$, with every starting index shown.* For every $\varepsilon>0$ there are
$K_\varepsilon$, $n'_\varepsilon$, depending only on $\varepsilon$ and $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$, such
that the probability of a failure (an excluded data set, or a loss above $K_\varepsilon r_n$) is at most $\varepsilon$:
in (a) for every $n\ge\max\{n_{C_q+1},n'_\varepsilon\}$; in (b) for every $n\ge\max\{n_{C_q+1},n_\beta,n'_\varepsilon\}$.
(6) One sentence in the paper: when $1\le s_0<p$ and $s_0+1\le K$, the rate cannot be improved by more than a
factor $\sqrt{\log n}$, since then $1-\Pi(S_0)\ge1/(1+\sqrt{n+1})$ for every data set in the proof domain (Prop. LB,
registry `claims.tsv:346`, PROVED-CHECKED; source `W3-POST/STATEMENT.md:101-104`). For $s_0=p$ or $s_0=K$ there is no
superset of $S_0$ in the model space and the bound does not apply.
(7) Not claimed: a bound uniform over all laws at a single $n$; an expectation bound in (a); the null model. In (b) one may take $K_\varepsilon=C_E/\varepsilon$ and $n'_\varepsilon$ the least $n\ge n_E$ with $C_Er_n<\varepsilon$.
Then $K_\varepsilon r_n<1$, so every excluded data set (loss 1) lies in the upper tail, and Markov's inequality gives
the bound. $C_E$ is an existence constant.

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
(at $A=1.03$, for example, when $\log n\ge64$); it fails at every $n$ for $s=s_0=1$ with $A\le1.027$ (when $p>\lceil C_q\log n\rceil$), and it can fail when $s>s_0$. The effect conditions: the old
theorem assumed $b_j\le\bar b$ for every $j$ and $b_{\min}\ge\underline b$ (draft `03_theory.tex` l.103–105, 142–144). With A2
the first implies A6 with $\bar\kappa=s^2\bar b^2$ (v1.1; remark after A6), and the second is the hypothesis of Cor S1. So the
old effect conditions imply the new ones, and this remark concerns the design conditions only.

### Thm M — Misspecification: fixed candidates, any response law with a finite second moment (SL Thm 4, Cor 2)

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

("Assume A8(a)" means: the sampling clause of A8, i.e. one i.i.d. sequence from one fixed law and a fixed finite
candidate set with $2\le|\mathcal C|$, together with its clause (a). Under (a) and (b) one event of probability one
serves the three conclusions and all $\epsilon$.)
**(plain English)** Take a fixed set of candidates and independent observations from one fixed joint law of the candidates and the response. The law is arbitrary, provided it has finite second moments, the candidates are not exactly collinear, and the response is not an exact linear function of them. The
response may be discrete, heteroscedastic or nonlinear in the candidates. Then the posterior settles on the best
Gaussian linear approximation built from the candidates. Almost surely, the posterior probability of keeping every
candidate that this approximation uses tends to one. If, in addition, the scores (each candidate times the part of
the response that the approximation leaves unexplained) have finite variance, it selects exactly those candidates.
The limit is the best Gaussian linear approximation. It may differ from the true conditional law of the response:
the theorem claims neither recovery of that law nor calibrated uncertainty (v1.1, G-b).
**Notes.**
(1) **Relation to Song and Liang** (2015, §2.3, p. 957; lock v1.2 note (1); record V-1 of `Theory_work/Dept/t3/phase1/round1/CITE_VERIFY.md`). Their Theorem 4 assumes a Gaussian linear full model; A8 does not. Their Corollary 2 is inclusion in probability: the posterior probability of the models that contain the projected support tends to one in probability. Part (ii) is almost sure. Part (iii) adds exclusion, which they do not prove: a sentence after their Corollary 2 says "if and only if", but no exclusion statement is displayed or proved there.
(2) **The moment condition (b)** (replaces lock v1.2 note (2)). In this theorem A8(b) is used in (iii) only, for the
exclusion of the models that strictly contain $S_0^{\mathcal C}$, through the law of the iterated logarithm. Parts
(i) and (ii) need second moments only. Elsewhere A8(b) has a second use: Corollary 3 (I-b) needs it for the
$\sqrt n$ rate of the coefficients; this is why the row no longer says "used only for exact support".
(3) **When (b) holds** (from the Test of L-08(b); the first and last items are derived here). Under A8(a) it holds:
when the residual $\varepsilon_{\mathcal C}$ is independent of the candidates, whatever its law (then
$E(x_j^2\varepsilon^2_{\mathcal C})=Ex_j^2\,\sigma^2_{\mathcal C}$); when the centred candidates are bounded; when
$E\|x_{\mathcal C}\|^4<\infty$ and $Ey^4<\infty$ (so for Gaussian candidates with any response that has a fourth
moment, and for a bounded or binary response with candidates that have fourth moments). A8(b) is used as a sufficient condition for (iii); its necessity is not claimed.
(4) **$f_0$ and the Kullback–Leibler projection** (lock v1.2 note (3), unchanged). $f_0$ is called the KL projection (Song and
Liang (17); $\beta^{\mathcal C}$ is their (19)) only when some Gaussian working law has finite KL divergence from the
truth. Example where none has: $x_{\mathcal C}$ two independent $N(0,1)$ variables and $y\sim$ Bernoulli$(1/2)$
independent of them. Every Gaussian law has infinite KL divergence from the truth, yet the log-score maximiser
$N(1/2,1/4)$ is unique.
(5) **Not claimed in Thm M:** a rate (Corollary 3 (I-b) gives one for the coefficients); recovery of the true
conditional law; calibrated uncertainty; a law that changes with $n$ or a growing candidate set (Cor M1 under
A9′; Corollary 2G for other residual laws); a candidate set chosen from the same data; laws without second moments;
exactly collinear candidates (the predictor is then still unique, its coefficients and support are not).

### Cor M1 — Many candidates (omitted predictors, high dimension)

*Conventions (v1.3; from §1.1 of the signed Theorem 3 + Corollary 2: the items that §0 and §1 do not state).*
- **Rates.** $r_n:=\sqrt{\log n/n}$; $\epsilon_n:=\sqrt{M\log n/n}$ for a level $M\ge1$;
  $t_{n,\mathcal C}:=\sqrt{\log(|\mathcal C|\sqrt n)/n}$.
- **Other data sets.** A data set **has a defined posterior** if its response is non-constant and at least two
  candidates are non-constant in the sample. The others count as failures in every probability: in the display of (i) the posterior probability inside the bracket is read as 1 on them (`Theory_work/Dept/t1/THM1.md` §1.1), and in Cor M1(ii) the loss $1-\Pi(\cdot\mid D_n^{\mathcal C})$ is set to 1 on them, in every probability and in every expectation (`Theory_work/Dept/t2/THM2.md` §1.1). In Thm M
  this convention plays no part in the limits: under A8(a), almost surely, for all large $n$ the data set has a defined
  posterior, no candidate is dropped and every subset of $\mathcal C$ is a model (`Theory_work/Dept/wave2/M/PROOF.md` Lemma F2(a)).
- **Constants of Thm S** (`Theory_work/Dept/t2/THM2.md` §1.1). $j_0(k):=\lceil(2A+1)k\rceil+1$,
  $C_*(k,A):=2k+3[A\,j_0(k)+k+\log(j_0(k)+1)+1]$, $c_0(s,A):=\max_{1\le k\le s}\max\{4C_*(k,A),32[k(A+1)+2]\}$,
  $C_{\rm sel}(s,A):=4\sqrt{c_0(s,A)}$, $C_q:=2(s(A+2)+4)/\log2$. In Cor M1 each of them is computed at $s=s_{\mathcal C}$. $C_q$ is used in (i) and (ii), the others in (ii).
- **Thresholds.** A4 and A5 are assumed in the form "for every fixed $c>0$ there is $n_c$"; $n_c$ is a property of the sequence of laws, not of the constants. In Cor M1(i), $n_0(M)$ depends only on $M$, on $(s_{\mathcal C},A,L,c_\psi,\bar\kappa)$, and on the index $n_{C_qM+1}$ from which the candidate A4 and A5 hold on sets of at most $(C_qM+1)\log n$ candidates (`Theory_work/Dept/t1/THM1.md` §1.1, §1.2).
- **Candidate form of an assumption.** "A4–A7′ for the candidate problem" means the assumption with
  $(x_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C},|\mathcal C|,S_0^{\mathcal C})$ in place of
  $(x,\beta^*,\sigma_*^2,p,S_0)$. Projected effect: $b^{\mathcal C}_j:=|\beta^{\mathcal C}_j|\operatorname{sd}(x_j)/\sigma_{\mathcal C}$
  (units of $\sigma_{\mathcal C}$, not $\sigma_*$). In A4, $\zeta$ is the vector of the standardised candidates, $\zeta_j:=(x_j-Ex_j)/\operatorname{sd}(x_j)$ for $j\in\mathcal C$, and $w\in\mathbb R^{|\mathcal C|}$.

**(math)** Let $\mathcal C=\mathcal C_n$ be fixed before the data are seen, with $2\le|\mathcal C|\le n^A$ for a fixed $A\ge1$.
Assume A9′ and A10, and A4–A6 for the candidate problem, i.e. with
$(x_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C})$ in place of $(x,\beta^*,\sigma_*^2)$.
- **(i)** The conclusion of Thm D holds for $\Pi(\cdot\mid D_n^{\mathcal C})$ with $f_0$ in place of $f^*$,
  $S_0^{\mathcal C}$ in place of $S_0$, and $s_{\mathcal C}$ in place of $s$ in the constants. In full: there are fixed
  $c_H>0$, $M_0\ge1$ and $C_1>0$, depending only on $(s_{\mathcal C},A,L,c_\psi,\bar\kappa)$, such that, for every fixed
  $M\ge M_0$ and all $n\ge n_0(M)$,
  $$P^*\Big[\,\Pi\big\{d_H(f,f_0)>\epsilon_n\ \ \text{or}\ \ |S|>|S_0^{\mathcal C}|+C_1M\ \big|\ D_n^{\mathcal C}\big\}>n^{-c_HM}\Big]\ \le\ n^{-c_HM}.$$
  The constant $C_1$ can be taken to depend on $(s_{\mathcal C},A,c_\psi,\bar\kappa)$ only.
  $n_0(M)$ is that of Thm D with the candidate-problem index $n_{C_qM+1}$, $C_q$ computed at $s_{\mathcal C}$. The size
  threshold is centred at the actual size of the projected support (it may be 0); the bound $s_{\mathcal C}$ enters only the
  constants.
- **(ii) Selection.** Suppose also $1\le|S_0^{\mathcal C}|$ (so $s_{\mathcal C}\ge1$), and fix
  $C_\beta>C_{\rm sel}(s_{\mathcal C},A)$. **(a)** If A7′(a) holds for the candidate problem, the conclusion of
  Thm S(a) holds for $\Pi(\cdot\mid D_n^{\mathcal C})$ with $S_0^{\mathcal C}$, $b^{\mathcal C}_j$, $|\mathcal C|$ in place of
  $S_0$, $b_j$, $p$. **(b)** If, in addition, A7′(b) holds for the candidate problem with this $C_\beta$, the conclusions
  of Thm S(b) hold with $S_0^{\mathcal C}$ in place of $S_0$. In full, with $\varphi$ the floor of the candidate
  A7′(a):
  - **(a) Inclusion of strong candidates, with no lower bound on the other projected effects.** Let
    $J^{\mathcal C}_n:=\{j\in S_0^{\mathcal C}:\ \varphi\,b^{\mathcal C}_j\ge C_\beta\,t_{n,\mathcal C}\}$, a deterministic set. Then
    $$\Pi(S\supseteq J^{\mathcal C}_n\mid D_n^{\mathcal C})=1-O_P(r_n),\qquad\text{hence}\qquad\max_{j\in J^{\mathcal C}_n}(1-\mathrm{PIP}_j)=O_P(r_n).$$
    If $J^{\mathcal C}_n=\emptyset$, then $\Pi(S\supseteq J^{\mathcal C}_n\mid D_n^{\mathcal C})=1$ on every data set with a
    defined posterior, and the statement on the inclusion probabilities is vacuous.
  - **(b) Exact selection of the target support.** Let $n_\beta$ be the index from which the candidate A7′(b) holds
    with this $C_\beta$. Then, along $n\ge n_\beta$,
    $$1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})=O_P(r_n),$$
    and on every data set with a defined posterior
    $\max_{j\in\mathcal C}\lvert\mathrm{PIP}_j-\mathbf 1\{j\in S_0^{\mathcal C}\}\rvert\le1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})$.
    Moreover, there are $C_E$ and $n_E$, depending only on $(s_{\mathcal C},A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$, such
    that for every $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$
    $$E^*\{1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\}\le C_E\,r_n\qquad\text{and}\qquad P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\ge1-2C_E\,r_n .$$

  *Meaning of $O_P$, with every starting index shown* (as in Thm S, note (5)). For every $\varepsilon>0$ there are
  $K_\varepsilon$, $n'_\varepsilon$, depending only on $\varepsilon$ and $(s_{\mathcal C},A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$,
  such that the probability of a failure (a data set without a defined posterior, or a loss above $K_\varepsilon r_n$) is
  at most $\varepsilon$: in (a) for every $n\ge\max\{n_{C_q+1},n'_\varepsilon\}$; in (b) for every
  $n\ge\max\{n_{C_q+1},n_\beta,n'_\varepsilon\}$. Here $n_{C_q+1}$ is the index from which the candidate A4 and A5 hold on
  sets of at most $(C_q+1)\log n$ candidates, with $C_q$ computed at $s_{\mathcal C}$.

**(plain English)** If the measured candidates leave normal noise of constant variance behind (A9′), the candidate problem
is itself a Gaussian linear model, with coefficients $\beta^{\mathcal C}$ and noise variance $\sigma^2_{\mathcal C}$. So
Thm D and Thm S apply to it, each under its own hypotheses, and nothing more is claimed.
(i) Under A10 and the candidate A3–A6, the conclusion of Thm D holds for the candidate problem: the fitted law of $(x_{\mathcal C},y)$ is within $\sqrt{M\log n/n}$ of $f_0$, the law built from
the best linear predictor from the candidates, and the fitted models have at most $C_1M$ candidates more than that
predictor uses. This bounds how many candidates are selected. It does not say which, and it says nothing about
individual coefficients.
(ii)(a) Under the candidate small-set floor A7′(a), every candidate whose projected effect $b^{\mathcal C}_j$ is above
the threshold is included with posterior probability close to one. Nothing is claimed about excluding the other
candidates.
(ii)(b) If, in addition, every nonzero projected effect is above the threshold (candidate A7′(b)), the posterior
probability of the exact target support $S_0^{\mathcal C}$ is $1-O(\sqrt{\log n/n})$, in probability and on average, and
the highest-probability model and the median-probability model both equal $S_0^{\mathcal C}$ except on data sets of
total probability $O(\sqrt{\log n/n})$.
*What the target is (a property of $S_0^{\mathcal C}$, not of the method; lock v1.2, unchanged).* When the full model A1 also
holds, $\beta^{\mathcal C}=\beta^*_{\mathcal C}+\gamma$ (lock v1.2, remark after A9′). So $S_0^{\mathcal C}$ can contain a candidate
with no effect of its own that stands in for a left-out predictor ($\beta^*_j=0$, $\gamma_j\ne0$), and it can omit a
true predictor whose effect is cancelled ($\beta^*_j\ne0$, $\beta^*_j+\gamma_j=0$). The method is shown to keep a
stand-in only when its projected effect is strong, under (ii)(a), and to drop a cancelled predictor only when exact
selection holds, under (ii)(b). Without the selection hypotheses of (ii), no claim is made that the posterior recovers
these features of the target support.
**Notes.**
(6) **One-paragraph proof** (lock v1.2 note (1)). Under A9′ the candidate data satisfy A1 with
$(\alpha_{\mathcal C},\beta^{\mathcal C},\sigma_{\mathcal C})$, and $f_0$ is their true joint law. A10 is A2 with
$s=s_{\mathcal C}$, and $2\le|\mathcal C|\le n^A$ is A3. So Cor M1 is Thm D and Thm S applied to the
candidate problem.
(7) **Hypotheses that follow from the full model** (the parenthetical of lock v1.2 Cor M1, moved here; `Theory_work/Dept/wave2/M/PROOF.md` Lemma R-M1(e)).
The candidate A4 and A5 follow from the full-design A4 and A5 when those hold (same $L$, $c_\psi$, $n_c$). The
candidate A6 follows from the full-model A1 and A6, with the same $\bar\kappa$, since then
$\operatorname{Var}(x_{\mathcal C}^\top\beta^{\mathcal C})\le\operatorname{Var}(x^\top\beta^*)$ and
$\sigma^2_{\mathcal C}\ge\sigma_*^2$. The candidate A7′ does not follow: its floor is anchored at $S_0^{\mathcal C}$ and
its effects are those of $\beta^{\mathcal C}=\beta^*_{\mathcal C}+\gamma$, in units of $\sigma_{\mathcal C}$. The candidate
A10 does not follow from A2 either (ledger Note 4 on L-10).
(8) **The constant.** $C_{\rm sel}(s_{\mathcal C},A)$ is the proof constant of Thm S; it is a sufficient constant,
it is not sharp, and the inequality $C_\beta>C_{\rm sel}$ is strict. The scope note of the ledger on L-07 (Note 2)
applies as it stands: no simulated or planned cell satisfies the beta-min with a constant above $C_{\rm sel}$.
(That some lower bound on $C_\beta$ is needed is commentary: note 12.)
(9) **Not claimed in Cor M1:** in (i), which candidates are selected, or anything about individual coefficients
(that is Corollary 3 (II-a)); in (ii)(a), exclusion of the other candidates, and an expectation bound; the null
target $S_0^{\mathcal C}=\emptyset$ in (ii) (it is covered in (i)); a bound uniform over all laws at a single $n$; a
candidate set chosen from the same data (the data-split remark of lock v1.2 after A9′ stays a remark, not part of the
corollary); a residual that is not normal or depends on the candidates (Thm M for a fixed law; Corollary 2G).
Grünwald and van Ommen (2017) is related work, an analogy only (lock v1.2 note (3), unchanged).
*Commentary (not part of the signed statement).*
(12) **Some lower bound on $C_\beta$ is needed in (ii)(b)** (the $\sqrt2$ example; the parenthetical of lock v1.2
Cor M1(ii), moved out of the statement). With $|\mathcal C|=2$ independent standard normal candidates, unit noise
and one effect $C_\beta\sqrt{\log(2\sqrt n)/n}$, $0<C_\beta<\sqrt2$, the posterior probability of the true model
tends to 0 in probability. It is note 4 of the signed Theorem 2 (`Theory_work/Dept/t2/THM2.md` §1.4), a remark outside that theorem. A line-checked proof is in the signed Corollary 3: Proposition SH (`Theory_work/Dept/cor3/COR3.md` C.9) shows, for this example, $\Pi(1\in S\mid D_n)\to0$ in probability, by a direct computation from the closed form that uses neither Cor M1 nor Lemma D⁺. The true model is $\{1\}$, so its posterior probability tends to 0. Phase 2 cites Proposition SH. The note stays commentary.

## 3. Dropped and moved (packet §2, §5)

- **Dropped from the main text:** draft Thm 3.5 (`thm:th-omitted`, Gaussian predictors; covered by Cor M1), Conjecture 3.3
  (selection under A7), Conjecture 3.6 (misspecification).
- **Moved to the supplement:** A7 (margin form) and its conjecture; the old bounded-effects form of A6 ($b_j\le\bar b$),
  at most as a remark (v1.1: the bounded-SNR form, formerly the variant A6′, is now the main assumption A6); the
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
