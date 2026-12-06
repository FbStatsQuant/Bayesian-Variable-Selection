# B1 · Corollary 2 without Gaussian residuals

**Prover A | Phase 1, round 1 | Provisional statement and proof sketch**

The candidate posterior uses the sample means and cross-products of the candidates and response. Its sampling guarantees therefore transfer if events that are rare for those statistics under a Gaussian reference are also rare under the actual law. Only the reference experiment has Gaussian residuals. Ordinary one-sided contiguity gives the selection rate and density contraction in probability. A quantitative comparison at polynomial probabilities also gives the two polynomial bounds in the original density statement. Section 4 gives primitive distributional conditions for both versions, including a fixed nonlinear, heteroskedastic candidate problem with arbitrarily many candidates. Section 5 shows why conditional sub-Gaussianity with an unrestricted scale factor would be false as a general replacement.

## 1. What A9′ buys in the existing proof

Line references use the brief's baseline 794f13a1. Below, M, D and S denote the respective PROOF.md files under Theory_work/Dept/wave2. X and DIST12 denote Theory_work/Wave3/W3-DIST/lemmas/X.md and DIST12.md. P1 and T03R denote Theory_work/Wave3/W3-T03ACC/sources/P1/PROOF_v3.tex and W1-T03R/PROOF.md under the same sources directory.

| Property | Use in the existing chain | What an extension needs |
|---|---|---|
| Independence from the **whole candidate vector** | M §8.1, lines 380–395, identifies candidate A1 and the true joint law. DIST12 lines 51–55 condition on the raw design to invoke the fixed-design density bound. S Step 2, lines 117–131, and Step 3, lines 138–145, use independence to integrate the fixed-design selection bound. See also shared/L-RAND.md lines 36–55, 77–83. | A valid sampling-law bound on the statistics used by the random-design posterior. Independence of design and noise is one way to obtain it under the reference. The actual law need only satisfy the comparison below. |
| Linear conditional mean | The equality to the conditional mean is explicit in M lines 400–408 for inheritance of A6. The decomposition into linear signal plus a centered Gaussian contrast conditional on design is used in P1 lines 240–245, X lines 83–96 and S Step 2. In particular the linear cross terms have centered normal tails. | The target exists by the population **linear** normal equations. Inheritance of A6 from a full model follows by minimization over nested linear spaces and orthogonality. The theorem below permits a nonlinear conditional mean. |
| Homoskedasticity | The common conditional scale yields covariance $\sigma^2 I_{n-1}$ after centering in P1 lines 240–245. It gives the same scale for total energy, all projection gains and the Gaussian density used for dimension control. M does not do a separate unequal-variance calculation. | The working target uses the *average* squared projection error. An extension needs control of spurious fit relative to that scale, including across many candidates. A bounded conditional variance ratio of unspecified size alone fails (§5). |
| Exact laws and tails of linear and quadratic forms | X lines 83–96 use a two-sided bound for total energy, a union bound for projected noise energies and a linear-form tail for signal cross terms. DIST12 lines 39–48 also need the **sample mean** of residuals for the plug-in intercept. Selection uses exact rank-$j$ chi-square increments in T03R lines 139, 153, 174–185 and P1 lines 393–413. For small overfits the boundary moment $E[e^{V/2}1_{\{V\le t\}}]=(t/2)^{j/2}/\Gamma(1+j/2)$ for $V\sim\chi_j^2$ controls a weighted sum, P1 lines 139–150, 435–459. Density uses an **untruncated fractional** moment, X lines 100–122, 130–136, and the Gaussian quadratic integral in W3-DIST/work/C_size/V.md lines 93–102. | Tail control at large deviations and control of weighted exponential gains are distinct requirements of the old argument. An ordinary quadratic-form inequality with a free multiplicative constant gives no boundary-moment identity. The comparison transfers the final bad data events without asserting either identity under the actual law. No exact $F$ distribution, Student pivot or independence of an $F$-ratio numerator and denominator is invoked in this chain. |
| Gaussian truth density in the marginal-likelihood normalization | For fixed data-free $b_-$, P1 lines 313–322 give $E_G[m^c_{b_-}(S)/f_G]=1$ for each model. T03R lines 89–96 and X lines 138–146 use it to control sizes above the logarithmic window. The denominator is compared at $b_+$ to the same density. D lines 106–112 explain that X proves the needed size result internally. | A substitute for the large-model step is essential even when sparse-score concentration is known. A Gaussian working likelihood under a non-Gaussian law does not supply this normalization with the Gaussian target in the denominator. Here the size guarantee is inherited at the level of the completed experiment. |
| Nonconstant response, working posterior, distance | D lines 233–256 and S lines 121–125 use nondegenerate Gaussian contrasts to assign zero probability to a constant response. M lines 88–111 and shared/L-SCORE.md give deterministic scores and posterior conditionals. The Gaussian/Gamma tails of **posterior draws** in X lines 163–168 come from the working model. The Gaussian affinity in shared/L-HELL.md lines 37–60 compares working laws with a common design marginal. | Transfer the same failure convention, including any constant response. Conjugacy, affine rescaling, posterior-draw tails and the formula for the distance still apply data set by data set. No concentration of posterior draws under an assumed true conditional law is needed. |

M §8.2, lines 414–425, simply invokes D and S once A9′ supplies A1. M §§2–7 concern fixed dimension and do not make those Gaussian sampling arguments (M lines 64–68). The manuscript appendix tables in Docs/Writing/manuscript/sections/appendices.tex lines 189–242 and appendices_or.tex lines 223–317 give constants and status records. The operative probabilistic steps above are in the proof sources.

## 2. Assumptions and target

Write $x=x_{\mathcal C}$, $p=|\mathcal C|$, and $P_n$ for the actual law of the $n$ candidate observations. All fixed bounds below are independent of $n$.

**CHANGES L-09, population part.** Select $\mathcal C_n$ before observing the data. Within each row of the triangular array the pairs are i.i.d., $Ey^2+E\|x\|^2<\infty$, and $\Sigma=\operatorname{Var}(x)$ is nonsingular. Define
$$
 \beta=\Sigma^{-1}\operatorname{Cov}(x,y),\quad
 \alpha=Ey-(Ex)^\top\beta,\quad
 u=y-\alpha-x^\top\beta,\quad \sigma^2=Eu^2>0,\quad T=\operatorname{supp}\beta .
$$
Thus $Eu=0,\ E[(x-Ex)u]=0$. The fitted target is $f_0(dx,dy)=P_x(dx)\phi(y;\alpha+x^\top\beta,\sigma^2)\,dy$. Uniqueness follows by minimizing expected squared error at fixed variance and then optimizing the variance in the expected Gaussian log score. This definition includes discrete true responses and does not require finite relative entropy.

**Uses L-03, L-04, L-05, L-06 and L-10 for the candidates.** For fixed $A\ge1$, $2\le p\le n^A$, $|T|\le s$ for a fixed $s=s_{\mathcal C}$, and $\operatorname{Var}(x^\top\beta)\le\bar\kappa\sigma^2$. With $\zeta_j=(x_j-Ex_j)/\operatorname{sd}(x_j)$, each fixed $c>0$ has an onset $n_c$ after which, on every nonempty set $J$ of size at most $c\log n$,
$$
 E e^{t w^\top\zeta}\le e^{L^2t^2\operatorname{Var}(w^\top\zeta)/2}\quad (t\in\mathbb R,\ \operatorname{supp}w\subseteq J),\qquad
 n\lambda_{\min}\{\operatorname{Corr}(x_J)\}\ge c_\psi>0 .
$$
The variance of every candidate is positive. L-10 supplies the reference theorem's L-02. Selection additionally uses candidate L-07 as stated in §3.

**CHANGES L-09, distributional part.** Construct $G_n$ by keeping the actual $P_x,\alpha,\beta,\sigma$, drawing i.i.d. $x_i\sim P_x$ and independently generating $y_i^G=\alpha+x_i^\top\beta+\sigma g_i$, $g_i\sim N(0,1)$ i.i.d. For either experiment form the raw empirical moment matrix
$$
 H_n=n^{-1}[{\bf1},X,y]^\top[{\bf1},X,y].
$$
Denote the two laws of this matrix by $P_n^H,G_n^H$. These are sampling laws for ordinary first and second moments. The definition involves no posterior, model weights, Bayes factors, support recovery event or Hellinger distance.

- **(C), qualitative.** $P_n^H$ is contiguous with respect to $G_n^H$, in this direction: for every sequence of measurable sets $B_n$, $G_n^H(B_n)\to0$ implies $P_n^H(B_n)\to0$.
- **(R), only for polynomial sampling-error bounds in (i).** There is a fixed $0<\eta\le1$ such that for each fixed $b>0$, eventually
  $$
    \sup_{B:\ G_n^H(B)\le n^{-b}} P_n^H(B)\ \le n^{-\eta b}.
  $$
  The onset may depend on $b$ and the law sequence. A single inequality $P_n^H(B)\le C G_n^H(B)^\gamma+e^{-c n}$ for fixed positive constants implies both clauses, with any $0<\eta<\min(\gamma,1)$. No exact finite-sample absolute continuity is required by either clause.

(C) is the weakest condition transferring *every* vanishing-probability event of the empirical moments. (R) asks for a comparison only at the polynomial scales appearing in D. Neither is claimed necessary for this particular posterior. Comparing the full i.i.d. samples would usually be much stronger: a fixed change in residual shape can be consistently detected from their empirical distribution. Section 4 proves the comparison for fixed, separated data laws. For use with a concrete data-generating family one can assume its primitive conditions there directly.

## 3. Proposed Corollary 2 and proof sketch

Use the method's exact candidate posterior with $g=n$, truncated beta-binomial $(1,p_{\rm ret})$ prior, $K=\min(p_{\rm ret},\lfloor n/2\rfloor)$, and coded $a_0=b_0=0.01$. A posterior draw gives $f(dx,dy)=P_x(dx)\phi(y;\bar y+(x-\bar x)^\top b,v)\,dy$. Write $d_H^2=1-\int\sqrt{df\,df_0}$, $r_n=\sqrt{\log n/n}$, and $D_n=\{(x_i,y_i):i\le n\}$. Count data sets with fewer than two retained columns or a constant response as failures.

**(i) Fitted density.** Under the population and candidate assumptions of §2 and (C), there are fixed $M_0,c_D>0$ such that, for each fixed $M\ge M_0$,
$$
 P_n\left\{\Pi\bigl(d_H(f,f_0)>\sqrt M\,r_n\mid D_n\bigr)>n^{-c_D M}\right\}\longrightarrow0 .
$$
With (R) the original polynomial form holds, for all sufficiently large $n$:
$$
 P_n\left\{\Pi\bigl(d_H(f,f_0)>\sqrt M\,r_n\mid D_n\bigr)>n^{-c_H M}\right\}
 \le n^{-c_H M},\qquad c_H=\eta c_D .
$$
In fact (R) alone suffices for this second display. Empty $T$ is allowed. $M_0,c_D$ may be those of the reference D, depending on $s,A,L,c_\psi,\bar\kappa$.

**(ii) Selection.** Assume the population and candidate conditions of §2 and (C), $1\le t_0=|T|\le s$, and L-07(a): for every $J\subseteq\mathcal C\setminus T$ with $|J|\le\lceil(2A+1)t_0\rceil+1$, $\lambda_{\min}\{\operatorname{Corr}(x_{T\cup J})\}\ge\varphi^2$ for fixed $0<\varphi\le1$. For each fixed $C_\beta>C_{\rm sel}(s,A)$, set
$$
 J_n=\{j\in T:\ \varphi|\beta_j|\operatorname{sd}(x_j)/\sigma
           \ge C_\beta\sqrt{\log(p\sqrt n)/n}\}.
$$
Here $C_{\rm sel}=4\sqrt{\max_{1\le k\le s}\max\{4C_*(k,A),32[k(A+1)+2]\}}$, where $j(k)=\lceil(2A+1)k\rceil+1$ and $C_*(k,A)=2k+3[Aj(k)+k+\log(j(k)+1)+1]$, as in the locked Gaussian reference.

- **(a)** $1-\Pi(S\supseteq J_n\mid D_n)=O_{P_n}(r_n)$. Consequently $\max_{j\in J_n}(1-\mathrm{PIP}_j)=O_{P_n}(r_n)$, vacuously if $J_n$ is empty. The other projected effects may be arbitrarily small.
- **(b)** If L-07(b) holds with this $C_\beta$, i.e. $J_n=T$ eventually, then $1-\Pi(T\mid D_n)=O_{P_n}(r_n)$. On the proof domain, $\max_j|\mathrm{PIP}_j-1_{\{j\in T\}}|\le1-\Pi(T\mid D_n)$, and $P_n(\mathrm{HPM}=\mathrm{MPM}=T)\to1$. HPM is a posterior maximizer and MPM retains candidates with inclusion probability greater than $1/2$.

**Proof sketch.** The population conditions give a well-defined target and a reference Gaussian candidate experiment satisfying A1. Sparsity and dimension supply A2–A3 there. L-04–L-06 supply its sparse design, eigenvalue bound and signal energy; candidate L-07(a) supplies identifiability in (ii)(a), and L-07(b) makes the strong set equal the whole target in (ii)(b). Apply the input conclusions of D and S to $G_n$. Both experiments have exactly the same $P_x$, projected effects, $f_0$, strong set and priors.

Every data event in these conclusions is measurable in $H_n$. Its first row contains the means. Centering and diagonal rescaling its other entries give $G_S=X_{S,\rm std}^\top X_{S,\rm std}$, the response scale, and the design-response cross-products for each subset. These determine the retained set, scores, full Gaussian and inverse-gamma posterior conditionals, and plug-in intercept (M lines 88–111, 54–58). Thus the posterior integral against the fixed population $P_x$ defining the distance is a measurable function of the same matrix. Include exceptional samples by a common loss convention; a large loss at a constant response is itself measurable in $H_n$.

For (i) use D at the radius displayed. The Gaussian bad event has probability at most $n^{-c_D M}$. Apply (C), or apply (R) at $b=c_DM$ and enlarge the posterior-mass cutoff to $n^{-\eta c_D M}$. For (ii), divide each reference loss by $r_n$. Tightness transfers by (C): for every deterministic $K_n\to\infty$ its upper-tail probability at $K_n$ tends to zero under $G_n$, hence under $P_n$. This is equivalent to tightness under $P_n$. The deterministic PIP inequalities and the implication $\Pi(T)>1/2\Rightarrow\mathrm{HPM}=\mathrm{MPM}=T$ complete the proof. The thresholds retain the reference $n_c$ and, for (ii)(b), $n_\beta$; the comparison can add a sequence-specific onset. (C) alone supplies no uniform finite-sample onset or expectation rate.

The recovered $T=S_0^{\mathcal C}$ is the support of the best linear predictor under squared error. Its coefficients may reflect omitted-variable association or cancel a full-model effect. With a nonlinear conditional mean, a variable can have zero projected slope and still predict the response nonlinearly. The fitted density converges to the Gaussian maximizing expected log score; recovery of the actual conditional law or coverage of uncertainty intervals is a different assertion.

## 4. Primitive sufficient conditions and examples

The following calculations establish non-Gaussian cases for the actual, untempered posterior. They also give ways to check the abstract condition without enumerating models. The examples may have $p=\lfloor n^A\rfloor$ and are subject to the candidate design and signal hypotheses in the part being used.

**A fixed number of covariates may enter the residual nonlinearly.** Let $W$ consist of a fixed number of bounded covariates, with $E[ww^\top]$ positive definite for $w=(1,W^\top)^\top$. Given the $n$ rows of $W$, write the candidate matrix as
$$
 X=H_W B_n+Z L_n,\qquad H_W=[{\bf1},W],
$$
where $Z$ has independent standard Gaussian entries, independent of $(W,u)$, and $B_n,L_n$ are deterministic matrices of compatible dimensions. This includes columns equal to $W$, bounded non-Gaussian covariates, correlated columns and mixtures of the bounded covariates with arbitrarily many innovations. Only the example uses this representation. For independent rows suppose
$$
 U_i=u_i/\sigma=V_i+a e_i,\qquad E U_i^2=1,\quad E[w_i U_i]=0 ,
$$
where $a>0$ is fixed, $e_i$ are independent standard normals independent of $(W,V,Z)$, and $V_i$ are uniformly bounded and can depend on $W_i$. Then (C) and (R) hold. The residual can have different means, variances and shapes given the candidates. Uniform boundedness of $W,V$ and a common positive eigenvalue floor for the fixed-dimensional $W$ moment matrix suffice for the stated constants in an array.

Here is the calculation. It also specifies exactly what must be established for a different law in this example.

1. Given $W$, choose a measurable orthonormal basis $O$ for $\operatorname{col}(H_W)$, write $r=\operatorname{rank}H_W$, $d=n-r$, and form
   $$
     t=O^\top U,\qquad v=(\|(I-OO^\top)U\|^2-d)/\sqrt{2d}.
   $$
   Conditional on $W,t,v$, the kernel generating the law of $H_n$ is common to both experiments. Two residual vectors with these coordinates differ by a row rotation fixing $\operatorname{col}(H_W)$ pointwise. This rotation preserves ${\bf1}$, $H_WB_n$, the joint Gram matrix, and the conditional law of $Z$. The identity $y=\alpha{\bf1}+X\beta+\sigma U$ then reconstructs all response entries of the Gram matrix. No assumption on $p/n$ is used.
2. Given $W,V$, the density of $t$ is bounded by $(2\pi a^2)^{-r/2}$; its Gaussian component is independent of the perpendicular component. The squared perpendicular length divided by $a^2$ is noncentral chi-square with $d$ degrees of freedom. Its density is a Poisson mixture of central chi-square densities with degrees $d+2k$ (expand its moment generating function). Their maxima are bounded by $C/\sqrt d$ for $d\ge4$, by the Gamma density and Stirling's bounds. The Jacobian $\sqrt{2d}/a^2$ for $v$ cancels this factor. The joint density of $t,v$ given $W$ is thus bounded by a constant, uniformly in $n,W$, also after mixing over $V$.
3. Under the reference, conditional on $W$, $t\sim N_r(0,I)$ and $\sqrt{2d}v+d\sim\chi^2_d$ independently. Their joint density is at least $c\exp(-C R^2)$ on $\|t\|\vee |v|\le R$, $1\le R\le c_0\sqrt n$ with $c_0$ small. This follows from the Gamma density at $d+\sqrt{2d}v$, Stirling, and $\log(1+x)-x\ge-Cx^2$ for $|x|\le1/2$. The rank is bounded by a fixed constant.
4. Under the actual law, the probability outside that region is at most $C\exp(-cR^2)+C\exp(-cn)$, after adjusting constants. Indeed $H_W^\top H_W/n$ has a fixed positive floor except with probability $Ce^{-cn}$ by fixed-dimensional bounded-entry concentration. There $\|t\|\le C\|H_W^\top U/\sqrt n\|$; the latter vector has centered sub-Gaussian coordinates by boundedness of $W,V$ and the independent Gaussian component. Also $U_i^2-1$ are independent centered sub-exponentials, so Bernstein bounds $|\sum(U_i^2-1)|/\sqrt n$ at $R$ with failure $Ce^{-cR^2}$ in this range. Use $\sqrt{2d}v=\sum(U_i^2-1)-\|t\|^2+r$; on $\|t\|\le c'R$ the quadratic correction divided by $\sqrt n$ is at most a constant times $R$.
5. For any event $B$ of $H_n$, integrate the common conditional kernel, whose values lie in $[0,1]$. The same $W$-law and the density bounds on the region give
   $$
    P_n^H(B)\le C e^{C R^2}G_n^H(B)+C e^{-cR^2}+C e^{-cn}.
   $$
   First fixing $R$, then sending it to infinity proves (C). At $G_n^H(B)\le n^{-b}$ take $R^2=\delta b\log n$ with fixed $C\delta<1/2$. Each term is then at most a fixed multiple of $n^{-b\min(1/2,c\delta)}$ for sufficiently large $n$; reduce the exponent to absorb the constants. This proves (R) with one $\eta>0$ for all fixed $b$.

For example, take $W$ uniform on $\{-1,0,1\}$, $X_1=W$ and the other columns independent standard normals. Use $V$ proportional to $W^2-2/3+(1+W/4)\xi$, with $\xi$ an independent Rademacher sign, add an independent Gaussian component and normalize the total variance to one. The normal equations hold by symmetry and centering. The conditional mean contains $W^2-2/3$, and the conditional variance depends on $W$. A fixed nonzero coefficient on $X_2$ gives $T=\{2\}$, although $X_1$ enters both conditional moments. The correlation matrix is the identity and every standardized linear combination satisfies L-04 with a fixed constant. Both strength and SNR conditions can hold with a fixed effect. With only $E U^4<\infty$ uniformly in place of bounded $V$, Steps 1–3 still apply and the same two empirical sums are tight by second moments. This proves (C) for, e.g., $V$ an independent Student variable with five degrees of freedom, after rescaling. This last example only claims the qualitative sampling-probability version of (i) and the full selection rate.

**A bounded residual with no Gaussian component.** Take $U$ uniform on $[-\sqrt3,\sqrt3]$, independent of any jointly Gaussian candidate row with nonsingular covariance satisfying the candidate hypotheses. In Step 1 use $H_W={\bf1}$. The common kernel now needs just $T_n=\sum U_i/\sqrt n$ and $V_n=\sum(U_i^2-1)/\sqrt n$, since these give the residual mean and squared norm. The actual joint density of $(T_n,V_n)$ is bounded uniformly for all sufficiently large $n$. To see this, let $\phi$ be the characteristic function of $(U,U^2-1)$. Six uniform samples have joint density bounded by a fixed multiple of that of six independent standard normals, by the one-dimensional density bound on the compact support. The sum of the six pairs under normals has bounded density: condition on the Gaussian sample sum and use the bounded $\chi^2_5$ density for the centered sum of squares. Thus the six-pair density for uniforms belongs to $L^1\cap L^\infty$, and $\int|\phi|^{12}<\infty$ by Plancherel. Its absolute continuity gives $\sup_{\|z\|\ge\delta}|\phi(z)|<1$ for each $\delta>0$ (strict inequality and Riemann–Lebesgue applied to $\phi^6$). The covariance of $(U,U^2-1)$ is positive definite, so $|\phi(z)|\le e^{-c\|z\|^2}$ near zero. Splitting the inversion integral into these two regions gives $\int|\phi(z/\sqrt n)|^n dz=O(1)$. This proves the density bound. The Jacobian converting $(T_n,V_n)$ to Step 1's $(t,v)$ is bounded in both directions. Bounded-sum concentration gives Step 4; Steps 3 and 5 give (C) and (R). The same argument works for other fixed bounded residual densities of mean zero and variance one with nondegenerate covariance of $(U,U^2)$. It places no Gaussian component in the response error.

**Any admissible design.** A9′ is contained exactly ($P_n^H=G_n^H$). For an example on *every* admissible design, take the standardized residual density given $x$ to be $\phi(z)[1+n^{-1/2}h(x,z)]$, where $|h|\le1/2$ and the Gaussian integrals of $h,zh,(z^2-1)h$ vanish for each $x$. Nonzero bounded choices exist by taking linear combinations of four disjoint interval indicators in the null space of these three constraints, times any bounded function of $x$. The projection and scale are preserved. The full likelihood ratio has reference second moment at most $(1+1/(4n))^n$; Cauchy–Schwarz gives the desired comparison on $H_n$ for any $p$. This particular example is a local departure. The two preceding examples use fixed departures.

## 5. A bounded-error obstruction to a generic tail assumption

Here is a sequence satisfying the old design, signal and sparsity conditions, with linear conditional mean, uniformly bounded residual, and conditional variances bounded above and below, in which an overfit beats the target with probability tending to one. The calculation identifies why controlling a single projection at an unspecified sub-Gaussian scale cannot justify exact selection.

Set $p=n$. Independently across rows let $B\sim\operatorname{Bernoulli}(1/4)$, let $e$ be an independent Rademacher sign, and let $x_1,Z_2,\dots,Z_p$ be independent standard normals independent of $B,e$. Put
$$
 x_j=2B Z_j\quad(j\ge2),\qquad
 u=h(B)e,\quad h(1)=\sqrt3,\quad h(0)=1/\sqrt3,\qquad y=x_1+u .
$$
Then $Eu^2=1$, $E(u\mid x)=0$, $T=\{1\}$, the candidate correlation matrix is the identity, and every design direction has a Gaussian MGF bound with $L=2$ by conditioning on $B$. The SNR is one; the fixed effect satisfies beta-min eventually. Many null columns vary exactly on the rows with larger residual variance.

Let $P_1$ project onto the intercept and raw first column, and $r=(I-P_1)u$. Since $Eu=E(x_1u)=0$ and the score variances are finite, $\|P_1u\|=O_P(1)$. Conditional on $B,u,x_1$, the $r^\top x_j/\sqrt n$ are independent centered normals with common variance $4\sum B_ir_i^2/n\to_P3$. Uniformly over $j\ge2$, $\|(I-P_1)x_j\|^2/n=1+o_P(1)$: conditional on the gates the raw squared norms are $4\chi^2_{\sum B_i}$, and the rank-two removed energies are bounded by $4\chi^2_2$ in stochastic order. A union bound over $p=n$ suffices. The largest one-variable OLS reduction in RSS is consequently $(6+o_P(1))\log n$, whereas $\mathrm{RSS}_{T}/n\to_P1$.

The coded score has the same leading log gain. The standardized design Grams for $\{1,j\}$ have smallest eigenvalue of order $n$ uniformly: conditional on the gates and $x_1$, the centered cross-products with $x_1$ are $O_P(\sqrt{n\log n})$ uniformly, and the column norms concentrate as above. Hence the contrast $Q_S^c$ exceeds intercept-adjusted OLS RSS by at most $O_P(1)$ uniformly for these models and $T$ (P1 spectral bound, or M line 55, with $\|y-\bar y{\bf1}\|^2=O_P(n)$). Adding one such column costs $(1/2)\log n+O_P(1)$ in log determinant penalty. The beta-binomial prior odds $w(2)/w(1)=1/(p-1)$ cost another $\log n+o(1)$. The coded exponent $n/2+0.01$ and scale term $2b_0s_y^2=O_P(1)$ give a best log likelihood gain $(3+o_P(1))\log n$. Thus some posterior odds against $T$ grow as $n^{3/2+o_P(1)}$, and $\Pi(T\mid D_n)\to_P0$. This counterexample concerns dependence through the residual variance; it does not resolve the case of a fixed non-Gaussian residual independent of an arbitrary design.

## 6. Ledger, credibility and open decisions

| Row or input | Disposition and credibility route |
|---|---|
| CHANGES L-09 | Replace the candidate Gaussian sampling law with the population part and the two event comparisons of §2, with (R) used only as specified. Candidate preselection and within-row i.i.d. sampling are inherited fundamental study-design conditions. Finite second moments, nonsingularity and positive residual scale define the unique nondegenerate target, as in the fixed-candidate theorem. One-sided contiguity has an exact literature precedent as an event-transfer assumption; see van der Vaart below. Its applicability to the empirical moment matrix and the polynomial version are substantive, proposed conditions. §4 supplies analytical proofs in named families. No claim of prior ledger acceptance or of a paper using this exact BVS-specific condition. **REVISIT Corollary 2** if the judge adopts the change. |
| Uses L-03–L-06, L-10; uses L-07 only for selection | Retain the locked candidate statements and their original credibility records. L-10 provides the candidate instance of L-02. L-03–L-06 are used through D/S on the reference law; L-07(a) and (b) enter separately in §3. No row text change proposed for these inputs. |
| L-01, L-02, L-08; Theorems 1–3 and Corollary 1 | L-01 applies to the constructed reference and continues to govern the Gaussian data theorems. Update its Corollary 2 **usage annotation** accordingly; its assumption text stays intact. Analogously L-02 is supplied by L-10. L-08 and the fixed-dimension almost-sure Theorem 3 are separate inputs to the ledger, unused for the high-dimensional argument. Theorems 1 and 2 and Corollary 1 supply or retain their existing Gaussian-law conclusions. No change in their statements, no REVISIT from the sole assumption-text change to L-09. No SMC, Theorem 4 or Theorem 5 input. |

**Literature packet for the Sonnet verifier.** No citation is marked verified.

- A. W. van der Vaart (1998), *Asymptotic Statistics*, Cambridge University Press, chapter 6, §6.2, Lemma 6.4 (Le Cam's first lemma, especially the convergence-in-probability characterization), pp. 87–88. The chapter uses contiguity on general statistical experiments. Check the direction with actual law contiguous to reference. The book DOI is [10.1017/CBO9780511802256](https://doi.org/10.1017/CBO9780511802256). The publisher's online extract gives the chapter summary; obtain the full lemma text for the quote/page record if needed.
- R. Vershynin (2018), *High-Dimensional Probability: An Introduction with Applications in Data Science*, first edition, Cambridge University Press, Lemma 2.7.7 and Theorem 2.8.1. The product and scalar Bernstein bounds support the concentration calculation in §4; these results do not establish (C) or (R) for a general design. Book DOI [10.1017/9781108231596](https://doi.org/10.1017/9781108231596). Use the first-edition numbering for the check.
- D. Hsu, S. M. Kakade and T. Zhang (2012), “A tail inequality for quadratic forms of subgaussian random vectors,” *Electronic Communications in Probability* 17, paper 52, pp. 1–6, Theorem 2.1, condition (2.1). Its variance proxy appears in the upper projection tail. It supplies neither the marginal-likelihood normalization nor the sharp truncated exponential moment above. DOI [10.1214/ECP.v17-2079](https://doi.org/10.1214/ECP.v17-2079). No missing external paper is needed to derive the comparison in §4.

**Empirical route, only if HQ authorizes it.** For the fixed bounded and nonlinear examples, an informative diagnostic is the largest normalized increment in RSS from adding a null coordinate and the centered residual energy; for the nonlinear example also record the fixed-dimensional $\|t\|\vee|v|$ from §4. A lean preregistered grid could use $n=128,256,512$, $p=n$, $T=\{2\}$ with coefficient one, each reference distribution simulated independently of its actual counterpart, and 2,000 replicates per cell per law. For each of these prespecified scalar upper-tail events at Gaussian reference exceedance levels $0.10,0.05,0.01$, require the simultaneous one-sided 95% upper confidence bound for the actual probability to be at most $2\sqrt{q_L}$, where $q_L$ is the simultaneous lower bound for the reference probability at the same cutoff. Fix cutoffs on an independent reference calibration sample, then use Bonferroni-adjusted exact binomial bounds on evaluation samples over all cells, diagnostics and levels. This threshold is a diagnostic comparison, not a test of every measurable event or a proof of asymptotic contiguity; a failure would reject that proposed empirical calibration. No experiments were run. The analytic examples have an independent mathematical route. The empirical route supplies no passed ledger test at this stage.

**Open for the phase-1 judge.** Decide whether to print the weakest design-agnostic comparison or to headline the primitive family and give the comparison as its generalization. Outside the proved families, establishing (C)/(R) can be as difficult as analyzing a high-dimensional design. In particular, for lattice-valued residuals the sum or squared norm may distinguish the two moment laws exactly, so this route can exclude distributions for which the posterior itself might still be consistent. Arbitrary fixed independent sub-Gaussian noise with an arbitrary admissible design remains open here. The §5 example rules out an unrestricted conditional sub-Gaussian replacement with heteroskedasticity. The ordinary comparison and its quantitative form should be judged separately. Theorem 3's almost-sure statement, a polynomial rate without (R) or another quantitative input, and a generic expectation rate lie outside these claims.
