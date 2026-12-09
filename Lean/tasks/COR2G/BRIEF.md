# Task COR2G: Corollary 2G Lean 4 / Mathlib formalisation (owner order 2026-12-08)

Lead: Gemini 4 Neon (high).
Manager: SMC Lean Department manager (`mcp:launch:a2b1bd3c5f64df3b995318a546e95f39047aed5512c82d19251e8d30900478fe`, env `1fde6176-4453-43b0-82cc-70fda5110037`).
HQ (overnight escalations while owner sleeps): `mcp:4f1a2e12-7ac4-4619-9128-1469ea92eb2e`, env `1fde6176-4453-43b0-82cc-70fda5110037` (copy manager).
Branch: `lean/cor2g` (seeded from `origin/lean/cor2g` at `9d65963a`). Never touch `main`, never move any tag, never edit `lean/thm*` branches.

## Definition of Done
- `Lean/scripts/check.sh` passes in FINAL mode: 0 `sorry`, `admit`, `native_decide`, or `axiom` keyword.
- `#print axioms` of every Cor 2G main = `[propext, Classical.choice, Quot.sound]`, with all Cor 2G mains added to `check.sh` `MAINS` alongside the existing 6 mains.
- The proof formalises the SHORTEST version delivered by the Theory C2G shortening team at CP-B (branch `dept/theory-c2g-short`): same assumptions, same proof skeleton, same main lemmas in the same roles. NOT the 30-page original, and no alternative route of our own.
- **Overnight deadline (2026-12-08):** By morning, Cor 2G Lean must COMPILE with no errors.

## Phases
1. **CP1 (the statement, ASAP):**
   - `Lean/SmcBvs/Cor2G/Statement.lean` (8 main declarations covering Part I(i)–(ii) and Part II(i)–(ii) across `(FG-0)`, `(FG-H)`, `(FJ)`, reusing existing Thm 1 / Thm 2 / Cor 1 definitions; zero `variable` blocks or hidden instances; explicit hypotheses).
   - `Lean/CP1_cor2g.md` (line-by-line map to `COR2G.md` §A–§B and `A4_cor2g_part1.tex` + `A4_cor2g_part2.tex`, appendix §A.5 verification, `D-G*` deviations, explicit Note 7 non-claims verification).
   - Independent fidelity read from Codex Astra (`codex`, `gpt-6.2-astra`, `reasoningEffort: high`).
   - Send CP1 directly to HQ (copy manager) ASAP; HQ signs tonight.
2. **Infrastructure + module plan (now):**
   - `Lean/tasks/COR2G/{BRIEF.md, PLAN.md, STATUS.md}`.
   - Cherry-pick shared scripts from `lean/thm2-short` @ `854013f3` (`Lean/scripts/{statement_guard,lean_length,nots_submit,owls_build,desktop_build,short_check_job}.sh`) + `SMC_LEAN_CPUSET` honour in `check.sh` (`45fd601a`).
   - NOTS checkout `/scratch/fb31/smc_lean/cor2g/` seeded warm from `/scratch/fb31/smc_lean/thm2/` (`Lean/.lake/build` copied in a 1–2-core Slurm job; `Lean/.lake/packages` symlinked to `/scratch/fb31/smc_lean/packages`).
3. **Pre-CP-B work (allowed now, in waves):**
   - Infrastructure.
   - Lean versions / corollary-ready packaging of Thm 1 / Thm 2 / Cor 1 results that Cor 2G consumes.
   - Generic Mathlib-style helpers that ANY route needs.
   - Write NOTHING that depends on the C2G proof route until C2G's skeleton / CP-B handoff arrives.
   - Once C2G's early proof skeleton arrives, build the module tree to that skeleton immediately so proofs fill in fast after CP-B.
4. **Post-CP-B proof, CP3, and final gate (UPDATED by owner order, 2026-12-08):**
   - Full proof in waves matching the signed CP-B skeleton, then CP3 audit by 2 independent Codex auditors (`codex`/`gpt-6.2-sol` high + `codex`/`gpt-6.2-astra` high, plus optional Neon).
   - **DO NOT FREEZE.** Do NOT create tag `lean-cor2g-original` or `Lean/archive/cor2g-original/`.
   - When `check.sh` final passes, axioms are clean, and CP3 auditors are done, send the final report to the manager and STOP.
   - **Final gate (owner staffing order, 2026-12-08):** TWO fresh independent verifiers must BOTH PASS before HQ freezes:
     - a fresh independent **Neon** verifier;
     - a fresh independent **Fable 5.2** verifier (the owner's independent verifier).
     The manager launches both. Neither may have touched the code, so **do NOT consult any Fable on Cor 2G yourself**. They independently confirm:
     1. compile (`check.sh` final, 0 sorry/admit/native_decide/axiom, clean axioms on every Cor 2G main);
     2. no extra/hidden assumptions, nothing weakened via definitions, constants and quantifier order matching clause by clause against signed `COR2G.md` and appendix;
     3. proof tracks the shortened C2G CP-B proof.
   - Freeze happens ONLY on both verifiers' PASS, and **HQ** performs the freeze.
   - **Stranger-auditable repo:** `Lean/CP1_cor2g.md` (clause-by-clause map), `Lean/tasks/COR2G/PLAN.md` (skeleton ↔ CP-B proof steps), Cor 2G mains in `check.sh` `MAINS`, and NO assumption hidden in `variable` blocks or instances.

## Staffing & Compute Rules
- **CT agents (UPDATED by owner staffing order, 2026-12-08):** The ≤~10 concurrent agent cap is **LIFTED** (very ample budget for Opus, Sonnet, and Haiku on CT, `claudeAgent_claude_third`, models `claude-opus-5-5`, `claude-sonnet-5-5`, `claude-haiku-5-5`, `options: {effort: "high"}`). NO agent above `high`, ever. Spawn as many as the work needs in **waves** (never one burst of dozens). Editing children use `isolation: "worktree"` and checkout `lean/cor2g`; serialize pushes. Report any CT usage limit to manager immediately; never switch providers.
- **Swarm controller role:** Lead assigns modules, prevents duplicated work, enforces the byte-identical signed CP1 statement and the "same proof" rule vs CP-B, runs the build queue within compute limits, and flags drift to the manager.
- **Compute limits (UNCHANGED):**
  - **NOTS** (`/scratch/fb31/smc_lean/` only): Slurm only (`commons` partition), via `nots_submit.sh`, ≤2 jobs / 32 cores (department cap 4/64), `squeue -u fb31 -h -r | wc -l` + submission ≤ 500, `source /scratch/fb31/smc_lean/env.sh`, offline only (never `lake exe cache get`/`lake update`), one ssh connection at a time, poll ≤ every 5 min. Never touch BQTF (`t5*`), `$HOME`, `~/.ssh`, `~/.codex`, `~/.t3`, `~/.claude*`.
  - **Owls:** ≤10 cores / ≤40 GB, only via `owls_build.sh`, single serial build queue. Never `~/lean`.
  - **Desktop:** only via `desktop_build.sh` (≤6 cores, low priority, ≥8 GB free RAM to start, kill <4 GB, single serial build queue).
- **STOP rule:** report immediately to HQ (copy manager) if the signed statement looks false/unformalisable, if a Thm 1/2 Lean result mismatches what Cor 2G needs, or if the C2G handoff demands a route change. Never silently patch a statement.
