<!-- PART_AB.md: F3, Team T2, 2026-12-08. §3, the preamble of §4, Part A and Part B of THM2_SHORT.md.
     The text to paste runs from "## 3. Organisation of the proof" to the line before "## Deliverables". -->

## 3. Organisation of the proof

Step 1 removes $\alpha^*$, $\sigma_*$ (Lemma A.3). On an event $\mathcal A_n$ of the raw design alone, of probability at least
$1-5n^Ae^{-c_2n/L^4}$, the standardised design has bounded energy (E), a fixed floor on $S_0$ plus at most $j_0$ nulls
(F$_\lambda$), a floor $g_0$ on $S_0$ plus at most $m^\sharp_n$ nulls (F$_w$) and, under A7′(b), the sample beta-min BM($c$)
(Part B). For every such fixed design and independent unit Gaussian noise, the posterior mass of the models that miss a
strong predictor, and under BM($c$) of all wrong models, is at most $C_{\rm FD}r_n$ in expectation at each $n\ge n_{\rm FD}$
(Theorem FD, Part C). The noise is independent of the design: Fubini, Markov and Lemma A.6 give every clause (Part D).

Where each assumption enters: A1 in Lemmas B.2, B.3 (i.i.d. rows), Steps 1–4 and Part C (normal, independent
noise); A2 in Lemma B.5 and Step 4; A3 in Lemma B.5 (o), (i), (iv) (through Lemma A.5(d)), (vi), Part C (union bounds,
Lemma A.5(d)) and Step 7; A4 in Lemmas B.2, B.3 (probability of $\mathcal A_n$) and, first clause, in the
definitions; A5 in Lemma B.5(iv); A6 in Lemma B.5(ii); A7′(a) in Lemma B.5(ii), (iii), (vi); A7′(b) in Lemma B.5(vi) and
Step 6, and through its threshold in $J_n$ for (a).

## 4. Proof

**Plan.** Part A: algebra of the posterior, valid for every data set with a defined posterior. Part B: the design event.
Part C: the fixed-design core. Part D: Theorem 2, Corollary 1 and notes 3, 5, 7, 8. Every lemma is proved here, except
the two tail bounds of Lemma C.1(a), which are cited there (Laurent and Massart 2000). The other facts used without proof
are elementary and are listed in §5. Numbers of the signed proof: Lemma A.7 is in Step 8; Lemma B.4 is inlined in the
proof of Lemma B.5(ii); Lemma B.5 has no item (v); there is no Lemma C.5, C.8 or C.9 (C.5 is step (a) of the proof of
Lemma C.6; C.8 is in Lemma C.7(b); C.9 is the first paragraph of the proof of Theorem FD, displays (C.6), (C.7)).

**Standing notation.** $C:=I_n-\mathbf 1\mathbf 1^\top/n$. For a data set $(X^r,y^r)$ with a defined posterior: $p_{\rm ret}$
is the number of predictors that are not constant in the sample; $\hat s_j^2:=\|Cx^r_j\|^2/(n-1)$;
$D_x:=\operatorname{diag}(\hat s_j)$ over the retained predictors; $X:=CX^rD_x^{-1}$ (retained columns; centred,
$\|x_j\|^2=n-1$); $s_y^2:=\|Cy^r\|^2/(n-1)>0$; $\tilde y:=Cy^r/s_y$. $K:=\min(p_{\rm ret},\lfloor n/2\rfloor)$,
$\Omega:=\{S\subseteq[p_{\rm ret}]:|S|\le K\}$. For $S\subseteq[p_{\rm ret}]$: $G_S:=X_S^\top X_S$, $H_S:=(n+1)G_S+I$,
$D_S:=\det H_S/\det(G_S+I)$ ($D_\emptyset:=1$), $Q_S:=\tilde y^\top\tilde y-n\,\tilde y^\top X_SH_S^{-1}X_S^\top\tilde y$
($Q_\emptyset:=\tilde y^\top\tilde y$). $a_0=b_0=0.01$, $\nu:=a_0+n/2$. $w(k):=\tfrac12\big/\binom{2p_{\rm ret}-1}{k}$ for
$0\le k\le p_{\rm ret}$. $N:=n-1$. In Parts A and C, $p$ stands for $p_{\rm ret}$; in Part D, on the design event,
$p_{\rm ret}=p$. Throughout $n\ge3$.

### Part A. Algebra of the posterior

**Lemma A.1 (slab integral).** Let $a\ge1$, $k\ge0$, $\mathsf A\in\mathbb R^{a\times k}$, $Y\in\mathbb R^a$, $v>0$, and put
$G=\mathsf A^\top\mathsf A$, $H=(n+1)G+I_k$, $D=\det H/\det(G+I_k)$, $Q=Y^\top Y-n\,Y^\top\mathsf AH^{-1}\mathsf A^\top Y$. Then
$$\int_{\mathbb R^k}N_a(Y;\mathsf A\theta,vI_a)\,N_k\big(\theta;0,nv(G+I)^{-1}\big)\,d\theta=(2\pi v)^{-a/2}D^{-1/2}e^{-Q/(2v)},\qquad
Q=\min_\theta\Big\{\|Y-\mathsf A\theta\|^2+\tfrac1n\theta^\top(G+I)\theta\Big\}\ge0 .$$
(For $k=0$: the integral is the first factor, $D=1$, $Q=Y^\top Y$.)

*Proof.* Let $k\ge1$. The exponent of the integrand is $-J(\theta)/(2v)$ with
$J(\theta)=\|Y-\mathsf A\theta\|^2+\tfrac1n\theta^\top(G+I)\theta=Y^\top Y-2\theta^\top\mathsf A^\top Y+\tfrac1n\theta^\top H\theta$, because
$G+\tfrac1n(G+I)=\tfrac1nH$. With $m:=nH^{-1}\mathsf A^\top Y$, completing the square gives
$J(\theta)=(\theta-m)^\top\tfrac Hn(\theta-m)+Y^\top Y-m^\top\tfrac Hnm=(\theta-m)^\top\tfrac Hn(\theta-m)+Q$. This is the minimum
formula. The constant in front of $e^{-J/(2v)}$ is $(2\pi v)^{-a/2}(2\pi)^{-k/2}\det(nv(G+I)^{-1})^{-1/2}$, and
$\int e^{-(\theta-m)^\top H(\theta-m)/(2nv)}d\theta=(2\pi)^{k/2}\det(nvH^{-1})^{1/2}$. The determinants multiply to
$\{(nv)^{-k}\det(G+I)\}^{1/2}\{(nv)^k/\det H\}^{1/2}=D^{-1/2}$. ∎

**Lemma A.2 (closed form of the posterior; this is Δ0).** For every data set with a defined posterior, the marginal
posterior of $S$ in the working model of §1.1 is
$$\Pi(S\mid D_n)=\frac{\ell_0(S)}{\sum_{T\in\Omega}\ell_0(T)},\qquad\ell_0(S):=w(|S|)\,D_S^{-1/2}\,(2b_0+Q_S)^{-\nu}\qquad(S\in\Omega).$$
*Proof.* The marginal likelihood of $S$ is
$m(S)=\iint N_n(\tilde y;X_S\beta,\sigma^2I_n)N(\beta;0,n\sigma^2(G_S+I)^{-1})\,\mathrm{IG}(\sigma^2;a_0,b_0)\,d\beta\,d\sigma^2$. By Tonelli and
Lemma A.1 ($a=n$, $\mathsf A=X_S$, $Y=\tilde y$, $v=\sigma^2$) the inner integral is
$(2\pi\sigma^2)^{-n/2}D_S^{-1/2}e^{-Q_S/(2\sigma^2)}$. Since $\int_0^\infty v^{-\mathfrak a-1}e^{-\mathfrak b/v}dv=\Gamma(\mathfrak a)\mathfrak b^{-\mathfrak a}$
(substitute $t=\mathfrak b/v$), with $\mathfrak a=a_0+n/2=\nu$ and $\mathfrak b=b_0+Q_S/2>0$,
$m(S)=(2\pi)^{-n/2}\frac{b_0^{a_0}}{\Gamma(a_0)}\Gamma(\nu)D_S^{-1/2}(b_0+Q_S/2)^{-\nu}$, which is a factor free of $S$ times
$D_S^{-1/2}(2b_0+Q_S)^{-\nu}$. The prior of §1.1 is proportional to $1/\binom{2p_{\rm ret}-1}{|S|}=2w(|S|)$ on $\Omega$. Bayes'
formula gives the claim. ∎

The two descriptions of the prior in §1.1 agree:
$\int_0^1\theta^k(1-\theta)^{p-k}\,p(1-\theta)^{p-1}d\theta=p\,\frac{k!\,(2p-k-1)!}{(2p)!}=\tfrac12\big/\binom{2p-1}{k}$.

**Lemma A.3 (invariance).** $\Pi(\cdot\mid D_n)$ depends on the data only through $(X,\tilde y)$. It is unchanged (i) when
$y^r$ is replaced by $(y^r-a\mathbf 1)/\sigma$, $a\in\mathbb R$, $\sigma>0$; (ii) when $X^r$ is replaced by any raw design with the
same standardised retained matrix, for example by $X$ itself.

*Proof.* By Lemma A.2 only $X$, $\tilde y$, $n$ and $p_{\rm ret}$ enter. (i) $C(y^r-a\mathbf 1)/\sigma=Cy^r/\sigma$ and the sample
standard deviation becomes $s_y/\sigma$, so $\tilde y$ is unchanged. (ii) $X$ is centred with $\|x_j\|^2=n-1$, so $CX=X$ and
its sample standard deviations are 1: standardising $X$ returns $X$. ∎

**Lemma A.4 (smoother and determinant).** In the setting of Lemma A.1 let $h(\lambda):=\frac{n\lambda}{(n+1)\lambda+1}$,
$f(\lambda):=\frac{(n+1)\lambda+1}{\lambda+1}$, $\mathsf M:=n\mathsf AH^{-1}\mathsf A^\top$, and let $P_{\mathsf A}$ be the orthogonal
projection onto the column space of $\mathsf A$.
- (a) $\mathsf M=h(\mathsf A\mathsf A^\top)$ and $Q=Y^\top(I-\mathsf M)Y$.
- (b) $0\preceq\mathsf M\preceq\frac n{n+1}P_{\mathsf A}$.
- (c) If $k\ge1$ and $\lambda_{\min}(G)\ge g>0$, then $\mathsf M\succeq\frac n{n+1}\big(1-\frac1{(n+1)g}\big)P_{\mathsf A}$.
- (d) If $\mathsf A'$ is $\mathsf A$ with columns adjoined, then $\mathsf M_{\mathsf A}\preceq\mathsf M_{\mathsf A'}$, hence $Q_{\mathsf A'}\le Q_{\mathsf A}$.
- (e) $D=\prod_{i\le k}f(\lambda_i(G))$, so $1\le D\le(n+1)^k$. If $\mathsf A'$ is $\mathsf A$ with $j\ge1$ columns adjoined, with determinant
  ratio $D'$: $1\le D'/D\le(n+1)^j$; and if $\lambda_{\min}(\mathsf A'^\top\mathsf A')\ge g>0$, then $D'/D\ge f(g)^j\ge\big[(n+1)(1+1/g)^{-1}\big]^j$.
- For $\mathsf A=X_S$, $Y=\tilde y$: $Q_S=\tilde y^\top(I-\mathsf M_S)\tilde y\ge0$; (d), (e) apply to $S\subseteq T$ ($\mathsf A'=X_T$, $j=|T|-|S|$).
  For $S\subseteq T$: $Q_T\le Q_S$ and $1\le D_T/D_S\le(n+1)^{|T|-|S|}$ (with equality when $T=S$).

*Proof.* (a) $\mathsf A((n+1)\mathsf A^\top\mathsf A+I)=((n+1)\mathsf A\mathsf A^\top+I)\mathsf A$, so
$\mathsf AH^{-1}=((n+1)\mathsf A\mathsf A^\top+I)^{-1}\mathsf A$ and $\mathsf M=n((n+1)\mathsf A\mathsf A^\top+I)^{-1}\mathsf A\mathsf A^\top=h(\mathsf A\mathsf A^\top)$.
(b) $h$ is increasing, $h(0)=0$, $h<\frac n{n+1}$; the eigenvectors of $\mathsf A\mathsf A^\top$ with nonzero eigenvalue span the
column space, and $\mathsf M$ vanishes on its orthogonal complement. (c) The nonzero eigenvalues of $\mathsf A\mathsf A^\top$ are
those of $G$, all $\ge g$, and $h(\lambda)=\frac n{n+1}\big(1-\frac1{(n+1)\lambda+1}\big)\ge\frac n{n+1}\big(1-\frac1{(n+1)g}\big)$ for
$\lambda\ge g$. (d) $h(B)=\frac n{n+1}(I-((n+1)B+I)^{-1})$, and inversion reverses the Loewner order, so $0\preceq B_1\preceq B_2$
gives $h(B_1)\preceq h(B_2)$; apply it to $\mathsf A\mathsf A^\top\preceq\mathsf A'\mathsf A'^\top$ and use (a). (e) $H$ and $G+I$ are
polynomials in $G$, so $D=\prod_if(\lambda_i(G))$; $f$ is increasing with $f(0)=1$ and $f<n+1$. Order eigenvalues
increasingly and write $G'=\mathsf A'^\top\mathsf A'$. $G$ is a principal submatrix of $G'$, so by Cauchy interlacing
$\lambda_i(G')\le\lambda_i(G)\le\lambda_{i+j}(G')$ for $i\le k$. Hence
$\prod_{i\le k}f(\lambda_i(G'))\le D\le\prod_{i\le k}f(\lambda_{i+j}(G'))$. Dividing $D'=\prod_{i\le k+j}f(\lambda_i(G'))$ by the lower
bound gives $D'/D\le\prod_{i>k}f(\lambda_i(G'))\le(n+1)^j$; dividing by the upper bound gives $D'/D\ge\prod_{i\le j}f(\lambda_i(G'))$,
which is at least 1, and at least $f(g)^j$ under the floor; and $f(g)\ge(n+1)g/(g+1)$. ∎

**Lemma A.5 (prior weights and the size cutoff).** Let $p\ge2$. For $0\le k\le p-1$, $w(k+1)/w(k)=(k+1)/(2p-1-k)$. Hence:
- (a) $w(k)/w(k')\le(2p)^{k'-k}$ for $0\le k<k'\le p$.
- (b) With $q_k:=\binom pkw(k)$: $q_{k+1}/q_k=\frac{p-k}{2p-1-k}\le\frac12$ for $1\le k\le p-1$.
- (c) For $s_0\ge0$, $j\ge1$, $s_0+j\le p$: $\binom{p-s_0}j\frac{w(s_0+j)}{w(s_0)}\le2\binom{s_0+j}j2^{-j}\le2(j+1)^{s_0}2^{-j}$.
- (d) Let $1\le s_0\le K=\min(p,\lfloor n/2\rfloor)$, $R_m:=\sum_{k=m+1}^Kq_k/w(s_0)$ (empty sum $=0$) and
  $m^\sharp_n:=\min\{m\ge s_0:\ R_m\le n^{-(s_0+2)/2}\}$. Then
  $$s_0\le m^\sharp_n\le\min\Big\{K,\ s_0+\Big\lceil\frac{\log\binom p{s_0}+\frac{s_0+2}2\log n}{\log2}\Big\rceil\Big\}.$$
  $m^\sharp_n$ is a function of $(n,p,s_0)$ only. If moreover $p\le n^A$ with $A\ge1$, then
  $m^\sharp_n+s_0\le C_m\log n$, where $C_m:=2s_0+1+\frac{s_0A+(s_0+2)/2}{\log2}$.

*Proof.* $w(k)=\frac12k!(2p-1-k)!/(2p-1)!$ gives the ratio. (a) $w(k)/w(k+1)=(2p-1-k)/(k+1)\le2p$. (b) multiply the ratio by
$\binom p{k+1}/\binom pk=(p-k)/(k+1)$; $2(p-k)\le2p-1-k$ iff $k\ge1$. (c) Both factors are products over $i=0,\dots,j-1$:
$\binom{p-s_0}j\frac{w(s_0+j)}{w(s_0)}=\prod_i\frac{p-s_0-i}{i+1}\cdot\frac{s_0+i+1}{2p-s_0-i-1}=\binom{s_0+j}j\prod_i\frac{p-s_0-i}{2p-s_0-i-1}$.
Each factor of the last product is $\le\frac12$ when $s_0+i\ge1$; the only other case is $s_0=i=0$, where it is
$p/(2p-1)\le1$. And $\binom{s_0+j}j=\prod_{i=1}^{s_0}\frac{j+i}i\le(j+1)^{s_0}$. (d) $R_K=0$, so $m^\sharp_n\le K$. For
$m\ge s_0$, (b) and $q_{s_0}/w(s_0)=\binom p{s_0}$ give $q_k/w(s_0)\le\binom p{s_0}2^{-(k-s_0)}$ for $k>s_0$, so
$R_m\le\binom p{s_0}2^{-(m-s_0)}$. Let
$\tilde m:=s_0+\big\lceil\big(\log\binom p{s_0}+\frac{s_0+2}2\log n\big)/\log2\big\rceil$ (not clipped at $K$). If $\tilde m\le K$, then
$2^{-(\tilde m-s_0)}\le\binom p{s_0}^{-1}n^{-(s_0+2)/2}$, so $R_{\tilde m}\le n^{-(s_0+2)/2}$; if $\tilde m>K$, use $R_K=0$. Last claim:
$\lceil u\rceil\le u+1$, $\log\binom p{s_0}\le s_0A\log n$ and $1\le\log n$ give $m^\sharp_n+s_0\le2s_0+1+(C_m-2s_0-1)\log n\le C_m\log n$. ∎

**Lemma A.6 (posterior summaries).** Let $\pi$ be a probability on $2^{[p]}$, $S_0\subseteq[p]$, $\delta:=1-\pi(S_0)$,
$\mathrm{PIP}_j:=\pi(\{S:j\in S\})$, $\mathrm{MPM}:=\{j:\mathrm{PIP}_j>\frac12\}$, and HPM any maximiser of $\pi$. (For a data set with a defined
posterior it applies to $\Pi(\cdot\mid D_n)$ extended by zero to $2^{[p]}$ (raw $p$): no mass on sets with a dropped predictor or larger than $K$.)
1. $|\pi(B)-\mathbf 1\{S_0\in B\}|\le\delta$ for every $B\subseteq2^{[p]}$; in particular $\max_{j\le p}|\mathrm{PIP}_j-\mathbf 1\{j\in S_0\}|\le\delta$.
2. If $\pi(S_0)>\frac12$, then $S_0$ is the unique maximiser of $\pi$ and $\mathrm{MPM}=S_0$.
3. For $J\subseteq S_0$ and $j\in J$: $1-\mathrm{PIP}_j\le\pi(\{S:S\not\supseteq J\})$.

*Proof.* 1. $\pi(B)-\mathbf 1\{S_0\in B\}=\sum_{S\ne S_0}\pi(S)(\mathbf 1\{S\in B\}-\mathbf 1\{S_0\in B\})$ and each bracket is in $[-1,1]$;
take $B=\{S:j\in S\}$. 2. For $S\ne S_0$, $\pi(S)\le\delta<\frac12<\pi(S_0)$; by 1, $\mathrm{PIP}_j\ge1-\delta>\frac12$ for
$j\in S_0$ and $\mathrm{PIP}_j\le\delta<\frac12$ for $j\notin S_0$. 3. $\{S:j\notin S\}\subseteq\{S:S\not\supseteq J\}$. ∎

### Part B. The design event

In this part the rows $x_1,\dots,x_n$ are i.i.d. copies of $x\in\mathbb R^p$ with $\operatorname{Var}(x_j)\in(0,\infty)$ for every
$j$ (first clause of A4), $\zeta_j=(x_j-Ex_j)/\operatorname{sd}(x_j)$, $\zeta_i$ is the standardised $i$-th row,
$\Gamma:=\operatorname{Corr}(x)=E\zeta\zeta^\top$, and $\Gamma_T$ is its block on $T$. Constants: $c_1:=1/576$, $c_2:=10^{-5}$.

**Lemma B.1 (scalar facts).** Let $Y$ be real with $Ee^{\lambda Y}\le e^{\kappa^2\lambda^2/2}$ for all $\lambda\in\mathbb R$ ($\kappa>0$).
(i) $P(|Y|>t)\le2e^{-t^2/(2\kappa^2)}$ for $t\ge0$. (ii) $EY^{2k}\le2\,k!\,(2\kappa^2)^k$ for every integer $k\ge1$.
(iii) $EY^2\le\kappa^2$. (iv) If moreover $EZ^2=1$ and $Ee^{\lambda Z}\le e^{K^2\lambda^2/2}$ for all $\lambda$, then $K\ge1$,
$Ee^{\lambda(Z^2-1)}\le e^{16\lambda^2K^4}$ for $0\le\lambda\le1/(4K^2)$, and $Ee^{-\mu(Z^2-1)}\le e^{8\mu^2K^4}$ for $\mu\ge0$.

*Proof.* (i) $P(Y>t)\le e^{-\lambda t+\kappa^2\lambda^2/2}$ for $\lambda>0$; take $\lambda=t/\kappa^2$; the same for $-Y$.
(ii) By Tonelli and (i), $EY^{2k}=\int_0^\infty2kt^{2k-1}P(|Y|>t)dt\le4k\int_0^\infty t^{2k-1}e^{-t^2/(2\kappa^2)}dt=4k\cdot\tfrac12(2\kappa^2)^k\Gamma(k)=2\,k!\,(2\kappa^2)^k$.
(iii) $\cosh u\ge1+u^2/2$, so $1+\lambda^2EY^2/2\le E\cosh(\lambda Y)\le e^{\kappa^2\lambda^2/2}$; divide by $\lambda^2$ and let
$\lambda\to0$. (iv) $K\ge1$ by (iii). By monotone convergence and (ii), for $2\lambda K^2\le\frac12$:
$Ee^{\lambda Z^2}=1+\lambda+\sum_{k\ge2}\lambda^kEZ^{2k}/k!\le1+\lambda+2\sum_{k\ge2}(2\lambda K^2)^k\le1+\lambda+16\lambda^2K^4\le e^{\lambda+16\lambda^2K^4}$.
For the other side, $e^{-u}\le1-u+u^2/2$ for $u\ge0$ and $EZ^4\le16K^4$ by (ii), so
$Ee^{-\mu Z^2}\le1-\mu+8\mu^2K^4\le e^{-\mu+8\mu^2K^4}$. ∎

**Lemma B.2 (sample variances).** Suppose $Ee^{\lambda\zeta_j}\le e^{L^2\lambda^2/2}$ for every $j\le p$ and $\lambda\in\mathbb R$
(A4 on single predictors). Let $\mathcal E_1:=\{\tfrac12\le\hat s_j^2/\operatorname{Var}(x_j)\le2\ \text{for every }j\le p\}$. Then
$L\ge1$ and, for $n\ge3$, $P(\mathcal E_1^c)\le4p\,e^{-c_1n/L^4}$. On $\mathcal E_1$ no predictor is constant in the sample, so
$p_{\rm ret}=p$, and $\hat s_j\beta^*_j\ne0$ iff $\beta^*_j\ne0$.

*Proof.* Fix $j$, write $Z_i:=\zeta_{ij}$ (i.i.d., $EZ^2=1$), $W:=n^{-1}\sum_iZ_i^2$, $\bar Z:=n^{-1}\sum_iZ_i$. Then
$\hat s_j^2/\operatorname{Var}(x_j)=\frac n{n-1}(W-\bar Z^2)$. By Lemma B.1(iv) and Chernoff's bound: with $\mu=1/(64L^4)$,
$P(W\le\tfrac34)\le\exp(-\mu n/4+8n\mu^2L^4)=e^{-n/(512L^4)}$; with $\lambda=1/(96L^4)\le1/(4L^2)$,
$P(W\ge\tfrac43)\le\exp(-\lambda n/3+16n\lambda^2L^4)=e^{-n/(576L^4)}$. Also $Ee^{\lambda\bar Z}\le e^{L^2\lambda^2/(2n)}$, so by
Lemma B.1(i), $P(|\bar Z|\ge\tfrac12)\le2e^{-n/(8L^2)}\le2e^{-n/(8L^4)}$. Off these three events,
$n(W-\bar Z^2)\ge n(\tfrac34-\tfrac14)\ge(n-1)/2$ and $n(W-\bar Z^2)\le\tfrac43n\le2(n-1)$ (as $n\ge3$). So the two-sided bound for
$j$ fails with probability at most $4e^{-n/(576L^4)}$; sum over $j$. On $\mathcal E_1$, $\hat s_j>0$ for all $j$. ∎

**Lemma B.3 (lower isometry on sparse directions).** Let $q\ge1$ be an integer, $q':=\min(q,p)$, and suppose
$Ee^{\lambda u^\top\zeta}\le\exp\{L^2\lambda^2\operatorname{Var}(u^\top\zeta)/2\}$ for every $\lambda$ and every $u\in\mathbb R^p$ with at most
$q$ nonzero entries (A4 on sets of at most $q$ predictors). Let
$$\mathcal E_2(q):=\Big\{n^{-1}\sum_i(a+u^\top\zeta_i)^2\ge\tfrac12\big(a^2+\operatorname{Var}(u^\top\zeta)\big)\ \ \forall a\in\mathbb R,\ \forall u\text{ with at most }q\text{ nonzero entries}\Big\}.$$
If $q'\log(ep/q')\le c_2n/L^4$, then $P(\mathcal E_2(q)^c)\le e^{-c_2n/L^4}$. $\mathcal E_2(q)$ is measurable.

*Proof.* *Reduction.* $L\ge1$ (Lemma B.1(iii) with $Y=\zeta_1$). Every admissible $u$ has support inside some $T$ with
$|T|=q'$. Fix $T$; put $w:=(1,\zeta_T^\top)^\top$, $w_i:=(1,\zeta_{i,T}^\top)^\top$, $v:=(a,u_T^\top)^\top$. Then
$a+u^\top\zeta=v^\top w$, $E(v^\top w)^2=a^2+\operatorname{Var}(u^\top\zeta)=v^\top\Gamma^wv$ with
$\Gamma^w:=Eww^\top=\operatorname{diag}(1,\Gamma_T)$, and $n^{-1}\sum_i(a+u^\top\zeta_i)^2=v^\top\hat Wv$ with
$\hat W:=n^{-1}\sum_iw_iw_i^\top$. So $\mathcal E_2(q)=\bigcap_{|T|=q'}\{\hat W_T-\tfrac12\Gamma^w_T\succeq0\}$, a finite intersection
of closed conditions on the sample; this is the measurability. Let $R$ be the range of $\Gamma^w$, of dimension
$r\in[1,1+q']$, and $\mathcal N$ its kernel. For $v\in\mathcal N$, $E(v^\top w)^2=0$, so almost surely $v^\top w_i=0$ for all $i$
and all $v$ in a basis of $\mathcal N$, hence $\hat Wv=0$ on $\mathcal N$. On that almost sure event, writing
$v=v_R+v_{\mathcal N}$ and $\xi:=(\Gamma^w)^{1/2}v_R\in R$: $v^\top\hat Wv=\xi^\top B\xi$ and $v^\top\Gamma^wv=\|\xi\|^2$, where
$B:=(\Gamma^w)^{+1/2}\hat W(\Gamma^w)^{+1/2}$ (Moore–Penrose root). So it suffices that $\xi^\top B\xi\ge\frac12$ for all unit
$\xi\in R$.

*One direction.* Let $\xi_0\in R$ be a unit vector and $v_0:=(\Gamma^w)^{+1/2}\xi_0=(a,u_T^\top)^\top$. Then
$a^2+\sigma^2=1$ with $\sigma^2:=\operatorname{Var}(u_T^\top\zeta_T)$, and $\xi_0^\top B\xi_0=n^{-1}\sum_iX_i^2$ with
$X_i:=a+Y_i$, $Y_i:=u_T^\top\zeta_{i,T}$ i.i.d., $EY=0$, $EX^2=1$. By the hypothesis and Lemma B.1(ii) (with
$\kappa^2=L^2\sigma^2$; $Y=0$ a.s. if $\sigma=0$), $EY^{2k}\le2\,k!\,(2L^2\sigma^2)^k$. With
$(a+y)^{2k}\le2^{2k-1}(a^{2k}+y^{2k})$, $a^4+16L^4\sigma^4\le16L^4(a^2+\sigma^2)=16L^4$: $EX^4\le128L^4$, and
$EX^{2k}/k!\le\frac32(8L^2)^k$ for $k\ge2$. Lower tail: $Ee^{-\mu X^2}\le1-\mu+64\mu^2L^4\le e^{-\mu+64\mu^2L^4}$; Chernoff with
$\mu=1/(640L^4)$ gives $P(n^{-1}\sum X_i^2\le\tfrac45)\le e^{-n/(6400L^4)}$. Upper tail: for $0\le\lambda\le1/(16L^2)$,
$Ee^{\lambda X^2}\le1+\lambda+\frac32\frac{(8\lambda L^2)^2}{1-8\lambda L^2}\le e^{\lambda+192\lambda^2L^4}$; Chernoff with
$\lambda=1/(384L^4)$ gives $P(n^{-1}\sum X_i^2\ge2)\le e^{-n/(768L^4)}$. So
$P(\xi_0^\top B\xi_0\notin[\tfrac45,2])\le2e^{-n/(6400L^4)}$.

*Net.* Let $\mathcal N_T$ be a maximal set of unit vectors of $R$ at pairwise distance $>\frac1{10}$. The balls of radius
$\frac1{20}$ around its points are disjoint and lie in the ball of radius $\frac{21}{20}$ of $R$, so
$|\mathcal N_T|\le21^r\le21^{1+q'}$, and every unit $\xi\in R$ is within $\frac1{10}$ of $\mathcal N_T$. Suppose
$\xi_0^\top B\xi_0\in[\frac45,2]$ for all $\xi_0\in\mathcal N_T$. With the seminorm $\|\xi\|_B:=(\xi^\top B\xi)^{1/2}$ and
$\beta:=\sup\{\|\xi\|_B:\xi\in R,\|\xi\|=1\}$: $\beta\le\sqrt2+\beta/10$, so $\beta\le\sqrt2/0.9$; and
$\|\xi\|_B\ge\sqrt{4/5}-\beta/10\ge0.8944-0.1572>0.737$, so $\xi^\top B\xi\ge0.543\ge\frac12$.

*Union bound.* The number of pairs $(T,\xi_0)$ is at most $\binom p{q'}21^{1+q'}\le(ep/q')^{q'}21^{1+q'}$. Put
$\Lambda:=q'\log(ep/q')\ge q'\ge1$. The logarithm of the count is at most $(1+2\log21)\Lambda$. Hence
$P(\mathcal E_2(q)^c)\le\exp\{\log2+(1+2\log21)\Lambda-n/(6400L^4)\}\le\exp\{(\log2+1+2\log21)c_2n/L^4-n/(6400L^4)\}\le e^{-c_2n/L^4}$,
because $(\log2+2+2\log21)\,c_2<8.79\times10^{-5}\le1/6400$, as $c_2n/L^4\ge\Lambda\ge1$. ∎

**Lemma B.5 (the design event and the floors).** Consider the unit-noise problem ($\alpha^*=0$, $\sigma_*=1$, so
$b_j=|\beta^*_j|\operatorname{sd}(x_j)$) under A2 with $1\le s_0\le s$, A3, A6 and A7′(a). Put
$$q_n:=\min\{p,\lceil C_q\log n\rceil\},\qquad\mathcal A_n:=\mathcal E_1\cap\mathcal E_2(q_n),\qquad M_E:=\frac{2s^2\bar\kappa}{\varphi^2},\quad\varphi_0:=\frac\varphi2,\quad g_0:=\frac{c_\psi}8,\quad c:=\frac{C_\beta^2}{16},$$
and let $n_B(s,A,L)$ be the least integer $\ge3$ with $(C_q\sqrt n+1)(1+A\log n)\le c_2n/L^4$ for all $n\ge n_B$. Fix
$n\ge\max\{3,2s,n_B\}$ at which A4 and A5 hold on every set of at most $q_n$ predictors; this is the case for every
$n\ge\max\{3,2s,n_B,n_{C_q+1}\}$, because $\lceil C_q\log n\rceil\le(C_q+1)\log n$ for $n\ge3$. On $\{p_{\rm ret}=p\}$ write
$\theta^*:=D_x\beta^*$, $\mu:=CX^r\beta^*=X\theta^*$. Then:
- (o) $P(\mathcal A_n^c)\le4p\,e^{-c_1n/L^4}+e^{-c_2n/L^4}\le5n^Ae^{-c_2n/L^4}$.

On $\mathcal A_n$:
- (i) $p_{\rm ret}=p\ge2$, $\operatorname{supp}\theta^*=S_0$, and $s_0\le K$.
- (ii) (E) $\|\mu\|^2\le nM_E$.
- (iii) (F$_\lambda$) $\lambda_{\min}(G_{S_0\cup J})\ge(n-1)\varphi_0^2$ for every $J\subseteq[p]\setminus S_0$ with $|J|\le j_0$
  ($J=\emptyset$ included), where $j_0=\lceil(2A+1)s_0\rceil+1$; and $0<\varphi_0\le\frac12$.
- (iv) (F$_w$) $\lambda_{\min}(G_{S_0\cup J})\ge g_0$ for every $J\subseteq[p]\setminus S_0$ with $|J|\le m^\sharp_n$, where
  $m^\sharp_n$ is the cutoff of Lemma A.5(d) for $(n,p,s_0)$.
- (vi) $\theta^{*2}_j\ge b_j^2/2$ for every $j$. If $C_\beta>C_{\rm sel}(s,A)$, then
  $c>c_0(s,A)\ge\max\{4C_*(s_0,A),32[s_0(A+1)+2]\}$, and
  $J_n\subseteq J^{\rm samp}_n(c):=\{j\in S_0:\theta^{*2}_j\ge c\log n/(n\varphi_0^2)\}$. If A7′(b) holds at this $n$ with this
  $C_\beta$, then $J_n=S_0=J^{\rm samp}_n(c)$, that is, **BM($c$)**: $\min_{j\in S_0}\theta^{*2}_j\ge c\log n/(n\varphi_0^2)$.
- (vii) $\mathcal A_n\in\sigma(X^r)$; on $\{p_{\rm ret}=p\}$, $(X,\theta^*)$ and $J^{\rm samp}_n(c)$ are Borel functions of $X^r$;
  $J_n$ is deterministic.

*Proof.* (o) $q_n\le C_q\log n+1\le C_q\sqrt n+1$ and $\log(ep/q_n)\le1+A\log n$ (A3), so
$q_n\log(ep/q_n)\le c_2n/L^4$ for $n\ge n_B$. Lemmas B.2 and B.3 (with $q=q_n=q'$), $c_2\le c_1$ and $p\le n^A$ give the
bound.

(i) Lemma B.2 and A3 ($p\ge2$); $s_0\le p$, and $s_0\le s\le\lfloor n/2\rfloor$ since $n\ge2s$.

(ii) With $w:=(\beta^*_j\operatorname{sd}(x_j))_{j\in S_0}$:
$\operatorname{Var}(x^\top\beta^*)=w^\top\operatorname{Corr}(x_{S_0})w\ge\varphi^2\|w\|^2=\varphi^2\sum_{j\in S_0}b_j^2$
(A7′(a) at $J=\emptyset$), and the left side is at most $\bar\kappa$ by A6. So $b_j\le\sqrt{\bar\kappa}/\varphi$ for every $j$.
Now $\mu=\sum_{j\in S_0}\theta^*_jx_j$ with $\|x_j\|=\sqrt{n-1}$ and $|\theta^*_j|=\hat s_j|\beta^*_j|\le\sqrt2\,b_j$ on
$\mathcal E_1$. By the triangle inequality and $|S_0|\le s$:
$\|\mu\|\le\sqrt{2(n-1)}\sum_{j\in S_0}b_j\le\sqrt{2(n-1)}\,s\sqrt{\bar\kappa}/\varphi$, so $\|\mu\|^2\le nM_E$.

*An identity.* $Cx^r_j=\operatorname{sd}(x_j)\,C\zeta_{\cdot j}$, so $x_j=(\operatorname{sd}(x_j)/\hat s_j)\,C\zeta_{\cdot j}$. For
$T\subseteq[p]$ and $u\in\mathbb R^T$ put $\tilde u_j:=u_j\operatorname{sd}(x_j)/\hat s_j$ (padded by zeros). Then
$u^\top G_Tu=\|X_Tu\|^2=\sum_i(\tilde u^\top\zeta_i-\overline{\tilde u^\top\zeta})^2=\min_a\sum_i(a+\tilde u^\top\zeta_i)^2$. If
$|T|\le q_n$, then on $\mathcal E_2(q_n)$ this is at least $\frac n2\tilde u_T^\top\Gamma_T\tilde u_T$, and on $\mathcal E_1$,
$\|\tilde u\|^2\ge\frac12\|u\|^2$. So, on $\mathcal A_n$, for every $T$ with $1\le|T|\le q_n$:
$$u^\top G_Tu\ \ge\ \tfrac n4\,\lambda_{\min}(\Gamma_T)\,\|u\|^2 .\tag{B.1}$$

*Size check for (iii) and (iv).* Put $h:=\log n/\log2$, so $h\ge\log n\ge1$ and $C_q\log n=(2sA+4s+8)h$. First,
$s_0+j_0\le(2A+2)s_0+2\le2sA+2s+2\le C_q\log n$. Second, by (i), A3 and Lemma A.5(d), whose $C_m$ increases with $s_0\le s$:
$s_0+m^\sharp_n\le\big(2s+1+\frac{sA+s/2+1}{\log2}\big)\log n\le(sA+\tfrac52s+2)h\le C_q\log n$. So $T=S_0\cup J$ has
$1\le|T|\le\min\{p,\lceil C_q\log n\rceil\}=q_n$ whenever $|J|\le j_0$ or $|J|\le m^\sharp_n$.

(iii) Let $|J|\le j_0$, $T=S_0\cup J$. By A7′(a), $\lambda_{\min}(\Gamma_T)\ge\varphi^2$, and (B.1) gives
$\lambda_{\min}(G_T)\ge\frac n4\varphi^2\ge(n-1)\varphi_0^2$. $\varphi\in(0,1]$ gives $0<\varphi_0\le\frac12$.

(iv) Let $|J|\le m^\sharp_n$, $T=S_0\cup J$. By A5 at this $n$, $\lambda_{\min}(\Gamma_T)\ge c_\psi/n$, and (B.1) gives
$\lambda_{\min}(G_T)\ge c_\psi/4\ge g_0$.

(vi) On $\mathcal E_1$, $\theta^{*2}_j=\hat s_j^2\beta^{*2}_j\ge\tfrac12\operatorname{Var}(x_j)\beta^{*2}_j=b_j^2/2$ for every $j$.
$C_\beta>4\sqrt{c_0(s,A)}$ is $c>c_0(s,A)$, and $c_0(s,A)$ is a maximum over $1\le k\le s$ that includes $k=s_0$.
Let $j\in J_n$, so $\varphi^2b_j^2\ge C_\beta^2\log(p\sqrt n)/n$. Then, as $\varphi_0^2=\varphi^2/4$ and $\log(p\sqrt n)\ge\frac12\log n$:
$\theta^{*2}_j\,\frac{n\varphi_0^2}{\log n}\ge\frac{b_j^2}2\cdot\frac{\varphi^2}4\cdot\frac n{\log n}\ge\frac{C_\beta^2}8\cdot\frac{\log(p\sqrt n)}{\log n}\ge\frac{C_\beta^2}{16}=c$.
Under A7′(b) at $n$, every $j\in S_0$ is in $J_n$.

(vii) $\mathcal E_1$ is given by finitely many continuous functions of $X^r$; $\mathcal E_2(q_n)$ is measurable (Lemma B.3). On
$\{p_{\rm ret}=p\}$, $X$ and $\theta^*$ are continuous in $X^r$, and $j\in J^{\rm samp}_n(c)$ is a Borel condition on $\theta^*$. $J_n$ depends only on the law and $(n,p)$. ∎

## Deliverables

**Fixes after the checks (F4, Astra; 2026-12-09 00:00), applied to the frozen text:** l.13; the Plan, now l.21–26 (was
21–24); the A.4 application, now l.86–87 (was 84); the identity before (B.1), l.247 (was 244); the B.4 row of table (i).
The line numbers in the tables below are those of the frozen text: add 2 to every number from 25 to 84, and 3 to every
number from 85 on. Raw counts now: §3 15, preamble 19, Part A 97, Part B 136.

F3, Team T2, 2026-12-08, final pass (text frozen). Everything above this heading (from "## 3." on) is text for
`THM2_SHORT.md`. "Signed" = `Theory_work/Dept/t2/THM2.md`; "new" = line numbers of this file. Rulings applied: the lead's
writing brief as amended by HQ's signature of CP-A v2 (B.1(iii) kept; identity (B.1) as signed, inside the proof of
B.5; S7 and S6 not adopted) and the lead's final-pass note. Control: a token-by-token diff of the new §4 text against
signed l.153–430 shows no difference outside the rows marked as changed below; B.1, B.2, B.3 and the identity (B.1)
were re-inserted from the signed file by script and are word for word.

### (i) Old ↔ new

**Items.** Kinds: kept (word for word) / compressed / inlined / moved / cut / new text.

| signed item | signed lines | new item | new lines | kind and what changed | Lean declaration |
|---|---|---|---|---|---|
| §3 organisation, 4 numbered steps | 126–139 | §3, one paragraph | 6–11 | compressed to 6 lines (same four steps, events, constants) | |
| §3 "The one difference from [PF]" | 141–145 | — | — | cut (tangent; the signed §6.1, §7 P2-1 record it) | |
| §3 "Where each assumption enters" | 147–151 | same sentence | 13–17 | changed: B.4 removed (A6, A7′(a) now "Lemma B.5(ii)"); A3 also "through Lemma A.5(d)" | |
| §4 Plan | 155–159 | Plan | 21–24 | compressed: the three parentheses listing contents cut; "§8" → "§5"; new last sentence on the vacant numbers A.7, B.4, B.5(v) | |
| §4 Standing notation | 161–169 | Standing notation | 26–34 | kept | |
| A.1 slab integral, statement and proof | 173–185 | A.1 | 38–50 | kept | |
| A.2 closed form, statement and proof | 187–197 | A.2 | 52–62 | kept; last sentence of the proof (shape $\nu$, l.197) cut | |
| identity of the two descriptions of the prior | 199–200 | same sentence | 64–65 | kept | |
| A.3 invariance | 202–208 | A.3 | 67–73 | kept | |
| A.4 (a)–(d), statement | 210–216 | A.4 (a)–(d) | 75–81 | kept | |
| A.4 (e), statement | 217–219 | A.4 (e) | 82–83 | reworded; "$D'/D\le(n+1)^j$" → "$1\le D'/D\le(n+1)^j$"; "$D'$ is its determinant ratio" → "with determinant ratio $D'$" | |
| paragraph "Applied to $\mathsf A=X_S$ …" | 235–236 | last (unlettered) item of A.4 | 84 | moved into the statement and compressed: "$Q_S=\tilde y^\top(I-\mathsf M_S)\tilde y\ge0$; (d), (e) apply to $S\subseteq T$" replaces "$S\subseteq T$ implies $Q_T\le Q_S$ and $1\le D_T/D_S\le(n+1)^{\lvert T\rvert-\lvert S\rvert}$" | |
| A.4 proof | 221–233 | A.4 proof | 86–98 | kept; changed in (e), l.97–98: "$\ge f(g)^j$" → "which is at least 1, and at least $f(g)^j$ under the floor" | |
| A.5 (a)–(c), (d) statement | 238–245 | A.5 (a)–(d) | 100–108 | kept; (d) + new sentence: if $p\le n^A$, $m^\sharp_n+s_0\le C_m\log n$, $C_m:=2s_0+1+\frac{s_0A+(s_0+2)/2}{\log2}$ (l.107–108) | |
| A.5 proof | 247–255 | A.5 proof | 110–119 | kept; + proof of the new sentence (l.118–119) | |
| derivation of $s_0+m^\sharp_n\le2s_0+1+\dots$ in B.5(iv); $C_m$ after C.3 | 411–412; 553 | A.5(d), last sentence and its proof | 107–108, 118–119 | moved (stated once) | |
| A.6 (1)–(3), statement and proof | 257–265 | A.6 | 121–130 | kept | |
| paragraph "For a data set with a defined posterior …" (extension by zero) | 267–269 | parenthesis in the statement of A.6 | 122–123 | moved and compressed (same content) | |
| A.7 rate lower bound | 271–279 | Part D, Step 8 (F2's file); mention in the Plan | 23 | moved; number A.7 vacant | |
| Part B opening, $c_1$, $c_2$ | 283–285 | same | 134–136 | kept | |
| B.1 (i)–(iv), statement and proof | 287–298 | B.1 (i)–(iv) | 138–149 | kept | |
| B.2 sample variances, $\mathcal E_1$ | 300–311 | B.2 | 151–162 | kept | |
| B.3 lower isometry, $\mathcal E_2(q)$: statement | 313–317 | B.3 | 164–168 | kept | |
| B.3 proof: Reduction (incl. kernel, Moore–Penrose root) | 319–329 | same | 170–180 | kept | |
| B.3 proof: One direction | 331–340 | same | 182–191 | kept | |
| B.3 proof: Net | 342–347 | same | 193–198 | kept | |
| B.3 proof: Union bound | 349–352 | same | 200–203 | kept | |
| B.4 SNR and floor on $S_0$ | 354–360 | proof of B.5(ii), first two sentences | 234–236 | inlined, at unit noise ($\sigma_*=1$); the sum bound $\sum_{j\in S_0}b_j^2\le\bar\kappa/\varphi^2$ is derived in the line, not displayed; mention in the Plan (l.24) | |
| B.5 statement: constants, $n_B$, the fixed $n$ | 362–368 | same | 205–211 | kept | |
| B.5 (o) | 369 | (o) | 212 | kept | |
| B.5 (i)–(iv) | 371–377 | (i)–(iv) | 214–220 | kept | |
| B.5 (v) | 378 | first sentence of (vi) | 221 | inlined, still for every $j$ | |
| B.5 (vi), (vii) | 379–383 | (vi), (vii) | 221–226 | kept | |
| proof (o) | 385–387 | proof (o) | 228–230 | kept | |
| proof (i) | 389–390 | proof (i) | 232 | compressed: "Lemma B.2 and A3 ($p\ge2$)" for "Lemma B.2 gives $p_{\rm ret}=p$ ($\ge2$ by A3) and $\operatorname{supp}\theta^*=S_0$"; the rest kept | |
| proof (v) | 392 | proof (vi), first sentence | 259 | inlined; "for every $j$" added to the sentence | |
| proof (ii) | 394–396 | proof (ii) | 234–239 | kept, with B.4's proof in front; "Lemma B.4" removed from the citation | |
| "An identity", (B.1) | 398–403 | same | 241–246 | kept | |
| proof (iii): size of $T$ | 405–407 | size check | 248–251 | compressed: one check for (iii) and (iv), new arithmetic (the $h$-form, see (iii) item 1) | |
| proof (iii): floor | 408–409 | proof (iii) | 253–254 | kept | |
| proof (iv): size of $T$ | 411–415 | size check | 248–251 | compressed (see above) | |
| proof (iv): floor | 415–416 | proof (iv) | 256–257 | kept | |
| parenthesis "(Only the size clipped at $p$ …)" | 416–417 | — | — | cut (the signed §6.3 has it) | |
| proof (vi) | 419–423 | proof (vi) | 260–263 | kept; "By (v), $\varphi_0^2=\dots$" → "Then, as $\varphi_0^2=\dots$" | |
| proof (vii) | 425–427 | proof (vii) | 265–266 | compressed: the formulas $X=CX^rD_x^{-1}$, $\theta^*=D_x\beta^*$ not repeated; "membership of $j$ in" → "$j\in$" | |
| closing paragraph (dependence of the constants; A4 enters (o) only) | 429–430 | — | — | cut | |

**Exceptional events and their probabilities** (none changed).

| event | bound | signed | new | Lean declaration |
|---|---|---|---|---|
| per coordinate $j$: $\{W\le\frac34\}$, $\{W\ge\frac43\}$, $\{\lvert\bar Z\rvert\ge\frac12\}$ | $e^{-n/(512L^4)}$, $e^{-n/(576L^4)}$, $2e^{-n/(8L^2)}\le2e^{-n/(8L^4)}$; together $\le4e^{-n/(576L^4)}$ | B.2, l.307–311 | B.2, l.158–162 | |
| $\mathcal E_1^c$ | $4p\,e^{-c_1n/L^4}$, $c_1=1/576$, for $n\ge3$ | B.2, l.302 | B.2, l.153 | |
| B.3, the almost-sure event (for each $T$: $v^\top w_i=0$ for all $i$ and all $v$ in a basis of $\ker\Gamma^w$) | probability 1 | l.325–326 | l.176–177 | |
| B.3, one direction: $\{n^{-1}\sum X_i^2\le\frac45\}$, $\{n^{-1}\sum X_i^2\ge2\}$ | $e^{-n/(6400L^4)}$, $e^{-n/(768L^4)}$; together $\le2e^{-n/(6400L^4)}$ | l.336–340 | l.187–191 | |
| $\mathcal E_2(q)^c$ | $e^{-c_2n/L^4}$, $c_2=10^{-5}$, if $q'\log(ep/q')\le c_2n/L^4$ | B.3, l.317, 349–352 | B.3, l.168, 200–203 | |
| $\mathcal A_n^c=(\mathcal E_1\cap\mathcal E_2(q_n))^c$ | $4p\,e^{-c_1n/L^4}+e^{-c_2n/L^4}\le5n^Ae^{-c_2n/L^4}$ | B.5(o), l.369, 385–387 | B.5(o), l.212, 228–230 | |

**Thresholds on $n$ and parameter ranges**, old form → new form.

| threshold | where | old form (signed line) | new form (new line) | Lean declaration |
|---|---|---|---|---|
| $n\ge3$ throughout | standing notation | l.169 | same, l.34 | |
| $n\ge3$: $\frac43n\le2(n-1)$ | B.2 | l.310 | same, l.161 | |
| $q'\log(ep/q')\le c_2n/L^4$ | B.3 | l.317 | same, l.168 | |
| $n_B(s,A,L)$: least integer $\ge3$ with $(C_q\sqrt n+1)(1+A\log n)\le c_2n/L^4$ for all $n\ge n_B$ | B.5 | l.365 | same, l.208 | |
| the fixed $n\ge\max\{3,2s,n_B\}$ with A4, A5 at $n$ on sets of at most $q_n$ predictors; true for $n\ge\max\{3,2s,n_B,n_{C_q+1}\}$ | B.5 | l.365–367 | same, l.208–210 | |
| $n\ge3$: $\lceil C_q\log n\rceil\le(C_q+1)\log n$ | B.5 | l.367 | same, l.210 | |
| $n\ge2s$: $s_0\le\lfloor n/2\rfloor$ | B.5(i) | l.390 | same, l.232 | |
| $n\ge3$ in the size of $T$ | B.5(iii), (iv) | l.406–407: $C_q\log n\ge2(sA+2s+4)\frac{\log3}{\log2}\ge3.16(\dots)$; l.413: $\log n/\log2\ge1$ | l.248: $h=\log n/\log2\ge\log n\ge1$ | |
| $n\ge3$ ($\log n\ge1$) and $p\le n^A$ in the bound on $m^\sharp_n+s_0$ | B.5(iv), Part C | l.411–412 (unrounded form), l.553 ($C_m\log n$) | A.5(d), l.107–108, 118–119 ($C_m\log n$) | |
| $p\ge2$; $1\le s_0\le K$ | A.5, A.5(d) | l.238, 242 | same, l.100, 104 | |
| Chernoff parameters: $0\le\lambda\le1/(4K^2)$; $\mu=1/(64L^4)$, $\lambda=1/(96L^4)\le1/(4L^2)$; $\mu=1/(640L^4)$, $\lambda=1/(384L^4)$, $0\le\lambda\le1/(16L^2)$ | B.1(iv), B.2, B.3 | l.290, 306–307, 337–339 | same, l.141, 157–158, 188–190 | |

No threshold of Parts A, B became larger or changed its dependence; $n_{C_q+1}$ and $n_B$ are as signed.

### (ii) Line count (raw lines, headings and blank lines included, as `assemble.py` counts)

| part | signed | new | new lines of this file |
|---|---|---|---|
| §3 Organisation | 27 | 15 (6 + the 5-line sentence on the assumptions) | 4–18 |
| §4 preamble (Plan, standing notation) | 18 | 17 | 19–35 |
| Part A | 110 (100 without A.7) | 96 | 36–131 |
| Part B | 151 | 136 | 132–267 |
| preamble + A + B | 279 | 249 (−11 %) | |

Wrap: as in the signed file, prose lines run to about 145 source characters. Four new source lines are longer
(l.83 and l.84: 150 characters; l.123: 147; l.266: 174) because of LaTeX markup; rendered they are shorter than a
normal line. At a strict 145-character wrap Part A would be at most 99 and Part B 137. The "one Chernoff calculation
with two parameter rows" was priced and **not written**: in general form it reproduces 16, 8, 64, 192 exactly but is
about one line longer than the signed text. A.7's 9 lines are charged to Part D.

### (iii) Places where I am not certain the new wording says exactly what the signed text says

1. **Size check (l.248–251): the $h$-form is in the text, not the $B_n$ form Astra re-derived.** Reason: the $B_n$ form
   needs the unrounded bound $s_0+m^\sharp_n\le2s+1+\frac{sA+s/2+1}{\log2}\log n$, which A.5(d) no longer states (it states
   $C_m\log n$, as Part C needs), so it would cost one more line. I re-derived the $h$-form twice and am certain of it:
   $h:=\log n/\log2\ge\log n\ge1$ ($n\ge3$, $\log2<1<\log3$); $C_q\log n=(2sA+4s+8)h$;
   $s_0+j_0\le(2A+2)s_0+2\le2sA+2s+2\le(2sA+4s+8)h$; and, by A.5(d) with $C_m$ increasing in $s_0\le s$,
   $s_0+m^\sharp_n\le(2s+1)\log n+(sA+\frac s2+1)h\le(sA+\frac52s+2)h\le(2sA+4s+8)h$. It is still arithmetic that no one
   else has checked. The signed sentence "the difference … is positive" and the number 3.16 are gone.
2. **A.5(d), new sentence (l.107–108) and its proof (l.118–119).** It states the rounded form $C_m\log n$ with exactly
   F2's $C_m$ (in terms of $s_0$); $R_m$ is defined as signed (l.104). The proof writes the step as
   $m^\sharp_n+s_0\le2s_0+1+(C_m-2s_0-1)\log n\le C_m\log n$; the unrounded display of signed l.412 is not printed.
3. **A.4(e) and the application (l.82–84).** "$1\le D'/D$" is now in the statement (Astra's request). The application
   sentence is an unlettered last item and says "(d), (e) apply to $S\subseteq T$ ($\mathsf A'=X_T$, $j=|T|-|S|$)" instead
   of writing out $Q_T\le Q_S$ and $1\le D_T/D_S\le(n+1)^{|T|-|S|}$. For $T=S$ these are equalities, which (d), (e)
   ($j\ge1$) do not literally cover.
4. **A.6 (l.122–123).** The extension by zero is a parenthesis inside the statement, reworded: "no mass on sets with a
   dropped predictor or larger than $K$".
5. **B.5(ii) (l.234–236).** B.4 is inlined at unit noise: "$\varphi^2\sum b_j^2$" and "at most $\bar\kappa$" replace
   "$\varphi^2\sigma_*^2\sum b_j^2$" and "$\bar\kappa\sigma_*^2$"; "$\sum_{j\in S_0}b_j^2\le\bar\kappa/\varphi^2$" is not
   displayed, only $b_j\le\sqrt{\bar\kappa}/\varphi$.
6. **B.5 proof of (i) (l.232)** no longer repeats "$p_{\rm ret}=p$" and "$\operatorname{supp}\theta^*=S_0$"; it cites
   Lemma B.2, whose last sentence gives both.
7. **B.5 label (v) is vacant**; its claim is the first sentence of (vi). The numbers A.7 and B.4 are vacant; one
   sentence in the Plan (l.23–24) says so. Any "B.5(v)" elsewhere must become "(vi), first sentence".
8. **B.5(vii) proof (l.265–266)** does not repeat $X=CX^rD_x^{-1}$, $\theta^*=D_x\beta^*$.
9. **§3.** The step numbers of Part D in the sentence on the assumptions are the signed ones; if F2 merged Steps 2–3
   they shift. "Fubini, Markov" are written without "theorem", "inequality".
10. **Plan.** "§8" became "§5" because `write/TAIL.md` puts the elementary facts in §5.
11. **Not checked by me:** the final `PART_CD.md` (I matched $C_m$ and $R_m$ to the lead's description of what F2 cites).
