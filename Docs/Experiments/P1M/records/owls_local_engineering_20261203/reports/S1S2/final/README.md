# S1/S2 SMC-BVS — final deliverable (2026-11-27)

Built on Owls by the SMC Engineering Department v2 manager from the sha-verified Owls copies of every record
(`runs/S1S2/smcbvs/`). Every fit was checked first with `harness/aggregate.R --final`, which refuses to run while a
timeout stub's task is still queued. Engine of record: SMC-BVS **v3.1.1** (`method-v3.1.1-listpip` = 7100bb3b); the SMC-PERF candidate C1 is **not deployed** (pending owner rulings) and none of these results use it. Benchmarks are reported separately in `../S1_comparison_*` and `../S2_comparison_*`.

## Files
| file | content |
|---|---|
| `results_S1_smcbvs.{md,tsv}` | S1, 16 settings × 100 reps. Success with a Wilson 95% interval, failure split (statistical / search / computational / other), π̂(S0), min ESS/N, runtime, core-h, E-flags by type, Hamming/TP/FP/FN/F1. |
| `results_S2_smcbvs.{md,tsv}` | S2, 120 settings × 100 reps, same columns. |
| `results_S2_smcbvs_by_nsrhonu.{md,tsv}` | S2 grouped by (n, s, ρ, ν), pooled over beta-type (60 groups × 200 fits). |
| `smcbvs_data_md5.tsv` (+ `.sha256`) | Data manifest: data_md5 of every (setting, rep) generated dataset, 13,600 rows (S1 1,600, S2 12,000), all from R 4.5.2 on NOTS. Benchmarks are matched against it. sha256 `cf70806d…`. |
| `runtime_S1_smcbvs_asi.{md,tsv}` | S1 runtime next to accuracy, SMC-BVS vs ASI by (n, p): exact recovery, median/q90/max wall per fit, median billed CPU-h per fit, billed CPU-h per 400 fits (from sacct). Script `../scripts/runtime_S1_table.R`. |
| `runtime_S2_smcbvs_asi.{md,tsv}` | S2 runtime next to accuracy, SMC-BVS vs ASI by (n, p): exact recovery (all, beta-type 1, beta-type 2), median/q90/max wall per fit, median billed CPU-h per fit, billed CPU-h (sacct `sacct_s2b{1,2,3}`, `sacct_asi_s2b{1,2,3}`; one fit per task). Script `../scripts/runtime_S2_table.R`. Added 2026-11-28 (CAMPAIGN-OPS). |
| `results_S2_asi.{md,tsv}`, `results_S2_asi_by_nsrhonu.{md,tsv}` | S2 ASI, 120 settings × 100 reps (`harness/aggregate.R --method asi --suite 2 --final`), and grouped by (n, s, ρ, ν). |
| `perfit_precision_recall_S{1,2}.tsv` (+ `perfit_precision_recall.sha256`) | Per-fit precision TP/(TP+FP) (NA when Ŝ = ∅), recall TP/s0 and F1, all 6 methods, derived from the record JSONs (S1 9,600 fits, S2 72,000). Script `../scripts/perfit_precision_recall.py`. |
| `../S2_comparison_final*` | S2 FINAL 6-method comparison (SMC-BVS, Lasso (CV), SCAD, BAS (MC3), SuSiE, ASI), reps 1–100, 11,919 shared reps (`../scripts/build_S2_comparison.R --label FINAL`). |
| `pull_manifests.tsv` | The sha256 manifests of the final NOTS→Owls pulls (path, line count, sha256 of the manifest). |

## S1 (1,600 fits)
- **Records:** 1,600/1,600 ok; 0 failed, 0 missing, **0 computational** (the 10 batch-1 fits that hit the 24 h limit were rerun as b1r and all finished, the longest in 18.0 h).
- **Exact recovery (MPM = S0): 759/1,600.**
  - At SNR 2 and 3 (8 settings): 92–98/100 per setting.
  - At SNR 0.5 and 1 (8 settings): 0/100 everywhere.
- **Failure split:** 837 statistical, 4 search, 0 computational, 0 other.
- **E-flags:** 7 (0.4%): 6 low empirical ESS, 1 E2, 0 E1, 0 E3. 240 fits escalated.
- **min ESS/N:** the per-setting median ranges from 0.864 to 0.999.
- **Cost:** 1,933.8 core-h of fit time (harness wall time + diagnostics). Billed: 4,110 of the 12,000 CPU-h hard stop. Slurm bills 1-CPU tasks as 2 CPUs, and billing also includes batch 1's timed-out first attempts.

## S2 (12,000 fits)
- **Records:** 12,000/12,000 ok; 0 failed, 0 missing, 0 computational.
- **Exact recovery: 606/12,000.** It appears only at ν ≥ 2.07 and is concentrated at ν = 6:
  - ν = 6: 523/1,200 (n = 50: 263/600; n = 100: 260/600);
  - ν = 3.52: 81/1,200.
- **Failure split:** 11,253 statistical, 141 search, 0 computational, 0 other.
- **Cost:** 1,353.1 core-h of fit time. Billed: 2,738 of the 8,000 CPU-h hard stop.

### E-flags by type (science findings, not failures)
Counts are of ok fits; a flag never removes a fit.

| | E1 | E2 | E3 | low ESS | any E-flag | escalated |
|---|---|---|---|---|---|---|
| S2 total | 2 | 170 | 0 | 500 | 574 (4.8%) | 4,974 |

- **E2 tracks signal strength.**
  - At ν ≤ 2.07 there are 0 E2 flags. All 170 occur at ν ≥ 3.52 (ν = 3.52: n = 50: 5, n = 100: 17; ν = 6: n = 50: 37, n = 100: 111).
  - At n = 100 E2 falls as ρ rises: 67 / 33 / 28 at ρ = 0 / 0.35 / 0.7.
  - Interpretation: these are well-identified posteriors with sharp, separated modes, not hard problems.
- **Low ESS** is spread across ν. It peaks at n = 50, ν = 0.71 (48) and at n = 100, ν = 6 (111).
- **Escalation is a small-n effect:** about 3,749 escalated fits at n = 50 against 1,225 at n = 100. It also rises with ν at n = 100.

## Benchmark method findings (owner rulings 2026-11-27)
- **SuSiE in S2: a local optimum under author defaults.**
  - SuSiE runs at the author's defaults throughout: susieR 0.14.2 with `L = 20`. On S2 it recovers only 3/12,000 models exactly, and the owner ruled that this is reported as a finding, with no sensitivity run.
  - The sanity check (2026-11-27) found no adapter or data bug. The adapter reproduces the stored records, `L = 10` gives the same fits, and the inputs match BAS byte for byte (data_md5).
  - At n/s ≤ 10 with equal moderate effects, IBSS (initialised at σ² = var(y)) converges to an underfit local optimum. 1–3 effects stay active, the rest have their prior variance pruned to 0, and σ̂² is about 5× the truth.
  - A warm start from a fit with σ² fixed at the true value, then left free, reaches a higher ELBO in 16/20 (S2_070) and 15/20 (S2_010) reps, and recovers the exact model in 65% / 40% of reps.
  - These did not help (0 exact): `refine = TRUE`, the EM prior method, a fixed prior variance, and a lasso start.
  - This does not occur in S1, where n = 500–1,000 makes each effect individually strong.
  - Scripts: `../scripts/susie_check/`.
- **BAS (MC3) in S2:** the n = 50 drift to near-saturated models. See `bas_mc3_S2_failures.md`.

## Provenance
- **Records:** desktop-offload units S1S2_smcbvs_{b1, b1r, b2, b3, b4, s2b1, s2b2, s2b3} under `_local/engineering/records/`. Each holds the json and rds files, the per-file sha256 sums and the Slurm partition record. The partition records are `runs/S1S2/_logs/sacct/sacct_<tag>.tsv`; batch 1's first attempt has no partition record because it predates the recorder.
- **Data identity:** the data_md5 reference was reinstalled on NOTS from these pulls on 2026-11-27, about 08:46Z. check_bench.sh compares every benchmark fit against it, and a mismatch is a STOP.
