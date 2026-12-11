# Lean Department: v3 transition (Owls → owner's desktop)

> **Superseded by `Docs/HQ/OWLS_HANDOFF/` (12-11).**

Plan: `Docs/HQ/V3_TRANSITION.md` (origin/main). The v3 manager runs in `C:\Users\felip\BVS-wt\LEAN`, branch
`lean/thm1`. SMC work is PAUSED. Theorem 1 (LOCK v1.1) is waiting on the owner's statement sign-off; the
fidelity council and the `lean-thm1-original` freeze tag come after that.

## Phase 1: DONE (2026-12-02)

| check | result |
|---|---|
| `git fetch`; `lean/thm1` = `origin/lean/thm1` | yes, both at 68738284 |
| Read POLICIES.md, HQ_NOW.md, HQ_DECISIONS.md (last entries), V3_TRANSITION.md, Lean/DECISIONS.md, Lean/LOG.md, Lean/STATUS.md | done |
| elan | elan 4.5.0 in `%USERPROFILE%\.elan` (already on the desktop for another project); `%USERPROFILE%\.elan\bin` added to the user PATH |
| Toolchain (pinned in `Lean/lean-toolchain`) | `leanprover/lean4:v4.35.0-rc2`: Lean 4.35.0-rc2 (x86_64-w64-windows-gnu, commit 11acb17ec6b0), Lake 5.0.0-src+11acb17 |
| Mathlib | rev 065356127b1d (lake-manifest), `lake exe cache get`: 8915 files downloaded and unpacked, 755 s |
| `Lean/scripts/check.sh`, final mode, Git Bash | **CHECK PASSED (final mode)** in 1941 s (≈ 32 min) on 8 logical cores: build 9000 jobs OK; 0 `sorry`/`admit`/`native_decide`/`axiom`; `#print axioms` of `thm_th_dist` and `thm_th_dist_window` = `propext, Classical.choice, Quot.sound`; 70 build warnings (deprecations/linters, no errors) |
| `.lean` files | none changed |

**One tooling change.** `check.sh` has a Windows fallback: Git Bash has no `taskset` (the build then runs under
`nice -n 10` alone), and `grep -P` needs a UTF-8 locale (`LC_ALL=C.UTF-8`, set only on msys/cygwin). Linux behaviour is
unchanged. How to run it on the desktop: `export PATH="$HOME/.elan/bin:$PATH"; bash Lean/scripts/check.sh` from the
worktree root, in Git Bash.

## Phase 2: DONE (2026-12-03)

| step | result |
|---|---|
| `git pull` main | `origin/main` merged into `lean/thm1` (5c02430a), no conflict, no `Lean/` file touched by main |
| Owls worktree `~/.t3/worktrees/Bayesian-Variable-Selection/lean-thm1-fc03481c1efce67d` | clean, 0 commits ahead of `origin/lean/thm1` (1 behind: the Phase 1 commit). Nothing to push |
| `_local/lean` on Owls | does not exist (neither in the main Owls checkout nor in the worktree). `~/SMC_Lean_Department/` does not exist. `~/lean/` belongs to BNP Lean, not this department |
| Department scratch on Owls | worktree `.rc_tmp/` and `Lean/.rc_tmp/`: 125 files, 1.1 MB (probe `.lean` files, build logs, statement diffs, paper excerpts, Neon CP1–CP3e reads). Copied over one ssh, `nice -n 10`, as `_local/lean/owls_rc_tmp.tar` + `SHA256SUMS.owls`; **125/125 sha256 verified**. Unpacked in `_local/lean/owls_worktree/`; two case clashes on Windows (`T1.lean`, `Ax.lean`) unpacked as `*.CASE2.lean` (`CASE_RENAMES.txt`) |
| Text records into the repo | all eight Neon reads are already in `Lean/plan/` byte-identical (sha256); the rest is scratch, so it stays in `_local/lean/` |
| v2 thread and its lead threads | read in full from the Claude transcripts (6 files, 45 MB, **6/6 sha256 verified**, `_local/lean/owls_transcripts.tar`; manager digest `_local/lean/v2_manager_thread_digest.txt`). Open items below |
| Scheduled tasks | none bound to the v2 thread or its leads (Owls T3 list checked; the Lean-titled tasks there belong to older threads and are all disabled). HQ's own cron `snapshot_ticket.sh LEAN Lean lean/BVSCert` on Owls is HQ's, left untouched |
| Retirement message | sent to the v2 thread 2026-12-03 ("Retired; the v3 thread on the desktop took over. Start nothing.") |
| Owls | nothing deleted, nothing moved |

### Open items carried over from the v2 thread (all on hold, owner PAUSE 2026-12-01)

1. **Statement sign-off of Theorem 1 under LOCK v1.1:** HQ's API fidelity check (`msgbatch_01VmrMS2oHtESLAPeZnMYeXj`,
   on 4ffdb1cf; 68738284 changes no statement), then the owner signs.
2. After sign-off, in order: the fidelity council as subscription seats under the lead (Opus + Sol + Neon, each
   ≥ 8.5, ≤ 3 rounds); HQ's `check.sh` rerun; merge to main; tag `lean-thm1-original` on the v1.1 commit; archive
   snapshot.
3. The v1.1 lead thread (Owls, `thread:delegated-task:…509e33f2…8a9f55e4…`, Opus on Claude Work) is idle and holding,
   not settled. Its Neon v1.1 read is settled. Lead 1 (`…f8de4a65…8d9ed937…`) and its Neon, W1 and W2 are settled;
   its Sonnet Mathlib survey child is not named as settled.
4. Previous lead's notes: only B1c/`ldes_window` changed for A6; Lemma X's `bbar` is the prior's b̄, not κ̄.
