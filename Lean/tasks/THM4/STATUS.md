# Theorem 4 (`thm:smc`) Lean Project — Status

Branch: `lean/thm4` (seeded at `9ed6ca0c`, merged `origin/main @ 1e29223c9` at `1a884ec6b`)
Last updated: 2026-12-09 16:40 CT

## Milestones

| Phase | Item | Status | Notes |
|---|---|---|---|
| Setup & NOTS | Checkout `lean/thm4`, merge `origin/main @ 1e29223c9` (`27` MAINS union in `check.sh`), NOTS `/scratch/fb31/smc_lean/thm4/` | **DONE** | `1a884ec6b` merged `origin/main @ 1e29223c9` (`18` MAINS green on NOTS `3165473`); Step A verified `9078 jobs` (`exit=0`) on NOTS Job `3165857` |
| CP1 | Split `Statement.lean` (0 `sorry`) + `Proof.lean` (9 `sorry` stubs) + `CP1_thm4.md` + `PLAN.md` | **FROZEN (`8b11d70b` / `main @ b3abd990`)** | Fable CP 5/5 PASS (`0` blockers); `Statement.lean` (751 lines, CRLF preserved) & 9 `Proof.lean` theorem headers locked byte-identical |
| Integrated (0 `sorry`) | `AnalyticHelpers` (614), `AbstractCltCore` (1,242), `RandomCalibCore` (256), `PosteriorOrderCore` (369), `WorstCaseCore` (1,063), `Positive` (336), `AbstractStreamCore` (616), `AbstractFeynmanKac` (2,512), `ReversibilityCore` (1,964), `ListCatCore` (760), `WorstCase` (1,334) | **INTEGRATED (11 modules, 11,066 LOC, 0 `sorry`)** | `WorstCase` (`thm_smc_worst_case` all 6 conjuncts incl. `D-T4-13`) verified `exit=0` in NOTS Job `3165857` on merged `1a884ec6b`; all 11 wired in `SmcBvs.lean` (+ 751 LOC frozen `Statement.lean`) |
| Wave 3 NOTS `w3s3` Prep | `Invariance` (`1,085`, `dae6f79b9`), `Structure` (`2,565`, `0512cc505`), `NormalBridge` (1 line), `Part123Bridge` (1 line), `RandomGuardBridge` (2 fixes), `StreamMachine` (~18 fixes), `Part5Bridge` (`3I`) | **IN PROGRESS (NO desktop builds)** | `Invariance` & `Structure` committed & staged (`w3_snap_3`); `3BCE-fix2` & `3G-fix` dispatched from NOTS Job `3165857` logs; `Part5Bridge` actively running on `CP Opus 3I` |
| Wave 4 | `Proof.lean` 9 bodies + NOTS staged `Lean/scripts/check.sh` FINAL on merged tree (`27` MAINS) | PENDING | `origin/main @ 1e29223c9` already merged (`27` MAINS); awaiting Wave 3 bridges to pass NOTS |
