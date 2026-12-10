import SmcBvs.Cor2G.Part1.SelInst

/-! # Instantiation of Corollary 2G, Part I(ii), on the shared row setting -/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset

namespace SmcBvs
namespace Cor2G
namespace P1SelResid

open P1Inst P1SelInst

/-- Assemble the selection inputs for one sample size in the design and score windows. -/
private theorem selResid_at (pp : SelPar) (hv : pp.Valid) (tr : TruthSeq)
    (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)) (Pd : ∀ n, Measure (Data n (tr.p n)))
    (m : ℕ) (hCP : CandidateProjection tr Q Pd) (hσ : ∀ n, tr.σ n = 1)
    (hsp : Sparsity tr pp.s) (hdim : Dimension tr pp.A) (hsg : SubGaussian tr pp.L)
    (hsnr : BoundedSNR tr pp.κbar) (hres : SubGaussianResidual tr Q pp.K)
    (hfl : SmallSetFloorKappa tr pp.A pp.vk pp.φ)
    (n : ℕ) (hI : CondI (toP1Par pp hv) n) (hm1 : pp.s ≤ m) (hm2 : (m : ℝ) ≤ pp.cw * Real.log n)
    (hsm : pp.s + m ≤ (toP1Par pp hv).q n) (hSG : SubGaussianWin tr pp.L ((toP1Par pp hv).q n) n)
    (hR2 : ScoreVarWin tr Q pp.vk ((toP1Par pp hv).q n) n)
    (hA5 : ∀ T : Finset (Fin (tr.p n)), T.Nonempty → T.card ≤ (toP1Par pp hv).q n →
      pp.cψ ≤ n * lambdaMin (corrMat tr n T)) :
    Nonempty (P1Sel.P1SelAt pp hv n (tr.p n) (tr.S0 n) m (Pd n) (fun j => tr.beff n j)) := by
  let P := toP1Par pp hv
  have hn3 : 3 ≤ n := by exact_mod_cast hI.three_le_n
  have hn2 : 2 ≤ n := by omega
  obtain ⟨hp2, hpA⟩ := hdim.bounds n hn2
  have hS0 := hsp.card_S0_le n
  let X := mkRow P tr n m hp2 hpA hS0 hm1 hm2 (Pd n)
  have I : P1CoreInputs P n X :=
    coreInputs_mkRow P tr Q Pd n m hCP hσ hsg hsnr hres hn3 hI.a_q1 hsm hSG hR2 hA5 hp2 hpA hS0 hm1 hm2
  have hl : 1 ≤ Real.log n := by linarith only [hI.log_ge_8]
  have hl2 : Real.log n ≤ Real.log n ^ 2 := by
    nlinarith only [mul_nonneg (sub_nonneg.mpr hl) (Real.log_natCast_nonneg n)]
  have facts (D) (hD : X.good (Real.log n) D) : X.Lem22 (Real.log n) D := X.lem2_2 hI I hl hl2 hD
  have design (D) (hD : X.good (Real.log n) D) :
      EdesPlus tr (P.q n) n D ∧ pret D = tr.p n ∧ FW (Xmat D) (P.q n) (p1_g0 pp.cψ) :=
    mkRow_E0 (P := P) (tr := tr) (D := D) hn3 hI.a_q1 (hS0.trans hI.a_sq)
      (hsg.memLp_two n) (hsg.var_pos n) hA5 hsnr (P.dn_nonneg n) hI.b_d (facts D hD).E0_E3
  have hsy2 (D) (hD : X.good (Real.log n) D) : 0 < X.sy2 D :=
    lt_of_lt_of_le (by norm_num : (0 : ℝ) < 1 / 2) (facts D hD).E2a
  have hsy (D) (hD : X.good (Real.log n) D) : 0 < sy D := by
    have hs : 0 < sy D ^ 2 := hsy2 D hD
    have hnn : 0 ≤ sy D := Real.sqrt_nonneg _
    exact lt_of_le_of_ne hnn (fun he => by rw [← he] at hs; norm_num at hs)
  refine ⟨{
    X := X
    core := I
    RS := RSr
    VS := VSr (tr.S0 n)
    NS := NSF (tr := tr)
    DelS := DelF (tr := tr)
    notExc := fun D hD hex => (facts D hD).E0_des.noexc (hsy2 D hD) (Or.inl hex)
    post_le := fun D hD E U hU =>
      post_le_mkRow (P := P) (tr := tr) (μ := Pd n) (hp2 := hp2) (hpA := hpA)
        (hS0 := hS0) (hm1 := hm1) (hm2 := hm2) hn2 (design D hD).2.1 (hsy D hD) (facts D hD).E0_S0 E U hU
    signal := ?_
    Q_ge_RS := fun D hD S => Q_ge_RS_of (by omega) (hsy D hD).ne' S
    ridge_up := fun D hD T hT hTq =>
      ridge_up_of hn2 (hsy D hD).ne' (p1_g0_pos hv.cψ_pos) (design D hD).2.2 hT hTq
    pyth := fun D _ S => by unfold VSr; ring
    sqrtV := fun D hD S => sqrtV_of hn2 (hsy D hD).ne' S
    NS_le_Pe := fun D _ S => NS_le_Pe_of D S
    VS_nonneg := fun D hD S => by rw [VSr_eq (hsy D hD).ne']; exact dotSelfNN _
    NS_nonneg := fun D _ S => dotSelfNN _
    DelS_nonneg := fun D _ S => dotSelfNN _
  }⟩
  intro D hD S j hj hSm hJ
  have hTq : (S ∪ tr.S0 n).card ≤ P.q n :=
    (Finset.card_union_le _ _).trans ((Nat.add_le_add hSm hS0).trans (by rwa [Nat.add_comm m pp.s]))
  exact signal_of (pp := pp) hn2 (hσ n) hsg hfl (design D hD).1 S j hj hTq hJ

/-- Beyond the common deterministic and design onsets, every row supplies the selection inputs. -/
theorem p1SelInstantiation_holds : P1Bridge.P1SelInstantiation := by
  intro pp hv tr Q Pd mbar hCP _ hσ hsp _ hdim hsg hnnc hsnr hres hsv hfl hmbar
  obtain ⟨nI, hnI⟩ := (toP1Par pp hv).exists_nI
  obtain ⟨nA, hnA⟩ := exists_nA (toP1Par pp hv) tr Q hsg hnnc hsv
  refine ⟨max nI nA, fun n hn => ?_⟩
  have hI := hnI n ((le_max_left _ _).trans hn)
  obtain ⟨_, _, hsl, _, hwindow, hSG, hR2, hA5⟩ := hnA n ((le_max_right _ _).trans hn)
  obtain ⟨hm1, hm2⟩ := hmbar n hsl
  exact selResid_at pp hv tr Q Pd (mbar n) hCP hσ hsp hdim hsg hsnr hres hfl n hI hm1 hm2
    (hwindow (mbar n) hm2) hSG hR2 hA5

/-- **Corollary 2G, Part I(ii)**, exact signed type of `SmcBvs.cor2g_part1_select`, unconditional. -/
theorem cor2g_part1_select_uncond (sC : ℕ) (A varkappa : ℝ)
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
  P1Bridge.cor2g_part1_select_impl_of_inst p1SelInstantiation_holds sC A varkappa hA hvk1 hvk2

end P1SelResid
end Cor2G
end SmcBvs
