# Council D-R2 triage — Thm D, FIX-ONLY (Lead-D, 2026-11-28)

The round re-scores the post-R1 fixes F1–F4 (owner rule). Scope: the diff `7bf0a57e` → `386c1992` on `wave2/D` and the
four shared files (PROOF.md v1.0 `7d38229a78c76178`). Brief: `BRIEF_R2.md`. Reviews: `R2_opus.md`, `R2_sol.md`,
`R2_neon.md`. Same seat threads as R1.

| Seat | Correctness | Rigour | Blocking | Items 1–4 |
|---|---|---|---|---|
| Opus 5.5 (high) | 9.4 | 9.2 | 0 | R/R/R/R |
| Sol 6.2 (high) | 9.7 | 9.5 | 1 (SOL-R2-1) | R/R/R/R |
| Neon 4 (high) | 9.7 | 9.6 | 0 | R/R/R/R |

All four adopted R1 findings are RESOLVED at every seat. Every seat scores at least 8.5. No seat found a change to a
statement, bound, constant or proof step. **The bar is not met: one blocker is open.**

| ID(s) | Finding | Blocking | Tag | Recommendation |
|---|---|---|---|---|
| SOL-R2-1 (+ OPUS N3, NEON note 3) | The O-E2 closure is half applied. `shared/L-SIZE.md:112` says "CLOSED: E2(ii) VERIFIED" and then keeps the old body: "E2(ii) … has no cross-family line check" and "Needed before Thm S cites E2(ii): one line-check …". `D/STATUS.md:59–61` keeps the old pending bullet under a heading that says CLOSED. The diff created the contradiction (before it, both said PENDING). Thm D does not consume E2(ii); Thm S does, and L-SIZE.md is its authoritative interface. | Sol: yes. Opus, Neon: no | SUBSTANTIVE (a regression in a check record; no mathematics) | **ADOPT.** Sol's exact old→new text (`R2_sol.md`): two sentences in `L-SIZE.md:112`, one bullet in `STATUS.md:59–61` |
| OPUS N1, SOL note, NEON note 1 | `PROOF.md:475–476` (§12) repeats "Every step is written here or cited at a checked sha." The same diff introduced it. | no | NITPICK (a regression, one sentence) | ADOPT only if a fix commit is made for SOL-R2-1 (delete the second copy); otherwise DECLINE |
| OPUS N2, SOL note, NEON note 2 | The PROOF.md header and STATUS row 1 say "no R2". | no | NITPICK | No separate edit: the D-R2 check-record line covers it |
| OPUS N4 | `PROOF.md:107` pins `DIST12.md` l.50–64, the §1 row l.50–63. Both are correct. | no | NITPICK (citation) | DECLINE |

**Lead's recommendation: ANOTHER ROUND (D-R3, FIX-ONLY, last allowed round).** SOL-R2-1 is real and small. Astra writes
the fix (check-record text, its remit), Fable and Lead-D cross-check, one exchange. D-R3 covers only that fix diff, on the
same three seat threads. If the Manager rules that the blocker is a record-only item that needs no round, the alternative
is PASS with the fix declined; I do not recommend it, because Lead-S reads this row.
