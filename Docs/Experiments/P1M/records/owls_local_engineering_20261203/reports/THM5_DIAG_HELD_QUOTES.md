# THM5-DIAG: cost quotes for the HELD items (for HQ; lead THM5-DIAG, 2026-12-01)

Companion to `reports/THM5_DIAG_E1E2.md`. Request: ENG_REQUEST.md @332d9c82. Nothing below was run.


No re-run, logged run or control was started. The owner decides each one.

**Billing basis.**
- Billed CPU-h = sacct CPU time (AllocCPUS × Elapsed). Physical core-h is half of it.
- Per-island rates are the stored fits' own sacct figures: `records/p1m_s1/<run>/collect/cost.json → stages.islands.billed_core_h / tasks`, with wall times from `elapsed_s_mean` and `wall_s_max`.
- S1/S2 single-island wall times come from the rds: `extra$timings$final_detail`, islands 5–8 (bridge), 9–12 (burn-in) and 13–16 (measured), for island 1.
- The v3 engine is serial, so those times are 1 core.

**Logging overhead.** The logging is not built. Assume ×1.0–×2.0 on the island cost, priced at the upper end below.

**Engineering cost (not CPU).**
- Neither engine has a hook inside a round. `island_run.h` `round()` (l.285) holds the label-major kernel; `island_lm.h` and `island_pm.h` hold the moves.
- So any per-elementary-step log (items 3, 6, 7 and the new round-start state) needs a driver that repeats the round loop outside the frozen engine and calls the engine's own step code. This is the START_MASS §5 pattern: v3 `run_island_s` / `one_round` are public, and v4's equivalents live in `island_run.h`.
- The v4 kernel is multi-threaded and label-major. A logged driver must reproduce its bits, or `init_hash` / `output_hash` will not match.
- Estimate: v3 driver ~1 day; v4 driver ~3–5 days, including a bit-identity test against one stored island.

**Scratch purge.**
- The 1M inputs (data.bin, setup.bin, calib.bin) are on NOTS scratch. They purge on the 14-day clock from about 2026-11-30, so around 2026-12-14.
- Past that date, every 1M re-run first needs datagen + setup + calibrate again. For 903 that is 0.18 + 29.87 + 18.75 = 48.8 billed CPU-h and about 1 h wall (`collect/cost.json`).
- No bridge-end checkpoints are stored: `ls /scratch/fb31/SMC-BVS/runs/p1m_s1/L_p1e6_c903_snr1p5_perm_r01` shows no ckpt files. So a "terminal phase only" run must re-run the bridge.
- v4 final islands do support `ckpt_path` and `stop_after_step` (`include/v4/island/island.h` IslandConfig). One bridge pass with a checkpoint at step T could therefore feed several terminal-phase variants (item 7 at R = 2, 3, 5, and E4(c)).

**Fresh seed (§0).**
- 1M / p1m: the v4 island is bit-reproducible on the stored binary and ISA. Each island file records `init_hash` and `output_hash`; island 1 of 903 = 0x14d06e3f49d54f46 / 0x99253a2b3d34c7e8 (`nots_out/…903…/E2/island_meta.csv` = `island_1.bin.json`).
- A logged driver that reproduces the kernel's bits needs no fresh seed. If it cannot, a fresh seed is acceptable per §0.
- S1/S2: the regenerated data differ from the NOTS data in the last bits (START_MASS §3; R 4.6.0 vs 4.5.2). The stored rds has no `init_hash`, so reproduction can be checked only through log Ẑ_r. Plan on a fresh seed, which §0 allows.

### 6.1 E3: logged re-run, island 1 per dataset (items 1–7)

| dataset | partition (as stored) | billed CPU-h, stored island (rate) | quote incl. logging ×2 | wall per island (stored mean / max) | fresh seed? |
|---|---|---|---|---|---|
| 903 SNR 1.5 shuffled | long, 96 CPU, ~49 GB | 22.75 | ≤ 46 | 853 s / 1073 s | not needed if bit-identical; else acceptable |
| 902 SNR 2 shuffled | long | 20.07 | ≤ 40 | 753 s / 877 s | same |
| 901 SNR 3 shuffled | long | 26.27 | ≤ 53 | 985 s / 1549 s | same |
| 901 SNR 3 index | long | 19.86 | ≤ 40 | 745 s / 2165 s | same |
| 904 SNR 1 shuffled | long | 8.94 | ≤ 18 | 335 s / 421 s | same |
| R1c p = 1e5 shuffled (fallback) | scavenge, 64 CPU | 2.41 | ≤ 5 | 136 s / 215 s | same |
| S1_03 r1, S1_07 r2, S2_070 r1, S2_090 r1 | Owls, 1 core each | 26 s, 1152 s, 137 s, 133 s of island time | ≤ 0.8 core-h for all 4 | ≤ 40 min (S1_07 r2) | fresh seed expected (acceptable) |
| S1_06 r1, S2_089 r1 (failures) | Owls, 1 core | 251 s, 65 s | ≤ 0.2 core-h | ≤ 10 min | same |

- **Total, all of E3 incl. 904 at ×2:** about 197 billed CPU-h on NOTS long, plus about 1 core-h on Owls.
- **Wall:** about 1 h on NOTS if the 5 islands run concurrently, plus queue time. The T-gate and queue waits in `collect/timing.json` run 0.5–1 h.
- **Plus:** the one-time driver work above, and the 48.8 CPU-h per 1M dataset to rebuild inputs if run after the purge.

**Item 7 + the new round-start state (request @332d9c82).** Per particle per round, log:
- the round-start state (the first label's pre-draw state, i.e. the previous round's end);
- the running max of nulls held;
- a "true predictor ever missing" flag.

Logging cost:
- **CPU.** With null counts kept incrementally on each accepted move, the cost is a counter update per accepted move plus a compare per label. That is < 1 % of the scoring work. The round-start snapshot is one copy of each support per round.
- **Memory.** N × (support ≤ K int32 + 2 bytes) ≈ 2,500 × (12 × 4 + 2) ≈ 125 kB per island at the 1M support sizes (mean stored |S| ≈ 12, `mem_plan.k` = 12.36). Negligible next to the ~49 GB island RSS.
- **Storage.** Round-start supports for all T + L + Hm rounds: 2,500 × 42 × ~50 B ≈ 5.3 MB per island (903: T = 29, L = 9, Hm = 4). Flags and max-nulls for the Hm measured rounds: 2,500 × 4 × 2 B = 20 kB per island. For 16 islands, < 100 MB in total.
- If the theorem wants the state before **every** label instead, it costs p + B + 2 labels per particle per round, about 10⁶ × 2,500 × 4 states. That is infeasible to store; only the running max and flag above scale.

### 6.2 E4: controls without the path (unedited engine; one island per control)

- (a) grid (0, 1) with L ← T + L. This can be set through v4 IslandConfig (`grid`, `L` are arguments), with no new engine code.
- (b), (d): all particles start at the start mode / the empty model.
- (c): φ = 1 only, from the LS0 return T*.
- (b)–(d) need initial states, which v4 IslandConfig does not take. They need a driver that calls the island steps on given states. v3 `run_island_s` is public.

| dataset | partition | per control | (a)–(d) | wall per control | fresh seed? |
|---|---|---|---|---|---|
| 903 | long, 96 CPU | ≤ 23 (×1) – 46 (×2 with E3 logging) | 91–182 | ~15 min (853 s mean) | same island seed requested; no reproduction target (trajectory differs by design) |
| S2_090 r1 | Owls, 1 core | 133 s | ~10 core-min | ~5 min | fresh seed acceptable |
| 902 | long | 20–40 | 80–160 | ~13 min | as 903 |
| S1_07 r2 | Owls, 1 core | 1152 s | ~1.3 core-h | ~20 min | as S2_090 |

### 6.3 Addendum B, item 7 for all 16 islands of 903 (cell 903, shuffled)

- **Full re-run.** All 16 islands with the item-7 log (incl. the round-start state): 16 × 22.75 = 364 billed CPU-h at ×1; ≤ 728 at ×2. The stored fit's islands cost 364.03 (`collect/cost.json`).
- **Partition / wall.** NOTS long, 96 CPUs per island. ~15–18 min per island. The stored run took 1 h 12 min from first island start to last island end with ≤ 4 concurrent (`collect/timing.json`).
- **Storage.** < 100 MB (above). **Memory.** As the stored islands (≤ 49.5 GB max RSS).
- **Cheaper variant: none from stored data.** No bridge endpoints are stored, so the bridge must run again. A checkpoint at step T (`stop_after_step`) would let later terminal-phase variants (other R, E4(c)) reuse it. Each such variant costs the burn-in + measured share only. That share is not measured for 1M; the S1/S2 ratio (burn-in + measured) / island was 0.28–0.72 in the rds timings above (S1_07 r2 0.28 … S2_089 r1 0.72).
- **Fresh seed.** Not needed if the driver is bit-identical, since the 16 `init_hash`/`output_hash` pairs are in `island_meta.csv`. Otherwise acceptable per §0.

