# Item-level reference graph of §A.1 (script: scratch itemgraph.py; label-based, prose references not seen)

Segments = labelled environments (statement + following text up to the next segment) and paragraph/subsubsection blocks.
`direct` = roots that reference the segment directly; `reach` = roots that reach it transitively through §A.1 (A0b notation tables and the A0 roadmap do not propagate). Roots: T1=A1, T2=A2, T3=A3, C2G=A4, C3=A5, T4=A6, T5=A7, AppB=B*, main=sections.


## A0_preliminaries

| lines | n | segment | direct | reach | refs out (A0 only) |
|---|---|---|---|---|---|
| 1-18 | 18 | head: (file head) |  |  |  |
| 19-46 | 28 | app:prelim | C2G | C2G | cor:th-fixed, cor:th-many, lem:B-aux-below, sec:B-cited, sec:B-cited-proofs, sec:B-design, sec:B-notation, sec:B-proof-D, sec:B-proof-M, sec:B-proof-S, sec:B-tools, sec:theory-setting, thm:th-dist, thm:th-mis, thm:th-select |

## A0a_setting

| lines | n | segment | direct | reach | refs out (A0 only) |
|---|---|---|---|---|---|
| 1-6 | 6 | head: (file head) |  |  |  |
| 7-32 | 26 | sec:theory-setting |  | C2G C3 T1 | cor:th-many, sec:B-proof-D, sec:B-proof-M, thm:th-dist |
| 33-58 | 26 | paragraph: \paragraph{The posterior.} A posterior draw $(S,\theta_S,v)$ |  | C2G C3 T1 |  |
| 59-68 | 10 | paragraph: \paragraph{Sparse sets and thresholds.} A \emph{sparse set}  |  |  | rem:th-thresholds |
| 69-72 | 4 | paragraph: \paragraph{Exceptional data sets.} The proofs work on data s |  |  |  |
| 73-74 | 2 | sec:theory-density |  |  |  |
| 75-88 | 14 | thm:th-dist |  | C2G C3 T1 | rem:th-thresholds, sec:B-proof-D |
| 89-100 | 12 | sec:theory-selection |  |  |  |
| 101-107 | 7 | rem:th-floor |  |  |  |
| 108-128 | 21 | thm:th-select |  | C2G C3 T1 | paragraph: \paragraph{Fixed-design selection.} Consider a sequence of f |
| 129-151 | 23 | rem:th-thresholds |  | C2G C3 T1 | prop:B-lb, sec:B-proof-S, thm:th-select |
| 152-161 | 10 | cor:th-fixed |  | C2G C3 T1 | thm:th-select |
| 162-189 | 28 | sec:theory-mis |  | C2G C3 T1 | paragraph: \paragraph{The posterior.} A posterior draw $(S,\theta_S,v)$ |
| 190-212 | 23 | thm:th-mis |  | C2G C3 T1 | sec:B-proof-M |
| 213-246 | 34 | cor:th-many |  | C2G C3 T1 | lem:B-aux-below, lem:B-red, rem:th-thresholds, sec:B-proof-M, thm:th-dist, thm:th-select |

## A0b_notation

| lines | n | segment | direct | reach | refs out (A0 only) |
|---|---|---|---|---|---|
| 1-2 | 2 | head: (file head) |  |  |  |
| 3-4 | 2 | sec:B-notation |  | C2G C3 T1 |  |
| 5-143 | 139 | paragraph: \paragraph{Notation.} Tables~\ref{tab:B-not-1}--\ref{tab:B-n |  |  | cor:th-fixed, cor:th-many, def:B-fd, def:B-msharp, lem:B-aux-core, lem:B-aux-fd, lem:B-aux-mix, lem:B-aux-ridge, lem:B-des, lem:B-floor, lem:B-hell, lem:B-scale, lem:B-score, lem:B-unif, lem:B-window, paragraph: \paragraph{Constants.} Evaluate~\eqref{eq:B-contract} at $\s, paragraph: \paragraph{Constants.} Fix an integer $\bar s\ge0$, $A\ge1$,, paragraph: \paragraph{Constants.} Let $j_0=\lceil(2A+ |
| 144-164 | 21 | paragraph: \paragraph{Coded quantities and the three scales.} In the pr |  |  |  |
| 165-172 | 8 | paragraph: \paragraph{The proof domain.} As stated in Section~\ref{sec: |  |  | sec:theory-setting |
| 173-178 | 6 | paragraph: \paragraph{Thresholds.} Assumptions~A4 and~A5 are used on sp |  |  | sec:theory-setting, thm:th-dist, thm:th-select |

## A0c_tools

| lines | n | segment | direct | reach | refs out (A0 only) |
|---|---|---|---|---|---|
| 1-2 | 2 | head: (file head) |  |  |  |
| 3-6 | 4 | sec:B-tools |  | C2G C3 T1 |  |
| 7-34 | 28 | lem:B-post | C2G T3 | C2G C3 T1 T3 |  |
| 35-47 | 13 | paragraph: \paragraph{Setting of the next lemma.} Let $n\ge3$, and let  |  |  | sec:theory-setting |
| 48-127 | 80 | lem:B-score | C2G C3 T1 | C2G C3 T1 |  |
| 128-140 | 13 | paragraph: \paragraph{Setting of the next lemma.} Fix $n\ge3$ and a raw |  |  | paragraph: \paragraph{The posterior.} A posterior draw $(S,\theta_S,v)$ |
| 141-212 | 72 | lem:B-scale | C2G T1 | C2G C3 T1 | lem:B-score, paragraph: \paragraph{The posterior.} A posterior draw $(S,\theta_S,v)$ |
| 213-291 | 79 | lem:B-hell | C2G C3 T1 | C2G C3 T1 | lem:B-scale, sec:B-proof-M, thm:th-dist |
| 292-316 | 25 | lem:B-window | T1 | C2G C3 T1 | rem:th-thresholds, thm:th-select |

## A0d_cited

| lines | n | segment | direct | reach | refs out (A0 only) |
|---|---|---|---|---|---|
| 1-2 | 2 | head: (file head) |  |  |  |
| 3-17 | 15 | sec:B-cited |  | C2G C3 T1 | prop:B-S-exp, prop:B-conc, prop:B-contract, prop:B-cutoff, prop:B-fd, prop:B-fd-exp, prop:B-lb, sec:B-cited-proofs, sec:B-design, sec:B-proof-D, sec:B-proof-S, sec:B-tools, thm:th-dist, thm:th-mis, thm:th-select |
| 18-25 | 8 | paragraph: \paragraph{Fixed designs.} A \emph{fixed design} is a pair $ |  |  | lem:B-score |
| 26-40 | 15 | def:B-msharp | T1 | C2G C3 T1 |  |
| 41-47 | 7 | prop:B-cutoff |  | C2G C3 T1 |  |
| 48-74 | 27 | def:B-fd | T1 | C2G C3 T1 | def:B-msharp |
| 75-96 | 22 | paragraph: \paragraph{Design events.} Let the rows $x_1,\dots,x_n$ be i |  |  |  |
| 97-122 | 26 | prop:B-conc | T1 | C2G C3 T1 |  |
| 123-129 | 7 | paragraph: \paragraph{Posterior contraction for a random design.} At a  |  |  | def:B-fd |
| 130-159 | 30 | prop:B-contract | T1 | C2G C3 T1 | lem:B-aux-core, lem:B-hell, paragraph: \paragraph{Constants.} Fix an integer $\bar s\ge0$, $A\ge1$,, sec:B-cited-proofs |
| 160-177 | 18 | paragraph: \paragraph{Fixed-design selection.} Consider a sequence of f |  | C2G C3 T1 | def:B-fd, lem:B-floor, prop:B-fd, sec:B-cited-proofs, thm:th-select |
| 178-191 | 14 | prop:B-fd |  | C2G C3 T1 |  |
| 192-204 | 13 | prop:B-fd-exp |  | C2G C3 T1 |  |
| 205-210 | 6 | prop:B-lb |  | C2G C3 T1 | rem:th-thresholds |

## A0e_design

| lines | n | segment | direct | reach | refs out (A0 only) |
|---|---|---|---|---|---|
| 1-2 | 2 | head: (file head) |  |  |  |
| 3-17 | 15 | sec:B-design |  | C2G C3 T1 | def:B-fd, lem:B-des, lem:B-floor, prop:B-conc, sec:B-cited, sec:B-notation, thm:th-dist, thm:th-select |
| 18-89 | 72 | lem:B-des | C2G C3 T1 | C2G C3 T1 | lem:B-scale, prop:B-conc |
| 90-101 | 12 | paragraph: \paragraph{Setting of the next lemma.} Work in the unit-nois |  |  | def:B-msharp |
| 102-259 | 158 | lem:B-floor | C2G | C2G C3 T1 | lem:B-aux-below, lem:B-window, paragraph: \paragraph{Fixed-design selection.} Consider a sequence of f, prop:B-conc, prop:B-cutoff, prop:B-fd, prop:B-fd-exp, sec:B-cited, sec:B-proof-S, thm:th-select |
| 260-274 | 15 | paragraph: \paragraph{Classes of fixed designs.} Fix an integer $\sz\ge |  |  | sec:B-cited |
| 275-289 | 15 | lem:B-unif |  | C2G C3 T1 | prop:B-fd |

## A0f_proof_D

| lines | n | segment | direct | reach | refs out (A0 only) |
|---|---|---|---|---|---|
| 1-2 | 2 | head: (file head) |  |  |  |
| 3-10 | 8 | sec:B-proof-D |  | C2G C3 T1 | paragraph: \paragraph{Constants.} Evaluate~\eqref{eq:B-contract} at $\s, prop:B-contract, sec:B-cited, sec:B-design, thm:th-dist |
| 11-27 | 17 | paragraph: \paragraph{Reading of Proposition~\ref{prop:B-contract}.} Fo |  |  | lem:B-scale, prop:B-contract |
| 28-46 | 19 | paragraph: \paragraph{Constants.} Evaluate~\eqref{eq:B-contract} at $\s |  | C2G C3 T1 | lem:B-window, prop:B-conc, prop:B-contract, thm:th-dist |
| 47-64 | 18 | paragraph: \paragraph{Exceptional data sets.} Outside the proof domain  |  |  | lem:B-D-exc, prop:B-contract, sec:B-notation, thm:th-dist |
| 65-80 | 16 | paragraph: \paragraph{Setting of the next lemma.} The design event of t |  |  | lem:B-scale, prop:B-D-explicit, prop:B-contract, sec:B-cited |
| 81-130 | 50 | lem:B-D-exc | T1 | T1 | lem:B-des, prop:B-contract |
| 131-132 | 2 | paragraph: \paragraph{Explicit form.} We prove Proposition~\ref{thm:th- |  |  | thm:th-dist |
| 133-217 | 85 | prop:B-D-explicit |  |  | lem:B-D-exc, lem:B-des, lem:B-scale, lem:B-window, paragraph: \paragraph{Constants.} Evaluate~\eqref{eq:B-contract} at $\s, prop:B-contract, thm:th-dist |

## A0g_proof_S

| lines | n | segment | direct | reach | refs out (A0 only) |
|---|---|---|---|---|---|
| 1-2 | 2 | head: (file head) |  |  |  |
| 3-148 | 146 | sec:B-proof-S |  | C2G C3 T1 | cor:th-fixed, def:B-fd, lem:B-floor, lem:B-post, lem:B-score, lem:B-unif, lem:B-window, paragraph: \paragraph{Fixed-design selection.} Consider a sequence of f, prop:B-fd, rem:th-thresholds, sec:B-cited, sec:B-design, thm:th-select |
| 149-152 | 4 | paragraph: \paragraph{Expected posterior loss under Proposition~\ref{th |  |  | thm:th-select |
| 153-192 | 40 | prop:B-S-exp |  | C2G C3 T1 | lem:B-floor, prop:B-fd-exp, rem:th-thresholds, sec:B-design, thm:th-select |

## A0h_proof_M

| lines | n | segment | direct | reach | refs out (A0 only) |
|---|---|---|---|---|---|
| 1-2 | 2 | head: (file head) |  |  |  |
| 3-20 | 18 | sec:B-proof-M |  | C2G C3 T1 | cor:th-many, lem:B-aux-below, lem:B-hell, lem:B-lil, lem:B-pop, lem:B-post, lem:B-red, lem:B-score, thm:th-dist, thm:th-mis, thm:th-select |
| 21-101 | 81 | paragraph: \paragraph{Setting and notation under Assumption~A8.} Throug |  | C2G C3 T1 | lem:B-F2, lem:B-score, paragraph: \paragraph{The posterior.} A posterior draw $(S,\theta_S,v)$, sec:B-cited, sec:B-notation, sec:theory-mis, sec:theory-setting, thm:th-mis |
| 102-148 | 47 | lem:B-pop | C3 | C2G C3 T1 |  |
| 149-177 | 29 | lem:B-F1 |  | C2G C3 T1 | lem:B-score, paragraph: \paragraph{Setting and notation under Assumption~A8.} Throug |
| 178-230 | 53 | lem:B-F2 |  | C2G C3 T1 | lem:B-F1, lem:B-pop, paragraph: \paragraph{Setting and notation under Assumption~A8.} Throug |
| 231-485 | 255 | lem:B-lil |  | C2G C3 T1 | lem:B-F1, lem:B-F2, lem:B-hell, lem:B-pop, lem:B-post, lem:B-score, paragraph: \paragraph{Setting and notation under Assumption~A8.} Throug, thm:th-mis |
| 486-561 | 76 | lem:B-red | C3 T1 | C2G C3 T1 | cor:th-many, rem:th-thresholds, sec:theory-mis, sec:theory-setting, thm:th-dist, thm:th-select |
| 562-566 | 5 | paragraph: \paragraph{A signal below the threshold.} The next lemma pro |  |  | cor:th-many |
| 567-644 | 78 | lem:B-aux-below |  | C2G C3 T1 | cor:th-many, lem:B-score, thm:th-select |

## A0i_cited_proofs

| lines | n | segment | direct | reach | refs out (A0 only) |
|---|---|---|---|---|---|
| 1-2 | 2 | head: (file head) |  |  |  |
| 3-11 | 9 | sec:B-cited-proofs |  | C2G C3 T1 | lem:B-aux-chi, lem:B-aux-transfer, prop:B-conc, prop:B-contract, prop:B-cutoff, prop:B-fd, prop:B-fd-exp, prop:B-lb, sec:B-cited, sec:B-design, sec:B-notation, sec:B-proof-M |
| 12-17 | 6 | paragraph: \paragraph{Auxiliary lemmas.} Lemmas~\ref{lem:B-aux-subg}--\ |  |  | lem:B-aux-core, lem:B-aux-fd, lem:B-aux-mix, lem:B-aux-subg, lem:B-aux-transfer, prop:B-contract, prop:B-fd, prop:B-fd-exp |
| 18-48 | 31 | lem:B-aux-subg |  | C2G C3 T1 |  |
| 49-86 | 38 | lem:B-aux-det | C2G T1 | C2G C3 T1 | lem:B-score |
| 87-102 | 16 | lem:B-aux-chi | C2G | C2G C3 T1 |  |
| 103-121 | 19 | lem:B-aux-prior | C2G T1 | C2G C3 T1 |  |
| 122-140 | 19 | lem:B-aux-tail | C2G | C2G C3 T1 | lem:B-aux-prior |
| 141-161 | 21 | lem:B-aux-ridge | C2G | C2G C3 T1 |  |
| 162-401 | 240 | lem:B-aux-mix |  | C2G C3 T1 | def:B-msharp, lem:B-aux-det, lem:B-aux-subg, lem:B-score, prop:B-conc, prop:B-cutoff |
| 402-407 | 6 | paragraph: \paragraph{Proposition~\ref{prop:B-contract}: a fixed-design |  |  | lem:B-aux-core, lem:B-aux-det, lem:B-aux-mix, lem:B-aux-transfer, prop:B-contract |
| 408-441 | 34 | paragraph: \paragraph{Constants.} Fix an integer $\bar s\ge0$, $A\ge1$, | T1 | C2G C3 T1 |  |
| 442-683 | 242 | lem:B-aux-core | T1 | C2G C3 T1 | lem:B-aux-chi, lem:B-aux-det, lem:B-aux-mix, lem:B-aux-prior, lem:B-aux-ridge, lem:B-aux-tail, lem:B-score, paragraph: \paragraph{Constants.} Fix an integer $\bar s\ge0$, $A\ge1$, |
| 684-814 | 131 | lem:B-aux-transfer | T1 | C2G C3 T1 | lem:B-aux-core, lem:B-hell, lem:B-scale, lem:B-score, paragraph: \paragraph{The posterior.} A posterior draw $(S,\theta_S,v)$, prop:B-contract |
| 815-820 | 6 | paragraph: \paragraph{Propositions~\ref{prop:B-fd} and~\ref{prop:B-fd-e |  |  | lem:B-aux-chi, lem:B-aux-det, lem:B-aux-fd, lem:B-aux-mix, lem:B-aux-prior, prop:B-cutoff, prop:B-fd, prop:B-fd-exp |
| 821-840 | 20 | paragraph: \paragraph{Notation of the proof.} Fix $n\ge3$ and a fixed d |  |  | lem:B-aux-det, lem:B-score |
| 841-861 | 21 | paragraph: \paragraph{Constants.} Let $j_0=\lceil(2A+1)\sz\rceil+1$ and |  |  | paragraph: \paragraph{Fixed-design selection.} Consider a sequence of f |
| 862-1110 | 249 | lem:B-aux-fd |  |  | def:B-msharp, lem:B-aux-chi, lem:B-aux-core, lem:B-aux-det, lem:B-aux-mix, lem:B-aux-prior, lem:B-score, paragraph: \paragraph{Constants.} Let $j_0=\lceil(2A+1)\sz\rceil+1$ and, paragraph: \paragraph{Notation of the proof.} Fix $n\ge3$ and a fixed d, prop:B-cutoff, prop:B-fd, prop:B-fd-exp, prop:B-lb, rem:th-thresholds |

## Totals (tex lines) by file and reach class

| file | T1 (maybe + later) | T2 | T1&T2 | later theorems only | no root reaches it |
|---|---|---|---|---|---|
| A0_preliminaries | 0 | 0 | 0 | 28 | 18 |
| A0a_setting | 205 | 0 | 0 | 0 | 41 |
| A0b_notation | 2 | 0 | 0 | 0 | 176 |
| A0c_tools | 288 | 0 | 0 | 0 | 28 |
| A0d_cited | 171 | 0 | 0 | 0 | 39 |
| A0e_design | 260 | 0 | 0 | 0 | 29 |
| A0f_proof_D | 77 | 0 | 0 | 0 | 140 |
| A0g_proof_S | 186 | 0 | 0 | 0 | 6 |
| A0h_proof_M | 637 | 0 | 0 | 0 | 7 |
| A0i_cited_proofs | 800 | 0 | 0 | 0 | 310 |
| ALL | 2626 | 0 | 0 | 28 | 794 |

Total §A.1 tex lines: 3448
