# Theory Department handoff (Desktop 955 → Owls, 2026-12-11)

## (a) Role and standing rules
- **Role:** the Theory manager orchestrates and does no maths itself. It launches one pod per result.
  - Each pod is staffed by an Opus CP manager, a **Fable lead who mainly plans**, and Opus/Sonnet/Haiku workers.
  - Gates are run by a **non-author Fable on CP**. If CP's Fable is out, fall back to Opus CP. **Neon is never a gate.**
  - Report to HQ. Paper↔Lean route rulings are made with HQ.
- **Rules that live only in thread memory:**
  - **Locks:** statements, assumptions, printed constants, `sections/`, `B_assumptions.tex`, `B2_result_remarks.tex` and every signed remark are locked. A one-line exception needs HQ approval of the exact hunk, and lockcheck must then show exactly that hunk.
  - **Edit scope:** pods never edit `Lean/`.
  - **Lean labels:** a zero-Lean commit must be **step- and label-stable** against the Lean lead's THEORY_LOCKS list. Anything that moves a step, an event or a constant goes in a commit B, which is held until that result's Lean freeze.
  - **HQ route rule:** a paper↔Lean route difference is OK only if all four hold: (i) it is inside a self-contained tool lemma, (ii) the statement and constants are byte-identical, (iii) the lemma has the same role, and (iv) the saving is material. Otherwise the paper follows the Lean. Sharper paper constants on the same route are allowed, with a note (the "A3 class").
  - **Git:** no force-push, ever, even on pod branches. Fixes go in new commits.
  - **Gate:** lockcheck, then a clean 3-pass build, then the non-author gate, then the SHA to HQ. HQ merges.
  - **Pre-registered verdicts:** the frozen analysis rule decides a verdict. Display rulings never change it, and a rule is never amended after the data are seen.
  - **Limits:** effort high at most. No Sol, no CW Fables, no new antigravity. Codex is out until 12-16 16:38 CT.
  - **Compute:** no NOTS submission without HQ's OK, and no login-node compute.
  - **Escalation:** never route anything to the owner. HQ and its consultants decide.

## (b) Open work and queue
- **Open: NOTHING.**
  - **Phase 1A and 1B are COMPLETE:** all 10 results are formalised, and every pod's paper is merged with its Lean (paper 243 → 169 pp, with 0 open mismatches).
  - **T5 is CLOSED:** the report is signed (767dd51f), the paper wording is merged (a702f930), and NOTS scratch is deleted.
- **Queue, ONLY when HQ schedules it:**
  1. Joint paper+Lean items: Pod 6 B2 (`A7:design` Steps 1–3 by polarisation), Cor 2G SC(c) Lean re-proof, Thm 3 Lean B2 simplification.
  2. RC-6, P2-G and T1-O2.
  3. ST-1 (parked).
- **Phase 2 (JRSS-B polish)** waits for HQ's gate.

## (c) Only on this PC
- **Nothing of value is uncommitted.**
- **Pushed today:** `theory/p1b-thm5` (Pod 6's final STATE). The following were pushed as archive refs:
  - `archive/pc955/d5/tools`
  - `archive/pc955/port/t1-thm1`
  - `archive/pc955/port/t1-thm1-p2`
  - `archive/pc955/t3/add-p1b-threshold-groundwork`
  - `archive/pc955/t3/cor3-theory-lock-list`

  These are superseded Phase 1A or lock-list work, kept only for safety.
- **Worktrees:** the many under `C:\Users\felip\.t3\worktrees\` and `C:\Users\felip\BVS-wt\` hold pushed work only. They can be ignored.
- **Memory:** in `C:\Users\felip\.claude-third\projects\C--Users-felip-Bayesian-Variable-Selection\memory\`. HQ copied memory to Owls. The Theory-relevant notes are `fable-planner-staffing.md` (route rule), `preregistered-verdict-rule.md`, `shortening-roadmap.md` (status), `fable-limit-switch-feedback.md` and `independence-fable-feedback.md`.

## (d) Running children and jobs
- **None.** All pods (1–6) and the T5 lead are stood down.
- No NOTS jobs. No scheduled tasks.

## (e) Startup checklist on Owls
1. `cd ~/SMC-owls && git fetch && git log --oneline -1 origin/main`. Confirm main includes a702f930. The page count after Writing's later JRSS-B style rewrite is Writing's figure, not 169.
2. Read this file, `Docs/HQ/OWLS_HANDOFF/HANDOFF_OWLS_2026-12.md` and `Archive/Docs/HQ/DECISIONS.md`. Read the copied memory notes named in (c).
3. Records, for context only:
   - `Archive/Theory_work/Dept/p1b/BRIEF.md`;
   - the per-pod records in `Archive/Theory_work/Dept/p1b/*/` (HANDOFF, STEP_MAP and LEAN_CORRESPONDENCE files);
   - `Experiments/visit_study/analysis/T5_RESULTS_REPORT.md`.
4. Start nothing until HQ schedules an item from the queue in (b). When it does, staff as in (a), with Fables on CP.
