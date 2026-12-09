# Archive: cor2-original (read-only)

Frozen copy of `Lean/SmcBvs/` and `Lean/SmcBvs.lean` at commit `d9f6abcb5b3e6f0dffbd155432b697ff71300fee` (`d9f6abcb`, Lean = `eb700e44`, tag `lean-cor2-original`): the formalised Corollary 2 (`cor:many`, 3 mains: `SmcBvs.cor_many_dist`, `SmcBvs.cor_many_dist_window`, `SmcBvs.cor_many_select` in `SmcBvs/Cor2/Proof.lean`, plus `Cor2/LemmaR.lean`, `Cor2/NonVacuity.lean`, and `Cor2/Counterexamples.lean`), combined with Theorem 1, Theorem 2 + Corollary 1, and Corollary 2G for 17 audited mains total.

- **CP1:** Signed with conditions by HQ at `bcb6d94d`; 1-line `Integrable` conjunct and doc conditions applied at `a381c143`; all 3 Cor 2 statement headers are byte-identical to `a381c143` (96 lines, sha256 equal) and definitionally equal.
- **Author build:** NOTS Slurm job `3164909` (`COMPLETED 0:0`, `Build completed successfully (9054 jobs)`, `CHECK PASSED (final mode)`).
- **Independent Verifier:** Fresh CT Fable (`PASS` 4/4, 0 blocking; NOTS Slurm job `3165018`, `COMPLETED 0:0`, fresh GitHub clone, 123/123 modules built cold, `check.sh` FINAL `9054 jobs`, `W-OV` witness instantiated and compiled; report `Lean/verify/COR2_FABLE.md` @ `bae6da0a`).
- **Audit result:** 0 `sorry`/`admit`/`native_decide`/user `axiom`; all 17 mains + 11 extra Cor 2 declarations depend only on `[propext, Classical.choice, Quot.sound]`.

Frozen by HQ (owner delegation 2026-12-09). Outside the Lake build (never imported) and excluded from `check.sh`. Never edit.
