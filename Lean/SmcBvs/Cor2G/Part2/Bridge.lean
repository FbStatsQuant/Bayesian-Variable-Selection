import SmcBvs.Cor2G.RefAndTransfer
import SmcBvs.Cor2G.Part2.FGReductions
import SmcBvs.Cor2G.Part2.FGStepRep

/-!
# Corollary 2G, Part II: Final Assembly (`Part2/Bridge.lean`)

Combines:
* `RefAndTransfer` (`transfer_part2_dist`, `transfer_part2_select`);
* `Part2/FGReductions` (`fg0_implies_fg`, `fgh_implies_fg`);
* `Part2/FGStepRep` (`prop_family_fg_implies_K`, unconditional `(FG) ⇒ (K)`);
* `Part2/FGKernelStep` (`prop_family_fj_implies_K_uncond`, unconditional `(FJ) ⇒ (K)`);

to prove all six Part II main declarations unconditionally with their exact signed CP1 signatures.
-/

noncomputable section
open scoped BigOperators ENNReal Matrix
open MeasureTheory ProbabilityTheory Finset

namespace SmcBvs
namespace Cor2G
namespace P2Bridge

/-- Definitional bridge between `Cor2G.TransferIneqK` (`Part2/Defs.lean`) and `SmcBvs.TransferIneqK`
(`RefAndTransfer.lean`). Both expand to the identical inequality on `gramHn`. -/
lemma transferIneqK_to_smcbvs {tr : TruthSeq} {P : ∀ n, Measure (Data n (tr.p n))}
    {CK cK γ : ℝ} {nK : ℕ} (h : Cor2G.TransferIneqK tr P CK cK γ nK) :
    SmcBvs.TransferIneqK tr P CK cK γ nK := h

lemma fg0c0_pos {πm1 π0 π1 : ℝ} (hπm1 : 0 < πm1) (hπ0 : 0 < π0) (hπ1 : 0 < π1)
    (hπsum : πm1 + π0 + π1 = 1) : 0 < fg0c0 πm1 π1 := by
  unfold fg0c0 fg0VarW
  have h1 : (πm1 + π1) - (π1 - πm1) ^ 2 = (πm1 + π1) * π0 + 4 * πm1 * π1 := by
    have : π0 = 1 - (πm1 + π1) := by linarith
    rw [this]; ring
  rw [h1]
  have : 0 < (πm1 + π1) * π0 + 4 * πm1 * π1 := by positivity
  linarith

lemma fgγ_bounds {k : ℕ} {C0 c0 : ℝ} (hc0 : 0 < c0) :
    0 < fgγ k C0 c0 ∧ fgγ k C0 c0 ≤ 1 := by
  have hct : 0 < fgct k C0 c0 := fgct_pos k (C0 := C0) hc0
  have h5 : (0 : ℝ) < 5 + fgct k C0 c0 := by linarith
  exact ⟨div_pos hct h5, (div_le_one h5).mpr (by linarith)⟩

/-! ## Part II(i): Density Contraction (`FG-0`, `FG-H`, `FJ`) -/

theorem cor2g_part2_dist_fg0_uncond (πm1 π0 π1 C0 : ℝ)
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
                ≤ ENNReal.ofReal ((n : ℝ) ^ (-(η * cHref * M))) := by
  have hc0 : 0 < fg0c0 πm1 π1 := fg0c0_pos hπm1 hπ0 hπ1 hπsum
  obtain ⟨hγ0, hγ1⟩ := fgγ_bounds (k := 1) (C0 := fg0C0 πm1 π0 π1 C0) hc0
  refine ⟨fgγ 1 (fg0C0 πm1 π0 π1 C0) (fg0c0 πm1 π1), hγ0, hγ1, ?_⟩
  intro sC A L cψ κbar cHref M0 _hA _hL _hcψ _hκbar hThm1 tr Q P hCP hSp hDim hSG hNC hSNR hFG0
  have hFG := fg0_implies_fg πm1 π0 π1 C0 hπm1 hπ0 hπ1 hπsum hC0 tr Q P hCP hFG0
  have hK := transferIneqK_to_smcbvs (prop_family_fg_implies_K tr Q P 1
    (fg0C0 πm1 π0 π1 C0) (fg0c0 πm1 π1) (fgA0 C0) hCP hFG)
  exact transfer_part2_dist sC A L cψ κbar cHref M0 _ _ _ _ hThm1 tr Q P hCP hSp hDim hSG hNC hSNR hK

theorem cor2g_part2_dist_fgh_uncond (C0 : ℝ) (hC0 : 0 ≤ C0) :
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
                ≤ ENNReal.ofReal ((n : ℝ) ^ (-(η * cHref * M))) := by
  obtain ⟨hγ0, hγ1⟩ := fgγ_bounds (k := 0) (C0 := C0) zero_lt_one
  refine ⟨fgγ 0 C0 1, hγ0, hγ1, ?_⟩
  intro kH sC A L cψ κbar cHref M0 _hA _hL _hcψ _hκbar hThm1 tr Q P hCP hSp hDim hSG hNC hSNR hFGH
  have hFG := fgh_implies_fg C0 hC0 kH tr Q P hCP hFGH
  have hK := transferIneqK_to_smcbvs (prop_family_fg_implies_K tr Q P 0 C0 1 (fgA0 C0) hCP hFG)
  exact transfer_part2_dist sC A L cψ κbar cHref M0 _ _ _ _ hThm1 tr Q P hCP hSp hDim hSG hNC hSNR hK

theorem cor2g_part2_dist_fj_uncond (μU : Measure ℝ) (hμU : IsFJResidualLaw μU) :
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
                ≤ ENNReal.ofReal ((n : ℝ) ^ (-(η * cHref * M))) := by
  obtain ⟨CK, cK, γ, nK, hγ1, hKall⟩ := prop_family_fj_implies_K_uncond μU hμU
  by_cases hγ0 : 0 < γ
  · refine ⟨γ, hγ0, hγ1.le, ?_⟩
    intro sC A L cψ κbar cHref M0 _hA _hL _hcψ _hκbar hThm1 tr Q P hCP hSp hDim hSG hNC hSNR hFJ
    have hK := transferIneqK_to_smcbvs (hKall tr Q P hCP hFJ)
    exact transfer_part2_dist sC A L cψ κbar cHref M0 CK cK γ nK hThm1 tr Q P hCP hSp hDim hSG hNC hSNR hK
  · refine ⟨1, zero_lt_one, le_rfl, ?_⟩
    intro sC A L cψ κbar cHref M0 _ _ _ _ _ tr Q P hCP _ _ _ _ _ hFJ
    exact False.elim (hγ0 (hKall tr Q P hCP hFJ).2.2.1)

/-! ## Part II(ii): Selection Consistency (`FG-0`, `FG-H`, `FJ`) -/

theorem cor2g_part2_select_fg0_uncond (sC : ℕ) (A L cψ κbar φ Cβ πm1 π0 π1 C0 : ℝ)
    (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ) (hκbar : 0 < κbar)
    (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hCβ : Csel sC A < Cβ)
    (hπm1 : 0 < πm1) (hπ0 : 0 < π0) (hπ1 : 0 < π1) (hπsum : πm1 + π0 + π1 = 1) (hC0 : 0 ≤ C0) :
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
    (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), Jsel tr φ Cβ n = ∅ → ¬ Exceptional D →
      postProb D (fun S _ _ => Jsel tr φ Cβ n ⊆ S) = 1) ∧
    (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), ¬ Exceptional D →
      ∀ j : Fin (tr.p n), |pip D j - (if j ∈ tr.S0 n then 1 else 0)| ≤ 1 - postModel D (tr.S0 n)) := by
  have hT := transfer_part2_select sC A L cψ κbar φ Cβ hA hL hcψ hκbar hφ0 hφ1 hCβ
    (fgCK 1 (fg0C0 πm1 π0 π1 C0) (fg0c0 πm1 π1) (fgA0 C0))
    (fgcK 1 (fg0C0 πm1 π0 π1 C0) (fg0c0 πm1 π1))
    (fgγ 1 (fg0C0 πm1 π0 π1 C0) (fg0c0 πm1 π1))
    (fgnK 1)
  refine ⟨fun ε hε => ?_, hT.2.1, hT.2.2⟩
  obtain ⟨Kε, nε, hsel⟩ := hT.1 ε hε
  refine ⟨Kε, nε, fun tr Q P hCP hSp hs0 hDim hSG hNC hSNR hFl hFG0 => ?_⟩
  have hFG := fg0_implies_fg πm1 π0 π1 C0 hπm1 hπ0 hπ1 hπsum hC0 tr Q P hCP hFG0
  have hK := transferIneqK_to_smcbvs (prop_family_fg_implies_K tr Q P 1
    (fg0C0 πm1 π0 π1 C0) (fg0c0 πm1 π1) (fgA0 C0) hCP hFG)
  exact hsel tr Q P hCP hSp hs0 hDim hSG hNC hSNR hFl hK

theorem cor2g_part2_select_fgh_uncond (sC : ℕ) (A L cψ κbar φ Cβ C0 : ℝ)
    (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ) (hκbar : 0 < κbar)
    (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hCβ : Csel sC A < Cβ) (hC0 : 0 ≤ C0) :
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
    (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), Jsel tr φ Cβ n = ∅ → ¬ Exceptional D →
      postProb D (fun S _ _ => Jsel tr φ Cβ n ⊆ S) = 1) ∧
    (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), ¬ Exceptional D →
      ∀ j : Fin (tr.p n), |pip D j - (if j ∈ tr.S0 n then 1 else 0)| ≤ 1 - postModel D (tr.S0 n)) := by
  have hT := transfer_part2_select sC A L cψ κbar φ Cβ hA hL hcψ hκbar hφ0 hφ1 hCβ
    (fgCK 0 C0 1 (fgA0 C0)) (fgcK 0 C0 1) (fgγ 0 C0 1) (fgnK 0)
  refine ⟨fun ε hε => ?_, hT.2.1, hT.2.2⟩
  obtain ⟨Kε, nε, hsel⟩ := hT.1 ε hε
  refine ⟨Kε, nε, fun kH tr Q P hCP hSp hs0 hDim hSG hNC hSNR hFl hFGH => ?_⟩
  have hFG := fgh_implies_fg C0 hC0 kH tr Q P hCP hFGH
  have hK := transferIneqK_to_smcbvs (prop_family_fg_implies_K tr Q P 0 C0 1 (fgA0 C0) hCP hFG)
  exact hsel tr Q P hCP hSp hs0 hDim hSG hNC hSNR hFl hK

theorem cor2g_part2_select_fj_uncond (sC : ℕ) (A L cψ κbar φ Cβ : ℝ) (μU : Measure ℝ)
    (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ) (hκbar : 0 < κbar)
    (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hCβ : Csel sC A < Cβ) (hμU : IsFJResidualLaw μU) :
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
    (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), Jsel tr φ Cβ n = ∅ → ¬ Exceptional D →
      postProb D (fun S _ _ => Jsel tr φ Cβ n ⊆ S) = 1) ∧
    (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), ¬ Exceptional D →
      ∀ j : Fin (tr.p n), |pip D j - (if j ∈ tr.S0 n then 1 else 0)| ≤ 1 - postModel D (tr.S0 n)) := by
  obtain ⟨CK, cK, γ, nK, _hγ1, hKall⟩ := prop_family_fj_implies_K_uncond μU hμU
  have hT := transfer_part2_select sC A L cψ κbar φ Cβ hA hL hcψ hκbar hφ0 hφ1 hCβ CK cK γ nK
  refine ⟨fun ε hε => ?_, hT.2.1, hT.2.2⟩
  obtain ⟨Kε, nε, hsel⟩ := hT.1 ε hε
  refine ⟨Kε, nε, fun tr Q P hCP hSp hs0 hDim hSG hNC hSNR hFl hFJ => ?_⟩
  have hK := transferIneqK_to_smcbvs (hKall tr Q P hCP hFJ)
  exact hsel tr Q P hCP hSp hs0 hDim hSG hNC hSNR hFl hK

end P2Bridge
end Cor2G
end SmcBvs
