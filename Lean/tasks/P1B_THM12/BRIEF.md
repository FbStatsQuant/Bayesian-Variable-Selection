# Phase 1B Pod Brief: Theorems 1 & 2 and Shared Core (`lean/p1b-thm12`)

## Pod Identity & Lineage
- **Branch:** `lean/p1b-thm12` (work and push ONLY on `lean/p1b-thm12`; never touch `main`, never create/move tags, never edit other branches).
- **Base commit & `main` merge:** Started from `6207473ad5843e346ccac9a64af273a0cfd84e3b`; merged `origin/main` @ `1e29223c9` (18 verified mains: `main` repair + Thm 3 `SmcBvs/ThmM/`, merge commit `de61d8ae8`). `ThmM` is a **live consumer** (protected in `LEAN_DELTA_INV.md` v2 (A)).
- **Frozen statement baseline:**
  - `Lean/SmcBvs/ThmS/Statement.lean` (sha256 `e07496dfa11feae94e25b66ddfce1875fdb7fbc42264a1ec0d60ff5709976fee`, matching `lean-thm2-short`) and `Lean/SmcBvs/ThmD/Statement.lean` (sha256 `dc0ee0c8119205e930ccd373999c48cf5d25e447815031ab123399452005cb45`).
  - `Lean/tasks/SHORT/guard/headers.txt` (`thm_th_dist`, `thm_th_dist_window`, `thm_th_dist_density`, `thm_th_dist_window_density`, `thm_th_select`, `cor_fixed_effects`).
- **Theory Pod 2 R2 hand-off (`theory/p1b-thm12-core` @ `1e56f9ba`):**
  - `Theory_work/Dept/p1b/thm12/W_C2A.md` (§2 old→new step map, §3 labels & consumers, §5 constants & thresholds, §6 module-by-module Lean note)
  - `Manuscript/jrssb_draft/appendix/A0r_frame.tex` (§A.1.6, Lemmas `A0r:joint`, `A0r:comp`(a)–(e), `A0r:noise`, `A0r:test`(a)–(c))
  - `Manuscript/jrssb_draft/appendix/A2_thm2.tex` (Parts B–D)
  - `Theory_work/Dept/p1b/thm12/LEAN_MAP.md`, `USAGE_MAP_NOW.md`, `LEAN_DELTA_INV.md` v2 (`702a60ae1`, binding HQ keep/delete audit: **A = 60 kept decls / 556 code lines**, **B = 275 deletable decls / 5,833 code lines** in 24 leaves-first waves after R1/R2/R3, **C = 24 signed decls/headers**), `REVIEW_R0R2.md`, `REVIEW_C2A.md`.
- **Theory Pod 2 R1 hand-off (`theory/p1b-thm12-core` @ `28311bf8`):**
  - `Theory_work/Dept/p1b/thm12/W_C2B.md` (§§3–6; commit 2b `faa5fbc0` + layout fix `28311bf8`), `Manuscript/jrssb_draft/appendix/A1_thm1.tex`, `draft/CSTAR.md`, `REVIEW_C2B.md`.
  - **Shared with R2 & downstream (`SmcBvs/Frame/*`):** ALL `Frame/{Comp,Noise,Test,Qlaw,TestDraw}.lean` modules MUST remain strictly free of `SmcBvs.ThmS.*` imports (shared with R1 and potentially Cor 3 / Thm 4 later). Items 1 (`gamma_lower`), 2 (`evidence_lower` = `A0r:test`(a)), and 4 (`NoiseEvent` = `A0r:noise`, at level `2t` for R1 and `log n` for R2) are built ONCE in `SmcBvs/Frame/`.
  - **R1 sibling policy:** Do NOT delete, move, or re-sign `lemmaX` (`Dist/LemmaX.lean`) or `dist1_good` (`Dist/Dist1.lean`); add siblings (`lemmaX_tests`, `dist1_good_tests`) and switch `ThmD/Proof.lean` (`thm_th_dist_window` body only). Use clean `C_X°(A)` (no `L`, `C⋆ ≥ 1`, `M_0⋆ ≥ 16`, `C_1 = 33/C_⋆²`) and derive `n_0` from `eq:B-aux-nX` at `C_w`.
  - **Pre-R3 constraint:** Keep `(C)`, `(ND)`, `(W)` proved in `Design/` until R3 (`commit 2c`) is relayed.
- **Execution order:** **R2 first** (report as soon as R2 passes), with **R1 Waves A–B running in parallel on disjoint files** (`Frame/{Qlaw,TestDraw}`, `Dist/Tests/*`, `Dist/Dist1Tests`, `ThmD/Proof`). Merge `origin/main` (Thm 3 `SmcBvs/ThmM/`) when the Manager signals, before the first full build. Post-R1/R2/R3 deletions follow `LEAN_DELTA_INV.md` v2 once R1, R2, and R3 are complete.

## Contacts
- **Manager:** thread `mcp:launch:a2b1bd3c5f64df3b995318a546e95f39047aed5512c82d19251e8d30900478fe`, env `1fde6176-4453-43b0-82cc-70fda5110037`
- **HQ:** thread `mcp:4f1a2e12-7ac4-4619-9128-1469ea92eb2e`
- **Theory Manager (Pod 2):** thread `mcp:launch:5dbc121f665e7cb72c39a48e09b2c4dd47f4bec1e90e1bfc6edf0b89a7aa718a`, env `1fde6176-4453-43b0-82cc-70fda5110037`
- **Protocol:** `t3_thread_send` (`mode: "queue"`). Rule questions/blockers → HQ copying Manager; paper questions → Theory Manager copying Manager.

## Hard Invariants (The Gate)
1. **Statement lock:**
   - `ThmS/Statement.lean`, `ThmD/Statement.lean`, build pins, and all 6 main declaration headers (`thm_th_dist*`, `thm_th_select`, `cor_fixed_effects`) stay **byte-identical** to `lean-thm2-short`. Only `thm_th_select`'s proof body changes (local `hFD` witness + `expectation_bound` call).
   - Public constants `j0sel`, `Cstar`, `c0sel`, `Csel`, `Cq`, `nWindow` retained untouched.
   - `C_E` gains `e^{3 h̄}` with `h̄ = 3(2κ̄+1)(1+8/c_ψ)` (HQ-approved).
2. **Keep live consumers (never delete, move, or re-sign):**
   - `Design/LDes.lean`: `wzs_eq`
   - `Posterior/Conjugacy.lean`: `lem_IGint_lintegral`
   - `Hellinger/Reduction.lean`: `phi_nonneg`
   - `Posterior/ClosedForm.lean`: `likG_nonneg`
   - `Scale/Hellinger.lean`: `dH_affine` (and module `Scale.Hellinger`)
   - `Dist/LemmaX/CondLaw.lean`: `LX.slabG_mul_likG_eq`
   - `ThmS/FD/Chi.lean`: **`TS.chi_trunc`** — keep `ThmS/FD/Chi.lean` untouched!
   - `Prior/Lemmas.lean`: keep all declarations (including `lem_prior_c_tail`, `lem_prior_d`, `wPrior_ge`, `lem_prior_a_sum`, `lem_prior_a_WK`).
   - `git fetch origin` and grep CURRENT tips of `origin/main` AND ALL open `lean/*` branches (`origin/lean/cor3`, `origin/lean/thm4`, `origin/lean/p1b-cor2g`) right before the Wave 2 6-file FD deletion commit AND right before every post-R1/R2/R3 deletion wave.
3. **Final gate:** `Lean/scripts/check.sh` in FINAL mode on NOTS on `lean/p1b-thm12` merged with current `main`: 0 `sorry`/`admit`/`native_decide`/`axiom`, all mains (17 now, 18 with Thm 3) on `[propext, Classical.choice, Quot.sound]`, `statement_guard.sh` guards 2 and 3 PASS.
4. **Proof fidelity:** Follow Pod 2's R0/R2 route faithfully.

## Staffing & Compute Rules
- **Workers:** Isolated worktrees (`isolation: "worktree"`), pushes serialized through Lead.
  - Opus: `claudeAgent_claude_third` or `claude-personal`, `claude-opus-5-5`, `effort: "high"`.
  - Astra: `codex` / `gpt-6.2-astra`, `reasoningEffort: "high"`. **EXPIRES ~2026-12-10 06:34 CT** — flush/push 06:10–06:25 CT; zero Codex after that. If a usage limit hits, hold cleanly (zero retries) and ping HQ.
  - Banned: Sol, Claude Work (`claudeAgent`). Effort never above `high`.
- **Desktop:** Single-file checks ONLY via `SMC_DESKTOP_ENABLED=1 Lean/scripts/desktop_build.sh lean <file>`. Never bare `lean`/`lake`; never manual lock.
- **NOTS:** IDLE slots ONLY (`≤ 2` Lean jobs running, nobody waiting; at most 1 job `smclean-p1bt12-*`; submit via `/scratch/fb31/smc_lean/nots_submit.sh`; `source /scratch/fb31/smc_lean/env.sh`; staged `/tmp`, `--mem=64G`, `trap` cleanup; `git checkout <sha>` on login node first; NEVER `touch` `/scratch` or write `$HOME`).
- **Owls:** OFF.
