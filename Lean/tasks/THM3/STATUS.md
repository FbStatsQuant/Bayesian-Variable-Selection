# Theorem 3 (`thm:mis`) Lean Project — Status

Branch: `lean/thm3` (seeded from `origin/lean/thm3` at `9ae4b5eb`)
Updated: `2026-12-09 14:18 CST`

## Milestones

| Phase | Item | Status | Notes |
|---|---|---|---|
| Setup | Checkout `lean/thm3` @ `9ae4b5eb`, NOTS setup (`/scratch/fb31/smc_lean/thm3`), `THM3/{BRIEF,PLAN,STATUS,SORRY_LIST}.md` | DONE | `squeue` checked; ≤1 job cap now, ≤1/team after ~13:45 CT (Thm 4 starting; 2nd only if total `smclean` ≤ 2) |
| CP1 | `ThmM/Statement.lean` + `Lean/CP1_thm3.md` + NOTS `check.sh --allow-sorry` | **SIGNED (HQ)** | Signed by HQ (`main @ b7d9fef5`, `lean/thm3 @ 3ca0a822`, Astra + Fable CP SIGN WITH CONDITIONS); `SmcBvs.thm_mis` frozen; all 3 conditions (LIL de Acosta step, F2 L¹ moments, `CP1_thm3.md` cleanups) satisfied |
| Wave 1 | `Statement.lean` (DONE), `ScoreF1.lean` (DONE, 551 lines), `LILCore.lean` (DONE, 1076 lines), `PostP.lean` (DONE, 1124 lines) | **ALL 4 COMPILED CLEAN** | NOTS `3164901` (`wave23`): `LILCore`, `ScoreF1`, `PostP`, `Statement` built with 0 errors/warnings |
| Wave 2 | `PopM0.lean` (DONE, 1123 lines), `LimitsF2.lean` (DONE, 801 lines), `LIL.lean` (DONE, 309 lines) | **ALL 3 COMPILED CLEAN** | NOTS `3165044` (`0dd784fb`): `PopM0`, `LimitsF2`, `LIL` built with 0 errors/warnings |
| Wave 3 | `PartII.lean` (326 lines), `PartI.lean` (504 lines), `PartIII.lean` (496 lines), `Proof.lean` (75 lines), `W3-Audit` (`gpt-6.2-astra`) | **ALL 4 COMPILED CLEAN** | NOTS `3165044` (`0dd784fb`): all 11 `SmcBvs.ThmM.*` modules built with 0 errors/warnings; `W3-Audit` passed and cleanups landed |
| Final `check.sh` | NOTS staged FINAL-mode `check.sh` + `9ae4b5eb` baseline guard | **PASSED (final mode)** | Slurm job `3165044` (`smclean-thm3-chk`, `COMPLETED`, exit 0, 13m42s on `bc12u21n2`), log `/scratch/fb31/smc_lean/logs/thm3-final-3165044.out`, `sorry: 0`, `admit: 0`, `native_decide: 0`, `axiom: 0`, all 15 `MAINS` = `[propext, Classical.choice, Quot.sound]`, `BASE9AE PASS` |
| Freeze | Handed to Manager | **HANDED TO MANAGER** | Lead stops here; awaiting Manager's independent Fable verifier and HQ freeze |
