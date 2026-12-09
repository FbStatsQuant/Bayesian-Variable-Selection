# Phase 1B Plan: Corollary 2G Part I (`lean/p1b-cor2g`)

## Active Holds
1. **Narrow start hold (Pod 1 v4 freeze):** Full parallel split waits for Theory Pod 1's `LEAN_SKETCH_PART1.md` v4 resolving blockers B1 (standing row bounds `hpA`, `hS0`, `hmbar1`, `hmbar2`), B2 (event-conditional `D8` in density inputs), B3 (acyclic imports & Bridge adapters), B4 (single selection-record representation + `notExc` + posterior domination family), plus N1–N3, after non-author re-check.
2. **Build/rebase hold (`main` fix pending):** `main` (`051224fe`) currently fails to build because Thm 1/2 short cleanup deleted two shared lemmas used by Cor 2G (`wzs_eq` in `Design/LDes.lean` and `lem_IGint_lintegral` in `Posterior/Conjugacy.lean`). No `desktop_build.sh`, `lake`, `lean`, or NOTS builds until Manager supplies the fixed `main` SHA to cherry-pick.

## Wave Schedule

### Wave 1 — Narrow Start (ACTIVE, Authoring-Only)
- **W1-T (Track T — Astra high):** `Lean/SmcBvs/Cor2G/Part1/Tools.lean` (additive):
  - `lemSC_net_tail`: half-net tail bound `P(‖W‖² > 8ϰx) ≤ 5^d exp(-x + 9b³x^{3/2}/√n)` for `1 ≤ d`, `1 ≤ ϰ`, `0 < x`, `√(2x) ≤ √n/(4b)`.
  - `lemSC_crit_mgf` (Route B from `lemSC_trunc_mgf` at `λ = (1 - d/R²)/vkR`): power `1/ϰ` truncated moment `≤ 2 exp(24b³R³/√n) (4eR²/d)^{d/2}`; single `hvk : 1 ≤ varkappa` binder (per N2).
  - Paper `(1.1)` (`section OrthScore`): `scoreSum_orth_eq` (orthogonal invariance via `O = Λ' Corr(x_D) Λᵀ`, no inverse needed, empty-safe), `scoreSum_sq_eq_add_cond` (`‖W_D‖² = ‖W_A‖² + ‖W_{D|A}‖²`), `scoreSum_union_sq_eq`, and `scoreSum_cond_sq_le_union` (`‖W_{S₀∪J|S₀}‖² ≤ ‖W_{S₀∪J}‖²`).
- **W1-B (Track B low-level — Opus CP high):** NEW standalone additive module `Lean/SmcBvs/Cor2G/Part1/P1BThresholds.lean` (importing only `SmcBvs.Cor2G.Part1.Thresholds`):
  - §1 New/changed constants (`p1b_CW`, `p1b_CR`, `p1b_Cq`, `p1b_rhou`) and positivity/lower-bound lemmas.
  - §2 `P1BPar` and projections for surviving §2.1 & §3.1 constants (dropping `lam`, `Gam`, `CA`, `vkn`, `om`, `lam2`).
  - §3 Reduced §2.2 sequences (`q`, `dn`, `j1`, `rhon`, `eps1`, `eps2`, `eps1Star`, `eps2Star`, `eps3Star`, `Dn`, `hnSeq`, `sign`, `qSup`) and endpoint monotonicity.
  - §4 `CondI` (conditions (a)–(e)), `ev_CondI`, `exists_nI`, scalar `(2.3)` `sq_add_le_add_hn`, Lemma 2.1 radius `xd_le_CR_sq`, Sup(b) scalar facts (`qSup_rpow_vk_le`, `exp_s_mul_qSup_le`, `Cq_mul_rNKappa_le_one`, `rNKappa_le_one`, `inv_sq_le_rNKappa`, `log_rNKappa`).
  - §5 `CondII` (conditions (II-1), (II-2)), `ev_CondII`, `exists_nII`, N3 direct-to-`cc` margins (no `ccp`), Lemma U scalar noise/rate bounds.
  - §6 `Ksel` family + `sum_tail_le_Ksel` + `KselMax` + `rpow_sum_le`, and NEW-arity common selection witnesses `ThetaEps`, `Keps` (memo §3: taking `ε s A cψ κbar varkappa`, independent of `cw`) + `tail_le_third` (`16 exp(ρ_w) K Θ^{-2/3} ≤ ε/3`).

### Hold Gate A — Main Fix Cherry-Pick & Wave 1 Compile Verification
- Cherry-pick Manager's fix commit for `wzs_eq` / `lem_IGint_lintegral` onto `lean/p1b-cor2g`.
- Compile-verify `Part1/Tools.lean` and `Part1/P1BThresholds.lean` (desktop single-file `desktop_build.sh lean` or NOTS `smclean-p1bc2g-*`).

### Hold Gate B — Pod 1 v4 Interface Freeze
- Receive `LEAN_SKETCH_PART1.md` v4 (B1–B4, N1–N3 resolved + non-author re-check passed).
- Reconcile exact module layering (`Base` / `Core` / `RowInst` / adapter placement) with v4 before releasing Wave 2.

### Wave 2 — Track B Interface Freeze (`Base` + `Core` Signatures)
- Freeze `Base` and `Core` signatures (`RowSetting` with restored standing bounds B1, `RowDesFacts`, `P1CoreInputs`, `P1SelAt` interface per B4, adapter extraction per B3), integrating `P1BThresholds.lean` cleanly.

### Wave 3 — Parallel: Track C (`Core`) + Track R (`RowInst`)
- **Track C:** `good`, `lem2_1` (`7e^{-t}`), `lem2_2` (`E0`–`E3'`, `E4'`, `E5'`), `lemSup_a/b/c`.
- **Track R:** Concrete row setting, `P1CoreInputs` (`SCnetT`, `SCcritJ`, `WJ_le_WT`), concrete `E0` projections (`N1`), split `inputs_mkRed`.

### Wave 4 — Parallel: Track D (`Dist` / `PostResid`) + Track S (`Select` / `Bridge`)
- **Track D:** Draw layer (`RedSetting`, event-conditional `D8` per B2), new `step5`, `propXw` (`7+1 ≤ 10`), `window` migration, remove Steps 2–3.
- **Track S:** `P1SelAt`, `NII`, `lemU`, `lem3_5`, `under_bound`/`super_bound`, new-arity `ThetaEps`/`Keps` in `Select.lean` & `Bridge.lean`.

### Wave 5 — Track I (`SelInst` / `SelResid`)
- Implement `signal` (from `D6_of`/`gramE2_of`/`floor_of` with `SmallSetFloorKappa`), `ridge_up`, `NS_le_Pe`; remove `CoreIn`, `good_compl_le`, `tier1_part`, `WGF`, `SCbG_of` duplication.

### Wave 6 — Track F (Final Verification Gate)
- Verify `Statement.lean` and `Proof.lean` byte-identical to `lean-cor2g-original`.
- Update `LEDGER.md` via `Lean/scripts/lean_length.py`.
- Run `Lean/scripts/check.sh` in FINAL mode on NOTS (`smclean-p1bc2g-final`, staged `/tmp`, `--mem=64G`).
- Push `lean/p1b-cor2g`, report branch + SHA + log + line ledger, and STOP (no tags).
