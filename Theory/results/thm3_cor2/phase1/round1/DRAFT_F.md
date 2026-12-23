# Theorem 3 (misspecification, Thm M) and Corollary 2 (many candidates, Cor M1), phase 1, round 1: DRAFT_F

Prover-F, 2026-12-06. Written independently; `DRAFT_A.md` was not read. Protocol: `Docs/HQ/THEORY_PROTOCOL.md`. Brief:
`round1/BRIEF_PROVERS.md`. Paths are relative to `Theory_work/` unless they start with `Docs/`.
[LS] = `Dept/wave1_plan/LOCKED_STATEMENTS.md` (v1.1; LF-normalised sha256, first 16 hex digits, `750278434503e4d0`).
[PM] = `Dept/wave2/M/PROOF.md` (`92a063a7dd52b1b4`; the proof of record of Thm M and Cor M1; line numbers below are of
this pin). [PD] = `Dept/wave2/D/PROOF.md` (`917441014785cc60`). [D12] = `Wave3/W3-DIST/lemmas/DIST12.md`
(`111c31af7990b881`). The three hashes were recomputed here and equal the pins of Corollary 3.
[T1] = `Dept/t1/phase1/PROPOSAL_FINAL.md` (branch `dept/theory-t1`, `a7782099`; phase-1 final of Theorem 1).
[T2] = `Dept/t2/THM2.md` (signed Theorem 2 + Corollary 1). [C3] = `Dept/cor3/COR3.md` (signed Corollary 3).
[2G] = `Dept/b1/COR2G.md` (signed Corollary 2G). Ledger = `LEDGER.md` as on main `fb594821` (its last change; the
copy in this worktree).
**Theorem 1** = Thm D, **Theorem 2** = Thm S, **Theorem 3** = Thm M, **Corollary 2** = Cor M1 of [LS].

## 0. Summary

- **Theorem 3: no mathematical change.** The three conclusions (i)–(iii) and the paragraph that defines $f_0$ are kept
  character for character. What changes is wording: A8 is quoted in its current ledger text (L-08; the usage
  parenthesis in (b) is gone), the note on the role of (b) is scoped to this theorem, the plain-English text says what
  the Test of L-08(a) says ("any response law" means any law with a finite second moment that is not exactly linear
  in the candidates), and the setting is written out so that the statement can be read on its own.
- **Corollary 2(i): the model-size clause of Theorem 1**, copied verbatim from [T1] §1.3 (required by the brief).
- **Corollary 2(ii): re-anchored to the signed Theorem 2.** [LS] says "the conclusion of Thm S(a)/(b) holds". Thm S
  has since been signed as Theorem 2, with a stronger part (b) (an expectation bound and a rate for
  $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)$). The Theorem 2 judge left the question to this run ([T2] phase 1, O-11). Proposal:
  Corollary 2(ii) takes **all** conclusions of the signed Theorem 2, written out in full. The [LS] v1.1 conclusions
  follow from them, so nothing that cites Corollary 2(ii) breaks.
- **No assumption is added or changed.** Theorem 3 uses L-08. Corollary 2 uses L-09, L-10 and the candidate forms of
  L-03 … L-07 (L-01 and L-02 enter through L-09 and L-10). Every row is "passed". No empirical test is proposed.
- **The existing proofs prove the proposed statements.** [PM] §2–§7 for Theorem 3, unchanged. For Corollary 2, the
  reduction lemma [PM] Lemma R-M1 with Theorem 1 and Theorem 2 as inputs; one line is added for the expectation form.
- **Commentary outside the statement (§3.5), for phase 2:** the moment condition (b) cannot be dropped from (iii).
  There is a law with A8(a), with scores that have every moment of order below $\gamma/2$ for a chosen
  $\gamma/2\in(1,2)$ but no variance, on which the posterior probability of the target support tends to 0 in
  probability. A sketch is given; phase 2 line-checks it or deletes it.

## 1. Statement

### 1.1 Setting

- **Candidates and data.** $\mathcal C$ is a set of predictors, the candidates; $x_{\mathcal C}$ is the vector of
  candidates, in original units. The candidate data are $D_n^{\mathcal C}=((x_{\mathcal C,i},y_i))_{i\le n}$. $P^*$, $E^*$:
  probability and expectation under the law of the data. A constant is **fixed** if it does not depend on $n$.
- **Target (pseudo-true objects; [LS] §1).** $(\alpha_{\mathcal C},\beta^{\mathcal C})$ minimises
  $E(y-\alpha-x_{\mathcal C}^\top\beta)^2$ over $(\alpha,\beta)$; it is unique when $\operatorname{Var}(x_{\mathcal C})$ is
  nonsingular. $\sigma^2_{\mathcal C}$ is the minimum,
  $\varepsilon_{\mathcal C}=y-\alpha_{\mathcal C}-x_{\mathcal C}^\top\beta^{\mathcal C}$ the residual,
  $S_0^{\mathcal C}=\operatorname{supp}\beta^{\mathcal C}$ the target support. $f_0$ is the joint law with marginal
  $P_{x_{\mathcal C}}$ and conditional density
  $\phi(y;\alpha_{\mathcal C}+x_{\mathcal C}^\top\beta^{\mathcal C},\sigma^2_{\mathcal C})$, $\phi$ the normal density.
  The **scores** are the products $x_j\varepsilon_{\mathcal C}$, $j\in\mathcal C$; each has mean zero (normal equations).
- **Posterior** (the working model of Theorems 1 and 2, run on the candidate data alone, with $|\mathcal C|$ in place
  of $p$; [T1] §1.1, [T2] §1.1). Take a data set ($n\ge3$) with a non-constant response and at least two candidates
  that are not constant in the sample. Drop the constant candidates; $p_{\rm ret}$ is the number kept. Let $X$ be the
  centred design with every column scaled to squared norm $n-1$, and $\tilde y$ the centred response scaled the same
  way; $\hat s_j$ and $s_y$ are the sample standard deviations removed by the scaling. Models are the sets $S$ of
  retained candidates with $|S|\le K:=\min(p_{\rm ret},\lfloor n/2\rfloor)$. The working model is
  $$\tilde y\mid S,\vartheta_S,\tau^2\sim N_n(X_S\vartheta_S,\tau^2I_n),\qquad\vartheta_S\mid S,\tau^2\sim N\big(0,\ n\tau^2(X_S^\top X_S+I)^{-1}\big),\qquad\tau^2\sim\mathrm{IG}(0.01,0.01),$$
  with prior probability of $S$ proportional to $1\big/\binom{2p_{\rm ret}-1}{|S|}$ on $|S|\le K$. A draw
  $(S,\vartheta_S,\tau^2)$ is reported in original units as $(S,\beta,\sigma^2)$: $\beta_j=s_y\vartheta_j/\hat s_j$ for
  $j\in S$, $\beta_j=0$ otherwise, and $\sigma^2=s_y^2\tau^2$. $\Pi(\cdot\mid D_n^{\mathcal C})$ is the exact posterior of
  $(S,\beta,\sigma^2)$. It is the target of engine v3.1.1; the statements are about this posterior, not about any
  sampler or any code. $\mathrm{PIP}_j=\Pi(j\in S\mid D_n^{\mathcal C})$;
  $\mathrm{HPM}=\arg\max_S\Pi(S\mid D_n^{\mathcal C})$ (any tie rule); $\mathrm{MPM}=\{j:\mathrm{PIP}_j>1/2\}$.
- **The law attached to a draw.** $f$ has marginal $P_{x_{\mathcal C}}$ and conditional density
  $\phi\big(y;\ \bar y+(x_{\mathcal C}-\bar x_{\mathcal C})^\top\beta,\ \sigma^2\big)$, with $\bar y$, $\bar x_{\mathcal C}$
  the sample means.
- **Distance.** $d_H^2(f,g)=1-\int\sqrt{(df/d\nu)(dg/d\nu)}\,d\nu$ for any common dominating measure $\nu$ (the
  distance of [LS] §0; Song and Liang's squared distance divided by 2). $f$ and $f_0$ share the marginal
  $P_{x_{\mathcal C}}$, so $d_H(f,f_0)$ compares two Gaussian conditional laws of $y$ averaged over $P_{x_{\mathcal C}}$.
- **Rates.** $r_n:=\sqrt{\log n/n}$; $\epsilon_n:=\sqrt{M\log n/n}$ for a level $M\ge1$;
  $t_{n,\mathcal C}:=\sqrt{\log(|\mathcal C|\sqrt n)/n}$.
- **Other data sets.** A data set **has a defined posterior** if its response is non-constant and at least two
  candidates are non-constant in the sample. The others count as failures in every probability, and the loss
  $1-\Pi(\cdot\mid D_n^{\mathcal C})$ is set to 1 on them in every expectation ([T1] §1.1, [T2] §1.1). In Theorem 3
  this convention plays no part in the limits: under A8(a), almost surely, for all large $n$ the data set has a defined
  posterior, no candidate is dropped and every subset of $\mathcal C$ is a model ([PM] Lemma F2(a)).
- **Constants of Theorem 2** ([T2] §1.1), used in Corollary 2(ii). $j_0(k):=\lceil(2A+1)k\rceil+1$,
  $C_*(k,A):=2k+3[A\,j_0(k)+k+\log(j_0(k)+1)+1]$, $c_0(s,A):=\max_{1\le k\le s}\max\{4C_*(k,A),32[k(A+1)+2]\}$,
  $C_{\rm sel}(s,A):=4\sqrt{c_0(s,A)}$, $C_q:=2(s(A+2)+4)/\log2$.
- **Candidate form of an assumption.** "A4–A7′ for the candidate problem" means the assumption with
  $(x_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C},|\mathcal C|,S_0^{\mathcal C})$ in place of
  $(x,\beta^*,\sigma_*^2,p,S_0)$. Projected effect: $b^{\mathcal C}_j:=|\beta^{\mathcal C}_j|\operatorname{sd}(x_j)/\sigma_{\mathcal C}$
  (units of $\sigma_{\mathcal C}$, not $\sigma_*$).

### 1.2 Theorem 3 (misspecification: fixed candidates, any response law with a finite second moment)

Assume A8(a). Then, $P^*$-almost surely (one null set for all $\epsilon$):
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
candidate set with $2\le|\mathcal C|$, together with its clause (a). The text of A8 is that of ledger row L-08, §2.2.)

### 1.3 Corollary 2 (many candidates: omitted predictors, high dimension)

Let $\mathcal C=\mathcal C_n$ be fixed before the data are seen, with $2\le|\mathcal C|\le n^A$ for a fixed $A\ge1$.
Assume A9′ and A10, and A4–A6 for the candidate problem, i.e. with
$(x_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C})$ in place of $(x,\beta^*,\sigma_*^2)$.

**(i) Density and model size** (verbatim from [T1] §1.3, from "Then" to "only the constants"). Then the conclusion of
Theorem 1 holds for $\Pi(\cdot\mid D_n^{\mathcal C})$ with $f_0$ in place of $f^*$,
$S_0^{\mathcal C}$ in place of $S_0$, and $s_{\mathcal C}$ in place of $s$ in the constants. In full: there are fixed
$c_H>0$, $M_0\ge1$ and $C_1>0$, depending only on $(s_{\mathcal C},A,L,c_\psi,\bar\kappa)$, such that, for every fixed
$M\ge M_0$ and all $n\ge n_0(M)$,
$$P^*\Big[\,\Pi\big\{d_H(f,f_0)>\epsilon_n\ \ \text{or}\ \ |S|>|S_0^{\mathcal C}|+C_1M\ \big|\ D_n^{\mathcal C}\big\}>n^{-c_HM}\Big]\ \le\ n^{-c_HM}.\tag{2}$$
The constant $C_1$ can be taken to depend on $(s_{\mathcal C},A,c_\psi,\bar\kappa)$ only.
$n_0(M)$ is that of Theorem 1 with the candidate-problem index $n_{C_qM+1}$, $C_q$ computed at $s_{\mathcal C}$. The size
threshold is centred at the actual size of the projected support (it may be 0); the bound $s_{\mathcal C}$ enters only the
constants.

**(ii) Selection.** Suppose also $1\le|S_0^{\mathcal C}|$ (so $s_{\mathcal C}\ge1$), and fix
$C_\beta>C_{\rm sel}(s_{\mathcal C},A)$. **(a)** If A7′(a) holds for the candidate problem, the conclusion of
Theorem 2(a) holds for $\Pi(\cdot\mid D_n^{\mathcal C})$ with $S_0^{\mathcal C}$, $b^{\mathcal C}_j$, $|\mathcal C|$ in place of
$S_0$, $b_j$, $p$. **(b)** If, in addition, A7′(b) holds for the candidate problem with this $C_\beta$, the conclusions
of Theorem 2(b) hold with $S_0^{\mathcal C}$ in place of $S_0$. In full, with $\varphi$ the floor of the candidate
A7′(a):

- **(a) Inclusion of strong candidates, with no lower bound on the other projected effects.** Let
  $J^{\mathcal C}_n:=\{j\in S_0^{\mathcal C}:\ \varphi\,b^{\mathcal C}_j\ge C_\beta\,t_{n,\mathcal C}\}$, a deterministic set. Then
  $$\Pi(S\supseteq J^{\mathcal C}_n\mid D_n^{\mathcal C})=1-O_P(r_n),\qquad\text{hence}\qquad\max_{j\in J^{\mathcal C}_n}(1-\mathrm{PIP}_j)=O_P(r_n).$$
  If $J^{\mathcal C}_n=\emptyset$, then $\Pi(S\supseteq J^{\mathcal C}_n\mid D_n^{\mathcal C})=1$ on every data set with a
  defined posterior.
- **(b) Exact selection of the target support.** Let $n_\beta$ be the index from which the candidate A7′(b) holds
  with this $C_\beta$. Then, along $n\ge n_\beta$,
  $$1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})=O_P(r_n),$$
  and on every data set with a defined posterior
  $\max_{j\in\mathcal C}\lvert\mathrm{PIP}_j-\mathbf 1\{j\in S_0^{\mathcal C}\}\rvert\le1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})$.
  Moreover, there are $C_E$ and $n_E$, depending only on $(s_{\mathcal C},A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$, such
  that for every $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$
  $$E^*\{1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\}\le C_E\,r_n\qquad\text{and}\qquad P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\ge1-2C_E\,r_n .$$

*Meaning of $O_P$, with every starting index shown* (as in Theorem 2). For every $\varepsilon>0$ there are
$K_\varepsilon$, $n'_\varepsilon$, depending only on $\varepsilon$ and $(s_{\mathcal C},A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$,
such that the probability of a failure (a data set without a defined posterior, or a loss above $K_\varepsilon r_n$) is
at most $\varepsilon$: in (a) for every $n\ge\max\{n_{C_q+1},n'_\varepsilon\}$; in (b) for every
$n\ge\max\{n_{C_q+1},n_\beta,n'_\varepsilon\}$. Here $n_{C_q+1}$ is the index from which the candidate A4 and A5 hold on
sets of at most $(C_q+1)\log n$ candidates, with $C_q$ computed at $s_{\mathcal C}$.

### 1.4 Plain English

*Theorem 3.* Take a fixed set of candidates, and any joint law of the candidates and the response with finite second
moments, candidates that are not exactly collinear, and a response that is not an exact linear function of them. The
response may be discrete, heteroscedastic or nonlinear in the candidates. Then the posterior settles on the best
Gaussian linear approximation built from the candidates. Almost surely, the posterior probability of keeping every
candidate that this approximation uses tends to one. If, in addition, the scores (each candidate times the part of
the response that the approximation leaves unexplained) have finite variance, it selects exactly those candidates.
The limit is the best Gaussian linear approximation. It may differ from the true conditional law of the response:
the theorem claims neither recovery of that law nor calibrated uncertainty.

*Corollary 2.* If the measured candidates leave normal noise of constant variance behind (A9′), the candidate problem
is itself a Gaussian linear model, with coefficients $\beta^{\mathcal C}$ and noise variance $\sigma^2_{\mathcal C}$. So
Theorem 1 and Theorem 2 apply to it, each under its own hypotheses, and nothing more is claimed.
(i) (verbatim from [T1] §1.4) If the measured candidates leave normal noise of constant variance behind (A9′), the
same holds for the candidate problem: the fitted law of $(x_{\mathcal C},y)$ is within $\sqrt{M\log n/n}$ of $f_0$, the
law built from the best linear predictor from the candidates, and the fitted models have at most $C_1M$ candidates more
than that predictor uses. This bounds how many candidates are selected. It does not say which, and it says nothing
about individual coefficients.
(ii)(a) Under the candidate small-set floor A7′(a), every candidate whose projected effect $b^{\mathcal C}_j$ is above
the threshold is included with posterior probability close to one. Nothing is claimed about excluding the other
candidates.
(ii)(b) If, in addition, every nonzero projected effect is above the threshold (candidate A7′(b)), the posterior
probability of the exact target support $S_0^{\mathcal C}$ is $1-O(\sqrt{\log n/n})$, in probability and on average, and
the highest-probability model and the median-probability model both equal $S_0^{\mathcal C}$ except on data sets of
total probability $O(\sqrt{\log n/n})$.
*What the target is (a property of $S_0^{\mathcal C}$, not of the method; [LS], unchanged).* When the full model A1 also
holds, $\beta^{\mathcal C}=\beta^*_{\mathcal C}+\gamma$ ([LS], remark after A9′). So $S_0^{\mathcal C}$ can contain a candidate
with no effect of its own that stands in for a left-out predictor ($\beta^*_j=0$, $\gamma_j\ne0$), and it can omit a
true predictor whose effect is cancelled ($\beta^*_j\ne0$, $\beta^*_j+\gamma_j=0$). The method is shown to keep a
stand-in only when its projected effect is strong, under (ii)(a), and to drop a cancelled predictor only when exact
selection holds, under (ii)(b). Without the selection hypotheses of (ii), no claim is made that the posterior recovers
these features of the target support.

### 1.5 Notes that travel with the statement

*Proposed freeze.* The signed statement is §1.1–§1.4 and notes 1–9. Notes 10–11 and §3.5 are commentary: phase 2 may
correct, complete or delete them, and that is not a statement change.

**Theorem 3.**
1. **Relation to Song and Liang** ([LS] note (1), unchanged). Their Theorem 4 assumes a Gaussian linear full model;
   A8 does not. Their Corollary 2 is inclusion in probability; (ii) is almost sure; (iii) adds exclusion, which they do
   not prove. (Locator for the verifier: §6, item N-1.)
2. **The moment condition (b)** (replaces [LS] note (2)). In this theorem A8(b) is used in (iii) only, for the
   exclusion of the models that strictly contain $S_0^{\mathcal C}$, through the law of the iterated logarithm. Parts
   (i) and (ii) need second moments only. Elsewhere A8(b) has a second use: Corollary 3 (I-b) needs it for the
   $\sqrt n$ rate of the coefficients; this is why the row no longer says "used only for exact support".
3. **When (b) holds** (from the Test of L-08(b); the first and last items are derived here). Under A8(a) it holds:
   when the residual $\varepsilon_{\mathcal C}$ is independent of the candidates, whatever its law (then
   $E(x_j^2\varepsilon^2_{\mathcal C})=Ex_j^2\,\sigma^2_{\mathcal C}$); when the centred candidates are bounded; when
   $E\|x_{\mathcal C}\|^4<\infty$ and $Ey^4<\infty$ (so for Gaussian candidates with any response that has a fourth
   moment, and for a bounded or binary response with candidates that have fourth moments). It is a sufficient
   condition. It is not shown necessary, but it cannot be dropped (note 10).
4. **$f_0$ and the Kullback–Leibler projection** ([LS] note (3), unchanged). $f_0$ is called the KL projection (Song and
   Liang (17); $\beta^{\mathcal C}$ is their (19)) only when some Gaussian working law has finite KL divergence from the
   truth. Example where none has: $x_{\mathcal C}$ two independent $N(0,1)$ variables and $y\sim$ Bernoulli$(1/2)$
   independent of them. Every Gaussian law has infinite KL divergence from the truth, yet the log-score maximiser
   $N(1/2,1/4)$ is unique.
5. **Not claimed in Theorem 3:** a rate (Corollary 3 (I-b) gives one for the coefficients); recovery of the true
   conditional law; calibrated uncertainty; a law that changes with $n$ or a growing candidate set (Corollary 2 under
   A9′; Corollary 2G for other residual laws); a candidate set chosen from the same data; laws without second moments;
   exactly collinear candidates (the predictor is then still unique, its coefficients and support are not).

**Corollary 2.**
6. **One-paragraph proof** ([LS] note (1)). Under A9′ the candidate data satisfy A1 with
   $(\alpha_{\mathcal C},\beta^{\mathcal C},\sigma_{\mathcal C})$, and $f_0$ is their true joint law. A10 is A2 with
   $s=s_{\mathcal C}$, and $2\le|\mathcal C|\le n^A$ is A3. So Corollary 2 is Theorem 1 and Theorem 2 applied to the
   candidate problem.
7. **Hypotheses that follow from the full model** (the parenthetical of [LS] Cor M1, moved here; [PM] Lemma R-M1(e)).
   The candidate A4 and A5 follow from the full-design A4 and A5 when those hold (same $L$, $c_\psi$, $n_c$). The
   candidate A6 follows from the full-model A1 and A6, with the same $\bar\kappa$, since then
   $\operatorname{Var}(x_{\mathcal C}^\top\beta^{\mathcal C})\le\operatorname{Var}(x^\top\beta^*)$ and
   $\sigma^2_{\mathcal C}\ge\sigma_*^2$. The candidate A7′ does not follow: its floor is anchored at $S_0^{\mathcal C}$ and
   its effects are those of $\beta^{\mathcal C}=\beta^*_{\mathcal C}+\gamma$, in units of $\sigma_{\mathcal C}$. The candidate
   A10 does not follow from A2 either (ledger Note 4 on L-10).
8. **The constant.** $C_{\rm sel}(s_{\mathcal C},A)$ is the proof constant of Theorem 2; it is not sharp, and the
   inequality $C_\beta>C_{\rm sel}$ is strict. Some lower bound on $C_\beta$ is needed for this posterior: with
   $|\mathcal C|=2$ independent standard normal candidates and one effect $C_\beta\sqrt{\log(2\sqrt n)/n}$,
   $C_\beta<\sqrt2$, the posterior probability of the true model tends to 0 in probability (the parenthetical of [LS]
   Cor M1(ii), moved here; it is Theorem 2, note 4, a remark outside that theorem, with its check record there). The
   scope note of the ledger on L-07 (Note 2) applies as it stands: no simulated or planned cell satisfies the
   beta-min with a constant above $C_{\rm sel}$.
9. **Not claimed in Corollary 2:** in (i), which candidates are selected, or anything about individual coefficients
   (that is Corollary 3 (II-a)); in (ii)(a), exclusion of the other candidates, and an expectation bound; the null
   target $S_0^{\mathcal C}=\emptyset$ in (ii) (it is covered in (i)); a bound uniform over all laws at a single $n$; a
   candidate set chosen from the same data (the data-split remark of [LS] after A9′ stays a remark, not part of the
   corollary); a residual that is not normal or depends on the candidates (Theorem 3 for a fixed law; Corollary 2G).
   Grünwald and van Ommen (2017) is related work, an analogy only ([LS] note (3), unchanged).

**Commentary (not part of the signed statement).**
10. **(b) cannot be dropped from (iii)** (§3.5; sketch; line-checked in phase 2 or deleted). For every
    $\gamma\in(2,4)$ there is a law that satisfies A8(a), whose scores have all moments of order below $\gamma/2$ and
    no variance, with $S_0^{\mathcal C}=\emptyset$ and $\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\to0$ in probability. So no
    moment condition of order below 2 on the scores can replace (b). Laws whose scores have infinite variance but lie
    in the domain of attraction of the normal law are not decided.
11. **How the two results fit together.** For a fixed law and a fixed candidate set, A9′ implies A8(a) and A8(b)
    (the residual is independent of the candidates). Theorem 3(iii) then gives the exact target support almost
    surely, with no beta-min, no A4–A6 and no A10: with a fixed law the nonzero projected effects are fixed numbers.
    What Corollary 2 adds is a number of candidates that grows with $n$, laws that change with $n$ (effects at the
    threshold scale), and rates.

### 1.6 What changes, and why

| # | Item | Old ([LS] v1.1) | New | Kind |
|---|---|---|---|---|
| T3-1 | Text of A8 quoted with Theorem 3 | "(b) (used only for exact support) $E(x_j^2\varepsilon^2_{\mathcal C})<\infty$ …" | ledger L-08: "(b) $E(x_j^2\varepsilon^2_{\mathcal C})<\infty$ …" (§2.2) | required; wording |
| T3-2 | Note on the role of (b) | "The moment condition in (iii) is used only for exclusion, through the LIL." | note 2: used in (iii) only *in this theorem*; second use in Corollary 3 (I-b) | wording |
| T3-3 | Title and first plain-English sentence | "any response law"; "Whatever the true law of the response, with a fixed set of candidates the posterior settles on …" | "any response law with a finite second moment"; the conditions of A8(a) are named in the sentence | wording, to match the Test of L-08(a) ("Nothing is asked of the law of the response beyond $Ey^2<\infty$") |
| T3-4 | "the scores have finite variance" | not explained | "scores" defined (§1.1) and explained in the sentence | wording |
| T3-5 | Setting | by reference to [LS] §0 | written out (§1.1): posterior, defined posterior, the convention for other data sets and why it does not affect the limits | wording |
| T3-6 | Notes | (1)–(3) | notes 1–5: sufficient conditions for (b) and the known limits, from the Test of L-08; "not claimed" list | wording; no claim added to (i)–(iii) |
| — | Theorem 3, displays (i)–(iii) and the paragraph "Here $f_0$ … is covered." | — | **unchanged, character for character** | — |
| C2-1 | Corollary 2(i) | "The conclusion of Thm D holds for $\Pi(\cdot\mid D_n^{\mathcal C})$ with $f_0$ in place of $f^*$, and with $s_{\mathcal C}$ in place of $s$ in the constants." | [T1] §1.3 verbatim: display (2) with the clause "$\lvert S\rvert>\lvert S_0^{\mathcal C}\rvert+C_1M$", and "The constant $C_1$ can be taken to depend on $(s_{\mathcal C},A,c_\psi,\bar\kappa)$ only." | required by the brief; a stronger conclusion, same hypotheses |
| C2-2 | Corollary 2(ii), reference | "the conclusion of Thm S(a)", "the conclusion of Thm S(b)" | "the conclusion of Theorem 2(a)", "the conclusions of Theorem 2(b)", the signed statement, written in full | re-anchoring; in (b) a stronger conclusion, same hypotheses |
| C2-3 | Corollary 2(ii)(b), content | $1-\Pi(S_0^{\mathcal C})=O_P(r_n)$; the PIP bound; $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\to1$ | the same $O_P$ and PIP bound; $E^*\{1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\}\le C_Er_n$ and $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\ge1-2C_Er_n$ for $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$ | follows Theorem 2's Δ2; answers [T2] phase 1, O-11 |
| C2-4 | Corollary 2(ii)(a) | "(vacuous if $J_n=\emptyset$)" (through Thm S(a)) | "If $J^{\mathcal C}_n=\emptyset$, then … $=1$ on every data set with a defined posterior" | follows Theorem 2's Δ3; wording |
| C2-5 | Thresholds | "as in Thm S note 5" | the paragraph "Meaning of $O_P$" | wording; same indices |
| C2-6 | Two parentheticals inside the (math) block | inherited hypotheses; "Some lower bound on $C_\beta$ is needed …" | notes 7 and 8 | placement; no content |
| C2-7 | [LS] Cor M1 note (2) (optional expectation sentence) | "not part of Criterion 2" | deleted: the expectation bound is now part of (ii)(b) | follows C2-3 |
| C2-8 | Plain English of (i) and (ii)(b) | — | (i): [T1] §1.4 verbatim; (ii)(b): "in probability and on average", and the HPM/MPM sentence with its rate | wording |
| — | Corollary 2, hypotheses | — | **unchanged** | — |

**Why.**
1. *T3-1, T3-2 (the L-08 REVISIT).* The Corollary 3 judge deleted the usage parenthesis from row L-08, because A8(b)
   has a second use (the rate of Corollary 3 (I-b)). Theorem 3 must quote the row as it stands, and its own note must
   not say more than "in this theorem".
2. *T3-3.* A reader of "any response law" expects no condition at all. A8(a) asks second moments, non-collinear
   candidates and $\sigma^2_{\mathcal C}>0$; the Test of L-08(a) lists the laws that are excluded. The headline should
   be true as read.
3. *C2-1.* Required by the brief; [T1] §1.6 gives the reasons (the clause is already proved, and Corollary 3 (II-a)
   consumes it).
4. *C2-2, C2-3.* "Thm S" is now the signed Theorem 2, whose part (b) is stronger than [LS]. A corollary that says
   "the conclusions of Theorem 2(b) hold" must either take all of them or name the ones it takes. The candidate
   problem is a literal instance of Theorem 2 (Lemma R-M1), so all of them hold, and the stronger form costs one line
   (§3.3). The old conclusions follow: $2C_Er_n\to0$ gives $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\to1$.
5. *C2-6.* A claim inside the (math) block is signed with the corollary and must be proved with it. The $\sqrt2$
   example is a remark outside Theorem 2 in its signed text; it should have the same standing here.

## 2. Assumptions

### 2.1 Tags

| Assumption | Tag | Used by | Ledger status (the judge's) |
|---|---|---|---|
| A8, sampling clause and (a) | uses L-08, part (a) (current row text) | Theorem 3 (i), (ii), (iii) | passed |
| A8(b) | uses L-08, part (b) (current row text) | Theorem 3 (iii) | passed; "Thm M REVISIT (wording only)", discharged by §1.2 and §2.2 if the judge accepts |
| A9′ | uses L-09 | Corollary 2 (i), (ii) (supplies the candidate A1; makes $\beta^{\mathcal C}$ and $S_0^{\mathcal C}$ unique) | passed |
| A10 | uses L-10 | Corollary 2 (i), (ii) (supplies the candidate A2) | passed |
| A3, candidate form ($2\le\lvert\mathcal C\rvert\le n^A$) | uses L-03 | Corollary 2 (i), (ii) | passed |
| A4, candidate form | uses L-04 | Corollary 2 (i), (ii) | passed |
| A5, candidate form | uses L-05 | Corollary 2 (i), (ii) | passed |
| A6, candidate form | uses L-06 | Corollary 2 (i), (ii) | passed |
| A7′(a), candidate form | uses L-07, part (a) | Corollary 2 (ii)(a), (ii)(b) | passed |
| A7′(b), candidate form, $C_\beta>C_{\rm sel}(s_{\mathcal C},A)$ | uses L-07, part (b) | Corollary 2 (ii)(b); through its threshold in $J^{\mathcal C}_n$ for (ii)(a) | passed |

**No NEW row. No CHANGES.** L-01 and L-02 enter only as "via A9′" and "via A10" ([LS] §1a; the ledger's users cells
say the same). $1\le|S_0^{\mathcal C}|$ in (ii) is a restriction on the target, inherited from Theorem 2. The setting
of §1.1 (the working model, the map to original units, the convention for other data sets) defines the object; it is
not an assumption on the law (ruled for Theorem 2, [T2] phase 1, O-5). Rows L-11 onward and the rows of Corollary 2G
(L-28 … L-33, L-43) are not used. Theorem 3 does not use A1–A7′, A9′ or A10.

An assumption that is a hypothesis of an input theorem and is used only inside it counts as used (Corollary 3 judge,
round 1): in Corollary 2 this is the case of the candidate A4–A7′.

### 2.2 Text of the rows (from `LEDGER.md`, main `fb594821`)

- **L-03.** **A3 (Dimension).** $2\le p\le n^A$ for a fixed $A\ge1$.
- **L-04.** **A4 (Sub-Gaussian predictors).** Every predictor has positive finite variance. There is a fixed $L\ge1$ such that, for every fixed $c>0$, there is $n_c$ with $E\exp(t\,w^\top\zeta)\le\exp\{L^2t^2\operatorname{Var}(w^\top\zeta)/2\}$ for all $n\ge n_c$, every $t\in\mathbb R$ and every $w\in\mathbb R^p$ supported on a set of at most $c\log n$ predictors.
- **L-05.** **A5 (No near-exact collinearity).** There is a fixed $c_\psi>0$ such that, for every fixed $c>0$, there is $n_c$ with $n\,\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge c_\psi$ for all $n\ge n_c$ and every nonempty set $T$ of at most $c\log n$ predictors.
- **L-06.** **A6 (Bounded signal-to-noise ratio).** There is a fixed $\bar\kappa>0$ with $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\,\sigma_*^2$.
- **L-07.** **A7′ (Identifiability and signal), replaces A7.** Put $j_0:=\lceil(2A+1)s_0\rceil+1$. **(a) Small-set floor (anchored at the true model).** $\lambda_{\min}\{\operatorname{Corr}(x_{S_0\cup J})\}\ge\varphi^2$ for every set $J$ of at most $j_0$ predictors outside $S_0$, for a fixed $\varphi\in(0,1]$ (used with $s_0\ge1$, so $S_0\cup J\neq\emptyset$). Sets are subsets of $\{1,\dots,p\}$, so their size is automatically at most $\min\{p,s_0+j_0\}$. **(b) Beta-min.** $\varphi\,b_{\min}\ge C_\beta\sqrt{\log(p\sqrt n)/n}$ for a fixed constant $C_\beta$. The assumption only names $C_\beta$; the quantifier "$C_\beta>C_{\rm sel}(s,A)$" sits in the theorem (Fable memo 1.5). With $\varphi$ inside, $C_{\rm sel}$ depends only on $(s,A)$. The condition may hold only from some index on; $n_\beta$ is the least integer such that (b) holds at every $n\ge n_\beta$ ($n_\beta=1$ if it holds at every $n$; §0, Thm S note 5).
- **L-08.** **A8 (Fixed candidate dimension).** The pairs $(x_{\mathcal C,i},y_i)$, $i=1,2,\dots$, form **one** i.i.d. sequence of copies of $(x_{\mathcal C},y)$, whose joint law is fixed (it does not depend on $n$); $\mathcal C$ is a fixed set with $2\le|\mathcal C|<\infty$; **(a)** $Ey^2<\infty$, $E\|x_{\mathcal C}\|^2<\infty$, $\operatorname{Var}(x_{\mathcal C})$ is nonsingular and $\sigma^2_{\mathcal C}>0$; **(b)** $E(x_j^2\varepsilon^2_{\mathcal C})<\infty$ for every $j\in\mathcal C$. Results concern $n\ge2|\mathcal C|$. In this range $K=|\mathcal C|$ whenever all candidate columns are retained (v1.0.2, F17).
- **L-09.** **A9′ (Gaussian residual given the candidates), replaces A9.** For a candidate set $\mathcal C=\mathcal C_n$ that is fixed before the data are seen, the pairs $(x_{\mathcal C,i},y_i)$ are i.i.d., $\operatorname{Var}(x_{\mathcal C})$ is nonsingular, and the residual $\varepsilon_{\mathcal C}=y-\alpha_{\mathcal C}-x_{\mathcal C}^\top\beta^{\mathcal C}$ is $N(0,\sigma^2_{\mathcal C})$ and independent of the whole vector $x_{\mathcal C}$, with $\sigma^2_{\mathcal C}>0$.
- **L-10.** **A10 (Sparse pseudo-true model).** $|S_0^{\mathcal C}|\le s_{\mathcal C}$ for a fixed integer $s_{\mathcal C}\ge0$.

(The ledger is a table and writes the bars of $|\mathcal C|$, $\|x_{\mathcal C}\|$ and $|S_0^{\mathcal C}|$ with escapes;
these are removed here, as in the Corollary 3 and Theorem 1 files. The texts are otherwise character for character;
checked by script against the "Exact statement" cells.)

### 2.3 Credibility routes

Every route below is the ledger's passed Test. No citation was verified by this prover. No row needs a new test.

| Row | Route (ledger) | What the Test rests on | Fundamental test | Empirical test |
|---|---|---|---|---|
| L-08(a) | **F**; Literature supporting | F: the classical fixed-dimension sampling model, with the conditions under which the target exists (second moments), is unique (nonsingular $\operatorname{Var}(x_{\mathcal C})$) and is not degenerate ($\sigma^2_{\mathcal C}>0$). Supporting, verified, same form: Buja et al. (2019), §3.1–§3.2 and (4); Bühlmann and van de Geer (2015), §3, (5)–(6). Same type, not nested: Song and Liang (2015), Condition 4, Theorem 4, Corollary 2 | as left | not used |
| L-08(b) | **L**, implied by a verified stronger condition; same object | Bounded centred covariates (Bühlmann and van de Geer (2015), (A2)) give (b) (derived). Same object: the middle matrix $E[\delta^2\vec X\vec X^\top]$ of Buja et al. (2019), Proposition 7. Also holds under fourth moments (derived). Sufficient, necessity not claimed | none | not used |
| L-09 | **F**; and **L** for the reading under a larger model | F: A9′ is A1 (L-01) for the candidate data. L: a Gaussian linear model with a jointly Gaussian design satisfies A9′ for every candidate subset with nonsingular covariance (Wainwright (2009), §3; derived by Gaussian conditioning). Known limits in the row | as left | not used |
| L-10 | **L**, same form and strength; same object | The fixed-bound sparsity of L-02 applied to the projection; Bühlmann and van de Geer (2015), (A5)(b). Ledger Note 4: sparsity of the full model alone does not give A10 | none | not used |
| L-03 (cand.) | **F** | $p\le n^A$ is the protocol's own example | as left | not used |
| L-04 (cand.) | **L**, implied by a verified stronger condition | Rudelson and Zhou (2013), Definition 1.5; Vershynin (2018), Proposition 2.5.2 | none | not used |
| L-05 (cand.) | **L**, implied by a verified stronger condition; same type | Zhang and Huang (2008), (4.5); Bickel, Ritov and Tsybakov (2009), Assumption 2 | none | not used |
| L-06 (cand.) | **L**, same form and strength after rescaling | Fan and Lv (2008), Condition 3 | none | not used |
| L-07(a) (cand.) | **L**, implied by a verified stronger condition; same form | Zhang and Huang (2008), (4.5); Yang, Wainwright and Jordan (2016), Assumption B | none | not used |
| L-07(b) (cand.) | **L**, for the form and the rate only | Yang, Wainwright and Jordan (2016), (9a); Castillo, Schmidt-Hieber and van der Vaart (2015), Theorem 5; never for the constant (ledger Note 2) | none | not used |

**Empirical route.** Not proposed for any row; no property and no threshold is named, and no experiment is asked
for. Every row has a passed Literature or Fundamental test.

**The Test of L-08, verbatim** (one ledger cell, shown in its two parts; this is the Test that §1.2, §1.4 and notes
2, 3, 5 are brought into line with).

> **(a)** Route F (Fundamental): the sampling model (one i.i.d. sequence from one fixed law and a fixed finite candidate set, the classical fixed-dimension setting) with the conditions under which the target exists, is unique and is not degenerate. Finite second moments make the mean squared error finite. Nonsingular $\operatorname{Var}(x_{\mathcal C})$ makes the coefficient vector of the best linear predictor unique; with a singular covariance the predictor is still unique but its coefficients, and so $S_0^{\mathcal C}$, are not. $\sigma^2_{\mathcal C}>0$ keeps the target inside the working family, whose variance is positive; it excludes a response exactly linear in the candidates. Nothing is asked of the law of the response beyond $Ey^2<\infty$. Same ruling as L-28 (the array form). Literature, supporting, verified, same form for the moment and rank conditions: Buja et al. (2019), §3.1–§3.2 and (4), arXiv:1404.1578v4 p. 6 (square-integrable variables, full-rank $E[\vec X\vec X^\top]$, the target is the population least-squares functional and the response surface is not assumed linear; i.i.d. pairs, p. 11; an expository paper, 'stated without regularity conditions', p. 4); Bühlmann and van de Geer (2015), §3, (5)–(6), arXiv:1503.06426v1 p. 3 (i.i.d. rows, second moments, linear projection; stronger in the response law: additive noise independent of the covariates). Same type, not nested: Song and Liang (2015), Condition 4, Theorem 4 and Corollary 2, p. 957 (second moments of the subset; 'no exact multicollinearity' for the support result; a Gaussian linear full model). None of the three states $\sigma^2_{\mathcal C}>0$; that clause rests on Route F. Known limits: predictors or a response without second moments; exactly collinear candidates (a full set of dummy columns, compositional predictors); a candidate set chosen from the same data; a law that changes with $n$.

> **(b)** Route L (Literature), implied by a verified stronger condition: under (a), bounded centred covariates, $\lvert x_j-Ex_j\rvert\le C_2$ almost surely (Bühlmann and van de Geer (2015), (A2), arXiv:1503.06426v1 p. 4, stated there for covariates with mean zero), give $E\{(x_j-Ex_j)^2\varepsilon^2_{\mathcal C}\}\le C_2^2\,\sigma^2_{\mathcal C}$ and $E(x_j^2\varepsilon^2_{\mathcal C})\le(C_2+\lvert Ex_j\rvert)^2\sigma^2_{\mathcal C}<\infty$ (derived). Same object, verified: the variance of the least-squares score of the projection is the middle matrix $E[\delta^2\vec X\vec X^\top]$ of the limit law in Buja et al. (2019), Proposition 7, (16)–(18), arXiv:1404.1578v4 p. 15, where the moment condition is left implicit; its finiteness for the adjusted regressor follows from (A3) and (A7) in Bühlmann and van de Geer (2015) (remark after (A6), p. 5: 'The existence of $\omega_{p;jj}<\infty$ is implied by (A3) and (A7)'); (A6) itself is a lower bound. No source that could be read states $E(x_j^2\varepsilon^2_{\mathcal C})<\infty$ in these words. White (1980), International Economic Review 21(1), 149–170, is the expected place and is unreachable; the row does not depend on it. The condition also holds when $E\lVert x_{\mathcal C}\rVert^4<\infty$ and $Ey^4<\infty$ (Cauchy–Schwarz; derived). It is used as a sufficient condition; its necessity is not claimed. Known limits: candidates and a residual with second moments only; (A2) excludes Gaussian candidates (the source, p. 8: 'This is in conflict with assumption (A2)'), which are covered by the fourth-moment sentence when $Ey^4<\infty$.

### 2.4 Points specific to this theorem

- **S-1 (Theorem 3 under the full model; a derivation).** Suppose the fixed law is a Gaussian linear model A1 on a
  larger predictor set, with left-out predictors, all with finite second moments, and $\operatorname{Var}(x_{\mathcal C})$
  nonsingular. Then A8(a) holds ($\sigma^2_{\mathcal C}\ge\sigma_*^2>0$). The residual is
  $\varepsilon_{\mathcal C}=\varepsilon+(\text{left-out signal})-(\text{its linear projection on the candidates})$, so A8(b)
  holds as soon as the candidates and the left-out signal have fourth moments (Cauchy–Schwarz for the second part;
  independence of $\varepsilon$ and $x$ for the first). No
  Gaussianity of the left-out part is needed: Theorem 3 covers the case that the L-09 row lists as a known limit of
  A9′ (an active left-out binary predictor), for a fixed law and a fixed candidate set.
- **S-2 (the designs of the paper, for Corollary 2; a derivation, not an empirical test).** The S1 and S2 suites draw
  rows $N_p(0,\Sigma)$ with $\Sigma_{jk}=\rho^{|j-k|}$, $\rho\in\{0,0.35,0.6,0.7\}$, and independent normal noise ([T1]
  §2.3, V-2, read against `Experiments/S1S2/specs/settings.tsv`, branch `exp/P1M`, `d97eecba`; [C3] phase-1 file,
  §2.3). For any candidate set fixed in advance: A9′ holds (jointly Gaussian rows, nonsingular covariance); the
  candidate A4 holds with $L=1$; the candidate A5 and A7′(a) hold at every $n$ with
  $c_\psi=\varphi^2=(1-|\rho|)/(1+|\rho|)$, because every principal block of this correlation matrix has smallest
  eigenvalue at least that number; the candidate A6 holds with the full-model $\bar\kappa$ (note 7); A10 holds with
  $s_{\mathcal C}\le|S_0\cap\mathcal C|+2|S_0\setminus\mathcal C|\le2s$ (each left-out active predictor projects on its
  nearest candidate on each side only; ledger Note 4 on L-10). So the hypotheses of Corollary 2(i) and (ii)(a) hold
  for this design family with any prespecified candidate set. The candidate beta-min of (ii)(b) is a condition on the
  projected effects and is subject to the ledger's scope note (note 8). Two limits, as in [C3]: the simulations fit
  all $p$ predictors and are not themselves instances of the left-out case; the specification of the $p=10^6$ runs was
  not read. With equal correlation and one left-out active predictor A10 fails (same ledger note).
- **S-3 (A9′ is strong, and says so).** Under A9′ the working model is correct for the candidates; the only
  misspecification Corollary 2 allows is that predictors were left out. The plain-English text says this in its first
  sentence. A response law that no Gaussian linear model fits is covered by Theorem 3 (fixed law) and by
  Corollary 2G (its families), not by Corollary 2.

## 3. Sketch

### 3.1 Theorem 3: the route of [PM], unchanged

Write $k=|\mathcal C|$, $T=S_0^{\mathcal C}$, $u=\varepsilon_{\mathcal C}$, $Z=(1,x_{\mathcal C}^\top)^\top$ (raw, uncentred),
$\Gamma=EZZ^\top$. The response law is arbitrary, so no Gaussian-likelihood identity of the truth is used anywhere
([PM] l.67–68).

1. **Population** ([PM] §2, Lemma M0). For every $S\subseteq\mathcal C$ the best linear predictor from $x_S$ exists and
   is unique, with risk $\sigma^2_S$. Normal equations: $E(Zu)=0$. If $S\supseteq T$ then $\sigma^2_S=\sigma^2_{\mathcal C}$
   and the coefficients are those of the target; if $S\not\supseteq T$ then $\sigma^2_S>\sigma^2_{\mathcal C}$ (the risk
   gap). $f_0$ is the unique maximiser of the expected Gaussian log score.
2. **Score algebra, every data set** ([PM] §3.1, Lemma F1). Once $\lambda_{\min}(X^\top X)\ge1$: for all $2^k$ models,
   $\log D_S=|S|\log(n+1)+O(1)$ and the ridge changes the residual sum of squares by less than 2. Here
   $\pi(S)\propto\varpi(S)D_S^{-1/2}(2b_0+Q_S)^{-\nu}$ is the closed form of the model posterior ([PM] (1.2)).
3. **Almost-sure limits** ([PM] §3.2, Lemma F2). By the strong law for the finitely many first and second sample
   moments, on one event $\Omega_0$ of probability one: eventually all candidates are retained, $K=k$, the sample
   Gram matrix has $\lambda_{\min}\ge(n-1)\lambda_{\min}(\operatorname{Corr}(x_{\mathcal C}))/2\ge1$, and
   $\mathrm{RSS}_S/(n-1)\to\sigma^2_S$ for every $S$.
4. **(ii) Inclusion** ([PM] §5). For $S\not\supseteq T$:
   $\log\{\pi(S)/\pi(\mathcal C)\}\le\log c_k+\tfrac k2\log(n+1)-\tfrac n2\log(1+\eta_S/2)\to-\infty$, with
   $1+\eta_S=\sigma^2_S/\sigma^2_{\mathcal C}>1$. Finitely many models.
5. **(i) Density** ([PM] §6). By (ii) only supersets of $T$ matter; they are tied in the limit, so each is treated
   separately. Hellinger reduction between two Gaussian conditionals with the same marginal (L-HELL at $f^\dagger=f_0$;
   the plug-in intercept and the cross term with $\bar x-Ex$ are handled explicitly). Given $S\supseteq T$: the
   variance is inverse-gamma with mean $\to\sigma^2_{\mathcal C}$ and variance $O(1/n)$ (Chebyshev); the coefficients are
   Gaussian with mean $\to\beta^{\mathcal C}_S$ and spread $O(1/n)$ (Markov). One null set serves all $\epsilon$.
6. **Score LIL** ([PM] §4, Lemma L; needs A8(b)). The coordinates of $Zu$ are i.i.d., centred, with finite variance
   (the intercept coordinate by $Eu^2=\sigma^2_{\mathcal C}$, the others by (b)). Hartman–Wintner:
   $\|\sum_{i\le n}Z_iu_i\|^2\le2(V+1)\,n\log\log n$ eventually, on an event $\Omega_1$ of probability one.
7. **(iii) Exclusion** ([PM] §7). For $S\supsetneq T$, $d=|S\setminus T|$: exactly,
   $\mathrm{RSS}_T-\mathrm{RSS}_S=u^\top(P_{\mathbb Z_S}-P_{\mathbb Z_T})u\le\|\mathbb Z_S^\top u\|^2/\lambda_{\min}(\mathbb Z_S^\top\mathbb Z_S)=O(\log\log n)$,
   against the Occam factor $-\tfrac d2\log(n+1)$. So $\pi(S)/\pi(T)\to0$; with (ii), $\pi(T)\to1$. Then
   $1-\pi(T)<\tfrac12$ eventually, which gives $\mathrm{MPM}=\mathrm{HPM}=T$ for every tie rule (L-POST item 2,
   deterministic).

### 3.2 Theorem 3: where each part of A8 is used

| Part of A8 (L-08) | Where ([PM], section and lines) | For what |
|---|---|---|
| One i.i.d. sequence from one fixed law | §1, l.74–76; Lemma F2, l.185–211 (strong law; the event $\Omega_0$); Lemma L, l.222–233 (LIL; $\Omega_1$) | almost-sure limits along one path; one null set for all $\epsilon$ |
| $\mathcal C$ fixed, $\lvert\mathcal C\rvert<\infty$ | (1.3), l.106–108 (prior ratios bounded by $c_k$); §5, l.262–263, §6 (6.1), l.274–276, §7 Step 3, l.362 (sums over finitely many models); Lemma F2 (finitely many moments) | pathwise limits pass to the $2^k$ models without uniformity |
| $2\le\lvert\mathcal C\rvert$ | §1, l.102–104, 112–115 | at least two retained columns: the data set has a defined posterior |
| "Results concern $n\ge2\lvert\mathcal C\rvert$" | §1, l.103–105; Lemma F2(a), l.189–190 | $K=k$, so every subset of $\mathcal C$ is a model |
| (a) $Ey^2<\infty$, $E\|x_{\mathcal C}\|^2<\infty$ | §1, l.81–82; Lemma M0(a), (e), l.134–150; Lemma F2, l.197–201; §6 Step 1, l.293–295 | the risks and the log score are finite; integrability for the strong law; $E_x\Delta^2<\infty$ without truncation |
| (a) $\operatorname{Var}(x_{\mathcal C})$ nonsingular | Lemma M0(a), l.134–137 (uniqueness; $\Gamma_S\succ0$), M0(d), l.143–145 (risk gap), M0(e), l.131–132 (distinct parameters, distinct laws); Lemma F2(a), l.202–206 (sample Gram floor; hence Lemma F1); F2(c), l.211; §6 Step 3, l.318–320; §7 Step 1, l.341–344 ($\lambda_{\min}(\Gamma)>0$) | the target and its support are unique; the gap $\eta_S>0$ in (ii); bounded ridge and determinant corrections; spread of the coefficients in (i); the gain bound in (iii) |
| (a) $\sigma^2_{\mathcal C}>0$ | Lemma M0(a), l.125 ($1-\rho^2_{\mathcal C}>0$, $\tau^2>0$), M0(e), l.146–150; §5, l.255–256 (limit of the ratio); §6 Step 1, l.282, and Step 2, l.306–308; §7 Step 2, l.355–357 | $f_0$ is in the working family; the residual ratios have positive limits; $y$ is eventually non-constant |
| (b) $E(x_j^2\varepsilon^2_{\mathcal C})<\infty$ | Lemma L, l.222–233, only; consumed in §7 Step 1, (7.1), l.343–344 | finite variance of the scores, for the LIL; exclusion in (iii) |

Every part of A8 is used. (b) is used in (iii) only; without it the score sums are $o(n)$ by the strong law, which
does not beat $\tfrac d2\log n$ ([PM] l.367–368), and §3.5 shows that the conclusion itself can fail.

Classical theorems consumed: Kolmogorov's strong law (Lemma F2) and the Hartman–Wintner law of the iterated logarithm
(Lemma L); locators in §6. Checked deterministic lemmas consumed: the closed form and the spectral lemma (L-SCORE,
[PM] §0a), L-HELL, L-POST item 2. The manuscript sections on this branch (`Docs/Writing/manuscript/sections/`) contain
no proof of Theorem 3 or Corollary 2 (searched); the proof of record is [PM].

### 3.3 Corollary 2

**Reduction** ([PM] §8.1, Lemma R-M1, l.378–412). Under **A9′** the candidate data are i.i.d. with
$y=\alpha_{\mathcal C}+x_{\mathcal C}^\top\beta^{\mathcal C}+\varepsilon_{\mathcal C}$, $\varepsilon_{\mathcal C}\sim N(0,\sigma^2_{\mathcal C})$
independent of $x_{\mathcal C}$: this is A1 for the candidate problem (a). Its truth is $f_0$, its support
$S_0^{\mathcal C}$, its standardised effects $b^{\mathcal C}_j$ (b); nonsingular $\operatorname{Var}(x_{\mathcal C})$ (in A9′) is
what makes $\beta^{\mathcal C}$, hence $S_0^{\mathcal C}$ and the centre of the size clause, unique. **A10** is A2 with
$s=s_{\mathcal C}$, and $2\le|\mathcal C|\le n^A$ (**A3**, candidate form) is A3 (c). The posterior
$\Pi(\cdot\mid D_n^{\mathcal C})$ is, data set by data set, the posterior of this problem, with the same convention for
other data sets; every quantity in the conclusions is a function of $D_n^{\mathcal C}$ alone, so each probability is a
probability under the law of the candidate data (d).

**(i)** The candidate problem satisfies A1–A3, and the candidate **A4–A6** are assumed. Theorem 1 ([T1] §1.2, with the
size clause) applied to it, verbatim, is display (2) ([PM] §8.2(i), l.416–419, read with the new statement of
Theorem 1; [T1] §3.4). Inside Theorem 1, A4 gives the probability of the design event, A5 the Gram floor and the
non-degeneracy condition (rate and size clause), A6 the energy and coefficient cost ([T1] §3.3).

**(ii)** With $1\le|S_0^{\mathcal C}|\le s_{\mathcal C}$, the candidate **A7′(a)** and $C_\beta>C_{\rm sel}(s_{\mathcal C},A)$,
Theorem 2(a) applied verbatim gives (a); with the candidate **A7′(b)**, Theorem 2(b) gives (b) ([PM] §8.2(ii),
l.420–425). Inside Theorem 2: A4 for the design event, A5 for the weak-window floor, A6 with A7′(a) for the bound on
the effects, A7′(a) for the strong-window floor, A7′(b) for the sample beta-min ([T2] §3, l.147–151).
*The one added line (C2-3).* [PM] did not consume the expectation form (its §0a, row "Thm S", says so). It transfers
by (d): the loss $1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})$, set to 1 on data sets without a defined posterior, is a
function of the candidate data alone, so its $E^*$ is its expectation under the law of the candidate data, which is a
law sequence in the class of Theorem 2(b). The bound $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\ge1-2C_Er_n$ is part
of the same conclusion (in Theorem 2: Markov's inequality at $\tfrac12$ and L-POST item 2).

**Interfaces** ([PM] §8.3, l.434–437), now read on the signed texts. (I-1) Theorem 1 and Theorem 2 hold for every
sequence of laws that satisfies their hypotheses, with $p$ and the law depending on $n$ ([T1] §1.1, [T2] §1.1, "Data").
(I-2) Their posterior is defined from the design that is fed in, with its raw number of columns, and uses no property
of predictors outside it (same places, "Posterior"). (I-3) Constants and thresholds are those of the candidate
problem: $s_{\mathcal C}$ for $s$, $|\mathcal C|$ for $p$, the candidate $n_c$ and $n_\beta$.

**Where each assumption is used in Corollary 2.**

| Assumption | Where | For what |
|---|---|---|
| A9′: i.i.d. pairs, $\mathcal C$ fixed before the data | Lemma R-M1(a), (d) | the candidate problem is an i.i.d. sampling problem with a deterministic design set |
| A9′: residual $N(0,\sigma^2_{\mathcal C})$, independent of $x_{\mathcal C}$, $\sigma^2_{\mathcal C}>0$ | Lemma R-M1(a), (b) | candidate A1: the hypothesis of Theorems 1 and 2 that carries their Gaussian-likelihood steps |
| A9′: $\operatorname{Var}(x_{\mathcal C})$ nonsingular | Lemma R-M1(b); [T1] §3.4 | uniqueness of $\beta^{\mathcal C}$, $S_0^{\mathcal C}$, $b^{\mathcal C}_j$ |
| A10 | Lemma R-M1(c) | candidate A2; $s_{\mathcal C}$ in every constant |
| A3 (cand.) | Lemma R-M1(c) | candidate A3 |
| A4, A5, A6 (cand.) | hypotheses of Theorem 1 ((i)) and of Theorem 2 ((ii)); used inside them ([T1] §3.3; [T2] §3) | design event; Gram floors; energy bounds |
| A7′(a) (cand.) | hypothesis of Theorem 2(a), (b) | strong-window floor; with A6, bounded effects |
| A7′(b) (cand.) | hypothesis of Theorem 2(b); its threshold defines $J^{\mathcal C}_n$ in (a) | exact selection |

Every assumption is used. Corollary 2 introduces no new lemma.

### 3.4 What phase 2 would write (no mathematics changes)

[PM] is a pinned input of the signed Corollary 3 and is not edited. The final file cites [PM] §1–§7 at the pin for
Theorem 3 (or copies them), and writes out the changed lines: the statements (§0); Lemma R-M1 unchanged; §8.2(i) with
display (2); §8.2(ii) with the signed Theorem 2 and the added line of §3.3; the consumes rows "Thm D", "Thm S"
replaced by Theorem 1 (final) and [T2]; the prose rule T-34 ("Part (i) makes no coefficient or support claim" becomes
"no claim about which candidates or about coefficients", as [T1] O-5 says).

### 3.5 Remark: the moment condition (b) cannot be dropped from (iii) (commentary; not part of the signed statement)

*Claim.* Fix $\gamma\in(2,4)$. Let $\mathcal C=\{1,2\}$; $x_1$ symmetric with $P(|x_1|>t)\sim c\,t^{-\gamma}$ (for
example Student's $t$ with $\gamma$ degrees of freedom); $x_2\sim N(0,1)$; $\xi$ a fair random sign; the three
independent; $y=\xi\,|x_1|$. Then A8(a) holds, $S_0^{\mathcal C}=\emptyset$, $E|x_1\varepsilon_{\mathcal C}|^{a'}<\infty$
for every $a'<\gamma/2$, $E(x_1^2\varepsilon^2_{\mathcal C})=\infty$, and
$\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\to0$ in probability. Parts (i) and (ii) hold for this law; (iii) fails, also
in probability.

*Sketch (phase 2 line-checks it, or the remark is deleted; the statement does not depend on it).*
- *The law.* $Ey=0$, $Ey^2=Ex_1^2<\infty$ ($\gamma>2$). $\operatorname{Cov}(x_1,y)=E[\xi\,x_1|x_1|]=0$ and
  $\operatorname{Cov}(x_2,y)=0$. So $\beta^{\mathcal C}=0$, $\alpha_{\mathcal C}=0$, $\varepsilon_{\mathcal C}=y$,
  $\sigma^2_{\mathcal C}=Ex_1^2>0$, and $\operatorname{Var}(x_{\mathcal C})=\operatorname{diag}(Ex_1^2,1)$ is nonsingular: A8(a)
  holds and the target support is empty. $E(x_1^2\varepsilon^2_{\mathcal C})=Ex_1^4=\infty$ ($\gamma<4$).
- *The score sum is large.* $W_i=x_{i1}y_i=\xi_i\,x_{i1}|x_{i1}|$ are i.i.d., symmetric, with
  $P(|W|>t)=P(|x_1|>\sqrt t)\sim c\,t^{-a}$, $a=\gamma/2\in(1,2)$. So $n^{-1/a}\sum_{i\le n}W_i$ converges in law to a
  symmetric $a$-stable variable $\Lambda$, which has no atom at 0. Let $r$ be the sample correlation of $x_1$ and
  $y$. Since $\sum_i(x_{i1}-\bar x_1)(y_i-\bar y)=\sum_iW_i-n\bar x_1\bar y=\sum_iW_i+O_P(1)$ and
  $\hat s_1^2s_y^2\to(Ex_1^2)^2$,
  $$(n-1)\,r^2\big/n^{4/\gamma-1}\ \Rightarrow\ \Lambda^2/(Ex_1^2)^2,\qquad 4/\gamma-1>0 ,$$
  so $P\{(n-1)r^2\ge3\log n\}\to1$.
- *The posterior odds, exactly.* Almost surely both columns are retained and $y$ is not constant. For the model
  $\{1\}$: $X_1^\top\tilde y=(n-1)r$, $H_{\{1\}}=n^2$, $D_{\{1\}}=n$, $Q_{\{1\}}=(n-1)\{1-(1-1/n)r^2\}$; and
  $D_\emptyset=1$, $Q_\emptyset=n-1$, $w(1)/w(0)=1/3$ ([PM] (1.2), $k=2$). With $2b_0=0.02$ and $\nu\ge n/2$,
  $$\frac{\pi(\{1\})}{\pi(\emptyset)}=\frac13\,n^{-1/2}\Big(1-\frac{(n-1)^2r^2}{n(n-0.98)}\Big)^{-\nu}\ \ge\ \frac13\,n^{-1/2}\exp\Big\{\frac{(n-1)r^2}{3}\Big\}\qquad(n\ge2).$$
  On $\{(n-1)r^2\ge3\log n\}$ this is at least $\sqrt n/3$, so $\Pi(\emptyset\mid D_n^{\mathcal C})\le3/\sqrt n$. ∎

*Reading.* With A8(a) alone a null candidate whose score has a heavy tail is kept: the gain in fit is of order
$n^{4/\gamma-1}$, a power of $n$, against an Occam penalty of $\tfrac12\log n$. The residual here is heteroscedastic
(its size is $|x_1|$); with a residual independent of the candidates (b) is automatic (note 3). The index
$a=\gamma/2$ ranges over $(1,2)$, so no moment condition of order below 2 on the scores is enough. The boundary case
(infinite variance, normal domain of attraction) is open. If the remark is kept, the ledger sentence "its necessity
is not claimed" of L-08(b) stays true: what is shown is that the condition cannot be dropped, not that it is
necessary.

*Local arithmetic check (a few minutes; not a credibility test and not an Empirical-route result).* The exact
four-model posterior was computed from the closed form for $x_1\sim t_\gamma$, 200 data sets per cell (60 at
$n=10^6$). Share of data sets with $\Pi(\emptyset\mid D_n^{\mathcal C})<\tfrac12$ at $n=10^3,10^4,10^5,10^6$: 0.60, 0.78,
0.88, 0.97 for $\gamma=2.5$; 0.55, 0.58, 0.66, 0.93 for $\gamma=3$ (the exponent $4/\gamma-1$ is then $\tfrac13$, so
the drift is slow). Control, same variances but $y$ independent of the candidates: at most 0.005 in every cell, with
median $\Pi(\emptyset\mid D_n^{\mathcal C})$ from 0.970 to 0.999. The script is not in the repository; it can be supplied.

## 4. Downstream

**Corollary 3 ([C3], signed).** Its header marks it REVISIT on "a change to either statement" of Theorem 3 or
Corollary 2. What it consumes, and what happens to it:

| Consumed in [C3] | Change here | Effect |
|---|---|---|
| Theorem 3(i), conclusion only (C.4) | none: (i) is character-identical | none |
| Theorem 3(ii), conclusion only (C.5; Lemma N4(i)) | none | none |
| Theorem 3(iii) (quoted once, F-1) | none | none |
| A8(a), A8(b) (rows) | none: Theorem 3 now quotes the row [C3] already uses | none |
| Lemma D⁺ (C.6): a pinned display of the proof of Theorem 1, "under the hypotheses of Corollary 2(i), with its constants $c_H$, $M_0$ and threshold $n_0(M)$" | Corollary 2(i) becomes that display, with the same hypotheses, constants, threshold and $C_1$ | Lemma D⁺ becomes a conclusion of Corollary 2(i). Edits in [C3], none mathematical, as listed in [T1] O-4: (II-a) cites Corollary 2(i) for $C_1$; C.6 cites Corollary 2(i) in place of the pinned lemma; the header pin line, Part D and F-7 follow |
| Corollary 2(ii)(b), conclusion only (C.7; note 1; Lemma N4(ii)): $1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})=O_P(r_n)$, "read as in [LS] Thm S note 5" | the same sentence, with the same $K_\varepsilon$, $n'_\varepsilon$ and starting indices; the pointer becomes "Corollary 2, meaning of $O_P$" | pointer only |
| "the example of [LS] Cor M1(ii)" (note 3; C.9) | the example moves to note 8 | pointer only |
| O-7 of its phase-1 file ("Expectation form of (II-b). Not proposed, because [LS] Cor M1 does not carry the expectation bound.") | Corollary 2(ii)(b) now carries it | an expectation form of (II-b) becomes available; optional; not required and not proposed here |

So Corollary 3 is REVISIT for citations and pins only, by the rule in its own header; no step of its proof changes.
The pinned files [PM], [PD], [D12] are not edited.

**Theorem 2 + Corollary 1 ([T2], signed).** Nothing changes. Corollary 2 consumes Theorem 2; nothing flows back.
[T2] phase 1, O-11 (does Corollary 2(ii) take the expectation form?) is answered: it takes all conclusions (C2-3).
Theorem 2, note 4, points to "[LS] Cor M1(ii)" as the place of the $\sqrt2$ example; if C2-6 is accepted the place is
note 8 of Corollary 2 (a pointer in a remark outside Theorem 2).

**Theorem 1 ([T1], phase 1 final, not yet signed).** Corollary 2(i) here is [T1] §1.3. If the sign-off changes that
text, it is carried over. Corollary 2(i) can be signed in final form only with or after the final proof of Theorem 1,
its input.

**Corollary 2G ([2G], signed).** Its mathematics is not touched: Part II(i) is stated with "the constants of Thm D",
and Part II(ii) lists its conclusions explicitly. Two sentences refer to Corollary 2 by name: Remark 1 ("Under A9′
the conclusions of Part II are Cor M1") stays true in the sense that they are among the conclusions of Corollary 2;
the plain-English sentence "Corollary 2 holds exactly as stated in three cases" refers to the v1.1 text, and should
read "the conclusions of Corollary 2 as locked at v1.1" once Corollary 2 carries the size clause and the expectation
bound, which Part II does not claim. A wording note for the manager; no REVISIT of substance.

**Theorems 4 and 5.** They do not use Theorem 3 or Corollary 2 (searched in `Dept/t4`, `Dept/t5`).

**Ledger.** Proposed to the judge: L-08 status "passed" (the note "Thm M REVISIT (wording only)" is discharged by
§1.2 and §2.2). No row text, Test or users cell needs to change: the users cells already list "Thm M (any law)" for
L-08 and "Cor M1 (many candidates)" for L-01 … L-07, L-09, L-10. No NEW, no CHANGES, so no theorem is marked REVISIT
through the ledger.

**[LS]** (edited by the manager at the final signature): A8 (the parenthesis in (b)); Thm M (title, plain English,
notes); Cor M1 (item (i), item (ii), the two parentheticals, notes (1)–(2), plain English of (i) and (ii)(b)).

## 5. Open points; unreachable sources

- **O-1 (Theorem 1 not yet signed).** See §4. The clause is copied from `a7782099`.
- **O-2 (form of (ii)(b); for the merge and the judge).** Proposed: all conclusions of the signed Theorem 2(b).
  Alternative: name the v1.1 conclusions only and say that the expectation form is not taken. The proposed form is
  the stronger one and needs one line of proof; the alternative keeps [LS] closer but leaves a corollary of Theorem 2
  weaker than Theorem 2 for no reason.
- **O-3 (placement of the $\sqrt2$ example; wording).** Note 8 (proposed) or the parenthesis inside (ii) as in [LS].
- **O-4 (the remark of §3.5).** Commentary. Phase 2 line-checks it or deletes it. The stable limit theorem it uses
  needs a verified locator (§6, N-4). The boundary case is open.
- **O-5 (available, not proposed: a rate in Theorem 3(iii)).** Under A8(a) and A8(b) the argument of [PM] §7 with the
  central limit theorem in place of the LIL gives $1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})=O_P(n^{-1/2})$: the gain of a
  superset is $O_P(1)$ and the underfitting models are exponentially small on the path. When
  $S_0^{\mathcal C}\ne\mathcal C$ this is the exact order, by the lower bound $1/(1+\sqrt{n+1})$ of Prop. LB ([T2] note 3).
  It is in no checked file; adopting it is a statement change that needs its own phase-1 ruling. The almost-sure
  statement of (iii) would stay as it is.
- **O-6 (phase 2).** As §3.4. If HQ prefers to edit [PM], it re-pins Corollary 3 in the same commit.
- **O-7 (the earlier record of Song and Liang's Corollary 2).** `Dept/cor3/phase1/round1/CITE_VERIFY.md`, item 6(a),
  quotes it as "$\pi(\tilde s\mid D_{ns})\to_p1$" after an ellipsis. Note 1 needs the full display (inclusion,
  "$\tilde s\subset\xi$"); see N-1. For the verifier.
- **O-8 (not covered).** The specification of the $p=10^6$ runs is unread ([C3] O-8), so S-2 covers S1 and S2 only.
- **O-9 (Lean).** Not examined in this draft. [PM] §10 says the LIL is registered in Lean in O-form (a pathwise
  constant); (iii) needs only that.
- **O-10 (nothing disputed).** Nothing found in this round suggests that a statement is false.

**Unreachable sources.**
- H. White (1980). Using least squares to approximate unknown regression functions. *International Economic Review*
  21(1), 149–170. DOI 10.2307/2526245. Named in the Test of L-08(b) as the expected place of the moment condition;
  recorded unreachable in the Corollary 3 run; the row does not depend on it, and nothing here waits for it.
- P. Hartman and A. Wintner (1941). On the law of the iterated logarithm. *American Journal of Mathematics* 63(1),
  169–176. DOI 10.2307/2371287 (as recalled; the verifier confirms it). Likely JSTOR only. A reachable statement of
  the same theorem is given in N-2, so nothing waits for it.

## 6. Literature

Nothing below was verified by this prover. "Record" names the existing verifier record that covers the item; items
N-1 … N-4 are new for this run.

**Items behind the ledger rows used (all recorded as verified; locators as in the ledger Tests).**

| # | Reference | DOI | Row and role | Record |
|---|---|---|---|---|
| 1 | A. Buja, L. Brown, R. Berk, E. George, E. Pitkin, M. Traskin, K. Zhang, L. Zhao (2019). Models as approximations I. *Statist. Sci.* 34(4), 523–544; arXiv:1404.1578v4 | 10.1214/18-STS693 | L-08(a) same form (§3.1–§3.2, (4), p. 6); L-08(b) same object (Proposition 7, (16)–(18), p. 15) | Cor 3 phase 1 R1, item 3 |
| 2 | P. Bühlmann and S. van de Geer (2015). High-dimensional inference in misspecified linear models. *Electron. J. Stat.* 9(1), 1449–1473; arXiv:1503.06426v1 | 10.1214/15-EJS1041 | L-08(a) same form (§3, (5)–(6), p. 3); L-08(b) stronger condition ((A2), p. 4); L-10 same object ((A5)(b), p. 5); L-09 known limits (p. 3) | Cor 3 R1 item 4, R2 V-A2, V-A5b |
| 3 | Q. Song and F. Liang (2015). A split-and-merge Bayesian variable selection approach for ultrahigh dimensional regression. *JRSS B* 77(5), 947–972 | 10.1111/rssb.12095 | L-08(a) same type, not nested (Condition 4, Theorem 4, Corollary 2, p. 957); L-09 supporting; candidate rows as in the ledger | Cor 3 R1 item 6; T2 R1 items 1–2 |
| 4 | M. J. Wainwright (2009). Sharp thresholds for high-dimensional and noisy sparsity recovery using $\ell_1$-constrained quadratic programming (Lasso). *IEEE Trans. Inform. Theory* 55(5), 2183–2202; arXiv:math/0605740v1 | 10.1109/TIT.2009.2016018 | L-09 implied-by (§3, §3.1, p. 8; model only); L-07(a), case $J=\emptyset$ | Cor 3 R1 item 7; T2 R1 item 8 |
| 5 | H. Cramér (1936). Über eine Eigenschaft der normalen Verteilungsfunktion. *Math. Z.* 41, 405–414 | 10.1007/BF01180430 | L-09, the equivalence sentence (Satz 1, p. 406); not a test | Cor 3 R1 item 9 |
| 6 | P. Grünwald and T. van Ommen (2017). Inconsistency of Bayesian inference for misspecified linear models, and a proposal for repairing it. *Bayesian Anal.* 12(4), 1069–1103; arXiv:1412.3730v3 | 10.1214/17-BA1085 | related work, analogy only (note 9) | Cor 3 R1 item 10 |
| 7 | Candidate rows L-03 … L-07, L-10: the items of the ledger Tests (Shin, Bhattacharya and Johnson 2018; Rudelson and Zhou 2013; Vershynin 2018; Zhang and Huang 2008; Bickel, Ritov and Tsybakov 2009; Fan and Lv 2008; Yang, Wainwright and Jordan 2016; Castillo, Schmidt-Hieber and van der Vaart 2015; Rossell 2022; Narisetty and He 2014; Johnson and Rossell 2012) | as in [T1] §6 and the ledger | as in the ledger | T2 phase 1 R1 `CITE_VERIFY.md`; T1 phase 1 R1 `CITE_VERIFY.md`; B1 phase 1 R2, V-L10 |

**New items for the verifier.**

| # | Reference | DOI | What to check | Used for |
|---|---|---|---|---|
| N-1 | Song and Liang (2015), item 3 | 10.1111/rssb.12095 | p. 957. Theorem 4, display (18): Hellinger consistency for the misspecified subset, almost surely, under Condition 4, with the full model (1) Gaussian linear. Corollary 2: the display is $\pi(\tilde{\mathbf s}\subset\xi\mid D^{\mathbf s}_n)\to_p1$, i.e. inclusion of the projected support, in probability; no statement that the posterior probability of the exact projected support tends to one. (The owner's copy was opened by this prover to draft note 1; that is not a verification.) | note 1 (comparison with the literature; not a row test) |
| N-2 | Hartman–Wintner law of the iterated logarithm: for i.i.d. $W_i$ with $EW=0$, $EW^2=\varsigma^2<\infty$, $\limsup_n\sum_{i\le n}W_i/\sqrt{2n\log\log n}=\varsigma$ almost surely. Original: Hartman and Wintner (1941), above. Reachable statement: A. de Acosta (1983). A new proof of the Hartman–Wintner law of the iterated logarithm. *Ann. Probab.* 11(2), 270–276 | 10.1214/aop/1176993596 (as recalled; confirm) | the statement, with exactly these hypotheses (i.i.d., mean zero, finite variance; no higher moment) | proof of (iii), Lemma L; a classical theorem, needed as a verified citation in phase 2 |
| N-3 | Strong law of large numbers for i.i.d. integrable variables. N. Etemadi (1981). An elementary proof of the strong law of large numbers. *Z. Wahrsch. Verw. Gebiete* 55, 119–122 | 10.1007/BF01013465 (as recalled; confirm) | the statement (first moment only) | proof of (i)–(iii), Lemma F2; classical |
| N-4 | Convergence of normalised sums to a stable law for i.i.d. symmetric variables with $P(\lvert W\rvert>t)\sim c\,t^{-a}$, $1<a<2$ (norming $n^{1/a}$, no centring; the limit has a density). W. Feller (1971). *An Introduction to Probability Theory and Its Applications*, Vol. II, 2nd ed., Wiley, §XVII.5; or R. Durrett (2019). *Probability: Theory and Examples*, 5th ed., Cambridge University Press, §3.8 | book; Durrett: 10.1017/9781108591034 | the theorem and its locator (not recalled exactly) | the remark of §3.5 only; needed only if the remark is kept |

No source is needed for a row test that is not already in a verifier record.
