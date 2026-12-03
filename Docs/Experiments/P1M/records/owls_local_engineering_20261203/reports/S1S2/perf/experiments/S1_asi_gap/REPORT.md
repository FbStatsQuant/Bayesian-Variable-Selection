# S1 Gap to ASI: Post-Hoc Diagnosis (SMC-BVS v3.1.1 vs ASI, 0 fits)

**Scope & validation.** Post-hoc analysis of all 1,600 shared S1 fits (reps 1–100 across `S1_01`–`S1_16`), with full re-scoring on all **200 Hamming-loss fits** (which strictly contain all **15 exact-loss fits**). Data `(X, y)` were regenerated via `gen_data` (`Experiments/S1S2/harness/generate.R`) and scored under our exact engine posterior (`v3_score` from `ext/smcbvs_core@7100bb3b`) and ASI's exact target posterior (`ASI_sampler.m`: `g = 9`, `gprior = 0`, `h = 10/p`, `sigmasqalpha = sigmasqbeta = 0`). ASI `.rds` records store full `p`-length `pip` vectors for all 200 fits.
- **Validation PASS:** across all 200 fits (10,000 `top_models` entries), `max |F_rescored − top_models$F| = 9.09e-13` (≤ 1e-12); `max |F − diag_post|` = `4.55e-13` for `S0`, `MPM`, and `HPM`.
- **Files:** script [analyze_S1_asi_gap.R](/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/experiments/S1_asi_gap/analyze_S1_asi_gap.R); per-fit table (200 rows × 110 cols) [S1_asi_gap_per_fit.tsv](/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/experiments/S1_asi_gap/S1_asi_gap_per_fit.tsv).

## 1. Pre-stated classification rule & summary counts

With tolerance `tol = 1e-10` on `v3_score` log-posterior `F = log_m + log_prior`, each loss fit is assigned mutually exclusively to:
- **S (Search miss):** `F(S0) > F(HPM) + tol` or `F(ASI) > F(HPM) + tol`.
- **R (Selection-rule effect):** not S, and `HPM` or `mpm_list` equals `S0` or `ASI` (while `MPM` does not).
- **P (Prior/slab difference):** neither S nor R, and `F(HPM) ≥ max(F(S0), F(ASI)) − tol`.
- **Other:** anything else. (Zero `S∩R` overlaps and zero `Other` fits occurred.)

**Headline:** **S = 0** across all 15 exact losses and all 200 Hamming losses. Every loss is either **P** (11/15 exact; 181/200 Hamming) or **R** (4/15 exact; 19/200 Hamming). Notably, the 4 S1 "search" failures in the stored `failure_type` field (`F(S0) > F(MPM)`) are all **R** fits where SMC-BVS already found `S0` at rank 1 (`HPM = S0`).

| Setting | `(n, p, SNR)` | Hamming losses | Exact losses | R | S | P | Option 1 closes: HPM / `mpm_list` |
|---|---|---:|---:|---:|---:|---:|---|
| `S1_01` | `(500, 500, 0.5)` | 14 | 0 | 0 | 0 | 14 | 0 / 0 |
| `S1_02` | `(500, 500, 1)` | 39 | 0 | 3 | 0 | 36 | 4 / 0 |
| `S1_03` | `(500, 500, 2)` | 3 | 3 | 1 | 0 | 2 | 1 / 0 |
| `S1_04` | `(500, 500, 3)` | 4 | 4 | 1 | 0 | 3 | 1 / 0 |
| `S1_05` | `(500, 5000, 0.5)` | 13 | 0 | 0 | 0 | 13 | 0 / 0 |
| `S1_06` | `(500, 5000, 1)` | 28 | 0 | 2 | 0 | 26 | 2 / 0 |
| `S1_07` | `(500, 5000, 2)` | 1 | 1 | 0 | 0 | 1 | 0 / 0 |
| `S1_08` | `(500, 5000, 3)` | 1 | 1 | 0 | 0 | 1 | 0 / 0 |
| `S1_09` | `(1000, 500, 0.5)` | 10 | 0 | 1 | 0 | 9 | 1 / 0 |
| `S1_10` | `(1000, 500, 1)` | 36 | 0 | 4 | 0 | 32 | 5 / 0 |
| `S1_11` | `(1000, 500, 2)` | 1 | 1 | 0 | 0 | 1 | 0 / 0 |
| `S1_12` | `(1000, 500, 3)` | 1 | 1 | 1 | 0 | 0 | 1 / 0 |
| `S1_13` | `(1000, 5000, 0.5)` | 16 | 0 | 1 | 0 | 15 | 1 / 0 |
| `S1_14` | `(1000, 5000, 1)` | 29 | 0 | 4 | 0 | 25 | 5 / 0 |
| `S1_15` | `(1000, 5000, 2)` | 2 | 2 | 1 | 0 | 1 | 1 / 1 |
| `S1_16` | `(1000, 5000, 3)` | 2 | 2 | 0 | 0 | 2 | 0 / 0 |
| **Total 15 exact (SNR 2–3)** | | **15** | **15** | **4** | **0** | **11** | **4 / 1** |
| **Low-SNR (SNR 0.5 / 1)** | | **185 (53 / 132)** | **0** | **15 (2 / 13)** | **0** | **170 (51 / 119)** | **18 (2 / 16) / 0** |
| **All 200 Hamming losses** | | **200** | **15** | **19** | **0** | **181** | **22 / 1** |

## 2. The 15 exact losses (all SNR 2–3): `S0 + 1` noise variable, driven by the slab

Every exact loss has `ASI = S0` (`TP=10, FP=0, FN=0`) and `SMC MPM = S0 ∪ {j}` (`TP=10, FP=1, FN=0`), with a single borderline noise variable `j`: median `PIP_smc = 0.541` (`[0.504, 0.617]`), `PIP_list = 0.537` (`[0.500, 0.619]`), `PIP_asi = 0.406` (`[0.365, 0.483]`). In all 15/15 fits, `S0` is in our top store (`pi_S0 > 0`) and in `top_models` at **rank 1** (the 4 R fits) or **rank 2** (the 11 P fits).

| Fit | `(n, p, SNR)` | Cls | Extra `j` | `PIP` (SMC / list / ASI) | `ΔF_smc(MPM−S0)` | `ΔF_smc(HPM−S0)` (`Δlog_m`, `Δlog_p`) | `ΔF_asi(MPM−S0)` | `S0` rank | Opt 1 |
|---|---|---|---:|---|---:|---|---:|---:|---|
| `S1_03/37` | `500, 500, 2` | P | 188 | `0.531 / 0.529 / 0.410` | `+0.126` | `+0.126` (`+4.625`, `-4.499`) | `-0.318` | 2 | none |
| `S1_03/79` | `500, 500, 2` | R | 228 | `0.551 / 0.545 / 0.406` | `-0.002` | `0.000` (`HPM = S0`) | `-0.457` | 1 | HPM |
| `S1_03/95` | `500, 500, 2` | P | 169 | `0.594 / 0.592 / 0.460` | `+0.249` | `+0.249` (`+4.747`, `-4.499`) | `-0.205` | 2 | none |
| `S1_04/10` | `500, 500, 3` | P | 127 | `0.530 / 0.528 / 0.406` | `+0.042` | `+0.042` (`+4.541`, `-4.499`) | `-0.391` | 2 | none |
| `S1_04/33` | `500, 500, 3` | R | 131 | `0.510 / 0.507 / 0.386` | `-0.030` | `0.000` (`HPM = S0`) | `-0.467` | 1 | HPM |
| `S1_04/36` | `500, 500, 3` | P | 220 | `0.517 / 0.515 / 0.395` | `+0.029` | `+0.029` (`+4.528`, `-4.499`) | `-0.415` | 2 | none |
| `S1_04/76` | `500, 500, 3` | P | 378 | `0.585 / 0.583 / 0.459` | `+0.277` | `+0.277` (`+4.776`, `-4.499`) | `-0.158` | 2 | none |
| `S1_07/56` | `500, 5000, 2` | P | 1413 | `0.541 / 0.537 / 0.414` | `+0.087` | `+0.087` (`+6.899`, `-6.811`) | `-0.352` | 2 | none |
| `S1_08/99` | `500, 5000, 3` | P | 2114 | `0.519 / 0.515 / 0.401` | `+0.027` | `+0.027` (`+6.838`, `-6.811`) | `-0.382` | 2 | none |
| `S1_11/53` | `1000, 500, 2` | P | 284 | `0.508 / 0.507 / 0.382` | `+0.020` | `+0.020` (`+4.519`, `-4.499`) | `-0.458` | 2 | none |
| `S1_12/48` | `1000, 500, 3` | R | 26 | `0.617 / 0.619 / 0.429` | `-0.056` | `0.000` (`HPM = S0`) | `-0.523` | 1 | HPM |
| `S1_15/36` | `1000, 5000, 2` | R | 3883 | `0.504 / 0.500 / 0.365` | `-0.121` | `0.000` (`HPM = mpm_list = S0`) | `-0.596` | 1 | HPM, `mpm_list` |
| `S1_15/85` | `1000, 5000, 2` | P | 2961 | `0.611 / 0.610 / 0.483` | `+0.402` | `+0.402` (`+7.213`, `-6.811`) | `-0.073` | 2 | none |
| `S1_16/27` | `1000, 5000, 3` | P | 394 | `0.541 / 0.538 / 0.404` | `+0.061` | `+0.061` (`+6.872`, `-6.811`) | `-0.412` | 2 | none |
| `S1_16/61` | `1000, 5000, 3` | P | 2242 | `0.562 / 0.561 / 0.431` | `+0.204` | `+0.204` (`+7.015`, `-6.811`) | `-0.266` | 2 | none |

**Mechanism of the 11 P exact losses (and why the 4 R fits sit on the same boundary):**
Under our posterior, `HPM = MPM = S0 ∪ {j}` beats `S0` by `+0.020` to `+0.402` nats (median `+0.087`). Under ASI's posterior, `S0` beats `S0 ∪ {j}` in **11/11** by `0.073` to `0.458` nats (median `-0.352`). Splitting `(SMC − ASI)` on `ΔF(S0 ∪ {j} − S0)` reveals:
1. **Model prior pushes *against* SMC's FP:** at `k = 10 → 11`, SMC's `BB(1,p)` step `−log((2p−11)/11)` (`−4.499` / `−6.811`) is **−0.60 nats stricter** than ASI's `h = 10/p` step `log(10/(p−10))` (`−3.892` / `−6.213`).
2. **Slab Occam penalty drives the loss:** on standardised `X` (`X'X` diagonal `n−1`), ASI's `V_γ = 9I` imposes an Occam factor `−½ log(9(n−1)+1)` (`−4.20` / `−4.55`), whereas SMC's `g = n` slab imposes `−½ log(n+1)` (`−3.11` / `−3.45`) — **+1.09 nats (`≈ ½ log 9`) looser** per variable (the residual `Q`/IG(0.01,0.01) difference is only `−0.03` nats).
3. **Net shift = `−0.60 + 1.05 = +0.44 nats`** in favour of adding an 11th variable under SMC. That exact `+0.44` nat shift moves a noise variable's log-odds from `−0.37` (`PIP ≈ 0.41` in ASI) to `+0.16` (`PIP ≈ 0.54` in SMC). Even in the 4 R fits, `ΔF_smc(MPM−S0) ∈ [−0.121, −0.002]` vs `ΔF_asi ∈ [−0.596, −0.457]`, so the same `+0.45` nat shift pushed superset-averaged `PIP_smc` just above 0.5 while `HPM` stayed `S0`.

## 3. The 185 low-SNR Hamming losses (SNR 0.5 & 1): opposite sign, driven by `BB(1, p)`

Across the 185 low-SNR Hamming losses (`SNR = 0.5`: 53; `SNR = 1`: 132), **R = 15, S = 0, P = 170**:
- **Pattern:** **0 FP for both SMC and ASI** across all 185 fits (`FP_smc = 0`, `FP_asi = 0`). SMC simply misses more true variables: at `SNR = 0.5`, `|MPM| − |ASI| = −1` in 53/53 fits (`529` vs `476` FN); at `SNR = 1`, `|MPM| − |ASI| ∈ [−5, −1]` (median `−1`; `1,089` vs `864` FN). Variables selected by ASI but missed by SMC have median `PIP_smc = 0.299` (`[0.143, 0.500]`) vs `PIP_asi = 0.685` (`[0.502, 0.863]`) at SNR 0.5, and `0.331` (`[0.055, 0.498]`) vs `0.658` (`[0.500, 0.973]`) at SNR 1.
- **Top-store presence:** `ASI`'s model is in our `top_models` in **184/185** low-SNR fits (199/200 overall). `S0` is in our store in `0/53` (SNR 0.5) and `13/132` (SNR 1, `1/132` in top 50), not due to search failure, but because `F(HPM) − F(S0)` is huge (median `~20–70` nats; `S0` has negligible posterior mass at low SNR).
- **Mechanism of the 170 P low-SNR losses (prior vs marginal likelihood):** here `HPM` is *smaller* than `ASI`. At `k = 0 → 1` (`SNR = 0.5`, 51 P fits), SMC's `BB(1,p)` penalty `−log(2p−1)` (`−6.91` / `−9.21`) is **+3.00 nats (`≈ log 20`) steeper** than ASI's `h = 10/p` (`−3.89` / `−6.21`). SMC's looser `g = n` slab offsets only `−1.08` nats (`−1.10` Occam, `+0.02` fit), leaving a net **+1.92 nat** preference for the smaller model under SMC (`ΔF_smc(HPM−ASI)` median `+0.94`, vs `ΔF_asi` median `−0.99`; ASI prefers `ASI` in 51/51). At `SNR = 1` (119 P fits, median `|HPM| − |ASI| = −2`), `ΔF_smc(HPM−ASI)` median `+1.04` (`Δlog_m = −9.64`, `Δlog_p = +11.32`); the `(SMC − ASI)` shift is **+1.33 nats** (`+3.51` from `BB(1,p)` vs `−1.65` from `log_m`). Thus, **at low SNR, `BB(1, p)`'s small-`k` penalty drives the entire gap** (whereas ASI's fixed `h = 10/p` is oracle-calibrated to `s0 = 10`).

## 4. Does Option 1 (HPM or `mpm_list`) close the gap?

| Rule (all 1,600 S1 shared fits) | Exact / 1,600 | Exact W/L vs ASI | Closes 15 exact losses | Mean Hamming | Hamming W/L vs ASI | Closes 200 Hamming losses |
|---|---:|---|---:|---:|---|---:|
| Baseline `MPM` (`pip > 0.5`) | 759 | `1 / 15` | — | 4.4013 | `9 / 200` | — |
| Option 1a: `HPM` (`extra$hpm`) | 762 (`+3`) | `0 / 11` | **4 / 15** | 4.4112 (`+0.010`) | `9 / 194` | **22 / 200** (improves 24, worsens 15) |
| Option 1b: `mpm_list` (`pip_list > 0.5`) | 760 (`+1`) | `1 / 14` | **1 / 15** | 4.4019 (`+0.001`) | `9 / 200` | **1 / 200** (improves 1, worsens 1) |
| Reference: `ASI` | 773 | — | — | 4.2237 | — | — |

- **`HPM`:** closes all 4 R exact losses, **but drops SMC's sole exact win over ASI** (`S1_03/35`, where `MPM = mpm_list = S0` while `HPM = ASI = S0 \ {3}`), yielding only `+3` net exact fits. On Hamming, HPM closes 22/200 losses (19 R fits + 3 SNR=1 P fits where HPM picks a different true variable of the same size) but worsens 15/200 losses and **worsens global mean Hamming** across all 1,600 fits (26 better vs 33 worse, `+0.0100`).
- **`mpm_list`:** flips only 1 exact loss (`S1_15/36`, `0.5038 → 0.4998` boundary noise) and leaves Hamming essentially unchanged (`1/200` closed, `9/200` W/L).
- **Takeaway for next steps:** The S1 gap to ASI has **zero search component (`S = 0`)**. Option 1 alone cannot close the 11/15 exact losses or 170/185 low-SNR Hamming losses, and HPM slightly hurts global Hamming. The 11/15 high-SNR exact losses are purely a **+0.44 nat slab-variance difference** (`g = n` vs `V_γ = 9I`, which acts like `g = 9(n−1)` on standardised `X`), fixable at CHEAP theory cost only if we want a larger `g = c·n` (`c > 1`); the 170/185 low-SNR Hamming losses reflect `BB(1,p)`'s principled small-`k` conservatism vs ASI's fixed `h = 10/p`.

**HQ line:**
S1 gap to ASI: of 15 exact losses, R=4, S=0, P=11, other=0; option 1 closes 4/15 (HPM, net +3/1600 due to 1 loss on S1_03/35) and 1/15 (mpm_list); Hamming 200: R=19, S=0, P=181, other=0 (HPM closes 22/200 but worsens 15/200 and global mean Hamming +0.010; mpm_list closes 1/200).
