# X1 Tranche d — Low-Signal Guard Package (**X4 ONLY, NEEDS APPROVAL**)

> **X4 ONLY, NEEDS APPROVAL.** Do **not** submit tranche d unless X4 (Option 2 / C1, Full package) is explicitly approved (`JOINT_PLAN.md` §3). Tranche d is not part of the Minimum or Recommended packages.

- **Status:** Prepared and verified against `Experiments/S1S2/specs/settings.tsv` and `designer_A/out/timing_per_fit.tsv`. **Not submitted.**
- **Purpose:** Baseline arm for X4c (low-signal guard for C1; 2,196 of the campaign's 5,214 escalations are at n = 50, ν < 1).
- **Scope:** 2 settings (`S2_006`, `S2_056`, both n = 50, p = 1,000, ν = 0.71) × reps `141–160` = **40 fits**.
- **Engine / harness:** Same approved export copy and pilot harness as X1 tranches a+b (`perf_engine/smcbvs_core_export`, `perf_engine/harness_pilot`, `perf_engine/slurm/x1_array.sbatch`).

## Files
- [tasks_X1d.tsv](/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/experiments/X1/tranche_d/tasks_X1d.tsv) — 40 tasks (`task_id`, `setting_id`, `rep`), same 3-column schema as `perf_engine/slurm/tasks_X1{a,b}.tsv`.
- [cost_estimate.tsv](/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/experiments/X1/tranche_d/cost_estimate.tsv) — per-setting campaign timing and billed CPU-h estimate.
- [submit_tranche_d.sh](/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/experiments/X1/tranche_d/submit_tranche_d.sh) — dry-run by default; requires **both** `--x4-approved` and `--go` to submit; enforces total ≤ 100 running X1 tasks.

## Cost Estimate (from `designer_A/out/timing_per_fit.tsv`, billed = 2 × core-h)

| Setting | n | ρ | β-type | ν | Campaign mean (s) | Campaign max (s) | Esc. rate | X1 fits | Est. core-h | Est. billed CPU-h |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| S2_006 | 50 | 0.00 | 1 | 0.71 | 351.8 | 1559.8 | 0.76 | 20 | 1.954 | 3.908 |
| S2_056 | 50 | 0.70 | 2 | 0.71 | 452.9 | 2078.0 | 0.66 | 20 | 2.516 | 5.032 |
| **Total** | | | | | | **2078.0 (0.58 h)** | **0.710** | **40** | **4.470** | **8.940** |

Matches `JOINT_PLAN.md` §3 ("5 core-h, 9 billed").

## One Command for the X1 Worker (run on NOTS **only if X4 is approved**)

Aligned with [X1/STATUS.md](/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/experiments/X1/STATUS.md) and `perf_engine/slurm/x1_submit.sh` (`1G`, `24:00:00`, `cascadelake`, `harness_pilot_r2`, `X1_OUT=/scratch/fb31/SMC-BVS/perf/X1`, `SUBLOG=$PE/logs/submissions.tsv`, total ≤ 100 running; `tasks_X1d.tsv` verified byte-identical to `perf_engine/slurm/tasks_X1d.tsv`):

```bash
/home/fb31/SMC-BVS/_local/engineering/perf_engine/slurm/x1_submit.sh --tranche d --go
```

Or using this package's standalone aligned script (requires both `--x4-approved` and `--go`):

```bash
/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/experiments/X1/tranche_d/submit_tranche_d.sh --x4-approved --go
```

*(Note: `X1/STATUS.md` shows HQ approved X4 and the X1 worker submitted tranche d at 17:03Z as job `2961759` using the identical task list.)*
