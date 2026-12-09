# Corollary 3 (`cor:coef`) Lean Project — Status

Branch: `lean/cor3`. Base: main `1e29223c` (18 verified mains); `origin/main` is now `daa0cf7f` (protected diff = 0).
Lead: Fable 5.2 on Claude Personal (effort high) since 2026-12-09 ~16:55 CT (was Neon; antigravity quota exhausted).
Updated: 2026-12-09 17:52 CST.

## Milestones

| Phase | Item | Status | Notes |
|---|---|---|---|
| Setup | NOTS checkout, stage job, task docs | **DONE** | `970d2209b` |
| Wave 1 (CP1) | 5 mains + witnesses + `CP1_cor3.md` | **SIGNED WITH CONDITIONS (HQ, 12-09)** | Signed at `070efaa8b` (`Statement.lean` blob `c79db2bf`); 5 headers FROZEN. Cold job 3165929 PASS (checkpoint mode). |
| CP1 delta | 6th main `cor_coef_IIa_transfer` | **FROZEN by HQ (12-09, at `0e292af7a`, header only)** | Conditions 1–4 and the comment-only fix recorded in `CP1_cor3.md`. |
| Wave 2 (Helpers) | `Norms`, `Hellinger`, `PostCond` | **COMPILE (warm job)** | 9 errors on first compile, one fix round each (FIX-Norms Sonnet, FIX-Hellinger Opus, PostCond author Opus). 0 `sorry`. |
| Wave 3 (Parts) | `PartIa` (Astra), `PartIIa` (Astra) | **COMPILE (warm job), 0 `sorry`** | `PartIa` first try; `PartIIa` one one-token fix by the lead (`zero_le _` → `zero_le`). |
| Wave 3 (Parts) | `PartIb` (Opus CT), `PartIIb` (Opus CT) | **AUTHORING** | Launched ~17:10 CST from `0e292af7a`. |
| Wave 4 (Assembly) | `Cor3/Proof.lean`: 6 mains, CP1 headers byte for byte (checked by script against `070efaa8b` / `0e292af7a`) | **4 of 6 PROVED** | Warm job r07, `check.sh --allow-sorry`: `cor_coef_Ia`, `cor_coef_IIa_transfer`, `cor_coef_IIa`, `cor_coef_IIa_window` = 3 standard axioms; `cor_coef_Ib`, `cor_coef_IIb` still `sorry`. `Statement.lean` keeps the definitions only. |
| Final gate | `cor3_transfer_witness`, merge `origin/main`, cold NOTS `check.sh` FINAL | **PENDING** | Every job must end before 08:00 CST 12-10. Then report to the manager and STOP. |
| Theory locks | `Lean/tasks/COR3/THEORY_LOCKS.md` | **DONE, sent** | `b38e2203b`; Theory Pod 5 briefed with it. Tell the Theory manager at the Cor 3 Lean freeze. |

## NOTS

- Reach NOTS as `ssh -J owls nots` (desktop port 22 times out). Astra/Codex is OUT until 12-16: Opus/Sonnet only.
- Warm iteration job `smclean-cor3-iter` 3167567 (4 h walltime from 17:18 CST, 40 min idle exit): compile round trip
  about 30 s via `Lean/scripts/nots/cor3_iter_req.sh`. Usage: `Lean/scripts/nots/ITER_JOB_USAGE.md`.

| Job | SHA | Label | Result |
|---|---|---|---|
| 3165885 | `3592e930c` | cp1 (cold) | FAIL (`NonVacuity.lean` numerals) |
| 3165929 | `070efaa8b` | cp1 (cold) | PASS (checkpoint mode) |
| 3166383 | `74ba86d23` | w2a (cold) | CANCELLED after 32 min in the build step; superseded by the warm job |
| 3167786 | n/a | clean | 1-core cleanup of `/tmp/smclean-cor3-3166383` on `bc12u33n3` |
| 3167567 | `dda43efae` + overlays | iter (warm) | r01–r07 served; r07 = full build + `check.sh --allow-sorry` PASS with 2 `sorry` |

## Open items carried by Wave 2 (from the worker reports)

- `PostCond.lean` deviations D-PC1 (A5:C(ii) as an upper bound `condWSq`, not the exact trace identity), D-PC2
  (`RnCoef` definition), D-PC3 (mixture inequality keeps `S = ∅`). `R` is existential in `cor_coef_IIb` item 3, so
  these do not touch the statement; the `O_P(1)` proof (W3-IIb) must bound `RnCoef` as defined.
- Not done in `PostCond.lean`: `(H⁻¹)_jj ≤ 1/((n+1)g+1)`, the data-level part of A5:C(iv), `0 < modelNum` on `Ω`,
  the `sy²`-scaled sandwich, relating `RnCoef` to the response-scale bound. Assigned to W3-Ib / W3-IIb as needed.
