# P1M_S1 — S1 data, container, scoring and result tools for the p = 1,000,000 test

Code only; no data, outputs or logs are committed. Contract: engine `Scripts/SMC_BVS/engine_v4` at tag `p1m-freeze-F2` (INTERFACES §5.1),
`Experiments/S1S2/harness/generate.R` (unchanged), frozen core `smcbvs_core@7100bb3b` (read-only), `reports/P1M_1M/ADVISER_A.md` §1, §2, §6 and
`ADVISER_B.md` M1, M2, M5. Python scripts run as `python3 -I` (stdlib only); R scripts as `Rscript`; run everything `nice -n 19`, ≤ 4 threads.

| file | job |
|---|---|
| `gen_s1_1m.R` | `gen_data()` of generate.R on one settings row → flat `X.f64`, `y.f64`, `gen.json` |
| `s1_raw_writer.py` | flat files → the engine's `raw.bin` (+ `raw.bin.json`, `truth.json`); self-check; `--permute SEED`; `--delete-flat` |
| `s1_data_card.py` | data card of a `raw.bin`: `info --verify 1`, layout, lag-1 corr ≈ 0.6, OLS on S0, residual variance |
| `s1_data_diag.R` | max null \|z\|, min true \|z\|, β_min ratio — **no core, streams columns, works at p = 10⁶** |
| `s1_score.R` | F of models under the frozen v3.1.1 core (`diag_smcbvs` recipe) — **p ≤ 5000 intended, refuses p > 20000** |
| `s1_truth_variants.py` | truth variants naming other models + the exact eval-only rescoring commands; identity compare |
| `s1_result.py` | engine outputs + truth (+ diag, cost, islands) → `result.json` + `result.md` |
| `tests/` | `run_tests.sh SCRATCH ENGINE` (≈ 70 s, n = 50, p = 200) |

## The p = 10⁶ chain (n = 500; X = 4.0 GB)

```sh
# generation job (≈ 9 GB RAM peak in gen_data; scratch disk ≥ 3 x 4 GB while the writer runs)
Rscript gen_s1_1m.R --out $D --n 500 --p 1000000 --snr 2 --cell 901 --rep 1 --setting-id P1M_S1_c901     # or --from-settings S1_07 --rep 1
python3 -I s1_raw_writer.py --dir $D --out $D/raw.bin --truth $D/truth.json --check-finite 1 [--permute 17] [--delete-flat]
python3 -I s1_data_card.py --raw $D/raw.bin --truth $D/truth.json --engine $BIN --out $D/card.json        # exit 3 if a check fails
Rscript s1_data_diag.R --raw $D/raw.bin --truth $D/truth.json --out $D/diag.json
# engine: prep -> setup -> calibrate -> islands -> merge -> eval (the driver; manifests need raw.bin.json "status": "completed")
# result
python3 -I s1_result.py --make-models --eval eval.bin.json --truth truth.json --out models.json
#   only if MPM != S0 and MPM != HPM:  s1_truth_variants.py make --truth truth.json --out-dir RESCORE --models mpm.json --only MPM --no-default-models --bin $BIN --fit fit.bin --data data.bin
#                                      bash RESCORE/eval_commands.sh
python3 -I s1_result.py --eval eval.bin.json --truth truth.json --fit fit.bin --fit-json fit.bin.json --islands island_*.bin \
        --data-diag diag.json --gen $D/gen.json --cost cost_<run_id>.json [--eval-mpm RESCORE/MPM/eval.bin.json --truth-mpm RESCORE/MPM/truth.json] --out-dir result/
```

## Formats

**`gen.json`** (gen_s1_1m.R): `n, p, rep, setting_id, suite, cell, snr, rho, s0, sigma2, data_seed (= 5e8 + 1e6·suite + 1e3·cell + rep), support` (1-based),
`beta_support` (β is 0 elsewhere; the p-vector is not written), `meta` (generate.R's meta verbatim: `nu_pop, nu_sample, pve_pop, …`),
`data_md5 {value, how, R_version, digest_version}`, `X_sha256, y_sha256` (of the flat files = of the container sections), `settings_row`
(the 14 columns of `settings.tsv`), `files, bytes, layout`. **`X.f64`** = raw little-endian float64, column-major n×p, no header; **`y.f64`** = n doubles.
`data_md5` is `digest::digest(list(X, y), algo="md5")` as `run_one.R:39`; above ~1 GB it is computed by streaming `serialize(list(X, y), version=2)` into
`tail -c +15 | md5sum` (same bytes as digest; R cannot serialise > 2 GB into a raw vector). It depends on the R version (the S1 md5 index is R 4.5.2/NOTS; the
version is recorded); the sha256 of the flat files is the version-independent identity.

**`raw.bin`** = engine container, kind 1, mode 0: `FileHeader` 128 B (`SMCBVS4\0`, version 1, kind 1, mode 0, n_sections 3, file_bytes, table_sha256,
content_sha256 = SHA-256(header with both hashes zeroed ‖ table), reserved) | 3 × `SectionEntry` 128 B (`name[48]`, dtype, ndim, dims[2], offset, length,
sha256, reserved) | sections at 64-byte aligned offsets (first at 512): `X_cm` f64 ndim 2 dims **[n, p]** column-major · `y` f64 ndim 1 dims [n, 0] ·
`meta` json (dtype 9). Written `<out>.tmp.<pid>` → fsync → rename → directory fsync. **Verified identical in layout to the engine's own `gen` output**
(tests/test_writer.py). `meta` = what `gen` writes (kind, mode, inputs, binary, S0, beta, sigma, …) minus `spec`, plus `design, rho, seed, generator_info`;
`binary` is a stub (`external_writer`): prep reads nothing from `meta`. **`raw.bin.json`**: `{"status":"completed","command":"gen","raw_content_sha256",
"X_sha256","y_sha256","truth":{…},"self_check":…}` (what `p1m_manifest.py` requires).

**`truth.json`** (compact, sorted keys): `S0` (1-based, sorted), `beta` (aligned), `sigma` (= 1), top-level `design` `"AR"` and `rho` 0.6, `seed`, `X_sha256`,
`y_sha256`, `raw_content_sha256`, `generator` (string), `generator_info` (setting_id, n, p, snr, rho_generating, nu_pop, nu_sample, data_md5, …).
**No `spec`, `params` or `alpha`** (eval: a `spec` makes it call the engine generator, which refuses > 5 truths; verified: eval runs on this file at 10 truths).
`design "AR"` is exact for S1 (eval's `design_cov` = ρ^|j−k|, the S1 Σ); with no `spec`, eval draws its test rows from the design law (`eval_philox`).
`--permute SEED`: X′[:, k] = X[:, perm[k]]; truth names S0′ = sorted(inv[c]) with β re-aligned; `design "IND"`, `rho 0` (eval's `dist.*` rows assume index-order
covariance and are **not valid** on a permuted copy; `selection.*`, `pip.*`, `evidence.*` are). The permutation lives only in sidecars next to truth.json:
`perm.i32`, `perm_inv.i32` (int32 LE, p entries, 1-based) and `perm.json` (seed, S0_original, S0_permuted, sha256s); truth only carries
`generator_info.permuted {seed, sidecar, S0_original}` (ignored by eval).

**`diag.json`** (s1_data_diag.R): `n, p, S0, sigma, beta_min, beta_min_ratio = min|β_S0| / (σ √(log p / n))`, `max_null_abs_z, max_null_col, top_null[5], max_null_abs_t,
max_null_abs_z_engine, n_null_abs_z_gt{3,4,5}, true_abs_z, min_true_abs_z, min_true_col, degenerate_columns`. Formulas (engine prep standardisation: centre, sample SD with
divisor n−1; max|x| cancels): `z_eng_j = xs_j'ys = (n−1) r_j` (= the `z` section of data.bin; test: equal to 1e-9), **`z_j = z_eng_j / √(n−1) = √(n−1) r_j`** (the reported \|z\|; null ≈ N(0,1)),
`t_j = r_j √((n−2)/(1−r_j²))`.

**`score.json`** (s1_score.R, p ≤ 5000): `scores[{name, model, size, F, log_m, log_prior, Q, note}]` (F null + note when |S| > K or a dropped column), `K, p_kept, yscale2, a0, b0`.
Recipe = `diag_smcbvs`: `v3_preprocess(X, y, dup_components=FALSE)` → `v3_context(…, return_gram=FALSE)` → `v3_score`. The core's context builds a **dense p×p Gram**
(8p² B: 0.2 GB at 5000, 80 GB at 10⁵, 8 TB at 10⁶): the script refuses p > 20000. At 10⁵ and 10⁶ the scores are the engine's (below).

**Eval-only rescoring** (`s1_truth_variants.py`): `smcbvs4 eval --fit fit.bin --data data.bin --truth RESCORE/<name>/truth.json --out RESCORE/<name>/eval.bin --threads T [--n-draws 200 --n-x 100 --n-test 200]`
— explicit form, **no `--manifest`** (the driver's eval manifest pins `truth_sha256`), separate `--out`. `selection.F_S0` of that run = F(model); require `selection.S0_dropped_columns == 0`.
Eval args on the tag: `--fit --data --truth --out` required; `--threads --n-draws --n-x --n-gh --n-test --rel_cut --max_models --law --cost --seed` optional (hyphen = underscore, checked).
Needed for failure_type only when MPM ≠ S0 and MPM ≠ HPM (m1 of ADVISER_B).

**`result.json`** (`p1m.s1.result/1`): `mpm/hpm {set, size, eq_S0, true_found, of_true, false_positives, missed, false_positive_cols}`, `hpm_eq_mpm`, `pi_hat_S0 = exp(F_S0 − logZ)`,
`log_posterior {F_S0, F_HPM, F_MPM, F_S0_minus_F_HPM (= −selection.F_hpm_minus_F_S0), F_S0_minus_F_MPM, source{…}, engine_outcome_class, core_* + engine_vs_core_abs_diff when --score}`,
`failure_type` (`none` if MPM = S0; else `search` if F(S0) > F(MPM) else `statistical`; `other` if the fit did not complete; `unclassified …` when F(MPM) is unavailable),
`pip {true_pip{col:pip}, min_true, max_null, argmax_null, n_null_gt_0.1, n_null_gt_0.5, sum_pip, crosscheck_vs_eval}` (from `fit.bin` `pip_eq` + `orig`; eval's own numbers when no --fit),
`ess {min_ess_over_N, island, stage, N, per_island[]}` (island files' `st_ess`), `flags {E1,E2,E3,low_empirical_ESS,checks_passed_final,local_certified,…}`,
`evidence {logZ, logZ_r, sigma_hat_logZ (= sd of the island log Z), R_eff, Rp, N, tier}`, `sigma_noise_hat_given_MPM` (needs --score), `data {beta_min_ratio, nu_pop, nu_sample, max_null_abs_z, max_null_col, …}`,
`cost`, `timing`, `inputs{sha256}`, `missing[]` (every unavailable source is named).
**Cost input** (`--cost`, = `tools/slurm/p1m_cost.py` `cost_<run_id>.json`): `{"run_id", "billed_core_h", "stages": {"setup"|"calibrate"|"islands"|"merge"|"eval": {"tasks", "wall_s_max", "billed_core_h", "max_rss_bytes", "states": [..], "nodes": [..]}}}`;
billed core-h = CPUTimeRAW/3600; critical-path wall = Σ stage `wall_s_max`. Without `--cost`, `eval.bin.json` `cost.sacct` is used if the eval was run with `--cost`.

## Tests (`tests/run_tests.sh SCRATCH ENGINE`; engine = tag p1m-freeze-F2 built unmodified in `…/tmp/20261130-p1m-s1-build/build`)

(a) `test_gen_equiv.R` — CLI output = `gen_data()` bit for bit (X, y bytes, seed, support, β, σ², ν, md5 = `digest`, streamed md5 = digest, sha256) for an argument-built row and a `--from-settings` row.
(b) `test_writer.py` — engine `info --verify 1` rc 0; `prep` accepts; layout = the engine's own `gen` raw.bin; truth/raw.bin.json contract; the self-check rejects a transposed container and a wrong-size input;
data card passes, and **fails** on a row-major layout; `--permute` and `--delete-flat`. (c) `test_score_identity.R` — `s1_score.R` = direct `v3_score` bit for bit (6 models incl. empty and |S| > K); p > 20000 refused;
`s1_data_diag.R` = `cor()` computed directly (chunked / `--raw`). (d) `test_result.py` (mocked: every failure_type branch, refusals, cost) and `run_tiny_pipeline.sh` (a real fit n = 50, p = 200, R′ = 4,
4 threads, ≈ 1 min: gen → writer → card → diag → prep → setup → calibrate → islands → merge → eval → eval-only re-runs → **engine F = core F, |ΔF| = 0 on 6 models** → result). `measure_mem.R`: peak of `s1_score.R` at small size.

## Not tested at scale / open points
* Nothing here was run at p = 10⁶ (rule: tiny local checks). Untested at scale: the streamed md5 (verified equal to `digest` at small size), the 4 GB read paths of `s1_data_diag.R`, the permuted write (1e6 `pread`s).
* `s1_raw_writer.py` hashes X three times (hash, copy-stream check, full self-check re-read): ~3 × 4 GB reads; `--no-verify-sections` drops the last.
* `prep` still never checks length = 8np or the layout; only our self-check and the data card do. The container's `binary` block in `raw.bin` meta is a stub (not read by any command on the tag).
* No engine edit was needed; nothing in the engine contract blocks an outside generator. Constraints found: truth.json must not contain `spec` (s0 ≤ 5 limit of `gen::spec_from_json`); a permuted copy needs design IND and its `dist.*` rows are invalid.
