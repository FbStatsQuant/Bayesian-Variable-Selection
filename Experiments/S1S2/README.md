# S1/S2: the main simulation study

Two suites, 100 data sets per setting, six methods: SMC-BVS v3.1.1, ASI, BAS-MC3, SuSiE, lasso and SCAD.
**S1** has 16 settings and **S2** has 120.

| Looking for | Go to |
|---|---|
| the design, and every choice of ours | [`specs/SPEC.md`](specs/SPEC.md) |
| the record format, seeds and rules for all methods | [`INTERFACE.md`](INTERFACE.md) |
| tables and figures for the papers | [`paper_tables/figures/`](paper_tables/figures); inputs and checksums in [`SOURCES.md`](paper_tables/figures/SOURCES.md) |
| tables of the advisor brief | [`brief_tables/`](brief_tables) |
| data generator, runner, scoring | [`harness/`](harness) |
| how each method is called | [`smc/`](smc), [`benchmarks/`](benchmarks) |
| cluster scripts | [`slurm/README.md`](slurm/README.md) |

The studies are finished. The per-fit records are not in Git; [`../README.md`](../README.md) says where they are and how to rebuild the tables.
