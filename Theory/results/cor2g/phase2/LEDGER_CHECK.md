LEDGER CHECK: CLEAN

Checked: `Theory_work/Dept/b1/COR2G.md` (Corollary 2G, B1, phase 2 final file) against `Theory_work/LEDGER.md` at `fb594821`, with the checklist of `phase2/round2/JUDGE_RULINGS.md` §7 and the edits of §6. Mechanical check; no mathematics.

## Ledger commit(s)
- Worktree: `C:/Users/felip/BVS-wt/B1`, HEAD d2eef922, branch dept/theory-b1; no changes besides this report (LEDGER_CHECK.md, untracked), so the file checked is the committed file.
- Ledger: `LEDGER.md` at fb594821 (`git show fb594821:Theory_work/LEDGER.md`). `git rev-parse --short origin/main` = fb594821. Identical to fb594821, so the 16 rows and Notes 3, 5, 6 need no second comparison at a different commit.
- Ledger line numbers in fb594821: L-01:9, L-02:10, L-03:11, L-04:12, L-05:13, L-06:14, L-07:15, L-09:17, L-10:18, L-28:31, L-29:32, L-30:33, L-31:34, L-32:35, L-33:36, L-43:44; Notes 3, 5, 6 at lines 50, 54, 56.

## Normalisation applied (only the allowed kinds)
- Line endings: every compared blob (COR2G, MERGED, PROPOSAL_FINAL, JUDGE_RULINGS, LEDGER) is CRLF; CR is stripped on read on both sides. Not a wording change; applied uniformly.
- Outer spaces stripped from every table cell and line.
- `\|` read as `|` in table cells (both sides).
- Verbatim blocks (§A, (FG)): line wraps inside a paragraph joined with one space; `> ` block-quote marks stripped (none present). Paragraph breaks kept.
- A '- ' list marker before a note in §B is NOT silently removed: it is reported as a FLAG (markup).
- Everything else is compared exactly. No other normalisation was applied.

## Table

| # | item | PASS/FAIL/FLAG | detail |
|---|---|---|---|
| 1.L-01 | L-01 statement and status | PASS | statement identical (276 chars); status §B 'passed' = ledger 'passed' (ledger line 9) |
| 1.L-02 | L-02 statement and status | PASS | statement identical (144 chars); status §B 'passed' = ledger 'passed' (ledger line 10) |
| 1.L-03 | L-03 statement and status | PASS | statement identical (56 chars); status §B 'passed' = ledger 'passed' (ledger line 11) |
| 1.L-04 | L-04 statement and status | PASS | statement identical (354 chars); status §B 'passed' = ledger 'passed' (ledger line 12) |
| 1.L-05 | L-05 statement and status | PASS | statement identical (255 chars); status §B 'passed' = ledger 'passed' (ledger line 13) |
| 1.L-06 | L-06 statement and status | PASS | statement identical (138 chars); status §B 'passed' = ledger 'passed' (ledger line 14) |
| 1.L-07 | L-07 statement and status | PASS | statement identical (913 chars); status §B 'passed' = ledger 'passed' (ledger line 15) |
| 1.L-09 | L-09 statement and status | PASS | statement identical (470 chars); status §B 'passed' = ledger 'passed' (ledger line 17) |
| 1.L-10 | L-10 statement and status | PASS | statement identical (116 chars); status §B 'passed' = ledger 'passed' (ledger line 18) |
| 1.L-28 | L-28 statement and status | PASS | statement identical (314 chars); status §B 'passed' = ledger 'passed' (ledger line 31) |
| 1.L-29 | L-29 statement and status | PASS | statement identical (162 chars); status §B 'passed' = ledger 'passed' (ledger line 32) |
| 1.L-30 | L-30 statement and status | PASS | statement identical (360 chars); status §B 'passed' = ledger 'passed' (ledger line 33) |
| 1.L-31 | L-31 statement and status | PASS | statement identical (158 chars); status §B 'passed' = ledger 'passed' (ledger line 34) |
| 1.L-32 | L-32 statement and status | PASS | statement identical (470 chars); status §B 'passed' = ledger 'passed' (ledger line 35) |
| 1.L-33 | L-33 statement and status | PASS | statement identical (426 chars); status §B 'passed' = ledger 'passed' (ledger line 36) |
| 1.L-43 | L-43 statement and status | PASS | statement identical (399 chars); status §B 'passed' = ledger 'passed' (ledger line 44) |
| 1.0 | §B table has exactly the 16 rows | PASS | rows found: L-01, L-02, L-03, L-04, L-05, L-06, L-07, L-09, L-10, L-28, L-29, L-30, L-31, L-32, L-33, L-43 |
| 2.1 | Note 3 word for word | FLAG | identical after removing the list marker '- ' that the file puts before the note (markup not on the normalisation list; reported, not silently normalised) |
| 2.2 | Note 5 word for word | FLAG | identical after removing the list marker '- ' that the file puts before the note (markup not on the normalisation list; reported, not silently normalised) |
| 2.3 | Note 6 word for word | FLAG | identical after removing the list marker '- ' that the file puts before the note (markup not on the normalisation list; reported, not silently normalised) |
| 3.1 | every L-xx tag in the file is one of the 16 rows | PASS | tags found: L-01, L-02, L-03, L-04, L-05, L-06, L-07, L-09, L-10, L-28, L-29, L-30, L-31, L-32, L-33, L-43; outside the 16: none |
| 3.2 | L-08 not cited | PASS | occurrences of L-08: 0 |
| 3.3 | no removed row cited (L-16, L-18, L-19, L-20, L-21, L-38, L-42) | PASS | cited: none |
| 3.4 | aliases: every alias maps to a row of the 16 (ruling §7.3) | FLAG | all listed aliases map to their rows. Tokens not on the ruling's alias list, reported for the judge: (SZ-P) at line(s) 93; A7 at line(s) 139; A7′$^1$(a) at line(s) 1739; A9 at line(s) 140. A7 and A9 (lines 139–140) sit in the verbatim §B statements of L-07 and L-09 ('replaces A7', 'replaces A9'), so they are the ledger's own text, not tags of the file. |
| 4.L-03 | L-03 names Corollary 2G with the §4 qualifier | PASS | ledger entry 'Corollary 2G (B1, proposed): cand.' (entry 7 of 7); with ' (B1, proposed)' removed it equals the ruling's entry 'Corollary 2G: cand.'; pre-signature form, accepted by §7.4 |
| 4.L-04 | L-04 names Corollary 2G with the §4 qualifier | PASS | ledger entry 'Corollary 2G (B1, proposed): cand.' (entry 7 of 7); with ' (B1, proposed)' removed it equals the ruling's entry 'Corollary 2G: cand.'; pre-signature form, accepted by §7.4 |
| 4.L-05 | L-05 names Corollary 2G with the §4 qualifier | PASS | ledger entry 'Corollary 2G (B1, proposed): cand.' (entry 7 of 7); with ' (B1, proposed)' removed it equals the ruling's entry 'Corollary 2G: cand.'; pre-signature form, accepted by §7.4 |
| 4.L-06 | L-06 names Corollary 2G with the §4 qualifier | PASS | ledger entry 'Corollary 2G (B1, proposed): cand.' (entry 7 of 7); with ' (B1, proposed)' removed it equals the ruling's entry 'Corollary 2G: cand.'; pre-signature form, accepted by §7.4 |
| 4.L-07 | L-07 names Corollary 2G with the §4 qualifier | PASS | ledger entry 'Corollary 2G (B1, proposed): cand., (a) and (b) in Part II, (b) in Part I, and (a) in Part I when $\varkappa=1$ (L-31 when $\varkappa>1$)' (entry 6 of 6); with ' (B1, proposed)' removed it equals the ruling's entry 'Corollary 2G: cand., (a) and (b) in Part II, (b) in Part I, and (a) in Part I when $\varkappa=1$ (L-31 when $\varkappa>1$)'; pre-signature form, accepted by §7.4 |
| 4.L-10 | L-10 names Corollary 2G with the §4 qualifier | PASS | ledger entry 'Corollary 2G (B1, proposed)' (entry 2 of 3); with ' (B1, proposed)' removed it equals the ruling's entry 'Corollary 2G'; pre-signature form, accepted by §7.4 |
| 4.L-28 | L-28 names Corollary 2G with the §4 qualifier | PASS | ledger entry 'Corollary 2G (B1, proposed)' (entry 1 of 1); with ' (B1, proposed)' removed it equals the ruling's entry 'Corollary 2G'; pre-signature form, accepted by §7.4 |
| 4.L-29 | L-29 names Corollary 2G with the §4 qualifier | PASS | ledger entry 'Corollary 2G Part I (B1, proposed)' (entry 1 of 1); with ' (B1, proposed)' removed it equals the ruling's entry 'Corollary 2G Part I'; pre-signature form, accepted by §7.4 |
| 4.L-30 | L-30 names Corollary 2G with the §4 qualifier | PASS | ledger entry 'Corollary 2G Part I (B1, proposed)' (entry 1 of 1); with ' (B1, proposed)' removed it equals the ruling's entry 'Corollary 2G Part I'; pre-signature form, accepted by §7.4 |
| 4.L-31 | L-31 names Corollary 2G with the §4 qualifier | PASS | ledger entry 'Corollary 2G Part I(ii) (B1, proposed)' (entry 1 of 1); with ' (B1, proposed)' removed it equals the ruling's entry 'Corollary 2G Part I(ii)'; pre-signature form, accepted by §7.4 |
| 4.L-32 | L-32 names Corollary 2G with the §4 qualifier | PASS | ledger entry 'Corollary 2G Part II (B1, proposed)' (entry 1 of 1); with ' (B1, proposed)' removed it equals the ruling's entry 'Corollary 2G Part II'; pre-signature form, accepted by §7.4 |
| 4.L-33 | L-33 names Corollary 2G with the §4 qualifier | PASS | ledger entry 'Corollary 2G Part II (B1, proposed)' (entry 1 of 1); with ' (B1, proposed)' removed it equals the ruling's entry 'Corollary 2G Part II'; pre-signature form, accepted by §7.4 |
| 4.L-43 | L-43 names Corollary 2G with the §4 qualifier | PASS | ledger entry 'Corollary 2G Part II (B1, proposed)' (entry 1 of 1); with ' (B1, proposed)' removed it equals the ruling's entry 'Corollary 2G Part II'; pre-signature form, accepted by §7.4 |
| 4.L-01 | L-01 does not name Corollary 2G | PASS | 'Theorems using it': Thm D (density) ✓; Thm S(a) (inclusion) ✓; Thm S(b), Cor S1 ✓; Cor M1 (many candidates) vi… |
| 4.L-02 | L-02 does not name Corollary 2G | PASS | 'Theorems using it': Thm D (density) ✓; Thm S(a) (inclusion) ✓ ($s_0\ge1$); Thm S(b), Cor S1 ✓ ($s_0\ge1$); Cor… |
| 4.L-09 | L-09 does not name Corollary 2G | PASS | 'Theorems using it': Cor M1 (many candidates) ✓; Corollary 3: Part II |
| 4.P | Part I / Part II membership of the ledger entries matches 'Who uses what' (§B) | PASS | derived from ledger: I = L-03, L-04, L-05, L-06, L-07, L-10, L-28, L-29, L-30, L-31; II = L-03, L-04, L-05, L-06, L-07, L-10, L-28, L-32, L-33, L-43 |
| 5 | §A equals PROPOSAL_FINAL §3 from '**Setting.**' to the end of Part II's plain-English paragraph | PASS | COR2G lines 39–124; PROPOSAL_FINAL lines 318–403; 7 paragraphs, 9615 characters after line-wrap normalisation |
| 6 | (FG) block equals PROPOSAL_FINAL §2.3, word for word | PASS | block sits between the rules at COR2G lines 1118–1129; the same text in PROPOSAL_FINAL §2.3 (line 155). Length 923 characters after white-space normalisation (ruling says 923). |
| 7 | pointers: 'the theorem file' is PROPOSAL_FINAL; §2.2, §2.3, §4.2, §4.3 exist | PASS | L-10: 'theorem file' mentions with § 4.3 (1 bare, no § given); L-29: 'theorem file' mentions with § 2.2 (1 bare, no § given); L-32: 'theorem file' mentions with § 2.3 (0 bare, no § given); L-33: 'theorem file' mentions with § 4.2 (0 bare, no § given); L-43: 'theorem file' mentions with § 2.3 (0 bare, no § given); Note 3 in §B: 'theorem file, §4.3' (resolves: True); sections §2.2, §2.3, §4.2, §4.3 present as headings of PROPOSAL_FINAL: True |
| D.1 | every ruling string used in the edits occurs in JUDGE_RULINGS.md §6 | PASS | all 21 quoted strings found |
| D.2 | E-2 header line equals the ruling text with placeholders filled (‹commit› → commit hashes) | PASS | file line 3 matches the ruling's E-2 text; placeholders filled with `de369bf3` (theory-b1) and `fb594821` (main). Markup only: the file wraps the two hashes in backticks; the ruling does not. |
| D.3 | COR2G.md = MERGED.md with edits E-1…E-9 and nothing else (byte for byte) | PASS | reconstruction from MERGED.md by the nine ruling edits equals COR2G.md exactly (168010 characters) |
| D.4 | every diff hunk between MERGED.md and COR2G.md maps to an edit E-1…E-9 | PASS | 13 hunks; 0 unmapped; edits with no hunk: none. Hunk map: MERGED 1–1 / COR2G 1–1 → E-1 \| MERGED 3–53 / COR2G 3–3 → E-2, E-3 \| MERGED 66–66 / COR2G 16–16 → E-3 \| MERGED 179–179 / COR2G 129–129 → E-9 \| MERGED 1448–1448 / COR2G 1398–1398 → E-8 \| MERGED 1569–1569 / COR2G 1519–1519 → E-4 \| MERGED 1574–1574 / COR2G 1524–1524 → E-4 \| MERGED 1733–1733 / COR2G 1683–1683 → E-5 \| MERGED 1785–1785 / COR2G 1735–1735 → E-6 \| MERGED 1810–1811 / COR2G 1760–1760 → E-6 \| MERGED 1830–1831 / COR2G 1779–1779 → E-6 \| MERGED 1835–1835 / COR2G 1783–1783 → E-6 \| MERGED 1871–1872 / COR2G 1819–1819 → E-7 |
| D.5 | E-9 premise: the 16 cells and Notes 3, 5, 6 are the same at 160f8cd8 and fb594821 | PASS | checked by script; identical |
| D.6 | E-2 cites dept/theory-b1 commit de369bf3 (exists) | PASS | git cat-file -t de369bf3: commit |

## Per-row detail (ruling §7.1, §7.2)
- **L-01** — ledger line 9; source 'LOCKED v1.1 A1'; ledger status 'passed'; §B label 'LOCKED v1.1 A1; passed'; statement 276 chars; identical
- **L-02** — ledger line 10; source 'LOCKED v1.1 A2'; ledger status 'passed'; §B label 'LOCKED v1.1 A2; passed'; statement 144 chars; identical
- **L-03** — ledger line 11; source 'LOCKED v1.1 A3'; ledger status 'passed'; §B label 'LOCKED v1.1 A3; passed'; statement 56 chars; identical
- **L-04** — ledger line 12; source 'LOCKED v1.1 A4'; ledger status 'passed'; §B label 'LOCKED v1.1 A4; passed'; statement 354 chars; identical
- **L-05** — ledger line 13; source 'LOCKED v1.1 A5'; ledger status 'passed'; §B label 'LOCKED v1.1 A5; passed'; statement 255 chars; identical
- **L-06** — ledger line 14; source 'LOCKED v1.1 A6'; ledger status 'passed'; §B label 'LOCKED v1.1 A6; passed'; statement 138 chars; identical
- **L-07** — ledger line 15; source 'LOCKED v1.1 A7′'; ledger status 'passed'; §B label 'LOCKED v1.1 A7′; passed'; statement 913 chars; identical
- **L-09** — ledger line 17; source 'LOCKED v1.1 A9′'; ledger status 'passed'; §B label 'LOCKED v1.1 A9′; passed'; statement 470 chars; identical
- **L-10** — ledger line 18; source 'LOCKED v1.1 A10'; ledger status 'passed'; §B label 'LOCKED v1.1 A10; passed'; statement 116 chars; identical
- **L-28** — ledger line 31; source 'B1 R1 A9″ (new row; L-09 unchanged)'; ledger status 'passed'; §B label 'B1 R1 A9″ (new row; L-09 unchanged); passed'; statement 314 chars; identical
- **L-29** — ledger line 32; source 'B1 R1 (R1)'; ledger status 'passed'; §B label 'B1 R1 (R1); passed'; statement 162 chars; identical
- **L-30** — ledger line 33; source 'B1 R2 (R2), fixed ϰ'; ledger status 'passed'; §B label 'B1 R2 (R2), fixed ϰ; passed'; statement 360 chars; identical
- **L-31** — ledger line 34; source 'B1 R2 A7′^ϰ(a)'; ledger status 'passed'; §B label 'B1 R2 A7′^ϰ(a); passed'; statement 158 chars; identical
- **L-32** — ledger line 35; source 'B1 R2 (FG-0)'; ledger status 'passed'; §B label 'B1 R2 (FG-0); passed'; statement 470 chars; identical
- **L-33** — ledger line 36; source 'B1 R2 (FJ)'; ledger status 'passed'; §B label 'B1 R2 (FJ); passed'; statement 426 chars; identical
- **L-43** — ledger line 44; source 'B1 R3 (FG-H)'; ledger status 'passed'; §B label 'B1 R3 (FG-H); passed'; statement 399 chars; identical

## Notes 3, 5, 6 (ruling §7.2)
- Note 3: ledger 515 chars; file 517 chars; identical except the list marker '- ' (FLAG)
- Note 5: ledger 513 chars; file 515 chars; identical except the list marker '- ' (FLAG)
- Note 6: ledger 358 chars; file 360 chars; identical except the list marker '- ' (FLAG)

## Edit map (ruling §6): hunks
- MERGED 1–1 / COR2G 1–1 → E-1
- MERGED 3–53 / COR2G 3–3 → E-2, E-3
- MERGED 66–66 / COR2G 16–16 → E-3
- MERGED 179–179 / COR2G 129–129 → E-9
- MERGED 1448–1448 / COR2G 1398–1398 → E-8
- MERGED 1569–1569 / COR2G 1519–1519 → E-4
- MERGED 1574–1574 / COR2G 1524–1524 → E-4
- MERGED 1733–1733 / COR2G 1683–1683 → E-5
- MERGED 1785–1785 / COR2G 1735–1735 → E-6
- MERGED 1810–1811 / COR2G 1760–1760 → E-6
- MERGED 1830–1831 / COR2G 1779–1779 → E-6
- MERGED 1835–1835 / COR2G 1783–1783 → E-6
- MERGED 1871–1872 / COR2G 1819–1819 → E-7

## Ruling-text markup notes (FLAG only)
- E-5: the ruling's 'old' sentence uses curly quotes (“Proved here”); MERGED.md has straight quotes ("Proved here"). The replacement was applied to the straight-quoted text; the new text is as the ruling gives it (curly). Judge quoting only.
- E-2: the file wraps the two commit hashes in backticks; the ruling's placeholders are not backticked. Markup only.
- E-2 and E-3 share one hunk in MERGED↔COR2G (MERGED lines 3–53 → COR2G line 3). Both edits are mapped inside it.

## FAIL detail
- none

