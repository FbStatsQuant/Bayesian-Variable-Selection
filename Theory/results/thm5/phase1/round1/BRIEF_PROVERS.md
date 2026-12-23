# Theorem 5, phase 1, round 1: brief to both provers (Prover-F, Prover-A)

You are one of two independent provers. You must not see the other prover's draft, and they must not see yours.
The same two provers serve the whole Theorem 5 cycle (phase 1 and phase 2).

**Binding protocol:** `Docs/HQ/THEORY_PROTOCOL.md` (main 4675a4f6). Read it first: credibility rule, phase 1, ledger.

## Goal (owner's words)
"A clear bridge between consistency around the true model and what the SMC sampler reports: PIPs, median model,
highest-probability model, as far as the theory allows." You have freedom to find the strongest, cleanest form.
Headline statement true AND readable on its own. Statements design-agnostic (designs are examples). Results are
asymptotic by design: never present that as a limitation. Say "high-dimensional" ($p\le n^A$), never "ultrahigh".

**Upstream inputs.** The conclusion of Theorem 2 or Theorem 3, $\Pi(z_n\mid D_n)\to1$ (in probability) for the target
model $z_n$, is taken as given; its credibility is checked with those theorems. Theorem 4 (final, Monte Carlo error at
fixed data) is available as an input.

## Starting material (read; none of it is binding)
Worktree `C:\Users\felip\BVS-wt\T5` (branch `dept/theory-t5`, = main). Read other branches with `git show <ref>:<path>`.
- `origin/dept/theory-thm5`: `Theory_work/Dept/thm5/*` (STATEMENT.tex rev 3, PHASE1.md, PROOF_PLAN.md, REVISION_R4.md,
  `astra/*`, `fable/*`). The earlier THM5 attempt; its E1 static scan refuted "route B" on all 28 fits.
- main: `Theory_work/Wave3/ADVISORS/thm5_assumptions/{FABLE,ASTRA}_R{1,2}.md`: the HQ advisers' joint proposal, a
  target-agnostic form $D_n\le b_n+o_P(1)$ under $\Pi(z_n\mid D_n)\to1$, with majority and discovery corollaries;
  part (b) moved to the supplement; one ideal-algorithm setting shared with Theorem 4.
- `origin/dept/theory-smcthm` (7eda85a2): `Theory_work/Dept/smcthm/THM4.md` (final), `DRAFT.md`,
  `inputs/START_MASS_2026-12-01.md`.
- main: `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` (A1–A10, Theorems 1–3 as locked).
- **Ledger:** `C:\Users\felip\BVS-wt\LEDGER\Theory_work\LEDGER.md` (being seeded now; on main shortly as
  `Theory_work/LEDGER.md`). IDs: L-01…L-10 = A1…A10; L-11 onward = Theorem 4's ideal-algorithm setting (THM4 §1.5
  idealisations and §2 conventions).
- The SMC engine code (v3, `Scripts/SMC_BVS/core`), read-only.

## Deliverable (phase 1: statement and assumptions; no full proof yet)
1. **Statement.** The best provisional Theorem 5 (and corollaries), readable on its own.
2. **Assumptions.** Every assumption, each tagged `uses L-xx`, `NEW`, or `CHANGES L-xx` (say what changes). For each,
   its credibility route under the protocol: Literature (exact reference: authors, year, title, theorem/condition
   number; a separate verifier will read the paper, so do not mark it verified), Fundamental, or Empirical.
3. **Proof sketch** showing where each assumption is used (every assumption must be used).
4. **Empirical properties.** Each property needing empirical support, with the metric and a pass threshold fixed now,
   before any run. The experiment grid is FIXED by the owner (no additions); you may only refine metrics and thresholds:

   | arm | settings | fits |
   |---|---|---|
   | main | S1 design (AR(1), $\rho=0.6$, $s_0=10$), SNR 2, $p\in\{10^3,10^4\}$, $n\in\{200,500,1000\}$, 50 seeds/cell | 300 |
   | SNR 1 control | $n=500$, $p\in\{10^3,10^4\}$, 50 seeds | 100 |
   | equicorrelated | $p=n\in\{200,500,1000\}$, one true predictor, effect from the full locked $C_{\rm sel}(1,1)$ as in ASTRA_R2, 50 seeds | 150 |

   The v3 engine is being instrumented to log, per particle, whether it visits the target model during burn-in and the
   first-visit round (output-neutral), plus everything the engine already reports. Say exactly which logged or
   reported quantity each property uses, and how $b_n$ (or your analogue) is computed per cell, with per-cell bounds.
5. **Open points** and **unreachable sources** (full reference + DOI).

## Rules
- Write ONLY your output file (named in your task). Do not read the other prover's file or anything else in
  `Theory_work/Dept/t5/phase1/` except this brief. Do not commit or push.
- Markdown with LaTeX math. Lean wording.
- Repo is public: no PDFs or long quotations, nothing from `Papers/Own_work`, no emails or secrets.
- No NOTS use and no compute beyond small local checks (minutes).
- Reply with the path and a 5-line summary (statement in one line, number of assumptions by tag, empirical properties).
