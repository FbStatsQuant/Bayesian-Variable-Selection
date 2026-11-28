# Council D-R3 brief: Thm D, FIX-ONLY, last round (Lead-D, Wave 2)

**Rounds 2 and 3 are FIX-ONLY. Reviewers verify the earlier findings as RESOLVED / PARTIAL / NOT RESOLVED. A new issue is
allowed only if it is a regression or a fatal error; anything else goes in a non-blocking note that cannot lower scores.**

**POLICIES §14 (binding): never delete any file; never write or redirect output outside this worktree; scratch only
in `<worktree>/.rc_tmp/`; no /tmp.** Do not commit or push. Write exactly one file: `Theory_work/Dept/wave2/D/council/R3_<seat>.md`
(seat = opus | sol | neon).

**This worktree is shared with the lead and the other seats. Do not run `git checkout`, `git switch`, `git reset` or
`git stash`.** The working tree is already at the commit under review. Read with `git diff` and `git show`.

## Why this round
D-R2 (`council/R2_<seat>.md`, triage `council/TRIAGE_R2.md`) found the four R1 fixes RESOLVED and one blocker,
SOL-R2-1. The Manager ruled ANOTHER ROUND and adopted two items. Astra wrote the fix text, and Fable and Lead-D
cross-checked it (`council/RESPONSE_R2.md`; `FIX_R2_astra.md`, `XFIX_R2_fable.md`). This round checks that fix only.

## Scope: the diff `b956761d` → `d641e265` (branch `dept/theory-w2-D`)
```
git diff b956761d d641e265 -- Theory_work/Dept/wave2/D/PROOF.md Theory_work/Dept/wave2/D/STATUS.md Theory_work/Dept/wave2/shared/
```
It is 5 lines in 3 files. (The `council/` files in that range are records, not under review.)

Verify these two adopted D-R2 findings against the diff:
1. **SOL-R2-1 (also OPUS N3, NEON note 3).** The O-E2 closure is now consistent. `shared/L-SIZE.md:112` and
   `D/STATUS.md:59–61` no longer say that E2(ii) is unchecked or that a check is still needed. Check the new text against
   the facts: `D/council/LINECHECK_sol.md` §9 (l.76–78) verified E2(ii) at source sha `1497376391655759`; LC-A
   (`Theory_work/Wave3/W3-T03ACC/reviews/LC_A_line_check_sol.md:22,108`) did not check E2(ii) or E1(c); E1(c) is unchecked
   and outside the L-SIZE-E interface.
2. **Duplicate sentence (OPUS N1, SOL note, NEON note 1).** `D/PROOF.md` §12 now has one copy of "Every step is written
   here or cited at a checked sha."

Regression check: the diff changes no statement, bound, constant, sha, interface row or proof step.

Not in scope: the header text "no R2" (the Manager ruled that the D-R3 check-record line covers it) and OPUS N4
(declined).

## Output (`R3_<seat>.md`)
- Header: the seat model, the date, and the LF-normalised sha256 prefixes (`tr -d '\r' | sha256sum | cut -c1-16`) of
  PROOF.md, STATUS.md and L-SIZE.md at `d641e265` (expected: `5226163ff8c0322d`, `22b552730bc37657`, `49e03df1c9c9d42e`).
- For each of items 1–2: RESOLVED / PARTIAL / NOT RESOLVED, with file:line evidence.
- Regressions and fatal errors, if any: give each an ID `<SEAT>-R3-n`, mark it BLOCKING, and give exact old→new text.
- Non-blocking notes, if any. They cannot lower scores.
- Scores 0–10: **correctness** and **completeness/rigour** of the proof as it now stands.
- Last line: `SCORES: correctness X, rigour Y; blocking: n; items: <R/P/N per item 1–2>`.

Your final message: that SCORES line and the path, nothing else.
