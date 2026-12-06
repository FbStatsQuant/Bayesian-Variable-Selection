# Theorem 1 (consistency of the fitted density, Thm D), phase 1, round 1: DRAFT_F

Prover-F, 2026-12-06. Protocol: `Docs/HQ/THEORY_PROTOCOL.md`. Brief: `BRIEF_PROVERS.md` (this directory). Worktree
`dept/theory-t1` at `17abb106`. Written without sight of the other prover's draft.
Paths are relative to `Theory_work/` unless they start with `Docs/` or `Lean/`.
[LS] = `Dept/wave1_plan/LOCKED_STATEMENTS.md` (v1.1). [PD] = `Dept/wave2/D/PROOF.md` (v1.1; LF-normalised sha256
`917441014785cc60`, recomputed today). [PM] = `Dept/wave2/M/PROOF.md` (`92a063a7dd52b1b4`). [D12] =
`Wave3/W3-DIST/lemmas/DIST12.md` (`111c31af7990b881`). [X] = `Wave3/W3-DIST/lemmas/X.md`. [DES] =
`Dept/wave2/shared/L-DES.md` (v1.1). [SCA] = `Dept/wave2/shared/L-SCALE.md`. [SC] = `Dept/wave2/shared/L-SCORE.md`.
[BR] = `Dept/a6_snr/BRIDGE.md`. [T2] = `Dept/t2/THM2.md` (signed). [C3] = `Dept/cor3/phase1/PROPOSAL_FINAL.md`
(branch `dept/theory-cor3`). The three shas equal the pins of Lemma D⁺ in [C3] §3.4.
**Theorem 2** = Thm S, **Theorem 3** = Thm M, **Corollary 2** = Cor M1 of [LS].

## 0. Summary

- **One change to the statement.** The posterior event of Theorem 1 becomes
  "$d_H(f,f^*)>\epsilon_n$ **or** $|S|>s_0+C_1M$", with one new fixed constant $C_1$. Same hypotheses (A1–A6), same
  $c_H$, $M_0$, $n_0(M)$, same probability bound. Corollary 2(i) gets the same clause with $|S_0^{\mathcal C}|$. The new
  Corollary 2(i) is Lemma D⁺ of [C3] §3.4, word for word.
- **The old statement follows from the new one** (a smaller event has smaller posterior probability), so nothing that
  cites Theorem 1 breaks.
- **No assumption is added or changed.** L-01 … L-06 for Theorem 1; L-09, L-10 and the candidate forms of L-03 … L-06
  for Corollary 2(i). All are "passed" in the ledger.
- **The existing proof already proves the new statement.** The size clause is in the display the proof uses
  ([D12] (1.1)) and in the proof's good-event lemma ([PD] Lemma D-3.1(c2)); [PD] §6 Step 3 is the only place where it is
  dropped. The density clause itself needs it: the fitted law is compared with the truth only for draws with few
  predictors.
- **New remark, outside the statement (§3.5):** a slack that grows linearly in $M$ is necessary; any valid pair has
  $C_1\ge2c_H$. The proof gives $C_1=132\,c_H$.

## 1. Statement

### 1.1 Setting

- **Data.** $(x_i,y_i)$, $i\le n$, are i.i.d. copies of $(x,y)$, $x\in\mathbb R^p$ in original units ($p$ is the raw
  dimension). $p$ and the law of $(x,y)$ may depend on $n$. A constant is **fixed** if it does not depend on $n$.
- **Truth** (under A1). $y=\alpha^*+x^\top\beta^*+\varepsilon$, $S_0=\operatorname{supp}\beta^*$, $s_0=|S_0|$ ($s_0=0$ is
  allowed), $\zeta_j=(x_j-Ex_j)/\operatorname{sd}(x_j)$. $f^*(x,y)=P_x(dx)\,\phi(y;\alpha^*+x^\top\beta^*,\sigma_*^2)$ is the
  true joint law of a pair.
- **Posterior** (the same working model as in Theorem 2, [T2] §1.1). Take a data set ($n\ge3$) with a non-constant
  response and $p_{\rm ret}\ge2$ predictors that are not constant in the sample. Drop the constant predictors. Let $X$
  be the centred design with every column scaled to squared norm $n-1$, and $\tilde y$ the centred response scaled the
  same way; $\hat s_j$ and $s_y$ are the sample standard deviations removed by the scaling. Models are the sets $S$ of
  retained predictors with $|S|\le K:=\min(p_{\rm ret},\lfloor n/2\rfloor)$. The working model is
  $$\tilde y\mid S,\vartheta_S,\tau^2\sim N_n(X_S\vartheta_S,\tau^2I_n),\qquad\vartheta_S\mid S,\tau^2\sim N\big(0,\ n\tau^2(X_S^\top X_S+I)^{-1}\big),\qquad\tau^2\sim\mathrm{IG}(0.01,0.01),$$
  with prior probability of $S$ proportional to $1\big/\binom{2p_{\rm ret}-1}{|S|}$ on $|S|\le K$.
  A draw $(S,\vartheta_S,\tau^2)$ is reported in original units as $(S,\beta,\sigma^2)$: $\beta_j=s_y\vartheta_j/\hat s_j$
  for $j\in S$, $\beta_j=0$ otherwise (so also for dropped predictors), and $\sigma^2=s_y^2\tau^2$.
  $\Pi(\cdot\mid D_n)$ is the exact posterior of $(S,\beta,\sigma^2)$ ([SC] (2)). It is the target of engine v3.1.1; the
  theorem is about this posterior, not about any sampler or any code. $|S|$ is the number of predictors in the model.
- **The law attached to a draw.** $f(x,y)=P_x(dx)\,\phi\big(y;\ \bar y+(x-\bar x)^\top\beta,\ \sigma^2\big)$, with $\bar y$,
  $\bar x$ the sample means: a new $x$ has its true law and, given $x$, $y$ is normal with the fitted mean and variance.
  $d_H(f,g)=(1-\iint\sqrt{fg})^{1/2}$ (Song and Liang's distance divided by $\sqrt2$).
- **Level and radius.** $M\ge1$ is the level; $\epsilon_n:=\sqrt{M\log n/n}$. $P^*$ is the law of the data.
- **Other data sets** (constant response, or fewer than two non-constant predictors) count as failures: on them every
  posterior probability in a display is read as 1.
- **Thresholds.** A4 and A5 are assumed in the form "for every fixed $c>0$ there is $n_c$" ([LS] §0). $n_c$ is a
  property of the sequence of laws, not of the constants. $C_q:=2(s(A+2)+4)/\log2$.

### 1.2 Theorem 1 (consistency of the fitted density, with the model size)

Assume A1–A6. There are fixed constants $c_H>0$, $M_0$ and $C_1>0$, depending only on $(s,A,L,c_\psi,\bar\kappa)$ (with
$a_0=b_0=0.01$ fixed), such that, for every fixed $M\ge M_0$ and all $n\ge n_0(M)$,
$$P^*\Big[\,\Pi\big\{d_H(f,f^*)>\epsilon_n\ \ \text{or}\ \ |S|>s_0+C_1M\ \big|\ D_n\big\}>n^{-c_HM}\Big]\ \le\ n^{-c_HM},\qquad\epsilon_n=\sqrt{M\log n/n}.$$
Here $n_0(M)$ depends only on $M$, on the constants, and on the index $n_{C_qM+1}$ from which A4 and A5 hold on sets of
at most $(C_qM+1)\log n$ predictors.

### 1.3 Corollary 2(i) (many candidates: density and model size)

Let $\mathcal C=\mathcal C_n$ be fixed before the data are seen, with $2\le|\mathcal C|\le n^A$ for a fixed $A\ge1$.
Assume A9′ and A10, and A4–A6 for the candidate problem, i.e. with
$(x_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C})$ in place of $(x,\beta^*,\sigma_*^2)$ (hypotheses unchanged from
[LS] Cor M1). Then the conclusion of Theorem 1 holds for $\Pi(\cdot\mid D_n^{\mathcal C})$ with $f_0$ in place of $f^*$,
$S_0^{\mathcal C}$ in place of $S_0$, and $s_{\mathcal C}$ in place of $s$ in the constants. In full: there are fixed
$c_H>0$, $M_0$ and $C_1>0$, depending only on $(s_{\mathcal C},A,L,c_\psi,\bar\kappa)$, such that, for every fixed
$M\ge M_0$ and all $n\ge n_0(M)$,
$$P^*\Big[\,\Pi\big\{d_H(f,f_0)>\epsilon_n\ \ \text{or}\ \ |S|>|S_0^{\mathcal C}|+C_1M\ \big|\ D_n^{\mathcal C}\big\}>n^{-c_HM}\Big]\ \le\ n^{-c_HM}.$$
$n_0(M)$ is that of Theorem 1 with the candidate-problem index $n_{C_qM+1}$, $C_q$ computed at $s_{\mathcal C}$.
Corollary 2(ii) is not touched.

### 1.4 Plain English

*Theorem 1.* Except on data sets of total probability at most $n^{-c_HM}$, the posterior gives at most that much
probability to (a) joint laws of $(x,y)$ farther than $\sqrt{M\log n/n}$ from the truth and (b) models with more than
$C_1M$ predictors beyond the number of true ones. So the posterior contracts at the rate $\sqrt{\log n/n}$, and the
models it supports exceed the true model size by at most a fixed number of predictors, however many predictors there
are. Part (b) bounds how many predictors are selected; it does not say that they are the true ones. No beta-min
condition and no fixed eigenvalue floor are needed.

*Corollary 2(i).* If the measured candidates leave normal noise of constant variance behind (A9′), the same holds for
the candidate problem: the fitted law of $(x_{\mathcal C},y)$ is within $\sqrt{M\log n/n}$ of $f_0$, the law built from
the best linear predictor from the candidates, and the fitted models have at most $C_1M$ candidates more than that
predictor uses. This bounds how many candidates are selected. It does not say which, and it says nothing about
individual coefficients.

### 1.5 Notes that travel with the statement

1. **Quantifiers** ([LS] Thm D note 1, unchanged). "For each fixed $M\ge M_0$, for $n\ge n_0(M)$". A single $n_0$ for all
   $M\le\sqrt n/\log n$ is not claimed.
2. **Window and threshold** ([LS] note 2, unchanged). At level $M$ the proof uses A4–A5 on the one window
   $q_n=\min\{p,\lceil C_qM\log n\rceil\}$, a sparse set with $c=C_qM+1$. $n_0(M)=\max\{n_0^{\rm A},n_{C_qM+1},n_M\}$:
   $n_0^{\rm A}$ depends on the constants only, and $n_M$ enforces $\sqrt n/\log n\ge M$ and $n\ge3$ ([PD] §3.3). The size
   clause does not move $n_0(M)$.
3. **The two parts separately.** Since $\{d_H>\epsilon_n\}$ and $\{|S|>s_0+C_1M\}$ are subsets of the event in the
   display, each has posterior probability at most $n^{-c_HM}$ outside the same exceptional set of data. The first is
   the statement of [LS] v1.1, with the same $c_H$, $M_0$, $n_0(M)$.
4. **$C_1$.** In the proof $C_1=C'_\star/C_\star^2$ and $c_H=1/(4C_\star^2)$ ([PD] §3.3). The size constant of the cited
   display is the absolute number 33 ([D12] D.4–D.5), so one may take $C'_\star=33$; then $C_1=132\,c_H\le33$. Like $c_H$
   and $M_0$ it does not involve $L$. It is a proof constant and is not sharp: $M_0\ge16\,C_\star^2$, so the slack $C_1M$
   is at least 528 at every admissible level. What the clause says is that the excess over the true size is bounded by
   a number that does not grow with $n$ or $p$.
5. **$s_0$ in the size clause** is the number of nonzero coordinates of $\beta^*$ (it may vary with $n$ inside
   $\{0,\dots,s\}$, A2). $s_0=0$ is covered: the clause is then $|S|>C_1M$.
6. **A slack of order $M$ is necessary** (§3.5): if $C_1<2c_H$, then on law sequences that also satisfy the hypotheses
   of Theorem 2(b) the display fails, for every large enough level $M$ and all large $n$. In particular "$|S|>s_0$"
   cannot replace the size clause at any level with $c_HM>\tfrac12$.
7. **Not claimed:** which predictors are selected; any statement about individual coefficients (that is Corollary 3);
   the size clause with a slack that does not grow with $M$; the form without A5 (one logarithm slower,
   `Wave3/W3-DIST/STATEMENT.md` DIST-2; stated there under the old A6 and not part of this proposal).
8. **Optional corollary** ([LS] note 3, unchanged): almost-sure form when $c_HM>1$, on one probability space ([PD] §7). It
   now covers both parts.

### 1.6 What changes, and why

| Item | Old ([LS] v1.1) | New |
|---|---|---|
| Theorem 1, constants | "fixed constants $c_H>0$ and $M_0$" | "fixed constants $c_H>0$, $M_0$ and $C_1>0$"; same dependence list $(s,A,L,c_\psi,\bar\kappa)$ |
| Theorem 1, display | $P^*\big[\Pi\{d_H(f,f^*)>\epsilon_n\mid D_n\}>n^{-c_HM}\big]\le n^{-c_HM}$ | $P^*\big[\Pi\{d_H(f,f^*)>\epsilon_n\ \text{or}\ \lvert S\rvert>s_0+C_1M\mid D_n\}>n^{-c_HM}\big]\le n^{-c_HM}$ |
| Theorem 1, hypotheses, $M$, $n_0(M)$, right-hand side | A1–A6; every fixed $M\ge M_0$; $n\ge n_0(M)$; $n^{-c_HM}$ | unchanged |
| Theorem 1, plain English | one sentence on laws | adds the sentence on model size and "it does not say that they are the true ones" |
| Corollary 2(i) | "The conclusion of Thm D holds for $\Pi(\cdot\mid D_n^{\mathcal C})$ with $f_0$ in place of $f^*$, and with $s_{\mathcal C}$ in place of $s$ in the constants." | "… with $f_0$ in place of $f^*$, $S_0^{\mathcal C}$ in place of $S_0$, and $s_{\mathcal C}$ in place of $s$ in the constants", with the display of §1.3 |
| Corollary 2(i), plain English | "This concerns the fitted law only: it says nothing about which candidates are selected, or about individual coefficients." | "This concerns the fitted law and the number of selected candidates. It does not say which candidates are selected, and it says nothing about individual coefficients." |
| Corollary 2, hypotheses; Corollary 2(ii) | — | unchanged |

Nothing else in [LS] changes: A1–A10, §0, Theorems 2 and 3, Corollary 1, Corollary 2(ii).

**Why.**
1. *Standing condition.* Corollary 3 (II-a) consumes Lemma D⁺ ([C3] §3.4, O-1), a display from inside the proof of
   Theorem 1. The judge accepted it on condition that the clause enters the statements of Theorem 1 and Corollary 2(i).
   With §1.3, Lemma D⁺ is Corollary 2(i) itself.
2. *It is already proved.* The proof bounds the joint event (§3.2). Dropping the size clause was a choice of wording.
3. *It is part of the mechanism.* The Hellinger distance is a population quantity. The proof passes from the sample to
   the population only for draws with few predictors ([D12] D.4 Step 2(b)); the size bound is what makes that step
   available. A reader of the old statement cannot see this.
4. *It is information the old statement lacks.* With $p$ up to $n^A$ and a model-size cap of $\lfloor n/2\rfloor$, a
   fitted law can be close to the truth while using many predictors. The clause excludes this.

## 2. Assumptions

### 2.1 Tags

| Assumption | Tag | Used by | Ledger status (not mine) |
|---|---|---|---|
| A1 Gaussian linear model | uses L-01 | Theorem 1 | passed |
| A2 Sparsity | uses L-02 | Theorem 1 | passed |
| A3 Dimension | uses L-03 | Theorem 1; candidate form in Corollary 2(i) | passed |
| A4 Sub-Gaussian predictors | uses L-04 | Theorem 1; candidate form in Corollary 2(i) | passed |
| A5 No near-exact collinearity | uses L-05 | Theorem 1; candidate form in Corollary 2(i) | passed |
| A6 Bounded signal-to-noise ratio | uses L-06 | Theorem 1; candidate form in Corollary 2(i) | passed |
| A9′ Gaussian residual given the candidates | uses L-09 | Corollary 2(i) | passed |
| A10 Sparse pseudo-true model | uses L-10 | Corollary 2(i) | passed |

No NEW row. No CHANGES. The size clause needs no hypothesis beyond those of the old statement. The setting of §1.1
(the working model, the map to original units, the convention for other data sets) defines the object; it is not an
assumption. Rows L-07, L-08 and L-11 onward are not used.

"Candidate form" means the row read for $(x_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C})$. Candidate A4 and A5
follow from the full-design A4 and A5, and candidate A6 from the full-model A1 and A6 with the same $\bar\kappa$
([PM] Lemma R-M1(e)); in Corollary 2(i) they are stated as hypotheses, as in [LS].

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

I verified no citation. Every reference below is the one already recorded in the ledger row, with the verifier's
record it names (`T2 phase 1 R1 CITE_VERIFY.md`, `dept/theory-t2` `b88f34ef`; for L-09, L-10 the Cor 3 and B1 records).
The rows are stated for every fixed window $c$, so the window of Theorem 1 ($c=C_qM+1$) is covered by the same tests
that passed for Theorem 2 ($c=C_q+1$).

| Row | Route | Reference for the verifier (as in the ledger) | Fundamental test | Empirical test |
|---|---|---|---|---|
| L-01 | **F** | Supporting: Song and Liang (2015), model (1), density (2), pp. 947, 950; Jiang (2007), set-up, arXiv:0710.3458v1 p. 6. Items 1(a), 17 | Normal noise is the protocol's own example; this is the model whose likelihood defines the posterior | not used |
| L-02 | **L**, same form and strength | Song and Liang (2015), strict sparsity (4), p. 950; Narisetty and He (2014), Condition 4.3, arXiv:1405.6545v1 p. 11; Johnson and Rossell (2012), §2, JASA p. 651. Items 1(b), 3(a), 16 | none recorded | not used |
| L-03 | **F** | Supporting: Shin, Bhattacharya and Johnson (2018), comment after Assumption 5, arXiv:1507.07106v4 p. 14; Song and Liang (2015), supplement, Corollary S1, p. 16. Items 12, 2(d) | $p\le n^A$ is the protocol's own example | not used |
| L-04 | **L**, implied by a verified stronger condition | Rudelson and Zhou (2013), Definition 1.5 and Theorem 1.6, arXiv:1106.1151v1 pp. 5–6; Vershynin (2018), Proposition 2.5.2; same type: Song and Liang (2015), Condition 1, p. 953. Items 10, 11, 1(d) | none | not used |
| L-05 | **L**, implied by a verified stronger condition; same type | Zhang and Huang (2008), (4.5), arXiv:0808.0967v1 p. 14; Bickel, Ritov and Tsybakov (2009), Assumption 2, arXiv:0801.1095v3 pp. 8–9; Song and Liang (2015), Condition 3, p. 955. Items 9(c), 13, 1(e) | none | not used |
| L-06 | **L**, same form and strength after rescaling | Fan and Lv (2008), Conditions 2–3, arXiv:math/0612857v2 pp. 24–25, used p. 30; Song and Liang (2015), (3) with $\lvert x_j\rvert\le1$, pp. 950, 952; Yang, Wainwright and Jordan (2016), Assumption A (7a), arXiv:1505.07925v1 p. 7. Items 15(a), 1(c), 4(a) | none | not used |
| L-09 | **F**, with **L** for the reading under a larger model | Wainwright (2009, Lasso), §3 and §3.1, arXiv:math/0605740v1 p. 8; Cramér (1936), Satz 1, p. 406. Cor 3 phase 1 R1 `CITE_VERIFY.md` items 7, 6, 9, 4(c), 10 | A9′ is A1 for the candidate data ([PM] Lemma R-M1(a)) | not used |
| L-10 | **L**, same form and strength; same object | The items of L-02; Bühlmann and van de Geer (2015), (A5)(b), arXiv:1503.06426v1 p. 5. B1 phase 1 R2 `CITE_VERIFY.md` V-L10 | none | not used |

**Empirical route.** Not proposed for any row, and no property or threshold is named: every row has a passed
Literature or Fundamental test. The existing numerical check ([PD] §11) is not a credibility test and is not used.

**Two points specific to Theorem 1 that the council may want settled** (both are for the verifier, not claims of mine).
- *V-1 (A5 in a density theorem).* The ledger's "same type" item for L-05, Song and Liang's Condition 3, is the
  condition of their selection theorem. `Wave3/W3-DIST/STATEMENT.md` l.64–65 records that their density theorems
  (Theorems 1–2) carry no condition on the dependence among predictors. So for Theorem 1 the L-05 test rests on its
  first leg (Zhang and Huang (4.5) implies A5 on every window, with $c_\psi=\rho_*/\rho^*$) and on Bickel, Ritov and
  Tsybakov. Request: the verifier records which conditions Song and Liang's Theorems 1 and 2 assume, so that the paper
  can say exactly what Theorem 1 asks that they do not. What A5 buys here: the fixed prior with the sharp rate. Without
  it the fixed-design core fails at the sharp radius (`Wave3/W3-DIST/lemmas/NEC.md`; fixed design, in-sample; its header
  still reads DRAFT and I found no registry row for it), and the proved alternative is one logarithm slower (DIST-2).
- *V-2 (the designs of the paper).* [C3] §2.3 read the simulation specification: rows $N_p(0,\Sigma)$ with
  $\Sigma_{jk}=\rho^{|j-k|}$, $\rho\in\{0,0.35,0.6,0.7\}$, and independent normal noise. For these, A1 holds; A4 holds
  with $L=1$ at every $n$ on every window (Gaussian rows; ledger L-04); A5 holds at every $n$ with
  $c_\psi=(1-|\rho|)/(1+|\rho|)$, because every principal block of this correlation matrix has smallest eigenvalue at
  least $(1-|\rho|)/(1+|\rho|)$ (derived, as in ledger L-07(a)); A6 holds with $\bar\kappa$ the largest population
  signal-to-noise ratio of the grid, a finite number whose value I did not read. So the hypotheses of Theorem 1 hold on
  every simulated design. This is a derivation, not an empirical test. The specification of the $p=10^6$ runs was not
  read ([C3] O-8).

## 3. Sketch

### 3.1 Route (that of [PD], unchanged)

$$\text{L-SCALE}\ \to\ \text{L-DES at }q=q_n(M)\ \to\ \text{[D12] (1.1) at }t=M\log n/C_\star^2\ \to\ \text{Theorem 1}.$$
Fix $M\ge M_0$ and $n\ge n_0(M)$.

1. *Scale* ([PD] §6 Step 1; [SCA] items 4–6). Shifting and rescaling the response by the deterministic
   $(\alpha^*,\sigma_*)$ maps the posterior, the truth and $d_H$ consistently, and leaves the model $S$ unchanged.
   [SCA] item 4 is stated for joint events $\{d_H\in B,\ S\in\mathcal S\}$, so the event of §1.2 is preserved. From here
   $\sigma_*=1$, $\alpha^*=0$.
2. *Design event* ([PD] §6 Step 4; [DES] (P$^+$), (i), (iii), (iv)′, (v)). On a design-only event
   $\mathcal E^+_{\rm des}(q_n)$ of probability at least $1-5n^Ae^{-c_2n/L^4}$: no predictor is dropped, so $p_{\rm ret}=p$
   and the retained support is $S_0$; $\|\mu\|^2\le2\bar\kappa n$ (E); $\|\theta^*\|^2\le(16\bar\kappa/c_\psi)n$ (C); and the
   non-degeneracy condition (ND; $c_D,m_n(t)$) holds, with $c_D=g_0/(1+g_0)$, $g_0=c_\psi/8$.
3. *Fixed-design core* ([X], through [D12] D.4 Step 1). Given a design with (E), (C), (ND) and independent unit
   Gaussian noise, outside a noise event of probability $2e^{-t/2}$ the posterior gives mass at most $e^{-t/2}$ to
   $$\mathrm{Bad}_X=\{\|X_S\theta-\mu\|^2>C_Xt\}\cup\{|v-1|>C_X\sqrt{t/n}\}\cup\{|S|>s_0+\lceil32t/\log n\rceil\}.$$
4. *From the sample to the population* ([D12] D.1–D.3, D.4 Step 2). On the transfer event $\mathcal T_{1,t}$ (design
   only, probability $\ge1-e^{-t}$) and the intercept event $\mathcal I_t$ (probability $\ge1-2e^{-t}$), every draw
   outside $\mathrm{Bad}_X$ has (a) $|S|\le s_0+33t/\log n$ and (b) $d_H^2\le C^2t/n$. (b) uses (a): the difference
   between the fitted and the true coefficient vectors is supported on $S\cup S_0$, at most
   $d_1=2s+\lceil32t/\log n\rceil$ predictors, and the transfer lemma is uniform only over such sparse directions.
5. *Collect* ([PD] Lemma D-3.1(b), (c2), (c3), §6 Step 5). The failure probabilities add up to
   $3e^{-t/2}+5n^Ae^{-c_2n/L^4}\le n^{-c_HM}$, with the design failure counted once; a constant response has
   probability 0.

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
  $\mathrm{Bad}_t=\{d_H>C_\star\sqrt{t/n}\ \text{or}\ |S|>s_0+C'_\star t/\log n\}$ ([PD] §6 Step 3). At
  $t=M\log n/C_\star^2$: $C_\star\sqrt{t/n}=\epsilon_n$, $C'_\star t/\log n=C'_\star M/C_\star^2=C_1M$ and
  $e^{-c_\star t}=n^{-2c_HM}$. So **$\mathrm{Bad}_t$ is the event of §1.2**, with $C_1:=C'_\star/C_\star^2$.
- **Where it was dropped.** Only in [PD] §6 Step 3, by the inclusion $\{d_H>\epsilon_n\}\subseteq\mathrm{Bad}_t$ ([PD]
  §2.4 says so). With the new statement Step 3 is an identity of events, and Step 5 reads
  $\{\Pi(\mathrm{Bad}_t\mid D_n)>n^{-c_HM}\}\subseteq\mathcal G^c\cup\mathcal E^{+c}_{\rm des}\cup\mathcal N$, with the same
  union bound. No lemma, constant or threshold changes.
- **One point to write out in phase 2.** In [D12] the $s_0$ of the size clause is the size of the support among the
  retained columns, which depends on the design. On $\mathcal E^+_{\rm des}$ it equals $|\operatorname{supp}\beta^*|$
  ([PD] Lemma D-3.1(a)); off that event the data set is already a failure. So the $s_0$ of §1.2 is the population one.

### 3.3 Where each assumption is used

| Assumption | Where (file, section) | For what |
|---|---|---|
| **A1** i.i.d. rows | [DES] §3 (events $\mathcal E_1$, $\mathcal E_2$, $\mathcal E_0$); [D12] D.1 (transfer event) | concentration over the design |
| **A1** normal noise, independent of $x$ | [D12] D.4 Step 1 (the core is applied given the design); [D12] D.2 ($\mathcal I_t$); [PD] Lemma D-3.1(b); [PD] §6 Step 1 with [SCA] item 5 | exact Gaussian likelihood in the core; the noise mean; constant response is null; scale reduction |
| **A2** | [PD] §2.2 (R-b) and §3.3 (constants are maxima over $s_0\le s$); [X] §0 ($M_0\ge(A+1)s$); [PD] §6 Step 0 ($n\ge2s$, so $s_0\le K$); [DES] (v)(W) and [PD] §4(1) ($\min\{p,s_0+m_n(t)\}\le q_n$); [D12] D.1 (transfer level $d_1$); [DES] (P$^+$) ($s_0\le q_n$) | the reference model has at most $s$ predictors; **the baseline $s_0$ of the size clause** |
| **A3** | [X] §0 and §3 ($p\le n^A$ in the union bounds; $n^{(A+1)s_0}\le e^t$); [D12] D.1 ($\log(ep/d)\le(A+1)\log n$, constant $C_T$); [PD] §6 Steps 4–5 ($5p\,e^{-c_2n/L^4}\le5n^Ae^{-c_2n/L^4}$; $n_B$, $n_R$); $p\ge2$ in [PD] §5 | counting models; the design failure is polynomially many exponentially small terms |
| **A4** | [PD] Lemma D-1.1 (window $c=C_qM+1$); [DES] (P), (P$^+$): single predictors for $\mathcal E_1$, the window for $\mathcal E_2(q_n)$, the support $S_0$ for $\mathcal E_0$; first sentence in the definitions of $\zeta_j$, $\operatorname{Corr}$ | probability of the design event |
| **A5** | [PD] Lemma D-1.1; [DES] (iii) ($\lambda_{\min}(G_T)\ge c_\psi/8$ on the window); then [DES] (v) for (ND), used in [X] §3, and [DES] (iv)′ for (C) | the sharp rate **and the size clause** in the range $(s_0+\lceil32t/\log n\rceil,m_n(t)]$; the coefficient cost |
| **A6** | [DES] (iv)′ = [BR] Lemma BR: $M_E=2\bar\kappa$, $M_C=16\bar\kappa/c_\psi$ ([PD] §6 Step 4); invariance under scaling ([PD] §6 Step 1) | energy and coefficient cost of the reference model in the core |

Every assumption is used, and each is used for both clauses: the two clauses are bounded through the one set
$\mathrm{Bad}_X$.

### 3.4 Corollary 2(i)

[PM] Lemma R-M1(a)–(d): under A9′ the candidate data are a literal A1 problem with truth $f_0$, support
$S_0^{\mathcal C}$ and the same posterior, data set by data set; A10 is its A2 with $s=s_{\mathcal C}$, and
$2\le|\mathcal C|\le n^A$ is its A3. Candidate A4–A6 are assumed. Theorem 1 applied to this problem, verbatim, is §1.3
([PM] §8.2(i), with the new statement of Theorem 1). **A9′** enters in R-M1(a), (b); **A10** in R-M1(c); candidate
**A3–A6** as in §3.3.

### 3.5 Remark: the slack must grow linearly in $M$ (new; outside the statement)

*Claim.* Let $(c_H,M_0,C_1)$ be any constants for which the display of §1.2 holds on a class of constants with
$s\ge1$. Then $C_1\ge2c_H$.

*Sketch (to be line-checked in phase 2, or the remark dropped).* Take a data set with a defined posterior and no
predictor dropped, and $j\ge1$ with $s_0+j\le K$ and $p\ge2s_0+2j-3$. For $J$ outside $S_0$ with $|J|=j$, the closed
form of the model marginal ([T2] Lemma A.2) and [T2] Lemmas A.4(d), (e), A.5 give
$$\frac{\Pi(S_0\cup J\mid D_n)}{\Pi(S_0\mid D_n)}\ \ge\ \frac{w(s_0+j)}{w(s_0)}\,(n+1)^{-j/2},\qquad
\binom{p-s_0}j\frac{w(s_0+j)}{w(s_0)}=\prod_{i=0}^{j-1}\frac{(p-s_0-i)(s_0+i+1)}{(i+1)(2p-1-s_0-i)}\ \ge\ 3^{-j}.$$
Summing over $J$: $\Pi(|S|\ge s_0+j\mid D_n)\ge3^{-j}(n+1)^{-j/2}\,\Pi(S_0\mid D_n)$. Now take a law sequence that
satisfies the hypotheses of Theorem 1 and of Theorem 2(b) with $p\to\infty$ (for example independent standard normal
predictors, $p=n$, one effect of fixed standardised size $b$ with $b^2\le\bar\kappa$). By Theorem 2(b),
$\Pi(S_0\mid D_n)\ge\tfrac12$ with probability tending to one. Fix $M\ge M_0$ and put $j:=\lfloor C_1M\rfloor+1$, so that
$\{|S|>s_0+C_1M\}=\{|S|\ge s_0+j\}$. If $j<2c_HM$, then $\tfrac12\,3^{-j}(n+1)^{-j/2}>n^{-c_HM}$ for all large $n$, and the
event inside $P^*[\cdot]$ has probability tending to one, against the bound $n^{-c_HM}\to0$. So
$\lfloor C_1M\rfloor+1\ge2c_HM$ for every $M\ge M_0$, hence $C_1\ge2c_H$. ∎

Reading: at the exceptional mass $n^{-c_HM}$ the excess size cannot be bounded by a number independent of $M$. The
proof's $C_1/c_H=132$ lies between the necessary 2 and whatever the sharp value is. This uses the conclusion of
Theorem 2(b) as an input (signed), and nothing about Theorem 1's proof.

## 4. Delta for the Lean Department

**State of the Lean files read.** On `main` (and this worktree), `Lean/SmcBvs/ThmD/Statement.lean` still has the
pre-v1.1 statement (`BoundedEffects tr bbar`, constant list with $\bar b$) with `sorry`, and `Proof.lean` is a stub. On
`lean/thm1` (`721cbf6f`), the statement is at LOCK v1.1 (`BoundedSNR tr κbar`) and is proved in `ThmD/Proof.lean`
(`thm_th_dist`, with the companion `thm_th_dist_window`). The delta below is against the `lean/thm1` version. Against
the `main` file there is one more step, already done on `lean/thm1`: old A6 → new A6 ($\bar b\to\bar\kappa$).

**L-Δ1. Statement text (Theorem 1).**
- Old: "There are fixed constants $c_H>0$ and $M_0$, depending only on $s,A,L,c_\psi,\bar\kappa$ (with $a_0=b_0=0.01$
  fixed), such that, for every fixed $M\ge M_0$ and all $n\ge n_0(M)$,
  $P^*[\Pi\{d_H(f,f^*)>\epsilon_n\mid D_n\}>n^{-c_HM}]\le n^{-c_HM}$, $\epsilon_n=\sqrt{M\log n/n}$."
- New: "There are fixed constants $c_H>0$, $M_0$ and $C_1>0$, depending only on $s,A,L,c_\psi,\bar\kappa$ (with
  $a_0=b_0=0.01$ fixed), such that, for every fixed $M\ge M_0$ and all $n\ge n_0(M)$,
  $P^*[\Pi\{d_H(f,f^*)>\epsilon_n\ \text{or}\ |S|>s_0+C_1M\mid D_n\}>n^{-c_HM}]\le n^{-c_HM}$, $\epsilon_n=\sqrt{M\log n/n}$."

**L-Δ2. What moves.**
- Hypotheses: none added, removed or changed (A1–A6; in Lean `GaussianLinearModel`, `Sparsity`, `Dimension`,
  `SubGaussian`, `NoNearCollinearity`, `BoundedSNR`).
- Quantifiers: one new existential constant $C_1>0$, chosen with $c_H$ and $M_0$: after $(s,A,L,c_\psi,\bar\kappa)$ and
  before the sequence of laws, $M$ and $n$.
- Conclusion: the draw predicate inside the posterior probability gains one disjunct, "$|S|>s_0+C_1M$". $|S|$ is the
  cardinality of the model of the draw; $s_0$ is the cardinality of the population support of $\beta^*$ at row $n$
  (in Lean `(tr.S0 n).card`). The exceptional-data convention, the level $n^{-c_HM}$ on both sides, $\epsilon_n$ and the
  threshold $n_0(M)$ are unchanged.
- Value in the proof: $C_1=C'_\star/C_\star^2$ with $C'_\star=33$; with the Lean constants, $C_1=33/\mathtt{Cs}^2=132\,c_H$.

**L-Δ3. The old statement is a consequence of the new one.** For every data set and every $C_1$,
$\{d_H>\epsilon_n\}\subseteq\{d_H>\epsilon_n\ \text{or}\ |S|>s_0+C_1M\}$, and the posterior probability is monotone in
the event. So the current `thm_th_dist` and `thm_th_dist_window` can be kept, as corollaries of the new forms, with
the same `cH`, `M0`, `N`.

**L-Δ4. Declarations affected (for planning only; no Lean work was done and nothing below was compiled).**
- `ThmD/Statement.lean`: the quoted paper text.
- `ThmD/Proof.lean`, `thm_th_dist` and `thm_th_dist_window`: new existential `C1`, new disjunct. Suggested shape of
  the predicate: `fun S θ v => epsN M n < dH tr n D S θ v ∨ ((tr.S0 n).card : ℝ) + C1 * M < (S.card : ℝ)`.
- `Dist/Dist1.lean`, `dist1_good`: its docstring says "the size clause dropped (PROOF.md §6 Step 3 drops it)". The
  clause has to be kept: predicate
  `Cs * √(t/n) < dH … ∨ ((tr.S0 n).card : ℝ) + 33 * t / Real.log n < (S.card : ℝ)`. The inclusion step ([D12] D.4
  Step 2) then needs item (a) as well as (b): outside `badX`, `S.card ≤ s0 + ⌈32 t / log n⌉ ≤ s0 + 33 t / log n`,
  because $t/\log n\ge M_{0\star}\ge1$ (in Lean `16 ≤ M0s`).
- `Dist/LemmaX.lean`, `lemmaX`: unchanged. Its `badX` already contains `s0 + ⌈32 t / log n⌉₊ < S.card` with
  `s0 = supSize β`.
- Scale step in `ThmD/Proof.lean` (`postProb_affineY`, `dH_affine`, `S0_affine`): the new disjunct does not involve
  $(\theta,v)$ or the response, and the support is unchanged by the affine map; the step should go through for the
  enlarged predicate.
- `ThmD/NonVacuity.lean`: hypotheses unchanged, so not affected.
- Step 3 arithmetic: with $t=M\log n/\mathtt{Cs}^2$, $33\,t/\log n=(33/\mathtt{Cs}^2)M=C_1M$.

**L-Δ5. Corollary 2(i).** Old and new text in §1.6. No Lean declaration for Corollary 2 exists on `lean/thm1` (tree
read at `721cbf6f`), so nothing compiled depends on it.

**L-Δ6. Wording-only items** (no formal content): the plain-English sentences of §1.4; notes 3–7 of §1.5.

## 5. Open points

- **O-1. Form of the clause.** Proposed: one display with "or" (it is Lemma D⁺, it is what the proof gives, and it
  implies the two separate displays with one exceptional set). Alternative not taken: two displays (i), (ii), as in the
  reader form `Wave3/W3-DIST/STATEMENT.md` Theorem A, which has $s+C_1M$ and the old A6.
- **O-2. $C_1$ as its own constant.** The proof gives $C_1=132\,c_H$. I keep $C_1$ separate: a statement with
  "$132\,c_H$" would no longer be true after $c_H$ is decreased. The number 528 in note 4 is a proof artefact; say so in
  the paper or leave the note out.
- **O-3. The remark of §3.5** is new and short. Phase 2 either line-checks it or drops it; the statement does not
  depend on it.
- **O-4. Corollary 3.** [C3] marks Corollary 3 REVISIT on "a change to either statement" of Theorem 3 or Corollary 2,
  and on a change to [PD] §6. The change here is the one its O-1 asked for, and §1.3 equals Lemma D⁺ with the same
  $c_H$, $M_0$, $n_0(M)$, $C_1$. The manager should record that this fulfils the standing condition; the only edit due
  in Corollary 3 is to cite Corollary 2(i) instead of Lemma D⁺.
- **O-5. Corollary 2 as a whole** goes through the protocol with Theorem 3. Only item (i) and its plain-English sentence
  are proposed here. The prose rule T-34 in [PM] §8.2 ("Part (i) makes no coefficient or support claim") becomes "no
  claim about which candidates or about coefficients".
- **O-6. Ledger wording.** No row changes. The Test text of L-05 ends "A5 is used in Theorem 2 and is not shown
  necessary there"; for Theorem 1 the manager may add what V-1 establishes. The "Theorems using it" column already
  lists Thm D for L-01 … L-06.
- **O-7. Prop. NEC** (`Wave3/W3-DIST/lemmas/NEC.md`): [LS] says the paper claims the necessity of A5 for density through
  it. Its header reads DRAFT and I found no registry row. Theorem 1 does not use it. If the paper keeps the necessity
  sentence, its check status should be confirmed.
- **O-8. Phase 2 edits, if phase 1 is signed** (no mathematics changes): [PD] §0 (statement), §2.4 (the sentence "Thm D
  has no size clause"), §3.3 (add $C_1$), §5 (definition of $\mathfrak E_n$), §6 Steps 3 and 5; [PM] §8.2(i); [LS] Thm D,
  Cor M1(i) and its plain English. The identification of the retained and population $s_0$ (§3.2, last bullet) is
  written out.
- **O-9. Lean on `main`.** The Lean statement file on `main` is two steps behind the proposed text (L-Δ, first
  paragraph). This is for the Lean Department and HQ, not a theory issue.

## 6. Literature; unreachable sources

All items except 15 and 16 are the references already in ledger rows L-01 … L-06, L-09, L-10, with the verifier
records named there. I add no new source to any credibility route. DOIs are given from memory for the Haiku locator
to confirm.

| # | Reference | DOI | Row / use |
|---|---|---|---|
| 1 | Q. Song and F. Liang (2015). A split-and-merge Bayesian variable selection approach for ultrahigh dimensional regression. *JRSS B* 77(5), 947–972 | 10.1111/rssb.12095 | L-01, L-02, L-03, L-04, L-05, L-06; V-1 |
| 2 | W. Jiang (2007). Bayesian variable selection for high dimensional generalized linear models: convergence rates of the fitted densities. *Ann. Statist.* 35(4), 1487–1511; arXiv:0710.3458 | 10.1214/009053607000000019 | L-01 |
| 3 | N. N. Narisetty and X. He (2014). Bayesian variable selection with shrinking and diffusing priors. *Ann. Statist.* 42(2), 789–817; arXiv:1405.6545 | 10.1214/14-AOS1207 | L-02, L-10 |
| 4 | V. E. Johnson and D. Rossell (2012). Bayesian model selection in high-dimensional settings. *JASA* 107(498), 649–660 | 10.1080/01621459.2012.682536 | L-02, L-10 |
| 5 | M. Shin, A. Bhattacharya and V. E. Johnson (2018). Scalable Bayesian variable selection using nonlocal prior densities in ultrahigh-dimensional settings. *Statist. Sinica* 28, 1053–1078; arXiv:1507.07106 | 10.5705/ss.202016.0167 | L-03 |
| 6 | M. Rudelson and S. Zhou (2013). Reconstruction from anisotropic random measurements. *IEEE Trans. Inform. Theory* 59(6), 3434–3447; arXiv:1106.1151 | 10.1109/TIT.2013.2243201 | L-04 |
| 7 | R. Vershynin (2018). *High-Dimensional Probability.* Cambridge University Press | 10.1017/9781108231596 | L-04 |
| 8 | C.-H. Zhang and J. Huang (2008). The sparsity and bias of the Lasso selection in high-dimensional linear regression. *Ann. Statist.* 36(4), 1567–1594; arXiv:0808.0967 | 10.1214/07-AOS520 | L-05 |
| 9 | P. J. Bickel, Y. Ritov and A. B. Tsybakov (2009). Simultaneous analysis of Lasso and Dantzig selector. *Ann. Statist.* 37(4), 1705–1732; arXiv:0801.1095 | 10.1214/08-AOS620 | L-05 |
| 10 | J. Fan and J. Lv (2008). Sure independence screening for ultrahigh dimensional feature space. *JRSS B* 70(5), 849–911; arXiv:math/0612857 | 10.1111/j.1467-9868.2008.00674.x | L-06 |
| 11 | Y. Yang, M. J. Wainwright and M. I. Jordan (2016). On the computational complexity of high-dimensional Bayesian variable selection. *Ann. Statist.* 44(6), 2497–2532; arXiv:1505.07925 | 10.1214/15-AOS1417 | L-06 |
| 12 | M. J. Wainwright (2009). Sharp thresholds for high-dimensional and noisy sparsity recovery using $\ell_1$-constrained quadratic programming (Lasso). *IEEE Trans. Inform. Theory* 55(5), 2183–2202; arXiv:math/0605740 | 10.1109/TIT.2009.2016018 | L-09 |
| 13 | H. Cramér (1936). Über eine Eigenschaft der normalen Verteilungsfunktion. *Math. Z.* 41, 405–414 | 10.1007/BF01180430 | L-09 |
| 14 | P. Bühlmann and S. van de Geer (2015). High-dimensional inference in misspecified linear models. *Electron. J. Stat.* 9(1), 1449–1473; arXiv:1503.06426 | 10.1214/15-EJS1041 | L-10 |
| 15 | I. Castillo, J. Schmidt-Hieber and A. van der Vaart (2015). Bayesian linear regression with sparse priors. *Ann. Statist.* 43(5), 1986–2018; arXiv:1403.0735 | 10.1214/15-AOS1334 | **New, optional, not a route.** Related work for the form of a model-size clause: their "dimension" theorem (I recall it as Theorem 1; number to be confirmed by the verifier before any use in the paper) |
| 16 | Song and Liang (2015), Theorems 1 and 2 (item 1) | as item 1 | **New request V-1:** which conditions these two theorems assume |

**Unreachable sources.** None is needed. The ledger notes that item 4 was read from a third-party posting of the
journal file and that the L-02 route does not depend on it.
