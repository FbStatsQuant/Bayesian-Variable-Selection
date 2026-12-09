# SHORT length ledger, Thm 1 / Thm 2 (lead's record for the final verifier)

Measured with `python Lean/scripts/lean_length.py --compare lean-thm2-original` (import-closure metric; definitions in
`BASELINE.md`). Code lines = comments and blanks removed.

## Before (854013f3 = both short branches at start = `lean-thm2-original` Lean)

| theorem (union of its mains' closures) | modules | lines | code lines |
|---|---:|---:|---:|
| Thm 1 (+ Cor 2(i)), 4 mains | 65 | 17694 | 14298 |
| Thm 2 (+ Cor 1), 2 mains | 75 | 20122 | 16104 |
| all six mains | 90 | 23986 | 19393 |
| whole library | 94 | 24360 | 19657 |

## After (filled per merge)

| step | branch @ SHA | Thm 1 code | Thm 2 code | all six | NOTS check |
|---|---|---:|---:|---:|---|
| before-cleanup reference | `lean/thm2-short` @ 1f0895ef (Lean = `lean-thm2-original`) | 14298 | 16104 | 19393 | NOTS job 3157557 (prep lead): guard PASS, check.sh FINAL PASS (9025 jobs), axioms of all six = [propext, Classical.choice, Quot.sound]; log `logs/t2short-3157557.out` |
| wave-1 cleanup C1+C2+C3 | `lean/short-cleanup` @ 9c210fc0 | 14002 | 12571 | 18870 | NOTS job 3157713: FAIL, 3 errors in `ThmS/FD/Main.lean` (C2's LN-6 `Z_expect` merge: `Decidable (Good …)` in the statement); nothing else failed |
| cleanup, LN-6 reverted (Ziv_expect/Zi_expect as before) | `lean/short-cleanup` @ 33674e75 | 14002 | 12605 | 18904 | NOTS job 3164098 (staged, cold): guard PASS, check.sh FINAL PASS, six axioms clean |
| **cleanup + O1a (transfer lemma removed; HQ/owner-approved, gate "tactic-level OK")** | `lean/thm1-short-o1m` @ **e65714b7** | **12827** | **12605** | **17729** | NOTS job 3164335 (staged, cold): guard PASS (6 signatures text-identical; elaborated closure identical), check.sh FINAL PASS, all six = [propext, Classical.choice, Quot.sound]; first build, zero fixes |

### Final (both `lean/thm1-short` and `lean/thm2-short` carry this one tree; Lean = e65714b7, later commits docs only)

| theorem | modules | lines | code lines | code delta vs original |
|---|---:|---:|---:|---:|
| **Thm 1 (+ Cor 2(i))**, 4 mains | 66 | 16028 | **12827** | **−1471 (−10.3%)** |
| **Thm 2 (+ Cor 1)**, 2 mains | 74 | 16127 | **12605** | **−3499 (−21.7%)** |
| all six mains | 91 | 22108 | 17729 | −1664 |
| whole library | 95 | 22480 | 17992 | −1665 |

Where the savings come from:
- Thm 2: import pruning and file splits (C1: Thm 2 no longer imports `LemmaX/Moment`, `CondLaw`, `Noise`, `SizeAux`, `Hellinger/Reduction`; the few declarations it used moved to leaves `Dist/LemmaX/{Ell,ModelMass,Retained}.lean`, `Hellinger/FitCent.lean`; Thm 1-only declarations moved to `Dist/LemmaX/Core.lean`, `Scale/Hellinger.lean`); dead code (C2, C3); `gram_floor_one` stated once (C2 LN-3); duplicate helpers (C2 LN-5).
- Thm 1: O1a (the six `Dist/Transfer*` files, 1,108 code lines, and `etaSq_le`/`d_succ_le` deleted; +≈58 for `ThmD/E2Raw.lean` and the hypothesis); dead code; offset by ≈+60 lines of new file headers from the splits.

## Removed / merged / moved declarations (usage evidence)
- Per worker, with grep evidence: `Lean/tasks/SHORT/cleanup/C1.md` (60 moved, 5 deleted, 1 duplicate `continuous_quad` merged), `C2.md` (Thm 2 + Design; LN-1, LN-3, LN-5, LN-7, LN-11, LN-12, LN-15 and Design dead code), `C3.md` (33 dead declarations in LinAlg/Probability/Prior/Posterior), `O1/O1_REPORT.md` (O1a).
- Corrections after the evidence files were written: C2's LN-6 (`Z_expect`) was REVERTED in 33674e75 (did not build), so `Ziv_expect`/`Zi_expect` are unchanged from the original; `B1a_one_le` (`Design/B1.lean`) was deleted by C2 and RESTORED verbatim (paper keeps it as B.1(iii)). LN-14 (explicit c'_IG) was denied by HQ and not done.
- Not done (deferred, optional): W2a branch `lean/short-cleanup-w2a` (ThmD `max_le_iff` ladder, `Size/Tail.lean` placeholder, ≈6 lines; unbuilt), T1 §4 items C2/C3/C7/C9/C10/C11, T2 LN-9/10/13/16/17, Step 3 option (i) (`STEP3_NOTE.md`).
- Paper step ↔ Lean declaration map: `Lean/tasks/SHORT/HANDOFF_MAP.md`.

## Accepted differences between the paper and the Lean (not defects; statements are existential)

The signed statements of the six mains are existential in their constants (`∃ C …`, `∃ n0 …`). The Lean proves them
with its own numerical witnesses, which need not equal the paper's. Recorded so the verifier does not flag them
(manager's instruction, 2026-12-08):

| constant | paper tex | working proof X.md | Lean | where in Lean |
|---|---|---|---|---|
| C_X (core constant) | 10,344 | 12,672 | `LX.Par.C = max (4·(2·C_d + 4 + C_P + Λ)) C_v` with C_d = 34, C_P = C_A′·C_d + 4, Λ = max{32 C_x, 8 C_P, 8B, 48/log 2}, C_v = 2(C_β + 6) (parameter-dependent, X.md l.39). With C_x = 34(A+1)+2, C_P = 136A+208, Λ = 8C_P when 8(M+M′) ≤ 8C_P: **C_X = 7776 + 4896A = 12,672 at A = 1** (requires M+M′ ≤ C_P = 344 there, M, M′ = Lean's bounds on Σμ²/n, Σθ²/n; then C_v ≈ 8,697 < C_X), i.e. Lean follows X.md, not the tex | `SmcBvs/Dist/LemmaX/Constants.lean:116` (via `lemmaX`, `SmcBvs/Dist/LemmaX.lean:235`) |
| C_T (transfer constant) | 4[34(A+7)+8] (= 1,120 at A=1) | — | 4(34(A+9)+2) (= 1,368 at A=1; also `Dist1/Numeric.lean` `etaSq_le`) | `SmcBvs/Dist/Dist1.lean:94` |
| C_⋆ and the other numeric witnesses (onsets n₀, M₀, …) | as in the tex | as in X.md | Lean's own (e.g. `C_⋆² = C_X² + C_X/2 + 1 + C_T`, `Dist1.lean:96`) | `Dist/LemmaX/Constants.lean`, `ThmD/Numeric.lean` |

Each witness is admissible because the statement only asserts existence; the proof structure (which lemma plays which
role) is what the same-proof rule fixes, not the witness values.

## Statement guard notes (for the verifier)
- Baseline `Lean/tasks/SHORT/guard/` copied verbatim from the prep lead's NOTS run (job 3157557, ref
  `lean-thm2-original`, script @ 1f0895ef), not regenerated; manager-approved 2026-12-09.
- `statement_guard.sh --text-only` reports FAIL on `SmcBvs/Design/B2.lean` (a "defhost" file: it hosts definitions the
  mains unfold to). Cause: C2's `gram_floor_one`/`gram_floor` dedup and the deletion of the dead lemma
  `corrMat_eq_submatrix`, `log_ge_one` moved in; no `def`/`structure`/`abbrev` in B2 changed
  (`git diff 854013f3 -- Lean/SmcBvs/Design/B2.lean | grep -E '^[-+].*\b(def|structure|abbrev)\b'` is empty).
  The elaborated guard (mode 3, run on NOTS inside `short_check_job.sh`) is authoritative for defhost files and only
  WARNs on them; its PASS is what counts (manager ruling 2026-12-09).
