# Proof Council CM1-R1 — SOL (Sol 6.2, high)
Commit reviewed: e607d5522838fa0c9659421c47e4505886def8ba
SCORE_THM_M:  9.6 / 10   (bar 8.5)
SCORE_COR_M1: 9.7 / 10   (bar 8.5)
DEFINITIVE-ready (Thm M / Cor M1(i) / Cor M1(ii)): yes / yes / yes
BLOCKING findings: 0      Regressions: 0

## Part (A): R1 fixes

| # | R1 item | RESOLVED / PARTIAL / NOT RESOLVED | Evidence (file:line) |
|---|---|---|---|
| A1 | SOL-1 | RESOLVED | At 5a0890e4, PROOF.md:453 and :480 mark A-2 inapplicable and record approval of the L-RAND(U) route. Lead-S's RESPONSE_R1.md:4 at 437296c2 confirms the ruling. |
| A2 | SOL-2 = NEON-2 | RESOLVED | PROOF.md:325 and :474 at 5a0890e4 derive the IG moments from the density, lem:IGint, and the Gamma recurrence. G1 remains attached to the relevant Gaussian identities. |
| A3 | SOL-2 = NEON-1 | RESOLVED | PROOF.md:60, :235–239, and :472 at 5a0890e4 identify the registered P6 order bound and propagate the pathwise constants through (4.1), (7.1), and (7.2). |
| A4 | SOL-3 | RESOLVED | PROOF.md:52 at 5a0890e4 distinguishes the package status in registry row 483 from the T03♯ status in row 11 and cites LC-A for the P1 steps used. |
| A5 | OPUS-1 | RESOLVED | PROOF.md:56, :361, and :482 at 5a0890e4 make SL0(iii)–(iv) primary and L-POST item 2 its restatement. PROOF.md:54 and :480 at the reviewed head record the final L-POST pin. |
| A6 | OPUS-3 | RESOLVED | PROOF.md:383–387 at 5a0890e4 identifies each outer sampling event as a candidate-data event and equates its full-law probability with its probability under the candidate pushforward law. |
| A7 | NEON-3 | RESOLVED | PROOF.md:52 at 5a0890e4 includes the quadratic form from P1 lem:spec(a), PROOF_v3.tex:93. |
| A8 | H1–H3 and T-18 | RESOLVED | At 5a0890e4, PROOF.md:417–422 and :480 record the D interface and onset, :55 gives the L-HELL@0.1 pin, :261–262 separates the pathwise bound from its random onset, and :6, :447, and :483 record the historical status and planned pin update. |

## Part (B): findings

| ID | Severity | Location (file:line or §) | Finding | Exact old → new text |
|---|---|---|---|---|

No findings.

- Recomputed LF sha16 values from the pinned Git blobs. L-HELL at 94b7ee11 is d37295316eda3ac8. L-POST, L-RAND, and Thm S at 6d130fde are 84debdd57b010baa, 2fb3d467b737ad84, and 80521319268a46b0. Thm D at a5349603 is d69d0076e30fa2c9. All five match origin/dept/theory at 51b62e6d. I also checked the historical v1.1 pins and the H-pop and SL0 source hashes. The shared lemmas retain their statement and proof text.
- Thm S's final status entry at S/PROOF.md:277 records the N7-R2 scores, all twelve resolutions, and Manager PASS. Thm D's header and D/PROOF.md:478, read together, record R1 and the subsequent D-R2 and D-R3 dispositions. The M header's check coverage agrees with the commit history and the four review scopes. The header and T-18 correctly make the status depend on the final entry in §11 item 5. Each Cor M1 part can become DEFINITIVE once that entry records PASS and Manager approval because its upstream theorem already has that status.
- Thm S's locked statement block, note (5) thresholds, and Steps 0–5 match the v0.3 delivery exactly. Thm D's proof through §11 is unchanged from 94b7ee11. The candidate law, posterior, constants, and onsets in (I-1)–(I-3) therefore continue to match both theorem interfaces. T-24 identifies the approved L-RAND(U) route. The §10 row correctly inherits the Lean dependencies of the consumed conclusions, with Step 6 outside that dependency.
- The locked statement block and §§1–8 of M/PROOF.md are unchanged in both updates from 5a0890e4. The subsequent edits to the consumes table, checklist, Lean annotation, and check record preserve all mathematical steps.

## What would raise each score to the bar (if below it)

Both scores clear 8.5. The status transition is governed by the final status entry in §11 item 5.
