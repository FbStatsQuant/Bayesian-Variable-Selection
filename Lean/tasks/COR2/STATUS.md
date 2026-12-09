# Corollary 2 (`cor:many`) Lean Project — Status

Branch: `lean/cor2`
Base commit: `9ae4b5eb` (all 14 verified mains)

## Milestones

| Phase | Item | Status | Notes |
|---|---|---|---|
| Setup | Checkout `lean/cor2` @ `9ae4b5eb`, inspect desktop cache, create `Lean/tasks/COR2/` docs | **IN PROGRESS** | Desktop cache (`C:\Users\felip\BVS-wt\LEAN\Lean\.lake`) has Mathlib + Thm 1 oleans, lacks `Cor2G` oleans; full/CP1 builds will run on NOTS via `/tmp` staging. |
| Wave 1 (CP1) | `Lean/SmcBvs/Cor2/Statement.lean` + `Lean/CP1_cor2.md` + `SmcBvs.lean` + `check.sh` | PENDING | Delegating to W1-CP1 (`claudeAgent_claude_third` / `claude-opus-5-5`, effort `high`). |
| Wave 2 | `Cor2/LemmaR.lean`, `Cor2/NonVacuity.lean`, optional `Cor2/Counterexamples.lean` | PENDING | Scheduled after CP1 integration / during HQ CP1 review. |
| Wave 3 | `Cor2/Proof.lean` + NOTS `check.sh` (FINAL mode) + `statement_guard.sh` | PENDING | Awaits HQ CP1 sign-off and Wave 2 completion. |
