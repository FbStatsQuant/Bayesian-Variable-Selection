# Team T1 state (Theorem 1 + Corollary 2(i) shortening)

Branch `dept/theory-t1-short` (paper), `lean/thm1-short` (Lean prototypes, unused so far). Charter: `../BRIEF.md`.
Team context: `TEAM_BRIEF.md`.

## Phase
**CP-A in progress (audit wave launched 2026-12-08).** Nothing is rewritten before HQ signs CP-A.

## Audit wave (reports in `audit/`)
| Agent | Model | Assignment | Report | Status |
|---|---|---|---|---|
| Z-A | Opus 5.5 | Assembly: §A.2, A0f, [PD]; Cor 2(i); commentary; Lean ThmD | `audit/ZA_assembly.md` | running |
| Z-B | Opus 5.5 | Fixed-design core (Lemma X) + auxiliary lemmas; Lean Dist/Posterior/Prior/Probability | `audit/ZB_core.md` | running |
| Z-C | Opus 5.5 | Design event, transfer, Hellinger reduction, scale; Lean Design/LinAlg/Hellinger/Scale | `audit/ZC_design_transfer.md` | running |
| F2 | Fable 5.2 | Blank-page shorter architecture for the whole chain; freedom map | `audit/F2_routes.md` | running |
| N1 | Neon | Independent rival route proposal | `audit/N1_routes.md` | running |
| N2 | Neon | Cross-theorem duplicates (Thm 1 vs Thm 2 vs §A.1) | `audit/N2_cross.md` | running |
| U | Sonnet 5.5 | Usage map (rule 2), page ledger, Lean import closure | `audit/U_usage_ledger.md` | running |

Astra reviews the CP-A plan once the lead has merged the reports.

## Decisions
- 2026-12-08: CP-A audit split by proof block (assembly / core / design+transfer), with two independent route
  proposals (Fable, Neon) and a cross-theorem duplicate hunt. Shared checkout; only the lead commits.

## Next
1. Collect the seven reports; merge into `CPA_PLAN.md` (ledger, audit table, routes, owner options).
2. Astra review of the plan; respond.
3. Send CP-A to the manager; wait for HQ's signature.
