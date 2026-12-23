# Theorem 4 · Phase 1, round 2 · Prover A

## Round-2 changes

| Judge item | Change | Location |
|---|---|---|
| J1-1 | Added the time-guard rule and coupled two ideal final calls on completed status. | §§1.2, 2.1–2.3, Step 12 |
| J1-2 | Defined all four move kernels and derived reversibility and the stationary recording identity. | §§1.1, 2.1, 2.3, Step 2 |
| J1-3 | Required every scored model to be feasible and used that fact in HPM recovery. | §§1.1, 2.1–2.3, Step 10 |
| J1-4 | Distinguished conditional finite-run results from limits along deterministic particle counts. | §1.2, Steps 0 and 12 |
| J1-5 | Recorded the verifier’s findings and their scope for both sources. | §§2.1, 2.4, 4.1, 4.3 |
| J1-6 | Adopted the ledger’s self-contained text for L-11, L-13, L-14 and L-15. | §§2.1–2.3, Step 0 |
| J1-7 | Qualified exact recording, specified the timed search preflight and identified the incomplete HPM on a stopped return. | §§1.2, 2.2 |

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

**The moves (S3).** Let $\gamma_\varphi=\gamma_0e^{\varphi d}$ on $\Omega$ and $\gamma_\varphi=0$ outside. A round at temperature $\varphi$ applies the following $p+B+2$ steps, each once, in an order drawn uniformly among all orders without looking at the state.

(i) Gibbs $j$, for each $j\in[p]$: move to $S\cup\{j\}$ with probability $o_j(S,\varphi)=\gamma_\varphi(S\cup\{j\})/\{\gamma_\varphi(S\cup\{j\})+\gamma_\varphi(S\setminus\{j\})\}$ and to $S\setminus\{j\}$ otherwise.

(ii) Uniform swap: if $\lvert S\rvert\in\{0,p\}$ stay; otherwise draw $j$ uniformly in $S$ and $l$ uniformly outside $S$, propose $S'=S\setminus\{j\}\cup\{l\}$ and accept with probability $1\wedge\gamma_\varphi(S')/\gamma_\varphi(S)$.

(iii) Neighbour swap, $B$ times, on a symmetric graph with neighbourhoods $N(\cdot)$: if $S=\emptyset$ stay; otherwise draw $j$ uniformly in $S$; if $N(j)\setminus S=\emptyset$ stay; otherwise draw $l$ uniformly in $N(j)\setminus S$, propose $S'=S\setminus\{j\}\cup\{l\}$ and accept with probability $1\wedge\dfrac{\gamma_\varphi(S')}{\gamma_\varphi(S)}\cdot\dfrac{\lvert N(j)\setminus S\rvert}{\lvert N(l)\setminus S'\rvert}$.

(iv) Independence proposal: draw $S'$ from $\pi_0$ (I3) and accept with probability $1\wedge e^{\varphi[d(S')-d(S)]}$.

For each particle $h_j$ is the mean of the four conditional inclusion probabilities recorded just before its Gibbs-$j$ draws in the measured rounds.

**Reported.** Island $r$ reports $\hat Z_r$ and $\widehat{\mathrm{PIP}}_{r,j}$, the mean of $h_j$ over its particles. The run reports the equal averages $\hat Z$ and $\widehat{\mathrm{PIP}}_j$ over the islands, $\widehat{\mathrm{MPM}}=\{j:\widehat{\mathrm{PIP}}_j>1/2\}$, and $\widehat{\mathrm{HPM}}$, the $\succ$-largest scored model; every scored model lies in $\Omega$. Write $W_r=\hat Z_r/Z$ and $W=\hat Z/Z$, and $W_\ast$ for either.

### 1.2 Theorem

**Theorem 4 (the SMC estimates are consistent as $N$ grows, with explicit Monte Carlo error).** Assume valid data (D), the idealisations (I1)–(I5) and the algorithm properties (S1)–(S5) of §2. The guarded-delivery statement also uses (S6). Probabilities refer to the random numbers of the final run, at fixed data and calibration. Unless independence is stated, the island streams may have any dependence. For all $R,N\ge1$:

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

**Random calibration.** If the calibration (grid, $N$, $L$) is random and independent of the final streams, parts 1–4 hold conditionally on it. In part 5, $N$ is a deterministic index. If the grid and $L$ are random and the same for every $N$, and for each $N$ the final streams of the run with $N$ particles are independent of them, then part 5 holds conditionally on the grid and $L$: (a)–(c) hold almost surely, and in (d) the conditional laws converge to $\mathcal N_{p+1}(0,\Sigma)$ ($\Sigma/R$ for the pooled vector with independent islands), with $\Sigma$ computed at the realised grid and $L$.

**Guarded delivery.** The engine's final call has a time guard (S6). Take the guarded ideal call: the same call under (I1)–(I4), with the same inputs and streams as the uninterrupted run. Let $C$ be the event that it returns with completed status. On $C$ the two runs deliver the same output (S6). So every probability bound above for an error event at a fixed $N$ (parts 1–4 and the two bounds of part 5(a)) bounds the joint probability of $C$ and that error. With delivered quantities counted as zero off $C$: $\mathbb E[\mathbf 1_CW_\ast]\le1$, $\mathbb E[\mathbf 1_CW_r\widehat{\mathrm{PIP}}_{r,j}]\le\mathrm{PIP}_j$ and $\mathbb E[\mathbf 1_C(W_\ast-1)^2]\le V$ ($V/R$ for the pooled estimate with independent islands). Nothing is claimed conditionally on completion, and nothing for a stopped call: it returns no evidence or inclusion estimate, and its best model is flagged incomplete. Both runs are ideal; finite-precision behaviour is outside these statements.

**Worst case.** $V$ cannot be improved for given $M_n,N,T$ over finite targets with arbitrary invariant moves, and at $T=1$ there are positive weights with the given $M_n$ for which $\mathbb P(W_r\le a)\ge1-N(1-a)/(M_n-a)$. So a number of particles of order $M_n$ is needed in the worst case, and by part 3 a number of order $(T+1)M_n\ell$ is enough. $M_n$ can be very large and the run does not supply it.

**Scope.** The theorem concerns the primary estimates of the v3 sampler. A run that enumerates $\Omega$, the list-renormalised inclusion probabilities and the 1M engine are outside the claim.

### 1.3 Changes from THM4.md (7eda85a2), with reasons

| # | Change | From | Reason |
|---|---|---|---|
| C1 | Part 3 gains the bound $\varepsilon_B$. The old bound $M_n\varepsilon$ is $\varepsilon_H$ and is kept; $\varepsilon_B<\varepsilon_H$ exactly when $M_n>8$. | F4 | Sharpness. Part 2 gives a standard deviation of order $\sqrt{TM_n/N}$ and the worst case needs $N$ of order $M_n$, but the old part 3 needed $N$ of order $M_n^2$. The new bound matches the worst-case order in $M_n$. |
| C2 | Part 3 gains the mean-square error bound $E_2$; the bias bound becomes $3(T+1)M_n/N$ (was $M_n\sqrt{T(T+1)(M_n-1)}/N$). | F4 | Follows from C1. Consistency in mean square for the inclusion estimates. |
| C3 | Part 2 gains the two one-sided evidence tails with $M_n$ in the exponent. | F4 | Same proof as C1. The lower tail is exponential in $N/(TM_n)$; THM4.md had only the Cantelli bound $V/\{V+(1-a)^2\}$ for $N>1$. |
| C4 | Part 2 gains the pooled tails for independent islands, with $RN$ in the exponent. | A4 | Same moment generating function bound; shows what independent islands buy for the evidence. |
| C5 | Remark 4.1 becomes part 5; its rate statement gains the second exponential bound. | both | The protocol defines Theorem 4 as consistency as $N$ grows. |
| C6 | Refinements (R1), (R2), (R3) of THM4.md are merged into parts 2 and 3; $V$ is stated first. | both | $V$ is the sharp bound and $T(M_n-1)/N$ its corollary. No separate refinement list. |
| C7 | The range $0<W_\ast\le M_n$ and the bound $(M_n-1)/(M_n-a)$ move from Remark 4.0 into parts 1 and 2. | A4 | They are mathematical statements used to read the evidence estimate. |
| C8 | "$\mathbb P(\hat Z/20>Z)\le0.05$" is written for a general level $a$. | F4 | Same proof; $a=0.05$ is the reported case (`v3_run.R:155`). |
| C9 | The guarded-delivery and random-calibration statements of THM4.md §3.8 are written in the statement. | A4 | Specifies the joint event under guarded delivery and the conditioning appropriate to each particle-count regime. |
| C10 | The numerical examples, the comparisons of stored runs and the growing-data example of Remarks 4.0 and 4.2 are omitted. | both | None supplies a premise for the theorem, and two of them quote the 1M engine, which is not covered. |
| C11 | The assumptions are listed explicitly, with six new ledger rows for algorithm properties and five rows removed (§2.3). | both | The protocol asks for every assumption and its use. S1–S5 describe the sampler and S6 specifies the guard used in the delivery comparison. |

Unchanged: the identities of part 1, the variance bound, the bound $\varepsilon_H$, part 4, the central limit theorem and its covariance.

C1, C2 and C3 rest on one new lemma. If the council does not accept it, they can be dropped together and the rest stands.

## 2. Assumptions

The labels (I1)–(I5) follow THM4.md §1.5. D denotes valid data and S1–S6 denote the algorithm rules. Section 2.3 gives the exact text of every active row from the main-branch ledger at `d0d60698`.

### 2.1 Assumptions, tags and credibility routes

The protocol routes are **F** (Fundamental), **L** (Literature) and **E** (Empirical). All assumptions use F. The two verified supporting L records for S1 and S2 are in §2.4. No assumption needs an empirical test.

| Label | Ledger tag | Statement (exact text in §2.3) | Route | Basis |
|---|---|---|---|---|
| D | uses L-17 | Valid data. | F | A condition on the data in hand, checked by the engine before any computation. |
| (derived) | no row | $\Omega$ is finite, $0<\varpi m<\infty$ and $\pi_0>0$, hence $M_n<\infty$. | — | Step 0 derives this from D, including for collinear columns. |
| (derived) | no row | $I+G$ and $I+(n+1)G$ are positive definite and $2b_0+Q_S>0$, so the exact scorer succeeds. | — | Step 0 proves positivity from D. Under I1 the engine's numerical-failure route cannot occur. |
| (derived) | no row | Each step of S3 is reversible for $q_\varphi$, so any order preserves it (Lemma 3). | — | Step 2. |
| (derived) | no row | A terminal path from a stationary parent has $\mathbb Eh_j=\mathrm{PIP}_j$ (Lemma 4). | — | Step 2. |
| I1 | CHANGES L-11 | Exact arithmetic. | F | The arithmetic of the ideal sampler; the standing idealisation of Monte Carlo theory. Not met literally by any implementation (§2.2). |
| I2 | uses L-12 | Ideal random numbers; streams independent of the calibration; independent islands only where stated. | F | The randomisation law that defines the experiment. Island independence is used only for the factor $1/R$, the exponent $RN$, the product bound of part 4 and the pooled limit. |
| I3 | CHANGES L-13 | Exact block sampling for starts and proposals. | F | By construction, and Lemma 0 proves that the backward sampler draws from $\pi_0$. |
| I4 | CHANGES L-14 | Frozen calibration. | F | The design of the final experiment: grid, $N$ and $L$ are fixed objects before the final streams exist. |
| I5 | CHANGES L-15 | Uninterrupted final experiment. | F | It defines the sample space of the identities and moments. The guarded engine run is handled by the coupling, as a conclusion. |
| S1 | NEW L-22 | Multinomial resampling at every stage. | F, supporting L | F: design choice fixed in the code; it defines the resampling law and $\hat Z_r$. L, supporting: Chopin (2004), Theorem 1 (hypothesis), §2.1 (selection step) and the proof of Lemma A.3 (IMS reprint arXiv:math/0508594v1, pp. 7, 4–5, 19) for the multinomial ancestor law at every iteration; Marion, Mathews and Schmidler, arXiv:1803.09365v3, §2.2 step (ii) and §2.3 (pp. 3–4) for multinomial resampling at every stage with no resampling after the last move. The use of the average weight as the evidence factor rests on F. |
| S2 | NEW L-23 | Independent moves. | F, supporting L | F: by construction from fresh variates. L, supporting, same form: Marion, Mathews and Schmidler, arXiv:1803.09365v3, §2.2 step (iii) and the product law of §2.3 (pp. 3–4). |
| S3 | NEW L-24 | The four move kernels and their state-independent order. | F | F: the transition design of the method, by construction. Round-level invariance is the setting of Marion et al. (arXiv:1803.09365v3, §2.2); step-level invariance and the blind order are extra and are proved (Lemma 3). No mixing time is assumed, unlike AS2. No Literature route is claimed. |
| S4 | NEW L-25 | Recording before the draw. | F | F: definition of the reported inclusion estimate. |
| S5 | NEW L-26 | Feasibility and scoring of candidate models. | F | F: definition of the reported best model. |
| S6 | NEW L-27 | Time guard. | F | F: design of the method, by construction. |

The brief's finite model space follows from D. Step 2 derives invariance from S3 and identifies the recorded mean using S4. Island independence is the clause of I2 used only where expressly invoked. S5 is used for HPM discovery and S6 for guarded delivery.

### 2.2 Engine conformance (v3, tag `method-v3.1.1-listpip`, commit `7100bb3b`)

Paths are relative to `Scripts/SMC_BVS/core`. A bare line range is in `cpp/v3_engine.h`. A match "given I1, I2" is an identity of algorithms under the idealisations.

| Label | Conforms? | Evidence |
|---|---|---|
| D | Yes | `v3_preprocess.R:97–125`: shape, finiteness and $n\ge3$ (`v3_preprocess.R:105–106`), constant columns dropped and status returned for no predictor or a constant response (`v3_preprocess.R:111–115`). Cap $K$ at `cpp/v3_score.h:40`; normalised prior `cpp/v3_score.h:65–70`; score `cpp/v3_score.h:145–159, 175–187, 203–237`. |
| I1 | **No (idealisation)** | Floating-point solves and a numerical-failure route (`cpp/v3_score.h:203–237`); rounded cumulative probabilities (`cpp/v3_start.h:21–31`); floating-point elementary functions (`cpp/v3_util.h:67–93`); log evidence accumulated in doubles (`:317–324`). One fact limits the gap but proves nothing: a model's score is a deterministic function of the model (`cpp/v3_score.h:253–254`), so rounding adds no randomness. |
| I2 | **No (idealisation)** | xoshiro256\*\* seeded through SplitMix64, 53-bit uniforms (`cpp/v3_util.h:31–61`). One serial generator per island (`:20–23`, `cpp/v3_core.cpp:443–449`). Calibration streams 0–9 and final streams 10–13 come from the same seed (`v3_run.R:7–23`; `cpp/v3_core.cpp:593–596`). This is stream separation; independence of the uniforms, of the calibration and of the islands is the ideal law. |
| I3 | Yes, given I1, I2 | Feasible block subsets scored: `cpp/v3_start.h:76–98`. Profiles, convolutions, normaliser and conditionals of Lemma 0: `cpp/v3_start.h:101–150`. Draw: `cpp/v3_start.h:158–176`. The final run passes no initial states (`cpp/v3_core.cpp:443–446`), so starts are drawn (`cpp/v3_engine.h:286–292`); proposals use the same routine (`cpp/v3_engine.h:107–108, 182–191`); evidence starts at $m(\emptyset)\bar Z_0$ (`cpp/v3_engine.h:299`). |
| I4 | Yes, given I2 | Blocks, tables and graph are built from the data (`v3_setup.R:66–76`; `cpp/v3_core.cpp:272–302`). Calibration runs before the final call (`v3_fit.R:149–162`; frozen object at `v3_calib.R:185–186`). The final run validates the grid and installs the settings (`v3_run.R:77–92, 224–230`) and runs without adaptation (`:268–273, 303–322`). It is made once; nothing is re-run after its output is seen (`v3_fit.R:162–176`). Production has $R=4$, four measured rounds and $N$ set by the tier; the theorem varies $N$ in the ideal algorithm. |
| I5 | Guarded | The engine uses memory preflight and, in the default v3.1 mode, a timed worst-case estimate of the last search, both before the final streams are read (`v3_fit.R:43–48, 65, 114–117, 144–147`). On launch the checkpoints are those of S6. A stopped call returns a non-completed status with no evidence, inclusion or median-model estimate (`v3_run.R:108–114, 143–149`). It still returns the best model scored so far, flagged `hpm_incomplete` (`v3_run.R:142, 144`); that is not a delivered estimate. |
| S1 | Yes, given I1, I2 | Weights `:317`; increment before resampling `:318–322`; one inverse-CDF draw per slot at every stage, with no ESS trigger, `:324–327`, `:234–259`. No resampling in the terminal rounds (`:343–360`). The replacement of $u=0$ at `:251` has probability zero under I2. |
| S2 | Yes, given I2 | Slot-local rounds, each reading the next variates of the island stream (`:193–218`, `:343–365`). A resampled copy and its sibling receive different variates. Shared objects do not feed back: the cache resolves model identity by full comparison (`cpp/v3_score.h:255–291`); the scratch particle is overwritten before every use, and where it is not (infeasible addition, `:119`) it is not read (`:130–131`); the recording accumulator is reset per island (`:350`). |
| S3 | Yes, given I1, I2 | Symmetric graph: `cpp/v3_blocks.h:149–173` (both directions at `:170`). Capped Gibbs `:113–132`; uniform swap `:146–159`; neighbour swap with ratio `cand.size()/back` `:162–180`; independence ratio `:182–192`; Fisher–Yates order from variates only, before any step, `:195–200`, `:203`. |
| S4 | Yes, given I1 | The implementation records before the draw (`cpp/v3_engine.h:128–131`), only during the measured rounds (`cpp/v3_engine.h:354–356`). The recorded value equals the exact $o_j$ and the output equals its exact mean under I1 (`cpp/v3_engine.h:126, 364`; `v3_run.R:162`). Four rounds, island averages and the strict threshold are specified in `v3_run.R:88–92, 150–163`. |
| S5 | Yes, given I1 | Starts and proposals are scored before acceptance (`:87–108, 182–191, 286–292`). The run has its own ledger and cache (`cpp/v3_core.cpp:407–411`), so a cache hit was offered at its first evaluation. Running best and tie order: `cpp/v3_ledger.h:84–100, 104–113`; `cpp/v3_util.h:116–126`. Other scored models (block tables, inherited models, move candidates and search models) satisfy the cap and belong to $\Omega$ (`cpp/v3_score.h:230`, `cpp/v3_start.h:92`, `cpp/v3_core.cpp:425`, `cpp/v3_engine.h:116, 397`). Inherited models are scored without the run's cache or any variate (`cpp/v3_core.cpp:419–429`). Export: `v3_run.R:141–142`. |
| S6 | Yes, given I1 | The checkpoint reads the clock, appends a timing record and returns a stop flag (`cpp/v3_runtime.h:21–27`). The bridge and search checkpoints are `cpp/v3_engine.h:335–338` and `cpp/v3_core.cpp:451, 459, 480`. The final call initializes and returns its status at `cpp/v3_core.cpp:413, 509`. The numerical-failure route (`cpp/v3_core.cpp:483–484`) is impossible under I1 by Step 0. |

**Gaps, plainly.** (1) I1 and I2 are not properties of any implementation; the theorem is about the ideal algorithm. (2) The limit $N\to\infty$ is not an engine mode; parts 1–4 apply at the production $N$. (3) On completed status the guarded ideal call agrees with the uninterrupted ideal run. A stopped call withholds evidence, inclusion and median-model estimates and flags the best model so far `hpm_incomplete`. Section 1.2 gives joint delivery-and-error bounds and one-sided moments for the ideal comparison.

**1M engine: not covered.** No claim is made for `Scripts/SMC_BVS/engine_v4`. Its documentation says the island follows `core/cpp/v3_engine.h:269–368` (`engine_v4/src/island/README.md`), but a check would have to cover at least its label-major round, its addressed uniforms, its recordings stored as $\lfloor o_j2^{63}\rfloor$, its second arithmetic, its offer floor (which bears on S5), its restarts (which bear on I5) and which of its three inclusion estimators is the one of the theorem. None of this was checked.

### 2.3 Ledger dispositions and exact assumption text

| Row | Round-1 ruling | Exact text on main at `d0d60698` | Use |
|---|---|---|---|
| L-11 | CHANGES L-11 | **(I1) Exact arithmetic.** Scores, tables, $\bar Z_0$, weights, probabilities, cumulative sums and comparisons are exact. | Exact scores, probabilities and comparisons. |
| L-12 | uses L-12 | **(I2) Ideal random numbers.** Each island reads an iid $U[0,1)$ stream. The streams are independent of the calibration. "Independent islands" means that the $R$ streams are independent; it is assumed only where stated. | Fresh variates and, where specified, independent islands. |
| L-13 | CHANGES L-13 | **(I3) Exact block sampling.** Every start draw and every independence proposal is one call of the backward sampler of Lemma 0, with fresh variates of its island's stream. Under (I1) and (I2) each call returns a model with law $\pi_0$, and successive calls within one island are independent. | Start draw and independence proposal laws (Lemma 0). |
| L-14 | CHANGES L-14 | **(I4) Frozen calibration.** The grid, $N$, $L$ (and the blocks, tables and graph, which depend on the data only) are fixed before the final streams are read and are independent of them. | Frozen bridge and independence from the final streams. |
| L-15 | CHANGES L-15 | **(I5) Uninterrupted final experiment.** The ideal run is continued through all bridge stages, terminal rounds and searches; no operation is skipped. | Full history and fixed proposal count. |
| L-17 | uses L-17 | The data are fixed and valid (finite, $n\ge3$, a non-constant response and at least one non-constant predictor; $p$ counts the retained predictors). | Valid input and finite positive weights. |
| L-22 | NEW L-22 | **(S1) Multinomial resampling at every stage.** At every stage $t=1,\dots,T$, including the last, the evidence factor $N^{-1}\sum_lG_t(X_{t-1}^l)$ is computed first; then the $N$ ancestors are drawn independently with replacement, each equal to $k$ with probability $G_t(X_{t-1}^k)/\sum_lG_t(X_{t-1}^l)$. There is no resampling after stage $T$. | Conditional offspring law and evidence factors. |
| L-23 | NEW L-23 | **(S2) Independent moves.** Given the ancestors and the previous population, each slot is moved with fresh variates of its island's stream, by a kernel that depends only on that slot's own state and on the frozen settings. | Conditional independence of particle paths. |
| L-24 | NEW L-24 | **(S3) The moves.** Let $\gamma_\varphi=\gamma_0e^{\varphi d}$ on $\Omega$ and $\gamma_\varphi=0$ outside. A round at temperature $\varphi$ applies the following $p+B+2$ steps, each once, in an order drawn uniformly among all orders without looking at the state. (i) Gibbs $j$, for each $j\in[p]$: move to $S\cup\{j\}$ with probability $o_j(S,\varphi)=\gamma_\varphi(S\cup\{j\})/\{\gamma_\varphi(S\cup\{j\})+\gamma_\varphi(S\setminus\{j\})\}$ and to $S\setminus\{j\}$ otherwise. (ii) Uniform swap: if $\lvert S\rvert\in\{0,p\}$ stay; otherwise draw $j$ uniformly in $S$ and $l$ uniformly outside $S$, propose $S'=S\setminus\{j\}\cup\{l\}$ and accept with probability $1\wedge\gamma_\varphi(S')/\gamma_\varphi(S)$. (iii) Neighbour swap, $B$ times, on a symmetric graph with neighbourhoods $N(\cdot)$: if $S=\emptyset$ stay; otherwise draw $j$ uniformly in $S$; if $N(j)\setminus S=\emptyset$ stay; otherwise draw $l$ uniformly in $N(j)\setminus S$, propose $S'=S\setminus\{j\}\cup\{l\}$ and accept with probability $1\wedge\dfrac{\gamma_\varphi(S')}{\gamma_\varphi(S)}\cdot\dfrac{\lvert N(j)\setminus S\rvert}{\lvert N(l)\setminus S'\rvert}$. (iv) Independence proposal: draw $S'$ from $\pi_0$ (I3) and accept with probability $1\wedge e^{\varphi[d(S')-d(S)]}$. | Move construction for Lemma 3 and one independence proposal per round. |
| L-25 | NEW L-25 | **(S4) Recording before the draw.** In each of the four measured rounds, the Gibbs step of predictor $j$ records the conditional inclusion probability $o_j(\cdot,1)$ at the state it enters, before its draw. $\widehat{\mathrm{PIP}}_{r,j}$ is the mean of the $4N$ recordings of island $r$. | Primary inclusion statistic and Lemma 4. |
| L-26 | NEW L-26 | **(S5) Scoring.** Every start draw and every independence proposal enters the scored set, also when the proposal is rejected or its score is reused. Every scored model lies in $\Omega$; the scored set may contain other models (block-table models, models inherited from the calibration, move candidates, search models). $\widehat{\mathrm{HPM}}$ is the $\succ$-largest scored model. | HPM discovery and feasible comparison set. |
| L-27 | NEW L-27 | **(S6) Time guard.** The guarded final call differs from the uninterrupted run only in that it may stop at a checkpoint. Checkpoints come after each bridge stage of each island and after each search. A checkpoint reads the clock and decides only whether to stop: it reads no variate and changes no particle, weight, evidence factor, recording or scored model. Under (I1), a call that returns with completed status was stopped at no checkpoint and has executed every operation of the uninterrupted run, with the same variates. | Guarded-delivery coupling. |

L-12 and L-17 passed in round 1. The four changed rows carry the ledger's Theorem 4 REVISIT status. The judge removed L-16 and L-21 (enumeration scope), L-18 (duplicates L-14), L-19 (duplicates L-11 and L-12) and L-20 (completion rule now in L-27, delivery conclusions in §1.2). L-01–L-10 are unused. The judge decides closure of the seven round-2 items.

### 2.4 Verified supporting literature

Sonnet recorded the quotations, page numbers and comparisons in the round-1 [citation verification record](../round1/CITE_VERIFY.md). Page references below are to the versions the verifier read.

| Item and status | Reference | Location | Verified scope | For |
|---|---|---|---|---|
| Lit-1 · VERIFIED (`CITE_VERIFY.md`) | N. Chopin (2004), “Central limit theorem for sequential Monte Carlo methods and its application to Bayesian inference,” *Annals of Statistics* 32(6), 2385–2411, DOI 10.1214/009053604000000698. IMS reprint, arXiv:math/0508594v1. | Theorem 1, pp. 7–8. Selection in §2.1, pp. 4–5. Proof of Lemma A.3, p. 19. | (a) Theorem 1 assumes multinomial selection. (b) Every iteration selects independently with replacement given the weighted population. (c) The proof of Lemma A.3 uses conditionally independent multinomial offspring. This matches the ancestor law. The evidence update and the absence of further resampling after our terminal move are outside this source’s support. | S1 |
| Lit-2 · VERIFIED (`CITE_VERIFY.md`) | J. Marion, J. Mathews and S. C. Schmidler, “Finite-sample complexity of sequential Monte Carlo estimators,” arXiv:1803.09365v3 (2022 manuscript), published as *Ann. Statist.* 51(3), 1357–1375 (2023), DOI 10.1214/23-AOS2295; the journal version was not read. | Manuscript §2.2 steps (ii)–(iii), p. 3; §2.3 product law, p. 4; AS2, p. 5. | Step (ii) and the product law give multinomial resampling at every stage with no resampling after the last move. Step (iii) and the product law give independent moves conditional on the resampled population. The average weight is defined in §2.3; its use as our evidence factor rests on F. Round-level invariance and the AS2 mixing-time requirement provide context for S3 only. | S1, S2 |

Lit-1 also gives the CLT cross-check for the inclusion coordinates in THM4.md §3.7. The citation verifier assessed the resampling condition; the covariance identification is a separate proof use.

## 3. Proof sketch

Lemma and equation numbers without a source are those of THM4.md; those proofs are unchanged. New material: Lemma 9 and its consequences (Steps 8–9, from F4) and the pooled tail (Step 7, from A4). Each step lists the assumptions it uses.

**Step 0. The run is the ideal sampler.** *(D, I1, I2, I3, I4, I5, S1–S4.)* By D, $I+G$ and $I+(n+1)G$ are positive definite and the residual term of the score is a minimum of nonnegative quadratics plus $2b_0>0$, so every $m(S)$ is positive and finite; $\Omega$ is finite, $\pi_0>0$ and $M_n<\infty$. By I5 every operation of the island is executed. By I4 the grid, $N$ and $L$ are constants; for a fixed-$N$ assertion condition as specified in §1.2. By I2 the next unread uniform after any operation is fresh: sum over the possible stopping indices (Lemma 1(a)). By I1 each operation then has exactly its stated law. In particular the backward sampler draws from $\pi_0$ (I3, Lemma 0): $F_b(k)$ sums the block products at total size $k$, the normaliser is $\bar Z_0$, and the product of the three conditional probabilities telescopes to $\pi_0(S)$.

**Step 1. Structure (Lemma 2).** *(I3, S1, S2.)* (P1) the start particles are iid $\pi_0$. (P2) given the past $\mathcal F_{t-1}$ of the island under analysis, the stage-$t$ particles are iid with law $\Phi_t(f)=\eta_{t-1}(Q_tf)/\eta_{t-1}(g_t)$: the ancestors are iid (S1), and the ancestor and path kernels factor by slot (S2), also when the terminal rounds of different particles are interleaved. At $t=T$ the particle is its whole terminal path. (P3) the $D$ draws from $\pi_0$ of an island are iid $\pi_0$.

**Step 2. Invariance (Lemma 3) and the recording (Lemma 4).** *(S3, S4; I3 for the proposal law).* We prove Lemma 3 from the four kernels of S3. Gibbs samples from the conditional law of the pair of models that differ in $j$. The uniform swap has a symmetric proposal. The neighbour swap has proposal ratio $\lvert N(j)\setminus S\rvert/\lvert N(l)\setminus S'\rvert$, with a positive reverse count because the graph is symmetric. The independence proposal has ratio $e^{\varphi[d(S')-d(S)]}$. For each Metropolis step the accepted flow is the minimum of the two directed proposal flows. Thus each elementary step is reversible for $q_\varphi$, and any order preserves it. At temperature one, condition on the order, which is drawn without looking at the state: from a stationary start the state entering each step has law $\pi$. The recording is made there, before the draw (S4), and summing the conditional inclusion probabilities over the Gibbs pairs gives $\pi(o_j)=\mathrm{PIP}_j$. So a terminal path from a stationary parent has $\mathbb Eh_j=\mathrm{PIP}_j$, with no independence between its four recordings.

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
For $h\equiv1$, $A_T=z_T$, $B_T=0$ and $P=1$, giving the first bound below. For $h\equiv0$, $A_T=0$, $B_T=z_T$ and $P=0$, giving the second. In both cases $z_T$ is $\mathcal F_{T-1}$-measurable, so the final iteration is an identity and $k=T$:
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

**Step 10. Part 4.** *(I3 through (P3), I5, S3, S5; island independence for $RD$.)* I5 and the one independence proposal per round in S3 fix the number $D$ of draws from $\pi_0$ per island. They are iid $\pi_0$ (P3) and each enters the scored set (S5), so the probability that none equals $S$ is $\{1-\pi_0(S)\}^{D}$. Independent islands multiply these probabilities, and $\pi_0(S)\ge\pi(S)/M_n$ gives the exponential form. Every scored model belongs to $\Omega$ (S5, §1.1). Thus once the $\mathrm{HPM}$ is scored it wins in the same total order, with exact comparison (I1).

**Step 11. Part 5.** *(Parts 3, 4; Steps 1, 3, 4 for (d); island independence for the pooled limit.)* (a) At each fixed threshold the tails of part 3 are summable in $N$; the first Borel–Cantelli lemma on any common probability space, then a countable sequence of thresholds tending to zero. The threshold $x/\sqrt N$ gives the rate. (b) The miss probabilities $\{1-\pi_0(\mathrm{HPM})\}^{D}$ are summable. (c) From (a) and the margin $\min_j\lvert\mathrm{PIP}_j-1/2\rvert>0$. (d) Let $f_0=1$, $f_j=h_j-\mathrm{PIP}_j$, $H_t^k=Q_{t+1}\cdots Q_Tf_k$, and
$$\Sigma_{kl}=M_n^2\sum_{t=0}^T\zeta_t^2\operatorname{Cov}_{\mu_t}\big(H_t^k,H_t^l\big).$$
The martingale stopped at any horizon $s$ gives mean-square error at most $(s+1)\lVert f\rVert_\infty^2/N$, hence $z_t\to\zeta_t>0$ and $\Phi_t(f)\to\mu_t(f)$ in probability. For a linear combination of the $f_k$, given the past the scaled increment is a sum of $N$ centred bounded iid terms of size $O(N^{-1/2})$; a third-order expansion of its characteristic function gives a Gaussian factor whose variance tends to a constant. Iterate over the $T+1$ stages, use the continuity theorem, then divide by $c$ and by $z_T\to c$. Independent islands multiply characteristic functions. Details: THM4.md §3.7.

**Step 12. Guarded delivery and random calibration.** *(I1, I2, I4, I5, S6.)* Under I1 the scorer succeeds. Use the same inputs and variates in the two ideal runs. By S6 a completed call executed every operation of I5, even if the clock depends on the history. Intersect each stated fixed-$N$ error event with $C$ and restrict each nonnegative moment integrand to $C$. This gives the joint conclusions of §1.2.

For parts 1–4, conditioning on the frozen calibration leaves the final-stream law unchanged (I2, I4, Lemma 1(b)). For part 5, condition instead on the common grid and $L$ with $N$ a deterministic index. At each $N$ the conditional law of that run is its fixed-design law. The fixed-threshold and discovery bounds are summable at each realised grid, so conditional Borel–Cantelli gives (a)–(c) on any coupling, with the margin for (c). The conditional rate bounds follow at each $N$. The fixed-design CLT in Step 11 gives (d) for these conditional laws, with covariance evaluated at the realised grid and $L$.

**Use of each assumption.** D: 0. I1: 0, 10, 12. I2: 0, 12, and island independence in 6, 7, 9, 10, 11. I3: 0, 1, 2, 10. I4: 0, 3, 12. I5: 0, 5, 10, 12. S1: 1, 3. S2: 1. S3: 2, 3, 10. S4: 2. S5: 10. S6: 12. Every assumption is used.

**What breaks without each.** Without S1 or S2 the offspring of a stage are not conditionally iid, and Steps 6–9 and 11(d) do not apply as written. Without S3 the stage weights no longer telescope to $Z$. Without S4 the recording need not have mean $\mathrm{PIP}_j$. Without I4 (an adaptive grid in the final run) the weights depend on the particles and the identities of part 1 fail in general. Without I5 the identities become one-sided.

## 4. Open points; sources

### 4.1 Open points

- **O1 (new mathematics, for phase 2).** Lemma 9 and its consequences (C1–C3) are new. The proof is in Steps 8–9 and was checked by exact enumeration of all histories of small samplers (Appendix; largest ratio of a left side to its bound $0.99999$). The pooled tail (C4) is a three-line consequence of Lemma 8. Phase 2 must write both out. Fallback: drop C1–C3 together.
- **O2 (constants).** The constant 4 in $\varepsilon_B$ is not optimised. The order $(T+1)M_n\ell/N$ matches the worst case up to a constant and $\ell$. Whether the prescribed moves on regression targets do better through mixing remains open.
- **O3 ($M_n$).** It can be very large and is not observable from a run. The theorem gives consistency and worst-case error, not a run-time error bar.
- **O4 (optional experiment; not needed for any assumption).** I1 and I2 are idealisations, and the code match is by reading. One experiment would test them jointly on the engine: three simulated data sets with $n=60$ and $p\in\{12,16,20\}$, one supplied grid with $T=10$, production $N=2500$ and $R=4$, 500 seeds each, exact values by enumeration; pass if the $z$-statistics of $W_r-1$ and of $W_r\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j$ satisfy $\lvert z\rvert\le3.72$ (51 tests, family level 1%), the sample variance of $W_r$ less three standard errors is at most $V$, and the frequency of $\widehat{\mathrm{HPM}}\ne\mathrm{HPM}$ less three standard errors is at most the bound of part 4. It runs only if HQ approves. No credibility route depends on it.
- **O5 (1M engine).** Not covered (§2.2).
- **O6 (other resampling schemes).** The finite-$N$ arguments appear to need only conditionally independent offspring whose laws average to $\Phi_t$. Not checked, not claimed.
- **O7 (literature).** Sonnet verified the supporting records for S1 and S2 in the versions cited in §2.4. The AS2 comparison carries no Literature route for S3. The journal version of Lit-2 remains optional for the owner.
- **O8 (ledger).** Section 2.3 reproduces the ledger after the round‑1 rulings. Closure of J1-1–J1-7 awaits the judge’s round‑2 review.

### 4.2 Sources used in the proof

As in THM4.md §6: Hoeffding (1963), DOI 10.1080/01621459.1963.10500830; Boucheron, Lugosi and Massart (2013), Lemma 2.2, DOI 10.1093/acprof:oso/9780199535255.001.0001; van der Vaart (1998), Theorem 2.13 and Lemma 2.8, DOI 10.1017/CBO9780511802256. Lemma 9 uses only convexity and Markov's inequality.

### 4.3 Unreachable sources

Not read: the journal version of Lit-2 (reference and DOI above). No route depends on it.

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
