# Inventory

What this repository holds, folder by folder (December 2026, after the reorganisation). The front page is
[`README.md`](README.md); the rules are in [`POLICIES.md`](POLICIES.md).

**Rule of the layout.** Everything in use has one home under `Theory`, `Lean`, `Sampler`, `Experiments`, `Manuscript`,
`Docs` or `Tools`. Everything else is in `Archive/`, at its old path. The move deleted nothing. For any old path:

```sh
python3 Tools/where.py Theory_work/Dept/t1/THM1.md      # prints the new path
```

**Status words.** *live*: in use, edit here. *frozen*: in use, do not edit. *record*: finished, kept as evidence next
to the live work. *archive*: not used. Old paths inside frozen files, records and Lean comments were left as written.

## Results, and where each one lives

| Result | Paper | Statement and proof | Lean | Proof in the long draft | Simulations |
|---|---|---|---|---|---|
| Theorem 1, fitted density | long draft only | [THM1](Theory/results/thm1/THM1.md) | `thm_th_dist*` in [ThmD](Lean/SmcBvs/ThmD/Proof.lean) | [A1](Manuscript/jrssb_draft/appendix/A1_thm1.tex) |  |
| Theorem 2, model selection | SMC (proof also in projection) | [THM2](Theory/results/thm2/THM2.md) | `thm_th_select` in [ThmS](Lean/SmcBvs/ThmS/Proof.lean) | [A2](Manuscript/jrssb_draft/appendix/A2_thm2.tex) | [S1/S2 simulations](Experiments/S1S2/README.md) |
| Corollary 1, fixed effects | long draft only | [THM2](Theory/results/thm2/THM2.md) | `cor_fixed_effects` in [ThmS](Lean/SmcBvs/ThmS/Proof.lean) | [A2](Manuscript/jrssb_draft/appendix/A2_thm2.tex) |  |
| Theorem 3, misspecified errors | projection | [THM3](Theory/results/thm3_cor2/THM3.md) | `thm_mis` in [ThmM](Lean/SmcBvs/ThmM/Proof.lean) | [A3](Manuscript/jrssb_draft/appendix/A3_thm3.tex) |  |
| Corollary 2, many settings | long draft only | [THM3](Theory/results/thm3_cor2/THM3.md) | `cor_many_*` in [Cor2](Lean/SmcBvs/Cor2/Proof.lean) | [A3](Manuscript/jrssb_draft/appendix/A3_thm3.tex) |  |
| Corollary 2G, Parts 1 and 2 | projection | [COR2G](Theory/results/cor2g/COR2G.md) | `cor2g_part1_*`, `cor2g_part2_*` in [Cor2G](Lean/SmcBvs/Cor2G/Proof.lean) | [A4 part 1](Manuscript/jrssb_draft/appendix/A4_cor2g_part1.tex), [part 2](Manuscript/jrssb_draft/appendix/A4_cor2g_part2.tex) |  |
| Corollary 3, coefficients | projection (Part I) | [COR3](Theory/results/cor3/COR3.md) | `cor_coef_*` in [Cor3](Lean/SmcBvs/Cor3/Proof.lean) | [A5](Manuscript/jrssb_draft/appendix/A5_cor3.tex) |  |
| Theorem 4, the sampler's estimates | SMC | [THM4](Theory/results/thm4/THM4.md) | `thm_smc_*` in [Thm4](Lean/SmcBvs/Thm4/Proof.lean) | [A6](Manuscript/jrssb_draft/appendix/A6_thm4.tex) |  |
| Theorem 5, reaching the target model | SMC | [THM5](Theory/results/thm5/THM5.md) | `thm_bridge_*`, `rem_search*` in [Thm5](Lean/SmcBvs/Thm5/Proof.lean) | [A7](Manuscript/jrssb_draft/appendix/A7_thm5.tex) | [visit study](Experiments/visit_study/analysis/T5_RESULTS_REPORT.md) (see note) |
| Corollary 4, visiting the target model | SMC | [THM5](Theory/results/thm5/THM5.md) | `cor_visit` in [Thm5](Lean/SmcBvs/Thm5/Proof.lean) | [A7](Manuscript/jrssb_draft/appendix/A7_thm5.tex) | [visit study](Experiments/visit_study/analysis/T5_RESULTS_REPORT.md) (see note) |

"Long draft only" means that the result is a headline of neither paper; its proof may still be used in an appendix.

All statements as the paper reads them are in [`04_main_results.tex`](Manuscript/jrssb_draft/sections/04_main_results.tex).

- **Which sampler.** Theorems 4 and 5 are about the reference sampler v3.1.1, [`Sampler/core`](Sampler/README.md). Theorem 4
  covers its primary estimates, not full enumeration, list-renormalised inclusion probabilities or the large-p engine `smcbvs4`.
  One part of Theorem 5, C2(ii), is about an extended method with an extra check (H) and closure; no released
  implementation performs it.
- **Note on the visit study.** Its main criterion (E1) was **not passed**: five of the six main cells pass, and the cell
  n = 200, p = 10^4, SNR 2 fails. There, three fits stopped at the 72 h limit count as misses, and one finished fit is a real miss.

## Folders

<!-- inventory:begin -->
### Theory (347 files)

| Path | Files | Status | What |
|---|--:|---|---|
| `Theory/results/thm1` | 39 | record | Theorem 1 (fitted density): signed statement, proof, reviews |
| `Theory/results/thm2` | 36 | record | Theorem 2 (model selection) |
| `Theory/results/thm3_cor2` | 40 | record | Theorem 3 (misspecified errors) and Corollary 2 (many settings) |
| `Theory/results/cor2g` | 56 | record | Corollary 2G, Parts 1 and 2 (many settings, general errors) |
| `Theory/results/cor3` | 50 | record | Corollary 3 (coefficients) |
| `Theory/results/thm4` | 45 | record | Theorem 4 (the sampler's estimates) |
| `Theory/results/thm5` | 50 | record | Theorem 5 and Corollary 4 (search: reaching and visiting the target model) |
| `Theory/locked_statements` | 23 | frozen | locked statements, master proof plan, transcription checklist |
| `Theory/dept` | 5 | live | Theory department: brief, decisions, log, queue, protocol |
| `Theory/README.md` | 1 | live | index, and the table of all results |
| `Theory/FOLLOW_UPS.md` | 1 | live | ideas for later (growing sparsity and others); nothing active |
| `Theory/PAPER_ARGUMENTS.md` | 1 | live | arguments and answers for the paper and referees |

### Lean (360 files)

| Path | Files | Status | What |
|---|--:|---|---|
| `Lean/SmcBvs` | 186 | live | the Lean 4 library: all theorems, one library for both papers |
| `Lean/scripts` | 34 | live | build, statement guard and axiom check (`check.sh` covers 50 main theorems) |
| `Lean/plan` | 21 | record | statement and checkpoint reviews |
| `Lean/tasks` | 84 | record | task briefs and reports per theorem |
| `Lean/verify` | 6 | record | independent verification reports |
| `Lean/*` | 29 | live | README, STATUS, HANDOFF, checkpoint files, paper-versus-Lean deltas, pins |

### Sampler (347 files)

| Path | Files | Status | What |
|---|--:|---|---|
| `Sampler/core` | 21 | frozen | SMC-BVS v3.1.1, the reference sampler (R and C++), plus visit logging that is off by default |
| `Sampler/engine_v4` | 303 | live | `smcbvs4`, the large-p engine (C++, p up to 10^6), at its freeze `p1m-freeze-F2`; includes the competitor wrappers and the Slurm driver |
| `Sampler/tests` | 22 | live | regression tests of the core |
| `Sampler/README.md` | 1 | live | index |

### Experiments (2,257 files)

| Path | Files | Status | What |
|---|--:|---|---|
| `Experiments/S1S2` | 73 | live | main simulation study (16 + 120 settings, 6 methods): generator, harness, Slurm scripts |
| `Experiments/S1S2/paper_tables` | 31 | live | scripts, tables and figures made from the S1/S2 records |
| `Experiments/S1S2/brief_tables` | 5 | record | tables of the advisor brief, and the script that makes them |
| `Experiments/P1M_S1` | 42 | record | data, scoring and operations code of the p = 10^6 test |
| `Experiments/visit_study` | 2,041 | record | how often the sampler visits the target model (evidence for Theorem 5 / Corollary 4) |
| `Experiments/exact_v311` | 64 | record | version 3.1.1 against the exact posterior on 200 small problems: plan, results, scripts, tables |
| `Experiments/README.md` | 1 | live | index |

### Manuscript (36 files)

| Path | Files | Status | What |
|---|--:|---|---|
| `Manuscript/jrssb_draft` | 35 | live | the long draft (176 pages) with all results and proofs: common source of both papers |
| `Manuscript/README.md` | 1 | live | index, and how the two papers divide the results |

### Docs (246 files)

| Path | Files | Status | What |
|---|--:|---|---|
| `Docs/HQ` | 11 | live | HQ decisions log, Owls handoff pack, theory protocol, backlog and schedule |
| `Docs/Writing` | 8 | live | Writing department: brief, decisions, log, queue, JRSS-B style notes |
| `Docs/Engineering/P1M` | 209 | record | Engineering department files of the large-p project: spec, decisions, ledger, reviews |
| `Docs/Engineering/data_apps` | 1 | live | shortlist of real-data applications |
| `Docs/Literature` | 12 | live | comparator and competitor notes; bibliography index (no paper PDFs) |
| `Docs/Methodology` | 3 | frozen | METHODOLOGY_v3 (checksummed) and the any-(X, y) specification |
| `Docs/Records` | 1 | live | DATA_INDEX: where the data outside Git lives |
| `Docs/README.md` | 1 | live | index |

### Tools (8 files)

| Path | Files | Status | What |
|---|--:|---|---|
| `Tools` | 8 | live | where.py (old path to new path), inventory.py, check_links.py, check_frozen.sh, pre-push scan |

### Root

| Path | Files | Status | What |
|---|--:|---|---|
| `.github` | 10 | live | issue and pull-request templates; the repo-check workflow |
| `(files at the top)` | 6 | live | README, INVENTORY, POLICIES (binding) and its change list, Git settings |

### Archive (12,184 files)

| Path | Files | Status | What |
|---|--:|---|---|
| `Archive/README.md` | 1 | live | index of the archive |
| `Archive/Theory_work/Dept` | 550 | archive | the Theory department's finished side work |
| `Archive/Theory_work/Dept/short` | 231 | archive | proof-shortening campaign |
| `Archive/Theory_work/Dept/p1b` | 222 | archive | assumption-reduction campaign (Phase 1B) |
| `Archive/Theory_work/Dept/wave2` | 66 | archive | definitive proofs behind the first Lean work (Lean files cite them) |
| `Archive/Theory_work/Wave1` | 300 | archive | closed theory wave 1 |
| `Archive/Theory_work/Wave1C` | 2,575 | archive | closed theory wave 1C |
| `Archive/Theory_work/Wave2` | 1,278 | archive | closed theory wave 2 |
| `Archive/Theory_work/Wave3` | 3,001 | archive | theory programme by tickets, with the old HQ roster and holds |
| `Archive/Theory_work/INFRA` | 366 | archive | claim registry and its old GitHub check |
| `Archive/Theory_work/Old_Projects` | 1,179 | archive | snapshots of earlier projects |
| `Archive/Theory_work/State_of_Project` | 105 | archive | State of the Project report, v1.0 and v1.1 |
| `Archive/Theory_work/Pause_2026-11` | 8 | archive | notes of the November pause |
| `Archive/Theory_work/*` | 2 | archive | old index and ledger |
| `Archive/Docs/Theory` | 362 | archive | theory as of October, before the waves (T01 to T39) |
| `Archive/Docs/Writing` | 230 | archive | November drafts, advisor brief, assignments, reviews |
| `Archive/Docs` | 69 | archive | old HQ files, campaign charters, plans, master methodology, run records |
| `Archive/Scripts/Campaigns` | 1,071 | archive | frozen October campaign, SMC-BVS v2.2.1 (checksummed) |
| `Archive/Scripts/Exact` | 40 | archive | exact-posterior code for small p; useful if the papers need an exact comparison |
| `Archive/Scripts/Benchmarks` | 186 | archive | first benchmark wrappers (n = 200 study) |
| `Archive/Scripts` | 131 | archive | v2.1 method code, data generators, older benchmark code |
| `Archive/Results` | 210 | archive | summary tables of the October runs |
| `Archive/.github` | 1 | archive | the retired theory check |

<!-- inventory:end -->

## Not on `main`

- **Branches.** About 390 on GitHub; 140 are `archive/*` and most others are finished work. None is deleted. The one
  with material worth knowing is `exp/P1M`: 2,653 record and result files of the p = 10^6 project (18 MB), left there on purpose.
- **Private files** on Owls, in the untracked `~/SMC-owls/_local/` (its `LAYOUT.md` is the index): drafts of the two
  papers, per-fit simulation records, literature PDFs, Lean packages.
- **Bulk data** off Owls: see [`Docs/Records/DATA_INDEX.md`](Docs/Records/DATA_INDEX.md).

## Known gaps

- The two paper drafts are not in Git, because this repository is public.
- Lean: all 50 main theorems build and pass (revision of 2026-12-22, [`Lean/REVISION_2026-12.md`](Lean/REVISION_2026-12.md)). Its open items O1 to O11 are listed there; O1 and O2 are two missing examples.
- The October campaign's checksum script reports one failure (22 of 23 pass). It was there before the move: that block
  lists the v2.1 sampler, and the live one is v3.1.1. `Tools/check_frozen.sh` checks that it is still the same 10 files.
- `Sampler/core` is the tagged method `method-v3.1.1-listpip` plus visit logging (off by default), so it is not
  byte-identical to the tag.
- Some copies are intentional: engine tests and engineering snapshots keep the exact files they were run with, and the
  long draft carries its own tables. The live sampler is only `Sampler/core`, the live engine only `Sampler/engine_v4`.

The folder tables are made by `python3 Tools/inventory.py --write`; `--check` finds files that nobody described and tables that are out of date.
