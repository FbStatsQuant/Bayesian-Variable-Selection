# Theorem 2 + Corollary 1, PHASE 2, round 1: brief to both provers (Prover-F2, Prover-A2)

Owner signature 2026-12-06: phase 1 approved as in `phase1/PROPOSAL_FINAL.md` (dept/theory-t2 6a09f958), ledger rows
L-01…L-07 all passed. Binding: `Docs/HQ/THEORY_PROTOCOL.md`, "Phase 2". You work independently; do not read the other
prover's draft.

## Frozen
The statement (Theorem 2(a), (b) with Δ0, Δ1, Δ2, Δ3; Corollary 1) and the assumption set are frozen **word for word**
as signed, and the ledger texts L-01…L-07 verbatim. If you find a change is needed, do not make it: stop and report it
in "Open points" (it goes to the judge and HQ).

## Goal: a complete proof, per the judge's phase-2 scope (`phase1/round2/JUDGE_RULINGS.md`)
1. **Unchanged parts, proof-matches:** Theorem 2(a), the $O_P$ and inclusion-probability claims of (b), and Corollary 1
   against `Theory_work/Dept/wave2/S/PROOF.md` Steps 0–5 and the shared lemmas (`wave2/shared/`), including Δ0 against
   `L-SCORE.md`, Δ1 against the constants of the fixed-design proof, and the Δ3 wording against Steps 4–5. Write the
   proof out in the file (you may reuse the existing text), checking every step against the signed statement.
2. **Δ2, proved in full:** the expectation bound $E^*\{1-\Pi(S_0\mid D_n)\}\le C_Er_n$ (from Step 6 and Prop. ER case
   (i)); the $1-2C_Er_n$ bound (Markov at $\tfrac12$ and `L-POST.md` 2); notes 3, 5, 7, 8.
3. **Every lemma classified:** each department lemma used (the fixed-design core, `L-RAND.md` (U), B1/B2-core/B2, Lemma
   BS, Prop. ER, Prop. LB, …) is either proved in the file, an input from another theorem (say which), or a verified
   citation (records: `phase1/round1/CITE_VERIFY.md`). Where you rely on an earlier department check record, name it.
   Any new citation must be listed for the verifier and is not usable until verified.
Out of scope: sharpening $C_{\rm sel}$ (B2), the null model, O-2/O-3/O-9.

## Deliverable
One self-contained Markdown file: setting; the signed statement verbatim; the assumption list verbatim with ledger IDs;
the full proof; "Lemma status" table (lemma | where proved / input / citation); "Checks" (boundary cases, constants);
"Open points"; "Citations used" (verified / to verify).

## Rules
Write ONLY your output file; read nothing in `phase2/` except this brief and your own file. Do not commit or push.
Public repo: no PDFs, no secrets. No NOTS; local checks of minutes only. Reply with the path and a 5-line summary.
