# Fixed independence proposals and worst-endpoint terminal repair

**PROVED-SKETCH — Decision.** For independent Gaussian columns, fixed nonempty truth, fixed nonzero effects and noise variance, $p=\lceil n^\alpha\rceil$ with **any fixed $\alpha>1$**, the proposed $d^*_{L_n}$ tends to **one** in data probability. This counterexample uses one fixed point-mass proposal, the actual swaps, and launches of size $O(n/\log n)$, below the cap. It also applies to any subexponential number of rounds. It is a worst-endpoint result. It gives no failure probability for the block proposal and bridge population of a reported fit.

## The assumption and the inheritance implication

**PROVED-SKETCH.** For each fixed data set on the locked proof domain, use off-diagonal independence transition
$$
 I_q(x,y)=\min\{q(y),\,q(x)\pi(y)/\pi(x)\},\qquad y\ne x,
$$
and put the unused probability on the diagonal. This works on the closed simplex, including zeros. Draw a fresh proposal from the **same** $q$ at every independence label, independently of state, order and past. Write $\tau_z$ for the first elementary-time visit to $z=S_0$, counting the initial state. Define $d^*_L=\sup_q\max_x\Pr_x^{(q)}(\tau_z>\text{end of round }L)$. For a purely posterior-based statement also maximize over undirected neighbour graphs with the shipped corrected swap rule and fixed $B$; alternatively transport a specified graph under the permutation of columns. The first version handles index-dependent graph tie-breaking. Relabelling conjugates all kernels and permutes the simplex. The finite-horizon maximum is attained by continuity; positive full-support proposals give the same supremum by approximation. No history-dependent choice of $q$ enters.

Every actual path's miss probability is bounded by $d^*_L$. D2, D3 and H9(i) apply verbatim with $d\le d^*_L$, since each fixed-$q$ elementary kernel preserves $\pi$. Locked Thm S(b) supplies $\pi(z)\to1$ in probability (`Theory_work/Dept/wave2/S/PROOF.md`, Step 4(b), lines 167–178). Thus R* is sufficient for all budgets, including one particle, if independently justified.

## A barrier in the iid Gaussian experiment

**PROVED-SKETCH — Geometry needed.** Work in noise units $\sigma_*=1$ with raw independent standard Gaussian columns, response $Y=X_z\beta+w$, and independent standard Gaussian $w$ under the data law $P_0$ (an intercept is removed by centering). There are constants $c,\delta,\xi>0$ such that with $P_0$-probability tending to one there exists a set $C$ of $k=\lfloor cn/\log n\rfloor$ nulls with the following property. Set $h=\lfloor(1-\delta)k\rfloor$ and
$$
 \mathcal B=\{T: |T\cap C|>h,\ |T|\le 2k\}.
$$
The ratio of the posterior mass of its outer one-move boundary to $\pi(z\cup C)$ is at most $e^{-\xi n}$. For large $n$, $2k+1<K$. Neither $z$ nor any small model belongs to $\mathcal B$.

Here are the steps establishing the barrier for the **coded** score. The hidden set $C$ below is only a device for finding a rare fit in ordinary Gaussian noise. It is not part of the method or the null data law.

**1. An auxiliary distribution and transfer back to the data law (PROVED-SKETCH).** Fix $0<D<1$, $d=\log(1/D)$, $a=\sqrt{1-D}$ and take $c=2d/(\alpha-1)$. Under $P_1$ choose $C$ uniformly among $k$ nulls, keep the design law, and set $w=aXv_C+\sqrt D\,e$, $v_C=1_C/\sqrt k$, $e\sim N(0,I_n)$ independently. In this paragraph $X$ is raw. For the *data marginal* the likelihood ratio under $P_0$ is
$$
 \Lambda=D^{-n/2}e^{\|w\|^2/2}Z,\qquad
 Z=E_C e^{-\|w-aXv_C\|^2/(2D)}
$$
where $E_C$ in $Z$ averages uniformly before seeing data. For two independent choices with overlap $J$, integrating the Gaussian likelihoods gives $E_0\Lambda^2=E(1-a^2J/k)^{-n}$. Indeed the two artificial residuals have standard-normal marginals and correlation $a^2J/k$ in each row; integrating their joint density on the diagonal divided by the standard-normal density gives $(1-a^2J/k)^{-1}$ per row. Convexity bounds $-\log(1-a^2J/k)\le dJ/k$. With $P=p-|z|$, expanding the hypergeometric factorial moments gives
$$
 E_0\Lambda^2\le[1+(k/P)(e^{nd/k}-1)]^k
 \le \exp\{n^{\,2-\alpha+d/c+o(1)}\}=\exp(o(n)).
$$

The subexponential second moment **alone** does not transfer high probability. Put $F=\sqrt{-2D\log Z}$. This is $\sqrt{1+a^2}$-Lipschitz in the joint Euclidean Gaussian input $(X,w)$ under $P_0$: with Gibbs weights proportional to the summands in $Z$, the weighted mean squared residual is at most $F^2$ by the nonnegativity of relative entropy. Differentiating $F$ and applying Cauchy–Schwarz gives the stated constant (or regularize the square root at zero). Jensen gives $E_0 F^2\le n(1+a^2)$. Both $F$ and $\|w\|$ therefore deviate from their respective means by $\epsilon\sqrt n$ with probability at most $4e^{-b_\epsilon n}$. Hence $n^{-1}\log\Lambda$ concentrates exponentially within each fixed tolerance of a deterministic centre, using its expression as the difference of their squares divided by $n$. Cauchy–Schwarz gives $P_0(\Lambda\ge1/2)\ge1/(4E_0\Lambda^2)=e^{-o(n)}$ as a lower bound. The centres must have nonnegative limit inferior. For any data event $E$ with $P_1(E^c)\le e^{-\kappa n}$ it follows that
$$
 P_0(E^c)\le P_0(\Lambda<e^{-\kappa n/2})+e^{\kappa n/2}P_1(E^c)\longrightarrow0 .
$$
The concentration input is Boucheron, Lugosi and Massart (2013), Theorem 5.6, for a Euclidean Lipschitz function of finitely many independent standard normals, applied to both signs. [Theorem 5.6, p. 123](https://www.hse.ru/data/2016/11/24/1113029206/Concentration%20inequalities.pdf#page=132)

**2. Uniform score comparison only up to size $2k+1$ (PROVED-SKETCH).** Condition on the planted index set, and henceforth work on the $N=n-1$ dimensional centered response space. Denote by $m_{g,T}$ the proper centered Gaussian–inverse-gamma marginal density with covariance at variance $v$ equal to $vV_{g,T}$,
$$
 V_{g,T}=I+g X_T(G_T+I)^{-1}X_T^\top ,
$$
using the engine's standardized retained columns, $G_T=X_T^\top X_T$. Take inverse-gamma shape $a_0+1/2$ and fixed rate 1. Then its integrated exponent is the shipped $\nu=n/2+a_0$. On the event below, ratios of the engine's unnormalized scores are ratios of $\varpi(T)m_{n,T}$ up to $e^{O(1)}$: the original-scale rate $b_0s_Y^2$ is bounded and replacing it by 1 changes the log residual factor by $O(1)$ uniformly. See `Theory_work/Dept/wave2/shared/L-SCORE.md`, (1)(a), (2)(a,c), lines 13–21, 29–35. The auxiliary densities leave the numerator, denominator and prior of the shipped target intact in the comparison.

For $|T|\le2k+1$, except on an event of probability $e^{-b n}$, all nonempty standardized Grams have minimum eigenvalue at least $b_1 n$, all least-squares residual energies exceed $b_2 n$, and the centered response energy is bounded by $b_3 n$, for positive fixed constants. There are $\exp(O(n))$ sets. For a fixed raw centered Gaussian submatrix, use upper and lower Gaussian norm tails on sphere nets, choosing the upper norm constant sufficiently large and the lower constant sufficiently small; the net cost for fixed constants is $\exp(O(k))$. Column scales are bounded above and away from zero with exponentially high probability. For residuals, project outside $T\cup z$: conditional on its columns the residual is centered Gaussian on the complementary space, with variance at least $D$ from the independent noise. Small-ball chi-square exponents can be made larger than the support-count exponent by reducing $b_2$. These arguments hold under $P_1$ for each planted index set, uniformly.

For any chosen $\eta>0$, take a sufficiently large **constant** $g_0$. Uniformly on that event,
$$
 m_{n,T}\le e^{\eta n}n^{-|T|/2}m_{g_0,T}.
$$
Indeed the log determinant ratio of $V_{n,T}$ to $V_{g_0,T}$ is $|T|\log n-O(|T|\log(1+g_0))$. On the span of $X_T$, the quadratic-form difference between their inverses is bounded in absolute value by $O(1/g_0)$ in operator norm. The common complementary quadratic form is at least $b_2n$. Thus the log integrated-likelihood cost is $O(n/g_0)$, and $k\log(1+g_0)=o(n)$. Retaining the Occam factor for the **common** planted predictors in the boundary and launch is important for $\alpha$ near one.

Write $f_C$ for the centered Gaussian density at the planted mean with variance $D$. For $T_0=z\cup C$,
$$
 m_{n,T_0}\ge e^{-o(n)}n^{-|T_0|/2} f_C
$$
on a further exponentially likely event. Integrate $v$ over $[D,D+1/n]$, where the proper prior density is bounded below by a fixed positive constant. The determinant is at most $(1+n)^{|T_0|}$. The ridge variational formula evaluated at the planted coefficient vector $\theta$ in standardized units bounds the quadratic form by the realized noise norm squared plus $(\|X_{T_0}\theta\|^2+\|\theta\|^2)/n=O(1)$. The coefficient norm, sample column scales and signal/noise energies satisfy these bounds with exponentially high probability.

**3. Boundary mass under planting (PROVED-SKETCH).** For $U=T\cap C$ put $\tau_U^2=D+a^2(1-|U|/k)$. Conditional on $X_T,X_z$ (raw columns) and the planted index set, the centered response has Gaussian density $f_U$ at the mean formed from $z$ and $U$, with variance $\tau_U^2$. Thus $E_1[m_{g_0,T}/f_U\mid X_T,X_z,C]=1$. Simultaneously for all $2^k=e^{o(n)}$ subsets $U\subset C$, chi-square tails for their standardized residual norms give, except with exponentially small probability,
$$
 f_U/f_C\le \exp\{\eta n-(N/2)\log(\tau_U^2/D)\}.
$$
Summing the density identity with the deterministic model prior and using Markov costs another $e^{\eta n}$ with failure probability $e^{-\eta n}$ in each boundary class.

The prior mass of supports containing at least $h$ members of $C$ is at most $2\binom kh/\binom{p+h}{h}$, by the Beta$(1,p)$ inclusion mixture and cap normalizer at least $1/2$. Thus its log ratio to the **single-model** prior on $T_0$ is at most $[\delta c(\alpha-1)+o(1)]n$, from the coded prior and Stirling's formula. Every outer boundary state lies in one of two classes. The following are upper bounds on $n^{-1}\log[\pi(\mathrm{class})/\pi(T_0)]$, up to $O(\eta)+o(1)$:

| Class | Bound |
|---|---|
| $|T\cap C|=h,\ |T|\le2k+1$ | $\delta c(\alpha-1/2)-\tfrac12\log(1+a^2\delta/D)$ |
| $|T|=2k+1,\ |T\cap C|\ge h$ | $\delta c(\alpha-1)-c/2$ |

In the first row $|T|\ge h$, so the denominator's uncancelled log determinant cost is at most $(\delta k+O(1))\log n/2$. In the second it is a gain of $(k-O(1))\log n/2$. Fix $\delta>0$ small enough that $\delta(\alpha-1)<1/4$ and $2\delta(\alpha-1/2)/(\alpha-1)<1/4$. Then choose $d$ large, $D=e^{-d}$, $c=2d/(\alpha-1)$. The first bound is negative since its cost is below $d/4$ and its gain is $d/2+O_\delta(1)$. The second is also strictly negative. Choose $\eta$ last, inside both margins. The data event **there exists such a $C$** has exponentially small failure under $P_1$, so Step 1 proves it holds with high probability under $P_0$. Constants need not be practical at the reported $n$.

**4. From the barrier to R* (PROVED-SKETCH).** Take $q$ to be a point mass. Then $I_q$ is the identity everywhere, including away from the point. Start from the stationary law conditioned on $\mathcal B$. For any fixed sequence of label orders the unconditional stationary path has distribution $\pi$ at every prefix. A first exit must enter the boundary above, since each local move changes size and overlap by at most one. The union bound for a visit to that boundary, divided by $\pi(\mathcal B)\ge\pi(T_0)$, gives exit probability at most $L(p+B+2)e^{-\xi n}$ under the conditioned launch. Hence there exists an endpoint in $\mathcal B$ with at least this same lower bound $1-L(p+B+2)e^{-\xi n}$ on missing $z$. This uses a bound at every elementary step and works for any fixed symmetric neighbour graph. It concerns visits; scoring an alternative or LS0 finding $z$ is a different event.

## Where the heuristic survives

**PROVED-SKETCH — Local and proposal-specific statements.** The dense-launch calculation samples a typical null conditional on a fixed base. The maximum in R* permits data-selected joint fits such as $\mathcal B$. Near $z$, on iid polylogarithmic overfitted supports the Gaussian one-column calculation in HIGHDIM §2 gives favourable null deletions and a small aggregate chance of fresh null additions. A swap can hand the last extra null to a label already spent, so these estimates alone do not give one-round hit probability tending to one. From $z$ plus at most $r$ extra nulls, for fixed $r$, there is a simpler per-round lower bound: the $r$ relevant Gibbs labels all precede the $B+2$ special labels with probability $1/\binom{r+B+2}{r}$. With probability $1-o(1)$ the ordinary Gibbs labels before that time make no incorrect update, uniformly on this fixed-size neighbourhood (the null sum is $n^{-1/2+o_P(1)}$ and true-deletion odds are exponentially small). The next paragraph supplies the return bound for these launches. The MH inequality $I_q(x,A)\le q(x)\pi(A)/\pi(x)$ is correct for $x\notin A$; converting it to a bound on realized changes requires the actual distribution of $x$. In particular, thinning a fixed $r$-element launch initially ranges over at most $2^r$ subsets. The counterexample already uses an independence move that never reinserts anything.

**PROVED-SKETCH — Uniform fixed-$q$ repair from bounded supersets.** For each fixed $r$, iid Gaussian data as above, the supremum miss probability over $q$ and starting states $z\cup V$ with $|V|\le r$ tends to zero at the shipped $L$. Indeed each such start has mass at least $\pi(z)[2p\sqrt{n+1}]^{-r}$. For each prescribed constant $J$, choose a fixed $m>2J$ so that the posterior mass outside $G_m=\{z\cup V:|V|\le m\}$ is at most $n^{-J}$ with high probability. The locked good-event size bound used in HIGHDIM §2 makes the tail above $(\log n)^2$ smaller than any fixed inverse power. Within that cutoff, adding a missing fixed truth improves the score by order $n$ uniformly, and there are only $\exp(O((\log n)^3))$ models. For supersets, multiply the one-null odds in HIGHDIM §2 along an insertion order. The summed mass ratio at $l$ extras is at most $\binom{s_0+l}{s_0}[n^{-1/2+o_P(1)}]^l$. Here summing distinct products costs at most $(\sum_j e^{Z_j^2/2})^l/l!$, and $p^{-1}\sum_j e^{Z_j^2/2}=n^{o_P(1)}$ by a spherical tail cutoff at $\sqrt{(2+o(1))\log p}$ and a truncated first moment. All one-edge errors are uniform on the cutoff. At every round start, invariance bounds the probability of being outside $G_m$ by $\pi(G_m^c)/\pi(z\cup V)$. Take $J>r(\alpha+1/2)+2$ and sum over $L$ round starts. Inside $G_m$ the preceding one-round hit bound with $m$ in place of $r$ is bounded below by a fixed constant. Thus geometric survival plus the vanishing round-start exception controls all $q$. This local result requires no assumption on reinsertion.

A concrete stronger proposal hypothesis is $q(y)\ge\epsilon_n\pi(y)$ for all $y$. Each independence label then hits $z$ from a nontruth state with probability at least $\epsilon_n\pi(z)$, so the miss bound is $(1-\epsilon_n\pi(z))^L$. Growth of $L\epsilon_n$ would suffice under S(b). This restriction is not supported by the recorded tiny start-law probabilities at truth. An alternative is a bridge-occupancy assumption with a local terminal bound, as in D11. A modest increase to $L$ cannot fix the unrestricted supremum: the barrier excludes even $L=e^{o(n)}$.

**PROVED-SKETCH — Locked scope.** Independent Gaussian predictors and fixed standardized nonzero effects already satisfy A1–A7′ of Thm S(b). Hence the locked class cannot imply R*. For a different design-only sufficient condition one must at least exclude small-boundary basins of the kind above for local moves (the point-mass $q$ is allowed). Excluding those basins alone supplies no quantitative worst-start entrance rate. None of this determines whether the shipped block proposal escapes them, or whether its actual bridge ever places significant mass there.
