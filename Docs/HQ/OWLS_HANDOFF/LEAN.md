# Lean Department handoff to Owls (2026-12-11)

## (a) Role and standing rules
The Lean manager orchestrates and does not write proofs. The owner's plan is: Phase 1A formalise all 10 results, Phase 1B trim the Lean with the paper, Phase 2 JRSS-B polish. **1A and 1B are complete** on main (tags: `lean-thm{1,2}-short2`, `lean-cor2g-short`, `lean-thm3-short`/`lean-cor2-short`, `lean-cor3-original`, `lean-thm4-original`, `lean-thm5-original`). There are 50 mains in `Lean/scripts/check.sh`.

**Merge gate for any Lean change:**
1. A cold `check.sh` FINAL plus `statement_guard.sh` on the branch merged with current main: 0 sorry/admit/native_decide/axiom, and all mains on `[propext, Classical.choice, Quot.sound]`.
2. `Lean/scripts/statement_diff_scan.py origin/main HEAD` must be clean. It scans CHANGED statements, not just deleted names: on 12-09 a re-signed `design_step` broke frozen Cor 3.
3. A fresh NON-AUTHOR Fable verifier (Claude Personal, effort high). It runs its own cold build and an elaborated statement-closure dump of all 50 mains against main, selected by defining module.
4. HQ tags and merges.

When several candidates are pending, only the first merge is covered by its own FINAL; every later one needs a new merged-tree check. Never delete, move or re-sign a declaration that another result uses.

**Staffing:** Fable leads plan; Opus 5.5 / Sonnet on Claude Personal do the work. Effort ≤ high. No Codex/Astra (out until 12-16), no Claude Work. A Neon seat counts only if the run's `executedModel` is Neon; otherwise switch it to Opus CP.

**Theory loop:** when a result freezes, send the Theory manager the hand-off (tag, modules, lock list, live consumers).

**NOTS:** `/scratch/fb31/smc_lean`, `source env.sh` (`ELAN_HOME=…/elan2`; never the old `elan/`, which the age purge deleted). Submit only through `nots_submit.sh`, which enforces a cap of **4 jobs / 64 cores**, auto-excludes the slow nodes `bc12u33n[1-4]` (jobs named `*-clean*` are exempt so they can pin there), and BQTF has priority. Stage builds to node-local /tmp with `trap 'exit 143' TERM INT` plus an EXIT cleanup; `short_stage_job.sh` keeps `guard_build.log`. Never `touch` /scratch files, never write to $HOME, never touch the t5* jobs. Before a merged-tree check, fetch origin main in the NOTS checkout, or the base guard compares against a stale main and gives a false FAIL.

## (b) Open work / queue (all on HOLD until HQ schedules it)
- **Phase 2 Lean:**
  - 11 files still carry `set_option maxHeartbeats`;
  - optional ThmM B2 log-odds simplification; a WIP exists, see (c);
  - the Thm 5 "proved differently" routes (PD-T5-5…12) as paper-alignment candidates;
  - Thm 4 NonVacuity strengthening (Sc = Ω is trivial for Part 4).
- **Next doc pass:** the list in `Lean/tasks/TRIM/STATUS.md`, plus the STATUS whole-library totals, which are 2 raw / 1 code line too high (not committed).

## (c) Only on this PC, now pushed
The desktop-only Lean branches (worker and candidate branches, mostly already integrated) are pushed as `archive/desktop-1211/*`. HQ removed the swept-in `hq/owner-log` from origin; it must never be pushed. Two uncommitted Lean worktrees were committed as WIP and pushed:
- `archive/desktop-1211/t3/thm3-logodds-simplification-wip` (ThmM PartII/PartIII/ScoreF1; not compiled);
- `archive/desktop-1211/work/del-a-wip` (a script edit).

Not Lean: the uncommitted edits in 19 desktop worktrees (old Theory_work/INFRA, `BVS-wt/W3-P6`, `BVS-wt/W3-DIST-ro` with 492 files) are captured as diffs plus untracked tars in `~/SMC-owls/_local/private/pc955_uncommitted/` on Owls (HQ, 12-11). No other build cache on this PC matters.

## (d) Running
No Lean children or workers are running, and no smclean NOTS jobs. A detached `rm -rf /scratch/fb31/smc_lean/verify_thm3` (an old verifier checkout) may still be finishing on the NOTS login node.

## (e) Startup checklist on Owls (where builds run, and how)
1. `cd ~/SMC-owls && git pull`. Check that `pgrep -fa hold_lean` is empty (BNP's lean-killer hold under `~/bnp_tmp/hq/t3vacuum`; never edit it). Toolchain: `lean-toolchain` = `leanprover/lean4:v4.35.0-rc2` via `~/.elan` (login shell).
2. **Bootstrap Mathlib (no rebuild, no download):** `~/SMC-owls/Lean` has no `.lake`. Owls already holds a BUILT package set at `~/SMC-owls/_local/lean/packages/`, whose mathlib is at `065356127b1d`, exactly the rev main's `lake-manifest.json` pins, with `Mathlib.olean` present. Run:
   `mkdir -p ~/SMC-owls/Lean/.lake && ln -sfn ~/SMC-owls/_local/lean/packages ~/SMC-owls/Lean/.lake/packages`
   The symlink avoids a 9 GB copy. If lake rejects it, use `cp -a` instead (that keeps the two areas independent). Then check, inside the limits of step 3: `cd ~/SMC-owls/Lean && lake build Mathlib --no-build` must pass with nothing to build.
   Fallbacks: `lake exe cache get` (network), or `scp nots:/scratch/fb31/smc_lean/owls_seed_build.tgz` (49 MB seed of a built SmcBvs tree).
3. **Builds on Owls run only through** `SMC_OWLS_ENABLED=1 Lean/scripts/owls_build.sh [--guard-only|--check-only] [--allow-sorry]`. It enforces the limits: 10 fixed CPUs (`taskset 70-79`, nice 10), `systemd-run --user --scope -p MemoryMax=40G -p MemorySwapMax=0`, one SMC build at a time (flock), a memory watchdog that kills our build below 15 GB free, and an offline guard against any Mathlib rebuild.
   Its default area is `OWLS_LEAN=~/SMC-owls/_local/lean` (logs there). Run it from `~/SMC-owls`.
   A cold SmcBvs build is 187 modules: about 8 min on 16 NOTS cores, expect about 15–25 min on 10.
4. **Gate FINALs** still run cold on NOTS via `ssh nots` (direct from Owls), with `nots_submit.sh` and the 4-job cap. Owls is for iteration.
5. Read: this file, `Lean/tasks/TRIM/STATUS.md`, `Theory_work/Wave3/HQ_DECISIONS.md` (latest), and the `Lean/CP1_*.md` maps.

**HQ note (12-11):** on Owls the Lean thread works in its own T3 worktree, not in `~/SMC-owls`. In the bootstrap step, use `<your worktree>/Lean/.lake`, not `~/SMC-owls/Lean/.lake`.
