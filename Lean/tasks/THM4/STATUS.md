# Theorem 4 (`thm:smc`) Lean Project — Status

Branch: `lean/thm4` (seeded at `9ed6ca0c`)
Last updated: 2026-12-09

## Milestones

| Phase | Item | Status | Notes |
|---|---|---|---|
| Setup | Checkout `lean/thm4` @ `9ed6ca0c`, seed desktop `.lake`, `BRIEF/PLAN/STATUS/SORRY_LIST` | **DONE** | Zero NOTS jobs submitted (awaiting manager clearance ~13:45 CT) |
| Wave 1 | `Statement.lean` + `CP1_thm4.md` (1A), `GaussianLimit.lean` (1B), `AnalyticHelpers.lean` (1C) | **PARTIAL** | `1A` **DONE** (`Statement.lean` exit 0, 0 errors, 9 `sorry` via `desktop_build-20261209-130054.log`); `1B` and `1C` drafted & queued on desktop single-file check |
| Wave 1.5 | `AbstractFeynmanKac.lean` (2A-r2), `AbstractStreamCore.lean` (2B-r2), `AbstractCltCore.lean` (2C) | **IN PROGRESS** | Owner Sprint: `codex`/`gpt-6.2-astra` (`reasoningEffort: high`), disjoint standalone engines (expires ~2026-12-10 06:34 CT; handoff 06:10–06:25 CT); `2B-r2` currently running desktop check |
| Wave 2A | `WorstCaseCore.lean` (2D), `ReversibilityCore.lean` (2E) | **IN PROGRESS** | CP Opus (`claude-personal`/`claude-opus-5-5`, `effort: high`), disjoint standalone engines |
| CP1 | HQ fidelity review & sign-off | **SUBMITTED** | `Statement.lean` + `CP1_thm4.md` wired in `SmcBvs.lean` and `check.sh` `MAINS`, pushed to `lean/thm4`, sent to HQ (copy Manager) |
| Wave 2 | `Positive`, `StreamMachine`, `Structure`, `Invariance`, `Martingale` | PENDING | Planned after CP1 |
| Wave 3 | `Part12`, `Part34`, `Part5`, `RandomGuardWorst` | PENDING | Planned after Wave 2 |
| Wave 4 | `Proof.lean` + NOTS staged `Lean/scripts/check.sh` FINAL | PENDING | NOTS only after Manager clearance |
