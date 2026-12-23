# Lead-M — Response to Proof Council CM1-R1 (Thm M, Cor M1), 2026-11-28

**Reviewed:** PROOF.md v1.2 at `e607d552`; diff `2b76d181` → `e607d552`, `Theory_work/Dept/wave2/M/` only. Same three seat
threads as R1. **Scores (Thm M / Cor M1):** Opus 9.3 / 9.2, Sol 9.6 / 9.7, Neon 9.7 / 9.6. DEFINITIVE-ready (Thm M, Cor M1(i),
Cor M1(ii)): yes from all three. 0 blocking, 0 regressions. **Manager ruling (triage at `eb1b0832`): PASS, no CM1-R2.**

## Part (A): R1 fixes (fix-only)
SOL-1, SOL-2 = NEON-2, SOL-2 = NEON-1, SOL-3, OPUS-1, OPUS-3, NEON-3, and the R1 housekeeping H1–H3 with the status words:
8/8 RESOLVED at every seat. No fix was needed.

## Part (B): pin update v1.1 and Cor M1(ii) update v1.2
Every pin and LF sha16 was re-computed by all three seats and matches. Status words, check coverage by commit, interfaces
(I-1)–(I-3), §9 T-24 and the §10 Cor M1 row were confirmed. No line of §§1–8 changed since `5a0890e4`.

## Round summary (finding → decision → authors)

| Finding | Decision | Drafted by | Agreed by |
|---|---|---|---|
| OPUS-CM1-1 (§0a L-SCORE(2) cell: Lean pointer "axiom G1"; NON-BLOCKING, optional) | DECLINED (Manager): a nitpick in a cell unchanged since v0.3. The Manager records it in the dept LOG as a note for the future Lean phase. No proof-file edit. | — | — |
| SOL: no findings. NEON: no findings. | — | — | — |

## The one edit after the round
PROOF.md §11 item 5, final status line: PENDING → DEFINITIVE (reviewed head `e607d552`, the scores, the Manager's PASS). Its
form was fixed before the round (draft E10: Lead-M bullet, first paragraph Fable; cross-checked by Astra and Fable). No
other line of PROOF.md changed after the round.

## Authorship of the reviewed v1.2 text (`FIX_LOG.md` row CM1)

| Edit | Location | Drafted by | Cross-checked / agreed by |
|---|---|---|---|
| E1 | header, version line | Lead-M | Fable AGREE; Astra AGREE |
| E2 | header, status paragraph and check coverage by commit | Fable (replaced the Lead-M draft; Thm D pin and council phrase from Astra) | Astra AGREE (settle); Lead-M |
| E3, E8 | §0a L-POST row; §11 item 3 | Lead-M | Astra AGREE (re-hashed); Fable AGREE |
| E4 | §0a Thm S row | Fable (replaced the Lead-M draft; council phrase Astra) | Astra: see settle line; Lead-M |
| E4b | §0a Thm D row | Astra (replaced the Lead-M draft) | Fable AGREE; Lead-M |
| E5, E6 | §9 T-18, T-24 | Lead-M | Astra AGREE; Fable AGREE |
| E7 | §11 item 1 | Fable (added sentences; "Steps 0–5") ; Lead-M (L-RAND parenthesis) | Astra AGREE; Lead-M |
| E9 | §11 item 4 | Fable (whole item; Thm D sentence from Astra) | Astra AGREE; Lead-M |
| E10 | §11 item 5 | Fable (first paragraph); Lead-M (status bullet) | Astra AGREE; Fable AGREE |
| N1 | §10 row "§8 Cor M1" | Fable (new item) | Astra AGREE; Lead-M |
| E12 | `council/RESPONSE_R1.md` addendum | Lead-M (first sentence); Astra (second sentence) | Fable AGREE |

**Settle line (one exchange, ≤ 15 min; `.rc_tmp/leadM/CM1_SETTLE_ASTRA.md`):** Astra AGREE on Fable's E2, E4b, E7, E9, E10 and N1.
Astra OBJECT (minimal) on E4: "Cor M1 applies Thm S as stated and cites no part of L-RAND" → "Cor M1 applies Thm S as stated;
the L-RAND(U) pin identifies the route used in its proof" (the file does cite L-RAND in §9 T-24); adopted. Fable AGREE on every
Astra item. No open difference.

## Left unclaimed, by decision
The optional expectation sentence of [LS] Cor M1 note (2) ("not part of Criterion 2") stays unclaimed (Manager, 2026-11-28).

## Final status
Thm M, Cor M1(i) and Cor M1(ii): **DEFINITIVE** (PROOF.md §11 item 5). Cor M1 rests on Thm D v1.0 (`dept/theory` `a5349603`)
and Thm S PROOF@0.4 (`dept/theory` `6d130fde`), both DEFINITIVE. No change to LOCK v1.0.1 was requested at any point.
