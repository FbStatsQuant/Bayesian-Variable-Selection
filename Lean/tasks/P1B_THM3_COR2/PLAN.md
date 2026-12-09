# Phase 1B Pod Plan: Theorem 3 + Corollary 2 (`lean/p1b-thm3-cor2`)

> **SCOPE CUT (HQ via Manager, 2026-12-09): B3 ONLY** (workstreams 2 and 3 below are void). B3 body follows the memo at `a95c7515`: `TS.PD.markov_real` applied to `h.outerExpLE_comp n hE` at 1/2 with the failure set of the statement. Then NOTS `check.sh` FINAL, report, STOP.

## Workstreams (in strict order)

### 0. Setup & Locks (`W0`)
- Checkout `lean/p1b-thm3-cor2` from `origin/lean/p1b-thm3-cor2` (`daa0cf7f`).
- Verify byte-identical locks against `lean-thm3-original` (`ThmM/Statement.lean`, `ThmM/Proof.lean` `thm_mis` header sha256 `f327c3b7…`) and `lean-cor2-original` (`Cor2/Statement.lean`, `Cor2/Proof.lean`).
- Verify zero cross-branch consumer conflicts across `origin/main` and open `lean/*` branches (`thm4`, `cor3`, `p1b-cor2g`, `p1b-thm12`).
- Record baseline `Lean/scripts/lean_length.py` counts and send start note + B1 feasibility verdict to Manager.

### 1. B3 — Corollary 2(ii)(b) (`Lean/SmcBvs/Cor2/LemmaR.lean`)
- Restate ONLY the proof body of `CandGaussianResidual.hpm_mpm_of_outerExpLE` (keep header lines 426–434 identical; zero new imports; keep `measure_preimage_le_iidLaw` and all other declarations untouched).
- Proof: build `{ω | Exceptional (DnC n ω) ∨ hpm ω ≠ tr.S0 n ∨ mpm (DnC n ω) ≠ tr.S0 n} ⊆ {ω | ENNReal.ofReal (1/2) ≤ ENNReal.ofReal (lossExact tr n (DnC n ω))}` via `TS.hpm_mpm_of_half` + `TS.one_le_of_not_exceptional`, then apply `TS.outer_markov (h.outerExpLE_comp n hE)` at `1/2` (no intermediate `iidLaw` preimage event).
- Expected delta: −14 to −22 lines in `Cor2/LemmaR.lean`.

### 2. B2 — Theorem 3(ii),(iii) Optional Simplification (`Lean/SmcBvs/ThmM/{ScoreF1,PartII,PartIII}.lean`)
- Frozen `PartII`/`PartIII` already prove the single log-odds comparison; no re-proof is required, so execute the optional simplification cleanly with one worker:
  - **`ScoreF1.lean`:** Remove `F1_half_le_f`, `lemma_F1_ii_upper`, `lemma_F1_ii_lower`, `lemma_F1_ii` (zero external consumers). Keep `lemma_F1_o`, `lemma_F1_i`, `lemma_F1_iii` (name preserved). Add determinant ratio lemmas `DS_ratio_le_univ` and `DS_ratio_ge_of_subset` using `Dfac_ratio_le` / `Dfac_ratio_ge_lambdaMin` (`LinAlg/SpectralDet.lean`, already imported via `LinAlg.Spectral`) and `Aof D S = colSub (Xmat D) S` / `DS D S = Dfac n (colSub (Xmat D) S)` (`rfl`, no `Design.B2` import needed).
  - **`PartII.lean`:** Replace `postModel_le_exp` and `half_mul_log_succ_le` with shared `log_postModel_le` (`A3:logodds`). In `tendsto_postModel_zero_of_not_superset`, instantiate `log_postModel_le` at `U = Finset.univ`, apply `DS_ratio_le_univ`, and show `(1/n) * exponent → -(1/2) log((1-ρ_S²)/(1-ρ_𝒞²)) < 0` using `log(n+1)/n → 0`.
  - **`PartIII.lean`:** Remove `mul_log_le_quarter`. In `tendsto_postModel_zero_of_ssuperset`, instantiate `log_postModel_le` at `U = S0C Q`, apply `DS_ratio_ge_of_subset` + `log t ≤ t - 1`, show `ν / q_S → 1/(2r)` and `g_n / log(n+1) → 0`, hence `exponent / log(n+1) → -(d/2) < 0`.
- Keep ALL downstream public declarations with identical names and types.

### 3. B1 — Theorem 3(i) Two-Tail Re-proof (`Lean/SmcBvs/ThmM/{PostP,PartI}.lean`) [GATED ON GO]
- **Held until Manager confirms GO on the B1 feasibility verdict.**
- **Cross-branch coordination (`lean/p1b-thm12`):** `B1` makes `ThmM/PostP.lean` a live consumer of `LX.igMeasure_tail` and `LX.cond_theta` (`Dist/LemmaX/CondLaw.lean`, currently 329 raw / 291 code lines, and `gammaMeasure_upper` / `gammaMeasure_lower` in `Probability/ChiSquare.lean`). `p1b-thm12`'s `LEAN_DELTA_INV.md` v2 (Waves 4–5) currently places those declarations in `B` (deletable). If GO is granted, Manager/HQ must preserve `igMeasure_tail`, `cond_theta`, `gammaMeasure_upper`, `gammaMeasure_lower` (and `CondLaw.lean`'s unused `import SmcBvs.Dist.LemmaX.Noise` can be narrowed so `Noise.lean` remains deletable).
- **Lean sketch if GO:**
  1. In `PostP.lean`, keep `measurable_igDens` and §§4–6 (`BS`, `betaBar`, `eN`, `kappaN`, `meanErr`, `ex_delta_sq_le`, `delta_sq_le`, `draw_hell_sq_le`, `lemma_H`, §8 `KS`/`betaBar_eq`), remove §§1–3 moments/Gaussian spread (`igMeasure_Iic..ig_variance`, `exp_scale_ineq..theta_lintegral_le`, ~297 lines) and §7 mean-bound route (`condMeanV..postProb_slice_hellinger_le`, ~296 lines). Add:
     - Slice tail bound (modeled on `LX.good_cond`): `modelMass D S E ≤ ENNReal.ofReal (3 * Real.exp (-t)) * modelMass D S ⊤` when `E` fails on all `(θ, v)` with `v > 0` outside the `igMeasure_tail` bad set and `‖A(θ - m_S)‖² ≤ v (2 |S| log 2 + 4 t)`.
     - Joint slice bound: `postProb D (fun S' θ v => S' = S ∧ E S' θ v) ≤ 3 * Real.exp (-t)`.
     - Deterministic good-draw distance bound (`draw_hell_sq_le` + endpoints of `V_t` for `ν > 2 t` + `gram_quad_of_univ`) giving `d_H² ≤ Φ(D, S, t)`.
  2. In `PartI.lean`, keep §§1–3 (`gram_quad_of_univ`, `postProb_hellinger_le_split`, `LcC`/`dmC`/`gN`), `tendsto_eN`, `tendsto_kappaN`, `tendsto_betaBar_S`, `tendsto_betaBar_apply`, `tendsto_meanErr`, `tendsto_one_div_sub_one`, `thm_mis_partI_of_partII`. Remove `tendsto_condMeanV`, `tendsto_condVarV`, `tendsto_spread`, `tendsto_hellMeanBound_zero`. Prove `Φ → 0` on `Ω₀` for fixed `t > 0` and restate `tendsto_postProb_slice_hellinger_zero` (EXACT SAME TYPE) by choosing `t` with `3 exp(-t) < η` and using eventual `Φ ≤ ε²`.

### 4. Verification & Final Gate (NOTS idle slots only)
- After B3 + B2 (and B1 if GO) land, wait for an idle NOTS slot (≤2 Lean jobs running, 0 waiting).
- Merge `origin/main` (then-current `main`) into `lean/p1b-thm3-cor2`.
- Submit one staged job (`smclean-p1bt3c2-final`) via `/scratch/fb31/smc_lean/nots_submit.sh` running `Lean/scripts/check.sh` FINAL (plus statement/header lock diffs against `lean-thm3-original` and `lean-cor2-original`).
- Update `LEDGER.md` with before → after `lean_length.py` counts, push `lean/p1b-thm3-cor2`, report branch + SHA + log + ledger to Manager, and STOP (no tags).
