# CP3 — THM1_SIZE (Theorem 1 at the signed statement, size clause)

Branch `lean/thm1`, audited commit `92625225` (CP1 signed by HQ at `d8d681e3`; L-11).
Signed text: `origin/main:Theory_work/Dept/t1/THM1.md` (statement, L-Δ1 … L-Δ10). CP1 map: `Lean/CP1_thm1_size.md`.

## Scope of the change since `lean-thm1-v1-presize` (721cbf6f)
Lean sources changed: `SmcBvs/Dist/Dist1.lean`, `SmcBvs/ThmD/Statement.lean`, `SmcBvs/ThmD/Proof.lean`,
`SmcBvs/ThmD/Companion.lean` (`git diff lean-thm1-v1-presize 92625225 -- Lean/SmcBvs`). Everything else in
`SmcBvs/` is byte-identical to the presize tag. `scripts/check.sh`: `MAINS` lists the four theorems below, and the
Slurm branch drops `taskset` (the allocation caps the cores).

Main theorems (all in `MAINS`):
- `SmcBvs.thm_th_dist`: signed Theorem 1 (joint event d_H > ε_n or |S| > s0 + C1 M; C1 chosen before L).
- `SmcBvs.thm_th_dist_window`: its n0(M) / window companion.
- `SmcBvs.thm_th_dist_density`, `SmcBvs.thm_th_dist_window_density`: the density-only statements of the presize
  tag, kept verbatim (L-Δ3).

## check.sh, final mode, NOTS (Slurm job 3143042, commons, 16 cores, 2026-12-07)

```
92625225 Lean THM1_SIZE: CP1 signed by HQ (d8d681e3); DECISIONS L-11, LOG
Lean (version 4.35.0-rc2, x86_64-unknown-linux-gnu, commit 11acb17ec6b07a8f9e9173e6845197929540936b, Release)
== 1. build
   Build completed successfully (9000 jobs).
== 2. source audit (comments stripped)
-- sorry
   total: 0
-- admit
   total: 0
-- native_decide
   total: 0
-- axiom keyword
   total: 0
== 3. axiom audit: #print axioms SmcBvs.thm_th_dist SmcBvs.thm_th_dist_window SmcBvs.thm_th_dist_density SmcBvs.thm_th_dist_window_density
'SmcBvs.thm_th_dist' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.thm_th_dist_window' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.thm_th_dist_density' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.thm_th_dist_window_density' depends on axioms: [propext, Classical.choice, Quot.sound]
== result
CHECK PASSED (final mode)
```

(The project build was cold on NOTS and took two jobs: 3139889 reached 8993/9000 before its 3 h limit; 3143042
resumed from the built `.olean`s and passed the whole check. Mathlib comes from the downloaded cache, unchanged.)

## Reviews
- Sol-1: `Lean/plan/SOL_CP3_SIZE_READ.md`
- Neon: `Lean/plan/NEON_CP3_SIZE_READ.md`
