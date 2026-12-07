# Task THM1_SIZE: Theorem 1 complete in Lean, at the current signed statement (owner order 2026-12-07)

Read first: `Lean/tasks/COMMON.md` (rules, staffing, compute), `POLICIES.md`, `Lean/HANDOFF.md`, `Lean/STATUS.md`.

## Target
Bring `SmcBvs.thm_th_dist` and `SmcBvs.thm_th_dist_window` up to the **current signed** Theorem 1:
`Theory_work/Dept/t1/THM1.md` (on `main`) and [LS] v1.2/v1.3. The change is the size clause: the draw event becomes
"$d_H(f,f^*)>\epsilon_n$ **or** $|S|>s_0+C_1M$", with a new fixed witness $C_1>0$ free of $L$. The delta is spelled out
in THM1.md, items **L-Δ1 … L-Δ10** (baseline `lean/thm1` 721cbf6f): witness `C1 = 33 / Cs^2`, restore the size disjunct
in `dist1_good`, bridge `supSize (tr.β n) = (tr.S0 n).card`, the scale step for the joint predicate, the inclusion
step. L-Δ3: a density-only form stays true; you decide the names (the signed form must be among `check.sh` `MAINS`).

## Branch
`lean/thm1` (currently 721cbf6f, the formalised v1.1 proof, check.sh final passes). Push there.

## Order of work
1. **Snapshot first, before touching any `.lean` file:** tag `lean-thm1-v1-presize` on 721cbf6f (push the tag) and copy
   `Lean/SmcBvs` + `Lean/SmcBvs.lean` to `Lean/archive/thm1-v1-presize/` (read-only snapshot, outside the build; add a
   short README naming the commit). Commit.
2. **NOTS setup** (COMMON.md, Compute): toolchain + shared Mathlib packages in `/scratch/fb31/smc_lean/`, one Slurm
   job proving `check.sh` passes on 721cbf6f there; write `READY`. THM2 waits on it, so do it early.
3. **CP1:** the updated statement compiling (proof may be `sorry`), `Lean/CP1_thm1_size.md` with the line-by-line map to
   the signed text and to L-Δ1…L-Δ10, plus an independent fidelity read (your Neon or Sol seat). Report to the
   manager as soon as it is ready; HQ signs.
4. **Proof:** full, check.sh final passes (NOTS job).
5. **CP3 audit:** your Sol and Neon seats independently check statement fidelity and the clean build. Report to the
   manager; HQ reruns check.sh on NOTS.
6. **Freeze** after HQ's pass: tag `lean-thm1-original`, snapshot to `Lean/archive/thm1-original/`.

## Staff (≤ 6 agents including you)
Seats: **Sol-1** and **Neon-1** (from the department pool), plus Claude Personal Sonnet/Haiku (Opus/Fable if needed).

## Coordination with THM2
Theorem 2 runs in parallel on `lean/thm2` (a merge of main and `lean/thm1` 721cbf6f). Tell the manager when the
updated Theorem 1 lands on `lean/thm1`, so THM2 can merge it. Do not edit `lean/thm2`.
