# Phase 1B Pod Brief: Theorem 3 + Corollary 2 (`lean/p1b-thm3-cor2`)

> **SCOPE CUT (HQ via Manager, 2026-12-09): B3 ONLY.** B1 is dropped and B2 is zero-Lean (no optional simplification). Paper reference = Theory FINAL commit B `a95c7515`. The B1/B2 items below are kept for the record only.

## Pod Identity & Priority
- **Branch:** `lean/p1b-thm3-cor2` (work and push ONLY on `lean/p1b-thm3-cor2`; never touch `main`, never create/move tags, never touch other branches).
- **Priority:** **LOWER priority** than the other active Lean pods (`lean/p1b-cor2g`, `lean/p1b-thm12`, etc.).
- **Base commit:** `daa0cf7fb7527a1c95b4cdbdad5af7079e081fd9` (`main`, 18 verified mains including `SmcBvs/ThmM/` and `SmcBvs/Cor2/`).
- **Paper hand-off:** Theory Pod 3 (`theory/p1b-thm3-cor2` @ `c24a2694`; Commit B = `8a86a55b`, single paper file `Manuscript/jrssb_draft/appendix/A3_thm3.tex`).
  - Memo: `Theory_work/Dept/p1b/thm3_cor2/HANDOFF.md`
  - Patches: `Theory_work/Dept/p1b/thm3_cor2/patches/B1_thm3_tails.patch`, `B2_thm3_logodds.patch`, `B3_cor2_markov.patch`.

## Scope (Commit B, ordered)
1. **B3, Cor 2(ii)(b) (`Lean/SmcBvs/Cor2/LemmaR.lean`):** Transfer the loss once via `outerExpLE_comp`, then Markov at `1/2` (`TS.outer_markov`). Restate ONLY the proof body of `CandGaussianResidual.hpm_mpm_of_outerExpLE` (est. −14..−22 lines). Do first.
2. **B2, Thm 3(ii),(iii) (`Lean/SmcBvs/ThmM/{ScoreF1,PartII,PartIII}.lean`):** No re-proof is required (frozen `PartII`/`PartIII` already prove the single log-odds comparison). Perform the optional simplification (remove `lemma_F1_ii` & helpers, unify `log_postModel_le`, use `Dfac_ratio_le` / `Dfac_ratio_ge_lambdaMin`, `Real.isLittleO_log_id_atTop`) only because it is clean and cheap (est. −60..−140 lines).
3. **B1, Thm 3(i) (`Lean/SmcBvs/ThmM/{PostP,PartI}.lean`):** Re-prove `PartI.tendsto_postProb_slice_hellinger_zero` via two conditional tails (`LX.igMeasure_tail`, `LX.cond_theta`), keeping its TYPE UNCHANGED (est. −450..−600 net in `ThmM`: ≈846 gross removable in `PostP`/`PartI`, 270–390 new).
   - **Gated on Manager FEASIBILITY VERDICT (GO/NO-GO).** Do NOT edit `PostP.lean` or `PartI.lean` until Manager confirms GO.

## Contacts
- **Manager:** thread `mcp:launch:a2b1bd3c5f64df3b995318a546e95f39047aed5512c82d19251e8d30900478fe`, env `1fde6176-4453-43b0-82cc-70fda5110037`
- **HQ:** thread `mcp:4f1a2e12-7ac4-4619-9128-1469ea92eb2e`
- **Theory Manager (Pod 3):** thread `mcp:launch:5dbc121f665e7cb72c39a48e09b2c4dd47f4bec1e90e1bfc6edf0b89a7aa718a`, same env
- **Protocol:** `t3_thread_send` (`mode: "queue"`). Rule questions and blockers → HQ copying Manager; paper questions → Theory Manager copying Manager.

## Hard Invariants (The Gate)
1. **Statement & Header Locks (byte-identical):**
   - `Lean/SmcBvs/ThmM/Statement.lean` (identical to `lean-thm3-original`).
   - `SmcBvs.thm_mis` header (`Lean/SmcBvs/ThmM/Proof.lean` lines 34–59, 26 lines, 1586 bytes, sha256 `f327c3b7948092c49ad7a0592cf7accceb54da6a27c53f871ea1b80cc9b11bca`).
   - `Lean/SmcBvs/Cor2/Statement.lean` and the 3 Cor 2 headers (`cor_many_dist`, `cor_many_dist_window`, `cor_many_select` in `Lean/SmcBvs/Cor2/Proof.lean`) byte-identical to `lean-cor2-original`.
   - Re-proved lemmas keep their exact TYPES.
2. **Never delete, move, or re-sign a declaration used anywhere else.**
   - Baseline scan across `origin/main`, `origin/lean/thm4`, `origin/lean/cor3`, `origin/lean/p1b-cor2g`, `origin/lean/p1b-thm12` shows ONLY `origin/lean/cor3` references `SmcBvs.Cor2.NonVacuity`, `SmcBvs.Cor2.Statement`, and `SmcBvs.ThmM.Statement` (none modified here).
3. **Final Gate:** `Lean/scripts/check.sh` FINAL on NOTS, on `lean/p1b-thm3-cor2` merged with the then-current `main`:
   - 0 `sorry` / `admit` / `native_decide` / `axiom` keyword;
   - ALL 18 mains depend only on `[propext, Classical.choice, Quot.sound]`.
   - Push and report branch + SHA + log + `Lean/scripts/lean_length.py` before → after ledger, and STOP (no tags; Manager runs fresh Fable verifier, HQ freezes).
4. **Proof fidelity:** Same proof as the REDUCED paper text (`A3_thm3.tex` Commit B) for each part taken.

## Staffing & Compute Rules
- **At most ~4 concurrent workers** (lowest-priority pod), each in its own worktree (`git checkout lean/p1b-thm3-cor2` / `isolation: "worktree"`); serialise pushes through the Lead.
  - **Opus:** `claudeAgent_claude_third` or `claude-personal`, `claude-opus-5-5`, effort `high`.
  - **Astra:** `codex` / `gpt-6.2-astra`, `reasoningEffort: high`. **Expires ~2026-12-10 06:34 CT**; mandatory flush `06:10–06:25 CT`; zero Codex after.
  - **Banned:** Sol, Claude Work agents (`claudeAgent`). Effort never above `high`.
- **NOTS (IDLE slots only):** Submit 1 job only when ≤2 Lean jobs are running and nobody else is waiting.
  - Submit via `/scratch/fb31/smc_lean/nots_submit.sh`, job name `smclean-p1bt3c2-*`.
  - `source /scratch/fb31/smc_lean/env.sh` (`ELAN_HOME=…/elan2`); offline, abort if Mathlib would rebuild.
  - Stage to node-local `/tmp`, `--mem=64G`, with `trap` cleanup (template: `Lean/scripts/nots/short_stage_job.sh`).
  - Partial clones: `git checkout <sha>` on login node before submitting.
  - NEVER `touch` `/scratch` files; never write to `$HOME`, `~/.ssh`, `~/.codex`, `~/.t3`, `~/.claude*`.
- **Desktop:** SINGLE-FILE checks only via `Lean/scripts/desktop_build.sh lean <file>` with `SMC_DESKTOP_ENABLED=1` (never create the lock by hand; files over ~10 min go to NOTS).
- **Owls:** OFF.
