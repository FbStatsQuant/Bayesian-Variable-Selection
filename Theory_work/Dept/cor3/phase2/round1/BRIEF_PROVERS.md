# Corollary 3, PHASE 2, round 1: brief to both provers (Prover-F, Prover-A)

Phase 1 SIGNED by HQ under owner delegation, 2026-12-06 (advisers Fable AGREE / Astra AGREE-after-note-5), as in
`phase1/PROPOSAL_FINAL.md` (dept/theory-cor3; includes the sign-off text fixes to §1.5 note 5 and O-8).
**Lemma D⁺ ACCEPTED** as a pinned checked lemma (§3.4): consume it as pinned, do not re-prove it, and cite its pinned
source exactly. Ledger on main (L-01…L-10). Binding: `Docs/HQ/THEORY_PROTOCOL.md`, "Phase 2". Cap 4 rounds.
Work independently; do not read the other prover's draft.

## Frozen
The statement, notes and assumptions are **frozen as signed**. Make no change to any statement or assumption. If you
find a change is needed, do not make it: stop and report it in "Open points" (a CHANGE goes back to phase 1). Ledger
texts verbatim from main. O-8 stays open (the A10 sentence does not cover the $p=10^6$ runs).

## Goal: a complete proof
Turn the phase-1 sketch into a complete proof of every part: (I-a), (I-b), (II-a) (the headline) and (II-b), plus the
plain-English claims and the notes that assert something (incl. note 5 as now worded, note 8 intercept). Every lemma is
proved in the file, an input from another theorem (Theorem 3 = Thm M, Corollary 2 = Cor M1 with A9′, as locked at [LS]
v1.1 — say which part and where), Lemma D⁺ as pinned, or a verified citation (records: `phase1/round1/CITE_VERIFY.md`
with its (A6) erratum, `phase1/round2/CITE_VERIFY.md`). Any new citation goes to the Sonnet verifier before use.
Settle O-5 (sharpness note) and O-6 (constants) as far as the proof needs them.

## Deliverable
One self-contained Markdown file: the signed statement first (verbatim); assumption list with ledger IDs; full proof;
"Lemma status" table; "Checks" (boundary cases: $|\mathcal C|=2$, $S_0^{\mathcal C}=\emptyset$, $|S_0^{\mathcal C}|=s_{\mathcal C}$,
a data set with constant response or fewer than two retained predictors); "Open points"; "Citations used".

## Rules
Output: `phase2/round1/DRAFT_F.md` (Prover-F) or `phase2/round1/DRAFT_A.md` (Prover-A). Write ONLY your output file;
read nothing in `phase2/` except this brief and your own file. Do not commit or push. Public repo: no PDFs, no secrets.
No NOTS; local checks of minutes only. Reply with the path and a 5-line summary.
