# Council R2 brief (FIX-ONLY): Appendix B round-2 fix package (G1–G10)

You are the same council seat as in R1. All the R1 rules hold: POLICIES §14 confines scratch, clones and worktrees to ROOT/.rc_tmp/<your-seat>/, never /tmp. Codex agents (Sol, Astra) never delete files and never write outside their own worktree. No git state changes. The only file you write outside your scratch is your review file.

R1 was package b16b3686, with reviews in COUNCIL_R1/ and triage in TRIAGE_R1.md. The Manager approved fixes T1–T6, listed in RESPONSE_R1.md. The R1 fixes are in ROOT/Theory_work/Dept/proofs_fix2/COUNCIL_R2/R2_DIFF.diff (git diff 426727e3..15d103bb on the package folder). The new package head is 15d103bb.
- Paper text changes only in T1 (05d l.257, l.266; fragments G4_05d_B18_*.tex) and T2 (fragment G4_05h_B11_proof.tex).
- T3–T6 change only PROOFS_FIXES_R2.md.

## Task (fix-only)
1. For each of T1–T6, mark your own R1 findings, and any other seat's finding you wish to, as RESOLVED, PARTIAL or NOT RESOLVED, with one line of reason.
2. A new issue counts only if it is a REGRESSION introduced by the R1 fixes or a FATAL error. Do not raise other new points.
3. Optional re-check: re-apply `tex/apply_package.py --with-lock` to a fresh copy and build, as in R1.

## Output
Write ROOT/Theory_work/Dept/proofs_fix2/COUNCIL_R2/<SEAT>.md:
- `SCORE: x.x/10` on the first line (the bar is ≥ 8.5);
- the resolution table;
- any regressions or fatal issues (or "none");
- your compile result.
Finish by replying with your SCORE line and your RESOLVED / PARTIAL / NOT RESOLVED counts.
