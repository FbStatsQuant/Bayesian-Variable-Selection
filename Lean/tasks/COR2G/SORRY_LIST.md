# Corollary 2G `sorry` Ledger (`Lean/tasks/COR2G/SORRY_LIST.md`)

Updated: `2026-12-09 05:12 CST` (branch `lean/cor2g`).

## Remaining `sorry`s: **0**

**ZERO `sorry`, ZERO `admit`, ZERO `native_decide`, ZERO `axiom` across the entire `Lean/SmcBvs/` tree.**

All 8 HQ-signed CP1 (`33887b1f`) main declarations of Corollary 2G are proved unconditionally in `Lean/SmcBvs/Cor2G/Proof.lean` (with byte-identical definitions in `Lean/SmcBvs/Cor2G/Statement.lean` lines 1–223 and byte-identical theorem headers in `Lean/SmcBvs/Cor2G/Proof.lean`), across 24 Cor 2G Lean files (`Statement.lean`, `Proof.lean`, and 22 supporting proof modules).

| # | Main declaration (`SmcBvs.Cor2G.Proof`) | Paper label | Unconditional proof module | Axioms (`#print axioms`) |
|---|---|---|---|---|
| 1 | `SmcBvs.cor2g_part1_dist` | Cor 2G Part I(i) (§A.5 §§2.1–2.8) | `Part1/PostResid.cor2g_part1_dist_uncond` | `[propext, Classical.choice, Quot.sound]` |
| 2 | `SmcBvs.cor2g_part1_select` | Cor 2G Part I(ii) (§A.5 §§3.1–3.5) | `Part1/SelResid.cor2g_part1_select_uncond` | `[propext, Classical.choice, Quot.sound]` |
| 3 | `SmcBvs.cor2g_part2_dist_fg0` | Cor 2G Part II(i) (FG-0) (§A.5 §§4–5.6) | `Part2/Bridge.cor2g_part2_dist_fg0_uncond` | `[propext, Classical.choice, Quot.sound]` |
| 4 | `SmcBvs.cor2g_part2_dist_fgh` | Cor 2G Part II(i) (FG-H) (§A.5 §§4–5.6) | `Part2/Bridge.cor2g_part2_dist_fgh_uncond` | `[propext, Classical.choice, Quot.sound]` |
| 5 | `SmcBvs.cor2g_part2_dist_fj` | Cor 2G Part II(i) (FJ) (§A.5 §§4, 5.7) | `Part2/Bridge.cor2g_part2_dist_fj_uncond` | `[propext, Classical.choice, Quot.sound]` |
| 6 | `SmcBvs.cor2g_part2_select_fg0` | Cor 2G Part II(ii) (FG-0) (§A.5 §§4–5.6) | `Part2/Bridge.cor2g_part2_select_fg0_uncond` | `[propext, Classical.choice, Quot.sound]` |
| 7 | `SmcBvs.cor2g_part2_select_fgh` | Cor 2G Part II(ii) (FG-H) (§A.5 §§4–5.6) | `Part2/Bridge.cor2g_part2_select_fgh_uncond` | `[propext, Classical.choice, Quot.sound]` |
| 8 | `SmcBvs.cor2g_part2_select_fj` | Cor 2G Part II(ii) (FJ) (§A.5 §§4, 5.7) | `Part2/Bridge.cor2g_part2_select_fj_uncond` | `[propext, Classical.choice, Quot.sound]` |

## Final-mode `Lean/scripts/check.sh` verification record

- **Slurm job:** `3160397` (`smclean-cor2g-q`, 16 cores on `bc11u27n3`, Lean 4.35.0-rc2 + Mathlib rev `065356127b1d`).
- **Commit verified (all `.lean` sources unchanged since):** `7c9fbea3` (`003_check_final`, `2026-12-09T04:42:41`–`05:06:18-06:00`, log `/scratch/fb31/smc_lean/cor2g_q/logs/003_check_final.log`); re-verified at final HEAD in `/scratch/fb31/smc_lean/logs/cor2g-final-3160397.log`.
- **Result:** `CHECK PASSED (final mode)` (exit 0).
  - `== 1. build`: `Build completed successfully (9049 jobs).`
  - `== 2. source audit (comments stripped)`: `sorry: 0`, `admit: 0`, `native_decide: 0`, `axiom: 0`.
  - `== 3. axiom audit`: all 14 `MAINS` (6 existing Thm 1/2/Cor 1 + 8 Cor 2G mains) depend **only** on `[propext, Classical.choice, Quot.sound]`.
