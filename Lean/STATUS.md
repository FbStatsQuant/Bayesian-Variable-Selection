# STATUS — Theorem 1 Lean proof

**Phase: Checkpoint 1 (statement) — delivered, awaiting HQ / owner sign-off. No proof work until then.**

| Item | State |
|---|---|
| Lake project, toolchain, Mathlib pin | done (`lakefile.toml`, v4.35.0-rc2, Mathlib 065356127b1d) |
| Model, prior, posterior, Hellinger definitions | done, compiling |
| Assumptions `a:th-gl` … `a:th-bs` | done, compiling (`Assumptions/Basic.lean`) |
| Theorem 1 statement `SmcBvs.thm_th_dist` | done, proof `sorry` |
| `scripts/check.sh` | done; `--allow-sorry` passes with 1 sorry; final mode fails (expected) |
| Fidelity table + Neon read + proof plan | `CP1.md` (Neon: MATCH-WITH-LISTED-DEVIATIONS, 9.5/10, 0 blocking) |
| Proof modules | skeleton docstrings only |

`sorry` count: 1 (the main theorem). Axioms of the main theorem: `propext, sorryAx, Classical.choice, Quot.sound`.
