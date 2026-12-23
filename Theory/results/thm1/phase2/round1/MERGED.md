# Theorem 1 (consistency of the fitted density, with the model size) and Corollary 2(i): complete proof. Phase 2, round 1, MERGED

Prover-F, 2026-12-06. Unified text of the two phase-2 drafts, `phase2/round1/DRAFT_F.md` and `phase2/round1/DRAFT_A.md`
(`dept/theory-t1` `c0c97ef7`). Section 0 lists every point where they differ and the choice made. Protocol:
`Docs/HQ/THEORY_PROTOCOL.md`, "Phase 2". Brief: `BRIEF_PROVERS.md` (this directory). Signed statement and assumptions:
`phase1/PROPOSAL_FINAL.md` (`dept/theory-t1` `c3642ff0`; phase 1 signed by HQ under owner delegation, 2026-12-06).
Paths are relative to `Theory_work/` unless they start with `Docs/`, `Lean/` or `phase1/`.

**Pinned inputs (cited, never edited).** LF-normalised sha256, first 16 hex, recomputed today.
- [PD] = `Dept/wave2/D/PROOF.md` v1.1, `917441014785cc60`.
- [PM] = `Dept/wave2/M/PROOF.md`, `92a063a7dd52b1b4`.
- [D12] = `Wave3/W3-DIST/lemmas/DIST12.md`, `111c31af7990b881` (registry `INFRA/registry/claims.tsv` row 484, DIST-1@1.0.3).

These are the three pins of Lemma D⁺ in the signed `Dept/cor3/COR3.md` (C.6). Other checked files cited at an exact
location: [DES] = `Dept/wave2/shared/L-DES.md` v1.1 (`7574af0fb7d0be6d`); [SCA] = `Dept/wave2/shared/L-SCALE.md` v1.0
(`86da8d247fc6ef2e`); [T2] = `Dept/t2/THM2.md` (Theorem 2 and Corollary 1, signed; Part A of its proof); [LS] =
`Dept/wave1_plan/LOCKED_STATEMENTS.md` v1.1.

**What this file is.** Part A is the signed text, copied by script without change. Part B is the assumption list
with ledger IDs. Part C is the proof of Theorem 1, of Corollary 2(i) and of the signed notes 3, 5 and 8. Part D proves
the two commentary remarks of phase 1 (notes 4 and 6; §3.5 and §3.6 of the phase-1 file): they are not part of the
signed statement. Then: lemma status (E), checks (F), open points (G), citations (H), the delta for the Lean
Department (I).

**No statement or assumption changes.** Nothing in this file asks for one.

Inside Part A the cross-references "§3.2", "§3.5", "§3.6", "§6" are those of the phase-1 file. Here: phase-1 §3.2 is
C.3–C.5; §3.5 is D.2; §3.6 is D.3.

## 0. Where the two drafts differ, and the choice made

**The two drafts do not disagree mathematically.** They prove the same statement with the same constants
($c_\star=\tfrac12$, $C'_\star=33$, $c_H=1/(4C_\star^2)$, $M_0=\max\{1,C_\star^2M_{0\star}\}$, $C_1=33/C_\star^2=132\,c_H$), the
same threshold $n_0(M)$, the same exceptional event and the same two commentary propositions. They differ in how
much of the pinned argument is written out, and in the form of three statements. Each row below is a difference of
route, of detail or of wording.

| # | Point | Prover-A | Prover-F | Merged | Reason |
|---|---|---|---|---|---|
| 1 | The joint bound on the good event | written out from [D12] D.1–D.4: the three-part bad set of the core, the transfer and intercept events, the pointwise bound (D.3), then $B_n\subseteq B_X$ | cited as [PD] Lemma D-3.1(c2), which already carries the size clause | **A's derivation is the proof** (Lemma C.3a); [PD] Lemma D-3.1(c2) is kept as a marked cross-check | Both rest only on pinned inputs. A's shows the size disjunct line by line and goes one level below [PD]; (c2) is an independent pinned statement of the same inequality, so it adds a check |
| 2 | The probability count | explicit union of five events, $3e^{-t}+2e^{-t/2}\le3e^{-t/2}$ | cited as [PD] Lemma D-3.1(c3) | explicit count (C.4 Step 5); (c3) as cross-check | every step either draft wrote out is carried |
| 3 | The design interfaces (E), (C), (ND) | derived from [DES] (iii), (iv)′, (v) in the text | cited as [PD] §6 Step 4 with [DES] | A's derivation in Step 4; the citation stays | same rule |
| 4 | The failure event | the enlarged event $F_n^+$ of [PD] §5 (every dropped column charged), shown to contain the event of (1) | the event $\mathfrak F_n$ of the signed convention, shown to lie in $\mathcal G^c\cup\mathcal E^{+c}\cup\mathcal N$ | $\mathfrak F_n\subseteq F_n^+\subseteq$ the union; both named | the two inclusions are the same argument; naming both shows the signed convention and the proof convention side by side |
| 5 | Dependence of the constants | one sentence | Lemma C.2, with proof | Lemma C.2 | it is an owed item and a clause of the signed statement |
| 6 | Retained and population $s_0$ | inside Step 3 | Lemma C.3 | Lemma C.3; A's Step 3 uses it | same content |
| 7 | Note 5 (uniqueness) | for the slope and the intercept; remark that it holds even if the full covariance is singular | Lemma C.6 for the triple $(\alpha,\beta,\sigma)$ | Lemma C.6, with A's remark | F's is the complete statement |
| 8 | Corollary 2(i), uniqueness of the projection | proved (two minimisers differ by a zero-variance direction) | stated | A's two lines added to C.7 item 1 | a step one draft wrote out |
| 9 | §3.5, the Bayes-factor bound | proved inline (monotone $Q$ by the variational formula of [T2] Lemma A.1; interlacing), and identified with [T2] Lemma A.4(d), (e) | cited: [T2] Lemmas A.2, A.4(d), (e), A.5 | cited from [T2], whose Part A proves it; A's inline argument noted | the lemma is proved in a signed file; a second copy adds nothing |
| 10 | §3.5, the input from Theorem 2 | Theorem 2(b) directly: a fixed effect is eventually above the threshold, so $\Pi(S_0\mid D_n)\to1$ in probability | Corollary 1 of Theorem 2: $E^*\{1-\Pi(S_0\mid D_n)\}\le C_Er_n$, hence $P^*(\mathcal A_n^c)\le2C_Er_n$ | Corollary 1 | Corollary 1 is exactly A's step, already signed, and gives a rate. Both inputs are signed (D.2, "Inputs") |
| 11 | §3.6, the statement | lower bound $3^{-k}/(2\sqrt{n+1})$ on an event of probability tending to one; upper bound $2U_n/\sqrt n$ on the whole tail; display (1) fails when $c_HM>\tfrac12$ | two-sided bound for every data set, explicit in $r$; explicit probability bound for the random factor; (iv) for every fixed $m$ and $\gamma>\tfrac12$ | **Proposition C, the sharper form:** F's two-sided bound and explicit probability, with A's tail bound and A's simplified lower bound as (ii′), and the hypotheses listed first | the manager asked for the sharper true form with explicit hypotheses. A's "fails when $c_HM>\tfrac12$" is conclusion (iv) |
| 12 | §3.6, first $n$ | $n\ge3$ | $n\ge4$ | $n\ge3$ | $n\ge4$ was not needed: at $n=3$ the cap is $K=1$ and every step holds |
| 13 | Ledger commit for the rows | `fb594821` | `8b4974b5` (current main), with the check that the eight statement cells are unchanged | F's | the rows are the same text; the newer commit is the ledger the Haiku check will read |
| 14 | Numerical check | none | F.5 | kept, marked as not a proof step | it adds a check |
| 15 | Checks, lemma status, Lean delta | shorter | longer | F's, with A's items added | no conflict |

Constants: no difference. Citations: neither draft introduces one (H).

## A. The signed statement (verbatim: `phase1/PROPOSAL_FINAL.md` §1.1–§1.5)

### 1.1 Setting

- **Data.** $D_n=((x_i,y_i))_{i\le n}$: i.i.d. copies of $(x,y)$, $x\in\mathbb R^p$ in original units ($p$ is the raw
  dimension). $p$ and the law of $(x,y)$ may depend on $n$. A constant is **fixed** if it does not depend on $n$.
- **Truth** (under A1). $y=\alpha^*+x^\top\beta^*+\varepsilon$, $S_0=\operatorname{supp}\beta^*$, $s_0=|S_0|$ ($s_0=0$ is
  allowed), $\zeta_j=(x_j-Ex_j)/\operatorname{sd}(x_j)$. The true joint law $f^*$ of a pair has marginal $P_x$ and
  conditional density $\phi(y;\alpha^*+x^\top\beta^*,\sigma_*^2)$, $\phi$ the normal density.
- **Posterior** (the working model of Theorem 2, [T2] §1.1). Take a data set ($n\ge3$) with a non-constant response and
  $p_{\rm ret}\ge2$ predictors that are not constant in the sample. Drop the constant predictors. Let $X$ be the
  centred design with every column scaled to squared norm $n-1$, and $\tilde y$ the centred response scaled the same
  way; $\hat s_j$ and $s_y$ are the sample standard deviations removed by the scaling. Models are the sets $S$ of
  retained predictors with $|S|\le K:=\min(p_{\rm ret},\lfloor n/2\rfloor)$. The working model is
  $$\tilde y\mid S,\vartheta_S,\tau^2\sim N_n(X_S\vartheta_S,\tau^2I_n),\qquad\vartheta_S\mid S,\tau^2\sim N\big(0,\ n\tau^2(X_S^\top X_S+I)^{-1}\big),\qquad\tau^2\sim\mathrm{IG}(0.01,0.01),$$
  with prior probability of $S$ proportional to $1\big/\binom{2p_{\rm ret}-1}{|S|}$ on $|S|\le K$ (the
  Beta$(1,p_{\rm ret})$ mixture of independent inclusion indicators, restricted to $|S|\le K$).
  A draw $(S,\vartheta_S,\tau^2)$ is reported in original units as $(S,\beta,\sigma^2)$: $\beta_j=s_y\vartheta_j/\hat s_j$
  for $j\in S$, $\beta_j=0$ otherwise (so also for dropped predictors), and $\sigma^2=s_y^2\tau^2$.
  $\Pi(\cdot\mid D_n)$ is the exact posterior of $(S,\beta,\sigma^2)$ ([SC] (2)). It is the target of engine v3.1.1; the
  theorem is about this posterior, not about any sampler or any code. $|S|$ is the number of predictors in the model.
- **The law attached to a draw.** $f$ has marginal $P_x$ and conditional density
  $\phi\big(y;\ \bar y+(x-\bar x)^\top\beta,\ \sigma^2\big)$, with $\bar y$, $\bar x$ the sample means: a new $x$ has its
  true law and, given $x$, $y$ is normal with the fitted mean and variance.
- **Distance.** $d_H^2(f,g)=1-\int\sqrt{(df/d\nu)(dg/d\nu)}\,d\nu$ for any common dominating measure $\nu$ (so discrete
  predictors are covered). This is Song and Liang's squared distance divided by 2.
- **Level and radius.** $M\ge1$ is the level; $\epsilon_n:=\sqrt{M\log n/n}$. $P^*$ is the law of the data.
- **Other data sets** (constant response, or fewer than two non-constant predictors) count as failures: on them every
  posterior probability in a display is read as 1.
- **Thresholds.** A4 and A5 are assumed in the form "for every fixed $c>0$ there is $n_c$" ([LS] §0). $n_c$ is a
  property of the sequence of laws, not of the constants. $C_q:=2(s(A+2)+4)/\log2$.
- **Candidates** (for Corollary 2(i)). For a set $\mathcal C$ of predictors, $(\alpha_{\mathcal C},\beta^{\mathcal C})$
  minimises $E(y-\alpha-x_{\mathcal C}^\top b)^2$ over $(\alpha,b)$, $\sigma^2_{\mathcal C}$ is the minimum,
  $S_0^{\mathcal C}=\operatorname{supp}\beta^{\mathcal C}$, and $f_0$ is the joint law with marginal $P_{x_{\mathcal C}}$ and
  conditional density $\phi(y;\alpha_{\mathcal C}+x_{\mathcal C}^\top\beta^{\mathcal C},\sigma^2_{\mathcal C})$.
  $\Pi(\cdot\mid D_n^{\mathcal C})$ is the same posterior computed from the candidate data
  $D_n^{\mathcal C}=((x_{\mathcal C,i},y_i))_{i\le n}$ alone, with $|\mathcal C|$ in place of $p$ and the same conventions.

### 1.2 Theorem 1 (consistency of the fitted density, with the model size)

Assume A1–A6. There are fixed constants $c_H>0$, $M_0\ge1$ and $C_1>0$, depending only on $(s,A,L,c_\psi,\bar\kappa)$
(with $a_0=b_0=0.01$ fixed), such that, for every fixed $M\ge M_0$ and all $n\ge n_0(M)$,
$$P^*\Big[\,\Pi\big\{d_H(f,f^*)>\epsilon_n\ \ \text{or}\ \ |S|>s_0+C_1M\ \big|\ D_n\big\}>n^{-c_HM}\Big]\ \le\ n^{-c_HM},\qquad\epsilon_n=\sqrt{M\log n/n}.\tag{1}$$
The constant $C_1$ can be taken to depend on $(s,A,c_\psi,\bar\kappa)$ only.
Here $n_0(M)$ depends only on $M$, on the constants, and on the index $n_{C_qM+1}$ from which A4 and A5 hold on sets of
at most $(C_qM+1)\log n$ predictors.

### 1.3 Corollary 2(i) (many candidates: density and model size)

Let $\mathcal C=\mathcal C_n$ be fixed before the data are seen, with $2\le|\mathcal C|\le n^A$ for a fixed $A\ge1$.
Assume A9′ and A10, and A4–A6 for the candidate problem, i.e. with
$(x_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C})$ in place of $(x,\beta^*,\sigma_*^2)$ (hypotheses unchanged from
[LS] Cor M1). Then the conclusion of Theorem 1 holds for $\Pi(\cdot\mid D_n^{\mathcal C})$ with $f_0$ in place of $f^*$,
$S_0^{\mathcal C}$ in place of $S_0$, and $s_{\mathcal C}$ in place of $s$ in the constants. In full: there are fixed
$c_H>0$, $M_0\ge1$ and $C_1>0$, depending only on $(s_{\mathcal C},A,L,c_\psi,\bar\kappa)$, such that, for every fixed
$M\ge M_0$ and all $n\ge n_0(M)$,
$$P^*\Big[\,\Pi\big\{d_H(f,f_0)>\epsilon_n\ \ \text{or}\ \ |S|>|S_0^{\mathcal C}|+C_1M\ \big|\ D_n^{\mathcal C}\big\}>n^{-c_HM}\Big]\ \le\ n^{-c_HM}.\tag{2}$$
The constant $C_1$ can be taken to depend on $(s_{\mathcal C},A,c_\psi,\bar\kappa)$ only.
$n_0(M)$ is that of Theorem 1 with the candidate-problem index $n_{C_qM+1}$, $C_q$ computed at $s_{\mathcal C}$. The size
threshold is centred at the actual size of the projected support (it may be 0); the bound $s_{\mathcal C}$ enters only the
constants. Corollary 2(ii) is not touched.

### 1.4 Plain English

*Theorem 1.* Except on data sets of total probability at most $n^{-c_HM}$, the posterior gives at most that much
probability to (a) joint laws of $(x,y)$ farther than $\sqrt{M\log n/n}$ from the truth and (b) models with more than
$C_1M$ predictors beyond the number of true ones. So posterior mass at least $1-n^{-c_HM}$ is on draws that meet both
bounds: the posterior contracts at the rate $\sqrt{\log n/n}$, and the models it supports exceed the true model size by
at most a fixed number of predictors, however many predictors there are. Part (b) bounds how many predictors are
selected; it does not say that they are the true ones (Theorem 2 treats their identities). No beta-min condition and
no fixed eigenvalue floor are needed; what is asked is that no predictor is an exact or near-exact linear combination
of a few others (A5). $s_0=0$ and arbitrarily small effects are covered.

*Corollary 2(i).* If the measured candidates leave normal noise of constant variance behind (A9′), the same holds for
the candidate problem: the fitted law of $(x_{\mathcal C},y)$ is within $\sqrt{M\log n/n}$ of $f_0$, the law built from
the best linear predictor from the candidates, and the fitted models have at most $C_1M$ candidates more than that
predictor uses. This bounds how many candidates are selected. It does not say which, and it says nothing about
individual coefficients.

### 1.5 Notes that travel with the statement

*What the signature freezes (judge, round 1, N-6).* The signed statement is §1.1–§1.4 and notes 1, 2, 3, 5, 7, 8.
Notes 4 and 6, and §3.5–§3.6, are commentary: phase 2 may correct, complete or delete them, and that is not a statement
change.

1. **Quantifiers** ([LS] Thm D note 1, unchanged). "For each fixed $M\ge M_0$, for $n\ge n_0(M)$". A single $n_0$ for all
   $M\le\sqrt n/\log n$ is not claimed.
2. **Window and threshold** ([LS] note 2, unchanged). At level $M$ the proof uses A4–A5 on the one window
   $q_n(M)=\min\{p,\lceil C_qM\log n\rceil\}$, a sparse set with $c=C_qM+1$. $n_0(M)=\max\{n_0^{\rm A},n_{C_qM+1},n_M\}$:
   $n_0^{\rm A}$ depends on the constants only (it includes $n\ge3$ and $n\ge2s$), $n_{C_qM+1}$ is the larger of the A4
   and A5 onsets, and $n_M$ enforces $M\log n\le\sqrt n$ ([PD] §3.3). The size clause does not move $n_0(M)$.
3. **The two parts separately.** $\{d_H>\epsilon_n\}$ and $\{|S|>s_0+C_1M\}$ are subsets of the event in (1), so each has
   posterior probability at most $n^{-c_HM}$ outside the same exceptional set of data. The first is the statement of
   [LS] v1.1, with the same $c_H$, $M_0$, $n_0(M)$.
4. **$C_1$ (commentary; not part of the signed statement).** In the proof $C_1=C'_\star/C_\star^2$ and
   $c_H=1/(4C_\star^2)$ ([PD] §3.3). The size constant of the cited display is the absolute number 33 ([D12] D.4–D.5),
   so one may take $C'_\star=33$; then $C_1=132\,c_H\le33$. As §1.2 says, it depends on $(s,A,c_\psi,\bar\kappa)$ only,
   not on $L$ (so do $c_H$ and $M_0$ in the proof); in Corollary 2(i), with $s_{\mathcal C}$ for $s$. It is a proof
   constant and is not sharp: $M_0\ge16\,C_\star^2$, so the slack $C_1M$ is at least 528 at every admissible level. What
   the clause says is that the excess over the true size is bounded by a number that does not grow with $n$ or $p$.
5. **$s_0$ in the size clause** is the number of nonzero coordinates of $\beta^*$ (it may vary with $n$ inside
   $\{0,\dots,s\}$, A2). $s_0=0$ is covered: the clause is then $|S|>C_1M$. Under A2 and A5, for $n\ge n_0(M)$ the coefficient vector
   with at most $s$ nonzero entries is unique (two such vectors differ on at most $2s\le C_qM\log n$ predictors, inside
   the A5 window), so $s_0$ is a feature of the law.
6. **A slack of order $M$ is necessary (commentary; not part of the signed statement; §3.5, line-checked in phase 2
   or deleted).** If $C_1<2c_H$, there is a law sequence that satisfies the hypotheses of Theorem 1 and of
   Theorem 2(b), with $p\to\infty$, on which the display fails for every large enough level $M$ and all large $n$. In
   particular "$|S|>s_0$" cannot replace the size clause on the whole class at any level with $c_HM>\tfrac12$.
7. **Not claimed:** which predictors are selected; any statement about individual coefficients (that is Corollary 3);
   the size clause with a slack that does not grow with $M$; the form without A5 (one logarithm slower,
   `Wave3/W3-DIST/STATEMENT.md` DIST-2; stated there under the old A6 and not part of this proposal).
8. **Optional corollary** ([LS] note 3, unchanged): almost-sure form when $c_HM>1$, on one probability space ([PD] §7). It
   now covers both parts.

## B. Assumptions (ledger rows, verbatim: `Theory_work/LEDGER.md`, main `8b4974b5`)

| Assumption | Ledger row | Used by | Status in the ledger |
|---|---|---|---|
| A1 Gaussian linear model | L-01 | Theorem 1 | passed |
| A2 Sparsity | L-02 | Theorem 1 | passed |
| A3 Dimension | L-03 | Theorem 1; candidate form in Corollary 2(i) | passed |
| A4 Sub-Gaussian predictors | L-04 | Theorem 1; candidate form in Corollary 2(i) | passed |
| A5 No near-exact collinearity | L-05 | Theorem 1; candidate form in Corollary 2(i) | passed |
| A6 Bounded signal-to-noise ratio | L-06 | Theorem 1; candidate form in Corollary 2(i) | passed |
| A9′ Gaussian residual given the candidates | L-09 | Corollary 2(i) | passed |
| A10 Sparse pseudo-true model | L-10 | Corollary 2(i) | passed |

- **L-01.** **A1 (Gaussian linear model).** The pairs $(x_i,y_i)$ are i.i.d. copies of $(x,y)$, and $y=\alpha^*+x^\top\beta^*+\varepsilon$ with $\varepsilon\sim N(0,\sigma_*^2)$ independent of $x$ and $\sigma_*^2>0$. The quantities $\alpha^*,\beta^*,\sigma_*$ and $P_x$ may depend on $n$.
- **L-02.** **A2 (Sparsity).** $s_0\le s$ for a fixed integer $s\ge0$. $s_0$ may vary with $n$ inside $\{0,\dots,s\}$; constants are maxima over this range.
- **L-03.** **A3 (Dimension).** $2\le p\le n^A$ for a fixed $A\ge1$.
- **L-04.** **A4 (Sub-Gaussian predictors).** Every predictor has positive finite variance. There is a fixed $L\ge1$ such that, for every fixed $c>0$, there is $n_c$ with $E\exp(t\,w^\top\zeta)\le\exp\{L^2t^2\operatorname{Var}(w^\top\zeta)/2\}$ for all $n\ge n_c$, every $t\in\mathbb R$ and every $w\in\mathbb R^p$ supported on a set of at most $c\log n$ predictors.
- **L-05.** **A5 (No near-exact collinearity).** There is a fixed $c_\psi>0$ such that, for every fixed $c>0$, there is $n_c$ with $n\,\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge c_\psi$ for all $n\ge n_c$ and every nonempty set $T$ of at most $c\log n$ predictors.
- **L-06.** **A6 (Bounded signal-to-noise ratio).** There is a fixed $\bar\kappa>0$ with $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\,\sigma_*^2$.
- **L-09.** **A9′ (Gaussian residual given the candidates), replaces A9.** For a candidate set $\mathcal C=\mathcal C_n$ that is fixed before the data are seen, the pairs $(x_{\mathcal C,i},y_i)$ are i.i.d., $\operatorname{Var}(x_{\mathcal C})$ is nonsingular, and the residual $\varepsilon_{\mathcal C}=y-\alpha_{\mathcal C}-x_{\mathcal C}^\top\beta^{\mathcal C}$ is $N(0,\sigma^2_{\mathcal C})$ and independent of the whole vector $x_{\mathcal C}$, with $\sigma^2_{\mathcal C}>0$.
- **L-10.** **A10 (Sparse pseudo-true model).** $|S_0^{\mathcal C}|\le s_{\mathcal C}$ for a fixed integer $s_{\mathcal C}\ge0$.

(Copied by script from the "Exact statement" cells. The cells of these eight rows are the same at `fb594821`, the
commit named in the signed file, and at `8b4974b5`; the ledger changed in between only in "Theorems using
it" cells. In L-10 the ledger writes the two bars as `\|`, the escape for a bar inside a table cell.)

Where each row enters the proof: C.9.

## C. Proof

### C.0 Conventions and notation

- $n\ge3$ throughout. $C:=I_n-\mathbf 1\mathbf 1^\top/n$. For a data set $(X^r,y^r)$: $p_{\rm ret}$ is the number of
  predictors that are not constant in the sample, $\hat s_j$ and $s_y$ the sample standard deviations (divisor $n-1$),
  $X$ the standardised retained design and $\tilde y$ the standardised response of §1.1. A data set **has a defined
  posterior** if $y^r$ is not constant and $p_{\rm ret}\ge2$.
- **Response scale.** A draw of the working model is $(S,\vartheta_S,\tau^2)$. Put $\theta:=s_y\vartheta$ and
  $v:=s_y^2\tau^2$. Then $\beta_j=\theta_j/\hat s_j$ on $S$ and $\sigma^2=v$: the draw $(S,\theta,v)$ of [D12] D.0 and of
  [SCA] §3 is the draw $(S,\beta,\sigma^2)$ of §1.1 in other coordinates ([SCA] item 6), and $f$ is the same law.
- **The two supports.** $S_0=\operatorname{supp}\beta^*$ and $s_0=|S_0|$ are the population objects of §1.1.
  $S_0^{\rm ret}$ is the set of retained predictors $j$ with $\beta^*_j\ne0$, and $s_0^{\rm ret}:=|S_0^{\rm ret}|$. In
  [D12] D.0 and in [PD], "$S_0$" and "$s_0$" are $S_0^{\rm ret}$ and $s_0^{\rm ret}$ ($\theta^*=D_x\beta^*$ restricted to
  the retained columns).
- **The event of the theorem.** For a level $M$ and a number $C_1$,
  $$B_n:=\big\{(S,\beta,\sigma^2):\ d_H(f,f^*)>\epsilon_n\ \ \text{or}\ \ |S|>s_0+C_1M\big\},\qquad
  \mathfrak F_n:=\big\{D_n\ \text{has no defined posterior}\big\}\cup\big\{\Pi(B_n\mid D_n)>n^{-c_HM}\big\}.$$
  By the convention of §1.1 ("other data sets count as failures"), display (1) is $P^*(\mathfrak F_n)\le n^{-c_HM}$.
- **Probabilities.** All events below are events of the pinned proofs or are contained in them. Where a set is not
  known to be measurable, $P^*$ of it is read as its outer probability; every bound is obtained by inclusion in a
  union of events whose probabilities the pinned files bound.

### C.1 The pinned inputs, as consumed

Each item is quoted at its location. Nothing else from the pinned files is used.

**(I-1) Scale reduction: [SCA] §3, items 1, 4, 5, 6.** Fix a raw design with $p_{\rm ret}\ge2$, deterministic
$a\in\mathbb R$, $\sigma>0$, and a non-constant $y$; put $\tilde y=(y-a\mathbf 1)/\sigma$ and
$(\tilde\alpha,\tilde\beta,\tilde\sigma^2)=((\alpha^*-a)/\sigma,\beta^*/\sigma,\sigma_*^2/\sigma^2)$, with truth
$\tilde f^*$. Then $\tilde y$ is non-constant (item 1), and for every Borel $B\subseteq[0,1]$ and every set
$\mathcal S$ of models
$$\Pi\big(d_H(f,f^*)\in B,\ S\in\mathcal S\mid x,y\big)=\Pi\big(d_H(f,\tilde f^*)\in B,\ S\in\mathcal S\mid x,\tilde y\big)\qquad\text{(item 4; in the paper's units by item 6).}$$
Under A1 the rows $(x_i,\tilde y_i)$ are i.i.d. from A1 with $(\tilde\alpha,\tilde\beta,\tilde\sigma^2)$, the same $P_x$
and $\operatorname{supp}\tilde\beta=\operatorname{supp}\beta^*$, and A2–A6 hold for the transformed problem with the same
constants (item 5).

**(I-2) Window and range: [PD] Lemma D-1.1 and Lemma D-1.2.** Let $M\ge1$, $n\ge3$,
$q_n(M)=\min\{p,\lceil C_qM\log n\rceil\}$. Then $q_n(M)\le(C_qM+1)\log n$; so for $n\ge n_{C_qM+1}$ the inequality of
A4 holds for every $w$ with at most $q_n(M)$ nonzero entries (single predictors included), and the inequality of A5
holds for every nonempty $T$ with $|T|\le q_n(M)$. With $n_M:=\min\{N\ge8:\sqrt N/\log N\ge M\}$,
$\sqrt n/\log n\ge M$ for every $n\ge n_M$.

**(I-3) Design event: [DES] §3, (P), (P$^+$), (i), (iii), (iv)′, (v)(W); proofs [DES] §4 and
`Dept/a6_snr/BRIDGE.md` Lemma BR.** Constants $c_1=1/576$, $c_2=10^{-5}$. $n_B(s,A,L)$ is the least integer $\ge3$
with $(C_q\sqrt N+1)(1+A\log N)\le c_2N/L^4$ for all $N\ge n_B$. Let the rows be i.i.d. with $2\le p\le n^A$, every
$\operatorname{Var}(x_j)\in(0,\infty)$, $n\ge\max\{3,n_B\}$, $1\le M\le\sqrt n/\log n$, $q=q_n(M)$, A2, and the
inequalities of A4 and A5 on sets of at most $q$ predictors at this $n$. There is an event
$\mathcal E^+_{\rm des}(q)=\mathcal E_1\cap\mathcal E_2(q)\cap\mathcal E_0$, a function of $x_1,\dots,x_n$ only, with
$$P^*\big(\mathcal E^+_{\rm des}(q)^c\big)\le5p\,e^{-c_2n/L^4}\qquad\text{((P}^+\text{); it uses }s_0\le q,\ \text{which holds under A2).}$$
On it:
- (i) $\tfrac12\le\hat s_j^2/\operatorname{Var}(x_j)\le2$ for every $j$; no column is constant in the sample, so
  $p_{\rm ret}=p\ge2$; and $\theta^*_j=\hat s_j\beta^*_j\ne0$ iff $\beta^*_j\ne0$.
- (iii) $\lambda_{\min}(X_T^\top X_T)\ge g_0:=c_\psi/8$ for $1\le|T|\le q$.
- (iv)′ under A6, in units of $\sigma_*^2$: $\|\mu\|^2\le nM_E\sigma_*^2$ with $M_E:=2\bar\kappa$, and
  $\|\theta^*\|^2\le nM_C\sigma_*^2$ with $M_C:=16\bar\kappa/c_\psi$. These are the interfaces (E; $M_E$) and (C; $M_C$)
  of [D12] for the unit-noise problem.
- (v)(W) for every real $t\le M\log n$: the interface (ND; $c_D,m_n(t)$) of [D12], with $c_D:=g_0/(1+g_0)$.

**(I-4) The fixed-design core and the transfer: [D12] D.0–D.5.** Unit noise ($\sigma_*^2=1$), $\kappa_0=\tfrac12$,
interface constants $(M,M',c_D)$, raw sparsity $k=|\operatorname{supp}\beta^*|$. There are $C_X>0$, $M_0^{(k)}\ge16$ and
$n_0^{(k)}$, **depending only on $(k,A,M,M',c_D)$** and not on the law of the data ([D12] D.4, "Dependence of
constants"), such that for $n\ge n_0^{(k)}$ and $M_0^{(k)}\log n\le t\le\sqrt n$ items (a)–(e) hold. Notation of
[D12] D.0 for a draw $(S,\theta,v)$: $\hat\mu=X_S\theta$; $u=b-\beta^*$ with $b_j=\theta_j/\hat s_j$, so
$\operatorname{supp}u\subseteq S\cup\operatorname{supp}\beta^*$; $\bar\varepsilon$ is the sample mean of the noise.
- (a) *Design event.* $G_t:=\{p_{\rm ret}\ge2\}\cap(E;M)\cap(C;M')\cap(ND;c_D,m_n(t))$ is a function of the design.
- (b) *Core* ([D12] D.4 Step 1; Lemma X given the design, with A1). With
  $$B_X:=\{\|\hat\mu-\mu\|^2>C_Xt\}\cup\{|v-1|>C_X\sqrt{t/n}\}\cup\{|S|>s_0^{\rm ret}+\lceil32t/\log n\rceil\},\qquad\mathcal H_t:=\{\Pi(B_X\mid D_n)\le e^{-t/2}\},$$
  $P^*(G_t\cap\mathcal H_t^c)\le2e^{-t/2}$. ($\mathcal H_t$ is taken to fail on $G_t^c$ and on $\{y\text{ constant}\}$, as in
  [PD] Lemma D-3.1.)
- (c) *Transfer* ([D12] D.1). $d_1:=\min\{p,\,2k+\lceil32t/\log n\rceil\}$ is deterministic. There is a design event
  $\mathcal T_{1,t}$ with $P^*(\mathcal T_{1,t}^c)\le e^{-t}$ and a remainder $\eta_n^2(d_1,e^{-t})\le C_Tt/n$,
  $C_T:=4[34(A+7)+8]$.
- (d) *Intercept* ([D12] D.2). $\mathcal I_t:=\{\bar\varepsilon^2\le2t/n\}$, $P^*(\mathcal I_t^c)\le2e^{-t}$.
- (e) *Pointwise bound* ([D12] (D.3)). On $\mathcal T_{1,t}$, for every triple $(S,\theta,v)$ with $v>0$ and
  $|\operatorname{supp}u|\le d_1$:
  $$d_H^2(f,f^*)\le(v-1)^2+\tfrac12\big\{\bar\varepsilon^2+\|\hat\mu-\mu\|^2/n\big\}+\eta_n^2(d_1,e^{-t}).$$

Put $C^{(k)}:=(C_X^2+C_X/2+1+C_T)^{1/2}\ge1$ ([D12] D.4 Step 2) and
$\mathcal G:=G_t\cap\mathcal T_{1,t}\cap\mathcal I_t\cap\mathcal H_t$. The number 33 used below is absolute ([D12] D.4
Step 2(a) and D.5).

**(I-5) [PD] Lemma D-3.1, parts (a), (b), and, as cross-checks, (c2), (c3).** With the master constants of C.2 and the
unit-noise problem:
(a) on $\mathcal E^+_{\rm des}$, $p_{\rm ret}=p\ge2$ and the retained support is $\operatorname{supp}\beta^*$;
(b) under A1, $P^*(\mathcal N)=0$ for $\mathcal N:=\{y\text{ constant}\}$;
(c2) for $n\ge n_0^{\rm A}$ and $M_{0\star}\log n\le t\le\sqrt n$, on $(\mathcal G\cap\mathcal E^+_{\rm des})\setminus\mathcal N$
the posterior is defined and
$$\Pi(\mathrm{Bad}_t\mid D_n)\le e^{-c_\star t},\qquad\mathrm{Bad}_t:=\Big\{d_H(f,f^*)>C_\star\sqrt{t/n}\ \ \text{or}\ \ |S|>s_0^{\rm ret}+C'_\star\,t/\log n\Big\};\tag{C.2}$$
(c3) $P^*(\mathcal G^c\cup\mathcal E^{+c}_{\rm des})\le3e^{-c_\star t}+P^*(G_t^c\cup\mathcal E^{+c}_{\rm des})$.
*(c2) is the bound of Lemma C.3a below, in [PD]'s wording: the size clause is in it. [PD] drops the clause only
afterwards, in §6 Step 3. This file proves the bound from (I-4) (Lemma C.3a) and the count in C.4 Step 5; (c2) and
(c3) are cited as cross-checks, not as premises.*
[PD] writes "$s_0$" in $\mathrm{Bad}_t$. (c2) is a statement on $\mathcal E^+_{\rm des}$, where
$s_0^{\rm ret}=|\operatorname{supp}\beta^*|$ by (a), so it does not depend on which of the two is meant.

**(I-6) [PD] §6 Step 4.** For $n\ge n_0(M)$ and $t\le M\log n$, the hypotheses of (I-3) hold with $q=q_n(M)$, and on
$\mathcal E^+_{\rm des}(q_n(M))$ the four interfaces of $G_t$ hold with $(M,M',c_D)=(M_E,M_C,c_D)$. So
$G_t^c\subseteq\mathcal E^+_{\rm des}(q_n(M))^c$ and
$P^*(\mathcal E^+_{\rm des}(q_n(M))^c)\le5n^Ae^{-c_2n/L^4}$.

**(I-7) Candidate problem: [PM] Lemma R-M1(a)–(d).** Quoted in C.7.

### C.2 Constants, and what they depend on

This is [PD] §3.3 with one constant added. Evaluate (I-4) at $M=M_E=2\bar\kappa$, $M'=M_C=16\bar\kappa/c_\psi$,
$c_D=g_0/(1+g_0)$, $g_0=c_\psi/8$, for each $k\in\{0,\dots,s\}$, and put
$$c_\star:=\tfrac12,\qquad C_\star:=\max_{0\le k\le s}C^{(k)}\ (\ge1),\qquad C'_\star:=33,\qquad M_{0\star}:=\max_{0\le k\le s}M_0^{(k)}\ (\ge16),\qquad n_{0\star}:=\max_{0\le k\le s}n_0^{(k)} .$$
(The choice $C'_\star=33$ is one of the choices [PD] §3.3 allows: it asks only $C'_\star\ge33$.) The constants of the
theorem are
$$\boxed{\ c_H:=\frac{c_\star}{2C_\star^2}=\frac1{4C_\star^2},\qquad M_0:=\max\{1,\ C_\star^2M_{0\star}\},\qquad C_1:=\frac{C'_\star}{C_\star^2}=\frac{33}{C_\star^2}\ }$$
and the threshold is that of [PD] §3.3, unchanged:
$$n_0^{\rm A}:=\max\{n_{0\star},\,3,\,2s,\,n_B(s,A,L),\,\lceil6^{1/c_H}\rceil,\,n_R(A,L,c_H)\},\qquad n_0(M):=\max\{n_0^{\rm A},\ n_{C_qM+1},\ n_M\},$$
where $n_R(A,L,c)$ is the least integer $\ge3$ with $10N^A\exp(-c_2N/L^4+c\sqrt N)\le1$ for all $N\ge n_R$ (finite:
the exponent is $-c_2N/L^4+O(\sqrt N)$), and $n_{C_qM+1}$ is the larger of the A4 and A5 onsets at $c=C_qM+1$.

**Lemma C.2 (dependence).** $c_H$, $M_0$ and $C_1$ are functions of $(s,A,c_\psi,\bar\kappa)$ only. $n_0^{\rm A}$ is a
function of $(s,A,L,c_\psi,\bar\kappa)$ only. $n_0(M)$ depends, beyond these, on $M$ and on the sequence of laws through
$n_{C_qM+1}$ only.

*Proof.* By (I-4), $C^{(k)}$, $M_0^{(k)}$, $n_0^{(k)}$ are functions of $(k,A,M,M',c_D)$. Here $M=2\bar\kappa$,
$M'=16\bar\kappa/c_\psi$ and $c_D=(c_\psi/8)/(1+c_\psi/8)$ are functions of $(c_\psi,\bar\kappa)$, and the maxima are over
$k\le s$. So $C_\star$, $M_{0\star}$, $n_{0\star}$ are functions of $(s,A,c_\psi,\bar\kappa)$, and so are $c_H$, $M_0$, $C_1$.
$L$ enters only $n_B$ and $n_R$. ∎

So the three constants depend only on $(s,A,L,c_\psi,\bar\kappa)$, as the existential clause of §1.2 says, and $C_1$
(like $c_H$ and $M_0$) can be taken free of $L$: this is the sentence after display (1).

**Arithmetic used below.** For $M\ge M_0$ and $t:=M\log n/C_\star^2$:
$$C_\star\sqrt{t/n}=\sqrt{M\log n/n}=\epsilon_n,\qquad C'_\star\,\frac t{\log n}=\frac{33}{C_\star^2}M=C_1M,\qquad e^{-c_\star t}=\exp\Big(-\frac{M\log n}{2C_\star^2}\Big)=n^{-2c_HM}.\tag{C.3}$$

### C.3 Lemma C.3: the retained and the population support

**Lemma C.3.** For every data set and every real $x$: $S_0^{\rm ret}\subseteq S_0$, hence $s_0^{\rm ret}\le s_0$ and
$$\{S:\ |S|>s_0+x\}\ \subseteq\ \{S:\ |S|>s_0^{\rm ret}+x\}.$$
If no predictor of $S_0$ is constant in the sample, in particular on $\mathcal E_1$ (hence on $\mathcal E^+_{\rm des}$),
then $S_0^{\rm ret}=S_0$ and the two sets are equal.

*Proof.* $S_0^{\rm ret}$ is by definition the set of retained $j$ with $\beta^*_j\ne0$, a subset of
$\operatorname{supp}\beta^*$. If $|S|>s_0+x$ then $|S|>s_0^{\rm ret}+x$. If every $j\in S_0$ is retained,
$S_0^{\rm ret}=S_0$; on $\mathcal E_1$ every column is retained ((I-3)(i)). ∎

Consequence: with $\mathrm{Bad}_t$ of (C.2) and the arithmetic (C.3), for every data set with a defined posterior,
in the unit-noise problem,
$$B_n\ \subseteq\ \mathrm{Bad}_t\quad\text{at }t=M\log n/C_\star^2,\qquad\text{with equality when }S_0^{\rm ret}=S_0 .\tag{C.4}$$
So the size clause of the theorem, which is centred at the population $s_0$, is never larger than the clause the
pinned proof bounds, and the two coincide on the design event.

### C.3a Lemma C.3a: the joint bound on the good event, written out

**Lemma C.3a.** Unit-noise problem; constants of C.2; $M\ge M_0$, $n\ge n_0(M)$, $t=M\log n/C_\star^2$. On every data
set in $\mathcal G\setminus\mathcal N$ with $p_{\rm ret}\ge2$:
$$\mathrm{Bad}_t\subseteq B_X,\qquad\text{hence}\qquad\Pi(B_n\mid D_n)\le\Pi(\mathrm{Bad}_t\mid D_n)\le\Pi(B_X\mid D_n)\le e^{-t/2}=n^{-2c_HM}.$$

*Proof.* Let $k=|\operatorname{supp}\beta^*|\le s$. The range of (I-4) holds: $t\ge M_{0\star}\log n\ge M_0^{(k)}\log n$,
$t\le\sqrt n$, $n\ge n_{0\star}\ge n_0^{(k)}$ (C.4 Step 2 gives the two bounds on $t$). Take a draw $(S,\theta,v)$
outside $B_X$, on a data set in $\mathcal T_{1,t}\cap\mathcal I_t$.
- *Size.* $|S|\le s_0^{\rm ret}+\lceil32t/\log n\rceil\le s_0^{\rm ret}+32t/\log n+1\le s_0^{\rm ret}+33\,t/\log n$, because
  $t/\log n\ge M_{0\star}\ge1$. The rounding is why the constant is 33 and not 32.
- *Sparsity of the difference.* $\operatorname{supp}u\subseteq S\cup\operatorname{supp}\beta^*$ and
  $s_0^{\rm ret}\le k$ (Lemma C.3), so $|\operatorname{supp}u|\le|S|+k\le2k+\lceil32t/\log n\rceil$; also
  $|\operatorname{supp}u|\le p$. So $|\operatorname{supp}u|\le d_1$. This uses the integer bound, before 32 is relaxed
  to 33.
- *Distance.* By (I-4)(e), then $|v-1|\le C_X\sqrt{t/n}$, $\|\hat\mu-\mu\|^2\le C_Xt$ (outside $B_X$),
  $\bar\varepsilon^2\le2t/n$ (on $\mathcal I_t$) and $\eta_n^2\le C_Tt/n$:
  $$d_H^2(f,f^*)\le C_X^2\frac tn+\frac12\Big(\frac{2t}n+\frac{C_Xt}n\Big)+C_T\frac tn=\big(C^{(k)}\big)^2\frac tn\le C_\star^2\frac tn .$$

So the draw is outside $\mathrm{Bad}_t$ (recall $C'_\star=33$). Hence $\mathrm{Bad}_t\subseteq B_X$ on
$\mathcal T_{1,t}\cap\mathcal I_t$. On $\mathcal H_t$ (off $\mathcal N$, with $p_{\rm ret}\ge2$, the posterior is defined)
$\Pi(B_X\mid D_n)\le e^{-t/2}$. $B_n\subseteq\mathrm{Bad}_t$ is (C.4), and $e^{-t/2}=n^{-2c_HM}$ is (C.3). ∎

*Cross-check.* On $(\mathcal G\cap\mathcal E^+_{\rm des})\setminus\mathcal N$ this is [PD] Lemma D-3.1(c2), display (C.2).
The size clause is what makes the distance bound available: without $|S|\le s_0^{\rm ret}+\lceil32t/\log n\rceil$ the
difference $u$ need not be sparse, and the transfer (I-4)(c), (e) does not apply.

### C.4 Proof of Theorem 1

Assume A1–A6 with constants $(s,A,L,c_\psi,\bar\kappa)$. Let $c_H$, $M_0$, $C_1$, $n_0(M)$ be as in C.2. Fix
$M\ge M_0$ and $n\ge n_0(M)$, and put $t:=M\log n/C_\star^2$ and $q_n:=q_n(M)$. We show $P^*(\mathfrak F_n)\le n^{-c_HM}$.

**Step 0 (what holds at this $n$).** $n\ge3$ and $n\ge2s$. $M\ge M_0\ge1$. By (I-2), since $n\ge n_{C_qM+1}$, the
inequalities of A4 and A5 hold on sets of at most $q_n$ predictors; since $n\ge n_M$, $M\log n\le\sqrt n$.

**Step 1 (scale; unchanged from [PD] §6 Step 1 except for the event).** Apply (I-1) with $(a,\sigma)=(\alpha^*,\sigma_*)$,
which are deterministic. For a data set with a defined posterior, take $B=[0,\epsilon_n]$ and
$\mathcal S=\{S:|S|\le s_0+C_1M\}$ in item 4:
$$\Pi\big(d_H(f,f^*)\le\epsilon_n,\ |S|\le s_0+C_1M\mid x,y\big)=\Pi\big(d_H(f,\tilde f^*)\le\epsilon_n,\ |S|\le s_0+C_1M\mid x,\tilde y\big).$$
The event $B_n$ is the complement of the event on the left, and a posterior is a probability, so
$\Pi(B_n\mid x,y)=\Pi(\tilde B_n\mid x,\tilde y)$, where $\tilde B_n$ is $B_n$ written with $\tilde f^*$. The number $s_0$ is
the same in both problems, because $\operatorname{supp}\tilde\beta=\operatorname{supp}\beta^*$ (item 5). A data set has a
defined posterior for $(x,y)$ iff it has one for $(x,\tilde y)$: $p_{\rm ret}$ depends on $x$ only and $\tilde y$ is
constant iff $y$ is. So $\mathfrak F_n$ is the same set of data sets in both problems. By item 5 the transformed
problem satisfies A1–A6 with the same constants and the same onsets, with $\tilde\alpha=0$, $\tilde\sigma=1$. *From
here on $\alpha^*=0$ and $\sigma_*=1$.*

**Step 2 (the level).** $t\ge M_{0\star}\log n$, because $M\ge M_0\ge C_\star^2M_{0\star}$. $t\le M\log n\le\sqrt n$,
because $C_\star\ge1$ and by Step 0. And $n\ge n_0^{\rm A}\ge n_{0\star}$. So (I-4) applies at $(n,t)$ for every raw
sparsity $k\le s$, and so does (I-5).

**Step 3 (the event; this replaces [PD] §6 Step 3).** By (C.3) and (C.4), at this $t$ and for every data set with a
defined posterior,
$$B_n\subseteq\mathrm{Bad}_t,\qquad\text{so}\qquad\Pi(B_n\mid D_n)\le\Pi(\mathrm{Bad}_t\mid D_n),$$
with equality on $\mathcal E^+_{\rm des}$. Nothing is dropped: both clauses of $\mathrm{Bad}_t$ are kept. ([PD] Step 3
used instead the inclusion $\{d_H>\epsilon_n\}\subseteq\mathrm{Bad}_t$.)

**Step 4 (design event; [PD] §6 Step 4 unchanged, written out).** Put $\mathcal E^+:=\mathcal E^+_{\rm des}(q_n)$. The
hypotheses of (I-3) hold at this $n$: i.i.d. rows (A1); $2\le p\le n^A$ (A3); $n\ge\max\{3,n_B\}$;
$1\le M\le\sqrt n/\log n$; the inequalities of A4 and A5 on sets of at most $q_n$ predictors (Step 0); and
$s_0\le q_n$, because $s_0\le p$ and $s_0\le s<C_q\le C_qM\log n$ (A2). So
$$P^*(\mathcal E^{+c})\le(4p+1)e^{-c_1n/L^4}+e^{-c_2n/L^4}\le5p\,e^{-c_2n/L^4}\le5n^Ae^{-c_2n/L^4}.$$
On $\mathcal E^+$, in the unit-noise coordinates, with $\mu$ the centred true signal and $\theta^*_j=\hat s_j\beta^*_j$ (so
$\mu=X_{S_0}\theta^*_{S_0}$):
- every column is retained, so $p_{\rm ret}=p\ge2$, $S_0^{\rm ret}=S_0$, and $s_0\le K$ because $n\ge2s$ ((I-3)(i));
- $\|\mu\|^2\le2(n-1)\bar\kappa\le nM_E$ (A6 and the signal event $\mathcal E_0$; (I-3)(iv)′): this is (E; $M_E$);
- $\lambda_{\min}(X_T^\top X_T)\ge g_0$ for $1\le|T|\le q_n$ (A5; (I-3)(iii)). If $S_0\ne\emptyset$, taking $T=S_0$,
  $\|\theta^*\|^2\le\|\mu\|^2/g_0\le nM_C$; if $S_0=\emptyset$, $\theta^*=0$ and $\mu=0$. This is (C; $M_C$);
- for the cutoff $m_n(t)$ of [D12], $\min\{p,s_0+m_n(t)\}\le q_n$ because $t\le M\log n$ ((I-3)(v)(W)). So every union
  $S_0\cup J\subseteq[p]$ that (ND) involves lies in the Gram window, where $D_{S_0\cup J}/D_{S_0}\ge[c_D(n+1)]^{|J|}$
  ([DES] (v)(DG)); averaging the inverse square roots over $J$ of each size gives (ND; $c_D,m_n(t)$). The window is
  clipped at $p$: nothing requires $s_0+m_n(t)\le p$.

Hence $\mathcal E^+\subseteq G_t$, that is $G_t^c\subseteq\mathcal E^{+c}$ ((I-6)). A1 (i.i.d. rows), A2, A3, A4, A5 and A6
enter here.

**Step 5 (collect; this replaces the first half of [PD] §6 Step 5).** Let $\mathcal G$ be the good event of (I-4) at
this $(n,t)$ and $\mathcal N=\{y\text{ constant}\}$.

*Inclusion.* Take a data set in $(\mathcal G\cap\mathcal E^+)\setminus\mathcal N$. On $\mathcal E^+$, $p_{\rm ret}=p\ge2$;
off $\mathcal N$ the response is not constant. So the posterior is defined, and by Lemma C.3a
$$\Pi(B_n\mid D_n)\le e^{-t/2}=n^{-2c_HM}\le n^{-c_HM}.$$
(On $\mathcal E^+$ the first inclusion of Lemma C.3a is an equality, $B_n=\mathrm{Bad}_t$, by Lemma C.3: this is the
"identity of events on $\mathcal E^+_{\rm des}$" of the signed sketch. Cross-check: (I-5)(c2).) So the data set is not
in $\mathfrak F_n$. Hence
$$\mathfrak F_n\ \subseteq\ F_n^+\ \subseteq\ \mathcal G^c\cup\mathcal E^{+c}\cup\mathcal N,\qquad
F_n^+:=\{p_{\rm ret}<p\}\cup\mathcal N\cup\big\{p_{\rm ret}=p,\ y\text{ not constant},\ \Pi(B_n\mid D_n)>n^{-c_HM}\big\}.\tag{C.5}$$
$F_n^+$ is the failure event under the larger convention of [PD] §5, which charges every data set with a dropped
column. It contains $\mathfrak F_n$: a data set with no defined posterior has $p_{\rm ret}<2\le p$ or a constant
response, and a data set with $2\le p_{\rm ret}<p$ is in $F_n^+$ whatever its posterior. And
$\{p_{\rm ret}<p\}\subseteq\mathcal E_1^c\subseteq\mathcal E^{+c}$ by (I-5)(a). The proof therefore charges the data sets
with $2\le p_{\rm ret}<p$ as failures, although the theorem does not require it.

*Probability, counted once.* Since $G_t^c\subseteq\mathcal E^{+c}$ (Step 4),
$$\mathcal G^c\cup\mathcal E^{+c}=\mathcal E^{+c}\cup\mathcal T_{1,t}^c\cup\mathcal I_t^c\cup(G_t\cap\mathcal H_t^c),$$
so by the union bound, (I-4)(b)–(d), (I-5)(b) and Step 4,
$$P^*(\mathfrak F_n)\le P^*(\mathcal E^{+c})+e^{-t}+2e^{-t}+2e^{-t/2}+P^*(\mathcal N)\le5n^Ae^{-c_2n/L^4}+3e^{-t/2}=3n^{-2c_HM}+5n^Ae^{-c_2n/L^4}.$$
Here $3e^{-t}\le e^{-t/2}$ because $t\ge M_{0\star}\log n\ge16>2\log3$. No independence between the events is used, and
the design failure is counted once. (Cross-check: (I-5)(c3).)
- ($\alpha$) $3n^{-2c_HM}\le\tfrac12n^{-c_HM}$ iff $n^{c_HM}\ge6$; this holds because $M\ge1$ and
  $n\ge\lceil6^{1/c_H}\rceil$.
- ($\beta$) $M\log n\le\sqrt n$ gives $n^{-c_HM}\ge e^{-c_H\sqrt n}$; and $n\ge n_R(A,L,c_H)$ gives
  $10n^Ae^{-c_2n/L^4}\le e^{-c_H\sqrt n}$. So $5n^Ae^{-c_2n/L^4}\le\tfrac12n^{-c_HM}$.

Therefore $P^*(\mathfrak F_n)\le n^{-c_HM}$, which is display (1). The constants are those of C.2: fixed, depending
only on $(s,A,L,c_\psi,\bar\kappa)$, with $C_1>0$ and $M_0\ge1$; by Lemma C.2, $C_1$ depends on $(s,A,c_\psi,\bar\kappa)$
only; and $n_0(M)$ depends only on $M$, the constants and $n_{C_qM+1}$. ∎

**Uniformity (a remark; not claimed in the statement).** As in [PD], the bound holds at each $n\ge n_0(M)$ for every
law that satisfies A1–A6 at that $n$ with the given constants and the inequalities of A4–A5 on $q_n(M)$.

### C.5 Note 3 (the two parts separately; the old statement)

For every data set with a defined posterior, $\{d_H(f,f^*)>\epsilon_n\}\subseteq B_n$ and
$\{|S|>s_0+C_1M\}\subseteq B_n$, so each has posterior probability at most $\Pi(B_n\mid D_n)$. Hence the failure event
of each part is contained in $\mathfrak F_n$, and each part holds with the same $c_H$, $M_0$, $n_0(M)$ and the same
exceptional set. The first part is the statement of [LS] v1.1. ∎

### C.6 Note 5 (uniqueness of the sparse representation)

**Lemma C.6.** Assume A1 holds for a law of $(x,y)$ with two triples $(\alpha,\beta,\sigma)$ and
$(\alpha',\beta',\sigma')$, each with at most $s$ nonzero coefficients. Assume that every predictor has positive finite
variance and that, at this $n$, $\lambda_{\min}\{\operatorname{Corr}(x_T)\}>0$ for every nonempty $T$ with $|T|\le2s$.
Then $(\alpha,\beta,\sigma)=(\alpha',\beta',\sigma')$. Under A2, A4 (first sentence) and A5 the eigenvalue condition holds
for every $n\ge n_0(M)$, $M\ge1$.

*Proof.* In both representations the noise is centred and independent of $x$, and $x^\top\beta$, $x^\top\beta'$ have
finite variance (finitely many predictors with finite variance). So
$E[y\mid x]=\alpha+x^\top\beta=\alpha'+x^\top\beta'$ almost surely. Put $\delta:=\beta-\beta'$ and
$T:=\operatorname{supp}\delta$, $|T|\le2s$. Then $x_T^\top\delta_T$ is almost surely constant, so with
$w_j:=\operatorname{sd}(x_j)\delta_j$,
$$0=\operatorname{Var}(x_T^\top\delta_T)=w^\top\operatorname{Corr}(x_T)\,w\ \ge\ \lambda_{\min}\{\operatorname{Corr}(x_T)\}\,\|w\|^2 .$$
If $T\ne\emptyset$ this forces $w=0$, hence $\delta=0$ (the standard deviations are positive): a contradiction. So
$T=\emptyset$, $\beta=\beta'$, then $\alpha=\alpha'$, and $\sigma^2=\operatorname{Var}(y-\alpha-x^\top\beta)=\sigma'^2$.
For the last sentence: $C_q=2(s(A+2)+4)/\log2>2s$, $M\ge1$ and $\log n\ge1$ give $2s\le(C_qM+1)\log n$, and for
$n\ge n_0(M)\ge n_{C_qM+1}$ A5 gives $\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge c_\psi/n>0$ on such $T$. ∎

So for $n\ge n_0(M)$ the number $s_0$ in display (1) is a feature of the law of $(x,y)$, as note 5 says. This holds
even when the covariance matrix of all $p$ predictors is singular: only sets of at most $2s$ predictors enter. (Without A5
the vector $\beta^*$ in A1 need not be unique; $s_0$ is then read for the triple that A1 names. The proof of C.4
never uses uniqueness.)

### C.7 Proof of Corollary 2(i)

Let $\mathcal C=\mathcal C_n$ be fixed before the data are seen, $2\le|\mathcal C|\le n^A$. Assume A9′, A10 and the
candidate forms of A4–A6. Put $p':=|\mathcal C|$, $x':=x_{\mathcal C}$,
$(\alpha',\beta',\sigma'^2):=(\alpha_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C})$.

1. *The target is well defined.* A9′ asks that $\operatorname{Var}(x_{\mathcal C})$ be nonsingular. Then the minimiser
   $(\alpha_{\mathcal C},\beta^{\mathcal C})$ of $E(y-\alpha-x_{\mathcal C}^\top b)^2$ is unique: if $(\alpha,b)$ and
   $(\alpha',b')$ both minimise, the two fitted values are the same projection of $y$, so
   $x_{\mathcal C}^\top(b-b')$ is almost surely constant, $(b-b')^\top\operatorname{Var}(x_{\mathcal C})(b-b')=0$, hence $b=b'$ and
   then $\alpha=\alpha'$. So
   $S_0^{\mathcal C}=\operatorname{supp}\beta^{\mathcal C}$ and the centre $|S_0^{\mathcal C}|$ of the size clause of (2) are
   well defined.
2. *The candidate problem is an instance of the setting of Theorem 1* ((I-7) = [PM] §8.1, Lemma R-M1).
   (a) Under A9′ the pairs $(x'_i,y_i)$ are i.i.d. copies of $(x',y)$ with $y=\alpha'+x'^\top\beta'+\varepsilon'$,
   $\varepsilon'=\varepsilon_{\mathcal C}\sim N(0,\sigma'^2)$ independent of $x'$, $\sigma'^2>0$: this is A1 for $(x',y)$.
   (b) Its true joint law is $f_0$, its support is $S_0^{\mathcal C}$. (c) A10 is A2 for it with $s:=s_{\mathcal C}$, and
   $2\le p'\le n^A$ is A3. (d) $\Pi(\cdot\mid D_n^{\mathcal C})$ is, data set by data set, the posterior of §1.1 computed
   from the data $(x'_i,y_i)_{i\le n}$ with $p'$ in place of $p$, with the same retention and failure conventions; every
   posterior quantity in (2) is a function of $D_n^{\mathcal C}$ alone. So the event inside $P^*[\cdot]$ in (2) has the
   form $\{D_n^{\mathcal C}\in\mathcal B\}$, and its $P^*$-probability is its probability under the law of the candidate
   data.
3. *A4–A6 for the candidate problem* are hypotheses of the corollary: they are A4–A6 with
   $(x_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C})$ in place of $(x,\beta^*,\sigma_*^2)$.
4. *Apply Theorem 1* to the candidate problem, with constants $(s_{\mathcal C},A,L,c_\psi,\bar\kappa)$. Its $f^*$ is $f_0$,
   its $S_0$ is $S_0^{\mathcal C}$, its posterior is $\Pi(\cdot\mid D_n^{\mathcal C})$. Display (1) for it is display (2),
   with $c_H$, $M_0$, $C_1$ the constants of C.2 computed at $s_{\mathcal C}$ and $n_0(M)$ the threshold of C.2 with the
   candidate-problem onset $n_{C_qM+1}$, $C_q$ computed at $s_{\mathcal C}$. By Lemma C.2, $C_1$ depends on
   $(s_{\mathcal C},A,c_\psi,\bar\kappa)$ only. ∎

*Relation to Lemma D⁺ of the signed Corollary 3 (`Dept/cor3/COR3.md`, C.6).* Display (2), the hypotheses, $c_H$, $M_0$,
$n_0(M)$ and $C_1=C'_\star/C_\star^2$ are those of Lemma D⁺. The proof above uses the same pinned lines. The choice
$C'_\star=33$ made in C.2 is one of the values Lemma D⁺ allows.

### C.8 Note 8 (the almost-sure form, for the joint event)

Assume that all $D_n$, $n\ge1$, are defined on one probability space (for example the first $n$ rows of one i.i.d.
sequence; a triangular array needs such a coupling). Fix $M\ge M_0$ with $c_HM>1$. By C.4,
$$\sum_{n\ge n_0(M)}P^*(\mathfrak F_n)\le\sum_nn^{-c_HM}<\infty .$$
By the first Borel–Cantelli lemma (applied to measurable sets $\mathfrak F'_n\supseteq\mathfrak F_n$ with the same
bounds, which exist by C.0 and (C.5)), almost surely only finitely many $\mathfrak F_n$ occur. So, almost surely, for
all large $n$ the posterior is defined and
$$\Pi\big\{d_H(f,f^*)>\epsilon_n\ \ \text{or}\ \ |S|>s_0+C_1M\ \big|\ D_n\big\}\le n^{-c_HM}\longrightarrow0 .$$
This is note 8 for both parts. No coupling is assumed in Theorem 1 itself. ∎

### C.9 Where each assumption is used

| Assumption | Where in this proof | For what |
|---|---|---|
| **A1** i.i.d. rows | Step 4 through (I-3); (I-4) ($\mathcal T_{1,t}$) | concentration over the design |
| **A1** normal noise, independent of $x$ | Step 1 ((I-1) item 5); (I-4): [D12] D.2 ($\mathcal I_t$) and D.4 Step 1 (the core given the design); (I-5)(b) | scale reduction; exact Gaussian likelihood in the core; the noise mean; constant response is null |
| **A2** | C.2 (maxima over $k\le s$); Step 0 ($n\ge2s$); Step 4 ((I-3): $s_0\le q_n$, (v)(W)); C.6; **the centre $s_0$ of the size clause** | the reference model has at most $s$ predictors |
| **A3** | (I-4) (constants; the transfer remainder); Step 4 and Step 5 ($5p\,e^{-c_2n/L^4}\le5n^Ae^{-c_2n/L^4}$; $n_B$, $n_R$); $p\ge2$ in (I-5)(a) | counting models; design failure |
| **A4** | Step 0 ((I-2)); Step 4 ((I-3): probability of $\mathcal E_1$, $\mathcal E_2(q_n)$, $\mathcal E_0$); first sentence in C.6 and in the definitions | probability of the design event |
| **A5** | Step 0 ((I-2)); Step 4 ((I-3)(iii), then (v)(W) for (ND) and (iv)′ for (C)); C.6 | the Gram floor: the rate with a fixed prior **and the size clause** (D.3 shows the clause fails without a condition of this kind) |
| **A6** | Step 4 ((I-3)(iv)′: $M_E$, $M_C$); Step 1 (invariance) | energy and coefficient cost of the reference model |
| **A9′** | C.7 items 1, 2(a), 2(b) | candidate A1; uniqueness of $\beta^{\mathcal C}$, so of $S_0^{\mathcal C}$ |
| **A10** | C.7 item 2(c) | candidate A2 |
| candidate **A3–A6** | C.7 items 2(c), 3, 4 | as A3–A6 above, for the candidate problem |

Every assumption is used.

## D. The commentary of phase 1, proved (not part of the signed statement)

Notes 4 and 6 of §1.5 and §3.5–§3.6 of the phase-1 file are commentary. The brief asks for §3.5 to be line-checked and
for §3.6 to be kept and proved. Nothing in Part C depends on this part.

### D.1 Note 4: the values

With C.2: $C_1=33/C_\star^2$ and $c_H=1/(4C_\star^2)$, so $C_1=132\,c_H$, and $C_1\le33$ because $C_\star\ge1$. By Lemma
C.2 it depends on $(s,A,c_\psi,\bar\kappa)$ only (in Corollary 2(i), with $s_{\mathcal C}$ for $s$). $M_{0\star}\ge16$ gives
$M_0\ge16C_\star^2$, so $C_1M\ge C_1M_0\ge33\cdot16=528$ and $c_HM\ge c_HM_0\ge4$ at every admissible level. Note 4 is
correct as written. ∎

### D.2 Proposition S (phase-1 §3.5; note 6): a slack of order $M$ is necessary

**Lemma D.2 (deterministic; mass of the supersets of a model).** Take a data set with a defined posterior and no
predictor dropped ($p_{\rm ret}=p$). Let $S_\circ\subseteq[p]$ with $|S_\circ|=k_\circ$, and $j\ge1$ with
$k_\circ+j\le K=\min(p,\lfloor n/2\rfloor)$ and $p\ge2k_\circ+2j-3$. Then
$$\Pi\big(|S|\ge k_\circ+j\mid D_n\big)\ \ge\ 3^{-j}\,(n+1)^{-j/2}\ \Pi(S_\circ\mid D_n).$$

*Proof.* Notation of [T2] Part A. $S_\circ\in\Omega$, and for every $J\subseteq[p]\setminus S_\circ$ with $|J|=j$,
$T:=S_\circ\cup J\in\Omega$ (no column is dropped and $|T|\le K$). By [T2] Lemma A.2,
$$\frac{\Pi(T\mid D_n)}{\Pi(S_\circ\mid D_n)}=\frac{w(k_\circ+j)}{w(k_\circ)}\Big(\frac{D_{S_\circ}}{D_T}\Big)^{1/2}\Big(\frac{2b_0+Q_{S_\circ}}{2b_0+Q_T}\Big)^{\nu}\ \ge\ \frac{w(k_\circ+j)}{w(k_\circ)}\,(n+1)^{-j/2},$$
because $D_T/D_{S_\circ}\le(n+1)^{j}$ and $Q_T\le Q_{S_\circ}$ ([T2] Lemma A.4(d), (e), and the sentence after its
proof). The $\binom{p-k_\circ}j$ models $T$ are distinct and have size $k_\circ+j$. By [T2] Lemma A.5 (the ratio
$w(k+1)/w(k)=(k+1)/(2p-1-k)$, valid for $k\le p-1$),
$$\binom{p-k_\circ}j\frac{w(k_\circ+j)}{w(k_\circ)}=\prod_{i=0}^{j-1}\frac{p-k_\circ-i}{i+1}\cdot\frac{k_\circ+i+1}{2p-1-k_\circ-i}\ \ge\ \prod_{i=0}^{j-1}\frac{p-k_\circ-i}{2p-1-k_\circ-i}\ \ge\ 3^{-j}.$$
The first inequality uses $(k_\circ+i+1)/(i+1)\ge1$. The second: $3(p-k_\circ-i)\ge2p-1-k_\circ-i$ iff
$p\ge2k_\circ+2i-1$, which holds for $i\le j-1$ because $p\ge2k_\circ+2j-3$; and every numerator is at least 1 because
$k_\circ+j\le p$. Summing over $J$ gives the claim. ∎

**Proposition S.** Fix $s\ge1$, $A\ge1$, $L\ge1$, $c_\psi>0$, $\bar\kappa>0$. Let $c_H>0$, $M_0$ and $C_1>0$ be numbers
such that display (1) holds, for every fixed $M\ge M_0$ and all large $n$, for every sequence of laws that satisfies
A1–A6 with these constants. Then $C_1\ge2c_H$. More precisely, there is one sequence of laws, satisfying A1–A6 and the
hypotheses of Theorem 2(b), with $p\to\infty$, such that for every $M\ge M_0$ with $\lfloor C_1M\rfloor+1<2c_HM$,
$$P^*\Big[\Pi\big\{|S|>s_0+C_1M\mid D_n\big\}>n^{-c_HM}\Big]\longrightarrow1 .$$

*Proof.* **The sequence.** $p=n$; $x\sim N_p(0,I_p)$; $\alpha^*=0$, $\sigma_*=1$, $\beta^*=b\,e_1$ with
$b:=\min\{1,\sqrt{\bar\kappa}\}$. Then: A1 holds; $s_0=1\le s$ (A2); $2\le p\le n^A$ for $n\ge2$ (A3);
$w^\top\zeta\sim N(0,\|w\|^2)$, so the inequality of A4 holds with equality for $L=1$, hence for the given $L\ge1$, for
every $w$ and every $n$; $\operatorname{Corr}(x_T)=I$, so $n\lambda_{\min}=n\ge c_\psi$ for $n\ge c_\psi$ (A5);
$\operatorname{Var}(x^\top\beta^*)=b^2\le\bar\kappa$ (A6). Also A7′(a) holds with $\varphi=1$, and
$b_{\min}=b$ is a fixed positive number. So Corollary 1 of Theorem 2 applies ([T2] §1.3, with note 8 of [T2] §1.4): there
are $C_E$ and $n_E'$ with
$$E^*\{1-\Pi(S_0\mid D_n)\}\le C_E\,r_n\qquad\text{for all }n\ge n_E',$$
the loss being 1 on data sets with no defined posterior. By Markov's inequality the event
$\mathcal A_n:=\{\text{the posterior is defined and }\Pi(S_0\mid D_n)\ge\tfrac12\}$ has $P^*(\mathcal A_n^c)\le2C_Er_n\to0$.
Almost surely no column is constant in the sample (each is a sample of $n\ge2$ independent normal variables), so
$p_{\rm ret}=p$.

**The bound.** Fix $M\ge M_0$ and put $j:=\lfloor C_1M\rfloor+1\ge1$. Since $|S|$ is an integer,
$\{|S|>s_0+C_1M\}=\{|S|\ge s_0+j\}$. For $n\ge2j+2$: $s_0+j=1+j\le\lfloor n/2\rfloor=K$ and $p=n\ge2+2j-3$. So Lemma D.2
(with $S_\circ=S_0$) gives, on $\mathcal A_n$ and almost surely,
$$\Pi\big(|S|>s_0+C_1M\mid D_n\big)\ \ge\ \tfrac12\,3^{-j}\,(n+1)^{-j/2}.$$
If $j<2c_HM$, put $\eta:=c_HM-j/2>0$. Then
$n^{c_HM}\cdot\tfrac12\,3^{-j}(n+1)^{-j/2}=\tfrac12\,3^{-j}\big(\tfrac n{n+1}\big)^{j/2}n^{\eta}\to\infty$, so for all large $n$
the right side exceeds $n^{-c_HM}$. Hence for all large $n$
$$P^*\Big[\Pi\big\{|S|>s_0+C_1M\mid D_n\big\}>n^{-c_HM}\Big]\ \ge\ P^*(\mathcal A_n)\ \longrightarrow1 .$$
This is the displayed limit. The event of display (1) contains the size event, so the left side of (1) also tends to
one, while its right side $n^{-c_HM}$ tends to zero: (1) fails for all large $n$ at this level.

**The constant.** If (1) holds on this sequence at every fixed $M\ge M_0$ for all large $n$, then by the last
paragraph $\lfloor C_1M\rfloor+1\ge2c_HM$ for every $M\ge M_0$. So $C_1M+1\ge2c_HM$, that is $C_1\ge2c_H-1/M$, for every
$M\ge M_0$; letting $M\to\infty$, $C_1\ge2c_H$. ∎

**Note 6, checked.** (i) If $C_1<2c_H$, then for every $M>\max\{M_0,1/(2c_H-C_1)\}$ we have
$\lfloor C_1M\rfloor+1\le C_1M+1<2c_HM$, so on the sequence above display (1) fails for every large enough level and
all large $n$. (ii) With "$|S|>s_0$" in place of the size clause, $j=1$, and the argument gives failure at every
level with $c_HM>\tfrac12$. Both sentences of note 6 are correct as written. (iii) The proof's constants have
$C_1/c_H=132$; the necessary ratio is 2; the sharp value is not known.

**Inputs of D.2, and their status.**
- *The posterior algebra:* [T2] Part A, Lemma A.2 (closed form), Lemma A.4(d), (e) (monotone $Q$; determinant ratio)
  and Lemma A.5 (prior ratio). Each is proved in full in `Dept/t2/THM2.md`. (Prover-A also wrote the Bayes-factor bound
  out: $Q_T\le Q_S$ because, in the variational formula of [T2] Lemma A.1, the minimiser on $S$ extended by zeros is
  feasible on $T$ with the same value; $D_T/D_S\le(n+1)^j$ by interlacing. It is the argument of Lemma A.4(d), (e).)
- *The selection input:* Corollary 1 of Theorem 2 ([T2] §1.3, with note 8 of §1.4), through the expectation bound of
  Theorem 2(b). (Prover-A used Theorem 2(b) directly: a fixed effect is above the threshold from some $n$ on. That is
  the content of Corollary 1.)
- *Both are signed.* Theorem 2 and Corollary 1, with the final proof `Dept/t2/THM2.md`, were signed by the owner and
  merged to main: `Theory_work/Wave3/HQ_DECISIONS.md` l.1181 (main), "Theorem 2 + Corollary 1 signed and merged";
  `Theory_work/Dept/LOG.md` l.980 (`dept/theory`), merge `c796ce64`. One bookkeeping point for the manager: the status
  line of `THM2.md` itself, and `Dept/t2/STATE.md` l.34, still read "awaiting the owner's signature". The file's content
  is the signed one (last commit `8483de43`).
- The conclusion of another theorem used as an input is taken as given (protocol, credibility rule). Part C does not
  use it.

*What was line-checked against the phase-1 sketch.* The Bayes-factor bound is [T2] Lemma A.2 with Lemma A.4(d), (e);
the prior identity and the bound $3^{-j}$ are as in the sketch, with the condition $p\ge2s_0+2j-3$; the input from
Theorem 2 is the expectation bound of Theorem 2(b) through Corollary 1. One correction of detail: the sketch said
"with probability tending to one" without a rate; the proof uses $P^*(\mathcal A_n^c)\le2C_Er_n$.

### D.3 Proposition C (phase-1 §3.6): with exactly collinear predictors, large models keep mass of order $n^{-1/2}$

**Hypotheses (all of them).** One sequence of laws, with no signal. For $n\ge3$: $p=n$; $x=(z,\dots,z)$ with $z\sim N(0,1)$ (all $p$ predictors are the same
variable); $\alpha^*=0$, $\beta^*=0$, $\sigma_*=1$, so $y=\varepsilon\sim N(0,1)$, independent of $z$.

**Proposition C.**
- **(i) Hypotheses.** For every $s\ge0$, $A\ge1$, $L\ge1$ and $\bar\kappa>0$, this sequence satisfies A1, A2, A3, A4 and
  A6, with $s_0=0$. It violates A5 for every $c_\psi>0$: for $c=2$ and every $n\ge3$ the set $T=\{1,2\}$ has
  $|T|\le c\log n$ and $\lambda_{\min}\{\operatorname{Corr}(x_T)\}=0$.
- **(ii) The posterior of the model size.** With probability one the posterior is defined. Let $r$ be the sample
  correlation of $z$ and $y$, and $\nu=0.01+n/2$. Then $r^2<1$, and for every integer $k$ with $1\le k\le\lfloor n/2\rfloor$,
  $$\frac{3^{-k}\,(n+1)^{-1/2}}{1+2n^{-1/2}(1-r^2)^{-\nu}}\ \le\ \Pi\big(|S|=k\mid D_n\big)\ \le\ \Big(\frac23\Big)^{k}n^{-1/2}\,(1-r^2)^{-\nu}.$$
- **(ii′) The same, in the simpler form of Prover-A.** With $U_n:=(1-r^2)^{-\nu}$: on the event $\{2U_n\le\sqrt n\}$,
  whose probability tends to one by (iii), for $1\le k\le\lfloor n/2\rfloor$
  $$\frac{3^{-k}}{2\sqrt{n+1}}\ \le\ \Pi\big(|S|=k\mid D_n\big)\ \le\ \Pi\big(|S|\ge k\mid D_n\big)\ \le\ \Pi\big(|S|\ge1\mid D_n\big)\ \le\ \frac{2U_n}{\sqrt n}.$$
  So every fixed model size $k\ge1$, and every upper tail $\{|S|\ge k\}$, has posterior probability of exact order
  $n^{-1/2}$ in probability.
- **(iii) The random factor is bounded in probability.** $E^*r^2=1/(n-1)$, and for every $\delta\in(0,1)$ and
  $n\ge2/\delta+1$: $P^*\big\{(1-r^2)^{-\nu}\le e^{2/\delta}\big\}\ge1-\delta$.
- **(iv) Consequence.** For every fixed integer $m\ge0$ and every fixed $\gamma>\tfrac12$,
  $$P^*\Big[\Pi\big(|S|>m\mid D_n\big)>n^{-\gamma}\Big]\longrightarrow1 .$$
  So on this sequence, whatever the constants $c_H>0$, $M_0$, $C_1$, display (1) fails for all large $n$ at every
  level $M\ge M_0$ with $c_HM>\tfrac12$; such levels exist. **Theorem 1 does not hold with A5 removed from its
  hypotheses**: the size clause fails.

*Proof.* **(i)** A1: the rows are i.i.d. and $y=0+x^\top0+\varepsilon$ with normal noise independent of $x$. A2:
$s_0=0\le s$. A3: $2\le n\le n^A$. A4: every predictor has variance 1, $\zeta_j=z$ for all $j$, and
$w^\top\zeta=(\sum_jw_j)z\sim N(0,(\sum_jw_j)^2)$ with $\operatorname{Var}(w^\top\zeta)=(\sum_jw_j)^2$, so
$E\exp(t\,w^\top\zeta)=\exp\{t^2\operatorname{Var}(w^\top\zeta)/2\}$ for every $w$ and $t$: the inequality holds with
$L=1$, hence with any $L\ge1$, at every $n$. A6: $\operatorname{Var}(x^\top\beta^*)=0$. A5: $2\le2\log n$ for $n\ge3$, and
$\operatorname{Corr}(x_{\{1,2\}})$ is the $2\times2$ matrix of ones, with eigenvalues 2 and 0; so
$n\lambda_{\min}=0<c_\psi$ at every $n\ge3$, and no $n_c$ exists for $c=2$.

**(ii)** *The data.* Almost surely the sample $z_1,\dots,z_n$ is not constant and neither is $y_1,\dots,y_n$. All
$p=n$ columns of the raw design equal the vector $(z_i)$, none is constant, so $p_{\rm ret}=p\ge2$ and the posterior
is defined; $K=\min(p,\lfloor n/2\rfloor)=\lfloor n/2\rfloor$ and $\Omega$ is the set of all $S\subseteq[p]$ with
$|S|\le K$. Every standardised column equals one vector $u:=Cz/\hat s_z$, $\|u\|^2=n-1$, and
$\|\tilde y\|^2=n-1$. Put $r:=u^\top\tilde y/(n-1)$, the sample correlation; $|r|\le1$ by the Cauchy–Schwarz inequality.

*Scores.* Notation of [T2] Lemma A.4: $f(\lambda)=\frac{(n+1)\lambda+1}{\lambda+1}$,
$h(\lambda)=\frac{n\lambda}{(n+1)\lambda+1}$, both increasing, $f<n+1$, $h<\frac n{n+1}$. Let $|S|=k\ge1$. Then
$X_S=u\mathbf 1_k^\top$, so $G_S=(n-1)\mathbf 1_k\mathbf 1_k^\top$ has the eigenvalue $k(n-1)$ once and $0$ with
multiplicity $k-1$, and $X_SX_S^\top=k\,uu^\top$ has the eigenvalue $k(n-1)$ on $u$ and $0$ on $u^\perp$. By [T2] Lemma
A.4(e) and (a), with $f(0)=1$ and $h(0)=0$:
$$D_S=f\big(k(n-1)\big)\in[n,\,n+1),\qquad Q_S=\tilde y^\top\tilde y-h\big(k(n-1)\big)\frac{(u^\top\tilde y)^2}{n-1}=(n-1)\big\{1-h\big(k(n-1)\big)\,r^2\big\}.$$
($f(k(n-1))\ge f(n-1)=\frac{(n+1)(n-1)+1}{n}=n$.) Since $0<h<1$: $(n-1)(1-r^2)\le Q_S\le n-1=Q_\emptyset$. Both $D_S$ and
$Q_S$ depend on $S$ only through $k$; write $D_k$, $Q_k$. *A model of any size $k\ge1$ pays one factor
$D_k^{-1/2}\approx n^{-1/2}$, not $k$ of them: this is the whole mechanism.*

*Ratios to the empty model.* By [T2] Lemma A.2, $\Pi(S\mid D_n)=\ell_0(S)/\sum_{T\in\Omega}\ell_0(T)$ with
$\ell_0(S)=w(|S|)D_S^{-1/2}(2b_0+Q_S)^{-\nu}$. Write $\ell_k$ for the common value at size $k$;
$\ell_0=w(0)(2b_0+n-1)^{-\nu}$. For $1\le k\le K$,
$$\rho_k:=\binom pk\frac{\ell_k}{\ell_0}=q_k\,D_k^{-1/2}\Big(\frac{2b_0+n-1}{2b_0+Q_k}\Big)^{\nu},\qquad q_k:=\binom pk\frac{w(k)}{w(0)}=\binom pk\Big/\binom{2p-1}k=\prod_{i=0}^{k-1}\frac{p-i}{2p-1-i}.$$
- *Prior factor.* $(p-i)/(2p-1-i)$ is decreasing in $i$, so each factor is at most $p/(2p-1)\le\tfrac23$ ($p\ge2$).
  Each factor is at least $\tfrac13$ iff $p\ge2i-1$, which holds for $i\le k-1$ because $p=n\ge2k$. So
  $3^{-k}\le q_k\le(2/3)^k$.
- *Lower bound.* $D_k<n+1$ and $Q_k\le n-1$ give $\rho_k\ge3^{-k}(n+1)^{-1/2}$.
- *Upper bound.* $D_k\ge n$; and $r^2<1$ almost surely (below), so $Q_k>0$ and, since $(a+x)/(a+y)\le x/y$ for
  $a\ge0$, $x\ge y>0$: $\frac{2b_0+n-1}{2b_0+Q_k}\le\frac{n-1}{Q_k}\le\frac1{1-r^2}$. So
  $\rho_k\le(2/3)^k\,n^{-1/2}(1-r^2)^{-\nu}$.

(Prover-A's notation: $a_{p,k}=q_k$, $R_{n,k}=\rho_k$, $Z_n=1+\sum_{j\ge1}\rho_j$, $U_n=(1-r^2)^{-\nu}$.)
The posterior probability of size $k$ is $\rho_k/(1+\sum_{j=1}^K\rho_j)$, and
$\sum_{j\ge1}\rho_j\le n^{-1/2}(1-r^2)^{-\nu}\sum_{j\ge1}(2/3)^j=2n^{-1/2}(1-r^2)^{-\nu}$. The lower bound of (ii) follows
from the lower bound on $\rho_k$ and this bound on the denominator; the upper bound of (ii) from the upper bound on
$\rho_k$ and denominator $\ge1$.

**(ii′)** $\Pi(|S|\ge1\mid D_n)=\sum_{j\ge1}\rho_j/(1+\sum_{j\ge1}\rho_j)\le\sum_{j\ge1}\rho_j\le2U_n/\sqrt n$. On
$\{2U_n\le\sqrt n\}$ the denominator $1+2n^{-1/2}U_n$ of the lower bound of (ii) is at most 2. For the probability:
by (iii), for every $\delta$ and all $n\ge\max\{2/\delta+1,4e^{4/\delta}\}$, $P^*\{2U_n\le\sqrt n\}\ge
P^*\{U_n\le e^{2/\delta}\}\ge1-\delta$.

**(iii)** Let $e_1,\dots,e_{n-1}$ be an orthonormal basis of $\{\mathbf 1\}^\perp\subset\mathbb R^n$ with
$e_1=u/\|u\|$; it can be chosen as a function of $z$ alone. Given $z$, the numbers $g_i:=e_i^\top y$ are i.i.d.
$N(0,1)$, because $y\sim N_n(0,I)$ is independent of $z$. Now $Cy=\sum_ig_ie_i$, so
$$r=\frac{u^\top Cy}{\|u\|\,\|Cy\|}=\frac{g_1}{(g_1^2+\dots+g_{n-1}^2)^{1/2}},\qquad r^2=\frac{g_1^2}{\sum_{i\le n-1}g_i^2}.$$
$n-1\ge2$, so $r^2<1$ almost surely. The $n-1$ ratios $g_i^2/\sum_lg_l^2$ are exchangeable and sum to 1, so each has
conditional expectation $1/(n-1)$: $E^*r^2=1/(n-1)$. Fix $\delta\in(0,1)$ and $n\ge2/\delta+1$. By Markov's inequality
$P^*\{r^2>\delta^{-1}/(n-1)\}\le\delta$. On the complement, $r^2\le\delta^{-1}/(n-1)\le\tfrac12$, so
$-\log(1-r^2)\le r^2/(1-r^2)\le2r^2\le2\delta^{-1}/(n-1)$ and
$$(1-r^2)^{-\nu}\le\exp\Big(\frac{2\nu}{\delta(n-1)}\Big)\le e^{2/\delta},\qquad\text{because }\nu=0.01+\tfrac n2\le n-1\text{ for }n\ge3 .$$

**(iv)** Fix $m\ge0$, $\gamma>\tfrac12$ and $\delta\in(0,1)$; put $k:=m+1$. For $n\ge\max\{3,2k,2/\delta+1\}$, by (ii)
and (iii), with probability at least $1-\delta$,
$$\Pi(|S|>m\mid D_n)\ \ge\ \Pi(|S|=k\mid D_n)\ \ge\ \frac{3^{-k}(n+1)^{-1/2}}{1+2e^{2/\delta}},$$
and the right side exceeds $n^{-\gamma}$ for all large $n$, because $\gamma>\tfrac12$. So
$\liminf_nP^*[\Pi(|S|>m\mid D_n)>n^{-\gamma}]\ge1-\delta$ for every $\delta$, which is the limit claimed.
For display (1): here $s_0=0$, so its event contains $\{|S|>C_1M\}=\{|S|>m\}$ with $m:=\lfloor C_1M\rfloor$. Take
$\gamma:=c_HM$. If $c_HM>\tfrac12$ the probability on the left of (1) tends to one, while the right side tends to
zero. Since $c_H>0$, every $M>\max\{M_0,1/(2c_H)\}$ is such a level, and Theorem 1 claims (1) at every fixed
$M\ge M_0$. So no constants make the conclusion of Theorem 1 true on this sequence, although A1–A4 and A6 hold. ∎

**Reading, and what is not claimed.**
- By (ii) and (iii), in this example every model size $k\ge1$ has posterior probability of exact order $n^{-1/2}$ in
  probability, for each fixed $k$: larger models are penalised by the prior factor $q_k\in[3^{-k},(2/3)^k]$ only, a
  constant. Under A5 the excess sizes beyond $s_0+C_1M$ have posterior probability at most $n^{-c_HM}$, with
  $c_HM\ge4$ (Theorem 1, D.1). The difference is the Occam factor per added predictor, which the Gram floor of A5
  supplies ((I-3)(iii), (v)) and which duplicated columns do not pay.
- So some condition that excludes exact linear dependence among a few predictors is needed for the size clause, and
  A5 is such a condition. This is the "known limit" recorded in the L-05 Test of the ledger (duplicated columns).
- **Not claimed:** that A5 is necessary in its exact form (a floor of order $1/n$ on windows of $c\log n$
  predictors); anything about the density clause in this example; anything about designs that are nearly but not
  exactly collinear. `Wave3/W3-DIST/lemmas/NEC.md` is not used.

*What was line-checked against the phase-1 sketch.* The determinant factor, $Q_S\ge(n-1)(1-r^2)$, the prior ratio and
the lower bound are as in the sketch. Changes: the denominator of the lower bound is the sharper
$1+2n^{-1/2}(1-r^2)^{-\nu}$; the upper bound in (ii) is new and gives the exact order; (iii) is now proved (the sketch
said "because $nr^2$ is" bounded).

*How the two drafts stated it, reconciled.* Prover-A: the lower bound $3^{-k}/(2\sqrt{n+1})$ on an event of
probability tending to one, the upper bound $2U_n/\sqrt n$ for the whole tail, and failure of display (1) when
$c_HM>\tfrac12$. Prover-F: the two-sided bound (ii) on every data set, the explicit probability (iii), and (iv). These
are the same result. The proposition keeps the sharper form (ii) with (iii), states A's form as (ii′), and A's
conclusion is (iv). Both drafts agree on what is not claimed.

## E. Lemma status

| Item | Status | Source or location |
|---|---|---|
| (I-1) scale reduction | checked lemma, cited | [SCA] §3 items 1, 4, 5, 6 (proof [SCA] §4) |
| (I-2) window and range | pinned, cited | [PD] §3.2, Lemma D-1.1 and Lemma D-1.2 |
| (I-3) design event | checked lemma, cited | [DES] §3 (P), (P$^+$), (i), (iii), (iv)′, (v)(W); proofs [DES] §4, `Dept/a6_snr/BRIDGE.md` Lemma BR |
| (I-4) the core (Lemma X given the design), the transfer and intercept events, the pointwise bound (D.3) | pinned, cited | [D12] D.0–D.5 (l.12–81) |
| (I-5) [PD] Lemma D-3.1(a), (b) | pinned, cited | [PD] §5 |
| [PD] Lemma D-3.1(c2), (c3) | pinned; **cross-check only** | [PD] §5; the same bound and count are proved here (Lemma C.3a; C.4 Step 5) |
| Lemma C.3a (joint bound on the good event) | **proved in the file** | C.3a, from (I-4) and Lemma C.3 |
| (I-6) interfaces on the design event | pinned, cited | [PD] §6 Step 4 |
| (I-7) candidate problem | pinned, cited | [PM] §8.1, Lemma R-M1(a)–(d) |
| Lemma C.2 (dependence of the constants) | **proved in the file** | C.2; uses [D12] D.4 "Dependence of constants" and [PD] §3.3 |
| Lemma C.3 (retained and population support) | **proved in the file** | C.3 |
| Theorem 1 | **proved in the file** | C.4; every step is written out; Steps 1, 3 and 5 differ from [PD] §6 by keeping the size clause; Steps 0, 2, 4 and the numerics ($\alpha$), ($\beta$) are those of [PD] §6 |
| Note 3 (two parts; old statement) | **proved in the file** | C.5 |
| Lemma C.6, note 5 (uniqueness) | **proved in the file** | C.6 |
| Corollary 2(i) | **proved in the file** | C.7, from Theorem 1 and (I-7) |
| Note 8 (almost-sure form) | **proved in the file** | C.8 (first Borel–Cantelli lemma) |
| Note 4 (commentary) | **proved in the file** | D.1 |
| Lemma D.2, Proposition S, note 6 (commentary) | **proved in the file** | D.2; inputs: [T2] Lemmas A.2, A.4(d), (e), A.5 (proved there; signed file); conclusion of Corollary 1 of Theorem 2 (signed; D.2, "Inputs") |
| Proposition C (commentary) | **proved in the file** | D.3; inputs: [T2] Lemmas A.2, A.4(a), (e) |

Inputs from another theorem: only in Part D (Theorem 2 / Corollary 1, signed; taken as given). Verified citations
needed by the proof: none (H).

## F. Checks

### F.1 The signed statement, clause by clause

| Clause | Where proved |
|---|---|
| "There are fixed constants $c_H>0$, $M_0\ge1$ and $C_1>0$, depending only on $(s,A,L,c_\psi,\bar\kappa)$" | C.2, Lemma C.2 |
| "for every fixed $M\ge M_0$ and all $n\ge n_0(M)$", display (1) | C.4 |
| "The constant $C_1$ can be taken to depend on $(s,A,c_\psi,\bar\kappa)$ only." | Lemma C.2 |
| "$n_0(M)$ depends only on $M$, on the constants, and on the index $n_{C_qM+1}$" | C.2, Lemma C.2 |
| Corollary 2(i): display (2), constants, the sentence on $C_1$, the threshold | C.7 |
| Note 1 (quantifiers) | C.4 fixes $M$ first; one $n_0$ for all $M$ is not claimed |
| Note 2 (window, threshold) | C.2; (I-2) |
| Note 3 | C.5 |
| Note 5 | C.3 (population $s_0$), C.6 (uniqueness); $s_0=0$: F.2 |
| Note 7 (not claimed) | nothing in the file claims any of it |
| Note 8 | C.8 |
| "Other data sets count as failures" | C.0 (definition of $\mathfrak F_n$); (C.5) |

### F.2 Boundary cases

- **$p$ small ($p=2$) and the window $q_n=p$.** $q_n(M)=\min\{p,\lceil C_qM\log n\rceil\}=p$ whenever
  $p\le\lceil C_qM\log n\rceil$. Then A4 and A5 are used on all sets of predictors. The interface (ND) constrains only
  unions $S_0\cup J\subseteq[p]$, of size at most $\min\{p,s_0+m_n(t)\}\le q_n$; the unclipped inequality
  "$s_0+m_n(t)\le q_n$" is not used and would be false ([PD] §4(1); [DES] §5). The transfer level of [D12] D.1 is
  clipped at $p$ as well. On $\mathcal E_1$, $p_{\rm ret}=p=2$, the smallest case with a defined posterior. The
  size clause is then often empty: $|S|\le K\le p$, so $\{|S|>s_0+C_1M\}=\emptyset$ when $p\le s_0+C_1M$ (always when
  $p\le528$, by D.1). The statement is true, and says only the density part, in that range.
- **$s_0=0$.** $S_0=\emptyset$, $\theta^*=0$, $\mu=0$: (E) and (C) hold trivially, and $\mathcal E_0$ holds almost
  surely ([DES] §4). The reference model is the empty model, which is in $\Omega$. (I-4) covers $k=0$ ([D12] D.0;
  the maxima of C.2 include $k=0$). The clause is $|S|>C_1M$. Lemma C.3: $S_0^{\rm ret}=S_0=\emptyset$ on every data
  set. In C.6, $T=\emptyset$ is allowed.
- **$s=0$.** $C_q=8/\log2$, $n\ge2s$ is void, and the maxima of C.2 are over $k=0$ only.
- **$s_0$ varying with $n$** inside $\{0,\dots,s\}$: C.4 is at one $n$, with constants that are maxima over $k\le s$.
- **$M=M_0$.** $t=M_0\log n/C_\star^2\ge M_{0\star}\log n$, with equality when $M_0=C_\star^2M_{0\star}$; the range of
  (I-5) is closed at this end. $t\le\sqrt n$ by $n\ge n_M$.
- **$C_1M$ not an integer.** The event $\{|S|>s_0+C_1M\}$ is $\{|S|\ge s_0+\lfloor C_1M\rfloor+1\}$; nothing in C.4 needs
  an integer. In [D12] the rounding is absorbed by 33 in place of 32 (D.5).
- **$s_0>K$.** Excluded by $n\ge2s$ and, on $\mathcal E_1$, $s_0\le p=p_{\rm ret}$; off $\mathcal E_1$ the data set is a
  failure.
- **Dropped columns.** If $2\le p_{\rm ret}<p$ and $y$ is not constant, the posterior is defined and the theorem's
  event uses the true posterior mass. The proof does not bound that mass: such data sets are in $\mathcal E_1^c$, and
  (C.5) puts them in the exceptional set. This only enlarges the set whose probability is bounded.
- **Corollary 2(i) with $|\mathcal C|=2$ or $S_0^{\mathcal C}=\emptyset$.** These are the cases $p=2$ and $s_0=0$ of the
  candidate problem.
- **Proposition S** needs $s\ge1$ (it uses Theorem 2, which needs $s_0\ge1$) and a sequence with $p\to\infty$, so that
  the $j$ added predictors exist. **Proposition C** has $s_0=0$ and holds for every $s\ge0$; at $n=3$ the cap is
  $K=1$ and (ii) is the case $k=1$.
- **Pins and frozen text** (Prover-A's check, repeated): the three hashes equal the pins of the signed Corollary 3,
  C.6; Part A is §1.1–§1.5 of the signed file, character for character (checked by script); the eight rows of Part B
  match the ledger on main with the table bars unescaped.

### F.3 Constants

- (C.3): $C_\star\sqrt{t/n}=C_\star\sqrt{M\log n/(C_\star^2n)}=\epsilon_n$; $33\,t/\log n=33M/C_\star^2=C_1M$;
  $c_\star t=M\log n/(2C_\star^2)=2c_HM\log n$.
- $c_HM_0\ge M_{0\star}/4\ge4$; $C_1M_0\ge33M_{0\star}\ge528$; $C_1/c_H=132$.
- Step 5: $n^{c_HM}\ge n^{c_H}\ge6$ for $n\ge6^{1/c_H}$; $5n^Ae^{-c_2n/L^4}\le\tfrac12e^{-c_H\sqrt n}\le\tfrac12n^{-c_HM}$.
- $c_H$, $M_0$, $n_0(M)$ are those of [PD] §3.3, so the density part is the locked bound with unchanged constants.

### F.4 Match with the pinned proof [PD], step by step

| [PD] | This file | Change |
|---|---|---|
| §3.1 crosswalk, §3.2 Lemmas D-1.1, D-1.2 | (I-2) | none |
| §3.3 constants and threshold | C.2 | $C'_\star$ fixed at 33; $C_1:=C'_\star/C_\star^2$ added; Lemma C.2 states the dependence |
| §4 survival items | (I-3), (I-4), F.2 | none |
| §5, definition of $\mathfrak E_n$ | C.0, $\mathfrak F_n$ | the draw event is $B_n$ (both clauses); the convention is that of §1.1, and (C.5) shows that the larger exceptional set of [PD] §5 contains it |
| §5 Lemma D-3.1 | (I-5); Lemma C.3a | (a), (b) cited; the bound of (c2) is proved from [D12] in Lemma C.3a, with both clauses; (c3) is the count of Step 5 |
| §6 Step 0 | Step 0 | none |
| §6 Step 1 | Step 1 | item 4 of [SCA] applied to the joint event, then the complement |
| §6 Step 2 | Step 2 | none |
| §6 Step 3 | Step 3 | **the size clause is kept**: $B_n\subseteq\mathrm{Bad}_t$, with equality on $\mathcal E^+_{\rm des}$ (Lemma C.3), instead of $\{d_H>\epsilon_n\}\subseteq\mathrm{Bad}_t$ |
| §6 Step 4 | Step 4 | none |
| §6 Step 5 | Step 5 | the inclusion is for $\mathfrak F_n$; the union bound and ($\alpha$), ($\beta$) are unchanged |
| §7 (almost-sure remark) | C.8 | for the joint event |

### F.5 Numerical check of the two commentary bounds (minutes; not a proof step; from Prover-F's draft)

Exact posteriors computed in R (`Rscript`, seed fixed; the script is not in the repo).
- *Lemma D.2.* Full enumeration with $p=9$, $n\in\{20,40,80\}$, 30 data sets each (independent and correlated
  columns), $S_\circ\in\{\{1\},\emptyset,\{1,4\}\}$, $j\in\{1,2,3\}$: in all 810 cases the left side is at least
  the right side; the smallest ratio is 2.8.
- *Proposition C (ii).* $n\in\{10,50,200,1000,5000\}$, 200 data sets each, $k\in\{1,2,3,5\}$: both bounds hold in
  all draws. The median of $\sqrt n\,\Pi(|S|=1\mid D_n)$ is 0.50, 0.55, 0.62, 0.64, 0.61 and that of
  $\sqrt n\,\Pi(|S|=3\mid D_n)$ is 0.11, 0.13, 0.15, 0.16, 0.15: the order $n^{-1/2}$ at every size. The closed forms
  for $D_k$, $Q_k$ agree with a brute-force enumeration at $n=p=10$ to $2\times10^{-16}$.
- *Proposition C (iii).* Monte Carlo mean of $r^2$: 0.2503 at $n=5$ ($1/(n-1)=0.25$) and 0.0529 at $n=20$ (0.0526).

## G. Open points

- **G-1. No change to the statement or to an assumption is needed.** Nothing goes back to phase 1. The two provers
  do not disagree on any mathematical point (§0).
- **G-1a. The best ratio $C_1/c_H$** is not determined: it is between 2 (Proposition S) and 132 (the proof). Display
  (1) only asserts existence.
- **G-1b. Bookkeeping for the manager:** the status line of `Dept/t2/THM2.md` and `Dept/t2/STATE.md` still say
  "awaiting the owner's signature", although Theorem 2 and Corollary 1 are signed and merged (D.2, "Inputs").
- **G-2. Corollary 3.** When Theorem 1 is signed (final), Corollary 3 is marked REVISIT for citation and pins only
  (phase-1 O-4): it then cites Corollary 2(i) in place of Lemma D⁺. This file does not edit [PD], [PM] or [D12], so
  the pins of Corollary 3 are intact. C.2 fixes $C'_\star=33$; Lemma D⁺ allows this value, so its $C_1$ can be read as
  $33/C_\star^2$.
- **G-3. Part D is commentary.** Propositions S and C are proved here, as the brief asked. They are not part of the
  signed statement. If the paper uses Proposition C as the defence of A5, the sentence to use is its conclusion (iv)
  with the "not claimed" list of D.3. Proposition C does not show that A5 is necessary in its exact form.
- **G-4. For Writing and HQ, outside this theorem** (phase-1 O-2, O-7): the number 528; the sentence of [LS] l.149–150
  on the necessity of A5 through Prop. NEC. Proposition C can replace the appeal to NEC for the size clause; it says
  nothing about the density clause.
- **G-5. [LS] and the paper.** [LS] (Thm D, Cor M1(i) and its plain English) is edited by the manager at the final
  signature; `03_theory.tex` l.229–237 follows.
- **G-6. Measurability.** As in [PD], the proof bounds $P^*(\mathfrak F_n)$ by inclusion in events of the pinned
  proofs. If $\mathfrak F_n$ is not measurable the bound is for its outer probability (C.0). The Lean proof on
  `lean/thm1` takes the same reading.
- **G-7. The $p=10^6$ design specification** is still unread (phase-1 O-11). It concerns the paper's sentence on the
  designs, not this proof.

## H. Citations used

The proof of Theorem 1 and Corollary 2(i) (Part C) uses no result from the literature beyond the pinned files. It
uses these classical facts without proof: the union bound; the first Borel–Cantelli lemma (C.8); the Rayleigh bound
$w^\top Rw\ge\lambda_{\min}(R)\|w\|^2$ (C.6). Part D uses Markov's inequality, the Cauchy–Schwarz inequality, the
spectral theorem for a rank-one matrix, the rotation invariance of the standard normal law on $\mathbb R^n$ (D.3
(iii)), and $-\log(1-x)\le x/(1-x)$ for $0\le x<1$.

**New citations compared with phase 1: none.** Neither draft introduces a source from the literature, so nothing
goes to the Sonnet verifier. The literature list of the signed file (`phase1/PROPOSAL_FINAL.md` §6; 16 items, all
VERIFIED in `phase1/round1/CITE_VERIFY.md`) concerns the credibility of the assumptions and is unchanged. The only
inputs that phase 1 did not already name as proof inputs are internal and signed: [T2] Part A, Lemmas A.2, A.4, A.5
(and Lemma A.1, in Prover-A's inline argument), and the statement of Corollary 1 of Theorem 2. Phase-1 §3.5 already
cited the same lemmas for its sketch.

Pinned and checked files cited, with the locations used:

| Key | Source | Location used |
|---|---|---|
| [PD] | `Dept/wave2/D/PROOF.md` v1.1 (pin above) | §2.2, §3.1–§3.3, Lemmas D-1.1, D-1.2, §4(1), (4), Lemma D-3.1(a), (b), (c2), (c3), §6 Steps 0–5, §7 |
| [PM] | `Dept/wave2/M/PROOF.md` (pin above) | §8.1 Lemma R-M1(a)–(d), §8.2(i) |
| [D12] | `Wave3/W3-DIST/lemmas/DIST12.md` (pin above) | D.0–D.5 |
| [DES] | `Dept/wave2/shared/L-DES.md` v1.1 | §3 (P), (P$^+$), (i), (iii), (iv)′, (v)(DG), (v)(W); §4 |
| — | `Dept/a6_snr/BRIDGE.md` | Lemma BR (through [DES] (iv)′, (P$^+$)) |
| [SCA] | `Dept/wave2/shared/L-SCALE.md` v1.0 | §3 items 1, 4, 5, 6 |
| — | `Dept/wave2/shared/L-SCORE.md` | (2): the exact posterior of §1.1 |
| [T2] | `Dept/t2/THM2.md` (signed) | §1.3 Corollary 1, §1.4 note 8, §1.2(b); Part A Lemmas A.1, A.2, A.4(a), (d), (e), A.5 (Part D only) |
| [LS] | `Dept/wave1_plan/LOCKED_STATEMENTS.md` v1.1 | the locked statement that note 3 recovers |
| — | `Dept/cor3/COR3.md` (main, signed) | C.6: the pins and Lemma D⁺ (downstream use) |

## I. Delta for the Lean Department

Nothing in the statement moved in phase 2, so the delta of the signed file stands. It is reproduced here (verbatim
from `phase1/PROPOSAL_FINAL.md` §4), followed by the phase-2 additions.

**Two baselines.**
- `lean/thm1` (`721cbf6f`) is the baseline for the delta. `Lean/SmcBvs/ThmD/Statement.lean` documents the density-only
  conclusion at LOCK v1.1; `ThmD/Proof.lean` states and proves `thm_th_dist` and the companion `thm_th_dist_window`,
  with `BoundedSNR tr κbar`.
- `main` (and this worktree) has only a historical skeleton: `Statement.lean` with `BoundedEffects tr bbar`, constant
  list with $\bar b$, and `sorry`; `Proof.lean` is a stub. Relative to it there is one earlier step, already made by
  the signed lock and already done on `lean/thm1`: "positive `bbar` and `BoundedEffects`" → "positive `κbar` and
  `BoundedSNR`", constant list $\bar b\to\bar\kappa$.

**L-Δ1. Statement text (Theorem 1).**
- Old: "There are fixed constants $c_H>0$ and $M_0$, depending only on $s,A,L,c_\psi,\bar\kappa$ (with $a_0=b_0=0.01$
  fixed), such that, for every fixed $M\ge M_0$ and all $n\ge n_0(M)$,
  $P^*[\Pi\{d_H(f,f^*)>\epsilon_n\mid D_n\}>n^{-c_HM}]\le n^{-c_HM}$, $\epsilon_n=\sqrt{M\log n/n}$."
- New: "There are fixed constants $c_H>0$, $M_0\ge1$ and $C_1>0$, depending only on $s,A,L,c_\psi,\bar\kappa$ (with
  $a_0=b_0=0.01$ fixed), such that, for every fixed $M\ge M_0$ and all $n\ge n_0(M)$,
  $P^*[\Pi\{d_H(f,f^*)>\epsilon_n\ \text{or}\ |S|>s_0+C_1M\mid D_n\}>n^{-c_HM}]\le n^{-c_HM}$, $\epsilon_n=\sqrt{M\log n/n}$.
  The constant $C_1$ can be taken to depend on $(s,A,c_\psi,\bar\kappa)$ only."

**L-Δ2. What moves.**

| Item | Old | New |
|---|---|---|
| Hypotheses | A1–A6 (`GaussianLinearModel`, `Sparsity`, `Dimension`, `SubGaussian`, `NoNearCollinearity`, `BoundedSNR`) | unchanged; none added, removed or moved |
| Witnesses | fixed $c_H>0$, $M_0\ge1$ (Lean already has `1 ≤ M0`), chosen before the sequence of laws | one more fixed witness $C_1>0$, chosen with them: after $(s,A,L,c_\psi,\bar\kappa)$, before the sequence of laws, $M$ and $n$. Its value is $C'_\star/C_\star^2$ from the same instance as $c_H$, $M_0$ (with the Lean constants, $33/\mathtt{Cs}^2=132\,c_H$). The statement also says that $C_1$ can be taken to depend on $(s,A,c_\psi,\bar\kappa)$ only. In the present Lean shape every witness is chosen after `L`, so the quantifier order does not express this. To carry it, `C1` is bound before `L`, or is a named function of `(s, A, cψ, κbar)` (in the proof it is `33 / Cs ^ 2`, and `Cs` comes from `dist1_good`, which does not take `L`); or `DECISIONS.md` records that Lean proves the list with `L`. The choice is the Lean Department's. |
| Conclusion | draw event $d_H(f,f^*)>\epsilon_n$ | draw event $d_H(f,f^*)>\epsilon_n\ \lor\ \lvert S\rvert>\lvert S_0\rvert+C_1M$, inside the same single posterior probability. $\lvert S\rvert$: cardinality of the model of the draw; $\lvert S_0\rvert$: cardinality of the population support at row $n$ (`(tr.S0 n).card`) |
| Kept as is | — | $d_H$, $\epsilon_n$, both $n^{-c_HM}$ levels, "fixed $M$, then eventual $n$", $n_0(M)$, the exceptional-data rule (`Exceptional D ∨ …`), the companion's uniform `N M` and local window hypotheses |

**L-Δ3. The old statement is a consequence of the new one.** For every data set and every $C_1$,
$\{d_H>\epsilon_n\}\subseteq\{d_H>\epsilon_n\ \text{or}\ |S|>s_0+C_1M\}$, and the posterior probability is monotone in
the event. So a density-only form remains true with the same `cH`, `M0`, `N`, and a density-only caller is not
affected. The Lean Department decides which declarations keep the names `thm_th_dist` and `thm_th_dist_window`
(`Lean/scripts/check.sh` lists them as the main theorems); a kept density-only form gets its own name.

**L-Δ4. Declarations affected (for planning only; no Lean work was done and nothing below was compiled; names are the
Lean Department's choice).**
- `ThmD/Statement.lean`: the quoted paper text (`03_theory.tex` l.229–237).
- `ThmD/Proof.lean`, the two main declarations: the new witness is `∃ C1 : ℝ, 0 < C1 ∧ …`, after `M0` (and before
  `∃ N` in the companion); inside `postProb` replace `epsN M n < dH tr n D S θ v` by its disjunction with
  `((tr.S0 n).card : ℝ) + C1 * M < (S.card : ℝ)`. `Lean/scripts/check.sh` is aligned with the naming decision of L-Δ3.
- `Dist/Dist1.lean`, `dist1_good`: its docstring says "the size clause dropped (PROOF.md §6 Step 3 drops it)". The
  clause has to be restored there: predicate
  `Cs * √(t/n) < dH … ∨ ((tr.S0 n).card : ℝ) + 33 * t / Real.log n < (S.card : ℝ)`. The inclusion step ([D12] D.4
  Step 2) then needs item (a) as well as (b): outside `badX`, `S.card ≤ s0 + ⌈32 t / log n⌉ ≤ s0 + 33 t / log n`,
  because $t/\log n\ge M_{0\star}\ge1$ (in Lean `16 ≤ M0s`). Any $C'_\star\ge33$ works.
- `Dist/Dist1/Pointwise.lean` (`dH_sq_good`): it carries the distance half of the inclusion; the size half has no
  lemma today.
- The bridge `supSize (tr.β n)` = `(tr.S0 n).card`: `badX` is stated with `supSize`, the new predicate with `tr.S0`.
- `Dist/LemmaX.lean` (`lemmaX`) and `Dist/LemmaX/Defs.lean` (`badX`): unchanged. `badX` already carries the integer
  ceiling `s0 + ⌈32 t / log n⌉₊ < S.card` with `s0 = supSize β`.
- Scale step: `postProb_dH_affine` (`Scale/Basic.lean`) is the existing scale lemma for joint events
  $\{d_H\in B,\ S\in\mathcal S\}$; with `postProb_affineY`, `dH_affine` and `S0_affine` it covers the enlarged
  predicate, which does not involve $(\theta,v)$ or the response: apply it to the intersection of the good distance
  and size events and, on a defined posterior, take the complement (§3.1 step 1). The existing `Exceptional D ∨ …`
  guard covers the other data sets.
- Docstrings of `ThmD/Companion.lean`, `ThmD/Proof.lean`, `Dist/Dist1.lean`; `Lean/DECISIONS.md` row L-9 (it records
  that `dist1_good` is stated without the size clause).
- `ThmD/NonVacuity.lean`: hypotheses unchanged, so not affected.
- Step 3 arithmetic: with $t=M\log n/\mathtt{Cs}^2$, $33\,t/\log n=(33/\mathtt{Cs}^2)M=C_1M$.

**L-Δ5. Corollary 2(i).** Old: "The conclusion of Thm D holds" for the candidate posterior with $f_0$ and $s_{\mathcal C}$
in the constants. New: display (2), with the candidate witness $C_1$, the candidate model index, and the actual
projected size $|S_0^{\mathcal C}|$ in the draw event, followed by "The constant $C_1$ can be taken to depend on
$(s_{\mathcal C},A,c_\psi,\bar\kappa)$ only."; hypotheses A9′, A10, candidate A3–A6 unchanged. No Lean
declaration for Corollary 2 exists on `lean/thm1` (tree read at `721cbf6f`), so nothing compiled depends on it; a
future candidate instance uses its own `tr.S0`.

**L-Δ6. Wording-only items** (no formal content): "$M_0\ge1$" made explicit; $d_H$ written with a dominating measure;
the plain-English sentences of §1.4; the notes of §1.5 (notes 4 and 6 are commentary and are not signed).

**Phase-2 additions (planning only; nothing was compiled).**
- **L-Δ7. The witness.** This file fixes $C'_\star=33$, so $C_1=33/C_\star^2$; in Lean, `C1 = 33 / Cs ^ 2`
  $=132\cdot$`cH`. `Cs` comes from `dist1_good`, which does not take `L` (Lemma C.2 is the paper-side statement).
- **L-Δ8. Population support.** The Lean bad set uses `supSize (tr.β n)`, the population support size, so Lemma C.3
  has no Lean counterpart: the inclusion between the retained and the population clause is a paper-side step only. The
  bridge needed is `supSize (tr.β n) = (tr.S0 n).card`.
- **L-Δ9. Steps that change in `ThmD/Proof.lean`,** matching F.4: the scale step (Step 1) for the joint predicate,
  through the intersection and the complement; the event inclusion (Step 3), which now needs no weakening; the
  numerics (Step 5) are unchanged. Lemma C.3a is the paper-side form of the restored `dist1_good`: its three bullets
  (size, sparsity of the difference, distance) are the two halves of the inclusion named in L-Δ4.
- **L-Δ10. Not for Lean now.** Notes 5 and 8 (C.6, C.8) and Part D (Propositions S and C) are paper-side. They are
  not part of the theorem `thm_th_dist`; the Lean Department decides whether to formalise any of them.
