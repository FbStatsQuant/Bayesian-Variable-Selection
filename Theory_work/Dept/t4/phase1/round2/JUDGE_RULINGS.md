IMPORTANT: 0  NITPICK: 1

# Theorem 4, phase 1, round 2: judge rulings (Judge4)

All seven approved issues are resolved. The council made no remark, and I found nothing that breaks the theorem. The one nitpick is mine and is for the manager (wording of two Test cells in the ledger); it does not touch the proposal.

Read: `round2/MERGED.md` in full, the three fix-checks, `round1/JUDGE_RULINGS.md`, the ledger on main at `d0d60698`, and the engine lines newly cited in §2.2. I did not rely on the council: each item below was checked in the text, and the verbatim claims by script.

## J1 table

| Item | Ruling | What I checked in `round2/MERGED.md` |
|---|---|---|
| J1-1 Guard row; guarded delivery | **RESOLVED** | The paragraph "Guarded delivery" of §1.2 is my round-1 text, character for character (script). S6 is row L-27 in §2.1 (route F), §2.2 ("Yes, given I1", with the ruled locations) and §2.3. Step 12 lists (I1, I2, I4, I5, S6) and its third bullet uses exactly the two clauses of S6. The use list has "S6: 12". Gap (3) no longer says "the uninterrupted run or nothing". |
| J1-2 S3 defines the moves | **RESOLVED** | S3 (L-24) is the four kernels with the blind uniform order; its route cell and S4's are the ruled texts (script). §2.1 has the two "(derived), no row" lines for Lemma 3 and Lemma 4. §1.1 "The moves" writes the kernels out; no pointer to THM4.md §1.2 remains. Step 2's header is "(S3, S4; I3 for the proposal law)" and it proves Lemma 3 from the kernels. The words "Proved (Lemma" and "A proved identity" no longer occur. |
| J1-3 Scored models lie in $\Omega$ | **RESOLVED** | §1.1 "Reported" has the sentence. S5 (L-26) has the ruled text. Step 10 uses it for "once scored it is the $\succ$-largest scored model", and now also lists S3 for the count $D$. §2.2 row S5 has the feasibility locations and the export at `v3_run.R:141–142`. |
| J1-4 Random calibration | **RESOLVED** | The paragraph "Random calibration" of §1.2 is my round-1 text, character for character (script). "Parts 1–5" occurs nowhere. Step 12 gives the argument for part 5: the conditional law at each $N$ is the fixed-grid law, the tails are summable at each realised grid, conditional Borel–Cantelli, and the fixed-grid limit for (d). The argument is sound as a sketch; measurability is left to phase 2, as allowed. L-14 has the new text. |
| J1-5 Literature records | **RESOLVED** | The route cells of S1 and S2 are the ruled texts (script). "Either suffices" survives only in the change table, as deleted. §2.4 marks both items "VERIFIED (`CITE_VERIFY.md`)", cites the proof of Lemma A.3, and cites Lit-2 as arXiv v3 with the journal version "not read". O7 and §4.3 are updated. Each statement in §2.4 agrees with `CITE_VERIFY.md`. |
| J1-6 Self-contained rows | **RESOLVED** | L-11, L-13, L-14, L-15 in §2.3 carry the ruled texts. No "§1.6", "Section 1.1" or "Section 3.8" remains. The positivity sentence is a derived line of §2.1, proved in Step 0. §1.1 keeps the label "Lemma 0". |
| J1-7 Conformance claims | **RESOLVED** | Row S4 is "Yes, given I1" with the order/value split. Row I5 names both preflight checks and describes the stopped call as ruled. The added list of what a stopped call returns is correct at the tag: I read `v3_run.R:121, 125, 142, 144–148, 150–163` and `v3_fit.R:85`. |

**Unchanged material.** Parts 1–5 of the theorem and the Appendix script are identical to round 1 (script). Steps 3–9 differ from round 1 only in two headers and in the corrected sentence before (9.4) (round-1 nitpick N10). No claim is added.

**Theorem-breaking issues:** none.

**Nitpick N2-1 (manager, ledger only).** The Test cell of every Theorem 4 row reads "v3 conformance read at tag …, council-confirmed". For L-11 and L-12 the result of that read is "No (idealisation)", so the cell could be taken to say the engine meets them. Use the Test texts in the table below.

## Ledger: texts and status

**Texts.** The twelve exact texts of §2.3 (L-11, L-12, L-13, L-14, L-15, L-17, L-22 … L-27) are identical to the "Exact statement" cells of `Theory_work/LEDGER.md` at `d0d60698` (compared cell by cell by script: 12 of 12 match). L-16 and L-18…L-21 are in the ledger's "Removed rows" and are not used. No row L-01…L-10 is used.

**Status.** Evidence cell for all ten rows: add "T4 phase 1 R2 JUDGE_RULINGS.md". The REVISIT marks on L-11, L-13, L-14, L-15 are cleared: Theorem 4's round-2 proposal uses the new texts, and no other theorem uses these rows.

| Row | Pending item(s) | Resolved? | New status | Test cell (exact text) |
|---|---|---|---|---|
| L-11 (I1) | J1-6 | yes | **passed** | Route F (Fundamental): standing idealisation of Monte Carlo theory. The v3 engine does not meet it literally (conformance: No, idealisation); stated plainly in the theorem file. |
| L-12 (I2) | none | — | passed (unchanged) | Route F (Fundamental): the randomisation law that defines the experiment. The v3 engine does not meet it literally (conformance: No, idealisation); stated plainly in the theorem file. |
| L-13 (I3) | J1-6 | yes | **passed** | Route F (Fundamental): by construction, with Lemma 0. v3 conformance at tag method-v3.1.1-listpip: Yes, given I1, I2; council-confirmed. |
| L-14 (I4) | J1-4, J1-6 | yes | **passed** | Route F (Fundamental): design of the final experiment. v3 conformance at the tag: Yes, given I2; council-confirmed. |
| L-15 (I5) | J1-1, J1-6 | yes | **passed** | Route F (Fundamental): defines the sample space. The v3 final call is guarded; the link is row L-27. |
| L-17 (D) | none | — | passed (unchanged) | unchanged |
| L-22 (S1) | J1-5 | yes | **passed** | Route F (Fundamental): design fixed in the code. v3 conformance at the tag: Yes, given I1, I2; council-confirmed. Literature, supporting: Chopin (2004) and Marion, Mathews and Schmidler (arXiv:1803.09365v3), verified in T4 phase 1 R1 CITE_VERIFY.md. |
| L-23 (S2) | J1-5 | yes | **passed** | Route F (Fundamental): by construction. v3 conformance at the tag: Yes, given I2; council-confirmed. Literature, supporting: Marion, Mathews and Schmidler (arXiv:1803.09365v3), verified in T4 phase 1 R1 CITE_VERIFY.md. |
| L-24 (S3) | J1-2 | yes | **passed** | Route F (Fundamental): transition design, by construction. v3 conformance at the tag: Yes, given I1, I2; council-confirmed. |
| L-25 (S4) | J1-2, J1-7 | yes | **passed** | Route F (Fundamental): definition of the reported inclusion estimate. v3 conformance at the tag: Yes, given I1; council-confirmed. |
| L-26 (S5) | J1-3 | yes | **passed** | Route F (Fundamental): definition of the reported best model. v3 conformance at the tag: Yes, given I1; council-confirmed. |
| L-27 (S6) | J1-1 | yes | **passed** | Route F (Fundamental): design of the guard. v3 conformance at the tag: Yes, given I1; council-confirmed. |

No row text changes in this round, so no theorem is marked REVISIT.

## Safe-stop checklist (phase 1)

| Condition (protocol "Safe stop", phase 1) | Holds? | Basis |
|---|---|---|
| The judge rules every approved issue resolved | **Yes** | J1-1 … J1-7 resolved (table above). |
| Nothing theorem-breaking in the last round | **Yes** | No council remark; none found by me; parts 1–5 unchanged from round 1. |
| Every assumption has a passed test recorded in the ledger | **Yes, once the manager writes the status changes above** | All twelve rows used by Theorem 4 are then "passed": L-12 and L-17 already, the other ten by this ruling. |
| The sketch uses every assumption | **Yes** | Checked step by step against the use list: D in 0; I1 in 0, 10, 12; I2 in 0, 1, 12 and for island independence in 6, 7, 9, 10, 11; I3 in 0, 1, 2, 10; I4 in 0, 3, 12; I5 in 0, 5, 10, 12; S1 in 1, 3; S2 in 1; S3 in 2, 3, 10; S4 in 2; S5 in 10; S6 in 12. |
| The Haiku ledger check is clean | Not yet run | After this ruling. §2.3 already matches the ledger verbatim. |
| The owner approves | Pending | — |
| Pause conditions (cap; dispute on truth; failed empirical threshold) | **None holds** | Round 2 of at most 5; no dispute; no Empirical route. |

**Verdict.** The judge's conditions for a phase-1 safe stop hold. What remains is the manager's ledger update, the Haiku check and the owner's approval.

**Carried to phase 2 (not phase-1 defects).** Write out Lemma 9 and the pooled tail (O1); the measurability details of the part 5 random-calibration sentence (Step 12); the score and prior formulas that §1.1 still takes from THM4.md §1.1; keep the label "Lemma 0". Optional for the owner: the journal version of Marion, Mathews and Schmidler (DOI 10.1214/23-AOS2295) was not read; no route depends on it.
