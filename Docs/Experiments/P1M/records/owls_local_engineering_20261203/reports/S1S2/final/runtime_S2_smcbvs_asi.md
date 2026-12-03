# S2 runtime next to accuracy: SMC-BVS vs ASI (final, reps 1–100)

Built 2026-11-28 07:13 UTC by `reports/S1S2/scripts/runtime_S2_table.R` from the records and the Slurm partition records.

| method | n | p | fits | exact / 6,000 | exact, beta-type 1 / 3,000 | exact, beta-type 2 / 3,000 | median wall per fit | q90 wall | max wall | median billed CPU-h per fit | billed CPU-h (sacct) |
|---|---|---|---|---|---|---|---|---|---|---|---|
| SMC-BVS | 50 | 1000 | 6,000 | 311 | 231 | 80 | 5.9 min | 15.1 min | 57.6 min | 0.200 | 1,481.0 |
| SMC-BVS | 100 | 1000 | 6,000 | 295 | 212 | 83 | 1.2 min | 14.1 min | 1.87 h | 0.043 | 1,256.5 |
| ASI | 50 | 1000 | 6,000 | 271 | 194 | 77 | 30.5 min | 34.9 min | 57.9 min | 1.021 | 6,267.7 |
| ASI | 100 | 1000 | 6,000 | 265 | 192 | 73 | 30.4 min | 35.5 min | 1.20 h | 1.016 | 6,278.4 |
| **SMC-BVS, all** | | | 12,000 | **606** | 443 | 163 | **4.0 min** | 14.7 min | 1.87 h | **0.136** | **2,737.5** |
| **ASI, all** | | | 12,000 | **536** | 386 | 150 | **30.5 min** | 35.1 min | 1.20 h | **1.018** | **12,546.0** |

## Definitions
- **Wall per fit** is `wall_sec_harness` from each record: harness wall time on 1 core, including data generation and diagnostics. Nodes are heterogeneous (commons/scavenge), so the times carry hardware noise.
- **Billed CPU-h** is sacct `CPUTimeRAW` = AllocCPUS × Elapsed. Slurm bills each 1-core task as 2 CPUs. Every S2 task runs one fit (tasks = fits per class), so a task's billed hours are that fit's billed cost, including R start-up.
- **Partition records:** SMC-BVS `sacct_s2b{1,2,3}.tsv` (12,000 tasks), ASI `sacct_asi_s2b{1,2,3}.tsv` (12,000 tasks).
- **Accuracy:** exact recovery = selected model == S0 (SMC-BVS: MPM; ASI: its reported model), the record's `success`, from the same records as `../S2_comparison_final.md`. Beta-type 1 and 2 are Hastie et al. (2020) §3.1; 30 settings per (n, beta-type).
