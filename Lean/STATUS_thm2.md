# STATUS — Theorem 2 Lean proof (task THM2, branch `lean/thm2`)

**Note (2026-12-22).** Dated record of the Theorem 2 task; file counts and "pending" checks below are of that time (`ThmS/FD` now has 12
files). The current state of all mains is in `REVISION_2026-12.md`.

Kept separate from `STATUS.md` (Theorem 1) so the two branches merge without conflicts.

**Phase: FROZEN.** Tag `lean-thm2-original` = cbcc3a41 (combined tree with `lean-thm1-original`); provenance
in `Lean/ARCHIVE_TAGS.md`. NOTS `check.sh` final PASSED (Slurm 3143486). CP3 passed (Sol-2, Astra); delta re-checks passed.
Next: HQ reruns check.sh and merges into main (not this task).

| Item | State |
|---|---|
| Statement `SmcBvs.thm_th_select` (Theorem 2), `SmcBvs.cor_fixed_effects` (Corollary 1) | **CP1 signed** by HQ at 6d60bb7c (`CP1_thm2.md`; first stated in `ThmS/Statement.lean`); stated and proved in `ThmS/Proof.lean` (headers verbatim) |
| Readings | D1–D3 as for Theorem 1; D-S1 (`P*`/`E*` outer), D-S2 (HPM: every tie rule); D-S3 not used |
| Part A/B: `ThmS/Summaries`, `ThmS/Consts` (Lemma A.6, outer Markov, constants, Cor (i)) | **proved** |
| Part C: Theorem FD `TS.thmFD`, `ThmS/FD/*` (18 files: C.1–C.9, threshold n₀) | **proved** |
| Part D: `ThmS/{Reduce,Design,Integrate,Proof}` (design event, integration, main theorems) | **proved** |
| `sorry`/`admit`/`native_decide`/`axiom` in `ThmS/**` | none |
| `#print axioms` (both mains) | `[propext, Classical.choice, Quot.sound]` (desktop sequential rebuild of all 25 modules, 2026-12-07) |
| `scripts/check.sh` MAINS | all 6 mains (4 Thm 1 + `thm_th_select`, `cor_fixed_effects`); combined-tree final mode on NOTS **PASSED** (Slurm 3143486, cbcc3a41) |
| CP3 (at 70b61d4b) | Sol-2 PASS-WITH-NOTES 9.7, Astra PASS-WITH-NOTES 9.5; 0 blocking; doc/record notes fixed (48f84d38, comments + records only); reports `plan/CP3_THM2_{SOL2,ASTRA}.md`. Desktop check done; NOTS check pending |
| Route decisions | `DECISIONS.md` T2-1 … T2-10; paper deltas `PAPER_DELTA_thm2.md` |
