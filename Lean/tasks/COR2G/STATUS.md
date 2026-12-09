# Corollary 2G Lean Project — Status

Branch: `lean/cor2g`
NOTS checkout: `/scratch/fb31/smc_lean/cor2g/` (pending warm seed)
Owner overnight deadline: 2026-12-08 → 2026-12-09 morning (compile cleanly with no errors).

## Milestones

| Phase | Item | Status | Notes |
|---|---|---|---|
| Setup | Checkout `lean/cor2g` @ `9d65963a` | DONE | Clean worktree on `lean/cor2g` |
| Setup | Shared scripts from `lean/thm2-short` @ `854013f3` + `SMC_LEAN_CPUSET` (`45fd601a`) | DONE | Committed in `8b49ac44` |
| Setup | `Lean/tasks/COR2G/{BRIEF,PLAN,STATUS}.md` | DONE | Includes overnight order, `fc8d246d` crosswalk, Neon+Fable gate |
| Setup | NOTS checkout `/scratch/fb31/smc_lean/cor2g/` seeded warm from `thm2/` | RUNNING | Slurm job `3157493` (`smclean-cor2g-cp1`, 16 cores) |
| CP1 | `Lean/SmcBvs/Cor2G/Statement.lean` (8 mains, `sorry`) | DONE | Elaborates cleanly (Lean 4.35.0-rc2; 0 errors, 8 `sorry` warnings) |
| CP1 | `Lean/CP1_cor2g.md` (fidelity map + Note 7 non-claims + §A.5 check) | DONE | Updated with Astra 9/10 MATCH-WITH-LISTED-DEVIATIONS read |
| CP1 | Independent fidelity read (Codex Astra `gpt-6.2-astra` high) | DONE | **MATCH-WITH-LISTED-DEVIATIONS 9/10**, 0 blocking (M1, M2) |
| CP1 | Push `lean/cor2g` + HQ signature | **SIGNED** | HQ signed at `33887b1f` (Astra 9/10 + Fable; doc conditions 1–2 applied, #3 pending job `3157493`) |
| Wave 1 | `CapPosterior` (W1), `RefAndTransfer` (W2), `GenericProb` (W3), `DetFacts` (W4) | 1/4 MERGED | W4 (`DetFacts.lean`, 760 lines, 0 sorry) merged at `6da0c616`; W1–W3 running |
| Wave 2 | `Part1/{Tools,Dist,Select}`, `Part2/{FamilyFG,FGReductions,FamilyFJ}` (W5–W10) | RUNNING | 6 CT high workers on `fc8d246d` CP-A skeleton (total 10 concurrent) |
| Gate | NOTS `check.sh` final + CP3 (Sol + Astra) + report to manager | PENDING | No freeze; fresh Neon + Fable verifiers gate |
