# Theorem 5 cycle state (owner order 2026-12-05; protocol Docs/HQ/THEORY_PROTOCOL.md)

Phase 1 (≤ 5 rounds). Council sees nothing until experiment results are complete and committed (hard stop).
Same seats for phases 1 and 2. Branches: `dept/theory-t5` (records), `dept/theory-t5-exp` (experiment lead).

| seat | provider / model | task id |
|---|---|---|
| Prover-F | claude-personal claude-fable-5-2 high | node:delegated-task:command%3Amcp%3A35370e77-8fce-4b20-8aa2-4e23d137ba04%3Adelegate-task%3Ae210c3d4-8cec-48b1-82a2-86074f9bc184 |
| Prover-A | codex gpt-6.2-astra high | node:delegated-task:command%3Amcp%3A35370e77-8fce-4b20-8aa2-4e23d137ba04%3Adelegate-task%3Ac8538a0c-7dc5-48f0-8adb-1c8c76ffa446 |
| Experiment lead | claude-personal claude-opus-5-5 high | node:delegated-task:command%3Amcp%3A35370e77-8fce-4b20-8aa2-4e23d137ba04%3Adelegate-task%3A28c66582-7e64-4bf4-8c33-a5d3101352d5 |
| Council-Fable | claude-personal claude-fable-5-2 high | node:delegated-task:command%3Amcp%3Ad1d80881-60be-482e-a5dd-5df324282b75%3Adelegate-task%3Afbb7e7af-430a-47fa-96ce-7c4fc3755bad |
| Council-Astra | codex gpt-6.2-astra high | node:delegated-task:command%3Amcp%3Ad1d80881-60be-482e-a5dd-5df324282b75%3Adelegate-task%3A67549abe-8767-45c1-925f-85fbe64a4d04 |
| Council-Neon | antigravity gemini-4-neon thought_level high | node:delegated-task:command%3Amcp%3Ad1d80881-60be-482e-a5dd-5df324282b75%3Adelegate-task%3A90acdd72-87ae-488d-9376-982d69d49eba |
| Judge | claude-personal claude-fable-5-2 high | node:delegated-task:command%3Amcp%3A9d63c60c-ddaf-4258-b051-540cd8ce5c5d%3Adelegate-task%3A0c16780b-37ee-49c0-87ba-0b033f9c17e8 |
| Citation verifier | Sonnet (Haiku only locates) | node:delegated-task:command%3Amcp%3Ad1d80881-60be-482e-a5dd-5df324282b75%3Adelegate-task%3A267f003c-c289-4cc6-89c2-38437ba39e09 |

## Log
- 2026-12-05: ledger seeding (Haiku) started; provers and experiment lead launched (briefs 23fa90d0).
- 2026-12-05: ledger seeded and pushed to main bb7de1d0 (21 rows: L-01..L-10 = A1..A10 (A7′, A9′); L-11..L-16 = THM4 (I1)–(I6); L-17..L-21 = THM4 §2 conventions; L-20/L-21 may be scope, for the judge).
- round 1: drafts A and F in; merge sent to Prover-F → round1/MERGED.md.
- round 1: MERGED.md (Prover-F). Equicorrelated arm: rho_X=0.5, sigma=1 (manager decision, HQ told), beta≈13.04 fixed from n*=200. Thresholds E1/E2a/E2b/C0 sent to experiment lead (FIXED).
- 2026-12-05 OWNER ORDER: T5 proof work PAUSED (owner + HQ settle form and assumptions). Provers idle since the round-1 merge (MERGED.md d529b1a8); no council/judge spawned. Experiment continues to completion; results committed, sent to no council.
- 2026-12-06 OWNER ORDER: Theorem 5 phase 1 RESTARTS in the adopted T5U form (records under t5/phase1b/). Parked provers resumed (Prover-F CP by owner's explicit choice; Prover-A). Council: Fable CT, Astra (own thread), Neon; Judge Fable CW; verifier Sonnet. The old phase1/round1 was never council-reviewed.
- phase1b R1: drafts A and F in; merge to Prover-F. N5-d cannot pass by code read (PathSearch/subset closure not in v3.1.1).
- phase1b R1: MERGED.md (C_cert=√(2u)+√2 with Lemma D; N5-d OPEN as spec; owner choices u and placement); verifier + council launched.
- phase1b R1: council reviews (CA 4/4, CN 3/5, CF 3/8 self-marked); CITE_VERIFY 6/6; judge launched.
- phase1b R1: judge 5 IMPORTANT / 7 NITPICK; ledger L-34..L-42 on main; PACKAGE.md to both provers; owner decisions D-1, u, placement, PathSearch sent to HQ.
- phase1b R2: drafts A and F in; merge to Prover-F.
- phase1b R2: MERGED.md (unified; ranking totality stated); council fix-check launched.
- phase1b R2: fix-checks CF 5/5, CN 5/5 (L-40 confirmed), CA 4/5 (1 minor; L-40 confirmed); judge R2.
- phase1b: Haiku LEDGER_CHECK CLEAN; PROPOSAL_FINAL.md; PHASE1_REPORT.md; WAITING for owner decisions (D-1, u, placement, PathSearch) and approval.
- 2026-12-06 OWNER SIGNED phase 1: D-1(a), PathSearch dropped (L-38, L-42 withdrawn), u=16, post-processing. PHASE 2 started (≤ 4 rounds); routine milestones: no HQ messages.
- phase 2 R1: drafts A and F in; merge to Prover-F.
- phase 2 R1: MERGED.md (be8e5dae; unified, base F); council full review launched.
- phase 2 R1: council CF 1/5, CA 2/6, CN 1/2 (important/minor; Lemma M, Lemma C onset) (9e378f31); judge R1 asked.
- phase 2 R1: judge IMPORTANT 2 (J5-1 Lemma M, J5-2 Lemma C n_C) / NITPICK 10; readings (Borel; per-island stream) not changes; ledger none; round 2 = fix-check. PACKAGE to both provers.
- 2026-12-06 OWNER ORDER (via HQ): all Fable seats on Claude Personal (claude-personal, claude-fable-5-2, high); seat table updated; other seats unchanged.
- 2026-12-06 OWNER ORDER (via HQ): all Claude Work children on Claude Personal (any model); seat table updated.
- phase 2 R2: drafts A and F in; merge to Prover-F.
- phase 2 R2: MERGED.md (A's Lemma M and (C.10), F's rest); council fix-check launched.
- phase 2 R2: fix-checks CF 2+10/0, CA 14/0, CN 13/0 FIXED, 0 remarks; judge R2 asked.
- phase 2 R2: judge 0 IMPORTANT / 1 NITPICK (N6-1); 12/12 closed; SAFE STOP (2 of 4 rounds). Final THM5.md (edits 1–6) asked of Prover-F; then Haiku check; report.
- phase 2: THM5.md (f366beeb); Haiku LEDGER_CHECK CLEAN with manager note (4c abbreviation); PHASE2_REPORT; SAFE STOP; report to HQ.
- 2026-12-06: THEOREM 5 SIGNED (HQ under owner delegation; advisers Fable + Astra AGREE); merged to main d2faeb09. Ledger users 'Theorem 5 (phase 1, proposed)' -> 'Theorem 5' on main 7f43cb07 (judge R2 §4). Proof team STOOD DOWN. Experiment lead continues batch B + validation. Paper carry-forward: any 'certified' claim carries the C2(ii) label until RG-5 passes; engine flag local_certified keeps its shipped meaning.
