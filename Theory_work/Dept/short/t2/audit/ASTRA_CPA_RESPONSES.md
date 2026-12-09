# Lead's responses to Astra's review of CP-A v1 (`ASTRA_CPA.md`)

T2 orchestrator, 2026-12-08. Verdict received: SOUND WITH FIXES (0 blockers, 5 major, 4 minor). All nine findings are
accepted; CP-A v2 carries the changes. Astra's five re-derivations ((a)–(e)) all came back CORRECT.

| id | severity | Astra's finding (short) | disposition | change in CP-A v2 |
|---|---|---|---|---|
| 1 | MAJOR | $\mathcal U$ in place of $\bigcup_j\mathcal U_j$ for the inclusion loss is a valid inequality but removes the signed union over missing coordinates (the lost factor $s_0$ shows it) | **Accepted.** I had ruled it same-proof because the signed text uses the same argument for $Z^{\rm(i)}$; Astra is right that for $Z^{\rm(iv)}$ it changes the order of the union bound, which the owner rule withdraws | The plan keeps the signed order: the family bound is displayed once and applied to each $\mathcal U_j$ for inclusion and once to all underfits under BM (+3 lines). The direct union is owner option RC-9 |
| 2 | MAJOR | D2 (one-direction bound once, $c_1\to1/6912$) weakens the signed B.2 and the first bound of B.5(o); the shared `prop:B-conc` promises $1/576$, and its signal-event proof uses the centred mgf clause that D2 would delete | **Accepted.** D2 is withdrawn from the plan. The signed constants stay. What remains same-proof is writing the Chernoff calculation once with the two signed parameter rows (centred and affine) | Part B budget +8, −2 for the shared calculation. D2 becomes owner option RC-10 (local variant). T1 lead told |
| 3 | MAJOR | D4's redirect is incomplete: eight `thm:th-select` and two `rem:th-thresholds` occurrences survive in the misspecification branch; a literal stub would cite the deleted `eq:B-csel`; Cor 2G's two references need live labels; a bare "all conclusions of (b)" would silently strengthen `cor:th-many` | **Accepted** | §4.1 redirect list rewritten with the ten occurrences, explicit clause selection at `A0a` 228, the "Meaning of $O_P$" paragraph as the target for the two threshold references, and the Cor 2G edits in the same change (C2G has agreed to redirect or drop them) |
| 4 | MINOR | The deletion list misses the `\input` of `A0g`, the "five propositions" count and the heading in `A0a`, and the provenance note at `A4_cor2g_part1` 637 | **Accepted** | added to §4.1; they go into `A1_EDIT_LIST.md` |
| 5 | MAJOR | The budget takes 120 lines for Part B although the 4-line singular-direction cut is declined; the 9-line move of A.7 is not charged in Part D; drafted blocks contain placeholders | **Accepted** | budget redone (§4.2): ≈ 495 ± 25 lines ≈ 12.1 pp; called a target, not a floor. The sentence "going lower needs route changes" is withdrawn |
| 6 | MAJOR | ST-1 needs a changed FD interface, not a changed numeral; RC-2 without (G4)'s union needs the unrounded (G3); Thm 1's denominator step gives $O(n)$, not the $O(\sqrt n)$ that RC-1 needs | **Accepted.** On RC-1 this also corrects audit N1 (X10), which called the Thm 1 step sufficient as it stands: it is not; the square-root Gamma bound (lead's note L1, F2, Astra) is needed | §6 rewritten with these qualifications. F2 told for the dossier |
| 7 | MINOR | "Every statement is implied" contradicts the plan's own list of unused extras; "everything else has slack" is too loose | **Accepted** | wording: all needed conclusions are covered; the unused extra claims are listed. Tight/slack paragraph replaced by Astra's precise version |
| 8 | MINOR | Ledgers exist in pieces: no post-cut column for all twelve §A.1 subsections; path percentages are over 657 lines of §§3–4; the step table omits the prior identity and the contrast score; no index of adopted/declined audit rows | **Accepted** | §4.1 table now has twelve rows with before/after; §3 states the basis; §4.3 has the two rows; §4.5 indexes the audit rows |
| 9 | MINOR | Status line; "verbatim" against tightened setting; order of Fit/Signal/Noise; where notes 3 and 5 are printed; citation X1 now verified | **Accepted** | status updated; the inlined lemma keeps the signed order (Fit, then Signal, Noise, Conclusion); note 3 is printed in Appendix B.2, note 5 only in §A.3; X1 marked verified by Astra against the published paper (p. 1325, (4.3)–(4.4)) and put to HQ as D6 |

## Rulings
- **D1 (good event reused in C.2):** Astra rules owner option, as I did. Unchanged: not in the plan (RC-11).
- **D2:** withdrawn, see finding 2.
- **RC-7 (degenerate directions in B.3):** Astra: keep the kernel argument in the shared lemma. Agreed; it was already declined.

## Astra's further same-proof savings: taken into the plan
1. The bound $s_0+m^\sharp_n\le C_m\log n$ stated once (A.5(d)) and used in B.5(iv) and Part C (≈ −2 to −3 lines). O3 had it as AB-5.
2. C.2's contrast density as the A.1/A.2 integral at dimension $N$ (≈ −2 lines); the signed Laplace window stays.
3. The tex preamble's repeated outline and inventory of elementary facts (≈ −5 to −15 tex lines), budgeted in the edit list.

## Points Astra asked to be kept, and they are
The size restriction in (G4) (audit N2 proposed dropping it: declined); the unconditional $D_{S'}/D_S\ge1$; rank
monotonicity of the chi-square tail and the $2d+3x$ form; the extension by zero in A.6; $\theta^{*2}_j\ge b_j^2/2$ for
every $j$ in B.5; the nonpositive-numerator case in the fit step; the zero extension off the design event and the
maximum over $s_0'\le s$ in Step 4.
