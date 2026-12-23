# Archive

Finished or replaced work. Every file keeps its old path under `Archive/`, so `Docs/PLAN.md` became `Archive/Docs/PLAN.md`,
and links between archived files mostly still work. Do not edit; if something is needed again, move it back to a live folder.
What each folder holds is in [`../INVENTORY.md`](../INVENTORY.md).

| Looking for | Go to |
|---|---|
| the October 2026 campaign (v2.2.1, checksummed) and its results | `Scripts/Campaigns/`, `Results/2026-10-28_New_Campaign/` |
| exact posteriors for small p | `Scripts/Exact/` |
| first proofs behind the Lean work | `Theory_work/Dept/wave2/` |
| theory waves and tickets | `Theory_work/Wave1`, `Wave1C`, `Wave2`, `Wave3` |
| theory before the waves (T01 to T39) | `Docs/Theory/` |
| November drafts, advisor brief | `Docs/Writing/` |
| the previous front page and repository plan | `git show 88e6d501:README.md`, `Docs/HQ/REPO_ORGANIZE_PLAN.md` |

**Still binding, although stored here:** the four documents that [`POLICIES.md`](../POLICIES.md) §9 names (`PROGRAM.md` and
`PROTOCOL_v4.md` in `Theory_work/Wave3/`, `LIFECYCLE.md` and `README.md` in `Theory_work/INFRA/`). `POLICIES.md` wins over them.

**The old writing** (`Docs/Writing/`) is history: an earlier single paper (`paper_smcbvs/`) and the advisor brief
(`advisor_brief/`), both from November and early December 2026. They are not the drafts of the two current papers. They do
not compile from here, because their generated tables and figures moved to `Experiments/S1S2/paper_tables/figures/` and
`Experiments/S1S2/brief_tables/`; to build them, use the branch `writing/main`.

**The old theory check** (`.github/workflows/theory-ci.yml`) is retired. It had failed since mid-December because its
checksum lists pin the earlier sampler, while the live one is v3.1.1. Last green commit: `ece0dc14` (2026-12-10).
