# Theory Department: v3 transition (Owls → owner's desktop)

Status: **DONE.** Phase 1 2026-12-02; Phase 2 2026-12-03 (§5). Theory holds completely (owner order 12-03).
Order: `Docs/HQ/V3_TRANSITION.md` (main). SMC work is PAUSED (owner, 12-01); Theory holds. No new work.

- v3 manager: "SMC - Theory Department v3", Opus 5.5 high, Claude Personal, desktop DESKTOP-955G53S
  (environment `1fde6176-4453-43b0-82cc-70fda5110037`), worktree `C:\Users\felip\BVS-wt\THEORY`, branch `dept/theory`.
- v2 manager (retiring): `mcp:launch:9b7e3aec8c798b6db80b42cfd9a4c8a8235538d4ae909a408a45a6c955c7b3b9` on Owls
  (environment `b18966a3-98dd-4510-a488-d5dfb1650daa`), worktree `/home/fb31/Bayesian-Variable-Selection/_wt/THEORY-DEPT`
  (old path `/home/fb31/BVS-wt/THEORY-DEPT`, symlinked).

## 1. Phase 1 checks (desktop)

| check | result |
|---|---|
| `git fetch`; `dept/theory` = `origin/dept/theory` | OK, both abf4459d; tree clean |
| `dept/theory-thm5` (THM5, HELD) | on origin at 8388ce8a (no local branch needed) |
| `dept/theory-smcthm` (Theorem 4, HELD) | on origin at 159dc36d |
| Read: POLICIES v2.0, HQ_NOW, HQ_DECISIONS (to 12-01 pause), V3_TRANSITION, Dept DECISIONS/LOG/HANDOFF_V2 | done |
| Theory CI, stdlib steps `manifests,check,paper` (Python 3.15, as CI says they are stdlib-only) | **PASS** (exit 0): 27 accepted manifests verify, 0 FAIL; check.py 553 claims, 0 ERROR (437 WARN, 145 INFO); paper blocks current |
| Theory CI, all CI steps `manifests,check,paper,falsify,cite` (Python 3.13 venv with the pinned `requirements-ci.txt`; W1-N3 `sm_harness.exe` built with the desktop's MinGW g++ 16.2) | manifests/check/paper/cite **PASS** (cite: every MISS count unchanged); falsify 50/52 PASS, 2 TIMEOUT at the 120 s cap (`W1-GEN/numerics/e2_lh_exact.py`, `e4_adversarial.py`; the desktop was loaded: falsify took 1109 s vs ~5 min on GitHub) → run EXIT 1 on timeouts only. Re-run without the cap in a scratch copy: both rc 0 in ~40 s; `E2_summary.{json,md}` and `E4_summary.{json,md}` byte-identical to the committed files (ignoring CRLF); the per-row raw CSVs differ in some values (not checked column by column, summaries unaffected). Verdict: toolchain works; no result discrepancy found |
| Same CI on GitHub (main, scheduled 2026-12-02 run 46842160466) | success |

Desktop toolchain (all local, nothing committed):
- CI venv: `_local/theory/venv-ci313` (git-ignored; Python 3.13 + numpy 2.3.4, scipy 1.16.3, mpmath 1.3.0,
  sympy 1.14.0, pandas 2.3.3, scikit-learn 1.7.2).
- Run: `PYTHONUTF8=1 BVS_NUMERICS_PY=<venv python> PYTHONPATH=Theory_work/Wave1/W1-N3/numerics <venv python>
  Theory_work/INFRA/ci/run_ci.py --steps manifests,check,paper,falsify,cite --out <scratch dir>`.
- `Theory_work/Wave1/W1-N3/numerics/sm_harness.exe` built by `sh build.sh` (git-ignored `*.exe`).

## 2. Theory branches and worktrees that existed on Owls

From git and LOG.md only; Phase 2 confirms against the Owls disk.

**Department worktree.** `/home/fb31/Bayesian-Variable-Selection/_wt/THEORY-DEPT` on `dept/theory` (last LOG commit
abf4459d is on origin).

**Task-lead worktrees (11-28 onward; created by delegate isolation, exact Owls paths not recorded in files).** All
branches are on origin:

| branch | tip | task | merged |
|---|---|---|---|
| `dept/theory-w2-D` | 98ea8ec3 | Lead-D, Thm D | main |
| `dept/theory-w2-M` | 697f2674 | Lead-M, Thm M + Cor M1 | main |
| `dept/theory-w2-S` | 6e9a0c68 | Lead-S, Thm S + Cor S1 | main |
| `dept/theory-proofsfix` | bcd6d55a | Lead-P, Appendix B F1–F18 | main |
| `dept/theory-proofsfix2` | c528ea6e | Lead-Q, G1–G10 | main |
| `dept/theory-explore-s` | e035bb89 | Lead-G, growing sparsity | main |
| `dept/theory-explore-noA6` | 2b575bdc | Lead-B, cancelled (A2 not A6) | not merged (cancelled; keep) |
| `dept/theory-a6snr` | 97b9b890 | Lead-K, LOCK v1.1 | `dept/theory` only (see §3, item 6) |
| `dept/theory-smcthm` | 159dc36d | SMC-THM Maker-Fable, Theorem 4 (PAUSED) | no (held) |
| `dept/theory-smcthm-astra` | 3b8138cf | SMC-THM Maker-Astra handoff (unreviewed) | no (held) |
| `dept/theory-thm5` | 8388ce8a | THM5 lead, phase 1 rev 4 (HELD) | no (held) |
| `dept/theory-thm5-fable` | a73d5171 | THM5-Fable (PROOF_PLAN rev 2) | no (held) |
| `dept/theory-thm5-astra` | 816ecec1 | THM5-Astra (shell certificate) | no (held) |

**Wave 3 ticket worktrees (11-12 to 11-18), under `/home/fb31/BVS-wt/`.** Named in LOG/notes: W3-AUDIT, W3-D2,
W3-D3, W3-D5P, W3-DIST, W3-EDIT, W3-MISR-R, W3-PATH, W3-PSHARP-R, W3-READER, W3-RM2, W3-RM2-R, W3-SCR-R2,
W3-START, W3-START2-R, W3-T03ACC, PSMC-S0, RECORDER, RECORDER2, ci-cite-cwd (branch `infra/ci-cite-cwd`). Their
branches (`theory/W3-*`, 129 `theory/*` on origin) all predate the 11-17 freeze; 113 are not ancestors of main
(not checked one by one; no work on them since the freeze). Phase 2 checks each Owls worktree for unpushed commits.

**Other Owls folders Theory owns** (Phase 2 copies; text records into the repo, PDFs/data to `_local/theory/`):
- `/home/fb31/SMC_Theory_Department/`: `INDEX.md`, `records/`, `recorder/` (e.g. `STATE_2026-11-16.md`), `ci/`,
  `tmp/` (recorder tools, dry-run tables, `sol62ab/`), `TH_PREP/`, `SMC_LIT/`, `BENCH_DESIGN/`, `BENCH_METHODS/`;
  paper PDFs in `refs/`, `SMC_LIT_papers/`, `BENCH_DESIGN_papers/`, `BENCH_METHODS_papers/` (never into the repo).
- `/home/fb31/bvs_tmp/theory/`, `/home/fb31/scratch_recorder` (scratch; check for anything of record).
- `_local/theory/` in the Owls root clone, if any.
- Inputs owned by others, read by Theory (not Theory's to copy): `_local/hq/thm5_api1/`, `_local/hq/smcthm_api1/`,
  `_local/hq/A6_REVIEW_2026-12-01.md`, `_local/hq/GAUSS_JOINT_2026-12-01.md` (HQ);
  `_local/engineering/reports/THM5_DIAG_E1E2.md`, `LABEL_AUDIT_20261201`, `thm5_diag/` (Engineering).

**Scheduled tasks.** The Theory heartbeat and daily report were disabled by HQ on 11-20 and not re-created (HANDOFF_V2).
Lead-K's one-off scheduled resume was deleted (LOG 12-01). Phase 2 confirms none remain bound to the v2 thread.

**Desktop side (for the record).** Theory worktrees on the desktop (`BVS-wt/W3-*`, `.t3/worktrees/...`,
`BVS-infra`, `BVS-wt/INFRA-R04`) have no commits missing from origin or main.

## 3. Open items waiting on the owner

1. **Resume of SMC work** (owner pause, 12-01). Until then Theory holds; nothing starts.
2. **THM5 phase 1, rev 4** (`dept/theory-thm5` 8388ce8a, `Theory_work/Dept/thm5/PHASE1.md`): owner approval of
   Decision 1 (the form of Theorem 5), Decision 2 ((H-visit) as a measured run hypothesis), Decision 3 (route A;
   E1 refuted route B on all 28 fits). Phase 2 (provers vs council) starts only on that approval.
3. **THM5 data asks (GO needed):** (a) static 2–3-null scan extension (no run); (b) S1/S2 logged re-run
   (< 10 CPU-h). 903 island-1 re-run held until (a); **decision by ~12-08** (1M inputs on NOTS scratch purge ~12-14).
   E3, E4 and the 16-island run are not needed.
4. **Papers to fetch (owner):** Hoeffding (1963, JASA; load-bearing for THM5 (b)), Boucheron–Lugosi–Massart (2013),
   Yang–Wainwright–Jordan (2016); page numbers only for Griffin (2021) and HTT (2020).
5. **Theorem 4** (`dept/theory-smcthm` 159dc36d): paused until THM5 phase 2 locks; then one fix-only council check
   (R2), then the owner's greenlight.
6. **LOCK v1.1 not on main yet:** `dept/theory` (incl. merge 5fdaaad4 of `dept/theory-a6snr`) is 33 commits ahead
   of main. Merge to main is HQ's call (POLICIES rule 11); flagged here, nothing done.
7. **Later, owner's call (no task now):** whether the heteroskedastic counterexample becomes a proposition (Maybe
   list); A6 via Yang–Wainwright–Jordan (2016); `Theory_work/FOLLOW_UPS.md` items (growing-s backup proofs, A9′/A10,
   C_sel, bounded-l1 density after the Lean minimisation); older queued items from HANDOFF_V2 (MIS_KL rider,
   large-scale design survey).
8. Internal, no owner action: carry the Grünwald–van Ommen "misspecified noise" wording into the next lock revision.

## 4. Phase 2 checklist (as ordered)

Read the whole v2 thread; compare `_wt/THEORY-DEPT` and every lead/ticket worktree with origin and push unpushed
work to the same branch; copy §2's folders sha256-verified (text → repo on `dept/theory`, PDFs/data → `_local/theory/`);
recreate any scheduled task bound to the v2 thread; send the v2 thread "Retired; the v3 thread on the desktop took
over. Start nothing."; mark this file DONE; ≤ 5 lines to HQ. Delete nothing on Owls.

## 5. Phase 2 results (2026-12-03, Owls reachable; one multiplexed ssh connection, all reads under nice/ionice)

- **Main first.** `origin/main` (c4e30d11) merged into `dept/theory` (8436bdf4); LOCK v1.1 already on main (581e3652).
- **Unpushed work on Owls: none.** `git worktree list` on the Owls clone shows `_wt/THEORY-DEPT` (`dept/theory`
  abf4459d) and 13 `.t3/worktrees/...` on `dept/theory-*` (§2 table; plus `dept/theory-smcthm-fable` at 159dc36d =
  `origin/dept/theory-smcthm`): every one has 0 commits ahead of origin and a clean tree. 11 `t3/review-*`/`t3/check-*`
  reviewer worktrees and local-only `theory/F-PXN`, `theory/LH-LOCK`, `theory/W3-POST2-diff`, plus the `.rc_tmp`
  detached heads (2f9c39c6, c4255bef, 0fd2cb7c, fdfd00c9) all point at commits already on origin branches. The Wave 3
  ticket worktrees under `/home/fb31/BVS-wt/` no longer exist (removed 11-25); `bvs_tmp/` and `scratch_recorder` are
  gone; `SMC_Theory_Department/` now holds only `TH_PREP/` (the rest moved to `_local/theory/` on 11-25).
- **Copy (sha256 747/747 OK).** Owls `_local/theory/` (245 MB, 737 files), `SMC_Theory_Department/` (8 files) and the
  two git-ignored logs in `_wt/THEORY-DEPT/Theory_work/Dept/song_assumptions/logs/` → desktop
  `_local/theory/from_owls/` (git-ignored; Owls paths kept; manifest `SHA256SUMS_owls.txt` computed on Owls).
  Nothing deleted or moved on Owls.
- **Text records into the repo.** 44 of 51 text records were already in git byte-for-byte (BENCH_DESIGN, BENCH_METHODS,
  SMC_LIT notes/search, TH_PREP). The 7 that were not are now in `Theory_work/Dept/owls_records/`: `_local/theory`
  `INDEX.md`, BENCH_DESIGN `REPORT_BODY.md` and `REPORT_BODY.pre_check.md`, two W3-START2-R run logs, two
  song_assumptions e9 logs (renamed `.log.txt`; `*.log` is git-ignored). PDFs (155), CSV/TSV data and the W3-AUDIT-C
  job logs stay in `_local/theory/from_owls/` only (rule 11). No secrets or owner email found in the text files.
- **Not Theory's, not copied:** `_local/papers/` (shared library), `_local/hq/`, `_local/tmp/astraB`, `astraF` (HQ Astra
  scratch, 11-25), `_local/engineering/`.
- **v2 thread** (`mcp:launch:9b7e3aec…`) read: last runs 12-01 (THM5 rev 3/E1 outcome → HQ; owner pause). Nothing open
  beyond §3; no promise or pending task not already in LOG/§3. It was already **settled** (2026-12-03 19:02Z) before
  this phase. Retirement message sent (below).
- **Scheduled tasks:** none bound to the v2 thread. The old Theory thread's (`21e33dae…`) heartbeat, daily report and
  S4 ping are disabled; nothing to recreate. **Owls crontab** still runs HQ's `snapshot_ticket.sh THEORY-DEPT …
  dept/theory` every 15 min: HQ's job, left for HQ.
