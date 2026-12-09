# Theorem 4 (`thm:smc`) Lean Project — Status

Branch: `lean/thm4` (seeded at `9ed6ca0c`)
Last updated: 2026-12-09 13:55 CT

## Milestones

| Phase | Item | Status | Notes |
|---|---|---|---|
| Setup & NOTS | Checkout `lean/thm4` @ `9ed6ca0c`, seed desktop `.lake`, `BRIEF/PLAN/STATUS/SORRY_LIST`, NOTS `/scratch/fb31/smc_lean/thm4/` | **DONE** | NOTS **CLEARED (13:46 CT)**; `/scratch/fb31/smc_lean/thm4/` + `thm4_stage_job.sh` prepped (awaiting `task-508` clone finish) |
| CP1 | Split `Statement.lean` (0 `sorry`) + `Proof.lean` (9 `sorry` stubs) + `CP1_thm4.md` + `PLAN.md` | **RESUBMITTED (`8b11d70b`)** | All 4 HQ pre-freeze conditions + Option A (`PD-T4-3`) + `D-T4-13` applied; `desktop_build-20261209-134109.log` PASS (8950 jobs, exit 0); HQ dispatched 1-pass Fable CP freeze check on `a18b8996..8b11d70b` and cleared immediate core integration on top of `8b11d70b` |
| Standalone Cores (Integrated) | `AnalyticHelpers.lean` (1C, `df86f2c5`, 614 LOC), `AbstractCltCore.lean` (2C, `2051ec5b`, 1,242 LOC), `RandomCalibCore.lean` (2F, `2be7852e`, 256 LOC) | **INTEGRATED (2,112 LOC, 0 `sorry`)** | All 3 compiled cleanly via `desktop_build.sh` (exit 0, 0 errors, 0 `sorry`) and wired in `SmcBvs.lean` |
| Standalone Cores (In Flight) | `GaussianLimit.lean` (1B), `AbstractFeynmanKac.lean` (2A-r2), `AbstractStreamCore.lean` (2B-r2), `WorstCaseCore.lean` (2D), `ReversibilityCore.lean` (2E), `PosteriorOrderCore.lean` (2G), `ListCatCore.lean` (2H) | **IN PROGRESS (7 workers)** | `2D` (`WorstCaseCore.lean`) already exited 0 (`desktop_build-13:52:28`, polishing warnings); Astra expires ~2026-12-10 06:34 CT (handoff 06:10–06:25 CT) |
| Wave 2 | `Positive`, `StreamMachine`, `Structure`, `Invariance`, `Martingale` | PENDING | Bridge layers to `Statement.lean` |
| Wave 3 | `Part12`, `Part34`, `Part5`, `RandomGuardWorst` | PENDING | Theorem proofs against `Statement.lean` |
| Wave 4 | `Proof.lean` + NOTS staged `Lean/scripts/check.sh` FINAL | PENDING | Run `smclean-thm4-*` on NOTS (`≤ 1` job unless `≤ 2` Lean jobs running) |
