# Post-freeze trim and doc pass (2026-12-09)

Record of the trim items after the Lean freezes of Theorems 1–5. No statement of any of the 50 mains changed.

## Items

| # | Branch / item | What | Commits, gate |
|---|---|---|---|
| 1 | `lean/doc-pass` | docs and docstrings only (code-identical) | gated tree `09c200cf4`, head `ae1c66f43`; NOTS FINAL `3172555` PASS; merged to main `fef1eaefd` |
| 2 | `lean/trim-thm12-hb` | file-wide `maxHeartbeats 1000000` removed from `Dist/Tests/Main.lean` (no declaration needs it) | `ec6449d9d`; merged with main `fcef78bf6`; NOTS FINAL `3172957` PASS; verifier PASS; merged to main `ece0dc14a` |
| 3 | `lean/trim-thm4` | Thm 4 proof modules, parts A–D below | Lean head `676c6dd01` (on `fef1eaefd`): NOTS FINAL `3173204` PASS; merged with main `ece0dc14a` = gated tree `633cb72aa`: NOTS FINAL `3173464` PASS (guard: 6 signatures, 110 constants identical; 50 mains on the 3 axioms; guard build log kept, 187 modules built) |
| 4 | Thm 5 PD-T5-6 | no Lean change exists (paper B r2 uses the same rank-one route); closed by the "superseded" mark in item 1 | none |

### Item 3 (`lean/trim-thm4`, on main `fef1eaefd`)

- **A** `9dd9c936d`: `Thm4/AnalyticHelpers.lean` (614 lines, 30 declarations) deleted. Only the root `SmcBvs.lean` imported it; the mains use `lemHoeff`, `triangle_exp`, `psi_plus_iterate`, `psi_minus_iterate`, `upper_evidence_tail`, `lower_evidence_tail`, `layer_cake_sq`, `bias_rate` (`AbstractFeynmanKac`), `StreamCore.freezing` (`AbstractStreamCore`), `ListCatCore.fresh_at_stop`.
- **B** `92e0bfb91`: file-wide `maxHeartbeats` removed in `StreamMachine` (2,000,000) and `GlueBackward` (1,000,000); no declaration needs more than the default, so no scoped option was added.
- **C** `61b1c70e0`: the concrete Feynman–Kac layer (`State`, `concreteModel`, `concrete_b/M/q`, `concreteGrid`, `concrete_temp`, `Record`, `law_ext`, `concreteDynamics`, `concrete_terminal_mass`, `concrete_target`) exists once, in `Structure`; `Part123Bridge` and `Part5Bridge` use it and take `Structure.KernelStepHyp` (both `KernelInvHyp` deleted). `GlueKernel` keeps only `kernelStepHyp` (18 declarations deleted: `kernelInv123/5`, `flow123_eq`, `flow5_eq`, `W123_eq`, `W5_eq`, `castRun*`, `run123_of_str*`, `run5_of_str*`, `W*_run_eq`, `estimate*_run_eq`, `run5_of_island*`); `GlueRuns` lost `dynW_eq_of_flow_eq`, `model123_M_eq`, `model5_M_eq`, `run123`, `run123_particles`, `runs5_particles` and hands `Structure.islandFlowRun` over directly; `MainFixed`/`MainRandom` use `kernelStepHyp`.
- **D** `676c6dd01`: `Lean/scripts/statement_diff_scan.py --pod DIR`. Scripts-only follow-up `201a6e625` (trim NOTS scripts name themselves; the request helper accepts `Lean/SmcBvs.lean`).
- Ledger (`python Lean/scripts/lean_length.py --modules`): `Thm4/` 26 → 25 modules, raw 22,831 → 21,745, code 19,127 → 18,233; whole library 188 → 187 modules, 94,119 → 93,032 raw, 76,686 → 75,791 code. Rows changed: `Part123Bridge` 585 → 485, `Part5Bridge` 1,450 → 1,347, `GlueKernel` 260 → 62, `GlueRuns` 152 → 85, `GlueBackward` 913 → 911, `StreamMachine` 1,400 → 1,398 (raw).
- Byte-identical to main: `Thm4/Statement`, `Proof`, `NonVacuity`, `Structure` and all of `Thm5/`.

## Invariant and evidence

- Statement closure of the 50 mains unchanged.
- Statement-diff scans: default 0/0/0/0; `--pod Thm4`: 79 deleted, 29 changed, 1 meaning, 0 real consumer uses (the 13 hit blocks are `Structure.*` homonyms and `.nonneg`/`.total` field accesses in `Thm5/`).
- The worker's before/after hash probe of every Thm4/Thm5 constant outside the six edited modules: 5,278 lines identical.
- Docs updated for item 3: `tasks/THM4/THEORY_HANDOFF.md` (§1–§4, §6.2), `CP1_thm4.md`, `PAPER_DELTA.md` (SH-S3, SH-Z, SH-C pointers), and pointer notes in the historical `tasks/THM4/{STATUS,PLAN,WAVE4_ASSEMBLY}.md`.

## Kept on purpose

- `Part5Bridge.State` and its `Nonempty` instance: Thm 5 imports `GlueKernel` and picks the instance up by instance resolution.
- `GlueKernel` still imports `Part123Bridge` and `Part5Bridge` (keeps Thm 5's import closure and instance order).
- `AbstractStreamCore`: imported by `StreamMachine`, `Structure`, `Thm4.NonVacuity`, `Thm5.NonVacuity` (the last two use `StreamCore.uniform01`).

## Tooling

- `Lean/scripts/statement_diff_scan.py --pod DIR`.
- NOTS scripts `trim_stage_job.sh`, `trim_iter_job.sh`, `trim_iter_request.sh`, `trim_clean_job.sh` (`Lean/scripts/nots/`).
- `trim_stage_job.sh` and `short_stage_job.sh` keep the guard's build log (`logs/<prefix>-<label>-<jobid>-guard_build.log`; HQ 12-09).
- A stage job cancelled while it is still staging leaves its `/tmp` tree (the TERM trap does not get to run): gate `3172895`,
  cancelled when main moved, left 4.6 GB on bc12u11n2, removed by `trim_clean_job.sh` (job `3173267`). Let a gate finish, or clean after it.

## For the NEXT doc pass (not done here; `.lean` docstring edits need their own build gate)

- Stale A7 line numbers in the `Thm5/ImproveBounds.lean` header and the other `Thm5/*.lean` module headers (N1 of `Theory_work/Dept/p1b/thm5/LEAN_CORRESPONDENCE_B.md`).
- Dead names `F1_prob`, `lemDenRho` in the `Dist/LemmaX/P1.lean` docstrings.
- (`git grep` over `Lean/SmcBvs` finds no remaining mention of `AnalyticHelpers`, `KernelInvHyp`, `flow123_eq` or `run123_of_str`; no docstring work needed for item 3.)
- Not settled in this doc pass: `THEORY_HANDOFF.md` §6.1 "Users" column was not recomputed after the trim; the module sizes in the historical `tasks/THM4/STATUS.md` tables are left as they were at integration time.
