Choice: DRAFT_A

# Round 3 divergence choice — Theorem 4 pipeline

2026-12-04. Chooser: one-off, neither prover, no earlier chooser. No draft was edited or merged.

**Read.** `round3/DRAFT_A.md` and `round3/DRAFT_F.md` in full through their word-level diffs against the base `round2/DRAFT_A.md` (A: 28 lines added, 8 removed; F: 51 added, 16 removed), plus §§1–5 of the common text; `round3/SOL_VERDICT.md`; `round2/PACKAGE.md`, `round2/JUDGE_RULINGS.md`, `round2/REVIEW_CF.md` (CF2-1 to CF2-4); `THM4.md`; `DRAFT.md` Remark 5.2 and its status table; `RULINGS.md` row CF-4a; engine at `Scripts/SMC_BVS/core`: `cpp/v3_start.h:153–176`, `cpp/v3_engine.h:262–317`, `v3_run.R:262–275`, `v3_preprocess.R:18–27`.

**Not re-checked.** Chopin (2004) was not reopened; the $\tilde\pi_s$ wording of F agrees with CF's round-2 transcription of equations (9)–(10) and with the draft's indexing. The common base (parts 1–4, §3) was read but not re-derived; it is settled.

## Summary

The two drafts agree on every displayed formula. They differ in one formal sentence, (I3), and in how much they add. A's (I3) is correct. F's (I3) asserts a necessity that is false under the draft's own definition of independent islands. F is the more complete and more checkable text and folds in five verified nitpicks, but correctness comes first in the criteria, and A is also the smaller change with no false sentence found.

## Criterion 1 — mathematical correctness

### The point of divergence: (I3), independence across islands (verified)

- (I2), identical in both drafts: "Independent islands" means that the $R$ streams are independent.
- F (I3): "across islands they are independent only when the islands are." With (I2) this reads: independent $\pi_0$ draws across islands imply independent streams. That is false.
- Counterexample, checked against the code. `draw_pi0` uses its first variate only in `cat_draw_gt(st.size_cum, vs.u("pi0_size"))` (`v3_start.h:160`), so only the cell $[b_k,b_k+p_k)$ containing the variate matters. Draw the sizes $K_1,K_2$ of the two islands independently with probabilities $(p_k)$, one common $V\sim U[0,1)$ independent of them, and set the first variate of island $r$ to $b_{K_r}+p_{K_r}V$. Each first variate is $U[0,1)$. The two are dependent whenever the size law is not degenerate. All other variates are iid and independent of everything. Each stream is iid uniform, the streams are dependent, and all $\pi_0$ draws (indeed all outputs) of the two islands are independent. Sol's finding stands.
- A (I3): "successive calls within one island draw independently from $\pi_0$. Independence across islands is assumed only for conclusions that explicitly require independent streams." Correct, and consistent with (I2) ("assumed only where stated").
- Weight of the flaw in F: no proof uses the converse (Lemma 2 is one island; part 4 uses the sufficient direction). The sentence is the judge's own wording in J2-3. It is still a false exclusion in the formal conventions, of the kind `round2/PACKAGE.md` warns against, and round 2 rated false sentences IMPORTANT.

### Sharpness of (R1) (J2-1) — both correct, re-derived

- Two-point law: weights $a,M$, $\pi_0(a)=(M-1)/(M-a)$, mean one, $\mathbb Ew^2=M+a-aM$, variance $(M-1)(1-a)$. $M_n=M$ exactly.
- Grid $\xi_t=t\epsilon$ ($t<T$), $\xi_T=1$, $0<\epsilon<1/T$: admissible, and equal to $(0,1)$ at $T=1$.
- The evidence depends on $(X_0,A_1,\dots,A_{T-1})$ only; the stage-$T$ resampling comes after the last factor. On each of finitely many histories the probability and the value are continuous in $\epsilon$ on $[0,1/T)$, so the variance converges.
- At $\epsilon=0$: $T-1$ uniform resamplings independent of $X_0$; two uniform slots have distinct start slots with probability $(1-1/N)\cdot(1-1/N)^{T-1}=(1-1/N)^T$; hence $\operatorname{Var}(W_0)=(M-1)(1-a)\{1-(1-1/N)^T\}$. Then $a\downarrow0$.
- Boundary cases $N=1$, $T=1$, $M=1$ hold in both drafts. Both state a supremum, not a strict comparison.

### Other new sentences

- A: no false sentence found.
- F, check 3, "The class": "The proofs of parts 1–3 use the moves only through invariance". For the inclusion coordinates the proofs also use Lemma 4 (each elementary step invariant at $\xi=1$, order drawn without looking at the state, recording before the draw), as the draft itself says after Lemma 4. The conclusion F draws from the sentence concerns (R1) only and is correct. Loose, not load-bearing.
- F's five nitpick edits are correct: `v3_engine.h:268–273` installs the fixed grid with `adaptive = false`, `:306–308` reads it, `:309–314` is the pilot rule; `v3_preprocess.R:24` is `L <- max(4, v3_ceil_log2(n + 1))`; $(1-e^{-23.038})^{40000\cdot65}\approx0.99974$ and $(\cdot)^{40000\cdot74}\approx0.99971$; the (R1) values of check 6 are $\tfrac56$ of the $T(M_n-1)/N$ values ($0.745$, and $0.366$–$0.367$ depending on the unrounded $M_n$).

## Criterion 2 — the J2 fixes

| Fix | DRAFT_A | DRAFT_F |
|---|---|---|
| J2-1 | Resolved: check 3 is the statement and proof; O3 narrowed to the method's moves on regression targets; "abstract weights" kept; clause added to (R1). | Resolved, the same, with the class and the supremum displayed. |
| J2-2 | Resolved: example restored at the end of Remark 4.2 ($p=n$, one true predictor, $M_n\ge e^{cn}/\{2(p-1)\}$ with probability tending to one), status "two derivations, awaits independent review, cited without proof"; recorded in C7. Agrees with `DRAFT.md` Remark 5.2 and its status row. | Resolved, the same; status in bold; C7 cites ruling CF-4a (exists in `RULINGS.md`). |
| J2-3 | Resolved: "within one island" in (I3); "of that island's stream" in §1.6. The cross-island clause is A's own wording, and it is correct. | Resolved to the letter of the judge's wording, which carries the false "only when" (criterion 1). §1.6 adds a correct parenthesis on dependent streams. |
| J2-4 | Resolved: $\lvert\hat Z/Z-1\rvert$ in Remark 4.1(a); "for every $v>0$" in (R2). | Resolved, the same, and (R2) keeps "$T$ can replace $T+1$". |

Both drafts resolve all four.

## Criterion 3 — completeness and checkability

F is ahead here.
- F's check 3 names the class $\mathcal K(N,T,M)$, displays the supremum, writes $W$ as an explicit product, says that $\epsilon=0$ is a limit point and not a grid, and gives a consistency paragraph. A's proof contains every step but is compressed, and it does not say in check 3 why the upper bound (R1) covers the abstract class (the reader must combine §1.1, "the proof uses only that $\Omega$ is finite and $m,\varpi>0$", with the sentence after Lemma 5).
- F folds in CF2-1 to CF2-5, all verified above. A folds in none; all five were ruled NITPICK and are optional.
- A changes less (28 lines against 51), so there is less new text for the council to check.

## Criterion 4 — readability of the statement

Close.
- (R1): F's clause states the supremum in one self-contained sentence; A's is shorter and points to check 3.
- (R2): F keeps the explanatory clause; A drops it.
- Remark 4.2: A's last paragraph is plain. F's adds a sentence about the document's history ("carried over from `THM4.md` with the status it has there"; the status is in `DRAFT.md`, not in `THM4.md`).
- F's header and §6 carry pipeline notes (who opened which source, "from memory") that J1-10 asked to trim; CF asked for the §6 clause, so the two directions pull against each other.

## Decision

A. It is correct on the one point where the drafts diverge, it has no false sentence, and it resolves all four fixes with the smallest change. F's advantages fall under criteria 3 and 4 and consist of optional material. F would need at least one correction to a formal convention; A's expected remarks are optional wording.

## Known flaws of the chosen draft (DRAFT_A)

1. **Check 3, class of the upper bound left implicit.** "Together with (R1) this proves that the supremum … equals" needs (R1) for arbitrary invariant kernels on arbitrary finite targets. True, and supported by §1.1 and the sentence after Lemma 5, but check 3 does not say it. One sentence fixes it (F's "The class" paragraph, restricted to (R1), is a model).
2. **Check 3, wording.** "At the limiting grid": $\epsilon=0$ is not an admissible grid (the draft says so only indirectly, "only admissible grids are needed"). "The sharpness construction uses … arbitrary invariant moves": the construction uses identity moves; the class allows arbitrary invariant moves.
3. **Check 3, notation.** $A(i)$ next to the ancestor indices $A_t^i$ of Definition 1 and the sums $A_t$ of §3.4; the slot $J$ next to the number of blocks $J$ of §1.1. Local, but avoidable.
4. **(R2): unrecorded deletion.** The base clause "$T$ can replace $T+1$" was replaced by "for every $v>0$" instead of being kept beside it; the round-3 table does not record the removal. No formula changes.
5. **C7, unrequested rename.** "overlap ratio" became "empirical ratio"; Remark 4.2 calls it the "plug-in ratio".
6. **Check 3, motivating paragraph removed.** The base sentences on lineage loss and on $\operatorname{Var}(w(X))\le M-1$ are gone. No loss of mathematics.
7. **CF2-1 to CF2-5 not folded in** (all optional): in the "fixed final grid" row, "Lines 268–273" follows a `v3_run.R` reference and can be misread as lines of that file (they are `cpp/v3_engine.h`, by the table's convention); $L=9$ has no source pointer; "proposal law" instead of Chopin's $\tilde\pi_s$; the reason in C1 and the "Empirically" label in Remark 4.0; no (R1) column in check 6.
8. **(I3), second sentence.** "Independence across islands is assumed only for conclusions that explicitly require independent streams" is correct but circular in form; "is assumed only where stated (parts 2 and 4)" would be plainer.
9. **Typography.** A curly apostrophe in "island’s" (§1.6); the round-3 table row J2-3 says "start draws" where (I3) covers start and independence proposals.
