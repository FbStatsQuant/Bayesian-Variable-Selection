# A7_A staging: edits applied (EDITS_A.md, units U1–U3)

Base: `Manuscript/jrssb_draft/appendix/A7_thm5.tex` at main 8701b940 (793 lines). Staging: `A7_A.tex` (715 lines). Diff: `A7_A.diff`.
All quotes matched the source verbatim; no edit was skipped.

| Edit | Base lines | Status |
|---|---|---|
| Z1 | 678 (new), 735–793 | applied. New `\paragraph{The class $\sz=1$.}` with the opening sentence from the list, then base l.790–792 verbatim up to "… $C_\beta>\sqrt{2u}+\sqrt2$." Dropped "(open sharpening; …)" and the last two sentences. l.735–793 deleted (file now ends with the "Sufficient conditions" paragraph, "which implies (V0)."). |
| Z2 | 678–682 | applied. "Three consequences …" paragraph and its `\todo` deleted. |
| Z3 | 723–734 | applied. Head replaced by the new "Sufficient conditions for (V0)" sentence (Appendix~\ref{app:rem-cor4}); `\todo` (l.724) deleted. Item heads shortened to "(a) By T(3) and T(2), …", "(b) $\nu_r\le…$", "(c) $\Ez(1-W_r)^+=…$". "No independence between islands is used." kept (line count already in range). |
| Z4 | 605–609 | applied. Remark (the two constants) deleted with one adjacent blank line. |
| Z5 | 643–645 | applied. "Assumptions used" replaced by the one sentence; `\medskip` and `\end{proof}` kept. |
| Z6 | 17–19, 40 | applied. Sentence on A7:s-const removed (l.17 now "Corollary~\ref{cor:visit}. Rows of the conditions …", joined across the cut); `\todo` l.40 deleted. |
| Z7 | 651–652, 704–705 | applied. $\Ps(\mathcal G_n^c)\to0$ (Lemma~\ref{A7:improve}); $\Ps(\mathcal E_n^c)\to0$. |
| Z8 | 343–346 | applied. Replaced by "By Section~\ref{A6:guard} (condition S6), on $C_n$ …"; the following sentences are unchanged. `A6:guard` exists (A6_thm4.tex:941). |
| Z9 | 141–142, 167, 578, 654–655 | applied (all four sentences deleted; Z9 on l.141–142 leaves "…$n\ge\max\{n_{C_q+1},n_\beta,n_E\}$."). |

## Checks
- Lines: 793 → 715 (expected 709–716).
- No `\todo`, `\ref{A7:s-const}`, `\ref{A7:propX}`, nor the labels themselves, remain.
- Labels in the same order as base, minus `A7:s-const` and `A7:propX`: app:thm5, A7:s-conv, A7:lemM, A7:IN, A7:FK, A7:s-T, A7:stay, A7:dom, A7:round, A7:s-C1, A7:s-C2, A7:design, A7:improve, A7:C1, A7:C2, A7:C3, A7:C5, A7:C6, A7:amp1, A7:amp2, A7:s-search, A7:s-visit.
- `Vershynin2018` still cited (3 occurrences).
- Cross-file refs added: `prop:B-cert` (B_assumptions.tex:685), `app:rem-cor4` (B2_result_remarks.tex:297), `A6:guard` (A6_thm4.tex:941).
- Not compiled; `Manuscript/` untouched; nothing committed.
- Note: base l.640 (`\Ps(\mathcal G_n^c)\le4/n+2/\log^2n+2/\log n`) still gives the explicit bound that Lemma~\ref{A7:improve} cites in Z7.
