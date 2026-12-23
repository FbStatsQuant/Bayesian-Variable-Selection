VERDICT: the two phrases in the status paragraph are accepted as part of E0; the Part I additions need nothing. No edit to `THM1.md` or to the ledger. The ledger check is CLEAN.

# Theorem 1, phase 2: judge ruling on the Haiku ledger check

Judge: Fable 5.2, effort high, 2026-12-06. Read: `phase2/LEDGER_CHECK.md` (0 FAIL; 1 FLAG, check 5; a note under
check 7) at `dept/theory-t1` `ad7622d8`; `THM1.md` l.3 and Part I; `phase2/round1/MERGED.md` Part I; my
`phase2/round1/JUDGE_RULINGS.md` (`eb155891`).

## 1. Check 5 (THM1 l.3, the status paragraph): both phrases accepted

- **"(HQ sign-off under owner delegation)".** Status only. It says who signs, and it agrees with the phase-1 line in
  the same paragraph ("phase 1 signed by HQ under owner delegation").
- **"Ledger checked against: `Theory_work/LEDGER.md` on main `50f6f42c` (the file last changed at `8b4974b5`, the
  commit named in Part B)."** Provenance only. I confirmed both facts: main is `50f6f42c`, and `8b4974b5` is the last
  commit that touched the ledger. The Haiku check ran against that state.
- Neither phrase is in Part A or Part B, neither changes a step, and both were added at the manager's instruction.

**Ruling: accept; nothing is struck.** Read E0 of `phase2/round1/JUDGE_RULINGS.md` as containing these two phrases.
The sentence "with the edits of that ruling and no other" stays true with this ruling on record.

The placeholder fill (`eb155891`, in backticks) is correct, as in phase 1.

**Check 5 is reclassified PASS.** With it the check has 0 FAIL and 0 FLAG.

## 2. Part I, "Phase-2 additions" (L-Δ7 … L-Δ10): nothing needed

- They are not new in `THM1.md`. Part I of `THM1.md` is identical to Part I of `phase2/round1/MERGED.md` (I diffed
  the two), which the three seats reviewed; seat CF reported that L-Δ7 … L-Δ10 match the proof.
- My check item 7 compared L-Δ1 … L-Δ6 with phase-1 §4 on purpose: those six are the delta of the signed
  statement. L-Δ7 … L-Δ10 are planning notes for the Lean Department on how the phase-2 proof maps to the Lean
  files. They state no statement change, and the heading says "planning only; nothing was compiled".

## 3. Line for the manager

Add under the first line of `phase2/LEDGER_CHECK.md`:

> Judge ruling (`phase2/HAIKU_RULING.md`): check 5, the two phrases in the status paragraph of `THM1.md` l.3 are status and provenance only; accepted as part of E0, no edit. Part I, L-Δ7 … L-Δ10 are unchanged from the reviewed `MERGED.md` and need nothing. Check CLEAN.

At the signature the status line is replaced by the signed status, as for Theorem 2 and Corollary 3. That is
bookkeeping and needs no further ruling.
