# S2 (Hastie et al. 2020) — SMC-BVS deliverable

Changelog: 2026-11-27 02:00Z added Hamming/TP/FP/F1 columns (HQ request).

Built 2026-11-26 19:18 CST by Opus-H with a scratchpad script that reads only the aggregate.R outputs. Data are read-only. This report is outside git.

## f. Run provenance

| item | value |
|---|---|
| engine | `ext/smcbvs_core@7100bb3b`, method **v3.1.1-listpip** (tag `method-v3.1.1-listpip`, commit 15a6d841, core tree 61b0a582) |
| harness commit | **d1f9b173** (aggregate.R: E-flags by type plus the S2 grouped table) |
| NOTS deploys | c5a7d46a (S2 throttle controller); 5f202e06 (`check_batch.sh` only, for the S2 E-flag rule) |
| data units | `S1S2_smcbvs_s2b1` (reps 1–25), `S1S2_smcbvs_s2b2` (reps 26–60), `S1S2_smcbvs_s2b3` (reps 61–100) |
| billed compute | **2,738 CPU-h** on NOTS (b1 680), out of the 8,000 CPU-h budget. The records sum to 1,353 core-h of harness wall time (fit plus diagnostics). This report does not analyse the gap to the billed figure, which is Slurm accounting. |
| records | 12,000 of 12,000 tasks: 12,000 ok, 0 failed, 0 missing |
| success rule | exact recovery: the median probability model (MPM, PIP > 0.5) equals S0 exactly. The denominator is always 100 tasks; missing or failed records count as non-success. |
| preprocessing | X scaled, y centred (`v3_preprocess`, `dup_components = FALSE`); prior IG(a0 = b0 = 0.01) |
| design | (n, p, s) ∈ {(50, 1000, 5), (100, 1000, 10)}; ρ ∈ {0, 0.35, 0.7} with Σ_jk = ρ^\|j−k\|; beta-type 1 places s ones evenly over 1..p, beta-type 2 sets the first s to one; ν ∈ {0.05, 0.09, 0.14, 0.25, 0.42, 0.71, 1.22, 2.07, 3.52, 6}; σ² = β'Σβ / ν |
| intervals | Wilson 95% over 100 tasks |

**Ops deviations (both recorded in Docs/Experiments/P1M/LOG.md):**

1. **S2 E-flag rule** (HQ, 2026-11-26, LOG bfa58ffd; implemented in 5f202e06; applies to S2 SMC-BVS only). The S2 batch-1 E-flag base rate was 4.8%. While a batch runs, the rule STOPs only if E-flags exceed 10%. At batch end, > 10% is STOP, (5%, 10%] is REVIEW and ≤ 5% is PASS. HQ decided this on the noise argument. S1 rules are unchanged.
2. **REVIEW → PASS rulings.** Batch 2 had E-flags at 4.7%, with n = 50 at 5.6% (LOG d5acd434). Batch 3 had 4.9%, with n = 50 at 5.5% (LOG f4778774). Both landed in REVIEW and HQ ruled PASS. The ground: the n = 50 excess is a flat low-ESS base rate at every ν, not a breakage. HQ asked for this pattern and the ν = 6 E2 pattern to be reported as findings (section d).

## Headline

- **606 / 12,000 exact recoveries** (5.0%). Failures split as follows: statistical 11,253, search 141, computational 0, other 0.
- E-flags (any) 574 (4.8%). By type: E1 2, E2 170, E3 0, low ESS 500. Escalated to tier 1: 4,974 (41.5%); escalation is not an E-flag.
- **Where recovery happens:**
  - No exact recovery at ν ≤ 1.22 for either n (0 / 4,200 at each n).
  - First successes appear at ν = 2.07, and only at n = 50 (2 / 600).
  - ν = 3.52 gives 46 / 600 at n = 50 and 35 / 600 at n = 100.
  - ν = 6 gives 263 / 600 at n = 50 and 260 / 600 at n = 100.
- **Beta-type 2 with correlated design (ρ > 0) is almost never recovered:** 8 / 4,000 over all ν and both n, and 0 / 2,000 at ρ = 0.7. With Σ_jk = ρ^|j−k|, the s true covariates of beta-type 2 are adjacent and therefore correlated with one another. Beta-type 1 spreads them out.
- **Failures are statistical, not search or compute:** 98.8% of failures are statistical, meaning the engine's own posterior prefers the wrong model. There are no timeouts and no failed records. Search failures (141) concentrate at ν = 6, n = 100 (71).
- Companion files in this directory: `S2_smcbvs_settings.tsv` (sections a and c, plus flags and medians), `S2_smcbvs_success_vs_nu.tsv` (section b), `S2_smcbvs_findings.tsv` (section d), `S2_smcbvs_success_vs_nu.png`, and copies of the harness outputs `results_S2_smcbvs{,_by_nsrhonu}.{tsv,md}`.

## Selection quality: Hamming / TP / FP / F1 (added 2026-11-27 02:00Z)

- At low ν SMC-BVS typically selects few or no variables: for ν ≤ 1.22 the MPM is empty in 89.1% of fits at n = 50 and 85.2% at n = 100 (96.8% and 98.8% at ν = 0.05). Mean Hamming is 4.94 of s = 5 (n = 50) and 9.84 of s = 10 (n = 100), almost all FN (mean FP 0.03 and 0.02); mean F1 is 0.03.
- Errors are FN-dominated at every ν: pooled over S2, mean FP is 0.05 and mean FN is 6.53; FP = 0 in 96.1% of all fits, and no setting has mean FP above 0.29 (S2_090).
- Mean F1 rises with ν to 0.72 (n = 50) and 0.78 (n = 100) at ν = 6, with mean Hamming 1.76 and 2.87.
- Beta-type 2 at ρ > 0 (success 0–6 / 100) is partially recovered: at ν = 6 mean TP is 2.81 / 5 (ρ = 0.35) and 1.90 / 5 (ρ = 0.7) at n = 50, and 6.08 / 10 and 3.71 / 10 at n = 100, with mean FP ≤ 0.13; mean F1 is 0.53–0.74. Pooled over ν, its mean F1 (0.19–0.21) is above beta-type 1 (0.13–0.14), although its exact-recovery count is far lower.
- *Reading (OURS, not tested):* the MPM is conservative: when the signal is weak it drops true covariates rather than adding false ones. For beta-type 2 at ρ > 0 the adjacent, correlated true covariates are partly represented by a subset of the block, so exact recovery fails while part of S0 is still found.

## a. Exact recovery for all 120 settings (successes / 100, Wilson 95%)

Section c's per-setting failure split appears in the right-hand columns. The four failure columns sum to 100 − successes.

**Selection-quality columns (added 2026-11-27 02:00Z, HQ request).** Ŝ is the record's `selected` set (the MPM). Per fit: Hamming = |Ŝ Δ S0| = FP + FN, TP, FP, and F1 = 2TP / (2TP + FP + FN). A failed or missing record counts as Ŝ = ∅ (TP = 0, FP = 0, FN = s, F1 = 0); in S2 all 12,000 records are ok, so this convention is never used. Each column is the mean over the 100 fits of the row (or over all fits of a pooled group). Checks that hold in every row: mean Hamming = mean FP + mean FN, mean TP + mean FN = s (5 at n = 50, 10 at n = 100), and F1 = 1 exactly on every exact recovery. Per-setting values, with mean FN and mean |Ŝ|: `S2_smcbvs_selection_metrics.tsv`. Here: means over the 100 fits of the setting.

| setting | (n, p, s) | ρ | beta-type | ν | success / 100 | Wilson 95% | mean Hamming | mean TP | mean FP | mean F1 | statistical | search | computational | other |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| S2_001 | (50, 1000, 5) | 0 | 1 | 0.05 | 0 | [0.000, 0.037] | 5.04 | 0.00 | 0.04 | 0.000 | 100 | 0 | 0 | 0 |
| S2_002 | (50, 1000, 5) | 0 | 1 | 0.09 | 0 | [0.000, 0.037] | 5.01 | 0.00 | 0.01 | 0.000 | 100 | 0 | 0 | 0 |
| S2_003 | (50, 1000, 5) | 0 | 1 | 0.14 | 0 | [0.000, 0.037] | 5.01 | 0.01 | 0.02 | 0.003 | 100 | 0 | 0 | 0 |
| S2_004 | (50, 1000, 5) | 0 | 1 | 0.25 | 0 | [0.000, 0.037] | 5.03 | 0.00 | 0.03 | 0.000 | 100 | 0 | 0 | 0 |
| S2_005 | (50, 1000, 5) | 0 | 1 | 0.42 | 0 | [0.000, 0.037] | 4.96 | 0.07 | 0.03 | 0.023 | 100 | 0 | 0 | 0 |
| S2_006 | (50, 1000, 5) | 0 | 1 | 0.71 | 0 | [0.000, 0.037] | 4.97 | 0.06 | 0.03 | 0.020 | 100 | 0 | 0 | 0 |
| S2_007 | (50, 1000, 5) | 0 | 1 | 1.22 | 0 | [0.000, 0.037] | 4.90 | 0.16 | 0.06 | 0.051 | 100 | 0 | 0 | 0 |
| S2_008 | (50, 1000, 5) | 0 | 1 | 2.07 | 0 | [0.000, 0.037] | 4.54 | 0.53 | 0.07 | 0.144 | 99 | 1 | 0 | 0 |
| S2_009 | (50, 1000, 5) | 0 | 1 | 3.52 | 16 | [0.101, 0.244] | 3.37 | 1.74 | 0.11 | 0.400 | 80 | 4 | 0 | 0 |
| S2_010 | (50, 1000, 5) | 0 | 1 | 6 | 62 | [0.522, 0.709] | 1.27 | 3.81 | 0.08 | 0.781 | 32 | 6 | 0 | 0 |
| S2_031 | (50, 1000, 5) | 0 | 2 | 0.05 | 0 | [0.000, 0.037] | 5.04 | 0.00 | 0.04 | 0.000 | 100 | 0 | 0 | 0 |
| S2_032 | (50, 1000, 5) | 0 | 2 | 0.09 | 0 | [0.000, 0.037] | 5.03 | 0.00 | 0.03 | 0.000 | 100 | 0 | 0 | 0 |
| S2_033 | (50, 1000, 5) | 0 | 2 | 0.14 | 0 | [0.000, 0.037] | 5.02 | 0.00 | 0.02 | 0.000 | 100 | 0 | 0 | 0 |
| S2_034 | (50, 1000, 5) | 0 | 2 | 0.25 | 0 | [0.000, 0.037] | 5.01 | 0.00 | 0.01 | 0.000 | 100 | 0 | 0 | 0 |
| S2_035 | (50, 1000, 5) | 0 | 2 | 0.42 | 0 | [0.000, 0.037] | 5.01 | 0.02 | 0.03 | 0.007 | 100 | 0 | 0 | 0 |
| S2_036 | (50, 1000, 5) | 0 | 2 | 0.71 | 0 | [0.000, 0.037] | 4.95 | 0.08 | 0.03 | 0.025 | 100 | 0 | 0 | 0 |
| S2_037 | (50, 1000, 5) | 0 | 2 | 1.22 | 0 | [0.000, 0.037] | 4.89 | 0.12 | 0.01 | 0.039 | 100 | 0 | 0 | 0 |
| S2_038 | (50, 1000, 5) | 0 | 2 | 2.07 | 1 | [0.002, 0.054] | 4.55 | 0.48 | 0.03 | 0.134 | 98 | 1 | 0 | 0 |
| S2_039 | (50, 1000, 5) | 0 | 2 | 3.52 | 8 | [0.041, 0.150] | 3.76 | 1.36 | 0.12 | 0.326 | 89 | 3 | 0 | 0 |
| S2_040 | (50, 1000, 5) | 0 | 2 | 6 | 65 | [0.553, 0.736] | 1.31 | 3.76 | 0.07 | 0.766 | 28 | 7 | 0 | 0 |
| S2_011 | (50, 1000, 5) | 0.35 | 1 | 0.05 | 0 | [0.000, 0.037] | 5.03 | 0.00 | 0.03 | 0.000 | 100 | 0 | 0 | 0 |
| S2_012 | (50, 1000, 5) | 0.35 | 1 | 0.09 | 0 | [0.000, 0.037] | 5.11 | 0.00 | 0.11 | 0.000 | 100 | 0 | 0 | 0 |
| S2_013 | (50, 1000, 5) | 0.35 | 1 | 0.14 | 0 | [0.000, 0.037] | 5.03 | 0.00 | 0.03 | 0.000 | 100 | 0 | 0 | 0 |
| S2_014 | (50, 1000, 5) | 0.35 | 1 | 0.25 | 0 | [0.000, 0.037] | 5.01 | 0.00 | 0.01 | 0.000 | 100 | 0 | 0 | 0 |
| S2_015 | (50, 1000, 5) | 0.35 | 1 | 0.42 | 0 | [0.000, 0.037] | 4.99 | 0.03 | 0.02 | 0.010 | 100 | 0 | 0 | 0 |
| S2_016 | (50, 1000, 5) | 0.35 | 1 | 0.71 | 0 | [0.000, 0.037] | 4.97 | 0.06 | 0.03 | 0.020 | 100 | 0 | 0 | 0 |
| S2_017 | (50, 1000, 5) | 0.35 | 1 | 1.22 | 0 | [0.000, 0.037] | 4.89 | 0.13 | 0.02 | 0.043 | 100 | 0 | 0 | 0 |
| S2_018 | (50, 1000, 5) | 0.35 | 1 | 2.07 | 0 | [0.000, 0.037] | 4.56 | 0.51 | 0.07 | 0.143 | 99 | 1 | 0 | 0 |
| S2_019 | (50, 1000, 5) | 0.35 | 1 | 3.52 | 11 | [0.063, 0.186] | 3.51 | 1.51 | 0.02 | 0.357 | 84 | 5 | 0 | 0 |
| S2_020 | (50, 1000, 5) | 0.35 | 1 | 6 | 60 | [0.502, 0.691] | 1.40 | 3.68 | 0.08 | 0.751 | 32 | 8 | 0 | 0 |
| S2_041 | (50, 1000, 5) | 0.35 | 2 | 0.05 | 0 | [0.000, 0.037] | 4.99 | 0.03 | 0.02 | 0.010 | 100 | 0 | 0 | 0 |
| S2_042 | (50, 1000, 5) | 0.35 | 2 | 0.09 | 0 | [0.000, 0.037] | 5.02 | 0.01 | 0.03 | 0.003 | 100 | 0 | 0 | 0 |
| S2_043 | (50, 1000, 5) | 0.35 | 2 | 0.14 | 0 | [0.000, 0.037] | 4.98 | 0.02 | 0.00 | 0.007 | 100 | 0 | 0 | 0 |
| S2_044 | (50, 1000, 5) | 0.35 | 2 | 0.25 | 0 | [0.000, 0.037] | 4.96 | 0.04 | 0.00 | 0.013 | 100 | 0 | 0 | 0 |
| S2_045 | (50, 1000, 5) | 0.35 | 2 | 0.42 | 0 | [0.000, 0.037] | 5.01 | 0.08 | 0.09 | 0.026 | 100 | 0 | 0 | 0 |
| S2_046 | (50, 1000, 5) | 0.35 | 2 | 0.71 | 0 | [0.000, 0.037] | 4.77 | 0.27 | 0.04 | 0.086 | 100 | 0 | 0 | 0 |
| S2_047 | (50, 1000, 5) | 0.35 | 2 | 1.22 | 0 | [0.000, 0.037] | 4.53 | 0.53 | 0.06 | 0.167 | 100 | 0 | 0 | 0 |
| S2_048 | (50, 1000, 5) | 0.35 | 2 | 2.07 | 0 | [0.000, 0.037] | 3.75 | 1.29 | 0.04 | 0.383 | 100 | 0 | 0 | 0 |
| S2_049 | (50, 1000, 5) | 0.35 | 2 | 3.52 | 0 | [0.000, 0.037] | 3.21 | 1.89 | 0.10 | 0.522 | 99 | 1 | 0 | 0 |
| S2_050 | (50, 1000, 5) | 0.35 | 2 | 6 | 6 | [0.028, 0.125] | 2.28 | 2.81 | 0.09 | 0.688 | 92 | 2 | 0 | 0 |
| S2_021 | (50, 1000, 5) | 0.7 | 1 | 0.05 | 0 | [0.000, 0.037] | 5.02 | 0.00 | 0.02 | 0.000 | 100 | 0 | 0 | 0 |
| S2_022 | (50, 1000, 5) | 0.7 | 1 | 0.09 | 0 | [0.000, 0.037] | 5.04 | 0.00 | 0.04 | 0.000 | 100 | 0 | 0 | 0 |
| S2_023 | (50, 1000, 5) | 0.7 | 1 | 0.14 | 0 | [0.000, 0.037] | 5.01 | 0.01 | 0.02 | 0.003 | 100 | 0 | 0 | 0 |
| S2_024 | (50, 1000, 5) | 0.7 | 1 | 0.25 | 0 | [0.000, 0.037] | 5.01 | 0.00 | 0.01 | 0.000 | 100 | 0 | 0 | 0 |
| S2_025 | (50, 1000, 5) | 0.7 | 1 | 0.42 | 0 | [0.000, 0.037] | 4.99 | 0.04 | 0.03 | 0.013 | 100 | 0 | 0 | 0 |
| S2_026 | (50, 1000, 5) | 0.7 | 1 | 0.71 | 0 | [0.000, 0.037] | 5.01 | 0.04 | 0.05 | 0.013 | 100 | 0 | 0 | 0 |
| S2_027 | (50, 1000, 5) | 0.7 | 1 | 1.22 | 0 | [0.000, 0.037] | 4.89 | 0.16 | 0.05 | 0.051 | 100 | 0 | 0 | 0 |
| S2_028 | (50, 1000, 5) | 0.7 | 1 | 2.07 | 1 | [0.002, 0.054] | 4.64 | 0.45 | 0.09 | 0.129 | 99 | 0 | 0 | 0 |
| S2_029 | (50, 1000, 5) | 0.7 | 1 | 3.52 | 11 | [0.063, 0.186] | 3.43 | 1.65 | 0.08 | 0.392 | 83 | 6 | 0 | 0 |
| S2_030 | (50, 1000, 5) | 0.7 | 1 | 6 | 70 | [0.604, 0.781] | 1.14 | 3.91 | 0.05 | 0.805 | 28 | 2 | 0 | 0 |
| S2_051 | (50, 1000, 5) | 0.7 | 2 | 0.05 | 0 | [0.000, 0.037] | 5.02 | 0.00 | 0.02 | 0.000 | 100 | 0 | 0 | 0 |
| S2_052 | (50, 1000, 5) | 0.7 | 2 | 0.09 | 0 | [0.000, 0.037] | 4.98 | 0.03 | 0.01 | 0.010 | 100 | 0 | 0 | 0 |
| S2_053 | (50, 1000, 5) | 0.7 | 2 | 0.14 | 0 | [0.000, 0.037] | 5.03 | 0.01 | 0.04 | 0.003 | 100 | 0 | 0 | 0 |
| S2_054 | (50, 1000, 5) | 0.7 | 2 | 0.25 | 0 | [0.000, 0.037] | 4.94 | 0.09 | 0.03 | 0.030 | 100 | 0 | 0 | 0 |
| S2_055 | (50, 1000, 5) | 0.7 | 2 | 0.42 | 0 | [0.000, 0.037] | 4.65 | 0.37 | 0.02 | 0.123 | 100 | 0 | 0 | 0 |
| S2_056 | (50, 1000, 5) | 0.7 | 2 | 0.71 | 0 | [0.000, 0.037] | 4.45 | 0.61 | 0.06 | 0.200 | 100 | 0 | 0 | 0 |
| S2_057 | (50, 1000, 5) | 0.7 | 2 | 1.22 | 0 | [0.000, 0.037] | 4.20 | 0.86 | 0.06 | 0.279 | 100 | 0 | 0 | 0 |
| S2_058 | (50, 1000, 5) | 0.7 | 2 | 2.07 | 0 | [0.000, 0.037] | 3.86 | 1.23 | 0.09 | 0.382 | 100 | 0 | 0 | 0 |
| S2_059 | (50, 1000, 5) | 0.7 | 2 | 3.52 | 0 | [0.000, 0.037] | 3.47 | 1.62 | 0.09 | 0.474 | 100 | 0 | 0 | 0 |
| S2_060 | (50, 1000, 5) | 0.7 | 2 | 6 | 0 | [0.000, 0.037] | 3.14 | 1.90 | 0.04 | 0.538 | 100 | 0 | 0 | 0 |
| S2_061 | (100, 1000, 10) | 0 | 1 | 0.05 | 0 | [0.000, 0.037] | 10.01 | 0.00 | 0.01 | 0.000 | 100 | 0 | 0 | 0 |
| S2_062 | (100, 1000, 10) | 0 | 1 | 0.09 | 0 | [0.000, 0.037] | 9.99 | 0.01 | 0.00 | 0.002 | 100 | 0 | 0 | 0 |
| S2_063 | (100, 1000, 10) | 0 | 1 | 0.14 | 0 | [0.000, 0.037] | 10.00 | 0.00 | 0.00 | 0.000 | 100 | 0 | 0 | 0 |
| S2_064 | (100, 1000, 10) | 0 | 1 | 0.25 | 0 | [0.000, 0.037] | 10.04 | 0.02 | 0.06 | 0.003 | 100 | 0 | 0 | 0 |
| S2_065 | (100, 1000, 10) | 0 | 1 | 0.42 | 0 | [0.000, 0.037] | 9.97 | 0.03 | 0.00 | 0.005 | 100 | 0 | 0 | 0 |
| S2_066 | (100, 1000, 10) | 0 | 1 | 0.71 | 0 | [0.000, 0.037] | 9.97 | 0.06 | 0.03 | 0.011 | 100 | 0 | 0 | 0 |
| S2_067 | (100, 1000, 10) | 0 | 1 | 1.22 | 0 | [0.000, 0.037] | 9.78 | 0.23 | 0.01 | 0.041 | 100 | 0 | 0 | 0 |
| S2_068 | (100, 1000, 10) | 0 | 1 | 2.07 | 0 | [0.000, 0.037] | 9.61 | 0.42 | 0.03 | 0.071 | 100 | 0 | 0 | 0 |
| S2_069 | (100, 1000, 10) | 0 | 1 | 3.52 | 9 | [0.048, 0.162] | 6.52 | 3.62 | 0.14 | 0.424 | 83 | 8 | 0 | 0 |
| S2_070 | (100, 1000, 10) | 0 | 1 | 6 | 66 | [0.563, 0.745] | 1.60 | 8.59 | 0.19 | 0.861 | 18 | 16 | 0 | 0 |
| S2_091 | (100, 1000, 10) | 0 | 2 | 0.05 | 0 | [0.000, 0.037] | 10.00 | 0.00 | 0.00 | 0.000 | 100 | 0 | 0 | 0 |
| S2_092 | (100, 1000, 10) | 0 | 2 | 0.09 | 0 | [0.000, 0.037] | 9.99 | 0.01 | 0.00 | 0.002 | 100 | 0 | 0 | 0 |
| S2_093 | (100, 1000, 10) | 0 | 2 | 0.14 | 0 | [0.000, 0.037] | 10.02 | 0.00 | 0.02 | 0.000 | 100 | 0 | 0 | 0 |
| S2_094 | (100, 1000, 10) | 0 | 2 | 0.25 | 0 | [0.000, 0.037] | 9.96 | 0.05 | 0.01 | 0.009 | 100 | 0 | 0 | 0 |
| S2_095 | (100, 1000, 10) | 0 | 2 | 0.42 | 0 | [0.000, 0.037] | 10.01 | 0.01 | 0.02 | 0.002 | 100 | 0 | 0 | 0 |
| S2_096 | (100, 1000, 10) | 0 | 2 | 0.71 | 0 | [0.000, 0.037] | 9.93 | 0.09 | 0.02 | 0.015 | 100 | 0 | 0 | 0 |
| S2_097 | (100, 1000, 10) | 0 | 2 | 1.22 | 0 | [0.000, 0.037] | 9.80 | 0.22 | 0.02 | 0.039 | 100 | 0 | 0 | 0 |
| S2_098 | (100, 1000, 10) | 0 | 2 | 2.07 | 0 | [0.000, 0.037] | 9.37 | 0.65 | 0.02 | 0.103 | 100 | 0 | 0 | 0 |
| S2_099 | (100, 1000, 10) | 0 | 2 | 3.52 | 14 | [0.085, 0.221] | 6.81 | 3.30 | 0.11 | 0.379 | 82 | 4 | 0 | 0 |
| S2_100 | (100, 1000, 10) | 0 | 2 | 6 | 67 | [0.573, 0.754] | 1.81 | 8.38 | 0.19 | 0.845 | 16 | 17 | 0 | 0 |
| S2_071 | (100, 1000, 10) | 0.35 | 1 | 0.05 | 0 | [0.000, 0.037] | 10.02 | 0.00 | 0.02 | 0.000 | 100 | 0 | 0 | 0 |
| S2_072 | (100, 1000, 10) | 0.35 | 1 | 0.09 | 0 | [0.000, 0.037] | 9.99 | 0.01 | 0.00 | 0.002 | 100 | 0 | 0 | 0 |
| S2_073 | (100, 1000, 10) | 0.35 | 1 | 0.14 | 0 | [0.000, 0.037] | 9.96 | 0.04 | 0.00 | 0.007 | 100 | 0 | 0 | 0 |
| S2_074 | (100, 1000, 10) | 0.35 | 1 | 0.25 | 0 | [0.000, 0.037] | 10.02 | 0.00 | 0.02 | 0.000 | 100 | 0 | 0 | 0 |
| S2_075 | (100, 1000, 10) | 0.35 | 1 | 0.42 | 0 | [0.000, 0.037] | 9.95 | 0.07 | 0.02 | 0.013 | 100 | 0 | 0 | 0 |
| S2_076 | (100, 1000, 10) | 0.35 | 1 | 0.71 | 0 | [0.000, 0.037] | 9.97 | 0.08 | 0.05 | 0.014 | 100 | 0 | 0 | 0 |
| S2_077 | (100, 1000, 10) | 0.35 | 1 | 1.22 | 0 | [0.000, 0.037] | 9.83 | 0.19 | 0.02 | 0.034 | 100 | 0 | 0 | 0 |
| S2_078 | (100, 1000, 10) | 0.35 | 1 | 2.07 | 0 | [0.000, 0.037] | 9.44 | 0.64 | 0.08 | 0.105 | 100 | 0 | 0 | 0 |
| S2_079 | (100, 1000, 10) | 0.35 | 1 | 3.52 | 9 | [0.048, 0.162] | 7.32 | 2.76 | 0.08 | 0.335 | 86 | 5 | 0 | 0 |
| S2_080 | (100, 1000, 10) | 0.35 | 1 | 6 | 60 | [0.502, 0.691] | 2.11 | 8.06 | 0.17 | 0.816 | 18 | 22 | 0 | 0 |
| S2_101 | (100, 1000, 10) | 0.35 | 2 | 0.05 | 0 | [0.000, 0.037] | 10.00 | 0.01 | 0.01 | 0.002 | 100 | 0 | 0 | 0 |
| S2_102 | (100, 1000, 10) | 0.35 | 2 | 0.09 | 0 | [0.000, 0.037] | 10.01 | 0.01 | 0.02 | 0.002 | 100 | 0 | 0 | 0 |
| S2_103 | (100, 1000, 10) | 0.35 | 2 | 0.14 | 0 | [0.000, 0.037] | 10.00 | 0.01 | 0.01 | 0.002 | 100 | 0 | 0 | 0 |
| S2_104 | (100, 1000, 10) | 0.35 | 2 | 0.25 | 0 | [0.000, 0.037] | 9.94 | 0.08 | 0.02 | 0.015 | 100 | 0 | 0 | 0 |
| S2_105 | (100, 1000, 10) | 0.35 | 2 | 0.42 | 0 | [0.000, 0.037] | 9.82 | 0.21 | 0.03 | 0.037 | 100 | 0 | 0 | 0 |
| S2_106 | (100, 1000, 10) | 0.35 | 2 | 0.71 | 0 | [0.000, 0.037] | 9.40 | 0.62 | 0.02 | 0.109 | 100 | 0 | 0 | 0 |
| S2_107 | (100, 1000, 10) | 0.35 | 2 | 1.22 | 0 | [0.000, 0.037] | 8.77 | 1.24 | 0.01 | 0.207 | 100 | 0 | 0 | 0 |
| S2_108 | (100, 1000, 10) | 0.35 | 2 | 2.07 | 0 | [0.000, 0.037] | 7.35 | 2.73 | 0.08 | 0.414 | 100 | 0 | 0 | 0 |
| S2_109 | (100, 1000, 10) | 0.35 | 2 | 3.52 | 0 | [0.000, 0.037] | 5.82 | 4.30 | 0.12 | 0.587 | 100 | 0 | 0 | 0 |
| S2_110 | (100, 1000, 10) | 0.35 | 2 | 6 | 2 | [0.006, 0.070] | 4.05 | 6.08 | 0.13 | 0.740 | 97 | 1 | 0 | 0 |
| S2_081 | (100, 1000, 10) | 0.7 | 1 | 0.05 | 0 | [0.000, 0.037] | 10.02 | 0.00 | 0.02 | 0.000 | 100 | 0 | 0 | 0 |
| S2_082 | (100, 1000, 10) | 0.7 | 1 | 0.09 | 0 | [0.000, 0.037] | 10.01 | 0.00 | 0.01 | 0.000 | 100 | 0 | 0 | 0 |
| S2_083 | (100, 1000, 10) | 0.7 | 1 | 0.14 | 0 | [0.000, 0.037] | 10.00 | 0.00 | 0.00 | 0.000 | 100 | 0 | 0 | 0 |
| S2_084 | (100, 1000, 10) | 0.7 | 1 | 0.25 | 0 | [0.000, 0.037] | 10.02 | 0.00 | 0.02 | 0.000 | 100 | 0 | 0 | 0 |
| S2_085 | (100, 1000, 10) | 0.7 | 1 | 0.42 | 0 | [0.000, 0.037] | 9.99 | 0.01 | 0.00 | 0.002 | 100 | 0 | 0 | 0 |
| S2_086 | (100, 1000, 10) | 0.7 | 1 | 0.71 | 0 | [0.000, 0.037] | 9.91 | 0.12 | 0.03 | 0.022 | 100 | 0 | 0 | 0 |
| S2_087 | (100, 1000, 10) | 0.7 | 1 | 1.22 | 0 | [0.000, 0.037] | 9.82 | 0.24 | 0.06 | 0.041 | 100 | 0 | 0 | 0 |
| S2_088 | (100, 1000, 10) | 0.7 | 1 | 2.07 | 0 | [0.000, 0.037] | 9.53 | 0.66 | 0.19 | 0.107 | 100 | 0 | 0 | 0 |
| S2_089 | (100, 1000, 10) | 0.7 | 1 | 3.52 | 3 | [0.010, 0.085] | 7.65 | 2.57 | 0.22 | 0.321 | 91 | 6 | 0 | 0 |
| S2_090 | (100, 1000, 10) | 0.7 | 1 | 6 | 65 | [0.553, 0.736] | 1.29 | 9.00 | 0.29 | 0.903 | 20 | 15 | 0 | 0 |
| S2_111 | (100, 1000, 10) | 0.7 | 2 | 0.05 | 0 | [0.000, 0.037] | 10.01 | 0.00 | 0.01 | 0.000 | 100 | 0 | 0 | 0 |
| S2_112 | (100, 1000, 10) | 0.7 | 2 | 0.09 | 0 | [0.000, 0.037] | 9.99 | 0.01 | 0.00 | 0.002 | 100 | 0 | 0 | 0 |
| S2_113 | (100, 1000, 10) | 0.7 | 2 | 0.14 | 0 | [0.000, 0.037] | 9.97 | 0.09 | 0.06 | 0.016 | 100 | 0 | 0 | 0 |
| S2_114 | (100, 1000, 10) | 0.7 | 2 | 0.25 | 0 | [0.000, 0.037] | 9.71 | 0.29 | 0.00 | 0.053 | 100 | 0 | 0 | 0 |
| S2_115 | (100, 1000, 10) | 0.7 | 2 | 0.42 | 0 | [0.000, 0.037] | 9.32 | 0.70 | 0.02 | 0.126 | 100 | 0 | 0 | 0 |
| S2_116 | (100, 1000, 10) | 0.7 | 2 | 0.71 | 0 | [0.000, 0.037] | 8.95 | 1.09 | 0.04 | 0.190 | 100 | 0 | 0 | 0 |
| S2_117 | (100, 1000, 10) | 0.7 | 2 | 1.22 | 0 | [0.000, 0.037] | 8.32 | 1.69 | 0.01 | 0.284 | 100 | 0 | 0 | 0 |
| S2_118 | (100, 1000, 10) | 0.7 | 2 | 2.07 | 0 | [0.000, 0.037] | 7.86 | 2.21 | 0.07 | 0.355 | 100 | 0 | 0 | 0 |
| S2_119 | (100, 1000, 10) | 0.7 | 2 | 3.52 | 0 | [0.000, 0.037] | 7.18 | 2.87 | 0.05 | 0.440 | 100 | 0 | 0 | 0 |
| S2_120 | (100, 1000, 10) | 0.7 | 2 | 6 | 0 | [0.000, 0.037] | 6.34 | 3.71 | 0.05 | 0.535 | 100 | 0 | 0 | 0 |

## b. Exact recovery vs ν: one line per (n, ρ, beta-type)

Cells show successes / 100 with the Wilson 95% interval as percentages. Plot: `S2_smcbvs_success_vs_nu.png`.

Added 2026-11-27 02:00Z: after the success cell, each cell also gives mean Hamming (H), mean TP, mean FP and mean F1 over the 100 fits of that setting; conventions as in section a (failed or missing record = Ŝ = ∅; none occur).

![success vs nu](S2_smcbvs_success_vs_nu.png)

| n | ρ | beta-type | ν = 0.05 | ν = 0.09 | ν = 0.14 | ν = 0.25 | ν = 0.42 | ν = 0.71 | ν = 1.22 | ν = 2.07 | ν = 3.52 | ν = 6 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 50 | 0 | 1 | 0 [0–4] · H 5.04 TP 0.00 FP 0.04 F1 0.000 | 0 [0–4] · H 5.01 TP 0.00 FP 0.01 F1 0.000 | 0 [0–4] · H 5.01 TP 0.01 FP 0.02 F1 0.003 | 0 [0–4] · H 5.03 TP 0.00 FP 0.03 F1 0.000 | 0 [0–4] · H 4.96 TP 0.07 FP 0.03 F1 0.023 | 0 [0–4] · H 4.97 TP 0.06 FP 0.03 F1 0.020 | 0 [0–4] · H 4.90 TP 0.16 FP 0.06 F1 0.051 | 0 [0–4] · H 4.54 TP 0.53 FP 0.07 F1 0.144 | 16 [10–24] · H 3.37 TP 1.74 FP 0.11 F1 0.400 | 62 [52–71] · H 1.27 TP 3.81 FP 0.08 F1 0.781 |
| 50 | 0 | 2 | 0 [0–4] · H 5.04 TP 0.00 FP 0.04 F1 0.000 | 0 [0–4] · H 5.03 TP 0.00 FP 0.03 F1 0.000 | 0 [0–4] · H 5.02 TP 0.00 FP 0.02 F1 0.000 | 0 [0–4] · H 5.01 TP 0.00 FP 0.01 F1 0.000 | 0 [0–4] · H 5.01 TP 0.02 FP 0.03 F1 0.007 | 0 [0–4] · H 4.95 TP 0.08 FP 0.03 F1 0.025 | 0 [0–4] · H 4.89 TP 0.12 FP 0.01 F1 0.039 | 1 [0–5] · H 4.55 TP 0.48 FP 0.03 F1 0.134 | 8 [4–15] · H 3.76 TP 1.36 FP 0.12 F1 0.326 | 65 [55–74] · H 1.31 TP 3.76 FP 0.07 F1 0.766 |
| 50 | 0.35 | 1 | 0 [0–4] · H 5.03 TP 0.00 FP 0.03 F1 0.000 | 0 [0–4] · H 5.11 TP 0.00 FP 0.11 F1 0.000 | 0 [0–4] · H 5.03 TP 0.00 FP 0.03 F1 0.000 | 0 [0–4] · H 5.01 TP 0.00 FP 0.01 F1 0.000 | 0 [0–4] · H 4.99 TP 0.03 FP 0.02 F1 0.010 | 0 [0–4] · H 4.97 TP 0.06 FP 0.03 F1 0.020 | 0 [0–4] · H 4.89 TP 0.13 FP 0.02 F1 0.043 | 0 [0–4] · H 4.56 TP 0.51 FP 0.07 F1 0.143 | 11 [6–19] · H 3.51 TP 1.51 FP 0.02 F1 0.357 | 60 [50–69] · H 1.40 TP 3.68 FP 0.08 F1 0.751 |
| 50 | 0.35 | 2 | 0 [0–4] · H 4.99 TP 0.03 FP 0.02 F1 0.010 | 0 [0–4] · H 5.02 TP 0.01 FP 0.03 F1 0.003 | 0 [0–4] · H 4.98 TP 0.02 FP 0.00 F1 0.007 | 0 [0–4] · H 4.96 TP 0.04 FP 0.00 F1 0.013 | 0 [0–4] · H 5.01 TP 0.08 FP 0.09 F1 0.026 | 0 [0–4] · H 4.77 TP 0.27 FP 0.04 F1 0.086 | 0 [0–4] · H 4.53 TP 0.53 FP 0.06 F1 0.167 | 0 [0–4] · H 3.75 TP 1.29 FP 0.04 F1 0.383 | 0 [0–4] · H 3.21 TP 1.89 FP 0.10 F1 0.522 | 6 [3–12] · H 2.28 TP 2.81 FP 0.09 F1 0.688 |
| 50 | 0.7 | 1 | 0 [0–4] · H 5.02 TP 0.00 FP 0.02 F1 0.000 | 0 [0–4] · H 5.04 TP 0.00 FP 0.04 F1 0.000 | 0 [0–4] · H 5.01 TP 0.01 FP 0.02 F1 0.003 | 0 [0–4] · H 5.01 TP 0.00 FP 0.01 F1 0.000 | 0 [0–4] · H 4.99 TP 0.04 FP 0.03 F1 0.013 | 0 [0–4] · H 5.01 TP 0.04 FP 0.05 F1 0.013 | 0 [0–4] · H 4.89 TP 0.16 FP 0.05 F1 0.051 | 1 [0–5] · H 4.64 TP 0.45 FP 0.09 F1 0.129 | 11 [6–19] · H 3.43 TP 1.65 FP 0.08 F1 0.392 | 70 [60–78] · H 1.14 TP 3.91 FP 0.05 F1 0.805 |
| 50 | 0.7 | 2 | 0 [0–4] · H 5.02 TP 0.00 FP 0.02 F1 0.000 | 0 [0–4] · H 4.98 TP 0.03 FP 0.01 F1 0.010 | 0 [0–4] · H 5.03 TP 0.01 FP 0.04 F1 0.003 | 0 [0–4] · H 4.94 TP 0.09 FP 0.03 F1 0.030 | 0 [0–4] · H 4.65 TP 0.37 FP 0.02 F1 0.123 | 0 [0–4] · H 4.45 TP 0.61 FP 0.06 F1 0.200 | 0 [0–4] · H 4.20 TP 0.86 FP 0.06 F1 0.279 | 0 [0–4] · H 3.86 TP 1.23 FP 0.09 F1 0.382 | 0 [0–4] · H 3.47 TP 1.62 FP 0.09 F1 0.474 | 0 [0–4] · H 3.14 TP 1.90 FP 0.04 F1 0.538 |
| 100 | 0 | 1 | 0 [0–4] · H 10.01 TP 0.00 FP 0.01 F1 0.000 | 0 [0–4] · H 9.99 TP 0.01 FP 0.00 F1 0.002 | 0 [0–4] · H 10.00 TP 0.00 FP 0.00 F1 0.000 | 0 [0–4] · H 10.04 TP 0.02 FP 0.06 F1 0.003 | 0 [0–4] · H 9.97 TP 0.03 FP 0.00 F1 0.005 | 0 [0–4] · H 9.97 TP 0.06 FP 0.03 F1 0.011 | 0 [0–4] · H 9.78 TP 0.23 FP 0.01 F1 0.041 | 0 [0–4] · H 9.61 TP 0.42 FP 0.03 F1 0.071 | 9 [5–16] · H 6.52 TP 3.62 FP 0.14 F1 0.424 | 66 [56–75] · H 1.60 TP 8.59 FP 0.19 F1 0.861 |
| 100 | 0 | 2 | 0 [0–4] · H 10.00 TP 0.00 FP 0.00 F1 0.000 | 0 [0–4] · H 9.99 TP 0.01 FP 0.00 F1 0.002 | 0 [0–4] · H 10.02 TP 0.00 FP 0.02 F1 0.000 | 0 [0–4] · H 9.96 TP 0.05 FP 0.01 F1 0.009 | 0 [0–4] · H 10.01 TP 0.01 FP 0.02 F1 0.002 | 0 [0–4] · H 9.93 TP 0.09 FP 0.02 F1 0.015 | 0 [0–4] · H 9.80 TP 0.22 FP 0.02 F1 0.039 | 0 [0–4] · H 9.37 TP 0.65 FP 0.02 F1 0.103 | 14 [9–22] · H 6.81 TP 3.30 FP 0.11 F1 0.379 | 67 [57–75] · H 1.81 TP 8.38 FP 0.19 F1 0.845 |
| 100 | 0.35 | 1 | 0 [0–4] · H 10.02 TP 0.00 FP 0.02 F1 0.000 | 0 [0–4] · H 9.99 TP 0.01 FP 0.00 F1 0.002 | 0 [0–4] · H 9.96 TP 0.04 FP 0.00 F1 0.007 | 0 [0–4] · H 10.02 TP 0.00 FP 0.02 F1 0.000 | 0 [0–4] · H 9.95 TP 0.07 FP 0.02 F1 0.013 | 0 [0–4] · H 9.97 TP 0.08 FP 0.05 F1 0.014 | 0 [0–4] · H 9.83 TP 0.19 FP 0.02 F1 0.034 | 0 [0–4] · H 9.44 TP 0.64 FP 0.08 F1 0.105 | 9 [5–16] · H 7.32 TP 2.76 FP 0.08 F1 0.335 | 60 [50–69] · H 2.11 TP 8.06 FP 0.17 F1 0.816 |
| 100 | 0.35 | 2 | 0 [0–4] · H 10.00 TP 0.01 FP 0.01 F1 0.002 | 0 [0–4] · H 10.01 TP 0.01 FP 0.02 F1 0.002 | 0 [0–4] · H 10.00 TP 0.01 FP 0.01 F1 0.002 | 0 [0–4] · H 9.94 TP 0.08 FP 0.02 F1 0.015 | 0 [0–4] · H 9.82 TP 0.21 FP 0.03 F1 0.037 | 0 [0–4] · H 9.40 TP 0.62 FP 0.02 F1 0.109 | 0 [0–4] · H 8.77 TP 1.24 FP 0.01 F1 0.207 | 0 [0–4] · H 7.35 TP 2.73 FP 0.08 F1 0.414 | 0 [0–4] · H 5.82 TP 4.30 FP 0.12 F1 0.587 | 2 [1–7] · H 4.05 TP 6.08 FP 0.13 F1 0.740 |
| 100 | 0.7 | 1 | 0 [0–4] · H 10.02 TP 0.00 FP 0.02 F1 0.000 | 0 [0–4] · H 10.01 TP 0.00 FP 0.01 F1 0.000 | 0 [0–4] · H 10.00 TP 0.00 FP 0.00 F1 0.000 | 0 [0–4] · H 10.02 TP 0.00 FP 0.02 F1 0.000 | 0 [0–4] · H 9.99 TP 0.01 FP 0.00 F1 0.002 | 0 [0–4] · H 9.91 TP 0.12 FP 0.03 F1 0.022 | 0 [0–4] · H 9.82 TP 0.24 FP 0.06 F1 0.041 | 0 [0–4] · H 9.53 TP 0.66 FP 0.19 F1 0.107 | 3 [1–8] · H 7.65 TP 2.57 FP 0.22 F1 0.321 | 65 [55–74] · H 1.29 TP 9.00 FP 0.29 F1 0.903 |
| 100 | 0.7 | 2 | 0 [0–4] · H 10.01 TP 0.00 FP 0.01 F1 0.000 | 0 [0–4] · H 9.99 TP 0.01 FP 0.00 F1 0.002 | 0 [0–4] · H 9.97 TP 0.09 FP 0.06 F1 0.016 | 0 [0–4] · H 9.71 TP 0.29 FP 0.00 F1 0.053 | 0 [0–4] · H 9.32 TP 0.70 FP 0.02 F1 0.126 | 0 [0–4] · H 8.95 TP 1.09 FP 0.04 F1 0.190 | 0 [0–4] · H 8.32 TP 1.69 FP 0.01 F1 0.284 | 0 [0–4] · H 7.86 TP 2.21 FP 0.07 F1 0.355 | 0 [0–4] · H 7.18 TP 2.87 FP 0.05 F1 0.440 | 0 [0–4] · H 6.34 TP 3.71 FP 0.05 F1 0.535 |

**Reading.**
- Every line is flat at 0 up to ν = 1.22, and nearly so at ν = 2.07.
- Recovery rises sharply only between ν = 3.52 and ν = 6. At ν = 6, the lines that recover land in the 60–70 / 100 range for both n.
- The exceptions are beta-type 2 at ρ = 0.35 (6 and 2 / 100 at ν = 6) and at ρ = 0.7 (0 / 100). Their lines stay on the floor.
- At ρ = 0, beta-type 1 and beta-type 2 coincide within their intervals, as expected: without correlation, the placement of the support does not matter.
- Plot note: the shaded bands are the Wilson intervals. At 0 / 100 every band is [0, 3.7%], so the overlapping bands form the grey strip at the bottom.

## c. Failure split

Definitions (harness/diagnostics.R `failure_type_of`), using the engine's own log posterior F:
- **statistical**: the fit is ok but not exact, and F(S0) ≤ F(MPM). The posterior itself prefers a wrong model.
- **search**: F(S0) > F(MPM). The sampler would have selected S0 had it found it.
- **computational**: wall-time timeout.
- **other**: any other failure, or no score available.

Per setting: see section a. Pooled:

Mean Hamming / TP / FP / F1 (added 2026-11-27 02:00Z): means over all fits of the group (tasks column); failed or missing record = Ŝ = ∅ (none occur); conventions as in section a.

| group | tasks | successes | mean Hamming | mean TP | mean FP | mean F1 | failures | statistical (% of failures) | search (% of failures) | computational | other |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| all S2 | 12000 | 606 | 6.58 | 0.97 | 0.05 | 0.159 | 11394 | 11253 (98.8%) | 141 (1.2%) | 0 | 0 |
| n = 100 | 6000 | 295 | 8.75 | 1.30 | 0.05 | 0.161 | 5705 | 5611 (98.4%) | 94 (1.6%) | 0 | 0 |
| n = 50 | 6000 | 311 | 4.41 | 0.63 | 0.04 | 0.157 | 5689 | 5642 (99.2%) | 47 (0.8%) | 0 | 0 |
| n = 50, ν = 0.05 | 600 | 0 | 5.02 | 0.01 | 0.03 | 0.002 | 600 | 600 (100.0%) | 0 (0.0%) | 0 | 0 |
| n = 50, ν = 0.09 | 600 | 0 | 5.03 | 0.01 | 0.04 | 0.002 | 600 | 600 (100.0%) | 0 (0.0%) | 0 | 0 |
| n = 50, ν = 0.14 | 600 | 0 | 5.01 | 0.01 | 0.02 | 0.003 | 600 | 600 (100.0%) | 0 (0.0%) | 0 | 0 |
| n = 50, ν = 0.25 | 600 | 0 | 4.99 | 0.02 | 0.01 | 0.007 | 600 | 600 (100.0%) | 0 (0.0%) | 0 | 0 |
| n = 50, ν = 0.42 | 600 | 0 | 4.93 | 0.10 | 0.04 | 0.034 | 600 | 600 (100.0%) | 0 (0.0%) | 0 | 0 |
| n = 50, ν = 0.71 | 600 | 0 | 4.85 | 0.19 | 0.04 | 0.061 | 600 | 600 (100.0%) | 0 (0.0%) | 0 | 0 |
| n = 50, ν = 1.22 | 600 | 0 | 4.72 | 0.33 | 0.04 | 0.105 | 600 | 600 (100.0%) | 0 (0.0%) | 0 | 0 |
| n = 50, ν = 2.07 | 600 | 2 | 4.32 | 0.75 | 0.07 | 0.219 | 598 | 595 (99.5%) | 3 (0.5%) | 0 | 0 |
| n = 50, ν = 3.52 | 600 | 46 | 3.46 | 1.63 | 0.09 | 0.412 | 554 | 535 (96.6%) | 19 (3.4%) | 0 | 0 |
| n = 50, ν = 6 | 600 | 263 | 1.76 | 3.31 | 0.07 | 0.721 | 337 | 312 (92.6%) | 25 (7.4%) | 0 | 0 |
| n = 100, ν = 0.05 | 600 | 0 | 10.01 | 0.00 | 0.01 | 0.000 | 600 | 600 (100.0%) | 0 (0.0%) | 0 | 0 |
| n = 100, ν = 0.09 | 600 | 0 | 10.00 | 0.01 | 0.01 | 0.002 | 600 | 600 (100.0%) | 0 (0.0%) | 0 | 0 |
| n = 100, ν = 0.14 | 600 | 0 | 9.99 | 0.02 | 0.01 | 0.004 | 600 | 600 (100.0%) | 0 (0.0%) | 0 | 0 |
| n = 100, ν = 0.25 | 600 | 0 | 9.95 | 0.07 | 0.02 | 0.013 | 600 | 600 (100.0%) | 0 (0.0%) | 0 | 0 |
| n = 100, ν = 0.42 | 600 | 0 | 9.84 | 0.17 | 0.01 | 0.031 | 600 | 600 (100.0%) | 0 (0.0%) | 0 | 0 |
| n = 100, ν = 0.71 | 600 | 0 | 9.69 | 0.34 | 0.03 | 0.060 | 600 | 600 (100.0%) | 0 (0.0%) | 0 | 0 |
| n = 100, ν = 1.22 | 600 | 0 | 9.39 | 0.64 | 0.02 | 0.108 | 600 | 600 (100.0%) | 0 (0.0%) | 0 | 0 |
| n = 100, ν = 2.07 | 600 | 0 | 8.86 | 1.22 | 0.08 | 0.192 | 600 | 600 (100.0%) | 0 (0.0%) | 0 | 0 |
| n = 100, ν = 3.52 | 600 | 35 | 6.88 | 3.24 | 0.12 | 0.414 | 565 | 542 (95.9%) | 23 (4.1%) | 0 | 0 |
| n = 100, ν = 6 | 600 | 260 | 2.87 | 7.30 | 0.17 | 0.783 | 340 | 269 (79.1%) | 71 (20.9%) | 0 | 0 |
| n = 100, ρ = 0, beta-type 1 | 1000 | 75 | 8.75 | 1.30 | 0.05 | 0.142 | 925 | 901 (97.4%) | 24 (2.6%) | 0 | 0 |
| n = 100, ρ = 0, beta-type 2 | 1000 | 81 | 8.77 | 1.27 | 0.04 | 0.139 | 919 | 898 (97.7%) | 21 (2.3%) | 0 | 0 |
| n = 100, ρ = 0.35, beta-type 1 | 1000 | 69 | 8.86 | 1.19 | 0.05 | 0.133 | 931 | 904 (97.1%) | 27 (2.9%) | 0 | 0 |
| n = 100, ρ = 0.35, beta-type 2 | 1000 | 2 | 8.52 | 1.53 | 0.04 | 0.211 | 998 | 997 (99.9%) | 1 (0.1%) | 0 | 0 |
| n = 100, ρ = 0.7, beta-type 1 | 1000 | 68 | 8.82 | 1.26 | 0.08 | 0.140 | 932 | 911 (97.7%) | 21 (2.3%) | 0 | 0 |
| n = 100, ρ = 0.7, beta-type 2 | 1000 | 0 | 8.77 | 1.27 | 0.03 | 0.200 | 1000 | 1000 (100.0%) | 0 (0.0%) | 0 | 0 |
| n = 50, ρ = 0, beta-type 1 | 1000 | 78 | 4.41 | 0.64 | 0.05 | 0.142 | 922 | 911 (98.8%) | 11 (1.2%) | 0 | 0 |
| n = 50, ρ = 0, beta-type 2 | 1000 | 74 | 4.46 | 0.58 | 0.04 | 0.130 | 926 | 915 (98.8%) | 11 (1.2%) | 0 | 0 |
| n = 50, ρ = 0.35, beta-type 1 | 1000 | 71 | 4.45 | 0.59 | 0.04 | 0.132 | 929 | 915 (98.5%) | 14 (1.5%) | 0 | 0 |
| n = 50, ρ = 0.35, beta-type 2 | 1000 | 6 | 4.35 | 0.70 | 0.05 | 0.190 | 994 | 991 (99.7%) | 3 (0.3%) | 0 | 0 |
| n = 50, ρ = 0.7, beta-type 1 | 1000 | 82 | 4.42 | 0.63 | 0.04 | 0.141 | 918 | 910 (99.1%) | 8 (0.9%) | 0 | 0 |
| n = 50, ρ = 0.7, beta-type 2 | 1000 | 0 | 4.37 | 0.67 | 0.05 | 0.204 | 1000 | 1000 (100.0%) | 0 (0.0%) | 0 | 0 |

**Reading.**
- Below ν = 2.07, every failure is statistical: the MPM is not S0 and F(S0) ≤ F(MPM). In this regime S0 is not the best-scoring model under the model's own posterior, so a better sampler would not help.
- The search share grows with ν: 3.4–4.1% at ν = 3.52, then 7.4% (n = 50) and 20.9% (n = 100) at ν = 6. This is where S0 becomes a high-posterior model and the sampler sometimes stops short of it.
- Beta-type 2 at ρ > 0 is essentially all statistical: 3,988 of 3,992 failures over the four (n, ρ) cells. Its failures are posterior-driven, not sampler-driven.
- Computational and other are 0 everywhere: 12,000 / 12,000 records are ok.

## d. Science findings

Flag definitions (engine `ext/smcbvs_core@7100bb3b/v3_run.R:182-203`):
- **low ESS**: some row of the engine stage table has empirical ESS < N/2 (line 201). In all 500 flagged S2 fits, a final-stage ESS is below N/2: the max of min ESS/N is 0.49997.
- **E2**: the sd of the island log-evidence estimates log Z_r exceeds 1, i.e. the islands disagree on log Z.
- **E1**: an island's best F is more than 1 below the HPM F.
- **E3**: the final local search raised the best F.

Rates are per ok fit. Each (n, ν) cell pools 3 ρ × 2 beta-types × 100 reps = 600 fits.

### Finding 1: low ESS at n = 50 is a flat base rate across ν

| ν | n = 50: low ESS | rate [Wilson 95%] | n = 100: low ESS | rate [Wilson 95%] |
|---|---|---|---|---|
| 0.05 | 14 / 600 | 2.3% [0.014, 0.039] | 5 / 600 | 0.8% [0.004, 0.019] |
| 0.09 | 31 / 600 | 5.2% [0.037, 0.072] | 12 / 600 | 2.0% [0.011, 0.035] |
| 0.14 | 26 / 600 | 4.3% [0.030, 0.063] | 7 / 600 | 1.2% [0.006, 0.024] |
| 0.25 | 29 / 600 | 4.8% [0.034, 0.069] | 4 / 600 | 0.7% [0.003, 0.017] |
| 0.42 | 25 / 600 | 4.2% [0.028, 0.061] | 8 / 600 | 1.3% [0.007, 0.026] |
| 0.71 | 48 / 600 | 8.0% [0.061, 0.104] | 12 / 600 | 2.0% [0.011, 0.035] |
| 1.22 | 36 / 600 | 6.0% [0.044, 0.082] | 12 / 600 | 2.0% [0.011, 0.035] |
| 2.07 | 33 / 600 | 5.5% [0.039, 0.076] | 14 / 600 | 2.3% [0.014, 0.039] |
| 3.52 | 24 / 600 | 4.0% [0.027, 0.059] | 18 / 600 | 3.0% [0.019, 0.047] |
| 6 | 31 / 600 | 5.2% [0.037, 0.072] | 111 / 600 | 18.5% [0.156, 0.218] |
| **all ν** | **297 / 6000** | **5.0%** [0.044, 0.055] | **203 / 6000** | **3.4%** [0.030, 0.039] |

Homogeneity across the 10 ν values (χ² test on the 10 × 2 table): n = 50 p = 0.003; n = 100 p = 1.7e-96.

**Finding 1 (n = 50 low ESS).**
- About 1 in 20 fits at n = 50 has a final-stage empirical ESS below N/2: 297 / 6,000, or 5.0% [4.4%, 5.5%].
- The rate does not rise steadily with ν. It ranges from 2.3% to 8.0% over ν = 0.05…6. A logistic slope in log ν is small (0.075 per unit log ν, p = 0.06).
- The 10 ν values are not exactly homogeneous (χ² p = 0.003). Most of that comes from the two extremes: 2.3% at ν = 0.05 and 8.0% at ν = 0.71. So "flat" means flat with extra-binomial scatter, not constant.
- At n = 100 the rate is lower below ν = 6 (0.7–3.0%). It jumps to 18.5% at ν = 6, where it coincides with E2 (finding 2).
- How deep the ESS drop goes: among flagged fits, the median min ESS/N is 0.32 at n = 50 and 0.30 at n = 100. The 10th percentile is 0.08 and 0.05, and the minimum is 0.004.
- Low ESS is more common in escalated (tier-1) fits at n = 50: 226 / 3,749 (6.0%) vs 71 / 2,251 (3.2%) not escalated.
- It is a little less frequent for beta-type 2 at ρ > 0: 34–36 vs 54–58 per 1,000 fits in the other (ρ, type) cells.
- It does not mark worse selection. At n = 50 and ν ≥ 3.52, flagged fits recover S0 20 / 55 times (36%) vs 289 / 1,145 (25%) unflagged.
- The flag is spread across hosts: 63 NOTS nodes, and the worst node has 1 in 6 of its fits flagged.
- *Reading (OURS, not tested):* at n = 50 the tempered sequence has fewer data to anchor it, and some stages lose particle diversity. This is a property of the sampler's path at small n, not a sign of failed fits.

### Finding 2: at ν = 6 the islands disagree on log Z (E2)

E2 by ν (all ρ and beta-types pooled, 600 fits per cell), for context:

| n | ν = 0.05 | ν = 0.09 | ν = 0.14 | ν = 0.25 | ν = 0.42 | ν = 0.71 | ν = 1.22 | ν = 2.07 | ν = 3.52 | ν = 6 |
|---|---|---|---|---|---|---|---|---|---|---|
| 50 | 0 (0.0%) | 0 (0.0%) | 0 (0.0%) | 0 (0.0%) | 0 (0.0%) | 0 (0.0%) | 0 (0.0%) | 0 (0.0%) | 5 (0.8%) | 37 (6.2%) |
| 100 | 0 (0.0%) | 0 (0.0%) | 0 (0.0%) | 0 (0.0%) | 0 (0.0%) | 0 (0.0%) | 0 (0.0%) | 0 (0.0%) | 17 (2.8%) | 111 (18.5%) |

At ν = 6, by n and ρ (200 fits per cell: 2 beta-types × 100), and by beta-type (100 fits per cell):

Mean Hamming / TP / FP / F1 (added 2026-11-27 02:00Z): over the same 200 fits (both beta-types; 1,200 in the last row); conventions as in section a.

| n | ρ | E2 (both types) | rate [Wilson 95%] | E2 beta-type 1 (spread) | E2 beta-type 2 (first s) | exact recoveries (both types) | mean Hamming | mean TP | mean FP | mean F1 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 50 | 0 | 22 / 200 | 11.0% [0.074, 0.161] | 10 / 100 | 12 / 100 | 127 / 200 | 1.29 | 3.79 | 0.07 | 0.773 |
| 50 | 0.35 | 3 / 200 | 1.5% [0.005, 0.043] | 3 / 100 | 0 / 100 | 66 / 200 | 1.84 | 3.25 | 0.09 | 0.719 |
| 50 | 0.7 | 12 / 200 | 6.0% [0.035, 0.102] | 12 / 100 | 0 / 100 | 70 / 200 | 2.14 | 2.90 | 0.04 | 0.672 |
| 100 | 0 | 57 / 200 | 28.5% [0.227, 0.351] | 26 / 100 | 31 / 100 | 133 / 200 | 1.71 | 8.48 | 0.19 | 0.853 |
| 100 | 0.35 | 28 / 200 | 14.0% [0.099, 0.195] | 28 / 100 | 0 / 100 | 62 / 200 | 3.08 | 7.07 | 0.15 | 0.778 |
| 100 | 0.7 | 26 / 200 | 13.0% [0.090, 0.184] | 26 / 100 | 0 / 100 | 65 / 200 | 3.81 | 6.36 | 0.17 | 0.719 |
| **all** |  | **148 / 1200** | **12.3%** [0.106, 0.143] | 105 / 600 | 43 / 600 | 523 / 1200 | 2.31 | 5.31 | 0.12 | 0.752 |

**Finding 2 (ν = 6 E2).**
- E2 does not occur at all for ν ≤ 2.07 (0 / 9,600). It appears at ν = 3.52 (22 / 1,200) and reaches 148 / 1,200 (12.3%) at ν = 6.
- At ν = 6 the rate is higher at n = 100 than at n = 50 (18.5% vs 6.2%). It is highest at ρ = 0 (28.5% at n = 100, 11.0% at n = 50).
- **By beta-type the split is informative:** E2 appears for beta-type 2 only at ρ = 0 (12 and 31 / 100). It is 0 / 400 for beta-type 2 at ρ > 0, exactly the cells where S0 is never recovered.
- **E2 marks a concentrated posterior, not a failed fit:**
  - At ν = 6, fits with E2 recover S0 more often than fits without: n = 50 31 / 37 (84%) vs 232 / 563 (41%); n = 100 74 / 111 (67%) vs 186 / 489 (38%).
  - Their median π̂(S0) is higher: 0.29 vs 0.08 at n = 50, and 0.18 vs 0.06 at n = 100.
- **E2 and low ESS overlap at ν = 6, n = 100:** 72 fits carry both, out of 111 E2 and 111 low-ESS fits. Over all of S2, 98 of the 170 E2 fits are also low ESS.
- How large the disagreement is: the island log-Z sd for E2 fits has median 1.31 (n = 50) and 1.44 (n = 100), with 90th percentiles of 2.4 and 2.8.
- *Reading (OURS, not tested):* when one model dominates the posterior, the islands' log-evidence estimates have high variance. Each island's tempering path has to resolve a sharp peak, so their log Z estimates scatter more than the E2 threshold of sd 1 allows. The flag is calibrated for diffuse posteriors and fires as the posterior sharpens. That matches E2 being absent in every cell with no recovery and rising with n and ν.

## e. Benchmarks on S2: not run

**Only smoke exists for the five benchmark methods on S2.** The benchmark grids (S2 × 100 reps for each method) never received an owner GO, so they are **not run**. Smoke is one rep in each of two S2 cells, to check that the pipeline runs. It is not a performance estimate, and none is given here.

The two smoke cells are both beta-type 1, ρ = 0.35, ν = 0.71:
- S2_016: (n, p, s) = (50, 1000, 5).
- S2_076: (100, 1000, 10).

| method | S2 smoke cells | records | logs | status |
|---|---|---|---|---|
| lasso_cv | S2_016, S2_076 | `/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/lasso_cv/S2_016/rep_001.{json,rds}`, `/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/lasso_cv/S2_076/rep_001.{json,rds}` | `/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/_logs/smoke_lasso_cv_S2_016.log`, `/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/_logs/smoke_lasso_cv_S2_076.log` | smoke ok (2 / 2); **grid not run** |
| scad | S2_016, S2_076 | `/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/scad/S2_016/rep_001.{json,rds}`, `/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/scad/S2_076/rep_001.{json,rds}` | `/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/_logs/smoke_scad_S2_016.log`, `/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/_logs/smoke_scad_S2_076.log` | smoke ok (2 / 2); **grid not run** |
| bas_mc3 | S2_016, S2_076 | `/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/bas_mc3/S2_016/rep_001.{json,rds}`, `/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/bas_mc3/S2_076/rep_001.{json,rds}` | `/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/_logs/smoke_bas_mc3_S2_016.log`, `/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/_logs/smoke_bas_mc3_S2_076.log` | smoke ok (2 / 2); **grid not run** |
| asi | S2_016, S2_076 | `/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/asi/S2_016/rep_001.{json,rds}`, `/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/asi/S2_076/rep_001.{json,rds}` | `/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/_logs/smoke_asi_S2_016.log`, `/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/_logs/smoke_asi_S2_076.log` | smoke ok (2 / 2); **grid not run** |
| susie | S2_016, S2_076 | `/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/susie/S2_016/rep_001.{json,rds}`, `/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/susie/S2_076/rep_001.{json,rds}` | `/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/_logs/smoke_susie_S2_016.log`, `/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/_logs/smoke_susie_S2_076.log` | smoke ok (2 / 2); **grid not run** |

Smoke summary table, covering all methods and the S1 and S2 smoke cells: `/home/fb31/BVS-wt/P1M/Experiments/S1S2/harness/smoke_table.tsv`, committed in 8858e0bd.
