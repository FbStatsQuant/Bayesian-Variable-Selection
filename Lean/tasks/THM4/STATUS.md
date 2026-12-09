# Theorem 4 (`thm:smc`) Lean Project — Status

Branch: `lean/thm4` (seeded at `9ed6ca0c`, merged `origin/main @ 1e29223c9` at `1a884ec6b`)
Last updated: 2026-12-09 17:05 CT (lead now Fable 5.2 on Claude Personal)

## Milestones

| Phase | Item | Status | Notes |
|---|---|---|---|
| Setup & NOTS | Checkout `lean/thm4`, merge `origin/main @ 1e29223c9` (`27` MAINS union in `check.sh`), NOTS `/scratch/fb31/smc_lean/thm4/` | **DONE** | `1a884ec6b` merged `origin/main @ 1e29223c9` (`18` MAINS green on NOTS `3165473`); Step A verified `9078 jobs` (`exit=0`) on NOTS Job `3165857` |
| CP1 | Split `Statement.lean` (0 `sorry`) + `Proof.lean` (9 `sorry` stubs) + `CP1_thm4.md` + `PLAN.md` | **FROZEN (`8b11d70b` / `main @ b3abd990`)** | Fable CP 5/5 PASS (`0` blockers); `Statement.lean` (751 lines, CRLF preserved) & 9 `Proof.lean` theorem headers locked byte-identical |
| Integrated (0 `sorry`) | `AnalyticHelpers` (614), `AbstractCltCore` (1,242), `RandomCalibCore` (256), `PosteriorOrderCore` (369), `WorstCaseCore` (1,063), `Positive` (336), `AbstractStreamCore` (616), `AbstractFeynmanKac` (2,512), `ReversibilityCore` (1,964), `ListCatCore` (760), `WorstCase` (1,334), `Invariance` (1,085) | **INTEGRATED (12 modules, 12,151 LOC, 0 `sorry`)** | `Invariance` (Lemmas 3–4) verified `exit=0` in NOTS Job `3165935` on `83f1ab8c2`; `WorstCase` verified in NOTS Job `3165857`; all 12 wired in `SmcBvs.lean` (+ 751 LOC frozen `Statement.lean`) |
| Wave 3 NOTS batches | `Structure` (2,565), `StreamMachine` (1,399), `Part5Bridge` (1,450), `NormalBridge` (230), `Part123Bridge` (585), `RandomGuardBridge` (969) | **IN PROGRESS (NO desktop builds)** | `Structure` failed NOTS `3165935` (104 errors) → `Astra 3H-fix` running; the other five are in NOTS Job `3166385` (`w3s3b`) on `83f1ab8c2` |
| Wave 4 | Glue (`GlueBackward` GAP-1..4 = Lemma 0 at trace level, critical path; `GlueKernel` GAP-5/6; `GlueStreams` GAP-8/9; `GlueRuns` GAP-7) + `MainFixed`/`MainRandom` + `Proof.lean` 9 bodies; then NOTS `check.sh` FINAL on merged tree (`27` MAINS) | **IN PROGRESS (staffed 17:25 CT)** | Assembly map `WAVE4_ASSEMBLY.md` (9 gaps: 1 hard, 3 moderate, 5 routine; ~1,200 LOC; no false statement found). Workers: `CT Opus 4B` (backward), `CT Sonnet 4C` (kernel), `CP Opus 4D` (streams), `CP Opus 4E` (runs + mains + bodies). NOTS unreachable from desktop since ~17:06 CT; job `3166385` result pending |
