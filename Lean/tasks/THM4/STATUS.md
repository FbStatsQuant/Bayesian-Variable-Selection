# Theorem 4 (`thm:smc`) Lean Project — Status

Branch: `lean/thm4` (seeded at `9ed6ca0c`)
Last updated: 2026-12-09

## Milestones

| Phase | Item | Status | Notes |
|---|---|---|---|
| Setup | Checkout `lean/thm4` @ `9ed6ca0c`, seed desktop `.lake`, `BRIEF/PLAN/STATUS/SORRY_LIST` | **DONE** | Zero NOTS jobs submitted (awaiting manager clearance ~13:45 CT) |
| Wave 1 | `Statement.lean` + `CP1_thm4.md` (1A), `GaussianLimit.lean` (1B), `AnalyticHelpers.lean` (1C) | **IN PROGRESS** | Disjoint worktrees via `claudeAgent_claude_third` (`effort: high`) |
| Wave 1.5 | `AbstractFeynmanKac.lean` (2A), `AbstractStreamCore.lean` (2B), `AbstractCltCore.lean` (2C) | **IN PROGRESS** | Owner Sprint: `codex`/`gpt-6.2-astra` (`reasoningEffort: high`), disjoint standalone engines (expires ~2026-12-10 06:34 CT; handoff 06:10–06:25 CT) |
| CP1 | HQ fidelity review & sign-off | PENDING | Submitted after Wave 1 desktop single-file checks pass |
| Wave 2 | `Positive`, `StreamMachine`, `Structure`, `Invariance`, `Martingale` | PENDING | Planned after CP1 |
| Wave 3 | `Part12`, `Part34`, `Part5`, `RandomGuardWorst` | PENDING | Planned after Wave 2 |
| Wave 4 | `Proof.lean` + NOTS staged `Lean/scripts/check.sh` FINAL | PENDING | NOTS only after Manager clearance |
