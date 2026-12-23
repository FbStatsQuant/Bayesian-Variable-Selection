LEDGER CHECK: FAIL (1)

Judge ruling (`phase1/HAIKU_RULING.md`): item 7 is a reference to a fact recorded in the L-07 Test, not a use of row L-07 as an assumption; accepted, no edit. Item 9: the placeholder is correctly filled. Check CLEAN.

## Ledger commit(s)

- Ledger named in the file: `fb594821` (`git show fb594821:Theory_work/LEDGER.md`, 94 lines).
- `origin/main` at check time: `e0ae14510bd6d6d4106b0c3b74d8d46d0797dd6c`; `LEDGER.md` there is byte-identical to `fb594821` (`identical`). The rows used are therefore identical at both.
- File checked: `PROPOSAL_FINAL.md` at `a7782099`; comparison file: `round2/MERGED.md` at `a7782099`; rulings: `round2/JUDGE_RULINGS.md` at `a7782099`.

## Normalisation applied (and nothing else)

- Outer spaces stripped from every cell and every compared text.
- `\|` read as `|` in every ledger cell before comparing (the ledger escape for a bar inside a table). No other change is made to ledger text.
- Quoted passages in section 5: leading `> ` stripped and wrapped lines joined with one space.
- Section 2.2 bullets and the section 5 quotes are single-line in the file, so the line-join rule was not needed.
- Abbreviations and symbol-name differences: none found, so none reclassified.
- Bold markers ignored only when wrapped around a whole status word (section 2.1 "passed").
- No CRLF/LF normalisation was needed (no carriage returns in the three files or the ledger).

## Results

| # | item | PASS/FAIL/FLAG | detail |
|---|---|---|---|
| 1 | Section 2.2: the eight statements, word for word against ledger "Exact statement" cells (L-01..L-06, L-09, L-10) | PASS | eight bullets, eight cells compared after reading \| as \| |
| 2 | 2.1: every tag "uses L-xx"; no NEW, no CHANGES; the eight ledger rows "passed", no REVISIT | PASS | all eight tags match the row map; statuses "passed" |
| 3 | Each assumption named in 1.2 (A1-A6) and 1.3 (A9′, A10, candidate A4-A6, and 2<=\|C\|<=n^A as candidate A3) has a 2.1 row, and 2.1 has no unused row | PASS | names in 1.2-1.3 = ['A1', 'A10', 'A2', 'A3', 'A4', 'A5', 'A6', 'A9′']; rows in 2.1 = ['A1', 'A10', 'A2', 'A3', 'A4', 'A5', 'A6', 'A9′']; "2\le\|\mathcal C\|\le n^A" in 1.3: True |
| 4 | Users cells: "Thm D (density)" in L-01..L-06; "Cor M1 (many candidates)" in L-01..L-06, L-09, L-10 | PASS | all present |
| 5 | End of section 5: L-05 Test, L-05 Evidence, L-02 Evidence word for word | PASS | L-05, Test: identical (1773 chars); L-05, Evidence: identical (275 chars); L-02, Evidence: identical (314 chars) |
| 6 | Section 2.3: each row's route (F or L) is a route named in the ledger Test | PASS | 8 rows checked; all routes named in the ledger Test |
| 7 | Change log has the Theorem 1 round-1 line; rows L-07, L-08 and L-11 onward not used anywhere in the file | FAIL | change-log line present in ledger "## Change log" (1 match); uses of L-07/L-08/L-11+ in the file: 1 |
| 8 | PROPOSAL_FINAL vs round2/MERGED: every diff hunk maps to one of the seven listed edits (unmapped = FAIL) | PASS | 8 hunks, all mapped to edits ['1', '2', '3', '4', '5', '6']; edit 7 (ledger commit) has no text hunk |
| 9 | The edit texts in the file match the ruling (edits 1-6); edit 7 condition | FLAG | edit 1: the ruling reads "`dept/theory-t1` ‹commit›" and the file reads "`dept/theory-t1` `d9730ddf`" (d9730ddf = the judge-rulings commit "T1 phase 1 round 2: judge rulings (safe stop)"); the rest of edit 1 matches. Edits 2-6 match the ruling. Edit 7: ledger unchanged, see item 11. |
| 10 | Sections 1.1-1.5 identical between PROPOSAL_FINAL and round2/MERGED | PASS | 112 lines compared, identical |
| 11 | Ledger commit: LEDGER.md at fb594821 unchanged on origin/main (edit 7 condition); rows used identical at both | PASS | git show fb594821 vs origin/main: byte-identical file (62551 chars); origin/main = e0ae1451, whose only commit after fb594821 does not touch LEDGER.md |

## Per-row detail

- Item 1 (section 2.2 statements vs ledger "Exact statement"):
  L-01: identical (276 chars)
  L-02: identical (144 chars)
  L-03: identical (56 chars)
  L-04: identical (354 chars)
  L-05: identical (255 chars)
  L-06: identical (138 chars)
  L-09: identical (470 chars)
  L-10: identical (116 chars)
- Item 2 ledger L-01: status cell = "passed"; REVISIT in row: False
- Item 2 ledger L-02: status cell = "passed"; REVISIT in row: False
- Item 2 ledger L-03: status cell = "passed"; REVISIT in row: False
- Item 2 ledger L-04: status cell = "passed"; REVISIT in row: False
- Item 2 ledger L-05: status cell = "passed"; REVISIT in row: False
- Item 2 ledger L-06: status cell = "passed"; REVISIT in row: False
- Item 2 ledger L-09: status cell = "passed"; REVISIT in row: False
- Item 2 ledger L-10: status cell = "passed"; REVISIT in row: False
- Item 4 L-01: "Thm D (density)" in users cell: True
- Item 4 L-02: "Thm D (density)" in users cell: True
- Item 4 L-03: "Thm D (density)" in users cell: True
- Item 4 L-04: "Thm D (density)" in users cell: True
- Item 4 L-05: "Thm D (density)" in users cell: True
- Item 4 L-06: "Thm D (density)" in users cell: True
- Item 4 L-01: "Cor M1 (many candidates)" in users cell: True
- Item 4 L-02: "Cor M1 (many candidates)" in users cell: True
- Item 4 L-03: "Cor M1 (many candidates)" in users cell: True
- Item 4 L-04: "Cor M1 (many candidates)" in users cell: True
- Item 4 L-05: "Cor M1 (many candidates)" in users cell: True
- Item 4 L-06: "Cor M1 (many candidates)" in users cell: True
- Item 4 L-09: "Cor M1 (many candidates)" in users cell: True
- Item 4 L-10: "Cor M1 (many candidates)" in users cell: True
- Item 5 L-05, Test: identical (1773 chars)
- Item 5 L-05, Evidence: identical (275 chars)
- Item 5 L-02, Evidence: identical (314 chars)
- Item 6 L-01: file route ['F']; named in ledger Test ['F']
- Item 6 L-02: file route ['L']; named in ledger Test ['L']
- Item 6 L-03: file route ['F']; named in ledger Test ['F']
- Item 6 L-04: file route ['L']; named in ledger Test ['L']
- Item 6 L-05: file route ['L']; named in ledger Test ['L']
- Item 6 L-06: file route ['L']; named in ledger Test ['L']
- Item 6 L-09: file route ['F', 'L']; named in ledger Test ['F', 'L']
- Item 6 L-10: file route ['L']; named in ledger Test ['L']
- Item 9 edit checks: status-line matches ruling after placeholder fill: True; title: True; 2 deletion: True; 3 row = 1.4 sentence: True ('This bounds how many candidates are selected. It does not say which, and it says nothing about individual coefficients.'); 4: True; 5 O-10 equal to ruling text: True; 6 no section 7: True

### Item 7 occurrences of L-07 / L-08 / L-11+ in the file

Classification: lines 189-190 are the file's own statement that these rows are not used (not a use). Line 246 cites ledger L-07(a) as the source of the eigenvalue step for A5 in V-2 (a use).

- line 189 col 97: probability being bounded; it is not an assumption. The proof events and $C_1$ are derived
- line 190 col 0: L-08 (fixed candidate law) and L-11 onward are not used.
- line 190 col 31: L-08 (fixed candidate law) and L-11 onward are not used.
- line 246 col 34: least that number (as in ledger L-07(a)); A6 holds with $\bar\kappa=6$: the population sig

### Item 8 hunks (MERGED -> PROPOSAL_FINAL)

| hunk | MERGED lines | PROPOSAL lines | maps to edit |
|---|---|---|---|
| replace | 1-1 | 1-1 | 1 |
| replace | 3-8 | 3-3 | 1 |
| delete | 24-24 | 19-18 | 2 |
| replace | 160-160 | 154-154 | 3 |
| replace | 257-257 | 251-251 | 4 |
| replace | 259-259 | 253-253 | 4 |
| replace | 507-509 | 501-503 | 5 |
| delete | 559-610 | 553-552 | 6 |

Edit 7 (the ledger commit) is a condition, not a text edit: no hunk expected, and the ledger is unchanged (item 11).

## FLAGS

- item 9: Edit 1 status line: ruling "`dept/theory-t1` ‹commit›" vs file "`dept/theory-t1` `d9730ddf`" (placeholder filled with the judge-rulings commit)

## FAIL detail


### FAIL item 7

- Change-log line present: True.
- use at line 246, column 34: 60 chars each side of the first L-xx token: `  least that number (as in ledger L-07(a)); A6 holds with $\bar\kappa=6$: the population signa`
  Not a text comparison: the rule is that these rows are not used anywhere in the file. The sentence cites ledger L-07(a) as the source of an eigenvalue step for A5 (V-2).

