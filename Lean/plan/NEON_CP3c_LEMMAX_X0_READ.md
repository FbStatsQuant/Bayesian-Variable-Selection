# Neon CP3c Statement-Fidelity & Provability Read: Lemma X (X0 Skeleton)

- **Target commit:** `737c7372` (branch `lean/thm1`)
- **Files audited:** `Lean/SmcBvs/Dist/LemmaX.lean` + `Lean/SmcBvs/Dist/LemmaX/{Defs,Constants,Contrast,Noise,CondLaw,P1,Moment,SizeTail,Far,Good}.lean`
- **Sources cross-checked:** `Theory_work/Wave3/W3-DIST/lemmas/X.md` (v0.4), `Theory_work/Wave3/W3-DIST/STATEMENT.md` (§3), `[P1]` `Theory_work/Old_Projects/New_BVS_Headquarters/branch_snapshots/main@c4ef0dc/Docs/Theory/proofs/T01_T02_contrast_dimension/PROOF_v3.tex` (`prop:closed`, `thm:T01i`, `thm:Ta`, `lem:num`, `lem:den`)
- **Overall verdict:** **MATCH-WITH-MINOR-FIXES** (all 21 sorry'd sub-lemmas are **TRUE** as stated and provable; §7 assembly is exact and `sorry`-free)
- **Score:** **9.4 / 10**
- **Findings summary:** **0 BLOCKING**, **2 MINOR**, **3 NOTE**

---

## 1. Per-Sub-Lemma Audit Table (All 21 `sorry`'d Sub-Lemmas)

Every sub-lemma was checked for (a) truth for *all* allowed inputs (quantifiers, boundary values, `σ = 1`, `κ₀ = ½`, `N = n - 1`, `B = M + M'`, `s₀ = 0`, `S = ∅`, `sy = 0`, constant columns, `c_D > 1`), (b) fidelity to `X.md` / `[P1]`, and (c) derivability from existing Lean infrastructure + declared ingredients.

| # | File & Line | Lemma | Verdict | Key Verification Notes |
|---|---|---|---|---|
| 1 | `Constants.lean:107` | `exists_n0` | **MATCH** | All 7 conditions (a)–(g) hold for all large `n`; `t`-uniformity on `(0, √n]` follows from monotonicity in `t`. |
| 2 | `Constants.lean:155` | `Setting.suppF_mem_Omega` | **MATCH** | **True as stated** (`2 s ≤ n` follows from `t_lo`, `t_hi`, `(a)`: `16 s ≤ M₀ log n ≤ t ≤ √n ⇒ n ≥ 256 s² ≥ 2 s`, or `(a)+(c)`), **but docstring's `(d)` sketch fails when `c_D > 1`** (see **M1**, **M2**). |
| 3 | `Contrast.lean:61` | `Qc_eq_Qscore` | **MATCH** | True for all `n ≥ 1`, all `D`, `S`, including `sy D = 0` (`ycen D = 0` for `n = 1` and for `n ≥ 2` when `sy D = 0`, so both sides are `0`). |
| 4 | `Contrast.lean:66` | `sy_sq_eq` | **MATCH** | Immediate from `ssd_sq_eq` (`Design/B1.lean:65`) for `n ≥ 2`. |
| 5 | `Contrast.lean:71` | `exists_contrastBasis` | **MATCH** | Standard orthonormal basis of `1^⊥ ⊆ ℝ^n` (e.g., explicit Helmert matrix) for `n ≥ 2`. |
| 6 | `Noise.lean:49` | `noise_prob` | **MATCH** | (N1) `≤ 2e^{-t}` by Laurent–Massart; (N2) `≤ e^{-t}` by (F2) with `2 log 2 + 4A + 4 ≤ 4A + 6 = C_A'`; (N3) `≤ 2e^{-t}` by (F3) with `2/(e - 1) ≤ 2` (handles `‖(I-M_S)μ‖ = 0` and `S = ∅`). |
| 7 | `Noise.lean:73` | `noise_consequences` | **MATCH** | (E1)–(E4) all exact: `n/(n-1) ≤ 3/2` for (E2), `m_n + s₀ ≤ C_m t` for (E3), `|S| log n ≤ 34 t = C_d t` via `2 M₀ ≥ s₀ + 1` for (E4) (including `S = ∅`, `s₀ = 0`, `s = 0`). |
| 8 | `CondLaw.lean:33` | `igMeasure_tail` | **MATCH** | Pushforward of `igMeasure ν β` by `v ↦ β / v` is `gammaMeasure ν`; `Iic 0` is null; union bound of `gammaMeasure_upper` + `gammaMeasure_lower` (if `ν - √(2νt) ≤ 0`, left tail set on `Ioi 0` is empty). |
| 9 | `CondLaw.lean:42` | `cond_theta` | **MATCH** | Exact Gaussian completion of square (`lem_slab_lintegral`), `Cov(A(θ - m_S)/√v) = M_S` with eigenvalues in `[0, 1)` and rank `≤ |S|`, (F2); holds for all `D`, `S` (incl. `S = ∅`, `modelPrior = 0`), `v > 0`, `t ≥ 0`. |
| 10 | `P1.lean:45` | `post_model_eq` | **MATCH** | `mS D S` equals `ell D S / modelPrior D S` up to a positive `S`-independent factor when `0 < sy D`; denominator `> 0` via `∅ ∈ Omega D`. |
| 11 | `P1.lean:53` | `thmTa` | **MATCH** | `Bev D M` forces `0 < bminus ≤ b₀ s_y² ≤ bplus M` (so `M` need not be `≥ 0` separately); `S0 ∈ Omega D` forces `modelPrior D S0 > 0`; `mcB` endpoint ratios give `κ²` cleanly. |
| 12 | `P1.lean:69` | `lemNum` | **MATCH** | `cmarg n b` matches `[P1]` eq. `(mc)` (`2^{-(n-1)/2} 2^{ν} = 2^{a₀ + 1/2}`); `Omega`, `modelPrior`, `Aof` are independent of `ε`; holds even without `hnc` or `2 ≤ p` (columns of `Aof` are centred even when constant). |
| 13 | `P1.lean:78` | `lemDenRho` | **MATCH** | Line-checked against `[P1] lem:den` l.337–358 and `X.md` §10(1): `hmu, hth` force `M, M' ≥ 0`; `Q^c_{S₀} ≤ ‖e‖² + M + M'` by `lem:slab` at `φ = θ*` (using `hnc`, valid at `s₀ = 0`); exponent bound on `v ∈ [1, 1 + n^{-1/2}] ⊆ [1, 2]` exact (`hsy` unused, harmless). |
| 14 | `Moment.lean:37` | `mid_det` | **MATCH** | Exact match to `X.md` §3 Step 4: `ell D S / ell D S'` uses `modelPrior` whose `WK` cancels even when `S' = S ∪ S₀ ∉ Ω` (`|S'| ≤ p ≤ 2p - 1` so `wPrior p |S'| > 0`); works for `s₀ = 0` (`hm` unused, harmless). |
| 15 | `Moment.lean:45` | `mid_prob` | **MATCH** | **True as stated** and derivable from `X.md` §3 Steps 1–3, 5, **with a subtle `c_D > 1` trap in Step 3** (`c_D^{-λj/2} ≤ c_D^{-j/2}` fails if `c_D > 1`; statement stays true because `h.nd` at `j = 1` forces `c_D < 1` whenever `s₀ < p`, and `Vsum = 0` when `s₀ = p`; see **M1**). |
| 16 | `SizeTail.lean:29` | `F1_prob` | **MATCH** | Markov from `lemNum`; `ε ↦ Nm` is continuous everywhere via `Qc_eq_Qscore`; `ϖ(|S| > m) = 0` (`m = K`) makes `F1ev` identically true. |
| 17 | `SizeTail.lean:36` | `sizeTail_det` | **MATCH** | Derivable from `thmTa`, `lemDenRho`, `F1ev`, `NoiseCons`, `(g)`, `lem:prior`(c) proof (`∑_{k>m} q_k ≤ 2^{-m}`), `lem:spec`(e), plus a short `cIG_pos` lemma (see **N1**). Handles `m = K` (`postProb = 0`) and `s₀ = 0`. |
| 18 | `Far.lean:21` | `far_det` | **MATCH** | Every constant in `X.md` §5 checks out (`Δ ≥ Λt/4`, `2b + Q_{S₀} ≤ 2N` by `(e)`, `ν log(1 + Δ/(2b + Q_{S₀})) ≥ 3t` by `(e)` + `Λ ≥ 48/log 2`, `2^{s₀+1} ≤ e^t` via `M₀ ≥ max 16 ((A+1)s)`). |
| 19 | `Good.lean:26` | `good_center` | **MATCH** | `sy D • (A *ᵥ slabMean n A (ystd D)) = M_S (μ + e)`; `‖M_S e - (I - M_S) μ‖² ≤ 2‖M_S e‖² + 2‖(I - M_S) μ‖² ≤ 2(C_P + Λ)t`. |
| 20 | `Good.lean:38` | `good_scale` | **MATCH** | `|Q_S - ‖e‖²| ≤ C_Q t`, `2b ≤ b̄`, `|‖e‖² - N| ≤ 2√(nt) + 2t ≤ 4√(nt)`, `b̄ + 1 ≤ (b̄ + 1)√(nt)` give `|(2b + Q_S)/n - 1| ≤ C_β √(t/n)` exactly. |
| 21 | `Good.lean:51` | `good_cond` | **MATCH** | Derivable cleanly from `good_center`, `good_scale`, `cond_law_integral`, `igMeasure_tail`, `cond_theta`; `|g| ≤ 6√(t/n) ≤ (C_v/2) n^{-1/4} ≤ 1/2` by `(f)` (`C_v ≥ 12`), giving `|s_y² v - 1| ≤ C_v √(t/n)` and `s_y² v ≤ 2`; `hd` kills the size disjunct. |

---

## 2. §7 Assembly Check (`Lean/SmcBvs/Dist/LemmaX.lean`)

**Verdict: MATCH (`sorry`-free, faithful to `X.md` §7).**

- `postProb_le_of_slices` (`l.68–95`): cleanly reduces `postProb D E` to per-model slice bounds using `postNum_univ_pos_lt_top hn D` (`0 < Z < ⊤`), finite subadditivity, and `ENNReal.toReal_add`.
- `postProb_bad_le` (`l.100–156`): partitions `Omega D` exhaustively into `EH` (`|S| > m_n`), `EM` (`d_t < |S| ≤ m_n`), `EF` (`|S| ≤ d_t ∧ L_S > Λt`), and `Good` (`|S| ≤ d_t ∧ L_S ≤ Λt`), applying `sizeTail_det`, `mid_det` + `hF2`, `far_det`, and `good_cond` to obtain `postProb D badX ≤ e^{-3t/2} + e^{-t} + e^{-t} + 3 e^{-t}`. (Minor cosmetic: `hmono` at `l.131–133` is unused.)
- `lemmaX_setting` (`l.159–229`): derives `16 ≤ t` from `n ≥ e^8` and `M₀ ≥ 16`, verifies `6 e^{-t} ≤ e^{-t/2}` and `7 e^{-t} ≤ 2 e^{-t/2}` via `e^{-8} ≤ 1/9`, and uses outer-measure `measure_mono` + `measure_union_le` against `noise_prob` (`5 e^{-t}`), `F1_prob` (`e^{-t}`), and `mid_prob` (`e^{-t}`).
- `lemmaX` (`l.237–251`): instantiates `LX.Par` and delegates to `lemmaX_setting`, matching the CP3 lead-fixed statement verbatim.

---

## 3. Coarse-from-Ingredient Derivability Check

All 7 coarse sub-lemmas (`noise_prob`, `mid_det`, `mid_prob`, `F1_prob`, `sizeTail_det`, `far_det`, `good_cond`) were checked end-to-end against their ingredients + `X.md`:

- **`noise_prob`**: directly derivable from `exists_contrastBasis`, `laurentMassart_upper/lower`, `lem_chi_a` + `chiSqMgf_proj`, and `gaussianReal_abs_gt_le_sigma`. No missing hypotheses.
- **`mid_det`**: directly derivable from `post_model_eq`, `Qc_eq_Qscore`, `lem:prior`(b), `lem:spec`(d),(e) (Cauchy interlacing for `D_{S'}/D_S ≤ (n+1)^{|S'|-|S|}`). No missing hypotheses.
- **`mid_prob`**: derivable from `noise_consequences` `(E3)`, Lemma V(a) (`X.md` §1, to be proved as a helper in `Moment.lean` using `QcScore`/`McSmooth` already in `LinAlg/SpectralCore.lean`), `lintegral_exp_quad`, `lem:prior`(e), and `h.nd`, **subject to M1** (handling `c_D > 1` either by restoring `min P.cD 1` in `N0Cond` (d) or deriving `P.cD < 1` from `h.nd` when `s₀ < p`).
- **`F1_prob`**: directly derivable from `lemNum` + Markov (`mul_meas_ge_le_lintegral₀`), using `Qc_eq_Qscore` for continuity/measurability of `ε ↦ Nm`. No missing hypotheses.
- **`sizeTail_det`**: directly derivable from `thmTa`, `lemDenRho`, `F1ev`, `NoiseCons`, `N0Cond` (a),(b),(g), `lem:prior`(c) proof (`∑_{k>m} q_k ≤ 2^{-m}`), `lem:spec`(e), **plus `cIG_pos` (N1)**. No missing hypotheses.
- **`far_det`**: directly derivable from `post_model_eq`, `Qc_eq_Qscore`, `ycen_noise`, `hE.N3`, `hC.E1/E2/E4`, `lem:spec`(b),(e), `N0Cond` (e), and `h.suppF_mem_Omega`. No missing hypotheses.
- **`good_cond`**: directly derivable from `good_center`, `good_scale`, `cond_law_integral`, `joint_lintegral`, `igMeasure_tail`, `cond_theta`, `hC.E2`, and `N0Cond` (f). No missing hypotheses.

---

## 4. Explicit Rulings on W2's Seven Flags

1. **Dropping `WLOG c_D ≤ 1` (`Constants.lean:101`):** **MINOR — recommend restoring `min P.cD 1` in `N0Cond` (d).**
   - `c_D ≤ 1` *is* used in `X.md` §3 Step 3 (l.114 → l.117): the step `c_D^{-λ j / 2} ≤ c_D^{-j / 2}` (with `λ = (4A+1)/(4A+2) < 1`) **reverses direction** for `c_D > 1`. It was also implicitly assumed in W2's docstring for `Setting.suppF_mem_Omega` (`n^{1/8} ≥ e^s` fails when `c_D > 1`).
   - Remarkably, **neither `mid_prob` nor `Setting.suppF_mem_Omega` becomes false**: in `mid_prob`, when `s₀ = p`, `Vsum = 0` trivially; when `s₀ < p`, `1 ≤ min(m_n, p - s₀)`, and since `D_{S₀ ∪ J}/D_{S₀} < (n + 1)^1` strictly for every `|J| = 1`, `h.nd` at `j = 1` automatically forces `P.cD < 1`! Still, replacing `P.cD` with `min P.cD 1` in `N0Cond` (d) is a 1-line fix in `Constants.lean` that keeps `X.md` §3 Step 3 literal (via `NDAvg` monotonicity) and avoids the extra `c_D < 1` proof.
2. **`Setting.suppF_mem_Omega` (`Constants.lean:155`):** **ACCEPT STATEMENT, FIX DOCSTRING (MINOR M2).**
   - Good catch by W2 that `X.md` uses `S₀ ∈ Ω` silently. The Lean theorem is 100% true even when `c_D > 1`: `h.t_lo`, `h.t_hi`, and `(a)` directly give `16 s ≤ (A + 1) s log n ≤ M₀ log n ≤ t ≤ √n ⇒ n ≥ 256 s² ≥ 2 s` (5-line proof, no `(d)` needed).
3. **`c_IG` defined as `sInf`, with `cIG_pos` still needed (`Constants.lean:42`):** **ACCEPT (NOTE N1).**
   - Exact definition. W1 will need `cIG_pos` (for `sizeTail_det`) and `cIG_le` (for `lemDenRho`), both immediate from `IsCompact.exists_isMinOn` on the continuous positive density `igDens (a0 + 1/2) (bplus M)` over `Set.Icc 1 2` (`0 ≤ M`).
4. **`(b), (c), (e)` imposed for all `t ∈ (0, √n]` in `N0Cond` (`Constants.lean:96–100`):** **ACCEPT (`MATCH`).**
   - All five inequalities inside the `∀ t` quantifier are monotone increasing in `t` on `(0, √n]` (for `n ≥ 2` and `eps2 < 1`), so the `∀ t` form is logically equivalent to evaluating at `t = √n` (`X.md` l.51) and strictly cleaner for consumers.
5. **`lemDenRho` with `ρ′ ≤ B` (`P1.lean:78`; `X.md` §10 item (1)):** **ACCEPT (`MATCH`).**
   - Line-checked against `[P1]` `lem:den` (l.337–358). All constants (`cmarg`, `cIG`, `bplus`, `n^{-1/2}`) and every exponent inequality on `v ∈ [1, 1 + n^{-1/2}]` check out identically with `σ = 1` and `R_n` replaced by `M + M'`. (`hsy` is unused in the proof, harmless.)
6. **`s₀ = 0` throughout (`X.md` §10 item (5)):** **ACCEPT (`MATCH`).**
   - Checked `s₀ = 0` (`β = 0`, `S₀ = ∅`, `μ = 0`, `θ* = 0`, `ρ' = 0`) across all 21 sub-lemmas and §7 assembly: `M₀ ≥ 16` still enforces `2 M₀ ≥ s₀ + 1` in `(E4)` and `(s₀ + 1) log 2 ≤ t` in `far_det`; `DS D ∅ = 1`, `wPrior p 0 = 1/2`, `An n p 0 = 2`, non-superset sum in `mid_det` is empty, `Far = ∅`, `cond_theta` at `S = ∅` is `0 ≤ RHS`. Zero issues.
7. **Measurability notes:** **ACCEPT (NOTE N2).**
   - Outer measure in `LemmaX.lean`, `noise_prob`, `F1_prob`, `mid_prob` eliminates top-level measurability obligations.
   - Inside `F1_prob` (`ε ↦ Nm` continuous everywhere via `Qc_eq_Qscore`), `mid_prob` (`NoiseEv` closed, `1_{NoiseEv} * Vsum^λ` measurable), `noise_prob` (finite union of continuous preimages), and `good_cond` (`B_v` measurable for `cond_law_integral`, `θ`-slice bounded pointwise by `cond_theta`), every required measurability fact is elementary.

---

## 5. Detailed Findings

### MINOR

- **M1 (`Constants.lean:101`, `Moment.lean:45`) — `WLOG c_D ≤ 1` dropped in `N0Cond` (d), breaking `X.md` §3 Step 3 when `c_D > 1`:**
  - *Issue:* In `X.md` l.114 → l.117, `[c_D(n+1)]^{-λ j / 2} ≤ c_D^{-j/2} n^{-λ j / 2}` uses `c_D^{-λ j / 2} ≤ c_D^{-j / 2}` (`0 < λ < 1`), which fails for `c_D > 1`. While `mid_prob` remains true as stated (when `s₀ = p`, `Vsum = 0`; when `s₀ < p`, `h.nd` at `j = 1` forces `P.cD < 1` since `D_{S₀∪J}/D_{S₀} < n + 1`), following `X.md` §3 Step 3 literally will stall unless `c_D ≤ 1` is available.
  - *Recommended fix:* Change `P.cD ^ (-(1 : ℝ) / 2)` to `(min P.cD 1) ^ (-(1 : ℝ) / 2)` in `N0Cond` (`Constants.lean:101`). Then `mid_prob` can pass to `cD' := min P.cD 1 ≤ 1` via 1-line `NDAvg` monotonicity, with zero change to `lemmaX` or any other file.

- **M2 (`Constants.lean:152–154`) — Docstring proof sketch of `Setting.suppF_mem_Omega` invalid for `c_D > 1`:**
  - *Issue:* The docstring claims `n^{1/8} ≥ e^s` from `(d)` gives `n ≥ e^{8s} ≥ 2s`. For `c_D = e^{2s}(8A+4)`, `(d)` becomes `1 ≤ n^{1/8}` and does not imply `n ≥ 2s`.
  - *Recommended fix:* Either adopt M1 (which restores `n^{1/8} ≥ e^s`) or prove `Setting.suppF_mem_Omega` directly from `h.t_lo`, `h.t_hi`, `(a)` (`16 s ≤ M₀ log n ≤ t ≤ √n ⇒ n ≥ 256 s² ≥ 2 s`, `s = 0` trivial) and update the docstring.

### NOTE

- **N1 (`Constants.lean:42`, `SizeTail.lean:36`, `P1.lean:78`) — `cIG_pos` and `cIG_le` helpers needed in X1/X4:**
  - Add `cIG_pos {M : ℝ} (hM : 0 ≤ M) : 0 < cIG M` and `cIG_le {M v : ℝ} (hM : 0 ≤ M) (hv : v ∈ Set.Icc 1 2) : cIG M ≤ igDens (a0 + 1 / 2) (bplus M) v` in `Constants.lean` via `IsCompact.exists_isMinOn`.
- **N2 (`P1.lean:78`, `Moment.lean:37`, `LemmaX.lean:131`) — Harmless extra hypotheses / unused local:**
  - `hsy` in `lemDenRho` and `hm` in `mid_det` are not strictly needed by their proofs (both are trivially discharged at their call sites). `hmono` at `LemmaX.lean:131–133` is unused.
- **N3 (`Noise.lean`, `Moment.lean`, `SizeTail.lean`, `CondLaw.lean`) — Measurability for Markov & `cond_law_integral`:**
  - Confirm `Qc_eq_Qscore` is used to prove `Continuous (fun ε => Nm (noiseData X β ε) ε 𝒜)` in `F1_prob` (bypassing `sy = 0`), and `IsClosed {ε | NoiseEv ... ε}` in `mid_prob` so `1_{NoiseEv} * Vsum^λ` is measurable without extra hypotheses.
