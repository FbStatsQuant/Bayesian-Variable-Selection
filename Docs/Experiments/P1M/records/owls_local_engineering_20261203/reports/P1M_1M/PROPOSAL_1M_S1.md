# 1M S1-ladder test design (proposal v3, 2026-11-30; lead, Eng v2). Local; not in git. ≤ 2 pages.
Binding: HQ rulings relayed with the owner's GO (T_go 2026-11-30T21:27:19Z). **Every fit runs on NOTS; Owls only stages,
verifies hashes and holds copies.** Engine frozen: `p1m-freeze-F2` = e993ece2, F2 binary `da0cf85b…` (COPYBIN, never rebuilt).
v2 folds in the Fable adviser's assessment (`ADVISER_A.md`; E = engine_v4 at the tag); v3 its one review (`ADVISER_B.md`, 8/10: M1–M5, m1–m6 all adopted).

## 1. Data (S1 DGP, adapted to n = 500, p = 10⁶)
- **Law (Griffin, Łatuszyński & Steel 2021, Sec 4.1; S1 SPEC §2):** y = Xβ* + e, e ~ N(0, I) (σ² = 1); rows of X iid
  N_p(0, Σ), Σ_jk = 0.6^|j−k|, drawn by x_1 = z_1, x_j = 0.6 x_{j−1} + 0.8 z_j; β* = SNR·√(log p / n)·(2, −3, 2, 2, −3, 3,
  −2, 3, −2, 3, 0, …, 0); S₀ = {1, …, 10}; natural log; raw X, y (the engine's `prep` drops constants and standardises).
- **Generator = the S1 harness, unchanged:** `Experiments/S1S2/harness/generate.R::gen_data()` (bit-identical to the
  authors' `lrrsg()`), on a row n 500, p 10⁶, ρ 0.6, suite 1, beta_type griffin, snr = the rung. A new writer (code on
  exp/P1M, `Experiments/P1M_S1/`) wraps X (f64, column-major, dims [n, p]) and y into the engine's `raw.bin` (kind 1;
  sections `X_cm`, `y`, `meta` as `gen` writes them, E/src/common/gen.cpp:183-187) plus `raw.bin.json` (status completed).
  **`truth.json`:** `S0` (1-based), `beta`, `sigma` 1, `design` "AR", `rho` 0.6, `seed`, `X_sha256`, `y_sha256`; **no `spec` /
  `params` / `alpha` key** (a `spec` key sends eval through the engine's own generator, which refuses > 5 truths:
  E/src/eval/dist.cpp:173-181, gen.cpp:39). Generator details sit under a separate key. Not an engine edit.
- **Data card (gates every fit, in the generation job):** `smcbvs4 info raw.bin --verify 1`; section length = 8np (prep
  trusts the dims: a transposed file passes every hash); lag-1 column correlation ≈ 0.6; OLS of y on columns 1–10 ≈ β*,
  residual variance ≈ 1; max null marginal |z|; X/y hashes copied to Owls; the flat `X.f64` is deleted after the card (m5).
- **Seeds:** S1's formula data_seed = 500,000,000 + 10⁶·suite + 1,000·cell + rep, new cells: SNR 3 → 901, 2 → 902, 1.5 → 903,
  1 → 904 (1.25 → 905, 0.5 → 906; p 10⁵ rehearsal → 907), rep 1; engine seed = data seed.
- **Difficulty, fixed in advance** (√(log p / n) = 0.16623; β*ᵀΣβ* = 25.690·SNR²·0.16623²; weakest-truth z from ADVISER_A §3):

| SNR | 3 | 2 | 1.5 | 1 | (1.25) | (0.5) |
|---|---|---|---|---|---|---|
| \|β\| ∈ | {0.997, 1.496} | {0.665, 0.997} | {0.499, 0.748} | {0.332, 0.499} | {0.416, 0.623} | {0.166, 0.249} |
| ν_pop (PVE) | 6.39 (0.87) | 2.84 (0.74) | 1.60 (0.62) | 0.71 (0.42) | 1.11 (0.53) | 0.18 (0.15) |
| β_min ratio = 2·SNR | 6 | 4 | 3 | 2 | 2.5 | 1 |
| weakest-truth z (est.; an extra variable needs z ≳ 5.7) | 15.3 | 10.2 | 7.6 | 5.1 | — | — |
  Check: the same formula gives S1_07 (n 500, p 5,000, SNR 2) ν_pop 1.750 = S1 SPEC §2. Expected (adviser, est.): SNR 3 and 2
  pass; 1.5 likely; SNR 1 fails as a *statistical* (posterior) failure, not a search failure.

## 2. Order and stop rules (HQ ruling)
- **R0 identity (NOTS):** S1_07 rep 1 (n 500, p 5,000, SNR 2; the real S1 dataset; X/y hashes equal a regeneration on
  Owls and the S1 record's md5) → writer → F2 fit (= R1a). Then re-run **`eval` alone** with truth files naming different
  models (S₀, S₀ − 1 var, S₀ + 1 null, the fit's HPM, 3 random sets): eval reports `selection.F_S0` = the engine's exact
  score of that model (E/src/eval/run.cpp:136). **Eval-only runs use the explicit form, no `--manifest`, a separate `--out`**
  (the driver's eval manifest pins `truth_sha256` and would refuse a new truth file) (M2). Compare with v3.1.1 `v3_score(ctx, S)$F` (S1 harness path, `v3_preprocess`
  → `v3_context`). **Pass: |ΔF| ≤ 1e-8 on every model; else STOP and report.** The core scorer builds a dense p × p Gram
  (core v3_score.h:44: 80 GB at 10⁵, 8 TB at 10⁶), so it is used **only at p = 5,000**; above that every score is the
  engine's own, via eval (M1). R0 carries the equivalence claim.
- **R1 rehearsal fits (F2, NOTS):** (a) S1_07 at p 5,000; (b) an S1-style p = 10⁵ dataset (SNR 2, cell 907); (c) its
  column-permuted copy (fixed recorded permutation). (c) is **the real search test**: unpermuted, columns 1–10 very likely
  land in setup block 1 (≤ 14 columns, 2¹⁴ models enumerated exactly; E/src/setup/partition.cpp:219,232). Pass (c): same
  MPM up to the permutation and F_S0 equal to (b) to rounding. Tool: the writer's `--permute <seed>` (fixed permutation, its
  inverse stored in truth.json). **A "search" failure in (c) (F(S₀) > F(MPM)) → hold and ask HQ before SNR 3** (M5). R1 also tests the ops setup stage without `gen`, the I/O
  route, the watcher, timing capture and the result script. Stages all COMPLETED, no OOM = pass; MPM ≠ S₀ is reported.
- **1M ladder (one seed per rung, serial):** SNR 3 → 2 → 1.5 → 1; 1.25 and 0.5 only if budget remains and HQ agrees.
  Next rung only if the previous ran cleanly = all stages COMPLETED, no kill rule fired, data card passed **AND (from
  SNR 2 on, HQ 2026-12-01) either `checks_passed_final` is true or every failed check is explained in a file like
  LOWESS_CHECK_snr3_shuffled.md (per-stage values; effect on selection, π̂, PIPs; a file per claim), written before the next
  rung is submitted and cited in the rung report**; a clean rung with
  MPM ≠ S₀ (SNR 2 and below) still continues (m2). Before each rung: billed so far + 700 ≤ 3,000 (m3). **SNR 3 fails (crash, kill, or MPM ≠ S₀) → STOP and report.** Re-quote after SNR 3.
- **Read-out caveat (reported with every 1M rung):** S₀ in one exactly enumerated block (yes/no), `prov_hpm_phase/mech`,
  `S0_in_store`. A 1M pass on S1's index order is partly the layout's work; the permuted 10⁵ result is reported beside it.

## 3. Arm, I/O, resources, kill rules (NOTS only)
- **Arm F2 as frozen:** N 2,500, R′ 16, refine_m 1, I_max 0, bounded calibration, class A, sapphirerapids islands.
- **I/O (ops only):** the engine re-hashes every input on every call (E/src/common/provenance.cpp:114-120) but accepts
  relocated inputs (base name + content hash). **Default: the `%8` island throttle** (`island_throttle`, p1m_driver.py).
  Node-local staging (per-node lock, one copy + one ops check per node, ≈ 23 GB, manifest `inputs` rewritten in an ops copy)
  is adopted for the ladder **only if** the 10⁵ rehearsal runs it end to end through merge and eval. Merge off GPU nodes.
- **Stage requests at n = 500** (measured n 200 / 1,000 fits; billed = CPUs × h = 2 × thread-h):

| stage | CPUs / mem / limit | expected | billed core-h (est.) |
|---|---|---|---|
| data gen + card (R + writer) | 4 / 24 G / 1:00 | ≈ 10–15 min | ≈ 1 |
| setup (prep + setup; ops copy, no `gen`) | 48 / 64 G / 2:00 | ≈ 40–60 min (correlation ≈ 2,200 s) | 35 (27–55) |
| calibrate | 96 / 128 G / 1:00 | 12–20 min | 20 (16–30) |
| 16 islands (one array, %8, submitted held) | 96 / 80 G / 0:45 each | 9–14 min each | 300 (230–420) |
| merge + tail + LS0 | 32 / 128 G / 1:30 | 25–50 min | 20 (14–28) |
| eval + post (+ eval-only rescoring of the MPM if ≠ S₀, HPM) | 8 / 32 G / 1:00 | 3–10 min | 1–3 |
| **fit** | | **≈ 2–3 h wall + queue** | **≈ 380 (330–520)** |
- **Budget:** R0 + R1 ≈ 60–110; four rungs ≈ 1,300–2,100; total ≈ 1.4–2.2k **≤ cap 3,000**; worst case with every kill
  line hit 110 + 4 × 700 = 2,910. All stages constrained to Sapphire Rapids CPU nodes (m4). The SNR 3 data job (≈ 1 core-h)
  runs during R1 (m5).
- **Kill rules (watcher every 5 min; Slurm limits alone allow ≈ 3,000 core-h per fit):** K1 calibrate > 70 core-h or > 45 min;
  **T gate:** the island array is submitted **held**; read the frozen grid's T from the calibrate sidecar, predict the fit total
  (islands T-scaled from 16.8 core-h at T 27, plus stages so far and merge/eval); release only if it is ≤ 600 (≈ 32 per
  island), else hold and ask (M3, M4); the 0:45 island limit caps the islands at 1,152 even if the watcher drops; K2 finished island engine `seconds.total` × CPUs / 3,600
  > 40 core-h, running island elapsed > 45 min; **K3 fit billed so far > 700 → cancel the fit** and report.

## 4. Success rule, per-fit result, timing (as S1 + owner)
- **Success = MPM (PIP_eq > 0.5) equals S₀ = {1, …, 10} exactly** (S1 SPEC O9/O10).
- **Per fit:** MPM and HPM (if different) vs S₀; true found of 10, false positives; π̂(S₀) = exp(F_S0 − log Ẑ) (a ratio to an
  estimate); **F(S₀) − F(HPM)** from `eval.bin.json` `selection.{F_S0, F_hpm, F_hpm_minus_F_S0, class}`, MPM rescored by eval-only
  when it differs (m1); min ESS / N (island, stage); E1–E3, low_ESS; billed core-h by stage.
- **S1 diagnostics (SPEC §10):** failure_type (none / search if F(S₀) > F(MPM) / statistical), β_min and ratio, ν_pop,
  ν_sample, PVE, min true PIP, max null PIP and count > 0.1, log Ẑ, σ̂ (sd log Z_r), peak memory; plus max null |z| and the
  §2 read-out caveat fields; at SNR 3 the mean pre-engine wait under %8, used in the re-quote (m6). Eval's predictive rows are not used for the permuted copy (they assume index order).
- **Timing (UTC, `TIMING.md`):** T_go, approval, data generated, first Slurm start (+ queue wait), engine start, engine end,
  selection written; breakdown queue / data gen / I/O (Slurm elapsed − `seconds.total`) / engine / scoring.
- **Wall to the first answer (SNR 3):** R0 + R1 ≈ 3–5 h incl. queue, data ≈ 0.3 h, fit ≈ 2–3 h ⇒ **≈ 6–10 h after
  approval**; later rungs ≈ 2.5–4 h each with queue.

## 5. Staffing, files, later stage
- Sonnet 5.5 builder (generator wrapper, writer, scorer, result script; started, code + tiny Owls checks only), Sonnet 5.5 ops
  (NOTS deploy via the gc1m ops tools, setup stage without `gen`, %8, watcher, collect, hygiene; one ControlMaster stream,
  nice/ionice), Haiku for checks; effort ≤ high. The Fable adviser is reused, not re-spawned.
- Code on exp/P1M only (no data, outputs, logs). Records on Owls `records/p1m_s1/<fit>/` with SHA256SUMS; NOTS data regenerable.
- **Later (context only, separate owner approval):** 2 SNRs × 20 seeds, pre-registered (SNR 2 + the boundary rung found
  here), ≈ 18k core-h only if the I/O fix holds; before it, N 2,500 vs 10⁴ at p 10⁵ on a boundary dataset; consider a
  column-permuted design so the result does not rest on the index layout.

**APPROVED by HQ 2026-11-30T21:47:32Z (v3).** HQ addition: if the permuted 10⁵ rehearsal differs materially from index order
(any S₀ miss, or π̂(S₀) / log-gap clearly worse), run ONE column-permuted 1M SNR 3 fit right after the index-order fit,
inside the 3,000 cap, and report both. Either way the SNR 3 report states whether the 10 truths fell in one exactly
enumerated block.

**HQ queue ruling (2026-11-30, via manager):** rehearsal and 1M jobs use `-p commons,long` + SPR constraint (long QOS ≤ 384 CPUs,
user cap 1,536); own queued jobs may be moved with `scontrol update Partition=commons,long`; scavenge only for R0/R1 with
`--requeue`, never for 1M; no requests to NOTS admins; queue wait and start partition logged per job; if the SNR 3 islands
have not started 6 h after submission, tell the manager with the latest estimates.

**Owner focus for the SNR 3 report = TIME (via manager, 2026-11-30).** Top block, to the manager only: (1) first SNR 3 job
submitted → selection written, split queue vs running, plus the per-stage breakdown; (2) core-h and billed (2×), nodes and
cores (peak concurrent and per stage); (3) OWNER-ONLY: the same for the 7 earlier F2 1M fits (n 200 / 1,000) and the main
reason for any difference; if SNR 3 matches them, say so plainly. Writing gets only its own answers.

**HQ ruling after the rehearsal (via manager):** the index-order SNR 3 fit stands; R1c "not triggered" accepted. Brief and
Writing must say shuffling was checked at p = 10⁵: same selected model at the same score (to 1e-13), truths in 4 groups
instead of 1, T 24 vs 7, 42.5 vs 37.3 core-h. HQ may still call the T difference material; then ONE go to queue the
shuffled 1M SNR 3 fit after the index-order one, which becomes the headline (index-order a footnote). Nothing extra until then.

**HQ GO: shuffled 1M SNR 3 fit (via manager).** Queued right after the index-order SNR 3 fit (serial); same SNR 3 data,
columns permuted as R1c (seed 20261130; perm md5/sha256 recorded). The shuffled fit is the HEADLINE: the stated length of a
1M fit, the owner time block, the brief, and the 1M values sent to Writing (labelled SNR 3) come from it; index-order values
are a footnote. Same timing definitions for both; cap 3,000 and kill ~700 unchanged; 6-h island-start alert per fit.

**Manager rulings on Writing Q5–Q7 (2026-11-30; HQ may override):** Q5: the stop rule applies to BOTH SNR 3 fits; the
SHUFFLED fit decides SNR 2 (MPM exact → SNR 2 under the usual gates); if the two fits disagree on exactness → stop and report
before SNR 2. Q6: SNR 2, 1.5 and 1 run in SHUFFLED order only, one fit per rung, same method and seed 20261130; no
index-order fits below SNR 3. Q7: unchanged: 3,000 billed total, ~700 per fit, "used + 700 ≤ 3,000" before each new fit.
