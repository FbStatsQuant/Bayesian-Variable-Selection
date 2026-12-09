# Current usage of §§A.1–A.3

Manuscript at `01523754b19c`. The private pdfLaTeX/BibTeX build has **190 pages**. The final additional pdfLaTeX pass confirmed stable cross-references. Source lines are inclusive. All appendix filenames below have the suffix `.tex`.

## Page budget

A heading-to-heading budget uses the top of the printed heading and a 648 bp text area. It includes intervening whitespace and deferred floats. Endpoints share pages. The file inventory also gives the pages where the source actually prints. Three notation tables float into the tools subsection. Their measured extents are reassigned to the notation file in the last column. The allocation leaves float separation space with the surrounding text.

| Section | First–last PDF page | Heading-to-heading pages |
|---|---|---|
| §A.1 | 47–63 | 16.67 |
| §A.2 | 63–73 | 10.03 |
| §A.3 | 73–84 | 10.59 |
| **Combined** | **47–84** | **37.28** |

| File | Source lines | Source prints on pp. | Allocated pages |
|---|---|---|---|
| `A0_preliminaries.tex` | 1–42 | 47 | 0.20 |
| `A0a_setting.tex` | 1–68 | 47–48 | 1.06 |
| `A0b_notation.tex` | 1–156 | 48–51 | 2.87 |
| `A0t_tools.tex` | 1–378 | 49–57 | 6.12 |
| `A0c_tools.tex` | 1–155 | 57–59 | 2.45 |
| `A0e_design.tex` | 1–215 | 59–63 | 3.57 |
| `A0i_cited_proofs.tex` | 1–32 | 63 | 0.40 |
| `A1_thm1.tex` | 1–628 | 63–73 | 10.03 |
| `A2_thm2.tex` | 1–500 | 73–84 | 10.59 |

## Closure of the shared tools

The counting unit here is a numbered §A.1 mathematical result. The two labels on Lemma A.22 (design events) share one node. The ledger below also reports reachability for every heading, table and display. Start from citations in each result file and follow citations in the cited statement, its proof and its attached setup. Entering a displayed equation within a lemma reaches its enclosing proof. Crosswalks lead to their source lemmas. Cited §A.2/§A.3 results can lead back to §A.1. Section headings, the notation tables and the labelled algebra paragraph are navigation endpoints. A table or roadmap entry alone does not establish that its listed lemmas are used. Section references do not recursively import an entire proof. The filtered closure excludes the range catalogue in the plan at A2_thm2 lines 20–23 and the self-indexing title at A0t line 113. The direct ledger retains both. UNUSED means no external root reaches the label under this rule. Definitions and conventions may still be used by writing their symbols.

| Reached from | Distinct results | Labels |
|---|---|---|
| T1 only | 2 | `A0t:mix`, `lem:B-window` |
| T2 only | 0 | — |
| Both | 0 | — |
| Later + T1/T2 | 17 | `A2:slab`, `A2:closedform`, `A2:invariance`, `A2:smoother`, `A0t:condlaw`, `A0t:ridgefit`, `A0t:det`, `A2:weights`, `A0t:weights`, `A2:summaries`, `A2:chisq`, `A2:scalar`, `A2:sampvar`, `A2:isometry`, `lem:B-scale`, `lem:B-hell`, `lem:B-des` |
| Later only | 6 | `lem:B-post`, `lem:B-score`, `lem:B-aux-det`, `lem:B-aux-chi`, `lem:B-aux-prior`, `lem:B-aux-tail` |
| MAIN only | 0 | — |
| UNUSED | 2 | `lem:B-aux-subg`, `lem:B-aux-mix` |

Including the §A.3 plan’s broad citation ranges also puts these numbered results in the T2 closure: `A0t:condlaw`, `A0t:ridgefit`, `A0t:det`, `A0t:mix`, `A0t:weights`.

**27 distinct numbered results**. The MAIN column is independent of theorem ownership. The detailed ledger gives each later result by name. For all §A.1 label keys, including structural labels and aliases, the keys reached from no root are `sec:theory-setting`, `eq:th-truth`, `eq:th-beff`, `eq:th-summaries`, `eq:th-hell`, `eq:th-rates`, `sec:B-notation`, `tab:B-not-1`, `tab:B-not-2`, `tab:B-not-3`, `tab:B-not-4`, `A2:partA`, `sec:B-tools`, `sec:B-design`, `lem:B-aux-subg`, `sec:B-cited-proofs`, `lem:B-aux-mix`.

T4 and T5 have zero direct hits on the 98 labels inventoried here. A7 cites the main selection theorem and A6 results under their own labels. The two UNUSED lemma names are crosswalks. Their targets, A2:scalar and A0t:mix, have live users. Reaching a multi-part lemma follows the proof as a whole. The direct-site qualifiers below give finer evidence for individual clauses.

## Pod 1 branch comparison

Compared both A4 files as printed here with `git show origin/theory/p1b-cor2g:…` at `5d1626092f8e`. Pod 1’s as-stated contract is marked separately in the label ledger, including inputs reached through the old crosswalk labels.

| File | Adds §A.1 label | Drops §A.1 label |
|---|---|---|
| A4_cor2g_part1 | `A0t:weights`, `A2:scalar`, `A2:slab`, `A2:smoother`, `A2:summaries`, `A2:weights` | `lem:B-aux-prior`, `lem:B-aux-tail`, `lem:B-post` |
| A4_cor2g_part2 | — | — |
| Both A4 files | `A0t:weights`, `A2:scalar`, `A2:slab`, `A2:smoother`, `A2:summaries`, `A2:weights` | `lem:B-aux-prior`, `lem:B-aux-tail` |

The next table preserves line locations and explicit item qualifiers on both sides, including repeated citations to the same result.

| A4 file | §A.1 label | Current line and clause | Pod 1 line and clause |
|---|---|---|---|
| A4_cor2g_part1 | `A0t:weights` | — | 80 (b) |
| A4_cor2g_part1 | `A2:scalar` | — | 124 (iv) |
| A4_cor2g_part1 | `A2:slab` | — | 83 |
| A4_cor2g_part1 | `A2:smoother` | — | 75 (a)--(d), 77 (e), 188 (e) |
| A4_cor2g_part1 | `A2:summaries` | — | 94 (1),(2) |
| A4_cor2g_part1 | `A2:weights` | — | 80 (a),(c) |
| A4_cor2g_part1 | `app:prelim` | 19, 50 | 18, 48 |
| A4_cor2g_part1 | `lem:B-aux-det` | 19, 84 (b), 101 (c) | 92 (c) |
| A4_cor2g_part1 | `lem:B-aux-prior` | 19, 87 (a) | — |
| A4_cor2g_part1 | `lem:B-aux-tail` | 19, 87 (b),(c) | — |
| A4_cor2g_part1 | `lem:B-des` | 171, 171 design events [prose], 194, 195 (i),(iii),(iv),(v) [prose] | 158, 158 design events [prose], 181, 182 (i),(iii),(v) [prose] |
| A4_cor2g_part1 | `lem:B-hell` | 18, 517 (a) | 496 (a) |
| A4_cor2g_part1 | `lem:B-post` | 18, 105 (a),(b) | — |
| A4_cor2g_part1 | `lem:B-scale` | 18, 27 (a)--(d), (f) | 25 (a)--(d), (f) |
| A4_cor2g_part1 | `lem:B-score` | 18, 48 (a),(b),(h), 84 (b), 474 (h) | 46 (a),(b),(h), 454 (h) |
| A4_cor2g_part2 | `lem:B-aux-chi` | 447 (a), 474 (a) | 369 (a) |
| A4_cor2g_part2 | `lem:B-post` | 76 (d), 383 (a),(b),(d) | 77 (d), 307 (a),(b),(d) |
| A4_cor2g_part2 | `lem:B-scale` | 48 (f) | 48 (f) |
| A4_cor2g_part2 | `lem:B-score` | 45 (a),(h), 497 (d),(b) | 45 (a),(h), 415 (d),(b) |

In Part I’s design-event paragraph the explicit application of (iv) disappears from the list following Lemma B-des. The paragraph still discusses the energy conclusion. Pod 1’s stated preservation list covers the events and (i)–(v). Part I also cites §A.2’s ridge lemma in the current tree. Its sites appear in the A1 ledger below.

## Label and source ledger

Each row includes the defining line, printed number, measured source block, approximate pages, direct users and closure. Direct users include same-file references, roadmap prose and notation-table entries. The labels `[range]`, `[alias]` and `[prose]` mark an implied range member, a printed-number alias definition and a named working-proof import. Parentheses identify explicit item references at the cited site. A bare line cites the parent result. For headings the size is the unadjusted heading budget. For other items it is the vertical extent of the source on each printed page, plus one line of height per page (SyncTeX). A lemma includes its proof, a display includes its own lines only, and a proof anchor includes its local argument. Nested rows overlap.

T1, T2, T3, C2G, C3, T4 and T5 denote the appendix results in A1 through A7 in that order. A0 denotes an internal §A.1 reference. MAIN includes the sections and Appendix B. File stems and line numbers identify every site. A dash denotes an empty set.

### A0_preliminaries.tex

| Label @ line | Printed | Block lines | PDF pp. | ≈pages | Direct users (file @ line) | Closure roots (§A.1) | Pod 1 as stated |
|---|---|---|---|---|---|---|---|
| `app:prelim` @ 27 | § A.1 | 27–42 + A0 inputs | 47–63 | 16.67 | **C2G** A4_cor2g_part1 @ 19, 50 | C2G | — |

### A0a_setting.tex

| Label @ line | Printed | Block lines | PDF pp. | ≈pages | Direct users (file @ line) | Closure roots (§A.1) | Pod 1 as stated |
|---|---|---|---|---|---|---|---|
| `sec:theory-setting` @ 7 | § A.1.1 | 7–68 | 47–48 | 1.06 | **A0** A0_preliminaries @ 29<br>**A0** A0b_notation @ 23, 24, 28, 29, 30, 46, 63, 147, 153 | UNUSED | — |
| `eq:th-truth` @ 19 | equation A.1 | 19–22 | 47 | 0.14 | **A0** A0b_notation @ 26, 27 | UNUSED | — |
| `eq:th-beff` @ 26 | equation A.2 | 26–29 | 47 | 0.11 | **A0** A0b_notation @ 31 | UNUSED | — |
| `eq:th-summaries` @ 36 | equation A.3 | 36–38 | 47 | 0.10 | **A0** A0b_notation @ 47 | UNUSED | — |
| `eq:th-dens` @ 43 | equation A.4 | 43–46 | 47 | 0.09 | **A0** A0b_notation @ 48, 49<br>**A0** A0c_tools @ 37, 59, 92<br>**T1** A1_thm1 @ 435 | T1, C2G, C3 | — |
| `eq:th-hell` @ 49 | equation A.5 | 49–51 | 47 | 0.08 | **A0** A0b_notation @ 50 | UNUSED | — |
| `eq:th-rates` @ 53 | equation A.6 | 53–55 | 47 | 0.06 | **A0** A0b_notation @ 62 | UNUSED | — |

### A0b_notation.tex

| Label @ line | Printed | Block lines | PDF pp. | ≈pages | Direct users (file @ line) | Closure roots (§A.1) | Pod 1 as stated |
|---|---|---|---|---|---|---|---|
| `sec:B-notation` @ 3 | § A.1.2 | 3–156 | 48–49 | 1.62 | **A0** A0_preliminaries @ 30<br>**A0** A0b_notation @ 35, 44, 83<br>**A0** A0t_tools @ 9 | UNUSED | — |
| `tab:B-not-1` @ 18 | table 9 | 16–53 | 49 | 0.77 | **A0** A0b_notation @ 5 | UNUSED | — |
| `tab:B-not-2` @ 57 | table 10 | 55–74 | 50 | 0.37 | **A0** A0b_notation @ 5 [range] | UNUSED | — |
| `tab:B-not-3` @ 78 | table 11 | 76–94 | 50 | 0.33 | **A0** A0b_notation @ 5 [range] | UNUSED | — |
| `tab:B-not-4` @ 98 | table 12 | 96–120 | 51 | 0.56 | **A0** A0b_notation @ 5 | UNUSED | — |

### A0t_tools.tex

| Label @ line | Printed | Block lines | PDF pp. | ≈pages | Direct users (file @ line) | Closure roots (§A.1) | Pod 1 as stated |
|---|---|---|---|---|---|---|---|
| `sec:B-posttools` @ 6 | § A.1.3 | 6–378 | 49–57 | 7.38 | **A0** A0_preliminaries @ 31<br>**A0** A0b_notation @ 32, 33, 39, 103<br>**A0** A0c_tools @ 9<br>**A0** A0i_cited_proofs @ 8<br>**T2** A2_thm2 @ 21, 24, 28, 34, 153 | T2 | — |
| `A2:partA` @ 20 | paragraph A.1.3 | 20–112 | 50–53 | 1.57 | — | UNUSED | — |
| `A2:slab` @ 22 | lemma A.1 | 22–29 + 31–40 | 50–51 | 0.31 | **A0** A0t_tools @ 18, 52, 79, 133<br>**T2** A2_thm2 @ 20, 168, 186<br>**T3** A3_thm3 @ 89 square identity [prose] | T1, T2, T3, C2G, C3, MAIN | whole |
| `A2:closedform` @ 42 | lemma A.2 | 42–47 + 49–59 | 51–52 | 0.31 | **A0** A0c_tools @ 19, 68<br>**A0** A0t_tools @ 18 [range], 72, 123, 132<br>**T1** A1_thm1 @ 140, 403<br>**T2** A2_thm2 @ 20 [range], 122, 147, 169, 471<br>**T3** A3_thm3 @ 98 [prose]<br>**MAIN** B_assumptions @ 14 | T1, T2, T3, C2G, C3, MAIN | whole |
| `A2:invariance` @ 64 | lemma A.3 | 64–69 + 71–76 | 52 | 0.14 | **A0** A0c_tools @ 26 (i), (ii)<br>**A0** A0t_tools @ 18 [range]<br>**T1** A1_thm1 @ 48, 394<br>**T2** A2_thm2 @ 7, 20 [range], 385 (i), 404, 404 (ii) | T1, T2, C2G, C3, MAIN | — |
| `A2:smoother` @ 78 | lemma A.4 | 78–93 + 95–110 | 52–53 | 0.63 | **A0** A0b_notation @ 103<br>**A0** A0c_tools @ 18, 20 (e), 22 (d), 23 (e)<br>**A0** A0e_design @ 176 (e)<br>**A0** A0i_cited_proofs @ 12 (e)<br>**A0** A0t_tools @ 18 [range], 115, 150, 150 (a),(b) [prose], 151 (c) [prose]<br>**T1** A1_thm1 @ 211 (e), 234 (e), 288 (e)<br>**T2** A2_thm2 @ 20 [range], 146, 200 (e), 253 (b), 256 (c), 283 (e), 284 (b), 284 (c), 286 (d), 311 (e), 312 (d), 315 (b), 315 (c), 473 (e), 474 (d)<br>**T3** A3_thm3 @ 103 (a),(b),(c),(e) [prose] | T1, T2, T3, C2G, C3, MAIN | (a)–(e) |
| `A0t:condlaw` @ 118 | lemma A.5 | 118–129 + 131–141 | 53 | 0.36 | **A0** A0c_tools @ 27 (a) and (b), 68 (a), 68 (b)<br>**A0** A0t_tools @ 18 [range], 113<br>**T1** A1_thm1 @ 125 (b), 297 (b), 394 (b), 404 (b)<br>**T2** A2_thm2 @ 20 [range] | T1, C2G, C3, MAIN | whole |
| `A0t:ridgefit` @ 144 | lemma A.6 | 144–147 + 149–154 | 53 | 0.13 | **A0** A0b_notation @ 103<br>**A0** A0c_tools @ 27<br>**A0** A0t_tools @ 18 [range], 113 [range]<br>**T1** A1_thm1 @ 137<br>**T2** A2_thm2 @ 20 [range] | T1, C2G, C3, MAIN | whole |
| `A0t:det` @ 157 | lemma A.7 | 157–165 + 167–178 | 53 | 0.29 | **A0** A0i_cited_proofs @ 11 (a), 13 (b)<br>**A0** A0t_tools @ 18 [range], 113 [range], 197 (a)<br>**T2** A2_thm2 @ 20 [range] | T1, C2G, MAIN | — |
| `A0t:mix` @ 181 | lemma A.8 | 181–194 + 196–207 | 54 | 0.44 | **A0** A0b_notation @ 114, 116<br>**A0** A0i_cited_proofs @ 31<br>**A0** A0t_tools @ 18 [range], 113<br>**T1** A1_thm1 @ 203<br>**T2** A2_thm2 @ 20 [range] | T1 | — |
| `A2:weights` @ 209 | lemma A.9 | 209–222 + 224–236 | 54 | 0.54 | **A0** A0i_cited_proofs @ 21 (a), 26 (c)<br>**A0** A0t_tools @ 18 [range], 252 (a)<br>**T1** A1_thm1 @ 234 (a), 254 (c)<br>**T2** A2_thm2 @ 15 (d), 16 (d), 20 [range], 55 (d), 88 (d), 114 (d), 158 (d), 197 (d), 236 (d), 296 (c), 311 (a), 473 | T1, T2, C2G, MAIN | (a),(c) |
| `A0t:weights` @ 239 | lemma A.10 | 239–246 + 248–253 | 55 | 0.20 | **A0** A0i_cited_proofs @ 22, 26 (a) and (b)<br>**A0** A0t_tools @ 18 [range]<br>**T1** A1_thm1 @ 209 (a), 221 (b), 288 (a), (b)<br>**T2** A2_thm2 @ 20 [range]<br>**MAIN** B_assumptions @ 234 | T1, C2G, MAIN | whole |
| `A2:summaries` @ 255 | lemma A.11 | 255–265 + 267–272 | 55 | 0.26 | **A0** A0c_tools @ 12, 12 (1),(2),(3) [prose]<br>**A0** A0t_tools @ 18<br>**T2** A2_thm2 @ 12, 20, 436 (3), 446 (1), 450 (2), 487 (1)<br>**T3** A3_thm3 @ 109 (1),(2) [prose] | T2, T3, C2G | whole |
| `A2:chisq` @ 274 | lemma A.12 | 274–280 + 282–289 | 55 | 0.22 | **A0** A0i_cited_proofs @ 17 (a) and (b)<br>**T1** A1_thm1 @ 169 (a), 171 (a), 314 (a), 323 (a)<br>**T2** A2_thm2 @ 21, 24 (a), 153, 201 (a), 224 (a), 295 (b), 500 (a) | T1, T2, C2G | whole |
| `A2:scalar` @ 295 | lemma A.13 | 295–301 + 303–312 | 55–56 | 0.26 | **A0** A0e_design @ 29 (i), (ii), (iii), 30 (iv), 135 (iv)<br>**A0** A0t_tools @ 324 (iv), 327 (i), 343 (iii), 357 (ii)<br>**T2** A2_thm2 @ 22 | T1, T2, C2G, C3 | (iv) |
| `A2:sampvar` @ 314 | lemma A.14 | 314–320 + 322–331 | 56 | 0.28 | **A0** A0e_design @ 8, 121, 134<br>**A0** A0t_tools @ 291<br>**T2** A2_thm2 @ 14, 16, 22 [range], 34, 68, 71 | T1, T2, C2G, C3 | — |
| `A2:isometry` @ 333 | lemma A.15 | 333–340 + 342–378 | 56–57 | 0.76 | **A0** A0e_design @ 9, 150<br>**A0** A0t_tools @ 291<br>**T1** A1_thm1 @ 385<br>**T2** A2_thm2 @ 14, 16, 22, 34, 68, 104, 500 | T1, T2, C2G, C3 | — |

### A0c_tools.tex

| Label @ line | Printed | Block lines | PDF pp. | ≈pages | Direct users (file @ line) | Closure roots (§A.1) | Pod 1 as stated |
|---|---|---|---|---|---|---|---|
| `sec:B-tools` @ 5 | § A.1.4 | 5–155 | 57–59 | 2.45 | **A0** A0_preliminaries @ 32, 34 | UNUSED | — |
| `lem:B-post` @ 11 | lemma A.16 | 11–15 | 57 | 0.06 | **A0** A0c_tools @ 7<br>**T3** A3_thm3 @ 109 (a), (b)<br>**C2G** A4_cor2g_part1 @ 18, 105 (a),(b)<br>**C2G** A4_cor2g_part2 @ 76 (d), 383 (a),(b),(d) | T3, C2G | — |
| `lem:B-score` @ 17 | lemma A.17 | 17–28 | 57 | 0.16 | **A0** A0c_tools @ 8<br>**C2G** A4_cor2g_part1 @ 18, 48 (a),(b),(h), 84 (b), 474 (h)<br>**C2G** A4_cor2g_part2 @ 45 (a),(h), 497 (d),(b)<br>**C3** A5_cor3 @ 20, 56 (a), (c), (g), (h)<br>**MAIN** B_assumptions @ 224, 227 (a), 232 (c) | C2G, C3, MAIN | — |
| `lem:B-scale` @ 42 | lemma A.18 | 42–63 + 65–93 | 57–58 | 0.82 | **A0** A0b_notation @ 49, 104, 105<br>**A0** A0c_tools @ 104<br>**A0** A0e_design @ 108<br>**T1** A1_thm1 @ 436 (f), 504, 505 (d),(f) [prose], 510 (e) [prose]<br>**C2G** A4_cor2g_part1 @ 18, 27 (a)--(d), (f)<br>**C2G** A4_cor2g_part2 @ 48 (f) | T1, C2G, C3 | whole |
| `lem:B-hell` @ 97 | lemma A.19 | 97–116 + 117–155 | 58–59 | 0.97 | **A0** A0b_notation @ 106, 107<br>**T1** A1_thm1 @ 413 (a), 423 (b)<br>**C2G** A4_cor2g_part1 @ 18, 517 (a)<br>**C3** A5_cor3 @ 20, 135 (a) | T1, C2G, C3 | (a) |

### A0e_design.tex

| Label @ line | Printed | Block lines | PDF pp. | ≈pages | Direct users (file @ line) | Closure roots (§A.1) | Pod 1 as stated |
|---|---|---|---|---|---|---|---|
| `sec:B-design` @ 4 | § A.1.5 | 4–215 | 59–63 | 3.57 | **A0** A0_preliminaries @ 33<br>**A0** A0b_notation @ 67, 84, 85, 86, 88, 111 | UNUSED | — |
| `lem:B-aux-subg` @ 27 | lemma A.20 | 27–31 | 60 | 0.07 | — | UNUSED | — |
| `lem:B-window` @ 33 | lemma A.21 | 33–43 + 45–53 | 60 | 0.31 | **A0** A0b_notation @ 67, 107<br>**A0** A0e_design @ 214 (a)<br>**T1** A1_thm1 @ 479 (b), 501 (a) | T1 | — |
| `lem:B-des` @ 55 | lemma A.22 | 55–118 + 120–211 | 60–63 | 2.69 | **A0** A0b_notation @ 87, 87 (f), 111<br>**A0** A0e_design @ 214<br>**T1** A1_thm1 @ 13, 344, 458, 479 (P), 512 (iv), 518 (g), 526, 528 (P) [prose], 529 (P+) [prose], 533 (i), 534 (iv), 535 (v)(W)<br>**C2G** A4_cor2g_part1 @ 171, 171 design events [prose], 194, 195 (i),(iii),(iv),(v) [prose]<br>**C3** A5_cor3 @ 21, 517, 518, 521 (P+), (i), (ii), (iv) | T1, C2G, C3 | events, (i)–(v) |
| `prop:B-conc` @ 55 | lemma A.22 | 55–118 + 120–211 | 60–63 | 2.69 | — | T1, C2G, C3 | same lemma as lem:B-des |
| `eq:B-aux-signal` @ 126 | equation A.7 | 126–128 | 61 | 0.06 | **A0** A0e_design @ 129, 142 | T1, C2G, C3 | — |
| `eq:B-aux-zeta` @ 160 | equation A.8 | 160–162 | 62 | 0.04 | — | T1, C2G, C3 | — |
| `eq:B-aux-centred` @ 166 | equation A.9 | 166–171 | 62 | 0.15 | — | T1, C2G, C3 | — |

### A0i_cited_proofs.tex

| Label @ line | Printed | Block lines | PDF pp. | ≈pages | Direct users (file @ line) | Closure roots (§A.1) | Pod 1 as stated |
|---|---|---|---|---|---|---|---|
| `sec:B-cited-proofs` @ 5 | § A.1.6 | 5–32 | 63 | 0.40 | **A0** A0_preliminaries @ 34 | UNUSED | — |
| `lem:B-aux-det` @ 10 | lemma A.23 | 10–14 | 63 | 0.07 | **A0** A0i_cited_proofs @ 7<br>**C2G** A4_cor2g_part1 @ 19, 84 (b), 101 (c)<br>**MAIN** B_assumptions @ 232 (b) | C2G, MAIN | — |
| `lem:B-aux-chi` @ 16 | lemma A.24 | 16–18 | 63 | 0.05 | **A0** A0i_cited_proofs @ 7 [range]<br>**C2G** A4_cor2g_part2 @ 447 (a), 474 (a) | C2G | — |
| `lem:B-aux-prior` @ 20 | lemma A.25 | 20–23 | 63 | 0.05 | **A0** A0i_cited_proofs @ 7 [range]<br>**C2G** A4_cor2g_part1 @ 19, 87 (a) | C2G | — |
| `lem:B-aux-tail` @ 25 | lemma A.26 | 25–28 | 63 | 0.04 | **A0** A0i_cited_proofs @ 7 [range]<br>**C2G** A4_cor2g_part1 @ 19, 87 (b),(c) | C2G | — |
| `lem:B-aux-mix` @ 30 | lemma A.27 | 30–32 | 63 | 0.04 | **A0** A0i_cited_proofs @ 7 | UNUSED | — |

### A1_thm1.tex

| Label @ line | Printed | Block lines | PDF pp. | ≈pages | Direct users (file @ line) | Closure roots (§A.1) | Pod 1 as stated |
|---|---|---|---|---|---|---|---|
| `app:thm1` @ 10 | § A.2 | 10–628 | 63–73 | 10.03 | **A0** A0_preliminaries @ 35<br>**A0** A0a_setting @ 9<br>**T3** A3_thm3 @ 10, 119, 663<br>**C2G** A4_cor2g_part1 @ 20<br>**C3** A5_cor3 @ 15<br>**MAIN** B_assumptions @ 207<br>**MAIN** 04_main_results @ 41, 232 | · | — |
| `A1:sec:conv` @ 15 | § A.2.1 | 15–38 | 63–64 | 0.42 | — | · | — |
| `T1s:sec-core` @ 39 | § A.2.2 | 39–337 | 64–68 | 4.54 | **A0** A0b_notation @ 90, 91, 114, 117 | · | — |
| `def:B-fd` @ 50 | definition A.28 | 50–65 | 64 | 0.29 | **A0** A0b_notation @ 87, 108<br>**T1** A1_thm1 @ 350 | · | — |
| `eq:B-mnt` @ 62 | equation A.10 | 62–64 | 64 | 0.08 | **A0** A0b_notation @ 89<br>**T1** A1_thm1 @ 359, 418 | · | — |
| `lem:B-aux-ridge` @ 67 | lemma A.29 | 67–78 + 80–87 | 64 | 0.31 | **A0** A0b_notation @ 115<br>**T1** A1_thm1 @ 147 (a), 148 (a), 151 (a), 158 (b), 188 (b), 235 (b), 275 (b), 304 (b)<br>**C2G** A4_cor2g_part1 @ 20, 82 (b), 91 (a) | · | — |
| `eq:B-aux-CX` @ 91 | equation A.11 | 91–101 | 65 | 0.20 | **A0** A0b_notation @ 113<br>**T1** A1_thm1 @ 467 | · | — |
| `eq:B-aux-nX` @ 105 | equation A.12 | 105–108 | 65 | 0.12 | **A0** A0b_notation @ 113<br>**T1** A1_thm1 @ 262, 467 | · | — |
| `eq:B-aux-sandwich` @ 112 | equation A.13 | 112–115 | 65 | 0.10 | **T1** A1_thm1 @ 178, 245, 283, 316 | · | — |
| `lem:B-aux-core` @ 119 | lemma A.30 | 119–129 + 131–336 | 65–68 | 3.21 | **A0** A0b_notation @ 113<br>**T1** A1_thm1 @ 354, 390, 395, 408, 419, 463, 468 | · | — |
| `T1s:sec-contract` @ 338 | § A.2.3 | 338–455 | 68–70 | 1.86 | — | · | — |
| `prop:B-contract` @ 353 | proposition A.31 | 353–378 + 380–442 | 69–70 | 1.39 | **A0** A0b_notation @ 109, 110, 113<br>**T1** A1_thm1 @ 12, 32, 34, 462, 483, 516, 539 | · | — |
| `eq:B-contract` @ 362 | equation A.14 | 362–367 | 69 | 0.20 | **T1** A1_thm1 @ 31, 434, 438, 522 | · | — |
| `T1s:rem-sm` @ 444 | remark A.32 | 444–454 | 70 | 0.19 | — | · | — |
| `A1:sec:const` @ 456 | § A.2.4 | 456–494 | 70–71 | 0.63 | **A0** A0b_notation @ 68, 112<br>**T1** A1_thm1 @ 22, 520, 575, 626<br>**MAIN** B_assumptions @ 210 | · | — |
| `A1:eq:consts` @ 470 | equation A.15 | 470–473 | 70 | 0.21 | **A0** A0b_notation @ 68<br>**MAIN** B_assumptions @ 209 | · | — |
| `A1:eq:arith` @ 490 | equation A.16 | 490–493 | 71 | 0.05 | **T1** A1_thm1 @ 522, 552 | · | — |
| `A1:sec:proof` @ 495 | § A.2.5 | 495–571 | 71–72 | 1.36 | **T1** A1_thm1 @ 582, 605 | · | — |
| `T1s:null` @ 542 | equation A.17 | 542–544 | 72 | 0.10 | **T1** A1_thm1 @ 548<br>**C3** A5_cor3 @ 530 | · | — |
| `A1:sec:compl` @ 572 | § A.2.6 | 572–614 | 72–73 | 0.84 | — | · | — |
| `T1s:density` @ 574 | proposition A.33 | 574–579 + 580–583 | 72 | 0.16 | — | · | — |
| `A1:lem:uniq` @ 585 | lemma A.34 | 585–591 + 592–603 | 72–73 | 0.33 | — | · | — |
| `A1:sec:cor` @ 615 | § A.2.7 | 615–628 | 73 | 0.29 | — | · | — |

### A2_thm2.tex

| Label @ line | Printed | Block lines | PDF pp. | ≈pages | Direct users (file @ line) | Closure roots (§A.1) | Pod 1 as stated |
|---|---|---|---|---|---|---|---|
| `app:thm2` @ 3 | § A.3 | 3–500 | 73–84 | 10.59 | **A0** A0a_setting @ 10<br>**A0** A0t_tools @ 291<br>**MAIN** 04_main_results @ 101, 119 | · | — |
| `A2:partB` @ 31 | § A.3.1 | 31–107 | 74–75 | 1.27 | — | · | — |
| `A2:design` @ 36 | lemma A.35 | 36–64 + 66–107 | 74–75 | 1.16 | **T2** A2_thm2 @ 15, 15 (o), (i), (iv), 17 (ii), 17 (ii), (iii), (vi), 17 (iv), 17 (vi), 26, 73 [alias], 274, 396, 397, 408 (vi), 409 (vii), 422 (o), 484 (o) | · | — |
| `A2:snr` @ 73 | proof anchor A.35 | 73–78 | 75 | 0.11 | — | · | — |
| `A2:eq:B.1` @ 85 | equation B.1 | 85 | 75 | 0.09 | **T2** A2_thm2 @ 92, 95 | · | — |
| `A2:partC` @ 108 | § A.3.2 | 108–377 | 75–81 | 5.75 | — | · | — |
| `A2:FD` @ 130 | proposition A.36 | 130–135 + 343–374 | 76, 80–81 | 0.80 | **T2** A2_thm2 @ 12, 139, 343, 346 [alias], 413, 419, 492 | · | — |
| `A2:eq:C.1` @ 148 | equation C.1 | 148 | 76 | 0.27 | **T2** A2_thm2 @ 281, 310, 368 | · | — |
| `A2:sizetail` @ 155 | lemma A.37 | 155–163 + 165–204 | 76–77 | 1.26 | **T2** A2_thm2 @ 362 | · | — |
| `A2:eq:C.2` @ 171 | equation C.2 | 171 | 77 | 0.16 | **T2** A2_thm2 @ 188 | · | — |
| `A2:eq:C.3` @ 177 | equation C.3 | 177 | 77 | 0.13 | **T2** A2_thm2 @ 197 | · | — |
| `A2:eq:C.4` @ 195 | equation C.4 | 195 | 77 | 0.15 | **T2** A2_thm2 @ 197 | · | — |
| `A2:goodprob` @ 218 | lemma A.38 | 218–221 + 223–234 | 78 | 0.25 | **T2** A2_thm2 @ 362 | · | — |
| `A2:ongood` @ 239 | lemma A.39 | 239–249 + 251–264 | 78 | 0.40 | **T2** A2_thm2 @ 287 (b), 287 (d), 317 (c), 320 (c), (d) | · | — |
| `A2:supersums` @ 269 | lemma A.40 | 269–278 + 280–299 | 79 | 0.68 | **T2** A2_thm2 @ 281 [alias], 353 (a), 354 (b), 362 (b), 368 (a) | · | — |
| `A2:superset` @ 281 | proof anchor A.40 | 281–293 | 79 | 0.29 | — | · | — |
| `A2:sagainst` @ 301 | lemma A.41 | 301–307 + 309–335 | 79–80 | 0.67 | **T2** A2_thm2 @ 324 [alias], 353 (a) | · | — |
| `A2:eq:C.5` @ 305 | equation C.5 | 305 | 79 | 0.03 | **T2** A2_thm2 @ 359, 368 | · | — |
| `A2:signal` @ 324 | proof anchor A.41 | 324–328 | 80 | 0.10 | — | · | — |
| `A2:assemble` @ 346 | proof anchor A.36 | 346–355 | 80 | 0.32 | — | · | — |
| `A2:eq:C.6` @ 348 | equation C.6 | 348 | 80 | 0.11 | **T2** A2_thm2 @ 347, 350, 360, 369 | · | — |
| `A2:eq:C.7` @ 349 | equation C.7 | 349 | 80 | 0.04 | **T2** A2_thm2 @ 347, 354, 362 | · | — |
| `A2:partD` @ 378 | § A.3.3 | 378–500 | 81–84 | 2.93 | — | · | — |
| `A2:eq:D.1` @ 423 | equation D.1 | 423 | 82 | 0.09 | **T2** A2_thm2 @ 434, 442, 444, 484, 490 | · | — |
| `A2:M` @ 425 | proof anchor M | 425–431 | 82 | 0.13 | **T2** A2_thm2 @ 434, 444, 492 | · | — |
| `A2:ratelb` @ 464 | lemma A.42 | 464–468 + 470–478 | 83 | 0.19 | **T2** A2_thm2 @ 481, 485 | · | — |
