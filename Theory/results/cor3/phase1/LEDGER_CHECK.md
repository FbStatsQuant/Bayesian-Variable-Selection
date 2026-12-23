LEDGER CHECK: CLEAN

Ledger commit: `1ead10d3` (`Theory_work/LEDGER.md`, read with `git show 1ead10d3:Theory_work/LEDGER.md`).
Theorem file: `Theory_work/Dept/cor3/phase1/PROPOSAL_FINAL.md` (copied from ledger commit `761da5a9`, per its §2.2).

Normalisation applied, and nothing else: ledger table cells are stripped of outer spaces and '\|' is read as '|'; the theorem file is compared as written (no unescaping), with blockquote '> ' markers removed and wrapped lines joined with one space (no wraps were found in the quoted passages). No markup is stripped.

## Result table

| # | item | PASS/FAIL | detail |
|---|---|---|---|
| 1 | 1a. Every L-xx tag cited in the file exists in Rows | PASS | 11 distinct tags cited; missing from Rows: none |
| 2 | 1b. Removed rows (L-16, L-18..L-21, L-38, L-42) not cited as assumptions | PASS | removed tags appear in the file at lines: none. Occurrences in §2.1–§2.2 (assumption sections): none |
| 3 | 2a. §2.2 copy of L-01 Exact statement equals ledger | PASS | identical (276 chars) |
| 4 | 2a. §2.2 copy of L-02 Exact statement equals ledger | PASS | identical (144 chars) |
| 5 | 2a. §2.2 copy of L-03 Exact statement equals ledger | PASS | identical (56 chars) |
| 6 | 2a. §2.2 copy of L-04 Exact statement equals ledger | PASS | identical (354 chars) |
| 7 | 2a. §2.2 copy of L-05 Exact statement equals ledger | PASS | identical (255 chars) |
| 8 | 2a. §2.2 copy of L-06 Exact statement equals ledger | PASS | identical (138 chars) |
| 9 | 2a. §2.2 copy of L-07 Exact statement equals ledger | PASS | identical (913 chars) |
| 10 | 2a. §2.2 copy of L-08 Exact statement equals ledger | PASS | identical (609 chars) |
| 11 | 2a. §2.2 copy of L-09 Exact statement equals ledger | PASS | identical (470 chars) |
| 12 | 2a. §2.2 copy of L-10 Exact statement equals ledger | PASS | identical (116 chars) |
| 13 | 2b. §2.3 quote: L-08 Test, part (a) | PASS | file line 246: identical (1897 chars) |
| 14 | 2b. §2.3 quote: L-08 Test, part (b) | PASS | file line 249: identical (1601 chars) |
| 15 | 2b. §2.3 quote: L-08 Evidence | PASS | file line 252: identical (259 chars) |
| 16 | 2b. §2.3 quote: L-08 Status | PASS | file line 255: identical (36 chars) |
| 17 | 2b. §2.3 quote: L-09 Test | PASS | file line 258: identical (2475 chars) |
| 18 | 2b. §2.3 quote: Row note 4 | PASS | file line 266: identical (1542 chars) |
| 19 | 2b. §2.3 status sentence: L-09 Status | PASS | file line 260, raw `passed.`: identical (6 chars) |
| 20 | 3. Row L-01 names Corollary 3 and is used by the file | PASS | file lines in §2.1–§2.2: [215, 223, 234, 258] |
| 21 | 3. Row L-02 names Corollary 3 and is used by the file | PASS | file lines in §2.1–§2.2: [215, 224, 234] |
| 22 | 3. Row L-03 names Corollary 3 and is used by the file | PASS | file lines in §2.1–§2.2: [207, 225, 240] |
| 23 | 3. Row L-04 names Corollary 3 and is used by the file | PASS | file lines in §2.1–§2.2: [208, 226, 240] |
| 24 | 3. Row L-05 names Corollary 3 and is used by the file | PASS | file lines in §2.1–§2.2: [209, 227, 240] |
| 25 | 3. Row L-06 names Corollary 3 and is used by the file | PASS | file lines in §2.1–§2.2: [210, 228, 240] |
| 26 | 3. Row L-07 names Corollary 3 and is used by the file | PASS | file lines in §2.1–§2.2: [211, 212, 229, 240] |
| 27 | 3. Row L-08 names Corollary 3 and is used by the file | PASS | file lines in §2.1–§2.2: [203, 204, 204, 230, 241, 242, 245, 248, 251, 254, 258] |
| 28 | 3. Row L-09 names Corollary 3 and is used by the file | PASS | file lines in §2.1–§2.2: [205, 231, 241, 257] |
| 29 | 3. Row L-10 names Corollary 3 and is used by the file | PASS | file lines in §2.1–§2.2: [206, 232, 240, 262, 266] |

## Status of each used row (report only, not a FAIL)

| row | Status (ledger, 1ead10d3) | exactly 'passed'? |
|---|---|---|
| L-01 | passed | yes |
| L-02 | passed | yes |
| L-03 | passed | yes |
| L-04 | passed | yes |
| L-05 | passed | yes |
| L-06 | passed | yes |
| L-07 | passed | yes |
| L-08 | passed; Thm M REVISIT (wording only) | **NO: flag** |
| L-09 | passed | yes |
| L-10 | passed | yes |

## Per-row detail

- **L-01** — ledger status: `passed`; file lines citing it: [215, 223, 234, 258]; cells changed 761da5a9→1ead10d3: none.
- **L-02** — ledger status: `passed`; file lines citing it: [215, 224, 234]; cells changed 761da5a9→1ead10d3: none.
- **L-03** — ledger status: `passed`; file lines citing it: [207, 225, 240]; cells changed 761da5a9→1ead10d3: theorems.
- **L-04** — ledger status: `passed`; file lines citing it: [208, 226, 240]; cells changed 761da5a9→1ead10d3: theorems.
- **L-05** — ledger status: `passed`; file lines citing it: [209, 227, 240]; cells changed 761da5a9→1ead10d3: theorems.
- **L-06** — ledger status: `passed`; file lines citing it: [210, 228, 240]; cells changed 761da5a9→1ead10d3: theorems.
- **L-07** — ledger status: `passed`; file lines citing it: [169, 211, 212, 229, 240]; cells changed 761da5a9→1ead10d3: theorems.
- **L-08** — ledger status: `passed; Thm M REVISIT (wording only)`; file lines citing it: [37, 203, 204, 230, 241, 242, 245, 248, 251, 254, 258, 488, 506, 508, 509]...; cells changed 761da5a9→1ead10d3: none.
- **L-09** — ledger status: `passed`; file lines citing it: [205, 231, 241, 257, 509, 511, 512, 513, 514, 515]; cells changed 761da5a9→1ead10d3: none.
- **L-10** — ledger status: `passed`; file lines citing it: [206, 232, 240, 262, 266, 509]; cells changed 761da5a9→1ead10d3: none.

- Quoted in the file and compared (items 3–19): §2.2 Exact statements of L-01..L-10; §2.3 Test of L-08 (parts a, b) and L-09, Evidence and Status of L-08, Status sentence of L-09, Row note 4.
- Not quoted in the file, so not compared: Test, Evidence and Status of L-01..L-07 and L-10; Row notes 1, 2, 3 and 5. The file's §0 headline blockquote is not a ledger quote.
- Notes present in ledger (row notes): Note 3, Note 4, Note 5 (file quotes Note 4 only).

## FAIL detail

None.


Manager note: first run FAIL (1) on markup only (L-09 status written `**passed**`); the manager removed the bold in PROPOSAL_FINAL.md line 260 (no word changed) and re-ran the same script: CLEAN.
