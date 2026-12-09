# Lean Department, proof-shortening campaign (2026-12-08): rules common to THM1_SHORT, THM2_SHORT, COR2G

Owner orders of 2026-12-08, relayed by HQ (`Theory_work/Dept/short/BRIEF.md`; HQ log 54725340). This file adapts
`Lean/tasks/COMMON.md` (Thm 1/2 work, 2026-12-07) to the campaign. Where the two differ, this file wins for SHORT
work. Handbook: `POLICIES.md`.

## 0. Owner rule: same proof, only shorter (HARD)
- **Assumptions, statements and constants never change.** The six mains keep the signed statements (CP1 d8d681e3
  for Thm 1, 6d60bb7c for Thm 2) byte for byte; `Lean/scripts/statement_guard.sh` enforces this.
- **The shortened proof is the SAME mathematical proof, only shorter.** The Lean follows the handoff note's skeleton
  exactly, with the same main lemmas in the same roles.
- **No alternative Lean route, even a shorter one.**
- **Any Lean-side need to deviate is a STOP:** stop that line of work and report it to the manager with the smallest
  counterexample or the exact obstruction. Never patch, weaken or re-route silently. Each deviation that the manager
  approves goes in `Lean/PAPER_DELTA.md` and `Lean/DECISIONS.md`.

## 1. When work starts
- **No proof work before HQ signs the team's CP-B** and its Lean handoff note (new skeleton, lemmas removed or
  merged, Lean delta list) reaches the manager. The manager then fills `THM1_SHORT/BRIEF.md`,
  `THM2_SHORT/BRIEF.md` or `COR2G/BRIEF.md` from it; the lead starts from that brief.
- Map each delta onto files first with `REUSE_MAP.md` (module graph, lemma inventory, Thm 1/Thm 2 sharing, survival
  guess). Every module the delta touches is checked for its other users (the other theorem, Thm 3–5, Cor 2/2G/3).

## 2. Branches and frozen originals
- Work branches: `lean/thm1-short` (Thm 1 + Cor 2(i)), `lean/thm2-short` (Thm 2 + Cor 1); Cor 2G gets its own branch
  when it arrives. Commit often, push to your branch; never touch `main`.
- **Frozen originals never move:** tags `lean-thm1-original` (92625225), `lean-thm2-original` (cbcc3a41),
  `lean-thm1-v1-presize`. They are the baseline of the guard and of the length ledger.
- A file shared by both theorems (see REUSE_MAP "Sharing") is edited on one branch only, after the manager
  coordinates; the other branch takes the same commit.

## 3. Protocol: CP1 → proof → CP3 → freeze
- **CP1 (quick statement check):** `statement_guard.sh` passes (text mode on the desktop or Owls; full mode in the
  first build), the handoff skeleton is mapped to Lean declarations (one table: paper step → Lean name → file), and the
  manager confirms the map follows the handoff exactly (rule 0). No new statement text is ever introduced.
- **Proof:** write the shortened Lean. Checkpoint builds may use `check.sh --allow-sorry`.
- **CP3:** `statement_guard.sh` + `check.sh` final mode pass on NOTS (`short_check_job.sh`); independent audit by the
  Codex/Neon CP3 auditors (section 5) of (a) statement identity, (b) clean build and axioms, (c) fidelity of the Lean
  proof to the handoff skeleton (same lemmas, same roles). HQ reruns the NOTS check.
- **Final gate (THM1_SHORT / THM2_SHORT):** a FRESH Fable 5.2 verifier, launched by the manager, that has never
  touched the code, must PASS before the freeze (section 5).
- **Freeze:** tags `lean-thm1-short` / `lean-thm2-short` (and `lean-cor2g-…` later) + a `Lean/archive/<name>/`
  snapshot, excluded from the build. Final length: `Lean/scripts/lean_length.py --compare lean-thm2-original`,
  recorded in the task's STATUS and in `BASELINE.md`.

## 4. Hard requirements (unchanged from Thm 1/2)
- No `sorry`, `admit`, `native_decide`, or `axiom` keyword. `#print axioms` of each main = `propext`,
  `Classical.choice`, `Quot.sound`. `check.sh` final mode passes with every main in `MAINS`; **`MAINS` and the check
  logic of `check.sh` never change.**
- `statement_guard.sh` passes (files, main signatures, elaborated statement closure identical to
  `lean-thm2-original`). Its baseline (`tasks/SHORT/guard/`) is never regenerated on a short branch.
- Records: `Lean/STATUS.md`, `Lean/LOG.md`, `Lean/DECISIONS.md`, `Lean/PAPER_DELTA.md` current (a `## SHORT`
  section). Repo is public: no secrets, personal paths, the owner's email, data or PDFs.
- **Length:** every commit message that changes proofs quotes the `lean_length.py` delta for its theorem.

## 5. Staffing
- **Every Claude agent runs on `claudeAgent_claude_third`, effort high at most** (never xhigh/max/ultrathink):
  Opus 5.5 (`claude-opus-5-5`) for architecture and the hard lemmas; Sonnet 5.5 (`claude-sonnet-5-5`) for bulk
  (routine Mathlib plumbing, renames, inlining, deletions, audits).
- **Workers (owner order, 2026-12-08):** very ample Opus, Sonnet and Haiku (`claude-haiku-5-5`, chores: build
  runs, audits, greps) on CT, effort high at most. Size by need, in waves; **no fixed agent cap** (the compute limits
  of section 7 are unchanged). Start with the lead and a few workers on the skeleton; add workers per file of the
  dependency graph once CP1 is through. Settle finished children (`t3_thread_organize`). Two workers never edit the
  same file at once.
- **Swarm control:** a few Neon agents (`antigravity` / `gemini-4-neon`, thought_level high), as few as necessary.
  They assign modules to workers; stop duplicated work; enforce byte-identical statements (`statement_guard.sh`) and
  the same-proof rule (rule 0); run the build queue within the section 7 limits; flag drift to the manager.
- **Final gate (THM1_SHORT, THM2_SHORT):** a FRESH Fable 5.2 verifier (`claude-fable-5-2`) that has never touched the
  code, launched by the manager, on CT (on a Fable usage limit: Claude Work, then Claude Personal; effort high). It
  must PASS before the freeze tags `lean-thm1-short` / `lean-thm2-short`. It checks: the code compiles (its own
  `check.sh` final-mode run); standard axioms only; no extra or hidden assumptions; constants and quantifiers match
  the signed statements; the proof follows the CP-B shortest proof. The usual Codex CP3 auditors still run.
- **CP3 auditors:** Sol (`codex` / `gpt-6.2-sol`, reasoningEffort high), Astra (`codex` /
  `gpt-6.2-astra`, reasoningEffort high), Neon (`antigravity` / `gemini-4-neon`, thought_level high). Their reviews
  are audits; the lead records each finding and its disposition.
- **Usage limits (owner rule):**
  - **Opus, Sonnet and Haiku** that hit a usage limit on CT: report to the manager at once; never switch provider yourself
    (HQ decides).
  - **Fable** (the final-gate verifier, or any other Fable) on a limit: CT → Claude Work (`claudeAgent`) → Claude Personal (`claude-personal`),
    effort high, switched when idle or by handoff, and logged to HQ.

## 6. Chain and reporting
- Manager: SMC - Lean Department v3, thread
  `mcp:launch:a2b1bd3c5f64df3b995318a546e95f39047aed5512c82d19251e8d30900478fe`, environment
  `1fde6176-4453-43b0-82cc-70fda5110037`. Leads report there (`t3_thread_send`, mode queue, ≤ 10 lines): CP1
  ready, midpoint, CP3 result, any STOP. Never message HQ, the owner or the Theory teams directly.

## 7. Compute
**Machine split.** Desktop and Owls: quick iteration (single files, module targets, checkpoint builds). NOTS: full
`check.sh` final runs (CP3 and every claim of a finished proof) and parallel per-module checks.

**NOTS file policy (HQ, 2026-12-09): never bulk-`touch` existing /scratch files** (e.g. to dodge the scratch purge): an HPC-policy violation that can get the account flagged. Unpacking a fresh download with `tar -m` is fine. The toolchain is under `ELAN_HOME=/scratch/fb31/smc_lean/elan2` (`source env.sh`); never reference the old `/scratch/fb31/smc_lean/elan/` path.

### NOTS (full checks): `/scratch/fb31/smc_lean/`
- **Every `sbatch` goes through `/scratch/fb31/smc_lean/nots_submit.sh <job-script> [args]`** (copy of record
  `Lean/scripts/nots_submit.sh`); never call `sbatch` directly. It counts all of fb31's tasks (BQTF included;
  submits only if count + ours ≤ 500) and our Lean jobs (name prefix `smclean-`), and refuses otherwise (exit 1,
  logged in `logs/submit.log`). After a refusal, wait ≥ 5 min before trying again; never loop.
- **The Lean cap lives in ONE place: the config block at the top of `nots_submit.sh`** (now ≤ 4 jobs, ≤ 64 cores,
  commons; owner/HQ 2026-12-08 with BQTF's agreement). **If a BQTF submission is ever blocked by our use, drop back
  to 2 jobs / 32 cores at once** (edit those two lines on NOTS and in the repo copy) and tell the manager, who tells HQ.
- Same rules as before: Slurm only, `commons`; never compile on a login node (login use: git, light file
  operations, `nots_submit.sh`); one ssh connection at a time; poll at most every 5 min, one `squeue` call. No writes
  to `$HOME`, `~/.ssh`, `~/.codex`, `~/.t3`, `~/.claude*`. BQTF's jobs (`t5*`) and directories are off limits.
- Layout: `env.sh` (source it), `elan/`, `cache/`, `packages/` (shared Mathlib, read-only: never `cache get`, never
  rebuild), `thm1/`, `thm2/` (frozen-era checkouts, keep), `t1short/`, `t2short/` (short-branch checkouts,
  `.lake/packages` → `/scratch/fb31/smc_lean/packages`), `logs/`, `nots_submit.sh`, `short_check_job.sh`.
- Full check: `nots_submit.sh short_check_job.sh <t1short|t2short> <sha>` (copy of record
  `Lean/scripts/nots/short_check_job.sh`; 16 cores, `--time 08:00:00`). It never fetches: on the login node
  `git -C <checkout> fetch` + `checkout <sha>` first. It aborts if a Mathlib olean is missing or Mathlib would
  rebuild, then runs `statement_guard.sh` and `check.sh` (final). Log: `logs/<checkout>-<jobid>.out`, last lines
  `SUMMARY … guard=… check=…`. Warm runs ~1.5–2 h at 16 cores; a cold build 3.5–4.5 h.
- Per-module parallel checks (optional, not scripted yet): one extra checkout per extra job (two jobs never build in
  the same `.lake`), each job a `lake build <module targets>` with a `smclean-` job name, submitted through
  `nots_submit.sh`; the result always ends with one full `short_check_job.sh`.

### Owls (quick iteration): `~/Bayesian-Variable-Selection/_local/lean/`
- **DISABLED (HQ order, 2026-12-08):** no SMC Lean work on Owls (a board hold there kills every `lake`/`lean`
  process; never touch it or any BNP file). `owls_build.sh` refuses to start unless `SMC_OWLS_ENABLED=1`, to be
  set only after HQ lifts the hold.
- Owls is fragile (80 CPUs, 92 GB RAM, 3 GB swap; a memory crash takes it down). **Every SMC Lean build on Owls goes
  through `Lean/scripts/owls_build.sh`**, never a bare `lake build`: fixed CPUs 70-79 (10 in total for all SMC Lean
  work) + nice; systemd scope `MemoryMax=40G`, no swap; one build at a time across every team (flock queue on
  `_local/lean/owls_build.lock`); start only with MemAvailable ≥ 30 GB; watchdog pace-down < 25 GB and kill < 15 GB
  or new swap use, with a "TELL HQ" line (the lead forwards it to the manager at once).
- Layout: `packages/` (shared Mathlib, read-only), `t1short/`, `t2short/` checkouts, `logs/`. Never touch `~/lean`
  (BNP Lean), `~/.ssh`, `~/.codex`, `~/.t3`, `~/.claude*`.
- Single-file checks on Owls also go through the queue: `flock
  ~/Bayesian-Variable-Selection/_local/lean/owls_build.lock nice -n 10 taskset -c 70-79 lake env lean F.lean`.

**STANDING RULE (HQ + BQTF HQ, 2026-12-09): desktop Lean builds are SUSPENDED.** No SMC Lean build or single-file check (`desktop_build.sh`, `lake build`, `lake env lean`) restarts on the desktop without HQ's prior OK, requested through the Lean manager. Owls is off too. All compilation runs on NOTS via `nots_submit.sh` (the lead batches it; `Lean/scripts/nots/elab_batch_job.sh`).

### Desktop (quick iteration): DESKTOP-955G53S, 8 logical CPUs, 32 GB
- **SUSPENDED (HQ order, 2026-12-08 night):** `desktop_build.sh` refuses to start unless `SMC_DESKTOP_ENABLED=1`,
  to be set only when HQ allows desktop builds again.
- The desktop runs T3 and every agent thread: a crash stops the company. **Every SMC Lean build or single-file
  check on the desktop goes through `Lean/scripts/desktop_build.sh`** (Git Bash): `build <targets>`, `lean <file>`,
  `guard`, `check`. It takes the shared lock `C:/Users/felip/BVS-wt/.lean-desktop-lock` (one build at a time for
  every SMC agent), runs at Low priority on CPUs 0-5 (affinity 0x3F, set at creation), starts only with ≥ 8 GB free
  RAM (waits), kills our process tree if free RAM < 4 GB ("TELL HQ" line), and never builds or downloads Mathlib.
- A desktop checkout links a Mathlib cache read-only, e.g. `cmd //c "mklink /J Lean\.lake\packages
  C:\Users\felip\BVS-wt\LEAN\Lean\.lake\packages"` (same toolchain and Mathlib rev). Prefer module targets; a full
  `check` only when the manager allows it.
