# SMC_Engineering_Department (NOTS) — INDEX

Owner: SMC - Engineering Department. Created by the owner on 2026-11-15 (POLICIES.md §12 rules 8–9). **Every Engineering
file on NOTS lives here.** Home (`~/SMC_Engineering_Department/`, 10 GB quota shared with all of home) holds only light
files. **All heavy data goes through `scratch/`** → `/scratch/fb31/SMC_Engineering_Department/`.
Excluded forever: `/home/fb31/projects/BVS/Others/SMC_BVS_v3_history_Oct2026/deploy/` (its current path; formerly projects/BVS/SMC_BVS_v3/deploy/) and `/projects/ml75`.

| path | what | notes |
|---|---|---|
| `INDEX.md` | this index; update it on every add, move or remove | — |
| `scripts/` | job scripts, sbatch files, environment files (light) | versioned copies of the repo files used; hashes in each run manifest |
| `results/` | small results of record (tables, json, < 50 MB in total) | heavy results stay in `scratch/runs/` |
| `crews/` | crew scripts and logs | — |
| `scratch/runs/<ticket>/<run_id>/` | run directories: inputs manifest, outputs, checkpoints | heavy |
| `scratch/slurm_out/` | every Slurm `--output` / `--error` file (`%x_%A_%a.out`) | never in home |
| `scratch/tmp/` | TMPDIR for jobs (`scratch/tmp/$SLURM_JOB_ID/`), removed at job end | crew cleans leftovers older than 7 days |
| `scratch/data/` | generated or staged datasets (with hashes) | regenerable from seeds where possible |
| `scratch/archive/` | idle material moved in from older locations (per the reorg plan), with provenance | old paths keep a symlink or an index entry |

## Entries
- 2026-11-15 — skeleton created: scripts, results, crews, scratch → /scratch/fb31/SMC_Engineering_Department/{runs,slurm_out,tmp,data,archive}.
- 2026-11-24 — tmp/ (home dept level, not in the table above): empty 4 KB leftover, mtime 11-22; indexed by the daily check. Proposed action: delete when still empty (no job uses it). Not deleted.
- 2026-11-24 — DELETED (owner order via HQ, NOTS cleanup pass nots_cleanup_20261124): scripts/RG_T6/__pycache__ (1 pyc, 17,602 B) and the empty tmp/ above; nothing else removed in this pass; rows in Owls crews/nots_cleanup_20261124/deleted.tsv and crews/home_hygiene/removals.tsv.

## Moved in (reorg 2026-11; plan: repo Docs/Experiments/P1M/machines/REORG_PLAN.md; HQ approval 11-15)
| date | old path | new path | bytes / files (verified before = after) | note |
|---|---|---|---|---|
| 2026-11-15 | /scratch/fb31/home_holding_20261111/ | scratch/archive/home_guard/holding_20261111/ | 346,458,245 / 2 | old CLI build ccd-cli_2.1.321 (326 MB) + Codex DB backups; HQ: move, do not delete |
| 2026-11-15 | /scratch/fb31/home_holding_20261112/ | scratch/archive/home_guard/holding_20261112/ | 972,992 / 1 | Codex DB backups |
| 2026-11-15 | /scratch/fb31/home_guard/ (empty) | removed; guard Slurm output now scratch/slurm_out/home_guard/ | — | — |
| 2026-11-15 | ~/home_guard.log | crews/home_guard/home_guard.log | — | the guard now logs here |

## Home guard (owned by Engineering since 11-15, HQ)
- Scripts: `~/bin/home_guard.sh`, `~/bin/home_guard_job.sh`, re-pathed 11-15. Originals are in `crews/home_guard/orig/`.
- Holdings go to `scratch/archive/home_guard/holding_<date>/`; the log is `crews/home_guard/home_guard.log`.
- It runs inside Engineering's one daily ssh call (`~/bin/home_guard.sh`; threshold 8,192 MB). The self-resubmitting
  Slurm chain is not used.

## Records left in place (historical; HQ 11-15)
- `/scratch/fb31/*_MOVED.md` and the helper scripts of the October relocations (cksum_units.sh, del_unit.sh, mkchunks.sh,
  mkunits.sh). They record the old paths of material moved to the owner's laptop. Untouched. The checksum lists they cite
  (`/scratch/fb31/_relocation_manifests/`) are no longer on NOTS.

## Elsewhere on NOTS (not ours; pointers only)
- `~/projects/BVS/` is a campaign-I space (self-indexed). `~/projects/BVS/Others/*` is the owner's own area: never moved
  by Engineering.
- **Excluded forever:** `/home/fb31/projects/BVS/Others/SMC_BVS_v3_history_Oct2026/deploy/` (moved there on 11-04 from
  `projects/BVS/SMC_BVS_v3/deploy/`) and `/projects/ml75`.
- `/scratch/fb31/theory_w2/`, `/scratch/fb31/theory_w3/`: Theory Department; they move them to their folder after Wed 11-18.
- `/scratch/fb31/w3scale/`: moves to `scratch/runs/W3-SCALE/` after G0 closes (HQ approved), with a symlink at the old path.

## Copies off NOTS (records of record; scratch purges after 14 days on atime)
- 2026-11-15 20:45 CST — `/scratch/fb31/w3scale/` copied by rsync to Owls `/home/fb31/SMC_Engineering_Department/records/W3-SCALE/w3scale/`: 1,553 files, 454,447,202 bytes, sha256 verified (0 mismatches). The NOTS original stays until G0 closes; then it moves to `scratch/runs/W3-SCALE/` (HQ-approved), with a symlink at the old path.
- 2026-11-15 20:45 CST — `/scratch/fb31/theory_w2/` (5,957 files) and `theory_w3/` (1,858 files) copied to Owls `/home/fb31/SMC_Theory_Department/records/`, sha256 verified. They are Theory's; the NOTS originals are untouched.
