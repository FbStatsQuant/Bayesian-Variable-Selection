LEDGER CHECK: CLEAN

Ledger: Theory_work/LEDGER.md at commit 1ead10d3 (`git show 1ead10d3:Theory_work/LEDGER.md`). Theorem file: Theory_work/Dept/b1/phase1/PROPOSAL_FINAL.md, B1 worktree HEAD 2fb05be6 (no uncommitted change to that file at check time).

Normalisation applied (only): outer spaces stripped; `\|` read as `|`; line breaks inside a quoted passage joined with one space (none occurred); a trailing period of a bold header line dropped (none applied: no standalone bold header line was compared). Ignoring bold/italic around a whole status word: not needed (statuses are plain). Extraction, not normalisation: for Note 5 the file has the lead-in label "Conventions (ledger Note 5, outside the row text):" in place of the bold header, and the body after it is compared; for quoted passages and table cells the text inside the quotes/cell is compared. Labels such as "**L-07, Note 3:**" and "- **(FG-0), L-32.**" are stripped before comparison.

| # | item | PASS/FAIL | detail |
|---|---|---|---|
| 1 | 1a. every L-xx tag in the file exists in ## Rows | PASS | tags in file: L-01 (lines 119,240,717,722,731), L-02 (lines 119,717,717,727), L-03 (lines 730), L-04 (lines 119,717,717,717,718,730), L-05 (lines 569,730), L-06 (lines 119,717,730), L-07 (lines 6,719,729,730), L-09 (lines 84,731), L-10 (lines 6,119,717,727,730,768,776,784), L-28 (lines 6,80,716,731,768), L-29 (lines 6,88,119,717), L-30 (lines 4,125,704,718), L-31 (lines 4,27,145,704,719,776), L-32 (lines 5,24,153,238,419,420,720,782), L-33 (lines 5,6,182,239,721,783), L-43 (lines 5,6,6,190,240,722,782) |
| 2 | 1b. removed rows (L-16, L-18..L-21, L-38, L-42) not cited as assumptions | PASS | removed ids checked: L-16, L-18, L-19, L-20, L-21, L-38, L-42 |
| 3 | 2. L-28 Exact statement (file line 82) | PASS | ledger Exact vs file line 82. equal (314 chars) |
| 4 | 2. L-29 Exact statement (file line 90) | PASS | ledger Exact vs file line 90. equal (162 chars) |
| 5 | 2. L-30 Exact statement (file line 127) | PASS | ledger Exact vs file line 127. equal (360 chars) |
| 6 | 2. L-31 Exact statement (file line 147) | PASS | ledger Exact vs file line 147. equal (158 chars) |
| 7 | 2. L-32 Exact statement (file line 151) | PASS | ledger Exact vs file line 151. equal (470 chars) |
| 8 | 2. L-33 Exact statement (file line 180) | PASS | ledger Exact vs file line 180. equal (426 chars) |
| 9 | 2. L-43 Exact statement (file line 188) | PASS | ledger Exact vs file line 188. equal (399 chars) |
| 10 | 2. L-28 Test cell, section 6.2 table (file line 716) | PASS | ledger Test vs file line 716 col 3. equal (480 chars) |
| 11 | 2. L-29 Test cell, section 6.2 table (file line 717) | PASS | ledger Test vs file line 717 col 3. equal (995 chars) |
| 12 | 2. L-30 Test cell, section 6.2 table (file line 718) | PASS | ledger Test vs file line 718 col 3. equal (1036 chars) |
| 13 | 2. L-31 Test cell, section 6.2 table (file line 719) | PASS | ledger Test vs file line 719 col 3. equal (329 chars) |
| 14 | 2. L-32 Test cell, section 6.2 table (file line 720) | PASS | ledger Test vs file line 720 col 3. equal (1034 chars) |
| 15 | 2. L-33 Test cell, section 6.2 table (file line 721) | PASS | ledger Test vs file line 721 col 3. equal (938 chars) |
| 16 | 2. L-43 Test cell, section 6.2 table (file line 722) | PASS | ledger Test vs file line 722 col 3. equal (1310 chars) |
| 17 | 2. L-32 Test (route, section 2.3, file line 238) | PASS | ledger Test vs file line 238 after label '- **(FG-0), L-32.**'. equal (1034 chars) |
| 18 | 2. L-33 Test (route, section 2.3, file line 239) | PASS | ledger Test vs file line 239 after label '- **(FJ), L-33.**'. equal (938 chars) |
| 19 | 2. L-43 Test (route, section 2.3, file line 240) | PASS | ledger Test vs file line 240 after label '- **(FG-H), L-43.**'. equal (1310 chars) |
| 20 | 2. L-10 Test (quoted, file line 727) | PASS | ledger Test vs quoted passage on file line 727. equal (1507 chars) |
| 21 | 2. L-10 Evidence (file line 728) | PASS | ledger Evidence vs file line 728. equal (260 chars) |
| 22 | 2. L-07 Note 3 body (quoted, file line 729) | PASS | ledger Note 3 body vs quoted passage on file line 729. equal (406 chars) |
| 23 | 2. L-43 Note 5 body (file line 192, lead-in label removed) | PASS | ledger Note 5 body vs file line 192 after its lead-in label. equal (456 chars) |
| 24 | 2. scan: no ledger row is copied in the file other than the rows compared above (L-07 Note 3, L-10, L-28..L-33, L-43) | PASS | sentence-level scan: each Exact, Test, Evidence cell and each Row-notes entry is split into sentences; pieces of >= 80 chars are searched verbatim in the (normalised) file. Counts are pieces found / pieces tried. |
| 25 | 3. L-03 names Corollary 2G; file uses it | PASS | file lines: 730 |
| 26 | 3. L-04 names Corollary 2G; file uses it | PASS | file lines: 119, 717, 717, 717, 718, 730 |
| 27 | 3. L-05 names Corollary 2G; file uses it | PASS | file lines: 569, 730 |
| 28 | 3. L-06 names Corollary 2G; file uses it | PASS | file lines: 119, 717, 730 |
| 29 | 3. L-07 names Corollary 2G; file uses it | PASS | file lines: 6, 719, 729, 730 |
| 30 | 3. L-10 names Corollary 2G; file uses it | PASS | file lines: 6, 119, 717, 727, 730, 768, 776, 784 |
| 31 | 3. L-28 names Corollary 2G; file uses it | PASS | file lines: 6, 80, 716, 731, 768 |
| 32 | 3. L-29 names Corollary 2G; file uses it | PASS | file lines: 6, 88, 119, 717 |
| 33 | 3. L-30 names Corollary 2G; file uses it | PASS | file lines: 4, 125, 704, 718 |
| 34 | 3. L-31 names Corollary 2G; file uses it | PASS | file lines: 4, 27, 145, 704, 719, 776 |
| 35 | 3. L-32 names Corollary 2G; file uses it | PASS | file lines: 5, 24, 153, 238, 419, 420, 720, 782 |
| 36 | 3. L-33 names Corollary 2G; file uses it | PASS | file lines: 5, 6, 182, 239, 721, 783 |
| 37 | 3. L-43 names Corollary 2G; file uses it | PASS | file lines: 5, 6, 6, 190, 240, 722, 782 |
| 38 | 4. L-03 status | PASS | status: passed |
| 39 | 4. L-04 status | PASS | status: passed |
| 40 | 4. L-05 status | PASS | status: passed |
| 41 | 4. L-06 status | PASS | status: passed |
| 42 | 4. L-07 status | PASS | status: passed |
| 43 | 4. L-10 status | PASS | status: passed |
| 44 | 4. L-28 status | PASS | status: passed |
| 45 | 4. L-29 status | PASS | status: passed |
| 46 | 4. L-30 status | PASS | status: passed |
| 47 | 4. L-31 status | PASS | status: passed |
| 48 | 4. L-32 status | PASS | status: passed |
| 49 | 4. L-33 status | PASS | status: passed |
| 50 | 4. L-43 status | PASS | status: passed |

## Per-row detail

### 1. 1a. every L-xx tag in the file exists in ## Rows: PASS

```
tags in file: L-01 (lines 119,240,717,722,731), L-02 (lines 119,717,717,727), L-03 (lines 730), L-04 (lines 119,717,717,717,718,730), L-05 (lines 569,730), L-06 (lines 119,717,730), L-07 (lines 6,719,729,730), L-09 (lines 84,731), L-10 (lines 6,119,717,727,730,768,776,784), L-28 (lines 6,80,716,731,768), L-29 (lines 6,88,119,717), L-30 (lines 4,125,704,718), L-31 (lines 4,27,145,704,719,776), L-32 (lines 5,24,153,238,419,420,720,782), L-33 (lines 5,6,182,239,721,783), L-43 (lines 5,6,6,190,240,722,782)
missing from Rows: none
```

### 2. 1b. removed rows (L-16, L-18..L-21, L-38, L-42) not cited as assumptions: PASS

```
removed ids checked: L-16, L-18, L-19, L-20, L-21, L-38, L-42
cited in file: none
```

### 3. 2. L-28 Exact statement (file line 82): PASS

```
ledger Exact vs file line 82. equal (314 chars)
```

### 4. 2. L-29 Exact statement (file line 90): PASS

```
ledger Exact vs file line 90. equal (162 chars)
```

### 5. 2. L-30 Exact statement (file line 127): PASS

```
ledger Exact vs file line 127. equal (360 chars)
```

### 6. 2. L-31 Exact statement (file line 147): PASS

```
ledger Exact vs file line 147. equal (158 chars)
```

### 7. 2. L-32 Exact statement (file line 151): PASS

```
ledger Exact vs file line 151. equal (470 chars)
```

### 8. 2. L-33 Exact statement (file line 180): PASS

```
ledger Exact vs file line 180. equal (426 chars)
```

### 9. 2. L-43 Exact statement (file line 188): PASS

```
ledger Exact vs file line 188. equal (399 chars)
```

### 10. 2. L-28 Test cell, section 6.2 table (file line 716): PASS

```
ledger Test vs file line 716 col 3. equal (480 chars)
```

### 11. 2. L-29 Test cell, section 6.2 table (file line 717): PASS

```
ledger Test vs file line 717 col 3. equal (995 chars)
```

### 12. 2. L-30 Test cell, section 6.2 table (file line 718): PASS

```
ledger Test vs file line 718 col 3. equal (1036 chars)
```

### 13. 2. L-31 Test cell, section 6.2 table (file line 719): PASS

```
ledger Test vs file line 719 col 3. equal (329 chars)
```

### 14. 2. L-32 Test cell, section 6.2 table (file line 720): PASS

```
ledger Test vs file line 720 col 3. equal (1034 chars)
```

### 15. 2. L-33 Test cell, section 6.2 table (file line 721): PASS

```
ledger Test vs file line 721 col 3. equal (938 chars)
```

### 16. 2. L-43 Test cell, section 6.2 table (file line 722): PASS

```
ledger Test vs file line 722 col 3. equal (1310 chars)
```

### 17. 2. L-32 Test (route, section 2.3, file line 238): PASS

```
ledger Test vs file line 238 after label '- **(FG-0), L-32.**'. equal (1034 chars)
```

### 18. 2. L-33 Test (route, section 2.3, file line 239): PASS

```
ledger Test vs file line 239 after label '- **(FJ), L-33.**'. equal (938 chars)
```

### 19. 2. L-43 Test (route, section 2.3, file line 240): PASS

```
ledger Test vs file line 240 after label '- **(FG-H), L-43.**'. equal (1310 chars)
```

### 20. 2. L-10 Test (quoted, file line 727): PASS

```
ledger Test vs quoted passage on file line 727. equal (1507 chars)
```

### 21. 2. L-10 Evidence (file line 728): PASS

```
ledger Evidence vs file line 728. equal (260 chars)
```

### 22. 2. L-07 Note 3 body (quoted, file line 729): PASS

```
ledger Note 3 body vs quoted passage on file line 729. equal (406 chars)
```

### 23. 2. L-43 Note 5 body (file line 192, lead-in label removed): PASS

```
ledger Note 5 body vs file line 192 after its lead-in label. equal (456 chars)
```

### 24. 2. scan: no ledger row is copied in the file other than the rows compared above (L-07 Note 3, L-10, L-28..L-33, L-43): PASS

```
sentence-level scan: each Exact, Test, Evidence cell and each Row-notes entry is split into sentences; pieces of >= 80 chars are searched verbatim in the (normalised) file. Counts are pieces found / pieces tried.
  L-01: 0 of 3 found
  L-02: 0 of 2 found
  L-03: 0 of 1 found
  L-04: 0 of 4 found
  L-05: 0 of 6 found
  L-06: 0 of 4 found
  L-07: 3 of 28 found
  L-08: 0 of 21 found
  L-09: 0 of 14 found
  L-10: 8 of 15 found
  L-11: 0 of 1 found
  L-13: 0 of 2 found
  L-14: 0 of 1 found
  L-15: 0 of 1 found
  L-17: 0 of 1 found
  L-22: 0 of 3 found
  L-23: 0 of 2 found
  L-24: 0 of 7 found
  L-25: 0 of 2 found
  L-26: 0 of 2 found
  L-27: 0 of 3 found
  L-28: 4 of 4 found
  L-29: 6 of 6 found
  L-30: 5 of 5 found
  L-31: 3 of 3 found
  L-32: 9 of 9 found
  L-33: 7 of 7 found
  L-34: 0 of 7 found
  L-35: 0 of 2 found
  L-36: 0 of 4 found
  L-37: 0 of 5 found
  L-39: 0 of 2 found
  L-40: 0 of 3 found
  L-41: 0 of 9 found
  L-43: 13 of 14 found
rows with a verbatim copy: L-07, L-10, L-28, L-29, L-30, L-31, L-32, L-33, L-43
rows with a copy that is not compared in items 2..: none
compared rows with no detected piece: none
short fragments (30-79 chars) of L-01..L-09 found verbatim in the file, not counted: L-02 Test: 'Narisetty and He (2014), Condition 4.3, arXiv:1405.6545v1 p.'; L-02 Test: 'Johnson and Rossell (2012), §2, JASA p.'
```

### 25. 3. L-03 names Corollary 2G; file uses it: PASS

```
file lines: 730
```

### 26. 3. L-04 names Corollary 2G; file uses it: PASS

```
file lines: 119, 717, 717, 717, 718, 730
```

### 27. 3. L-05 names Corollary 2G; file uses it: PASS

```
file lines: 569, 730
```

### 28. 3. L-06 names Corollary 2G; file uses it: PASS

```
file lines: 119, 717, 730
```

### 29. 3. L-07 names Corollary 2G; file uses it: PASS

```
file lines: 6, 719, 729, 730
```

### 30. 3. L-10 names Corollary 2G; file uses it: PASS

```
file lines: 6, 119, 717, 727, 730, 768, 776, 784
```

### 31. 3. L-28 names Corollary 2G; file uses it: PASS

```
file lines: 6, 80, 716, 731, 768
```

### 32. 3. L-29 names Corollary 2G; file uses it: PASS

```
file lines: 6, 88, 119, 717
```

### 33. 3. L-30 names Corollary 2G; file uses it: PASS

```
file lines: 4, 125, 704, 718
```

### 34. 3. L-31 names Corollary 2G; file uses it: PASS

```
file lines: 4, 27, 145, 704, 719, 776
```

### 35. 3. L-32 names Corollary 2G; file uses it: PASS

```
file lines: 5, 24, 153, 238, 419, 420, 720, 782
```

### 36. 3. L-33 names Corollary 2G; file uses it: PASS

```
file lines: 5, 6, 182, 239, 721, 783
```

### 37. 3. L-43 names Corollary 2G; file uses it: PASS

```
file lines: 5, 6, 6, 190, 240, 722, 782
```

### 38. 4. L-03 status: PASS

```
status: passed
```

### 39. 4. L-04 status: PASS

```
status: passed
```

### 40. 4. L-05 status: PASS

```
status: passed
```

### 41. 4. L-06 status: PASS

```
status: passed
```

### 42. 4. L-07 status: PASS

```
status: passed
```

### 43. 4. L-10 status: PASS

```
status: passed
```

### 44. 4. L-28 status: PASS

```
status: passed
```

### 45. 4. L-29 status: PASS

```
status: passed
```

### 46. 4. L-30 status: PASS

```
status: passed
```

### 47. 4. L-31 status: PASS

```
status: passed
```

### 48. 4. L-32 status: PASS

```
status: passed
```

### 49. 4. L-33 status: PASS

```
status: passed
```

### 50. 4. L-43 status: PASS

```
status: passed
```

## Summary

FAIL count: 0. FLAG count (report only): 0.

## Observation (outside items 1-4; not scored)

Proposal line 730 gives the usage of L-07 in Part I as "(b) in Part I, and (a) in Part I when kappa=1"; the ledger usage cell for L-07 says "(b) in Part I" only. The usage cell is not one of the compared fields, so this is reported, not counted. No other usage text was compared.
