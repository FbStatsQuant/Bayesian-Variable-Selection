# Theorem 4 `sorry` Ledger (`Lean/tasks/THM4/SORRY_LIST.md`)

Updated: 2026-12-09 19:00 CT (branch `lean/thm4`)

## Summary
- **Remaining `sorry`s: 0.** Also 0 `admit`, 0 `native_decide`, 0 `axiom` keyword (source audit of `check.sh` step 2 run over the whole library, comments stripped: total 0).
- 25 modules in `Lean/SmcBvs/Thm4/`, 22,523 LOC: `Statement`, `Proof` (9 mains) and 23 helper modules.
- Every module built clean in the warm NOTS job 3168043 (requests `r01`-`r14`, Lean 4.35.0-rc2, shared Mathlib cache). The cold FINAL `check.sh` on the full tree (27 MAINS, axiom audit) is the gate; its result is recorded in `STATUS.md`.

| # | Main declaration (`SmcBvs.Thm4.Proof`) | Paper reference | Body |
|---|---|---|---|
| 1 | `SmcBvs.thm_smc_part1` | `thm:smc` Part 1 | `Thm4.Wave4.part1_main` (`MainFixed`) |
| 2 | `SmcBvs.thm_smc_part2` | `thm:smc` Part 2 | `Thm4.Wave4.part2_main` (`MainFixed`) |
| 3 | `SmcBvs.thm_smc_part3` | `thm:smc` Part 3 | `Thm4.Wave4.part3_main` (`MainFixed`) |
| 4 | `SmcBvs.thm_smc_part4` | `thm:smc` Part 4 | `Thm4.Wave4.part4_main` (`MainFixed`) |
| 5 | `SmcBvs.thm_smc_part5` | `thm:smc` Part 5(a)-(d) | `Thm4.Wave4.part5_main` (`MainFixed`) |
| 6 | `SmcBvs.thm_smc_random_calib_fixedN` | random calibration, Parts 1-4 | `Thm4.Wave4.random_fixedN_main` (`MainRandom`) |
| 7 | `SmcBvs.thm_smc_random_calib_asymp` | random calibration, Part 5 | `Thm4.Wave4.random_asymp_main` (`MainRandom`) |
| 8 | `SmcBvs.thm_smc_guarded` | guarded delivery under S6 | `Thm4.Wave4.guarded_main` (`MainFixed`) |
| 9 | `SmcBvs.thm_smc_worst_case` | worst case | `Thm4.WorstCase.thm_smc_worst_case_proof` (`WorstCase`) |

`Proof.lean` differs from the CP1-frozen file only by 3 added import lines and the 9 `sorry` lines replaced by the 9 one-line `exact`s above; no statement changed.
