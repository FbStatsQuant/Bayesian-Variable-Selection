# SMC - Theory Department — Owls working folder (POLICIES §12 rules 8–9; created by HQ 2026-11-15, laid out by the department manager)  (lives at /home/fb31/Bayesian-Variable-Selection/_local/theory since 2026-11-25 REORG)

Everything the Theory Department writes on Owls outside git lives here. Repo files stay in the git worktrees under
/home/fb31/Bayesian-Variable-Selection/_wt/ (THEORY-DEPT, the ticket worktrees) and in the repo folders. Nothing of record lives here.

| folder | what | owner rule |
|---|---|---|
| tmp/ | job temp: `export TMPDIR=/home/fb31/Bayesian-Variable-Selection/_local/theory/tmp/<YYYYMMDD>-<TICKET>-<what>` | removed by the job owner when the job ends |
| ci/ | CI sandboxes: `TMPDIR=/home/fb31/Bayesian-Variable-Selection/_local/theory/ci` before `run_ci.py` (it uses tempfile.gettempdir()) | removed after each run |
| recorder/ | recorder dry-run clones, one per task: `recorder/<YYYYMMDD>-<task>/` | one at a time; removed when the task is done |
| logs/ | long-running helper logs worth keeping for a few days | pruned weekly |
| helpers/ | helper scratch that must outlive one command | removed at ticket close |
| records/ | **data of record** copied from NOTS scratch (purged after 14 days without access): theory_w2, theory_w3 / P6 outputs. Copied by Engineering (HQ-approved 11-15), checksum-verified; index + verification log below | kept; never deleted without the owner; later also on the owner's laptop |

Migration (2026-11-15): /home/fb31/bvs_tmp/{theory,ci} and the department's top-level bvs_tmp folders (recorder, W3-DIST,
W3-EDIT, W3-READER) move here when idle; bvs_tmp is then retired for the Theory Department.
NOTS: /home/fb31/SMC-BVS/_local/theory/ (+ ROOT/scratch → /scratch/fb31/SMC-BVS/; REORG 2026-11-25) — migration of
theory_w2/w3 and P6 outputs pending (idle data only; INDEX.md there).

## records/ log
- 2026-11-15: folder created for Engineering's checksum-verified copy of /scratch/fb31/theory_w2 and theory_w3 (P6).

| dataset | source (NOTS, original untouched) | files | bytes | manifest / checksums | copied | dept verification |
|---|---|---|---|---|---|---|
| records/theory_w2/ (Wave 2 compute: fam_X, loc/pk pilots, …) | nots:/scratch/fb31/theory_w2/ | 5,957 | 452,990,677 | MANIFEST_theory_w2.txt, SHA256SUMS_theory_w2_nots.txt (computed on NOTS) | 2026-11-15 ~20:44 CST, Engineering, rsync -a | 2026-11-15 independent `sha256sum -c`: 0 mismatches (logs/verify_w2_dept.txt empty); count and bytes match |
| records/w3_dist_numerics/ (W3-DIST numerics evidence: work/numerics/arrays/*.npz, work/F_numerics/out) | Owls clone /home/fb31/Bayesian-Variable-Selection/Theory_work/Wave3/W3-DIST/ (git-ignored) | 82 | 70546770 | SHA256SUMS_from_MANIFEST_R2.txt (hashes from MANIFEST_R2 c5cd9cdd) | 2026-11-16 05:50 CST, Theory Dept manager, rsync -a | sha256sum -c: all OK at copy |
| records/w3_rm2r_numerics/ (W3-RM2-R numerics evidence: numerics/arrays/ results_raw.csv, rows/*.rds) | Owls worktree ~/BVS-wt/W3-RM2-R/Theory_work/Wave3/W3-RM2-R/ (git-ignored; worktree removed 2026-11-25, residue in records unit reorg_20261125_owls/A1_wt_residue, desktop copy) | 345 | 394764 | SHA256SUMS_from_MANIFEST_R3.txt (hashes from MANIFEST_R3 b06a8588) | 2026-11-16 06:41 CST, Theory Dept manager, rsync -a | sha256sum -c: all OK at copy |
| records/theory_w3/ (Wave 3 compute incl. W3-P6 stage 1: s1_*, b1, b2, probe01, analysis) | nots:/scratch/fb31/theory_w3/ | 1,858 | 3,015,990 | MANIFEST_theory_w3.txt, SHA256SUMS_theory_w3_nots.txt | same | same: 0 mismatches (logs/verify_w3_dept.txt empty) |

Transfer notes: README_TRANSFER.md (Engineering). These Owls copies are the department's copy of record until the owner's
laptop route exists. NOTS originals stay in place until the department's NOTS move (post-freeze) — and are never the only copy.

- 2026-11-16: helpers/W3-AUDIT-C/ (track C proxies; Owls pilot + NOTS out/ log/ 231 files, sha256 231/231 by Engineering; NOTS jobs 2754535–2754540, 46.86 core-h). Internal; removed at ticket close.
- 2026-11-25 (owner order, executed by HQ on Owls) — DELETED `records/` (0.5 GB: theory_w2, theory_w3, w3_dist_numerics, w3_rm2r_numerics) and `legacy/` (5.1 GB: theory_campaign_202611, misc_20261125). The records/ rows above are history.
