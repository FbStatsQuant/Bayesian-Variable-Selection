# Scripts: index

Owner: Engineering. Engine usage and guarantees: [`SMC_BVS/engine_v4/README.md`](SMC_BVS/engine_v4/README.md). Rules:
[`../POLICIES.md`](../POLICIES.md) (compute: section 6).

| Path | What | State |
|---|---|---|
| [`SMC_BVS/`](SMC_BVS/core/README.md) | method code (`core/` v3.x R + C++), large-p engine `engine_v4/` (`smcbvs4`), build, NOTS runner, tests, study scripts | live |
| [`Campaigns/2026-10-28_New_Campaign/`](Campaigns/2026-10-28_New_Campaign/README.md) | the vetted New Campaign code, bundles and review records | **frozen** (manifest-verified; never edit in place) |
| `Benchmarks/` | the 8 competing methods of the n = 200 study, plus `scoring/` | record |
| `Exact/` | exact-posterior references for small p ([`exact_reference_p30`](Exact/exact_reference_p30/README.md), [`oracle_p20`](Exact/oracle_p20/README.md), `stratified_enumerator`, `best_subset_bic`, `tinyp_check`) | record |
| `Data_generators/` | dev, holdout and production data generators and verifiers | record |
| `Archive/bench20261019/` | superseded benchmark launch scripts | archive |
| `Tools/` | `prepush_scan.sh` (rule-11 hygiene scan of the next commit) with its allowlist and reviewed list | live |

Frozen scripts still contain the NOTS paths they ran with. Re-check manifests from the repo root:
`sh Scripts/Campaigns/2026-10-28_New_Campaign/verify_manifests.sh`.
