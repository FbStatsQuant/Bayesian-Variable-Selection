# Lead-M — Response to Proof Council R1 (Thm M, Cor M1), 2026-11-28

**Reviewed:** PROOF.md v0.3 at `2b76d181`. **Scores:** Opus 9.2 / 8.9, Sol 9.5 / 9.6, Neon 9.4 / 9.3 (Thm M / Cor M1); PROMISING
(Cor M1) yes from all three; 0 blocking. **Manager ruling: PASS, no R2.** ADOPT SOL-1, SOL-2 (= NEON-1, NEON-2), SOL-3, OPUS-1,
OPUS-3, NEON-3; DECLINE OPUS-2. SOL-1 updated by the Manager's S-4 ruling (Lead-S route L-RAND(U) approved). Corrections only; no
council re-check. Result: PROOF.md **v1.0**.

## Round summary (finding → fix → authors)

| Finding | Fix (PROOF.md location) | Drafted by | Cross-checked / agreed by |
|---|---|---|---|
| SOL-1 (T-24 route) | §9 T-24: "N/A on this route (A-2 not needed)", L-RAND(U) approved; §11 item 1 proviso dropped (D8b) | Manager wording; Lead-M draft (D1, D8b) | Astra AGREE; Fable AGREE |
| SOL-2 = NEON-2 (IG moments not G1) | §6 Lean note; §10 row §6 (D2) | Astra (replaced Lead-M draft) | Fable AGREE; Lead-M |
| SOL-2 = NEON-1 (P6 registered in O-form) | §4 Lean note; §10 row Lemma L; §0a LIL cell (D3) | Fable (owner; replaced Lead-M and Astra drafts, keeps Astra's points) | Astra: see settle line below; Lead-M |
| SOL-3 (registry rows 11 vs 483) | §0a L-SCORE(1) status cell (D4) | Lead-M | Astra AGREE; Fable AGREE (checked `claims.tsv`) |
| OPUS-1 (L-POST is a draft) | §0a L-POST row (SL0 primary, L-POST restatement); §7 Step 3; §11 item 3 (D5) | Lead-M | Astra AGREE (re-hashed L-POST); Fable AGREE |
| OPUS-3 (P* vs candidate law) | §8.1 R-M1(d) (D6) | Fable (owner; replaced Lead-M and Astra drafts, keeps Astra's "sampling event" point) | Astra: see settle line; Lead-M |
| NEON-3 (`lem:spec`(a) missing from quote) | §0a L-SCORE(1) row (D7) | Lead-M | Astra AGREE; Fable AGREE ([P1] l.93) |
| OPUS-2 (Lean route for λ_min) | — DECLINED (Manager) | — | — |

Housekeeping folded in (not council findings):

| Item | Fix | Drafted by | Agreed by |
|---|---|---|---|
| H1 Lead-D confirmed (I-1)–(I-3) at `9077fbea` | §8.3 header and (I-3) onset detail; §11 item 1; §0a Thm D / Thm S status cells (D8) | Lead-M; edits 2–3 Fable; Lead-S cell Astra (Lead-M: "R1 PASS per Manager ruling") | Astra (D8 owner): see settle line; Fable |
| H2 L-HELL@0.1 (`9077fbea`, sha16 `d95b488724553c31`) | §0a L-HELL row (D9) | Lead-M | Astra AGREE (re-hashed, §3/§4 checked); Fable AGREE |
| H3 FB-3 wording (Astra's cross-check objection) | §5 after (5.2) (D10) | Fable (owner; Astra's first sentence kept) | Astra (original objector); Lead-M |
| Status words (T-18) | header: Thm M DEFINITIVE with check record; Cor M1 PROMISING (conditional); §9 T-18; §11 item 4 (pin update) | Lead-M | — (status per Manager ruling) |

**Settle line (one exchange, ≤ 15 min; `.rc_tmp/leadM/R1_SETTLE_ASTRA.md`):** Astra AGREE on Fable's D3, D10 and on Fable's D8 edits 2–3. Astra OBJECT (minimal) on D6 — "each event" → "each sampling event" (the inner event $d_H>\epsilon$ also depends on the draw); adopted, consistent with Fable's text. Astra corrected the Lead-S status-cell citation to `437296c2`, `council/RESPONSE_R1.md:4`; adopted. No open difference.

## Open after R1 (no council needed, per Manager ruling)
- Pin update after Lead-S and Lead-D deliver: final L-POST and L-HELL versions; clear the Cor M1 conditional (§11 item 4).
- Cor M1 status stays capped by Thm D and Thm S.

**Addendum, 2026-11-28 (owner's rule):** every proof-text change is scored by a council. Council CM1-R1 covers the R1 corrections (v1.0) in part (A), a fix-only re-score, and the later pin and status updates (v1.1, v1.2) in part (B); see `council/CM1_R1_*.md` and PROOF.md §11 item 5.
