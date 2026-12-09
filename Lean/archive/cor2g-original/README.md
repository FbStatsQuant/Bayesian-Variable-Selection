# Archive: cor2g-original (read-only)

Frozen copy of `Lean/SmcBvs/` and `Lean/SmcBvs.lean` at commit `b15a0370095c0245cb7432db1897044e4a9194ba` (`b15a0370`, tag `lean-cor2g-original`): the formalised Corollary 2G (`cor:manyG`, 8 mains: `SmcBvs.cor2g_part1_dist`, `SmcBvs.cor2g_part1_select`, `SmcBvs.cor2g_part2_dist_{fg0,fgh,fj}`, `SmcBvs.cor2g_part2_select_{fg0,fgh,fj}` in `SmcBvs/Cor2G/Proof.lean`), combined with Theorem 1 (`lean-thm1-original`) and Theorem 2 + Corollary 1 (`lean-thm2-original`) for 14 audited mains total.

- **CP1:** Signed by HQ at `33887b1f`; all 8 Cor 2G statement headers are byte-identical to CP1 and definitionally equal.
- **Independent Verifier #1:** Fable 5.2 for mathematical/fidelity items 2–3 (`follows CP-B @ 835eeb66`, no hidden/extra assumptions, Note 7 non-claims respected) and Neon for item 1 cold build + `leanchecker` kernel replay of all 24 Cor 2G modules (`PASS` 3/3, 0 blocking; NOTS Slurm job `3163878`; report `Lean/verify/COR2G_FABLE.md` @ `bac99916`).
- **Independent Verifier #2:** Fresh Neon (`PASS` 3/3, 0 blocking; NOTS Slurm job `3163847`, `Build completed successfully (9049 jobs)`, `CHECK PASSED (final mode)`; report `Lean/verify/COR2G_NEON.md` @ `86cafd14`).
- **Audit result:** 0 `sorry`/`admit`/`native_decide`/user `axiom`; all 14 mains depend only on `[propext, Classical.choice, Quot.sound]`.

Frozen by HQ (owner delegation 2026-12-09). Outside the Lake build (never imported) and excluded from `check.sh`. Never edit.
