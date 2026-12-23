# Theorem 2 + Corollary 1, phase 1, round 1: DRAFT_F (Prover-F2)

Prover-F2 (Claude Third seat), 2026-12-05. Brief: `BRIEF_PROVERS.md` (dept/theory-t2, acfc917f). Protocol:
`Docs/HQ/THEORY_PROTOCOL.md`. Paths are relative to `Theory_work/` unless they start with `Docs/`.
[LS] = `Dept/wave1_plan/LOCKED_STATEMENTS.md` (v1.1). [PF] = `Dept/wave2/S/PROOF.md` (PROOF@0.4, DEFINITIVE, with the
LOCK v1.1 edit). [FL] = `Dept/wave2/shared/L-FLOOR.md`. [T03R] = `Wave3/W3-T03ACC/sources/W1-T03R/PROOF.md`.
[P3] = `Old_Projects/New_BVS_Headquarters/branch_snapshots/main@c4ef0dc/Docs/Theory/proofs/T03_A2_selection_consistency/PROOF_v2.tex`.
[W3P] = `Wave3/W3-POST/STATEMENT.md`. P17 = `Dept/writing_answers/PRECEDENTS_2026-11-17.md`. PN =
`Dept/song_assumptions/PRECEDENTS_NEW.md`. SDA = `Dept/song_assumptions/SIMULATION_DATA_ANALYSIS.md`.
Nothing in this file is verified in the sense of the protocol: every literature item is for the Sonnet verifier.

**What I changed from the predecessor's draft (`DRAFT_F_cp.md`), and why.** I read it against the brief, [LS], [PF],
the shared lemmas, [T03R], [P3] and the two precedent files. I adopt its statement (Δ1, Δ2), its tags and its routes.
1. **Simulation comparison corrected (§4.5).** The predecessor compared the *largest* S1 effect with the threshold and
   left $\varphi$ out; A7′(b) is about $\varphi\,b_{\min}$. With $b_{\min}$ and $\varphi=\tfrac12$ the S1 signals are
   below the proved threshold by a factor 43 to 47 at the strongest setting, not 9 to 16. The 1M comparison is now
   made (the design is in `Docs/Experiments/P1M/`): a factor 66 to 132. S2 added.
2. **What the proof consumes (§4.4).** The proof uses only $\varphi\,b_{\min}>\sqrt{8c_0}\,\sqrt{\log n/n}$. I record
   this and its consequence (the required multiplier in A7′(b) units falls to $C_{\rm sel}/\sqrt{2a+1}$ when $p\ge n^a$).
   No change is proposed; it is open point O-4.
3. **The posterior is written by formula in the statement (§1.1),** so the statement is readable on its own and contains
   no claim about the code.
4. **Credibility of A7′(b) and A7′(a) completed (§2.3).** A7′(b) is implied, from an explicit index on, by fixed
   effects, which is Song and Liang's own setting; A7′(a) and A4 now list design families in which they hold. I dropped
   the predecessor's paragraph on "six covariance scenarios" (not checked by me, and not the current suite).
5. **Two possible strengthenings of part (a) recorded as open points, not adopted (O-2, O-3).**
6. Part (b) is restated with the expectation bound first; the in-probability statement then has an explicit constant.
   Sketch re-indexed by assumption (§3.1). Numbers recomputed (§4.3, §4.5).

## 0. Summary

- **Statement.** Thm S and Cor S1 of [LS] v1.1, with two separable changes. **Δ1** (wording): the proof constant
  $C_*$ is written out. **Δ2** (strengthening, already proved in [PF] Step 6): part (b) gives
  $E^*\{1-\Pi(S_0\mid D_n)\}\le C_Er_n$, hence $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\ge1-2C_Er_n$ in place of "$\to1$".
  Without Δ2 the statement is the locked one.
- **Assumptions.** Seven ledger rows, all "uses": L-01 … L-06 and L-07 (a), (b). No NEW, no CHANGES, so no REVISIT.
- **Credibility.** Fundamental: L-01, L-03. Literature: L-02, L-04, L-05, L-06, L-07(a), L-07(b) (form and rate).
  No Empirical route; no experiment proposed.
- **Sketch.** Every assumption is used; §3.1 gives file, step and lines for each.
- **Beta-min.** Form and rate standard (§4.2). The constant is not sharp: $C_{\rm sel}(1,1)\approx45.3$,
  $C_{\rm sel}(10,1)\approx106.1$ (the brief's figure), $C_{\rm sel}(5,2)\approx111.4$; failure is proved below
  $\sqrt2$. Every simulated signal (S1, S2, 1M) is below the proved threshold, by a factor of at least 20 (§4.5).

## 1. Statement

### 1.1 Setting

- **Data.** $(x_i,y_i)$, $i\le n$, are i.i.d. copies of $(x,y)$, $x\in\mathbb R^p$ in original units. $p$ and the law of
  $(x,y)$ may depend on $n$. A constant is **fixed** if it does not depend on $n$.
- **Truth** (under A1). $y=\alpha^*+x^\top\beta^*+\varepsilon$, $S_0=\operatorname{supp}\beta^*$, $s_0=|S_0|$,
  $\zeta_j=(x_j-Ex_j)/\operatorname{sd}(x_j)$. Standardised effect: $b_j:=|\beta^*_j|\operatorname{sd}(x_j)/\sigma_*$;
  $b_{\min}:=\min_{j\in S_0}b_j$.
- **Posterior.** Take a data set with a non-constant response and $p_{\rm ret}\ge2$ predictors that are not constant
  in the sample. Drop the constant predictors. Let $X$ be the centred design with every column scaled to squared norm
  $n-1$, and $\tilde y$ the centred response scaled the same way. Models are the sets $S$ of retained predictors with
  $|S|\le K:=\min(p_{\rm ret},\lfloor n/2\rfloor)$. The working model is
  $$\tilde y\mid S,\beta_S,\sigma^2\sim N_n(X_S\beta_S,\sigma^2I_n),\qquad\beta_S\mid S,\sigma^2\sim N\big(0,\ n\sigma^2(X_S^\top X_S+I)^{-1}\big),\qquad\sigma^2\sim\mathrm{IG}(0.01,0.01),$$
  with prior probability of $S$ proportional to $1\big/\binom{2p_{\rm ret}-1}{|S|}$ (the beta-binomial$(1,p)$ prior,
  truncated at $K$). $\Pi(S\mid D_n)$ is the exact marginal posterior of $S$ in this model; a set containing a dropped
  predictor has probability 0. (Closed form: `Dept/wave2/shared/L-SCORE.md` (1)(a). This is the target of engine
  v3.1.1; the theorem is about this posterior, not about any sampler or any code.)
  $\mathrm{PIP}_j=\Pi(j\in S\mid D_n)$; $\mathrm{HPM}=\arg\max_S\Pi(S\mid D_n)$ (any tie rule);
  $\mathrm{MPM}=\{j:\mathrm{PIP}_j>1/2\}$.
- $r_n:=\sqrt{\log n/n}$. $P^*$, $E^*$: probability and expectation under the truth.
- **Other data sets** (constant response, or fewer than two non-constant predictors) count as failures in every
  probability, and the loss $1-\Pi(\cdot\mid D_n)$ is set to 1 on them in every expectation.
- **Constants.** $j_0(k):=\lceil(2A+1)k\rceil+1$,
  $$C_*(k,A):=2k+3\big[A\,j_0(k)+k+\log(j_0(k)+1)+1\big],\qquad c_0(s,A):=\max_{1\le k\le s}\max\{4C_*(k,A),\ 32[k(A+1)+2]\},$$
  $$C_{\rm sel}(s,A):=4\sqrt{c_0(s,A)},\qquad C_q:=2(s(A+2)+4)/\log2 .$$
  $n_{C_q+1}$ is the index from which A4 and A5 hold on sets of at most $(C_q+1)\log n$ predictors.

### 1.2 Theorem 2 (selection consistency)

Assume A1–A6 with $1\le s_0\le s$, and A7′(a). Fix a constant $C_\beta>C_{\rm sel}(s,A)$.

- **(a) Inclusion of strong predictors, with no lower bound on the other effects.** Let
  $J_n:=\{j\in S_0:\ \varphi\,b_j\ge C_\beta\sqrt{\log(p\sqrt n)/n}\}$, a deterministic set. Then
  $$\Pi(S\supseteq J_n\mid D_n)=1-O_P(r_n),\qquad\text{hence}\qquad\max_{j\in J_n}(1-\mathrm{PIP}_j)=O_P(r_n)$$
  (nothing to prove if $J_n=\emptyset$). Precisely: for every $\varepsilon>0$ there are $K_\varepsilon$, $n'_\varepsilon$,
  depending only on $\varepsilon$ and $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$, with
  $P^*\{1-\Pi(S\supseteq J_n\mid D_n)\le K_\varepsilon r_n\}\ge1-\varepsilon$ for every
  $n\ge\max\{n_{C_q+1},n'_\varepsilon\}$.
- **(b) Exact selection.** Suppose also that A7′(b) holds with this $C_\beta$ from its index $n_\beta$ on (so $J_n=S_0$
  for $n\ge n_\beta$). Then there are $C_E$, $n_E$, depending only on $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$, such
  that for every $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$
  $$\textbf{[Δ2]}\qquad E^*\{1-\Pi(S_0\mid D_n)\}\le C_E\,r_n .$$
  Consequently, for such $n$: $P^*\{1-\Pi(S_0\mid D_n)>K\,r_n\}\le C_E/K$ for every $K>0$, so
  $1-\Pi(S_0\mid D_n)=O_P(r_n)$;
  $$\max_{1\le j\le p}|\mathrm{PIP}_j-\mathbf 1\{j\in S_0\}|\le1-\Pi(S_0\mid D_n)\ \text{ for every data set};\qquad\textbf{[Δ2]}\quad P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\ge1-2C_E\,r_n .$$

*Plain English.* (a) Every true predictor whose standardised effect is above the threshold is included with posterior
probability close to one, however small the other true effects are. (b) If every true effect is above the threshold,
the posterior probability of the exact true model is $1-O(\sqrt{\log n/n})$ on average, hence also in probability;
every inclusion probability is within that distance of 0 or 1; and the highest-probability model and the
median-probability model both equal the true model except on data sets of total probability $O(\sqrt{\log n/n})$.

### 1.3 Corollary 1 (fixed effects)

Assume A1–A6 with $1\le s_0\le s$, and A7′(a). If $b_{\min}\ge\underline b$ for a fixed $\underline b>0$, the conclusions
of Theorem 2(b) hold with $C_\beta:=C_{\rm sel}(s,A)+1$ and $n_\beta\le n^*(\underline b,\varphi,A,s)$, the least $n\ge3$
with $(C_{\rm sel}+1)\sqrt{(A+\tfrac12)\log n/n}\le\varphi\,\underline b$.

*Plain English.* If every true standardised effect is at least a fixed size, however small, the true model is
recovered exactly. $C_{\rm sel}$ does not appear in the hypothesis; it only moves the index $n^*$ from which the
conclusion is claimed. ($\underline b$ is a standardised bound: a fixed raw effect with $\operatorname{sd}(x_j)\to0$ can be
undetectable.)

### 1.4 Notes that travel with the statement ([LS] notes, kept)

1. $C_{\rm sel}$ is a proof constant and is not sharp (§4). The inequality $C_\beta>C_{\rm sel}$ is strict.
2. $J_n$ is defined by population effects and may be empty. $s_0=0$ is not claimed.
3. The rate in (b) cannot be improved by more than $\sqrt{\log n}$: on every data set with a non-constant response and no predictor dropped,
   if $1\le s_0<p$ and $s_0+1\le K$, then $1-\Pi(S_0\mid D_n)\ge1/(1+\sqrt{n+1})$ (Prop. LB, `INFRA/registry/claims.tsv:346`).
   With Δ2 the expectation is therefore between orders $n^{-1/2}$ and $\sqrt{\log n/n}$.
4. Some lower bound on $C_\beta$ is necessary for this posterior: with two independent standard normal predictors and
   one effect $C_\beta\sqrt{\log(2\sqrt n)/n}$, $C_\beta<\sqrt2$, the posterior probability of the true model tends to
   0 in probability ([LS] Cor M1(ii); proof: the paper's Lemma `lem:B-aux-below`, fixed in
   `Dept/proofs_fix2/PROOFS_FIXES_R2.md` G2, G5).
5. Free consequence, for the prover of Theorem 5 (not in the statement): for every data set and every set $B$ of
   models, $|\Pi(B\mid D_n)-\mathbf 1\{S_0\in B\}|\le1-\Pi(S_0\mid D_n)$ (`Dept/wave2/shared/L-POST.md` 1). So under (b)
   the rule "$\mathrm{PIP}_j>q$" returns $S_0$ with probability at least $1-C_Er_n/\min(q,1-q)$, for any fixed
   $q\in(0,1)$.
6. Not claimed: a bound uniform over all laws at a single $n$; an expectation bound in (a); the null model.

### 1.5 Exact changes against [LS] v1.1

| # | Change | Kind | Why | Source |
|---|---|---|---|---|
| Δ1 | "$C_*$ the T03 proof constant" becomes the formula for $C_*(k,A)$ | wording; no content | A statement whose only constant points into an archived proof is not readable on its own | `Wave3/W3-T03ACC/sources/P3/STATEMENT.md:21`; I checked that it reproduces $c_0(5,2)=775.55$, $C_{\rm sel}=111.39$ and $49.82$ of [LS] note (1) |
| Δ2 | (b) gains $E^*\{1-\Pi(S_0\mid D_n)\}\le C_Er_n$; "$P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\to1$" becomes "$\ge1-2C_Er_n$"; the in-probability claim of (b) is then a consequence with $K_\varepsilon=C_E/\varepsilon$ | strengthening of the conclusion; no assumption changes | Proved and council-passed ([PF] Step 6; [LS] note (7) named it the "target for DEFINITIVE"). It gives exact recovery a rate, and with note 3 it is two-sided up to $\sqrt{\log n}$ | [PF] Step 6, l.188–217, with $C_E=C^\circ+1$, $n_E=\max\{n'',n_{A,L}\}$; then Markov's inequality and L-POST 2 on $\{1-\Pi(S_0\mid D_n)<\tfrac12\}$ |
| — | The setting writes the posterior by formula ([LS] §0 says "the method as coded") | wording; same object | Readable on its own; no claim about code inside the theorem | `Dept/wave2/shared/L-SCORE.md` Setting, (1)(a), (2)(a) |
| — | All assumptions, part (a), Cor S1 | unchanged | | |

Δ2 is separable. If HQ wants a zero-change statement, drop the two displays marked [Δ2] and restore "$1-\Pi(S_0\mid D_n)=O_P(r_n)$
… and $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\to1$" with [LS] note (5); nothing else in this draft depends on it. If Δ2 is
kept, phase 2 has one item beyond the proof-matches check: [PF] Step 6 against the new sentence, plus the Markov step.

## 2. Assumptions

### 2.1 Tags

| Assumption | Tag | Used by | Route |
|---|---|---|---|
| A1 Gaussian linear model | uses L-01 | (a), (b), Cor 1 | Fundamental |
| A2 Sparsity (the statement adds $1\le s_0$) | uses L-02 | (a), (b), Cor 1 | Literature |
| A3 Dimension | uses L-03 | (a), (b), Cor 1 | Fundamental |
| A4 Sub-Gaussian predictors | uses L-04 | (a), (b), Cor 1 | Literature |
| A5 No near-exact collinearity | uses L-05 | (a), (b), Cor 1 | Literature |
| A6 Bounded signal-to-noise ratio | uses L-06 | (a), (b), Cor 1 | Literature (and Fundamental) |
| A7′(a) Small-set floor | uses L-07, part (a) | (a), (b), Cor 1 | Literature |
| A7′(b) Beta-min | uses L-07, part (b) | (b). In (a) it is not assumed: its threshold only defines $J_n$. In Cor 1 it follows from $b_{\min}\ge\underline b$ for $n\ge n^*$ | Literature (form and rate) |

No NEW row and no CHANGES. Three things in the statement are not assumptions on the law of the data and get no row:
the restriction $1\le s_0$ (scope), the quantifier $C_\beta>C_{\rm sel}(s,A)$ (L-07 itself says it sits in the theorem),
and the definition of the posterior (§1.1; open point O-5). The hypothesis of Cor 1 is L-07(b) in a stronger, simpler
form. The theorem uses A4 and A5 on one window only, $c=C_q+1$; the ledger rows ask for every fixed $c$, which is more
than needed and is kept so that the rows stay shared with Theorem 1.

### 2.2 Text (copied from `Theory_work/LEDGER.md`, rows L-01 … L-07)

- **L-01.** **A1 (Gaussian linear model).** The pairs $(x_i,y_i)$ are i.i.d. copies of $(x,y)$, and $y=\alpha^*+x^\top\beta^*+\varepsilon$ with $\varepsilon\sim N(0,\sigma_*^2)$ independent of $x$ and $\sigma_*^2>0$. The quantities $\alpha^*,\beta^*,\sigma_*$ and $P_x$ may depend on $n$.
- **L-02.** **A2 (Sparsity).** $s_0\le s$ for a fixed integer $s\ge0$. $s_0$ may vary with $n$ inside $\{0,\dots,s\}$; constants are maxima over this range.
- **L-03.** **A3 (Dimension).** $2\le p\le n^A$ for a fixed $A\ge1$.
- **L-04.** **A4 (Sub-Gaussian predictors).** Every predictor has positive finite variance. There is a fixed $L\ge1$ such that, for every fixed $c>0$, there is $n_c$ with $E\exp(t\,w^\top\zeta)\le\exp\{L^2t^2\operatorname{Var}(w^\top\zeta)/2\}$ for all $n\ge n_c$, every $t\in\mathbb R$ and every $w\in\mathbb R^p$ supported on a set of at most $c\log n$ predictors.
- **L-05.** **A5 (No near-exact collinearity).** There is a fixed $c_\psi>0$ such that, for every fixed $c>0$, there is $n_c$ with $n\,\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge c_\psi$ for all $n\ge n_c$ and every nonempty set $T$ of at most $c\log n$ predictors.
- **L-06.** **A6 (Bounded signal-to-noise ratio).** There is a fixed $\bar\kappa>0$ with $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\,\sigma_*^2$.
- **L-07.** **A7′ (Identifiability and signal), replaces A7.** Put $j_0:=\lceil(2A+1)s_0\rceil+1$. **(a) Small-set floor (anchored at the true model).** $\lambda_{\min}\{\operatorname{Corr}(x_{S_0\cup J})\}\ge\varphi^2$ for every set $J$ of at most $j_0$ predictors outside $S_0$, for a fixed $\varphi\in(0,1]$ (used with $s_0\ge1$, so $S_0\cup J\neq\emptyset$). Sets are subsets of $\{1,\dots,p\}$, so their size is automatically at most $\min\{p,s_0+j_0\}$. **(b) Beta-min.** $\varphi\,b_{\min}\ge C_\beta\sqrt{\log(p\sqrt n)/n}$ for a fixed constant $C_\beta$. The assumption only names $C_\beta$; the quantifier "$C_\beta>C_{\rm sel}(s,A)$" sits in the theorem (Fable memo 1.5). With $\varphi$ inside, $C_{\rm sel}$ depends only on $(s,A)$. The condition may hold only from some index on; $n_\beta$ is the least integer such that (b) holds at every $n\ge n_\beta$ ($n_\beta=1$ if it holds at every $n$; §0, Thm S note 5).

### 2.3 Credibility, assumption by assumption

"Earlier check" = a check recorded in P17, PN or `Dept/cite_audit/` before this protocol. It is not the protocol's
verification. Full references and the points to confirm are in §6. "(derived)" = a one-line argument of mine, given
here so that the council can check it; it is not a literature claim.

**L-01 (A1). Route: Fundamental.** Normal noise is one of the protocol's two examples. The method's likelihood is the
Gaussian linear model, so A1 says that the model behind the posterior is correct, with a random design. It is Song and
Liang's model (item 1, model (1)). The proof needs exact normality in three places (§3.1, row A1); no robustness to the
noise law is claimed.

**L-02 (A2), with $s_0\ge1$. Route: Literature.** Same form and strength (a fixed bound on the size of the true model):
Song and Liang (2015), strict sparsity (4), p. 950 (item 1); Narisetty and He (2014), Condition 4.3, "the size of the
true model $|t|$ is fixed" (item 3); Johnson and Rossell (2012), §2, p. 651, "The dimension of the true model is
regarded as fixed" (item 16). Ours lets $s_0$ move inside $\{1,\dots,s\}$. $s_0\ge1$ restricts the claim; it is not a
condition to be believed (O-6).

**L-03 (A3). Route: Fundamental.** $p\le n^A$ is the protocol's other example: the high-dimensional regime, chosen
deliberately. Supporting literature, optional for the verifier: Shin, Bhattacharya and Johnson (2018), remark after
Assumption 5, that their results hold when $p$ grows polynomially (item 12); Song and Liang's selection corollary
(supplement, Cor S1) has $P_n<n^{\kappa\log n}$ (item 2).

**L-04 (A4). Route: Literature.** Same kind of condition (linear forms of the predictors are sub-Gaussian at the scale
of their own standard deviation): Rudelson and Zhou (2013), Definition 1.5 and Theorem 1.6, rows $\Psi\Sigma^{1/2}$ with
$\Psi$ isotropic and $\psi_2$ with constant $\alpha$ in every direction (item 10); Narisetty and He (2014), Lemma 6.1,
independent isotropic sub-Gaussian rows, used to pass to sample eigenvalues (item 3); Song and Liang (2015),
Condition 1, p. 953, their sub-Gaussian-type condition on $x$ (item 1; exact form for the verifier). Strength: **ours is
implied by Rudelson–Zhou's for centred rows**, with $L=\max\{1,C\alpha\}$, $C$ absolute (a centred $Z$ with
$\|Z\|_{\psi_2}\le\alpha\operatorname{sd}(Z)$ has $Ee^{tZ}\le\exp\{C^2\alpha^2t^2\operatorname{Var}(Z)/2\}$; item 11), and
ours asks it only along directions with $O(\log n)$ nonzero entries.
Where it holds (derived): Gaussian predictors with any covariance ($L=1$); $x=m+Bz$ with $z$ having independent,
centred, unit-variance coordinates that are sub-Gaussian with a common constant $L$ (then
$Ee^{t\,w^\top(x-m)}\le\exp\{L^2t^2\|B^\top w\|^2/2\}$ and $\|B^\top w\|^2=\operatorname{Var}(w^\top x)$), which covers
factor models with such factors and idiosyncratic parts. Known limit, to be stated in the paper: a binary predictor
with $P(x_j=1)\to0$ is not sub-Gaussian at its own scale with a fixed $L$ (P17 B7b).

**L-05 (A5). Route: Literature.** Same type (a floor, allowed to tend to zero, on the smallest eigenvalue over sets of
moderate size): Bickel, Ritov and Tsybakov (2009), Assumption 2 and the paragraph after it, equivalent to
$\phi_{\min}(s\log n)>c/\log n$ when $\phi_{\max}$ is bounded (item 13); Shin, Bhattacharya and Johnson (2018),
Assumption 4, smallest nonzero eigenvalue over $|k|\le q_n$ $\succ\tau_{n,p}/n$, "allowed to decrease" (item 12);
Narisetty and He (2014), Condition 4.5 (item 3); Meinshausen and Yu (2009), §2.2.2, "Sparse eigenvalues can even
converge slowly to zero" (item 14); Song and Liang (2015), supplement, (22)–(23), (26), with a vanishing $l_n$ in their
Cor S1 (item 2). Strength: **A5 is implied by any fixed population floor** $\rho_0>0$ on the same sets (take
$c_\psi=\rho_0$), for example the lower half of the Riesz condition (4.5) of Zhang and Huang (2008) (item 9); and its
rate $c_\psi/n$ is below $c/\log n$ of the first item and $\succ\log p/n$ of the second. It is not weaker than every
item in every respect: the second and third use the smallest *nonzero* eigenvalue of the *sample* Gram matrix, so they
allow exact duplicates, which A5 excludes, and the third's floor can be below $c_\psi/n$ for large $p$ (P17 B6). In
Theorem 2, A5 is used and is not shown necessary; [LS] says so.

**L-06 (A6). Route: Literature; also Fundamental.** Fan and Lv (2008), Condition 3, $\operatorname{var}(Y)=O(1)$, with
noise $N(0,\sigma^2)$ in their Condition 2 (item 15): with $\sigma$ fixed this is
$\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\sigma^2$, same form and strength. Song and Liang (2015), (3), p. 950,
$\lim\sum_j|\beta^*_j|<\infty$, with $|x_j|\le1$ (Theorem 1, p. 952) and fixed $\sigma^*$ (item 1): this implies A6.
Yang, Wainwright and Jordan (2016), Assumption A (7a), with their sentence that "some form of upper bound on the norm
… is required in order to prove Bayesian model selection consistency" (item 4): same type; their bound grows with the
hyperparameter $g$. Fundamental reading: A6 says that the population $R^2$ is at most $\bar\kappa/(1+\bar\kappa)<1$.
It is scale-free and puts no lower bound on any effect.

**L-07(a) (A7′(a)). Route: Literature.** A fixed floor on the smallest eigenvalue of every set of a fixed multiple of
$s_0$ predictors is the standard identifiability condition: Zhang and Huang (2008), sparse Riesz condition (2.13), with
Remark 5 ($10q+1\le q^*$) (item 9); Castillo, Schmidt-Hieber and van der Vaart (2015), Definition 2.3 and the sentence
after it, sparse singular values "for $s$ equal to (a multiple of) the dimension of the true parameter vector are
bounded away from zero" (item 5); Yang, Wainwright and Jordan (2016), Assumption B, RE($s$), used with $s=Ks^*$
(item 4); Wainwright (2009, Lasso), condition (17), $\Lambda_{\min}(\Sigma_{SS})\ge C_{\min}$, a **population** floor on
the support, which is A7′(a) at $J=\emptyset$ (item 8). Form: the same object; ours is on the population correlation
matrix, the first three are on the sample Gram matrix of a fixed design, and the proof consumes only the sample form
(F$_\lambda$) (§3.2, step 6). Strength: **ours is implied by the all-subsets form** on sets of at most $(2A+2)s+2$
predictors ([LS], "sufficient form") and is strictly weaker (anchored at $S_0$); it has no upper eigenvalue bound,
unlike Zhang–Huang. Against Song and Liang's own selection theorem (supplement, Theorem S, (22)–(23)) it is not
nested either way: theirs is a sample floor on larger sets that may vanish; ours is a fixed population floor on
bounded sets.
Where it holds (derived): for $\operatorname{Corr}(x)_{jk}=\rho^{|j-k|}$, with $\varphi^2=(1-\rho)/(1+\rho)$ (the
spectral density of the AR(1) sequence is at least this, and principal submatrices inherit the bound); for
equicorrelation $\rho\in[0,1)$, with $\varphi^2=1-\rho$; for a factor model $x=\Lambda f+u$ with $u$ uncorrelated
across predictors and with $f$, with $\varphi^2=\min_j\operatorname{Var}(u_j)/\operatorname{Var}(x_j)$, since
$\operatorname{Corr}(x)\succeq\operatorname{diag}\{\operatorname{Var}(u_j)/\operatorname{Var}(x_j)\}$. The study designs
are of the first kind: $\varphi^2=0.25$ in S1 and at $p=10^6$, at least $0.176$ in S2 (SDA E5).
Why some fixed floor is needed and A5 is not enough ([LS], after A7′; re-derived): two predictors with correlation
$1-c/n$ satisfy A5, but the Kullback–Leibler divergence over $n$ observations between "the effect $b$ is on $x_1$" and
"it is on $x_2$" is $n\cdot b^2(2-2\rho)/2=c\,b^2$ in noise units, which tends to 0 at the threshold scale.

**L-07(b) (A7′(b)). Route: Literature, for the form and the rate; details in §4.** Three points.
(i) *It follows from fixed effects.* If the nonzero standardised effects do not shrink with $n$
($b_{\min}\ge\underline b>0$), A7′(b) holds with **any** constant $C_\beta$ from an explicit index on (Cor 1). This is
the setting of Song and Liang: they state no lower bound, and the proofs of their Theorem 3 and Theorem S treat
$\min_i|\beta^*_i|$ as a constant (item 2; PN §F, "Fact for the margin discussion", supplement pp. 5–6 and 15). So
against Song and Liang, A7′(b) is weaker than what their proofs use, and Cor 1 is the one-to-one statement.
(ii) *Form and rate are those of the literature:* a lower bound of order $\sqrt{\log(p\vee\sqrt n)/n}$ on every nonzero
effect in noise units, divided by a design eigenvalue factor: Yang, Wainwright and Jordan (2016), Theorem 1, (8), "the
$\beta_{\min}$-condition" (item 4); Narisetty and He (2014), Condition 4.4 and Remark 5 (item 3); Castillo et al.
(2015), Theorem 5 and Corollary 1 (item 5); Rossell (2022), (9) (item 6). The rate is necessary for Gaussian designs
(Wainwright 2009, item 7).
(iii) *The constant is not part of the credibility claim.* It does not match the literature, it is not sharp, and the
simulated signals are below the proved threshold (§4.3–4.5).

**Empirical route.** Not used; I name no property and no threshold, and propose no experiment.

## 3. Sketch, and where each assumption is used

**Sketch.** Divide the response by $\sigma_*$ and subtract $\alpha^*$: the model marginal does not change, so take
unit noise ([PF] Step 0). Build an event $\mathcal A_n$ on the raw design alone, of probability at least
$1-5n^Ae^{-c_2n/L^4}$: sample variances within a factor 2 of the population ones, and a lower isometry on directions
with at most $q_n=\min\{p,\lceil C_q\log n\rceil\}$ nonzero entries ([FL] Step 1). On $\mathcal A_n$ the standardised
design satisfies the four hypotheses of the fixed-design theorem T03♯: bounded energy (E), a fixed floor (F$_\lambda$)
on $S_0$ plus at most $j_0$ nulls, a floor $g_0$ (F$_w$) on $S_0$ plus $O(\log n)$ nulls, and, for (b), the sample
beta-min BM($c$) with $c=C_\beta^2/16>c_0$ ([FL] Steps 2–5). The noise is independent of the design, so conditionally
on the design the posterior is a fixed-design posterior with exact Gaussian noise ([PF] Step 2). T03♯ gives the two
bounds for every such design; a diagonal argument makes them uniform over the class (`L-RAND.md` (U)), and integrating
over the design adds $P(\mathcal A_n^c)$ ([PF] Steps 3–4). The PIP, HPM and MPM claims are deterministic
(`L-POST.md`). For Δ2, the fixed-design bound in expectation (Prop. ER, `Wave3/W3-POST2/lemmas/C_expectation.md`
case (i)) is integrated the same way ([PF] Step 6).

### 3.1 By assumption

| Assumption | Where it is used (file, step, lines) | For what |
|---|---|---|
| **A1** | [PF] Step 0, l.85–94; [FL] Step 1, l.96–99 (through B1(a), B2-core); [PF] Step 2, l.124–131, and Step 3, l.141–143; inside the core: [T03R] Lemma B, l.138–143, and (C2), l.174; [T03R] T02(i♯), l.93 | $\alpha^*,\sigma_*$ deterministic, so the reduction to unit noise is exact; i.i.d. rows, for the probability of $\mathcal A_n$; noise independent of the design, for conditioning and Fubini; **exact normality**: $\chi^2$ laws of projected noise, and the identity $E[m_b/f_0]=1$ behind the bound on the posterior model size |
| **A2** ($1\le s_0\le s$) | [PF] Step 0, l.97; [FL] Step 2, l.102 and l.108; [FL] Step 3, l.115–117, and Step 4, l.131–135; [PF] Step 3, l.134–138 | $S_0\ne\emptyset$; $s_0\le K$ once $n\ge2s$; the energy bound sums at most $s$ terms; both windows fit inside $q_n$; constants are maxima over the finitely many $s_0\le s$ |
| **A3** | [FL] Step 1, l.98–99; Step 2, l.101; Step 4, l.131; Step 5, l.143; [PF] Step 5, l.181; inside the core: [T03R] (C8), l.197 | $P(\mathcal A_n^c)\le5n^Ae^{-c_2n/L^4}$; $p_{\rm ret}=p\ge2$; $\log\binom p{s_0}\le s_0A\log n$, so the weak window is $O(\log n)$; $\log(p\sqrt n)\ge\tfrac12\log n$; $\log(p\sqrt n)\le(A+\tfrac12)\log n$ (Cor 1); the count $n^{As_0}$ of deletion patterns, which fixes $j_0$ and $C_*$ |
| **A4** | [FL] Step 0, l.88–94, and Step 1, l.96–99, **only** | the probability of $\mathcal A_n$ (constant $L$, window $c=C_q+1$). On $\mathcal A_n$ the argument is deterministic in the design ([FL], "Deterministic interface", l.55–58) |
| **A5** | [FL] Step 0, l.92–93; Step 4, l.129–139; inside the core: [T03R] (B1), l.139, (C4)–(C5), l.178–185, (C8), l.194–197 | (F$_w$) with $g_0=c_\psi/8$ on $S_0\cup J$, $\lvert J\rvert\le m^\sharp_n$: full rank, exact $\chi^2_{\lvert J\rvert}$ laws and the Occam factor $(n+1)^{-\lvert J\rvert/2}(1+1/g_0)^{\lvert J\rvert/2}$ for supersets; rivals with more than $j_0$ nulls are absorbed by the superset tail |
| **A6** | [FL] Step 2 (ii), l.103–109, with `Dept/a6_snr/BRIDGE.md` Lemma BS, l.140–150; inside the core: [T03R] l.76–97 | $b_j\le\sqrt{\bar\kappa}/\varphi$, then (E): $\|\mu\|^2\le nM_E$, $M_E=2s^2\bar\kappa/\varphi^2$; the response scale stays in a fixed range ($P(\mathcal B_n^c)\le(8+24M)/(n-1)$) and the true model's marginal likelihood is bounded below (Lemma den′) |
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
| 10 | Fixed-design core T03♯ (cited; `claims.tsv:344`, `:477-481`) | `L-T03sharp.md`; [T03R] §2, §5, §6 | through (E), (F$_\lambda$), (F$_w$), BM($c$), G |
| 11 | Uniform transfer and integration | `L-RAND.md` (U); [PF] Step 3 | A1, A2 |
| 12 | Assembly of (a), (b); PIP, HPM, MPM | [PF] Step 4; `L-POST.md` 1, 2, 4 | none new |
| 13 | Cor 1 | [PF] Step 5 | A3 |
| 14 | Δ2 | [PF] Step 6; `C_expectation.md` case (i) (`claims.tsv:362`) | as (b) |

## 4. Beta-min, A7′(b)

### 4.1 Form
$\varphi\,b_{\min}\ge C_\beta\sqrt{\log(p\sqrt n)/n}$; in raw units
$$\min_{j\in S_0}|\beta^*_j|\operatorname{sd}(x_j)\ \ge\ \frac{C_\beta}{\varphi}\ \sigma_*\sqrt{\frac{\log p+\tfrac12\log n}{n}} .$$
A lower bound on each nonzero coefficient, in units of the noise standard deviation, divided by the eigenvalue factor
of A7′(a).

### 4.2 Rate: standard (items for the verifier in §6)
- **Sufficient conditions of the same form.** Yang, Wainwright and Jordan (2016), Theorem 1, (8):
  $C_\beta^2\ge c_0(L+\tilde L+\alpha+\kappa)\sigma_0^2\log p/n$, named there "the $\beta_{\min}$-condition". Narisetty and
  He (2014), Condition 4.4: $\Delta_n(K)>5\sigma^2|t|(1+\delta)\log(\sqrt n\vee p_n)$, and Remark 5: it holds if
  $\|\beta_t\|_2^2/\sigma^2\ge c'\log(n\vee p_n)/n$ under an eigenvalue floor. Castillo, Schmidt-Hieber and van der Vaart
  (2015), Theorem 5 and Corollary 1: threshold $M\sqrt{\log p}/\|X\|$ under compatibility conditions. Rossell (2022), (9):
  $\min_j|\theta^*_j|^2/\phi^*\gtrsim[\log(\tau n)+(1+c)\log p]/n$. Meinshausen and Yu (2009), Corollary 2:
  $\min|\beta_k|\gg\sigma t_n\sqrt{\log p_n/n}$. Ours: $\varphi^2b_{\min}^2\ge C_\beta^2[\log p+\tfrac12\log n]/n$.
- **The $\log p$ part is necessary** for exact support recovery by any method, for standard Gaussian designs and a
  uniformly random support: Wainwright (2009, information-theoretic limits), Theorem 2: recovery is impossible when
  $nM^2(\beta^*)<C'\log(p/s)$. Caveats to keep when citing: i.i.d. Gaussian design, average over the support,
  unspecified constant. A second source with an explicit constant, to be cited for the order only: Fletcher, Rangan and
  Goyal (2009), Theorem 1 (item 18; the reading "$\min_j|x_j|^2<(2-\delta)\log(n-k)$" is a derivation recorded in PN B6,
  errata E5, not a statement of the paper).
- **The $\tfrac12\log n$ part is the price of the unit-information prior**, and some multiple of it is necessary for
  this posterior (§1.4 note 4). The same term is $\log(\sqrt n\vee p_n)$ in Narisetty and He and $\log(\tau n)$ in
  Rossell. Under A3, $\tfrac12\log n\le\log(p\sqrt n)\le(A+\tfrac12)\log n$, so the threshold is always of order
  $\sqrt{\log n/n}$, and of order $\sqrt{\log p/n}$ when $p\ge n^a$ for a fixed $a>0$.

### 4.3 The constant
$C_\beta>C_{\rm sel}(s,A)=4\sqrt{c_0(s,A)}$. The maximum in $c_0$ is attained at $k=s$ (checked numerically for
$s\le14$ and five values of $A$). Values, computed from the formula of §1.1:

| $C_{\rm sel}(s,A)$ | $A=1$ | $A=1.5$ | $A=2$ | $A=3$ |
|---|---|---|---|---|
| $s=1$ | 45.3 | 48.0 | 56.5 | 74.4 |
| $s=2$ | 55.4 | 62.2 | 74.4 | 100.0 |
| $s=5$ | 78.4 | 91.8 | 111.4 | 152.4 |
| $s=10$ | 106.1 | 126.2 | 154.1 | 212.4 |

The brief's "$C_{\rm sel}\ge106$" is the row $s=10$ ($C_{\rm sel}(10,1)=4\sqrt{704}\approx106.13$; $s_0=10$ is the S1
suite). Over the whole range of the theorem the smallest value is $C_{\rm sel}(1,1)=4\sqrt{128}\approx45.25$.

### 4.4 What the proof consumes
The only use of A7′(b) is [FL] Step 5: on $\mathcal A_n$, $\theta^{*2}_j\ge b_j^2/2$ and $\varphi_0^2=\varphi^2/4$, and
the core needs $\theta^{*2}_{\min}\ge c\log n/(n\varphi_0^2)$ with $c>c_0$. So the proof consumes exactly
$$\varphi\,b_{\min}\ \ge\ C'\sqrt{\log n/n}\quad\text{for a fixed }C'>\sqrt{8c_0(s,A)}=C_{\rm sel}/\sqrt2 ,$$
and A7′(b) implies it because $\log(p\sqrt n)\ge\tfrac12\log n$. The factor $4=\sqrt{16}$ in $C_{\rm sel}$ is the
product of three losses: 2 (sample against population standard deviation), 4 ($\varphi_0=\varphi/2$) and 2 (the last
inequality). The third is a real loss only when $p$ is small: if $p\ge n^a$, then $\log(p\sqrt n)\ge(a+\tfrac12)\log n$
and A7′(b) with any $C_\beta>C_{\rm sel}/\sqrt{2a+1}$ is enough. This is [LS] note (1) in general form ($49.8$ at
$s=5$, $a=A=2$). The statement keeps the single constant $C_{\rm sel}(s,A)$, valid for all $2\le p\le n^A$ (O-4).

### 4.5 Scope, recorded plainly
- **Not sharp.** Failure is proved only below $\sqrt2$ (§1.4 note 4). The proved sufficient constant is at least
  $45.25$, that is $32$ times $\sqrt2$, and $75$ times at $s=10$. Each step that produces it is conservative
  ([LS] note (1)).
- **What the constant changes.** In Corollary 1 the hypothesis is "$b_{\min}\ge\underline b$, fixed"; the constant only
  sets the index $n^*$. For $\underline b=1$, $\varphi=1$: $n^*\approx3.3\times10^4$ at $(s,A)=(1,1)$,
  $1.1\times10^5$ at $(5,1)$, $2.1\times10^5$ at $(10,1)$, $4.1\times10^5$ at $(5,2)$.
- **Every simulated signal is below the proved threshold.** In the table, "required" is the right side of A7′(b) with
  $C_\beta=C_{\rm sel}(s_0,A)$, $A=\max\{1,\log p/\log n\}$; "proof" is the weaker requirement of §4.4,
  $\sqrt{8c_0}\sqrt{\log n/n}$; "actual" is $\varphi\,b_{\min}$ of the design at its strongest signal.

  | Design (strongest signal) | $(n,p,s_0)$ | $b_{\min}$ | $\varphi$ | actual $\varphi\,b_{\min}$ | required | proof | required / actual |
  |---|---|---|---|---|---|---|---|
  | S1, SNR 3 | (500, 500, 10) | 0.669 | 0.5 | 0.334 | 14.5 | 8.4 | 43 |
  | S1, SNR 3 | (500, 5000, 10) | 0.783 | 0.5 | 0.392 | 18.3 | 9.5 | 47 |
  | S1, SNR 3 | (1000, 500, 10) | 0.473 | 0.5 | 0.236 | 10.4 | 6.2 | 44 |
  | S1, SNR 3 | (1000, 5000, 10) | 0.554 | 0.5 | 0.277 | 12.3 | 6.6 | 44 |
  | 1M, strong | (200, $10^6$, 5) | 0.6 | 0.5 | 0.30 | 39.5 | 15.9 | 132 |
  | 1M, weak | (200, $10^6$, 5) | 0.36 | 0.5 | 0.18 | 39.5 | 15.9 | 220 |

  Sources. S1: $b_{\min}=2\,\mathrm{SNR}\sqrt{\log p/n}$, unit variances, $\operatorname{Corr}=0.6^{|j-k|}$ (SDA E0, E4, E5);
  $\varphi^2=(1-0.6)/(1+0.6)=0.25$. 1M: $\beta^*=a\,(1,-0.8,0.9,-0.7,0.6)$, $a=1$ (strong) or $0.6$ (weak), $\sigma_*=1$,
  unit variances, $\operatorname{Corr}=0.6^{|j-k|}$, $n=200$ (`Docs/Experiments/P1M/DECISIONS.md` D-10;
  `Docs/Experiments/P1M/EXPERIMENT_PLAN.md` §2.1–2.2); here $A=\log p/\log n=2.61$ and $C_{\rm sel}(5,2.61)=137.8$.
  Even with $\varphi=1$ the ratios are halved, not removed: at least 22 for S1 and 66 for 1M. At SNR 2 the S1 ratios
  are 65 to 70. In S2 ($n\in\{50,100\}$, $p=1000$, $s_0\in\{5,10\}$) the largest $b_{\min}$ is
  $2.95\sqrt{\log p/n}\le1.10$ (SDA E4) against a requirement of 27.9 to 59.7, a ratio of at least 35 before $\varphi$.
- **Reading.** In S1 exact recovery is 92–98 out of 100 at SNR 2 and 3 (SDA E0), at signals 40 to 70 times below the
  proved threshold and about 1.6 to 2.6 in the units of $C_\beta$ (the necessary side is $\sqrt2$). The simulations
  are evidence about the method at signals the theorem's hypothesis (b) does not reach; they are not instances of
  Theorem 2(b), and the paper must not present them as such. Corollary 1 applies to a sequence with fixed effects, from
  $n^*$ on; S1's effects shrink like $\sqrt{\log p/n}$ by construction, so S1 is not such a sequence either.
- **Wording for the paper** ([LS] §5 item 3, kept): "for every fixed $C_\beta$ larger than a constant
  $C_{\rm sel}(s,A)$, given explicitly in the supplement and not sharp". Add one sentence: the signals of the
  simulation study are below this threshold.
- **Out of scope here:** sharpening the constant (a route to about $5.16(1+\eta)$ is an optional item,
  `FOLLOW_UPS.md` §4, l.104).

## 5. Open points

- **O-1 (decision).** Adopt Δ2 or not. I recommend adopting it: it is proved, it costs no assumption, and it turns
  "$\to1$" into a rate. Cost: the statement changes, so phase 2 checks [PF] Step 6 against the new sentence.
- **O-2 (possible strengthening, not adopted).** The rate in (a) is not sharp. The checked fixed-design argument
  already gives $O_P(n^{-1/2})$ there: in [P3] (iv), l.374–378, the two terms are $O_P(n^{-1/2})$ and
  $O_P(n^{-2}+(\log n)^{(j_0+1)/2}/n)$; the superset term, the only source of $\sqrt{\log n}$, does not enter. The
  registered statement (`L-T03sharp.md` (iv)) and `L-RAND.md` (U) are written with $r_n$. The gain is $\sqrt{\log n}$
  in a bound that is not sharp in either form, and (a) and (b) now share one rate; I leave it.
- **O-3 (possible strengthening, not adopted).** An expectation bound for (a),
  $E^*\{1-\Pi(S\supseteq J_n\mid D_n)\}=O(r_n)$, is within reach: Lemma C2 of `C_expectation.md` needs no beta-min, and
  the underfitting term is bounded on the good event by [T03R] (C8) with the constant of (C10) applied to
  $\{S:j\notin S\}$, $j\in J_n$. It is not in any checked file, so it would be new work for phase 2 (about one page).
  I do not propose it in this cycle; [LS] note (7) also leaves it out.
- **O-4 (form of A7′(b), not proposed).** The proof consumes $\varphi\,b_{\min}>\sqrt{8c_0(s,A)}\sqrt{\log n/n}$
  (§4.4), which A7′(b) implies. Writing the row in that form would be weaker and simpler, but it would be a CHANGES
  on L-07 (Theorem 3 REVISIT), it hides $\log p$ inside the constant, and it departs from the form
  $\log p+\tfrac12\log n$ in which the necessary side $\sqrt2$ is stated. I keep the locked form.
- **O-5 (ledger).** The posterior of §1.1 is a definition, and I give it no row. If the judge wants one, as Theorem 4
  has for its design choices, the text is the "Posterior" bullet of §1.1, route Fundamental (the object the theorem is
  about, by construction).
- **O-6 (scope).** $s_0=0$ is not claimed, so "consistency around the true model" excludes the null model. The
  fixed-design core assumes $s_0\ge1$. An HQ adviser lists the null model as the first thing a referee may ask
  (`Docs/HQ/advisers/MILD_POINTS_FABLE_2026-12-01.md`, last section, item 1). Not proposed in this cycle.
- **O-7 (for the council's credibility ruling).** Two matches are "same type, not same strength": A5 (no blanket
  ordering against Narisetty–He and Shin et al., §2.3) and the constant of A7′(b) (§4.3–4.5). I claim the match only
  for the form and the rate.
- **O-8 (wording, for Writing; no ledger text involved).** The plain-English text under A7′ in [LS] says that below
  $\sqrt{\log p/n}$ "no method can recover the support uniformly over the unknown support locations". The cited result
  is for i.i.d. Gaussian designs and a random support; the sentence should say so. In [LS] note (6), "for every data
  set in the proof domain" should add "with no predictor dropped" (if $S_0$ is all that is retained, $S_0$ has no
  superset).
- **O-9 (available, not adopted).** With no beta-min at all, the fixed-design core also gives
  $\Pi(S\supsetneq S_0\mid D_n)=O_P(r_n)$ (`L-T03sharp.md`, l.29; random design by `L-RAND.md` (T)). It is not in
  Thm S and I do not add it: it does not control swaps, so it is not a statement about false positives.
- **O-10 (consumers).** No ledger row changes, so Theorem 3 (Cor M1(ii)) and Theorem 5 need no REVISIT. Δ2 only adds a
  conclusion they may use.

## 6. Literature items for the verifier, and unreachable sources

For each item the verifier records the quote, the page, the number, and whether it matches ours in form and strength.
Pages are those of the version named. DOIs are from memory and must be confirmed. "Earlier check" = P17 or PN, not the
protocol's verification. I opened no PDF: every location below is taken from P17 or PN, except where marked.

| # | Supports | Reference and DOI | Place (version) | What to confirm | Earlier check |
|---|---|---|---|---|---|
| 1 | L-01, L-02, L-04, L-06 | Song, Q. and Liang, F. (2015). A split-and-merge Bayesian variable selection approach for ultrahigh dimensional regression. *JRSS-B* 77(5), 947–972. doi:10.1111/rssb.12095 | model (1), p. 947 (not in the earlier notes); (3), (4), p. 950; Theorem 1 ($\lvert x_j\rvert\le1$), p. 952; Condition 1, p. 953 | the four texts; the exact form of Condition 1 | PN §F |
| 2 | L-05, L-07(a) type; L-03; L-07(b) point (i) | same, online supplement | proof of Theorem 2.3, pp. 5–6; Theorem S with (22)–(23), p. 13; its proof, p. 15; (26), p. 15; Cor S1, p. 16 | eigenvalue conditions; vanishing $l_n$; $P_n<n^{\kappa\log n}$; **no lower bound on the effects is stated, and $c=\min_i\lvert\beta^*_i\rvert$ is treated as a constant** | PN §F, errata E2–E3 |
| 3 | L-02, L-04, L-05, L-07(b) | Narisetty, N. N. and He, X. (2014). Bayesian variable selection with shrinking and diffusing priors. *Ann. Statist.* 42(2), 789–817. doi:10.1214/14-AOS1207 | Conditions 4.3, 4.4, 4.5, p. 11; Remark 5 and Lemma 6.1, p. 16; p. 17 (arXiv:1405.6545v1, article pages) | "$\lvert t\rvert$ is fixed"; $\log(\sqrt n\vee p_n)$ in 4.4 (page image); 4.5 prints $\succeq$ and also bounds the largest eigenvalue | PN A2; P17 B6, B7b |
| 4 | L-06, L-07(a), L-07(b) | Yang, Y., Wainwright, M. J. and Jordan, M. I. (2016). On the computational complexity of high-dimensional Bayesian variable selection. *Ann. Statist.* 44(6), 2497–2532. doi:10.1214/15-AOS1417 | Assumption A (7a), p. 7; Assumption B, RE($s$), p. 8; Theorem 1 with (8), p. 9 (arXiv:1505.07925v1) | the three texts; "$s=Ks^*$"; the name "$\beta_{\min}$-condition"; journal numbering may differ | PN E17; P17 B4a, B4b, B5 |
| 5 | L-07(a), L-07(b) | Castillo, I., Schmidt-Hieber, J. and van der Vaart, A. (2015). Bayesian linear regression with sparse priors. *Ann. Statist.* 43(5), 1986–2018. doi:10.1214/15-AOS1334 | Definition 2.3 and next sentence, p. 7; Theorem 5 and Corollary 1, pp. 13–14 (arXiv:1403.0735v3) | the sentence on multiples of the true dimension; the thresholds of Theorem 5 and their extra conditions | PN C9; P17 B4a, B5 |
| 6 | L-07(b) | Rossell, D. (2022). Concentration of posterior model probabilities and normalized $L_0$ criteria. *Bayesian Anal.* 17(2), 565–591. doi:10.1214/21-BA1262 | condition (9) and the comparison paragraph, pp. 11–12 (arXiv:1806.04071v7) | $[\log(\tau n)+(1+c)\log p]/n$; the sentence citing Wainwright for necessity | PN A-extra, D13 |
| 7 | L-07(b), necessity of the rate | Wainwright, M. J. (2009). Information-theoretic limits on sparsity recovery in the high-dimensional and noisy setting. *IEEE Trans. Inf. Theory* 55(12), 5728–5741. doi:10.1109/TIT.2009.2032816 | Theorem 2, p. 4 (arXiv:math/0702301v2) | $n<[C'/(sM^2)]\,s\log(p/s)$; Gaussian ensemble; random support | PN B5 |
| 8 | L-07(a), population form | Wainwright, M. J. (2009). Sharp thresholds for high-dimensional and noisy sparsity recovery using $\ell_1$-constrained quadratic programming (Lasso). *IEEE Trans. Inf. Theory* 55(5), 2183–2202. doi:10.1109/TIT.2009.2016018 | condition (17), p. 8 (arXiv:math/0605740v1) | $\Lambda_{\min}(\Sigma_{SS})\ge C_{\min}$ | P17 B7a |
| 9 | L-07(a); L-05 (a fortiori) | Zhang, C.-H. and Huang, J. (2008). The sparsity and bias of the Lasso selection in high-dimensional linear regression. *Ann. Statist.* 36(4), 1567–1594. doi:10.1214/07-AOS520 | SRC (2.13), p. 6; Remark 5, p. 13; Proposition 2(i) with (4.5), p. 14 (arXiv:0808.0967v1) | the SRC; $10q+1\le q^*$; (4.5) is a two-sided population eigenvalue condition | P17 B5, B7a |
| 10 | L-04 | Rudelson, M. and Zhou, S. (2013). Reconstruction from anisotropic random measurements. *IEEE Trans. Inf. Theory* 59(6), 3434–3447. doi:10.1109/TIT.2013.2243201 | Definition 1.5, Theorem 1.6, pp. 5–6 (arXiv:1106.1151v1) | $\psi_2$ with constant $\alpha$ in every direction, isotropy; rows $\Psi A$ | P17 B7b |
| 11 | L-04 (the implication to the moment-generating form) | Vershynin, R. (2018). *High-Dimensional Probability*. Cambridge Univ. Press. doi:10.1017/9781108231596 | Proposition 2.5.2 (number from memory) | for centred variables, a $\psi_2$-norm bound is equivalent to $Ee^{\lambda X}\le e^{K^2\lambda^2}$ up to an absolute constant | none |
| 12 | L-05, L-03 | Shin, M., Bhattacharya, A. and Johnson, V. E. (2018). Scalable Bayesian variable selection using nonlocal prior densities in ultrahigh-dimensional settings. *Statist. Sinica* 28(2), 1053–1078. doi:10.5705/ss.202016.0167 (PN A3 says "JASA"; I believe *Statistica Sinica* is right; to confirm) | Assumption 4 and the text after it, and the comment after Assumption 5, p. 14 (arXiv:1507.07106v4) | $\nu_{k*}\succ\tau_{n,p}/n$; "allowed to decrease"; the remark on polynomial $p$; no beta-min is assumed | P17 B2, B6; PN A3 |
| 13 | L-05 | Bickel, P. J., Ritov, Y. and Tsybakov, A. B. (2009). Simultaneous analysis of Lasso and Dantzig selector. *Ann. Statist.* 37(4), 1705–1732. doi:10.1214/08-AOS620 | Assumption 2 and next paragraph, pp. 8–9 (arXiv:0801.1095v3) | $\phi_{\min}(s\log n)>c/\log n$ | P17 B6 |
| 14 | L-05; L-07(b) | Meinshausen, N. and Yu, B. (2009). Lasso-type recovery of sparse representations for high-dimensional data. *Ann. Statist.* 37(1), 246–270. doi:10.1214/07-AOS582 | §2.2.2, p. 9; Corollary 2, p. 12 (arXiv:0806.0145v2) | "converge slowly to zero"; $\min\lvert\beta_k\rvert\gg\sigma t_n\sqrt{\log p_n/n}$ | P17 B4a, B6 |
| 15 | L-06 | Fan, J. and Lv, J. (2008). Sure independence screening for ultrahigh dimensional feature space. *JRSS-B* 70(5), 849–911. doi:10.1111/j.1467-9868.2008.00674.x | Conditions 2 and 3, p. 25 (arXiv:math/0612857v2) | $\operatorname{var}(Y)=O(1)$; $\varepsilon\sim N(0,\sigma^2)$ and whether $\sigma$ is fixed | PN E15 |
| 16 | L-02 | Johnson, V. E. and Rossell, D. (2012). Bayesian model selection in high-dimensional settings. *JASA* 107(498), 649–660. doi:10.1080/01621459.2012.682536 | §2 and Theorem 1, p. 651 | "The dimension of the true model is regarded as fixed" | PN E16 |
| 17 | L-01 (optional) | Jiang, W. (2007). Bayesian variable selection for high dimensional generalized linear models: convergence rates of the fitted densities. *Ann. Statist.* 35(4), 1487–1511. doi:10.1214/009053607000000019 | set-up, pp. 6–8 (arXiv:0710.3458v1) | i.i.d. pairs, random design, Hellinger distance on joint densities | PN C7 |
| 18 | L-07(b), necessity (optional, order only) | Fletcher, A. K., Rangan, S. and Goyal, V. K. (2009). Necessary and sufficient conditions for sparsity pattern recovery. *IEEE Trans. Inf. Theory* 55(12), 5758–5772. doi:10.1109/TIT.2009.2032726 | Theorem 1, p. 4 (arXiv:0804.1839v1) | condition (6); Gaussian ensemble, maximum-likelihood decoder, $k\to\infty$ | PN B6, errata E5 |

**Unreachable sources.** None of these items is known to be unreachable: each has an open arXiv version, or a copy
listed in `Dept/cite_audit/PAPERS_MANIFEST.tsv` (the PDFs are outside the repo). Journal versions that the department
has not read, whose numbering may differ from the arXiv versions cited: item 4 (Yang, Wainwright and Jordan,
*Ann. Statist.* 44(6), doi:10.1214/15-AOS1417), item 6 (Rossell, *Bayesian Anal.* 17(2), doi:10.1214/21-BA1262),
item 8 (Wainwright, *IEEE Trans. Inf. Theory* 55(5), doi:10.1109/TIT.2009.2016018), item 10 (Rudelson and Zhou,
*IEEE Trans. Inf. Theory* 59(6), doi:10.1109/TIT.2013.2243201) and item 12 (Shin, Bhattacharya and Johnson,
*Statist. Sinica* 28(2), doi:10.5705/ss.202016.0167). If the verifier cannot reach them, the owner may fetch them with
these references; no route depends on a journal-only text. Item 11 is a book; if it is not at hand, the implication it
supports is a standard two-line fact and can be proved in the supplement instead of cited.
