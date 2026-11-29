# Appendix B (Proofs): integration of the G1–G10 fix package and fix-only review round 3

This file logs the integration of Theory's second fix package (answers to flags G1–G10 of PROOFS_FLAGS_R2.md) and every item of the fix-only review round 3, with what was done.

- **Package.** Applied unchanged with the package's checked script, including the Section 3 lock changes. Every target's SHA-256 matched the base before writing (5 targets). A dry run on a copy, the patch route and the script route gave identical files. There was no bibliography change.
- **Section 3** now equals LOCK v1.0.3, that is, LOCK v1.0.2 plus G1(a) (comparison with Song and Liang), G1(b) (the "What it is used for" paragraph of the candidate-set assumption) and G2 (the remark after Theorem 3.4). No other Section 3 line changed.
- **G5 renames.** Only the approved and amended rows were applied (a, c, d, e, i, j, n, o, p): 42 token edits, all in Appendix B. The ten rejected rows were left as they were. Every occurrence was checked, and Tables B1–B4 needed no change.
- **G3, G4, G6, G7.** Applied as packaged. G4 covers seven places. G8, G9 and G10 needed no edit, as ruled.
- **Line check (after integration).** A Sonnet worker compared all 40 hunks in 5 files with the package: 40 match, 0 discrepancies. All 48 edit rows and 3 lock rows are covered.
- **Fix-only round 3.** Fresh Fable 5.2 and Astra 6.2 reviewers (high effort) gave feedback only, with no scores and no edits, on the changed passages only. They checked that (i) G1–G10 landed as stated, (ii) the renames are complete and consistent, so the definition audit passes, and (iii) nothing else broke.
- **Rule applied.** Only typesetting or reference fixes were to be adopted; mathematics and definition text go to PROOFS_FLAGS_R3.md. The round raised no typesetting or reference item, so the paper is unchanged by the round.
- **Final build:** clean, 100 pages; Appendix B is pp. 49–100, and B.8 is pp. 83–100. Label numbers are unchanged from round 2.

## Counts

| Source | Received | Adopted | To FLAGS_R3 | Declined |
|---|---|---|---|---|
| Line check, notes | 0 | 0 | 0 | 0 |
| Fable 5.2, items FR-1 and FR-2 | 2 | 0 | 1 | 1 |
| Astra 6.2, items | 0 | 0 | 0 | 0 |
| **Total** | **2** | **0** | **1** | **1** |

## Fable 5.2

Verdict: all ten flags landed as stated; the renames are complete, with no clash; no mathematical concern.

| Item | Summary | Action |
|---|---|---|
| FR-1 | Table B3 names Section B.3 as the place where $\E_e$ is defined, but that section defines only $e$ and $\P_e$. The gap predates the package, and G5(p) makes it more visible. | To FLAGS_R3 as H1, not blocking. Adding the clause is Appendix B definition text, which stays with Theory. |
| FR-2 | The three constant lists in the proof of Theorem 3.3 (05f) that quote Lemma B.18 and Proposition B.12 do not repeat the new "and on the fixed prior constants $a_0,b_0$". | Declined. Theory's G4 answer rules that these lines need no edit, since $a_0,b_0$ are fixed numbers. The reviewer marks the item optional and not an error. |

## Astra 6.2

Verdict: 0 findings. All ten flags landed as stated. The definition audit covered the 8 renamed or re-pointed symbol forms (set class and rational subclass, transfer dimension, primed upper bound, chain with initial set, noise expectation, standardised column), with no missed or excess rename. The upper bound in B.10 and the column standard deviation in B.32 keep their meanings.

## Status of G1–G10 (both reviewers agree)

| Flag | Status |
|---|---|
| G1 | Applied: both cap sentences are qualified; backed by Lemma B.25(a). |
| G2 | Applied: the sentence matches Lemma B.32, and the pointer resolves to it. |
| G3 | Applied: the closing sentence of the proof of Proposition B.11 names $K_\eta$ and $N_\eta$. |
| G4 | Applied at seven places; the dependency lists were re-derived and agree with (B.26). |
| G5 | Applied: rows a, c, d, e, i, j, n, o, p; the rejected rows are untouched. |
| G6 | Applied: one phrase on Lemma B.36(b). |
| G7 | Applied: reading aid in the proof of Lemma B.42. |
| G8 | Retained, no edit. |
| G9 | Retained, no edit. |
| G10 | Confirmed, no edit: the reference resolves to (B.27). |
