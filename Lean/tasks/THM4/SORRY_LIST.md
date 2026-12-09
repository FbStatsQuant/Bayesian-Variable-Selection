# Theorem 4 `sorry` Ledger (`Lean/tasks/THM4/SORRY_LIST.md`)

Updated: 2026-12-09 (branch `lean/thm4`)

## Remaining `sorry`s: **9** (CP1 statements only, `Lean/SmcBvs/Thm4/Statement.lean`)

Zero `admit`, zero `native_decide`, zero `axiom`. Every `sorry` below is the body of a main theorem declaration at CP1; all definitions in `Statement.lean` are `sorry`-free and elaborate cleanly (`desktop_build-20261209-130054.log`, exit 0, 0 errors).

| # | Main declaration (`SmcBvs.Thm4.Statement`) | Line | Paper reference | Status |
|---|---|---|---|---|
| 1 | `SmcBvs.thm_smc_part1` | 747 | `thm:smc` Part 1 (unbiased evidence, PIP product, lower-limit Markov, $0 < W_* \le M_n$) | CP1 (`sorry`) |
| 2 | `SmcBvs.thm_smc_part2` | 764 | `thm:smc` Part 2 ($V$ variance bounds, 3 exponential tails, pooled, any-dependence lower bound) | CP1 (`sorry`) |
| 3 | `SmcBvs.thm_smc_part3` | 793 | `thm:smc` Part 3 (simultaneous $1-\alpha$ bound $\varepsilon_*$, MPM recovery, MSE $E_2$, bias bounds) | CP1 (`sorry`) |
| 4 | `SmcBvs.thm_smc_part4` | 820 | `thm:smc` Part 4 (scored set bounds $(1-\pi_0(S))^{N_{\pi_0}}$, $(1-\pi_0(S))^{RN_{\pi_0}}$, $\HPM$ recovery) | CP1 (`sorry`) |
| 5 | `SmcBvs.thm_smc_part5` | 840 | `thm:smc` Part 5(a)–(d) (a.s. convergence, $O_P(N^{-1/2})$ rates, eventual $\HPM/\MPM$, CLT) | CP1 (`sorry`) |
| 6 | `SmcBvs.thm_smc_random_calib_fixedN` | 873 | `thm:smc` Random calibration (Parts 1–4 conditionally on random calibration) | CP1 (`sorry`) |
| 7 | `SmcBvs.thm_smc_random_calib_asymp` | 946 | `thm:smc` Random calibration (Part 5 conditionally on random $(\xi, L)$) | CP1 (`sorry`) |
| 8 | `SmcBvs.thm_smc_guarded` | 995 | `thm:smc` Guarded delivery under S6 (joint error bounds + truncated moment inequalities on $C$) | CP1 (`sorry`) |
| 9 | `SmcBvs.thm_smc_worst_case` | 1020 | `thm:smc` Worst case (class upper bound, $V$ sharpness, $T=1$ lower bound, sample-size consequences) | CP1 (`sorry`) |
