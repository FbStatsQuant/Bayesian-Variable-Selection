# STATUS — Theorem 1 Lean proof

**Phase: CP1 approved (owner GO 11-30) and merged to main at c156e5fa. Now working toward CP2 (shared lemmas proved, no sorry in their modules).** Statement frozen.

| Item | State |
|---|---|
| Lake project, toolchain, Mathlib pin | done (`lakefile.toml`, v4.35.0-rc2, Mathlib 065356127b1d) |
| Model, prior, posterior, Hellinger definitions | done, compiling |
| Assumptions `a:th-gl` … `a:th-bs` | done, compiling (`Assumptions/Basic.lean`) |
| Theorem 1 statement `SmcBvs.thm_th_dist` | done, proof `sorry` |
| `scripts/check.sh` | done; `--allow-sorry` passes with 1 sorry; final mode fails (expected) |
| Fidelity table + Neon read + proof plan | `CP1.md` (Neon: MATCH-WITH-LISTED-DEVIATIONS, 9.5/10, 0 blocking) |
| Proof modules | skeleton docstrings only; CP2 work starting |
| `PAPER_DELTA.md` | started: D1, D2, D3, S1 |

`sorry` count: 1 (the main theorem). Axioms of the main theorem: `propext, sorryAx, Classical.choice, Quot.sound`.
