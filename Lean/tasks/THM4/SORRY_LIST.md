# Theorem 4 `sorry` Ledger (`Lean/tasks/THM4/SORRY_LIST.md`)

Updated: 2026-12-09 14:20 CT (branch `lean/thm4`)

## Summary
- **Sorry-free files (0 `sorry`, 0 `admit`, 0 `native_decide`, 0 `axiom`; 7,008 LOC across 8 modules):**
  - `Lean/SmcBvs/Thm4/Statement.lean` (`desktop_build-20261209-134109.log`: `Built SmcBvs.Thm4.Statement`, exit 0, 0 errors, 0 warnings)
  - `Lean/SmcBvs/Thm4/AnalyticHelpers.lean` (`df86f2c5`, 614 LOC)
  - `Lean/SmcBvs/Thm4/AbstractCltCore.lean` (`2051ec5b`, 1,242 LOC)
  - `Lean/SmcBvs/Thm4/RandomCalibCore.lean` (`2be7852e`, 256 LOC)
  - `Lean/SmcBvs/Thm4/PosteriorOrderCore.lean` (`4384daa9`, 369 LOC)
  - `Lean/SmcBvs/Thm4/WorstCaseCore.lean` (`224fa08c`, 1,063 LOC)
  - `Lean/SmcBvs/Thm4/Positive.lean` (`02dc650c`, 336 LOC, 68 theorems)
  - `Lean/SmcBvs/Thm4/AbstractStreamCore.lean` (`053685bd`, 616 LOC)
  - `Lean/SmcBvs/Thm4/AbstractFeynmanKac.lean` (`07bb13a9`, 2,512 LOC)
- **Remaining `sorry`s: 9** (strictly the 9 main theorem stubs in `Lean/SmcBvs/Thm4/Proof.lean`; `desktop_build-20261209-134109.log`: exit 0, 0 errors).

| # | Main declaration (`SmcBvs.Thm4.Proof`) | Line | Paper reference | Status |
|---|---|---|---|---|
| 1 | `SmcBvs.thm_smc_part1` | 20 | `thm:smc` Part 1 (unbiased evidence + `Integrable`, PIP product, lower-limit Markov, $0 < W_* \le M_n$) | CP1 (`sorry`) |
| 2 | `SmcBvs.thm_smc_part2` | 38 | `thm:smc` Part 2 ($V$ variance bounds, 3 exponential tails, pooled, any-dependence lower bound) | CP1 (`sorry`) |
| 3 | `SmcBvs.thm_smc_part3` | 67 | `thm:smc` Part 3 (simultaneous $1-\alpha$ bound $\varepsilon_*$, MPM recovery, MSE $E_2$, bias bounds) | CP1 (`sorry`) |
| 4 | `SmcBvs.thm_smc_part4` | 94 | `thm:smc` Part 4 (scored set bounds $(1-\pi_0(S))^{N_{\pi_0}}$, $(1-\pi_0(S))^{RN_{\pi_0}}$, $\HPM$ recovery) | CP1 (`sorry`) |
| 5 | `SmcBvs.thm_smc_part5` | 114 | `thm:smc` Part 5(a)–(d) (a.s. convergence, $O_P(N^{-1/2})$ rates, eventual $\HPM/\MPM$, CLT) | CP1 (`sorry`) |
| 6 | `SmcBvs.thm_smc_random_calib_fixedN` | 147 | `thm:smc` Random calibration (Parts 1–4 conditionally on random calibration) | CP1 (`sorry`) |
| 7 | `SmcBvs.thm_smc_random_calib_asymp` | 220 | `thm:smc` Random calibration (Part 5 conditionally on random $(\xi, L)$) | CP1 (`sorry`) |
| 8 | `SmcBvs.thm_smc_guarded` | 270 | `thm:smc` Guarded delivery under S6 (including `Sc`/`ScG`, Part 4 guarded bounds, truncated moments on $C$) | CP1 (`sorry`) |
| 9 | `SmcBvs.thm_smc_worst_case` | 307 | `thm:smc` Worst case (class upper bound, $V$ sharpness, $T=1$ lower bound, sample-size & `D-T4-13` class tails) | CP1 (`sorry`) |
