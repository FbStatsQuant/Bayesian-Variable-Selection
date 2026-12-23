# Theorem 4, phase 1, round 1: MERGED (Prover-F4, from DRAFT_F and DRAFT_A)

## Merge notes

**Choice.** A unified version. The two drafts agree on the core: THM4.md parts 1–4 are kept, the $N\to\infty$ statement moves into the theorem, the 1M engine and the numerical remarks stay out, and no assumption needs an experiment.

**From A4.**
- The self-contained setting (explicit $\gamma_0$, $d$, $q_\varphi$, $M_n$).
- The range $0<\hat Z/Z\le M_n$ and the lower-tail bound $(M_n-1)/(M_n-a)$ inside the theorem.
- The pooled evidence tail for independent islands, with $RN$ in the exponent.
- The guarded-delivery paragraph written out in the statement.
- The minimal ledger: rows L-11…L-15 and L-17 are used with their text unchanged.
- Chopin (2004) Lemma A.3 as a second location for the verifier.
- Several code locations (`v3_setup.R`, `cpp_setup`, the scorer).

**From F4.**
- The second simultaneous bound of part 3, of order $\sqrt{M_n}$ instead of $M_n$, with its proof (Lemma 9) and exact check.
- Its consequences: mean-square error and bias of the inclusion estimates, and exponential one-sided evidence tails.
- Separate ledger rows for the algorithm properties the brief lists one by one.
- The conformance details on shared engine state and on the single final run.

**Conflicts and resolutions.**

| Conflict | Resolution |
|---|---|
| F4 changed L-12 and L-13 and added a row for independent islands; A4 used both rows unchanged. | A4's version. The text of L-12 already says that island independence "is assumed only where stated", and L-13 already states the sampler. No row changes, so nothing is marked REVISIT. |
| F4 added a row for the finite model space; A4 derived it from L-17. | A4's version. It is a proved consequence of valid data (THM4.md §1.1), shown in §2 as derived, with no row. |
| New algorithm rows: F4 five, A4 three (two of them combined pairs). | Five rows. The brief lists multinomial resampling, independent moves and invariant moves as separate assumptions, and their routes and uses differ. |
| Removal of L-16, L-18…L-21: F4 "remove", A4 "CHANGES to a pointer or scope note". | One proposal: remove all five, with the reason per row. The scope note and the guarded-delivery consequence live in the theorem file, not in the ledger. |
| Literature: F4 listed six sources, four from memory; A4 listed one. | Two sources, both with exact locations already quoted in the repository. The from-memory sources are dropped as routes. |
| Experiment: F4 specified an optional engine experiment; A4 none. | No assumption depends on it. It moves to open points as optional (O4). |
| Labels: F4 renumbered the idealisations. | THM4.md's labels (I1)–(I5) are kept, because the ledger rows quote them. |

**New mathematics kept.** All three items can be sketched soundly (§3): F4's bound (Lemma 9, full short proof, exact check in the Appendix), A4's pooled tail (the island moment generating functions multiply), and the almost-sure statement (Borel–Cantelli, already Remark 4.1(b) of THM4.md).

## 1. Statement

### 1.1 Setting

Fix a finite data matrix and response with $n\ge3$, a non-constant response and $p\ge1$ retained non-constant predictors. Let $K=\min(p,\lfloor n/2\rfloor)$ and $\Omega=\{S\subseteq[p]:\lvert S\rvert\le K\}$. On $\Omega$ let $m(S)>0$ be the method's marginal likelihood and $\varpi(S)>0$ its normalised size prior (formulas: THM4.md §1.1, unchanged). The exact quantities are
$$Z=\sum_{S\in\Omega}\varpi(S)m(S),\qquad \pi(S)=\Pi(S\mid D_n)=\frac{\varpi(S)m(S)}{Z},\qquad \mathrm{PIP}_j=\sum_{S\ni j}\pi(S),$$
$\mathrm{MPM}=\{j:\mathrm{PIP}_j>1/2\}$, and $\mathrm{HPM}$, the model that maximises $\pi$ (ties: smaller size, then lexicographic order; the resulting total order is $\succ$).

For the method's block partition $(C_b)$ of $[p]$ put $r(U)=m(U)/m(\emptyset)$,
$$\gamma_0(S)=\varpi(S)\prod_br(S\cap C_b),\qquad \bar Z_0=\sum_{S\in\Omega}\gamma_0(S),\qquad \pi_0=\gamma_0/\bar Z_0,\qquad d(S)=\log r(S)-\sum_b\log r(S\cap C_b),$$
and $q_\varphi\propto\gamma_0e^{\varphi d}$ for $\varphi\in[0,1]$. Then $q_0=\pi_0$, $q_1=\pi$, $Z=m(\emptyset)\bar Z_0\,\pi_0(e^d)$, and
$$M_n:=\max_{S\in\Omega}\frac{\pi(S)}{\pi_0(S)}=\frac{e^{\max d}}{\pi_0(e^d)}\in[1,\infty).$$
$M_n$ is the largest factor by which the start law under-weights a model. $\mu(f)$ is the mean of $f$ under $\mu$.

**The sampler.** A frozen calibration is a grid $0=\xi_0<\dots<\xi_T=1$ with $T\ge1$, and integers $N\ge1$, $L\ge0$. There are $R\ge1$ islands. Each island:
1. starts with $N$ draws from $\pi_0$ and the evidence value $m(\emptyset)\bar Z_0$;
2. at stage $t=1,\dots,T$ multiplies its evidence by the mean of the weights $G_t=e^{(\xi_t-\xi_{t-1})d}$ over its particles, resamples multinomially with these weights, and moves each resampled particle by one round at temperature $\xi_t$;
3. then makes $L$ burn-in rounds and four measured rounds at temperature one, with no resampling.

A round applies, in a fresh uniformly random order that does not depend on the state, one Gibbs step per predictor, one uniform swap, $B$ neighbour swaps on the method's graph and one independence proposal from $\pi_0$ (kernels: THM4.md §1.2, unchanged). For each particle $h_j$ is the mean of the four conditional inclusion probabilities recorded just before its Gibbs-$j$ draws in the measured rounds.

**Reported.** Island $r$ reports $\hat Z_r$ and $\widehat{\mathrm{PIP}}_{r,j}$, the mean of $h_j$ over its particles. The run reports the equal averages $\hat Z$ and $\widehat{\mathrm{PIP}}_j$ over the islands, $\widehat{\mathrm{MPM}}=\{j:\widehat{\mathrm{PIP}}_j>1/2\}$, and $\widehat{\mathrm{HPM}}$, the $\succ$-largest scored model. Write $W_r=\hat Z_r/Z$ and $W=\hat Z/Z$, and $W_\ast$ for either.

### 1.2 Theorem

**Theorem 4 (the SMC estimates are consistent as $N$ grows, with explicit Monte Carlo error).** Assume valid data (D), the idealisations (I1)–(I5) and the algorithm properties (S1)–(S5) of §2. Probabilities refer to the random numbers of the final run, at fixed data and calibration. Unless independence is stated, the island streams may have any dependence. For all $R,N\ge1$:

1. **Unbiased evidence.** $\mathbb EW_r=\mathbb EW=1$ and $\mathbb E\big[W_r\,\widehat{\mathrm{PIP}}_{r,j}\big]=\mathrm{PIP}_j$ for every $r$ and $j$. Hence $\mathbb P(a\hat Z>Z)\le a$ for every $a\in(0,1)$; the run reports the case $a=0.05$. Also $0<W_\ast\le M_n$.

2. **Evidence error.** Let $V:=(M_n-1)\{1-(1-1/N)^T\}\le(M_n-1)\min\{1,T/N\}$. Then
$$\operatorname{Var}(W_r)\le V,\qquad \operatorname{Var}(W)\le V,\qquad\text{and for independent islands}\quad \operatorname{Var}(W)\le V/R .$$
For every $v>0$, $\delta>0$ and $a\in(0,1)$,
$$\mathbb P(\lvert W_r-1\rvert\ge M_nv)\le2e^{-2Nv^2/T},\qquad \mathbb P(W_r\ge1+\delta)\le\exp\Big\{-\frac{2N}{TM_n}\big(\sqrt{1+\delta}-1\big)^2\Big\},\qquad \mathbb P(W_r\le a)\le\exp\Big\{-\frac{N}{TM_n}\big(1-\sqrt a\big)^2\Big\}.$$
For independent islands the three bounds hold for $W$ with $RN$ in place of $N$. With any dependence, $\mathbb P(W_\ast\le a)\le(M_n-1)/(M_n-a)$.

3. **All estimates at once.** Let $\alpha\in(0,1)$, $\ell:=\log\{2R(p+1)/\alpha\}$,
$$\varepsilon_H:=M_n\sqrt{\frac{(T+1)\ell}{2N}},\qquad \varepsilon_B:=2\sqrt{\frac{(T+1)M_n\ell}{N}},$$
and $\varepsilon_\ast:=\min\{\varepsilon_H,\varepsilon_B\}$ if $\varepsilon_B\le1$, $\varepsilon_\ast:=\varepsilon_H$ otherwise. With probability at least $1-\alpha$, all the errors $\lvert W_r-1\rvert$, $\lvert W-1\rvert$, $\lvert\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j\rvert$ and $\lvert\widehat{\mathrm{PIP}}_j-\mathrm{PIP}_j\rvert$ are at most $\varepsilon_\ast$. On this event $\widehat{\mathrm{MPM}}=\mathrm{MPM}$ if $\varepsilon_\ast<\min_j\lvert\mathrm{PIP}_j-1/2\rvert$. For each island and for the pooled estimate, with $E_2:=(T+1)\min\{M_n^2,8M_n\}/N$,
$$\mathbb E\big(\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j\big)^2\le E_2,\qquad \big\lvert\mathbb E\,\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j\big\rvert\le\min\big\{\tfrac12\sqrt V,\ \sqrt{V E_2}\big\}\le\frac{3(T+1)M_n}{N}.$$

4. **Best model.** Put $D=N(T+L+5)$. For every $S\in\Omega$, $\mathbb P(S\text{ is not scored})\le\{1-\pi_0(S)\}^{D}$, and for independent islands
$$\mathbb P(S\text{ is not scored})\le\{1-\pi_0(S)\}^{RD}\le\exp\{-RD\,\pi(S)/M_n\}.$$
If the $\mathrm{HPM}$ is scored then $\widehat{\mathrm{HPM}}=\mathrm{HPM}$, also when several models have the same posterior mass. So these bounds with $S=\mathrm{HPM}$ bound $\mathbb P(\widehat{\mathrm{HPM}}\ne\mathrm{HPM})$.

5. **Consistency as $N\to\infty$.** Fix the data, the blocks, the grid, $L$ and $R$, and let the runs for $N=1,2,\dots$ be defined on one probability space in any way.
   - (a) $W\to1$ and $\max_j\lvert\widehat{\mathrm{PIP}}_j-\mathrm{PIP}_j\rvert\to0$ almost surely, and so do the island errors. All these errors are $O_P(N^{-1/2})$: for every $x>0$ and every $N$ the probability that any of them exceeds $x/\sqrt N$ is at most $2R(p+1)\exp\{-2x^2/(M_n^2(T+1))\}$, and also at most $2R(p+1)\exp\{-x^2/(4(T+1)M_n)\}$ when $x\le\sqrt N$.
   - (b) Almost surely $\widehat{\mathrm{HPM}}=\mathrm{HPM}$ for all large $N$.
   - (c) If no $\mathrm{PIP}_j$ equals $1/2$, almost surely $\widehat{\mathrm{MPM}}=\mathrm{MPM}$ for all large $N$.
   - (d) For each island, $\sqrt N\big(W_r-1,\ \widehat{\mathrm{PIP}}_{r,1}-\mathrm{PIP}_1,\dots,\widehat{\mathrm{PIP}}_{r,p}-\mathrm{PIP}_p\big)\Rightarrow\mathcal N_{p+1}(0,\Sigma)$, with $\Sigma$ as in §3, possibly singular. For independent islands the pooled vector has limit $\mathcal N_{p+1}(0,\Sigma/R)$.

**Random calibration.** If the calibration is random and independent of the final streams, parts 1–5 hold conditionally on it.

**Guarded delivery.** The engine's final call has a time guard. Couple it to the uninterrupted run through the same inputs and streams, and let $C$ be the event that it returns with completed status. On $C$ the two runs deliver the same output. So every probability bound above for an error event bounds the joint probability of delivery and that error. With delivered quantities counted as zero off $C$: $\mathbb E[\mathbf 1_CW_\ast]\le1$, $\mathbb E[\mathbf 1_CW_r\widehat{\mathrm{PIP}}_{r,j}]\le\mathrm{PIP}_j$ and $\mathbb E[\mathbf 1_C(W_\ast-1)^2]\le V$ ($V/R$ for the pooled estimate with independent islands). Nothing is claimed conditionally on completion.

**Worst case.** $V$ cannot be improved for given $M_n,N,T$ over finite targets with arbitrary invariant moves, and at $T=1$ there are positive weights with the given $M_n$ for which $\mathbb P(W_r\le a)\ge1-N(1-a)/(M_n-a)$. So a number of particles of order $M_n$ is needed in the worst case, and by part 3 a number of order $(T+1)M_n\ell$ is enough. $M_n$ can be very large and the run does not supply it.

**Scope.** The theorem concerns the primary estimates of the v3 sampler. A run that enumerates $\Omega$, the list-renormalised inclusion probabilities and the 1M engine are outside the claim.

### 1.3 Changes from THM4.md (7eda85a2), with reasons

| # | Change | From | Reason |
|---|---|---|---|
| C1 | Part 3 gains the bound $\varepsilon_B$. The old bound $M_n\varepsilon$ is $\varepsilon_H$ and is kept; $\varepsilon_B<\varepsilon_H$ exactly when $M_n>8$. | F4 | Sharpness. Part 2 gives a standard deviation of order $\sqrt{TM_n/N}$ and the worst case needs $N$ of order $M_n$, but the old part 3 needed $N$ of order $M_n^2$. $M_n$ is large in practice, so this is where the old bound was weakest. |
| C2 | Part 3 gains the mean-square error bound $E_2$; the bias bound becomes $3(T+1)M_n/N$ (was $M_n\sqrt{T(T+1)(M_n-1)}/N$). | F4 | Follows from C1. Consistency in mean square for the inclusion estimates. |
| C3 | Part 2 gains the two one-sided evidence tails with $M_n$ in the exponent. | F4 | Same proof as C1. The lower tail is exponential in $N/(TM_n)$; THM4.md had only the Cantelli bound $V/\{V+(1-a)^2\}$ for $N>1$. |
| C4 | Part 2 gains the pooled tails for independent islands, with $RN$ in the exponent. | A4 | Same moment generating function bound; shows what independent islands buy for the evidence. |
| C5 | Remark 4.1 becomes part 5; its rate statement gains the second exponential bound. | both | The protocol defines Theorem 4 as consistency as $N$ grows. |
| C6 | Refinements (R1), (R2), (R3) of THM4.md are merged into parts 2 and 3; $V$ is stated first. | both | $V$ is the sharp bound and $T(M_n-1)/N$ its corollary. No separate refinement list. |
| C7 | The range $0<W_\ast\le M_n$ and the bound $(M_n-1)/(M_n-a)$ move from Remark 4.0 into parts 1 and 2. | A4 | They are mathematical statements used to read the evidence estimate. |
| C8 | "$\mathbb P(\hat Z/20>Z)\le0.05$" is written for a general level $a$. | F4 | Same proof; $a=0.05$ is the reported case. |
| C9 | The guarded-delivery and random-calibration statements of THM4.md §3.8 are written in the statement. | A4 | Readable on its own. The content is unchanged. |
| C10 | The numerical examples, the comparisons of stored runs and the growing-data example of Remarks 4.0 and 4.2 are omitted. | both | None supplies a premise for the theorem, and two of them quote the 1M engine, which is not covered. |
| C11 | The assumptions are listed explicitly, with five new ledger rows for algorithm properties and five rows removed (§2.3). | both | The protocol asks for every assumption and its use. The properties were in Definition 1 of THM4.md but not in its assumption list. |

Unchanged: the identities of part 1, the variance bound, the bound $\varepsilon_H$, part 4, the central limit theorem and its covariance.

C1, C2 and C3 rest on one new lemma. If the council does not accept it, they can be dropped together and the rest stands.

## 2. Assumptions

Labels (I1)–(I5) are those of THM4.md §1.5, so that the ledger rows keep their text. (D) is valid data. (S1)–(S5) are new rows.

### 2.1 Assumptions, tags and credibility routes

Routes: **F** Fundamental, **L** Literature, **E** Empirical. No assumption is routed E. Literature items are listed in §2.4 and are not marked verified.

| Label | Tag | Statement (exact text in §2.3 for new rows) | Route | Why |
|---|---|---|---|---|
| D | uses L-17 | Valid data. | F | A condition on the data in hand, checked by the engine before any computation. |
| (derived) | no row | Finite model space with positive weights: $\Omega$ finite, $0<\varpi m<\infty$, $\pi_0>0$, hence $M_n<\infty$. | F | Proved from D in THM4.md §1.1, also for collinear columns. It is exactly what the proof uses of the data. |
| I1 | uses L-11 | Exact arithmetic. | F | The arithmetic of the ideal sampler; the standing idealisation of Monte Carlo theory. Not met literally by any implementation (§2.2). |
| I2 | uses L-12 | Ideal random numbers; streams independent of the calibration; independent islands only where stated. | F | The randomisation law that defines the experiment. Island independence is used only for the factor $1/R$, the exponent $RN$, the product bound of part 4 and the pooled limit. |
| I3 | uses L-13 | Exact block sampling for starts and proposals. | F | By construction, and Lemma 0 proves that the backward sampler draws from $\pi_0$. |
| I4 | uses L-14 | Frozen calibration. | F | The design of the final experiment: grid, $N$ and $L$ are fixed objects before the final streams exist. |
| I5 | uses L-15 | Uninterrupted final experiment. | F | It defines the sample space of the identities and moments. The guarded engine run is handled by the coupling, as a conclusion. |
| S1 | NEW | Multinomial resampling at every stage. | L, and F | L: Chopin (2004), Theorem 1; Marion et al. (2023), algorithm step (ii) (§2.4). F: a design choice of the method, fixed in the code. Either suffices. |
| S2 | NEW | Independent moves. | F, and L | F: by construction from fresh variates (I2). L, same form: Marion et al. (2023), algorithm step (iii) (§2.4). |
| S3 | NEW | Invariant moves, order drawn without looking at the state. | F | Proved (Lemma 3 of THM4.md). Invariance of the whole round would not be enough: the recording needs every single step to preserve $\pi$. Published conditions of this kind are stronger (Marion et al. 2023, AS2, also needs a mixing time); we assume less. |
| S4 | NEW | Recording before the draw. | F | A proved identity (Lemma 4 of THM4.md). |
| S5 | NEW | Scoring of every draw from $\pi_0$. | F | The definition of the reported best model. No probability is involved. |

**The brief's list.** Exact arithmetic I1; ideal random numbers I2; uninterrupted run I5; frozen calibration I4; multinomial resampling S1; independent moves S2; invariant moves S3; finite model space derived from D; independent islands in I2. Added because the proof needs them: D, I3, S4, S5. Dropped: the sampler-branch rows L-16 and L-21, which no step uses.

### 2.2 Engine conformance (v3, tag `method-v3.1.1-listpip`, commit `7100bb3b`)

Paths are relative to `Scripts/SMC_BVS/core`. A bare line range is in `cpp/v3_engine.h`. A match "given I1, I2" is an identity of algorithms under the idealisations.

| Label | Conforms? | Evidence |
|---|---|---|
| D | Yes | `v3_preprocess.R:97–125`: shape, finiteness and $n\ge3$ (`:105–106`), constant columns dropped and status returned for no predictor or a constant response (`:111–115`). Cap $K$ at `cpp/v3_score.h:40`; normalised prior `:65–70`; score `:145–159, 175–187, 203–237`. |
| I1 | **No (idealisation)** | Floating-point solves and a numerical-failure route (`cpp/v3_score.h:203–237`); rounded cumulative probabilities (`cpp/v3_start.h:21–31`); floating-point elementary functions (`cpp/v3_util.h:67–93`); log evidence accumulated in doubles (`:317–324`). One fact limits the gap but proves nothing: a model's score is a deterministic function of the model (`cpp/v3_score.h:253–254`), so rounding adds no randomness. |
| I2 | **No (idealisation)** | xoshiro256\*\* seeded through SplitMix64, 53-bit uniforms (`cpp/v3_util.h:31–61`). One serial generator per island (`:20–23`, `cpp/v3_core.cpp:443–449`). Calibration streams 0–9 and final streams 10–13 come from the same seed (`v3_run.R:7–23`; `cpp/v3_core.cpp:593–596`). This is stream separation; independence of the uniforms, of the calibration and of the islands is the ideal law. |
| I3 | Yes, given I1, I2 | Feasible block subsets scored: `cpp/v3_start.h:76–98`. Profiles, convolutions, normaliser and conditionals of Lemma 0: `:101–150`. Draw: `:158–176`. The final run passes no initial states (`cpp/v3_core.cpp:443–446`), so starts are drawn (`:286–292`); proposals use the same routine (`:107–108, 182–191`); evidence starts at $m(\emptyset)\bar Z_0$ (`:299`). |
| I4 | Yes, given I2 | Blocks, tables and graph are built from the data (`v3_setup.R:66–76`; `cpp/v3_core.cpp:272–302`). Calibration runs before the final call (`v3_fit.R:149–162`; frozen object at `v3_calib.R:185–186`). The final run validates the grid and installs the settings (`v3_run.R:77–92, 224–230`) and runs without adaptation (`:268–273, 303–322`). It is made once; nothing is re-run after its output is seen (`v3_fit.R:162–176`). Production has $R=4$, four measured rounds and $N$ set by the tier; the theorem varies $N$ in the ideal algorithm. |
| I5 | Guarded | The engine can stop: memory preflight before launch (`v3_fit.R:115–117, 144–162`); time guard (`cpp/v3_runtime.h:18–27`) checked after each bridge stage (`:335–338`) and after the two searches (`cpp/v3_core.cpp:451–459, 465–484`); numerical exception (`:483–484`), impossible under I1. A stopped run delivers no primary estimate (`v3_run.R:108–114, 141–149`). On completion it is the uninterrupted run. |
| S1 | Yes, given I1, I2 | Weights `:317`; increment before resampling `:318–322`; one inverse-CDF draw per slot at every stage, with no ESS trigger, `:324–327`, `:234–259`. No resampling in the terminal rounds (`:343–360`). The replacement of $u=0$ at `:251` has probability zero under I2. |
| S2 | Yes, given I2 | Slot-local rounds, each reading the next variates of the island stream (`:193–218`, `:343–365`). A resampled copy and its sibling receive different variates. Shared objects do not feed back: the cache resolves model identity by full comparison (`cpp/v3_score.h:255–291`); the scratch particle is overwritten before every use, and where it is not (infeasible addition, `:119`) it is not read (`:130–131`); the recording accumulator is reset per island (`:350`). |
| S3 | Yes, given I1, I2 | Symmetric graph: `cpp/v3_blocks.h:149–173` (both directions at `:170`). Capped Gibbs `:113–132`; uniform swap `:146–159`; neighbour swap with ratio `cand.size()/back` `:162–180`; independence ratio `:182–192`; Fisher–Yates order from variates only, before any step, `:195–200`, `:203`. |
| S4 | Yes | Recording at `:128`, draw at `:129–131`; recording on only in the measured rounds (`:354–356`); estimate `:364`. Four rounds, island averages and the strict threshold: `v3_run.R:88–92, 150–163`. |
| S5 | Yes, given I1 | Starts and proposals are scored before acceptance (`:87–108, 182–191, 286–292`). The run has its own ledger and cache (`cpp/v3_core.cpp:407–411`), so a cache hit was offered at its first evaluation. Running best and tie order: `cpp/v3_ledger.h:84–100, 104–113`; `cpp/v3_util.h:116–126`. Export: `v3_run.R:141–149`. |

**Gaps, plainly.** (1) I1 and I2 are not properties of any implementation; the theorem is about the ideal algorithm. (2) The limit $N\to\infty$ is not an engine mode; parts 1–4 apply at the production $N$. (3) The engine delivers the uninterrupted run or nothing; the identities of part 1 hold for the uninterrupted run and only one-sidedly for delivered runs.

**1M engine: not covered.** No claim is made for `Scripts/SMC_BVS/engine_v4`. Its documentation says the island follows `core/cpp/v3_engine.h:269–368` (`engine_v4/src/island/README.md`), but a check would have to cover at least its label-major round, its addressed uniforms, its recordings stored as $\lfloor o_j2^{63}\rfloor$, its second arithmetic, its offer floor (which bears on S5), its restarts (which bear on I5) and which of its three inclusion estimators is the one of the theorem. None of this was checked.

### 2.3 Ledger proposal (one list; the judge rules)

| Row | Tag | Proposed exact text | Reason |
|---|---|---|---|
| L-11 | uses | unchanged | (I1). |
| L-12 | uses | unchanged | (I2), including independent islands "only where stated". |
| L-13 | uses | unchanged | (I3). |
| L-14 | uses | unchanged | (I4). |
| L-15 | uses | unchanged | (I5). |
| L-17 | uses | unchanged | (D). |
| L-16 | REMOVE | none | Scope statement: an enumerating run uses no random numbers. No step of the proof uses it. The scope sentence stays in the theorem file. |
| L-18 | REMOVE | none | Duplicate of L-14. |
| L-19 | REMOVE | none | Duplicate of L-11 and L-12. |
| L-20 | REMOVE | none | Duplicate of L-15, plus the guarded-delivery statement, which is a conclusion of the coupling and stays in the theorem file. |
| L-21 | REMOVE | none | Duplicate of L-16. |
| new (S1) | NEW | **(S1) Multinomial resampling at every stage.** After each reweighting, at every stage $t=1,\dots,T$ including the last, the $N$ ancestors are drawn independently with replacement, each equal to $k$ with probability $G_t(X_{t-1}^k)/\sum_lG_t(X_{t-1}^l)$. The evidence factor of the stage is taken before the draw. There is no resampling after stage $T$. | Listed in the brief. Used for the conditionally iid offspring (variance, tails, central limit theorem). |
| new (S2) | NEW | **(S2) Independent moves.** Given the ancestors and the previous population, each slot is moved with fresh variates, by a kernel that depends only on that slot's own state and on the frozen settings. | Listed in the brief. Used with S1 for the conditionally iid offspring. |
| new (S3) | NEW | **(S3) Invariant moves.** Every elementary step at temperature $\varphi$ (Gibbs, uniform swap, neighbour swap on a symmetric graph, independence proposal from $\pi_0$) leaves $q_\varphi$ invariant. The order of the steps of a round is uniform and is drawn without looking at the state. | Listed in the brief. Used to carry $q_{\xi_t}$ through the stages and to identify the law of the state at a measured step. |
| new (S4) | NEW | **(S4) Recording before the draw.** In each of the four measured rounds, the Gibbs step of predictor $j$ records the conditional inclusion probability $o_j(\cdot,1)$ at the state it enters, before its draw. $\widehat{\mathrm{PIP}}_{r,j}$ is the mean of the $4N$ recordings of island $r$. | Needed for the inclusion estimates; not in the THM4.md assumption list. |
| new (S5) | NEW | **(S5) Scoring.** Every start draw and every independence proposal enters the scored set, also when the proposal is rejected or its score is reused. $\widehat{\mathrm{HPM}}$ is the $\succ$-largest scored model. | Needed for part 4 only. |

No row L-01…L-10 is used. If the judge prefers fewer rows, S1 with S2 and S3 with S4 can be combined without loss, as in A4's draft.

### 2.4 Literature items for the Sonnet verifier (nothing is marked verified)

Both sources are open, and their exact text is already quoted in `Theory_work/Dept/smcthm/CITATIONS.md` at `7eda85a2` (entries C3 and C2, status there "awaiting the checker").

| # | Reference | Location | What to confirm | For |
|---|---|---|---|---|
| Lit-1 | N. Chopin (2004), "Central limit theorem for sequential Monte Carlo methods and its application to Bayesian inference", *The Annals of Statistics* 32(6), 2385–2411. DOI 10.1214/009053604000000698. Open: arXiv:math/0508594 (IMS reprint; page numbers are the reprint's). | Theorem 1, pp. 7–8. Selection step in the algorithm of §2.1, pp. 4–5. Lemma A.3, p. 19. | (a) Theorem 1 opens with "If the selection step consists of multinomial resampling". (b) Selection is applied at every iteration, with all offspring drawn independently with replacement from the weighted population. (c) Lemma A.3 states the condition on the independent weighted offspring used in the proof. (d) Form and strength against S1: we expect the same. | S1 |
| Lit-2 | J. Marion, J. Mathews and S. C. Schmidler (2023), "Finite-sample complexity of sequential Monte Carlo estimators", *The Annals of Statistics* 51(3), 1357–1375. DOI 10.1214/23-AOS2295. Open: arXiv:1803.09365 (v3). | Algorithm, p. 3, steps (ii) and (iii). Assumption AS2, p. 5. | (a) Step (ii): "Sample a new set of particles with replacement according to the weights (multinomial resampling)". (b) Step (iii): "Apply $t$ steps of the kernel $K_s$ to each re-sampled particle", each particle moved on its own. (c) AS2 asks for a limiting distribution with a mixing time, which is stronger than S3. (d) Form and strength against S1 and S2: we expect the same. | S1, S2; comparison for S3 |

Lit-1 also serves as a cross-check of part 5(d), as in THM4.md §3.7; that use is not a credibility route. Lemma A.3 was named by A4; I have not read it.

## 3. Proof sketch

Lemma and equation numbers without a source are those of THM4.md; those proofs are unchanged. New material: Lemma 9 and its consequences (Steps 8–9, from F4) and the pooled tail (Step 7, from A4). Each step lists the assumptions it uses.

**Step 0. The run is the ideal sampler.** *(D, I1, I2, I3, I4, I5, S1–S4.)* By D, $I+G$ and $I+(n+1)G$ are positive definite and the residual term of the score is a minimum of nonnegative quadratics plus $2b_0>0$, so every $m(S)$ is positive and finite; $\Omega$ is finite, $\pi_0>0$ and $M_n<\infty$. By I5 every operation of the island is executed. By I4 the grid, $N$ and $L$ are constants; for a random calibration, condition on it. By I2 the next unread uniform after any operation is fresh: sum over the possible stopping indices (Lemma 1(a)). By I1 each operation then has exactly its stated law. In particular the backward sampler draws from $\pi_0$ (I3, Lemma 0): $F_b(k)$ sums the block products at total size $k$, the normaliser is $\bar Z_0$, and the product of the three conditional probabilities telescopes to $\pi_0(S)$.

**Step 1. Structure (Lemma 2).** *(I3, S1, S2.)* (P1) the start particles are iid $\pi_0$. (P2) given the past $\mathcal F_{t-1}$, the stage-$t$ particles are iid with law $\Phi_t(f)=\eta_{t-1}(Q_tf)/\eta_{t-1}(g_t)$: the ancestors are iid (S1), and the ancestor and path kernels factor by slot (S2), also when the terminal rounds of different particles are interleaved. At $t=T$ the particle is its whole terminal path. (P3) the $D$ draws from $\pi_0$ of an island are iid $\pi_0$.

**Step 2. Invariance (Lemma 3) and the recording (Lemma 4).** *(S3, S4.)* Gibbs samples from the conditional law of the pair of models that differ in $j$. The uniform swap has a symmetric proposal. The neighbour swap has proposal ratio $\lvert N(j)\setminus S\rvert/\lvert N(l)\setminus S'\rvert$, with a positive reverse count because the graph is symmetric. The independence proposal has ratio $e^{\varphi[d(S')-d(S)]}$. Each accepted flow is the minimum of the two directed flows, so each step is reversible for $q_\varphi$, and any order preserves it. At temperature one, condition on the order, which is drawn without looking at the state: from a stationary start the state entering each step has law $\pi$. The recording is made there, before the draw (S4), and summing the conditional inclusion probabilities over the Gibbs pairs gives $\pi(o_j)=\mathrm{PIP}_j$. So a terminal path from a stationary parent has $\mathbb Eh_j=\mathrm{PIP}_j$, with no independence between its four recordings.

**Step 3. Exact values (Lemma 5).** *(S1, S3, I4.)* Let $b=\max d$, $g_t=e^{(\xi_t-\xi_{t-1})(d-b)}\in(0,1]$, $c=1/M_n$, $Q_tf=g_t\mathsf K_tf$, $\Gamma_t=\pi_0Q_1\cdots Q_t$, $\zeta_t=\Gamma_t(1)$, $\mu_t=\Gamma_t/\zeta_t$. Multiplying $q_{\xi_{t-1}}$ by $g_t$ gives a multiple of $q_{\xi_t}$, and the round preserves it, so $\mu_t=q_{\xi_t}$ for $t<T$, $\mu_T=\pi\mathsf K_T$, $\zeta_T=c$ by telescoping, and $\Gamma_T(h_j)=c\,\mathrm{PIP}_j$. With $z_t=\prod_{s\le t}\eta_{s-1}(g_s)\in(0,1]$: $W_r=z_T/c$. No rate of mixing enters.

**Step 4. One martingale (Lemma 6).** *(Step 1.)* For a terminal function $f$ put $H_T=f$, $H_{t-1}=Q_tH_t$. Then
$$z_T\eta_T(f)-\Gamma_T(f)=\sum_{t=0}^TU_t,\qquad U_t=z_t(\eta_t-\Phi_t)(H_t),$$
by cancelling $z_t\Phi_t(H_t)=z_{t-1}\eta_{t-1}(H_{t-1})$ (and $z_0\Phi_0(H_0)=\Gamma_T(f)$). Given $\mathcal F_{t-1}$, $U_t$ is $z_t/N$ times a sum of $N$ iid centred terms. If $0\le f\le1$ then $0\le H_t\le1$.

**Step 5. Part 1.** *(Steps 3, 4; I5.)* Take expectations with $f=1$ and $f=h_j$. Markov's inequality gives $\mathbb P(a\hat Z>Z)\le a$. $z_T\le1$ gives $W_\ast\le M_n$.

**Step 6. Part 2, variance and the simple lower tail.** *(Step 4; island independence for $1/R$.)* With $f=1$: $U_T=0$, the $U_t$ are orthogonal, and $N\,\mathbb E[U_t^2\mid\mathcal F_{t-1}]\le m_t-m_t^2$ with $m_t=c+\sum_{s<t}U_s$. This gives $A_{t+1}\le(1-1/N)A_t+c(1-c)/N$ for $A_t=\sum_{s<t}\mathbb EU_s^2$, hence $V$. Pooled: Cauchy–Schwarz in general; variances add for independent islands. Lower tail: $1=\mathbb EW_\ast\le a\,\mathbb P(W_\ast\le a)+M_n\mathbb P(W_\ast>a)$. Sharpness of $V$ and the worst-case example: THM4.md checks 2 and 3 (identity moves, two-valued weights, grid points tending to zero).

**Step 7. Hoeffding tails: the bound $\varepsilon_H$ and the pooled tail.** *(Step 4; island independence for $RN$.)* If $f$ takes values in an interval of length one containing zero, so does every $H_t$, and $\mathbb E[e^{\lambda U_t}\mid\mathcal F_{t-1}]\le e^{\lambda^2/(8N)}$ (Lemma 7). Iterating over the stages and optimising gives Lemma 8: tails $e^{-2Nv^2/(T+1)}$, with $T$ in place of $T+1$ for $f=1$. For independent islands the moment generating function of the mean of the $R$ values of $z_T-c$ is the product of the island functions at $\lambda/R$, at most $e^{T\lambda^2/(8RN)}$, which gives the exponent $RN$ (A4). For an upper inclusion error $u$ take $a=\mathrm{PIP}_j+u$ and $f=h_j-a$: if $a<1$ then $\Gamma_T(f)=-cu$ and $\{\widehat{\mathrm{PIP}}_{r,j}>a\}\subseteq\{z_T\eta_T(f)>0\}$; if $a\ge1$ the event is empty. The lower error is analogous. A union over the $2R(p+1)$ one-sided events gives part 3 with $\varepsilon_H$; no independence is needed.

**Step 8. Lemma 9 (new: exponential moments).** *(Steps 1, 3, 4.)* Let $h:\mathfrak P\to[0,1]$ be a terminal function, $P:=\Gamma_T(h)/c$, and
$$A_t:=z_t\eta_t(H_t^{h}),\qquad B_t:=z_t\eta_t(H_t^{1-h}),\qquad A_{-1}:=cP,\quad B_{-1}:=c(1-P).$$
Then for all $u,v\ge0$ and $0\le t\le T$,
$$\mathbb E\big[e^{N(uA_t-vB_t)}\mid\mathcal F_{t-1}\big]\le\exp\big\{N\big[(e^u-1)A_{t-1}-(1-e^{-v})B_{t-1}\big]\big\}. \tag{9.1}$$
*Proof.* Write $x=H_t^h$, $y=H_t^{1-h}$. Both are nonnegative and $x+y=H_t^1\le1$ (Step 4), so $(x,y)$ lies in the triangle with vertices $(0,0),(1,0),(0,1)$. Given $\mathcal F_{t-1}$ the particles are iid $\Phi_t$ and $z=z_t\in(0,1]$ is fixed, so the left side is $\{\Phi_t(e^{z(ux-vy)})\}^N$. The function $(x,y)\mapsto e^{z(ux-vy)}$ is convex, so on the triangle it is at most its interpolation from the vertices:
$$e^{z(ux-vy)}\le1+x(e^{zu}-1)-y(1-e^{-zv})\le1+z\big[x(e^u-1)-y(1-e^{-v})\big].$$
The second inequality uses $e^{zu}-1\le z(e^u-1)$ and $1-e^{-zv}\ge z(1-e^{-v})$ for $z\in[0,1]$, again by convexity. Integrate against $\Phi_t$, use $z_t\Phi_t(H_t^h)=A_{t-1}$ and $z_t\Phi_t(H_t^{1-h})=B_{t-1}$ (Step 4), and $1+w\le e^w$. $\square$

*Iteration.* Let $\psi_+(u)=e^u-1$ and $\psi_-(v)=1-e^{-v}$, both increasing and nonnegative on $[0,\infty)$. Apply (9.1) for $t=T,T-1,\dots,0$, each time with the coefficients produced by the previous step. With $k=T+1$ and $\psi^{(k)}$ the $k$-fold iterate,
$$\mathbb E\,e^{N(uA_T-vB_T)}\le\exp\big\{Nc\big[P\,\psi_+^{(k)}(u)-(1-P)\,\psi_-^{(k)}(v)\big]\big\}. \tag{9.2}$$
Two elementary bounds: $\psi_+(u)\le u/(1-u/2)$ on $[0,2)$ (that is, $e^u\le(2+u)/(2-u)$) and $\psi_-(v)\ge v/(1+v)$ (that is, $e^v\ge1+v$). Since $1/\{u/(1-u/2)\}=1/u-1/2$ and $1/\{v/(1+v)\}=1/v+1$, induction gives
$$\psi_+^{(k)}(u)\le\frac{u}{1-ku/2}\quad(0\le u<2/k),\qquad \psi_-^{(k)}(v)\ge\frac{v}{1+kv}\quad(v\ge0). \tag{9.3}$$
For $h\equiv1$: $A_T=z_T$, $B_T=0$, and the last step is trivial because $z_T$ is $\mathcal F_{T-1}$-measurable, so $k=T$:
$$\mathbb E\,e^{Nuz_T}\le\exp\Big\{\frac{Ncu}{1-Tu/2}\Big\},\qquad \mathbb E\,e^{-Nvz_T}\le\exp\Big\{-\frac{Ncv}{1+Tv}\Big\}. \tag{9.4}$$

**Step 9. Consequences of Lemma 9.** *(Step 8; island independence for the pooled evidence.)*
- *Evidence, upper tail.* By (9.4) and Markov's inequality, $\mathbb P(z_T\ge c(1+\delta))\le\exp\{-Nc[u(1+\delta)-u/(1-Tu/2)]\}$. With $\sigma=Tu/2$ the bracket is $(2/T)[\sigma(1+\delta)-\sigma/(1-\sigma)]$, maximal at $1-\sigma=(1+\delta)^{-1/2}$ with value $(2/T)(\sqrt{1+\delta}-1)^2$.
- *Evidence, lower tail.* $\mathbb P(z_T\le ca)\le\exp\{-Nc[v/(1+Tv)-va]\}$, maximal at $1+Tv=a^{-1/2}$ with value $(1-\sqrt a)^2/T$. For independent islands the same computation for the sum of the $R$ island values gives $RN$ in place of $N$.
- *One inclusion probability.* Let $h=h_j$, so $P=\mathrm{PIP}_j$ (Step 3), and $a=P+s<1$ (if $a\ge1$ the event below is empty). Since $z_T>0$ and $A_T+B_T=z_T$,
$$\{\widehat{\mathrm{PIP}}_{r,j}>a\}=\{(1-a)A_T-aB_T>0\}.$$
Take $u=\lambda(1-a)$, $v=\lambda a$ with $\lambda=s/(2k)$, so $ku\le1/2$. By (9.2), (9.3), $1/(1-x/2)\le1+x$ for $x\in[0,1]$ and $1/(1+x)\ge1-x$,
$$\log\mathbb P(\widehat{\mathrm{PIP}}_{r,j}>a)\le Nc\big[P(u+ku^2)-(1-P)(v-kv^2)\big]=Nc\big[-\lambda s+k\lambda^2\kappa\big],\qquad \kappa:=P(1-a)^2+(1-P)a^2\le1 .$$
At $\lambda=s/(2k)$ the bracket is at most $-s^2/(4k)$. The lower deviation is the same statement for $1-h_j$. Hence $\mathbb P(\lvert\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j\rvert>s)\le2\exp\{-Ns^2/(4(T+1)M_n)\}$ for every $s>0$.
- *The bound $\varepsilon_B$.* For $0<s\le1$ the two evidence tails are also at most $e^{-Ns^2/(4(T+1)M_n)}$, because $(\sqrt{1+s}-1)^2\ge s^2/(1+\sqrt2)^2$ and $(1-\sqrt{1-s})^2\ge s^2/4$. At $s=\varepsilon_B\le1$ each of the $2R(p+1)$ one-sided events has probability at most $e^{-\ell}=\alpha/\{2R(p+1)\}$. Whether $\varepsilon_\ast$ is $\varepsilon_H$ or $\varepsilon_B$ is known in advance, so one union bound gives part 3. The pooled errors are means of the island errors.
- *Mean-square error and bias.* Let $\delta=\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j$. Integrating the last tail, $\mathbb E\delta^2\le\int_0^\infty4s\,e^{-Ns^2/(4(T+1)M_n)}\,ds=8(T+1)M_n/N$; integrating the Hoeffding tail of Step 7 gives $(T+1)M_n^2/N$. So $\mathbb E\delta^2\le E_2$. Part 1 gives $\mathbb E[W_r\delta]=0$, so $\lvert\mathbb E\delta\rvert=\lvert\mathbb E[(1-W_r)\delta]\rvert\le\sqrt{V\,\mathbb E\delta^2}$, and also $\lvert\mathbb E\delta\rvert=\lvert\operatorname{Cov}(W_r,\widehat{\mathrm{PIP}}_{r,j})\rvert\le\tfrac12\sqrt V$. Finally $\sqrt{VE_2}\le\sqrt{8T(T+1)M_n(M_n-1)}/N\le3(T+1)M_n/N$. For the pooled estimate the second moment of a mean is at most the largest second moment, and the bias is the mean bias.

**Step 10. Part 4.** *(I3 through (P3), I5, S5; island independence for $RD$.)* I5 fixes the number $D$ of draws from $\pi_0$ per island. They are iid $\pi_0$ (P3) and each enters the scored set (S5), so the probability that none equals $S$ is $\{1-\pi_0(S)\}^{D}$. Independent islands multiply these probabilities, and $\pi_0(S)\ge\pi(S)/M_n$ gives the exponential form. Once scored, the $\mathrm{HPM}$ wins by the total order, with exact comparison (I1).

**Step 11. Part 5.** *(Parts 3, 4; Steps 1, 3, 4 for (d); island independence for the pooled limit.)* (a) At each fixed threshold the tails of part 3 are summable in $N$; the first Borel–Cantelli lemma on any common probability space, then a countable sequence of thresholds tending to zero. The threshold $x/\sqrt N$ gives the rate. (b) The miss probabilities $\{1-\pi_0(\mathrm{HPM})\}^{D}$ are summable. (c) From (a) and the margin $\min_j\lvert\mathrm{PIP}_j-1/2\rvert>0$. (d) Let $f_0=1$, $f_j=h_j-\mathrm{PIP}_j$, $H_t^k=Q_{t+1}\cdots Q_Tf_k$, and
$$\Sigma_{kl}=M_n^2\sum_{t=0}^T\zeta_t^2\operatorname{Cov}_{\mu_t}\big(H_t^k,H_t^l\big).$$
The martingale stopped at any horizon $s$ gives mean-square error at most $(s+1)\lVert f\rVert_\infty^2/N$, hence $z_t\to\zeta_t>0$ and $\Phi_t(f)\to\mu_t(f)$ in probability. For a linear combination of the $f_k$, given the past the scaled increment is a sum of $N$ centred bounded iid terms of size $O(N^{-1/2})$; a third-order expansion of its characteristic function gives a Gaussian factor whose variance tends to a constant. Iterate over the $T+1$ stages, use the continuity theorem, then divide by $c$ and by $z_T\to c$. Independent islands multiply characteristic functions. Details: THM4.md §3.7.

**Step 12. Guarded delivery and random calibration.** *(I1, I4, I5.)* Under I1 the scorer cannot fail. The time checkpoints only decide whether to stop, so on $C$ the guarded and uninterrupted runs coincide, also if the clock depends on the history. Intersect error events with $C$, and restrict the nonnegative integrands to $C$. For a random calibration independent of the final streams, the fixed-calibration argument applies at its realised value (Lemma 1(b)).

**Use of each assumption.** D: 0. I1: 0, 10, 12. I2: 0, and island independence in 6, 7, 9, 10, 11. I3: 0, 1, 10. I4: 0, 3, 12. I5: 0, 5, 10, 12. S1: 1, 3. S2: 1. S3: 2, 3. S4: 2. S5: 10. Every assumption is used.

**What breaks without each.** Without S1 or S2 the offspring of a stage are not conditionally iid, and Steps 6–9 and 11(d) do not apply as written. Without S3 the stage weights no longer telescope to $Z$. Without S4 the recording need not have mean $\mathrm{PIP}_j$. Without I4 (an adaptive grid in the final run) the weights depend on the particles and the identities of part 1 fail in general. Without I5 the identities become one-sided.

## 4. Open points; sources

### 4.1 Open points

- **O1 (new mathematics, for phase 2).** Lemma 9 and its consequences (C1–C3) are new. The proof is in Steps 8–9 and was checked by exact enumeration of all histories of small samplers (Appendix; largest ratio of a left side to its bound $0.99999$). The pooled tail (C4) is a three-line consequence of Lemma 8. Phase 2 must write both out. Fallback: drop C1–C3 together.
- **O2 (constants).** The constant 4 in $\varepsilon_B$ is not optimised. The order $(T+1)M_n\ell/N$ matches the worst case up to a constant and $\ell$. Whether the prescribed moves on regression targets do better through mixing remains open.
- **O3 ($M_n$).** It can be very large and is not observable from a run. The theorem gives consistency and worst-case error, not a run-time error bar.
- **O4 (optional experiment; not needed for any assumption).** I1 and I2 are idealisations, and the code match is by reading. One experiment would test them jointly on the engine: three simulated data sets with $n=60$ and $p\in\{12,16,20\}$, one supplied grid with $T=10$, production $N=2500$ and $R=4$, 500 seeds each, exact values by enumeration; pass if the $z$-statistics of $W_r-1$ and of $W_r\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j$ satisfy $\lvert z\rvert\le3.72$ (51 tests, family level 1%), the sample variance of $W_r$ less three standard errors is at most $V$, and the frequency of $\widehat{\mathrm{HPM}}\ne\mathrm{HPM}$ less three standard errors is at most the bound of part 4. It runs only if HQ approves. No credibility route depends on it.
- **O5 (1M engine).** Not covered (§2.2).
- **O6 (other resampling schemes).** The finite-$N$ arguments appear to need only conditionally independent offspring whose laws average to $\Phi_t$. Not checked, not claimed.
- **O7 (literature).** Lit-1 and Lit-2 await the verifier. If both fail, S1 and S2 still have the Fundamental route. Other sources that F4 recalled from memory (Neal 2001; Del Moral, Doucet and Jasra 2006; Beskos et al. 2016; Blackman and Vigna 2021) are not submitted and carry no weight here.
- **O8 (ledger).** The proposal of §2.3 awaits the judge.

### 4.2 Sources used in the proof

As in THM4.md §6: Hoeffding (1963), DOI 10.1080/01621459.1963.10500830; Boucheron, Lugosi and Massart (2013), Lemma 2.2, DOI 10.1093/acprof:oso/9780199535255.001.0001; van der Vaart (1998), Theorem 2.13 and Lemma 2.8, DOI 10.1017/CBO9780511802256. Lemma 9 uses only convexity and Markov's inequality.

### 4.3 Unreachable sources

None. Lit-1 and Lit-2 are open on arXiv. No paywalled source is needed.

## Appendix: exact check of Lemma 9 and of the new tails

Pure Python 3, no packages, about five seconds. It enumerates every history of a sampler with $m$ states, $N$ particles and $T$ stages (multinomial resampling at every stage; identity moves or a reversible Metropolis kernel), with random $\pi_0$, discrepancy, grid and mark $h$. It checks the two identities of part 1 exactly, then prints the largest ratio of a left side to its bound over: (9.2) and (9.4) with the exact iterates, the two new evidence tails, their common form $2e^{-Ns^2/(4(T+1)M_n)}$, and the two inclusion tails. Output: `0.9999892349365658`.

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

The check covers the inequalities, not the engine, and its samplers are far smaller than any real run. The mark is read on the final population, which is a terminal path of length zero; the lemma does not depend on the form of the terminal kernel.
