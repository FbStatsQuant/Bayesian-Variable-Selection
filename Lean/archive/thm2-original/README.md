# Archive: thm2-original (read-only)

Frozen copy of `Lean/SmcBvs/` and `Lean/SmcBvs.lean` at commit `cbcc3a41` (tag `lean-thm2-original`): the formalised
Theorem 2 (`thm:th-select`, selection consistency; `Theory_work/Dept/t2/THM2.md` §1–§2) as `SmcBvs.thm_th_select`, and
Corollary 1 (fixed effects) as `SmcBvs.cor_fixed_effects`, both in `SmcBvs/ThmS/Proof.lean`. The tree is the combined
tree: it contains Theorem 1 at tag `lean-thm1-original` (92625225, merged via `origin/lean/thm1` @ 0b4a62d7).

CP1 signed by HQ at `6d60bb7c` (DECISIONS T2-5; readings D1–D3, D-S1, D-S2; `CP1_thm2.md`). check.sh final mode passed
on NOTS on this tree (Slurm job 3143486, log `/scratch/fb31/smc_lean/logs/thm2-3143486.out`): build 9025 jobs OK,
0 sorry/admit/native_decide/axiom; `#print axioms` of all six mains (`thm_th_dist`, `thm_th_dist_window`,
`thm_th_dist_density`, `thm_th_dist_window_density`, `thm_th_select`, `cor_fixed_effects`) = propext,
Classical.choice, Quot.sound. CP3 at 70b61d4b: Sol-2 9.7, Astra 9.5, 0 blocking (`plan/CP3_THM2_SOL2.md`,
`plan/CP3_THM2_ASTRA.md`); delta re-check to 1675f24c: Sol-2 9.8, Astra 9.8, 0 blocking; delta cbcc3a41
(docstring only) confirmed by both.

Made by task THM2 (owner order 2026-12-07). Outside the Lake build (never imported) and excluded from `check.sh`.
Never edit.
