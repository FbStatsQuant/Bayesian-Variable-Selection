# Corollary 2 (`cor:many`) Lean Project — Status

Branch: `lean/cor2`
Base commit: `9ae4b5eb` (all 14 verified mains)

## Milestones

| Phase | Item | Status | Notes |
|---|---|---|---|
| Setup | Checkout `lean/cor2` @ `9ae4b5eb`, inspect desktop cache, create `Lean/tasks/COR2/` docs | **DONE** | Baseline `eaae4674`. Desktop cache lacks `Cor2G` oleans; builds run on NOTS via `/tmp` staging. |
| Wave 1 (CP1) | `Lean/SmcBvs/Cor2/Statement.lean` + `Lean/CP1_cor2.md` + `SmcBvs.lean` + `check.sh` | **IN PROGRESS** | Integrated W1-CP1 (`e052680a`); pushing CP1 baseline and submitting NOTS `smclean-cor2-cp1` (`check.sh --allow-sorry`) before sending CP1 to HQ/Manager. |
| Wave 2 | `Cor2/LemmaR.lean`, `Cor2/NonVacuity.lean`, `Cor2/Counterexamples.lean` | PENDING | Launching in parallel after CP1 push. |
| Wave 3 | `Cor2/Proof.lean` + NOTS `check.sh` (FINAL mode) + `statement_guard.sh` | PENDING | Awaits HQ CP1 sign-off and Wave 2 completion. |
