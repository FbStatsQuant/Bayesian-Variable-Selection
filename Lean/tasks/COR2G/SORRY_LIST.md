# Corollary 2G `sorry` Ledger & Compile Tracker (`Lean/tasks/COR2G/SORRY_LIST.md`)

Updated: `2026-12-09 02:53 CST` (branch `lean/cor2g` @ `845a2a32`).

## 1. Remaining `sorry`s (zero in proof modules)

All **22** proof modules under `Lean/SmcBvs/Cor2G/` contain **0 `sorry`, 0 `admit`, 0 `axiom`, 0 `native_decide`**, with complete unconditional proofs of all 8 Cor 2G main theorems already drafted (`Part1/PostResid.cor2g_part1_dist_uncond`, `Part1/SelResid.cor2g_part1_select_uncond`, `Part2/Bridge.cor2g_part2_{dist,select}_{fg0,fgh,fj}_uncond`).

The **only** `sorry`s in the entire `SmcBvs` tree are the 8 CP1 placeholder stubs in `Lean/SmcBvs/Cor2G/Statement.lean` (awaiting clean compile of all 22 proof modules before final wiring via `Cor2G/Proof.lean`):

| # | File | Lemma | Paper label | Owner / Unconditional proof module |
|---|---|---|---|---|
| 1 | `SmcBvs/Cor2G/Statement.lean` | `cor2g_part1_dist` | Cor 2G Part I(i) (§A.5 §§2.1–2.8) | Lead / `Part1/PostResid.cor2g_part1_dist_uncond` (0 `sorry`) |
| 2 | `SmcBvs/Cor2G/Statement.lean` | `cor2g_part1_select` | Cor 2G Part I(ii) (§A.5 §§3.1–3.5) | Lead / `Part1/SelResid.cor2g_part1_select_uncond` (0 `sorry`) |
| 3 | `SmcBvs/Cor2G/Statement.lean` | `cor2g_part2_dist_fg0` | Cor 2G Part II(i) (FG-0) (§A.5 §4, §5.1–5.6) | Lead / `Part2/Bridge.cor2g_part2_dist_fg0_uncond` (0 `sorry`) |
| 4 | `SmcBvs/Cor2G/Statement.lean` | `cor2g_part2_dist_fgh` | Cor 2G Part II(i) (FG-H) (§A.5 §4, §5.1–5.6) | Lead / `Part2/Bridge.cor2g_part2_dist_fgh_uncond` (0 `sorry`) |
| 5 | `SmcBvs/Cor2G/Statement.lean` | `cor2g_part2_dist_fj` | Cor 2G Part II(i) (FJ) (§A.5 §4, §5.7) | Lead / `Part2/Bridge.cor2g_part2_dist_fj_uncond` (0 `sorry`) |
| 6 | `SmcBvs/Cor2G/Statement.lean` | `cor2g_part2_select_fg0` | Cor 2G Part II(ii) (FG-0) (§A.5 §4, §5.1–5.6) | Lead / `Part2/Bridge.cor2g_part2_select_fg0_uncond` (0 `sorry`) |
| 7 | `SmcBvs/Cor2G/Statement.lean` | `cor2g_part2_select_fgh` | Cor 2G Part II(ii) (FG-H) (§A.5 §4, §5.1–5.6) | Lead / `Part2/Bridge.cor2g_part2_select_fgh_uncond` (0 `sorry`) |
| 8 | `SmcBvs/Cor2G/Statement.lean` | `cor2g_part2_select_fj` | Cor 2G Part II(ii) (FJ) (§A.5 §4, §5.7) | Lead / `Part2/Bridge.cor2g_part2_select_fj_uncond` (0 `sorry`) |

## 2. Live compile scoreboard (`fast_check_cor2g.sh r4` @ `845a2a32`, NOTS `3160397`)

| Layer | Module | Lines | `sorry` | `r4` status | Fix worker |
|---|---|---|---|---|---|
| 0 | `Part1/Defs.lean` | 129 | 0 | **PASS (0 errors)** | — |
| 0 | `Part2/Defs.lean` | 80 | 0 | **PASS (0 errors)** | — |
| 1 | `Part1/Thresholds.lean` | 579 | 0 | **PASS (0 errors)** | — |
| 1 | `DetFacts.lean` | 760 | 0 | **PASS (0 errors)** | — |
| 1 | `Part2/ChiSquareDensity.lean` | 428 | 0 | **PASS (0 errors)** | — |
| 1 | `Part2/FamilyFG.lean` | 680 | 0 | 6 errors | F1 (Sonnet, active) |
| 1 | `Part2/FGReductions.lean` | 1230 | 0 | 6 errors | F2 (Sonnet, active) |
| 1 | `RefAndTransfer.lean` | 1027 | 0 | 7 errors | F3 (Sonnet, active) |
| 1 | `GenericProb.lean` | 1248 | 0 | 18 errors | F5 (Opus, active) |
| 1 | `CapPosterior.lean` | 699 | 0 | 19 errors | F4 (Sonnet, active) |
| 1 | `Part2/FamilyFJ.lean` | 1813 | 0 | 40 errors | F6 (Opus, active) |
| 1 | `Part1/Dist.lean` | 3238 | 0 | 41 errors | F7 (Opus, active) |
| 1 | `Part1/Tools.lean` | 2667 | 0 | 59 errors | F8 (Opus, active) |
| 1 | `Part1/Select.lean` | 3160 | 0 | 67 errors | F9 (Opus, active) |
| 2–4 | `Part1/{Bridge,DistInst,PostResid,SelInst,SelResid}`, `Part2/{FGKernelStep,FGStepRep,Bridge}` | ~6200 | 0 | awaiting Layer 1 oleans | Wave 2 immediately after `r5` |
