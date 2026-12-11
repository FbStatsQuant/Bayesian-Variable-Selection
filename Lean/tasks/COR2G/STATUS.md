# Corollary 2G Lean Project — Status

Branch: `lean/cor2g`
NOTS checkout: `/scratch/fb31/smc_lean/cor2g/` (synced to `origin/lean/cor2g` HEAD with warm oleans)
Owner overnight deadline: 2026-12-08 → 2026-12-09 morning — **MET (all 8 mains compiled & FINAL-mode `check.sh` PASSED at 05:06 CST)**.

## Milestones

| Phase | Item | Status | Notes |
|---|---|---|---|
| Setup | Checkout `lean/cor2g` @ `9d65963a`, shared scripts, `BRIEF/PLAN/STATUS` | DONE | Includes overnight order, `05ec9c12` CP-B crosswalk, Neon + Fable 5.2 gate |
| CP1 | `Lean/SmcBvs/Cor2G/Statement.lean` + `Lean/CP1_cor2g.md` + Astra read (9/10) | **SIGNED** | HQ signed at `33887b1f`; NOTS `3157493` `check.sh --allow-sorry` PASSED; all 3 HQ doc conditions satisfied |
| Layer 0–1 | `Part1/{Defs,Thresholds,Tools,Dist,Select}`, `Part2/{Defs,ChiSquareDensity,FGReductions,FamilyFG,FamilyFJ}`, `DetFacts`, `CapPosterior`, `GenericProb`, `RefAndTransfer` | **DONE (0 `sorry`)** | All 14 files compiled clean on NOTS `3160397`; includes Astra CP-B `s₀ ≤ q` fix on `lemE3_ii` |
| Layer 2–4 | `Part1/{Bridge,DistInst,SelInst,PostResid,SelResid}`, `Part2/{FGKernelStep,FGStepRep,Bridge}` | **DONE (0 `sorry`)** | All 8 bridging/discharge files compiled clean on NOTS `3160397`; all 8 mains unconditional |
| Final wiring | `Cor2G/Statement.lean` (CP1 lines 1–223) + `Cor2G/Proof.lean` (8 byte-identical CP1 headers) + `SmcBvs.lean` | **DONE (0 `sorry`)** | Byte-identical to signed CP1 `33887b1f`; zero `variable` blocks or hidden instances |
| Final `check.sh` | `Lean/scripts/check.sh` FINAL mode (NOTS job `3160397`) | **PASS** | `Build completed successfully (9049 jobs)`, `0` sorry/admit/native_decide/axiom, all 14 `MAINS` = `[propext, Classical.choice, Quot.sound]`; log `/scratch/fb31/smc_lean/logs/cor2g-final-3160397.log` |
| CP3 Audits | 2 independent Codex audits (`gpt-6.2-sol` high + `gpt-6.2-astra` high) | **DONE** | Both PASS Gate 1 (statement fidelity) & Gate 2 (soundness, 0 forbidden constructs across all 24 files). Sol's Gate 4 (`check.sh` log recording + `PLAN.md` count `23→24` + `mkdir -p .lake`) closed here. Astra's Gate 3 Hoeffding provenance note (Mathlib `HasSubgaussianMGF` per `LEAN_HANDOFF.md` §4.4 vs in-house fallback) documented in `PLAN.md` and flagged to Manager; Gamma `(A4.2)` is proved in-house. Zero Fable consulted. |
| Freeze | Tag `lean-cor2g-original` (provenance now in `Lean/ARCHIVE_TAGS.md`) | **NOT DONE (per owner order)** | Stopped at final report; Manager launches fresh Neon + Fable 5.2 verifiers, and HQ freezes on their PASS. |
