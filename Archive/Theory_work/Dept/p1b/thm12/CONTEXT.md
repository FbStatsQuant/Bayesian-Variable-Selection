# Pod 2 (Thm 1 + Cor 2(i), Thm 2 + Cor 1, shared design/concentration core): context for every agent

Repo checkout (shared, branch `theory/p1b-thm12-core`, base main a504edfa):
`C:/Users/felip/.t3/worktrees/Bayesian-Variable-Selection/t3-ce9763bc-edf24a3ce5027a56`.
Charter: `Theory_work/Dept/p1b/BRIEF.md` (read it).

## Hard invariant
Statements and assumptions of Theorem 1 (`thm:dist`), Corollary 2(i) (`cor:many`), Theorem 2 (`thm:select`) and
Corollary 1 (`cor:fixed`) stay IDENTICAL word for word, including every printed constant (e.g. C_sel, `eq:csel`) and the
Lean statement locks. They live in `Manuscript/jrssb_draft/sections/04_main_results.tex`, `03_assumptions.tex`,
`appendix/B_assumptions.tex`, `B2_result_remarks.tex`: those files are NEVER edited. Inside proofs, maximal reduction
is allowed (shorter routes, merged/unified design and concentration lemmas, cleaner good events, simpler internal
constants), gated by readability (no "it can be shown") and later clean Lean re-verification. Anything needing a
statement/assumption change = an OPTION for the Theory manager; it is not done.

## Files
- Paper (190 pp): §A.1 shared tools = `Manuscript/jrssb_draft/appendix/A0*.tex` (A0a setting, A0b notation, A0t
  posterior/row tools, A0c deterministic tools, A0e random design, A0i auxiliary lemmas); §A.2 = `A1_thm1.tex`;
  §A.3 = `A2_thm2.tex`. Build: `pdflatex main && bibtex main && pdflatex main && pdflatex main` in
  `Manuscript/jrssb_draft` (do it in a private copy, e.g. `Theory_work/Dept/p1b/thm12/build_check.sh <outdir>`).
- Signed working proofs: `Theory_work/Dept/t1/THM1.md`, `Theory_work/Dept/t2/THM2.md`.
- Phase 1A records: `Theory_work/Dept/short/t1/` (THM1_SHORT.md, CPA_PLAN.md §11 options O2–O6, LEAN_HANDOFF.md,
  JOINT_CELL.md), `Theory_work/Dept/short/t2/` (CP_A.md §6 RC-1…RC-11 and ST-1, PRIORITY2_DOSSIER.md, LATER.md,
  LEAN_HANDOFF.md), `Theory_work/Dept/short/OPEN_DECISIONS.md` (many rejected in Phase 1A under a same-proof rule;
  Phase 1B allows route changes, so they are open again).
- §A.1 usage map: `Theory_work/Dept/short/A1_USAGE_MAP.md` (STALE: built at c65882c3 before Phase 1A cut A0d/A0f/A0g/
  A0h; a refreshed map will be at `Theory_work/Dept/p1b/thm12/USAGE_MAP_NOW.md`).
- Frozen Lean (read only, NEVER edit `Lean/`): tags `lean-thm1-short`, `lean-thm2-short` (6537ab44 on main);
  Thm 1 = `Lean/SmcBvs/ThmD`, `Dist`, plus shared `Design`, `Probability`, `LinAlg`, `Hellinger`, `Posterior`,
  `Prior`, `Scale`, `Size`; Thm 2 = `Lean/SmcBvs/ThmS` + shared. Statement locks: see `Lean/README.md`, `Lean/verify`.

## Shared items other results cite AS STATED (must survive, or be coordinated via the Theory manager)
Pod 1 (Cor 2G, branch origin/theory/p1b-cor2g, parallel): `A2:slab`, `A2:closedform`, `A2:smoother`(a)–(e),
`A0t:condlaw`, `A0t:ridgefit`, `A2:weights`(a),(c), `A0t:weights`, `A2:summaries`, `A2:chisq`, `A2:scalar`(iv),
`lem:B-des` (its events and items (i)–(v)), `lem:B-scale`, `lem:B-hell`(a). Cor 3, Thm 3, Thm 4, Thm 5 also cite §A.1:
check the usage map before removing/restating any label; every removal needs a redirect.

## Carry-over O3 (from Pod 1)
Theorem 2's core has the same two redundancies Pod 1 removes from Cor 2G (its R1/R2), in Gaussian form: $J^{\rm samp}$,
(F$_\lambda$) and $E_n$. See `git show origin/theory/p1b-cor2g:Theory_work/Dept/p1b/cor2g/PLAN.md` (§3, §4.3).

## Agent rules
- Do NOT commit or push (the manager commits). Do NOT edit `Lean/`. Write only the files your task names.
- Read-only tasks never edit `.tex`. Writer tasks edit only the `.tex` they are told they own.
- Use LF line endings. Effort is capped at high.
