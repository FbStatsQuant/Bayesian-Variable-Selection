# Theorem 4 (`thm:smc`) Lean Project — Status

Branch: `lean/thm4` (seeded at `9ed6ca0c`)
Last updated: 2026-12-09 14:30 CT

## Milestones

| Phase | Item | Status | Notes |
|---|---|---|---|
| Setup & NOTS | Checkout `lean/thm4` @ `9ed6ca0c`, seed desktop `.lake`, `BRIEF/PLAN/STATUS/SORRY_LIST`, NOTS `/scratch/fb31/smc_lean/thm4/` | **DONE** | NOTS **CLEARED (13:46 CT)**; Job `3165181` running checkpoint on `95e6092b` (`~14:20 CT`) |
| CP1 | Split `Statement.lean` (0 `sorry`) + `Proof.lean` (9 `sorry` stubs) + `CP1_thm4.md` + `PLAN.md` | **FROZEN (`8b11d70b` / `main @ b3abd990`)** | Fable CP 5/5 PASS (`0` blockers); `Statement.lean` (751 lines, CRLF preserved) & 9 `Proof.lean` theorem headers locked byte-identical |
| Integrated (0 `sorry`) | `AnalyticHelpers` (614), `AbstractCltCore` (1,242), `RandomCalibCore` (256), `PosteriorOrderCore` (369), `WorstCaseCore` (1,063), `Positive` (336), `AbstractStreamCore` (616), `AbstractFeynmanKac` (2,512), `ReversibilityCore` (1,964) | **INTEGRATED (9 modules, 8,972 LOC, 0 `sorry`)** | All 9 compiled cleanly via `desktop_build.sh` (exit 0, 0 errors, 0 `sorry`; `2E` `d0a869c2` 0 warnings, axioms `[propext, Classical.choice, Quot.sound]`) and wired in `SmcBvs.lean` |
| Standalone Cores / Retired | `ListCatCore.lean` (`2H-r2`), `GaussianLimit.lean` (`1B`) | **1 IN PROGRESS / 1 RETIRED** | `1B` (`2c5cc34e`) completed but retired (superseded by Option A `AbstractCltCore` + `NormalBridge`); Codex reset live `14:26 CT` (expiry ~`06:34 CT` tomorrow, mandatory flush `06:10–06:25 CT`) |
| Wave 3B & 3C (Bridges) | `NormalBridge` (`3B`), `RandomGuardBridge` (`3C-r2`), `WorstCase` (`3D`), `Part123Bridge` (`3E-r2`), `Invariance` (`3F`) | **IN PROGRESS (6 workers)** | `3A` (`Positive`, 68 theorems) **DONE** (`02dc650c`); live `Astra 3B` + newly launched `Astra 2H-r2`, `Astra 3C-r2`, `CP Opus 3D`, `Astra 3E-r2`, `CP Opus 3F` |
| Wave 2 / Wave 3 | `StreamMachine`, `Structure`, `Martingale`, `Part12`, `Part34`, `Part5`, `RandomGuardWorst` | PENDING | Remaining bridges & Part 5(d) once Wave 3B/3C lands |
| Wave 4 | `Proof.lean` + NOTS staged `Lean/scripts/check.sh` FINAL | PENDING | Run `smclean-thm4-*` on NOTS (`≤ 1` job unless `≤ 2` Lean jobs running) |
