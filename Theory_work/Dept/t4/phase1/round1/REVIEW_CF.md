Overall: The assumptions are credible and every engine line reference I checked is correct at the tag, but two things should be fixed before the ledger is written (the guarded-delivery paragraph rests on a guard property that no row states, and S3/S4 are routed as "proved", which is not a protocol route), plus ten minor corrections; I found no false statement.

# Theorem 4, phase 1, round 1: review CF (Council-Fable4)

Scope: credibility of the assumptions only (`BRIEF_COUNCIL.md`). Read: `MERGED.md`, `CITE_VERIFY.md`, the protocol and ledger on main, `THM4.md` at `7eda85a2`, and `Scripts/SMC_BVS/core` (the worktree copy is identical to tag `method-v3.1.1-listpip`, commit `7100bb3b`: `git diff --stat` is empty). Not read: the drafts, other reviews.

## Remarks

### CF-1 [important] The guarded-delivery paragraph uses a guard property that no row states; removing L-20 deletes the only row text that carries it

- **Location.** §1.2 "Guarded delivery"; §2.1 row I5; §2.3 rows L-15 (unchanged) and L-20 (REMOVE); Step 12.
- **Problem.** Step 12 lists (I1, I4, I5), but the claim "on $C$ the two runs deliver the same output" needs three algorithm properties that are in none of them:
  1. a time checkpoint reads the clock only (no variate, no change to a particle, weight, evidence factor, recording or scored model);
  2. a call that stops delivers no primary estimate;
  3. a call that returns completed has executed every operation.

  L-15 only points to them ("Section 3.8 couples this experiment…"), and that section number will not exist in the new file. L-20 is the one row that states the completion rule ("completes when it returns `status == "completed"`"). It is not only a duplicate of L-15 plus a conclusion, so its removal is not safe as proposed.
- **Why it matters.** The paragraph is now inside the statement (change C9). By the proposal's own standard (one row per algorithm property that the proof uses, S1–S5), a part of the statement rests on an unlisted property. It is also the property that links the theorem to what the engine actually delivers (gap 3 of §2.2).
- **Fix.** Add one row, route F (design of the method), with the conformance evidence already in the I5 row (I checked it: `cpp/v3_runtime.h:18–27`; `cpp/v3_engine.h:335–338`; `cpp/v3_core.cpp:451, 459, 480`; `v3_run.R:108–114, 141–149`; preflight `v3_fit.R:115–117`):

  > **(S6) Time guard.** The final call can stop only at its checkpoints: after each bridge stage of each island and after each search. A checkpoint reads the clock and nothing else: it reads no variate and changes no particle, weight, evidence factor, recording or scored model. A call that stops at a checkpoint delivers no primary estimate. A call that returns with completed status has executed every operation of the uninterrupted run. The memory preflight is made before the final streams are read.

  Then L-20 can be removed, and Step 12 lists (I1, I4, I5, S6). Alternative: CHANGES L-15 to carry this text.

### CF-2 [important] S3 and S4 are routed "proved"; that is not one of the three routes, and it is inconsistent with the "(derived), no row" treatment of the finite model space

- **Location.** §2.1 rows S3, S4 and "(derived)"; §2.3 rows S3, S4.
- **Problem.** The route cells say "Proved (Lemma 3 of THM4.md)" and "A proved identity (Lemma 4 of THM4.md)". The protocol has Literature, Fundamental, Empirical. A property proved from the definition of the sampler is not an assumption; the proposal says so itself for the finite model space ("proved consequence… no row"). The exact text of S3 asserts the conclusion ("leaves $q_\varphi$ invariant"), while what is actually assumed, and what the conformance check reads in the code (`cpp/v3_engine.h:113–192`), is the definition of the four kernels with their acceptance ratios. That definition is in no row and not in the statement either ("kernels: THM4.md §1.2, unchanged").
- **Why it matters.** The safe stop of phase 1 needs "a passed test recorded in the ledger" for every row. For S3 as written the test is the proof of Lemma 3, which is phase-2 material. The judge cannot fill the row cleanly.
- **Fix.** Make S3 definitional, route F (by construction), and move invariance to the sketch as derived, exactly as for the finite model space:

  > **(S3) The moves.** A round at temperature $\varphi$ applies, in a uniformly random order drawn without looking at the state, the $p+B+2$ steps: Gibbs $j$ (draw from the conditional law of $\{S\cup\{j\},S\setminus\{j\}\}$ under $q_\varphi$; stay if $S\cup\{j\}\notin\Omega$), the uniform swap (accept with probability $1\wedge\gamma_\varphi(S')/\gamma_\varphi(S)$), the neighbour swaps on a symmetric graph (accept with probability $1\wedge\frac{\gamma_\varphi(S')}{\gamma_\varphi(S)}\frac{\lvert N(j)\setminus S\rvert}{\lvert N(l)\setminus S'\rvert}$) and the independence proposal from $\pi_0$ (accept with probability $1\wedge e^{\varphi[d(S')-d(S)]}$).

  "(derived) Each step is reversible for $q_\varphi$ (Lemma 3)" then sits beside the finite-model-space line. S4's exact text is already definitional; only its route cell should read "F: definition of the estimator", with the identity $\mathbb Eh_j=\mathrm{PIP}_j$ listed as derived (Lemma 4). The kernels should also be written in §1.1, since the deliverable is a statement readable on its own.

### CF-3 [minor] Independent islands: the proof also needs that islands do not interact, and the hypothesis has no row of its own

- **Location.** §2.1 row I2; merge-notes conflict table (first row); Steps 6, 7, 9, 10, 11.
- **Problem.** L-12 defines "independent islands" as independence of the $R$ streams. The conclusions ($V/R$, the exponent $RN$, the product bound of part 4, the pooled limit) need independence of the island outputs, so they also need: island $r$'s pair $(\hat Z_r,\widehat{\mathrm{PIP}}_{r,\cdot})$ and its $\pi_0$ draws are functions of stream $r$ and the frozen settings only. S2 is about slots within one island. The engine evidence exists but sits under S2 (shared cache, ledger, scratch particle, accumulator reset at `cpp/v3_engine.h:350`; islands run serially, `cpp/v3_core.cpp:443–452`).
- **Why it matters.** The brief lists "independent islands (where used)" as a separate assumption. In one row with the iid stream and the calibration independence, the ledger cannot give it its own test and status, though it is optional and the other two are not.
- **Fix.** Either a short NEW row ("**Independent islands (optional).** The $R$ streams are independent, and each island's reported values and $\pi_0$ draws are functions of its own stream and the frozen settings only. Used only for $V/R$, the exponent $RN$, the bound with $RD$ and the pooled limit."), or add the second clause to S2 and move the cross-island conformance evidence to it.

### CF-4 [minor] S1, Literature route: one location is wrong and "either suffices" overstates what the papers back

- **Location.** §2.1 row S1; §2.4 Lit-1 item (c); `CITE_VERIFY.md` Lit-1a, Lit-1c.
- **Problem.** (i) The verifier corrects item (c): Lemma A.3 of Chopin (2004) states a limit, and the conditionally independent multinomial offspring appear in its proof (p. 19) and in the remark on p. 8, not as a stated condition. (ii) The verifier records that the sentence of S1 "the evidence factor of the stage is taken before the draw" has no counterpart in Lit-1, and in Lit-2 the average weight $\hat w_s$ is only defined, not used as an estimator. So the Literature route covers the ancestor law, "every stage" and "no resampling after the last stage" (Lit-2); the evidence-factor sentence rests on F alone.
- **Why it matters.** The ledger's evidence cell must say exactly what each source backs.
- **Fix.** Cite Lit-1 as "Theorem 1 (hypothesis), §2.1 (definition), proof of Lemma A.3". Replace "Either suffices" by "L for the resampling law; F for the evidence factor, which is the definition of $\hat Z$". Cleaner still: move the evidence-factor sentence out of S1 into the definition of the sampler, where §1.1 step 2 already has it.

### CF-5 [minor] Lit-2 was verified on the arXiv manuscript, not on the journal version

- **Location.** §2.4 Lit-2; `CITE_VERIFY.md` Lit-2 "Version read" and final line.
- **Problem.** The reference is given as *Ann. Statist.* 51(3), but the quotes, page numbers (p. 3, p. 5) and the labels AS1–AS3 are those of arXiv:1803.09365v3, the submitted manuscript. The published text was not read.
- **Why it matters.** The credibility rule asks for the page and condition number of the paper cited. S1 and S2 also have route F, so nothing depends on it.
- **Fix.** Cite the locations as "arXiv:1803.09365v3, p. 3 and p. 5", or have the owner fetch the journal version and let the verifier confirm the numbering.

### CF-6 [minor] S3 against Lit-2: "we assume less" is not exact, and the round-level half has a recorded Literature match

- **Location.** §2.1 row S3 ("Published conditions of this kind are stronger… we assume less"); `CITE_VERIFY.md` Lit-2b.
- **Problem.** Against AS2, S3 asks less (no mixing time). But S3 also asks more than the paper's setting in one direction: invariance of every elementary step and an order drawn without looking at the state, where the paper has invariance of the stage kernel only. The proposal says this itself ("invariance of the whole round would not be enough"). The verifier already recorded the paper's sentence "we are given a collection of $\mu_s$ invariant Markov transition kernels $K_1,\dots,K_S$" (§2.2, p. 3 of v3), which matches in form what Step 3 uses.
- **Why it matters.** A reader could take "we assume less" as a claim that S3 is implied by a published condition. It is not.
- **Fix.** Write: "Round-level invariance (used in Step 3) is the setting of Marion et al., §2.2. Step-level invariance and the blind order (used only for the recording, Step 2) are extra; they hold by construction (Lemma 3). No mixing time is assumed, unlike AS2."

### CF-7 [minor] The unchanged rows L-11, L-13, L-14, L-15 point to sections of THM4.md and mix in engine claims

- **Location.** §2.3 rows L-11 ("Section 1.1 gives…"), L-13 ("as checked in §1.6", "The production start…"), L-14 ("Lemma 1(b)"), L-15 ("Section 3.8 couples…").
- **Problem.** The rows are kept word for word, so they keep pointers to the section and lemma numbers of the old file, and L-13 states a fact about the production code inside an assumption about the ideal algorithm. The merge note gives "nothing is marked REVISIT" as the reason not to touch them, but only Theorem 4 uses rows L-11…L-21, so a change costs nothing.
- **Why it matters.** The end-of-phase check compares the theorem file with the ledger word for word. It will pass with pointers that lead nowhere unless the phase-2 file keeps the old numbering.
- **Fix.** Either state in the proposal that the phase-2 file keeps §1.1, §1.6, §3.8, Lemma 0 and Lemma 1(b) under those numbers, or propose CHANGES for the four rows that drops the pointers and moves the code sentence of L-13 to the conformance table.

### CF-8 [minor] S5 does not say that the scored set lies in $\Omega$

- **Location.** §2.3 row S5; part 4; Step 10.
- **Problem.** "If the $\mathrm{HPM}$ is scored then $\widehat{\mathrm{HPM}}=\mathrm{HPM}$" needs every scored model to be in $\Omega$. THM4.md §1.4 said $\mathcal S\subseteq\Omega$; the proposed text of S5 does not. The engine's scored set also holds table models, models inherited from the calibration and local-search models (`cpp/v3_core.cpp:408, 419–429, 456, 476`); all are feasible (`:425`; `cpp/v3_start.h:92`; `cpp/v3_engine.h:397`), but the conformance row does not mention them.
- **Why it matters.** A hidden premise of part 4, and with a random calibration the scored set depends on the calibration.
- **Fix.** Add to S5: "The scored set is a subset of $\Omega$; it may contain other models (block tables, models inherited from the calibration, search models)." Add the three code locations to the conformance row. (I checked the reuse claim: the cache and ledger are created at `cpp/v3_core.cpp:407–411`; inherited and table models are offered without entering the cache, so every cache hit was offered earlier in the same run.)

### CF-9 [minor] "Random calibration: parts 1–5 hold conditionally" does not fit part 5

- **Location.** §1.2 "Random calibration"; part 5; row I4.
- **Problem.** The calibration contains $N$ (L-14), and in the engine $N$ is random through the tier chosen by the calibration (`v3_calib.R:185–186`). Part 5 lets $N\to\infty$ with the grid and $L$ fixed. "Conditionally on the calibration" is then undefined for part 5. THM4.md §3.8 made the transfer for the bounds only.
- **Why it matters.** It is the one place where the statement goes beyond what I4 supports.
- **Fix.** "Parts 1–4 hold conditionally on it. Part 5 holds conditionally on the grid, the blocks and $L$ when these are random, independent of all final streams, and do not vary with $N$."

### CF-10 [minor] The "Worst case" paragraph is about a class of samplers that the listed assumptions do not define

- **Location.** §1.2 "Worst case".
- **Problem.** "$V$ cannot be improved… over finite targets with arbitrary invariant moves" and the $T=1$ lower bound hold for abstract positive weights with identity moves (THM4.md checks 2 and 3). They are not statements about valid data with the method's score, blocks and moves, and nothing shows that such weights arise there.
- **Why it matters.** Inside the theorem, "needed in the worst case" reads as a property of the method under D, I1–I5, S1–S5.
- **Fix.** Move the paragraph to a remark after the theorem, or begin it with "Among all samplers on a finite space with multinomial resampling and invariant moves (not only those of the method)…".

### CF-11 [minor] Conformance table: three small corrections

- **Location.** §2.2.
- **Problem.** (i) The convention "a bare line range is in `cpp/v3_engine.h`" is broken in row D (`:65–70`, `:145–159, 175–187, 203–237` are in `cpp/v3_score.h`) and row I3 (`:101–150`, `:158–176` are in `cpp/v3_start.h`). Read that way they are correct. (ii) Part 1 says "the run reports the case $a=0.05$"; the table gives no location. It is `v3_run.R:155` (`log_Z_lower95`). (iii) "Memory preflight" (`v3_fit.R:115–117`) also contains a timed worst-case estimate for the last search (`v3_fit.R:43–48, 61–66`). It is made before the final streams exist, so nothing changes, but the description should say so.
- **Why it matters.** The end-of-phase check and later readers follow these references literally.
- **Fix.** Full paths in rows D and I3; add the `v3_run.R:155` reference; one clause on the preflight.

### CF-12 [minor] Reason for C1: "M_n is large in practice" has no v3 source in the proposal

- **Location.** §1.3, row C1.
- **Problem.** The only numbers behind this sentence that I found are in THM4.md Remarks 4.0 and 4.2, which C10 omits because two of them quote the 1M engine.
- **Why it matters.** The brief asks that the 1M engine stay out of every claim, including reasons.
- **Fix.** Reword as the worst-case fact ("the worst case needs $N$ of order $M_n$, and the old part 3 needed $M_n^2$"), or cite a v3-only measurement.

## Checked, no remark

- **D (L-17), I1 (L-11), I2 (L-12), I3 (L-13), I4 (L-14), I5 (L-15): route F accepted.** Valid data is a checkable condition on the data in hand. Exact arithmetic and ideal uniforms are the standing idealisation of Monte Carlo theory; both verified papers work under it (Lit-2 defines its probability space by exact product kernels, p. 4). No assumption needs an experiment. O4 is correctly kept out of every route.
- **Removals.** L-16, L-18, L-19, L-21: safe, no step uses them, and the scope sentence stays in the theorem. L-20: safe only with CF-1.
- **Finite model space as derived, no row:** correct; Step 0 proves it from D, also for collinear columns.
- **Engine conformance.** I checked every file and line range of §2.2 against the tag. All are correct, subject to CF-11. Points checked in particular: fixed grid with no adaptation in the final run (`cpp/v3_engine.h:268–273, 306–308`; `cpp/v3_core.cpp:446`); resampling at every stage with no trigger (`:324`); recording before the draw (`:128–131`); the infeasible Gibbs addition records $0$ and does not read the scratch particle (`:116–131`); one final call, tier chosen inside the calibration (`v3_calib.R:150–159`, `v3_fit.R:162`); blocks and graph use no random numbers; the checkpoint only reads the clock (`cpp/v3_runtime.h:21–27`). The "No (idealisation)" labels for I1 and I2 and "Guarded" for I5 are the right ones.
- **1M engine.** No claim is made for it anywhere in the statement, assumptions or conformance table (CF-12 concerns a reason only).
- **Statement.** I verified the algebra of Lemma 9 and of every new bound that rests on it (the two evidence tails, the inclusion tail $e^{-Ns^2/(4(T+1)M_n)}$, $\varepsilon_B$, $E_2$, the bias bound $3(T+1)M_n/N$, the pooled forms with $RN$, the second rate bound of part 5(a)). I found no error. The Appendix script runs as given and prints `0.9999892349365658`. Each new part rests on Steps 1, 3, 4, hence on I3, S1, S2, S3 (and S4 for the inclusion estimates), as claimed. On O6: independent offspring whose laws average to $\Phi_t$ do seem to suffice for Lemma 9, Lemma 8 and the variance bound; this is not needed for v3, which resamples multinomially.
