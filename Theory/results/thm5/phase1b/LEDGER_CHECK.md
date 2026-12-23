LEDGER CHECK: CLEAN

Theorem file: `phase1b/PROPOSAL_FINAL.md` (924 lines). Ledger: `Theory_work/LEDGER.md` at commit 514b5cdd (extracted with `git show`). Script: scratchpad `ledger_check.py`.

Normalisation used (only this): outer spaces stripped; `\|` (and `\\|`) read as `|`; line wraps inside a quoted passage joined with one space. For item 2 Status, the bold header line's closing period (header punctuation, not part of the status text, on all nine headers) is dropped before comparing; the status words are compared as they stand. Nothing else.

| # | Item | Result | Detail |
|---|---|---|---|
| 1 | Every file tag L-xx exists in Rows | PASS | 29 distinct tags in file: L-01, L-02, L-03, L-04, L-05, L-06, L-07, L-11, L-12, L-13, L-14, L-15, L-17, L-22, L-23, L-24, L-25, L-26, L-27, L-31, L-34, L-35, L-36, L-37, L-38, L-39, L-40, L-41, L-42. Not in Rows: none. Removed rows cited: none |
| 2 | New rows L-34..L-42: Exact statement, Test (quoted in file), Status header vs ledger | PASS | 0 failing comparisons (see below) |
| 3 | Non-removed rows whose 'Theorems using it' names Theorem 5 are used by file | PASS | 28 such rows; missing from file: none |
| 4 | Status of used rows (listing below; flags reported, not counted as FAIL) | LISTED | 28 rows; flagged (not exactly 'passed'): L-37, L-38, L-42 |
| 5 | No removed row (L-16, L-18..L-21) cited as an assumption | PASS | removed IDs: L-16, L-18, L-19, L-20, L-21; cited: none |

## Item 2 detail (new rows)

| Row | Exact statement | Test | Status (header vs ledger) | Ledger Status cell |
|---|---|---|---|---|
| L-34 | PASS | PASS | PASS (file: 'passed.') | passed |
| L-35 | PASS | PASS | PASS (file: 'passed.') | passed |
| L-36 | PASS | PASS | PASS (file: 'passed.') | passed |
| L-37 | PASS | PASS | PASS (file: 'passed as a definition; conformance at tag method-v3.1.1-listpip: No, not implemented; kept, removed or re-tested by owner decision D-1.') | passed as a definition; conformance at tag method-v3.1.1-listpip: No, not implemented; kept, removed or re-tested by owner decision D-1 |
| L-38 | PASS | PASS | PASS (file: 'passed as a definition; conformance at tag method-v3.1.1-listpip: No, not implemented; kept, removed or re-tested by owner decision D-1; removed if the owner drops PathSearch.') | passed as a definition; conformance at tag method-v3.1.1-listpip: No, not implemented; kept, removed or re-tested by owner decision D-1; removed if the owner drops PathSearch |
| L-39 | PASS | PASS | PASS (file: 'passed.') | passed |
| L-40 | PASS | PASS | PASS (file: 'passed.') | passed |
| L-41 | PASS | PASS | PASS (file: 'passed.') | passed |
| L-42 | PASS | PASS | PASS (file: 'passed; removed if the owner drops PathSearch.') | passed; removed if the owner drops PathSearch |

## Item 4 status list (used rows)

| Row | Ledger status | Flag |
|---|---|---|
| L-01 | passed |  |
| L-02 | passed |  |
| L-03 | passed |  |
| L-04 | passed |  |
| L-05 | passed |  |
| L-06 | passed |  |
| L-07 | passed |  |
| L-11 | passed |  |
| L-12 | passed |  |
| L-13 | passed |  |
| L-14 | passed |  |
| L-15 | passed |  |
| L-17 | passed |  |
| L-22 | passed |  |
| L-23 | passed |  |
| L-24 | passed |  |
| L-25 | passed |  |
| L-26 | passed |  |
| L-27 | passed |  |
| L-34 | passed |  |
| L-35 | passed |  |
| L-36 | passed |  |
| L-37 | passed as a definition; conformance at tag method-v3.1.1-listpip: No, not implemented; kept, removed or re-tested by owner decision D-1 | **not exactly 'passed'** |
| L-38 | passed as a definition; conformance at tag method-v3.1.1-listpip: No, not implemented; kept, removed or re-tested by owner decision D-1; removed if the owner drops PathSearch | **not exactly 'passed'** |
| L-39 | passed |  |
| L-40 | passed |  |
| L-41 | passed |  |
| L-42 | passed; removed if the owner drops PathSearch | **not exactly 'passed'** |

Note: L-31 is cited in the file (inside the quoted L-41 and L-42 Test texts, 'the route of L-07(a) and L-31'); it is not a Theorem 5 row in the ledger and is not in the item 4 list. Its status is `passed; removed if the owner chooses ϰ=1 or drops Part I`.

