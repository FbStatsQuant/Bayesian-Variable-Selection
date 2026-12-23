# Archive

Nothing here is in use. Every file keeps its old path under `Archive/`, so `Docs/PLAN.md` became `Archive/Docs/PLAN.md`,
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

**The old theory check** (`.github/workflows/theory-ci.yml`) is retired. It had failed since mid-December because its
checksum lists pin the earlier sampler, while the live one is v3.1.1. Last green commit: `ece0dc14` (2026-12-10).
