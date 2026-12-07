# Lean Department, 2026-12-07: rules common to both tasks (THM1_SIZE, THM2)

Owner orders of 2026-12-07, relayed by HQ (`Theory_work/Wave3/HQ_DECISIONS.md`, 2026-12-07). Handbook: `POLICIES.md`.

## Chain and reporting
- Manager: SMC - Lean Department v3, thread `mcp:launch:a2b1bd3c5f64df3b995318a546e95f39047aed5512c82d19251e8d30900478fe`,
  environment `1fde6176-4453-43b0-82cc-70fda5110037`. Leads report there (`t3_thread_send`, mode queue, ≤ 10 lines):
  CP1 ready, midpoint, CP3 result, any STOP. Never message HQ or the owner directly.
- **STOP rule:** if formalising exposes a gap, a false step or a needed change in the human proof or the signed
  statement, stop that line of work and report it to the manager with the smallest counterexample. Never patch or
  weaken the statement silently. Every deviation goes in `Lean/PAPER_DELTA.md` and `Lean/DECISIONS.md`.

## Hard requirements (both theorems)
- No `sorry`, `admit`, `native_decide`, or `axiom` keyword. The model assumptions are explicit hypotheses or structure
  fields. `#print axioms` on each main theorem shows only `propext`, `Classical.choice`, `Quot.sound`.
- `Lean/scripts/check.sh` passes in final mode, with every main theorem in `MAINS`.
- CP1: Lean statement compiling (proof may be `sorry`), a line-by-line map to the signed text (`Lean/CP1.md` style), an
  independent fidelity read, and a proof plan. HQ signs CP1 under the owner's delegation. Scaffolding may run in
  parallel, but nothing counts until CP1 is signed.
- CP3: independent reviewers check that the statement matches the signed text and that the build is clean; then HQ
  reruns `check.sh` on NOTS. Then freeze (tag + `Lean/archive/<name>/` snapshot, excluded from the build).
- Records: `Lean/STATUS.md`, `Lean/LOG.md`, `Lean/DECISIONS.md`, `Lean/PAPER_DELTA.md` current. Commit often; push to
  your branch. Repo is public: no secrets, personal paths, the owner's email, data or PDFs.

## Staffing (owner: "use them however works best")
- Claude Personal only for Claude agents (`providerInstanceId: claude-personal`): Opus, Sonnet, Haiku; Fable 5.2 for
  hard lemmas if useful. **Effort high at most** for every agent (never xhigh/max/ultrathink).
- Suggested: one agent per lemma or file of the dependency graph; Sonnet for routine Mathlib plumbing; Haiku for build
  runs and sorry/axiom audits.
- External seats (whole department: 2 Sol, 1 Astra, 2 Neon), split below per task. Sol = `codex`/`gpt-6.2-sol`,
  `reasoningEffort: high`; Astra = `codex`/`gpt-6.2-astra`, `reasoningEffort: high`; Neon = `antigravity`/
  `gemini-4-neon`, `thought_level: high`.
- Concurrency: **at most about 15 agents in the department at once** (THM2 ≤ 9 incl. its lead, THM1_SIZE ≤ 6 incl. its
  lead). Ramp up; no swarming bursts. Settle finished children (`t3_thread_organize`, settle).
- Two workers editing the same file at once is forbidden; give each worker its own files.

## Compute: NOTS (owner's direct order; replaces Owls). BQTF has priority on NOTS: small, polite footprint.
- **Builds and `check.sh` run only as Slurm jobs** on the `commons` partition. Never compile on a login node; login use
  is git, light file operations and the one-time Mathlib cache download.
- **Department cap: at most 2 concurrent jobs and 32 cores in total.** Split: THM2 one job ≤ 16 cores, THM1_SIZE one
  job ≤ 16 cores. Jobs ≤ ~2 h.
- **Workspace `/scratch/fb31/smc_lean/` only.** Layout: `elan/` (`ELAN_HOME`, toolchain v4.35.0-rc2), `cache/`
  (`XDG_CACHE_HOME`, Mathlib cache), `packages/` (one shared Mathlib checkout + oleans for rev 065356127b1d),
  `thm1/` and `thm2/` (one git checkout per branch, each with `.lake/packages` → `../packages` symlink). Never install
  into `~/.elan` or clutter `$HOME`.
- **Setup is done once, by THM1_SIZE** (its first job), which writes `/scratch/fb31/smc_lean/READY` when the toolchain
  and the shared packages work. THM2 does not build on NOTS before `READY` exists.
- SSH: the existing multiplexed `ssh nots` only; no parallel login bursts; poll at most every 5 minutes, one
  `squeue` call for all jobs. No writes under `~/.ssh`, never `accept-new`.
- **Off limits:** `~/.codex`, `~/.t3`, `~/.claude*` session stores on the clusters; the BNP Lean repo; BQTF's
  directories and jobs; the SMC_BVS_v3 deploy folder; `/projects/ml75`; anyone else's files.
- **Desktop:** its cores are busy with BQTF. No full builds on the desktop. Single-file checks (`lake env lean F.lean`)
  are allowed, one at a time in the whole department: take the lock `mkdir C:/Users/felip/BVS-wt/.lean-desktop-lock`
  (wait if it exists), remove it when done. PATH: `export PATH="$HOME/.elan/bin:$PATH"` (Git Bash). A new desktop
  worktree can copy `.lake/` from `C:\Users\felip\BVS-wt\LEAN\Lean\.lake` (Mathlib + Thm 1 build) instead of
  downloading.
- Scratch is purged after 14 days idle. When done: delete build artefacts not needed and report the scratch path.
