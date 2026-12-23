# Theorem 2 + Corollary 1 protocol run: state (owner order 2026-12-05)

Scope: Thm S + Cor S1 (LOCKED v1.1) and the existing proofs. Exact posterior; T4 rows not involved. Phase 2 only if an
assumption or the statement changes (otherwise a proof-matches check). Caps: phase 1 ≤ 5, phase 2 ≤ 4. No experiment
lead without HQ approval. Beta-min constant sharpening NOT in scope.

| seat | provider / model | task id |
|---|---|---|
| Prover-F2 | claudeAgent_claude_third claude-fable-5-2 high (replaced CP seat, owner 12-05) | node:delegated-task:command%3Amcp%3Ad88bb2bc-165d-4224-ac47-f47cec7d634a%3Adelegate-task%3A8e6d8d0a-9dee-47e5-8e57-f21dd7f8dbfa |
| Prover-A2 | codex gpt-6.2-astra high | node:delegated-task:command%3Amcp%3A7c4102ee-531e-4237-9a04-f5ffbf5724bf%3Adelegate-task%3A4cdfca75-972d-4ceb-95cb-9305a99bd2e2 |
| Council-Fable2 | claudeAgent_claude_third claude-fable-5-2 high | node:delegated-task:command%3Amcp%3Ab2845b0b-df40-46f0-8529-0c188184938b%3Adelegate-task%3A902a78fc-ffca-4148-84ee-f38033128200 |
| Council-Astra2 | codex gpt-6.2-astra high | node:delegated-task:command%3Amcp%3Ab2845b0b-df40-46f0-8529-0c188184938b%3Adelegate-task%3A19be9de9-71f2-4627-818c-cb0158171075 |
| Council-Neon2 | antigravity gemini-4-neon high | node:delegated-task:command%3Amcp%3Ab2845b0b-df40-46f0-8529-0c188184938b%3Adelegate-task%3Aa5347297-d7c1-4f9f-9f26-fd2210aefea0 |
| Judge2 | claudeAgent claude-fable-5-2 high | node:delegated-task:command%3Amcp%3Ab2845b0b-df40-46f0-8529-0c188184938b%3Adelegate-task%3A17e5bcb1-a779-4f1f-a270-196f788209ca |
| Citation verifier2 | claudeAgent claude-sonnet-5-5 high | node:delegated-task:command%3Amcp%3Abde40eaf-55df-4ff8-9631-d09419bca7c0%3Adelegate-task%3A4ce10b82-7509-4352-b3e9-1b379bb0cf1d |

## Log
- 2026-12-05: branch dept/theory-t2 from main c77da07d; round 1 brief.
- provers launched.
- 2026-12-05 owner: no new CP seats. Prover-F2 (CP) cancelled after writing its draft (kept as DRAFT_F_cp.md); fresh Fable 5.2 on Claude Third takes the seat and writes DRAFT_F.md from it.
- round 1: DRAFT_F.md (Prover-F2 CT) in; merge → round1/MERGED.md.
- round 1: MERGED.md (Prover-F2): base = locked; Δ1, posterior formula, Δ2 proposals to judge; 7 rows 'uses'; 18 literature items → verifier; sim gap settled (S1 SNR2 G≈65–70; J_n empty in every simulated cell).
- round 1: CITE_VERIFY all 18 VERIFIED (Song–Liang paper + supplement from owner's local copies); council launched.
- round 1: council reviews (CA 4/4, CN 2/5, CF 2/11 self-marked); Judge2 launched.
- round 1: ledger updated on main from Judge2 rulings; PACKAGE.md to both provers for round 2.
- round 2: drafts A2 and F2 in; merge to Prover-F2.
- round 2: MERGED.md (unified; rounding fixes c_max ≤ 7.71, G ≥ 85 — L-07 note 2 says 86, for the judge); council fix-check launched.
- round 2: fix-checks CF 5/5, CN 5/5, CA 4/5 (J1-5 two minor numerical qualifications); Judge2 round 2.
- phase 1: Haiku LEDGER_CHECK CLEAN; PHASE1_REPORT.md; WAITING for owner.
- 2026-12-06 OWNER SIGNED phase 1. PHASE 2 started (≤ 4 rounds), same team; brief phase2/round1/BRIEF_PROVERS.md. Routine milestones: no HQ messages (HQ order).
- phase 2 R1: drafts A2 and F2 in; merge to Prover-F2.
- phase 2 R1: MERGED.md (all lemmas proved in file; route change kept; constants agree); council full review launched.
- phase 2 R1: council reviews (CA 0/4, CN 0/3, CF 0/5); Judge2 phase 2 R1.
- phase 2: Haiku LEDGER_CHECK CLEAN; THM2.md final; PHASE2_REPORT.md; WAITING for owner signature.
- 2026-12-06: OWNER SIGNED the phase-2 proof (HQ_DECISIONS 12-06); merged to main c796ce64. Status line updated.
