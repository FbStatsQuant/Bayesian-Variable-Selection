# Corollary 3 (`cor:coef`) Lean Project — Status

Branch: `lean/cor3`. Base: main `1e29223c` (18 verified mains); `origin/main` is now `daa0cf7f` (protected diff = 0).
Lead: Fable 5.2 on Claude Personal (effort high) since 2026-12-09 ~16:55 CT (was Neon; antigravity quota exhausted).

## Milestones

| Phase | Item | Status | Notes |
|---|---|---|---|
| Setup | Checkout, NOTS checkout `/scratch/fb31/smc_lean/cor3`, `cor3_stage_job.sh`, task docs | **DONE** | `970d2209b` |
| Wave 1 (CP1) | `Cor3/Statement.lean` (5 mains, `sorry`), `Cor3/NonVacuity.lean` (0 `sorry`), `Lean/CP1_cor3.md`, `SmcBvs.lean`, `check.sh` MAINS | **GREEN on NOTS, sent to HQ** | CP1 commit `070efaa8b`; NOTS job 3165929 `base=PASS check=PASS extra=PASS` (checkpoint mode). Awaiting HQ fidelity review. |
| Wave 2 (Helpers) | `Cor3/Norms.lean` (Sonnet), `Cor3/Hellinger.lean` (Astra), `Cor3/PostCond.lean` (Opus) | **AUTHORED, compile loop** | 0 `sorry` in all three, never compiled. Integrated on `lean/cor3`; first NOTS compile job submitted 2026-12-09 ~17:05 CT. |
| Wave 3 (Parts I & II) | `Cor3/PartIa.lean`, `PartIb.lean`, `PartIIa.lean`, `PartIIb.lean` | **PENDING** | Starts when the Wave 2 files compile (their signatures are the interface). |
| Wave 4 (Assembly & Final Gate) | `Cor3/Proof.lean`, merge `origin/main`, NOTS `check.sh` FINAL | **PENDING** | Then report to the manager and STOP. |

## NOTS jobs

| Job | SHA | Label | Result |
|---|---|---|---|
| 3165885 | `3592e930c` | cp1 | FAIL (`NonVacuity.lean` numerals in `Fin (trOV.p n)`) |
| 3165929 | `070efaa8b` | cp1 | PASS (checkpoint mode) |

## Open items carried by Wave 2 (from the worker reports)

- `PostCond.lean` deviations D-PC1 (A5:C(ii) as an upper bound `condWSq`, not the exact trace identity), D-PC2
  (`RnCoef` definition), D-PC3 (mixture inequality keeps `S = ∅`). `R` is existential in `cor_coef_IIb` item 3, so
  these do not touch the statement; the `O_P(1)` proof (Wave 3, II-b) must bound `RnCoef` as defined.
- Not done in `PostCond.lean`: `(H⁻¹)_jj ≤ 1/((n+1)g+1)`, the data-level part of A5:C(iv), `0 < modelNum` on `Ω`,
  the `sy²`-scaled sandwich, relating `RnCoef` to the response-scale bound. These go to Wave 3 (I-b, II-b).
