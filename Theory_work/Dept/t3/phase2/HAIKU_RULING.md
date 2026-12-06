VERDICT: both points of check 3 and the formatting note are ACCEPTED, with no edit to `THM3.md` or to the ledger. The phase-2 ledger check is CLEAN.

# Theorem 3 + Corollary 2, phase 2: judge ruling on the Haiku ledger check

Judge: Fable 5.2, effort high, 2026-12-06. Read: `phase2/LEDGER_CHECK.md` (`dept/theory-t3` `f1a4267e`; 0 FAIL,
1 FLAG; checks 1, 2 and 4–8 PASS); `THM3.md` at `969c92d3`, header and Part B (l.257–293); item 3 of my check list
(`phase2/round1/JUDGE_RULINGS.md`, `79f5321f`); the users cell of L-02 on main.

## 1. Check 3(a), l.276, "Rows L-11 onward are not used": accept

Item 3 of my list says that a sentence that names another row to say it is not used is not a use and is not to be
flagged. This is that sentence, and it is true: Part B lists L-01 … L-07, L-09, L-10, and L-08 is quoted in §1.2.
Same ruling as in phase 1 (`phase1/HAIKU_RULING.md`). Nothing changes.

## 2. Check 3(b), "$1\le|S_0^{\mathcal C}|$" in §1.3(ii) has no ledger row: accept

It is a case condition on the target, not an assumption on the law, and it needs no row.
- A10 (row L-10) allows $|S_0^{\mathcal C}|\in\{0,\dots,s_{\mathcal C}\}$. Part (ii) is stated for the case
  $|S_0^{\mathcal C}|\ge1$ and claims nothing when the target is empty; part (i) covers the empty target.
- It is the condition "$1\le s_0\le s$" of the signed Theorem 2, read for the candidate problem. Theorem 2 has no
  row for it either: the ledger records it as the qualifier "($s_0\ge1$)" in the users cell of L-02, and row L-07(a)
  says "used with $s_0\ge1$".
- The phase-1 file said the same ("a restriction on the target, inherited from Theorem 2"), and the statement was
  signed with it.

No edit. No NEW row.

## 3. The formatting note (E0.2): accept

My block had the placeholder "‹commit›"; `THM3.md` has `79f5321f` in backticks, as every other commit in that
sentence is written. `79f5321f` is the commit that carries the ruling, which is what the placeholder stands for.
A placeholder fill, not a text change.

## 4. Result

With this ruling the phase-2 ledger check is **CLEAN**: 0 FAIL, 0 open FLAG, checks 1–8 pass. No file changes, so
no new check is needed. Theorem 3 + Corollary 2 are ready for the signature of HQ and its two advisers. At the
signature the status paragraph of `THM3.md` is updated, as for Theorem 1; that is not a hunk of this check.
