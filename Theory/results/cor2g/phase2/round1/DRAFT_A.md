## 3. Statement: general Corollary 2

**Setting.** $\mathcal C=\mathcal C_n$, $2\le p=|\mathcal C|\le n^A$, fixed $A\ge1$. Target: the best linear predictor of
$y$ from the candidates, with coefficients $\beta^{\mathcal C}$, support $S_0^{\mathcal C}$, residual variance
$\sigma^2_{\mathcal C}$, and $f_0=P_{x_{\mathcal C}}(dx)\,\phi(y;\alpha_{\mathcal C}+x^\top\beta^{\mathcal C},\sigma^2_{\mathcal C})$,
the best Gaussian linear approximation (it is the law of the data only under A9′).
$\Pi(\cdot\mid D_n^{\mathcal C})$ is the method's posterior from $(y,X_{\mathcal C})$, with model-size cap
$\min\{p,\lfloor n/2\rfloor\}$; data sets with fewer than two retained columns or a constant response count as
failures. $\epsilon_n=\sqrt{M\log n/n}$, $r_n=\sqrt{\log n/n}$,
$b^{\mathcal C}_j=|\beta^{\mathcal C}_j|\operatorname{sd}(x_j)/\sigma_{\mathcal C}$.

*For Part I.* Fix $c_w>0$. $\bar m_n$ is a deterministic integer with $s_{\mathcal C}\le\bar m_n\le c_w\log n$ (for $n$
with $s_{\mathcal C}\le c_w\log n$). $\Pi^w(\cdot\mid D_n^{\mathcal C}):=\Pi(\cdot\mid\lvert S\rvert\le\bar m_n,D_n^{\mathcal C})$,
with $\mathrm{PIP}^w_j$, $\mathrm{HPM}^w$, $\mathrm{MPM}^w$. Put
$$\vartheta:=\tfrac12-A(\varkappa-1),\quad r_{n,\varkappa}:=p^{\varkappa-1}\sqrt{(\log n)^\varkappa/n}\le n^{-\vartheta}(\log n)^{\varkappa/2},\quad
j_0^\varkappa:=\Big\lceil\frac{(2A+1)s_0}{1-2A(\varkappa-1)}\Big\rceil+1 ,$$
with $s_0=|S_0^{\mathcal C}|$; so $r_{n,1}=r_n$ and $j_0^1=j_0$.

**Corollary 2G.** Assume A9″, A10, and A4–A6 for the candidate problem.

**Part I (primitive conditions; the size-capped posterior). [Part I only]**
Part I concerns $\Pi^w$, the posterior of the same method run with the model-size cap $\bar m_n$ in place of
$\min\{p,\lfloor n/2\rfloor\}$. It does not say that the method's posterior $\Pi$ puts its mass on models of at most
$\bar m_n$ predictors. Without a bound on $\Pi(\lvert S\rvert>\bar m_n\mid D_n^{\mathcal C})$, the method's inclusion
probabilities, HPM and MPM are not covered, and $\mathrm{PIP}^w_j$ can differ from $\mathrm{PIP}_j$.
Assume (R1) and (R2).
- **(i)** There are fixed $c_H>0$, $M_0$, depending only on $(s_{\mathcal C},A,L,c_\psi,\bar\kappa,K,\varkappa)$ and not on
  $c_w$, such that for every fixed $M\ge M_0$ and all $n\ge n_0(M)$,
  $P^*[\Pi^w\{d_H(f,f_0)>\epsilon_n\mid D_n^{\mathcal C}\}>n^{-c_HM}]\le n^{-c_HM}$. The threshold $n_0(M)$ depends on $c_w$.
- **(ii)** Suppose $|S_0^{\mathcal C}|\ge1$ and A7′$^\varkappa$(a) for the candidate problem (A7′(a) itself when
  $\varkappa=1$). There is a constant $C_{\rm sel}(s_{\mathcal C},A,\varkappa)$, not sharp and not depending on $c_w$, such
  that for every fixed $C_\beta>C_{\rm sel}$: **(a)** with
  $J_n=\{j\in S_0^{\mathcal C}:\varphi b^{\mathcal C}_j\ge C_\beta\sqrt{\log(p\sqrt n)/n}\}$,
  $\Pi^w(S\supseteq J_n\mid D_n^{\mathcal C})=1-O_P(r_{n,\varkappa})$; **(b)** if A7′(b) holds for the candidate problem
  with this $C_\beta$, then $1-\Pi^w(S_0^{\mathcal C}\mid D_n^{\mathcal C})=O_P(r_{n,\varkappa})$,
  $\max_j\lvert\mathrm{PIP}^w_j-\mathbf 1\{j\in S_0^{\mathcal C}\}\rvert\le1-\Pi^w(S_0^{\mathcal C}\mid D_n^{\mathcal C})$, and
  $P^*(\mathrm{HPM}^w=\mathrm{MPM}^w=S_0^{\mathcal C})\to1$. The onsets of (ii) depend on $c_w$.
- *What $\varkappa>1$ costs.* $j_0^\varkappa$ and $C_{\rm sel}(s,A,\varkappa)$ grow without bound as
  $\varkappa\uparrow1+1/(2A)$. At $s_0=5$, $A=2$, $\varkappa=1.24$: $j_0^\varkappa=626$ against $j_0=26$, and
  $\varkappa\,C_*$ is about $4.7\times10^3$ against about $240$ ($C_*$ of §5.3).

**Part II (three families of laws; the method's posterior).** Assume that the law of the candidate data satisfies (FG-0), (FG-H) or (FJ). Let $M_0$, $c_H^{\rm ref}$ be the constants of Thm D for $(s_{\mathcal C},A,L,c_\psi,\bar\kappa)$.
- **(i)** There is $\gamma\in(0,1]$, depending only on the three cell probabilities and $C_0$ in (FG-0), on $C_0$ in (FG-H), or on the law of $U$ in (FJ), such
  that for every fixed $\eta<\gamma$,
  every fixed $M\ge M_0$ and all large $n$,
  $P^*[\Pi\{d_H(f,f_0)>\epsilon_n\mid D_n^{\mathcal C}\}>n^{-c_HM}]\le n^{-c_HM}$, $c_H=\eta\,c_H^{\rm ref}$.
- **(ii)** Suppose $|S_0^{\mathcal C}|\ge1$ and A7′(a) for the candidate problem, and fix
  $C_\beta>C_{\rm sel}(s_{\mathcal C},A)$. Then the conclusions of Thm S(a) hold with $S_0^{\mathcal C}$, $b^{\mathcal C}_j$; and,
  under the candidate A7′(b), those of Thm S(b): $1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})=O_P(r_n)$, the PIP bound, and
  $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\to1$.
- *Limits of Part II.* Its proof compares the law of the sample means and cross-products with that of a Gaussian
  reference (inequality (K), §2.3). The comparison holds for (FG-0), (FG-H) and (FJ). It fails for jointly Gaussian candidates with a fixed independent lattice residual, and for i.i.d. sign designs with $p\ge2n$ and a fixed independent residual with $EU^4\ne3$. Elsewhere it is not known, and Part II claims nothing there.

**Remarks.**
1. Under A9′ the conclusions of Part II are Cor M1 ((K) holds with equality of the two laws).
2. **[Part I only]** If $\bar m_n\ge\min\{p,\lfloor n/2\rfloor\}$, then $\Pi^w=\Pi$; this choice is possible when
   $p\le c_w\log n$. Otherwise Part I reaches $\Pi$ only through the bridge of §2.5, which needs (SZ) or (SZ-P); these
   are known under A9′ and under (K) only.
3. **[Part I only]** *Window and thresholds.* A4, A5 and (R2) are used on the single window that contains every union
   $S\cup S_0^{\mathcal C}$ with $\lvert S\rvert\le\bar m_n$, i.e. sets of at most $(c_w+s_{\mathcal C})\log n$ candidates
   ($c=c_w+s_{\mathcal C}$). $n_0(M)$ and the onsets of (ii) depend on $c_w$ (through the onset $n_c$ at this $c$ and
   through $\delta_n\log n\to0$, §5.3), and on $n_\beta$ for (b). $c_H$, $M_0$ and $C_{\rm sel}$ do not depend on $c_w$.
4. In Part II the thresholds are those of the reference plus the onset of (K). For every $\varepsilon>0$ the
   constants of Thm S note 5 transfer with $\varepsilon$ replaced by $(\varepsilon/2C_K)^{1/\gamma}$. No expectation rate
   is claimed.
5. *Three remarks, not hypotheses.* (a) *Local departure (an array; the departure vanishes at rate $n^{-1/2}$):* if the
   standardised residual density given $x$ is $\phi(z)[1+n^{-1/2}h(x,z)]$ with $\lvert h\rvert\le\frac12$ and
   $\int\phi h=\int z\phi h=\int(z^2-1)\phi h=0$, then (K) holds with $\gamma=\frac12$ on any admissible design, and the
   conclusions of Part II follow. (b) *Fourth-moment variant of (FG):* with $\sup_nEU^4<\infty$ in place of bounded $V$
   (bounded $W$, the floor $c_0$ and $a_n\ge a_0$ kept), only a qualitative comparison holds; it gives II(ii) and II(i) in probability, not the
   polynomial bound.
   (c) *The wider family (FG) of §2.3* (a residual that may be random given a fixed number of bounded covariates, with bounds free of $n$): the family proposition gives (K), and the conclusions of Part II follow. (FG) is not a hypothesis of the corollary; only its sub-families (FG-0) and (FG-H) have a credibility record. (FG) contains unequal conditional variance through the covariates.

**Plain English.**
*Part I.* For any law of the response whose best linear predictor from the candidates is sparse (A10) and has a
bounded signal-to-noise ratio (A6), and, for exact selection, strong coefficients: if what the candidates leave
unexplained has normal-like tails, and its squared size along any few candidates is at most $\varkappa$ times its
average with $\varkappa<1+1/(2A)$, then the size-capped posterior behaves as in Corollary 2. The fitted law is within
$\sqrt{M\log n/n}$ of the best Gaussian linear approximation, strong projected effects are included, and under the
beta-min condition the support of the best linear predictor is selected. The rate is $\sqrt{\log n/n}$ with no excess
variance and slower by the factor $p^{\varkappa-1}(\log n)^{(\varkappa-1)/2}$ with excess. This is a statement about the method run with a cap of order
$\log n$ on the model size; it says nothing about the inclusion probabilities, HPM or MPM that the method itself
reports.
*Part II.* For the method's own posterior, Corollary 2 holds exactly as stated in three cases. (1) One candidate takes three values, coded $-1$, $0$, $1$. Given it, the other candidates and the response are jointly normal with the same covariance in the three groups, and the group means of the other candidates are linear in the code. The mean of the response may differ between the groups in any way (for example an ordinal predictor entered as one number whose effect is not linear). The unexplained part then has a mean that is nonlinear in that candidate, and constant variance.
(2) The candidates are jointly normal, and an unobserved factor with a few levels, independent of the candidates, shifts the mean of the response by amounts that are bounded in units of the noise; given the factor and the candidates the response is normal with constant variance (for example an omitted binary predictor). The unexplained part is then a mixture of normal laws, independent of the candidates.
(3) The candidates are jointly normal, and the unexplained part is independent of them with a fixed law that has a bounded density and bounded support (for example uniform). Departures from a normal unexplained part that vanish at rate $n^{-1/2}$ are also covered, as a remark.
The comparison behind this proof is known to fail in two situations: jointly normal candidates with an independent unexplained part that has a fixed law on a lattice; and independent sign-valued candidates, at least twice as many as observations, with an independent unexplained part that has a fixed law whose fourth moment differs from the normal value. Elsewhere it is not known.

---

# Phase 2, round 1 · Proof of Corollary 2G

## Assumptions and target

The signed statement above is §3 of the final phase-1 proposal. For the candidate versions of L-03–L-07, substitute the candidate dimension, population projection, support, standardised effects and residual variance for the corresponding full-model quantities. In Part I(ii) the floor is L-31, and L-07(b) is used only for (b). Part II(ii) uses L-07(a), with (b) added for exact selection. L-28 and L-10 apply in both parts. L-29 and L-30 apply only in Part I. Any one of the three families suffices in Part II, and they may overlap. The following paragraphs reproduce the ledger's exact-statement cells.

**Uses L-03.**

**A3 (Dimension).** $2\le p\le n^A$ for a fixed $A\ge1$.

**Uses L-04.**

**A4 (Sub-Gaussian predictors).** Every predictor has positive finite variance. There is a fixed $L\ge1$ such that, for every fixed $c>0$, there is $n_c$ with $E\exp(t\,w^\top\zeta)\le\exp\{L^2t^2\operatorname{Var}(w^\top\zeta)/2\}$ for all $n\ge n_c$, every $t\in\mathbb R$ and every $w\in\mathbb R^p$ supported on a set of at most $c\log n$ predictors.

**Uses L-05.**

**A5 (No near-exact collinearity).** There is a fixed $c_\psi>0$ such that, for every fixed $c>0$, there is $n_c$ with $n\,\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge c_\psi$ for all $n\ge n_c$ and every nonempty set $T$ of at most $c\log n$ predictors.

**Uses L-06.**

**A6 (Bounded signal-to-noise ratio).** There is a fixed $\bar\kappa>0$ with $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\,\sigma_*^2$.

**Uses L-07.**

**A7′ (Identifiability and signal), replaces A7.** Put $j_0:=\lceil(2A+1)s_0\rceil+1$. **(a) Small-set floor (anchored at the true model).** $\lambda_{\min}\{\operatorname{Corr}(x_{S_0\cup J})\}\ge\varphi^2$ for every set $J$ of at most $j_0$ predictors outside $S_0$, for a fixed $\varphi\in(0,1]$ (used with $s_0\ge1$, so $S_0\cup J\neq\emptyset$). Sets are subsets of $\{1,\dots,p\}$, so their size is automatically at most $\min\{p,s_0+j_0\}$. **(b) Beta-min.** $\varphi\,b_{\min}\ge C_\beta\sqrt{\log(p\sqrt n)/n}$ for a fixed constant $C_\beta$. The assumption only names $C_\beta$; the quantifier "$C_\beta>C_{\rm sel}(s,A)$" sits in the theorem (Fable memo 1.5). With $\varphi$ inside, $C_{\rm sel}$ depends only on $(s,A)$. The condition may hold only from some index on; $n_\beta$ is the least integer such that (b) holds at every $n\ge n_\beta$ ($n_\beta=1$ if it holds at every $n$; §0, Thm S note 5).

**Uses L-10.**

**A10 (Sparse pseudo-true model).** $\|S_0^{\mathcal C}\|\le s_{\mathcal C}$ for a fixed integer $s_{\mathcal C}\ge0$.

**Uses L-28.**

**A9″ (Candidate projection framework).** For a candidate set $\mathcal C=\mathcal C_n$ that is fixed before the data are seen, the pairs $(x_{\mathcal C,i},y_i)$ are i.i.d., $Ey^2<\infty$, $E\lVert x_{\mathcal C}\rVert^2<\infty$, $\operatorname{Var}(x_{\mathcal C})$ is nonsingular, and $\sigma^2_{\mathcal C}>0$.

**Uses L-29.**

**(R1) Sub-Gaussian residual.** There is a fixed $K\ge1$ with $E\exp(t\,\varepsilon_{\mathcal C}/\sigma_{\mathcal C})\le\exp(K^2t^2/2)$ for every $t\in\mathbb R$.

**Uses L-30.**

**(R2) Bounded score variance.** There is a fixed $\varkappa$ with $1\le\varkappa<1+1/(2A)$ such that, for every fixed $c>0$, there is $n_c$ with $E[(w^\top\zeta_{\mathcal C})^2\varepsilon_{\mathcal C}^2]\le\varkappa\,\sigma^2_{\mathcal C}\operatorname{Var}(w^\top\zeta_{\mathcal C})$ for all $n\ge n_c$ and every $w$ supported on at most $c\log n$ candidates.

**Uses L-31.**

**A7′$^\varkappa$(a) (Small-set floor on the enlarged window).** A7′(a) with $j_0$ replaced by $j_0^\varkappa:=\lceil(2A+1)s_0/\{1-2A(\varkappa-1)\}\rceil+1$.

**Uses L-32.**

**(FG-0) Gaussian candidates and response given one three-level covariate.** One candidate $W$ takes the values $-1,0,1$ with fixed positive probabilities. The other candidates form a block $X_G$. Given $W$, $(X_G,y)$ is jointly Gaussian with a positive-definite covariance common to the three cells, $E[X_G\mid W]=b_0+b_1W$, and $E[y\mid W]=m(W)$ with $\{\max m-\min m\}/\tau\le C_0$ for a fixed $C_0$, where $\tau^2$ is the conditional variance of $y$ given $(W,X_G)$.

**Uses L-43.**

**(FG-H) Gaussian candidates and response given an omitted factor.** The candidate rows are $N(m_n,\Sigma_n)$ with $\Sigma_n$ nonsingular. A factor $H$ with a fixed number of levels is independent of the candidates and is not a candidate. Given $H$ and the candidates, $y$ is normal with mean $c(H)+d^\top x_{\mathcal C}$ and variance $\tau^2$, and $\{\max c-\min c\}/\tau\le C_0$ for a fixed $C_0$.

**Uses L-33.**

**(FJ) Jointly Gaussian candidates with an independent bounded residual.** The candidate rows are $N(m_n,\Sigma_n)$ with $\Sigma_n$ nonsingular. $\varepsilon_{\mathcal C}/\sigma_{\mathcal C}$ is independent of $x_{\mathcal C}$, and its law does not depend on $n$: it has mean 0, variance 1, a bounded density, bounded support, and a nonsingular covariance matrix of $(U,U^2)$, $U=\varepsilon_{\mathcal C}/\sigma_{\mathcal C}$.

L-43 is an i.i.d. latent-row representation of the observed joint law. Its range is over levels of positive probability, $\tau>0$, and only the number of levels and $C_0$ must remain fixed (ledger Note 5). L-01 and L-02 are inputs to the *reference* theorems in Part II. L-28 defines the actual data experiment. With $S_0=S_0^{\mathcal C}$, $s_0=|S_0|$, $s=s_{\mathcal C}$, the population normal equations give $EU=E[\zeta U]=0$ and $EU^2=1$.

**Reference L-01.**

**A1 (Gaussian linear model).** The pairs $(x_i,y_i)$ are i.i.d. copies of $(x,y)$, and $y=\alpha^*+x^\top\beta^*+\varepsilon$ with $\varepsilon\sim N(0,\sigma_*^2)$ independent of $x$ and $\sigma_*^2>0$. The quantities $\alpha^*,\beta^*,\sigma_*$ and $P_x$ may depend on $n$.

**Reference L-02.**

**A2 (Sparsity).** $s_0\le s$ for a fixed integer $s\ge0$. $s_0$ may vary with $n$ inside $\{0,\dots,s\}$; constants are maxima over this range.

**Original Cor M1 and Remark 1, L-09.**

**A9′ (Gaussian residual given the candidates), replaces A9.** For a candidate set $\mathcal C=\mathcal C_n$ that is fixed before the data are seen, the pairs $(x_{\mathcal C,i},y_i)$ are i.i.d., $\operatorname{Var}(x_{\mathcal C})$ is nonsingular, and the residual $\varepsilon_{\mathcal C}=y-\alpha_{\mathcal C}-x_{\mathcal C}^\top\beta^{\mathcal C}$ is $N(0,\sigma^2_{\mathcal C})$ and independent of the whole vector $x_{\mathcal C}$, with $\sigma^2_{\mathcal C}>0$.

For the L-29 test in the sparse omitted-predictor setting, write the residual as the sum of the true full-model noise, the centred full signal, and the negative centred candidate fit. By L-01 the first term has Gaussian MGF proxy $\sigma_*^2$. By full-model L-02, candidate L-10 and full-model L-04, the other two have proxies at most $L^2\operatorname{Var}(x^\top\beta^*)$ after the window onset. The second fit's variance is no greater than the full signal variance by orthogonal projection and independence of the full noise. Hölder with three exponents equal to three gives proxy at most $3(1+2L^2\bar\kappa)\sigma_*^2$ by full-model L-06. Since $\sigma_{\mathcal C}^2\ge\sigma_*^2$, division by $\sigma_{\mathcal C}$ gives the recorded bound for $K^2$. This implication is ancillary; the theorem assumes L-29 in Part I.

## 1. Deterministic posterior identities

Use the response equivariance of L-SCALE to subtract the population intercept and divide by $\sigma_{\mathcal C}$, using the same transformation for the fitted and target laws. This rescales every residual by $\sigma_{\mathcal C}$ and preserves Hellinger distances and support odds. Henceforth use unit residual variance. In $\mathbf1^\perp$ (equivalently in any orthonormal contrast basis of dimension $N=n-1$), let $e$ be the centred vector of row residuals $U_i$, $Y=\mu+e$ the centred response and $\mu$ the centred projected signal. Write $X$ for the sample-centred and sample-standardised candidate matrix in these coordinates. For a set $S$, $P_S$ is the orthogonal projector on its columns and $G_S=X_S^\top X_S$. Write $g$ for a Gram eigenvalue. The P1 closed forms (lemmas slab, IGint, spec, prior and proposition closed) give
$$
 M_S=nX_S[(n+1)G_S+I]^{-1}X_S^\top,\quad
 D_S=\prod_{g\in{\rm spec}(G_S)}\frac{(n+1)g+1}{g+1},\quad Q_S=Y^\top(I-M_S)Y .
$$
Set $b=.01\|Y\|^2/N$, $\nu=n/2+.01$, $w(k)=1/[2\binom{2p-1}{k}]$. Up to a common factor the score is
$$\ell(S)=w(|S|)D_S^{-1/2}(2b+Q_S)^{-\nu}.$$
The formula defines an auxiliary score even outside the posterior's size cap. On the proof events all columns are retained, $Y\ne0$ and $S_0$ is in the capped support for all sufficiently large $n$. Normalising on just that support gives $\Pi^w$. For posterior draws, $(b+Q_S/2)/v$ is Gamma$(\nu,1)$ and $X_S\theta$ given $(S,v,Y,X)$ is normal with mean $M_SY$ and covariance $vM_S$. These are identities of the working method for fixed data.

For $S\subset T$ with $|T|-|S|=j$, eigenvalue interlacing applied to the increasing determinant factor gives $D_T/D_S\le(n+1)^j$. If the smallest Gram eigenvalue on $T$ is at least $g_0>0$, then $D_T/D_S\ge[c_D(n+1)]^j$, $c_D=g_0/(1+g_0)$ (P3 lemma det). On such sets the eigenvalues of $M_S$ on its range are $ng/((n+1)g+1)$, so
$$
 0\le Q_S-\operatorname{RSS}_S\le (1+g_0^{-1})\|Y\|^2/n,\qquad
 \operatorname{RSS}_S=\|(I-P_S)Y\|^2 . \tag{1}
$$
The empty set has $M=P=0$, $D=1$. Monotonicity $Q_T\le Q_S$ follows by minimising the penalised least squares criterion in P1 with zero-padded coefficients, or by the smoother's monotonicity (P3 lemma smoother). P3 lemma prior gives, for $j\le p-s_0$,
$$
 w(k)/w(k+h)\le(2p)^h,\qquad
 \binom{p-s_0}{j}w(s_0+j)/w(s_0)\le2(j+1)^{s_0}2^{-j}. \tag{2}
$$
These bounds apply to auxiliary scores as well. Also $\sum_{S\subset[p]}w(|S|)=1$ (the full beta-binomial prior), and $1/w(s_0)\le2(2p)^{s_0}$.

## 2. Joint design and score bounds for Part I

Here $q=\min(p,s_0+\min(\bar m_n,p))$; all auxiliary sets used below lie in this window, which is at most $(c_w+s)\log n$ for $n\ge3$. Write $t=B\log n$, $B\ge1$ fixed. Constants denoted $C$ in the estimates may change from one inequality to the next and depend only on the displayed theorem parameters. Bounds tending to zero uniformly over the window may have onsets depending on $B,c_w$. If $q=0$, use singletons for retention and the sample scale of the response, and use zero projections throughout. This auxiliary singleton check satisfies A4 at a fixed window for all large $n$.

**Design and scalar events.** For any fixed set $T$, whiten its population-standardised columns to isotropic row vectors $u_{i,T}$. A9″ ensures positive definiteness. Every unit linear combination of $u_{i,T}$ has the sub-Gaussian MGF bound with parameter $L$ by A4. This remains true after any orthogonal change of whitening coordinates. Simultaneously for all nonempty $T$ of size at most $\max(1,q)$ we have
$$
 \|\bar u_T\|\le h_n,\quad
 \|n^{-1}\textstyle\sum u_{i,T}u_{i,T}^\top-I\|\le h_n,\qquad
 h_n=C L^2\sqrt{\{\max(1,q)\log(ep)+t\}/n},
 \tag{3}
$$
outside probability $Ce^{-t}$. Here and below the probability bound holds for all large $n$. For details, the sub-Gaussian MGF gives $Ee^{a^2/(4L^2)}\le\sqrt2$ for any such scalar $a$, by integrating the linear MGF against an independent standard Gaussian. Centring $a^2$ therefore gives $E|a^2-Ea^2|^m\le m!(CL^2)^m$. Expanding its MGF for $|z|\le 1/(2CL^2)$ and applying Chernoff gives $P(|n^{-1}\sum(a_i^2-1)|>CL^2(\sqrt{x/n}+x/n))\le2e^{-x}$. The ordinary linear Chernoff bound applies to the mean. A $1/4$-net of a $d$-sphere has at most $9^d$ points (disjoint-ball volume comparison), and the operator norm of a symmetric form is at most twice its maximal absolute net evaluation. Use $x=C[d\log(ep)+t]$ and sum over at most $p^d$ sets in each dimension. Since $\max(1,q)\log(ep)+t=o(n)$ the linear term is absorbed. The same scalar argument for $U_i^2$ and (R1) for $\bar U$ give
$$|\bar U|\le K\sqrt{2t/n},\qquad |\|e\|^2-N|\le C K^2(\sqrt{nt}+t). \tag{4}$$
Use $\|e\|^2=\sum U_i^2-n\bar U^2$. Thus (3)–(4) are joint-law events without a condition on $X$.

On (3), the centred Gram in whitened coordinates is within $\delta_n=h_n+h_n^2$ of $I$. Sample variances are between half and twice their population values, and the standardised Gram has minimum eigenvalue at least $g_0=c_\psi/8$ by A5 and diagonal rescaling. The same comparison for the signal direction and A6 give $\|\mu\|^2\le2n\bar\kappa$. Also for any affine function $g$ supported on the window,
$$E_x g(x)^2\le 2 n^{-1}\textstyle\sum_i g(x_i)^2. \tag{5}$$
Indeed its uncentred empirical Gram in intercept and whitened population-centred coordinates has diagonal blocks $1,I+O(h_n)$ and off-diagonal block $\bar u_T$, hence minimum eigenvalue at least $1-2h_n$. These arguments also give the design-only conclusions of L-DES. By (4), $\|Y\|^2\le Cn$. Consequently the right side of (1) is bounded by a constant $D$ independent of $B,c_w$ on these events. We use $D$ only after the design bound and never treat a random determinant as independent of a residual.

**Score lemma.** Put $W_T=n^{-1/2}\sum_i u_{i,T}U_i$. For unit $a$, the product $\xi=a^\top u_T U$ has zero mean by projection and variance at most $\varkappa$ by (R2). For $b_1=4LK$, elementary Young and Cauchy–Schwarz inequalities and the squared-variable bound used above give $Ee^{|\xi|/b_1}\le\sqrt2$. Thus $E|\xi|^m\le 2m!b_1^m$. For $|z|\le1/(4b_1)$, summing the MGF series from degree three and using $\log(1+x)\le x$ gives
$$\log Ee^{z\xi}\le \varkappa z^2/2+3b_1^3|z|^3.$$
Taking products over rows gives
$$\log Ee^{\theta^\top W_T}\le \varkappa\|\theta\|^2/2+3b_1^3\|\theta\|^3/\sqrt n,\qquad \|\theta\|\le\sqrt n/(4b_1). \tag{6}$$
This holds also for a coordinate block of any population whitening of $T$. In particular, for $T=S_0\cup J$, take its first block to whiten $S_0$ and its last block to whiten the population residuals of the columns in $J$ on $S_0$. This is a deterministic invertible triangular change of basis with identity covariance; denote the second block score by $W_{J|0}$.

Two consequences suffice. First, on an event of failure probability $Ce^{-t}$, for all $T$ and $J$ in these ranges,
$$\|W_T\|\le C\sqrt{|T|\log(ep)+t},\qquad \|W_{J|0}\|\le C\sqrt{|J|\log(ep)+t}. \tag{7}$$
For a specified $d$-dimensional vector, (6) gives $P(a^\top W>C\sqrt{x})\le e^{-2x}$ for $x=O(q\log(ep)+t)$ by taking $\|\theta\|$ proportional to $\sqrt x$, since this is $o(\sqrt n)$. Use a $1/2$-net ($5^d$ points, norm bounded by twice the net maximum) and then a union bound at $x=C'[d\log(ep)+t]$. There are at most $p^j$ second blocks of dimension $j$ with the fixed anchor. For $S_0=\emptyset$ the anchor block is absent. A dimension-zero vector needs no estimate.

Second, with $R=(\log n)^2$, $v_n=\varkappa+48b_1^3R/\sqrt n$ and $0<\lambda\le1$, $\lambda v_n<1$,
$$ E[e^{\lambda\|W\|^2/2};\,\|W\|\le R]\le (1-\lambda v_n)^{-d/2}+e^{-R^2}. \tag{8}$$
For $g\sim N_d(0,I)$ integrate $e^{\sqrt\lambda g^\top W}$. On $\|g\|\le8R$, (6) bounds the inner expectation with the indicator discarded by $e^{\lambda v_n\|g\|^2/2}$. Outside this ball the indicator gives $e^{R\|g\|}\le e^{\|g\|^2/8}$. Another $e^{\|g\|^2/8}$ and Markov give outer integral at most $2^{d/2}e^{-8R^2}\le e^{-R^2}$ as $d=O(\log n)$. In particular $v_n-\varkappa=o(1/\log n)$. All vectors in (7) have norm below $R$ eventually.

**From population scores to sample projections.** For $T$, write $H=n^{-1}\sum(u_i-\bar u)(u_i-\bar u)^\top$, $s_T=W_T-\sqrt n\,\bar u\,\bar U$. Then $\|P_Te\|^2=s_T^\top H^{-1}s_T$. In block coordinates for $S_0\cup J$ we have exactly
$$ \|(P_T-P_0)e\|^2=(s_J-H_{J0}H_{00}^{-1}s_{0})^\top H_{JJ\cdot0}^{-1}(s_J-H_{J0}H_{00}^{-1}s_{0}). \tag{9}$$
Here $P_0=P_{S_0}$ and $H_{JJ\cdot0}$ is the Schur complement. These identities follow from the normal equations for the centred columns; invertibility follows from (3). All inverse norms are at most $(1-\delta_n)^{-1}$ (the inverse Schur complement is a principal block of $H^{-1}$). Also $\|H_{J0}\|\le\delta_n$. Let $L_n=C\sqrt{\max(1,q)\log(ep)+t}$ dominate (7). Subtracting the population scores changes either score vector by at most $d_n=2h_n K\sqrt{2t}+2\delta_n L_n$ eventually. It follows uniformly on (3),(4),(7) that
$$
 |\|P_Te\|^2-\|W_T\|^2|+
 |\|(P_T-P_0)e\|^2-\|W_{J|0}\|^2|
 \le C[\delta_n L_n^2+L_nd_n+d_n^2]=o(1), \tag{10}
$$
where the second term applies to an anchored set. Indeed $h_n=O(\log n/\sqrt n)$ and $L_n=O(\log n)$ for fixed $B,c_w$. In particular $Q_T\ge \|(I-P_T)e\|^2\ge n(1-\epsilon'_n)$ for every $T\supseteq S_0$ in the window, with deterministic $\epsilon'_n=O_{B,c_w}(\sqrt{\log n/n}+\log^2 n/n)=o(1/\log n)$. This also implies $Y\ne0$ since $\|Y\|^2\ge\|(I-P_0)e\|^2$. Write $\mathcal E_t$ for the joint event above, of failure probability at most $Ce^{-t}$.

## 3. Sums of model odds on the capped window

For $J\subset S_0^c$, $j=|J|\le\bar m_n$, $T=S_0\cup J$, set $B_J=\ell(T)/\ell(S_0)$, so $B_\emptyset=1$. These scores include every superset needed to compare a model to its union with the truth. From (1) and nested OLS,
$$0\le Q_0-Q_T\le \|(P_T-P_0)e\|^2+D.$$
In this formula $Q_0=Q_{S_0}$ and the signal belongs to the anchor space. Use $\log(1+x)\le x$, the lower bound on $Q_T$, (10), and the determinant floor *pointwise*, before integration. For deterministic $a_n\ge1$ with $a_n-1=o(1/\log n)$, on $\mathcal E_t$ this gives
$$
 B_J\le C\,\frac{w(s_0+j)}{w(s_0)}[c_D(n+1)]^{-j/2}
       \exp(a_n\|W_{J|0}\|^2/2),\qquad \|W_{J|0}\|\le R. \tag{11}
$$
One may take $a_n=(1+.02/n)/(1-\epsilon'_n)$. The $O(1)$ cost from $D$ is absorbed in $C$. No MGF of a sample-selected subspace conditional on $X$ is used.

Let $V_{>h}$ denote the sum of $B_J$ over $h<j\le\min(\bar m_n,p-s_0)$. For $0<\lambda<1$ with $\lambda a_n\le1$ and $\lambda a_n v_n<1$, subadditivity of $x^\lambda$, (11), (8) and (2) imply
$$
 E[\mathbf1_{\mathcal E_t}V_{>h}^{\lambda}]
 \le C\sum_{j>h}(j+1)^s
 \left\{C p^{1-\lambda} n^{-\lambda/2}(1-\lambda a_n v_n)^{-1/2}\right\}^{j}. \tag{12}
$$
In detail, with $N_j=\binom{p-s_0}{j}$ the weight-times-count is $(N_j w(s_0+j)/w(s_0))^\lambda N_j^{1-\lambda}\le2(j+1)^s p^{j(1-\lambda)}$. The harmless $e^{-R^2}$ in (8) is absorbed by increasing $C$. There is no factor $(\log n)^{s_0/2}$ from the anchor, since (9) leaves a $j$-dimensional score. All constants in (11),(12) can be chosen independently of $c_w,B$ after increasing the onset. For the near-critical choice below, $\lambda a_n=(1-1/\log n)/v_n\le1$ also at $\varkappa=1$. The fixed choice leaves a strict gap.

**Density tail.** Choose a fixed $\lambda_d$ strictly between $2A/(2A+1)$ and $1/\varkappa$, possible exactly under the fixed bound of L-30. For large $n$ the last factor of (12) is bounded, and the expression in braces is $O(n^{-\xi})$, $\xi=\lambda_d/2-A(1-\lambda_d)>0$. Since $(j+1)^s\le e^{sj}$, the sum is at most $C n^{-\xi(h+1)/2}$ for all integers $h\ge0$ eventually. Choose $h=\lceil D_1 t/\log n\rceil$ with fixed $D_1$ such that $\xi D_1/2>5$. Each $S$ has at most $s_0$ missing anchor predictors. With $T=S\cup S_0$, monotonicity, (2) and determinant interlacing give
$$\ell(S)/\ell(T)\le F_n:=(2p)^{s_0}(n+1)^{s_0/2}.$$
At most $2^{s_0}$ sets $S$ give the same $T$. If $|S|>s_0+h$, then $j>h$. Since $\Pi^w(S)\le\ell(S)/\ell(S_0)$, this bounds the large-size posterior mass by $2^{s_0}F_n V_{>h}$. For $t=B\log n$ with $B\ge B_0=2+(A+1)s$, the prefactor is at most $C e^t$ for large $n$. Markov at power $\lambda_d$ now bounds the probability on $\mathcal E_t$ that the mass exceeds $e^{-t}$ by $C e^{2\lambda_d t} e^{-5t}\le C e^{-t}$. This is valid even when $h$ exceeds the cap, in which case the mass is zero.

**Selection tail.** Take $t=\log n$ and $\lambda_n=(1-1/\log n)/(a_n v_n)$, so $\lambda_n^{-1}=\varkappa+O(1/\log n)$, $\lambda_n>0$ and $<1$ for all large $n$. Its brackets in (12) are
$$ q_n=C p^{1-\lambda_n}n^{-\lambda_n/2}\sqrt{\log n},\qquad
 q_n^{1/\lambda_n}\le C' r_{n,\varkappa}. \tag{13}$$
Indeed the left side after taking this power is $C^{1/\lambda_n}p^{1/\lambda_n-1}n^{-1/2}(\log n)^{1/(2\lambda_n)}$, and $\log p\le A\log n$. As $\vartheta>0$, $q_n\to0$. For each fixed $h\ge0$, sum the series starting at $h+1$ in (12) to obtain $C_h q_n^{h+1}$, e.g. by using $q_n\le1/2$ on the remaining powers. Markov yields
$$V_{>h}\mathbf1_{\mathcal E_{\log n}}=O_P(r_{n,\varkappa}^{\,h+1}). \tag{14}$$
Varying $\lambda_n$ causes no loss of tightness since it is bounded below by a positive constant. The finite possibilities for $s_0\le s$ allow maxima of the constants. The cutoff $h=0$ bounds the entire strict-superset odds. This controls auxiliary scores whether or not the enlarged model is admitted.

## 4. Part I(i) · The density core

Use the fixed-$\lambda_d$ tail and discard models larger than $s_0+h$. For a remaining model put $\Delta_S=\|(I-P_S)\mu\|^2$ and $T=S\cup S_0$. On $\mathcal E_t$, (7),(10) imply $\|P_T e\|^2\le C[(2s+h)\log(ep)+t]\le C_1t$ whenever $T$ is used here. This uses $h=\lceil D_1t/\log n\rceil$ and $B\ge B_0$. The constant $C_1$ is independent of $c_w,B$. Since $(I-P_S)\mu$ lies in $\operatorname{col} X_T$,
$$
 \operatorname{RSS}_S=\|e\|^2-\|P_Se\|^2+
 \Delta_S+2\langle e,(I-P_S)\mu\rangle,\qquad
 |\langle e,(I-P_S)\mu\rangle|\le\sqrt{C_1t\Delta_S}.
$$
Also $Q_0\le\|e\|^2+D$ and $2b+Q_0\le 2n$ eventually by (1),(4), $b=O(1)$. For $\Delta_S>\Lambda t$ choose fixed $\Lambda\ge\max(64C_1,8D,200)$ large enough that $Q_S-Q_0\ge\Delta_S/2$ and $\nu\log(1+\Lambda t/(4n))\ge4t$ eventually; the limiting coefficient in the last inequality is $\Lambda/8$. Thus
$$
 \sum_{\rm small,\ far}\Pi^w(S)\le (n+1)^{s_0/2}e^{-4t}\sum_S w(|S|)/w(s_0)\le C e^{-3t}.
$$
This covers misspecified small models, including the empty one.

On the remaining small models $\Delta_S\le\Lambda t$, the same identity and (1) give $|Q_S-\|e\|^2|\le C_2t$. The ridge centre obeys
$$
 \|M_SY-\mu\|\le\|(I-P_S)\mu\|+\|P_Se\|+\|(P_S-M_S)Y\|
 \le C_3\sqrt t.
$$
Here the last term is at most $(1+g_0^{-1})\|Y\|/n$, from (1)'s spectral calculation. By (4), $|(2b+Q_S)/n-1|\le C_4\sqrt{t/n}$. For the inverse-gamma draw in §1, the Gamma MGF $(1-z)^{-\nu}$ yields
$P(|G-\nu|>2\sqrt{\nu t}+2t)\le2e^{-t}$ (P1/X §0, or direct Chernoff). Hence conditionally on each such $S$, except with posterior probability $2e^{-t}$, $|v-1|\le C_5\sqrt{t/n}$ and $v\le2$. Given this draw the squared displacement from the centre divided by $v$ is stochastically bounded by $\chi^2_{|S|}$ by §1. Its MGF gives $P(\chi^2_{|S|}>2|S|\log2+4t)\le e^{-t}$, including rank zero. Since $|S|\le s+h\le C t$, this proves $\|X_S\theta-\mu\|^2\le C_6t$ outside conditional mass $3e^{-t}$ uniformly in the good models.

Let $g(x)$ be the difference between the fitted affine predictor (with its plug-in intercept) and the population affine predictor in unit-noise coordinates. The plug-in intercept makes the sample mean of this difference $\bar U$. Thus $n^{-1}\sum g(x_i)^2=\bar U^2+\|X_S\theta-\mu\|^2/n$. Its slopes are supported on $S\cup S_0$. By (5) and (4), $E_x g(x)^2\le C_7t/n$. For the working normal conditionals, L-HELL gives $d_H^2\le(v-1)^2+E_x\min(1,g(x)^2/4)$. This evaluates distance from the signed target $f_0$, which has the same design marginal and unit working variance. Therefore, for some fixed $C_8\ge1$ independent of $B,c_w$, except on data probability $Ce^{-t}$ the posterior mass with $d_H^2>C_8 t/n$ is at most $Ce^{-t}$. This used the design concentration on the full capped window for population prediction, so the support of the draw presents no conditioning issue. Set $t=(M/C_8)\log n$, $M_0=C_8B_0$ (increased if needed), $c_H=1/(2C_8)$. Absorbing the fixed multiplicative constants at sufficiently large $n$ proves both inequalities in Part I(i). The onset may depend on $M,c_w$.

## 5. Part I(ii) · The selection core

Use $t=\log n$. Write $h_*=j_0^\varkappa$, and
$$ C_*=2s_0+3[Ah_*+s_0+\log(h_*+1)+1],\qquad
 C_{\rm sel}=4\left\{\max_{1\le s_0\le s}\max(4\varkappa C_*,32[s_0(A+1)+2])\right\}^{1/2}, \tag{15}$$
where each term in the maximum uses its own $h_*$. We next obtain the small-window noise bound without a conditional chi-square law. For $T=S_0\cup J$, $|J|\le h_*$, $d\le s+h_*$ is fixed. On $\mathcal E_t$, $\|P_Te\|^2\le\|W_T\|^2+o(1)$ by (10). Use (8) at $(1-1/\log n)/v_n$ and count at most $(h_*+1)p^{h_*}$ sets. The probability on $\mathcal E_t$ of any squared norm above $\varkappa C_*\log n-o(1)$ is at most
$$ C(h_*+1)n^{Ah_*}(\log n)^{(s+h_*)/2}n^{-C_*/2+o(1)}=o(1),$$
since $C_*/2>Ah_*+1$. Only the unions in the working window need be counted. Consequently with probability tending to one, for every underfit with at most $h_*$ false positives,
$$N_S:=\|(P_T-P_S)e\|^2\le\|P_Te\|^2\le\varkappa C_*\log n. \tag{16}$$
The slack in this fixed-rank union bound avoids increasing the signed threshold.

For any such $S$ missing a member of $J_n$, the OLS approximation cost can be calculated using the raw, population-standardised columns. Put $b_j^{\rm sgn}=\beta_j^{\mathcal C}\operatorname{sd}(x_j)/\sigma_{\mathcal C}$ (signed). Minimising the empirical squared residual over the columns of $S$ yields, by (3) and L-31 on $T$,
$$ \Delta_S\ge n(1-\delta_n)\varphi^2\sum_{j\in S_0\setminus S}(b_j^{\rm sgn})^2
 \ge(1-\delta_n)C_\beta^2\log(p\sqrt n)\ge(C_\beta^2/16)\log n.$$
The first bound uses the centred quadratic form, for which the coefficients on the missing coordinates are fixed in the minimisation. Write $L_\beta=C_\beta^2/16$. By (15), $L_\beta>4\varkappa C_*$ and $L_\beta>32[s_0(A+1)+2]$. With $V_S=\|(P_T-P_S)Y\|^2$, the reverse triangle inequality and (16) give $V_S\ge\Delta_S/4$. Deterministically $Q_S-Q_T\ge V_S-D$ by (1). For $T\supset S_0$, $2b+Q_T\le2b+\|e\|^2+D\le2n$. Since $t=\log n$ and $L_\beta$ is fixed, monotonicity in $V_S$ gives, eventually,
$$\nu\log\frac{2b+Q_S}{2b+Q_T}
 \ge (n/2)\log\{1+(L_\beta\log n/4-D)/(2n)\}\ge (L_\beta/32)\log n.$$
Indeed the asymptotic coefficient on the left-hand lower bound is $L_\beta/16$. With the prior and determinant cost at most $F_n\le n^{s_0(A+1)}$ for large $n$, we have $\ell(S)/\ell(T)\le n^{-2}$ throughout this class.

For more than $h_*$ false positives use the general cost $F_n$ from §3. Each union has at most $2^{s_0}$ preimages. The posterior mass of all models missing at least one strong member is bounded, on the event just proved, by
$$
 2^{s_0}n^{-2}(1+V_{>0})+2^{s_0}F_n V_{>h_*}.
$$
Here $\ell(S_0)$ is a valid lower bound for the capped normalisation even when $T$ itself is outside the cap. By (14), the second term is $O_P(F_n r_{n,\varkappa}^{\,h_*+1})$. Since $h_*\vartheta>(A+1/2)s_0$,
$$F_n r_{n,\varkappa}^{h_*}\le C n^{(A+1/2)s_0-h_*\vartheta}(\log n)^{\varkappa h_*/2}=o(1).$$
Thus the mass in (a) has the claimed complement rate (zero exactly for empty $J_n$). Under L-07(b), $J_n=S_0$ eventually; the only remaining wrong models are strict supersets, of mass at most $V_{>0}=O_P(r_{n,\varkappa})$ by (14). This proves (b). For any posterior the inclusion-coordinate error is at most its mass outside $S_0$. If this mass is less than $1/2$, the true model is the unique mode and exactly its coordinates have PIP greater than $1/2$ (L-POST). Since $r_{n,\varkappa}\to0$, the HPM and MPM claim follows. All data exceptions used in this section have probability tending to zero. No bound on the uncapped model-size tail was used.

## 6. Part II · Reduction to the moment matrix

Let $H_n=n^{-1}[\mathbf1,X^{\rm raw},y]^\top[\mathbf1,X^{\rm raw},y]$ in raw units. Under the reference law $G_n$, the designs have their actual row distribution, and the responses have conditional independent normal residuals with the same population projection coefficients and residual variance as the actual law $P_n$. Write $G^H,P^H$ for their matrix laws at $n$. The internal comparison inequality (K) is (17) below. We prove it for constants $C,c>0,\,0<\gamma\le1$ independent of $n,p$,
$$P^H(B)\le C G^H(B)^\gamma+C e^{-cn}\quad\text{for every measurable }B. \tag{17}$$

**Transfer.** The first row and the products in $H_n$ give all design and response means, variances, centred Grams and cross-products, including the information needed to determine dropped columns and constant responses. The mixture weights and the conditional Gaussian/inverse-gamma coefficient and variance laws in the raw coordinate fit are thus determined (P1 proposition closed, wave2/M §3, and the intercept map $\bar y-\bar x^\top b$). The deterministic marginal $P_x$ and target parameters are common to the experiments, so Hellinger losses and the posterior probabilities of their level sets are measurable functions of $H_n$. The same is true of all model events and the failure convention. Under $G_n$, L-01 holds, L-10 gives L-02, and the candidate design, signal, variance and beta-min constants are identical. Apply wave2/D §6 and wave2/S Steps 0–5 with their *original* posterior and rate. If $B$ is the density bad event with cutoff $n^{-c_H^{\rm ref}M}$, its reference probability is at most that same number. Substitution into (17) gives at most $n^{-\eta c_H^{\rm ref}M}$ eventually for fixed $0<\eta<\gamma$. The bad event with the latter posterior cutoff is smaller. For $\eta\le0$ the displayed inequality in the signed quantifier is trivial. For selection, for any $\epsilon>0$ use the reference tightness bound with tail probability $(\epsilon/(2C))^{1/\gamma}$ and absorb $Ce^{-cn}$ in $\epsilon/2$. This preserves $O_P(r_n)$, each selection threshold and all deterministic implications in L-POST. Failure probabilities are included among the transferred data events as in the reference proofs.

**Internal family (FG).** Fix $k,C_0,c_0,a_0$ as in signed §2.3. Suppress row subscripts. We require an i.i.d. representation
$$x=B_n^\top w+L_n^\top z,\quad w=(1,W^\top)^\top,\quad U=V+a_ne,\quad E[wU]=0,\quad EU^2=1,$$
with $\|W\|,|V|\le C_0$, $Eww^\top\succeq c_0 I$, $a_n\ge a_0>0$, $z,e$ independent standard normals (vector/scalar) independent of $(W,V)$. In particular $a_n\le1$. The law of $(W,V)$ may depend on $n$.

**Kernel.** Stack $w_i^\top$ as the matrix $D_w$, and choose a measurable orthonormal basis $O$ of its column space (Gram–Schmidt on its ordered columns, skipping zeros). Put $r=\operatorname{rank}D_w\le k+1$, $d=n-r$, $T=O^\top U$, $V_*=(\|(I-OO^\top)U\|^2-d)/\sqrt{2d}$. Here $U$ also denotes the vector of standardised residuals. Given $D_w$, any two residual vectors with the same $(T,V_*)$ are related by an orthogonal row rotation fixing $\operatorname{col}D_w$ pointwise. The construction of $H_n$ commutes with this rotation applied to the residual and the Gaussian innovation matrix $Z$ together; $\mathbf1$ is fixed. Given $(D_w,U)$, $Z$ has independent standard normal entries in both experiments. Thus there is one common probability kernel $K_B(D_w,T,V_*)\in[0,1]$ giving the conditional probability of $H_n\in B$. Concretely, take residual representative $OT+\sqrt{d+\sqrt{2d}V_*}\,o_\perp$ where $o_\perp$ is obtained by completing $O$ using the coordinate vectors, then integrate over $Z$. The boundary of zero radius causes no exception. Here $d\ge n-k-1>0$ eventually. This argument never needs $X$ to have row rank $n$ or a bound on $p/n$.

**Chi-square densities.** For use on both sides, if $D\sim\chi^2_m$, its density $f_m$ is proportional to $x^{m/2-1}e^{-x/2}$, with mode $x_0=m-2$ for $m>2$. Since $ED=m$, $\operatorname{Var}D=2m$, Chebyshev puts fixed positive mass in $[m-3\sqrt m,m+3\sqrt m]$, so $f_m(x_0)\ge c/\sqrt m$. For $|x-x_0|\le x_0/2$,
$$\log[f_m(x)/f_m(x_0)]=(x_0/2)(\log(1+u)-u)\ge-C(x-x_0)^2/m,\quad u=(x-x_0)/x_0.$$
Integrating this lower bound on $|x-x_0|\le\sqrt m$ also proves $f_m(x_0)\le C/\sqrt m$. Consequently $\sqrt{2m}\,f_m(m+\sqrt{2m}v)\ge c e^{-C R^2}$ uniformly for $|v|\le R$, $1\le R\le c_1\sqrt m$ with sufficiently small fixed $c_1$. All constants here are absolute for large $m$.

**Actual and reference central densities in (FG).** Given $(D_w,V_1,\ldots,V_n)$, $T$ and the perpendicular Gaussian residual are independent. The first has covariance $a_n^2 I_r$ and density at most $(2\pi a_n^2)^{-r/2}$. Rotate the perpendicular mean to the first coordinate. Its squared norm divided by $a_n^2$ is the sum of a possibly noncentral squared one-dimensional normal and an independent central $\chi^2_{d-1}$. Convolution cannot increase the latter's supremum $C/\sqrt d$. Rescaling to $V_*$ multiplies this density bound by $\sqrt{2d}/a_n^2$. Hence the joint density given $D_w$, after mixing out all locations, is uniformly bounded by $C(k,a_0)$. Under the reference, $T\sim N_r(0,I)$ and $\sqrt{2d}V_*+d\sim\chi^2_d$ independently given $D_w$. On the box $\{\|T\|\vee |V_*|\le R\}$ the reference joint density is at least $c e^{-C R^2}$ for $1\le R\le c_2\sqrt n$, uniformly in $D_w$. This follows from the preceding density calculation and bounded $r$.

**Actual tails in (FG).** With probability at least $1-Ce^{-cn}$ the empirical $D_w^\top D_w/n\succeq(c_0/2)I$. Indeed every centred Gram entry is a bounded i.i.d. average, and a fixed small entry error implies the required operator error in fixed dimension. The bounded-variable Chernoff bound follows, for centred bounded $X$, by bounding its MGF by the chord of the exponential on its range (equivalently the second log-MGF derivative is a tilted variance bounded by one quarter the squared range). On this Gram event $\|T\|^2\le 2\|n^{-1/2}\sum_i w_iU_i\|^2/c_0$. Each coordinate of $wU$ has mean zero. Its bounded $wV$ component is centred, and conditionally on $(W,V)$ its other component has Gaussian MGF bounded by $e^{Cz^2}$. The same bound therefore holds for the whole coordinate. Fixed-dimensional union and Chernoff give $P(\|T\|>R)\le Ce^{-cR^2}+Ce^{-cn}$ for all $R\ge1$. Also $U$ is centred sub-Gaussian with a uniform constant, since $V$ is bounded and centred and $a_n\le1$. Applying the squared-variable series argument of (3) gives
$$ P\left(\left|\sum(U_i^2-1)\right|>z\right)\le 2\exp[-c\min(z^2/n,z)].$$
Now $\sqrt{2d}V_*=\sum(U_i^2-1)-\|T\|^2+r$. For $1\le R\le c_2\sqrt n$, the first sum exceeds a fixed multiple of $\sqrt n R$ with probability at most $Ce^{-cR^2}$. The squared score exceeds such a threshold with probability at most $Ce^{-c\sqrt n R}+Ce^{-cn}\le Ce^{-c'R^2}+Ce^{-cn}$. Fixed $r$ is absorbed for large $n$. Thus the unconditional probability outside the comparison box is at most $Ce^{-cR^2}+Ce^{-cn}$. No conditional concentration of $T$ about zero given $D_w$ is asserted.

Integrate the common kernel inside the box with the conditional density bounds, using the same $D_w$ marginal, and outside using this last tail. With $g=G^H(B)$ obtain
$$P^H(B)\le C e^{C_1R^2}g+C e^{-c_3 R^2}+C e^{-c n}.$$
For $0<g\le1$ take $R^2=\log(1/g)/(C_1+c_3)$ clipped to $[1,c_2^2n]$. In the interior both main terms have order $g^\gamma$, $\gamma=c_3/(C_1+c_3)$. At the lower clip $g^\gamma$ is bounded away from zero. At the upper clip $e^{C_1R^2}g\le g^\gamma$ and the other term is exponentially small. For $g=0$ take the upper endpoint. This proves (17) for (FG) with constants depending only on its four bounds.

**The two Gaussian conditional families.** Under L-32 take $w=(1,W)$, $\pi_{\min}=\min_tP(W=t)>0$. Common conditional covariance gives
$$X_G=b_0+b_1W+LZ,\qquad y=m(W)+D^\top(X_G-b_0-b_1W)+\tau e.$$
To see independence, regress $y$ on the innovation within each Gaussian cell. The joint covariance and the regression coefficient are the same in each cell, and the standardised Gaussian innovations have the same product law given each $W$. Let $h=m-\operatorname{proj}_{(1,W)}m$ in population $L^2$. It is orthogonal to $w$, hence also to $X_G$ by its affine conditional mean. Subtracting $h+\tau e$ leaves an affine candidate function, so $U=h/\sigma_{\mathcal C}+(\tau/\sigma_{\mathcal C})e$. Projecting onto $w$ has error no greater than using the midpoint of the range of $m$. Therefore $Eh^2\le C_0^2\tau^2/4$, $\max|h|\le (Eh^2/\pi_{\min})^{1/2}$ and $\sigma_{\mathcal C}^2=Eh^2+\tau^2$. In (FG) take $a_0=(1+C_0^2/4)^{-1/2}$, $|V|\le C_0/(2\sqrt{\pi_{\min}})$, and $c_0=\lambda_{\min}\sum_t\pi_t(1,t)^\top(1,t)>0$. The observed $W$ needs no Gaussian innovation. All constants have exactly the stated dependence. The residual conditional mean is nonlinear for a nonaffine $m$ and zero for affine $m$.

Under L-43, subtracting the specified conditional mean and scaling by $\tau$ produces a standard Gaussian $e$ independent of $(H,x)$, because its conditional law is constant. The independent factor gives the candidate projection $Ec(H)+d^\top x$, whence $\sigma_{\mathcal C}^2=\operatorname{Var}(c(H))+\tau^2$. Put $k=0$, $w=1$, $c_0=1$, $V=(c(H)-Ec(H))/\sigma_{\mathcal C}$, $a_n=\tau/\sigma_{\mathcal C}$. The Gaussian design innovation is independent of $(V,e)$. The range bound gives $|V|\le C_0$ and $\operatorname{Var}(c(H))\le C_0^2\tau^2/4$ by the midpoint argument, so the same $a_0$ works. Both representations satisfy $E[wU]=0$ and $EU^2=1$. This proves (17) for (FG-H) with constants depending only on $C_0$, even for varying factor probabilities.

## 7. The Fourier bound and (FJ)

Here the design innovations are Gaussian independent of $U$, and $D_w=\mathbf1$. Equivalently use the two orbit coordinates
$$T=n^{-1/2}\sum U_i,\qquad V=n^{-1/2}\sum(U_i^2-1).$$
They determine the perpendicular squared norm $n+\sqrt n V-T^2$. The same kernel argument works with no smoothing of the residual. We prove the needed uniform actual density bound under precisely L-33.

Let $f$ be the fixed density of $U$, $\|f\|_\infty\le M_f$, support in $[-b_f,b_f]$. Put $\phi(\theta)=E\exp(i\theta^\top(U,U^2-1))$. For three independent copies, the unnormalised sum of $(U,U^2-1)$ has a bounded density. Indeed the joint density of $(u_1,u_2,u_3)$ is at most $M_f^3$. Rotate the coordinates to $(x,z_1,z_2)$ with $x=\sum u_i/\sqrt3$. With $z$ in polar coordinates $(r,\omega)$, the target is $(s,q)=(\sqrt3x,x^2+r^2-3)$. Since $dx\,r\,dr=ds\,dq/(2\sqrt3)$, integration over angle gives a density at most $\pi M_f^3/\sqrt3$. This bound holds for arbitrary bounded densities, without differentiating $f$.

In particular $\int_{\mathbb R^2}|\phi(\theta)|^6\,d\theta<\infty$. To prove this directly, let $Y,Y'$ be independent triple sums. The difference has density bounded by the preceding supremum $M_3$. Integrating $e^{-\epsilon\|\theta\|^2/2}E e^{i\theta^\top(Y-Y')}$ and using the Gaussian integral gives $(2\pi)^2 E[k_\epsilon(Y-Y')]\le (2\pi)^2 M_3$, where $k_\epsilon$ is the $N_2(0,\epsilon I)$ density. Send $\epsilon\downarrow0$ by monotone convergence. Thus the twelfth-power integrability in the sketch also follows. Lipschitz continuity of $\phi$ follows from bounded support. It and sixth-power integrability imply $\phi(\theta)\to0$ at infinity (otherwise disjoint balls of a fixed radius carry a fixed positive integral). At every nonzero $\theta$, equality $|\phi|=1$ would put the polynomial $\theta_1 u+\theta_2(u^2-1)$ in a single class modulo $2\pi$ with probability one. The preimage is countable for a nonconstant polynomial, impossible for a variable with density. Hence for every $\delta>0$, $\sup_{\|\theta\|\ge\delta}|\phi|=\rho_\delta<1$. At the origin Taylor expansion of the characteristic function of an independent difference gives $|\phi(\theta)|^2=1-\theta^\top\operatorname{Cov}(U,U^2)\theta+O(\|\theta\|^3)$; bounded support and L-33's nonsingularity yield $|\phi(\theta)|\le e^{-c\|\theta\|^2}$ on a fixed ball of radius $\delta$.

The characteristic function of $(T,V)$ thus has $L^1$ norm at most
$$ n\int_{\|\theta\|\le\delta}e^{-cn\|\theta\|^2}\,d\theta
       +n\rho_\delta^{\,n-6}\int_{\mathbb R^2}|\phi|^6 \le C_f.$$
It follows that $(T,V)$ has density bounded by $C_f/(2\pi)^2$. Explicitly, convolve its law with $k_\epsilon$. By the Fourier integral of the Gaussian and Fubini the convolution density is bounded by the stated integral divided by $(2\pi)^2$ uniformly in $\epsilon$. Integrating against nonnegative continuous compactly supported functions and taking $\epsilon\downarrow0$ proves the same domination by Lebesgue measure for the original law. The fixed distribution in L-33 makes these constants uniform in $n$.

Under the reference $T\sim N(0,1)$ independently of $n+\sqrt n V-T^2\sim\chi^2_{n-1}$. Its density in $(T,V)$ at $(t,v)$ is $\phi_N(t)\sqrt n\,f_{n-1}(n+\sqrt n\,v-t^2)$, where $\phi_N$ is the standard normal density. For $|t|\vee|v|\le R\le c_2\sqrt n$, $R\ge1$, the chi-square argument differs from its mode by at most $3+\sqrt n R+R^2\le C\sqrt n R$. Choose $c_2$ sufficiently small so the mode-relative deviation is at most $1/2$. The density estimate of §6 now gives the reference lower bound $c e^{-CR^2}$. Under the actual law, $U$ and $U^2-1$ are bounded and centred, so the bounded-variable Chernoff inequality gives $P(|T|\vee |V|>R)\le4e^{-c_fR^2}$. Integrate and clip as in §6. This proves (17) under (FJ), with constants depending only on the fixed residual law. Applying the transfer step completes both conclusions of Part II for all three families.

## 8. Signed remarks and limits of the comparison

Under A9′ the matrix laws coincide. If the imposed cap contains the original support, conditioning leaves the posterior unchanged. In general write $a_n^w=\Pi(|S|>\bar m_n\mid D)$. For any event $B$, $\Pi(B)\le\Pi^w(B)+a_n^w$ by splitting the posterior. This is the bridge in signed §2.5. More precisely (SZ) bounds by $n^{-M'}$ the probability that $\Pi(|S|>C_{\rm sz}M'\log n\mid D)>n^{-M'}$ for fixed $M'\ge1$. Its version (SZ-P) only makes this probability tend to zero. A cap used with them must be at least $C_{\rm sz}M'\log n$. The Gaussian reference has the size bound by the size lemma used in wave2/D (§2, X §4). Under (17), apply its reference bound with a larger fixed exponent, e.g. $M'/\eta$ for $0<\eta<\gamma$, to transfer the probability and relax the posterior cutoff. A qualitative transfer only yields (SZ-P). The signed bridge does not provide (SZ) or (SZ-P) under L-29 and L-30 alone. Theorem 5 controls approximations to the method's original posterior outputs. It does not chain to Part I's different inclusion probabilities or reported models. For non-Gaussian residuals the sampler guarantees from this corollary use Part II and the other hypotheses of the sampler theorem.

For Remark 5(a), the conditional integral constraints preserve mean zero and unit variance. The row likelihood ratio against the reference has first moment one and second moment at most $1+1/(4n)$, also after integrating over the unchanged design law. Independence of the rows gives a second moment at most $e^{1/4}$ for the full ratio, so Cauchy–Schwarz gives (17) with $\gamma=1/2$ even before taking the matrix statistic. The equalities with mean zero and unit variance refer to the standardised residual.

For Remark 5(b), keep the same Gaussian smoothing and bounded $W$. The uniform conditional upper and reference lower density bounds in §6 continue to hold because their proof did not require bounded shifts. With uniformly bounded fourth moments, $n^{-1/2}\sum w_iU_i$ and $n^{-1/2}\sum(U_i^2-1)$ are tight by second moments, the finite dimension and centring. The empirical Gram event still has probability tending to one. The same identities as in §6 imply tightness of $(T,V_*)$. Given $\epsilon>0$, choose a fixed box with outside probability at most $\epsilon$ for all sufficiently large $n$. On this box the ratio of conditional densities is bounded by a finite constant depending on its radius. Thus $P^H(B_n)\le C_\epsilon G^H(B_n)+\epsilon$. This transfers events of vanishing probability, and tightness by choosing the reference tail after fixing $\epsilon$. It gives II(ii) and II(i) in probability without a polynomial guarantee. Remark 5(c) is exactly the internal family proposition proved in §6.

For the lattice case the residual sum, recoverable from the sample means and fixed target coefficients, lies in a countable set under the actual experiment and has continuous reference law. A probability-one event with zero reference probability contradicts (17). For independent sign entries with $p\ge2n$, the verified theorem of Odlyzko (round-1 item 14) gives, with probability tending to one, that the only sign vectors in the row space of $X^{\rm raw}$ are the signed original rows. Full row rank also holds with probability tending to one: a subspace of dimension $j$ has at most $2^j$ cube vertices, since projection to some $j$ coordinates is injective on the subspace. Exposing rows successively bounds the probability of a dependence by $\sum_{j<n}2^{j-p}=o(1)$. Given $H_n$, a second compatible data matrix differs by a left orthogonal transformation (equal column Gram matrices define an isometry of the two column spans). Such a transformation fixes $\mathbf1$. On the row-space event each new design row is a signed original row, and full row rank forces a signed permutation, then an ordinary permutation because it fixes $\mathbf1$. Thus the unordered residual vector is determined by $H_n$. For measurability one can enumerate the finitely many sign designs in fixed order, take the first matching the design Gram and means and for which the recovered $y$ matches the full Gram. Full row rank gives $y$ uniquely from $X^\top y$ for each candidate design. Give an arbitrary value on the exceptional set. Consequently the empirical fourth moment of the standardised residual separates any fixed independent law with finite $EU^4\ne3$ from the reference, by the law of large numbers. If the fourth moment is infinite, truncate the nonnegative fourth power at a fixed level whose expectation exceeds $4$ to see that the untruncated mean exceeds $4$ with probability tending to one, while the reference mean tends to $3$. In both cases (17) would send a vanishing reference probability to a vanishing actual probability. This failure concerns the comparison used to prove Part II.

## 9. Bounded residual counterexample and the role of L-30

The following calculation proves the signed example and also shows the strict-threshold phenomenon across the parameter range. Fix $A\ge1$, inflation $v>1$, and $q\in(0,1/v)$. Put $p=\lfloor n^A\rfloor$. Take independent row primitives $B\sim\mathrm{Bernoulli}(q)$, a fair sign $E$, and $x_1,Z_2,\ldots,Z_p$ independent standard normals. Define
$$x_j=BZ_j/\sqrt q\ (j\ge2),\quad
 h(1)=\sqrt v,\quad h(0)=\sqrt{(1-qv)/(1-q)},\quad
 U=h(B)E,\quad y=x_1+U.$$
At $A=1$, $q=1/4$, $v=3$, this is exactly Prover-A's example. The construction is independent across rows. $E(U\mid x)=0$, $EU^2=1$, and the covariance of the design is $I$. The target is $\{1\}$ with signal-to-noise ratio one and standardized slope one, so A10, A5, A6 and both anchored floor and beta-min requirements hold eventually for every fixed threshold. Conditional on the gate a design direction is normal with variance at most $q^{-1}\|a\|^2$, yielding A4 with $L=q^{-1/2}$. The residual is bounded with positive conditional variances on both groups, so (R1) holds uniformly. The score variance matrix $E[xx^\top U^2]$ is diagonal with first entry $1$ and remaining entries $v$. Hence $v$ is its sharp variance ratio, already on a single null coordinate. Conditional mean and size of nonzero projected effects do not cause the failure.

Let $P$ denote projection onto the intercept and unstandardised first column in $\mathbb R^n$, $r=(I-P)U$ and $M_B=\sum B_i$. The empirical Gram of these two columns divided by $n$ tends to $I_2$; their cross-products with $U$ divided by $\sqrt n$ are tight by the two finite variances and centring. Thus $\|PU\|=O_P(1)$, and $\operatorname{RSS}_{\{1\}}/n=\|r\|^2/n\to1$. Conditional on the gates, response residuals and first column, $r^\top x_j/\sqrt n$, $2\le j\le p$, are independent centred normals of common variance $s_n^2=(nq)^{-1}\sum B_i r_i^2\to_P v$. Indeed replacing $r$ by $U$ in the sum divided by $n$ costs at most $(2\|U\|\|PU\|+\|PU\|^2)/n=o_P(1)$, and $n^{-1}\sum B_i U_i^2=vM_B/n\to qv$. For $p-1$ i.i.d. standard normals the maximum of their squares is $(2+o_P(1))\log p$: the upper bound is a Gaussian union bound, and the lower bound follows from $(1-P(|Z|>u))^{p-1}\le e^{-(p-1)P(|Z|>u)}$, integrating the standard normal density on $[u,u+1/u]$ at $u=\sqrt{(2-\delta)\log p}$. Hence the maximum squared conditional score is $(2v+o_P(1))\log p$.

Uniformly in $j\ge2$, $\|(I-P)x_j\|^2/n=1+o_P(1)$. Given the gates, $\|x_j\|^2$ has law $\chi^2_{M_B}/q$; its relative error from $M_B/q$ is $o_P(1)$ uniformly since $M_B/n\to q$, the chi-square MGF gives exponential tails for fixed relative errors, and $p$ is polynomial. Given the gates and first column, $\|P x_j\|^2$ is dominated by $\chi^2_2/q$ because the covariance on the rank-two projected space is bounded by $I/q$. Its maximum is $O_P(\log p)$. These arguments also show all nulls are retained with probability tending to one. It follows from the one-column least-squares update that the largest decrease $\operatorname{RSS}_{\{1\}}-\operatorname{RSS}_{\{1,j\}}=(r^\top x_j)^2/\|(I-P)x_j\|^2$ is $(2v+o_P(1))\log p$; every decrease is $O_P(\log p)$ uniformly.

The same uniform estimates imply that in sample-standardised coordinates the correlation of column 1 with each null is $O_P(\sqrt{\log p/n})$ uniformly (its component along the centred first column is bounded by $\|P x_j\|$ and its centred norm is of order $\sqrt n$). Thus all pair Grams have smallest eigenvalue at least $n/2$ with probability tending to one, and singleton Grams are exactly $n-1$. As $\|Y\|^2=O_P(n)$, (1) gives a uniform $O_P(1)$ perturbation of each RSS by $Q$. The log determinant cost is $\tfrac12\log n+O_P(1)$ uniformly by interlacing, the lower floor for the pairs and §1's upper bound. Also $b=O_P(1)$, $\min_{j\ge2}(2b+Q_{\{1,j\}})/n\to_P1$, and the maximum of those denominators divided by $n$ tends to one. Uniform Taylor expansion $\nu\log(1+\Delta Q/(2b+Q_{\{1,j\}}))$ has error $O_P((\log p)^2/n)$ from the quadratic remainder and $o_P(\log p)$ from the denominator approximation. Its maximum equals $(v+o_P(1))\log p$. The exact prior ratio is $w(2)/w(1)=1/(p-1)$. Therefore
$$\max_{j\ge2}\log\frac{\ell(\{1,j\})}{\ell(\{1\})}
   =\{A(v-1)-1/2+o_P(1)\}\log n.$$
For the signed example the largest odds are $n^{3/2+o_P(1)}$. Both singletons and pairs are feasible for the original method, and for every admissible size cap at least two eventually (one may take $\bar m_n=2$). The target posterior is at most one over one plus the largest pair odds, tending to zero in the strict case $A(v-1)>1/2$. This constructs a failure for each strict excess and does not claim failure for every individual design or for a cap excluding all additions. A separate checked instance with a Gaussian conditional error is G-c, §§1–6. Under A4 and L-29 alone Cauchy–Schwarz bounds the variance ratio by $CL^2K^2$ using fourth moments. The consequential part of L-30 is its numerical upper bound. The construction establishes its role for uniform exact selection in the strict case. Necessity for density and the boundary equality are open.

## Lemma status

| Step | Status and precise dependency |
|---|---|
| Working weights, posterior draws, equivariance and posterior summaries | Inputs from P1 proposition closed, lemmas slab, spec and prior; wave2/shared L-SCALE and L-POST. They are fixed-data identities. |
| Interlacing and ridge versus RSS | P3 lemmas det and smoother, with the uniform error (1) derived in §1. Prior counting (2) is P3 lemma prior. |
| Joint design, signal, scores, projections | Proved in §2 using the ledger rows, including centring, block residualisation, truncation, and the unconditional leading-variance MGF. |
| Intermediate and small-model density bounds | Proved in §§3–4 with auxiliary unions, positive fractional-moment slack, signed cap and conditional draw laws. Gaussian-to-Gaussian Hellinger bound is L-HELL. |
| Selection odds and pooling of wrong models | Proved in §§3 and 5. Both the exponent near $1/\varkappa$ and the enlarged anchored floor are used. |
| Gaussian reference density and selection | Inputs from Thm D, wave2/D §6, and Thm S, wave2/S Steps 0–5, solely for $G_n$. |
| Matrix transfer, orbit kernel, density bounds and all family reductions | Proved in §§6–7, including the bounded density of the triple sum and its Fourier consequence under L-33. |
| Remarks and comparison obstructions | Proved in §8. The only external combinatorial input is round-1 verified item 14 for sign vectors in a random sign-row span. The Gaussian size bridge uses the existing reference size lemma. |
| Strict-threshold counterexample | Proved in §9 for bounded errors; G-c provides an independent checked example of the same strict obstruction. |

## Checks

- **$\varkappa=1$.** The fixed interval for $\lambda_d$ stays nonempty, (13) gives $\sqrt{\log n/n}$, $h_*=\lceil(2A+1)s_0\rceil+1$, and (15) reduces to the reference selection threshold. A sub-Gaussian constant $K>1$ affects the onset of (6)–(10), not the leading constant in (8).
- **Approaching $A(\varkappa-1)=1/2$.** For each fixed parameter below the boundary, $\xi>0$ and $\vartheta>0$. The required size cutoff in the density proof and the floor $h_*$ need not be uniform as the boundary approaches. To check the signed example $s_0=5,A=2,\varkappa=1.24$, the denominator in $h_*$ is $.04$ and $h_*=626$. Substitution in (15) gives $\varkappa C_*\approx4.72\times10^3$, versus about $240$ if the same $\varkappa$ is multiplied by $C_*$ at the original window $26$.
- **Empty target and small dimensions.** $s_0=0$ gives $P_0=0$, $B_\emptyset=1$ and empty anchor blocks in (9). Part I(i) still controls both the intercept and variance when $\bar m_n=0$. Both selection assertions are conditional on $s_0\ge1$. For fixed $p$, all counts stop at $p-s_0$; no lower growth bound on $p$ entered.
- **Cap at its bounds.** At $\bar m_n=s_{\mathcal C}$ the normalising denominator still contains $S_0$; auxiliary unions outside the cap are scored but never normalised as posterior models. At $\bar m_n=\lfloor c_w\log n\rfloor$, every union has at most $q$ columns, and the $o(1)$ errors in (10) as well as $(a_n-1)\log n=o(1)$ still hold. A cap reaching the engine cap gives equality of the posteriors.
- **(FG-0) at its constants.** The calculation in §6 permits equality in the range bound, small fixed positive cell probabilities and changing common positive-definite covariance. The norm and smoothing bounds involve only $C_0$ and the three probabilities. Affine $m$ gives $V=0$, and a nonaffine $m$ changes the residual mean with constant conditional variance.
- **(FG-H) at its constants.** A level probability may tend to zero. Bounding the range in units of $\tau$ still bounds $V$ and keeps $a_n$ positive, even then. Zero range gives $a_n=1$. The number of levels does not enter the comparison exponent.
- **(FJ) at its constants.** For the standardised uniform, $\operatorname{Cov}(U,U^2)=\operatorname{diag}(1,4/5)$. The proof needs neither a lower bound on $f$ nor differentiability. Its constants may depend on the fixed entire law as allowed. The reference density bound is used only on $R\le c_2\sqrt n$; clipping supplies the exponentially small remainder.
- **Failure convention.** In Part I (3) retains all columns, and the orthogonal residual sum of squares makes the response nonconstant except on the controlled event. In Part II failure is a matrix-measurable event subject to the same transfer as the reference bound.

## Open points

No change to the signed statement or its assumptions is needed for these proofs. The original posterior for a general residual on a general admissible design remains open. Neither the exact-selection boundary $A(\varkappa-1)=1/2$ nor the necessity of the numerical variance threshold for density is settled here. A failure of the moment-matrix comparison gives no conclusion about posterior behaviour by another proof. The claims concern probability and tightness as signed, without an expectation or almost-sure selection rate.

## Citations used

- **Signed inputs.** Theory_work/Dept/b1/phase1/PROPOSAL_FINAL.md, §3 (statement above) and §2.3 (internal family); Theory_work/LEDGER.md on main, L-03–L-07, L-10, L-28–L-33, L-43 and Note 5. L-01 and L-02 enter the reference reduction and the ancillary L-29 implication.
- **Posterior algebra.** Theory_work/Wave3/W3-T03ACC/sources/P1/PROOF_v3.tex, lemmas slab, IGint, spec, prior and proposition closed; sources/P3/PROOF_v2.tex, lemmas smoother, det and prior (paths relative to the same W3-T03ACC directory for the latter). Wave2's wave2/M/PROOF.md gives the candidate-data reduction. The deterministic inputs L-SCALE, L-HELL, L-POST and L-DES are in Theory_work/Dept/wave2/shared/.
- **Cores and reference.** Theory_work/Wave3/W3-DIST/lemmas/X.md, §§1–7, and DIST12.md, §§D.1–D.4, give the reference density core; P3 sections on supersets and underfitting, and Theory_work/Wave3/W3-T03ACC/sources/W1-T03R/PROOF.md, §§4–6, give the reference selection core. Sections 2–5 above re-derive the capped versions. The original Gaussian theorems are Theory_work/Dept/wave2/D/PROOF.md, §6, and Theory_work/Dept/wave2/S/PROOF.md, Steps 0–5. The checked strict-threshold comparison example is Theory_work/Dept/a6_snr/gauss/COUNTEREXAMPLE_CHECK.md, §§1–6.
- **Verified external proof input.** Odlyzko (1988), main theorem, item 14 of Theory_work/Dept/b1/phase1/round1/CITE_VERIFY.md, for the sign-row span in §8. Gaussian integrals, the Fourier density bound, finite-dimensional nets and concentration estimates used above were derived directly or follow from the named repo inputs.
- **Assumption provenance.** The same round-1 record, items 5 (Buja et al., one adjusted coordinate), 11 (Rossell, variance inflation mechanism) and 8 (Lv–Liu, supporting), documents L-30. None supplies its numerical threshold. Item 12 (Gao–van der Vaart–Zhou) documents the noise bound in L-29. The round-2 record, Theory_work/Dept/b1/phase1/round2/CITE_VERIFY.md, V-E6, verifies the conditional Gaussian cell model of Lee–Hastie only. Both residual representations in §6 are derived here. V-E7 verifies the Gaussian-design, independent-uniform-error model of Yi–Neykov as a stronger instance of L-33. V-L10 verifies the projection sparsity condition and two sufficient routes of Bühlmann–van de Geer; sparsity in a general law is an assumption. The family references supply no posterior comparison theorem.
