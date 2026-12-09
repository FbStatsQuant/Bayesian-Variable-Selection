# Task THM3: Theorem 3 (`thm:mis`) Lean 4 / Mathlib Formalisation

Lead: Orchestrator (Neon).
Manager: SMC Lean Department manager (`mcp:launch:a2b1bd3c5f64df3b995318a546e95f39047aed5512c82d19251e8d30900478fe`, env `1fde6176-4453-43b0-82cc-70fda5110037`).
HQ: `mcp:4f1a2e12-7ac4-4619-9128-1469ea92eb2e`, env `1fde6176-4453-43b0-82cc-70fda5110037` (copy manager on escalations and CP1).
Branch: `lean/thm3` (seeded from `origin/lean/thm3` at `9ae4b5eb`, containing all 14 verified mains). Never touch `main`, never move any tag, never edit other `lean/*` branches. Stay decoupled from Corollary 2 (`lean/cor2`).

## Target & Sources
- **Target:** `thm:mis`, parts (i), (ii), (iii).
- **Statement:** `Manuscript/jrssb_draft/sections/04_main_results.tex` l.133–157, `sections/03_assumptions.tex` l.148–156 (A8), `Theory_work/Dept/t3/THM3.md` Part A §1.1–1.2 & Part B (L-08).
- **Proof:** `Manuscript/jrssb_draft/appendix/A3_thm3.tex` l.1–513, `Theory_work/Dept/t3/THM3.md` Part C.
- **Location:** All new Lean code under `Lean/SmcBvs/ThmM/`.

## Rules
1. **Same proof:** Follow the paper proof skeleton (`A3_thm3.tex` l.1–513) with the same main lemmas (`P`, `M0`, `F1`, `F2`, `H`, `L`, and Parts `(ii)`, `(i)`, `(iii)`) in the same roles. No alternative route.
2. **Reuse:** Reuse existing verified `SmcBvs` definitions and lemmas (`SmcBvs.Model.Data`, `Prior.*`, `Posterior.*`, `Hellinger.*`, `LinAlg.*`, `ThmS.Statement`, `ThmS.Summaries`, etc.).
3. **Immutable verified baseline:** Do NOT modify any of the 14 verified mains or their statement/unfolding files (`Lean/scripts/statement_guard.sh` must pass). Only add new files, plus `"SmcBvs.thm_mis"` to `check.sh` `MAINS` and the `ThmM` import in `Lean/SmcBvs.lean`.
4. **No hidden assumptions:** Zero `variable` blocks, zero hidden instances (`[Fact ...]`, `[IsProbabilityMeasure ...]`). All hypotheses explicit in `thm_mis`.
5. **STOP rule:** If any part looks false, unformalisable as written, or requires an extra assumption, STOP and report immediately to HQ (copying manager). Never weaken or alter a statement silently.

## Gates
1. **CP1 (ASAP):** `Lean/SmcBvs/ThmM/Statement.lean` (compiling statement with `sorry`) + `Lean/CP1_thm3.md` (clause-by-clause map in the style of `Lean/CP1_cor2g.md`, deviation IDs + reasons). Send to HQ (copy manager) for fidelity review (Fable CP + Astra).
2. **Proof (Done):** `Lean/scripts/check.sh` passes in FINAL mode on NOTS: `0` sorry/admit/native_decide/axiom; `#print axioms` of ALL `MAINS` (14 existing + `SmcBvs.thm_mis`) = `[propext, Classical.choice, Quot.sound]`; `statement_guard.sh` passes.
3. **Handoff:** Push `lean/thm3`, report to manager with branch + SHA, `check.sh` log, axioms, and `SORRY_LIST = 0`, then STOP. Do NOT tag or archive.

## Staffing & Compute Limits
- **Workers:** Ramp up in waves; editing workers get `isolation: "worktree"` on a dedicated `work/thm3-*` branch from `origin/lean/thm3`, and serialise pushes through the lead:
  - CT (`claudeAgent_claude_third`): `claude-opus-5-5` (CP1, LIL, hard lemmas), `claude-sonnet-5-5` (bulk), `claude-haiku-5-5` (audits/chores), `options: { effort: "high" }` (NEVER above `high`).
  - CP (`claude-personal`): `claude-opus-5-5` (`effort: "high"`, no 5-hour session limit), authorized alongside CT (`2026-12-09 12:53 CT`).
  - **OWNER SPRINT & FULL-THROTTLE ASTRA (Manager updates `2026-12-09 12:53 CT` & `13:33 CT`):** **`codex` / `gpt-6.2-astra` (`reasoningEffort: high`) is authorized full-throttle** across genuinely helpful open pieces (one isolated worktree per worker, no two workers on the same file, pushes serialized through lead). If any Astra worker hits a weekly/rate limit before ~`16:25 CT` (Codex reset), it holds cleanly with its work committed and zero retries; ping HQ + Manager immediately. Mandatory commit/push flush **`2026-12-10 06:10–06:25 CT`**, expiring ~`06:34 CT` (zero Codex/Astra after ~`06:34 CT`; any review needed from then on uses CT Fable `claudeAgent_claude_third` / `claude-fable-5-2`, effort `high`).
  - **Still banned:** Sol (`gpt-6.2-sol`), Claude Work (`claudeAgent`), and Fable for regular proof workers.
- **Compute:** **NOTS ONLY** (`ssh nots`, `/scratch/fb31/smc_lean/`). Never use Owls.
  - Submit ONLY via `/scratch/fb31/smc_lean/nots_submit.sh` with job names `smclean-thm3-*` (never `smclean-w*`). Only lead submits.
  - **Cap (updated 2026-12-09 12:12 CT):** ≤ 1 job (16 cores) until ~13:45 CT; after ~13:45 CT, with Thm 4 (`lean/thm4`) starting, the default split is ≤ 1 job per team (a 2nd job only if `squeue -u fb31 -h -o %j | grep -c smclean` ≤ 2 at submission and never blocking another team's single slot).
  - Environment: `source /scratch/fb31/smc_lean/env.sh` (`ELAN_HOME=/scratch/fb31/smc_lean/elan2`, never `elan/`).
  - Offline: abort if `lake build Mathlib --no-build` fails. Stage clone + `$ELAN_HOME` toolchain + `packages/` onto `/tmp` with `--mem=64G` and `trap ... EXIT` cleanup.
  - Never `touch` existing `/scratch` files, never touch `$HOME`, `~/.ssh`, `~/.codex`, `~/.t3`, `~/.claude*`, or other users'/BQTF jobs. One `ssh nots` at a time; poll ≤ every 5 min.
  - **Optional desktop (STRICT, updated `2026-12-09 13:04 CT` per Manager order):** Desktop checks go ONLY through the fixed `Lean/scripts/desktop_build.sh lean <file>` (`5f280efb`, with 10-min timeout). **NEVER create or touch `C:\Users\felip\BVS-wt\.lean-desktop-lock` by hand, and NEVER invoke `lean`/`lake` directly on the desktop.** Large files (e.g. `PostP.lean`, 1,125 lines, or multi-dependency builds >10 min) do NOT belong on the desktop: verify them ONLY via the Lead's NOTS staged job (`smclean-thm3-*`).
