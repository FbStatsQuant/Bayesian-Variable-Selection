# Council R2 brief (fix-only): A6 bounded signal-to-noise ratio, LOCK v1.1

ROOT = /home/fb31/.t3/worktrees/Bayesian-Variable-Selection/t3-ab93cc84-b2776f4d6c98677c (branch `dept/theory-a6snr`)

R1 scores: Opus 8.6, Sol 8.4, Neon 8.3 (bar 8.5 at every seat). The Manager approved fixing every finding.

## Rules (hard; same as R1)
- POLICIES §14: scratch, clones and worktrees only under `<your worktree>/.rc_tmp/` (here `ROOT/.rc_tmp/<your-seat>/`); never /tmp. Codex agents (Sol, Astra) never delete files and never write outside their own worktree.
- No `git checkout`, `git switch`, `git commit`, `git push`, `git stash` or other state-changing git. Read-only git is fine.
- The only file you write outside `ROOT/.rc_tmp/<your-seat>/` is your R2 review file. No PDF outside your scratch. No Lean.

## What to review
- The fixes: `git diff e3a3ad85 92890878 -- Theory_work/Dept` (R1 state → fixed state).
- The response: `Theory_work/Dept/a6_snr/COUNCIL_R1/RESPONSE_R1.md` (what was done for each finding of all three seats).
- Manager ruling on the hand-off of G-a and G-b to the paper (binding, not under review): one fragment for G-a,
  `LOCK_03_Ga_remark.tex` at `03_theory.tex` l.518; the G-b prose stays with the Writing team, with every G-b site of
  the paper listed by line in `CHANGES.md` §4 together with the lock v1.1 text that governs it. Fragments for the G-b
  prose were declined.
- Rebuild if you wish, as in R1 (`apply_package.py … --with-lock` on a fresh copy of the paper at `0fd2cb7c`).

## This round is fix-only
1. For **each of your own R1 findings**: RESOLVED / PARTIAL / NOT RESOLVED, with one line of evidence (file and line).
2. You may also check the fixes made for the other seats' findings (they are in the same diff).
3. Raise a **new** issue only if it is a regression introduced by the fixes, or a fatal error. Mark it
   `R2-<SEAT>-<k> [BLOCKING|MAJOR|MINOR]`. No new wording or style points on text that R1 did not flag.
4. Give a new score for the package as it now stands.

## Output
Write `ROOT/Theory_work/Dept/a6_snr/COUNCIL_R2/<SEAT>.md` (SEAT = OPUS, SOL or NEON): first line `SCORE: x.x/10`
(PASS bar ≥ 8.5); then the status of each of your R1 findings; then any new R2 issue; then your compile result if you
rebuilt. Finish by replying with your SCORE line, the count RESOLVED / PARTIAL / NOT RESOLVED, and the count of new
issues by severity.
