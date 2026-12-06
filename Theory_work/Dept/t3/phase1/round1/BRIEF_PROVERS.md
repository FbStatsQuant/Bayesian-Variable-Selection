# Theorem 3 + Corollary 2 (misspecification; protocol run), phase 1, round 1: brief to both provers (Prover-F, Prover-A)

You are one of two independent provers; you must not see the other's draft. The same two provers serve the whole
Theorem 3 cycle. **Binding protocol:** `Docs/HQ/THEORY_PROTOCOL.md` (main). Read it first.

## Scope (owner order 2026-12-06)
Theorem 3 = **Thm M** (misspecification: fixed candidates, any response law) and Corollary 2 = **Cor M1** (many
candidates, omitted predictors, high dimension, with A9′) in `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` (v1.1,
main), with the existing proofs in the repo. Exact posterior; the Theorem 4 sampler rows (L-11 onward) are not involved.
Signatures are by HQ + its two advisers in the owner's place.
**Required:**
1. **The L-08 wording-only REVISIT.** Ledger L-08 (A8) changed in wording only (Corollary 3 judge, phase 1 R1: the usage
   parenthesis "(used only for exact support) " deleted from (b)); Thm M is marked REVISIT for that wording. Bring the
   statement of Theorem 3 into line with the current L-08 text, and its Test (L-08(b) passed, phase 1 R2 of Corollary 3).
2. **Corollary 2(i) takes the model-size clause exactly as written in Theorem 1's phase-1 final**
   (`Theory_work/Dept/t1/phase1/PROPOSAL_FINAL.md`, branch dept/theory-t1 commit a7782099; worktree
   `C:\Users\felip\BVS-wt\T1`): the clause "$|S|>|S_0^{\mathcal C}|+C_1M$" with $C_1$ depending on
   $(s_{\mathcal C},A,c_\psi,\bar\kappa)$ only. Copy it verbatim; if Theorem 1's sign-off changes it, the manager will tell you.
3. **The full protocol** for everything else: keep the locked text unless the protocol finds an issue.
Inputs and neighbours: Lemma D⁺ and the signed Corollary 3 (`Theory_work/Dept/cor3/COR3.md`, main) consume Theorem 3 and
Corollary 2 — record any change that would touch them. Signed Theorem 2 + Corollary 1: `Theory_work/Dept/t2/THM2.md`.
Existing proofs (read what you need): `Theory_work/Dept/wave2/M/`, `wave2/D/`, `wave2/shared/`, `Wave3/W3-DIST/`,
`Theory_work/Dept/wave1_plan/MASTER_PROOF_PLAN.md`, `Theory_work/Dept/a6_snr/`, the paper
`Docs/Writing/manuscript/sections/` (appendices).
Do NOT edit or rely on changing the pinned proof files of Corollary 3 (`wave2/D/PROOF.md`, `wave2/M/PROOF.md`,
`Wave3/W3-DIST/lemmas/DIST12.md`).

## Phase 1 deliverable
1. **Statement:** Theorem 3 and Corollary 2 (both parts), readable on their own; asymptotic by design (never a
   limitation); "high-dimensional" ($p\le n^A$), never "ultrahigh"; design-agnostic. Say exactly what changes and why.
2. **Assumptions:** every assumption, tagged against `Theory_work/LEDGER.md` (main): L-01…L-10 = A1…A10 ("uses L-xx",
   NEW, or CHANGES L-xx). For each: its credibility route under the protocol's three tests (Literature: exact reference
   with theorem/condition number, for the Sonnet verifier — do not mark it verified; Fundamental: why; Empirical: name
   the property and a pass threshold, but no experiment runs without HQ approval). Most rows already passed — use the
   ledger's Tests.
3. **Sketch:** map where each assumption is used in the existing proof (file and section/line).
4. **Downstream:** what, if anything, changes for Corollary 3 and Theorem 2.
5. **Open points; unreachable sources** (full reference + DOI).

## Rules
Write ONLY your output file (named in your task); read nothing in `Theory_work/Dept/t3/phase1/` except this brief. Do
not commit or push. Markdown with LaTeX. Public repo: no PDFs, nothing from `Papers/Own_work`, no secrets. No NOTS;
local checks of minutes only. Reply with the path and a 5-line summary (statement change, assumptions by tag,
credibility routes, literature items, open points).
