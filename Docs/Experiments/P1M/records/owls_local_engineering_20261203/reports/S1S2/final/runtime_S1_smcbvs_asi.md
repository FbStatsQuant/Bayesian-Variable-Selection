# S1 runtime next to accuracy: SMC-BVS vs ASI (final, reps 1–100)

Built 2026-11-27 16:24 UTC by `reports/S1S2/scripts/runtime_S1_table.R` from the records and the Slurm partition records.

| method | n | p | exact / 400 | exact at SNR 2–3 / 200 | median wall per fit | q90 wall | max wall | median billed CPU-h per fit | billed CPU-h for 400 fits |
|---|---|---|---|---|---|---|---|---|---|
| SMC-BVS | 500 | 500 | 187 | 187 | 1.4 min | 3.2 min | 13.1 min | 0.050 | 22.1* |
| SMC-BVS | 500 | 5000 | 189 | 189 | 2.21 h | 5.36 h | 18.01 h | 4.374 | 1,995.2* |
| SMC-BVS | 1000 | 500 | 191 | 191 | 1.2 min | 2.6 min | 9.4 min | 0.041 | 16.7* |
| SMC-BVS | 1000 | 5000 | 192 | 192 | 1.59 h | 5.88 h | 15.38 h | 2.977 | 1,812.2* |
| ASI | 500 | 500 | 193 | 193 | 19.0 min | 22.8 min | 28.5 min | 0.635 | 261.9 |
| ASI | 500 | 5000 | 191 | 191 | 2.56 h | 2.66 h | 2.97 h | 5.117 | 2,014.4 |
| ASI | 1000 | 500 | 193 | 193 | 20.5 min | 25.3 min | 29.1 min | 0.688 | 281.7 |
| ASI | 1000 | 5000 | 196 | 196 | 2.72 h | 2.86 h | 3.12 h | 5.451 | 2,145.1 |
| **SMC-BVS, all** | | | **759** | **759** | **4.0 min** | 3.35 h | 18.01 h | 0.133 | **3,846.2** (billed total 4,110) |
| **ASI, all** | | | **773** | **773** | **1.19 h** | 2.75 h | 3.12 h | 2.378 | **4,703.0** (billed total 4,703) |

## Definitions
- **Wall per fit** is `wall_sec_harness` from each record: harness wall time, including data generation and diagnostics, on 1 core. Nodes are heterogeneous (commons/scavenge), so the times carry hardware noise.
- **Billed CPU-h** is sacct `CPUTimeRAW` = AllocCPUS × Elapsed. Slurm bills each 1-core task as 2 CPUs. S1 runs one fit per task, so a task's billed hours are that fit's billed cost, including R start-up and queue-side overhead.
- **ASI:** all 1,600 tasks have sacct records (batches s1b1–s1b3). The 400-fit column is the exact sum, and the total equals the 4,703 billed CPU-h.
- **SMC-BVS (\*):** batch 1 (400 fits, the first attempt) predates the partition recorder, so it has no sacct record. The 400-fit column is the mean billed cost per fit over b2–b4 (300 recorded fits per (n, p)) × 400, plus the b1r reruns of batch 1's 10 timed-out fits. This estimate sums to 3,846.2 billed CPU-h. The deliverable's total of 4,110 is the actual billed cost: b2–b4 + b1r from sacct, plus batch 1 at about 1,172 billed CPU-h, which includes the 10 attempts that hit the 24 h limit (2 CPUs × 24 h × 10 = 480).
- **Accuracy:** exact recovery = selected model == S0 (SMC-BVS: MPM; ASI: its reported model), from the same records as `../S1_comparison_final.md`.
