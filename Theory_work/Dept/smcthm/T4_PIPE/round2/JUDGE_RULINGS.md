IMPORTANT: 4  NITPICK: 5

# Theorem 4 pipeline — Judge rulings, round 2

2026-12-04. Draft: `round2/DRAFT_A.md` (read in full). Reviews: `REVIEW_CF.md` (5 remarks), `REVIEW_CA.md` (4), `REVIEW_CN.md` (0); 9 remarks in all. No round-1 fix is carried over.

Method. Every remark was checked against the draft. New code references were checked in `Scripts/SMC_BVS/core` of this worktree (`v3_run.R:104–116, 222–230, 266–274`, `v3_fit.R:113–118, 159–163`, `v3_preprocess.R:13–26`, `v3_score.h:12–15, 145–160`). The numbers of Remark 4.2 were recomputed. The variance in CA2-1 was re-derived. The council's own tags were ignored.

No remark finds a false inequality. The four IMPORTANT items are: one sharpness statement that is now known to be wrong ("open" where the answer is proved), one unrecorded deletion from the statement, and two sentences that are false or weaker than the proof as written.

## Round-1 fixes

All ten are resolved in `DRAFT_A.md`.

| Fix | Status | What was checked |
|---|---|---|
| J1-1 | resolved | No $\gamma$ with a function argument remains (search of the file); $\Gamma_s$ in Lemmas 5, 6, 8 and §§3.3, 3.5, 3.7; $\gamma_0(x)$ in the first display of the proof of Lemma 5 is the model score. |
| J1-2 | resolved | Third convention, (I1), (I5), §3.8: guarded run under (I1)–(I4); `status == "completed"`; three checkpoints and the scorer route; memory preflight before launch (`v3_fit.R:115–117`); $\mathcal O$ on a space with the clock; the one-sided moment forms. |
| J1-3 | resolved | Start tables, graph and scorer stated as checked with line ranges (`q_nonneg` at `v3_score.h:147–159` confirmed); both skips after Lemma 0; three new table rows; shared-object sentence covers the recording; "Lemma 3". |
| J1-4 | resolved | §1.1 and Lemma 0 restricted to $\lvert U\rvert\le K$ and $j\le\min(\lvert C_b\rvert,K)$. |
| J1-5 | resolved | (3.3), the induction, the chain, the sentence under part 2, (R1), check 4. O3 and check 3 are reworded as ruled, but see J2-1. |
| J1-6 | resolved | $\mathbb E\delta^2\le M^2(T+1)/N$ by integration; the minimum in (R3) and the explicit $1/N$ form. |
| J1-7 | resolved | Remark 4.0 for both outputs, sharpness class, the $N$-dependence; check 2 (two-point tail, Cantelli with $b=V/d_a$); check 7 rounded down. |
| J1-8 | resolved | Engine labelled; plug-in ratio conditional; $\varepsilon=0.49737$, $1.95\times10^3$, $1.26\times10^9$, $0.99971$ recomputed. But see J2-2. |
| J1-9 | resolved | `SOL_VERDICT.md` no longer cited; the identity is derived against equations (9)–(10); Remark 4.1(e) claims only the reduction. CF opened the reprint and confirms the equations and pages. |
| J1-10 | resolved | O7 and O8 deleted; §6 says who verified what. |

## Rulings

| Remark | Ruling | Reason |
|---|---|---|
| CF2-1 | NITPICK | Correct as written: the table's stated convention is that a bare line range is `cpp/v3_engine.h`, and `v3_engine.h:268–273, 306–314` are the right lines. Naming the file would be clearer, no more. |
| CF2-2 | NITPICK | The value and the formula are right (`v3_preprocess.R:24`; $0.99971$ recomputed) and the paragraph is an illustration that does not depend on $L$ in any relevant way. A source pointer is optional. |
| CF2-3 | NITPICK | The reviewer confirms the identification and the page numbers. The three sub-points are wording ("proposal law"), an unnecessary but valid step (polarization) and a record clause in §6. |
| CF2-4 | NITPICK | The change C1 is recorded and was accepted in round 1; the stored-run sentence is in a remark and is called empirical there, with O4 in check 7. |
| CF2-5 | NITPICK | The row is labelled with the bound it uses and that bound is valid. Adding the (R1) values is optional. |
| CA2-1 | IMPORTANT (J2-1) | Correct, re-derived: with identity moves and a grid whose first $T-1$ steps tend to zero, the variance tends to $(M-1)(1-a)\{1-(1-1/N)^T\}$. So (R1) is sharp in the class the proof covers, and "a matching lower bound for $T>1$ is open" (O3, check 3) is false as stated. |
| CA2-2 | IMPORTANT (J2-2) | Correct: the restated Remark 4.2 drops the sentence of `THM4.md` on exponential growth of $M_n$ under Theorem 2(b), and §0 (C7) does not record it. |
| CA2-3 | IMPORTANT (J2-3) | Correct: the theorem allows dependent island streams, and for those "successive calls draw independently from $\pi_0$" in (I3) is false across islands. |
| CA2-4 | IMPORTANT (J2-4) | Correct: Remark 4.1(a) displays a one-sided tail for $\hat Z/Z-1$ under a two-sided $O_P$ claim, while (3.4) proves the two-sided one; (R2) has no range for $v$. |

## Required fixes

### J2-1 — (R1) is sharp in the class of the proof; O3 and check 3 must say so (CA2-1)

Fix.

1. Check 3. Replace the last sentence ("A matching worst-case lower bound for $T>1$ remains open") by the statement and its proof. Fix $N,T\ge1$, $M>1$ and $0<a<1$. Take the two-point target of check 2 (weights $a$ and $M$, mean one under $\pi_0$), identity moves (invariant for every law), and the grid $\xi_t=t\epsilon$ for $t<T$, $\xi_T=1$. As $\epsilon\downarrow0$ the first $T-1$ weight functions tend to one, so their evidence factors tend to one and their resamplings become uniform. The limit of $W=\hat Z_r/Z$ is $N^{-1}\sum_iw(X^i_{T-1})$, where the population $X_{T-1}$ is obtained from the $N$ iid start draws by $T-1$ uniform multinomial resamplings that do not depend on the weights. Two slots chosen uniformly with replacement carry the same start draw with probability $1-(1-1/N)^T$: they are equal with probability $1/N$, and otherwise their lines merge at each of the $T-1$ backward steps with probability $1/N$. Distinct start draws have independent weights of variance $(M-1)(1-a)$. Hence
$$\lim_{\epsilon\downarrow0}\operatorname{Var}(W)=(M-1)(1-a)\Big\{1-\Big(1-\frac1N\Big)^T\Big\}.$$
The limit is justified because, on a finite space and for fixed $a>0$, the law of the bounded variable $W$ is continuous in the grid. Letting $a\downarrow0$ gives the supremum $(M-1)\{1-(1-1/N)^T\}$. So over finite targets with the same $M_n$, moves that are only assumed invariant, and grids with $T$ steps, the bound (R1) cannot be improved for any $N$ and $T$.
2. O3. Replace "A matching lower bound for $T>1$ is open" by: (R1) is sharp in that class (check 3); what is open is whether the method's own moves on regression targets do better, that is, a bound that uses mixing.
3. Keep the sentence of check 3 that the weights are abstract. A clause "sharp in the worst case (check 3)" may be added to (R1); it is not required.

### J2-2 — Remark 4.2: a sentence of the original was removed without record (CA2-2)

`THM4.md`, Remark 4.2, ends: "Under the hypotheses of Theorem 2(b) themselves, $M_n$ can grow exponentially in $n$ (equally correlated predictors with one true predictor)." The restated remark has no such sentence and C7 does not mention it. Its source is the equicorrelated example of `DRAFT.md`, Remark 5.2, whose status there is "derived twice, not yet reviewed".

Fix. Restore the content at the end of Remark 4.2 with its status, for example: "In the equicorrelated example of Remark 5.2 of the departmental draft (`DRAFT.md`; derived twice, not yet reviewed, not proved here), every hypothesis of Theorem 2(b) holds and $M_n$ grows exponentially in $n$." Add this to the description of C7. If the provers prefer to leave the sentence out of this document, C7 must record the deletion and give the reason (the example is outside this proof and not yet reviewed).

### J2-3 — (I3) and §1.6: independence of the $\pi_0$ draws is within one island (CA2-3)

Fix. In (I3), write "With (I2), successive calls within one island draw independently from $\pi_0$; across islands they are independent only when the islands are." In the paragraph "Why the coded island is Definition 1", write "given all earlier variates of that island's stream". Nothing in the proofs changes: Lemma 2 uses one island, and part 4 uses independence across islands only where it says so.

### J2-4 — Remark 4.1(a) and (R2): state the tails as proved (CA2-4)

Fix. Remark 4.1(a): write "$\lvert\hat Z/Z-1\rvert$ and $\max_j\lvert\widehat{\mathrm{PIP}}_j-\mathrm{PIP}_j\rvert$ are $O_P(N^{-1/2})$: for every $x>0$ and every $N$, the probability that either exceeds $x/\sqrt N$ is at most …", as (3.4) gives. (R2): add "for every $v>0$".
