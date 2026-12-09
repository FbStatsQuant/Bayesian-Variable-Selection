# Corollary 2G `sorry` Ledger (`Lean/tasks/COR2G/SORRY_LIST.md`)

Updated: `2026-12-09 04:43 CST` (branch `lean/cor2g`).

## Remaining `sorry`s: **0**

**ZERO `sorry`, ZERO `admit`, ZERO `native_decide`, ZERO `axiom` across the entire `Lean/SmcBvs/` tree.**

All 8 HQ-signed CP1 (`33887b1f`) main declarations of Corollary 2G are proved unconditionally in `Lean/SmcBvs/Cor2G/Proof.lean` (with byte-identical definitions in `Lean/SmcBvs/Cor2G/Statement.lean` and byte-identical theorem headers in `Lean/SmcBvs/Cor2G/Proof.lean`), and all 22 Cor 2G proof modules compiled with 0 errors under Lean 4.35.0-rc2 on NOTS `3160397`:

| # | Main declaration (`SmcBvs.Cor2G.Proof`) | Paper label | Unconditional proof module | Status |
|---|---|---|---|---|
| 1 | `SmcBvs.cor2g_part1_dist` | Cor 2G Part I(i) (§A.5 §§2.1–2.8) | `Part1/PostResid.cor2g_part1_dist_uncond` | **0 `sorry`, compiled clean** |
| 2 | `SmcBvs.cor2g_part1_select` | Cor 2G Part I(ii) (§A.5 §§3.1–3.5) | `Part1/SelResid.cor2g_part1_select_uncond` | **0 `sorry`, compiled clean** |
| 3 | `SmcBvs.cor2g_part2_dist_fg0` | Cor 2G Part II(i) (FG-0) (§A.5 §§4–5.6) | `Part2/Bridge.cor2g_part2_dist_fg0_uncond` | **0 `sorry`, compiled clean** |
| 4 | `SmcBvs.cor2g_part2_dist_fgh` | Cor 2G Part II(i) (FG-H) (§A.5 §§4–5.6) | `Part2/Bridge.cor2g_part2_dist_fgh_uncond` | **0 `sorry`, compiled clean** |
| 5 | `SmcBvs.cor2g_part2_dist_fj` | Cor 2G Part II(i) (FJ) (§A.5 §§4, 5.7) | `Part2/Bridge.cor2g_part2_dist_fj_uncond` | **0 `sorry`, compiled clean** |
| 6 | `SmcBvs.cor2g_part2_select_fg0` | Cor 2G Part II(ii) (FG-0) (§A.5 §§4–5.6) | `Part2/Bridge.cor2g_part2_select_fg0_uncond` | **0 `sorry`, compiled clean** |
| 7 | `SmcBvs.cor2g_part2_select_fgh` | Cor 2G Part II(ii) (FG-H) (§A.5 §§4–5.6) | `Part2/Bridge.cor2g_part2_select_fgh_uncond` | **0 `sorry`, compiled clean** |
| 8 | `SmcBvs.cor2g_part2_select_fj` | Cor 2G Part II(ii) (FJ) (§A.5 §§4, 5.7) | `Part2/Bridge.cor2g_part2_select_fj_uncond` | **0 `sorry`, compiled clean** |
