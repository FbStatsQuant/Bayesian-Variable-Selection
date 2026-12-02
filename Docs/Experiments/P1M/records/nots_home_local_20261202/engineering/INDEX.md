# NOTS engineering INDEX (ROOT/_local/engineering; was ~/SMC_Engineering_Department)
Created 2026-11-25 by the REORG. The ROOT index is `~/SMC-BVS/INDEX.md`, and `LAYOUT.md` is the binding layout. The old index is kept verbatim as `INDEX_home_legacy.md`.

| path | what |
|---|---|
| `scripts/<batch>/` | 88 batch dirs, all **FROZEN** (see below) |
| `crews/home_guard/` | `home_guard.sh`, `home_guard_job.sh` and `home_guard.log`; started by hand only (no crontab; scrontab is disabled; STOP = `/scratch/fb31/SMC-BVS/slurm_out/home_guard/STOP`) |
| `crews/laptop_route/` | laptop route helpers |
| `results/` | small results |
| `records_nots/` | small records moved off scratch: `scratch_root/` (old scratch INDEX and the gcd_setup/gct2 input sha lists), `relocations_202610/` (the 5 BVS `*_MOVED.md`), `tombstones/` (w3scale) |

## FROZEN batches (HQ ruling D3)
Their `submit.sh`, `build.sh`, `env.sh` and manifests are not rewritten, because the manifests hash them. Their old absolute paths are stale. To rerun a batch, copy it and apply the prefix map to the copy:
- `/home/fb31/SMC_Engineering_Department` → `/home/fb31/SMC-BVS/_local/engineering`
- `/home/fb31/SMC_Engineering_Department/scratch` and `/scratch/fb31/SMC_Engineering_Department` → `/scratch/fb31/SMC-BVS`
- `/home/fb31/SMC_Theory_Department` and `/scratch/fb31/SMC_Theory_Department` → `/home/fb31/SMC-BVS/_local/theory`
- `~/bin/home_guard{,_job}.sh` → `crews/home_guard/`

Batches: `F1M_pilot`, `FREEZE_CHECK_1e5`, `g0`, `GB_G1a`, `GB_G1b`, `GB_G2a`, `GB_G2b`, `GC_D`, `GC_D2`, `GC_P`, `GC_T2THR`, `GC_W1`, `GC_W2`, `OV_W0_T`, `OV_W0_T2`, `OV_W0_V`, `OV_W0_V2`, `OV_W1_T`, `OV_W1_V`, `OV_W2_T`, `OV_W2_V`, `OV_W3_T`, `OV_W3_V`, `P7_pilot_1e6`, `PL_A0_1`, `PL_A0_2`, `PL_A0_3`, `PL_B1_1`, `PL_B1_2`, `PL_P1_1`, `PL_P1_2`, `PL_P2_1`, `PL_P2_2`, `PL_P3_1`, `PL_P3_2`, `PL_P4_1`, `PL_P4_2`, `PL_S10_1`, `PL_S10_2`, `PL_S1_1`, `PL_S1_2`, `PL_S1_3`, `PL_S1_4`, `PL_S2_1`, `PL_S2_2`, `PL_S2_3`, `PL_S2_4`, `PL_S3_1`, `PL_S4_1`, `PL_S4_2`, `PL_S4_3`, `PL_S5_1`, `PL_S5_2`, `PL_S5_3`, `PL_S5_4`, `PL_S6_1`, `PL_S6_2`, `PL_S7_1`, `PL_S8_1`, `PL_S8_2`, `PL_S8_3`, `PL_S8_4`, `PL_S9_1`, `pmath`, `rerun2400`, `RG_1a`, `RG_1b`, `RG_2a`, `RG_2b`, `RG_3a`, `RG_3b`, `RG_T6`, `T5_1e5`, `T6_1e5`, `VN_ID_1`, `VN_V0_1`, `VN_V0_2`, `VN_V0_3`, `VN_V1_1`, `VN_V1_2`, `VN_V2_1`, `VN_V2_2`, `VN_V2_3`, `wp3_arch`, `wp3_bench`, `wp3_l5`, `wp3_levers`, `wp6_k3`.
The 13 dangling `code` links and the 1 live one are listed in the ROOT `INDEX.md`.
