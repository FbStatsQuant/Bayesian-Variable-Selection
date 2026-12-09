# Corollary 2 (`cor:many`) Lean Project — Status

Branch: `lean/cor2`
Base commit: `9ae4b5eb` (all 14 verified mains)
Frozen HQ-signed CP1 commit: `a381c143`
Lean-verified FINAL-mode commit: `eb700e44` (`eb700e44c15e74dd05b1e4c608e6839a3c136964`)

## Milestones

| Phase | Item | Status | Notes |
|---|---|---|---|
| Setup | Checkout `lean/cor2` @ `9ae4b5eb`, inspect desktop cache, create `Lean/tasks/COR2/` docs | **DONE** | Baseline `eaae4674`. Builds run on NOTS via `/tmp` staging (`ELAN_HOME=/scratch/fb31/smc_lean/elan2`, `lake build Mathlib --no-build`). |
| Wave 1 (CP1) | `Lean/SmcBvs/Cor2/Statement.lean` + `Lean/CP1_cor2.md` + `SmcBvs.lean` + `check.sh` | **DONE (HQ SIGNED WITH CONDITIONS)** | NOTS job `3164701` PASSED `check.sh --allow-sorry` (`2790c6d3`). HQ signed with 5 conditions (`bcb6d94d`); all 5 applied and frozen at `a381c143`. |
| Wave 2 | `Cor2/LemmaR.lean`, `Cor2/NonVacuity.lean`, `Cor2/Counterexamples.lean` | **DONE** | All 3 integrated and compiled cleanly in `3164909` (`0` `sorry`; Lemma `A3:R` (o), (a)–(d), `integrable_lossExact`, positive (e), W-NULL/W-OV witnesses, and negative (e) counterexamples all on `[propext, Classical.choice, Quot.sound]`). |
| Wave 3 & Final Gate | `Cor2/Proof.lean` + `Statement.lean` pointer cleanup + `SmcBvs.lean` imports + NOTS `check.sh` (FINAL mode) | **DONE (`CHECK PASSED (final mode)`)** | NOTS job `3164909` (`smclean-cor2-final`, commit `eb700e44`, log `/scratch/fb31/smc_lean/logs/cor2-final-3164909.out`) exited `0:0` (`00:16:48`, `MaxRSS 32752728K`, `staging dir removed: yes`). Built `9054` jobs, `sorry: 0`, `admit: 0`, `native_decide: 0`, `axiom: 0`, all 17 `MAINS` + 11 extra Cor 2 declarations on `[propext, Classical.choice, Quot.sound]`, `0` protected-file diffs vs `9ae4b5eb`, byte-identical to `a381c143`. |
