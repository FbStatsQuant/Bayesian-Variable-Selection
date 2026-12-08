# STATUS — Theorem 2 Lean proof (task THM2, branch `lean/thm2`)

Kept separate from `STATUS.md` (Theorem 1) so the two branches merge without conflicts.

**Phase: freeze pending.** Full proof complete; CP3 passed at 70b61d4b (Sol-2 9.7, Astra 9.5); `origin/lean/thm1`
@ 0b4a62d7 (contains tag `lean-thm1-original` = 92625225) merged into `lean/thm2` (1675f24c); delta re-check passed (Sol-2 9.8, Astra 9.8, 0 blocking); NOTS READY
exists; combined-tree `check.sh` final on NOTS (Slurm) running; then freeze (`lean-thm2-original`, `archive/thm2-original/`).

| Item | State |
|---|---|
| Statement `SmcBvs.thm_th_select` (Theorem 2), `SmcBvs.cor_fixed_effects` (Corollary 1) | **CP1 signed** by HQ at 6d60bb7c (`CP1_thm2.md`; first stated in `ThmS/Statement.lean`); stated and proved in `ThmS/Proof.lean` (headers verbatim) |
| Readings | D1–D3 as for Theorem 1; D-S1 (`P*`/`E*` outer), D-S2 (HPM: every tie rule); D-S3 not used |
| Part A/B: `ThmS/Summaries`, `ThmS/Consts` (Lemma A.6, outer Markov, constants, Cor (i)) | **proved** |
| Part C: Theorem FD `TS.thmFD`, `ThmS/FD/*` (18 files: C.1–C.9, threshold n₀) | **proved** |
| Part D: `ThmS/{Reduce,Design,Integrate,Proof}` (design event, integration, main theorems) | **proved** |
| `sorry`/`admit`/`native_decide`/`axiom` in `ThmS/**` | none |
| `#print axioms` (both mains) | `[propext, Classical.choice, Quot.sound]` (desktop sequential rebuild of all 25 modules, 2026-12-07) |
| `scripts/check.sh` MAINS | all 6 mains (4 Thm 1 + `thm_th_select`, `cor_fixed_effects`); combined-tree final mode on NOTS: see LOG |
| CP3 (at 70b61d4b) | Sol-2 PASS-WITH-NOTES 9.7, Astra PASS-WITH-NOTES 9.5; 0 blocking; doc/record notes fixed (48f84d38, comments + records only); reports `plan/CP3_THM2_{SOL2,ASTRA}.md`. Desktop check done; NOTS check pending |
| Route decisions | `DECISIONS.md` T2-1 … T2-10; paper deltas `PAPER_DELTA_thm2.md` |
