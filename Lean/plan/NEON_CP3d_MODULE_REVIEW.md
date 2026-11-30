# Neon CP3d Module Review (Commit `9d35a82a`, `lean/thm1`)

- **Reviewed commit:** `9d35a82a`
- **Overall summary:** All four finished CP3 modules pass fidelity, deviation, `PAPER_DELTA`/`DECISIONS`, comment-stripped forbidden-token (`sorry`/`admit`/`native_decide`/`axiom`), and `#print axioms` checks.
- **Totals:** **0 BLOCKING**, **1 MINOR**, **9 NOTE**

| Module | Files | Verdict | Score | Blocking / Minor / Note |
|---|---|---|---|---|
| 1. Lemma T | `Dist/Transfer.lean` + `Dist/Transfer/{Comb,Rad,Ghost,PropR,Extend}.lean` | **MATCH** | **9.9 / 10** | 0 / 0 / 2 |
| 2. DIST-1 | `Dist/Dist1.lean` + `Dist/Dist1/{Prod,Meas,Noise,Numeric,Pointwise}.lean` | **MATCH** | **9.8 / 10** | 0 / 0 / 3 |
| 3. Thm 1 & Companion | `ThmD/{Proof,Numeric,Statement,Companion}.lean`, `Design/LDes.lean` (`ldes_window`) | **MATCH** | **9.9 / 10** | 0 / 0 / 2 |
| 4. Lemma X (X1) | `Dist/LemmaX/{Constants,Asymp,Contrast,Noise,NoiseAux,NoiseAux2}.lean` | **MATCH-WITH-MINOR-HYGIENE** | **9.6 / 10** | 0 / 1 / 2 |

---

## Module 1: Lemma T (`Dist/Transfer.lean` + 5 helpers)

- **Source:** `Theory_work/Wave3/W3-DIST/work/B_transfer/T.md` (§T.0–§T.4)
- **Verdict:** **MATCH** | **Score:** **9.9 / 10**

### Fidelity
- `SmcBvs.lemmaT` (`Dist/Transfer.lean:121–123`) is unchanged from the CP3a lead-fixed interface (`860b5360`) and faithfully establishes `T.md` §T.0 / `STATEMENT.md` §3 for any Borel probability measure `ν` on `ℝ^P`, `1 ≤ d ≤ min(P, n - 1)`, `δ ∈ (0, 1)`, with exact remainder `etaSq P n d δ`.
- Every mathematical ingredient of `T.md` is proved without shortcut:
  - `Comb.lean`: (T3) `sum_choose_le_pow`, (T4)+(T5) `halfFam_shatters_card_le` (Radon/linear dependence) + `halfFam_card_le` (Mathlib Sauer–Shelah), Lemma T-G `trace_cover` and `trace_cover_le`.
  - `Rad.lean`: (T2) `rad_count` (Rademacher Hoeffding via `cosh_le_exp_half_sq`), Prop. R Step 2 `swap_count` (exact `48/169` exponent).
  - `Ghost.lean`: (T1) `cantelli`, `integral_cnt`, `variance_cnt_le`, `binom_lower` (`25 ≤ n ν(A)`).
  - `PropR.lean`: `ghost_step` (disjointified countable union `disjointed C`), `swap_step` (measure-preserving `swapMap σ`), `propR` (`48/169 ≥ 1/4`).
  - `Extend.lean`: `step2` (real thresholds from above via DCT `limit_ineq`), `step3` (layer cake via `lintegral_eq_lintegral_meas_lt`), `step4` (real `(a, u)` via DCT), `good_of_rational`.
  - `Transfer.lean`: `Lval_ge` (`L ≥ 7 ⇒ nη² ≥ 25`), `exp_Lval`, `pattern_cover`, `lemmaT`.

### Deviations (All Acceptable)
1. **Rational `u_k` with `supp u_k ⊆ supp u` (`Extend.lean:243–250`):** Sound and strictly cleaner than `T.md` Step 4–5 (zero entries stay zero, so `|supp u_k| ≤ |supp u| ≤ d` directly without fixing an auxiliary `d`-set `T`).
2. **Proved bound `δ / 2 ≤ δ` (`Transfer.lean:160, 184`):** Matches `T.md` l.31 and l.140 (`2 e^L e^{-nη²/4} = δ/2`), weakened to `δ` at the final line to match the cited statement.
3. **No outer-measure fallback (`Transfer.lean:167–184`):** `transferBad` is shown to lie inside the explicitly measurable countable union `E₁`, so `measure_mono` bounds its outer measure directly. Strictly cleaner than `T.md` Step 6.

### PAPER_DELTA / DECISIONS & Hygiene & Axioms
- **PAPER_DELTA / DECISIONS:** No additions needed.
- **Forbidden tokens (comment-stripped):** 0 hits across all 6 files.
- **Axioms:** `lemmaT`, `Transfer.propR`, `Transfer.good_of_rational` depend only on `[propext, Classical.choice, Quot.sound]` (zero `sorryAx`).
- **Notes:**
  - **N1 (`Dist/Transfer/PropR.lean:131, 135, 149`):** `E2`, `measurableSet_E2`, and `swap_card_le` take an unused parameter `(ν : Measure α)` (harmless cosmetic).
  - **N2 (`Dist/Transfer/Extend.lean:19`):** `gl` duplicates `SmcBvs.gLoss` (`Transfer.lean:38`) to avoid an import cycle; definitionally equal and harmless.

---

## Module 2: DIST-1 (`Dist/Dist1.lean` + 5 helpers)

- **Source:** `Theory_work/Wave3/W3-DIST/lemmas/DIST12.md` §D.0–§D.4
- **Verdict:** **MATCH** | **Score:** **9.8 / 10**

### Fidelity
- `SmcBvs.dist1_good` (`Dist/Dist1.lean:46–59`) matches the CP3a lead-fixed interface (`DECISIONS.md` L-9): constants `(Cs, M0s, n0)` are quantified before `(n, t, tr, G)` (uniform over designs and laws), with unit noise, zero intercept, `κ₀ = ½`, size clause dropped per L-9, and remainder `tr.iidLaw n {D | X(D) ∉ G}` counted once.
- `Prod.lean` establishes `iidLaw_apply` on **all** sets via the `MeasurableEquiv` `noiseEquiv`.
- `Meas.lean` proves full Borel measurability of `D ↦ postProb D (badX ...)` (`meas_postProb_badX`), legitimately justifying the design-then-noise Tonelli step.
- `Noise.lean` proves `noise_mean_tail` (`P(ε̄² > 2t/n) ≤ 2e^{-t}`) and `const_y_null` (`P(y const | X) = 0` via `y₀ - y₁`).
- `Numeric.lean` proves `d_succ_le` (`n ≥ 1600`), `etaSq_le` (`C_T = 4(34(A + 9) + 2)`), and `postProb_mono`.
- `Pointwise.lean` proves `dH_sq_good` via `dH_sq_le`, `H_id`, `lemmaT` at `c = 4`, and `supp_card_le`.

### Deviation (Acceptable — Improvement)
- **Tonelli on measurable subset `G₁ = (toMeasurable μX Gᶜ)ᶜ ⊆ G` (`Dist1.lean:103–117, 151–165`):** Completely watertight and cleaner than a Borel superset `G_max ⊇ G`. Since `B' := toMeasurable μX Gᶜ` is a measurable superset of `Gᶜ` with `μX B' = μX Gᶜ`, its complement `G₁ := B'ᶜ` is a measurable subset of `G` with zero loss in the remainder (`(μX × ν)(B' × ℝⁿ) = μX B' = μX Gᶜ = tr.iidLaw n {D | X(D) ∉ G}`), while every `X ∈ G₁` lies in `G` and satisfies `hG X` without requiring `G` or `NDAvg` to be Borel.

### PAPER_DELTA / DECISIONS & Hygiene & Axioms
- **PAPER_DELTA / DECISIONS:** No additions needed (`L-9` already documents the `dist1_good` instance).
- **Forbidden tokens (comment-stripped):** 0 hits across all 6 files.
- **Axioms:** `D1.meas_postProb_badX`, `D1.const_y_null`, `D1.noise_mean_tail`, `D1.dH_sq_good` depend only on `[propext, Classical.choice, Quot.sound]`; `dist1_good` depends on `[propext, sorryAx, Classical.choice, Quot.sound]` solely via `lemmaX`.
- **Notes:**
  - **N3 (`Dist/Dist1/Numeric.lean:84`):** Uses `C_T = 4(34(A + 9) + 2)` vs `DIST12.md` l.35 `4(34(A + 7) + 8)` — harmless since `Cs` is existential in `dist1_good`.
  - **N4 (`Dist/Dist1.lean:17`):** Module docstring mentions `with C′ = 33` when summarizing `DIST12.md` §D.4, while l.20 correctly states the size clause is dropped.
  - **N5 (`Dist/Dist1/Pointwise.lean:60, 142`):** Unused `_hCX` parameter and redundant `have hlast := h0` alias (cosmetic only).

---

## Module 3: Theorem 1 & Companion (`ThmD/{Proof,Numeric,Statement,Companion}.lean`, `Design/LDes.lean`)

- **Source:** `Theory_work/Dept/wave2/D/PROOF.md` §3–§6
- **Verdict:** **MATCH** | **Score:** **9.9 / 10**

### Exact Statement Preservation Check
- **`SmcBvs.thm_th_dist` (`ThmD/Proof.lean:229–238` vs `e91b0c75:ThmD/Statement.lean`):** **Character-for-character identical** (namespace, theorem name, binders, hypotheses, quantifier order, conclusion).
- **`SmcBvs.thm_th_dist_window` (`ThmD/Proof.lean:34–45` vs `75dd7e8a:ThmD/Companion.lean`):** **Character-for-character identical** (as are `SubGaussianAt` and `NoNearCollinearityAt` retained in `ThmD/Companion.lean`).
- `Lean/SmcBvs.lean:31` imports `SmcBvs.ThmD.Proof`.

### Fidelity
- `ThmD/Proof.lean` faithfully executes `PROOF.md` §3.3 and §6 Steps 1–5:
  - Master constants at `σ = 1`, `M_E = 2 s² b̄²`, `M_C = 2 s b̄²`, `c_D = c_D(c_ψ / 8)`; `c_H = 1 / (4 C⋆²)`, `M₀ = max 1 (C⋆² M₀⋆)`, `N(M) = max n₀⋆ (max (n_B s A L) (max N6 (max NR (NM M))))`.
  - Step 1 (L-SCALE): `tr.affine tr.α tr.σ` reduces to `α = 0, σ = 1` with `dH_affine`, `postProb_affineY`, `exceptional_affineY`, `iidLaw_affine`.
  - Steps 2–5: `t = M log n / C⋆²`, `epsN M n = C⋆ √(t/n)`, `e^{-t/2} = u² ≤ u` (`u = n^{-c_H M}`), design event via `ldes_window` counted once, `3 u² + 5 p e^{-c₂ n / L⁴} ≤ u/2 + u/2 = u`.
  - `thm_th_dist` follows from `thm_th_dist_window` with `n₀ = max (N M) (max nc1 nc2)`.
- `Design/LDes.lean:737–813` (`ldes_window`): clean single-`n` extraction of `ldes_truth` (which now delegates cleanly to `ldes_window` at l.840).

### Deviation (Acceptable)
- **`n_M = ⌈(4 max M 1)⁴⌉ + 3` via `log x ≤ 4 x^{1/4}` (`ThmD/Numeric.lean:19–55`), replacing `PROOF.md` Lemma D-1.2:** Completely sound. D-1.2 is only used to supply an onset `N(M) ≥ 3` depending on `M` alone such that `M log n ≤ √n` for all `n ≥ N(M)`. `exists_window_onset` proves the exact same interface directly with zero effect on `thm_th_dist_window` or `thm_th_dist`.

### PAPER_DELTA / DECISIONS & Hygiene & Axioms
- **PAPER_DELTA / DECISIONS:** No missing entries. (Note N6: once CP3 closes, `PAPER_DELTA.md` row `S1` can be updated to record that `thm_th_dist_window` is proved in `ThmD/Proof.lean`.)
- **Forbidden tokens (comment-stripped):** 0 hits across all 5 files.
- **Axioms:** `exists_window_onset`, `exists_onset_six`, `exists_onset_design`, `ldes_window` depend only on `[propext, Classical.choice, Quot.sound]`; `thm_th_dist_window` and `thm_th_dist` depend on `[propext, sorryAx, Classical.choice, Quot.sound]` solely via `dist1_good` → `lemmaX`.
- **Notes:**
  - **N6 (`Lean/PAPER_DELTA.md` row S1):** Update wording at CP3 close to note the companion theorem is now proved in `ThmD/Proof.lean`.
  - **N7 (`ThmD/Statement.lean:25–27`):** Empty `namespace SmcBvs ... end SmcBvs` left after moving `thm_th_dist` to `Proof.lean` (harmless; file keeps the docstring and imports for `Companion.lean`).

---

## Module 4: Lemma X Tranche X1 (`Dist/LemmaX/{Constants,Asymp,Contrast,Noise,NoiseAux,NoiseAux2}.lean`)

- **Source:** `Theory_work/Wave3/W3-DIST/lemmas/X.md` §0, §2 (v0.4)
- **Verdict:** **MATCH-WITH-MINOR-HYGIENE** | **Score:** **9.6 / 10**

### Fidelity
- All 7 sub-lemmas of tranche X1 (`exists_n0`, `Setting.suppF_mem_Omega`, `Qc_eq_Qscore`, `sy_sq_eq`, `exists_contrastBasis`, `noise_prob`, `noise_consequences`) plus `cIG_isLeast`/`cIG_le`/`cIG_pos` are proved with zero `sorry`s and full fidelity to `X.md` §0 and §2.
- All CP3c recommendations (M1/M2/N1) were cleanly incorporated: `N0Cond` (d) now uses `(min P.cD 1) ^ (-1/2)`, `cIG_pos`/`cIG_le` are proved via compactness on `[1, 2]`, and `Setting.suppF_mem_Omega` follows rigorously from (d).
- `Contrast.lean` handles `sy D = 0` and `n = 1` cleanly (`ycen_eq_zero_of_sy`), and `exists_contrastBasis` uses `Orthonormal.exists_orthonormalBasis_extension_of_card_eq` cleanly.

### Deviations (All Acceptable)
1. **`noise_prob` sums from `k = 0` (`Noise.lean:122–154`, `NoiseAux.lean:181–212`):** Using `sum_card_le` over all `T : Finset (Fin p)` for both (N2) and (N3) yields `(1 + 2 e^{-1}) / (1 - e^{-1}) · e^{-t} ≤ 3 e^{-t}` (via `e^{-1} ≤ 2/5`), which plus `2 e^{-t}` from (N1) gives the exact same `5 e^{-t}` bound as `X.md` l.87–90, with cleaner summation.
2. **`(E2)` re-derived in squared form (`Noise.lean:252–260`):** Squaring `(N3)` at `S = ∅` gives `q² ≤ 2(t + 1) m₂ ≤ 4 t m₂`, from which `2q ≤ m₂ + 4t` and `2q ≤ m₂/3 + 12t` follow directly by sum-of-squares (`nlinarith`) without `Real.sqrt` case splits; `n ≤ (9/8) N` (from `n ≥ 9`) handles `m₂ ≤ (9/8) N M`. Completely equivalent and cleaner.

### PAPER_DELTA / DECISIONS & Hygiene & Axioms
- **PAPER_DELTA / DECISIONS:** No additions needed (pure internal proof improvements).
- **Forbidden tokens (comment-stripped):** 0 hits across all 6 files.
- **Axioms:** `LX.cIG_pos`, `LX.exists_n0`, `LX.Setting.suppF_mem_Omega`, `LX.Qc_eq_Qscore`, `LX.exists_contrastBasis`, `LX.noise_prob`, `LX.noise_consequences` all depend **only** on `[propext, Classical.choice, Quot.sound]` (zero `sorryAx`).

### Findings (Module 4)
- **MINOR M1 (`Dist/LemmaX/Noise.lean:6, 37, 422`) — Stale `**Sorry.**` and source-line notes in docstrings:**
  - `noise_prob` (l.37) and `noise_consequences` (l.422) still end their docstrings with `**Sorry.**` even though both theorems are completely proved.
  - Line 6 still states `X.md §1 (Lemma V(a), l.80–97, used inside the proofs below) and §2 (l.99–125)`; in `X.md` v0.4, §2 is l.80–98 and Lemma V(a) is not used in `Noise.lean` (only in `Moment.lean`).
  - *Fix:* Remove the two `**Sorry.**` tags and update the module docstring at l.6.
- **NOTE N8 (`Dist/LemmaX/Contrast.lean:8`):** Module docstring still reads `In this skeleton no statement mentions U` (cosmetic stale wording).
- **NOTE N9 (`Dist/LemmaX/NoiseAux2.lean:23`):** `ssd_pos_of_nonconst` duplicates `D1.ssd_pos_of_not_const` (`Dist/Dist1/Numeric.lean:23`); harmless across disjoint modules.

---

## Appendix: `#print axioms` Verification Log (`9d35a82a`)

Run via `nice -n 10 taskset -c 4-7 lake env lean ../.rc_tmp/neon/check_axioms.lean` from `Lean/`:

- **Standard axioms only (`[propext, Classical.choice, Quot.sound]`):**
  - `SmcBvs.lemmaT`, `SmcBvs.Transfer.propR`, `SmcBvs.Transfer.good_of_rational`
  - `SmcBvs.D1.meas_postProb_badX`, `SmcBvs.D1.const_y_null`, `SmcBvs.D1.noise_mean_tail`, `SmcBvs.D1.dH_sq_good`
  - `SmcBvs.exists_window_onset`, `SmcBvs.exists_onset_six`, `SmcBvs.exists_onset_design`, `SmcBvs.ldes_window`
  - `SmcBvs.LX.cIG_pos`, `SmcBvs.LX.exists_n0`, `SmcBvs.LX.Setting.suppF_mem_Omega`, `SmcBvs.LX.Qc_eq_Qscore`, `SmcBvs.LX.exists_contrastBasis`, `SmcBvs.LX.noise_prob`, `SmcBvs.LX.noise_consequences`
- **Standard axioms + `sorryAx` (solely via `lemmaX`):**
  - `SmcBvs.dist1_good`, `SmcBvs.thm_th_dist_window`, `SmcBvs.thm_th_dist`
