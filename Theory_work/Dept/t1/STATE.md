# Theorem 1 protocol run: state (owner order 2026-12-06)

Scope: Thm D (LOCKED v1.1) + model-size clause in Theorem 1 and Corollary 2(i) (standing condition from Lemma D⁺ /
Corollary 3); Lean delta recorded, no Lean work. Exact posterior; T4 rows not involved. Caps: phase 1 ≤ 5, phase 2 ≤ 4.
Signatures: HQ + two HQ advisers in the owner's place. Theorem 3 + Corollary 2 start only after Theorem 1 is signed.
No experiment lead without HQ approval.

| seat | provider / model | task id |
|---|---|---|
| Prover-F | claude-personal claude-fable-5-2 high | node:delegated-task:command%3Amcp%3A8362fc88-caea-4d6c-99f5-319b587c6903%3Adelegate-task%3A8db88687-997f-409b-8f8a-9732c16c847b |
| Prover-A | codex gpt-6.2-astra high | node:delegated-task:command%3Amcp%3A8362fc88-caea-4d6c-99f5-319b587c6903%3Adelegate-task%3A53a3b12e-ff6e-4dad-9c25-8af4e7d0ba5f |
| Council-Fable | claude-personal claude-fable-5-2 high | node:delegated-task:command%3Amcp%3A4ba3ab48-beaf-4d65-8aa1-ac7102802090%3Adelegate-task%3A1fb56a63-18b6-4e63-8820-cf3216f190f2 |
| Council-Astra | codex gpt-6.2-astra high | node:delegated-task:command%3Amcp%3A4ba3ab48-beaf-4d65-8aa1-ac7102802090%3Adelegate-task%3Ad5a5ce5d-31bb-42bd-87ef-2e013b19da37 |
| Council-Neon | antigravity gemini-4-neon high | node:delegated-task:command%3Amcp%3A4ba3ab48-beaf-4d65-8aa1-ac7102802090%3Adelegate-task%3A73d13f25-b958-4025-a4c3-a1c733672008 |
| Citation verifier | claude-personal claude-sonnet-5-5 high | node:delegated-task:command%3Amcp%3A4ba3ab48-beaf-4d65-8aa1-ac7102802090%3Adelegate-task%3A69bfef2a-16a4-4e29-bd00-1168e305f90d |
| Judge | claude-personal claude-fable-5-2 high | node:delegated-task:command%3Amcp%3A4ba3ab48-beaf-4d65-8aa1-ac7102802090%3Adelegate-task%3A3bff8fe7-3b87-41ad-ad63-43aedc6ec384 |

## Log
- 2026-12-06: branch dept/theory-t1 from main; round 1 brief.
- provers launched (council, judge, verifier spawned when first needed, all Claude seats on claude-personal).
- round 1: drafts A and F in; merge to Prover-F.
- round 1: MERGED.md (no mathematical disagreement; size clause |S|>s_0+C_1M; Cor 2(i) = Lemma D⁺); verifier + council launched.
- round 1: CITE_VERIFY 16/16 VERIFIED; council CF 1/7, CA 0/4, CN 0/5 (important/minor; CF-1 Cor 2(i) vs Lemma D⁺ constant clause); judge launched.
- round 1: judge IMPORTANT 1 (J1-1 dependence of C_1 in Cor 2(i)) / NITPICK 10; ledger main fb594821 (L-05 Test+Evidence, L-02 Evidence); round 2 = fix-check. PACKAGE to both provers. Owed later: Cor 3 REVISIT (citation and pins only) at T1 final signature; Prop. NEC sentence to Writing/HQ; p=10^6 spec unread.
- round 2: drafts A and F in; merge to Prover-F.
- round 2: MERGED.md (no disagreement; judge's J1-1 sentence; §3.6 commentary); council fix-check launched.
- round 2: fix-checks CF/CA/CN 12/0 FIXED each, 0 remarks; judge R2 asked.
- round 2: judge 11/11 closed; SAFE STOP. PROPOSAL_FINAL (7 edits) asked of Prover-F; then Haiku; report to HQ.
- phase 1: Haiku check FAIL(1) → judge HAIKU_RULING: reference not a use, CLEAN; PHASE1_REPORT; SAFE STOP; report to HQ.
- 2026-12-06: phase 1 SIGNED by HQ under owner delegation (Fable AGREE / Astra AGREE). PHASE 2 started (cap 4); brief to both provers. Carry-forwards in PHASE1_REPORT.
- phase 2 round 1: drafts A (1a83290b) and F (c0c97ef7) in; merge to Prover-F.
- phase 2 round 1: MERGED.md (a173de90; no disagreement; A's Lemma C.3a joint bound; §3.6 two-sided, n≥3); council full review launched.
- phase 2 round 1: council CF 0/6, CA 1/3 (failure-event measurability), CN 0/1 (important/minor); judge R1 asked.
- phase 2 round 1: judge 0 IMPORTANT / 10 NITPICK (CA-1 measurability ruled nitpick: outer-probability reading as in pinned proof, Lean, Thm 2, Cor 3; HQ choice for all five); SAFE STOP. THM1.md (E0, N1–N10) asked of Prover-F; then Haiku; report.
- phase 2: THM1.md final (1a490eb3; E0, N1–N10); Haiku ledger check launched.
- phase 2: Haiku LEDGER_CHECK 0 FAIL / 1 FLAG (item 5: two header phrases added at the manager's instruction); judge asked to accept or strike.
- phase 2: judge HAIKU_RULING (phrases accepted; CLEAN); PHASE2_REPORT; SAFE STOP; report to HQ.
- 2026-12-06: SIGNED by HQ under owner delegation (Fable AGREE / Astra AGREE); merged to main 330e884d. HQ: outer-probability convention once in the paper (+ Borel remark), all five theorems; Writing sentence "A5 cannot be dropped from Theorem 1"; D.3(iv) sentence (post-signature text fix, Prover-F); Lean delta held (owner gates Lean); ledger users cells by judge ruling; Cor 3 REVISIT (citations and pins) started.
