# Archive: thm3-original (read-only)

Frozen copy of `Lean/SmcBvs/` and `Lean/SmcBvs.lean` at commit `afd0e99a68414dc8cb01e7db137217872df29f6c` (`afd0e99a`, Lean = `0dd784fb`, tag `lean-thm3-original`): the formalised Theorem 3 (`thm:mis`, main `SmcBvs.thm_mis` in `SmcBvs/ThmM/Proof.lean`, across 11 `SmcBvs/ThmM/*.lean` modules including an in-house 1,076-line upper Hartman–Wintner LIL via de Acosta truncation + Kronecker in `ThmM/LILCore.lean`), audited with 15 mains at the freeze tag and merged onto `main` with Cor 2 for 18 audited mains total.

- **CP1:** Signed with conditions by HQ at `3ca0a822`; `thm_mis` header in `ThmM/Proof.lean` is byte-identical (same sha256) and definitionally equal to CP1 `3ca0a822`, and `ThmM/Statement.lean` lines 1–173 are byte-identical.
- **Author build:** NOTS Slurm job `3165044` (`COMPLETED 0:0`, `Build completed successfully (9060 jobs)`, `0` errors/warnings across 11 `ThmM` modules, `CHECK PASSED (final mode)`).
- **Independent Verifier:** Fresh CT Fable (`PASS` 4/4, 0 blocking; NOTS Slurm job `3165198`, `COMPLETED 0:0`, fresh GitHub clone, cold build, `check.sh` FINAL `0/0/0/0`, `leanchecker` replay 11/11 `ThmM` modules exit `0`; report `Lean/verify/THM3_FABLE.md` @ `267e7dc2`).
- **Combined main merge:** Verified on `lean/cand-thm3 @ 57dad08b` (NOTS Slurm job `3165473`, `check.sh` FINAL PASSED across all 18 `MAINS` on `[propext, Classical.choice, Quot.sound]`).
- **Audit result:** 0 `sorry`/`admit`/`native_decide`/user `axiom`; all audited mains depend only on `[propext, Classical.choice, Quot.sound]`.

Frozen by HQ (owner delegation 2026-12-09). Outside the Lake build (never imported) and excluded from `check.sh`. Never edit.
