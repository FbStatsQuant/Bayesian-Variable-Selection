# X5c Evidence Replay (Fix E) and Terminal Particle Outside-Mass Report

- **Records dir:** `/home/fb31/Bayesian-Variable-Selection/_local/engineering/runs/S1S2/smcbvs` (detected format: `records`)
- **Reps requested:** `1-100` | **Fits loaded:** 2800 (ok: 2800, failed: 0)
- **Fix E replay check (`designer_B/evidence_fix/check.R`):** pre-existing fields identical in **2800 / 2800** ok fits; `log_Z_report` matches spec in **2800 / 2800** ok fits.
- **Particle export (`extra$final_models`) availability:** 0 / 2800 ok fits (full `top_store` available: 0 / 2800).

## 1. Raw and Reported Evidence Gap Counts (Fix E)

| Stratum | n (ok) | Adjusted (`raw_gap > 0`) | Raw flagged (`raw_gap > 1`) | Raw flag rate | Reported `gap > 0` | Reported `gap > 1` | Raw gap med / q90 / max |
|---|---|---|---|---|---|---|---|
| S2_nu6 | 1200 (1200) | 381 | 238 | 19.83% | 0 | 0 | -0.1626 / 2.5305 / 13.1629 |
| S1_strong | 400 (400) | 3 | 0 | 0.00% | 0 | 0 | -0.0522 / -0.0247 / 0.0372 |
| S2_nu3.52 | 1200 (1200) | 80 | 29 | 2.42% | 0 | 0 | -0.1365 / -0.0190 / 5.3471 |
| S1_all | 400 (400) | 3 | 0 | 0.00% | 0 | 0 | -0.0522 / -0.0247 / 0.0372 |
| S2_all | 2400 (2400) | 461 | 267 | 11.12% | 0 | 0 | -0.1465 / 1.2139 / 13.1629 |
| all | 2800 (2800) | 464 | 267 | 9.54% | 0 | 0 | -0.1150 / 0.9099 / 13.1629 |

- **Fix E verification:** **PASS** (0 reported points below list bound; all 267 raw flagged cases resolved).

## 2. List Mass Outside Exported Terminal Particle Populations (B Sign-Off)

- **Unavailable** (`extra$final_models` is not present in these records; degrades gracefully).
- PIP-based lower bound `tv_lb = max_j |pip_j - pip_list_j|` is still computed: fits with `tv_lb >= 0.5`: **64 / 2800**.

## 3. Do Flagged Fits Have More Outside Mass?

| Metric | Flagged (n): med / q90 | Unflagged (n): med / q90 | 1-sided Wilcoxon p (flagged > unflagged) | Spearman r(raw_gap, metric) (p) |
|---|---|---|---|---|
| outside_mass_full | unavailable | unavailable | NA | NA |
| absent_mass_top50 | unavailable | unavailable | NA | NA |
| absent_share_top50 | unavailable | unavailable | NA | NA |
| u_gm (Gate G-M) | unavailable | unavailable | NA | NA |
| tv_lb (PIP lower bound) | (267): 0.0484 / 0.7333 | (2533): 0.0170 / 0.0655 | 6.070e-56 | -0.1973 (5.583e-26) |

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
