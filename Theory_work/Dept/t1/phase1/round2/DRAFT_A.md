# Theorem 1 (consistency of the fitted density, Thm D) and Corollary 2(i), phase 1, round 2

Prover-A. Base: `round1/MERGED.md`. This proposal incorporates `round1/JUDGE_RULINGS.md` under `round2/PACKAGE.md` (`1c40a3cb`). The fix locations are listed in §7.
Protocol: `Docs/HQ/THEORY_PROTOCOL.md`. Ledger: `Theory_work/LEDGER.md` on main at `fb594821`.
Paths are relative to `Theory_work/` unless they start with `Docs/` or `Lean/`.
[LS] = `Dept/wave1_plan/LOCKED_STATEMENTS.md` (v1.1). [PD] = `Dept/wave2/D/PROOF.md` (v1.1; LF-normalised sha256
`917441014785cc60`). [PM] = `Dept/wave2/M/PROOF.md` (`92a063a7dd52b1b4`). [D12] = `Wave3/W3-DIST/lemmas/DIST12.md`
(`111c31af7990b881`; registry `INFRA/registry/claims.tsv` row 484, DIST-1@1.0.3). [X] = `Wave3/W3-DIST/lemmas/X.md`.
[DES] = `Dept/wave2/shared/L-DES.md` (v1.1). [SCA] = `Dept/wave2/shared/L-SCALE.md`. [SC] =
`Dept/wave2/shared/L-SCORE.md`. [BR] = `Dept/a6_snr/BRIDGE.md`. [T2] = `Dept/t2/THM2.md` (signed). [C3] =
`Dept/cor3/phase1/PROPOSAL_FINAL.md` (branch `dept/theory-cor3`). The source hashes above match the pins of Lemma D⁺ in [C3] §3.4 and in the signed `Dept/cor3/COR3.md`, C.6.
**Theorem 2** = Thm S, **Theorem 3** = Thm M, **Corollary 2** = Cor M1 of [LS].

## 0. Summary

- **One change to the statement.** The posterior event of Theorem 1 becomes
  "$d_H(f,f^*)>\epsilon_n$ **or** $|S|>s_0+C_1M$", with one new fixed constant $C_1$. Same hypotheses (A1–A6), same
  $c_H$, $M_0$, $n_0(M)$, same probability bound. Corollary 2(i) gets the same clause with $|S_0^{\mathcal C}|$; it then has the display, the hypotheses, the constants $c_H$, $M_0$, the threshold $n_0(M)$ and the dependence of $C_1$ of Lemma D⁺ of [C3] §3.4. Lemma D⁺ is this statement with the witness $C_1=C'_\star/C_\star^2$ named (note 4).
- **The old statement follows from the new one** (a smaller event has smaller posterior probability), so nothing that
  cites Theorem 1 breaks.
- **No assumption is added or changed.** L-01 … L-06 for Theorem 1; L-09, L-10 and the candidate forms of L-03 … L-06
  for Corollary 2(i). All are "passed" in the ledger. No empirical test is proposed.
- **The existing proof already proves the new statement.** The size clause is in the display the proof uses
  ([D12] (1.1)) and in the proof's good-event lemma ([PD] Lemma D-3.1(c2)); [PD] §6 Step 3 is the only place where it is
  dropped. The density clause itself needs it: the fitted law is compared with the truth only for draws with few
  predictors.
- **Remark outside the statement (§3.5), for phase 2:** a slack that grows linearly in $M$ is necessary; any valid
  constants have $C_1\ge2c_H$. The proof gives $C_1=132\,c_H$.

## 1. Statement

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
no fixed eigenvalue floor are needed; what is asked is that no predictor is an exact or near-exact linear combination of a few others (A5). $s_0=0$ and arbitrarily small effects are covered.

*Corollary 2(i).* If the measured candidates leave normal noise of constant variance behind (A9′), the same holds for
the candidate problem: the fitted law of $(x_{\mathcal C},y)$ is within $\sqrt{M\log n/n}$ of $f_0$, the law built from
the best linear predictor from the candidates, and the fitted models have at most $C_1M$ candidates more than that
predictor uses. This bounds how many candidates are selected. It does not say which, and it says nothing about
individual coefficients.

### 1.5 Notes that travel with the statement

The signature freezes §§1.1–1.4 and notes 1, 2, 3, 5, 7 and 8 of §1.5. Notes 4 and 6 and §3.5 are commentary. Phase 2 may correct, complete or delete that commentary without changing the signed statement.

1. **Quantifiers** ([LS] Thm D note 1, unchanged). "For each fixed $M\ge M_0$, for $n\ge n_0(M)$". A single $n_0$ for all
   $M\le\sqrt n/\log n$ is not claimed.
2. **Window and threshold** ([LS] note 2, unchanged). At level $M$ the proof uses A4–A5 on the one window
   $q_n(M)=\min\{p,\lceil C_qM\log n\rceil\}$, a sparse set with $c=C_qM+1$. $n_0(M)=\max\{n_0^{\rm A},n_{C_qM+1},n_M\}$:
   $n_0^{\rm A}$ depends on the constants only (it includes $n\ge3$ and $n\ge2s$), $n_{C_qM+1}$ is the larger of the A4
   and A5 onsets, and $n_M$ enforces $M\log n\le\sqrt n$ ([PD] §3.3). The size clause does not move $n_0(M)$.
3. **The two parts separately.** $\{d_H>\epsilon_n\}$ and $\{|S|>s_0+C_1M\}$ are subsets of the event in (1), so each has
   posterior probability at most $n^{-c_HM}$ outside the same exceptional set of data. The first is the statement of
   [LS] v1.1, with the same $c_H$, $M_0$, $n_0(M)$.
4. **$C_1$ (commentary; not part of the signed statement).** In the proof $C_1=C'_\star/C_\star^2$ and $c_H=1/(4C_\star^2)$ ([PD] §3.3). The size constant of the cited
   display is the absolute number 33 ([D12] D.4–D.5), so one may take $C'_\star=33$; then $C_1=132\,c_H\le33$. Like $c_H$
   and $M_0$ it depends on $(s,A,c_\psi,\bar\kappa)$ only, as stated in §1.2 (in Corollary 2(i), with $s_{\mathcal C}$ for $s$). It is a proof constant and is not sharp:
   $M_0\ge16\,C_\star^2$, so the slack $C_1M$ is at least 528 at every admissible level. What the clause says is that the
   excess over the true size is bounded by a number that does not grow with $n$ or $p$.
5. **$s_0$ in the size clause** is the number of nonzero coordinates of $\beta^*$ (it may vary with $n$ inside
   $\{0,\dots,s\}$, A2). $s_0=0$ is covered: the clause is then $|S|>C_1M$. Under A2 and A5, for $n\ge n_0(M)$ the coefficient vector with at most $s$ nonzero entries is unique (two such vectors differ on at most $2s\le C_qM\log n$ predictors, inside the A5 window), so $s_0$ is a feature of the law.
6. **A slack of order $M$ is necessary (commentary; not part of the signed statement; §3.5, line-checked in phase 2 or deleted).** If $C_1<2c_H$, there is a law sequence that satisfies the hypotheses of Theorem 1 and of Theorem 2(b), with $p\to\infty$, on which the display fails for every large enough level $M$ and all large $n$. In particular "$|S|>s_0$" cannot replace the size clause on the whole class at any level with $c_HM>\tfrac12$.
7. **Not claimed:** which predictors are selected; any statement about individual coefficients (that is Corollary 3);
   the size clause with a slack that does not grow with $M$; the form without A5 (one logarithm slower,
   `Wave3/W3-DIST/STATEMENT.md` DIST-2; stated there under the old A6 and not part of this proposal).
8. **Optional corollary** ([LS] note 3, unchanged): almost-sure form when $c_HM>1$, on one probability space ([PD] §7). It
   now covers both parts.

### 1.6 What changes, and why

| Item | Old ([LS] v1.1) | New |
|---|---|---|
| Theorem 1, constants | "fixed constants $c_H>0$ and $M_0$" | "fixed constants $c_H>0$, $M_0\ge1$ and $C_1>0$"; same dependence list $(s,A,L,c_\psi,\bar\kappa)$. "$M_0\ge1$" only makes explicit what [LS] §0 (levels $M\ge1$), [PD] §3.3 and the Lean statement already have. The constant $C_1$ can be taken to depend on $(s,A,c_\psi,\bar\kappa)$ only. |
| Theorem 1, display | $P^*\big[\Pi\{d_H(f,f^*)>\epsilon_n\mid D_n\}>n^{-c_HM}\big]\le n^{-c_HM}$ | $P^*\big[\Pi\{d_H(f,f^*)>\epsilon_n\ \text{or}\ \lvert S\rvert>s_0+C_1M\mid D_n\}>n^{-c_HM}\big]\le n^{-c_HM}$ |
| Theorem 1, hypotheses, $M$, $n_0(M)$, right-hand side | A1–A6; every fixed $M\ge M_0$; $n\ge n_0(M)$; $n^{-c_HM}$ | unchanged |
| Theorem 1, plain English | one sentence on laws | adds the sentences on model size and "it does not say that they are the true ones" |
| Corollary 2(i) | "The conclusion of Thm D holds for $\Pi(\cdot\mid D_n^{\mathcal C})$ with $f_0$ in place of $f^*$, and with $s_{\mathcal C}$ in place of $s$ in the constants." | "… with $f_0$ in place of $f^*$, $S_0^{\mathcal C}$ in place of $S_0$, and $s_{\mathcal C}$ in place of $s$ in the constants", with display (2). The constant $C_1$ can be taken to depend on $(s_{\mathcal C},A,c_\psi,\bar\kappa)$ only. |
| Corollary 2(i), plain English | "This concerns the fitted law only: it says nothing about which candidates are selected, or about individual coefficients." | "This concerns the fitted law and the number of selected candidates. It does not say which candidates are selected, and it says nothing about individual coefficients." |
| Corollary 2, hypotheses; Corollary 2(ii) | — | unchanged |
| Setting, distance | $d_H(f,g)=(1-\iint\sqrt{fg})^{1/2}$ | same object, written with a common dominating measure (wording only) |

Nothing else in [LS] changes: A1–A10, §0, Theorems 2 and 3, Corollary 1, Corollary 2(ii).

**Why.**
1. *Standing condition.* Corollary 3 (II-a) consumes Lemma D⁺ ([C3] §3.4, O-1), a display from inside the proof of
   Theorem 1. The judge accepted it on condition that the clause enters the statements of Theorem 1 and Corollary 2(i).
   With (2) and the sentence after it, Corollary 2(i) states everything that Corollary 3 takes from Lemma D⁺, at its original threshold.
2. *It is already proved.* The proof bounds the joint event (§3.2). Dropping the size clause was a choice of wording.
3. *It is part of the mechanism.* The Hellinger distance is a population quantity. The proof passes from the sample to
   the population only for draws with few predictors ([D12] D.4 Step 2(b)); the size bound is what makes that step
   available. A reader of the old statement cannot see this.
4. *It is information the old statement lacks.* With $p$ up to $n^A$ and a model-size cap of $\lfloor n/2\rfloor$, a
   fitted law can be close to the truth while using many predictors. The clause excludes this.

## 2. Assumptions

### 2.1 Tags

| Assumption | Tag | Used by | Ledger status (the judge's, not the provers') |
|---|---|---|---|
| A1 Gaussian linear model | uses L-01 | Theorem 1 | passed |
| A2 Sparsity | uses L-02 | Theorem 1 | passed |
| A3 Dimension | uses L-03 | Theorem 1; candidate form in Corollary 2(i) | passed |
| A4 Sub-Gaussian predictors | uses L-04 | Theorem 1; candidate form in Corollary 2(i) | passed |
| A5 No near-exact collinearity | uses L-05 | Theorem 1; candidate form in Corollary 2(i) | passed |
| A6 Bounded signal-to-noise ratio | uses L-06 | Theorem 1; candidate form in Corollary 2(i) | passed |
| A9′ Gaussian residual given the candidates | uses L-09 | Corollary 2(i) (supplies candidate A1). A9′, nonsingular $\operatorname{Var}(x_{\mathcal C})$: makes $\beta^{\mathcal C}$ unique, so it defines $S_0^{\mathcal C}$, the centre of the size clause of (2). | passed |
| A10 Sparse pseudo-true model | uses L-10 | Corollary 2(i) (supplies candidate A2) | passed |

No NEW row. No CHANGES. The size clause needs no hypothesis beyond those of the old statement. The setting of §1.1
(the working model, the map to original units, the convention for other data sets) defines the object and the
probability being bounded; it is not an assumption. The proof events and $C_1$ are derived. Rows L-07 (selection),
L-08 (fixed candidate law) and L-11 onward are not used.

"Candidate form" means the row read for $(x_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C})$. Candidate A4 and A5
follow from the full-design A4 and A5 by restriction, and candidate A6 from the full-model A1 and A6 with the same
$\bar\kappa$ ([PM] Lemma R-M1(e)); in Corollary 2(i) they are stated as hypotheses, as in [LS].

### 2.2 Text of the rows (verbatim from `LEDGER.md`)

- **L-01.** **A1 (Gaussian linear model).** The pairs $(x_i,y_i)$ are i.i.d. copies of $(x,y)$, and $y=\alpha^*+x^\top\beta^*+\varepsilon$ with $\varepsilon\sim N(0,\sigma_*^2)$ independent of $x$ and $\sigma_*^2>0$. The quantities $\alpha^*,\beta^*,\sigma_*$ and $P_x$ may depend on $n$.
- **L-02.** **A2 (Sparsity).** $s_0\le s$ for a fixed integer $s\ge0$. $s_0$ may vary with $n$ inside $\{0,\dots,s\}$; constants are maxima over this range.
- **L-03.** **A3 (Dimension).** $2\le p\le n^A$ for a fixed $A\ge1$.
- **L-04.** **A4 (Sub-Gaussian predictors).** Every predictor has positive finite variance. There is a fixed $L\ge1$ such that, for every fixed $c>0$, there is $n_c$ with $E\exp(t\,w^\top\zeta)\le\exp\{L^2t^2\operatorname{Var}(w^\top\zeta)/2\}$ for all $n\ge n_c$, every $t\in\mathbb R$ and every $w\in\mathbb R^p$ supported on a set of at most $c\log n$ predictors.
- **L-05.** **A5 (No near-exact collinearity).** There is a fixed $c_\psi>0$ such that, for every fixed $c>0$, there is $n_c$ with $n\,\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge c_\psi$ for all $n\ge n_c$ and every nonempty set $T$ of at most $c\log n$ predictors.
- **L-06.** **A6 (Bounded signal-to-noise ratio).** There is a fixed $\bar\kappa>0$ with $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\,\sigma_*^2$.
- **L-09.** **A9′ (Gaussian residual given the candidates), replaces A9.** For a candidate set $\mathcal C=\mathcal C_n$ that is fixed before the data are seen, the pairs $(x_{\mathcal C,i},y_i)$ are i.i.d., $\operatorname{Var}(x_{\mathcal C})$ is nonsingular, and the residual $\varepsilon_{\mathcal C}=y-\alpha_{\mathcal C}-x_{\mathcal C}^\top\beta^{\mathcal C}$ is $N(0,\sigma^2_{\mathcal C})$ and independent of the whole vector $x_{\mathcal C}$, with $\sigma^2_{\mathcal C}>0$.
- **L-10.** **A10 (Sparse pseudo-true model).** $|S_0^{\mathcal C}|\le s_{\mathcal C}$ for a fixed integer $s_{\mathcal C}\ge0$.

### 2.3 Credibility routes

The routes and passed statuses come from the ledger at `fb594821`. The round-1 Sonnet record supplies the citation checks. The window of Theorem 1 is $c=C_qM+1$ for fixed $M$. A4 and A5 range over every fixed $c$, and their sufficient literature conditions hold on all directions and all sets, respectively. Exact locators are in §6.

| Row | Route (ledger) | Scope of the comparison | Fundamental test | Empirical test |
|---|---|---|---|---|
| L-01 | **F** | Literature is supporting only: random-design Gaussian linear model (§6 items 1, 2) | Normal noise is the protocol's own example; this is the model whose likelihood defines the posterior; i.i.d. pairs are the sampling law | not used |
| L-02 | **L**, same form and strength | A bound on the number of nonzero coefficients that does not grow with $n$ (items 1, 3, 4). Ours lets $s_0$ vary inside $\{0,\dots,s\}$ | none recorded | not used |
| L-03 | **F** | Literature is supporting only (items 5, 1) | $p\le n^A$ is the protocol's own example; the lower end gives the two-column proof domain | not used |
| L-04 | **L**, implied by a verified stronger condition | Rows $x=m+Bu$, $u$ centred, isotropic, sub-Gaussian with a fixed constant in every direction (items 6, 7), give A4 with a fixed $L$ at every $n$ on every window; centring is needed for the implication (derivation: [T2] phase-1 file §2.3). Gaussian rows: $L=1$. Same type, not nested: item 1, Condition 1. Known limit: a binary predictor with $P(x_j=1)\to0$ | none | not used |
| L-05 | **L**, implied by a verified stronger condition; same type | The population Riesz condition (item 8) gives $\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge\rho_*/\rho^*$ for every $T$ (centred predictors), so A5 holds on every window with $c_\psi=\rho_*/\rho^*$. Same type: item 9. Item 1, Condition 3, is a condition of Song and Liang's selection theorem and is not a leg for Theorem 1 (item 15). | none | not used |
| L-06 | **L**, same form and strength after rescaling | Under A1, $\operatorname{Var}(y)/\sigma_*^2=1+\operatorname{Var}(x^\top\beta^*)/\sigma_*^2$; with fixed noise variance, bounded response variance (item 10) is A6. Implied by item 1, (3) with $\lvert x_j\rvert\le1$. Same type: item 11. A6 is scale-free and lets $\sigma_*$ vary with $n$ | none | not used |
| L-09 | **F**; and **L**, implied by a verified stronger condition, for the reading under a larger model | F: A9′ is A1 (L-01) for the candidate data ([PM] Lemma R-M1(a)); i.i.d. pairs and prespecification are the sampling design; nonsingular $\operatorname{Var}(x_{\mathcal C})$ is the condition under which the coefficient target and its support are unique (it does not follow from candidate A5). L: a Gaussian linear model with a jointly Gaussian random design (item 12) satisfies A9′ for every candidate subset with nonsingular covariance (derived by Gaussian conditioning, not a statement of the paper). Joint Gaussianity is sufficient, not necessary (item 13). Known limits as in the ledger row | as left | not used |
| L-10 | **L**, same form and strength; same object | The fixed-bound form of L-02 applied to the projection (items 1, 3, 4); sparsity imposed on the same projection, growing support allowed (item 14, (A5)(b)). Ledger Note 4: sparsity of the full model alone does not give A10 (one left-out active predictor under equal correlation projects on every candidate) | none | not used |

**Empirical route.** Not proposed for any row, and no property or threshold is named: every row has a passed
Literature or Fundamental test. The existing numerical check ([PD] §11) is not a credibility test and is not used.

**Two points specific to Theorem 1.**

- *V-1 (A5 in a density theorem, answered in record item 15).* Song and Liang's Theorems 1–2 (pp. 952–953) and Corollary 1 (p. 954) assume no lower bound on an eigenvalue of a predictor Gram or correlation matrix. Condition 3 belongs to their selection and screening Theorem 3 (p. 956). Our L-05 test rests on Zhang and Huang (4.5) and Bickel, Ritov and Tsybakov, Assumption 2. Here A5 supplies the Gram floor and (ND) used in the proof of the rate $\sqrt{\log n/n}$ with the fixed prior and of the model-size clause. Its necessity for Theorem 1 has not been shown. Prop. NEC is a draft about fixed design and in-sample error and is outside this argument.
- *V-2 (the designs of the paper; a derivation, not an empirical test).* [C3] §2.3 read the simulation specification:
  rows $N_p(0,\Sigma)$ with $\Sigma_{jk}=\rho^{|j-k|}$, $\rho\in\{0,0.35,0.6,0.7\}$, and independent normal noise. For
  these, A1 holds; A4 holds with $L=1$ at every $n$ on every window; A5 holds at every $n$ with
  $c_\psi=(1-|\rho|)/(1+|\rho|)$, because every principal block of this correlation matrix has smallest eigenvalue at
  least that number (as in ledger L-07(a)). A6 holds with $\bar\kappa=6$: the population signal-to-noise ratio is at most 3.94 in S1 and at most 6 in S2. A2 and A3 hold with $s=10$ and $A=2$ ($s_0\le10$; $\log p/\log n\le1.77$). So A1–A6 hold on every design of the S1 and S2 grids (`Experiments/S1S2/specs/settings.tsv`, branch `exp/P1M`, `d97eecba`, 136 settings), with $L=1$ and $c_\psi=3/17$ (the value at $\rho=0.7$). The $p=10^6$ runs are not covered: their specification was not read ([C3] O-8).

  File check: the 16 S1 rows and 120 S2 rows give maxima of the `nu_pop` column of 3.93845 and 6, respectively. Across both suites, $\max s_0=10$ and $\max(\log p/\log n)=1.76577573\ldots$.

## 3. Sketch

### 3.1 Route (that of [PD], unchanged)

$$\text{L-SCALE}\ \to\ \text{L-DES at }q=q_n(M)\ \to\ \text{[D12] (1.1) at }t=M\log n/C_\star^2\ \to\ \text{Theorem 1}.$$
Fix $M\ge M_0$ and $n\ge n_0(M)$. Constants ([PD] §3.3): $c_\star=\tfrac12$, $C_\star,C'_\star\ge1$,
$$c_H=\frac1{4C_\star^2},\qquad M_0=\max\{1,C_\star^2M_{0\star}\},\qquad t=\frac{M\log n}{C_\star^2},\qquad C_1=\frac{C'_\star}{C_\star^2},$$
so that $M_{0\star}\log n\le t\le\sqrt n$.

1. *Scale* ([PD] §6 Step 1; [SCA] items 4–6). Shifting and rescaling the response by the deterministic
   $(\alpha^*,\sigma_*)$ maps the posterior, the truth and $d_H$ consistently, and leaves the model $S$, the support and
   the exceptional event unchanged. [SCA] item 4 preserves $\{d_H\le\epsilon_n,\ |S|\le s_0+C_1M\}$, hence its complement, the event of (1). From here $\sigma_*=1$, $\alpha^*=0$.
2. *Design event* ([PD] §6 Step 4; [DES] (P$^+$), (i), (iii), (iv)′, (v); [BR] Lemma BR). On a design-only event
   $\mathcal E^+_{\rm des}(q_n)$ of probability at least $1-5n^Ae^{-c_2n/L^4}$: no predictor is dropped, so $p_{\rm ret}=p$
   and the retained support is $S_0$; $\|\mu\|^2\le2\bar\kappa n$ (E); the Gram floor $g_0=c_\psi/8$ holds on the window,
   which gives $\|\theta^*\|^2\le\|\mu\|^2/g_0\le(16\bar\kappa/c_\psi)n$ (C) and the non-degeneracy condition
   (ND; $c_D,m_n(t)$), $c_D=g_0/(1+g_0)$. So $\mathcal E^+_{\rm des}\subseteq G_t$, the design event of [D12] (1.1).
3. *Fixed-design core* ([X], through [D12] D.4 Step 1). Given a design in $G_t$ and independent unit Gaussian noise,
   outside a noise event of probability $2e^{-t/2}$ the posterior gives mass at most $e^{-t/2}$ to
   $$\mathrm{Bad}_X=\{\|X_S\theta-\mu\|^2>C_Xt\}\cup\{|v-1|>C_X\sqrt{t/n}\}\cup\{|S|>s_0+\lceil32t/\log n\rceil\}.$$
4. *From the sample to the population* ([D12] D.1–D.3, D.4 Step 2). On the transfer event $\mathcal T_{1,t}$ (design
   only, probability $\ge1-e^{-t}$) and the intercept event $\mathcal I_t$ (probability $\ge1-2e^{-t}$), every draw
   outside $\mathrm{Bad}_X$ has (a) $|S|\le s_0+33t/\log n$ (the rounding matters; $t/\log n\ge1$) and (b)
   $d_H^2\le C^2t/n$. (b) uses (a): the difference between the fitted and the true coefficient vectors is supported on
   $S\cup S_0$, at most $d_1=\min\{p,\,2|\operatorname{supp}\beta^*|+\lceil32t/\log n\rceil\}$ predictors ([D12] D.1; [PD] §4(4)). The transfer lemma is uniform over these sparse directions.
5. *Collect* ([PD] Lemma D-3.1(a), (b), (c2), (c3), §6 Step 5). On $(\mathcal G\cap\mathcal E^+_{\rm des})\setminus\mathcal N$
   the posterior gives $\mathrm{Bad}_t$ (§3.2) mass at most $e^{-t/2}=n^{-2c_HM}$. The failure probabilities add up to
   $3e^{-t/2}+P^*(\mathcal E^{+c}_{\rm des})\le3n^{-2c_HM}+5n^Ae^{-c_2n/L^4}\le n^{-c_HM}$, with the design failure counted
   once; a constant response has probability 0; the proof's larger failure convention (every dropped column) is
   covered by the same inclusion.

### 3.2 Where the model-size clause comes from

- **In the core.** The third set of $\mathrm{Bad}_X$. [X] §4 (X4(a)) bounds the mass of models larger than the cutoff
  $m_n(t)$, from the prior and (E), (C). [X] §3 (X4(b), (c)) bounds the mass of sizes in
  $(s_0+\lceil32t/\log n\rceil,\ m_n(t)]$ by a fractional moment of the Bayes factors of $S_0\cup J$ against $S_0$; this
  is where (ND), hence A5, is used.
- **In the cited display.** [D12] (1.1) is
  $P^*[\Pi(d_H>C\sqrt{t/n}\ \text{or}\ |S|>s_0+C't/\log n\mid D_n)>e^{-ct}]\le3e^{-ct}+P^*(\text{interfaces fail})$, with
  $c=\tfrac12$, $C'=33$ ([D12] D.4 Step 2(a), D.5: 33 and not 32 because of the rounding).
- **In the proof of Theorem 1.** [PD] Lemma D-3.1(c2): on $(\mathcal G\cap\mathcal E^+_{\rm des})\setminus\mathcal N$,
  $\Pi(\mathrm{Bad}_t\mid D_n)\le e^{-c_\star t}$, where
  $\mathrm{Bad}_t=\{d_H>C_\star\sqrt{t/n}\}\cup\{|S|>s_0+C'_\star t/\log n\}$ ([PD] §6 Step 3); the master constants
  dominate the instance constants. At $t=M\log n/C_\star^2$: $C_\star\sqrt{t/n}=\epsilon_n$,
  $C'_\star t/\log n=C_1M$ and $e^{-c_\star t}=n^{-2c_HM}$. So **$\mathrm{Bad}_t$ is the draw event of (1) on $\mathcal E^+_{\rm des}$**.
- **Where it was dropped.** Only in [PD] §6 Step 3, which projects the union onto its first component by the inclusion
  $\{d_H>\epsilon_n\}\subseteq\mathrm{Bad}_t$ ([PD] §2.4 says so). With the new statement Step 3 is an identity of events on $\mathcal E^+_{\rm des}$,
  and Step 5 reads $\{\Pi(\mathrm{Bad}_t\mid D_n)>n^{-c_HM}\}\subseteq\mathcal G^c\cup\mathcal E^{+c}_{\rm des}\cup\mathcal N$,
  with the same union bound. No lemma, constant or threshold changes.
- **Retained and population support.** The $s_0$ of [D12] is the size $s_0^{\rm ret}$ of the true support among retained columns. On every data set the retained support is a subset of $\operatorname{supp}\beta^*$, so $\{|S|>|\operatorname{supp}\beta^*|+x\}\subseteq\{|S|>s_0^{\rm ret}+x\}$; Lemma D-3.1(a) gives equality on $\mathcal E^+_{\rm des}$. This is the comparison used in Step 5 for the population threshold in (1).

### 3.3 Where each assumption is used

| Assumption | Where (file, section) | For what |
|---|---|---|
| **A1** i.i.d. rows | [DES] §3 (events $\mathcal E_1$, $\mathcal E_2$, $\mathcal E_0$); [D12] D.1 (transfer event) | concentration over the design |
| **A1** normal noise, independent of $x$ | [D12] D.0, D.4 Step 1 (the core is applied given the design); [D12] D.2 ($\mathcal I_t$); [PD] Lemma D-3.1(b); [PD] §6 Step 1 with [SCA] item 5 | exact Gaussian likelihood in the core; the noise mean; constant response is null; scale reduction |
| **A2** | [PD] §2.2 (R-b) and §3.3 (constants are maxima over $s_0\le s$); [X] §0 ($M_0\ge(A+1)s$); [PD] §6 Step 0 ($n\ge2s$, so $s_0\le K$); [DES] (v)(W) and [PD] §4(1) ($\min\{p,s_0+m_n(t)\}\le q_n$); [D12] D.1 (transfer level $d_1$); [DES] (P$^+$) ($s_0\le q_n$) | the reference model has at most $s$ predictors; **the baseline $s_0$ of the size clause** |
| **A3** | [X] §0 and §3 ($p\le n^A$ in the union bounds; $n^{(A+1)s_0}\le e^t$); [D12] D.1 ($\log(ep/d)\le(A+1)\log n$, constant $C_T$); [PD] §6 Steps 4–5 ($5p\,e^{-c_2n/L^4}\le5n^Ae^{-c_2n/L^4}$; $n_B$, $n_R$); $p\ge2$ in [PD] §5 | counting models; the design failure is polynomially many exponentially small terms |
| **A4** | [PD] Lemma D-1.1 (window $c=C_qM+1$); [DES] (P), (P$^+$): single predictors for $\mathcal E_1$, the window for $\mathcal E_2(q_n)$, the one signal direction on $S_0$ for $\mathcal E_0$; first sentence in the definitions of $\zeta_j$, $\operatorname{Corr}$ | probability of the design event |
| **A5** | [PD] Lemma D-1.1; [DES] (iii) ($\lambda_{\min}(G_T)\ge c_\psi/8$ on the window); then [DES] (v) for (ND), used in [X] §3, and [DES] (iv)′ for (C) | the sharp rate **and the size clause** in the range $(s_0+\lceil32t/\log n\rceil,m_n(t)]$; the coefficient cost |
| **A6** | [DES] (iv)′ = [BR] Lemma BR: $M_E=2\bar\kappa$, $M_C=16\bar\kappa/c_\psi$ ([PD] §6 Step 4); invariance under scaling ([PD] §6 Step 1) | energy and coefficient cost of the reference model in the core |

Every assumption is used, and each is used for both clauses: the two clauses are bounded through the one set
$\mathrm{Bad}_X$.

### 3.4 Corollary 2(i)

A9′, nonsingular $\operatorname{Var}(x_{\mathcal C})$: makes $\beta^{\mathcal C}$ unique, so it defines $S_0^{\mathcal C}$, the centre of the size clause of (2).

[PM] Lemma R-M1: under **A9′** the candidate data are a literal A1 problem (a), with truth $f_0$ and support
$S_0^{\mathcal C}$ (b); **A10** is its A2 with $s=s_{\mathcal C}$, and $2\le|\mathcal C|\le n^A$ is its A3 (c); the posterior
is the same data set by data set, including the model index and the failure convention, so the $P^*$-probability of
the event is its probability under the law of the candidate data (d). Candidate **A4–A6** are assumed and enter as in
§3.3. Theorem 1 applied to this problem, verbatim, is (2) ([PM] §8.2(i), with the new statement of Theorem 1). This is
the Lemma D⁺ display of [C3] §3.4, with the same $c_H$, $M_0$, $n_0(M)$ and $C_1=C'_\star/C_\star^2$. $C_1$ is a function of $(s_{\mathcal C},A,c_\psi,\bar\kappa)$ ([PD] §3.3, with $s_{\mathcal C}$ for $s$).

### 3.5 A lower bound on the model-size slack (commentary; outside the signed statement)

*Claim.* If $C_1<2c_H$, there is a law sequence with $p\to\infty$ satisfying Theorems 1 and 2(b)'s hypotheses on which (1) fails for every sufficiently large fixed $M$ and all sufficiently large $n$. Consequently constants valid over the whole class (with $s\ge1$) satisfy $C_1\ge2c_H$.

*Sketch (phase 2 line-checks it, or the remark is dropped; the statement does not depend on it).* Take a data set with
a defined posterior and no predictor dropped, and $j\ge1$ with $s_0+j\le K$ and $p\ge2s_0+2j-3$. For $J$ outside $S_0$
with $|J|=j$, the closed form of the model marginal ([T2] Lemma A.2) and [T2] Lemmas A.4(d), (e), A.5 give
$$\frac{\Pi(S_0\cup J\mid D_n)}{\Pi(S_0\mid D_n)}\ \ge\ \frac{w(s_0+j)}{w(s_0)}\,(n+1)^{-j/2},\qquad
\binom{p-s_0}j\frac{w(s_0+j)}{w(s_0)}=\prod_{i=0}^{j-1}\frac{(p-s_0-i)(s_0+i+1)}{(i+1)(2p-1-s_0-i)}\ \ge\ 3^{-j}.$$
Summing over $J$: $\Pi(|S|\ge s_0+j\mid D_n)\ge3^{-j}(n+1)^{-j/2}\,\Pi(S_0\mid D_n)$. Now take a law sequence that
satisfies the hypotheses of Theorem 1 and of Theorem 2(b) with $p\to\infty$ (for example independent standard normal
predictors, $p=n$, one effect of fixed standardised size $b$ with $b^2\le\bar\kappa$). By Theorem 2(b),
$\Pi(S_0\mid D_n)\ge\tfrac12$ with probability tending to one. Fix $M\ge M_0$ and put $j:=\lfloor C_1M\rfloor+1$, so that
$\{|S|>s_0+C_1M\}=\{|S|\ge s_0+j\}$. If $j<2c_HM$, then $\tfrac12\,3^{-j}(n+1)^{-j/2}>n^{-c_HM}$ for all large $n$, and the
event inside $P^*[\cdot]$ has probability tending to one, against the bound $n^{-c_HM}\to0$. So
$\lfloor C_1M\rfloor+1\ge2c_HM$ for every $M\ge M_0$, hence $C_1\ge2c_H$. ∎

For this sequence the proof gives a lower bound that exceeds the proposed posterior tolerance whenever $\lfloor C_1M\rfloor+1<2c_HM$. The illustrative upper witness from note 4 has $C_1/c_H=132$. The sharp ratio is open. The only theorem used in the lower bound is the signed selection result, Theorem 2(b), together with its posterior algebra.

## 4. Delta for the Lean Department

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
  $P^*[\Pi\{d_H(f,f^*)>\epsilon_n\ \text{or}\ |S|>s_0+C_1M\mid D_n\}>n^{-c_HM}]\le n^{-c_HM}$, $\epsilon_n=\sqrt{M\log n/n}$. The constant $C_1$ can be taken to depend on $(s,A,c_\psi,\bar\kappa)$ only."

**L-Δ2. What moves.**

| Item | Old | New |
|---|---|---|
| Hypotheses | A1–A6 (`GaussianLinearModel`, `Sparsity`, `Dimension`, `SubGaussian`, `NoNearCollinearity`, `BoundedSNR`) | unchanged; none added, removed or moved |
| Witnesses | fixed $c_H>0$, $M_0\ge1$ (Lean already has `1 ≤ M0`), chosen before the sequence of laws | one more fixed witness $C_1>0$, chosen with them: after $(s,A,L,c_\psi,\bar\kappa)$, before the sequence of laws, $M$ and $n$. Its value is $C'_\star/C_\star^2$ from the same instance as $c_H$, $M_0$ (with the Lean constants, $33/\mathtt{Cs}^2=132\,c_H$). The statement also says that $C_1$ can be taken to depend on $(s,A,c_\psi,\bar\kappa)$ only. In the present Lean shape every witness is chosen after `L`, so the quantifier order does not express this. To carry it, `C1` is bound before `L`, or is a named function of `(s, A, cψ, κbar)` (in the proof it is `33 / Cs ^ 2`, and `Cs` comes from `dist1_good`, which does not take `L`); or `DECISIONS.md` records that Lean proves the list with `L`. The choice is the Lean Department's. |
| Conclusion | draw event $d_H(f,f^*)>\epsilon_n$ | draw event $d_H(f,f^*)>\epsilon_n\ \lor\ \lvert S\rvert>\lvert S_0\rvert+C_1M$, inside the same single posterior probability. $\lvert S\rvert$: cardinality of the model of the draw; $\lvert S_0\rvert$: cardinality of the population support at row $n$ (`(tr.S0 n).card`) |
| Kept as is | — | $d_H$, $\epsilon_n$, both $n^{-c_HM}$ levels, "fixed $M$, then eventual $n$", $n_0(M)$, the exceptional-data rule (`Exceptional D ∨ …`), the companion's uniform `N M` and local window hypotheses |

**L-Δ3. The old statement is a consequence of the new one.** For every data set and every $C_1$,
$\{d_H>\epsilon_n\}\subseteq\{d_H>\epsilon_n\ \text{or}\ |S|>s_0+C_1M\}$, and the posterior probability is monotone in
the event. The density-only forms therefore follow as corollaries with the same `cH`, `M0` and `N`. The Lean Department decides which declarations keep the names `thm_th_dist` and `thm_th_dist_window`, listed in `Lean/scripts/check.sh`. A retained density-only form gets its own name if the joint form takes the current name.

**L-Δ4. Declarations affected (for planning only; no Lean work was done and nothing below was compiled).**
- `ThmD/Statement.lean`: the quoted paper text.
- `ThmD/Proof.lean`: for the joint theorem and its window companion, add `∃ C1 : ℝ, 0 < C1 ∧ …` (before `∃ N` in the companion, subject to L-Δ2's independence requirement). The Lean Department assigns `thm_th_dist` and `thm_th_dist_window` as described in L-Δ3 and aligns `Lean/scripts/check.sh` with that decision. Inside `postProb` replace
  `epsN M n < dH tr n D S θ v` by its disjunction with `((tr.S0 n).card : ℝ) + C1 * M < (S.card : ℝ)`.
- `Dist/Dist1.lean`, `dist1_good`: its docstring says "the size clause dropped (PROOF.md §6 Step 3 drops it)". The
  clause has to be restored there: predicate
  `Cs * √(t/n) < dH … ∨ ((tr.S0 n).card : ℝ) + 33 * t / Real.log n < (S.card : ℝ)`. The inclusion step ([D12] D.4
  Step 2) then needs item (a) as well as (b): outside `badX`, `S.card ≤ s0 + ⌈32 t / log n⌉ ≤ s0 + 33 t / log n`,
  because $t/\log n\ge M_{0\star}\ge1$ (in Lean `16 ≤ M0s`). Any $C'_\star\ge33$ works.
- `Dist/LemmaX.lean` (`lemmaX`) and `Dist/LemmaX/Defs.lean` (`badX`): unchanged. `badX` already carries the integer
  ceiling `s0 + ⌈32 t / log n⌉₊ < S.card` with `s0 = supSize β`.
- `Dist/Dist1/Pointwise.lean`, `dH_sq_good`: supplies the Hellinger half of the inclusion. The size half currently has no lemma. Bridge `supSize (tr.β n)` to `(tr.S0 n).card` for the population cutoff.
- `Scale/Basic.lean`, `postProb_dH_affine`: the existing joint-event scale lemma applies to the intersection of the good Hellinger and size events. On a defined posterior take its complement (§3.1 Step 1). The response transformation preserves the model and support (`postProb_affineY`, `dH_affine`, `S0_affine`), and the existing `Exceptional D ∨ …` guard covers other data sets.
- Revise the docstrings in `ThmD/Companion.lean`, `ThmD/Proof.lean` and `Dist/Dist1.lean` and the size-clause decision in `Lean/DECISIONS.md`, row L-9.
- `ThmD/NonVacuity.lean`: hypotheses unchanged, so not affected.
- Step 3 arithmetic: with $t=M\log n/\mathtt{Cs}^2$, $33\,t/\log n=(33/\mathtt{Cs}^2)M=C_1M$.

**L-Δ5. Corollary 2(i).** Old: "The conclusion of Thm D holds" for the candidate posterior with $f_0$ and $s_{\mathcal C}$
in the constants. New: display (2), with the candidate witness $C_1$, the candidate model index, and the actual
projected size $|S_0^{\mathcal C}|$ in the draw event; hypotheses A9′, A10, candidate A3–A6 unchanged. No Lean
declaration for Corollary 2 exists on `lean/thm1` (tree read at `721cbf6f`), so nothing compiled depends on it; a
future candidate instance uses its own `tr.S0`. The constant $C_1$ can be taken to depend on $(s_{\mathcal C},A,c_\psi,\bar\kappa)$ only.

**L-Δ6. Wording-only items** (no formal content): "$M_0\ge1$" made explicit; $d_H$ written with a dominating measure;
the plain-English sentences of §1.4. The signature freeze list is in §1.5. Note 3 recovers the previous statement, and note 5 explains the population size appearing in the new predicate.

## 5. Open points

- **O-1. Form of the clause: settled between the provers.** One display with "or", threshold $s_0+C_1M$ centred at the
  actual true (or projected) size, $C_1$ its own constant. It is Lemma D⁺, it is what the proof gives, and it implies
  the two separate displays with one exceptional set. Not taken: two displays (i), (ii) with $s+C_1M$, as in the reader
  form `Wave3/W3-DIST/STATEMENT.md` Theorem A (old A6); and "$132\,c_H$" in place of $C_1$, which would stop being true
  after $c_H$ is decreased.
- **O-2. The number 528** (note 4) is a proof artefact; the paper should say "not sharp" or leave the number out.
- **O-3. The remark of §3.5** is kept outside the statement. Phase 2 line-checks it or drops it.
- **O-4. Corollary 3.** [C3] marks Corollary 3 REVISIT on "a change to either statement" of Theorem 3 or Corollary 2,
  and on changes to the source pins in its signed header. The change here is the one its O-1 asked for. Until the final signature, the pinned Lemma D⁺ remains its input. Once Theorem 1 is signed (final), Corollary 3 is marked REVISIT for citation and pins only, by the rule in its own header. Edits due there, none mathematical: in (II-a), 'Let $c_H$, $M_0$ be the constants of Corollary 2(i) and $C_1$ the constant of Lemma D⁺ (§3.4), which depends only on $(s_{\mathcal C},A,c_\psi,\bar\kappa)$' becomes 'Let $c_H$, $M_0$ and $C_1$ be constants of Corollary 2(i), with $C_1$ depending only on $(s_{\mathcal C},A,c_\psi,\bar\kappa)$'; C.6 cites Corollary 2(i) in place of the pinned lemma; the header pin line, Part D and F-7 follow.
- **O-5. Corollary 2 as a whole** goes through the protocol with Theorem 3. Only item (i) and its plain-English sentence
  are proposed here. The prose rule T-34 in [PM] §8.2 ("Part (i) makes no coefficient or support claim") becomes "no
  claim about which candidates or about coefficients".
- **O-6. Ledger ruling applied.** Main `fb594821` carries the L-05 Test scope for Theorem 1 and its added Evidence (T1 R1 ruling and verifier items 1, 15). L-02 Evidence records the publisher copy, p. 651 (T1 R1 verifier item 4). The eight exact statements, passed statuses and users cells stand. No ledger REVISIT was triggered. The L-05 scope and changed evidence cells are transcribed below.
- **O-7. Prop. NEC.** Its header identifies a fixed-design, in-sample draft. Theorem 1 uses A5 as a sufficient condition. The sentence of [LS] l.149–150 is for Writing and HQ, outside this theorem.
- **O-8. Phase 2 and the signed pins.** Phase 2 does not edit [PD], [PM] or [D12] in place: their pins are inputs of the signed Corollary 3. The final proof of Theorem 1 goes in its own file and cites them at the pins. Write out the strengthened statement, the $C_1$ calculation corresponding to [PD] §3.3, the event of §5, §6 Steps 3 and 5 with the retained-support inclusion and equality on $\mathcal E^+_{\rm des}$ (§3.2), and the candidate transfer corresponding to [PM] §8.2(i). The manager edits [LS] at final signature. Writing's interface is `03_theory.tex` l.229–237 as quoted by `ThmD/Statement.lean`. If HQ instead edits [PD], it re-pins Corollary 3 in the same commit.
- **O-9. Lean on `main`** is two steps behind the proposed text (§4, baselines). For the Lean Department and HQ; not a
  theory issue.
- **O-10. Remaining decisions:** the round-2 judge's fix-check for J1-1, the Haiku ledger check, and phase-1 sign-off by HQ and its two advisers. The round-1 ruling recorded no theorem-breaking finding.

**Ledger cells used for O-6** (main `fb594821`). The model-size clause uses the existing eight exact statements in §2.2.

**L-05 Test**

> Route L (Literature). Implied by a verified stronger condition: the population Riesz condition (4.5) of Zhang and Huang (2008), arXiv:0808.0967v1 p. 14, gives $\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge\rho_*/\rho^*$ for every $T$, so A5 holds on every window with $c_\psi=\rho_*/\rho^*$ (derivation in the theorem file, §2.3). Same type (a floor that may tend to zero on sets of moderate size), with a floor above $c_\psi/n$: Bickel, Ritov and Tsybakov (2009), Assumption 2 and the next paragraph, arXiv:0801.1095v3 pp. 8–9 ($\phi_{\min}(s\log n)>c/\log n$, sample matrix, bounded $\phi_{\max}$); Song and Liang (2015), Condition 3, p. 955 (population floor $\succ\bar r_n\epsilon_n^2$ on sets of $\bar r_n+1$ predictors). Supporting, not nested: Shin, Bhattacharya and Johnson (2018), Assumption 4; Meinshausen and Yu (2009), §2.2.3; Narisetty and He (2014), Condition 4.5. A5 is used in Theorem 2 and is not shown necessary there. Scope for Theorem 1 (a density theorem): the Song and Liang (2015) leg does not apply. Their Condition 3 is a condition of their selection and screening theorem (Theorem 3, p. 956); their density theorems (Theorems 1 and 2, pp. 952–953, and Corollary 1, p. 954) assume no lower bound on an eigenvalue of a Gram or correlation matrix of the predictors. For Theorem 1 the test rests on Zhang and Huang (2008), (4.5), and on Bickel, Ritov and Tsybakov (2009), Assumption 2. In Theorem 1, A5 supplies the Gram floor and the non-degeneracy condition of the proof, used for the rate $\sqrt{\log n/n}$ with a fixed prior and for the model-size clause; it is not shown necessary there. Known limit: an exact linear dependence among at most $c\log n$ predictors (duplicated columns, a full set of dummy columns, compositional parts) violates A5.

**L-05 Evidence**

> T2 phase 1 R1 JUDGE_RULINGS.md (dept/theory-t2 6924d9b1); T2 phase 1 R1 CITE_VERIFY.md (dept/theory-t2 b88f34ef), items 9(c), 13, 1(e), 12, 14, 3(c); T1 phase 1 R1 JUDGE_RULINGS.md (dept/theory-t1 f269b637); T1 phase 1 R1 CITE_VERIFY.md (dept/theory-t1 74cfa620), items 1, 15

**L-02 Evidence**

> T2 phase 1 R1 JUDGE_RULINGS.md (dept/theory-t2 6924d9b1); T2 phase 1 R1 CITE_VERIFY.md (dept/theory-t2 b88f34ef), items 1(b), 3(a), 16 (item 16 read there from a third-party posting of the journal file; re-read in the publisher's journal PDF, p. 651: T1 phase 1 R1 CITE_VERIFY.md (dept/theory-t1 74cfa620), item 4)

## 6. Literature: single list for the Sonnet verifier

Locators refer to the versions named in the verifier records. `T2` = `T2 phase 1 R1 CITE_VERIFY.md` (`dept/theory-t2` `b88f34ef`); `record` = `Dept/t1/phase1/round1/CITE_VERIFY.md` (`74cfa620`). All DOIs confirmed (`CITE_VERIFY.md`), 15 distinct DOIs across 16 items. Items 1–14 document the row tests and their scope. Item 15 answers V-1, and item 16 is related work.

| # | Reference | Exact locator | DOI | Row and role | Record |
|---|---|---|---|---|---|
| 1 | Q. Song and F. Liang (2015). A split-and-merge Bayesian variable selection approach for ultrahigh dimensional regression. *JRSS B* 77(5), 947–972 | model (1), density (2), pp. 947, 950; strict sparsity (4), p. 950; (3) with $\lvert x_j\rvert\le1$ (Theorem 1), pp. 950, 952; Condition 1, p. 953; Condition 3, p. 955; supplement, Corollary S1, p. 16 | 10.1111/rssb.12095 | L-01 supporting; L-02 same form; L-03 supporting; L-04 same type; L-05 selection context only (item 15); L-06 implied-by; L-09 supporting; L-10 same form | T2 items 1(a)–(e), 2(d) |
| 2 | W. Jiang (2007). Bayesian variable selection for high dimensional generalized linear models: convergence rates of the fitted densities. *Ann. Statist.* 35(4), 1487–1511 | set-up, arXiv:0710.3458v1 p. 6 | 10.1214/009053607000000019 | L-01 supporting | T2 item 17 |
| 3 | N. N. Narisetty and X. He (2014). Bayesian variable selection with shrinking and diffusing priors. *Ann. Statist.* 42(2), 789–817 | Condition 4.3, arXiv:1405.6545v1 p. 11; (Condition 4.5: supporting, not nested, for L-05) | 10.1214/14-AOS1207 | L-02, L-10 same form | T2 items 3(a), 3(c) |
| 4 | V. E. Johnson and D. Rossell (2012). Bayesian model selection in high-dimensional settings. *JASA* 107(498), 649–660 | §2, JASA p. 651 | 10.1080/01621459.2012.682536 | L-02, L-10 same form | T2 item 16; record item 4, publisher's journal p. 651 |
| 5 | M. Shin, A. Bhattacharya and V. E. Johnson (2018). Scalable Bayesian variable selection using nonlocal prior densities in ultrahigh-dimensional settings. *Statist. Sinica* 28, 1053–1078 | comment after Assumption 5, arXiv:1507.07106v4 p. 14; (Assumption 4: supporting for L-05) | 10.5705/ss.202016.0167 | L-03 supporting | T2 item 12 |
| 6 | M. Rudelson and S. Zhou (2013). Reconstruction from anisotropic random measurements. *IEEE Trans. Inform. Theory* 59(6), 3434–3447 | Definition 1.5 and Theorem 1.6, arXiv:1106.1151v1 pp. 5–6 (the definition does not state centring) | 10.1109/TIT.2013.2243201 | L-04 implied-by | T2 item 10 |
| 7 | R. Vershynin (2018). *High-Dimensional Probability.* Cambridge University Press | Proposition 2.5.2, author's draft of 20 May 2024, book pp. 24, 27 | 10.1017/9781108231596 | L-04 implied-by (moment equivalence) | T2 item 11 |
| 8 | C.-H. Zhang and J. Huang (2008). The sparsity and bias of the Lasso selection in high-dimensional linear regression. *Ann. Statist.* 36(4), 1567–1594 | (4.5), arXiv:0808.0967v1 p. 14; zero mean is assumed in Proposition 2, not printed with (4.5) | 10.1214/07-AOS520 | L-05 implied-by | T2 item 9(c) |
| 9 | P. J. Bickel, Y. Ritov and A. B. Tsybakov (2009). Simultaneous analysis of Lasso and Dantzig selector. *Ann. Statist.* 37(4), 1705–1732 | Assumption 2 and the next paragraph, arXiv:0801.1095v3 pp. 8–9 | 10.1214/08-AOS620 | L-05 same type | T2 item 13 |
| 10 | J. Fan and J. Lv (2008). Sure independence screening for ultrahigh dimensional feature space. *JRSS B* 70(5), 849–911 | Condition 3 (with Condition 2), arXiv:math/0612857v2 pp. 24–25, used on p. 30 | 10.1111/j.1467-9868.2008.00674.x | L-06 same form | T2 item 15(a) |
| 11 | Y. Yang, M. J. Wainwright and M. I. Jordan (2016). On the computational complexity of high-dimensional Bayesian variable selection. *Ann. Statist.* 44(6), 2497–2532 | Assumption A, (7a), arXiv:1505.07925v1 p. 7 | 10.1214/15-AOS1417 | L-06 same type | T2 item 4(a) |
| 12 | M. J. Wainwright (2009). Sharp thresholds for high-dimensional and noisy sparsity recovery using $\ell_1$-constrained quadratic programming (Lasso). *IEEE Trans. Inform. Theory* 55(5), 2183–2202 | §3 and §3.1, arXiv:math/0605740v1 p. 8 | 10.1109/TIT.2009.2016018 | L-09 implied-by (model only; the candidate implication is derived) | Cor 3 phase 1 R1 `CITE_VERIFY.md` item 7 |
| 13 | H. Cramér (1936). Über eine Eigenschaft der normalen Verteilungsfunktion. *Math. Z.* 41, 405–414 | Satz 1, p. 406 | 10.1007/BF01180430 | L-09, the equivalence sentence; not a test of the row | Cor 3 phase 1 R1 item 9 |
| 14 | P. Bühlmann and S. van de Geer (2015). High-dimensional inference in misspecified linear models. *Electron. J. Stat.* 9(1), 1449–1473 | (A5)(b), arXiv:1503.06426v1 p. 5; Corollary 1 and Proposition 3, p. 8; p. 3 (known limits of L-09) | 10.1214/15-EJS1041 | L-10 same object; L-09 known limits only | B1 phase 1 R2 `CITE_VERIFY.md` V-L10; Cor 3 R1 item 4(c), R2 V-A5b |
| 15 | Song and Liang (2015), item 1 | Theorems 1–2, pp. 952–953, and Corollary 1, p. 954 (density); Condition 3 and Theorem 3, pp. 955–956 (selection and screening) | as item 1 | V-1: no design eigenvalue floor in the density results. Condition 3 is outside the L-05 test for Theorem 1 | answered; record item 15 |
| 16 | I. Castillo, J. Schmidt-Hieber and A. van der Vaart (2015). Bayesian linear regression with sparse priors. *Ann. Statist.* 43(5), 1986–2018 | Theorem 1 (Dimension), arXiv:1403.0735v3 p. 10 | 10.1214/15-AOS1334 | slack multiplicative in $s_0$, fixed design, limit form: related work only | record item 16 |

Supporting items named in the ledger Test of L-05 and not used here: Meinshausen and Yu (2009), §2.2.3 (T2 item 14).
Related work named in the Test of L-09: Grünwald and van Ommen (2017), analogy only (Cor 3 R1 item 10).

**Unreachable sources.** None is needed for a row test or for the sketch.

## 7. Round-2 fixes

| Item | Where fixed | Change |
|---|---|---|
| J1-1 | §§0, 1.2–1.3 directly after (1) and (2), 1.6, 3.4, 4 (L-Δ1, 2, 5), 5 (O-4) | Both statements give the dependence of $C_1$ independently of $L$. The candidate statement now supplies the constants and threshold used by Corollary 3. |
| N-1 | §§1.4, 2.3 (L-05, V-1), 5 (O-6, O-7), 6 (items 1, 15) | A5 supplies the proof's Gram floor and (ND). The density comparison and ledger evidence record its scope. |
| N-2 | §§1.5 note 5, 2.1 A9′, 3.4 | Candidate nonsingularity identifies the projected support. A2 and the A5 window identify the full-model sparse slope. |
| N-3 | §§3.2, 5 (O-8) | Support inclusion on every data set, equality on the good design event. |
| N-4 | §2.3 V-2 | All 136 rows checked against the pinned settings table. The design claim covers S1 and S2. |
| N-5 | §4 L-Δ2–L-Δ4, §5 O-8 | Lean witnesses, declaration names, script guard, pointwise and scale steps, docstrings, decision L-9 and paper interface. |
| N-6 | §§1.5, 3.5, 5 (O-2, O-3) | Signature freeze list recorded. Note 6 and §3.5 give the existential lower-bound claim and its phase-2 check. |
| N-7 | §3.1 step 4 | Transfer dimension uses the raw dimension cap and the actual population support size. |
| N-8 | §3.1 step 1, §4 L-Δ4 | Scale invariance follows by preserving the good intersection and taking its complement. |
| N-9 | §6 header, items 4, 15, 16 | Confirmed DOIs, publisher provenance, answered V-1 and the precise dimension-theorem locator. |
| N-10 | §5 O-4, O-8 | Phase 2 writes a new proof at the existing input pins. The final-signature citation and re-pinning responsibilities are explicit. |
