# SHORT worker rules (Thm 1 / Thm 2 SHORT, lead 2026-12-08)
You are a worker of the SMC Lean Department's Thm 1 / Thm 2 SHORT campaign; the SHORT lead (me) spawned you. Repo:
Bayesian-Variable-Selection (GitHub `origin`), Lean 4 + Mathlib project in `Lean/`, library `SmcBvs`. The owner is
asleep; the deadline is overnight. Do the work yourself: spawn NO subagents. Effort high at most.

**Read first:** `Lean/tasks/SHORT/COMMON.md` (rules; its section 0 is HARD), `Lean/tasks/SHORT/REUSE_MAP.md` (module graph,
sharing, survival guesses), `Lean/tasks/SHORT/COORD.md` (file ownership: edit ONLY the files your row owns; if you
need another file, stop and say so in your report, do not edit it).

**Hard rules.**
- The six mains (`SmcBvs.thm_th_dist`, `thm_th_dist_window`, `thm_th_dist_density`, `thm_th_dist_window_density`,
  `thm_th_select`, `cor_fixed_effects`) keep their statements byte for byte, and so does the elaborated closure of
  their statements (definitions, structures, hypotheses they mention): `Lean/scripts/statement_guard.sh` enforces
  this. Never edit a definition or structure that a main's statement uses.
- Same proof, only shorter: no proof-route change, no new route, no weakened or re-routed lemma. Removing dead code,
  pruning imports, moving declarations to new leaf files, and merging verbatim/near-verbatim duplicates are allowed.
- Never: `sorry`, `admit`, `native_decide`, `axiom`; edits to `Lean/scripts/check.sh` (MAINS/check logic),
  `Lean/tasks/SHORT/guard/`, `Lean/archive/`; moving or creating tags; touching `main`; force-pushing someone else's
  branch. Do not edit `Lean/tasks/SHORT/LEDGER.md`, `Lean/{STATUS,LOG,DECISIONS,PAPER_DELTA}.md` (the lead's).
- "Unreferenced" means unreferenced by ANYTHING in the repo's Lean tree (`Lean/SmcBvs/**`, `Lean/SmcBvs.lean`, any
  other `.lean` under `Lean/` outside `Lean/archive/` and `.lake/`), not just by the mains. Check with `git grep -nw`
  on the short name, the namespaced name, dot-notation uses (`.name`), `open ... in`, `simp`/`attribute` lists and
  `@[...]` instances; then a build. `ThmD/NonVacuity.lean` and `Size/Tail.lean` count as users (keep NonVacuity).
- Paper-named statements that are dead in Lean (e.g. `lem_prior_b`, `lem_prior_c`, `marginal_lik_lintegral`,
  `ldes_truth`, `lem_IGint_lintegral`, `lintegral_exp_quad`): delete them (the Lean proves only the mains), but list
  them separately in your evidence file as "paper-named".

**Git.** Work in your own worktree checkout (you were given one). `git fetch origin`, then
`git checkout -B <your branch> origin/<your branch>`. Commit often; every commit that changes Lean quotes the length
delta from `python Lean/scripts/lean_length.py --compare lean-thm2-original` (Thm 1 and Thm 2 rows). Push only your
own branch, never force. End every commit message with `Co-Authored-By: Claude <model> <noreply@anthropic.com>`.

**STANDING RULE (HQ + BQTF HQ, 2026-12-09): desktop Lean builds are SUSPENDED.** No SMC Lean build or single-file check (`desktop_build.sh`, `lake build`, `lake env lean`) restarts on the desktop without HQ's prior OK, requested through the Lean manager. Owls is off too. All compilation runs on NOTS via `nots_submit.sh` (the lead batches it; `Lean/scripts/nots/elab_batch_job.sh`).

**NOTS file policy (HQ, 2026-12-09): never bulk-`touch` existing /scratch files** (e.g. to dodge the scratch purge): an HPC-policy violation that can get the account flagged. Unpacking a fresh download with `tar -m` is fine. The toolchain is under `ELAN_HOME=/scratch/fb31/smc_lean/elan2` (`source env.sh`); never reference the old `/scratch/fb31/smc_lean/elan/` path.

**Builds (compute is shared and strictly guarded).**
- Desktop (this machine): ONLY via `Lean/scripts/desktop_build.sh build <module targets>` or `... lean <file>` (Git
  Bash). It holds a shared lock (one build at a time for all agents), 6 cores, RAM guard. Never run a bare `lake`
  build or `lake env lean` outside it. Never `lake update`, never `cache get`, never build Mathlib.
- Set up once in your checkout: link the Mathlib cache read-only,
  `cmd //c "mklink /J Lean\\.lake\\packages C:\\Users\\felip\\BVS-wt\\LEAN\\Lean\\.lake\\packages"`
  (create `Lean/.lake` first), and seed SmcBvs oleans by copying
  `C:/Users/felip/BVS-wt/LEAN/Lean/.lake/build` to `Lean/.lake/build` (an older tree; lake rebuilds what differs).
- A full SmcBvs build is SLOW (NOTS: 1.7 h warm at 16 cores, 4.5 h cold): never run a full `check` on the desktop.
  Build the modules you edit plus a few direct importers; the lead runs the full check.sh final on NOTS after
  merging. Batch your edits so you build rarely. If the desktop lock is busy, keep working (grep, edits) while you
  wait.
- Owls/NOTS: not for workers unless your task says so.
- If the wrapper prints "TELL HQ", stop building and put that line at the top of your report.

**Evidence file.** Write `Lean/tasks/SHORT/cleanup/<YOUR-ID>.md`: for every removed/merged/moved declaration, one
row: name | file:line (at 854013f3) | code lines | kind (dead / duplicate-of X / moved to F / merged into Y) | usage
evidence (the grep command and its result count) | paper-named? Plus the modules you built and their result.

**Report (your final reply, ≤ 25 lines):** branch + head SHA (pushed), what you removed/merged/moved (counts),
`lean_length.py --compare` Thm 1 and Thm 2 rows before → after, which modules you built and the result, anything
you did NOT do and why, any STOP (a needed statement or route change: describe the obstruction, do not patch).
