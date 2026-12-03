# 1M S1 ladder results (lead; living file; local, not in git). n 500, p 10⁶, engine p1m-freeze-F2, N 2,500, R′ 16.
Records: `…/records/p1m_s1/<run>/` (`…` = /home/fb31/Bayesian-Variable-Selection/_local/engineering). Headline = shuffled.
π(S₀) rule (manager 2026-12-01): occupancy value with the deterministic bound beside it; raw π̂ only as a note where
log Ẑ < log Z_T. Basis: PIHAT_CHECK.md.

| rung (run) | exact (MPM = S₀) | found / FP | π(S₀) occupancy (≤ bound) | raw π̂ note | min true PIP / max null PIP | T | billed CPU-h | stated length | gate |
|---|---|---|---|---|---|---|---|---|---|
| SNR 3 shuffled (L_p1e6_c901_snr3_perm_r01) | yes | 10 / 0 | 0.250 (≤ 0.335) | — (log Ẑ ≥ log Z_T) | 1.0 / 0.222 | 34 | 496.0 | 3.11 h | clean; low_ESS explained (LOWESS_CHECK_snr3_shuffled.md) |
| SNR 3 index order, footnote (L_p1e6_c901_snr3_r01) | yes | 10 / 0 | 0.250 (≤ 0.335) | — | 1.0 / 0.221 | 12 | 404.0 | 2.82 h | clean |
| SNR 2 shuffled (L_p1e6_c902_snr2_perm_r01) | yes | 10 / 0 | 0.359 (≤ 0.463) | — | 1.0 / 0.026 | 29 | 384.3 | 2.35 h | clean; low_ESS explained (LOWESS_CHECK_snr2_shuffled.md) |
| SNR 1.5 shuffled (L_p1e6_c903_snr1p5_perm_r01) | yes | 10 / 0 | 0.213 (≤ 0.294) | raw 0.848 = noise (log Ẑ −681.27 < log Z_T −680.21; sd 0.84) | 0.997 / 0.197 | 29 | 430.8 | 2.71 h | clean (checks_passed_final true) |
| SNR 1 shuffled (L_p1e6_c904_snr1_perm_r01) | **no**: MPM = HPM = {one truth} | 1 / 0 | 5.1e-21 (≤ 5.3e-21); selected model 0.699 (≤ 0.720) | — (log Ẑ −697.616 ≥ log Z_T −697.653) | 1.2e-7 / 0.006 | 6 | 204.3 | 2.20 h | clean (checks_passed_final true); failure_type statistical: F(S₀) − F(MPM) = −46.36 |
Sources per row: eval.bin.json (`selection`, `evidence.logZ_occ.M1`, `evidence.logZ_T`), result/result.json (`pip`,
`cost`), collect/timing.json (`b_stated_length_s`). SNR 1.5 record carries result/CORRECTION_pi.md (in its SHA256SUMS).

## Why π(S₀) does not trend with SNR (from PIHAT_CHECK.md)
π(S₀) does not rise as SNR falls. The reported π̂ = exp(F_S0 − log Ẑ) divides an exact score by a noisy evidence estimate.
At SNR 1.5 the island log-evidence spread is 0.84, and the estimate falls below the engine's deterministic lower bound
log Z_T, so π̂ = 0.848 overstates π(S₀). The bound caps it at 0.294, and the occupancy estimate gives 0.213. With the
consistent estimators, π(S₀) is 0.25 / 0.36 / 0.21 by occupancy and ≤ 0.34 / 0.46 / 0.29 by the bound at SNR 3 / 2 / 1.5.
That is roughly flat with no monotone trend. In every rung almost all of the remaining mass sits on S₀ plus one or two null
columns: 45–48 % on S₀ + 1 null, ≤ 0.3 % on models missing a truth (store law). The share depends on whether the dataset
happens to contain a near-tied null. SNR 3 has column 424316 at ΔF −1.7, and SNR 1.5 has 964782 at −1.9, while SNR 2's
best null is at −3.7. Each rung is a different dataset (seed), so this is data-specific, not an SNR effect. None of this
touches the selection: every truth has PIP ≥ 0.997 and every null ≤ 0.222 (result.json).

## Ladder summary (final; lead, 2026-12-01)
- **Success (MPM = S₀ exactly), shuffled order:** SNR 3 yes, SNR 2 yes, SNR 1.5 yes, SNR 1 no. Index-order SNR 3 (footnote): yes.
- **SNR 1 failure is statistical, not search:** the posterior prefers the 1-variable model by 46.4 nats (F(S₀) −744.34 vs
  F(MPM) −697.98; eval.bin.json `selection`); its one variable is a true column (PIP 0.9999); the other nine true PIPs are
  1.2e-7 … 0.139; no null > 0.1 (result/result.json `pip`). As predicted in ADVISER_A §3 (weakest-truth z ≈ 5.1 < ≈ 5.7 needed).
- **Boundary:** between SNR 1.5 (exact) and SNR 1 (fails); SNR 1.25 not run (needs HQ).
- **Stated length of a 1M fit (n 500, shuffled):** 2.2–3.1 h end to end, 204–496 billed CPU-h (islands 4-wide on long).
- **Budget:** 2,002.45 billed CPU-h of the 3,000 cap (sum of the 8 fits' collect/cost.json, incl. data jobs and the R0
  rescoring; the two failed 2-s data jobs ≈ 0.001 excluded). No kill rule fired; no OOM/TIMEOUT; every stage COMPLETED.
- **Explanation files:** LOWESS_CHECK_snr3_shuffled.md, LOWESS_CHECK_snr2_shuffled.md, ISLAND16_CHECK.md, PIHAT_CHECK.md,
  TGATE_RULING_shuffled_snr3.md; timing TIMING.md; SNR 3 detail SNR3_REPORT.md.
