# Phase 1B Line Ledger: Theorems 1 & 2 (`lean/p1b-thm12`)

Measured with `python Lean/scripts/lean_length.py --ref <ref>`.

## Baseline at `6207473ad` (`origin/lean/p1b-thm12`)

### Theorem Closure Totals
| Scope | Modules | Raw lines | Code lines |
|---|---:|---:|---:|
| Thm 1 (+ Cor 2(i)) | 66 | 16047 | 12842 |
| Thm 2 (+ Cor 1) | 74 | 16144 | 12619 |
| Shared by Thm 1 and Thm 2 | 49 | 10064 | 7717 |
| Thm 1 only | 17 | 5983 | 5125 |
| Thm 2 only | 25 | 6080 | 4902 |
| All six mains | 91 | 22127 | 17744 |
| Whole library (`SmcBvs/` + `SmcBvs.lean`) | 124 | 51901 | 42420 |

### Baseline R0 / R2 Scope Modules (`Design/B2` + `ThmS/**`, 26 files)
| Module | Raw lines | Code lines | Notes |
|---|---:|---:|---|
| `SmcBvs.Design.B2` | 832 | 668 | Add `gram_quad_one`; keep `gram_floor_one` statement identical |
| `SmcBvs.ThmS.Statement` | 137 | 48 | LOCKED (byte-identical to `lean-thm2-short`) |
| `SmcBvs.ThmS.Consts` | 135 | 108 | Untouched |
| `SmcBvs.ThmS.Reduce` | 165 | 129 | Untouched |
| `SmcBvs.ThmS.Summaries` | 174 | 135 | Untouched |
| `SmcBvs.ThmS.Design` | 221 | 187 | Reworked |
| `SmcBvs.ThmS.Integrate` | 355 | 298 | Small rework (`FDConclusion`, `lossIncl_eq_Ziv`, `Cw`) |
| `SmcBvs.ThmS.Proof` | 224 | 167 | Headers locked; only lines 95–98 updated |
| `SmcBvs.ThmS.FD.Chi` | 267 | 202 | UNTOUCHED (Pod 1 `TS.chi_trunc` reservation) |
| `SmcBvs.ThmS.FD.Defs` | 78 | 33 | Rewritten |
| `SmcBvs.ThmS.FD.Frame` | 377 | 256 | Reduced (`NCond` 11 → 5) |
| `SmcBvs.ThmS.FD.GoodDefs` | 89 | 62 | To delete |
| `SmcBvs.ThmS.FD.GoodG12` | 178 | 142 | To delete |
| `SmcBvs.ThmS.FD.GoodG34` | 195 | 163 | To delete |
| `SmcBvs.ThmS.FD.Good` | 57 | 44 | Reduced (`NoiseEvent` wrapper) |
| `SmcBvs.ThmS.FD.SizeDen` | 344 | 292 | To delete |
| `SmcBvs.ThmS.FD.SizeScale` | 178 | 145 | To delete |
| `SmcBvs.ThmS.FD.SizeTail` | 352 | 312 | To delete |
| `SmcBvs.ThmS.FD.OnGood` | 348 | 288 | Rewritten |
| `SmcBvs.ThmS.FD.Super` | 377 | 310 | Reworked |
| `SmcBvs.ThmS.FD.SuperExp` | 248 | 220 | Reworked |
| `SmcBvs.ThmS.FD.Threshold` | 294 | 257 | Reworked (5 `NCond` limits) |
| `SmcBvs.ThmS.FD.Under` | 396 | 336 | Reworked (`signal_lower` out) |
| `SmcBvs.ThmS.FD.UnderMass` | 232 | 195 | Reworked |
| `SmcBvs.ThmS.FD.Assembly` | 286 | 251 | Reworked |
| `SmcBvs.ThmS.FD.Main` | 373 | 322 | Reworked |
| **Subtotal (`ThmS/**`, 25 files)** | **6080** | **4902** | `Thm 2 only` closure |

## Milestone Delta Log
| Milestone | Commit | Thm 2 closure (raw/code) | Thm 2 only (raw/code) | Whole lib (raw/code) | Notes |
|---|---|---:|---:|---:|---|
| Baseline | `6207473a` | 16144 / 12619 | 6080 / 4902 | 51901 / 42420 | Base branch at pod start |
| R1 + R2 verified (old route still present) | `c95875ee0` | 15861 / 12299 | 4549 / 3510 | 60903 / 49884 | Cold gate 3168649: guard=PASS check=PASS. Thm 1 closure 15185 / 12201 (base 16047 / 12842); all six mains 19734 / 15711 (base 22127 / 17744) |
| Old route deleted (DEL-A, DEL-B; 219 decls / 4,588 code lines) [superseded] | `0452d4495` | 15096 / 11664 | 4474 / 3451 | 55427 / 45135 | Thm 1 closure 14495 / 11625; all six mains 18969 / 15076. Whole library before the deletions 60903 / 49884 |
| **Post-`FIX-DS` + Thm 5 merge (FINAL, 50 mains)** | `e0c823749` | 15392 / 11920 | 4644 / 3596 | 93810 / 76498 | Cold gate `3171160`: guard=PASS check=PASS. Thm 1 closure 14621 / 11736 (63 mods); Thm 2 closure 15392 / 11920 (70 mods); all six mains 19265 / 15332 (82 mods); whole lib 187 mods (incl. Cor 2G, Cor 3, Thm 4, Thm 5). `+256` code lines vs `0452d4495` (`15076 → 15332`) from restoring `design_step` wrapper, old `FDClass`, `msharp`/`Jsamp`/`BM`, `card_union_le_qwin`, and `Design/B2` `mcut`/`mcut_mono`/`window_arith`/`window_min_le` for Cor 3 |

## Result vs baseline `6207473ad` (code lines)
| Scope | Base | Final (`e0c823749`) | Delta |
|---|---:|---:|---:|
| Thm 1 (+ Cor 2(i)) closure | 12842 | 11736 | −1106 |
| Thm 2 (+ Cor 1) closure | 12619 | 11920 | −699 |
| All six mains | 17744 | 15332 | −2412 |
| Whole library (`e0c823749`, incl. Cor 2G / Cor 3 / Thm 4 / Thm 5) | — | 76498 | — |

Note: the base whole-library figure in the first table (42,420) predates the merges of Thm 3, Cor 2G, Cor 3, Thm 4, and Thm 5, so it is not comparable with the final whole-library figure (76,498 code / 93,810 raw lines across 187 modules; whole library before → after the old-route deletions was 49,884 → 45,135, `−4,749`, at `0452d4495`).
