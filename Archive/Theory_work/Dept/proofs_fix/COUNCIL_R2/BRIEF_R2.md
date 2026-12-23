# Council R2 brief (fix-only)

ROOT = /home/fb31/.t3/worktrees/Bayesian-Variable-Selection/t3-854b1c39-49907dc7c255e4bf (branch dept/theory-proofsfix @ 7a652fbd).

Same seat, same rules as R1 (COUNCIL_R1/BRIEF_R1.md). POLICIES §14: scratch, clones and worktrees only under <your worktree>/.rc_tmp/ (ROOT/.rc_tmp/council-<seat>/). Never /tmp. Codex agents (Sol, Astra) must never delete files or write outside their own worktree. Do not run git checkout/switch/commit/push/stash.

**Scope: fix-only.** Verify the R1 triage items T1–T9 (ROOT/Theory_work/Dept/proofs_fix/TRIAGE_R1.md; how each was done: RESPONSE_R1.md).
- Diff of the package from 2575f71b (R1 state) to 7a652fbd: COUNCIL_R2/R2_DIFF.diff (paper_core.diff excluded; it was regenerated — `git diff 2575f71b 7a652fbd -- Theory_work/Dept/proofs_fix/tex/paper_core.diff` if you want it).
- Mark each of T1–T9 RESOLVED / PARTIAL / NOT RESOLVED with one line of reason.
- Raise a NEW issue only if it is a regression introduced by these fixes, or fatal. No new nitpicks.
- Optional quick checks: re-run tex/apply_package.py on a fresh copy (it now checks SHA-256 vs c4255bef) and compile; `patch -p1 < tex/paper_core.diff` from a copy of the writing root.

**Output:** ROOT/Theory_work/Dept/proofs_fix/COUNCIL_R2/<SEAT>.md (FABLE / ASTRA / NEON):
first line `SCORE: x.x/10` (PASS bar ≥ 8.5 and no NOT RESOLVED); then T1–T9 verdicts; then any regression/fatal items as `R2-<SEAT>-<k> [BLOCKING|MAJOR|MINOR] location — issue — fix`. Reply with the SCORE line and the T verdict counts.
