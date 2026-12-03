# X5c Evidence Replay (Fix E) and Terminal Particle Outside-Mass Report

- **Records dir:** `/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_engine/harness_pilot/runs/smcbvs` (detected format: `records`)
- **Reps requested:** `all` | **Fits loaded:** 2 (ok: 2, failed: 0)
- **Fix E replay check (`designer_B/evidence_fix/check.R`):** pre-existing fields identical in **2 / 2** ok fits; `log_Z_report` matches spec in **2 / 2** ok fits.
- **Particle export (`extra$final_models`) availability:** 2 / 2 ok fits (full `top_store` available: 0 / 2).

## 1. Raw and Reported Evidence Gap Counts (Fix E)

| Stratum | n (ok) | Adjusted (`raw_gap > 0`) | Raw flagged (`raw_gap > 1`) | Raw flag rate | Reported `gap > 0` | Reported `gap > 1` | Raw gap med / q90 / max |
|---|---|---|---|---|---|---|---|
| S2_low_nu | 2 (2) | 0 | 0 | 0.00% | 0 | 0 | -0.0122 / -0.0081 / -0.0071 |
| S2_all | 2 (2) | 0 | 0 | 0.00% | 0 | 0 | -0.0122 / -0.0081 / -0.0071 |
| all | 2 (2) | 0 | 0 | 0.00% | 0 | 0 | -0.0122 / -0.0081 / -0.0071 |

- **Fix E verification:** **PASS** (0 reported points below list bound; all 0 raw flagged cases resolved).

## 2. List Mass Outside Exported Terminal Particle Populations (B Sign-Off)

Definitions:
- `outside_mass_full` (when full `top_store` is present): `sum(exp(F - log_Z_list))` over stored models absent from all 4 islands' terminal populations (B's `support_check.R`).
- `absent_mass_top50` (always available with `final_models`): `sum(weight_list)` over top-50 `extra$top_models` absent from all 4 terminal populations (exact lower bound on `outside_mass_full`).
- `outside_mass_upper`: `absent_mass_top50 + (1 - cov50)` (exact upper bound on `outside_mass_full`, where `cov50 = sum(top_models$weight_list)`).
- `u_gm` (Gate G-M, §3 X6): `sum_k max(0, w_k - m_k) / sum_k w_k` over top-50 models, where `m_k` is the pooled terminal particle share.

| Stratum | n_part (n_full) | cov50 med | outside_full med / q90 | absent_top50 med / q90 | absent_share_top50 med / q90 | outside_upper med / q90 | u_gm med / q90 (u>=0.5) |
|---|---|---|---|---|---|---|---|
| S2_low_nu | 2 (0) | 0.9077 | NA / NA | 0.0000 / 0.0000 | 0.0000 / 0.0000 | 0.0923 / 0.1040 | 0.0181 / 0.0213 (0) |
| S2_all | 2 (0) | 0.9077 | NA / NA | 0.0000 / 0.0000 | 0.0000 / 0.0000 | 0.0923 / 0.1040 | 0.0181 / 0.0213 (0) |
| all | 2 (0) | 0.9077 | NA / NA | 0.0000 / 0.0000 | 0.0000 / 0.0000 | 0.0923 / 0.1040 | 0.0181 / 0.0213 (0) |

Per-cell medians and q90s are written to `x5c_by_cell.tsv`.

## 3. Do Flagged Fits Have More Outside Mass?

| Metric | Flagged (n): med / q90 | Unflagged (n): med / q90 | 1-sided Wilcoxon p (flagged > unflagged) | Spearman r(raw_gap, metric) (p) |
|---|---|---|---|---|
| outside_mass_full | unavailable | unavailable | NA | NA |
| absent_mass_top50 | (0): NA / NA | (2): 0.0000 / 0.0000 | NA | NA (NA) |
| absent_share_top50 | (0): NA / NA | (2): 0.0000 / 0.0000 | NA | NA (NA) |
| u_gm (Gate G-M) | (0): NA / NA | (2): 0.0181 / 0.0213 | NA | NA (NA) |
| tv_lb (PIP lower bound) | (0): NA / NA | (2): 0.0004 / 0.0004 | NA | NA (NA) |

- Note: 0 flagged fits (`raw_gap > 1`) in this dataset; flagged-vs-unflagged Wilcoxon comparison is NA (Spearman correlation with continuous `raw_gap` is still reported above).

## 4. Gate G-M Readout (JOINT_PLAN.md §3 X6)

- **Gate G-M status:** **UNTESTED (no S2 nu=6 fits with exported final_models)**

## Output Tables

- `x5c_per_fit.tsv`: per-fit Fix E replay, raw/reported gaps, `tv_lb`, and terminal-particle outside-mass metrics.
- `x5c_by_cell.tsv`: raw/reported gap counts and outside-mass medians/q90s by setting.
- `x5c_by_stratum.tsv`: aggregated by stratum and suite.
- `x5c_flagged_vs_unflagged.tsv`: summary stratified by `raw_gap > 1`.

## Ambiguities for the Designers

1. **Full store vs top-50 in X1 pilot records:** `harness_pilot/harness/run_one.R` strips dot-fields (`.top_store`) before saving `rep_*.rds`, so saved X1 records hold only the top-50 `extra$top_models` (whose `weight_list` is already normalized by the full store's `Z_list`, summing to `cov50 <= 1`). Thus exact `outside_mass_full` is computable when full `top_store` is present (e.g., verify fits), whereas on standard X1 records full-store outside mass is bounded in `[absent_mass_top50, absent_mass_top50 + (1 - cov50)]`, while Gate G-M `u_gm` is computed exactly on top-50 as specified in §3 X6.
2. **Gate G-M 'in most of those':** Interpreted literally as strictly more than half (`sum(mpm != mpm_list & u_gm >= 0.5) > 0.5 * sum(u_gm >= 0.5)`).
3. **Flagged-vs-unflagged test:** Implemented with a one-sided Wilcoxon rank-sum test (`flagged > unflagged`) plus Spearman rank correlation against continuous `raw_gap` so a signal is still quantified when `n_flagged == 0`.
