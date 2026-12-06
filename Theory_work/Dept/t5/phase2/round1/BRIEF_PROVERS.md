# Theorem 5, PHASE 2, round 1: brief to both provers (Prover-F, Prover-A)

Owner signature 2026-12-06: phase 1 approved as in `phase1b/PROPOSAL_FINAL.md` (dept/theory-t5), with these choices:
**D-1 = (a)** (C2(ii) signed as a statement about the augmented method: check (H) + subset closure as post-processing,
labelled, release gate RG-5); **PathSearch DROPPED** (remove SP-1, Corollary S's PathSearch route, rows L-38 and L-42;
SP-0, block tables for one-block truths, stays if the statement uses it); **cap $u=16$**; **placement: post-processing**
(sampler outputs bit-identical). Ledger on main 00f2f796: L-38, L-42 withdrawn by owner choice; L-37 kept.
Binding: `Docs/HQ/THEORY_PROTOCOL.md`, "Phase 2". Work independently; do not read the other prover's draft.

## Frozen
The statement is **frozen as signed minus the PathSearch parts**: take `PROPOSAL_FINAL.md`, delete SP-1, the PathSearch
route of Corollary S, and every use of L-38/L-42; set $u=16$; fix placement as post-processing. Make no other change to
any statement or assumption. If you find another change is needed, do not make it: stop and report it in "Open points"
(it is a CHANGE flagged to HQ at once). Ledger texts verbatim (main 00f2f796).

## Goal: a complete proof
Turn the phase-1 sketch into a complete proof of every part of the signed statement: Theorem T (parts 1–5), Theorem C
(C1; C2 (i), (i′), (ii) incl. Lemma C at $C_{\rm cert}(16)=\sqrt{32}+\sqrt2$ and Lemma D), Corollary G, Corollary S (SP-0
route only, if kept), the conditional visit corollary. Every lemma proved in the file, an input from another theorem
(Theorem 2(b)/Cor 1 as signed; Theorem 4 final — say which part), or a verified citation (records:
`phase1b/round1/CITE_VERIFY.md`, T5U and T2 records). Any new citation goes to the Sonnet verifier before use.
Also write release gate RG-5 as a checklist section (not a proof step).

## Deliverable
One self-contained Markdown file: the signed statement (as above) first, with a short list of the PathSearch deletions;
assumption list with ledger IDs; full proof; "Lemma status" table; "Checks" (boundary cases: $N=1$, $R=1$, $T=1$,
empty/one-block truths, $u$ vs model size); "Open points"; "Citations used".

## Rules
Write ONLY your output file; read nothing in `phase2/` except this brief and your own file. Do not commit or push.
Public repo: no PDFs, no secrets. No NOTS; local checks of minutes only. Reply with the path and a 5-line summary.
