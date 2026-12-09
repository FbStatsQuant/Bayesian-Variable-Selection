# LEDGER_AFTER: old against new, shortened proof of Corollary 2G (W1-E, wave 2, task 2)

## 0. Compact table for CP-B (old → new)

| group | tex lines | words | characters | page-equivalents |
|---|---|---|---|---|
| Part I (`c2g_s0`–`c2g_s3`) | 948 → 796 (-16.0%) | 7057 → 5287 (-25.1%) | 77879 → 64016 (-17.8%) | 16.96 → 13.96 (-17.7%) |
| Part II on the path (`c2g_p2a`, `c2g_p2b`) | 420 → 320 (-23.8%) | 3418 → 2495 (-27.0%) | 31767 → 24742 (-22.1%) | 6.99 → 5.06 (-27.7%) |
| **Corollary proper** (Part I + Part II path) | 1368 → 1116 (-18.4%) | 10475 → 7782 (-25.7%) | 109646 → 88758 (-19.1%) | 23.95 → 19.02 (-20.6%) |
| Remark unit (`c2g_rem`) | 303 → 185 (-38.9%) | 3119 → 1591 (-49.0%) | 26434 → 14644 (-44.6%) | 6.82 → 3.80 (-44.2%) |
| **Everything** | 1671 → 1301 (-22.1%) | 13594 → 9373 (-31.1%) | 136080 → 103402 (-24.0%) | 30.77 → 22.82 (-25.8%) |

- **Pages of the two builds:** old build 31 pages, new build 23 pages (local `tex/build.sh`, one article-class document each; the old frozen files 31, the seven units 23).
- **Markers in the new units:** `\todo` 0, `\Aimp` 0, `\AfourImp` 0.
- **New build, undefined `A4:`/`app:cor2g` references:** 0; **multiply defined labels:** 0; LaTeX errors: 0.
- **Outside labels cited by the new units (21, item letters as cited):** `app:assumptions`, `app:prelim`, `app:rem-cor2g`, `cor:manyG`, `eq:thm1`, `lem:B-aux-chi` (a), `lem:B-aux-det` (b),(c), `lem:B-aux-prior` (a), `lem:B-aux-ridge` (b),(a), `lem:B-aux-tail` (b),(c), `lem:B-des`, `lem:B-hell` (a), `lem:B-post` (a),(b),(d), `lem:B-scale` (a),(b),(c),(d),(f), `lem:B-score` (a),(b),(h),(d), `prop:B-R2` (b),(c), `sec:asm-gen`, `sec:set-dens`, `sec:set-post`, `thm:dist`, `thm:select`.
- **Citations (`\cite*`) in the new units:** `DLMF`, `Hoeffding1963`, `Odlyzko1988`.
- Source: commit d2370be4 (`git rev-parse --short HEAD` at generation).

Generated 2026-12-08 23:39 (local time) from the seven units `tex/c2g_*.tex` as they stand now, and from local builds `tex/_out/c2g_old.pdf` (frozen `A4_cor2g_part1/2.tex`) and `tex/_out/c2g_new.pdf` (units in the order of `units_new.txt`). File modification times of the units at generation: s0 23:18, s1 23:24, s2 23:17, s3 23:17, p2a 23:23, p2b 23:25, rem 23:33.

**Counting rules.** "lines" = every line of the old range or of the new file (blank and comment lines included); "content" = non-blank, non-comment lines; "words" = whitespace tokens after removing comments and `\label{...}` (math included); "chars" = characters of the non-comment lines (the metric of `tex/count.py` and the budgets). Old line ranges per unit are those of `tex/count.py` (s0 = P1 11–136 and 157–171; s1 = P1 173–390; s2 = P1 392–631 and 137–156 (D8, D9 moved to §2); s3 = P1 633–961; p2a = P2 6–322; p2b = P2 325–427; rem = P2 429–731, which includes the two off-path paragraphs P2 429–480). Not assigned to any unit: P1 1–10 (macros), P1 172, 391, 632 and P2 1–5, 323–324, 428 (blank or separator lines, macro definitions). **Pages** = page-equivalents (pe): the same `pdftotext -layout` line-fraction method as `w1/E_ledger.md` (±0.1 page per boundary), but on the local builds, in which the proof starts on the first lines of page 1 after the heading "A. Proofs". For the old build a unit's pe is the sum over the old blocks of the block pe times the share of the block (by characters) lying in the unit's ranges.

Build status: old build 31 pages (LaTeX errors: 0, undefined references in the log: 57); new build 23 pages (LaTeX errors: 0, undefined references in the log: 50). pe totals: old 30.80, new 22.82 (the full old proof in `main.pdf` is 30.17 pe, pp 147–177).

## 1. Totals, old against new

### 1.1 Per unit

| unit | old lines | new lines | Δ | content old/new | old words | new words | Δ | old chars | new chars | Δ | old pe | new pe | Δ | old pp | new pp |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| c2g_s0 | 141 | 103 | -27.0% | 130 / 102 | 1203 | 753 | -37.4% | 11676 | 8909 | -23.7% | 2.50 | 1.96 | -21.6% | 1–3 | 1–2 |
| c2g_s1 | 218 | 175 | -19.7% | 198 / 160 | 1680 | 1299 | -22.7% | 17964 | 14578 | -18.8% | 3.61 | 2.74 | -24.1% | 4–7 | 2–5 |
| c2g_s2 | 260 | 250 | -3.8% | 240 / 230 | 1929 | 1637 | -15.1% | 21904 | 19965 | -8.9% | 5.07 | 4.62 | -8.8% | 7–12 | 5–10 |
| c2g_s3 | 329 | 268 | -18.5% | 292 / 238 | 2245 | 1598 | -28.8% | 26335 | 20564 | -21.9% | 5.78 | 4.64 | -19.7% | 12–17 | 10–14 |
| c2g_p2a | 317 | 238 | -24.9% | 273 / 208 | 2397 | 1627 | -32.1% | 22476 | 16428 | -26.9% | 5.09 | 3.58 | -29.7% | 18–23 | 14–18 |
| c2g_p2b | 103 | 82 | -20.4% | 89 / 73 | 1021 | 868 | -15.0% | 9291 | 8314 | -10.5% | 1.90 | 1.48 | -22.3% | 23–25 | 18–20 |
| c2g_rem | 303 | 185 | -38.9% | 263 / 166 | 3119 | 1591 | -49.0% | 26434 | 14644 | -44.6% | 6.82 | 3.80 | -44.2% | 25–31 | 20–23 |

### 1.2 Per group and total

| group | old lines | new lines | Δ | old content | new content | Δ | old words | new words | Δ | old chars | new chars | Δ | old pe | new pe | Δ |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| **Part I (s0-s3)** | 948 | 796 | -16.0% | 860 | 730 | -15.1% | 7057 | 5287 | -25.1% | 77879 | 64016 | -17.8% | 16.96 | 13.96 | -17.7% |
| **Part II on the path (p2a, p2b)** | 420 | 320 | -23.8% | 362 | 281 | -22.4% | 3418 | 2495 | -27.0% | 31767 | 24742 | -22.1% | 6.99 | 5.06 | -27.7% |
| **Remark unit (rem)** | 303 | 185 | -38.9% | 263 | 166 | -36.9% | 3119 | 1591 | -49.0% | 26434 | 14644 | -44.6% | 6.82 | 3.80 | -44.2% |
| **Everything** | 1671 | 1301 | -22.1% | 1485 | 1177 | -20.7% | 13594 | 9373 | -31.1% | 136080 | 103402 | -24.0% | 30.77 | 22.82 | -25.8% |

Notes. (i) The "Everything" row compares the seven units with the old text assigned to them (1671 old lines of the 1692 lines of the two old files; the rest is macros and separator lines). Whole-file totals: old 961 + 731 = 1692 lines; new (7 units) 1301 lines. (ii) The measured old total in the local old build is 30.80 pe against 30.77 pe for the unit-sum above; the difference (0.03 pe) is the unassigned lines (macros, blanks) and the heading lines of the old A.5 subsection. (iii) Whole-document pe: old 30.80, new 22.82, change -25.9%.

Budget check against `tex/count.py` (characters, comment lines excluded):

| unit | old chars | new chars | ratio | budget ratio | budget chars | status |
|---|---|---|---|---|---|---|
| c2g_s0 | 11676 | 8909 | 0.76 | 0.75 | 8757 | over by 152 |
| c2g_s1 | 17964 | 14578 | 0.81 | 0.80 | 14371 | over by 207 |
| c2g_s2 | 21904 | 19965 | 0.91 | 0.88 | 19275 | over by 690 |
| c2g_s3 | 26335 | 20564 | 0.78 | 0.78 | 20541 | over by 23 |
| c2g_p2a | 22476 | 16428 | 0.73 | 0.72 | 16182 | over by 246 |
| c2g_p2b | 9291 | 8314 | 0.89 | 0.84 | 7804 | over by 510 |
| c2g_rem | 26434 | 14644 | 0.55 | 0.55 | 14538 | over by 106 |

## 2. Markers in the new units (must be 0)

| unit | `\todo` | `\Aimp` | `\AfourImp` | literal "TODO" anywhere (incl. comments) |
|---|---|---|---|---|
| c2g_s0 | 0 | 0 | 0 | 0 |
| c2g_s1 | 0 | 0 | 0 | 0 |
| c2g_s2 | 0 | 0 | 0 | 0 |
| c2g_s3 | 0 | 0 | 0 | 0 |
| c2g_p2a | 0 | 0 | 0 | 0 |
| c2g_p2b | 0 | 0 | 0 | 0 |
| c2g_rem | 0 | 0 | 0 | 0 |
| **total** | 0 | 0 | 0 | 0 |

## 3. Labels: old `A4:` labels and `app:cor2g` against the new units

116 labels defined in the old files (`\label`, `\AfourLab`, and the implicit `A4:s<n>` of `\AfourPart`/`\AfourSub`): **111 defined in the new units**, **5 removed** (4 of them planned in `W2_RULES.md` §3.1: `A4:cor3.4`, `A4:remSC`, `A4:U1`, `A4:lemHyp`), 0 kept under a different unit than their old home.

Removed labels: `A4:remSC` (planned), `A4:cor3.4` (planned), `A4:U1` (planned), `A4:Shyp` (UNPLANNED), `A4:lemHyp` (planned).

Planned removals not removed: none.

Labels defined in the new units that did not exist in the old files: `A4:eqLM` (c2g_s1:143).

Labels defined more than once among the new units: none. LaTeX "multiply defined" warnings in the new log: none.

### 3.1 Labels referenced from outside the proof

| label | referenced from (outside the proof) | status in the new units |
|---|---|---|
| `A4:propCounter` | appendix/B_assumptions.tex:508 | defined in c2g_rem:125 |
| `app:cor2g` | sections/04_main_results.tex:329 | defined in c2g_s0:2 |

### 3.2 Full table, old label to new unit

| label | old def | new def (unit:line) | status | note |
|---|---|---|---|---|
| `app:cor2g` | p1:11 | c2g_s0:2 | kept |  |
| `A4:s0` | p1:27 | c2g_s0:6 | kept |  |
| `A4:s0.1` | p1:50 | c2g_s0:15 | kept |  |
| `A4:eqP0` | p1:59 | c2g_s0:22 | kept |  |
| `A4:s0.2` | p1:70 | c2g_s0:31 | kept |  |
| `A4:eq0.1` | p1:83 | c2g_s0:43 | kept |  |
| `A4:eq0.2` | p1:101 | c2g_s0:55 | kept |  |
| `A4:s0.3` | p1:105 | c2g_s0:58 | kept |  |
| `A4:s0.4` | p1:111 | c2g_s0:62 | kept |  |
| `A4:D1` | p1:114 | c2g_s0:65 | kept |  |
| `A4:D2` | p1:118 | c2g_s0:72 | kept |  |
| `A4:D3` | p1:120 | c2g_s0:74 | kept |  |
| `A4:D4` | p1:125 | c2g_s0:79 | kept |  |
| `A4:D5` | p1:128 | c2g_s0:82 | kept |  |
| `A4:D6` | p1:131 | c2g_s0:88 | kept |  |
| `A4:D7` | p1:134 | c2g_s0:92 | kept |  |
| `A4:D8` | p1:137 | c2g_s2:223 | kept | moved from old section 0.4 to its single use (W2_RULES 3.8) |
| `A4:D9` | p1:147 | c2g_s2:179 | kept | moved from old section 0.4 to its single use (W2_RULES 3.8) |
| `A4:D10` | p1:157 | c2g_s0:95 | kept |  |
| `A4:D11` | p1:164 | c2g_s0:99 | kept |  |
| `A4:s1` | p1:173 | c2g_s1:2 | kept |  |
| `A4:s1.1` | p1:175 | c2g_s1:4 | kept |  |
| `A4:lemB` | p1:177 | c2g_s1:6 | kept |  |
| `A4:s1.2` | p1:210 | c2g_s1:33 | kept |  |
| `A4:lemE3` | p1:224 | c2g_s1:43 | kept |  |
| `A4:WF` | p1:270 | c2g_s1:84 | kept |  |
| `A4:DG` | p1:271 | c2g_s1:85 | kept |  |
| `A4:EC` | p1:273 | c2g_s1:87 | kept |  |
| `A4:E` | p1:273 | c2g_s1:87 | kept |  |
| `A4:C` | p1:273 | c2g_s1:87 | kept |  |
| `A4:s1.3` | p1:281 | c2g_s1:91 | kept |  |
| `A4:lemSC` | p1:283 | c2g_s1:93 | kept |  |
| `A4:remSC` | p1:353 | - | removed (planned) |  |
| `A4:s1.4` | p1:362 | c2g_s1:151 | kept |  |
| `A4:lemPR` | p1:364 | c2g_s1:153 | kept |  |
| `A4:s2` | p1:392 | c2g_s2:2 | kept |  |
| `A4:s2.1` | p1:399 | c2g_s2:7 | kept |  |
| `A4:s2.2` | p1:417 | c2g_s2:23 | kept |  |
| `A4:eq2.1` | p1:419 | c2g_s2:25 | kept |  |
| `A4:s2.3` | p1:455 | c2g_s2:57 | kept |  |
| `A4:Dev` | p1:458 | c2g_s2:60 | kept |  |
| `A4:N1p` | p1:459 | c2g_s2:61 | kept |  |
| `A4:S` | p1:460 | c2g_s2:63 | kept |  |
| `A4:lem2.1` | p1:465 | c2g_s2:68 | kept |  |
| `A4:lem2.2` | p1:480 | c2g_s2:83 | kept |  |
| `A4:E0` | p1:484 | c2g_s2:87 | kept |  |
| `A4:E1p` | p1:485 | c2g_s2:89 | kept |  |
| `A4:N2p` | p1:486 | c2g_s2:91 | kept |  |
| `A4:N3p` | p1:487 | c2g_s2:92 | kept |  |
| `A4:E2p` | p1:489 | c2g_s2:94 | kept |  |
| `A4:E3p` | p1:490 | c2g_s2:96 | kept |  |
| `A4:E4p` | p1:492 | c2g_s2:98 | kept |  |
| `A4:E5p` | p1:494 | c2g_s2:100 | kept |  |
| `A4:s2.4` | p1:521 | c2g_s2:127 | kept |  |
| `A4:s2.5` | p1:566 | c2g_s2:169 | kept |  |
| `A4:s2.6` | p1:577 | c2g_s2:178 | kept |  |
| `A4:s2.7` | p1:596 | c2g_s2:212 | kept |  |
| `A4:propXw` | p1:598 | c2g_s2:213 | kept |  |
| `A4:s2.8` | p1:608 | c2g_s2:222 | kept |  |
| `A4:s3` | p1:633 | c2g_s3:3 | kept |  |
| `A4:s3.1` | p1:641 | c2g_s3:7 | kept |  |
| `A4:s3.2` | p1:691 | c2g_s3:58 | kept |  |
| `A4:G4p` | p1:695 | c2g_s3:62 | kept |  |
| `A4:lem3.1` | p1:699 | c2g_s3:66 | kept |  |
| `A4:S1` | p1:702 | c2g_s3:69 | kept |  |
| `A4:Flam` | p1:703 | c2g_s3:70 | kept |  |
| `A4:S2` | p1:705 | c2g_s3:72 | kept |  |
| `A4:S3` | p1:707 | c2g_s3:76 | kept |  |
| `A4:S4` | p1:709 | c2g_s3:78 | kept |  |
| `A4:S5` | p1:711 | c2g_s3:80 | kept |  |
| `A4:S6` | p1:712 | c2g_s3:81 | kept |  |
| `A4:s3.3` | p1:768 | c2g_s3:125 | kept |  |
| `A4:lem3.2` | p1:770 | c2g_s3:128 | kept |  |
| `A4:lem3.3` | p1:790 | c2g_s3:147 | kept |  |
| `A4:cor3.4` | p1:824 | - | removed (planned) |  |
| `A4:s3.4` | p1:829 | c2g_s3:177 | kept |  |
| `A4:U1` | p1:832 | - | removed (planned) |  |
| `A4:U2` | p1:834 | c2g_s3:180 | kept |  |
| `A4:eq3.1` | p1:862 | c2g_s3:73 | kept |  |
| `A4:U3` | p1:868 | c2g_s3:203 | kept |  |
| `A4:lem3.5` | p1:895 | c2g_s3:214 | kept |  |
| `A4:s3.5` | p1:924 | c2g_s3:236 | kept |  |
| `A4:part2` | p2:6 | c2g_p2a:2 | kept |  |
| `A4:K` | p2:18 | c2g_p2a:9 | kept |  |
| `A4:lemRef` | p2:22 | c2g_p2a:13 | kept |  |
| `A4:lemMeas` | p2:36 | c2g_p2a:25 | kept |  |
| `A4:propTransfer` | p2:81 | c2g_p2a:49 | kept |  |
| `A4:fam` | p2:114 | c2g_p2a:78 | kept |  |
| `A4:propFamily` | p2:131 | c2g_p2a:93 | kept |  |
| `A4:step1` | p2:141 | c2g_p2a:103 | kept |  |
| `A4:lemKernel` | p2:154 | c2g_p2a:113 | kept |  |
| `A4:comp` | p2:182 | c2g_p2a:133 | kept |  |
| `A4:step2` | p2:187 | c2g_p2a:141 | kept |  |
| `A4:gam` | p2:189 | c2g_p2a:142 | kept |  |
| `A4:chimax` | p2:202 | c2g_p2a:162 | kept |  |
| `A4:lemDens` | p2:206 | c2g_p2a:149 | kept |  |
| `A4:step3` | p2:227 | c2g_p2a:167 | kept |  |
| `A4:lemLow` | p2:229 | c2g_p2a:169 | kept |  |
| `A4:step4` | p2:251 | c2g_p2a:188 | kept |  |
| `A4:lemHoef` | p2:254 | c2g_p2a:190 | kept |  |
| `A4:lemTail` | p2:271 | c2g_p2a:198 | kept |  |
| `A4:step5` | p2:310 | c2g_p2a:230 | kept |  |
| `A4:fgfam` | p2:325 | c2g_p2b:3 | kept |  |
| `A4:fj` | p2:360 | c2g_p2b:29 | kept |  |
| `A4:limits` | p2:442 | c2g_rem:60 | kept |  |
| `A4:rems` | p2:481 | c2g_rem:2 | kept |  |
| `A4:bridge` | p2:492 | c2g_rem:9 | kept |  |
| `A4:lemSZ` | p2:500 | c2g_rem:16 | kept |  |
| `A4:Shyp` | p2:518 | - | removed |  |
| `A4:lemSZK` | p2:552 | c2g_rem:31 | kept |  |
| `A4:propBridge` | p2:567 | c2g_rem:44 | kept |  |
| `A4:counter` | p2:619 | c2g_rem:124 | kept |  |
| `A4:lemHyp` | p2:629 | - | removed (planned) |  |
| `A4:propCounter` | p2:646 | c2g_rem:125 | kept |  |
| `A4:score` | p2:669 | c2g_rem:135 | kept |  |
| `A4:chimaxj` | p2:701 | c2g_rem:166 | kept |  |

## 4. Outside labels referenced by the new units

21 distinct outside labels, 50 reference uses in the seven units (old files: 16 labels, 57 uses). Item letters as in `w1/E_ledger.md` §3 ("-" = no item letter next to that use). The "Lemma A.xx (p. n)" numbers come from the older `main.pdf` and may have shifted after the appendix merge. References between the new units (260 uses) are not listed.

### appendix/A0_preliminaries.tex (1 labels)

| label | defined at | what it labels | #uses new | #uses old | uses in new units (unit:line items) | all items cited |
|---|---|---|---|---|---|---|
| `app:prelim` | A0_preliminaries.tex:21 | subsection "Notation, tools and auxiliary results" | 2 | 1 | s0:8; s0:39 | - |

### appendix/A0c_tools.tex (4 labels)

| label | defined at | what it labels | #uses new | #uses old | uses in new units (unit:line items) | all items cited |
|---|---|---|---|---|---|---|
| `lem:B-post` | A0c_tools.tex:7 | lemma [Posterior summaries] — Lemma A.6 (p. 52) | 4 | 5 | s0:7; s0:94 (a),(b); p2a:72 (d); rem:57 (a),(b),(d) | (a),(b),(d) |
| `lem:B-score` | A0c_tools.tex:48 | lemma [Score and conditional posterior] — Lemma A.7 (p. 53) | 6 | 6 | s0:7; s0:37 (a),(b),(h); s0:73 (b); s2:180 (h); p2a:41 (a),(h); rem:170 (d),(b) | (a),(b),(h),(d) |
| `lem:B-scale` | A0c_tools.tex:141 | lemma [Scale reduction] — Lemma A.8 (p. 57) | 3 | 3 | s0:7; s0:16 (a)--(d), (f); p2a:44 (f) | (a),(b),(c),(d),(f) |
| `lem:B-hell` | A0c_tools.tex:213 | lemma [Hellinger bound] — Lemma: 2 hits (A.9 p. 58; A.81 p. 136) | 2 | 3 | s0:7; s2:223 (a) | (a) |

### appendix/A0e_design.tex (1 labels)

| label | defined at | what it labels | #uses new | #uses old | uses in new units (unit:line items) | all items cited |
|---|---|---|---|---|---|---|
| `lem:B-des` | A0e_design.tex:18 | lemma [Design events] — Lemma A.19 (p. 63) | 2 | 3 | s1:56; s1:79 | - |

### appendix/A0i_cited_proofs.tex (5 labels)

| label | defined at | what it labels | #uses new | #uses old | uses in new units (unit:line items) | all items cited |
|---|---|---|---|---|---|---|
| `lem:B-aux-det` | A0i_cited_proofs.tex:49 | lemma [Determinants and projections] — Lemma A.39 (p. 86) | 3 | 5 | s0:8; s0:73 (b); s0:90 (c) | (b),(c) |
| `lem:B-aux-chi` | A0i_cited_proofs.tex:87 | lemma [Chi-square bounds] — Lemma A.40 (p. 86) | 2 | 4 | rem:120 (a); rem:147 (a) | (a) |
| `lem:B-aux-prior` | A0i_cited_proofs.tex:103 | lemma [Prior weights] — Lemma A.41 (p. 86) | 2 | 3 | s0:8; s0:76 (a) | (a) |
| `lem:B-aux-tail` | A0i_cited_proofs.tex:122 | lemma [Sums and tails of the prior weights] — Lemma A.42 (p. 87) | 2 | 4 | s0:8; s0:76 (b),(c) | (b),(c) |
| `lem:B-aux-ridge` | A0i_cited_proofs.tex:141 | lemma [Ridge quadratic forms] — Lemma A.43 (p. 87) | 3 | 3 | s0:8; s0:71 (b); s0:80 (a) | (b),(a) |

### appendix/B2_result_remarks.tex (1 labels)

| label | defined at | what it labels | #uses new | #uses old | uses in new units (unit:line items) | all items cited |
|---|---|---|---|---|---|---|
| `app:rem-cor2g` | B2_result_remarks.tex:126 | subsubsection "Corollary 2G (non-Gaussian residuals: size-capped posterior; three families of l" | 1 | 1 | rem:3 | - |

### appendix/B_assumptions.tex (2 labels)

| label | defined at | what it labels | #uses new | #uses old | uses in new units (unit:line items) | all items cited |
|---|---|---|---|---|---|---|
| `app:assumptions` | B_assumptions.tex:3 | section "Discussion of the assumptions" | 1 | 0 | rem:4 | - |
| `prop:B-R2` | B_assumptions.tex:475 | proposition [The bound of R2 cannot be dropped] — Proposition B.4 (p. 234) | 2 | 0 | rem:124 (b),(c); rem:126 | (b),(c) |

### sections/02_model_method.tex (2 labels)

| label | defined at | what it labels | #uses new | #uses old | uses in new units (unit:line items) | all items cited |
|---|---|---|---|---|---|---|
| `sec:set-post` | 02_model_method.tex:52 | subsection "Prior and posterior" | 2 | 0 | s0:77; p2a:40 | - |
| `sec:set-dens` | 02_model_method.tex:163 | subsection "Fitted law and distance" | 1 | 0 | p2a:44 | - |

### sections/03_assumptions.tex (1 labels)

| label | defined at | what it labels | #uses new | #uses old | uses in new units (unit:line items) | all items cited |
|---|---|---|---|---|---|---|
| `sec:asm-gen` | 03_assumptions.tex:193 | subsection "Residuals that are not Gaussian: A9\texorpdfstring{$''$}{''}, R1, R2 and three f" | 1 | 0 | p2b:30 | - |

### sections/04_main_results.tex (4 labels)

| label | defined at | what it labels | #uses new | #uses old | uses in new units (unit:line items) | all items cited |
|---|---|---|---|---|---|---|
| `thm:dist` | 04_main_results.tex:23 | theorem [Consistency of the fitted density, with the model size] — Theorem 1 (p. 25) | 4 | 7 | p2a:13; p2a:51; p2a:67; rem:22 | - |
| `eq:thm1` | 04_main_results.tex:27 | equation in theorem [Consistency of the fitted density, with the model size] — Theorem 1 (p. 25) | 1 | 0 | rem:26 | - |
| `thm:select` | 04_main_results.tex:60 | theorem [Selection consistency] — Theorem 2 (p. 26) | 3 | 4 | p2a:13; p2a:59; p2a:70 | - |
| `cor:manyG` | 04_main_results.tex:257 | corollaryx [Non-Gaussian residuals: size-capped posterior; three families of laws] — Corollary 2G (p. 29) | 3 | 3 | s0:2; s0:3; rem:3 | - |

Outside labels cited by the old files but by no new unit: `lem:B-floor`.

Outside labels cited by the new units but not by the old files: `sec:set-post`, `sec:set-dens`, `sec:asm-gen`, `app:assumptions`, `eq:thm1`, `prop:B-R2`.

Outside labels whose set of cited item letters differs between old and new: `lem:B-aux-tail`: old (b),(c),(a), new (b),(c); `lem:B-des`: old (i),(iii),(iv′),(v), new -; `lem:B-hell`: old (a),(b), new (a); `lem:B-scale`: old (a),(e),(b),(c),(d),(f), new (a),(b),(c),(d),(f); `lem:B-score`: old (a),(b),(g),(f), new (a),(b),(h),(d).

## 5. Undefined `A4:` references in the new build

From `tex/_out/c2g_new.log` (the build of the units; the wrapper runs one pdflatex pass, I ran it twice so that forward references resolve): LaTeX reported 50 undefined references in all, of which **0 are `A4:`/`app:cor2g` labels**.

The other undefined references are the expected outside labels (21 distinct): `app:assumptions`, `app:prelim`, `app:rem-cor2g`, `cor:manyG`, `eq:thm1`, `lem:B-aux-chi`, `lem:B-aux-det`, `lem:B-aux-prior`, `lem:B-aux-ridge`, `lem:B-aux-tail`, `lem:B-des`, `lem:B-hell`, `lem:B-post`, `lem:B-scale`, `lem:B-score`, `prop:B-R2`, `sec:asm-gen`, `sec:set-dens`, `sec:set-post`, `thm:dist`, `thm:select`.

Static check (all `\ref`, `\eqref`, `\Ar` of the units against the labels defined in the units and in the paper): references to `A4:`/`app:` labels not defined in any new unit: none; references to labels defined nowhere in the manuscript: none.

LaTeX errors in the new build: 0. LaTeX errors in the old build: 0.

## 6. Summary

- Everything: lines 1671 → 1301 (-22.1%), words 13594 → 9373 (-31.1%), chars 136080 → 103402 (-24.0%), pe 30.77 → 22.82 (-25.8%); whole-document pe 30.80 → 22.82 (-25.9%).
- Part I (s0-s3): lines 948 → 796 (-16.0%), words 7057 → 5287 (-25.1%), pe 16.96 → 13.96 (-17.7%).
- Part II on the path (p2a, p2b): lines 420 → 320 (-23.8%), words 3418 → 2495 (-27.0%), pe 6.99 → 5.06 (-27.7%).
- Remark unit (rem): lines 303 → 185 (-38.9%), words 3119 → 1591 (-49.0%), pe 6.82 → 3.80 (-44.2%).
- Markers: `\todo` 0, `\Aimp` 0, `\AfourImp` 0.
- Labels: 116 old, 111 defined in the new units, 5 removed (A4:remSC, A4:cor3.4, A4:U1, A4:Shyp, A4:lemHyp); outside references into the proof: A4:propCounter defined; app:cor2g defined.
- Undefined `A4:` references in the new build: 0; LaTeX errors: 0.

