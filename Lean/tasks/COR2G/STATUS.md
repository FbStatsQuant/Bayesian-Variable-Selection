# Corollary 2G Lean Project — Status

Branch: `lean/cor2g`
NOTS checkout: `/scratch/fb31/smc_lean/cor2g/` (pending warm seed)
Owner overnight deadline: 2026-12-08 → 2026-12-09 morning (compile cleanly with no errors).

## Milestones

| Phase | Item | Status | Notes |
|---|---|---|---|
| Setup | Checkout `lean/cor2g` @ `9d65963a` | DONE | Clean worktree on `lean/cor2g` |
| Setup | Shared scripts from `lean/thm2-short` @ `854013f3` + `SMC_LEAN_CPUSET` (`45fd601a`) | IN PROGRESS | Pulling scripts now |
| Setup | `Lean/tasks/COR2G/{BRIEF,PLAN,STATUS}.md` | DONE | Includes overnight order & Neon+Fable verifier gate |
| Setup | NOTS checkout `/scratch/fb31/smc_lean/cor2g/` seeded warm from `thm2/` | PENDING | Next SSH action via `nots_submit.sh` |
| CP1 | `Lean/SmcBvs/Cor2G/Statement.lean` (8 mains, `sorry`) | WRITTEN | Needs compile check |
| CP1 | `Lean/CP1_cor2g.md` (fidelity map + Note 7 non-claims + §A.5 check) | WRITTEN | Needs Astra fidelity read + build record |
| CP1 | Independent fidelity read (Codex Astra `gpt-6.2-astra` high) | PENDING | Launches right after compile check |
| CP1 | Push `lean/cor2g` + send CP1 to HQ (copy manager) | PENDING | Target: ASAP tonight |
| Pre-CP-B | Wave 1: `CapPosterior`, `RefAndTransfer`, `GenericProb`, `DetFacts` | PENDING | Launches right after CP1 compile check |
| Post-CP-B | Build module tree to C2G skeleton + prove Part I & Part II | WAITING ON C2G | Awaiting C2G skeleton / CP-B handoff |
| Gate | NOTS `check.sh` final + CP3 (Sol + Astra) + report to manager | PENDING | No freeze; fresh Neon + Fable verifiers gate |
