# REVISIT LEDGER CHECK: NOT CLEAN (0 FAIL, 7 FLAG)

Checked: Corollary 3, REVISIT after the signature of Theorem 1, `Theory_work/Dept/cor3/REVISIT_T1.md` §5 items 1–8 (with the §3a addendum for item 8). Mechanical only; no mathematics. Haiku 5.5 ledger checker, effort high. No subagents. Nothing committed or pushed.

## Files and commits

- Edited file: `Theory_work/Dept/cor3/COR3.md` on `dept/theory-cor3`, commit **8c6667a4** (worktree `C:\Users\felip\BVS-wt\COR3`, clean). sha256(16, LF) `3795590ccc9ef0e9`.
- Previous version: `COR3.md` at main **82dfc41c**, sha256(16) `e126a04ffe82b1aa` (as REVISIT §0 states). The same blob is at the parent d6a483d1.
- Ledger: `Theory_work/LEDGER.md` on **origin/main 7464b947** (`git fetch origin` run first; main has moved on from 82dfc41c). sha256(16) `99babcd17cea9810`.
- THM1: `Theory_work/Dept/t1/THM1.md` at dcd1fdb3 (same as main) `07ada8adee26ae34`; at 1a490eb3 `53242f532df05446`; at the signature merge 330e884d `53242f532df05446`.
- [LS]: `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` v1.2 at main 7464b947 `10a7c7d50a8d9b63` (the worktree copy is identical); v1.1 at 97b9b890 `750278434503e4d0`.
- Comparators: `phase1/PROPOSAL_FINAL.md` (worktree) `cdfc5d6d542bb733`; `phase2/round2/JUDGE_RULINGS.md` (worktree) `642a8b0c129fa47a`.
- Scripts (scratch, not in the repo): `C:/Users/felip/AppData/Local/Temp/claude/2ac972e182c56bf6/4489b6c4-fa96-4433-90a9-e1e3134ee7bf/scratchpad/chk/` (`edits.py`, `parta.py`, `note3b.py`, `disp3.py`, `pins.py`, `item7d.py`).

## Normalisation (only these; nothing else)

1. Whitespace runs collapsed. Line wraps and block-quote markers `>` ignored (markup).
2. Part A heading levels shifted by one (`##` in PROPOSAL_FINAL = `###` in COR3).
3. Ledger cells: a table-escaped `\|` is read as `|`, applied once (REVISIT §5 item 7).
4. `cand.` for `candidate form` is not a difference (REVISIT §5 item 7).
5. Display comparisons: whitespace-insensitive, and also exact, with `\tag{2}` removed.

## Results

| # | §5 item | Result | Detail |
|---|---|---|---|
| 1 | Every edit applied exactly (R-1…R-19 new present, old absent; R-20 eleven sentences) | FLAG | 20 edits applied. R-1–R-5 and R-7–R-19 PASS. R-6: its new text is present only with the refreshed pin `07ada8adee26ae34 @ dcd1fdb3` (known, manager-directed). R-11: the sentence "The display is display (2) … copied without its tag." (REVISIT l.119) is absent. R-20: 11 sites, each only `Lemma D⁺`→`Corollary 2(i)`. |
| 2 | Nothing else changed; every diff hunk maps to R-1…R-20 | PASS | 32 hunks, all mapped (table below). Applying R-1…R-20 to the 82dfc41c text reproduces the 8c6667a4 text exactly, normalised, with the refreshed pin in R-6. |
| 3 | Part A = PROPOSAL_FINAL §0, §1.1–§1.7, except note 3 of §1.5 and R-8(b), R-9, R-10 | PASS (FLAG on R-7 wording) | 29 blocks each: 25 equal. The 4 that differ are exactly the expected ones (§0 first bullet R-8(b); §1.3 (II-a) R-9; §1.5 note 3; §1.7 (II-a) row R-10(a),(b)). Note 3 equals the JUDGE_RULINGS §7 option text (793 characters, equal). Headings: 9/9 shifted by one, same text. FLAG: R-7 says there is a text-only edit at "§0, first line 'For the owner'". That line is identical to PROPOSAL_FINAL, and no edit touches it. The §0 change is R-8(b). |
| 4 | C.6 input display = THM1 display (2), no tag | PASS | Exact string equal (147 characters) to `THM1.md` line 85 with `\tag{2}` removed. |
| 5 | Strings | PASS | "Lemma D⁺" occurs exactly 4 times: header (R-2), §0 bullet (R-8(b)), C.6 history (R-11), F-7 (R-17). Zero occurrences of "§3.4", "L-SCALE", "DIST-1", "D-3.1(c2)", "R-M1(a)–(d)", "derivation line 4", "Pinned lemma", "[LS] v1.1", "tag{2}". |
| 6 | Pins: sha256(16) at the commit named | FLAG | All pins match their files (table below). FLAG 6a: THM1 changed after 1a490eb3 in two places: the SIGNED status line, and the D.3(iv) text (b16b0450; judge ACCEPT, `SIGNATURE_LEDGER_RULING.md` §4). Reported for the judge as §5 item 6 requires. The change is outside §1.1–§1.3 and note 2, so by R-6's own rule it does not trigger REVISIT. FLAG 6b: the header says "main `330e884d`" next to `07ada8adee26ae34 @ dcd1fdb3`. At 330e884d the file is `53242f532df05446`, the signed text. The hash–commit pair is correct; the "main" label is stale. |
| 7 | Ledger: Part B rows, tags, users (JR §6.1–6.3) on main 7464b947 | FLAG | 7.1 PASS: 10/10 statements equal under the `\|` rule. 7.2 PASS: tags are L-01…L-10 only, plus "L-28 onward" once in the header. 7.3 PASS for L-01 (via A9′), L-02 (via A10), L-03…L-06 (Part II, cand.), L-08 ((a) Part I, (b) (I-b)), L-09 and L-10 (Part II); no other row names Corollary 3. FLAG L-07: ledger reads "(II-b), cand., (a) and (b)", JR expects "parts (a) and (b)"; the word "parts" is absent. FLAG status: all ten rows read `passed` on main. The JR §6.1 wording for L-08, "passed; Thm M REVISIT (wording only)", is no longer on main (ledger change bf5f9795). Ledger-side and informational. |
| 8 | [LS] v1.2 (a)–(d) | PASS | (a) header says v1.2. (b) 7 diff hunks against v1.1, all in the header, the change history, Thm D, or Cor M1(i); none touches §0, A1–A10, Thm M, Cor M1(ii), Thm S, or the remark after A9′. (c) Cor M1(i) display equals THM1 display (2), exact after the tag is removed. (d) "[LS] v1.1" absent in COR3; "(v1.1)" appears only after [PD] and [DES] (line 12). |

**Overall: NOT CLEAN.** No FAIL. Seven FLAGs need a decision before COR3.md is accepted:

1. R-6 pin: the refreshed `07ada8adee26ae34 @ dcd1fdb3` is in the file, not `53242f532df05446 @ 1a490eb3`. Expected from the manager's refresh. Manager to confirm.
2. R-11: the trailing sentence "The display is display (2) of [T1] §1.3, copied without its tag." is not in COR3.md. Manager to insert it or confirm it is dropped.
3. R-7 header: names a §0 first-line edit that is not made. Manager to fix the wording.
4. Header label: "main `330e884d`" should match the pinned hash's commit (`dcd1fdb3`), or the hash should be the signed one. Manager to fix.
5. THM1 changed beyond the status line (D.3(iv), b16b0450). For the judge. Already accepted in `SIGNATURE_LEDGER_RULING.md` §4.
6. L-07 wording: "parts" not written in the ledger's Theorems cell. Ledger owner, cosmetic.
7. L-08 status on main is `passed`, not `passed; Thm M REVISIT (wording only)`. Ledger owner, informational.

Known facts, as the brief lists them: the THM1 pin refresh is applied (FLAG 1); the two THM1 changes are reported (FLAG 5); the ledger's Note 7 and change-log lines are not row text, and the rows COR3 quotes still match (item 7.1). The Theorems cells on main also differ from f70f7863 only by two signature renames, "Corollary 3 (phase 1, proposed)"→"Corollary 3" and "Corollary 2G (B1, proposed)"→"Corollary 2G". Those were not made by this REVISIT.

## Item 2: hunk map (REVISIT line numbers, 82dfc41c → 8c6667a4)

| Old lines | Edit |
|---|---|
| 3 | R-1 |
| 5–6 | R-2 |
| 8 | R-3 |
| 12 | R-4(a) |
| 14–15 | R-4(b) |
| 17 | R-5 |
| 21–27 | R-6 |
| 37 | R-7 (placement), R-8(a) (heading) |
| 53–55 | R-8(b) |
| 103–104 | R-9 |
| 219 | R-10(a), R-10(b) |
| 228, 230, 232 | R-20 (A9′, A3, A5 rows) |
| 563–594 | R-11 |
| 601 | R-12 |
| 612, 615–616, 629, 631, 637, 639 | R-20 |
| 776–778 | R-13(a), R-13(b) |
| 1046–1048 | R-14(a) |
| 1053–1054 | R-14(b), R-14(c) |
| 1075 | R-15 |
| 1084–1085 | R-16 |
| 1104 | R-20 |
| 1158–1159 | R-17 |
| 1162 | R-18 |
| 1184–1186 | R-19(a), R-19(b) |
| 1189–1190 | R-19(c) |

R-7 is placed after a blank line in the file. That is markup, and the normalised comparison passes.

## Item 6: pins (`sha256(16)` LF, at the named commit)

| Pin | Commit | Computed | Header says | Result |
|---|---|---|---|---|
| [DES] | 97b9b890 | 7574af0fb7d0be6d | 7574af0fb7d0be6d | MATCH |
| [SC] (`Dept/wave2/shared/L-SCORE.md`) | 3def1282 | a24fa9fec91f7b1d | a24fa9fec91f7b1d | MATCH |
| [HL] | 386c1992 | d37295316eda3ac8 | d37295316eda3ac8 | MATCH |
| [PM] Lemma M0 / R-M1(a) | 97b9b890 | 92a063a7dd52b1b4 | 92a063a7dd52b1b4 | MATCH |
| [PD] Lemma D-3.1(b) | 97b9b890 | 917441014785cc60 | 917441014785cc60 | MATCH |
| THM1 | dcd1fdb3 | 07ada8adee26ae34 | 07ada8adee26ae34 | MATCH (FLAG 6a, 6b) |
| THM1 (R-6 text, not in the file) | 1a490eb3 | 53242f532df05446 | not in the file (the file has the refreshed pin) | MATCH at 1a490eb3 (the R-6 text as written); FLAG 1 |

## Item 7: rows and users

| Row | Ledger "Theorems using it" (Corollary 3 part) | COR3 Part B "Used by" | Result |
|---|---|---|---|
| L-01 | via A9′ | A9′ | PASS |
| L-02 | via A10 | A10 | PASS |
| L-03 | Part II, cand. | A3, candidate form | PASS (cand.) |
| L-04 | Part II, cand. | A4, candidate form | PASS (cand.) |
| L-05 | Part II, cand. | A5, candidate form | PASS (cand.) |
| L-06 | Part II, cand. | A6, candidate form | PASS (cand.) |
| L-07 | (II-b), cand., (a) and (b) | A7′(a), A7′(b): (II-b) | FLAG ("parts" absent) |
| L-08 | (a) Part I, (b) (I-b) | A8(a), A8(b) | PASS |
| L-09 | Part II | A9′ | PASS |
| L-10 | Part II | A10 | PASS |

Part B's Ledger ID column agrees with the aliases (A8(a)→L-08 (a), A8(b)→L-08 (b), A9′→L-09, A10→L-10, A3…A6→L-03…L-06, A7′(a)→L-07 (a), A7′(b)→L-07 (b)).

## Item 8: [LS] v1.2 diff against v1.1

- v1.1 at 97b9b890 `750278434503e4d0`; v1.2 at main 7464b947 `10a7c7d50a8d9b63`.
- Hunks (v1.1 → v1.2): 1 (title, header); 3 (status, header); after 29 (change-history entry); 239 → 244 (Thm D heading); 241–246 → 246–259 (Thm D (math) and (plain English)); 361–362 → 374–382 (Cor M1 (i), statement); 376–378 → 396–399 (Cor M1 (i), plain English).
- Cor M1(i) display in v1.2 equals THM1 display (2) exactly (tag removed).
- Phrase check: THM1 §1.4 says "it says nothing about individual coefficients", split across a line break. This supports R-10(b).
