# Theorem 2 + Corollary 1 (protocol run), phase 1, round 1: brief to both provers (Prover-F2, Prover-A2)

You are one of two independent provers; you must not see the other's draft. The same two provers serve the whole
Theorem 2 cycle. **Binding protocol:** `Docs/HQ/THEORY_PROTOCOL.md` (main). Read it first.

## Scope (owner order 2026-12-05)
Theorem 2 = **Thm S** (selection consistency) and Corollary 1 = **Cor S1** (fixed effects) in
`Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` (v1.1, main), with the existing proofs in the repo. Theorem 2 is
about the **exact posterior**; the Theorem 4 ideal-algorithm rows (L-11 onward) are not involved.
Where the existing proofs are (read what you need):
- `Theory_work/Dept/wave2/` (Lead-S, Thm S and Cor S1), `Theory_work/Dept/wave1_plan/MASTER_PROOF_PLAN.md`;
- `Theory_work/Dept/proofs_fix/`, `proofs_fix2/` (appendix fixes), `Theory_work/Dept/a6_snr/` (LOCK v1.1, A6);
- the paper: `Docs/Writing/manuscript/sections/appendices.tex` and related section files;
- registry references cited in LOCKED_STATEMENTS (e.g. `claims.tsv`, W3-POST, W3-POST2).

## Phase 1 deliverable
1. **Statement:** keep the locked Thm S / Cor S1 or improve it (say exactly what changes and why). Readable on its own;
   results are asymptotic by design (never a limitation); "high-dimensional" ($p\le n^A$), never "ultrahigh";
   design-agnostic.
2. **Assumptions:** every assumption, tagged against `Theory_work/LEDGER.md` (main): rows L-01…L-10 = A1…A10
   (A7′ is L-07 with parts (a), (b)); "uses L-xx", NEW, or CHANGES L-xx. For each: its credibility route under the
   protocol's three tests (Literature: exact reference with theorem/condition number, for the Sonnet verifier — do not
   mark it verified; any "standard in the literature" claim needs such a reference; Fundamental: why; Empirical: name the
   property and a pass threshold, but no experiment runs without HQ approval).
3. **Sketch:** map where each assumption is used in the existing proof (file and section/line), so every assumption is
   shown used.
4. **Beta-min (A7′(b)):** the form and rate are expected to be standard (give the literature for the verifier). The
   proved constant ($C_{\rm sel}\ge106$) is not sharp, and the S1/1M simulation signals lie below it. Record this scope
   honestly. **Sharpening the constant is NOT in scope.**
5. **Open points; unreachable sources** (full reference + DOI).

## Rules
Write ONLY your output file (named in your task); read nothing in `Theory_work/Dept/t2/phase1/` except this brief. Do not
commit or push. Markdown with LaTeX. Public repo: no PDFs, nothing from `Papers/Own_work`, no secrets. No NOTS; local
checks of minutes only. Reply with the path and a 5-line summary (statement change, assumptions by tag, credibility
routes, literature items, open points).
