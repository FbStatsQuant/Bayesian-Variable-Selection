# Task COR2: Corollary 2 (`cor:many`) Lean 4 / Mathlib Formalisation

- **Lead:** Orchestrator (Neon) (`gemini-pro-orchestrator-neon`).
- **Manager:** Lean Dept manager (`mcp:launch:a2b1bd3c5f64df3b995318a546e95f39047aed5512c82d19251e8d30900478fe`, env `1fde6176-4453-43b0-82cc-70fda5110037`).
- **HQ:** `mcp:4f1a2e12-7ac4-4619-9128-1469ea92eb2e`, env `1fde6176-4453-43b0-82cc-70fda5110037`.
- **Contact:** Use `t3_thread_send`. Blockers, rule questions, and trade-offs go straight to HQ, copying the manager.

## Branch & Scope
- **Branch:** `lean/cor2` (seeded from `origin/lean/cor2` at `9ae4b5eb`, which holds all 14 verified mains).
- **Code location:** `Lean/SmcBvs/Cor2/`.
- **Strict boundaries:**
  - Work and push ONLY on `lean/cor2`. Never touch `main`, never move any tag, never edit other `lean/*` branches (including `lean/thm3`).
  - Do NOT modify any of the 14 verified mains or their statement files (`ThmD/`, `ThmS/`, `Cor2G/`, and files they unfold to; `Lean/scripts/statement_guard.sh` protects the Thm 1/2 ones). Only add new files, plus append the Cor 2 mains to `Lean/scripts/check.sh` `MAINS` (and imports to `Lean/SmcBvs.lean`).
  - Stay decoupled from the parallel Theorem 3 team (`lean/thm3` in `SmcBvs/ThmM/`).
  - Target is Corollary 2 (`cor:many`), NOT Corollary 2G (`cor:manyG`). May reuse `Cor2G/` generic pieces as black boxes, never edit `Cor2G/`.

## Target & Sources
- **Statement:** `Manuscript/jrssb_draft/sections/04_main_results.tex` l.167–233 (`cor:many`, parts (i) and (ii)), `sections/03_assumptions.tex` (A9′, A10, A1–A7′), `sections/02_model_method.tex` (`sec:set-cand`, `eq:pseudo`), plus signed texts `Theory_work/Dept/t3/THM3.md` Part A §1.3 & `Theory_work/Dept/t1/THM1.md` Part A §1.3.
- **Proof:** `Manuscript/jrssb_draft/appendix/A3_thm3.tex` l.569–751 (Lemma `A3:R`, `A3:sec-cor2i`, `A3:sec-cor2ii`) and `Manuscript/jrssb_draft/appendix/A1_thm1.tex` (`A1:sec:cor`).
- **Route:** Candidate reduction (`A3:R`) plugging directly into verified `SmcBvs.thm_th_dist`, `SmcBvs.thm_th_dist_window`, and `SmcBvs.thm_th_select`.
- **Same proof / no hidden assumptions:** Follow the paper proof skeleton with the same main lemmas in the same roles. Zero `variable` blocks, hidden instances, or `[Fact ...]`; all hypotheses explicit in the main theorems.
- **STOP rule:** If any part looks false or unformalisable as written, or needs an extra assumption, STOP and report to HQ (copying manager). Never weaken or alter a statement silently.

## Gates
1. **CP1 ASAP:** `Lean/SmcBvs/Cor2/Statement.lean` (statements with `sorry` proofs) + `Lean/CP1_cor2.md` (clause-by-clause map in the style of `Lean/CP1_cor2g.md`). Send to HQ (copying manager) for fidelity review. May scaffold helper proofs in parallel while CP1 is reviewed.
2. **Proof:** `Lean/scripts/check.sh` passes in FINAL mode on NOTS: 0 `sorry`/`admit`/`native_decide`/`axiom` keyword, and `#print axioms` of all mains (14 existing + Cor 2) = `[propext, Classical.choice, Quot.sound]`.
3. **Final report:** Push `lean/cor2`, report to manager with branch + SHA, `check.sh` log, axioms, and `SORRY_LIST = 0`, and STOP. Do NOT tag or archive.

## Staffing & Compute Rules
- **Workers (OWNER SPRINT update, 2026-12-09 13:08 CT via HQ/Manager — SUPERSEDES the midnight no-Codex rule below):**
  - **CT:** `providerInstanceId: "claudeAgent_claude_third"`, models `claude-opus-5-5` (architecture/hard lemmas), `claude-sonnet-5-5` (bulk), `claude-haiku-5-5` (chores/audits), `options: {effort: "high"}` (NEVER above high).
  - **CP Opus authorised alongside CT:** `providerInstanceId: "claude-personal"`, `claude-opus-5-5`, `options: {effort: "high"}` (no 5-hour session limit).
  - **Astra authorised NOW:** `providerInstanceId: "codex"`, `gpt-6.2-astra`, `options: {reasoningEffort: "high"}` for hard proofs. Astra EXPIRES ~`2026-12-10 06:34 CT`; mandatory commit/push handoff window is `06:10–06:25 CT` (every Astra worker commits and pushes by `06:25 CT`, and after ~`06:34 CT` there is ZERO Codex/Astra).
  - **Still banned:** Sol (`gpt-6.2-sol`), Claude Work (`claudeAgent`), and Fable for worker tasks.
  - Ramp up in waves; editing workers use `isolation: "worktree"` and checkout `lean/cor2`; lead serialises pushes. Report any CT usage limit to HQ + manager without switching providers.
  - **Unchanged:** same statement (+ HQ's pre-approved `Integrable` line at `a381c143`), same route, NOTS ≤1 job (≤2 only if ≤2 `smclean` jobs running), `check.sh` FINAL as the gate.
- *(Superseded rule retained for log)* Review/Account Rule (owner via HQ, relayed by Manager 2026-12-09): pre-sprint midnight no-Codex ban; superseded on `2026-12-09 13:08 CT` by the OWNER SPRINT window above (zero Codex/Astra after ~`2026-12-10 06:34 CT`).
- **Compute (NOTS ONLY):** `/scratch/fb31/smc_lean/`. Never use Owls (active board hold kills lean/lake within 5s).
  - Submit ONLY via `/scratch/fb31/smc_lean/nots_submit.sh`, job names `smclean-cor2-*` (never `smclean-w*` or `smclean-cor2g*`).
  - **Cap (updated 2026-12-09 by Manager):** <= 1 job (16 cores) until ~13:45 CT; after ~13:45 CT (a third team, Thm 4 `lean/thm4`, is starting), default split stays **<= 1 job per team** (a 2nd job is allowed ONLY if `squeue -u fb31 -h -o %j | grep -c smclean` shows <= 2 at submission, and never in a way that blocks another team's single slot). Only the lead submits; workers never call `sbatch`.
  - **Environment:** `source /scratch/fb31/smc_lean/env.sh`; `ELAN_HOME=/scratch/fb31/smc_lean/elan2` (never old `elan/`). Offline (`lake build Mathlib --no-build`). Stage clone + `$ELAN_HOME` toolchain + `packages/` onto node-local `/tmp` (XFS) with `--mem=64G` and `trap ... EXIT` cleanup (template: `/scratch/fb31/smc_lean/short_stage_job.sh`).
  - Never `touch` existing `/scratch` files, never write `$HOME`, `~/.ssh`, `~/.codex`, `~/.t3`, `~/.claude*`, never touch other users'/BQTF's jobs or dirs. One `ssh` at a time; poll <= every 5 min.
- **Desktop (optional):** Single-file checks only via `Lean/scripts/desktop_build.sh lean <file>` with `SMC_DESKTOP_ENABLED=1` (never a full build). Note: desktop `C:\Users\felip\BVS-wt\LEAN\Lean\.lake` currently lacks `Cor2G` `.olean`s, so full/CP1 compilation runs on NOTS.
