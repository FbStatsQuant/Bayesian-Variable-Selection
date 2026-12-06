# Corollary 3 protocol run: state (owner order 2026-12-06)

Coefficient contraction around β^C under misspecification; inputs Thm M and Cor M1 (as signed, with A9′). Independent of
B1. Phase 1 ≤ 5 rounds. Runs in parallel with Theorem 5 phase 1. Owner plan: after T5 and Cor 3, theory pauses.

| seat | provider / model | task id |
|---|---|---|
| Prover-F | claude-personal claude-fable-5-2 high (owner order) | node:delegated-task:command%3Amcp%3A24673093-0617-464d-a231-410b69f5e10c%3Adelegate-task%3A8fd1065e-f3b0-49f0-aa0d-b6e26bc9ef24 |
| Prover-A | codex gpt-6.2-astra high | node:delegated-task:command%3Amcp%3A24673093-0617-464d-a231-410b69f5e10c%3Adelegate-task%3Adbf9a57a-1bf0-4e37-b29c-1a86527789e9 |
| Council-Fable | claude-personal claude-fable-5-2 high | node:delegated-task:command%3Amcp%3A790eb5a2-f6d6-42a9-b769-34aea5563926%3Adelegate-task%3Aa7a155e3-d689-44c8-8e98-73a66f2f3347 |
| Council-Astra | codex gpt-6.2-astra high | node:delegated-task:command%3Amcp%3A790eb5a2-f6d6-42a9-b769-34aea5563926%3Adelegate-task%3A4c40bc6e-4722-4fa1-ad85-77f0e847e371 |
| Council-Neon | antigravity gemini-4-neon high | node:delegated-task:command%3Amcp%3A790eb5a2-f6d6-42a9-b769-34aea5563926%3Adelegate-task%3A44691a9a-b1f4-451b-8932-590715000125 |
| Judge | claude-personal claude-fable-5-2 high | node:delegated-task:command%3Amcp%3A60065259-5fc6-4261-937b-011b4bee376e%3Adelegate-task%3A4ed08337-d159-418a-90c6-7e2e7d258d2d |
| Citation verifier | claude-personal claude-sonnet-5-5 high | node:delegated-task:command%3Amcp%3A790eb5a2-f6d6-42a9-b769-34aea5563926%3Adelegate-task%3A53e1b4ff-7450-4c19-9188-409093dbb3ce |

## Log
- 2026-12-06: branch dept/theory-cor3 from main; round 1 brief; provers launched.
- round 1: drafts A and F in; merge to Prover-F.
- round 1: MERGED.md (headline: prediction-norm contraction, no beta-min); 11 literature items → verifier; council launched in parallel.
- round 1: council reviews (CA 3/4, CF 3/6, CN 3/3); CITE_VERIFY (8 read, 3 White papers UNREACHABLE → owner); judge launched.
- round 1: judge 6 IMPORTANT / 9 NITPICK; D⁺ = pinned Lemma D⁺ (option a); ledger on main 96f38694; PACKAGE.md to provers; verifier addendum (A2). DEPENDENCY to track: Theorem 1 brief must ask for the model-size clause in its statement.
- round 2: verifier addendum: (A2) VERIFIED (bounded centred covariates; conflicts with Gaussian designs, so not for L-09's Gaussian leg); (A5)(b) VERIFIED. Round-1 record ERROR on (A6) (lower bound, not upper); erratum requested; L-08(b) Test in the ledger cites (A6) for finiteness → judge must correct in round 2.
- round 2: drafts A and F in; merge to Prover-F.
- round 2: MERGED.md (unified; 'For the judge' L-08(b) wording; L-10 cell display note); council fix-check launched.
- round 2: fix-checks CF/CA/CN 6/6 FIXED, 0 remarks (82b014ab); judge R2 asked (J1 closure, L-08(b) Test fix (A6)->(A3)+(A7) + centred bound, L-10 delimiters, pause check). Pinned Lemma D⁺ files (for the Theorem 1 dependency): Dept/wave2/D/PROOF.md v1.1 @97b9b890 sha256 917441014785cc60 (§3.3, Lemma D-3.1(a),(b),(c2),(c3), §6 Steps 0–5); Dept/wave2/M/PROOF.md Lemma R-M1(a)–(d) @97b9b890 sha256 92a063a7dd52b1b4; Wave3/W3-DIST/lemmas/DIST12.md @111c31af7990b881 (DIST-1 (1.1); claims.tsv:484).
- round 2: judge 6/6 closed, L-08 passed, L-10 display fix, SAFE STOP (fc617205); ledger main 761da5a9; PROPOSAL_FINAL (text-only) asked of Prover-F; then Haiku check, report.
- 2026-12-06 OWNER ORDER (via HQ): all Fable seats on Claude Personal (claude-personal, claude-fable-5-2, high); seat table updated; other seats unchanged.
- phase 1: Haiku LEDGER_CHECK CLEAN (after markup-only fix); PHASE1_REPORT; SAFE STOP, report to HQ; WAITING for owner.
- 2026-12-06 OWNER ORDER (via HQ): all Claude Work children on Claude Personal (any model); seat table updated.
- 2026-12-06 OWNER RULE (via HQ): phase 1 signed by HQ after reviews by HQ's two advisers; concerns -> fix round under protocol. Phase 2 HELD until HQ's word.
- 2026-12-06: phase 1 SIGNED by HQ under owner delegation (Fable AGREE / Astra AGREE-after-note-5); D⁺ accepted; text-only fixes (note 5, O-8, report label). PHASE 2 started (cap 4); brief to both provers. Standing condition: Theorem 1's phase-1 brief puts the size clause in Theorem 1 and Corollary 2(i).
- phase 2 R1: drafts A and F in; merge to Prover-F.
- phase 2 R1: MERGED.md (F layout + A's arguments; O-5, O-6 settled); council full review launched.
- phase 2 R1: council CF 0/9, CA 2/4, CN 0/2 (important/minor); judge R1 asked.
- phase 2 R1: judge IMPORTANT 3 (J6-1 D⁺ scale step; J6-2 radius sentence + reading F-10; J6-3 restore §2.3 premises) / NITPICK 13; readings F-1, F-2, F-10 readings; ledger none; round 2 = fix-check. PACKAGE to both provers. Signer note: note 3 lower bound now proved (Prop SH) — optional text-only edit at sign-off.
- phase 2 R2: drafts A and F in; merge to Prover-F.
- phase 2 R2: MERGED.md (F + A's additions; J6-2 ruled text + one proved sentence); council fix-check launched.
- phase 2 R2: fix-checks CF 20/0, CA 20/0, CN 17/0 FIXED, 0 remarks; judge R2 asked.
- phase 2 R2: judge 16/16 closed; SAFE STOP (2 of 4). Final COR3.md (judge §5) asked of Prover-F; note-3 option (judge §7) put to HQ.
- phase 2: Haiku check FAIL(1) → judge HAIKU_RULING: notation only, CLEAN; PHASE2_REPORT; SAFE STOP; report to HQ for adviser sign-off.
- 2026-12-06: COROLLARY 3 SIGNED (HQ under owner delegation; Fable + Astra AGREE); merged to main. COR3.md status SIGNED + header hash; ledger users updated. Cor 3 team STOOD DOWN. For Writing at hand-off: the manuscript's Cor 3 footnote can drop 'proof in progress'.
- 2026-12-06: Theorem 1 SIGNED → REVISIT (citations and pins only): judge REVISIT_T1.md, edits R-1…R-20, no statement/maths/ledger change; [LS] v1.2 addendum asked; then Prover-F applies, Haiku check.
- REVISIT: R-1…R-20 applied (8c6667a4); Haiku check 0 FAIL / several FLAGs (R-11 sentence missing; R-7 header claim; THM1 pin label; L-07 "parts"; L-08 status wording) → judge.
- REVISIT: judge REVISIT_HAIKU_RULING (H-1..H-3 text-only; CLEAN with them); applied by script (each old text once; 3 hunks vs 8c6667a4). REVISIT DONE (citations and pins only; no statement/maths/ledger change); merged to main.
