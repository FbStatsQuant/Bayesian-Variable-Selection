# NOTS hygiene pass 2026-11-28: Stage 2 EXECUTED

- Approval: manager, 2026-11-28, for exactly the five ASI units in DRYRUN §7. Nothing else was to be deleted.
- Executor: CAMPAIGN-OPS lead, on Owls; NOTS login node loginx3; one ssh stream at a time.
- Gating: each unit had its dry run re-run immediately before `--go`. The `--go` ran only if dry rc=0, G1–G4 were all "ok", and "present on NOTS: N of N" (all present, N > 0). `squeue -u fb31 -h -r` was empty before every unit.
- Full log: `stage2_go_log.txt`.

| Unit | Command (G=free_nots_scratch.sh, M=runs/S1S2/_manifests) | Re-dry run | Result |
|---|---|---|---|
| S1S2_asi_s1b2 | `G --method asi --suite 1 --batch 2 --manifest M/pull_asi_s1b2_20261127T142558Z.sha256 --go` | G1–G4 ok, 1120/1120 | deleted 1120, rc=0 |
| S1S2_asi_s1b3 | `G --method asi --suite 1 --batch 3 --manifest M/pull_asi_s1b3_20261127T143646Z.sha256 --go` | G1–G4 ok, 1280/1280 | deleted 1280, rc=0 |
| S1S2_asi_s2b1 | `G --method asi --suite 2 --batch 1 --manifest M/pull_asi_s2b1_20261127T143746Z.sha256 --go` | G1–G4 ok, 6000/6000 | deleted 6000, rc=0 |
| S1S2_asi_s2b2 | `G --method asi --suite 2 --batch 2 --manifest M/pull_asi_s2b2_20261128T042921Z.sha256 --go` | G1–G4 ok, 8400/8400 | deleted 8400, rc=0 |
| S1S2_asi_s2b3 | `G --method asi --suite 2 --batch 3 --manifest M/pull_asi_s2b3_20261128T063437Z.sha256 --go` | G1–G4 ok, 9600/9600 | deleted 9600, rc=0 |

**Totals:** 26,400 files deleted; 0 units skipped.

**Usage before → after:**
- `du /scratch/fb31/SMC-BVS/runs/S1S2/asi`: 442M → 0. DRYRUN estimated 455.4 MB, by apparent size.
- Home quota: 8188M → 8188M of 10240M. This was a scratch-only pass, so the home quota does not move.

**Recorded from the open items:** unit S1S2_scad_s2b3 is done, with rc=0 inferred: 0 of 9,600 files remain after the earlier interrupted `--go`.

**Kept, per the manager:**
- (a) `runs/S1S2/logs` on scratch (66,804 files, 75 MB).
- (b) The empty `slurm_out/benchtest` and the perf_engine `.cpp_cache` dirs (3.2 MB).
- (c) SMC-PERF `perf/` (408 MB), until the 12-11 purge.
- (d) The `_wt` clones (K9).
- (e) All tooling.
