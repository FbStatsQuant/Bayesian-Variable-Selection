# Theorem 4, phase 1, round 1: DRAFT_F (Prover-F4)

Read for this draft: the brief, `Docs/HQ/THEORY_PROTOCOL.md`, `Theory_work/LEDGER.md`, `THM4.md` and `CITATIONS.md` at `7eda85a2`, and the v3 engine source at tag `method-v3.1.1-listpip` (commit `7100bb3b`). Nothing else in `Theory_work/Dept/t4/phase1/` was opened.

## 0. Summary

- **Statement.** THM4.md is kept, with one mathematical improvement and one reorganisation. Improvement: a second simultaneous error bound in part 3, of size $2\sqrt{(T+1)M_n\log\{2R(p+1)/\alpha\}/N}$, so that the number of particles needed grows like $M_n$, not $M_n^2$. Reorganisation: the limit $N\to\infty$ (Remark 4.1 of THM4.md) becomes part 5 of the theorem.
- **Assumptions.** Thirteen, in three groups: data (D1, D2), algorithm (S1–S6), idealisations (I1–I5). Four use ledger rows unchanged, two change a row, seven are new, and five ledger rows are proposed for removal (duplicates and scope statements).
- **Credibility.** Every assumption has a route. Fundamental for the data conditions, the idealisations and the proved algorithm properties. Literature as the primary route for multinomial resampling, independent moves and invariant moves. No assumption depends on an experiment; one optional engine experiment is specified (§2.4).
- **Conformance.** The v3 engine matches the algorithm properties S1–S6 line by line. It does not literally satisfy I1 (floating point) or I2 (a pseudo-random generator with 53-bit uniforms); these are idealisations and are stated as such. The 1M engine is not covered.

## 1. Statement

### 1.1 Setting

All formulas of THM4.md §§1.1–1.4 are kept unchanged. The following is what a reader needs.

**Target.** The data are fixed. $p$ is the number of retained predictors, $K=\min(p,\lfloor n/2\rfloor)$, and $\Omega=\{S\subseteq[p]:\lvert S\rvert\le K\}$ is the model space. $m(S)$ is the method's marginal likelihood and $\varpi(S)$ its size prior, both positive on $\Omega$. The exact quantities are
$$Z=\sum_{S\in\Omega}\varpi(S)m(S),\qquad \pi(S)=\Pi(S\mid D_n)=\frac{\varpi(S)m(S)}{Z},\qquad \mathrm{PIP}_j=\pi(\{S:j\in S\}),$$
$\mathrm{MPM}=\{j:\mathrm{PIP}_j>1/2\}$, and $\mathrm{HPM}$, the model with the largest posterior probability (ties: smaller size, then lexicographic order; this order is written $\succ$).

**Start law and tempered laws.** $\pi_0$ is the block start law of the method, a probability on $\Omega$ with $\pi_0>0$, from which exact draws are available (Lemma 0 of THM4.md). The discrepancy is $d=\log(\pi/\pi_0)+\text{const}$, and $q_\varphi\propto\pi_0e^{\varphi d}$ for $\varphi\in[0,1]$, so $q_0=\pi_0$ and $q_1=\pi$. The constant
$$M_n:=\max_{S\in\Omega}\frac{\pi(S)}{\pi_0(S)}\in[1,\infty)$$
is the largest factor by which the start law under-weights a model.

**One island.** A calibration is a grid $0=\xi_0<\dots<\xi_T=1$ ($T\ge1$), a number of particles $N\ge1$ and a number of burn-in rounds $L\ge0$. Write $\Delta_t=\xi_t-\xi_{t-1}$.
1. *Start.* $X_0^1,\dots,X_0^N$ are drawn from $\pi_0$. $\hat Z_{(0)}=m(\emptyset)\bar Z_0$, a known constant.
2. *Stage $t=1,\dots,T$.* Weights $w_i=e^{\Delta_td(X_{t-1}^i)}$. Evidence: $\hat Z_{(t)}=\hat Z_{(t-1)}\cdot N^{-1}\sum_iw_i$. Resample: $N$ ancestors, each equal to $k$ with probability $w_k/\sum_lw_l$. Move: each resampled particle makes one **round** at temperature $\xi_t$.
3. *End.* Each particle makes $L+4$ further rounds at temperature 1, with no resampling. The last four are **measured**.

A round at temperature $\varphi$ applies $p+B+2$ elementary steps in a uniformly random order: a Gibbs step for each predictor, a uniform swap, $B$ neighbour swaps, and an independence proposal drawn from $\pi_0$. In a measured round, the Gibbs step of predictor $j$ records the number $o_j$, the probability under $\pi$ that $j$ is in the model given the other coordinates of the current state, before it draws.

**Reported.** Island $r$ reports $\hat Z_r=\hat Z_{(T)}$ and $\widehat{\mathrm{PIP}}_{r,j}$, the mean of its $4N$ recordings $o_j$. The run has $R\ge1$ islands with the same calibration and reports
$$\hat Z=\frac1R\sum_r\hat Z_r,\qquad \widehat{\mathrm{PIP}}_j=\frac1R\sum_r\widehat{\mathrm{PIP}}_{r,j},\qquad \widehat{\mathrm{MPM}}=\{j:\widehat{\mathrm{PIP}}_j>1/2\},$$
and $\widehat{\mathrm{HPM}}$, the $\succ$-largest model among those the run scored. Every draw from $\pi_0$ is scored: the $N$ start models of each island, and one proposal per particle in each of its $T+L+4$ rounds, accepted or not.

### 1.2 Assumptions (exact statements in §2)

- **Data.** (D1) valid data. (D2) finite model space with positive weights.
- **Algorithm.** (S1) exact draws from $\pi_0$. (S2) multinomial resampling at every stage. (S3) independent moves per particle. (S4) invariant moves. (S5) recording before the draw. (S6) every draw from $\pi_0$ is scored.
- **Idealisations.** (I1) exact arithmetic. (I2) ideal random numbers. (I3) calibration frozen before the final run. (I4) uninterrupted run. (I5) independent islands, only where stated.

Nothing is assumed about the data beyond (D1), and nothing about how fast the moves mix.

### 1.3 Theorem

**Theorem 4 (the SMC estimates are consistent as $N$ grows, with explicit Monte Carlo error).** Assume (D1)–(D2), (S1)–(S6) and (I1)–(I4). Fix the data and the calibration. For all $R,N\ge1$:

1. **Unbiased evidence.** $\mathbb E\hat Z_r=\mathbb E\hat Z=Z$, and $\mathbb E[\hat Z_r\,\widehat{\mathrm{PIP}}_{r,j}]=Z\,\mathrm{PIP}_j$ for every $r$ and $j$. Hence $\mathbb P(a\hat Z>Z)\le a$ for every $a\in(0,1)$; the run reports the case $a=0.05$.

2. **Mean-square error.** Let $V:=(M_n-1)\{1-(1-1/N)^T\}\le(M_n-1)\min\{1,T/N\}$. Then
$$\operatorname{Var}(\hat Z_r/Z)\le V,\qquad \operatorname{Var}(\hat Z/Z)\le V,\qquad\text{and under (I5)}\quad \operatorname{Var}(\hat Z/Z)\le V/R .$$
For every $r$ and $j$,
$$\mathbb E\big(\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j\big)^2\le\frac{(T+1)\min\{M_n^2,\,8M_n\}}{N},\qquad \big\lvert\mathbb E\,\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j\big\rvert\le\frac{3(T+1)M_n}{N},$$
and both bounds hold for the pooled $\widehat{\mathrm{PIP}}_j$.

3. **All estimates at once.** Let $\alpha\in(0,1)$, $\ell:=\log\{2R(p+1)/\alpha\}$,
$$\varepsilon_H:=M_n\sqrt{\frac{(T+1)\ell}{2N}},\qquad \varepsilon_B:=2\sqrt{\frac{(T+1)M_n\ell}{N}},$$
and $\varepsilon_\ast:=\min\{\varepsilon_H,\varepsilon_B\}$ if $\varepsilon_B\le1$, $\varepsilon_\ast:=\varepsilon_H$ otherwise. With probability at least $1-\alpha$, for every island $r$ and every predictor $j$,
$$\Big\lvert\frac{\hat Z_r}{Z}-1\Big\rvert\le\varepsilon_\ast\qquad\text{and}\qquad\big\lvert\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j\big\rvert\le\varepsilon_\ast .$$
On the same event both bounds hold for $\hat Z$ and $\widehat{\mathrm{PIP}}_j$, and $\widehat{\mathrm{MPM}}=\mathrm{MPM}$ if $\varepsilon_\ast<\min_j\lvert\mathrm{PIP}_j-1/2\rvert$. The islands need not be independent.

4. **Best model.** For every $S\in\Omega$,
$$\mathbb P(S\text{ is not scored})\le\{1-\pi_0(S)\}^{N(T+L+5)},$$
and under (I5)
$$\mathbb P(S\text{ is not scored})\le\{1-\pi_0(S)\}^{RN(T+L+5)}\le\exp\Big\{-RN(T+L+5)\frac{\pi(S)}{M_n}\Big\}.$$
If the $\mathrm{HPM}$ is scored then $\widehat{\mathrm{HPM}}=\mathrm{HPM}$, so these bounds with $S=\mathrm{HPM}$ bound $\mathbb P(\widehat{\mathrm{HPM}}\ne\mathrm{HPM})$.

5. **Consistency as $N\to\infty$.** Fix the grid, $L$ and $R$, and let the runs for $N=1,2,\dots$ be defined on one probability space in any way.
   - (a) $\hat Z/Z\to1$ and $\max_j\lvert\widehat{\mathrm{PIP}}_j-\mathrm{PIP}_j\rvert\to0$ almost surely, and both errors are $O_P(N^{-1/2})$: for every $x>0$ and every $N$ the probability that either exceeds $x/\sqrt N$ is at most $2R(p+1)\exp\{-2x^2/(M_n^2(T+1))\}$, and also at most $2R(p+1)\exp\{-x^2/(4(T+1)M_n)\}$ when $x\le\sqrt N$.
   - (b) Almost surely $\widehat{\mathrm{HPM}}=\mathrm{HPM}$ for all large $N$.
   - (c) If no $\mathrm{PIP}_j$ equals $1/2$, almost surely $\widehat{\mathrm{MPM}}=\mathrm{MPM}$ for all large $N$.
   - (d) For each island, $\sqrt N\big(\hat Z_r/Z-1,\ \widehat{\mathrm{PIP}}_{r,1}-\mathrm{PIP}_1,\dots,\widehat{\mathrm{PIP}}_{r,p}-\mathrm{PIP}_p\big)\Rightarrow\mathcal N_{p+1}(0,\Sigma)$, with $\Sigma$ as in THM4.md (3.12); under (I5) the pooled vector has limit $\mathcal N_{p+1}(0,\Sigma/R)$.

**Refinements** (same assumptions).
- (R1) *Evidence alone, two forms.* For every $v>0$, $\mathbb P(\lvert\hat Z_r/Z-1\rvert\ge M_nv)\le2e^{-2Nv^2/T}$ (THM4.md (R2)). New: for every $\delta>0$ and every $a\in(0,1)$,
$$\mathbb P\Big(\frac{\hat Z_r}{Z}\ge1+\delta\Big)\le\exp\Big\{-\frac{2N}{TM_n}\big(\sqrt{1+\delta}-1\big)^2\Big\},\qquad \mathbb P\Big(\frac{\hat Z_r}{Z}\le a\Big)\le\exp\Big\{-\frac{N}{TM_n}\big(1-\sqrt a\big)^2\Big\}.$$
Under (I5) both hold for the pooled $\hat Z$ with $RN$ in place of $N$.
- (R2) *One inclusion probability.* For every $s>0$, $\mathbb P(\lvert\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j\rvert>s)\le2\exp\{-Ns^2/(4(T+1)M_n)\}$.
- (R3) *Worst case.* The variance bound $V$ of part 2 cannot be improved for given $M_n,N,T$ (THM4.md check 3). At $T=1$ there are positive weights with the given $M_n$ for which $\mathbb P(\hat Z_r\le aZ)\ge1-N(1-a)/(M_n-a)$ (THM4.md check 2). So a number of particles of order $M_n$ is needed in the worst case, and by part 3 a number of order $(T+1)M_n\ell$ is enough.

**Guarded run and random calibration** (THM4.md §3.8, unchanged). The time-guarded engine run coincides with the uninterrupted run whenever it completes, so every probability bound above bounds the joint probability of completion and error. If the calibration is random and independent of the final random numbers, every statement holds conditionally on the calibration.

### 1.4 Changes from THM4.md, with reasons

| # | Change | Reason |
|---|---|---|
| C1 | Part 3 gains the bound $\varepsilon_B$; the old bound $M_n\varepsilon$ is $\varepsilon_H$ and is kept. $\varepsilon_B<\varepsilon_H$ exactly when $M_n>8$. | Sharpness. Part 2 shows a standard deviation of order $\sqrt{TM_n/N}$, and the worst case needs $N$ of order $M_n$, but the old part 3 needed $N$ of order $M_n^2$. The new bound closes the gap up to a constant and the logarithm. $M_n$ is large in practice (THM4.md Remark 4.2), so this is where the old bound was weakest. Proof: Lemma 9 in §3, about fifteen lines; checked by exact enumeration (Appendix). |
| C2 | Part 2 gains a mean-square error bound for the inclusion estimates and the bias bound $3(T+1)M_n/N$. THM4.md (R3) had $M_n\sqrt{T(T+1)(M_n-1)}/N$. | Follows from C1. Gives consistency in mean square for the inclusion estimates, which THM4.md had only for the evidence. |
| C3 | THM4.md (R1) is merged into part 2: the bound $V$ is stated first. | $V$ is the sharp bound; $T(M_n-1)/N$ is its corollary. One refinement fewer. |
| C4 | Remark 4.1 of THM4.md becomes part 5. Its rate statement gains the second exponential bound. | The protocol defines Theorem 4 as the consistency of the estimates as $N$ grows. The headline claim should be in the theorem. |
| C5 | New one-sided evidence bounds (R1). The lower-tail bound is exponential in $N/(TM_n)$; THM4.md Remark 4.0 had the Cantelli bound $V/\{V+(1-a)^2\}$. | Follows from the proof of C1. It quantifies how unlikely a large underestimate of the evidence is. |
| C6 | Part 1: "$\mathbb P(\hat Z/20>Z)\le0.05$" is written for a general level $a$. | Same proof; $a=0.05$ is the reported case. |
| C7 | The conventions and idealisations of THM4.md §1.5 and §2 are regrouped as D, S, I. THM4.md (I3) becomes the algorithm property (S1); (I6) is no longer listed. | The protocol asks for every assumption, with its use. The algorithm properties that the proof needs (resampling scheme, independent moves, invariance, recording, scoring) were in Definition 1 but not in the assumption list. (I6) is a scope statement. |
| C8 | Remarks 4.0 and 4.2 of THM4.md are not part of this statement. | They are commentary, and they quote numbers from the 1M engine, which is not covered (§2.5). They can return as remarks in phase 2, with the 1M numbers marked as illustration. |

Unchanged: the two identities of part 1, part 4, the central limit theorem and its covariance, the guarded-run and random-calibration statements.

If the council or the merge prefers no new mathematics in this cycle, C1, C2 and C5 can be dropped together; what remains is THM4.md with C3, C4, C6, C7, C8.

## 2. Assumptions

### 2.1 Exact statements and ledger tags

| ID | Exact statement | Tag |
|---|---|---|
| D1 | **Valid data.** The data are fixed and valid (finite, $n\ge3$, a non-constant response and at least one non-constant predictor; $p$ counts the retained predictors). | uses L-17 |
| D2 | **Finite model space, positive weights.** $\Omega$ is finite; $0<\varpi(S)m(S)<\infty$ and $\pi_0(S)>0$ for every $S\in\Omega$. | NEW |
| S1 | **Exact draws from $\pi_0$.** The $N$ start particles and every independence proposal are produced by the backward sampler of Lemma 0, each from fresh variates. | CHANGES L-13 (see below) |
| S2 | **Multinomial resampling at every stage.** At each stage $t=1,\dots,T$ the evidence factor $N^{-1}\sum_ie^{\Delta_td(X_{t-1}^i)}$ is taken first; then the $N$ ancestors are drawn independently, each equal to $k$ with probability $e^{\Delta_td(X_{t-1}^k)}/\sum_le^{\Delta_td(X_{t-1}^l)}$. There is no resampling after stage $T$. | NEW |
| S3 | **Independent moves.** After resampling, each particle is moved by its own rounds, with variates used by no other operation. Given the resampled states the $N$ moves are independent. | NEW |
| S4 | **Invariant moves.** Each elementary step at temperature $\varphi$ is one of the four kernels of THM4.md §1.2 (Gibbs, uniform swap, neighbour swap on a symmetric graph, independence proposal from $\pi_0$), each reversible with respect to $q_\varphi$. The order of the steps of a round is uniform and is drawn without looking at the state. | NEW |
| S5 | **Recording before the draw.** In each of the four measured rounds the Gibbs step of predictor $j$ records $o_j(\cdot,1)$ at the state it enters, before its draw. $\widehat{\mathrm{PIP}}_{r,j}$ is the mean of the $4N$ recordings of island $r$. | NEW |
| S6 | **Scoring.** Every draw from $\pi_0$ (start or proposal, accepted or not) is offered with its exact score to the run's best-model record. $\widehat{\mathrm{HPM}}$ is the $\succ$-largest model offered. | NEW |
| I1 | **(I1) Exact arithmetic.** Scores, tables, $\bar Z_0$, weights, probabilities, cumulative sums and comparisons are exact. Section 1.1 gives positive definite $H,I+G$ and $2b_0+Q_S>0$, so the scorer succeeds in exact arithmetic. | uses L-11 |
| I2 | **(I2) Ideal random numbers.** Each island reads an iid $U[0,1)$ stream. The streams are independent of the calibration. | CHANGES L-12 (see below) |
| I3 | **Frozen calibration.** Text of L-14 (THM4.md (I4)). | uses L-14 |
| I4 | **Uninterrupted final experiment.** Text of L-15 (THM4.md (I5)). | uses L-15 |
| I5 | **Independent islands.** The $R$ island streams are mutually independent. Used only in the conclusions marked (I5). | NEW |

**Changes to existing rows.**
- CHANGES L-12: delete the sentence "'Independent islands' means that the $R$ streams are independent; it is assumed only where stated." It becomes the new row I5. Reason: it is a separate assumption, used in separate conclusions.
- CHANGES L-13: replace the text by S1. The old row mixed an algorithm property, a code check ("as checked in §1.6") and island independence. The code check belongs to conformance, island independence to I5.

**Rows proposed for removal.**
- L-16 and L-21 (sampler branch): scope statements. A run that enumerates $\Omega$ uses no random numbers; the theorem is about the sampler by its wording. No step of the proof uses them.
- L-18: duplicate of L-14. L-19: duplicate of L-11 and L-12. L-20: duplicate of L-15 plus commentary on the guarded run, which is a conclusion (THM4.md §3.8), not an assumption.

L-01…L-10 are not used.

### 2.2 Credibility

Routes: **F** Fundamental, **L** Literature, **E** Empirical. Literature entries name what the Sonnet verifier should find; none is marked verified. "Recorded" means the exact text is already in `Theory_work/Dept/smcthm/CITATIONS.md` at `7eda85a2`, with status "awaiting the checker". "From memory" means the location is my recollection and must be confirmed.

| ID | Route | Why |
|---|---|---|
| D1 | F | A condition on the data in hand, checked by the engine before any computation. It is not an assumption about anything unobserved. |
| D2 | F | It is the model: $\Omega$ is a set of subsets of $[p]$, the prior is proper and positive, and $m(S)\in(0,\infty)$ is proved from D1 in THM4.md §1.1 (also for rank-deficient $X_S$). $\pi_0>0$ because every block table entry is a positive ratio. D2 is a proved consequence of D1; it is listed because it is exactly what the proof uses. |
| S1 | F | A property of the method by construction, and Lemma 0 proves that the backward sampler draws from $\pi_0$. What remains is that the code is that sampler (§2.3). |
| S2 | L (primary), F | L: Chopin (2004), Theorem 1: "If the selection step consists of multinomial resampling, …" (recorded, C3). Marion, Mathews and Schmidler (2023), algorithm step (ii): "Sample a new set of particles with replacement according to the weights (multinomial resampling)" (recorded, C2). Same in form and strength as S2; the verifier should confirm that in both papers selection happens at every iteration. F: it is a design choice of the method, fixed in the code. |
| S3 | L (primary), F | L: Marion et al. (2023), algorithm step (iii): "Apply $t$ steps of the kernel $K_s$ to each re-sampled particle" (recorded, C2). Chopin (2004), mutation step of the algorithm, pp. 4–5 of the reprint (the verifier should record the sentence that each particle is mutated by its own draw from the kernel). Same form as S3. F: design choice, fixed in the code. |
| S4 | F (primary), L | F: reversibility is proved (Lemma 3 of THM4.md), so nothing is assumed beyond the code being those kernels (§2.3). L, for the form of the condition: Neal (2001), Section 2: transitions $T_j$ that leave $p_j$ invariant, on the geometric path $p_j\propto p_0^{\beta_j}p_n^{1-\beta_j}$, with no requirement that they mix (from memory). Del Moral, Doucet and Jasra (2006), Section 3.3.2: $K_n$ an MCMC kernel of invariant distribution $\pi_n$, with incremental weight $\gamma_n(x_{n-1})/\gamma_{n-1}(x_{n-1})$ (from memory; I recall equations (30)–(31)). Our condition has this form. Marion et al. (2023) AS2 is stronger (it also needs a mixing time, recorded C2); we assume less. |
| S5 | F | A proved identity (Lemma 4 of THM4.md): under S4 the state entering each step of a round started from $\pi$ has law $\pi$, and $\pi(o_j)=\mathrm{PIP}_j$. What remains is the order of two lines of code (§2.3). |
| S6 | F | Bookkeeping by construction; no probability is involved. What remains is the code (§2.3). |
| I1 | F | The standing idealisation of Monte Carlo theory: none of the cited theorems (Chopin 2004; Marion et al. 2023; Neal 2001; Del Moral et al. 2006) models rounding. No implementation satisfies it literally; this is stated in §2.3 and the theorem is a statement about the ideal algorithm. |
| I2 | F | Same status as I1: every cited theorem is stated for iid uniform variates. Supporting literature on the generator, not a substitute for the idealisation: Blackman and Vigna (2021), where xoshiro256\*\* is reported to pass BigCrush (from memory). |
| I3 | F (primary), L | F: a two-phase design enforced by the code: the grid, $N$ and $L$ are fixed objects before the final streams are created (§2.3). L: the fixed, non-adaptive sequence of laws is the setting of Chopin (2004) and Del Moral et al. (2006); Beskos, Jasra, Kantas and Thiery (2016) treat adaptive schemes separately, which is why the freeze is needed (from memory; context only). |
| I4 | F | It defines the experiment the theorem describes. It is not a claim about the engine: THM4.md §3.8 shows that a guarded run that completes equals the uninterrupted run, and transfers the bounds. |
| I5 | F | Part of the ideal random number model: distinct streams are independent. Used only for the factor $1/R$ and the exponent $RN$. |

**On the Empirical route.** No assumption is routed E, so no result is pending. One experiment could support I1, I2 and the code match of S1–S6 together; it is specified in §2.4 and runs only if HQ approves it.

### 2.3 Engine conformance (v3, tag `method-v3.1.1-listpip`)

Paths are relative to `Scripts/SMC_BVS/core`. A bare line range is in `cpp/v3_engine.h`. All lines were read at commit `7100bb3b` for this draft.

| ID | Conforms? | Evidence |
|---|---|---|
| D1 | Yes | `v3_preprocess.R:105–106` (finite, $n\ge3$), `:111–115` (constant columns dropped; no predictor or constant response returns a status, not a fit). |
| D2 | Yes | $K=\min(p,\lfloor n/2\rfloor)$ at `cpp/v3_score.h:40`; normalised prior at `:65–70`; table entries are scored ratios, `cpp/v3_start.h:89–96`. |
| S1 | Yes, given I1 and I2 | Tables and conditionals of Lemma 0: `cpp/v3_start.h:101–150`. Draw: `cpp/v3_start.h:158–176`. Start particles: `:286–292`, with `init_states == nullptr` in the final run (`cpp/v3_core.cpp:446`). Proposals: `:182–186` call the same routine (`:108`). |
| S2 | Yes, given I1 and I2 | Weights `:317`; increment before resampling `:318–322`; resampling at every stage, unconditionally, `:324–327`; inverse-CDF draw with $N$ uniforms `:234–259`. No resampling in the terminal rounds `:343–360`. Fixed grid: `:306–308`. The replacement of $u=0$ at `:251` has probability zero under I2. |
| S3 | Yes, given I2 | `:215–218` moves the particles in turn, each by `one_round` (`:202–214`), each reading the next variates of the island's stream. Shared objects do not feed back: the score cache returns the score of the same model (full model comparison, `cpp/v3_score.h:271–282`); the scratch particle `tmpQ` is overwritten before every use, and where it is not (`:119`, infeasible addition) it is not read (`:130–131`). |
| S4 | Yes, given I1 and I2 | Gibbs `:113–132`; uniform swap `:146–159`; neighbour swap with ratio `cand.size()/back` `:162–180`; independence step `:182–192`. Symmetric graph: `cpp/v3_blocks.h:170–171`. Order by Fisher–Yates from variates only, before any step: `:195–200`, `:203`. |
| S5 | Yes | Recording at `:128`, draw at `:129–131`. Recording is on only in the measured rounds (`:354–356`), the accumulator is zeroed per island (`:350`), and the estimate is the sum over $4N$ (`:364`; four rounds at `v3_run.R:90`). |
| S6 | Yes, given I1 | Start draws and proposals are evaluated with a ledger event (`:291`, `:186`, `:89–101`). A fresh evaluation is offered to the best-model record (`cpp/v3_ledger.h:84–88`, `:112`). A cache hit was offered at its first evaluation, because the cache is created inside the final run (`cpp/v3_core.cpp:407–411`). Order $\succ$: `cpp/v3_util.h:121–126`. Reported model: `v3_run.R:142`. |
| I1 | **No (idealisation)** | The engine uses IEEE double precision in the log domain (`cpp/v3_util.h:67–93`), and the scorer has numerical fallbacks and a failure route (`cpp/v3_score.h:237`). The theorem does not cover rounding. One fact limits the gap but is not a proof: each model's score is a deterministic function of the model (`cpp/v3_score.h:253–254`), so rounding adds no randomness; it perturbs the target and the probabilities. |
| I2 | **No (idealisation)** | xoshiro256\*\* seeded through SplitMix64 (`cpp/v3_util.h:36–61`); uniforms are multiples of $2^{-53}$. Calibration streams are 0–9 and final streams 10–13 of the same seed (`v3_run.R:8–11, 22`; `cpp/v3_core.cpp:444`, `:593–596`); they are independent only in the ideal model. |
| I3 | Yes, given I2 | The frozen object is built by the calibration (`v3_calib.R:185–186`) before the final run is called (`v3_fit.R:150–162`). The final run validates the grid (`v3_run.R:77–82, 227`) and uses it non-adaptively (`:271–272`, `:306–308`). $N$, $L$, $R=4$ and four measured rounds come from the budgets and the frozen tier (`v3_run.R:88–92`; `v3_preprocess.R:24–30`). The final run is made once; nothing is re-run after looking at its output (`v3_fit.R:162–176`). |
| I4 | Guarded | The engine has a time guard (`cpp/v3_runtime.h:21–27`), checked after each bridge stage (`:335–338`), after the local search and after LS0 (`cpp/v3_core.cpp:451, 459, 480`). A run that does not complete delivers no estimate (`v3_run.R:143–149`; `v3_fit.R:84–85`). On completion the run is the uninterrupted run (THM4.md §3.8). The identities of part 1 are for the uninterrupted run; for delivered runs only the one-sided forms of THM4.md §3.8 hold. |
| I5 | Yes, given I2 | One stream per island, `seed_stream(seed, 9 + r)` (`cpp/v3_core.cpp:443–446`). The islands share the engine, the cache and the ledger; none couples the estimates (cache: deterministic scores; recording accumulator reset at `:350`). The streams are distinct seeds of one generator, not jump-separated; their independence is part of I2. |

**Conformance gaps, plainly.** (1) I1 and I2 are not properties of any implementation. (2) The limit $N\to\infty$ of part 5 is not an engine mode: production uses $N=\max(2500,n,p)$ or four times that; parts 1–4 apply at the production $N$. (3) Under I4 the engine delivers the uninterrupted run or nothing. (4) The separately reported list-renormalised inclusion probabilities (`v3_run.R:245–268`) are not covered, as in THM4.md §1.4.

### 2.4 Optional experiment E1 (not required for credibility; runs only if HQ approves)

- **Property.** On data sets small enough for exact enumeration, the v3 final run reproduces the identities of part 1 and respects the bound of part 2 within Monte Carlo error. This tests I1, I2 and the code match of S1–S6 jointly, on the engine itself. THM4.md check 6 tested the mathematics in a separate Python model, not the engine.
- **Grid, fixed in advance.** Three simulated data sets with $n=60$ and $p\in\{12,16,20\}$; one supplied grid with $T=10$ equal steps; production $N=2500$, $R=4$; 500 seeds each (2,000 islands per data set). Exact $Z$, $\mathrm{PIP}_j$, $\mathrm{HPM}$ and $M_n$ by enumeration. No NOTS; under two core-hours on Owls or a laptop.
- **Pass threshold.** With per-seed means as the observations: (i) the $z$-statistic of $\hat Z_r/Z-1$ and of each $(\hat Z_r/Z)\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j$ satisfies $\lvert z\rvert\le3.72$ (51 two-sided tests, family level 1%); (ii) the sample variance of $\hat Z_r/Z$, less three standard errors, is at most $V$; (iii) the frequency of $\widehat{\mathrm{HPM}}\ne\mathrm{HPM}$, less three standard errors, is at most the bound of part 4.
- **Recommendation.** The Fundamental route does not need it. It is the only item that would turn "the engine is the ideal algorithm up to rounding" into a tested statement.

### 2.5 The 1M engine

**Not covered.** This draft makes no claim for the 1M engine (`Scripts/SMC_BVS/engine_v4`, production branch `exp/P1M-engine`). Its documentation says that the island follows `core/cpp/v3_engine.h:269–368` with a fixed grid (`engine_v4/src/island/README.md`, "Algorithm"), but a conformance check would have to cover at least: the label-major round and its claimed equality with the core round; the addressed counter-based uniforms; the recordings stored as $\lfloor o_j2^{63}\rfloor$; the second arithmetic ("class A"); the offer floor, which drops low-scoring models from the store and bears on S6; restarts from checkpoints, which bear on I4; and which of its three inclusion estimators is the one of the theorem. None of this was checked. C8 removes the 1M numbers from the statement.

## 3. Proof sketch

Lemma and equation numbers without a source are those of THM4.md; the proofs there are unchanged. New material is Lemma 9 and its consequences (steps 9–10). Each step lists the assumptions it uses.

**Step 0. The island is the object of Definition 1.** *(D1, D2, S1–S5, I1, I2, I3, I4.)* By I4 every operation of the island is executed. By I3 the grid, $N$ and $L$ are constants (for a random calibration, condition on it, Lemma 1(b)). By I2 and Lemma 1(a), each operation reads uniforms that are iid and independent of everything read before. By I1 each operation then has exactly the stated law: a categorical draw by inverse CDF, a comparison $u<a$, a Fisher–Yates order, and the backward sampler, which draws from $\pi_0$ by Lemma 0 (S1; D2 makes all denominators positive, and D1 gives D2).

**Step 1. Structure (Lemma 2).** *(S1, S2, S3.)* (P1) the start particles are iid $\pi_0$ (S1). (P2) given the past $\mathcal F_{t-1}$, the particles $X_t^1,\dots,X_t^N$ are iid with law $\Phi_t=\sum_kw_k\mathsf K_t(X_{t-1}^k,\cdot)$: the ancestors are iid (S2) and each particle moves with its own variates (S3). At $t=T$ the particle carries its whole terminal path, with $\mathsf K_T$ the law of $L+5$ rounds. (P3) the $N(T+L+5)$ draws from $\pi_0$ of an island are iid $\pi_0$ (S1).

**Step 2. Invariance (Lemma 3) and the recording (Lemma 4).** *(S4, S5, D2.)* Each elementary step is a Gibbs or Metropolis–Hastings kernel with the correct ratio, so it is reversible for $q_\varphi$ (S4; $q_\varphi>0$ by D2; the neighbour swap needs the symmetric graph). A round is a mixture of products of such kernels, so $q_\varphi K_\varphi=q_\varphi$. At $\varphi=1$, start a path of rounds from $\pi$: because the order is drawn without looking at the state and every single step preserves $\pi$ (S4), the state entering the Gibbs-$j$ step has law $\pi$; the recording is made there, before the draw (S5), and $\pi(o_j)=\mathrm{PIP}_j$. Hence the mark $h_j$ (the mean of the four recordings of a path) has stationary mean $\mathrm{PIP}_j$.

**Step 3. Exact values (Lemma 5).** *(S2, S4, I3.)* Scale the weights to $\bar G_t=e^{\Delta_t(d-b)}\in(0,1]$, $b=\max d$, and put $z_t=\prod_{s\le t}\eta_{s-1}(\bar G_s)\in(0,1]$, so that $\hat Z_r/Z=M_nz_T$ (3.1); write $c=1/M_n$. With $Q_tg=\bar G_t\cdot\mathsf K_tg$ and $\Gamma_t=\pi_0Q_1\cdots Q_t$: because the stage-$t$ weight is exactly $q_t/q_{t-1}$ up to a constant (S2, on the fixed grid of I3) and the stage-$t$ round preserves $q_t$ (S4), $\Gamma_T(1)=c$ and $\Gamma_T(h_j)=c\,\mathrm{PIP}_j$. No rate of mixing enters.

**Step 4. Martingale decomposition (Lemma 6).** *(Step 1.)* For a terminal function $g$ put $H_T=g$, $H_{t-1}=Q_tH_t$. Then $z_T\eta_T(g)-\Gamma_T(g)=\sum_{t=0}^TU_t$ with $U_t=z_t(\eta_t-\Phi_t)(H_t)$; given $\mathcal F_{t-1}$, $U_t$ is $z_t/N$ times a sum of $N$ iid centred terms. Also $z_t\Phi_t(H_t)=z_{t-1}\eta_{t-1}(H_{t-1})$ for $t\ge1$, and $z_0\Phi_0(H_0)=\Gamma_T(g)$. If $0\le g\le1$ then $0\le H_t\le1$.

**Step 5. Part 1.** *(Steps 3, 4; I4.)* Expectations of the decomposition with $g=1$ and $g=h_j$ give $\mathbb Ez_T=c$ and $\mathbb E[z_T\widehat{\mathrm{PIP}}_{r,j}]=c\,\mathrm{PIP}_j$. The expectation is over the complete run (I4). Markov's inequality gives the last sentence. Linearity gives the pooled identity for any dependence between islands.

**Step 6. Part 2, evidence.** *(Step 4; I5 for the factor $1/R$.)* With $g=1$ the terms $U_t$ are orthogonal and $N\,\mathbb E[U_t^2\mid\mathcal F_{t-1}]\le m_t-m_t^2$, $m_t=z_t\Phi_t(H_t)$. This gives the recursion (3.3) and $\operatorname{Var}(z_T)\le c(1-c)\{1-(1-1/N)^T\}$. Pooled: Cauchy–Schwarz in general; variances add under I5.

**Step 7. Part 3, bound $\varepsilon_H$ (Lemma 8).** *(Step 4.)* Hoeffding's lemma applied stage by stage to $f=1$ and to $f=h_j-a$, whose values lie in an interval of length one containing zero. Each of the $2R(p+1)$ one-sided events has probability at most $\alpha/\{2R(p+1)\}$. The union bound needs no independence.

**Step 8. Lemma 9 (new: exponential moments).** *(Steps 1, 3, 4.)* Let $h:\mathfrak P\to[0,1]$ be a terminal function, $P:=\Gamma_T(h)/c$, and
$$A_t:=z_t\eta_t(H_t^{h}),\qquad B_t:=z_t\eta_t(H_t^{1-h}),\qquad A_{-1}:=cP,\quad B_{-1}:=c(1-P).$$
Then for all $u,v\ge0$ and $0\le t\le T$,
$$\mathbb E\big[e^{N(uA_t-vB_t)}\mid\mathcal F_{t-1}\big]\le\exp\big\{N\big[(e^u-1)A_{t-1}-(1-e^{-v})B_{t-1}\big]\big\}. \tag{9.1}$$
*Proof.* Write $x=H_t^h$, $y=H_t^{1-h}$. Both are nonnegative and $x+y=H_t^1\le1$ (Step 4), so $(x,y)$ lies in the triangle with vertices $(0,0),(1,0),(0,1)$. Given $\mathcal F_{t-1}$ the particles are iid $\Phi_t$ and $z=z_t\in(0,1]$ is fixed, so the left side is $\{\Phi_t(e^{z(ux-vy)})\}^N$. The function $(x,y)\mapsto e^{z(ux-vy)}$ is convex, so on the triangle it is at most its interpolation from the vertices:
$$e^{z(ux-vy)}\le1+x(e^{zu}-1)-y(1-e^{-zv})\le1+z\big[x(e^u-1)-y(1-e^{-v})\big].$$
The second inequality uses $e^{zu}-1\le z(e^u-1)$ and $1-e^{-zv}\ge z(1-e^{-v})$ for $z\in[0,1]$, again by convexity. Integrate against $\Phi_t$ and use $z_t\Phi_t(H_t^h)=A_{t-1}$, $z_t\Phi_t(H_t^{1-h})=B_{t-1}$ (Step 4) and $1+w\le e^w$. $\square$

*Iteration.* Let $\psi_+(u)=e^u-1$ and $\psi_-(v)=1-e^{-v}$, both increasing. Apply (9.1) for $t=T,T-1,\dots,0$, each time with the coefficients produced by the previous step. With $k=T+1$ and $\psi^{(k)}$ the $k$-fold iterate,
$$\mathbb E\,e^{N(uA_T-vB_T)}\le\exp\big\{Nc\big[P\,\psi_+^{(k)}(u)-(1-P)\,\psi_-^{(k)}(v)\big]\big\}. \tag{9.2}$$
Two elementary bounds: $\psi_+(u)\le u/(1-u/2)$ on $[0,2)$ (equivalent to $e^u\le(2+u)/(2-u)$) and $\psi_-(v)\ge v/(1+v)$ (equivalent to $e^v\ge1+v$). Since $1/\{u/(1-u/2)\}=1/u-1/2$ and $1/\{v/(1+v)\}=1/v+1$, induction gives
$$\psi_+^{(k)}(u)\le\frac{u}{1-ku/2}\quad(0\le u<2/k),\qquad \psi_-^{(k)}(v)\ge\frac{v}{1+kv}\quad(v\ge0). \tag{9.3}$$
For $h\equiv1$: $A_T=z_T$, $B_T=0$, and the last step is trivial because $z_T$ is $\mathcal F_{T-1}$-measurable, so $k=T$:
$$\mathbb E\,e^{Nuz_T}\le\exp\Big\{\frac{Ncu}{1-Tu/2}\Big\},\qquad \mathbb E\,e^{-Nvz_T}\le\exp\Big\{-\frac{Ncv}{1+Tv}\Big\}. \tag{9.4}$$

**Step 9. Consequences of Lemma 9: (R1), (R2), the bound $\varepsilon_B$, and part 2 for the inclusion estimates.** *(Step 8; I5 for the pooled evidence.)*
- *Evidence, upper tail.* By (9.4) and Markov's inequality, $\mathbb P(z_T\ge c(1+\delta))\le\exp\{-Nc[u(1+\delta)-u/(1-Tu/2)]\}$. With $\sigma=Tu/2$ the bracket is $(2/T)[\sigma(1+\delta)-\sigma/(1-\sigma)]$, maximal at $1-\sigma=(1+\delta)^{-1/2}$ with value $(2/T)(\sqrt{1+\delta}-1)^2$.
- *Evidence, lower tail.* $\mathbb P(z_T\le ca)\le\exp\{-Nc[v/(1+Tv)-va]\}$, maximal at $1+Tv=a^{-1/2}$ with value $(1-\sqrt a)^2/T$. Under I5 the same computation for the sum of the $R$ island values gives $RN$ in place of $N$. This is (R1).
- *Inclusion probability.* Let $h=h_j$, so $P=\mathrm{PIP}_j$ (Step 3), and let $a=P+s<1$ (if $a\ge1$ the event below is empty). Since $z_T>0$ and $A_T+B_T=z_T$,
$$\{\widehat{\mathrm{PIP}}_{r,j}>a\}=\{(1-a)A_T-aB_T>0\}.$$
Take $u=\lambda(1-a)$, $v=\lambda a$ with $\lambda=s/(2k)$, so $ku\le1/2$. By (9.2), (9.3), $1/(1-x/2)\le1+x$ for $x\in[0,1]$ and $1/(1+x)\ge1-x$,
$$\log\mathbb P(\widehat{\mathrm{PIP}}_{r,j}>a)\le Nc\big[P(u+ku^2)-(1-P)(v-kv^2)\big]=Nc\big[-\lambda s+k\lambda^2\kappa\big],\qquad \kappa:=P(1-a)^2+(1-P)a^2\le1 .$$
At $\lambda=s/(2k)$ the bracket is at most $-s^2/(4k)$. The lower deviation is the same statement for $1-h_j$. This is (R2).
- *The bound $\varepsilon_B$.* For $0<s\le1$ the two evidence tails are also at most $e^{-Ns^2/(4(T+1)M_n)}$, because $(\sqrt{1+s}-1)^2\ge s^2/(1+\sqrt2)^2$ and $(1-\sqrt{1-s})^2\ge s^2/4$. At $s=\varepsilon_B\le1$ each of the $2R(p+1)$ one-sided events has probability at most $e^{-\ell}=\alpha/\{2R(p+1)\}$. Whether $\varepsilon_\ast$ is $\varepsilon_H$ or $\varepsilon_B$ is fixed in advance, so one union bound gives part 3. The pooled estimates and the median model follow as in THM4.md §3.5.
- *Part 2, inclusion estimates.* Let $\delta=\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j$. Integrating (R2), $\mathbb E\delta^2=\int_0^\infty2s\,\mathbb P(\lvert\delta\rvert>s)\,ds\le\int_0^\infty4s\,e^{-Ns^2/(4(T+1)M_n)}\,ds=8(T+1)M_n/N$; integrating the Hoeffding tail gives $(T+1)M_n^2/N$ (THM4.md §3.5). Part 1 gives $\mathbb E[(\hat Z_r/Z)\delta]=0$, so $\lvert\mathbb E\delta\rvert=\lvert\mathbb E[(1-\hat Z_r/Z)\delta]\rvert\le\sqrt{V\,\mathbb E\delta^2}\le\sqrt{8T(T+1)M_n(M_n-1)}/N\le3(T+1)M_n/N$. For the pooled estimate, the mean of the $\delta$'s has second moment at most the largest $\mathbb E\delta^2$, and its bias is the mean bias.

**Step 10. Part 4.** *(S1 through (P3), S6; I5 for the exponent $RN$.)* The $N(T+L+5)$ draws from $\pi_0$ of an island are iid (P3) and every one is offered to the best-model record (S6), so the probability that none equals $S$ is $\{1-\pi_0(S)\}^{N(T+L+5)}$. Under I5 the islands' events are independent. $\pi_0(S)\ge\pi(S)/M_n$ gives the exponential form. If the $\mathrm{HPM}$ is offered it wins, by the definition of $\succ$ and exact comparison (I1).

**Step 11. Part 5.** *(Parts 3 and 4; Steps 1, 3, 4 for (d); I5 for the pooled limit.)* (a) the tails of part 3, written for a general threshold, are summable in $N$; Borel–Cantelli gives almost sure convergence on any common probability space, and the threshold $x/\sqrt N$ gives the rate. (b) $\{1-\pi_0(\mathrm{HPM})\}^{N(T+L+5)}$ is summable. (c) from (a) and the margin $\min_j\lvert\mathrm{PIP}_j-1/2\rvert>0$. (d) characteristic functions stage by stage, using the conditionally iid structure of Step 1 and the limits $z_t\to\zeta_t$ in probability; THM4.md §3.7, with the cross-check against Chopin (2004), Theorem 1.

**Step 12. Guarded run and random calibration.** *(I3, I4.)* THM4.md §3.8, unchanged.

**Use of each assumption.** D1: 0. D2: 0, 2, and $M_n<\infty$ everywhere. S1: 0, 1, 10. S2: 1, 3. S3: 1. S4: 2, 3. S5: 2. S6: 10. I1: 0, 10. I2: 0. I3: 0, 3, 12. I4: 0, 5, 12. I5: 6, 9, 10, 11. Every assumption is used.

**What would break without each.** Without S2 or S3 the offspring of a stage are not conditionally iid, and Steps 6–9 and 11(d) do not apply as written. Without S4 the stage weights no longer telescope to $Z$ (Step 3). Without S5 the recording need not have mean $\mathrm{PIP}_j$. Without I3 (an adaptive grid in the final run) $T$ and the weights depend on the particles and the identities of part 1 fail in general. Without I4 the identities become one-sided.

## 4. Open points; sources

### 4.1 Open points

- **O1 (new mathematics).** Lemma 9 and its consequences are new in this cycle. The proof is written out in Step 8–9 and was checked by exact enumeration of all histories of small samplers (Appendix): the largest ratio of a left side to its bound over all tested cases was $0.99999$, below one as required. If the merge or the council prefers not to change the mathematics, drop C1, C2 and C5 together.
- **O2 (constants).** The constant 4 in $\varepsilon_B$ is not optimised (the lower evidence tail loses a factor 2 through $\psi_-(v)\ge v/(1+v)$). The order $(T+1)M_n\ell/N$ matches the worst case up to a constant and $\ell$. Whether the prescribed moves on regression targets do better through mixing remains open (THM4.md O3).
- **O3 ($M_n$ is not observable).** As in THM4.md: the run does not supply $M_n$, and it can be very large. The theorem is a statement of consistency and of worst-case error, not a run-time error bar.
- **O4 (idealisations).** I1 and I2 are not met literally by the engine (§2.3). E1 (§2.4) would test them jointly with the code match; it needs HQ approval.
- **O5 (1M engine).** Not covered (§2.5).
- **O6 (other resampling schemes).** The finite-$N$ arguments (Steps 5–10) appear to need only conditionally independent offspring whose laws average to $\Phi_t$, which would include stratified and residual resampling. Not checked and not claimed; the engine uses multinomial resampling.
- **O7 (remarks of THM4.md).** Remarks 4.0 and 4.2 are left out of the statement (C8). Remark 4.0's one-sided bound is superseded for $N>1$ by (R1).
- **O8 (literature locations).** The locations marked "from memory" in §2.2 need the verifier: Neal (2001), Del Moral, Doucet and Jasra (2006), Blackman and Vigna (2021), Beskos et al. (2016). The two recorded sources (Chopin 2004; Marion et al. 2023) have their exact text in the repository but are still "awaiting the checker".

### 4.2 Sources

For the credibility routes (to be read by the verifier; none verified by me in this round):
- N. Chopin (2004), "Central limit theorem for sequential Monte Carlo methods and its application to Bayesian inference", *The Annals of Statistics* 32(6), 2385–2411. DOI 10.1214/009053604000000698. Open: arXiv:math/0508594. Theorem 1 (reprint pp. 7–8); algorithm (pp. 4–5). For S2, S3, I3, and part 5(d).
- J. Marion, J. Mathews and S. C. Schmidler (2023), "Finite-sample complexity of sequential Monte Carlo estimators", *The Annals of Statistics* 51(3), 1357–1375. DOI 10.1214/23-AOS2295. Open: arXiv:1803.09365. Algorithm (p. 3), AS1–AS2 and Theorem 1 (pp. 5–6). For S2, S3, S4.
- R. M. Neal (2001), "Annealed importance sampling", *Statistics and Computing* 11(2), 125–139. DOI 10.1023/A:1008923215028. Open: arXiv:physics/9803008. Section 2. For S4.
- P. Del Moral, A. Doucet and A. Jasra (2006), "Sequential Monte Carlo samplers", *Journal of the Royal Statistical Society: Series B* 68(3), 411–436. DOI 10.1111/j.1467-9868.2006.00553.x. Section 3.3.2. For S4, I3.
- A. Beskos, A. Jasra, N. Kantas and A. Thiery (2016), "On the convergence of adaptive sequential Monte Carlo methods", *The Annals of Applied Probability* 26(2), 1111–1146. DOI 10.1214/15-AAP1113. Open: arXiv:1306.6462. Context for I3.
- D. Blackman and S. Vigna (2021), "Scrambled linear pseudorandom number generators", *ACM Transactions on Mathematical Software* 47(4), Article 36. DOI 10.1145/3460772. Open: arXiv:1805.01407. Context for I2.

Used in the proof (as in THM4.md §6): Hoeffding (1963), DOI 10.1080/01621459.1963.10500830; Boucheron, Lugosi and Massart (2013), Lemma 2.2, DOI 10.1093/acprof:oso/9780199535255.001.0001; van der Vaart (1998), Theorem 2.13 and Lemma 2.8, DOI 10.1017/CBO9780511802256. Lemma 9 uses only convexity and Markov's inequality.

### 4.3 Unreachable sources

I fetched no paper in this round. Two of the sources above may have no open full text; if the verifier cannot reach them, the owner fetches:
- Del Moral, Doucet and Jasra (2006), DOI 10.1111/j.1467-9868.2006.00553.x (I did not find an open copy of the journal version).
- Blackman and Vigna (2021), DOI 10.1145/3460772, only if the arXiv version does not contain the test results.

Neither is needed for a primary route: S4 and I3 are Fundamental first, and I2 is Fundamental.

## Appendix: exact check of Lemma 9 and of (R1), (R2)

Pure Python 3, no packages, about five seconds. It enumerates every history of a sampler with $m$ states, $N$ particles and $T$ stages (multinomial resampling at every stage; identity moves or a reversible Metropolis kernel), with random $\pi_0$, discrepancy, grid and mark $h$. It checks the two identities of part 1 exactly, then prints the largest ratio of a left side to its bound over: (9.2) and (9.4) with the exact iterates, the two tails of (R1), their common form $2e^{-Ns^2/(4(T+1)M_n)}$, and the two tails of (R2). Output: `0.9999892349365658`.

```python
import itertools, math, random
def run(seed, m, N, T, kern):
    rng = random.Random(seed)
    pi0 = [rng.random() + 0.05 for _ in range(m)]; s = sum(pi0); pi0 = [x / s for x in pi0]
    d = [rng.gauss(0, 2.0) for _ in range(m)]; b = max(d)
    grid = sorted([0.0, 1.0] + [rng.random() for _ in range(T - 1)])
    def q(phi):
        g = [pi0[x] * math.exp(phi * d[x]) for x in range(m)]; z = sum(g); return [v / z for v in g]
    pi = q(1.0); M = max(pi[x] / pi0[x] for x in range(m)); c = 1 / M
    h = [rng.random() for _ in range(m)]; h[0] = 0.0; h[-1] = 1.0
    PIP = sum(pi[x] * h[x] for x in range(m))
    def K(phi):                       # identity, or Metropolis with uniform proposals (q_phi-reversible)
        qq = q(phi); Kx = [[0.0] * m for _ in range(m)]
        for x in range(m):
            for y in range(m):
                if y != x and kern == "mh": Kx[x][y] = min(1.0, qq[y] / qq[x]) / m
            Kx[x][x] = 1.0 - sum(Kx[x])
        return Kx
    law = {}                          # exact law of (population, z_t), by enumeration of all histories
    for pop in itertools.product(range(m), repeat=N):
        law[(pop, 1.0)] = math.prod(pi0[x] for x in pop)
    for t in range(1, T + 1):
        dphi = grid[t] - grid[t - 1]; Kt = K(grid[t]); new = {}
        for (pop, z), pr in law.items():
            w = [math.exp(dphi * (d[x] - b)) for x in pop]; sw = sum(w)
            Phi = [sum(w[k] / sw * Kt[pop[k]][y] for k in range(N)) for y in range(m)]
            for npop in itertools.product(range(m), repeat=N):
                p2 = pr * math.prod(Phi[y] for y in npop)
                if p2 > 0: new[(npop, z * sw / N)] = new.get((npop, z * sw / N), 0.0) + p2
        law = new
    E = lambda f: sum(pr * f(pop, z) for (pop, z), pr in law.items())
    A = lambda pop, z: z * sum(h[x] for x in pop) / N
    B = lambda pop, z: z * sum(1 - h[x] for x in pop) / N
    assert abs(E(lambda pop, z: z) - c) < 1e-10 and abs(E(A) - c * PIP) < 1e-10      # part 1
    def it(f, x, k):
        for _ in range(k): x = f(x)
        return x
    up = lambda u: math.exp(u) - 1; dn = lambda v: 1 - math.exp(-v)
    worst = 0.0
    for u in [0.01, 0.05, 0.2, 0.5, 1.0 / T, 1.9 / (T + 1)]:
        for v in [0.05, 0.3, 1.0, 3.0]:
            worst = max(worst, E(lambda pop, z: math.exp(N * u * z)) / math.exp(N * c * it(up, u, T)),
                        E(lambda pop, z: math.exp(-N * v * z)) / math.exp(-N * c * it(dn, v, T)),
                        E(lambda pop, z: math.exp(N * (u * A(pop, z) - v * B(pop, z))))
                        / math.exp(N * c * (PIP * it(up, u, T + 1) - (1 - PIP) * it(dn, v, T + 1))))
    for s in [0.05, 0.1, 0.2, 0.3, 0.5, 0.8, 1.0]:
        P = lambda ev: sum(pr for (pop, z), pr in law.items() if ev(pop, z))
        bb = math.exp(-N * s * s / (4 * (T + 1) * M))
        worst = max(worst,
            P(lambda pop, z: z / c - 1 >= s - 1e-13) / math.exp(-(2 * N / (T * M)) * (math.sqrt(1 + s) - 1) ** 2),
            P(lambda pop, z: z / c - 1 <= -s + 1e-13) / math.exp(-(N / (T * M)) * (1 - math.sqrt(1 - s)) ** 2),
            P(lambda pop, z: abs(z / c - 1) >= s - 1e-13) / (2 * bb),
            P(lambda pop, z: sum(h[x] for x in pop) / N - PIP > s) / bb,
            P(lambda pop, z: sum(h[x] for x in pop) / N - PIP < -s) / bb)
    return worst
cfg = [(2, 1, 1), (2, 2, 1), (2, 1, 3), (2, 3, 2), (3, 2, 2), (2, 2, 3), (3, 3, 1), (2, 4, 2), (2, 2, 4)]
print(max(run(seed, m, N, T, kern) for seed in range(1, 26) for (m, N, T) in cfg for kern in ["id", "mh"]))
```

The check covers the inequalities, not the engine, and its samplers are far smaller than any real run. In the script the mark is read on the final population, which corresponds to a terminal path of length zero; the lemma does not depend on the form of the terminal kernel.
