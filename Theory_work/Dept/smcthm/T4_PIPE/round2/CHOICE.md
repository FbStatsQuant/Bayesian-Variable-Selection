Choice: DRAFT_A

# Theorem 4 pipeline, round 2: choice between DRAFT_A and DRAFT_F

2026-12-04. Chooser: one-off review agent, neither prover. Nothing was edited or merged.

**Decision.** DRAFT_A goes to the council. I found no false statement in it. DRAFT_F contains one false inequality and two overstated sentences, all on the points where Sol found divergence. The margin is narrow: DRAFT_F is the more complete and more readable text (criteria 3 and 4), and its three defects are each a few words long. Criterion 1 comes first, so A is chosen.

## What I checked

- Both drafts in full, `SOL_VERDICT.md`, `JUDGE_RULINGS.md`, `PACKAGE.md`, `THM4.md`, `inputs/START_MASS_2026-12-01.md` §1.
- Every code line cited by either draft, in `Scripts/SMC_BVS/core` of the T4 worktree: `v3_runtime.h`, `v3_core.cpp:389–518`, `v3_engine.h:60–70, 262–368`, `v3_start.h:60–176`, `v3_score.h:10–72, 140–238`, `v3_blocks.h:146–173`, `v3_run.R:70–165, 220–230`, `v3_fit.R:108–165`, `v3_preprocess.R:24`. All citations of both drafts are correct. The tag `method-v3.1.1-listpip` is commit `7100bb3b`, and the folder at HEAD does not differ from it.
- Chopin (2004): I downloaded the arXiv reprint (math/0508594) and read pp. 4–9. The algorithm, recursions (3)–(5), condition (6), Theorem 1 (p. 7, continued p. 8), the remark on bounded weights (p. 8) and equations (9)–(10) (p. 9) are as both drafts say. Both covariance identifications are correct.
- All numbers of Remarks 4.0 and 4.2 and checks 7 and 10, recomputed: $\varepsilon=0.49737$; $\sqrt{60/40000}=0.0387$; $e^{21.653}=2.534\times10^9$; standard-deviation bound $1.948\times10^3$; $M_n\varepsilon=1.258\times10^9$; $\pi_0(S_0)=9.88\times10^{-11}$; $(1-\pi_0(S_0))^{40000\cdot74}=0.999708$; $e^{3.595}=36.416$; $e^{1.059}=2.8835$. All correct in both drafts.
- The bias figures of F's check 5 (not printed by the appendix script): I ran the script with two added lines, seed 7, $2\times10^5$ islands. Result: $-0.00059$, $0.00044$, $0.00077$ (standard errors $0.00039$); bound $0.303$. F's figures are right.

## The three divergence points (verified)

1. **Strict comparison in §3.4 (J1-5).** F writes that $V=(M-1)\{1-(1-1/N)^T\}$ "is strictly below $(M-1)\min\{1,T/N\}$ for every $T\ge2$". False for allowed inputs. At $N=1$: $V=(M-1)(1-0^T)=M-1=(M-1)\min\{1,T\}$ for every $T\ge1$. At $M_n=1$ both sides are zero. It is true only for $N\ge2$ and $M_n>1$. A states the weak inequality, which is correct in all cases, and notes the $0^0$ convention at $t=0$. The false sentence is in a remark after the proof; no later step uses it.
2. **"Equality holds for the uninterrupted run only" (J1-2, F §3.8; also "hold only in the one-sided forms" in F's conventions).** Read literally this is false when the guard never fires: if $\mathbb P(\mathcal O)=1$ then $\mathbb E[\hat Z_r\mathbf 1_{\mathcal O}]=Z$. Since $\hat Z_r>0$, equality holds if and only if $\mathbb P(\mathcal O)=1$. A says that the identities concern the uninterrupted run and gives the one-sided forms for delivered estimates, without the exclusion. A is correct as written.
3. **Check 9, ties (part 3).** F keeps the base sentence: a $\mathrm{PIP}_j$ equal to $1/2$ "is excluded in part 3". Part 3's deviation bounds need no margin and hold at a tie; only the clause $\widehat{\mathrm{MPM}}=\mathrm{MPM}$ needs $M_n\varepsilon<\min_j\lvert\mathrm{PIP}_j-1/2\rvert$. A says exactly this. F's sentence is unchanged round-1 text (the judge ruled CF-9 a nitpick), so it is an inherited ambiguity, not a new error.

## Reasons by criterion

**1. Mathematical correctness: A.** Parts 1–4, Lemmas 0–8, (R1)–(R3), Remark 4.1 and §3.8 are the same mathematics in both drafts and I found them correct in both. The difference is the three points above, where A is right and F is wrong or ambiguous. I found no false statement in A.

**2. J1 fixes: both resolve all ten; about equal.**

| Fix | A | F |
|---|---|---|
| J1-1 | done; no leftover $\gamma_s(\cdot)$ | done; adds a sentence separating $\Gamma_s$ from $\gamma_\varphi$ |
| J1-2 | done, compactly (conventions, (I1), (I5), §3.8) | done, itemised; also lists the input checks at `v3_core.cpp:393, 425, 474` |
| J1-3 | done (all six items) | done (all six items) |
| J1-4 | done | done; adds the production clause $\lvert C_b\rvert\le B\le K$ |
| J1-5 | done, weak inequality | done, but adds the false strict comparison |
| J1-6 | done; second-moment bound in §3.5 | done; second-moment bound also displayed in (R3) |
| J1-7 | done; the two regimes are in words in the remark, formulas in check 2 | done; formulas in the remark |
| J1-8 | both defects fixed, but the remark was rewritten and lost content (flaw 1 below) | both defects fixed; original content kept; arithmetic in check 10 |
| J1-9 | done; correct; terse | done; correct; quotes the paper's formulas |
| J1-10 | done to the letter | O7 closed, but the table of §6 still says "from memory" and "one web search of mine did not show the numbering", which J1-10 item 3 said to remove |

**3. Completeness and checkability: F.** F quotes Chopin's Theorem 1 and equation (9), gives a dictionary and proves the vector identity directly; A proves the scalar identity and polarises, correctly but in fewer words. F has check 10 (every number of Remark 4.2), the direct proof that the variance is at most $M-1$, and the open point O9 on unverified inputs. A has none of these, though every number in A is correct.

**4. Readability of the statement: F, slightly.** F's conventions use two bullets for the guarded run and keep "Nothing is claimed conditional on completion". F's Remarks 4.0 and 4.2 are structured and keep the titles and conclusions of `THM4.md`. A's theorem block (parts 1–4, (R1)–(R3)) is as readable as F's; its conventions and Remark 4.2 are denser. F carries pipeline material that must be removed before `THM4.md` (unification notes, "draft A", first person, code checks inside §1.1); A is already clean of it.

**Balance.** A needs no correction of a mathematical statement; its flaws are omissions and wording. F needs three corrections of what it asserts, one of them a false inequality, plus the J1-10 wording. The criteria are ordered, and the divergence Sol found is on criterion 1, so A is chosen.

## Known flaws of DRAFT_A (for the council)

None is a false inequality. In order of weight:

1. **Remark 4.2 lost content without a record.** Compared with `THM4.md`, A drops: (a) "Under the hypotheses of Theorem 2(b) themselves, $M_n$ can grow exponentially in $n$"; (b) "part 3 is then close to empty even if $M_n=1$"; (c) the conclusion that parts 2 to 4 give no information at these settings (A gives the numbers and leaves the conclusion to the reader). The title changes from "rates, not error bars" to "numerical scale of the bounds". Change C7 does not list these deletions. J1-8 asked for two defects to be fixed, not for a rewrite. The council should decide whether (a) returns with a caveat (it is not proved in this pipeline) or stays out, and record it.
2. **Engine caveat in Remark 4.2 is indirect.** A says the source correspondence of §1.6 is for v3.1.1. J1-8 item 1 asked for the plain sentence that the theorem is established for the v3.1.1 engine only.
3. **Conventions.** The sentence "Nothing is claimed conditional on completion" is gone from the statement; it survives only in §3.8. The third convention is one dense paragraph. (I5) does not define the guarded run or "completes"; these are in the conventions and §3.8.
4. **Remark 4.0 is less self-contained.** The two regimes ($N\ll M_n$, and $N\gg T(M_n-1)/(1-a)^2$) are stated in words; the formulas $\{(M_n-1)/(M_n-a)\}^N$ and $V/\{V+(1-a)^2\}$ appear only in check 2. The sentence that the two-point weights are abstract is reduced to one adjective in the remark.
5. **Symbol clash in check 2.** The Cantelli step uses $b\ge0$ and $d_a=1-a$, while $b=\max_\Omega d$ and $d$ is the discrepancy (§1.1).
6. **Source claim that cannot be checked here.** §6 says Prover-A checked van der Vaart (Theorem 2.13, Lemma 2.8) and Boucheron–Lugosi–Massart (Lemma 2.2) "in the text of each book". No locator is given. The council should confirm or reword; nothing in parts 1–4 depends on it.
7. **§1.6, row "fixed final grid".** "Lines 268–273" and "Lines 306–308" follow a `v3_run.R` citation but are lines of `v3_engine.h`. Correct, but ambiguous.
8. **$L=9$ in Remark 4.2.** A evaluates part 4 at $L=9$, the v3.1.1 budget $\max(4,\lceil\log_2(n+1)\rceil)$ at $n=500$ (confirmed, `v3_preprocess.R:24`). The configuration is the 1M engine's, whose $L$ was not checked. The value $0.99971$ is correct for $L=9$ and the conclusion does not depend on $L$.
9. **§3.8 omits the input checks.** `stop()` at `v3_core.cpp:393, 425, 474` ends the run with no output. They depend on the inputs only, so nothing is wrong; A does not mention them.
10. **Unverified inputs are not listed.** $T=60$, $N=2{,}500$, $R=16$ and the printed logs come from `THM4.md` and `START_MASS` §1, not from run records. A's O4 covers Remark 4.0 only.
11. **Definition of "scored" (§1.4) was reworded** ("including when a stored score is reused") without an entry in the change table. It agrees with the ledger code.
12. **Small.** §3.4: the induction uses $1-1/N\ge0$ without saying so. Check 3: the heuristic is vague. Spelling mixes British and American forms. §6 says all sources "were accessible" but Del Moral "was not needed".

## Flaws of DRAFT_F (not chosen; for the record)

1. §3.4, remark: the strict comparison is false at $N=1$ and at $M_n=1$.
2. §3.8 and conventions: "Equality holds for the uninterrupted run only" and "hold only in the one-sided forms" overstate; equality holds whenever $\mathbb P(\mathcal O)=1$.
3. Check 9: "is excluded in part 3" (inherited from round 1).
4. §6: residual "from memory" and "web search" wording; the paragraph "Unreachable sources" lists sources that were not opened, not sources that could not be reached.
5. Check 5: the bias figures are correct (I reproduced them) but the appendix script does not print them.
6. Conventions, first bullet: $\mathbb P$ and $\mathbb E$ are "over the random numbers of the final run only", while §3.8 puts the clock on the probability space for the guarded run.
7. Remark 4.2 keeps the Theorem 2(b) sentence, unproved here (disclosed in O9).
8. Check 6: "Parts 1 and 4 are confirmed as identities"; part 4 is a bound, and the identity checked is the no-draw probability.
