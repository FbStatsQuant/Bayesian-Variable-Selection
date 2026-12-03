# Why π̂(S₀) "rises" as SNR falls (lead, 2026-12-01; files only, no new fit)
Records `…/records/p1m_s1/<run>/` (`…` = /home/fb31/Bayesian-Variable-Selection/_local/engineering): eval.bin.json
(`selection.F_S0`, `evidence.{logZ, logZ_T, logZ_occ.M1}`, `store.pi_T_hat`), result/result.json (`evidence.sigma_hat_logZ`,
`pip.sum_pip`). Top models: the store law `law.bin` on NOTS scratch `/scratch/fb31/SMC-BVS/runs/p1m_s1/<run>/law.bin`
(sections F, w, model_ptr, model_idx; 1,000,000 models; section SHA-256 verified), read 2026-12-01 by one niced read-only
ssh call; output reproduced below. Shuffled runs mapped back to original columns with the run's perm.i32.

## 1. Three estimates of π(S₀) = exp(F_S0 − log Z)
| shuffled rung | F_S0 | log Ẑ (sd over islands) | π̂ reported | π via occupancy log Z (M1) | upper bound exp(F_S0 − log Z_T) | Σ PIP |
|---|---|---|---|---|---|---|
| SNR 3 | −358.377 | −356.991 (0.043) | 0.250 | 0.250 | ≤ 0.335 | 11.51 |
| SNR 2 | −532.500 | −531.386 (0.224) | 0.328 | 0.359 | ≤ 0.463 | 11.08 |
| SNR 1.5 | −681.431 | **−681.266 (0.838)** | **0.848** | 0.213 | **≤ 0.294** | 11.74 |
log Z_T = log Σ_store e^F is a deterministic LOWER bound on log Z (eval.bin.json `store.deterministic_bound`), so
π(S₀) ≤ exp(F_S0 − log Z_T). At SNR 1.5, log Ẑ (−681.266) lies BELOW log Z_T (−680.206) and `store.pi_T_hat` = 2.89 > 1:
the 16-island estimate under-shoots, which inflates π̂ to 0.848, above the hard bound 0.294. The 0.848 is estimator noise
(island log-Z sd 0.84), not posterior mass. (SNR 3 index order: 0.253 / 0.250 / ≤ 0.335, same data as SNR 3 shuffled.)

## 2. Where the rest of the mass sits (store law, share of the stored mass)
| rung | S₀ | S₀ + 1 null | S₀ + 2 | S₀ + ≥ 3 | missing a truth | top competitors (extra original column: F − F_S0, share) |
|---|---|---|---|---|---|---|
| SNR 3 | 0.386 | 0.463 | 0.122 | 0.029 | 0.000 | +424316: −1.72, 0.069; +424316+454565: −2.46, 0.033; +454565: −2.68, 0.027 |
| SNR 2 | 0.500 | 0.477 | 0.023 | 0.000 | 0.000 | +511129: −3.74, 0.012; +494275: −4.56, 0.005; +454571: −4.64, 0.005 |
| SNR 1.5 | 0.347 | 0.450 | 0.147 | 0.054 | 0.003 | +964782: −1.87, 0.053; +123513: −2.13, 0.041; both: −2.56, 0.027 |
Raw output (law.bin reads): hash_ok True in all four runs; index-order SNR 3 identical to shuffled SNR 3 (same model set
and shares, as expected for the same data).

## Paragraph (for the final report and Writing)
π(S₀) does not rise as SNR falls. The reported π̂ = exp(F_S0 − log Ẑ) divides an exact score by a noisy evidence estimate.
At SNR 1.5 the island log-evidence spread is 0.84, and the estimate falls below the engine's deterministic lower bound
log Z_T, so π̂ = 0.848 overstates π(S₀). The bound caps it at 0.294, and the occupancy estimate gives 0.213. With the
consistent estimators, π(S₀) is 0.25 / 0.36 / 0.21 by occupancy and ≤ 0.34 / 0.46 / 0.29 by the bound at SNR 3 / 2 / 1.5.
That is roughly flat with no monotone trend. In every rung almost all of the remaining mass sits on S₀ plus one or two null
columns: 45–48 % on S₀ + 1 null, ≤ 0.3 % on models missing a truth (store law). The share depends on whether the dataset
happens to contain a near-tied null. SNR 3 has column 424316 at ΔF −1.7, and SNR 1.5 has 964782 at −1.9, while SNR 2's
best null is at −3.7. Each rung is a different dataset (seed), so this is data-specific, not an SNR effect. None of this
touches the selection: every truth has PIP ≥ 0.997 and every null ≤ 0.222 (result.json).
