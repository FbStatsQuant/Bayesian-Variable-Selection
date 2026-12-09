# Theorem 3 (`thm:mis`) Lean Project — Status

Branch: `lean/thm3` (seeded from `origin/lean/thm3` at `9ae4b5eb`)
Updated: `2026-12-09 11:45 CST`

## Milestones

| Phase | Item | Status | Notes |
|---|---|---|---|
| Setup | Checkout `lean/thm3` @ `9ae4b5eb`, NOTS recon, `THM3/{BRIEF,PLAN,STATUS,SORRY_LIST}.md` | IN PROGRESS | `squeue` checked; zero `smclean-*` jobs active; ≤1 job cap active until ~13:45 CT |
| CP1 | `ThmM/Statement.lean` + `Lean/CP1_thm3.md` + submission to HQ & Manager | PENDING | Wave 1 launching |
| Wave 1 | `Statement.lean`, `LILCore.lean`, `ScoreF1.lean`, `PostP.lean` | PENDING | 4 CT workers (`claude-opus-5-5` / `claude-sonnet-5-5`, `effort: high`) |
| Wave 2 | `PopM0.lean`, `LIL.lean`, `LimitsF2.lean` | PENDING | Depends on Wave 1 |
| Wave 3 | `PartII.lean`, `PartI.lean`, `PartIII.lean`, `Proof.lean`, CP3 self-audit | PENDING | Depends on Wave 2 + CP1 sign-off |
| Final `check.sh` | NOTS staged FINAL-mode `check.sh` + `statement_guard.sh` | PENDING | Target: 0 sorry/admit/native_decide/axiom; all 15 `MAINS` clean |
| Freeze | Handed to Manager | NOT DONE | Lead stops at final report; Manager launches fresh Fable verifier, HQ freezes |
