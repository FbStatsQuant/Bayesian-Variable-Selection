# Corollary 2G (B1), PHASE 2, round 1: brief to both provers (Prover-F, Prover-A)

Phase 1 SIGNED by HQ under owner delegation, 2026-12-06 (advisers Fable AGREE / Astra AGREE), as in
`phase1/PROPOSAL_FINAL.md` (dept/theory-b1): Option A (Parts I + II), $\varkappa$ fixed; Part II families (FG-0), (FG-H),
(FJ). Ledger on main (L-01…L-10, L-28…L-33, L-43). Binding: `Docs/HQ/THEORY_PROTOCOL.md`, "Phase 2". Cap 4 rounds.
Work independently; do not read the other prover's draft.

## Frozen
The statement, notes and assumptions are **frozen as signed**. Make no change to any statement or assumption. If you
find a change is needed, do not make it: stop and report it in "Open points" (a CHANGE goes back to phase 1). Ledger
texts verbatim from main.

## Goal: a complete proof
Turn the phase-1 sketches into a complete proof of every part: Part I (size-capped posterior; (i) and (ii)), Part II for
each of (FG-0), (FG-H), (FJ) (incl. the family proposition "(FG) ⇒ …" and (K) where used), and the counterexample.
Required line work (§6.4 item 7, the advisers' carry-forward): **§5.2 steps 2–4 and the Fourier bound; Prover-A's
counterexample; the full re-run of the two Part I cores** (the cores of Thm D / Thm S re-done under (R1)–(R2) on the
size-capped posterior — the large item). Every lemma is proved in the file, an input from another theorem (say which
part and where; the wave2/Wave3 proof files as cited in §1.1), or a verified citation (records:
`phase1/round1/CITE_VERIFY.md`, `phase1/round2/CITE_VERIFY.md`). Any new citation goes to the Sonnet verifier first.
Keep visible: the justification of (R2) (L-30, the weakest row: necessary for exact selection in the strict case);
that Theorem 5's bridge does not chain to Part I (non-Gaussian residuals reach the sampler's outputs only through Part II).

## Deliverable
One self-contained Markdown file: the signed statement first (verbatim); assumption list with ledger IDs; full proof;
"Lemma status" table; "Checks" (boundary cases: $\varkappa=1$, $A(\varkappa-1)$ near $\frac12$, $S_0^{\mathcal C}=\emptyset$,
the size cap at its bound, each family at its constants); "Open points"; "Citations used".

## Rules
Output: `phase2/round1/DRAFT_F.md` (Prover-F) or `phase2/round1/DRAFT_A.md` (Prover-A). Write ONLY your output file;
read nothing in `phase2/` except this brief and your own file. Do not commit or push. Public repo: no PDFs, no secrets.
No NOTS; local checks of minutes only. Reply with the path and a 5-line summary.
