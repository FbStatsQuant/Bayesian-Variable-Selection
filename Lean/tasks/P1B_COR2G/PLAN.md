# Phase 1B Plan: Corollary 2G Part I (`lean/p1b-cor2g`)

## Active Holds & Freeze Status
- **Interface Freeze CLEARED:** Theory Pod 1's `LEAN_SKETCH_PART1.md` **v5 (`17d0720a`)** + non-author Astra freeze-gate review `REVIEW_LEAN_SKETCH_V5.md` (`9e4d55de`, **READY-WITH-NOTES**, B1–B4 resolved, acyclic import graph verified). Release order §4.2 is active.
- **Build/rebase hold CLEARED:** Fixed `origin/main` (`1e29223c`, 18 MAINS) merged into `lean/p1b-cor2g`. Bottom-up NOTS verification (`smclean-p1bc2g-b7`: `Defs`, `Base`, `Thresholds`, `Tools`, `Adapters`, `Core`, `RowInst`, including B's §7 `ElabCheck`) runs now.

## v5 §4.1 Acyclic Module Graph & Import Lists
Topological order (15 modules under `SmcBvs.Cor2G` + `Part1/`):
`Defs, Base, Thresholds, Tools, Adapters, Core, RowInst, Dist, Select, Bridge, DistInst, SelInst, PostResid, SelResid, Proof`

| Module | Exact `Part1` / Cor2G / External Imports |
|---|---|
| `Defs` | `Statement` |
| **`Base`** | `Defs` |
| `Thresholds` | `Base` |
| `Tools` | `Defs`, `Probability.Gaussian`, `Design.LDes`, `Design.BR` |
| **`Adapters`** | `Tools`, `GenericProb`, `DetFacts` |
| **`Core`** | `Base`, `Thresholds`, `Posterior.ClosedForm` |
| **`RowInst`** | `Core`, `Adapters`, `Tools`, `DetFacts`, `LinAlg.Spectral` |
| `Dist` | `Core`, `Hellinger.Reduction`, `Posterior.ClosedForm` |
| `Select` | `Core`, `Posterior.ClosedForm` |
| `Bridge` | `Adapters`, `Thresholds`, `Dist`, `Select`, `CapPosterior`, `DetFacts`, `GenericProb`, **`Scale.Hellinger`** *(from `lean/fix-main-cor2g`)* |
| `DistInst` | `Bridge`, `RowInst` |
| `SelInst` | `Bridge`, `RowInst` |
| `PostResid` | `DistInst`, `Posterior.GaussInt` |
| `SelResid` | `SelInst` |
| `Proof` | `Statement`, `PostResid`, `SelResid`, `Part2.Bridge` |

## Non-Blocking Notes from `REVIEW_LEAN_SKETCH_V5.md` (`9e4d55de`)
1. **(i) `SmcBvs.ThmS.FD.Chi` in `Tools.lean`:** Only needed if SC(c) took Route A. Track T used **Route B** (`27e40280`), so this extra import is **not needed**.
2. **(ii) Private proof ownership:** Move `candRes_mgf`, `candRes_sq_int`, `E3_mono`, and `noexc_of` with their row callers into `RowInst.lean`; move `P1D.ev_log_ge` into `Thresholds.lean`.
3. **(iii) Window spelling in `ridge_up`:** Spell `qw pp n` as `(toP1Par pp hv).q n`.

## Wave Schedule (v5 §4.2 Release Order)

### Wave 1–2 / Track T & Track B (COMPLETED & NOTS PASS at `3165847`)
1. **Track T (`W1-T`, Astra high):** `Part1/Tools.lean` (`lemSC_crit_mgf`, `lemSC_net_tail`, `scoreSum_*`). Fixed `lemSC_net_tail` line 2083 (`338fb1835`), **NOTS PASS** (`3165847`).
2. **Track B (`W1-B`, `W2-Ad`, `W2-B`):** `Defs.lean`, `Base.lean`, `Thresholds.lean`, `Adapters.lean`, `Core.lean` sigs & §7 `ElabCheck`, `SIGNATURES.md` (`P1BThresholds.lean` §§5–6 preserved at `ff5ca657`). Fixed `le_or_gt` & `ev_CondI` (`338fb1835`), **NOTS PASS** (`3165847`, incl. §7 `ElabCheck`).

### Wave 3 — Track C (`Core.lean`, ACTIVE) & Track R (`RowInst.lean`, NOTS PASS)
- **Track R (`W3-R`, Astra high):** `RowInst.lean` (`mkRow`, `coreInputs_mkRow`, `mkRow_E0`, SC instances, `WTF`/`WJF`) — **NOTS PASS** (`3165847`).
- **Track C (`W3-C`, Opus CP high, ACTIVE):** `good`, `lem2_1` (`7e^{-t}`), `lem2_2`, `lem2_2_E4`, shared `K11`/`ell_pos`/`log_ell`/`nu_eq`/`BF_pos`/`D11`/`D11_mul`, `aSup`, `UpsK`, `UpsK_nonneg`, `UpsK_measurable`, `lemSup_a/b/b'/b''/c`.

### Wave 4 — Parallel (ACTIVE): Track D (`Dist.lean`) & Track S (`Select.lean`)
- **Track D (`W4-D`, Opus CP high, ACTIVE):** Draw layer (`RedSetting`, event-conditional `D8` per B2), `piw`, `GS`, `step4`, `An_le`, new `F2` + `step5`, `far*`, `good_slice`, `propXw` (`7+1 ≤ 10`), `window` migration, `cor2g_part1_dist_reduced`.
- **Track S (`W4-S`, Astra high, ACTIVE):** Unified `P1SelAt` over `RowSetting` (`notExc`, size-only `post_le`, `signal`, `Q_ge_RS`, `ridge_up` using `(toP1Par pp hv).q n`, `pyth`, `sqrtV`, `NS_le_Pe`), `NII` + `exists_nII`, `Stand`, `lemU`, `under_bound`, `super_bound`, `lem3_5_tail` (keeping `log_rN`), new-arity `ThetaEps`/`Keps`, `cor2g_part1_select_reduced`.

### Wave 5 — Bridge Integration (Density + Selection Splits)
- Merge D's density edits (`mkP1Par`, `P1DistInstantiation`, `cor2g_part1_dist_impl_of_inst`) and S's selection edits (`mkSelPar`, `P1SelInstantiation`, `selInputsOf`, `ThetaEps`/`Keps` arities, `cor2g_part1_select_impl_of_inst`) into `Bridge.lean` (removing `WaveOne` now in `Adapters.lean`, keeping `import SmcBvs.Scale.Hellinger`).

### Wave 6 — Parallel: Track D′ (`DistInst.lean`, `PostResid.lean`) + Track I (`SelInst.lean`, `SelResid.lean`)
- **Track D′:** `mkRed` extending `mkRow`, `PostFacts`, `P1DistPostResidual`, `inputs_mkRed`, `p1DistInstantiation_of_residual`, `PostResid` closure.
- **Track I:** Move `NSF`, `DelF`, `ycV_eq_smul`, `Qscore_smul`, `QSr_eq_QF`, `RSr_eq`, `sqrtV_of`, coordinate/`E₂` args from `SelResid` to `SelInst`; `post_le` transport to `X.ell`; constructors of `signal` (with `SmallSetFloorKappa`), `ridge_up`, `NS_le_Pe`; remove `CoreIn`/`good_compl_le`/`tier1_part`/`WGF`/`SCbG_of` and `DistInst` import from `SelResid`.

### Wave 7 — Track F (Final Gate)
- Verify `Statement.lean` (`ec25595fce70dc5b695651ae826190a602bf1f3e`) and `Proof.lean` (`4e0aec1b620f6a9dc11d3eaddddae00eed43a2c9`) byte-identical to `lean-cor2g-original`.
- Update `LEDGER.md` via `Lean/scripts/lean_length.py`.
- Run `Lean/scripts/check.sh` FINAL mode on NOTS (`smclean-p1bc2g-final`, staged `/tmp`, `--mem=64G`).
- Push `lean/p1b-cor2g`, report branch + SHA + log + line ledger, and STOP (no tags).
