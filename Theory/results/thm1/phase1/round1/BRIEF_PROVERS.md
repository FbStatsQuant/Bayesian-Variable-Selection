# Theorem 1 (density; protocol run), phase 1, round 1: brief to both provers (Prover-F, Prover-A)

You are one of two independent provers; you must not see the other's draft. The same two provers serve the whole
Theorem 1 cycle. **Binding protocol:** `Docs/HQ/THEORY_PROTOCOL.md` (main). Read it first.

## Scope (owner order 2026-12-06)
Theorem 1 = **Thm D** (consistency of the fitted density) in `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md`
(v1.1, main), with the existing proofs in the repo. Exact posterior; the Theorem 4 sampler rows (L-11 onward) are not
involved. Signatures are by HQ + its two advisers in the owner's place.
**Required change (standing condition from Corollary 3 / Lemma D⁺):** put the **model-size clause** into the
statements of Theorem 1 and of **Corollary 2(i)** (= Cor M1(i)). The clause is what Lemma D⁺ pins: see
`Theory_work/Dept/cor3/phase1/PROPOSAL_FINAL.md` §3.4 (on main via dept/theory-cor3, or in worktree
`C:\Users\felip\BVS-wt\COR3`) and its sources `Dept/wave2/D/PROOF.md` v1.1 (§3.3, Lemma D-3.1(a),(b),(c2),(c3), §6
Steps 0–5), `Dept/wave2/M/PROOF.md` Lemma R-M1(a)–(d), `Wave3/W3-DIST/lemmas/DIST12.md` (DIST-1 (1.1)). Keep everything
else as locked unless the protocol finds an issue.
**Lean delta:** the Lean proof of Theorem 1 compiles against the old statement (`Lean/SmcBvs/ThmD/Statement.lean`,
`Proof.lean`). Record EVERY statement change (old text → new text, and which hypotheses/conclusions move) in a section
"Delta for the Lean Department". No Lean work.
Where the existing proofs are (read what you need): `Theory_work/Dept/wave2/D/`, `wave2/shared/`, `wave2/M/`,
`Theory_work/Dept/wave1_plan/MASTER_PROOF_PLAN.md`, `Theory_work/Dept/a6_snr/` (A6, LOCK v1.1), `Wave3/W3-DIST/`, the
paper `Docs/Writing/manuscript/sections/` (appendices), registry references cited in LOCKED_STATEMENTS.
Signed neighbours for consistency: `Theory_work/Dept/t2/THM2.md` (Theorem 2 + Corollary 1, final).

## Phase 1 deliverable
1. **Statement:** Theorem 1 with the model-size clause, and Corollary 2(i) with it; readable on its own; results are
   asymptotic by design (never a limitation); "high-dimensional" ($p\le n^A$), never "ultrahigh"; design-agnostic.
   Say exactly what changes and why.
2. **Assumptions:** every assumption, tagged against `Theory_work/LEDGER.md` (main): rows L-01…L-10 = A1…A10
   ("uses L-xx", NEW, or CHANGES L-xx). For each: its credibility route under the protocol's three tests (Literature:
   exact reference with theorem/condition number, for the Sonnet verifier — do not mark it verified; Fundamental: why;
   Empirical: name the property and a pass threshold, but no experiment runs without HQ approval).
3. **Sketch:** map where each assumption is used in the existing proof (file and section/line), so every assumption is
   shown used; show where the model-size clause comes from in the proof.
4. **Delta for the Lean Department** (see above).
5. **Open points; unreachable sources** (full reference + DOI).

## Rules
Write ONLY your output file (named in your task); read nothing in `Theory_work/Dept/t1/phase1/` except this brief. Do
not commit or push. Markdown with LaTeX. Public repo: no PDFs, nothing from `Papers/Own_work`, no secrets. No NOTS;
local checks of minutes only. Reply with the path and a 5-line summary (statement change, assumptions by tag,
credibility routes, literature items, open points).
