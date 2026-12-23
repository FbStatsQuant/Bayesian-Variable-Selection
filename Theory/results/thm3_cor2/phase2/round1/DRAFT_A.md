# Theorem 3 and Corollary 2 under misspecification — phase 2, round 1, Prover A

## 1. Signed statement

### 1.1 Setting

- **Candidates and data.** $\mathcal C$ is a set of predictors, the candidates; $x_{\mathcal C}$ is the vector of
  candidates, in original units. The candidate data are $D_n^{\mathcal C}=((x_{\mathcal C,i},y_i))_{i\le n}$. $P^*$, $E^*$:
  probability and expectation under the law of the data. A constant is **fixed** if it does not depend on $n$. In
  Theorem 3 the candidate set and the law are fixed. In Corollary 2 the candidate set and the law may vary with $n$.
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
  $P_{x_{\mathcal C}}$, so one may take $\nu=P_{x_{\mathcal C}}\otimes\mathrm{Leb}$, and $d_H(f,f_0)$ compares two Gaussian
  conditional laws of $y$ averaged over $P_{x_{\mathcal C}}$.
- **Rates.** $r_n:=\sqrt{\log n/n}$; $\epsilon_n:=\sqrt{M\log n/n}$ for a level $M\ge1$;
  $t_{n,\mathcal C}:=\sqrt{\log(|\mathcal C|\sqrt n)/n}$.
- **Other data sets.** A data set **has a defined posterior** if its response is non-constant and at least two
  candidates are non-constant in the sample. The others count as failures in every probability: in display (2) the posterior probability inside the bracket is read as 1 on them ([T1] §1.1), and in Corollary 2(ii) the loss $1-\Pi(\cdot\mid D_n^{\mathcal C})$ is set to 1 on them, in every probability and in every expectation ([T2] §1.1). In Theorem 3
  this convention plays no part in the limits: under A8(a), almost surely, for all large $n$ the data set has a defined
  posterior, no candidate is dropped and every subset of $\mathcal C$ is a model ([PM] Lemma F2(a)).
- **Constants of Theorem 2** ([T2] §1.1). $j_0(k):=\lceil(2A+1)k\rceil+1$,
  $C_*(k,A):=2k+3[A\,j_0(k)+k+\log(j_0(k)+1)+1]$, $c_0(s,A):=\max_{1\le k\le s}\max\{4C_*(k,A),32[k(A+1)+2]\}$,
  $C_{\rm sel}(s,A):=4\sqrt{c_0(s,A)}$, $C_q:=2(s(A+2)+4)/\log2$. In Corollary 2 each of them is computed at $s=s_{\mathcal C}$. $C_q$ is used in (i) and (ii), the others in (ii).
- **Thresholds.** A4 and A5 are assumed in the form "for every fixed $c>0$ there is $n_c$"; $n_c$ is a property of the sequence of laws, not of the constants. In Corollary 2(i), $n_0(M)$ depends only on $M$, on $(s_{\mathcal C},A,L,c_\psi,\bar\kappa)$, and on the index $n_{C_qM+1}$ from which the candidate A4 and A5 hold on sets of at most $(C_qM+1)\log n$ candidates ([T1] §1.1, §1.2).
- **Candidate form of an assumption.** "A4–A7′ for the candidate problem" means the assumption with
  $(x_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C},|\mathcal C|,S_0^{\mathcal C})$ in place of
  $(x,\beta^*,\sigma_*^2,p,S_0)$. Projected effect: $b^{\mathcal C}_j:=|\beta^{\mathcal C}_j|\operatorname{sd}(x_j)/\sigma_{\mathcal C}$
  (units of $\sigma_{\mathcal C}$, not $\sigma_*$). In A4, $\zeta$ is the vector of the standardised candidates, $\zeta_j:=(x_j-Ex_j)/\operatorname{sd}(x_j)$ for $j\in\mathcal C$, and $w\in\mathbb R^{|\mathcal C|}$.

### 1.2 Theorem 3 (misspecification: fixed candidates, any response law with a finite second moment)

The assumption, in the text of ledger row L-08 (verbatim; table escapes removed):

- **L-08.** **A8 (Fixed candidate dimension).** The pairs $(x_{\mathcal C,i},y_i)$, $i=1,2,\dots$, form **one** i.i.d. sequence of copies of $(x_{\mathcal C},y)$, whose joint law is fixed (it does not depend on $n$); $\mathcal C$ is a fixed set with $2\le|\mathcal C|<\infty$; **(a)** $Ey^2<\infty$, $E\|x_{\mathcal C}\|^2<\infty$, $\operatorname{Var}(x_{\mathcal C})$ is nonsingular and $\sigma^2_{\mathcal C}>0$; **(b)** $E(x_j^2\varepsilon^2_{\mathcal C})<\infty$ for every $j\in\mathcal C$. Results concern $n\ge2|\mathcal C|$. In this range $K=|\mathcal C|$ whenever all candidate columns are retained (v1.0.2, F17).

**Theorem 3.** Assume A8(a). Then, $P^*$-almost surely (one null set for all $\epsilon$):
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

### 1.3 Corollary 2 (many candidates: omitted predictors, high dimension)

Let $\mathcal C=\mathcal C_n$ be fixed before the data are seen, with $2\le|\mathcal C|\le n^A$ for a fixed $A\ge1$.
Assume A9′ and A10, and A4–A6 for the candidate problem, i.e. with
$(x_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C})$ in place of $(x,\beta^*,\sigma_*^2)$.

**(i) Density and model size** (the signed text of Corollary 2(i): [T1F], Part A §1.3, word for word from "Then" to "only the constants"; [LS] v1.2, Cor M1(i), is the same text with "The" for "Then the", "Thm D" for "Theorem 1" and no equation number). Then the conclusion of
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
  defined posterior, and the statement on the inclusion probabilities is vacuous.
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

*Theorem 3.* Take a fixed set of candidates and independent observations from one fixed joint law of the candidates and the response. The law is arbitrary, provided it has finite second moments, the candidates are not exactly collinear, and the response is not an exact linear function of them. The
response may be discrete, heteroscedastic or nonlinear in the candidates. Then the posterior settles on the best
Gaussian linear approximation built from the candidates. Almost surely, the posterior probability of keeping every
candidate that this approximation uses tends to one. If, in addition, the scores (each candidate times the part of
the response that the approximation leaves unexplained) have finite variance, it selects exactly those candidates.
The limit is the best Gaussian linear approximation. It may differ from the true conditional law of the response:
the theorem claims neither recovery of that law nor calibrated uncertainty.

*Corollary 2.* If the measured candidates leave normal noise of constant variance behind (A9′), the candidate problem
is itself a Gaussian linear model, with coefficients $\beta^{\mathcal C}$ and noise variance $\sigma^2_{\mathcal C}$. So
Theorem 1 and Theorem 2 apply to it, each under its own hypotheses, and nothing more is claimed.
(i) Under A10 and the candidate A3–A6, the conclusion of Theorem 1 holds for the candidate problem: the fitted law of $(x_{\mathcal C},y)$ is within $\sqrt{M\log n/n}$ of $f_0$, the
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

*What the signature covers (judge, round 1).* The signed statement is §1.1–§1.4 and notes 1–9. Notes 10–12 and §3.5 are commentary: phase 2 may correct, complete or delete them, and that is not a statement change. No signed sentence relies on them.

**Theorem 3.**
1. **Relation to Song and Liang** (2015, §2.3, p. 957; [LS] note (1); record V-1). Their Theorem 4 assumes a Gaussian linear full model; A8 does not. Their Corollary 2 is inclusion in probability: the posterior probability of the models that contain the projected support tends to one in probability. Part (ii) is almost sure. Part (iii) adds exclusion, which they do not prove: a sentence after their Corollary 2 says "if and only if", but no exclusion statement is displayed or proved there.
2. **The moment condition (b)** (replaces [LS] note (2)). In this theorem A8(b) is used in (iii) only, for the
   exclusion of the models that strictly contain $S_0^{\mathcal C}$, through the law of the iterated logarithm. Parts
   (i) and (ii) need second moments only. Elsewhere A8(b) has a second use: Corollary 3 (I-b) needs it for the
   $\sqrt n$ rate of the coefficients; this is why the row no longer says "used only for exact support".
3. **When (b) holds** (from the Test of L-08(b); the first and last items are derived here). Under A8(a) it holds:
   when the residual $\varepsilon_{\mathcal C}$ is independent of the candidates, whatever its law (then
   $E(x_j^2\varepsilon^2_{\mathcal C})=Ex_j^2\,\sigma^2_{\mathcal C}$); when the centred candidates are bounded; when
   $E\|x_{\mathcal C}\|^4<\infty$ and $Ey^4<\infty$ (so for Gaussian candidates with any response that has a fourth
   moment, and for a bounded or binary response with candidates that have fourth moments). A8(b) is used as a sufficient condition for (iii); its necessity is not claimed.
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
8. **The constant.** $C_{\rm sel}(s_{\mathcal C},A)$ is the proof constant of Theorem 2; it is a sufficient constant,
   it is not sharp, and the inequality $C_\beta>C_{\rm sel}$ is strict. The scope note of the ledger on L-07 (Note 2)
   applies as it stands: no simulated or planned cell satisfies the beta-min with a constant above $C_{\rm sel}$.
   (That some lower bound on $C_\beta$ is needed is commentary: note 12.)
9. **Not claimed in Corollary 2:** in (i), which candidates are selected, or anything about individual coefficients
   (that is Corollary 3 (II-a)); in (ii)(a), exclusion of the other candidates, and an expectation bound; the null
   target $S_0^{\mathcal C}=\emptyset$ in (ii) (it is covered in (i)); a bound uniform over all laws at a single $n$; a
   candidate set chosen from the same data (the data-split remark of [LS] after A9′ stays a remark, not part of the
   corollary); a residual that is not normal or depends on the candidates (Theorem 3 for a fixed law; Corollary 2G).
   Grünwald and van Ommen (2017) is related work, an analogy only ([LS] note (3), unchanged).

**Proof setting (HQ convention, outside the frozen text).** Sampling probabilities may be read as outer probabilities. The events here are Borel, so the bounds agree with ordinary probabilities. This is the common setting convention in `Theory_work/Wave3/HQ_DECISIONS.md`.

## 2. Assumptions and sources

Theorem 3 uses the sampling clause and (a) of **L-08** in all three parts and adds (b) in (iii). Its exact text is in §1.2. Corollary 2 uses **L-09** and **L-10**, which supply **L-01** and **L-02** for the candidate problem, and candidate **L-03–L-06**. Part (ii) adds nonempty projected support and candidate **L-07(a)**. In (ii)(a) the threshold defines an individual strong effect. Only (ii)(b) assumes **L-07(b)** for all nonzero projected effects. All ten ledger rows have passed. The other nine exact-statement cells follow, with the ledger's table escapes removed.

- **L-01.** **A1 (Gaussian linear model).** The pairs $(x_i,y_i)$ are i.i.d. copies of $(x,y)$, and $y=\alpha^*+x^\top\beta^*+\varepsilon$ with $\varepsilon\sim N(0,\sigma_*^2)$ independent of $x$ and $\sigma_*^2>0$. The quantities $\alpha^*,\beta^*,\sigma_*$ and $P_x$ may depend on $n$.

- **L-02.** **A2 (Sparsity).** $s_0\le s$ for a fixed integer $s\ge0$. $s_0$ may vary with $n$ inside $\{0,\dots,s\}$; constants are maxima over this range.

- **L-03.** **A3 (Dimension).** $2\le p\le n^A$ for a fixed $A\ge1$.

- **L-04.** **A4 (Sub-Gaussian predictors).** Every predictor has positive finite variance. There is a fixed $L\ge1$ such that, for every fixed $c>0$, there is $n_c$ with $E\exp(t\,w^\top\zeta)\le\exp\{L^2t^2\operatorname{Var}(w^\top\zeta)/2\}$ for all $n\ge n_c$, every $t\in\mathbb R$ and every $w\in\mathbb R^p$ supported on a set of at most $c\log n$ predictors.

- **L-05.** **A5 (No near-exact collinearity).** There is a fixed $c_\psi>0$ such that, for every fixed $c>0$, there is $n_c$ with $n\,\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge c_\psi$ for all $n\ge n_c$ and every nonempty set $T$ of at most $c\log n$ predictors.

- **L-06.** **A6 (Bounded signal-to-noise ratio).** There is a fixed $\bar\kappa>0$ with $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\,\sigma_*^2$.

- **L-07.** **A7′ (Identifiability and signal), replaces A7.** Put $j_0:=\lceil(2A+1)s_0\rceil+1$. **(a) Small-set floor (anchored at the true model).** $\lambda_{\min}\{\operatorname{Corr}(x_{S_0\cup J})\}\ge\varphi^2$ for every set $J$ of at most $j_0$ predictors outside $S_0$, for a fixed $\varphi\in(0,1]$ (used with $s_0\ge1$, so $S_0\cup J\neq\emptyset$). Sets are subsets of $\{1,\dots,p\}$, so their size is automatically at most $\min\{p,s_0+j_0\}$. **(b) Beta-min.** $\varphi\,b_{\min}\ge C_\beta\sqrt{\log(p\sqrt n)/n}$ for a fixed constant $C_\beta$. The assumption only names $C_\beta$; the quantifier "$C_\beta>C_{\rm sel}(s,A)$" sits in the theorem (Fable memo 1.5). With $\varphi$ inside, $C_{\rm sel}$ depends only on $(s,A)$. The condition may hold only from some index on; $n_\beta$ is the least integer such that (b) holds at every $n\ge n_\beta$ ($n_\beta=1$ if it holds at every $n$; §0, Thm S note 5).

- **L-09.** **A9′ (Gaussian residual given the candidates), replaces A9.** For a candidate set $\mathcal C=\mathcal C_n$ that is fixed before the data are seen, the pairs $(x_{\mathcal C,i},y_i)$ are i.i.d., $\operatorname{Var}(x_{\mathcal C})$ is nonsingular, and the residual $\varepsilon_{\mathcal C}=y-\alpha_{\mathcal C}-x_{\mathcal C}^\top\beta^{\mathcal C}$ is $N(0,\sigma^2_{\mathcal C})$ and independent of the whole vector $x_{\mathcal C}$, with $\sigma^2_{\mathcal C}>0$.

- **L-10.** **A10 (Sparse pseudo-true model).** $|S_0^{\mathcal C}|\le s_{\mathcal C}$ for a fixed integer $s_{\mathcal C}\ge0$.

**Source pins.** Paths are relative to `Theory_work/`. The revisions below identify the actual files used, including signed inputs on main that postdate this worktree's base. Hashes are the first 16 hexadecimal digits of SHA-256 after LF normalisation. [PF] is the frozen phase-1 text, signed by HQ following the phase-1 report at `ebb85a3c`.

| Key | File | Commit | SHA-256 prefix |
|---|---|---|---|
| [PF] | `Dept/t3/phase1/PROPOSAL_FINAL.md` | `8769ef89` | `adebb9eb8ee0307a` |
| [PM] | `Dept/wave2/M/PROOF.md` | `97b9b890` | `92a063a7dd52b1b4` |
| [SC] | `Dept/wave2/shared/L-SCORE.md` | `97b9b890` | `a24fa9fec91f7b1d` |
| [HL] | `Dept/wave2/shared/L-HELL.md` | `97b9b890` | `d37295316eda3ac8` |
| [POST] | `Dept/wave2/shared/L-POST.md` | `97b9b890` | `84debdd57b010baa` |
| [T1F] | `Dept/t1/THM1.md` | `330e884d` | `53242f532df05446` |
| [T1] | `Dept/t1/phase1/PROPOSAL_FINAL.md` | `a7782099` | `de7a9c5f468c73fe` |
| [T2] | `Dept/t2/THM2.md` | `50f6f42c` | `48f6fb49633f1059` |
| [C3] | `Dept/cor3/COR3.md` | `b25e6f15` | `28735f034c7b0bff` |
| [LS] | `Dept/wave1_plan/LOCKED_STATEMENTS.md` | `d7c14db3` | `10a7c7d50a8d9b63` |
| [LED] | `LEDGER.md` | `bf5f9795` | `c6e9d2a409296738` |
| [V] | `Dept/t3/phase1/round1/CITE_VERIFY.md` | `419c0b56` | `507219c69bcfca12` |
| [2G] | `Dept/b1/COR2G.md` | `0e011f81` | `9b6d8c027933ba22` |

## 3. Proof of Theorem 3

Write $k=|\mathcal C|$, $x=x_{\mathcal C}$, $m=Ex$, $\Sigma=\operatorname{Var}(x)$, $\tau_y^2=\operatorname{Var}(y)$, $u=\varepsilon_{\mathcal C}$, $T=S_0^{\mathcal C}$ and $\pi_n(S)=\Pi(S\mid D_n^{\mathcal C})$. All limits in this section use one infinite i.i.d. sequence from the fixed law in A8. We distinguish the raw residual sum of squares, calculated with an intercept, from the working likelihood on empirically standardised data.

### 3.1 Population risk and the fixed-dimensional sample

For $S\subseteq\mathcal C$, put $Z_S=(1,x_S^\top)^\top$ and $\sigma_S^2=\inf_{a,b}E(y-a-x_S^\top b)^2$. A8(a) makes all the cross-moments finite. The quadratic form
$$E(a+x_S^\top b)^2=(a+m_S^\top b)^2+b^\top\Sigma_S b$$
is positive for every nonzero $(a,b)$ since $\Sigma\succ0$. Hence the minimiser is unique, its slope is $\beta^S=\Sigma_S^{-1}\operatorname{Cov}(x_S,y)$ for nonempty $S$, and its intercept is $\alpha_S=Ey-m_S^\top\beta^S$. For $S=\emptyset$ use the intercept $Ey$. In the full candidate model the normal equations give $Eu=0$ and $E(xu)=0$. Zero-padding a submodel minimiser shows
$$\sigma_S^2=\sigma_{\mathcal C}^2\quad\Longleftrightarrow\quad S\supseteq T.$$
In that case its coefficients are the restriction of the full minimiser. Otherwise its risk is strictly larger by uniqueness. In particular $\tau_y^2\ge\sigma_{\mathcal C}^2>0$. The expected Gaussian log score is $-\frac12\log(2\pi v)-E(y-a-x^\top b)^2/(2v)$. For each $v>0$ the unique maximiser over $(a,b)$ is the same least-squares minimiser. The profiled function has derivative $(\sigma_{\mathcal C}^2-v)/(2v^2)$, so $v=\sigma_{\mathcal C}^2$ is its unique maximiser. This proves the target identification in the statement. [PM] §2, Lemma M0.

Let $\Omega_0$ be the intersection of the strong-law events for $x_j,y,x_jx_l,x_jy,y^2$, over the finitely many $j,l$. Integrability and the i.i.d. sampling clause of A8(a) give $P^*(\Omega_0)=1$ by Etemadi, Theorem 1, verified in [V] V-3. On this event the sample means, sample covariances $\widehat\Sigma,\widehat c_{xy}$ and sample variance $s_y^2$ converge to their population values. With $\widehat D=\operatorname{diag}(\hat s_j)$, the standardised Gram matrix $G_{\mathcal C}=X^\top X$ satisfies $G_{\mathcal C}/(n-1)\to\operatorname{Corr}(x)\succ0$. For the raw augmented data matrix $\mathbb Z_S$ with rows $Z_{i,S}^\top$, $n^{-1}\mathbb Z_S^\top\mathbb Z_S\to EZ_SZ_S^\top\succ0$. These facts hold simultaneously for every $S$. Eventually all candidates are retained, the response is nonconstant, $n\ge2k$ and $K=k$. Thus every subset, including $T$, has positive prior and posterior mass. All subsequent calculations on $\Omega_0$ start after this path-dependent index.

Write $\mathrm{RSS}_S=\min_{a,b}\sum_i(y_i-a-x_{i,S}^\top b)^2$. For nonempty $S$ its ratio to $n-1$ is $s_y^2-\widehat c_{Sy}^\top\widehat\Sigma_S^{-1}\widehat c_{Sy}$, and for empty $S$ the ratio is $s_y^2$. It follows that $\mathrm{RSS}_S/(n-1)\to\sigma_S^2$. This is the strong-law content of [PM] §3.2, Lemma F2.

### 3.2 Exact odds and inclusion, part (ii)

Set $G_S=X_S^\top X_S$, $H_S=(n+1)G_S+I$, $D_S=\det(H_S)/\det(G_S+I)$ and
$$Q_S=\|\tilde y\|^2-n\,\tilde y^\top X_SH_S^{-1}X_S^\top\tilde y,\qquad \nu=a_0+n/2,\qquad a_0=b_0=0.01.$$
Use $D_\emptyset=1$, $Q_\emptyset=n-1$. With $w_S=1/\binom{2k-1}{|S|}$ on the all-retained event, the exact formula [SC] (1)(a), or [PM] (1.2), is
$$\frac{\pi_n(S)}{\pi_n(U)}
 =\frac{w_S}{w_U}\left(\frac{D_U}{D_S}\right)^{1/2}
 \left(\frac{2b_0+Q_U}{2b_0+Q_S}\right)^\nu.$$
The prior odds are bounded above and below by positive constants depending on $k$. Each nonzero eigenvalue $\lambda$ of $G_S$ is eventually at least 1, by §3.1 and interlacing. Its determinant factor $((n+1)\lambda+1)/(\lambda+1)$ lies between $(n+1)/2$ and $n+1$. In the residual form, the additional weight on each fitted direction relative to OLS is $(\lambda+1)/((n+1)\lambda+1)\le2/(n+1)$. Since $\|\tilde y\|^2=n-1$ and the columns are centred, we get, simultaneously in $S$,
$$\log D_S=|S|\log(n+1)+O(1),\qquad
0\le Q_S-\mathrm{RSS}_S/s_y^2\le2,\qquad
\frac{2b_0+Q_S}{n-1}\longrightarrow \sigma_S^2/\tau_y^2>0.$$
These also hold for the empty fit ([PM] Lemma F1). For $S\not\supseteq T$, divide the log odds against $\mathcal C$ by $n$. The prior and determinant terms vanish and the limit is $-\tfrac12\log(\sigma_S^2/\sigma_{\mathcal C}^2)<0$. Hence $\pi_n(S)\le\pi_n(S)/\pi_n(\mathcal C)\to0$. Finite summation proves $\Pi(S\supseteq T\mid D_n^{\mathcal C})\to1$ on $\Omega_0$. If $T=\emptyset$ inclusion holds whenever the posterior is defined. [PM] §5.

### 3.3 Density, part (i)

Fix a path in $\Omega_0$ and a model $S\supseteq T$. Conditional on $S$ the raw variance $v=\sigma^2$ has law $\mathrm{IG}(\nu,B_{n,S})$ with $B_{n,S}=s_y^2(b_0+Q_S/2)$ by [SC] (2)(c). We have $B_{n,S}/n\to\sigma_{\mathcal C}^2/2$. The posterior mean $B_{n,S}/(\nu-1)$ tends to $\sigma_{\mathcal C}^2$ and the posterior variance $B_{n,S}^2/[(\nu-1)^2(\nu-2)]$ is $O(n^{-1})$. Both moment formulas hold eventually by integration of the inverse-gamma density. Chebyshev's inequality gives posterior concentration at $\sigma_{\mathcal C}^2$.

For $S\ne\emptyset$, let $Y_c=(y_i-\bar y)_{i\le n}$. By [SC] (2)(c) the raw slope $b_S$ conditional on $S,v$ has mean $n\widehat D_S^{-1}H_S^{-1}X_S^\top Y_c$ and covariance $nv\widehat D_S^{-1}H_S^{-1}\widehat D_S^{-1}$. Conjugating $H_S$ by $\widehat D_S$ gives the mean in the form
$$\frac{n}{n+1}\left(\widehat\Sigma_S+\frac{\widehat D_S^2}{(n+1)(n-1)}\right)^{-1}\widehat c_{Sy}\ \longrightarrow\ \beta^S=\beta^{\mathcal C}_S.$$
The posterior-averaged trace of the covariance is $O(n^{-1})$, since $E[v\mid S,D_n^{\mathcal C}]$ is bounded, $\widehat D_S$ has entries bounded away from zero and $\lambda_{\min}(G_S)$ is of order $n$. Thus for the padded slope $b$, $E[\|b-\beta^{\mathcal C}\|^2\mid S,D_n^{\mathcal C}]\to0$. If $S=\emptyset$ here then $T=\emptyset$ and the slope error is identically zero.

For fresh $x$ write $\Delta(x)=\bar y+(x-\bar x)^\top b-\alpha_{\mathcal C}-x^\top\beta^{\mathcal C}$ and $\delta=b-\beta^{\mathcal C}$. Integrating at fixed draw gives
$$E_x\Delta^2=[(\bar y-Ey)-(\bar x-m)^\top b]^2+\delta^\top\Sigma\delta.$$
The posterior expectation of this quantity tends to zero conditional on $S$: the slope second moment is bounded, the sample means converge, and the slope mean-square error tends to zero. The Gaussian affinity inequality ([HL] §4, or [PM] §6 Step 1) gives
$$d_H^2(f,f_0)\le(v/\sigma_{\mathcal C}^2-1)^2+E_x\Delta^2/(4\sigma_{\mathcal C}^2).$$
Both terms have vanishing posterior expectation. Markov's inequality therefore proves conditional contraction for every $\epsilon>0$. The full tail probability is at most the total mass on $S\not\supseteq T$ plus the sum of conditional tails over the finitely many $S\supseteq T$. The former vanishes by (ii) and each summand by the preceding argument. The event $\Omega_0$ was fixed before the choice of $S$ or $\epsilon$. This proves (i) for all radii on one event. [PM] §6.

### 3.4 Exact support, part (iii)

Add A8(b). Let $Z_i=(1,x_i^\top)^\top$. For each fixed coordinate $j$, the raw scores $Z_{ij}u_i$ are i.i.d. over $i$, centred by the normal equations. The intercept score has finite variance $\sigma_{\mathcal C}^2$ by (a), and each other coordinate has finite variance by (b). Apply the two-sided scalar law of the iterated logarithm of Einmahl and Li (2005), §1 (1.1)–(1.2), p. 1601, verified in [V] V-2(c). A zero-variance coordinate is zero almost surely at every index. Intersecting over the $k+1$ coordinates gives an event $\Omega_1$ of probability one on which
$$\left\|\sum_{i=1}^n Z_i u_i\right\|^2=O(n\log\log n).$$
No independence across coordinates is required. Using raw scores keeps the summands independent across observations.

On $\Omega_0\cap\Omega_1$, fix $S\supsetneq T$ and let $d=|S|-|T|$. Write $u_{1:n}$ for the vector of residuals and $P_S$ for the orthogonal projection onto the columns of $\mathbb Z_S$. The fitted population mean lies in the column space of $\mathbb Z_T$. Nested projections and the Gram limit in §3.1 give
$$0\le\mathrm{RSS}_T-\mathrm{RSS}_S
=u_{1:n}^\top(P_S-P_T)u_{1:n}
\le\frac{\|\mathbb Z_S^\top u_{1:n}\|^2}{\lambda_{\min}(\mathbb Z_S^\top\mathbb Z_S)}
=O(\log\log n).$$
By §3.2, $Q_T-Q_S\le(\mathrm{RSS}_T-\mathrm{RSS}_S)/s_y^2+2$, and $(2b_0+Q_S)/n$ has a positive limit. Hence $\nu\log[(2b_0+Q_T)/(2b_0+Q_S)]$ is bounded above by $O(\log\log n)$ using $\log t\le t-1$. The log odds against $T$ are at most $-\tfrac d2\log(n+1)+O(\log\log n)$, tending to $-\infty$. All strict supersets lose their mass. Together with (ii) this gives $\pi_n(T)\to1$. Once $\pi_n(T)>1/2$, $T$ is the unique mode and each inclusion probability lies on the correct side of $1/2$, since every false membership decision draws its mass from $\{S\ne T\}$. This holds eventually on the same path for all candidates. [PM] §7 and [POST] item 2.

### 3.5 Commentary — a fixed law illustrating the score moment (phase-1 note 10)

Take $2<\gamma<4$, two candidates $x_1\sim t_\gamma$, $x_2\sim N(0,1)$, and a fair sign $\xi$, all mutually independent. Draw independent copies of $(x_1,x_2,y)$ with $y=\xi|x_1|$. Write $\mu_2=Ex_1^2\in(0,\infty)$. Symmetry of the sign gives $Ey=E(x_1y)=E(x_2y)=0$, and the candidate covariance is $\operatorname{diag}(\mu_2,1)$. Thus $T=\emptyset$, $u=y$, $\sigma_{\mathcal C}^2=\mu_2$ and A8(a) holds. The Student density is proportional to $(1+x^2/\gamma)^{-(\gamma+1)/2}$, so $P(|x_1|>t)\sim c t^{-\gamma}$ with $c>0$. The first score $W=x_1y$ has $|W|=x_1^2$ and infinite variance. The second score has variance $Ex_2^2y^2=\mu_2$. Both have finite absolute moments of every order $0<q<\gamma/2$.

Put $a=\gamma/2$. The law of $W$ is symmetric and $P(|W|>t)\sim ct^{-a}$, $1<a<2$. The verified stable-limit result in [V] V-4 gives $n^{-1/a}\sum_i W_i\Rightarrow\Lambda$, a nondegenerate symmetric stable variable. In detail, the tail quantile scale $a_n$ given by $nP(|W|>a_n)\sim1$ satisfies $a_n\sim(cn)^{1/a}$, the truncated centring is zero by symmetry, and the stable limit has a density. Thus $P(\Lambda=0)=0$. For the empirical correlation $r$ of $x_1,y$, finite second moments give $\sqrt n\,\bar x_1,\sqrt n\,\bar y=O_P(1)$ by Chebyshev. So $n\bar x_1\bar y=O_P(1)$, while $\hat s_1^2s_y^2\to\mu_2^2$ almost surely. Substitution in the centred correlation yields
$$\frac{(n-1)r^2}{n^{4/\gamma-1}}
=\frac{n}{n-1}\frac{\{n^{-1/a}(\sum_i W_i-n\bar x_1\bar y)\}^2}{\hat s_1^2s_y^2}
\ \Rightarrow\ \Lambda^2/\mu_2^2.$$
The limit is strictly positive almost surely and $3\log n/n^{4/\gamma-1}\to0$. By first bounding the lower-tail probability at a fixed positive continuity point and then decreasing that point to zero, $P((n-1)r^2\ge3\log n)\to1$.

For $n\ge4$ both columns and the response are sample-nonconstant almost surely by continuity, and $K=2$. In §3.2 the singleton has Gram $n-1$, $H=n^2$, $D=n$, $X_1^\top\tilde y=(n-1)r$ and $Q=(n-1)(1-(1-1/n)r^2)$. The null has $D=1$, $Q=n-1$, and the prior odds are $1/3$. Therefore, with $h=(n-1)^2 r^2/[n(n-0.98)]\in[0,1)$,
$$\frac{\pi_n(\{1\})}{\pi_n(\emptyset)}
=\frac1{3\sqrt n}(1-h)^{-\nu}
\ge\frac1{3\sqrt n}\exp\!\left(\frac{(n-1)r^2}{3}\right).$$
Indeed $-\log(1-h)\ge h$, $\nu\ge n/2$ and $(n-1)/[2(n-0.98)]\ge1/3$ for $n\ge4$. With probability tending to one the odds are at least $\sqrt n/3$, implying $\pi_n(\emptyset)\le3/\sqrt n$. Hence $\pi_n(T)\to0$ in probability for this fixed law. For any proposed positive score moment order $q<2$, choose $\gamma$ with $\max\{2,2q\}<\gamma<4$. That moment alone, even with (a), cannot ensure the conclusion of (iii) for all laws. This example is outside the signed statement and uses no numerical evidence.

## 4. Proof of Corollary 2

### 4.1 Density and model size, part (i)

Invoke the signed Corollary 2(i) in [T1F], Part A §1.3, proved in Part C §C.7, and recorded as Cor M1(i) in [LS] v1.2. Its candidate set is fixed before sampling, its dimension obeys $2\le|\mathcal C|\le n^A$, and its hypotheses are A9′, A10 and candidate A4–A6. Its posterior, target $f_0$, and event of undefined posterior are precisely those of §1.1. Its conclusion is the single posterior probability in display (2), with the same sampling bound, constants and threshold. In particular it centres the size threshold at $|S_0^{\mathcal C}|$ and allows $C_1$ to depend only on $(s_{\mathcal C},A,c_\psi,\bar\kappa)$. This proves (i) directly.

### 4.2 Candidate reduction and strong effects, part (ii)(a)

For a fixed $n$ put $p'=|\mathcal C_n|$, $x'=x_{\mathcal C_n}$, $(\alpha',\beta',\sigma')=(\alpha_{\mathcal C},\beta^{\mathcal C},\sigma_{\mathcal C})$ and $T=\operatorname{supp}\beta'$. The i.i.d. clause and residual independence in L-09 give $y=\alpha'+x'^\top\beta'+u$ with $u\sim N(0,\sigma'^2)$ independent of $x'$. Its full candidate covariance is nonsingular, so these projection parameters and $T$ are well defined. Thus the candidate data satisfy L-01. L-10 is exactly L-02, $|T|\le s_{\mathcal C}$. L-03 is the assumed bound on $p'$. L-04–L-06 are already in candidate units. Part (ii) assumes $1\le|T|$ and the anchored L-07(a) floor on $T$ with at most $j_0(|T|)$ other candidates. At each row the population standardised effects are $b_j^{\mathcal C}=|\beta'_j|\operatorname{sd}(x'_j)/\sigma'$. All substitutions are those of [PM] §8.1, Lemma R-M1, and apply even when the row law changes with $n$.

Theorem 2 on this instance sees exactly the same $D_n^{\mathcal C}$ as the method in §1.1, including the test for constant columns and response, the cap, model prior and standardisation. Its strong set is therefore the deterministic $J_n^{\mathcal C}$ of §1.3. For the fixed $C_\beta>C_{\rm sel}(s_{\mathcal C},A)$, [T2] §1.2(a) yields
$$1-\Pi(S\supseteq J_n^{\mathcal C}\mid D_n^{\mathcal C})=O_P(r_n).$$
Each omission of a particular $j\in J_n^{\mathcal C}$ is contained in $\{S\not\supseteq J_n^{\mathcal C}\}$, giving the stated maximum PIP error on defined data. For empty $J_n^{\mathcal C}$ inclusion has posterior probability one there. The probability bound in the meaning of $O_P$ is [T2] §1.2 with the candidate constants and $n\ge\max\{n_{C_q+1},n'_\varepsilon\}$. Defining this strong set does not impose a beta-min bound on the other coordinates.

### 4.3 Exact selection and its expectation, part (ii)(b)

Add L-07(b) with that same $C_\beta$. For all $n\ge n_\beta$, $J_n^{\mathcal C}=T$. The hypotheses of [T2] §1.2(b) hold for the candidate instance. Its in-probability conclusion gives $1-\Pi(T\mid D_n^{\mathcal C})=O_P(r_n)$, with the maximum of $n_{C_q+1}, n_\beta,n'_\varepsilon$ as starting index. For any defined posterior and any candidate $j$ the mass of the event $\{\mathbf1_{\{j\in S\}}\ne\mathbf1_{\{j\in T\}}\}$ is bounded by $1-\Pi(T\mid D_n^{\mathcal C})$. This proves the deterministic PIP inequality, also for a candidate dropped on that data set.

**Expectation transfer (O-11).** Let $P_n'$ be the joint law of the $n$ observed candidate pairs under $P^*$. On candidate data $d$ define $L_n(d)=1-\Pi(T\mid d)$ when the posterior is defined and $L_n(d)=1$ otherwise. The target $T$ is fixed by the row law. Both the exceptional-data test and the posterior in $L_n$ use only $d$. Therefore $L_n(D_n^{\mathcal C})$ is a bounded function of the candidate data alone, and its mean is under a law in Theorem 2(b)'s class:
$$E^* L_n(D_n^{\mathcal C})=\int L_n(d)\,P_n'(dd)\ \le\ C_E r_n,
\qquad n\ge\max\{n_{C_q+1},n_\beta,n_E\}.$$
The inequality is the signed expectation bound [T2] §1.2(b), proved in Part D (D.1), after the candidate substitution. The constants $C_E,n_E$ depend only on $(s_{\mathcal C},A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$, and the two sequence indices are the candidate ones. This equality includes the mass of every exceptional data set.

If $L_n<1/2$, the posterior is defined and $\Pi(T\mid d)>1/2$. Thus $T$ is its unique mode and the deterministic PIP inequality puts each candidate on the correct side of $1/2$. Markov's inequality now gives
$$P^*(\mathrm{HPM}=\mathrm{MPM}=T)\ge1-P^*(L_n\ge1/2)\ge1-2C_Er_n$$
on exactly the same range of $n$. This completes both parts with the signed constants. The posterior model-size conclusion of (i) bounds the number of candidates. Claims about their identities in this corollary come from (ii).

## 5. Checks

### 5.1 Signed notes and comments

- **Notes 1–2.** The comparison with Song and Liang (2015), §2.3, is the checked reading [V] V-1. Within Theorem 3, (a) gives the probability-one event for density and inclusion. Condition (b) first enters at the score LIL in §3.4. The separate coefficient-rate use is the signed [C3], (I-b), §C.5.
- **Note 3.** Under (a), independence of $u,x$ gives $E(x_j^2u^2)=Ex_j^2\,Eu^2$. If $|x_j-Ex_j|\le C$, then $E(x_j^2u^2)\le(C+|Ex_j|)^2Eu^2$. Under fourth moments of $x,y$, the affine residual has finite fourth moment, so Cauchy–Schwarz gives $E(x_j^2u^2)\le(Ex_j^4\,Eu^4)^{1/2}<\infty$. Each argument is sufficient for (b).
- **Notes 4–5.** If the divergence to one working law is finite, its log density ratio to any other working law is integrable under the truth by (a), and differences of those divergences are differences of expected log scores, with opposite sign. Hence their minimiser is $f_0$. In the Bernoulli example the working laws put mass zero on $\{0,1\}$, whereas the true response puts mass one there. All the divergences from the truth are infinite, but the optimal slope is zero, intercept $1/2$ and variance $1/4$ by §3.1. Under singular covariance a nonzero vector in its kernel gives a constant linear combination a.s.; changing the slope along that vector and offsetting the intercept preserves the predictor. Scope references in note 5 are to the separately signed [C3] and [2G].
- **Notes 6–7.** For a full A1 model, write the signal as $g=x^\top\beta^*$ and project it with intercept onto the candidates. The independent noise has zero projection. Orthogonality gives $\operatorname{Var}(x_{\mathcal C}^\top\beta^{\mathcal C})\le\operatorname{Var}(g)$ and $\sigma_{\mathcal C}^2=\sigma_*^2+E(g-\operatorname{proj}_{\mathcal C}g)^2\ge\sigma_*^2$, preserving the A6 constant. Sparse directions supported on the candidates are also sparse full-design directions, so A4–A5 restrict with the same windows and thresholds. The projected coefficient equals the sum of the original candidate coefficient and the slope of the projected omitted signal. Thus the anchor, support and noise units in A7′ must be evaluated anew, and proxies and cancellations have precisely the interpretation given in §1.4 ([PM] Lemma R-M1(e)). For example, with one omitted active predictor, common variance one and common positive correlation $\rho<1$, the candidate covariance multiplied by the all-ones vector is $(1+(p'-1)\rho)\mathbf1$. Regressing the omitted predictor on the candidates therefore gives slope $\rho\mathbf1/(1+(p'-1)\rho)$, dense in the candidates despite full sparsity one. This proves the claim about A10.
- **Notes 8–9.** The source of the strict sufficient multiplier and the scope of the selection statements are [T2] §1.2 and §1.4. The comparison with the tabulated effects is ledger Note 2 and [PF] §2.4 S-2. The statement concerns the effects of the projected candidate law. The record of the related-work analogy is [PF] §6 Part A. The split-sample observation in §1.5 is outside the hypotheses proved here.
- **Commentary, notes 10–11.** Section 3.5 proves the heavy-score example without simulation figures. For one fixed law and one fixed finite candidate set of size at least two, A9′ gives finite candidate second moments by its covariance requirement, and a positive-variance independent normal residual. The linear response representation then gives $Ey^2<\infty$ and $E(x_j^2u^2)=Ex_j^2\,\sigma_{\mathcal C}^2$. Thus the fixed-law theorem applies with (a) and (b).
- **Commentary, note 12.** For two independent standard normal candidates with independent unit normal noise and slope vector $(C_\beta\sqrt{\log(2\sqrt n)/n},0)$, $0<C_\beta<\sqrt2$, Proposition SH of signed [C3] §C.9 proves $\Pi(1\in S\mid D_n)\to0$ in probability by direct calculation. Since the target is $\{1\}$ and $\Pi(\{1\}\mid D_n)\le\Pi(1\in S\mid D_n)$, its exact model mass tends to zero. This citation establishes only the separate example in note 12.

### 5.2 Boundary cases

| Case | Check |
|---|---|
| Two candidates | Under A8(a), eventually both are retained and $n\ge4$, so the null, both singleton models and the full pair are admissible. In the high-dimensional corollary $p'=2$ is allowed at every sufficiently large row, with threshold $\sqrt{\log(2\sqrt n)/n}$. Early preprocessing failures are counted as specified. |
| Empty projected support | In Theorem 3(ii) every model is a superset of the target. For density the null has no slope parameter, and the variance calculation still applies. With (b) every nonempty model loses to the null. Corollary 2(i) centres the size cutoff at zero, including $s_{\mathcal C}=0$. Part (ii) requires positive target size. |
| Full projected support or an empty strong set | For $T=\mathcal C$ there are no strict supersets. For $T\ne\emptyset$ but $J_n^{\mathcal C}=\emptyset$, (ii)(a) is automatic on defined posteriors. These are distinct boundary cases. |
| No left-out predictors | The candidate posterior is the full-data posterior. When the full model satisfies A1 and has nonsingular covariance, the projection equals the full coefficient and variance, A9′ holds, and the signed well-specified inputs apply under their other hypotheses. For arbitrary fixed laws Theorem 3 still targets the best Gaussian linear law. |
| Small $p$ or $p$ smaller than a proof window | Every index set is a subset of the actual candidates, so oversized windows contain precisely the available sets. Candidate counting and the cap use the actual dimension. No divergence of $p'$ is needed, and $\log(p'\sqrt n)$ retains its $\tfrac12\log n$ term even for fixed $p'$. |
| Dropped column or constant response | Finite-dimensional degeneracies disappear eventually on $\Omega_0$. In Corollary 2 the signed inputs count undefined data as failures. A dropped candidate has inclusion probability zero on a defined posterior. If it belongs to the target, the exact-selection loss is one. |

### 5.3 Alignment with the signed inputs

The signed text is copied from [PF] §§1.1–1.5 through note 9. The proof of (i) of Corollary 2 uses the signed candidate result directly, preserving the disjunction inside a single posterior probability and the strict inequalities in display (2). For (ii)(b), §4.3 supplies the expectation transfer absent from [PM] §8.2. The factor two in the HPM/MPM error rate comes from the threshold $1/2$ with strict majority. No additional assumption or sharper rate is needed.

## Lemma status

| Step | Status and source |
|---|---|
| Unique projection, risk gap and log-score maximiser | Proved in §3.1; [PM] §2, Lemma M0. |
| Simultaneous moment and Gram limits, retention and finite cap | Proved in §3.1 using Etemadi, Theorem 1, [V] V-3; [PM] Lemma F2. |
| Exact posterior odds and conditional draw laws | Exact pinned input [SC] (1)(a) and (2)(c); applied in §§3.2–3.3. |
| Determinant and residual bounds; elimination of underfits | Proved in §3.2; [PM] Lemma F1 and §5. |
| Gaussian Hellinger comparison | Exact pinned input [HL] §4 in its working-law form of [PM] §6 Step 1. Posterior coefficient, intercept and variance estimates proved in §3.3. |
| Raw-score LIL and exclusion of strict supersets | Scalar theorem from [V] V-2(c); finite-dimensional reduction and posterior-odds comparison proved in §3.4, as in [PM] Lemma L and §7. |
| PIP, HPM and MPM consequences | Finite-support inequalities proved in §§3.4 and 4.2–4.3; [POST] item 2. |
| Corollary 2(i) | Signed input [T1F], Part A §1.3 and Part C §C.7; statement [LS] v1.2, Cor M1(i). |
| Candidate reduction and inheritance | [PM] Lemma R-M1(a)–(e); data-law substitution and variance inequalities in §§4.2 and 5.1. |
| Corollary 2(ii) | Signed input [T2] §1.2 and Part D (D.1), with the exceptional-set loss and its expectation transferred in §4.3. |
| Commentary on a heavy score | Proved in §3.5 using [V] V-4 for the stable limit and its density. |
| Small-signal example | Exact signed input [C3] §C.9, Proposition SH; deduction for exact model mass in §5.1, note 12. |

## Open points

No change to the phase-1 statement or hypotheses is requested. This round-1 proof is ready for independent review. The numerical illustration formerly accompanying the heavy-score example has been omitted. The separate question of which infinite-variance laws might still yield exact support does not enter the proof. Phase-2 signature and the ensuing updates to the lock and downstream references remain with HQ.

## Citations used

The external proof inputs below are the items already checked in [V]. Internal theorem and lemma pins are listed in §2.

- N. Etemadi (1981), “An elementary proof of the strong law of large numbers,” *Z. Wahrscheinlichkeitstheorie verw. Gebiete* 55, 119–122, Theorem 1, p. 119. Pairwise independence suffices there; the raw i.i.d. data here supply it. [V] V-3. [DOI](https://doi.org/10.1007/BF01013465)
- U. Einmahl and D. Li (2005), “Some results on two-sided LIL behavior,” *Ann. Probab.* 33, 1601–1624, §1 (1.1)–(1.2), p. 1601. This is the verified statement of the Hartman–Wintner LIL used in §3.4. [V] V-2(c). [DOI](https://doi.org/10.1214/009117905000000198)
- W. Feller (1971), *An Introduction to Probability Theory and Its Applications*, Vol. II, 2nd ed., Wiley, §XVII.5, Corollary 2 (p. 578) and Theorem 3(ii) (p. 580), and §XVII.6 (p. 582, density); R. Durrett (2019), *Probability: Theory and Examples*, 5th ed., Theorem 3.8.2, p. 186 (tail quantile and normalisation). Used only for the commentary in §3.5. [V] V-4. [Durrett DOI](https://doi.org/10.1017/9781108591034)
- Q. Song and F. Liang (2015), *JRSS B* 77, 947–972, §2.3, Condition 4, Theorem 4 and Corollary 2, p. 957. Signed note 1 uses the inclusion-in-probability comparison from [V] V-1. The assumption-credibility references in [PF] §6 Part A and the ledger retain their phase-1 roles. [DOI](https://doi.org/10.1111/rssb.12095)

## 7. Delta for the Lean Department

For planning only. No Lean work was done and nothing below was compiled. Lean is held by the owner's gate; this delta goes to the Lean Department with that of Theorem 1 (`Dept/t1/THM1.md`, Part I) when Lean is reopened.

**L3-Δ0. Baseline.** `lean/thm1` at `721cbf6f`: `Lean/SmcBvs/Assumptions/Basic.lean` has predicates for A1–A6 only. There is no predicate for A8, A9′ or A10 and no declaration for Theorem 3 or Corollary 2; `Lean/*.md` names neither. So nothing compiled depends on either statement. The Lean rows of [PM] §10 are a plan of Wave 2, not code: Lemma L at tier 3 on the named axiom P6 (Hartman–Wintner, one-sided, registered in O-form), and "§8 Cor M1: as Thm D / Thm S (Thm S Step 6, the note (7) form, is not consumed)".

**L3-Δ1. Theorem 3: no formal change.** (i)–(iii) are unchanged. The hypotheses keep their shape: the sampling clause and (a) for (i)–(iii), and (b) as a separate added premise of (iii). The conclusions hold almost surely, with one null set for all $\epsilon$. The parenthesis deleted from A8(b) has no formal content. The title, the plain-English text and the notes are wording. P6 in O-form is enough for (iii).

**L3-Δ2. Corollary 2(i).** As [T1] L-Δ5: one more witness $C_1>0$; the draw event becomes $d_H(f,f_0)>\epsilon_n\ \lor\ |S|>|S_0^{\mathcal C}|+C_1M$ inside the one posterior probability, centred at the actual projected size of the candidate instance; hypotheses, $c_H$, $M_0$ and $n_0(M)$ unchanged. The sentence that $C_1$ is free of $L$ carries the caveat of [T1] L-Δ2.

**L3-Δ3. Corollary 2(ii)(a).** The conclusion of Theorem 2(a) for the candidate instance; no change in content. The case $J^{\mathcal C}_n=\emptyset$ is now explicit: the posterior probability is 1 on every data set with a defined posterior (set inclusion).

**L3-Δ4. Corollary 2(ii)(b) (judge, J-1).** Kept: the $O_P(r_n)$ bound and the PIP inequality. New against [LS] v1.1: two more witnesses $C_E$ and $n_E$, depending only on $(s_{\mathcal C},A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$ and chosen before the sequence of laws. For every $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$ (candidate indices): $E^*\{1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\}\le C_Er_n$, with the loss equal to 1 on data sets without a defined posterior, and $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\ge1-2C_Er_n$ in place of the limit. So the plan row of [PM] §10 for Cor M1 changes: the candidate instance also consumes the expectation form of Theorem 2 (Thm S Step 6).

**L3-Δ5. The old statements are consequences of the new ones.** (i): the old draw event is contained in the new one, and the posterior probability is monotone in the event. (ii)(b): $2C_Er_n\to0$ gives $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\to1$. A caller of the v1.1 forms is not affected.

**L3-Δ6. Wording only (no formal content).** The setting of §1.1 written out; the convention for data sets without a defined posterior, which is that of Theorems 1 and 2; the notes of §1.5; the plain-English text.

*Confirmation of L3-Δ0 (both provers, round 2, 2026-12-06; asked by the ruling).* Prover-F checked the Lean
worktree (`BVS-wt/LEAN`): branch `lean/thm1`, head `721cbf6f`, clean working tree; the tree has not moved.
`Lean/SmcBvs/Assumptions/Basic.lean` defines `GaussianLinearModel`, `Sparsity`, `Dimension`, `SubGaussian`,
`NoNearCollinearity` and `BoundedSNR` (A1–A6) and no other assumption. A search of `Lean/SmcBvs` and of `Lean/*.md`
for A8, A9, A10, Thm M, Cor M1, Theorem 3, Corollary 2, "misspec" and "candidate" finds nothing. [PM] §10, l.487
and l.491, read as L3-Δ0 quotes them. The Lean delta of Theorem 1 is Part I of [T1F]. Prover-A's draft records the
same result ("The current Lean checkout confirms the baseline at `721cbf6f`"). Nothing in L3-Δ0 needs a
correction.
