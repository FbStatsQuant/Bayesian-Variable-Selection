# Pod 4 shared context (read first)

Repo checkout: C:\Users\felip\.t3\worktrees\Bayesian-Variable-Selection\t3-2eb6dac4-7266a681bb237971, branch
`theory/p1b-thm4` (from main 757c3eab). Charter: `Theory_work/Dept/p1b/BRIEF.md`; read it.

**Goal of Phase 1B:** shorten the proof of Theorem 4 (`thm:smc`) in
`Manuscript/jrssb_draft/appendix/A6_thm4.tex` (§A.6, 1003 lines). Its map:
- setting, notation, reading of the assumptions: l.1–146;
- positive weights, Lemma 0: l.147–194;
- Lemma 1, fresh variates: l.195–251;
- Lemma 2, structure: l.252–295;
- Lemmas 3–4, invariance: l.296–351;
- Lemmas 5–6, rescaling, exact values and decomposition: l.352–429;
- Parts 1–4: l.430–677;
- Part 5 including the CLT and the normal-law lemmas: l.678–862;
- random calibration: l.863–940;
- guarded delivery: l.941–963;
- worst case: l.964–1003.

**Hard invariant:** the statement and the assumptions stay IDENTICAL word for word. This includes every printed
constant, the signed remarks, and the Lean statement lock (`Lean/SmcBvs/Thm4/Statement.lean` at 8b11d70b, and the 9
`Proof.lean` headers). The statement is in `Manuscript/jrssb_draft/sections/04_main_results.tex` (`thm:smc`); the
assumptions are in `sections/03_assumptions.tex` and `appendix/B_assumptions.tex`; the remarks are in
`appendix/B2_result_remarks.tex`.

Inside the proof, maximal reduction is allowed: shorter routes, merged lemmas, cleaner events, simpler internal
constants. It is gated by readability (no "it can be shown") and by a later clean Lean re-verification by the Lean
Dept. Anything that needs a statement or assumption change is an OPTION for the Theory manager and is never done. A
real ROUTE change is also only an option: HQ decides it.

**Tags.** Every reduction is either
- **zero-Lean**: prose, ordering, duplicates or citations. The current Lean proof still matches step by step.
- **Lean-impacting**: a changed route, a merged or restated lemma, a changed event or a changed internal constant.

**Inputs**
- Signed working proof: `Theory_work/Dept/t4/THM4.md`, with `t4/STATE.md`, `t4/phase1/` and `t4/phase2/`.
- Lean, NOT frozen yet; the proof is being formalised on `origin/lean/thm4` (head 8e1d9766). Read it with
  `git show origin/lean/thm4:<path>`:
  - `Lean/CP1_thm4.md` and `Lean/SmcBvs/Thm4/Statement.lean` (frozen statement);
  - `Lean/SmcBvs/Thm4/Proof.lean` (9 stubs);
  - `Lean/tasks/THM4/{PLAN,STATUS,SORRY_LIST}.md`;
  - the integrated 0-sorry modules: `AnalyticHelpers`, `AbstractCltCore`, `RandomCalibCore`, `PosteriorOrderCore`,
    `WorstCaseCore`, `Positive`, `AbstractStreamCore`, `AbstractFeynmanKac`, `ReversibilityCore`, `ListCatCore`,
    `WorstCase` and `Invariance`, about 12.2k LOC;
  - the wave-3 modules in progress: `Structure`, `StreamMachine`, `Part5Bridge`, `NormalBridge`, `Part123Bridge`,
    `RandomGuardBridge`.
- §A.1 usage map: `Theory_work/Dept/short/A1_USAGE_MAP.md`. It says A6 uses NO §A.1 item, so A6 is self-contained.
- PDF: `Manuscript/jrssb_draft/main.pdf`.

**Consumers of A6 labels (keep them valid or give a redirect list):**
- A7_thm5.tex, i.e. Thm 5 + Cor 4, which build on Thm 4. It cites `app:thm4`, `A6:def-island`, `A6:lem1`(b),(c),
  `A6:lem2`(P2), `A6:lem3`, `A6:lem4`(a), `A6:lem5`, `A6:lem6`(a),(c) and `A6:lem12`.
- A7 also cites, by name, the paragraph ``The event of part~4'' of App. `app:thm4`, the measurability induction and
  lemma, and the notation of the first subsection: records $\rho_t^i$, $X_T^i$, kernels
  $\mathbf R_\varphi, K_\varphi, \mathbf K_T$, $\eta_t$, $z_t$.
- The Thm 5 Lean will be formalised on `origin/lean/thm5` (currently equal to lean/thm4) and will reuse the Thm 4
  modules (Invariance, Structure, ...). Do not break that label map.

**Staff rules:**
- Effort ≤ high. Do not spawn sub-agents.
- Do not commit or push. Write only your own output file(s); the manager commits.
- Never edit `Lean/`. Do not edit A6_thm4.tex in the planning wave.
