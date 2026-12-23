# Team T2 (Theorem 2 + Corollary 1 shortening): rules for every team member

Lead: Fable 5.2 (T2 lead). Charter: `Theory_work/Dept/short/BRIEF.md` (read it in full first).

## What we are doing
Owner order: make the signed proof of **Theorem 2 with Corollary 1** (selection consistency) **as short as possible while
fully rigorous**. Statements, assumptions and constants are frozen. Current phase: **CP-A = the plan with the redundancy
and logic-chain audit** (BRIEF §5, §6). No bulk rewriting before HQ signs CP-A.

## Sources
- Signed working proof: `Theory_work/Dept/t2/THM2.md` (932 lines; §4 is the proof: Parts A, B, C, D).
- Paper appendix: `Manuscript/jrssb_draft/appendix/A2_thm2.tex` (§A.3, pp 115–129 of `Manuscript/jrssb_draft/main.pdf`);
  shared §A.1 = the `A0*.tex` files; Thm 1 = `A1_thm1.tex`, working proof `Theory_work/Dept/t1/THM1.md`.
- Other results that may cite the same lemmas: `Theory_work/Dept/t3/THM3.md`, `b1/COR2G.md`, `cor3/COR3.md`,
  `t4/THM4.md`, `t5/THM5.md`, and appendix files `A3`–`A7`, `B_assumptions.tex`, `B2_result_remarks.tex`.
- Lean: `Lean/SmcBvs/` (Theorem 2 = `ThmS/*` and what it imports; Theorem 1 = `ThmD/*`), `Lean/CP1_thm2.md`,
  `Lean/STATUS_thm2.md`, `Lean/PAPER_DELTA_thm2.md`, `Lean/scripts/check.sh`.
- Frozen originals: tags `proof-thm2-original`, `lean-thm2-original`.

## OWNER RULE (2026-12-08, relayed by HQ; overrides anything earlier)
The assumptions do NOT change, and it must be the **SAME mathematical proof, only shorter**.
- **Fixed:** the strategy and the skeleton; the key ideas; the main lemmas, each in the same role.
- **Allowed ways to shorten (the five kinds):** cut tangents; remove duplicated steps or estimates; inline lemmas used
  only once; compress bookkeeping; tighten the writing.
- **Withdrawn:** rival routes; a different good event or decomposition; a different union-bound order; new replacement proofs.
- **Citations:** only where a published result states EXACTLY a step the proof already does, skeleton unchanged. Each is listed at CP-A.
- **Route changes:** listed at CP-A as options for the owner only. Not carried out.
- **Correspondence table:** an old ↔ new table for every main step (kept / kept, compressed / inlined into X / cut as
  tangent). Astra and HQ check it at CP-B.
Every audit item carries a class: SAME-PROOF (which of the five kinds) / CITATION-EXACT / ROUTE-CHANGE (owner option).

## SCOPE (owner direction via the manager, 2026-12-08)
Team T2's scope is **Thm 2 + Cor 1 only**. Savings spotted in Thm 3, the Corollaries, Thm 4 or Thm 5 (for example
through shared §A.1 tools) are NOT acted on and NOT developed: put them in a section headed "LATER" of your output file,
one line each, with location and estimated saving. The lead collects them in `LATER.md`.

## PRIORITIES (owner refinement via HQ, 2026-12-08)
Priority 1, the main work: make the SAME proof as efficient as humanly possible. Priority 2 (a new strategy under the
same assumptions and statement) is not open yet: it starts only after the same-proof floor is known at CP-A, only if
that floor is still long, at sketch level, and nothing is executed without the owner's go.

## Hard rules
1. **Frozen:** the statement of Thm 2 / Cor 1, assumptions A1–A7′, and the constants $j_0$, $C_*$, $c_0$,
   $C_{\rm sel}$, $C_q$ (THM2.md §1–§2). A route that needs a stronger assumption, a weaker conclusion or worse
   constants/rates is NOT a shortening: list it separately as an "owner option".
2. **Rigour first.** A citation of a standard result counts only if exact: source, theorem number, every hypothesis checked.
3. **Do not edit any existing file.** Write only the output file(s) named in your task, under
   `Theory_work/Dept/short/t2/`. Use Write/Edit tools on your own file only.
4. **No git state changes** (no commit, push, switch, stash, checkout): several agents share this checkout; the lead commits.
   Read-only git (`git log`, `git show`, `git grep`, `git diff`) is fine.
5. **No compute:** no Lean builds (not even `lake build`), no NOTS, no Owls. Reading Lean source is fine.
6. **No subagents.** Do the work yourself. Effort high at most (never xhigh/max/ultrathink).
7. Asymptotic results are the goal: never flag "asymptotic only" as a weakness. Say "high-dimensional", never "ultrahigh".
8. Math in LaTeX (`$…$`). Be concrete: file + line or lemma label for every item, and an estimated saving (lines of
   THM2.md / tex, or Lean lines) for every proposal.
9. Final message to the lead: at most 15 lines, the headline findings and the path of your output file.

## Audit categories (BRIEF §5): use these tags in tables
- **R** redundancy (same bound/event/estimate proved twice, incl. across Thm 1, Thm 2, §A.1; special cases; repeated
  hypothesis checks; parallel cases one argument could cover).
- **L** long logic chain (A⇒B⇒C⇒D where A⇒D; single-use intermediate lemmas; detours through stronger statements;
  ε/constant bookkeeping a single uniform constant could absorb).
- **D** dead weight (nothing downstream uses it, checked across all results and Lean; generality beyond the signed statement).
- **T** better tool (a known theorem cited exactly, or a cleaner decomposition: different good event, different union-bound order).

Audit table columns: `id | tag | location | what | proposal | est. saving | risk / what must be re-checked`.
