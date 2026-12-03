# WRITING_ANSWERS_v2: the 1M SNR 3 fits (1M lead, 2026-12-01). New-run values only; no earlier-fit numbers.
Both fits: n 500, p 10⁶, S1 DGP at SNR 3 (cell 901), engine p1m-freeze-F2 (e993ece2), N 2,500, R′ 16, I_max 0.
**Headline = SHUFFLED fit** (`R = …/records/p1m_s1/L_p1e6_c901_snr3_perm_r01/`); **footnote = index-order fit**
(`I = …/records/p1m_s1/L_p1e6_c901_snr3_r01/`); `…` = `/home/fb31/Bayesian-Variable-Selection/_local/engineering`.
Shuffled = the same dataset (same X/y sha256 32cbf119…/dfe57fb4…) under one fixed column permutation (seed 20261130;
perm.i32 md5 3119381e1d05…), with its own data job and the same clock definition.

| value | SHUFFLED (headline) | index order (footnote) | file |
|---|---|---|---|
| intermediate distributions (T) | 34 | 12 | `island_*.bin.json` "T"; `collect/readout.json` |
| groups (J); partners per column mean / max | 76,534; 4.78 / 10 | 76,567; 4.78 / 10 | `collect/blocks.json` (setup.bin `blk`, `nb_ptr`) |
| groups holding the 10 true predictors | **3** (sizes 13, 12, 13) | 1 (size 13) | `collect/blocks.json` S0_blocks, S0_block_sizes |
| islands at once; partition | 4 (384 CPUs, the long-partition cap per user) on 4 nodes; long | 4; long | `collect/timing.json` islands.peak_* |
| island tasks' queue (inside the array) mean / max | 1,745 s / 3,707 s | 1,248 s / 2,690 s | `collect/timing.json` per_stage.islands |
| single-job stages' queue (Start − Eligible) | 3–31 s each | 2–165 s each | `collect/timing.json` per_stage |
| island array held (submit → release; overlaps setup + calibrate) | 4,266 s | 4,014 s | `collect/timing.json` islands.held_interval_s |
| computing (≥ 1 job running) | 2.94 h (10,585 s) | 2.79 h (10,031 s) | `collect/timing.json` c_running_time_union_s |
| waiting (nothing running) | 0.17 h (606 s) | 0.04 h (129 s) | `collect/timing.json` waiting_s_b_minus_c |
| **end to end (stated length)** | **3.11 h** (11,191 s) | 2.82 h (10,160 s) | `collect/timing.json` b_stated_length_s |
| processor-hours (sacct CPUTimeRAW, all jobs, no extra 2×) | **496.0** | 404.0 | `collect/cost.json` billed_core_h |
| peak island memory (sacct MaxRSS, incl. page cache) | 47.0 GiB | 44.1 GiB | `collect/cost.json` stages.islands.max_rss_bytes |
| true found / false positives / exact (MPM = {1..10}) | 10 / 0 / **yes** | 10 / 0 / yes | `eval.bin.json` selection; `result/` |
| HPM; F(true) vs F(selected) | HPM = MPM = true model; F equal (gap 0) | same | `eval.bin.json` selection.F_S0, F_hpm |
| π(true model): occupancy (≤ deterministic bound); see PIHAT_CHECK.md | 0.250 (≤ 0.335) | 0.250 (≤ 0.335) | `eval.bin.json` evidence.logZ_occ.M1, evidence.logZ_T, selection.F_S0 |
| how the best model was found | sampler (pilot phase, Gibbs flip) | exact table of one group | `eval.bin.json` prov_hpm_phase/mech |
Clock: stated length = data job running (308 s / 192 s) + first chained job's submission → `eval.bin.json` written; held time
counts as waiting only when nothing else runs (the hold overlapped setup and calibrate). Stage running times (min), shuffled:
data 5.1, setup 46.8, calibrate 13.2, islands 76.2, merge 30.4, eval 4.8.
Flags: shuffled fit `low_empirical_ESS` true (one island-stage at 0.24 N in the first stage; recovered; σ̂ 0.043); E1–E3
false in both. Diagnostics (both): β_min ratio 6, ν_pop 6.39, max null marginal |z| 6.95 (column 11 in index order).
Shuffle check at p = 10⁵ (HQ wording): same selected model at the same score (to 1e-13), truths in 4 groups instead of 1,
T 24 vs 7, 42.5 vs 37.3 processor-hours (`records/p1m_s1/R1{b,c}_*/collect/`).
Q14: SNR 1.25 and 0.5 not run; the shuffled 1M SNR 3 fit WAS run (HQ go). Q5–Q7 (manager rulings): stop rule on both
fits; the shuffled fit decides SNR 2 (both exact → SNR 2 goes); SNR 2, 1.5, 1 shuffled only; cap 3,000, ~700 per fit,
"used + 700 ≤ 3,000" before each fit. Draft line "the plan allows up to eight islands at once": in practice 4 ran (long).
