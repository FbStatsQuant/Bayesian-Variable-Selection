# Lead-S proof council R1 — response and corrections

**Round summary.** Council R1 on `b1527ade`: Opus 9.0, Sol 9.3, Neon 9.3; all PROMISING; 0 blocking; no regressions.
Manager ruling (2026-11-28): **PASS, no R2**; route change (L-RAND(U) + max over $s_0$) APPROVED; Remark 1 DROPPED
(per-$n$ form deferred, owner scope rule); L-RAND (U), (Q) registered as interface errata in `shared/L-RAND.md`.
Corrections drafted and cross-checked jointly by Lead-S, Fable (Lead-S adviser, math) and Astra (Lead-S adviser,
interfaces); adviser text used on every difference.

| finding | fix | written by | agreed by |
|---|---|---|---|
| SOL-1 (SUBSTANTIVE) | PROOF Step 4: $\lceil c/(c-c_0(s,A))\rceil$ added to $n'_\varepsilon$; parenthetical explains monotonicity in $c_0$ and that the term is displayed, not used | display: Lead-S; parenthetical: Fable | Astra (math, sources), Lead-S |
| SOL-2 (SUBSTANTIVE) | L-FLOOR Step 2 (ii): energy bound by B1(c)'s deterministic calculation on $\mathcal E_1$ (`B1.md:67-70`; corrected from 66-69 by the OPUS-1 delta check), no sub-Gaussian hypothesis | Lead-S draft, Fable final (line ref + closing clause) | Astra, Lead-S (line range verified) |
| NEON-4 | status lines of L-FLOOR, L-RAND updated (verdicts pinned to `5da5aea7`) | Astra | Lead-S; Fable (cross-check below) |
| SOL-4 / OPUS-3 | T-24 → N/A on this route (PROOF §6 row and Route section) | Lead-S | Astra, Fable |
| Remark 1 drop (Manager) | PROOF §5 item 1 deleted, renumbered, header "Remarks"; check-record line annotated; §8 open items closed | Lead-S; header + check-record line: Fable; §8 text: Astra | Fable, Astra |
| L-RAND errata (Manager) | "Interface errata (Manager ADOPT 11-28)" section with (U), (Q); consumers line; (Q) body allows $Z_n\le Z^{\rm(iv)}$ on $\mathcal A_n$ | Astra (section); Lead-S ("or bounded above by", matching PROOF Step 4(a); Sol line check noted it works either way) | Fable (cross-check below), Astra |
| L-FLOOR pointer (Manager) | W3P §0 row: Lead-D's fresh Sol check of [T03R] E2(ii), VERIFIED, `dept/theory-w2-D` @ `d5d91ff8` | Astra | Lead-S, Fable |
| OPUS-1 (SUBSTANTIVE, coverage) | one Sol worker delta-checks the diff `5da5aea7`→ corrected commit; record `S/LINECHECK_SOL_DELTA.md` | — | — |
| STATUS.md (Manager) | new file: PROMISING, records, errata, deferred per-$n$ form, DEFINITIVE target | Astra | Lead-S, Fable |

Declined (Manager): SOL-3, OPUS-4, OPUS-5, OPUS-6, NEON-1, NEON-2, NEON-3 (nitpicks). NEON-5 moot (Remark 1 dropped).
OPUS-2: resolved by the errata registration.
Fable's cross-check of Astra's drafts (adopted, all additive scope wording): status lines note the pending delta check;
T-24 row notes the zero-extended integrand replaces A-2's completed pair; §8 text keeps the Remark 1 and errata rulings;
(Q) changed in the summary, statement and Step 3 to "almost surely … equals, or is bounded above by"; STATUS per-$n$ line
reworded to "not claimed"; DEFINITIVE list adds the delta check and the source for note (7); PROOF header notes the
pending delta check. Astra's texts otherwise used verbatim. Open: OPUS-1 delta-check verdict (recorded in STATUS.md when done).
