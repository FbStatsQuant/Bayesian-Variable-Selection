# v3 transition: departments move from Owls to the owner's desktop (2026-12-02)

> **Superseded by `Docs/HQ/OWLS_HANDOFF/` (12-11).**

**Owner order (2026-12-02):** Owls is a shared cluster that keeps running out of memory and getting blocked. All
departments get a v3 thread on the owner's office desktop (DESKTOP-955G53S, T3 environment
`1fde6176-4453-43b0-82cc-70fda5110037`). "No new work, just a flawless transition." "Everything has to be in the repo."

SMC work stays **PAUSED** (owner, 2026-12-01; HQ_DECISIONS). The v3 threads only move state, check that their tools
work, and then hold.

## Roster

| department | v2 thread (Owls, retiring) | v3 worktree (desktop) | branch | manager |
|---|---|---|---|---|
| Engineering | `mcp:launch:81cb86a5…` | `C:\Users\felip\BVS-wt\ENGINEERING` | `exp/P1M` | Opus 5.5 high, Claude Work |
| Theory | `mcp:launch:9b7e3aec…` | `C:\Users\felip\BVS-wt\THEORY` | `dept/theory` (THM5 work on `dept/theory-thm5`) | Opus 5.5 high, Claude Personal |
| Writing | `mcp:launch:3533e1d6…` | `C:\Users\felip\BVS-wt\WRITING` | `writing/main` | Opus 5.5 high, Claude Personal |
| Lean | `mcp:launch:4f9b6721…` | `C:\Users\felip\BVS-wt\LEAN` | `lean/thm1` | Opus 5.5 high, Claude Personal |

The full v2 thread ids are in `Theory_work/Wave3/HQ_NOW.md` and in this file's history. The v3 ids are added below
once launched.

## State at the pause (GitHub tips, 2026-12-01)

- **Engineering** (`exp/P1M` bdddcb3c): 1M ladder done (SNR 3/2/1.5 exact, SNR 1 statistical failure; 2,002 of 3,000
  billed CPU-h). Reports written later than this tip (LADDER_RESULTS, START_MASS, THM5_DIAG_E1E2,
  THM5_DIAG_HELD_QUOTES, LABEL_AUDIT, SNR3_REPORT) live only in Owls `_local/engineering/reports/`. The 1M inputs on
  NOTS scratch are purged around 12-14; a decision on any SNR 1.5 re-run is due around 12-08 (owner). Postponed: the
  HYGIENE pass of 12-02.
- **Theory** (`dept/theory` abf4459d; `dept/theory-thm5` 8388ce8a): THM5 phase 1 rev 4 held, waiting on owner
  decisions; Theorem 4 (`dept/theory-smcthm`) paused until THM5 phase 2 locks.
- **Writing** (`writing/main` 128215d2): advisor brief v13 final; paper under LOCK v1.1. Nothing open.
- **Lean** (`lean/thm1` 68738284): Theorem 1 under LOCK v1.1, `check.sh` passes; waiting on the owner's statement
  sign-off.

## Phase 1: now (Owls not needed)

Each v3 manager, in its own worktree:
1. `git fetch`; confirm the branch matches `origin`. Read `POLICIES.md`, `Theory_work/Wave3/HQ_NOW.md`,
   `HQ_DECISIONS.md` (last entries), this file, and its own `DECISIONS.md`/`LOG.md`.
2. Make its toolchain work on the desktop and prove it with a no-new-work check:
   - Engineering: R and Python run the engine's test suite or smoke test; `ssh nots` works (one connection, read only:
     `squeue`/`quota`, nothing submitted).
   - Theory: whatever its scripts need (for example the CI `check` step) runs.
   - Writing: the paper and the advisor brief compile with the desktop's MiKTeX, matching the v2 outputs.
   - Lean: install the Lean toolchain (elan) for the user, fetch the mathlib cache, and `check.sh` passes on `lean/thm1`.
3. Write `TRANSITION_V3.md` in its department folder: what it checked, the results, and what still sits on Owls.
   Commit and push to its branch.

## Phase 2: when Owls answers again

HQ wakes each v3 manager when `ssh owls` works.
1. Read the whole v2 thread (`t3_thread_read`, environment `b18966a3-98dd-4510-a488-d5dfb1650daa`): open items,
   promises, scheduled tasks, anything not yet in a file.
2. Compare the Owls worktree with GitHub: commit and push any unpushed work from Owls to the same branch.
3. Copy everything the department owns on Owls (`_local/<dept>/`, the department's home folders) to the desktop,
   sha256-verified. Text records (reports, logs, notes, memos) go **into the repo** on the department branch. Data,
   paper PDFs, secrets and the owner's email never go into the repo (rule 11): those go to the git-ignored
   `_local/<dept>/` in the desktop worktree. Delete nothing on Owls.
4. Recreate on the desktop any scheduled task bound to the v2 thread, bound to the v3 thread. Disable the Owls copy.
5. Send the v2 thread one last message: "Retired; the v3 thread on the desktop took over. Start nothing." Then tell
   HQ; HQ settles it (owner order 2026-12-02: "settle all previous manager threads"). Never archive or delete it.
6. Update `TRANSITION_V3.md` to DONE and report to HQ in ≤ 5 lines.

## Rules during the transition

- No new research, compute or writing. Nothing on NOTS beyond read-only checks. Nothing deleted anywhere.
- Owls is used only to copy things out.
- Children only if the setup needs them (Sonnet/Haiku), effort at most high.
- Report to HQ (`mcp:4f1a2e12-7ac4-4619-9128-1469ea92eb2e`, environment `1fde6176-…`, `t3_thread_send` mode
  queue), at most 5 lines, at the end of each phase.

## Status

- **2026-12-02, Phase 1 DONE for all four departments:**
  - Engineering: `exp/P1M` babb8fa4. Engine core and tests pass; the file watcher needs POSIX, so it runs on NOTS/Owls only. NOTS SMC home offload is sha-verified, and NOTS home is at 63% after HQ cleared old T3 runtimes (owner OK).
  - Theory: `dept/theory` 177cec61. CI passes on the desktop; LOCK v1.1 merged to main at 581e3652.
  - Writing: `writing/main` 179bf17a. Paper 102 pp and brief 9 pp build; the brief is pixel-identical to v13.
  - Lean: `lean/thm1` 70e7a81a. Lean v4.35.0-rc2; `check.sh` passes in 32 min; no `.lean` file changed.
- All managers and agents are on Claude Work (owner, 2026-12-02).
- Phase 2 waits for Owls.
- **2026-12-03, Phase 2 DONE for all four departments; the transition is CLOSED.**
  - Nothing was unpushed on Owls.
  - All Owls files were copied to the desktop sha256-verified: Engineering 264,310 files (~9.4 GB), Theory 747, Writing (incl. v2 PDFs), Lean 131. Text records are in the repo on the department branches.
  - The desktop paper build matches v2 on all 102 pages.
  - Engineering's daily report was recreated DISABLED.
  - HQ commented out the SMC snapshot crons and the riboflavin @reboot relaunch on Owls; the backup is in Owls `_local/hq/cron_backup/`.
  - All v2 manager threads are settled.
  - Nothing was deleted on Owls.
- Owner order (12-03): every department now holds completely. No work until the owner says so.
