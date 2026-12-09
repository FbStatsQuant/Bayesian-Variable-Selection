# Theorem 4 (`thm:smc`) Lean Project — Status

Branch: `lean/thm4` (seeded at `9ed6ca0c`, merged `origin/main @ 1e29223c9`)
Last updated: 2026-12-09 15:50 CT

## Milestones

| Phase | Item | Status | Notes |
|---|---|---|---|
| Setup & NOTS | Checkout `lean/thm4`, merge `origin/main @ 1e29223c9` (`27` MAINS union in `check.sh`), NOTS `/scratch/fb31/smc_lean/thm4/` | **DONE** | `origin/main @ 1e29223c9` (`18` MAINS green on NOTS `3165473`) merged cleanly (`SmcBvs.lean` + `check.sh` 27 MAINS union) |
| CP1 | Split `Statement.lean` (0 `sorry`) + `Proof.lean` (9 `sorry` stubs) + `CP1_thm4.md` + `PLAN.md` | **FROZEN (`8b11d70b` / `main @ b3abd990`)** | Fable CP 5/5 PASS (`0` blockers); `Statement.lean` (751 lines, CRLF preserved) & 9 `Proof.lean` theorem headers locked byte-identical |
| Integrated (0 `sorry`) | `AnalyticHelpers` (614), `AbstractCltCore` (1,242), `RandomCalibCore` (256), `PosteriorOrderCore` (369), `WorstCaseCore` (1,063), `Positive` (336), `AbstractStreamCore` (616), `AbstractFeynmanKac` (2,512), `ReversibilityCore` (1,964), `ListCatCore` (760) | **INTEGRATED (10 modules, 9,732 LOC, 0 `sorry`)** | `ListCatCore` verified in NOTS Job `3165590` (`0` errors, `0` warnings, `0` `sorry`); all 10 wired in `SmcBvs.lean` |
| Wave 3B/3C Fixes (NOTS-batch) | `NormalBridge` (`3B-fix`), `RandomGuardBridge` (`3C-fix`), `WorstCase` (`3D-fix`), `Part123Bridge` (`3E-fix`), `Invariance` (`3F-fix`) | **IN PROGRESS (5 fixers, NO desktop builds)** | Canceled desktop-queued workers; fixing exact localized NOTS Job `3165590` diagnostics for 16-core NOTS batch verify |
| Wave 3D Final Bridges | `StreamMachine` (`3G`), `Structure` (`3H`), `Part5Bridge` (`3I`) | **IN PROGRESS (3 workers, NO desktop builds)** | Launched in parallel on top of integrated `ListCatCore` + `ReversibilityCore` + `AbstractCltCore` + `AbstractFeynmanKac` |
| Wave 4 | `origin/main` merge (`6207473a` / `1e29223c9`) + `Proof.lean` + NOTS staged `Lean/scripts/check.sh` FINAL | PENDING | Awaiting Manager clearance to merge repaired `origin/main`; then `Proof.lean` 9 bodies + NOTS FINAL on merged tree |
