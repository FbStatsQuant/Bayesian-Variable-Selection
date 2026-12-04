IMPORTANT: 1  NITPICK: 2

# Theorem 4 pipeline — Judge rulings, round 3

2026-12-04. Draft: `round3/DRAFT_A.md`. Reviews: `REVIEW_CF.md` (2 remarks), `REVIEW_CA.md` (1), `REVIEW_CN.md` (0); 3 remarks in all. No round-2 fix is carried over.

Method. The round-3 draft was compared line by line with the round-2 draft, which the judge read in full: eleven places changed (the round-3 table, C7, (I3), the paragraph "Why the coded island is Definition 1", Remark 4.1(a), (R1), (R2), the last paragraph of Remark 4.2, check 3, O3). Each change and each remark was checked against the text. The restored example was compared with `DRAFT.md`, Remark 5.2 and its status table. The council's own tags were ignored.

No remark concerns the statement, the conventions or a proof step. The one IMPORTANT item is a sentence of check 8 that is false for $p=1$; the fix is two phrases and needs no new argument.

## Round-2 fixes

All four are resolved in `DRAFT_A.md`.

| Fix | Status | What was checked |
|---|---|---|
| J2-1 | resolved | Check 3: the two-point target has $M_n=M$; the grid $\xi_t=t\epsilon$ ($t<T$), $\xi_T=1$ is admissible for $0<\epsilon<1/T$; convergence of the first two moments by finitely many histories with positive denominators; $\mathbb P(A(I)=A(J))=1-(1-1/N)^T$; limit $(M-1)(1-a)\{1-(1-1/N)^T\}$; order of limits stated; cases $T=1$, $N=1$, $M=1$. O3 says what is open. No "open" sentence about the abstract class remains. CF confirms the limit by exact enumeration in four cases. |
| J2-2 | resolved | The equicorrelated example is back at the end of Remark 4.2 with its status ("two derivations", "awaits independent review", "cited here without proof"); C7 records it. Content agrees with `DRAFT.md`, Remark 5.2. |
| J2-3 | resolved | (I3): "successive calls within one island"; independence across islands only where stated. §1.6: "given all earlier variates of that island's stream". |
| J2-4 | resolved | Remark 4.1(a) has $\lvert\hat Z/Z-1\rvert$; (R2) has "for every $v>0$". |

## Rulings

| Remark | Ruling | Reason |
|---|---|---|
| CF3-1 | NITPICK | (R1) says exactly what check 3 proves ("sharpness of the single-island bound"). The two extra lines are true (same stream for all islands; exact $1/R$ for independent islands) but optional; the reviewer says so. |
| CF3-2 | NITPICK | The restored paragraph claims only a lower bound on $M_n$, with its review status, in a remark about the size of the bounds. It is correct as written; the source's caveat is optional. |
| CA3-1 | IMPORTANT (J3-1) | Correct: for $p=1$ the Gibbs pair is always $\{\emptyset,\{1\}\}$, so every recording equals $\mathrm{PIP}_1$, $h_1$ is constant and $U_T(h_1)=0$. The sentences "does add noise" and "are dependent" in check 8 are then false, and $p=1$ is inside the theorem. |

## Required fixes

### J3-1 — Check 8 states as general two facts that fail for constant recordings (CA3-1)

Fix. In §4, check 8, replace the first two sentences by:

"The last generation adds no evidence variance ($U_T=0$ for $f=1$) but can add noise to the inclusion estimates. It adds none when $h_j$ is constant; for $p=1$ every recording equals $\mathrm{PIP}_1$. The $4N$ recordings of an island must not be counted as $4N$ independent observations: the four recordings on one path need not be independent, and paths share ancestors."

The rest of check 8 stays. No statement, lemma or proof step changes: Lemma 8 and the central limit theorem already cover a constant mark (the $t=T$ term vanishes).
