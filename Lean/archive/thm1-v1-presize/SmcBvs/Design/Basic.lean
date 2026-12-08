import SmcBvs.Design.LDes
import SmcBvs.Design.BR

/-!
# L-DES: design events (`shared/L-DES.md` v1.1; W3-DIST B1, B2-core, B2; `Dept/a6_snr/BRIDGE.md` Lemma BR)

The design events `E1`, `E2 q`, `Edes q` (`Design/B2.lean`); (P) `P(Edes(q)ᶜ) ≤ 4p e^{-c₁n/L⁴} + e^{-c₂n/L⁴}`
(B1 via sub-Gaussian ⇒ sub-exponential Chernoff for `ζ_j² - 1`, `Design/B1.lean`; B2-core via a 1/10-net on the
unit sphere of a `(1+q')`-dimensional coordinate subspace and a two-sided Bernstein bound, `LinAlg/Net.lean`,
`Probability/SubExp.lean`, both PROVED here, no axiom); (i) retained columns; (ii) sparse lower isometry; (iii)
`λ_min(G_T) ≥ c_ψ/8`; (iv)′ (E; 2κ̄), (C; 16κ̄/c_ψ) on `𝓔⁺_des = 𝓔_des ∩ 𝓔₀` (LOCK v1.1, `Design/BR.lean`); (v) (DG), (ND), (W) by interlacing; the window lemmas D-1.1
(`⌈C_q M log n⌉ ≤ (C_q M + 1) log n`, `qwin_le_log`) and `n_B` (`Design/B2.lean`).

Status: PROVED (CP2, W2 assembly in `Design/LDes.lean`; v1.1 assembly in `Design/BR.lean`); no axioms. Names → items:

* (L1) null event `𝓝_T` has probability one: `null_ae` (`hnull_ae` for `E2_of_net`).
* (L2) `Gam Px` (= `Matrix.of (tr.corr n)`, `Gam_eq`) is PSD (`Gam_posSemidef`), `Gam_diag`, `variance_wzs`.
* (L3) (P): `Edes_prob_sample`, `Edes_prob_sample5` (sample law `Measure.pi Px`), `Edes_prob_data`
  (data law `tr.iidLaw n`, outer measure); union bound `hbd_prob`, scalar tails `tail_dir`, numeric `numeric_union`.
* (P⁺) `E0_prob_sample`, `EdesPlus_prob_sample5`, `EdesPlus_prob_data`; (iv)′ `BR_E`, `BR_C_floor` (`Design/BR.lean`).
* (L4) `ldes_window`, `ldes_truth` (with `DesConclusions` = L-DES v1.1 §3 (i)–(iii), (iv)′, (v); `Design/BR.lean`) and
  the bridge `SGq_of_mgf` (`SubGaussian.mgf_le` ⇒ `(SG_q)`, `Design/LDes.lean`).
-/
