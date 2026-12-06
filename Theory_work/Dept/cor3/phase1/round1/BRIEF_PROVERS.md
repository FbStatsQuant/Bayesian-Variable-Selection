# Corollary 3 (coefficient contraction under misspecification), phase 1, round 1: brief to both provers

You are one of two independent provers; you must not see the other's draft. The same two provers serve the whole
Corollary 3 cycle. **Binding protocol:** `Docs/HQ/THEORY_PROTOCOL.md` (main): credibility rule, phase 1, ledger.

## Subject (owner order 2026-12-06; backlog B3)
**Corollary 3:** posterior contraction of the regression coefficients around the pseudo-true vector $\beta^{\mathcal C}$
(the best linear predictor from the candidates) under misspecification. Two targets:
- **fixed candidates** — input: the conclusion of **Theorem 3** (Thm M in `LOCKED_STATEMENTS.md` v1.1);
- **many candidates, $p\le n^A$** — input: the conclusion of **Corollary 2** (Cor M1) **as currently signed, i.e. with
  A9′ (Gaussian residual)**.
Conclusions of other theorems are taken as given inputs; do not reprove them. **Corollary 3 must not depend on B1**
(the open work on dropping A9′; ignore `dept/theory-b1`).

Propose the cleanest statement: the norm, the rate, contraction in probability; state plainly whether it is new beyond
the selection result (Cor M1 (ii) / Thm M) and why it is worth stating. Readable on its own; asymptotic by design (never a
limitation); design-agnostic; "high-dimensional" ($p\le n^A$), never "ultrahigh".

## Read
`Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` (Thm M, Cor M1, A1–A10); `Theory_work/LEDGER.md` (main;
L-01…L-10 are A1…A10, with L-08 = A8, L-09 = A9′, L-10 = A10; L-28 onward are B1 rows — do not use them); the existing
proofs (`Theory_work/Dept/wave2/M/`, `wave2/shared/`, `wave2/D/` for the density/contraction machinery); the signed
Theorem 2 statement (`origin/dept/theory-t2`, `Theory_work/Dept/t2/phase1/PROPOSAL_FINAL.md`) for the form of results.

## Phase 1 deliverable
1. **Provisional statement(s)** (LaTeX) for both targets, and whether each is new beyond the selection result.
2. **Every assumption**, tagged `uses L-xx` or `NEW`. For each NEW row: exact text and credibility route (Literature:
   exact reference + theorem/condition number + DOI for the Sonnet verifier, do not mark verified; Fundamental: why;
   Empirical only if unavoidable — avoid it if at all possible).
3. **Proof sketch** showing where each assumption (and each input theorem) is used.
4. **Open points; unreachable sources** (full reference + DOI).

## Rules
Write ONLY your output file (named in your task); read nothing in `Theory_work/Dept/cor3/phase1/` except this brief.
Do not commit or push. Markdown with LaTeX. Public repo: no PDFs, no secrets. No NOTS; local checks of minutes only.
Reply with the path and a 5-line summary.
