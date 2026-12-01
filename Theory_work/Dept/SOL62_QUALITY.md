# gpt-6.2-sol quality log (owner, HQ 11-17)

One line per gpt-6.2-sol review. Verdict vs what we'd expect from the 6.1 family on four points:
**F** = real findings caught · **N** = false positives / nitpicks (BETTER = fewer) · **B** = fidelity to the brief (scope, format) · **S** = speed / cost.
Each point is BETTER / SAME / WORSE, plus one short reason. Alarm rule: two WORSE in a row on substance (F or N) → tell HQ at once.
Leads append their own lines (manager checks); the daily report gives the running tally.

| date | ticket | review type | F | N | B | S | reason |
|---|---|---|---|---|---|---|---|
| 2026-11-17 | SOL62 A/B case1 (W3-MISR-R L1) | statement lock, replay vs 6.1 same inputs | BETTER | SAME | BETTER | WORSE | both caught KL + 3/3; 6.2 +1 verified +2 plausible, verdict = stored; 0 false each; ≈5 vs ≈2–3 min |
| 2026-11-17 | SOL62 A/B case2 (W3-D2 R1) | council seat, replay vs 6.1 same inputs | SAME | WORSE | SAME | SAME | both caught lgamma F1 + "P=0" point; 6.2 false REJECT of Thm2X on a null-event caveat + 1 nit; 6.1 gave no decisions |
| 2026-11-17 | SOL62 A/B case3 (W3-MISR-R K2) | clean-control re-check, replay vs 6.1 same inputs | SAME | SAME | SAME | SAME | both exact (2 RESOLVED, 0 new, 2 VERIFIED); ≈2 vs ≈3 min |
| 2026-11-17 | W3-FAMC (R1) | line check (statement + assembly) | BETTER | BETTER | SAME | SAME | 11 points, all genuine (0 false, 0 nit); MAJOR §1R overclaim caught with a concrete case; S not timed |
| 2026-11-17 | W3-FAMC (R2) | diff round | BETTER | SAME | SAME | SAME | 5 points, all genuine; caught a MAJOR introduced by the R1 fix (group signs, θ=(1,−2)) |
| 2026-11-17 | W3-FAMC (R3) | council seat | BETTER | SAME | SAME | SAME | 4 F + 3 E, all genuine; per-claim REJECT on provenance/registry only (math PASS), warranted |
| 2026-11-17 | W3-FAMC (R4) | council diff check | BETTER | SAME | BETTER | SAME | 1 F genuine: ran the ingest converter and caught the `|x|` registry-block parse defect the Opus seat missed |
| 2026-11-17 | W3-FAMC (R5) | council confirmation | SAME | SAME | SAME | SAME | clean confirm, ran converter + verify, 0 findings (lead) |
| 2026-11-18 | pre-Lean Sol-1 (C1 audits) | final-text confirmation | SAME | SAME | SAME | — | ACCEPT ×2; 1 observation, agreed by the Fable |
| 2026-11-18 | pre-Lean Sol-2 (READER R4/R5) | final-text confirmation | BETTER | SAME | SAME | — | caught a real card overclaim (6L↔9C, S2-1; consultant AGREE) + 2 status quotes |
| 2026-11-18 | pre-Lean Sol-3 (W3-D2 + D3) | final-text confirmation | SAME | SAME | SAME | — | ACCEPT ×5; 3 local stale-wording points |
| 2026-11-18 | pre-Lean Sol-4 (track V R4) | final-text confirmation | BETTER | SAME | SAME | — | 2 real dossier overreaches in the unreviewed B8 edit |
| 2026-11-18 | pre-Lean T4 Sol adversarial | blind adversarial | SAME | WORSE | SAME | — | 3 Lean points; 1 (p = 1) already ruled at W3-T03ACC (Fable OBJECT) |
| 2026-11-18 | pre-Lean T5 Sol adversarial | blind adversarial | SAME | SAME | SAME | — | corroborated Astra's 'equivalent' overclaim independently + 1 new Lean point |

| 2026-11-18 | pre-Lean Sol-5 (D5P landed, NA_DROP v1.2, MEAS-D MEASD7) | final-text confirmation | BETTER | SAME | SAME | — | caught LIST-CODE (v) 'exact-branch run' vs status exact (resource_limit before enumeration), missed by earlier D5P rounds; independently re-found T6 F3 (b-1); MEAS-D PASS with 3 wording items; 0 false |
| 2026-11-18 | pre-Lean Sol-5b (D5Pa + NA_DROP v1.3 deltas) | delta read | BETTER | SAME | SAME | — | all 7 Sol-5 fixes verified; caught b′-1, an overreach the Opus R2 seat's C-1 sentence had introduced (tail allocation vs (D)), = T6-1; 2 wording points, 0 false |
| 2026-11-18 | pre-Lean Sol-6 (NA_DROP v1.4 + DIST-2 delta) | delta read | BETTER | SAME | SAME | — | caught b″-1 (R string creation/interning and global-cache words not bounded in the allocation proof), which the Opus R4 seat passed; DIST-2 clean PASS with 4 checks; 3 genuine wording points, 0 false |
| 2026-11-18 | pre-Lean Sol-7 (NA_DROP v1.5 delta) | delta read | BETTER | SAME | SAME | — | 2 genuine wording overreaches (error-exhaustiveness at L3:35; blanket IMPL-LIST field equality) that the Opus R6 + PURE 9.5 missed; accepted (C) with 4 CHECKED lines; 0 false |
| 2026-11-28 | Wave1 Lead-A Plan Council R3 (v0.5) | council seat, fix-only | BETTER | SAME | BETTER | SAME | caught 2 real arithmetic slips in the new Cor S1 examples (F-1/F-2), each with a counterexample; new points kept out of the verdict per the fix-only brief; ~10 min |
| 2026-11-28 | Wave2 Lead-M proof council R1 (PROOF v0.3) | council seat | SAME | SAME | SAME | — | 3 substantive-minor points (T-24 conditional, Lean axiom filing, registry row split), all accurate; 0 false; scored 9.5/9.6 |
| 2026-11-28 | Wave2 Lead-S line check (PROOF@0.1, 5da5aea7) | line check | SAME | SAME | SAME | — | 14 V / 7 VWA; amendments accurate and applied; no false positives; not timed |
| 2026-11-28 | Wave2 Lead-S proof council R1 (PROOF@0.2) | council seat | BETTER | SAME | SAME | — | found the onset gap (SOL-1) and the unneeded sub-Gaussian route (SOL-2), both adopted; SOL-3 declined as complexity; scored 9.3; not timed |
| 2026-11-28 | Wave2 Lead-S OPUS-1 delta check (5da5aea7→437296c2) | delta line check | BETTER | SAME | BETTER | — | 0 ERROR; 2 real interface clarifications, one backed by a counterexample; corrected a line span Fable and Lead-S had wrong; nitpicks labelled per brief; not timed |
| 2026-11-28 | Wave2 Lead-D Thm D line check (PROOF v0.1 + L-SCALE/L-HELL/L-DES + L-SIZE-E E2(ii)) | line check | BETTER | SAME | SAME | — | 12 MINOR, all genuine (pins, an (R-c) direction, a κ₀ direction, a Thm A(i) overclaim, s vs s_0^r in d_1); LC-5 independently found the exceptional-set issue; recovered the exact D3 carrier from git and closed the diff; first check of E2(ii); 0 false |
| 2026-11-28 | Wave2 Lead-D Thm D council R1 seat | council R1 | SAME | SAME | SAME | — | 5 NON-BLOCKING findings: SOL-3 (a remark misstated DIST-1's range), SOL-4 and SOL-5 (the Lean interface and axiom list against LEAN_PLAN) adopted; SOL-1 and SOL-2 nitpicks declined; 9.5/9.2; 0 false |
| 2026-11-28 | Wave2 Lead-S note (7) line check (6ebf8b7b→1a104165) | line check | SAME | SAME | SAME | — | 18 V / 4 VWA, 0 ERROR; all four amendments accurate nitpicks, labelled as such; one (N22) added a Lean-plan sentence that needed sourcing by Astra; not timed |
| 2026-11-28 | Wave2 Lead-S proof council N7-R1 (Step 6, 94331e65) | council seat | SAME | SAME | SAME | — | scored 9.7; 2 accurate non-blocking nitpicks, 0 false; missed the DRAFT-header issue that Opus found; not timed |
| 2026-11-28 | Wave2 Lead-D Thm D council D-R2 seat (7bf0a57e→386c1992) | council seat, fix-only | BETTER | SAME | SAME | — | 4/4 RESOLVED; 1 BLOCKING regression (SOL-R2-1: O-E2 marked CLOSED while the old pending text stayed in L-SIZE.md and STATUS.md), genuine, with exact old→new text; found the STATUS.md part that Opus and Neon missed; kept the other points as non-blocking notes per the brief; 9.7/9.5; 0 false; not timed |
| 2026-11-28 | Wave2 Lead-S proof council N7-R2 (fix-only, 3def1282) | council seat, fix-only | SAME | SAME | BETTER | — | 12/12 RESOLVED with evidence per item; recounted both line-check tables; kept to the fix-only brief; its one new point is an accurate wording mismatch in the status line; scored 9.8; not timed |
| 2026-11-28 | Wave2 Lead-D Thm D council D-R3 seat (b956761d→d641e265) | council seat, fix-only | SAME | SAME | SAME | — | 2/2 RESOLVED, 0 blocking, no notes; recomputed the E2(ii) source sha itself; carried its R2 scores forward (9.7/9.5) as the brief's fix-only rule requires; 0 false; not timed |
| 2026-11-28 | Wave2 Lead-M council CM1-R1 seat (2b76d181→e607d552) | council seat, fix-only + pin review | SAME | SAME | SAME | — | 8/8 RESOLVED with file:line evidence at the fix commit; all five hashes plus the historical v1.1 pins and source hashes re-computed; 0 findings, 0 false, 0 nitpicks; 9.6/9.7; not timed |
| 2026-12-01 | Lead-K A6-SNR council R1 (514bc08d) | council seat | F BETTER | N SAME | B SAME | S — | found the only real error in the lock text (SOL-1: nonsingularity missing from the new G-b sufficiency sentence; two-identical-candidates counterexample) that Opus and Neon both passed; 4 accurate minor points, 0 false; missed the stale Step 0 clause in 05f (Neon) and under-rated the G-a/G-b hand-off gap; 8.4 |
| 2026-12-01 | Lead-K A6-SNR council R2 fix-only (e3a3ad85..92890878) | council seat | F SAME | N SAME | B SAME | S — | 5/5 of its R1 findings RESOLVED, 0 new, 9.6; rebuilt paper clean; stayed in fix-only scope |

## Running tally
F: BETTER 17 / SAME 16 / WORSE 0 · N: 1/30/2 · B: 5/28/0 · S: 0/8/1 (33 gpt-6.2-sol reviews: 3 A/B + 5 W3-FAMC + 10 pre-Lean + 13 Wave 1–2 + 2 lock v1.1; pre-Lean and Wave 2 S not timed). The pre-Lean Astra (gpt-6.2-astra) lines are in PRE_LEAN_PASS/SOL62_LINES.md. Alarm rule (two WORSE in a row on F or N): not triggered.
