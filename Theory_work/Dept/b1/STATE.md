# B1 protocol run: state (owner order 2026-12-05)

Goal: general Corollary 2 (Cor M1) without A9′. Priority if usage runs short: T5U > T2 > B1 (B1 pauses first).
No Claude Personal seats.

| seat | provider / model | task id |
|---|---|---|
| Prover-F | claude-personal claude-fable-5-2 high | node:delegated-task:command%3Amcp%3Aa0377483-24f2-44a5-8d79-ebc181dfb756%3Adelegate-task%3A31741d52-37f0-4463-adcf-0c6c07df8874 |
| Prover-A | codex gpt-6.2-astra high | node:delegated-task:command%3Amcp%3Aa0377483-24f2-44a5-8d79-ebc181dfb756%3Adelegate-task%3A5da64076-7071-44b4-91a1-94968f7395f0 |
| Council-Fable | claude-personal claude-fable-5-2 high | node:delegated-task:command%3Amcp%3A3b1f2d69-5ca4-437a-b21e-58c599d2a82e%3Adelegate-task%3A2ae511ad-ab52-4857-b00f-54f2c7a0e001 |
| Council-Astra | codex gpt-6.2-astra high | node:delegated-task:command%3Amcp%3A3b1f2d69-5ca4-437a-b21e-58c599d2a82e%3Adelegate-task%3A748db3de-ec4c-4a94-afe6-19d23bdb25a6 |
| Council-Neon | antigravity gemini-4-neon high | node:delegated-task:command%3Amcp%3A3b1f2d69-5ca4-437a-b21e-58c599d2a82e%3Adelegate-task%3A71cc6c28-175b-46fe-a75d-4d6db3d15820 |
| Judge | claude-personal claude-fable-5-2 high (separate thread) | node:delegated-task:command%3Amcp%3A58895515-d3cf-4ed2-9422-e0fb33b6186c%3Adelegate-task%3A52bd7914-be47-4116-a0a5-b652fdc25de6 |
| Citation verifier | claude-personal claude-sonnet-5-5 high | node:delegated-task:command%3Amcp%3A3b1f2d69-5ca4-437a-b21e-58c599d2a82e%3Adelegate-task%3A7cdcec56-62b4-42dd-8e28-c1568d872b6f |

## Log
- 2026-12-05: branch dept/theory-b1 from main; round 1 brief; provers launched.
- round 1: drafts A and F in; merge to Prover-F → round1/MERGED.md.
- round 1: MERGED.md (Prover-F): Cor 2G = Part I (R1,R2; restricted posterior) + Part II (C or R; method's posterior); options §6.1; ledger: CHANGES L-09→A9″, NEW R1,R2,C,R, CHANGES L-07 (κ>1); 17 literature items → verifier.
- round 1: CITE_VERIFY (13 read: 10 verified as stated, some partial/not verified; 4 UNREACHABLE → owner); findings: sharp-constant ϰ not supported by items 2/3; Hanson–Wright needs independence; (R1) lacks clean literature. Council launched.
- round 1: council reviews (CA 9/4, CN 7/2, CF 4/7 self-marked); judge launched.
- round 1: ledger L-28 (A9″ passed), L-29 ((R1) pending) on main 903fe9dc; PACKAGE.md to both provers (Option A until owner chooses).
- round 2: drafts A and F in; merge to Prover-F.
- round 2: MERGED.md (unified; FG nested alternatives for the judge; L-29 addition with L-02); council fix-check launched.
- round 2: fix-checks CN 9/9, CF 9/9 (1 minor; FG text choice), CA 6/9 (3 important); judge round 2.
- round 2: judge 3 IMPORTANT (J2-1 FG-0 as family; J2-2 Part II plain-English; J2-3 E5b premises) / 4 NITPICK; ledger on main written (L-30..L-33, L-29, L-10, Note 3). Next per judge: owner chooses option (A/B/C/0, and ϰ form) → provers apply surviving J2 edits → fix-check (A/B) → Haiku → owner. HOLDING for the owner's option choice.
- 2026-12-06 OWNER CHOICE: option A, ϰ fixed (L-30, L-31 kept). B1 resumes: round 3 package to both provers (J2-1..J2-3).
- round 3: drafts A and F in (F submits optional (FG-H) sub-family, with reversion list); merge to Prover-F.
- round 3: MERGED.md (A's text; (FG-H) separable in §7, statement without it); council fix-check + (FG-H) review launched.
- round 3: council CF/CA/CN 3/3 FIXED each, (FG-H) ACCEPT x3, minors only (25d8a085); judge R3 asked (J2 closure, (FG-H) as NEW L-43 or not, minors, safe stop).
- round 3: judge 0 IMPORTANT / 6 NITPICK; (FG-H) ACCEPTED as NEW L-43 (Note 5), in Part II; SAFE STOP, no round 4 (2a90b727). Ledger main 1ead10d3. PROPOSAL_FINAL (incorporation items 1–22) asked of Prover-F; then diff check + Haiku check (manager-verified, no council).
- 2026-12-06 OWNER ORDER (via HQ): all Fable seats on Claude Personal (claude-personal, claude-fable-5-2, high); seat table updated; other seats unchanged.
- 2026-12-06 OWNER ORDER (via HQ): all Claude Work children on Claude Personal (any model); seat table updated.
- phase 1: judge DIFF_RULING D-1..D-5 applied (2fb05be6); Haiku LEDGER_CHECK CLEAN; PHASE1_REPORT; SAFE STOP; report to HQ (new rule 12-06: HQ + 2 advisers sign phase 1); phase 2 HELD until HQ's word.
- 2026-12-06: phase 1 SIGNED by HQ under owner delegation (Fable AGREE / Astra AGREE). PHASE 2 started (cap 4); brief to both provers. Carry-forwards in PHASE1_REPORT; L-07 users-cell alignment asked of the judge; tell Writing the 'general Corollary 2' wording rule at hand-off.
- phase 2 R1: drafts A and F in; merge to Prover-F.
- phase 2 R1: MERGED.md (F backbone + A's window inequality, Fourier, sign-design steps; counterexample two-sided); council full review launched.
- phase 2 R1: council CF 1/8, CA 3/5, CN 2/6 (important/minor; (FG) definition missing, Part II kernel, Part I onset, size bridge); judge R1 asked.
- phase 2 R1: judge IMPORTANT 5 (J7-1 (FG) def; J7-2 Lemma 4.2 scaling; J7-3 Part I thresholds; J7-4 Remark 2 size bound — stop if it does not close; J7-5 write out cited-lemma steps) / NITPICK 11; 'about 240' a reading (no erratum; W-1 optional for signer); ledger Note 6 on main f70f7863. PACKAGE to both provers.
- phase 2 R2: drafts A and F in (J7-4 closes in both); merge to Prover-F.
- phase 2 R2: MERGED.md (F's file + A's additions; Lemma 6.1 via checked lemmas, A's route as cross-check); council fix-check launched.
- phase 2 R2: fix-checks CF 16/0, CN 16/0, CA 16/1 (1 important: Lemma 6.2 needs 0<η<γ); judge R2 asked.
- phase 2 R2: judge 0 IMPORTANT / 1 NITPICK (Lemma 6.2: 0<η<γ, E-4); 16/16 closed; SAFE STOP with final-file edits E-1..E-9. COR2G.md asked of Prover-F; then Haiku; report.
- phase 2: Haiku LEDGER_CHECK CLEAN; PHASE2_REPORT; SAFE STOP; report to HQ.
- 2026-12-06: COROLLARY 2G SIGNED (HQ under owner delegation; Fable + Astra AGREE); merged to main. COR2G.md status SIGNED; ledger users updated. B1 team STOOD DOWN. Paper carry-forwards: (i) print the ϰ=1 constant (193.9) or carry the 'about 240' reading note (§10 item 4); (ii) record that no formal line check was run on Part I's good events (Lemmas 2.1, 2.2, 3.1), the thresholds or (D1)–(D11). Writing told by HQ.
- 2026-12-06 HQ ruling: Corollary 2G Part II delivers Corollary 2 as locked at v1.1 (no model-size clause; [LS] v1.2 adds it for Cor 2(i)); COR2G.md NOT edited; ledger Note 7. Paper: 2G Part II states the v1.1 conclusion; the size clause is not claimed under 2G (HQ tells Writing).
