IMPORTANT: 25  NITPICK: 2

# Theorem 4 pipeline — Judge rulings, round 1

2026-12-04. Draft: `UNIFIED.md`. Reviews: `REVIEW_CF.md` (11 remarks), `REVIEW_CA.md` (9), `REVIEW_CN.md` (7); 27 remarks in all.

Method. Every remark was checked against the draft. Every code claim was checked in `Scripts/SMC_BVS/core` of this worktree (`v3_engine.h:80–368`, `v3_start.h:60–176`, `v3_blocks.h`, `v3_core.cpp:389–518`, `v3_runtime.h`, `v3_score.h:25–75, 170–240`, `v3_ledger.h:80–115`, `v3_run.R`, `v3_fit.R:125–177`) and every number against `inputs/START_MASS_2026-12-01.md` §1. The council's own tags were ignored.

No remark finds a false inequality in parts 1–4 or in Remark 4.1. The 25 IMPORTANT remarks reduce to 10 required fixes: one notation clash that makes a display of Lemma 5 false as written, three on the match to the engine, two on bounds weaker than the proof gives, two on the wording of Remarks 4.0 and 4.2, two on citations.

A remark with several sub-points is counted once: IMPORTANT if at least one sub-point must be acted on. Sub-points ruled NITPICK inside an IMPORTANT remark are listed in the last section and are dropped.

## Rulings

| Remark | Ruling | Reason |
|---|---|---|
| CF-1 | IMPORTANT (J1-5) | Correct, re-derived: the proof gives $(M_n-1)\{1-(1-1/N)^T\}$, strictly below (R1) for $T\ge2$, at the cost of two lines. |
| CF-2 | IMPORTANT (J1-7) | The "So when $M_n$ is large…" sentence has no $N$; it is proved only for $N=T=1$ and is false for $N\gg T(M_n-1)$ (part 2 with Cantelli). |
| CF-3 | IMPORTANT (J1-2) | The convention for the guarded run covers probability bounds only; parts 1 and 2 (an equality and a moment bound) have no reading. |
| CF-4 | IMPORTANT (J1-2) | Confirmed in the code: three time checkpoints and a `NumericalFailure` route, no memory check in the final run; "completes" is not defined. |
| CF-5 | IMPORTANT (J1-3) | Confirmed in the code: `run_island_s` has a supplied-start branch and an adaptive-grid branch, and the recording accumulator is shared; the table does not say why the island is still Definition 1. The seed clause is dropped. |
| CF-6 | IMPORTANT (J1-3) | Confirmed in the code: O1 (i) and (ii) hold. The draft leaves them as unchecked premises of Lemma 0 and Lemma 3. |
| CF-7 | IMPORTANT (J1-9) | The covariance identification rests on `SOL_VERDICT.md`, which is not a checkable source; three reviewers show it is a short calculation. |
| CF-8 | IMPORTANT (J1-8) | Correct: Remark 4.2 evaluates the theorem at the 1M engine's configuration, which the draft itself excludes (C1, O2). |
| CF-9 | NITPICK | The reviewer asks for no change; part 3 is correct as written. |
| CF-10 | IMPORTANT (J1-3, J1-4) | Sub-points 1 (wrong lemma reference) and 2 (table domain) stand. Sub-points 3, 4 are polish. Sub-point 5 is wrong (see J1-7). |
| CF-11 | IMPORTANT (J1-10) | The draft ships citations marked "from memory, not confirmed" (O7, §6); the council has now confirmed them, and the text must say so. |
| CA-1 | IMPORTANT (J1-2) | Correct: "the actual run" reads as the floating-point executable, but the coupling of §3.8 holds only with (I1)–(I4) kept on both sides. |
| CA-2 | IMPORTANT (J1-8) | Correct, checked against `START_MASS` §1: the numerator of "$M_n\ge2.5\times10^9$" is an occupancy estimate; only an upper bound on the exact mass is certified. |
| CA-3 | IMPORTANT (J1-1) | Same as CN-1. |
| CA-4 | IMPORTANT (J1-5) | Same bound as CF-1. Also correct that check 3 calls $\Pi(w)-1$ "of order $M_n-1$" (false in general) and check 4 calls $T+1$ "needed" (unproved). |
| CA-5 | IMPORTANT (J1-6) | Correct, re-derived: the tails of §3.5 give a bias bound of order $1/N$; (R3) states order $N^{-1/2}$. |
| CA-6 | IMPORTANT (J1-3, J1-4) | Code checks confirmed, including the scorer (O1 (iii)); table domain and lemma reference as in CN-4 and CF-10. |
| CA-7 | IMPORTANT (J1-7) | Correct: the bound of Remark 4.0 also holds for the pooled $\hat Z$; sharpness is among bounded mean-one laws; "$\ge e^{1.060}=2.9$" rounds a lower bound upwards. |
| CA-8 | IMPORTANT (J1-9) | Same as CF-7. |
| CA-9 | IMPORTANT (J1-10) | Same as CF-11. |
| CN-1 | IMPORTANT (J1-1) | Correct: $\gamma_0$ means $\varpi\prod_br_b$ in §1.1 and $\pi_0$ in §3.2; the first display of the proof of Lemma 5 is false under the definition given six lines above it. |
| CN-2 | NITPICK | Numbering only. The tag (3.12) is unique and the reference in Remark 4.1(e) resolves. |
| CN-3 | IMPORTANT (J1-2, J1-3) | Both halves confirmed in the code (O1 closure; the checkpoints at `v3_core.cpp:451, 459, 480`). |
| CN-4 | IMPORTANT (J1-4) | Correct: $\mathrm{BF}$ is defined on $\Omega$ only and the draft does not assume $\lvert C_b\rvert\le K$; `v3_start.h:92` skips $\lvert U\rvert>K$. |
| CN-5 | IMPORTANT (J1-7) | Sub-point 1 stands ("all that unbiasedness gives" is not what is proved). Sub-points 2–4 are correct as written. |
| CN-6 | IMPORTANT (J1-9, J1-10) | Same as CF-7 and CF-11. |
| CN-7 | IMPORTANT (J1-5) | First half is CF-1 seen from the statement ($N<T$). The part-4 half is dropped: the one-island exponential is the case $R=1$. |

## Required fixes

### J1-1 — One symbol for two objects; a display of Lemma 5 is false as written (CN-1, CA-3)

§1.1 defines $\gamma_0(S)=\varpi(S)\prod_br_b(S\cap C_b)$ and $\gamma_\varphi=\gamma_0e^{\varphi d}$. §3.2 defines $\gamma_s(g):=\pi_0Q_1\cdots Q_sg$ with "$\gamma_0=\pi_0$". The proof of Lemma 5 uses the second meaning in its base case and the first in its next display.

Fix. Rename the measures of §3.2: $\Gamma_s(g):=\pi_0Q_1\cdots Q_s\,g$, $\Gamma_0=\pi_0$, $\zeta_s:=\Gamma_s(1)$. Replace $\gamma$ by $\Gamma$ wherever it takes a function as argument: Lemma 5 (statement; base case "$\Gamma_0=\pi_0=q_0$"; the line "$\Gamma_t(g)=\Gamma_{t-1}(\bar G_t\mathsf K_tg)=\dots$"), the backward functions, Lemma 6 and its proof, §3.3, Lemma 8, §3.5, §3.7 Steps 1 and 5, and "Consistency with part 2". Keep $\gamma_\varphi$ and $\gamma_0(x)$ in §1.1, §1.2, Lemma 3 and the first display of the proof of Lemma 5. No formula changes.

### J1-2 — The interrupted run: what it is, when it "completes", and what parts 1–2 say about it (CA-1, CF-3, CF-4, CN-3 second half)

Fix, in the third convention of §2, in (I5) and in §3.8:

1. Replace "the actual run" by the run with the time guard on, still under exact arithmetic and ideal random numbers ((I1)–(I4)). Say in one clause that nothing is claimed for the floating-point executable (O5).
2. Define "completes": the final run returns `status == "completed"` (`v3_core.cpp:413, 509`); otherwise every estimate is withdrawn (`v3_run.R`, `v3_assemble_final`, the branch `raw$status != "completed"`).
3. List the stop routes. The guard reads elapsed time only (`v3_runtime.h:21–27`). It is checked after each bridge stage (`v3_engine.h:335–338`, then `v3_core.cpp:451`), after the final local search (`v3_core.cpp:459`) and after LS0 (`v3_core.cpp:480`). The last two withdraw the estimates although every island finished. The fourth route is `NumericalFailure` from the scorer (`v3_score.h:237`, caught at `v3_core.cpp:483`); add to (I1) or (I5) that it cannot occur under exact arithmetic ($H$ and $I+G$ are positive definite and $2b_0+Q_S>0$, §1.1). The memory check is a preflight before the final streams are read (`v3_fit.R:115, 145`): remove "memory" from the convention and from (I5), or say where it acts.
4. In §3.8, define $\mathcal O$ on a probability space that carries the streams and whatever drives the clock. State that none of the three checkpoints alters particles, weights, increments or the scored set, so the inclusion $\mathcal O\cap E^{\text{guarded}}\subseteq E^{\text{uninterrupted}}$ is pathwise.
5. Give the reading of parts 1 and 2. Add to §3.8, with the one-line proof ($\hat Z_r>0$ and the same inclusion):
$$\mathbb E\big[\hat Z_r\mathbf 1_{\mathcal O}\big]\le Z,\qquad \mathbb E\big[(\hat Z_r/Z-1)^2\mathbf 1_{\mathcal O}\big]\le\text{the bound of part 2}.$$
Add one clause to the convention: the equality of part 1 and the variance of part 2 are for the uninterrupted run; for the guarded run they hold in this one-sided form.

### J1-3 — Code bridge: close the premises and record the branches (CF-5, CF-6, CA-6, CN-3 first half, CF-10 sub-point 1)

All facts below were confirmed by the reviewers and by the judge. The prover must re-read each cited range, not copy the line numbers.

1. O1 (i), tables of Lemma 0 (`v3_start.h`). `build_tables` (`:76–98`) scores $r_b(U)$ for $\lvert U\rvert\le K$ only. `build_start` (`:101–151`): `logprof[b][j]` $=\log e_b(j)$ for $j\le\min(\lvert C_b\rvert,K)$ (`:113–119`); `logF` is the convolution $F_b(k)=\sum_je_b(j)F_{b-1}(k-j)$ truncated at $K$, with $F_0=\mathbf 1\{k=0\}$ (`:122–131`); the size law is proportional to $\varpi(k)F_J(k)$ and `logZbar0` $=\log\sum_k\varpi(k)F_J(k)$, with the normalised prior of `v3_score.h:68–70` (`:133–138`); `cond_cum[b][r]` is proportional to $e_b(j)F_{b-1}(r-j)$ (`:140–150`); `sub_cum` is proportional to $r_b(U)$ within a size (`:118`). State these as checked and rewrite the last sentence of (I3).
2. O1 (ii), neighbour graph (`v3_blocks.h:149–173`): $l\ne j$ (`:159`); each chosen pair is inserted in both directions (`:170`); lists are sorted and de-duplicated (`:171`). So $N(\cdot)$ is a symmetric simple graph and $\lvert N(l)\setminus S'\rvert\ge1$ in Lemma 3.
3. O1 (iii), scorer (`v3_score.h:59–70`: constants, $w(k)$, normalised prior; `:174–223`: $H=(n+1)G_S+I$, $A=G_S+I$, $Q_S$, $\log m$): these are the formulas of §1.1 under (I1).
4. After Lemma 0, add the second skip: no within-block draw when $j_b=0$ (`v3_start.h:169`). Same law, since only $\emptyset$ has size zero.
5. Three rows in the table of §1.6. (a) No supplied start states: `v3_engine.h:289` has a branch on `init_states`; the final run passes `nullptr` (`v3_core.cpp:446`). (b) Fixed grid: `run_island` (`:269–273`) sets the non-adaptive schedule, so the pilot branch (`:309–314`) is not taken; `v3_check_grid` (`v3_run.R`) enforces $\xi_0=0$, $\xi_T=1$, strict increase and length at least two, which is $T\ge1$. (c) The recording accumulator `rb_acc` is an engine member that feeds $\widehat{\mathrm{PIP}}_{r,j}$; it is reset at the start of each island's measured rounds (`:350`) and the islands run one after another (`v3_core.cpp:443–452`). Correct the sentence of §1.6 that says the shared objects "feed no transition, weight or increment": it must also cover the recording.
6. §1.6, third remark after the table: "Lemma 2 checks" must read "Lemma 3 checks".

After this, O1 keeps only (iv).

### J1-4 — The block tables are defined outside the domain of $\mathrm{BF}$ (CN-4, CF-10 sub-point 2, CA-6)

$m$ and $\mathrm{BF}$ are defined on $\Omega$ only, and the draft allows any partition, so $\lvert C_b\rvert>K$ is possible.

Fix. §1.1, first bullet: "tables $r_b(U)=\mathrm{BF}(U)>0$ for $U\subseteq C_b$ with $\lvert U\rvert\le K$". Lemma 0: define $e_b(j)$ for $0\le j\le\min(\lvert C_b\rvert,K)$, zero otherwise. In its proof, replace "for every $j_b\le\lvert C_b\rvert$" by "for every $j_b\le\min(\lvert C_b\rvert,K)$", and note that every $U_b$ in the sums has $\lvert U_b\rvert\le k\le K$. Cite `v3_start.h:92, 107`. One clause may add that in production $\lvert C_b\rvert\le B\le K$.

### J1-5 — Part 2 and (R1): state the variance bound that the proof gives (CF-1, CA-4, CN-7 first half)

Fix.

1. §3.4. Replace the step "$\mathbb E\,m_t^2\ge c^2$" by the identity $\mathbb E\,m_t^2=c^2+A_t$, $A_t:=\sum_{r<t}\mathbb E\,U_r^2$ (Lemma 6(c),(d)). Then $N\,\mathbb E\,U_t^2\le c(1-c)-A_t$, so $A_{t+1}\le(1-1/N)A_t+c(1-c)/N$ with $A_0=0$, and by induction $A_t\le c(1-c)\{1-(1-1/N)^t\}$. Since $\operatorname{Var}(z_T)=A_T$,
$$\operatorname{Var}\big(\hat Z_r/Z\big)\le(M_n-1)\Big\{1-\Big(1-\frac1N\Big)^T\Big\}\le(M_n-1)\min\{1,T/N\}\le\frac{T(M_n-1)}N .$$
2. (R1) becomes the first bound of this chain. The pooled bound is the same under any dependence and is divided by $R$ for independent islands.
3. Part 2 of the statement: the three displays stay. Add one sentence under them: in all three bounds $T/N$ can be replaced by $1-(1-1/N)^T\le\min\{1,T/N\}$, so the variance never exceeds $M_n-1$ (R1).
4. O3 and check 3: an upper bound of this form is now proved; only a matching lower bound for $T>1$ is open. In check 3, state the regime of the heuristic (identity moves, $T\gg N$) and replace "whose variance is $\Pi(w)-1$, of order $M_n-1$" by a true statement: $\Pi(w)-1\le M_n-1$, with equality approached only for unfavourable weights such as the two-point weights of check 2.
5. Check 4: replace "The statement's $T+1$ is needed" by "the proof counts $T+1$ terms"; no lower bound shows that $T+1$ is necessary.

### J1-6 — (R3): the bias is of order $1/N$ (CA-5)

Fix. Add to §3.5 or after (R3): integrating the two tails of the proof of part 3 (they hold at every level, as in (3.4)) gives $\mathbb E\big(\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j\big)^2\le M_n^2(T+1)/N$. With $\mathbb E[W(\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j)]=0$ and the Cauchy–Schwarz inequality applied to $\mathbb E[(W-1)(\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j)]$, (R3) becomes
$$\big\lvert\mathbb E\,\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j\big\rvert\le\min\Big\{\tfrac12\sqrt V,\ M_n\sqrt{(T+1)V/N}\Big\},\qquad V:=(M_n-1)\{1-(1-1/N)^T\}\le\frac{T(M_n-1)}N,$$
so the bias is at most $M_n\sqrt{T(T+1)(M_n-1)}/N$. Update the sentence after §3.3 and check 5.

### J1-7 — Remark 4.0 and check 7: say what is proved, for which $N$, and round lower bounds down (CF-2, CA-7, CN-5 sub-point 1)

Fix.

1. State the bound for both outputs: for $W=\hat Z_r/Z$ and for $W=\hat Z/Z$ (any dependence between islands), since both satisfy $0<W\le M_n$ and $\mathbb EW=1$.
2. Replace "this is all that unbiasedness gives" by: this is all that $\mathbb EW=1$ and $W\le M_n$ give; the bound is sharp among laws on $(0,M_n]$ with mean one.
3. Replace the sentence "So when $M_n$ is large the estimate can be below $aZ$ with probability close to one" by a statement with $N$ in it, and prove both halves in check 2 (one line each):
   - for $T=1$, $N$ particles and two-point weights with values $a$ and $M_n$, $\mathbb P(\hat Z_r/Z\le a)=\{(M_n-1)/(M_n-a)\}^N\ge1-N(1-a)/(M_n-a)$, close to one when $N\ll M_n$;
   - for every $N,T$, by Cantelli's inequality, $\mathbb P(\hat Z_r/Z\le a)\le V/\{V+(1-a)^2\}$ with $V$ the bound of J1-5, small when $N\gg T(M_n-1)/(1-a)^2$.
   Keep the sentence that the two-point weights are abstract.
4. Check 7. The inputs are logs rounded to three decimals, so the differences are at least $3.595$ and $1.059$. Write $Z/\hat Z\ge e^{3.595}>36.4$ and $Z/\hat Z\ge e^{1.059}>2.88$. The draft's "$\ge e^{1.060}=2.9$" is not a valid lower bound ($e^{1.060}=2.886$). "At least 36" and "about 3" in Remark 4.0 stay.

### J1-8 — Remark 4.2 is carried forward with two unsupported claims (CA-2, CF-8)

The draft says Remark 4.2 "is not touched". Its arithmetic is right; two of its claims are not supported.

Fix. Replace that sentence by a restated Remark 4.2, recorded as change C7 in §0, with:

1. Engine. The configuration $N=2{,}500$, $R=16$, $p=10^6$ is the 1M engine's (`START_MASS` §1; v3.1.1 has $R=4$). Either add "arithmetic at the 1M configuration; the theorem is established for the v3.1.1 engine only (O2)", or use a v3.1.1 configuration ($n=100$, $p=1{,}000$: $N=2{,}500$, $R=4$).
2. The value of $M_n$. $M_n\ge\Pi(S_0\mid D_n)/\pi_0(S_0)$ holds for the exact posterior mass. The numerator used ($e^{-1.385}$) is the fit's occupancy estimate; the only certified statement about the exact mass is the upper bound $e^{-1.093}$. Write "the plug-in ratio $\hat\Pi(S_0\mid D_n)/\pi_0(S_0)\approx2.5\times10^9$; if $\Pi(S_0\mid D_n)$ is of that order, then $M_n\ge\dots$", and give the three numerical consequences conditionally. The part-4 value for $S_0$ depends on $\pi_0(S_0)$ only and can stay unconditional.

If the lead holds Remark 4.2 outside this pipeline, the minimum is to replace "not touched" by a line that lists these two defects as open.

### J1-9 — Chopin cross-check: remove the second-hand identification and close O8 (CF-7, CA-8, CN-6 second half)

Fix.

1. Delete the sentence that cites `SOL_VERDICT.md` as the source of the identity.
2. Put the verification in the text, checked against the paper (arXiv:math/0508594, Theorem 1 and equations (9)–(10)). For centred $f$ ($\mu_T(f)=0$, so $\mu_t(H_t^f)=0$ for all $t$) let $w_t:=q_t/q_{t-1}=(\zeta_{t-1}/\zeta_t)\bar G_t$ and $\tilde H_t:=M\zeta_tH_t^f$. Then $\tilde H_T=f$, $\tilde H_{t-1}=w_t\mathsf K_t\tilde H_t$ and
$$\mathcal V(f,f)=\bar\pi(f^2)+\sum_{t=0}^{T-1}q_t\big(\{w_{t+1}\mathsf K_{t+1}\tilde H_{t+1}\}^2\big).$$
The judge checked this identity from (3.12) and Lemma 5. The prover must check that Chopin's recursion with multinomial selection gives the same expression (the three reviewers give three equivalent forms).
3. If the paper's formulas cannot be opened, write only what follows without them: the two limits are limits in law of the same sequence, so the covariances are equal; and say that the formulas were not compared.
4. Remark 4.1(e): the sentence must claim only this, for example "for the inclusion coordinates the limit also follows from Chopin (2004, Theorem 1) by the reduction of §3.7".
5. Confirm from the PDF, or remove, the page numbers of the reprint and the label "equation (9)" in §3.7 and §6.

### J1-10 — Citations: close O7 (CF-11, CA-9, CN-6 first half)

Fix.

1. van der Vaart (1998), Theorem 2.13 (Lévy's continuity theorem for random vectors) and Lemma 2.8 (Slutsky): confirmed by all three reviewers. Record them as verified.
2. Boucheron, Lugosi and Massart (2013), Lemma 2.2 (Hoeffding's lemma): confirmed by CA and CF, not by CN. Keep the lemma number, or cite Chapter 2 without it; Lemma 7 is proved in the text, so the citation is attribution. Do not add CA's locator "§2.3, p. 27" unless it is checked against a copy; the judge recalls the lemma in §2.6 and could not check it.
3. Delete O7 and rewrite the paragraph "Unreachable sources" of §6: remove "from memory" and "a web search did not confirm"; say who verified what. Del Moral (2004) stays as background without a theorem number.

## Sub-points dropped as NITPICK inside IMPORTANT remarks

- CF-5, seed clause: (I2) already lists "the streams are independent of the calibration" as part of the ideal-generator idealisation.
- CF-10 sub-point 3 (equation label (3.12)): numbering, as CN-2. Sub-point 4 (wording of "three engine properties"): correct as written. Sub-point 5: the reviewer's claim that "$\ge2.9$" is the accurate form is wrong; the correction is J1-7 item 4.
- CA-7, "the list total can vary between runs": the parenthesis in Remark 4.0 already says what the bound is.
- CA-9, locator for Hoeffding (1963), equation (4.16): optional.
- CN-5 sub-point 2 ($\mathcal G_0$ trivial): the standard convention for $\sigma(\emptyset)$. Sub-point 3 ($\mathcal F_0$): there are no stage-0 rounds, so the definition already gives the start draws. Sub-point 4: the bounded convergence theorem holds under convergence in probability.
- CN-7, part 4: the one-island exponential bound is the displayed bound with $R=1$.
