LEDGER CHECK: CLEAN

Inputs: THM2.md (`T2/Theory_work/Dept/t2/THM2.md`), ledger `git show f9e1a3c5:Theory_work/LEDGER.md` (repo `LEDGER`), signed statement `phase1/PROPOSAL_FINAL.md`. Check script: scratchpad `ledger_check.py`. Normalisation (items 2 and 6): outer table pipes removed by cell split, `\|` read as `|`, leading and trailing whitespace stripped. Items 3–5 read the ledger's 'Theorems using it' column for item 3; the whole-row match is recorded separately below.

| Item | Result | Detail |
|---|---|---|
| 1 | PASS | used tags L-01, L-02, L-03, L-04, L-05, L-06, L-07 all in 'Rows'; none in 'Removed rows' |
| 2 | PASS | all 7 identical after normalisation |
| 3 | PASS | rows naming Thm S/Cor S1/Theorem 2/Corollary 1 in 'Theorems using it': L-01, L-02, L-03, L-04, L-05, L-06, L-07; all used by THM2.md |
| 4 | PASS | all used rows status 'passed' |
| 5 | PASS | no removed row cited as an assumption (removed IDs: L-16, L-18, L-19, L-20, L-21; none appear in THM2.md) |
| 6 | PASS | §1.1–§1.4 identical after normalisation (94 lines each) |

## Item 1–5 detail

- Assumption tags used by THM2.md: L-01, L-02, L-03, L-04, L-05, L-06, L-07 (tags anywhere in file: L-01, L-02, L-03, L-04, L-05, L-06, L-07).
- Ledger 'Rows' table IDs (L-08–L-33 are not used by THM2.md): L-01, L-02, L-03, L-04, L-05, L-06, L-07, L-08, L-09, L-10, L-11, L-12, L-13, L-14, L-15, L-17, L-22, L-23, L-24, L-25, L-26, L-27, L-28, L-29, L-30, L-31, L-32, L-33.
- Ledger 'Removed rows': L-16, L-18, L-19, L-20, L-21; cited in THM2.md: none.
- Rows naming Thm S / Cor S1 / Theorem 2 / Corollary 1 in 'Theorems using it': L-01, L-02, L-03, L-04, L-05, L-06, L-07.
- Whole-row match for the same names (broader reading): L-01, L-02, L-03, L-04, L-05, L-06, L-07, L-10. Extra beyond the column reading: L-10.

## Item 2 detail (per assumption)

| Tag | Result | Identical raw (before normalisation) |
|---|---|---|
| L-01 | PASS | yes |
| L-02 | PASS | yes |
| L-03 | PASS | yes |
| L-04 | PASS | yes |
| L-05 | PASS | yes |
| L-06 | PASS | yes |
| L-07 | PASS | yes |

## Item 6 detail (statement section)

- Blocks: THM2.md lines 22–115 (§1.1–§1.4, 94 lines); PROPOSAL_FINAL.md lines 35–128 (§1.1–§1.4, 94 lines).
- Raw (unnormalised) blocks identical: yes.
- No differing lines after normalisation.

## Line endings
- CRLF present: ledger False, THM2.md False, PROPOSAL_FINAL.md False.
