# low_ESS check, shuffled 1M SNR 2 (lead, 2026-12-01; local; HQ gate explanation file)
Fit `R = …/records/p1m_s1/L_p1e6_c902_snr2_perm_r01` (`…` = /home/fb31/Bayesian-Variable-Selection/_local/engineering).
Engine p1m-freeze-F2; flag rule E/include/v4/merge.h:486-487. Failed check: **low_empirical_ESS only** (E1/E2/E3 false;
occ_inhomogeneous false) → checks_passed_final false (R/eval.bin.json; R/collect/ess_flagged.json `flags`).

## 1. Per-stage values (island 16; full st_ess/st_phi read from island_16.bin with section-hash verify: R/collect/ess_flagged.json)
ESS/N by stage 1..29 (N 2,500): 0.899, 0.859, 0.999, 0.906, 1.000, **0.311, 0.429**, 0.985, 0.754, 0.857, 0.914, 1.000,
0.945, 0.997, 0.959, 0.994, 0.964, 0.996, 0.942, 1.000, 0.908, 0.914, 0.911, 0.884, 0.902, 0.927, 0.875, 0.850, 0.882.
Below 0.5 N at stages 6 (φ 0.2177 → 0.2427) and 7 (φ 0.2427 → 0.2611) only; from stage 8 on 0.75–1.00. Stage 7 is the
hardest step for every island: the other 15 islands' minima are 0.57–0.80 N, 13 of them at stage 7 (R/collect/island_logZ.json
`min_ess_over_N_by_island`). The fit's HPM (= S₀) was first found at φ 0.2427 (stage 6/7 boundary) by a Gibbs flip
(R/eval.bin.json `prov_hpm_phi`, `prov_hpm_mech`): the dip marks the bridge crossing into the S₀ mode.

## 2. Evidence: island 16 is an outlier
log Z_r: island 16 −530.731; the other 15 −531.729 … −531.168, mean −531.458, sd 0.136 → island 16 is +5.3 sd and holds
weight max_W 0.120 (R_eff 14.93 of 16) (R/collect/island_logZ.json; R/eval.bin.json `evidence`). log Ẑ (log-mean-exp of 16)
−531.386; without island 16 −531.449 (Δ −0.064). σ̂ 0.224 with it, 0.136 without. The occupancy estimates, which do not use
the island weights, give −531.473 … −531.475 (R/eval.bin.json `evidence.logZ_occ` M1–M1000), close to the 15-island value.

## 3. Effect on selection, π̂, PIPs
- **Selection: none.** MPM = HPM = S₀ = 10/10, 0 FP, F gap 2.3e-13 (R/eval.bin.json `selection`). PIP_eq min true
  0.99999999999996, max null 0.0257, 0 nulls > 0.1 (R/result/result.json `pip`). Measured island agreement: max PIP range
  over the 16 islands 0.000996, max sd 0.00029 (R/eval.bin.json `pip.island_spread`): island 16's PIPs agree with the others
  to < 0.001, so no PIP and no selection depends on it.
- **π̂(S₀) = exp(F_S0 − log Ẑ):** 0.328 as reported; 0.350 without island 16; 0.359 with the occupancy log Ẑ (M1). So
  island 16 lowers π̂ by ≈ 6–9 %: the reported 0.328 is on the low side. Upper bound from the deterministic
  log Z_T (−531.730): π̂ ≤ 0.463.
- **PIPs:** unchanged to < 0.001 (above).

## Gate outcome (HQ rule, PROPOSAL §2)
All stages COMPLETED, no kill rule, card PASS, and the one failed check (low_ESS) is explained above with no effect on the
selection or the PIPs, and a ≤ 9 % downward effect on π̂. **SNR 2 counts as clean → SNR 1.5 may proceed.**
Report π̂(S₀) for SNR 2 as 0.328 (range 0.328–0.359 by evidence estimator).
