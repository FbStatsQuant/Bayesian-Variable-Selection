# SMC-BVS | Current HQ brief

**24 December 2026 · Coordination only · Four standing managers ready**

> Take over the assigned SMC-BVS role. Read POLICIES.md and Docs/HQ/README.md on the latest verified main.
> Follow Docs/HQ/Succession/README.md. Reuse verified incumbents. Report what is ready, held or unknown.
> Do not start research, move schedules or retire anyone during onboarding.

Use this prompt for a fresh CEO or a single department, naming the role in the assignment.
[Succession instructions and manager prompt](Succession/README.md) apply to planned changes and outages.

## Authority and current work

- The owner's 24 December direction places HQ and all four managers on the **laptop**. HQ uses Codex Astra 6.3
  high. The owner selected **Claude Work, Opus 5.6 high** for each manager. Keep R&D private and dormant.
  There is no approved automatic account switch. Effort is capped at high.
- **HQ owns the transition.** Keep one coordinator and one manager per standing role. Keep existing managers
  when only the CEO changes. Send routine decisions to HQ. Escalate only decisions reserved to the owner or
  access no agent can supply.
- **No active research assignments.** No new simulations, cluster campaigns, theorem statement changes,
  submissions, publication or account changes. The exact comparison used the one-study exception.
  A change of host alone authorizes no builds or compute. Historical budgets and reminders grant no authority.
- **Off-Git dependencies.** The private papers, style assets, S1/S2 per-fit records, large engineering archive
  and Lean build cache were unavailable at intake. Confirm access before assigning dependent work.
- **Pending at HQ.** Recover any later decisions and check old schedules and active work when the previous
  hosts return. The owner requested retirement of the old threads. Remote retirement remains unverified.
  Reconcile before settling. No local schedules were present at intake.

## Department handoff

| Role | Last accepted state | Next authorized action and dependencies |
|---|---|---|
| Theory | [Signed results](../../Theory/README.md) and [statement locks](../../Theory/locked_statements/LOCKED_STATEMENTS.md). The [visit study](../../Experiments/visit_study/analysis/T5_RESULTS_REPORT.md) closed with E1 failed overall. | Stand by. Keep statements, constants and assumptions locked. Coordinate paper and proof changes with Lean and HQ. |
| Lean | [December revision](../../Lean/REVISION_2026-12.md) followed by the 23 December closure of O1–O6. The recorded check covered 50 mains and 30 examples. | Stand by. O7–O11 are maintenance. A fresh gate needs a permitted build route. |
| Writing | [Two papers](../../Manuscript/README.md) share the [long draft](../../Manuscript/jrssb_draft/README.md). A3 says n ≥ 2. Section 2 reflects the released sampler. | Stand by. Obtain private drafts before work on either paper. Archived drafts cannot replace them. |
| Engineering | [Reference v3.1.1 and large-p engine](../../Sampler/README.md). [Exact comparison](../../Experiments/exact_v311/RESULTS.md) supportive on small problems only. S1 cost corrected to 2,050 core-hours. | Stand by. Keep the old Engineering branch as evidence. Confirm durable raw-fit storage before relying on it. No reruns. |

## Evidence and freshness

Reviewed through `c15c191f015efd6360ac533bafded7db2d50659b` on main. Check for later instructions and changes
before relying on this snapshot. HQ updates it with each change in assignment, hold, accepted result or blocker.
The [decisions log](HQ_DECISIONS.md) records the December 11 holds and December 22–23 reorganisation and closures.
The [handbook](../../POLICIES.md) governs standing rules. [Inventory](../../INVENTORY.md) maps paths.

The [Owls pack](OWLS_HANDOFF/HANDOFF_OWLS_2026-12.md) records the previous move. Its launch
instructions, account roster, queues and schedules are historical. Preserve the
[Theory locks](OWLS_HANDOFF/THEORY.md), [Writing restrictions](OWLS_HANDOFF/WRITING.md), independent
review and Lean gates. Theorem 4 and 5 headers predate sign-off. The locked A3 file predates the paper correction.
The [theory protocol](THEORY_PROTOCOL.md)
is a reference. The [backlog](THEORY_BACKLOG.md) is inactive and the [old reminder](THEORY_SCHEDULE.md) retired.

HQ keeps live identifiers, pending retirement checks and machine-specific evidence in the ignored
`_local/hq/CURRENT.md` of the HQ checkout. A clean clone can start from this page without it.
