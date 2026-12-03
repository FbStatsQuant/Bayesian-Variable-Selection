# low_ESS check, shuffled 1M SNR 3 (lead, 2026-12-01; local; read-only)
Fit `records/p1m_s1/L_p1e6_c901_snr3_perm_r01` (R). Engine tag p1m-freeze-F2 (E = Scripts/SMC_BVS/engine_v4).

## 1. Island 16 per-stage ESS (the full st_ess section, not only the minimum)
Owls records keep only each island's minimum (R/result/result.json `ess.per_island[].min_ess`). The per-stage values are in
the island file's `st_ess` section (f64 [T]), on NOTS scratch `/scratch/fb31/SMC-BVS/runs/p1m_s1/L_p1e6_c901_snr3_perm_r01/
island_16.bin` (3,051,264,320 B). Read 2026-12-01 by one niced ssh call with the deployed `s1_result.read_sections(...,
verify=True)` (section hashes verified); island 1 read the same way as a reference. ESS/N by stage 1..34:
- island 16: 0.241, 0.797, 0.858, 0.868, 0.883, 0.892, 0.904, 0.913, 0.998, 0.924, 0.995, 0.929, 0.989, 0.953, 1.0, 0.927,
  0.997, 0.928, 1.0, 0.913, 1.0, 0.906, 1.0, 0.901, 0.894, 0.896, 0.902, 0.896, 0.86, 0.999, 0.918, 0.889, 0.891, 0.931
- island 1:  0.974, 0.794, 0.852, 0.868, 0.88, 0.892, 0.904, 0.912, 0.998, 0.923, 0.995, 0.926, 0.985, 0.914, 1.0, 0.933,
  0.997, 0.923, 1.0, 0.918, 1.0, 0.904, 1.0, 0.9, 0.897, 0.895, 0.907, 0.89, 0.833, 0.999, 0.918, 0.905, 0.897, 0.935
- φ grid (same in both): stage 1 = 0 → 0.0417, then 0.0638, 0.0767, … 1.0.
Only stage 1 (the first reweighting, φ 0 → 0.0417) is below 0.5 N; from stage 2 on island 16 is 0.80–1.00, stage by stage
within ~0.04 of island 1. Other 15 islands' minima: 0.79–0.86 N (result.json). "Recovered" = after stage 1, island 16's ESS
is indistinguishable from the other islands'.

## 2. What checks_passed_final covers
E/include/v4/merge.h:486-487: `for (double e : ess_all) if (e < 0.5 * ms.N) out.low_ESS = true;`
`out.checks_passed_final = !(out.E1 || out.E2 || out.E3 || out.low_ESS);` (ess_all = every island's st_ess, every stage).
Record: R/eval.bin.json `low_empirical_ESS` true, `checks_passed_final` false; E1/E2/E3 false. So it is false here only
because of the one island-stage above. **It is NOT part of the "clean" definition used by the SNR 2 gate**: clean = all
stages COMPLETED, no kill rule fired, data card PASS (PROPOSAL_1M_S1.md §2, adviser m2; ops `rules.py`), so SNR 2 went
ahead with checks_passed_final = false on the SNR 3 shuffled fit.

## 3. Effect on reported numbers
- Selection: MPM = {j : pip_eq > 0.5}, pip_eq = equal-weight mean of the 16 islands' PIPs (E/include/v4/merge.h:396-398).
  One island moves any pip_eq by at most 1/15 ≈ 0.067 if dropped. Reported min true PIP 1.0, max null PIP 0.222
  (R/result/result.json): both stay on their side of 0.5 whatever island 16's PIPs are, so the MPM ({1..10}) cannot change.
  HPM = S0 is a scored model (F exact, eval.bin.json `F_S0`, gap 0), not an island average.
- Evidence / π̂(S0) = exp(F_S0 − log Ẑ): island 16's log Z_r = −356.9341 (R/island_16.bin.json `logZ`), inside the other
  15's range (−357.0844 … −356.9137; island 14 is higher), +1.3 sd above their mean. log Ẑ (log-mean-exp of the 16,
  = eval.bin.json evidence.logZ −356.99069) becomes −356.99458 without island 16: Δ = −0.0039, so π̂(S0) 0.2500 → ≈ 0.2510.
  σ̂ 0.0429 → 0.0415 without it. R_eff 15.97 of 16 (eval.bin.json evidence).
- PIPs: as above, any PIP changes by ≤ 0.067 by construction; the per-island PIP vectors (fit.bin `pip_r`, NOTS) were not
  re-read, so the actual change is bounded, not measured.
