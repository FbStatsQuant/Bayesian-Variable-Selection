# Experiments

| Folder | What | Status |
|---|---|---|
| [`S1S2/`](S1S2/README.md) | the main simulation study: 16 settings (S1) and 120 settings (S2), 100 replicates, 6 methods. `specs/SPEC.md` is the design, `INTERFACE.md` the record format | live |
| `S1S2/paper_tables/figures/` | scripts, tables and figures for the papers, with the sources in `SOURCES.md` | live |
| `S1S2/brief_tables/` | tables of the advisor brief | record |
| [`P1M_S1/`](P1M_S1/README.md) | data, scoring and operations code of the p = 10^6 test | record |
| [`visit_study/`](visit_study/README.md) | how often the sampler visits the target model, for Theorem 5 and Corollary 4 | record |
| [`exact_v311/`](exact_v311/README.md) | version 3.1.1 against the exact posterior on small problems | finished 2026-12-23, verdict supportive |

The per-fit records of S1/S2 are not in Git (the visit study's result rows are, in `visit_study/results/`). On Owls they are in `~/SMC-owls/_local/engineering/`. To rebuild the tables, from `S1S2/paper_tables`:

```sh
Rscript figures/scripts/build_sim_outputs.R <cache folder>     # checks every fit against the per-fit tables first
```

New simulations and cluster campaigns need the owner's go. Older studies are in `Archive/Scripts` and `Archive/Results`.
