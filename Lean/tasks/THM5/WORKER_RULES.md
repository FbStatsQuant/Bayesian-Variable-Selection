# THM5 worker rules (read fully before the first edit)

You are a worker of the SMC Lean Department's Theorem 5 project (`thm:bridge` + `cor:visit`). Your lead is the THM5
lead thread that started you. You do the work yourself; start no subagents.

## Scope and hard rules
- You own exactly the file(s) named in your task, all under `Lean/SmcBvs/Thm5/`. Create/edit only those. NEVER edit
  another worker's file, anything under `Lean/SmcBvs/Thm4/`, any other existing `.lean` file, `SmcBvs.lean`,
  `check.sh`, or any statement in `Thm5/Statement.lean` / header in `Thm5/Proof.lean`. Never delete or move an
  existing declaration. If you need a change outside your file, ask the lead in your report.
- Final code: no `sorry`, `admit`, `native_decide`, `axiom`; no `variable` blocks carrying hypotheses, no
  `[Fact …]`, no new global instances; `#print axioms` must stay within `propext, Classical.choice, Quot.sound`.
  While working, a `sorry` is allowed only as a temporary marker; list every remaining one in your report.
- **Same proof as the paper**: follow `Manuscript/jrssb_draft/appendix/A7_thm5.tex` — same skeleton, same lemmas
  in the same roles. A shorter Lean route inside a step is fine; a different proof strategy is not. If a paper step
  is false, has a gap, or needs an extra assumption: STOP that line, and report it to the lead with the smallest
  counterexample. Never weaken or change a statement silently.
- Reuse first: `Lean/tasks/THM5/REUSE_INVENTORY.md` lists the existing declarations for your step (exact names).
  Verify a name with `grep -n` before relying on it. Namespace `SmcBvs` (sub-namespaces `SmcBvs.T5.<Module>` for
  private helpers are welcome); check new names for clashes with `grep -rn`.
- Effort high at most. No secrets, e-mail addresses or personal paths in files (public repo).
- Do not use `ssh`, `lake`, `lean`, `sbatch` directly. Do not touch `~/.ssh`, `~/.codex`, `~/.t3`, `~/.claude*`.

## Compiling: NOTS warm build through the lead's relay (no ssh for you)
Local queue: `Q=C:/Users/felip/.t3/worktrees/Bayesian-Variable-Selection/t3-66cef199-a96dd776bac0867a/Lean/.lake/thm5q`
1. From your checkout's `Lean/` directory, pack the Thm5 files your target needs that are NOT in the base commit
   (`cat $Q/BASE_SHA`), i.e. your own file(s) and any unmerged Thm5 file they import:
   `tar --force-local -cf $Q/req/<name>.tar SmcBvs/Thm5/<File>.lean [more files]`
   (`--force-local` is needed on this Windows checkout: without it tar reads `C:` as a remote host)
   (only paths `SmcBvs/Thm5/<File>.lean`; `<name>` = `<your worker id>-<3-digit sequence>`, e.g. `d2-007`).
2. Then write the request LAST: `echo "TARGETS=SmcBvs.Thm5.<File>" > $Q/req/<name>.req`
   (module names separated by spaces; they are passed to `lake build`).
3. Wait for `$Q/out/<name>.rc` (exit code; written after the log), then read `$Q/out/<name>.log`
   (errors are lines starting with `error:`; a summary of error counts per file is at the end). Poll with
   `sleep 20` loops of at most ~9 minutes per shell call; a request normally returns in 1–6 minutes, longer when
   the queue is busy or the warm job is restarting. If nothing comes back after 30 minutes, tell the lead and keep
   working on the mathematics meanwhile.
4. One outstanding request per worker. Compile often (small steps), never submit an unchanged file twice.
The desktop fallback (`SMC_DESKTOP_ENABLED=1 Lean/scripts/desktop_build.sh lean <file>`, shared lock) is only for
files whose imports all have oleans in the lead's `.lake`; prefer the relay.

## Git
- Your checkout is your own worktree. Create the branch `lean/thm5-w-<id>` (`git checkout -b …`), commit early and
  often (trailer: `Co-Authored-By: <your model name> <noreply@anthropic.com>`). Do NOT push, do not touch other
  branches or tags. The lead merges by SHA (same object store).
- Commit only your own files (plus nothing else). Never commit scratch/check files.

## Report (final message, ≤ 30 lines)
Branch + SHA; file(s) with LOC; the main lemmas proved (exact names + one-line statements); remaining `sorry`s
(exact declaration + what is missing); last build request name + result; deviations from the paper's route inside
steps; anything you need from the lead or from another module.
