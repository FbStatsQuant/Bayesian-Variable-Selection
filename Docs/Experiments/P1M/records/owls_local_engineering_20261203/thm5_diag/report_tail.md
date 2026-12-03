
## 3. E2: what is stored, per dataset (no run)

The full inventory, with a file+field for every value, is `TD/E2/INVENTORY.md`, written by a worker of this lead; per-dataset JSON is in `TD/E2/<ds>/`. The lead added the binary reads on NOTS: the 1M LS0 path from fit.bin (§2.1, `E1/<ds>/ls0_path.csv`) and Table 3.

| item | S1/S2 (20 rds) | 1M/p1m (8 records) |
|---|---|---|
| (a) LS0 summary | **Not stored**: only the flags `ls0_improved` / `ls0_hpm_changed` / `ls0_local_limit`, all FALSE. Recomputed with the engine's own local_search (deterministic; §2, `ls0_path.csv`). | Stored: `eval.bin.json fit.meta.ls0`. The **path is stored in fit.bin** (`ls0_path_*`, `ls0_centre`, `ls0_returned`), read here; its F equals the stored path F exactly. |
| (b) best-model provenance | **Not stored** (no phase / stage / φ / mechanism) | Stored: `selection.prov_hpm_ev`. 903: pilot, island 0, stage 9, φ 0.818, gibbs_flip. 902: final bridge, island 1, stage 6, φ 0.243. 901_perm: pilot, φ 0.111. R1c: final bridge, φ 0.108. 901_idx, R1a, R1b(\*), 904: table / start mode (see INVENTORY) |
| (c) per-island, per-round PIP; per-island MPM | **Not stored** (only the merged `pip`, `extra$pip_list` and per-island log Z) | **Stored in island_\*.bin** (`pip_r`, `rb_round` = Hm × p), read here: Table 3. CSVs: `nots_out/<run>/E2/pip_by_island_round.csv` (the 10 truths, the 20 nulls with the largest mean island PIP, and each island's top null, for 16 islands × 4 measured rounds) and `island_meta.csv` (per-island MPM, HPM, min true PIP, max null PIP, init/output hash) |
| (d) stage_table | Stored and written verbatim: `E2/<ds>/stage_table.csv`. It covers the pilot, diag and final bridge, **not** burn-in or measured rounds | none in JSON (island bins hold `st_phi`, `st_ess`; not exported) |

(\*) R1b: final bridge, island 11, stage 6, φ 0.909 (INVENTORY Table B).

**From Table 3.**
- **Island agreement.** In every 1M/p1m success, all 16 islands have MPM = HPM = S₀.
- **Round-to-round stability.** The weakest truth's per-round PIP spans ≤ 0.001 across 16 islands × 4 rounds. On 903 that truth is 913185, at 0.9964–0.9974.
- **Tracked nulls.** Their per-round PIP stays ≤ 0.31.
- **904.** 0/16 islands have MPM = S₀. Every round gives truth 913185 PIP 0.0000.
- **Consistency.** Σ_h rb_round[h]/(N·Hm) reproduces the stored pip_r to ≤ 2.2e−16 on every island.
- **Hashes.** The island init_hash values equal the stored `island_r.bin.json` values (e.g. 903 island 1: 0x14d06e3f49d54f46).

## 4. Addenda parts that need no re-run: status

| addendum item | status |
|---|---|
| A, E1 item 5 (pairs) | **delivered**, §2.3 and `pair_interactions.csv` |
| B, E1 item 6 (odds) | **delivered**, §2.3 and `addition_odds.csv` / `deletion_odds.csv` |
| A, E3 item 6 (visit flags) | needs a run: **held** (§6) |
| B, E3 item 7, incl. the round-start state added @332d9c82 | needs a run: **held** (§6) |

What the stored files give towards item 7 is only the round-end PIPs above. No stored file holds a within-round or round-start particle state (`E2/INVENTORY.md` "Not stored").

## 5. Self-check (one independent route, plus free consistency checks)

- **Independent route.** `TD/selfcheck/selfcheck_numpy.py` (sha256 7ebe4495…) computes F from the target definition with numpy/LAPACK: full slogdet and solve, no engine code, no rank-one update. Input is the standardised X, y of S2_090 rep 1, exported by the E1 driver.
  - Command: `python3 selfcheck/selfcheck_numpy.py <X.bin> <y.bin> 100 1000 E1/S2_090_rep1 selfcheck/selfcheck_S2_090_rep1.json`
  - Output: `TD/selfcheck/selfcheck_S2_090_rep1.json`.

| quantity | result |
|---|---|
| 1024 lattice F | max |Δ| 5.0e−10 |
| top-20 null lists by Δ₁ at S₀, ∅, masks 341 and 682 | identical; max |Δ₁ diff| 6.7e−12 |
| log Σ addition odds at S₀ (0.262044363049) and at S₀∪{800} | |Δ| ≤ 1.6e−12 |
| S₀ truth deletion odds | 4.6e−11 |
| top-10 |I| pairs | 6.0e−12 |
| F(S₀) numpy | −116.43269010000694 (engine −116.4326901) |

- **Free checks.**
  - **Cross-engine.** R1a (v4 on the stored NOTS data) and S1_07 rep 1 (v3 on data regenerated on Owls) are the same dataset. Their 1024 lattice F agree exactly at 12 significant digits.
  - **Column-permutation invariance.** 901_perm vs 901_idx and R1c vs R1b: the sorted lattice F agree exactly, as do all S₀-side quantities in Table 2.
  - **Rank-one sweep vs engine.** ≤ 1.8e−12 (`fast_vs_engine.csv`).

## 7. Provenance

**Drivers (TD/drv, gitignored, uncommitted; sha256 prefixes).**

| file | sha256 | role |
|---|---|---|
| `thm5_scan_core.h` | 60bd74af… | engine-agnostic scan |
| `thm5_e1_v4.cpp` | 7fc124b2… | links e993ece2 `v4_bit` |
| `thm5_islands_v4.cpp` | eeca7df2… | island reads |
| `thm5_e1_v3.cpp` | a0e53ada… | `#include`s the frozen v3_core.cpp verbatim |
| `thm5_e1_v3.R` | b638313f… | |
| `CMakeLists.txt` | e4ac2a5a… | |
| `aggregate_e1.py` | c4ec3c74… | |
| `tables_md.py` | — | |
| `run_v3_all.sh` | 7a28aea2… | |
| `nots_job/thm5_e1_1m.sbatch` | fca11583… | |

- Binaries built on NOTS: `thm5_e1_v4` c30440fd…, `thm5_islands_v4` 1dcc6731… (GCC 14.3.0, `-O2 -fno-math-errno -ffp-contract=off -march=x86-64-v2`, OpenMP).
- The v3 module was compiled with the frozen Makevars.v3 flags plus `-fopenmp`.

**Runs.**
- **S1/S2.** Owls, nice 19, `./run_v3_all.sh` (2 processes × 4 threads); logs in `E1/<ds>.log`. Wall ≤ 23 s per dataset; max RSS 0.8 GB.
- **1M/p1m.** NOTS job **3023496**: commons, 16 CPUs, 110 G requested, node bb6u13g1, 2026-12-01 20:25:38–20:59:35 UTC.
  - Wall 33 min 58 s; sacct CPUTimeRAW 32,608 s = **9.06 billed CPU-h** (4.53 physical core-h); MaxRSS 80.6 GB; COMPLETED.
  - Per dataset (`nots_out/thm5_e1_1m_3023496.out`): E1 316 / 350 / 383 / 363 / 361 s for 903 / 902 / 901_perm / 901_idx / 904; 36 / 39 / 14 s for R1c / R1b / R1a. Island reads ≤ 29 s.
  - Outputs on NOTS: `/scratch/fb31/SMC-BVS/thm5_diag/out/`, copied to `TD/nots_out/`. Nothing on the run dirs was written.
- **E2 worker.** `TD/E2/_scripts/`, R and python on Owls, read-only; run order in INVENTORY.md.
- **Children.** 1 worker (Sonnet 5.5, E2 inventory), settled.
- **Git.** Nothing committed; no data in git.

## 8. Three-line summary (for Theory and HQ)

1. **E1 (28 datasets, engine-scored; independent numpy check ≤ 5e−10).** In every success but three (S2_030 r2, S2_070 r1, S2_090 r2), S₀ is reachable from start-mode∩S₀ by a strictly increasing truth-only cascade at φ = 1. On the truth lattice, lowering φ never opens a door: it only closes them (903 at φ ≤ 0.5). At S₀ every MPM = S₀ dataset has best null Δ₁ ≤ −0.90, log Σ addition odds −0.73 to 0.51 (S1/S2 successes and 1M ≤ 0.41), and no null pair above S₀.
2. **903's trap is a swap artefact of steepest ascent, not a lattice wall.** LS0 swaps −651375 +74225 (+15.3) and stops at T* ⊂ S₀ (5 truths, −15.17). There every truth addition is closed at every φ; the only truth-directed door at φ < 1 is the swap 558280 → 451914 (Δ₁ −3.27, Δ₀ +7.45; open for φ < 0.695). The best tested two-move is −0.30. S1_07 r2 and S2_030 r2 show two-move traps (+20.15, +7.12).
3. **E2.** The 1M LS0 path and per-island / per-round PIPs are stored in the .bin files, read here: all 16 islands have MPM = S₀ on every 1M success, and per-round truth PIPs are stable to ≤ 0.001. S1/S2 store neither LS0 nor provenance nor per-island PIP. E3, E4 and the 903 16-island item 7 are held, quoted in §6.
