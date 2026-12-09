# Theorem 4 (`thm:smc`) Lean Project — Status

Branch: `lean/thm4` (seeded at `9ed6ca0c`)
Last updated: 2026-12-09 14:20 CT

## Milestones

| Phase | Item | Status | Notes |
|---|---|---|---|
| Setup & NOTS | Checkout `lean/thm4` @ `9ed6ca0c`, seed desktop `.lake`, `BRIEF/PLAN/STATUS/SORRY_LIST`, NOTS `/scratch/fb31/smc_lean/thm4/` | **DONE** | NOTS **CLEARED (13:46 CT)**; `/scratch/fb31/smc_lean/thm4/` synced; `thm4_stage_job.sh` LF-ready |
| CP1 | Split `Statement.lean` (0 `sorry`) + `Proof.lean` (9 `sorry` stubs) + `CP1_thm4.md` + `PLAN.md` | **FROZEN (`8b11d70b` / `main @ b3abd990`)** | Fable CP 5/5 PASS (`0` blockers); `Statement.lean` (751 lines, CRLF preserved) & 9 `Proof.lean` theorem headers locked byte-identical |
| Integrated (0 `sorry`) | `AnalyticHelpers` (614), `AbstractCltCore` (1,242), `RandomCalibCore` (256), `PosteriorOrderCore` (369), `WorstCaseCore` (1,063), `Positive` (336), `AbstractStreamCore` (616), `AbstractFeynmanKac` (2,512) | **INTEGRATED (8 modules, 7,008 LOC, 0 `sorry`)** | All 8 compiled cleanly via `desktop_build.sh` (exit 0, 0 errors, 0 `sorry`) and wired in `SmcBvs.lean` |
| Standalone Cores (In Flight) | `GaussianLimit.lean` (1B), `ReversibilityCore.lean` (2E), `ListCatCore.lean` (2H) | **IN PROGRESS (3 workers)** | `2E` passed 1st exit 0 (polishing warnings); Astra expires ~2026-12-10 06:34 CT |
| Wave 3A & 3B (Bridges) | `NormalBridge` (3B), `RandomGuardBridge` (3C), `WorstCase` (3D), `Part123Bridge` (3E) | **IN PROGRESS (4 Astra workers)** | `3A` (`Positive`, 68 theorems) **DONE** (`02dc650c`); `3D` (`thm_smc_worst_case`) & `3E` (`Part123Bridge`) launched |
| Wave 2 / Wave 3 | `StreamMachine`, `Structure`, `Invariance`, `Martingale`, `Part12`, `Part34`, `Part5`, `RandomGuardWorst` | PENDING | Next waves as remaining cores land |
| Wave 4 | `Proof.lean` + NOTS staged `Lean/scripts/check.sh` FINAL | PENDING | Run `smclean-thm4-*` on NOTS (`≤ 1` job unless `≤ 2` Lean jobs running) |
