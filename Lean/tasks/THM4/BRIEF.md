# Task THM4: Theorem 4 (`thm:smc`) Lean 4 / Mathlib Formalisation

- **Lead:** Gemini Pro Orchestrator (Neon)
- **Manager:** SMC Lean Department manager (`mcp:launch:a2b1bd3c5f64df3b995318a546e95f39047aed5512c82d19251e8d30900478fe`, env `1fde6176-4453-43b0-82cc-70fda5110037`)
- **HQ:** `mcp:4f1a2e12-7ac4-4619-9128-1469ea92eb2e`, env `1fde6176-4453-43b0-82cc-70fda5110037` (copy manager on all escalations and CP1)
- **Branch:** `lean/thm4` (branched from `origin/lean/thm4` at `9ed6ca0c`, containing all 14 verified mains)
- **Namespace / Directory:** `Lean/SmcBvs/Thm4/` (zero overlap with Thm 3 `SmcBvs/ThmM/` or Cor 2 `SmcBvs/Cor2/`)

## Target
`thm:smc` (Monte Carlo error and consistency as $N \to \infty$):
- **Statement:** `Manuscript/jrssb_draft/sections/04_main_results.tex` l.444–546 (and setting/assumptions in `02_model_method.tex` `sec:set-smc`, `03_assumptions.tex` Table `tab:smc-rows`).
- **Proof:** `Manuscript/jrssb_draft/appendix/A6_thm4.tex` (compiles as §A.7) and `Theory_work/Dept/t4/THM4.md`.

## Rules
1. **Same proof:** follow `A6_thm4.tex` skeleton with the same main lemmas in the same roles. No alternative route.
2. **Reuse:** reuse verified `SmcBvs` definitions and lemmas (`Data`, `Omega`, `modelPrior`, `mS`, `postNum`, `postProb`, `stdGaussPi`, etc.) without editing any existing files or any of the 14 verified mains.
3. **No hidden assumptions:** zero `variable` blocks, zero hidden instances, zero `[Fact ...]`. All hypotheses are explicit in the main theorems.
4. **STOP rule:** if any part looks false, unformalisable as written, or needs an extra assumption, STOP and report to HQ (copy manager) immediately. Never weaken or alter a statement silently.
5. **Gates:**
   - **CP1:** **FROZEN at `lean/thm4 @ 8b11d70b` (`main @ b3abd990`, Fable CP `5/5 PASS`, `0` blockers).** `Lean/SmcBvs/Thm4/Statement.lean` (751 lines, `0 sorry`, including CRLF) and the 9 `thm_smc_*` theorem signatures in `Lean/SmcBvs/Thm4/Proof.lean` are FROZEN — never modify a single byte of `Statement.lean` or any of the 9 headers in `Proof.lean`.
   - **Done:** `Lean/scripts/check.sh` passes in FINAL mode on NOTS (`0` sorry/admit/native_decide/axiom; `#print axioms` of ALL mains = `[propext, Classical.choice, Quot.sound]`). Then push `lean/thm4`, send final report to Manager, and STOP (do NOT tag or archive).

## Staffing & Compute
- **Owner Sprint (2026-12-09 12:52 CT; SUPERSEDES the earlier midnight no-Codex rule):**
  - **Astra authorised NOW:** `codex` / `gpt-6.2-astra`, `reasoningEffort: "high"`, used heavily on the hardest parts (characteristic-function / CLT and SMC kernel / stream / Feynman–Kac lemmas).
  - **Owner Green Light (2026-12-09 13:25 CT, full-throttle Astra):** Run as many Astra workers (`codex` / `gpt-6.2-astra`, `reasoningEffort: "high"`) as are genuinely helpful on open disjoint pieces (NO Sol). Discipline unchanged: one isolated worktree per worker, zero file overlap, lead serialises all pushes; NOTS still closed until Manager's ~13:45 CT clearance (then <= 1 job, or <= 2 only if <= 2 Lean jobs running); desktop single-file checks ONLY via the fixed `Lean/scripts/desktop_build.sh`. **Usage limit rule:** if any Astra worker hits a weekly or rate limit before ~16:25 CT (owner's Codex reset), it holds cleanly with zero retries, commits its work, and the lead pings HQ + Manager immediately. Mandatory `06:10–06:25 CT` commit/push flush tomorrow unchanged.
  - **Astra hard expiry & handoff:** Astra expires ~`2026-12-10 06:34 CT`. Mandatory commit/push handoff window: `06:10–06:25 CT` on `2026-12-10`. Every Astra worker commits and pushes (serialised through the THM4 lead) by `06:25 CT`, and after ~`06:34 CT` there is ZERO Codex/Astra. Astra workers edit in isolated worktrees and serialise pushes through the THM4 lead.
  - **CP Opus authorised alongside CT:** `claude-personal` / `claude-opus-5-5`, `effort: "high"` (CP has no 5-hour session limit).
  - **CT workers:** `claudeAgent_claude_third`, models `claude-opus-5-5`, `claude-sonnet-5-5`, `claude-haiku-5-5`, `options: {effort: "high"}` (NEVER above high).
  - **Still banned:** Sol (`gpt-6.2-sol`) and Claude Work (`claudeAgent`). Editing workers get `isolation: "worktree"`. Ramp up in waves.
- **Unchanged:** same statement, same proof route (`A6_thm4.tex`); `Lean/scripts/check.sh` FINAL is the gate.
- **NOTS ONLY for full builds:** NO NOTS jobs before Manager confirms the 13:00 Thm 1/2 verifiers are done (~13:45 CT). After clearance: ≤ 1 job (`smclean-thm4-*`, 16 cores; ≤ 2 only if ≤ 2 Lean jobs are running) via `/scratch/fb31/smc_lean/nots_submit.sh`, `source /scratch/fb31/smc_lean/env.sh`, offline, node-local `/tmp` staged build (`short_stage_job.sh` template, `--mem=64G`).
- **Desktop:** single-file checks ONLY via `SMC_DESKTOP_ENABLED=1 bash Lean/scripts/desktop_build.sh lean <file>` (one at a time, ≥ 8 GB free RAM). Never full builds on desktop; never use Owls.
