# Theorem 1, PHASE 2, round 1: brief to both provers (Prover-F, Prover-A)

Phase 1 SIGNED by HQ under owner delegation, 2026-12-06 (advisers Fable AGREE / Astra AGREE), as in
`phase1/PROPOSAL_FINAL.md` (dept/theory-t1): Theorem 1 with the size clause, and Corollary 2(i). Ledger on main
(L-01…L-06, L-09, L-10). Binding: `Docs/HQ/THEORY_PROTOCOL.md`, "Phase 2". Cap 4 rounds. Work independently; do not
read the other prover's draft.

## Frozen
The signed text (§1.1–§1.4 and notes 1, 2, 3, 5, 7, 8) is frozen. Make no change to any statement or assumption; if a
change is needed, stop and report it in "Open points" (a CHANGE goes back to phase 1). Ledger texts verbatim.

## Goal: a complete proof, in its own file
Write the complete proof of Theorem 1 and Corollary 2(i) as signed. **Do NOT edit the pinned proof files in place**
(`Dept/wave2/D/PROOF.md`, `Dept/wave2/M/PROOF.md`, `Wave3/W3-DIST/lemmas/DIST12.md` — inputs of the signed Corollary 3,
O-8): cite them at their pins and write out every changed line (the size disjunct kept through §6 Step 3, etc.) in your
file. Also (phase-1 owed list): the inclusion for the retained versus population $s_0$; the lines behind note 5
(uniqueness) and note 8 (the almost-sure form for the joint event); the dependence of $C_1$ on $(s,A,c_\psi,\bar\kappa)$
only. **Line-check §3.5 ($C_1\ge2c_H$) and the §3.6 example (exact collinearity: large models keep mass of order
$n^{-1/2}$) — the advisers want §3.6 kept and proved, as the defence of A5.** Every lemma is proved in the file, an input
from another theorem or pinned file (exact location), or a verified citation (`phase1/round1/CITE_VERIFY.md`). Any new
citation goes to the Sonnet verifier first. Update the Lean delta if anything moves.

## Deliverable
One self-contained Markdown file: the signed statement first (verbatim); assumption list with ledger IDs; full proof;
"Lemma status" table; "Checks" (boundary cases: $p$ small, $s_0=0$, $M=M_0$, the window $q_n=p$); "Open points";
"Citations used"; "Delta for the Lean Department".

## Rules
Output: `phase2/round1/DRAFT_F.md` (Prover-F) or `phase2/round1/DRAFT_A.md` (Prover-A). Write ONLY your output file;
read nothing in `phase2/` except this brief and your own file. Do not commit or push. Public repo: no PDFs, no secrets.
No NOTS; local checks of minutes only. Reply with the path and a 5-line summary.
