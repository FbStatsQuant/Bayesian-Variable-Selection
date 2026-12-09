# Theorem 4 `sorry` Ledger (`Lean/tasks/THM4/SORRY_LIST.md`)

Updated: 2026-12-09 (branch `lean/thm4`)

## Remaining `sorry`s: Wave 1 in progress (CP1 pending)

Once Wave 1 completes, this ledger will record the 9 `thm_smc_*` main theorem statements in `Lean/SmcBvs/Thm4/Statement.lean` (`sorry` at CP1) and `0` `sorry` in `GaussianLimit.lean` and `AnalyticHelpers.lean`.

| # | Planned main declaration | Paper reference | Status |
|---|---|---|---|
| 1 | `SmcBvs.thm_smc_part1` | `thm:smc` Part 1 (unbiased evidence, PIP product, lower-limit Markov, $0 < W_* \le M_n$) | Scaffolding (Worker 1A) |
| 2 | `SmcBvs.thm_smc_part2` | `thm:smc` Part 2 ($V$ variance bounds, 3 exponential tails, pooled, any-dependence lower bound) | Scaffolding (Worker 1A) |
| 3 | `SmcBvs.thm_smc_part3` | `thm:smc` Part 3 (simultaneous $1-\alpha$ bound $\varepsilon_*$, MPM recovery, MSE $E_2$, bias bounds) | Scaffolding (Worker 1A) |
| 4 | `SmcBvs.thm_smc_part4` | `thm:smc` Part 4 (scored set bounds $(1-\pi_0(S))^{N_{\pi_0}}$, $(1-\pi_0(S))^{RN_{\pi_0}}$, $\HPM$ recovery) | Scaffolding (Worker 1A) |
| 5 | `SmcBvs.thm_smc_part5` | `thm:smc` Part 5(a)–(d) (a.s. convergence, $O_P(N^{-1/2})$ rates, eventual $\HPM/\MPM$, CLT) | Scaffolding (Worker 1A) |
| 6 | `SmcBvs.thm_smc_random_calib_fixedN` | `thm:smc` Random calibration (Parts 1–4 conditionally on random calibration) | Scaffolding (Worker 1A) |
| 7 | `SmcBvs.thm_smc_random_calib_asymp` | `thm:smc` Random calibration (Part 5 conditionally on random $(\xi, L)$) | Scaffolding (Worker 1A) |
| 8 | `SmcBvs.thm_smc_guarded` | `thm:smc` Guarded delivery under S6 (joint error bounds + truncated moment inequalities on $C$) | Scaffolding (Worker 1A) |
| 9 | `SmcBvs.thm_smc_worst_case` | `thm:smc` Worst case (class upper bound, $V$ sharpness, $T=1$ lower bound, sample-size consequences) | Scaffolding (Worker 1A) |
