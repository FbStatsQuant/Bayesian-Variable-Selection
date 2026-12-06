# BUNDLE_CHECK: final-signature bundle, Theorem 3 + Corollary 2

Mechanical check only (no mathematics). Checker: Haiku 5.5, effort high.
Worktree `C:\Users\felip\BVS-wt\T3`, branch `dept/theory-t3`, bundle commit `d9163327`, previous versions `7ebb9c85`, v1.2 lock `d7c14db3`.
Ruling: `Theory_work/Dept/t3/phase2/LS_V13_RULING.md`. Every comparison was done by Python scripts in the session scratchpad (`chk/c1` … `chk/c9`). Nothing was committed or pushed; this is the only file written.

Path notes (not defects):
- `Theorem 2` has no "Part A". Its signed statement is `THM2.md` §1.1–§1.4, and that is what Thm S was compared with.
- `COR3.md` lives at `Theory_work/Dept/cor3/COR3.md`, not under `Dept/t3/`.
- v1.2 lock hash recomputed: `10a7c7d50a8d9b63`, which matches the record.

## Results

| # | Check | Result | Basis (summary) |
|---|---|---|---|
| 1 | Lock v1.2 → v1.3: diff hunks and untouched text | **PASS** | 17 hunks: header 3, A8 1, Thm S 6, Thm M 3, Cor M1 4. §0, A1–A7′, A8 tail to §2, Thm D, Cor S1 and §3–§5 are character-identical. |
| 2 | Spans vs signed texts; Cor M1(i); v1.2 labels | **PASS** | Thm S spans 100% of signed words. Thm M statement 100%. Cor M1(i) identical to v1.2. Only documented differences remain. Every v1.2 label survives. |
| 3 | E-1, E-2, E-3; hash on line 3 of `LS_V13_DIFF.md` | **PASS** | E-1 and E-2 exact. E-3 applied in the record. Line 3 hash `c64ad819f6a14913` equals the LF sha256 (16 hex) of the final lock. |
| 4 | `COR3.md` vs `7ebb9c85` | **PASS** | Exactly 4 hunks (lines 3, 11, 19, 1152), each the §5 text word for word. Part A (lines 32–213) untouched. |
| 5 | `THM3.md` vs `7ebb9c85` | **PASS** | One hunk, the status paragraph. Equals §6.2 with ‹merge commit› kept. The "AGREE" verdicts are the fill the ruling asks for, sourced in `PHASE2_REPORT.md`. |
| 6 | `LEDGER.md` vs `7ebb9c85` | **FLAG** | Users cells, Note 7 and the change-log line 2 pass exactly. Change-log line 1 names `a130a434`, which is the phase-2 Haiku-ruling commit and does not contain `THM3.md`. |

**Overall: NOT CLEAN** (one FLAG, check 6; the fix is one token in `LEDGER.md` line 100). Details below.

---

## 1. Lock v1.2 → v1.3 (`Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md`)

- Hunks (difflib on lines, v1.2 `d7c14db3` vs v1.3 `d9163327`): 17. Each one maps to a section:
  - Header: L1 (title), L3 (status), L35 (insert of the v1.3 history bullet).
  - A8: L174–175, only the removal of "(used only for exact support)" from clause (b).
  - Thm S: L271, 274, 276, 282, 296, 312.
  - Thm M: L338 (heading), 352, 358.
  - Cor M1: L367, 383, 393, 400.
- Identical blocks (exact string compare): §0 (2781 chars), A1–A7′ (7916), the text from the end of A8 to §2 (6124), Thm D (2478), Cor S1 (2390), §3–§5 (1976).
- Cor M1(i) (the item from `- **(i)**` to `- **(ii)`): identical to v1.2 (889 chars).

## 2. Spans against the signed texts

Method: word-level diff. Signed text was passed through the §4 substitutions of `LS_V13_DIFF.md`; labels such as "(math)", "Theorem 3." and "(k)" were removed on both sides. Only signed words that do not appear in the lock are reported.

- **Thm S vs `THM2.md` §1.1–§1.4:**
  - Conventions (last three bullets of §1.1): 93/93 words.
  - (math), i.e. §1.2 statement: 115/115.
  - "Meaning of $O_P$": 52/52. The self-reference "([LS] note (5))" is removed, as the record's TS-4 specifies.
  - Plain English: 84/84.
  - Notes 6–7: 60/60, both under label (7).
  - Not copied, as the ruling §3.3 allows: notes 1–4 and 8. The §1.1 setting bullets belong to lock §0 and are outside the Thm S span.
- **Thm M vs `THM3.md` §A (§1.2):**
  - Statement: 180/180.
  - Plain English: 143/144. The one difference is the kept tag "(v1.1, G-b)", which the record specifies.
  - Notes 1–5: 391/391.
- **Cor M1 vs `THM3.md` §A (§1.3–§1.5):**
  - Hypotheses, (i) and (ii): 465/518 matched. Unmatched: the heading wording ("— Many candidates"); the signed meta-sentence describing (i), which is not lock text; "Then the conclusion" → "The conclusion" and the dropped "\tag{2}", both recorded in CM-i2.
  - Plain English: 325/325.
  - Notes 6–9 and 12: 459/627. The unmatched run is exactly notes 10–11 (commentary, not copied per the record). The "Thm S," run is an artefact of my substitution; the lock carries the record's §4 wording for note 4.
- **Labels:** every v1.2 label is still in v1.3 (counts are equal or higher): (1)–(7) including "note (5)" under Thm S, (math), (plain English), (i), (ii), (iii), (a), (b), "(v1.1, G-b)". Ten parenthetical remarks of v1.2 are gone (e.g. "(vacuous if $J_n=\emptyset$)", "(A6 still applies)", "(Fable memo 4.3)", "(remark after A9′)"). Each sat inside a rewritten Thm S, Thm M or Cor M1 span, and none is a label. "(remark after A9′)" survives as "(lock v1.2, remark after A9′)" in the Cor M1 plain English.

## 3. E-1, E-2, E-3; hash

- E-1: the status line now reads "(`Theory_work/Dept/t3/THM3.md`)" and the old "(`Theory_work/Dept/t3/`, `dept/theory-t3`)" is gone. The v1.3 history bullet reads "(THM3.md)"; "(dept/theory-t3)" is gone.
- E-2: the Thm S conventions heading equals the ruling text exactly (one occurrence). The display tag [Δ1] is kept.
- E-3: in `LS_V13_DIFF.md` §7, row `LEDGER.md`, L-08, column "Status in v1.3" holds the ruling text. `LS_V13_DIFF.md` changed in exactly five places: line 3 (hash), the status quote, the history quote, the E-2 quote, and the E-3 cell.
- Hash: LF sha256 of the final lock, first 16 hex, is `c64ad819f6a14913`, equal to the value on line 3 of `LS_V13_DIFF.md`. The ruling's pre-edit hash `48f5722ed4d2503b` appears nowhere in the bundle.

## 4. `Theory_work/Dept/cor3/COR3.md`

- Exactly four hunks, at lines 3, 11, 19 and 1152.
- Each new text is a substring of the corresponding §5 quote in the ruling (4/4 found exactly). Each old text is absent from the new file.
- Part A (`## A.` at line 32, next `## B.` at line 214) contains no hunk.
- `Dept/cor3/REVISIT_T3.md` is a new file in the bundle. It was outside the brief's checks and I did not compare it.

## 5. `Theory_work/Dept/t3/THM3.md`

- One hunk, the status paragraph (line 3). Nothing else changed.
- The new paragraph equals the §6.2 text with "‹merge commit›" kept.
- The only literal difference: "(advisers Fable AGREE / Astra AGREE)" where the ruling had "(advisers Fable / Astra)". The ruling says "Fill the advisers' verdicts as given". The verdicts appear in `phase2/PHASE2_REPORT.md` (lines 4 and 32), so this is the instructed fill.
- Note only: the paragraph says "Haiku ledger check CLEAN", citing `phase2/LEDGER_CHECK.md`. That file itself reads "NOT CLEAN (0 FAIL, 1 FLAG)". The judge's `phase2/HAIKU_RULING.md` closes the FLAG and makes the check CLEAN, so the wording matches the ruling's text.

## 6. `Theory_work/LEDGER.md`

- Rows L-01 … L-10 (lines 9–18): in all ten, only the "Theorems using it" column changed. Source, Exact statement, Test, Evidence and Status are identical.
- The §6.3 mapping applied to the old cells reproduces every new cell exactly. No seed label ("Thm D", "Thm S(a)", "Thm S(b)", "Cor S1", "Thm M (any law)", "Cor M1 (many candidates)") remains in a users cell.
- Note 7 (line 58): the old text is an exact prefix, and the appended text equals the §6.4 quote exactly (684 chars).
- Change-log line 2 (line 101): equals the §6.4 change line exactly.
- Change-log line 1 (line 100): equals the §6.3 text with `a130a434` in place of ‹final commit›.
- **FLAG:** the ruling's ‹final commit› is "the commit of `THM3.md` that is merged", and the line reads "final proof dept/theory-t3 a130a434". `a130a434` is `T3 phase 2: Haiku ruling (clean); phase 2 report (safe stop)`, and it changes only `STATE.md`, `HAIKU_RULING.md` and `PHASE2_REPORT.md`. It does not contain `THM3.md`. The commit that last carried the final proof text is `969c92d3` ("Theorem 3 + Corollary 2: final proof THM3.md"). `e1ed78b7` is the signed-status commit, and `d9163327` is this bundle. The old status in `7ebb9c85` cites `a130a434` as the "report" commit, so the value looks like a conflation. Suggested fix, for HQ to decide: put the commit that is actually merged, or `969c92d3` if the proof commit is meant, in place of `a130a434` at line 100. Not edited here.
