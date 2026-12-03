# X1 Tranche c — S2 ν = 3.52 Guard Package (Prepared, NOT Submitted)

- **Status:** Prepared and verified against `Experiments/S1S2/specs/settings.tsv` and `designer_A/out/timing_per_fit.tsv`. **Not submitted.** Waits for HQ approval of the Recommended package (`JOINT_PLAN.md` §3).
- **Purpose:** X2 Hamming guard (G2) at S2 ν = 3.52 (separates R1 vs R2), plus baseline arm for X4a (C1) and TH-CHECKS piggy-back.
- **Scope:** 12 settings (`S2_009, S2_019, S2_029, S2_039, S2_049, S2_059, S2_069, S2_079, S2_089, S2_099, S2_109, S2_119`) × reps `141–160` = **240 fits**.
- **Engine / harness:** Same approved export copy and pilot harness as X1 tranches a+b (`perf_engine/smcbvs_core_export`, `perf_engine/harness_pilot`, `perf_engine/slurm/x1_array.sbatch`).

## Files
- [tasks_X1c.tsv](/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/experiments/X1/tranche_c/tasks_X1c.tsv) — 240 tasks (`task_id`, `setting_id`, `rep`), same 3-column schema as `perf_engine/slurm/tasks_X1{a,b}.tsv`.
- [cost_estimate.tsv](/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/experiments/X1/tranche_c/cost_estimate.tsv) — per-setting campaign timing and billed CPU-h estimate.
- [submit_tranche_c.sh](/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/experiments/X1/tranche_c/submit_tranche_c.sh) — dry-run by default; validates with `--test-only`; submits with `--go`, enforcing total ≤ 100 running X1 tasks.

## Cost Estimate (from `designer_A/out/timing_per_fit.tsv`, billed = 2 × core-h)

| Setting | n | ρ | β-type | Campaign mean (s) | Campaign max (s) | Esc. rate | X1 fits | Est. core-h | Est. billed CPU-h |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| S2_009 | 50 | 0.00 | 1 | 741.6 | 2421.6 | 0.68 | 20 | 4.120 | 8.240 |
| S2_019 | 50 | 0.35 | 1 | 788.9 | 2481.3 | 0.76 | 20 | 4.383 | 8.765 |
| S2_029 | 50 | 0.70 | 1 | 893.6 | 3000.7 | 0.71 | 20 | 4.964 | 9.929 |
| S2_039 | 50 | 0.00 | 2 | 721.6 | 2933.1 | 0.72 | 20 | 4.009 | 8.018 |
| S2_049 | 50 | 0.35 | 2 | 583.7 | 2144.3 | 0.43 | 20 | 3.243 | 6.486 |
| S2_059 | 50 | 0.70 | 2 | 506.5 | 1953.9 | 0.36 | 20 | 2.814 | 5.628 |
| S2_069 | 100 | 0.00 | 1 | 981.8 | 4158.1 | 0.50 | 20 | 5.454 | 10.908 |
| S2_079 | 100 | 0.35 | 1 | 878.5 | 5302.4 | 0.48 | 20 | 4.880 | 9.761 |
| S2_089 | 100 | 0.70 | 1 | 1131.2 | 6009.4 | 0.68 | 20 | 6.284 | 12.568 |
| S2_099 | 100 | 0.00 | 2 | 1047.3 | 5374.3 | 0.60 | 20 | 5.819 | 11.637 |
| S2_109 | 100 | 0.35 | 2 | 605.9 | 1772.8 | 0.05 | 20 | 3.366 | 6.732 |
| S2_119 | 100 | 0.70 | 2 | 490.1 | 1259.9 | 0.07 | 20 | 2.723 | 5.445 |
| **Total** | | | | | **6009.4 (1.67 h)** | **0.503** | **240** | **52.059** | **104.117** |

Matches `JOINT_PLAN.md` §3 ("52 core-h, 104 billed").

## One Command for the X1 Worker (run on NOTS)

Aligned with [X1/STATUS.md](/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/experiments/X1/STATUS.md) and `perf_engine/slurm/x1_submit.sh` (`1G`, `24:00:00`, `cascadelake`, `harness_pilot_r2`, `X1_OUT=/scratch/fb31/SMC-BVS/perf/X1`, `SUBLOG=$PE/logs/submissions.tsv`, total ≤ 100 running; `tasks_X1c.tsv` verified byte-identical to `perf_engine/slurm/tasks_X1c.tsv`):

```bash
/home/fb31/SMC-BVS/_local/engineering/perf_engine/slurm/x1_submit.sh --tranche c --go
```

Or using this package's standalone aligned script (dry-run without `--go`, `--test-only` to validate):

```bash
/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/experiments/X1/tranche_c/submit_tranche_c.sh --go
```

*(Note: `X1/STATUS.md` shows the X1 worker already submitted tranche c at 17:03Z as job `2961758` using the identical task list.)*
