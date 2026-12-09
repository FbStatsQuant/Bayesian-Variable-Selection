# Theorem 3 (`thm:mis`) Lean Project — Status

Branch: `lean/thm3` (seeded from `origin/lean/thm3` at `9ae4b5eb`)
Updated: `2026-12-09 13:10 CST`

## Milestones

| Phase | Item | Status | Notes |
|---|---|---|---|
| Setup | Checkout `lean/thm3` @ `9ae4b5eb`, NOTS setup (`/scratch/fb31/smc_lean/thm3`), `THM3/{BRIEF,PLAN,STATUS,SORRY_LIST}.md` | DONE | `squeue` checked; ≤1 job cap now, ≤1/team after ~13:45 CT (Thm 4 starting; 2nd only if total `smclean` ≤ 2) |
| CP1 | `ThmM/Statement.lean` + `Lean/CP1_thm3.md` + NOTS `check.sh --allow-sorry` | **SIGNED (HQ)** | Signed by HQ (`main @ b7d9fef5`, `lean/thm3 @ 3ca0a822`, Astra + Fable CP SIGN WITH CONDITIONS); `SmcBvs.thm_mis` frozen; all 3 conditions (LIL de Acosta step, F2 L¹ moments, `CP1_thm3.md` cleanups) satisfied |
| Wave 1 | `Statement.lean` (DONE), `ScoreF1.lean` (DONE, 551 lines, 0 sorry), `LILCore.lean` (DONE, 1076 lines, 0 sorry), `PostP.lean` (FIXING, 1125 lines, 0 sorry) | IN PROGRESS | `LILCore.lean` integrated (`d6f22e73`, verified clean); `W1-P-fix` wrapping up `PostP.lean` commit under Manager's NOTS-only rule |
| Wave 2 | `PopM0.lean` (DONE, 1123 lines, 0 sorry), `LimitsF2.lean` (DONE, 801 lines, 0 sorry), `LIL.lean` (INTEGRATED, 307 lines, 0 sorry) | DONE (UNCOMPILED LIL) | `PopM0.lean` (`76ee9e60`) & `LimitsF2.lean` (`5ea2be58`) verified; `LIL.lean` (`df93620c`) integrated, awaiting NOTS compile pass |
| Wave 3 | `PartII.lean` (INTEGRATED, 326 lines), `PartI.lean` (INTEGRATED, 502 lines), `PartIII.lean` (LAUNCHING), `Proof.lean`, CP3 self-audit | IN PROGRESS | `PartII.lean` (`843fe081`) & `PartI.lean` (`c3e10fd7`) integrated (0 sorry, awaiting NOTS); `W3-PartIII` launching |
| Final `check.sh` | NOTS staged FINAL-mode `check.sh` + `statement_guard.sh` | PENDING | Target: 0 sorry/admit/native_decide/axiom; all 15 `MAINS` clean |
| Freeze | Handed to Manager | NOT DONE | Lead stops at final report; Manager launches fresh Fable verifier, HQ freezes |
