# Task COR3: Corollary 3 (`cor:coef`) Lean 4 / Mathlib Formalisation

- **Lead:** Orchestrator, Fable 5.2 on Claude Personal (effort high) since 2026-12-09 ~16:55 CT (was Neon; no antigravity/Neon agents from then on, owner order via the manager).
- **Manager:** Lean Dept manager (`mcp:launch:a2b1bd3c5f64df3b995318a546e95f39047aed5512c82d19251e8d30900478fe`, env `1fde6176-4453-43b0-82cc-70fda5110037`).
- **HQ:** `mcp:4f1a2e12-7ac4-4619-9128-1469ea92eb2e`, env `1fde6176-4453-43b0-82cc-70fda5110037`.
- **Contact:** Use `t3_thread_send`. Blockers, rule questions, and trade-offs go straight to HQ, copying the manager.

## Branch & Scope
- **Branch:** `lean/cor3` (seeded from `origin/lean/cor3` at `1e29223c`, which holds 18 verified mains: Thm 1/2 shortened, Cor 1, Cor 2G, Cor 2, and Thm 3).
- **Code location:** `Lean/SmcBvs/Cor3/`.
- **Strict boundaries:**
  - Work and push ONLY on `lean/cor3`. Never touch `main`, never move any tag, never edit other `lean/*` branches.
  - Do NOT modify any of the 18 verified mains or any file their statements unfold to (`Model/`, `Prior/`, `Posterior/`, `Hellinger/`, `LinAlg/`, `Assumptions/`, `Scale/`, `Design/`, `Dist/`, `Size/`, `Probability/`, `ThmD/`, `ThmS/`, `Cor2G/`, `Cor2/`, `ThmM/`, `lean-toolchain`, `lakefile.toml`, `lake-manifest.json`). Never delete or move any existing shared declaration.
  - Only add new files under `Lean/SmcBvs/Cor3/`, `Lean/CP1_cor3.md`, `Lean/tasks/COR3/`, and `Lean/scripts/nots/cor3_stage_job.sh`, plus append the Cor 3 mains to `Lean/scripts/check.sh` `MAINS` (touching no other line) and append imports to `Lean/SmcBvs.lean`.

## Target & Sources
- **Statement:** `Manuscript/jrssb_draft/sections/04_main_results.tex` l.354–423 (`cor:coef`: Part I (I-a), (I-b); Part II (II-a) incl. standardised coefficients, (II-b), and Thresholds), `sections/03_assumptions.tex` (A8, A9′, A10, A4–A7′), `sections/02_model_method.tex` (`sec:set-cand`, `eq:pseudo`), plus signed working text `Theory_work/Dept/cor3/COR3.md`.
- **Proof:** `Manuscript/jrssb_draft/appendix/A5_cor3.tex` (884 lines; compiles as §A.6) and `Theory_work/Dept/cor3/COR3.md` Part C.
- **Route & Reuse:** Follow the paper proof skeleton with the same main lemmas in the same roles (no new route). Reuse verified `SmcBvs.thm_mis`, `SmcBvs.cor_many_dist_window`, and `SmcBvs.cor_many_select` as black boxes, plus `Cor2.LemmaR`, `Cor2.NonVacuity`, `Hellinger.Reduction`, `ThmM.PostP`, `ThmM.LimitsF2`, `Design.BR`, `Posterior.ClosedForm`, `Probability.SubExp` (`Lean/tasks/SHORT/REUSE_MAP.md`).
- **No hidden assumptions:** Zero `variable` blocks, hidden instances, or `[Fact …]`; prefer explicit hypotheses in the main theorems.
- **STOP rule:** If any part looks false or unformalisable as written, or needs an extra assumption, STOP and report to HQ (copying manager). Never weaken or alter a statement silently.

## Gates
1. **CP1 ASAP:** `Lean/SmcBvs/Cor3/Statement.lean` (statements with `sorry` proofs), `Lean/SmcBvs/Cor3/NonVacuity.lean` (0 `sorry`), and `Lean/CP1_cor3.md` (clause-by-clause map in the style of `Lean/CP1_cor2.md` and `Lean/CP1_thm3.md`, with explicit deviation IDs/reasons and non-vacuity witnesses). Send to HQ (copying manager) for fidelity review; helpers may be scaffolded in parallel.
2. **Proof:** `Lean/scripts/check.sh` passes in FINAL mode on NOTS, on `lean/cor3` merged with the then-current `main`:
   - `0` `sorry` / `admit` / `native_decide` / `axiom` keyword;
   - `#print axioms` of ALL `MAINS` (18 existing + Cor 3) = `[propext, Classical.choice, Quot.sound]`.
3. **Final report:** Push `lean/cor3`, report to manager with branch + SHA, `check.sh` log, axioms, and `SORRY_LIST = 0`, and STOP. Do NOT tag or archive.

## Staffing & Compute Rules
- **Lead role:** Orchestrate only; delegate Lean proof authoring to workers via `delegate_task` in waves (`isolation: "worktree"` and `git checkout lean/cor3`; serialise pushes through the lead). Keep `Lean/tasks/COR3/{BRIEF,PLAN,STATUS,SORRY_LIST}.md` current.
- **Allowed workers (effort NEVER above `high`):**
  - **Opus:** `providerInstanceId: "claudeAgent_claude_third"` or `"claude-personal"`, `model: "claude-opus-5-5"`, `options: {"effort": "high"}`.
  - **Sonnet/Haiku (bulk/chores):** `providerInstanceId: "claudeAgent_claude_third"`, `model: "claude-sonnet-5-5"` or `"claude-haiku-5-5"`, `options: {"effort": "high"}`.
  - **Astra:** `providerInstanceId: "codex"`, `model: "gpt-6.2-astra"`, `options: {"reasoningEffort": "high"}`, at full throttle until expiry ~`2026-12-10 06:34 CT`. **Mandatory commit/push flush: `2026-12-10 06:10–06:25 CT`**; zero Codex/Astra after `06:25 CT`.
  - **Banned:** Sol (`gpt-6.2-sol`), Claude Work (`claudeAgent`).
  - If any worker hits a usage limit, hold cleanly with no retries and ping HQ (copying manager).
- **Compute — NOTS (`ssh nots`, `/scratch/fb31/smc_lean/`):**
  - ≤ 1 job (16 cores), named `smclean-cor3-*` (a 2nd only if ≤ 2 Lean jobs are running at submission and nobody is blocked).
  - Submit ONLY via `/scratch/fb31/smc_lean/nots_submit.sh`; only the lead submits.
  - `source /scratch/fb31/smc_lean/env.sh` (`ELAN_HOME=…/elan2`, never `elan/`); offline, abort if Mathlib would rebuild.
  - Stage clone + toolchain + `packages/` to node-local `/tmp` (XFS), `--mem=64G`, with `trap … EXIT` cleanup.
  - Partial clones on NOTS: `git fetch` and `git checkout <sha>` on the login node before submitting.
  - Never `touch` `/scratch` files; never write `$HOME`, `~/.ssh`, `~/.codex`, `~/.t3`, `~/.claude*`; never touch BQTF's `t5*` jobs or dirs. One `ssh` at a time; poll ≤ every 5 min.
- **Desktop:** Single-file checks ONLY via `Lean/scripts/desktop_build.sh lean <file>` with `SMC_DESKTOP_ENABLED=1` (never run `lean`/`lake` directly, never create/touch the lock by hand). Files over ~10 min go to NOTS.
- **Owls:** OFF (BNP hold).
