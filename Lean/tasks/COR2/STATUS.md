# Corollary 2 (`cor:many`) Lean Project — Status

Branch: `lean/cor2`
Base commit: `9ae4b5eb` (all 14 verified mains)

## Milestones

| Phase | Item | Status | Notes |
|---|---|---|---|
| Setup | Checkout `lean/cor2` @ `9ae4b5eb`, inspect desktop cache, create `Lean/tasks/COR2/` docs | **DONE** | Baseline `eaae4674`. Desktop cache lacks `Cor2G` oleans; builds run on NOTS via `/tmp` staging. |
| Wave 1 (CP1) | `Lean/SmcBvs/Cor2/Statement.lean` + `Lean/CP1_cor2.md` + `SmcBvs.lean` + `check.sh` | **SUBMITTED TO HQ** | NOTS job `3164701` (`smclean-cor2-cp1`) PASSED `check.sh --allow-sorry` at `2790c6d3` (`9050` jobs, `sorry: 3`, all 14 existing mains clean, 3 Cor 2 mains `[propext, sorryAx, Classical.choice, Quot.sound]`); CP1 sent to HQ + Manager (`bcb6d94d`). `Statement.lean`, `SmcBvs.lean`, `check.sh` unchanged since `bcb6d94d` pending HQ sign-off. |
| Wave 2 | `Cor2/LemmaR.lean`, `Cor2/NonVacuity.lean`, `Cor2/Counterexamples.lean` | **COMPILE-TESTING ON NOTS** | All 3 integrated (`084a071d`, `144050b8`, `a88dc34f`, 0 `sorry`); queued on NOTS `smclean-cor2-w2`. |
| Wave 3 | `Cor2/Proof.lean` (`*_uncond`) + final wiring + NOTS `check.sh` (FINAL mode) | **IN PROGRESS** | `Cor2/Proof.lean` (`c84b70ed`, 0 `sorry`) integrated and queued in `smclean-cor2-w2`; wiring into `Statement.lean`/`SmcBvs.lean` awaits HQ CP1 sign-off. |
