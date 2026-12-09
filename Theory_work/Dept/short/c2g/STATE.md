# Team C2G — STATE

Charter: `Theory_work/Dept/short/C2G_BRIEF.md` (owner rule §0). Branch `dept/theory-c2g-short`.
Orchestrator: Fable 5.2 (Claude Third), thread `short-c2g-lead-1208`. Manager thread:
`mcp:launch:5dbc121f665e7cb72c39a48e09b2c4dd47f4bec1e90e1bfc6edf0b89a7aa718a`.

## Standing rules
- Owner rule: SAME proof, same assumptions / statements / constants / rates; only shorter. Route changes = owner options at CP-A.
- HQ refinement (2026-12-08, from thread `mcp:4f1a2e12-7ac4-4619-9128-1469ea92eb2e`): Priority 1 = same proof, as
  efficient as possible. Priority 2 = a new strategy under the same assumptions and statement, ONLY after the
  same-proof floor is known (CP-A estimate) and only if that floor is still long; scouting by one Fable plus
  helpers at sketch level; dossier per route (sketch, length vs floor, error risk, Lean impact, verification plan,
  confidence); owner decides; nothing executed without his go.
- No agent above HIGH. No NOTS, nothing heavy on Owls. Waves, no swarming (about 8 concurrent at most).
- Shared items (§A.1, Thm 1, Thm 2) are not ours: requests go through the manager.

## Phase
**Phase A (toward CP-A).** Started 2026-12-08.

## Log
- 12-08: orchestrator read the charter, the statement, `A4_cor2g_part1.tex` and `A4_cor2g_part2.tex` in full,
  and the frame of `b1/COR2G.md`. Wave 1 launched (see below).

## Wave 1 (analysis for CP-A; outputs in `w1/`)
| Id | Agent | Task | Output | Status |
|---|---|---|---|---|
| W1-A | Fable 5.2 (CT) | Part I line check: (D1)-(D11), good events, thresholds, constants, 193.9; TODO closures | `w1/A_linecheck_part1.md` | launched |
| W1-B | Opus 5.5 (CT) | §0-§2 audit; duplicates vs Thm 1 and §A.1 | `w1/B_audit_s0_s2.md` | launched |
| W1-C | Opus 5.5 (CT) | §3 audit; duplicates vs Thm 2/Thm 3 and `lem:B-floor` | `w1/C_audit_s3.md` | launched |
| W1-D | Opus 5.5 (CT) | Part II audit; exact citations; ON/OFF-PATH and who cites the remark proofs | `w1/D_audit_part2.md` | launched |
| W1-E | Sonnet 5.5 (CT) | Length ledger, label usage, TODO inventory, md-to-tex map | `w1/E_ledger.md` | launched |
| W1-N1 | Neon | Independent audit of Part I: §2 vs §3 duplication, dead weight, notation | `w1/N1_part1_internal.md` | launched |
| W1-N2 | Neon | Independent step check and minimal form of Part II (lines 1-427) | `w1/N2_part2_math.md` | launched |

Orchestrator's own graph and audit notes: `PATH_GRAPH.md` (v0).

## Next
- Orchestrator: critical-path graph, own audit, integrate wave 1, CP-A draft.
- Wave 1b: 2 Neon as independent auditors; Astra advisory read of the CP-A draft.
