# Theorem 5 · Prover A · Phase 1, round 1

## Proposed theorem

**When the exact posterior concentrates on a model, the largest error of the primary SMC inclusion probabilities, measured against that model's inclusion indicators, is at most the fraction of particles that missed the model through burn-in, plus a term tending to zero in probability.** A visiting majority with a fixed margin suffices for the reported median and highest-probability models to recover the target. For the highest-probability model alone, scoring the target once suffices.

Let $\pi_n=\Pi(\cdot\mid D_n)$ be the method's exact posterior on its capped space of retained predictors, and let $z_n$ be a target specified by the data-generating problem or the data before final sampling. Write $v_j=\mathbf1\{j\in z_n\}$ and $q_n=\pi_n(z_n)$. Take **$q_n\to1$ in probability** as the statistical input. Assign mass zero to an infeasible target and count exceptional data as failures under the convention of the supplying theorem. Theorem 2(b) supplies this input for the true support, including its high-dimensional setting $p\le n^A$. The exact-support results of Theorem 3 supply it for the support of the population least-squares projection onto the candidates, within their respective domains. The discovery window always refers to the same target as the concentration input.

Use the ideal v3 sampler of Theorem 4. On valid launch $J_n$, run its final islands through completion on their assigned streams, even if the clock would interrupt the actual fit. There are $m=RN$ terminal particles, $N$ per island. Each takes $L$ burn-in and four measured rounds after its last bridge move. A particle **visits** if it actually occupies $z_n$ at the end of that bridge move (round zero), or after any elementary step through the end of burn-in. A rejected offer can score the target. Only occupation counts as a visit. Let $I_i$ indicate a visit and put
$$
 b_n=\frac1m\sum_{i=1}^m(1-I_i),\qquad
 D_n^{\rm pip}=\max_{j\le p_{\rm ret}}|\widehat{\mathrm{PIP}}_j-v_j|.
$$
Here $\widehat{\mathrm{PIP}}_j$ averages the pre-draw Gibbs conditional inclusion probability from each particle in each measured round. The reported median model uses the strict $>1/2$ threshold. The reported highest-probability model maximizes the exact posterior score among all models offered to the best-model record, with the method's tie rule.

1. **Uniform PIP bound.** For each $\epsilon>0$,
   $$
   \Pr\{J_n,\ D_n^{\rm pip}>b_n+\epsilon\}\longrightarrow0.
   $$
   The same statement holds with error measured against the exact PIPs, since $\max_j|\pi_n(j\in S)-v_j|\le1-q_n$.
2. **Median and highest-probability models.** For every fixed $0<\delta<1/2$, the probability of a valid launched run with $b_n\le1/2-\delta$ and either model different from $z_n$ tends to zero. On $\{q_n>1/2\}$ the exact median model and the unique exact mode both equal $z_n$. On that event the reported HPM equals $z_n$ **if and only if** the target was scored anywhere during the fit.
3. **Reported results.** If $C_n$ denotes completion of a valid guarded SMC run, all probability bounds hold jointly with $C_n$. Exact enumeration returns exact PIPs and exact model decisions. A claim of successful delivery on a random attempt also needs delivery probability tending to one. For a conditional error bound among deliveries, divide the joint error bound by the delivery probability.

**Corollary for the actual particle budgets.** For completed SMC model decisions it suffices that $\Pr(C_n,\ b_n>1/2-\delta)\to0$ for some fixed $\delta>0$. For uniform PIP recovery on valid launches it suffices that $\Pr(J_n,\ b_n>\epsilon)\to0$ for every $\epsilon>0$. The latter also gives model recovery on those launches. Both conclusions apply to a pseudo-true target with the corresponding target-specific condition. The PIP bound itself requires neither condition.

## Assumptions and credibility

Use the exact rows in the manager's ledger, seeded from final Theorem 4 at commit `7eda85a2`. The grouped entries below identify their mathematical use. **Eleven existing IDs, two NEW conditional premises for applying the corollary at actual budgets, zero changes.** The concentration input is a conclusion of another theorem under the protocol. It requires no new row for Theorem 5. L-01 through L-10 belong to the supplying statistical results.

| Tag | Content and use | Credibility route |
|---|---|---|
| uses L-11, uses L-19 | Exact arithmetic and ideal randomness. Exact scores order the HPM record and define the Gibbs marks and invariant transitions. | Fundamental, shared ideal experiment. |
| uses L-12 | Fresh iid uniforms within each island give the single-particle terminal law, fresh state-independent round orders and transitions after a first hit. | Fundamental, shared ideal stream. |
| uses L-13 | Exact block sampling supplies the start and the independence proposal used in v3's Hastings step and Theorem 4's evidence identity. | Fundamental, shared sampler definition, with the backward-sampling identity in Theorem 4, Lemma 0. |
| uses L-14, uses L-18 | Freeze calibration and settings before the final streams. This permits conditioning on launch, data and calibration while preserving the final transition law. | Fundamental, shared conditional experiment. |
| uses L-15, uses L-20 | The uninterrupted experiment defines every potential visit and mark. Its coupling to a time-guarded fit gives the joint completion statements. | Fundamental, shared experiment and Theorem 4 §3.8. |
| uses L-16, uses L-21 | Enumerated runs return the exact quantities. $b_n$ is required only on the SMC branch. | Fundamental, algorithm branch definition. |
| uses L-17 | Fix valid data for each conditional calculation, using the retained predictor labels and finite capped model space. Integrate the bounds over the data for the theorem. | Fundamental, shared domain. |
| NEW, visiting majority | $\Pr(C_n,\ b_n>1/2-\delta)\to0$ for some fixed $0<\delta<1/2$. Used only to remove the visiting-majority event from the completed-model conclusion. | Empirical for a shipped-budget application, with the $0.45$ test below. |
| NEW, vanishing missed fraction | For each $\epsilon>0$, $\Pr(J_n,\ b_n>\epsilon)\to0$. Used only to remove $b_n$ from the uniform PIP bound. It implies the preceding premise. | Empirical for a shipped-budget application, with the $0.05$ test below. A separate sufficient budget follows analytically from Theorem 4. |

The number of neighbor-swap labels is $B=\min(\lfloor\sqrt n\rfloor,\lfloor\sqrt{p_{\rm ret}}\rfloor,16)$. The bound $B\le16$, the four measured rounds, the state-independent shuffles and the best-model record are specifications of this algorithm. The transfer uses single-island marginal laws and linearity of expectation. Shared bridge ancestors and dependence between islands are allowed.

## Proof sketch

**Control after a first visit.** Fix valid data, calibration and one particle's own island endpoints. Suppress $n$ and write $\rho=(1-q)/q$ for a feasible target. Each fixed elementary kernel preserves $\pi$ by Theorem 4 §3.1. Condition on that particle's terminal round orders, which are fresh and state-independent. At its first hit of $z$, the path starts afresh from $\delta_z\le\pi/q$. Every remaining fixed product of elementary kernels preserves this domination. Summing the disjoint first-hit sublaws, the law at the start of any measured round carried by visitors is bounded by $h\pi/q$, where $h$ is the probability of visiting under this conditioning. Thus the probability carried by visitors who start that round away from $z$ is at most $h\rho$. This argument includes $L=0$ and intermediate hits lost before a round ends.

From $z$, Gibbs label $j$ has error and probability of changing the bit at most $\pi(z\mathbin{\triangle}\{j\})/q$, with zero for an infeasible neighbor. The neighbors are distinct, so the **sum** over all Gibbs labels is at most $\rho$. For each of the $B+2$ swap or independence labels with invariant kernel $K$, $qK(z,z^c)\le\pi(z^c)$. A first-exit bound over the labels shows that a measured round starting at $z$ leaves with probability at most $(B+3)\rho$. If it stays, every pre-draw mark differs from its target bit by at most $\rho$. These bounds apply to each measured round separately, regardless of burn-in length.

Let $U$ average $I_i\max_j|o_j(X_{i,u,j-})-v_j|$ over the $4m$ particle-rounds, where $X_{i,u,j-}$ is the state just before the Gibbs-$j$ update. Pathwise $D^{\rm pip}\le b+U$. Averaging the preceding bounds over orders, endpoints, rounds and particles gives, conditional on valid data and frozen calibration before the final streams,
$$
 E_0U\le (1-E_0 b)\min\{1,(B+5)\rho\}.
$$
Conditioning here avoids any independence requirement between islands. Markov's inequality and bounded convergence in mean of the capped right-hand factor yield part 1 on $J_n$. Infeasibility has probability at most $\Pr(q_n\le1/2)=o(1)$. With a fixed visiting majority, $U<\delta$ gives $D^{\rm pip}<1/2$. At least one visitor also ensures a scored target. On $q>1/2$ every competitor has strictly smaller score. This proves part 2, including the one-score equivalence. Intersecting with completion and invoking the pathwise coupling proves part 3 and the two union bounds in the corollary.

**Interpretation of discovery.** Conditionally on valid data and calibration, choose one uniformly random final particle. Write $\bar d=E_0b$ and $\bar\mu$ for its end-of-burn law. Its visited sublaw is bounded by $(1-\bar d)\pi/q$ by the first-hit argument. If it is nonzero, its normalized law $Q$ satisfies $qQ\le\pi$ and hence $\|Q-\pi\|_{\rm TV}\le1-q$. The unvisited sublaw has no mass at $z$. Consequently
$$
 \|\bar\mu-\pi\|_{\rm TV}\le\bar d+(1-\bar d)(1-q),
 \qquad \bar d\le1-\bar\mu(z)\le\|\bar\mu-\pi\|_{\rm TV}+1-q .
$$
Under concentration the vanishing missed fraction is equivalent on $J_n$ to convergence in TV of this average conditional law. For the passage from $b$ to $E_0b$, both are bounded, with identical launch-weighted means.

**A sufficient particle budget from Theorem 4.** In island $r$, let $A_r$ be the end-of-burn fraction away from $z$ and $W_r=\widehat Z_r/Z$. Theorem 4 §3.2, equation (3.1), applied to that terminal-path indicator gives $E_0(W_r A_r)=1-q$ because each terminal prefix preserves $\pi$. Hence $E_0 b_r\le E_0 A_r\le 1-q+E_0(1-W_r)^+$. Theorem 4, parts 1–2 and refinement R1, gives
$$
 E_0 b\le \min\!\left\{1,\ 1-q+\tfrac12\sqrt{(M_n-1)[1-(1-1/N)^T]}\right\},
 \qquad M_n=\max_S\pi_n(S)/\pi_{0,n}(S).
$$
Here $T$ counts bridge stages and $\pi_{0,n}$ is the exact block start law. The factor $1/2$ follows from $E_0W_r=1$. Average the island bounds before pooling the evidence. In particular any schedule with $T(M_n-1)/N=o_P(1)$ on valid launches yields the full transfer, without an empirical discovery premise or a $\log p$ penalty. This is a sufficient theoretical budget, with an unknown global maximum $M_n$.

**Finite-data companion.** Fix $\eta\in(0,1/2)$ and predictor $j$. Take the states whose Gibbs mark lies on the target side of $1/2$ by at least $\eta$. Let $\beta_j$ be the fraction of that predictor's pre-draw records outside this set and $\tau_j$ its exact posterior outside mass. The mean mark in the correct-bit direction is at least $(1-\beta_j)(1/2+\eta)$ in the run and $(1-\tau_j)(1/2+\eta)$ in the posterior, because $E_\pi o_j=\pi(j\in S)$. Thus $\beta_j<2\eta/(1+2\eta)$ for every $j$ certifies the reported MPM, and the same bounds on $\tau_j$ also certify the exact MPM. The visit logger supplies neither of these tails. The older preterminal occupancy/concentration proposition belongs in the supplement. The static scan refuted the old common truth-lattice score condition on all 28 archived fits.

## Empirical protocol fixed before collection

The independent sampling unit within a cell is one generated dataset with its assigned sampler seed. Keep all 50 planned attempts in the denominator. Count repeated runs of a seed once. Record the known target, original-to-retained index map, branch, status, $R,N,L$, and one first-hit round per final particle in every island. Round zero means occupancy at the bridge endpoint; rounds $1,\ldots,L$ include each accepted elementary state change. The no-hit sentinel means the entire window was observed. Exclude ancestor visits, offers, and measured-window visits from these counters.

| Arm | Cells, 50 fits each | Interpretation |
|---|---|---|
| S1 AR(1), correlation $0.6$, ten signals, SNR setting 2 | $p=1000,10000$ crossed with $n=200,500,1000$ · 300 fits | Discovery at the experiment's signal strength. |
| S1, SNR setting 1 | $p=1000,10000$ at $n=500$ · 100 fits | Lower-signal control. Report the same metrics and thresholds with no predicted direction imposed. |
| Gaussian equicorrelated predictors, one true variable | $p=n=200,500,1000$ · 150 fits | Positive control with the full locked sufficient signal. |

**Signal check.** For S1's boundary-scaled generator $b_{\min}=2u\sqrt{\log(p)/n}$, so $Q_\beta=\varphi b_{\min}\sqrt{n/\log(p\sqrt n)}<2u$ for $u=1,2$. These cells lie below the locked sufficient constant and serve as weaker-signal experiments. In the positive control let $\rho_X\in(0,1)$ be the fixed design correlation and $\varphi=\sqrt{1-\rho_X}$. At $(s,A)=(1,1)$ the lock gives $j_0=4$, $C_*=2+3(4+1+\log5+1)$ and $C_{\rm sel}=4\sqrt{\max(4C_*,128)}=4\sqrt{128}$. Set the standardized effect **once** at $b_*=(4\sqrt{128}+1)\sqrt{(3/2)\log(200)/200}/\varphi\approx9.22055/\varphi$. Keep it fixed for $n=500,1000$. Record $Q_\beta$ and the specified correlation in each cell. The decreasing threshold ensures $Q_\beta\ge C_{\rm sel}+1$ at all three sizes. This is a check of the signal hypothesis; the exact posterior mass on any one dataset remains unknown.

**Compute the missed fraction per fit, then its tail per cell.** Within each island, divide its count of no-hits by $N$. Average the $R$ island fractions to get $b_{ck}$ for seed $k$ of cell $c$. Also give the fraction first found at each round $0,\ldots,L$, including a separate no-hit fraction, so a target present at initialization is distinguishable from a discovery during burn-in. For partially observed paths, the fraction definitely missed gives a lower bound and one minus the fraction definitely hit gives an upper bound. Record branch and completion separately. In the primary empirical tests conservatively count any failure to deliver a complete valid SMC fit with a complete visit log as an exceedance. This scores delivery and observability as well as discovery and prevents censoring from favoring a cell. Show exact-enumeration or other branch outcomes separately if encountered.

| Property | Per-fit exceedance on a fully logged completed SMC fit | Fixed per-cell pass rule |
|---|---|---|
| Visiting majority, for the two model decisions | $b_{ck}>0.45$ (at least 55% visiting passes). | One-sided exact 95% upper bound on exceedance probability $\le0.10$. |
| Small missed fraction, for PIPs | $b_{ck}>0.05$ (at least 95% visiting passes). | Same upper bound $\le0.10$. |

For $x$ exceedances among 50, set $U_{50}(50)=1$ and otherwise solve $\sum_{j=0}^{x}\binom{50}{j}U^j(1-U)^{50-j}=0.05$. The upper bounds at $x=0,1,2$ are $0.05816,0.09140,0.12061$. Each gate therefore allows **at most one exceedance per cell**. For each threshold $t$, also report the resulting upper bound $t+(1-t)U_{50}(x)$ on the mean missed fraction with missing fits charged one. These are pointwise cell bounds. Apply the two gates separately to each cell; an arm-wide empirical claim requires every cell of that arm to pass the corresponding gate. Control outcomes are reported even if discovery is rare. The fixed $0.05$ screen measures small missed fractions at these settings. A finite grid cannot establish the limit for every $\epsilon>0$. The binomial inversion is the one-sided form of the [Clopper–Pearson construction](https://doi.org/10.1093/biomet/26.4.404).

Alongside each gate report $D^{\rm pip}$ from `pip_primary`, exact agreement of `mpm` and `hpm` with the truth in original labels, and completion counts from `status`. Give separate counts for each model and for joint agreement. Report unobserved outcomes explicitly. These are outcome checks; an HPM match alone conveys no per-particle visit frequency. The theorem uses the primary Rao–Blackwell PIPs. Shortlist probabilities, island agreement and the best-model score cannot substitute for the visit indicator.

## Open points and sources

- Before interpreting any gate, the experiment lead must verify the output-neutral observer. Pass requires identical existing scientific outputs on and off for paired identical inputs and seeds (exclude elapsed times and new log fields), and exact agreement of per-particle hit flags and first rounds with a reference trace, including an intermediate hit, a scored rejected proposal, and an endpoint hit with $L=0$. These are local observer checks, outside the 550-fit comparison.
- The simulations and observer validation have supplied no results to this draft. Complete each applicable empirical test and record its disposition before council review. A failed threshold goes to HQ under the protocol. The grid supports claims about its known true supports. An empirical claim for discovery of a different pseudo-true support needs evidence for that target.
- The main mathematical inputs are available locally: final Theorem 4 (`7eda85a2`, §§1.1–1.6, 2, 3.1–3.2 and 3.8), the locked statistical statements (`Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md`), and the v3 implementation (`cpp/v3_engine.h` for the measurement loop, `v3_run.R` for pooling and reporting, under `Scripts/SMC_BVS/core`). The earlier static-scan record is `origin/dept/theory-thm5:Theory_work/Dept/thm5/REVISION_R4.md`. No external paper is invoked for a sampler assumption. No required source was unreachable.
