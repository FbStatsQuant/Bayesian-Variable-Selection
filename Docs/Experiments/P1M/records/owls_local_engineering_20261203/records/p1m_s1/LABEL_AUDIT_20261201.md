# P1M_S1 truth.json design/rho label — audit (2026-12-01, LEAD LABEL-FIX)

**Status: audited, NOTHING EDITED. Waiting for a manager ruling.** No record, SHA256SUMS, code or report was changed, and no backup was needed.
`sha256sum -c SHA256SUMS` passes in all 8 record dirs (checked 2026-12-01).

## Scope
| record | truth.json design / rho | generator_info.rho_generating | raw.bin.json `truth` copy |
|---|---|---|---|
| R1a_p5000_S1_07_r01 (+ 8 rescore/R0/*/truth.json) | AR / 0.6 | 0.6 | AR / 0.6 |
| R1b_p1e5_c907_snr2_r01 | AR / 0.6 | 0.6 | AR / 0.6 |
| L_p1e6_c901_snr3_r01 (index order) | AR / 0.6 | 0.6 | AR / 0.6 |
| **R1c_p1e5_c907_snr2_perm_r01** | **IND / 0.0** | 0.6 | **IND / 0.0** |
| **L_p1e6_c901_snr3_perm_r01** | **IND / 0.0** | 0.6 | **IND / 0.0** |
| **L_p1e6_c902_snr2_perm_r01** | **IND / 0.0** | 0.6 | **IND / 0.0** |
| **L_p1e6_c903_snr1p5_perm_r01** | **IND / 0.0** | 0.6 | **IND / 0.0** |
| **L_p1e6_c904_snr1_perm_r01** | **IND / 0.0** | 0.6 | **IND / 0.0** |

Only the 5 **permuted** copies carry IND/0. The same label is also inside `raw.bin`'s meta section (`build_meta` copies design/rho), and `data.bin` may carry it too. Both are off-limits.
The R0 rescore variants and the START_MASS inputs are AR/0.6.

## Why this is not a plain data-label error
* The writer sets it on purpose: `Experiments/P1M_S1/s1_raw_writer.py:52-54,321,345,349-350` (exp/P1M), documented in `README.md:57,98` and pinned by `tests/test_writer.py:132`.
* Top-level `design`/`rho` are **eval inputs**, not descriptive metadata (`s1_raw_writer.py:25-34`: eval/model.cpp truth_from_json reads them). With no `spec`, eval draws its test rows for the `dist.*` (predictive H/KL) block from `design_cov` = rho^|j−k| **in column-index order**.
  A permuted copy is not AR(0.6) in index order (cov of columns k,l = 0.6^|perm[k]−perm[l]|). So writing "AR"/0.6 there would *also* be a wrong statement to eval, and arguably a worse one.
  IND was chosen with `dist.*` declared invalid for permuted copies. The same caveat is in PROPOSAL_1M_S1.md:90.
* `truth.json`'s sha256 is bound into each record's `eval.bin.json`, `manifests/eval.json`, `log/eval.log` and `result/result.json` (inputs.truth).
  An in-place edit plus refreshing SHA256SUMS would leave eval certified against a file that no longer exists, and the record would then claim eval ran with AR when it ran with IND.
* The data itself is correctly described everywhere a human reads it: `generator_info.data_generator` "AR(1) recursion", `rho_generating` 0.6, `card.json` lag-1/lag-2 checks (0.60/0.36, pass), and `perm.json`.

## Effect on numbers
None. `result/result.json` (every record) has no `dist` block: it carries selection/pip/evidence/log_posterior/ess only. `dist.*` sits only in `log/eval.log` (e.g. c901_perm:414) and was never reported.

## Report audit (wrong "independent/IND/rho 0" description of the 1M S1 data)
**None found** in P1M_1M/{SNR3_REPORT, LADDER_RESULTS, WRITING_ANSWERS_v1, WRITING_ANSWERS_v2, PROPOSAL_1M_S1, LOWESS_CHECK_snr2/3_shuffled, PIHAT_CHECK, ISLAND16_CHECK, TGATE_RULING_shuffled_snr3}.md, START_MASS_2026-12-01.md or the data cards.
* PROPOSAL_1M_S1.md:7-8 states Σ_jk = 0.6^|j−k| and the AR recursion (correct).
* START_MASS_2026-12-01.md:88 says index-order and shuffled are "the same dataset" (correct). Its "independent routes" (:67) and "iid draws" (:72) are unrelated wording.
* IND hits in Docs/Experiments/P1M/{EXPERIMENT_PLAN,DECISIONS,REVIEW_fable}.md refer to the engine's own IND design cells, not to S1.

## Options for the manager
A. **Leave the records as they are** (recommended). Optionally add a readability-only key in a future writer version, and fix the docs and code comment wording so "IND" is clearly "eval covariance label for index order", not the DGP.
B. **Relabel as instructed** (AR/0.6 in truth.json and raw.bin.json, sums refreshed). This breaks the truth-sha provenance (eval.bin.json, manifests/eval.json, result.json) and makes any eval re-run compute `dist.*` against the wrong covariance. raw.bin meta stays IND, so the record becomes inconsistent with itself.
C. **Sidecar note per permuted record** (e.g. `DGP_NOTE.json`: "data = AR(1) rho 0.6 in ORIGINAL column order; truth.json design IND is eval's index-order label"), listed in SHA256SUMS. No existing file or hash changes.

## Ruling (C) applied (2026-12-01, manager)
Records are unchanged: no truth.json, raw.bin, or eval-bound file was edited. A sidecar `DGP_NOTE.json` was added to each of the 5 permuted records (R1c, c901 perm, c902, c903, c904).
Each note gives:
* the DGP: AR(1), rho 0.6 in original column order, recursion as in generate.R;
* S0_original = 1..10 and S0_permuted from perm.json;
* the shuffled-copy covariance, 0.6^|perm[k]−perm[l]|;
* the meaning of truth.json IND/0, with code pointers;
* that dist.* is invalid and was never reported;
* the sha256 of truth.json and perm.json.

Each note's line was appended to its record's SHA256SUMS; no existing line changed. The SHA256SUMS backups are in `_label_fix_backup_20261201/<record>/`. `sha256sum -c` passes in all 8 records. No code change and no commit.
