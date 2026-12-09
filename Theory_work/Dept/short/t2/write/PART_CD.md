### Part C. The fixed-design core

**Setting of Part C.** Fix an integer $s_0\ge1$, $A\ge1$, $M\ge0$, $\varphi_0\in(0,1]$, $g_0>0$ and
$$c>L_*:=\max\{4C_*,\ 32[s_0(A+1)+2]\},\qquad C_*:=C_*(s_0,A)=2s_0+3\big[Aj_0+s_0+\log(j_0+1)+1\big],\quad j_0:=\lceil(2A+1)s_0\rceil+1 .$$
For $n\ge3$ and $2\le p\le n^A$, the **class** $\mathcal X_n(p)$ is the set of pairs $(X,\theta^*)$ with $X\in\mathbb R^{n\times p}$
centred, $\|x_j\|^2=N=n-1$ for all $j$, $\theta^*\in\mathbb R^p$, $S_0:=\operatorname{supp}\theta^*$ of size $s_0\le K=\min(p,\lfloor n/2\rfloor)$,
and, with $\mu:=X\theta^*$, $G_T:=X_T^\top X_T$ and $m^\sharp_n$ the cutoff of Lemma A.5(d):
- (E) $\|\mu\|^2\le nM$;
- (F$_\lambda$) $\lambda_{\min}(G_{S_0\cup J})\ge N\varphi_0^2$ for every $J\subseteq[p]\setminus S_0$ with $|J|\le j_0$ ($J=\emptyset$ included);
- (F$_w$) $\lambda_{\min}(G_{S_0\cup J})\ge g_0$ for every $J\subseteq[p]\setminus S_0$ with $|J|\le m^\sharp_n$.

$\mathcal X^{\rm BM}_n(p)$ adds **BM($c$)**: $\min_{j\in S_0}\theta^{*2}_j\ge c\log n/(n\varphi_0^2)$. For $(X,\theta^*)$ in the class and
$e\in\mathbb R^n$, the data are $(X,\ y^r:=X\theta^*+e)$ and $\pi=\pi_{X,\theta^*,e}$ is their posterior (Lemma A.2; the standardised
design of $X$ is $X$ and all $p$ columns are retained), defined when $Cy^r\ne0$. The noise is $e\sim N_n(0,I_n)$, with $P_e$,
$E_e$. $\{Cy^r=0\}$ is $P_e$-null, as $Ce$ has a non-degenerate Gaussian law on $\mathbf 1^\perp$; all bounds of Part C are
for $Cy^r\ne0$ (so $s_y>0$), and the null event does not affect expectations. Put
$$J^{\rm samp}:=\{j\in S_0:\theta^{*2}_j\ge c\log n/(n\varphi_0^2)\},\qquad Z^{\rm(iv)}:=\pi(S\not\supseteq J^{\rm samp}),\qquad Z^{\rm(i)}:=1-\pi(S_0),$$
both set to 1 on $\{Cy^r=0\}$. They are Borel functions of $(X,\theta^*,e)$: finite sums and ratios of continuous
functions on $\{Cy^r\ne0\}$, with $S_0$ and $J^{\rm samp}$ given by finitely many Borel conditions on $\theta^*$.

**Theorem FD.** There are $C_{\rm FD}$ and $n_{\rm FD}$, depending only on $(s_0,A,M,\varphi_0,g_0,c)$, such that for every
$n\ge n_{\rm FD}$ and every $p$ with $2\le p\le n^A$:
$$\sup_{(X,\theta^*)\in\mathcal X_n(p)}E_e\,Z^{\rm(iv)}\le C_{\rm FD}\,r_n,\qquad\sup_{(X,\theta^*)\in\mathcal X^{\rm BM}_n(p)}E_e\,Z^{\rm(i)}\le C_{\rm FD}\,r_n .$$

The rest of Part C proves it. Fix $n$, $p$ and $(X,\theta^*)\in\mathcal X_n(p)$. "For $n\ge n_0$" means: for all $n$ beyond a
threshold that depends only on $(s_0,A,M,\varphi_0,g_0,c)$; the conditions that define $n_0$ are listed once, before the
proof of Theorem FD.

**Contrast coordinates.** Let $U\in\mathbb R^{n\times N}$ be a fixed matrix with $U^\top U=I_N$, $UU^\top=C$; then $U^\top\mathbf 1=0$
and $U^\top C=U^\top$. Put $X_c:=U^\top X$, $y_c:=U^\top y^r$, $e_c:=U^\top e\sim N_N(0,I_N)$, $\mu_c:=X_c\theta^*$. Since $CX=X$:
$X_{c,S}^\top X_{c,S}=G_S$, $y_c=\mu_c+e_c$, $\|\mu_c\|=\|\mu\|$, $\|y_c\|^2=Ns_y^2$, and $\mu_c\in\operatorname{col}(X_{c,S_0})$. For
$S\subseteq[p]$ let $P_S$ be the orthogonal projection of $\mathbb R^N$ onto $\operatorname{col}(X_{c,S})$ ($P_\emptyset=0$),
$\mathsf M_S:=nX_{c,S}H_S^{-1}X_{c,S}^\top$, $t_S:=y_c^\top\mathsf M_Sy_c$, $Q^c_S:=\|y_c\|^2-t_S$, and $b:=b_0s_y^2>0$. Then
$X_{c,S}^\top y_c=s_yX_S^\top\tilde y$, so $Q^c_S=s_y^2Q_S$, and Lemma A.4 applies with $\mathsf A=X_{c,S}$, $Y=y_c$. Since
$2b_0+Q_S=s_y^{-2}(2b+Q^c_S)$, Lemma A.2 gives, for all $S,T\subseteq[p]$ (inside $\Omega$ or not),
$$\ell(S):=w(|S|)D_S^{-1/2}(2b+Q^c_S)^{-\nu},\qquad\frac{\ell(S)}{\ell(T)}=\frac{w(|S|)}{w(|T|)}\Big(\frac{D_T}{D_S}\Big)^{1/2}\Big(\frac{2b+Q^c_T}{2b+Q^c_S}\Big)^\nu,\qquad\pi(S)=\frac{\ell(S)}{\sum_\Omega\ell}\le\frac{\ell(S)}{\ell(S_0)}\ \ (S\in\Omega).\tag{C.1}$$
For a model $S$: $J(S):=S_0\setminus S$, $J'(S):=S\setminus S_0$, $S':=S\cup S_0$. $S$ is a **superset** if
$J(S)=\emptyset\ne J'(S)$ and **underfitting** if $J(S)\ne\emptyset$. Put $\eta_n:=\frac1{(n+1)N\varphi_0^2}$,
$C_A:=8+3A$, $\tau_j:=C_Aj\log n$.

**Lemma C.1 (chi-square facts).** Let $\chi^2_d$ be chi-square with $d\ge1$ degrees of freedom.
(a) For $x>0$: $P(\chi^2_d\ge d+2\sqrt{dx}+2x)\le e^{-x}$, $P(\chi^2_d\le d-2\sqrt{dx})\le e^{-x}$, and
$d+2\sqrt{dx}+2x\le2d+3x$; if $d\le d'$ then $P(\chi^2_d\ge t)\le P(\chi^2_{d'}\ge t)$.
(b) For $\tau>0$: $E[e^{\chi^2_d/2}\mathbf 1\{\chi^2_d\le\tau\}]=\frac{(\tau/2)^{d/2}}{\Gamma(d/2+1)}\le(e\tau/d)^{d/2}$.

*Proof.* (a) $\chi^2_d$ is the sum of the squares of $d$ independent standard normal variables, so the two tail bounds
are inequalities (4.3) and (4.4) of Laurent and Massart (2000, *Ann. Statist.* 28, §4.1, p. 1325), with $D=d$ and unit
weights. $2\sqrt{dx}\le d+x$. $\chi^2_{d'}$ is $\chi^2_d$ plus an independent nonnegative variable. (b) The density is
$x^{d/2-1}e^{-x/2}/(2^{d/2}\Gamma(d/2))$, so the truncated moment is $\tau^{d/2}/(2^{d/2}\frac d2\Gamma(\frac d2))$; and
$\Gamma(z+1)\ge\int_z^\infty t^ze^{-t}dt\ge z^ze^{-z}$. ∎

**Lemma C.2 (size tail in expectation).** Assume (E), $\lambda_{\min}(G_{S_0})\ge N\varphi_0^2$, $s_0\le K$ and $n\ge16$. Put
$b_-:=b_0/2$, $b_+:=b_0(2(1+M)+1)$, $\kappa:=(b_+/b_-)^{0.51}$, $\bar\rho:=M+M/(2\varphi_0^2)$,
$c'_{\rm IG}:=\min_{v\in[1/2,2]}\mathrm{IG}(v;0.51,b_+)>0$, $c_{\rm den}:=c'_{\rm IG}e^{-3-\bar\rho}$. Then, with $R_m$ as in Lemma A.5(d),
$$E_e\,\pi(|S|>m^\sharp_n)\le\frac{\kappa^2}{c_{\rm den}}R_{m^\sharp_n}\sqrt{D_{S_0}}\sqrt n+\frac{8+24M}{n-1}+e^{-N/8}\le C_Tn^{-1/2},\qquad C_T:=2^{s_0/2}\kappa^2/c_{\rm den}+12+36M+8,$$
and $C_T$ depends only on $(s_0,M,\varphi_0)$.

*Proof.* *Contrast marginals.* For $b'>0$ and $S\in\Omega$ put, for $x\in\mathbb R^N$,
$m^c_{b'}(S)(x):=\iint N_N(x;X_{c,S}\theta,vI)\,N(\theta;0,nv(G_S+I)^{-1})\,\mathrm{IG}(v;0.51,b')\,d\theta\,dv$, a probability density in $x$
(Tonelli: a joint density under a proper prior). This is the integral of Lemmas A.1 and A.2 at dimension $a=N$,
with $\mathsf A=X_{c,S}$, $Y=x$, prior shape $0.51$ and rate $b'$, and $0.51+N/2=\nu$; so, with $Q^c_S(x):=x^\top(I-\mathsf M_S)x$,
$$m^c_{b'}(S)(x)=\int_0^\infty(2\pi v)^{-N/2}D_S^{-1/2}e^{-Q^c_S(x)/(2v)}\,\mathrm{IG}(v;0.51,b')\,dv=(2\pi)^{-N/2}\frac{b'^{0.51}\Gamma(\nu)}{\Gamma(0.51)}D_S^{-1/2}\big(b'+Q^c_S(x)/2\big)^{-\nu}.\tag{C.2}$$
So $\ell(S)$ is a factor free of $S$ times $w(|S|)\,m^c_b(S)(y_c)$ at $b=b_0s_y^2$, and
$\pi(S)=w(|S|)m^c_b(S)(y_c)/\sum_{T\in\Omega}w(|T|)m^c_b(T)(y_c)$.
*Envelope.* For $0<b_1\le b'\le b_2$, $\mathrm{IG}(v;0.51,b')/\mathrm{IG}(v;0.51,b_1)=(b'/b_1)^{0.51}e^{-(b'-b_1)/v}\le(b_2/b_1)^{0.51}$, and
likewise $\mathrm{IG}(v;0.51,b')/\mathrm{IG}(v;0.51,b_2)\ge(b_1/b_2)^{0.51}$. So $\kappa^{-1}m^c_{b_+}\le m^c_{b'}\le\kappa\,m^c_{b_-}$
pointwise for $b'\in[b_-,b_+]$. Hence, on $\mathcal B_n:=\{b_-\le b_0s_y^2\le b_+\}$, for every $\mathcal E\subseteq\Omega$,
$$\pi(\mathcal E)\le\kappa^2\frac{\sum_{S\in\mathcal E}w(|S|)\,m^c_{b_-}(S)(y_c)}{w(s_0)\,m^c_{b_+}(S_0)(y_c)}.\tag{C.3}$$
*Scale event.* $(n-1)s_y^2=\|\mu\|^2+2\mu^\top e+\|e_c\|^2$ (as $C\mu=\mu$), and $E':=\|e_c\|^2\sim\chi^2_N$. With
$\Delta:=s_y^2-(1+\|\mu\|^2/N)=(E'/N-1)+2\mu^\top e/N$: $E\Delta=0$, the cross moment vanishes ($e\mapsto-e$), and
$E\Delta^2=\frac2N+\frac{4\|\mu\|^2}{N^2}\le\frac{2+6M}{N}$ (by (E), $n/N\le\frac32$). $\mathcal B_n^c\subseteq\{|\Delta|>\frac12\}$:
if $s_y^2<\frac12$ then $\Delta<-\frac12$; if $s_y^2>2(1+M)+1$ then $\Delta>\frac12$, as $\|\mu\|^2/N\le\frac32M$. By Chebyshev,
$P_e(\mathcal B_n^c)\le(8+24M)/(n-1)$.
*Numerator.* $y_c\sim N_N(\mu_c,I)$ has density $f_0>0$. Since $b_-$ does not depend on the data and $m^c_{b_-}(S)$ is a
density, $E_e[m^c_{b_-}(S)(y_c)/f_0(y_c)]=1$. So, for $\mathcal E\subseteq\Omega$,
$\mathsf N_{\mathcal E}:=\sum_{S\in\mathcal E}w(|S|)\,m^c_{b_-}(S)(y_c)/f_0(y_c)\ge0$ has $E_e\mathsf N_{\mathcal E}=\sum_{S\in\mathcal E}w(|S|)$.
*Denominator.* By Lemma A.1 with $\theta=\theta^*_{S_0}$: $Q^c_{S_0}\le\|y_c-\mu_c\|^2+\theta^{*\top}(G_{S_0}+I)\theta^*/n=E'+\rho$,
$\rho:=(\|\mu\|^2+\|\theta^*\|^2)/n$. And $\|\theta^*\|^2\le\|\mu\|^2/\lambda_{\min}(G_{S_0})\le nM/(N\varphi_0^2)\le\frac32M/\varphi_0^2$, so
$0\le\rho\le M+\frac{3M}{2n\varphi_0^2}\le\bar\rho$. By (C.2) and $f_0(y_c)=(2\pi)^{-N/2}e^{-E'/2}$,
$$\frac{m^c_{b_+}(S_0)(y_c)}{f_0(y_c)}=D_{S_0}^{-1/2}\int_0^\infty\exp\Big\{-\frac N2\log v+\frac{E'}2-\frac{Q^c_{S_0}}{2v}\Big\}\mathrm{IG}(v;0.51,b_+)\,dv .$$
The exponent is at least $F(v)-\rho/(2v)$, $F(v):=-\frac N2\log v+\frac{E'}2(1-\frac1v)$. $F(1)=0$, $F'(1)=(E'-N)/2$,
$F''(v)=\frac N{2v^2}-\frac{E'}{v^3}$. Let $I:=[1,1+n^{-1/2}]$ if $E'\ge N$ and $I:=[1-n^{-1/2},1]$ otherwise; $I\subseteq[\frac34,\frac54]$ as
$n\ge16$. On $\{E'\le2N\}$ and $v\in I$: $|F''(v)|\le\frac N{2(3/4)^2}+\frac{2N}{(3/4)^3}\le6N$ and $F'(1)(v-1)\ge0$, so by Taylor's
formula $F(v)\ge-3N(v-1)^2\ge-3$; also $\rho/(2v)\le\bar\rho$. Restricting the integral to $I$ (length $n^{-1/2}$, inside
$[\frac12,2]$): on $\{E'\le2N\}$,
$$m^c_{b_+}(S_0)(y_c)/f_0(y_c)\ \ge\ c_{\rm den}\,D_{S_0}^{-1/2}\,n^{-1/2}.\tag{C.4}$$
*Assembly.* Let $\mathcal E:=\{S\in\Omega:|S|>m^\sharp_n\}$, so that $\sum_{S\in\mathcal E}w(|S|)=w(s_0)R_{m^\sharp_n}$ in the notation of
Lemma A.5(d) (if $R_{m^\sharp_n}=0$, $\mathcal E$ is empty). On $\mathcal B_n\cap\{E'\le2N\}$, by (C.3) and (C.4),
$\pi(\mathcal E)\le\frac{\kappa^2}{c_{\rm den}}\sqrt{D_{S_0}}\sqrt n\,\mathsf N_{\mathcal E}/w(s_0)$, whose expectation is
$\frac{\kappa^2}{c_{\rm den}}\sqrt{D_{S_0}}\sqrt n\,R_{m^\sharp_n}$. Now $R_{m^\sharp_n}\le n^{-(s_0+2)/2}$ and $D_{S_0}\le(n+1)^{s_0}$
(Lemma A.4(e)), so this is at most $\frac{\kappa^2}{c_{\rm den}}(1+\frac1n)^{s_0/2}n^{-1/2}$. Off the event use $\pi\le1$:
$P_e(\mathcal B_n^c)\le(8+24M)/(n-1)$ and $P_e(E'>2N)\le e^{-N/8}$ (Lemma C.1(a) with $x=N/8$: $N+2N/\sqrt8+N/4\le2N$); and
$\frac1{n-1}\le\frac{3}{2\sqrt n}$, $e^{-N/8}\le\frac8{N}\le\frac8{\sqrt n}$. ∎

**The good event.** For $J\subseteq[p]\setminus S_0$ with $1\le|J|\le m^\sharp_n$ put
$\chi^2_J:=\|(P_{S_0\cup J}-P_{S_0})e_c\|^2$. By (F$_w$), $X_{c,S_0\cup J}$ has full column rank, so $P_{S_0\cup J}-P_{S_0}$ is an
orthogonal projection of rank $|J|$ and $\chi^2_J\sim\chi^2_{|J|}$ exactly. For an underfitting $S$ put
$N_S:=\|(P_{S'}-P_S)e_c\|^2$ and $V_S:=\|(P_{S'}-P_S)y_c\|^2$; $P_{S'}-P_S$ is an orthogonal projection of rank at most
$|J(S)|\le s_0$. Let $\mathcal G_n$ be the intersection of:
- (G1) $\big|\|e_c\|^2-N\big|\le3\sqrt{N\log n}$;
- (G2) $\|P_Te_c\|^2\le C_A(m^\sharp_n+s_0)\log n$ for every $T\subseteq[p]$ with $1\le|T|\le m^\sharp_n+s_0$;
- (G3) $\chi^2_J\le\tau_{|J|}$ for every $J\subseteq[p]\setminus S_0$ with $1\le|J|\le m^\sharp_n$;
- (G4) $N_S\le C_*\log n$ for every underfitting $S$ with $|S|\le m^\sharp_n$ and $|J'(S)|\le j_0$.

**Lemma C.3.** $P_e(\mathcal G_n^c)\le5/n$ for $n\ge n_0$.

*Proof.* (G1) Lemma C.1(a) with $d=N$, $x=\log n$: outside probability $2/n$,
$N-2\sqrt{N\log n}\le\|e_c\|^2\le N+2\sqrt{N\log n}+2\log n$, and $2\log n\le\sqrt{N\log n}$ once $N\ge4\log n$. (G2) For
$|T|=k$, $\|P_Te_c\|^2$ is chi-square with at most $k$ degrees of freedom, and there are at most $p^k$ such $T$. With
$x_k:=k(\log p+1)+\log n$, the union bound gives exceptional probability $\le\sum_kp^ke^{-x_k}=\sum_ke^{-k}/n\le1/n$; off it,
$\|P_Te_c\|^2\le2k+3x_k\le(5+3A+3)k\log n=C_Ak\log n$ (using $\log p\le A\log n$, $\log n\ge1$). (G3) The same computation
for the at most $p^j$ variables $\chi^2_J$, $|J|=j$: probability $\le1/n$, threshold $C_Aj\log n=\tau_j$. (G4) An underfitting
$S$ with $|J'(S)|\le j_0$ is determined by $J'(S)$ (at most $(j_0+1)p^{j_0}$ choices) and $J(S)$ (fewer than $2^{s_0}$
choices). With $x:=j_0\log p+s_0\log2+\log(j_0+1)+\log n$, the union bound gives probability $\le1/n$, and off it
$N_S\le2s_0+3x\le\big(2s_0+3[Aj_0+s_0+\log(j_0+1)+1]\big)\log n=C_*\log n$. ∎

Put $\delta_n:=3\sqrt{\log n/N}+C_A(m^\sharp_n+s_0)\log n/N$. By Lemma A.5(d), $m^\sharp_n+s_0\le C_m\log n$, so
$\delta_n\le\bar\delta_n:=3\sqrt{\log n/N}+C_AC_m(\log n)^2/N$, and $\bar\delta_n\log n$ tends to 0 and depends only on $(s_0,A)$ and $n$.

**Lemma C.4 (on $\mathcal G_n$).** For $n\ge n_0$, on $\mathcal G_n$:
- (a) $\|y_c\|^2\le4n(M+1)$ and $0<b\le6b_0(M+1)$.
- (b) $\delta_n\le\frac12$, and $Q^c_S\ge N(1-\delta_n)$ for every $S\supseteq S_0$ with $|S|\le m^\sharp_n+s_0$.
- (c) For every underfitting $S$ with $|S|\le m^\sharp_n$ and $|J'(S)|\le j_0$: $2b+Q^c_S\le E_n+V_S$, where
  $E_n:=2b+\|e_c\|^2+\frac2{n+1}\|y_c\|^2$ satisfies $N/2\le E_n\le2N$.
- (d) If $B\ge N/2$, then $\nu\frac n{n+1}\frac{\eta_n\|y_c\|^2}B\le\frac{8(M+1)}{N\varphi_0^2}\le1$.

*Proof.* (a) $\|y_c\|^2\le2\|\mu_c\|^2+2\|e_c\|^2\le2nM+2N(1+3\sqrt{\log n/N})\le4n(M+1)$ once $3\sqrt{\log n/N}\le1$, by (E) and
(G1); $b=b_0\|y_c\|^2/N\le6b_0(M+1)$. (b) $\delta_n\le\bar\delta_n\le\frac12$. By Lemma A.4(b),
$Q^c_S\ge y_c^\top(I-P_S)y_c=\|e_c\|^2-\|P_Se_c\|^2$, as $(I-P_S)\mu_c=0$ for $S\supseteq S_0$; use (G1), (G2). (c) $S'=S_0\cup J'(S)$,
so (F$_\lambda$) gives $\lambda_{\min}(G_{S'})\ge N\varphi_0^2$, and by interlacing $\lambda_{\min}(G_S)\ge N\varphi_0^2$ if $S\ne\emptyset$. By
Lemma A.4(c), $I-\mathsf M_S\preceq(I-P_S)+\frac{1+n\eta_n}{n+1}P_S\preceq(I-P_S)+\frac2{n+1}P_S$ once $N\varphi_0^2\ge1$ (trivially for
$S=\emptyset$). So $Q^c_S\le\|(I-P_S)y_c\|^2+\frac2{n+1}\|y_c\|^2$, and
$\|(I-P_S)y_c\|^2=\|(I-P_{S'})y_c\|^2+V_S=\|(I-P_{S'})e_c\|^2+V_S\le\|e_c\|^2+V_S$. Bounds on $E_n$:
$E_n\ge\|e_c\|^2\ge N(1-3\sqrt{\log n/N})\ge N(1-\delta_n)\ge N/2$ by (G1) and (b); by (a) and (G1),
$E_n\le12b_0(M+1)+N+3\sqrt{N\log n}+8(M+1)\le2N$ once $(12b_0+8)(M+1)+3\sqrt{N\log n}\le N$. (d) $\nu\le n$,
$\eta_n\|y_c\|^2\le4n(M+1)/((n+1)N\varphi_0^2)$ by (a), $B\ge N/2$, and $n^3\le(n+1)^2(n-1)$ give the first inequality; the
second is $8(M+1)\le N\varphi_0^2$. ∎

**Lemma C.6 (supersets).** For $J\subseteq[p]\setminus S_0$ with $1\le|J|=j\le m^\sharp_n$ put
$a_J:=\frac{w(s_0+j)}{w(s_0)}\big[\frac{4(1+1/g_0)}{n+1}\big]^{j/2}$; for $j\ge1$ let
$\Xi_j:=\sum_{J\subseteq[p]\setminus S_0,|J|=j}\ell(S_0\cup J)/\ell(S_0)$; and define
$$\Upsilon_n:=\sum_{j=1}^{m^\sharp_n}\sum_{|J|=j}a_J\,e^{\chi^2_J/2}\mathbf 1\{\chi^2_J\le\tau_j\},\qquad q_n:=\Big[\frac{eC_A\log n}{n+1}\Big(1+\frac1{g_0}\Big)\Big]^{1/2},$$
with $\Upsilon_n^{>j_1}$ the part with $j>j_1$, and $K_{s_0,j_1}:=\sum_{i\ge0}(j_1+2+i)^{s_0}2^{-i}$,
$c_q:=\sqrt{eC_A(1+1/g_0)}$. For $n\ge n_0$ and every integer $j_1\ge0$:
(a) on $\mathcal G_n$, $\ell(S_0\cup J)/\ell(S_0)\le e\,a_J\,e^{\chi^2_J/2}$ for every such $J$ ($S_0\cup J$ inside $\Omega$ or not);
hence $\sum_{j=j_1+1}^{m^\sharp_n}\Xi_j\le e\,\Upsilon_n^{>j_1}$;
(b) $q_n\le\min\{\frac12,c_qr_n\}$ and $E_e\Upsilon_n^{>j_1}\le2K_{s_0,j_1}q_n^{j_1+1}$.

*Proof.* (a) Let $S=S_0\cup J$. By (C.1), $\frac{\ell(S)}{\ell(S_0)}=\frac{w(s_0+j)}{w(s_0)}\big(\frac{D_{S_0}}{D_S}\big)^{1/2}\big(1+\frac{t_S-t_{S_0}}{2b+Q^c_S}\big)^\nu$.
*Determinant:* (F$_w$) and Lemma A.4(e) give $(D_{S_0}/D_S)^{1/2}\le(n+1)^{-j/2}(1+1/g_0)^{j/2}$. *Numerator:* by
Lemma A.4(b) for $S$ and Lemma A.4(c) for $S_0$ (with $g=N\varphi_0^2$, from (F$_\lambda$) at $J=\emptyset$),
$\mathsf M_S-\mathsf M_{S_0}\preceq\frac n{n+1}\big[(P_S-P_{S_0})+\eta_nP_{S_0}\big]$; and $(P_S-P_{S_0})y_c=(P_S-P_{S_0})e_c$ because both
projections fix $\mu_c$. So $0\le t_S-t_{S_0}\le\frac n{n+1}[\chi^2_J+\eta_n\|y_c\|^2]$ (the left inequality is Lemma A.4(d)).
*Denominator:* $2b+Q^c_S\ge N(1-\delta_n)\ge N/2$ (Lemma C.4(b)). With $\log(1+x)\le x$ and Lemma C.4(d),
$$\nu\log\Big(1+\frac{t_S-t_{S_0}}{2b+Q^c_S}\Big)\le\frac{\nu n}{(n+1)N(1-\delta_n)}\chi^2_J+1=\frac{\upsilon_n}2\chi^2_J+1,\qquad\upsilon_n:=\frac{1+(0.02n+1)/(n^2-1)}{1-\delta_n}\ge1,$$
because $\frac{\nu n}{(n+1)N}=\frac12\big(1+\frac{0.02n+1}{n^2-1}\big)$. *Truncation:* since $\delta_n\le\frac12$,
$\upsilon_n-1\le2\big(\delta_n+\frac{0.02n+1}{n^2-1}\big)$, so $(\upsilon_n-1)C_A\log n\le2\log2$ for $n\ge n_0$. By (G3),
$\chi^2_J\le\tau_j=C_Aj\log n$, hence $\frac{\upsilon_n-1}2\chi^2_J\le j\log2$. Together:
$\frac{\ell(S)}{\ell(S_0)}\le\frac{w(s_0+j)}{w(s_0)}(n+1)^{-j/2}(1+\frac1{g_0})^{j/2}\,2^j\,e\,e^{\chi^2_J/2}=e\,a_J\,e^{\chi^2_J/2}$. On $\mathcal G_n$ every
indicator in $\Upsilon_n$ equals 1 by (G3); sum over $J$ with $j_1<|J|\le m^\sharp_n$.
(b) $q_n^2=c_q^2r_n^2\cdot\frac n{n+1}\le c_q^2r_n^2$, and $q_n\le\frac12$ for $n\ge n_0$. The weights $a_J$ are deterministic and
each $\chi^2_J$ is exactly $\chi^2_j$, so by Lemma C.1(b) each term has expectation at most $a_J(e\tau_j/j)^{j/2}=a_J(eC_A\log n)^{j/2}$.
By Lemma A.5(c), $\sum_{|J|=j}a_J(eC_A\log n)^{j/2}\le2(j+1)^{s_0}2^{-j}\big[\frac{4(1+1/g_0)}{n+1}eC_A\log n\big]^{j/2}=2(j+1)^{s_0}q_n^j$. Hence
$E_e\Upsilon_n^{>j_1}\le\sum_{j>j_1}2(j+1)^{s_0}q_n^j=2q_n^{j_1+1}\sum_{i\ge0}(j_1+2+i)^{s_0}q_n^i\le2K_{s_0,j_1}q_n^{j_1+1}$. ∎

**Lemma C.7 ($S$ against $S'$).** Let $S$ be underfitting, $J=J(S)$.
(a) For every data set with $Cy^r\ne0$: $\ell(S)/\ell(S')\le(2p)^{|J|}(n+1)^{|J|/2}\le(2p)^{s_0}(n+1)^{s_0/2}$.
(b) For $n\ge n_0$, on $\mathcal G_n$, if $|S|\le m^\sharp_n$, $|J'(S)|\le j_0$ and $J\cap J^{\rm samp}\ne\emptyset$:
$$\ell(S)/\ell(S')\le e\,n^{-2}.\tag{C.5}$$
*Proof.* By (C.1), $\frac{\ell(S)}{\ell(S')}=\frac{w(|S|)}{w(|S'|)}\big(\frac{D_{S'}}{D_S}\big)^{1/2}\big(\frac{2b+Q^c_{S'}}{2b+Q^c_S}\big)^\nu$. The
prior factor is $\le(2p)^{|J|}$ (Lemma A.5(a)); the determinant factor is $\le(n+1)^{|J|/2}$ (Lemma A.4(e)); the last
factor is $\le1$ (Lemma A.4(d)). This is (a). For (b), let $n\ge n_0$, work on $\mathcal G_n$, and let $|S|\le m^\sharp_n$,
$|J'(S)|\le j_0$.
*Fit.* The last factor is $(1-x)^\nu\le e^{-\nu x}$ with $x:=\frac{t_{S'}-t_S}{2b+Q^c_S}\in[0,1)$. By (F$_\lambda$),
$\lambda_{\min}(G_{S'})\ge N\varphi_0^2$, so Lemma A.4(c) for $S'$ and Lemma A.4(b) for $S$ give
$\mathsf M_{S'}-\mathsf M_S\succeq\frac n{n+1}[(P_{S'}-P_S)-\eta_nP_{S'}]$, hence $t_{S'}-t_S\ge\frac n{n+1}[V_S-\eta_n\|y_c\|^2]$. By
Lemma C.4(c), $0<2b+Q^c_S\le E_n+V_S$. Therefore
$$\nu x\ \ge\ \nu\frac n{n+1}\frac{V_S-\eta_n\|y_c\|^2}{E_n+V_S}\ \ge\ \nu\frac n{n+1}\frac{V_S}{E_n+V_S}-\nu\frac n{n+1}\frac{\eta_n\|y_c\|^2}{E_n}\ \ge\ \nu\frac n{n+1}\frac{V_S}{E_n+V_S}-1 .$$
(First step: if $V_S-\eta_n\|y_c\|^2\ge0$, enlarging the denominator decreases the quotient; otherwise the right side is
negative and $\nu x\ge0$. Third: Lemma C.4(c), (d) with $B=E_n$.) Finally $\frac V{E_n+V}\ge\min(\frac V{2E_n},\frac12)$; with
$\nu\ge n/2$ and $E_n\le2N$: $\nu\frac n{n+1}\frac{V_S}{2E_n}\ge\frac{n^2}{n^2-1}\frac{V_S}8\ge\frac{V_S}8$, and
$\nu\frac n{n+1}\cdot\frac12\ge\frac{n^2}{4(n+1)}\ge\frac n5$. With (a),
$$\frac{\ell(S)}{\ell(S')}\le(2p)^{|J|}(n+1)^{|J|/2}\exp\Big\{-\min\Big(\frac{V_S}8,\frac n5\Big)+1\Big\}.$$
*Signal.* Put $\Delta_S:=\|(I-P_S)\mu_c\|^2$. $\mu_c=X_{c,S_0\cap S}\theta^*_{S_0\cap S}+X_{c,J}\theta^*_J$ and
$(I-P_S)X_{c,S_0\cap S}=0$, so $\Delta_S=\min_\gamma\|X_{c,J}\theta^*_J-X_{c,S}\gamma\|^2$. Each such vector is $X_{c,S'}\vartheta$ with
$\vartheta=(\theta^*_J,-\gamma)$, and $\|X_{c,S'}\vartheta\|^2\ge\lambda_{\min}(G_{S'})\|\vartheta\|^2\ge N\varphi_0^2\|\theta^*_J\|^2$ by (F$_\lambda$). So
$\Delta_S\ge N\varphi_0^2\|\theta^*_J\|^2$. If $j\in J\cap J^{\rm samp}$, then
$\Delta_S\ge N\varphi_0^2\theta^{*2}_j\ge(1-\frac1n)c\log n\ge L_*\log n$, as $n\ge c/(c-L_*)$.
*Noise.* $P_{S'}\mu_c=\mu_c$, so $(P_{S'}-P_S)y_c=(I-P_S)\mu_c+(P_{S'}-P_S)e_c$ and $\sqrt{V_S}\ge\sqrt{\Delta_S}-\sqrt{N_S}$. By (G4)
and $L_*\ge4C_*$, $N_S\le C_*\log n\le\frac{C_*}{L_*}\Delta_S\le\frac14\Delta_S$, so $V_S\ge\frac14\Delta_S\ge\frac{L_*}4\log n$.
*Conclusion.* $|J|\le s_0$, $p\le n^A$ and $\log2+\frac12\log(n+1)\le\log n$ give $(2p)^{|J|}(n+1)^{|J|/2}\le e^{s_0(A+1)\log n}$.
Since $V_S/8\ge\frac{L_*}{32}\log n\ge(s_0(A+1)+2)\log n$ and $n/5\ge(s_0(A+1)+2)\log n$, the bound of *Fit* gives
$\ell(S)/\ell(S')\le\exp\{s_0(A+1)\log n+1-(s_0(A+1)+2)\log n\}=e\,n^{-2}$. ∎

**The threshold $n_0$.** It is defined by the following conditions, required for all $n\ge n_0$; each depends only on
$(s_0,A,M,\varphi_0,g_0,c)$:
$$\begin{gathered}n\ge16;\qquad N\ge4\log n\ \text{ and }\ 3\sqrt{\log n/N}\le1;\qquad\bar\delta_n\le\tfrac12;\qquad N\varphi_0^2\ge1;\qquad(12b_0+8)(M+1)+3\sqrt{N\log n}\le N;\\
8(M+1)\le N\varphi_0^2;\qquad\Big(\bar\delta_n+\frac{0.02n+1}{n^2-1}\Big)C_A\log n\le\log2\ \text{ and }\ q_n\le\tfrac12;\qquad n\ge c/(c-L_*);\qquad n/5\ge(s_0(A+1)+2)\log n .\end{gathered}$$

**Proof of Theorem FD.** Let $n\ge n_0$.

*Assembling the underfitting mass.* Let $\mathcal U$ be a collection of underfitting models in $\Omega$ with $|S|\le m^\sharp_n$,
and $\kappa_n(\mathcal U):=\max\{\ell(S)/\ell(S'):S\in\mathcal U,\ |J'(S)|\le j_0\}$ ($\max\emptyset:=0$). Then, on $\mathcal G_n$,
$$\pi(\mathcal U)\le\sum_{S\in\mathcal U}\frac{\ell(S)}{\ell(S_0)}\le2^{s_0}\kappa_n(\mathcal U)\big(1+e\,\Upsilon_n\big)+2^{s_0}(2p)^{s_0}(n+1)^{s_0/2}e\,\Upsilon_n^{>j_0},\tag{C.6}$$
$$E_e\big[(2p)^{s_0}(n+1)^{s_0/2}\Upsilon_n^{>j_0}\big]\le2K_{s_0,j_0}2^{3s_0/2}c_q^{j_0+1}(\log n)^{(j_0+1)/2}/n .\tag{C.7}$$
For (C.6) write $\frac{\ell(S)}{\ell(S_0)}=\frac{\ell(S)}{\ell(S')}\cdot\frac{\ell(S')}{\ell(S_0)}$. A given $S'=S_0\cup J'$ arises from at most
$2^{s_0}-1$ underfitting $S$, and $|J'|\le|S|\le m^\sharp_n$. For $|J'|\le j_0$ bound the first factor by $\kappa_n(\mathcal U)$;
the second, summed over the distinct $S'$, is 1 (for $J'=\emptyset$) plus terms of $\sum_{j\le m^\sharp_n}\Xi_j\le e\,\Upsilon_n$
(Lemma C.6(a)). For $|J'|>j_0$ bound the first factor by Lemma C.7(a), which needs no eigenvalue condition, and the sum
of the second by $e\,\Upsilon_n^{>j_0}$. For (C.7), Lemma C.6(b) gives $E_e\Upsilon_n^{>j_0}\le2K_{s_0,j_0}(c_q^2\log n/n)^{(j_0+1)/2}$;
$(2p)^{s_0}\le2^{s_0}n^{As_0}$; and $\frac{j_0+1}2\ge s_0(A+\frac12)+1$ gives $n^{As_0}(n+1)^{s_0/2}n^{-(j_0+1)/2}\le2^{s_0/2}n^{-1}$.

*Bound for $Z^{\rm(iv)}$.* If $J^{\rm samp}=\emptyset$ then $Z^{\rm(iv)}=0$. Otherwise, for $j\in J^{\rm samp}$ let
$\mathcal U_j:=\{S\in\Omega:|S|\le m^\sharp_n,\ j\notin S\}$; its members are underfitting, and
$\{S\in\Omega:S\not\supseteq J^{\rm samp}\}\subseteq\{|S|>m^\sharp_n\}\cup\bigcup_{j\in J^{\rm samp}}\mathcal U_j$. By (C.5),
$\kappa_n(\mathcal U_j)\le e\,n^{-2}$ on $\mathcal G_n$. So, by (C.6) for each $\mathcal U_j$, $|J^{\rm samp}|\le s_0$ and $Z^{\rm(iv)}\le1$,
$$Z^{\rm(iv)}\le\pi(|S|>m^\sharp_n)+\mathbf 1_{\mathcal G_n^c}+s_0\Big[2^{s_0}e\,n^{-2}(1+e\Upsilon_n)+2^{s_0}e\,(2p)^{s_0}(n+1)^{s_0/2}\Upsilon_n^{>j_0}\Big].$$
Take expectations: Lemma C.2, Lemma C.3, Lemma C.6(b) with $j_1=0$ ($E_e\Upsilon_n\le2K_{s_0,0}c_qr_n$) and (C.7). With
$(\log n)^{j_0/2}n^{-1/2}\le(j_0/e)^{j_0/2}$, every term is at most a constant times $r_n$, the constant depending only on
$(s_0,A,M,\varphi_0,g_0)$.

*Bound for $Z^{\rm(i)}$ under BM($c$).* Now $J^{\rm samp}=S_0$. Every $S\in\Omega\setminus\{S_0\}$ has $|S|>m^\sharp_n$, or is a
superset with $|S|\le m^\sharp_n$, or lies in $\mathcal U:=\{S\in\Omega:|S|\le m^\sharp_n,\ S\text{ underfitting}\}$. Each $S\in\mathcal U$
misses some $j\in S_0=J^{\rm samp}$, so $\kappa_n(\mathcal U)\le e\,n^{-2}$ on $\mathcal G_n$ by (C.5). By (C.1), Lemma C.6(a)
and (C.6) for $\mathcal U$,
$$Z^{\rm(i)}\le\pi(|S|>m^\sharp_n)+\mathbf 1_{\mathcal G_n^c}+e\Upsilon_n+2^{s_0}e\,n^{-2}(1+e\Upsilon_n)+2^{s_0}e\,(2p)^{s_0}(n+1)^{s_0/2}\Upsilon_n^{>j_0},$$
and the expectations are bounded as before. The superset term $e\,E_e\Upsilon_n\le2eK_{s_0,0}c_qr_n$ is the only one of
order $r_n$; the others are $O(n^{-1/2})$. Let $C_{\rm FD}$ be the larger of the two constants and $n_{\rm FD}:=n_0$. ∎

### Part D. Proof of Theorem 2, Corollary 1 and the notes

Assume A1–A6 with $1\le s_0\le s$, A7′(a), and fix $C_\beta>C_{\rm sel}(s,A)$.

**Step 1 (reduction to unit noise).** $D_n=(X^r,y^r)$ with $y^r=\alpha^*\mathbf 1+X^r\beta^*+\varepsilon$,
$\varepsilon\sim N_n(0,\sigma_*^2I_n)$ independent of $X^r$ (A1). Put $e:=\varepsilon/\sigma_*\sim N_n(0,I_n)$, independent of $X^r$, and
$\tilde y^r:=(y^r-\alpha^*\mathbf 1)/\sigma_*=X^r(\beta^*/\sigma_*)+e$. As $\alpha^*$, $\sigma_*$ are deterministic, Lemma A.3(i) gives
$\Pi(S\mid X^r,y^r)=\Pi(S\mid X^r,\tilde y^r)$ for every $S$ on every data set with a defined posterior, and the two data sets
have a defined posterior together. The new problem has $\alpha^*=0$, $\sigma_*=1$, coefficient $\beta^*/\sigma_*$, and the same
$S_0$, $b_j$, $J_n$, $n_\beta$; A1–A7′ hold for it with the same constants, being statements about the law of $x$, the $b_j$,
$S_0$, the noise law and $\operatorname{Var}(x^\top\beta^*)/\sigma_*^2$. **From now on $\alpha^*=0$, $\sigma_*=1$**, and $\beta^*$ is the rescaled coefficient.

*Losses.* Put $Z^{(a)}_n:=1-\Pi(S\supseteq J_n\mid D_n)$ and $Z^{(b)}_n:=1-\Pi(S_0\mid D_n)$ on data sets with a defined
posterior, and $Z^{(a)}_n=Z^{(b)}_n:=1$ on the others (the convention of §1.1). Both are in $[0,1]$.

**Steps 2–3 (the design event; on it the posterior is a fixed-design posterior).** Let $\mathcal A_n$, $q_n$, $n_B$ and
$(M_E,\varphi_0,g_0,c)$ be as in Lemma B.5, and let $n\ge\max\{3,2s,n_B,n_{C_q+1}\}$, so that A4 and A5 hold at $n$ on every
set of at most $q_n$ predictors and Lemma B.5 gives (o)–(vii). On $\mathcal A_n$, with $s_0=s_0(n)$ the support size at this
$n$ and the class of Part C built with the constants $(s_0,A,M_E,\varphi_0,g_0,c)$:
$$(X,\theta^*)\in\mathcal X_n(p),\qquad\text{and}\qquad(X,\theta^*)\in\mathcal X^{\rm BM}_n(p)\ \text{ if A7′(b) holds at }n .$$
Indeed $X$ is centred with $\|x_j\|^2=n-1$, $2\le p\le n^A$ (A3), $|\operatorname{supp}\theta^*|=s_0\le K$ by (i), (E), (F$_\lambda$),
(F$_w$) are (ii), (iii), (iv), BM($c$) is (vi), and $c>c_0(s,A)\ge L_*(s_0,A)$ by (vi). Also on $\mathcal A_n$, $p_{\rm ret}=p$
and $Cy^r=CX^r\beta^*+Ce=X\theta^*+Ce=C(X\theta^*+e)$: the fixed-design data $(X,\ X\theta^*+e)$ of Part C have the same centred
response and the same standardised design ($X$, Lemma A.3(ii)). So by Lemma A.3, on $\mathcal A_n\cap\{Cy^r\ne0\}$,
$\Pi(S\mid D_n)=\pi_{X,\theta^*,e}(S)$ for every $S$; and $\{Cy^r=0\}$ is null. Hence, almost surely on $\mathcal A_n$, the data set
has a defined posterior and
$$Z^{(b)}_n=Z^{\rm(i)}(X,\theta^*,e),\qquad Z^{(a)}_n=\pi_{X,\theta^*,e}(S\not\supseteq J_n)\le Z^{\rm(iv)}(X,\theta^*,e),$$
the inequality because $J_n\subseteq J^{\rm samp}_n(c)$ (Lemma B.5(vi)). By A1, $e$ is independent of $X^r$, hence of
$\mathcal A_n$, $(X,\theta^*)$ and $J^{\rm samp}_n(c)$, which are functions of $X^r$ (Lemma B.5(vii)).

**Step 4 (integration over the design).** For $s_0'\in\{1,\dots,s\}$ let $C_{\rm FD}(s_0')$, $n_{\rm FD}(s_0')$ be the constants
of Theorem FD for $(s_0',A,M_E,\varphi_0,g_0,c)$ (admissible since $c>c_0(s,A)\ge L_*(s_0',A)$), and put
$$C^\circ:=\max_{s_0'\le s}C_{\rm FD}(s_0'),\qquad n^\circ:=\max_{s_0'\le s}n_{\rm FD}(s_0').$$
They depend only on $(s,A,\bar\kappa,\varphi,c_\psi,C_\beta)$. Let $n\ge\max\{3,2s,n_B,n_{C_q+1},n^\circ\}$. For a raw design
$\xi\in\mathcal A_n$ set $g_n(\xi,e):=Z^{\rm(iv)}(X(\xi),\theta^*(\xi),e)$, and $g_n(\xi,e):=0$ for $\xi\notin\mathcal A_n$ (so $(X,\theta^*)$ is
never evaluated off $\mathcal A_n$); $g_n$ is jointly Borel and $[0,1]$-valued. By Steps 2–3, independence and Fubini,
$$E^*Z^{(a)}_n\le P(\mathcal A_n^c)+E[g_n(X^r,e)]=P(\mathcal A_n^c)+E[\Psi_n(X^r)],\qquad\Psi_n(\xi):=\int g_n(\xi,e)\,dP_e(e)\le C^\circ r_n\mathbf 1_{\mathcal A_n}(\xi),$$
by Theorem FD at the support size $s_0(n)$; the same holds for $Z^{(b)}_n$ with $Z^{\rm(i)}$ at every such $n$ at which A7′(b)
holds. Let $n_{A,L}$ be the least integer at least 3 such that $5n^Ae^{-c_2n/L^4}\le r_n$ for all $n\ge n_{A,L}$, and put
$$C_E:=C^\circ+1,\qquad n_E:=\max\{3,\ 2s,\ n_B(s,A,L),\ n^\circ,\ n_{A,L}\},$$
which depend only on $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$. With Lemma B.5(o):
$$E^*Z^{(a)}_n\le C_E\,r_n\quad\text{for }n\ge\max\{n_{C_q+1},n_E\};\qquad E^*Z^{(b)}_n\le C_E\,r_n\quad\text{for }n\ge\max\{n_{C_q+1},n_\beta,n_E\}\text{ under A7′(b)}.\tag{D.1}$$

**(M) (from the expectation to $O_P$).** Let $\varepsilon>0$. Put $K_\varepsilon:=C_E/\varepsilon$ and let $n'_\varepsilon$ be the least integer
$n\ge n_E$ with $C_Er_n<\varepsilon$; since $r_n$ decreases for $n\ge3$, $K_\varepsilon r_n<1$ for every $n\ge n'_\varepsilon$. Both depend only on
$\varepsilon$ and $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$. Let $n\ge n'_\varepsilon$ and let $Z\in[0,1]$ be a loss that equals 1 on excluded
data sets, with $E^*Z\le C_Er_n$. A failure is an excluded data set or a loss above $K_\varepsilon r_n$. On an excluded data set
$Z=1>K_\varepsilon r_n$, so the failure event is $\{Z>K_\varepsilon r_n\}$, and by Markov's inequality its probability is at most
$C_Er_n/(K_\varepsilon r_n)=\varepsilon$.

**Step 5 (part (a)).** For $n\ge\max\{n_{C_q+1},n'_\varepsilon\}$, (M) with $Z=Z^{(a)}_n$ and (D.1) gives
$\Pi(S\supseteq J_n\mid D_n)=1-O_P(r_n)$ in the sense defined in the statement; $n_\beta$ is not used. For $j\in J_n$,
$1-\mathrm{PIP}_j\le\Pi(S\not\supseteq J_n\mid D_n)$ on every data set with a defined posterior (Lemma A.6(3)), so
$\max_{j\in J_n}(1-\mathrm{PIP}_j)=O_P(r_n)$. If $J_n=\emptyset$, every model contains $J_n$, so $\Pi(S\supseteq J_n\mid D_n)=1$ on
every data set with a defined posterior. ∎ (a)

**Step 6 (part (b)).** Assume A7′(b) with this $C_\beta$ from $n_\beta$ on; then $J_n=S_0$ for $n\ge n_\beta$.
*Expectation.* (D.1) is the first displayed inequality of (b): $E^*\{1-\Pi(S_0\mid D_n)\}\le C_Er_n$ for every
$n\ge\max\{n_{C_q+1},n_\beta,n_E\}$, with the loss 1 on excluded data sets.
*In probability.* For $n\ge\max\{n_{C_q+1},n_\beta,n'_\varepsilon\}$, (M) with $Z=Z^{(b)}_n$ and (D.1) gives
$1-\Pi(S_0\mid D_n)=O_P(r_n)$ along $n\ge n_\beta$.
*Inclusion probabilities.* On every data set with a defined posterior, Lemma A.6(1), applied to $\Pi(\cdot\mid D_n)$
extended by zero, gives $\max_{1\le j\le p}|\mathrm{PIP}_j-\mathbf 1\{j\in S_0\}|\le1-\Pi(S_0\mid D_n)$. (A dropped predictor has
$\mathrm{PIP}_j=0$; if $S_0$ contains a dropped predictor or $s_0>K$, then $\Pi(S_0\mid D_n)=0$ and the bound is trivial.)
*HPM and MPM.* On $\{Z^{(b)}_n<\tfrac12\}$ the data set has a defined posterior and $\Pi(S_0\mid D_n)>\tfrac12$, so by
Lemma A.6(2), $\mathrm{HPM}=S_0$ for every tie rule and $\mathrm{MPM}=S_0$. Hence, for $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$,
$P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\ge1-P^*(Z^{(b)}_n\ge\tfrac12)\ge1-2E^*Z^{(b)}_n\ge1-2C_Er_n$. ∎ (b)

**Step 7 (Corollary 1).** Take $C_\beta:=C_{\rm sel}(s,A)+1$. For $n\ge3$ and $p\le n^A$,
$\log(p\sqrt n)\le(A+\tfrac12)\log n$. If $b_{\min}\ge\underline b$ and $(C_{\rm sel}+1)\sqrt{(A+\tfrac12)\log n/n}\le\varphi\,\underline b$,
then $\varphi\,b_j\ge C_\beta\sqrt{\log(p\sqrt n)/n}$ for every $j\in S_0$: A7′(b) holds at $n$. Since $\log n/n$ decreases on
$n\ge3$ and tends to 0, the condition holds at every $n\ge n^*$, the least $n\ge3$ at which it holds. So $n_\beta\le n^*$,
and Step 6 applies. ∎ (Corollary 1)

**Step 8 (notes 3, 5, 7, 8).**
*Note 3.* **Lemma A.7 (rate lower bound).** Take a data set with a defined posterior and no predictor dropped, and
$S_0\subseteq[p]$ with $1\le s_0<p$ and $s_0+1\le K$. Then $1-\Pi(S_0\mid D_n)\ge1/(1+\sqrt{n+1})$.

*Proof.* For $j\notin S_0$, $S:=S_0\cup\{j\}\in\Omega$, and by Lemma A.2
$\Pi(S\mid D_n)/\Pi(S_0\mid D_n)=\frac{w(s_0+1)}{w(s_0)}\big(\frac{D_{S_0}}{D_S}\big)^{1/2}\big(\frac{2b_0+Q_{S_0}}{2b_0+Q_S}\big)^\nu$.
The first factor is $(s_0+1)/(2p-1-s_0)$ (Lemma A.5); the second is $\ge(n+1)^{-1/2}$ (Lemma A.4(e)); the third is $\ge1$
(Lemma A.4(d)). The $p-s_0$ models $S_0\cup\{j\}$ are distinct and differ from $S_0$, so with $\delta:=1-\Pi(S_0\mid D_n)$,
$\delta\ge(1-\delta)\frac{(p-s_0)(s_0+1)}{(2p-1-s_0)\sqrt{n+1}}$. Now
$(p-s_0)(s_0+1)-(2p-1-s_0)=(s_0-1)(p-s_0-1)\ge0$. So $\delta\ge(1-\delta)/\sqrt{n+1}$, that is $\delta\ge1/(1+\sqrt{n+1})$. ∎

Take a row with $s_0<p$ and $s_0+1\le\min(p,\lfloor n/2\rfloor)$. On a data set with a non-constant response and no
predictor dropped, $K=\min(p,\lfloor n/2\rfloor)$, and Lemma A.7 gives $1-\Pi(S_0\mid D_n)\ge1/(1+\sqrt{n+1})$. On $\mathcal A_n$ no
predictor is dropped, and the response is non-constant almost surely (Steps 2–3), so
$E^*\{1-\Pi(S_0\mid D_n)\}\ge P^*(\mathcal A_n)/(1+\sqrt{n+1})$; and $P^*(\mathcal A_n)\ge1-5n^Ae^{-c_2n/L^4}\to1$ along
$n\ge\max\{3,2s,n_B,n_{C_q+1}\}$ (Lemma B.5(o)). With (D.1) the expectation is between the orders $n^{-1/2}$ and
$\sqrt{\log n/n}$. If $s_0=p$ or $s_0=K$, no model of $\Omega$ strictly contains $S_0$ and Lemma A.7 does not apply.
*Note 5.* The first claim is Lemma A.6(1). Let $q\in(0,1)$ and $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$. On
$\{Z^{(b)}_n<\min(q,1-q)\}$ the posterior is defined, $\mathrm{PIP}_j\ge1-Z^{(b)}_n>q$ for $j\in S_0$ and
$\mathrm{PIP}_j\le Z^{(b)}_n<q$ for $j\notin S_0$, so $\{j:\mathrm{PIP}_j>q\}=S_0$. By Markov's inequality and (D.1) the
complement has probability at most $C_Er_n/\min(q,1-q)$.
*Note 7.* It is (M) as used in Step 6 ("In probability"). $C_E=C^\circ+1$, and $C^\circ$ is an existence constant:
Theorem FD gives no formula for it.
*Note 8.* In Corollary 1, $C_\beta=C_{\rm sel}(s,A)+1$ is a function of $(s,A)$, so $C_E$ and $n_E$ depend only on
$(s,A,L,c_\psi,\bar\kappa,\varphi)$, and both displayed inequalities of (b) hold for $n\ge\max\{n_{C_q+1},n^*,n_E\}$. ∎

## Deliverable notes for Parts C and D (not part of the proof text)

Writer: F2, 2026-12-08, under CP-A v2 as signed by HQ, final pass 23:45 CST (C.2 with its own scale event, explicit
$C_T$ and the signed three-term bound; the union over $j\in J^{\rm samp}$ with its factor $s_0$; C.5 inlined into C.6;
C.7(b), C.8 and the signal step in one lemma, order Fit, Signal, Noise, Conclusion; C.9 as the first paragraph of the
proof of Theorem FD; D6 adopted; A.7 in Step 8). "Signed" = `Theory_work/Dept/t2/THM2.md`; "new" = line numbers of
this file. **The proof text is l.1–328; this heading is l.330.** Every proof is written out in full.

### (i-a) Old ↔ new table

Kinds: **kept** (same text; at most connecting words changed) / **compressed** (same content and argument, restated
shorter; what changed is named) / **inlined** / **moved** / **cut**. The column "Lean declaration" is left empty for
another seat.

| signed item | signed lines | new item | new lines | kind | Lean declaration |
|---|---|---|---|---|---|
| Setting of Part C; class; (E), (F$_\lambda$), (F$_w$) | 434–441 | Setting | 3–10 | kept, verbatim | |
| BM($c$); data; posterior; noise; null event | 443–447 | Setting | 12–16 | compressed (wording); the null event is treated once here (the signed repeats at 464–465 and 657 are folded in) | |
| $J^{\rm samp}$, $Z^{\rm(iv)}$, $Z^{\rm(i)}$; Borel remark | 448–450 | Setting | 17–19 | kept | |
| Theorem FD | 452–454 | Theorem FD | 21–23 | kept, verbatim | |
| convention "for $n\ge n_0$" | 456–457 | after Theorem FD | 25–27 | compressed: "$n_0\ge16$" is in the list of $n_0$ | |
| contrast coordinates | 459–466 | Contrast coordinates | 29–35 | kept ("$b>0$" folded in) | |
| score ratio (C.1), also outside $\Omega$ | 466–467 | (C.1) | 35–36 | kept | |
| $J(S)$, $J'(S)$, $S'$, superset, underfitting, $\eta_n$, $C_A$, $\tau_j$ | 468–470 | notation | 37–39 | kept, verbatim | |
| Lemma C.1, statement (a), (b) | 472–475 | Lemma C.1 | 41–44 | kept, verbatim | |
| Lemma C.1, proof of the two tails of (a) (mgf, Chernoff) | 477–480 | proof of C.1(a) | 46–48 | replaced by the citation (decision D6): Laurent and Massart (2000), (4.3), (4.4) | |
| C.1: $2\sqrt{dx}\le d+x$; monotonicity in $d$; proof of (b) | 481–483 | proof of C.1 | 48–50 | kept | |
| Lemma C.2, statement | 485–490 | Lemma C.2 | 52–56 | compressed: stated at $m^\sharp_n$ only; the signed three-term bound, the constants and the explicit $C_T$ kept | |
| C.2, contrast marginals, (C.2) | 492–497 | *Contrast marginals* | 58–64 | compressed: the density is the A.1/A.2 integral at dimension $N$; weights $w$ in place of $\varpi$ | |
| C.2, envelope, (C.3) | 498–501 | *Envelope* | 65–68 | kept; (C.3) written with $w(\lvert S\rvert)$, $w(s_0)$ | |
| C.2, scale event | 502–506 | *Scale event* | 69–73 | kept, verbatim | |
| C.2, numerator | 507–509 | *Numerator* | 74–76 | kept; $E_e\mathsf N_{\mathcal E}=\sum_{\mathcal E}w(\lvert S\rvert)$ | |
| C.2, denominator, (C.4) | 510–519 | *Denominator* | 77–86 | kept, verbatim | |
| C.2, assembly | 520–525 | *Assembly* | 87–93 | compressed: only $m=m^\sharp_n$ | |
| good event: $\chi^2_J$, $N_S$, $V_S$; (G1)–(G4) | 527–535 | The good event | 95–103 | kept, verbatim | |
| Lemma C.3 and proof | 537–547 | Lemma C.3 | 105–115 | kept, verbatim | |
| remark "(G4) is where $C_*$ comes from" | 549 | — | — | cut | |
| sequences $\delta_n$, $\delta''_n$, $\rho_n$; $C_m$ | 551–555 | paragraph after C.3 | 117–118 | compressed: $\delta_n$ kept, $\bar\delta_n$ named; $C_m$ is that of Lemma A.5(d); $\delta''_n$, $\rho_n$ not named (their bounds are in $n_0$) | |
| Lemma C.4(a) | 558, 564–565 | Lemma C.4(a) | 121, 127–128 | kept; the parenthesis "(when $Cy^r\ne0$)" is covered by the Setting | |
| Lemma C.4(b) | 559, 565–566 | Lemma C.4(b) | 122, 128–129 | kept; "$\delta_n\le\bar\delta_n\le\frac12$" said in the proof | |
| Lemma C.4(c) | 560–561, 566–572 | Lemma C.4(c) | 123–124, 129–135 | compressed: "$N/2\le E_n\le2N$" in place of "$N(1-\delta_n)\le E_n\le N(1+\delta''_n)$"; same proof | |
| Lemma C.4(d) | 562, 572–573 | Lemma C.4(d) | 125, 135–137 | compressed: hypothesis $B\ge N/2$; bound $\frac{8(M+1)}{N\varphi_0^2}\le1$ in place of $\rho_n$ | |
| Lemma C.5 (one superset), statement | 575–577 | Lemma C.6(a) and the display in its proof | 145–146, 155 | inlined into C.6 | |
| Lemma C.5, proof | 578–585 | proof of C.6(a) | 149–156 | inlined, same proof (determinant, numerator, denominator) | |
| $\epsilon_n$ | 587–588 | proof of C.6(a), *Truncation*; $n_0$ | 156–158, 198 | compressed: not named; its bound is the $n_0$ condition | |
| Lemma C.6, statement | 590–595 | Lemma C.6 | 139–147 | compressed: $2^j$ in place of $e^{j\epsilon_n}$ in $\Upsilon_n$ (weights $a_J$); $q_n$ free of $\epsilon_n$; $e$ for $e^{\rho_n}$; $\Xi_j$ kept | |
| Lemma C.6(a), proof | 597–598 | proof of C.6(a) | 156–160 | kept | |
| Lemma C.6(b), proof | 599–602 | proof of C.6(b) | 161–164 | kept (arithmetic for the new $q_n$) | |
| Lemma C.7(a) | 605, 608–610 | Lemma C.7(a) | 167, 170–172 | kept | |
| Lemma C.7(b), statement | 606–607 | display in the proof of C.7(b) | 183 | inlined ("+1" for "$+\rho_n$") | |
| Lemma C.7(b), proof | 610–618 | proof of C.7(b), *Fit* | 174–182 | inlined, same proof, both sign cases | |
| Lemma C.8(a) | 622, 626–628 | proof of C.7(b), *Signal* | 184–187 | inlined | |
| Lemma C.8(b) | 623–624, 628–631 | proof of C.7(b), *Noise*, *Conclusion* | 189–191 | inlined at $L=L_*$ | |
| Lemma C.9, statement | 633–637 | proof of Theorem FD, *Assembling the underfitting mass*, displays (C.6), (C.7) | 202–205 | inlined into the proof of Theorem FD; $e$ for $e^{\rho_n}$ | |
| Lemma C.9, proof | 639–645 | same paragraph | 206–211 | inlined, same proof | |
| remark "this is where $j_0$ comes from" | 647–648 | — | — | cut | |
| threshold $n_0$ | 650–654 | The threshold $n_0$ | 195–198 | kept, one list; see (i-c) | |
| repeat of two $n_0$ conditions; null event | 656–657 | — | 200 | cut (duplicate) | |
| the signal; (C.5) | 659–662 | Lemma C.7(b): statement, *Signal*, *Conclusion* | 168–169, 187–188, 192–193 | moved into Lemma C.7(b); (C.5) is now its display, with $e$ for $e^{\rho_n}$ | |
| remark on the two parts of $L_*$ | 663–664 | — | — | cut | |
| bound for $Z^{\rm(iv)}$ (union over $j\in J^{\rm samp}$ of $\mathcal U_j$, factor $s_0$) | 666–673 | *Bound for $Z^{\rm(iv)}$* | 213–220 | kept; cites (C.6), (C.7) where the signed text cites Lemma C.9 | |
| bound for $Z^{\rm(i)}$ under BM($c$) | 675–681 | *Bound for $Z^{\rm(i)}$* | 222–228 | kept; cites (C.6) | |
| "Use of the class hypotheses in Part C" | 683–687 | — | — | cut (recap) | |
| Part D, hypothesis line | 691 | Part D | 232 | kept | |
| Step 1 | 693–700 | Step 1 | 234–240 | compressed (wording only; every claim kept) | |
| losses | 702–703 | *Losses* | 242–243 | kept, verbatim | |
| Step 2 | 705–711 | Steps 2–3, first half | 245–251 | compressed (wording) | |
| Step 3 | 713–721 | Steps 2–3, second half | 251–258 | compressed (wording); the closing clause "no quantity that depends on the response enters them" cut | |
| Step 4, (D.1) | 723–734 | Step 4 | 260–271 | compressed (wording); zero extension off $\mathcal A_n$ and maximum over $s_0'\le s$ kept; "By Step 3" reads "By Steps 2–3" | |
| by-product sentence | 735 | — | — | cut | |
| Step 5, Markov / failure-event argument | 737–742 | (M) | 273–278 | moved: written once for Steps 5, 6 and note 7 | |
| Step 5, rest | 742–745 | Step 5 | 280–284 | kept | |
| Step 5, two closing remarks | 745–747 | — | — | cut | |
| Step 6 | 749–760 | Step 6 | 286–296 | kept; "In probability" cites (M) | |
| Step 7 | 762–766 | Step 7 | 298–302 | kept, verbatim | |
| Lemma A.7 and proof (Part A) | 271–279 | Step 8, in note 3 | 305–313 | moved, verbatim | |
| Step 8, note 3 | 769–774 | note 3 | 315–320 | kept ("Step 3" reads "Steps 2–3") | |
| Step 8, note 5 | 775–778 | note 5 | 321–324 | kept, verbatim | |
| Step 8, note 7 | 779–780 | note 7 | 325–326 | compressed: points to (M) | |
| Step 8, note 8 | 781–782 | note 8 | 327–328 | kept, verbatim | |

Numbering: Lemmas C.1–C.4, C.6, C.7, Theorem FD and displays (C.1)–(C.5), (D.1) keep their signed numbers. There is no
Lemma C.5, C.8 or C.9 in the new text; the content of the signed Lemma C.9 is the paragraph with the new display tags
(C.6) (pointwise bound) and (C.7) (expectation of the tail). The heading "Steps 2–3" keeps the numbers of Steps 4–8.

### (i-b) Exceptional events and their probabilities

| event | signed lines | new lines | bound, signed | bound, new | Lean declaration |
|---|---|---|---|---|---|
| $\{Cy^r=0\}$ (constant response) | 446–447, 464–465, 657, 716 | 15–16, 254 | $P_e$-null | same | |
| $\mathcal B_n^c$, scale event of C.2 | 500–506 | 67, 69–73 | $(8+24M)/(n-1)$ (Chebyshev) | same | |
| $\{E'>2N\}$ in C.2 | 523–524 | 92 | $e^{-N/8}$ | same | |
| (G1) fails | 532, 539–540 | 100, 107–108 | $2/n$ | same | |
| (G2) fails | 533, 540–543 | 101, 108–111 | $1/n$ | same | |
| (G3) fails | 534, 543–544 | 102, 111–112 | $1/n$ | same | |
| (G4) fails | 535, 544–547 | 103, 112–115 | $1/n$ | same | |
| $\mathcal G_n^c$ | 537 | 105 | $5/n$ | same | |
| $\mathcal A_n^c$ (design event) | 369, 729–734 | 266–271 | $5n^Ae^{-c_2n/L^4}$ (Lemma B.5(o)); $\le r_n$ for $n\ge n_{A,L}$ | same | |
| failure event of (a), (b): excluded data set or loss $>K_\varepsilon r_n$ | 739–742, 752–753 | 276–278, 280, 289 | $\varepsilon$ | same | |
| $\{Z^{(b)}_n\ge\frac12\}$ | 758–760 | 294–296 | $2C_Er_n$ | same | |
| $\{Z^{(b)}_n\ge\min(q,1-q)\}$ (note 5) | 776–778 | 322–324 | $C_Er_n/\min(q,1-q)$ | same | |

No event and no probability bound changes.

### (i-c) The conditions of $n_0$, old form → new form

Signed list: l.650–654 (with the inline "once …" at 540, 564, 568, 599, 617 and the repeat at 656–657). New list:
l.195–198 (the conditions are on l.197–198). Each depends only on $(s_0,A,M,\varphi_0,g_0,c)$, before and after. Exact
places of statement and use, old → new, are in table (i-d).

| # | signed form | new form | used in (new) | Lean declaration |
|---|---|---|---|---|
| 1 | $n\ge16$ | same | C.2 ($I\subseteq[\frac34,\frac54]$); $\log2+\frac12\log(n+1)\le\log n$ in C.7(b) | |
| 2 | $N\ge4\log n$ | same | C.3 (G1) | |
| 3 | $3\sqrt{\log n/N}\le1$ | same | C.4(a) | |
| 4 | $3\sqrt{\log n/N}+C_AC_m(\log n)^2/N\le\frac12$ | $\bar\delta_n\le\frac12$ (the same expression, now named $\bar\delta_n$) | C.4(b) | |
| 5 | $N\varphi_0^2\ge1$ | same | C.4(c) | |
| 6 | $\delta''_n\le1$, $\delta''_n=3\sqrt{\log n/N}+(12b_0+8)(M+1)/N$ | $(12b_0+8)(M+1)+3\sqrt{N\log n}\le N$ (the same inequality times $N$) | C.4(c), $E_n\le2N$ | |
| 7 | $\rho_n\le1$, $\rho_n=8(M+1)/(N\varphi_0^2)$ | $8(M+1)\le N\varphi_0^2$ | C.4(d) | |
| 8 | $e^{2\epsilon_n}\le4$, "with $\epsilon_n$ replaced by its bound in $(s_0,A)$ and $n$" | $\big(\bar\delta_n+\frac{0.02n+1}{n^2-1}\big)C_A\log n\le\log2$ | C.6(a), *Truncation* | |
| 9 | $q_n\le\frac12$ for $q_n=[\frac{eC_A\log n}{4(n+1)}(1+\frac1{g_0})e^{2\epsilon_n}]^{1/2}$ | $q_n\le\frac12$ for $q_n=[\frac{eC_A\log n}{n+1}(1+\frac1{g_0})]^{1/2}$ (larger or equal; free of $p$) | C.6(b) | |
| 10 | $n\ge c/(c-L_*)$ | same | C.7(b), *Signal* | |
| 11 | $n/5\ge(s_0(A+1)+2)\log n$ | same | C.7(b), *Conclusion* | |

On 8: signed l.587–588 gives $\upsilon_n-1\le2(\delta_n+\frac{0.02n+1}{n^2-1})$ and $\epsilon_n=(\upsilon_n-1)C_A\log n/2$, so "its bound"
is $(\delta_n+\frac{0.02n+1}{n^2-1})C_A\log n$ with $\delta_n\le\bar\delta_n$; the new condition is that bound $\le\log2$. It implies
$(\upsilon_n-1)C_A\log n\le2\log2$, which is $e^{2\epsilon_n}\le4$. On 9: the new threshold may be larger; its dependence is
the same.

### (i-d) Exact old → new locations of the key inequalities and of every retained threshold

"s." = line of the signed THM2.md; "n." = line of this file. "stated" is where the item is defined or listed; "used"
is the line where the proof invokes it.

| item | signed: stated / used | new: stated / used | form, old → new | Lean declaration |
|---|---|---|---|---|
| Theorem FD, both loss bounds | s.454 | n.23 | unchanged | |
| signal inequality (C.5) | s.662; derived s.659–662 | n.169 (statement of Lemma C.7(b)); derived n.184–193 (*Signal* n.184–188, *Noise* n.189–190, *Conclusion* n.191–193) | $e^{\rho_n}n^{-2}$ → $e\,n^{-2}$ (signed uses $\rho_n\le1$ at s.669) | |
| bound for a family of small underfitting models (signed Lemma C.9) | s.636; expectation s.637 | n.204, tag (C.6); expectation n.205, tag (C.7) | $e$ for $e^{\rho_n}$ | |
| pointwise bound for $Z^{\rm(iv)}$, factor $s_0$ over $j\in J^{\rm samp}$ | s.670; expectation s.671–673 | n.217; expectation n.218–220 | unchanged | |
| pointwise bound for $Z^{\rm(i)}$ under BM($c$) | s.679; expectation s.680–681 | n.226; expectation n.227–228 | unchanged | |
| (D.1), both expectation bounds | s.734 | n.271 | unchanged | |
| C.2: hypothesis $n\ge16$ | s.485 / s.516 | n.52 / n.83 | unchanged | |
| C.2: three-term bound and $C_T$ | s.488, s.490 | n.55 | at $m^\sharp_n$ only; $C_T$ unchanged | |
| C.2: $R_{m^\sharp_n}\le n^{-(s_0+2)/2}$ | s.524 | n.90 | unchanged | |
| C.2: $(8+24M)/(n-1)$ | s.506 / s.523 | n.73 / n.92 | unchanged | |
| C.2: $e^{-N/8}$ | s.523 | n.92 | unchanged | |
| $n_0$: $n\ge16$ | s.652 / s.516 | n.197 / n.83 | unchanged | |
| $n_0$: $N\ge4\log n$ | s.652 / s.540 | n.197 / n.108 | unchanged | |
| $n_0$: $3\sqrt{\log n/N}\le1$ | s.652 / s.564 | n.197 / n.127 | unchanged | |
| $n_0$: $\delta_n\le\frac12$ | s.652 / s.559 | n.197 / n.122, n.128 | expression unchanged, named $\bar\delta_n$ | |
| $n_0$: $N\varphi_0^2\ge1$ | s.652 / s.568 | n.197 / n.131 | unchanged | |
| $n_0$: $\delta''_n\le1$ | s.653 / s.617 | n.197 / n.135 | → $(12b_0+8)(M+1)+3\sqrt{N\log n}\le N$ | |
| $n_0$: $\rho_n\le1$ | s.653 / s.669 | n.198 / n.125, n.137 | → $8(M+1)\le N\varphi_0^2$ | |
| $n_0$: $e^{2\epsilon_n}\le4$ | s.653 / s.599 | n.198 / n.157 | → $(\bar\delta_n+\frac{0.02n+1}{n^2-1})C_A\log n\le\log2$ | |
| $n_0$: $q_n\le\frac12$ | s.653 / s.595, s.599 | n.198 / n.147, n.161 | same condition on the new (larger) $q_n$ | |
| $n_0$: $n\ge c/(c-L_*)$ | s.654, s.656 / s.660 | n.198 / n.188 | unchanged | |
| $n_0$: $n/5\ge(s_0(A+1)+2)\log n$ | s.654, s.657 / s.661–662 | n.198 / n.192 | unchanged | |
| $n_{\rm FD}$ | s.452–453; $n_{\rm FD}:=n_0$ s.681 | n.21–22; n.228 | unchanged | |
| $n_B$ (defined in Lemma B.5) | used s.705–706, s.726, s.732, s.773 | used n.245–246, n.263, n.269, n.319 | unchanged | |
| $n^\circ$, $C^\circ$ | s.725 / s.726, s.732 | n.262 / n.263, n.269 | unchanged | |
| $n_{A,L}$ | s.731 / s.732 | n.268 / n.269 | unchanged | |
| $n_E$, $C_E$ | s.732 / s.734 | n.269 / n.271 | unchanged | |
| $K_\varepsilon$, $n'_\varepsilon$ | s.737–738 / s.739, s.752 | n.273–274 / n.280, n.289 | unchanged | |
| $n_\beta$ (property of the sequence of laws) | used s.749, s.751 | used n.286, n.288 | unchanged | |
| $n^*$ | s.765 / s.782 | n.301 / n.328 | unchanged | |
| Lemma A.7 and note 3: "no predictor dropped" | s.271; s.770–771 | n.305; n.316–317 | unchanged | |
| note 5: strict inequalities for every $q\in(0,1)$ | s.775–778 | n.321–324 | unchanged | |

### (ii) Line count

Raw lines of this file, heading to the line before the next heading, blank lines included (as for THM2.md, where
Part C is l.432–688 and Part D is l.689–783). Text wrapped at ≈ 120 characters; display equations one per line.

| | signed | new | change |
|---|---|---|---|
| Part C | 257 | **229** (l.1–229) | −28 (−11%) |
| Part D | 95 | **100** (l.230–329), of which 10 are Lemma A.7 moved in from Part A (l.305–314) | +5; **−5** on the signed content of Part D (90) |
| C + D | 352 | **329** (319 without A.7) | −23; −33 on like-for-like content |

**This is well above the plan** (CP_A v2 §4.2: C ≈ 191, D ≈ 75, together ≈ 266). My Section A estimate was too low
by about 38 lines in Part C and 25 in Part D. Where the difference is, in lines against my own block budget:
- Part C. C.2 at its signed length with all six steps and the signed three-term bound (42 against 34 budgeted): +8.
  C.6 with the proof of C.5 written out (26 against 19): +7. The family bound, $n_0$ and the proof of FD with the two
  applications as signed (33 against 23): +10. Setting, Theorem FD and notation (37 against 32): +5. C.4 and the
  $\delta_n$ paragraph (20 against 18), C.7 (28 against 25), the good event and C.3 (21 against 19): +7. C.1 with the
  citation (10 against 12): −2.
- Part D. I had budgeted cuts in Steps 1–4 and 6–8 that, on writing, would have meant dropping sentences that carry
  content (the reduction, the class membership check, the Fubini step with the zero extension, the PIP and HPM
  clauses). Those are kept. The real saving is the Markov argument written once (−6), the by-product and the two
  closing remarks of Step 5 (−4) and wording in Steps 1–4 (−2), offset by the (M) block (+7) and by A.7 (+10).

### (iii) Places where I am not certain the new wording says exactly what the signed text says

1. **Lemma C.4(c), bounds on $E_n$.** Signed: $N(1-\delta_n)\le E_n\le N(1+\delta''_n)$. New: $N/2\le E_n\le2N$, by the signed
   proof line (it still shows $E_n\ge N(1-\delta_n)$). Uses: C.4(d) at $B=E_n$ and the cap $E_n\le2N$ in *Fit*.
2. **Lemma C.4(d).** Signed hypothesis "$B\ge N(1-\delta_n)$", conclusion "$\le\rho_n$". New: "$B\ge N/2$", conclusion
   "$\le\frac{8(M+1)}{N\varphi_0^2}\le1$". The signed proof uses its hypothesis only through $B\ge N/2$ (lead and Astra
   re-derived this). The symbol $\rho_n$ no longer appears anywhere; "$e$" stands where the signed text has $e^{\rho_n}$,
   as the signed proof of Theorem FD already writes.
3. **Lemma C.6.** $\Upsilon_n$ and $q_n$ are redefined ($2^j$ for $e^{j\epsilon_n}$), so they are larger than the signed ones by
   a bounded factor; $c_q$ and $K_{s_0,j_1}$ are unchanged. Statement (a) now has two halves: the bound for one $J$
   (the content of the signed C.5 after truncation) and the sum. The signed display of C.5, with $\frac{\upsilon_n}2\chi^2_J$,
   survives only inside the proof (l.155). If another result cites C.5's display, that is where it is.
4. **$n_0$, condition 8** (table (i-c)): my explicit reading of "with $\epsilon_n$ replaced by its bound".
5. **Lemma C.7(b).** It now states (C.5) and so carries the hypothesis $J\cap J^{\rm samp}\ne\emptyset$; the signed C.7(b)
   (no signal hypothesis) is the display at l.183, and the signed C.8(b) for general $L\ge4C_*$ is specialised to
   $L_*$. In *Noise* I kept the signed chain "$N_S\le C_*\log n\le\frac{C_*}{L_*}\Delta_S\le\frac14\Delta_S$". The order is Fit,
   Signal, Noise, Conclusion; in the signed text the signal bound is used in the proof of FD after C.8, so the
   sentence "If $j\in J\cap J^{\rm samp}$ …" (l.187–188) is the signed l.659–660 moved into the lemma. In *Conclusion* I
   added the explicit link "$V_S/8\ge\frac{L_*}{32}\log n$" (l.192), which the signed text leaves to C.8(b).
6. **Lemma C.2, weights.** (C.3) and the numerator use $w(|S|)$ where the signed text uses $\varpi(S)=w(|S|)/\sum_\Omega w$;
   the ratio is the same, and $\sum_{\mathcal E}w(|S|)=w(s_0)R_{m^\sharp_n}$ replaces "$\varpi(\mathcal E)/\varpi(S_0)=R_m$". The
   statement keeps the signed three-term bound and the explicit $C_T$, but only at $m=m^\sharp_n$ (signed: every
   $0\le m\le K$). If any other result cites C.2 at another $m$, one line restores it.
7. **Lemma C.2, contrast marginals.** "This is the integral of Lemmas A.1 and A.2 at dimension $a=N$ …" replaces the
   signed "By Lemma A.1 … because $0.51+N/2=\nu$". It relies on the gamma integral in the proof of Lemma A.2 being
   stated for a general shape and rate (it is, in F3's Part A as in the signed l.193–195).
8. **Lemma A.5(d)** is cited for $m^\sharp_n+s_0\le C_m\log n$ and for $R_m$. I checked F3's text
   (`write/PART_AB.md` l.109–113): $R_m$, $m^\sharp_n$ and "$m^\sharp_n+s_0\le C_m\log n$, $C_m:=2s_0+1+\frac{s_0A+(s_0+2)/2}{\log2}$"
   are there, under $p\le n^A$. I no longer repeat the value of $C_m$.
9. **Lemma C.1(a) by citation.** I have not seen the paper; the locator (§4.1, p. 1325, (4.3), (4.4)) is Astra's
   verification. The lemma is for integer $d\ge1$, which is all Part C uses.
10. **Setting.** "all bounds of Part C are for $Cy^r\ne0$ (so $s_y>0$), and the null event does not affect expectations"
    stands for three signed sentences (464–465, 657). "is their posterior (Lemma A.2; …), defined when $Cy^r\ne0$"
    merges two signed sentences.
11. **(M).** Stated for one loss $Z$ at one index $n\ge n'_\varepsilon$ with $E^*Z\le C_Er_n$; Steps 5 and 6 give the index
    ranges as signed. $K_\varepsilon$, $n'_\varepsilon$ are those of the signed Step 5.
12. **Step 5.** The sentences "(The probability of an excluded data set is still bounded by the argument above.)" and
    the one on tie rules are cut, as planned. The first is covered by (M); "for every tie rule" stays in Step 6.
13. **Note 3** refers to "Steps 2–3" where the signed text says "Step 3". **Note 7** reads "It is (M) as used in Step 6".
14. **The family bound (signed Lemma C.9)** is now a paragraph of the proof of Theorem FD with the tags (C.6), (C.7); it
    opens under "Let $n\ge n_0$" and says "on $\mathcal G_n$", as the signed lemma does. It still says "at most
    $2^{s_0}-1$" in the argument and uses $2^{s_0}$ in the display, as signed. The tags (C.6), (C.7) are new and are
    display tags, not Lemmas C.6, C.7.
15. **Steps 1–4, wording.** Step 1: "and the same $S_0$, $b_j$, $J_n$, $n_\beta$; A1–A7′ hold for it with the same
    constants, being statements about …" merges two signed sentences. Steps 2–3: "$Cy^r=CX^r\beta^*+Ce=X\theta^*+Ce=C(X\theta^*+e)$"
    carries the signed "the same centred response". Step 4: "which depend only on …" for "$C_E$ and $n_E$ depend only
    on …". No index, hypothesis or equality was dropped.
16. **Interfaces with Parts A–B (F3).** I cite B.5 (o), (i)–(iv), (vi), (vii) only; nothing cites B.5(v), B.4 or a
    "§8". A.7 is stated and proved in Step 8. Nothing I could not reconcile.
