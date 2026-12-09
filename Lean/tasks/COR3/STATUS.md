# Corollary 3 (`cor:coef`) Lean Project — Status

Branch: `lean/cor3`
Base commit: `1e29223c` (`1e29223c9af4157f5aa1fe12f2b0f91df42ed848`, 18 verified mains)

## Milestones

| Phase | Item | Status | Notes |
|---|---|---|---|
| Setup | Checkout `lean/cor3` @ `1e29223c`, inspect NOTS `/scratch/fb31/smc_lean/`, create `Lean/tasks/COR3/` & `cor3_stage_job.sh` | **IN PROGRESS** | Initialized `2026-12-09 15:50 CT`. |
| Wave 1 (CP1) | `Cor3/Statement.lean` + `Cor3/NonVacuity.lean` + `Lean/CP1_cor3.md` + `SmcBvs.lean` + `check.sh` + NOTS `check.sh --allow-sorry` | **PENDING** | Next: launch W1-CP1 (`claudeAgent_claude_third`, `claude-opus-5-5`, `effort: high`). |
| Wave 2 (Helpers) | `Cor3/Norms.lean`, `Cor3/Hellinger.lean`, `Cor3/PostCond.lean` | **PENDING** | Parallel after CP1 commit. |
| Wave 3 (Parts I & II) | `Cor3/PartIa.lean`, `Cor3/PartIb.lean`, `Cor3/PartIIa.lean`, `Cor3/PartIIb.lean` | **PENDING** | Parallel after Wave 2. |
| Wave 4 (Assembly & Final Gate) | CP1 reconciliation, `Cor3/Proof.lean`, merge `origin/main`, NOTS `check.sh` (FINAL mode) | **PENDING** | Report to Manager upon green NOTS FINAL run. |
