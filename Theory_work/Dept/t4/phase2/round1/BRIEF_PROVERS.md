# Theorem 4 (protocol run), PHASE 2, round 1: brief to both provers (Prover-F4, Prover-A4)

Owner approval 2026-12-05: phase 1 APPROVED (`phase1/PHASE1_REPORT.md`, dept/theory-t4 4d0c052d; ledger main ae50b15d).
Binding protocol: `Docs/HQ/THEORY_PROTOCOL.md`, "Phase 2". You work independently; do not read the other prover's draft.

## Goal
Turn the approved phase-1 proposal `phase1/round2/MERGED.md` into a **complete proof of parts 1–5**.
- **The statement and the 12 assumptions stay EXACTLY as approved** (word for word, ledger texts verbatim). If you find
  that a change is needed, do not make it: stop and report it in "Open points" (it would go back through phase 1).
- Required in particular:
  1. prove the new part-3 lemma (Lemma 9) and the pooled evidence tail;
  2. write out part 5 under random calibration, including measurability;
  3. state the score and prior formulas explicitly (no pointer to THM4.md §1.1);
  4. every step of parts 1–5 complete.
- Every lemma must be proved here, be an input from another theorem (say which), or be a verified citation (the
  verified ones are in `phase1/round1/CITE_VERIFY.md`; any other citation must be listed for the Sonnet verifier with
  the exact reference and theorem/page number, and is not usable until verified).
- You may reuse the final THM4.md proof (`git show 7eda85a2:Theory_work/Dept/smcthm/THM4.md`) and its pipeline record
  (`Theory_work/Dept/smcthm/T4_PIPE/` on dept/theory-smcthm), checking every reused step against the approved statement.

## Deliverable
One self-contained Markdown file (LaTeX math): setting with explicit formulas; the approved statement verbatim; the
assumption list verbatim with ledger IDs; the full proof; a short "Checks" section (where a bound could be loose or
false at boundary cases: $N=1$, $T=1$, $R=1$, $M_n=1$, $p=1$); "Open points"; "Citations used" (verified / to verify).

## Rules
Write ONLY your output file (named in your task); read nothing in `phase2/` except this brief and your own file. Do not
commit or push. Public repo: no PDFs, no secrets. No NOTS; local checks of a few minutes at most.
Reply with the path and a 5-line summary.
