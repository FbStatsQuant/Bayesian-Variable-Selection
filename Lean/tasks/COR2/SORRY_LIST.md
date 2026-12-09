# Corollary 2 (`cor:many`) `sorry` Ledger (`Lean/tasks/COR2/SORRY_LIST.md`)

Updated: `2026-12-09` (branch `lean/cor2`, verified at `eb700e44` in NOTS job `3164909`).

## Remaining `sorry`s: **0**

All 17 `MAINS` (14 pre-existing + 3 Corollary 2 mains) and all Corollary 2 helper, non-vacuity, and counterexample modules in `Lean/SmcBvs/Cor2/` have `0` `sorry`, `0` `admit`, `0` `native_decide`, and `0` `axiom` declarations, and depend only on `[propext, Classical.choice, Quot.sound]`.

| # | Main declaration (`SmcBvs`) | File & line | Paper label | Status |
|---|---|---|---|---|
| 1 | `SmcBvs.cor_many_dist` | `Lean/SmcBvs/Cor2/Proof.lean:198` | Cor 2(i) (`cor:many`(i), `eq:cor2i`) | **PROVED** (`0` `sorry`, NOTS `3164909` PASS) |
| 2 | `SmcBvs.cor_many_dist_window` | `Lean/SmcBvs/Cor2/Proof.lean:218` | Cor 2(i) threshold companion (`n₀(M)`) | **PROVED** (`0` `sorry`, NOTS `3164909` PASS) |
| 3 | `SmcBvs.cor_many_select` | `Lean/SmcBvs/Cor2/Proof.lean:244` | Cor 2(ii) (`cor:many`(ii)(a)–(b)) | **PROVED** (`0` `sorry`, NOTS `3164909` PASS) |
