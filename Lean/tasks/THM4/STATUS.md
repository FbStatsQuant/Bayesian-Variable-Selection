# Theorem 4 (`thm:smc`) Lean Project — Status

Branch: `lean/thm4` (seeded at `9ed6ca0c`, merged `origin/main @ 1e29223c9` at `1a884ec6b`)
Last updated: 2026-12-09 18:20 CT (lead now Fable 5.2 on Claude Personal)

## Milestones

| Phase | Item | Status | Notes |
|---|---|---|---|
| Setup & NOTS | Checkout `lean/thm4`, merge `origin/main @ 1e29223c9` (`27` MAINS union in `check.sh`), NOTS `/scratch/fb31/smc_lean/thm4/` | **DONE** | `1a884ec6b` merged `origin/main @ 1e29223c9` (`18` MAINS green on NOTS `3165473`); Step A verified `9078 jobs` (`exit=0`) on NOTS Job `3165857` |
| CP1 | Split `Statement.lean` (0 `sorry`) + `Proof.lean` (9 `sorry` stubs) + `CP1_thm4.md` + `PLAN.md` | **FROZEN (`8b11d70b` / `main @ b3abd990`)** | Fable CP 5/5 PASS (`0` blockers); `Statement.lean` (751 lines, CRLF preserved) & 9 `Proof.lean` theorem headers locked byte-identical |
| Integrated (0 `sorry`) | `AnalyticHelpers` (614), `AbstractCltCore` (1,242), `RandomCalibCore` (256), `PosteriorOrderCore` (369), `WorstCaseCore` (1,063), `Positive` (336), `AbstractStreamCore` (616), `AbstractFeynmanKac` (2,512), `ReversibilityCore` (1,964), `ListCatCore` (760), `WorstCase` (1,334), `Invariance` (1,085), `Part123Bridge` (585), `RandomGuardBridge` (969), `Part5Bridge` (1,450) | **INTEGRATED (15 modules, 15,155 LOC, 0 `sorry`)** | `Part123Bridge`, `RandomGuardBridge` (request `r01`, 18:09 CT) and `Part5Bridge` (request `r05`, 18:18 CT) built clean in warm NOTS job `3168043`; `Invariance` in `3165935`; `WorstCase` in `3165857`; all 15 wired in `SmcBvs.lean` (+ 751 LOC frozen `Statement.lean`). `NormalBridge` also compiles but is redundant with `Part5Bridge` and is not integrated |
| Wave 3 compile-fix | `Structure` (2,783), `StreamMachine` (1,399) | **IN PROGRESS (warm NOTS queue `thm4_iter2`, job `3168043`)** | `r01` 18:09 CT: `Structure` 22 errors (two Opus CP fixers on disjoint halves; first half done), `StreamMachine` 3 errors (one Opus CP fixer) |
| Wave 4 | `GlueBackward` (907), `GlueKernel` (260), `GlueStreams` (215), `GlueRuns` (152), `MainFixed` (194), `MainRandom` (250), `Proof.lean` 9 one-line bodies; then cold NOTS `check.sh` FINAL on merged tree (`27` MAINS) | **ALL WRITTEN, NOT YET COMPILED** | Blocked on the three Wave 3 modules above (imports). Map: `WAVE4_ASSEMBLY.md`. `Proof.lean` diff vs frozen = 3 imports + 9 body lines |
