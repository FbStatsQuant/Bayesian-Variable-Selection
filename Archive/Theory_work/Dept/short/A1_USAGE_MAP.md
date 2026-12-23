# §A.1 usage map (shared appendix of the JRSS-B draft)

Bookkeeping only: citation graph, sizes and locations. No mathematical judgement. Machine-readable companion: `A1_USAGE_MAP.csv` (one row per labelled item and per "Proof of …" block, all columns).

- **Source:** `main` at `c65882c3`, files `Manuscript/jrssb_draft/appendix/A0*.tex` (§A.1, printed pp 47–102).
- **Build:** fresh scratch build (MiKTeX `pdflatex` ×3 + `bibtex`, with `-synctex=1`), 243 pages, same page count as the committed `main.pdf`. Printed numbers and label pages are read from `main.aux`; line→page positions from `main.synctex.gz`. No build product is committed. Regenerate with `a1map_tools/` (see its README).
- **Approximate pages** = sum over pages of the vertical extent of the item's lines (SyncTeX). Accuracy ±0.2 pp per item; the four notation tables of A0b float onto pp 52–55 inside A0c, so A0b/A0c figures carry ~1 pp of overlap. The per-file approximations sum to 58.8 pp for the 56 printed pages.
- **Line ranges** of an item include its proof (the `proof` environment that follows it, and any text between), and the preceding "Setting of the next lemma." / "Explicit form." / "A signal below the threshold." / "Expected posterior loss …" paragraph. This is stated in the notes column wherever it applies.

## 1. Findings from the graph (facts, not judgements)

1. **Thm 1 (+Cor 2(i)), `A1_thm1.tex`** cites 16 §A.1 labels directly: `lem:B-score` (Lemma A.7), `lem:B-scale` (Lemma A.8), `lem:B-hell` (Lemma A.9), `lem:B-window` (Lemma A.10), `def:B-msharp` (Definition A.11), `def:B-fd` (Definition A.13), `prop:B-conc` (Proposition A.14), `prop:B-contract` (Proposition A.15), `lem:B-des` (Lemma A.19), `lem:B-D-exc` (Lemma A.24), `lem:B-red` (Lemma A.36), `lem:B-aux-det` (Lemma A.39), `lem:B-aux-prior` (Lemma A.41), `eq:B-aux-CX` ((A.30)), `lem:B-aux-core` (Lemma A.45), `lem:B-aux-transfer` (Lemma A.46).
2. **Thm 2 (+Cor 1), `A2_thm2.tex` cites no §A.1 item**: no `\ref`/`\eqref` to an A0 label, no printed number, no prose name (searched: "Lemma/Proposition/Section/Appendix + name or number", "Thm D/S/M", "Appendix A.0", "earlier", "auxiliary proposition"). Its Parts A–C restate their own lemmas (§9 lists the title matches). **Hence T2-ONLY = 0 and JOINT = 0 under the citation graph.**
   - Thm 3 (+Cor 2(ii)) A3_thm3: `lem:B-post`
   - Cor 2G A4: `app:prelim`, `lem:B-post`, `lem:B-score`, `lem:B-scale`, `lem:B-hell`, `lem:B-des`, `lem:B-floor`, `lem:B-aux-det`, `lem:B-aux-chi`, `lem:B-aux-prior`, `lem:B-aux-tail`, `lem:B-aux-ridge`
   - Cor 3 A5: `lem:B-score`, `lem:B-hell`, `lem:B-des`, `lem:B-pop`, `lem:B-red`
   - Thm 4 A6: **none**
   - Thm 5 A7: **none**
3. **Main text** (`sections/*.tex`, `B_assumptions.tex`, `B2_result_remarks.tex`) cites no §A.1 label and names no §A.1 item.
4. **The five auxiliary Propositions A.1–A.5** (`thm:th-dist`, `thm:th-select`, `cor:th-fixed`, `thm:th-mis`, `cor:th-many`) and their proof blocks are cited by none of A1–A7 or the main text. Under the filtered closure they are UNUSED. Parts of their proof sections are still reached through lemmas: `lem:B-D-exc` and `prop:B-D-explicit` (A0f) from Thm 1, and `lem:B-pop`, `lem:B-F1`, `lem:B-F2`, `lem:B-red` (A0h) from Thm 1 and Cor 3.
5. In the working proofs, the LS names "Thm D / Thm S / Cor S1 / Thm M / Cor M1" denote the **signed** Theorem 1, Theorem 2, Corollary 1, Theorem 3, Corollary 2 (LS v1.2/v1.3). Propositions A.1–A.5 are the **earlier** draft statements (Thm 3.1, 3.3, Cor 3.5, Thm 3.6, Cor 3.7: header comments of A0f/A0g/A0h). The Lean files `ThmD/*.lean` and `ThmS/*.lean` cite the old labels `thm:th-dist`, `thm:th-select` for Theorem 1 and Theorem 2. These are name collisions, flagged per row.

## 2. Closure rules (how "reachable" is computed)

Nodes are LaTeX labels and text units of A0*.tex. An edge X→Y means "the text of X cites Y". Roots: every `\ref`/`\eqref` to an A0 label in A1_thm1 (T1), A2_thm2 (T2), A3_thm3 (T3), A4_cor2g_part1/2 (C2G), A5_cor3 (C3), A6_thm4 (T4), A7_thm5 (T5), and the main text (MAIN). Two closures are reported.

**FILTERED (column `class`, primary).** Edges followed:
- every `\ref`/`\eqref` in the statement or proof of a lemma, proposition, definition or remark, and in a "Proof of …" block;
- every ref in a titled `\paragraph` inside a proof section (A0f, A0g, A0h, A0i);
- from section intros and titled `\paragraph`s of the statement files (A0_preliminaries, A0a–A0e): only refs to definitional labels (`def:`, `eq:`, `tab:`, `sec:`, `app:`); refs there to lemmas/propositions/remarks are recorded as `mention`;
- structural: a proposition → its "Proof of" blocks; Prop A.1 → `prop:B-D-explicit` (A0f:131 "We prove Proposition A.1 in the following form") and → §A.1.9; Props A.2/A.3 → §A.1.10; Props A.4/A.5 → §A.1.11; each A0d proposition → the A0i intro and its own A0i paragraph group (the `\paragraph{Proposition X …}` + following "Constants"/"Notation of the proof");
- positional: a labelled item depends on its subsection intro and the titled setting paragraphs above it in the same subsection (in A0i: only those of its own proof group);
- a ref to a section label → that section's intro and its titled paragraphs (not its lemmas).

Not followed (FILTERED), but followed in RAW: (i) **backref** — a ref to one of Props A.1–A.5 or to a proof section (§A.1.9–§A.1.12) from anywhere except those propositions and their own proofs (these are mostly "is used in the proof of …" pointers); (ii) **mention** — see above; (iii) **index** — refs inside the notation tables; (iv) **commentary** — refs in untitled text blocks after an item. Never followed: refs in section headings and in the titles of proof blocks / A0i group paragraphs (self-pointers).

**RAW (column `cls_raw`).** All of the above edges followed. Where RAW differs from FILTERED, the notes say so.

**Class (HQ rule).** T1 = reachable from A1_thm1 (Thm 1 + Cor 2(i)); T2 = from A2_thm2 (Thm 2 + Cor 1); later = T3, C2G, C3, T4, T5. T1-ONLY / T2-ONLY / JOINT if reachable from T1/T2 only; LATER-ALSO if reachable from T1 or T2 **and** a later result; LATER-ONLY; UNUSED = reachable from no proof (the notes say if the main text or a working proof still names it). Untitled commentary blocks inherit the class of the item they follow (flagged).

## 3. Summary per file (FILTERED closure; units partition each file, nested displays not double-counted)

Cells: items / .tex lines / ≈pages. "Items" here are text units: labelled items with their proofs, "Proof of" blocks, section intros, titled paragraphs, untitled blocks.

| file | lines | pages (printed) | ≈pp | T1-ONLY | T2-ONLY | JOINT | LATER-ALSO | LATER-ONLY | UNUSED |
|---|---|---|---|---|---|---|---|---|---|
| A0_preliminaries.tex | 46 | 47-47 | 0.26 | — | — | — | — | 1 / 27 / 0.3 | — |
| A0a_setting.tex | 246 | 47-51 | 3.76 | — | — | — | 8 / 121 / 2.0 | — | 11 / 100 / 1.7 |
| A0b_notation.tex | 178 | 50-55 | 3.8 | — | — | — | 9 / 167 / 3.5 | — | — |
| A0c_tools.tex | 316 | 51-59 | 7.65 | — | — | — | 8 / 278 / 6.7 | 2 / 26 / 1.2 | — |
| A0d_cited.tex | 210 | 59-63 | 3.55 | 2 / 28 / 0.4 | — | — | 10 / 128 / 2.5 | 1 / 6 / 0.1 | 5 / 28 / 0.5 |
| A0e_design.tex | 289 | 63-68 | 4.91 | — | — | — | 4 / 98 / 1.7 | 1 / 123 / 2.2 | 3 / 58 / 1.0 |
| A0f_proof_D.tex | 217 | 68-71 | 3.55 | 6 / 200 / 3.3 | — | — | — | — | 1 / 8 / 0.1 |
| A0g_proof_S.tex | 192 | 71-74 | 3.26 | — | — | — | — | — | 4 / 186 / 3.2 |
| A0h_proof_M.tex | 644 | 75-85 | 10.4 | — | — | — | 7 / 268 / 4.2 | — | 10 / 358 / 6.2 |
| A0i_cited_proofs.tex | 1110 | 85-102 | 17.66 | 6 / 435 / 6.9 | — | — | 8 / 344 / 5.6 | 1 / 12 / 0.2 | 8 / 294 / 4.9 |
| **total** | 3448 | 47–102 | 58.8 | **14 / 663 / 10.7** | **0 / 0 / 0.0** | **0 / 0 / 0.0** | **54 / 1404 / 26.1** | **6 / 194 / 4.0** | **42 / 1032 / 17.7** |

RAW closure, same layout:

| file | T1-ONLY | T2-ONLY | JOINT | LATER-ALSO | LATER-ONLY | UNUSED |
|---|---|---|---|---|---|---|
| A0_preliminaries.tex | — | — | — | — | 1 / 27 / 0.3 | — |
| A0a_setting.tex | — | — | — | 18 / 215 / 3.5 | — | 1 / 6 / 0.1 |
| A0b_notation.tex | — | — | — | 9 / 167 / 3.5 | — | — |
| A0c_tools.tex | — | — | — | 10 / 304 / 7.9 | — | — |
| A0d_cited.tex | — | — | — | 18 / 190 / 3.5 | — | — |
| A0e_design.tex | — | — | — | 7 / 272 / 4.7 | — | 1 / 7 / 0.1 |
| A0f_proof_D.tex | — | — | — | 6 / 200 / 3.3 | — | 1 / 8 / 0.1 |
| A0g_proof_S.tex | — | — | — | 4 / 186 / 3.2 | — | — |
| A0h_proof_M.tex | — | — | — | 14 / 603 / 10.0 | — | 3 / 23 / 0.4 |
| A0i_cited_proofs.tex | — | — | — | 23 / 1085 / 17.6 | — | — |
| **total** | **0 / 0 / 0.0** | **0 / 0 / 0.0** | **0 / 0 / 0.0** | **109 / 3222 / 57.3** | **1 / 27 / 0.3** | **6 / 44 / 0.8** |

Labelled items only (lemmas, propositions, definitions, remarks, tables, "Proof of" blocks; displays and sections excluded), FILTERED: T1-ONLY 7 items ≈8.8 pp; T2-ONLY 0 items ≈0.0 pp; JOINT 0 items ≈0.0 pp; LATER-ALSO 24 items ≈19.5 pp; LATER-ONLY 4 items ≈3.7 pp; UNUSED 30 items ≈15.9 pp.

## 4. Items (one row per labelled item and per "Proof of" block)

Columns: printed number and title; `file:lines` (item incl. proof); printed pages; size (.tex lines / ≈pp); class FILTERED (RAW); reached from; direct users outside §A.1. Full user lists, working-proof and Lean matches follow in §5.

### A0_preliminaries.tex

| id | printed — title | lines | pp | size | class (raw) | reached from | direct users outside §A.1 |
|---|---|---|---|---|---|---|---|
| `app:prelim` | §A.1 — Notation, tools and auxiliary results | 19-46 | 47-47 | 28 / 0.26 | LATER-ONLY | C2G | C2G:A4_cor2g_part1.tex:30 |

### A0a_setting.tex

| id | printed — title | lines | pp | size | class (raw) | reached from | direct users outside §A.1 |
|---|---|---|---|---|---|---|---|
| `sec:theory-setting` | §A.1.1 — Setting and the auxiliary propositions | 7-72 | 47-48 | 66 / 1.14 | LATER-ALSO | T1,C2G,C3 | — |
| `eq:th-truth` | (A.1) — display in INTRO:sec:theory-setting | 21-24 | 47-47 | 4 / 0.16 | LATER-ALSO | T1,C2G,C3 | — |
| `eq:th-beff` | (A.2) — display in INTRO:sec:theory-setting | 28-31 | 47-47 | 4 / 0.12 | LATER-ALSO | T1,C2G,C3 | — |
| `eq:th-summaries` | (A.3) — display in U:A0a_setting:33-57 (The posterior.) | 38-40 | 47-47 | 3 / 0.13 | LATER-ALSO | T1,C2G,C3 | — |
| `eq:th-dens` | (A.4) — display in U:A0a_setting:33-57 (The posterior.) | 45-48 | 47-47 | 4 / 0.1 | LATER-ALSO | T1,C2G,C3 | — |
| `eq:th-hell` | (A.5) — display in U:A0a_setting:33-57 (The posterior.) | 51-53 | 48-48 | 3 / 0.09 | LATER-ALSO | T1,C2G,C3 | — |
| `eq:th-rates` | (A.6) — display in U:A0a_setting:33-57 (The posterior.) | 55-57 | 48-48 | 3 / 0.06 | LATER-ALSO | T1,C2G,C3 | — |
| `sec:theory-density` | §A.1.2 — Density consistency and selection: auxiliary propositions | 73-88 | 48-48 | 16 / 0.21 | UNUSED | — | — |
| `thm:th-dist` | Proposition A.1 — Consistency of the fitted density | 75-82 | 48-48 | 8 / 0.13 | UNUSED (LATER-ALSO) | — | — |
| `sec:theory-selection` | §A.1.3 — Selection of the true model: auxiliary propositions | 89-161 | 48-49 | 73 / 1.09 | UNUSED (LATER-ALSO) | — | — |
| `rem:th-floor` | Remark 2 — A checkable form of the floor | 101-106 | 48-48 | 6 / 0.13 | UNUSED | — | — |
| `thm:th-select` | Proposition A.2 — Selection consistency | 108-127 | 49-49 | 20 / 0.32 | UNUSED (LATER-ALSO) | — | — |
| `rem:th-thresholds` | Remark 3 — Thresholds and the meaning of $\OP$ | 129-145 | 49-49 | 17 / 0.27 | LATER-ALSO | T1,C2G | — |
| `cor:th-fixed` | Proposition A.3 — Fixed effects | 152-155 | 49-49 | 4 / 0.07 | UNUSED (LATER-ALSO) | — | — |
| `sec:theory-mis` | §A.1.4 — Misspecified models: auxiliary propositions | 162-246 | 49-51 | 85 / 1.24 | LATER-ALSO | T1,C3 | — |
| `eq:th-pseudo` | (A.7) — display in INTRO:sec:theory-mis | 169-177 | 49-49 | 9 / 0.15 | LATER-ALSO | T1,C3 | — |
| `thm:th-mis` | Proposition A.4 — Misspecification: fixed candidates, any response law | 190-198 | 50-50 | 9 / 0.17 | UNUSED (LATER-ALSO) | — | — |
| `cor:th-many` | Proposition A.5 — Many candidates | 213-233 | 50-50 | 21 / 0.34 | UNUSED (LATER-ALSO) | — | — |

### A0b_notation.tex

| id | printed — title | lines | pp | size | class (raw) | reached from | direct users outside §A.1 |
|---|---|---|---|---|---|---|---|
| `sec:B-notation` | §A.1.5 — Notation and conventions | 3-178 | 51-55 | 176 / 3.58 | LATER-ALSO | T1,C2G,C3 | — |
| `tab:B-not-1` | Table 9 — Notation, part 1: data, truth, method and posterior. | 18-55 | 52-52 | 38 / 0.79 | LATER-ALSO | T1,C2G,C3 | — |
| `tab:B-not-2` | Table 10 — Notation, part 2: rates, assumptions and constants. | 57-77 | 53-53 | 21 / 0.41 | LATER-ALSO | T1,C2G,C3 | — |
| `tab:B-not-3` | Table 11 — Notation, part 3: misspecification, and the design objects of the proofs. | 79-106 | 54-54 | 28 / 0.59 | LATER-ALSO | T1,C2G,C3 | — |
| `tab:B-not-4` | Table 12 — Notation, part 4: further objects of the proofs. | 108-142 | 55-55 | 35 / 0.94 | LATER-ALSO | T1,C2G,C3 | — |

### A0c_tools.tex

| id | printed — title | lines | pp | size | class (raw) | reached from | direct users outside §A.1 |
|---|---|---|---|---|---|---|---|
| `sec:B-tools` | §A.1.6 — Deterministic tools | 3-316 | 52-59 | 314 / 7.56 | LATER-ALSO | T1,C2G,C3 | — |
| `lem:B-post` | Lemma A.6 — Posterior summaries | 7-31 | 52-53 | 25 / 1.23 | LATER-ONLY (LATER-ALSO) | T3,C2G | T3:A3_thm3.tex:109; C2G:A4_cor2g_part1.tex:30, A4_cor2g_part1.tex:136, A4_cor2g_part2.tex:105, A4_cor2g_part2.tex:107, A4_cor2g_part2.tex:584 |
| `lem:B-score` | Lemma A.7 — Score and conditional posterior | 35-126 | 53-56 | 92 / 3.69 | LATER-ALSO | T1,C2G,C3 | T1: A1_thm1.tex:476; A1_thm1.tex:479; A1_thm1.tex:484; A1_thm1.tex:595; A1_thm1.tex:597; A1_thm1.tex:600; A1_thm1.tex:609; C2G:A4_cor2g_part1.tex:31, A4_cor2g_part1.tex:72, A4_cor2g_part1.tex:117, A4_cor2g_part1.tex:119, A4_cor2g_part1.tex:127, A4_cor2g_part1.tex:149; C3:A5_cor3.tex:20, A5_cor3.tex:56 |
| `lem:B-scale` | Lemma A.8 — Scale reduction | 128-205 | 56-57 | 78 / 1.12 | LATER-ALSO | T1,C2G,C3 | T1: A1_thm1.tex:30; A1_thm1.tex:51; A1_thm1.tex:58; A1_thm1.tex:60; C2G:A4_cor2g_part1.tex:31, A4_cor2g_part1.tex:51, A4_cor2g_part2.tex:508 |
| `eq:B-hell-affine` | (A.8) — display in lem:B-scale | 180-183 | 57-57 | 4 / 0.08 | LATER-ALSO | T1,C2G,C3 | — |
| `lem:B-hell` | Lemma A.9 — Hellinger bound | 213-287 | 58-59 | 75 / 1.24 | LATER-ALSO | T1,C2G,C3 | T1: A1_thm1.tex:91; A1_thm1.tex:113; A1_thm1.tex:120; A1_thm1.tex:122; C2G:A4_cor2g_part1.tex:31, A4_cor2g_part1.tex:141, A4_cor2g_part1.tex:142; C3:A5_cor3.tex:20, A5_cor3.tex:135 |
| `lem:B-window` | Lemma A.10 — Window | 292-312 | 59-59 | 21 / 0.34 | LATER-ALSO | T1,C2G | T1: A1_thm1.tex:62 |

### A0d_cited.tex

| id | printed — title | lines | pp | size | class (raw) | reached from | direct users outside §A.1 |
|---|---|---|---|---|---|---|---|
| `sec:B-cited` | §A.1.7 — Results used in the proofs of Propositions~\ref {thm:th-dist} and~\ref {thm:th-s | 3-210 | 59-63 | 208 / 3.49 | LATER-ALSO | T1,C2G,C3 | — |
| `def:B-msharp` | Definition A.11 — Data-free size cutoff | 26-36 | 60-60 | 11 / 0.2 | LATER-ALSO | T1,C2G,C3 | T1: A1_thm1.tex:306 |
| `prop:B-cutoff` | Proposition A.12 — Location of the cutoff | 41-46 | 60-60 | 6 / 0.1 | LATER-ONLY (LATER-ALSO) | C2G | — |
| `def:B-fd` | Definition A.13 — Conditions on a fixed design | 48-65 | 60-60 | 18 / 0.38 | LATER-ALSO | T1,C2G,C3 | T1: A1_thm1.tex:84; A1_thm1.tex:85; A1_thm1.tex:92 |
| `prop:B-conc` | Proposition A.14 — Design concentration | 97-121 | 61-61 | 25 / 0.47 | LATER-ALSO | T1,C2G,C3 | T1: A1_thm1.tex:68 |
| `prop:B-contract` | Proposition A.15 — Contraction bound | 130-154 | 62-62 | 25 / 0.39 | T1-ONLY (LATER-ALSO) | T1 | T1: A1_thm1.tex:34; A1_thm1.tex:90; A1_thm1.tex:111; A1_thm1.tex:119; A1_thm1.tex:123; A1_thm1.tex:124; A1_thm1.tex:126; A1_thm1.tex:161 |
| `eq:B-contract` | (A.9) — display in prop:B-contract | 134-139 | 62-62 | 6 / 0.14 | T1-ONLY (LATER-ALSO) | T1 | — |
| `eq:B-csel` | (A.10) — display in U:A0d_cited:160-176 (Fixed-design selection.) | 164-170 | 62-62 | 7 / 0.17 | LATER-ALSO | T1,C2G,C3 | — |
| `prop:B-fd` | Proposition A.16 — Fixed-design selection: the two conclusions used below | 178-190 | 62-62 | 13 / 0.23 | UNUSED (LATER-ALSO) | — | — |
| `prop:B-fd-exp` | Proposition A.17 — Fixed-design expectation bound | 192-200 | 63-63 | 9 / 0.13 | UNUSED (LATER-ALSO) | — | — |
| `prop:B-lb` | Proposition A.18 — Rate lower bound | 205-207 | 63-63 | 3 / 0.07 | UNUSED (LATER-ALSO) | — | — |

### A0e_design.tex

| id | printed — title | lines | pp | size | class (raw) | reached from | direct users outside §A.1 |
|---|---|---|---|---|---|---|---|
| `sec:B-design` | §A.1.8 — Random design | 3-289 | 63-68 | 287 / 4.86 | LATER-ALSO | T1,C2G,C3 | — |
| `lem:B-des` | Lemma A.19 — Design events | 18-80 | 63-64 | 63 / 1.07 | LATER-ALSO | T1,C2G,C3 | T1: A1_thm1.tex:68; A1_thm1.tex:77; A1_thm1.tex:88; A1_thm1.tex:148; A1_thm1.tex:308; C2G:A4_cor2g_part1.tex:238, A4_cor2g_part1.tex:267, A4_cor2g_part2.tex:510; C3:A5_cor3.tex:21, A5_cor3.tex:517, A5_cor3.tex:518, A5_cor3.tex:521 |
| `lem:B-floor` | Lemma A.20 — Two floors | 90-212 | 64-66 | 123 / 2.2 | LATER-ONLY (LATER-ALSO) | C2G | C2G:A4_cor2g_part1.tex:726, A4_cor2g_part1.tex:760 |
| `rem:B-floor-scope` | Remark A.21 — Scope of Lemma~\ref{lem:B-floor} | 214-220 | 67-67 | 7 / 0.11 | UNUSED | — | — |
| `rem:B-csel` | Remark A.22 — The constant $C_{\rm sel}$ | 222-258 | 67-67 | 37 / 0.68 | UNUSED (LATER-ALSO) | — | — |
| `lem:B-unif` | Lemma A.23 — Uniform fixed-design bound | 275-288 | 68-68 | 14 / 0.19 | UNUSED (LATER-ALSO) | — | — |

### A0f_proof_D.tex

| id | printed — title | lines | pp | size | class (raw) | reached from | direct users outside §A.1 |
|---|---|---|---|---|---|---|---|
| `sec:B-proof-D` | §A.1.9 — Proof of Proposition~\ref {thm:th-dist} | 3-217 | 68-71 | 215 / 3.55 | UNUSED (LATER-ALSO) | — | — |
| `eq:B-D-constants` | (A.11) — display in U:A0f_proof_D:28-45 (Constants.) | 33-35 | 68-68 | 3 / 0.14 | T1-ONLY (LATER-ALSO) | T1 | — |
| `lem:B-D-exc` | Lemma A.24 — Exceptional sets and the good event | 65-129 | 69-70 | 65 / 0.99 | T1-ONLY (LATER-ALSO) | T1 | T1: A1_thm1.tex:34; A1_thm1.tex:107; A1_thm1.tex:128; A1_thm1.tex:141; A1_thm1.tex:160; A1_thm1.tex:290 |
| `prop:B-D-explicit` | Proposition A.25 — Proposition~\ref{thm:th-dist} with explicit constants | 131-207 | 70-71 | 77 / 1.27 | T1-ONLY (LATER-ALSO) | T1 | — |
| `rem:B-D-as` | Remark A.26 — Almost-sure convergence | 209-216 | 71-71 | 8 / 0.15 | UNUSED | — | — |

### A0g_proof_S.tex

| id | printed — title | lines | pp | size | class (raw) | reached from | direct users outside §A.1 |
|---|---|---|---|---|---|---|---|
| `sec:B-proof-S` | §A.1.10 — Proof of Proposition~\ref {thm:th-select} and Proposition~\ref {cor:th-fixed} | 3-192 | 71-74 | 190 / 3.26 | UNUSED (LATER-ALSO) | — | — |
| `PF:thm:th-select` | proof of Proposition A.2 — Proof of Proposition A.2 | 16-136 | 72-74 | 121 / 2.12 | UNUSED (LATER-ALSO) | — | — |
| `PF:cor:th-fixed` | proof of Proposition A.3 — Proof of Proposition A.3 | 138-147 | 74-74 | 10 / 0.16 | UNUSED (LATER-ALSO) | — | — |
| `prop:B-S-exp` | Proposition A.27 — Expectation bound | 149-191 | 74-74 | 43 / 0.74 | UNUSED (LATER-ALSO) | — | — |

### A0h_proof_M.tex

| id | printed — title | lines | pp | size | class (raw) | reached from | direct users outside §A.1 |
|---|---|---|---|---|---|---|---|
| `sec:B-proof-M` | §A.1.11 — Proof of Proposition~\ref {thm:th-mis} and Proposition~\ref {cor:th-many} | 3-644 | 75-85 | 642 / 10.4 | UNUSED (LATER-ALSO) | — | — |
| `eq:B-M11` | (A.12) — display in U:A0h_proof_M:21-101 (Setting and notation under Assumption~A8.) | 68-70 | 76-76 | 3 / 0.09 | LATER-ALSO | T1,C3 | — |
| `eq:B-M12` | (A.13) — display in U:A0h_proof_M:21-101 (Setting and notation under Assumption~A8.) | 77-80 | 76-76 | 4 / 0.16 | LATER-ALSO | T1,C3 | — |
| `eq:B-M13` | (A.14) — display in U:A0h_proof_M:21-101 (Setting and notation under Assumption~A8.) | 82-85 | 76-76 | 4 / 0.09 | LATER-ALSO | T1,C3 | — |
| `lem:B-pop` | Lemma A.28 — Population least squares | 102-147 | 76-77 | 46 / 0.65 | LATER-ALSO | T1,C3 | C3:A5_cor3.tex:21, A5_cor3.tex:32 |
| `lem:B-F1` | Lemma A.29 — Deterministic score bounds | 149-173 | 77-77 | 25 / 0.33 | LATER-ALSO | T1,C3 | — |
| `lem:B-F2` | Lemma A.30 — Almost-sure limits | 178-223 | 77-78 | 46 / 0.72 | LATER-ALSO | T1,C3 | — |
| `eq:B-M31` | (A.15) — display in lem:B-F2 | 181-187 | 77-77 | 7 / 0.11 | LATER-ALSO | T1,C3 | — |
| `rem:B-F2-event` | Remark A.31 — The event $\mathcal B_0$ | 225-229 | 78-78 | 5 / 0.09 | UNUSED (LATER-ALSO) | — | — |
| `lem:B-lil` | Lemma A.32 — Score law of the iterated logarithm | 231-252 | 78-78 | 22 / 0.42 | UNUSED (LATER-ALSO) | — | — |
| `eq:B-M41` | (A.16) — display in lem:B-lil | 236-238 | 78-78 | 3 / 0.15 | UNUSED (LATER-ALSO) | — | — |
| `rem:B-lil-raw` | Remark A.33 — The raw, uncentred $\check x$ | 254-259 | 78-78 | 6 / 0.11 | UNUSED | — | — |
| `PF:thm:th-mis(ii)` | proof of Proposition A.4 — Proof of Proposition A.4(ii) | 261-298 | 78-79 | 38 / 0.73 | UNUSED (LATER-ALSO) | — | — |
| `eq:B-M51` | (A.17) — display in PF:thm:th-mis(ii) | 264-269 | 78-79 | 6 / 0.15 | UNUSED (LATER-ALSO) | — | — |
| `eq:B-M52` | (A.18) — display in PF:thm:th-mis(ii) | 287-289 | 79-79 | 3 / 0.14 | UNUSED (LATER-ALSO) | — | — |
| `PF:thm:th-mis(i)` | proof of Proposition A.4 — Proof of Proposition A.4(i) | 300-398 | 79-81 | 99 / 1.68 | UNUSED (LATER-ALSO) | — | — |
| `eq:B-M61` | (A.19) — display in PF:thm:th-mis(i) | 302-307 | 79-79 | 6 / 0.13 | UNUSED (LATER-ALSO) | — | — |
| `eq:B-M62` | (A.20) — display in PF:thm:th-mis(i) | 346-351 | 80-80 | 6 / 0.13 | UNUSED (LATER-ALSO) | — | — |
| `eq:B-M63` | (A.21) — display in PF:thm:th-mis(i) | 373-376 | 80-80 | 4 / 0.12 | UNUSED (LATER-ALSO) | — | — |
| `rem:B-F2-all` | Remark A.34 — Limits for every nonempty model | 400-410 | 81-81 | 11 / 0.2 | UNUSED | — | — |
| `PF:thm:th-mis(iii)` | proof of Proposition A.4 — Proof of Proposition A.4(iii) | 412-477 | 81-82 | 66 / 1.21 | UNUSED (LATER-ALSO) | — | — |
| `eq:B-M71` | (A.22) — display in PF:thm:th-mis(iii) | 432-434 | 81-81 | 3 / 0.08 | UNUSED (LATER-ALSO) | — | — |
| `eq:B-M72` | (A.23) — display in PF:thm:th-mis(iii) | 463-468 | 82-82 | 6 / 0.17 | UNUSED (LATER-ALSO) | — | — |
| `rem:B-M-moment` | Remark A.35 — The moment condition and the rate | 479-484 | 82-82 | 6 / 0.13 | UNUSED | — | — |
| `lem:B-red` | Lemma A.36 — The candidate problem | 486-536 | 82-83 | 51 / 0.83 | LATER-ALSO | T1,C3 | T1: A1_thm1.tex:150; A1_thm1.tex:435; C3:A5_cor3.tex:21, A5_cor3.tex:607 |
| `PF:cor:th-many` | proof of Proposition A.5 — Proof of Proposition A.5 | 538-560 | 83-84 | 23 / 0.32 | UNUSED (LATER-ALSO) | — | — |
| `lem:B-aux-below` | Lemma A.37 — Two candidates, one signal below the threshold | 562-643 | 84-85 | 82 / 1.35 | UNUSED (LATER-ALSO) | — | — |

### A0i_cited_proofs.tex

| id | printed — title | lines | pp | size | class (raw) | reached from | direct users outside §A.1 |
|---|---|---|---|---|---|---|---|
| `sec:B-cited-proofs` | §A.1.12 — Proofs of the results of Section~\ref {sec:B-cited} | 3-1110 | 85-102 | 1108 / 17.66 | UNUSED (LATER-ALSO) | — | — |
| `lem:B-aux-subg` | Lemma A.38 — Scalar sub-Gaussian facts | 18-47 | 85-86 | 30 / 0.5 | LATER-ALSO | T1,C2G,C3 | — |
| `lem:B-aux-det` | Lemma A.39 — Determinants and projections | 49-85 | 86-86 | 37 / 0.56 | LATER-ALSO | T1,C2G | T1: A1_thm1.tex:484; A1_thm1.tex:598; C2G:A4_cor2g_part1.tex:31, A4_cor2g_part1.tex:119, A4_cor2g_part1.tex:133, A4_cor2g_part2.tex:524, A4_cor2g_part2.tex:707 |
| `lem:B-aux-chi` | Lemma A.40 — Chi-square bounds | 87-101 | 86-86 | 15 / 0.23 | LATER-ALSO | T1,C2G | C2G:A4_cor2g_part1.tex:156, A4_cor2g_part1.tex:349, A4_cor2g_part2.tex:437, A4_cor2g_part2.tex:681 |
| `lem:B-aux-prior` | Lemma A.41 — Prior weights | 103-120 | 86-87 | 18 / 0.26 | LATER-ALSO | T1,C2G | T1: A1_thm1.tex:486; C2G:A4_cor2g_part1.tex:32, A4_cor2g_part1.tex:123, A4_cor2g_part2.tex:524 |
| `lem:B-aux-tail` | Lemma A.42 — Sums and tails of the prior weights | 122-139 | 87-87 | 18 / 0.29 | LATER-ALSO | T1,C2G | C2G:A4_cor2g_part1.tex:32, A4_cor2g_part1.tex:123, A4_cor2g_part1.tex:124, A4_cor2g_part2.tex:524 |
| `lem:B-aux-ridge` | Lemma A.43 — Ridge quadratic forms | 141-160 | 87-87 | 20 / 0.33 | LATER-ALSO | T1,C2G | C2G:A4_cor2g_part1.tex:32, A4_cor2g_part1.tex:116, A4_cor2g_part1.tex:127 |
| `lem:B-aux-mix` | Lemma A.44 — A probability density | 162-188 | 87-88 | 27 / 0.45 | T1-ONLY (LATER-ALSO) | T1 | — |
| `PF:prop:B-cutoff` | proof of Proposition A.12 — Proof of Proposition A.12 | 190-201 | 88-88 | 12 / 0.18 | LATER-ONLY (LATER-ALSO) | C2G | — |
| `PF:prop:B-conc` | proof of Proposition A.14 — Proof of Proposition A.14 | 203-400 | 88-91 | 198 / 3.3 | LATER-ALSO | T1,C2G,C3 | — |
| `eq:B-aux-zeta` | (A.24) — display in PF:prop:B-conc | 206-210 | 88-88 | 5 / 0.11 | LATER-ALSO | T1,C2G,C3 | — |
| `eq:B-aux-signal` | (A.25) — display in PF:prop:B-conc | 235-237 | 88-88 | 3 / 0.09 | LATER-ALSO | T1,C2G,C3 | — |
| `eq:B-aux-E2` | (A.26) — display in PF:prop:B-conc | 278-280 | 89-89 | 3 / 0.1 | LATER-ALSO | T1,C2G,C3 | — |
| `eq:B-aux-dom` | (A.27) — display in PF:prop:B-conc | 289-292 | 89-89 | 4 / 0.11 | LATER-ALSO | T1,C2G,C3 | — |
| `eq:B-aux-onedir` | (A.28) — display in PF:prop:B-conc | 319-321 | 90-90 | 3 / 0.07 | LATER-ALSO | T1,C2G,C3 | — |
| `eq:B-aux-centred` | (A.29) — display in PF:prop:B-conc | 365-368 | 90-90 | 4 / 0.1 | LATER-ALSO | T1,C2G,C3 | — |
| `eq:B-aux-CX` | (A.30) — display in U:A0i_cited_proofs:408-440 (Constants.) | 411-421 | 91-91 | 11 / 0.23 | T1-ONLY (LATER-ALSO) | T1 | T1: A1_thm1.tex:121 |
| `eq:B-aux-nX` | (A.31) — display in U:A0i_cited_proofs:408-440 (Constants.) | 428-431 | 92-92 | 4 / 0.09 | T1-ONLY (LATER-ALSO) | T1 | — |
| `eq:B-aux-sandwich` | (A.32) — display in U:A0i_cited_proofs:408-440 (Constants.) | 435-438 | 92-92 | 4 / 0.12 | T1-ONLY (LATER-ALSO) | T1 | — |
| `lem:B-aux-core` | Lemma A.45 — Fixed design with unit noise | 442-682 | 92-95 | 241 / 3.63 | T1-ONLY (LATER-ALSO) | T1 | T1: A1_thm1.tex:34; A1_thm1.tex:90; A1_thm1.tex:93; A1_thm1.tex:101; A1_thm1.tex:120 |
| `lem:B-aux-transfer` | Lemma A.46 — From the sample to the population | 684-730 | 96-96 | 47 / 0.79 | T1-ONLY (LATER-ALSO) | T1 | T1: A1_thm1.tex:34; A1_thm1.tex:91; A1_thm1.tex:108; A1_thm1.tex:120; A1_thm1.tex:122 |
| `PF:prop:B-contract` | proof of Proposition A.15 — Proof of Proposition A.15 | 732-813 | 96-98 | 82 / 1.31 | T1-ONLY (LATER-ALSO) | T1 | — |
| `eq:B-fd-ratio` | (A.33) — display in U:A0i_cited_proofs:821-839 (Notation of the proof.) | 834-836 | 98-98 | 3 / 0.08 | UNUSED (LATER-ALSO) | — | — |
| `eq:B-fd-nfd` | (A.34) — display in U:A0i_cited_proofs:841-860 (Constants.) | 851-858 | 98-98 | 8 / 0.13 | UNUSED (LATER-ALSO) | — | — |
| `lem:B-aux-fd` | Lemma A.47 — Fixed-design bound at each $n$ | 862-1064 | 99-102 | 203 / 3.23 | UNUSED (LATER-ALSO) | — | — |
| `eq:B-fd-split` | (A.35) — display in lem:B-aux-fd | 1050-1053 | 102-102 | 4 / 0.09 | UNUSED (LATER-ALSO) | — | — |
| `PF:prop:B-fd` | proof of Proposition A.16 — Proof of Proposition A.16 | 1066-1079 | 102-102 | 14 / 0.26 | UNUSED (LATER-ALSO) | — | — |
| `PF:prop:B-fd-exp` | proof of Proposition A.17 — Proof of Proposition A.17 | 1081-1085 | 102-102 | 5 / 0.06 | UNUSED (LATER-ALSO) | — | — |
| `PF:prop:B-lb` | proof of Proposition A.18 — Proof of Proposition A.18 | 1087-1109 | 102-102 | 23 / 0.4 | UNUSED (LATER-ALSO) | — | — |

## 5. Detail per item

For each item: (a) §A.1-internal users as `citing-unit@file:line` (`[kind]` when the edge is not followed in FILTERED; units: `U:file:a-b` = unlabelled block, `INTRO:sec` = section intro, `PF:x` = "Proof of x" block); (b)–(e) users outside §A.1; working proofs and Lean as `"matched name" [evidence] l.lines` (evidence classes in §8); the first FILTERED path from a T1 root.

**`app:prelim`** — §A.1, Notation, tools and auxiliary results — `A0_preliminaries.tex:19-46`, pp 47-47, 28 lines, ≈0.26 pp — **LATER-ONLY**

- (a) §A.1: —
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: C2G:A4_cor2g_part1.tex:30
- (e) main text: —
- working proofs / LS: —
- Lean: —

**`sec:theory-setting`** — §A.1.1, Setting and the auxiliary propositions — `A0a_setting.tex:7-72`, pp 47-48, 66 lines, ≈1.14 pp — **LATER-ALSO**

- (a) §A.1: INTRO:app:prelim@A0_preliminaries:21; tab:B-not-1@A0b_notation:25[index]; tab:B-not-1@A0b_notation:26[index]; tab:B-not-1@A0b_notation:30[index]; tab:B-not-1@A0b_notation:31[index]; tab:B-not-1@A0b_notation:32[index]; tab:B-not-1@A0b_notation:48[index]; tab:B-not-2@A0b_notation:65[index]; U:A0b_notation:165-171@A0b_notation:165; U:A0b_notation:173-177@A0b_notation:174; lem:B-score@A0c_tools:46; lem:B-red@A0h_proof_M:504; lem:B-red@A0h_proof_M:521; U:A0h_proof_M:21-101@A0h_proof_M:74; U:A0h_proof_M:21-101@A0h_proof_M:95
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: SmcBvs/Model/Data.lean: "sec:theory-setting" [EXACT] l.6 \|\| SmcBvs/Model/Truth.lean: "sec:theory-setting" [EXACT] l.6
- T1 path: `lem:B-red > sec:theory-setting`

**`eq:th-truth`** — (A.1), display in INTRO:sec:theory-setting — `A0a_setting.tex:21-24`, pp 47-47, 4 lines, ≈0.16 pp — **LATER-ALSO**

- (a) §A.1: tab:B-not-1@A0b_notation:28[index]; tab:B-not-1@A0b_notation:29[index]
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: CP1.md: "eq:th-truth" [EXACT] l.37
- T1 path: `lem:B-red > sec:theory-setting > INTRO:sec:theory-setting > eq:th-truth`
- notes: nested display: size counted in its container

**`eq:th-beff`** — (A.2), display in INTRO:sec:theory-setting — `A0a_setting.tex:28-31`, pp 47-47, 4 lines, ≈0.12 pp — **LATER-ALSO**

- (a) §A.1: tab:B-not-1@A0b_notation:33[index]
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `lem:B-red > sec:theory-setting > INTRO:sec:theory-setting > eq:th-beff`
- notes: nested display: size counted in its container

**`eq:th-summaries`** — (A.3), display in U:A0a_setting:33-57 (The posterior.) — `A0a_setting.tex:38-40`, pp 47-47, 3 lines, ≈0.13 pp — **LATER-ALSO**

- (a) §A.1: tab:B-not-1@A0b_notation:49[index]
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `lem:B-red > sec:theory-setting > U:A0a_setting:33-57 > eq:th-summaries`
- notes: nested display: size counted in its container

**`eq:th-dens`** — (A.4), display in U:A0a_setting:33-57 (The posterior.) — `A0a_setting.tex:45-48`, pp 47-47, 4 lines, ≈0.1 pp — **LATER-ALSO**

- (a) §A.1: INTRO:sec:theory-mis@A0a_setting:180; tab:B-not-1@A0b_notation:50[index]; tab:B-not-1@A0b_notation:51[index]; lem:B-scale@A0c_tools:135; lem:B-scale@A0c_tools:159; lem:B-scale@A0c_tools:203; U:A0h_proof_M:21-101@A0h_proof_M:93; PF:prop:B-contract@A0i_cited_proofs:796
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `lem:B-scale > eq:th-dens`
- notes: nested display: size counted in its container

**`eq:th-hell`** — (A.5), display in U:A0a_setting:33-57 (The posterior.) — `A0a_setting.tex:51-53`, pp 48-48, 3 lines, ≈0.09 pp — **LATER-ALSO**

- (a) §A.1: tab:B-not-1@A0b_notation:52[index]
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `lem:B-red > sec:theory-setting > U:A0a_setting:33-57 > eq:th-hell`
- notes: nested display: size counted in its container

**`eq:th-rates`** — (A.6), display in U:A0a_setting:33-57 (The posterior.) — `A0a_setting.tex:55-57`, pp 48-48, 3 lines, ≈0.06 pp — **LATER-ALSO**

- (a) §A.1: tab:B-not-2@A0b_notation:64[index]
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `lem:B-red > sec:theory-setting > U:A0a_setting:33-57 > eq:th-rates`
- notes: nested display: size counted in its container

**`sec:theory-density`** — §A.1.2, Density consistency and selection: auxiliary propositions — `A0a_setting.tex:73-88`, pp 48-48, 16 lines, ≈0.21 pp — **UNUSED**

- (a) §A.1: —
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —

**`thm:th-dist`** — Proposition A.1, Consistency of the fitted density — `A0a_setting.tex:75-82`, pp 48-48, 8 lines, ≈0.13 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: INTRO:app:prelim@A0_preliminaries:22[mention]; INTRO:app:prelim@A0_preliminaries:26[mention]; INTRO:app:prelim@A0_preliminaries:29[mention]; INTRO:app:prelim@A0_preliminaries:32[mention]; cor:th-many@A0a_setting:219; INTRO:sec:theory-setting@A0a_setting:12[mention]; tab:B-not-2@A0b_notation:70[index]; tab:B-not-3@A0b_notation:99[index]; tab:B-not-4@A0b_notation:128[index]; U:A0b_notation:173-177@A0b_notation:176[mention]; U:A0c_tools:289-290@A0c_tools:289[mention]; INTRO:sec:B-cited@A0d_cited:3[heading]; INTRO:sec:B-cited@A0d_cited:5[mention]; INTRO:sec:B-cited@A0d_cited:12[mention]; INTRO:sec:B-design@A0e_design:14[mention]; prop:B-D-explicit@A0f_proof_D:131[backref]; prop:B-D-explicit@A0f_proof_D:133[backref]; prop:B-D-explicit@A0f_proof_D:136[backref]; rem:B-D-as@A0f_proof_D:215[backref]; INTRO:sec:B-proof-D@A0f_proof_D:3[heading]; U:A0f_proof_D:28-45@A0f_proof_D:32[backref]; U:A0f_proof_D:47-63@A0f_proof_D:48[backref]; U:A0f_proof_D:47-63@A0f_proof_D:57[backref]; U:A0f_proof_D:47-63@A0f_proof_D:59[backref]; lem:B-red@A0h_proof_M:505[backref]; PF:cor:th-many@A0h_proof_M:541; PF:cor:th-many@A0h_proof_M:542; INTRO:sec:B-proof-M@A0h_proof_M:17[mention]
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: THM1: "Thm D" [NAME!=ITEM] l.114,869,974; "ThmD" [NAME!=ITEM] l.916,917,950,951,969,971,990 \|\| THM3: "Thm D" [NAME!=ITEM] l.123,798,1218 \|\| COR2G: "Thm D" [NAME!=ITEM] l.78,173,498,1037,1086,1097,1109,1707,…(+1) \|\| COR3: "Thm D" [NAME!=ITEM] l.11 \|\| LS: "Thm D" [NAME!=ITEM] l.5,24,34,35,54,237,244,252,…(+6)
- Lean: SmcBvs/Scale/Basic.lean: "ThmD" [NAME!=ITEM] l.25 \|\| SmcBvs/ThmD/Companion.lean: "ThmD" [NAME!=ITEM] l.1,19,22 \|\| SmcBvs/ThmD/Proof.lean: "ThmD" [NAME!=ITEM] l.1,2,18,19,25,44,264; "thm:th-dist" [EXACT] l.262 \|\| SmcBvs/ThmD/Statement.lean: "ThmD" [NAME!=ITEM] l.22; "thm:th-dist" [EXACT] l.5 \|\| SmcBvs/ThmS/Integrate.lean: "ThmD" [NAME!=ITEM] l.7 \|\| SmcBvs/ThmS/Statement.lean: "ThmD" [NAME!=ITEM] l.1 \|\| SmcBvs.lean: "ThmD" [NAME!=ITEM] l.10,11,12,13,33 \|\| PAPER_DELTA.md: "ThmD" [NAME!=ITEM] l.18 \|\| CP1.md: "Thm D" [NAME!=ITEM] l.103,161; "ThmD" [NAME!=ITEM] l.104,110,129,152 \|\| CP1_thm1_size.md: "ThmD" [NAME!=ITEM] l.13,83,97,115 \|\| CP1_thm2.md: "ThmD" [NAME!=ITEM] l.77 \|\| CP1_v1.1.md: "ThmD" [NAME!=ITEM] l.29,79,80,87
- notes: RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`sec:theory-selection`** — §A.1.3, Selection of the true model: auxiliary propositions — `A0a_setting.tex:89-161`, pp 48-49, 73 lines, ≈1.09 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: tab:B-not-2@A0b_notation:67[index]
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- notes: RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`rem:th-floor`** — Remark 2, A checkable form of the floor — `A0a_setting.tex:101-106`, pp 48-48, 6 lines, ≈0.13 pp — **UNUSED**

- (a) §A.1: —
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —

**`thm:th-select`** — Proposition A.2, Selection consistency — `A0a_setting.tex:108-127`, pp 49-49, 20 lines, ≈0.32 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: INTRO:app:prelim@A0_preliminaries:22[mention]; INTRO:app:prelim@A0_preliminaries:27[mention]; INTRO:app:prelim@A0_preliminaries:29[mention]; INTRO:app:prelim@A0_preliminaries:32[mention]; rem:th-thresholds@A0a_setting:133[backref]; cor:th-fixed@A0a_setting:154; cor:th-many@A0a_setting:226; cor:th-many@A0a_setting:228; INTRO:sec:theory-setting@A0a_setting:12[mention]; U:A0a_setting:157-160@A0a_setting:157[mention]; tab:B-not-2@A0b_notation:72[index]; tab:B-not-3@A0b_notation:99[index]; U:A0b_notation:173-177@A0b_notation:177[mention]; U:A0c_tools:314-315@A0c_tools:314[mention]; INTRO:sec:B-cited@A0d_cited:3[heading]; INTRO:sec:B-cited@A0d_cited:5[mention]; INTRO:sec:B-cited@A0d_cited:13[mention]; U:A0d_cited:160-176@A0d_cited:176[mention]; rem:B-csel@A0e_design:223[backref]; rem:B-csel@A0e_design:233[backref]; rem:B-csel@A0e_design:240[backref]; rem:B-csel@A0e_design:246[backref]; rem:B-csel@A0e_design:256[backref]; INTRO:sec:B-design@A0e_design:15[mention]; PF:thm:th-select@A0g_proof_S:16[title]; PF:cor:th-fixed@A0g_proof_S:145; prop:B-S-exp@A0g_proof_S:149[backref]; prop:B-S-exp@A0g_proof_S:154[backref]; INTRO:sec:B-proof-S@A0g_proof_S:3[heading]; INTRO:sec:B-proof-S@A0g_proof_S:11[mention]; lem:B-red@A0h_proof_M:505[backref]; PF:cor:th-many@A0h_proof_M:547; PF:cor:th-many@A0h_proof_M:551; PF:cor:th-many@A0h_proof_M:556; lem:B-aux-below@A0h_proof_M:582[backref]; INTRO:sec:B-proof-M@A0h_proof_M:17[mention]
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: THM2: "Thm S" [NAME!=ITEM] l.124 \|\| THM3: "Thm S" [NAME!=ITEM] l.287,1156,1218,1226 \|\| COR2G: "Thm S" [NAME!=ITEM] l.84,85,100,139,173,733,1037,1094,…(+4) \|\| COR3: "Thm S" [NAME!=ITEM] l.11,114,241,617,618 \|\| THM5: "Thm S" [NAME!=ITEM] l.258 \|\| LS: "Thm S" [NAME!=ITEM] l.3,24,37,39,54,82,83,146,…(+15)
- Lean: SmcBvs/ThmS/Proof.lean: "thm:th-select" [EXACT] l.50 \|\| SmcBvs/ThmS/Statement.lean: "thm:th-select" [EXACT] l.6
- notes: RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`rem:th-thresholds`** — Remark 3, Thresholds and the meaning of $\OP$ — `A0a_setting.tex:129-145`, pp 49-49, 17 lines, ≈0.27 pp — **LATER-ALSO**

- (a) §A.1: cor:th-many@A0a_setting:231; U:A0a_setting:59-67@A0a_setting:65[mention]; U:A0a_setting:84-87@A0a_setting:86[mention]; tab:B-not-2@A0b_notation:68[index]; tab:B-not-2@A0b_notation:73[index]; lem:B-window@A0c_tools:296; U:A0d_cited:209-209@A0d_cited:209[mention]; PF:thm:th-select@A0g_proof_S:116; prop:B-S-exp@A0g_proof_S:165; INTRO:sec:B-proof-S@A0g_proof_S:11[mention]; PF:cor:th-many@A0h_proof_M:558; PF:prop:B-fd@A0i_cited_proofs:1074
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: SmcBvs/ThmD/Companion.lean: "rem:th-thresholds" [EXACT] l.11
- T1 path: `lem:B-window > rem:th-thresholds`

**`cor:th-fixed`** — Proposition A.3, Fixed effects — `A0a_setting.tex:152-155`, pp 49-49, 4 lines, ≈0.07 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: INTRO:app:prelim@A0_preliminaries:29[mention]; tab:B-not-2@A0b_notation:74[index]; PF:cor:th-fixed@A0g_proof_S:138[title]; INTRO:sec:B-proof-S@A0g_proof_S:3[heading]
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: THM2: "Cor S1" [NAME!=ITEM] l.831 \|\| LS: "Cor S1" [NAME!=ITEM] l.25,54,82,239,246,277,331,338,…(+5)
- Lean: —
- notes: RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`sec:theory-mis`** — §A.1.4, Misspecified models: auxiliary propositions — `A0a_setting.tex:162-246`, pp 49-51, 85 lines, ≈1.24 pp — **LATER-ALSO**

- (a) §A.1: tab:B-not-3@A0b_notation:86[index]; tab:B-not-3@A0b_notation:87[index]; tab:B-not-3@A0b_notation:91[index]; lem:B-red@A0h_proof_M:519; U:A0h_proof_M:21-101@A0h_proof_M:73
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `lem:B-red > sec:theory-mis`

**`eq:th-pseudo`** — (A.7), display in INTRO:sec:theory-mis — `A0a_setting.tex:169-177`, pp 49-49, 9 lines, ≈0.15 pp — **LATER-ALSO**

- (a) §A.1: tab:B-not-3@A0b_notation:88[index]; tab:B-not-3@A0b_notation:89[index]; lem:B-red@A0h_proof_M:519; U:A0h_proof_M:21-101@A0h_proof_M:41
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `lem:B-red > eq:th-pseudo`
- notes: nested display: size counted in its container

**`thm:th-mis`** — Proposition A.4, Misspecification: fixed candidates, any response law — `A0a_setting.tex:190-198`, pp 50-50, 9 lines, ≈0.17 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: INTRO:app:prelim@A0_preliminaries:22[mention]; INTRO:app:prelim@A0_preliminaries:30[mention]; INTRO:sec:theory-setting@A0a_setting:12[mention]; INTRO:sec:B-cited@A0d_cited:7[mention]; rem:B-lil-raw@A0h_proof_M:257[backref]; PF:thm:th-mis(ii)@A0h_proof_M:261[title]; PF:thm:th-mis(ii)@A0h_proof_M:297; PF:thm:th-mis(i)@A0h_proof_M:300[title]; PF:thm:th-mis(iii)@A0h_proof_M:412[title]; INTRO:sec:B-proof-M@A0h_proof_M:3[heading]; INTRO:sec:B-proof-M@A0h_proof_M:10[mention]; INTRO:sec:B-proof-M@A0h_proof_M:15[mention]; U:A0h_proof_M:21-101@A0h_proof_M:22[backref]; U:A0h_proof_M:21-101@A0h_proof_M:98[backref]
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: THM3: "Thm M" [NAME!=ITEM] l.3,16,1081,1205,1236 \|\| COR3: "Thm M" [NAME!=ITEM] l.11,13,19,50,62,174,204,209,…(+8) \|\| LS: "Thm M" [NAME!=ITEM] l.3,7,32,37,39,54,240,248,…(+6)
- Lean: —
- notes: RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`cor:th-many`** — Proposition A.5, Many candidates — `A0a_setting.tex:213-233`, pp 50-50, 21 lines, ≈0.34 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: INTRO:app:prelim@A0_preliminaries:22[mention]; INTRO:app:prelim@A0_preliminaries:30[mention]; INTRO:app:prelim@A0_preliminaries:31[mention]; INTRO:app:prelim@A0_preliminaries:33[mention]; INTRO:sec:theory-setting@A0a_setting:12[mention]; tab:B-not-3@A0b_notation:90[index]; lem:B-red@A0h_proof_M:520[backref]; PF:cor:th-many@A0h_proof_M:538[title]; lem:B-aux-below@A0h_proof_M:563[backref]; lem:B-aux-below@A0h_proof_M:583[backref]; INTRO:sec:B-proof-M@A0h_proof_M:3[heading]; INTRO:sec:B-proof-M@A0h_proof_M:17[mention]; INTRO:sec:B-proof-M@A0h_proof_M:19[mention]
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: THM1: "Cor M1" [NAME!=ITEM] l.81,869 \|\| THM2: "Cor M1" [NAME!=ITEM] l.102 \|\| THM3: "Cor M1" [NAME!=ITEM] l.3,16,123,224,253,797,1205,1218,…(+2) \|\| COR2G: "Cor M1" [NAME!=ITEM] l.91,1452,1553,1749 \|\| COR3: "Cor M1" [NAME!=ITEM] l.11,13,19,159,204,211,230,555,…(+6) \|\| LS: "Cor M1" [NAME!=ITEM] l.3,5,15,25,32,34,35,37,…(+20)
- Lean: —
- notes: RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`sec:B-notation`** — §A.1.5, Notation and conventions — `A0b_notation.tex:3-178`, pp 51-55, 176 lines, ≈3.58 pp — **LATER-ALSO**

- (a) §A.1: INTRO:app:prelim@A0_preliminaries:24; INTRO:app:prelim@A0_preliminaries:31; INTRO:app:prelim@A0_preliminaries:35; tab:B-not-1@A0b_notation:37[index]; tab:B-not-1@A0b_notation:46[index]; tab:B-not-3@A0b_notation:86[index]; tab:B-not-3@A0b_notation:92[index]; tab:B-not-3@A0b_notation:93[index]; INTRO:sec:B-design@A0e_design:13; U:A0f_proof_D:47-63@A0f_proof_D:49; U:A0f_proof_D:47-63@A0f_proof_D:58; U:A0h_proof_M:21-101@A0h_proof_M:88; INTRO:sec:B-cited-proofs@A0i_cited_proofs:6
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `lem:B-D-exc > U:A0f_proof_D:47-63 > sec:B-notation`

**`tab:B-not-1`** — Table 9, Notation, part 1: data, truth, method and posterior. — `A0b_notation.tex:18-55`, pp 52-52, 38 lines, ≈0.79 pp — **LATER-ALSO**

- (a) §A.1: U:A0b_notation:5-16@A0b_notation:5
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `lem:B-D-exc > U:A0f_proof_D:47-63 > sec:B-notation > U:A0b_notation:5-16 > tab:B-not-1`

**`tab:B-not-2`** — Table 10, Notation, part 2: rates, assumptions and constants. — `A0b_notation.tex:57-77`, pp 53-53, 21 lines, ≈0.41 pp — **LATER-ALSO**

- (a) §A.1: U:A0b_notation:5-16@A0b_notation:5
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `lem:B-D-exc > U:A0f_proof_D:47-63 > sec:B-notation > U:A0b_notation:5-16 > tab:B-not-2`

**`tab:B-not-3`** — Table 11, Notation, part 3: misspecification, and the design objects of the proofs. — `A0b_notation.tex:79-106`, pp 54-54, 28 lines, ≈0.59 pp — **LATER-ALSO**

- (a) §A.1: U:A0b_notation:5-16@A0b_notation:5
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `lem:B-D-exc > U:A0f_proof_D:47-63 > sec:B-notation > U:A0b_notation:5-16 > tab:B-not-3`

**`tab:B-not-4`** — Table 12, Notation, part 4: further objects of the proofs. — `A0b_notation.tex:108-142`, pp 55-55, 35 lines, ≈0.94 pp — **LATER-ALSO**

- (a) §A.1: U:A0b_notation:5-16@A0b_notation:5
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `lem:B-D-exc > U:A0f_proof_D:47-63 > sec:B-notation > U:A0b_notation:5-16 > tab:B-not-4`

**`sec:B-tools`** — §A.1.6, Deterministic tools — `A0c_tools.tex:3-316`, pp 52-59, 314 lines, ≈7.56 pp — **LATER-ALSO**

- (a) §A.1: INTRO:app:prelim@A0_preliminaries:25; INTRO:app:prelim@A0_preliminaries:31; INTRO:app:prelim@A0_preliminaries:35; INTRO:sec:B-cited@A0d_cited:8; INTRO:sec:B-cited-proofs@A0i_cited_proofs:6
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `def:B-fd > INTRO:sec:B-cited > sec:B-tools`

**`lem:B-post`** — Lemma A.6, Posterior summaries — `A0c_tools.tex:7-31`, pp 52-53, 25 lines, ≈1.23 pp — **LATER-ONLY** (RAW: LATER-ALSO)

- (a) §A.1: PF:thm:th-select@A0g_proof_S:117; PF:thm:th-select@A0g_proof_S:127; PF:thm:th-select@A0g_proof_S:130; PF:thm:th-select@A0g_proof_S:133; PF:thm:th-mis(iii)@A0h_proof_M:474; INTRO:sec:B-proof-M@A0h_proof_M:5[mention]
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: T3:A3_thm3.tex:109; C2G:A4_cor2g_part1.tex:30, A4_cor2g_part1.tex:136, A4_cor2g_part2.tex:105, A4_cor2g_part2.tex:107, A4_cor2g_part2.tex:584
- (e) main text: —
- working proofs / LS: THM2: "L-POST" [TITLE] l.107,797 \|\| THM3: "L-POST" [TITLE] l.24; "[T2] Lemma A.6" [PORTER] l.373,1042 \|\| COR2G: "L-POST" [TITLE] l.169,264,1691,1706,1821
- Lean: —
- notes: RAW closure differs: LATER-ALSO (reached raw by T1,T3,C2G,C3)

**`lem:B-score`** — Lemma A.7, Score and conditional posterior — `A0c_tools.tex:35-126`, pp 53-56, 92 lines, ≈3.69 pp — **LATER-ALSO**

- (a) §A.1: tab:B-not-1@A0b_notation:41[index]; tab:B-not-4@A0b_notation:115[index]; lem:B-scale@A0c_tools:169; lem:B-scale@A0c_tools:171; U:A0d_cited:18-24@A0d_cited:24[mention]; PF:thm:th-select@A0g_proof_S:20; PF:thm:th-select@A0g_proof_S:59; lem:B-F1@A0h_proof_M:162; lem:B-F1@A0h_proof_M:167; PF:thm:th-mis(i)@A0h_proof_M:355; PF:thm:th-mis(i)@A0h_proof_M:371; lem:B-aux-below@A0h_proof_M:593; lem:B-aux-below@A0h_proof_M:596; lem:B-aux-below@A0h_proof_M:597; lem:B-aux-below@A0h_proof_M:602; INTRO:sec:B-proof-M@A0h_proof_M:5[mention]; U:A0h_proof_M:21-101@A0h_proof_M:75; lem:B-aux-det@A0i_cited_proofs:50; lem:B-aux-mix@A0i_cited_proofs:163; PF:prop:B-conc@A0i_cited_proofs:376; lem:B-aux-core@A0i_cited_proofs:451; lem:B-aux-core@A0i_cited_proofs:464; lem:B-aux-core@A0i_cited_proofs:467; lem:B-aux-core@A0i_cited_proofs:544; lem:B-aux-core@A0i_cited_proofs:628; lem:B-aux-core@A0i_cited_proofs:636; PF:prop:B-contract@A0i_cited_proofs:752; PF:prop:B-contract@A0i_cited_proofs:764; PF:prop:B-contract@A0i_cited_proofs:765; lem:B-aux-fd@A0i_cited_proofs:939; lem:B-aux-fd@A0i_cited_proofs:954; lem:B-aux-fd@A0i_cited_proofs:969; lem:B-aux-fd@A0i_cited_proofs:971; lem:B-aux-fd@A0i_cited_proofs:995; lem:B-aux-fd@A0i_cited_proofs:1010; PF:prop:B-lb@A0i_cited_proofs:1090; PF:prop:B-lb@A0i_cited_proofs:1091; PF:prop:B-lb@A0i_cited_proofs:1099; U:A0i_cited_proofs:821-839@A0i_cited_proofs:833; U:A0i_cited_proofs:821-839@A0i_cited_proofs:837
- (b) Thm 1 `A1_thm1.tex`: A1_thm1.tex:476; A1_thm1.tex:479; A1_thm1.tex:484; A1_thm1.tex:595; A1_thm1.tex:597; A1_thm1.tex:600; A1_thm1.tex:609
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: C2G:A4_cor2g_part1.tex:31, A4_cor2g_part1.tex:72, A4_cor2g_part1.tex:117, A4_cor2g_part1.tex:119, A4_cor2g_part1.tex:127, A4_cor2g_part1.tex:149; C3:A5_cor3.tex:20, A5_cor3.tex:56
- (e) main text: —
- working proofs / LS: THM1: "L-SCORE" [TITLE] l.16,905; "[SC]" [TITLE] l.48 \|\| THM2: "L-SCORE" [TITLE] l.38,794,795 \|\| THM3: "[SC]" [TITLE] l.23,1066; "L-SCORE" [TITLE] l.23,1147 \|\| COR3: "[SC]" [TITLE] l.12,20,60,272,274,276,281,526,…(+3); "L-SCORE" [TITLE] l.13,1154
- Lean: SmcBvs/LinAlg/Spectral.lean: "L-SCORE" [TITLE] l.6 \|\| CP1.md: "L-SCORE" [TITLE] l.143
- T1 path: `lem:B-score`
- notes: 3 text line(s) between statement and proof (l.73-75) counted with the item \| includes the preceding paragraph "Setting of the next lemma." (l.35-47)

**`lem:B-scale`** — Lemma A.8, Scale reduction — `A0c_tools.tex:128-205`, pp 56-57, 78 lines, ≈1.12 pp — **LATER-ALSO**

- (a) §A.1: tab:B-not-1@A0b_notation:51[index]; tab:B-not-4@A0b_notation:116[index]; tab:B-not-4@A0b_notation:117[index]; lem:B-hell@A0c_tools:220; U:A0c_tools:207-211@A0c_tools:208[mention]; lem:B-des@A0e_design:44; lem:B-D-exc@A0f_proof_D:69; prop:B-D-explicit@A0f_proof_D:145; prop:B-D-explicit@A0f_proof_D:146; prop:B-D-explicit@A0f_proof_D:148; U:A0f_proof_D:11-26@A0f_proof_D:23; PF:prop:B-contract@A0i_cited_proofs:796; PF:prop:B-contract@A0i_cited_proofs:805; PF:prop:B-contract@A0i_cited_proofs:806; PF:prop:B-contract@A0i_cited_proofs:809
- (b) Thm 1 `A1_thm1.tex`: A1_thm1.tex:30; A1_thm1.tex:51; A1_thm1.tex:58; A1_thm1.tex:60
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: C2G:A4_cor2g_part1.tex:31, A4_cor2g_part1.tex:51, A4_cor2g_part2.tex:508
- (e) main text: —
- working proofs / LS: THM1: "[SCA]" [PORTER] l.11,181,199,740,834,904; "L-SCALE" [PORTER] l.11,904 \|\| COR2G: "L-SCALE" [PORTER] l.169,190,195,1074,1470,1471,1689,1715,…(+2)
- Lean: SmcBvs/Dist/Dist1.lean: "L-SCALE" [PORTER] l.22 \|\| SmcBvs/Scale/Basic.lean: "L-SCALE" [PORTER] l.5,28,56,135,177,186,198,215,…(+6) \|\| SmcBvs/ThmD/Proof.lean: "L-SCALE" [PORTER] l.26,93 \|\| CP1.md: "L-SCALE" [PORTER] l.105,141 \|\| CP1_thm2.md: "L-SCALE" [PORTER] l.149
- T1 path: `lem:B-scale`
- notes: includes the preceding paragraph "Setting of the next lemma." (l.128-140)

**`eq:B-hell-affine`** — (A.8), display in lem:B-scale — `A0c_tools.tex:180-183`, pp 57-57, 4 lines, ≈0.08 pp — **LATER-ALSO**

- (a) §A.1: —
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `lem:B-scale > eq:B-hell-affine`
- notes: nested display: size counted in its container

**`lem:B-hell`** — Lemma A.9, Hellinger bound — `A0c_tools.tex:213-287`, pp 58-59, 75 lines, ≈1.24 pp — **LATER-ALSO**

- (a) §A.1: tab:B-not-4@A0b_notation:118[index]; tab:B-not-4@A0b_notation:119[index]; U:A0d_cited:156-158@A0d_cited:158[mention]; PF:thm:th-mis(i)@A0h_proof_M:317; PF:thm:th-mis(i)@A0h_proof_M:352; INTRO:sec:B-proof-M@A0h_proof_M:5[mention]; PF:prop:B-contract@A0i_cited_proofs:776; PF:prop:B-contract@A0i_cited_proofs:779
- (b) Thm 1 `A1_thm1.tex`: A1_thm1.tex:91; A1_thm1.tex:113; A1_thm1.tex:120; A1_thm1.tex:122
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: C2G:A4_cor2g_part1.tex:31, A4_cor2g_part1.tex:141, A4_cor2g_part1.tex:142; C3:A5_cor3.tex:20, A5_cor3.tex:135
- (e) main text: —
- working proofs / LS: THM3: "[HL]" [PORTER+TITLE] l.23,1067; "L-HELL" [PORTER+TITLE] l.23,1152 \|\| COR2G: "L-HELL" [PORTER+TITLE] l.169,267,271,1691,1701,1794,1820 \|\| COR3: "[HL]" [PORTER+TITLE] l.12,20,209,336,338,1020,1154; "L-HELL" [PORTER+TITLE] l.12,1155
- Lean: SmcBvs/Hellinger/Reduction.lean: "L-HELL" [PORTER+TITLE] l.5,257,334,384 \|\| CP1.md: "L-HELL" [PORTER+TITLE] l.112,142
- T1 path: `lem:B-hell`

**`lem:B-window`** — Lemma A.10, Window — `A0c_tools.tex:292-312`, pp 59-59, 21 lines, ≈0.34 pp — **LATER-ALSO**

- (a) §A.1: tab:B-not-2@A0b_notation:69[index]; tab:B-not-4@A0b_notation:119[index]; lem:B-floor@A0e_design:109; lem:B-floor@A0e_design:133; prop:B-D-explicit@A0f_proof_D:141; prop:B-D-explicit@A0f_proof_D:144; U:A0f_proof_D:28-45@A0f_proof_D:44; PF:thm:th-select@A0g_proof_S:38
- (b) Thm 1 `A1_thm1.tex`: A1_thm1.tex:62
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: THM1: "Lemma D-1.1" [PORTER] l.209,741; "Lemma D-1.2" [PORTER] l.209,741
- Lean: SmcBvs/ThmD/Numeric.lean: "Lemma D-1.2" [PORTER] l.4 \|\| CP1.md: "Lemma D-1.1" [PORTER] l.104
- T1 path: `lem:B-window`

**`sec:B-cited`** — §A.1.7, Results used in the proofs of Propositions~\ref {thm:th-dist} and~\ref {thm:th-select} — `A0d_cited.tex:3-210`, pp 59-63, 208 lines, ≈3.49 pp — **LATER-ALSO**

- (a) §A.1: INTRO:app:prelim@A0_preliminaries:26; INTRO:app:prelim@A0_preliminaries:34; INTRO:app:prelim@A0_preliminaries:35; tab:B-not-3@A0b_notation:94[index]; tab:B-not-3@A0b_notation:96[index]; tab:B-not-3@A0b_notation:97[index]; tab:B-not-3@A0b_notation:101[index]; tab:B-not-3@A0b_notation:102[index]; tab:B-not-3@A0b_notation:103[index]; lem:B-floor@A0e_design:166; INTRO:sec:B-design@A0e_design:8; U:A0e_design:260-273@A0e_design:267; lem:B-D-exc@A0f_proof_D:65; INTRO:sec:B-proof-D@A0f_proof_D:5; PF:thm:th-select@A0g_proof_S:57; U:A0h_proof_M:21-101@A0h_proof_M:48; INTRO:sec:B-cited-proofs@A0i_cited_proofs:3[heading]; INTRO:sec:B-cited-proofs@A0i_cited_proofs:6
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `lem:B-D-exc > sec:B-cited`

**`def:B-msharp`** — Definition A.11, Data-free size cutoff — `A0d_cited.tex:26-36`, pp 60-60, 11 lines, ≈0.2 pp — **LATER-ALSO**

- (a) §A.1: tab:B-not-4@A0b_notation:121[index]; def:B-fd@A0d_cited:62; lem:B-floor@A0e_design:94; PF:prop:B-cutoff@A0i_cited_proofs:200; lem:B-aux-fd@A0i_cited_proofs:961
- (b) Thm 1 `A1_thm1.tex`: A1_thm1.tex:306
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `def:B-msharp`

**`prop:B-cutoff`** — Proposition A.12, Location of the cutoff — `A0d_cited.tex:41-46`, pp 60-60, 6 lines, ≈0.1 pp — **LATER-ONLY** (RAW: LATER-ALSO)

- (a) §A.1: INTRO:sec:B-cited@A0d_cited:11[mention]; lem:B-floor@A0e_design:179; PF:prop:B-cutoff@A0i_cited_proofs:190[title]; lem:B-aux-fd@A0i_cited_proofs:910; INTRO:sec:B-cited-proofs@A0i_cited_proofs:5[mention]; U:A0i_cited_proofs:815-819@A0i_cited_proofs:819
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- notes: RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`def:B-fd`** — Definition A.13, Conditions on a fixed design — `A0d_cited.tex:48-65`, pp 60-60, 18 lines, ≈0.38 pp — **LATER-ALSO**

- (a) §A.1: tab:B-not-3@A0b_notation:98[index]; tab:B-not-4@A0b_notation:120[index]; U:A0d_cited:123-128@A0d_cited:128; U:A0d_cited:160-176@A0d_cited:163; INTRO:sec:B-design@A0e_design:6; PF:thm:th-select@A0g_proof_S:53
- (b) Thm 1 `A1_thm1.tex`: A1_thm1.tex:84; A1_thm1.tex:85; A1_thm1.tex:92
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `def:B-fd`

**`prop:B-conc`** — Proposition A.14, Design concentration — `A0d_cited.tex:97-121`, pp 61-61, 25 lines, ≈0.47 pp — **LATER-ALSO**

- (a) §A.1: tab:B-not-3@A0b_notation:98[index]; INTRO:sec:B-cited@A0d_cited:11[mention]; lem:B-des@A0e_design:58; lem:B-des@A0e_design:59; lem:B-des@A0e_design:61; lem:B-des@A0e_design:63; lem:B-des@A0e_design:72; lem:B-des@A0e_design:73; lem:B-des@A0e_design:77; lem:B-des@A0e_design:78; lem:B-floor@A0e_design:136; lem:B-floor@A0e_design:140; lem:B-floor@A0e_design:141; lem:B-floor@A0e_design:192; lem:B-floor@A0e_design:207; INTRO:sec:B-design@A0e_design:13[mention]; U:A0f_proof_D:28-45@A0f_proof_D:37; PF:prop:B-conc@A0i_cited_proofs:203[title]; INTRO:sec:B-cited-proofs@A0i_cited_proofs:5[mention]
- (b) Thm 1 `A1_thm1.tex`: A1_thm1.tex:68
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: THM1: "[DES]" [PORTER] l.11,215,393,742,787,792,902,903; "L-DES" [PORTER] l.11,902 \|\| COR2G: "L-DES" [PORTER] l.169,357,382,390,1473,1695,1715,1793,…(+1) \|\| COR3: "[DES]" [PORTER] l.12,16,20,629,630,632,633,685,…(+2); "L-DES" [PORTER] l.12,1155 \|\| LS: "L-DES" [PORTER] l.77
- Lean: SmcBvs/Design/B1.lean: "L-DES" [PORTER] l.6 \|\| SmcBvs/Design/B2.lean: "L-DES" [PORTER] l.8,42,138,164,176,271,276,329,…(+8) \|\| SmcBvs/Design/BR.lean: "L-DES" [PORTER] l.4,7,20,344,374,403,500,504 \|\| SmcBvs/Design/Basic.lean: "L-DES" [PORTER] l.5,21 \|\| SmcBvs/Design/LDes.lean: "L-DES" [PORTER] l.7,379,650,706 \|\| SmcBvs/Probability/SubExp.lean: "L-DES" [PORTER] l.7 \|\| SmcBvs/ThmD/Proof.lean: "L-DES" [PORTER] l.23 \|\| PAPER_DELTA.md: "L-DES" [PORTER] l.19,21,26 \|\| CP1.md: "L-DES" [PORTER] l.106,110,147 \|\| CP1_v1.1.md: "L-DES" [PORTER] l.8,11,63,69,75,78,85
- T1 path: `prop:B-conc`

**`prop:B-contract`** — Proposition A.15, Contraction bound — `A0d_cited.tex:130-154`, pp 62-62, 25 lines, ≈0.39 pp — **T1-ONLY** (RAW: LATER-ALSO)

- (a) §A.1: tab:B-not-4@A0b_notation:122[index]; tab:B-not-4@A0b_notation:123[index]; tab:B-not-4@A0b_notation:132[index]; INTRO:sec:B-cited@A0d_cited:12[mention]; lem:B-D-exc@A0f_proof_D:76; lem:B-D-exc@A0f_proof_D:104; lem:B-D-exc@A0f_proof_D:114; lem:B-D-exc@A0f_proof_D:127; prop:B-D-explicit@A0f_proof_D:143; prop:B-D-explicit@A0f_proof_D:166; INTRO:sec:B-proof-D@A0f_proof_D:6[mention]; U:A0f_proof_D:11-26@A0f_proof_D:11; U:A0f_proof_D:11-26@A0f_proof_D:15; PF:prop:B-contract@A0i_cited_proofs:732[title]; INTRO:sec:B-cited-proofs@A0i_cited_proofs:5[mention]; U:A0i_cited_proofs:12-16@A0i_cited_proofs:15[mention]; U:A0i_cited_proofs:402-406@A0i_cited_proofs:402[heading]; lem:B-D-exc@A0f_proof_D:72 (eq:B-contract); lem:B-D-exc@A0f_proof_D:74 (eq:B-contract); lem:B-D-exc@A0f_proof_D:115 (eq:B-contract); prop:B-D-explicit@A0f_proof_D:155 (eq:B-contract); prop:B-D-explicit@A0f_proof_D:165 (eq:B-contract); prop:B-D-explicit@A0f_proof_D:173 (eq:B-contract); prop:B-D-explicit@A0f_proof_D:196 (eq:B-contract); U:A0f_proof_D:11-26@A0f_proof_D:14 (eq:B-contract); U:A0f_proof_D:11-26@A0f_proof_D:15 (eq:B-contract); U:A0f_proof_D:11-26@A0f_proof_D:17 (eq:B-contract); U:A0f_proof_D:11-26@A0f_proof_D:18 (eq:B-contract); U:A0f_proof_D:11-26@A0f_proof_D:20 (eq:B-contract); U:A0f_proof_D:11-26@A0f_proof_D:22 (eq:B-contract); U:A0f_proof_D:11-26@A0f_proof_D:24 (eq:B-contract); U:A0f_proof_D:28-45@A0f_proof_D:28 (eq:B-contract); U:A0f_proof_D:47-63@A0f_proof_D:60 (eq:B-contract); U:A0f_proof_D:47-63@A0f_proof_D:61 (eq:B-contract); PF:prop:B-contract@A0i_cited_proofs:794 (eq:B-contract); PF:prop:B-contract@A0i_cited_proofs:798 (eq:B-contract); PF:prop:B-contract@A0i_cited_proofs:801 (eq:B-contract); PF:prop:B-contract@A0i_cited_proofs:810 (eq:B-contract)
- (b) Thm 1 `A1_thm1.tex`: A1_thm1.tex:34; A1_thm1.tex:90; A1_thm1.tex:111; A1_thm1.tex:119; A1_thm1.tex:123; A1_thm1.tex:124; A1_thm1.tex:126; A1_thm1.tex:161
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: THM1: "[D12]" [PORTER] l.8,13,124,180,184,228,229,231,…(+19); "DIST12" [PORTER] l.8,901; "DIST-1" [PORTER] l.8 \|\| COR2G: "[D12]" [PORTER] l.168,498,715,1793; "DIST12" [PORTER] l.168; "DIST-1" [PORTER] l.498
- Lean: SmcBvs/Dist/Dist1.lean: "DIST-1" [PORTER] l.10,75; "DIST12" [PORTER] l.10,12,35,55,75,236 \|\| SmcBvs/Dist/Dist1/Meas.lean: "DIST-1" [PORTER] l.4 \|\| SmcBvs/Dist/Dist1/Noise.lean: "DIST-1" [PORTER] l.4; "DIST12" [PORTER] l.6 \|\| SmcBvs/Dist/Dist1/Numeric.lean: "DIST-1" [PORTER] l.5; "DIST12" [PORTER] l.8 \|\| SmcBvs/Dist/Dist1/Pointwise.lean: "DIST-1" [PORTER] l.4; "DIST12" [PORTER] l.4 \|\| SmcBvs/Dist/Dist1/Prod.lean: "DIST-1" [PORTER] l.4 \|\| SmcBvs/Dist/LemmaX.lean: "DIST-1" [PORTER] l.15,17 \|\| SmcBvs/ThmS/FD/Defs.lean: "DIST-1" [PORTER] l.12 \|\| CP1.md: "DIST-1" [PORTER] l.111; "DIST12" [PORTER] l.111,151 \|\| CP1_thm1_size.md: "[D12]" [PORTER] l.100
- T1 path: `prop:B-contract`
- notes: RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`eq:B-contract`** — (A.9), display in prop:B-contract — `A0d_cited.tex:134-139`, pp 62-62, 6 lines, ≈0.14 pp — **T1-ONLY** (RAW: LATER-ALSO)

- (a) §A.1: lem:B-D-exc@A0f_proof_D:72; lem:B-D-exc@A0f_proof_D:74; lem:B-D-exc@A0f_proof_D:115; prop:B-D-explicit@A0f_proof_D:155; prop:B-D-explicit@A0f_proof_D:165; prop:B-D-explicit@A0f_proof_D:173; prop:B-D-explicit@A0f_proof_D:196; U:A0f_proof_D:11-26@A0f_proof_D:14; U:A0f_proof_D:11-26@A0f_proof_D:15; U:A0f_proof_D:11-26@A0f_proof_D:17; U:A0f_proof_D:11-26@A0f_proof_D:18; U:A0f_proof_D:11-26@A0f_proof_D:20; U:A0f_proof_D:11-26@A0f_proof_D:22; U:A0f_proof_D:11-26@A0f_proof_D:24; U:A0f_proof_D:28-45@A0f_proof_D:28; U:A0f_proof_D:47-63@A0f_proof_D:60; U:A0f_proof_D:47-63@A0f_proof_D:61; PF:prop:B-contract@A0i_cited_proofs:794; PF:prop:B-contract@A0i_cited_proofs:798; PF:prop:B-contract@A0i_cited_proofs:801; PF:prop:B-contract@A0i_cited_proofs:810
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `lem:B-D-exc > eq:B-contract`
- notes: nested display: size counted in its container \| RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`eq:B-csel`** — (A.10), display in U:A0d_cited:160-176 (Fixed-design selection.) — `A0d_cited.tex:164-170`, pp 62-62, 7 lines, ≈0.17 pp — **LATER-ALSO**

- (a) §A.1: thm:th-select@A0a_setting:110; tab:B-not-2@A0b_notation:71[index]; lem:B-floor@A0e_design:202; INTRO:sec:B-proof-S@A0g_proof_S:12; U:A0i_cited_proofs:841-860@A0i_cited_proofs:842
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `lem:B-D-exc > sec:B-cited > U:A0d_cited:160-176 > eq:B-csel`
- notes: nested display: size counted in its container

**`prop:B-fd`** — Proposition A.16, Fixed-design selection: the two conclusions used below — `A0d_cited.tex:178-190`, pp 62-62, 13 lines, ≈0.23 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: tab:B-not-4@A0b_notation:126[index]; tab:B-not-4@A0b_notation:131[index]; INTRO:sec:B-cited@A0d_cited:13[mention]; U:A0d_cited:160-176@A0d_cited:173[mention]; rem:B-csel@A0e_design:225; lem:B-unif@A0e_design:285; PF:thm:th-select@A0g_proof_S:103; PF:prop:B-fd@A0i_cited_proofs:1066[title]; INTRO:sec:B-cited-proofs@A0i_cited_proofs:5[mention]; U:A0i_cited_proofs:12-16@A0i_cited_proofs:16[mention]; U:A0i_cited_proofs:815-819@A0i_cited_proofs:815[heading]; U:A0i_cited_proofs:815-819@A0i_cited_proofs:816[title]
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: THM2: "Theorem FD" [TITLE] l.136,452,656,724,730,779,808,829,…(+2); "L-T03" [TITLE] l.808; "T03♯" [TITLE] l.829 \|\| COR2G: "T03♯" [TITLE] l.733
- Lean: SmcBvs/ThmS/Design.lean: "Theorem FD" [TITLE] l.5 \|\| SmcBvs/ThmS/FD/Assembly.lean: "Theorem FD" [TITLE] l.6,8 \|\| SmcBvs/ThmS/FD/Chi.lean: "Theorem FD" [TITLE] l.4 \|\| SmcBvs/ThmS/FD/Defs.lean: "Theorem FD" [TITLE] l.6 \|\| SmcBvs/ThmS/FD/Frame.lean: "Theorem FD" [TITLE] l.11,147 \|\| SmcBvs/ThmS/FD/Good.lean: "Theorem FD" [TITLE] l.5 \|\| SmcBvs/ThmS/FD/GoodDefs.lean: "Theorem FD" [TITLE] l.4 \|\| SmcBvs/ThmS/FD/GoodG12.lean: "Theorem FD" [TITLE] l.4 \|\| SmcBvs/ThmS/FD/GoodG34.lean: "Theorem FD" [TITLE] l.4 \|\| SmcBvs/ThmS/FD/Main.lean: "Theorem FD" [TITLE] l.5,351 \|\| SmcBvs/ThmS/FD/OnGood.lean: "Theorem FD" [TITLE] l.4 \|\| SmcBvs/ThmS/FD/SizeDen.lean: "Theorem FD" [TITLE] l.4 \|\| SmcBvs/ThmS/FD/SizeScale.lean: "Theorem FD" [TITLE] l.4 \|\| SmcBvs/ThmS/FD/SizeTail.lean: "Theorem FD" [TITLE] l.5 \|\| SmcBvs/ThmS/FD/Super.lean: "Theorem FD" [TITLE] l.4 \|\| SmcBvs/ThmS/FD/SuperExp.lean: "Theorem FD" [TITLE] l.4 \|\| SmcBvs/ThmS/FD/Threshold.lean: "Theorem FD" [TITLE] l.4 \|\| SmcBvs/ThmS/FD/Under.lean: "Theorem FD" [TITLE] l.4 \|\| SmcBvs/ThmS/FD/UnderMass.lean: "Theorem FD" [TITLE] l.5 \|\| SmcBvs/ThmS/Integrate.lean: "Theorem FD" [TITLE] l.12,17,22,40,239,256 \|\| SmcBvs/ThmS/Proof.lean: "Theorem FD" [TITLE] l.10 \|\| PAPER_DELTA_thm2.md: "Theorem FD" [TITLE] l.18 \|\| CP1_thm2.md: "Theorem FD" [TITLE] l.155,164,204
- notes: RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`prop:B-fd-exp`** — Proposition A.17, Fixed-design expectation bound — `A0d_cited.tex:192-200`, pp 63-63, 9 lines, ≈0.13 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: tab:B-not-4@A0b_notation:130[index]; INTRO:sec:B-cited@A0d_cited:14[mention]; rem:B-csel@A0e_design:225; prop:B-S-exp@A0g_proof_S:169; PF:prop:B-fd-exp@A0i_cited_proofs:1081[title]; INTRO:sec:B-cited-proofs@A0i_cited_proofs:6[mention]; U:A0i_cited_proofs:12-16@A0i_cited_proofs:16[mention]; U:A0i_cited_proofs:815-819@A0i_cited_proofs:815[heading]; U:A0i_cited_proofs:815-819@A0i_cited_proofs:817[title]
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: THM2: "[ER]" [TITLE] l.12,804,808; "Prop. ER" [TITLE] l.144,808,832
- Lean: —
- notes: RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`prop:B-lb`** — Proposition A.18, Rate lower bound — `A0d_cited.tex:205-207`, pp 63-63, 3 lines, ≈0.07 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: U:A0a_setting:147-150@A0a_setting:148[mention]; INTRO:sec:B-cited@A0d_cited:15[mention]; U:A0d_cited:209-209@A0d_cited:209[mention]; PF:prop:B-lb@A0i_cited_proofs:1087[title]; INTRO:sec:B-cited-proofs@A0i_cited_proofs:6[mention]
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- notes: RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`sec:B-design`** — §A.1.8, Random design — `A0e_design.tex:3-289`, pp 63-68, 287 lines, ≈4.86 pp — **LATER-ALSO**

- (a) §A.1: INTRO:app:prelim@A0_preliminaries:27; tab:B-not-2@A0b_notation:69[index]; tab:B-not-3@A0b_notation:95[index]; tab:B-not-3@A0b_notation:99[index]; tab:B-not-4@A0b_notation:124[index]; INTRO:sec:B-cited@A0d_cited:6; INTRO:sec:B-cited@A0d_cited:12; INTRO:sec:B-proof-D@A0f_proof_D:5; PF:thm:th-select@A0g_proof_S:47; PF:thm:th-select@A0g_proof_S:85; prop:B-S-exp@A0g_proof_S:182; INTRO:sec:B-cited-proofs@A0i_cited_proofs:7
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `def:B-fd > INTRO:sec:B-cited > sec:B-design`

**`lem:B-des`** — Lemma A.19, Design events — `A0e_design.tex:18-80`, pp 63-64, 63 lines, ≈1.07 pp — **LATER-ALSO**

- (a) §A.1: tab:B-not-4@A0b_notation:124[index]; INTRO:sec:B-design@A0e_design:14[mention]; U:A0e_design:82-88@A0e_design:82[mention]; lem:B-D-exc@A0f_proof_D:99; prop:B-D-explicit@A0f_proof_D:167; prop:B-D-explicit@A0f_proof_D:169; prop:B-D-explicit@A0f_proof_D:170; prop:B-D-explicit@A0f_proof_D:172; prop:B-D-explicit@A0f_proof_D:173; prop:B-D-explicit@A0f_proof_D:191
- (b) Thm 1 `A1_thm1.tex`: A1_thm1.tex:68; A1_thm1.tex:77; A1_thm1.tex:88; A1_thm1.tex:148; A1_thm1.tex:308
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: C2G:A4_cor2g_part1.tex:238, A4_cor2g_part1.tex:267, A4_cor2g_part2.tex:510; C3:A5_cor3.tex:21, A5_cor3.tex:517, A5_cor3.tex:518, A5_cor3.tex:521
- (e) main text: —
- working proofs / LS: THM1: "[DES]" [PORTER] l.11,215,393,742,787,792,902,903; "L-DES" [PORTER] l.11,902 \|\| COR2G: "L-DES" [PORTER] l.169,357,382,390,1473,1695,1715,1793,…(+1) \|\| COR3: "[DES]" [PORTER] l.12,16,20,629,630,632,633,685,…(+2); "L-DES" [PORTER] l.12,1155 \|\| LS: "L-DES" [PORTER] l.77
- Lean: SmcBvs/Design/B1.lean: "L-DES" [PORTER] l.6 \|\| SmcBvs/Design/B2.lean: "L-DES" [PORTER] l.8,42,138,164,176,271,276,329,…(+8) \|\| SmcBvs/Design/BR.lean: "L-DES" [PORTER] l.4,7,20,344,374,403,500,504 \|\| SmcBvs/Design/Basic.lean: "L-DES" [PORTER] l.5,21 \|\| SmcBvs/Design/LDes.lean: "L-DES" [PORTER] l.7,379,650,706 \|\| SmcBvs/Probability/SubExp.lean: "L-DES" [PORTER] l.7 \|\| SmcBvs/ThmD/Proof.lean: "L-DES" [PORTER] l.23 \|\| PAPER_DELTA.md: "L-DES" [PORTER] l.19,21,26 \|\| CP1.md: "L-DES" [PORTER] l.106,110,147 \|\| CP1_v1.1.md: "L-DES" [PORTER] l.8,11,63,69,75,78,85
- T1 path: `lem:B-des`

**`lem:B-floor`** — Lemma A.20, Two floors — `A0e_design.tex:90-212`, pp 64-66, 123 lines, ≈2.2 pp — **LATER-ONLY** (RAW: LATER-ALSO)

- (a) §A.1: tab:B-not-3@A0b_notation:95[index]; tab:B-not-3@A0b_notation:100[index]; tab:B-not-4@A0b_notation:124[index]; rem:B-floor-scope@A0e_design:214; rem:B-csel@A0e_design:226; INTRO:sec:B-design@A0e_design:15[mention]; PF:thm:th-select@A0g_proof_S:27; PF:thm:th-select@A0g_proof_S:32; PF:thm:th-select@A0g_proof_S:39; PF:thm:th-select@A0g_proof_S:73; PF:thm:th-select@A0g_proof_S:85; PF:thm:th-select@A0g_proof_S:112; PF:thm:th-select@A0g_proof_S:120; prop:B-S-exp@A0g_proof_S:177; prop:B-S-exp@A0g_proof_S:182; prop:B-S-exp@A0g_proof_S:188
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: C2G:A4_cor2g_part1.tex:726, A4_cor2g_part1.tex:760
- (e) main text: —
- working proofs / LS: THM2: "L-FLOOR" [TITLE] l.802,827 \|\| COR2G: "L-FLOOR" [TITLE] l.169,733,814,845,1702,1793,1821
- Lean: —
- notes: includes the preceding paragraph "Setting of the next lemma." (l.90-101) \| RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`rem:B-floor-scope`** — Remark A.21, Scope of Lemma~\ref{lem:B-floor} — `A0e_design.tex:214-220`, pp 67-67, 7 lines, ≈0.11 pp — **UNUSED**

- (a) §A.1: —
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —

**`rem:B-csel`** — Remark A.22, The constant $C_{\rm sel}$ — `A0e_design.tex:222-258`, pp 67-67, 37 lines, ≈0.68 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: U:A0d_cited:160-176@A0d_cited:175[mention]
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- notes: RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`lem:B-unif`** — Lemma A.23, Uniform fixed-design bound — `A0e_design.tex:275-288`, pp 68-68, 14 lines, ≈0.19 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: tab:B-not-4@A0b_notation:125[index]; tab:B-not-4@A0b_notation:126[index]; PF:thm:th-select@A0g_proof_S:76; PF:thm:th-select@A0g_proof_S:77; PF:thm:th-select@A0g_proof_S:91; PF:thm:th-select@A0g_proof_S:107
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: THM2: "L-RAND" [TITLE] l.142,811,829,897 \|\| COR2G: "L-RAND" [TITLE] l.735
- Lean: —
- notes: RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`sec:B-proof-D`** — §A.1.9, Proof of Proposition~\ref {thm:th-dist} — `A0f_proof_D.tex:3-217`, pp 68-71, 215 lines, ≈3.55 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: INTRO:app:prelim@A0_preliminaries:28[backref]; INTRO:sec:theory-setting@A0a_setting:13[backref]; U:A0a_setting:84-87@A0a_setting:87[commentary]; tab:B-not-2@A0b_notation:70[index]; tab:B-not-3@A0b_notation:95[index]; tab:B-not-4@A0b_notation:122[index]; tab:B-not-4@A0b_notation:128[index]; INTRO:sec:B-cited@A0d_cited:6[backref]; INTRO:sec:B-cited@A0d_cited:13[backref]; INTRO:sec:B-cited-proofs@A0i_cited_proofs:7[backref]
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: THM1: "[PD]" [STRUCTURE] l.6,13,119,124,140,184,209,241,…(+29) \|\| COR3: "[PD]" [STRUCTURE] l.11,16,20,640,1024,1156
- Lean: —
- notes: RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`eq:B-D-constants`** — (A.11), display in U:A0f_proof_D:28-45 (Constants.) — `A0f_proof_D.tex:33-35`, pp 68-68, 3 lines, ≈0.14 pp — **T1-ONLY** (RAW: LATER-ALSO)

- (a) §A.1: tab:B-not-2@A0b_notation:70[index]; tab:B-not-4@A0b_notation:127[index]; prop:B-D-explicit@A0f_proof_D:134; INTRO:sec:B-proof-D@A0f_proof_D:7
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `lem:B-D-exc > INTRO:sec:B-proof-D > eq:B-D-constants`
- notes: nested display: size counted in its container \| RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`lem:B-D-exc`** — Lemma A.24, Exceptional sets and the good event — `A0f_proof_D.tex:65-129`, pp 69-70, 65 lines, ≈0.99 pp — **T1-ONLY** (RAW: LATER-ALSO)

- (a) §A.1: prop:B-D-explicit@A0f_proof_D:179; prop:B-D-explicit@A0f_proof_D:182; prop:B-D-explicit@A0f_proof_D:190; U:A0f_proof_D:47-63@A0f_proof_D:62
- (b) Thm 1 `A1_thm1.tex`: A1_thm1.tex:34; A1_thm1.tex:107; A1_thm1.tex:128; A1_thm1.tex:141; A1_thm1.tex:160; A1_thm1.tex:290
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: THM1: "Lemma D-3.1" [PORTER] l.241,254,280,345,744,745,832,899 \|\| COR3: "Lemma D-3.1" [PORTER] l.20,1024,1157
- Lean: SmcBvs/Dist/Dist1.lean: "Lemma D-3.1" [PORTER] l.12,25,27,75 \|\| SmcBvs/Dist/Dist1/Noise.lean: "Lemma D-3.1" [PORTER] l.7,64 \|\| SmcBvs/Probability/Gaussian.lean: "Lemma D-3.1" [PORTER] l.9,17 \|\| CP1.md: "Lemma D-3.1" [PORTER] l.110
- T1 path: `lem:B-D-exc`
- notes: includes the preceding paragraph "Setting of the next lemma." (l.65-80) \| RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`prop:B-D-explicit`** — Proposition A.25, Proposition~\ref{thm:th-dist} with explicit constants — `A0f_proof_D.tex:131-207`, pp 70-71, 77 lines, ≈1.27 pp — **T1-ONLY** (RAW: LATER-ALSO)

- (a) §A.1: lem:B-D-exc@A0f_proof_D:71
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `lem:B-D-exc > prop:B-D-explicit`
- notes: includes the preceding paragraph "Explicit form." (l.131-132) \| RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`rem:B-D-as`** — Remark A.26, Almost-sure convergence — `A0f_proof_D.tex:209-216`, pp 71-71, 8 lines, ≈0.15 pp — **UNUSED**

- (a) §A.1: —
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —

**`sec:B-proof-S`** — §A.1.10, Proof of Proposition~\ref {thm:th-select} and Proposition~\ref {cor:th-fixed} — `A0g_proof_S.tex:3-192`, pp 71-74, 190 lines, ≈3.26 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: INTRO:app:prelim@A0_preliminaries:28[backref]; INTRO:sec:theory-setting@A0a_setting:13[backref]; U:A0a_setting:147-150@A0a_setting:150[commentary]; tab:B-not-2@A0b_notation:69[index]; tab:B-not-3@A0b_notation:95[index]; tab:B-not-4@A0b_notation:129[index]; INTRO:sec:B-cited@A0d_cited:6[backref]; INTRO:sec:B-cited@A0d_cited:15[backref]; rem:B-csel@A0e_design:246[backref]; INTRO:sec:B-cited-proofs@A0i_cited_proofs:7[backref]
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: COR2G: "[S]" [STRUCTURE] l.169,733,1101,1707,1793
- Lean: —
- notes: RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`PF:thm:th-select`** — proof of Proposition A.2, Proof of Proposition A.2 — `A0g_proof_S.tex:16-136`, pp 72-74, 121 lines, ≈2.12 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: —
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- notes: RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`PF:cor:th-fixed`** — proof of Proposition A.3, Proof of Proposition A.3 — `A0g_proof_S.tex:138-147`, pp 74-74, 10 lines, ≈0.16 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: —
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- notes: RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`prop:B-S-exp`** — Proposition A.27, Expectation bound — `A0g_proof_S.tex:149-191`, pp 74-74, 43 lines, ≈0.74 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: INTRO:sec:B-cited@A0d_cited:14[mention]
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: THM2: "[ER]" [TITLE] l.12,804,808; "Prop. ER" [TITLE] l.144,808,832
- Lean: —
- notes: 4 text line(s) between statement and proof (l.162-165) counted with the item \| includes the preceding paragraph "Expected posterior loss under Proposition~\ref{thm:th-select}(b)." (l.149-152) \| RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`sec:B-proof-M`** — §A.1.11, Proof of Proposition~\ref {thm:th-mis} and Proposition~\ref {cor:th-many} — `A0h_proof_M.tex:3-644`, pp 75-85, 642 lines, ≈10.4 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: INTRO:app:prelim@A0_preliminaries:28[backref]; INTRO:app:prelim@A0_preliminaries:32[backref]; INTRO:sec:theory-setting@A0a_setting:13[backref]; U:A0a_setting:200-211@A0a_setting:203[commentary]; U:A0a_setting:235-245@A0a_setting:245[commentary]; tab:B-not-4@A0b_notation:137[index]; tab:B-not-4@A0b_notation:138[index]; tab:B-not-4@A0b_notation:139[index]; U:A0b_notation:5-16@A0b_notation:14[backref]; U:A0c_tools:289-290@A0c_tools:289[commentary]; INTRO:sec:B-cited-proofs@A0i_cited_proofs:7[backref]
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: THM1: "[PM]" [STRUCTURE] l.7,273,478,748,859,900 \|\| THM3: "[PM]" [STRUCTURE] l.16,17,84,224,1066,1067,1068,1071,…(+12) \|\| COR3: "[PM]" [STRUCTURE] l.11,20,179,255,719,957,963,1022,…(+6)
- Lean: —
- notes: RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`eq:B-M11`** — (A.12), display in U:A0h_proof_M:21-101 (Setting and notation under Assumption~A8.) — `A0h_proof_M.tex:68-70`, pp 76-76, 3 lines, ≈0.09 pp — **LATER-ALSO**

- (a) §A.1: lem:B-F1@A0h_proof_M:172; lem:B-F2@A0h_proof_M:220; PF:thm:th-mis(iii)@A0h_proof_M:448
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `lem:B-red > U:A0h_proof_M:21-101 > eq:B-M11`
- notes: nested display: size counted in its container

**`eq:B-M12`** — (A.13), display in U:A0h_proof_M:21-101 (Setting and notation under Assumption~A8.) — `A0h_proof_M.tex:77-80`, pp 76-76, 4 lines, ≈0.16 pp — **LATER-ALSO**

- (a) §A.1: PF:thm:th-mis(ii)@A0h_proof_M:263; PF:thm:th-mis(iii)@A0h_proof_M:437
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `lem:B-red > U:A0h_proof_M:21-101 > eq:B-M12`
- notes: nested display: size counted in its container

**`eq:B-M13`** — (A.14), display in U:A0h_proof_M:21-101 (Setting and notation under Assumption~A8.) — `A0h_proof_M.tex:82-85`, pp 76-76, 4 lines, ≈0.09 pp — **LATER-ALSO**

- (a) §A.1: PF:thm:th-mis(ii)@A0h_proof_M:263; PF:thm:th-mis(ii)@A0h_proof_M:270; PF:thm:th-mis(iii)@A0h_proof_M:442
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `lem:B-red > U:A0h_proof_M:21-101 > eq:B-M13`
- notes: nested display: size counted in its container

**`lem:B-pop`** — Lemma A.28, Population least squares — `A0h_proof_M.tex:102-147`, pp 76-77, 46 lines, ≈0.65 pp — **LATER-ALSO**

- (a) §A.1: lem:B-F2@A0h_proof_M:210; lem:B-F2@A0h_proof_M:214; lem:B-F2@A0h_proof_M:219; lem:B-F2@A0h_proof_M:222; lem:B-lil@A0h_proof_M:243; rem:B-lil-raw@A0h_proof_M:258; PF:thm:th-mis(ii)@A0h_proof_M:283; PF:thm:th-mis(ii)@A0h_proof_M:284; PF:thm:th-mis(i)@A0h_proof_M:362; PF:thm:th-mis(i)@A0h_proof_M:383; PF:thm:th-mis(iii)@A0h_proof_M:456; INTRO:sec:B-proof-M@A0h_proof_M:13[mention]
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: C3:A5_cor3.tex:21, A5_cor3.tex:32
- (e) main text: —
- working proofs / LS: COR3: "[PM] Lemma M0" [STRUCTURE] l.20,255,1022,1117; "[PM] other than Lemma M0" [STRUCTURE] l.963; "[PM] (`Dept/wave2/M/PROOF.md`) Lemma M0" [STRUCTURE] l.1156
- Lean: —
- T1 path: `lem:B-red > U:A0h_proof_M:21-101 > lem:B-F2 > lem:B-pop`

**`lem:B-F1`** — Lemma A.29, Deterministic score bounds — `A0h_proof_M.tex:149-173`, pp 77-77, 25 lines, ≈0.33 pp — **LATER-ALSO**

- (a) §A.1: lem:B-F2@A0h_proof_M:195; lem:B-F2@A0h_proof_M:220; PF:thm:th-mis(ii)@A0h_proof_M:263; PF:thm:th-mis(ii)@A0h_proof_M:270; PF:thm:th-mis(ii)@A0h_proof_M:274; rem:B-F2-all@A0h_proof_M:402; PF:thm:th-mis(iii)@A0h_proof_M:442; PF:thm:th-mis(iii)@A0h_proof_M:448; INTRO:sec:B-proof-M@A0h_proof_M:13[mention]
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `lem:B-red > U:A0h_proof_M:21-101 > lem:B-F2 > lem:B-F1`

**`lem:B-F2`** — Lemma A.30, Almost-sure limits — `A0h_proof_M.tex:178-223`, pp 77-78, 46 lines, ≈0.72 pp — **LATER-ALSO**

- (a) §A.1: PF:thm:th-mis(ii)@A0h_proof_M:262; PF:thm:th-mis(ii)@A0h_proof_M:279; PF:thm:th-mis(i)@A0h_proof_M:361; PF:thm:th-mis(i)@A0h_proof_M:383; PF:thm:th-mis(i)@A0h_proof_M:390; rem:B-F2-all@A0h_proof_M:402; rem:B-F2-all@A0h_proof_M:408; PF:thm:th-mis(iii)@A0h_proof_M:426; PF:thm:th-mis(iii)@A0h_proof_M:431; PF:thm:th-mis(iii)@A0h_proof_M:453; PF:thm:th-mis(iii)@A0h_proof_M:456; INTRO:sec:B-proof-M@A0h_proof_M:13[mention]; U:A0h_proof_M:21-101@A0h_proof_M:97; PF:thm:th-mis(i)@A0h_proof_M:342 (eq:B-M31); rem:B-F2-all@A0h_proof_M:405 (eq:B-M31)
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: THM3: "[PM] Lemma F2" [STRUCTURE] l.84
- Lean: —
- T1 path: `lem:B-red > U:A0h_proof_M:21-101 > lem:B-F2`

**`eq:B-M31`** — (A.15), display in lem:B-F2 — `A0h_proof_M.tex:181-187`, pp 77-77, 7 lines, ≈0.11 pp — **LATER-ALSO**

- (a) §A.1: PF:thm:th-mis(i)@A0h_proof_M:342; rem:B-F2-all@A0h_proof_M:405
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `lem:B-red > U:A0h_proof_M:21-101 > lem:B-F2 > eq:B-M31`
- notes: nested display: size counted in its container

**`rem:B-F2-event`** — Remark A.31, The event $\mathcal B_0$ — `A0h_proof_M.tex:225-229`, pp 78-78, 5 lines, ≈0.09 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: PF:thm:th-mis(i)@A0h_proof_M:396
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- notes: RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`lem:B-lil`** — Lemma A.32, Score law of the iterated logarithm — `A0h_proof_M.tex:231-252`, pp 78-78, 22 lines, ≈0.42 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: PF:thm:th-mis(iii)@A0h_proof_M:431; INTRO:sec:B-proof-M@A0h_proof_M:13[mention]
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: THM3: "[PM] §10 are a plan of Wave 2, not code: Lemma L" [STRUCTURE] l.1218 \|\| COR3: "[PM] Lemma L" [STRUCTURE] l.179,957,1025,1116,1162; "L-LIL" [STRUCTURE] l.957,1025
- Lean: —
- notes: RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`eq:B-M41`** — (A.16), display in lem:B-lil — `A0h_proof_M.tex:236-238`, pp 78-78, 3 lines, ≈0.15 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: —
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- notes: nested display: size counted in its container \| RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`rem:B-lil-raw`** — Remark A.33, The raw, uncentred $\check x$ — `A0h_proof_M.tex:254-259`, pp 78-78, 6 lines, ≈0.11 pp — **UNUSED**

- (a) §A.1: —
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —

**`PF:thm:th-mis(ii)`** — proof of Proposition A.4, Proof of Proposition A.4(ii) — `A0h_proof_M.tex:261-298`, pp 78-79, 38 lines, ≈0.73 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: —
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- notes: RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`eq:B-M51`** — (A.17), display in PF:thm:th-mis(ii) — `A0h_proof_M.tex:264-269`, pp 78-79, 6 lines, ≈0.15 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: —
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- notes: nested display: size counted in its container \| RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`eq:B-M52`** — (A.18), display in PF:thm:th-mis(ii) — `A0h_proof_M.tex:287-289`, pp 79-79, 3 lines, ≈0.14 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: —
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- notes: nested display: size counted in its container \| RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`PF:thm:th-mis(i)`** — proof of Proposition A.4, Proof of Proposition A.4(i) — `A0h_proof_M.tex:300-398`, pp 79-81, 99 lines, ≈1.68 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: —
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- notes: RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`eq:B-M61`** — (A.19), display in PF:thm:th-mis(i) — `A0h_proof_M.tex:302-307`, pp 79-79, 6 lines, ≈0.13 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: —
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- notes: nested display: size counted in its container \| RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`eq:B-M62`** — (A.20), display in PF:thm:th-mis(i) — `A0h_proof_M.tex:346-351`, pp 80-80, 6 lines, ≈0.13 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: —
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- notes: nested display: size counted in its container \| RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`eq:B-M63`** — (A.21), display in PF:thm:th-mis(i) — `A0h_proof_M.tex:373-376`, pp 80-80, 4 lines, ≈0.12 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: —
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- notes: nested display: size counted in its container \| RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`rem:B-F2-all`** — Remark A.34, Limits for every nonempty model — `A0h_proof_M.tex:400-410`, pp 81-81, 11 lines, ≈0.2 pp — **UNUSED**

- (a) §A.1: —
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —

**`PF:thm:th-mis(iii)`** — proof of Proposition A.4, Proof of Proposition A.4(iii) — `A0h_proof_M.tex:412-477`, pp 81-82, 66 lines, ≈1.21 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: rem:B-M-moment@A0h_proof_M:482 (eq:B-M72)
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- notes: RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`eq:B-M71`** — (A.22), display in PF:thm:th-mis(iii) — `A0h_proof_M.tex:432-434`, pp 81-81, 3 lines, ≈0.08 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: —
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- notes: nested display: size counted in its container \| RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`eq:B-M72`** — (A.23), display in PF:thm:th-mis(iii) — `A0h_proof_M.tex:463-468`, pp 82-82, 6 lines, ≈0.17 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: rem:B-M-moment@A0h_proof_M:482
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- notes: nested display: size counted in its container \| RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`rem:B-M-moment`** — Remark A.35, The moment condition and the rate — `A0h_proof_M.tex:479-484`, pp 82-82, 6 lines, ≈0.13 pp — **UNUSED**

- (a) §A.1: —
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —

**`lem:B-red`** — Lemma A.36, The candidate problem — `A0h_proof_M.tex:486-536`, pp 82-83, 51 lines, ≈0.83 pp — **LATER-ALSO**

- (a) §A.1: U:A0a_setting:235-245@A0a_setting:240[mention]; PF:cor:th-many@A0h_proof_M:539; INTRO:sec:B-proof-M@A0h_proof_M:16[mention]
- (b) Thm 1 `A1_thm1.tex`: A1_thm1.tex:150; A1_thm1.tex:435
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: C3:A5_cor3.tex:21, A5_cor3.tex:607
- (e) main text: —
- working proofs / LS: THM1: "Lemma R-M1" [PORTER] l.273,478,748,900 \|\| THM3: "Lemma R-M1" [PORTER] l.224,1068,1154 \|\| COR3: "Lemma R-M1" [PORTER] l.20,719,963,1023,1156 \|\| LS: "Lemma R-M1" [PORTER] l.482
- Lean: —
- T1 path: `lem:B-red`

**`PF:cor:th-many`** — proof of Proposition A.5, Proof of Proposition A.5 — `A0h_proof_M.tex:538-560`, pp 83-84, 23 lines, ≈0.32 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: —
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- notes: RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`lem:B-aux-below`** — Lemma A.37, Two candidates, one signal below the threshold — `A0h_proof_M.tex:562-643`, pp 84-85, 82 lines, ≈1.35 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: INTRO:app:prelim@A0_preliminaries:33[mention]; U:A0a_setting:235-245@A0a_setting:245[mention]; rem:B-csel@A0e_design:235; INTRO:sec:B-proof-M@A0h_proof_M:18[mention]
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: THM2: "lem:B-aux-below" [EXACT] l.103,810,877 \|\| THM3: "Proposition SH" [RELATED] l.18,255,1026,1063,1205 \|\| COR3: "Proposition SH" [RELATED] l.28,161,817,881,1030,1042,1074,1119,…(+1); "lem:B-aux-below" [EXACT] l.880 \|\| LS: "Proposition SH" [RELATED] l.503
- Lean: —
- notes: 7 text line(s) between statement and proof (l.582-588) counted with the item \| includes the preceding paragraph "A signal below the threshold." (l.562-566) \| RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`sec:B-cited-proofs`** — §A.1.12, Proofs of the results of Section~\ref {sec:B-cited} — `A0i_cited_proofs.tex:3-1110`, pp 85-102, 1108 lines, ≈17.66 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: INTRO:app:prelim@A0_preliminaries:34[backref]; tab:B-not-4@A0b_notation:133[index]; tab:B-not-4@A0b_notation:136[index]; prop:B-contract@A0d_cited:142[backref]; INTRO:sec:B-cited@A0d_cited:7[backref]; U:A0d_cited:160-176@A0d_cited:173[backref]
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- notes: RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`lem:B-aux-subg`** — Lemma A.38, Scalar sub-Gaussian facts — `A0i_cited_proofs.tex:18-47`, pp 85-86, 30 lines, ≈0.5 pp — **LATER-ALSO**

- (a) §A.1: PF:prop:B-conc@A0i_cited_proofs:214; PF:prop:B-conc@A0i_cited_proofs:224; PF:prop:B-conc@A0i_cited_proofs:246; PF:prop:B-conc@A0i_cited_proofs:300; PF:prop:B-conc@A0i_cited_proofs:307; U:A0i_cited_proofs:12-16@A0i_cited_proofs:12[heading]
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `prop:B-conc > PF:prop:B-conc > lem:B-aux-subg`

**`lem:B-aux-det`** — Lemma A.39, Determinants and projections — `A0i_cited_proofs.tex:49-85`, pp 86-86, 37 lines, ≈0.56 pp — **LATER-ALSO**

- (a) §A.1: lem:B-aux-mix@A0i_cited_proofs:178; lem:B-aux-core@A0i_cited_proofs:569; lem:B-aux-fd@A0i_cited_proofs:994; lem:B-aux-fd@A0i_cited_proofs:1026; PF:prop:B-lb@A0i_cited_proofs:1099; U:A0i_cited_proofs:12-16@A0i_cited_proofs:12[heading]; U:A0i_cited_proofs:402-406@A0i_cited_proofs:406; U:A0i_cited_proofs:815-819@A0i_cited_proofs:818; U:A0i_cited_proofs:821-839@A0i_cited_proofs:837
- (b) Thm 1 `A1_thm1.tex`: A1_thm1.tex:484; A1_thm1.tex:598
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: C2G:A4_cor2g_part1.tex:31, A4_cor2g_part1.tex:119, A4_cor2g_part1.tex:133, A4_cor2g_part2.tex:524, A4_cor2g_part2.tex:707
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `lem:B-aux-det`

**`lem:B-aux-chi`** — Lemma A.40, Chi-square bounds — `A0i_cited_proofs.tex:87-101`, pp 86-86, 15 lines, ≈0.23 pp — **LATER-ALSO**

- (a) §A.1: lem:B-aux-core@A0i_cited_proofs:499; lem:B-aux-core@A0i_cited_proofs:501; lem:B-aux-core@A0i_cited_proofs:656; lem:B-aux-core@A0i_cited_proofs:667; lem:B-aux-fd@A0i_cited_proofs:890; lem:B-aux-fd@A0i_cited_proofs:980; INTRO:sec:B-cited-proofs@A0i_cited_proofs:9[mention]; U:A0i_cited_proofs:12-16@A0i_cited_proofs:12[heading]; U:A0i_cited_proofs:402-406@A0i_cited_proofs:406; U:A0i_cited_proofs:815-819@A0i_cited_proofs:818
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: C2G:A4_cor2g_part1.tex:156, A4_cor2g_part1.tex:349, A4_cor2g_part2.tex:437, A4_cor2g_part2.tex:681
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `lem:B-aux-core > lem:B-aux-chi`

**`lem:B-aux-prior`** — Lemma A.41, Prior weights — `A0i_cited_proofs.tex:103-120`, pp 86-87, 18 lines, ≈0.26 pp — **LATER-ALSO**

- (a) §A.1: lem:B-aux-tail@A0i_cited_proofs:136; lem:B-aux-tail@A0i_cited_proofs:137; lem:B-aux-core@A0i_cited_proofs:569; lem:B-aux-fd@A0i_cited_proofs:987; lem:B-aux-fd@A0i_cited_proofs:994; U:A0i_cited_proofs:12-16@A0i_cited_proofs:12[heading]; U:A0i_cited_proofs:402-406@A0i_cited_proofs:406; U:A0i_cited_proofs:815-819@A0i_cited_proofs:818
- (b) Thm 1 `A1_thm1.tex`: A1_thm1.tex:486
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: C2G:A4_cor2g_part1.tex:32, A4_cor2g_part1.tex:123, A4_cor2g_part2.tex:524
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `lem:B-aux-prior`

**`lem:B-aux-tail`** — Lemma A.42, Sums and tails of the prior weights — `A0i_cited_proofs.tex:122-139`, pp 87-87, 18 lines, ≈0.29 pp — **LATER-ALSO**

- (a) §A.1: lem:B-aux-core@A0i_cited_proofs:541; lem:B-aux-core@A0i_cited_proofs:555; lem:B-aux-core@A0i_cited_proofs:592; lem:B-aux-core@A0i_cited_proofs:628; U:A0i_cited_proofs:12-16@A0i_cited_proofs:12[heading]; U:A0i_cited_proofs:402-406@A0i_cited_proofs:406
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: C2G:A4_cor2g_part1.tex:32, A4_cor2g_part1.tex:123, A4_cor2g_part1.tex:124, A4_cor2g_part2.tex:524
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `lem:B-aux-core > lem:B-aux-tail`

**`lem:B-aux-ridge`** — Lemma A.43, Ridge quadratic forms — `A0i_cited_proofs.tex:141-160`, pp 87-87, 20 lines, ≈0.33 pp — **LATER-ALSO**

- (a) §A.1: tab:B-not-4@A0b_notation:134[index]; lem:B-aux-core@A0i_cited_proofs:474; lem:B-aux-core@A0i_cited_proofs:478; lem:B-aux-core@A0i_cited_proofs:485; lem:B-aux-core@A0i_cited_proofs:518; lem:B-aux-core@A0i_cited_proofs:570; lem:B-aux-core@A0i_cited_proofs:612; lem:B-aux-core@A0i_cited_proofs:644; U:A0i_cited_proofs:12-16@A0i_cited_proofs:12[heading]; U:A0i_cited_proofs:402-406@A0i_cited_proofs:406
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: C2G:A4_cor2g_part1.tex:32, A4_cor2g_part1.tex:116, A4_cor2g_part1.tex:127
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `lem:B-aux-core > lem:B-aux-ridge`

**`lem:B-aux-mix`** — Lemma A.44, A probability density — `A0i_cited_proofs.tex:162-188`, pp 87-88, 27 lines, ≈0.45 pp — **T1-ONLY** (RAW: LATER-ALSO)

- (a) §A.1: tab:B-not-4@A0b_notation:133[index]; tab:B-not-4@A0b_notation:135[index]; lem:B-aux-core@A0i_cited_proofs:535; lem:B-aux-fd@A0i_cited_proofs:927; U:A0i_cited_proofs:12-16@A0i_cited_proofs:12[heading]; U:A0i_cited_proofs:402-406@A0i_cited_proofs:406; U:A0i_cited_proofs:815-819@A0i_cited_proofs:818
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `lem:B-aux-core > lem:B-aux-mix`
- notes: RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`PF:prop:B-cutoff`** — proof of Proposition A.12, Proof of Proposition A.12 — `A0i_cited_proofs.tex:190-201`, pp 88-88, 12 lines, ≈0.18 pp — **LATER-ONLY** (RAW: LATER-ALSO)

- (a) §A.1: —
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- notes: RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`PF:prop:B-conc`** — proof of Proposition A.14, Proof of Proposition A.14 — `A0i_cited_proofs.tex:203-400`, pp 88-91, 198 lines, ≈3.3 pp — **LATER-ALSO**

- (a) §A.1: —
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `prop:B-conc > PF:prop:B-conc`

**`eq:B-aux-zeta`** — (A.24), display in PF:prop:B-conc — `A0i_cited_proofs.tex:206-210`, pp 88-88, 5 lines, ≈0.11 pp — **LATER-ALSO**

- (a) §A.1: —
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `prop:B-conc > PF:prop:B-conc > eq:B-aux-zeta`
- notes: nested display: size counted in its container

**`eq:B-aux-signal`** — (A.25), display in PF:prop:B-conc — `A0i_cited_proofs.tex:235-237`, pp 88-88, 3 lines, ≈0.09 pp — **LATER-ALSO**

- (a) §A.1: —
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `prop:B-conc > PF:prop:B-conc > eq:B-aux-signal`
- notes: nested display: size counted in its container

**`eq:B-aux-E2`** — (A.26), display in PF:prop:B-conc — `A0i_cited_proofs.tex:278-280`, pp 89-89, 3 lines, ≈0.1 pp — **LATER-ALSO**

- (a) §A.1: —
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `prop:B-conc > PF:prop:B-conc > eq:B-aux-E2`
- notes: nested display: size counted in its container

**`eq:B-aux-dom`** — (A.27), display in PF:prop:B-conc — `A0i_cited_proofs.tex:289-292`, pp 89-89, 4 lines, ≈0.11 pp — **LATER-ALSO**

- (a) §A.1: —
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `prop:B-conc > PF:prop:B-conc > eq:B-aux-dom`
- notes: nested display: size counted in its container

**`eq:B-aux-onedir`** — (A.28), display in PF:prop:B-conc — `A0i_cited_proofs.tex:319-321`, pp 90-90, 3 lines, ≈0.07 pp — **LATER-ALSO**

- (a) §A.1: —
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `prop:B-conc > PF:prop:B-conc > eq:B-aux-onedir`
- notes: nested display: size counted in its container

**`eq:B-aux-centred`** — (A.29), display in PF:prop:B-conc — `A0i_cited_proofs.tex:365-368`, pp 90-90, 4 lines, ≈0.1 pp — **LATER-ALSO**

- (a) §A.1: —
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `prop:B-conc > PF:prop:B-conc > eq:B-aux-centred`
- notes: nested display: size counted in its container

**`eq:B-aux-CX`** — (A.30), display in U:A0i_cited_proofs:408-440 (Constants.) — `A0i_cited_proofs.tex:411-421`, pp 91-91, 11 lines, ≈0.23 pp — **T1-ONLY** (RAW: LATER-ALSO)

- (a) §A.1: tab:B-not-4@A0b_notation:132[index]; prop:B-contract@A0d_cited:141
- (b) Thm 1 `A1_thm1.tex`: A1_thm1.tex:121
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `eq:B-aux-CX`
- notes: nested display: size counted in its container \| RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`eq:B-aux-nX`** — (A.31), display in U:A0i_cited_proofs:408-440 (Constants.) — `A0i_cited_proofs.tex:428-431`, pp 92-92, 4 lines, ≈0.09 pp — **T1-ONLY** (RAW: LATER-ALSO)

- (a) §A.1: tab:B-not-4@A0b_notation:132[index]; lem:B-aux-core@A0i_cited_proofs:600
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `lem:B-aux-core > eq:B-aux-nX`
- notes: nested display: size counted in its container \| RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`eq:B-aux-sandwich`** — (A.32), display in U:A0i_cited_proofs:408-440 (Constants.) — `A0i_cited_proofs.tex:435-438`, pp 92-92, 4 lines, ≈0.12 pp — **T1-ONLY** (RAW: LATER-ALSO)

- (a) §A.1: lem:B-aux-core@A0i_cited_proofs:508; lem:B-aux-core@A0i_cited_proofs:583; lem:B-aux-core@A0i_cited_proofs:623; lem:B-aux-core@A0i_cited_proofs:658
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `lem:B-aux-core > eq:B-aux-sandwich`
- notes: nested display: size counted in its container \| RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`lem:B-aux-core`** — Lemma A.45, Fixed design with unit noise — `A0i_cited_proofs.tex:442-682`, pp 92-95, 241 lines, ≈3.63 pp — **T1-ONLY** (RAW: LATER-ALSO)

- (a) §A.1: tab:B-not-4@A0b_notation:132[index]; prop:B-contract@A0d_cited:142; PF:prop:B-contract@A0i_cited_proofs:734; PF:prop:B-contract@A0i_cited_proofs:753; PF:prop:B-contract@A0i_cited_proofs:758; PF:prop:B-contract@A0i_cited_proofs:770; lem:B-aux-fd@A0i_cited_proofs:1004; U:A0i_cited_proofs:12-16@A0i_cited_proofs:14[mention]; U:A0i_cited_proofs:402-406@A0i_cited_proofs:403
- (b) Thm 1 `A1_thm1.tex`: A1_thm1.tex:34; A1_thm1.tex:90; A1_thm1.tex:93; A1_thm1.tex:101; A1_thm1.tex:120
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: THM1: "Lemma X" [PORTER] l.238,743 \|\| COR2G: "[X]" [PORTER] l.168,285,498,518,598,626,662,674,…(+15); "Lemma X" [PORTER] l.498,1505,1511,1516,1777
- Lean: SmcBvs/Dist/Dist1.lean: "Lemma X" [PORTER] l.16 \|\| SmcBvs/Dist/LemmaX.lean: "Lemma X" [PORTER] l.5,7,234 \|\| SmcBvs/Dist/LemmaX/Asymp.lean: "Lemma X" [PORTER] l.4 \|\| SmcBvs/Dist/LemmaX/CondLaw.lean: "Lemma X" [PORTER] l.4 \|\| SmcBvs/Dist/LemmaX/Constants.lean: "Lemma X" [PORTER] l.5,18,331 \|\| SmcBvs/Dist/LemmaX/Contrast.lean: "Lemma X" [PORTER] l.4 \|\| SmcBvs/Dist/LemmaX/ContrastMarg.lean: "Lemma X" [PORTER] l.4 \|\| SmcBvs/Dist/LemmaX/Defs.lean: "Lemma X" [PORTER] l.7,29 \|\| SmcBvs/Dist/LemmaX/DenAux.lean: "Lemma X" [PORTER] l.5 \|\| SmcBvs/Dist/LemmaX/Far.lean: "Lemma X" [PORTER] l.5 \|\| SmcBvs/Dist/LemmaX/FarAux.lean: "Lemma X" [PORTER] l.4 \|\| SmcBvs/Dist/LemmaX/GaussDens.lean: "Lemma X" [PORTER] l.4 \|\| SmcBvs/Dist/LemmaX/Good.lean: "Lemma X" [PORTER] l.4 \|\| SmcBvs/Dist/LemmaX/Moment.lean: "Lemma X" [PORTER] l.4 \|\| SmcBvs/Dist/LemmaX/Noise.lean: "Lemma X" [PORTER] l.4 \|\| SmcBvs/Dist/LemmaX/NoiseAux.lean: "Lemma X" [PORTER] l.4 \|\| SmcBvs/Dist/LemmaX/NoiseAux2.lean: "Lemma X" [PORTER] l.4 \|\| SmcBvs/Dist/LemmaX/NumAux.lean: "Lemma X" [PORTER] l.6 \|\| SmcBvs/Dist/LemmaX/P1.lean: "Lemma X" [PORTER] l.7 \|\| SmcBvs/Dist/LemmaX/P1Aux.lean: "Lemma X" [PORTER] l.4 \|\| SmcBvs/Dist/LemmaX/SizeAux.lean: "Lemma X" [PORTER] l.6 \|\| SmcBvs/Dist/LemmaX/SizeTail.lean: "Lemma X" [PORTER] l.5 \|\| SmcBvs/LinAlg/SpectralCore.lean: "Lemma X" [PORTER] l.6 \|\| SmcBvs/Posterior/Conjugacy.lean: "Lemma X" [PORTER] l.15 \|\| SmcBvs/Size/Tail.lean: "Lemma X" [PORTER] l.2,7 \|\| SmcBvs/ThmS/FD/Defs.lean: "Lemma X" [PORTER] l.12 \|\| SmcBvs/ThmS/FD/Frame.lean: "Lemma X" [PORTER] l.16 \|\| SmcBvs/ThmS/FD/Super.lean: "Lemma X" [PORTER] l.6 \|\| CP1.md: "Lemma X" [PORTER] l.117,165 \|\| CP1_thm2.md: "Lemma X" [PORTER] l.181
- T1 path: `lem:B-aux-core`
- notes: RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`lem:B-aux-transfer`** — Lemma A.46, From the sample to the population — `A0i_cited_proofs.tex:684-730`, pp 96-96, 47 lines, ≈0.79 pp — **T1-ONLY** (RAW: LATER-ALSO)

- (a) §A.1: PF:prop:B-contract@A0i_cited_proofs:740; PF:prop:B-contract@A0i_cited_proofs:778; INTRO:sec:B-cited-proofs@A0i_cited_proofs:9[mention]; U:A0i_cited_proofs:12-16@A0i_cited_proofs:15[mention]; U:A0i_cited_proofs:402-406@A0i_cited_proofs:404
- (b) Thm 1 `A1_thm1.tex`: A1_thm1.tex:34; A1_thm1.tex:91; A1_thm1.tex:108; A1_thm1.tex:120; A1_thm1.tex:122
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: THM1: "[D12]" [PORTER] l.8,13,124,180,184,228,229,231,…(+19); "DIST12" [PORTER] l.8,901; "DIST-1" [PORTER] l.8 \|\| COR2G: "[D12]" [PORTER] l.168,498,715,1793; "DIST12" [PORTER] l.168; "DIST-1" [PORTER] l.498
- Lean: SmcBvs/Dist/Dist1.lean: "DIST-1" [PORTER] l.10,75; "DIST12" [PORTER] l.10,12,35,55,75,236 \|\| SmcBvs/Dist/Dist1/Meas.lean: "DIST-1" [PORTER] l.4 \|\| SmcBvs/Dist/Dist1/Noise.lean: "DIST-1" [PORTER] l.4; "DIST12" [PORTER] l.6 \|\| SmcBvs/Dist/Dist1/Numeric.lean: "DIST-1" [PORTER] l.5; "DIST12" [PORTER] l.8 \|\| SmcBvs/Dist/Dist1/Pointwise.lean: "DIST-1" [PORTER] l.4; "DIST12" [PORTER] l.4 \|\| SmcBvs/Dist/Dist1/Prod.lean: "DIST-1" [PORTER] l.4 \|\| SmcBvs/Dist/LemmaX.lean: "DIST-1" [PORTER] l.15,17 \|\| SmcBvs/ThmS/FD/Defs.lean: "DIST-1" [PORTER] l.12 \|\| CP1.md: "DIST-1" [PORTER] l.111; "DIST12" [PORTER] l.111,151 \|\| CP1_thm1_size.md: "[D12]" [PORTER] l.100
- T1 path: `lem:B-aux-transfer`
- notes: RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`PF:prop:B-contract`** — proof of Proposition A.15, Proof of Proposition A.15 — `A0i_cited_proofs.tex:732-813`, pp 96-98, 82 lines, ≈1.31 pp — **T1-ONLY** (RAW: LATER-ALSO)

- (a) §A.1: —
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- T1 path: `prop:B-contract > PF:prop:B-contract`
- notes: RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`eq:B-fd-ratio`** — (A.33), display in U:A0i_cited_proofs:821-839 (Notation of the proof.) — `A0i_cited_proofs.tex:834-836`, pp 98-98, 3 lines, ≈0.08 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: lem:B-aux-fd@A0i_cited_proofs:954; lem:B-aux-fd@A0i_cited_proofs:1049
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- notes: nested display: size counted in its container \| RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`eq:B-fd-nfd`** — (A.34), display in U:A0i_cited_proofs:841-860 (Constants.) — `A0i_cited_proofs.tex:851-858`, pp 98-98, 8 lines, ≈0.13 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: tab:B-not-4@A0b_notation:131[index]; lem:B-aux-fd@A0i_cited_proofs:917; lem:B-aux-fd@A0i_cited_proofs:981; lem:B-aux-fd@A0i_cited_proofs:1022; PF:prop:B-fd@A0i_cited_proofs:1076; PF:prop:B-fd-exp@A0i_cited_proofs:1082
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- notes: nested display: size counted in its container \| RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`lem:B-aux-fd`** — Lemma A.47, Fixed-design bound at each $n$ — `A0i_cited_proofs.tex:862-1064`, pp 99-102, 203 lines, ≈3.23 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: tab:B-not-4@A0b_notation:130[index]; tab:B-not-4@A0b_notation:131[index]; PF:prop:B-fd@A0i_cited_proofs:1067; PF:prop:B-fd@A0i_cited_proofs:1069; PF:prop:B-fd-exp@A0i_cited_proofs:1082; PF:prop:B-fd-exp@A0i_cited_proofs:1084; U:A0i_cited_proofs:12-16@A0i_cited_proofs:15[mention]; U:A0i_cited_proofs:815-819@A0i_cited_proofs:817
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: THM2: "Theorem FD" [TITLE] l.136,452,656,724,730,779,808,829,…(+2); "L-T03" [TITLE] l.808; "T03♯" [TITLE] l.829 \|\| COR2G: "T03♯" [TITLE] l.733
- Lean: SmcBvs/ThmS/Design.lean: "Theorem FD" [TITLE] l.5 \|\| SmcBvs/ThmS/FD/Assembly.lean: "Theorem FD" [TITLE] l.6,8 \|\| SmcBvs/ThmS/FD/Chi.lean: "Theorem FD" [TITLE] l.4 \|\| SmcBvs/ThmS/FD/Defs.lean: "Theorem FD" [TITLE] l.6 \|\| SmcBvs/ThmS/FD/Frame.lean: "Theorem FD" [TITLE] l.11,147 \|\| SmcBvs/ThmS/FD/Good.lean: "Theorem FD" [TITLE] l.5 \|\| SmcBvs/ThmS/FD/GoodDefs.lean: "Theorem FD" [TITLE] l.4 \|\| SmcBvs/ThmS/FD/GoodG12.lean: "Theorem FD" [TITLE] l.4 \|\| SmcBvs/ThmS/FD/GoodG34.lean: "Theorem FD" [TITLE] l.4 \|\| SmcBvs/ThmS/FD/Main.lean: "Theorem FD" [TITLE] l.5,351 \|\| SmcBvs/ThmS/FD/OnGood.lean: "Theorem FD" [TITLE] l.4 \|\| SmcBvs/ThmS/FD/SizeDen.lean: "Theorem FD" [TITLE] l.4 \|\| SmcBvs/ThmS/FD/SizeScale.lean: "Theorem FD" [TITLE] l.4 \|\| SmcBvs/ThmS/FD/SizeTail.lean: "Theorem FD" [TITLE] l.5 \|\| SmcBvs/ThmS/FD/Super.lean: "Theorem FD" [TITLE] l.4 \|\| SmcBvs/ThmS/FD/SuperExp.lean: "Theorem FD" [TITLE] l.4 \|\| SmcBvs/ThmS/FD/Threshold.lean: "Theorem FD" [TITLE] l.4 \|\| SmcBvs/ThmS/FD/Under.lean: "Theorem FD" [TITLE] l.4 \|\| SmcBvs/ThmS/FD/UnderMass.lean: "Theorem FD" [TITLE] l.5 \|\| SmcBvs/ThmS/Integrate.lean: "Theorem FD" [TITLE] l.12,17,22,40,239,256 \|\| SmcBvs/ThmS/Proof.lean: "Theorem FD" [TITLE] l.10 \|\| PAPER_DELTA_thm2.md: "Theorem FD" [TITLE] l.18 \|\| CP1_thm2.md: "Theorem FD" [TITLE] l.155,164,204
- notes: RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`eq:B-fd-split`** — (A.35), display in lem:B-aux-fd — `A0i_cited_proofs.tex:1050-1053`, pp 102-102, 4 lines, ≈0.09 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: —
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- notes: nested display: size counted in its container \| RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`PF:prop:B-fd`** — proof of Proposition A.16, Proof of Proposition A.16 — `A0i_cited_proofs.tex:1066-1079`, pp 102-102, 14 lines, ≈0.26 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: —
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- notes: RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`PF:prop:B-fd-exp`** — proof of Proposition A.17, Proof of Proposition A.17 — `A0i_cited_proofs.tex:1081-1085`, pp 102-102, 5 lines, ≈0.06 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: —
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- notes: RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

**`PF:prop:B-lb`** — proof of Proposition A.18, Proof of Proposition A.18 — `A0i_cited_proofs.tex:1087-1109`, pp 102-102, 23 lines, ≈0.4 pp — **UNUSED** (RAW: LATER-ALSO)

- (a) §A.1: —
- (b) Thm 1 `A1_thm1.tex`: —
- (c) Thm 2 `A2_thm2.tex`: —
- (d) later: —
- (e) main text: —
- working proofs / LS: —
- Lean: —
- notes: RAW closure differs: LATER-ALSO (reached raw by T1,C2G,C3)

## 6. Hinge edges of the Thm 1 closure (FILTERED)

An edge is a hinge if deleting it alone removes units from the Thm 1 closure. Listed with the units it carries. These are the places where one sentence decides whether material is on the Thm 1 side.

| units lost | edge | why (file:line) | units carried |
|---|---|---|---|
| 5 | `sec:B-notation` → `U:A0b_notation:5-16` | section contains titled paragraph | `U:A0b_notation:5-16`, `tab:B-not-1`, `tab:B-not-2`, `tab:B-not-3`, `tab:B-not-4` |
| 4 | `lem:B-red` → `U:A0h_proof_M:21-101` | positional: setting text above it in the same subsection | `U:A0h_proof_M:21-101`, `lem:B-F1`, `lem:B-F2`, `lem:B-pop` |
| 3 | `U:A0h_proof_M:21-101` → `lem:B-F2` | ref A0h_proof_M.tex:97 | `lem:B-F1`, `lem:B-F2`, `lem:B-pop` |
| 2 | `lem:B-window` → `rem:th-thresholds` | ref A0c_tools.tex:296 | `INTRO:sec:theory-selection`, `rem:th-thresholds` |
| 2 | `prop:B-conc` → `PF:prop:B-conc` | proved by | `PF:prop:B-conc`, `lem:B-aux-subg` |
| 1 | `PF:prop:B-conc` → `lem:B-aux-subg` | ref A0i_cited_proofs.tex:214 | `lem:B-aux-subg` |
| 1 | `U:A0b_notation:5-16` → `tab:B-not-1` | ref A0b_notation.tex:5 | `tab:B-not-1` |
| 1 | `U:A0b_notation:5-16` → `tab:B-not-2` | ref A0b_notation.tex:5 | `tab:B-not-2` |
| 1 | `U:A0b_notation:5-16` → `tab:B-not-3` | ref A0b_notation.tex:5 | `tab:B-not-3` |
| 1 | `U:A0b_notation:5-16` → `tab:B-not-4` | ref A0b_notation.tex:5 | `tab:B-not-4` |
| 1 | `lem:B-D-exc` → `prop:B-D-explicit` | ref A0f_proof_D.tex:71 | `prop:B-D-explicit` |
| 1 | `lem:B-F2` → `lem:B-F1` | ref A0h_proof_M.tex:195 | `lem:B-F1` |
| 1 | `lem:B-F2` → `lem:B-pop` | ref A0h_proof_M.tex:210 | `lem:B-pop` |
| 1 | `prop:B-contract` → `PF:prop:B-contract` | proved by | `PF:prop:B-contract` |
| 1 | `rem:th-thresholds` → `INTRO:sec:theory-selection` | positional: setting text above it in the same subsection | `INTRO:sec:theory-selection` |
| 1 | `sec:B-cited` → `U:A0d_cited:160-176` | section contains titled paragraph | `U:A0d_cited:160-176` |
| 1 | `sec:B-design` → `U:A0e_design:260-273` | section contains titled paragraph | `U:A0e_design:260-273` |
| 1 | `sec:B-notation` → `U:A0b_notation:144-163` | section contains titled paragraph | `U:A0b_notation:144-163` |
| 1 | `sec:B-notation` → `U:A0b_notation:165-171` | section contains titled paragraph | `U:A0b_notation:165-171` |
| 1 | `sec:B-notation` → `U:A0b_notation:173-177` | section contains titled paragraph | `U:A0b_notation:173-177` |
| 1 | `sec:theory-setting` → `INTRO:sec:theory-setting` | label in unit | `INTRO:sec:theory-setting` |
| 1 | `sec:theory-setting` → `U:A0a_setting:59-67` | section contains titled paragraph | `U:A0a_setting:59-67` |
| 1 | `sec:theory-setting` → `U:A0a_setting:69-71` | section contains titled paragraph | `U:A0a_setting:69-71` |

## 7. Unlabelled blocks (candidates for OFF-PATH material)

Every non-blank stretch of A0 text outside a labelled item. "Titled" = starts with `\paragraph{…}`; "untitled" = commentary after an item (its host). Class: FILTERED (RAW); untitled blocks inherit their host's class. Outgoing refs listed so that a reader can see what the block points to.

| block | kind | title / first words | lines | pp | size | class (raw) | host | refs out |
|---|---|---|---|---|---|---|---|---|
| `INTRO:app:prelim` | intro | section heading + intro | 19-45 | 47-47 | 27 / 0.26 | LATER-ONLY | — | cor:th-fixed, cor:th-many, lem:B-aux-below, sec:B-cited, sec:B-cited-proofs, sec:B-design, sec:B-notation, sec:B-proof-D, sec:B-proof-M, sec:B-proof-S, sec:B-tools, sec:theory-setting, thm:th-dist, thm:th-mis, thm:th-select |
| `INTRO:sec:theory-setting` | intro | section heading + intro | 7-31 | 47-47 | 25 / 0.43 | LATER-ALSO | — | cor:th-many, sec:B-proof-D, sec:B-proof-M, thm:th-dist |
| `INTRO:sec:theory-density` | intro | section heading + intro | 73-73 | 48-48 | 1 / 0.02 | UNUSED (LATER-ALSO) | — | — |
| `INTRO:sec:theory-selection` | intro | section heading + intro | 89-99 | 48-48 | 11 / 0.18 | LATER-ALSO | — | — |
| `INTRO:sec:theory-mis` | intro | section heading + intro | 162-188 | 49-50 | 27 / 0.37 | LATER-ALSO | — | eq:th-dens |
| `U:A0a_setting:33-57` | titled | The posterior. | 33-57 | 47-48 | 25 / 0.4 | LATER-ALSO | — | — |
| `U:A0a_setting:59-67` | titled | Sparse sets and thresholds. | 59-67 | 48-48 | 9 / 0.19 | LATER-ALSO | — | rem:th-thresholds |
| `U:A0a_setting:69-71` | titled | Exceptional data sets. | 69-71 | 48-48 | 3 / 0.06 | LATER-ALSO | — | — |
| `U:A0a_setting:84-87` | untitled | untitled: The level $M$ is fixed first, and the threshold $n_0(M)$ may depend on | 84-87 | 48-48 | 4 / 0.06 | UNUSED (LATER-ALSO) | `thm:th-dist` | rem:th-thresholds, sec:B-proof-D |
| `U:A0a_setting:147-150` | untitled | untitled: The rate in~(b) is close to the best possible for this posterior. When | 147-150 | 49-49 | 4 / 0.09 | LATER-ALSO | `rem:th-thresholds` | prop:B-lb, sec:B-proof-S |
| `U:A0a_setting:157-160` | untitled | untitled: The proposition follows from Proposition~\ref{thm:th-select}(b) with $ | 157-160 | 49-49 | 4 / 0.08 | UNUSED (LATER-ALSO) | `cor:th-fixed` | thm:th-select |
| `U:A0a_setting:200-211` | untitled | untitled: Here $f_0$ is \emph{defined} as the Gaussian linear law that maximises | 200-211 | 50-50 | 12 / 0.15 | UNUSED (LATER-ALSO) | `thm:th-mis` | sec:B-proof-M |
| `U:A0a_setting:235-245` | untitled | untitled: Assumptions~A4 and~A5 for the candidate problem are inherited from the | 235-245 | 50-51 | 11 / 0.21 | UNUSED (LATER-ALSO) | `cor:th-many` | lem:B-aux-below, lem:B-red, sec:B-proof-M |
| `INTRO:sec:B-notation` | intro | section heading + intro | 3-3 | 51-51 | 1 / 0.02 | LATER-ALSO | — | — |
| `U:A0b_notation:5-16` | titled | Notation. | 5-16 | 51-51 | 12 / 0.24 | LATER-ALSO | — | sec:B-proof-M, tab:B-not-1, tab:B-not-4 |
| `U:A0b_notation:144-163` | titled | Coded quantities and the three scales. | 144-163 | 51-51 | 20 / 0.31 | LATER-ALSO | — | — |
| `U:A0b_notation:165-171` | titled | The proof domain. | 165-171 | 51-51 | 7 / 0.14 | LATER-ALSO | — | sec:theory-setting |
| `U:A0b_notation:173-177` | titled | Thresholds. | 173-177 | 51-51 | 5 / 0.09 | LATER-ALSO | — | sec:theory-setting, thm:th-dist, thm:th-select |
| `INTRO:sec:B-tools` | intro | section heading + intro | 3-5 | 52-52 | 3 / 0.05 | LATER-ALSO | — | — |
| `U:A0c_tools:33-33` | untitled | untitled: If $\Sz\notin\Om$ (for example, if $\sz>K$), then $\Pi(\Sz)=0$, so~(a) | 33-33 | 53-53 | 1 / 0.02 | LATER-ONLY (LATER-ALSO) | `lem:B-post` | — |
| `U:A0c_tools:207-211` | untitled | untitled: Only deterministic $(a_\circ,\sigma_\circ)$ are allowed. The standardi | 207-211 | 58-58 | 5 / 0.11 | LATER-ALSO | `lem:B-scale` | lem:B-scale |
| `U:A0c_tools:289-290` | untitled | untitled: Part~(b) is used only with $f^\dagger=f^*$, in the proof of Propositio | 289-290 | 59-59 | 2 / 0.05 | LATER-ALSO | `lem:B-hell` | sec:B-proof-M, thm:th-dist |
| `U:A0c_tools:314-315` | untitled | untitled: With $M=1$, part~(a) gives the window $q_n:=q_n(1)$ used in the proof  | 314-315 | 59-59 | 2 / 0.05 | LATER-ALSO | `lem:B-window` | thm:th-select |
| `INTRO:sec:B-cited` | intro | section heading + intro | 3-16 | 59-59 | 14 / 0.22 | LATER-ALSO | — | prop:B-S-exp, prop:B-conc, prop:B-contract, prop:B-cutoff, prop:B-fd, prop:B-fd-exp, prop:B-lb, sec:B-cited-proofs, sec:B-design, sec:B-proof-D, sec:B-proof-S, sec:B-tools, thm:th-dist, thm:th-mis, thm:th-select |
| `U:A0d_cited:18-24` | titled | Fixed designs. | 18-24 | 60-60 | 7 / 0.13 | LATER-ALSO | — | lem:B-score |
| `U:A0d_cited:38-39` | untitled | untitled: $R_m$ depends on $(p,\sz,K,m)$ only, and $R_K=0$; so the minimum exist | 38-39 | 60-60 | 2 / 0.07 | LATER-ALSO | `def:B-msharp` | — |
| `U:A0d_cited:67-73` | untitled | untitled: \noindent Two further objects of a fixed design are used with these co | 67-73 | 60-60 | 7 / 0.17 | LATER-ALSO | `def:B-fd` | — |
| `U:A0d_cited:75-95` | titled | Design events. | 75-95 | 61-61 | 21 / 0.37 | LATER-ALSO | — | — |
| `U:A0d_cited:123-128` | titled | Posterior contraction for a random design. | 123-128 | 61-61 | 6 / 0.13 | LATER-ALSO | — | def:B-fd |
| `U:A0d_cited:156-158` | untitled | untitled: The event $\mathcal E^{\rm int}_t$ controls | 156-158 | 62-62 | 3 / 0.05 | T1-ONLY (LATER-ALSO) | `prop:B-contract` | lem:B-hell |
| `U:A0d_cited:160-176` | titled | Fixed-design selection. | 160-176 | 62-62 | 17 / 0.32 | LATER-ALSO | — | def:B-fd, prop:B-fd, rem:B-csel, sec:B-cited-proofs, thm:th-select |
| `U:A0d_cited:202-203` | untitled | untitled: The condition (F$_\lambda$; $\varphi_0$) includes the case $J=\emptyse | 202-203 | 63-63 | 2 / 0.05 | UNUSED (LATER-ALSO) | `prop:B-fd-exp` | — |
| `U:A0d_cited:209-209` | untitled | untitled: Proposition~\ref{prop:B-lb} is the bound stated after Remark~\ref{rem: | 209-209 | 63-63 | 1 / 0.02 | UNUSED (LATER-ALSO) | `prop:B-lb` | prop:B-lb, rem:th-thresholds |
| `INTRO:sec:B-design` | intro | section heading + intro | 3-16 | 63-63 | 14 / 0.23 | LATER-ALSO | — | def:B-fd, lem:B-des, lem:B-floor, prop:B-conc, sec:B-cited, sec:B-notation, thm:th-dist, thm:th-select |
| `U:A0e_design:82-88` | untitled | untitled: Three remarks on the use of Lemma~\ref{lem:B-des}. First, (v) needs on | 82-88 | 64-64 | 7 / 0.15 | LATER-ALSO | `lem:B-des` | lem:B-des |
| `U:A0e_design:260-273` | titled | Classes of fixed designs. | 260-273 | 67-67 | 14 / 0.21 | LATER-ALSO | — | sec:B-cited |
| `INTRO:sec:B-proof-D` | intro | section heading + intro | 3-9 | 68-68 | 7 / 0.14 | T1-ONLY (LATER-ALSO) | — | eq:B-D-constants, prop:B-contract, sec:B-cited, sec:B-design, thm:th-dist |
| `U:A0f_proof_D:11-26` | titled | Reading of Proposition~\ref{prop:B-contract}. | 11-26 | 68-68 | 16 / 0.29 | T1-ONLY (LATER-ALSO) | — | eq:B-contract, lem:B-scale, prop:B-contract |
| `U:A0f_proof_D:28-45` | titled | Constants. | 28-45 | 68-68 | 18 / 0.33 | T1-ONLY (LATER-ALSO) | — | eq:B-contract, lem:B-window, prop:B-conc, thm:th-dist |
| `U:A0f_proof_D:47-63` | titled | Exceptional data sets. | 47-63 | 69-69 | 17 / 0.31 | T1-ONLY (LATER-ALSO) | — | eq:B-contract, lem:B-D-exc, sec:B-notation, thm:th-dist |
| `INTRO:sec:B-proof-S` | intro | section heading + intro | 3-14 | 71-71 | 12 / 0.22 | UNUSED (LATER-ALSO) | — | cor:th-fixed, eq:B-csel, rem:th-thresholds, thm:th-select |
| `INTRO:sec:B-proof-M` | intro | section heading + intro | 3-19 | 75-75 | 17 / 0.33 | LATER-ALSO | — | cor:th-many, lem:B-aux-below, lem:B-hell, lem:B-lil, lem:B-pop, lem:B-post, lem:B-red, lem:B-score, thm:th-dist, thm:th-mis, thm:th-select |
| `U:A0h_proof_M:21-101` | titled | Setting and notation under Assumption~A8. | 21-101 | 75-76 | 81 / 1.26 | LATER-ALSO | — | eq:B-M12, eq:th-dens, eq:th-pseudo, lem:B-F2, lem:B-score, sec:B-cited, sec:B-notation, sec:theory-mis, sec:theory-setting, thm:th-mis |
| `U:A0h_proof_M:175-176` | untitled | untitled: In words: once $\lmin(G_{\mathcal C})\ge1$, the ridge changes $\SSq_S$ | 175-176 | 77-77 | 2 / 0.05 | LATER-ALSO | `lem:B-F1` | — |
| `INTRO:sec:B-cited-proofs` | intro | section heading + intro | 3-10 | 85-85 | 8 / 0.14 | LATER-ALSO | — | lem:B-aux-chi, lem:B-aux-transfer, prop:B-conc, prop:B-contract, prop:B-cutoff, prop:B-fd, prop:B-fd-exp, prop:B-lb, sec:B-cited, sec:B-design, sec:B-notation, sec:B-proof-M |
| `U:A0i_cited_proofs:12-16` | titled | Auxiliary lemmas. | 12-16 | 85-85 | 5 / 0.08 | UNUSED (LATER-ALSO) | — | lem:B-aux-core, lem:B-aux-fd, lem:B-aux-mix, lem:B-aux-subg, lem:B-aux-transfer, prop:B-contract, prop:B-fd, prop:B-fd-exp |
| `U:A0i_cited_proofs:402-406` | titled | Proposition~\ref{prop:B-contract}: a fixed-design bound and a transfer | 402-406 | 91-91 | 5 / 0.08 | T1-ONLY (LATER-ALSO) | — | lem:B-aux-core, lem:B-aux-det, lem:B-aux-mix, lem:B-aux-transfer, prop:B-contract |
| `U:A0i_cited_proofs:408-440` | titled | Constants. | 408-440 | 91-92 | 33 / 0.65 | T1-ONLY (LATER-ALSO) | — | — |
| `U:A0i_cited_proofs:815-819` | titled | Propositions~\ref{prop:B-fd} and~\ref{prop:B-fd-exp}: the bound at eac | 815-819 | 98-98 | 5 / 0.06 | UNUSED (LATER-ALSO) | — | lem:B-aux-chi, lem:B-aux-det, lem:B-aux-fd, lem:B-aux-mix, lem:B-aux-prior, prop:B-cutoff, prop:B-fd, prop:B-fd-exp |
| `U:A0i_cited_proofs:821-839` | titled | Notation of the proof. | 821-839 | 98-98 | 19 / 0.4 | UNUSED (LATER-ALSO) | — | lem:B-aux-det, lem:B-score |
| `U:A0i_cited_proofs:841-860` | titled | Constants. | 841-860 | 98-98 | 20 / 0.38 | UNUSED (LATER-ALSO) | — | eq:B-csel |

## 8. Working-proof and Lean name correspondences used in §5

The working proofs cite source documents and their own lemma names, almost never the paper's labels. A name is mapped to a §A.1 item only on the evidence below. PORTER = the porter put the §A.1 label and the working-proof name side by side (same "(I-k)" input item) in the tex; STRUCTURE = A0 file ports that source section by section, same order and name; TITLE = same title only (weaker); RELATED/NAME!=ITEM = not the same item, listed for traceability; EXACT = the label string itself. Printed numbers ("Lemma A.6") are **not** matched: THM2.md numbers its own lemmas A.1–A.7, B.1–B.5, and its "Lemma A.6 (posterior summaries)" is THM2's own lemma, not the paper's Lemma A.6 (the paper's Lemma A.6 = `lem:B-post` has the same title).

| pattern | §A.1 item(s) | evidence | basis |
|---|---|---|---|
| `L-SCALE\|\[SCA\]` | `lem:B-scale` | PORTER | A1_thm1.tex:51 (I-1) cites lem:B-scale where THM1.md:199 (I-1) cites [SCA] = shared/L-SCALE.md |
| `Lemma D-1\.[12]` | `lem:B-window` | PORTER | A1_thm1.tex:62 (I-2) cites lem:B-window where THM1.md:209 (I-2) cites [PD] Lemma D-1.1, D-1.2 |
| `L-DES\|\[DES\]` | `lem:B-des`, `prop:B-conc` | PORTER | A1_thm1.tex:68 (I-3) cites prop:B-conc + lem:B-des where THM1.md:215 (I-3) cites [DES] = shared/L-DES.md |
| `\[D12\]\|DIST-1\b\|DIST12` | `prop:B-contract`, `lem:B-aux-transfer` | PORTER | A1_thm1.tex:90 (I-4) cites prop:B-contract, lem:B-aux-core, -transfer, lem:B-hell where THM1.md:231 (I-4) cites [D12] = W3-DIST/lemmas/DIST12.md (DIST-1) |
| `Lemma X\b\|\[X\]` | `lem:B-aux-core` | PORTER | A1_thm1.tex:101 "(b) Core (Lemma lem:B-aux-core, given the design, with A1)" = THM1.md:238 "(b) Core ([D12] D.4 Step 1; Lemma X given the design, with A1)" |
| `L-HELL\|\[HL\]` | `lem:B-hell` | PORTER+TITLE | A1_thm1.tex (I-4)(e) cites lem:B-hell; shared/L-HELL.md "Hellinger reduction" |
| `Lemma D-3\.1` | `lem:B-D-exc` | PORTER | A1_thm1.tex:127 (I-5) cites lem:B-D-exc where THM1.md:254 (I-5) cites [PD] Lemma D-3.1 |
| `Lemma R-M1` | `lem:B-red` | PORTER | A1_thm1.tex:151 (I-7) cites lem:B-red where THM1.md:273 (I-7) cites [PM] Lemma R-M1; [PM] §8.1 "the candidate problem is an A1 instance" |
| `\[PM\][^\n]{0,60}?Lemma M0` | `lem:B-pop` | STRUCTURE | [PM] §2 Lemma M0 (population) = first lemma of A0h (lem:B-pop, Population least squares); A0h follows [PM] section by section |
| `\[PM\][^\n]{0,60}?Lemma F1\|L-FIX` | `lem:B-F1` | STRUCTURE | [PM] §3.1 Lemma F1 = lem:B-F1 (label keeps the name) |
| `\[PM\][^\n]{0,60}?Lemma F2\|L-FIX` | `lem:B-F2` | STRUCTURE | [PM] §3.2 Lemma F2 = lem:B-F2 (label keeps the name) |
| `\[PM\][^\n]{0,60}?Lemma L\b\|L-LIL` | `lem:B-lil` | STRUCTURE | [PM] §4 Lemma L (score LIL) = lem:B-lil |
| `L-POST` | `lem:B-post` | TITLE | shared/L-POST.md "posterior summaries" = lem:B-post "Posterior summaries" |
| `\[T2\][^\n]{0,30}?Lemma A\.6` | `lem:B-post` | PORTER | A3_thm3.tex:109 (I-4): "Lemma lem:B-post(a),(b), which is Lemma THM2 Part A, Lemma A.6" |
| `L-SCORE\|\[SC\]` | `lem:B-score` | TITLE | shared/L-SCORE.md "the coded score and the conditional posterior" = lem:B-score "Score and conditional posterior" |
| `L-FLOOR` | `lem:B-floor` | TITLE | shared/L-FLOOR.md "two-floor bridge" = lem:B-floor "Two floors"; A0e_design.tex:1 comment "two-floor bridge" |
| `L-RAND` | `lem:B-unif` | TITLE | shared/L-RAND.md "uniform fixed-design form and random-design transfer" = lem:B-unif; A0e_design.tex:1 comment "uniform transfer" |
| `L-T03\|T03\u266f\|Theorem FD` | `prop:B-fd`, `lem:B-aux-fd` | TITLE | shared/L-T03sharp.md "fixed-design selection core"; THM2 "Theorem FD ... n >= n_FD" = lem:B-aux-fd/eq:B-fd-nfd; AMBIGUOUS between the two |
| `\[ER\]\|Prop\. ER\|Proposition ER` | `prop:B-fd-exp`, `prop:B-S-exp` | TITLE | [ER] = W3-POST2 C_expectation.md (expectation bound); AMBIGUOUS between prop:B-fd-exp and prop:B-S-exp |
| `\[PD\]` | `sec:B-proof-D` | STRUCTURE | [PD] = Dept/wave2/D/PROOF.md, the earlier proof of Thm D that A0f ports (A0f_proof_D.tex:1) |
| `\[PM\]` | `sec:B-proof-M` | STRUCTURE | [PM] = Dept/wave2/M/PROOF.md, the earlier proof of Thm M / Cor M1 that A0h ports |
| `\[S\](?=[ ,;.)\u00a7])` | `sec:B-proof-S` | STRUCTURE | [S] = Dept/wave2/S/PROOF.md (COR2G.md:169), the earlier proof of Thm S / Cor S1 that A0g ports |
| `Proposition SH` | `lem:B-aux-below` | RELATED | NOT the same item: COR3 Prop SH treats the same sqrt2 example; COR3.md:880 says lem:B-aux-below states less |
| `\bThm D\b\|\bThmD\b` | `thm:th-dist` | NAME!=ITEM | LS "Thm D" is the signed Theorem 1 (LS v1.2 added the size clause); Prop A.1 is the earlier draft Thm 3.1. Listed for traceability only |
| `\bThm S\b` | `thm:th-select` | NAME!=ITEM | LS "Thm S" is the signed Theorem 2; Prop A.2 is the earlier draft Thm 3.3 |
| `\bCor S1\b` | `cor:th-fixed` | NAME!=ITEM | LS "Cor S1" is the signed Corollary 1; Prop A.3 is the earlier draft Cor 3.5 |
| `\bThm M\b` | `thm:th-mis` | NAME!=ITEM | LS "Thm M" is the signed Theorem 3; Prop A.4 is the earlier draft Thm 3.6 |
| `\bCor M1\b` | `cor:th-many` | NAME!=ITEM | LS "Cor M1" is the signed Corollary 2; Prop A.5 is the earlier draft Cor 3.7 |
| any A0 label string | that label | EXACT | the label itself |

Searched files: `Theory_work/Dept/t1/THM1.md`, `Theory_work/Dept/t2/THM2.md`, `Theory_work/Dept/t3/THM3.md`, `Theory_work/Dept/b1/COR2G.md`, `Theory_work/Dept/cor3/COR3.md`, `Theory_work/Dept/t4/THM4.md`, `Theory_work/Dept/t5/THM5.md`, `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md`; Lean: 100 files under `Lean/SmcBvs/**`, `Lean/SmcBvs.lean`, `Lean/PAPER_DELTA*.md`, `Lean/CP1*.md`. Unmapped source names seen in the working proofs (no §A.1 counterpart established): L-SIZE, [P1], [P3], [T03R], [DIST] Lemma S/T, [PD] Lemma D⁺, COR3 Lemmas A/C/HL/N/Q, THM3 Lemmas P/M0/F1/F2/R (these are THM3's own lemmas, restated in A3_thm3.tex §§ "Lemma P", "Lemma M0", …; by title they parallel `lem:B-score`/`lem:B-pop`/`lem:B-F1`/`lem:B-F2`/`lem:B-red`, which A3_thm3.tex does not cite).

## 9. `A2_thm2.tex` (Thm 2) has its own lemmas on §A.1 topics (title matches only)

A2 cites no §A.1 item (§1). Its own lemmas whose titles name the same topic as a §A.1 item (title/topic match only, contents not compared):

| A2 label | A2_thm2.tex line | A2 title | §A.1 item on the same topic |
|---|---|---|---|
| `A2:closedform` | 65 | closed form of the posterior | lem:B-score |
| `A2:invariance` | 87 | invariance | lem:B-scale |
| `A2:smoother` | 101 | smoother and determinant | lem:B-score, lem:B-aux-det |
| `A2:weights` | 137 | prior weights and the size cutoff | lem:B-aux-prior, lem:B-aux-tail, def:B-msharp, prop:B-cutoff |
| `A2:summaries` | 164 | posterior summaries | lem:B-post |
| `A2:ratelb` | 188 | rate lower bound | prop:B-lb (+ its proof A0i:1087-1109) |
| `A2:scalar` | 210 | scalar facts | lem:B-aux-subg |
| `A2:design` | 309 | the design event and the floors | lem:B-des, lem:B-floor |
| `A2:FD` | 411 | fixed-design bound | prop:B-fd, lem:B-aux-fd |
| `A2:chisq` | 434 | chi-square facts | lem:B-aux-chi |

Title match only; whether the contents agree is for the orchestrators.

## 10. Overlap lists

Prepared by a helper agent (Sonnet) from the .tex sources; line references spot-checked. Verdicts: IDENTICAL (same text up to macros), RESTATED, SPECIALISED, RELATED.

Paths are relative to `Manuscript/jrssb_draft/`. Abbreviations: A0x = `appendix/A0x_*.tex`; 02 = `sections/02_model_method.tex`; 03 = `sections/03_assumptions.tex`; 04 = `sections/04_main_results.tex`. "IDENTICAL" means same text up to macros. Rows marked **extra** are outside the two files asked about.

By design, each proposition of A0d is followed by its own "Proof of Proposition ..." in A0i (cutoff A0d:41-46 / A0i:190-201; conc A0d:97-121 / A0i:203-400; contract A0d:130-154 / A0i:732-813; fd A0d:178-190 / A0i:1066-1079; fd-exp A0d:192-200 / A0i:1081-1085; lb A0d:205-207 / A0i:1087-1109). I do not list those pairs as duplicates. Only extra restatements are listed below.

### List 1: A0d_cited vs A0i_cited_proofs

| # | A0d side (file:lines) | A0i side (file:lines) | what | verdict | note |
|---|---|---|---|---|---|
| 1.1 | A0d:38 ("$R_K=0$, so the minimum exists, $m^\sharp_n(\varrho)\le K$") | A0i:200 ("since $R_K=0$") | the fact $R_K=0$ behind the existence of $m^\sharp_n$ | IDENTICAL | one clause, used again in the proof. Definition A0d:26-36 is not repeated in A0i. |
| 1.2 | A0d:49 ($j_0=\lceil(2A+1)\sz\rceil+1$ in def:B-fd); A0d:162-163 ($j_0(k)$) | A0i:841 ("Let $j_0=\lceil(2A+1)\sz\rceil+1$") | definition of $j_0$ | IDENTICAL | A0d:162 generalises A0d:49 to $j_0(k)$ (SPECIALISED inside A0d). The same formula is also in A0a:93, A0b:67, A0e:94, 03:107 and 04:47. |
| 1.3 | A0d:71 ($m_n(t)=\min\{K,\sz+\lceil\{\sz\log(2p)+\frac{\sz+2}2\log(n+1)+3t\}/\log2\rceil\}$) | A0i:386-388 (same via $\mathsf N(t)$) | definition of the size cutoff $m_n(t)$ | RESTATED | A0i rewrites it with $\mathsf N(t)$. A0i:388 proves "$m_n$ nondecreasing", which is the claim of A0d:118-119 (conc(g)); that is a proof, not a duplicate. |
| 1.4 | A0d:87 ($c_1:=1/576$, $c_2:=10^{-5}$, $g_0:=c_\psi/8$) | A0i:231 ("with $c_1=1/576$"); A0i:351 ($8.79\cdot10^{-5}\le1/6400$); A0i:375 ($c_\psi/4\ge g_0$) | design-event constants | IDENTICAL | defined once in A0d and only used in A0i. Name clash: $g_0$ is the specific $c_\psi/8$ at A0d:87 but a free constant $g_0>0$ in def:B-fd (A0d:50, 61). |
| 1.5 | A0d:84-87 ($G_T=n\Theta_T\hat\Sigma^\zeta_T\Theta_T$ on $\{p_{\rm ret}=p\}$) | A0i:357-362 (same identity derived inside the proof of conc(e)) | Gram matrix of the standardised rows | RESTATED | A0d states it as a fact and A0i re-derives it. |
| 1.6 | A0d:93-95 ("The vector $P^\perp_{\one}\Xr\bstar$ has coordinates $x_i^\top\bstar-n^{-1}\sum_k x_k^\top\bstar$, so $\mathcal E_0$ says ...") | A0i:233-236 ("The vector $P^\perp_{\one}\Xr\bstar$ has coordinates $\mathsf u_i-\bar{\mathsf u}$ ...") | the event $\mathcal E_0$ in words | IDENTICAL | one sentence stated twice. |
| 1.7 | A0d:114-117 (conc(f): $c_D:=g_0/(1+g_0)$, $\mathsf D_{S\cup J}/\mathsf D_S\ge\{c_D(n+1)\}^{\abs J}$, (ND)) | A0i:378-383 (derivation, $=c_D(n+1)$) | $c_D$ and the (ND) consequence | IDENTICAL | proof only. $c_D=g_0/(1+g_0)$ is also at A0e:13 and A0b:98. |
| 1.8 | A0d:131-133 ("Fix $\kappa_0\in(0,1)$, $\mathsf B,\mathsf B'\ge0$, $c_D>0$") | A0i:408-410 ("Fix ... $0<c_D\le1$ and $\kappa_0\in(0,1)$"); bridge at A0i:734-735 | constants fixed in the proposition and in lem:B-aux-core | RELATED | the range of $c_D$ differs ($>0$ vs $\le1$). A0i:734-735 closes the gap with $\min\{c_D,1\}$. |
| 1.9 | A0d:140-142 ($c_{\rm ct}=\frac12$, $C'_{\rm ct}=33$, $C_{\rm ct}=(C_X^2+C_X/2+1+C_T)^{1/2}$, $C_T=4[34(A+7)+8]$, $C_X$ of eq:B-aux-CX) | A0i:787 ($C_T$); A0i:794-795 ($C_{\rm ct}$, $C'_{\rm ct}=33$); A0i:798-803 ($c_{\rm ct}=\frac12$, $M_{\rm ct}=M_X$, $n_{\rm ct}=n_X$); A0i:411-419 ($C_X$, $M_X$) | explicit constants of prop:B-contract | IDENTICAL | the A0i proof is the derivation of the A0d constants. $C_T$ is stated a third time in A0b:132. |
| 1.10 | A0d:144-153 (four events $\mathcal E^{\rm if}_t,\mathcal E^{\rm tr}_t,\mathcal E^{\rm int}_t,\mathcal E^{\rm post}_t$ with probabilities $e^{-t}$, $2e^{-t}$, $2e^{-t/2}$; "$t\ge16$") | A0i:736-742 (def. of $\mathcal E^{\rm tr}_t,\mathcal E^{\rm int}_t$ and their probabilities); A0i:756, 770-771 ($\mathcal E^{\rm post}_t$); A0i:735-736 ($t\ge16$) | good event of the contraction bound | RESTATED | A0d lists the events inside the statement. A0i gives the explicit definitions of $\mathcal E^{\rm tr}_t$ ($=\mathcal E^{\rm tr}(d_{\rm tr},e^{-t})$) and $\mathcal E^{\rm post}_t$. $\mathcal E^{\rm int}_t=\{\bar\varepsilon^2\le2t/n\}$ is written identically at A0d:147 and A0i:738. $\mathcal E^{\rm good}_t$ is in A0b:122 and A0f:126. |
| 1.11 | A0d:130-139, 151-152 (prop:B-contract, display eq:B-contract) | A0i:442-455 (lem:B-aux-core: $\P_e[\Pi(\mathcal U_t)>e^{-t/2}]\le2e^{-t/2}$, unit noise, fixed design) | contraction statement | RELATED | lem:B-aux-core is the fixed-design, unit-noise form (the set $\mathcal U_t$ uses $\norm{X_S\vartheta_S-\mu}^2>C_Xt$, $\abs{\sigma^2-1}>C_X\sqrt{t/n}$, $\abs S>\sz+j_t$). prop:B-contract follows from it plus the transfer lemma (A0i:773-796). Different events, so not a duplicate. |
| 1.12 | A0d:123-128 (random-design setting, $\mu:=P^\perp_{\one}\Xr\bstar$, $\vartheta^*:=\DX\bstar$) | A0i:744-751 (same reduction to a fixed design: $\yr=(\alpha^*+\bar x^{\rm r\top}\bstar)\one+X\vartheta^*+\varepsilon$) | reduction random design to fixed design | RESTATED | A0d:125-128 states the dictionary and A0i:744-751 derives the fixed-design form. A0d:125-126 is also in A0b:158-163 and A0e:91-93. |
| 1.13 | A0d:18-24 (fixed design, $e\sim\P_e$, $\Pi_{X,\vartheta^*,e}$, convention "point mass at $\emptyset$ when $P^\perp_{\one}\yr=0$, a null event") | A0i:468, 827-829 ("The event $\{\mathsf y=0\}$ is null and is left out ...") | the null event $P^\perp_{\one}\yr=0$ | RESTATED | the convention is stated in two forms: point mass at $\emptyset$ (A0d:23) versus "left out" (A0i:468, 827). Consistent but worded differently. A0d:21 ($\P_e$, $\E_e$) repeats the A0b:102 row. |
| 1.14 | A0i:458-470 (inside proof of lem:B-aux-core: $\mathsf e,\mathsf y,\hat b,\mathsf Q_S,\mathsf q(S)$, $\bar a_n$, "design standardised, so $y=\mathsf y/s_y$, $\mathsf Q_S=s_y^2\SSq_S$", $\Pi(S)\le\mathsf q(S)/\mathsf q(\Sz)$) | A0i:821-838 ("Notation of the proof", incl. eq:B-fd-ratio) | notation block of two proofs | IDENTICAL | duplicate inside A0i. The only addition at A0i:837-838 is the remark on which lem:B-score items hold for every subset. Both are also summarised in A0b:133. A shared definition before A0i:402 would remove one copy. |
| 1.15 | A0i:163 ($\bar a_n:=a_0+\frac n2$, in lem:B-aux-mix) | A0i:410 and A0i:824 | definition of $\bar a_n$ | IDENTICAL | defined three times. A0i:409 ($b_-:=b_0/2$) is repeated at A0i:926. $b_+:=3b_0(\mathsf B+1)$ (A0i:409) and $b'_+:=8b_0(\mathsf B+1)$ (A0i:926) differ on purpose. |
| 1.16 | A0i:461 ($\mathsf d_S:=\mu^\top(I-\mathsf M_S)\mu$) | A0i:1004 ($\mathsf d_S:=\norm{(I-P_S)\mu}^2$) | same symbol, two definitions | RELATED | A0i:1004 flags the difference ("formed here with $P_S$, not with $\mathsf M_S$ as in the proof of Lemma B-aux-core"). Not a duplicate, but a symbol reuse. |
| 1.17 | A0d:164-170 (eq:B-csel: $C_{\rm fd},c_0,C_{\rm sel}$), A0d:171-172 ($c_0(\sz,A)\le c_0(s,A)$) | A0i:841-842 (reference only: "as in eq:B-csel"); A0i:1075-1076 | definition of $C_{\rm fd}(k,A)$, $c_0(k,A)$ | IDENTICAL | A0i does not redefine them. The same formulas are restated in A0b:71 and in 04:49-55 (see 2.12). |
| 1.18 | A0d:179-181 and A0d:160-161 (hypotheses of prop:B-fd) | A0d:193-196 (hypotheses of prop:B-fd-exp); A0i:863-866 (lem:B-aux-fd) | list of fixed-design hypotheses | RESTATED | the same list is spelled out three times: (E;$\mathsf B$), (F$_\lambda$;$\varphi_0$), (F$_w$;$g_0$), [(BM;$c_{\rm bm}$)], unit noise, $2\le p\le n^A$, $\sz\le K$. A0i:865 says "$\abs{\supp\vartheta^*}=\sz$", while A0d:195 says "$\sz\le K$". |
| 1.19 | A0d:198-199 ($\int\{1-\Pi_{X,\vartheta^*,e}(\Sz)\}d\P_e\le C_{\rm E}r_n$, prop:B-fd-exp) | A0i:869 (lem:B-aux-fd(ii), same display); A0i:1081-1085 (proof of B-fd-exp: "hypotheses of Lemma B-aux-fd(ii), which is the bound claimed") | fixed-design expectation bound | IDENTICAL | prop:B-fd-exp is verbatim lem:B-aux-fd(ii), and its proof is a one-line citation. One of the two could be dropped (state the lemma in the proposition, or inline the proposition). The constants $n_{\rm E}:=n_{\rm fd}$ come from A0i:851-860. |
| 1.20 | A0d:182-183 (prop:B-fd (a),(b): $\OP(r_n)$ tails) | A0i:868-869 (lem:B-aux-fd (i),(ii): expectation form); A0i:1066-1079 (Markov step) | tail form vs expectation form | RESTATED | B-fd is Markov applied to lem:B-aux-fd, with $K_\eta=C_{\rm E}/\eta$ and $N_\eta=n_{\rm fd}$ (A0i:1078). |
| 1.21 | A0d:193-194 ("$n_{\rm E}$ and $C_{\rm E}$ depending only on $(\sz,A,\mathsf B,\varphi_0,c_{\rm bm},g_0)$, $a_0,b_0$"); A0d:188-189 ("$N_\eta\ge c_{\rm bm}/\{c_{\rm bm}-c_0\}$") | A0i:864, 1075 ($C_{\rm E}$ depends only on $(\sz,A,\mathsf B,g_0,a_0,b_0)$; $n_{\rm fd}$ also on $\varphi_0,c_{\rm bm}$); A0i:853, 1076 ($n_{\rm fd}\ge c_{\rm bm}/\{c_{\rm bm}-c_0\}$) | dependence of constants | RELATED | compatible. The dependence list in A0d:193-194 is weaker than the one proved in A0i:864 and 1075. The condition on $n$ is IDENTICAL. |
| 1.22 | A0d:11-16 and A0d:209 ("prop:B-lb ... no proof uses it") | A0i:1087-1109 (proof) | statement and role of prop:B-lb | IDENTICAL | the role sentence is stated twice inside A0d (lines 15-16 and 209). The bound itself also appears in A0a:147-149. |
| 1.23 | A0d:5-9 ("the proofs, which use none of those sections, are in Section B-cited-proofs") | A0i:6-7 ("... no result of Sections B-design--B-proof-M") | independence of the proofs from later sections | IDENTICAL | the same claim made on both sides. |
| 1.24 | A0d:59-60 ((F$_\lambda$): "$J=\emptyset$ included") | A0d:202-203 ("(F$_\lambda$;$\varphi_0$) includes the case $J=\emptyset$ ...") | same remark twice in A0d | IDENTICAL | **extra** (A0d vs A0d). |
| 1.25 | A0d:49 ($K=\min(p,\lfloor n/2\rfloor)$); A0d:27 | A0b:38 ($K=\min(p_{\rm ret},\lfloor n/2\rfloor)$); 02:66-67 | definition of $K$ | IDENTICAL | **extra** (A0d vs A0b). A0d:27 and A0d:49 each redefine $K$. |
| 1.26 | A0d:162 ($r_n=\rn$) | A0a:55-56; 02:36 | definition of $r_n$ | IDENTICAL | **extra**. |
| 1.27 | A0d:19-21 ($\Sz:=\supp\vartheta^*$, $\mu:=X\vartheta^*$, $\P_e$, $\E_e$) | A0a:23 and A0b:29 ($\Sz=\supp\bstar$); A0b:160 ($\mu=X\vartheta^*$); A0b:102 | same symbols with different supports | RELATED | **extra**. $\Sz$ is $\supp\vartheta^*$ in A0d:19 and $\supp\bstar$ in A0a/A0b. They coincide on $\{p_{\rm ret}=p\}$ (A0e:32-34). The $\P_e$/$\E_e$ row in A0b:102 duplicates A0d:21. |
| 1.28 | A0d:75-76 (rows i.i.d., $2\le p\le n^A$, $\Var(x_j)\in(0,\infty)$, $n\ge3$, $q'=\min(q,p)$) | A0e:19-20 (lem:B-des preamble) | setting of the design events | IDENTICAL | **extra** (A0d vs A0e). |
| 1.29 | A0d:100-113 (prop:B-conc (a),(c),(d),(e)); A0d:114-119 ((f),(g)); A0d:102-106 ((b)) | A0e:22-24 (lem:B-des (P)); A0e:38-39 ((iii)); A0e:46-53 ((DG),(ND),(W)); A0e:40-45 ((iv)) | lem:B-des re-packages prop:B-conc | RESTATED | **extra**. (P)=conc(a)+(c)+(d) combined (union bound at A0e:58-60). (iii)=conc(e) and (DG),(ND)=conc(f), IDENTICAL. (W) is the conc(g) bound. (iv)=conc(b) with explicit $M_E,M_C$ (SPECIALISED). The proof lines A0e:72-79 are pure citations of prop:B-conc. |
| 1.30 | A0d:59-63 ((F$_\lambda$),(F$_w$),(BM)) | A0e:117-124 (lem:B-floor (iii),(iv),(vi)); A0e:260-264 (class $\mathcal X_n(p)$) | fixed-design conditions | IDENTICAL | **extra**. Same text, re-listed. |
| 1.31 | A0d:182-189 (common $K_\eta,N_\eta$ "depending only on $(\eta,\sz,A,\varphi_0,\mathsf B,g_0,c_{\rm bm})$, $a_0,b_0$") | A0e:275-287 (lem:B-unif: sup over $\mathcal X_n$, $\mathcal X_n^{\rm BM}$) | uniform tail bound | RESTATED | **extra**. lem:B-unif is prop:B-fd(a),(b) with $\sup$ over a class. Its proof (A0e:285-287) is a citation. |
| 1.32 | A0d:192-200 (prop:B-fd-exp) | A0g:153-160 (prop:B-S-exp: random-design expectation bound); A0g:168-175 (step (1) re-lists the B-fd-exp hypotheses) | expectation bound | RELATED | **extra**. B-S-exp is the random-design consequence ($C^\circ=\max_{s'_0\le s}C_{\rm E}(s'_0)$), not a duplicate. A0g:168-175 re-lists the hypotheses, as in 1.18 and 1.30. |
| 1.33 | A0d:205-207 (prop:B-lb) | A0a:147-150; appendix/A2_thm2.tex:188-200 (lemma A2:ratelb, with proof); appendix/B2_result_remarks.tex:48-51 | rate lower bound $1-\Pin{\Sz}\ge1/(1+\sqrt{n+1})$ | IDENTICAL | **extra**. Stated in A0a:147-149 (prose), A0d:205-206 and B2:48-51. The proof A0i:1087-1109 duplicates A2_thm2:188-200 (same steps: ratio $\ge(\sz+1)/\{(2p-1-\sz)\sqrt{n+1}\}$, and $(\sz-1)(p-\sz-1)\ge0$). |
| 1.34 | A0i:49-62 and A0i:73-84 (lem:B-aux-det(a),(b)) | A0c:63-65 / A0c:79-88 (lem:B-score(g) proof: $\det\{I+nX(G+I)^{-1}X^\top\}=\mathsf D_S$); A0c:52-54 and A0c:56 (B-score(b),(d)) | determinant facts | RELATED | **extra** (A0i vs A0c). aux-det(a) gives $\det(I-\mathsf M_S)=1/\mathsf D_S$ (the inverse of the identity inside the B-score(g) proof). The lower half "$\mathsf D_{S\cup j}/\mathsf D_S\ge1$" of aux-det(b) follows from B-score(d) ($\upsilon_n\ge1$). The upper bound $\le n+1$ is not in A0c. |
| 1.35 | A0i:141-159 (lem:B-aux-ridge(a),(b)) | A0c:55 and A0c:95-101 (B-score(c): $\SSq_S=\min_u\{\norm{y-X_Su}^2+n^{-1}(\norm{X_Su}^2+\norm u^2)\}$); A0c:61-62 and A0c:118-127 (B-score(f): $\mathsf M_S\preceq P_{X_S}$) | ridge quadratic form | SPECIALISED | **extra**. B-score(c),(f) are aux-ridge(a),(b) at $c=1$. aux-ridge is the general-$c$ form and is re-proved. A0i:141-143 notes $\mathsf M^{(1)}_T=\mathsf M_T$. |
| 1.36 | A0i:103-110 (lem:B-aux-prior(a),(b)) | A0i:122-139 (lem:B-aux-tail(b),(c)) | prior-weight bounds | SPECIALISED | **extra** (A0i vs A0i). A0i:136-137 says so: tail(b) is prior(a) with $k=0$, and tail(c) is the weaker form of prior(b) with a factor 2 that is valid for $s_0=0$. Both forms are used (A0i:592 uses tail(c), A0i:987 uses prior(b)). |
| 1.37 | A0i:191-196 (cutoff proof: $\mathsf h_{k+1}/\mathsf h_k\le\frac12$, $R_m\le\binom p{\sz}2^{-(m-\sz)}$) | A0i:122-139 (lem:B-aux-tail(a): $\binom pkw(k)\le\frac23 2^{-k}$, $\sum_{k>m}\le2^{-m}$) | geometric tail of $\binom pkw(k)$ | RELATED | **extra** (A0i vs A0i). Same ratio argument ($(p-k)/(2p-1-k)\le\frac12$), applied to different sums ($R_m$ is relative to $w(\sz)$). Not a duplicate. |
| 1.38 | A0d:109-111 ($C_q$, $n_B$ via $(C_q\sqrt N+1)(1+A\log N)\le c_2N/L^4$) | A0i:353-355, 394 ($C_qM\log n=2(\sz A+2\sz+4)M\log n/\log2$) | $C_q$ | IDENTICAL | **extra**. $C_q=2\{s(A+2)+4\}/\log2$ is defined in A0a:130, A0b:68 and 04:33, 53. A0i:394 writes it expanded. |

### List 2: A0a_setting and A0b_notation vs sections 02, 03, 04

#### 2A. Setting, notation, displays

| # | A0a/A0b side (file:lines) | Main-text side (file:lines) | what | verdict | note |
|---|---|---|---|---|---|
| 2.1 | A0a:15-20 (generic $(x,\yr)$; $p$ = number of predictors before removal; $p$ and the law may depend on $n$; "A constant is fixed ...") | 02:16-19, 02:19-20 | observation model | IDENTICAL | main text says "raw dimension" (02:17) and A0a says "the $\praw$ of Section model-data" (A0a:17). A0a:17-19 ("under A3 and A4 no column is constant ... $p$ is also the number of retained predictors") also appears as the parenthesis at 02:220-221. |
| 2.2 | A0a:20-24 (eq:th-truth) | 02:23-28 (eq:truth) | truth under the linear model | IDENTICAL | up to macros ($\yr$ vs $y$). 02:28 adds "with $\varepsilon$ independent of $x$"; A0a:22 omits it (the independence is in A1, 03:23-24). |
| 2.3 | A0a:25-26 ($\Px$, $\zeta_j$, $\P^*$, $\E^*$, $\phi$) | 02:19-21 | notation list | IDENTICAL | |
| 2.4 | A0a:27-31 (eq:th-beff: $b_j$, $\bbmin$) | 02:29-33 (eq:beff) | standardised effect | IDENTICAL | |
| 2.5 | A0a:55-57 (eq:th-rates: $r_n$, $\epsilon_n$) | 02:35-38 (eq:rates) | rates | RESTATED | 02:37 adds the third quantity $\tnp=\sqrt{\log(p\sqrt n)/n}$, which A0a never names. A0a:115 and A0a:97 write $\sqrt{\log(p\sqrt n)/n}$ in full. |
| 2.6 | A0a:33-37 ("The posterior": map to original units, $\sigma^2=s_y^2v$, $\Pin{\cdot}$, model marginal) | 02:102-109 | posterior in original units | RESTATED | same content. A0a:36 defers the model marginal to Sec. model-prior and 02:106-107 describes it directly. |
| 2.7 | A0a:38-40 (eq:th-summaries: PIP, HPM, MPM; "any rule for ties") | 02:134 and 02:139-140 (eq:posterior, eq:summaries); 02:142-143 | summaries | IDENTICAL | A0a merges PIP into the summary display, 02 splits it over two displays. |
| 2.8 | A0a:41-49 (draw defines a law of $(x,\yr)$, eq:th-dens) | 02:165-171 (eq:dens) | fitted and true densities | IDENTICAL | up to macros ($\bar y^{\rm r}$ vs $\bar y$). A0a:49 ("The method has no intercept parameter, so $f$ depends on the data through these plug-ins") has no counterpart in 02 (unsure whether stated elsewhere in 02). |
| 2.9 | A0a:50-54 (eq:th-hell, Song-Liang "divided by $\sqrt2$") | 02:172-176 (eq:hell) | Hellinger distance | IDENTICAL | |
| 2.10 | A0a:164-168 (candidate set, $\Pi(\cdot\mid\Dn^{\mathcal C})$); A0a:168-181 (eq:th-pseudo and the following sentences) | 02:181-183; 02:184-199 (eq:pseudo) | candidate problem and pseudo-true objects | IDENTICAL | up to macros. 02:190 adds $s_0^{\Cc}=\abs{\SzC}$ to the display. 02:199-202 adds the meaning of "assumption for the candidate problem" and $b^{\Cc}_j$ (A0a defines $b^{\mathcal C}_j$ later, at A0a:222). |
| 2.11 | A0a:59-67 ("Sparse sets and thresholds") | 03:54-57 (def. of sparse sets, windows, $n_c$, "each theorem uses only one window"); 03:499-505 ("How to read the large-sample statements") | windows and thresholds | RESTATED | A0a:59-63 is 03:54-57. A0a:62-67 is 03:499-505. The last sentence ("No threshold depends on the constants alone, since a sequence of laws may violate ... for all $n<N$, with $N$ arbitrary") is IDENTICAL at A0a:66-67 and 03:503-504. A0b:173-177 ("Thresholds") restates it a third time, adding the windows $c=C_qM+1$ and $c=C_q+1$. |
| 2.12 | A0a:69-71 ("Exceptional data sets"); A0b:165-171 ($\mathcal P_n$, "proof domain") | 02:54-55 and 02:156-160 ("Data sets without a defined posterior"); 03:504-505; 04:89 | proof domain / exceptional data sets | RESTATED | A0a:69-71 = 02:156-158: at least two non-constant columns and a non-constant response, other data sets count as failures. A0b:165-171 adds "bad set read as 1, good set as 0". 02:157-158 gives the same convention for losses. A0a:70-71 ("a single retained column ... outside the results") overlaps 02:159-160 but is not identical (RELATED). |
| 2.13 | A0a:91-99 ($j_0$; A7$'$(a),(b); $n_\beta$) | 03:106-123 (A7$'$); 03:107 ($j_0$); 03:119-121 ($n_\beta$) | assumption A7$'$ restated | RESTATED | content identical. A0a restates the assumption in prose. |
| 2.14 | A0a:183-188 (A8 restated); A0a:205-211 (A9$'$, A10 restated) | 03:148-155 (A8); 03:167-170 (A9$'$); 03:182-183 (A10) | assumptions restated | RESTATED | A0a:187-188 and 03:155 share the sentence "Results concern $n\ge2\abs{\Cc}$ ... $K=\abs{\Cc}$" (IDENTICAL). |
| 2.15 | A0a:101-106 (rem:th-floor: floor on every set of at most $(2A+2)s+2$ predictors) | 03:133-135 (only mentions "a checkable sufficient form of (a)" and gives the $\rho^{\abs{j-k}}$ and equicorrelation examples) | checkable form of A7$'$(a) | RELATED | main text does not state the $(2A+2)s+2$ form. It points to Appendix B. **extra**: appendix/B_assumptions.tex:220-222 states the same remark (IDENTICAL to A0a:102-105: the $(2A+2)s+2$ sufficient form, "anchored form strictly weaker", "excludes duplicated columns"); A0e:160 and A2_thm2.tex:361 repeat $\sz+j_0\le(2A+2)s+2$. |
| 2.16 | A0a:129-145 (rem:th-thresholds: $C_{\rm sel}$ strict, $C_q$, $n_{C_q+1}$, $n_\beta$, meaning of $\OP$ (a),(b) with $K_\varepsilon,n'_\varepsilon$) | 04:87-91 ("Meaning of $\OP$, with every starting index shown", Thm select); 04:56 ($n_{C_q+1}$); 04:33, 53 ($C_q$); 04:218-224 (same paragraph for Cor many); 03:499-505 | meaning of $\OP$ and thresholds | RESTATED | the two statements of (a) and (b) carry the same content: $K_\varepsilon,n'_\varepsilon$ depend on $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$, $n\ge\max\{n_{C_q+1},n'_\varepsilon\}$ in (a), plus $n_\beta$ in (b). Differences: 04:89-91 counts a data set without a defined posterior as a failure. A0a:137-140 writes $\P^*\{\text{loss}\le K_\varepsilon r_n\}\ge1-\varepsilon$ and covers the case $n<n_\beta$ (A0a:142-144). The definition $C_q:=2\{s(A+2)+4\}/\log2$ is IDENTICAL at A0a:130, 04:33, 04:53 and A0b:68. **extra**: A0a:142-143 equals the "strong set" bullet of appendix/B2_result_remarks.tex:46-47 (IDENTICAL). |
| 2.17 | A0a:109-111 and A0b:71 ($C_{\rm sel}=4\sqrt{c_0}$, eq:B-csel) | 04:46-57 (eq:csel: $C_*(k,A)$, $c_0(s,A)$, $\Csel$, $C_q$) | the constants $C_{\rm sel},c_0,C_{\rm fd}$ | RESTATED | the formula $2k+3[Aj_0(k)+k+\log(j_0(k)+1)+1]$ is IDENTICAL, but the symbol differs ($C_*$ at 04:51 vs $C_{\rm fd}$ at A0d:166 and A0b:71). 04:52 folds the max over $k\le s$ into $c_0(s,A)$, while A0d:167-168 defines $c_0(k,A)$ and then takes $\max_{s'_0\le s}$. Same value, different arrangement. **extra**: 04:57 gives $\Csel(5,2)\approx111.4$, A0e:237-241 gives $C_{\rm sel}(5,2)=111.394\ldots$ (same number). |
| 2.18 | A0a:235-244 (inheritance of A4-A6 for the candidate problem; A7$'$(a),(b) not inherited; $C_\beta<\sqrt2$ example) | not found in 04:167-232 or 03 | remarks after prop cor:th-many | RELATED | unsure whether stated elsewhere in the main text. **extra**: the $C_\beta<\sqrt2$ example is at appendix/B2_result_remarks.tex:52-54 (IDENTICAL example, "two independent standard normal predictors ..."). |

#### 2B. Notation tables (A0b) vs symbols defined in the main text

| # | A0b side (file:lines) | Main-text side (file:lines) | what | verdict | note |
|---|---|---|---|---|---|
| 2.19 | A0b:5-16 (conventions paragraph: $\P^*$, $\P$, $\P_e$, densities w.r.t. $\Px(dx)\,dy$, candidate design) | 02:19-21; 04:11-14 | conventions | RELATED | the symbol $\P$ without star means the law of the row $x$ in A0b:12-13 but the law of the sampler's random numbers in 04:12-13. Different scopes, same symbol. |
| 2.20 | tab:B-not-1 rows A0b:25-33 | 02:16-33 | $n,p,(x,\yr),\Xr,\alpha^*,\bstar,\sigs,\Sz,\Px,\zeta,\P^*,\E^*,\phi,b_j,\bbmin$ | IDENTICAL | an index; "defined in" points to A0a eq:th-truth and eq:th-beff, which duplicate 02 (see 2.2, 2.4). |
| 2.21 | tab:B-not-1 rows A0b:34-36 ($P^\perp_{\one}$, $d_j$, $\DX$, $s_y$, $X$, $y$) | 02:57-63 (eq:standardise) | standardisation | RESTATED | symbol clash: A0b:36 calls the standardised response $y$, while 02:57, 62 and 114 call it $\ty$ (and 02 uses $y$ for the raw response). |
| 2.22 | tab:B-not-1 rows A0b:37-38 ($p_{\rm ret}$, $\Om$, $K$) | 02:54-55, 02:66-67 (eq:space) | retained columns, model space | IDENTICAL | |
| 2.23 | tab:B-not-1 rows A0b:39-41 ($G_S,z_S,H_S,\SSq_S,\mathsf D_S$) | 02:111-114 ($G_S,z_S,H_S,Q_S$); 02:124-125 | closed-form quantities | RESTATED | $H_S$ is the same ($(n+1)G_S+I$ vs $I+(n+1)G_S$). $\SSq_S$ (A0b:40) is the main text's $Q_S$ (02:114) under another name (macros.tex:18). $\mathsf D_S=\det H_S/\det(G_S+I)$ is the inverse square of the determinant ratio in 02:125 and has no symbol in 02. **extra**: A0i:461, 825 use $\mathsf Q_S:=\mathsf y^\top(I-\mathsf M_S)\mathsf y=s_y^2\SSq_S$, a different object from $Q_S$ in 02:114 (A0i:464, 828-829), so $Q_S$ is overloaded between 02 and A0i. |
| 2.24 | tab:B-not-1 rows A0b:42-44 ($a_0,b_0$; $w(k),\varpi(k)$; $\pi(S),\pis{S}$) | 02:111 ($a_0=b_0=0.01$); 02:126-127 ($w(k)$, $\varpi(S)$); 02:219 ($\pi(S):=\Pin{S}$) | prior constants and weights | IDENTICAL | $a_0,b_0,w(k)$ identical. A0b:44 reads "$\pi(S)$, $\pis{S}$ & prior $\varpi(\abs S)$ and posterior probability of model $S$". Unsure whether $\pi(S)$ means the prior here: in 02:219 $\pi(S)$ is the posterior $\Pin{S}$. |
| 2.25 | tab:B-not-1 rows A0b:45-47 (draw on three scales) and A0b:144-157 (three-scales table) | 02:102-105 | scales of a draw | RELATED | A0b adds an intermediate "response scale" ($\vartheta_S=s_y\theta_S$, $\sigma^2=s_y^2v$) that 02 does not have (02 has standardised and original only). |
| 2.26 | tab:B-not-1 rows A0b:48-52 ($\Dn$, $\Pin{\cdot}$, PIP/HPM/MPM, $f,f^*$, $\bar x^{\rm r},\bar y^{\rm r},\hat\alpha$, $d_H$) | 02:106, 134, 139-140, 168-171, 173-176 | summaries, densities, distance | IDENTICAL | $\hat\alpha$ (plug-in intercept, A0b:51) does not appear in 02 (02:166 uses $\bar y,\bar x$). |
| 2.27 | tab:B-not-2 rows A0b:64-68 ($r_n,\epsilon_n,M$; $c,n_c$; $s,A,L,c_\psi,\bar\kappa$; $\varphi,C_\beta,n_\beta,j_0$; $C_q$) | 02:35-37; 03:54-57; 03:35, 44, 60, 75, 92; 03:107-121; 04:33, 53 | rates, windows, assumption constants | IDENTICAL | index rows. $C_q$ is written the same way as in 04. |
| 2.28 | tab:B-not-2 rows A0b:70-74 ($c_H,M_0,n_0(M)$; $C_{\rm fd}$, $c_0$, $C_{\rm sel}$; $J_n$; $K_\varepsilon,n'_\varepsilon$; $\underline b$) | 04:24-25, 04:31-33; 04:49-55; 04:65; 04:87-90; 04:109 | constants of Thm dist/select | RESTATED | $C_{\rm fd}$ (A0b:71) is $C_*$ at 04:51 (see 2.17). |
| 2.29 | tab:B-not-3 rows A0b:86-90 ($\mathcal C,p_{\mathcal C},\Dn^{\mathcal C}$; $\Pi(\cdot\mid\Dn^{\mathcal C})$; pseudo-true objects; $s_{\mathcal C},b^{\mathcal C}_j$) | 02:181-193, 02:201-202; 03:182-183 | candidate problem | IDENTICAL | $p_{\mathcal C}=\abs{\mathcal C}$ (A0b:86, 15-16) is an appendix-only abbreviation. |
| 2.30 | tab:B-not-3 row A0b:91 ($O,\gamma,\alpha_O,\varepsilon_O,\tau^2$, "Defined in Sec. theory-mis, B-notation") | 03:176 (only $O=\Sz\setminus\Cc$) | omitted true predictors | RELATED | the "defined in" pointer is dangling: A0a:164-245 and A0b do not define $\gamma,\alpha_O,\varepsilon_O,\tau^2$ outside the table row (they occur in appendix/A3_thm3.tex and B_assumptions.tex). |
| 2.31 | tab:B-not-4 row A0b:130 ($n_{\rm E},C_{\rm E}$: constants of prop:B-fd-exp) | 04:81-82 ($C_E,n_E$ of Thm select(b)) | same symbols, different constants | RELATED | fixed-design constants (A0b:130) vs random-design constants (04:81-82). A0g uses $C^\circ,n''$ for the random-design ones (A0g:154-157). |

#### 2C. Propositions A.1-A.5 (A0a) vs main results (04)

| # | A0a side (file:lines) | 04 side (file:lines) | what | verdict | note |
|---|---|---|---|---|---|
| 2.32 | thm:th-dist (Prop A.1), A0a:75-82; $n_0(M)$ text A0a:84-87 | thm:dist (Thm 1), 04:23-34 | density consistency | SPECIALISED | Prop A.1 = Theorem 1 without the size clause. Distinguishing clause: 04:28 `\Pi\{d_H(f,f^*)>\epsilon_n\ \text{ or }\ \abs S>\sz+C_1M\ \big|\ \Dn\}`, plus "$M_0\ge1$ and $C_1>0$" (04:24) and "The constant $C_1$ can be taken to depend on $(s,A,c_\psi,\bar\kappa)$ only" (04:31). A0a:79 has only $d_H(f,f^*)>\epsilon_n$. The $n_0(M)$ description is RESTATED at A0a:84-86 vs 04:31-33; A0a adds "ensures $n\ge3$ and $\sqrt n/\log n\ge M$". The size clause is added in appendix/A1_thm1.tex:6-12 ("The only change with respect to the bound of the core is that the size clause is kept in the event"). |
| 2.33 | thm:th-select (Prop A.2), A0a:108-127; rem:th-thresholds A0a:129-145 | thm:select (Thm 2), 04:60-92 | selection consistency | SPECIALISED | (a) is the same (A0a:113-118 vs 04:63-70). Differences: 04:71 adds "If $J_n=\emptyset$, then $\Pi(S\supseteq J_n\mid\Dn)=1$ on every data set with a defined posterior" (A0a:118 has only "vacuous if $J_n=\emptyset$"). In (b) the first two displays are identical (A0a:122-123 vs 04:75-80), but 04:81-85 adds "Moreover, there are $C_E$ and $n_E$ ... $\Es\{1-\Pin{\Sz}\}\le C_E r_n$ and $\Ps(\HPM=\MPM=\Sz)\ge1-2C_E r_n$", while A0a:125 says only "$\P^*(\HPM=\MPM=\Sz)\to1$". So Prop A.2 = Thm 2 without the expectation bound and the explicit-rate HPM/MPM clause. **extra**: the expectation form is proved separately as A0g:153-160 (prop:B-S-exp) and the $1-2C_E r_n$ step at appendix/A2_thm2.tex:792. A0a:110-111 ("$C_{\rm sel}(s,A)$ given in eq:B-csel and not sharp") vs 04:49-57 (eq:csel defined in main text): same constant, defined twice. |
| 2.34 | cor:th-fixed (Prop A.3), A0a:152-160 | cor:fixed (Cor 1), 04:108-113 | fixed effects | SPECIALISED | same hypotheses (A0a:153-154 vs 04:109-110). 04:110-112 puts "with $C_\beta:=\Csel(s,A)+1$ and $n_\beta\le n^*(\underline b,\varphi,A,s)$, the least $n\ge3$ with $(\Csel+1)\sqrt{(A+\frac12)\log n/n}\le\varphi\underline b$" inside the statement. A0a:154 says only "the conclusions of Proposition th-select(b) hold" and moves $C_\beta:=C_{\rm sel}+1$ and "a threshold that depends only on $(\underline b,\varphi,A,s)$" into the text after the proposition (A0a:157-160). The explicit $n^*$ is in the proof at A0g:143-146. Prop A.3 = Cor 1 without the explicit $C_\beta$ and $n^*$ in the statement. |
| 2.35 | thm:th-mis (Prop A.4), A0a:190-198, 200-203 | thm:mis (Thm 3), 04:133-147 | misspecification, fixed candidates | IDENTICAL | (i)-(iii) are the same, and "Here $f_0$ is defined as the Gaussian linear law that maximises the expected Gaussian log score ... uniquely by A8(a) ... $\Sz^{\mathcal C}=\emptyset$ is covered" is the same sentence (A0a:200-202 vs 04:141-143). 04 adds the inline gloss "A8(b), that is, $E(x_j^2\epsC^2)<\infty$" (04:138-139) and the explanation of "Assume A8(a)" (04:143-146), neither in A0a:190-198. A8(b) itself is stated at A0a:186-187. |
| 2.36 | cor:th-many (Prop A.5), A0a:213-233 | cor:many (Cor 2), 04:167-225 | many candidates, Gaussian residual | SPECIALISED | same hypotheses (A0a:214-217 vs 04:168-170). (i): A0a:219-220 says "The conclusion of Proposition th-dist holds ... with $f_0$ in place of $f^*$ and $s_{\mathcal C}$ in place of $s$", while 04:172-179 gives the explicit display eq:cor2i with the size clause `\abs S>\abs{\SzC}+C_1M`. Prop A.5(i) = Cor (i) without the size clause (inherited from Prop A.1). (ii): A0a:221-229 gives (a), (b) by pointer to Prop A.2(a),(b), while 04:185-224 writes them "in full": $J^{\Cc}_n$, $t_{n,\Cc}$ (04:162-163, 194), the expectation bound and the $\Ps(\HPM=\MPM=\SzC)\ge1-2C_Er_n$ clause (04:212-216), which A0a omits. A0a:231-232 ("Thresholds are as in Remark th-thresholds ...") vs 04:218-224 (same OP paragraph, "as in Theorem select"): RESTATED. |

### Counts
- List 1: 38 entries (1.1-1.23 between A0d and A0i or within them; 1.24-1.38 marked extra).
- List 2: 36 entries (2.1-2.18 setting and displays; 2.19-2.31 notation tables; 2.32-2.36 the five propositions). Extra pairs outside the two files are folded into the notes of rows 2.15, 2.16, 2.17, 2.18, 2.23 and 2.33.


## 11. Notes and ambiguities

- **Section citations are coarse.** "Section~\ref{sec:B-cited}" etc. are mapped to the section intro and its titled paragraphs, not to its lemmas. A reader who needs a specific paragraph should check the citing line (listed in §5 (a)).
- **Forward pointers inside items are followed.** E.g. `lem:B-D-exc` (A0f:71) points to "Step 1 of the proof of Proposition A.25", which puts `prop:B-D-explicit` in the Thm 1 closure; `lem:B-red` sits below the A8 setting paragraph (A0h:21-101), which cites `lem:B-F2` (A0h:97), which puts `lem:B-F2`, `lem:B-F1`, `lem:B-pop` on the Thm 1 side. §6 lists all such hinges.
- **Remark numbering.** `rem:th-floor` and `rem:th-thresholds` use the main `remark` counter and print as Remark 2 and Remark 3, the same numbers as main-text remarks (the A0 remarks `remarkA` print as Remark A.x).
- **Printed numbers** come from this build; any edit to A0*.tex renumbers. The CSV keys on labels.
- **Prose names inside the tex:** besides `\ref`, A4_cor2g_part1.tex:396 has a `\todo` naming "assembly of Thm D §6" ([D] source, not a §A.1 label); A3_thm3.tex:894 a `\todo` naming "Proposition SH, Appendix A.5" (COR3, not §A.1); A1_thm1.tex:120 a `\todo` naming "Appendix A.0" (= §A.1, the four items cited there are counted via their `\ref`s).
- **Named events.** $\mathcal E_0,\mathcal E_1,\mathcal E_2,\mathcal E^+_{\rm des}$ are defined in A0d:75-95 and `lem:B-des`; $\mathcal P_n$ (proof domain) in A0b:165-171; $\mathcal B_0$ in `rem:B-F2-event`; $m^\sharp_n$ in `def:B-msharp`. A2_thm2.tex and the main text use the same symbols with their own definitions (A2:231-262, 04:49-57), so symbol use is not counted as a citation.
- **Untitled blocks** were not followed for dependencies; most are commentary after an item, but A0d:67-73 ("Two further objects of a fixed design …") defines objects used with `def:B-fd`, and A0a:84-87 states how $n_0(M)$ is read in Prop A.1.

## 12. Cross-check against Team T1's ledger, T1's F3 item list and the Cor 2G E-ledger

Sources: (1) T1 ledger `Theory_work/Dept/short/t1/audit/U_usage.tsv` + `U_usage_ledger.md` at `05e44cd9` (declared final; the two files last changed in `3f8ce6df`), §12.1-12.5; (2) T1 `Theory_work/Dept/short/t1/audit/F3_items.tsv` at `05e44cd9` (judged ON-T1 / LATER / OFF per item), §12.6; (3) Cor 2G `Theory_work/Dept/short/c2g/w1/E_ledger.md` §3 at `237e3008`, §12.7; (4) hand-typed mentions without `\ref`, which neither \ref-based ledger sees, §12.8.

(1) is compared row by row with this map, by label for labelled items and by largest line overlap for prose units. Class names: the ledger's T1-only → T1-ONLY, T1+later → LATER-ALSO, later-only → LATER-ONLY, DEAD-CHAIN / UNREF / ROADMAP-ONLY → UNUSED. The two were built independently.

**Where they agree.**
- Direct `\ref` users: for every A0 label, the per-group occurrence counts (A1, A2, A3, A4, A5, A6, A7, main + B files) are equal in both: 0 disagreements.
- Both find that Thm 2 (`A2_thm2.tex`) cites no §A.1 label, so there is no T2-ONLY or JOINT material; that A6 and A7 cite nothing; that A3 cites only `lem:B-post`.
- Class: the two maps agree on 38 of 53 labelled items (equations and sections excluded; "Proof of" blocks are merged into their proposition in the ledger).

**Reason codes.** MAP-POSITIONAL = this map's rule "an item depends on the setting text above it in its subsection" decides it. MAP-SECTION-REF = this map follows "Section~\ref{…}" into the section's titled paragraphs; the ledger drops all section refs. LEDGER-FOLLOWS-PARAGRAPH = the ledger follows refs from a titled setting paragraph of A0a-A0e (here the paragraph that holds `eq:B-csel`, A0d:160-177) to lemmas and propositions, which this map records as `mention` and does not follow. LEDGER-PROSE = the ledger classes prose units only by the labels they contain. EXTENT = the units are cut differently. Neither rule is "right": they are the judged edges §6 lists.

### 12.1 Class disagreements, labelled items (15)

| label | printed | map (RAW) | ledger (consumers) | reason |
|---|---|---|---|---|
| `thm:th-select` | Proposition A.2 | UNUSED (LATER-ALSO) | later-only (A4) | LEDGER-FOLLOWS-PARAGRAPH: ledger: A0d:176 in the paragraph of `eq:B-csel` (reached from `lem:B-floor`, Cor 2G) cites `thm:th-select`. Map: that ref is a `mention`, and refs to Props A.1-A.5 from outside their proofs are `backref` → UNUSED (RAW: LATER-ALSO). |
| `tab:B-not-1` | Table 9 | LATER-ALSO (LATER-ALSO) | UNREF (-) | MAP-SECTION-REF: map: refs to "Section~\ref{sec:B-notation}" (e.g. A0f:49) reach the "Notation." paragraph, which cites the tables (A0b:5, range Tables 9–12). Ledger drops all 208 section-label refs (NAV) and puts the tables inside its prose unit A0b:5-143 → UNREF. |
| `tab:B-not-2` | Table 10 | LATER-ALSO (LATER-ALSO) | UNREF (-) | MAP-SECTION-REF: map: refs to "Section~\ref{sec:B-notation}" (e.g. A0f:49) reach the "Notation." paragraph, which cites the tables (A0b:5, range Tables 9–12). Ledger drops all 208 section-label refs (NAV) and puts the tables inside its prose unit A0b:5-143 → UNREF. |
| `tab:B-not-3` | Table 11 | LATER-ALSO (LATER-ALSO) | UNREF (-) | MAP-SECTION-REF: map: refs to "Section~\ref{sec:B-notation}" (e.g. A0f:49) reach the "Notation." paragraph, which cites the tables (A0b:5, range Tables 9–12). Ledger drops all 208 section-label refs (NAV) and puts the tables inside its prose unit A0b:5-143 → UNREF. |
| `tab:B-not-4` | Table 12 | LATER-ALSO (LATER-ALSO) | UNREF (-) | MAP-SECTION-REF: map: refs to "Section~\ref{sec:B-notation}" (e.g. A0f:49) reach the "Notation." paragraph, which cites the tables (A0b:5, range Tables 9–12). Ledger drops all 208 section-label refs (NAV) and puts the tables inside its prose unit A0b:5-143 → UNREF. |
| `prop:B-fd` | Proposition A.16 | UNUSED (LATER-ALSO) | later-only (A4) | LEDGER-FOLLOWS-PARAGRAPH: ledger: via A0d:173 (same paragraph) and the proof of `thm:th-select` (A0g:103). Map: both edges sit behind the `mention`/`backref` rules → UNUSED. |
| `rem:B-csel` | Remark A.22 | UNUSED (LATER-ALSO) | later-only (A4) | LEDGER-FOLLOWS-PARAGRAPH: ledger: cited at A0d:175 in the paragraph of `eq:B-csel`. Map: `mention` → UNUSED. |
| `lem:B-unif` | Lemma A.23 | UNUSED (LATER-ALSO) | later-only (A4) | LEDGER-FOLLOWS-PARAGRAPH: ledger: cited by the proof of `thm:th-select` (A0g:76, 77, 91, 107), which its Cor 2G chain reaches. Map: that proof is unreached → UNUSED. |
| `prop:B-D-explicit` | Proposition A.25 | T1-ONLY (LATER-ALSO) | DEAD-CHAIN (-) | EXTENT: map counts the "Setting of the next lemma" paragraph A0f:65-80 as part of `lem:B-D-exc`; it contains the forward pointer A0f:71 "Step~1 of the proof of Proposition~\ref{prop:B-D-explicit}". Ledger keeps A0f:65-80 as a separate prose unit (outside its closure), so nothing used cites `prop:B-D-explicit` → DEAD-CHAIN. |
| `lem:B-pop` | Lemma A.28 | LATER-ALSO (LATER-ALSO) | later-only (A5) | MAP-POSITIONAL: same chain (`lem:B-F2` cites `lem:B-pop` at A0h:210) adds T1 to Cor 3's direct use (A5_cor3.tex:21, 32). Ledger: later-only (A5). |
| `lem:B-F1` | Lemma A.29 | LATER-ALSO (LATER-ALSO) | DEAD-CHAIN (-) | MAP-POSITIONAL: map follows `lem:B-red` → A8 setting paragraph A0h:21-101 (positional rule) → `lem:B-F2` (cited at A0h:97) → `lem:B-F1` (A0h:195). Ledger has no positional edge; its only users are the Prop A.4 proofs (dead) → DEAD-CHAIN. |
| `lem:B-F2` | Lemma A.30 | LATER-ALSO (LATER-ALSO) | DEAD-CHAIN (-) | MAP-POSITIONAL: as for `lem:B-F1`; the deciding sentence is A0h:97 ("By Lemma~\ref{lem:B-F2}(a), almost surely only finitely many $n$ …") inside the A8 setting paragraph above `lem:B-red`. |
| `lem:B-aux-mix` | Lemma A.44 | T1-ONLY (LATER-ALSO) | T1+later (A1core,A4) | LEDGER-FOLLOWS-PARAGRAPH: same Cor 2G chain as `lem:B-aux-core` (then `lem:B-aux-core` → `lem:B-aux-mix`). |
| `lem:B-aux-core` | Lemma A.45 | T1-ONLY (LATER-ALSO) | T1+later (A1core,A4) | LEDGER-FOLLOWS-PARAGRAPH: ledger reaches it from Cor 2G: `lem:B-floor` (A0e:202) → `eq:B-csel` → its paragraph "Fixed-design selection." A0d:160-177 → `thm:th-select` (A0d:176) → proof A0g → `prop:B-fd` (A0g:103) → `lem:B-aux-fd` → `lem:B-aux-core` (A0i:1004). The map does not follow refs to lemmas/propositions from titled paragraphs of A0a-A0e (rule `mention`), so Cor 2G stops at A0d:160-177 → T1-ONLY. |
| `lem:B-aux-fd` | Lemma A.47 | UNUSED (LATER-ALSO) | later-only (A4) | LEDGER-FOLLOWS-PARAGRAPH: ledger: via `prop:B-fd`'s proof (A0i:1067). Map: unreached → UNUSED. |

Net effect on the split: the ledger moves `lem:B-aux-core` and `lem:B-aux-mix` (≈4.8 pp) from T1-ONLY to "shared with Cor 2G", and puts the selection chain (`thm:th-select` + proof, `prop:B-fd`, `lem:B-unif`, `rem:B-csel`, `lem:B-aux-fd`; ≈9 pp) under Cor 2G instead of UNUSED. This map puts `lem:B-F1`, `lem:B-F2`, `lem:B-pop` and `prop:B-D-explicit` on the Thm 1 side, where the ledger has them dead or later-only. Each case turns on one sentence: A0d:173-176 (ledger) or A0h:97 and A0f:71 (map).

### 12.2 Direct-user disagreements (0)

None: every A0 label has the same number of `\ref`/`\eqref` occurrences from each consumer group in both.

### 12.3 Prose units with different classes (30)

| map unit | lines | map class (RAW) | ledger unit | ledger class | reason |
|---|---|---|---|---|---|
| `INTRO:app:prelim` | A0:19-45 | LATER-ONLY | — | — | not in the ledger (A0_preliminaries is outside its file set) |
| `INTRO:sec:theory-setting` | A0a:7-31 | LATER-ALSO | U001 A0a:7-32 | DEAD-CHAIN | LEDGER-PROSE: ledger classes prose units only by `\ref`s to labels they contain (none here); it counts this unit as Thm 1 "background" (its §2), outside the classes. Map reaches it through section refs / the positional rule. |
| `INTRO:sec:theory-selection` | A0a:89-99 | LATER-ALSO | U007 A0a:89-100 | UNREF | LEDGER-PROSE: ledger classes prose units only by `\ref`s to labels they contain; map reaches it through a section ref or the positional rule (setting text above an item that is reached). |
| `U:A0a_setting:59-67` | A0a:59-67 | LATER-ALSO | U003 A0a:59-68 | UNREF | LEDGER-PROSE: ledger classes prose units only by `\ref`s to labels they contain (none here); it counts this unit as Thm 1 "background" (its §2), outside the classes. Map reaches it through section refs / the positional rule. |
| `U:A0a_setting:69-71` | A0a:69-71 | LATER-ALSO | U004 A0a:69-72 | UNREF | LEDGER-PROSE: ledger classes prose units only by `\ref`s to labels they contain (none here); it counts this unit as Thm 1 "background" (its §2), outside the classes. Map reaches it through section refs / the positional rule. |
| `INTRO:sec:B-notation` | A0b:3-3 | LATER-ALSO | U016 A0b:3-4 | ROADMAP-ONLY | LEDGER-PROSE: ledger classes prose units only by `\ref`s to labels they contain (none here); it counts this unit as Thm 1 "background" (its §2), outside the classes. Map reaches it through section refs / the positional rule. |
| `U:A0b_notation:5-16` | A0b:5-16 | LATER-ALSO | U017 A0b:5-143 | UNREF | LEDGER-PROSE: ledger classes prose units only by `\ref`s to labels they contain (none here); it counts this unit as Thm 1 "background" (its §2), outside the classes. Map reaches it through section refs / the positional rule. |
| `U:A0b_notation:144-163` | A0b:144-163 | LATER-ALSO | U018 A0b:144-164 | UNREF | LEDGER-PROSE: ledger classes prose units only by `\ref`s to labels they contain (none here); it counts this unit as Thm 1 "background" (its §2), outside the classes. Map reaches it through section refs / the positional rule. |
| `U:A0b_notation:165-171` | A0b:165-171 | LATER-ALSO | U019 A0b:165-172 | UNREF | LEDGER-PROSE: ledger classes prose units only by `\ref`s to labels they contain (none here); it counts this unit as Thm 1 "background" (its §2), outside the classes. Map reaches it through section refs / the positional rule. |
| `U:A0b_notation:173-177` | A0b:173-177 | LATER-ALSO | U020 A0b:173-177 | UNREF | LEDGER-PROSE: ledger classes prose units only by `\ref`s to labels they contain (none here); it counts this unit as Thm 1 "background" (its §2), outside the classes. Map reaches it through section refs / the positional rule. |
| `INTRO:sec:B-tools` | A0c:3-5 | LATER-ALSO | U022 A0c:3-6 | ROADMAP-ONLY | LEDGER-PROSE: ledger classes prose units only by `\ref`s to labels they contain; map reaches it through a section ref or the positional rule (setting text above an item that is reached). |
| `INTRO:sec:B-cited` | A0d:3-16 | LATER-ALSO | U031 A0d:3-17 | ROADMAP-ONLY | LEDGER-PROSE: ledger classes prose units only by `\ref`s to labels they contain; map reaches it through a section ref or the positional rule (setting text above an item that is reached). |
| `U:A0d_cited:18-24` | A0d:18-24 | LATER-ALSO | U032 A0d:18-25 | UNREF | LEDGER-PROSE: ledger classes prose units only by `\ref`s to labels they contain; map reaches it through a section ref or the positional rule (setting text above an item that is reached). |
| `U:A0d_cited:75-95` | A0d:75-95 | LATER-ALSO | U036 A0d:75-96 | UNREF | LEDGER-PROSE: ledger classes prose units only by `\ref`s to labels they contain; map reaches it through a section ref or the positional rule (setting text above an item that is reached). |
| `U:A0d_cited:123-128` | A0d:123-128 | LATER-ALSO | U038 A0d:123-129 | UNREF | LEDGER-PROSE: ledger classes prose units only by `\ref`s to labels they contain; map reaches it through a section ref or the positional rule (setting text above an item that is reached). |
| `U:A0d_cited:160-176` | A0d:160-176 | LATER-ALSO | U040 A0d:160-177 | later-only | LEDGER-FOLLOWS-PARAGRAPH: same as `thm:th-select` (ledger: later-only via Cor 2G; map: also reached by T1 through "Section~\ref{sec:B-cited}", A0f:65). |
| `INTRO:sec:B-design` | A0e:3-16 | LATER-ALSO | U045 A0e:3-17 | ROADMAP-ONLY | LEDGER-PROSE: ledger classes prose units only by `\ref`s to labels they contain; map reaches it through a section ref or the positional rule (setting text above an item that is reached). |
| `U:A0e_design:260-273` | A0e:260-273 | LATER-ALSO | U051 A0e:260-274 | UNREF | LEDGER-PROSE: ledger classes prose units only by `\ref`s to labels they contain; map reaches it through a section ref or the positional rule (setting text above an item that is reached). |
| `INTRO:sec:B-proof-D` | A0f:3-9 | T1-ONLY (LATER-ALSO) | U054 A0f:3-10 | ROADMAP-ONLY | MAP-POSITIONAL: map: setting text of A0f above `lem:B-D-exc` (cited by A1_thm1) → T1-ONLY. Ledger: prose unit of the proof of Prop A.1, which nothing uses. |
| `U:A0f_proof_D:11-26` | A0f:11-26 | T1-ONLY (LATER-ALSO) | U055 A0f:11-27 | UNREF | MAP-POSITIONAL: map: setting text of A0f above `lem:B-D-exc` (cited by A1_thm1) → T1-ONLY. Ledger: prose unit of the proof of Prop A.1, which nothing uses. |
| `U:A0f_proof_D:28-45` | A0f:28-45 | T1-ONLY (LATER-ALSO) | U056 A0f:28-46 | DEAD-CHAIN | MAP-POSITIONAL: map: setting text of A0f above `lem:B-D-exc` (cited by A1_thm1) → T1-ONLY. Ledger: prose unit of the proof of Prop A.1, which nothing uses. |
| `U:A0f_proof_D:47-63` | A0f:47-63 | T1-ONLY (LATER-ALSO) | U057 A0f:47-64 | UNREF | MAP-POSITIONAL: map: setting text of A0f above `lem:B-D-exc` (cited by A1_thm1) → T1-ONLY. Ledger: prose unit of the proof of Prop A.1, which nothing uses. |
| `INTRO:sec:B-proof-M` | A0h:3-19 | LATER-ALSO | U068 A0h:3-20 | ROADMAP-ONLY | LEDGER-PROSE: ledger classes prose units only by `\ref`s to labels they contain; map reaches it through a section ref or the positional rule (setting text above an item that is reached). |
| `U:A0h_proof_M:21-101` | A0h:21-101 | LATER-ALSO | U069 A0h:21-101 | DEAD-CHAIN | MAP-POSITIONAL: map: setting paragraph above `lem:B-red` (cited by A1_thm1 and A5) → LATER-ALSO. Ledger: used only by the dead Prop A.4/A.5 proofs → DEAD-CHAIN. |
| `U:A0h_proof_M:175-176` | A0h:175-176 | LATER-ALSO | U071 A0h:149-177 | DEAD-CHAIN | EXTENT: untitled commentary inside the ledger's unit of its host; class follows the host (see the host's row). |
| `INTRO:sec:B-cited-proofs` | A0i:3-10 | LATER-ALSO | U082 A0i:3-11 | ROADMAP-ONLY | LEDGER-PROSE: ledger classes prose units only by `\ref`s to labels they contain; map reaches it through a section ref or the positional rule (setting text above an item that is reached). |
| `U:A0i_cited_proofs:402-406` | A0i:402-406 | T1-ONLY (LATER-ALSO) | U091 A0i:402-407 | UNREF | LEDGER-PROSE: heading paragraph of the `prop:B-contract` proof group (no label); map attaches it to `prop:B-contract` (T1-ONLY). |
| `U:A0i_cited_proofs:408-440` | A0i:408-440 | T1-ONLY (LATER-ALSO) | U092 A0i:408-441 | T1+later | LEDGER-FOLLOWS-PARAGRAPH: holds `eq:B-aux-CX`; ledger adds Cor 2G through `lem:B-aux-core` (chain above). Map: T1-ONLY. |
| `U:A0i_cited_proofs:821-839` | A0i:821-839 | UNUSED (LATER-ALSO) | U096 A0i:821-840 | later-only | LEDGER-FOLLOWS-PARAGRAPH: A0i paragraphs of the `prop:B-fd` proof group; reached in the ledger through the Cor 2G chain above; unreached in the map. |
| `U:A0i_cited_proofs:841-860` | A0i:841-860 | UNUSED (LATER-ALSO) | U097 A0i:841-861 | later-only | LEDGER-FOLLOWS-PARAGRAPH: A0i paragraphs of the `prop:B-fd` proof group; reached in the ledger through the Cor 2G chain above; unreached in the map. |

### 12.4 Line-range differences, labelled items (51)

Codes: E1 the ledger counts one trailing blank/comment line; E2 the ledger joins the proof that sits in another file (or stray lines) to the statement, the map keeps a separate `PF:` row; E3 the map includes the "Setting of the next lemma." (or "Explicit form.", "A signal below the threshold.", "Expected posterior loss …") paragraph before the item; E4 the ledger includes the commentary after the item, which the map lists as an untitled block (§7); E5 tables. Sizes in this map's §4 are therefore not comparable one to one with the ledger's.

| label | file | map lines | ledger segments | map n | ledger n | why |
|---|---|---|---|---|---|---|
| `thm:th-dist` | A0a | 75-82 | A0a:75-88 | 8 | 14 | E4 ledger includes the text after the item l.83-88 (map: separate untitled block) |
| `rem:th-floor` | A0a | 101-106 | A0a:101-107 | 6 | 7 | E1 ledger counts the trailing blank/comment line |
| `thm:th-select` | A0a | 108-127 | A0a:108-128;A0g:16-136 | 20 | 142 | E2 ledger adds the remote proof/pieces (A0g:16-136); the map keeps them as separate `PF:` rows; E1 ledger counts the trailing blank/comment line |
| `rem:th-thresholds` | A0a | 129-145 | A0a:129-151 | 17 | 23 | E4 ledger includes the text after the item l.146-151 (map: separate untitled block) |
| `cor:th-fixed` | A0a | 152-155 | A0a:152-161;A0g:138-147 | 4 | 20 | E2 ledger adds the remote proof/pieces (A0g:138-147); the map keeps them as separate `PF:` rows; E4 ledger includes the text after the item l.156-161 (map: separate untitled block) |
| `thm:th-mis` | A0a | 190-198 | A0a:190-212;A0h:261-298;A0h:300-398;A0h:412-477 | 9 | 226 | E2 ledger adds the remote proof/pieces (A0h:261-298;A0h:300-398;A0h:412-477); the map keeps them as separate `PF:` rows; E4 ledger includes the text after the item l.199-212 (map: separate untitled block) |
| `cor:th-many` | A0a | 213-233 | A0a:213-245;A0h:538-560 | 21 | 56 | E2 ledger adds the remote proof/pieces (A0h:538-560); the map keeps them as separate `PF:` rows; E4 ledger includes the text after the item l.234-245 (map: separate untitled block) |
| `tab:B-not-1` | A0b | 18-55 | A0b:5-143 | 38 | 139 | E5 ledger has no table units; the tables sit inside its prose unit A0b:5-143; E4 ledger includes the text after the item l.56-143 (map: separate untitled block) |
| `tab:B-not-2` | A0b | 57-77 | A0b:5-143 | 21 | 139 | E5 ledger has no table units; the tables sit inside its prose unit A0b:5-143; E4 ledger includes the text after the item l.78-143 (map: separate untitled block) |
| `tab:B-not-3` | A0b | 79-106 | A0b:5-143 | 28 | 139 | E5 ledger has no table units; the tables sit inside its prose unit A0b:5-143; E4 ledger includes the text after the item l.107-143 (map: separate untitled block) |
| `tab:B-not-4` | A0b | 108-142 | A0b:5-143 | 35 | 139 | E5 ledger has no table units; the tables sit inside its prose unit A0b:5-143; E1 ledger counts the trailing blank/comment line |
| `lem:B-post` | A0c | 7-31 | A0c:7-34 | 25 | 28 | E4 ledger includes the text after the item l.32-34 (map: separate untitled block) |
| `lem:B-score` | A0c | 35-126 | A0c:48-127 | 92 | 80 | E3 map includes the preceding setting paragraph l.35-47; E1 ledger counts the trailing blank/comment line |
| `lem:B-scale` | A0c | 128-205 | A0c:141-212 | 78 | 72 | E3 map includes the preceding setting paragraph l.128-140; E4 ledger includes the text after the item l.206-212 (map: separate untitled block) |
| `lem:B-hell` | A0c | 213-287 | A0c:213-291 | 75 | 79 | E4 ledger includes the text after the item l.288-291 (map: separate untitled block) |
| `lem:B-window` | A0c | 292-312 | A0c:292-315 | 21 | 24 | E4 ledger includes the text after the item l.313-315 (map: separate untitled block) |
| `def:B-msharp` | A0d | 26-36 | A0d:26-40 | 11 | 15 | E4 ledger includes the text after the item l.37-40 (map: separate untitled block) |
| `prop:B-cutoff` | A0d | 41-46 | A0d:41-47;A0i:190-201 | 6 | 19 | E2 ledger adds the remote proof/pieces (A0i:190-201); the map keeps them as separate `PF:` rows; E1 ledger counts the trailing blank/comment line |
| `def:B-fd` | A0d | 48-65 | A0d:48-74 | 18 | 27 | E4 ledger includes the text after the item l.66-74 (map: separate untitled block) |
| `prop:B-conc` | A0d | 97-121 | A0d:97-122;A0i:203-400 | 25 | 224 | E2 ledger adds the remote proof/pieces (A0i:203-400); the map keeps them as separate `PF:` rows; E1 ledger counts the trailing blank/comment line |
| `prop:B-contract` | A0d | 130-154 | A0d:130-159;A0i:732-813 | 25 | 112 | E2 ledger adds the remote proof/pieces (A0i:732-813); the map keeps them as separate `PF:` rows; E4 ledger includes the text after the item l.155-159 (map: separate untitled block) |
| `prop:B-fd` | A0d | 178-190 | A0d:178-191;A0i:1066-1079 | 13 | 28 | E2 ledger adds the remote proof/pieces (A0i:1066-1079); the map keeps them as separate `PF:` rows; E1 ledger counts the trailing blank/comment line |
| `prop:B-fd-exp` | A0d | 192-200 | A0d:192-204;A0i:1081-1085 | 9 | 18 | E2 ledger adds the remote proof/pieces (A0i:1081-1085); the map keeps them as separate `PF:` rows; E4 ledger includes the text after the item l.201-204 (map: separate untitled block) |
| `prop:B-lb` | A0d | 205-207 | A0d:205-209;A0i:1087-1109 | 3 | 28 | E2 ledger adds the remote proof/pieces (A0i:1087-1109); the map keeps them as separate `PF:` rows; E4 ledger includes the text after the item l.208-209 (map: separate untitled block) |
| `lem:B-des` | A0e | 18-80 | A0e:18-89 | 63 | 72 | E4 ledger includes the text after the item l.81-89 (map: separate untitled block) |
| `lem:B-floor` | A0e | 90-212 | A0e:102-213 | 123 | 112 | E3 map includes the preceding setting paragraph l.90-101; E1 ledger counts the trailing blank/comment line |
| `rem:B-floor-scope` | A0e | 214-220 | A0e:214-221 | 7 | 8 | E1 ledger counts the trailing blank/comment line |
| `rem:B-csel` | A0e | 222-258 | A0e:222-259 | 37 | 38 | E1 ledger counts the trailing blank/comment line |
| `lem:B-D-exc` | A0f | 65-129 | A0f:81-130 | 65 | 50 | E3 map includes the preceding setting paragraph l.65-80; E1 ledger counts the trailing blank/comment line |
| `prop:B-D-explicit` | A0f | 131-207 | A0f:133-208 | 77 | 76 | E3 map includes the preceding setting paragraph l.131-132; E1 ledger counts the trailing blank/comment line |
| `prop:B-S-exp` | A0g | 149-191 | A0g:153-191 | 43 | 39 | E3 map includes the preceding setting paragraph l.149-152 |
| `lem:B-pop` | A0h | 102-147 | A0h:102-148 | 46 | 47 | E1 ledger counts the trailing blank/comment line |
| `lem:B-F1` | A0h | 149-173 | A0h:149-177 | 25 | 29 | E4 ledger includes the text after the item l.174-177 (map: separate untitled block) |
| `lem:B-F2` | A0h | 178-223 | A0h:178-224 | 46 | 47 | E1 ledger counts the trailing blank/comment line |
| `rem:B-F2-event` | A0h | 225-229 | A0h:225-230 | 5 | 6 | E1 ledger counts the trailing blank/comment line |
| `lem:B-lil` | A0h | 231-252 | A0h:231-253 | 22 | 23 | E1 ledger counts the trailing blank/comment line |
| `rem:B-lil-raw` | A0h | 254-259 | A0h:254-260;A0h:299-299;A0h:399-399 | 6 | 9 | E2 ledger adds the remote proof/pieces (A0h:299-299;A0h:399-399); the map keeps them as separate `PF:` rows; E1 ledger counts the trailing blank/comment line |
| `rem:B-F2-all` | A0h | 400-410 | A0h:400-411;A0h:478-478 | 11 | 13 | E2 ledger adds the remote proof/pieces (A0h:478-478); the map keeps them as separate `PF:` rows; E1 ledger counts the trailing blank/comment line |
| `rem:B-M-moment` | A0h | 479-484 | A0h:479-485 | 6 | 7 | E1 ledger counts the trailing blank/comment line |
| `lem:B-red` | A0h | 486-536 | A0h:486-537;A0h:561-561 | 51 | 53 | E2 ledger adds the remote proof/pieces (A0h:561-561); the map keeps them as separate `PF:` rows; E1 ledger counts the trailing blank/comment line |
| `lem:B-aux-below` | A0h | 562-643 | A0h:567-643 | 82 | 77 | E3 map includes the preceding setting paragraph l.562-566 |
| `lem:B-aux-subg` | A0i | 18-47 | A0i:18-48 | 30 | 31 | E1 ledger counts the trailing blank/comment line |
| `lem:B-aux-det` | A0i | 49-85 | A0i:49-86 | 37 | 38 | E1 ledger counts the trailing blank/comment line |
| `lem:B-aux-chi` | A0i | 87-101 | A0i:87-102 | 15 | 16 | E1 ledger counts the trailing blank/comment line |
| `lem:B-aux-prior` | A0i | 103-120 | A0i:103-121 | 18 | 19 | E1 ledger counts the trailing blank/comment line |
| `lem:B-aux-tail` | A0i | 122-139 | A0i:122-140 | 18 | 19 | E1 ledger counts the trailing blank/comment line |
| `lem:B-aux-ridge` | A0i | 141-160 | A0i:141-161 | 20 | 21 | E1 ledger counts the trailing blank/comment line |
| `lem:B-aux-mix` | A0i | 162-188 | A0i:162-189;A0i:202-202;A0i:401-401 | 27 | 30 | E2 ledger adds the remote proof/pieces (A0i:202-202;A0i:401-401); the map keeps them as separate `PF:` rows; E1 ledger counts the trailing blank/comment line |
| `lem:B-aux-core` | A0i | 442-682 | A0i:442-683 | 241 | 242 | E1 ledger counts the trailing blank/comment line |
| `lem:B-aux-transfer` | A0i | 684-730 | A0i:684-731;A0i:814-814 | 47 | 49 | E2 ledger adds the remote proof/pieces (A0i:814-814); the map keeps them as separate `PF:` rows; E1 ledger counts the trailing blank/comment line |
| `lem:B-aux-fd` | A0i | 862-1064 | A0i:862-1065;A0i:1080-1080;A0i:1086-1086 | 203 | 206 | E2 ledger adds the remote proof/pieces (A0i:1080-1080;A0i:1086-1086); the map keeps them as separate `PF:` rows; E1 ledger counts the trailing blank/comment line |

### 12.5 Ledger content this map does not cover

The ledger also has: §A.2 (`A1_thm1.tex`) per unit, a THM1.md section ledger, who cites the Theorem 1 statements, and the Lean import closures with per-declaration zero-reference candidates (Theorem 1 closure 65 files / 17694 lines, 13830 shared with Theorem 2). This map's Lean column instead matches docstring/comment names to paper items (§5, §8); the two Lean views do not conflict: the ledger also finds no Lean declaration named after `lem:B-D-exc` or `lem:B-red`, and both note that `ThmD`/`ThmS` carry the old labels.

### 12.6 T1 `F3_items.tsv` (judged path labels) vs this map (25 disagreements on the main unit, 3 minor-only, of 79 A0 items)

F3 is a judged reading by Team T1 (ON-T1 = needed by the Theorem 1 proof, LATER = needed only by later results, OFF = not needed, with a kind of cut), not a citation graph. Comparison: ON-T1 ↔ this map's T1-ONLY or LATER-ALSO (reached from A1_thm1); LATER ↔ not reached from A1_thm1 but reached from a later result. Each F3 row is compared with the map unit that covers most of its lines ("main"); other map units inside the row whose T1 status differs are listed as "minor". Every ON-T1 row of F3 is also T1-reached in this map: the disagreements are all of one kind, F3 OFF/LATER where the `\ref` graph reaches the text from Thm 1.

| F3 lines | item | F3 | map, main unit | minor units that differ | reason |
|---|---|---|---|---|---|
| A0a:1-13 | opening: five auxiliary propositions announced | OFF | `INTRO:sec:theory-setting`=LATER-ALSO | — | JUDGED vs GRAPH: F3 OFF (TANGENT: roadmap); the map's `\ref` graph reaches it: `lem:B-red > sec:theory-setting > INTRO:sec:theory-setting`. |
| A0a:14-31 | data, truth, standardised effects (eq:th-truth, eq:th-beff) | OFF | `INTRO:sec:theory-setting`=LATER-ALSO | — | JUDGED vs GRAPH: F3 OFF (DUPLICATE: setting is that of Section 2; A.2 says statements are not reprinted); the map's `\ref` graph reaches it: `lem:B-red > sec:theory-setting > INTRO:sec:theory-setting`. |
| A0a:32-57 | posterior, summaries, fitted density, d_H, rates (eq:th-dens | OFF | `U:A0a_setting:33-57`=LATER-ALSO | — | JUDGED vs GRAPH: F3 OFF (DUPLICATE: restates Section 2); the map's `\ref` graph reaches it: `lem:B-red > sec:theory-setting > U:A0a_setting:33-57`. |
| A0a:58-67 | sparse sets and thresholds | OFF | `U:A0a_setting:59-67`=LATER-ALSO | — | JUDGED vs GRAPH: F3 OFF (DUPLICATE: same convention stated three times); the map's `\ref` graph reaches it: `lem:B-red > sec:theory-setting > U:A0a_setting:59-67`. |
| A0a:68-72 | exceptional data sets | OFF | `U:A0a_setting:69-71`=LATER-ALSO | — | JUDGED vs GRAPH: F3 OFF (DUPLICATE: restated); the map's `\ref` graph reaches it: `lem:B-red > sec:theory-setting > U:A0a_setting:69-71`. |
| A0a:89-160 | j_0, rem:th-floor, Prop thm:th-select, rem:th-thresholds, lo | OFF (T2 duplicate) | `thm:th-select`=UNUSED | `INTRO:sec:theory-selection`=LATER-ALSO; `rem:th-thresholds`=LATER-ALSO; `U:A0a_setting:147-150`=LATER-ALSO | agree on the main unit; minor units differ (listed). |
| A0a:161-203 | pseudo-true objects, A8, Prop thm:th-mis | OFF | `INTRO:sec:theory-mis`=LATER-ALSO | — | JUDGED vs GRAPH: F3 OFF (DUPLICATE: old statement of Theorem 3); the map's `\ref` graph reaches it: `lem:B-red > eq:th-pseudo > INTRO:sec:theory-mis`. |
| A0b:17-142 | notation tables 1-4 | OFF | `tab:B-not-1`=LATER-ALSO | `tab:B-not-2`=LATER-ALSO; `tab:B-not-3`=LATER-ALSO; `tab:B-not-4`=LATER-ALSO | JUDGED vs GRAPH: F3 OFF (TANGENT: index of symbols, about 60% of them of the old propositions; no mathematical content); the map's `\ref` graph reaches it: `lem:B-D-exc > U:A0f_proof_D:47-63 > sec:B-notation > U:A0b_notation:5-16 > tab:B-not-1`. |
| A0b:172-177 | thresholds | OFF | `U:A0b_notation:173-177`=LATER-ALSO | — | JUDGED vs GRAPH: F3 OFF (DUPLICATE: third statement of the n_c convention); the map's `\ref` graph reaches it: `lem:B-D-exc > U:A0f_proof_D:47-63 > sec:B-notation > U:A0b_notation:173-177`. |
| A0c:1-34 | lem:B-post (posterior summaries) + proof | LATER | `lem:B-post`=LATER-ONLY | `INTRO:sec:B-tools`=LATER-ALSO | agree on the main unit; minor units differ (listed). |
| A0d:1-17 | intro: how the results are used | OFF | `INTRO:sec:B-cited`=LATER-ALSO | — | JUDGED vs GRAPH: F3 OFF (TANGENT: roadmap for the old propositions); the map's `\ref` graph reaches it: `def:B-fd > INTRO:sec:B-cited`. |
| A0d:26-47 | def:B-msharp, prop:B-cutoff | OFF (T2 duplicate) | `def:B-msharp`=LATER-ALSO | `U:A0d_cited:38-39`=LATER-ALSO | CITED-BY-T1: A1_thm1.tex `\ref`s it (A1_thm1.tex:306); F3 judges it off the Theorem 1 path (-: cutoff m-sharp of the selection proof). |
| A0d:160-209 | C_sel constants, prop:B-fd, prop:B-fd-exp, prop:B-lb | OFF (T2 duplicate) | `U:A0d_cited:160-176`=LATER-ALSO | — | JUDGED vs GRAPH: F3 OFF (T2 duplicate) (-: fixed-design selection of old Thm 2); the map's `\ref` graph reaches it: `lem:B-D-exc > sec:B-cited > U:A0d_cited:160-176`. |
| A0e:260-288 | classes of fixed designs, lem:B-unif | OFF (T2 duplicate) | `U:A0e_design:260-273`=LATER-ALSO | — | JUDGED vs GRAPH: F3 OFF (T2 duplicate) (-: uniform transfer of old Thm 2); the map's `\ref` graph reaches it: `def:B-fd > INTRO:sec:B-cited > sec:B-design > U:A0e_design:260-273`. |
| A0f:1-10 | intro of the proof of Prop thm:th-dist | OFF | `INTRO:sec:B-proof-D`=T1-ONLY | — | JUDGED vs GRAPH: F3 OFF (DUPLICATE: assembly re-run in A.2); the map's `\ref` graph reaches it: `lem:B-D-exc > INTRO:sec:B-proof-D`. |
| A0f:11-27 | reading conventions (R-a)-(R-d) | OFF | `U:A0f_proof_D:11-26`=T1-ONLY | — | JUDGED vs GRAPH: F3 OFF (DUPLICATE: interface conventions for prop:B-contract; A.2 does not use them); the map's `\ref` graph reaches it: `lem:B-D-exc > U:A0f_proof_D:11-26`. |
| A0f:28-46 | constants | OFF | `U:A0f_proof_D:28-45`=T1-ONLY | — | JUDGED vs GRAPH: F3 OFF (DUPLICATE: same constants defined twice); the map's `\ref` graph reaches it: `lem:B-D-exc > U:A0f_proof_D:28-45`. |
| A0f:47-64 | exceptional data sets | OFF | `U:A0f_proof_D:47-63`=T1-ONLY | — | JUDGED vs GRAPH: F3 OFF (DUPLICATE: re-run in A.2); the map's `\ref` graph reaches it: `lem:B-D-exc > U:A0f_proof_D:47-63`. |
| A0f:65-80 | setting of lem:B-D-exc | OFF | `lem:B-D-exc`=T1-ONLY | — | CITED-BY-T1: A1_thm1.tex `\ref`s it (A1_thm1.tex:34, A1_thm1.tex:107, A1_thm1.tex:128, A1_thm1.tex:141, A1_thm1.tex:160, A1_thm1.tex:290); F3 judges it off the Theorem 1 path (DUPLICATE: re-run in A.2). |
| A0f:131-208 | prop:B-D-explicit + proof (Steps 0-5) | OFF | `prop:B-D-explicit`=T1-ONLY | — | JUDGED vs GRAPH: F3 OFF (DUPLICATE: the assembly, proved a first time); the map's `\ref` graph reaches it: `lem:B-D-exc > prop:B-D-explicit`. |
| A0h:1-20 | intro | OFF | `INTRO:sec:B-proof-M`=LATER-ALSO | — | JUDGED vs GRAPH: F3 OFF (DUPLICATE: old proof of Thm 3 / Cor 2; A.4 is self-contained); the map's `\ref` graph reaches it: `lem:B-red > INTRO:sec:B-proof-M`. |
| A0h:21-101 | setting and notation under A8 | OFF | `U:A0h_proof_M:21-101`=LATER-ALSO | — | JUDGED vs GRAPH: F3 OFF (DUPLICATE: old proof of Thm 3); the map's `\ref` graph reaches it: `lem:B-red > U:A0h_proof_M:21-101`. |
| A0h:102-148 | lem:B-pop | LATER | `lem:B-pop`=LATER-ALSO | — | MAP-POSITIONAL: map reaches it from Thm 1 by `lem:B-red > U:A0h_proof_M:21-101 > lem:B-F2 > lem:B-pop`; F3: LATER (population least squares). |
| A0h:149-177 | lem:B-F1 | OFF | `lem:B-F1`=LATER-ALSO | `U:A0h_proof_M:175-176`=LATER-ALSO | JUDGED vs GRAPH: F3 OFF (DUPLICATE: old proof of Thm 3); the map's `\ref` graph reaches it: `lem:B-red > U:A0h_proof_M:21-101 > lem:B-F2 > lem:B-F1`. |
| A0h:178-230 | lem:B-F2 + rem:B-F2-event | OFF | `lem:B-F2`=LATER-ALSO | — | JUDGED vs GRAPH: F3 OFF (DUPLICATE: old proof of Thm 3); the map's `\ref` graph reaches it: `lem:B-red > U:A0h_proof_M:21-101 > lem:B-F2`. |
| A0h:486-537 | lem:B-red (candidate problem) | LATER | `lem:B-red`=LATER-ALSO | — | CITED-BY-T1: A1_thm1.tex `\ref`s it (A1_thm1.tex:150, A1_thm1.tex:435); F3: LATER ((a)-(d) are "A9prime verbatim / definitions"; written out again in A.2 and A.4). |
| A0i:1-17 | intro | ON-T1 (3 of 17 lines) | `INTRO:sec:B-cited-proofs`=LATER-ALSO | `U:A0i_cited_proofs:12-16`=UNUSED | agree on the main unit; minor units differ (listed). |
| A0i:402-407 | roadmap of the proof of prop:B-contract | OFF | `U:A0i_cited_proofs:402-406`=T1-ONLY | — | JUDGED vs GRAPH: F3 OFF (TANGENT: roadmap); the map's `\ref` graph reaches it: `lem:B-aux-core > U:A0i_cited_proofs:402-406`. |

Rows marked CITED-BY-T1 are the ones to settle first: A1_thm1.tex cites the label directly, so cutting it needs an edit in A1_thm1.tex too.

### 12.7 Cor 2G E-ledger §3 (outgoing references of A4) vs this map: 0 disagreements

E §3 lists 16 outside labels / 57 uses; 12 of the labels are §A.1 labels, 42 uses (the rest point to `B2_result_remarks.tex` and `04_main_results.tex`). Compared: number of uses, the exact file:line set, and the printed number.

| §A.1 label | printed (map) | uses (E) | uses (map, C2G) | result |
|---|---|---|---|---|
| `app:prelim` | §A.1 | 1 | 1 | agree |
| `lem:B-aux-chi` | Lemma A.40 | 4 | 4 | agree |
| `lem:B-aux-det` | Lemma A.39 | 5 | 5 | agree |
| `lem:B-aux-prior` | Lemma A.41 | 3 | 3 | agree |
| `lem:B-aux-ridge` | Lemma A.43 | 3 | 3 | agree |
| `lem:B-aux-tail` | Lemma A.42 | 4 | 4 | agree |
| `lem:B-des` | Lemma A.19 | 3 | 3 | agree |
| `lem:B-floor` | Lemma A.20 | 2 | 2 | agree |
| `lem:B-hell` | Lemma A.9 | 3 | 3 | agree |
| `lem:B-post` | Lemma A.6 | 5 | 5 | agree |
| `lem:B-scale` | Lemma A.8 | 3 | 3 | agree |
| `lem:B-score` | Lemma A.7 | 6 | 6 | agree |

E §3 also records (its "Note on `lem:B-hell`") that the title "Hellinger bound" is printed twice in the PDF, Lemma A.9 (p. 58, `lem:B-hell`) and Lemma A.81 (p. 136): the second is A3_thm3.tex:331 `A3:H`, "Hellinger bound for two Gaussian conditional laws", Theorem 3's own restatement (see §12.8, title twins). E §4.3 flags A1_thm1.tex:454 and A3_thm3.tex:894 as stale "A.5" pointers; §12.8 confirms both.

### 12.8 Hand-typed mentions without `\ref` (41 rows)

Neither ledger sees these (both are `\ref`-based; T1's U ledger says so in its method). Scanned: every .tex file of the draft, comment lines skipped, `\todo`/`\Aimp`/`\AfourImp` text kept (it prints). Patterns: printed numbers ("Lemma A.6", "Appendix A.0", "(A.5)"), resolved against this build's `main.aux`; source-document names (Lemma X, DIST-1, L-*, [PD]/[PM]/[D]/[X]/[S]/[DIST], Thm D, Lemma M0/F1/F2, Proposition SH, Lemma D⁺); positional phrases ("this lemma", "the next lemma"); and the titles of §A.1 items (only the non-generic title hits outside A0 are listed: generic titles such as "The event" or "The constant" match everywhere). Inside A0 the "Setting of the next lemma." paragraphs are already handled by the map (merged into the next lemma; T1 treats them as implicit context).

| file:line | text | in a todo | what it points to | effect on the usage map |
|---|---|---|---|---|
| A1_thm1.tex:49 | Appendix~A.0 |  | resolves to nothing in this build (there is no "A.0"; §A.1 is the shared appendix) | STALE pointer to §A.1 as a whole; no dependency lost (the items are `\ref`d separately) |
| A1_thm1.tex:120 | Appendix A.0 |  | resolves to nothing in this build (there is no "A.0"; §A.1 is the shared appendix) | STALE pointer to §A.1 as a whole; no dependency lost (the items are `\ref`d separately) |
| A1_thm1.tex:227 | this lemma |  | positional phrase inside A1_thm1.tex (refers to that file's own next/previous lemma) | none for §A.1 |
| A1_thm1.tex:452 | Lemma D$^+$ | yes | COR3 Lemma D⁺ (not §A.1) | none for §A.1 |
| A1_thm1.tex:454 | (A.5) |  | in this build resolves to `eq:th-hell` | STALE/COLLIDING printed number: the text means another item (context: allows. Insert the cross-reference to the Corollary~3 appendix (A.5) once its label is fix) |
| A3_thm3.tex:89 | Lemma A.1 | yes | in this build resolves to `thm:th-dist` (no Lemma A.1; that number is Proposition A.1 = thm:th-dist) | STALE/COLLIDING printed number: the text means another item (context: [(I-1)] \emph{The completed square} (Lemma \todo{import: THM2 Part A, Lemma A.1, the ident) |
| A3_thm3.tex:98 | Lemma A.2 | yes | in this build resolves to `thm:th-select` (no Lemma A.2; that number is Proposition A.2 = thm:th-select) | STALE/COLLIDING printed number: the text means another item (context: Closed form of the model posterior} (Lemma \todo{import: THM2 Part A, Lemma A.2}). For eve) |
| A3_thm3.tex:103 | Lemma A.4 | yes | in this build resolves to `thm:th-mis` (no Lemma A.4; that number is Proposition A.4 = thm:th-mis) | STALE/COLLIDING printed number: the text means another item (context: 3)] \emph{Smoother and determinant} (Lemma \todo{import: THM2 Part A, Lemma A.4, items (a)) |
| A3_thm3.tex:109 | Lemma A.6 | yes | = lem:B-post (also `\ref`d on the line) | none (the `\ref` carries it) |
| A3_thm3.tex:153 | Lemma M0 |  | A3's own lemma (`A3:sec-*`), the source-doc name of `lem:B-pop` | TWIN: Theorem 3 re-proves this §A.1 lemma instead of citing it; not a use |
| A3_thm3.tex:203 | Lemma F1 |  | A3's own lemma (`A3:sec-*`), the source-doc name of `lem:B-F1` | TWIN: Theorem 3 re-proves this §A.1 lemma instead of citing it; not a use |
| A3_thm3.tex:246 | Lemma F2 |  | A3's own lemma (`A3:sec-*`), the source-doc name of `lem:B-F2` | TWIN: Theorem 3 re-proves this §A.1 lemma instead of citing it; not a use |
| A3_thm3.tex:893 | Proposition SH |  | COR3 Proposition SH (not §A.1); related to `lem:B-aux-below` | none for §A.1 |
| A3_thm3.tex:894 | Appendix A.5 | yes | in this build resolves to `app:cor2g` | STALE/COLLIDING printed number: the text means another item (context: Corollary~\ref{cor:coef} (\todo{cross-reference: Proposition SH, Appendix A.5}) shows: for) |
| A3_thm3.tex:894 | Proposition SH | yes | COR3 Proposition SH (not §A.1); related to `lem:B-aux-below` | none for §A.1 |
| A4_cor2g_part1.tex:396 | DIST-1 | yes | = `prop:B-contract` / `lem:B-aux-core` by the porter's map (§8) | LATENT USE by Cor 2G of T1-ONLY items: the \Aimp says the structure of the core/assembly is re-run and written out; if it is resolved by citing §A.1, `lem:B-aux-core` (and `prop:B-contract`) become LATER-ALSO |
| A4_cor2g_part1.tex:396 | Thm D | yes | = [D] §6, the assembly of the old Thm D, i.e. the proof of `prop:B-D-explicit` (A0f) by structure | LATENT USE by Cor 2G of A0f material (map: T1-ONLY; F3: OFF): re-run and written out in A4 |
| A4_cor2g_part1.tex:468 | this lemma |  | positional phrase inside A4_cor2g_part1.tex (refers to that file's own next/previous lemma) | none for §A.1 |
| A4_cor2g_part1.tex:637 | [S] | yes | = [S] Steps 0-4, the old selection assembly = A0g (proof of Prop A.2) by structure | LATENT USE by Cor 2G of A0g material (map: UNUSED; U ledger: later-only via another route) |
| A4_cor2g_part2.tex:70 | L-SCALE | yes | = `lem:B-scale` | none (A4 `\ref`s `lem:B-scale` at A4_cor2g_part1.tex:51 and A4_cor2g_part2.tex:508) |
| A4_cor2g_part2.tex:515 | L-SIZE | yes | source-doc name with no established §A.1 counterpart (size tail / size cutoff; closest: `def:B-fd` m_n(t), `def:B-msharp`) | AMBIGUOUS: not mapped |
| A4_cor2g_part2.tex:538 | [DIST] | yes | source-doc name with no established §A.1 counterpart (size tail / size cutoff; closest: `def:B-fd` m_n(t), `def:B-msharp`) | AMBIGUOUS: not mapped |
| A4_cor2g_part2.tex:539 | this lemma |  | positional phrase inside A4_cor2g_part2.tex (refers to that file's own next/previous lemma) | none for §A.1 |
| A4_cor2g_part2.tex:543 | [X] | yes | = `prop:B-contract` / `lem:B-aux-core` by the porter's map (§8) | LATENT USE by Cor 2G of T1-ONLY items: the \Aimp says the structure of the core/assembly is re-run and written out; if it is resolved by citing §A.1, `lem:B-aux-core` (and `prop:B-contract`) become LATER-ALSO |
| A4_cor2g_part2.tex:544 | [D] | yes | = [D] §6, the assembly of the old Thm D, i.e. the proof of `prop:B-D-explicit` (A0f) by structure | LATENT USE by Cor 2G of A0f material (map: T1-ONLY; F3: OFF): re-run and written out in A4 |
| A4_cor2g_part2.tex:544 | [X] | yes | = `prop:B-contract` / `lem:B-aux-core` by the porter's map (§8) | LATENT USE by Cor 2G of T1-ONLY items: the \Aimp says the structure of the core/assembly is re-run and written out; if it is resolved by citing §A.1, `lem:B-aux-core` (and `prop:B-contract`) become LATER-ALSO |
| A4_cor2g_part2.tex:546 | [X] | yes | = `prop:B-contract` / `lem:B-aux-core` by the porter's map (§8) | LATENT USE by Cor 2G of T1-ONLY items: the \Aimp says the structure of the core/assembly is re-run and written out; if it is resolved by citing §A.1, `lem:B-aux-core` (and `prop:B-contract`) become LATER-ALSO |
| A4_cor2g_part2.tex:547 | [DIST] | yes | source-doc name with no established §A.1 counterpart (size tail / size cutoff; closest: `def:B-fd` m_n(t), `def:B-msharp`) | AMBIGUOUS: not mapped |
| A5_cor3.tex:678 | the following lemma |  | positional phrase inside A5_cor3.tex (refers to that file's own next/previous lemma) | none for §A.1 |
| A1_thm1.tex:9 | contraction bound |  | `prop:B-contract` "contraction bound of the fixed-design core" | none (`\ref`d at A1_thm1.tex:90 ff.) |
| A1_thm1.tex:13 | the candidate problem |  | `lem:B-red` "the candidate problem" | none (`\ref`d at A1_thm1.tex:151) |
| A1_thm1.tex:366 | scale reduction |  | `lem:B-scale` "scale reduction" (assumptions table) | none (`\ref`d at A1_thm1.tex:51) |
| A2_thm2.tex:137 | prior weights |  | `lem:B-aux-prior` "Prior weights" | TWIN: `A2:weights` |
| A2_thm2.tex:164 | posterior summaries |  | `lem:B-post` "Posterior summaries" | TWIN: `A2:summaries` (Thm 2 cites no §A.1 item) |
| A2_thm2.tex:188 | rate lower bound |  | `prop:B-lb` "Rate lower bound" | TWIN: `A2:ratelb` with its own proof |
| A3_thm3.tex:155 | Population least squares |  | `lem:B-pop` "Population least squares" | TWIN: `A3:M0` restates it |
| A3_thm3.tex:248 | Almost-sure limits |  | `lem:B-F2` "Almost-sure limits" | TWIN: `A3:F2` restates it |
| A3_thm3.tex:331 | Hellinger bound |  | `lem:B-hell` "Hellinger bound" | TWIN: `A3:H` (printed Lemma A.81) restates a Gaussian form of it |
| A3_thm3.tex:574 | The candidate problem |  | `lem:B-red` "The candidate problem" | TWIN: `A3:R` restates it |
| A3_thm3.tex:640 | two floors |  | "the two floors" (A7′ prose) ~ `lem:B-floor` | AMBIGUOUS: generic phrase about A7′(a)/(b), no citation intended? |
| A4_cor2g_part2.tex:514 | design events |  | "design events of the proof of Theorem 1" = E^+_des of `lem:B-des` | none (A4 `\ref`s `lem:B-des` at A4_cor2g_part2.tex:510) |

Summary: no hand-typed mention adds a §A.1 dependency that the `\ref` graph misses for Thm 1 or Thm 2. Seven printed numbers are stale or collide in this build: A1_thm1.tex:49 and :120 ("Appendix A.0"); A1_thm1.tex:454 ("(A.5)" prints as display (A.5) = `eq:th-hell`); A3_thm3.tex:89, :98, :103 ("Lemma A.1/A.2/A.4" of THM2 read as the paper's Propositions A.1, A.2, A.4); A3_thm3.tex:894 ("Appendix A.5" is Cor 2G here; Cor 3 is A.6). A3:109 ("Lemma A.6") matches the paper's Lemma A.6 by coincidence. The latent uses are Cor 2G's `\Aimp` pointers to Lemma X / DIST-1 / [D] §6 / [S]: they say A4 re-runs the T1-ONLY core and the old assemblies. If those pointers are turned into citations instead of written-out steps, `lem:B-aux-core` and `prop:B-contract` change from T1-ONLY to LATER-ALSO.

