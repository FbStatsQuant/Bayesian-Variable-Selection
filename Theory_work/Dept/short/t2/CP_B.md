# CP-B: Theorem 2 with Corollary 1 (Team T2, proof-shortening campaign)

Lead: T2 orchestrator (Fable 5.2). 2026-12-09, 08:25 CST. Sent late: the lead was stopped by a usage limit from 00:15 to 08:10 CST.
Statements, assumptions and constants are frozen and unchanged. Signed proof: `Theory_work/Dept/t2/THM2.md`.

## 1. Result in five lines

1. **The older duplicate proof of the selection result is removed from §A.1** (commit `062cc396` on `dept/theory-a1-short`): about 14 pages. §A.1 goes from 56 to 29.5 pages (with T1's removal of the misspecification branch).
2. **The proof of Theorem 2 and Corollary 1 is the same proof, 7% shorter in lines and 2% shorter in pages** (commit `ab7a4a37`; typesetting fixes from the port check in `a601de04`). Markdown: 631 → 586 lines. Tex: 820 → 763 lines. Pages: 15.35 → 15.0.
3. **Its tools now stand once, as Section A.1.9** (`A0t_tools.tex`, 4.5 pages), so §A.3 itself is 10.5 pages. The tool merge with Theorem 1's copies (decision D5) is **pending**: T1 makes that commit. Until then the §A.1 twins are still printed and the notation seam is open.
4. **No event, probability bound, threshold or constant differs from the signed proof.** Two non-author Fables: PASS. Astra: sound with fixes, all applied.
5. **The CP-A target for §A.3 (about 495 lines, 11.7 pages before the tool move) was missed.** HQ was told at 23:25 CST and ruled "the faithful text". Reasons in §4.

The whole paper builds at **208 pages** on `dept/theory-a1-short` (at `a601de04`) (243 before the campaign), with 0 undefined references, 0 multiply defined labels and 0 LaTeX errors.

## 2. Where everything is

| item | location |
|---|---|
| shortened proof, working text (frozen v1.1, commit 98db3b49) | `THM2_SHORT.md` (§4 is the proof) |
| shortened proof, paper | `Manuscript/jrssb_draft/appendix/A2_thm2.tex` and `A0t_tools.tex` on `dept/theory-a1-short` at `a601de04` (merged into `dept/theory-t2-short`) |
| tex units and the script that assembles the two files | `tex/` (`assemble.sh`) |
| old ↔ new correspondence, 113 rows | `CORRESPONDENCE.md` |
| removed / merged lemma list, with users | `REMOVED_MERGED.md`; edit list of the §A.1 cut: `A1_EDIT_LIST.md`; integration: `a1cut/INTEGRATION_REPORT.md` |
| claims retired with the §A.1 branch (R1–R11) | `RETIRED_CLAIMS.md` |
| reviews and answers | `check/FABLE_CHECK_AB.md`, `check/FABLE_CHECK_CD.md`, `check/ASTRA_CPB.md`, `check/REVIEW_RESPONSES.md`; v1 → v1.1 diff: `check/DIFF_v1_v11.patch` |
| Lean handoff note | `LEAN_HANDOFF.md`, with `check/LEAN_DECLS.md` |
| savings outside our scope | `LATER.md` |
| owner options (route changes) | `CP_A.md` §6, `PRIORITY2_DOSSIER.md` |

## 3. Length ledger

**Working proof, §4 (raw lines).**

| part | signed | short v1.1 | change |
|---|---|---|---|
| Plan and standing notation | 18 | 19 | +1 |
| Part A, algebra of the posterior | 110 | 97 | −13 |
| Part B, the design event | 151 | 136 | −15 |
| Part C, the fixed-design core | 257 | 232 | −25 |
| Part D, Theorem 2, Corollary 1, notes | 95 | 102 | +7 (holds the rate lower bound, moved from Part A) |
| **total** | **631** | **586** | **−45 (−7.1%)** |

**Paper (measured on the builds; positions of the headings in the PDF).**

| | before | after | change |
|---|---|---|---|
| tex lines of the proof | 820 (`A2_thm2.tex`) | 763 (500 in `A2_thm2.tex` + 263 in `A0t_tools.tex`) | −57 (−7.0%) |
| pages of the proof | 15.35 | 15.0 (10.5 in §A.3 + 4.5 in §A.1.9) | −0.35 (−2.3%) |
| §A.1 selection branch (ours to delete) | about 14 pages, 865 net tex lines | 0 | −14 pages |
| §A.1 in all | 56 pages | 34.0 (29.5 + the 4.5 pages of tools) | −22 pages |
| whole paper | 243 pages | 208 pages | −35 pages |

Of the 35 pages: T1's misspecification removal 12, our selection cut 14, Cor 2G's shortened proof about 8, our port 1.

**Lean.** We wrote no Lean. The handoff note expects 16,104 → about 13,000 code lines for the Theorem 2 closure (−19%), about 11,600 if the shared Theorem 1 files are split (approved by the Lean Dept as an internal refactor). These are estimates from reading; the Lean Dept reports built numbers.

## 4. What was done, and why the CP-A estimate missed

Done, all inside the same proof:
- inlined: the signal-to-noise bound (signed B.4) into B.5(ii); the one-superset bound (C.5) into the proof of C.6; the signal and noise steps (C.8) into C.7(b); the assembly (C.9) into the first paragraph of the proof of the fixed-design proposition;
- moved: the rate lower bound (A.7) to Step 8, its only use;
- proved by citation: the two chi-square tail bounds of C.1(a), inequalities (4.3), (4.4) of Laurent and Massart (2000), stated for integer degrees of freedom;
- cut: nine tangents (remarks on where constants come from, recaps, the item B.5(v)); bookkeeping and wording compressed.

Not done, by HQ's rulings: every numerical value is kept ($c_1=1/576$, $c_2=10^{-5}$, the window 2, the explicit $C_T$, the separate Chebyshev step); the union over missing predictors keeps its order; B.1(iii) is kept; the notes keep their proofs. One of our own cuts was reverted by the lead: the $2^j$ form of Lemma C.6 put the condition $q_n\le\frac12$ on a larger $q_n$, so $n_0$ could have exceeded the signed value and the Lean constant. C.6 is back to the signed $\Upsilon_n$, $q_n$, $\epsilon_n$.

**Why about 495 lines was not reached.** The CP-A figure came from drafts with placeholders, which undercounted the text that must stay; and the rulings listed above keep nearly all of the signed text. Astra read the frozen text and found only 4 to 6 more lines of same-proof saving. So about 586 lines is the floor of this proof under the owner rule. Anything below it is a route change (§8).

**Why pages fall less than lines.** The cuts are mostly short sentences and remarks; the displays, which take the space, are all kept.

## 5. Checks

| text | checker | verdict |
|---|---|---|
| `THM2_SHORT.md` §3, Plan, Parts A–B | F4, a Fable who wrote none of it | v1: pass with fixes; **v1.1: PASS** |
| `THM2_SHORT.md` Parts C–D, constants and onsets end to end | F5, a Fable who wrote none of it | v1: pass with fixes; **v1.1: PASS**; the $n_0$ list is the signed one or exactly equivalent, condition by condition |
| whole short proof (v1) | Astra | **sound with fixes**: 0 false or unproved steps; 2 major and 9 minor wording points, all applied in v1.1 |
| correspondence table | its author by script; **F7, an independent non-author Fable** (`check/CORRESPONDENCE_CHECK.md`) | **PASS WITH FIXES** (0 RULE, 0 WRONG, 2 GAP, 10 MINOR; all fixes to the table, none to `THM2_SHORT.md`; all 12 findings F1–F12 applied in `CORRESPONDENCE.md`, F6 confirmed by lead as bookkeeping within the rule) |
| §A.1 cut | full build; grep for every removed label | 0 undefined references; no reader of a removed label is left |
| tex port against v1.1 | lead, by script: every formula, in order | **identical** (apart from two typesetting changes and the pointer sentences of the tool move) |
| tex port, prose and cross-references | F6, a fresh Fable | **PASS WITH FIXES** (`check/PORT_CHECK.md`): no sentence missing or changed in meaning, every cross-reference and item letter right, all lemma hypotheses identical; 7 minor findings, none of content; the 5 that asked for an edit are applied in `a601de04` |

Not done: the Neon controller pass (dropped for time; the checks above cover its list).

## 6. Correspondence, old ↔ new

113 rows: kept verbatim 47, kept and compressed 40, inlined 8, moved 8, cut as tangent 9, proved by citation 1 (counts updated per F7's check). Each row gives the line ranges in both texts, the Lean declaration, and what changed. Events: none changed. Thresholds: none changed (three exact rewordings, for example $\rho_n\le1$ written as $8(M+1)\le N\varphi_0^2$; #7 same threshold $n\ge3$, re-derived arithmetic). Frozen constants: none changed (intermediate $e^{\rho_n}$, $+\rho_n$ read $e$, $+1$, same threshold $\rho_n\le1$ applied earlier). Line numbers are those of v1.1.

## 7. §A.1

- **Removed (`062cc396`):** `A0g_proof_S.tex`; the selection statements of `A0a`; the fixed-design selection results of `A0d`, `A0e`, `A0i`; `rem:th-thresholds` at T1's request; `lem:B-floor` outright (Cor 2G no longer cites it). Kept: the remark that $M=1$ is always admissible. The three pointers for $C_q$ go to the display `eq:csel`. Lean: doc-comments only.
- **One anchor left:** the label `def:B-msharp` at `A0d_cited.tex` l.40–41, for `A1_thm1.tex` l.306, until T1's port.
- **Retired claims:** eleven stronger or more explicit claims of the deleted text that Theorem 2 does not state (for example the sharper threshold when $p\ge n^a$, the explicit onset $n_{\rm fd}$). None is used anywhere. List: `RETIRED_CLAIMS.md`.
- **Tools file (`ab7a4a37`):** `A0t_tools.tex`, Section A.1.9: standing notation; signed A.1–A.6; C.1; the row setting; B.1–B.3. Labels `A2:*` and item letters unchanged, so Cor 2G's and Cor 3's citations stay valid.
- **D5, pending (required by HQ):** T1 removes the §A.1 twins, adds its own items, keeps the old labels as short crosswalk statements, and points Theorem 1 at the survivors; a non-author Fable checks it against both signed proofs. T1 has the SHA. The saving is the size of the twins; T1 reports it.

## 8. Lean handoff note (`LEAN_HANDOFF.md`)

- No Lean statement and no Lean lemma has to change: the short proof is the same proof, and the Lean lemmas are as fine as or finer than the paper's.
- The work is shortening the existing Lean by the note's delta list (import pruning, unreferenced declarations, duplicates, merging the two loss proofs).
- Rulings already given: item 16 (the size-tail constant by an explicit bound) is declined, an owner option; item 17 (splitting shared Theorem 1 files) is approved on the Lean side. NOTS cap 4 jobs / 64 cores.
- The revert of Lemma C.6 means the note's premise holds exactly: the Lean `NCond.q` encodes the signed $q_n$, which is again the paper's.
- The note was sent to the Lean Dept on 12-08. No prototype branch from T2.

## 9. Owner options and LATER

- **Route changes (not carried out):** RC-1 to RC-11 and ST-1 in `CP_A.md` §6, with line savings. **ST-1 ($C_{\rm sel}=2\sqrt{c_0}$) is parked by the owner (12-09):** recorded in `LATER.md` with its one-display argument; adopted only if Theorem 2 is reopened for another reason. The two developed in `PRIORITY2_DOSSIER.md`: P1, Part C by the §A.1-style core, about −33 lines (−0.8 page), with about a third of the Lean fixed-design module rewritten; P2, one concentration statement shared with Cor 2G, about −8 lines for Theorem 2 alone. The team's recommendation stands: neither is clearly worth it.
- **Outside our scope:** `LATER.md` (Theorem 3, Cor 2G, Cor 3, Theorems 4 and 5, and notes for the Writing Dept).

## 10. Open

1. D5 (T1). 2. ~~The anchor `def:B-msharp`~~ (closed by T1's port `c1ee9f97`). 3. ~~A Fable read of the correspondence table~~ (closed: F7 PASS WITH FIXES, all 12 table fixes applied). **CP-B SIGNED and MERGED to `main` (`219e5d0a`).** L-M5 pointer erratum applied (`e543146d`).
