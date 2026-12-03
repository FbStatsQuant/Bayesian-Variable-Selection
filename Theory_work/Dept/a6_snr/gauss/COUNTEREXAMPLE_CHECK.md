# G-c — line check of the unequal-variance counterexample (Lead-K, 2026-12-01)

**Status: checked note. Not lock text and not paper text** (Manager order of 2026-12-01; whether it becomes a
proposition is the owner's later decision). Object checked: `GAUSS_JOINT_2026-12-01.md`, verdict item 4, with the
construction of `GAUSS_REVIEW_ASTRA_2026-12-01.md` ("Explicit stress test"). Independent cross-check by the Lead's
Astra adviser: `COUNTEREXAMPLE_CHECK_ASTRA.md` (written without access to this file); reconciliation in §6.

## Verdict: **TRUE**

The claim holds as stated, with three precisions that do not change it:

1. the convergence is **in probability**: $\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\to0$ in $P^*$-probability;
2. the condition is $A(\varrho-1)>\tfrac12$ with **strict** inequality, $\varrho=1/v$, $v=q+(1-q)\delta^2$; at
   $q=\tfrac14$, $\delta=\tfrac12$: $v=\tfrac7{16}$, $\varrho=\tfrac{16}7$, and the condition reads $A>\tfrac7{18}$, so it
   holds for every $A\ge1$. Only sufficiency is checked; nothing is claimed when $A(\varrho-1)\le\tfrac12$;
3. the divergence is slow: the largest log odds against the truth among the one-null additions $S_0\cup\{j\}$ are
   $\{A(\varrho-1)-\tfrac12\}\log n-\tfrac\varrho2\log\log p+O_P(1)$ (§4 gives a lower bound; §6 the exact form), so at
   moderate $n$ the true model keeps visible mass (§5).

The size $b\ne0$ of the true effect plays no role in the failure; it is fixed only so that the signal assumptions hold.

## 1. Construction and the method's posterior

Fix $A\ge1$, $q\in(0,1)$, $\delta\in(0,1)$, $b\ne0$. Let $p=p_n=\lfloor n^A\rfloor$ and $n\ge4$, so $p\ge4$. Row $i\le n$:
$B_i\sim$ Bernoulli$(q)$, $w_i$, $z_{i1},\dots,z_{i,p-1}$, $e_i$ standard normal, all independent. Candidates
$x_{\mathcal C}=(w,x_1,\dots,x_{p-1})$ with $x_j=B z_j/\sqrt q$ (the $p-1$ null candidates are switched on or off together).
Response $y=b\,w+u$, $u=\{B+\delta(1-B)\}e$. Write $N_1=\sum_iB_i$.

Posterior as coded ([W3P] §0 = `Theory_work/Wave3/W3-POST/STATEMENT.md:16–30`; L-SCORE): retained columns centred and
scaled to $\|X_j\|^2=n-1$; $\mathsf y=Cy/s_y$, $\|\mathsf y\|^2=n-1$; $G_S=X_S^\top X_S$, $H_S=(n+1)G_S+I$,
$D_S=\det H_S/\det(G_S+I)$, $Q_S=\mathsf y^\top\mathsf y-n\,z_S^\top H_S^{-1}z_S$ with $z_S=X_S^\top\mathsf y$,
$\nu=a_0+n/2$, $a_0=b_0=0.01$, and
$$\pi(S)\ \propto\ w(|S|)\,D_S^{-1/2}(2b_0+Q_S)^{-\nu},\qquad w(k)=\tfrac12\Big/\tbinom{2p-1}k,\qquad |S|\le K=\min\{p,\lfloor n/2\rfloor\}.$$
Almost surely on $\{N_1\ge1\}$ no column is constant and $y$ is not constant, so all $p$ candidates are retained;
$P(N_1=0)=(1-q)^n$.

## 2. Which hypotheses of Cor M1(ii)(b) hold

Target. $E(wu)=0$ and $E(x_ju)=q^{-1/2}E(B)E(z_j)E(e)=0$, and $\operatorname{Var}(x_{\mathcal C})=I_p$. So the best linear
predictor of $y$ from the candidates is $b\,w$: $\alpha_{\mathcal C}=0$, $\beta^{\mathcal C}=b\,e_w$,
$S_0^{\mathcal C}=\{w\}$, residual $\varepsilon_{\mathcal C}=u$, $\sigma^2_{\mathcal C}:=\operatorname{Var}(u)=q+(1-q)\delta^2=v$.

| Hypothesis | Holds? | Reason |
|---|---|---|
| $2\le|\mathcal C|\le n^A$; candidates fixed before the data | yes | $|\mathcal C|=\lfloor n^A\rfloor$ |
| A9′: i.i.d. pairs; $\operatorname{Var}(x_{\mathcal C})$ nonsingular | yes | $\operatorname{Var}(x_{\mathcal C})=I$ |
| A9′: $\varepsilon_{\mathcal C}\sim N(0,\sigma^2_{\mathcal C})$, independent of $x_{\mathcal C}$ | **no** | Given $x_{\mathcal C}$, $u\sim N(0,1)$ if $B=1$ and $N(0,\delta^2)$ if $B=0$, and $B=\mathbf 1\{x_1\ne0\}$ a.s. (there is at least one null candidate). So the residual is **exactly normal given the candidates, with mean zero and one of two variances**; it is not independent of them, and its marginal law is a two-point scale mixture of normals. The conditional mean of $y$ is linear and correctly specified. |
| A10 | yes | $|S_0^{\mathcal C}|=1$ |
| candidate A4 | yes, $L=q^{-1/2}$ ($=2$) | For $a\in\mathbb R^{p-1}$, $a_w\in\mathbb R$ and $T=a_ww+\sum_ja_jx_j$: given $B$, $T\sim N(0,a_w^2+B\|a\|^2/q)$, so $Ee^{tT}\le\exp\{t^2(a_w^2+\|a\|^2/q)/2\}\le\exp\{q^{-1}t^2\operatorname{Var}(T)/2\}$, $\operatorname{Var}(T)=a_w^2+\|a\|^2$. For all $a$, not only sparse ones. |
| candidate A5 | yes, $c_\psi=1$ | $\operatorname{Corr}(x_{\mathcal C})=I$ |
| candidate A6 (new form) | yes, $\bar\kappa=b^2/v$ | $\operatorname{Var}(x_{\mathcal C}^\top\beta^{\mathcal C})=b^2$. (Old form: $b^{\mathcal C}_w=|b|/\sqrt v$.) |
| candidate A7′(a) | yes, $\varphi=1$ | $\operatorname{Corr}=I$ |
| candidate A7′(b), any fixed $C_\beta$ | yes, from some $n_\beta$ on | $\varphi\,b^{\mathcal C}_{\min}=|b|/\sqrt v$ is fixed and $\sqrt{\log(p\sqrt n)/n}\to0$ |

So every hypothesis of Cor M1(ii)(b) holds except the constant-variance (independence) part of A9′, and its conclusion
$1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})=O_P(r_n)$ fails by §4. The inflation factor of the memo is
$\varrho=E(x_j^2u^2)/\{E(x_j^2)E(u^2)\}=1/v$.

## 3. Exact odds of a one-candidate superset (deterministic; any data set in the proof domain)

Let $S_0=\{w\}$ and $S_j=\{w,j\}$ for a null $j$ (in the model space since $2\le K$). Then
$$\log\frac{\pi(S_j)}{\pi(S_0)}=\underbrace{\log\frac{w(2)}{w(1)}}_{(P)}\ \underbrace{-\tfrac12\log\frac{D_{S_j}}{D_{S_0}}}_{(O)}\ +\ \underbrace{\nu\log\frac{2b_0+Q_{S_0}}{2b_0+Q_{S_j}}}_{(L)} .$$

**(P)** $w(2)/w(1)=\binom{2p-1}1/\binom{2p-1}2=1/(p-1)$, so $(P)=-\log(p-1)$.

**(O)** For an eigenvalue $\lambda\ge0$ of $G_S$ the factor of $D_S$ is $\{(n+1)\lambda+1\}/(\lambda+1)\in[1,n+1]$. So
$D_{S_j}\le(n+1)^2$. And $G_{S_0}=n-1$ gives $D_{S_0}=\{(n+1)(n-1)+1\}/n=n$. Hence
$(O)\ge-\tfrac12\log\{(n+1)^2/n\}\ge-\tfrac12\log n-\tfrac1n$.

**(L)** $Q_S=\min_\theta\{\|\mathsf y-X_S\theta\|^2+\theta^\top(G_S+I)\theta/n\}$ (the normal equation is
$H_S\theta=nz_S$, and the minimum is $\mathsf y^\top\mathsf y-nz_S^\top H_S^{-1}z_S$). Taking $\theta$ = the least-squares
coefficient gives $\mathrm{rss}_S\le Q_S\le\mathrm{rss}_S+\{\|P_S\mathsf y\|^2+\|\hat\theta_S\|^2\}/n\le\mathrm{rss}_S+1+1/\lambda_{\min}(G_S)$,
where $\mathrm{rss}_S$ is the residual sum of squares of $\mathsf y$ on $X_S$ and $\|P_S\mathsf y\|^2\le n-1$. Write
$\mathrm{RSS}_S=s_y^2\,\mathrm{rss}_S$ for the raw scale, $M$ for the projection off the span of $\{\mathbf 1,w\}$, and
$$\Delta_j:=\mathrm{RSS}_{S_0}-\mathrm{RSS}_{S_j}=\frac{(x_j^\top Mu)^2}{x_j^\top Mx_j},\qquad \mathrm{RSS}_{S_0}=\|Mu\|^2$$
(raw columns; $My=Mu$; the quotient is read as zero when $Mx_j=0$, since the added column then leaves the fitted space unchanged). On the event $\Lambda_j:=\{\lambda_{\min}(G_{S_j})\ge1\}$ (and $\lambda_{\min}(G_{S_0})=n-1\ge1$),
$$\frac{Q_{S_0}-Q_{S_j}}{2b_0+Q_{S_j}}\ \ge\ \frac{\mathrm{rss}_{S_0}-\mathrm{rss}_{S_j}-2}{2b_0+\mathrm{rss}_{S_0}+2}
=\frac{\Delta_j-2s_y^2}{\|Mu\|^2+(2+2b_0)s_y^2}=:x_j^{\flat} ,$$
using $Q_{S_j}\le Q_{S_0}$ (a larger model has a smaller minimum) in the denominator. For $0<\eta<1$,
$\log(1+x)\ge(1-\eta/2)\min\{x,\eta\}$ for $x\ge0$, and $\nu\ge n/2$. So, on $\Lambda_j\cap\{x^\flat_j\ge0\}$,
$$(L)\ \ge\ (1-\tfrac\eta2)\min\Big\{\tfrac n2\,x_j^\flat,\ \tfrac{n\eta}2\Big\}.$$
The inverse-gamma constants enter only through $2b_0s_y^2$ in the denominator of $x^\flat_j$.

## 4. Probability part

Let $\mathcal G=\sigma(B,w,e)$; then $u$, $y$, $s_y$, $M$ are $\mathcal G$-measurable and, given $\mathcal G$, the vectors
$z_j=(z_{ij})_{i\le n}$, $j\le p-1$, are i.i.d. $N_n(0,I)$. Limits are as $n\to\infty$; recall $\log p\sim A\log n$.

(F1) $\|u\|^2/n\to v$ (law of large numbers), and $0\le\|u\|^2-\|Mu\|^2=\|(I-M)u\|^2$ with
$E\{\|(I-M)u\|^2\mid B,w\}=\operatorname{tr}\{(I-M)\operatorname{diag}(\sigma_i^2)\}\le2$ ($\sigma_i^2\in\{1,\delta^2\}$, rank
$\le2$). So $\|Mu\|^2/n\to v$ in probability. Also $s_y^2\to b^2+v$ in probability.

(F2) *Null scores.* $x_j^\top Mu=q^{-1/2}z_j^\top a$ with $a:=\operatorname{diag}(B)Mu$, which is $\mathcal G$-measurable. So, given
$\mathcal G$, the scores $x_j^\top Mu$, $j\le p-1$, are i.i.d. $N(0,\tau^2)$, $\tau^2=\|a\|^2/q$. And
$\|\operatorname{diag}(B)u\|^2=\sum_iB_ie_i^2$, so $\|\operatorname{diag}(B)u\|^2/n\to q$, while
$\big|\|a\|-\|\operatorname{diag}(B)u\|\big|\le\|(I-M)u\|=O_P(1)$. Hence $\tau^2/n\to1$ in probability: the null scores see only the
"on" rows, where the noise variance is 1, not the pooled variance $v$.

(F3) *Maximum.* For i.i.d. standard normal $g_1,\dots,g_m$ and $t_m^2:=2\log m-2\log\log m$ ($m\ge3$):
$P(\max_j|g_j|\le t_m)\le\exp\{-2m\bar\Phi(t_m)\}$ and, by $\bar\Phi(t)\ge\phi(t)/(2t)$ for $t\ge1$,
$2m\bar\Phi(t_m)\ge\log m/\{\sqrt{2\pi}\,t_m\}\ge\sqrt{\log m}/(2\sqrt\pi)\to\infty$. With $m=p-1$ and $j^*$ a maximiser of
$(x_j^\top Mu)^2$: $(x_{j^*}^\top Mu)^2\ge\tau^2\{2\log(p-1)-2\log\log(p-1)\}$ with probability tending to one.

(F4) *Norms, uniformly in $j$.* $x_j^\top Mx_j\le\|x_j\|^2=q^{-1}\sum_iB_iz_{ij}^2$, which given $B$ is $q^{-1}\chi^2_{N_1}$. By the
$\chi^2$ tail bound $P(\chi^2_d\ge d+2\sqrt{dt}+2t)\le e^{-t}$ at $t=2\log p$ and a union bound,
$\max_j\|x_j\|^2\le q^{-1}\{N_1+2\sqrt{2N_1\log p}+4\log p\}$ with probability $\ge1-1/p$; and $N_1/n\to q$. So
$\max_j\|x_j\|^2\le n\{1+o_P(1)\}$.

(F5) *Eigenvalue event.* $\lambda_{\min}(G_{S_j})=(n-1)(1-|\hat r_j|)$, $\hat r_j$ the sample correlation of $w$ and $x_j$. Given
$(B,w)$, $w_c^\top x_j=q^{-1/2}(\operatorname{diag}(B)w_c)^\top z_j$ is centred normal with variance at most $\|w_c\|^2/q$, and
$\|x_{j,c}\|^2=\|x_j\|^2-n\bar x_j^2$ with $\|x_j\|^2\ge q^{-1}\{N_1-2\sqrt{2N_1\log p}\}$ and $n\bar x_j^2\le4N_1\log p/(nq)$,
each for all $j$ with probability $\ge1-2/p$ (normal and $\chi^2$ tails at $t=2\log p$). Hence
$\max_j|\hat r_j|=O_P(\sqrt{\log p/n})$, and $P(\bigcap_j\Lambda_j)\to1$.

*Assembly.* By (F2)–(F4), with probability tending to one,
$$\Delta_{j^*}\ \ge\ \frac{\tau^2\{2\log(p-1)-2\log\log(p-1)\}}{n\{1+o_P(1)\}}=\{2-o_P(1)\}\log p-2\{1+o_P(1)\}\log\log p .$$
By (F1), $\tfrac n2x^\flat_{j^*}=\{\Delta_{j^*}-O_P(1)\}/\{2v+o_P(1)\}\ge\{\varrho-o_P(1)\}\log p-O_P(1)$, which is positive with
probability tending to one and of order $\log p$, far below $n\eta/2$. With §3, for every fixed $\eta\in(0,1)$, with probability tending to
one,
$$\log\frac{\pi(S_{j^*})}{\pi(S_0)}\ \ge\ \Big\{(1-\tfrac\eta2)\varrho-1-o_P(1)\Big\}\log p-\tfrac12\log n-O_P(1)
=\Big\{A\big[(1-\tfrac\eta2)\varrho-1\big]-\tfrac12-o_P(1)\Big\}\log n-O_P(1).$$
If $A(\varrho-1)>\tfrac12$, choose $\eta$ so small that $A[(1-\eta/2)\varrho-1]>\tfrac12$. Then the right side tends to
$+\infty$ in probability, and since $\pi(S_0)\le\pi(S_0)/\pi(S_{j^*})$,
$$\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\ \le\ \exp\Big\{-\log\frac{\pi(S_{j^*})}{\pi(S_0)}\Big\}\ \longrightarrow\ 0\quad\text{in probability.}\qquad\blacksquare$$
(Keeping the second-order term of (F3), the lower bound is
$\{A(\varrho-1)-\tfrac12\}\log n-\varrho\log\log p-O_P(1)$ up to the $o_P(1)\log n$ term.)

**Why a fixed number of candidates is safe.** If $p$ is fixed, $\max_j\Delta_j=O_P(1)$ and the Occam cost
$\tfrac12\log n$ wins; this is consistent with Thm M, which needs no such condition.

**What the check does not show.** Nothing about the density part (i) of Cor M1; nothing about sharpness of the
threshold; nothing about non-normal residuals that are independent of the candidates.

## 5. Numerical sanity check (not part of the proof)

Script `gc_sim.py` (this folder; `python3 gc_sim.py A reps n1 n2 …`, seed fixed): exact coded odds of every $\{w,j\}$ against $\{w\}$, $A=1$,
$q=\tfrac14$, $\delta=\tfrac12$, $b=1$ ($\varrho=16/7$, $A(\varrho-1)-\tfrac12=0.786$). "max" = $\max_{1\le j\le p-1}\log\{\pi(S_j)/\pi(S_0)\}$;
"sum" = $\log\sum_j\pi(S_j)/\pi(S_0)$; the last column is the mean over replications of the resulting upper bound
$1/(1+\sum_j\pi(S_j)/\pi(S_0))$ on $\Pi(S_0\mid D_n)$.

| $A$ | $n$ | $p$ | reps | max: mean (min) | sum: mean (min) | bound on $\Pi(S_0\mid D_n)$, mean | $\{A(\varrho-1)-\tfrac12\}\log n$ |
|---|---|---|---|---|---|---|---|
| 1 | 500 | 500 | 20 | 3.07 | 3.59 | 0.106 | 4.88 |
| 1 | 2 000 | 2 000 | 20 | 4.31 | 4.68 | 0.043 | 5.97 |
| 1 | 8 000 | 8 000 | 20 | 4.49 | 4.87 | 0.026 | 7.06 |
| 1 | 32 000 | 32 000 | 10 | 7.12 (3.27) | 7.43 (3.98) | 0.0032 | 8.15 |
| 1 | 128 000 | 128 000 | 4 | 5.77 (4.00) | 6.08 (4.54) | 0.0038 | 9.24 |
| 0.3 | 2 000 | 9 | 20 | −2.20 (−4.57) | −1.55 (−3.29) | 0.762 | −0.87 |
| 0.3 | 8 000 | 14 | 20 | −2.36 (−5.85) | −1.59 (−3.87) | 0.754 | −1.03 |
| 0.3 | 32 000 | 22 | 20 | −2.62 (−5.14) | −2.03 (−3.86) | 0.827 | −1.19 |

Reading. At $A=1$ the odds of the best one-null addition against the truth are above 1 in every replication from $n=32\,000$ on (minimum
log odds 3.27), and the bound on $\Pi(S_0\mid D_n)$ falls from 0.11 to below 0.004. The growth is slow and noisy, as
the formula of §6 says: the centring is $\tfrac{11}{14}\log n-\tfrac\varrho2\log\log(p-1)$, and the fluctuation
$\tfrac\varrho2G_m$ has standard deviation about 2.9 per replication (the limit law of $G_m$ is of Gumbel type with scale
2). So the row with 4 replications ($n=128\,000$) is not significantly below the row with 10; the table shows the
direction, not a rate. At $A=0.3<\tfrac7{18}$ (outside the lock, which has $A\ge1$; run only as a contrast) the best
single addition loses, and its log odds drift down. The simulation is a sanity check only; the verdict rests on §§2–4
and on the independent derivation.

## 6. Reconciliation with the independent cross-check

`COUNTEREXAMPLE_CHECK_ASTRA.md` was written by the Astra adviser without access to this file. Its verdict is also
**TRUE**. The two derivations differ in method and agree in every conclusion.

| Point | This note | Astra | Reconciled |
|---|---|---|---|
| Population facts ($S_0^{\mathcal C}=\{w\}$, $\sigma^2_{\mathcal C}=v$, A3–A5, A7′, A10 hold; A9′ fails) | §2 | "Population calculation" | same; Astra adds $L=q^{-1/2}=2$, $c_\psi=\varphi=1$, new A6 with $\bar\kappa=b^2/v$, and $\E u^4>3v^2$ (the residual is not normal) |
| Law of the null scores | (F2): given $(B,w,u)$, normal with variance $\tau^2$, $\tau^2/n\to1$ | $h_j^\top r=\sqrt T\,Z_j$, $T=n+O(H)$ | same; the "on" rows carry noise variance 1, the pooled variance is $v<1$ |
| Exact odds | §3, lower bound with a free $\eta$ | simultaneous two-sided estimate: $\log$ odds $=-\log m-\tfrac12\log n+\tfrac\varrho2Z_j^2+o(1)$, uniformly in $j$ | Astra's is sharper; mine is a consequence |
| Maximum | (F3): $\max_jg_j^2\ge2\log m-2\log\log m$ w.p.$\to1$ | limit law: $\max_jZ_j^2=2\log m-\log\log m+G_m$ | Astra's is sharper: the second-order term is $-\tfrac\varrho2\log\log(p-1)$, not my cruder $-\varrho\log\log p$ |
| Threshold | $A(\varrho-1)>\tfrac12$ sufficient; critical $A=\tfrac7{18}$; at $A=1$ coefficient $\tfrac{11}{14}$ | same | same |
| Mode of convergence | in probability | in probability; in the strict case also almost surely under any coupling over $n$ (Borel–Cantelli; the failure probabilities are summable) | adopt Astra's addition |
| Equality $A(\varrho-1)=\tfrac12$ | nothing claimed | the best one-addition odds tend to 0 in probability (the $-\tfrac\varrho2\log\log$ term); this does **not** settle the full posterior | adopt; outside the lock anyway ($A\ge1>\tfrac7{18}$) |
| Role of $p$ | $p=\lfloor n^A\rfloor$ | the threshold uses the actual $\log(p-1)$; a bound $p\le n^A$ alone does not give failure | adopt: the claim needs $p$ of exact order $n^A$ |

**Best form of the result (both checks).** With $m=p-1$ and $p=\lfloor n^A\rfloor$,
$$\max_j\log\frac{\Pi(S_0\cup\{j\}\mid D_n)}{\Pi(S_0\mid D_n)}=(\varrho-1)\log m-\tfrac12\log n-\tfrac\varrho2\log\log m+\tfrac\varrho2G_m+o_P(1),$$
where $G_m$ converges in law. If $A(\varrho-1)>\tfrac12$ this tends to $+\infty$ and $\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\to0$.

No disagreement remains. Neither check claims a converse: below or at the threshold the best single addition loses,
which does not prove that the posterior recovers $S_0^{\mathcal C}$.
