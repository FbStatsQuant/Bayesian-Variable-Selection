# Lean archive tags (provenance of the frozen snapshots)

Until 2026-12-11 each frozen state also lived in the tree as `Lean/archive/<name>/` (`SmcBvs/`, `SmcBvs.lean` and a
README). Those copies were byte-identical to the tags below (same git tree id for `Lean/SmcBvs` and the same blob id
for `Lean/SmcBvs.lean`, verified 12-11 on origin/main 3fb82ee6), so they were removed. The tag is the frozen state. Each
README's full text is kept verbatim below.

Read a snapshot: `git show <tag>:Lean/SmcBvs.lean`, `git ls-tree -r <tag> -- Lean/SmcBvs`, or
`git worktree add <dir> <tag>` (read-only use; never move or re-create a tag).

From now on a freeze is the tag plus an entry here (tag, commit, tree id, provenance text); there is no in-tree snapshot.

| tag | commit | `Lean/SmcBvs` tree | `Lean/SmcBvs.lean` blob |
|---|---|---|---|
| `lean-thm1-v1-presize` | `721cbf6fb070ba2ab7e6f818f26dca1fdf7b9721` | `c924450cb542611abfe7d64a9a1362e3e4d82b8e` | `c4386045e034b6a8a172986982ce187c0532edbe` |
| `lean-thm1-original` | `92625225bfb1c04a16f9a7ebbf6c61ebde82af01` | `035569d3e3bd98462be9b829c7c63679e5f65576` | `c4386045e034b6a8a172986982ce187c0532edbe` |
| `lean-thm2-original` | `cbcc3a41d77a035d4c29c2347869fca6b5f530aa` | `31c76593d73db0adcfcd5251e75e6e3ca504c8c0` | `03afc7c8cae776539c0246b0902701d59441035c` |
| `lean-cor2g-original` | `b15a0370095c0245cb7432db1897044e4a9194ba` | `949e47979157ec7a3d0c9d2bc4f85e3613cb197f` | `06ed6d19c0be2ef92ec43a5f0457dbb0de7e8a48` |
| `lean-cor2-original` | `d9f6abcb5b3e6f0dffbd155432b697ff71300fee` | `786520595b5ca29b7d180fb3ead71c2baecc0e4b` | `2fc8c5ddef68a012183ee0740e0cdd20ec333a77` |
| `lean-thm3-original` | `afd0e99a68414dc8cb01e7db137217872df29f6c` | `184d7d30e7d76ae453d54e2deadd74f4d2996455` | `274d3c3663b48f5a5ffd8b5a86ad4be077b1aa32` |

## `lean-thm1-v1-presize` (was `archive/thm1-v1-presize/`)

README.md (verbatim, blob `a06592110f227aa47305106b3bfa86e5f3ce5197`):

````markdown
# Archive: thm1-v1-presize (read-only)

Frozen copy of `Lean/SmcBvs/` and `Lean/SmcBvs.lean` at commit `721cbf6f` (tag `lean-thm1-v1-presize`): the
formalised Theorem 1 at LOCK v1.1 (A6 = bounded SNR), **density-only** conclusion
`P*[Π{d_H(f,f*) > ε_n | D_n} > n^{-c_H M}] ≤ n^{-c_H M}`, before the size clause of the signed Theorem 1
(`Theory_work/Dept/t1/THM1.md`, L-Δ1…L-Δ10). `check.sh` final mode passed on it.

Made by task THM1_SIZE (owner order 2026-12-07) before any `.lean` file was changed. Outside the Lake build (never
imported) and excluded from `check.sh`. Never edit.
````

## `lean-thm1-original` (was `archive/thm1-original/`)

README.md (verbatim, blob `55c941a14e5eb92a1d32401882507a668fe66510`):

````markdown
# Archive: thm1-original (read-only)

Frozen copy of `Lean/SmcBvs/` and `Lean/SmcBvs.lean` at commit `92625225` (tag `lean-thm1-original`): the formalised
Theorem 1 at the **signed statement** (`Theory_work/Dept/t1/THM1.md`, L-Δ1…L-Δ10): joint event
`P*[Π{d_H(f,f*) > ε_n or |S| > s₀ + C₁M | D_n} > n^{-c_H M}] ≤ n^{-c_H M}` with `C₁ = 33/Cs²` chosen before `L`
(`SmcBvs.thm_th_dist`, `SmcBvs.thm_th_dist_window`), plus the density-only forms of tag `lean-thm1-v1-presize`
(`thm_th_dist_density`, `thm_th_dist_window_density`).

CP1 signed by HQ at `d8d681e3` (DECISIONS L-11). check.sh final mode passed on NOTS (Slurm job 3143042): 0 sorry/admit/
native_decide/axiom; `#print axioms` of all four = propext, Classical.choice, Quot.sound. CP3: Sol-1 9.8, Neon 9.8,
0 blocking (`plan/SOL_CP3_SIZE_READ.md`, `plan/NEON_CP3_SIZE_READ.md`; `CP3_thm1_size.md`).

Made by task THM1_SIZE (owner order 2026-12-07). Outside the Lake build (never imported) and excluded from `check.sh`.
Never edit.
````

## `lean-thm2-original` (was `archive/thm2-original/`)

README.md (verbatim, blob `e03036560ebd0c86ee6e97d9c334e493c0000028`):

````markdown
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
````

## `lean-cor2g-original` (was `archive/cor2g-original/`)

README.md (verbatim, blob `fb206ac5d9ae5ba201325d9ebe7f823baeb97790`):

````markdown
# Archive: cor2g-original (read-only)

Frozen copy of `Lean/SmcBvs/` and `Lean/SmcBvs.lean` at commit `b15a0370095c0245cb7432db1897044e4a9194ba` (`b15a0370`, tag `lean-cor2g-original`): the formalised Corollary 2G (`cor:manyG`, 8 mains: `SmcBvs.cor2g_part1_dist`, `SmcBvs.cor2g_part1_select`, `SmcBvs.cor2g_part2_dist_{fg0,fgh,fj}`, `SmcBvs.cor2g_part2_select_{fg0,fgh,fj}` in `SmcBvs/Cor2G/Proof.lean`), combined with Theorem 1 (`lean-thm1-original`) and Theorem 2 + Corollary 1 (`lean-thm2-original`) for 14 audited mains total.

- **CP1:** Signed by HQ at `33887b1f`; all 8 Cor 2G statement headers are byte-identical to CP1 and definitionally equal.
- **Independent Verifier #1:** Fable 5.2 for mathematical/fidelity items 2–3 (`follows CP-B @ 835eeb66`, no hidden/extra assumptions, Note 7 non-claims respected) and Neon for item 1 cold build + `leanchecker` kernel replay of all 24 Cor 2G modules (`PASS` 3/3, 0 blocking; NOTS Slurm job `3163878`; report `Lean/verify/COR2G_FABLE.md` @ `bac99916`).
- **Independent Verifier #2:** Fresh Neon (`PASS` 3/3, 0 blocking; NOTS Slurm job `3163847`, `Build completed successfully (9049 jobs)`, `CHECK PASSED (final mode)`; report `Lean/verify/COR2G_NEON.md` @ `86cafd14`).
- **Audit result:** 0 `sorry`/`admit`/`native_decide`/user `axiom`; all 14 mains depend only on `[propext, Classical.choice, Quot.sound]`.

Frozen by HQ (owner delegation 2026-12-09). Outside the Lake build (never imported) and excluded from `check.sh`. Never edit.
````

## `lean-cor2-original` (was `archive/cor2-original/`)

README.md (verbatim, blob `d1f035432e01759fb30e123734465c4ab2c0e368`):

````markdown
# Archive: cor2-original (read-only)

Frozen copy of `Lean/SmcBvs/` and `Lean/SmcBvs.lean` at commit `d9f6abcb5b3e6f0dffbd155432b697ff71300fee` (`d9f6abcb`, Lean = `eb700e44`, tag `lean-cor2-original`): the formalised Corollary 2 (`cor:many`, 3 mains: `SmcBvs.cor_many_dist`, `SmcBvs.cor_many_dist_window`, `SmcBvs.cor_many_select` in `SmcBvs/Cor2/Proof.lean`, plus `Cor2/LemmaR.lean`, `Cor2/NonVacuity.lean`, and `Cor2/Counterexamples.lean`), combined with Theorem 1, Theorem 2 + Corollary 1, and Corollary 2G for 17 audited mains total.

- **CP1:** Signed with conditions by HQ at `bcb6d94d`; 1-line `Integrable` conjunct and doc conditions applied at `a381c143`; all 3 Cor 2 statement headers are byte-identical to `a381c143` (96 lines, sha256 equal) and definitionally equal.
- **Author build:** NOTS Slurm job `3164909` (`COMPLETED 0:0`, `Build completed successfully (9054 jobs)`, `CHECK PASSED (final mode)`).
- **Independent Verifier:** Fresh CT Fable (`PASS` 4/4, 0 blocking; NOTS Slurm job `3165018`, `COMPLETED 0:0`, fresh GitHub clone, 123/123 modules built cold, `check.sh` FINAL `9054 jobs`, `W-OV` witness instantiated and compiled; report `Lean/verify/COR2_FABLE.md` @ `bae6da0a`).
- **Audit result:** 0 `sorry`/`admit`/`native_decide`/user `axiom`; all 17 mains + 11 extra Cor 2 declarations depend only on `[propext, Classical.choice, Quot.sound]`.

Frozen by HQ (owner delegation 2026-12-09). Outside the Lake build (never imported) and excluded from `check.sh`. Never edit.
````

## `lean-thm3-original` (was `archive/thm3-original/`)

README.md (verbatim, blob `697fcbc33b6033b76df46aece939fe7d01a4d533`):

````markdown
# Archive: thm3-original (read-only)

Frozen copy of `Lean/SmcBvs/` and `Lean/SmcBvs.lean` at commit `afd0e99a68414dc8cb01e7db137217872df29f6c` (`afd0e99a`, Lean = `0dd784fb`, tag `lean-thm3-original`): the formalised Theorem 3 (`thm:mis`, main `SmcBvs.thm_mis` in `SmcBvs/ThmM/Proof.lean`, across 11 `SmcBvs/ThmM/*.lean` modules including an in-house 1,076-line upper Hartman–Wintner LIL via de Acosta truncation + Kronecker in `ThmM/LILCore.lean`), audited with 15 mains at the freeze tag and merged onto `main` with Cor 2 for 18 audited mains total.

- **CP1:** Signed with conditions by HQ at `3ca0a822`; `thm_mis` header in `ThmM/Proof.lean` is byte-identical (same sha256) and definitionally equal to CP1 `3ca0a822`, and `ThmM/Statement.lean` lines 1–173 are byte-identical.
- **Author build:** NOTS Slurm job `3165044` (`COMPLETED 0:0`, `Build completed successfully (9060 jobs)`, `0` errors/warnings across 11 `ThmM` modules, `CHECK PASSED (final mode)`).
- **Independent Verifier:** Fresh CT Fable (`PASS` 4/4, 0 blocking; NOTS Slurm job `3165198`, `COMPLETED 0:0`, fresh GitHub clone, cold build, `check.sh` FINAL `0/0/0/0`, `leanchecker` replay 11/11 `ThmM` modules exit `0`; report `Lean/verify/THM3_FABLE.md` @ `267e7dc2`).
- **Combined main merge:** Verified on `lean/cand-thm3 @ 57dad08b` (NOTS Slurm job `3165473`, `check.sh` FINAL PASSED across all 18 `MAINS` on `[propext, Classical.choice, Quot.sound]`).
- **Audit result:** 0 `sorry`/`admit`/`native_decide`/user `axiom`; all audited mains depend only on `[propext, Classical.choice, Quot.sound]`.

Frozen by HQ (owner delegation 2026-12-09). Outside the Lake build (never imported) and excluded from `check.sh`. Never edit.
````
