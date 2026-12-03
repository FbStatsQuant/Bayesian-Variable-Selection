# X2 & X5c Dry-Run and Verification Test Report

2026-11-27. Verification of [`x2_analysis.R`](/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/experiments/X2/x2_analysis.R) and [`x5c_evidence.R`](/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/experiments/X2/x5c_evidence.R) on archived campaign records (no new fits), the 30 verification patched fits, and the 2 pilot harness records. All runs executed on Owls under `nice -n 19` with single-thread BLAS (`OMP/OPENBLAS/MKL/BLIS/VECLIB=1`). No frozen engine, campaign record, `perf_engine/`, designer folder, or git-tracked file was modified.

## Ready-to-Run Fresh X1 Commands

```bash
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
X2=/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/experiments/X2

# Minimum package (tranches a + b, reps 141-160; G2 at nu=3.52 reported UNTESTED):
nice -n 19 Rscript "$X2/x2_analysis.R"  --records-dir <X1_RUNS>/smcbvs --reps 141-160 --tranches a,b   --out-dir "$X2/fresh_ab" --cores 8
nice -n 19 Rscript "$X2/x5c_evidence.R" --records-dir <X1_RUNS>/smcbvs --reps 141-160 --tranches a,b   --out-dir "$X2/fresh_ab" --cores 8

# Recommended package (tranches a + b + c, reps 141-160):
nice -n 19 Rscript "$X2/x2_analysis.R"  --records-dir <X1_RUNS>/smcbvs --reps 141-160 --tranches a,b,c --out-dir "$X2/fresh_abc" --cores 8
nice -n 19 Rscript "$X2/x5c_evidence.R" --records-dir <X1_RUNS>/smcbvs --reps 141-160 --tranches a,b,c --out-dir "$X2/fresh_abc" --cores 8
```

---

## Test (1): Archived Campaign Dry Run (`runs/S1S2/smcbvs`, reps 1–100, X1 settings)

### 1a. Tranches `a,b,c` (28 settings × 100 reps = 2,800 fits)

Outputs: `test_archived_abc/{X2_RESULT.md,X5C_RESULT.md,x2_*.tsv,x5c_*.tsv}`.

- **X2 Decision:** **Option 1b: recommend R2 (list-PIP MPM)** (R1 fails G2 at S2 ν = 3.52; R2 passes all checks).
- **Pre-declared Tests and Guards:**

| Check | Stratum (n) | R1 (HPM) vs R0 | R1 Status | R2 (list-PIP MPM) vs R0 | R2 Status |
|---|---|---|---|---|---|
| **P1** (exact 1-sided McNemar, Holm 0.05) | S2 ν=6 (1,200) | W=72, L=19, p_raw=9.836e-09, p_holm=9.836e-09 | **PASS** | W=60, L=6, p_raw=1.363e-12, p_holm=2.726e-12 | **PASS** |
| **P2** ((W−L)/N_primary ≥ 0.02) | S2 ν=6 (1,200) | +0.0442 (`n!=240`) | **PASS** | +0.0450 (`n!=240`) | **PASS** |
| **G1** (exact(rule) ≥ exact(R0)) | strong S1 (400) | 380 vs 378 (+2) | **PASS** | 378 vs 378 (+0) | **PASS** |
| **G2a** (mean ΔHam ≤ +0.05) | S2 ν=6 (1,200) | −0.2242 | **PASS** | −0.3517 | **PASS** |
| **G2b** (mean ΔHam ≤ +0.05) | strong S1 (400) | −0.0050 | **PASS** | +0.0000 | **PASS** |
| **G2c** (mean ΔHam ≤ +0.05) | S2 ν=3.52 (1,200) | +0.1558 | **FAIL** | −0.0700 | **PASS** |
| **Overall Rule Pass** | — | — | **FAIL** | — | **PASS** |

- **Tie rule (if both passed):** mean Hamming over 2,400 X2 S2 fits: R1 = 3.7071, R2 = 3.5304, R2 − R1 = −0.1767 (< −0.05 → R2).
- **Paired bootstrap (10,000 resamples within cell, seed 20261127):**
  - `S2_nu6` exact: R1−R0 `+0.0442 [+0.0292, +0.0592]`; R2−R0 `+0.0450 [+0.0333, +0.0583]`.
  - `S2_nu3.52` Hamming: R1−R0 `+0.1558 [+0.0892, +0.2233]`; R2−R0 `−0.0700 [−0.1283, −0.0167]`.
  - `S2_X2_pooled` Hamming: R2−R1 `−0.1767 [−0.2158, −0.1404]`.
- **Strong-S1 `S0 + 1` cases (p=500, n=400):** 22 non-exact under R0, of which 21 are `S0 + 1` null variable; R1 is exact in 3, R2 in 0.
- **Graceful degradation (no `pip_r` / `final_models` in archived records):** R3 reported as `Unavailable (0 / 2800 fits)`; particle outside mass reported as `Unavailable (0 / 2800 ok fits)`, Gate G-M as `UNTESTED`.
- **X5c Fix E replay:** 2,800 / 2,800 pre-existing fields bit-identical; 464 adjusted (`raw_gap > 0`); **267** raw flagged (`raw_gap > 1`: 238 in S2 ν=6, 29 in S2 ν=3.52, 0 in strong S1; max gap 13.1629); **0** reported below bound (`reported_gap > 0` = 0, `reported_gap > 1` = 0) → **PASS**. PIP-based lower bound `tv_lb` is significantly higher in flagged fits (median 0.0484, q90 0.7333 vs unflagged 0.0170, q90 0.0655; 1-sided Wilcoxon p = 6.070e-56).

### 1b. Tranches `a,b` Only (1,600 fits, tranche c absent)

Outputs: `test_archived_ab/{X2_RESULT.md,x2_*.tsv}`.

- Confirms `G2c (S2 nu=3.52)` is reported **UNTESTED** (`n = 0`, `dHam = NA`), both R1 and R2 pass the tested checks, tie-break fires on the 1,200 `S2_nu6` fits (R2 − R1 = −0.1275 < −0.05 → R2), and the decision appends the mandatory caveat:
  `Option 1b: recommend R2 (list-PIP MPM) via Hamming tie-break [NOTE: tranche c absent; G2 at S2 nu=3.52 is UNTESTED]`.

---

## Cross-Check Against `JOINT_PLAN.md` §2 and §4

| Quantity | `JOINT_PLAN.md` | Dry-Run / Cross-Check Output | Match |
|---|---|---|---|
| S2 ν=6 exact (R0 / R1 / R2, n=1,200) | 523 / 576 / 577 | 523 / 576 / 577 | Exact |
| S2 ν=6 Hamming (R0 / R1 / R2) | 2.312 / 2.087 / 1.960 | 2.312 / 2.087 / 1.960 | Exact |
| S2 ν=6 paired W, L (R1 vs R0; R2 vs R0) | 72, 19; 60, 6 | 72, 19; 60, 6 | Exact |
| S2 ν=3.52 exact (R0 / R1 / R2, n=1,200) | 81 / 87 / 94 | 81 / 87 / 94 | Exact |
| S2 ν=3.52 Hamming (R0 / R1 / R2) | 5.171 / 5.327 / 5.101 | 5.171 / 5.327 / 5.101 | Exact |
| S2 ν=3.52 paired W, L; ΔHam (R1; R2) | 14, 8 (+0.156); 14, 1 (−0.070) | 14, 8 (+0.156); 14, 1 (−0.070) | Exact |
| S2 tie-break ΔHam (R2 − R1, n=2,400) | −0.177 | −0.1767 | Exact |
| Strong S1 exact (all 8 cells, n=800)* | 759 / 762 / 760 (W,L: 4,1; 1,0) | 759 / 762 / 760 (W,L: 4,1; 1,0) | Exact |
| E1 `min t² > 2·price` on S2 ν=6 (YES / NO) | 819 (521/574/575) / 381 (2/2/2) | 819 (521/574/575) / 381 (2/2/2) | Exact |
| E1 on S2 ν=6 n=100 bt1\|ρ=0 (YES) | 395 (257 / 307 / 295) | 395 (257 / 307 / 295) | Exact |
| E1 on S2 ν=3.52 (YES / NO) | 469 (74/82/87) / 731 (7/5/7) | 469 (74/82/87) / 731 (7/5/7) | Exact |
| Evidence flagged in feasible S2 (§4: 201+23+43) | 267 (of 269 total; 2 in low-ν) | 267 (238 ν=6, 29 ν=3.52, max 13.1629) | Exact |
| McNemar 1-sided exact power check (14,4; 12,1) | p = 0.015; p = 0.002 | p = 0.015442; p = 0.001709 | Exact |

*\*X1 tranche a includes only the 4 `p = 500` strong-S1 cells (`S1_03, 04, 11, 12`, n = 400: exact 378 / 380 / 378, W/L 3,1 and 0,0); the all-8 strong-S1 check above verified the full 800-fit row of §2 directly.*

---

## Test (2): Export-Field Fits (30 Verification Fits + 2 Pilot Harness Records)

### 2a. 30 Verification Patched Fits (`perf_engine/verify/fits/patched/*.rds`)

Outputs: `test_verify30/{X2_RESULT.md,X5C_RESULT.md,x2_*.tsv,x5c_*.tsv}`. Mapped in-memory to the `harness_pilot` record schema (`extra$pip_r`, `extra$final_models`, `extra$max_size_visited`, plus full `extra$top_store`).

- **X2:** `S2_nu6` is absent (0 fits) → P1, P2, G2a cleanly reported as **UNTESTED** and decision reports `INCOMPLETE` without erroring. G1 (4/4 strong S1), G2b (strong S1, dHam +0.0000), and G2c (4 S2 ν=3.52 fits, dHam +0.0000) all evaluate cleanly.
- **R3 (`pip_r`):** Computed on **30 / 30** fits (`max |rowMeans(pip_r) - pip_primary| = 0`). R3 matches R0 on all 30 fits (exact 4/30, mean Hamming 6.933), and `R3 - R0` bootstrap CIs are produced.
- **X5c Fix E replay:** 30 / 30 pre-existing fields identical, 0 adjusted, 0 flagged, 0 reported below bound → **PASS**.
- **Terminal-particle outside mass (cross-check against B's `CAUSE.md` / sign-off):**
  - Full-store `outside_mass_full` (30 / 30 fits): min **0.0142** (1.42%), median **0.0436** (4.36%), q90 **0.0758** (7.58%), max **0.0907** (9.07%) — matches B's sign-off (`1.42–9.07%, median 4.36%`) exactly.
  - Top-50 `absent_mass_top50`: median **0.0000**, q90 **0.0004**, max **0.0006**; `outside_mass_upper`: median **0.1002**, q90 **0.1962**; Gate G-M `u_gm`: median **0.0174**, q90 **0.0448**, max **0.0789** (`0` fits ≥ 0.5; Gate G-M `UNTESTED` since no `S2_nu6` fits).

### 2b. 2 Pilot Harness Records (`perf_engine/harness_pilot/runs/smcbvs`)

Outputs: `test_pilot2/{X2_RESULT.md,X5C_RESULT.md,x2_*.tsv,x5c_*.tsv}` (`S2_003/rep_100`, `S2_081/rep_093`).

- Exercises the exact saved X1 record format (`pip_r` and `final_models` present, `.top_store` stripped by `run_one.R`).
- **X2:** R3 computed on **2 / 2** fits; decision cleanly reports `INCOMPLETE`.
- **X5c:** 2 / 2 replay identical (`PASS`); `has_particles = TRUE`, `has_full_store = FALSE`; `outside_mass_full = NA` (graceful); `cov50 = 0.8931, 0.9223`; `absent_mass_top50 = 0, 0`; `outside_mass_upper = 0.1069, 0.0777`; `u_gm = 0.0221, 0.0142`.

---

## Ambiguities Flagged for the Designers

Recorded verbatim in the `Ambiguities for the Designers` section of `X2_RESULT.md` and `X5C_RESULT.md`:
1. **Full store vs top-50 in X1 records (X5c / B sign-off):** `harness_pilot/harness/run_one.R` strips dot-fields (`.top_store`) before saving `rep_*.rds`, leaving only top-50 `extra$top_models` (whose `weight_list` is normalized by the full store `Z_list`). Thus on standard X1 records, full-store outside mass is bounded in `[absent_mass_top50, absent_mass_top50 + (1 - cov50)]`, whereas exact `outside_mass_full` requires `top_store` to be kept; Gate G-M `u_gm` is exact on top-50 as specified.
2. **P2 denominator when `n(S2 nu=6) != 240`:** Implemented as `(W - L) / N_primary >= 0.02` (identical when `N_primary = 240`), flagging `n != 240`.
3. **Tie-break S2 pool & strictness:** Uses X2 S2 strata (`S2_nu6` + `S2_nu3.52` if run, excluding tranche d `S2_006, S2_056`) with strict `mean(ham_R2 - ham_R1) < -0.05`.
4. **Bootstrap CI method:** Stratified within-cell nonparametric paired percentile 95% CI (`B = 10,000`, seed `20261127`, shared resample indices across contrasts).
5. **R3 island weighting & Gate G-M "most":** R3 uses raw `log_Z_r` softmax weights and strict `pip_zhat > 0.5`; Gate G-M "in most of those" is evaluated as strictly `> 0.5 * n(u_gm >= 0.5)`.
