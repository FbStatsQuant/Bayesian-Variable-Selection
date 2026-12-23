Overall: All seven approved issues J1-1…J1-7 are fixed as ruled, the twelve ledger texts match main (`d0d60698`) word for word, and I found no new issue that breaks the theorem.

# Theorem 4, phase 1, round 2: fix-check CF (Council-Fable4)

| J1 item | Verdict | Reason (location) |
|---|---|---|
| J1-1 Guard row; guarded delivery about two ideal runs | FIXED | Row S6 (L-27) is in §2.1 (route F), §2.2 (conformance "Yes, given I1", with the ruled locations) and §2.3. The paragraph "Guarded delivery" of §1.2 is the judge's text verbatim. Step 12 lists (I1, I2, I4, I5, S6); the use list has "S6: 12". Gap (3) of §2.2 is reworded to match. |
| J1-2 S3 defines the moves; invariance and the recording identity are derived | FIXED | S3 (L-24) is the four kernels with the blind uniform order, route cell as ruled (§2.1). S4's route is "definition of the reported inclusion estimate". Two "(derived), no row" lines for Lemma 3 and Lemma 4 are in §2.1. The kernels are written out in §1.1 "The moves"; no pointer to THM4.md §1.2 remains. Step 2's header is "(S3, S4; I3 for the proposal law)" and it opens by proving Lemma 3 from the kernels of S3. |
| J1-3 Every scored model is in $\Omega$ | FIXED | §1.1 "Reported" has the sentence as ruled; S5 (L-26) has the ruled text; Step 10's last sentence uses it; §2.2 row S5 lists the other scored models with the ruled locations and the export at `v3_run.R:141–142`. |
| J1-4 Random calibration: parts 1–4, separate sentence for part 5 | FIXED | The paragraph "Random calibration" of §1.2 is the judge's text verbatim. "Parts 1–5" appears nowhere in the statement (only in the change table, as deleted). Step 12 gives the argument for part 5 (conditional tails at each $N$, summable at each realised grid, conditional Borel–Cantelli, fixed-grid conditional law for (d)). L-14 has the new text. |
| J1-5 Literature records match `CITE_VERIFY.md` | FIXED | Route cells of S1 and S2 are as ruled; "Either suffices" is deleted. §2.4: both items "VERIFIED (`CITE_VERIFY.md`)", Lit-1 (c) cites the proof of Lemma A.3, the "I have not read it" sentence is gone, Lit-2 is cited as arXiv v3 with the journal version "not read". O7 and §4.3 are updated as ruled. |
| J1-6 L-11, L-13, L-14, L-15 self-contained | FIXED | The four rows of §2.3 carry the ruled texts, with no section pointer and no code sentence. The positivity sentence of the old L-11 is a "(derived)" line of §2.1, proved in Step 0. §1.1 keeps the label "Lemma 0". |
| J1-7 Three conformance claims made exact | FIXED | §2.2 row S4 is "Yes, given I1" with the ruled wording. Row I5 names the memory preflight and the timed worst-case estimate of the last search (`v3_fit.R:43–48, 65, 114–117, 144–147`), and describes the stopped call as ruled. The added line-by-line list of what a stopped call returns is correct at the tag: I checked `v3_run.R:121, 125, 142, 144–148`, `v3_fit.R:85` and `cpp/v3_core.cpp:451, 459, 480, 484`. |

Checks made: the exact texts of L-11…L-15, L-17 and L-22…L-27 in §2.3 were compared by script with `Theory_work/LEDGER.md` at `d0d60698` (all twelve identical); the two replacement paragraphs were compared by script with `round1/JUDGE_RULINGS.md` (both identical); parts 1–5 of the theorem and the Appendix script are unchanged from round 1.

No remarks.
