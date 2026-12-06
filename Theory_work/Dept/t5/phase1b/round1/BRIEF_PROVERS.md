# Theorem 5, PHASE 1 (restart in the adopted form), round 1: brief to both provers (Prover-F, Prover-A)

Owner order 2026-12-06. Binding: `Docs/HQ/THEORY_PROTOCOL.md` (phase 1, credibility rule, ledger). You work
independently; do not read the other prover's draft. The same two provers serve the whole Theorem 5 cycle.

## Adopted form (from `origin/dept/theory-t5u` 3a2c522f, `Theory_work/Dept/t5u/PROPOSAL.md`; read it in full)
- **Main theorem:** Theorem T (transfer, parts 1–5) + Theorem C (C1 joint false-pass bounds; C2 with check (H) and
  subset closure, at Theorem 2's own constant). **Corollary G** (guarded delivery) as written.
- **Corollary S** (PathSearch, scoring only) as a LABELLED search corollary, with its window and constant printed.
- **Visit corollary:** the old visit result (T(3)–(4)) stated conditionally, "under (V½) …". (V½)/(V0) are hypotheses of
  that corollary, NOT assumptions claimed to hold: no empirical row, and the hard stop does not apply to phase 1.
  (The grid's pass frequencies and $b_n$ go into a remark later.)
- **No engine option (A-*).** SMC sampler untouched. Theorem 4 untouched (no REVISIT).
- **Input:** the conclusion of Theorem 2(b) / Corollary 1 (as signed in phase 1, `origin/dept/theory-t2`
  `Theory_work/Dept/t2/phase1/PROPOSAL_FINAL.md`) is taken as given. Its proof is running elsewhere: do not touch it.
- Also read: `Theory_work/Dept/t4/THM4.md` (main), `Theory_work/LEDGER.md` (main), the T5U records (`round1–3/`,
  `CITE_VERIFY.md`, judge rulings), your own earlier T5 work (`Theory_work/Dept/t5/phase1/round1/`), the v3 engine source.

## Phase 1 deliverable
1. **Provisional statement** of each result above (LaTeX), readable on its own.
2. **Every assumption, tagged** `uses L-xx` / `NEW` (Theorem 4's rows L-11…L-27 and Theorem 2's L-01…L-07 are used as
   given). NEW rows to be passed, each with its exact proposed text and credibility route:
   - **N5-a, N5-c, N5-d, N5-e** (top store and list outputs; occupied models scored; the added searches; $B_n\le16$):
     Route F, by a code-conformance read at the current engine tag, recorded file:line;
   - **N5-b** (block tables scored): only for SP-0;
   - the **A7′(a) floor on the window $\max\{j_0,u\}$**: Literature;
   - **A7⁺(a)**, the wide window for Corollary S: Literature (verified items of `t5u/round1/CITE_VERIFY.md` where they
     apply; any other source listed for the Sonnet verifier with exact reference, theorem number, DOI).
3. **Proof sketch** showing where each assumption is used. **Lemma C (for C2) must be sketched to line level**, so the
   council can judge whether $C_{\rm cert}/\varphi<C_{\rm sel}$ holds.
4. **Open points; unreachable sources** (full reference + DOI).

## Rules
Write ONLY your output file (named in your task); read nothing in `Theory_work/Dept/t5/phase1b/` except this brief.
Do not commit or push. Markdown with LaTeX. Public repo: no PDFs, no secrets. No NOTS; local checks of minutes only.
Reply with the path and a 5-line summary.
