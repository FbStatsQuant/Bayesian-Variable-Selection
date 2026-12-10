# Commit A: exact edit list (zero-Lean, step-stable, label-stable)

File: `Manuscript/jrssb_draft/appendix/A7_thm5.tex`. Line numbers are base lines at main 8701b940 (793 lines).
Anything not listed here stays byte-identical. No `\label`, item letter, display or constant is removed, except the
two free labels `A7:s-const` and `A7:propX` (lock list §1.5), which go with Z1.

## U1, base lines 1–349
| Cut | Lines | Edit |
|---|---|---|
| Z6 | 17–19 | Delete the sentence "Section~\ref{A7:s-const} compares the constants … cannot be dropped altogether." Keep "The proof has six parts." and the sentence "Rows of the conditions … are quoted by their names (…)." |
| Z6 | 40 | Delete the whole `\todo{align this notation …}` line. |
| Z9 | 141–142 | Delete the sentence "Nothing else of Theorem~\ref{thm:select} enters the proof of part~T, C1, Corollary~\ref{cor:visit} and Remark~\ref{rem:search}." Keep "for $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$." |
| Z9 | 167 | Delete the sentence "Equation~\eqref{A7:FK} needs no mixing and no bound on $M_n$." Keep the sentence before it. |
| Z8 | 343–346 | Replace "By condition S6, the guarded call differs … with the same variates. So on $C_n$ every output of the released method equals that of the uninterrupted run." by: "By Section~\ref{A6:guard} (condition S6), on $C_n$ every output of the released method equals that of the uninterrupted run." Keep the next sentences unchanged (the augmented method and AM; the inclusion $C_n\cap E^{\mathrm g}\subseteq E$; "Nothing here bounds $\Ps(C_n)$."). |

Untouched in U1: l.1–9 (comments, `\providecommand`s), l.22–39, l.41–140, l.144–166, l.168–342, l.347–349.

## U2, base lines 350–647
| Cut | Lines | Edit |
|---|---|---|
| Z9 | 578 | Delete the sentence "No bound on $b_{\max}/\bbmin$ is used." Keep "Put $\eta_0:=\varphi\,C_\beta-\sqrt{2u}-\sqrt2>0$, a fixed number." |
| Z4 | 605–609 | Delete the paragraph "\emph{Remark (the two constants).} … so either form closes the case." and one of the two blank lines around it. |
| Z5 | 642–645 | Replace the paragraph "\emph{Assumptions used.} … nor any property of the sampler." by one sentence: "\emph{Assumptions used.} A1--A4, A6, A7$'$(a) on the window $u$ and A7$'$(b); the proof uses neither A5, nor Theorem~\ref{thm:select}, nor any condition of the sampler." Keep `\medskip` before it and `\end{proof}` after it. |

Untouched in U2: (E1)–(E7) (l.353–377), Lemma `A7:design` and its proof (l.379–436), the statement of `A7:improve`
(l.438–445), steps (C.1)–(C.10) (l.447–604 and l.610–640) apart from the one sentence at l.578.

## U3, base lines 648–793
| Cut | Lines | Edit |
|---|---|---|
| Z7 | 651–652 | Replace "and its probability is at most $4/n+2/\log^2n+2/\log n\to0$." by "and its probability is at most $\Ps(\mathcal G_n^c)\to0$ (Lemma~\ref{A7:improve})." |
| Z9 | 654–655 | Delete the sentence "No A5, no~\eqref{A7:IN}, no condition of the sampler is used." |
| Z2 | 678–682 | Delete the paragraph "Three consequences for the reading of C2(ii)" and its `\todo`. |
| Z1 | 678 (new) | In its place put: `\paragraph{The class $\sz=1$.}` followed by base l.789–792 from "with one true predictor, \eqref{A7:amp1} holds with …" to "… so Lemma~\ref{A7:improve} holds as soon as $C_\beta>\sqrt{2u}+\sqrt2$." Open it with "In the class $\sz=1$ the design of Proposition~\ref{prop:B-cert} has no analogue:". Drop "(open sharpening; the statement of C2(ii) is unchanged)" and the last two sentences ("C2(ii) is true at … it is not done."). |
| Z7 | 704–705 | Replace "which has probability at most $\Ps(\mathcal E_n^c)\le4/n$ (Lemma~\ref{A7:design}(i), under A1, A3, A4)" by "which has probability at most $\Ps(\mathcal E_n^c)\to0$ (Lemma~\ref{A7:design}(i), under A1, A3, A4)". |
| Z3 | 723–724 | Replace the first three sentences and the `\todo` by: "\paragraph{Sufficient conditions for (V0).} Appendix~\ref{app:rem-cor4} names three: (a) $o_0(z_n)\to0$ in probability; (b) a tight lower tail $\lim_{a\downarrow0}\limsup_n\Ps(W_r<a)=0$; (c) $T_n(M_n-1)=\oP(N_n)$." |
| Z3 | 725–734 | Keep proofs (a), (b), (c) with every inequality and the closing sentence. Do not repeat the condition at the head of each item (write "(a) By T(3) and T(2), …", "(b) $\nu_r\le\ind{W_r<a}+W_r\nu_r/a$, so …", "(c) $\Ez(1-W_r)^+=…$"). Delete "No independence between islands is used." only if the line count needs it; otherwise keep. |
| Z1 | 735–793 | Delete everything from the blank line before `\subsubsection{The constants of Theorems … }\label{A7:s-const}` to the end of the file. The file then ends with the "Sufficient conditions" paragraph. |

Untouched in U3: C2(i′) (l.657–660), C2(ii) and the Converse (l.662–676), `A7:s-search` apart from the one phrase,
the first three paragraphs of `A7:s-visit` (l.710–721).

## Checks after the splice (U4)
- `prop:B-cert` and `app:rem-cor4` resolve (they are labels of `B_assumptions.tex` and `B2_result_remarks.tex`;
  A7 is input before them, so two LaTeX passes are needed).
- No `\ref{A7:s-const}`, `\ref{A7:propX}` or `\todo` left in A7; `Vershynin2018` is still cited (l.397–408).
- Every other base label of A7 survives: `app:thm5`, `A7:s-conv`, `A7:lemM`, `A7:IN`, `A7:FK`, `A7:s-T`, `A7:stay`,
  `A7:dom`, `A7:round`, `A7:s-C1`, `A7:s-C2`, `A7:design`, `A7:improve`, `A7:C1`, `A7:C2`, `A7:C3`, `A7:C5`, `A7:C6`,
  `A7:amp1`, `A7:amp2`, `A7:s-search`, `A7:s-visit`.
- Expected size: 709–716 lines; A7 ends near p.161.2 of the build.

## Where the duplicates are (evidence for Z1–Z3)
| A7 text | Already printed at |
|---|---|
| "Comparison" (l.738–741) | `B_assumptions.tex` l.680–683; `B2_result_remarks.tex` `app:rem-thm5` item 1 |
| `A7:propX` and its proof (l.744–781) | `prop:B-cert` and its proof, `B_assumptions.tex` l.685–717 (same design, same four proof steps) |
| "What the design shows" (l.783–787) | `B_assumptions.tex` l.719–721; `app:rem-thm5` items 1 and 5 |
| "The class s₀=1" (l.789–793) | asserted only, `B_assumptions.tex` l.721: the proof is kept in A7 (4 lines) |
| "Three consequences" (l.678–681) | `app:rem-thm5` item 2 |
| Sufficient conditions, statement (l.723) | `app:rem-cor4` (statement only: the proofs stay in A7) |
