# LATER list (Team T1)

Owner direction, relayed by the manager on 2026-12-08: the shortening program will cover every theorem, one at a time;
Theorems 1 and 2 come first. Team T1's scope is Theorem 1 + Corollary 2(i) only. Savings seen in Theorem 3, the other
Corollaries (2(ii), 2G, 3), Theorem 4 or Theorem 5 are **not acted on**. They are listed here with the location and the
estimated saving, and this list goes into CP-A and CP-B. Figures come from the audit reports in `audit/`; the lead has
not re-verified them line by line.

| ID | Result it belongs to | Location (file:lines, label) | What could be saved | Est. saving (lines / pp) | Seen by | Note |
|---|---|---|---|---|---|---|
| L1 (**EXECUTED tonight by owner decision; see `D4_REMOVAL_REPORT.md`**) | Thm 3 / Cor 2 (older statements and proofs kept in §A.1) | `A0h_proof_M.tex` except `lem:B-pop` (l.102–148) and `lem:B-red` (l.486–537); `A0a_setting.tex` l.161–245 | Cited by no result; §A.4 (`A3_thm3.tex`) proves Theorem 3 on its own (`A3:M0`, `A3:F1`, `A3:F2`, `A3:H`, `A3:L`). Remove, with redirects | 629 / 10.2 | F3, NOT | CP-A decision D4: the lead recommends authorising it now. Redirects: `A5_cor3.tex` l.21, 32 (`lem:B-pop` → `A3:M0`); l.21, 607 (`lem:B-red` → `A3:R`(a)); `lem:B-aux-below` → `prop:B-Cbeta` / `A5:SH` |
| L2 | Cor 3 | `lem:B-pop`, `lem:B-red` (A0h) | Exact twins of `A3:M0`, `A3:R`: keep one copy | 99 / 1.6 | NOT, F3 | Goes with L1 |
| L3 | Thm 3, Cor 2G | `lem:B-post` (`A0c_tools.tex` l.1–34) | Twin of `A2:summaries` (§A.3): one copy | 34 / 0.5 | F3, CIT-B | Not on Theorem 1's path; joint with T2's comparison |
| L4 | Cor 2G | `A4_cor2g_part1.tex` ≈ l.400–605 | Re-runs the fixed-design lemma on its own ([X] §§2–7): a duplicate of `lem:B-aux-core` | ≈ 200 / 3.3 | Z-B | **Checked with the Cor 2G team (2026-12-08): no shared saving.** Cor 2G's Part I noise is not Gaussian, so no version of the fixed-design lemma applies; it will not cite it |
| L5 | Cor 2G | `A4_cor2g_part1.tex` l.726, 760 | Cites `lem:B-floor` for a computation it then writes out; redirect to `A2:design` when T2 removes the selection branch | pointer only | F3, T2 | T2 lists this redirect |
| L6 | Cor 2G | `A4_cor2g_part1.tex` l.267 | A `\todo` on the two floor values $c_\psi/8$ and $c_\psi/4$ (consistent: `lem:B-des`(iii) proves $c_\psi/4\ge g_0$) | pointer only | F3 | Settle when the design lemma is rewritten |
| L7 | Cor 2G, Cor 3 | `lem:B-score`(c), (f) bounds; `lem:B-aux-det`(c); `lem:B-aux-chi`(b); `lem:B-hell`(a) general target | Used only by later results (and the older Theorem 2); they stay in §A.1 through this campaign | ≈ 60 / 1.0 | F3, Z-B | Labels and lettering kept (redirect list) |
| L8 | Appendix B2 (remarks on the results) | `A1:prop:S`, `A1:lem:super` (`A1_thm1.tex` l.456–547) | Supports one sentence of B2 ("$C_1\ge2c_H$"); it leaves §A.2 (CP-A decision D3) | 92 / 1.7 | Z-A, F3 | Writing Dept / owner: move to Appendix B or drop the sentence |
| L9 | Working proofs (all results) | `Wave3/W3-DIST/lemmas/X.md` §8–§10; `DIST12.md` D.6–D.7; `L-DES.md` §1 old (iv); `BRIDGE.md` Part B; `T.md` Appendix T.A | DIST-2 and superseded material that Theorem 1 no longer cites | ≈ 230 working-proof lines | Z-B, Z-C | Pinned files are not edited; the shortened proof simply does not cite them |
| L10 | Lean, shared with Theorem 2 | `ThmS/FD/Frame.lean` imports `Dist/LemmaX/Moment.lean` (1,369 lines) for two small lemmas; `Scale/Basic.lean` pulls `Hellinger/*` into Theorem 2 | Import split | ≈ 3,900 Lean lines off Theorem 2's closure | N2 (X15) | T2 / Lean Dept |
| L11 | Lean, shared | `ThmD/Proof.lean` l.105–121, 176–243 vs `ThmS/Reduce.lean` l.91–125 | The scale step and the affine `BoundedSNR` proof written twice | ≈ 57 Lean lines | Z-A | Lean Dept |
| L12 | Thm 3 (`A3_thm3.tex`) | l.89, 98, 103 | Stale printed numbers: "Lemma A.1/A.2/A.4" are Propositions in the paper | pointer only | manager's usage map (`Theory_work/Dept/short/A1_USAGE_MAP.md` on main 4bdff20d) | Writing Dept or Thm 3's turn |
| L13 | Thm 3 (`A3_thm3.tex`) | l.894 | Stale printed number: "Appendix A.5" is Cor 2G here, not Cor 3 | pointer only | manager's usage map | Writing Dept or Thm 3's turn |
