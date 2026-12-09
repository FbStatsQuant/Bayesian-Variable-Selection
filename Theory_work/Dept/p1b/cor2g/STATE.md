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
1. Reduction plan: `PLAN.md` SENT to the Theory manager; awaiting OK. Package R1+R2+R3+P1–P6, about −4.7 pp (22.3 → ~17.6); fallback zero-Lean subset −2.0 pp; options O1–O6 not done.

## Agents
| Id | Agent | Task | Output | Status |
|---|---|---|---|---|
| F-LEAD | Fable 5.2 CP high | reduction analysis | `PLAN.md` | DONE (task ...32c78ae9; thread kept for writing) |
| A-S1 | Astra 6.2 high | independent Part I route scout | `SCOUT_PART1.md` | DONE (task ...61573680) |
| A-S2 | Astra 6.2 high | independent Part II route scout | `SCOUT_PART2.md` | DONE (task ...8678daa8) |
| A-PC | Astra 6.2 high | independent pre-check of R1–R3 | `PRECHECK_R1R2R3.md` | running (task ...4bf6ffbe) |
| A-BC | Astra 6.2 high | Bobkov–Chistyakov source verification (P3) | `CITE_BC2014.md` | running (task ...e75941f1) |
| A-LMAP | Astra 6.2 high | paper→Lean map, Lean-line estimates | `LEAN_MAP.md` | DONE (task ...bdfd93b1) |

## Log
- 2026-12-09: branch created and pushed; inputs surveyed.
- 2026-12-09 13:26 CT: wave 1 launched (F-LEAD, A-LMAP).
- 13:3x CT: manager relays owner FULL-THROTTLE ASTRA (waves; hold cleanly on any Codex limit before ~16:25 CT and report). Added A-S1, A-S2 (independent scouts feeding PLAN.md).
- Plan sent to the Theory manager (b39ff48b). Pre-checks A-PC, A-BC launched while waiting (no tex edits).
