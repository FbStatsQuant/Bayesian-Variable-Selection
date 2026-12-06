# Theorem 5 · Prover A · Phase 1 restart, round 1

## Statement

**Once a concentrated posterior's target has been scored, the best scored model and the list reports recover it. For the primary SMC reports, separate bounds use island evidence, particle visits, or observable agreement checks.** Subset closure can certify the best scored model without assuming that an earlier search found the truth. The constant comparison for that certificate is given below.

Let $\Omega=\{S\subseteq[p_{\rm ret}]:|S|\le K\}$, $K=\min(p_{\rm ret},\lfloor n/2\rfloor)$, $\gamma=\varpi m$ the normalized capped size prior times the marginal likelihood, $Z=\sum_\Omega\gamma$, and $\pi=\gamma/Z$. Write $F=\log\gamma$. Fix valid data and a feasible target $z$ known before final sampling. Put $v_j=\mathbf1_{\{j\in z\}}$, $\delta_z=1-\pi(z)$, $\rho_z=\delta_z/\pi(z)$ and $o_0(z)=(1-\pi_0(z))/\pi_0(z)$, where $\pi_0$ is the block start law.

Use Theorem 4's uninterrupted ideal run, conditional on the data and frozen calibration ($P_0,E_0$). There are $R,N,T\ge1$ islands, particles per island, and bridge stages respectively. Each particle makes $L\ge0$ burn-in rounds and four measured rounds after its last bridge move. Each round has one Gibbs update per coordinate, one uniform swap, $B$ neighbor swaps, and an independence proposal, in fresh state-independent random order. The Gibbs mark $o_j(x)$ at temperature one is the exact conditional inclusion probability given the other bits in $x$. Its pre-draw values, averaged across measured rounds and particles, give the island's primary PIPs. Primary pooled PIPs and $\hat Z$ are equal island averages. Exact and reported median models use strict $>1/2$.

Write $D_r=\|\widehat{\rm PIP}_r-v\|_\infty$, $D=\|\widehat{\rm PIP}-v\|_\infty$, $W_r=\hat Z_r/Z$, and $\bar e_r$ for the average over the $4N$ particle-rounds of the **maximum across coordinates** of the absolute pre-draw mark error against $v$. Let $b_r$ be the fraction of island $r$'s terminal particles that never occupy $z$ from the bridge endpoint, inclusive, through the last elementary step of burn-in, and $b=R^{-1}\sum_r b_r$. A rejected offer can score a model without visiting it. Let $\mathcal S$ be the scored set and $\mathcal T$ the returned top store. The reported HPM is the highest-scoring member of $\mathcal S$, with ties resolved by smaller size and then lexicographic order. The list PIPs are inclusion probabilities under $\pi(\cdot\mid\mathcal T)$ and $Z^{\rm list}=\sum_{\mathcal T}\gamma$.

### Main theorem T · transfer at any valid data set

For every frozen calibration, budget, and $B\ge0$:

1. **Evidence.** $E_0(W_r\bar e_r)\le(B+5)\delta_z$. In particular,
   $$
   E_0D_r\le(B+5)\delta_z+E_0(1-W_r)^+,\qquad
   P_0(D_r>\theta,\ W_r\ge a)\le\frac{(B+5)\delta_z}{a\theta}\quad(a,\theta>0).
   $$
   The bound on $E_0D$ uses the average of the island shortfalls $E_0(1-W_r)^+$.
2. **Start law.** $E_0(1-W_r)^+\le\pi(z)\max\{o_0(z),\rho_z\}$ and $E_0|W_r-1|\le2\pi(z)\max\{o_0(z),\rho_z\}$.
3. **Visits.** $D\le b+U$ with $0\le U\le1$ and $E_0U\le(1-E_0b)\min\{1,(B+5)\rho_z\}$. Also $E_0(W_rb_r)\le\delta_z$.
4. **Best model.** When $\pi(z)>1/2$, the exact HPM and MPM equal $z$, and $\widehat{\rm HPM}=z$ if and only if $z\in\mathcal S$.
5. **List.** When $z\in\mathcal T$,
   $$
   \|{\rm PIP}^{\rm list}-{\rm PIP}\|_\infty\le1-\pi(\mathcal T)\le\delta_z,\quad
   \|{\rm PIP}^{\rm list}-v\|_\infty\le\delta_z,\quad
   1-\delta_z\le Z^{\rm list}/Z\le1.
   $$
   If also $\pi(z)>1/2$, the list median model is $z$. Scoring $z$ once puts it in $\mathcal T$ when $\pi(z)>1/2$.

**Statistical input.** For the true support $S_0$ use the signed phase-1 Theorem 2(b) or its Corollary 1. With $r_n=\sqrt{\log n/n}$ it supplies $\delta_{S_0}=O_P(r_n)$, $E^*\delta_{S_0}\le C_Er_n$ eventually, and its exceptional-data convention. Hereafter $P^*$ includes the streams and random calibration where applicable. Use the shipped $B_n\le16$. For fixed $a,\theta>0$, $P^*(D>\theta,\min_r W_r\ge a)\to0$, even for growing $R$, by averaging $W_r\bar e_r$ before Markov's inequality. If $o_0(S_0)=o_P(1)$, T(1)–(2) give primary PIP and pooled relative-evidence consistency at every budget (cap the conditional probability bound at one), and the first start draw scores $S_0$ with probability tending to one. A general move count with $(B_n+5)\rho_{S_0}=o_P(1)$ controls the move-count term alone. The evidence shortfall or the missed fraction must also vanish for the respective PIP conclusion.

### Main theorem C · joint false-pass probabilities

Use the final best model $H_*$ **after all applicable subset closures**. Define the three checks for any deterministic $t_n\ge0$:
$$
 A_M=\{\widehat{\rm MPM}=H_*\},\quad
 A_P=\{\|\widehat{\rm PIP}-\mathbf1_{H_*}\|_\infty\le t_n\},\quad
 A_Z=\{|\hat Z/\gamma(H_*)-1|\le t_n\}.
$$
The two log quantities for $A_Z$ are the absolute `log_Z` and `hpm_F`, both using the normalized prior. These checks use the primary reports.

**C1.** Suppose Theorem 2(b) applies and $P^*(S_0\in\mathcal S)\to1$ (the search property, SP). Corollary S below supplies this property in two settings. Write $D_0=\|\widehat{\rm PIP}-\mathbf1_{S_0}\|_\infty$ and $\delta=\delta_{S_0}$. Then
$$
 P^*(A_M,\widehat{\rm MPM}\ne S_0)\to0,\quad
 P^*(A_P,D_0>t_n)\to0,\quad
 P^*(A_Z,|\hat Z/Z-1|>t_n+\delta)\to0 .
$$
A diminishing PIP or evidence tolerance uses $t_n\to0$. Model agreement permits individual PIPs arbitrarily close to one half.

**C2.** Fix an integer $u\ge0$. Check (H) at any scored candidate $\hat S$, including a data- and run-selected candidate. First require $|\hat S|\le u$ (H1), then check $\gamma(\hat S\cup\{j\})\le\gamma(\hat S)$ for **every feasible** addition (H2). Passing means H1 and H2. On a pass score every subset of $\hat S$, offering each to the ledger and stores (H3). Perform the closure even when a subset improves on $\hat S$.

Write $\ell_n=\log(p\sqrt n)$ for raw dimension $p$, $s_0=|S_0|$, $1\le s_0\le s$, $j_0=\lceil(2A+1)s_0\rceil+1$, and $\varphi^2$ for the population lower eigenvalue bound. In the setting of Theorem 2(b), extend its anchored floor to $\max\{j_0,u\}$ outsiders. Define $a_u=\sqrt{2(u+s+1)}$. **At Theorem 2's own signal constant** $C_\beta>C_{\rm sel}(s,A)$ the following conclusions hold whenever $\varphi C_{\rm sel}(s,A)\ge a_u+2$. The general sufficient signal condition is $C_\beta>C_{\rm sel}(s,A)$ and $\varphi C_\beta>a_u+2$. Then, without SP,
$$
 P^*(\text{(H) passes at }\hat S,\ H_*\ne S_0)\to0,\qquad
 P^*(\hat S=S_0,\ s_0\le u,\ \text{(H) fails})\to0 .
$$
All three C1 bounds hold with “(H) passes” intersected into the event. The same guarantee holds if any of several tested candidates passes and every passing candidate is closed. The proof event is simultaneous over the entire candidate window. The numerical comparison and the obstruction to omitting it appear below.

### Corollary G · guarded delivery

Couple the guarded and uninterrupted ideal calls on the same inputs and streams, with the same scoring procedures. Let $C_n$ mean that the guarded call returns completed status, including any required augmentation. Its outputs on $C_n$ equal the uninterrupted outputs. For each error event $E$ above or below, with $E^{\rm g}$ read on a delivered report,
$$P^*(C_n\cap E^{\rm g})\le P^*(E).$$
Vanishing error probabilities and $O_P$ tail bounds transfer jointly with completion. Further conditioning on completion or on passing would require control of its probability. No delivery probability is asserted.

### Corollary S · scoring-only search

Under Theorem 2(b) and SP, for every sampler budget, with probability tending to one,
$$
 H_*= {\rm MPM}^{\rm list}=S_0,\qquad
 \|{\rm PIP}^{\rm list}-\mathbf1_{S_0}\|_\infty\le\delta,\qquad
 1-\delta\le Z^{\rm list}/Z\le1.
$$
Thus the two numerical errors are $O_P(r_n)$. These guarantees concern exact scoring and the list derived from it. Primary PIPs, the primary MPM and the primary evidence retain their separate transfer bounds.

- **SP-0.** If the feasible $S_0$ is inside one partition block, the shipped block-table enumeration scores it. This includes a single true predictor, for every partition. Containment with probability tending to one is sufficient for a random partition.
- **SP-1 (PathSearch).** From the empty set, add the eligible column giving the largest least-squares drop in RSS. Refit on this set, order its predictors by decreasing absolute fitted $t$-statistic, and score all nested prefixes. Break ties deterministically. Stop after at most $K$ additions, or when all remaining residualized columns are zero. Keep all earlier scores. Define
  $$
  k_{\rm stage}=\left\lceil\frac{4s}{\varphi^2}\log\frac{4s^2}{\varphi^2}\right\rceil,\quad
  k=s\,k_{\rm stage},\quad k'_1=\max\{j_0,\min(p,k)\},\quad
  C_{\rm path}=\frac{4\sqrt{s}\sqrt{2(k+s+1)}}{(1-2^{-1/2})\varphi}.
  $$
  Assume the anchored population floor through $k'_1$ outsiders and A7′(b) with $C_\beta>\max\{C_{\rm sel},C_{\rm path}\}$. Then SP holds. For $s=10,\varphi=1/2$, $k_{\rm stage}=1181$, $k=11810$, and $C_{\rm path}=13280.76$. Under Corollary 1 a fixed positive lower bound on standardized effects eventually exceeds any such fixed threshold. SP-1 uses no upper-to-lower effect ratio.

### Visit corollary · conditional hypotheses only

For a feasible $z_n$ with $\pi_n(z_n)\to1$ in probability, T(3)–(4) give $D\le b_n+o_P(1)$. For fixed $0<\epsilon<1/2$ the joint probability of $b_n\le1/2-\epsilon$ and either reported model being wrong tends to zero. In particular:

- Under **(V½)**, $P^*(C_n,b_n>1/2-\epsilon)\to0$ for some such $\epsilon$, the joint probability of completion and either model being wrong tends to zero.
- Under **(V0)**, $P^*(C_n,b_n>\eta)\to0$ for each $\eta>0$, $P^*(C_n,D>\eta)\to0$ for every $\eta>0$.

One may take $C_n$ to be the whole uninterrupted experiment in both implications. A concentration result for a pseudo-true target transfers with that same target throughout the visit window, at the rate supplied by its own theorem. These are logical implications. Phase 1 assumes no frequency of visits, completion or passes. The grid's observed frequencies and $b_n$ belong in a later remark.

## Assumptions, ledger tags and conformance

The statistical input is the conclusion of Theorem 2(b) / Corollary 1. Their signed assumptions are used as given. The mathematical arguments below also use the Gaussian noise and sparse design controls explicitly for the searches.

| Tag | Assumption and use | Credibility |
|---|---|---|
| uses L-01 | I.i.d. Gaussian linear regression, noise independent of the design. Conditional Gaussian projection tails in C2 and S. | Fundamental, Theorem 2. |
| uses L-02 | $s_0\le s$ fixed, with $s_0\ge1$ here. Counts of directions, support windows and peeling length. | Literature, Theorem 2. |
| uses L-03 | High-dimensional $2\le p\le n^A$, fixed $A\ge1$. Uniform design law and $\ell_n=o(n)$. | Fundamental, Theorem 2. |
| uses L-04 | Fixed sub-Gaussian bound in the population variance scale on sparse linear combinations, positive finite column variances. Uniform approximation of centered sample Grams and scales on each fixed window. | Literature, Theorem 2. |
| uses L-05 | The locked $c_\psi/n$ lower eigenvalue bound on sparse population correlations. Used in the supplied selection result controlling posterior competitors. | Literature, Theorem 2. |
| uses L-06 | $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\sigma_*^2$. Uniform response-scale and signal-energy bounds in Lemma C. | Literature, Theorem 2. |
| uses L-07 | A7′(a) anchored population floor $\varphi^2$ through $j_0$ outsiders, and A7′(b) $\varphi b_{\min}\ge C_\beta\sqrt{\ell_n/n}$ eventually, with $b_j=\vert \beta_j^*\vert \operatorname{sd}(x_j)/\sigma_*$. The signal constants in C2 and S are theorem quantifiers. Corollary 1 supplies the fixed-lower-effect specialization. | Literature for form and rate, signed Theorem 2. |
| uses L-11, uses L-17 | Exact arithmetic and fixed valid data. Positive scores, exact marks and a finite capped space. Enumeration, where used, gives the exact primary quantities directly. | Fundamental, Theorem 4. |
| uses L-12, uses L-13, uses L-14 | Ideal streams, exact backward sampling for starts and independence proposals, frozen calibration before the final streams. Define the start odds, conditional expectations and fresh terminal path law. | Fundamental, Theorem 4. |
| uses L-15, uses L-27 | All steps in the uninterrupted experiment, with the separate checkpoint coupling for the guarded call. Define the scored set and Corollary G. | Fundamental, Theorem 4. |
| uses L-22, uses L-23 | Evidence factor before multinomial resampling, then particle moves using fresh within-island variates. Supply Theorem 4's weighted empirical measure identity. | Fundamental, Theorem 4. |
| uses L-24, uses L-25, uses L-26 | Invariant elementary moves in random order, pre-draw Gibbs recording, exact ordering of scored models and scoring of starts/proposals. Used in T(1)–(5) and all downstream decisions. | Fundamental, Theorem 4. |

These are the twelve active Theorem 4 rows in L-11…L-27; L-16 and L-18…L-21 are retired. No proof uses the optional cross-island independence clause. The two statistical window extensions and five algorithm rows below apply to Theorem 5 only. Existing ledger text and the SMC transitions require no revisions.

**New rows.** Code locations refer to `Scripts/SMC_BVS/core` at `method-v3.1.1-listpip`, peeled commit `7100bb3b`. Its core tree is identical to the core tree at the restart brief's `353a089c`. Statements concern the ideal arithmetic and completed outputs specified above.

| Tag | Exact proposed row text | Route, use and audit |
|---|---|---|
| NEW N5-a | The returned top store $\mathcal T\subseteq\mathcal S$ contains the best $\min(40p_{\rm ret}+1,\#\mathcal S)$ distinct scored models in HPM order, including the best scored model. The list inclusion probabilities, strict median model and log evidence are computed by renormalizing $e^{F(S)}$ on $\mathcal T$ and taking the log of its unnormalized sum for log evidence. | Fundamental (F), T(5), S. `cpp/v3_ledger.h:35–56,77–97,104–113` orders, deduplicates and retains the best entries; `cpp/v3_core.cpp:418–428` offers inherited entries; `v3_run.R:210,233–268` and `v3_fit.R:176` construct the completed list outputs. |
| NEW N5-b | Every feasible subset $U$ of each partition block is scored in the final ledger. | F, **only SP-0**. `cpp/v3_start.h:83–96` scores precisely the masks within the cap; `cpp/v3_core.cpp:372–385,407–409` ingests each such score. |
| NEW N5-c | Every model occupied by a final particle and every feasible candidate actually formed by a final move has been scored, including a candidate whose move is rejected. | F, visiting-majority HPM implication. `cpp/v3_engine.h:87–105,113–132,146–159,162–192,286–292,317–332`. Resampling copies scored states. An infeasible Gibbs addition and a neighbor step with no candidate do not form feasible alternatives. |
| NEW N5-d | PathSearch, when used, and check (H), when used, run after the islands, read no random variate and offer every scored model to the best-model ledger and stores. PathSearch scores the nested prefixes specified in SP-1. On a passing candidate (H) scores every subset before the final best model and list are read. | F, SP-1 and C2, **specified addition; source conformance open**. The tagged final driver `cpp/v3_core.cpp:443–480` calls the islands, the final local search and LS0. `cpp/v3_engine.h:379–419` scans flips and swaps. Neither routine implements the stipulated PathSearch or exhaustive subset closure. These lines document the gap; they cannot pass the new row for a released implementation. |
| NEW N5-e | $B_n\le16$ in the shipped run. | F, the uniform large-sample move-count bound; `v3_preprocess.R:22` sets $B=\min(\lfloor\sqrt n\rfloor,\lfloor\sqrt{p_{\rm ret}}\rfloor,16)$. |
| NEW C-window (increment only when $u>j_0$) | For every $J\subseteq[p]\setminus S_0$ of size at most $\max\{j_0,u\}$, $\lambda_{\min}(\operatorname{Corr}(x_{S_0\cup J}))\ge\varphi^2$ for the same fixed $\varphi\in(0,1]$. | Literature, C2; applies to every underfitted candidate inspected in Lemma C. |
| NEW A7⁺(a) | For every $J\subseteq[p]\setminus S_0$ of size at most $k'_1=\max\{j_0,\min(p,s k_{\rm stage})\}$, $\lambda_{\min}(\operatorname{Corr}(x_{S_0\cup J}))\ge\varphi^2$, with $k_{\rm stage}$ as in SP-1 and the same fixed $\varphi$. | Literature, only SP-1; covers all intermediate path models, the first covering fit, and the ranking contrasts. |

For C2 at the original signal constant, $\varphi C_{\rm sel}\ge a_u+2$ is the stated **domain of the constant comparison** using L-07, the C-window and the chosen $u$. SP is a proved sufficient search property in SP-0/1 and an explicit antecedent when C1 is used abstractly. The fixed-effect specialization uses Corollary 1's inherited $b_{\min}\ge\underline b>0$. No NEW empirical row is proposed.

**Literature for the two windows.** The Sonnet record `3a2c522f:Theory_work/Dept/t5u/round1/CITE_VERIFY.md`, items 2 and 4, verified the preprint versions. Both concern stronger all-support sample design conditions. The present assumptions are on anchored *population* correlations; conversion to sample control is a step in our proof.

- Yun Yang, Martin J. Wainwright and Michael I. Jordan (2016), *On the computational complexity of high-dimensional Bayesian variable selection*, Annals of Statistics 44, 2497–2532. In arXiv:1505.07925v1, Assumption B, RE$(Ks^*)$ as used by Theorem 1, pp. 8–9, gives a fixed normalized-Gram floor on every support through a fixed multiple of the true size, with an additional projection condition. This supports the form of each window. [DOI](https://doi.org/10.1214/15-AOS1417)
- Qifan Song and Faming Liang (2023), *Nearly optimal Bayesian shrinkage for high dimensional regression*, Science China Mathematics 66, 409–442. In arXiv:1712.08964v2, A1(3), p. 4, the unstandardized sample Gram of bounded columns has a fixed normalized lower bound on every support through a growing window. Its scope includes every fixed window used here. The normalization differs and no value of $\varphi$ is imported from that paper. [DOI](https://doi.org/10.1007/s11425-020-1912-6)

## Proof sketch

### Transfer, visits, scoring and delivery

1. At every fixed position in a round started in stationarity the state has law $\pi$, by Theorem 4's elementary-kernel invariance. From $z$, for each kernel $P$, $\pi(z)P(z,x)\le\pi(x)$. The Gibbs labels can leave to distinct one-flip models, so their total first-exit cost is at most $\rho_z$. The other $B+2$ labels each cost at most $\rho_z$. This holds for any order. At $z$ the incorrect Gibbs mark is at most $\delta_z$ (the other model has mass at most $\delta_z$). The expected maximum mark error in a stationary measured round is therefore at most $\delta_z+\pi(z)(B+3)\rho_z+\delta_z$.
2. Theorem 4 §§3.5–3.7, Lemmas 3–6, give $E_0[W_{(t)}\eta_t(g)]=\mu_t(g)$, where $\eta_t$ is the island empirical measure, $W_{(t)}$ its relative evidence, and $\mu_t$ the exact stage law, including the stationary terminal record at $t=T$. Apply this to the particle's average of four round maxima. Since $D_r\le\bar e_r\le1$, subtracting the weight costs at most $(1-W_r)^+$. Markov gives T(1).
3. For T(2), let $a_t=q_{\xi_t}(z)$ along the geometric bridge $q_{\xi}\propto\pi_0 e^{\xi d}$, where $d=\log(\pi/\pi_0)$ up to an additive constant. Put $u_t(x)=q_{\xi_t}(x)/a_t$, $Y_t=W_{(t)}/a_t$, $h_{t+1}(x)=\exp[(\xi_{t+1}-\xi_t)(d(x)-d(z))]$. The evidence recursion gives $Y_{t+1}=Y_t\eta_t(h_{t+1})$ and $u_th_{t+1}=u_{t+1}$. Convexity of the positive part and the stage identity bound $E_0(Y_t-Y_{t+1})^+$ by $\sum_x(u_t(x)-u_{t+1}(x))^+$. For each $x$, $u_t(x)=u_0(x)^{1-\xi_t}u_T(x)^{\xi_t}$ is monotone, so the sum of all drops is at most $\sum_{x\ne z}u_0(x)=o_0(z)$. Start with $Y_0=1/a_0$ and use $1/a_T-1/a_0=\rho_z-o_0(z)$ to obtain T(2). Unbiasedness gives $E_0|1-W_r|=2E_0(1-W_r)^+$.
4. For T(3), condition within one island on its bridge endpoints and on one particle's terminal orders. Split the paths that visit by their first hitting step. From a hit, the point mass at $z$ is dominated by $\pi/\pi(z)$, and each remaining fixed product of invariant kernels preserves domination. The visited sublaw at the start of any measured round is at most $h\pi/\pi(z)$, where $h$ is the visit probability under this conditioning. On that sublaw a round starts away from $z$ with probability at most $h\rho_z$, exits after starting at $z$ with probability at most $h(B+3)\rho_z$, and otherwise incurs mark error at most $\delta_z$. Average the round maxima multiplied by their particle's visit indicator to form $U$, and charge one per nonvisitor. This gives the claimed bound after unconditioning, including $L=0$. Applying the weighted terminal identity to the no-visit indicator gives $E_0(W_rb_r)\le\delta_z$ since under stationarity a nonvisitor misses $z$ at the end of burn-in. The visit corollary follows by Markov, the strict PIP threshold, and N5-c.
5. At $\pi(z)>1/2$ the target is the unique mode and each exact PIP lies on its correct side of one half. Conditioning the posterior on a store containing $z$ increases its mass there, the total variation change is $1-\pi(\mathcal T)$, and $Z^{\rm list}/Z=\pi(\mathcal T)$. Apply N5-a and L-26. For C1 each false-pass event is contained in $\{H_*\ne S_0\}$. On equality the first two are empty and $\hat Z/Z=(1-\delta)\hat Z/\gamma(S_0)$. For C2 intersect with (H) and use the lemma below. A conditional false-pass probability divides the joint bound by the pass probability when positive. For G, identical streams give identical operations until a guard stops the call. On completion the error events agree pathwise.

### Lemma C · uniform improving addition, with constants in noise units

**Claim.** With probability tending to one, every $S$ with $|S\setminus S_0|\le u$ and $M=S_0\setminus S\ne\varnothing$ admits a feasible $j\in M$ with $F(S+j)>F(S)$, provided $\varphi C_\beta>a_u+2$. The same event works for selected $S$. The following bounds are uniform over this fixed window.

1. **Centering and units.** Let $U_j$ be column $j$ centered in the sample and divided by its *population* standard deviation. Put $\theta_j=\beta_j^*\operatorname{sd}(x_j)/\sigma_*$, so $|\theta_j|=b_j$. In noise units the centered response is $Y=\mu+e$ with $\mu=U_{S_0}\theta_{S_0}$ and $e$ the centered vector of independent standard Gaussian errors. Let $P_S$ project onto the columns of $U_S$. Sample standardization of predictors leaves this projection unchanged. Eventually the cap either allows every retained predictor or exceeds $u+s$, so the missing addition is feasible on the design event.
2. **Sample floor.** L-03/04 imply $\max_{a,b}|n^{-1}U_a^\top U_b-\operatorname{Corr}(x_a,x_b)|=o_P(1)$. Products of variance-one sub-Gaussian coordinates have exponential tails, so a union bound over $p^2$ entries also controls sample centering. Fixed window size turns entrywise error into $o_P(1)$ in operator norm. All columns are retained with probability tending to one and $\max_j\|U_j\|/\sqrt n=1+o_P(1)$. Every $S\cup S_0$ above has minimum Gram eigenvalue at least $n(\varphi^2-o_P(1))$. The same lower bound applies to the residual Gram $G=U_M^\top(I-P_S)U_M$, by minimizing the full quadratic over the coefficients of $U_S$. Using the full declared floor to first order matters for the constant.
3. **Two signal bounds.** Set $r=\|(I-P_S)\mu\|^2=\theta_M^\top G\theta_M$ and $h_j=(I-P_S)U_j/\|(I-P_S)U_j\|$. For $m=|M|$,
   $$
   \max_{j\in M}|h_j^\top\mu|
     \ge\frac{\|G\theta_M\|_2}{\sqrt m\max_j\|U_j\|}
     \ge(1-o_P(1))\varphi^2\sqrt n\, b_{\min}.
   $$
   Also $\|G\theta_M\|^2\ge\lambda_{\min}(G)\,r$, giving $\max_{j\in M}|h_j^\top\mu|\ge(1-o_P(1))\varphi\sqrt{r/s}$. Choose the maximizer of the signal amplitude. The first inequality preserves the extra factor $\varphi$ after inserting the locked bound on $\varphi b_{\min}$.
4. **Noise and observed RSS gain.** Given the design, every $h_j^\top e$ is $N(0,1)$. There are at most $s2^s\sum_{l=0}^u\binom{p}{l}$ pairs $(S,j)$ under consideration. The probability of any noise amplitude exceeding $a_u\sqrt{\ell_n}$ is at most this count times $2e^{-(u+s+1)\ell_n}=o(1)$. The observed RSS gain for adding the selected $j$ is $g=(h_j^\top Y)^2$. For any $C_{\rm cert}$ with $a_u+2<C_{\rm cert}<\varphi C_\beta$, steps 2–3 give $g\ge(C_{\rm cert}-a_u)^2\ell_n$ with probability tending to one. When $r>n$ the second signal bound instead gives $g\ge c n$ for a fixed $c>0$.
5. **Uniform denominator.** L-06 and step 2 give $\|\mu\|^2=O_P(n)$, since the true-set floor and bounded population signal energy bound $\|\theta\|$. Conditional on the design and $\|\mu\|\le C\sqrt n$, a Gaussian union bound over $O(p^u)$ residual signals gives $\sup_S|e^\top(I-P_S)\mu|=O_P(\sqrt{n\ell_n})=o_P(n)$. Since $\|e\|^2/n\to1$, $\mathrm{RSS}_S=\|(I-P_S)Y\|^2\le n+r+o_P(n)$. The response sample variance ratio $d_y^2=\|Y\|^2/(n-1)=O_P(1)$ is positive almost surely.
6. **Exact ridge score.** Use the engine's sample-standardized predictor matrix $X$ and response $Y/d_y$. For $G_S=X_S^\top X_S$ and $H_S=I+(n+1)G_S$, let $Q_S=\|Y/d_y\|^2-n[X_S^\top(Y/d_y)]^\top H_S^{-1}[X_S^\top(Y/d_y)]$ be the method's adjusted residual quadratic. In noise units write $L_S=d_y^2(2b_0+Q_S)$, $b_0=0.01$. On each nonzero eigenmode with Gram eigenvalue $\lambda\asymp n$, the ridge fit subtracts the fraction $n\lambda/[1+(n+1)\lambda]$ of projected response energy. Thus
   $$
   0\le d_y^2 Q_S-\mathrm{RSS}_S
       \le\max_\lambda\frac{1+\lambda}{1+(n+1)\lambda}\|Y\|^2=O_P(1).
   $$
   The empty model has zero correction. The same bound holds for $S+j$. Consequently $L_S-L_{S+j}=g+O_P(1)$ and $L_S\le n+r+o_P(n)$. The factor $d_y^2$ cancels in log likelihood ratios, including when $\sigma_*$ varies with $n$.
7. **Fit gain and addition price.** With $\nu=n/2+0.01$, the log fit gain is $\nu\log(L_S/L_{S+j})\ge\nu(L_S-L_{S+j})/L_S$. If $r\le n$, this is at least $\{(C_{\rm cert}-a_u)^2/4-o_P(1)\}\ell_n$. If $r>n$, then $r\le\|\mu\|^2=O_P(n)$ and the gain dominates $\ell_n$ in probability by step 4. For each fixed-size model the half log determinant ratio is $-\tfrac12|S|\log(n+1)+O(1/n)$ on the floor event, by writing $(1+\lambda)/(1+(n+1)\lambda)$ per eigenvalue. For $d=|S|$, the log prior ratio is $\log[(d+1)/(2p_{\rm ret}-1-d)]\ge-\log(2p)$. The combined price is at most $\ell_n+O(1)$. The strict slack $(C_{\rm cert}-a_u)^2/4>1$ pays it.
8. **Closure.** On the simultaneous event just proved, every passing candidate contains $S_0$. Scoring its subsets scores $S_0$. On $\{\pi(S_0)>1/2\}$ the final best is therefore $S_0$. Conversely a candidate equal to $S_0$ with $s_0\le u$ passes on that same majority event. Theorem 2(b) bounds the probability of its complement by $2C_Er_n$ eventually. This yields C2 and its converse.

**Constant comparison.** The signed input gives $C_{\rm sel}=4\sqrt{\max_{1\le d\le s}\max\{4C_*(d,A),32[d(A+1)+2]\}}$, where $C_*=2d+3[Aj_0(d)+d+\log(j_0(d)+1)+1]$ and $j_0(d)=\lceil(2A+1)d\rceil+1$. For $s=10,u=16,A=1,\varphi=1/2$, $a_u+2=9.34847$ and $C_{\rm sel}=106.13199$. For example $C_{\rm cert}=9.36$ gives $C_{\rm cert}/\varphi=18.72<C_{\rm sel}$. One can choose $a_u+2<C_{\rm cert}<\varphi C_{\rm sel}$ exactly when $\varphi>(a_u+2)/C_{\rm sel}$ (here $0.0880834$). At equality the strict $C_\beta>C_{\rm sel}$ still supplies slack for step 4. The signal comparison is automatic eventually for the fixed-lower-effect regime of Corollary 1. The window condition still applies.

**Why the comparison needs a domain.** A7′ allows an arbitrarily small fixed $\varphi$. Fix $p\ge2$ and $s=s_0=2$. Take Gaussian variance-one columns, the first pair with correlation $1-\varphi^2$, the rest independent, Gaussian noise of variance one, and coefficients $(b,-b,0,\ldots)$, where $b=C_\beta\sqrt{\ell_n/n}/\varphi$ and $C_\beta>C_{\rm sel}(2,1)$. Fix $0<\varphi<\min(1,\sqrt2/C_\beta)$. Every population window has the stipulated floor, the signal variance is $2\varphi^2b^2$, and all Theorem 2 hypotheses hold. At $S=\emptyset$, each true column's absolute marginal signal amplitude is $(C_\beta\varphi+o_P(1))\sqrt{\ell_n}$ in noise units, and its noise projection is $O_P(1)$. The empty-model $L_\emptyset/n\to1$. Expanding the exact one-add score from steps 6–7 gives
$$
 \frac{F(\{j\})-F(\emptyset)}{\ell_n}\ \longrightarrow_P\
 \tfrac12(C_\beta\varphi)^2-1<0\quad(j=1,2),
$$
and the limit is $-1$ for each null. Thus the empty scored model is add-stationary with probability tending to one while the true pair's posterior mass tends to one. This refutes the unrestricted *improving-addition lemma*. Other parts of a particular run can still score the pair. A claim about those mechanisms would require a different proof.

### PathSearch and SP

Work in the same noise units. Through $k$ additions, the extended design event of Lemma C step 2 holds on $S_0\cup F$ for every selected set $F$ in the window. For every eligible column and every set of size at most $k$, Gaussian noise projection on its unit residual direction is at most $\tau=\sqrt{2(k+s+1)\ell_n}$ with probability tending to one. The same event covers the leave-one-column-out directions for ranking. Indeed there are $O(p^{k+1})$ such directions and $s\ge1$. The eventual cap covers $\min(p,k)$, since $k$ is fixed. A missing true variable has a nonzero residual column by the anchored floor.

For $F$ missing truth let $r=\|(I-P_F)\mu\|^2$. On the design event $r\ge n(\varphi^2-o_P(1))b_j^2$ for every missing $j$. Lemma C step 3 also bounds the best missing true amplitude below by $\sqrt{\varphi^2r/(2s)}$ for all large $n$ on an event of probability tending to one. Since the forward step maximizes the **observed** amplitude, its true signal amplitude is at least this lower bound minus $2\tau$. In particular the lower bound is at least $(1-o_P(1))\varphi^2\sqrt n\,b_{\min}/(2\sqrt s)$. The strict choice $C_\beta>C_{\rm path}$ absorbs $2\tau$ within the fraction $1-2^{-1/2}$ of this bound. Squaring shows each step removes at least $\varphi^2r/(4s)$ of the *signal* RSS while truth is missing.

Order true effects by decreasing $b_j$. Once the first $l$ have entered, the residual signal energy is at most $(1+o_P(1))s^2 n b_{l+1}^2$ by the triangle inequality. If the next effect stays missing for $k_{\rm stage}$ steps, repeated contraction lowers that energy to at most $(1+o_P(1))\varphi^2 n b_{l+1}^2/4$, contradicting its lower bound. Induction covers all true predictors by $s_0 k_{\rm stage}$ additions, or earlier if all columns are exhausted. At the first covering fit, each null's absolute coefficient divided by its design standard-error factor is at most $\tau$ in noise units. For a true column that statistic is at least $(1-o_P(1))\varphi\sqrt n\,b_{\min}-\tau>\tau$, by residualizing against the other fit columns. The residual variance estimate is common to all $t$-statistics. Hence the prefix of length $s_0$ is exactly the truth. N5-d scores it. SP-0 follows directly from N5-b. Apply T(4)–(5) to finish both cases.

## Open points and sources

- **N5-d conformance is outstanding at the audited tag.** The mathematical statements concern the specified augmented scored set. To pass this row for a released implementation, the manager needs file:line evidence for deterministic prefix scoring, complete feasible-add checking and full subset closure, with offers to both best-model and top stores. Inside the guarded call, place PathSearch after the islands and before the final local search, and a checkpoint after each added search. An unguarded post-processing implementation can instead label its augmented outputs and recompute all dependent fields. In particular, `local_certified` requires a complete no-improvement scan over flips **and swaps** at the *returned* best model (`v3_engine.h:379–419`, `v3_run.R:179–195`); H2 alone cannot set it. The sampler and every existing Theorem 4 ledger row stand as signed.
- **Scope of C2.** The exact-score derivation supports Theorem 2's own constant on the stated comparison domain, including the numerical example. The S1 signal multipliers themselves are below the signed Theorem 2(b) threshold. Across all admissible fixed floors, the two-column example precludes dropping that domain from Lemma C. This is an issue about the added certificate, independent of the signed upstream proof.
- **Sources.** T5U at `3a2c522f`, its three judge rulings and its verifier record supply the adopted scope and literature grades. The signed Theorem 2 input is `Theory_work/Dept/t2/phase1/PROPOSAL_FINAL.md` on `origin/dept/theory-t2`. Theorem 4 §3.5–3.7, its guard coupling §3.13, and the active `Theory_work/LEDGER.md` supply the inherited algorithm properties. There is no missing paper for either window. The earlier verifier recorded C. J. Clopper and E. S. Pearson (1934), *The Use of Confidence or Fiducial Limits Illustrated in the Case of the Binomial*, Biometrika 26(4), 404–413, as unreachable. A readable copy is now available for a later grid remark. It is separate from the credibility of the present results. [DOI](https://doi.org/10.1093/biomet/26.4.404) · [University-hosted full text](https://dornsife.usc.edu/sergey-lototsky/wp-content/uploads/sites/211/2025/06/Clopper-Pearson-Original.pdf)
