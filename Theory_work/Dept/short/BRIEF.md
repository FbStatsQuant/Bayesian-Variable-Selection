# Proof-shortening campaign: Theorems 1 and 2 (owner order, 2026-12-08)

Issued by the Theory Dept manager under HQ's order of 2026-12-08 (HQ_DECISIONS, main 54725340) and three owner amendments relayed by HQ the same day: Lean in scope, the redundancy audit, and the target/pipeline update. This brief is the team's charter. Where it is silent, the Fables decide.

## 1. Goal
Find out whether the signed proofs of
- **Team T1:** Theorem 1 with Corollary 2(i), and
- **Team T2:** Theorem 2 with Corollary 1

can be made shorter, and deliver them.

**Target (owner update, 2026-12-08): make the proofs AS SHORT AS POSSIBLE, not just materially shorter.** Push every §5 audit item as far as rigour allows. The statements stay frozen.

**Pipeline (owner update):**
- **The teams own the shortened mathematical proofs,** the paper ones.
- **The final working Lean code is the Lean Dept's job.** After HQ signs CP-B, it writes Lean code for the shortened proofs with its own staff.
- **Lean as a search tool:** the teams may still prototype in Lean when that helps them find a shorter route, in either direction (paper to Lean or Lean to paper). Whether to do so is the Fables' call.

## 2. What counts toward the length
- **JRSS-B appendix** (`Manuscript/jrssb_draft/main.pdf`, sources in `Manuscript/jrssb_draft/appendix/`):
  - Thm 1 is §A.2, pp 103–114 (≈12 pp, `A1_thm1.tex`).
  - Thm 2 is §A.3, pp 115–129 (≈15 pp, `A2_thm2.tex`).
  - Both rely on the shared §A.1, pp 47–102 (≈56 pp, the `A0*.tex` files). The part of §A.1 each theorem actually uses counts toward its length.
- **Signed working proofs:** `Theory_work/Dept/t1/THM1.md` and `Theory_work/Dept/t2/THM2.md`.
- **Frozen originals:** tags `proof-thm1-original` and `proof-thm2-original` (= main b8f17549), and `lean-thm1-original` and `lean-thm2-original` (the Lean proofs in `Lean/SmcBvs/`). These tags never move.
- **Lean length:** the lines of the Lean files the theorem's mains depend on.

## 3. Hard rules
1. **Statements are frozen.** The signed statements, assumptions and constants of Thm 1 / Cor 2(i) and Thm 2 / Cor 1 do not change. This covers the text in `THM1.md` and `THM2.md`, `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` v1.3, and the signed Lean statements (CP1 d8d681e3 and 6d60bb7c). A route that needs a stronger assumption, a weaker conclusion, or worse constants or rates is NOT a shortening. Send it to the manager as an option for the owner, and do not adopt it.
2. **Do not break the other results.** Thm 3 (`t3/THM3.md`), Cor 2, Cor 2G (`b1/COR2G.md`), Cor 3 (`cor3/COR3.md`), Thm 4 (`t4/THM4.md`), Thm 5 (`t5/THM5.md`) and Lean all cite lemmas from §A.1, §A.2 and §A.3. Every lemma you remove, merge, renumber or restate needs a check of where it is used, in all of those and in Lean. Keep that list. **Shared §A.1 tools:** before changing one, tell the manager. The other team may be touching it too, and the manager coordinates.
3. **Rigour first.** A shorter proof that skips steps does not count. Cutting by citing a standard result is fine when the citation is exact: theorem number, and each hypothesis checked.
4. **Branches.**
   - Paper: `dept/theory-t1-short` and `dept/theory-t2-short`.
   - Lean: `lean/thm1-short` and `lean/thm2-short`.
   - All four start at the commit that adds this brief. Never edit the frozen files in place: write new files (e.g. `short/t1/THM1_SHORT.md`), and keep any Lean changes on the lean/*-short branch.
5. **Lean prototypes (optional).** A Lean prototype is evidence only. If a team claims one as a working proof, it counts only when `Lean/scripts/check.sh` passes in final mode: 0 sorry/admit/native_decide/axiom, `#print axioms` of the six mains = [propext, Classical.choice, Quot.sound], and the signed Lean statements are identical.
6. **Compute.**
   - **Lean builds** go only through the **Lean Dept** ([SMC - Lean Department v3], thread `mcp:launch:a2b1bd3c5f64df3b995318a546e95f39047aed5512c82d19251e8d30900478fe`, env `1fde6176-4453-43b0-82cc-70fda5110037`). It runs them in its NOTS workspace `/scratch/fb31/smc_lean`: Slurm only, commons partition, no $HOME writes, at most **2 jobs and 32 cores in total across both teams**. Ask it by `t3_thread_send`, naming the branch and commit. Copy the manager on build requests, since the cap is shared.
   - **No other NOTS use:** the BQTF hold stands.
   - **Owls:** light checks only.
   - **Local Lean:** quick single-file checks on the desktop are fine only if they are light. No full builds.

## 4. Staff and autonomy (owner's spec)
- **Per team:** 2 Fable 5.2, 3 Opus 5.5, 2 Neon. Astra 6.2 reviews.
- **Models:**
  - Fable: `claudeAgent_claude_third` / `claude-fable-5-2`, effort high.
  - Opus: `claudeAgent_claude_third` / `claude-opus-5-5`, effort high.
  - Sonnet and Haiku, if used: `claudeAgent_claude_third`, effort high at most.
  - Neon: `antigravity` / `gemini-4-neon`, thought_level high.
  - Astra: `codex` / `gpt-6.2-astra`, reasoningEffort high.
- **Every Claude agent runs on Claude Third, at effort high at most.** Never xhigh, max or ultrathink.
- **The manager launches each team's lead Fable.** The lead launches the second Fable, the Opus and Neon agents, Astra, and any further workers (Sonnet, Haiku, more Opus).
- **The Fables have full autonomy** over how the team works: rival routes, divide and conquer, or anything else.
- **Astra's review is advice.** Take it or not. Where you don't, record why.
- **No swarming:** about **8 or fewer concurrent agents per team**.
- **Children:** use `delegate_task`. A child that needs its own checkout gets `isolation:'worktree'`, then switches to the team branch.

## 5. Redundancy and logic-chain audit (owner addition, required in CP-A)
Run an explicit audit of the proof, **paper and Lean versions both**, for:
1. **Redundancies:**
   - the same bound, event or estimate proved twice (also across Thm 1, Thm 2 and §A.1);
   - lemmas that are special cases of other lemmas;
   - hypotheses checked repeatedly;
   - parallel cases that one argument could cover.
2. **Unnecessarily long logic chains:**
   - A ⇒ B ⇒ C ⇒ D where A ⇒ D directly, or where one standard result covers it;
   - intermediate lemmas used only once (inline them or skip them);
   - detours through stronger statements than needed;
   - ε/constant bookkeeping that a single uniform constant could absorb.
3. **Dead weight:**
   - lemmas, cases or remarks that nothing downstream uses (check usage across all results and Lean);
   - generality beyond what the signed statement needs.
4. **Better tools:** places where a known theorem (cited exactly) or a cleaner decomposition collapses several steps. Examples: a different good event, or a different order for the union bound.

CP-A lists each item found, with its location and an estimated saving. The Fables decide what to act on.

## 6. Checkpoints
- **CP-A (plan)** goes to the manager, who sends it to HQ. **HQ signs CP-A** (owner delegation) **before the bulk of the writing.** Per theorem, it gives:
  - the current length by step (paper pages and lines, and Lean lines);
  - where the length comes from;
  - the §5 audit table;
  - the proposed routes, with a target length and their risks;
  - any options that would change a statement (for the owner).
- **CP-B (delivery)** goes to the manager, then to HQ for sign-off with Fable and Astra (the usual protocol), then the merge to main. Afterwards the Writing Dept updates the appendix, and the Lean Dept writes the Lean code from the handoff note. Per theorem, it gives:
  - the shortened proof (paper, and Lean if touched);
  - a length ledger, before and after (paper pages and lines, Lean lines);
  - the removed/merged lemma list, with where each is used;
  - Astra's review and the Fables' responses;
  - a **Lean handoff note** for the Lean Dept: the new proof skeleton, the lemmas removed or merged, and the Lean delta list (plus any prototype branch and its check.sh output).
- **Reporting:** only at checkpoints and on blockers. Send it to the manager thread `mcp:launch:5dbc121f665e7cb72c39a48e09b2c4dd47f4bec1e90e1bfc6edf0b89a7aa718a` (env `1fde6176-4453-43b0-82cc-70fda5110037`). Keep a `STATE.md` in the team folder (`Theory_work/Dept/short/t1/` or `/t2/`), and commit and push often.
- **No deadline.** Keep the work going steadily.
