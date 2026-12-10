# Phase 1B Line Ledger: Corollary 2G (`lean/p1b-cor2g`)

Measured with `python Lean/scripts/lean_length.py --modules`.
- **Target net reduction:** approximately **−1,200 to −1,900 code lines** in Cor 2G (`Part1/` and its direct helpers).
- **Invariants:** `Part2/**` (8 files), `Statement.lean`, and `Proof.lean` remain untouched/byte-identical.

## Baseline at `051224fe` (matches `lean-cor2g-original`)

### `Cor2G/Part1/**` (10 files)
| Module | Raw lines | Code lines |
|---|---:|---:|
| `SmcBvs.Cor2G.Part1.Defs` | 129 | 76 |
| `SmcBvs.Cor2G.Part1.Thresholds` | 579 | 489 |
| `SmcBvs.Cor2G.Part1.Tools` | 2763 | 2393 |
| `SmcBvs.Cor2G.Part1.Dist` | 3306 | 2911 |
| `SmcBvs.Cor2G.Part1.Select` | 3252 | 2814 |
| `SmcBvs.Cor2G.Part1.Bridge` | 537 | 444 |
| `SmcBvs.Cor2G.Part1.DistInst` | 1011 | 784 |
| `SmcBvs.Cor2G.Part1.PostResid` | 1305 | 1078 |
| `SmcBvs.Cor2G.Part1.SelInst` | 794 | 642 |
| `SmcBvs.Cor2G.Part1.SelResid` | 1085 | 927 |
| **Subtotal (`Part1/**`, 10 files)** | **14761** | **12558** |

### `Cor2G/Part2/**` (8 files, out of scope)
| Module | Raw lines | Code lines |
|---|---:|---:|
| `SmcBvs.Cor2G.Part2.Defs` | 80 | 45 |
| `SmcBvs.Cor2G.Part2.ChiSquareDensity` | 428 | 335 |
| `SmcBvs.Cor2G.Part2.FGKernelStep` | 796 | 615 |
| `SmcBvs.Cor2G.Part2.FGReductions` | 1178 | 1050 |
| `SmcBvs.Cor2G.Part2.FGStepRep` | 1930 | 1620 |
| `SmcBvs.Cor2G.Part2.FamilyFG` | 679 | 532 |
| `SmcBvs.Cor2G.Part2.FamilyFJ` | 1856 | 1595 |
| `SmcBvs.Cor2G.Part2.Bridge` | 261 | 231 |
| **Subtotal (`Part2/**`, 8 files)** | **7208** | **6023** |

### Top-level `Cor2G/*.lean` (6 files)
| Module | Raw lines | Code lines |
|---|---:|---:|
| `SmcBvs.Cor2G.Statement` | 229 | 113 |
| `SmcBvs.Cor2G.Proof` | 296 | 232 |
| `SmcBvs.Cor2G.CapPosterior` | 725 | 571 |
| `SmcBvs.Cor2G.DetFacts` | 760 | 607 |
| `SmcBvs.Cor2G.GenericProb` | 1256 | 1091 |
| `SmcBvs.Cor2G.RefAndTransfer` | 1028 | 794 |
| **Subtotal (Top-level, 6 files)** | **4294** | **3408** |

### Cor 2G Baseline Totals
| Scope | Files | Raw lines | Code lines |
|---|---:|---:|---:|
| `Part1/**` | 10 | 14761 | 12558 |
| `Part2/**` | 8 | 7208 | 6023 |
| Top-level `Cor2G/*.lean` | 6 | 4294 | 3408 |
| **Total `Cor2G/**`** | **24** | **26263** | **21989** |

## Milestone Delta Log
| Milestone | Commit | `Part1/**` code | `Cor2G/**` code | Delta vs `051224fe` (`Part1` / `Cor2G`) | Notes |
|---|---|---:|---:|---|---|
| Baseline | `051224fe` | 12558 | 21989 | 0 / 0 | Matches `lean-cor2g-original` (`b15a0370`) |
| W1-T (Track T) | `27e40280` | 12804 | 22235 | +246 / +246 | W1-T Track T authored in Tools.lean; additive before cleanup; compile pending main fix |
| W2-Ad (Track B Adapters) | `476cfc09` | 12939 | 22370 | +381 / +381 | Additive extraction of `WaveOne` into `Part1/Adapters.lean` before `Bridge.lean` deletion; compile pending main fix |
| W1-B (Track B staging) | `ff5ca657` | 14162 | 23593 | +1604 / +1604 | Temporary staging file P1BThresholds.lean before W2-B relocation & cleanup |
| W2-B (Track B freeze) | `9315c61e8` | 14355 | 23786 | +1797 / +1797 | v5 Defs/Base/Thresholds/Core freeze; P1BThresholds removed; Dist/Select not yet rewritten |
| W3-R (Track R RowInst) | `3474788ec` | 15025 | 24456 | +2467 / +2467 | Additive Part1/RowInst.lean (842 lines) before DistInst/SelInst/SelResid deletion; NOTS PASS (`3165847`) |
| W3-C (Track C Core) | `04db3325a` | 16339 | 25770 | +3781 / +3781 | Additive 21 Track C proofs in Part1/Core.lean (1,821 raw / 1,577 code) before Dist/Select deletion |
| W4-S (Track S Select) | `729f5d7e1` | 14266 | 23697 | +1708 / +1708 | Rewrote Select.lean on Core (3,252→822 raw, 2,814→741 code, −2,073 code lines); Dist/SelInst/SelResid pending |
| W4-D (Track D Dist) | `fcb642510` | 12558 | 21989 | 0 / 0 | Rewrote Dist.lean on Core (3,306→1,385 raw, 2,911→1,203 code, −1,708 code lines); net back to baseline; Bridge/DistInst/PostResid/SelInst/SelResid/Tools/Thresholds cleanup pending |
| Wave 5 (Bridge, pod lead) | `c4a138c7c` | 12436 | 21867 | −122 / −122 | Bridge on the v5 interfaces: `WaveOne` removed (already counted in Adapters), 445 → 322 code; Core +1 (fix) |
| W6-D′ (Track D′) | `990c10d24` | 11795 | 21226 | −763 / −763 | DistInst 784 → 137 code (row quantities now only in RowInst; old SC helpers removed); PostResid 1,078 → 1,084; SelInst/SelResid and dead-code cleanup pending |
| W6-I (Track I) | `fb9e70a4d` | 10714 | 20145 | −1844 / −1844 | SelInst 794 → 431 raw, SelResid 1,085 → 135 raw (duplicate core/good-event proofs, `Unit` draw setting, `WGF`, old D1Q/D5/D6 route removed); all Part I files authored; compile and dead-code cleanup pending |
| Dead-code removal | `2bb144ca8` | 10048 | 19479 | −2510 / −2510 | 42 unreferenced declarations (Tools `lemSC_tail` etc., Thresholds limits, Base `Ksel_le`, Dist `geom_S`, Select margins) + `ElabCheck`; cross-branch consumer scan PASS; compile `r02-prune` PASS (warm job `3167994`, rc 0) |
| **FINAL gate** | `89e152702` | 10048 | 19479 | −2510 / −2510 | Cold NOTS FINAL `3168302`: `guard=PASS check=PASS closure=PASS`; 9070 jobs, 0 errors; 18 mains on the 3 standard axioms |

## Final state at `89e152702` (the gated Lean tree)

Measured with `python Lean/scripts/lean_length.py --modules` on the working tree; baseline = `lean-cor2g-original` (`b15a0370`), identical to `051224fe` for `Cor2G/**`.

### `Cor2G/Part1/**` per file (before → after)
| Module | Raw before | Raw after | Code before | Code after | Code delta |
|---|---:|---:|---:|---:|---:|
| `Part1.Defs` | 129 | 128 | 76 | 73 | −3 |
| `Part1.Base` (new) | 0 | 304 | 0 | 225 | +225 |
| `Part1.Thresholds` | 579 | 1376 | 489 | 1149 | +660 |
| `Part1.Tools` | 2763 | 2769 | 2393 | 2399 | +6 |
| `Part1.Adapters` (new) | 0 | 155 | 0 | 135 | +135 |
| `Part1.Core` (new) | 0 | 1692 | 0 | 1471 | +1471 |
| `Part1.Dist` | 3306 | 1346 | 2911 | 1166 | −1745 |
| `Part1.Select` | 3252 | 802 | 2814 | 725 | −2089 |
| `Part1.Bridge` | 537 | 381 | 444 | 322 | −122 |
| `Part1.RowInst` (new) | 0 | 842 | 0 | 670 | +670 |
| `Part1.DistInst` | 1011 | 182 | 784 | 137 | −647 |
| `Part1.PostResid` | 1305 | 1310 | 1078 | 1084 | +6 |
| `Part1.SelInst` | 794 | 439 | 642 | 372 | −270 |
| `Part1.SelResid` | 1085 | 135 | 927 | 120 | −807 |
| **`Part1/**` (10 → 14 files)** | **14761** | **11861** | **12558** | **10048** | **−2510** |

### Cor 2G totals (before → after)
| Scope | Files | Raw before | Raw after | Code before | Code after | Code delta |
|---|---:|---:|---:|---:|---:|---:|
| `Part1/**` | 10 → 14 | 14761 | 11861 | 12558 | 10048 | −2510 |
| `Part2/**` (untouched) | 8 | 7208 | 7208 | 6023 | 6023 | 0 |
| Top-level `Cor2G/*.lean` (untouched) | 6 | 4294 | 4294 | 3408 | 3408 | 0 |
| **Total `Cor2G/**`** | **24 → 28** | **26263** | **23363** | **21989** | **19479** | **−2510** |

- **Against the target:** −2,510 code lines, beyond the −1,200 to −1,900 band (−20.0% of Part I, −11.4% of `Cor2G/**`).
- **Scope of the diff:** against the merge-base with `origin/main` (`1e29223c9`), the branch changes only `Lean/SmcBvs/Cor2G/Part1/**`, `Lean/tasks/P1B_COR2G/**`, and four new scripts (`Lean/scripts/cor2g_closure_guard.sh`, `Lean/scripts/nots/p1bc2g_{stage,iter,final}_job.sh`). No file of the other mains is touched.
