import SmcBvs.Design.LDes

/-!
# L-DES: design events (`shared/L-DES.md` v1.0; W3-DIST B1, B2-core, B2)

The design events `E1`, `E2 q`, `Edes q` (`Design/B2.lean`); (P) `P(Edes(q)ᶜ) ≤ 4p e^{-c₁n/L⁴} + e^{-c₂n/L⁴}`
(B1 via sub-Gaussian ⇒ sub-exponential Chernoff for `ζ_j² - 1`, `Design/B1.lean`; B2-core via a 1/10-net on the
unit sphere of a `(1+q')`-dimensional coordinate subspace and a two-sided Bernstein bound, `LinAlg/Net.lean`,
`Probability/SubExp.lean`, both PROVED here, no axiom); (i) retained columns; (ii) sparse lower isometry; (iii)
`λ_min(G_T) ≥ c_ψ/8`; (iv) (E; M_E), (C; M_C); (v) (DG), (ND), (W) by interlacing; the window lemmas D-1.1
(`⌈C_q M log n⌉ ≤ (C_q M + 1) log n`, `qwin_le_log`) and `n_B` (`Design/B2.lean`).

Status: PROVED (CP2, W2 assembly in `Design/LDes.lean`); no axioms. Names → items:

* (L1) null event `𝓝_T` has probability one: `null_ae` (`hnull_ae` for `E2_of_net`).
* (L2) `Gam Px` (= `Matrix.of (tr.corr n)`, `Gam_eq`) is PSD (`Gam_posSemidef`), `Gam_diag`, `variance_wzs`.
* (L3) (P): `Edes_prob_sample`, `Edes_prob_sample5` (sample law `Measure.pi Px`), `Edes_prob_data`
  (data law `tr.iidLaw n`, outer measure); union bound `hbd_prob`, scalar tails `tail_dir`, numeric `numeric_union`.
* (L4) `ldes_truth` (with `DesConclusions` = L-DES §3 (i)–(v)) and the bridge `SGq_of_mgf`
  (`SubGaussian.mgf_le` ⇒ `(SG_q)`).
-/
