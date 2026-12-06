# Theorem 3 + Corollary 2, PHASE 2, round 1: brief to both provers (Prover-F, Prover-A)

Phase 1 SIGNED by HQ under owner delegation (2026-12-06, advisers Fable AGREE / Astra AGREE; report dept/theory-t3 `ebb85a3c`), as in `phase1/PROPOSAL_FINAL.md` (dept/theory-t3).
Ledger on main (L-01…L-10; L-08 "passed"). Binding: `Docs/HQ/THEORY_PROTOCOL.md`, "Phase 2". Cap 4 rounds. Work
independently; do not read the other prover's draft. Owner deadline: everything signed and merged by Mon 12-07 —
work without pause; correctness first.

## Frozen
The signed text (§1.1–§1.4 and notes 1–9 of §1.5) is frozen. Make no change to any statement or assumption; if one is
needed, stop and report it in "Open points" (a CHANGE goes back to phase 1). Ledger texts verbatim.

## Goal: a complete proof, in its own file
Write the complete proof of Theorem 3 and Corollary 2 as signed. **Do NOT edit any pinned or signed file in place**
(`Dept/wave2/M/PROOF.md`, `Dept/wave2/shared/`, `Dept/t1/THM1.md`, `Dept/t2/THM2.md`, `Dept/cor3/COR3.md`): cite them at
their pins (LF-normalised sha256, first 16 hex) and write out every changed line in your file. Owed (phase-1 §4 of
`round2/JUDGE_RULINGS.md`):
- Theorem 3: the existing route of [PM], written out or cited at its pin, with every use of A8(a), (b) placed;
- Corollary 2(i) **by citation of `THM1.md` (signed) and [LS] v1.2 only, never `COR3.md`**;
- Corollary 2(ii): the signed Theorem 2 applied to the candidate problem, including the transfer line for the
  expectation form of (ii)(b) and the rate for $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})$;
- the law of the iterated logarithm cited from Einmahl and Li (2005) (verified, `phase1/round1/CITE_VERIFY.md`);
- §3.5 (A8(b) remark): line-check it, or delete it; if kept, commit its script or drop its numbers;
- note 12: by citation of Proposition SH of the signed Corollary 3;
- **O-11 (advisers' carry-forward):** the one line that the loss, set to 1 where no posterior is defined, is a function
  of the candidate data alone, so its mean is taken under a law in Theorem 2(b)'s class;
- HQ's outer-probability convention (stated once in the setting; events Borel) applies; no per-theorem
  measurability proof.
Every lemma is proved in the file, an exact input from a pinned or signed file, or a verified citation. Any new
citation goes to the Sonnet verifier first. Update the Lean delta (§7) only if something moves.

## Deliverable
One self-contained Markdown file: the signed statement first (verbatim); assumption list with ledger IDs; full proof;
"Lemma status" table; "Checks" (boundary cases: $|\mathcal C|=2$, $S_0^{\mathcal C}=\emptyset$, left-out set empty,
$p$ small); "Open points"; "Citations used"; "Delta for the Lean Department".

## Rules
Output: `phase2/round1/DRAFT_F.md` (Prover-F) or `phase2/round1/DRAFT_A.md` (Prover-A). Write ONLY your output file;
read nothing in `phase2/` except this brief and your own file. Do not commit or push. Public repo: no PDFs, no
secrets. No NOTS; local checks of minutes only. Reply with the path and a 5-line summary.
