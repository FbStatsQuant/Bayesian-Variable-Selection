# Repo organization plan (audit of `main` at 0c0cc27d, 2026-12-02)

Author: repo organizer (sub-agent of HQ), branch `hq/repo-organize`. Read with `POLICIES.md` §5 and rule 11.
Tags: **SAFE** = a move, rename, index, pointer or link fix that changes no content meaning (done on this branch).
**NEEDS-HQ** = deletes content, changes a policy, touches a department's working files, affects the Lean build, or is
loaded by path by a script (not done; HQ rules).

Scope of the audit: all 12,302 tracked files (301 MB), checked with `git ls-files`, content hashes, a Markdown link
checker (5,609 `.md` files) and a secret/e-mail scan. Nothing outside the worktree was touched. Baseline CI
(`python Theory_work/INFRA/ci/run_ci.py --steps check` on origin/main): **PASS**, 553 claims, 0 ERROR, 437 WARN.

## 1. Map of the tree

| Path | Files | Purpose | Owner |
|---|---:|---|---|
| `README.md`, `POLICIES.md`, `POLICIES_CHANGES.md` | 3 | repo front page; company handbook v2.0 and its change list | HQ |
| `.github/` | 10 | `theory-ci.yml` workflow, PR template, 7 issue templates | HQ (Theory INFRA) |
| `.gitignore`, `.gitattributes` | 2 | hygiene; byte-preserve frozen trees (`Scripts/Campaigns/**`, `Docs/Theory/proofs/**`) | HQ |
| `Docs/` (top: `PLAN`, `THEORY`, `THEORY_PRIORITIES`, `SYNC_LATER`, `PUSH_CHECKLIST`) | 5 | master plan and theory status of the 2026-11-02/03 refresh (historical, see §2) | HQ |
| `Docs/HQ/` | 7 | the OLD repo-based HQ: bootstrap, rules, ops facts, decisions D1-D94, status; plus the newest `V3_TRANSITION.md` | HQ |
| `Docs/Campaigns/2026-10-28_New_Campaign/` | 5 | New Campaign charter, plan, decisions (snapshot) | HQ (record) |
| `Docs/Experiments/P1M/` | 191 | p = 10^6 project: brief, spec, ledger, logs, g0/rerun2400 bundles | Engineering |
| `Docs/Writing/` | 220 | chapter and paper: briefs, assignments, manuscript/, results/, reviews/ | Writing |
| `Docs/Theory/` | 361 | pre-Wave theory archive: THEORY.tex, theorems T01-T36, `proofs/` (frozen, `-text`), one-pagers, `legacy_pre_v3/` | Theory (archive) |
| `Docs/Methodology/` | 10 | METHODOLOGY_v3 (+ sha256), SPEC_anyXY_v2, MASTER methodology and plan | HQ (record) |
| `Docs/Records/` | 22 | run records, GH handoff plans, status briefing 2026-10-28, `DATA_INDEX.md`, v2.1 README | HQ (record) |
| `Docs/History/`, `Docs/Literature/` | 16 / 10 | earlier campaigns; benchmark and competitor literature notes | HQ (record) |
| `Theory_work/` | 9,409 | the theory program (below) | Theory |
| `Theory_work/INFRA/` | 366 | claim registry, lifecycle, CI (`ci/`), tools, issues, paper assembler | Theory (INFRA) |
| `Theory_work/Wave3/` | 2,982 | current program: `PROGRAM`, `PROTOCOL_v4`, tickets `W3-*`, `API_AUDIT/`; ALSO the HQ files `HQ_NOW`, `HQ_DECISIONS`, `HOLDS`, `WATCHDOG` | Theory + HQ |
| `Theory_work/Wave1`, `Wave1C`, `Wave2` | 300 / 2,575 / 1,278 | closed waves (GEN/N1/N3/PXN; closure chapter and C-ENG evidence; factor designs, APP, SIM) | Theory (closed) |
| `Theory_work/Dept/` | 615 | Theory department's working area: brief, queue, log, proofs_fix, research, song_assumptions | Theory |
| `Theory_work/State_of_Project/`, `Pause_2026-11/` | 105 / 8 | SoP v1.0/1.1; notes from the 2026-11 pause | Theory |
| `Theory_work/Old_Projects/` | 1,178 | legacy HQ snapshots and transcripts (archive) | HQ (archive) |
| `Lean/` | 53 | Lean 4 project (`SmcBvs`, lakefile, `CP1/CP2`, STATUS) | Lean |
| `Scripts/SMC_BVS/` | 443 | method code v3.x (`core/`), `engine_v4/`, build, tests, NOTS runner | Engineering |
| `Scripts/Campaigns/` | 1,071 | frozen New Campaign tree (manifest-verified) | Engineering (frozen) |
| `Scripts/Benchmarks/`, `Exact/`, `Data_generators/`, `Archive/`, `Tools/` | 186 / 40 / 5 / 20 / 3 | competing methods; exact references; generators; archived bench scripts; `prepush_scan.sh` | Engineering |
| `Results/` | 209 | final summary tables only (New Campaign, benchmarks n=200, v3 production, p500 comparison) | Engineering (record) |
| `Papers/` | 1 | `Core_bibliography/INDEX.txt`; all PDFs are git-ignored | Writing |
| `Others/` | 1 | `.gitkeep` only | none |

## 2. Problems and fixes

### 2.1 Rule 11 (public repo)

| # | Finding | Fix | Tag |
|---|---|---|---|
| R11-1 | **Owner's e-mail** in the author header of `Theory_work/Wave3/W3-EDIT/reviews/S1b_diff.patch:2` (`Author:` line of a `git format-patch` header). Also present in the **git history**: every commit author is the owner's rice.edu address. | Redact line 2 of the patch (a Theory file); history cannot be cleaned without a rewrite, which §5 forbids. Owner decision whether the history exposure matters. | NEEDS-HQ |
| R11-2 | Login `fb31@nots.rice.edu` (NetID, not an address) at `Docs/Experiments/P1M/machines/NOTS_HYGIENE_INVENTORY.md:241`; `/home/fb31`, `/scratch/fb31` paths in many files (reported as INFO by `Scripts/Tools/prepush_scan.sh`). | Accept as functional, or redact in new text. | NEEDS-HQ |
| R11-3 | Windows user path `C:\Users\felip\...` appears in 576 files (review logs, scripts); 38 files carry T3 thread ids (several are POLICIES-mandated); 11 files have private IPs. None is a secret. | Informational; new text should avoid it. | NEEDS-HQ (info) |
| R11-4 | **Paper PDFs: no third-party paper PDF is tracked** (`Papers/**/*.pdf` is ignored; `Papers/Core_bibliography` holds only `INDEX.txt`). The 51 tracked PDFs are OUR OWN compiled documents: 20 manuscript drafts under `Docs/Writing/manuscript/`, 10 locked proofs under `Docs/Theory/proofs/`, other Writing PDFs (5 assumptions, 5 results, 2 methodology), SoP v1.0/v1.1 (5 MB), briefings, `THEORY.pdf`. Rule 11 says "paper PDFs"; HQ must rule whether our own manuscript drafts count (they are the owner's unpublished work; `Papers/Own_work/` is ignored for that reason). | Rule on it; if they count, move to ignored storage and keep `.tex` only. | NEEDS-HQ |
| R11-5 | **Data tracked.** Third-party data: `Theory_work/Wave2/W2-SIM/X/data/riboflavin_L.csv` (6.9 MB) and `Theory_work/Wave2/W2-APP/data_diag/downloads/hdi/hdi/data/riboflavin.RData` (a downloaded R-package file). Bulk numerics: `Theory_work/Wave2/W2-FAC-XA/numerics/` (`N2_sufficient_stats.npz` 16.5 MB, `N2_scans.jsonl` 13.9 MB, `N1/N2_scans.csv`, `*_raw.jsonl`), `Theory_work/Wave2/W2-FAC-PKA/research/P01/trace_*.json` (3.3 MB each), `Theory_work/Wave3/API_AUDIT/*/requests.json` (4.6 + 2.3 + 1.5 MB), `Scripts/SMC_BVS/engine_v4/tests/fixtures/**/*.f64` (test fixtures, up to 4.7 MB). 25 data files exceed 1 MB. | Rule which are "data" vs small evidence; move bulk to ignored storage with a pointer in `Docs/Records/DATA_INDEX.md`. | NEEDS-HQ |
| R11-6 | **Secrets: none found.** Pattern scan (private keys, `ghp_`/`github_pat_`/`sk-ant-`/AWS shapes, `password/token/api_key = value`) over all text files: 0 hits. | none | OK |

### 2.2 Stale or superseded docs without a pointer to the successor

| # | Finding | Fix | Tag |
|---|---|---|---|
| ST-1 | `Docs/HQ/BOOTSTRAP.md`, `RULES.md`, `OPS_FACTS.md`, `STATUS.md` are the OLD repo-HQ docs (2026-11-02/03). `POLICIES.md` v2.0 and `Theory_work/Wave3/HQ_NOW.md` supersede them, but nothing says so, and the root README still sends readers to them as "how HQ runs". | Add a one-line banner under each title and an index `Docs/HQ/README.md`; README start-here table points to POLICIES first. | SAFE |
| ST-2 | `Docs/PLAN.md` and `Docs/PUSH_CHECKLIST.md` describe the state of 2026-11-03 (HEAD `c4ef0dc`, "everything uncommitted"); `Docs/SYNC_LATER.md` is marked DONE. No pointer to the current program. | Banner pointing to `POLICIES.md`, `Theory_work/Wave3/PROGRAM.md`, `HQ_NOW.md`; `Docs/README.md` status table. | SAFE |
| ST-3 | `Docs/THEORY.md`, `Docs/THEORY_PRIORITIES.md` ("frozen 2026-10-28") and `Docs/Theory/*` predate the Wave 1-3 registry (`Theory_work/State_of_Project`, `INFRA/registry`). They are historical; the registry is current. 52 and 35 files reference them, so they cannot move. | Status table in `Docs/README.md` (historical; current = registry + `Theory_work/README.md`). Content untouched. | SAFE |
| ST-4 | Two HQ homes: old `Docs/HQ/` and the live HQ files inside `Theory_work/Wave3/` (`HQ_NOW.md`, `HQ_DECISIONS.md`, `HQ_HANDOFF_V2.md`, `HQ_ADVISORS_2026-11-28/`, `HOLDS.md`, `WATCHDOG.md`). CI's `paths-ignore` and POLICIES reference the Wave3 paths. | Pointers in both indexes now. Moving the live HQ files to `Docs/HQ/` needs a CI, POLICIES and department-brief update. | NEEDS-HQ |

### 2.3 Misplaced or duplicate files

| # | Finding | Fix | Tag |
|---|---|---|---|
| D-1 | 907 byte-identical groups (2,764 extra copies). Most are intentional frozen evidence copies: `Theory_work/Wave1C/C-ENG/numerics/existing_suite/*/seed_*/sources/` (27 identical copies of the prototype), `core_copy/` dirs, `Scripts/Campaigns/**` vendor copies, `Docs/Theory/proofs/**` vs `W3-T03ACC/sources`. | Leave (manifest-hashed or frozen). | OK |
| D-2 | Non-intentional duplicates worth deleting: (a) `Docs/Campaigns/2026-10-28_New_Campaign/DECISIONS.md` == `Docs/HQ/DECISIONS.md`; (b) `Docs/Writing/from_theory/*` (18 files) == `Theory_work/Dept/writing_answers/*`; (c) `Theory_work/Wave3/REVIEW_S3_HQ_OWNER_2026-11-28.md` == `Wave3/HQ_ADVISORS_2026-11-28/REVIEW_S3_HQ_OWNER_2026-11-28.md`; (d) `Theory_work/Dept/pre_lean_cards/*` (12) == `Wave3/PRE_LEAN_PASS/*/FABLE_CARD.md`; (e) `Docs/Theory/proofs/COLLECTED_PROOFS_v2.tex` and `Docs/Methodology/MASTER_Methodology_and_Plan/*.{tex,md}` also sit in `Old_Projects/.../branch_snapshots` (about 1.3 MB); (f) reviewer `*_scratch*` rerun outputs equal to the committed numerics or to each other (dozens of small files, e.g. `W3-POST/reviews/C2_scratch_astra` vs `C3_scratch_astra`). | Delete one side or replace with a pointer. Deletes content in department folders. | NEEDS-HQ |
| D-3 | 11 byte-identical duplicate PDF pairs in `Docs/Writing/` (`manuscript.pdf` = `manuscript_A5final_famc_2026-11-17.pdf`, `owner_review.pdf` = `manuscript_owner_review_2026-11-23.pdf`, `spec.pdf`, `theory_slides.pdf`, `short/`, `methodology/`, `results/`, `results_v2/`, `assumptions/`; about 8 MB). Related to R11-4. | Keep the dated name, drop the alias. | NEEDS-HQ |
| D-4 | Department folders live in four places with no common rule: Theory `Theory_work/Dept`, Engineering `Docs/Experiments/P1M`, Writing `Docs/Writing`, Lean `Lean/`. `Dept` is ambiguous (it is Theory's). Moving them breaks active branches (`exp/P1M`, `dept/theory*`, `writing/main`, `lean/*`) and the briefs listed in POLICIES §9. | Keep; document in `Docs/README.md`/`Theory_work/README.md`. Reconsider after the v3 migration settles. | NEEDS-HQ |

### 2.4 Inconsistent names

| # | Finding | Fix | Tag |
|---|---|---|---|
| N-1 | Mixed date styles: `2026-10-28_New_Campaign`, `PAPER_SELECTION_20261028`, `L_20261102`, `Pause_2026-11`, `HQ_ADVISORS_2026-11-28`, `manuscript_..._2026-11-17`. Mixed case/ordering: `Wave1C` vs `Wave2` vs `Wave3`; `W2-FAC-PK` vs `W2-FAC-PKA`; `Theory_work` vs `Old_Projects`; `Dept`. | Convention for new folders (`YYYY-MM-DD` suffix, `W<n>-<TICKET>`) belongs in POLICIES; renaming existing paths breaks manifests, registry entries and hundreds of links. | NEEDS-HQ |
| N-2 | `Docs/Records/README_v2_1_layout.md` is "the previous README" under a version-specific name. | Referenced by 5 files; keep, now indexed in `Docs/README.md`. | SAFE (indexed) |

### 2.5 Empty and near-empty folders

| # | Finding | Fix | Tag |
|---|---|---|---|
| E-1 | `Others/` holds only `.gitkeep`; the README calls it a "legacy holding area (no new material)". 28 files mention `Others/`. | Remove folder and the mentions, or keep as is. | NEEDS-HQ |
| E-2 | `Papers/` holds only `INDEX.txt` (PDFs are ignored by design). It had no README. | Add `Papers/README.md` explaining the ignore rule. | SAFE |
| E-3 | 191 directories have a single tracked file (e.g. `Theory_work/Wave3/W3-SCALE`, `Wave3/tools`, `Lean/SmcBvs/{Assumptions,Scale,Size}`, `Docs/History/HQ`, `Results/2026-10-28_New_Campaign/runs`). | Leave; they are ticket or module folders. `Lean/` is not to be touched. | OK |

### 2.6 Stray build outputs and temp files tracked

| # | Finding | Fix | Tag |
|---|---|---|---|
| T-1 | `Theory_work/Dept/song_assumptions/logs/.rc_log_*.txt` (5 hidden agent-scratch copies of the neighbouring `*.txt`). POLICIES §7 says scratch belongs in `.rc_tmp/`. | Delete the `.rc_log_*` copies. | NEEDS-HQ |
| T-2 | `Theory_work/Wave3/W3-SCR/numerics/n2_out/*.err` (16 stderr dumps), `Theory_work/Wave1C/C-GROW/numerics/*.pkl` (5), `W3-DIST/work/F_numerics/out/*.pkl` (4), `Wave1C/C-PACK/numerics/R34_*.png` (7), `Docs/Writing/manuscript/slides/theory_slides.snm`. Outputs of ticket scripts, referenced by tickets. | Leave unless HQ wants them out. | NEEDS-HQ |
| T-3 | `Theory_work/INFRA/registry/events.log` (1.4 MB, append-only, read by `bvsreg.py` by path). | Leave. | NEEDS-HQ |
| T-4 | `Scripts/Campaigns/**/tests/logs/*.log`, `*.out`, `.err` fixtures: ledgered evidence of the frozen campaign (see `.gitignore` exceptions). | Leave. | OK |
| T-5 | `.gitignore` gaps: no `.rc_tmp/` (mandated scratch dir), no CI output dirs (`Theory_work/INFRA/ci/out/`, `ci_out/`), no OS/editor junk (`.DS_Store`, `Thumbs.db`, `*.swp`, `*~`, `.idea/`, `.vscode/`), no `.pytest_cache/`, `.ipynb_checkpoints/`, `*.bak`, `*.tmp`, `*.pem`/`*.key`. | Add them. | SAFE |
| T-6 | `*.pkl`, `*.npz`, `*.RData`, `*.f64` are not ignored although several large ones are tracked (R11-5). | A new ignore rule would hide legitimate test fixtures; HQ decides. | NEEDS-HQ |

### 2.7 Broken relative Markdown links

The checker finds 1,561 unresolved links in 5,609 files. Triage:
- **1,257** are absolute Windows/Linux paths inside review logs (historical text, not links).
- **86** are mathematics parsed as links (`D_{S0}/D_S`, `1+c`, `p-k`).
- **218** are real relative paths: 142 in `Theory_work/Old_Projects` (snapshots of files never committed), 37 in `Theory_work/Wave3` (math), 4 in `Theory_work/Dept` (`t3-thread://` ids), 10 in `Docs/Theory/proofs/T21..T27` `FINAL_REPORT.md` (point to `proof/PROOF_v*.tex` and `helpers/` folders that were never committed), 9 in `Docs/Methodology/MASTER_Methodology_and_Plan` (`evidence/`, `deployment_*/` never committed), 4 in `Scripts/Campaigns/.../bench_v2/tests/TEST_REPORT.md` (point to a benchmark tree outside the repo), 1 in `Docs/Literature` (`READING_LEDGER.md` missing).
- Only 11 have a unique same-named file elsewhere in the repo; those are in frozen or manifest-hashed records (`Docs/Methodology/MASTER...`, `Docs/Theory/proofs/`, `Old_Projects/` snapshots), where a link edit would alter a frozen record.

| # | Finding | Fix | Tag |
|---|---|---|---|
| L-1 | Links to files never committed (list above). | Leave the frozen records; record the gap. A Docs README note says those artifacts are off-repo. | NEEDS-HQ |
| L-2 | Links in department working files (`Theory_work/Wave3`, `Dept`, `Docs/Writing`, `Docs/Experiments`): 1,100+ (almost all absolute-path citations). | Not touched. | NEEDS-HQ |
| L-3 | Every link in the root README and in the index files added by this branch resolves (checked, see §3). | done | SAFE |

### 2.8 README and index files missing or out of date

| # | Finding | Fix | Tag |
|---|---|---|---|
| I-1 | Root `README.md` layout omits `Theory_work/`, `Lean/`, `POLICIES.md`, and points to the old HQ docs. | Refresh Start-here and Layout. | SAFE |
| I-2 | No index for `Docs/`, `Docs/HQ/`, `Docs/Theory/`, `Theory_work/`, `Scripts/`, `Results/`, `Papers/`, `Theory_work/Old_Projects/` (only the sub-trees have READMEs). | Add short READMEs. | SAFE |
| I-3 | Department folders `Docs/Experiments/P1M`, `Docs/Writing`, `Theory_work/Dept`, `Theory_work/Wave3`, `Lean` have BRIEF/LOG but no README, or are active working areas. | Not touched (active branches). Listed in the indexes. | NEEDS-HQ |

## 3. Execution on this branch (SAFE only)

Commits, grouped by theme (details in `git log hq/repo-organize`):
1. `.gitignore` additions (T-5).
2. Index READMEs (I-2, E-2, N-2, ST-3, ST-4).
3. Root README refresh (I-1).
4. Status banners on superseded top-level docs (ST-1, ST-2).
5. This plan.

No file was moved or deleted: every candidate move was either a department working file, a frozen or hash-manifested
record, or referenced by more than ten files (`Docs/PLAN.md` 25, `Docs/THEORY_PRIORITIES.md` 52, `Docs/HQ/STATUS.md`
24, `Others/` 28). Checks: CI `check` step result versus baseline and link check of the touched files are in the
final report to HQ.

## 4. NEEDS-HQ summary

R11-1 redact e-mail in `S1b_diff.patch` (and decide on commit-author history); R11-2/R11-3 path and NetID hygiene;
R11-4 own PDFs vs rule 11; R11-5 tracked data (riboflavin, W2-FAC-XA numerics, requests.json); D-2/D-3 duplicate
deletions; D-4 department folder homes; ST-4 move live HQ files into `Docs/HQ/`; N-1 naming convention; E-1 `Others/`;
T-1/T-2/T-3/T-6 tracked temp and output files and the `*.pkl/*.npz` ignore policy; L-1/L-2 links to never-committed
files; I-3 READMEs for active department folders.

## 5. HQ rulings (2026-12-02)

The owner's order for this period is "no new work, just a flawless transition". So nothing in a department folder is moved or deleted while the v3 transition is open.

- **R11-1:** the owner's e-mail is redacted in the tree: 5 files, including 4 in `Old_Projects/New_BVS_Headquarters` that the audit missed. Git history keeps it as the commit author; that is queued for the owner.
- **R11-2, R11-3:** accepted as functional. New text avoids personal paths where it can.
- **R11-4 (our own manuscript PDFs, public):** queued for the owner.
- **R11-5 (tracked data):** kept. These are evidence for tickets and registry entries. No new ignore rule for `*.pkl/*.npz/*.RData`, because it could hide new records silently.
- **D-2, D-3, T-1 (duplicates, `.rc_log_*`):** approved in principle. Done after the v3 transition closes, one department at a time, by that department on its own branch.
- **ST-4, D-4, N-1, E-1, T-2, T-3, T-6, L-1, L-2, I-3:** keep as is. Revisit after the transition.
