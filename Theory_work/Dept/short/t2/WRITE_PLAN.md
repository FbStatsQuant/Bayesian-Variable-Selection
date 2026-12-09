# Team T2: writing plan for CP-B (starts when HQ signs CP-A; nothing below is started before)

Product: `Theory_work/Dept/short/t2/THM2_SHORT.md`, the signed proof of Thm 2 + Cor 1 made shorter along CP_A v2 §4 (read `audit/ASTRA_CPA.md` and `audit/ASTRA_CPA_RESPONSES.md` first).
The signed `Theory_work/Dept/t2/THM2.md` is never edited. The appendix tex is updated by the Writing Dept after the
merge, from our edit lists. The Lean code is written by the Lean Dept from our handoff note.

## Fixed rules for every writer
- Same proof: skeleton, events (G1)–(G4), $\mathcal E_1$, $\mathcal E_2(q_n)$, $\mathcal A_n$, Theorem FD's statement, lemma roles and
  all constants of the statement as signed. Only the five allowed kinds (CP_A §4.2–§4.3).
- §1 (statement) and §2 (assumptions) are copied verbatim from THM2.md.
- Every lemma keeps a number; numbering of Part A stays (THM3.md cites A.1, A.2, A.4, A.6 by number).
- Each writer delivers, with the text, the old ↔ new table for its Part (signed lines → new lines, kind).
- **Rulings already made (CP-A v2, after Astra):** the signed constants $c_1=1/576$, $c_2=10^{-5}$ stay and the
  degenerate-direction step of B.3 stays; the Chernoff calculation may be written once with the two signed parameter
  rows. The union over $j\in J^{\rm samp}$ of $\mathcal U_j$ keeps its signed order (the family bound is displayed once and
  applied to each $\mathcal U_j$, and once to all underfits under BM). C.2 keeps its own scale event. The inlined C.7(b)
  keeps the signed order Fit, Signal, Noise, Conclusion. The size restriction in (G4) stays. A.5(d) carries the bound
  $s_0+m^\sharp_n\le C_m\log n$ once, for B.5(iv) and Part C. C.2's contrast density is taken from the A.1/A.2 integral.
- **Cor 2G's request 4, accepted (2026-12-08):** Lemmas C.5 and C.8 are NOT inlined; C.7 keeps (a), (b); C.9 stays a
  lemma. C.4(c), C.4(d), C.5, C.7(b), C.8(b), C.9 state their inputs as explicit deterministic hypotheses (same
  proofs), then one paragraph says the hypotheses hold on the good event in the class. This supersedes the inlining
  rows of CP_A 4.3 for C.5, C.7(b), C.8.
- Waiting on HQ: D6 (Laurent–Massart citation for C.1(a)): write C.1(a) in BOTH forms, the signed proof in the text
  and the cited form in a marked box.

- **(B.1) for a general window** (accepted request from Cor 2G, via the manager): state identity (B.1) as a displayed
  item for every integer $q\ge1$: on $\mathcal E_1\cap\mathcal E_2(q)$, $u^\top G_Tu\ge\frac n4\lambda_{\min}(\Gamma_T)\|u\|^2$ for
  $1\le|T|\le q$. Derivation as signed (THM2.md l.398–403) with $q$ for $q_n$; Lemma B.5 uses it at $q=q_n$.

## Wave W1 (writing; 3 seats)
| seat | writes | from |
|---|---|---|
| F2 (Fable) | Part C and Part D → `write/PART_CD.md` | `audit/F2_core_routes.md` §A (A.4.1–A.4.5 drafted text), `audit/N2_chains.md` §3–§5 for further bookkeeping compression |
| F3 (Fable) | preamble, Part A, Part B → `write/PART_AB.md` | `audit/F3_partsAB_architecture.md` §I.A (S1–S10), `audit/O3_partsAB.md` §2–§3 |
| Lead | integration → `THM2_SHORT.md`; §3 organisation (≤ 6 lines); §5 lemma status; correspondence table `CORRESPONDENCE.md` | both |

## Wave W2 (support; 2 Opus, in parallel with W1)
| seat | writes | from |
|---|---|---|
| Opus A | `A1_EDIT_LIST.md`: exact deletion list for the §A.1 selection branch (file, line range, item) and the redirect edits, in the order the Writing Dept should apply them; removed/merged lemma list with every user | `audit/O4_A1_selection_branch.md`, `audit/O1_ledger_usage.md` §2 |
| Opus B | `LEAN_HANDOFF.md`: new paper skeleton ↔ Lean files; paper lemmas inlined/merged and the Lean lemmas that stay finer; Lean delta list (import pruning, dead code, duplicates) with file:line; what needs manager coordination (shared files) | `audit/O2_lean.md`, `CORRESPONDENCE.md` |

## Wave W3 (checks; after W1). Owner rule: the gating independent check is a FABLE that did not write the text
| seat | does | counts as |
|---|---|---|
| F2 (wrote C, D) | line check of section 3, preamble, Parts A, B of `THM2_SHORT.md` against THM2.md: every inequality, constant, index; and of F3's old/new table -> `check/FABLE_CHECK_AB.md` | **the independent check** |
| F3 (wrote A, B) | the same for Parts C, D and F2's old/new table -> `check/FABLE_CHECK_CD.md` | **the independent check** |
| Lead (wrote neither) | `CORRESPONDENCE.md`: every signed step has a row, nothing on the path dropped; frozen constants and onsets traced end to end; cross-references between the two parts -> `check/LEAD_CHECK.md` | **the independent check** of the table |
| Opus x2 | line-by-line maps (each signed sentence or display -> where it is in the short text, or why it was cut) for A-B and C-D -> `check/MAP_AB.md`, `check/MAP_CD.md` | support |
| Neon x1 | CONTROLLER: completeness and consistency of every unit's output (numbering, cross-references, undefined symbols, deliverables present), owner-rule compliance, correspondence table kept, duplicated work; flags drift to the lead -> `check/CONTROL.md`. No maths review | control |
| Astra | review of `THM2_SHORT.md` + `CORRESPONDENCE.md` -> `check/ASTRA_CPB.md`; the Fables answer each point in writing | reviewer |

## CP-B contents (BRIEF §6)
`THM2_SHORT.md`; length ledger before/after (lines measured; pages estimated at 41 THM2.md lines per page and, for §A.1,
from the tex line counts); `A1_EDIT_LIST.md` with the removed/merged lemma list; `CORRESPONDENCE.md`; Astra's review and
the answers; `LEAN_HANDOFF.md`; `LATER.md`; open points.
