import SmcBvs.Cor2G.Statement
import SmcBvs.Cor2G.Part1.PostResid
import SmcBvs.Cor2G.Part1.SelResid
import SmcBvs.Cor2G.Part2.Bridge

/-!
# Corollary 2G: Final Proofs of All Eight Main Declarations

Assembles the eight signed CP1 (`33887b1f`) main declarations of Corollary 2G (headers byte-identical to signed
CP1, zero `variable` blocks or hidden instances):
* `SmcBvs.cor2g_part1_dist` (`Part1/PostResid.cor2g_part1_dist_uncond`)
* `SmcBvs.cor2g_part1_select` (`Part1/SelResid.cor2g_part1_select_uncond`)
* `SmcBvs.cor2g_part2_dist_fg0`, `_fgh`, `_fj` (`Part2/Bridge.cor2g_part2_dist_*_uncond`)
* `SmcBvs.cor2g_part2_select_fg0`, `_fgh`, `_fj` (`Part2/Bridge.cor2g_part2_select_*_uncond`)
-/

noncomputable section
open scoped BigOperators ENNReal Matrix
open MeasureTheory ProbabilityTheory Finset

namespace SmcBvs

/-! ## Corollary 2G, Part I (primitive conditions; the size-capped posterior `Π^w`) -/

/-- **Corollary 2G, Part I(i):** density contraction of the size-capped posterior `Π^w` under A9″, A10, candidate
A3–A6, (R1), and (R2). Constants `c_H > 0` and `M_0 ≥ 1` depend only on `(s_𝒞, A, L, c_ψ, κ̄, K, ϰ)` and NOT on
`c_w`, `mbar`, or the law; the threshold `n_0(M)` may depend on `M`, `c_w`, and the law. No model-size clause is
claimed (Note 7). -/
theorem cor2g_part1_dist (sC : ℕ) (A L cψ κbar K varkappa : ℝ)
    (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ) (hκbar : 0 < κbar)
    (hK : 1 ≤ K) (hvk1 : 1 ≤ varkappa) (hvk2 : varkappa < 1 + 1 / (2 * A)) :
    ∃ cH : ℝ, 0 < cH ∧ ∃ M0 : ℝ, 1 ≤ M0 ∧
      ∀ (cw : ℝ), 0 < cw →
      ∀ (mbar : ℕ → ℕ),
        (∀ n : ℕ, (sC : ℝ) ≤ cw * Real.log n → sC ≤ mbar n ∧ (mbar n : ℝ) ≤ cw * Real.log n) →
      ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
        (P : ∀ n, Measure (Data n (tr.p n))),
        CandidateProjection tr Q P →
        Sparsity tr sC →
        Dimension tr A →
        SubGaussian tr L →
        NoNearCollinearity tr cψ →
        BoundedSNR tr κbar →
        SubGaussianResidual tr Q K →
        BoundedScoreVar tr Q varkappa →
        ∀ M : ℝ, M0 ≤ M → ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
          P n {D | Exceptional D ∨
              (n : ℝ) ^ (-(cH * M)) <
                postProbCap D (mbar n) (fun S θ v => epsN M n < dH tr n D S θ v)}
            ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M))) :=
  Cor2G.P1PostResid.cor2g_part1_dist_uncond sC A L cψ κbar K varkappa hA hL hcψ hκbar hK hvk1 hvk2

/-- **Corollary 2G, Part I(ii):** selection consistency of the size-capped posterior `Π^w` under A9″, A10, candidate
A3–A6, `|S₀^𝒞| ≥ 1`, (R1), (R2), and A7′^ϰ(a).
* `CselKappa` depends only on `(s_𝒞, A, ϰ)` and NOT on `c_w`, `L`, `c_ψ`, `κ̄`, `K`, `φ`, or the law.
* For every `C_β > CselKappa`: (a) `Π^w(S ⊇ J_n ∣ D_n^𝒞) = 1 - O_P(r_{n,ϰ})`; (b) under A7′(b) from `n_β` on,
  `1 - Π^w(S₀^𝒞 ∣ D_n^𝒞) = O_P(r_{n,ϰ})` and `P*(HPM^w = MPM^w = S₀^𝒞) → 1` for every tie rule `hpm`.
* Deterministically on every non-exceptional data set: `max_j |PIP^w_j - 1{j ∈ S₀^𝒞}| ≤ 1 - Π^w(S₀^𝒞 ∣ D_n^𝒞)`.
* No expectation bound and no rate for `P*(HPM^w = MPM^w = S₀^𝒞)` are claimed (Note 7). -/
theorem cor2g_part1_select (sC : ℕ) (A varkappa : ℝ)
    (hA : 1 ≤ A) (hvk1 : 1 ≤ varkappa) (hvk2 : varkappa < 1 + 1 / (2 * A)) :
    (∃ CselKappa : ℝ, 0 < CselKappa ∧
      ∀ (L cψ κbar K φ Cβ : ℝ),
        1 ≤ L → 0 < cψ → 0 < κbar → 1 ≤ K → 0 < φ → φ ≤ 1 → CselKappa < Cβ →
        ∀ ε : ℝ, 0 < ε → ∃ Kε : ℝ,
          ∀ (cw : ℝ), 0 < cw →
          ∀ (mbar : ℕ → ℕ),
            (∀ n : ℕ, (sC : ℝ) ≤ cw * Real.log n → sC ≤ mbar n ∧ (mbar n : ℝ) ≤ cw * Real.log n) →
          ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
            (P : ∀ n, Measure (Data n (tr.p n))),
            CandidateProjection tr Q P →
            Sparsity tr sC →
            (∀ n : ℕ, 1 ≤ (tr.S0 n).card) →
            Dimension tr A →
            SubGaussian tr L →
            NoNearCollinearity tr cψ →
            BoundedSNR tr κbar →
            SubGaussianResidual tr Q K →
            BoundedScoreVar tr Q varkappa →
            SmallSetFloorKappa tr A varkappa φ →
            -- (a) inclusion of strong candidates
            (∃ nε : ℕ, ∀ n : ℕ, nε ≤ n →
              P n {D | Exceptional D ∨
                  Kε * rNKappa n (tr.p n) varkappa <
                    1 - postProbCap D (mbar n) (fun S _ _ => Jsel tr φ Cβ n ⊆ S)}
                ≤ ENNReal.ofReal ε) ∧
            -- (b) exact selection in probability and HPM^w = MPM^w = S₀^𝒞 → 1
            (∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n) →
              ∃ nε : ℕ, ∀ n : ℕ, nε ≤ n →
                P n {D | Exceptional D ∨
                    Kε * rNKappa n (tr.p n) varkappa < 1 - postModelCap D (mbar n) (tr.S0 n)}
                  ≤ ENNReal.ofReal ε ∧
                ∀ hpm : Data n (tr.p n) → Finset (Fin (tr.p n)),
                  (∀ D, ¬ Exceptional D → IsHPMCap D (mbar n) (hpm D)) →
                  P n {D | Exceptional D ∨ hpm D ≠ tr.S0 n ∨ mpmCap D (mbar n) ≠ tr.S0 n}
                    ≤ ENNReal.ofReal ε)) ∧
    -- (b) deterministic PIP bound on every data set with a defined posterior
    (∀ (tr : TruthSeq) (n m : ℕ) (D : Data n (tr.p n)), ¬ Exceptional D →
      ∀ j : Fin (tr.p n),
        |pipCap D m j - (if j ∈ tr.S0 n then 1 else 0)| ≤ 1 - postModelCap D m (tr.S0 n)) :=
  Cor2G.P1SelResid.cor2g_part1_select_uncond sC A varkappa hA hvk1 hvk2

/-! ## Corollary 2G, Part II (three families of laws; the method's own posterior `Π`) -/

/-- **Corollary 2G, Part II(i) under (FG-0):** density contraction of `Π(· ∣ D_n^𝒞)` with `c_H = η c_H^ref`.
`γ ∈ (0, 1]` depends ONLY on the three cell probabilities `(πm1, π0, π1)` and `C₀`. No model-size clause (Note 7). -/
theorem cor2g_part2_dist_fg0 (πm1 π0 π1 C0 : ℝ)
    (hπm1 : 0 < πm1) (hπ0 : 0 < π0) (hπ1 : 0 < π1) (hπsum : πm1 + π0 + π1 = 1) (hC0 : 0 ≤ C0) :
    ∃ γ : ℝ, 0 < γ ∧ γ ≤ 1 ∧
      ∀ (sC : ℕ) (A L cψ κbar cHref M0 : ℝ),
        1 ≤ A → 1 ≤ L → 0 < cψ → 0 < κbar →
        IsThm1DistConst sC A L cψ κbar cHref M0 →
        ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
          (P : ∀ n, Measure (Data n (tr.p n))),
          CandidateProjection tr Q P →
          Sparsity tr sC →
          Dimension tr A →
          SubGaussian tr L →
          NoNearCollinearity tr cψ →
          BoundedSNR tr κbar →
          FamilyFG0 tr Q πm1 π0 π1 C0 →
          ∀ η : ℝ, η < γ → ∀ M : ℝ, M0 ≤ M →
            ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
              P n {D | Exceptional D ∨
                  (n : ℝ) ^ (-(η * cHref * M)) <
                    postProb D (fun S θ v => epsN M n < dH tr n D S θ v)}
                ≤ ENNReal.ofReal ((n : ℝ) ^ (-(η * cHref * M))) :=
  Cor2G.P2Bridge.cor2g_part2_dist_fg0_uncond πm1 π0 π1 C0 hπm1 hπ0 hπ1 hπsum hC0

/-- **Corollary 2G, Part II(i) under (FG-H):** density contraction of `Π(· ∣ D_n^𝒞)` with `c_H = η c_H^ref`.
`γ ∈ (0, 1]` depends ONLY on `C₀` (not even on the number of levels `kH`). No model-size clause (Note 7). -/
theorem cor2g_part2_dist_fgh (C0 : ℝ) (hC0 : 0 ≤ C0) :
    ∃ γ : ℝ, 0 < γ ∧ γ ≤ 1 ∧
      ∀ (kH sC : ℕ) (A L cψ κbar cHref M0 : ℝ),
        1 ≤ A → 1 ≤ L → 0 < cψ → 0 < κbar →
        IsThm1DistConst sC A L cψ κbar cHref M0 →
        ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
          (P : ∀ n, Measure (Data n (tr.p n))),
          CandidateProjection tr Q P →
          Sparsity tr sC →
          Dimension tr A →
          SubGaussian tr L →
          NoNearCollinearity tr cψ →
          BoundedSNR tr κbar →
          FamilyFGH tr Q kH C0 →
          ∀ η : ℝ, η < γ → ∀ M : ℝ, M0 ≤ M →
            ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
              P n {D | Exceptional D ∨
                  (n : ℝ) ^ (-(η * cHref * M)) <
                    postProb D (fun S θ v => epsN M n < dH tr n D S θ v)}
                ≤ ENNReal.ofReal ((n : ℝ) ^ (-(η * cHref * M))) :=
  Cor2G.P2Bridge.cor2g_part2_dist_fgh_uncond C0 hC0

/-- **Corollary 2G, Part II(i) under (FJ):** density contraction of `Π(· ∣ D_n^𝒞)` with `c_H = η c_H^ref`.
`γ ∈ (0, 1]` depends ONLY on the fixed residual law `μU`. No model-size clause (Note 7). -/
theorem cor2g_part2_dist_fj (μU : Measure ℝ) (hμU : IsFJResidualLaw μU) :
    ∃ γ : ℝ, 0 < γ ∧ γ ≤ 1 ∧
      ∀ (sC : ℕ) (A L cψ κbar cHref M0 : ℝ),
        1 ≤ A → 1 ≤ L → 0 < cψ → 0 < κbar →
        IsThm1DistConst sC A L cψ κbar cHref M0 →
        ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
          (P : ∀ n, Measure (Data n (tr.p n))),
          CandidateProjection tr Q P →
          Sparsity tr sC →
          Dimension tr A →
          SubGaussian tr L →
          NoNearCollinearity tr cψ →
          BoundedSNR tr κbar →
          FamilyFJ tr Q μU →
          ∀ η : ℝ, η < γ → ∀ M : ℝ, M0 ≤ M →
            ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
              P n {D | Exceptional D ∨
                  (n : ℝ) ^ (-(η * cHref * M)) <
                    postProb D (fun S θ v => epsN M n < dH tr n D S θ v)}
                ≤ ENNReal.ofReal ((n : ℝ) ^ (-(η * cHref * M))) :=
  Cor2G.P2Bridge.cor2g_part2_dist_fj_uncond μU hμU

/-- **Corollary 2G, Part II(ii) under (FG-0):** selection consistency of `Π(· ∣ D_n^𝒞)` with `C_β > C_sel(s_𝒞, A)`.
Delivers Thm 2(a) (`Π(S ⊇ J_n) = 1 - O_P(r_n)`, `max_{j∈J_n}(1 - PIP_j) = O_P(r_n)`, deterministic `J_n = ∅` clause)
and Thm 2(b) in probability (`1 - Π(S₀^𝒞) = O_P(r_n)`, deterministic PIP bound, `P*(HPM = MPM = S₀^𝒞) → 1`).
No expectation bound and no rate for `P*(HPM = MPM = S₀^𝒞)` (Note 7). -/
theorem cor2g_part2_select_fg0 (sC : ℕ) (A L cψ κbar φ Cβ πm1 π0 π1 C0 : ℝ)
    (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ) (hκbar : 0 < κbar)
    (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hCβ : Csel sC A < Cβ)
    (hπm1 : 0 < πm1) (hπ0 : 0 < π0) (hπ1 : 0 < π1) (hπsum : πm1 + π0 + π1 = 1) (hC0 : 0 ≤ C0) :
    -- 1. (a) and (b) in probability, with starting indices shown (Remark 4)
    (∀ ε : ℝ, 0 < ε → ∃ Kε : ℝ, ∃ nε : ℕ,
      ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
        (P : ∀ n, Measure (Data n (tr.p n))),
        CandidateProjection tr Q P →
        Sparsity tr sC →
        (∀ n : ℕ, 1 ≤ (tr.S0 n).card) →
        Dimension tr A →
        SubGaussian tr L →
        NoNearCollinearity tr cψ →
        BoundedSNR tr κbar →
        SmallSetFloor tr A φ →
        FamilyFG0 tr Q πm1 π0 π1 C0 →
        (∀ n : ℕ, max (nWindow tr sC A L cψ) nε ≤ n →
          P n {D | Exceptional D ∨ Kε * rN n < 1 - postProb D (fun S _ _ => Jsel tr φ Cβ n ⊆ S)}
              ≤ ENNReal.ofReal ε ∧
          P n {D | Exceptional D ∨ ∃ j ∈ Jsel tr φ Cβ n, Kε * rN n < 1 - pip D j}
              ≤ ENNReal.ofReal ε) ∧
        (∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n) →
          ∀ n : ℕ, max (nWindow tr sC A L cψ) (max nβ nε) ≤ n →
            P n {D | Exceptional D ∨ Kε * rN n < 1 - postModel D (tr.S0 n)} ≤ ENNReal.ofReal ε ∧
            ∀ hpm : Data n (tr.p n) → Finset (Fin (tr.p n)),
              (∀ D, ¬ Exceptional D → IsHPM D (hpm D)) →
              P n {D | Exceptional D ∨ hpm D ≠ tr.S0 n ∨ mpm D ≠ tr.S0 n} ≤ ENNReal.ofReal ε)) ∧
    -- 2. (a): `J_n = ∅` gives posterior probability 1 on every data set with a defined posterior
    (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), Jsel tr φ Cβ n = ∅ → ¬ Exceptional D →
      postProb D (fun S _ _ => Jsel tr φ Cβ n ⊆ S) = 1) ∧
    -- 3. (b): inclusion probabilities, on every data set with a defined posterior
    (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), ¬ Exceptional D →
      ∀ j : Fin (tr.p n), |pip D j - (if j ∈ tr.S0 n then 1 else 0)| ≤ 1 - postModel D (tr.S0 n)) :=
  Cor2G.P2Bridge.cor2g_part2_select_fg0_uncond sC A L cψ κbar φ Cβ πm1 π0 π1 C0
    hA hL hcψ hκbar hφ0 hφ1 hCβ hπm1 hπ0 hπ1 hπsum hC0

/-- **Corollary 2G, Part II(ii) under (FG-H):** selection consistency of `Π(· ∣ D_n^𝒞)` with `C_β > C_sel(s_𝒞, A)`.
`K_ε` and `n_ε` do not depend on the number of levels `kH` or on the law. No expectation bound and no rate for
`P*(HPM = MPM = S₀^𝒞)` (Note 7). -/
theorem cor2g_part2_select_fgh (sC : ℕ) (A L cψ κbar φ Cβ C0 : ℝ)
    (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ) (hκbar : 0 < κbar)
    (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hCβ : Csel sC A < Cβ) (hC0 : 0 ≤ C0) :
    -- 1. (a) and (b) in probability, with starting indices shown (Remark 4)
    (∀ ε : ℝ, 0 < ε → ∃ Kε : ℝ, ∃ nε : ℕ,
      ∀ (kH : ℕ) (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
        (P : ∀ n, Measure (Data n (tr.p n))),
        CandidateProjection tr Q P →
        Sparsity tr sC →
        (∀ n : ℕ, 1 ≤ (tr.S0 n).card) →
        Dimension tr A →
        SubGaussian tr L →
        NoNearCollinearity tr cψ →
        BoundedSNR tr κbar →
        SmallSetFloor tr A φ →
        FamilyFGH tr Q kH C0 →
        (∀ n : ℕ, max (nWindow tr sC A L cψ) nε ≤ n →
          P n {D | Exceptional D ∨ Kε * rN n < 1 - postProb D (fun S _ _ => Jsel tr φ Cβ n ⊆ S)}
              ≤ ENNReal.ofReal ε ∧
          P n {D | Exceptional D ∨ ∃ j ∈ Jsel tr φ Cβ n, Kε * rN n < 1 - pip D j}
              ≤ ENNReal.ofReal ε) ∧
        (∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n) →
          ∀ n : ℕ, max (nWindow tr sC A L cψ) (max nβ nε) ≤ n →
            P n {D | Exceptional D ∨ Kε * rN n < 1 - postModel D (tr.S0 n)} ≤ ENNReal.ofReal ε ∧
            ∀ hpm : Data n (tr.p n) → Finset (Fin (tr.p n)),
              (∀ D, ¬ Exceptional D → IsHPM D (hpm D)) →
              P n {D | Exceptional D ∨ hpm D ≠ tr.S0 n ∨ mpm D ≠ tr.S0 n} ≤ ENNReal.ofReal ε)) ∧
    -- 2. (a): `J_n = ∅` gives posterior probability 1 on every data set with a defined posterior
    (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), Jsel tr φ Cβ n = ∅ → ¬ Exceptional D →
      postProb D (fun S _ _ => Jsel tr φ Cβ n ⊆ S) = 1) ∧
    -- 3. (b): inclusion probabilities, on every data set with a defined posterior
    (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), ¬ Exceptional D →
      ∀ j : Fin (tr.p n), |pip D j - (if j ∈ tr.S0 n then 1 else 0)| ≤ 1 - postModel D (tr.S0 n)) :=
  Cor2G.P2Bridge.cor2g_part2_select_fgh_uncond sC A L cψ κbar φ Cβ C0
    hA hL hcψ hκbar hφ0 hφ1 hCβ hC0

/-- **Corollary 2G, Part II(ii) under (FJ):** selection consistency of `Π(· ∣ D_n^𝒞)` with `C_β > C_sel(s_𝒞, A)`.
No expectation bound and no rate for `P*(HPM = MPM = S₀^𝒞)` (Note 7). -/
theorem cor2g_part2_select_fj (sC : ℕ) (A L cψ κbar φ Cβ : ℝ) (μU : Measure ℝ)
    (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ) (hκbar : 0 < κbar)
    (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hCβ : Csel sC A < Cβ) (hμU : IsFJResidualLaw μU) :
    -- 1. (a) and (b) in probability, with starting indices shown (Remark 4)
    (∀ ε : ℝ, 0 < ε → ∃ Kε : ℝ, ∃ nε : ℕ,
      ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
        (P : ∀ n, Measure (Data n (tr.p n))),
        CandidateProjection tr Q P →
        Sparsity tr sC →
        (∀ n : ℕ, 1 ≤ (tr.S0 n).card) →
        Dimension tr A →
        SubGaussian tr L →
        NoNearCollinearity tr cψ →
        BoundedSNR tr κbar →
        SmallSetFloor tr A φ →
        FamilyFJ tr Q μU →
        (∀ n : ℕ, max (nWindow tr sC A L cψ) nε ≤ n →
          P n {D | Exceptional D ∨ Kε * rN n < 1 - postProb D (fun S _ _ => Jsel tr φ Cβ n ⊆ S)}
              ≤ ENNReal.ofReal ε ∧
          P n {D | Exceptional D ∨ ∃ j ∈ Jsel tr φ Cβ n, Kε * rN n < 1 - pip D j}
              ≤ ENNReal.ofReal ε) ∧
        (∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n) →
          ∀ n : ℕ, max (nWindow tr sC A L cψ) (max nβ nε) ≤ n →
            P n {D | Exceptional D ∨ Kε * rN n < 1 - postModel D (tr.S0 n)} ≤ ENNReal.ofReal ε ∧
            ∀ hpm : Data n (tr.p n) → Finset (Fin (tr.p n)),
              (∀ D, ¬ Exceptional D → IsHPM D (hpm D)) →
              P n {D | Exceptional D ∨ hpm D ≠ tr.S0 n ∨ mpm D ≠ tr.S0 n} ≤ ENNReal.ofReal ε)) ∧
    -- 2. (a): `J_n = ∅` gives posterior probability 1 on every data set with a defined posterior
    (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), Jsel tr φ Cβ n = ∅ → ¬ Exceptional D →
      postProb D (fun S _ _ => Jsel tr φ Cβ n ⊆ S) = 1) ∧
    -- 3. (b): inclusion probabilities, on every data set with a defined posterior
    (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), ¬ Exceptional D →
      ∀ j : Fin (tr.p n), |pip D j - (if j ∈ tr.S0 n then 1 else 0)| ≤ 1 - postModel D (tr.S0 n)) :=
  Cor2G.P2Bridge.cor2g_part2_select_fj_uncond sC A L cψ κbar φ Cβ μU
    hA hL hcψ hκbar hφ0 hφ1 hCβ hμU

end SmcBvs
