# CP2b Statement-Fidelity Read

**Verdict:** `MATCH` (0 BLOCKING, 2 MINOR, 4 NOTE)  
**Score:** **9.5 / 10**  
**Reviewer:** Neon partner (read-only statement & definition fidelity audit; proofs not reviewed)  
**Target commit:** `490b6492` (branch `lean/thm1`)  
**Counterexample check:** No source step in `[P1]`, `L-HELL.md`, `L-SCALE.md`, `B1.md`, `B2core.md`, `B2.md`, `L-DES.md`, or `D/PROOF.md` was found to be false as written.

---

## 1. Posterior (`Posterior/GaussInt.lean`, `Posterior/ClosedForm.lean`)

**Sources:** `[P1] lem:slab` (l.68–81), `prop:closed` (l.155–163) & eq. `(m)`, guard G-a.  
**Definitions checked:** `slabG` (`ClosedForm.lean:37`), `likG` (`:43`), `Aof` (`:155`), `DS` (`:158`), `QS` (`:161`), `nuPost` (`:218`), `bPost` (`:224`), `mS` (`:227`), `igMeasure` (`:342`). All match `[P1]` verbatim (`slabDens_eq` and `lik_eq` verify exact normalising-constant agreement with `Prior/Slab.lean` and `Posterior/Basic.lean`).

| Lean name (`file:line`) | Source item | Verdict | One-line reason |
|---|---|---|---|
| `lintegral_exp_neg_quad` (`Posterior/GaussInt.lean:117`), `lintegral_exp_neg_quad_shift` (`:159`) | `[P1] lem:slab` Gaussian integral (l.80) | **MATCH** | Exact `(2π)^{|κ|/2} det(B)^{-1/2}` for `B.PosDef` (handles empty `κ` uniformly). |
| `lem_slab_lintegral` (`Posterior/ClosedForm.lean:73`) | `[P1] lem:slab` (l.68–73) | **WEAKER** (integral part **STRONGER**) | Matches integral identity for `1 ≤ n`, `0 < v` (needs only `n ≥ 1` vs `n ≥ 3`, handles `k = 0`), but does not export the second sentence (conditional law `θ | S, v, y ~ N_k(nH⁻¹AᵀY, nvH⁻¹)`); see M1. |
| `slab_lik_lintegral` (`Posterior/ClosedForm.lean:196`) | `[P1] lem:slab` instantiated for `slabDens`, `lik` | **MATCH** | Exact integral of `slabDens D S v θ * lik D S θ v` for `1 ≤ n`, `0 < v`. |
| `marginal_lik_lintegral` (`Posterior/ClosedForm.lean:354`) | `[P1] prop:closed` eq. `(m)` (l.158–159) | **STRONGER** | Exact `∫⁻_{v>0} ∫⁻ slab·IG·lik = m(S)` (`mS`) for all `1 ≤ n` and any `D` (no validity restriction). |
| `cond_law_integral` (`Posterior/ClosedForm.lean:387`), `joint_lintegral` (`:404`) | `[P1] prop:closed` $v$-conditional law (l.162, paper eq. `condpost`) | **MATCH** | Exact `∫⁻_B ∫⁻ joint = π(S) m(S) · IG(ν, b₀ + Q_S/2)(B)` for measurable `B`. |
| `postNum_univ_pos_lt_top` (`Posterior/ClosedForm.lean:429`), `postProb_mem_Icc` (`:440`) | Guard **G-a** (`PAPER_DELTA.md` D3) | **STRONGER** | Proves `0 < postNum D univ < ∞` and `postProb D E ∈ [0, 1]` for all `1 ≤ n` and every `D` (not only non-exceptional `D`, `n ≥ 2`). |

---

## 2. Hellinger (`Hellinger/Reduction.lean`)

**Sources:** `shared/L-HELL.md` §3 (H-pop, H-id), guard G-b.  
**Definitions checked:** `affA` (`:88`), `affB` (`:91`), `hellAff` (`:189`), `centMean` (`:291` = $C X^{\mathrm r} c$), `fitCent` (`:294` = $s_y X_S \theta = C X^{\mathrm r} \beta_{\text{orig}}$ by `fitCent_eq`). All match `L-HELL.md` verbatim.

| Lean name (`file:line`) | Source item | Verdict | One-line reason |
|---|---|---|---|
| `lintegral_sqrt_phi_mul` (`Hellinger/Reduction.lean:118`) | `L-HELL.md` §4 Claim 1 (`H.md`) | **MATCH** | Exact univariate Gaussian affinity `affA s₁ s₂ * affB s₁ s₂ (m₁ - m₂)` for `0 < s₁, s₂` (proved without axiom G1). |
| `pointwise_bound` (`Hellinger/Reduction.lean:139`) | `L-HELL.md` §4 H.4 / (H.1) | **MATCH** | Exact `1 - A B ≤ (v/s - 1)² + min{1, d²/(4s)}` for `0 < v, s`. |
| `hellAff_mem_Icc` (`Hellinger/Reduction.lean:223`), `hellinger_sq` (`:246`) | Guard **G-b** | **STRONGER** | Affinity lies in `[0, 1]` and `hellinger² = 1 - hellAff` for all `v₁, v₂ : ℝ` (including `≤ 0`). |
| `hellinger_sq_le` (`Hellinger/Reduction.lean:260`) | `L-HELL.md` §3 **(H-pop)** general target (l.35–39) | **MATCH** | Exact `d_H² ≤ (v/s - 1)² + E_x min{1, (m₁ - m₂)²/(4s)}` for measurable `m₁, m₂` and `0 < v, s`. |
| `dH_sq_le` (`Hellinger/Reduction.lean:388`) | `L-HELL.md` §3 **(H-pop)** for `f*` (l.40) | **MATCH** | Exact specialisation to `dH`, `sigma2Orig`, `fittedMean`, `trueMean` for `0 < sigma2Orig D v`, `tr.σ n ≠ 0` (both hold on non-exceptional `D`, `v > 0`, `GaussianLinearModel`). |
| `H_id` (`Hellinger/Reduction.lean:337`) | `L-HELL.md` §3 **(H-id)** (l.44–48) | **STRONGER** | Exact three identities $\Delta = \bar\varepsilon\mathbf 1 + (\hat\mu - \mu)$, $\mathbf 1^\top(\hat\mu-\mu)=0$, $n^{-1}\sum\Delta_i^2 = \bar\varepsilon^2 + \|\hat\mu-\mu\|^2/n$ for `n ≠ 0` with no retained-set restriction. |

---

## 3. Scale (`Scale/Basic.lean`)

**Sources:** `shared/L-SCALE.md` §3 items 1–6.  
**Definitions checked:** `affineY` (`:99`), `scaleY` (`:265`), `TruthSeq.affine` (`:216`). Exact match to $\tilde y = (y-a)/c$ and $(\tilde\alpha, \tilde\beta, \tilde\sigma) = ((\alpha^*-a)/c, \beta^*/c, \sigma^*/c)$.

| Lean name (`file:line`) | Source item | Verdict | One-line reason |
|---|---|---|---|
| `isConstVec_affineY` (`Scale/Basic.lean:144`), `exceptional_affineY` (`:150`), `postProb_affineY` (`:180`) | `L-SCALE.md` §3 item 1 (posterior & non-constancy) | **STRONGER** | Standardised-scale posterior is identically invariant (`postProb (affineY a c D) E = postProb D E`) for `n ≠ 0`, `0 < c`, with no `p_ret ≥ 2` or non-constancy assumption. |
| `betaOrig_affineY` (`Scale/Basic.lean:186`), `sigma2Orig_affineY` (`:192`), `fittedMean_affineY` (`:199`) | `L-SCALE.md` §3 items 2 & 6 (original units & intercept) | **STRONGER** | Exact $b(\sigma\theta) = \sigma b(\theta)$, $\sigma^2 \mapsto c^2\sigma^2$, and fitted mean $a + c\,\text{fittedMean}$ for `n ≠ 0`, `0 < c`. |
| `hellinger_affine` (`Scale/Basic.lean:56`), `dH_affine` (`:237`) | `L-SCALE.md` §3 item 3 (distance, B0.1) | **STRONGER** | Draw-by-draw `d_H` preservation for `n ≠ 0`, `0 < c n` (even without `v > 0`). |
| `postProb_dH_affine` (`Scale/Basic.lean:252`) | `L-SCALE.md` §3 item 4 (events) | **STRONGER** | Exact posterior event equality for arbitrary `B : Set ℝ` (not restricted to Borel sets) and arbitrary model set `𝒮`. |
| `S0_affine` (`Scale/Basic.lean:274`), `beff_affine` (`:280`), `rowLaw_affine` (`:298`), `iidLaw_affine` (`:335`) | `L-SCALE.md` §3 item 5 (truth & data law) | **MATCH** | Exact preservation of `S0`, `beff`, `p`, `Px`, `rowLaw`, and `iidLaw` under `0 < c n` (see N3 for a convenience wrapper on the six structures). |

---

## 4. Sub-exponential Tails & B1 (`Probability/SubExp.lean`, `Design/B1.lean`)

**Sources:** `E_bridges/B1.md` (B1.0, B1.1, B1(a)–(c)), `B2core.md` Step 2 tails.  
**Definitions checked:** `SubG` (`SubExp.lean:70`, `∫⁻` form avoids Bochner-0 trap), `colVar`, `colMean`, `zstd`, `sratio`, `E1x`, `E1D`, `muVec`, `thetaVec` (`B1.lean:36–276`). All match `B1.md` and `Model/Truth.lean` (`colVar/colMean/zstd` defeq to `TruthSeq`).

| Lean name (`file:line`) | Source item | Verdict | One-line reason |
|---|---|---|---|
| `SubG.tail_abs` (`Probability/SubExp.lean:214`) | `B1.md` B1.0(i) (l.29) | **STRONGER** | Non-strict `t ≤ |Y ω|`, exact `2 exp(-t²/(2v))` for `0 < v`, `0 ≤ t`, without `IsProbabilityMeasure`. |
| `SubG.lintegral_pow_le` (`Probability/SubExp.lean:297`), `SubG.lintegral_sq_le` (`:313`) | `B1.md` B1.0(ii)–(iii) (l.29); `B2core.md` (3) | **STRONGER** | Proves exact even-moment and second-moment bounds for `0 ≤ v` (unifying `v = 0` with `v > 0`; `PAPER_DELTA.md` G1). |
| `one_le_of_subG_sq` (`SubExp.lean:580`), `B1_1_upper` (`:597`), `B1_1_lower` (`:613`), `_centered` (`:629, :644`) | `B1.md` Lemma B1.1 (l.37–38) | **MATCH** | Exact `K ≥ 1`, `16 K⁴` on `0 ≤ λ ≤ 1/(4K²)`, and `8 K⁴` on `μ ≥ 0`. |
| `B1_lower_tail` (`:668`), `B1_upper_tail` (`:684`), `B1_mean_tail` (`:713`) | `B1.md` proof of (a) tails (1)–(3) (l.49–56) | **MATCH** | Exact constants `3/4, 512`, `4/3, 576`, and `1/2, 8`. |
| `B2_shifted_moments` (`:776`), `B2_lower_tail` (`:736`), `B2_upper_tail` (`:752`) | `B2core.md` Step 2 (4)–(5) & tails (l.53–65) | **MATCH** | Exact constants `128 K⁴`, `(3/2)(8K²)^k`, `4/5` with `6400 K⁴`, and `2` with `768 K⁴`. |
| `B1a_one_le` (`Design/B1.lean:207`), `B1a_col` (`:134`), `B1a_prob` (`:188`) | `B1.md` (a) (l.13) | **MATCH** | Exact `1 ≤ K` and `P(𝓔₁ᶜ) ≤ 4p exp(-n/(576 K⁴))` for `3 ≤ n`. |
| `B1b_retained` (`:241`), `B1b_pret` (`:249`), `B1b_theta_ne_zero_iff` (`:253`), `B1b_support` (`:259`), `B1b_Dn` (`:266`) | `B1.md` (b) (l.14–15) | **MATCH** | Exact deterministic consequences on `E1D`: `p_ret = p`, `supp θ* = supp β*`, `2 ≤ p_ret` for `2 ≤ p`. |
| `B1c_mu_sq` (`:317`), `B1c_theta_sq` (`:356`), `B1c` (`:390`) | `B1.md` (c) (l.16–19) | **WEAKER** (harmless; see N1) | Exact bounds on `‖μ‖²`, `‖θ*‖²`, and `(‖μ‖²+‖θ*‖²)/n` (explicitly takes `2 ≤ n`, `0 ≤ bbar`, `0 ≤ σ`, all implied by `thm_th_dist`); omits `L_{S₀} ≤ (‖μ‖²+‖θ*‖²)/n` (unused by `L-DES.md` / `PROOF.md` Step 4). |

---

## 5. Net & B2 Deterministic Core (`LinAlg/Net.lean`, `Design/B2.lean`)

**Sources:** `E_bridges/B2core.md` (Steps 0–4), `E_bridges/B2.md` ((a)–(e)).  
**Definitions checked:** `Cq` (`B2.lean:25`), `qwin` (`:28`), `mcut` (`:32`), `cD` (`:165`), `FW` (`:169`), `NDAvg` (`:196`), `Xmat` (`:261`), `zrow` (`:265`), `supSize` (`:269`), `E1` (`:273`), `E2` (`:279`), `Edes` (`:285`), `Qpop` (`:469`), `Qemp` (`:473`), `c2` (`:630` = `10⁻⁵`), `NBcond` (`:639`), `nB` (`:693`). All match `B2core.md`, `B2.md`, and `L-DES.md` verbatim.

| Lean name (`file:line`) | Source item | Verdict | One-line reason |
|---|---|---|---|
| `card_separated_le` (`LinAlg/Net.lean:29`), `exists_net` (`:82`), `exists_net_linear` (`:246`) | `B2core.md` Step 3 volumetric bound (l.67–70) | **MATCH** | Exact `(1 + 2/ε)^d` and `21^{dim V}` net bounds for finite-dimensional normed spaces. |
| `net_lower` (`LinAlg/Net.lean:131`), `quad_lower_of_net` (`:186`) | `B2core.md` Steps 1–3 deterministic net step (l.71–77) | **MATCH** | Exact `‖T y‖² ∈ [4/5, 2]` on `1/10`-net (plus vanishing on `ker F`) ⇒ `Q̂ ≥ ½ Q` everywhere. |
| `window_arith` (`Design/B2.lean:45`), `window_min_le` (`:140`) | `B2.md` (d) (l.28–31, 76–88) | **MATCH** | Exact `m_n(M log n) + s ≤ ⌈C_q M log n⌉` and clipped `min(m_n(t) + s₀, p) ≤ q_n(M)` for `t ≤ M log n`, `n ≥ 2`, `M ≥ 1`, `A ≥ 1`, `2 ≤ p ≤ n^A`, `s₀ ≤ s`. |
| `DG` (`Design/B2.lean:179`), `ND` (`:211`) | `B2.md` (b)–(c) (l.25–27) | **STRONGER** | Exact `(DG)` and `(ND)` under `FW A q g₀` (handles `J = ∅` too; proved via `Dfac_ratio_ge_lambdaMin`). |
| `gram_floor` (`Design/B2.lean:334`) | `B2.md` (a) (l.24) | **MATCH** | Exact sharper floor `c_ψ / 4 ≤ λ_min(G_T)` for `1 ≤ |T| ≤ q` on `E₁ ∩ E₂(q)` under `A5` (`n ≥ 1`). |
| `exists_netQ` (`:498`), `Qemp_lower_of_net` (`:530`), `E2_of_net` (`:583`) | `B2core.md` Steps 0–4 deterministic core | **MATCH** | Exact implication from null-direction vanishing + net `[4/5, 2]` bounds (card `≤ 21^{1+q'}`) to `E2 m σ Γ q D`. |
| `exists_nB` (`:643`), `nB_spec` (`:696`), `window_entropy_le` (`:709`) | `B2.md` (e) second sentence (l.32–34, 90–92) | **MATCH** | Exact `n_B(s, A, L) ≥ 3` and `q_n log(ep/q_n) ≤ c₂ n / L⁴` for `n ≥ n_B`, `2 ≤ p ≤ n^A`, `1 ≤ M ≤ √n/log n`. |
| `FW_of_Edes` (`:768`), `DG_of_Edes` (`:780`), `ND_of_Edes` (`:792`), `W_of_Edes` (`:804`) | `L-DES.md` §3 (iii), (v) (DG), (ND), (W) | **MATCH** | Exact assembly with `g₀ = c_ψ / 8` and `c_D = cD (c_ψ / 8)`. |

---

## 6. L-DES Assembled (`Design/LDes.lean`)

**Sources:** `shared/L-DES.md` §3 (P), (i)–(v); `D/PROOF.md` Step 4 (l.324–335).  
**Definitions checked:** `Gam` (`:24`, defeq to `Matrix.of (tr.corr n)`), `wzs` (`:29`, defeq to `tr.wz`), `SGq` (`:127`), `EdesX` (`:264`), `DesConclusions` (`:707–729`). All match `L-DES.md` §3 and `Assumptions/Basic.lean`.

| Lean name (`file:line`) | Source item | Verdict | One-line reason |
|---|---|---|---|
| `Gam_posSemidef` (`Design/LDes.lean:101`) | `B2core.md` Step 0 (`Γ ⪰ 0`) | **MATCH** | Exact PSD of `Gam Px` under `∀ j, MemLp (x ↦ x j) 2 Px` (from `SubGaussian.memLp_two`). |
| `SGq_of_mgf` (`Design/LDes.lean:673`) | `L-DES.md` §2 crosswalk (`A4` ⇒ `SG_q`) | **MATCH** | Exact bridge from `SubGaussian.mgf_le` at window `c` to `SGq (tr.Px n) L q` for `q ≤ c log n`. |
| `null_ae` (`Design/LDes.lean:213`) | `B2core.md` Step 1 (`P(𝓝_T) = 1`) | **MATCH** | Exact a.s. vanishing on all null directions of `Qpop (Gam Px) T` across all `n` rows. |
| `Edes_prob_sample` (`:509`), `Edes_prob_sample5` (`:542`), `Edes_prob_data` (`:617`) | `L-DES.md` §3 (P) first sentence (l.61–62); `B2.md` (e) | **MATCH** | Exact `4p e^{-c₁ n/K⁴} + e^{-c₂ n/K⁴} ≤ 5p e^{-c₂ n/K⁴}` lifted to `tr.iidLaw n` outer measure (`1 ≤ K` is implied by `hL : 1 ≤ L` in `thm_th_dist`). |
| `DesConclusions` (`:707`), `ldes_truth` (`:738`) | `L-DES.md` §3 (P), (i)–(v); `D/PROOF.md` Step 4 (l.324–335) | **MATCH** | All hypotheses (`1 ≤ L, A, M`, `0 < cψ`, `0 ≤ bbar`, six assumption structures) are directly implied by `thm_th_dist` + `M ≥ 1`; delivers `P n (E_desᶜ) ≤ 5p e^{-c₂ n/L⁴}` and all of (i)–(v) (`𝒟_n`, `p_ret = p`, `E₂`, `FW`, `(E; M_E)`, `(C; M_C)`, `(DG)`, `(ND)`, `(W)`) cleanly for `PROOF.md` Step 4. |

*(Note: `B2core.md` Corollary B2c (raw-scale second-moment bound) is not stated in `B2.lean`/`LDes.lean`; it is unused by both `L-DES.md` §3 and `D/PROOF.md`.)*

---

## 7. Non-Vacuity (`ThmD/NonVacuity.lean`)

**Sources:** `ThmD/Statement.lean` (guard G-d).

| Lean name (`file:line`) | Source item | Verdict | One-line reason |
|---|---|---|---|
| `nonvacuous_general` (`ThmD/NonVacuity.lean:205`), `nonvacuous` (`:213`) | Guard **G-d** vs `ThmD/Statement.lean:25–30` | **STRONGER** | Matches `thm_th_dist`'s exact parameter signature `(s : ℕ) (A L cψ bbar : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ) (hbbar : 0 < bbar)` and jointly satisfies all six assumption structures for *every* admissible constant tuple (not just one point). |

---

## 8. Check of `Lean/PAPER_DELTA.md`

- **Row G1:** Accurate in substance (`B1.md` B1.0(ii) states `κ > 0`, while `SubG.lintegral_pow_le` proves `v ≥ 0`), and no paper text change is needed. Minor wording tweak recommended: `B2core.md` l.51–53 *did* explicitly handle `σ = 0` separately (`"when σ = 0, Y = 0 a.s. … trivial when σ = 0"`), so saying `"B1.0 as written excludes the case B2core uses"` slightly overstates it (see M2).
- **Row G2:** Accurate that `b̄ ≥ 0`, `σ* ≥ 0`, `n ≥ 2` are implicit in `B1.md` (c) and implied by the paper's assumptions. Minor accuracy tweak recommended: `Var(x_j) > 0` is already explicit in `B1.md` l.8, and `"(SG₁) is read with a finite expectation"` belongs to `B1a_prob` / `SubG`, not the deterministic `B1c` (see M2).
- **Row D3:** Worth updating `"Posterior/Conjugacy.lean (planned)"` and `"Guard lemma G-a"` to reflect that G-a and the closed forms are now proved in `Posterior/ClosedForm.lean`.
- **New rows needed?** None — every CP2b module matches its source's statements and constants (the rational bounds in `Net.lean` and `21 ≤ e⁴` in `LDes.lean` are internal proof steps leaving all constants identical).

---

## 9. Findings

### BLOCKING: 0
None.

### MINOR: 2

1. **M1 [MINOR] — Conditional Gaussian law `θ_S | S, v, y ~ N_k(n H_S⁻¹ z_S, n v H_S⁻¹)` not yet exported from `Posterior/ClosedForm.lean`**
   - **Where:** `Posterior/ClosedForm.lean:73–116` (`lem_slab_lintegral`, internal `hpt`) vs `[P1] lem:slab` (l.73) & `prop:closed` (l.162).
   - **Issue:** `lem_slab_lintegral` proves the integral identity and `cond_law_integral` proves the $v$-conditional law, but the normalised conditional Gaussian density of `θ | S, v, y` is only proved inline (`hpt`). `X.md` §6 ($\theta$-step, l.167) needs this conditional law.
   - **Fix:** Export the pointwise factorisation / conditional law of `θ | S, v, y` as a standalone lemma in `ClosedForm.lean` (or in the upcoming contrast/X module).

2. **M2 [MINOR] — Small accuracy/staleness polishes in `Lean/PAPER_DELTA.md` (rows G1, G2, D3)**
   - **Where:** `Lean/PAPER_DELTA.md:17, 19–20`.
   - **Fix:** In G1, clarify that `B2core.md` l.51–53 handled `σ = 0` by a separate `Y = 0 a.s.` remark while Lean unifies `v ≥ 0` in `SubG.lintegral_pow_le`. In G2, attribute the finite-mgf reading of `(SG₁)` to `B1a_prob` / `SubG` (not `B1c`) and drop `Var(x_j) > 0` from "implicit" (already explicit in `B1.md` l.8). In D3, note G-a and the closed forms are now proved in `Posterior/ClosedForm.lean`.

### NOTE: 4

1. **N1 [NOTE] — `B1c` omits `L_{S₀} ≤ (‖μ‖² + ‖θ*‖²)/n` (`Design/B1.lean:388–390`):** Documented in the docstring; unused by `L-DES.md` §3 / `PROOF.md` Step 4 and immediately obtainable from `Qscore_le_J` once the contrast matrix $U$ is introduced.
2. **N2 [NOTE] — `ldes_truth` wraps `n_0` existentially (`Design/LDes.lean:742`):** Matches `thm_th_dist` and `PROOF.md` Step 4. All components (`nB`, `window_entropy_le`, `SGq_of_mgf`, `Edes_prob_sample5`, `Edes_prob_data`) are exported separately for the CP3 sequence-uniform companion theorem (`PAPER_DELTA.md` S1).
3. **N3 [NOTE] — Convenience wrapper for `Scale/Basic.lean`:** Packaging the preservation of the six assumption structures (`Assumptions/Basic.lean`) under `TruthSeq.affine` (a ~10-line corollary of `S0_affine`, `beff_affine`, `iidLaw_affine`) will streamline `PROOF.md` Step 1.
4. **N4 [NOTE] — Dual `SmcBvs.colVec` definition (`Design/B1.lean:289` vs `LinAlg/SpectralDet.lean:233`):** Both sit in `namespace SmcBvs` with different types; rename `B1.lean`'s internal helper (e.g. `centColVec`) if an unqualified call site ever imports both.
