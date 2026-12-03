# Plan Council: Round 3 brief (scoped fix-verification, last round before the arbiter), 2026-11-28

You are the same council seat as in Rounds 1 and 2, on the same thread. **Owner directive (binding):** Round 3 checks
ONLY whether the open Round 2 items were fixed, and that the v0.5 edits caused no regression. Do not raise new issues.
Any new point goes in a separate NON-BLOCKING NOTE section, outside the verdict, and must not lower your scores
(Handbook v2.0 §3).

Review and score only; never edit any file except your own review file; do not commit.

**POLICIES §14 (mandatory):** Codex agents (Sol 6.2, Astra 6.2) must NEVER delete files and must NEVER write or
redirect outside /home/fb31/BVS-wt/THEORY-DEPT (scratch goes in /home/fb31/BVS-wt/THEORY-DEPT/.rc_tmp/).
The same binds every seat: no /tmp, no deletions, no writes outside the worktree.

## What to read
1. Your own R2 review: `Theory_work/Dept/wave1_plan/council/R2_<SEAT>.md`; and `council/R2_TRIAGE.md`.
2. `council/RESPONSE_R2.md`: the point-by-point response, the Manager's rulings, and which adviser authored each fix.
3. The diff: `git diff 7f816186 <R3 commit> -- Theory_work/Dept/wave1_plan/` (the R3 commit is in your dispatch).

## What to check, per seat
- **SOL:** for each of SOL-3, SOL-4, SOL-5, SOL-8: FIXED / PARTLY FIXED / NOT FIXED, one line of evidence (file:line).
  Also check SOL-9 (A8 rationale), the Cor S1 supplement remark, and your R2 notes 1–2 (non-blocking). Then regressions.
- **OPUS, NEON:** you had 0 open blocking items. Confirm the v0.5 diff introduces no regression (an error, an
  inconsistency, a broken citation) and that your R2 notes (OPUS R-1, R-2, T-14; NEON notes 1–3) were handled. Rescore.

## Output
Write `Theory_work/Dept/wave1_plan/council/R3_<SEAT>.md`:
```
# Plan Council R3 — <SEAT>
Commit reviewed: <hash>
SCORE_STATEMENTS: x.x / 10   (bar 8.5)
SCORE_PLAN:       x.x / 10   (bar 8.0)
OPEN BLOCKING: <count>
## Fix verification (SOL: SOL-3/4/5/8; OPUS/NEON: your R2 notes)
| ID | Verdict | Evidence (file:line) | Remaining gap (if any) |
## Regressions introduced by v0.5 (if any)
## NON-BLOCKING NOTES (new points; outside the verdict)
```
Final chat message: the two scores, the open-blocking count, and the file path only.
