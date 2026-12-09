# Independent Final Verification Report — Corollary 2G (Neon)

- **Object under test:** `Bayesian-Variable-Selection`, branch `lean/cor2g` @ `b15a0370095c0245cb7432db1897044e4a9194ba` (`Lean/SmcBvs/Cor2G/**`, 24 `.lean` files; 8 Cor 2G mains + 6 pre-existing mains = 14 mains in `Lean/scripts/check.sh`).
- **Ground truth checked:**
  - Signed paper statement & assumptions: `Theory_work/Dept/b1/COR2G.md` (`origin/main`), `Manuscript/jrssb_draft/sections/04_main_results.tex` (l.257–319), `sections/03_assumptions.tex`, and appendix §A.5 (`A4_cor2g_part1.tex`, `A4_cor2g_part2.tex`).
  - HQ-signed Lean statement (CP1): commit `33887b1f`, `Lean/SmcBvs/Cor2G/Statement.lean`.
  - Shortened proof (CP-B, HQ-signed on `main`): `dept/theory-c2g-short` @ `835eeb66` (`Theory_work/Dept/short/c2g/LEAN_HANDOFF.md`, including §10 items 14–22; prior base `05ec9c12`, `COR2G_SHORT.md`, `tex/c2g_*.tex`) and integrated appendix `dept/theory-a1-short` @ `beae3dc1` (`A4_cor2g_part1.tex`, `A4_cor2g_part2.tex` l.1–427).
- **Date:** 2026-12-09.
- **Independence:** Conducted from files and a fresh NOTS clone only; no contact with authors, no reading of author threads, no reuse of authors' `.lake/build`.

---

## Summary Verdicts

| Item | Criterion | Verdict |
|---|---|---|
| **1** | Compiles in FINAL mode from a fresh clone on NOTS; 0 forbidden tokens; clean `#print axioms` on all 14 mains | **PASS** |
| **2** | No extra, hidden, or weakened assumptions; quantifier order, constant dependencies, Note 7 non-claims, and CP1 byte-identity | **PASS** |
| **3** | Follows the CP-B shortened proof skeleton across Part I and Part II (including Hoeffding provenance check) | **PASS** |
| **Overall** | Independent Final Verification of Corollary 2G @ `b15a0370` | **PASS** |

---

## 1. Final-Mode Compilation, Source Audit, and Axiom Audit — **PASS**

### Build Environment & Provenance
- **Fresh clone:** `git clone https://github.com/FbStatsQuant/Bayesian-Variable-Selection.git /scratch/fb31/smc_lean/verify_neon/repo`, detached at `b15a0370095c0245cb7432db1897044e4a9194ba` (`git status --short` clean).
- **No reused project build:** Verified `fresh .lake/build exists before build? NO` inside the job before launching `scripts/check.sh`.
- **Slurm job:** **`3163847`** (`smclean-vneon`, partition `commons`, 16 cores, 48 GB RAM, 6h walltime, node `bb2u22c1`, submitted via `/scratch/fb31/smc_lean/nots_submit.sh`).
  - *(Note: an earlier submission `3163544` built through `[9004/9049]` before failing at `08:20` with exit 127 due to missing `libleanshared.so` / `libLake_shared.so` in the old `/scratch/fb31/smc_lean/elan` directory. After the toolchain was restored at `ELAN_HOME=/scratch/fb31/smc_lean/elan2` via updated `/scratch/fb31/smc_lean/env.sh`, job `3163847` ran cleanly to completion.)*
- **Node-local staging:** Inside job `3163847`, `Lean/`, `$ELAN_HOME` (`/scratch/fb31/smc_lean/elan2`), and `/scratch/fb31/smc_lean/packages` (8555 Mathlib `.olean` files for 8536 Mathlib `.lean` files) were staged to `/tmp/smclean-vneon-3163847-BVyhnq` (local XFS, 868 GB free) with `trap cleanup EXIT` (`rm -rf "$WORKDIR"`). Neither `lake exe cache get` nor `lake update` was invoked.
- **Mathlib preflight:** `lake build --no-build Mathlib` exited 0 (`Mathlib --no-build OK`), confirming Mathlib was not rebuilt from source.
- **Toolchain:** `Lean (version 4.35.0-rc2, x86_64-unknown-linux-gnu, commit 11acb17ec6b07a8f9e9173e6845197929540936b, Release)`, `Lake version 5.0.0-src+11acb17`.
- **Job status & timing:** `COMPLETED`, `ExitCode 0:0`, total Slurm elapsed `01:05:40` (including Lustre→`/tmp` staging; `scripts/check.sh` itself completed in `real 10m35.282s`, `MaxRSS 19032060K`).
- **Log paths on NOTS:**
  - Job stdout/stderr: `/scratch/fb31/smc_lean/verify_neon/vneon-3163847.out`
  - Full `lake build` log: `/scratch/fb31/smc_lean/verify_neon/check_build-3163847.log`

### Verbatim `scripts/check.sh` Output (FINAL mode, no `--allow-sorry`)

```text
== 1. build
   Build completed successfully (9049 jobs).
== 2. source audit (comments stripped)
-- sorry
   total: 0
-- admit
   total: 0
-- native_decide
   total: 0
-- axiom keyword
   total: 0
== 3. axiom audit: #print axioms SmcBvs.thm_th_dist SmcBvs.thm_th_dist_window SmcBvs.thm_th_dist_density SmcBvs.thm_th_dist_window_density SmcBvs.thm_th_select SmcBvs.cor_fixed_effects SmcBvs.cor2g_part1_dist SmcBvs.cor2g_part1_select SmcBvs.cor2g_part2_dist_fg0 SmcBvs.cor2g_part2_dist_fgh SmcBvs.cor2g_part2_dist_fj SmcBvs.cor2g_part2_select_fg0 SmcBvs.cor2g_part2_select_fgh SmcBvs.cor2g_part2_select_fj
'SmcBvs.thm_th_dist' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.thm_th_dist_window' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.thm_th_dist_density' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.thm_th_dist_window_density' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.thm_th_select' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.cor_fixed_effects' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.cor2g_part1_dist' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.cor2g_part1_select' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.cor2g_part2_dist_fg0' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.cor2g_part2_dist_fgh' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.cor2g_part2_dist_fj' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.cor2g_part2_select_fg0' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.cor2g_part2_select_fgh' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.cor2g_part2_select_fj' depends on axioms: [propext, Classical.choice, Quot.sound]
== result
CHECK PASSED (final mode)
```

---

## 2. Statement, Assumption, and Quantifier Fidelity — **PASS**

### CP1 Byte-Identity & Hidden-Context Check
- **Byte-identical headers (`33887b1f` vs `b15a0370`):** Verified programmatically that every `theorem cor2g_* ... :=` header in `Lean/SmcBvs/Cor2G/Proof.lean` is **byte-identical** to the corresponding declaration in `33887b1f:Lean/SmcBvs/Cor2G/Statement.lean`:
  - `cor2g_part1_dist`: `True`
  - `cor2g_part1_select`: `True`
  - `cor2g_part2_dist_fg0`: `True`
  - `cor2g_part2_dist_fgh`: `True`
  - `cor2g_part2_dist_fj`: `True`
  - `cor2g_part2_select_fg0`: `True`
  - `cor2g_part2_select_fgh`: `True`
  - `cor2g_part2_select_fj`: `True`
- **Definitions unchanged since CP1:** Verified via `git diff 33887b1f b15a0370 -- Lean/SmcBvs/Cor2G/Statement.lean` that lines 1–223 of `Statement.lean` are 100% byte-identical to `33887b1f`; the only diff is replacing the 8 `sorry` theorem stubs with a pointer comment to `Cor2G/Proof.lean`.
- **No hidden hypotheses or notation:** Both `Cor2G/Statement.lean` and `Cor2G/Proof.lean` contain zero `variable` blocks, zero `[Fact ...]` or typeclass instance assumptions, zero default arguments, and zero `local notation`.
- **No definition-level weakening or shortcuts:**
  - `CandidateProjection` (`Statement.lean:59–71`): coordinate projections are continuous so `MemLp ... 2 (Q n)` adds no hidden measurability assumption; `cov_nonsing`, `σ_pos`, `res_mean_zero`, `res_orth`, `res_var_eq` characterise the unique BLP cleanly.
  - `SubGaussianResidual` (R1) and `BoundedScoreVar` (R2) (`Statement.lean:113–127`): use lower Lebesgue integrals `∫⁻` on nonnegative integrands, preventing non-integrability from vacuously evaluating to 0.
  - `postProbCap` (`Statement.lean:78–80`): conditions `postNum D` on `S.card ≤ m` inside `Omega D`, matching both `Π(· ∣ |S| ≤ m, D_n^𝒞)` and the method run with cap `min(m, K_cap)` on every non-exceptional data set.
  - `FamilyFG0` (`Statement.lean:165–174`): places `y`'s Gaussian innovation in slot `j0` and `X_G`'s in slots `j ≠ j0` of `L *ᵥ p.2` (`p.2 ~ stdGaussPi (tr.p n)`), encoding any `p`-dimensional positive-definite common covariance `Σ = L Lᵀ` (`L.det ≠ 0`) with exact Schur-complement conditional variance `τ² = (((L * Lᵀ)⁻¹) j0 j0)⁻¹`; restricted to `n ≥ 2` matching `Dimension` (D1).
  - `FamilyFGH` (`Statement.lean:181–192`): allows `(mn, Ln, μH, c, d, τ)` to vary with `n`, restricts oscillation `c l₁ - c l₂ ≤ C0 * τ` to levels of positive probability `0 < μH {l}` (Ledger Note 5), and binds `kH` after `γ` / `(Kε, nε)`.
  - `IsFJResidualLaw` / `FamilyFJ` (`Statement.lean:203–222`): fixed `μU` (independent of `n`), mean 0, variance 1, bounded Lebesgue density (`Measurable f`, equivalent to any bounded `L¹` density via Borel representative), bounded support `|u| ≤ cU` a.e. (`cU > 0` automatic since `∫ u² = 1`), nonsingular `Cov(U, U²)`.
  - Probabilities are outer measures `P n {D | Exceptional D ∨ ...}` (no measurability shortcut).

### Clause-by-Clause Table (Independent Audit vs Signed Statement `COR2G.md` §A–§B & `04_main_results.tex` l.257–319)

| # | Signed Paper Clause | Lean Formulation (`Cor2G/Statement.lean`, `Cor2G/Proof.lean`) | Quantifier Order / Constants / Non-Claims Check | Status |
|---|---|---|---|---|
| 1 | Setting: `𝒞 = 𝒞_n`, `2 ≤ p ≤ n^A` (`A ≥ 1`), BLP `(α_𝒞, β^𝒞, σ_𝒞²)`, `f₀ = P_{x_𝒞} ⊗ N(α_𝒞 + xᵀβ^𝒞, σ_𝒞²)`, `ε_n`, `r_n`, `b_j^𝒞`, `Exceptional` failures | `TruthSeq`, `Dimension tr A`, `CandidateProjection tr Q P`, `dH`, `epsN`, `rN`, `tr.beff`, `Exceptional D` | `Dimension` at `n ≥ 2` (inherited D1, slightly stronger); BLP normal equations equivalent to unique BLP under finite 2nd moments + nonsingular `Var(x_𝒞)` | **Match** |
| 2 | Part I setting: fixed `c_w > 0`, deterministic `s_𝒞 ≤ m̄_n ≤ c_w log n` (when `s_𝒞 ≤ c_w log n`), `Π^w`, `PIP^w`, `HPM^w`, `MPM^w`, `ϑ`, `r_{n,ϰ}`, `j₀^ϰ` | `(cw : ℝ) (hcw : 0 < cw)`, `(mbar : ℕ → ℕ)` with `(∀ n, sC ≤ cw * log n → sC ≤ mbar n ∧ mbar n ≤ cw * log n)`, `postProbCap`, `pipCap`, `IsHPMCap`, `mpmCap`, `thetaKappa`, `rNKappa`, `j0kappa` | Guard `sC ≤ cw * log n` prevents small-`n` vacuity; `IsHPMCap` universally quantifies over all tie rules | **Match** |
| 3 | Assumptions A9″, A10, candidate A4–A6, (R1) (`K ≥ 1`), (R2) (`1 ≤ ϰ < 1 + 1/(2A)`), A7′^ϰ(a), A7′(a)/(b) | `CandidateProjection`, `Sparsity tr sC`, `SubGaussian tr L`, `NoNearCollinearity tr cψ`, `BoundedSNR tr κbar`, `SubGaussianResidual tr Q K`, `BoundedScoreVar tr Q varkappa`, `SmallSetFloorKappa tr A varkappa φ`, `SmallSetFloor`, `BetaMinAt` | Exact match; `∫⁻` in (R1) & (R2) prevents non-integrability shortcuts | **Match** |
| 4 | **Part I(i):** `∃ c_H > 0, M₀` depending only on `(s_𝒞, A, L, c_ψ, κ̄, K, ϰ)` and **not on `c_w`**, `∀ M ≥ M₀`, `∀ n ≥ n₀(M)` (`n₀` may depend on `c_w`), `P*[Π^w{d_H > ε_n} > n^{-c_H M}] ≤ n^{-c_H M}` | `cor2g_part1_dist` (`Proof.lean:29–50`): `∃ cH > 0, ∃ M0 ≥ 1, ∀ cw > 0, ∀ mbar, ... ∀ M ≥ M0, ∃ n0, ∀ n ≥ n0, ...` | **`c_w` is bound strictly after `∃ cH, ∃ M0` and before `∃ n0`** (exact independence); `1 ≤ M0` equivalent; **no model-size clause** (Note 7.1); **`Π^w` only** (Note 7.4) | **Match** |
| 5 | **Part I(ii):** `|S₀^𝒞| ≥ 1`, A7′^ϰ(a), `∃ C_sel(s_𝒞, A, ϰ)` independent of `c_w`; `∀ C_β > C_sel`: (a) `Π^w(S ⊇ J_n) = 1 - O_P(r_{n,ϰ})`; (b) under A7′(b), `1 - Π^w(S₀^𝒞) = O_P(r_{n,ϰ})`, `max_j |PIP^w_j - 1_{j∈S₀^𝒞}| ≤ 1 - Π^w(S₀^𝒞)`, `P*(HPM^w = MPM^w = S₀^𝒞) → 1` | `cor2g_part1_select` (`Proof.lean:60–100`): `∃ CselKappa > 0` bound right after `(sC, A, varkappa)`; `Kε` before `cw, mbar, tr, Q, P` (stronger); `nε` after `cw, mbar, tr, Q, P` (and `nβ`); deterministic `pipCap` bound; every tie rule `hpm` | `CselKappa` depends only on `(sC, A, varkappa)`; **no expectation bound** (Note 7.2); **no rate for `HPM^w = MPM^w = S₀^𝒞`** (Note 7.3); **`Π^w` only** (Note 7.4) | **Match** |
| 6 | **Part II families:** (FG-0) (L-32), (FG-H) (L-43 + Note 5), (FJ) (L-33) | `FamilyFG0`, `FamilyFGH`, `IsFJResidualLaw` + `FamilyFJ` (`Statement.lean:150–222`) | Exact encodings; Remark 5 items (local `n^{-1/2}`, 4th-moment, wider `(FG)`) are NOT claimed as hypotheses | **Match** |
| 7 | **Part II(i) (FG-0, FG-H, FJ):** `∃ γ ∈ (0, 1]` depending only on `(π_{-1}, π_0, π_1, C_0)` / `C_0` / `μ_U`; with Thm 1's `(c_H^ref, M_0)`, `∀ η < γ, ∀ M ≥ M_0`, all large `n`, `P*[Π{d_H > ε_n} > n^{-η c_H^ref M}] ≤ n^{-η c_H^ref M}` | `cor2g_part2_dist_{fg0,fgh,fj}` (`Proof.lean:107–176`): single `∃ γ ∈ (0, 1]` at top (before `kH` in `_fgh`), universally quantifies over every `(cHref, M0)` satisfying `IsThm1DistConst sC A L cψ κbar cHref M0` (inhabited by `thm_th_dist_density` / `thm_th_dist`), no numerals for Thm 1's constants | Exact `γ` dependencies; single existential + Thm 1 conclusion predicate with zero numerals for Thm 1 constants; `∀ η < γ` (handles `η ≤ 0` trivially); **no model-size clause** (Note 7.1) | **Match** |
| 8 | **Part II(ii) (FG-0, FG-H, FJ):** `|S₀^𝒞| ≥ 1`, candidate A7′(a), `C_β > C_sel(s_𝒞, A)`: Thm 2(a) (`Π(S ⊇ J_n)`, `max_{j∈J_n}(1 - PIP_j)`, `J_n = ∅` clause) and Thm 2(b) in probability (`1 - Π(S₀^𝒞) = O_P(r_n)`, deterministic PIP bound, `P*(HPM = MPM = S₀^𝒞) → 1`) | `cor2g_part2_select_{fg0,fgh,fj}` (`Proof.lean:182–294`): uses `Csel sC A`, `nWindow`, law-free `(Kε, nε)` (bound before `kH` in `_fgh`), explicit starting indices matching Remark 4, deterministic `J_n = ∅` and PIP clauses, all tie rules `hpm` | Exact match (stronger uniformity of `Kε, nε`); **no expectation bound** (Note 7.2); **no rate for `HPM = MPM = S₀^𝒞`** (Note 7.3) | **Match** |

*(Cross-checked afterwards against `Lean/CP1_cor2g.md`: all deviations `D-G1`–`D-G5` and Note 7 non-claims align with my independent reading.)*

---

## 3. Fidelity to the Shortened Proof (CP-B) — **PASS**

Sampled and read proof implementations across every Part I core step and across Part II transfer + all three families (`FG-0`, `FG-H`, `FJ`), compared against `835eeb66:Theory_work/Dept/short/c2g/LEAN_HANDOFF.md` (including §10 items 14–22), `05ec9c12:Theory_work/Dept/short/c2g/COR2G_SHORT.md`, and `beae3dc1:Manuscript/jrssb_draft/appendix/A4_cor2g_part{1,2}.tex` (l.1–427).

### Explicit Verification of CP-B Addendum (`LEAN_HANDOFF.md` @ `835eeb66`, §10 Items 14–22)
- **Item 14 (`(D6)` general floor `g`):** Verified in `Part1/SelResid.lean:546–548`: `D6_of` is stated with a general floor `{g : ℝ} (hg0 : 0 ≤ g) (hmin : g ≤ lambdaMin (gram D (S ∪ tr.S0 n)))`, yielding `g * th2j D j ≤ DelF D S`. Its single use (`SelResid.lean:981–988`, feeding `Select.lean`'s `U3`) instantiates `g = P1Sel.NN n * P1Sel.φ0 pp ^ 2` (`= N φ₀²`, supplied by `(F_λ)`).
- **Item 20 (Lemma E3(ii) and node 19 under `s₀ ≤ q`):** Verified in `Part1/Tools.lean:572–604`: `lemE3_ii`, `lemE3_subset_EdesPlus`, and `lemE3_ii_consequences` (node 19: `(WF), (DG), (E), (C)`) all carry `(hs0q : (tr.S0 n).card ≤ q)` as an explicit hypothesis; meanwhile `lemE3_ii_events` (`Tools.lean:407`) yields `E1` and `E2` unconditionally on `ℰ₃` and `E0` under `hs0q`, matching the two citations (`window` / `(F_λ)`) that do not require `s₀ ≤ q`.
- **Item 21 (standing hypotheses explicit in each Lean lemma):**
  - **§2 (`Part1/Dist.lean`):** Every §2 lemma (`lem2_1`, `lem2_2_tier1`, `lem2_2`, `step12`, `step3`, `step5`, `far_core`, `far`, `good_slice`, `propXw`) explicitly carries `(hABC : P.CondABC n)` (plus `(hDEF : P.CondDEF n t)` where needed, discharged by `exists_nI`) and `(I : P1DistInputs P n X)` (discharged for `n ≥ n_c` via `exists_nA` in `DistInst.lean:797`).
  - **§3.2–§3.5 (`Part1/Select.lean`):** Every §3.2–§3.5 lemma (`lem3_1_prob`, `lem3_2`, `lem3_3a`, `lem3_3b`, `lem3_3c`, `U2`, `U3`, `lem3_5`, `lem3_5_tail`) explicitly carries `(hS : Stand pp n p S0 m)` (carrying `nII : NII pp n` from `exists_nII`) and `(I : P1SelAt ...)` (instantiated for `n ≥ max nI (max nA nII)` in `SelResid.lean:1027`), and every deterministic lemma on `𝒢_n` (`lem3_2`, `U3`, `lem3_5`) explicitly carries `(hD : D ∈ Gn I)` (`U2` carries the slightly weaker `(hE : D ∈ I.Ecal)` with `Gn I ⊆ I.Ecal`).
- **Items 15–19, 22:** `(D7)` two claims verified in `CapPosterior.lean`; remark unit (item 19) out of scope; Part II thresholds and `H_n` measurability match verbatim.

### Part I Skeleton Verification
- **§0.1–0.4 (reduction, capped posterior, deterministic facts):**
  - `CapPosterior.lean` proves `(P0)` unit-variance reduction (`trRed`, `Qred`, `Pdred`, `candidateProjection_red`, `postProbCap_affineY`), cap equivalence and `(0.2)` (`postModelCap_le_ratio`), and `(D7)` for `Π^w`.
  - `DetFacts.lean` proves `CandidateProjection` covariance positivity, BLP uniqueness, `(D3)` prior sums/ratios, `(D1)/(D2)/(D5)/(D10)` smoother/determinant bounds, and `(D11)`.
- **§1.1–1.4 (four tools):**
  - `GenericProb.lean` proves Lemma B (`subg_sq_mgf`, `subg_mean_tail`, `subg_sq_mean_tail` with `640 c⁴`) and spherical nets (`exists_sphere_net`, `sym_quad_le_of_quarter_net`, `vec_norm_le_of_half_net`).
  - `Part1/Tools.lean` implements whitened blocks (`uBlock`, `uCondBlock`, `stackBlock`), Lemma E3 (`lemE3_i`, `lemE3_ii`, `lemE3_ii_consequences`, `lemE3_prob`), Lemma SC (a) cumulant (`lemSC_cumulant`), (c) truncated exponential moment via Gaussian randomisation + Tonelli (`lemSC_trunc_mgf`), (b) tail (`lemSC_tail`), and Lemma PR (`pr_core`, `lemPR_full`, `lemPR`).
- **§2.1–2.8 (Part I(i) density contraction):**
  - `Part1/Defs.lean` and `Part1/Thresholds.lean` encode every §2.1 constant verbatim and use the CP-B gap-fixed `p1_delta := 51 L² √({q log(9 n^A) + (log n)² + 3} / n)` (with `log(9 n^A)` in place of `log(9 p)`).
  - `Part1/Dist.lean` implements `exists_nI`, Lemma 2.1 (`lem2_1`, `9 e^{-t}`), Lemma 2.2 (`lem2_2_tier1` on `1 ≤ t ≤ (log n)²` matching CP-B item 4, and `lem2_2`), §2.4 fractional-moment Steps 1–5 (`step12`, `step3`, `step4`, `step5`), §2.5 far models (`far_core`, `far`), §2.6 good models (`good_slice`), §2.7 Proposition `X^w` (`propXw`, `5 e^{-t}` / `10 e^{-t}`), and §2.8 window inequality + `cor2g_part1_dist_reduced`.
  - `Part1/DistInst.lean`, `Part1/PostResid.lean` (`dH_sq_le_window`, Gamma/chi-square posterior tails `Gup_aux`, `Glo_aux`, `chiM_aux`), and `Part1/Bridge.lean` instantiate and lift back to unreduced units (`cor2g_part1_dist_uncond`).
- **§3.1–3.5 (Part I(ii) selection consistency):**
  - `Part1/Select.lean`, `Part1/SelInst.lean`, `Part1/SelResid.lean` implement `p1_CselKappa`, `NII` (with CP-B's dropped conditions), Lemma 3.1 (`Flam` proved directly through `ℰ₂(q)` via `I.gram_E2` per CP-B item 10, `eq3_1` inside Lemma 3.1 per CP-B item 7, `(S1)`–`(S6)`), Lemma 3.2 (`Ups`), Lemma 3.3, `(U2)` / `(U3)` / Lemma 3.5, and §3.5 assembly (`cor2g_part1_select_reduced` → `cor2g_part1_select_uncond`).

### Part II Skeleton Verification
- **Transfer (`RefAndTransfer.lean`):**
  - Lemma Ref (`CandidateProjection.toRefGL`, `toRefSel`), Lemma Meas via `H_n = gramHn` (`measurable_gramHn`, `measurable_Psi1..3`, `Psi1..3_gramHn`), and Proposition Transfer (`transfer_part2_dist`, `transfer_part2_select`, applying `(K)` to `Exceptional D ∪ loss` per CP-B item 11, calling `thm_th_select` at `ε' = (ε/(2 C_K))^{1/γ}`).
- **Internal family `(FG)` (`Part2/Defs.lean`, `Part2/ChiSquareDensity.lean`, `Part2/FGStepRep.lean`, `Part2/FGKernelStep.lean`, `Part2/FamilyFG.lean`):**
  - Keeps general `k` (`FamilyFG`).
  - Step 1 common kernel via Householder triangularisation and rotation invariance (`FGStepRep.lean`, `FGKernelStep.lean`).
  - Step 2 bounded actual density (`pW_dens`), Step 3 reference density lower bound (`lemLow` using `ChiSquareDensity.lean` and the **in-house** proof of `(A4.2)` Gamma bounds in `GenericProb.lean:1008–1156`), Step 4 Gaussian-type tails (`tail_bound`), Step 5 clip optimisation (`step5_clip`, `prop_family_fg_implies_K_of_steps` → `prop_family_fg_implies_K`).
- **Family reductions (`Part2/FGReductions.lean`):**
  - `(FG-0) ⊂ (FG)` at `k = 1` (`fg0_implies_fg`, Schur complement + BLP uniqueness `core_reduction`) and `(FG-H) ⊂ (FG)` at `k = 0` (`fgh_implies_fg`).
- **Family `(FJ)` (`Part2/FamilyFJ.lean`, `Part2/FGKernelStep.lean`):**
  - Step 1 common kernel at `k = 0` (`fjKernelLemma_holds`) + Jacobian `≥ 1/√2`; Step 2 full in-house Fourier bound `(2a)` `M₃ = π M_f³/√3`, `(2b)` `I₆ ≤ (2π)² M₃`, `(2c)` `ρ_{δ₀} < 1`, `(2d)` near-origin quadratic decay `exp(-λ₋ ‖z‖²/4)`, `(2e)` Gaussian-smoothed inversion `I_FJ/(2π)²` (`TV_densLe`); Step 3 `lemLowK0_holds`; Step 4 Hoeffding tails; Step 5 clip optimisation (`prop_family_fj_implies_K_uncond`).
- **Final Part II assembly (`Part2/Bridge.lean`):**
  - Composes `(FG-0)/(FG-H)/(FJ) ⇒ (K)` with `transfer_part2_dist` and `transfer_part2_select` for all 6 Part II theorems.

### Provenance Judgment: Mathlib Hoeffding in `GenericProb.hoeffding_mgf` / `FamilyFJ.hoeffding_pi`
- **Observation:** `GenericProb.lean:610–656` (`hoeffding_mgf`, `hoeffding_iid_tail`) and `Part2/FamilyFJ.lean:224–244` (`hoeffding_pi`) use Mathlib's `hasSubgaussianMGF_of_mem_Icc_of_integral_eq_zero` and `HasSubgaussianMGF.measure_sum_ge_le_of_iIndepFun` instead of re-proving Hoeffding's lemma from scratch.
- **Comparison with CP-B and `LEAN_HANDOFF.md`:**
  - In the CP-B shortened paper (`COR2G_SHORT.md` §3 item 11, `A4_cor2g_part2.tex` at `beae3dc1`), Hoeffding's lemma and inequality are external citations (Hoeffding 1963, eq. (4.16) and Thm 2; statement kept as `A4:lemHoef`).
  - While `LEAN_HANDOFF.md` bullet 12 summarizes "For Lean, the in-house proofs are the ones to formalise (§4.4)", the authoritative §3 node 50 explicitly lists `| 50 | Lemma Hoef A4:lemHoef | ... | (Mathlib, §4.4) |`, and §4.4 explicitly instructs: *"`CP1.md` rows 8 and 10: 'Hoeffding, Hoeffding's lemma FOUND' at this rev, presumably under `HasSubgaussianMGF`; check the exact names. Fallback, in-house (P2:261–268)..."*. By contrast, for `(A4.2)` Gamma bounds (§4.4 row 2), `LEAN_HANDOFF.md` explicitly requires *"Formalise the in-house proof"*, and the authors **did** formalise `(A4.2)` in-house (`GenericProb.lean:1008–1156`).
- **Judgment:** **Acceptable / Non-blocking.** Calling Mathlib's proved `HasSubgaussianMGF` Hoeffding theorems is explicitly permitted by `LEAN_HANDOFF.md` §3 node 50 & §4.4, keeps `A4:lemHoef` in its exact role in the proof skeleton, introduces zero custom axioms, and follows standard Lean/Mathlib formalisation practice.

---

## 4. Issues List

### Blocking Issues
- **None.**

### Non-Blocking Notes
1. **[Non-blocking, provenance — accepted]** `GenericProb.hoeffding_mgf` / `hoeffding_iid_tail` (`GenericProb.lean:610–656`) and `FamilyFJ.hoeffding_pi` (`Part2/FamilyFJ.lean:224–244`) invoke Mathlib's `HasSubgaussianMGF` Hoeffding theorems rather than an in-house convexity proof. Explicitly permitted by `LEAN_HANDOFF.md` §3 node 50 and §4.4; zero impact on soundness or proof skeleton.
2. **[Non-blocking, build warnings]** The clean `lake build` emits routine Lean style/deprecation linter warnings in pre-existing files (e.g., `SmcBvs/Dist/LemmaX/Noise.lean`, `CondLaw.lean`), with zero errors and zero `sorry` warnings anywhere in `SmcBvs`.
3. **[Non-blocking, infrastructure note]** On NOTS, `/scratch/fb31/smc_lean/elan` lost shared libraries during job `3163544`; verification succeeded cleanly on job `3163847` using the restored `/scratch/fb31/smc_lean/elan2` via updated `/scratch/fb31/smc_lean/env.sh`.
