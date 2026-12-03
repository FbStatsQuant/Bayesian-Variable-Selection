# THM5-DIAG: E1 static scan, E2 stored inventory, no-rerun addenda; held items listed (lead THM5-DIAG, 2026-12-01)

**Request.** `origin/dept/theory-thm5:Theory_work/Dept/thm5/ENG_REQUEST.md`, read at b16f41ad and updated at 332d9c82 (item 7: round-start state).

**HQ scope.**
- GO, all delivered here: E1, E2, and the no-rerun parts of Addenda A and B: A item 5 (pairs), B item 6 (odds), and the E2 island reads.
- HOLD, not run (§6): E3, E4, and Addendum B item 7 on the 16 islands of 903.

**Engines (frozen, unedited).**
- S1/S2: v3.1.1 = ext/smcbvs_core@7100bb3b (tag method-v3.1.1-listpip), the START_MASS verified export `start_mass/src_7100bb3b`.
- 1M/p1m: p1m-freeze-F2 = e993ece2 `engine_v4`. The export is `start_mass/src_e993ece2`. Its tree hash on NOTS equals the Owls copy (`find … | sha256sum` = 5504165e… on both).
- Every scanner is a driver outside the engine, as in START_MASS §5:
  - log m(S) comes from the engine scorer (`v3::Scorer::score` / `v4::BitScorer::score`);
  - F = log ϖ(|S|) + log m; lg0 = `Start::log_gamma0`, i.e. log ϖ + comp;
  - the Gram entries, start-law tables and neighbour graph are the engine's;
  - LS0 for S1/S2 is the engine's own `Engine::local_search` from `start_mode(st, 1e6, tie_dp)`, with cap ell + |mode|;
  - the 1M LS0 archive is read from the stored `fit.bin` sections `ls0_centre`, `ls0_path_*` and `ls0_returned` (section SHA-256 verified).

**Data.**
- 1M/p1m: the stored NOTS `data.bin`, `setup.bin`, `fit.bin` and `island_*.bin` under `/scratch/fb31/SMC-BVS/runs/p1m_s1/<run>/`, read only. Content hashes are in `E1/<ds>/inputs.json`.
- S1/S2: regenerated as START_MASS §3. F(S₀) and F(HPM) re-scored by the engine equal the NOTS rds to ≤ 4.5e−13 for all 20 (`E1/<ds>/inputs.json → data_check`).
- The 1M S1 design is AR(1), ρ = 0.6. The `truth.json` top-level label was not used.

**Notation (as the request).**
- Δ₁ = F(S∪j) − F(S∖j) and Δ₀ = lg0(S∪j) − lg0(S∖j), always written in the "with minus without" direction, also for deletions.
- The Gibbs log-odds at φ is (1−φ)Δ₀ + φΔ₁. Natural logs throughout.

**Where everything is.**
- `TD` = `/home/fb31/Bayesian-Variable-Selection/_local/engineering/thm5_diag` (gitignored).
- `TD/E1/<ds>/`: one directory per dataset (28) with the CSVs listed in §1, plus `summary.json` and `inputs.json`.
- `TD/E1/E1_SUMMARY.csv`: one row per dataset.
- `TD/E2/`: the stored-record inventory (`E2/INVENTORY.md`, per-dataset JSON with file+field for each value).
- `TD/nots_out/<run>/E2/`: the island_*.bin reads.
- Dataset ids: `903_perm` = L_p1e6_c903_snr1p5_perm_r01, `902_perm` = …c902_snr2_perm, `901_perm` / `901_idx` = …c901_snr3_perm / …c901_snr3 (index order), `904_perm` = …c904_snr1_perm, `R1c` / `R1b` / `R1a` = p = 1e5 shuffled / index / p = 5000, and `S1_xx_repr`, `S2_xxx_repr`.

## 0. Three-line summary (for Theory and HQ)

See §8. That section and this report go to the manager for routing.

## 1. E1: what was computed (per dataset; every CSV has a header)

| file | request item | content |
|---|---|---|
| `lattice.csv` | 1 | all 2^s₀ subsets A ⊆ S₀ (mask, members, |A|, miss, F, lg0) |
| `lattice_moves.csv` | 2 | for every A and every truth j: add / del, Δ₁, Δ₀ |
| `null_top.csv`, `null_summary.csv` | 3 | for every base, the top 20 nulls by Δ₁ and the top 20 by Δ₀, all engine-scored. Ties in Δ₀ are broken by Δ₁, and the tie count at rank 20 is given. The summary has the best null vs the best missing truth, #nulls with Δ₁ > 0, and log Σ_k e^{Δ₁(k)} over all nulls. Bases: all 1024 lattice subsets (1M included: the light fallback of the request was not needed), the start mode, every LS0 path model, and mode∩S₀. |
| `superset_deletions.csv` | 4 | at S₀ and at S₀∪{k}, k in the top 20 by Δ₁ ∪ top 20 by Δ₀ at S₀: Δ₁ and Δ₀ for deleting each member |
| `ls0_path.csv`, `path_moves.csv` | "also" | start mode and LS0 path (centre, each move with type and variables, returned), engine F vs stored F, items 1–3 on each |
| `trap_single_moves.csv`, `trap_two_moves.csv`, `trap_summary.csv` | "also" (T*) | at the LS0 return: every single flip and swap with Δ₁ ≥ −10, all engine-scored, plus every truth-directed move. Then a restricted two-move search: every compatible pair of moves from that list (≤ 3000 by Δ₁, plus truth-directed), engine-scored, top 200 kept. Done for every dataset; 903 is the case asked for. |
| `pair_interactions.csv` | A5 | at S₀: the top 200 nulls by Δ₁; all pairs within them and with their neighbour-graph neighbours N(k) (engine B). Columns: I(k,l), Δ₁(k), Δ₁(l), F(S₀∪{k,l}) − F(S₀), l ∈ N(k), k ∈ N(l). Also the 20 largest |I| pairs re-based on S₀∪{m} for the top 5 single nulls m. |
| `addition_odds.csv`, `deletion_odds.csv` | B6 | at S₀ and at S₀∪{k} (top 20 by Δ₁): log Σ_{k∉A} e^{F(A∪k)−F(A)} over **all** non-members (p − |A| terms), the max term (engine) and its variable, and e^{F(A∖j)−F(A)} for every member |
| `fast_vs_engine.csv` | check | see "Numerics" |

**Numerics.**
- Values in the lists are engine scores.
- Two kinds of value use a bordered-Cholesky update of the same target formula, run on the engine's Gram entries (`thm5_scan_core.h` `sweep_add`): the rankings over all p nulls, and the sums over all p nulls (`*_fast` columns, `lse_*`, `log_sum_add_odds_fast`).
- Every ranked candidate was re-scored by the engine. Fast vs engine, max |Δ| over all re-scored candidates: ≤ 4.6e−13 on every dataset (`fast_vs_engine.csv`, n = 30k–64k per dataset).
- Engine F along the LS0 path vs the stored F: |Δ| = 0 on every dataset (`ls0_path.csv`). For 1M, "stored" means `fit.bin ls0_path_F`; for S1/S2 it means the engine's own local_search on the same data.

**Self-check (independent, §5).** numpy/LAPACK on the full matrices, written from the target definition with no engine code, on S2_090 rep 1:
- the 1024 lattice F: max |Δ| 5.0e−10 (CSV print precision, 12 significant digits);
- the top-20 null lists at 4 bases: identical, max |Δ₁ diff| 6.7e−12;
- log Σ addition odds at S₀ and S₀∪{800}: |Δ| ≤ 1.6e−12;
- truth deletion odds: 4.6e−11;
- the top 10 |I| pairs: 6.0e−12.

A second check comes free from the data: 901_perm and 901_idx are the same data with permuted columns. Every posterior-side quantity matches to ≤ 1e−12: lattice F, addition and deletion odds, pair I. The start-law quantities differ, as START_MASS found.

**Cost of E1.**
- S1/S2: Owls, nice 19, 2 × 4 threads, ≤ 23 s per dataset.
- 1M/p1m: NOTS job 3023496, commons, 16 CPUs, 110 G, sapphirerapids node. Per dataset ≈ 6 min (load 56 s + setup read ≈ 175 s + scan); wall and billing in §7.

## 2. E1 results (facts; every number is in the named CSV or summary.json)

The tables are in §2.4, generated by `drv/tables_md.py` from `E1/<ds>/summary.json` (built by `drv/aggregate_e1.py`) and `nots_out/<run>/E2/island_meta.csv`.

**Column definitions.**
- **Reachable at φ.** From A = start mode ∩ S₀, S₀ can be reached by adding truths one at a time with (1−φ)Δ₀ + φΔ₁ > 0 at every step. Source: `lattice_moves.csv`.
- **Dead end at φ.** A lattice A ≠ S₀ where every missing-truth addition has a blend ≤ 0.

### 2.1 H-C (cascade on the truth lattice)

**Successes where S₀ is reachable.** In every success except three, S₀ is reachable from mode∩S₀ at φ = 1 by a strictly increasing truth-only cascade. A success here means the record's MPM = S₀: 901_perm/idx, 902, 903, R1a/b/c, S1_03, S1_04, S1_07, S2_030 r2, S2_070 r1, S2_090 r1–2. The three exceptions are S2_030 r2, S2_070 r1 and S2_090 r2 (Table 1). The greedy truth cascade (best truth each step) reaches S₀ in the same cases. Its margin over the best null addition is ≥ 6.67 on 903, ≥ 19.9 on 902 and ≥ 107 on 901_perm (`summary.json → greedy_*`).

**903.**
- The start mode {556646, 651375, 656951, 881293} holds 4 truths and no null (`ls0_path.csv`).
- The truth cascade from it is +544066, +74225, +451914, +603009, +558280, +913185, with Δ₁ = 3.74, 6.70, 3.06, 6.05, 6.97, 5.55 (all > 0).
- Steepest ascent (LS0) does not take that path. Its first move is the swap −651375 +74225 (Δ₁ = +15.32, larger than the best single addition +3.74). Its second move is +558280 (Δ₁ = +1.58).
- It stops at T* = {74225, 556646, 558280, 656951, 881293}, which is a **subset of S₀** (miss 5, add 0, F(T*) − F(S₀) = −15.17).
- T* is a φ = 1 lattice dead end: every missing-truth addition has Δ₁ < 0, the best being +451914 with Δ₁ = −1.07 and Δ₀ = −7.49. Re-adding the swapped-out 651375 costs Δ₁ = −13.82 (`path_moves.csv`, base ls0_1).
- So the trap comes from the swap, not from the lattice. The lattice path from the start mode is monotone.
- The engine F along the LS0 path equals `fit.bin ls0_path_F` exactly (|Δ| = 0).

**Other LS0 returns below F(S₀) on records that succeeded.**

| dataset | LS0 return − F(S₀) | LS0 return | best single move | best two-move (`trap_two_moves.csv`) |
|---|---|---|---|---|
| S1_07 r2 | −34.49 | miss 3, add 0 | −0.29 | +7, +8 together: **+20.15** |
| S2_030 r2 | −7.12 | miss 2, add 0 | — | +1000, +1: **+7.12**, reaches S₀ |
| S2_070 r1 | −11.77 | miss 6, add 1 | — | −1.91 |
| S2_090 r2 | −24.76 | the empty model; 0 moves | −2.30 | −1.03 |
| S2_070 r2 (HPM = S₀ + 1 null) | −21.52 | miss 6 | — | — |

- S1_07 r2 and S2_030 r2 are two-move traps: two truths that only help together.
- In S2_090 r2 the start mode is the empty model and LS0 makes 0 moves. S₀ is 24.76 above it with no improving single or tested two-move.

**Failures (MPM ≠ S₀) are statistical.** In S1_02, S1_06, S2_089, S2_120, S2_030 r1 and 904, the lattice argmax is not S₀. Except in S2_030 r1:
- 75–284 lattice states are φ = 1 dead ends;
- at S₀ at least one truth deletion is favoured (max truth-deletion log-odds +0.37 to +8.44, Table 2).

S2_030 r1 (s₀ = 5) has 5 dead ends and max deletion log-odds −3.35. There, the HPM is a smaller model 1.78 above F(S₀). This agrees with START_MASS §4.

### 2.2 H-P (path blending) on the static data

**Truth additions with Δ₁ < 0 < Δ₀** (open at small φ, closed at φ = 1): 0 to 757 per dataset (Table 1). Their largest crossover φ* = Δ₀/(Δ₀ − Δ₁) is ≥ 0.97 wherever any exist (`summary.json → truth_adds_dF1_neg_dF0_pos_max_phi_star`).

**No lattice door opens at φ < 1.** On the truth lattice, lowering φ never makes S₀ reachable when it is not reachable at φ = 1 (Table 1, the four reachability columns, all 28 datasets). Lowering φ removes reachability in:
- S2_090 r1 (no already at φ = 0.9);
- 903 and S2_070 r2 (no at φ = 0.5);
- 902, R1c, S1_03 r1 and S1_07 r1 (no at φ = 0.25).

The reason is that the start-law score Δ₀ of adding a truth is mostly negative when the truths sit in different blocks. Examples are the 903 cascade Δ₀ above and the 902 cascade Δ₀ of −13.1, −12.8, −14.6, −3.9, −6.7.

**At the 903 trap T* (`trap_single_moves.csv`).**
- Every single truth addition is closed at every φ: Δ₁ < 0 and Δ₀ < 0. For +451914, Δ₁ = −1.07 and Δ₀ = −7.49.
- The one truth-directed move that opens at φ < 1 is the **swap** 558280 → 451914: Δ₁ = −3.27, Δ₀ = +7.45, so the blend is > 0 for φ < 0.695.
- Other swaps into truths with Δ₀ > 0: 558280 → 913185 (Δ₁ −12.06, Δ₀ +1.39), 558280 → 603009 (−15.39, +5.89), 558280 → 651375 (−15.39, +15.79), 74225 → 651375 (−17.98, +0.69).
- For comparison, the stored fit first recorded S₀ at φ = 0.818, in the calibration pilot (E2: `eval.bin.json selection.prov_hpm_ev`: phase pilot, island 0, stage 9, gibbs_flip).

**Trap depth (request "also").** At T* the window counts are below.

| window around F(T*) | count | of which |
|---|---|---|
| within −10 | 800 | 707 additions, 117 swaps, 2 deletions |
| best single move | −1.07 | (+451914) |
| best two-move, from 826 candidate moves (335,764 compatible pairs) | −0.30 | +544066, +603009 |

The two-move result: no improving move exists within two steps on that candidate set (`trap_summary.csv`, `trap_two_moves.csv`). A two-move that starts with a move worse than −10 is not covered.

### 2.3 Null shell at S₀ and the addenda without runs

**S₀ against single nulls.** In every dataset where MPM = S₀, no single null addition improves on S₀: the best null Δ₁ at S₀ is ≤ −0.90. A null with Δ₁ > 0 at S₀ occurs only in two datasets where MPM ≠ S₀:
- S2_070 r2, with HPM = S₀ ∪ {845} and Δ₁ = +1.03;
- S2_089 r1, with Δ₁ = +2.09. Per-dataset values are in Table 2, from `null_summary.csv` base lat(2^s₀−1).

**Addendum B item 6: addition odds.** log Σ_{k∉S₀} e^{F(S₀∪k) − F(S₀)} over all p − s₀ nulls:

| datasets | log Σ at S₀ |
|---|---|
| 1M successes | −0.04 (902), 0.22 (901), 0.31 (903) |
| p = 1e5 | −0.11 |
| S1 | −0.73 to 0.41 |
| S2 | −0.04 to 2.66 |

The maximum of the same sum over the 20 bases S₀ ∪ {k} is ≤ 0.88 on all 1M/p1m datasets.

**Truth-deletion odds** (`deletion_odds.csv`):
- At S₀, the max truth-deletion log-odds over the 1M successes is −5.55 (903, truth 913185). It is −30.8 on 902 and −68.9 on 901.
- At S₀ ∪ {k}, the max is −3.76 (903).
- These two sets of numbers are the inputs to the band bound. A layer-by-layer bound needs them at more bases; that is a static extension and can be run on request.

**Addendum A item 5: pairwise interactions** (`pair_interactions.csv`). On 1M/p1m, at S₀ over the top-200 nulls plus their neighbours (20.6k–20.8k pairs):

| quantity | 1M/p1m | S2 |
|---|---|---|
| max I(k,l) | 3.8–6.5 | up to 5.65 |
| pairs with I > 1 / I > 2 | 119–1224 / 8–89 | — |
| share of I > 1 pairs that are neighbours | 5–13 % (54 % on R1a) | 2–28 % |
| max_{k,l} F(S₀∪{k,l}) − F(S₀) | ≤ −2.46 (no null pair beats S₀) | positive only on the failures S2_089 r1/r2 (+0.36, +0.57) |

- **903's two top-PIP nulls.** 963736 and 613284 are the two nulls with island PIP ≈ 0.19–0.20 (§3). Their I = +1.44, but their pair score is −2.56 below S₀.
- **Re-based pairs.** On the bases S₀ ∪ {m} (m in the top 5 nulls), the largest |I| pairs keep their sign and size. For example, (457295, 938726): I = 6.84–7.13 (`base_id` S0+m rows).

### 2.4 Tables

### Table 1. Truth lattice and LS0 (files: E1/<ds>/lattice*.csv, null_summary.csv, ls0_path.csv, summary.json)

| dataset | mode∩S₀ | S₀ reachable from mode∩S₀ by truth additions, φ = 1 / 0.9 / 0.5 / 0.25 | lattice dead ends φ = 1 (of 1023) | truth additions Δ₁>0 (of s₀·2^(s₀−1)) | Δ₁<0<Δ₀ (H-P candidates) | lattice bases where best null beats best missing truth | LS0: moves → returned | LS0 return − F(S₀) |
|---|---|---|---|---|---|---|---|---|
| 903_perm | 4 | yes / yes / no / no | 26 | 2473/5120 | 619 | 7 | swap -651375 +74225; add +558280 → miss 5/add 0 | -15.17 |
| 902_perm | 5 | yes / yes / yes / no | 1 | 3173/5120 | 118 | 0 | add +913185; add +451914; add +558280; add +544066; add +651375 → S₀ | 0.00 |
| 901_perm | 9 | yes / yes / yes / yes | 0 | 3476/5120 | 239 | 0 | swap -431503 +913185 → S₀ | 0.00 |
| 901_idx | 10 | yes / yes / yes / yes | 0 | 3476/5120 | 0 | 0 | 0 moves → S₀ | 0.00 |
| 904_perm | 1 | no / no / no / no | 158 | 1603/5120 | 59 | 61 | 0 moves → miss 9/add 0 | 46.36 |
| R1c | 8 | yes / yes / yes / no | 1 | 3387/5120 | 594 | 0 | add +83709; add +54612 → S₀ | 0.00 |
| R1b | 10 | yes / yes / yes / yes | 1 | 3387/5120 | 0 | 0 | 0 moves → S₀ | 0.00 |
| R1a | 10 | yes / yes / yes / yes | 0 | 3606/5120 | 0 | 0 | 0 moves → S₀ | 0.00 |
| S1_02_rep1 | 2 | no / no / no / no | 192 | 1382/5120 | 106 | 20 | delete -6 → miss 9/add 0 | 32.68 |
| S1_02_rep2 | 3 | no / no / no / no | 75 | 1911/5120 | 0 | 11 | 0 moves → miss 7/add 0 | 26.33 |
| S1_03_rep1 | 6 | yes / yes / yes / no | 1 | 3311/5120 | 102 | 0 | add +9; add +2; add +3; add +1 → S₀ | 0.00 |
| S1_03_rep2 | 10 | yes / yes / yes / yes | 1 | 3528/5120 | 0 | 0 | 0 moves → S₀ | 0.00 |
| S1_04_rep1 | 7 | yes / yes / yes / yes | 0 | 3814/5120 | 176 | 0 | add +2; add +1; add +7 → S₀ | 0.00 |
| S1_04_rep2 | 9 | yes / yes / yes / yes | 0 | 3777/5120 | 79 | 0 | swap -12 +4 → S₀ | 0.00 |
| S1_06_rep1 | 2 | no / no / no / no | 83 | 2011/5120 | 133 | 36 | swap -8 +4 → miss 8/add 0 | 19.66 |
| S1_06_rep2 | 2 | no / no / no / no | 123 | 1795/5120 | 159 | 28 | delete -11; delete -8 → miss 9/add 0 | 24.60 |
| S1_07_rep1 | 9 | yes / yes / yes / no | 0 | 3606/5120 | 235 | 0 | add +7 → S₀ | 0.00 |
| S1_07_rep2 | 7 | yes / yes / yes / yes | 2 | 3545/5120 | 299 | 0 | swap -8 +5 → miss 3/add 0 | -34.49 |
| S2_030_rep1 | 1 | no / no / no / no | 5 | 34/80 | 0 | 9 | 0 moves → miss 4/add 0 | 1.78 |
| S2_030_rep2 | 1 | no / no / no / no | 1 | 44/80 | 0 | 0 | add +500; add +251 → miss 2/add 0 | -7.12 |
| S2_070_rep1 | 4 | no / no / no / no | 12 | 2638/5120 | 123 | 31 | add +265 → miss 6/add 1 | -11.77 |
| S2_070_rep2 | 4 | yes / yes / no / no | 3 | 3006/5120 | 170 | 1 | swap -1 +334 → miss 6/add 0 | -21.52 |
| S2_089_rep1 | 1 | no / no / no / no | 167 | 1331/5120 | 0 | 109 | 0 moves → miss 9/add 0 | 14.42 |
| S2_089_rep2 | 0 | no / no / no / no | 165 | 1411/5120 | 152 | 64 | 0 moves → miss 10/add 0 | 12.06 |
| S2_090_rep1 | 2 | yes / no / no / no | 3 | 2948/5120 | 38 | 78 | swap -219 +667; add +1; add +223; add +889; add +556; add +445; add +112; add +1000 → S₀ | 0.00 |
| S2_090_rep2 | 0 | no / no / no / no | 24 | 2409/5120 | 0 | 45 | 0 moves → miss 10/add 0 | -24.76 |
| S2_120_rep1 | 4 | no / no / no / no | 279 | 2096/5120 | 757 | 151 | delete -7 → miss 7/add 0 | 33.74 |
| S2_120_rep2 | 5 | no / no / no / no | 284 | 2231/5120 | 577 | 157 | delete -10; delete -494 → miss 6/add 0 | 33.00 |

### Table 2. Null shell at S₀ (files: E1/<ds>/null_summary.csv, deletion_odds.csv, addition_odds.csv, pair_interactions.csv, trap_summary.csv)

| dataset | F(S₀) | lattice argmax = S₀ | best null Δ₁ at S₀ (#Δ₁>0) | max truth deletion log-odds at S₀ | log Σ addition odds at S₀ | max over S₀+k (top-20) of log Σ addition odds | max truth deletion log-odds at S₀+k | pairs: max I / #I>1 / #I>2 / share of I>1 that are graph neighbours | best single move from LS0 return / best two-move | fast vs engine max |Δ| |
|---|---|---|---|---|---|---|---|---|---|---|
| 903_perm | -681.4305 | yes | -1.87 (0) | -5.55 | 0.31 | 0.88 | -3.76 | 6.53 / 1224 / 84 / 0.06 | -1.07 / -0.30 | 4.5e-13 |
| 902_perm | -532.4998 | yes | -3.74 (0) | -30.81 | -0.04 | 0.13 | -29.10 | 5.15 / 1197 / 71 / 0.06 | -3.74 / -8.14 | 5.7e-13 |
| 901_perm | -358.3768 | yes | -1.72 (0) | -68.92 | 0.22 | 0.88 | -65.30 | 4.19 / 1178 / 78 / 0.05 | -1.72 / -2.46 | 1.8e-12 |
| 901_idx | -358.3768 | yes | -1.72 (0) | -68.92 | 0.22 | 0.88 | -65.30 | 4.19 / 1178 / 78 / 0.05 | -1.72 / -2.46 | 4.5e-13 |
| 904_perm | -744.3397 | no | -1.81 (0) | 8.44 | 0.22 | 0.50 | 9.49 | 4.80 / 1217 / 89 / 0.07 | -4.64 / -2.11 | 4.5e-13 |
| R1c | -538.2601 | yes | -3.49 (0) | -11.50 | -0.11 | 0.06 | -11.41 | 5.04 / 655 / 38 / 0.13 | -3.49 / -7.20 | 4.5e-13 |
| R1b | -538.2601 | yes | -3.49 (0) | -11.50 | -0.11 | 0.06 | -11.41 | 5.04 / 655 / 38 / 0.13 | -3.49 / -7.20 | 2.3e-13 |
| R1a | -525.3065 | yes | -0.90 (0) | -17.40 | 0.41 | 0.76 | -16.68 | 3.78 / 119 / 8 / 0.54 | -0.90 / -2.19 | 2.3e-13 |
| S1_02_rep1 | -737.7515 | no | -4.43 (0) | 6.12 | -0.68 | -0.56 | 6.39 | 2.67 / 34 / 4 / 1.00 | -1.06 / -5.08 | 2.3e-13 |
| S1_02_rep2 | -721.0867 | no | -4.31 (0) | 6.57 | -0.73 | -0.63 | 6.66 | 2.97 / 45 / 7 / 1.00 | -0.02 / -3.99 | 2.3e-13 |
| S1_03_rep1 | -609.2258 | yes | -3.23 (0) | -12.22 | -0.53 | -0.34 | -11.86 | 3.28 / 39 / 5 / 0.97 | -3.23 / -6.61 | 2.3e-13 |
| S1_03_rep2 | -600.5048 | yes | -3.90 (0) | -3.66 | -0.64 | -0.53 | -3.29 | 2.69 / 30 / 3 / 1.00 | -3.66 / -7.29 | 3.4e-13 |
| S1_04_rep1 | -450.2078 | yes | -3.00 (0) | -38.89 | -0.65 | -0.52 | -37.25 | 3.30 / 41 / 4 / 1.00 | -3.00 / -6.70 | 2.3e-13 |
| S1_04_rep2 | -488.6406 | yes | -2.26 (0) | -23.87 | -0.35 | -0.17 | -23.33 | 2.79 / 41 / 4 / 0.98 | -2.26 / -6.23 | 2.3e-13 |
| S1_06_rep1 | -724.3998 | no | -2.59 (0) | 4.80 | -0.17 | 0.01 | 5.50 | 4.01 / 128 / 13 / 0.62 | -0.98 / -3.43 | 2.3e-13 |
| S1_06_rep2 | -726.3103 | no | -3.36 (0) | 6.53 | -0.40 | -0.28 | 6.95 | 4.05 / 95 / 13 / 0.85 | -2.55 / -4.91 | 2.3e-13 |
| S1_07_rep1 | -525.3065 | yes | -0.90 (0) | -17.40 | 0.41 | 0.76 | -16.68 | 3.78 / 119 / 8 / 0.54 | -0.90 / -2.19 | 2.3e-13 |
| S1_07_rep2 | -556.0344 | yes | -3.42 (0) | -14.34 | -0.34 | -0.10 | -13.55 | 3.22 / 98 / 10 / 0.72 | -0.29 / 20.15 | 2.3e-13 |
| S2_030_rep1 | -74.6793 | no | -0.09 (0) | -3.35 | 0.85 | 1.41 | -1.34 | 4.61 / 910 / 62 / 0.06 | -0.94 / -0.33 | 6.4e-14 |
| S2_030_rep2 | -64.8117 | yes | -2.74 (0) | -8.80 | -0.04 | 0.22 | -9.15 | 4.16 / 621 / 42 / 0.11 | -0.61 / 7.12 | 8.2e-14 |
| S2_070_rep1 | -127.8658 | yes | -1.43 (0) | -0.59 | 0.64 | 1.18 | 1.06 | 3.16 / 289 / 8 / 0.05 | -0.35 / -1.91 | 1.8e-13 |
| S2_070_rep2 | -118.4322 | yes | 1.03 (1) | -12.74 | 1.56 | 2.34 | -10.88 | 3.64 / 311 / 6 / 0.02 | -0.16 / -0.26 | 2.8e-13 |
| S2_089_rep1 | -160.9890 | no | 2.09 (2) | 1.76 | 2.66 | 3.60 | 3.13 | 3.25 / 384 / 29 / 0.23 | -1.21 / -2.81 | 1.1e-13 |
| S2_089_rep2 | -159.8325 | no | -0.41 (0) | 0.37 | 0.91 | 2.46 | 1.33 | 4.89 / 371 / 24 / 0.22 | -1.47 / -2.45 | 1.1e-13 |
| S2_090_rep1 | -116.4327 | yes | -2.77 (0) | -3.21 | 0.26 | 0.66 | -3.28 | 4.46 / 285 / 15 / 0.28 | -2.77 / -5.19 | 2.3e-13 |
| S2_090_rep2 | -123.0122 | yes | -1.87 (0) | -7.90 | 0.51 | 0.87 | -7.37 | 4.90 / 371 / 24 / 0.24 | -2.30 / -1.03 | 2.7e-13 |
| S2_120_rep1 | -131.6310 | no | -1.66 (0) | 6.86 | 0.52 | 1.00 | 7.34 | 3.93 / 355 / 23 / 0.20 | -0.63 / -0.44 | 8.5e-14 |
| S2_120_rep2 | -124.8521 | no | -1.44 (0) | 6.87 | 0.58 | 1.69 | 7.26 | 5.65 / 316 / 23 / 0.23 | -2.87 / -1.72 | 8.5e-14 |

### Table 3. E2(c) per-island read of island_*.bin (files: nots_out/<run>/E2/island_meta.csv, pip_by_island_round.csv)

| dataset | islands MPM = S₀ | islands HPM = S₀ | min over islands of min true PIP | max over islands of max null PIP (var) | min/max per-round PIP of the weakest truth | max per-round PIP of any tracked null | max |Σ_h rb_round/(N·Hm) − pip_r| |
|---|---|---|---|---|---|---|---|
| 903_perm | 16/16 | 16/16 | 0.9967 | 0.1999 (963736) | 913185: 0.9964/0.9974 | 0.2053 | 2.2e-16 |
| 902_perm | 16/16 | 16/16 | 1.0000 | 0.0262 (736256) | 74225: 1.0000/1.0000 | 0.0268 | 2.2e-16 |
| 901_perm | 16/16 | 16/16 | 1.0000 | 0.2248 (535721) | 74225: 1.0000/1.0000 | 0.2297 | 5.6e-17 |
| 901_idx | 16/16 | 16/16 | 1.0000 | 0.2257 (424316) | 1: 1.0000/1.0000 | 0.2298 | 5.6e-17 |
| 904_perm | 0/16 | 0/16 | 0.0000 | 0.0063 (383834) | 913185: 0.0000/0.0000 | 0.0063 | 2.2e-16 |
| R1c | 16/16 | 16/16 | 1.0000 | 0.0336 (11562) | 54612: 1.0000/1.0000 | 0.0339 | 2.2e-16 |
| R1b | 16/16 | 16/16 | 1.0000 | 0.0337 (6895) | 7: 1.0000/1.0000 | 0.0344 | 2.2e-16 |
| R1a | 16/16 | 16/16 | 1.0000 | 0.3020 (1370) | 7: 1.0000/1.0000 | 0.3041 | 2.2e-16 |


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


## 6. HELD items (not run; the owner decides)

Held items, with no cost figures in this file. Cost quotes go to HQ separately, in `reports/THM5_DIAG_HELD_QUOTES.md`.

- **E3:** logged re-run of island 1 per dataset (items 1–7), including the round-start state of item 7 added @332d9c82. List: 903, 902, 901 pair, the S1/S2 successes and failures, and 904.
- **E4:** controls (a)–(d) on 903 and S2_090 r1, then 902 and S1_07 r2.
- **Addendum B item 7:** in-round occupancy (incl. the round-start state) for all 16 islands of 903.

Facts that bear on these, from the stored files:
- No bridge-end checkpoints are stored for 903. A terminal-phase-only run must re-run the bridge.
- v4 final islands accept `ckpt_path` / `stop_after_step`.
- The 1M inputs on NOTS scratch purge around 2026-12-14.
- The island `init_hash`/`output_hash` values to reproduce are in `nots_out/<run>/E2/island_meta.csv`.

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

1. **E1 (28 datasets, engine-scored; independent numpy check ≤ 5e−10).** In every success but three (S2_030 r2, S2_070 r1, S2_090 r2), S₀ is reachable from start-mode∩S₀ by a strictly increasing truth-only cascade at φ = 1. On the truth lattice, lowering φ never opens a door: it only closes them (903 at φ ≤ 0.5). At S₀, every MPM = S₀ dataset has best null Δ₁ ≤ −0.90, log Σ addition odds −0.65 to 0.64 (1M: −0.04 to 0.31), truth-deletion log-odds ≤ −0.59 (1M ≤ −5.55), and no null pair above S₀.
2. **903's trap is a swap artefact of steepest ascent, not a lattice wall.** LS0 swaps −651375 +74225 (+15.3) and stops at T* ⊂ S₀ (5 truths, −15.17). There every truth addition is closed at every φ; the only truth-directed door at φ < 1 is the swap 558280 → 451914 (Δ₁ −3.27, Δ₀ +7.45; open for φ < 0.695). The best tested two-move is −0.30. S1_07 r2 and S2_030 r2 show two-move traps (+20.15, +7.12).
3. **E2.** The 1M LS0 path and per-island / per-round PIPs are stored in the .bin files, read here: all 16 islands have MPM = S₀ on every 1M success, and per-round truth PIPs are stable to ≤ 0.001. S1/S2 store neither LS0 nor provenance nor per-island PIP. E3, E4 and the 903 16-island item 7 are held (§6).
