# Theorem 3 + Corollary 2, phase 1, round 2: council brief (FIX-CHECK)

Same seats as round 1; you do not see the other reviews. **Do not edit the proposal.** Binding:
`Docs/HQ/THEORY_PROTOCOL.md`, routine item 5: from round 2 on, the council only checks whether the approved issues were
fixed; a new issue is allowed only if it breaks the theorem. Nitpicking is forbidden.

- Proposal: `Theory_work/Dept/t3/phase1/round2/MERGED.md` (worktree `C:\Users\felip\BVS-wt\T3`, branch `dept/theory-t3`).
- Approved issues: `phase1/round1/JUDGE_RULINGS.md` (J1-1, J1-2, N-1 … N-14, flags J-1 … J-3) and `phase1/round1/PACKAGE.md`.
- Your round-1 review: `phase1/round1/REVIEW_C?.md` (your own seat letter). The merge's fix table is §R/§M2.1; the signed-text
  diff against round 1 is §M2.3 (13 hunks, each mapped to a ruling item).
- Ledger on main (`bf5f9795`; `7464b947` adds only Note 7 on Corollary 2G). Signed Theorem 1 + Corollary 2(i): `Dept/t1/THM1.md`;
  `Dept/wave1_plan/LOCKED_STATEMENTS.md` v1.2 (main `d7c14db3`). Do NOT read `DRAFT_*.md` or other seats' reviews.

## Check
1. Each approved issue: FIXED / NOT FIXED, with location. J1-1 (note 3: A8(b) sufficient, necessity not claimed) and
   J1-2 (§7 Lean delta) first.
2. The statement-side edits (§M2.3): each hunk comes from a ruling item and changes no mathematics; Theorem 3 (i)–(iii)
   and the $f_0$ paragraph unchanged; Corollary 2(i) word for word the signed THM1.md text.
3. Two flags for the judge (comment only if something is wrong): F-1, the §1.3(i) source parenthesis citing THM1.md and
   [LS] v1.2 (manager-ordered, outside the ruling); F-2, the plain-English lead of item (i) vs [LS] v1.2 wording.
4. Did any fix break anything?

## Output
Write ONLY `phase1/round2/REVIEW_C?.md` (your seat letter). First line `Overall: <one sentence>`, then a table of
issue → FIXED / NOT FIXED, then any remark `<SEAT>-R2-1`, … with suggested level `[important]` (only if it breaks the
theorem) or `[minor]`. Do not commit or push.
