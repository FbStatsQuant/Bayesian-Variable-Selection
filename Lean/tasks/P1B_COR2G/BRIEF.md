# Phase 1B Pod Brief: Corollary 2G Part I (`lean/p1b-cor2g`)

## Pod Identity & Lineage
- **Branch:** `lean/p1b-cor2g` (work and push ONLY on `lean/p1b-cor2g`; never touch `main`, never create or move tags, never edit other branches).
- **Base commit:** `051224fe9830b27ac6b982c2cbde5cd2e9d45d6c` (`main`, containing 17 verified mains including shortened Thm 1/2 and original Cor 2G).
- **Frozen statement baseline:** tag `lean-cor2g-original` (`b15a0370095c0245cb7432db1897044e4a9194ba` / `5fcdf3d9`).
- **Theory Pod 1 handoff (`theory/p1b-cor2g` @ `a036c905` / `cc28548e` / `9e4d55de`, under `Theory_work/Dept/p1b/cor2g/`):**
  - `HANDOFF.md` (memo, Track T early release)
  - `LEAN_SKETCH_PART1.md` **v5 (`17d0720a`)** — frozen interface (resolves B1–B4, N1–N3, and v4 findings)
  - `LEAN_MAP.md`
  - `REVIEW_LEAN_SKETCH_V3.md` and `REVIEW_LEAN_SKETCH_V5.md` (`9e4d55de`, non-author Astra re-check: **READY-WITH-NOTES**)
  - Paper commits: `b38933d3` + `dec0a492` (P1–P6, zero-Lean) and `d4a8c039` (R1–R3, Part I route rewrite; tightening commit 3 will not touch statements/displays)

## Contacts
- **Lean Dept Manager:** thread `mcp:launch:a2b1bd3c5f64df3b995318a546e95f39047aed5512c82d19251e8d30900478fe`, env `1fde6176-4453-43b0-82cc-70fda5110037`
- **HQ:** thread `mcp:4f1a2e12-7ac4-4619-9128-1469ea92eb2e`
- **Theory Manager (Pod 1):** thread `mcp:launch:5dbc121f665e7cb72c39a48e09b2c4dd47f4bec1e90e1bfc6edf0b89a7aa718a`, env `1fde6176-4453-43b0-82cc-70fda5110037`
- **Protocol:** `t3_thread_send` (`mode: "queue"`). Blockers and rule questions go to HQ copying the Lean Manager; reduced-paper proof questions go to the Theory Manager copying the Lean Manager.

## Scope & Goal
- Rewrite **Cor 2G Part I** (`Lean/SmcBvs/Cor2G/Part1/**` and its direct helpers) to follow Theory Pod 1's reduced Part I route (R1–R3).
- **Target reduction:** approximately **−1,200 to −1,900 net code lines** out of Cor 2G's ~14.8k raw / 12,558 code lines in `Part1/`.
- **Out of scope:** Part II (`Lean/SmcBvs/Cor2G/Part2/**`, Lean keeps its own constants) and the remarks.
- **Internal `K_ε` change (memo §3):** One common witness `K_ε = 2^s(1 + Θ_ε C_q + Θ_ε) + Θ_ε C_q` independent of `c_w`; arities of `ThetaEps` / `Keps` change to take `κbar` (through `ρ_w`) and `cψ` (and `C_q` takes `s`); `Bridge.lean` binds both before `K_ε` and binds `c_w` after `K_ε`.
- **Fixed `main` `Bridge.lean` & shared-core rules (`1e29223c` merged):** Fixed `main` (`1e29223c`, 18 MAINS incl. Thm 3; restores `wzs_eq` and `lem_IGint_lintegral`) adds `import SmcBvs.Scale.Hellinger` to `Lean/SmcBvs/Cor2G/Part1/Bridge.lean`. **Keep `import SmcBvs.Scale.Hellinger`** whenever editing `Bridge.lean`, and keep every shared core declaration used by other results (`Theory_work/Dept/p1b/thm12/LEAN_DELTA_INV.md` (A) on `theory/p1b-thm12-core`, including `TS.chi_trunc`).

## Hard Invariants (The Gate)
1. **Statement lock:** The 8 Cor 2G mains (`SmcBvs.cor2g_part1_dist`, `cor2g_part1_select`, `cor2g_part2_dist_{fg0,fgh,fj}`, `cor2g_part2_select_{fg0,fgh,fj}`) stay **BYTE-IDENTICAL** to `lean-cor2g-original` (`b15a0370`), including `Cor2G/Statement.lean` (blob `ec25595fce70dc5b695651ae826190a602bf1f3e`), `Cor2G/Proof.lean` (blob `4e0aec1b620f6a9dc11d3eaddddae00eed43a2c9`), and everything they unfold to. If a reduction would require touching them, STOP and ask HQ.
2. **Untouched mains:** The 10 other mains (Thm 1/2 shortened, Thm 3, Cor 1, Cor 2) live outside `Cor2G/` and must NOT be modified.
3. **Final gate:** `Lean/scripts/check.sh` in FINAL mode on NOTS passes with:
   - `0` occurrences of `sorry`, `admit`, `native_decide`, or `axiom`;
   - all 18 mains depending ONLY on `[propext, Classical.choice, Quot.sound]`.
   Then push `lean/p1b-cor2g`, report branch + SHA + log + line ledger (`Lean/scripts/lean_length.py`), and STOP (no tags; Manager launches fresh Fable verifier; HQ freezes).
4. **Proof fidelity:** Follow Pod 1's R1–R3 route verbatim, with each Lean lemma serving the role given by the reduced paper text.

## Staffing & Compute Rules
- **Workers:** Spawned in isolated worktrees (`isolation: "worktree"`), pushes serialized through the pod lead.
  - **Opus:** `claude-personal` / `claude-opus-5-5` (or `claudeAgent_claude_third`), `effort: "high"` at most.
  - **Astra:** `codex` / `gpt-6.2-astra`, `reasoningEffort: "high"`. **EXPIRES ~2026-12-10 06:34 CT — mandatory commit/push flush 06:10–06:25 CT; zero Codex after that.** On any Codex usage limit before ~16:25 CT, hold cleanly with zero retries and ping HQ.
  - **Banned:** Sol, Claude Work (`claudeAgent`). Effort NEVER above `high`.
- **NOTS (`/scratch/fb31/smc_lean/`):**
  - Phase 1B slot: `≤ 1` job normally (2nd only if `≤ 2` Lean jobs running at submission and no original-formalisation team waiting).
  - Submit ONLY via `nots_submit.sh`, job name `smclean-p1bc2g-*` (pod lead submits).
  - `source /scratch/fb31/smc_lean/env.sh` (`ELAN_HOME=.../elan2`); offline, abort if Mathlib would rebuild.
  - Stage to node-local `/tmp` with `--mem=64G` and `trap` cleanup (template: `/scratch/fb31/smc_lean/short_stage_job.sh`).
  - Partial clones on NOTS: run `git checkout` of target commit on login node BEFORE submitting so all file contents are fetched.
  - NEVER `touch` `/scratch` files; never write to `$HOME` / `~/.ssh` / `~/.codex` / `~/.t3` / `~/.claude*`; never touch other jobs.
- **Desktop:** SINGLE-FILE checks ONLY via `Lean/scripts/desktop_build.sh lean <file>` with `SMC_DESKTOP_ENABLED=1` (never create `.lean-desktop-lock` by hand; never run bare `lean` or `lake`; files over ~10 min go to NOTS). **UNBLOCKED** (`1e29223c` merged).
- **Owls:** OFF (BNP hold).
