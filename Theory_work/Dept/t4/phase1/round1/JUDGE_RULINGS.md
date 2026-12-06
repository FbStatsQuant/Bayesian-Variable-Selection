IMPORTANT: 7  NITPICK: 10

# Theorem 4, phase 1, round 1: judge rulings (Judge4)

Counts are after merging duplicates: 7 required fixes (J1-1 … J1-7) and 10 nitpicks (N1 … N10). The 25 council remarks are ruled one by one in the table.

Read: `MERGED.md`, `CITE_VERIFY.md`, the three reviews, the protocol and the ledger on main, `THM4.md` at `7eda85a2`, and `Scripts/SMC_BVS/core` in this worktree (no difference from tag `method-v3.1.1-listpip`). Every code claim I rely on below was read in the source.

No pause condition holds: nobody disputes that the statement is true (one clause is ill-posed and is fixed by J1-4), no cap is reached, and no assumption is routed Empirical. I checked the algebra of Lemma 9 and of the bounds that rest on it and found no error; the full proof is phase 2.

## Remark table

| Remark | Council level | Ruling | Item | Reason, in one line |
|---|---|---|---|---|
| CF-1 | important | **IMPORTANT** | J1-1 | Correct. "On $C$ the two runs deliver the same output" uses a property of the guard that no row states, and L-20 is the only row with the completion rule. One clause of CF's proposed row is inaccurate (see CA-2). |
| CA-2 | important | **IMPORTANT** | J1-1 | Correct, checked: `v3_run.R:142` exports the best model before the completion test at `:143`, and `:144` flags it `hpm_incomplete`. So "delivers the uninterrupted run or nothing" is not exact, and the exact-arithmetic qualification of L-20 must stay in the statement. |
| CF-2 | important | **IMPORTANT** | J1-2 | Correct. "Proved" is not a protocol route, and S3 as written assumes the conclusion that Step 2 proves. |
| CN-2 | important | **IMPORTANT** | J1-2 | Same as CF-2. Also correct that Step 2 and Step 10 need the specific kernels, not only invariance. |
| CN-3 | important | **IMPORTANT** | J1-3 | Correct. "If the HPM is scored then $\widehat{\mathrm{HPM}}=\mathrm{HPM}$" needs every scored model in $\Omega$. THM4.md §1.4 had it; the proposal dropped it. |
| CF-8 | minor | **IMPORTANT** | J1-3 | Same as CN-3. It is a hidden premise of part 4, so it is not minor. |
| CA-1 | important | **IMPORTANT** | J1-4 | Correct. The calibration contains $N$; conditioning on it while $N\to\infty$ is undefined. The part 5 version needs a hypothesis the statement does not give. |
| CN-4 | important | **IMPORTANT** | J1-4 | Same as CA-1. One sub-point is only half right: Step 12 lists I4, and L-14 itself carries the independence, so I2 is not missing in substance; add it to the header anyway. The measurability detail is phase 2. |
| CF-9 | minor | **IMPORTANT** | J1-4 | Same as CA-1. |
| CN-1 | important | **IMPORTANT** | J1-5 | Correct on all three points. The Literature route must be recorded as the verifier found it. Credibility of S1 and S2 does not fail, because route F stands alone. |
| CF-4 | minor | **IMPORTANT** | J1-5 | Same as CN-1 (location of Lemma A.3; "either suffices"). |
| CF-5 | minor | **IMPORTANT** | J1-5 | Same as CN-1 (Lit-2 read on arXiv v3 only). |
| CA-3 | minor | **IMPORTANT** (literature part) | J1-5 | Same as CN-1. Its S3 clause is handled by the route text of J1-2. |
| CF-7 | minor | **IMPORTANT** | J1-6 | Correct. L-14 and L-15 must change anyway (J1-4, J1-1); L-11 and L-13 carry a section pointer that is wrong in the new file and a code claim inside an assumption. Only Theorem 4 uses these rows. |
| CN-6 | minor | **IMPORTANT** | J1-6 | Same as CF-7. |
| CN-5 | minor | **IMPORTANT** | J1-7 | Both points correct, checked (`cpp/v3_engine.h:126, 128`; `v3_fit.R:43–48, 65, 114–115, 144–145`). Two conformance claims are inexact as written. |
| CF-11 (iii) | minor | **IMPORTANT** | J1-7 | Same as CN-5, second point. |
| CA-5 (conformance split) | minor | **IMPORTANT** | J1-7 | Same as CN-5, first point: the recorded value is exact only under I1. |
| CF-3 | minor | NITPICK | N1 | The pooled claims follow from listed rows: each island is a function of its own stream by I3, S1, S2, and L-12 defines independent islands. I add "of its island's stream" to S2 and L-13. No separate row. |
| CF-6 | minor | NITPICK | N2 | Correct, but the sentence is a comparison, not a route. Replaced by the route text of J1-2. |
| CF-10, CA-6 | minor | NITPICK | N3 | The paragraph already names its class ("finite targets with arbitrary invariant moves") and says "worst case". Recommended: begin the last sentence with "Over this class,". S5 is credible (CA-6); no change beyond J1-3. |
| CF-11 (i) | minor | NITPICK | N4 | Correct. Give full paths in rows D and I3. |
| CF-11 (ii) | minor | NITPICK | N5 | Correct, checked: the reported case $a=0.05$ is `v3_run.R:155`. Add the location. |
| CF-12 | minor | NITPICK | N6 | A reason in the change table, not a claim. Reword to the worst-case fact. |
| CA-4 | minor | NITPICK | N7 | Correct and useful for phase 2: $\mathcal F_{t-1}$ is the history of the one island under analysis. No assumption changes. |
| CA-5 (timing) | minor | NITPICK | N8 | Correct: $o_j$ depends on $S\setminus\{j\}$ only, so the recording is the same before and after the draw. S4 stays as the definition of the statistic. |
| CN-7 (1) | minor | NITPICK | N9 | The sentence is literally correct (it transfers "probability bounds for an error event" only). The clarification is included in the paragraph of J1-1. |
| CN-7 (2) | minor | NITPICK | N10 | Correct: the second bound of (9.4) is the case $h\equiv0$ ($A_T=0$, $B_T=z_T$, $P=0$). Fix the sketch. |

Remarks ruled wrong: none in full. Two sub-points are inexact: CF-1's row clause "a call that stops delivers no primary estimate" (it returns a best model flagged incomplete), and CN-4's "Step 12 omits the independence" (I4 carries it).

## Required fixes

**J1-1. The guard gets a row; the guarded-delivery paragraph is about two ideal runs.** (CF-1, CA-2)
1. Add row S6 (text in the ledger table). Route F: design of the method, by construction.
2. Replace the paragraph "Guarded delivery" of §1.2 by:
   > **Guarded delivery.** The engine's final call has a time guard (S6). Take the guarded ideal call: the same call under (I1)–(I4), with the same inputs and streams as the uninterrupted run. Let $C$ be the event that it returns with completed status. On $C$ the two runs deliver the same output (S6). So every probability bound above for an error event at a fixed $N$ (parts 1–4 and the two bounds of part 5(a)) bounds the joint probability of $C$ and that error. With delivered quantities counted as zero off $C$: $\mathbb E[\mathbf 1_CW_\ast]\le1$, $\mathbb E[\mathbf 1_CW_r\widehat{\mathrm{PIP}}_{r,j}]\le\mathrm{PIP}_j$ and $\mathbb E[\mathbf 1_C(W_\ast-1)^2]\le V$ ($V/R$ for the pooled estimate with independent islands). Nothing is claimed conditionally on completion, and nothing for a stopped call: it returns no evidence or inclusion estimate, and its best model is flagged incomplete. Both runs are ideal; finite-precision behaviour is outside these statements.
3. Step 12 lists (I1, I2, I4, I5, S6). "Use of each assumption" gains "S6: 12".
4. §2.2: add a conformance row for S6, "Yes, given I1": `cpp/v3_runtime.h:21–27` (the check reads the clock, appends a record and returns a flag); checkpoints at `cpp/v3_engine.h:335–338` and `cpp/v3_core.cpp:451, 459, 480`; status at `cpp/v3_core.cpp:413, 509`; the numerical-failure route (`:483–484`) is impossible under I1. Gap (3) of "Gaps, plainly" is reworded to match item 2.

**J1-2. S3 is the definition of the moves; invariance and the recording identity are derived.** (CF-2, CN-2; wording of CF-6 and CA-3)
1. S3 takes the text in the ledger table. Its route cell reads: "F: the transition design of the method, by construction. Round-level invariance is the setting of Marion et al. (arXiv:1803.09365v3, §2.2); step-level invariance and the blind order are extra and are proved (Lemma 3). No mixing time is assumed, unlike AS2. No Literature route is claimed."
2. S4 keeps its text. Its route cell reads: "F: definition of the reported inclusion estimate."
3. §2.1 gains two lines tagged "(derived), no row", beside the finite model space: "Each step of S3 is reversible for $q_\varphi$, so any order preserves it (Lemma 3)" and "A terminal path from a stationary parent has $\mathbb Eh_j=\mathrm{PIP}_j$ (Lemma 4)".
4. §1.1 writes the four kernels out (the text of S3) instead of pointing to THM4.md §1.2.
5. Step 2's header becomes "(S3, S4; I3 for the proposal law)", and its first sentence says that it proves Lemma 3 from the kernels of S3.

**J1-3. Every scored model is in $\Omega$.** (CN-3, CF-8)
1. S5 takes the text in the ledger table.
2. §1.1 "Reported": "$\widehat{\mathrm{HPM}}$, the $\succ$-largest scored model; every scored model lies in $\Omega$." Step 10's last sentence cites it.
3. §2.2 row S5 adds: other scored models (block tables, models inherited from the calibration, move candidates, search models) are feasible: `cpp/v3_score.h:230`, `cpp/v3_start.h:92`, `cpp/v3_core.cpp:425`, `cpp/v3_engine.h:116, 397`; inherited models are scored without the run's cache or any variate (`cpp/v3_core.cpp:419–429`). Export location becomes `v3_run.R:141–142`.

**J1-4. Random calibration: parts 1–4, and a separate, explicit sentence for part 5.** (CA-1, CN-4, CF-9)
1. Replace the paragraph "Random calibration" of §1.2 by:
   > **Random calibration.** If the calibration (grid, $N$, $L$) is random and independent of the final streams, parts 1–4 hold conditionally on it. In part 5, $N$ is a deterministic index. If the grid and $L$ are random and the same for every $N$, and for each $N$ the final streams of the run with $N$ particles are independent of them, then part 5 holds conditionally on the grid and $L$: (a)–(c) hold almost surely, and in (d) the conditional laws converge to $\mathcal N_{p+1}(0,\Sigma)$ ($\Sigma/R$ for the pooled vector with independent islands), with $\Sigma$ computed at the realised grid and $L$.

   The provers may instead drop the second and third sentences and claim nothing for part 5 under a random calibration. They may not keep "parts 1–5".
2. Step 11 or Step 12 gives the two-line argument for the part 5 sentence (conditional tail bounds at each $N$, summable at each realised grid; conditional Borel–Cantelli; the conditional law at each $N$ is the fixed-grid law).
3. L-14 takes the text in the ledger table (the sentence "they hold conditionally on $\mathcal C$" leaves the row).

**J1-5. The Literature records match `CITE_VERIFY.md`.** (CN-1, CF-4, CF-5, CA-3)
1. S1 route cell: "F: design choice fixed in the code; it defines the resampling law and $\hat Z_r$. L, supporting: Chopin (2004), Theorem 1 (hypothesis), §2.1 (selection step) and the proof of Lemma A.3 (IMS reprint arXiv:math/0508594v1, pp. 7, 4–5, 19) for the multinomial ancestor law at every iteration; Marion, Mathews and Schmidler, arXiv:1803.09365v3, §2.2 step (ii) and §2.3 (pp. 3–4) for multinomial resampling at every stage with no resampling after the last move. The use of the average weight as the evidence factor rests on F." Delete "Either suffices".
2. S2 route cell: "F: by construction from fresh variates. L, supporting, same form: Marion, Mathews and Schmidler, arXiv:1803.09365v3, §2.2 step (iii) and the product law of §2.3 (pp. 3–4)."
3. §2.4: both items marked "VERIFIED (`CITE_VERIFY.md`)"; Lit-1 item (c) reads "the proof of Lemma A.3 uses conditionally independent multinomial offspring"; the sentence "Lemma A.3 was named by A4; I have not read it" is deleted; Lit-2 is cited as the arXiv v3 manuscript, "published as *Ann. Statist.* 51(3), 1357–1375, DOI 10.1214/23-AOS2295; the journal version was not read".
4. O7 is updated to the completed verification. §4.3 reads: "Not read: the journal version of Lit-2 (reference and DOI above). No route depends on it."
5. For the manager, to pass to the owner under the protocol: J. Marion, J. Mathews and S. C. Schmidler (2023), "Finite-sample complexity of sequential Monte Carlo estimators", *The Annals of Statistics* 51(3), 1357–1375, DOI 10.1214/23-AOS2295. Fetching it is optional: S1 and S2 stand on route F.

**J1-6. Rows L-11, L-13, L-14, L-15 become self-contained.** (CF-7, CN-6)
The four rows take the texts in the ledger table (tag CHANGES). What leaves each row moves as follows: the positivity sentence of L-11 becomes a "(derived)" line of §2.1 (Step 0 proves it from D); the code sentence of L-13 stays in the conformance table; the guard and preflight sentences of L-15 are covered by S6 and the conformance table. L-13 names "Lemma 0": the phase-2 file keeps that label.

**J1-7. Three conformance claims are made exact.** (CN-5, CF-11 (iii), CA-5)
1. Row S4: "Yes, given I1". The order of recording and draw holds as coded (`:128–131`, `:354–356`); the recorded value is the exact $o_j$ and the estimate its exact mean only under I1 (`:126`, `:364`; `v3_run.R:162`).
2. Row I5, preflight: "memory preflight and, in the default v3.1 mode, a timed worst-case estimate of the last search, both before the final streams are read (`v3_fit.R:43–48, 65, 114–117, 144–147`)".
3. Row I5, stopped call: "A stopped call returns a non-completed status with no evidence, inclusion or median-model estimate (`v3_run.R:108–114, 143–149`). It still returns the best model scored so far, flagged `hpm_incomplete` (`:142, 144`); that is not a delivered estimate."

Nitpicks N1–N10 are optional. N4, N5, N6 and N10 are one-line edits and should be made in the same pass.

## Ledger rulings

Route F is accepted for every row below (all three council members accept it, and I agree). Each row's test is: the route as stated, and for the algorithm rows the conformance read of §2.2 at the tag, which the council confirmed line by line. A status becomes "passed" when I rule the J1 item named in the last column resolved in round 2; rows with "none" can be marked passed now.

| Row | Proposal | Ruling | Exact text | Open item |
|---|---|---|---|---|
| L-11 (I1) | uses, unchanged | **ACCEPT WITH TEXT** (CHANGES L-11) | **(I1) Exact arithmetic.** Scores, tables, $\bar Z_0$, weights, probabilities, cumulative sums and comparisons are exact. | J1-6 |
| L-12 (I2) | uses, unchanged | **ACCEPT** | unchanged | none |
| L-13 (I3) | uses, unchanged | **ACCEPT WITH TEXT** (CHANGES L-13) | **(I3) Exact block sampling.** Every start draw and every independence proposal is one call of the backward sampler of Lemma 0, with fresh variates of its island's stream. Under (I1) and (I2) each call returns a model with law $\pi_0$, and successive calls within one island are independent. | J1-6 |
| L-14 (I4) | uses, unchanged | **ACCEPT WITH TEXT** (CHANGES L-14) | **(I4) Frozen calibration.** The grid, $N$, $L$ (and the blocks, tables and graph, which depend on the data only) are fixed before the final streams are read and are independent of them. | J1-4, J1-6 |
| L-15 (I5) | uses, unchanged | **ACCEPT WITH TEXT** (CHANGES L-15) | **(I5) Uninterrupted final experiment.** The ideal run is continued through all bridge stages, terminal rounds and searches; no operation is skipped. | J1-1, J1-6 |
| L-17 (D) | uses, unchanged | **ACCEPT** | unchanged | none |
| L-16 | REMOVE | **ACCEPT** | none | none. Scope statement; no step uses it; the scope sentence is in §1.2. |
| L-18 | REMOVE | **ACCEPT** | none | none. Duplicate of L-14. |
| L-19 | REMOVE | **ACCEPT** | none | none. Duplicate of L-11 and L-12. |
| L-20 | REMOVE | **ACCEPT**, in the same ledger update that writes S6 | none | J1-1. Its completion rule goes to S6; its exact-arithmetic qualification goes to the paragraph of J1-1. |
| L-21 | REMOVE | **ACCEPT** | none | none. Duplicate of L-16. |
| S1 | NEW | **ACCEPT WITH TEXT** | **(S1) Multinomial resampling at every stage.** At every stage $t=1,\dots,T$, including the last, the evidence factor $N^{-1}\sum_lG_t(X_{t-1}^l)$ is computed first; then the $N$ ancestors are drawn independently with replacement, each equal to $k$ with probability $G_t(X_{t-1}^k)/\sum_lG_t(X_{t-1}^l)$. There is no resampling after stage $T$. | J1-5 (evidence cell) |
| S2 | NEW | **ACCEPT WITH TEXT** | **(S2) Independent moves.** Given the ancestors and the previous population, each slot is moved with fresh variates of its island's stream, by a kernel that depends only on that slot's own state and on the frozen settings. | J1-5 (evidence cell) |
| S3 | NEW | **ACCEPT WITH TEXT** (the proposed text is rejected) | **(S3) The moves.** Let $\gamma_\varphi=\gamma_0e^{\varphi d}$ on $\Omega$ and $\gamma_\varphi=0$ outside. A round at temperature $\varphi$ applies the following $p+B+2$ steps, each once, in an order drawn uniformly among all orders without looking at the state. (i) Gibbs $j$, for each $j\in[p]$: move to $S\cup\{j\}$ with probability $o_j(S,\varphi)=\gamma_\varphi(S\cup\{j\})/\{\gamma_\varphi(S\cup\{j\})+\gamma_\varphi(S\setminus\{j\})\}$ and to $S\setminus\{j\}$ otherwise. (ii) Uniform swap: if $\lvert S\rvert\in\{0,p\}$ stay; otherwise draw $j$ uniformly in $S$ and $l$ uniformly outside $S$, propose $S'=S\setminus\{j\}\cup\{l\}$ and accept with probability $1\wedge\gamma_\varphi(S')/\gamma_\varphi(S)$. (iii) Neighbour swap, $B$ times, on a symmetric graph with neighbourhoods $N(\cdot)$: if $S=\emptyset$ stay; otherwise draw $j$ uniformly in $S$; if $N(j)\setminus S=\emptyset$ stay; otherwise draw $l$ uniformly in $N(j)\setminus S$, propose $S'=S\setminus\{j\}\cup\{l\}$ and accept with probability $1\wedge\dfrac{\gamma_\varphi(S')}{\gamma_\varphi(S)}\cdot\dfrac{\lvert N(j)\setminus S\rvert}{\lvert N(l)\setminus S'\rvert}$. (iv) Independence proposal: draw $S'$ from $\pi_0$ (I3) and accept with probability $1\wedge e^{\varphi[d(S')-d(S)]}$. | J1-2 |
| S4 | NEW | **ACCEPT** | as proposed | J1-2 (route cell), J1-7 (conformance) |
| S5 | NEW | **ACCEPT WITH TEXT** | **(S5) Scoring.** Every start draw and every independence proposal enters the scored set, also when the proposal is rejected or its score is reused. Every scored model lies in $\Omega$; the scored set may contain other models (block-table models, models inherited from the calibration, move candidates, search models). $\widehat{\mathrm{HPM}}$ is the $\succ$-largest scored model. | J1-3 |
| S6 (CF-1) | NEW, proposed by the council | **ACCEPT WITH TEXT** (CF's clause on what a stopped call delivers is dropped: inexact, and no step uses it) | **(S6) Time guard.** The guarded final call differs from the uninterrupted run only in that it may stop at a checkpoint. Checkpoints come after each bridge stage of each island and after each search. A checkpoint reads the clock and decides only whether to stop: it reads no variate and changes no particle, weight, evidence factor, recording or scored model. Under (I1), a call that returns with completed status was stopped at no checkpoint and has executed every operation of the uninterrupted run, with the same variates. | J1-1 |
| L-15 carrying the guard text (CF-1, alternative) | CHANGES, proposed by the council | **REJECT** | none | I5 defines the experiment; the guard is an algorithm property, like S1–S5. |
| "Independent islands" as its own row (CF-3) | NEW, proposed by the council | **REJECT** | none | L-12 states it, "only where stated"; the non-interaction follows from I3, S1, S2. |
| S1 with S2, S3 with S4 combined (§2.3, last line) | optional | **REJECT** | none | The routes and uses differ; five rows stay separate. |

No row L-01…L-10 is touched. Rows L-11, L-13, L-14, L-15 change, so the manager marks Theorem 4 REVISIT on them; no other theorem uses them.
