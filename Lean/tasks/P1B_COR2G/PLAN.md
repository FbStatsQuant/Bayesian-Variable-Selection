# Phase 1B Plan: Corollary 2G Part I (`lean/p1b-cor2g`)

## Active Holds & Freeze Status
- **Interface Freeze CLEARED:** Theory Pod 1's `LEAN_SKETCH_PART1.md` **v5 (`17d0720a`)** + non-author Astra freeze-gate review `REVIEW_LEAN_SKETCH_V5.md` (`9e4d55de`, **READY-WITH-NOTES**, B1–B4 resolved, acyclic import graph verified). Release order §4.2 is now active.
- **Build/rebase hold STILL ACTIVE (`main` fix pending):** `main` (`051224fe`) fails to build until HQ fast-forwards `lean/fix-main-cor2g` (restoring `wzs_eq`, `lem_IGint_lintegral`, and adding `import SmcBvs.Scale.Hellinger` in `Bridge.lean`). No `desktop_build.sh`, `lake`, `lean`, or NOTS builds until Manager sends the fixed `main` SHA to merge/cherry-pick.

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

### Wave 1 / Track T & Track B (ACTIVE, Authoring-Only)
1. **Track T (`W1-T`, Astra high) — AUTHORED & CHERRY-PICKED (`27e40280`):**
   - `Part1/Tools.lean` (additive): `lemSC_crit_mgf` (Route B, single `1 ≤ varkappa` binder), `lemSC_net_tail`, and `(1.1)` (`scoreSum_orth_eq`, `scoreSum_sq_eq_add_cond`, `scoreSum_union_sq_eq`, `scoreSum_cond_sq_le_union`). Compile-check pending fixed `main`.
2. **Track B:**
   - **W1-B (Opus CP high, running):** standalone `Part1/P1BThresholds.lean` (new constants, `P1BPar`, reduced §2.2 sequences, `CondI`/`CondII` + `exists_nI`/`exists_nII`, scalar `(2.3)`/Sup(b)/Lemma U bounds, `Ksel` family, new-arity `ThetaEps`/`Keps`).
   - **W2-Ad (Astra high, launching now):** NEW `Part1/Adapters.lean` extracting `WaveOne` (`lemBHyp_holds`, `dot_comp_equiv`, `submatrix_mulVec_comp`, `quad_reindex`, `comp_symm_comp`, `sphereNetHyp_holds`, `corrPosDefHyp_of_cp`) from `Bridge.lean` 46–192.
   - **W2-B (next after W1-B completes):** Consolidate W1-B into `Defs.lean`, `Base.lean`, `Thresholds.lean` (including `P1D.ev_log_ge` per note (ii)), and publish frozen `Core.lean` & `RowInst.lean` signatures (`RowSetting`, `DesFacts`, `P1CoreInputs`, `Lem22`, `mkRow`, `mkRow_E0`).
   - **Early §7 Elaboration Check (as soon as `main` fix lands):** Elaborate `X.S0 : Finset (Fin X.p)`, `I.X.μ`, and both `RowSetting` and `RedSetting` constructors before releasing `C`, `D`, `S`, `R` compile claims (authoring of `C` starts after B publishes the corrected `Lem22`, row inputs, and constructor signatures).

### Wave 3 — Track C (`Core.lean`)
- After B publishes the corrected `Lem22`, `P1CoreInputs`, and constructor signatures: `good`, `lem2_1` (`7e^{-t}`), `lem2_2`, `lem2_2_E4`, shared `K11`/`ell_pos`/`log_ell`/`nu_eq`/`BF_pos`/`D11` (ratio form), `aSup`, `UpsK`, `UpsK_nonneg`, `UpsK_measurable`, `lemSup_a/b/b'/b''/c`.

### Wave 4 — Parallel: Track D (`Dist.lean`), Track S (`Select.lean`), Track R (`RowInst.lean`)
- **Track D:** Draw layer (`RedSetting`, event-conditional `D8` per B2), `piw`, `GS`, `step4`, `An_le`, new `step5`, `far*`, `good_slice`, `propXw` (`7+1 ≤ 10`), `window` migration.
- **Track S:** `P1SelAt` over `RowSetting` (`notExc`, size-only `post_le`, `signal`, `Q_ge_RS`, `ridge_up` using `(toP1Par pp hv).q n`, `pyth`, `sqrtV`, `NS_le_Pe`), `NII` + `exists_nII`, `Stand`, `lemU`, `under_bound`, `super_bound`, `lem3_5_tail` (keeping `log_rN`), new-arity `ThetaEps`/`Keps`, `cor2g_part1_select_reduced`.
- **Track R:** Concrete row quantities + lemmas (`candRes_mgf`, `candRes_sq_int`, `E3_mono`, `noexc_of` per note (ii)), `mkRow`, `WTF`/`WJF` corollary of `(1.1)`, `coreInputs_mkRow`, `mkRow_E0`.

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
