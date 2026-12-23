# Theorem 3 + Corollary 2 protocol run: state (owner order 2026-12-06)

Scope: Thm M + Cor M1 (LOCKED v1.1): L-08 wording-only REVISIT + full protocol; Cor 2(i) takes Theorem 1's size
clause verbatim (t1 a7782099; carry over any sign-off change). Runs in parallel with Theorem 1 (owner 12-06). Caps:
phase 1 ≤ 5, phase 2 ≤ 4. Signatures: HQ + two HQ advisers. No experiment lead without HQ approval.

| seat | provider / model | task id |
|---|---|---|
| Prover-F | claude-personal claude-fable-5-2 high | node:delegated-task:command%3Amcp%3Ad42de9f8-51a6-49aa-b414-c1c0f5f1ba3b%3Adelegate-task%3Afe5285fb-4fd2-46df-8c36-a9376d7bbc36 |
| Prover-A | codex gpt-6.2-astra high | node:delegated-task:command%3Amcp%3Ad42de9f8-51a6-49aa-b414-c1c0f5f1ba3b%3Adelegate-task%3A0c7bce1d-0fe6-4552-a111-13b738914fb7 |
| Council-Fable | claude-personal claude-fable-5-2 high | node:delegated-task:command%3Amcp%3Af8a656e7-2c5e-4983-ba27-ee640b0208ec%3Adelegate-task%3A3603242d-7724-4b6e-bdbf-8c765542d670 |
| Council-Astra | codex gpt-6.2-astra high | node:delegated-task:command%3Amcp%3Af8a656e7-2c5e-4983-ba27-ee640b0208ec%3Adelegate-task%3A0be0e0a5-e151-4b79-93f2-6d61625379c7 |
| Council-Neon | antigravity gemini-4-neon high | node:delegated-task:command%3Amcp%3Af8a656e7-2c5e-4983-ba27-ee640b0208ec%3Adelegate-task%3Ad548de6a-54a8-4ec2-bd81-67f921625278 |
| Citation verifier | claude-personal claude-sonnet-5-5 high | node:delegated-task:command%3Amcp%3Af8a656e7-2c5e-4983-ba27-ee640b0208ec%3Adelegate-task%3A72881775-8c18-4267-a4ce-5752da94ec93 |
| Judge | claude-personal claude-fable-5-2 high (separate thread) | node:delegated-task:command%3Amcp%3A93d2e097-5cac-4972-b4f8-206a8faba302%3Adelegate-task%3Afb75ed45-66be-4472-a6c4-d466eee67486 |

## Log
- 2026-12-06: branch dept/theory-t3 from main 6d95c0c0; round 1 brief.
- provers launched.
- round 1: drafts A (96450644) and F (25dbfd7c) in; merge to Prover-F (citation list for the verifier asked).
- round 1: MERGED.md (63a5fe9a; no disagreement; NEW/CHANGES empty; flags J-1 (ii)(b) all of Thm 2(b), J-2 title wording, J-3 Cor 2(i) input); verifier (5 new items) + council launched.
- round 1: council CA 3/4, CF 2/6, CN 1/5 (important/minor; Lean delta missing, note 3 rests on commentary, S1/S2 non-empty support, note 1 on V-1); judge waits for CITE_VERIFY.
- round 1: CITE_VERIFY (419c0b56; Part B 5 verified, 2 unreachable, nothing waits; V-1 inclusion ⊂ξ confirmed; erratum to Cor 3 R1 item 6(a) logged); judge R1 asked.
- 2026-12-06 HQ: LOCKED_STATEMENTS v1.2 approved (Thm D, Cor M1(i) gain the signed size clause); Cor 2(i) must cite [LS] v1.2 (carry into phase-1 final / phase 2). OWNER DEADLINE: all signed and merged by Mon 12-07; no idle gaps; no extra rounds if R1 is clean.
- round 1: judge 2 IMPORTANT (J1-1 note 3 → sufficient, necessity not claimed; J1-2 Lean delta §7) / 14 NITPICK; J-1 all of Thm 2(b), J-2 title stands, J-3 cite THM1.md (no loop); ledger L-08 status passed + Test note + Evidence; round 2 fix-check; PACKAGE to provers.
- round 1: ledger L-08 written to main bf5f9795 (status passed; Test note; Evidence). Round 2 package sent to both provers (cite THM1.md + [LS] v1.2 for Cor 2(i)).
- 2026-12-06 HQ: Cor 2G Part II = Corollary 2 as locked at v1.1 (ledger Note 7, main 7464b947). If the size clause carries over to 2G at once (same route through D⁺), note it as an OPEN REMARK only; not in scope for 12-07.
- round 2: drafts A (2cac4f04) and F in; merge to Prover-F.
- round 2: MERGED.md (no disagreement; F-1 §1.3(i) parenthesis manager-ordered; F-2 plain-English lead vs LS v1.2); council fix-check launched.
- round 2: fix-checks CA 19/0, CF 19/0 (+1 minor, F-1 parenthesis wording), CN 19/0; judge R2 asked.
- round 2: judge — all closed; SAFE STOP (no round 3). F-1 accepted with "The"/"Then the" correction; F-2 lock lead wins (edit in §1.4(i)). Manager ACCEPTS the edit-list exception for these two signed-text edits (council saw both texts; no hypothesis/conclusion/note touched; status paragraph names them; Haiku compares). PROPOSAL_FINAL (9 edits) asked of Prover-F; then Haiku; report.
- phase 1: PROPOSAL_FINAL (8769ef89; nine items); Haiku ledger check launched.
- phase 1: Haiku CLEAN after judge ruling (non-use statement accepted); PHASE1_REPORT; SAFE STOP; report to HQ.
- 2026-12-06: phase 1 SIGNED by HQ under owner delegation (Fable AGREE / Astra AGREE). PHASE 2 started (cap 4); brief to both provers (incl. O-11). At final signature: ledger Note 7 extended (2G does not claim the size clause nor the (ii)(b) expectation bound and rate).
- phase 2 round 1: drafts A (77963496) and F in; merge to Prover-F.
- phase 2 round 1: MERGED.md (no disagreement; F in-file route + A single event, ε-free density step, Prop N; O-11 reconciled; no new citations); council full review launched.
- phase 2 round 1: council CA 2/1 (dropped-column measurability; note 11 single sequence), CF 0/4, CN 0/2; judge R1 asked.
- phase 2 round 1: judge 0 IMPORTANT / 6 NITPICK (CA-1 measurability → true Borel-on-cells remark per HQ ruling; CA-2 note 11 → D.2 reading sentence); SAFE STOP. THM3.md (8 edits) asked of Prover-F; then Haiku; report. Owed at signature: [LS] v1.3, Cor 3 header line, seed labels, Note 7 extended. HQ decision asked: align lock Thm S with signed Thm 2 in v1.3.
- HQ: OK to align lock Thm S with signed Theorem 2 in [LS] v1.3 (verbatim from THM2, every label kept incl. "note (5)"; judge scope check + Haiku comparison; list any downstream pointer change, text-only REVISITs fine; lock change approved by HQ under owner delegation 12-06/07; bundled with Theorem 3 final signature).
- phase 2: THM3.md final (969c92d3; E0, E1, N1–N6); Haiku ledger check launched; LS v1.3 being drafted in parallel (T1 Prover-F).
- phase 2: Haiku CLEAN after judge ruling; PHASE2_REPORT; SAFE STOP; report to HQ (LS v1.3 bundle in progress).
- 2026-12-07 (HQ record): THEOREM 3 + COROLLARY 2 SIGNED by HQ under owner delegation (Fable AGREE / Astra AGREE). Merge bundled with LS v1.3 (judge scope check + Haiku), Cor 3 header line, seed labels, Note 7 extended. Then all proof teams stand down.
- final bundle: Haiku BUNDLE_CHECK 5 PASS + 1 FLAG (ledger line named the signed report commit, not the THM3 commit) → line now names both (969c92d3 THM3.md; signed at a130a434). Merging to main.
- MERGED to main 2429a9ba (bundle); merge SHA filled into THM3.md status. All proof teams stand down; department holds for new orders.
