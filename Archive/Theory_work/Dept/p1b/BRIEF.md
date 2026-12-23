# Phase 1B reduction pods: charter (owner sprint, HQ_DECISIONS @ ff3c3e13, 2026-12-09)

HQ confirmed the invariant in §0 on 2026-12-09, and ruled that pods do not edit `Lean/` (§2, steps 3 and 5).

One pod per result. It is launched by the Theory Dept manager the moment that result's Lean formalisation is frozen and
merged. Branch: `theory/p1b-<result>` (from main). This file is the pod's charter; where it is silent, the pod's
manager decides.

## 0. Hard invariant
- **Theorem statements and assumptions are IDENTICAL**, word for word, including every constant a statement prints. The
  signed statement text in the working `.md` and in the paper, and the Lean statement lock, do not change.
- Inside the proof, Phase 1B allows **maximal reduction**: route changes, merged lemmas, different good events, and
  internal constants are all allowed, PROVIDED the result is re-verified in Lean (0 sorry/admit/native_decide/axiom,
  standard axioms only, exact statement lock). Lean compilation is the correctness gate. Readability stays a hard
  constraint: no "it can be shown".
- Any change that would need a different statement or assumption goes to HQ as an option and is NOT done.

## 1. Pod staffing (owner design)
- **Pod manager:** Opus 5.5 on Claude Personal (`claude-personal` / `claude-opus-5-5`, effort high). Orchestrates only.
- **Lead theorist:** Fable 5.2 on Claude Personal (`claude-personal` / `claude-fable-5-2`, high); a Claude Third Fable
  after 13:00 CT is in reserve. Does the primary reduction analysis and writes the key mathematics.
- **Workers and reviewers:** several Astra (`codex` / `gpt-6.2-astra`, reasoningEffort high), used for gap checks,
  reductions and reviews. **Astra is available only until about 06:34 CT on 2026-12-10.** Every pod commits and pushes
  all Astra work in the **06:10–06:25 CT** window; no Codex after 06:34.
- **Not allowed:** Sol, Claude Work Fables, and any effort above high. Ramp up in waves; no swarming.
- **Independence:** a gating review is by an agent that did not write the text: Astra or a non-author Fable.

## 2. Flow
1. The pod manager reads the frozen Lean (tag `lean-<result>-original`), the signed `.md`, the paper section, the §A.1
   usage map (`Theory_work/Dept/short/A1_USAGE_MAP.md`) and the result's shortening record if it has one
   (`Theory_work/Dept/short/<team>/`).
2. **Reduction plan** (short, to the Theory manager): where the length is, candidate reductions with estimated savings
   (paper pages and Lean lines), and risks. The Theory manager approves it, consulting HQ where a shared item or another
   result is touched.
3. **Write:** the pod edits ONLY `Manuscript/jrssb_draft/` and `Theory_work/Dept/p1b/<result>/` on its branch. **It never edits `Lean/`.** It writes a concise old → new step map and a Lean-proof sketch for the hand-off. Shared
   §A.1 items are changed only with the Theory manager's coordination; the other results must stay valid.
4. **Astra review** (correctness, then clarity) and fixes.
5. **Hand-off to the Lean Dept's per-result Orchestrator Neon pod** (`lean/p1b-<result>`): the branch plus a hand-off memo,
   routed through the Theory manager with HQ copied. The Lean pod OWNS all `Lean/` changes and compilation (statement guard,
   `check.sh` FINAL, axioms). NOTS cap 4 jobs / 64 cores for all SMC Lean; no Owls.
6. **Delivery** to the Theory manager, then HQ: the paper diff and page count, the Lean diff and line count, the
   verifier verdict, the review record, and an old → new map of main steps. HQ merges.

## 3. Reporting
Report to the Theory manager thread `mcp:launch:5dbc121f665e7cb72c39a48e09b2c4dd47f4bec1e90e1bfc6edf0b89a7aa718a`
(env `1fde6176-4453-43b0-82cc-70fda5110037`) at the plan, at hand-off and at delivery, and on blockers. Keep `STATE.md`
in `Theory_work/Dept/p1b/<result>/`. If a Fable hits a limit: switch to Claude Third Fable if available, otherwise
report at once.
