# B1, phase 1: diff ruling on PROPOSAL_FINAL.md

Judge, 2026-12-06. Checked: `git diff --no-index round3/MERGED.md PROPOSAL_FINAL.md` (dept/theory-b1 `39c0af08`; 69 insertions, 147 deletions), every hunk, against the incorporation list of `round3/JUDGE_RULINGS.md` (`2a90b727`), and the final file against the ledger on main `1ead10d3` by script.

**Verdict: items 1–22 are applied correctly. Five text-only edits remain (D-1 … D-5 below). After them the file is ready for the Haiku ledger check and the owner's signature. No council round, and no return to me unless an edit outside D-1 … D-5 is made.**

## What I checked

- **Items 1–22:** each is present and exact, including the E3 mapping with $\alpha^*$ (item 6), the sentence of item 19 and the L-09 sentence of item 20. §7 is gone and nothing in §§0–6 still points to it, except the merge note covered by D-3.
- **Ledger, word for word against main `1ead10d3`:** the statements and tests of L-28, L-29, L-30, L-31, L-32, L-33 and L-43 match. The L-10 test and Evidence match. Note 3 and Note 5 match. The file does not print the statement of A10, so the L-10 delimiter fix needs no recopy.
- **Statement block (§3):** only the five substitutions the council reviewed (§7.5, items 1–5). No other change.

## (a) The two added labels in §2.3: KEEP both

- **"Conventions (ledger Note 5, outside the row text):"** Keep. The note is numbered 5 on main, and the pointer says where the text lives. The text after the label is Note 5 word for word.
- **"*(FG-H) implies (FG), with constants that depend only on $C_0$.*"** Keep. It is the heading of the old §7.2 turned into a run-in label, in the same form as "*(FG-0) implies (FG).*" above it. The L-43 test and §5.4 both cite "its derivation in §2.3", so the derivation needs a label.

## (b) Stale text: exact fixes

**D-1. Title (line 1).** Replace by:

> # Corollary 2G (Corollary 2 without Gaussian residuals; backlog B1), phase 1: PROPOSAL_FINAL

**D-2. Header.** Replace the paragraph "**Base:** `round2/MERGED.md` … v1.1." by:

> **Base:** `round3/MERGED.md` (the unified text of the two provers) with the incorporation edits of `round3/JUDGE_RULINGS.md` (items 1–22) and the edits of `DIFF_RULING.md`. Rulings: `round1/JUDGE_RULINGS.md` (`2eb89172`), `round2/JUDGE_RULINGS.md` (`93448be9`), `round3/JUDGE_RULINGS.md` (`2a90b727`). Ledger: `Theory_work/LEDGER.md` on main `1ead10d3` (L-28 … L-33 and L-43; the tests of L-10 and L-29; Note 3 on L-07; Note 5 on L-43). [LS] = `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` v1.1.

Replace the paragraph "**Status.** A proposal with proof sketches … this round adds no citation." by:

> **Status.** Phase 1 final proposal; judge round 3 safe stop; awaiting the owner's approval. Proof sketches at phase-1 level; the remaining line checks are listed in §6.4. No experiment was run. Citations carry the verifier's records (`round1/CITE_VERIFY.md`, `round2/CITE_VERIFY.md`); round 3 added no citation.

If main moves before the Haiku check and the rows above are unchanged, the manager updates the hash only.

**D-3. Delete the sections "## Round-3 changes" and "## Merge notes"** (the table and notes 1–4), as for Corollary 3. They record how round 3 was assembled; the round files keep that record. This removes all three stale lines the prover reported ("(FG-0) or (FJ)", "six passed tests", "and §7"). Keep the provenance sentence, in this form:

> Provenance: Part II, the families (FG-0) and (FJ) and the bounded counterexample come from Prover-A's drafts; (R1), (R2), Part I, the map of uses and the family (FG-H) come from Prover-F's drafts.

## Other points outside the list

**D-4. §0, item 3.** The clause I listed (§7.5, item 8) is a fragment and omits the bound. Replace "**(FG-H)** jointly Gaussian candidates with an omitted factor independent of them." by:

> In **(FG-H)** the candidates are jointly Gaussian, and an omitted factor with a fixed number of levels, independent of them, shifts the mean of the response by an amount that is bounded in units of the noise.

**D-5. §6.2, the "uses" bullet.** It is older than this diff and disagrees with §5.4 and with the users cell of L-07 on main. Replace "L-07 (passed; Part II, and Part I at $\varkappa=1$)" by:

> L-07 (passed; (a) and (b) in Part II; (b) in Part I, and (a) in Part I when $\varkappa=1$)

**Whitespace only, keep:** the L-10 test and Note 3 in §6.2 were re-flowed to one line each. No word changed.

**Nothing else is outside the list.** §7.3's Evidence line and §7.4 were not carried over; item 18 did not ask for them, the Evidence is in the ledger, and the content of §7.4 is in the paragraph after the derivation and in the "Not covered by this row" clause of the L-43 test.

## After D-1 … D-5

1. The manager verifies by diff that only D-1 … D-5 changed.
2. The Haiku word-for-word ledger check runs against main.
3. The owner signs. D-1 … D-5 touch no assumption, no statement line of §3 and no proof step, so the round-3 safe-stop verdict stands.
