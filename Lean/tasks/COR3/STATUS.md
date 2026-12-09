# Corollary 3 (`cor:coef`) Lean Project — Status

Branch: `lean/cor3`. Base: main `1e29223c` (18 verified mains); `origin/main` is now `daa0cf7f` (protected diff = 0).
Lead: Fable 5.2 on Claude Personal (effort high) since 2026-12-09 ~16:55 CT (was Neon; antigravity quota exhausted).
Updated: 2026-12-09 ~17:50 CT.

## Milestones

| Phase | Item | Status | Notes |
|---|---|---|---|
| Setup | Checkout, NOTS checkout `/scratch/fb31/smc_lean/cor3`, `cor3_stage_job.sh`, task docs | **DONE** | `970d2209b` |
| Wave 1 (CP1) | `Cor3/Statement.lean` (5 mains, `sorry`), `Cor3/NonVacuity.lean` (0 `sorry`), `Lean/CP1_cor3.md` | **SIGNED WITH CONDITIONS (HQ, 12-09)** | Signed at `070efaa8b`, `Statement.lean` blob `c79db2bf`; the 5 headers are FROZEN. NOTS job 3165929 PASS (checkpoint mode). |
| CP1 delta | 6th main `cor_coef_IIa_transfer` (HQ ruling on D-C3-5: add, do not change) | **SENT to HQ, pending freeze** | `0e292af7a`; `CP1_cor3.md` §1.2, row 36, D-C3-11, D-C3-12; conditions 1–4 recorded. Not yet compiled (NOTS down). |
| Wave 2 (Helpers) | `Cor3/Norms.lean` (Sonnet), `Cor3/Hellinger.lean` (Astra), `Cor3/PostCond.lean` (Opus) | **AUTHORED, compile loop** | 0 `sorry`, never compiled. NOTS job 3166383 (`w2a`, at `74ba86d23`) was running when NOTS became unreachable (~17:15 CT). |
| Wave 3 (Parts) | `PartIa.lean` (Astra), `PartIb.lean` (Opus CT), `PartIIa.lean` (Astra; transfer + both signed II-a mains), `PartIIb.lean` (Opus CT) | **AUTHORING** | Launched ~17:45 CT in worktrees from `0e292af7a`; each proves `Cor3.coef_*` with the verbatim main statement. |
| Theory locks | `Lean/tasks/COR3/THEORY_LOCKS.md` for Theory Pod 5 (manager order) | **IN PROGRESS** | Sonnet chore; due to the Theory manager within the hour. |
| Wave 4 (Assembly & Final Gate) | `Cor3/Proof.lean`, `cor3_transfer_witness`, merge `origin/main`, NOTS `check.sh` FINAL | **PENDING** | Every job must end before 08:00 CST 12-10. Then report to the manager and STOP. |

## NOTS

- **Unreachable from the desktop since ~17:15 CT** (ssh timeout); the manager is escalating.
- Overnight guideline (manager, until ~08:00 CST 12-10): ~10 concurrent 16-core Lean jobs department-wide; one job per
  independent module group; no duplicates; clean up build trees.
- `Lean/scripts/nots/cor3_iter_job.sh` (warm iteration job: stage once, serve queued compile requests) is on the
  branch; not yet installed or submitted.

| Job | SHA | Label | Result |
|---|---|---|---|
| 3165885 | `3592e930c` | cp1 | FAIL (`NonVacuity.lean` numerals in `Fin (trOV.p n)`) |
| 3165929 | `070efaa8b` | cp1 | PASS (checkpoint mode) |
| 3166383 | `74ba86d23` | w2a (helpers, first compile) | unknown (NOTS unreachable) |

## Open items carried by Wave 2 (from the worker reports)

- `PostCond.lean` deviations D-PC1 (A5:C(ii) as an upper bound `condWSq`, not the exact trace identity), D-PC2
  (`RnCoef` definition), D-PC3 (mixture inequality keeps `S = ∅`). `R` is existential in `cor_coef_IIb` item 3, so
  these do not touch the statement; the `O_P(1)` proof (W3-IIb) must bound `RnCoef` as defined.
- Not done in `PostCond.lean`: `(H⁻¹)_jj ≤ 1/((n+1)g+1)`, the data-level part of A5:C(iv), `0 < modelNum` on `Ω`,
  the `sy²`-scaled sandwich, relating `RnCoef` to the response-scale bound. Assigned to W3-Ib / W3-IIb as needed.
