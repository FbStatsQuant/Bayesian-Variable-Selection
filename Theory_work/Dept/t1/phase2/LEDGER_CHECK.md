LEDGER CHECK: NOT CLEAN (0 FAIL, 1 FLAG). The one FLAG is check 5: THM1 line 3 carries two phrases that the ruling's E0 text does not contain. Checks 1–4, 6 and 7 are PASS. If the judge accepts the E0 text as written, the check is CLEAN.

> Judge ruling (`phase2/HAIKU_RULING.md`): check 5, the two phrases in the status paragraph of `THM1.md` l.3 are status and provenance only; accepted as part of E0, no edit. Part I, L-Δ7 … L-Δ10 are unchanged from the reviewed `MERGED.md` and need nothing. Check CLEAN.

No prior ruling applies to this file. This is the first Haiku ledger check of THM1.

## Scope and commits

- Worktree: `C:\Users\felip\BVS-wt\T1`, branch `dept/theory-t1`, HEAD `f784d771`. The brief named `1a490eb3`, which is an ancestor of HEAD. `f784d771` adds one line to `Theory_work/Dept/t1/STATE.md` only. `Theory_work/Dept/t1/THM1.md` is byte-identical at `1a490eb3` and `f784d771` (zero diff lines). Working tree clean.
- Ledger: `git fetch origin` run; `origin/main` = `50f6f42c`. `Theory_work/LEDGER.md` at `origin/main` is byte-identical to its blob at `8b4974b5`, the last commit that touched the file (94 lines, 63,045 bytes, LF-normalised sha256 first 16 hex `2461f90bb844f9fc`). THM1 header and Part B both cite this state.
- PROPOSAL_FINAL: last changed at `c3642ff0`, so the worktree copy is the signed text.
- Ruling: `phase2/round1/JUDGE_RULINGS.md` (commit `eb155891`), section "What the Haiku ledger check must cover" at lines 193–207.

## Normalisation applied (and nothing else)

- Ledger cells: outer spaces stripped; the table was split on unescaped `|`, and `\|` was then read as `|` in every cell (rule from the brief).
- Check 1 and the statement comparisons: exact string comparison, no further change.
- Hashes (check 6): CRLF→LF, then sha256, first 16 hex. No CR bytes exist in any compared file.

## Results

| # | item | PASS/FAIL/FLAG | detail |
|---|---|---|---|
| 1 | Part A (THM1 lines 31–142) against PROPOSAL_FINAL §1.1–§1.5 (lines 33–144), character for character | PASS | 112 lines each, 10,265 characters each, identical line by line, zero diff lines. |
| 2 | Part B statements against the "Exact statement" cells of L-01, L-02, L-03, L-04, L-05, L-06, L-09, L-10; each row "passed", no REVISIT | PASS | 8 of 8 identical (lengths 276, 144, 56, 354, 255, 138, 470, 116). Status cell "passed" in all 8. "REVISIT" absent from all 8 rows. |
| 3 | §1.2 and §1.3 assumptions each have a Part B row and a C.9 row; Part B and C.9 hold no other row; no other ledger row used | PASS | §1.2 names A1–A6. §1.3 names A9′, A10, A4–A6 (candidate form) and $2\le\|\mathcal C\|\le n^A$ (candidate A3). Part B has exactly 8 rows: A1–A6 → L-01…L-06, A9′ → L-09, A10 → L-10. C.9 has A1 (two rows: i.i.d. and normal noise), A2–A6, A9′, A10 and "candidate A3–A6". C.9 contains no ledger ID. Ledger IDs elsewhere in THM1: L-01…L-06, L-09, L-10 only (see note below). No L-07, L-08 or L-11 or later anywhere in THM1. |
| 4 | Users cells: "Thm D (density)" in L-01…L-06; "Cor M1 (many candidates)" in L-01…L-06, L-09, L-10 | PASS | All 14 substrings present. |
| 5 | THM1 against MERGED.md: every hunk maps to E0 or N1…N10; no hunk in Part A or Part B | FLAG | 27 hunks (diff opcodes). None in Part A (MERGED 58–171) or Part B (MERGED 172–199). Each hunk maps by location to an edit (mapping below). Text read against the quoted ruling text: all hunks match except the E0 hunk at THM1 line 3 (see FLAG). |
| 6 | The ten hashes named in the THM1 header equal the LF-normalised sha256 (first 16 hex) of the files | PASS | 10 of 10 match on `origin/main` and in the worktree (detail below). |
| 7 | Part I, L-Δ1…L-Δ6, against PROPOSAL_FINAL §4, word for word | PASS | THM1 lines 918–976 are identical to PROPOSAL lines 402–460 (`diff` silent). |

### Check 3 notes

- Line 716 of THM1 (D.3): "recorded in the L-05 Test of the ledger". This cites L-05, which is itself the row for A5 and is used. It is a reference to a used row, not to another row, so it is not counted as a FLAG.
- Line 167 of THM1 (Part B note): "In L-10 the ledger writes the two bars as `\|`". Same reasoning: L-10 is used.

### Check 5: hunk mapping (THM1 line numbers in brackets; MERGED lines first)

- **E0** (title, status paragraph, §0 removal, (ii′) heading, Prover-A notation line, "How the two drafts" paragraph, G-1 sentence): MERGED 1 [THM1 1]; 3–7 [3]; 29–56 [deleted]; 655 [629]; 704 [deleted]; 752–757 [deleted]; 876–877 [849]. Seven hunks. The 3–7 hunk carries the FLAG below.
- **N1** (C.0 "Probabilities", C.7 item 2(d), C.8 parenthesis, G-6 remark): 221 [192]; 509–511 [484]; 529–530 [505]; 896 [867]. Four hunks.
- **N2** (D.3 second bullet, C.9 row A5): 544 [520]; 741–742 [714]. Two hunks.
- **N3** (D.3 "Not claimed" addition, G-3): 744 [720]; 887–888 [857]. Two hunks.
- **N4**: no hunk (done by E0; both passages removed).
- **N5** (F.2 "$s_0>K$" bullet): 823–824 [795–797]. One hunk.
- **N6** ((I-4) constants, Lemma C.3a, C.4 Step 1): 260–261 [232–233]; 350 [323–324]; 384 [358–359]. Three hunks.
- **N7** (C.2 parenthesis, F.3 last bullet): 308 [280–281]; 843 [816]. Two hunks.
- **N8** (header pins, E row (I-3)): 17 [13–16]; 764 [736]. Two hunks.
- **N9** (D.2 "Both are signed", G-1b deletion): 630–634 [606–608]; 880–881 [deleted]. Two hunks.
- **N10** (Proposition S, Proposition C(iv)): 582 [558]; 664 [638]. Two hunks.

Total: 7 + 4 + 2 + 2 + 1 + 3 + 2 + 2 + 2 + 2 = 27. Every hunk is accounted for.

## Per-row detail

### Check 2 (statement and status, per row)

- L-01: identical (276 chars); status "passed"; REVISIT absent.
- L-02: identical (144); "passed"; REVISIT absent.
- L-03: identical (56); "passed"; REVISIT absent.
- L-04: identical (354); "passed"; REVISIT absent.
- L-05: identical (255); "passed"; REVISIT absent.
- L-06: identical (138); "passed"; REVISIT absent.
- L-09: identical (470); "passed"; REVISIT absent.
- L-10: identical (116); "passed"; REVISIT absent. (Ledger cell reads `\|`, read as `|`: `$|S_0^{\mathcal C}|\le s_{\mathcal C}$`; THM1 Part B matches.)

### Check 4 (users cells)

- L-01 to L-06: "Thm D (density)" and "Cor M1 (many candidates)" both present in the users cell.
- L-09, L-10: "Cor M1 (many candidates)" present. "Thm D" is not required for these rows and is absent.

### Check 6 (pinned hashes; origin/main blob and worktree both give the same value)

| label | file (under `Theory_work/`) | expected | got |
|---|---|---|---|
| PD | `Dept/wave2/D/PROOF.md` | 917441014785cc60 | 917441014785cc60 |
| PM | `Dept/wave2/M/PROOF.md` | 92a063a7dd52b1b4 | 92a063a7dd52b1b4 |
| D12 | `Wave3/W3-DIST/lemmas/DIST12.md` | 111c31af7990b881 | 111c31af7990b881 |
| DES | `Dept/wave2/shared/L-DES.md` | 7574af0fb7d0be6d | 7574af0fb7d0be6d |
| SCA | `Dept/wave2/shared/L-SCALE.md` | 86da8d247fc6ef2e | 86da8d247fc6ef2e |
| X | `Wave3/W3-DIST/lemmas/X.md` | 15d23ee7a05e96a1 | 15d23ee7a05e96a1 |
| T | `Wave3/W3-DIST/work/B_transfer/T.md` | 193cdc8145e724e8 | 193cdc8145e724e8 |
| H | `Wave3/W3-DIST/work/B_transfer/H.md` | 1ca0d39c24eebd49 | 1ca0d39c24eebd49 |
| BRIDGE | `Dept/a6_snr/BRIDGE.md` | 86563dc1ff3c15e0 | 86563dc1ff3c15e0 |
| SCORE | `Dept/wave2/shared/L-SCORE.md` | a24fa9fec91f7b1d | a24fa9fec91f7b1d |

The header names exactly these 10 hashes (THM1 lines 5–16).

### Check 5, FLAG (THM1 line 3)

The ruling's E0 text (JUDGE_RULINGS line 84) replaces MERGED lines 3–7 with the quoted status paragraph. THM1 line 3 matches it except for these differences:

1. `` `dept/theory-t1` `eb155891` `` against the ruling's `` `dept/theory-t1` ‹commit› ``. The placeholder is filled with the correct commit (`eb155891` is "T1 phase 2 round 1: judge rulings"). The only difference is the backticks, which is a formatting point. This matches the placeholder treatment in the phase-1 check.
2. Inserted, not in E0: `(HQ sign-off under owner delegation)`, placed after "the signature of HQ and its two advisers".
3. Inserted, not in E0, before "Paths are relative to …": `Ledger checked against: `Theory_work/LEDGER.md` on main `50f6f42c` (the file last changed at `8b4974b5`, the commit named in Part B).`

Items 2 and 3 are text that the ruling does not authorise ("with the edits below and no other"). The judge should accept or strike them. Their facts check out: `origin/main` is `50f6f42c`, and `git log` shows `8b4974b5` as the last commit touching `Theory_work/LEDGER.md`.

### Check 7 (outside scope, noted only)

THM1 adds a heading "**Phase-2 additions (planning only; nothing was compiled).**" (line 978) and items L-Δ7 to L-Δ10 (lines 979–990). These do not appear in PROPOSAL §4 and are not part of the L-Δ1…L-Δ6 comparison.

## FLAGS

- **Check 5, THM1 line 3 (E0 status paragraph):** two phrases not in the ruling's E0 text: "(HQ sign-off under owner delegation)" and the sentence "Ledger checked against: …". Judge to accept or strike. The placeholder fill `eb155891` (backticked) is correct.

## FAIL detail

None.

## Overall

NOT CLEAN: 0 FAIL, 1 FLAG (check 5). Checks 1–4, 6 and 7 are PASS. The check is CLEAN if the judge accepts the E0 text of line 3 as it stands.
