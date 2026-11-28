# Lead-M Proof Council CM1-R1 — triage (2026-11-28; reviewed commit e607d552, PROOF.md v1.2)

Scope (owner's rule; Manager orders of 2026-11-28): the diff `2b76d181` → `e607d552` on `Theory_work/Dept/wave2/M/`.
Part (A): fix-only verification of the R1 fixes (`2b76d181`→`5a0890e4`). Part (B): review of the pin update v1.1
(`5a0890e4`→`268c0355`) and of the Cor M1(ii) update v1.2 (`268c0355`→`e607d552`). Same three seat threads as R1.

| Seat | SCORE_THM_M | SCORE_COR_M1 | DEFINITIVE-ready (Thm M / Cor M1(i) / Cor M1(ii)) | BLOCKING | Regressions |
|---|---|---|---|---|---|
| OPUS (claude-opus-5-5, high) | 9.3 | 9.2 | yes / yes / yes | 0 | 0 |
| SOL (gpt-6.2-sol, high) | 9.6 | 9.7 | yes / yes / yes | 0 | 0 |
| NEON (gemini-4-neon, high; provider reported gemini-4-neon-high) | 9.7 | 9.6 | yes / yes / yes | 0 | 0 |

Bar met by every seat (≥ 8.5), 0 open blockers, 0 regressions. **Lead-M recommendation: PASS, no CM1-R2.**

## Part (A): R1 fixes, fix-only verification

| # | R1 item | OPUS | SOL | NEON |
|---|---|---|---|---|
| A1 | SOL-1 (T-24 route) | RESOLVED | RESOLVED | RESOLVED |
| A2 | SOL-2 = NEON-2 (IG moments not G1) | RESOLVED | RESOLVED | RESOLVED |
| A3 | SOL-2 = NEON-1 (P6 in O-form) | RESOLVED | RESOLVED | RESOLVED |
| A4 | SOL-3 (registry rows 11 vs 483) | RESOLVED | RESOLVED | RESOLVED |
| A5 | OPUS-1 (L-POST: SL0 primary) | RESOLVED | RESOLVED | RESOLVED |
| A6 | OPUS-3 ($P^*$ vs candidate law) | RESOLVED | RESOLVED | RESOLVED |
| A7 | NEON-3 (`lem:spec`(a)) | RESOLVED | RESOLVED | RESOLVED |
| A8 | R1 housekeeping H1–H3, status words | RESOLVED | RESOLVED | RESOLVED |

8/8 RESOLVED at every seat; no PARTIAL, no NOT RESOLVED.

## Part (B): pins, status words, interfaces, no silent proof change

All three seats re-computed every LF sha16 (L-HELL `d37295316eda3ac8` at `94b7ee11`; L-POST `84debdd57b010baa`, L-RAND
`2fb3d467b737ad84`, Thm S `80521319268a46b0` at `6d130fde`; Thm D `d69d0076e30fa2c9` at `a5349603`): all match. All three
confirm: the status form "PROMISING until … DEFINITIVE thereafter" is true before and after a PASS, with the final status
line of §11 item 5 the only state-dependent sentence; the check coverage by commit is accurate; Thm S's locked block and
Steps 0–5 and Thm D's proof are unchanged, so (I-1)–(I-3) stand; T-24 and the §10 Cor M1 row are right; `5a0890e4` →
`e607d552` changes no line of §§1–8.

## Findings

| ID | Seat severity | Tag | Finding (short) | Recommendation |
|---|---|---|---|---|
| OPUS-CM1-1 | NON-BLOCKING (the seat calls it optional) | NITPICK | §0a L-SCORE(2) row, last cell, still reads "as above (Lean tier 2, axiom G1)"; after the SOL-2 = NEON-2 fix, §6 and §10 attribute the IG conditional moments to [P1] `lem:IGint`. The seat states the three places do not contradict each other on the mathematics. | **DECLINE.** The cell is unchanged since v0.3 (it is a context line of the reviewed diff, not a fix location and not a regression), so it is outside a fix-only round. It is a Lean pointer; §6 and §10, the Lean notes proper, are correct. Adopting it would be a new proof-text edit after a passed round, which by the owner's rule needs its own round. Hand to the Lean phase as a note. |

SOL: no findings. NEON: no findings.

## After the ruling
On PASS, the only edit is the final status line of §11 item 5 (PENDING → DEFINITIVE with the reviewed head `e607d552`,
the scores and the Manager's ruling), plus the record files (`council/RESPONSE_CM1_R1.md`, `FIX_LOG.md` row). Then a
normal merge into `dept/theory`, touching only `wave2/M/`.

Not in scope, for the Manager's information only: [LS] Cor M1 note (2) (the optional expectation sentence, "not part of
Criterion 2") is not claimed in PROOF.md (§0a Thm S row says so). Thm S Step 6 now proves the matching form for Thm S(b),
so the sentence could be added later as a short consequence through Lemma R-M1; that would be a new claim with its own
protocol. Lead-M does not propose it.

## Authorship of the reviewed text (v1.2; details in `FIX_LOG.md` row CM1)
Lead-M: E1, E3, E5, E6, E8, E10 status bullet. Fable: E2 (status paragraph), E4 (Thm S cell), E7, E9, E10 first
paragraph, N1 (§10 Cor M1 row). Astra: E4b (Thm D cell), the council phrases in E2/E4, the L-RAND clause of E4 (settle),
the Thm D sentence of E9, E12 second sentence. Each of the three cross-checked the other two; one settle exchange
(Astra OBJECT on one clause of E4, adopted); no open difference.
