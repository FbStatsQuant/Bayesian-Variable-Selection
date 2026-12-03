# 1M SNR 3 report (lead, 2026-12-01; local, not in git). n 500, p 10⁶, S1 DGP, SNR 3, seed cell 901, engine F2 (e993ece2)
Records: `_local/engineering/records/p1m_s1/{L_p1e6_c901_snr3_perm_r01, L_p1e6_c901_snr3_r01}/` (SHA256SUMS verified):
`collect/{timing,cost,blocks,readout}.json`, `eval.bin.json`, `result/`. Timing log: `reports/P1M_1M/TIMING.md`.
Headline = the SHUFFLED fit (HQ); index order = footnote.

## A. OWNER TIME BLOCK (manager only)
**1. Time, submit → selected model written** (stated length = data job running + first chained submit → eval.bin.json):

| | shuffled (headline) | index order (footnote) |
|---|---|---|
| stated length | **3.11 h** (11,191 s) | 2.82 h (10,160 s) |
| of which ≥ 1 job running | 2.94 h (10,585 s) | 2.79 h (10,031 s) |
| of which nothing running (waiting) | 0.17 h (606 s: my T-gate review before release) | 0.04 h (129 s) |
| literal (first job submitted → selection) | 5.85 h (data job ran early, then waited for the index-order fit: serial rule) | 3.95 h (same reason) |
| per stage running (min): data / setup / calibrate / islands / merge / eval | 5.1 / 46.8 / 13.2 / 76.2 / 30.4 / 4.8 | 3.2 / 49.5 / 14.5 / 53.8 / 42.4 / 3.7 |
| Slurm queue (Start − Eligible), single-job stages | 3–31 s each | 2–165 s each |
| island array: held (submit → T-gate release; overlaps setup+calibrate) | 4,266 s | 4,014 s |
| island tasks' queue inside the array (4-wide QOS on long) | mean 1,745 s, max 3,707 s | mean 1,248 s, max 2,690 s |
All on partition long (commons estimates were ~1 day later). Islands: mean engine 746 s / 497 s, mean pre-engine input wait 240 s / 248 s.

**2. Core-hours, nodes, cores** (billed = sacct CPUTimeRAW = CPU threads × h; physical-core-h = billed / 2):

| | shuffled | index order |
|---|---|---|
| billed CPU-h (all jobs) | **496.0** | 404.0 |
| physical core-h | 248.0 | 202.0 |
| per stage billed: data / setup / calibrate / islands / merge / eval | 0.3 / 37.4 / 21.1 / 420.3 / 16.2 / 0.6 | 0.2 / 39.6 / 23.3 / 317.8 / 22.6 / 0.5 |
| CPUs × nodes per stage | 4×1 / 48×1 / 96×1 / 16 tasks × 96 on 7 nodes / 32×1 / 8×1 | same; islands on 6 nodes |
| peak concurrent | 4 islands = 384 CPUs on 4 nodes (long QOS cap) | same |
| peak memory (sacct MaxRSS, GiB, incl. page cache) | data 11.9, setup 26.1, calibrate 54.1, island 47.0, merge 87.2, eval 9.8 | 11.9 / 26.1 / 57.3 / 44.1 / 87.4 / 9.7 |

**3. OWNER-ONLY comparison with the earlier 1M fits** (GC_1M_BLOCK_SUMMARY.md: 6 F2 fits + the 11-17 fit, p 10⁶, S₀ = 5):
earlier billed 345.6–482.4 (n 200), 389.3 (n 1,000); wall 79–210 min (first stage start → eval end, incl. inter-stage queue).
Now: index order 404.0 / 169 min, shuffled 496.0 / 187 min. **Index order matches the earlier fits; the shuffled fit is ≈ 3 %
above the earlier highest cost and inside the earlier wall range. Stated length of a 1M fit (n 500): ≈ 3 h, ≈ 500 billed CPU-h.**
Main reasons for the differences: (i) islands ran only **4 at a time** (long QOS 384 CPUs; earlier fits ran 16 at once): the
island phase took 54–76 min instead of ~10–25; on commons at 8-wide it would roughly halve (≈ −35 min). (ii) shuffled
T 34 vs 12 (index) and 20–28 (earlier): +32 % island cost. (iii) setup scales with n: 47–50 min, 37–40 CPU-h at n 500
(earlier ~15–19 min at n 200, 105 min at n 1,000). (iv) input wait per island ~240 s, as before (no I/O fix needed at 4-wide).
(v) Slurm queue for single-job stages was seconds, despite multi-day test-only estimates.

## B. Per-fit result (S₀ = {1..10}; shuffled positions mapped back)
| | shuffled | index order |
|---|---|---|
| MPM / HPM | = S₀ / = S₀ (**exact**) | = S₀ / = S₀ (exact) |
| true found / false positives | 10 / 0 | 10 / 0 |
| π(S₀) occupancy (≤ deterministic bound) | 0.250 (≤ 0.335) | 0.250 (≤ 0.335) |
| F(S₀) − F(HPM) | 0 (F_S0 −358.37681894697533) | 0 (−358.37681894697647; equal to 1e-12) |
| min true PIP / max null PIP (count > 0.1) | 1.0 / 0.222 (2) | 1.0 / 0.221 (2) |
| min ESS/N (island, stage) | **0.241 (16, 1) → low_ESS TRUE** | 0.821 (15, 3) |
| E1/E2/E3; σ̂ (sd log Z_r) | false; 0.043 | false; 0.021 |
| T; groups J; partners mean/max | 34; 76,534; 4.78/10 | 12; 76,567; 4.78/10 |
| S₀ in setup groups | **3 groups (13, 12, 13): not one enumerated block** | 1 group (13): enumeration did it |
| HPM provenance | pilot, Gibbs flip (found by search) | table (enumeration) |
| failure_type; outcome | none; correct | none; correct |
Data: β_min ratio 6; ν_pop 6.39; max null marginal |z| 6.95 (col 11), min true marginal |z| 0.18 (truths 2, 5 marginally
invisible). low_ESS (shuffled) = island 16, stage 1 only (φ 0 → 0.042) at 0.24 N; stages 2–34 at 0.80–1.00 N, like the
other islands (full st_ess read from island_16.bin: LOWESS_CHECK_snr3_shuffled.md); so checks_passed_final = false
(merge.h:487). Not part of the clean rule (all stages COMPLETED, no kill, card PASS: met by both). Effect: MPM cannot change
(any PIP moves ≤ 0.067 without island 16); log Ẑ −0.004 and π̂(S₀) 0.250 → 0.251 without island 16.

## C. Budget and re-quote
Used ≈ 990 billed of 3,000 (rehearsal ≈ 87, index 404, shuffled 496, data jobs). The two fits agree (both exact) → SNR 2 goes
ahead per the rulings (shuffled only, seed 20261130). Re-quote per remaining rung (shuffled): **450–600 billed, ≈ 3–3.5 h** on
long 4-wide (≈ 2.5 h if commons 8-wide is earlier); T may rise at lower SNR; the split T gate (≤ 600) decides before the islands.
Ladder 2 → 1.5 → 1: ≈ 990 + 3 × (450–600) = 2,340–2,790 ≤ 3,000; the "used + 700 ≤ 3,000" check holds for SNR 1 only if
SNR 2 + 1.5 together stay ≤ ~1,310. If not, SNR 1 needs HQ.
