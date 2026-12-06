# Theorem 2 and Corollary 1 · Phase 1, round 2 · Prover A2

## Round-2 changes

| Ruling | Revision | Section |
|---|---|---|
| J1-1 | Separated polynomial and slower dimension growth, identified the projected-signal comparison, and corrected the literature record. | 2.3, 4.2, 6 |
| J1-2 | Recorded the Literature route for the corollary’s fixed standardized effects under the existing L-07 note. | 2.1, 2.3 |
| J1-3 | Split the uses of A4, distinguished the three classes of rival models, and traced every assumption through the expectation proof. | 3.1 |
| J1-4 | Incorporated the approved mean-loss and recovery bounds, their domain and onsets, and the four statement changes. | 0, 1.1–1.5, 5 |
| J1-5 | Reconciled both S2 pairings and checked the largest effect in each study and every planned large-dimension cell. | 0, 4.5 |

Based on round 1’s MERGED.md, the judge’s rulings at 6924d9b1, and the ledger on main at 91f0a385.
Protocol: `Docs/HQ/THEORY_PROTOCOL.md`. Paths are relative to `Theory_work/` unless they start with `Docs/`.
[LS] = `Dept/wave1_plan/LOCKED_STATEMENTS.md` (v1.1). [PF] = `Dept/wave2/S/PROOF.md` (PROOF@0.4, DEFINITIVE, with the
LOCK v1.1 edit). [FL] = `Dept/wave2/shared/L-FLOOR.md`. [T03R] = `Wave3/W3-T03ACC/sources/W1-T03R/PROOF.md`.
[P3] = `Old_Projects/New_BVS_Headquarters/branch_snapshots/main@c4ef0dc/Docs/Theory/proofs/T03_A2_selection_consistency/PROOF_v2.tex`.
P17 = `Dept/writing_answers/PRECEDENTS_2026-11-17.md`. PN = `Dept/song_assumptions/PRECEDENTS_NEW.md`.
SDA = `Dept/song_assumptions/SIMULATION_DATA_ANALYSIS.md`.
All 18 items: VERIFIED, `CITE_VERIFY.md` (round 1, b88f34ef). The ledger records L-01–L-06 as passed and L-07 pending the judge’s disposition of J1-1 and J1-2.

## 0. Summary

- **Statement.** Four proposals against [LS] v1.1. Δ0 defines the exact posterior, Δ1 gives the proof constant, Δ2 adds the mean-loss and exact-recovery bounds in (b), and Δ3 specifies domain wording and the corollary’s onset. The expectation rate is two-sided at such rows as admit a strict superset of the truth ($s_0<p$ and $s_0+1\le\min(p,\lfloor n/2\rfloor)$).
- **Assumptions.** Seven ledger rows, all "uses": L-01 … L-06, L-07(a), L-07(b). No NEW, no CHANGES, no REVISIT.
- **Credibility.** Fundamental for L-01 and L-03. Literature for L-02, L-04–L-06, L-07(a), the form and rate of L-07(b), and the corollary’s fixed-effect premise. No Empirical route.
- **Sketch.** Every assumption is used; §3.1 gives file, step and lines.
- **Beta-min.** Form and rate standard. The constant is not sharp: $C_{\rm sel}(1,1)\approx45.3$,
  $C_{\rm sel}(10,1)\approx106.1$, $C_{\rm sel}(5,2)\approx111.4$. The two-independent-predictor example gives failure below $\sqrt2$. At $\varphi=0.5$, the tabulated shortfall is about 43 to 280 in S1 and 86 to 220 at $p=10^6$, and it is at least 39 in S2 before $\varphi$. Every simulated and planned cell considered in §4.5 has $J_n=\emptyset$.

## 1. Statement

### 1.1 Setting

- **Data.** $(x_i,y_i)$, $i\le n$, are i.i.d. copies of $(x,y)$, $x\in\mathbb R^p$ in original units ($p$ is the raw
  dimension). $p$ and the law of $(x,y)$ may depend on $n$. A constant is **fixed** if it does not depend on $n$.
- **Truth** (under A1). $y=\alpha^*+x^\top\beta^*+\varepsilon$, $S_0=\operatorname{supp}\beta^*$, $s_0=|S_0|$,
  $\zeta_j=(x_j-Ex_j)/\operatorname{sd}(x_j)$. Standardised effect: $b_j:=|\beta^*_j|\operatorname{sd}(x_j)/\sigma_*$;
  $b_{\min}:=\min_{j\in S_0}b_j$.
- **Posterior.** For $n\ge3$, take a data set with a non-constant response and $p_{\rm ret}\ge2$ predictors that are not constant
  in the sample. Drop the constant predictors. Let $X$ be the centred design with every column scaled to squared norm
  $n-1$, and $\tilde y$ the centred response scaled the same way. Models are the sets $S$ of retained predictors with
  $|S|\le K:=\min(p_{\rm ret},\lfloor n/2\rfloor)$. The working likelihood treats the centred response as $n$-dimensional. The model is
  $$\tilde y\mid S,\beta_S,\sigma^2\sim N_n(X_S\beta_S,\sigma^2I_n),\qquad\beta_S\mid S,\sigma^2\sim N\big(0,\ n\sigma^2(X_S^\top X_S+I)^{-1}\big),\qquad\sigma^2\sim\mathrm{IG}(0.01,0.01),$$
  with prior probability of $S$ proportional to $1\big/\binom{2p_{\rm ret}-1}{|S|}$ on $|S|\le K$. This is the
  Beta$(1,p_{\rm ret})$ mixture of independent inclusion indicators, restricted to $|S|\le K$ and renormalised.
  $\Pi(S\mid D_n)$ is the exact marginal posterior of $S$ in this model; a set containing a dropped predictor has
  probability 0. (Closed form: `Dept/wave2/shared/L-SCORE.md` (1)(a). This is the target of engine v3.1.1; the theorem
  is about this posterior, not about any sampler or any code.)
  $\mathrm{PIP}_j=\Pi(j\in S\mid D_n)$; $\mathrm{HPM}=\arg\max_S\Pi(S\mid D_n)$ (any tie rule);
  $\mathrm{MPM}=\{j:\mathrm{PIP}_j>1/2\}$.
- $r_n:=\sqrt{\log n/n}$; $t_{n,p}:=\sqrt{\log(p\sqrt n)/n}$. $P^*$, $E^*$: probability and expectation under the truth.
- **Other data sets.** A data set **has a defined posterior** if its response is non-constant and it has at least two non-constant predictors. All other data sets count as failures in probability bounds, and the loss $1-\Pi(\cdot\mid D_n)$ is set to 1 on them in every expectation.
- **Constants.** $j_0(k):=\lceil(2A+1)k\rceil+1$,
  $$\textbf{[Δ1]}\quad C_*(k,A):=2k+3\big[A\,j_0(k)+k+\log(j_0(k)+1)+1\big],\qquad c_0(s,A):=\max_{1\le k\le s}\max\{4C_*(k,A),\ 32[k(A+1)+2]\},$$
  $$C_{\rm sel}(s,A):=4\sqrt{c_0(s,A)},\qquad C_q:=2(s(A+2)+4)/\log2 .$$
  $n_{C_q+1}$ is the index from which A4 and A5 hold on sets of at most $(C_q+1)\log n$ predictors.

### 1.2 Theorem 2 (selection consistency)

Assume A1–A6 with $1\le s_0\le s$, and A7′(a). Fix a constant $C_\beta>C_{\rm sel}(s,A)$.

- **(a) Inclusion of strong predictors, with no lower bound on the other effects.** Let
  $J_n:=\{j\in S_0:\ \varphi\,b_j\ge C_\beta\,t_{n,p}\}$, a deterministic set. Then
  $$\Pi(S\supseteq J_n\mid D_n)=1-O_P(r_n),\qquad\text{hence}\qquad\max_{j\in J_n}(1-\mathrm{PIP}_j)=O_P(r_n).$$
  If $J_n=\emptyset$, then $\Pi(S\supseteq J_n\mid D_n)=1$ on every data set with a defined posterior.
- **(b) Exact selection.** Suppose also that A7′(b) holds with this $C_\beta$ from its index $n_\beta$ on (so $J_n=S_0$ for $n\ge n_\beta$). Then, along $n\ge n_\beta$, $$1-\Pi(S_0\mid D_n)=O_P(r_n),$$ and on every data set with a defined posterior $\max_{1\le j\le p}\lvert\mathrm{PIP}_j-\mathbf 1\{j\in S_0\}\rvert\le1-\Pi(S_0\mid D_n)$. Moreover, there are $C_E$ and $n_E$, depending only on $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$, such that for every $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$ $$E^*\{1-\Pi(S_0\mid D_n)\}\le C_E\,r_n\qquad\text{and}\qquad P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\ge1-2C_E\,r_n .$$

*Meaning of $O_P$, with every starting index shown ([LS] note (5)).* For every $\varepsilon>0$ there are
$K_\varepsilon$, $n'_\varepsilon$, depending only on $\varepsilon$ and $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$, such
that the probability of a failure (an excluded data set, or a loss above $K_\varepsilon r_n$) is at most $\varepsilon$:
in (a) for every $n\ge\max\{n_{C_q+1},n'_\varepsilon\}$; in (b) for every $n\ge\max\{n_{C_q+1},n_\beta,n'_\varepsilon\}$.

*Plain English.* Every true predictor above the threshold is included with posterior probability tending to one, however small the other true effects are. If all true predictors clear it, the expected posterior mass of wrong models is at most $C_E r_n$. Each inclusion probability differs from its true indicator by at most the wrong-model mass on that data set. The probability that either the HPM or the MPM is wrong is at most $2C_E r_n$ at the stated rows.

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
3. At rows with $s_0<p$ and $s_0+1\le\min(p,\lfloor n/2\rfloor)$ the rate in (b) cannot be improved by more than $\sqrt{\log n}$: on every data set with a non-constant response and no predictor dropped, $1-\Pi(S_0\mid D_n)\ge1/(1+\sqrt{n+1})$ (Prop. LB, `INFRA/registry/claims.tsv:346`). At such rows $E^*\{1-\Pi(S_0\mid D_n)\}\ge P^*(\mathcal A_n)/(1+\sqrt{n+1})$ and $P^*(\mathcal A_n)\to1$ ([FL] (o)), so the expectation is between the orders $n^{-1/2}$ and $\sqrt{\log n/n}$. If $s_0=p$ or $s_0=K$ no model strictly contains $S_0$ and no lower bound is claimed.
4. Some lower bound on $C_\beta$ is necessary for this posterior: with two independent standard normal predictors and
   one effect $C_\beta\sqrt{\log(2\sqrt n)/n}$, $C_\beta<\sqrt2$, the posterior probability of the true model tends to
   0 in probability ([LS] Cor M1(ii); proof: the paper's Lemma `lem:B-aux-below`, fixed in
   `Dept/proofs_fix2/PROOFS_FIXES_R2.md` G2, G5. Council record: `Dept/proofs_fix/COUNCIL_R1/FABLE.md:46`, `NEON.md:19`, `COUNCIL_R2/FABLE.md:35`).
5. Free consequence, for the prover of Theorem 5 (not in the statement): for every data set with a defined posterior and every set $B$ of
   models, $|\Pi(B\mid D_n)-\mathbf 1\{S_0\in B\}|\le1-\Pi(S_0\mid D_n)$ (`Dept/wave2/shared/L-POST.md` 1). With Δ2, the
   rule "$\mathrm{PIP}_j>q$" returns $S_0$ with probability at least $1-C_Er_n/\min(q,1-q)$ for any fixed $q\in(0,1)$.
6. Not claimed: a bound uniform over all laws at a single $n$; an expectation bound in (a); the null model.
7. In (b) one may take $K_\varepsilon=C_E/\varepsilon$ and $n'_\varepsilon$ the least $n\ge n_E$ with $C_Er_n<\varepsilon$. Then $K_\varepsilon r_n<1$, so every excluded data set (loss 1) lies in the upper tail, and Markov's inequality gives the bound. $C_E$ is an existence constant.
8. In Corollary 1, the conclusions of Theorem 2(b) include both displayed inequalities for expectation and recovery probability. Since $C_\beta=C_{\rm sel}(s,A)+1$, $C_E$ and $n_E$ depend only on $(s,A,L,c_\psi,\bar\kappa,\varphi)$.

### 1.5 Four proposals against [LS] v1.1 and the round-1 rulings

| Change | Approved text and reason | Phase-2 check |
|---|---|---|
| Δ0 · wording | The formula in §1.1 specifies the posterior of [LS] §0, including its truncated prior and working likelihood. | See §1.1 against `Dept/wave2/shared/L-SCORE.md` Setting, (1)(a), (2)(a). |
| Δ1 · wording | §1.1 expands the T03 proof constant $C_*(k,A)$ so the threshold can be read from the statement. The formula gives $c_0(5,2)\approx775.55$ and $C_{\rm sel}(5,2)\approx111.39$. | `Wave3/W3-T03ACC/sources/P3/STATEMENT.md:21` and [T03R] (C10). |
| Δ2 · stronger conclusion | §1.2(b) gives the expected wrong-model mass and the sampling probability of exact HPM and MPM recovery at the stated onset. The expectation rate is two-sided at such rows as satisfy the strict-superset conditions of §1.4 note 3. | [PF] Step 6, lines 188–217, Prop. ER case (i), $C_E=C^\circ+1$, $n_E=\max\{n'',n_{A,L}\}$. Check Markov at $1/2$, the onset in note 7, Prop. LB in note 3, and the strict PIP threshold in note 5. |
| Δ3 · wording | §1.1 names the defined-posterior domain, §1.2(a) specifies the empty-set case there, and §1.2(b) and §1.4 note 5 qualify deterministic inequalities by that domain. §1.3 moves the [LS] Cor S1 parenthetical giving $C_\beta$ and $n^*$ into the corollary statement. | [PF] Steps 4–5, lines 148–186. |

The judge accepted Δ0 and Δ1 and specified the text for Δ2 and Δ3. The assumptions retain their ledger wording.

## 2. Assumptions

### 2.1 Tags

| Assumption | Tag | Used by | Route |
|---|---|---|---|
| A1 Gaussian linear model | uses L-01 | (a), (b), Cor 1 | Fundamental |
| A2 Sparsity (the statement adds $1\le s_0$) | uses L-02 | (a), (b), Cor 1 | Literature |
| A3 Dimension | uses L-03 | (a), (b), Cor 1 | Fundamental |
| A4 Sub-Gaussian predictors | uses L-04 | (a), (b), Cor 1 | Literature |
| A5 No near-exact collinearity | uses L-05 | (a), (b), Cor 1 | Literature |
| A6 Bounded signal-to-noise ratio | uses L-06 | (a), (b), Cor 1 | Literature |
| A7′(a) Small-set floor | uses L-07, part (a) | (a), (b), Cor 1 | Literature |
| A7′(b) Beta-min | uses L-07, part (b) | (b). In (a) it is not assumed: its threshold only defines $J_n$ | Literature (form and rate) |
| Cor 1: $b_{\min}\ge\underline b>0$, fixed | uses L-07, part (b) (sufficient special case; no new row) | Cor 1 | Literature (L-07 note 1, items 15(b) and 2) |

No NEW row and no CHANGES. Three things in the statement are not assumptions on the law of the data and get no row:
the restriction $1\le s_0$ (scope), the quantifier $C_\beta>C_{\rm sel}(s,A)$ (L-07 itself says it sits in the theorem),
and the definition of the posterior (§1.1; O-5 ruling). The theorem uses A4 and A5 on one window only, $c=C_q+1$;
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

Item numbers refer to the verified sources in §6. Derivations in this section identify the direction of each implication.

**L-01 (A1). Route: Fundamental.** Normal noise is one of the protocol's two examples. The method's likelihood is the
Gaussian linear model, so A1 says that the model behind the posterior is correct (homoscedastic Gaussian regression),
with a random design; it also fixes the law under which recovery is asserted. It is Song and Liang's model (item 1).
The proof needs exact normality in three places (§3.1, row A1); no robustness to the noise law is claimed.

**L-02 (A2), with $s_0\ge1$. Route: Literature.** Literature, same form and strength (a fixed
bound on the size of the true model): Song and Liang (2015), strict sparsity (4) (item 1); Narisetty and He (2014),
Condition 4.3, "the size of the true model $|t|$ is fixed" (item 3); Johnson and Rossell (2012), §2, "The dimension of
the true model is regarded as fixed" (item 16). Ours lets $s_0$ move inside $\{1,\dots,s\}$. The theorem quantifies over the locations and strengths of these active predictors. $s_0\ge1$ restricts the claim; it is not a condition to be believed (O-6).

**L-03 (A3). Route: Fundamental.** $p\le n^A$ is the protocol's other example: the high-dimensional regime, chosen
deliberately; any fixed exponent is allowed. Supporting literature, optional: Shin, Bhattacharya and Johnson (2018),
remark after Assumption 5 (item 12); Song and Liang's selection corollary has $P_n<n^{\kappa\log n}$ (item 2).

**L-04 (A4). Route: Literature.** Same kind of condition (linear forms of the predictors have tail bounds): Rudelson and Zhou (2013), Definition 1.5 and Theorem 1.6, rows $\Psi A$ with $\Psi$
isotropic and $\psi_2$ with constant $\alpha$ in every direction (item 10); Narisetty and He (2014), Lemma 6.1 (item 3);
Song and Liang (2015), Condition 1 (item 1(d), same type, not nested). Strength: **ours is implied by
Rudelson–Zhou's for centred rows**: for centred isotropic $u$ and a deterministic map $B$,
$\operatorname{Var}(w^\top Bu)=\|B^\top w\|^2$, and their all-direction $\psi_2$ bound gives the variance-relative
moment-generating inequality with $L=\max\{1,\sqrt2 C\alpha\}$, $C$ absolute (item 11). Ours asks it only along directions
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
(item 3); Meinshausen and Yu (2009), §2.2.3 (item 14); Song and Liang (2015), supplement, (22)–(23), (26) (item 2).
Song and Liang’s main-text Condition 3 (item 1(e)) gives a population floor $\succ\bar r_n\epsilon_n^2$ on sets of $\bar r_n+1$ predictors. The sample floor $c/\log n$ in item 13 and the rate $\succ\tau_{n,p}/n\succ\log p/n$ in item 12 both exceed $c_\psi/n$ in their settings. Items 12 and 3 use the smallest nonzero sample eigenvalue, allowing exact duplicates. In item 3 the floor can be below $c_\psi/n$ for large $p$ (P17 B6). In
Theorem 2, A5 is used and is not shown necessary; [LS] says so.

**L-06 (A6). Route: Literature.** Fan and Lv (2008), Condition 3, $\operatorname{var}(Y)=O(1)$, with
noise $N(0,\sigma^2)$, $\sigma$ fixed, in Condition 2 (item 15). In unit-noise coordinates
$\operatorname{Var}(y/\sigma_*)=1+\operatorname{Var}(x^\top\beta^*)/\sigma_*^2$, so their variance clause is A6 after
rescaling: same form and strength. (Their Condition 3 also restricts marginal correlations, for screening; that part
is not used. A6 allows the noise scale to vary.) Song and Liang (2015), (3), $\lim\sum_j|\beta^*_j|<\infty$, with
$|x_j|\le1$ and fixed $\sigma^*$ (item 1): this implies A6. Yang, Wainwright and Jordan (2016), Assumption A (7a), with
their sentence that "some form of upper bound on the norm … is required in order to prove Bayesian model selection
consistency" (item 4): same type; their bound grows with the hyperparameter $g$. Equivalently, A6 says that the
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
Where it holds (derived): for $\operatorname{Corr}(x)_{jk}=\rho^{|j-k|}$, with $\varphi^2=(1-\lvert\rho\rvert)/(1+\lvert\rho\rvert)$ for $\lvert\rho\rvert<1$ (the
spectral density of the AR(1) sequence is at least this, and principal submatrices inherit the bound); for
equicorrelation $\rho\in[0,1)$, with $\varphi^2=1-\rho$; for a factor model $x=\Lambda f+u$ with $u$ uncorrelated
across predictors and with $f$, with $\varphi^2=\min_j\operatorname{Var}(u_j)/\operatorname{Var}(x_j)$. The study designs
are of the first kind: $\varphi^2=0.25$ in S1 and at $p=10^6$, at least $0.176$ in S2 (SDA E5).
**Why A5 alone is not enough.** In the example following [LS] A7′, two standardised
Gaussian predictors with correlation $1-d/n$ satisfy A5, but the Kullback–Leibler divergence over $n$ observations
between "the effect $b$ is on $x_1$" and "it is on $x_2$" is $n\cdot b^2(2-2\rho)/2=d\,b^2$ in noise units, which
tends to 0 at the threshold scale.

**L-07(b) (A7′(b)). Route: Literature, for the form and the rate; details in §4.**
(i) If $p\ge n^a$ for fixed $a>0$, then $\log p\le\log(p\sqrt n)\le(1+\tfrac1{2a})\log p$. Hence $t_{n,p}$ has order $\sqrt{\log p/n}$. Yang, Wainwright and Jordan, Corollary 1(a), (9a) (item 4, $p\ge n$), and Castillo, Schmidt-Hieber and van der Vaart, Theorem 5 and Corollary 1 (item 5), give a per-coefficient lower bound with a sufficiently large fixed multiplier under their design and prior conditions. If $p$ grows more slowly than every power of $n$ (including fixed $p$), $\log p=o(\log n)$ and $t_{n,p}$ has order $\sqrt{\log n/n}$, larger than $\sqrt{\log p/n}$. Rossell’s (9) (item 6) is per coefficient, carries the prior dispersion $\tau$ inside $\log(\tau n)$, and uses $\gg$, a diverging multiplier. For comparable logarithms our fixed $C_\beta$ asks less in rate. Narisetty and He’s Condition 4.4 (item 3) has $\log(\sqrt n\vee p_n)$ for the projected signal of the whole vector. For necessity, item 7 concerns only the $\log p$ term, for a standard Gaussian design with support drawn uniformly at random and an unspecified constant.
(ii) *The constant is not part of the credibility claim.* The numerical multiplier is proved for this posterior, does
not match the literature, is not sharp, and the simulated signals are below the proved threshold (§4.3–4.5).

**Cor 1 hypothesis ($b_{\min}\ge\underline b>0$ fixed). Route: Literature.** L-07 note 1 records this sufficient special case and its own test. Fan and Lv, Condition 3 at $\kappa=0$, assume a fixed positive minimum coefficient with unit-variance predictors and fixed noise SD $\sigma$ (item 15(b), pp. 24–25). In standardized effects this is the same form. Supporting comparison: Song and Liang’s statements give no effect lower bound. Their proofs of Theorem 2.3 (supplement pp. 5–6) and Theorem S (p. 15) treat $\min_i|\beta_i^*|$ as a positive constant on raw coefficients with fixed $\sigma^*$ (item 2). Corollary 1 bounds standardized effects while allowing raw scales to vary. Its antecedent implies L-07(b) with $C_\beta=C_{\rm sel}+1$ from the index in §1.3.

**Empirical route.** Not used; no property and no threshold is named, and no experiment is proposed.

## 3. Sketch, and where each assumption is used

**Sketch.** Subtract $\alpha^*$ from the response and divide by $\sigma_*$: the model marginal does not change, so take
unit noise ([PF] Step 0). Build an event $\mathcal A_n$ on the raw design alone, of probability at least
$1-5n^Ae^{-c_2n/L^4}$: sample variances within a factor 2 of the population ones, and a lower isometry on directions
with at most $q_n=\min\{p,\lceil C_q\log n\rceil\}$ nonzero entries ([FL] Step 1). On $\mathcal A_n$ the standardised
design satisfies the four hypotheses of the fixed-design theorem T03♯: bounded energy (E), a fixed floor (F$_\lambda$)
on $S_0$ plus at most $j_0$ nulls, a floor $g_0$ (F$_w$) on $S_0$ plus $O(\log n)$ nulls, and, for (b), the sample
beta-min BM($c$) with $c=C_\beta^2/16>c_0$ ([FL] Steps 2–5). The noise is independent of the design, so conditionally
on the design the posterior is a fixed-design posterior with exact Gaussian noise ([PF] Step 2). In the fixed-design
theorem, the truncated beta-binomial prior bounds the posterior mass above the size cutoff $m^\sharp_n=O(\log n)$;
below it, the weak floor gives full rank, the Gaussian projection laws and the determinant penalty for extra
predictors, and the strong floor bounds the loss from omitting a strong predictor among rivals with at most $j_0$ nulls. T03♯ gives the two bounds for every
such design; a diagonal argument makes them uniform over the class (`L-RAND.md` (U)), and integrating over the design
adds $P(\mathcal A_n^c)$ ([PF] Steps 3–4). The PIP, HPM and MPM claims are deterministic (`L-POST.md`). For Δ2, the
fixed-design bound in expectation (Prop. ER, `Wave3/W3-POST2/lemmas/C_expectation.md` case (i)) is integrated the same
way ([PF] Step 6).

### 3.1 By assumption

| Assumption | Where it is used (file, step, lines) | For what |
|---|---|---|
| **A1** | [PF] Step 0, l.85–94; [FL] Step 1, l.96–99 (through B1(a), B2-core); [PF] Step 2, l.124–131, and Step 3, l.141–143; inside the core: [T03R] Lemma B, l.138–143, and (C2), l.174; [T03R] T02(i♯), l.93; [PF] Step 6, lines 197–213, Prop. ER case (i) in `C_expectation.md` | $\alpha^*,\sigma_*$ deterministic, so the reduction to unit noise is exact; i.i.d. rows, for the probability of $\mathcal A_n$; noise independent of the design, for conditioning and Fubini; **exact normality**: $\chi^2$ laws of projected noise, and the identity $E[m_b/f_0]=1$ behind the bound on the posterior model size. Independent Gaussian noise permits conditional integration and Fubini for the mean loss. |
| **A2** ($1\le s_0\le s$) | [PF] Step 0, l.97; [FL] Step 2, l.102 and l.108; [FL] Step 3, l.115–117, and Step 4, l.131–135; [PF] Step 3, l.134–138; [PF] Step 6, lines 197–205 | $S_0\ne\emptyset$; $s_0\le K$ once $n\ge2s$; the energy bound sums at most $s$ terms; both windows fit inside $q_n$; constants are maxima over the finitely many $s_0\le s$. Step 6 maximizes the bounds in `C_expectation.md` case (i) over $1\le s_0'\le s$. |
| **A3** | [FL] Step 1, l.98–99; Step 2, l.101; Step 4, l.131; Step 5, l.143; [PF] Step 5, l.181; inside the core: [T03R] (C8), l.197; [PF] Step 6, lines 205–215 | $P(\mathcal A_n^c)\le5n^Ae^{-c_2n/L^4}$; $p_{\rm ret}=p\ge2$; $\log\binom p{s_0}\le s_0A\log n$, so the weak window is $O(\log n)$; $\log(p\sqrt n)\ge\tfrac12\log n$; $\log(p\sqrt n)\le(A+\tfrac12)\log n$ (Cor 1); the count $n^{As_0}$ of deletion patterns, which fixes $j_0$ and $C_*$. The same dimension bound controls $P(\mathcal A_n^c)$ when integrating Prop. ER. |
| **A4 · positive finite predictor variances** | [FL] deterministic interface, lines 55–58, and Step 0, lines 93–94. [PF] Step 6 uses that interface on $\mathcal A_n$. | Defines $\zeta_j$, $b_j$ and $\operatorname{Corr}(x_T)$ and permits the deterministic transfer to normalized sample columns on the event. |
| **A4 · sub-Gaussian inequality** | [FL] Steps 0–1, lines 88–99, only. [PF] Step 6, lines 209–215, consumes the resulting probability bound. | Controls $P(\mathcal A_n^c)$ on the single window $c=C_q+1$, including the exceptional-design term in the expectation. |
| **A5** | [FL] Step 0, l.92–93; Step 4, l.129–139; inside the core: [T03R] (B1), l.139, (C4)–(C5), l.178–185, (C8), l.194–197; [PF] Step 6, lines 197–205, `C_expectation.md` case (i) | (F$_w$) with $g_0=c_\psi/8$ on $S_0\cup J$, $\lvert J\rvert\le m^\sharp_n$: full rank, exact $\chi^2_{\lvert J\rvert}$ laws and the Occam factor $(n+1)^{-\lvert J\rvert/2}(1+1/g_0)^{\lvert J\rvert/2}$ for supersets; rivals with more than $j_0$ nulls are absorbed by the superset tail. Prop. ER uses (F$_w$). |
| **A6** | [FL] Step 2 (ii), l.103–109, with `Dept/a6_snr/BRIDGE.md` Lemma BS, l.140–150; inside the core: [T03R] l.76–97; [PF] Step 6, lines 197–205, `C_expectation.md` case (i) | $\varphi^2\sum_{j\in S_0}b_j^2\le\bar\kappa$, so $b_j\le\sqrt{\bar\kappa}/\varphi$; then (E): $\|\mu\|^2\le nM_E$, $M_E=2s^2\bar\kappa/\varphi^2$; the response scale stays in a fixed range ($P(\mathcal B_n^c)\le(8+24M)/(n-1)$) and the true model's marginal likelihood is bounded below (Lemma den′). Prop. ER uses the energy bound (E). |
| **A7′(a)** | [FL] Steps 2(ii), 3 and 5, lines 103–106, 114–125, 141–142. [T03R] T02(i♯) and Lemma den′, lines 76–97, and (B2), (C3), (C6)(b), (C7), (C10), lines 140, 176–201. [PF] Step 6, lines 197–205, `C_expectation.md` case (i). | With A6, bounds each $b_j$. For at most $j_0$ nulls, (B2), (C3), (C6)(b), (C7) use the normalized anchored floor in the projection, ridge and missing-signal bounds. With $J=\emptyset$, $\lambda_{\min}(R_{S_0})\ge\varphi_0^2$ enters the true-model denominator inside the size tail. Step 6 uses (F$_\lambda$) and its $J=\emptyset$ case (F$_0$) in Prop. ER. |
| **A7′(b)** | [FL] Step 5, lines 141–147. [PF] Steps 4(b), 5 and 6, lines 167–171, 180–186, 197–208. [T03R] (C6)–(C10). | Under BM($c$), every rival of size at most $m^\sharp_n$ that misses a true predictor and has at most $j_0$ nulls loses signal $\ge c_0\log n$ ([T03R] (C7), (C10)). Rivals with more than $j_0$ nulls get no signal bound: they are bounded by the crude ratio (C6)(a) and the superset tail (C8), which rests on A5. Models larger than $m^\sharp_n$ are bounded by the size tail (C9). Part (a) applies the cutoff to $J_n$ only ([P3] (iv), lines 366–378). Corollary 1 derives BM($c$), and [PF] Step 6 uses it in Prop. ER, `C_expectation.md` case (i). |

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

### 4.2 The literature by dimension regime

- **Polynomial dimension bounded below by a power.** If $p\ge n^a$ for fixed $a>0$, then $\log p\le\log(p\sqrt n)\le(1+\tfrac1{2a})\log p$. Hence $t_{n,p}$ has order $\sqrt{\log p/n}$. Yang, Wainwright and Jordan, Corollary 1(a), (9a) (item 4, $p\ge n$), and Castillo, Schmidt-Hieber and van der Vaart, Theorem 5 and Corollary 1 (item 5), give a per-coefficient lower bound with a sufficiently large fixed multiplier under their design and prior conditions. For item 5, take fixed sparsity, compatibility factors bounded away from zero, and column norms of order $\sqrt n$.
- **Subpolynomial or fixed dimension.** Here $\log p=o(\log n)$ and $t_{n,p}\asymp\sqrt{\log n/n}$, above the $\sqrt{\log p/n}$ scale. Rossell (2022), (9), p. 11 (item 6), gives a sufficient per-coefficient condition under the complexity prior,
  $$\min_{j\ \mathrm{active}}|\theta^*_j|^2/\phi^* \gg [\log(\tau n)+(1+c)\log p]/n.$$
  Its first term contains the prior dispersion $\tau$, and $\gg$ requires a diverging multiple. For comparable logarithms our fixed multiplier asks less in rate. Narisetty and He (2014), Condition 4.4 (item 3), put a $\log(\sqrt n\vee p_n)$ threshold on the projected signal of the whole true vector. This supports the two-term order only. Our half-log-$n$ term arises from the unit-information determinant penalty. For the two-predictor example a sufficiently small multiplier fails (§1.4 note 4).
- **Necessary order.** Wainwright (2009), Theorem 2 (item 7), gives the $\log p$ part only, with an unspecified constant, for i.i.d. standard Gaussian designs and a support drawn uniformly at random. For fixed sparsity and growing $p$, $\log(p/s_0)$ has order $\log p$. The example of §1.4 note 4 concerns this particular posterior.
- **Additional comparison.** Meinshausen and Yu (item 14), Corollary 2, concerns a thresholded Lasso under design incoherence, $t_n\to\infty$, $s_n=o(t_n^2e_n^{-4})$, and $\min_{k:\beta_k\ne0}|\beta_k|\gg\sigma t_n\sqrt{\log p_n/n}$.

### 4.3 The constant
$C_\beta>C_{\rm sel}(s,A)=4\sqrt{c_0(s,A)}$ (formula in §1.1; the same formula is in
`Dept/proofs_fix/tex/fragments/05d_F2_csel_remark.tex` and `Docs/Writing/manuscript/sections/appendices.tex`,
"Explicit constants"). For $A\ge1$, $j_0(k)$, $C_*(k,A)$ and $32[k(A+1)+2]$ increase with $k$, so the maximum defining $c_0(s,A)$ is attained at $k=s$.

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
square root of the product of three losses: 2 (sample against population standard deviation), 4 ($\varphi_0=\varphi/2$) and 2 (the last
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

The gap $G$ uses the smallest active effect and the specified $\varphi$. The largest-effect comparison $c_{\max}$ sets $\varphi=1$, so it can certify that the strong set is empty for every admissible $\varphi$.

**What follows.**
- *Exact selection.* In the table $G\ge43$ in S1 and $G\ge86$ at $p=10^6$ (rounded ratios with $\varphi=0.5$). The S2 comparison below is already decisive before $\varphi$.
- *Part (a) and every planned cell.* In S1 the maximum of $c_{\max}$ is 7.70 to two decimals (7.7037764 before rounding to the precision of the table), strictly below 7.71. In S2 it is at most 2.61. For the $p\ge10^4$ plan, the predictor-law table confirms unit predictor variances, $\sigma_*=1$ and $\lvert\beta_j^*\rvert\le1$ in the signal configurations, including ADJ-OPP, IND and BLK. Thus $c_{\max}\le1/t_{n,p}\le7.99$ throughout the plan. In the experiment plan’s §2.3 the largest reciprocal on the ordinary rows occurs at $(n,p)=(800,10^4)$ and is below $7.984$. At the conditional $(1000,10^6)$ row it is below $7.610$. These bounds are below $C_{\rm sel}\ge45.25$. Thus every admissible $\varphi,C_\beta$ gives $J_n=\emptyset$ on every S1, S2 and planned row, including the null control by definition. Sources: `Docs/Experiments/P1M/EXPERIMENT_PLAN.md` §§2.1–2.3 and `Docs/Experiments/P1M/DECISIONS.md` D-10, H-1.
- *Against the weaker inequality the proof consumes* (§4.4: $\sqrt{8c_0}\,r_n$ in place of $C_{\rm sel}\,t_{n,p}$), the
  shortfall is still a factor 24 to 26 at S1, SNR 3, and 53 at the strong $10^6$ cell.
- *Corollary 1* concerns a sequence with fixed effects, from $n^*$ on. For $\underline b=1$, $\varphi=1$:
  $n^*\approx3.3\times10^4$ at $(s,A)=(1,1)$, $1.1\times10^5$ at $(5,1)$, $2.1\times10^5$ at $(10,1)$, $4.1\times10^5$ at
  $(5,2)$. S1's effects shrink like $\sqrt{\log p/n}$ by construction, so S1 is not such a sequence. The $10^6$ design
  has fixed effects, but its rows are far below $n^*$.
- S2 ($p=1000$; the table has the two pairings $(n,s_0)=(50,5)$ and $(100,10)$, 60 cells each): $C_{\rm sel}(s_0,A_n)\,t_{n,p}=43.2$ and $38.3$; the largest $b_{\min}$ is $1.095$ and $0.775$, so the shortfall is at least 39 and 49 before $\varphi$. The largest effect gives $c_{\max}\le2.61$ and $2.56$.
- *Reading.* In S1 exact recovery is 92–98 out of 100 at SNR 2 and 3 (SDA E0), at $c_{\rm ach}$ between 1.6 and 2.6, that is 40 to 70 times below the proved threshold. The value $\sqrt2$ of §1.4 note 4 is proved in a two-predictor example with independent predictors; it locates no boundary for S1. The simulations describe behavior below the sufficient threshold. Their observed recovery does not estimate a sharp threshold for the theorem.
- *Not sharp.* Failure is proved only below $\sqrt2$ (§1.4 note 4). The proved sufficient constant is at least
  $45.25$, that is 32 times $\sqrt2$, and 75 times at $s=10$. Each step that produces it is conservative
  ([LS] note (1)).
- *Wording for the paper* ([LS] §5 item 3, kept): "for every fixed $C_\beta$ larger than a constant
  $C_{\rm sel}(s,A)$, given explicitly in the supplement and not sharp". Add one sentence: the signals of the
  simulation study are below this threshold.
- *Out of scope here:* sharpening the constant (a route to about $5.16(1+\eta)$ is an optional item,
  `FOLLOW_UPS.md` §4, l.104).

## 5. Open points

- **O-1 (Δ2).** The judge accepted the stronger conclusion with the wording of §1.2(b), for owner approval at phase 1. Phase 2 must check [PF] Step 6 and Prop. ER case (i) against this text, the Markov step, the lower bound in §1.4 note 3, and the PIP threshold in note 5.
- **O-2 (possible strengthening, not proposed).** The rate in (a) is not sharp. The checked fixed-design argument
  already gives $O_P(n^{-1/2})$ there: in [P3] (iv), l.374–378, the two terms are $O_P(n^{-1/2})$ and
  $O_P(n^{-2}+(\log n)^{(j_0+1)/2}/n)$; the superset term, the only source of $\sqrt{\log n}$, does not enter. The
  registered statement (`L-T03sharp.md` (iv)) and `L-RAND.md` (U) are written with $r_n$. The gain is $\sqrt{\log n}$
  in a bound that is not sharp in either form, and (a) and (b) now share one rate.
- **O-3 (possible strengthening, not proposed).** An expectation bound for (a) is within reach: Lemma C2 of
  `C_expectation.md` needs no beta-min, and the underfitting term is bounded on the good event by [T03R] (C8) with the
  constant of (C10) applied to $\{S:j\notin S\}$, $j\in J_n$. Adopting it would require a new phase-1 statement ruling and a separately checked proof. [LS] note (7) also leaves it out.
- **O-4 (judged).** The suggestion to replace the threshold by a fixed $C'r_n$ with $C'>\sqrt{8c_0(s,A)}$ (§4.4) was not adopted. It would change L-07 and hide $\log p$ in the constant.
- **O-5 (judged).** The judge rejected a ledger row for the posterior, which is defined in §1.1.
- **O-6 (scope).** $s_0=0$ is not claimed, so "consistency around the true model" excludes the null model. The
  fixed-design core assumes $s_0\ge1$. An HQ adviser lists the null model as the first thing a referee may ask
  (`Docs/HQ/advisers/MILD_POINTS_FABLE_2026-12-01.md`, last section, item 1). Not proposed in this cycle.
- **O-7 (credibility disposition).** The judge accepted the stronger population precedent for L-05 and the unit-noise conversion for L-06. L-07 awaits the judge’s check of the two-regime beta-min comparison and the separate Literature route for Corollary 1.
- **O-8 (wording, for Writing; no ledger text involved).** The plain-English text under A7′ in [LS] says that below
  $\sqrt{\log p/n}$ "no method can recover the support uniformly over the unknown support locations". The cited result
  is for i.i.d. Gaussian designs and a random support; the sentence should say so. In [LS] note (6), "for every data
  set in the proof domain" should add "with no predictor dropped".
- **O-9 (available, not proposed).** With no beta-min at all, the fixed-design core also gives
  $\Pi(S\supsetneq S_0\mid D_n)=O_P(r_n)$ (`L-T03sharp.md`, l.29; random design by `L-RAND.md` (T)). It does not control
  swaps, so it is not a statement about false positives, and it is left out.
- **O-10 (owner decision on Theorem 3).** No ledger row changed. Theorem 3’s corollary cites “the conclusion of Theorem 2(b)”. With Δ2 this now includes the expectation bound. Theorem 3 must either name the conclusions it uses or check the expectation form for its candidate problem.

## 6. Literature and source versions

All 18 items: VERIFIED, `CITE_VERIFY.md`. Sonnet’s round-1 record contains the quotations, page checks, and comparisons. The table gives the version actually read. Each comparison applies to the indicated clause of the source.

| # | Role | Reference | Version read and place | Form and strength |
|---|---|---|---|---|
| 1 | Core L-02. Supporting L-01, L-04, L-05, L-06 | Song, Q. and Liang, F. (2015). A split-and-merge Bayesian variable selection approach for ultrahigh dimensional regression. *JRSS-B* 77(5), 947–972. [DOI](https://doi.org/10.1111/rssb.12095) | Owner’s OUP journal copy. Model (1), density (2), (3)–(4), Theorem 1, Conditions 1 and 3, pp. 947, 950, 952–955. | Fixed sparsity (4). With bounded predictors and fixed noise, (3) implies A6. Condition 1 uses an absolute scale for sparse linear forms. Its relation to A4 is “same type, not nested”. Condition 3 is a population sparse eigenvalue floor. |
| 2 | Supporting Cor 1, L-03, L-05, L-07(a) | Song and Liang (2015), online supplement to item 1. [DOI](https://doi.org/10.1111/rssb.12095) | Owner’s supplement copy. Theorem 2.3 proof, pp. 5–6. Theorem S (22)–(23), p. 13, proof and (26), p. 15. Cor S1, p. 16. | The proofs use a fixed positive raw minimum at fixed noise scale. The statements give no lower bound. Sample eigenvalue floors on larger sets may vanish. The dimension regime of their Cor S1 permits faster growth than A3. |
| 3 | Core L-02. Two-term rate for L-07(b). Supporting L-04, L-05 | Narisetty, N. N. and He, X. (2014). Bayesian variable selection with shrinking and diffusing priors. *Ann. Statist.* 42(2), 789–817. [DOI](https://doi.org/10.1214/14-AOS1207) | [arXiv:1405.6545v1](https://arxiv.org/pdf/1405.6545v1). Conditions 4.3–4.5, p. 11. Lemma 6.1, pp. 16–17. | Fixed true size (4.3). Condition 4.4 uses $\log(\sqrt n\vee p_n)$ for a whole-vector projected-signal contrast with a factor $\lvert t\rvert$. Condition 4.5 uses the smallest nonzero sample eigenvalue and an upper spectral bound. Lemma 6.1 uses isotropic sub-Gaussian rows. |
| 4 | Core L-07(a,b). Supporting L-06 | Yang, Y., Wainwright, M. J. and Jordan, M. I. (2016). On the computational complexity of high-dimensional Bayesian variable selection. *Ann. Statist.* 44(6), 2497–2532. [DOI](https://doi.org/10.1214/15-AOS1417) | [arXiv:1505.07925v1](https://arxiv.org/pdf/1505.07925v1). Assumptions A (7a) and B (RE), pp. 7–8. Theorem 1 (8), Corollary 1(a) (9a), p. 9. | For $p\ge n$, a fixed multiplier on $\sigma_0\sqrt{\log p/n}$ per active coefficient under (9a). The RE condition is on all small sets of a fixed sample design. The signal-energy ceiling in (7a) depends on $g$. |
| 5 | Core L-07(a,b) | Castillo, I., Schmidt-Hieber, J. and van der Vaart, A. (2015). Bayesian linear regression with sparse priors. *Ann. Statist.* 43(5), 1986–2018. [DOI](https://doi.org/10.1214/15-AOS1334) | [arXiv:1403.0735v3](https://arxiv.org/pdf/1403.0735v3). Definition 2.3, p. 7. Theorem 5 and Corollary 1, pp. 13–14. | Sample-design sparse singular values and compatibility factors. With fixed sparsity, those factors bounded below and column norms of order $\sqrt n$, the threshold has order $\sqrt{\log p/n}$ with a sufficiently large fixed multiplier. Their strongest Theorem 5 form also uses mutual coherence. |
| 6 | Core L-07(b) | Rossell, D. (2022). Concentration of posterior model probabilities and normalized $L_0$ criteria. *Bayesian Anal.* 17(2), 565–591. [DOI](https://doi.org/10.1214/21-BA1262) | [arXiv:1806.04071v7](https://arxiv.org/pdf/1806.04071v7). Condition (9), p. 11. Comparison, pp. 11–12. | Per-coefficient squared signal in noise units $\gg[\log(\tau n)+(1+c)\log p]/n$ for the complexity prior. The first term depends on prior dispersion. For comparable logarithms, a fixed multiplier asks less than their diverging one. Use item 7 directly for necessity. |
| 7 | Core L-07(b), $\log p$ necessity | Wainwright, M. J. (2009). Information-theoretic limits on sparsity recovery in the high-dimensional and noisy setting. *IEEE Trans. Inf. Theory* 55(12), 5728–5741. [DOI](https://doi.org/10.1109/TIT.2009.2032816) | [arXiv:math/0702301v2](https://arxiv.org/pdf/math/0702301v2). Theorem 2, p. 4. | An unspecified constant in the $\log(p/s)$ lower bound, for an i.i.d. standard Gaussian design and support drawn uniformly at random. For fixed $s$ and growing $p$, this supports the $\log p$ term only. |
| 8 | Supporting L-07(a) | Wainwright, M. J. (2009). Sharp thresholds for high-dimensional and noisy sparsity recovery using $\ell_1$-constrained quadratic programming (Lasso). *IEEE Trans. Inf. Theory* 55(5), 2183–2202. [DOI](https://doi.org/10.1109/TIT.2009.2016018) | [arXiv:math/0605740v1](https://arxiv.org/pdf/math/0605740v1). Condition (17), p. 8. | Fixed population lower eigenvalue on the support ($J=\varnothing$). Their assumptions also bound the top eigenvalue. |
| 9 | Core L-05 and L-07(a) | Zhang, C.-H. and Huang, J. (2008). The sparsity and bias of the Lasso selection in high-dimensional linear regression. *Ann. Statist.* 36(4), 1567–1594. [DOI](https://doi.org/10.1214/07-AOS520) | [arXiv:0808.0967v1](https://arxiv.org/pdf/0808.0967v1). SRC (2.13), p. 6. Remark 5, p. 13. Population (4.5) and Proposition 2(i), p. 14. | The two-sided population Riesz bound gives the correlation floor $\rho_*/\rho^*$ on every subset after standardization. The sample SRC is a separate comparison. |
| 10 | Core L-04 | Rudelson, M. and Zhou, S. (2013). Reconstruction from anisotropic random measurements. *IEEE Trans. Inf. Theory* 59(6), 3434–3447. [DOI](https://doi.org/10.1109/TIT.2013.2243201) | [arXiv:1106.1151v1](https://arxiv.org/pdf/1106.1151v1). Definition 1.5, Theorem 1.6, pp. 5–6. | Isotropic $\psi_2$ directions and a deterministic transform. For centered rows the all-direction bound implies the sparse variance-relative bound by item 11. Their definition does not stipulate centering. |
| 11 | Core L-04 | Vershynin, R. (2018). *High-Dimensional Probability*. Cambridge Univ. Press. [DOI](https://doi.org/10.1017/9781108231596) | [Author’s first-edition draft, 20 May 2024](https://www.math.uci.edu/~rvershyn/papers/HDP-book/HDP-1.pdf). Proposition 2.5.2, book pp. 24, 27. | For mean-zero variables the sub-Gaussian norm controls the MGF up to an absolute constant. This supplies the conversion in §2.3. |
| 12 | Supporting L-05 and L-03 | Shin, M., Bhattacharya, A. and Johnson, V. E. (2018). Scalable Bayesian variable selection using nonlocal prior densities in ultrahigh-dimensional settings. *Statistica Sinica* 28(2), 1053–1078. [DOI](https://doi.org/10.5705/ss.202016.0167) | [arXiv:1507.07106v4](https://arxiv.org/pdf/1507.07106v4). Assumptions 2–5 and the comment after Assumption 5, p. 14. | A decreasing floor $\succ\tau_{n,p}/n$ for the smallest nonzero sample eigenvalue. The comment allows polynomial dimension. |
| 13 | Core L-05, same type | Bickel, P. J., Ritov, Y. and Tsybakov, A. B. (2009). Simultaneous analysis of Lasso and Dantzig selector. *Ann. Statist.* 37(4), 1705–1732. [DOI](https://doi.org/10.1214/08-AOS620) | [arXiv:0801.1095v3](https://arxiv.org/pdf/0801.1095v3). Assumption 2 and following paragraph, pp. 8–9. | For bounded $\phi_{\max}$, a floor $c/\log n$ on sets of size $s\log n$ on the sample matrix. |
| 14 | Supporting L-05 and L-07(b) | Meinshausen, N. and Yu, B. (2009). Lasso-type recovery of sparse representations for high-dimensional data. *Ann. Statist.* 37(1), 246–270. [DOI](https://doi.org/10.1214/07-AOS582) | [arXiv:0806.0145v2](https://arxiv.org/pdf/0806.0145v2). §2.2.3, p. 9. Corollary 2, p. 12. | Sparse eigenvalues may converge slowly to zero. Corollary 2 also needs an incoherent design, $t_n\to\infty$, $s_n=o(t_n^2e_n^{-4})$, and a minimum coefficient $\gg\sigma t_n\sqrt{\log p_n/n}$. |
| 15 | Core L-06 and Cor 1 | Fan, J. and Lv, J. (2008). Sure independence screening for ultrahigh dimensional feature space. *JRSS-B* 70(5), 849–911. [DOI](https://doi.org/10.1111/j.1467-9868.2008.00674.x) | [arXiv:math/0612857v2](https://arxiv.org/pdf/math/0612857v2). Predictor convention, p. 24. Conditions 2–3, p. 25. Energy inequality, p. 30. | Unit predictor variances and fixed positive noise SD make the variance clause equivalent to A6 after rescaling. Condition 3 at $\kappa=0$ gives the corollary’s fixed effect floor. Their screening result has an additional marginal covariance condition. |
| 16 | Core L-02 | Johnson, V. E. and Rossell, D. (2012). Bayesian model selection in high-dimensional settings. *JASA* 107(498), 649–660. [DOI](https://doi.org/10.1080/01621459.2012.682536) | [Publisher’s journal file on the UNC course site](https://hannig.cloudapps.unc.edu/STOR757Bayes/handouts/JohnsonRussell2012.pdf). §2 and Theorem 1, p. 651. | Fixed true-model dimension in their $p\le n$ setting. Items 1 and 3 also establish the route. Sonnet used the third-party posting of the journal text. |
| 17 | Supporting L-01 | Jiang, W. (2007). Bayesian variable selection for high dimensional generalized linear models: convergence rates of the fitted densities. *Ann. Statist.* 35(4), 1487–1511. [DOI](https://doi.org/10.1214/009053607000000019) | [arXiv:0710.3458v1](https://arxiv.org/pdf/0710.3458v1). Set-up, pp. 6–8. | I.i.d. pairs and random design in a generalized linear model. |
| 18 | Supporting comparison outside fixed sparsity | Fletcher, A. K., Rangan, S. and Goyal, V. K. (2009). Necessary and sufficient conditions for sparsity pattern recovery. *IEEE Trans. Inf. Theory* 55(12), 5758–5772. [DOI](https://doi.org/10.1109/TIT.2009.2032726) | [arXiv:0804.1839v1](https://arxiv.org/pdf/0804.1839v1). Theorem 1, condition (6), p. 4. | Theorem 1 states the constant $2-\delta$ in its own MAR–SNR normalization. It assumes $k\to\infty$ and therefore does not cover fixed $s_0$. |

**Core items by row.** L-02: 1, 3, 16. L-04: 10, 11. L-05: 9, 13. L-06: 15. L-07(a): 4, 5, 9. L-07(b): 4, 5, 6, 7; item 3 for the two-term rate. Corollary 1: core item 15(b), supporting item 2.

**Unreachable sources.** None. All 18 numbered sources were read in the versions identified above.
