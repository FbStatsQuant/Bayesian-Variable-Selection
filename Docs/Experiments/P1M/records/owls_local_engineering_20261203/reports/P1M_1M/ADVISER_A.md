# ADVISER_A: engine and process assessment, S1 at p = 1,000,000

Adviser: Fable 5.2, 2026-11-30. Advice only; the lead decides. Everything below comes from reading; nothing was run on NOTS.
Paths: `E/` = `Scripts/SMC_BVS/engine_v4/` at tag `p1m-freeze-F2`; `G/` = `Docs/Experiments/P1M/results/gc1m/`. Numbers marked "est." are my estimates.

## 1. Data path
- **Who reads what.** `setup` reads only `data.bin`. `raw.bin` is read by `prep` alone (`E/src/common/prep.cpp:193-200`): a kind-1 container with section `X_cm` (f64, dims [n, p], column-major) and section `y` (f64, n). `meta` is not read. `prep` drops constant columns and standardises (`prep.cpp:71-98`).
- **Container** (`E/include/v4/format.h`, `E/src/common/format.cpp:56-145`): 128-byte header (magic `SMCBVS4\0`, version 1, kind 1, mode 0, n_sections, file_bytes, table hash, content hash); 128-byte entries (name[48], dtype 1 = f64, ndim, dims[2], offset, length, SHA-256); sections 64-byte aligned, zero-padded; first offset 512 for 3 sections. Content hash = SHA-256 of the header (both hash fields zeroed) plus the table. The reader checks every field and every section hash.
- **Trap A (silent).** `prep` takes n, p from `dims` and never checks length = 8np or the layout. A row-major or transposed write passes all hashes.
- **Trap B (late failure).** `truth.json` is read only by `eval` (`E/src/eval/model.cpp:12-44`). A `spec` key routes the test rows through the engine's own generator (`E/src/eval/dist.cpp:173-181`), which refuses more than 5 truths (`E/src/common/gen.cpp:39`): the fit is paid for, then eval fails.
- **Trap C (ops).** The driver's setup stage calls `gen` itself (`E/tools/slurm/p1m_driver.py:593-603`), and the manifest fill needs a `raw.bin.json` with `"status": "completed"` (`E/tools/slurm/p1m_manifest.py`).
- **Recommend.** (i) Generator writes the three sections as `gen` does (`gen.cpp:183-187`) plus `raw.bin.json`. (ii) `truth.json` = `S0` (1-based), `beta`, `sigma` 1, top-level `"design":"AR"`, `"rho":0.6`, `seed`, `X_sha256`, `y_sha256` (ops tools read these, `G/ops_tools/stop_rules_gc.py:296-299`); **no** `spec`, `params`, `alpha`; generator details under another key. (iii) Data card inside the generation job: `smcbvs4 info raw.bin`, dims, lag-1 column correlation near 0.6, least squares of y on columns 1..10 near beta*, residual variance near 1. (iv) An ops copy of the setup stage without `gen`.

## 2. Score identity (p = 5000)
- **Same model by construction.** Constants and prior are copied from the core (`E/src/common/data.cpp:9-26` = core `cpp/v3_score.h:39-72`); the scorer is the core's bit form (`E/include/v4/score.h` = `v3_score.h:76-246`); `load_data` refuses a `data.bin` whose constants differ (`prep.cpp:122-149`).
- **Engine side.** No score command exists (`E/src/cli/main.cpp`). `eval` scores whatever `S0` names: `model_post(D, S0)` (`E/src/eval/run.cpp:136`), reported as `selection.F_S0`, with `F_hpm` (`E/src/eval/metrics.cpp:57-64`).
- **v3.1.1 side.** `pp <- v3_preprocess(X, y); ctx <- v3_context(pp$X, pp$y, pp$kept); v3_score(ctx, S)$F` (core `v3_preprocess.R:94-131`, `v3_setup.R:7,16`).
- **Recommend.** One small fit, then re-run `eval` alone with several truth files naming different models (S0, S0 minus one, S0 plus a null, a random set). Each run returns the engine's exact score of that model at near-zero cost. Pass if |ΔF| ≤ 1e-8 on every model. Regenerate the same data on Owls and match `X_sha256`/`y_sha256` first.

## 3. Behaviour with 10 adjacent mixed-sign truths
- **Frozen settings at n = 500:** K = 250, block cap min(16, 14) = 14 (`E/src/setup/setup_run.cpp:24-28`, `E/include/v4/setup.h:78`), tau = 0.235 (`setup.h:45`), L = 9, interval cap ≥ 1000 (`E/include/v4/calib_run.h:19-36`). About 2.5M edges against a cap of 64M (est.). **Nothing breaks.**
- **Best case by layout.** Pieces are sorted by lowest index and packed next-fit into blocks of ≤ 14 (`E/src/setup/partition.cpp:219,232-233`). Columns 1..10 therefore very likely share block 1, whose 2^14 models are enumerated exactly. Columns 2 and 5 are marginally invisible (marginal z 0.7 and 1.0 at SNR 3; null maximum 5.3), so the layout does the hard part.
- **Posterior limit (est.).** One extra variable costs 15–18 nats, so it needs z above about 5.7. Weakest truths: z = 15.3, 10.2, 7.6, 5.1 at SNR 3, 2, 1.5, 1. Expect SNR 3 and 2 to pass, 1.5 to pass about 85 % of the time, SNR 1 to fail as class "posterior", not as a search failure.
- **Recommend.** Treat the permuted 1e5 copy as the real search test. `F_S0` must match the unpermuted run to rounding. Report `prov_hpm_phase/mech`, `S0_in_store` (`run.cpp:145-152`) and whether S0 sits in one block. Eval's predictive rows assume AR in index order and are not valid for the permuted copy.

## 4. Resource sizing (n = 500, p = 1e6)
| stage | measured n = 200 / n = 1,000 | request | est. billed core-h |
|---|---|---|---|
| setup | 12.3 / 84.1 core-h; 924 / 6,307 s (TIMEOUT); 13.3 / 18.1 GiB | 48 CPU, 64G, 2:00 | 35 (27–55) |
| calibrate | 16.2 / 17.8 core-h; 48.5 / 58.8 GiB | 96 CPU, 128G, 1:00 | 20 (16–30) |
| islands ×16 | billed 303 / 260; engine 216 / 193; 37.5 / 45.0 GiB | 96 CPU, 80G, 1:00 | 300 (230–420) |
| merge | 13.9 / 26.9 core-h; 1,566 / 3,027 s; 71.7 GiB with cache | 32 CPU, 128G, 1:30 | 20 (14–28) |
| eval | peak 3.5 / 11.0 GiB | 8 CPU, 32G, 1:00 | 1–3 |

Sources: `G/GC_D_READBACK.md:12,135-147`, `G/GC_1M_BLOCK_SUMMARY.md:10-14,30-31`. **Fit total: about 380 billed (range 330–520).** The correlation pass does not scale with threads (`GC_D_READBACK.md:145`); I interpolate about 2,200 s. The driver defaults (setup 1:30, merge 1:00, eval 16G, `p1m_driver.py:115`) are too tight. Unknown: the tempering grid T (20–28 measured) may be longer for this stronger signal; island cost grows with T.

## 5. I/O fix
- **The engine hashes every input on every call** (`E/src/common/provenance.cpp:114-120`, called at `main.cpp:61-65`) and again at load (`E/src/island/island_cmd.cpp:297-301`). "One hash per node" can only mean one ops-level copy and check per node.
- **A path change is accepted.** Identity is the content hash; inputs are found by base name (`E/include/v4/cmd_args.h:50-65`); merge compares island `meta.inputs` by base name and hash (`E/src/merge/*.cpp:455-460`).
- **Staging design.** A per-node lock; the first task copies `data.bin`, `setup.bin`, `calib.bin` (about 23 GB) to one fixed local path, the second task waits. An ops copy of the filled manifest has only the `inputs` keys rewritten. Outputs go straight to scratch.
- **Unknowns.** NOTS local disk is not recorded (`Docs/Experiments/P1M/NOTS_FACTS.md`). `/dev/shm` is charged to job memory (ask 112G). The driver's `TMPDIR` is on scratch (`p1m_driver.py:524`).
- **Gain (est.).** Wait floor about 70 s, mean 286–526 s (`G/OPS_GC.md:87,106`): up to about 90 core-h per fit.
- **Recommend.** `%8` (`island_throttle`, `p1m_driver.py:250,838`) is safe today and is the default. Adopt staging only if the 1e5 rehearsal passes end to end through merge and eval. Keep merge off GPU nodes (`GC_D_READBACK.md` §6b).

## 6. Kill rules, monitoring, scoring
- **Slurm limits do not protect the budget:** 16 × 96 CPU × 2 h = 3,072 core-h, the whole ladder cap.
- **K1** calibrate > 70 core-h or > 45 min. **K2** finished island: `seconds.total` × CPUs / 3600 > 40 core-h (code exists, `stop_rules_gc.py`; H-51, `OPS_GC.md:77`); running island: elapsed > 45 min. **K3** every 5 min, billed so far > 700: cancel. Read T from the calibrate sidecar before releasing islands.
- **Scoring, no engine edit:** `eval.bin.json` `selection.{mpm_eq_S0, hpm_eq_S0, F_S0, F_hpm, F_hpm_minus_F_S0, class}`; pi-hat(S0) = exp(F_S0 − logZ) (`run.cpp:166`), labelled a ratio to an estimate. I/O time = Slurm elapsed − `seconds.total`.

## 7. Top 5 risks at SNR 3
1. **Outside-data contract error** (traps A–C). Mitigation: the rehearsal uses the identical generator and ops path; the data card gates every fit.
2. **Cost overrun** from a longer grid plus I/O wait. Mitigation: the T gate, K2/K3 watcher, island limit 1:00.
3. **Setup or merge timeout** (D's setup hit 1:45). Mitigation: the §4 requests.
4. **Staging untested.** Mitigation: fixed local path, 1e5 end-to-end test, `%8` fallback.
5. **Over-reading a pass.** Block 1 holds all truths. Mitigation: the permuted copy and the §3 fields in the report.

## Verdict
The frozen engine can run this test without edits, and no frozen setting is at risk at n = 500. The danger sits outside the engine: the outside generator's file contract, the ops copy of the setup stage, and budget control, since time limits alone allow a 3,000 core-h fit. With the data card, the T gate, the K2/K3 watcher and `%8` as the default I/O fix, I expect the SNR 3 rung to cost about 380 billed core-h and to pass. I also expect it to be an easy pass, because the unpermuted layout places all ten truths in one exactly enumerated block. The permuted 1e5 rehearsal is the informative search test and should be reported beside the 1M result.
