LEDGER CHECK: NOT CLEAN (0 FAIL, 1 FLAG). Checks 1–5 and 7 are PASS. The one FLAG is check 6: §2.1 has no tag from L-11 onward, but its text (l.328–329) names L-11 onward and L-28 … L-33, L-43 as not used. This is a reference, not a use. If the judge accepts it as a reference, the check is CLEAN.

No prior ruling applies to this file. Mechanical check only; no mathematics was reviewed.

## Scope and commits

- Worktree: `C:\Users\felip\BVS-wt\T3`, branch `dept/theory-t3`. The brief named commit `8769ef89` (`T3 phase 1: PROPOSAL_FINAL (judge R2 nine items)`). HEAD is `902b095f`, which adds one line to `Theory_work/Dept/t3/STATE.md` only. `Theory_work/Dept/t3/phase1/PROPOSAL_FINAL.md` is byte-identical at `8769ef89` and at HEAD. The file checked is that of `8769ef89`. Working tree was clean before this file was written.
- Ruling: `Theory_work/Dept/t3/phase1/round2/JUDGE_RULINGS.md` §2, "What the Haiku ledger check must cover" (commit `4dbdacbf`).
- Ledger: `git fetch origin` run; `origin/main` = `0845c324`. `Theory_work/LEDGER.md` on main differs from the pin `bf5f9795` only by three added lines (Note 7 and its change-log line; commit `7464b947`). All ten rows L-01 … L-10 are identical in all seven columns at `bf5f9795` and on main.
- Signed Theorem 1: `Theory_work/Dept/t1/THM1.md` on main (`330e884d` → `origin/main`). Two hunks differ: the status line (l.3) and one sentence of D.3(iv) (l.706). Part A (l.29–142) is identical at `330e884d` and on main. The judge-ruled edits F-1 (§1.3(i)) and F-2 (§1.4 item (i)) are checked against this main text in check 7.
- Lock: `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` on main. Its blob equals the blob at `d7c14db3`. LF-normalised sha256, first 16 hex: `10a7c7d50a8d9b63` (v1.2).
- Scripts and extracted inputs (scratchpad): `C:\Users\felip\AppData\Local\Temp\claude\2ac972e182c56bf6\700530c8-085e-4299-9844-7f9a9b0d542a\scratchpad\` — `parse_ledger.py`, `check1_2.py`, `check5.py`, `check7.py`, `PROPOSAL.md` (from `8769ef89`), `LEDGER_bf5f.md`, `LEDGER_main.md`, `THM1_main.md`, `LOCKED_d7c.md`.

## Normalisation applied (and nothing else)

- Ledger cells: split on unescaped `|`; then `\|` read as `|` in every cell (rule from the brief). L-08 writes the norm bars as `\\|`; read by the rule these are `\|x_{\mathcal C}\|`, which is what the proposal writes.
- Proposal side: only the list prefix `- **L-xx.** ` is removed, in check 1. Nothing else is changed.
- Prose comparisons (check 7) split on whitespace: the words must be identical in order. Line breaks are not compared.

## Results

| # | item | result | detail |
|---|---|---|---|
| 1 | §1.2 (L-08, l.103) and §2.2 (L-01 … L-07, L-09, L-10; l.338–346) against the "Exact statement" cells | PASS | 10 of 10 exact string equality. Lengths: L-01 276, L-02 144, L-03 56, L-04 354, L-05 255, L-06 138, L-07 913, L-08 609, L-09 470, L-10 116. Same at `bf5f9795` and on main. |
| 2 | §2.1 tags; no NEW/CHANGES; status "passed" and no REVISIT for L-01 … L-10 | PASS | 12 tags (l.310–321), each begins "uses L-". No tag is NEW or CHANGES. The words "NEW: none. CHANGES: none" (l.323) are prose. Status cell is exactly `passed` for L-01 … L-10 at both pins. "REVISIT" appears in none of the cells of those ten rows. (§2.1 l.311 says "REVISIT discharged"; that is proposal text, not a ledger mark.) |
| 3 | Assumptions named in the statements against §2.1 rows | PASS | §1.2: A8 sampling clause and (a) → l.310; A8(b) → l.311. §1.3: A9′ → l.312; A10 → l.313; candidate A3 ($2\le\lvert\mathcal C\rvert\le n^A$) → l.316; candidate A4, A5, A6 → l.317–319; candidate A7′(a) → l.320; A7′(b) → l.321. Rows A1 (l.314, "through L-09") and A2 (l.315, "through L-10") are present as the brief allows. No §2.1 row the statements do not use. |
| 4 | Users cells | PASS | "Thm M (any law)" is in the L-08 cell. "Cor M1 (many candidates)" is in the cells of L-01 … L-07, L-09 and L-10 (all nine). Same at both pins. |
| 5 | §2.3: three L-08 block quotes against the L-08 Test cell; route per row | PASS | Quotes (l.380, 382, 384; 1897 + 1601 + 395 characters) joined with one space: 562 words, identical in order to the Test cell (3895 characters). Routes in §2.3 against the ledger Test of each row: L-08(a) F, L-08(b) L; L-01 F; L-02, L-04, L-05, L-06 L; L-03 F; L-07(a) and (b) L; L-09 F and L; L-10 L. Each route named is named in that row's Test ("Route F" in L-01, L-03, L-08, L-09; "Route L" in L-02, L-04, L-05, L-06, L-07, L-08, L-09, L-10). |
| 6 | §2.1 has no tag from L-11 onward; Theorem 3 round-1 line in the change log; L-08 Evidence names round-1 ruling and V-1 | FLAG | Tags: none from L-11 onward (PASS on the tag column). Change log on main, l.98: "Theorem 3 judge, phase 1 R1 (dept/theory-t3 15d95423)" is present. L-08 Evidence names "T3 phase 1 R1 JUDGE_RULINGS.md (dept/theory-t3 15d95423)" and "V-1". FLAG: l.328–329 (in §2.1): "Rows L-11 onward and the rows of Corollary 2G (L-28 … L-33, L-43) are not used." These are references to rows that are not used, not tags. Also l.380 mentions L-28 inside the verbatim L-08 Test quote (§2.3); that is the ledger's own text, matched by check 5, and it is outside §2.1. |
| 7 | Three comparisons (§1.3(i), §1.4 item (i), §1.2) | PASS | (a) §1.3(i), "Then the conclusion of" (l.128) to "only the constants." (l.137), 122 words, against `Dept/t1/THM1.md` on main, Part A §1.3 (l.76–90): identical, word for word. (b) §1.4 item (i), "(i) Under A10" (l.180) to "individual coefficients." (l.183), 73 words, against the plain English of Cor M1(i) in [LS] v1.2 (main `d7c14db3`, l.396–399) with "Thm D" read as "Theorem 1": identical. (c) §1.2 Theorem 3, "Assume A8(a)" (l.105) to "is covered." (l.116), 137 words, against [LS] v1.2 Thm M (l.340–351): identical. |

## Check 6 detail

- Tag column (l.310–321): the twelve tags are L-08 (×2), L-09, L-10, L-01 through L-09, L-02 through L-10, L-03, L-04, L-05, L-06, L-07 (×2). No L-11 or later.
- FLAG sentence (l.328–329): "Rows L-11 onward and the rows of Corollary 2G (L-28 … L-33, L-43) are not used." Under the rule for references this is a FLAG. The judge may accept it as a statement of non-use.

## FLAGS

- Check 6: `PROPOSAL_FINAL.md` l.328–329 (§2.1 prose) mentions L-11 onward and L-28 … L-33, L-43 as not used. Reference only; no tag. For the judge: accept or strike the sentence.
- Check 6 (aside, outside §2.1): l.380 contains "Same ruling as L-28" inside the verbatim L-08 Test quote. It matches the ledger and check 5 passes it.

## FAIL detail

None.

## Overall

NOT CLEAN: 0 FAIL, 1 FLAG (check 6, l.328–329). Checks 1–5 and 7 are PASS. CLEAN if the judge accepts the l.328–329 sentence as a reference to unused rows.
