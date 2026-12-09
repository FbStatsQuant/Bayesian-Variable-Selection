# Pod 1 (Corollary 2G), Phase 1B reduction: STATE

Charter: `../BRIEF.md`. Branch `theory/p1b-cor2g` (from main aedc6e2a). HQ merges.
Manager: Opus 5.5 (CP, high), this pod's manager thread. Reports to the Theory manager thread
`mcp:launch:5dbc121f665e7cb72c39a48e09b2c4dd47f4bec1e90e1bfc6edf0b89a7aa718a` (env 1fde6176-...).

## Invariant
Statement + assumptions of Cor 2G identical word for word (every printed constant; Lean statement lock
`Lean/SmcBvs/Cor2G/Statement.lean` at tag `lean-cor2g-original`). Proof-internal reduction allowed. No `Lean/` edits.
Edit only `Manuscript/jrssb_draft/appendix/A4_cor2g_part{1,2}.tex` (shared items only with the Theory manager's OK)
and `Theory_work/Dept/p1b/cor2g/`.

## Staff rules
Lead theorist: ONE Fable 5.2 CP high (fallback Claude Third Fable; tell the manager). Workers/reviewers: Astra 6.2
(codex, high) in waves. Astra ends ~06:34 CT 2026-12-10; commit+push all Astra work 06:10–06:25 CT. No Sol, no CW
Fables, nothing above high. Gating review by a non-author.

## Phase
1. Reduction plan: IN PROGRESS (lead Fable analysis + Astra Lean-size scan).

## Agents
| Id | Agent | Task | Output | Status |
|---|---|---|---|---|
| F-LEAD | Fable 5.2 CP high | reduction analysis | `PLAN.md` | running (task ...32c78ae9) |
| A-S1 | Astra 6.2 high | independent Part I route scout | `SCOUT_PART1.md` | running (task ...61573680) |
| A-S2 | Astra 6.2 high | independent Part II route scout | `SCOUT_PART2.md` | running (task ...8678daa8) |
| A-LMAP | Astra 6.2 high | paper→Lean map, Lean-line estimates | `LEAN_MAP.md` | running (task ...bdfd93b1) |

## Log
- 2026-12-09: branch created and pushed; inputs surveyed.
- 2026-12-09 13:26 CT: wave 1 launched (F-LEAD, A-LMAP).
- 13:3x CT: manager relays owner FULL-THROTTLE ASTRA (waves; hold cleanly on any Codex limit before ~16:25 CT and report). Added A-S1, A-S2 (independent scouts feeding PLAN.md).
