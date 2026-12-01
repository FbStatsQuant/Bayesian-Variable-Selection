# Theorem 5 — statements to prove and formalization dependencies

**PROVED-SKETCH — Scope.** All finite lemmas fix data in the proof domain with $z=S_0$ retained, $|z|\le K$, exact arithmetic and positive posterior mass on each feasible state. A *round* has $p$ distinct coordinate labels, one uniform swap, $B\le16$ neighbour swaps and one independence MH draw, executed in a uniform permutation independent of the start and fresh elementary variates. The shipped settings and source locations are listed in DERIVATION.md. Arbitrary bridge populations are permitted. Gaussian design randomness enters only in H5–H6 and H9. These are mathematical interfaces for a later implementation. No Lean compilation or inventory of installed probability lemmas has been made.

### H1. Stationarity applies at the recording position

**PROVED-SKETCH.** Let $\Omega=\{S\subseteq[p_{\rm ret}]:|S|\le K\}$ and let $F$ induce $\pi>0$. For each coordinate let $G_j$ resample the inclusion bit given all other bits. If the enlarged state is infeasible, it puts all mass on the deletion base. Its mark $o_j(S)$ equals $(G_j1_{\{j\in\cdot\}})(S)$. Assume a symmetric underlying neighbour graph with the shipped reverse-candidate-count correction, symmetric uniform swaps, and an independence proposal $q$ with the valid Hastings ratio. Each kernel preserves $\pi$ by pairwise detailed balance. For each deterministic order and position, a prefix started in $\pi$ has law $\pi$. Therefore the expected pre-draw mark under a stationary round is the posterior PIP, and the expected averaged path mark from $x$ after $L$ burn rounds differs from $\pi_j$ by at most $\|\delta_xP^L-\pi\|_{\rm TV}$. The test function obtained by integrating all measured randomness is in $[0,1]$.

*Dependencies and Lean needs.* Statistical input is unnecessary. Use finite sums for row stochasticity and detailed balance on capped finite sets, insert/erase inverse on feasible pairs, and the probability-of-inclusion representation of the mark. Compose stochastic matrices along a list of labels. Average over uniform permutations only after the deterministic prefix result. Need a bounded-function TV dual inequality with TV normalized as $\tfrac12\sum|\mu-\nu|$. A full-round invariance lemma alone leaves the position of the mark unaccounted for.

### H2. Product law after the bridge and conditional concentration

**PROVED-SKETCH.** Given the endpoints $x_1,\ldots,x_M$ and frozen settings, independent fresh future variates give the product of the $M$ terminal path laws from those endpoints. Cache and ledger updates do not enter acceptance decisions in the exact-score experiment. Shared ancestors, a shared pilot setting and label-major execution preserve this product construction. If $Y_{ij}\in[0,1]$ is particle $i$'s $H$-round mark average, then
$$
 \Pr\!\left(\max_{j\le p}\left|M^{-1}\sum_i(Y_{ij}-EY_{ij})\right|\ge t\right)
 \le 2p\exp(-2Mt^2),\quad t>0 .
$$
For error signed toward a wrong bit use one tail, $p\exp(-2Mt^2)$. The expectations and probabilities here are under the fixed-endpoint product law. Dependence across $j$ and $H$ is unrestricted. For $b,u$ as in D1 this gives its stated radius. If a procedure chooses among final outputs using their marks, a simultaneous bound over candidate outputs is needed. The tagged driver freezes the tier by calibration before final randomness.

*Dependencies and Lean needs.* Build a product of nonidentical finite path laws and integrate the resulting pointwise inequality against the bridge law. This avoids an unnecessary general conditional-probability existence theorem. The only external concentration result used is Hoeffding (1963), **Theorem 2**, inequality (2.6), p. 16 [Lead fix 2026-12-01; was "(2.10)", corrected by the citation check], for independent bounded variables with deterministic ranges $[a_i,b_i]$. Apply with $a_i=0,b_i=1$ to one coordinate of the path averages and to their negatives for the other tail. If a matching library lemma is unavailable, the bounded centered mgf bound and exponential Markov give the same constants. [Original paper, Theorem 2](https://repository.lib.ncsu.edu/bitstreams/d0e6ed15-3e1c-432f-8419-e55ffb6f3171/download)

### H3. Hitting, domination and uniform control without a dimension factor

**PROVED-SKETCH.** For a burn-in hit of $z$ with failure probability bounded by $d_i$ on path $i$, let $\rho=(1-\pi(z))/\pi(z)$, $w=\max_j|\pi_j-1_{j\in z}|$. Conditional on the first-hit prefix and order, the state at the hit is dominated by $\pi/\pi(z)$. Every subsequent prefix preserves that domination. For each coordinate the expected wrong mark is bounded by $\min(1,w/\pi(z))$ conditional on a hit. Both the exact wrong marginal and the pooled expected wrong mark are in $[0,d+(1-d)\min(1,w/\pi(z))]$, so H2 gives this bias radius against exact PIPs as well. For a path-vector bound, in any measured sweep after a hit its starting state is outside $z$ with probability at most $\rho$. Starting from $z$, the sum of first-departure bounds for the Gibbs labels is at most $\rho$ by distinctness of one-bit neighbours. For a reversible MH row $K$, $\sum_{y\ne z}K(z,y)\le\sum_{y\ne z}\pi(y)/\pi(z)=\rho$. Add $B+2$ such bounds. If there is no departure, the maximum wrong mark in the round is at most $\rho$. Consequently the expected sup error of the pooled averages is bounded by
$$
 d+(1-d)\min(1,(B+5)\rho),\qquad d=M^{-1}\sum_i d_i .
$$
The probability all paths miss is at most $\prod_i d_i$. Given unique modal truth and at least one scored truth, the ledger's maximizer is truth. It suffices that a path hits $z$, that a coordinate visit scores $z$ as its alternative, or that the pilot or local search scores it. Merely entering a superset with several extra nulls proves none of these events.

*Dependencies and Lean needs.* Partition finite labelled histories by the first hit position including time zero; condition on past draws, never on future acceptances. Prove that pointwise domination of finite measures survives multiplication by a positive invariant matrix. For each fixed order, sum over first departures while the pre-state is still $z$. Use finite sup-norm convexity and Markov for all $M,H\ge1$. Only the asymptotic application uses locked Thm S(b), see H9. An empirical $L^\infty$ bound cannot be obtained just by exchanging maximum and expectation in the coordinate inequality.

### H4. Posterior-only hitting recursion

**PROVED-SKETCH.** Take an integer $a\ge1$. Index a backward value by current support $x$, remaining label set $J$ in the round and rounds left. Use $1$ upon hitting $z$, $0$ on exhausting the last round without a hit, and reset $J$ between rounds. Otherwise average over $j\in J$ the expected value for $J\setminus\{j\}$. For Gibbs and uniform swap use the exact row. For a neighbour or independence proposal minimize over rows
$$
 r_y\ge0,\quad \sum_y r_y=1,\quad r_y\le \min(1,\pi(y)/\pi(x))\quad(y\ne x).
$$
Restrict a neighbour row to one-swap neighbours and holding. The actual reversible row belongs by detailed balance, even though its probabilities can depend on the graph or start law. By backward induction the value is a lower bound on the true hit probability. The minimum initial value $q_a$ over $\Omega$ is invariant under conjugating all indices. Applying the same bound at deterministic block boundaries gives miss probability at most $(1-q_a)^{\lfloor L/a\rfloor}$; independence of blocks is unnecessary.

*Dependencies and Lean needs.* A row set is a nonempty compact polytope (it contains the holding row). For a finite constructive implementation, bound each off-diagonal destination by the displayed ceiling, give the diagonal capacity one, then fill in order of increasing continuation value until unit mass is exhausted. Exchange of mass from a higher to a lower unsaturated value proves optimality, with equal values interchangeable. Either compactness or the finite greedy construction resolves the minimization. The latter also gives Borel dependence on the scores. The rank recursion on total remaining labels avoids mutual induction over reset states. Finite permutation conjugacy handles equality of values even when an implementation orders ties by index. No posterior limit theorem enters.

### H5. A checkable sufficient design inequality for the signed score condition

**PROVED-SKETCH.** This is a conservative alternative to enumerating all capped subsets in R-mark. Let the standardized retained columns have squared norm $g=n-1$, $G=X^\top X$, $\lambda=1/(n+1)$ and $y=X\theta+e$ in the engine's standardized units (absorb response scaling and centering into $\theta,e$). Define $c=\max_{j\ne k}|G_{jk}|$, $\ell_g=g-(K-1)c$, $E=\|X^\top e\|_\infty$, and
$$
 d_* = g-Kc^2/(\ell_g+\lambda),\quad c_* = c+Kc^2/(\ell_g+\lambda),\quad
 V=s\|\theta\|_\infty c_*+
 \lambda\sqrt K\,c\|\theta\|_2/(\ell_g+\lambda)
 + E[1+Kc/(\ell_g+\lambda)] .
$$
Assume $\ell_g,d_*>0$ and a lower bound $\underline Q\ge0$ for all $Q_S$ (one option is the full-design least-squares residual norm squared). Put $\nu=a_0+n/2$ and
$$
 h_+=\frac n{n+1}\frac{V^2}{d_*+\lambda},\qquad
 h_-=\frac n{n+1}\frac{(d_*\min_{j\in z}|\theta_j|-V)_+^2}{g+\lambda}.
$$
For every feasible null addition its odds are at most $O_+$, and every feasible true addition has odds at least $O_-$, where
$$
 O_+=\frac{K}{2p-K}\sqrt{\frac{\ell_g+1}{(n+1)\ell_g+1}}
       \left(1+\frac{h_+}{2b_0+\underline Q}\right)^\nu,\qquad
 O_-=\frac1{(2p-1)\sqrt{n+1}}
       \left(1+\frac{h_-}{2b_0+\|y\|^2}\right)^\nu .
$$
Here $p=p_{\rm ret}$. Thus $O_-\to\infty$, $O_+\to0$ and $1_{\{K<p\}}pO_+/K\to0$ in data probability suffice for R-mark. This certificate uses signal and noise, so it is available in specified designs or truth-known simulations given those quantities. If $\ell_g\le0$ it is silent. In particular, a pairwise coherence bound over $K$ columns can be far too restrictive at million-column scale.

*Argument to formalize.* For a feasible base $S$, define $A_S=G_S+\lambda I$ and $T_S=I-X_S A_S^{-1}X_S^\top$. The exact reduction in $Q$ on adding $j$ is
$$
 h=\frac n{n+1}\frac{(x_j^\top T_Sy)^2}{\lambda+x_j^\top T_Sx_j}.
$$
The inverse norm of $A_S$ is at most $1/(\ell_g+\lambda)$. The self term $x_j^\top T_Sx_j$ is in $[d_*,g]$ and the distinct residual cross-terms outside $S$ are bounded by $c_*$. Use $T_S X_S=\lambda X_S A_S^{-1}$ for included-signal leakage, and bound $|x_j^\top T_Se|$ by the noise term in $V$. Hence $h\le h_+$ for nulls and $h\ge h_-$ for truths. The prior per-model odds are $(|S|+1)/(2p-1-|S|)$. The determinant ratio has lower bound $((n+1)\ell_g+1)/(\ell_g+1)$ and upper bound $n+1$; for the upper bound use its two Schur complements at ridge parameters $\lambda$ and $1$. The smaller ridge gives the smaller Schur complement. The likelihood factor is $(1+h/(2b_0+Q_{S+j}))^\nu$.

*Dependencies and Lean needs.* Use `Theory_work/Dept/wave2/shared/L-SCORE.md` lines 15–25, Lemma (1)(a,c,d), on standardized data under the prescribed capped BB prior and coded $g=n$ ridge score. These lines give the exact score, nested residual monotonicity and the determinant lower bound. Need a one-column block inverse, a Schur-complement determinant identity, a Gram row-sum eigenvalue bound and finite operator-norm inequalities. H5 is stronger than necessary and does not follow from locked S(b). For the growing independent Gaussian example D9, bound $c,E=O_P(\sqrt{n\log p})$, $\ell_g,d_*=\Theta_P(n)$, $c_*=O_P(\sqrt{n\log p}+p\log p)$ and $\underline Q=\Theta_P(n)$. Then $h_+=O_P(\log p)$ and $h_-=\Omega_P(n)$ under the fixed beta-min. This gives the claimed rates when $p=\lceil4\log_2 n\rceil$. The Gaussian tail and chi-square bounds here can be proved directly from the normal mgf and the chi-square mgf. The example's design is narrower than the locked assumptions.

### H6. Cap blocking under the actual random order

**PROVED-SKETCH.** Under D8's notation, in a measured round from any endpoint and for integer $h\ge0$ with $m=s+B+1+h<K$, the probability of an absent true bit being queried at a full cap is at most
$$
 \min\{1,\ U/(h+1)+2s(m+1)/(K-m+1)\}.
$$
This holds for any state-independent independence proposal, with arbitrary state-dependent acceptance, and for the shipped swaps. Expose the independence candidate and initial state first. Count null Gibbs inclusions $W$, including accepted retentions. For each null there is one opportunity and its conditional inclusion probability is bounded by $e_j$, so $EW\le U$. If $W\le h$, in the segment since the last accepted independence move (or round start) a cap at a true label requires at least $K-m$ nulls in the anchor. Among its $k$ nulls, if $r$ have already had their labels in the segment, at most $k-r+B+1+h$ nulls can remain: an anchor null visited in the segment and currently present must have been included at a null Gibbs decision or inserted at a swap. This bound also charges nulls absent from the anchor. Therefore $r\le m$. For the initial anchor $r$ is a rank in a uniform order on $k+1$ labels. For the candidate anchor sum the probabilities of the directed gaps $0,\ldots,m$ between the independence label and the true label among $k+2$ labels. For gap $r$ the probability is $(k+1-r)/[(k+2)(k+1)]$. Each anchor contributes at most $(m+1)/(k+1)$. Use the unconditional permutation probability, including the event that the independence label precedes the query. Conditioning the rank distribution on MH acceptance would break the argument.

*Dependencies and Lean needs.* Prove the deterministic membership bound by tracking the last write to each bit; at most one incoming bit per swap. The other ingredients are finite permutation restriction and ordered-pair counting, Markov, and the union bound. With active cap $K=\lfloor n/2\rfloor$ and $U=o_P(K)$, take $h$ as in D8 on the high-probability event $m<K$. With inactive cap the exception has probability zero. One round at a time suffices even when previous rounds have arbitrary history. H6 consumes no part of the locked S proof.

### H7. Deterministic mode discovery under signed conditional odds

**PROVED-SKETCH.** If all feasible one-bit conditional probabilities favour their correct bit strictly, every steepest improving feasible flip or swap at a wrong centre reduces Hamming distance to $z$. HPM is uniquely $z$. A steepest-ascent search from $C_0$ that scans all feasible flips and swaps with move allowance at least $|C_0|+s_0$ scores $z$. D8 gives the exchange comparisons for neutral-distance swaps, also at $|C_0|=K$. Ties between maximizing neighbours are harmless since each has smaller distance. A correct move exists by deleting a false bit if the cap blocks an addition. Starting from $z$, no adjacent model is better (a true-to-null swap loses via the common deletion base).

*Dependencies and Lean needs.* Use finite-set common bases of swap candidates, strict inequalities of scores, existence of a maximizer, and induction with the natural-number measure $|S\triangle z|$. From any state a strict path to $z$ proves unique global maximality. Instantiate for the actual default LS0, which emits its centre and has $\ell+|C_0|$ moves. A bounded search with a smaller optional user cap needs its own allowance check. This is independent of H3; it is how D8 can guarantee discovery without a stochastic visit.

### H8. Finite data and the bridge

**PROVED-SKETCH.** For a declared $G$, if fraction $1-b$ of the pooled endpoints lie in $G$ and all $x\in G$ have every expected terminal wrong mark at most $e$, then with $\eta=1/2-b-(1-b)e>0$ the conditional MPM failure probability is at most $p e^{-2M\eta^2}$. An exact finite-data TV version uses $\eta=m-b-(1-b)u$ with the two-sided bound from H2. Neither version requires evidence. For an island resampling with replacement, conditional on pre-resampling states, its occupancy is binomial with probability equal to its normalized empirical weight in $G$. The odds multiplication in D11 follows by splitting the two finite weight sums; zero or full occupancy are handled directly. The post-mutation good count must be measured again. The truth-lattice coupling D10 gives a conservative certificate for hitting from scanned states only.

*Dependencies and Lean needs.* Finite categorical sampling, conditional independent draws, a binomial count and H2. Express $G$ as a set of supports and distinguish a scored alternative from the resulting state. To formalize the E1 test, insert the null labels into the uniform truth/special permutation, couple the ideal and real scans until a null is included, and sum the first-divergence bounds. D10 and H8 are separate implications; a lattice scan or E3 histogram alone does not certify the terminal conditional means on every occupied state. None requires S(b) at finite $n$.

### H9. Assemble the asymptotic claim

**PROVED-SKETCH.** Assume locked Thm S(b): A1–A6, $1\le s_0\le s$, A7′(a) and A7′(b) with the same $C_\beta>C_{\rm sel}$. Work from its $n_\beta$ onward. Two sufficient alternatives are (i) the uniform bound $d=o_P(1)$ from H4 at the actual $L$, or (ii) R-mark of D8 with default LS0. In (i), H3 gives convergence of the sup PIP error in data-and-algorithm probability for arbitrary $M,H\ge1$ and yields HPM discovery via the first particle. In (ii), H6 controls the pre-draw marks using one measured round at a time and H7 gives exact-score discovery. In either case a sup error strictly below $1/2$ gives the truth MPM. No start concentration, evidence consistency, or growth of the particle budget enters. For conventional uncertainty relative to exact PIPs use H2; H3/H6 are the dimension-free alternatives for the all-budget asymptotic statement.

*Locked dependencies and Lean needs.* `Theory_work/Dept/wave2/S/PROOF.md` Step 4(b), lines 167–171, supplies $1-\pi(z)=O_P(\sqrt{\log n/n})$ including the exceptional-domain probability; lines 172–174 give the PIP bound and dropped-column convention; lines 175–178 give exact HPM/MPM via mass above one half. The locked statement and hypotheses are `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` lines 256–272. Use these as interfaces, without extending the A7′ window or importing the Gaussian transfer in Step 3 as a mixing statement. Integrate a bounded conditional risk converging to zero in probability by splitting at a fixed threshold. Union with the domain failure and $z$ infeasibility before removing conditioning. The exact-enumeration branch is immediate on the same event.

**CONJECTURE — Open for the paper.** D8 has a design derivation and a finite E1 falsification test; its global favourable-sign implication fails at 903. H4 remains a sufficient posterior-only test for a different mechanism, with a fixed-round counterexample and a restricted positive example in D6–D7. A broadly defensible proof of H4 at high dimension from the cap-window floor, or a weaker data-supported condition for both reported outputs in shuffled 903, remains open. The next discriminating quantities are accepted bridge-end occupancy across final islands, conditional pre-draw marks on those states and the posterior odds of the downhill exits from $T^*$.
