# T4_PIPE state (owner-designed pipeline, ordered by HQ 2026-12-04)

Orchestrator: Theory Dept v3 manager. Max 4 rounds. Stop when the judge rules no IMPORTANT remark left.
Steps: provers (A, F, independent) → Sol divergence → [DIVERGENT: fresh Fable chooser on Claude Third | NOT: A's draft to
Prover-F to unify] → council (Fable/Claude Work, Astra council, Neon) → judge (Fable/Claude Personal) → package to both provers.

## Seats (same thread every round, except the chooser)
| seat | provider / model | task id |
|---|---|---|
| Prover-A | codex gpt-6.2-astra high | node:delegated-task:command%3Amcp%3A71ba95dd-36a3-4c06-9a91-aa5104879dfa%3Adelegate-task%3A49fe4d34-04f2-4c99-81bd-554b968094ce |
| Prover-F | claudeAgent_claude_third claude-fable-5-2 high | node:delegated-task:command%3Amcp%3A71ba95dd-36a3-4c06-9a91-aa5104879dfa%3Adelegate-task%3Acd8d3733-481d-422e-bcf5-0fa22bf00013 |
| Sol | codex gpt-6.2-sol high | node:delegated-task:command%3Amcp%3A2c3b3701-7430-4df5-9b3d-4db62ddec007%3Adelegate-task%3A07c282ee-4d09-49fb-850f-c30669c0041a |
| Council-Fable | claudeAgent claude-fable-5-2 high | node:delegated-task:command%3Amcp%3Acc3aa4c8-e8fb-4005-a069-866a550fd914%3Adelegate-task%3Ad65fc951-ab07-49ba-8e0a-1229c22f0a45 |
| Council-Astra | codex gpt-6.2-astra high | node:delegated-task:command%3Amcp%3Acc3aa4c8-e8fb-4005-a069-866a550fd914%3Adelegate-task%3A3e8a6c05-0749-4a13-a7d6-189db773ad54 |
| Council-Neon | antigravity gemini-4-neon thought_level high | node:delegated-task:command%3Amcp%3Acc3aa4c8-e8fb-4005-a069-866a550fd914%3Adelegate-task%3Ad81868ce-3592-4118-8716-f476e0e4a7c2 |
| Judge | claude-personal claude-fable-5-2 high | node:delegated-task:command%3Amcp%3Ab48b0be1-38e0-40a4-a348-d820af1f15c3%3Adelegate-task%3A853ef95b-b920-4ce2-a7e4-0455bd80ab17 |

## Log
- 2026-12-04 round 1: provers launched (BRIEF_PROVERS.md).
- round 1: drafts A (24 kB) and F (58 kB) committed 0b4ea2cc; Sol launched.
- round 1: Sol NOT DIVERGENT; A's draft sent to Prover-F to unify → round1/UNIFIED.md.
- round 1: UNIFIED.md by Prover-F; council launched (BRIEF_COUNCIL.md).
- round 1: council reviews in (CA 2 imp/7 min, CN 1/6, CF 0/11 self-marked); judge launched.
- round 1: judge IMPORTANT 25 / NITPICK 2 → J1-1..J1-10; PACKAGE.md sent to both provers for round 2.
- round 2: drafts A and F in; Sol launched.
- round 2: Sol DIVERGENT (F's strict-improvement claim fails at N=1; F check 9 excludes PIP ties); fresh Fable chooser launched.
- round 2: chooser (Fable CT, fresh) picked DRAFT_A; council round 2 on round2/DRAFT_A.md.
- round 2: council reviews in (CA 0/4, CF 0/5, CN 0/0 self-marked); judge round 2.
- round 2: judge IMPORTANT 4 / NITPICK 5 → J2-1..J2-4; PACKAGE.md to both provers for round 3 (base round2/DRAFT_A.md).
- round 3: drafts A and F in; Sol launched.
- round 3: Sol DIVERGENT (F's (I3) claims cross-island independence of pi0 draws needs independent streams; counterexample); fresh Fable chooser launched.
- round 3: chooser (fresh Fable CT) picked DRAFT_A; council round 3 on round3/DRAFT_A.md.
- round 3: council reviews in (CA 0/1, CF 0/2, CN 0/0 self-marked); judge round 3.
- round 3: judge IMPORTANT 1 / NITPICK 2 → J3-1; PACKAGE.md to both provers for round 4 (LAST; base round3/DRAFT_A.md).
- round 4: drafts A and F in; Sol launched.
- round 4: Sol NOT DIVERGENT (identical check-8 wording; both keep 'paths share ancestors', true only as a possibility); A's draft to Prover-F to unify → round4/UNIFIED.md.
- round 4: UNIFIED.md (J3-1 + 'can share ancestors'); council round 4.
- round 4: council reviews in (CA 0/0, CF 0/2, CN 0/0 self-marked); judge round 4 (final).
- round 4: judge IMPORTANT 1 (J4-1, one-sentence comment fix) / NITPICK 1. 4-round limit reached → PAUSED; STATUS_PAUSE.md; THM4.md not updated.
- 2026-12-04 FINAL (owner order): Prover-F resolved J4-1 and dropped change tables → T4_PIPE/FINAL.md; final proof saved into THM4.md (§0 change table dropped there, kept in FINAL.md). No new round. All seats idle.
