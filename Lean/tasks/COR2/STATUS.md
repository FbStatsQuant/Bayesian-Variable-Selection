# Corollary 2 (`cor:many`) Lean Project — Status

Branch: `lean/cor2`
Base commit: `9ae4b5eb` (all 14 verified mains)

## Milestones

| Phase | Item | Status | Notes |
|---|---|---|---|
| Setup | Checkout `lean/cor2` @ `9ae4b5eb`, inspect desktop cache, create `Lean/tasks/COR2/` docs | **DONE** | Baseline `eaae4674`. Desktop cache lacks `Cor2G` oleans; builds run on NOTS via `/tmp` staging. |
| Wave 1 (CP1) | `Lean/SmcBvs/Cor2/Statement.lean` + `Lean/CP1_cor2.md` + `SmcBvs.lean` + `check.sh` | **SUBMITTED TO HQ** | NOTS job `3164701` (`smclean-cor2-cp1`) PASSED `check.sh --allow-sorry` at `2790c6d3` (`9050` jobs, `sorry: 3`, all 14 existing mains clean, 3 Cor 2 mains `[propext, sorryAx, Classical.choice, Quot.sound]`); CP1 sent to HQ + Manager. |
| Wave 2 | `Cor2/LemmaR.lean`, `Cor2/NonVacuity.lean`, `Cor2/Counterexamples.lean` | **IN PROGRESS** | `W4-NonVacuity` done (`229b3e21`, 0 `sorry`); `W2-LemmaR` and `W5-Counterexamples` running in parallel. |
| Wave 3 | `Cor2/Proof.lean` + NOTS `check.sh` (FINAL mode) + `statement_guard.sh` | PENDING | Awaits HQ CP1 sign-off and Wave 2 completion. |
