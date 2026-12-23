# Theorem 2 and Corollary 1 — phase 2, round 1 proof

Prover-A2. The setting, statement, accompanying notes and ledger assumptions below are transcribed from the owner-signed phase-1 proposal at `6a09f958`. The proof uses the fixed-design selection theorem only through the inputs identified in §5.

## 1. Statement

### 1.1 Setting

- **Data.** $(x_i,y_i)$, $i\le n$, are i.i.d. copies of $(x,y)$, $x\in\mathbb R^p$ in original units ($p$ is the raw
  dimension). $p$ and the law of $(x,y)$ may depend on $n$. A constant is **fixed** if it does not depend on $n$.
- **Truth** (under A1). $y=\alpha^*+x^\top\beta^*+\varepsilon$, $S_0=\operatorname{supp}\beta^*$, $s_0=|S_0|$,
  $\zeta_j=(x_j-Ex_j)/\operatorname{sd}(x_j)$. Standardised effect: $b_j:=|\beta^*_j|\operatorname{sd}(x_j)/\sigma_*$;
  $b_{\min}:=\min_{j\in S_0}b_j$.
- **Posterior.** Take a data set ($n\ge3$) with a non-constant response and $p_{\rm ret}\ge2$ predictors that are not
  constant in the sample. Drop the constant predictors. Let $X$ be the centred design with every column scaled to squared norm
  $n-1$, and $\tilde y$ the centred response scaled the same way. Models are the sets $S$ of retained predictors with
  $|S|\le K:=\min(p_{\rm ret},\lfloor n/2\rfloor)$. The working model is
  $$\tilde y\mid S,\beta_S,\sigma^2\sim N_n(X_S\beta_S,\sigma^2I_n),\qquad\beta_S\mid S,\sigma^2\sim N\big(0,\ n\sigma^2(X_S^\top X_S+I)^{-1}\big),\qquad\sigma^2\sim\mathrm{IG}(0.01,0.01),$$
  with prior probability of $S$ proportional to $1\big/\binom{2p_{\rm ret}-1}{|S|}$ on $|S|\le K$. This is the
  Beta$(1,p_{\rm ret})$ mixture of independent inclusion indicators, restricted to $|S|\le K$ and renormalised.
  The working likelihood treats the centred response $\tilde y$ as an $n$-dimensional vector.
  $\Pi(S\mid D_n)$ is the exact marginal posterior of $S$ in this model; a set containing a dropped predictor has
  probability 0. (Closed form: `Dept/wave2/shared/L-SCORE.md` (1)(a). This is the target of engine v3.1.1; the theorem
  is about this posterior, not about any sampler or any code.)
  $\mathrm{PIP}_j=\Pi(j\in S\mid D_n)$; $\mathrm{HPM}=\arg\max_S\Pi(S\mid D_n)$ (any tie rule);
  $\mathrm{MPM}=\{j:\mathrm{PIP}_j>1/2\}$.
- $r_n:=\sqrt{\log n/n}$; $t_{n,p}:=\sqrt{\log(p\sqrt n)/n}$. $P^*$, $E^*$: probability and expectation under the truth.
- **Other data sets** (constant response, or fewer than two non-constant predictors) count as failures in every
  probability, and the loss $1-\Pi(\cdot\mid D_n)$ is set to 1 on them in every expectation. A data set **has a
  defined posterior** if its response is non-constant and it has at least two non-constant predictors.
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
- **(b) Exact selection.** Suppose also that A7′(b) holds with this $C_\beta$ from its index $n_\beta$ on (so $J_n=S_0$
  for $n\ge n_\beta$). Then, along $n\ge n_\beta$,
  $$1-\Pi(S_0\mid D_n)=O_P(r_n),$$
  and on every data set with a defined posterior
  $\max_{1\le j\le p}\lvert\mathrm{PIP}_j-\mathbf 1\{j\in S_0\}\rvert\le1-\Pi(S_0\mid D_n)$. Moreover, there are $C_E$ and
  $n_E$, depending only on $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$, such that for every
  $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$
  $$E^*\{1-\Pi(S_0\mid D_n)\}\le C_E\,r_n\qquad\text{and}\qquad P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\ge1-2C_E\,r_n .$$

*Meaning of $O_P$, with every starting index shown ([LS] note (5)).* For every $\varepsilon>0$ there are
$K_\varepsilon$, $n'_\varepsilon$, depending only on $\varepsilon$ and $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$, such
that the probability of a failure (an excluded data set, or a loss above $K_\varepsilon r_n$) is at most $\varepsilon$:
in (a) for every $n\ge\max\{n_{C_q+1},n'_\varepsilon\}$; in (b) for every $n\ge\max\{n_{C_q+1},n_\beta,n'_\varepsilon\}$.

*Plain English.* (a) Every true predictor whose standardised effect is above the threshold is included with posterior
probability close to one, however small the other true effects are. (b) If every true effect is above the threshold,
the posterior probability of the exact true model is $1-O(\sqrt{\log n/n})$, in probability and on average; every
inclusion probability is within that distance of 0 or 1; and the highest-probability model and the median-probability
model both equal the true model except on data sets of total probability $O(\sqrt{\log n/n})$.

### 1.3 Corollary 1 (fixed effects)

Assume A1–A6 with $1\le s_0\le s$, and A7′(a). If $b_{\min}\ge\underline b$ for a fixed $\underline b>0$, the conclusions
of Theorem 2(b) hold with $C_\beta:=C_{\rm sel}(s,A)+1$ and $n_\beta\le n^*(\underline b,\varphi,A,s)$, the least $n\ge3$
with $(C_{\rm sel}+1)\sqrt{(A+\tfrac12)\log n/n}\le\varphi\,\underline b$.

*Plain English.* If every true standardised effect is at least a fixed size, however small, the true model is
recovered exactly. $C_{\rm sel}$ does not appear in the hypothesis; it only moves the index $n^*$ from which the
conclusion is claimed. $\underline b$ is a standardised bound: raw coefficients and the predictor and noise scales may
vary with $n$, and a fixed raw effect with $\operatorname{sd}(x_j)\to0$ can be undetectable.

### 1.4 Notes that travel with the statement

1. $C_{\rm sel}$ is a proof constant and is not sharp (§4). The inequality $C_\beta>C_{\rm sel}$ is strict.
2. $J_n$ is defined by population effects and may be empty. $s_0=0$ is not claimed.
3. At rows with $s_0<p$ and $s_0+1\le\min(p,\lfloor n/2\rfloor)$ the rate in (b) cannot be improved by more than
   $\sqrt{\log n}$: on every data set with a non-constant response and no predictor dropped,
   $1-\Pi(S_0\mid D_n)\ge1/(1+\sqrt{n+1})$ (Prop. LB, `INFRA/registry/claims.tsv:346`). At such rows
   $E^*\{1-\Pi(S_0\mid D_n)\}\ge P^*(\mathcal A_n)/(1+\sqrt{n+1})$ and $P^*(\mathcal A_n)\to1$ ([FL] (o)), so the
   expectation is between the orders $n^{-1/2}$ and $\sqrt{\log n/n}$. If $s_0=p$ or $s_0=K$ no model strictly contains
   $S_0$ and no lower bound is claimed.
4. Some lower bound on $C_\beta$ is necessary for this posterior: with two independent standard normal predictors and
   one effect $C_\beta\sqrt{\log(2\sqrt n)/n}$, $C_\beta<\sqrt2$, the posterior probability of the true model tends to
   0 in probability ([LS] Cor M1(ii)). This is a remark outside the theorem. Proof: the paper's Lemma
   `lem:B-aux-below`; check record: `Dept/proofs_fix/COUNCIL_R1/FABLE.md:46`, `Dept/proofs_fix/COUNCIL_R1/NEON.md:19`,
   `Dept/proofs_fix/COUNCIL_R2/FABLE.md:35`; later wording fixes in `Dept/proofs_fix2/PROOFS_FIXES_R2.md` G2, G5.
5. Free consequence, for the prover of Theorem 5 (not in the statement): for every data set with a defined posterior
   and every set $B$ of models, $|\Pi(B\mid D_n)-\mathbf 1\{S_0\in B\}|\le1-\Pi(S_0\mid D_n)$
   (`Dept/wave2/shared/L-POST.md` 1). So under (b) the rule "$\mathrm{PIP}_j>q$" returns $S_0$ with probability at least
   $1-C_Er_n/\min(q,1-q)$ for any fixed $q\in(0,1)$ and every $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$.
6. Not claimed: a bound uniform over all laws at a single $n$; an expectation bound in (a); the null model.
7. In (b) one may take $K_\varepsilon=C_E/\varepsilon$ and $n'_\varepsilon$ the least $n\ge n_E$ with $C_Er_n<\varepsilon$.
   Then $K_\varepsilon r_n<1$, so every excluded data set (loss 1) lies in the upper tail, and Markov's inequality gives
   the bound. $C_E$ is an existence constant.
8. In Corollary 1, "the conclusions of Theorem 2(b)" include the two displayed inequalities, with $C_E$, $n_E$
   depending only on $(s,A,L,c_\psi,\bar\kappa,\varphi)$ (because $C_\beta=C_{\rm sel}(s,A)+1$).

## 2. Assumptions

### 2.2 Text (copied from `Theory_work/LEDGER.md`, rows L-01 … L-07)

- **L-01.** **A1 (Gaussian linear model).** The pairs $(x_i,y_i)$ are i.i.d. copies of $(x,y)$, and $y=\alpha^*+x^\top\beta^*+\varepsilon$ with $\varepsilon\sim N(0,\sigma_*^2)$ independent of $x$ and $\sigma_*^2>0$. The quantities $\alpha^*,\beta^*,\sigma_*$ and $P_x$ may depend on $n$.
- **L-02.** **A2 (Sparsity).** $s_0\le s$ for a fixed integer $s\ge0$. $s_0$ may vary with $n$ inside $\{0,\dots,s\}$; constants are maxima over this range.
- **L-03.** **A3 (Dimension).** $2\le p\le n^A$ for a fixed $A\ge1$.
- **L-04.** **A4 (Sub-Gaussian predictors).** Every predictor has positive finite variance. There is a fixed $L\ge1$ such that, for every fixed $c>0$, there is $n_c$ with $E\exp(t\,w^\top\zeta)\le\exp\{L^2t^2\operatorname{Var}(w^\top\zeta)/2\}$ for all $n\ge n_c$, every $t\in\mathbb R$ and every $w\in\mathbb R^p$ supported on a set of at most $c\log n$ predictors.
- **L-05.** **A5 (No near-exact collinearity).** There is a fixed $c_\psi>0$ such that, for every fixed $c>0$, there is $n_c$ with $n\,\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge c_\psi$ for all $n\ge n_c$ and every nonempty set $T$ of at most $c\log n$ predictors.
- **L-06.** **A6 (Bounded signal-to-noise ratio).** There is a fixed $\bar\kappa>0$ with $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\,\sigma_*^2$.
- **L-07.** **A7′ (Identifiability and signal), replaces A7.** Put $j_0:=\lceil(2A+1)s_0\rceil+1$. **(a) Small-set floor (anchored at the true model).** $\lambda_{\min}\{\operatorname{Corr}(x_{S_0\cup J})\}\ge\varphi^2$ for every set $J$ of at most $j_0$ predictors outside $S_0$, for a fixed $\varphi\in(0,1]$ (used with $s_0\ge1$, so $S_0\cup J\neq\emptyset$). Sets are subsets of $\{1,\dots,p\}$, so their size is automatically at most $\min\{p,s_0+j_0\}$. **(b) Beta-min.** $\varphi\,b_{\min}\ge C_\beta\sqrt{\log(p\sqrt n)/n}$ for a fixed constant $C_\beta$. The assumption only names $C_\beta$; the quantifier "$C_\beta>C_{\rm sel}(s,A)$" sits in the theorem (Fable memo 1.5). With $\varphi$ inside, $C_{\rm sel}$ depends only on $(s,A)$. The condition may hold only from some index on; $n_\beta$ is the least integer such that (b) holds at every $n\ge n_\beta$ ($n_\beta=1$ if it holds at every $n$; §0, Thm S note 5).

## 3. Proof

### 3.1 The posterior and its conditional experiment (Δ0)

Write $N=n-1$, $C=I-\mathbf1\mathbf1^\top/n$, and let $\hat s_j=\|Cx_j^r\|/\sqrt N$ for the raw column $x_j^r$. On retained columns $X_j=Cx_j^r/\hat s_j$. On the domain $\mathcal D_n$ of §1.1 put $\tilde y=\sqrt N Cy^r/\|Cy^r\|$. For a feasible model $S$ write
$$G_S=X_S^\top X_S,\quad H_S=I+(n+1)G_S,\quad z_S=X_S^\top\tilde y,\quad
 D_S=\frac{\det H_S}{\det(I+G_S)},\qquad Q_S=N-nz_S^\top H_S^{-1}z_S.$$
Integrating the normal coefficient gives covariance $\sigma^2 V_S$ with $V_S=I+nX_S(I+G_S)^{-1}X_S^\top$. The determinant identity and the inverse formula give $\det V_S=D_S$ and $V_S^{-1}=I-n X_SH_S^{-1}X_S^\top$. Integrating the inverse gamma variance with shape $a_0=.01$, scale $b_0=.01$ gives the following positive weights, normalised over the feasible models:
$$\ell(S)=w(|S|) D_S^{-1/2}(2b_0+Q_S)^{-(a_0+n/2)},\qquad
w(i)=1/\binom{2p_{\rm ret}-1}{i}.$$
Indeed a specific support of size $i$ has untruncated mixture mass $p_{\rm ret}B(i+1,2p_{\rm ret}-i)= w(i)/2$. Truncation removes one common normaliser from every odds ratio. The response has centred rank $N$, but the working likelihood has exponent $n/2$ as signed. The empty-model determinant is 1. Extend the posterior by zero to every infeasible subset of raw labels, including one that contains a dropped predictor.

Subtracting $\alpha^*\mathbf1$ and dividing the response by the positive $\sigma_*$ preserves $\tilde y$, $\mathcal D_n$, and every posterior weight. Put $\gamma=\beta^*/\sigma_*$ and $e=\varepsilon/\sigma_*$. Then $e\sim N_n(0,I)$ independently of the raw design $\xi=X^r$. The rescaled effects are still $b_j=|\gamma_j|\operatorname{sd}(x_j)$. Whenever all columns are retained let $\theta=\operatorname{diag}(\hat s_j)\gamma$ and $\mu=X\theta$. The centred rescaled response is $\mu+Ce$, exactly the centred response of the fixed-design experiment $(X,\mu+e)$. The conditional probability of a constant response is zero for every $\xi$, since the centred noise is nondegenerate on $\mathbf1^\perp$. Define the losses $Z_a=1-\Pi(S\supseteq J_n\mid D_n)$ and $Z_b=1-\Pi(S_0\mid D_n)$ on $\mathcal D_n$ and set both to 1 elsewhere. On the finite partition given by the retained labels the score is continuous whenever its scaling denominators are nonzero. These losses and the fixed-design posterior (given any measurable extension at constant response) are Borel. Conditioning below is on the raw design alone.

### 3.2 From the population assumptions to a fixed-design row

Put $k=s_0$, $\Gamma=\operatorname{Corr}(x)$, $q_n=\min(p,\lceil C_q\log n\rceil)$ and
$$M_E=2s^2\bar\kappa/\varphi^2,\qquad \varphi_0=\varphi/2,\qquad g_0=c_\psi/8,\qquad c=C_\beta^2/16.$$
Let $\mathcal A_n$ be the intersection of the following two events:
$$\tfrac12\le \hat s_j^2/\operatorname{Var}(x_j)\le2\quad(j\le p),\qquad
\frac1n\sum_{i=1}^n(a+u^\top\zeta_i)^2\ge\tfrac12(a^2+u^\top\Gamma u)
\quad(a\in\mathbb R,\ |\operatorname{supp}u|\le q_n).$$
The latter can be tested on rational vectors on finitely many supports, by continuity. Both events are raw-design measurable. For $n\ge3$, $\lceil C_q\log n\rceil\le(C_q+1)\log n$. Set $c_1=1/576$, $c_2=10^{-5}$ and take $n_B=n_B(s,A,L)$ as in [FL], the least integer at least 3 beyond which $(C_q\sqrt n+1)(1+A\log n)\le c_2 n/L^4$ always holds. It exists and ensures $q_n\log(ep/q_n)\le c_2n/L^4$. For $n\ge\max(3,2s,n_B,n_{C_q+1})$, A4 supplies the marginal and sparse variance-relative moment bounds and A5 the positive population floors needed by the two design concentration lemmas B1 and B2-core. Their bounds give
$$P^*(\mathcal A_n^c)\le4p e^{-c_1n/L^4}+e^{-c_2n/L^4}
 \le5n^A e^{-c_2n/L^4}.\tag{1}$$

On $\mathcal A_n$, positivity of the population variances gives $p_{\rm ret}=p\ge2$, $\operatorname{supp}\theta=S_0$ and $k\le K$. For any covered $T$ choose $a=-u^\top\bar\zeta$ in the second event. The sample centred covariance $\hat\Sigma^z_T$ of $\zeta_T$ (divisor $n$) dominates $\Gamma_T/2$ in quadratic form. With $\Lambda_T=\operatorname{diag}(\operatorname{sd}(x_j)/\hat s_j:j\in T)$,
$$G_T=n\Lambda_T\hat\Sigma^z_T\Lambda_T,\qquad
\lambda_{\min}(G_T)\ge n\lambda_{\min}(\Gamma_T)/4.\tag{2}$$
Here are the two windows on which (2) is needed. Write $\varpi$ for the truncated model prior, $R_m=\varpi(|S|>m)/\varpi(S_0)$ and
$$m^\sharp=\min\{m\in\{k,\ldots,K\}:R_m\le n^{-(k+2)/2}\}.$$
This cutoff depends only on $(n,p,k)$ and exists because $R_K=0$. The unnormalised prior mass of size $i$ is $d_i=\binom pi w(i)$, with $d_{i+1}/d_i=(p-i)/(2p-1-i)\le1/2$ for $i\ge k\ge1$, $i<p$. Summing the geometric tail gives $R_m\le\binom pk 2^{-(m-k)}$ for $m\ge k$. Thus
$$k+m^\sharp\le 2k+1+\{Ak+k/2+1\}\log n/\log2\le\lceil C_q\log n\rceil.$$
The first bound follows by selecting the integer ceiling of $k+(Ak+k/2+1)\log n/\log2$, or $K$ if smaller. The second uses $k\le s$ and $\log n\ge\log3$. Also $k+j_0(k)\le(2A+2)s+2\le C_q\log n$. Hence every actual union $T=S_0\cup J$ in either window has size at most $q_n$, even when a numerical upper bound on the size exceeds $p$. By A7′(a) and (2),
$$\lambda_{\min}(G_{S_0\cup J}/N)\ge\varphi_0^2 \quad (J\subseteq S_0^c,\ |J|\le j_0(k)) \quad\text{(F$_\lambda$)}.$$
The case $J=\emptyset$ gives (F$_0$). By A5 and (2),
$$\lambda_{\min}(G_{S_0\cup J})\ge c_\psi/4\ge g_0 \quad(J\subseteq S_0^c,\ |J|\le m^\sharp)\quad\text{(F$_w$)}.$$
The weak bound concerns the unnormalised Gram matrix.

For the energy bound, let $v_j=\gamma_j\operatorname{sd}(x_j)$ on $S_0$. Then
$\varphi^2\sum_{j\in S_0}b_j^2\le v^\top\Gamma_{S_0}v=\operatorname{Var}(x^\top\gamma)\le\bar\kappa$ by A7′(a) and A6 (Lemma BS). On $\mathcal A_n$, $b_j^2/2\le\theta_j^2\le2b_j^2$. Using $\|X_j\|=\sqrt N$ and the triangle inequality gives $\|\mu\|^2\le2Ns^2\bar\kappa/\varphi^2\le nM_E$, condition (E). Define the sample strong set
$$J^{\rm samp}(c)=\{j\in S_0:n\varphi_0^2\theta_j^2\ge c\log n\}.$$
For $j\in J_n$, $n\varphi_0^2\theta_j^2\ge(C_\beta^2/8)\log(p\sqrt n)\ge c\log n$. Thus $J_n\subseteq J^{\rm samp}(c)$ while A7′(b) at this row gives $J^{\rm samp}(c)=J_n=S_0$, condition BM($c$). No sample response quantity enters this comparison.

### 3.3 The fixed-design theorem and its uniform transfer

Use Theorem 1 of W3-POST, items 1 and 5(b), route R1 of [T03R] as quoted in L-T03sharp. Its input is a sequence of centred, normalised fixed designs of dimension $2\le p\le n^A$, fixed support size $1\le k\le K$, independent unit Gaussian noise, and fixed constants in (E), (F$_\lambda$), (F$_w$). With $c>c_0(k,A)$ it bounds the posterior mass missing any member of $J^{\rm samp}(c)$ by $O_{P_e}(r_n)$ (item (iv) of L-T03sharp). Under BM($c$) it bounds the entire mass outside $S_0$ by $O_{P_e}(r_n)$ (item (i)). Its support labels and $p$ may vary with $n$. The posterior is the normalised score of §3.1. In [T03R] (C9) the size tail above $m^\sharp$ uses (F$_0$). Below that cutoff (C5) treats strict supersets and (C8) groups underfits by the union with $S_0$, even when the union itself exceeds the cap. The union score then serves only as an algebraic factor of the odds. In (iv) the small-union comparison needs a single missing strong coordinate. Summing over at most $k$ such coordinates leaves the rate intact.

For Δ1, [P3] STATEMENT line 21 gives exactly $C_*=2k+3[Aj_0(k)+k+\log(j_0(k)+1)+1]$. [T03R] (C10) needs a missing-coordinate squared signal of at least $L_*(k)\log n$, where $L_*(k)=\max\{4C_*(k,A),32[k(A+1)+2]\}$. Projection onto the missed-coordinate direction in that comparison gives a lower bound $N\varphi_0^2\theta_j^2\ge(1-1/n)c\log n$. The strict signed inequality implies $c>c_0(s,A)=\max_{k\le s,\ k\ge1}L_*(k)$, and $(1-1/n)c\ge L_*(k)$ for every $n\ge c/(c-c_0(s,A))$. Thus the same margin works for every possible $k$.

For clarity about quantifiers, fix $k,A,M_E,\varphi_0,g_0,c$ and let the row class consist of the above designs and coefficient vectors obeying the size, energy and floor conditions; take its BM subclass for exact selection. For each $\eta>0$ there are $K_\eta(k),N_\eta(k)$ such that the corresponding fixed-design failure probability at threshold $K_\eta(k)r_n$ is at most $\eta$ at every row of each respective class for $n\ge N_\eta(k)$. Otherwise choose increasing $n_h$ and offending rows with probability greater than $\eta$ at threshold $h r_{n_h}$. Complete them to a sequence. At unused sufficiently large indices take $p=k+1$ centred orthogonal columns of norm $\sqrt N$ and $k$ coefficients equal to $\sqrt{M_E/k}$. This gives $\|\mu\|^2=NM_E$, the strong floor since $\varphi_0\le1/2$, the weak floor once $N\ge g_0$, and BM since $n/\log n\to\infty$. All size conditions hold eventually. The fixed-design theorem on this sequence contradicts the exceptional subsequence, by tightness. Do this separately for each loss and then take common maxima. This proves L-RAND(U) with constants only of the displayed class parameters.

Take $K^\circ_\eta,N^\circ_\eta$ as the maxima over $1\le k\le s$. Conditional on a raw design in $\mathcal A_n$, (i) the fixed-design loss missing $J^{\rm samp}(c)$ dominates $Z_a$ almost surely, and (ii) under A7′(b) its exact-selection loss equals $Z_b$ almost surely. This follows from the identical centred data in §3.1 and the containment in §3.2. For $\xi\in\mathcal A_n$ integrate the indicator of the appropriate fixed-design tail against $N_n(0,I)$ and put the integrand equal to zero for $\xi\notin\mathcal A_n$. It is Borel since the pair $(X,\theta)$ and sample strong set are Borel there. Independence and Fubini give an upper bound $\eta P^*(\mathcal A_n)$ for the tail on $\mathcal A_n$. The event “excluded data set or loss above threshold” therefore has probability at most $\eta+P^*(\mathcal A_n^c)$, regardless of how large the threshold is.

For $0<\varepsilon<1$, set $\eta=\varepsilon/2$, let $n_P$ be the least integer at least 3 from which (1)'s numerical bound is always at most $\varepsilon/2$, and set
$$K_\varepsilon=K^\circ_\eta,\qquad
 n'_\varepsilon=\max\{3,2s,n_B,n_P,N^\circ_\eta,\lceil c/(c-c_0(s,A))\rceil\}.$$
The probability bound now holds from $\max(n_{C_q+1},n'_\varepsilon)$ in (a), and from $\max(n_{C_q+1},n_\beta,n'_\varepsilon)$ in (b). A smaller $\varepsilon$ also covers $\varepsilon\ge1$. This proves both signed $O_P$ claims. On $\mathcal D_n$, $1-\mathrm{PIP}_j\le Z_a$ for each $j\in J_n$ by event containment. If $J_n=\emptyset$, every model contains it and its inclusion event has mass one.

### 3.4 The expectation inequality at a fixed design (Δ2)

We give the case (i) argument of Prop. ER to keep track of the type of bound that survives conditioning. Fix one admissible row of its BM class. Its six hypotheses are G (the conditional noise law in §3.1), (E) (the energy bound), (F$_0$) (the true-set instance of the strong floor), (F$_\lambda$) (the $j_0(k)$ anchored window), (F$_w$) (the $m^\sharp$ anchored window), and BM($c$) (every active coordinate passes the sample threshold). The dimension, feasibility, and strict gap were checked in §§3.2–3.3. All expectations in this subsection are with respect to unit Gaussian noise at this design.

**The size tail.** Let $U$ have orthonormal columns spanning $\mathbf1^\perp$, $y_c=U^\top(\mu+e)$, $e_c=U^\top e$, $E'=\|e_c\|^2\sim\chi^2_N$, $s_y^2=\|y_c\|^2/N$. Let $f_0$ be the $N$-variate true density of $y_c$. For fixed $b>0$, $m_b^c(S)$ denotes the normal mixture density of $y_c$ with design $U^\top X_S$, the same conditional normal slab, and variance prior $\mathrm{IG}(a,b)$, $a=.51$. For each $S$ this integrates to one. In the contrast quadratic $Q^c_S=y_c^\top(U^\top V_SU)^{-1}y_c$ the residual is in raw unit-noise coordinates, so $Q_S=Q^c_S/s_y^2$. The eigenvalue of $V_S$ in direction $\mathbf1$ is 1 and $a+N/2=a_0+n/2$. Consequently the working odds of §3.1 are exactly the contrast marginal odds at $b=b_0s_y^2$ (all other factors cancel).

Set $b_-=b_0/2$, $b_+=b_0[2(1+M_E)+1]$, $\kappa_b=(b_+/b_-)^a$ and $\mathcal B=\{b_-\le b_0s_y^2\le b_+\}$. In these coordinates $E_e s_y^2=1+\|\mu\|^2/N$ and $\operatorname{Var}_e(s_y^2)=(2N+4\|\mu\|^2)/N^2$. The mean lies at least $1/2$ from either edge of the bracket for $s_y^2$, since $n/N\le3/2$. Chebyshev gives $P_e(\mathcal B^c)\le(8+24M_E)/N$, the bound in [P1] thm:T01iii. On $\mathcal B$, the inverse gamma densities at any $b$ in the bracket are bounded above by $\kappa_b$ times the density at $b_-$ and below by $\kappa_b^{-1}$ times the density at $b_+$. This follows directly from $b^a\exp(-b/v)$ at $v>0$. Hence for $E_m=\{|S|>m\}$,
$$\pi(E_m)\le\kappa_b^2\frac{\sum_{S\in E_m}\varpi(S)m_{b_-}^c(S)/f_0}
 {\varpi(S_0)m_{b_+}^c(S_0)/f_0}.\tag{3}$$
The expectation of the numerator before $\kappa_b^2$ is exactly $\varpi(E_m)$ by integration of densities at fixed $b_-$. This is the bracketing step of [P1] thm:Ta and lem:num.

To lower-bound the denominator evaluate the variational identity
$$Q^c_{S_0}=\min_t\big\{\|y_c-U^\top X_{S_0}t\|^2+t^\top(G_{S_0}+I)t/n\big\}$$
at $\theta_{S_0}$. It gives $Q^c_{S_0}\le E'+\rho$, with $\rho=(\|\mu\|^2+\|\theta\|^2)/n\le\bar\rho=M_E+M_E/(2\varphi_0^2)$ since $\|\theta\|^2\le nM_E/(N\varphi_0^2)$ and $N\ge2$. Dividing the mixture integral by $f_0$ then gives
$$m_{b_+}^c(S_0)/f_0\ge D_{S_0}^{-1/2}
 \int_0^\infty \exp\{F(v)-\bar\rho/(2v)\}\,\mathrm{IG}(v;a,b_+)\,dv,\qquad
 F(v)=-\tfrac N2\log v+\tfrac{E'}2(1-v^{-1}).$$
On $E'\le 2N$, take an interval of length $n^{-1/2}$ abutting 1 on the right if $E'\ge N$, otherwise on the left. For $n\ge16$ it lies in $[3/4,5/4]$. Here $F(1)=0$, $F'(1)(v-1)\ge0$ and $|F''(v)|=|N/(2v^2)-E'/v^3|\le6N$. Thus $F(v)\ge-3$, and the density has a positive minimum on $[1/2,2]$. With $c_{\rm den}=e^{-3-\bar\rho}\min_{v\in[1/2,2]}\mathrm{IG}(v;a,b_+)>0$, this proves
$$m_{b_+}^c(S_0)/f_0\ge c_{\rm den}D_{S_0}^{-1/2}n^{-1/2}.$$
Insert this in (3). Taking expectations over the intersection of the bracket and $E'\le2N$ is bounded by integrating the nonnegative numerator without restriction. Charge the complement its probability, using $P(E'>2N)\le e^{-N/8}$ ([P3] lem:chi). It follows that
$$E_e\pi(E_m)\le\frac{\kappa_b^2}{c_{\rm den}} R_m\sqrt{D_{S_0}}\sqrt n+
 \frac{8+24M_E}{N}+e^{-N/8}.$$
If $R_m=0$ this posterior mass is identically zero. At $m=m^\sharp$, $D_{S_0}\le(n+1)^k$ by its eigenvalue formula. The size-tail expectation is $O(n^{-1/2})$, with constants depending only on the fixed class. These are Lemmas C1 and C2 of [ER].

**The two remaining model classes.** Write $T_{\rm sup}$ for the posterior mass of strict supersets of size $\le m^\sharp$, $T_U$ for the remaining underfitting mass of size $\le m^\sharp$. The following are the finite-row inequalities of [T03R] (C2), (C5), (C8), (C10), the checked fixed-design input. There is a Gaussian event $\mathcal G$ with $P_e(\mathcal G^c)\le5/n$ and nonnegative truncated sums $Y_j$ of superset odds bounds for more than $j$ added null predictors, $j=0,j_0(k)$. They obey $E_eY_j\le2K_{k,j}(d\,r_n)^{j+1}$, with $d$ depending only on $A,g_0$. On $\mathcal G$,
$$T_{\rm sup}\le C Y_0,\qquad
 T_U\le C\big[n^{-2}(1+Y_0)+(2p)^k(n+1)^{k/2}Y_{j_0(k)}\big].\tag{4}$$
Indeed (C5) sums over strict supersets, using full rank from the weak floor and truncated chi-square moments; its deterministic factors $e^{\rho_n}$ are bounded for all large $n$ in the class. For (C8), factor an underfit score through $S'=S\cup S_0$. At most $2^k$ underfits give the same union. For $|S'\setminus S_0|\le j_0(k)$, (C10) bounds the underfit-to-union odds by $e^{\rho_n}n^{-2}$ using BM and the strong floor. For the other unions (C6)(a) uses $(2p)^k(n+1)^{k/2}$ times a bounded factor; (C5) then sums just the tail beyond $j_0(k)$. These estimates in (4) are for restricted masses; the moment estimate for $Y_j$ is unconditional.

With $h=(j_0(k)+1)/2\ge(A+1/2)k+1$, A3 gives
$$(2p)^k(n+1)^{k/2}E_eY_{j_0(k)}
 \le C n^{(A+1/2)k-h}(\log n)^h\le C(\log n)^h/n=O(r_n).$$
The last inequality holds eventually since $h$ is fixed. The $n^{-2}$ term in (4) also has expectation $O(r_n)$ on $\mathcal G$. Summing the size tail, both contributions in (4), and $P_e(\mathcal G^c)$ bounds the entire wrong-model mass. We obtain
$$\int[1-\pi_{X,\theta,e}(S_0)]\,dP_e(e)\le C(k)r_n\qquad(n\ge n_0(k)).\tag{5}$$
The constants in Prop. ER case (i) are per-row constants for $(k,A,1,M_E,\varphi_0,c,g_0)$, including the finite onsets in (4). This is stronger than a tail estimate with a constant allowed to vary with the row sequence.

### 3.5 Integration over designs and recovery rules

Take $C^\circ=\max_{1\le k\le s}C(k)$ and $n_E^\circ=\max_{1\le k\le s}n_0(k)$. Set $n''=\max\{3,2s,n_B,n_E^\circ\}$. For every $n\ge\max\{n'',n_{C_q+1},n_\beta\}$, on $\mathcal A_n$ the conditional experiment is precisely one of the rows of (5) at the actual $k=s_0(n)$. Integrate the fixed-design loss times $\mathbf1_{\mathcal A_n}$ against $P_e$, defining this integrand to be zero off $\mathcal A_n$. Its inner integral is bounded by $\mathbf1_{\mathcal A_n} C^\circ r_n$. Fubini and $0\le Z_b\le1$ give
$$E^*Z_b\le C^\circ r_n P^*(\mathcal A_n)+P^*(\mathcal A_n^c)
 \le C^\circ r_n+5n^Ae^{-c_2n/L^4}.$$
This includes every excluded data set at loss 1. The conditional null event of a constant response contributes zero. Let $n_{A,L}$ be the least integer at least 3 from which $5n^A e^{-c_2 n/L^4}\le r_n$ for all later rows. It exists by exponential decay. Consequently
$$ C_E=C^\circ+1,\qquad n_E=\max\{n'',n_{A,L}\},\qquad
 E^*Z_b\le C_Er_n\quad(n\ge\max\{n_{C_q+1},n_\beta,n_E\}).\tag{6}$$
The first two constants depend only on $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$.

On every defined data set let $\delta=1-\Pi(S_0\mid D_n)$. For any family $B$ of model labels, if $S_0\in B$ then $\Pi(B^c)\le\delta$; otherwise $\Pi(B)\le\delta$. This proves the point-mass inequality of note 5 even when $S_0$ itself is infeasible. Taking $B=\{S:j\in S\}$ gives the deterministic simultaneous PIP inequality over all raw predictors. If $\delta<1/2$, $S_0$ has mass greater than $1/2$, uniquely maximises the posterior, and exactly its coordinates have PIP greater than $1/2$. Thus any failure of joint HPM and MPM recovery, including an excluded data set or a possible tie, lies in $\{Z_b\ge1/2\}$. Markov and (6) give failure probability at most $2C_Er_n$. Likewise $Z_b<\min(q,1-q)$ implies $\mathrm{PIP}_j>q$ exactly on $S_0$. At every row of (6), the strict-threshold rule fails with probability at most $C_Er_n/\min(q,1-q)$ for each fixed $0<q<1$.

For note 7 choose $K_\varepsilon=C_E/\varepsilon$ in (b), and choose $n'_\varepsilon$ as the first integer $n\ge n_E$ with $C_Er_n<\varepsilon$. It exists and the strict inequality persists because $\log n/n$ decreases for $n\ge3$. From $\max\{n_{C_q+1},n_\beta,n'_\varepsilon\}$ the threshold is strictly below 1. Every excluded data set is then in the strict upper tail, whose probability by (6) and Markov is at most $\varepsilon$.

### 3.6 Corollary 1

Set $C_\beta=C_{\rm sel}(s,A)+1$. By A3, $\log(p\sqrt n)\le(A+1/2)\log n$. For every $n\ge n^*$ as defined in §1.3, monotonicity of $\log n/n$ gives
$$\varphi b_j\ge\varphi\underline b\ge C_\beta\sqrt{(A+1/2)\log n/n}\ge C_\beta t_{n,p}\qquad(j\in S_0).$$
The first crossing exists since $r_n\to0$. Hence $n_\beta\le n^*$ and every conclusion of (b) applies with its stated onset. In particular both inequalities of Δ2 hold from $\max(n_{C_q+1},n_\beta,n_E)$, and certainly from $\max(n_{C_q+1},n^*,n_E)$. Substitution of $C_\beta$ into (6) removes it from the dependence list. $\underline b$ affects the sufficient index $n^*$ only (note 8).

## 4. Checks

**Eligible rows and the lower bound (note 3).** Take a defined data set with all $p$ columns retained, $1\le k<p$, and $k+1\le K$. Each $S_j=S_0\cup\{j\}$, $j\notin S_0$, is a feasible and distinct competitor. In §3.1 its prior odds against $S_0$ are $(k+1)/(2p-1-k)$. The variational formula of §3.4, with the standardised response, gives $Q_{S_j}\le Q_{S_0}$ by appending a zero coefficient. For $W=X_{S_0}$ and $x=X_j$, the increment of $\det(I+tG)$ is the factor $1+t x^\top(I+tWW^\top)^{-1}x$. Between $t=1$ and $t=n+1$ the quadratic form decreases. The ratio of the two increments is therefore at most $n+1$, so $D_{S_j}/D_{S_0}\le n+1$. Summing the resulting odds inequalities gives
$$\delta\ge(1-\delta)\frac{(p-k)(k+1)}{(2p-1-k)\sqrt{n+1}}\ge(1-\delta)/\sqrt{n+1}.$$
The second inequality is equivalent to $(k-1)(p-k-1)\ge0$. Hence $\delta\ge(1+\sqrt{n+1})^{-1}$, the deterministic Prop. LB. On each signed eligible row, $\mathcal A_n$ retains every column and the response is nonconstant almost surely. Consequently $E^* Z_b\ge P^*(\mathcal A_n)/(1+\sqrt{n+1})$. By (1) this yields the lower order $n^{-1/2}$ along any sequence of eligible rows, with (6) supplying the upper order under (b) after its onsets. If $p=k$ or $k=K$, the sum over feasible one-coordinate extensions is empty and note 3 makes no lower-rate assertion.

**The strict proof constant (notes 1 and 4).** As a numerical check on the formula only, $(s,A)=(5,2)$ gives $j_0(5)=26$, $C_*(5,2)=10+3[58+\log27]$ and $C_{\rm sel}(5,2)\simeq111.39$. The strict margin enters through (C10) in §3.3. The separate below-threshold example in note 4 can also be seen from the exact score. Use unit noise, independent standard normal columns, $S_0=\{1\}$ and a positive effect $b=C_\beta\sqrt{\log(2\sqrt n)/n}$ with $C_\beta<\sqrt2$. Almost surely the columns and response are nonconstant. For all large $n$ both null and singleton are feasible; $G_1=N$, $H_1=n^2$, $D_1=n$, and $Q_\emptyset-Q_1=z_1^2/n$. Here $z_1/\sqrt n=(Nb\hat s_1+X_1^\top e)/(\sqrt n\,s_y)$. Both sample deviations $\hat s_1,s_y$ tend to one in probability by Gaussian sample-variance concentration (the response variance is $1+b^2\to1$), and $X_1^\top e/\sqrt n=O_P(1)$ conditionally and unconditionally. Thus $z_1^2/(n\log n)\to C_\beta^2/2$ in probability. In the log odds against the null, divided by $\log n$, the prior term vanishes, the determinant gives $-1/2$, and the fit term tends to $C_\beta^2/4$ by $-\log(1-u)=u+O(u^2)$ at $u=(z_1^2/n)/(2b_0+N)$. The negative limit implies $\Pi(S_0)\le\ell(S_0)/\ell(\emptyset)\to0$ in probability. This example explains the lower bound in the remark and makes no claim of a sharp threshold.

**Boundary and dependence checks.** The statement starts at $n\ge3$ and assumes $1\le k\le s$. At large enough $n$, $n\ge2s$ ensures feasibility on $\mathcal A_n$ regardless of the cap. On defined data with a dropped active predictor or an infeasible truth, $\Pi(S_0)=0$ and the pointwise bound is still valid. When $J_n=\emptyset$, its inclusion is certain on the domain while excluded data sets still count as failures. Strict inequalities in the sufficient recovery events cover all tie rules and all PIP threshold equalities. Part (a) uses the anchored floor but never the beta-min onset. The supplied indices $n_{C_q+1}$ and $n_\beta$ may depend on the law sequence. All additional indices and constants have the dependence specified in §§3.3 and 3.5. The corollary uses standardised effects, allowing both predictor scales and noise scale to vary with the row.

## 5. Lemma status

Paths below are relative to Theory_work/. [PF] is Dept/wave2/S/PROOF.md, [FL] is Dept/wave2/shared/L-FLOOR.md and [LS] is Dept/wave1_plan/LOCKED_STATEMENTS.md v1.1. The fixed-design archive is Wave3/W3-T03ACC/. Its sources/W1-T03R/PROOF.md is [T03R], sources/P1/PROOF_v3.tex is [P1], and sources/P3/PROOF_v2.tex is [P3]. Registry lines below refer to INFRA/registry/claims.tsv. The status applies to the specified use.

| Lemma or result | Where proved, or theorem supplying the input and check record |
|---|---|
| L-SCORE, score, scale invariance and contrast representation | Proved in §§3.1 and 3.4. Dept/wave2/shared/L-SCORE.md (1)(a),(e), (2)(a),(c) and [PF] Steps 0, 2. Earlier records Dept/wave2/S/LINECHECK_SOL.md and LINECHECK_SOL_DELTA.md. |
| B1, marginal sample variance concentration | Input from the W3-DIST design concentration result, Wave3/W3-DIST/work/E_bridges/B1.md (a), registry 500. Sol L4_sol_E.md and W3-DIST council R2. Its retention and energy implications are proved in §3.2. |
| B2-core, simultaneous affine lower tail | Input from W3-DIST, same directory, B2core.md; registry 501, L4_sol_E.md and council R2. Used only for the probability of the second design event under the entropy condition. |
| B2 and L-FLOOR (B3′) | The centred Gram bound, both windows, probability transfer and measurability are derived in §3.2 from B1 and B2-core. Earlier B2.md items (a),(e), registry 502, L4_sol_E.md (wording amendment) and [FL] (o)–(vii), [PF] Step 1, S-3′ line check and delta check. |
| Lemma BS | Proved by the signed population quadratic form in §3.2. Dept/a6_snr/BRIDGE.md, LINECHECK_ASTRA.md and COUNCIL_R2/ record the locked v1.1 argument. |
| Prior tail E1, cutoff E2(i),(ii) | The geometric bound and the required numerical window are proved in §3.2. [T03R] §1 and W3-POST Theorem 1 §0. E1 and E2(i) in W3-T03ACC/DEPS.tsv, E2(ii) separately checked in Dept/wave2/D/council/LINECHECK_sol.md §9. |
| Fixed-design selection core, L-T03sharp (i),(iv) | Input from Wave3/W3-POST/STATEMENT.md, Theorem 1 items 1 and 5(b), via [T03R] R1, §§2, 4, 6. Dept/wave2/shared/L-T03sharp.md records the interface. Registry 344, 477–481. W3-T03ACC/CHECKPOINT_4.md and its LC-A/B/C records cover rank and interlacing (Lemmas I, B), den′, T02(i♯), the cutoff and (C1)–(C10). The proof constant is in sources/P3/STATEMENT.md:21. |
| [P1] contrast reduction T01(i),(ii), sample-scale bracket thm:T01iii, comparison thm:Ta | Inputs from fixed-design T01/T02, [P1]. The identities and comparison used here appear in §§3.1 and 3.4. The bracket follows also from the mean and variance of the noncentral chi-square in §3.4. W3-T03ACC/DEPS.tsv rows P1.set through P1.Ta and reviews/LC_A_line_check_sol.md. |
| [P1] lem:slab, lem:IGint, prop:closed, lem:spec, lem:prior, lem:chi, lem:num, lem:den, thm:T02i | Inputs within the fixed-design T02 size tail used by [T03R] (C9). The relevant determinants, prior ratios, numerator normalisation and stronger denominator for expectation are derived in §§3.1, 3.2, 3.4. W3-T03ACC/DEPS.tsv rows P1.prelim, P1.T02i, DENp, T02is and LC-A. |
| [P1] lem:good, lem:onG, lem:one, thm:T02ii and sharpened T02(ii♯) | Within the archived fixed-design overfit proof, [T03R] §5. The W3-POST input used here takes the superset moment estimate directly from [T03R] (C5). Earlier sharpened T02(i♯),(ii♯) checks T2i_sol.md and T2ii_sol.md, registry 482. |
| [P3] lem:red, lem:smoother, cor:diff, lem:det, lem:prior, lem:signal | Inputs from the fixed-design T03 proof, [P3], with the [T03R] rank/floor replacements. W3-T03ACC/DEPS.tsv P3.red, P3.det, LemB; LC-B and LC-C (signal). |
| [P3] lem:chi, lem:Gprob, lem:ongood, lem:onesup, prop:sup | Inputs from T03 and its [T03R] (C2)–(C5) replacements. These give the good-event probability and truncated superset moments in §3.4, as well as the chi-square bound there. DEPS.tsv P3.good, P3.sup, C2–C5; LC-B. |
| [P3] lem:SvsSp, lem:signalgain, lem:assemble, main Steps 0–1 and inclusion paragraph | Inputs from T03 via [T03R] (C6)–(C10), for the comparisons, summation and strict margin in §§3.3–3.4. DEPS.tsv P3.under, P3.main, C6–C10, ASM2; LC-C. Dept/wave1_plan/RECONCILIATION.md T1–T3 distinguishes the checked dependency spans from the whole original T01–T03 records (PROVED-LOCKED, SAME-FAMILY-ONLY, registry 483). |
| L-RAND(U), W2-APP:POST step (5) | Uniformisation and integration are proved in §3.3 with a row completion at fixed support size. Earlier Dept/wave2/shared/L-RAND.md, Wave2/W2-APP/lemmas/L1_POST.md step (5), registry 153 (council R3), and [PF] Steps 2–4. |
| Prop. ER case (i), Lemmas C1, C2 | Derived in §3.4 from the fixed-design comparison and moment inputs above. Source [ER] = Wave3/W3-POST2/lemmas/C_expectation.md; W3-POST2/STATEMENT.md:83–94, registry 362 (conditional on checked W2-APP:POST). Its denominator uses the true-set case of Wave3/W3-POST/lemmas/L1a_size_tail.md, which the variational bound reproves here. Good-event bound as in [T03R] (C2), also W3-POST2/lemmas/A_occam.md (G3′). Earlier K-BC check of v1, reviews/K2_v2_check_sol.md on v2, councils C1/C2. |
| Random-design expectation, including the off-domain convention | Proved in §3.5 by design conditioning at the actual $k$. [PF] Step 6, Dept/wave2/S/LINECHECK_SOL_NOTE7.md, council N7-R1 and N7-R2 ([PF] §8). |
| L-POST items 1, 2, 4 | Proved by event containment and strict majority in §§3.3 and 3.5. Dept/wave2/shared/L-POST.md, C-PACK:SL0 registry 71 and [PF] Step 4. |
| Prop. LB | Proved in §4 by one-addition odds. Wave3/W3-POST/lemmas/LB_rate_lower_bound.md, registry 346; reviews/C2_council_astra.md and C2_council_opus.md there. |
| Below-threshold remark, lem:B-aux-below | Proved directly in §4 for the example in note 4. Its earlier checks and the wording repairs G2, G5 are identified in signed note 4. |
| Cor S1 and the fixed-threshold consequence | Proved in §§3.5–3.6. [PF] Steps 4–5 and §8, including the v1.1 A6 council R2. |

## 6. Open points

No change to the signed statement or the ledger assumptions is needed. The phase-2 council and judge determine acceptance of this proof and its listed department inputs.

## 7. Citations used

**Verified.** The mathematical inputs are the department results identified in §5. Elementary matrix identities, Gaussian integrations, Taylor's formula, Fubini and Markov's inequality are applied explicitly. The external literature in the signed phase-1 proposal concerns assumption credibility. The verification record for all 18 items is Dept/t2/phase1/round1/CITE_VERIFY.md. None is required as a theorem input here.

**To verify.** No new literature citation.
