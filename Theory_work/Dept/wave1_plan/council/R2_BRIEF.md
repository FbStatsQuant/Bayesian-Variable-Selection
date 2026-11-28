# Plan Council: Round 2 brief (scoped fix-verification), 2026-11-28

You are the same council seat as in Round 1, on the same thread. **Owner directive (binding):** Round 2 checks ONLY
whether the Round 1 issues were fixed. Do not raise new issues; those belonged in Round 1. You score the fixes. Any new
point you notice goes in a separate NON-BLOCKING NOTE section, outside the verdict, and must not lower your scores.
(Handbook v2.0 §3: nitpick-driven score cuts are logged and ignored.)

Review and score only; never edit any file except your own review file; do not commit.

**POLICIES §14 (mandatory):** Codex agents (Sol 6.2, Astra 6.2) must NEVER delete files and must NEVER write or
redirect outside /home/fb31/BVS-wt/THEORY-DEPT (scratch goes in /home/fb31/BVS-wt/THEORY-DEPT/.rc_tmp/).
The same binds every seat: no /tmp, no deletions, no writes outside the worktree.

## What to read
1. Your own R1 review: `Theory_work/Dept/wave1_plan/council/R1_<SEAT>.md`.
2. `council/RESPONSE_R1.md`: the point-by-point response, with the Manager's binding rulings.
3. The diff: `git diff e75f67c5 <R2 commit> -- Theory_work/Dept/wave1_plan/` (the R2 commit is in your dispatch).
   Read the revised sections in the files as needed.
You may also check the other seats' findings in `R1_TRIAGE.md`, because merged findings were fixed together.

## What to check
For **each of your own R1 findings**: FIXED / PARTLY FIXED / NOT FIXED, with one line of evidence (file:line). For a
finding the Manager declined (NEON-11(1): the per-n spine is not mandatory), record "DECLINED BY RULING" and do not
score against it. Then check that the fixes did not break anything (a fix that introduces an error is in scope).

## Output
Write `Theory_work/Dept/wave1_plan/council/R2_<SEAT>.md`:
```
# Plan Council R2 — <SEAT>
Commit reviewed: <hash>
SCORE_STATEMENTS: x.x / 10   (bar 8.5)
SCORE_PLAN:       x.x / 10   (bar 8.0)
OPEN BLOCKING: <count>
## Fix verification
| R1 ID | Verdict | Evidence (file:line) | Remaining gap (if any) |
## Regressions introduced by the fixes (if any)
## NON-BLOCKING NOTES (new points; outside the verdict)
```
Final chat message: the two scores, the open-blocking count, and the file path only.
