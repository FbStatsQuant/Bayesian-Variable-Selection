# Theorem 4 (`thm:smc`) Lean Project — Status

Branch: `lean/thm4` (seeded at `9ed6ca0c`)
Last updated: 2026-12-09 14:02 CT

## Milestones

| Phase | Item | Status | Notes |
|---|---|---|---|
| Setup & NOTS | Checkout `lean/thm4` @ `9ed6ca0c`, seed desktop `.lake`, `BRIEF/PLAN/STATUS/SORRY_LIST`, NOTS `/scratch/fb31/smc_lean/thm4/` | **DONE** | NOTS **CLEARED (13:46 CT)**; `/scratch/fb31/smc_lean/thm4/` cloned; `thm4_stage_job.sh` LF-ready |
| CP1 | Split `Statement.lean` (0 `sorry`) + `Proof.lean` (9 `sorry` stubs) + `CP1_thm4.md` + `PLAN.md` | **FROZEN (`8b11d70b` / `main @ b3abd990`)** | Fable CP 5/5 PASS (`0` blockers); `Statement.lean` (751 lines, CRLF preserved) & 9 `Proof.lean` theorem headers locked byte-identical |
| Standalone Cores (Integrated) | `AnalyticHelpers` (614), `AbstractCltCore` (1,242), `RandomCalibCore` (256), `PosteriorOrderCore` (369), `WorstCaseCore` (1,063) | **INTEGRATED (5 cores, 3,544 LOC, 0 `sorry`)** | All 5 compiled cleanly via `desktop_build.sh` (exit 0, 0 errors, 0 `sorry`) and wired in `SmcBvs.lean` |
| Standalone Cores (In Flight) | `GaussianLimit.lean` (1B), `AbstractFeynmanKac.lean` (2A-r2), `AbstractStreamCore.lean` (2B-r2), `ReversibilityCore.lean` (2E), `ListCatCore.lean` (2H) | **IN PROGRESS (5 workers)** | `2E` (`ReversibilityCore`) already passed 1st exit 0 (polishing warnings); Astra expires ~2026-12-10 06:34 CT (handoff 06:10–06:25 CT) |
| Wave 3A (Bridges) | `Positive.lean` (Astra 3A), `NormalBridge.lean` (Astra 3B), `RandomGuardBridge.lean` (Astra 3C) | **IN PROGRESS (3 Astra workers)** | Concrete bridges directly against frozen `Statement.lean` & `Proof.lean` |
| Wave 2 / Wave 3 | `StreamMachine`, `Structure`, `Invariance`, `Martingale`, `Part12`, `Part34`, `Part5`, `RandomGuardWorst` | PENDING | Next waves as remaining cores land |
| Wave 4 | `Proof.lean` + NOTS staged `Lean/scripts/check.sh` FINAL | PENDING | Run `smclean-thm4-*` on NOTS (`≤ 1` job unless `≤ 2` Lean jobs running) |
