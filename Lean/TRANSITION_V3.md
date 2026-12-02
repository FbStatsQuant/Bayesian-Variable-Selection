# Lean Department: v3 transition (Owls → owner's desktop)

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

## Still on Owls (Phase 2, when `ssh owls` answers)

- v2 thread `mcp:launch:4f9b6721…` (environment `b18966a3-…`): read it in full for open items, promises and schedules.
- The Owls `lean/thm1` worktree: compare it with GitHub and push any unpushed commits.
- `_local/lean/` and any Lean home folders on Owls: copy them sha256-verified (text records into the repo, everything
  else into the git-ignored `_local/lean/`).
- Scheduled tasks bound to the v2 thread: recreate them on v3 and disable the Owls copies.
- Send the v2 thread its retirement message; then mark this file DONE.
