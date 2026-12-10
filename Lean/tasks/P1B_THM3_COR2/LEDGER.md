# Phase 1B Line Ledger: Theorem 3 + Corollary 2 (`lean/p1b-thm3-cor2`)

Measured with `python Lean/scripts/lean_length.py` and `python Lean/scripts/lean_length.py --modules`.
Note: `SmcBvs.ThmM.*` and `SmcBvs.Cor2.*` are imported by `Lean/SmcBvs.lean` (not under the 6 Thm 1/2 mains in `lean_length.py`).

## Baseline (`daa0cf7fb7527a1c95b4cdbdad5af7079e081fd9`, `main`)

### Whole-Library Totals (`lean_length.py`)
| Scope | Modules | Lines | Code lines |
|---|---:|---:|---:|
| Whole library (`SmcBvs/` + `SmcBvs.lean`) | 135 | 58473 | 47730 |
| All six Thm 1/2 mains | 91 | 22127 | 17744 |
| Library modules not under any Thm 1/2 main | 43 | 36295 | 29936 |

### Corollary 2 (`SmcBvs.Cor2.*`)
| Module | Lines | Code lines | Notes |
|---|---:|---:|---|
| `SmcBvs.Cor2.Counterexamples` | 1274 | 1029 | Untouched |
| `SmcBvs.Cor2.LemmaR` | 945 | 751 | **B3 target** (`hpm_mpm_of_outerExpLE` body) |
| `SmcBvs.Cor2.NonVacuity` | 550 | 398 | Untouched (imported by `lean/cor3`) |
| `SmcBvs.Cor2.Proof` | 290 | 216 | **LOCKED** (`lean-cor2-original`) |
| `SmcBvs.Cor2.Statement` | 72 | 22 | **LOCKED** (`lean-cor2-original`) |
| **Subtotal (`Cor2.*`, 5 modules)** | **3131** | **2416** | |

### Theorem 3 (`SmcBvs.ThmM.*`)
| Module | Lines | Code lines | Notes |
|---|---:|---:|---|
| `SmcBvs.ThmM.LIL` | 309 | 233 | Untouched |
| `SmcBvs.ThmM.LILCore` | 1076 | 954 | Untouched |
| `SmcBvs.ThmM.LimitsF2` | 801 | 654 | Untouched |
| `SmcBvs.ThmM.PartI` | 504 | 406 | **B1 target** (held pending GO) |
| `SmcBvs.ThmM.PartII` | 326 | 264 | **B2 target** (optional simplification) |
| `SmcBvs.ThmM.PartIII` | 496 | 406 | **B2 target** (optional simplification) |
| `SmcBvs.ThmM.PopM0` | 1123 | 872 | Untouched |
| `SmcBvs.ThmM.PostP` | 1124 | 955 | **B1 target** (held pending GO) |
| `SmcBvs.ThmM.Proof` | 75 | 50 | **LOCKED** (`thm_mis` header sha256 `f327c3b7…`) |
| `SmcBvs.ThmM.ScoreF1` | 551 | 441 | **B2 target** (optional simplification) |
| `SmcBvs.ThmM.Statement` | 176 | 64 | **LOCKED** (`lean-thm3-original`) |
| **Subtotal (`ThmM.*`, 11 modules)** | **6561** | **5299** | |

### Relevant Shared Dependencies (for B1 feasibility)
| Module | Lines | Code lines | Notes |
|---|---:|---:|---|
| `SmcBvs.Dist.LemmaX.CondLaw` | 329 | 291 | Hosts `igMeasure_tail`, `cond_theta` (used by B1) |
| `SmcBvs.Probability.ChiSquare` | 393 | 314 | Hosts `gammaMeasure_upper`, `gammaMeasure_lower` |

## Milestone Delta Log
| Milestone | Commit | `Cor2.*` (raw / code) | `ThmM.*` (raw / code) | Whole lib (raw / code) | Notes |
|---|---|---:|---:|---:|---|
| Baseline (`W0`) | `a9e014e34` | 3131 / 2416 | 6561 / 5299 | 58473 / 47730 | Frozen tags on `main` (`daa0cf7f`) |
| `B3` (`Cor2/LemmaR`) | `8ae2ade37` | 3122 / 2407 (−9 / −9) | 6561 / 5299 | 58464 / 47721 (−9 / −9) | Authored (`hpm_mpm_of_outerExpLE` body), awaiting NOTS check |
| `B3` v2 (`Cor2/LemmaR`) | `2a161788c` | 3113 / 2398 (−18 / −18) | 6561 / 5299 | 58455 / 47712 (−18 / −18) | Body via `TS.PD.markov_real` (39 → 20 body lines, +1 import line); FINAL scope = B3 only (B1 dropped, B2 zero-Lean) |
| **FINAL** (branch merged with main `8701b940`) | `1cb1e52b` | 3113 / 2398 (−18 / −18) | 6561 / 5299 (0 / 0) | 58455 / 47712 (−18 / −18) | NOTS job 3168044: locks PASS, `check.sh` FINAL PASS (0 sorry/admit/native_decide/axiom; 18 mains on the 3 standard axioms), extra PASS. `lean_length.py` in the job: 135 modules, 58455 / 47712 |

## Before → after (`lean_length.py`, main `8701b940` → FINAL `1cb1e52b`)
| Scope | Before (raw / code) | After (raw / code) | Delta |
|---|---:|---:|---:|
| `SmcBvs.Cor2.LemmaR` | 945 / 751 | 927 / 733 | −18 / −18 |
| `SmcBvs.Cor2.*` (5 modules) | 3131 / 2416 | 3113 / 2398 | −18 / −18 |
| `SmcBvs.ThmM.*` (11 modules) | 6561 / 5299 | 6561 / 5299 | 0 / 0 |
| Whole library (135 modules) | 58473 / 47730 | 58455 / 47712 | −18 / −18 |

Proof body of `hpm_mpm_of_outerExpLE`: 39 → 20 lines (−19), plus one explicit import line (+1). Memo estimate: −14 to −22.
