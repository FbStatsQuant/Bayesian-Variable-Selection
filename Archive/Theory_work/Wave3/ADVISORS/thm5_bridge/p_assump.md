**A1 (Gaussian linear model).** The pairs $(x_i,y_i)$ are i.i.d. copies of $(x,y)$, and
$y=\alpha^*+x^\top\beta^*+\varepsilon$ with $\varepsilon\sim N(0,\sigma_*^2)$ independent of $x$ and $\sigma_*^2>0$. The
quantities $\alpha^*,\beta^*,\sigma_*$ and $P_x$ may depend on $n$.
*Plain English:* the response is a linear function of the predictors plus independent normal noise; the design is
random.
*Change:* none.

**A2 (Sparsity).** $s_0\le s$ for a fixed integer $s\ge0$.
*Plain English:* only a few predictors matter, however many there are.
$s_0$ may vary with $n$ inside $\{0,\dots,s\}$; constants are maxima over this range.
*Change:* that sentence added. (The selection results add $s_0\ge1$ in their own statements.)

**A3 (Dimension).** $2\le p\le n^A$ for a fixed $A\ge1$.
*Plain English:* the number of predictors may grow like any fixed power of $n$ (the high-dimensional regime, by
deliberate choice).
*Change:* none (owner ruling, draft l.63â€“72).

**A4 (Sub-Gaussian predictors).** Every predictor has positive finite variance. There is a fixed $L\ge1$ such that,
for every fixed $c>0$, there is $n_c$ with
$E\exp(t\,w^\top\zeta)\le\exp\{L^2t^2\operatorname{Var}(w^\top\zeta)/2\}$ for all $n\ge n_c$, every $t\in\mathbb R$ and every
$w\in\mathbb R^p$ supported on a set of at most $c\log n$ predictors.
*Plain English:* every combination of a few standardised predictors has tails no heavier than a Gaussian with the same
variance, up to the factor $L$.
*Change:* none.

**A5 (No near-exact collinearity).** There is a fixed $c_\psi>0$ such that, for every fixed $c>0$, there is $n_c$ with
$n\,\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge c_\psi$ for all $n\ge n_c$ and every nonempty set $T$ of at most $c\log n$
predictors.
*Plain English:* no predictor is an almost exact linear combination of a few others: on every small group, each
predictor keeps a residual variance (given the others) of at least order $1/n$ of its own. Correlations may approach 1,
but no faster than $1-c_\psi/n$.
*Change:* none.

**A6 (Bounded signal-to-noise ratio).** There is a fixed $\bar\kappa>0$ with $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\,\sigma_*^2$.
*Plain English:* the variance of the signal is at most a fixed multiple of the noise variance. Equivalently, the
population $R^2=\operatorname{Var}(x^\top\beta^*)/\operatorname{Var}(y)$ is at most $\bar\kappa/(1+\bar\kappa)<1$. This bounds the signal
**relative** to the noise ($\sigma_*$ itself may tend to 0), and keeps $R^2$ uniformly below one. It places no lower bound
on any effect.
*Relation to bounded effects.* Under A2, the old condition "$b_j\le\bar b$ for every $j$" implies A6 with
$\bar\kappa=s^2\bar b^2$ (with any $\bar\kappa>0$ if $s=0$). Conversely, when $s_0\ge1$ and A7â€²(a) holds, A6 gives $\sum_{j\in S_0}b_j^2\le\bar\kappa/\varphi^2$, hence
$b_j\le\sqrt{\bar\kappa}/\varphi$ for every $j$. Without such a floor A6 bounds no single effect: under A5 two
predictors with correlation $1-c_\psi/n$ and opposite effects may have $b_j^2$ of order $n$
(`Theory_work/Dept/a6_snr/BRIDGE.md` Lemma BS and Â§2.3 (4)).
*Change (v1.1, 2026-12-01; owner decision):* replaces "A6 (Bounded effects): there is a fixed $\bar b>0$ with
$b_j=|\beta^*_j|\operatorname{sd}(x_j)/\sigma_*\le\bar b$ for every $j$" of v1.0â€“v1.0.3, in which the bounded-SNR form was the
variant A6â€², at most a supplement remark (packet Â§1, Â§5). The proofs use A6 only to bound the signal energy
$\|\mu\|^2$ and the coefficient cost $\|\theta^*\|^2$ (`Theory_work/Dept/a6_snr/BRIDGE.md`).

**A7â€² (Identifiability and signal), replaces A7.** Put $j_0:=\lceil(2A+1)s_0\rceil+1$.
- **(a) Small-set floor (anchored at the true model).** $\lambda_{\min}\{\operatorname{Corr}(x_{S_0\cup J})\}\ge\varphi^2$
  for every set $J$ of at most $j_0$ predictors outside $S_0$, for a fixed $\varphi\in(0,1]$ (used with $s_0\ge1$, so
  $S_0\cup J\neq\emptyset$). Sets are subsets of
  $\{1,\dots,p\}$, so their size is automatically at most $\min\{p,s_0+j_0\}$.
- **(b) Beta-min.** $\varphi\,b_{\min}\ge C_\beta\sqrt{\log(p\sqrt n)/n}$ for a fixed constant $C_\beta$. The
  assumption only names $C_\beta$; the quantifier "$C_\beta>C_{\rm sel}(s,A)$" sits in the theorem (Fable memo 1.5). With
  $\varphi$ inside, $C_{\rm sel}$ depends only on $(s,A)$. The condition may hold only from some index on; $n_\beta$ is the
  least integer such that (b) holds at every $n\ge n_\beta$ ($n_\beta=1$ if it holds at every $n$; Â§0, Thm S note 5).

*Plain English:* (a) the true predictors, together with any small group of other predictors (about $(2A+1)$ times the
size of the true model), are not nearly collinear: none of them is strongly explained by the rest. (b) Every true effect exceeds
$\sqrt{\log(p\sqrt n)/n}$ by a large enough fixed factor. This is a **sufficient** threshold for this posterior, not a
limit for all methods. Its $\sqrt{\log p/n}$ part is the order below which no method can recover the support uniformly over
the unknown support locations, when $p$ grows polynomially; the extra $\tfrac12\log n$ inside the root is the price of the unit-information ($g=n$) prior.
(For fixed $p$ other methods can do better; Plan Council R1: SOL-1, OPUS-3.)
*Why (a) is needed, and why A5 alone is not enough (packet Â§1, Astra's example; it goes in the paper).* Take two
predictors with correlation $1-c/n$. They satisfy A5. At the threshold scale, the Kullbackâ€“Leibler divergence over $n$
observations between "the effect is on $x_1$" and "the effect is on $x_2$" is $c\,b_{\min}^2\to0$. So no posterior can
tell the two apart, and a beta-min condition with A5 alone cannot give selection.
*Two floors, on two windows that must not be merged (Fable memo 1.4).* A7â€²(a) is a fixed floor on the **strong window**
$S_0\cup J$, $|J|\le j_0$, used only for the signal bound, the ridge correction and the rank of deletions. A5 (with A4)
gives $\lambda_{\min}(G_T)\ge g_0$ on the **weak window** $S_0\cup J$, $|J|\le m^\sharp_n$, so $|T|\le\min(p,s_0+m^\sharp_n)$.
That gives exact $\chi^2_{|J|}$ laws and the Occam factor for supersets, and absorbs rivals with more than $j_0$ nulls.
