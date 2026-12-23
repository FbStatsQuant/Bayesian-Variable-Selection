# Theorem 1 and Corollary 2(i) — phase 2, round 1, Prover A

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
| A9′ Gaussian residual given the candidates | uses L-09 | Corollary 2(i) (supplies candidate A1). A9′, nonsingular $\operatorname{Var}(x_{\mathcal C})$: makes $\beta^{\mathcal C}$ unique, so it defines $S_0^{\mathcal C}$, the centre of the size clause of (2) | passed |
| A10 Sparse pseudo-true model | uses L-10 | Corollary 2(i) (supplies candidate A2) | passed |

No NEW row. No CHANGES. The size clause needs no hypothesis beyond those of the old statement. The setting of §1.1
(the working model, the map to original units, the convention for other data sets) defines the object and the
probability being bounded; it is not an assumption. The proof events and $C_1$ are derived. Rows L-07 (selection),
L-08 (fixed candidate law) and L-11 onward are not used.

"Candidate form" means the row read for $(x_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C})$. Candidate A4 and A5
follow from the full-design A4 and A5 by restriction, and candidate A6 from the full-model A1 and A6 with the same
$\bar\kappa$ ([PM] Lemma R-M1(e)); in Corollary 2(i) they are stated as hypotheses, as in [LS].

### 2.2 Text of the rows (verbatim from `LEDGER.md`, main `fb594821`)

- **L-01.** **A1 (Gaussian linear model).** The pairs $(x_i,y_i)$ are i.i.d. copies of $(x,y)$, and $y=\alpha^*+x^\top\beta^*+\varepsilon$ with $\varepsilon\sim N(0,\sigma_*^2)$ independent of $x$ and $\sigma_*^2>0$. The quantities $\alpha^*,\beta^*,\sigma_*$ and $P_x$ may depend on $n$.
- **L-02.** **A2 (Sparsity).** $s_0\le s$ for a fixed integer $s\ge0$. $s_0$ may vary with $n$ inside $\{0,\dots,s\}$; constants are maxima over this range.
- **L-03.** **A3 (Dimension).** $2\le p\le n^A$ for a fixed $A\ge1$.
- **L-04.** **A4 (Sub-Gaussian predictors).** Every predictor has positive finite variance. There is a fixed $L\ge1$ such that, for every fixed $c>0$, there is $n_c$ with $E\exp(t\,w^\top\zeta)\le\exp\{L^2t^2\operatorname{Var}(w^\top\zeta)/2\}$ for all $n\ge n_c$, every $t\in\mathbb R$ and every $w\in\mathbb R^p$ supported on a set of at most $c\log n$ predictors.
- **L-05.** **A5 (No near-exact collinearity).** There is a fixed $c_\psi>0$ such that, for every fixed $c>0$, there is $n_c$ with $n\,\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge c_\psi$ for all $n\ge n_c$ and every nonempty set $T$ of at most $c\log n$ predictors.
- **L-06.** **A6 (Bounded signal-to-noise ratio).** There is a fixed $\bar\kappa>0$ with $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\,\sigma_*^2$.
- **L-09.** **A9′ (Gaussian residual given the candidates), replaces A9.** For a candidate set $\mathcal C=\mathcal C_n$ that is fixed before the data are seen, the pairs $(x_{\mathcal C,i},y_i)$ are i.i.d., $\operatorname{Var}(x_{\mathcal C})$ is nonsingular, and the residual $\varepsilon_{\mathcal C}=y-\alpha_{\mathcal C}-x_{\mathcal C}^\top\beta^{\mathcal C}$ is $N(0,\sigma^2_{\mathcal C})$ and independent of the whole vector $x_{\mathcal C}$, with $\sigma^2_{\mathcal C}>0$.
- **L-10.** **A10 (Sparse pseudo-true model).** $|S_0^{\mathcal C}|\le s_{\mathcal C}$ for a fixed integer $s_{\mathcal C}\ge0$.

(Checked by script against the "Exact statement" cells at `fb594821`: L-01 … L-06 and L-09 are character-identical.
In L-10 the ledger writes the two bars as `\|`, the escape for a bar inside a table cell; outside a table they are
written `|`, as in round 1.)

## 3. Proof

Paths in brackets are identified in §7. The signed block above is reproduced from `Dept/t1/phase1/PROPOSAL_FINAL.md`. Its notes 4 and 6 are commentary. The proofs of the two commentary remarks appear in §§3.5–3.6.

### 3.1 The population target, constants and threshold

**Uniqueness in note 5.** At a given $n\ge n_0(M)$ the conditional expectation of $y$ under A1 is $\alpha^*+x^\top\beta^*$. If two affine representations of this same conditional mean have slopes supported on at most $s$ coordinates each, their slope difference $b$ is supported on $T$ of size at most $\min(p,2s)$ and $x_T^\top b_T$ is a.s. constant. Since $2s\le C_q M\log n$ for $n\ge3$, $T$ lies in the A5 window. If $T$ is nonempty, with $D_T=\operatorname{diag}(\operatorname{sd}x_j:j\in T)$,
$$
 0=\operatorname{Var}(x_T^\top b_T)
   \ge (c_\psi/n)\|D_T b_T\|^2 .
$$
A4 gives positive coordinate variances. Hence $b=0$, also immediate if $T$ is empty, and the intercepts agree. This identifies the centre $s_0$ even if the full covariance is singular.

**Master constants.** Use [PD] §§2.1–2.2, 3.1–3.3 and [D12] D.0–D.4. Evaluate the fixed-design bounds at unit noise, $\kappa_0=1/2$, $g_0=c_\psi/8$, $c_D=g_0/(1+g_0)$, $M_E=2\bar\kappa$ and $M_C=M_E/g_0=16\bar\kappa/c_\psi$. These last two quantities are the energy and coefficient bounds, distinct from the posterior level $M$. Take maxima of the radius constant $C$, minimum allowed time coefficient $M_{0\star}$ and starting index $n_{0\star}$ over the actual raw sparsities $0,\ldots,s$, enlarging these constants as in [PD] §2.2. Write the resulting common radius constant as $C_\star\ge1$. [D12] D.4 gives $c_\star=1/2$ and $C'_\star=33$ in every instance. We may use those same values after maximisation. Thus a choice of witnesses is
$$
 c_H=\frac1{4C_\star^2},\qquad
 M_0=\max\{1,C_\star^2 M_{0\star}\},\qquad
 C_1=\frac{33}{C_\star^2}=132c_H>0. \tag{3}
$$
The input tuple for these master constants depends only on $(s,A,c_\psi,\bar\kappa)$, with $a_0=b_0=0.01$ fixed. This constructs $C_1$ independently of $L$. Also $M_{0\star}\ge16$, so this particular choice gives $C_1M\ge528$ at every admissible level. The identities in (3) refer to the displayed witnesses.

**Threshold.** Fix $M\ge M_0$. Take $n_0(M)$ from [PD] §3.3, as in signed note 2. For clarity let $c_2=10^{-5}$. The cutoff $n_B(s,A,L)$ ensures $(C_q\sqrt n+1)(1+A\log n)\le c_2n/L^4$ eventually, and $n_R(A,L,c_H)$ ensures $10n^A\exp(-c_2n/L^4+c_H\sqrt n)\le1$ eventually. Both exist by domination by $n$. Set
$$
 n_0^{\rm A}=\max\{n_{0\star},3,2s,n_B,\lceil6^{1/c_H}\rceil,n_R\},\qquad
 n_M=\min\{N\in\mathbb N:N\ge8,\ \sqrt N/\log N\ge M\}.
$$
For $u\ge8$, $\sqrt u/\log u$ is increasing and tends to infinity. For $n\ge n_0(M)=\max(n_0^{\rm A},n_M,n_{C_qM+1})$, putting $q=q_n(M)$ and $t=M\log n/C_\star^2$ gives
$$
 M_{0\star}\log n\le t\le M\log n\le\sqrt n,\qquad
 s_0\le q\le(C_qM+1)\log n .
$$
The last upper bound uses $\lceil a\rceil\le a+1$ and $\log n\ge1$. The lower bound uses $s_0\le p$, $s_0\le s<C_q$. A4 and A5 therefore apply at this one window. Only its onset can depend on the law sequence.

### 3.2 The joint event in Theorem 1

**Step 1. Normalise the response.** Replace $y$ by $(y-\alpha^*)/\sigma_*$. [SCA] items 4–6 transport the fitted and true laws and the posterior, leave the model $S$ and population support fixed, and preserve both sample-constancy tests. On a defined posterior item 4 preserves the probability of $\{d_H\le\epsilon_n,\ |S|\le s_0+C_1M\}$ and hence of its complement. Thus the sampling failure event, including exceptional data, has the same probability after this map. The new noise is independent $N(0,1)$, the new slope is $\beta^*/\sigma_*$, and its signal variance is at most $\bar\kappa$. Dimension, design and sparsity are unaffected.

**Step 2. Supply the design bounds.** In the unit-noise coordinates let $\mathcal E=\mathcal E^+_{\rm des}(q)$ of [DES] §3. It is the intersection of the events controlling the sample variances, empirical sparse quadratic forms, and the centred sample energy of $x^\top\beta^*$. Under A4, [DES] (P$^+$) applies by the size and entropy bounds of §3.1. With $c_1=1/576$ it gives
$$
 P^*(\mathcal E^c)\le(4p+1)e^{-c_1n/L^4}+e^{-c_2n/L^4}
                    \le5n^A e^{-c_2n/L^4}. \tag{4}
$$
Here $p\ge2$ and A3 controls $p$ in the prefactor. On $\mathcal E$ all $p$ columns survive, so $K\ge s_0$ since $n\ge2s$. Let $\mu$ be the centred true signal, and $\theta^*$ the true coefficient on the sample-standardised columns, before any standardisation of the response. Then $\mu=X_{S_0}\theta^*_{S_0}$ and $\theta_j^*=\hat s_j\beta_j^*$ in these unit-noise coordinates. By [DES] (iii), (iv)′, A5 gives $\lambda_{\min}(X_T^\top X_T)\ge g_0$ on every nonempty $T$ of size at most $q$, while A6 and the signal event give $\|\mu\|^2\le 2(n-1)\bar\kappa\le n M_E$. For nonempty $S_0$ the Gram bound then gives $\|\theta^*\|^2\le\|\mu\|^2/g_0\le nM_C$. For empty $S_0$ both vectors vanish. This proves (E) and (C) of [D12] under the signed, variance-based A6.

For the cutoff $m_n(t)$ of [PD] §4(1), [DES] (v)(W) gives $\min\{p,s_0+m_n(t)\}\le q$ at $t\le M\log n$. Thus every required $S_0\cup J$ is in the Gram window. By [DES] (v)(DG), $D_{S_0\cup J}/D_{S_0}\ge[c_D(n+1)]^{|J|}$ on it, where $D_S$ is the determinant ratio defined in §3.5 below. Averaging the inverse square roots over $J$ of each required size gives (ND). Hence $\mathcal E\subseteq G_t$, the design event of [D12] D.4 requiring the proof domain, (E), (C) and (ND). The elementary containment uses the window clipped at $p$, also when $m_n(t)+s_0>p$.

**Step 3. Keep both disjuncts.** Denote by $s_{\rm ret}$ the number of population-active columns among the retained columns. On every data set this is at most $s_0$. Consequently for any $a\ge0$,
$$
 \{|S|>s_0+a\}\subseteq\{|S|>s_{\rm ret}+a\}.
$$
There is equality on $\mathcal E$ by [PD] Lemma D-3.1(a). On this event, in the notation of [D12] D.4, write $\widehat\mu=X_S\theta$ in centred or isometric contrast coordinates and $v$ for the variance of a draw on the unit-noise response scale. The checked conditional core supplies
$$
 B_X=\{\|\widehat\mu-\mu\|^2>C_Xt\}\cup\{|v-1|>C_X\sqrt{t/n}\}
       \cup\{|S|>s_{\rm ret}+\lceil32t/\log n\rceil\},\quad
 \mathcal H_t=\{\Pi(B_X\mid D_n)\le e^{-t/2}\}.
$$
Specifically $P^*(G_t\cap\mathcal H_t^c)\le2e^{-t/2}$ by [D12] D.4 Step 1, which conditions on the design using A1. [D12] D.1–D.3 give the transfer and intercept events $\mathcal T_{1,t}$ and $\mathcal I_t$, with probabilities of failure at most $e^{-t}$ and $2e^{-t}$. Outside $B_X$, $|S|\le s_{\rm ret}+33t/\log n$ since $t/\log n\ge1$. The difference of the fitted and true slopes is then supported on at most $d_1=\min\{p,2s_0+\lceil32t/\log n\rceil\}$ columns, using the integer bound before relaxing 32 to 33. On $\mathcal T_{1,t}\cap\mathcal I_t$, [D12] (D.3) gives for that draw
$$
 d_H^2\le (v-1)^2+\tfrac12\{\bar\varepsilon^2+\|\widehat\mu-\mu\|^2/n\}
                     +\eta_n^2(d_1,e^{-t})
 \le (C_X^2+1+C_X/2+C_T)t/n .
$$
Here $\mathcal I_t$ controls $\bar\varepsilon^2\le2t/n$ (the fitted intercept), and $\eta_n^2\le C_Tt/n$ is [D12] D.1's sparse transfer bound. The square root of the radius constant in the last display is bounded by $C_\star$. Therefore, on the common good event,
$$
 B_n:=\{d_H(f,f^*)>\epsilon_n\ \text{or}\ |S|>s_0+C_1M\}
   =\{d_H>C_\star\sqrt{t/n}\}\cup\{|S|>s_{\rm ret}+33t/\log n\}
   \ \subseteq B_X . \tag{5}
$$
The equality uses $s_{\rm ret}=s_0$ there, $C_\star\sqrt{t/n}=\epsilon_n$, and $33t/\log n=C_1M$. This is the strengthened Step 3 of [PD] §6. The fixed-design input and its original probability levels suffice for the union.

**Step 4. Count data failures once.** Write $\mathcal N=\{y\text{ is constant}\}$. Given the design, the noise vector has a nonsingular Gaussian density, and a constant response requires it to lie on an affine line in $\mathbb R^n$. Thus $P^*(\mathcal N)=0$ by $n\ge3$, as in [PD] Lemma D-3.1(b). Define the enlarged failure event corresponding to [PD] §5 by
$$
 F_n^+=\{p_{\rm ret}<p\}\cup\mathcal N
     \cup\{p_{\rm ret}=p,\ y\text{ nonconstant},\ \Pi(B_n\mid D_n)> n^{-c_HM}\}.
$$
It contains the failure event of (1): it charges all dropped columns, including defined posteriors with $2\le p_{\rm ret}<p$. Put $\mathcal G=G_t\cap\mathcal T_{1,t}\cap\mathcal I_t\cap\mathcal H_t$. On $(\mathcal G\cap\mathcal E)\setminus\mathcal N$ the ordinary posterior exists and by (5) has $\Pi(B_n\mid D_n)\le e^{-t/2}=n^{-2c_HM}\le n^{-c_HM}$. This is the joint version of [PD] Lemma D-3.1(c2) and its §6 Step 5. Hence
$$
 F_n^+\subseteq\mathcal E^c\cup\mathcal T_{1,t}^c\cup\mathcal I_t^c
                  \cup(G_t\cap\mathcal H_t^c)\cup\mathcal N .
$$
In this inclusion $G_t^c$ is already covered by $\mathcal E^c$. By Step 3 the three stochastic terms after $\mathcal E^c$ and before $\mathcal N$ cost at most $3e^{-t}+2e^{-t/2}\le3e^{-t/2}$, since $t\ge M_{0\star}\log n\ge 2\log3$. Using (4), as in [PD] Lemma D-3.1(c3),
$$
 P^*(F_n^+)\le 3n^{-2c_HM}+5n^Ae^{-c_2n/L^4}\le n^{-c_HM}.
$$
Indeed $n\ge\lceil6^{1/c_H}\rceil$ and $M\ge1$ bound the first summand by $\tfrac12n^{-c_HM}$. The definition of $n_R$ and $M\log n\le\sqrt n$ bound the second by $\tfrac12 e^{-c_H\sqrt n}\le\tfrac12 n^{-c_HM}$. Step 1 transports this bound to the original data. This proves (1) with both probability levels as signed. Each separate posterior tail in note 3 follows by inclusion on defined data; the data failure convention is the same for both.

### 3.3 Almost-sure version of the joint bound

For signed note 8, put the data sets for all $n$ on one probability space with their stated row laws. Fix $M\ge M_0$ with $c_HM>1$. If $F_n$ is the failure event of (1), (1) implies
$$
 P^*(\limsup_n F_n)\le\lim_{N\to\infty}\sum_{n\ge N}P^*(F_n)=0.
$$
Thus almost surely the posterior is eventually defined and $\Pi(B_n\mid D_n)\le n^{-c_HM}\to0$. Both posterior tails satisfy this bound on the same probability-one event. This proves the joint version of [PD] §7 directly, including for a triangular array with any such coupling.

### 3.4 Proof of Corollary 2(i)

Work with the marginal law of $(x',y)=(x_{\mathcal C},y)$ and its deterministic candidate set. By A9′ the residual of its projection is independent $N(0,\sigma_{\mathcal C}^2)$, so A1 holds with $(\alpha',\beta',\sigma'^2)=(\alpha_{\mathcal C},\beta^{\mathcal C},\sigma_{\mathcal C}^2)$. Positive definite candidate covariance makes this projection unique: the difference of two minimisers has zero variance against $x'$, hence zero slope, and the intercept is then unique. Equivalently the excess squared risk for any affine perturbation is its mean square, by the residual's zero conditional mean. Its support is $S_0^{\mathcal C}$ and its joint law is $f_0$. A10 is candidate A2, and $2\le|\mathcal C|\le n^A$ is candidate A3. The assumed candidate A4–A6 now supply the complete list for (1). These identifications are [PM] §8.1 Lemma R-M1(a)–(c).

By R-M1(d) the posterior including its draw index, cap, centring/scaling, and failure rule is the same function of $D_n^{\mathcal C}$ as the posterior in (1) on this design. Pulling an event in these data back to the full sample gives exactly its marginal probability. Apply (1) with population support $S_0^{\mathcal C}$; this gives the union in (2) at $\epsilon_n$ with the same two exponents. Use (3) and §3.1 with $s_{\mathcal C}$ in place of $s$, including its $C_q$ and candidate $n_{C_qM+1}$. In particular $C_1$ may be chosen depending only on $(s_{\mathcal C},A,c_\psi,\bar\kappa)$. This proves the strengthened [PM] §8.2(i) and supplies the exact bound used by signed Corollary 3, C.6. Its pinned lemma is a downstream use.

### 3.5 Why the slack has to grow with $M$ (commentary)

We give the line-check for note 6. On a defined data set with all $p$ columns retained, write $G_S=X_S^\top X_S$, $H_S=(n+1)G_S+I$,
$$
 D_S=\frac{\det H_S}{\det(G_S+I)},\qquad
 Q_S=\tilde y^\top(I-nX_SH_S^{-1}X_S^\top)\tilde y,\qquad
 \nu=a_0+n/2,\qquad w(k)=\frac{1}{2\binom{2p-1}{k}} .
$$
Take $D_\emptyset=1$, $Q_\emptyset=\|\tilde y\|^2$. By [T2] Lemma A.2 the exact model score on the cap is proportional to $w(|S|)D_S^{-1/2}(2b_0+Q_S)^{-\nu}$. In particular the exponent is the one for the $n$-dimensional working likelihood.

**Bayes-factor bound.** Let $T=S\cup J$ with $j=|J|\ge1$, $S\cap J=\varnothing$ and $|T|\le K$. The residual term is monotone: by the variational formula in [T2] Lemma A.1, extending the minimising coefficients on $S$ by zeros gives a feasible point with the same value on $T$. Thus $0\le Q_T\le Q_S$. For the determinant, put $f_n(\lambda)=((n+1)\lambda+1)/(\lambda+1)$. This is increasing on $[0,\infty)$ with $1\le f_n<n+1$ and $D_S=\prod_i f_n(\lambda_i(G_S))$. Ordering the eigenvalues increasingly, principal-submatrix interlacing gives $\lambda_i(G_T)\le\lambda_i(G_S)$ for $i\le|S|$. Cancelling the first $|S|$ factors and bounding the remaining $j$ gives $D_T/D_S\le(n+1)^j$, including empty $S$. These are exactly the directions in [T2] Lemma A.4(d),(e). Therefore
$$
 \frac{\Pi(T\mid D_n)}{\Pi(S\mid D_n)}
 =\frac{w(|T|)}{w(|S|)}
   \left(\frac{D_S}{D_T}\right)^{1/2}
   \left(\frac{2b_0+Q_S}{2b_0+Q_T}\right)^\nu
 \ge\frac{w(|T|)}{w(|S|)}(n+1)^{-j/2}. \tag{6}
$$

**Sum over supersets.** For $S=S_0$ every $j$-subset of the $p-s_0$ remaining predictors gives a distinct model. From $w(k+1)/w(k)=(k+1)/(2p-1-k)$,
$$
 \binom{p-s_0}{j}\frac{w(s_0+j)}{w(s_0)}
 =\prod_{i=0}^{j-1}\frac{s_0+i+1}{i+1}\frac{p-s_0-i}{2p-1-s_0-i}
 \ge 3^{-j}\quad\text{if }p\ge2s_0+2j-3,\ s_0+j\le K .
$$
Indeed the first ratio is at least one, and $3(p-s_0-i)-(2p-1-s_0-i)=p+1-2s_0-2i\ge0$. Equation (6) therefore implies
$$
 \Pi(|S|\ge s_0+j\mid D_n)\ge
      \Pi(S_0\mid D_n)\,3^{-j}(n+1)^{-j/2}. \tag{7}
$$

**A sequence that attains the obstruction.** Fix a class with $s\ge1$. For each $n$ take $p=n$, independent standard normal predictors, independent standard normal noise, intercept zero, and a single positive standardised effect $b$ with $0<b^2\le\bar\kappa$. These laws satisfy A1–A6, including A4 for any allowed $L\ge1$ and A5 for all $n\ge c_\psi$. All sample columns and the response are nonconstant almost surely for $n\ge2$. For [T2] Theorem 2(b), the anchored floor holds with $\varphi=1$. Given any fixed $C_\beta>C_{\rm sel}(s,A)$, $b\ge C_\beta\sqrt{\log(p\sqrt n)/n}$ eventually. Thus [T2] gives $\Pi(S_0\mid D_n)\to1$ in probability. The selection theorem is used only for this example.

Now fix $M\ge M_0$ and set $j=\lfloor C_1M\rfloor+1$. As $p=n\to\infty$, both size requirements for (7) hold eventually. On an event with probability tending to one, (7) exceeds or equals $\tfrac12 3^{-j}(n+1)^{-j/2}$. If $j<2c_HM$, this exceeds $n^{-c_HM}$ for all sufficiently large $n$. Since $s_0$ is integral, the posterior event on the left of (7) is precisely $|S|>s_0+C_1M$. The sampling failure probability in (1) then tends to one. If $C_1<2c_H$, the inequality $j<2c_HM$ holds for every $M>1/(2c_H-C_1)$. This proves note 6's existential claim on the **same** sequence for each sufficiently large fixed $M$, and shows uniform validity requires $C_1\ge2c_H$ on the stated class. For zero slack take $j=1$ in (7) at any fixed admissible $M$ with $c_HM>1/2$.

### 3.6 Exactly collinear predictors (commentary)

**Construction.** For each row let $x_i=(z_i,\ldots,z_i)\in\mathbb R^p$, $p=n$, $y_i=e_i$, with $z_i,e_i$ independent standard normals and independent row pairs. Choose $\beta^*=0$, $\alpha^*=0$, $\sigma_*^2=1$. A1–A3 hold with $s_0=0$ and $A=1$. Every linear combination $w^\top\zeta=(\sum_j w_j)z$ is Gaussian, including zero-variance directions, so A4 holds with $L=1$. The signal has zero variance, giving A6 for every $\bar\kappa>0$. Each two-column correlation matrix has a zero eigenvalue, violating A5 once the window includes pairs.

**One determinant penalty at every nonempty size.** For $n\ge3$, almost surely the posterior is defined, all columns survive and all standardised columns are one vector $u$ with $\|u\|^2=n-1$. For $k=|S|\ge1$, $G_S=(n-1)\mathbf1_k\mathbf1_k^\top$ has one eigenvalue $\lambda=k(n-1)$ and $k-1$ zero eigenvalues. Using §3.5's exact score,
$$
 D_k=f_n(\lambda)=1+\frac{n\lambda}{1+\lambda},\qquad n\le D_k<n+1 .
$$
Let $r=u^\top\tilde y/(n-1)$ denote the sample correlation and let $h_n(\lambda)=n\lambda/((n+1)\lambda+1)$. The smoother $nX_SH_S^{-1}X_S^\top$ equals $h_n(\lambda)uu^\top/\|u\|^2$ (multiply on $u$ and on $u^\perp$, or use [T2] Lemma A.4(a)). Hence
$$
 Q_k=(n-1)(1-h_n(\lambda)r^2),\qquad
 (n-1)(1-r^2)\le Q_k\le n-1=Q_\emptyset .
$$
The addition of $2b_0>0$ preserves the relative lower bound $2b_0+Q_k\ge(1-r^2)(2b_0+Q_\emptyset)$. Write $U_n=(1-r^2)^{-\nu}$, a.s. finite, and let $R_{n,k}$ be the sum of all size-$k$ scores divided by the empty-model score. Then for $1\le k\le K=\lfloor n/2\rfloor$,
$$
 \frac{a_{p,k}}{\sqrt{n+1}}\le R_{n,k}\le \frac{a_{p,k}U_n}{\sqrt n},
 \qquad a_{p,k}=\frac{\binom pk}{\binom{2p-1}k}
      =\prod_{i=0}^{k-1}\frac{p-i}{2p-1-i}.
 \tag{8}
$$
For $0\le i<k\le p/2$ each factor is at least $1/3$ since $p+1-2i\ge0$, and at most $2/3$ since $p+i\ge2$. In particular $3^{-k}\le a_{p,k}\le(2/3)^k$, uniformly up to the actual cap.

**The normalising sum.** Conditional on $u$, the unit direction $\tilde y/\|\tilde y\|$ is rotationally invariant in the $(n-1)$-dimensional centred subspace: it is the direction of a standard Gaussian there, independent of $u$. Take an orthonormal basis starting with $u/\|u\|$. The squared coordinates of the direction have equal expectations and sum to one. The first is $r^2$, so $E(r^2\mid u)=1/(n-1)$. Markov's inequality gives $nr^2=O_P(1)$ and $P(r^2>1/2)\to0$. On $r^2\le1/2$, $-\log(1-r^2)\le2r^2$, hence $\log U_n\le2(a_0+n/2)r^2=O_P(1)$ there. Thus $U_n=O_P(1)$. From (8), the sum of **all** scores relative to the empty score is
$$
 Z_n=1+\sum_{j=1}^{K}R_{n,j},\qquad
 1\le Z_n\le 1+2U_n/\sqrt n=1+O_P(n^{-1/2}). \tag{9}
$$
In particular $P(Z_n\le2)\to1$.

**Failure of the size clause.** For every fixed $k\ge1$ eventually $k\le K$. On $\{Z_n\le2\}$,
$$
 \Pi(|S|\ge k\mid D_n)\ge\Pi(|S|=k\mid D_n)
       =R_{n,k}/Z_n\ge\frac{3^{-k}}{2\sqrt{n+1}} .
$$
The same tail is at most $\sum_{j=1}^K R_{n,j}\le 2U_n/\sqrt n$. Thus the posterior mass of every fixed positive size, and of its upper tail, is of order $n^{-1/2}$ in probability. The lower constant depends on $k$, as required for a fixed level. For any proposed positive constants $c_H,C_1$ and fixed $M\ge M_0$ with $c_HM>1/2$, take $k=\lfloor C_1M\rfloor+1$. Since $s_0=0$, this is the first size in the signed bad event. Eventually $3^{-k}/(2\sqrt{n+1})>n^{-c_HM}$, so the outer failure probability tends to one. This example explains the role of A5 in size control: the class with A5 removed admits exact duplicates that defeat the claimed tail. It establishes neither necessity of the specific $c_\psi/n$ floor nor a failure of density contraction alone.

## 4. Lemma status

| Input or claim | Status and location | Use |
|---|---|---|
| Affine-response reduction | Pinned [PD] §6 Step 1 and [SCA] items 4–6; complement argument in §3.2 Step 1 | Preserve the full posterior event. |
| Window, constants, threshold | [PD] §§2.2, 3.1–3.3, Lemmas D-1.1, D-1.2; explicit witness and range in §3.1 | Apply the uniform-in-law core to each row with the signed onset. |
| Design event, energy, coefficient and determinant bounds | [PD] §4(1), (4), §6 Step 4; [DES] §3 (P$^+$), (i), (iii), (iv)′, (v); [BR] Lemma BR | All sample interfaces of [D12] from A1–A6. |
| Conditional core and population transfer | [D12] D.0–D.4, especially lines 50–64 (Lemma X and the transfer/intercept bounds); [PD] Lemma D-3.1(a),(b),(c2),(c3) | Both disjuncts and both probability levels in §3.2 Steps 3–4. The upper tail inside Lemma X is part of this pinned input. |
| Failure inclusion and counting | Proved in §3.2, (4)–(5) and Step 4, using the preceding inputs | Covers partial retention, the larger proof convention and the signed convention at the same threshold. |
| Candidate transport | [PM] §8.1 Lemma R-M1(a)–(d), §8.2(i); transfer of the joint event in §3.4 | Identifies the law, posterior, actual support and constants. |
| Population uniqueness and almost-sure version | Proved in §§3.1 and 3.3 | Signed notes 5 and 8. |
| Posterior algebra and selection | Signed [T2] §1.2(b), Part A Lemmas A.1, A.2, A.4(a),(d),(e), A.5 | Exact score used in both commentary proofs; selection consistency used only in §3.5. |
| Lower bound on slack | Proved in §3.5, (6)–(7) | Explicit nonnull sequence for note 6. |
| Failure under exact collinearity | Proved in §3.6, (8)–(9) | Explicit null sequence, normalisation over the entire capped model space, and polynomial tail comparison. |

## 5. Checks

- **Small $p$, including $p=2$.** Eventually $n\ge2p$ for fixed $p$ and $K=p$ on full retention. When $s_0+C_1M\ge K$ the size disjunct is empty, while the density bound still follows from (5). The lower-bound example in §3.5 uses a diverging $p$ so that its $j$-extensions eventually exist.
- **Empty truth.** The energy and coefficient bounds hold with value zero, without invoking a smallest eigenvalue for the empty matrix. The intercept error and noise variance still enter the distance. The tail starts at the first integer strictly above $C_1M$. The candidate transfer permits empty projected support as well.
- **$M=M_0$.** At this endpoint $M/C_\star^2\ge M_{0\star}\ge16$. The core admits equality at its lower time endpoint. The same ceiling and both half-budget estimates apply.
- **$q_n=p$.** A4–A5 cover every required subset at this $n$; the determinant calculation uses $\min(p,s_0+m_n(t))$. The transfer dimension is separately clipped at $p$. No step requires $s$ or $s_0+m_n(t)$ itself to be at most $p$.
- **Pins and frozen text.** The three file hashes in §7 agree with the pins in signed Corollary 3, C.6. Section 1 reproduces the signed source from §1.1 through §1.5, including its marking of notes 4 and 6 as commentary. The exact statements in §2 match L-01–L-06 and L-09–L-10 on main, with table bars unescaped in prose.

## 6. Open points

No change to a frozen statement or assumption is needed. Both requested commentary remarks have proofs above. The best ratio $C_1/c_H$ is undetermined; (1) only asserts existence. Phase-2 review, the ledger check and final sign-off remain with the designated reviewers. Upon final signature the manager updates [LS] and the Corollary 3 citation and pins as recorded in the signed proposal O-4 and O-8.

## 7. Citations used

All mathematical inputs below are repository proofs or signed theorems. The cited versions of the shared files and [T2] are those in the phase-2 brief's tree, `c3642ff0`. Paths are relative to `Theory_work/`. Hashes are SHA-256 prefixes of the LF-normalised contents.

| Key | Source | Location used |
|---|---|---|
| [PD] | `Dept/wave2/D/PROOF.md` v1.1, `917441014785cc60` | §§2.1–2.2, 3–6, D-3.1(a),(b),(c2),(c3), §7 |
| [PM] | `Dept/wave2/M/PROOF.md`, `92a063a7dd52b1b4` | §8.1 R-M1(a)–(e), §8.2(i) |
| [D12] | `Wave3/W3-DIST/lemmas/DIST12.md`, `111c31af7990b881` | D.0–D.5; registry `INFRA/registry/claims.tsv` row 484, DIST-1 version 1.0.3, (1.1) |
| [DES], [BR] | `Dept/wave2/shared/L-DES.md` v1.1 and `Dept/a6_snr/BRIDGE.md` | [DES] §3 (P$^+$), (i)–(v), [BR] Lemma BR |
| [SCA], [SC] | `Dept/wave2/shared/L-SCALE.md` and `Dept/wave2/shared/L-SCORE.md` | [SCA] items 4–6; [SC] (1)–(2), the exact posterior in the statement |
| [T2] | `Dept/t2/THM2.md` | §1.1, §1.2(b), Part A as itemised in §4 |
| [LS], signed source and downstream use | `Dept/wave1_plan/LOCKED_STATEMENTS.md` v1.1; `Dept/t1/phase1/PROPOSAL_FINAL.md` at `c3642ff0`; `Dept/cor3/COR3.md` C.6 (on main) | Setting and signed text; downstream pin cross-reference |

The assumption-credibility citations and their 16 checks remain in `Dept/t1/phase1/round1/CITE_VERIFY.md`. The proof introduces no external citation.

## 8. Delta for the Lean Department

Phase 2 proves the phase-1 interface with the named witness (3). The two commentary examples have no role in the formal statement. The delta below uses the phase-1 comparison at `lean/thm1` `721cbf6f`.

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
  predicate, whose added size disjunct does not involve $(\theta,v)$ or the response: apply it to the intersection of the good distance
  and size events and, on a defined posterior, take the complement (§3.2 Step 1). The existing `Exceptional D ∨ …`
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
