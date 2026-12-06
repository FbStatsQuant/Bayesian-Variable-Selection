# Theorem 2 + Corollary 1, phase 1, round 1: MERGED (Prover-F2, merge of DRAFT_F and DRAFT_A)

Prover-F2, 2026-12-05. Inputs: `DRAFT_F.md` and `DRAFT_A.md` (dept/theory-t2, 6524fee4). Brief: `BRIEF_PROVERS.md`.
Protocol: `Docs/HQ/THEORY_PROTOCOL.md`. Paths are relative to `Theory_work/` unless they start with `Docs/`.
[LS] = `Dept/wave1_plan/LOCKED_STATEMENTS.md` (v1.1). [PF] = `Dept/wave2/S/PROOF.md` (PROOF@0.4, DEFINITIVE, with the
LOCK v1.1 edit). [FL] = `Dept/wave2/shared/L-FLOOR.md`. [T03R] = `Wave3/W3-T03ACC/sources/W1-T03R/PROOF.md`.
[P3] = `Old_Projects/New_BVS_Headquarters/branch_snapshots/main@c4ef0dc/Docs/Theory/proofs/T03_A2_selection_consistency/PROOF_v2.tex`.
P17 = `Dept/writing_answers/PRECEDENTS_2026-11-17.md`. PN = `Dept/song_assumptions/PRECEDENTS_NEW.md`.
SDA = `Dept/song_assumptions/SIMULATION_DATA_ANALYSIS.md`.
Nothing in this file is verified in the sense of the protocol. Every literature item is for the Sonnet verifier.

## Merge notes

**Choice.** A unified version. The two drafts agree on the statement's core (Thm S and Cor S1 of [LS] v1.1), on the
seven ledger rows, all tagged "uses", and on the proof route. The base text is DRAFT_F; the items below come from A2.

**Taken from A2.**
1. The row for Corollary 1 as a separate line of the tag table ("uses L-07(b), sufficient special case"), and its
   comparator: Fan and Lv (2008), Condition 3 at $\kappa=0$ (§2.1, §2.3).
2. The precise form of the implication for A5: the population condition (4.5) of Zhang and Huang gives a correlation
   floor $\rho_*/\rho^*$ after standardisation (§2.3, L-05). DRAFT_F said "the lower half of (4.5)", which was loose.
3. A Fundamental reading of A2 (sparsity defines the regime), kept beside the Literature route (§2.3, L-02).
4. Two statement sentences: the name of the model prior (a Beta$(1,p_{\rm ret})$ mixture of independent inclusion
   indicators, truncated at $K$), and "if $J_n=\emptyset$ the inclusion event has posterior probability one" (§1.1, §1.2).
5. For the simulations: the bound over *all* coordinates with $\varphi=1$, which shows that $J_n$ is empty in every
   simulated cell, so part (a) is not reached either; the planned $n=400$ cell at $p=10^6$; the sentence "a numerical
   detection boundary cannot be read from the sufficient constant" (§4.5).
6. Extra places for the verifier in three papers (Fan–Lv pp. 24, 30; Yang–Wainwright–Jordan Corollary 1 with (9a)),
   open links for each paper, and two pointers to where the constant is written in the paper files (§4.3, §6).

**Conflicts and their resolution.**

| # | Point | DRAFT_F | DRAFT_A | Resolution |
|---|---|---|---|---|
| C1 | Statement | [LS] + Δ1 (formula for $C_*$) + Δ2 (expectation bound in (b)) | [LS] as locked; writes the formula for $C_*$; calls the mean-loss form "supplementary" | The base statement is the locked one. Δ1 and Δ2 are **explicit proposals for the judge** (§1.5). A2 already writes $C_*$ by formula, so Δ1 is common ground. Δ2 is F2's proposal; A2 does not oppose it and cites the same proof step |
| C2 | Route for L-02 | Literature | Fundamental | Both are offered. Literature is the primary proposal (three exact items); the Fundamental reading is stated. The judge picks |
| C3 | Routes for L-04 … L-07 | Literature, several items per row | Literature, one or two items per row | Same route. One consolidated list (§6), with the items a route rests on marked **core** |
| C4 | Size of the simulation gap | "43 to 47 times below" (S1), "66 to 132" (1M) | "every ratio below 9" against "at least 106" (S1); "below 5.4" against "at least 111.4" (1M) | Not a contradiction: different inputs. Settled in §4.5 with one formula, the inputs named, and one table |
| C5 | Description of the prior on models | proportional to $1/\binom{2p_{\rm ret}-1}{\lvert S\rvert}$ | Beta$(1,p_{\rm ret})$ mixture of Bernoulli indicators, truncated | The same prior ($\int_0^1\theta^k(1-\theta)^{p-k}\,p(1-\theta)^{p-1}d\theta=\tfrac12/\binom{2p-1}{k}$). Both descriptions are given |

No proposal in this file changes a ledger row. The one idea that would weaken a row (O-4) is recorded as an open
point for the judge and is not proposed.

## 0. Summary

- **Statement.** Thm S and Cor S1 of [LS] v1.1. Two separable proposals for the judge: **Δ1** (wording: $C_*$ written
  out) and **Δ2** (strengthening of (b), already proved in [PF] Step 6: $E^*\{1-\Pi(S_0\mid D_n)\}\le C_Er_n$, hence
  $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\ge1-2C_Er_n$ in place of "$\to1$").
- **Assumptions.** Seven ledger rows, all "uses": L-01 … L-06, L-07(a), L-07(b). No NEW, no CHANGES, no REVISIT.
- **Credibility.** Fundamental: L-01, L-03. Literature: L-02 (Fundamental also argued), L-04, L-05, L-06, L-07(a),
  L-07(b) (form and rate). No Empirical route; no experiment proposed.
- **Sketch.** Every assumption is used; §3.1 gives file, step and lines.
- **Beta-min.** Form and rate standard. The constant is not sharp: $C_{\rm sel}(1,1)\approx45.3$,
  $C_{\rm sel}(10,1)\approx106.1$, $C_{\rm sel}(5,2)\approx111.4$; failure is proved only below $\sqrt2$. No simulated
  signal reaches the threshold: the gap is a factor 43 to 280 in S1 and 86 to 220 at $p=10^6$ (§4.5).

## 1. Statement

### 1.1 Setting

- **Data.** $(x_i,y_i)$, $i\le n$, are i.i.d. copies of $(x,y)$, $x\in\mathbb R^p$ in original units ($p$ is the raw
  dimension). $p$ and the law of $(x,y)$ may depend on $n$. A constant is **fixed** if it does not depend on $n$.
- **Truth** (under A1). $y=\alpha^*+x^\top\beta^*+\varepsilon$, $S_0=\operatorname{supp}\beta^*$, $s_0=|S_0|$,
  $\zeta_j=(x_j-Ex_j)/\operatorname{sd}(x_j)$. Standardised effect: $b_j:=|\beta^*_j|\operatorname{sd}(x_j)/\sigma_*$;
  $b_{\min}:=\min_{j\in S_0}b_j$.
- **Posterior.** Take a data set with a non-constant response and $p_{\rm ret}\ge2$ predictors that are not constant
  in the sample. Drop the constant predictors. Let $X$ be the centred design with every column scaled to squared norm
  $n-1$, and $\tilde y$ the centred response scaled the same way. Models are the sets $S$ of retained predictors with
  $|S|\le K:=\min(p_{\rm ret},\lfloor n/2\rfloor)$. The working model is
  $$\tilde y\mid S,\beta_S,\sigma^2\sim N_n(X_S\beta_S,\sigma^2I_n),\qquad\beta_S\mid S,\sigma^2\sim N\big(0,\ n\sigma^2(X_S^\top X_S+I)^{-1}\big),\qquad\sigma^2\sim\mathrm{IG}(0.01,0.01),$$
  with prior probability of $S$ proportional to $1\big/\binom{2p_{\rm ret}-1}{|S|}$ on $|S|\le K$. This is the
  Beta$(1,p_{\rm ret})$ mixture of independent inclusion indicators, restricted to $|S|\le K$ and renormalised.
  $\Pi(S\mid D_n)$ is the exact marginal posterior of $S$ in this model; a set containing a dropped predictor has
  probability 0. (Closed form: `Dept/wave2/shared/L-SCORE.md` (1)(a). This is the target of engine v3.1.1; the theorem
  is about this posterior, not about any sampler or any code.)
  $\mathrm{PIP}_j=\Pi(j\in S\mid D_n)$; $\mathrm{HPM}=\arg\max_S\Pi(S\mid D_n)$ (any tie rule);
  $\mathrm{MPM}=\{j:\mathrm{PIP}_j>1/2\}$.
- $r_n:=\sqrt{\log n/n}$; $t_{n,p}:=\sqrt{\log(p\sqrt n)/n}$. $P^*$, $E^*$: probability and expectation under the truth.
- **Other data sets** (constant response, or fewer than two non-constant predictors) count as failures in every
  probability, and the loss $1-\Pi(\cdot\mid D_n)$ is set to 1 on them in every expectation.
- **Constants.** $j_0(k):=\lceil(2A+1)k\rceil+1$,
  $$\textbf{[Δ1]}\quad C_*(k,A):=2k+3\big[A\,j_0(k)+k+\log(j_0(k)+1)+1\big],\qquad c_0(s,A):=\max_{1\le k\le s}\max\{4C_*(k,A),\ 32[k(A+1)+2]\},$$
  $$C_{\rm sel}(s,A):=4\sqrt{c_0(s,A)},\qquad C_q:=2(s(A+2)+4)/\log2 .$$
  $n_{C_q+1}$ is the index from which A4 and A5 hold on sets of at most $(C_q+1)\log n$ predictors.

### 1.2 Theorem 2 (selection consistency)

Assume A1–A6 with $1\le s_0\le s$, and A7′(a). Fix a constant $C_\beta>C_{\rm sel}(s,A)$.

- **(a) Inclusion of strong predictors, with no lower bound on the other effects.** Let
  $J_n:=\{j\in S_0:\ \varphi\,b_j\ge C_\beta\,t_{n,p}\}$, a deterministic set. Then
  $$\Pi(S\supseteq J_n\mid D_n)=1-O_P(r_n),\qquad\text{hence}\qquad\max_{j\in J_n}(1-\mathrm{PIP}_j)=O_P(r_n).$$
  If $J_n=\emptyset$, the inclusion event has posterior probability one and there is nothing to prove.
- **(b) Exact selection.** Suppose also that A7′(b) holds with this $C_\beta$ from its index $n_\beta$ on (so $J_n=S_0$
  for $n\ge n_\beta$). Then, along $n\ge n_\beta$,
  $$1-\Pi(S_0\mid D_n)=O_P(r_n),\qquad\max_{1\le j\le p}|\mathrm{PIP}_j-\mathbf 1\{j\in S_0\}|\le1-\Pi(S_0\mid D_n)\ \text{ for every data set},$$
  and $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\to1$.

*Meaning of $O_P$, with every starting index shown ([LS] note (5)).* For every $\varepsilon>0$ there are
$K_\varepsilon$, $n'_\varepsilon$, depending only on $\varepsilon$ and $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$, such
that the probability of a failure (an excluded data set, or a loss above $K_\varepsilon r_n$) is at most $\varepsilon$:
in (a) for every $n\ge\max\{n_{C_q+1},n'_\varepsilon\}$; in (b) for every $n\ge\max\{n_{C_q+1},n_\beta,n'_\varepsilon\}$.

> **Proposal Δ2 (for the judge; separable).** In (b), add: there are $C_E$, $n_E$, depending only on
> $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$, such that for every $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$
> $$E^*\{1-\Pi(S_0\mid D_n)\}\le C_E\,r_n ,$$
> and replace "$P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\to1$" by "$P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\ge1-2C_E\,r_n$" for the
> same $n$. The in-probability claim of (b) then holds with the explicit constant $K_\varepsilon=C_E/\varepsilon$
> (Markov's inequality).

*Plain English.* (a) Every true predictor whose standardised effect is above the threshold is included with posterior
probability close to one, however small the other true effects are. (b) If every true effect is above the threshold,
the posterior probability of the exact true model is $1-O(\sqrt{\log n/n})$; every inclusion probability is within
that distance of 0 or 1; and the highest-probability model and the median-probability model both equal the true model
with probability tending to one (with Δ2: except on data sets of total probability $O(\sqrt{\log n/n})$).

### 1.3 Corollary 1 (fixed effects)

Assume A1–A6 with $1\le s_0\le s$, and A7′(a). If $b_{\min}\ge\underline b$ for a fixed $\underline b>0$, the conclusions
of Theorem 2(b) hold with $C_\beta:=C_{\rm sel}(s,A)+1$ and $n_\beta\le n^*(\underline b,\varphi,A,s)$, the least $n\ge3$
with $(C_{\rm sel}+1)\sqrt{(A+\tfrac12)\log n/n}\le\varphi\,\underline b$.

*Plain English.* If every true standardised effect is at least a fixed size, however small, the true model is
recovered exactly. $C_{\rm sel}$ does not appear in the hypothesis; it only moves the index $n^*$ from which the
conclusion is claimed. $\underline b$ is a standardised bound: raw coefficients and the predictor and noise scales may
vary with $n$, and a fixed raw effect with $\operatorname{sd}(x_j)\to0$ can be undetectable.

### 1.4 Notes that travel with the statement ([LS] notes, kept)

1. $C_{\rm sel}$ is a proof constant and is not sharp (§4). The inequality $C_\beta>C_{\rm sel}$ is strict.
2. $J_n$ is defined by population effects and may be empty. $s_0=0$ is not claimed.
3. The rate in (b) cannot be improved by more than $\sqrt{\log n}$: on every data set with a non-constant response and
   no predictor dropped, if $1\le s_0<p$ and $s_0+1\le K$, then $1-\Pi(S_0\mid D_n)\ge1/(1+\sqrt{n+1})$ (Prop. LB,
   `INFRA/registry/claims.tsv:346`). With Δ2 the expectation is between orders $n^{-1/2}$ and $\sqrt{\log n/n}$.
4. Some lower bound on $C_\beta$ is necessary for this posterior: with two independent standard normal predictors and
   one effect $C_\beta\sqrt{\log(2\sqrt n)/n}$, $C_\beta<\sqrt2$, the posterior probability of the true model tends to
   0 in probability ([LS] Cor M1(ii); proof: the paper's Lemma `lem:B-aux-below`, fixed in
   `Dept/proofs_fix2/PROOFS_FIXES_R2.md` G2, G5).
5. Free consequence, for the prover of Theorem 5 (not in the statement): for every data set and every set $B$ of
   models, $|\Pi(B\mid D_n)-\mathbf 1\{S_0\in B\}|\le1-\Pi(S_0\mid D_n)$ (`Dept/wave2/shared/L-POST.md` 1). With Δ2, the
   rule "$\mathrm{PIP}_j>q$" returns $S_0$ with probability at least $1-C_Er_n/\min(q,1-q)$ for any fixed $q\in(0,1)$.
6. Not claimed: a bound uniform over all laws at a single $n$; an expectation bound in (a); the null model.

### 1.5 Proposals against [LS] v1.1 (for the judge)

| # | Proposal | Kind | Why | Source | Provers |
|---|---|---|---|---|---|
| Δ1 | "$C_*$ the T03 proof constant" becomes the formula for $C_*(k,A)$ | wording; no content | A statement whose only constant points into an archived proof is not readable on its own | `Wave3/W3-T03ACC/sources/P3/STATEMENT.md:21`. Checked: it reproduces $c_0(5,2)=775.55$, $C_{\rm sel}=111.39$ and $49.82$ of [LS] note (1). The same formula is in `Dept/proofs_fix/tex/fragments/05c_F2_csel_eq.tex`, `05d_F2_csel_remark.tex` and `Docs/Writing/manuscript/sections/appendices.tex`, "Explicit constants" | both |
| Δ2 | The boxed text of §1.2 | strengthening of the conclusion; no assumption changes | Proved and council-passed ([LS] note (7) named it the "target for DEFINITIVE"). It gives exact recovery a rate, and with note 3 it is two-sided up to $\sqrt{\log n}$ | [PF] Step 6, l.188–217, with $C_E=C^\circ+1$, $n_E=\max\{n'',n_{A,L}\}$; then Markov's inequality and L-POST 2 on $\{1-\Pi(S_0\mid D_n)<\tfrac12\}$ | F2 proposes; A2 lists it as supplementary |
| Δ0 | The setting writes the posterior by formula ([LS] §0: "the method as coded") | wording; same object | Readable on its own; no claim about code inside the theorem | `Dept/wave2/shared/L-SCORE.md` Setting, (1)(a), (2)(a) | both |

Everything else, including all assumptions, part (a) and Cor S1, is unchanged. If Δ2 is rejected, the statement of
§1.2 stands as printed and phase 2 is a proof-matches check. If Δ2 is accepted, phase 2 has one more item: [PF] Step 6
against the boxed sentence, plus the Markov step.

## 2. Assumptions

### 2.1 Tags

| Assumption | Tag | Used by | Route |
|---|---|---|---|
| A1 Gaussian linear model | uses L-01 | (a), (b), Cor 1 | Fundamental |
| A2 Sparsity (the statement adds $1\le s_0$) | uses L-02 | (a), (b), Cor 1 | Literature; Fundamental also argued |
| A3 Dimension | uses L-03 | (a), (b), Cor 1 | Fundamental |
| A4 Sub-Gaussian predictors | uses L-04 | (a), (b), Cor 1 | Literature |
| A5 No near-exact collinearity | uses L-05 | (a), (b), Cor 1 | Literature |
| A6 Bounded signal-to-noise ratio | uses L-06 | (a), (b), Cor 1 | Literature (and Fundamental) |
| A7′(a) Small-set floor | uses L-07, part (a) | (a), (b), Cor 1 | Literature |
| A7′(b) Beta-min | uses L-07, part (b) | (b). In (a) it is not assumed: its threshold only defines $J_n$ | Literature (form and rate) |
| Cor 1: $b_{\min}\ge\underline b>0$, fixed | uses L-07, part (b) (sufficient special case; no new row) | Cor 1 | Fundamental (it defines the corollary); Literature comparators |

No NEW row and no CHANGES. Three things in the statement are not assumptions on the law of the data and get no row:
the restriction $1\le s_0$ (scope), the quantifier $C_\beta>C_{\rm sel}(s,A)$ (L-07 itself says it sits in the theorem),
and the definition of the posterior (§1.1; open point O-5). The theorem uses A4 and A5 on one window only, $c=C_q+1$;
the ledger rows ask for every fixed $c$, which is more than needed and is kept so that the rows stay shared with
Theorem 1. L-08 … L-10 (misspecification) and L-11 onward (sampler) are not used.

### 2.2 Text (copied from `Theory_work/LEDGER.md`, rows L-01 … L-07)

- **L-01.** **A1 (Gaussian linear model).** The pairs $(x_i,y_i)$ are i.i.d. copies of $(x,y)$, and $y=\alpha^*+x^\top\beta^*+\varepsilon$ with $\varepsilon\sim N(0,\sigma_*^2)$ independent of $x$ and $\sigma_*^2>0$. The quantities $\alpha^*,\beta^*,\sigma_*$ and $P_x$ may depend on $n$.
- **L-02.** **A2 (Sparsity).** $s_0\le s$ for a fixed integer $s\ge0$. $s_0$ may vary with $n$ inside $\{0,\dots,s\}$; constants are maxima over this range.
- **L-03.** **A3 (Dimension).** $2\le p\le n^A$ for a fixed $A\ge1$.
- **L-04.** **A4 (Sub-Gaussian predictors).** Every predictor has positive finite variance. There is a fixed $L\ge1$ such that, for every fixed $c>0$, there is $n_c$ with $E\exp(t\,w^\top\zeta)\le\exp\{L^2t^2\operatorname{Var}(w^\top\zeta)/2\}$ for all $n\ge n_c$, every $t\in\mathbb R$ and every $w\in\mathbb R^p$ supported on a set of at most $c\log n$ predictors.
- **L-05.** **A5 (No near-exact collinearity).** There is a fixed $c_\psi>0$ such that, for every fixed $c>0$, there is $n_c$ with $n\,\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge c_\psi$ for all $n\ge n_c$ and every nonempty set $T$ of at most $c\log n$ predictors.
- **L-06.** **A6 (Bounded signal-to-noise ratio).** There is a fixed $\bar\kappa>0$ with $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\,\sigma_*^2$.
- **L-07.** **A7′ (Identifiability and signal), replaces A7.** Put $j_0:=\lceil(2A+1)s_0\rceil+1$. **(a) Small-set floor (anchored at the true model).** $\lambda_{\min}\{\operatorname{Corr}(x_{S_0\cup J})\}\ge\varphi^2$ for every set $J$ of at most $j_0$ predictors outside $S_0$, for a fixed $\varphi\in(0,1]$ (used with $s_0\ge1$, so $S_0\cup J\neq\emptyset$). Sets are subsets of $\{1,\dots,p\}$, so their size is automatically at most $\min\{p,s_0+j_0\}$. **(b) Beta-min.** $\varphi\,b_{\min}\ge C_\beta\sqrt{\log(p\sqrt n)/n}$ for a fixed constant $C_\beta$. The assumption only names $C_\beta$; the quantifier "$C_\beta>C_{\rm sel}(s,A)$" sits in the theorem (Fable memo 1.5). With $\varphi$ inside, $C_{\rm sel}$ depends only on $(s,A)$. The condition may hold only from some index on; $n_\beta$ is the least integer such that (b) holds at every $n\ge n_\beta$ ($n_\beta=1$ if it holds at every $n$; §0, Thm S note 5).

### 2.3 Credibility, assumption by assumption

Item numbers refer to the list of §6. "Earlier check" there means a check recorded in P17 or PN before this protocol;
it is not the protocol's verification. "(derived)" = a one-line argument of the provers, given so that the council
can check it; it is not a literature claim.

**L-01 (A1). Route: Fundamental.** Normal noise is one of the protocol's two examples. The method's likelihood is the
Gaussian linear model, so A1 says that the model behind the posterior is correct (homoscedastic Gaussian regression),
with a random design; it also fixes the law under which recovery is asserted. It is Song and Liang's model (item 1).
The proof needs exact normality in three places (§3.1, row A1); no robustness to the noise law is claimed.

**L-02 (A2), with $s_0\ge1$. Route: Literature; Fundamental also argued.** Literature, same form and strength (a fixed
bound on the size of the true model): Song and Liang (2015), strict sparsity (4) (item 1); Narisetty and He (2014),
Condition 4.3, "the size of the true model $|t|$ is fixed" (item 3); Johnson and Rossell (2012), §2, "The dimension of
the true model is regarded as fixed" (item 16). Ours lets $s_0$ move inside $\{1,\dots,s\}$. Fundamental reading (A2):
a bounded number of active predictors defines the sparse regime of the result, and the theorem quantifies over their
locations and strengths. $s_0\ge1$ restricts the claim; it is not a condition to be believed (O-6).

**L-03 (A3). Route: Fundamental.** $p\le n^A$ is the protocol's other example: the high-dimensional regime, chosen
deliberately; any fixed exponent is allowed. Supporting literature, optional: Shin, Bhattacharya and Johnson (2018),
remark after Assumption 5 (item 12); Song and Liang's selection corollary has $P_n<n^{\kappa\log n}$ (item 2).

**L-04 (A4). Route: Literature.** Same kind of condition (linear forms of the predictors are sub-Gaussian at the scale
of their own standard deviation): Rudelson and Zhou (2013), Definition 1.5 and Theorem 1.6, rows $\Psi A$ with $\Psi$
isotropic and $\psi_2$ with constant $\alpha$ in every direction (item 10); Narisetty and He (2014), Lemma 6.1 (item 3);
Song and Liang (2015), Condition 1 (item 1; exact form for the verifier). Strength: **ours is implied by
Rudelson–Zhou's for centred rows**: for centred isotropic $u$ and a deterministic map $B$,
$\operatorname{Var}(w^\top Bu)=\|B^\top w\|^2$, and their all-direction $\psi_2$ bound gives the variance-relative
moment-generating inequality with $L=\max\{1,C\alpha\}$, $C$ absolute (item 11). Ours asks it only along directions
with $O(\log n)$ nonzero entries.
Where it holds (derived): Gaussian predictors with any covariance ($L=1$); $x=m+Bz$ with $z$ having independent,
centred, unit-variance coordinates that are sub-Gaussian with a common constant, which covers factor models with such
factors and idiosyncratic parts. Known limit, to be stated in the paper: a binary predictor with $P(x_j=1)\to0$ is not
sub-Gaussian at its own scale with a fixed $L$ (P17 B7b).

**L-05 (A5). Route: Literature.** *Implied by a standard stronger condition:* the population Riesz condition (4.5) of
Zhang and Huang (2008) puts the variance of every unit direction between fixed $\rho_*>0$ and $\rho^*$ (item 9). After
standardisation, $\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge\rho_*/\rho^*$ for every $T$ (derived: the variances are
at most $\rho^*$). So A5 holds on every window with $c_\psi=\rho_*/\rho^*$; A5 lets the floor fall like $1/n$ and has
no upper bound. *Same type (a floor that may tend to zero, on sets of moderate size):* Bickel, Ritov and Tsybakov
(2009), Assumption 2, equivalent to $\phi_{\min}(s\log n)>c/\log n$ when $\phi_{\max}$ is bounded (item 13); Shin,
Bhattacharya and Johnson (2018), Assumption 4, "allowed to decrease" (item 12); Narisetty and He (2014), Condition 4.5
(item 3); Meinshausen and Yu (2009), §2.2.2 (item 14); Song and Liang (2015), supplement, (22)–(23), (26) (item 2).
A5's rate $c_\psi/n$ is below $c/\log n$ and $\succ\log p/n$ of the first two. It is not weaker than every item in every
respect: Shin et al. and Narisetty–He use the smallest *nonzero* eigenvalue of the *sample* Gram matrix, so they allow
exact duplicates, which A5 excludes, and Narisetty–He's floor can be below $c_\psi/n$ for large $p$ (P17 B6). In
Theorem 2, A5 is used and is not shown necessary; [LS] says so.

**L-06 (A6). Route: Literature; also Fundamental.** Fan and Lv (2008), Condition 3, $\operatorname{var}(Y)=O(1)$, with
noise $N(0,\sigma^2)$, $\sigma$ fixed, in Condition 2 (item 15). In unit-noise coordinates
$\operatorname{Var}(y/\sigma_*)=1+\operatorname{Var}(x^\top\beta^*)/\sigma_*^2$, so their variance clause is A6 after
rescaling: same form and strength. (Their Condition 3 also restricts marginal correlations, for screening; that part
is not used. A6 allows the noise scale to vary.) Song and Liang (2015), (3), $\lim\sum_j|\beta^*_j|<\infty$, with
$|x_j|\le1$ and fixed $\sigma^*$ (item 1): this implies A6. Yang, Wainwright and Jordan (2016), Assumption A (7a), with
their sentence that "some form of upper bound on the norm … is required in order to prove Bayesian model selection
consistency" (item 4): same type; their bound grows with the hyperparameter $g$. Fundamental reading: A6 says that the
population $R^2$ is at most $\bar\kappa/(1+\bar\kappa)<1$; it is scale-free and puts no lower bound on any effect.

**L-07(a) (A7′(a)). Route: Literature.** A fixed floor on the smallest eigenvalue of every set of a fixed multiple of
$s_0$ predictors is the standard identifiability condition: Yang, Wainwright and Jordan (2016), Assumption B, RE($s$),
used with $s=Ks^*$ in Theorem 1 (item 4); Zhang and Huang (2008), sparse Riesz condition (2.13) with Remark 5, and the
population condition (4.5) (item 9); Castillo, Schmidt-Hieber and van der Vaart (2015), Definition 2.3 and the sentence
after it (item 5); Wainwright (2009, Lasso), condition (17), $\Lambda_{\min}(\Sigma_{SS})\ge C_{\min}$, a **population**
floor on the support, which is A7′(a) at $J=\emptyset$ (item 8). Form: the same object; ours is on the population
correlation matrix; Yang et al., the SRC and Castillo et al. are on the sample Gram matrix of a fixed design, and the
proof consumes only the sample form (F$_\lambda$) (§3.2, step 6). Strength: **ours is implied by the all-subsets
form** on sets of at most $(2A+2)s+2$ predictors ([LS], "sufficient form"), hence by (4.5) with
$\varphi^2=\rho_*/\rho^*$, and is strictly weaker (anchored at $S_0$, no upper bound). Against Song and Liang's own
selection theorem (supplement, Theorem S, (22)–(23)) it is not nested either way: theirs is a sample floor on larger
sets that may vanish; ours is a fixed population floor on bounded sets.
Where it holds (derived): for $\operatorname{Corr}(x)_{jk}=\rho^{|j-k|}$, with $\varphi^2=(1-\rho)/(1+\rho)$ (the
spectral density of the AR(1) sequence is at least this, and principal submatrices inherit the bound); for
equicorrelation $\rho\in[0,1)$, with $\varphi^2=1-\rho$; for a factor model $x=\Lambda f+u$ with $u$ uncorrelated
across predictors and with $f$, with $\varphi^2=\min_j\operatorname{Var}(u_j)/\operatorname{Var}(x_j)$. The study designs
are of the first kind: $\varphi^2=0.25$ in S1 and at $p=10^6$, at least $0.176$ in S2 (SDA E5).
Why some fixed floor is needed and A5 is not enough ([LS], after A7′; both drafts re-derived it): two standardised
Gaussian predictors with correlation $1-d/n$ satisfy A5, but the Kullback–Leibler divergence over $n$ observations
between "the effect $b$ is on $x_1$" and "it is on $x_2$" is $n\cdot b^2(2-2\rho)/2=d\,b^2$ in noise units, which
tends to 0 at the threshold scale.

**L-07(b) (A7′(b)). Route: Literature, for the form and the rate; details in §4.**
(i) *Form and rate are those of the literature:* a lower bound of order $\sqrt{\log(p\vee\sqrt n)/n}$ on every nonzero
effect in noise units, under sparse design control: Yang, Wainwright and Jordan (2016), Theorem 1, (8), "the
$\beta_{\min}$-condition", and Corollary 1 with (9a) (item 4); Castillo et al. (2015), Theorem 5 and Corollary 1
(item 5); Narisetty and He (2014), Condition 4.4 and Remark 5 (item 3); Rossell (2022), (9) (item 6). For
$p=n^{a+o(1)}$, $a>0$, their $\sqrt{\log p/n}$ and our $t_{n,p}$ have the same order; for fixed or slowly growing $p$
our $\tfrac12\log n$ term is the determinant penalty of the $g=n$ prior. The rate is necessary for Gaussian designs
(Wainwright 2009, item 7).
(ii) *The constant is not part of the credibility claim.* The numerical multiplier is proved for this posterior, does
not match the literature, is not sharp, and the simulated signals are below the proved threshold (§4.3–4.5).

**Cor 1 hypothesis ($b_{\min}\ge\underline b>0$ fixed). Route: Fundamental; Literature comparators.** It is the defining
restriction of the fixed-effects corollary, and it implies L-07(b) with **any** constant $C_\beta$ from an explicit
index on. Comparators: Fan and Lv (2008), Condition 3 with $\kappa=0$ ($\min_i|\beta_i|\ge c_2$), unit-variance
predictors and fixed noise (item 15); Song and Liang (2015) state no lower bound, and the proofs of their Theorem 3 and
Theorem S treat $\min_i|\beta^*_i|$ as a constant (item 2; PN §F). So against Song and Liang, A7′(b) is weaker than
what their proofs use, and Cor 1 is the one-to-one statement. Here the effects may vary above the floor.

**Empirical route.** Not used; no property and no threshold is named, and no experiment is proposed.

## 3. Sketch, and where each assumption is used

**Sketch.** Divide the response by $\sigma_*$ and subtract $\alpha^*$: the model marginal does not change, so take
unit noise ([PF] Step 0). Build an event $\mathcal A_n$ on the raw design alone, of probability at least
$1-5n^Ae^{-c_2n/L^4}$: sample variances within a factor 2 of the population ones, and a lower isometry on directions
with at most $q_n=\min\{p,\lceil C_q\log n\rceil\}$ nonzero entries ([FL] Step 1). On $\mathcal A_n$ the standardised
design satisfies the four hypotheses of the fixed-design theorem T03♯: bounded energy (E), a fixed floor (F$_\lambda$)
on $S_0$ plus at most $j_0$ nulls, a floor $g_0$ (F$_w$) on $S_0$ plus $O(\log n)$ nulls, and, for (b), the sample
beta-min BM($c$) with $c=C_\beta^2/16>c_0$ ([FL] Steps 2–5). The noise is independent of the design, so conditionally
on the design the posterior is a fixed-design posterior with exact Gaussian noise ([PF] Step 2). In the fixed-design
theorem, the truncated beta-binomial prior bounds the posterior mass above the size cutoff $m^\sharp_n=O(\log n)$;
below it, the weak floor gives full rank, the Gaussian projection laws and the determinant penalty for extra
predictors, and the strong floor bounds the loss from omitting a strong predictor. T03♯ gives the two bounds for every
such design; a diagonal argument makes them uniform over the class (`L-RAND.md` (U)), and integrating over the design
adds $P(\mathcal A_n^c)$ ([PF] Steps 3–4). The PIP, HPM and MPM claims are deterministic (`L-POST.md`). For Δ2, the
fixed-design bound in expectation (Prop. ER, `Wave3/W3-POST2/lemmas/C_expectation.md` case (i)) is integrated the same
way ([PF] Step 6).

### 3.1 By assumption

| Assumption | Where it is used (file, step, lines) | For what |
|---|---|---|
| **A1** | [PF] Step 0, l.85–94; [FL] Step 1, l.96–99 (through B1(a), B2-core); [PF] Step 2, l.124–131, and Step 3, l.141–143; inside the core: [T03R] Lemma B, l.138–143, and (C2), l.174; [T03R] T02(i♯), l.93 | $\alpha^*,\sigma_*$ deterministic, so the reduction to unit noise is exact; i.i.d. rows, for the probability of $\mathcal A_n$; noise independent of the design, for conditioning and Fubini; **exact normality**: $\chi^2$ laws of projected noise, and the identity $E[m_b/f_0]=1$ behind the bound on the posterior model size |
| **A2** ($1\le s_0\le s$) | [PF] Step 0, l.97; [FL] Step 2, l.102 and l.108; [FL] Step 3, l.115–117, and Step 4, l.131–135; [PF] Step 3, l.134–138 | $S_0\ne\emptyset$; $s_0\le K$ once $n\ge2s$; the energy bound sums at most $s$ terms; both windows fit inside $q_n$; constants are maxima over the finitely many $s_0\le s$ |
| **A3** | [FL] Step 1, l.98–99; Step 2, l.101; Step 4, l.131; Step 5, l.143; [PF] Step 5, l.181; inside the core: [T03R] (C8), l.197 | $P(\mathcal A_n^c)\le5n^Ae^{-c_2n/L^4}$; $p_{\rm ret}=p\ge2$; $\log\binom p{s_0}\le s_0A\log n$, so the weak window is $O(\log n)$; $\log(p\sqrt n)\ge\tfrac12\log n$; $\log(p\sqrt n)\le(A+\tfrac12)\log n$ (Cor 1); the count $n^{As_0}$ of deletion patterns, which fixes $j_0$ and $C_*$ |
| **A4** | [FL] Step 0, l.88–94, and Step 1, l.96–99, **only** | the probability of $\mathcal A_n$ (constant $L$, window $c=C_q+1$). On $\mathcal A_n$ the argument is deterministic in the design ([FL], "Deterministic interface", l.55–58) |
| **A5** | [FL] Step 0, l.92–93; Step 4, l.129–139; inside the core: [T03R] (B1), l.139, (C4)–(C5), l.178–185, (C8), l.194–197 | (F$_w$) with $g_0=c_\psi/8$ on $S_0\cup J$, $\lvert J\rvert\le m^\sharp_n$: full rank, exact $\chi^2_{\lvert J\rvert}$ laws and the Occam factor $(n+1)^{-\lvert J\rvert/2}(1+1/g_0)^{\lvert J\rvert/2}$ for supersets; rivals with more than $j_0$ nulls are absorbed by the superset tail |
| **A6** | [FL] Step 2 (ii), l.103–109, with `Dept/a6_snr/BRIDGE.md` Lemma BS, l.140–150; inside the core: [T03R] l.76–97 | $\varphi^2\sum_{j\in S_0}b_j^2\le\bar\kappa$, so $b_j\le\sqrt{\bar\kappa}/\varphi$; then (E): $\|\mu\|^2\le nM_E$, $M_E=2s^2\bar\kappa/\varphi^2$; the response scale stays in a fixed range ($P(\mathcal B_n^c)\le(8+24M)/(n-1)$) and the true model's marginal likelihood is bounded below (Lemma den′) |
| **A7′(a)** | [FL] Step 2 (ii), l.103–106 (case $J=\emptyset$); Step 3, l.114–125; Step 5, l.141–142; inside the core: [T03R] (B2), l.140, (C3), (C6)(b), (C7), (C10), l.176–201 | with A6, the bound on each $b_j$; (F$_\lambda$) with $\varphi_0=\varphi/2$ on $S_0\cup J$, $\lvert J\rvert\le j_0$; the factor $\varphi$ in the passage from $b_j$ to the sample beta-min; in the core, the signal left by a rival that misses a true predictor, $\Delta_S\ge(n-1)\varphi_0^2\theta^{*2}_j$, and the ridge correction |
| **A7′(b)** | [FL] Step 5, l.146–147; [PF] Step 4 (b), l.167–171; [PF] Step 6, l.206–208; inside the core: [T03R] (C10), l.201 | BM($c$): every rival missing a true predictor loses signal $\ge c_0\log n$, which beats the noise ($4C_*$) and the prior and multiplicity cost ($32[s_0(A+1)+2]$). In (a) only its threshold is used, for the predictors of $J_n$ ([FL] Step 5, l.141–145; [P3] (iv), l.366–378). In Cor 1 it is derived ([PF] Step 5, l.180–186) |

So every assumption is used. A5 and A7′(a) are used on two different windows and are not merged ([LS], "Two floors").

### 3.2 By step

| # | Step | File, place | Assumptions |
|---|---|---|---|
| 1 | Reduction to $\alpha^*=0$, $\sigma_*=1$ | [PF] Step 0; `L-SCORE.md` (1)(e), l.25–27 | A1, A2 |
| 2 | Window: sets of at most $q_n$ predictors are sparse sets with $c=C_q+1$ | [FL] Step 0 | A4, A5 |
| 3 | $P(\mathcal A_n^c)\le5n^Ae^{-c_2n/L^4}$ | [FL] Step 1; B1(a), B2-core in `Wave3/W3-DIST/work/E_bridges/` | A1, A3, A4 |
| 4 | $p_{\rm ret}=p\ge2$, $\operatorname{supp}\theta^*=S_0$, $s_0\le K$ | [FL] Step 2 | A2, A3 |
| 5 | Energy (E) | [FL] Step 2 (ii); `BRIDGE.md` Lemma BS | A6, A7′(a), A2 |
| 6 | Strong window (F$_\lambda$) | [FL] Step 3 | A7′(a), A2, A3 |
| 7 | Weak window (F$_w$) | [FL] Step 4; [T03R] E2(ii), l.54 | A5, A3, A2 |
| 8 | $J_n\subseteq J^{\rm samp}_n(c)$, $c=C_\beta^2/16>c_0$; BM($c$) under A7′(b) | [FL] Step 5 | A7′(b) (threshold only for (a)), A7′(a), A3 |
| 9 | On $\mathcal A_n$: fixed-design posterior, independent $N_n(0,I_n)$ noise | [PF] Step 2; [FL] Step 6 | A1 |
| 10 | Fixed-design core T03♯ (cited; `INFRA/registry/claims.tsv:344`, `:477-481`) | `L-T03sharp.md` (iv), (i); `Wave3/W3-POST/STATEMENT.md` Theorem 1, items 1 and 5; [T03R] §2, §5, §6 | through (E), (F$_\lambda$), (F$_w$), BM($c$), G |
| 11 | Uniform transfer and integration | `L-RAND.md` (U); [PF] Step 3 | A1, A2 |
| 12 | Assembly of (a), (b); PIP, HPM, MPM | [PF] Step 4; `L-POST.md` 1, 2, 4 | none new |
| 13 | Cor 1 | [PF] Step 5 | A3 |
| 14 | Δ2 | [PF] Step 6; `C_expectation.md` case (i) (`claims.tsv:362`) | as (b) |

## 4. Beta-min, A7′(b)

### 4.1 Form
$\varphi\,b_{\min}\ge C_\beta\,t_{n,p}$; in raw units
$$\min_{j\in S_0}|\beta^*_j|\operatorname{sd}(x_j)\ \ge\ \frac{C_\beta}{\varphi}\ \sigma_*\sqrt{\frac{\log p+\tfrac12\log n}{n}} .$$
A lower bound on each nonzero coefficient, in units of the noise standard deviation, divided by the eigenvalue factor
of A7′(a). It pays the log prior cost of searching among $p$ predictors and the half-$\log n$ determinant cost of the
unit-information prior.

### 4.2 Rate: standard (items in §6)
- **Sufficient conditions of the same form.** Yang, Wainwright and Jordan (2016), Theorem 1, (8):
  $C_\beta^2\ge c_0(L+\tilde L+\alpha+\kappa)\sigma_0^2\log p/n$, named there "the $\beta_{\min}$-condition". Narisetty and
  He (2014), Condition 4.4: $\Delta_n(K)>5\sigma^2|t|(1+\delta)\log(\sqrt n\vee p_n)$, and Remark 5: it holds if
  $\|\beta_t\|_2^2/\sigma^2\ge c'\log(n\vee p_n)/n$ under an eigenvalue floor. Castillo, Schmidt-Hieber and van der Vaart
  (2015), Theorem 5 and Corollary 1: threshold $M\sqrt{\log p}/\|X\|$ under compatibility conditions; with fixed
  sparsity, bounded compatibility factors and column norms of order $\sqrt n$ this is of order $\sqrt{\log p/n}$.
  Rossell (2022), (9): $\min_j|\theta^*_j|^2/\phi^*\gtrsim[\log(\tau n)+(1+c)\log p]/n$. Meinshausen and Yu (2009),
  Corollary 2: $\min|\beta_k|\gg\sigma t_n\sqrt{\log p_n/n}$. Ours: $\varphi^2b_{\min}^2\ge C_\beta^2[\log p+\tfrac12\log n]/n$.
- **The $\log p$ part is necessary** for exact support recovery by any method, for standard Gaussian designs and a
  uniformly random support: Wainwright (2009, information-theoretic limits), Theorem 2. Caveats to keep when citing:
  i.i.d. Gaussian design, average over the support, unspecified constant. Optional second source, for the order only:
  Fletcher, Rangan and Goyal (2009), Theorem 1 (item 18).
- **The $\tfrac12\log n$ part is the price of the unit-information prior**, and some multiple of it is necessary for
  this posterior (§1.4 note 4). The same term is $\log(\sqrt n\vee p_n)$ in Narisetty and He and $\log(\tau n)$ in
  Rossell. Under A3, $\tfrac12\log n\le\log(p\sqrt n)\le(A+\tfrac12)\log n$, so the threshold is always of order
  $\sqrt{\log n/n}$, and of order $\sqrt{\log p/n}$ when $p\ge n^a$ for a fixed $a>0$.

### 4.3 The constant
$C_\beta>C_{\rm sel}(s,A)=4\sqrt{c_0(s,A)}$ (formula in §1.1; the same formula is in
`Dept/proofs_fix/tex/fragments/05d_F2_csel_remark.tex` and `Docs/Writing/manuscript/sections/appendices.tex`,
"Explicit constants"). The maximum in $c_0$ is attained at $k=s$ (checked numerically for $s\le14$ and five values of
$A$). Values:

| $C_{\rm sel}(s,A)$ | $A=1$ | $A=1.5$ | $A=2$ | $A=3$ |
|---|---|---|---|---|
| $s=1$ | 45.3 | 48.0 | 56.5 | 74.4 |
| $s=2$ | 55.4 | 62.2 | 74.4 | 100.0 |
| $s=5$ | 78.4 | 91.8 | 111.4 | 152.4 |
| $s=10$ | 106.1 | 126.2 | 154.1 | 212.4 |

**Scope of "at least 106".** The brief's figure is the row $s=10$: $C_{\rm sel}(s,A)\ge4\sqrt{32(10\cdot2+2)}=106.13$ for
all $s\ge10$, $A\ge1$ ($s_0=10$ is the S1 suite). It is not a bound over the whole theorem: the smallest value is
$C_{\rm sel}(1,1)=4\sqrt{128}\approx45.25$.

### 4.4 What the proof consumes
The only use of A7′(b) is [FL] Step 5: on $\mathcal A_n$, $\theta^{*2}_j\ge b_j^2/2$ and $\varphi_0^2=\varphi^2/4$, and
the core needs $\theta^{*2}_{\min}\ge c\log n/(n\varphi_0^2)$ with $c>c_0$. So the proof consumes exactly
$$\varphi\,b_{\min}\ \ge\ C'\,r_n\quad\text{for a fixed }C'>\sqrt{8c_0(s,A)}=C_{\rm sel}/\sqrt2 ,$$
and A7′(b) implies it because $\log(p\sqrt n)\ge\tfrac12\log n$. The factor $4=\sqrt{16}$ in $C_{\rm sel}$ is the
product of three losses: 2 (sample against population standard deviation), 4 ($\varphi_0=\varphi/2$) and 2 (the last
inequality). The third is a real loss only when $p$ is small: if $p\ge n^a$, then $\log(p\sqrt n)\ge(a+\tfrac12)\log n$
and A7′(b) with any $C_\beta>C_{\rm sel}/\sqrt{2a+1}$ is enough. This is [LS] note (1) in general form ($49.8$ at
$s=5$, $a=A=2$). The statement keeps the single constant $C_{\rm sel}(s,A)$, valid for all $2\le p\le n^A$ (O-4).

### 4.5 Scope, recorded plainly: the simulations against the threshold (one formula, one set of numbers)

**The quantity.** For a simulated cell $(n,p,s_0)$ with a given $\beta^*$, put
$$A_n:=\max\{1,\log p/\log n\},\qquad c_{\rm ach}:=\frac{\varphi\,b_{\min}}{t_{n,p}},\qquad G:=\frac{C_{\rm sel}(s_0,A_n)}{c_{\rm ach}}=\frac{C_{\rm sel}(s_0,A_n)\,t_{n,p}}{\varphi\,b_{\min}} ,$$
with $t_{n,p}=\sqrt{\log(p\sqrt n)/n}$. $c_{\rm ach}$ is the largest multiplier $C_\beta$ for which the cell satisfies
the inequality of A7′(b). Theorem 2(b) needs $c_{\rm ach}>C_{\rm sel}$; $G$ is the factor by which the cell falls
short. $A_n$ is the smallest exponent admissible at that row, which gives the smallest $C_{\rm sel}$, so $G$ is a lower
bound on the gap.

**Inputs.**
- *S1* (SDA E0, E4, E5; `Dept/song_assumptions/tables/e4_bounded_signal.tsv`, S1_01–S1_16): $s_0=10$, unit variances,
  $\sigma_*=1$, $\operatorname{Corr}=0.6^{|j-k|}$, $b_{\min}=2\,\mathrm{SNR}\sqrt{\log p/n}$ and $b_{\max}=1.5\,b_{\min}$,
  $\mathrm{SNR}\in\{0.5,1,2,3\}$.
- *$p=10^6$* (`Docs/Experiments/P1M/DECISIONS.md` D-10; `Docs/Experiments/P1M/EXPERIMENT_PLAN.md` §2.1–2.3):
  $s_0=5$, unit variances, $\sigma_*=1$, $\operatorname{Corr}=0.6^{|j-k|}$, $\beta^*=a\,(1,-0.8,0.9,-0.7,0.6)$ with $a=1$
  (strong: $b_{\min}=0.6$, $b_{\max}=1$) or $a=0.6$ (weak: $b_{\min}=0.36$, $b_{\max}=0.6$); $n=200$, and $n=400$ planned.
- *$\varphi$.* $\varphi^2=(1-0.6)/(1+0.6)=0.25$, so $\varphi=0.5$ (§2.3, L-07(a)). This is nearly the best admissible
  value: A7′(a) includes blocks of $j_0+1$ adjacent predictors, whose smallest eigenvalue is within $0.01$ of $0.25$
  (in S1 the exact value on $S_0$ alone is $0.256$, SDA E5).

**Numbers.** $c_{\max}:=b_{\max}/t_{n,p}$ is the achieved multiplier of the *largest* effect with $\varphi$ set to 1,
an upper bound for every coordinate and every admissible $\varphi$ (A2's quantity).

| Cell | $(n,p)$ | $A_n$ | $C_{\rm sel}(s_0,A_n)$ | $t_{n,p}$ | $b_{\min}$ | $c_{\rm ach}$ ($\varphi=0.5$) | **$G$** | $c_{\max}$ ($\varphi=1$) |
|---|---|---|---|---|---|---|---|---|
| S1, SNR 3 | (500, 500) | 1.00 | 106.1 | 0.1365 | 0.669 | 2.45 | **43** | 7.35 |
| S1, SNR 3 | (500, 5000) | 1.37 | 119.8 | 0.1525 | 0.783 | 2.57 | **47** | 7.70 |
| S1, SNR 3 | (1000, 500) | 1.00 | 106.1 | 0.0983 | 0.473 | 2.41 | **44** | 7.22 |
| S1, SNR 3 | (1000, 5000) | 1.23 | 112.3 | 0.1094 | 0.554 | 2.53 | **44** | 7.59 |
| S1, SNR 2 | four cells | as above | as above | as above | $\tfrac23$ of SNR 3 | 1.60–1.71 | **65–70** | 4.81–5.14 |
| S1, SNR 1 | four cells | as above | as above | as above | $\tfrac13$ of SNR 3 | 0.80–0.86 | **130–140** | 2.41–2.57 |
| S1, SNR 0.5 | four cells | as above | as above | as above | $\tfrac16$ of SNR 3 | 0.40–0.43 | **260–280** | 1.20–1.28 |
| $10^6$, strong | (200, $10^6$) | 2.61 | 137.8 | 0.2869 | 0.6 | 1.05 | **132** | 3.49 |
| $10^6$, weak | (200, $10^6$) | 2.61 | 137.8 | 0.2869 | 0.36 | 0.63 | **220** | 2.09 |
| $10^6$, strong (planned) | (400, $10^6$) | 2.31 | 125.4 | 0.2050 | 0.6 | 1.46 | **86** | 4.88 |
| $10^6$, weak (planned) | (400, $10^6$) | 2.31 | 125.4 | 0.2050 | 0.36 | 0.88 | **143** | 2.93 |

**How the two drafts' figures relate.** DRAFT_F's "43 to 47" and "132" are $G$ at the strongest S1 signal and at the
strong $10^6$ cell. DRAFT_F's "66" for $10^6$ was $G$ with $\varphi=1$; it is replaced by $G$ at $\varphi=0.5$.
DRAFT_A's "every ratio below 9" is $c_{\max}\le7.70$ in S1, and its "below 5.4" is $c_{\max}\le4.88$ at $p=10^6$; its
"at least 106" and "at least 111.4" are lower bounds on $C_{\rm sel}$ (the exact values are in the table). Both sets
follow from the table. The single figure to quote is $G$.

**What follows.**
- *Part (b) is not reached in any simulated cell:* $G\ge43$ in S1 and $G\ge86$ at $p=10^6$.
- *Part (a) is not reached either:* $c_{\max}\le7.70<C_{\rm sel}$ in every cell, so $J_n=\emptyset$ for every
  admissible $C_\beta$ and every $\varphi\le1$ (A2).
- *Against the weaker inequality the proof consumes* (§4.4: $\sqrt{8c_0}\,r_n$ in place of $C_{\rm sel}\,t_{n,p}$), the
  shortfall is still a factor 24 to 26 at S1, SNR 3, and 53 at the strong $10^6$ cell.
- *Corollary 1* concerns a sequence with fixed effects, from $n^*$ on. For $\underline b=1$, $\varphi=1$:
  $n^*\approx3.3\times10^4$ at $(s,A)=(1,1)$, $1.1\times10^5$ at $(5,1)$, $2.1\times10^5$ at $(10,1)$, $4.1\times10^5$ at
  $(5,2)$. S1's effects shrink like $\sqrt{\log p/n}$ by construction, so S1 is not such a sequence. The $10^6$ design
  has fixed effects, but its rows are far below $n^*$.
- *S2* ($n\in\{50,100\}$, $p=1000$, $s_0\in\{5,10\}$): the largest $b_{\min}$ is $2.95\sqrt{\log p/n}\le1.10$ (SDA E4)
  against $C_{\rm sel}\,t_{n,p}$ between 27.9 and 59.7, a shortfall of at least 35 before $\varphi$.
- *Reading.* In S1 exact recovery is 92–98 out of 100 at SNR 2 and 3 (SDA E0), at $c_{\rm ach}$ between 1.6 and 2.6,
  just above the necessary side $\sqrt2$ and 40 to 70 times below the proved threshold. The simulations are evidence
  about the method at signals that the hypotheses of Theorem 2 do not reach; they are not instances of the theorem, and
  the paper must not present them as such. A numerical detection boundary cannot be read from the sufficient constant.
- *Not sharp.* Failure is proved only below $\sqrt2$ (§1.4 note 4). The proved sufficient constant is at least
  $45.25$, that is 32 times $\sqrt2$, and 75 times at $s=10$. Each step that produces it is conservative
  ([LS] note (1)).
- *Wording for the paper* ([LS] §5 item 3, kept): "for every fixed $C_\beta$ larger than a constant
  $C_{\rm sel}(s,A)$, given explicitly in the supplement and not sharp". Add one sentence: the signals of the
  simulation study are below this threshold.
- *Out of scope here:* sharpening the constant (a route to about $5.16(1+\eta)$ is an optional item,
  `FOLLOW_UPS.md` §4, l.104).

## 5. Open points

- **O-1 (decision, Δ2).** F2 recommends adopting Δ2: it is proved, it costs no assumption, and it turns "$\to1$"
  into a rate. A2 keeps the locked text and treats the mean-loss form as supplementary. Cost of adoption: the statement
  changes, so phase 2 checks [PF] Step 6 against the new sentence.
- **O-2 (possible strengthening, not proposed).** The rate in (a) is not sharp. The checked fixed-design argument
  already gives $O_P(n^{-1/2})$ there: in [P3] (iv), l.374–378, the two terms are $O_P(n^{-1/2})$ and
  $O_P(n^{-2}+(\log n)^{(j_0+1)/2}/n)$; the superset term, the only source of $\sqrt{\log n}$, does not enter. The
  registered statement (`L-T03sharp.md` (iv)) and `L-RAND.md` (U) are written with $r_n$. The gain is $\sqrt{\log n}$
  in a bound that is not sharp in either form, and (a) and (b) now share one rate.
- **O-3 (possible strengthening, not proposed).** An expectation bound for (a) is within reach: Lemma C2 of
  `C_expectation.md` needs no beta-min, and the underfitting term is bounded on the good event by [T03R] (C8) with the
  constant of (C10) applied to $\{S:j\notin S\}$, $j\in J_n$. It is in no checked file, so it would be new work for
  phase 2 (about one page). [LS] note (7) also leaves it out.
- **O-4 (a weaker form of row L-07(b); recorded for the judge, not proposed).** The proof consumes
  $\varphi\,b_{\min}>\sqrt{8c_0(s,A)}\,r_n$ (§4.4), which A7′(b) implies. Writing the row in that form would be weaker
  and simpler. Against it: it is a CHANGES on L-07 (Theorem 3 REVISIT); it hides $\log p$ inside the constant; and it
  leaves the form $\log p+\tfrac12\log n$ in which the necessary side $\sqrt2$ is stated. The provers keep the locked
  row.
- **O-5 (ledger).** The posterior of §1.1 is a definition and gets no row here. If the judge wants one, as Theorem 4
  has for its design choices, the text is the "Posterior" bullet of §1.1, route Fundamental (the object the theorem is
  about, by construction).
- **O-6 (scope).** $s_0=0$ is not claimed, so "consistency around the true model" excludes the null model. The
  fixed-design core assumes $s_0\ge1$. An HQ adviser lists the null model as the first thing a referee may ask
  (`Docs/HQ/advisers/MILD_POINTS_FABLE_2026-12-01.md`, last section, item 1). Not proposed in this cycle.
- **O-7 (for the council's credibility ruling).** Three comparisons need care: the stronger population condition used
  for L-05 (evidence from a strictly stronger condition, plus same-type items with no blanket ordering); the unit-noise
  conversion for L-06; and the range of $p$ over which the two beta-min rates agree. For L-07(b) the match is claimed
  only for the form and the rate, never for the constant.
- **O-8 (wording, for Writing; no ledger text involved).** The plain-English text under A7′ in [LS] says that below
  $\sqrt{\log p/n}$ "no method can recover the support uniformly over the unknown support locations". The cited result
  is for i.i.d. Gaussian designs and a random support; the sentence should say so. In [LS] note (6), "for every data
  set in the proof domain" should add "with no predictor dropped".
- **O-9 (available, not proposed).** With no beta-min at all, the fixed-design core also gives
  $\Pi(S\supsetneq S_0\mid D_n)=O_P(r_n)$ (`L-T03sharp.md`, l.29; random design by `L-RAND.md` (T)). It does not control
  swaps, so it is not a statement about false positives, and it is left out.
- **O-10 (consumers).** No ledger row changes, so Theorem 3 (Cor M1(ii)) and Theorem 5 need no REVISIT. Δ2 only adds a
  conclusion they may use.

## 6. Literature: one list for the verifier, and unreachable sources

For each item the verifier records the quote, the page, the number, and whether it matches ours in form and in
strength. Nothing below is verified. Pages are those of the open version named. DOIs are from the provers' memory and
are to be confirmed. **Core** = a proposed route rests on it; **supp.** = supporting, optional. "Earlier check" = P17
or PN (not the protocol's verification). F2 opened no PDF; A2 reports that the open versions of items 4, 5, 9, 10 and
15 were reachable.

| # | Role | Supports | Reference; DOI | Open version; place | Confirm: form | Confirm: strength | Earlier check |
|---|---|---|---|---|---|---|---|
| 1 | core (L-02); supp. (L-01, L-04, L-06) | L-01, L-02, L-04, L-06 | Song, Q. and Liang, F. (2015). A split-and-merge Bayesian variable selection approach for ultrahigh dimensional regression. *JRSS-B* 77(5), 947–972. doi:10.1111/rssb.12095 | no open version known; journal pages. Model (1), p. 947; (3), (4), p. 950; Theorem 1 ($\lvert x_j\rvert\le1$), p. 952; Condition 1, p. 953 | Gaussian linear model with random design; strict sparsity (4) is a fixed bound on the number of nonzero coefficients; Condition 1 is a sub-Gaussian-type condition on $x$ | (4) equals A2; (3) with $\lvert x_j\rvert\le1$ and fixed $\sigma^*$ implies A6; state how Condition 1 compares with A4 | PN §F |
| 2 | core (Cor 1 comparator); supp. (L-03, L-05, L-07(a)) | L-07(b)/Cor 1, L-03, L-05, L-07(a) | same paper, online supplement | no open version known; supplement pages. Proof of Theorem 2.3, pp. 5–6; Theorem S with (22)–(23), p. 13; its proof, p. 15; (26), p. 15; Cor S1, p. 16 | eigenvalue conditions (22)–(23) and (26); $P_n<n^{\kappa\log n}$ in Cor S1 | **no lower bound on the effects is stated, and $c=\min_i\lvert\beta^*_i\rvert$ is treated as a constant** in both proofs; $l_n$ may vanish | PN §F, errata E2–E3 |
| 3 | core (L-02, L-07(b)); supp. (L-04, L-05) | L-02, L-04, L-05, L-07(b) | Narisetty, N. N. and He, X. (2014). Bayesian variable selection with shrinking and diffusing priors. *Ann. Statist.* 42(2), 789–817. doi:10.1214/14-AOS1207 | arXiv:1405.6545v1. Conditions 4.3, 4.4, 4.5, p. 11; Remark 5 and Lemma 6.1, p. 16; p. 17 | "$\lvert t\rvert$ is fixed" (4.3); identifiability threshold with $\log(\sqrt n\vee p_n)$ (4.4, page image); 4.5 is an eigenvalue condition; Lemma 6.1 uses isotropic sub-Gaussian rows | 4.4 carries a factor $\lvert t\rvert$ (stronger than a per-coordinate bound); Remark 5 gives the per-coefficient form; 4.5 prints $\succeq$, uses the smallest nonzero eigenvalue and also bounds the largest | PN A2; P17 B6, B7b |
| 4 | core (L-07(a), L-07(b)); supp. (L-06) | L-06, L-07(a), L-07(b) | Yang, Y., Wainwright, M. J. and Jordan, M. I. (2016). On the computational complexity of high-dimensional Bayesian variable selection. *Ann. Statist.* 44(6), 2497–2532. doi:10.1214/15-AOS1417 | arXiv:1505.07925v1. Assumption A (7a), p. 7; Assumption B, RE($s$), p. 8; Theorem 1 with (8), Corollary 1 with (9a), p. 9 | RE($s$) is a fixed lower sample eigenvalue on all sets up to size $s=Ks^*$; (8) is a noise-scaled coefficient threshold of order $\sqrt{\log p/n}$, named "$\beta_{\min}$-condition"; (7a) is an upper bound on the signal | fixed-design normalisation; their prior ($g\asymp p^{2\alpha}$); the separate restrictions on small coefficients; all-subsets RE is stronger than the anchored A7′(a); journal numbering may differ | PN E17; P17 B4a, B4b, B5 |
| 5 | core (L-07(a), L-07(b)) | L-07(a), L-07(b) | Castillo, I., Schmidt-Hieber, J. and van der Vaart, A. (2015). Bayesian linear regression with sparse priors. *Ann. Statist.* 43(5), 1986–2018. doi:10.1214/15-AOS1334 | arXiv:1403.0735v3. Definition 2.3 and next sentence, p. 7; Theorem 5 and Corollary 1, pp. 13–14 | sparse singular values "for $s$ equal to (a multiple of) the dimension of the true parameter vector"; detection thresholds in Theorem 5 | the extra conditions of Theorem 5 (compatibility, mutual coherence); order $\sqrt{\log p/n}$ only with fixed sparsity and column norms of order $\sqrt n$; record their priors and conclusions in their own terms | PN C9; P17 B4a, B5 |
| 6 | supp. | L-07(b) | Rossell, D. (2022). Concentration of posterior model probabilities and normalized $L_0$ criteria. *Bayesian Anal.* 17(2), 565–591. doi:10.1214/21-BA1262 | arXiv:1806.04071v7. Condition (9) and the comparison paragraph, pp. 11–12 | $[\log(\tau n)+(1+c)\log p]/n$: the same two terms as ours | the comparison table of other papers' conditions; the sentence citing Wainwright for necessity | PN A-extra, D13 |
| 7 | core (L-07(b), necessity of the rate) | L-07(b) | Wainwright, M. J. (2009). Information-theoretic limits on sparsity recovery in the high-dimensional and noisy setting. *IEEE Trans. Inf. Theory* 55(12), 5728–5741. doi:10.1109/TIT.2009.2032816 | arXiv:math/0702301v2. Theorem 2, p. 4 | recovery impossible when $n<[C'/(sM^2)]\,s\log(p/s)$ | Gaussian ensemble; error averaged over a random support; constant unspecified. It supports the order, not a universal claim | PN B5 |
| 8 | supp. | L-07(a), population form | Wainwright, M. J. (2009). Sharp thresholds for high-dimensional and noisy sparsity recovery using $\ell_1$-constrained quadratic programming (Lasso). *IEEE Trans. Inf. Theory* 55(5), 2183–2202. doi:10.1109/TIT.2009.2016018 | arXiv:math/0605740v1. Condition (17), p. 8 | $\Lambda_{\min}(\Sigma_{SS})\ge C_{\min}$, a population floor on the support | it also assumes $\Lambda_{\max}(\Sigma)\le C_{\max}$; ours has no upper bound but covers $S_0$ plus $j_0$ nulls | P17 B7a |
| 9 | core (L-05, L-07(a)) | L-05, L-07(a) | Zhang, C.-H. and Huang, J. (2008). The sparsity and bias of the Lasso selection in high-dimensional linear regression. *Ann. Statist.* 36(4), 1567–1594. doi:10.1214/07-AOS520 | arXiv:0808.0967v1. SRC (2.13), p. 6; Remark 5, p. 13; Proposition 2(i) with (4.5), p. 14 | (4.5) is a two-sided population eigenvalue condition on all directions; SRC is a two-sided sample condition on sets of size $q^*$, with $10q+1\le q^*$ | (4.5) with bounds $\rho_*,\rho^*$ implies a correlation floor $\rho_*/\rho^*$, hence A5 and A7′(a): evidence from a strictly stronger condition | P17 B5, B7a |
| 10 | core (L-04) | L-04 | Rudelson, M. and Zhou, S. (2013). Reconstruction from anisotropic random measurements. *IEEE Trans. Inf. Theory* 59(6), 3434–3447. doi:10.1109/TIT.2013.2243201 | arXiv:1106.1151v1. Definition 1.5, Theorem 1.6, pp. 5–6 | rows $\Psi A$, $\Psi$ isotropic and $\psi_2$ with constant $\alpha$ in every direction | all directions (stronger than our sparse directions); whether the rows are centred | P17 B7b |
| 11 | core (L-04, the implication) | L-04 | Vershynin, R. (2018). *High-Dimensional Probability*. Cambridge Univ. Press. doi:10.1017/9781108231596 | author's online draft; numbering may differ. Proposition 2.5.2 (number from memory) | for centred variables, a $\psi_2$-norm bound is equivalent to $Ee^{\lambda X}\le e^{K^2\lambda^2}$ | the constant is absolute | none |
| 12 | supp. | L-05, L-03 | Shin, M., Bhattacharya, A. and Johnson, V. E. (2018). Scalable Bayesian variable selection using nonlocal prior densities in ultrahigh-dimensional settings. *Statist. Sinica* 28(2), 1053–1078. doi:10.5705/ss.202016.0167 (PN A3 says "JASA"; journal to confirm) | arXiv:1507.07106v4. Assumption 4 and the text after it; comment after Assumption 5, p. 14 | $\nu_{k*}\succ\tau_{n,p}/n$, "allowed to decrease"; results hold for polynomial $p$ | smallest *nonzero* sample eigenvalue; no beta-min is assumed | P17 B2, B6; PN A3 |
| 13 | core (L-05, same type) | L-05 | Bickel, P. J., Ritov, Y. and Tsybakov, A. B. (2009). Simultaneous analysis of Lasso and Dantzig selector. *Ann. Statist.* 37(4), 1705–1732. doi:10.1214/08-AOS620 | arXiv:0801.1095v3. Assumption 2 and next paragraph, pp. 8–9 | $\phi_{\min}(s\log n)>c/\log n$ on sets of size $s\log n$ | needs bounded $\phi_{\max}$; floor $c/\log n$ is above our $c_\psi/n$ | P17 B6 |
| 14 | supp. | L-05, L-07(b) | Meinshausen, N. and Yu, B. (2009). Lasso-type recovery of sparse representations for high-dimensional data. *Ann. Statist.* 37(1), 246–270. doi:10.1214/07-AOS582 | arXiv:0806.0145v2. §2.2.2, p. 9; Corollary 2, p. 12 | "Sparse eigenvalues can even converge slowly to zero"; $\min\lvert\beta_k\rvert\gg\sigma t_n\sqrt{\log p_n/n}$ | a diverging multiple $t_n$ (stronger than a fixed constant in rate) | P17 B4a, B6 |
| 15 | core (L-06; Cor 1 comparator) | L-06, Cor 1 | Fan, J. and Lv, J. (2008). Sure independence screening for ultrahigh dimensional feature space. *JRSS-B* 70(5), 849–911. doi:10.1111/j.1467-9868.2008.00674.x | arXiv:math/0612857v2. Conditions 2 and 3, p. 25; predictor convention, p. 24; use of the energy inequality, p. 30 | $\operatorname{var}(Y)=O(1)$; $\varepsilon\sim N(0,\sigma^2)$; $\min_i\lvert\beta_i\rvert\ge c_2/n^\kappa$ | whether $\sigma$ is fixed and the predictors have unit variance, so that the variance clause is A6; $\kappa=0$ gives a fixed lower bound as in Cor 1; Condition 3 also restricts marginal covariances (not ours) | PN E15 |
| 16 | core (L-02) | L-02 | Johnson, V. E. and Rossell, D. (2012). Bayesian model selection in high-dimensional settings. *JASA* 107(498), 649–660. doi:10.1080/01621459.2012.682536 | open copy to be located (possibly PubMed Central); journal pages. §2 and Theorem 1, p. 651 | "The dimension of the true model is regarded as fixed" | their $p\le n$; fixed $\beta$ | PN E16 |
| 17 | supp. | L-01 | Jiang, W. (2007). Bayesian variable selection for high dimensional generalized linear models: convergence rates of the fitted densities. *Ann. Statist.* 35(4), 1487–1511. doi:10.1214/009053607000000019 | arXiv:0710.3458v1. Set-up, pp. 6–8 | i.i.d. pairs, random design | generalised linear models; not needed for the route | PN C7 |
| 18 | supp. | L-07(b), necessity (order only) | Fletcher, A. K., Rangan, S. and Goyal, V. K. (2009). Necessary and sufficient conditions for sparsity pattern recovery. *IEEE Trans. Inf. Theory* 55(12), 5758–5772. doi:10.1109/TIT.2009.2032726 | arXiv:0804.1839v1. Theorem 1, p. 4 | condition (6) | Gaussian ensemble, maximum-likelihood decoder, $k\to\infty$; the explicit-constant reading is a derivation in PN B6 (errata E5), not a statement of the paper | PN B6 |

**Core items by row** (the minimum the verifier needs for each Literature route): L-02: items 1, 3, 16. L-04: 10, 11.
L-05: 9, 13. L-06: 15. L-07(a): 4, 5, 9. L-07(b): 3, 4, 5, 7. Cor 1 comparators: 2, 15.

**Unreachable sources.** No item is known to be unreachable. Items 1 and 2 (Song and Liang, main paper and
supplement) and item 16 (Johnson and Rossell) have no open version known to the provers; the department has local
copies listed in `Dept/cite_audit/PAPERS_MANIFEST.tsv` (outside the repo). If the verifier cannot reach them, the full
references are: Q. Song and F. Liang (2015), "A split-and-merge Bayesian variable selection approach for ultrahigh
dimensional regression", *JRSS-B* 77(5), 947–972, doi:10.1111/rssb.12095, with its online supplement; V. E. Johnson
and D. Rossell (2012), "Bayesian model selection in high-dimensional settings", *JASA* 107(498), 649–660,
doi:10.1080/01621459.2012.682536. Journal versions not read by the department, whose numbering may differ from the
arXiv versions cited: items 4, 6, 8, 10, 12; no route depends on a journal-only text. Item 11 is a book; if it is not
at hand, the implication it supports is a standard two-line fact and can be proved in the supplement instead of cited.
