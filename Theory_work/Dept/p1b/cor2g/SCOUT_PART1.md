# Corollary 2G, Part I — independent proof scout

The largest local reduction is to take the fractional power **exactly** $1/\varkappa$ in both parts. The truncated Gaussian integral at this power costs the volume of a ball. At the selection level its cost is $(C\log n)^{j/2}$, precisely the logarithm allowed by the printed rate. A second reduction uses the population signal directly and removes the special underfitting event. I estimate **150–200 net TeX lines** for the combined rewrite against the current 811 lines, allowing for overlap and for keeping the estimates used by Part II. This is a source-line estimate, without a typeset or Lean build.

## Logical skeleton of the current proof

1. Standardize the response, use the candidate projection normal equations, and compare capped model mass with $\ell(S)/\ell(S_0)$.
2. On the single window $q=\lfloor(c_w+s)\log n\rfloor$, obtain sparse isometry, a determinant gain per added variable, and bounds on signal energy.
3. At level $t$, intersect design, residual mean and energy, and score events. Their joint failure probability is at most $9e^{-t}$.
4. For $S_J=S_0\cup J$, control the log likelihood gain by a whitened residual score of dimension $j=|J|$ plus a bounded error.
5. Sum fractional moments of the superset odds. Map each other model to $S\cup S_0$, with multiplicity at most $2^{s_0}$.
6. For density, this gives posterior mass $\le e^{-t}$ above $d_t=s_0+\lceil C_jt/\log n\rceil$, except on a further event of probability $e^{-t}$.
7. Below $d_t$, lack of fit $>\Lambda t$ costs at least $3t$ in log likelihood. On the remaining models the conditional Gaussian and inverse-gamma draws give the prediction and scale bounds.
8. Sparse affine isometry and the normal Hellinger inequality give $d_H^2\le C_\star^2t/n$ outside posterior mass $5e^{-t}$. Set $t=M\log n/C_\star^2$.
9. For selection, set $t=\log n$. The small-window floor and an additional score event bound the odds of missing a strong signal when $j\le j_*$.
10. For $j>j_*$, the moment tail absorbs the crude cost of deleting true coordinates. This gives missed-signal mass $O_P(r_{n,\varkappa})$.
11. Under beta-min $J_n=S_0$. Add the proper-superset mass, apply the deterministic PIP inequality, and use the strict posterior majority for HPM and MPM.

## Four compatible reductions

Line references below are to the current Part I TeX. All probability bounds use the joint i.i.d. row law. Symbols $C,D$ in the proposals are fixed positive bounds, and can increase between displays. Uniform vanishing errors below have deterministic envelopes for $p\le n^A,\ |T|\le q,\ 1\le t\le\log^2 n$. Keep $C_j,C_N,C_\star,M_{0\star},c_H,M_0$ of §2.1 and $j_*,C_*,c_0^\varkappa,C_{\rm sel}$ of §3.1.

### 1. A scalar net for the event and a ball integral for the critical moment

Keep SC(a), the row-product cumulant bound. For $d=|T|$ let $x_d=d\log(5p)+d+t$. For a unit vector $a$ apply SC(a) at $\sqrt{2x_d/\varkappa}\,a$. The log-mgf remainder is $O(x_d^{3/2}/\sqrt n)=o(1)$, uniformly because $q=O(\log n)$. Chernoff at threshold $\sqrt{2\varkappa x_d}$, a half-net of $5^d$ unit vectors, and at most $p^d$ sets give, simultaneously,
$$
 \|W_T\|^2\le 8\varkappa x_d,\qquad
 P(\text{failure})\le e^{o(1)-t}\sum_{d\ge1}e^{-d}\le e^{-t}.
$$
Take the empty block's score to be zero. Use this one family of **full** blocks with E3 and (N1′). The event $H_t$ costs at most $6e^{-t}$. If $S_0\cup J$ is expressed in a population-orthonormal basis whose first block spans $S_0$, the residual score $W_J$ is a component of its full score. Hence $\|W_J\|^2\le R^2=C_s(j\log n+t)$ on $H_t$ for $j\ge1$, where $C_s$ depends only on $s,A,\varkappa$. Enlarge it so $R^2\ge4j$. This does not count residual blocks a second time.

Put $\alpha=1/\varkappa$, including $\alpha=1$ when $\varkappa=1$. For a fixed residual block, $G\sim N(0,I_j)$, and $\|w\|\le R$, completing the square gives
$$
 \int_{\|g\|\le2R} e^{\sqrt\alpha\,g^\top w}\,d\gamma_j(g)
 = e^{\alpha\|w\|^2/2}P(\|G+\sqrt\alpha w\|\le2R)
 \ge \tfrac12 e^{\alpha\|w\|^2/2}.
$$
Indeed $P(\|G\|>R)\le j/R^2$. Integrate in $W_J$, drop the score indicator inside the Gaussian integral, and apply SC(a) inside the ball. Its quadratic term cancels the Gaussian density and its cubic term is $O(R^3/\sqrt n)=o(1)$. Thus
$$
 E[e^{\alpha\|W_J\|^2/2};\,\|W_J\|\le R]
 \le 2e^{o(1)}(2\pi)^{-j/2}\operatorname{vol} B_j(2R)
 \le 2e^{o(1)}(4eR^2/j)^{j/2}.
$$
The last inequality is exactly the truncated chi-square integral in shared `A2:chisq`(b). If removing SC(b), keep the Gamma tail used at lines 479–483. A short independent proof uses $-\log(1-u)-u\le u^2/[2(1-u)]$, $u=\sqrt{2t/\nu}/(1+\sqrt{2t/\nu})$, for the upper tail, and the existing lower-tail line.

**Estimate and risk.** 25–40 lines across 208–264 and 348–371. The remaining separate selection event disappears under reduction 4. Moderate implementation risk in the shifted-Gaussian identity. A lower-risk Lean path uses existing `lemSC_trunc_mgf` at $a=(1-j/R^2)/\varkappa(R)$. On the ball, $(\alpha-a)R^2\le j+O(R^3/\sqrt n)$, so multiplication by $e^{(\alpha-a)R^2/2}$ gives the same bound up to a constant to the power $j$. This path adds a scalar comparison and reuses the existing half-net. No shared lemma needs changing.

### 2. Subtract two projection energies

For any whitened full block on $D$, let $G_D$ be its centered empirical Gram divided by $n$, $m_D$ its sample mean, and $z_D=W_D-\sqrt n\,m_D\bar\varepsilon$. On E3, $\|G_D-I\|\le2\delta,\ \|m_D\|\le\delta$. The OLS identity gives $\|P_De\|^2=z_D^\top G_D^{-1}z_D$. Using $\|G_D^{-1}-I\|\le2\delta/(1-2\delta)$ and expanding the difference of squared norms gives
$$
 \big|\|P_De\|^2-\|W_D\|^2\big|
 \le 10\delta(\|W_D\|+\sqrt n|\bar\varepsilon|)^2
 \le h_n=O((\log n)^3/\sqrt n)=o(1).
$$
The last step uses reduction 1, (N1′), and $\delta=O(\log n/\sqrt n)$. The bound is invariant under orthogonal changes of population whitening basis. For $S_0\subset D=S_0\cup J$ choose the stacked basis of lines 153–156. Subtract the two identities for $D,S_0$. The sample difference is $\|(P_D-P_{S_0})e\|^2$, and the population-score difference is exactly $\|W_J\|^2$. The discrepancy is at most $2h_n$, also for $S_0=\emptyset$. For density, the full-block bound gives $\|P_Te\|^2\le 8\varkappa x_d+h_n\le C_N(d\log n+t)$ for all large $n$, since $\varkappa<1.5$ and $C_N=34+21A$.

**Estimate and risk.** 20–35 lines across 266–290, 399–401, 412–415 and 653–661. This replaces the sample Schur-complement proof and both residual-projection error sequences. Low mathematical risk. Lean needs a two-sided version of the calculation underlying `lemPR_full` and a population orthogonal-invariance identity. It can then bypass the sample block-inverse calculation in `lemPR`. Only superset increments need the difference identity.

### 3. One fractional-moment tail for density and selection

Write $B_J=\ell(S_0\cup J)/\ell(S_0)$ and $V_k=\sum_{j>k}\sum_{|J|=j} B_J$, truncating at $\min(\bar m,p-s_0)$. Work with $\mathbf1_{H_t}V_k$, extended by zero outside $H_t$. On this event $\|y_c\|^2=O(n)$ by (E) and (N1′). For every window model, the shared smoother bound at $g_0$ gives
$$
 0\le Q_D-\mathrm{RSS}_D\le(1+1/g_0)\|y_c\|^2/(n+1)=O(1),
 \qquad \mathrm{RSS}_D=\|(I-P_D)y_c\|^2.
$$
For $D\supseteq S_0$, $\mathrm{RSS}_D=\|e\|^2-\|P_De\|^2$. Uniformly, $2b+Q_D=n+O(\sqrt{nt}+\log^2 n)$, and $s_y^2\ge Q_{S_0}/N\ge1/2$ eventually. The log likelihood gain is at most $\nu(Q_{S_0}-Q_D)/(2b+Q_D)$ by nesting and $\log(1+x)\le x$. The numerator difference is at most $\|W_J\|^2+O(1)$ by reduction 2. The multiplier is $1/2+O(\log n/\sqrt n)$, and $\|W_J\|^2=O(\log^2 n)$. Therefore
$$
 B_J\le C\,\frac{w(s_0+j)}{w(s_0)}[c_D(n+1)]^{-j/2} e^{\|W_J\|^2/2}.
$$
Here $C$ can be bounded using $M_E,g_0$ only, by absorbing the vanishing errors in the onset. The weak floor suffices in both parts.

Subadditivity at $\alpha=1/\varkappa$, reduction 1 and (D3) give
$$
 E[(\mathbf1_{H_t}V_k)^\alpha]
 \le C\sum_{j>k}
 \left[D\,p^{1-\alpha}n^{-\alpha/2}
                 \sqrt{\log n+t/j}\right]^j .
$$
Indeed the counting factor is bounded by $[2(j+1)^{s_0}2^{-j}]^\alpha p^{j(1-\alpha)}$, and $(j+1)^{s_0}\le2^{sj}$. The constants $C,D$ are independent of $c_w$. Empty tails are zero.

- **Density.** The base is at most $D'\log n\,n^{-\vartheta/\varkappa}\le n^{-\vartheta/(2\varkappa)}$ eventually. For $k=\lceil C_jt/\log n\rceil$, the sum is $O(e^{-8t})$ since $C_j=16\varkappa/\vartheta$. Use (D11) and its multiplicity bound $A_n\le2\cdot4^s e^t$ to get $P(H_t,\ A_nV_k>e^{-t})\le O(e^{-6t})\le e^{-t}$. This keeps the old $d_t$, the bounds in §§2.5–2.8, and their $5e^{-t}$ posterior and $10e^{-t}$ data budgets.
- **Selection.** At $t=\log n$ the base is at most $D' r_{n,\varkappa}^{\alpha}$. It tends to zero uniformly since $\vartheta>0$. Geometric summation and Markov give $\mathbf1_{H_t}V_k=O_P(r_{n,\varkappa}^{k+1})$ for $k=0,j_*$, uniformly over the finitely many $s_0$. For $j>j_*$ use the crude deletion cost $L_n=(2p)^{s_0}(n+1)^{s_0/2}$. Then $L_n r_{n,\varkappa}^{j_*}\le C(\log n)^{\varkappa j_*/2}n^{(A+1/2)s_0-\vartheta j_*}=o(1)$ by the printed $+1$ in $j_*$. The large-$j$ contribution is $O_P(r_{n,\varkappa})$.

**Estimate and risk.** 65–90 lines net across 298–346, 418–461, 572–601, 670–718 and 757–786. This goes beyond the variable-power merge considered in Phase 1A. It removes both moving-power arithmetic and the two truncation arguments. Moderate risk in formalization because both proof interfaces change. Less Lean is expected in the `step12`, `step3` and `step5` proofs in `Dist.lean`, `Select.lean` and `Thresholds.lean`. Keep the measurable finite sum with the good-event indicator explicit. The endpoint works even when $p$ stays fixed and when $\varkappa=1$.

### 4. Use population beta-min inside the sparse affine isometry

Suppose $S$ misses $j\in J_n$ and $D=S\cup S_0$ has at most $j_*$ extras. With an intercept freely minimized, the signal residual has the exact variational form
$$
 \Delta_S=\min_{a,b_S}\sum_i(x_i^\top\beta-a-x_{i,S}^\top b_S)^2
 \ge \tfrac n2\min_{b_S}\operatorname{Var}(x^\top\beta-x_S^\top b_S)
 \ge \tfrac n2\varphi^2(b_j^{\mathcal C})^2
 \ge 4c\log n,\qquad c=C_\beta^2/16 .
$$
The first inequality is $\mathcal E_2(q)$ on every affine competitor. The second uses A7′$^{\varkappa}$(a) on $D$, since the $j$th population-standardized coefficient is fixed at $\beta_j\operatorname{sd}(x_j)$. This eliminates the intermediate sample beta-min set and strong sample Gram floor.

At $t=\log n$ the single full-block event of reductions 1–2 gives $N_S=\|(P_D-P_S)e\|^2\le\|P_De\|^2\le[8\varkappa\{A(s_0+j_*)+1\}+o(1)]\log n$, since $s_0+j_*$ is bounded. From the locked definition, $j_*\ge(2A+1)s_0\ge3s_0$, so this coefficient is at most $(32/3)\varkappa(Aj_*+1)+o(1)<4\varkappa C_*<c$. Thus $N_S\le c\log n$ and $V_S\ge(\sqrt{\Delta_S}-\sqrt{N_S})^2\ge c\log n$. The original $C_*$, its printed examples, and $C_{\rm sel}$ all suffice. No extra event or score bound specific to underfitting is needed.

By the RSS comparison in reduction 3, $Q_S-Q_D\ge V_S-O(1)$ and $2b+Q_D\le2n$. For large $n$,
$$
 \nu\log\left(1+\frac{Q_S-Q_D}{2b+Q_D}\right)
 \ge \tfrac n2\log\left(1+\frac{c\log n-O(1)}{2n}\right)
 \ge(c/8)\log n .
$$
The last bound follows from the ratio to $\log n$ tending to $c/4$. The prior and determinant cost is at most $n^{(A+1)s_0}$, while $c>32[(A+1)s_0+2]$, giving $\ell(S)/\ell(D)\le n^{-2}$. For small $j$, summing costs at most $2^{s_0}n^{-2}(1+V_0)$. Add $2^{s_0}L_nV_{j_*}$ for the other underfits and, under full beta-min, $V_0$ for proper supersets. The PIP and model-summary statements follow as in §3.5.

**Estimate and risk.** 50–70 lines across 552–567, 603–668 and 720–755, including the removal of (G4′), (S5), (S6), (3.1), and the $E_n,\rho_n,\iota_n$ bookkeeping where still present after reduction 3. Low mathematical risk. Lean needs a variational identity in population coordinates, with centering absorbed by the intercept. This replaces separate sample-floor, residualized-score, and signal-transfer lemmas in the selection instantiation. It can also be tested independently using the old full-block (S) and the second inequality of PR, with the leading $3\varkappa$ at bounded dimension.

## Current text and hand-off checks

- Line 14 lists A7′ and A7′$^{\varkappa}$ across Part I. The locked statement requires neither for (i), requires the enlarged floor for (ii)(a), and adds beta-min for (ii)(b). Lines 295 and 549 use the right hypotheses. Narrow the opening sentence.
- Lines 43–50 introduce the contrast objects on nonconstant responses, then lines 404–408 and 650–651 use their quadratic forms to prove nonconstancy. The algebra extends directly. Define $y_c,P_S,M_S,Q_S$ on the retained-design event even for constant responses, then introduce posterior odds after $Q_{S_0}>0$. I found no numerical counterexample or rate error in the existing Part I proof.
- The current shared appendix already contains the smoother bounds verbatim in `A2:smoother`(a)–(e) and the scalar mgf in `A2:scalar`(iv). The latter with $\lambda=\tau/(32K^4)$ gives $2e^{-n\tau^2/(64K^4)}$ for $0<\tau\le1$, sufficient for Lemma B(b)'s 640. These are existing citations, with no shared edit. Theorem 1's fixed-design core still takes unit Gaussian noise and cannot be applied conditional on this design.
- Part II line 228 calls Lemma B(b), line 378 calls the **stronger** $5n^{-4c_HM},10n^{-4c_HM}$ bounds, and lines 497–504 call (D1), (D2), (D4), and both sides of (D5). Keep those short consequences and anchors or redirect them explicitly. In particular the uniform $O(1)$ ridge-to-OLS bound proposed for Part I is too coarse for the Part II counterexample's $O_P(1/n)$ comparison.
