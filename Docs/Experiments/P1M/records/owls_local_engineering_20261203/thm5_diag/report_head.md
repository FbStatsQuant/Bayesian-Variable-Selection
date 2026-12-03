# THM5-DIAG: E1 static scan, E2 stored inventory, no-rerun addenda; held items quoted (lead THM5-DIAG, 2026-12-01)

**Request.** `origin/dept/theory-thm5:Theory_work/Dept/thm5/ENG_REQUEST.md`, read at b16f41ad and updated at 332d9c82 (item 7: round-start state).

**HQ scope.**
- GO, all delivered here: E1, E2, and the no-rerun parts of Addenda A and B: A item 5 (pairs), B item 6 (odds), and the E2 island reads.
- HOLD, quoted in §6 and not run: E3, E4, and Addendum B item 7 on the 16 islands of 903.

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
