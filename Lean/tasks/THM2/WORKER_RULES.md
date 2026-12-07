# THM2 workers: rules (from the task lead; read before starting)

Task: Lean 4 / Mathlib proof of Theorem 2 (`thm:th-select`). Human proof: `Theory_work/Dept/t2/THM2.md` §4 (Parts A–D).
Lean project: `Lean/` (library `SmcBvs`, Theorem 1 fully proved there: reuse it). Reuse survey with file:line for
every reusable declaration: `Lean/plan/THM2_REUSE.md` (spot-check each item before relying on it). Conventions and
gotchas: `Lean/HANDOFF.md` §3–§4. Statement: `Lean/SmcBvs/ThmS/Statement.lean`; Part C interface:
`Lean/SmcBvs/ThmS/FD/Defs.lean`.

1. **Checkout.** You share the lead's checkout `C:\Users\felip\.t3\worktrees\Bayesian-Variable-Selection\t3-09b3e0d8-d9febc3912f18fd3`
   (branch `lean/thm2`). Edit **only the files your brief gives you**. Never edit another worker's file or a
   lead-fixed declaration (statement headers in `ThmS/Statement.lean`, `ThmS/FD/Defs.lean`, and any header your
   brief marks lead-fixed). If you need a change in someone else's file or a lead-fixed header, ask the lead.
2. **Commits.** Commit only your own files: `git commit -m "..." -- <your paths>` (after `git add <your paths>`).
   If `index.lock` exists, wait a few seconds and retry. Never push, rebase, reset, stash, checkout or switch
   branches. Commit message ends with `Co-Authored-By: Claude <noreply@anthropic.com>` (or your model's line).
3. **No** `sorry`/`admit`/`native_decide`/`axiom` in finished work. While scaffolding, `sorry` is allowed but every
   remaining one is reported. Never add an assumption as an axiom; never weaken a lead-fixed statement.
4. **STOP rule.** If a step of THM2.md is false or has a gap (not just hard to formalise), stop that line, write the
   smallest counterexample or the exact gap, and report it to the lead. Never patch the mathematics silently. A
   different but valid proof route is fine; record it in your final report (the lead logs it in `Lean/DECISIONS.md`).
5. **Compiling (desktop; NOTS is lead-only).** Never run `lake build`, never compile more than one file at a time,
   never delete or move anything under `Lean/.lake` (`.lake/packages` is a junction to a shared Mathlib checkout).
   One Lean process in the whole department at a time, under the lock:
   ```bash
   cd <checkout>/Lean && export PATH="$HOME/.elan/bin:$PATH"
   until mkdir C:/Users/felip/BVS-wt/.lean-desktop-lock 2>/dev/null; do sleep 20; done
   lake env lean SmcBvs/ThmS/YourFile.lean ; rmdir C:/Users/felip/BVS-wt/.lean-desktop-lock
   ```
   Run this as a background command and release the lock immediately after (also on failure). Each check takes
   several minutes (Mathlib import load), so batch your edits. If another module imports your new file, produce its
   `.olean` in the same locked step:
   `lake env lean -o .lake/build/lib/lean/SmcBvs/ThmS/X.olean -i .lake/build/lib/lean/SmcBvs/ThmS/X.ilean SmcBvs/ThmS/X.lean`
   (create the directory first). Prefer small files (≤ 400 lines) so checks stay short.
6. **Scratch** only under `Lean/.rc_tmp/` (git-ignored). Repo is public: no personal paths, emails, secrets.
7. **Report** to the lead at the end (≤ 15 lines): files, declarations proved, remaining `sorry` (count and where),
   commit SHA, route deviations, anything the lead must decide.
