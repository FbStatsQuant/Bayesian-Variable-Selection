# Thm S and Cor S1 — status

**Status: PROMISING until the council N7-R2 PASS and the Manager's approval are recorded in the final status line of `PROOF.md` §8,
DEFINITIVE thereafter.**
**Version:** PROOF@0.4. **Statement base:** LOCK v1.0.1 (`f47c99eb`).

Thm S(a), Thm S(b) in the note-(5) form, and Cor S1 passed R1. The Manager approved the L-RAND(U) route with a maximum
over the finitely many support sizes. T-24 is N/A on this route. R1 is closed (PASS, no R2; its fixes are re-scored in N7-R2 part (B)). Step 6, the [LS] note (7)
expectation form for (b) only, passed council N7-R1.

| Record | Commit | Result |
|---|---|---|
| Original Sol line check | `5da5aea7` | VERIFIED-WITH-AMENDMENTS. The amendments were applied in `b1527ade`. See `LINECHECK_SOL.md`. |
| Council R1 | `b1527ade` | Opus 9.0, Sol 9.3, Neon 9.3. All three voted PROMISING, zero blockers. |
| Council triage | `22fce272` | See `council/R1_TRIAGE.md`; Manager ruling and fixes in `council/RESPONSE_R1.md`. |
| OPUS-1 Sol delta check | `5da5aea7`→`437296c2` | VERIFIED-WITH-AMENDMENTS: 25 VERIFIED, 6 VWA (2 substantive interface clarifications: L-FLOOR $s_0\ge1$ premise, L-RAND(T) general-noise strong set; 4 NITPICK), 0 ERROR. Amendments applied verbatim. See `LINECHECK_SOL_DELTA.md`. |
| Note (7) Sol line check (Step 6) | `6ebf8b7b`→`1a104165` | VERIFIED-WITH-AMENDMENTS: 18 VERIFIED, 4 VWA (all NITPICK), 0 ERROR. Amendments applied with Fable and Astra. See `LINECHECK_SOL_NOTE7.md`. |
| Council N7-R1 (Step 6 / note (7)) | `94331e65` | Opus 9.2, Sol 9.7, Neon 9.5, zero blockers, no new machinery. See `council/N7_R1_TRIAGE.md`. Manager ruling: math PASS; four status items adopted; three nitpicks declined; run N7-R2. |
| Council N7-R2 (fix-only) | status-edit commit after `94331e65` | Same seats. Scope: (A) the status edits; (B) the R1 fixes `b1527ade`→`6ebf8b7b`, which had the Sol delta check but no council re-score. Result: the final status line of `PROOF.md` §8. |

**L-RAND (U), (Q) — interface errata, Manager ADOPT 11-28.** The authoritative interface is `Dept/wave2/shared/L-RAND.md`.

per-$n$ form: not claimed (Remark 1 dropped, owner scope rule). If taken up later, it would rest on L-RAND(U), with existence
constants only and in probability only, and it needs the NEON-5 failure-event wording.

**Final decision record:** the final status line of `PROOF.md` §8 records the result of council N7-R2 and the Manager's ruling;
DEFINITIVE requires both. No new mathematical text is planned. [LS] note (7) is proved in PROOF.md Step 6 via
`W3-POST2/lemmas/C_expectation.md` case (i) and $E\delta_n\le Cr_n+P(\mathcal A_n^c)$, with its own Sol line check and council N7-R1.
The R1 fixes have the Sol delta check, and their council re-score is N7-R2 part (B). $K_\varepsilon$, $n'_\varepsilon$ are existence constants (not explicit) on this route.
